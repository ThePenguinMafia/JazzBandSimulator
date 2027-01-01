# Jazz Band Simulator — local grab (2027-01-01)

Local phase is complete. Everything the cloud needs is in this folder.

## What was grabbed

| Path | What it is |
| --- | --- |
| `dump/improv/<SongId>.json` | 159 songs. Per song: metadata, scale-by-kind, practice sections, solo slots, default assignments, all 20 chairs with practice pick + live windows, and lane maps (`maps["slot:<n>"][Inst]`, `maps["pick:<fromQ>:<toQ>"][Inst]`). |
| `dump/improv_index.tsv` | One line per song (id, status, meter, sections, slots, bytes). 159 OK, 0 fail. |
| `dump/improv_instruments.json` | 23 instrument variants used (AltoSax, TenorSax, BariSax, Trumpet, Trombone, BassTrombone, Drums, Brushes, UprightBass, ElectricBass, Piano, EPiano, Organ, JazzGuitar, Vibraphone, Clarinet, Flute, Congas, Bongos, Cowbell, Shaker, Tambourine, Accordion): range, improvCenter, written, kit, lanes8. |
| `dump/improv_chairs.json` | 20 chairs (ALTO_LEAD, ALTO_2, ALTO_3, TENOR_1, TENOR_2, BARI_1, BARI_2, TROMBONE_1..4, TRUMPET_1..4, DRUMS, BASS, PIANO, ACCESSORY, GUITAR) with display names, sections, default instrument. |
| `dump/data/SongData/*.json` | 139 SongData modules (Active, Encore, Duet songs): full `Parts`, `Chords`, `Sections`, `Slots`, `Main`, `DrumSolos`, etc. |
| `dump/data/Shared_*.json` | All Shared module data tables (Config, Songs, Chairs, Products, Instruments, Timing, UITheme, ...). `Songs_call_PublicList.json` = 112 Active songs. `Shared_Songs.json` = all 159 songs with full data (67 MB). |
| `dump/scripts/*.lua` + `dump/scripts_index.tsv` | 422 decompiled client scripts (Potassium). Key files below. |
| `dump/tree.txt` | Service tree snapshot (ReplicatedStorage.JBS + PlayerScripts). |
| `reference/Sakizu_AutoPlay.lua` | Sakizu AutoPlay source (UI shell + normal 4-lane autoplay). |
| `reference/MatchHisTempo_UI_reference.luau` | TEMPO script (same Sakizu UI shell with footer credit, presets, config). |

Stats: 159 songs (112 Active, 19 Encore, 8 Duet, 20 Retired), 20 chairs = 3180 chair rows, 5560 live improv windows, 23 instruments, 145 distinct practice pick ranges. Every chair in every song has a practice pick and at least one window. 45 songs have different practice pick bars by chair. Max windows per chair = 7 (BrassAfterDark, DRUMS).

## Improv facts (from the live client code)

