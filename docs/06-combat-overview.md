# 06 — Combat overview

BK has **two** combat systems. A strategic clash resolves on the world map (fast, statistical); a
tactical clash drops into a 14×12 grid battle ([ch.07](07-tactical-engine.md)). Which one fires depends
on the situation, and both share the `battle_roster` (`$77DF`) and the `battle_result`/`battle_winner`
globals.

## The trigger

Combat starts when a command or the AI calls **`init_battle`** (`$9102`, bank 1): it packs the
attacker/defender prefectures + the chosen army into `battle_roster` (side-0 @+0, side-1 @+7; 7-byte
entries) and sets `pending_event = 1`. The mode loop ([ch.02](02-control-flow.md)) then hands off. The
callers:

- **player** — `cmd_war` (bank 3/6) → assemble army → `init_battle`.
- **strategic AI** — `ai_launch_attack` (bank 8) → `init_battle`.
- **siege** — `resolve_prefecture_battle` (bank 7) for map-level assaults.

## Strategic siege — bank 7

`resolve_prefecture_battle` (`$AFCF`) is the map-level engagement: `eval_battle_odds` compares attacker
vs defender strength (army = `sum(stat2)/5 + sum(stat1)`), `split_army_by_stat` divides forces,
`exchange_casualties` inflicts losses by ratio, and the outcome (`battle_result` 2–6) drives capture/
rout: `scatter_defeated_officers`, `capture_defeated_officer`, `transfer_war_spoils`. `simulate_auto_battle`
runs the same math headless for the "watch the computer play" mode. This path never enters the grid — it
is the quick resolution used for AI-vs-AI and overwhelming odds. Empty targets are absorbed
(`absorb_prefecture`); held targets that need the grid set `pending_event = 1`.

## Tactical grid — banks 9/10/11

When a battle needs the player at the controls, `pending_event = 1` swaps in bank 9 (the engine),
co-resident with bank 10 (controller) and bank 11 (AI + map setup). The 30-turn grid fight, combat
formulas, terrain/fire, and command UI are [ch.07](07-tactical-engine.md).

## Aftermath — banks 12/13

Win or lose, the mode loop routes to `os_run_mode(5)` = bank 12 (`$8000` aftermath) + its coresident
bank 13 (`$A000` resolution). This pair (verified `coresident_12=[13]`/`coresident_13=[12]`):
- **awards the prefecture** to the victor and installs a new ruler (`install_new_ruler`,
  `finalize_battle_aftermath`, `strongest_vassal_leader`);
- **places captives** by type & side (`process_captives`: the player gets an interactive
  recruit/capture/release menu, `player_capture_menu`; the AI auto-resolves, `process_ai_captives`);
- **moves supplies/fate** — `transfer_supplies_to_victor`, capture/death messaging (`officer_fate_msg`,
  `play_capture_cutscene`), and support/econ fixup (`finalize_prefecture_econ`).

So the full combat pipeline is **`init_battle` → (siege OR grid) → bank 12/13 aftermath → back to the
world turn**, all coordinated through `pending_event` and the `battle_roster`.
