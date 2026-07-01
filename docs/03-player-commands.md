# 03 — Player commands

Every action a human ruler/officer can take. A menu pick → `set_command_and_run` (bank 1) sets
`cur_command` → the owning bank's `dispatch_cmd` function-pointer table jumps to a `cmd_*` handler →
the handler returns a command id → `apply_command_exp` (`tbl_cmd_stat_gain $9F5B`) + `apply_command_body`
(`tbl_cmd_body_cost $9FCD`) apply the stat growth / Body cost. Record field meanings: [schema.md](schema.md).

## The command banks

The command group lives in a `$A000`-app bank; each is a `dispatch_cmd` table over `cur_command`:

| bank | group | commands (→ `cmd_*` subs) |
|---|---|---|
| **5** | town / economy | Market (buy/sell Food/Fur/Arms), Downtown, Smithy, Recruit, Divine, Rumors, Train, Feast, Give, Incite |
| **3** | Fight/Service/Make/Move/Solicit | `cmd_fight` (War + beast-hunt), `cmd_service` (Flood/Farm/Build), `cmd_make` (Ships/Weapons), `cmd_move` (Hero/Supplies/To-Exile), `cmd_solicit` (Gold/Metal) |
| **4** | Heroes / Ally | `cmd_treaty`, `cmd_invite_lair`, `cmd_brotherhood`, `cmd_exile`, `cmd_promote`, `cmd_orders`, `cmd_hire_men`, `cmd_give_men` |
| **6** | View / Solicit / Fight | the info screens (`draw_officer_info`, `view_list_screen`), `cmd_solicit`, `cmd_war`, `cmd_rest`, `cmd_surrender`, `cmd_save_game` |
| **7** | War / siege | `resolve_prefecture_battle` (strategic siege), `cmd_incite_officer`, `cmd_recruit_defectors` ([ch.06](06-combat-overview.md)) |

Two banks share a `cmd_solicit` (bank 3 = Gold/Metal, bank 6 = Food/Metal) and `cmd_war` (bank 3 opens
it, bank 6/7 resolve) — the Solicit and Fight menus span banks because the menu tree is split by mode.

## The shared machinery (bank 1)

Every command reuses bank-1 primitives:
- **Officer selection** — `select_officer_from_list` (`$8CAA`, the universal paged 13-row picker) and
  `multi_select_officers` (`$8E5C`, toggle-select up to N, used by battle/exile/give).
- **Economy helpers** — `calc_supply_capacity`, `max_affordable`, `effective_food_supply`; the
  buy/sell caps ($270F Gold/Food, $03E7 Metal) match the manual and un-genericized the record fields.
- **Info display** — `draw_prefecture_screen` (`$87C6`, the Home screen: Gold/Food/Fur/Metal/Rate/
  Heroes/Men/Support/Castles), `draw_officer_info` (bank 6, the stat block).
- **Stat growth** — `apply_command_exp`/`apply_command_body` per `cur_command`.

## Persuasion / recruitment engine

Recruiting, inviting, and soliciting all run through the **moral-triad compatibility** model
(Integrity/Mercy/Courage = `get_char_stat(rec,0/1/2)`, ext `+20/+21/+22`; [schema.md](schema.md)):
`calc_persuade_power` / `recruit_officer_ui` succeed when a target's triad is close to (but ≤) the
recruiter's, scaled by Loyalty (`+13`) and the relevant stat. High-Mercy rulers yield less to Solicit —
confirmed by bank 8's `ai_make_weapons` soliciting Gold when `get_char_stat(leader,1) < 50`.
