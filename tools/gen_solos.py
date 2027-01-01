#!/usr/bin/env python3
"""Generate improvised solos for Jazz Band Simulator (159 songs x all chairs).

Reads dump/improv and dump/data/SongData, writes:
  tools/out/solos.json        full generated solos + stats
  tools/out/ImprovData.luau   compact runtime data table
  tools/out/report.txt        judge summary

Solos are built from phrases with their own pace: slow held notes, relaxed
swing lines, fast runs, pickups and breaks. Speeds vary inside each solo and
between solos. Note choices use the game's lane maps but are not locked to the
tune: chord tones mark anchors, and passing tones, leaps, riffs and runs are
chosen freely.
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
            notes[i][2] = max(0.06, min(dur, gap - 0.04))
    return notes


def clamp_lane(x):
    return max(1, min(8, int(round(x))))


def _moved(cur, d, step):
    cand = cur + d * step
    if cand < 1 or cand > 8:
        d = -d
        cand = cur + d * step
    if cand < 1 or cand > 8:
        cand = clamp_lane(cand)
    return cand, d


class Voice:
    """Picks lanes for one solo line. Chromatic-agnostic: lanes are scale degrees."""

    def __init__(self, inst_id, style, rng, center=4.5, low=False, busy=1.0):
        self.inst_id = inst_id
        self.style = style
        self.rng = rng
        self.center = center
        self.low = low
        self.busy = busy
        self.cur = None
        self.rep = 0
        self.dir = rng.choice((-1, 1))

    def _set(self, lane):
        lane = clamp_lane(lane)
        if self.cur is not None and lane == self.cur:
            self.rep += 1
        else:
            self.rep = 1
        if self.cur is not None and lane != self.cur:
            self.dir = 1 if lane > self.cur else -1
        self.cur = lane
        return lane

    def anchor(self, seg, target=None, color=None):
        rng = self.rng
        tones = chord_tones(seg)
        if target is None:
            if self.cur is None:
                target = self.center + rng.uniform(-1.3, 1.3)
            else:
                target = self.cur + self.dir * rng.choice((1, 2, 2, 3, 3, 4))
        c = rng.random() if color is None else color
        pool = tones
        if len(tones) > 2 and rng.random() < c:
            inner = [t for t in tones if t not in (1, 8)]
            if inner:
                pool = inner
        cands = sorted(pool, key=lambda t: (abs(t - target), rng.random()))
        lane = cands[0]
        if lane == self.cur and self.rep >= 1:
            alt = [t for t in cands if t != self.cur]
            if not alt:
                alt = [t for t in tones if t != self.cur]
            if alt and (self.rep >= 2 or rng.random() < (0.35 if self.low else 0.85)):
                lane = alt[0]
        return self._set(lane)

    def free(self, seg, strong=False, target=None, leap=False, repeat=None):
        rng = self.rng
        if self.cur is None:
            return self.anchor(seg, target)
        tones = set(chord_tones(seg))
        rep = (0.06 if self.low else 0.08) if repeat is None else repeat
        if rng.random() < rep and self.rep < 2:
            return self._set(self.cur)
        if leap or rng.random() < (0.14 if not self.low else 0.10):
            step = rng.choice((3, 3, 4, 4, 5, 6))
        else:
            r = rng.random()
            if self.low:
                step = 1 if r < 0.56 else (2 if r < 0.84 else 3)
            else:
                step = 1 if r < 0.46 else (2 if r < 0.72 else (3 if r < 0.88 else 4))
        d = self.dir if rng.random() < 0.70 else -self.dir
        cand, d = _moved(self.cur, d, step)
        if strong and cand not in tones and rng.random() < 0.40:
            near = [t for t in tones if abs(t - cand) <= 1]
            if near:
                cand = min(near, key=lambda t: (abs(t - cand), rng.random()))
        elif not strong and cand in tones and rng.random() < 0.42:
            # passing/color tone on a weak beat, resolves at the next anchor
            alt = cand + (1 if cand <= self.cur else -1)
            if 1 <= alt <= 8 and alt not in tones:
                cand = alt
        if target is not None and abs(cand - target) > 3.5 and rng.random() < 0.45:
            cand, d = _moved(self.cur, 1 if target > self.cur else -1, 1)
        if cand == self.cur and self.rep >= 2:
            cand, d = _moved(self.cur, d if d else self.dir, 1)
        return self._set(cand)

    def run_step(self, seg, mode="scale", direction=None, finish=False):
        rng = self.rng
        if self.cur is None:
            return self.anchor(seg)
        if finish:
            return self.anchor(seg, target=self.cur)
        d = self.dir if direction is None else direction
        if direction is None and rng.random() < 0.22:
            d = -d
        tones = sorted(set(chord_tones(seg)))
        cand = None
        if mode == "arp" and len(tones) >= 2:
            nxt = [t for t in tones if (t > self.cur if d > 0 else t < self.cur)]
            if nxt:
                cand = nxt[0] if d > 0 else nxt[-1]
            else:
                d = -d
                back = [t for t in tones if (t > self.cur if d > 0 else t < self.cur)]
                if back:
                    cand = back[0] if d > 0 else back[-1]
        elif mode == "penta":
            penta = [1, 3, 5, 7, 8]
            nxt = [t for t in penta if (t > self.cur if d > 0 else t < self.cur)]
            if nxt:
                cand = nxt[0] if d > 0 else nxt[-1]
            else:
                d = -d
                back = [t for t in penta if (t > self.cur if d > 0 else t < self.cur)]
                if back:
                    cand = back[0] if d > 0 else back[-1]
        if cand is None:
            step = 2 if (mode == "scale2" or rng.random() < 0.12) else 1
            cand, d = _moved(self.cur, d, step)
        cand = clamp_lane(cand)
        self.dir = d
        return self._set(cand)


PHRASE_WEIGHTS = {
    "swing":    {"slow": 0.10, "med": 0.38, "fast": 0.31, "answer": 0.16, "space": 0.05},
    "bebop":    {"slow": 0.07, "med": 0.30, "fast": 0.42, "answer": 0.15, "space": 0.06},
    "straight": {"slow": 0.12, "med": 0.39, "fast": 0.25, "answer": 0.17, "space": 0.07},
    "latin":    {"slow": 0.11, "med": 0.31, "fast": 0.36, "answer": 0.16, "space": 0.06},
    "funk":     {"slow": 0.10, "med": 0.31, "fast": 0.37, "answer": 0.16, "space": 0.06},
    "ballad":   {"slow": 0.28, "med": 0.38, "fast": 0.11, "answer": 0.15, "space": 0.08},
    "waltz":    {"slow": 0.20, "med": 0.38, "fast": 0.23, "answer": 0.13, "space": 0.06},
}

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


def plan_phrases(nbeats, meter, style, rng, busy=1.0, weights=None, fast_name="fast",
                 slow_names=("slow", "space"), require_fast=True, require_slow=True):
    """Split the solo into 1-3 bar phrases and give each a pace/type."""
    w = dict(weights or PHRASE_WEIGHTS.get(style, PHRASE_WEIGHTS["straight"]))
    if fast_name in w:
        w[fast_name] *= 0.55 + 0.45 * busy
    for k in slow_names:
        if k in w:
            w[k] *= 1.15 - 0.15 * busy
    if nbeats < 8:
        if "space" in w:
            w["space"] = 0.0
        if "slow" in w:
            w["slow"] *= 0.35
    if nbeats <= 2 * meter:
        phrases = [[0.0, nbeats, None]]
    else:
        phrases = []
        t = 0.0
        while t < nbeats - 1e-6:
            rem = nbeats - t
            bars = 2 if rng.random() < 0.68 else 1
            if meter >= 4 and rem >= 14 and rng.random() < 0.12:
                bars = 3
            plen = bars * meter
            if plen >= rem - 0.7:
                plen = rem
            phrases.append([t, t + plen, None])
            t += plen
    types = []
    prev, run = None, 0
    for _ in phrases:
        pool = dict(w)
        if run >= 2 and prev in pool:
            pool[prev] = 0.0
        tot = sum(pool.values())
        if tot <= 0:
            pool = dict(w)
            tot = sum(pool.values())
        r = rng.random() * tot
        acc = 0.0
        pick_t = max(pool, key=lambda k: pool[k])
        for k, v in pool.items():
            acc += v
            if r <= acc:
                pick_t = k
                break
        if pick_t == "space" and (not types or types[-1] == "space"):
            for alt in ("answer", "comp", "med", "walk"):
                if alt in w:
                    pick_t = alt
                    break
        if pick_t == prev:
            run += 1
        else:
            prev, run = pick_t, 1
        types.append(pick_t)
    if len(types) >= 2 and require_fast and fast_name in w and fast_name not in types:
        cand = [i for i in range(len(types)) if types[i] in ("med", "walk", "comp", "slow", "answer", "space")]
        if not cand:
            cand = list(range(len(types)))
        types[rng.choice(cand)] = fast_name
    if len(types) >= 2 and require_slow and any(k in w for k in slow_names):
        if not any(t in slow_names for t in types):
            cand = [i for i in range(len(types)) if types[i] in ("med", "walk", "comp", "answer")]
            if not cand:
                cand = list(range(len(types)))
            avail = [k for k in slow_names if k in w]
            types[rng.choice(cand)] = rng.choice(avail)
    if types and types[0] == "space":
        for alt in ("answer", "comp", "med", "walk", "slow"):
            if alt in w:
                types[0] = alt
                break
    for i, ph in enumerate(phrases):
        ph[2] = types[i]
    return phrases


def make_ctx(segs, meta, slot, tm, style, local_bpm):
    mStart, mEnd = slot["mStart"], slot["mEnd"]
    return {
        "segs": segs, "tm": tm, "mStart": mStart, "nbeats": mEnd - mStart,
        "meter": meta["meter"], "swing": is_swung(style, meta),
        "local_bpm": local_bpm, "end": mEnd - mStart, "style": style,
    }


def seg_at_time(ctx, t):
    segs = ctx["segs"]
    if not segs:
        return None
    return make_seg_lookup(segs, to_clock(ctx["tm"], ctx["mStart"] + t))


def run_unit(rng, local_bpm, allow_16th=True, allow_8th=True):
    spb = 60.0 / max(1.0, local_bpm)
    opts = []
    if allow_16th and 0.25 * spb >= 0.095:
        opts.append((0.25, True))
    if (1.0 / 3.0) * spb >= 0.095:
        opts.append((1.0 / 3.0, True))
    if allow_8th:
        opts.append((0.5, False))
    if not opts:
        opts.append((0.5, False))
    return rng.choice(opts)


def add_run(notes, voice, ctx, t_start, t_limit, k, unit, mode, straight=True, finish=True):
    rng = voice.rng
    if k < 2:
        return t_start
    sw = ctx["swing"]
    slot_end = ctx["end"]
    limit = min(t_limit if t_limit is not None else slot_end, slot_end)
    last = t_start
    placed = 0
    for i in range(k):
        tt = t_start + i * unit
        if not straight and sw and abs(tt * 2 - round(tt * 2)) < 1e-6:
            tt = swing_pos(tt, sw)
        if tt >= limit - 0.06 or tt >= slot_end - 0.04:
            break
        s = seg_at_time(ctx, tt)
        if s is None:
            continue
        if placed == 0:
            lane = voice.anchor(s)
        elif i == k - 1 and finish:
            lane = voice.run_step(s, mode, finish=True)
        else:
            lane = voice.run_step(s, mode)
        placed += 1
        dur = unit * rng.uniform(0.62, 0.82)
        dur = max(0.07, min(dur, slot_end - tt - 0.01))
        notes.append([tt, lane, dur])
        last = tt
    return last + unit


def bridge_gaps(notes, voice, ctx, is_bass=False):
    """Fill dead air with held connecting tones, keeping rests natural and short."""
    rng = voice.rng
    spb = 60.0 / max(1.0, ctx.get("local_bpm", 120.0))
    max_sil_sec = 0.50 if is_bass else 0.62
    max_sil = max(0.5, min(2.4, max_sil_sec / max(0.05, spb)))
    end = ctx["end"]
    out = [list(x[:3]) for x in notes]
    if not out:
        s = seg_at_time(ctx, 0.0)
        if s is not None:
            lane = voice.anchor(s, target=1.0 if is_bass else None, color=0.2)
            return [[0.0, lane, min(2.0, max(0.2, end - 0.1))]]
        return out
    out.sort(key=lambda n: (n[0], n[1]))

    def add_anchor(t, dur):
        if t < 0.0 or t >= end - 0.1 or dur < 0.08:
            return False
        s = seg_at_time(ctx, t)
        if s is None:
            return False
        if is_bass:
            lane = voice.anchor(s, target=rng.choice((1.0, 1.0, 3.0, 5.0, 8.0)), color=0.2)
        else:
            lane = voice.anchor(s, color=0.4)
        if lane == voice.cur and voice.rep >= 3:
            alt = [x for x in chord_tones(s) if x != lane]
            if alt:
                lane = voice._set(min(alt, key=lambda x: abs(x - lane)))
        out.append([t, lane, max(0.08, min(dur, end - t - 0.02))])
        return True

    first = min(n[0] for n in out)
    if first > max_sil + 0.1:
        add_anchor(0.0, min(1.8, first - max_sil * 0.5))
    guard = 0
    while guard < 180:
        guard += 1
        out.sort(key=lambda n: (n[0], n[1]))
        merged = []
        for n in out:
            if merged and abs(n[0] - merged[-1][0]) < 1e-4:
                merged[-1][1] = max(merged[-1][1], n[0] + n[2])
            else:
                merged.append([n[0], n[0] + n[2]])
        worst = None
        for i in range(len(merged) - 1):
            sil = merged[i + 1][0] - merged[i][1]
            if sil > max_sil + 1e-6 and (worst is None or sil > worst[0]):
                worst = (sil, merged[i][1], merged[i + 1][0])
        if worst is None:
            break
        _, a, b = worst
        mid = (a + b) / 2.0
        dur = max(0.18, min(2.2, (b - mid) - 0.06))
        if not add_anchor(mid, dur):
            break
    out.sort(key=lambda n: (n[0], n[1]))
    return out


def decorate_octaves(notes, inst_id, rng):
    """Use the octave-up key for run peaks and high climax notes (non-kit only)."""
    out = [list(x[:3]) + [0] for x in notes]
    if not out:
        return out
    out.sort(key=lambda n: (n[0], n[1]))
    is_bass = inst_id in ("UprightBass", "ElectricBass")
    groups = []
    for i, n in enumerate(out):
        t = round(n[0], 3)
        if groups and abs(groups[-1][0] - t) < 1e-3:
            groups[-1][1].append(i)
            groups[-1][2] = max(groups[-1][2], n[2])
        else:
            groups.append([t, [i], n[2]])
    total = len(out)
    if total < 8 and is_bass:
        return out
    budget = max(1, int(round(total * (0.06 if is_bass else 0.11))))
    if total < 8:
        budget = 1
    used = 0
    marked = set()
    runs = []
    i = 0
    while i < len(groups):
        j = i
        while j + 1 < len(groups) and 0.0 <= groups[j + 1][0] - groups[j][0] <= 0.68:
            j += 1
        if j - i + 1 >= 3:
            runs.append((i, j))
        i = j + 1
    if runs:
        want = 1 if len(runs) == 1 else rng.randint(1, max(1, min(len(runs), max(1, budget // 2))))
        attempts = 0
        while want > 0 and attempts < len(runs) * 2:
            attempts += 1
            a, b = runs[rng.randrange(len(runs))]
            take = rng.randint(2, min(4, b - a + 1))
            take = min(take, budget - used)
            if take < 2:
                break
            idxs = list(range(b - take + 1, b + 1))
            if any(g in marked for g in idxs):
                continue
            if rng.random() < (0.55 if is_bass else 0.85):
                for g in idxs:
                    for ni in groups[g][1]:
                        out[ni][3] = 1
                    marked.add(g)
                    used += len(groups[g][1])
                want -= 1
    long_g = [g for g in range(len(groups)) if groups[g][2] >= 1.1 and g not in marked]
    rng.shuffle(long_g)
    for g in long_g:
        if used + len(groups[g][1]) > budget:
            break
        if any(abs(g - mg) <= 1 for mg in marked):
            continue
        if rng.random() < (0.30 if is_bass else 0.5):
            for ni in groups[g][1]:
                out[ni][3] = 1
            marked.add(g)
            used += len(groups[g][1])
    if used == 0 and budget >= 1:
        cands = [g for g in range(len(groups)) if groups[g][2] >= 0.5]
        if cands:
            g = max(cands, key=lambda x: (len(groups[x][1]) == 1, groups[x][2], rng.random()))
            if len(groups[g][1]) <= budget:
                for ni in groups[g][1]:
                    out[ni][3] = 1
    return out


def _line_phrase(notes, voice, ctx, t0, t1, ptype, dyad_chance=0.0):
    rng = voice.rng
    swing = ctx["swing"]
    bpm = ctx["local_bpm"]
    length = t1 - t0
    limit = min(t1, ctx["end"])

    def sp(t):
        if swing and abs(t * 2 - round(t * 2)) < 1e-6:
            return swing_pos(t, swing)
        return t

    def maybe_dyad(t, s, lane, dur):
        if dyad_chance <= 0 or rng.random() >= dyad_chance or dur < 0.25:
            return
        tones = [x for x in chord_tones(s) if x != lane]
        if not tones:
            return
        other = min(tones, key=lambda x: abs(x - lane) + rng.random() * 1.5)
        if abs(other - lane) <= 1 and rng.random() < 0.6:
            return
        tt = min(t, limit - 0.02)
        notes.append([tt, other, max(0.07, min(dur, ctx["end"] - tt - 0.01))])

    if ptype == "slow":
        n = 2 if length < 5 else max(2, min(4, int(round(length / 2.8))))
        lt = rng.choice((0.0, 0.0, 0.5)) if length > 3 else 0.0
        step = length / float(max(1, n))
        prev_end = -1.0
        for i in range(n):
            traw = t0 + lt
            if traw >= limit - 0.22:
                break
            t = sp(traw)
            if t >= limit - 0.08:
                break
            s = seg_at_time(ctx, t)
            if s is not None:
                if i > 0 and rng.random() < 0.4 and (traw - t0) > 0.55:
                    pt = sp(traw - 0.5) if (swing and abs((traw - 0.5) * 2 - round((traw - 0.5) * 2)) < 1e-6) else traw - 0.5
                    if pt > t0 + 0.08 and pt > prev_end + 0.1 and pt < limit - 0.05:
                        ps = seg_at_time(ctx, pt)
                        if ps is not None:
                            pl = voice.free(ps, leap=rng.random() < 0.25)
                            notes.append([pt, pl, max(0.07, min(0.3, (t - pt) * 0.7))])
                lane = voice.anchor(s, color=0.42)
                span_left = max(0.4, step if i < n - 1 else max(0.6, t1 - traw))
                dur = max(0.55, min(3.4, span_left * rng.uniform(0.80, 0.98)))
                dur = min(dur, max(0.12, t1 - t - 0.04))
                if dur > 0.1:
                    notes.append([t, lane, max(0.08, min(dur, ctx["end"] - t - 0.01))])
                    maybe_dyad(t, s, lane, dur)
                    prev_end = t + dur
            lt += max(1.0, step * rng.uniform(0.88, 1.04))
        return

    if ptype == "med":
        cells = [
            [0, 0.5, 1.0, 2.0, 2.5],
            [0, 0.5, 1.5, 2.0, 2.5, 3.0],
            [0, 0.5, 1.0, 1.5, 2.5],
            [0, 1.0, 1.5, 2.5, 3.0],
            [0, 0.5, 1.5, 2.5, 3.0, 3.5],
            [0, 0.75, 1.25, 2.0, 2.5, 3.0],
            [0, 0.5, 1.0, 2.0, 3.0],
            [0, 1.5, 2.0, 2.5, 3.5],
            [0, 0.5, 1.0, 1.5, 2.0, 3.0],
            [0, 1.0 / 3.0, 2.0 / 3.0, 1.5, 2.0, 3.0],
        ]
        cell = list(rng.choice(cells))
        span = 4.0
        reps = max(1, int(math.ceil((length - 0.15) / span)))
        started = False
        for rep in range(reps):
            base = rep * span
            if base >= length - 0.15:
                break
            these = list(cell)
            if rep > 0:
                if rng.random() < 0.35:
                    these = these[:-1]
                if rng.random() < 0.30 and len(these) > 2:
                    these.pop(rng.randrange(1, len(these) - 1))
                if rng.random() < 0.25:
                    these.append(these[-1] + 0.5)
            for j, off in enumerate(these):
                traw = t0 + base + off
                if traw >= limit - 0.12:
                    continue
                t = sp(traw)
                if t >= t1 - 0.05 or t >= ctx["end"] - 0.04:
                    continue
                s = seg_at_time(ctx, t)
                if s is None:
                    continue
                on_beat = abs(traw - round(traw)) < 1e-6
                b_in_bar = int(round(traw - t0)) % max(1, int(ctx["meter"]))
                strong = on_beat and (b_in_bar == 0 or (ctx["meter"] == 4 and b_in_bar == 2))
                if not started or (rep == 1 and j == 0):
                    lane = voice.anchor(s)
                elif j == len(these) - 1 and rep == reps - 1:
                    lane = voice.anchor(s, color=0.25)
                else:
                    lane = voice.free(s, strong=strong)
                started = True
                nxt = None
                for q in these[j + 1:]:
                    tt = t0 + base + q
                    if tt > traw + 1e-6:
                        nxt = tt
                        break
                if nxt is None:
                    nxt = t0 + base + span
                    if rep == reps - 1:
                        nxt = max(nxt, limit)
                gap = max(0.15, nxt - traw)
                dur = gap * rng.uniform(0.55, 0.82)
                if gap >= 1.0 and rng.random() < 0.35:
                    dur = min(gap * 0.92, rng.uniform(0.8, 1.6))
                if rep == reps - 1 and j == len(these) - 1:
                    dur = max(dur, min(gap * 0.92, 2.4))
                dur = min(dur, max(0.07, t1 - t - 0.03))
                notes.append([t, lane, max(0.07, min(dur, ctx["end"] - t - 0.01))])
                maybe_dyad(t, s, lane, dur)
        return

    if ptype == "fast":
        spb = 60.0 / max(1.0, bpm)
        if bpm <= 138:
            units = [(0.25, True), (1.0 / 3.0, True), (0.5, False)]
        elif bpm <= 190:
            units = [(1.0 / 3.0, True), (1.0 / 3.0, True), (0.5, False)]
        else:
            units = [(1.0 / 3.0, True), (0.5, False)] if (1.0 / 3.0) * spb >= 0.10 else [(0.5, False)]
        unit, straight = rng.choice(units)
        modes = ["scale", "scale", "penta", "arp"] if voice.low else ["scale", "penta", "penta", "arp", "scale"]
        mode = rng.choice(modes)
        start_off = rng.choice((0.0, 0.0, 0.25, 0.5, 1.0))
        max_k = int(max(2, (length - start_off - 0.25) / unit))
        k = min(rng.randint(6, 11), max_k)
        if k < 3:
            unit, straight = 0.5, (not swing)
            k = min(4, max(2, int((length - 0.2) / 0.5)))
        traw = t0 + start_off
        tstart = traw if straight else sp(traw)
        end_run = add_run(notes, voice, ctx, tstart, limit, k, unit, mode, straight=straight)
        passes = 0
        while limit - end_run > 0.85 and passes < 5:
            passes += 1
            rest = rng.choice((0.0, 0.25, 0.5, 0.5, 0.75, 1.0))
            sraw = end_run + rest
            if sraw >= limit - 0.35:
                sraw = end_run + 0.25
            rem = limit - sraw
            if rem <= 0.3:
                break
            if rem <= 2.4 and rng.random() < 0.45:
                tt = sraw if (straight or not swing) else sp(sraw)
                if tt < limit - 0.1:
                    s = seg_at_time(ctx, tt)
                    if s is not None:
                        lane = voice.anchor(s, color=0.4)
                        dur = max(0.3, min(rem - 0.05, 3.2))
                        notes.append([tt, lane, max(0.08, min(dur, ctx["end"] - tt - 0.01))])
                        maybe_dyad(tt, s, lane, dur)
                end_run = limit
                break
            unit2, straight2 = unit, straight
            if rng.random() < 0.45:
                opts = [o for o in [(0.25, True), (1.0 / 3.0, True), (0.5, False)] if o[0] * spb >= 0.095] or [(0.5, False)]
                unit2, straight2 = rng.choice(opts)
            max_k2 = int(rem / unit2)
            if max_k2 < 3:
                unit2, straight2 = 0.5, (not swing)
                max_k2 = int(rem / unit2)
            if max_k2 < 3:
                break
            k2 = min(rng.randint(4, 9), max_k2)
            start2 = sraw if straight2 else sp(sraw)
            new_end = add_run(notes, voice, ctx, start2, limit, k2, unit2, rng.choice(modes), straight=straight2)
            if new_end <= sraw + 1e-6:
                break
            end_run = new_end
        if limit - end_run > 0.55 and end_run < limit - 0.3:
            traw2 = end_run + 0.25
            tt = traw2 if (straight or not swing) else sp(traw2)
            if tt < limit - 0.08:
                s = seg_at_time(ctx, tt)
                if s is not None:
                    lane = voice.anchor(s, color=0.35)
                    dur = max(0.3, min(limit - tt - 0.04, 3.5))
                    notes.append([tt, lane, max(0.08, min(dur, ctx["end"] - tt - 0.01))])
                    maybe_dyad(tt, s, lane, dur)
        return

    if ptype == "answer":
        if length < 5.0:
            if length >= 4.0:
                offs = [length - 2.0, length - 1.5, length - 1.0, length - 0.45]
            else:
                offs = [max(0.0, length - 1.5), max(0.0, length - 1.0), max(0.0, length - 0.45)]
        else:
            form = rng.random()
            if form < 0.55:
                call = [0.0, 0.5, 1.0] if length >= 6.5 else [0.0, 0.5]
                ans = [length - 2.0, length - 1.5, length - 1.0, length - 0.45]
                offs = call + ans
                midpos = call[-1] + 0.8
                while midpos < ans[0] - 1.0:
                    offs.append(midpos)
                    midpos += 1.3
            else:
                call = [0.0, 1.0] if length >= 7.0 else [0.0]
                ans = [length - 2.0, length - 1.5, length - 1.0, length - 0.45]
                offs = call + ans
                midpos = call[-1] + 1.3
                while midpos < ans[0] - 1.0:
                    offs.append(midpos)
                    midpos += 1.4
            offs = sorted(set(round(x, 4) for x in offs if x < length - 0.08))
        for j, off in enumerate(offs):
            traw = t0 + off
            if traw >= limit - 0.12 or traw >= t1 - 0.10:
                continue
            t = sp(traw)
            if t >= t1 - 0.05 or t >= ctx["end"] - 0.04:
                continue
            s = seg_at_time(ctx, t)
            if s is None:
                continue
            if j == len(offs) - 1:
                lane = voice.anchor(s, color=0.25)
            elif j == 0:
                lane = voice.anchor(s)
            else:
                lane = voice.free(s, leap=(rng.random() < 0.22), strong=False)
            if j + 1 < len(offs):
                nt = t0 + offs[j + 1]
                gap = max(0.15, sp(nt) - t) if swing else max(0.15, nt - traw)
            else:
                gap = max(0.6, min(2.4, t1 - t - 0.1))
            if gap > 1.15:
                dur = gap * rng.uniform(0.84, 0.95)
            else:
                dur = gap * rng.uniform(0.58, 0.76)
            dur = max(0.1, min(dur, 3.2, max(0.07, t1 - t - 0.03)))
            notes.append([t, lane, max(0.07, min(dur, ctx["end"] - t - 0.01))])
            maybe_dyad(t, s, lane, dur)
        return

    if ptype == "space":
        if length < 2.0:
            traw = t0
            t = sp(traw)
            if t < limit - 0.25:
                s = seg_at_time(ctx, t)
                if s is not None:
                    lane = voice.anchor(s, color=0.4)
                    dur = max(0.25, min(1.8, t1 - t - 0.05))
                    notes.append([t, lane, max(0.08, min(dur, ctx["end"] - t - 0.01))])
                    maybe_dyad(t, s, lane, dur)
            return
        pickup_len = 1.0 if length >= 5.0 else 0.5
        head = max(1.0, length - pickup_len)
        n = max(1, int(round(head / 3.4)))
        step = head / float(n)
        for i in range(n):
            traw = t0 + i * step
            t = sp(traw) if (swing and abs(traw * 2 - round(traw * 2)) < 1e-6) else traw
            if t >= limit - 0.2:
                break
            s = seg_at_time(ctx, t)
            if s is None:
                continue
            lane = voice.anchor(s, color=0.45)
            dur = max(0.4, min(3.0, step * rng.uniform(0.78, 0.90)))
            dur = min(dur, max(0.1, t0 + head - t - 0.04))
            if dur > 0.12:
                notes.append([t, lane, max(0.08, min(dur, ctx["end"] - t - 0.01))])
                maybe_dyad(t, s, lane, dur)
        if length >= 4.0:
            p0 = t0 + length - pickup_len
            if pickup_len >= 1.0 and (60.0 / max(1.0, bpm)) / 3.0 >= 0.095:
                poffs = [0.0, 1.0 / 3.0, 2.0 / 3.0]
            else:
                poffs = [0.0, 0.5] if pickup_len >= 0.75 else [0.0]
            for j, po in enumerate(poffs):
                traw = p0 + po
                if traw >= limit - 0.1:
                    continue
                t = sp(traw) if (swing and abs(traw * 2 - round(traw * 2)) < 1e-6) else traw
                if t >= t0 + length - 0.04 or t >= ctx["end"] - 0.04:
                    continue
                s = seg_at_time(ctx, t)
                if s is None:
                    continue
                lane = voice.anchor(s, color=0.2) if j == len(poffs) - 1 else voice.free(s, strong=False)
                nxt = p0 + (poffs[j + 1] if j + 1 < len(poffs) else pickup_len)
                dur = max(0.12, min(0.55, (nxt - traw) * 0.75))
                notes.append([t, lane, max(0.07, min(dur, ctx["end"] - t - 0.01))])
        return


# ---------------------------------------------------------------- melodic line

def melodic_events(segs, inst, meta, slot, tm, style, rng, local_bpm):
    """Mono winds/brass/vibes single line with varied pace per phrase."""
    meter = meta["meter"]
    mStart, mEnd = slot["mStart"], slot["mEnd"]
    nbeats = mEnd - mStart
    inst_id = inst.get("id")
    busy = INST_BUSY.get(inst_id, 1.0)
    low = inst_id in ("BassTrombone", "BariSax")
    center = 4.0 if low else 4.7
    voice = Voice(inst_id, style, rng, center=center, low=low, busy=busy)
    ctx = make_ctx(segs, meta, slot, tm, style, local_bpm)
    phrases = plan_phrases(nbeats, meter, style, rng, busy,
                           require_fast=nbeats >= 8, require_slow=nbeats >= 12)
    notes = []
    for t0, t1, ptype in phrases:
        _line_phrase(notes, voice, ctx, t0, t1, ptype)
    notes = bridge_gaps(notes, voice, ctx, is_bass=False)
    return fix_mono_durs(notes)


def bass_events(segs, inst, meta, slot, tm, style, rng, local_bpm):
    meter = meta["meter"]
    mStart, mEnd = slot["mStart"], slot["mEnd"]
    nbeats = mEnd - mStart
    voice = Voice(inst.get("id"), style, rng, center=2.6, low=True, busy=1.0)
    ctx = make_ctx(segs, meta, slot, tm, style, local_bpm)
    swing = ctx["swing"]
    notes = []

    def sp(t, straight=False):
        if not straight and swing and abs(t * 2 - round(t * 2)) < 1e-6:
            return swing_pos(t, swing)
        return t

    def add_note(t, lane, dur):
        if t < -1e-6 or t >= nbeats - 0.04:
            return
        notes.append([t, max(1, min(8, int(lane))), max(0.07, min(dur, nbeats - t - 0.01))])

    def choose_target(s, name):
        tones = chord_tones(s)
        tgt = {"root": 1.0, "third": 3.0, "fifth": 5.0, "seventh": 7.0, "octave": 8.0}.get(name)
        if tgt is None:
            return voice.free(s, strong=False, repeat=0.10)
        lane = min(tones, key=lambda x: (abs(x - tgt), rng.random()))
        return voice._set(lane)

    bw = {
        "swing":    {"walk": 0.55, "run": 0.17, "slow": 0.12, "answer": 0.11, "space": 0.05},
        "bebop":    {"walk": 0.48, "run": 0.25, "slow": 0.08, "answer": 0.13, "space": 0.06},
        "straight": {"walk": 0.52, "run": 0.19, "slow": 0.12, "answer": 0.11, "space": 0.06},
        "latin":    {"walk": 0.52, "run": 0.21, "slow": 0.11, "answer": 0.10, "space": 0.06},
        "funk":     {"walk": 0.50, "run": 0.22, "slow": 0.11, "answer": 0.11, "space": 0.06},
        "ballad":   {"walk": 0.35, "run": 0.10, "slow": 0.28, "answer": 0.11, "space": 0.16},
        "waltz":    {"walk": 0.50, "run": 0.15, "slow": 0.20, "answer": 0.10, "space": 0.05},
    }
    patterns = [
        ("root", "fifth", "third", "fifth"),
        ("root", "third", "fifth", "approach"),
        ("root", "fifth", "root", "third"),
        ("fifth", "root", "third", "fifth"),
        ("root", "fifth", "seventh", "third"),
        ("octave", "fifth", "third", "approach"),
    ]
    phrases = plan_phrases(nbeats, meter, style, rng, 1.0,
                           weights=bw.get(style, bw["straight"]), fast_name="run",
                           slow_names=("slow", "space"), require_fast=nbeats >= 8,
                           require_slow=nbeats >= 12)

    for t0, t1, ptype in phrases:
        length = t1 - t0
        if ptype == "slow":
            n = rng.choice((1, 2, 2, 3)) if length >= 5 else 1
            step = length / float(max(1, n))
            for i in range(n):
                traw = t0 + i * step * rng.uniform(0.72, 1.12)
                if traw >= t1 - 0.35 or traw >= nbeats - 0.25:
                    break
                tt = sp(traw, straight=True)
                s = seg_at_time(ctx, tt)
                if s is None:
                    continue
                lane = voice.anchor(s, target=rng.choice((1.0, 1.0, 5.0)), color=0.15)
                dur = min(max(0.7, step * rng.uniform(0.7, 1.25)), t1 - tt - 0.06, 3.0)
                add_note(tt, lane, dur)
            continue

        if ptype == "space":
            if length >= 3.0 and rng.random() < 0.6:
                tt = sp(t0 + rng.choice((0.0, 0.5)), straight=True)
                s = seg_at_time(ctx, tt)
                if s is not None:
                    lane = voice.anchor(s, target=1.0, color=0.0)
                    add_note(tt, lane, min(2.5, t1 - tt - 0.06))
            continue

        if ptype == "answer":
            if length >= 4.5:
                offs = [length - 2.0, length - 1.5, length - 1.0, length - 0.5]
                if rng.random() < 0.4:
                    offs = offs[-3:]
            else:
                offs = [max(0.0, length - 1.5), max(0.0, length - 1.0), max(0.0, length - 0.5)]
            for j, off in enumerate(offs):
                traw = t0 + off
                if traw >= t1 - 0.12 or traw >= nbeats - 0.1:
                    continue
                tt = sp(traw)
                s = seg_at_time(ctx, tt)
                if s is None:
                    continue
                if j == len(offs) - 1:
                    lane = voice.anchor(s, target=rng.choice((1.0, 5.0)), color=0.2)
                elif j == 0:
                    lane = voice.anchor(s, target=rng.choice((1.0, 3.0, 5.0)))
                else:
                    lane = voice.free(s, strong=False, repeat=0.1)
                gap = max(0.15, min(1.0, t1 - tt - 0.05))
                add_note(tt, lane, gap * (0.9 if j == len(offs) - 1 else 0.6))
            continue

        if ptype == "run":
            unit, straight = run_unit(rng, local_bpm, allow_16th=True, allow_8th=True)
            k = rng.randint(6, 10)
            start_off = rng.choice((0.0, 0.25, 0.5))
            tstart = sp(t0 + start_off, straight=straight)
            mode = rng.choice(("scale", "penta", "arp"))
            max_len = max(1.0, length * (0.55 if length >= 6 else 0.9))
            k = max(3, min(k, int(max_len / unit)))
            end = add_run(notes, voice, ctx, tstart, min(t1, t0 + start_off + max_len + 0.1), k, unit,
                          mode, straight=straight, finish=True)
            if end + 1.2 < t1 and rng.random() < 0.7:
                tt = sp(end + rng.choice((0.5, 1.0)), straight=True)
                s = seg_at_time(ctx, tt)
                if s is not None:
                    lane = voice.anchor(s, target=rng.choice((1.0, 5.0)), color=0.1)
                    add_note(tt, lane, min(2.0, t1 - tt - 0.06))
            continue

        # walk
        bl = 0.0
        while bl < length - 0.25:
            blen = min(meter, length - bl)
            pat = list(rng.choice(patterns))
            if rng.random() < 0.35:
                pat = pat[::-1]
            rest_beats = set()
            for b in range(1, int(blen)):
                if rng.random() < 0.10:
                    rest_beats.add(b)
            fill_start = None
            if blen >= 2 and rng.random() < 0.20:
                fill_start = blen - (1.0 if rng.random() < 0.6 else 2.0)
            onsets = []
            for b in range(int(blen)):
                if fill_start is not None and b >= fill_start - 1e-6:
                    break
                if b in rest_beats and b > 0:
                    continue
                onsets.append((float(b), pat[b % len(pat)]))
                lim_off = fill_start if fill_start is not None else blen
                if b + 0.5 < lim_off - 0.1 and rng.random() < (0.22 if style in ("swing", "bebop", "latin") else 0.12):
                    onsets.append((b + 0.5, "approach"))
            for idx, (off, kind) in enumerate(onsets):
                traw = t0 + bl + off
                if traw >= t1 - 0.12:
                    continue
                tt = sp(traw)
                if tt >= t1 - 0.06 or tt >= nbeats - 0.04:
                    continue
                s = seg_at_time(ctx, tt)
                if s is None:
                    continue
                if kind == "approach":
                    lane = voice.free(s, strong=False, repeat=0.08)
                else:
                    lane = choose_target(s, kind)
                nxt = None
                for o2, k2 in onsets[idx + 1:]:
                    n2 = t0 + bl + o2
                    if n2 > traw + 1e-6:
                        nxt = n2
                        break
                if nxt is None:
                    nxt = min(t1, t0 + bl + (blen if fill_start is None else fill_start))
                gap = max(0.12, nxt - traw)
                dur = max(0.18, min(0.95, gap * rng.uniform(0.72, 0.92)))
                if gap > 1.4 and rng.random() < 0.6:
                    dur = min(1.8, gap * 0.9)
                add_note(tt, lane, dur)
            if fill_start is not None:
                unit, straight = run_unit(rng, local_bpm, allow_16th=True, allow_8th=True)
                k = rng.randint(4, 7)
                tf = t0 + bl + fill_start
                tf = sp(tf) if (not straight and swing) else tf
                add_run(notes, voice, ctx, tf, min(t1, t0 + bl + blen), k, unit,
                        rng.choice(("scale", "penta", "scale")), straight=straight, finish=True)
            bl += blen
    notes = bridge_gaps(notes, voice, ctx, is_bass=True)
    return fix_mono_durs(notes)


# ---------------------------------------------------------------- keys / poly

KEYS_W = {
    "swing":    {"comp": 0.28, "med": 0.24, "fast": 0.18, "arp": 0.11, "slow": 0.11, "answer": 0.05, "space": 0.03},
    "bebop":    {"comp": 0.19, "med": 0.21, "fast": 0.27, "arp": 0.14, "slow": 0.08, "answer": 0.07, "space": 0.04},
    "straight": {"comp": 0.23, "med": 0.25, "fast": 0.16, "arp": 0.13, "slow": 0.12, "answer": 0.07, "space": 0.04},
    "latin":    {"comp": 0.26, "med": 0.19, "fast": 0.22, "arp": 0.13, "slow": 0.11, "answer": 0.06, "space": 0.03},
    "funk":     {"comp": 0.32, "med": 0.18, "fast": 0.20, "arp": 0.11, "slow": 0.09, "answer": 0.06, "space": 0.04},
    "ballad":   {"comp": 0.20, "med": 0.24, "fast": 0.07, "arp": 0.14, "slow": 0.24, "answer": 0.06, "space": 0.05},
    "waltz":    {"comp": 0.20, "med": 0.27, "fast": 0.14, "arp": 0.13, "slow": 0.17, "answer": 0.05, "space": 0.04},
}


def _keys_comp(notes, voice, ctx, t0, t1):
    rng = voice.rng
    length = t1 - t0
    swing = ctx["swing"]
    limit = min(t1, ctx["end"])
    if length >= 7.0:
        base_opts = [
            [0.0, 1.5, 2.5, 4.0, 5.5, 6.5],
            [0.5, 1.5, 3.0, 4.5, 5.5, 6.5],
            [0.0, 2.0, 3.5, 4.0, 6.0],
            [1.0, 2.0, 4.0, 5.0, 6.5],
            [0.0, 1.0, 2.0, 4.0, 5.0, 6.0],
            [0.0, 1.5, 3.5, 4.0, 5.5],
        ]
        full = rng.choice(base_opts)
        keep = min(len(full), rng.randint(3, 5))
    else:
        base_opts = [[0.0, 1.5, 2.5], [0.5, 1.5, 2.0, 3.0], [0.0, 2.0, 3.0], [0.0, 1.0, 2.0]]
        full = rng.choice(base_opts)
        keep = min(len(full), rng.randint(2, 3))
    start_idx = rng.randrange(0, max(1, len(full) - keep + 1))
    offs = full[start_idx:start_idx + keep]
    for i, off in enumerate(offs):
        traw = t0 + off
        if traw >= limit - 0.2 or traw >= t1 - 0.18:
            continue
        t = swing_pos(traw, swing) if (swing and abs(traw * 2 - round(traw * 2)) < 1e-6) else traw
        if t >= limit - 0.1:
            continue
        s = seg_at_time(ctx, t)
        if s is None:
            continue
        tones = chord_tones(s)
        pool = [x for x in tones if 2 <= x <= 7] or list(tones)
        pool = sorted(pool, key=lambda x: (abs(x - (voice.cur if voice.cur is not None else voice.center)) if rng.random() < 0.5 else 0, rng.random()))
        k_notes = 2 if (rng.random() < 0.82 or len(pool) < 3) else 3
        if rng.random() < 0.14:
            k_notes = 1
        chosen = sorted(set(pool[:k_notes]))
        dur = rng.choice((0.35, 0.5, 0.75, 0.9)) * rng.uniform(0.85, 1.15)
        if i == len(offs) - 1 and length - off > 2.0 and rng.random() < 0.4:
            dur = min(1.6, length - off - 0.25)
        dur = max(0.08, min(dur, limit - t - 0.02))
        stagger = 0.02 if rng.random() < 0.25 else 0.0
        for j, lane in enumerate(chosen):
            tt = t + j * stagger
            if tt >= limit - 0.04:
                continue
            notes.append([tt, lane, max(0.08, min(dur, limit - tt - 0.01))])
        if chosen:
            voice.cur = chosen[-1]
            voice.dir = 1 if chosen[-1] >= 4 else -1


def _keys_arp(notes, voice, ctx, t0, t1):
    rng = voice.rng
    length = t1 - t0
    swing = ctx["swing"]
    limit = min(t1, ctx["end"])
    unit, straight = run_unit(rng, ctx["local_bpm"], allow_16th=True, allow_8th=True)
    mode = rng.choice(("arp", "arp", "penta", "scale"))
    start_off = rng.choice((0.0, 0.0, 0.5, 1.0))
    max_k = int(max(2, (length - start_off - 0.2) / unit))
    k = min(rng.randint(5, 9), max_k)
    if k < 3:
        unit, straight = 0.5, (not swing)
        k = max(2, min(4, int(length / 0.5)))
    traw = t0 + start_off
    tstart = traw if straight else (swing_pos(traw, swing) if (swing and abs(traw * 2 - round(traw * 2)) < 1e-6) else traw)
    last_before = len(notes)
    add_run(notes, voice, ctx, tstart, limit, k, unit, mode, straight=straight, finish=True)
    made = notes[last_before:]
    if made and rng.random() < 0.4:
        last = made[-1]
        s = seg_at_time(ctx, last[0])
        if s is not None:
            tones = [x for x in chord_tones(s) if x != last[1]]
            if tones:
                other = min(tones, key=lambda x: abs(x - last[1]) + rng.random())
                if abs(other - last[1]) >= 2:
                    notes.append([last[0], other, last[2]])


def keys_events(segs, inst, meta, slot, tm, style, rng, local_bpm):
    meter = meta["meter"]
    mStart, mEnd = slot["mStart"], slot["mEnd"]
    nbeats = mEnd - mStart
    inst_id = inst.get("id")
    busy = INST_BUSY.get(inst_id, 1.0)
    ctx = make_ctx(segs, meta, slot, tm, style, local_bpm)
    voice = Voice(inst_id, style, rng, center=4.6, low=False, busy=busy)
    notes = []
    if inst_id == "Vibraphone":
        phrases = plan_phrases(nbeats, meter, style, rng, busy * 0.95,
                               require_fast=nbeats >= 8, require_slow=nbeats >= 12)
        for t0, t1, ptype in phrases:
            _line_phrase(notes, voice, ctx, t0, t1, ptype, dyad_chance=0.28)
        return bridge_gaps(notes, voice, ctx, is_bass=False)
    phrases = plan_phrases(nbeats, meter, style, rng, busy, weights=KEYS_W.get(style, KEYS_W["straight"]),
                           require_fast=nbeats >= 8, require_slow=nbeats >= 12)
    for t0, t1, ptype in phrases:
        if ptype == "comp":
            _keys_comp(notes, voice, ctx, t0, t1)
        elif ptype == "arp":
            _keys_arp(notes, voice, ctx, t0, t1)
        else:
            _line_phrase(notes, voice, ctx, t0, t1, ptype)
    return bridge_gaps(notes, voice, ctx, is_bass=False)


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


def _kit_segments(total_bars, nbeats, rng, weights, style):
    segs = []
    bar = 0
    while bar < total_bars:
        span = 2 if (bar + 2 <= total_bars and rng.random() < 0.6) else 1
        segs.append([bar, span, "groove"])
        bar += span
    if len(segs) >= 2:
        segs[0][2] = "groove"
        for sg in segs[1:]:
            r = rng.random()
            acc = 0.0
            for k, w in weights.items():
                acc += w
                if r <= acc:
                    sg[2] = k
                    break
        types = [s[2] for s in segs]
        if nbeats >= 12 and "busy" not in types:
            idx = [i for i in range(1, len(segs)) if segs[i][2] == "groove"]
            if idx:
                segs[rng.choice(idx)][2] = "busy"
        if nbeats >= 12 and "sparse" not in types:
            idx = [i for i in range(1, len(segs)) if segs[i][2] == "groove"]
            if idx:
                segs[rng.choice(idx)][2] = "sparse"
    else:
        segs[0][2] = "groove"
    return segs


KIT_SOLO_PRIO = {1: 6, 2: 6, 3: 2, 4: 3, 5: 2, 6: 4, 7: 4, 8: 7}

KIT_SOLO_W = {
    "swing":    {"ride": 0.22, "sync": 0.12, "toms": 0.14, "roll": 0.15, "flurry": 0.14, "stop": 0.12, "space": 0.11},
    "bebop":    {"ride": 0.16, "sync": 0.12, "toms": 0.15, "roll": 0.16, "flurry": 0.18, "stop": 0.12, "space": 0.11},
    "straight": {"ride": 0.00, "sync": 0.30, "toms": 0.13, "roll": 0.15, "flurry": 0.16, "stop": 0.14, "space": 0.12},
    "latin":    {"ride": 0.00, "sync": 0.31, "toms": 0.14, "roll": 0.14, "flurry": 0.15, "stop": 0.14, "space": 0.12},
    "funk":     {"ride": 0.00, "sync": 0.32, "toms": 0.13, "roll": 0.14, "flurry": 0.15, "stop": 0.14, "space": 0.12},
    "ballad":   {"ride": 0.27, "sync": 0.07, "toms": 0.12, "roll": 0.14, "flurry": 0.05, "stop": 0.13, "space": 0.22},
    "waltz":    {"ride": 0.22, "sync": 0.10, "toms": 0.15, "roll": 0.15, "flurry": 0.10, "stop": 0.13, "space": 0.15},
}

BRUSH_SOLO_W = {
    "ballad": {"ride": 0.32, "sync": 0.05, "toms": 0.12, "roll": 0.16, "flurry": 0.06, "stop": 0.12, "space": 0.17},
    "waltz":  {"ride": 0.30, "sync": 0.08, "toms": 0.14, "roll": 0.18, "flurry": 0.07, "stop": 0.12, "space": 0.11},
}


def kit_drums(style, meter, nbeats, rng, local_bpm, inst_id):
    """Drum kit solo: phrases of motifs, tom cascades, rolls, breaks and crashes."""
    L = KIT_LANES.get(inst_id, KIT_LANES["Drums"])
    is_brush = inst_id == "Brushes"
    notes = []
    if nbeats is None or nbeats < 0.6:
        return notes
    spb = 60.0 / max(1.0, local_bpm)
    swing = 0.62 if style in ("swing", "bebop", "ballad", "waltz") else 0.0
    K, SN, HAT, OPEN, RD, TH, TF, CR = 1, 2, 3, 4, 5, 6, 7, 8
    # Brushes: lane 2 is a tap, lane 3 is a sweep, lane 4 is the hat pedal.

    def sw(t):
        if swing and abs(t * 2 - round(t * 2)) < 1e-6:
            return swing_pos(t, swing)
        return t

    def can(u):
        return u * spb >= 0.085 - 1e-9

    fine = 1.0
    for u in (1.0 / 6.0, 0.25, 1.0 / 3.0, 0.5, 1.0):
        if can(u):
            fine = u
            break
    mid = 1.0
    for u in (0.25, 1.0 / 3.0, 0.5, 1.0):
        if can(u):
            mid = u
            break

    heat = max(0.0, min(1.0, (local_bpm - 80.0) / 140.0))
    style_heat = {"swing": 0.55, "bebop": 0.80, "straight": 0.90, "latin": 0.75,
                  "funk": 0.80, "ballad": 0.30, "waltz": 0.45}.get(style, 0.60)
    energy = max(0.0, min(1.0, 0.6 * style_heat + 0.4 * heat))

    if is_brush:
        w = dict(BRUSH_SOLO_W.get(style, KIT_SOLO_W.get(style, KIT_SOLO_W["straight"])))
    else:
        w = dict(KIT_SOLO_W.get(style, KIT_SOLO_W["straight"]))
    for k in ("roll", "toms", "flurry"):
        if k in w:
            w[k] *= 0.60 + 0.60 * energy
    if "space" in w:
        w["space"] *= 1.25 - 0.60 * energy
    if nbeats < 8:
        w["space"] = 0.0
        if "roll" in w:
            w["roll"] *= 0.7

    events = []
    min_gap_beats = 0.075 / spb

    def put(t, lane):
        if t < -1e-6 or t >= nbeats - 0.02:
            return False
        if t < 0:
            t = 0.0
        lane = int(lane)
        same_n = 0
        drop = []
        for e in events:
            dt = abs(e[0] - t)
            if dt <= 0.012:
                if e[1] == lane:
                    return False
                same_n += 1
            elif dt < min_gap_beats:
                if KIT_SOLO_PRIO.get(lane, 0) > KIT_SOLO_PRIO.get(e[1], 0):
                    drop.append(e)
                else:
                    return False
        if same_n >= 3:
            return False
        for e in drop:
            events.remove(e)
        events.append([t, lane])
        return True

    def comp_beat(d):
        if swing:
            opts = [0.5, 1.5, 2.5, 3.5]
            if can(1.0 / 3.0):
                opts += [1.0 / 3.0, 2.0 / 3.0, 4.0 / 3.0, 5.0 / 3.0]
        else:
            opts = [0.5, 1.5, 2.5, 3.5]
            if can(0.25):
                opts += [0.25, 0.75, 1.25, 1.75, 2.25, 2.75, 3.25, 3.75]
            if can(1.0 / 3.0):
                opts += [1.0 / 3.0, 2.0 / 3.0, 4.0 / 3.0, 5.0 / 3.0]
        opts = [o for o in opts if o < d - 0.08]
        return rng.choice(opts) if opts else None

    def b_ride(d):
        ev = []
        beats = int(math.ceil(d - 1e-6))
        if is_brush:
            for b in range(beats):
                if b >= d - 0.05:
                    break
                ev.append((b, HAT))
                if b + 0.5 < d - 0.04 and rng.random() < (0.45 if style == "ballad" else 0.65):
                    ev.append((b + 0.5, HAT))
                if style == "ballad":
                    if b % 2 == 1 and rng.random() < 0.55:
                        ev.append((b, SN))
                elif b % 2 == 1:
                    ev.append((b, SN))
            if rng.random() < 0.3:
                ev.append((0, RD))
            if rng.random() < 0.45:
                ev.append((0, K))
            for _ in range(rng.randint(1, 2)):
                o = comp_beat(d)
                if o is not None:
                    ev.append((o, rng.choice((SN, SN, TH, TF))))
            return ev
        for b in range(beats):
            if b >= d - 0.05:
                break
            ev.append((b, RD))
            if meter == 3:
                if b % 3 == 1 and b + 0.5 < d - 0.04:
                    ev.append((b + 0.5, RD))
                if b % 3 == 2:
                    ev.append((b, HAT))
            else:
                if b % 2 == 1 and b + 0.5 < d - 0.04:
                    ev.append((b + 0.5, RD))
                if b % 2 == 1:
                    ev.append((b, HAT))
        if rng.random() < (0.65 if energy > 0.4 else 0.45):
            ev.append((0, K))
        if d >= 2 and rng.random() < 0.35:
            kb = rng.choice((1.5, 2.5)) if meter != 3 else 1.5
            if kb < d - 0.1:
                ev.append((kb, K))
        for _ in range(rng.randint(1, 2) + (1 if energy > 0.55 else 0)):
            o = comp_beat(d)
            if o is not None:
                ev.append((o, rng.choice((SN, SN, SN, TH, TF))))
        if rng.random() < 0.22:
            ev.append((0, CR))
        if energy > 0.35 and d >= 3 and rng.random() < 0.25 + 0.35 * energy:
            u = mid if rng.random() < 0.5 else fine
            k = min(4, int(1.0 / u + 1e-6))
            seq = (SN, TH, TF, K)
            for i in range(k):
                tt = d - k * u + i * u
                if tt < d - 0.02:
                    ev.append((tt, seq[i % 4]))
        return ev

    def b_roll(d):
        ev = []
        u = fine
        if u >= 0.49:
            steps = max(2, int(math.floor(d / u + 1e-6)))
            for i in range(steps):
                t = i * u
                if t >= d - 0.02:
                    break
                ln = SN if (t < d * 0.5 or i % 2 == 1) else TH
                ev.append((t, ln))
            if steps >= 2 and (steps - 1) * u < d - 0.02:
                ev.append(((steps - 1) * u, TF))
            return ev
        steps = int(math.floor(d / u + 1e-6))
        for i in range(steps):
            t = i * u
            if t >= d - 0.02:
                break
            frac = t / max(d, 1e-6)
            if u <= 0.2501 and frac < 0.45 and i % 2 == 1:
                continue
            if frac < 0.58:
                ln = SN
            elif frac < 0.8:
                ln = TH if i % 2 == 0 else SN
            else:
                ln = TF if i % 2 == 0 else TH
            ev.append((t, ln))
        if rng.random() < 0.35 and d >= 1.5:
            ev.append((max(0.0, d - u), K))
        return ev

    def b_toms(d):
        ev = []
        u = fine if rng.random() < 0.35 + 0.50 * energy else mid
        pats = [
            [SN, TH, TH, TF],
            [SN, SN, TH, TH, TF, TF],
            [TH, TH, TF, TF, K, K],
            [SN, TH, TF, K],
            [TH, TF, SN, SN, K],
            [SN, TH, SN, TF, TH, TF],
            [TH, TF, TH, TF, K],
            [SN, TH, TF, TH, TF, K],
            [TH, TF, TF, SN, K],
        ]
        pat = rng.choice(pats)
        steps = int(math.floor(d / u + 1e-6))
        for i in range(steps):
            t = i * u
            if t >= d - 0.02:
                break
            ev.append((t, pat[i % len(pat)]))
        if rng.random() < 0.4:
            ev.append((0, K))
        return ev

    def b_sync(d):
        ev = []
        u = mid
        if u <= 0.2501:
            cells = [
                [(0, K), (2, SN), (3, K), (5, SN)],
                [(0, K), (3, SN), (4, K), (6, SN)],
                [(0, K), (1, SN), (4, SN), (6, K)],
                [(0, K), (2, K), (3, SN), (5, K)],
                [(0, K), (3, K), (6, SN), (7, SN)],
                [(0, K), (2, SN), (4, K), (5, SN)],
                [(0, K), (1, SN), (3, SN), (4, K)],
                [(0, K), (2, SN), (5, SN)],
            ]
            span = 8 * u
        elif u <= 0.3334:
            cells = [
                [(0, K), (2, SN), (3, K), (5, SN)],
                [(0, K), (1, SN), (3, K)],
                [(0, K), (1, K), (3, SN), (4, SN)],
                [(0, K), (2, SN), (5, K)],
                [(0, K), (1, SN), (2, SN), (4, K)],
                [(0, K), (2, K), (4, SN)],
                [(0, SN), (1, K), (3, SN), (5, K)],
            ]
            span = 6 * u
        else:
            cells = [
                [(0, K), (1, SN), (2, K)],
                [(0, K), (1, SN), (2, SN), (3, K)],
                [(0, K), (2, SN), (3, SN)],
                [(0, K), (1, K), (2, SN)],
                [(0, K), (2, K), (3, SN)],
            ]
            span = 4 * u
        cell = rng.choice(cells)
        max_i = max(i for i, _ in cell)
        nblocks = max(1, int(math.floor((d + 1e-6) / span)))
        for blk in range(nblocks):
            base = blk * span
            for i, ln in cell:
                t = base + i * u
                if t >= d - 0.02:
                    continue
                ln2 = ln
                if blk > 0 and ln == SN and rng.random() < 0.22:
                    ln2 = rng.choice((TH, TF, SN))
                if blk == nblocks - 1 and ln == SN and i >= max_i - 1:
                    r = rng.random()
                    if r < 0.35:
                        ln2 = TF
                    elif r < 0.55:
                        ln2 = TH
                ev.append((t, ln2))
            if not is_brush:
                if style == "funk" and rng.random() < 0.5:
                    ev.append((base + span - 0.5, OPEN))
                elif style == "latin" and rng.random() < 0.35:
                    ev.append((base + span - 0.5, OPEN))
                elif style == "straight" and rng.random() < 0.35:
                    ev.append((base + span - 0.5, RD))
        done = nblocks * span
        rem = d - done
        if rem >= 0.5:
            v = fine if rem >= fine * 2 else mid
            cnt = max(1, int(math.floor(rem / v + 1e-6)))
            lanes = (SN, SN, TH, TF, K)
            for j in range(cnt):
                t = done + j * v
                if t >= d - 0.02:
                    break
                ev.append((t, lanes[j % len(lanes)]))
        return ev

    def b_stop(d):
        ev = [(0, CR), (0, K)]
        if rng.random() < 0.4:
            ev.append((0, SN))
        if d >= 1.5:
            if is_brush:
                t = 1.0
                while t < d - 0.35:
                    ev.append((t, HAT))
                    if t + 0.5 < d - 0.35 and rng.random() < 0.5:
                        ev.append((t + 0.5, SN if style in ("ballad", "waltz") else HAT))
                    t += 1.0
            else:
                step = 0.5 if (can(0.5) and local_bpm <= 195.0) else 1.0
                pulse = RD if swing else HAT
                t = step
                while t < d - 0.35:
                    ev.append((t, pulse))
                    t += step
                if d >= 2.5:
                    ev.append((1.5 if meter != 3 else 1.0, SN))
                if d >= 3.0:
                    ev.append((2.0, K))
        if style == "ballad" and rng.random() < 0.35:
            for t, ln in ((d - 1.0, SN), (d - 0.5, TF)):
                if t >= 0.2:
                    ev.append((t, ln))
        pu = fine if (can(fine) and rng.random() < 0.7) else mid
        n = 2 if rng.random() < 0.45 else 3
        while n > 1 and n * pu > max(0.4, d - 0.6):
            n -= 1
        pat = rng.choice(([SN, SN], [SN, TF], [TH, TF], [SN, SN, TF], [SN, TH, TF], [TH, TH, TF], [SN, SN, SN, TF]))
        start = d - n * pu
        for i in range(n):
            t = start + i * pu
            if 0.05 <= t < d - 0.02:
                ev.append((t, pat[i % len(pat)]))
        return ev

    def b_flurry(d):
        ev = []
        u = fine if (rng.random() < 0.5 + 0.4 * energy or not can(mid)) else mid
        pats = [
            [SN, TH, SN, TH, K, K],
            [SN, TH, TF, K],
            [TH, TF, SN, SN, K],
            [SN, SN, TH, TH, TF, TF],
            [SN, TH, SN, TF, TH, TF, K],
            [TH, TF, TH, TF, SN, K],
            [SN, TH, TF, TH, TF, K, K],
            [SN, SN, TH, TF, K],
        ]
        pat = rng.choice(pats)
        steps = int(math.floor(d / u + 1e-6))
        for i in range(steps):
            t = i * u
            if t >= d - 0.02:
                break
            ev.append((t, pat[i % len(pat)]))
        if rng.random() < 0.5:
            ev.append((0, K))
        return ev

    def b_space(d):
        ev = []
        beats = int(math.ceil(d - 1e-6))
        if is_brush:
            ev.append((0, HAT))
            for b in range(beats):
                if b >= d - 0.03:
                    break
                if b > 0:
                    ev.append((b, HAT))
                if b % 2 == 1 and style in ("ballad", "waltz"):
                    ev.append((b, SN))
                elif b + 0.5 < d - 0.04 and rng.random() < 0.55:
                    ev.append((b + 0.5, HAT))
            if rng.random() < 0.5:
                ev.append((0, RD))
            if d >= 1.6 and rng.random() < 0.5:
                ev.append((d - 0.5, rng.choice((SN, TF))))
            return ev
        step = 0.5 if (can(0.5) and local_bpm <= 195.0) else 1.0
        pulse = RD if swing else HAT
        t = 0.0
        while t < d - 0.03:
            ev.append((t, pulse))
            t += step
        ev.append((0, K))
        if d >= 1.2 and meter != 3:
            ev.append((1.0, SN))
        if d >= 2.2:
            ev.append((min(d - 0.5, 2.0), K))
        if d >= 3.0 and meter != 3:
            ev.append((3.0, SN))
        if swing and d >= 2.0 and rng.random() < 0.6:
            ev.append((0, HAT))
        if d >= 1.5 and rng.random() < 0.45:
            ev.append((d - 0.5, rng.choice((SN, TH, TF))))
        return ev

    def pulse_ev(d, ptype):
        ev = []
        if ptype in ("ride", "stop", "space"):
            return ev
        if is_brush:
            t = 0.0
            while t < d - 0.03:
                ev.append((t, HAT))
                if t + 0.5 < d - 0.04 and rng.random() < 0.5:
                    ev.append((t + 0.5, HAT if style not in ("ballad", "waltz") else SN))
                t += 1.0
            return ev
        if swing:
            beats = int(math.ceil(d - 1e-6))
            for b in range(beats):
                if b >= d - 0.03:
                    break
                ev.append((b, RD))
                if b % 2 == 1 and b + 0.5 < d - 0.04:
                    ev.append((b + 0.5, HAT))
            return ev
        step = 0.5 if (can(0.5) and local_bpm <= 195.0) else 1.0
        t = 0.0
        while t < d - 0.03:
            ev.append((t, HAT))
            t += step
        return ev

    handlers = {"ride": b_ride, "roll": b_roll, "toms": b_toms, "sync": b_sync,
                "flurry": b_flurry, "stop": b_stop, "space": b_space}

    def pick_dur(ptype):
        if ptype == "ride":
            d = meter * rng.choice((1, 1, 2))
        elif ptype == "sync":
            d = 2 if meter >= 4 else 3
        elif ptype == "stop":
            d = meter if meter <= 4 else 2
            if meter == 4 and rng.random() < 0.6:
                d = 2
        elif ptype == "roll":
            d = rng.choice((1, 1, 2))
        elif ptype == "toms":
            d = rng.choice((1, 1, 2, 3 if meter == 3 else 1))
        elif ptype == "flurry":
            d = rng.choice((1, 1, 2))
        else:
            d = rng.choice((1, 2, 2))
        return float(d)

    def plan(weights):
        eps = []
        t = 0.0
        prev = None
        run = 0
        dense_run = 0
        busy_run = 0
        dense_set = ("roll", "toms", "flurry")
        busy_set = dense_set + ("sync",)
        guard = 0
        while t < nbeats - 1e-6 and guard < 600:
            guard += 1
            rem = nbeats - t
            if rem <= 1.3:
                ptype = "flurry" if "flurry" in weights else ("toms" if "toms" in weights else next(iter(weights)))
                d = rem
            else:
                pool = dict(weights)
                if not eps:
                    pool["space"] = 0.0
                if prev in ("space", "stop"):
                    pool["space"] = 0.0
                if run >= 2 and prev in pool:
                    pool[prev] = 0.0
                if dense_run >= 3:
                    for k in dense_set:
                        if k in pool:
                            pool[k] = 0.0
                elif dense_run == 2:
                    for k in dense_set:
                        if k in pool:
                            pool[k] *= 0.50
                    if "stop" in pool:
                        pool["stop"] *= 1.15
                    if "sync" in pool:
                        pool["sync"] *= 0.85
                if busy_run >= 3:
                    for k in busy_set:
                        if k in pool:
                            pool[k] = 0.0
                elif busy_run == 2:
                    for k in busy_set:
                        if k in pool:
                            pool[k] *= 0.60
                    if "stop" in pool:
                        pool["stop"] *= 1.25
                    if "space" in pool:
                        pool["space"] *= 1.20
                tot = sum(max(0.0, v) for v in pool.values())
                if tot <= 0:
                    pool = dict(weights)
                    tot = sum(pool.values())
                r = rng.random() * tot
                acc = 0.0
                ptype = max(pool, key=lambda k: pool[k])
                for k, v in pool.items():
                    acc += v
                    if r <= acc:
                        ptype = k
                        break
                d = pick_dur(ptype)
                if d > rem:
                    d = rem
                if 0 < rem - d < 0.75 and d >= 1.0:
                    d = rem
            if d <= 0.05:
                break
            eps.append([t, d, ptype])
            t += d
            dense_run = dense_run + 1 if ptype in dense_set else 0
            busy_run = busy_run + 1 if ptype in busy_set else 0
            if ptype == prev:
                run += 1
            else:
                prev, run = ptype, 1
        return eps

    def missing_types(eps):
        types = set(e[2] for e in eps)
        miss = []
        if nbeats >= 2 * meter:
            if not (types & {"roll", "flurry"}):
                miss.append("roll")
            if "toms" not in types:
                miss.append("toms")
            if "stop" not in types:
                miss.append("stop")
            if not (types & {"ride", "sync"}):
                miss.append("sync")
            if nbeats >= 4 * meter and "flurry" not in types:
                miss.append("flurry")
        return [m for m in miss if w.get(m, 0) > 0]

    wcur = dict(w)
    eps = []
    for _ in range(14):
        eps = plan(wcur)
        miss = missing_types(eps)
        if not miss:
            break
        for m in miss:
            wcur[m] = max(0.04, wcur.get(m, 0.0)) * 4.0
    if eps and eps[-1][2] in ("space", "ride") and len(eps) >= 2 and nbeats >= 2 * meter:
        eps[-1][2] = "flurry"

    for start, d, ptype in eps:
        ev = handlers[ptype](d)
        if not ev:
            ev = [(0.0, TF if ptype != "space" else SN)]
        if start > 0.01 and ptype in ("sync", "toms", "flurry", "roll"):
            r = rng.random()
            if is_brush:
                if r < 0.10:
                    ev.append((0.0, CR))
                elif r < 0.24 and style in ("ballad", "waltz"):
                    ev.append((0.0, RD))
            else:
                if r < 0.10:
                    ev.append((0.0, CR))
                elif r < 0.30:
                    ev.append((0.0, OPEN if style in ("funk", "latin", "straight") else RD))
        ev = ev + pulse_ev(d, ptype)
        if (not is_brush and ptype in ("sync", "toms", "flurry") and d >= 1.5
                and style in ("funk", "latin", "straight") and rng.random() < 0.30):
            ev.append((d - 0.5, OPEN))
        for rel, lane in ev:
            tt = start + rel
            if tt >= nbeats - 0.03:
                continue
            if tt < 0:
                tt = 0.0
            put(sw(tt), lane)
    put(0.0, CR)
    put(0.0, K)
    if nbeats >= 2.0:
        tb = math.floor(nbeats - 1.0 + 1e-6)
        put(tb, CR)
        put(tb, K)
        if style in ("straight", "funk", "latin") and rng.random() < 0.5:
            put(tb, SN)
    crash_gap = max(3.0, float(meter) * 2.0)
    last_crash = -99.0
    drop_ids = set()
    for e in sorted(events, key=lambda e: (e[0], e[1])):
        if e[1] == CR:
            if e[0] - last_crash < crash_gap - 1e-6:
                drop_ids.add(id(e))
            else:
                last_crash = e[0]
    if drop_ids:
        events = [e for e in events if id(e) not in drop_ids]
    events.sort(key=lambda e: (e[0], e[1]))
    return [[round(t, 4), lane, 0.1] for t, lane in events]


def kit_perc(inst_id, style, meter, nbeats, rng, local_bpm):
    L = KIT_LANES.get(inst_id, KIT_LANES["Congas"])
    notes = []
    spb = 60.0 / max(1.0, local_bpm)
    total_bars = int(math.ceil(nbeats / meter - 1e-9))

    def add(t, lane, jitter=0.0):
        if t < -1e-6 or t >= nbeats - 0.02:
            return
        if jitter:
            t = max(0.0, min(nbeats - 0.02, t + jitter * rng.uniform(-1, 1)))
        for n in notes:
            if abs(n[0] - t) < 0.025 and n[1] == lane:
                return
        notes.append([t, lane, 0.1])

    def make_fill(t0, blen, fill_len):
        cap = min(fill_len, blen - 0.08)
        if cap < 0.35:
            return []
        opts = []
        if 0.25 * spb >= 0.085 and cap >= 0.8:
            opts.append(0.25)
        if (1.0 / 3.0) * spb >= 0.085:
            opts.append(1.0 / 3.0)
        opts.append(0.5)
        unit = rng.choice(opts)
        k = max(2, min(8, int(cap / unit)))
        if k * unit > cap + 1e-6:
            k = max(2, int(cap / unit))
        start = t0 + blen - k * unit
        if inst_id == "Congas":
            seq_l = [L["high"], L["high"], L["slap"], L["high"], L["low"], L["slap"], L["high"], L["low"]]
        elif inst_id == "Bongos":
            seq_l = [L["high"], L["low2"], L["high"], L["high2"], L["low"], L["high2"], L["high"], L["low"]]
        elif inst_id == "Cowbell":
            seq_l = [L["bell"], L["high"], L["clave"], L["high"], L["low"], L["bell"], L["clave"], L["high"]]
        elif inst_id == "Shaker":
            seq_l = [L["main"], L["fast"], L["soft"], L["fast"], L["maracas"], L["main"], L["fast"], L["soft"]]
        else:
            seq_l = [L["main"], L["fast"], L["shaker"], L["soft"], L["fast"], L["main"], L["shaker"], L["fast"]]
        seq = [seq_l[i % len(seq_l)] for i in range(k)]
        if rng.random() < 0.35:
            seq = seq[::-1]
        return [(start + i * unit, seq[i], 0.006) for i in range(k)]

    if inst_id == "Cowbell":
        weights = {"groove": 0.50, "busy": 0.16, "sparse": 0.24, "fillbreak": 0.10}
    elif inst_id in ("Shaker", "Tambourine"):
        weights = {"groove": 0.48, "busy": 0.24, "sparse": 0.14, "fillbreak": 0.14}
    else:
        weights = {"groove": 0.50, "busy": 0.24, "sparse": 0.14, "fillbreak": 0.12}
    segs = _kit_segments(total_bars, nbeats, rng, weights, style)

    for bi, span, mode in segs:
        for kk in range(span):
            bar_i = bi + kk
            if bar_i >= total_bars:
                break
            t0 = bar_i * meter
            blen = min(meter, nbeats - t0)
            if blen <= 0.05:
                continue
            hits = []
            if inst_id == "Congas":
                if mode == "sparse":
                    pat = [(0.0, "low"), (2.0, "high"), (3.0, "slap")] if meter >= 4 else [(0.0, "low"), (1.0, "high")]
                else:
                    pats = [
                        [(0.0, "low"), (1.0, "slap"), (1.5, "low"), (2.0, "high"), (3.0, "slap"), (3.5, "low")],
                        [(0.0, "low"), (0.75, "high"), (1.0, "slap"), (1.5, "low"), (2.0, "high"), (2.5, "slap"), (3.0, "high"), (3.5, "low")],
                        [(0.0, "low"), (1.0, "high"), (1.5, "slap"), (2.5, "low"), (3.0, "slap"), (3.5, "high")],
                    ]
                    pat = rng.choice(pats)
                    if mode == "busy":
                        extra = []
                        if (1.0 / 3.0) * spb >= 0.085:
                            b0 = rng.choice((1.0, 2.0))
                            for q in range(3):
                                if b0 + q / 3.0 < blen - 0.05:
                                    extra.append((b0 + q / 3.0, rng.choice(("high", "slap"))))
                        pat = pat + extra
                pat = [(p, l) for p, l in pat if p < blen - 0.04]
                hits.extend([(t0 + p, L[l], 0.008) for p, l in pat])
            elif inst_id == "Bongos":
                if mode == "sparse":
                    pat = [(0.0, "low"), (2.0, "high")] if meter >= 4 else [(0.0, "low"), (1.0, "high2")]
                else:
                    pats = [
                        [(0.0, "low"), (0.75, "high"), (1.5, "low2"), (2.0, "high"), (2.75, "high2"), (3.5, "low")],
                        [(0.0, "low"), (0.5, "high"), (1.5, "low2"), (2.0, "high"), (2.5, "conga_h"), (3.0, "low"), (3.5, "high2")],
                        [(0.0, "low"), (0.5, "high2"), (1.0, "low"), (1.5, "high"), (2.0, "low2"), (3.0, "high2"), (3.5, "low")],
                    ]
                    pat = rng.choice(pats)
                    if mode == "busy":
                        pat = pat + [(2.25, "high2"), (2.75, "low2")]
                pat = [(p, l) for p, l in pat if p < blen - 0.04]
                hits.extend([(t0 + p, L[l], 0.008) for p, l in pat])
            elif inst_id == "Cowbell":
                if mode == "sparse":
                    for b in range(0, int(blen), 2):
                        hits.append((t0 + b, L["bell"], 0.0))
                    if 1.0 < blen - 0.05:
                        hits.append((t0 + 1.0, L["low"], 0.004))
                else:
                    for b in range(int(blen)):
                        hits.append((t0 + b, L["bell"], 0.0))
                        if rng.random() < (0.6 if mode == "busy" else 0.4) and b + 0.5 < blen - 0.04:
                            hits.append((t0 + b + 0.5, L["low"] if b % 2 == 0 else L["soft"], 0.004))
                    acc = [(1.5, "clave"), (3.0, "high")] if bar_i % 2 == 0 else [(1.0, "low"), (2.5, "clave")]
                    for p, lname in acc[:2 if mode == "sparse" else 3]:
                        if p < blen - 0.05:
                            hits.append((t0 + p, L[lname], 0.004))
                    if mode == "busy" and (1.0 / 3.0) * spb >= 0.085 and 2.0 < blen - 0.1:
                        for q in range(3):
                            hits.append((t0 + 3.0 + q / 3.0, L["high"] if q % 2 == 0 else L["bell"], 0.004))
            elif inst_id == "Shaker":
                if mode == "sparse":
                    for b in range(0, int(blen)):
                        if b % 2 == 0:
                            hits.append((t0 + b, L["main"], 0.004))
                else:
                    use16 = (0.25 * spb >= 0.095) and mode == "busy"
                    for b in range(int(blen)):
                        hits.append((t0 + b, L["main"] if b % 2 == 0 else L["soft"], 0.004))
                        if b + 0.5 < blen - 0.03 and rng.random() < (0.85 if mode == "busy" else 0.68):
                            hits.append((t0 + b + 0.5, L["soft"] if b % 2 == 0 else L["main"], 0.004))
                        if use16:
                            for q in (0.25, 0.75):
                                if b + q < blen - 0.03 and rng.random() < 0.55:
                                    hits.append((t0 + b + q, L["fast"], 0.004))
                    if bar_i % 4 == 0 and rng.random() < 0.8:
                        hits.append((t0, L["tamb"], 0.0))
                    if mode == "busy" and rng.random() < 0.4 and (1.0 / 3.0) * spb >= 0.085 and 2.0 < blen - 0.1:
                        for q in range(3):
                            hits.append((t0 + blen - 1.0 + q / 3.0, L["fast"], 0.004))
            elif inst_id == "Tambourine":
                if mode == "sparse":
                    for b in range(int(blen)):
                        hits.append((t0 + b, L["soft"] if b % 2 else L["main"], 0.004))
                else:
                    use16 = (0.25 * spb >= 0.095) and mode == "busy"
                    for b in range(int(blen)):
                        hits.append((t0 + b, L["main"] if b % 2 == 0 else L["soft"], 0.004))
                        if b + 0.5 < blen - 0.03 and rng.random() < (0.85 if mode == "busy" else 0.55):
                            hits.append((t0 + b + 0.5, L["shaker"], 0.004))
                        if use16 and b + 0.75 < blen - 0.03:
                            for q in (0.25, 0.75):
                                if rng.random() < 0.6:
                                    hits.append((t0 + b + q, L["fast"], 0.004))
                    if bar_i % 2 == 0:
                        hits.append((t0, L["tri"], 0.0))
                    if mode == "busy" and rng.random() < 0.45 and (1.0 / 3.0) * spb >= 0.085 and 1.5 < blen - 0.1:
                        for q in range(4):
                            hits.append((t0 + blen - 1.5 + q / 3.0, L["fast"], 0.004))
            else:
                for b in range(int(blen)):
                    hits.append((t0 + b, L["main"], 0.004))

            do_fill = False
            fill_len = 0.0
            if mode == "fillbreak" and bar_i > 0:
                do_fill = rng.random() < 0.85
                fill_len = rng.choice((1.0, 1.5, 2.0))
                if rng.random() < 0.45 and 1.0 < blen - 0.1:
                    hits = [h for h in hits if h[0] >= t0 + 1.0 or h[0] < t0 - 1e-6]
            elif mode == "busy" and bar_i > 0 and rng.random() < 0.5:
                do_fill = True
                fill_len = rng.choice((0.5, 1.0))
            elif mode == "groove" and bar_i == total_bars - 1 and total_bars > 1 and rng.random() < 0.35:
                do_fill = True
                fill_len = rng.choice((0.75, 1.0))
            elif mode == "sparse" and bar_i > 0 and rng.random() < 0.2:
                do_fill = True
                fill_len = 0.75
            if do_fill:
                fh = make_fill(t0, blen, fill_len)
                if len(fh) >= 2:
                    fstart = min(h[0] for h in fh)
                    hits = [h for h in hits if h[0] < fstart - 0.02]
                    hits.extend(fh)
            for ht, lane, jit in hits:
                add(ht, lane, jit)
    return notes


# ---------------------------------------------------------------- patcher / cap

def patch_windows(notes, cStart, mStart, tm, segs, windows, is_kit, inst_id, rng):
    """Make sure every window (rel clock beats) has enough onsets. notes mutate in place."""
    if not windows:
        return 0
    added = 0
    kit_lane = {"Drums": [2, 6, 7, 2], "Brushes": [3, 2, 3, 2]}.get(inst_id, [2, 1, 3, 2])
    for rel0, rel1 in sorted(windows):
        wlen = rel1 - rel0
        if wlen < 1.2:
            continue
        target = 8 if wlen >= 7.5 else max(2, int(math.ceil(wlen * 0.95)))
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
            extra = [] if is_kit else [0]
            notes.append([round(pos, 3), lane, round(dur, 3)] + extra)
            need -= 1
            added += 1
    return added


def close_silences_clock(notes, cStart, segs, clock_sec, is_bass, rng, max_sil_sec=0.60):
    """Last pass in clock time: no dead holes longer than about half a second."""
    if not notes:
        return notes
    out = notes
    with_oct = len(out[0]) > 3
    limit_beats = (max_sil_sec * (0.72 if is_bass else 1.0)) / max(0.03, clock_sec)
    inserted = 0
    guard = 0
    while guard < 240 and inserted < 160:
        guard += 1
        out.sort(key=lambda n: (n[0], n[1]))
        groups = []
        for n in out:
            t = n[0]
            if groups and abs(groups[-1][0] - t) < 1e-3:
                groups[-1][1] = max(groups[-1][1], n[0] + n[2])
            else:
                groups.append([t, n[0] + n[2], n[1]])
        target = None
        if groups and groups[0][0] > limit_beats:
            target = (0.0, groups[0][0], 4, True)
        for i in range(len(groups) - 1):
            a = groups[i][1]
            b = groups[i + 1][0]
            sil = b - a
            if sil > limit_beats and (target is None or (not target[3] and sil > target[1] - target[0])):
                target = (a, b, groups[i][2], False)
        if target is None:
            break
        a, b, ref, leading = target
        if leading:
            mid = 0.0
            dur = max(0.15, min(2.0, b - mid - min(limit_beats * 0.65, 0.9)))
        else:
            mid = (a + b) / 2.0
            dur = max(0.12, min(2.6, b - mid - min(0.12, max(0.04, limit_beats * 0.2))))
        mid = round(mid, 3)
        if any(abs(n[0] - mid) < 0.055 for n in out):
            break
        seg = make_seg_lookup(segs, cStart + mid) if segs else None
        tones = chord_tones(seg) if seg else [1, 3, 5, 8]
        pref = ([t for t in tones if t in (1, 3, 5, 8)] or tones) if is_bass else tones
        cand = [t for t in pref if t != ref] or pref
        lane = min(cand, key=lambda x: (abs(x - ref), rng.random()))
        dur = round(max(0.08, min(dur, b - mid - 0.04 if leading else dur)), 3)
        item = [mid, int(lane), dur]
        if with_oct:
            item.append(0)
        out.append(item)
        inserted += 1
    out.sort(key=lambda n: (n[0], n[1]))
    return out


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


def cap_rate_events(notes, sec_per_beat, max_per_sec=9.5):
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


def clean_mono(notes, slen):
    """Mono/bass lines: one note at a time, no duplicate times, clipped to the slot."""
    notes.sort(key=lambda n: (n[0], n[1]))
    out = []
    for n in notes:
        if out and n[0] <= out[-1][0] + 1e-4:
            if n[2] > out[-1][2]:
                out[-1] = n
            continue
        out.append(n)
    for i, n in enumerate(out):
        if i + 1 < len(out):
            n[2] = max(0.06, min(n[2], out[i + 1][0] - n[0] - 0.02))
        n[2] = max(0.06, min(n[2], slen - n[0] - 0.01))
    return out


def fill_long_gaps(notes, max_gap, is_kit, segs, cStart):
    """Keep gaps under the 2-char delta limit of the data format."""
    if not notes:
        return notes
    extra = [] if is_kit else ([0] if len(notes[0]) > 3 else [])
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
                fixed.append([t, lane, 0.1 if is_kit else 0.25] + extra)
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
                is_kit = bool(m.get("kit"))
                segs = m.get("segs") or []
                if is_kit:
                    if inst_id == "Drums" or inst_id == "Brushes":
                        notes = kit_drums(style_use, meter, mEnd - mStart, rng, local_bpm, inst_id)
                    else:
                        notes = kit_perc(inst_id, style_use, meter, mEnd - mStart, rng, local_bpm)
                    for n in notes:
                        n[2] = 0.1
                else:
                    if not segs:
                        errors.append((sid, si, inst_id, "no segs"))
                        continue
                    if inst_id in ("UprightBass", "ElectricBass"):
                        notes = bass_events(segs, inst, meta, slot_info, tm, style_use, rng, local_bpm)
                    elif inst.get("mono"):
                        notes = melodic_events(segs, inst, meta, slot_info, tm, style_use, rng, local_bpm)
                    else:
                        notes = keys_events(segs, inst, meta, slot_info, tm, style_use, rng, local_bpm)
                    notes = decorate_octaves(notes, inst_id, rng)
                # convert to clock beats relative to slot start
                out = []
                for n in notes:
                    t, lane, dur = n[0], n[1], n[2]
                    octv = int(n[3]) if len(n) > 3 else 0
                    if t < -1e-6 or t >= (mEnd - mStart) - 0.05:
                        continue
                    c0 = to_clock(tm, mStart + t) - cStart
                    c1 = to_clock(tm, mStart + min(mEnd - mStart, t + max(dur, 0.05))) - cStart
                    c0 = round(c0, 3)
                    cd = round(max(0.05, c1 - c0), 3)
                    if c0 < -0.01 or c0 > (cEnd - cStart) + 0.01:
                        continue
                    out.append([c0, int(lane), cd] + ([octv] if not is_kit else []))
                out.sort(key=lambda n: (n[0], n[1]))
                if not is_kit:
                    is_bass_inst = inst_id in ("UprightBass", "ElectricBass")
                    out = close_silences_clock(out, cStart, segs, clock_sec, is_bass_inst, rng)
                slot_wins = sorted(wins_by_slot.get(si, ()))
                patch_windows(out, cStart, mStart, tm, segs, slot_wins, is_kit, inst_id, rng)
                out.sort(key=lambda n: (n[0], n[1]))
                slot_sec = (cEnd - cStart) * clock_sec
                if is_kit:
                    kit_cap = 24.0 if inst_id in ("Drums", "Brushes") else 14.0
                    out = cap_kit_events(out, slot_sec, kit_cap)
                slen = cEnd - cStart
                is_mono = (not is_kit) and (inst.get("mono") or inst_id in ("UprightBass", "ElectricBass"))
                if is_mono:
                    out = clean_mono(out, slen)
                else:
                    for n in out:
                        n[2] = max(0.06, min(n[2], slen - n[0] - 0.01))
                out = cap_rate_events(out, clock_sec, 11.8 if inst_id in ("Drums", "Brushes") else 9.0)
                out = fill_long_gaps(out, 12.0, is_kit, segs, cStart)
                if is_kit:
                    for n in out:
                        n[2] = 0.1
                else:
                    is_bass_inst = inst_id in ("UprightBass", "ElectricBass")
                    out = close_silences_clock(out, cStart, segs, clock_sec, is_bass_inst, rng)
                    if is_mono:
                        out = clean_mono(out, slen)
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
    """notes: [[clockOffsetBeats, lane, clockDurBeats, oct?], ...] sorted.
    Layout per note: 2 base36 delta centibeats, 1 base36 lane/octave code, 2 base36 dur centibeats.
    Lane code: 0..7 normal, 8..15 octave up (+1), 16..23 octave down (-1)."""
    parts = []
    prev = 0
    for n in notes:
        off, lane, dur = n[0], n[1], n[2]
        octv = int(n[3]) if len(n) > 3 else 0
        cb = int(round(off * 100))
        delta = max(0, cb - prev)
        if delta > 1295:
            raise ValueError("delta too big %d" % delta)
        dcb = int(round(dur * 100))
        dcb = max(6, min(1295, dcb))
        code = max(0, min(7, lane - 1)) + (8 if octv > 0 else (16 if octv < 0 else 0))
        parts.append(b36(delta, 2) + b36(code, 1) + b36(dcb, 2))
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
                for k, n in enumerate(src):
                    off, lane, dur = n[0], n[1], n[2]
                    octv = int(n[3]) if len(n) > 3 else 0
                    chunk = s[k * 5:k * 5 + 5]
                    d = int(chunk[0:2], 36)
                    code = int(chunk[2], 36)
                    ln = code % 8 + 1
                    o2 = 1 if 8 <= code < 16 else (-1 if code >= 16 else 0)
                    prev += d
                    if abs(prev - off * 100) > 1 or ln != lane or o2 != octv:
                        bad += 1
                checked += 1
    print("roundtrip checked", checked, "bad", bad)


if __name__ == "__main__":
    main()
