# BK data map — RAM globals, ROM tables, strings (the data walk)

> Companion to [schema.md](schema.md) (record field layouts). This is the **global** data map: the
> work-RAM control variables, the ROM dispatch/parameter tables, and the string/graphics conventions.
> All labels live in `mesen-labels.toml` (`[ram]` + per-bank `[prg.bankN]`). Data walk done 2026-07-01.

## Work-RAM globals ($6000–$7FFF)

The record arrays and their field layouts are in [schema.md](schema.md): `char_array` $6005 (255×18),
`prefecture_array` $733A (49×24), `player_slots` $7231, relation matrix $72C1, per-prefecture flags $7290.
Everything else is control/scratch state — all 64 remaining were named from their bytecode-walk roles:

| group | vars |
|---|---|
| **control / mode** | `pending_event` $71FA (0=none 1=battle 2=capture 3=game-over 4=conquer 5=restart), `os_mode` $799C, `battle_active` $7A0A, `deadline_turn` $71F7, `sys_flags` $71FB, `resume_flag` $71FD, `msgbox_overlay_active` $7A41, `suppress_recruit_flag` $7AB0 |
| **command dispatch** | `cur_command` $7AB4, `cur_prefecture` $7AB2, `map_focus` $79CA, `world_turn_idx` $71FF, `lord_turn_flag` $7243 |
| **current-prefecture totals** | `cur_officer_count` $7AAC, `cur_men_total` $7AAE, `cur_ready_men` $7B50, `officer_list_buf` $7947 |
| **officer picker** | `pick_saved_count` $7B48, `pick_saved_page` $7B4A, `pick_multi_active` $7B4C, `encounter_flag` $7B4E |
| **siege (bank 7)** | `siege_attacker` $7BF0, `siege_defender` $7BEE, `siege_adjacency` $7BF2, `siege_reinforce` $7BF4, `siege_target_idx` $7BF5, `siege_escape_list` $7BF6, `siege_sprite_a/b` $7C86/$7C88 |
| **capture / ending** | `captured_officer` $7A0E, `defeated_ruler_id` $7936, `ending_ruler` $7AA0, `ending_is_player` $7AA2, `new_game_flag` $7A9E, `event_shown` $7C8A |
| **battle scratch (9/10/11)** | `battle_sprite_h0..h4` $7F2E–$7F36, `deploy_sprite_chr` $7A78, `ai_best_cell/score` $7A8A/$7A8C, `saved_cell_y` $7ED4, `ai_scratch_0..7` $7F3C–$7F43 |
| **save** | `save_sig_k/o/e/i` $77D5–$77D8 ("KOEI" disk signature) |

Battle-engine RAM (grid, roster, cursors, AI state) was named during the bank-9/10/11 walk — see the
earlier `[ram]` block (`battle_roster` $77DF, `battle_winner`/`result`/`turn` $77DC–$77DE, `cell_flags`,
`terrain_grid`, `ai_strategy`, …).

## ROM tables (the structural ones)

Graphics data (sprite CHR/attr operands to draw syscalls 8/24, palette blobs) is **intentionally
unlabeled** — the project convention (pure_strings classifies graphics banks and gives them no labels).
The tables that drive *logic* are named `dispatch_*` / `tbl_*`:

- **Command dispatch** (function-pointer arrays indexed by command/menu id): `dispatch_cmd` in banks 3/4/5/6,
  `dispatch_view`/`dispatch_solicit`/`dispatch_fight`/`dispatch_make`/`dispatch_heroes`/`dispatch_organize`
  submenus, `dispatch_ai_pred`/`dispatch_ai_planner` (bank 11, per-`ai_strategy`).
- **Per-command effect** (bank 1): `tbl_cmd_stat_gain` $9F5B (3 stat-exp bytes/command, `apply_command_exp`),
  `tbl_cmd_body_cost` $9FCD (`apply_command_body`), `tbl_cmd_id` $9F02 / `tbl_cmd_mode` $9EEA
  (`set_command_and_run`).
- **Scenario / title** (bank 0): `tbl_scenario_officers` $9816 (7 starting officers/scenario),
  `tbl_menu_box_geom` $938F, `tbl_scenario_str`/`tbl_mainmenu_str`/`tbl_playercount_str`, victory gfx/pal/fmt.
- **Battle** (bank 9): `tbl_terrain_move_cost` $9D74, `tbl_ai_action_lo/hi` $9EBA/$9EC4, per-scenario battle params.
- **World events** (bank 14): `tbl_pop_title` (popularity titles), `tbl_edict_str`, `tbl_deadline_str`,
  `tbl_pref_reveal_order`, `tbl_incite_str`.
- **Fixed region** (bank 31): `tbl_officer_fate_msg` $F35C (died/prisoner/… pointers), `tbl_beast_name` $F499.

## Strings

Two passes, ~1865 labels total:
1. `tools/pure_strings.py` — front-load ASCII scan → 1535 `msg_` labels across the text banks (names bank 27,
   events bank 13, titles bank 24, command prompts).
2. `tools/ref_strings.py` — **referenced-string resolver** (code-usage oracle): decodes every raw `0xADDR`
   the banks pass to a text-drawing fn straight from the ROM, disambiguating the owner bank by which
   co-resident partner (12↔13, 14↔15, 8→1, 2/10/11→9) holds clean text. Handles the ESC/`%`-prefixed
   strings pure_strings skipped → 330 more `msg_` labels. `--all` mode adds a strict *starts-at-addr* recall
   pass for strings referenced outside text-fn args (event/ending text).

The KOEI text format: NUL-terminated, `%s`/`%4d` printf specifiers, `\x1B`-prefixed control sequences
(cursor/color/window: `C0`/`C2`, `=7"`, `W`), `\x0A` newline, `\x01` field separator.

**Remaining (intentionally-generic):** ~570 sprite-CHR/attr/palette graphics operands — data with no
semantic content beyond "graphics for screen X"; left as raw addresses per the graphics-no-label convention.
A few event-message names are control-only strings (e.g. `ESC W` at $BADC) whose readable text is a
separate adjacent label — the event sub names (bank 15 `apply_event_*`) can be refined against those.
