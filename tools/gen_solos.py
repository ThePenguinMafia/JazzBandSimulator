#!/usr/bin/env python3
"""Generate improvised solos for Jazz Band Simulator (159 songs x all chairs).

Reads dump/improv and dump/data/SongData, writes:
  tools/out/solos.json        full generated solos + stats
  tools/out/ImprovData.luau   compact runtime data table
  tools/out/report.txt        judge summary
"""
import glob
import json
import math
import os
import random
import sys
import zlib
from collections import Counter, defaultdict

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
IMPROV = os.path.join(ROOT, "dump", "improv")
SONGDATA = os.path.join(ROOT, "dump", "data", "SongData")
OUT = os.path.join(ROOT, "tools", "out")
B36 = "0123456789abcdefghijklmnopqrstuvwxyz"


def b36(n, width):
    if n < 0:
        n = 0
    s = ""
    while n > 0:
        s = B36[n % 36] + s
        n //= 36
    if len(s) > width:
        raise ValueError("b36 overflow %d > %d" % (n, width))
    return s.rjust(width, "0")


# ---------------------------------------------------------------- tempo map

def _clock_in(seg, x):
    v = x - seg["Q"]
    if seg["R1"] == seg["R0"] or v <= 0:
        return v / seg["R0"]
    q1 = seg["Q1"] - seg["Q"]
    slope = (seg["R1"] - seg["R0"]) / q1
    if v <= q1:
        return math.log((seg["R0"] + slope * v) / seg["R0"]) / slope
    return math.log(seg["R1"] / seg["R0"]) / slope + (v - q1) / seg["R1"]


def build_tempo_map(sd):
    tm = sd.get("TempoMap")
    if not tm:
        return None
    meter = sd.get("Meter") or 4
    base = sd["BPM"]
    secs = sd.get("Sections") or []
    changes = []
    for i, ch in enumerate(tm):
        for s in secs:
            if s.get("Kind") == ch["At"] or s.get("Name") == ch["At"]:
                q = (s["Bar"] - 1) * meter + (ch.get("Beat") or 0)
                changes.append({"Q": q, "R": ch["BPM"] / base, "Ramp": ch.get("Ramp"), "I": i + 1})
                break
    if not changes:
        return None
    changes.sort(key=lambda x: (x["Q"], x["I"]))
    segs = []

    def add(Q, R0, R1, Q1):
        if segs and Q <= segs[-1]["Q"] + 1e-9:
            segs.pop()
        C = segs[-1]["C"] + _clock_in(segs[-1], Q) if segs else Q
        segs.append({"Q": Q, "C": C, "R0": R0, "R1": R1, "Q1": Q1})

    add(0, 1, 1, 0)
    prev = 1.0
    for i, v in enumerate(changes):
        nxt = changes[i + 1]["Q"] if i + 1 < len(changes) else float("inf")
        if v.get("Ramp"):
            q1 = min(v["Q"] + v["Ramp"], nxt)
            r_end = prev + (v["R"] - prev) * (q1 - v["Q"]) / v["Ramp"]
            add(v["Q"], prev, r_end, q1)
            prev = r_end
        else:
            prev = v["R"]
            add(v["Q"], prev, prev, v["Q"])
    return {"Segs": segs}


def to_clock(tm, q):
    if not tm:
        return q
    segs = tm["Segs"]
    cur = segs[0]
    for sg in segs[1:]:
        if sg["Q"] > q:
            break
        cur = sg
    return cur["C"] + _clock_in(cur, q)


# ---------------------------------------------------------------- styles

def style_of(meta):
    feel = (meta.get("feel") or "").lower()
    genre = (meta.get("genre") or "").lower()
    meter = meta.get("meter") or 4
    swing = meta.get("swing") or 0
    if meter == 3 or "waltz" in feel or "waltz" in genre:
        return "waltz"
    if "ballad" in feel or "ballad" in genre or "smooth" in feel or "smooth jazz" in genre:
        return "ballad"
    if ("bossa" in genre or "latin" in feel or "samba" in genre or "salsa" in genre
            or "mambo" in genre or "merengue" in genre or "afro" in genre or "flamenco" in genre):
        return "latin"
    if "funk" in feel or "funk" in genre or "disco" in genre:
        return "funk"
    if "bebop" in feel or "bebop" in genre:
        return "bebop"
    if "swing" in feel or "swing" in genre or "shuffle" in feel or "shuffle" in genre or "two" in feel:
        return "swing"
    if swing >= 0.55:
        return "swing"
    if "fusion" in feel or "fusion" in genre or "rock" in genre:
        return "straight"
    return "straight"


def is_swung(style, meta):
    if style in ("swing", "bebop", "waltz", "ballad"):
        sw = meta.get("swing") or 0.6
        return sw if sw >= 0.5 else 0.62
    return 0


# ---------------------------------------------------------------- helpers

def seg_at(segs, clock_beat):
    if not segs:
        return None
    cur = segs[0]
    for sg in segs:
        if sg["sb"] <= clock_beat + 0.02:
            cur = sg
        else:
            break
    return cur


def make_seg_lookup(segs, clock_beat):
    # segs sorted by sb; binary search-free (short lists)
    lo, hi = 0, len(segs) - 1
    if not segs:
        return None
    idx = 0
    for i, sg in enumerate(segs):
        if sg["sb"] <= clock_beat + 0.02:
            idx = i
        else:
            break
    return segs[idx]


def chord_tones(seg):
    ct = seg.get("chordTone") or []
    tones = [i + 1 for i in range(min(8, len(ct))) if ct[i]]
    if not tones:
        tones = [1, 3, 5, 8]
    return tones


def swing_pos(t, swing_frac):
    if not swing_frac:
        return t
    base = math.floor(t + 1e-9)
    frac = t - base
    if abs(frac - 0.5) < 1e-6:
        return base + swing_frac
    return t


def fix_mono_durs(notes):
    """notes: list [t, lane, dur] musical. Trim dur so notes do not overlap on mono lines."""
    notes.sort(key=lambda n: (n[0], n[1]))
    for i in range(len(notes) - 1):
        t, lane, dur = notes[i]
        nt = notes[i + 1][0]
        gap = nt - t
        if gap > 1e-6:
            notes[i][2] = max(0.12, min(dur, gap - 0.04))
    return notes


def base_dur(t, next_t, end, style, swing_frac, last_hold=True):
    nxt = next_t if next_t is not None else end
    gap = max(0.12, nxt - t)
    if style in ("funk",):
        d = min(0.5, max(0.14, gap * 0.55))
    elif style in ("latin",):
        d = min(0.75, max(0.16, gap * 0.72))
    elif style in ("ballad", "waltz"):
        d = min(2.2, max(0.4, gap * 0.88))
    elif style in ("swing", "bebop"):
        if gap <= 1.25:
            d = max(0.16, gap * 0.86)
        else:
            d = min(1.6, max(0.45, gap * 0.6))
    else:
        if gap <= 1.05:
            d = max(0.16, gap * 0.84)
        else:
            d = min(1.5, max(0.45, gap * 0.6))
    return max(0.12, min(d, max(0.12, end - t - 0.02)))


# ---------------------------------------------------------------- rhythm builders

