#!/usr/bin/env python3
"""Validate and judge generated solos against every window in dump/improv."""
import glob
import json
import os
import statistics
import sys
from collections import Counter, defaultdict

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import gen_solos as G  # noqa: E402

OUT = os.path.join(ROOT, "tools", "out")


def main():
    solos = json.load(open(os.path.join(OUT, "solos.json")))
    insts, chairs, _ = G.load_meta()
    win_stats = []
    problems = []
    out_of_slot = 0
    missing = []
    chord_hits = defaultdict(lambda: [0, 0, 0, 0])  # kind -> [on_n, on_ct, off_n, off_ct]
    overlap_bad = 0
    kind_of = {}
    for k, v in insts.items():
        if v.get("kit"):
            kind_of[k] = "kit"
        elif k in ("UprightBass", "ElectricBass"):
            kind_of[k] = "bass"
        elif v.get("mono"):
            kind_of[k] = "mono"
        else:
            kind_of[k] = "poly"
    for path in sorted(glob.glob(os.path.join(G.IMPROV, "*.json"))):
        meta = json.load(open(path))
        sid = meta["id"]
        base_bpm = meta.get("bpm") or 120
        slots = {s["index"]: s for s in meta.get("slots", [])}
        maps = meta.get("maps") or {}
        for cid, ch in meta["chairs"].items():
            inst = ch.get("inst")
            windows = ch.get("windows") or []
            for w in windows:
                si = w["slot"]
                slot = slots.get(si)
                if not slot:
                    continue
                solo = solos.get(sid, {}).get(inst, {}).get(str(si))
                if not solo:
                    missing.append((sid, cid, inst, si))
                    continue
                wlen = w["endBeat"] - w["startBeat"]
                rel0 = w["startBeat"] - w["slotStart"]
                rel1 = w["endBeat"] - w["slotStart"]
                notes = solo["notes"]
                slen = slot["endBeat"] - slot["startBeat"]
                for n in notes:
                    if n[0] < -0.02 or n[0] > slen + 0.05:
                        out_of_slot += 1
                inside = [n for n in notes if rel0 - 1e-6 <= n[0] < rel1 - 1e-6]
                n_notes = len(inside)
                style = solo["style"]
                bpm = solo["bpm"]
                dur_sec = wlen * 60.0 / max(30.0, base_bpm)
                ev_rate = 2.0 * n_notes / max(0.2, dur_sec)
                dens = n_notes / max(0.1, wlen)
                times = [n[0] for n in inside]
                gaps = [times[i + 1] - times[i] for i in range(len(times) - 1)]
                maxgap = max(gaps) if gaps else wlen
                ends = {}
                for n in inside:
                    k = int(round(n[0] * 1000))
                    e = n[0] + n[2]
                    if k not in ends or e > ends[k]:
                        ends[k] = e
                oks = sorted(ends)
                sil = [(oks[i + 1] / 1000.0) - ends[oks[i]] for i in range(len(oks) - 1)]
                maxsil = max(0.0, max(sil) if sil else wlen) * 60.0 / max(30.0, base_bpm)
                rec = dict(song=sid, chair=cid, inst=inst, slot=si, wlen=wlen, n=n_notes,
                           dens=dens, ev=ev_rate, maxgap=maxgap, maxsil=maxsil, style=style, bpm=bpm,
                           fmt=w.get("format"))
                win_stats.append(rec)
                if wlen >= 7.5 and n_notes < 8:
                    problems.append(("few_notes", rec))
                if ev_rate > 24:
                    problems.append(("ev_rate", rec))
                if maxgap > 14:
                    problems.append(("gap", rec))
                if maxsil > 1.5:
                    problems.append(("silence", rec))
                kind = kind_of.get(inst, "?")
                mp = (maps.get("slot:%d" % si) or {}).get(inst) or {}
                segs = mp.get("segs") or []
                if kind != "kit" and segs:
                    for n in inside:
                        seg = G.make_seg_lookup(segs, w["slotStart"] + n[0])
                        if seg is None:
                            continue
                        ct = seg.get("chordTone") or []
                        tone = bool(ct[n[1] - 1]) if 0 <= n[1] - 1 < len(ct) else False
                        on = abs(n[0] - round(n[0])) < 0.06
                        rec2 = chord_hits[kind]
                        if on:
                            rec2[0] += 1
                            rec2[1] += 1 if tone else 0
                        else:
                            rec2[2] += 1
                            rec2[3] += 1 if tone else 0
                if kind in ("mono", "bass"):
                    for i in range(len(notes) - 1):
                        a, b = notes[i], notes[i + 1]
                        if b[0] < a[0] + a[2] - 0.06:
                            overlap_bad += 1
    print("windows checked", len(win_stats), "missing solos", len(missing),
          "out_of_slot notes", out_of_slot, "mono_overlaps", overlap_bad)
    print("problems", len(problems), Counter(p[0] for p in problems))
    for p in problems[:8]:
        print("  ", p[0], p[1])
    print("\nchord-tone adherence (clock on-beat vs off-beat):")
    for kind, (so, st, wo, wt) in sorted(chord_hits.items()):
        print("  %-5s on-beat %5.1f%% (%d)  off-beat %5.1f%% (%d)" % (
            kind, 100.0 * st / max(1, so), so, 100.0 * wt / max(1, wo), wo))
    by = defaultdict(list)
    for r in win_stats:
        by[r["style"]].append(r)
    print("\nstyle       wins   notes  dens   ev/s   maxgap  maxsil  windows<8notes(len>=8)")
    for st, rs in sorted(by.items()):
        few = sum(1 for r in rs if r["wlen"] >= 7.5 and r["n"] < 8)
        print("%-10s %5d %7d  %.2f  %5.1f   %5.1f   %5.2f    %d" % (
            st, len(rs), sum(r["n"] for r in rs), statistics.mean(r["dens"] for r in rs),
            statistics.mean(r["ev"] for r in rs), max(r["maxgap"] for r in rs),
            statistics.mean(r["maxsil"] for r in rs), few))
    all_notes = [n for sid in solos.values() for i in sid.values() for s in i.values() for n in s["notes"]]
    oct_notes = sum(1 for n in all_notes if len(n) > 3 and n[3] != 0)
    print("\nnotes per solo: min %d max %d total %d (octave notes %d, %.1f%%)" % (
        min(len(s["notes"]) for sid in solos.values() for i in sid.values() for s in i.values()),
        max(len(s["notes"]) for sid in solos.values() for i in sid.values() for s in i.values()),
        len(all_notes), oct_notes, 100.0 * oct_notes / max(1, len(all_notes))))
    short = [r for r in win_stats if r["wlen"] < 12]
    print("short windows(<12 beats):", len(short), "with <6 notes:", sum(1 for r in short if r["n"] < 6),
          "with <8 notes:", sum(1 for r in short if r["n"] < 8))
    tiny = [r for r in win_stats if r["wlen"] < 8]
    print("windows(<8 beats):", len(tiny), "notes min", min((r["n"] for r in tiny), default=0),
          "with <4 notes:", sum(1 for r in tiny if r["n"] < 4))


if __name__ == "__main__":
    main()
