# 04 — AI architecture

The computer opponents run at three layers: a **strategic** per-prefecture brain (bank 8), the
**economic/demographic** drift baked into the world update (bank 14), and the **tactical** battle AI
(banks 9/11). All three score against the same record model ([schema.md](schema.md)).

## Strategic AI — bank 8 (`ai_prefecture_turn`)

Driven once per AI-held prefecture from bank 1 `run_prefecture_ai`. `ai_prefecture_turn` (`$A3D7`) runs
a fixed agenda:

1. **`ai_develop`** (`$A2D7`) — domestic: `ai_hire_men`, `ai_build`, `ai_flood_control`,
   `ai_reward_officers`, `ai_recruit_wanderer`, plus supply upkeep (`ai_manage_supply`:
   `ai_make_weapons` Metal→Gold, `ai_get_food`).
2. **`ai_try_expand`** (`$A231`) — outward: `ai_find_attack_target` / `ai_find_recruit_target` /
   `ai_find_incite_target` scan neighbors (`ai_find_best_neighbor` with a filter + scorer), then
   `ai_try_incite` / `ai_launch_attack`.
3. **diplomacy** — `ai_transfer_officer`, `ai_send_supplies`, `ai_challenge_duel`, `ai_offer_bribe`
   (the AI offers the human Gold), `ai_consolidate`.

`ai_launch_attack` (`$ACD1`) assembles an army from deployable officers (`is_deployable_officer`) and
sets `pending_event = 1` — handing off to the tactical engine ([ch.06](06-combat-overview.md)). Officer
selection for actions goes through bank 1's `random_ready_officer` / `highest_loyalty_officer`
(the two `coresident_8=[1]` calls).

## Economic AI — bank 14

Not a planner, but per-turn drift that favors the AI at higher difficulty: `ai_income_bonus`
(difficulty-scaled Gold/Food), `ai_incite_citizens` (spend to raise Support), and the difficulty terms
threaded through `collect_taxes`, calamity rolls, and `spawn_new_lord`. Human vs AI is branched by
`is_player_leader` / `sub_matches_player` throughout bank 14.

## Tactical AI — banks 9 & 11

Per-battle. `ai_battle_strategy` (bank 9) picks a strategy code **0–7**; `dispatch_ai_planner`
(`$BAB8`, bank 11, indexed by `ai_strategy`) runs the matching per-strategy planner (aggressive /
defensive / encircle / …). Per-officer decisions score cells via `threat_at` (`ai_best_cell`/
`ai_best_score`), choose actions from `tbl_ai_action_lo/hi` (weighted by category), and move with the
bank-11 pathfinder over the `terrain_grid` / `cell_owner_grid`. Deploy and reinforcement are AI-planned
in bank 11 `init_battle`. Details: [ch.07](07-tactical-engine.md).

## The scoring substrate

All three layers read the same numbers, so the "AI" is mostly **thresholded record arithmetic**:
Support≥40 gates income and most actions; the moral triad drives recruit/loyalty; `officer_rating`
(= Body/5 + Men) and army strength (`sum(stat2)/5 + sum(stat1)`) drive combat choices; Courage
(`officer_stat(x,2)`) gates duel acceptance. There is no search/lookahead — it is greedy per-turn
evaluation, which is why generic-first naming exposed the model cleanly.