LATIN_4 = [
    [0, 0.5, 1.5, 2.0, 3.0],
    [0, 1.0, 1.5, 2.5, 3.5],
    [0, 1.5, 2.0, 2.5, 3.5],
    [0, 0.75, 1.5, 2.5, 3.25],
    [0, 1.0, 2.0, 3.0],
    [0, 0.5, 1.5, 2.5, 3.0, 3.5],
    [0, 1.5, 2.5, 3.5],
]
FUNK_4 = [
    [0, 0.25, 0.75, 1.5, 2.0, 2.25, 2.75, 3.5],
    [0, 0.5, 1.0, 1.75, 2.5, 3.0, 3.25],
    [0, 0.25, 1.0, 1.5, 2.0, 3.0],
    [0, 0.75, 1.5, 2.0, 2.5, 3.25],
    [0, 0.5, 1.5, 2.0, 2.5, 3.5],
    [0, 1.0, 1.5, 2.0, 2.75, 3.5],
]
LATIN_3 = [[0, 0.5, 1.5, 2.0, 2.5], [0, 1.0, 1.5, 2.5], [0, 0.5, 1.0, 2.0]]
FUNK_3 = [[0, 0.25, 0.5, 1.0, 1.5, 2.0, 2.5], [0, 0.5, 1.0, 1.75, 2.5], [0, 0.75, 1.5, 2.0, 2.5]]
LATIN_5 = [[0, 0.5, 1.5, 2.0, 2.5, 3.5, 4.0, 4.5], [0, 1.0, 1.5, 2.5, 3.0, 4.0], [0, 0.5, 1.0, 2.0, 3.0, 4.0, 4.5]]
FUNK_5 = [[0, 0.25, 0.75, 1.5, 2.0, 2.5, 3.25, 4.0], [0, 0.5, 1.0, 1.75, 2.5, 3.0, 4.0], [0, 1.0, 1.5, 2.0, 3.0, 3.5, 4.5]]


def _templates(style, meter):
    if style == "latin":
        return {4: LATIN_4, 3: LATIN_3, 5: LATIN_5}.get(meter, LATIN_4)
    if style == "funk":
        return {4: FUNK_4, 3: FUNK_3, 5: FUNK_5}.get(meter, FUNK_4)
    return None


# How busy each melodic/keys instrument plays. Lower = more rests and air.
INST_BUSY = {
    "Flute": 0.74,
    "Clarinet": 0.78,
    "AltoSax": 0.96,
    "TenorSax": 1.0,
    "BariSax": 0.86,
    "Trumpet": 1.0,
    "Trombone": 0.92,
    "BassTrombone": 0.84,
    "Piano": 0.92,
    "EPiano": 0.84,
    "Organ": 0.74,
    "Accordion": 0.78,
    "JazzGuitar": 0.84,
    "Vibraphone": 0.82,
    "UprightBass": 1.0,
    "ElectricBass": 1.0,
}


def rhythm_grid(nbeats, meter, style, swing_frac, rng, local_bpm, dense=0.0, busy=1.0):
    """Return straight-grid positions (musical beats relative to slot start)."""
    pos = []
    if style in ("latin", "funk"):
        tpls = _templates(style, meter)
        # 16th templates only when the tempo can carry them
        use16 = local_bpm <= (138 if style == "latin" else 150)
        thin = max(0.0, (1.0 - busy) * 0.5) + dense * 0.4
        bar = 0
        t0 = 0.0
        idx = rng.randrange(len(tpls))
        while t0 < nbeats - 1e-6:
            if bar % 2 == 0 and rng.random() < 0.3:
                idx = rng.randrange(len(tpls))
            tpl = tpls[idx]
            if not use16:
                # thin 16ths, keep 8th/quarter skeleton
                tpl = [p for p in tpl if abs(p * 2 - round(p * 2)) < 1e-6]
                if not tpl:
                    tpl = [0]
            for p in tpl:
                pp = t0 + p
                if pp < nbeats - 0.15:
                    if rng.random() < thin:
                        continue
                    pos.append(pp)
            if use16 and rng.random() < 0.35 and t0 + meter - 0.6 < nbeats:
                # add a 16th passing pickup before the next bar
                p = t0 + meter - 0.25
                if p not in pos and p < nbeats - 0.15:
                    pos.append(p)
            t0 += meter
            bar += 1
        pos = sorted(set(round(p, 4) for p in pos))
        ensure_min_density(pos, nbeats, meter, style, local_bpm, rng)
        return pos

    if style in ("ballad",):
        cell = 2 * meter
        t0 = 0.0
        while t0 < nbeats - 1e-6:
            clen = min(cell, nbeats - t0)
            # candidates weighted
            cand = []
            if meter == 4:
                base = [(0.0, 4), (1.0, 2), (1.5, 1), (2.0, 3), (2.5, 1), (3.0, 2),
                        (4.0, 4), (5.0, 2), (5.5, 1), (6.0, 3), (6.5, 1), (7.0, 2)]
            else:
                base = []
                for b in range(int(clen)):
                    base.append((float(b), 3))
                    if b + 0.5 < clen:
                        base.append((b + 0.5, 1))
            cand = [(p, w) for p, w in base if p < clen - 0.2]
            k = max(2, int(round(clen * (0.55 * busy + dense * 0.15))))
            k = min(k, len(cand))
            chosen = []
            pool = cand[:]
            for _ in range(k):
                tot = sum(w for _, w in pool)
                r = rng.random() * tot
                acc = 0.0
                for i, (p, w) in enumerate(pool):
                    acc += w
                    if r <= acc:
                        chosen.append(p)
                        pool.pop(i)
                        break
            # make sure bar downbeats often sound
            if clen >= 2 and (not chosen or min(abs(c - 0.0) for c in chosen) > 0.01) and rng.random() < 0.8:
                chosen.append(0.0)
            for p in sorted(set(round(c, 4) for c in chosen)):
                pp = t0 + p
                if pp < nbeats - 0.15:
                    pos.append(pp)
            t0 += cell
        pos = sorted(set(round(p, 4) for p in pos))
        ensure_min_density(pos, nbeats, meter, style, local_bpm, rng)
        return pos

    # swing / bebop / straight / waltz
    fast = local_bpm > 192
    grid = 1.0 if fast else 0.5
    phrase = 2 * meter
    p_play = ({"swing": 0.52, "bebop": 0.60, "straight": 0.50, "waltz": 0.54}.get(style, 0.54) + dense) * busy
    p_play = max(0.26, min(0.72, p_play))
    t = 0.0
    rest_run = 0
    while t < nbeats - 1e-6:
        pp = t % phrase
        if pp < 0.01:
            on = True
        elif pp >= phrase - grid + 1e-6:
            on = rng.random() < (0.16 if style != "bebop" else 0.30)
        else:
            on = rng.random() < p_play
        if rest_run >= 3:
            on = True
        if not on and fast and abs(t - round(t)) >= 0.01:
            on = False
        if on:
            pos.append(round(t, 4))
            rest_run = 0
        else:
            rest_run += 1
        if fast and on and rng.random() < 0.28 and t + 0.5 < nbeats - 0.1:
            # add an offbeat 8th after this beat
            if round(t + 0.5, 4) not in pos:
                pass
        t += grid
    if fast:
        # occasional 8th pairs: insert offbeat after a quarter if there is room
        extra = []
        for p in pos:
            if rng.random() < 0.25 and p + 0.5 < nbeats - 0.15:
                extra.append(p + 0.5)
        # remove collisions with existing
        es = set(pos)
        for e in extra:
            if e not in es:
                pos.append(e)
                es.add(e)
        pos.sort()
    ensure_min_density(pos, nbeats, meter, style, local_bpm, rng)
    return pos


