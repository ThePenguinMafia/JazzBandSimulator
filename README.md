# Jazz Band Simulator - TEMPO autoplay + improvised solos

Standalone script for **Jazz Band Simulator** (place `115705328300641`).

```lua
loadstring(game:HttpGet("https://raw.githubusercontent.com/ThePenguinMafia/JazzBandSimulator/main/JazzBandSimulator.luau?v=8"))()
```

## What it does

- **Normal band autoplay:** same 4-lane lane clicks as Sakizu AutoPlay. The click logic for the regular four bars is not changed.
- **Improvised solos (new):** during your own improv windows the script plays a generated solo for your instrument and song. It works for:
  - Practice -> **Improv only** (loops the picked solo section, including seamless wraps)
  - Live band -> your solo set to **Improvised** in the Band Menu
- **Every instrument, every song:** 159 songs x all instruments used by any chair (saxes, brass, bass, piano, e-piano, organ, guitar, vibraphone, clarinet, flute, accordion, drums, brushes, congas, bongos, cowbell, shaker, tambourine). Solos are generated for every solo slot, so live trade turns, duets and practice picks all have notes.
- **Free, varied solos:** every solo is built from phrases with their own pace. Slow held notes and rests, relaxed lines, quick pickups, and fast runs (triplets/16ths when the tempo allows) alternate inside the same solo, so the speed changes instead of following the tune or a steady rhythm. No dead holes: melodic, bass and keys solos never leave more than about half a second of silence, long notes are real holds instead of repeated same-lane pokes, and phrases cover their whole length. Note choices use the game's own lane maps (`names`, `deg`, chord tones, chord/scale per segment) and the song feel (swing, bebop, latin, funk, ballad, waltz, straight, real swing offbeats, tempo maps), but chord tones only anchor phrases: passing tones, leaps, riffs, arpeggios and runs are picked freely.
- **Octave keys:** melodic instruments, bass and keys use the game's own Octave Up key for high run peaks and held climax notes (about 7% of note groups; the runtime presses it through `Input.SetOctaveTouch` right as the note fires). The game disables octave keys and note holds for drums and percussion, so kit solos get their size from the arrangement instead.
- **Drum kit solos are real solos:** kick/snare syncopated riffs, tom cascades, snare/tom rolls, fast flurries, open-hat/ride accents, crash + kick breaks with a light hat/ride pulse and pickups. A closed-hat or ride pulse runs under fills and tom phrases, and straight/latin/funk space phrases are light full grooves instead of single hits, so the solo keeps moving. Straight, latin and funk drum solos have no steady backbeat timekeeping. Swing/bebop/ballad/waltz use short ride-cymbal comping phrases mixed with the same solo vocabulary. Brushes use sweep/tap phrases, toms, kick and crashes. Drums still keep the song's tempo, with triplet grids at fast speeds and 16ths/sextuplets when the tempo allows.
- **Safe rates:** stays under the game's improv limits (game cap is 24 events/second). Drum kit bursts are capped at 11.8 notes/second (about 23.6 events/second with press and release) and all other instruments at 9 notes/second; drum solos average about 8.2 notes/second (Brushes about 4.7). At least 8 notes in every window of 7.5+ beats, at least 2 notes in every short window of 1.2+ beats, no mono overlaps, no silence over 1.5 s in any window.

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
| `ImprovData_1.luau` ... `ImprovData_4.luau` | Generated solo data (about 1.4 MB, 4 parts). The script fetches these from this repo at startup and caches them for the session. |
| `tools/gen_solos.py` | Generator: tempo map, feel styles, phrase-based solos with varying speed (slow holds, relaxed lines, fast runs, pickups, breaks), drum kit solo phrases (riffs, tom runs, rolls, breaks), melodic/bass/keys/perc patterns, window patch pass, rate cap, encoder, data writer, roundtrip check. |
| `tools/judge_solos.py` | Judge: checks every window (note count, density, event rate, gaps, chord-tone adherence, mono overlaps). |
| `tests/logic_test.luau`, `tests/data_test.luau` | Offline Luau CLI checks for the timing logic and the data files. |
| `.github/workflows/build-improv-data.yml` | GitHub Action: runs the generator on the repo dump and commits `ImprovData_1..4.luau`. |
| `dump/`, `reference/`, `notes/` | Game data, reference scripts, local grab notes. |

Data layout: `songs[SongId][InstId][slotIndex] = string`. Every note is 5 base-36 chars: 2 delta centibeats from the previous note, 1 lane/octave code (`0..7` normal lane 1..8, `8..15` lane 1..8 octave up, `16..23` lane 1..8 octave down), 2 duration centibeats. The runtime clips notes to the active window (`window.StartBeat .. window.EndBeat`), sets the octave touch for shifted notes, and sends notes through `Input.AutoPress("Improv", lane, stamp)` / `Input.AutoRelease("Improv", lane, stamp)`, so the game's own Improv HUD plays audio and sends the live Net `Improv` events.

## Generate / check again

```bash
python3 tools/gen_solos.py     # writes ImprovData_1..4.luau and tools/out/solos.json
python3 tools/judge_solos.py   # prints window stats
```

## Workflow

The GitHub Action reruns `python3 tools/gen_solos.py` and `python3 tools/judge_solos.py` on the repo's `dump/` data and commits the 4 data parts.

## Test status

- Generator + judge run (phrase-based solos + drum kit solos + octave accents): 159 songs, 2538 solos, 276,482 notes, 1,382,410 data chars, 5560 windows checked, 0 missing solos, 0 notes outside a slot, 0 mono overlaps, 0 problems flagged. Chord tones: bass 93.0% on-beat / 81.5% off-beat, mono 78.0% / 72.1%, poly 85.6% / 79.3%. Octave-up notes: 20,293 (7.3%).
- Fullness / no dead air: melodic, bass and keys solos have max silence under 0.6 s; max same-lane streak for winds is 4 (Wild Side 3rd Alto now has 50 notes in its 9 bars, with real holds, octave peaks, and no multi-second hole).
- Drum kit solos (232 Drums + 3 Brushes solos, 57,664 notes): Drums average 8.2 notes/second (was 5.5), 1-second windows split about 2% slow (<=2 notes), 16% medium (3-5), 82% fast (>=6), bursts capped at 11.8 notes/second, max onset gap 0.84 s. Whiplash Drums (56 beats, 215 bpm): 162 notes (10.4 notes/s) with tom cascades, triplet flurries, open-hat accents, crash/kick breaks with light ride pulse, and no empty bars (was 114 notes in v7).
- `JazzBandSimulator.luau` parses and runs cleanly in the Luau CLI; `tests/logic_test.luau` and `tests/data_test.luau` pass; generator output is deterministic.
- **Not tested in Roblox yet:** octave-key playback timing, the fuller drum solos, and solo sound in game. Test on the PC build with Potassium in game, first in Practice -> Improv only.
