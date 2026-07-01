// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank08.asm sub $A003
// $A003 ai_turn_entry
// (body @ $A008)

word ai_turn_entry(void) {
    return ai_prefecture_turn(cur_prefecture);    // $A00F
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank08.asm sub $A010
// $A010 officer_home_region
// (body @ $A015)

word officer_home_region(word arg1) {
    return sub_C169(((unsigned)(((*(byte*)((arg1->subordinate + 3)) * 18) + 0x6005) - 0x6005) / (unsigned)18));    // $A02E
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank08.asm sub $A02F
// $A02F rank_le
// (body @ $A034)

word rank_le(word arg1, word arg2) {
    return ((unsigned)*(byte*)&arg1 <= (unsigned)*(byte*)((*(byte*)&arg2 + 0x726F)));    // $A042
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank08.asm sub $A043
// $A043 ai_find_best_neighbor
// (body @ $A048)

word ai_find_best_neighbor(word arg1, word arg2, word arg3) {
    get_prefecture_adjacency(arg1, &local2);    // $A054
    local11 = &local2;    // $A05B
    local9 = 0;    // $A05D
    local6 = -1;    // $A060
    *(byte*)(fp - 7) = 0;    // $A062
    goto L_A0C6;    // $A065
L_A068:
    local10 = ((*(byte*)(local11) * 24) + 0x733A);    // $A071
    if (!(arg3)) goto L_A07E;    // $A073
    officer_home_region(local10);    // $A077
    goto L_A07F;    // $A07B
L_A07E:
L_A07F:
    *(byte*)&local8 = 0;    // $A07F
    if (!((*(arg2))(arg1, local10))) goto L_A0C3;    // $A087
    if (is_officer_captured(local10)) goto L_A0C3;    // $A08F
    local7 = effective_food_supply(local10);    // $A097
    if (!(((unsigned)local7 < (unsigned)local6))) goto L_A0C3;    // $A09B
    if (!(arg3)) goto L_A0B0;    // $A09F
    phi_val_a0b1 = (*(arg3))(*(byte*)(fp - 7), *(byte*)&local8);    // $A0AD
    goto L_A0B1;    // $A0AD
L_A0B0:
    phi_val_a0b1 = 1;    // $A0B0
L_A0B1:
    if (!(phi_val_a0b1)) goto L_A0C3;    // $A0B1
    local9 = local10;    // $A0B5
    local6 = local7;    // $A0B7
    *(byte*)(fp - 7) = *(byte*)((*(byte*)&local8 + 0x726F));    // $A0C0
L_A0C3:
    local11 = (local11 + 1);    // $A0C5
L_A0C6:
    if ((*(byte*)(local11) != 255)) goto L_A068;    // $A0CC
    return local9;    // $A0D0
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank08.asm sub $A0D1
// $A0D1 is_attack_target
// (body @ $A0D6)

word is_attack_target(word arg1, word arg2) {
    if (!(arg2->subordinate)) return 0;    // $A0DA
    if ((*(byte*)((arg2->subordinate + 17)) & 63)) goto L_A0FC;    // $A0E9
    if (!(*(word*)(((officer_home_region(arg1) << 1) + 0x7259)))) return 0;    // $A0F7
    return ((*(byte*)(((*(byte*)((arg2->subordinate + 3)) * 18) + 0x6016)) & 63) == 0);    // $A10F
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank08.asm sub $A110
// $A110 is_incite_target
// (body @ $A115)

word is_incite_target(word arg1, word arg2) {
    return (arg2->subordinate && (!(officers_same_sub3(arg1, arg2)) && ((unsigned)*(byte*)((arg2 + 18)) > (unsigned)(120 - *(byte*)((officer_home_region(arg2) + 0x726F))))));    // $A143
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank08.asm sub $A144
// $A144 is_recruit_target
// (body @ $A149)

word is_recruit_target(word arg1, word arg2) {
    local11 = ((*(byte*)((arg1->subordinate + 3)) * 18) + 0x6005);    // $A156
    if ((*(byte*)((arg2->subordinate + 17)) & 63)) goto L_A17C;    // $A161
    if (!(*(word*)(((sub_C169(((unsigned)(local11 - 0x6005) / (unsigned)18)) << 1) + 0x7259)))) return 0;    // $A177
    if (!(arg2->subordinate)) goto L_A196;    // $A180
    if (officers_same_sub3(arg1, arg2)) goto L_A196;    // $A189
    if (((unsigned)*(byte*)((arg2 + 18)) > (unsigned)55)) goto L_A19A;    // $A193
L_A196:
    phi_ret_a19b = 0;    // $A197
    goto L_A19B;    // $A197
L_A19A:
    phi_ret_a19b = 1;    // $A19A
L_A19B:
    return phi_ret_a19b;    // $A19B
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank08.asm sub $A19C
// $A19C ai_find_attack_target
// (body @ $A1A1)

word ai_find_attack_target(word arg1) {
    return ai_find_best_neighbor(arg1, is_attack_target, 0);    // $A1AA
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank08.asm sub $A1AB
// $A1AB ai_find_recruit_target
// (body @ $A1B0)

word ai_find_recruit_target(word arg1) {
    return ai_find_best_neighbor(arg1, is_recruit_target, 0);    // $A1B9
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank08.asm sub $A1BA
// $A1BA ai_find_incite_target
// (body @ $A1BF)

word ai_find_incite_target(word arg1) {
    return ai_find_best_neighbor(arg1, is_incite_target, rank_le);    // $A1CA
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank08.asm sub $A1CB
// $A1CB ai_try_incite
// (body @ $A1D0)

word ai_try_incite(word arg1) {
    local11 = ai_find_incite_target(arg1);    // $A1D5
    if (ai_find_incite_target(arg1)) goto L_A1E0;    // $A1D6
    ai_consolidate(arg1);    // $A1DA
    return 0;    // $A1DF
L_A1E0:
    local10 = calc_supply_capacity(arg1, local11);    // $A1E6
    local9 = effective_food_supply(local11);    // $A1EC
    local8 = muldiv(local10, 100, (local9 + 1));    // $A1F7
    if (((unsigned)local8 < (unsigned)(sub_matches_player(local11) ? 100 : 200))) {    // $A20C
    ai_boost_defense(arg1);    // $A210
    } else {
    if (!(roll_percent(*(byte*)((officer_home_region(local11) + 0x726F))))) goto L_A22F;    // $A226
    }
L_A22F:
    ai_launch_attack(arg1, local11);    // $A22B
    return 1;    // $A230
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank08.asm sub $A231
// $A231 ai_try_expand
// (body @ $A236)

word ai_try_expand(word arg1) {
    if (!(!(is_officer_captured(arg1)))) return 0;    // $A23B
    if (!(*(byte*)(((*(byte*)((arg1->subordinate + 3)) * 18) + 0x6016)) & 63)) return ai_try_incite(arg1);    // $A251
    if ((!((*(byte*)((((unsigned)(arg1 - 0x733A) / (unsigned)24) + 0x7290)) != 1)))) return 0;    // $A269
    local11 = ai_find_attack_target(arg1);    // $A273
    if (ai_find_attack_target(arg1)) goto L_A28C;    // $A274
    if (!(!(ai_consolidate(arg1)))) return 1;    // $A27C
    local11 = ai_find_recruit_target(arg1);    // $A286
    if (!(ai_find_recruit_target(arg1))) return 0;    // $A287
    local10 = calc_supply_capacity(arg1, local11);    // $A292
    local9 = effective_food_supply(local11);    // $A298
    local8 = muldiv(local10, 10, (local9 + 1));    // $A2A2
    if (((unsigned)local8 < (unsigned)3)) {    // $A2A6
    ai_challenge_duel(arg1, local11);    // $A2AB
    } else {
    if (!(((unsigned)local8 < (unsigned)10))) goto L_A2CF;    // $A2B5
    if (!(roll_percent(((difficulty * 5) + 75)))) goto L_A2CF;    // $A2C4
    ai_boost_defense(arg1);    // $A2C8
    goto L_A2D5;    // $A2CC
L_A2CF:
    }
L_A2D5:
    ai_launch_attack(arg1, local11);    // $A2D1
    return 1;    // $A2D6
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank08.asm sub $A2D7
// $A2D7 ai_develop
// (body @ $A2DC)

word ai_develop(word arg1) {
    local11 = (arg1->subordinate && ((unsigned)*(byte*)((arg1 + 18)) >= (unsigned)40));    // $A2F2
    local10 = ((*(byte*)(((*(byte*)((arg1->subordinate + 3)) * 18) + 0x6016)) & 63) == 0);    // $A306
    ai_domestic_action(arg1);    // $A308
    if (ai_reward_officers(arg1)) goto L_A319;    // $A311
L_A319:
    ai_recruit_wanderer(arg1);    // $A315
    if (ai_build(arg1)) goto L_A32E;    // $A31E
    if (ai_flood_control(arg1)) goto L_A32E;    // $A326
L_A32E:
    ai_hire_men(arg1);    // $A32A
    ai_manage_supply(arg1);    // $A32F
    if (local10) goto L_A362;    // $A334
    if (local11) goto L_A362;    // $A338
    if (!(arg1->subordinate)) goto L_A362;    // $A33F
    if (!(((unsigned)*(byte*)((arg1 + 18)) >= (unsigned)40))) goto L_A362;    // $A349
L_A362:
    add_word_clamped(((*(byte*)((arg1->subordinate + 3)) * 18) + 0x6013), 12, 0x03E7);    // $A35E
    phi_ret_a38e = local10;    // $A363
    if (phi_ret_a38e) goto L_A38E;    // $A363
    phi_ret_a38e = local11;    // $A367
    if (!(phi_ret_a38e)) goto L_A38E;    // $A367
    phi_ret_a38e = ((unsigned)*(byte*)((arg1 + 18)) >= (unsigned)40);    // $A378
    if (!((!(arg1->subordinate) || !(phi_ret_a38e)))) goto L_A38E;    // $A378
    phi_ret_a38e = sub_word_saturating(((*(byte*)((arg1->subordinate + 3)) * 18) + 0x6013), 12);    // $A38A
L_A38E:
    return phi_ret_a38e;    // $A38E
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank08.asm sub $A38F
// $A38F ai_solicit_passer
// (body @ $A394)

word ai_solicit_passer(word arg1) {
    phi_ret_a3d6 = roll_percent(50);    // $A39A
    if (phi_ret_a3d6) {    // $A39A
    if ((!((get_scenario() != 3)))) return (get_scenario() == 3);    // $A3A2
    local10 = random_ready_officer();    // $A3A9
    if (!(random_ready_officer())) return random_ready_officer();    // $A3AA
    add_word_clamped((arg1 + 12), calc_persuade_power(local10, arg1, (rand_mod(100) + 50)), 0x03E7);    // $A3CB
    phi_ret_a3d6 = apply_command_exp(local10, 19);    // $A3D2
    }
L_A3D6:
    return phi_ret_a3d6;    // $A3D6
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank08.asm sub $A3D7
// $A3D7 ai_prefecture_turn
// (body @ $A3DC)

word ai_prefecture_turn(word arg1) {
    if (!(arg1->subordinate)) return arg1->subordinate;    // $A3E0
    cell_flags = 0;    // $A3E5
    load_prefecture_battle_stats(arg1);    // $A3E9
    if (slots7231_any_active()) goto L_A407;    // $A3F0
    if (sub_is_type3(arg1)) {    // $A3F8
    }
L_A407:
    draw_prefecture_card(arg1);    // $A403
    ai_develop(arg1);    // $A408
    if (ai_try_expand(arg1)) goto L_A419;    // $A411
L_A419:
    ai_solicit_passer(arg1);    // $A415
    return sub_byte_saturating((((unsigned)(arg1 - 0x733A) / (unsigned)24) + 0x7A10), 1);    // $A42B
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank08.asm sub $A42C
// $A42C apply_farm_food
// (body @ $A431)

word apply_farm_food(word arg1, word arg2, word arg3) {
    sub_word_saturating((arg1 + 6), ((unsigned)(arg2 * arg3) / (unsigned)10));    // $A43A
    return add_word_clamped((arg1 + 8), arg2, 0x270F);    // $A449
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank08.asm sub $A44A
// $A44A ai_make_weapons
// (body @ $A44F)

word ai_make_weapons(word arg1) {
    if (((unsigned)arg1->metal > (unsigned)0)) {    // $A454
    add_word_clamped((arg1 + 6), muldiv(scale_by_charisma(arg1, 14), arg1->metal, 10), 0x270F);    // $A475
    arg1->metal = 0;    // $A47D
    return 0;    // $A47E
    }
L_A47F:
    if (!(((unsigned)get_char_stat(arg1->subordinate, 1) < (unsigned)50))) goto L_A4EC;    // $A48C
    local10 = random_ready_officer();    // $A492
    if (!(random_ready_officer())) return random_ready_officer();    // $A493
    local11 = calc_action_str(local10, (rand_mod(51) + 300));    // $A4AD
    phi_ret_a4f1 = local11;    // $A4AF
    if (phi_ret_a4f1) {    // $A4AF
    add_word_clamped((arg1 + 6), local11, 0x270F);    // $A4B9
    sub_byte_saturating((arg1 + 18), ((((unsigned)(rand_mod(0x01C2) + 50) / (unsigned)50) + rand_mod(3)) + 3));    // $A4D7
    apply_command_exp(local10, 16);    // $A4DE
    phi_ret_a4f1 = apply_command_body(local10, 16);    // $A4E9
    goto L_A4F1;    // $A4E9
L_A4EC:
    phi_ret_a4f1 = ai_solicit_passer(arg1);    // $A4ED
    }
L_A4F1:
    return phi_ret_a4f1;    // $A4F1
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank08.asm sub $A4F2
// $A4F2 ai_get_food
// (body @ $A4F7)

word ai_get_food(word arg1) {
    if (!(((unsigned)arg1->gold <= (unsigned)((cur_officer_count + 5) * 100)))) goto L_A550;    // $A504
    if ((!((get_scenario() != 3)))) return (get_scenario() == 3);    // $A50C
    local11 = random_ready_officer();    // $A513
    if (!(random_ready_officer())) return random_ready_officer();    // $A514
    local10 = calc_persuade_power(local11, arg1, (rand_mod(0x0118) + 51));    // $A52F
    add_word_clamped((arg1 + 8), local10, 0x270F);    // $A537
    phi_ret_a58e = local10;    // $A53C
    if (phi_ret_a58e) {    // $A53C
    apply_command_exp(local11, 18);    // $A542
    phi_ret_a58e = apply_command_body(local11, 18);    // $A54D
    goto L_A58E;    // $A54D
L_A550:
    local7 = scale_by_charisma(arg1, 5);    // $A55D
    local8 = arg1->gold;    // $A561
    sub_word_saturating(&local8, (cur_officer_count * 6));    // $A56C
    local9 = min16((0x270F - arg1->food), muldiv(local8, 10, local7));    // $A586
    phi_ret_a58e = apply_farm_food(arg1, local9, local7);    // $A58A
    }
L_A58E:
    return phi_ret_a58e;    // $A58E
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank08.asm sub $A58F
// $A58F ai_manage_supply
// (body @ $A594)

word ai_manage_supply(word arg1) {
    if (((unsigned)arg1->gold < (unsigned)(cur_officer_count * 10))) {    // $A59F
    }
L_A5A7:
    ai_make_weapons(arg1);    // $A5A3
    phi_ret_a5ba = ((unsigned)arg1->food < (unsigned)((unsigned)cur_men_total / (unsigned)10));    // $A5B2
    if (phi_ret_a5ba) {    // $A5B2
    phi_ret_a5ba = ai_get_food(arg1);    // $A5B6
    }
L_A5BA:
    return phi_ret_a5ba;    // $A5BA
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank08.asm sub $A5BB
// $A5BB ai_domestic_action
// (body @ $A5C0)

word ai_domestic_action(word arg1) {
    if (!(((unsigned)arg1->food >= (unsigned)(((unsigned)cur_men_total / (unsigned)10) << 1)))) goto L_A607;    // $A5CC
    if (!(roll_percent(50))) goto L_A607;    // $A5D5
    phi_ret_a66c = ((unsigned)*(byte*)((arg1 + 18)) >= (unsigned)40);    // $A5E6
    if ((!(arg1->subordinate) || !(phi_ret_a66c))) {    // $A5E6
    local10 = ((unsigned)arg1->food >> 3);    // $A5EE
    apply_incite_effect(arg1, local10);    // $A5F8
    phi_ret_a66c = sub_word_saturating((arg1 + 8), local10);    // $A604
    goto L_A66C;    // $A604
L_A607:
    local11 = random_ready_officer();    // $A60A
    if (!(random_ready_officer())) return random_ready_officer();    // $A60B
    local9 = (arg1 + 15);    // $A611
    *(byte*)(fp - 7) = 100;    // $A614
    *(word*)(fp - 11) = 0;    // $A618
    if (((unsigned)*(byte*)((local9 + 2)) < (unsigned)50)) {    // $A620
    *(word*)(fp - 11) = 2;    // $A624
    } else {
    *(word*)(fp - 9) = 0;    // $A62A
    do {    // $A62C
        if (!(((unsigned)*(byte*)(fp - 7) > (unsigned)*(byte*)(local9)))) goto L_A640;    // $A634
        *(word*)(fp - 11) = *(word*)(fp - 9);    // $A639
        *(byte*)(fp - 7) = *(byte*)(local9);    // $A63D
L_A640:
        local9 = (local9 + 1);    // $A642
        *(word*)(fp - 9) = (*(word*)(fp - 9) + 1);    // $A646
    } while (((unsigned)*(word*)(fp - 9) < (unsigned)3));    // $A64C
    }
L_A64F:
    call_in_bank(2, 226, ai_turn_entry, local11, (arg1 + 15), *(word*)(fp - 11));    // $A65C
    apply_command_exp(local11, 2);    // $A662
    phi_ret_a66c = apply_command_body(local11, 2);    // $A668
L_A66C:
    return phi_ret_a66c;    // $A66C
    }
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank08.asm sub $A66D
// $A66D ai_hire_men
// (body @ $A672)

word ai_hire_men(word arg1) {
    if (!(sub_matches_player(arg1))) goto L_A689;    // $A677
    if (!(!(roll_percent((difficulty * 15))))) return 0;    // $A684
    if ((!(((unsigned)arg1->food >= (unsigned)((unsigned)cur_men_total / (unsigned)10))))) return 0;    // $A694
    local11 = 0;    // $A69A
    local10 = 0x7A64;    // $A69E
    *(byte*)(fp - 5) = 100;    // $A6A1
    phi_val_a6ca = 0;    // $A6A5
    while (((unsigned)local7 < (unsigned)cur_officer_count)) {    // $A6CA
        *(byte*)&local9 = *(byte*)((*(word*)(local10) + 16));    // $A6AD
        if (((unsigned)*(byte*)(fp - 5) > (unsigned)*(byte*)&local9)) {    // $A6B9
        local11 = *(word*)(local10);    // $A6BE
        *(byte*)(fp - 5) = *(byte*)&local9;    // $A6C2
        }
L_A6C5:
        local10 = (local10 + 2);    // $A6C7
        phi_val_a6ca = (local7 + 1);    // $A6C9
        local7 = phi_val_a6ca;    // $A6CA
    }
    if ((!((!(local11) || (*(byte*)(fp - 5) != 100))))) return 0;    // $A6DF
    local8 = (scale_by_charisma(arg1, 70) / 10);    // $A6F4
    *(byte*)&local9 = min16(((unsigned)arg1->gold / (unsigned)local8), (100 - *(byte*)(fp - 5)));    // $A708
    if (!(*(byte*)&local9)) return 0;    // $A70E
    add_byte_clamped((local11 + 16), *(byte*)&local9, 100);    // $A71D
    // ext_op clear_a_high16
    // ext_op push_a32_to_vm_stack
    // ext_op clear_a_high16
    // ext_op pop_b32_from_vm_stack
    // ext_op umul32
    // ext_op smod32
    // ext_op test_nonzero32
    sub_word_saturating((arg1 + 6), ((local8 ? 1 : 0) + muldiv(local8, *(byte*)&local9, 10)));    // $A752
    *(byte*)((arg1 + 19)) = blend_pct_clamped100(*(byte*)((arg1 + 19)), cur_men_total, 15, *(byte*)&local9);    // $A76B
    *(byte*)((arg1 + 20)) = blend_pct_clamped100(*(byte*)((arg1 + 20)), cur_men_total, 15, *(byte*)&local9);    // $A781
    add_word_clamped(cur_men_total, *(byte*)&local9, 0x0DAC);    // $A78C
    return 1;    // $A791
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank08.asm sub $A792
// $A792 ai_flood_control
// (body @ $A797)

word ai_flood_control(word arg1) {
    if (!(!(sub_matches_player(arg1)))) return 0;    // $A79C
    if (!(!(roll_percent(50)))) return 0;    // $A7A7
    local11 = (scale_by_charisma(arg1, 34) / 10);    // $A7BC
    if ((!((((unsigned)arg1->gold >= (unsigned)(local11 * 20)) || ((unsigned)*(byte*)((arg1 + 19)) >= (unsigned)100))))) return 0;    // $A7D1
    if ((get_prefecture_terrain(arg1) & 2)) goto L_A7FB;    // $A7E4
    if (!(!(roll_percent((100 - (difficulty * 10)))))) return 0;    // $A7F6
    add_byte_clamped((arg1 + 19), muldiv(50, 20, cur_men_total), 100);    // $A80D
    sub_word_saturating((arg1 + 6), (muldiv(local11, 20, 10) - ((local11 * 20) ? 1 : 0)));    // $A82C
    return 1;    // $A831
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank08.asm sub $A832
// $A832 ai_build
// (body @ $A837)

word ai_build(word arg1) {
    if (!(!(sub_matches_player(arg1)))) return 0;    // $A83C
    if ((get_prefecture_terrain(arg1) & 1)) goto L_A866;    // $A84F
    if (!(!(roll_percent((100 - (difficulty * 10)))))) return 0;    // $A861
    local10 = (scale_by_charisma(arg1, 0x0AF0) / 10);    // $A877
    if ((!(((unsigned)arg1->gold >= (unsigned)local10)))) return 0;    // $A87D
    local11 = 0x7A64;    // $A885
    phi_val_a8af = 0;    // $A887
    while (((unsigned)local9 < (unsigned)cur_officer_count)) {    // $A8AF
        if ((*(byte*)((*(word*)(local11) + 17)) & 64)) goto L_A8AA;    // $A892
        *(byte*)((*(word*)(local11) + 17)) = (*(byte*)((*(word*)(local11) + 17)) | 64);    // $A89F
        sub_word_saturating((arg1 + 6), local10);    // $A8A4
        return 1;    // $A8A9
L_A8AA:
        local11 = (local11 + 2);    // $A8AC
        phi_val_a8af = (local9 + 1);    // $A8AE
        local9 = phi_val_a8af;    // $A8AF
    }
    return 0;    // $A8BB
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank08.asm sub $A8BC
// $A8BC ai_reward_officers
// (body @ $A8C1)

word ai_reward_officers(word arg1) {
    if (!(sub_matches_player(arg1))) goto L_A8D8;    // $A8C6
    if (!(roll_percent((difficulty * 15)))) goto L_A8D8;    // $A8D3
    return 0;    // $A8D7
L_A8D8:
    if (!(roll_percent(20))) goto L_A943;    // $A8DE
    local10 = 0x7A64;    // $A8E4
    local8 = (scale_by_charisma(arg1, 10) * cur_officer_count);    // $A8F8
    if (!(((unsigned)arg1->gold < (unsigned)(local8 + 100)))) goto L_A907;    // $A902
    return 0;    // $A906
L_A907:
    phi_val_a935 = 0;    // $A908
    goto L_A935;    // $A908
L_A90B:
    add_byte_clamped((*(word*)(local10) + 13), calc_random_dmg(arg1), 100);    // $A91E
    add_byte_clamped((*(word*)(local10) + 5), 10, *(byte*)((*(word*)(local10) + 6)));    // $A92C
    local10 = (local10 + 2);    // $A932
    phi_val_a935 = (local11 + 1);    // $A934
L_A935:
    local11 = phi_val_a935;    // $A935
    if (((unsigned)local11 < (unsigned)cur_officer_count)) goto L_A90B;    // $A93D
    goto L_A972;    // $A940
L_A943:
    local9 = highest_loyalty_officer();    // $A946
    if (!(((unsigned)*(byte*)((local9 + 13)) > (unsigned)70))) goto L_A952;    // $A94D
    return 0;    // $A951
L_A952:
    local8 = min16(((unsigned)arg1->gold / (unsigned)10), 100);    // $A95E
    if (local8) goto L_A965;    // $A960
    return 0;    // $A964
L_A965:
L_A972:
    apply_recruit_gain(local9, local8);    // $A96E
    sub_word_saturating((arg1 + 6), local8);    // $A976
    return 1;    // $A97B
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank08.asm sub $A97C
// $A97C ai_recruit_wanderer
// (body @ $A981)

word ai_recruit_wanderer(word arg1) {
    if (((*(byte*)((arg1->subordinate + 17)) & 63) == 3)) goto L_A99F;    // $A98D
    if (!(!((*(byte*)((arg1->subordinate + 17)) & 63)))) return 0;    // $A99A
    if ((!(((unsigned)cur_officer_count < (unsigned)(call_in_bank(2, 240, ai_turn_entry, arg1) * 5))))) return 0;    // $A9B3
    *(word*)(fp - 76) = (fp - 72);    // $A9BB
    *(word*)(fp - 80) = build_officer_list(arg1, (fp - 72), officer_next2);    // $A9C9
    if ((!(((unsigned)*(word*)(fp - 80) > (unsigned)0)))) return 0;    // $A9CF
    *(word*)(fp - 74) = 0;    // $A9D5
    *(word*)(fp - 84) = ((*(byte*)((arg1->subordinate + 17)) & 63) == 0);    // $A9E3
    *(byte*)(fp - 77) = 100;    // $A9E7
    *(word*)(fp - 82) = 0;    // $A9EB
    while (((unsigned)*(word*)(fp - 82) < (unsigned)*(word*)(fp - 80))) {    // $AA4D
        *(byte*)(fp - 78) = get_char_field23(*(word*)(*(word*)(fp - 76)));    // $A9F8
        memcpy_banked(1, 251, ((((unsigned)(*(word*)(*(word*)(fp - 76)) - 0x6005) / (unsigned)18) * 24) + 0x8017), (fp - 85), 1);    // $AA16
        if ((!(*(word*)(fp - 84)) || (*(byte*)(fp - 85) & 128))) {    // $AA26
        if (((unsigned)*(byte*)(fp - 78) < (unsigned)*(byte*)(fp - 77))) {    // $AA32
        *(word*)(fp - 74) = *(word*)(*(word*)(fp - 76));    // $AA38
        *(byte*)(fp - 77) = *(byte*)(fp - 78);    // $AA3D
        }
        }
L_AA40:
        *(word*)(fp - 82) = (*(word*)(fp - 82) + 1);    // $AA43
        *(word*)(fp - 76) = (*(word*)(fp - 76) + 2);    // $AA49
    }
    if (!(*(word*)(fp - 74))) return 0;    // $AA57
    if (!(apply_incite_prefecture(arg1->subordinate, *(word*)(fp - 74)))) return 1;    // $AA6E
    *(byte*)((*(word*)(fp - 74) + 3)) = subordinate_field3(arg1);    // $AA7C
    if ((((*(byte*)((*(word*)(fp - 74) + 17)) & 63) == 55) || ((*(byte*)((*(word*)(fp - 74) + 17)) & 63) == 33))) {    // $AA96
    } else {
    }
L_AAB7:
    *(byte*)((*(word*)(fp - 74) + 13)) = ((rand_mod(6) + 15) - difficulty);    // $AAB7
    list_relink_u2_i0(arg1, arg1, *(word*)(fp - 74));    // $AABC
    set_officer_type(*(word*)(fp - 74), (*(word*)(fp - 84) ? 2 : 5));    // $AACD
    return 1;    // $AAD2
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank08.asm sub $AAD3
// $AAD3 clear_bribe_flag
// (body @ $AAD8)

word clear_bribe_flag(void) {
    map_focus = 0;    // $AAD9
    return 0;    // $AADC
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank08.asm sub $AADD
// $AADD ai_offer_bribe
// (body @ $AAE2)

word ai_offer_bribe(word arg1, word arg2) {
    local9 = sub_C169(((unsigned)(((*(byte*)((arg2->subordinate + 3)) * 18) + 0x6005) - 0x6005) / (unsigned)18));    // $AAFB
    local11 = muldiv(arg2->gold, (rand_mod(5) + 1), 100);    // $AB0D
    local11 = (((rand_mod(5) + 5) * 10) + (local11 * 10));    // $AB1C
L_AB1D:
    draw_sprite_meta(5, 4, 5, 1, 1);    // $AB29
    msgbox_de4c();    // $AB2D
    draw_officer_join_card(arg1, local11);    // $AB32
    sub_DD7F(&local1, load_char_record(arg2->subordinate));    // $AB44
    msgbox_de5c();    // $AB48
    draw_titled_de68(msg_brother_ofprefecture_has_beenordered_to, load_char_record(((*(byte*)((arg2->subordinate + 3)) * 18) + 0x6005)), &local1, (((unsigned)(arg2 - 0x733A) / (unsigned)24) + 1));    // $AB6F
    map_focus = arg2;    // $AB74
    local10 = grid_select(2, 3, 26, 7, 0, 1);    // $AB89
    if ((local10 != 1)) goto L_ABAC;    // $AB8E
    redraw_sprite();    // $AB98
    msgbox_de5c();    // $AB9C
    press_a_prompt(9, 23);    // $ABA2
    msgbox_de5c();    // $ABA6
    goto L_AB1D;    // $ABA9
L_ABAC:
    if ((local10 == 1)) {    // $ABAF
    clear_bribe_flag();    // $ABB2
    msgbox_de54();    // $ABB5
    if (((unsigned)arg2->gold >= (unsigned)local11)) {    // $ABBD
    sub_word_saturating((arg2 + 6), local11);    // $ABC4
    add_word_clamped((arg1 + 6), local11, 0x270F);    // $ABCF
    sub_byte_saturating((local9 + 0x726F), 5);    // $ABDA
    draw_label_de6c(msg_we_had_no_choice_but);    // $ABE1
    redraw_sprite();    // $ABEC
    msgbox_de4c();    // $ABF0
    return 0;    // $ABF4
    }
L_ABF5:
    show_msg_a7de(0);    // $ABFD
    add_byte_clamped((local9 + 0x726F), 5, 100);    // $AC0A
    redraw_sprite();    // $AC15
    msgbox_de4c();    // $AC19
    return 1;    // $AC1D
    }
L_AC1E:
    clear_bribe_flag();    // $AC1E
    msgbox_de54();    // $AC21
    draw_label_de6c(msg_we_refused_to_pay_the);    // $AC27
    add_byte_clamped((local9 + 0x726F), 5, 100);    // $AC34
    redraw_sprite();    // $AC3F
    msgbox_de4c();    // $AC43
    return 1;    // $AC47
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank08.asm sub $AC48
// $AC48 ai_boost_defense
// (body @ $AC4D)

word ai_boost_defense(word arg1) {
    local11 = random_ready_officer();    // $AC50
    if (!(random_ready_officer())) return random_ready_officer();    // $AC51
    add_byte_clamped((arg1 + 20), calc_defense_factor(arg1, local11), 100);    // $AC69
    return apply_command_exp(local11, 27);    // $AC74
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank08.asm sub $AC75
// $AC75 is_deployable_officer
// (body @ $AC7A)

word is_deployable_officer(word arg1) {
    if (!((((*(byte*)((arg1 + 17)) & 63) == 4) || ((*(byte*)((arg1 + 17)) & 63) == 1)))) goto L_ACA7;    // $AC8F
    if (!(((unsigned)*(byte*)((arg1 + 16)) < (unsigned)80))) goto L_ACA7;    // $AC99
    if (!(!(roll_percent(50)))) return 0;    // $ACA2
    if ((((*(byte*)((arg1 + 17)) & 63) == 3) || (!((*(byte*)((arg1 + 17)) & 63)) || !(((unsigned)*(byte*)((arg1 + 5)) >= (unsigned)(*(byte*)((arg1 + 6)) + -30)))))) {    // $ACC8
    phi_ret_acd0 = 0;    // $ACCC
    } else {
    phi_ret_acd0 = 1;    // $ACCF
    }
L_ACD0:
    return phi_ret_acd0;    // $ACD0
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank08.asm sub $ACD1
// $ACD1 ai_launch_attack
// (body @ $ACD6)

word ai_launch_attack(word arg1, word arg2) {
    if ((!(((unsigned)cur_officer_count >= (unsigned)3)))) return ((unsigned)cur_officer_count < (unsigned)3);    // $ACDB
    if ((*(byte*)(((*(byte*)((arg1->subordinate + 3)) * 18) + 0x6016)) & 63)) goto L_AD05;    // $ACF0
    if (!(sub_matches_player(arg2))) goto L_AD05;    // $ACF8
    if (!(ai_offer_bribe(arg1, arg2))) return ai_offer_bribe(arg1, arg2);    // $AD01
    if (!((*(byte*)(((*(byte*)((arg1->subordinate + 3)) * 18) + 0x6016)) & 63))) goto L_AD6D;    // $AD16
    if (!((*(byte*)(((*(byte*)((arg2->subordinate + 3)) * 18) + 0x6016)) & 63))) goto L_AD6D;    // $AD2A
    if (!(!(*(byte*)((((sub_C169(((unsigned)(((*(byte*)((arg1->subordinate + 3)) * 18) + 0x6005) - 0x6005) / (unsigned)18)) * 11) + sub_C169(((unsigned)(((*(byte*)((arg2->subordinate + 3)) * 18) + 0x6005) - 0x6005) / (unsigned)18))) + 0x72C1))))) return *(byte*)((((sub_C169(((unsigned)(((*(byte*)((arg1->subordinate + 3)) * 18) + 0x6005) - 0x6005) / (unsigned)18)) * 11) + sub_C169(((unsigned)(((*(byte*)((arg2->subordinate + 3)) * 18) + 0x6005) - 0x6005) / (unsigned)18))) + 0x72C1));    // $AD69
    local11 = 0x7A64;    // $AD70
    *(word*)(fp - 76) = (fp - 74);    // $AD74
    *(word*)(fp - 88) = 0;    // $AD77
    *(word*)(fp - 80) = 0;    // $AD7A
    *(word*)(fp - 84) = 0;    // $AD7D
    *(word*)(fp - 90) = (cur_officer_count - (rand_mod(3) + 1));    // $AD8B
    if ((!(((unsigned)*(word*)(fp - 90) > (unsigned)0)))) return ((unsigned)*(word*)(fp - 90) <= (unsigned)0);    // $AD91
    while (((unsigned)*(word*)(fp - 86) < (unsigned)*(word*)(fp - 90))) {    // $ADF7
        if (((unsigned)*(word*)(fp - 88) >= (unsigned)10)) break;    // $AD9D
        if (is_deployable_officer(*(word*)(local11))) {    // $ADA7
        if (((get_prefecture_terrain(arg2) & 4) ? (*(byte*)((*(word*)(local11) + 17)) & 64) : 1)) {    // $ADC7
        *(word*)(*(word*)(fp - 76)) = *(word*)(local11);    // $ADCE
        *(word*)(fp - 76) = (*(word*)(fp - 76) + 2);    // $ADD2
        *(word*)(fp - 88) = (*(word*)(fp - 88) + 1);    // $ADD7
        *(word*)(fp - 80) = (*(word*)(fp - 80) + *(byte*)((*(word*)(local11) + 16)));    // $ADE2
        *(word*)(fp - 84) = (*(word*)(fp - 84) + officer_ship_count(*(word*)(local11)));    // $ADEF
        }
        }
L_ADF1:
        local11 = (local11 + 2);    // $ADF3
        *(word*)(fp - 86) = (*(word*)(fp - 86) + 1);    // $ADF7
    }
L_AE01:
    if ((!(((unsigned)*(word*)(fp - 88) > (unsigned)0)))) return ((unsigned)*(word*)(fp - 88) <= (unsigned)0);    // $AE05
    *(word*)(fp - 78) = muldiv(sum_troops_round30((fp - 74), *(word*)(fp - 88)), 120, 100);    // $AE23
    if ((!(((unsigned)arg1->food >= (unsigned)*(word*)(fp - 78))))) return ((unsigned)arg1->food < (unsigned)*(word*)(fp - 78));    // $AE2B
    *(word*)(fp - 82) = muldiv(*(word*)(fp - 80), ((count_hostile_neighbors(arg1) != 1) ? 70 : 90), 100);    // $AE49
    if ((!((((unsigned)muldiv(*(word*)(fp - 82), 100, (effective_food_supply(arg2) + 1)) >= (unsigned)100) || ((unsigned)arg1->gold < (unsigned)*(word*)(fp - 84)))))) return ((unsigned)arg1->gold < (unsigned)*(word*)(fp - 84));    // $AE66
    init_battle(arg1, arg2, (fp - 74), *(word*)(fp - 88), *(word*)(fp - 78));    // $AE74
    pending_event = 1;    // $AE79
    return 1;    // $AE7C
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank08.asm sub $AE7D
// $AE7D prefecture_leader_region
// (body @ $AE82)

word prefecture_leader_region(word arg1) {
    return sub_C169(((unsigned)(((*(byte*)((arg1->subordinate + 3)) * 18) + 0x6005) - 0x6005) / (unsigned)18));    // $AE9B
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank08.asm sub $AE9C
// $AE9C ai_challenge_duel
// (body @ $AEA1)

word ai_challenge_duel(word arg1, word arg2) {
    if (leader_is_bandit(arg1)) goto L_AEB1;    // $AEA6
    if (leader_is_bandit(arg2)) {    // $AEAE
L_AEB1:
    return leader_is_bandit(arg2);    // $AEB1
    }
L_AEB2:
    if (!(!(*(byte*)((((unsigned)(arg1 - 0x733A) / (unsigned)24) + 0x7A10))))) return *(byte*)((((unsigned)(arg1 - 0x733A) / (unsigned)24) + 0x7A10));    // $AEBF
    *(byte*)(fp - 5) = prefecture_leader_region(arg1);    // $AEC8
    *(byte*)&local9 = prefecture_leader_region(arg2);    // $AED0
    if (!(!((!(sub_is_type3(arg1)) || *(byte*)((((*(byte*)(fp - 5) * 11) + *(byte*)&local9) + 0x72C1)))))) return *(byte*)((((*(byte*)(fp - 5) * 11) + *(byte*)&local9) + 0x72C1));    // $AEEB
    local11 = random_ready_officer();    // $AEF2
    if (!(random_ready_officer())) return random_ready_officer();    // $AEF3
    local10 = (200 - *(byte*)((local11 + 9)));    // $AF00
    if ((!(((unsigned)arg1->gold >= (unsigned)local10)))) return ((unsigned)arg1->gold < (unsigned)local10);    // $AF06
    sub_word_saturating((arg1 + 6), local10);    // $AF0E
    add_word_clamped((arg2 + 6), local10, 0x270F);    // $AF19
    if (resolve_unit_attack(*(byte*)(fp - 5), *(byte*)&local9, local11, local10)) {    // $AF32
    *(byte*)((((*(byte*)(fp - 5) * 11) + *(byte*)&local9) + 0x72C1)) = 3;    // $AF46
    } else {
    }
L_AF6C:
    *(byte*)((((unsigned)(arg1 - 0x733A) / (unsigned)24) + 0x7A10)) = (difficulty + 3);    // $AF6C
    return apply_command_exp(local11, 10);    // $AF73
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank08.asm sub $AF74
// $AF74 ai_find_consolidate
// (body @ $AF79)

word ai_find_consolidate(word arg1) {
    get_prefecture_adjacency(arg1, &local1);    // $AF85
    local11 = &local1;    // $AF8C
    local10 = 0;    // $AF8E
    local7 = 35;    // $AF91
    local5 = ((*(byte*)(((*(byte*)((arg1->subordinate + 3)) * 18) + 0x6016)) & 63) == 0);    // $AFA5
    if (!(count_empty_neighbors(arg1))) return local10;    // $AFAB
    if ((!(((unsigned)cur_officer_count > (unsigned)(local5 ? 7 : 3))))) return local10;    // $AFBF
    local8 = 7;    // $AFC5
    do {    // $AFC6
        if ((*(byte*)(local11) == 255)) break;    // $AFCC
        local9 = ((*(byte*)(local11) * 24) + 0x733A);    // $AFD8
        local6 = prefecture_defense_value(local9);    // $AFDE
        if (!(*(word*)((local9 + 22)))) goto L_AFEF;    // $AFE3
        if (officers_same_sub3(arg1, local9)) {    // $AFEC
L_AFEF:
        if (((unsigned)(local6 + 1) <= (unsigned)(call_in_bank(2, 240, ai_turn_entry, ((*(byte*)(local11) * 24) + 0x733A)) * 5))) {    // $B00B
        if (((unsigned)local7 > (unsigned)local6)) {    // $B011
        if (((unsigned)local6 >= (unsigned)(local5 ? 1 : 0))) {    // $B021
        local10 = local9;    // $B025
        local7 = local6;    // $B027
        }
        }
        }
        }
L_B028:
        local11 = (local11 + 1);    // $B02A
        local8 = (local8 - 1);    // $B02D
    } while (local8);    // $B02F
L_B032:
    return local10;    // $B033
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank08.asm sub $B034
// $B034 ai_transfer_officer
// (body @ $B039)

word ai_transfer_officer(word arg1, word arg2) {
    if ((*(byte*)(((*(byte*)((arg1->subordinate + 3)) * 18) + 0x6016)) & 63)) goto L_B05F;    // $B04A
    if (!(arg2->subordinate)) goto L_B05D;    // $B051
    if (officers_same_sub3(arg1, arg2)) goto L_B05F;    // $B05A
L_B05D:
    return 0;    // $B05E
L_B05F:
    local11 = random_ready_officer();    // $B062
    if (random_ready_officer()) goto L_B068;    // $B063
    return 0;    // $B067
L_B068:
    if (!((!(local11) || !((*(byte*)((local11 + 17)) & 63))))) goto L_B078;    // $B073
    return 0;    // $B077
L_B078:
    if (!(((*(byte*)((local11 + 17)) & 63) == 4))) goto L_B088;    // $B081
    goto L_B095;    // $B085
L_B088:
    if (!(((*(byte*)((local11 + 17)) & 63) == 1))) goto L_B09A;    // $B091
L_B095:
L_B09A:
    set_officer_type(local11, 2);    // $B096
    local10 = list_sum_field16(arg2);    // $B09F
    local9 = *(byte*)((local11 + 16));    // $B0A4
    *(byte*)((local11 + 4)) = ((unsigned)(arg2 - 0x733A) / (unsigned)24);    // $B0B0
    list_relink_u0_i0(arg1, arg2, local11);    // $B0B4
    *(byte*)((arg2 + 19)) = blend_pct_clamped100(*(byte*)((arg2 + 19)), local10, *(byte*)((arg1 + 19)), local9);    // $B0CC
    *(byte*)((arg2 + 20)) = blend_pct_clamped100(*(byte*)((arg2 + 20)), local10, *(byte*)((arg1 + 20)), local9);    // $B0E1
    cur_officer_count = (cur_officer_count - 1);    // $B0E8
    apply_command_exp(local11, 7);    // $B0ED
    reorg_officer_subs(arg1);    // $B0F9
    reorg_officer_subs(arg2);    // $B105
    return 1;    // $B10A
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank08.asm sub $B10B
// $B10B ai_send_supplies
// (body @ $B110)

word ai_send_supplies(word arg1, word arg2) {
    if (!(arg2->subordinate)) goto L_B11F;    // $B114
    if (count_hostile_neighbors(arg1)) {    // $B11C
L_B11F:
    return count_hostile_neighbors(arg1);    // $B11F
    }
L_B120:
    if ((!((!(arg1->subordinate) || !(((unsigned)*(byte*)((arg1 + 18)) < (unsigned)40)))))) return ((unsigned)*(byte*)((arg1 + 18)) >= (unsigned)40);    // $B12E
    local11 = random_ready_officer();    // $B135
    if (!(random_ready_officer())) return random_ready_officer();    // $B136
    local10 = min16((0x270F - arg2->gold), ((unsigned)arg1->gold / (unsigned)5));    // $B14E
    local9 = min16((0x270F - arg2->food), ((unsigned)arg1->food / (unsigned)10));    // $B163
    sub_word_saturating((arg1 + 6), local10);    // $B168
    sub_word_saturating((arg1 + 8), local9);    // $B170
    local8 = ((rand_mod(6) + *(byte*)((local11 + 9))) + 95);    // $B181
    add_word_clamped((arg2 + 6), muldiv(local10, local8, 200), 0x270F);    // $B192
    add_word_clamped((arg2 + 8), muldiv(local9, local8, 200), 0x270F);    // $B1A6
    return apply_command_exp(local11, 8);    // $B1B0
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank08.asm sub $B1B1
// $B1B1 ai_consolidate
// (body @ $B1B6)

word ai_consolidate(word arg1) {
    local11 = ai_find_consolidate(arg1);    // $B1BB
    if (!(local11)) return 0;    // $B1BD
    local9 = ai_transfer_officer(arg1, local11);    // $B1C8
    if (local9) goto L_B1DA;    // $B1CA
    if (*(word*)((local11 + 22))) {    // $B1D1
    }
L_B1DA:
    ai_send_supplies(arg1, local11);    // $B1D6
    return local9;    // $B1DB
}