def ensure_min_density(pos, nbeats, meter, style, local_bpm, rng):
    """Make sure there are no long empty stretches (so every window has notes)."""
    pos = sorted(set(pos))
    # max gap target
    if style == "ballad":
        max_gap = 3.0
    elif style in ("latin", "funk"):
        max_gap = 2.2
    else:
        max_gap = 2.0
    if not pos:
        pos = [0.0]
    prev = pos[0]
    for p in pos[1:] + [nbeats]:
        while p - prev > max_gap + 1e-6:
            add = prev + max_gap
            if add < nbeats - 0.15 and all(abs(add - q) > 0.06 for q in pos):
                pos.append(round(add, 4))
            prev = add
        prev = p
    pos.sort()
    return pos


# ---------------------------------------------------------------- melodic line

class Line:
    def __init__(self, inst, center, style, rng):
        self.inst = inst
        self.center = center
        self.style = style
        self.rng = rng
        self.cur = None
        self.dir = 1
        self.same = 0
        self.target = center
        self.notes = 0
        self.flip_left = 2

    def pick(self, seg, strong, weak_chord=False):
        rng = self.rng
        tones = chord_tones(seg)
        center = self.center
        if self.notes > 0 and self.notes % 4 == 0:
            # shape the contour toward a target near the center
            self.target = max(2.0, min(7.0, center + rng.uniform(-2.2, 2.2)))
        if self.cur is None:
            lane = min(tones, key=lambda x: abs(x - center))
            if rng.random() < 0.35:
                lane = tones[rng.randrange(len(tones))]
            self.cur = lane
            self.dir = 1 if lane <= center else -1
            self.notes += 1
            return lane
        cur = self.cur
        if self.flip_left <= 0:
            self.dir = -self.dir
            self.flip_left = rng.randint(2, 5)
        self.flip_left -= 1
        step = 1
        r = rng.random()
        if r < 0.16:
            step = 2
        elif r < 0.22:
            step = 3
        elif r < 0.27:
            step = 0
        # keep in range, bounce near edges
        cand = cur + self.dir * step
        if cand < 1:
            cand = cur + abs(step) if step else 2
            self.dir = 1
        elif cand > 8:
            cand = cur - abs(step) if step else 7
            self.dir = -1
        if cand > 8:
            cand = 8
        if cand < 1:
            cand = 1
        # pull gently toward center target
        if abs(cand - self.target) > 3.2 and step > 0 and rng.random() < 0.6:
            cand = cur + (1 if self.target > cur else -1)
            cand = max(1, min(8, cand))
        if strong or weak_chord:
            if cand not in tones:
                # nearest chord tone
                best = min(tones, key=lambda x: (abs(x - cand), abs(x - cur)))
                # only force if it is near; otherwise keep scale tone on weak beats
                if abs(best - cand) <= 2 or strong:
                    cand = best
        else:
            # passing tone: prefer non-chord or chord tone near candidate
            if rng.random() < 0.25 and cand in tones:
                alt = cand + (1 if self.dir > 0 else -1)
                if 1 <= alt <= 8:
                    cand = alt
        if cand == cur:
            cand = cur + (1 if self.dir > 0 else -1)
            if cand < 1 or cand > 8:
                cand = cur - (1 if self.dir > 0 else -1)
                self.dir = -self.dir
            cand = max(1, min(8, cand))
        self.cur = cand
        self.notes += 1
        return cand


def melodic_events(segs, inst, meta, slot, tm, style, rng, local_bpm):
    """Mono winds/brass/vibes single line. Returns notes [beat, lane, dur] in musical beats rel slot."""
    meter = meta["meter"]
    mStart, mEnd = slot["mStart"], slot["mEnd"]
    nbeats = mEnd - mStart
    swing_frac = is_swung(style, meta)
    center = inst.get("improvCenter") or 60
    # convert center midi to lane bias: most instruments sit near middle lanes
    center_lane = 4.5
    low_inst = inst["id"] in ("BassTrombone", "BariSax")
    if low_inst:
        center_lane = 4.0
    dense = 0.04 if meta.get("difficulty", 3) >= 4 else 0.0
    if style == "bebop":
        dense += 0.03
    busy = INST_BUSY.get(inst["id"], 1.0)
    straight = rhythm_grid(nbeats, meter, style, swing_frac, rng, local_bpm, dense, busy)
    times = [swing_pos(t, swing_frac) for t in straight]
    line = Line(inst["id"], center_lane, style, rng)
    notes = []
    for i, t in enumerate(times):
        clock = to_clock(tm, mStart + t)
        seg = make_seg_lookup(segs, clock)
        if seg is None:
            continue
        strong = abs(t - round(t)) < 1e-6 and (int(round(t)) % 2 == 0 or rng.random() < 0.45)
        weak_chord = (abs(t - round(t)) < 1e-6) and (int(round(t)) % meter == 0)
        lane = line.pick(seg, strong, weak_chord)
        notes.append([t, lane, 0.5])
    notes.sort(key=lambda n: n[0])
    for i, n in enumerate(notes):
        nxt = notes[i + 1][0] if i + 1 < len(notes) else None
        n[2] = base_dur(n[0], nxt, nbeats, style, swing_frac)
    return fix_mono_durs(notes)


