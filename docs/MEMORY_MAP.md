# MEMORY_MAP — the consolidated address map

One-stop pointer to where everything lives. Field-level detail is in [schema.md](schema.md) (records)
and [data-map.md](data-map.md) (RAM globals + ROM tables); this is the top-level map.

## PRG banks (32 × 8K, MMC5; ROM = 393232 B)

| banks | kind | contents |
|---|---|---|
| 31 | fixed OS (`$E000`) | VM interpreter, dispatcher, syscalls, ext-ops, APU drivers, native floor |
| 30 | semi-fixed lib (`$C000`) | universal UI/record/text bytecode library (122 subs) |
| 16 | app lib (`$A000`) | app-tier UI selectors, sprite/map render (33 subs) |
| 2 | battle-action lib (`$A000`) | tactical combat + roster actions (48 subs) |
| 1, 0, 9, 12, 14, 26 | `$8000`-lib mode banks | 1=core engine/world-turn · 0=title/new-game/ending · 9=battle engine · 12=post-battle · 14=world-update · 26=title |
| 3,4,5,6,7 | `$A000` command banks | Fight/Service/Make/Move/Solicit · Heroes/Ally · town-econ · View · siege |
| 8 | `$A000` strategic AI | per-prefecture AI turn |
| 10, 11 | `$A000` battle | controller · AI + map setup |
| 13, 15 | `$A000` coresident | post-battle resolution (↔12) · calamities/events (↔14) |
| 17–24, 27 | data | records / graphics / strings (`JMP $0000` guard header) |
| 25 | empty | all `$FF` |
| 28 | **native 6502** | sound engine (code, ↔ NA2) + BK song data |
| 29 | data | sound / instrument data |

## RAM ($0000–$7FFF)

- **$0002–$0006** — VM registers (`vm_sp`/`vm_fp`/`vm_ip`, family-invariant); `$0050` = `syscall_id`.
- **$07xx** — native sound-engine channel state (bank 28; `$07B3` sound param, stride 4 × 4 channels).
- **$6005** — `char_array` (255 × 18): the officer/person records ([schema.md](schema.md)).
- **$71xx** — control globals: `turn_counter`, `scenario`, `difficulty`, `pending_event $71FA`,
  `deadline_turn $71F7`, `sys_flags $71FB`.
- **$72xx–$73xx** — `player_slots $7231`, per-lord turn/flags (`$7238/$7243/$7259/$726F`), relation
  matrix `$72C1`, `prefecture_flag $7290`, `prefecture_array $733A` (49 × 24).
- **$77xx–$7Fxx** — battle state (`battle_roster $77DF`, `battle_winner/result/turn`, the 14×12 grids),
  command dispatch (`cur_command $7AB4`, `cur_prefecture $7AB2`, `map_focus $79CA`), siege state
  (`siege_* $7BEx`), census (`$7AC6/$7AF7/$7B28`), picker + battle scratch. Full list: [data-map.md](data-map.md).

## ROM tables

Dispatch (`dispatch_cmd/view/fight/ai_planner`), per-command effect (`tbl_cmd_stat_gain $9F5B`,
`tbl_cmd_body_cost $9FCD`), scenario/title (bank 0), battle (`tbl_terrain_move_cost`, `tbl_ai_action`),
events (bank 14), message-index (`officer_fate_msg $F35C`), sound (`tbl_note_freq/volume_env/track_ptr`).
Catalog: [data-map.md](data-map.md). Graphics/CHR/palette operands are intentionally unlabeled.
