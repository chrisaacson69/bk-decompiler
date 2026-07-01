# 07 — Tactical engine (the 14×12 grid battle)

The deep end. When `pending_event = 1` needs the player at the controls, the mode loop swaps in **bank 9**
(the battle engine, 98 subs — the largest bank), co-resident with **bank 10** (controller / player
commands) and **bank 11** (AI + map setup). It is the family's engine+controller+setup split.

## The board

A **14×12 cell grid**, mirrored across three parallel RAM arrays (indexed `y*14 + x`):
- `terrain_grid` (`$7A9C`) — per-cell terrain type (drives move cost `tbl_terrain_move_cost` + defense).
- `cell_owner_grid` (`$7C94`) — per-cell zone/owner.
- `cell_flags` (`$7BEC`) — per-cell working flags (bit7 reachable/visited, bit6 mark) for pathfinding.
- `cell_data` (`$7D3C`) — per-cell word (occupying unit / move-cost), stride 28/row.

Units are officers from the `battle_roster` ([ch.06](06-combat-overview.md)); the acting officer is
`cur_officer` / `cur_roster_node`, the cursor is `cur_cell_x/y`.

## The loop — bank 9

`run_battle` → `run_battle_loop` (up to **30 turns**, `battle_turn`) → `process_side_turn` for each
side. A side's turn iterates its units; each unit either takes a player command (bank 10) or an AI
decision (bank 9/11). The loop exits when one side is eliminated or turn 30 is hit, setting
`battle_winner` / `battle_result`.

Combat math (bank 9): `calc_attack_damage` / `unit_strength` fold in Men (`+16`), troops (Body `+5`),
Arms, terrain, and the archer/charge modifiers; fire spreads across the grid as an area hazard; capture
and rout are resolved inline. `+29` battle-scratch RAM globals (`ai_action`, `unit_scr_x/y`,
`deploy_*`, `fire_mode`, …) hold the transient state.

## Player commands — bank 10

The controller draws the command window (`cmd_window_open`) and the deploy/roster menus, and dispatches
the player's per-unit choice: **attack / duel / charge / move / ranged / retreat**, plus target-cell
selection over `cell_flags`. It calls the bank-9 engine to apply each action.

## AI & setup — bank 11

`init_battle` (bank 11) loads the terrain/zone grids from data banks (via `memcpy_banked` bank 245/246),
AI-deploys both sides, and picks reinforcements. Per-turn AI: `ai_battle_strategy` (bank 9) → the
`dispatch_ai_planner` table (`$BAB8`, by `ai_strategy` 0–7) runs the matching planner; per-unit,
`threat_at` scores candidate cells (`ai_best_cell`/`ai_best_score`), the action is chosen from
`tbl_ai_action_lo/hi`, and the bank-11 pathfinder walks the grid honoring terrain move-cost
(`ai_scratch_0..7` = its planning buffer).

## Hand-off

On exit the engine sets `battle_winner`/`battle_result` and returns; `pending_event` routes to
`os_run_mode(5)` = the bank 12/13 aftermath pair, which awards the prefecture, installs a new ruler, and
resolves captives ([ch.06](06-combat-overview.md)). Nothing here calls the aftermath directly — the mode
loop and `pending_event` keep engine, controller, and resolution decoupled.