def bass_events(segs, inst, meta, slot, tm, style, rng, local_bpm):
    meter = meta["meter"]
    mStart, mEnd = slot["mStart"], slot["mEnd"]
    nbeats = mEnd - mStart
    notes = []
    if style == "funk":
        swing_frac = 0
        pos = rhythm_grid(nbeats, meter, "funk", 0, rng, local_bpm, 0.0)
        for i, t in enumerate(pos):
            seg = make_seg_lookup(segs, to_clock(tm, mStart + t))
            if seg is None:
                continue
            tones = chord_tones(seg)
            barpos = round(t % meter, 3)
            if abs(barpos) < 0.01 or abs(barpos - meter) < 0.01:
                lane = 1
            elif abs(barpos - 2.0) < 0.01 or abs(barpos - 3.0) < 0.01:
                lane = 8 if 8 in tones else tones[-1]
            elif abs(barpos - 3.5) < 0.01 or abs(barpos - 2.5) < 0.01:
                lane = 5 if 5 in tones else tones[min(2, len(tones) - 1)]
            else:
                lane = 1 if (i % 3) else (8 if 8 in tones else 5)
            notes.append([t, lane, 0.35])
        notes.sort(key=lambda n: n[0])
        for i, n in enumerate(notes):
            nxt = notes[i + 1][0] if i + 1 < len(notes) else None
            n[2] = base_dur(n[0], nxt, nbeats, "funk", 0, )
        return fix_mono_durs(notes)
    if style in ("latin",):
        # bossa/latin bass: root on 1, fifth on beat 3/2-and etc.
        t = 0.0
        bar = 0
        while t < nbeats - 1e-6:
            blen = min(meter, nbeats - t)
            seg0 = make_seg_lookup(segs, to_clock(tm, mStart + t))
            if seg0 is not None:
                tones = chord_tones(seg0)
                root = 1
                fifth = 5 if 5 in tones else tones[min(len(tones) - 1, 2)]
                if meter == 4:
                    pat = [(0.0, root), (1.5 if bar % 2 else 1.0, root if bar % 2 else fifth),
                           (2.5 if bar % 2 else 2.0, fifth), (3.5, root)]
                else:
                    pat = [(0.0, root), (1.0, fifth if blen > 1.5 else root), (2.0, root)]
                for off, lane in pat:
                    if off < blen - 0.1:
                        notes.append([t + off, lane, 0.5])
            t += meter
            bar += 1
        notes.sort(key=lambda n: n[0])
        for i, n in enumerate(notes):
            nxt = notes[i + 1][0] if i + 1 < len(notes) else None
            n[2] = base_dur(n[0], nxt, nbeats, "latin", 0)
        return fix_mono_durs(notes)
    if style == "ballad":
        t = 0.0
        while t < nbeats - 1e-6:
            seg0 = make_seg_lookup(segs, to_clock(tm, mStart + t))
            if seg0 is not None:
                tones = chord_tones(seg0)
                root = 1
                fifth = 5 if 5 in tones else tones[min(len(tones) - 1, 2)]
                third = tones[min(len(tones) - 1, 1)] if len(tones) > 1 else root
                if meter == 4:
                    pat = [(0.0, root), (2.0, fifth), (3.0, third)]
                else:
                    pat = [(0.0, root), (2.0, fifth)]
                for off, lane in pat:
                    if t + off < nbeats - 0.15:
                        notes.append([t + off, lane, 1.0])
            t += meter
        notes.sort(key=lambda n: n[0])
        for i, n in enumerate(notes):
            nxt = notes[i + 1][0] if i + 1 < len(notes) else None
            n[2] = min(2.0, max(0.5, (nxt - n[0]) * 0.8 if nxt else nbeats - n[0] - 0.05))
        return fix_mono_durs(notes)
    # walking (swing / bebop / straight / waltz / shuffle)
    swing_frac = is_swung(style, meta)
    swing_frac = 0
    t = 0.0
    beat = 0
    while t < nbeats - 1e-6:
        seg = make_seg_lookup(segs, to_clock(tm, mStart + t))
        if seg is None:
            t += 1.0
            continue
        tones = chord_tones(seg)
        root = 1
        fifth = 5 if 5 in tones else tones[min(len(tones) - 1, 2)]
        third = tones[1] if len(tones) > 1 else (3 if 3 in tones else root)
        seventh = tones[-1] if len(tones) > 2 else root
        b = beat % meter
        nxt_seg = make_seg_lookup(segs, to_clock(tm, mStart + t + 1.0))
        chord_changes = nxt_seg is not None and nxt_seg.get("chord") != seg.get("chord")
        if style == "waltz":
            pat = [root, fifth, third]
        elif meter == 4:
            pat = [root, third if (beat // meter) % 2 == 0 else fifth, fifth if (beat // meter) % 2 == 0 else seventh,
                   None]
        else:
            pat = [root] + [fifth, third] * 3
        if b == meter - 1:
            if chord_changes or rng.random() < 0.3:
                lane = 7 if rng.random() < 0.5 else 6
            else:
                lane = fifth if rng.random() < 0.5 else 8 if 8 in tones else third
        else:
            lane = pat[b % len(pat)] or fifth
        if notes and abs(notes[-1][1] - lane) > 4:
            lane = min(tones, key=lambda x: abs(x - lane))
        notes.append([t, lane, 0.85])
        # occasional 8th pickup before a chord change (swing feel, slow enough)
        if style in ("swing", "bebop") and local_bpm <= 170 and chord_changes and t + 0.6 < nbeats:
            notes.append([t + swing_frac if swing_frac else t + 0.5, 7, 0.3])
        t += 1.0
        beat += 1
    notes.sort(key=lambda n: n[0])
    for i, n in enumerate(notes):
        nxt = notes[i + 1][0] if i + 1 < len(notes) else None
        gap = (nxt - n[0]) if nxt else nbeats - n[0]
        n[2] = max(0.25, min(1.0, gap * 0.9))
    return fix_mono_durs(notes)


def keys_events(segs, inst, meta, slot, tm, style, rng, local_bpm):
    """Poly instruments: single-line fills + chord stabs + broken chords."""
    meter = meta["meter"]
    mStart, mEnd = slot["mStart"], slot["mEnd"]
    nbeats = mEnd - mStart
    inst_id = inst["id"]
    # Vibraphone behaves like a melodic line with occasional dyads
    swing_frac = is_swung(style, meta)
    center_lane = 4.5
    dense = 0.04 if meta.get("difficulty", 3) >= 4 else 0.0
    if style == "bebop":
        dense += 0.03
    busy = INST_BUSY.get(inst_id, 1.0)
    straight = rhythm_grid(nbeats, meter, style, swing_frac, rng, local_bpm, dense, busy)
    # thicken rhythm slightly (comping instruments often keep time)
    straight = sorted(set(straight))
    times = [swing_pos(t, swing_frac) for t in straight]
    line = Line(inst_id, center_lane, style, rng)
    notes = []
    bar_index = 0
    event_cap_per_beat = 4.2 * 60.0 / max(60.0, local_bpm)  # onsets per beat budget (notes/s ~ 4.2)
    # choose per 2-bar cell a mode
    cell = 2 * meter
    cells = int(math.ceil(nbeats / cell))
    modes = []
    for c in range(cells):
        r = rng.random()
        if inst_id == "Vibraphone":
            modes.append("single")
        elif inst_id in ("Organ", "Accordion"):
            modes.append("chord" if r < 0.38 else "single")
        elif inst_id == "JazzGuitar":
            modes.append("chord" if r < 0.28 else ("arp" if r < 0.42 else "single"))
        elif style in ("ballad", "waltz"):
            modes.append("chord" if r < 0.32 else ("arp" if r < 0.48 else "single"))
        elif style in ("funk", "latin"):
            modes.append("chord" if r < 0.18 else ("arp" if r < 0.30 else "single"))
        else:
            modes.append("chord" if r < 0.24 else ("arp" if r < 0.38 else "single"))
    for i, t in enumerate(times):
        cidx = min(cells - 1, int(t // cell))
        md = modes[cidx] if cells else "single"
        clock = to_clock(tm, mStart + t)
        seg = make_seg_lookup(segs, clock)
        if seg is None:
            continue
        tones = chord_tones(seg)
        strong = abs(t - round(t)) < 1e-6 and (int(round(t)) % 2 == 0)
        weak_chord = abs(t - round(t)) < 1e-6 and (int(round(t)) % meter == 0)
        if md == "chord" and (strong or weak_chord) and local_bpm <= 160:
            # 2 note chord stab from chord tones around center
            ordered = sorted(tones, key=lambda x: abs(x - center_lane))
            base = [ordered[0]]
            for cand in ordered[1:]:
                if abs(cand - base[-1]) >= 2:
                    base.append(cand)
                if len(base) == 2:
                    break
            if len(base) == 1 and len(ordered) > 1:
                base = ordered[:2]
            # sometimes add the octave/root
            if len(base) < 3 and 8 in tones and 8 not in base and rng.random() < 0.12:
                base.append(8)
            for j, lane in enumerate(sorted(set(base))[:2]):
                notes.append([t, lane, 0.7])
        elif md == "arp":
            # broken chord: two chord tones as 8ths
            ordered = sorted(tones)
            sel = [ordered[(i + k) % len(ordered)] for k in range(1)]
            lane = line.pick(seg, strong or weak_chord, weak_chord)
            notes.append([t, lane, 0.45])
            if abs(t - round(t)) < 1e-6 and local_bpm <= 155 and rng.random() < 0.45 and t + (swing_frac or 0.5) < nbeats - 0.15:
                # offbeat chord tone
                nxt_lane = ordered[(i + 1) % len(ordered)]
                if nxt_lane != lane:
                    notes.append([swing_pos(t + 0.5, swing_frac), nxt_lane, 0.4])
        else:
            lane = line.pick(seg, strong, weak_chord)
            notes.append([t, lane, 0.5])
            if local_bpm <= 150 and strong and rng.random() < 0.10 and t + (swing_frac or 0.5) < nbeats - 0.15:
                # gentle dyad on strong beats
                dy = [x for x in tones if abs(x - lane) >= 2]
                if dy:
                    other = min(dy, key=lambda x: abs(x - lane))
                    notes.append([t, other, 0.6])
    notes.sort(key=lambda n: (n[0], n[1]))
    # durations
    for i, n in enumerate(notes):
        # find next onset strictly after this one
        nxt = None
        for j in range(i + 1, len(notes)):
            if notes[j][0] > n[0] + 1e-6:
                nxt = notes[j][0]
                break
        if nxt is None:
            n[2] = max(0.3, min(2.2, (nbeats - n[0]) * 0.75))
        else:
            gap = nxt - n[0]
            if gap <= 1.2:
                n[2] = max(0.16, min(0.85, gap * 0.82))
            else:
                n[2] = min(1.8, max(0.5, gap * 0.55))
    # event cap: count notes per beat window; thin extra dyads if too dense
    max_notes = max(3, int(event_cap_per_beat * nbeats))
    if len(notes) > max_notes:
        # drop extra notes preferring offbeat duplicates
        notes.sort(key=lambda n: (0 if abs(n[0] - round(n[0])) < 1e-6 else 1, rng.random()))
        keep = notes[:max_notes]
        notes = sorted(keep, key=lambda n: (n[0], n[1]))
    return notes


# ---------------------------------------------------------------- kits

KIT_LANES = {
    "Drums": dict(kick=1, snare=2, hat=3, hatopen=4, ride=5, tomh=6, tomf=7, crash=8),
    "Brushes": dict(kick=1, snare=2, hat=3, hatopen=4, ride=5, tomh=6, tomf=7, crash=8),
    "Congas": dict(low=1, high=2, slap=3, bongo_l=4, bongo_h=5, bell=6, clave=7, shaker=8),
    "Bongos": dict(low=1, high=2, low2=3, high2=4, conga_h=5, bell=6, clave=7, wood=8),
    "Cowbell": dict(soft=1, bell=2, high=3, low=4, clave=5, wood=6, conga_h=7, conga_l=8),
    "Shaker": dict(soft=1, main=2, maracas=3, cabasa=4, fast=5, tamb=6, clave=7, tri=8),
    "Tambourine": dict(soft=1, main=2, fast=3, shaker=4, slow=5, cabasa=6, tri=7, clave=8),
}


def kit_drums(style, meter, nbeats, rng, local_bpm, inst_id):
    L = KIT_LANES.get(inst_id, KIT_LANES["Drums"])
    notes = []
    fast = local_bpm > 185
    veryfast = local_bpm > 220
    swing_frac = {"swing": 0.62, "bebop": 0.62, "ballad": 0.62, "waltz": 0.62}.get(style, 0)
    phrase_bars = 4 if meter != 3 else 4
    total_bars = int(math.ceil(nbeats / meter))
    bar = 0
    while bar * meter < nbeats - 1e-6:
        t0 = bar * meter
        blen = min(meter, nbeats - t0)
        # position conversion for swing offbeats
        def P(off):
            return t0 + (swing_pos(off, swing_frac) if swing_frac and abs(off * 2 - round(off * 2)) < 1e-6 else off)
        phrase_pos = bar % phrase_bars
        is_last = phrase_pos == phrase_bars - 1
        hits = []  # (time, lane)
        if inst_id == "Brushes":
            if style in ("swing", "bebop", "ballad", "waltz"):
                # sweep on every beat, tap on 2 & 4 / offbeats
                for b in range(int(blen)):
                    hits.append((P(float(b)), L["hat"]))  # brush sweep lane 3
                for b in range(int(blen)):
                    if b % 2 == 1:
                        hits.append((P(float(b)), L["snare"]))  # brush tap lane 2
                        hits.append((P(float(b)), L["hatopen"]))  # hat pedal lane 4
                if not fast:
                    for b in range(int(blen)):
                        if rng.random() < 0.18:
                            hits.append((P(b + 0.5), L["snare"]))
                if rng.random() < 0.4:
                    hits.append((P(0.0), L["kick"]))
            else:
                # latin/funk brushes: tap 8ths + sweeps
                for b in range(int(blen)):
                    hits.append((P(float(b)), L["hat"]) if b % 2 == 0 else (P(float(b)), L["snare"]))
                    if b % 2 == 1:
                        hits.append((P(b + 0.0), L["kick"]))
                if not fast:
                    for b in range(int(blen)):
                        if rng.random() < 0.30:
                            hits.append((P(b + 0.5), L["snare"]))
        elif style in ("swing", "bebop", "ballad"):
            # ride cymbal pattern
            for b in range(int(blen)):
                hits.append((P(float(b)), L["ride"]))
            if not fast and style != "ballad":
                for b in range(int(blen)):
                    if b % 2 == 1:
                        hits.append((P(b + 0.5), L["ride"]))
                    elif style == "bebop" and rng.random() < 0.35:
                        hits.append((P(b + 0.5), L["ride"]))
            for b in range(int(blen)):
                if b % 2 == 1:
                    hits.append((P(float(b)), L["hat"]))  # hi-hat foot on 2 & 4
            # snare comping
            for b in range(int(blen)):
                if not fast and rng.random() < (0.18 if style != "ballad" else 0.08):
                    hits.append((P(b + 0.5), L["snare"]))
                if style == "bebop" and not fast and rng.random() < 0.06:
                    hits.append((P(b + 0.25), L["snare"]))
            # feather kick
            if rng.random() < 0.45:
                hits.append((P(0.0), L["kick"]))
            if rng.random() < 0.25:
                hits.append((P(2.0 if meter > 2 else 1.0), L["kick"]))
        elif style == "waltz":
            for b in range(int(blen)):
                hits.append((P(float(b)), L["ride"]))
                if b > 0 and rng.random() < 0.5:
                    hits.append((P(b + 0.5), L["ride"])) if not fast else None
            for b in range(int(blen)):
                if b > 0:
                    hits.append((P(float(b)), L["hat"]))
            if rng.random() < 0.5:
                hits.append((P(0.0), L["kick"]))
        elif style == "latin":
            # latin kit groove: hats 8ths, clave-ish snare, tumbao kick
            use8 = not fast
            for b in range(int(blen)):
                hits.append((P(float(b)), L["hat"]))
                if use8 and rng.random() < 0.5:
                    hits.append((P(b + 0.5), L["hat"]))
            clave = [0.0, 1.5, 3.0] if bar % 2 == 0 else [1.0, 2.5]
            for c in clave:
                if c < blen - 0.05:
                    hits.append((P(c), L["snare"]))
            hits.append((P(0.0), L["kick"]))
            if meter == 4:
                hits.append((P(2.5), L["kick"]))
                if rng.random() < 0.5:
                    hits.append((P(1.5), L["kick"]))
            if rng.random() < 0.45:
                hits.append((P(3.0 if meter > 3 else 2.0), L["hatopen"]))
            if bar % 2 == 1 and not fast and rng.random() < 0.4:
                hits.append((P(3.5), L["snare"]))
        elif style == "funk":
            # hats 16ths only below 126 bpm, 8ths above
            use16 = local_bpm <= 126
            for b in range(int(blen)):
                if use16:
                    for q in (0.0, 0.25, 0.5, 0.75):
                        if q != 0.75 or rng.random() < 0.5:
                            hits.append((P(b + q), L["hat"]))
                else:
                    hits.append((P(float(b)), L["hat"]))
                    if not fast and rng.random() < 0.45:
                        hits.append((P(b + 0.5), L["hat"]))
            for b in (1, 3):
                if b < blen:
                    hits.append((P(float(b)), L["snare"]))
            if rng.random() < 0.2:
                hits.append((P(2.5 if meter > 2 else 1.5), L["snare"]))
            kick_t = rng.choice([[0.0, 2.0], [0.0, 1.5, 2.5], [0.0, 2.25], [0.0, 1.75, 2.75]])
            for k in kick_t:
                if k < blen - 0.05:
                    hits.append((P(k), L["kick"]))
            if rng.random() < 0.25:
                hits.append((P(3.5 if meter > 3 else 2.5), L["hatopen"]))
        else:  # straight / fusion
            for b in range(int(blen)):
                hits.append((P(float(b)), L["hat"]))
                if not fast:
                    hits.append((P(b + 0.5), L["hat"]))
            for b in (1, 3):
                if b < blen:
                    hits.append((P(float(b)), L["snare"]))
            hits.append((P(0.0), L["kick"]))
            if meter == 4 and rng.random() < 0.6:
                hits.append((P(2.5), L["kick"]))
        # phrase fills (last bar of phrase, last beat or two)
        fill = None
        if is_last and bar > 0 and blen >= 2:
            if style == "ballad":
                if rng.random() < 0.35:
                    fill = [(blen - 1.0, L["snare"]), (blen - 0.5, L["tomh"])]
            elif rng.random() < 0.65:
                if fast:
                    fill = [(blen - 1.0, L["snare"]), (blen - 0.5, L["tomh"])]
                elif meter >= 3 and rng.random() < 0.5:
                    fill = [(blen - 1.0, L["snare"]), (blen - 0.5, L["tomh"]),
                            (blen - 0.25, L["tomf"])]
                else:
                    fill = [(blen - 1.0, L["snare"]), (blen - 0.75, L["snare"]),
                            (blen - 0.5, L["tomh"]), (blen - 0.25, L["tomf"])]
        if fill:
            for off, lane in fill:
                if off >= 0:
                    hits.append((P(off) if abs(off * 2 - round(off * 2)) < 1e-6 else t0 + off, lane))
        # rare crash accent at the start of every other phrase
        if phrase_pos == 0 and bar > 0 and style != "ballad":
            if rng.random() < (0.22 if inst_id == "Brushes" else 0.45):
                hits.append((P(0.0), L["crash"]))
        for ht, lane in hits:
            if t0 - 1e-6 <= ht < t0 + blen - 0.02:
                notes.append([ht, lane, 0.12])
        bar += 1
    notes.sort(key=lambda n: n[0])
    # remove duplicate lane hits at nearly the same time
    ded = []
    for n in notes:
        if ded and abs(ded[-1][0] - n[0]) < 1e-4 and ded[-1][1] == n[1]:
            continue
        ded.append(n)
    return ded


def kit_perc(inst_id, style, meter, nbeats, rng, local_bpm):
    L = KIT_LANES.get(inst_id, KIT_LANES["Congas"])
    notes = []
    total_bars = int(math.ceil(nbeats / meter))
    bar = 0
    fast = local_bpm > 175
    veryfast = local_bpm > 210
    while bar * meter < nbeats - 1e-6:
        t0 = bar * meter
        blen = min(meter, nbeats - t0)
        hits = []
        if inst_id == "Congas":
            if meter == 4:
                # tumbao-ish 2 bar pattern
                if bar % 2 == 0:
                    pat = [(0.0, L["low"]), (1.0, L["slap"]), (1.5, L["low"]),
                           (2.0, L["high"]), (3.0, L["slap"]), (3.5, L["low"])]
                else:
                    pat = [(0.0, L["low"]), (0.75, L["high"]), (1.0, L["slap"]),
                           (1.5, L["low"]), (2.0, L["high"]), (2.5, L["slap"]),
                           (3.0, L["high"]), (3.5, L["low"])]
                if fast:
                    pat = [(0.0, L["low"]), (1.0, L["slap"]), (2.0, L["high"]),
                           (3.0, L["slap"]), (3.5, L["low"])]
            else:
                pat = [(0.0, L["low"]), (1.0, L["high"]), (1.5, L["slap"]), (2.0, L["high"])]
                pat = [(p, l) for p, l in pat if p < blen - 0.05]
            hits.extend(pat)
            if bar % 4 == 0 and rng.random() < 0.45:
                hits.append((0.0, L["bell"]))
            if not veryfast and bar % 4 == 3 and blen >= 2 and rng.random() < 0.55:
                # repique fill at phrase end
                hits.append((blen - 0.75, L["high"]))
                hits.append((blen - 0.5, L["slap"]))
                hits.append((blen - 0.25, L["high"]))
        elif inst_id == "Bongos":
            if fast:
                pat = [(0.0, L["low"]), (1.0, L["high"]), (2.0, L["low2"]),
                       (3.0, L["high"]), (3.5, L["high2"])]
            elif bar % 2 == 0:
                pat = [(0.0, L["low"]), (0.75, L["high"]), (1.5, L["low2"]),
                       (2.0, L["high"]), (2.75, L["high2"]), (3.5, L["low"])]
            else:
                pat = [(0.0, L["low"]), (0.5, L["high"]), (1.5, L["low2"]),
                       (2.0, L["high"]), (2.5, L["conga_h"]), (3.0, L["low"]),
                       (3.5, L["high2"])]
            hits.extend([(p, l) for p, l in pat if p < blen - 0.05])
            if bar % 4 == 3 and blen >= 2 and rng.random() < 0.45 and not fast:
                hits.append((blen - 0.5, L["high"]))
                hits.append((blen - 0.25, L["low2"]))
        elif inst_id == "Cowbell":
            # steady pulse with accents on other pieces
            for b in range(int(blen)):
                hits.append((float(b), L["bell"]))
                if not fast and rng.random() < 0.4:
                    hits.append((b + 0.5, L["low"] if (b % 2 == 0) else L["soft"]))
            if bar % 2 == 0:
                for p, l in ((1.5, L["clave"]), (3.0, L["high"])):
                    if p < blen - 0.05:
                        hits.append((p, l))
            else:
                for p, l in ((1.0, L["low"]), (2.5, L["clave"])):
                    if p < blen - 0.05:
                        hits.append((p, l))
        elif inst_id == "Shaker":
            for b in range(int(blen)):
                hits.append((float(b), L["main"]))
                if not fast:
                    if rng.random() < 0.7:
                        hits.append((b + 0.5, L["soft"]))
                    if not veryfast and local_bpm <= 120 and rng.random() < 0.2:
                        hits.append((b + 0.25, L["fast"]))
            if bar % 4 == 0:
                hits.append((0.0, L["tamb"]))
        elif inst_id == "Tambourine":
            for b in range(int(blen)):
                hits.append((float(b), L["main"] if b % 2 == 0 else L["soft"]))
                if not fast and rng.random() < 0.55:
                    hits.append((b + 0.5, L["shaker"]))
            if bar % 2 == 0:
                hits.append((0.0, L["tri"]))
        else:
            for b in range(int(blen)):
                hits.append((float(b), L["main"]))
        for ht, lane in hits:
            if -1e-6 <= ht < blen - 0.02:
                notes.append([t0 + ht, lane, 0.1])
        bar += 1
    notes.sort(key=lambda n: n[0])
    ded = []
    for n in notes:
        if ded and abs(ded[-1][0] - n[0]) < 1e-4 and ded[-1][1] == n[1]:
            continue
        ded.append(n)
    return ded


# ---------------------------------------------------------------- patcher / cap

def patch_windows(notes, cStart, mStart, tm, segs, windows, is_kit, inst_id, rng):
    """Make sure every window (rel clock beats) has enough onsets. notes mutate in place."""
    if not windows:
        return 0
    added = 0
    kit_lane = {"Drums": [2, 6, 7, 2], "Brushes": [3, 2, 3, 2]}.get(inst_id, [2, 1, 3, 2])
    for rel0, rel1 in sorted(windows):
        wlen = rel1 - rel0
        if wlen < 3.0:
            continue
        target = 8 if wlen >= 7.5 else max(3, int(math.ceil(wlen * 0.95)))
        inside = [n for n in notes if rel0 - 1e-6 <= n[0] < rel1 - 1e-6]
        need = target - len(inside)
        if need <= 0:
            continue
        step = wlen / (target + 0.7)
        k = 0
        tries = 0
        while need > 0 and tries < target * 3:
            pos = rel0 + step * (0.55 + k)
            k += 1
            tries += 1
            if pos >= rel1 - 0.08:
                k = 0
                step *= 0.8
                if step < 0.22:
                    break
                continue
            if any(abs(n[0] - pos) < max(0.16, step * 0.45) for n in notes):
                continue
            dur = max(0.12, min(0.6, step * 0.62)) if not is_kit else 0.1
            if is_kit:
                lane = kit_lane[rng.randrange(len(kit_lane))]
            else:
                seg = make_seg_lookup(segs, cStart + pos) if segs else None
                if seg is None:
                    continue
                tones = chord_tones(seg)
                prev = [n for n in notes if n[0] <= pos]
                ref = prev[-1][1] if prev else 4
                lane = min(tones, key=lambda x: (abs(x - ref), -x))
            dur = min(dur, max(0.08, rel1 - pos - 0.02))
            notes.append([round(pos, 3), lane, round(dur, 3)])
            need -= 1
            added += 1
    return added


def cap_kit_events(notes, dur_sec, max_ev_per_sec=16.0):
    limit = int(max_ev_per_sec * max(0.0, dur_sec) / 2.0)
    if len(notes) <= limit or limit <= 0:
        return notes
    notes = sorted(notes, key=lambda n: (n[0], n[1]))

    def score(n):
        t, lane, dur = n
        on = abs(t - round(t)) < 1e-3
        s = 0
        if lane in (1, 2, 8):
            s += 4
        elif lane in (3, 5):
            s += 2
        if on:
            s += 2
        if abs(t * 2 - round(t * 2)) < 1e-3:
            s += 1
        return s

    while len(notes) > limit:
        need = len(notes) - limit
        scores = [score(n) for n in notes]
        low = min(scores)
        idx = [i for i, s in enumerate(scores) if s == low]
        if need >= len(idx):
            drop = set(idx)
        else:
            drop = set(idx[int((k + 0.5) * len(idx) / need)] for k in range(need))
        notes = [n for i, n in enumerate(notes) if i not in drop]
    return notes


def cap_rate_events(notes, sec_per_beat, max_per_sec=6.5):
    kept = []
    win = []
    for n in notes:
        sec = n[0] * sec_per_beat
        win = [w for w in win if sec - w <= 1.0]
        if len(win) >= max_per_sec:
            continue
        kept.append(n)
        win.append(sec)
    return kept


def fill_long_gaps(notes, max_gap, is_kit, segs, cStart):
    """Keep gaps under the 2-char delta limit of the data format."""
    if not notes:
        return notes
    fixed = [notes[0]]
    for n in notes[1:]:
        base = fixed[-1][0]
        gap = n[0] - base
        if gap > max_gap:
            steps = int(math.ceil(gap / max_gap))
            for j in range(1, steps):
                t = round(base + gap * j / steps, 3)
                if is_kit:
                    lane = 3
                else:
                    seg = make_seg_lookup(segs, cStart + t) if segs else None
                    tones = chord_tones(seg) if seg else [1, 3, 5, 8]
                    lane = tones[j % len(tones)]
                fixed.append([t, lane, 0.1 if is_kit else 0.25])
        fixed.append(n)
    return fixed


# ---------------------------------------------------------------- build solos

def load_meta():
    insts = json.load(open(os.path.join(ROOT, "dump", "improv_instruments.json")))
    chairs = json.load(open(os.path.join(ROOT, "dump", "improv_chairs.json")))
    chair_ids = [c["id"] for c in chairs]
    return insts, chairs, chair_ids


def build():
    insts, chairs, chair_ids = load_meta()
    solos = {}
    stats = Counter()
    errors = []
    song_files = sorted(glob.glob(os.path.join(IMPROV, "*.json")))
    for fi, path in enumerate(song_files):
        meta = json.load(open(path))
        sid = meta["id"]
        sd_path = os.path.join(SONGDATA, sid + ".json")
        tm = None
        if os.path.exists(sd_path):
            sd = json.load(open(sd_path))
            tm = build_tempo_map(sd)
        meter = meta.get("meter") or 4
        style = style_of(meta)
        base_bpm = meta.get("bpm") or 120
        clock_sec = 60.0 / max(30.0, float(base_bpm))
        solos[sid] = {}
        wins_by_slot = defaultdict(set)
        for ch in meta.get("chairs", {}).values():
            for w in ch.get("windows") or []:
                wins_by_slot[w["slot"]].add((round(w["startBeat"] - w["slotStart"], 4),
                                              round(w["endBeat"] - w["slotStart"], 4)))
        for slot in meta.get("slots", []):
            si = slot["index"]
            slot_key = "slot:%d" % si
            maps = meta.get("maps", {}).get(slot_key)
            if not maps:
                continue
            cStart, cEnd = slot["startBeat"], slot["endBeat"]
            if slot.get("qStart") is not None and slot.get("qEnd") is not None:
                mStart, mEnd = slot["qStart"], slot["qEnd"]
            else:
                mStart, mEnd = cStart, cEnd
            # local bpm at slot start
            if tm:
                d = to_clock(tm, mStart + 1.0) - to_clock(tm, mStart)
                local_bpm = base_bpm / max(0.05, d)
            else:
                local_bpm = base_bpm
            local_bpm = max(50.0, min(300.0, local_bpm))
            slot_info = {"mStart": mStart, "mEnd": mEnd}
            for inst_id, m in maps.items():
                inst = dict(insts.get(inst_id, {}))
                inst["id"] = inst_id
                if not inst:
                    errors.append((sid, si, inst_id, "no inst data"))
                    continue
                seed = zlib.crc32(("%s|%s|%d" % (sid, inst_id, si)).encode()) & 0xffffffff
                rng = random.Random(seed)
                if style == "swing" and meta.get("feel", "").lower() == "shuffle":
                    style_use = "swing"
                else:
                    style_use = style
                if m.get("kit"):
                    if inst_id == "Drums" or inst_id == "Brushes":
                        notes = kit_drums(style_use, meter, mEnd - mStart, rng, local_bpm, inst_id)
                    else:
                        notes = kit_perc(inst_id, style_use, meter, mEnd - mStart, rng, local_bpm)
                    for n in notes:
                        n[2] = 0.1
                else:
                    segs = m.get("segs") or []
                    if not segs:
                        errors.append((sid, si, inst_id, "no segs"))
                        continue
                    if inst_id in ("UprightBass", "ElectricBass"):
                        notes = bass_events(segs, inst, meta, slot_info, tm, style_use, rng, local_bpm)
                    elif inst.get("mono"):
                        notes = melodic_events(segs, inst, meta, slot_info, tm, style_use, rng, local_bpm)
                    else:
                        notes = keys_events(segs, inst, meta, slot_info, tm, style_use, rng, local_bpm)
                # convert to clock beats relative to slot start
                out = []
                for t, lane, dur in notes:
                    if t < -1e-6 or t >= (mEnd - mStart) - 0.05:
                        continue
                    c0 = to_clock(tm, mStart + t) - cStart
                    c1 = to_clock(tm, mStart + min(mEnd - mStart, t + max(dur, 0.05))) - cStart
                    c0 = round(c0, 3)
                    cd = round(max(0.05, c1 - c0), 3)
                    if c0 < -0.01 or c0 > (cEnd - cStart) + 0.01:
                        continue
                    out.append([c0, int(lane), cd])
                out.sort(key=lambda n: (n[0], n[1]))
                segs = m.get("segs") or []
                is_kit = bool(m.get("kit"))
                slot_wins = sorted(wins_by_slot.get(si, ()))
                patch_windows(out, cStart, mStart, tm, segs, slot_wins, is_kit, inst_id, rng)
                out.sort(key=lambda n: (n[0], n[1]))
                slot_sec = (cEnd - cStart) * clock_sec
                if is_kit:
                    kit_cap = 12.0 if inst_id in ("Drums", "Brushes") else 9.5
                    out = cap_kit_events(out, slot_sec, kit_cap)
                elif inst.get("mono") or inst_id in ("UprightBass", "ElectricBass"):
                    # trim durations so mono notes never overlap, clip at slot end
                    slen = cEnd - cStart
                    for i, n in enumerate(out):
                        if i + 1 < len(out) and out[i + 1][0] > n[0] + 1e-6:
                            n[2] = max(0.06, min(n[2], out[i + 1][0] - n[0] - 0.02))
                        n[2] = max(0.06, min(n[2], slen - n[0] - 0.01))
                else:
                    slen = cEnd - cStart
                    for n in out:
                        n[2] = max(0.06, min(n[2], slen - n[0] - 0.01))
                out = cap_rate_events(out, clock_sec, 6.5)
                out = fill_long_gaps(out, 12.0, is_kit, segs, cStart)
                slen = cEnd - cStart
                if is_kit:
                    for n in out:
                        n[2] = 0.1
                elif inst.get("mono") or inst_id in ("UprightBass", "ElectricBass"):
                    for i, n in enumerate(out):
                        if i + 1 < len(out) and out[i + 1][0] > n[0] + 1e-6:
                            n[2] = max(0.06, min(n[2], out[i + 1][0] - n[0] - 0.02))
                        n[2] = max(0.06, min(n[2], slen - n[0] - 0.01))
                else:
                    for n in out:
                        n[2] = max(0.06, min(n[2], slen - n[0] - 0.01))
                out.sort(key=lambda n: (n[0], n[1]))
                solos[sid].setdefault(inst_id, {})[str(si)] = {
                    "notes": out,
                    "style": style_use,
                    "bpm": round(local_bpm, 1),
                    "beats": round(cEnd - cStart, 2),
                }
                stats["solos"] += 1
                stats["notes"] += len(out)
        if (fi + 1) % 20 == 0:
            print("generated", fi + 1, "songs", stats["solos"], "solos", stats["notes"], "notes", flush=True)
    return solos, stats, errors


# ---------------------------------------------------------------- encode

def encode_solo(notes):
    """notes: [[clockOffsetBeats, lane, clockDurBeats], ...] sorted.
    Layout per note: 2 base36 delta centibeats, 1 base36 lane-1 (0..7), 2 base36 dur centibeats."""
    parts = []
    prev = 0
    for off, lane, dur in notes:
        cb = int(round(off * 100))
        delta = max(0, cb - prev)
        if delta > 1295:
            raise ValueError("delta too big %d" % delta)
        dcb = int(round(dur * 100))
        dcb = max(6, min(1295, dcb))
        parts.append(b36(delta, 2) + b36(max(0, min(7, lane - 1)), 1) + b36(dcb, 2))
        prev = cb
    return "".join(parts)


def main():
    os.makedirs(OUT, exist_ok=True)
    solos, stats, errors = build()
    print("build done", dict(stats), "errors", len(errors))
    for e in errors[:10]:
        print("ERR", e)
    # encode all
    enc = {}
    total_chars = 0
    for sid, insts in solos.items():
        enc[sid] = {}
        for inst_id, slots in insts.items():
            enc[sid][inst_id] = {}
            for si, sd in slots.items():
                try:
                    s = encode_solo(sd["notes"])
                except ValueError as e:
                    print("ENCODE ERR", sid, inst_id, si, e)
                    s = ""
                enc[sid][inst_id][si] = s
                total_chars += len(s)
    print("encoded chars", total_chars, "bytes")
    # write raw solos json (compact)
    with open(os.path.join(OUT, "solos.json"), "w") as f:
        json.dump(solos, f, separators=(",", ":"))
    # write Luau data parts at repo root
    PARTS = 4
    part_entries = [[] for _ in range(PARTS)]
    part_size = [0] * PARTS
    def lua_str(s):
        return '"' + s.replace('\\', '\\\\').replace('"', '\\"') + '"'
    for sid in sorted(enc):
        insts_enc = enc[sid]
        sz = sum(len(s) + len(iid) + len(si) + 20 for iid, sl in insts_enc.items() for si, s in sl.items()) + len(sid) + 20
        pi = part_size.index(min(part_size))
        part_size[pi] += sz
        chunks = []
        for iid in sorted(insts_enc):
            chunks.append("%s={%s}" % (iid, ",".join("[%s]=%s" % (lua_str(si), lua_str(s)) for si, s in sorted(insts_enc[iid].items(), key=lambda kv: int(kv[0])))))
        part_entries[pi].append("[%s]={%s}" % (lua_str(sid), ",".join(chunks)))
    for pi in range(PARTS):
        body = ("-- Jazz Band Simulator improv solo data, part %d of %d.\n"
                "-- Generated by tools/gen_solos.py. Do not edit by hand.\n"
                "return {%s}\n") % (pi + 1, PARTS, ",".join(part_entries[pi]))
        with open(os.path.join(ROOT, "ImprovData_%d.luau" % (pi + 1)), "w") as f:
            f.write(body)
        print("wrote ImprovData_%d.luau" % (pi + 1), len(body), "chars", len(part_entries[pi]), "songs")
    # roundtrip sanity: decoded notes == source notes (centibeat rounding)
    bad = 0
    checked = 0
    for sid, insts_enc in enc.items():
        for iid, sl in insts_enc.items():
            for si, s in sl.items():
                src = solos[sid][iid][si]["notes"]
                if len(s) != 5 * len(src):
                    bad += 1
                    continue
                prev = 0
                for k, (off, lane, dur) in enumerate(src):
                    chunk = s[k * 5:k * 5 + 5]
                    d = int(chunk[0:2], 36)
                    ln = int(chunk[2], 36) + 1
                    du = int(chunk[3:5], 36)
                    prev += d
                    if abs(prev - off * 100) > 1 or ln != lane:
                        bad += 1
                checked += 1
    print("roundtrip checked", checked, "bad", bad)


if __name__ == "__main__":
    main()
