# 08 — Sound (the native engine)

The one piece of **in-bank native 6502** in the whole ROM (everything else in the paged banks is
bytecode, data, or empty). The bytecode side only *requests* audio; a native music sequencer in bank 28
does the work, and the fixed-region APU drivers push it to hardware.

## The three layers

1. **Bytecode request** — game logic calls `play_music_if_enabled` / `set_sound_param` / `audio_reset` /
   `audio_is_playing` / `play_scenario_music` (fixed-region wrappers `$E28E`–`$E2C1`), which set
   `$07B3` (the requested sound/param) and the enable bit (`sys_flags & 4`).
2. **Native sequencer — bank 28** (`$8000`, real 6502, *not* bytecode). Per frame, `sound_engine_tick`
   (`$8000`) processes 4 channels in two passes (`sound_read_note` → `sound_decode_event` →
   `sound_tick_duration`/`sound_note_off`), computing pitch/volume (`sound_pitch_divide`,
   `sound_set_frequency` via `tbl_note_freq`, `sound_apply_volume` via `tbl_volume_env`) into the
   `$07xx` channel-state block (stride 4 × 4 channels). `sound_start_requested` (`$8450`, the public
   entry) kicks off a new song when `$07B3` is set and the engine is idle; `sound_load_track` reads
   `tbl_track_ptr` (`$83B0`).
3. **Fixed-region APU drivers** — `sound_update_pulse1/2/noise` (`$FEBC/$FEEF/$FF20`) and
   `syscall_sound_drive_until_idle` (`$FE9B`) read the `$07xx` state and write the NES APU (`$40xx`).

## Bank 28 = shared engine + BK song data

The **driver code** `$8000–$8360` is **byte-identical to the NA2 twin** (16% overall identity = shared
engine + game-specific soundtrack). NA2 never named its own bank 28, so BK is ahead of the twin here.
Bank 29 is **sound data** (54% NA2-shared = shared instrument/sample tables + BK song sequences); it
disassembles as garbage from `$8000`, so it is *not* code.

## How it was found (the false-positive gauntlet)

Enumerated by **reachability from the real entries** (`$8000` + `$8450`, the latter found by scanning
the fixed region for JSR/JMP into the paged windows) following only real control flow — never a blind
linear sweep. The classic false positives were all rejected: `$996E`/`$9C6E` (JSR-census `20 xx xx`
byte pairs inside song data), `$8ACE`/`$8D07`/`$8EB3` (high `.db`-ratio, don't reach RTS), `$9400`
(a lone `$40`=RTI byte), bank 29 (garbage from `$8000`), and the `$Axxx` "fixed-region call targets"
(data coincidences — there is no native bank at `$A000`). Reused `native_floor.py`'s `reach_from` +
`disasm6502`; see [walk-method.md](walk-method.md).