- **Gamepass:** `ImprovPass` = "Improvised Solos", product Id 2104912292 (GamePass). `State.HasPass("ImprovPass")`. Practice "Improv only" and live "Improvised" mode both need it (user owns it). `Gameplay.StartPractice` line ~1510: refusal "Improvising needs the Improvised Solos pass."
- **Keys:** lanes 1..8 default `A S D F J K L ;` (`Input.lua` line 35, Settings line 88). Octave keys `Return` (down) and `LeftShift` (up) from `Config.Improv.OctaveKeys`; not for drums/percussion. Octave shift is optional; lane maps already cover a range.
- **HUD bottom notes:** for each chord segment the HUD reads `plan.Timeline:LaneMaps(inst, window.SlotStart, window.SlotEnd)`. Each map gives `Degrees[1..8]` (e.g. `1 2 b3 4 5 6 b7 8`), `Names[1..8]` (e.g. `D E F G A B C D`), pitches, and `Segment.LaneScale` (the "Dorian"/"Mixolydian" text) / `Segment.Scale`. These are saved in the `maps` of every song JSON. Drums/kit use `Inst.Lanes8` (Kick, Snare, HatClosed, HatOpen, Ride, TomHigh, TomFloor, Crash, ...).
- **How a note is sent:** `ImprovHUD.Press(lane, time)` (`126_...ImprovHUD.lua` line ~2109) calls `Input.Press("Improv", lane)` and, in live mode, `Net.Event("Improv"):FireServer(lane, true, playedTime, octave)`; `Release(lane, time)` fires `(lane, false, playedTime)` (line ~2265). Audio plays locally with pitch from `Charts.ImprovPitch(plan, inst, window, beat, lane, octave)` (line ~2145). `Input` exposes `Input.Pressed`/`Released` signals; calling `Input.Press("Improv", lane)` / `Input.Release("Improv", lane)` (or the game keybind) drives the HUD. The script must not call `Net` itself if using the game's own path.
- **Practice "Improv only":** `UI.Practice` mode `Improv` (line ~590). `Gameplay.StartPractice` builds assignments with `{Chair=chair, Mode="Improv"}` on slot 1 (or given slot), builds the plan, then `PracticeLoop.SongImprov(songId, chair)` → `PracticeSections.ImprovPick(plan, chair, instOf, recorded)` picks the section (bar range) shown under SECTION. The practice loop uses `FreeWindow(plan, FromBeat, ToBeat)` over that section and repeats until Stop (`PracticeLoop.FreeWindow`, `Gameplay.StartPractice` ~1570-1830). Difficulty is ignored in Improv only.
- **Live band:** `BandMenu` lets a pass owner pick "Improvised" mode for their own solo (line ~863). On stage, `newRun` collects `Charts.ImprovWindows(plan, chair)` filtered by the active run times; `ImprovHUD.Begin` gets the plan, session, chair, windows, conductor. Results chip "Improvised solo: Perfect!" exists in `UI.Results` line ~221; server-side scoring is not in client code. `Config.Improv`: `HomeBand=9, LeapLimit=9, MaxEventsPerSecond=24, MaxOffsPerSecond=48, OctaveSlack=2, OffBurst=64, StatsMinNotes=8, TimeTolerance=0.9`. Profile shows Solos / Notes improvised / Average score. No client-side per-note grade for improvisation.
- **Song data:** `SongData.<Id>` has BPM, Bars, Chords (one string per bar like `Bbm7:2 Eb7:2`), Meter, Key, Parts (per chair, compact event strings `beat,ms,midi,dur,...;`), Slots (original chairs, format, turn beats), Sections, TPB. `Arranger.Plan` / `MidiArrangement.Plan` build Sections/Slots/ChordList/Timeline. For Midi songs with a TempoMap, `warpPlan` converts beats with `TempoMap.ToClock`; `dump/improv` already contains warped beats.
- **Relevant dump/improv JSON fields:** `sections[]` {Id, Label, Bars, FromBar, ToBar, FromQ, ToQ, Slot, Solo}; `slots[]` {index, kind, startBeat, endBeat, startBar, endBar, originalChairs, originalFormat}; `chairs[chairId]` {inst, practice {name, bars, fromBar, toBar, fromQ, toQ, slot, mine, noSolo}, windows[] {slot, turn, role, format, pickup, startBeat, endBeat, startBar, endBar, startT, endT, partnerChair}}; `maps["slot:<i>"][inst]` / `maps["pick:<fromQ>:<toQ>"][inst]` → `{kit:false, segs:[{sb, eb, chord, scale, laneScale, deg[8], names[8], chordTone[8]}]}` or `{kit:true, lanes:[{hit, vol, speed}]}`.

## Useful source files (dump/scripts)

- `023_..._Gameplay_Input.lua` — key defaults, `Input.Press/Release`, octave, modes.
- `126_..._Gameplay_ImprovHUD.lua` — HUD drawing, LaneMaps labels, Press/Release, Net Improv, octave.
- `024_..._Gameplay_Gameplay.lua` — newRun, StartPractice, ImprovHUD.Begin, HasPass checks.
- `065_..._Gameplay_PracticeLoop.lua` — SongImprov, SectionSolo, FreeWindow, SectionNotes.
- `188_Shared_Shared_PracticeSections.lua` — ImprovPick (bars), SoloRole, Range.
- `130_Shared_Shared_Charts.lua` — ImprovWindows (line 2942), ImprovPitch (3075), CompMap, SoloLayout, Build.
- `241_Shared_Shared_MusicTheory_HarmonicTimeline.lua` — LaneMaps, HomeRoot, LanePitch.
- `184_..._Scales.lua`, `254_..._Chords.lua`, `246_..._Pitch.lua` — degree labels, chord parsing, scale sets.
- `091_..._UI_Practice.lua` — practice room UI, Improv only mode (line 590), ImprovLock, SongImprov usage (line 951).
- `066_..._UI_BandMenu.lua` — live "Improvised" mode toggle (line 863, HasPass).
- `071_..._UI_ImprovLock.lua`, `120_..._UI_Results.lua` (line 221), `121_..._UI_Profile.lua` (line 791+).

## What is left for cloud

1. Generate the solos: 159 songs × 20 chairs (drums/percussion get drum-lane patterns instead of notes) using `dump/improv` (chords, scales, lane maps, bars, windows, feel/swing/BPM) + SongData written lines as reference. 8 lanes per chord are in `names`/`deg`; fit rhythm to song feel and bar count; judge/polish pass.
2. Build the new standalone script with the same Sakizu UI (see `reference/`), keep normal 4-lane autoplay unchanged, add improv autoplay for live Improvised solos + practice Improv only.
3. Live verification must happen back on the PC (Roblox is not available in cloud). Current live state: Potassium attached, in Jazz Band Simulator, anti-AFK running.

## Not available locally

- Server-side improv scoring logic (client only sees Net `Improv`/results chip). We can aim for on-beat, chord/scale-correct notes and sane note counts; exact criteria are not in client code.
- Roblox screenshots of the live improv HUD from this session (user's attached screenshots cover the practice UI and HUD).
