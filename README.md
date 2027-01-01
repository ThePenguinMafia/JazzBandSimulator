# Jazz Band Simulator - TEMPO autoplay + improvised solos

Standalone script for **Jazz Band Simulator** (place `115705328300641`).

```lua
loadstring(game:HttpGet("https://raw.githubusercontent.com/ThePenguinMafia/JazzBandSimulator/main/JazzBandSimulator.luau"))()
```

## What it does

- **Normal band autoplay:** same 4-lane lane clicks as Sakizu AutoPlay. The click logic for the regular four bars is not changed.
- **Improvised solos (new):** during your own improv windows the script plays a generated solo for your instrument and song. It works for:
  - Practice -> **Improv only** (loops the picked solo section, including seamless wraps)
  - Live band -> your solo set to **Improvised** in the Band Menu
- **Every instrument, every song:** 159 songs x all instruments used by any chair (saxes, brass, bass, piano, e-piano, organ, guitar, vibraphone, clarinet, flute, accordion, drums, brushes, congas, bongos, cowbell, shaker, tambourine). Solos are generated for every solo slot, so live trade turns, duets and practice picks all have notes.
- **Free, varied solos:** every solo is built from phrases with their own pace. Slow held notes and rests, relaxed lines, quick pickups, and fast runs (triplets/16ths when the tempo allows) alternate inside the same solo, so the speed changes instead of following the tune or a steady rhythm. Note choices use the game's own lane maps (`names`, `deg`, chord tones, chord/scale per segment) and the song feel (swing, bebop, latin, funk, ballad, waltz, straight, real swing offbeats, tempo maps), but chord tones only anchor phrases: passing tones, leaps, riffs, arpeggios and runs are picked freely.
- **Safe rates:** stays under the game's improv limits (game cap is 24 events/second; data caps around 18 events/second for drums and 9 notes/second overall), at least 8 notes in every window of 7.5+ beats, at least 2 notes in every short window of 1.2+ beats, no mono overlaps.

## UI (same TEMPO shell as Match His Tempo)

- Title `TEMPO`, tabs `MAIN`, `STATUS`, `CONFIG`, animated footer credit.
- Presets: `FLAWLESS`, `CLEAN`, `HUMAN`, `CUSTOM`.
- Sliders: `GREAT`, `GOOD`, `MISS`, `JITTER`, `OFFSET` (timing humanization is used for improv notes too; `MISS` skips notes).
- `AUTO PLAY` toggle, config saved to `JAZZ/config.json` (fallback `jazz_config.json`), auto save toggle, panic key (default RightControl) turns auto play off and releases all keys.
- `RightShift` shows/hides the window. `-` minimizes to a floating `T` icon, `x` unloads.
- `STATUS` shows: ENGINE, RUN, SONG, MODE (IMPROV/CHART), SOLO (instrument + notes played/total), NOTES, DATA, PRESET, TIMING, HOTKEY.

## Files

| Path | What it is |
| --- | --- |
| `JazzBandSimulator.luau` | The script (load this). |
| `ImprovData_1.luau` ... `ImprovData_4.luau` | Generated solo data (about 1.3 MB, 4 parts). The script fetches these from this repo at startup and caches them for the session. |
| `tools/gen_solos.py` | Generator: tempo map, feel styles, phrase-based solos with varying speed (slow holds, relaxed lines, fast runs, pickups, breaks), melodic/bass/keys/kit patterns, window patch pass, rate cap, encoder, data writer, roundtrip check. |
| `tools/judge_solos.py` | Judge: checks every window (note count, density, event rate, gaps, chord-tone adherence, mono overlaps). |
| `tests/logic_test.luau`, `tests/data_test.luau` | Offline Luau CLI checks for the timing logic and the data files. |
| `.github/workflows/build-improv-data.yml` | GitHub Action: runs the generator on the repo dump and commits `ImprovData_1..4.luau`. |
| `dump/`, `reference/`, `notes/` | Game data, reference scripts, local grab notes. |

Data layout: `songs[SongId][InstId][slotIndex] = string`. Every note is 5 base-36 chars: 2 delta centibeats from the previous note, 1 lane (0..7 -> lane 1..8), 2 duration centibeats. The runtime clips notes to the active window (`window.StartBeat .. window.EndBeat`) and sends them through `Input.AutoPress("Improv", lane, stamp)` / `Input.AutoRelease("Improv", lane, stamp)`, so the game's own Improv HUD plays audio and sends the live Net `Improv` events.

## Generate / check again

```bash
python3 tools/gen_solos.py     # writes ImprovData_1..4.luau and tools/out/solos.json
python3 tools/judge_solos.py   # prints window stats
```

## Workflow

The GitHub Action reruns `python3 tools/gen_solos.py` and `python3 tools/judge_solos.py` on the repo's `dump/` data and commits the 4 data parts.

## Test status

- Generator + judge run (phrase-based solos): 159 songs, 2538 solos, 215,884 notes, 5560 windows checked, 0 missing solos, 0 notes outside a slot, 0 mono overlaps, 0 problems flagged. Chord tones: bass 92.9% on-beat / 79.4% off-beat, mono 81.6% / 74.3%, poly 88.2% / 80.5%.
- Speed variety (note counts per 3-beat block): variation coefficient 0.56 (was 0.29); 61.6% of solos have both a fast burst and a slow/rest phase (was 8.1%); total note count is about the same (215,884 vs 218,443), so the solos are not more cluttered.
- `JazzBandSimulator.luau` parses and runs cleanly in the Luau CLI; `tests/logic_test.luau` and `tests/data_test.luau` pass; generator output is deterministic.
- **Not tested in Roblox yet:** the new solos' sound in game, live practice/live solo playback, server grading, audio timing. Test on the PC build with Potassium in game, first in Practice -> Improv only.
