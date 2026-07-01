# 02 — Control flow (the runtime spine)

How a session actually runs, from power-on to game-over. The topology (who-calls-whom) is in
[bank-map.md](bank-map.md); this chapter is the **time-ordered flow** through it. Everything is driven
by the OS mode loop (`os_main $E0E6`, [ch.01](01-boot-and-dispatch.md)) and two globals:
`pending_event` (`mem_71FA`) — the inter-mode result code — and `cur_command`/`cur_prefecture`.

## The mode loop

`os_run_mode(mode)` (`$E03B`) stores `mode` in `os_mode` and calls one of the six `$8000`-lib banks via
`call_banked_routine`. The six `banks_at_8000` **are** the six mode handlers:

| mode | bank | handler | role |
|---|---|---|---|
| 6 | 26 | (title) | "KOEI PRESENTS" logo/credits |
| 3,4 | 0 | `title_menu` / `new_game` | New Game / Continue; scenario + player + officer setup; endings |
| 1 | 14 | `world_turn_entry` → `advance_month` | monthly/yearly world update + events ([ch.05](05-events-and-lifecycle.md)) |
| 0 | 1 | `run_world_turn` | the per-prefecture turn: player menus + AI ([ch.03](03-player-commands.md), [ch.04](04-ai-architecture.md)) |
| 2 | 9 | tactical battle | the 14×12 grid battle ([ch.07](07-tactical-engine.md)) |
| 5 | 12 | post-battle aftermath | captives / new ruler ([ch.06](06-combat-overview.md)) |

## The annual cycle

`os_main` loops: `play_music_for_71F6` → `os_run_mode(1)` (bank 14 advances the month: tax, census,
aging, calamities) → `os_run_mode(0)` (bank 1 runs every prefecture's turn) → if all 7 Good-Fellow
player slots are gone (`slots7231_all_empty`) it resets, else it continues; game-over routes through
`os_run_mode(3)`. So the spine is **advance-time → take-turns → check-end**, repeated.

Inside `os_run_mode(0)` = bank 1 `run_world_turn`: for each of the 49 prefectures, if a human controls
its ruler → `run_prefecture_menu`/`run_ruler_menu` (the player command loop); otherwise →
`run_prefecture_ai` (bank 8 strategic AI). A prefecture turn ends by returning a `pending_event`.

## `pending_event` — the inter-mode signal

Banks don't call each other for battles/captures/endings; they **set `pending_event` and return**, and
`os_main`/`os_run_mode` routes on it. The codes (from the bytecode walk):

| `pending_event` | meaning | routed to |
|---|---|---|
| 0 | none / continue | — |
| 1 | tactical battle pending (`ai_launch_attack`, `cmd_war`, siege) | `os_run_mode(2)` → bank 9 |
| 2 | officer captured (player-relevant) | bank 0 `handle_capture_event` |
| 3 | game over | `os_run_mode(3)` → bank 0 |
| 4 | prefecture conquered | bank 0 `handle_conquered_event` |
| 5 | restart / play-again | resets the loop |

`init_battle` (`$9102`, bank 1) is the hinge: it builds the `battle_roster` (`$77DF`, side-0 @+0 /
side-1 @+7) from an attacker/defender + army, sets `pending_event = 1`, and returns — then the mode
loop swaps in bank 9 to fight it, and bank 12/13 to resolve the aftermath. See [ch.06](06-combat-overview.md).

## Command dispatch

Within a player turn, a menu selection becomes a command: `set_command_and_run` (`$938F`, bank 1) sets
`cur_command` from `tbl_cmd_id`/`tbl_cmd_mode` and re-enters the owning bank, whose `dispatch_cmd`
function-pointer table (`tbl`/`dispatch_*` in [data-map.md](data-map.md)) jumps to the handler. Each
handler returns a command id that feeds `apply_command_exp`/`apply_command_body` (stat growth). Full
command catalog: [ch.03](03-player-commands.md).
