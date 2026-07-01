// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank14.asm sub $8003
// $8003 world_turn_entry
// (body @ $8008)

word world_turn_entry(void) {
    syscall_invoke_struct(3, 2, 239);    // $800D
    return advance_month();    // $8014
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank14.asm sub $8015
// $8015 monthly_econ_phase
// (body @ $801A)

word monthly_econ_phase(void) {
    officer_aging_phase();    // $801A
    if (((pending_event == 3))) return (pending_event == 3);    // $8022
    local11 = 0x733A;    // $8029
    local9 = 49;    // $802C
    do {    // $802D
        prefecture_tax_income(local11);    // $802E
        decay_prefecture_stats(local11);    // $8033
        local11 = (local11 + 24);    // $803A
        local9 = (local9 - 1);    // $803D
    } while (local9);    // $803F
    local10 = 0x6005;    // $8045
    local9 = 255;    // $8049
    do {    // $804A
        *(byte*)((local10 + 2)) = (*(byte*)((local10 + 2)) + 1);    // $804F
        update_officer_loyalty(local10);    // $8051
        local10 = (local10 + 18);    // $8058
        local9 = (local9 - 1);    // $805B
    } while (local9);    // $805D
    fill_lair_officers();    // $8060
    return spawn_new_lord();    // $8066
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank14.asm sub $8067
// $8067 monthly_social_phase
// (body @ $806C)

word monthly_social_phase(void) {
    run_calamity_events();    // $806C
    officer_movement_phase();    // $806F
    local11 = 0x733A;    // $8075
    local9 = 49;    // $8078
L_8079:
    run_prefecture_events(local11);    // $807A
    check_prefecture_unrest(local11);    // $807F
    bandit_activity(local11);    // $8084
    if (sub_matches_player(local11)) goto L_8095;    // $808D
L_8095:
    ai_income_bonus(local11);    // $8091
    local11 = (local11 + 24);    // $8098
    local9 = (local9 - 1);    // $809B
    if (local9) goto L_8079;    // $809D
    local10 = 0x6005;    // $80A3
    local9 = 255;    // $80A7
L_80A8:
    if (!(((*(byte*)((local10 + 17)) & 63) == 33))) goto L_80E9;    // $80B2
    if (!((*(byte*)((local10 + 17)) & 128))) goto L_80E9;    // $80BD
    if ((*(byte*)(((*(byte*)((local10 + 3)) * 18) + 0x6016)) & 63)) goto L_80E9;    // $80CE
    if (!(roll_percent((muldiv(difficulty, 2, 3) + 2)))) goto L_80E9;    // $80E1
L_80E9:
    relocate_prisoner(local10);    // $80E5
    local10 = (local10 + 18);    // $80EC
    local9 = (local9 - 1);    // $80EF
    if (local9) goto L_80A8;    // $80F1
    phi_ret_8102 = (scenario == 3);    // $80F9
    if (!(phi_ret_8102)) goto L_8102;    // $80F9
    clear_edict_flags();    // $80FC
    phi_ret_8102 = imperial_edict_event();    // $80FF
L_8102:
    return phi_ret_8102;    // $8102
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank14.asm sub $8103
// $8103 yearly_phase
// (body @ $8108)

word yearly_phase(void) {
    compute_national_power();    // $8108
    local11 = 0x733A;    // $810E
    local9 = 49;    // $8111
    do {    // $8112
        drift_prefecture_rate(local11);    // $8113
        prefecture_supply_upkeep(local11);    // $8118
        local11 = (local11 + 24);    // $811F
        local9 = (local9 - 1);    // $8122
    } while (local9);    // $8124
    local10 = 0x6005;    // $812A
    local9 = 255;    // $812E
    do {    // $812F
        if ((*(byte*)((local10 + 17)) & 128)) {    // $8137
        if (((*(byte*)((local10 + 17)) & 160) == 160)) goto L_81B0;    // $8146
        if ((!(is_recruitable(local10)) || !((*(byte*)(((*(byte*)((local10 + 3)) * 18) + 0x6016)) & 63)))) {    // $815F
        if (officer_defect(local10)) {    // $8167
        draw_sprite_meta(2, 11, 8, 1, 1);    // $8176
        load_palette(0xB03A);    // $817D
        syscall_invoke_struct(7, 11, 8, 10, 9, 0, 0);    // $8188
        syscall_invoke_struct(8, 12, 9, 8, 7, 0xA5B0, 0xA5E8, 243);    // $819A
        render_text_2x(0xB05A);    // $81A1
        }
        }
        }
L_81B0:
        redraw_sprite();    // $81AC
        add_byte_clamped((local10 + 5), 5, *(byte*)((local10 + 6)));    // $81B8
        if (((*(byte*)((local10 + 17)) & 63) == 33)) {    // $81C6
        if (*(word*)(((*(byte*)((local10 + 4)) * 24) + 0x7350))) goto L_81DC;    // $81D4
        }
L_81DC:
        reclassify_officer(local10);    // $81D8
        local10 = (local10 + 18);    // $81DF
        local9 = (local9 - 1);    // $81E2
    } while (local9);    // $81E4
    return sworn_brotherhood_event();    // $81EA
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank14.asm sub $81EB
// $81EB adjust_defense_ratings
// (body @ $81F0)

word adjust_defense_ratings(void) {
    local10 = 0x726F;    // $81F3
    add_byte_clamped((sub_C169(((unsigned)(highest_popularity_lord() - 0x6005) / (unsigned)18)) + local10), 2, 100);    // $8209
    local11 = 0;    // $820E
L_820F:
    if (!(*(byte*)(local10))) goto L_8237;    // $8211
    if (!(rand_mod(2))) goto L_822C;    // $8219
    add_byte_clamped(local10, rand_mod(4), 100);    // $8225
    goto L_8237;    // $8229
L_822C:
L_8237:
    sub_byte_saturating(local10, rand_mod(4));    // $8233
    local10 = (local10 + 1);    // $8239
    local11 = (local11 + 1);    // $823C
    if (((unsigned)local11 < (unsigned)11)) goto L_820F;    // $8240
    return ((unsigned)local11 < (unsigned)11);    // $8243
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank14.asm sub $8244
// $8244 decay_relations
// (body @ $8249)

word decay_relations(void) {
    local10 = 0;    // $824A
L_824B:
    local11 = ((local10 * 11) + 0x72C1);    // $8252
    local9 = 11;    // $8254
L_8255:
    if (*(byte*)(local11)) {    // $8257
    *(byte*)(local11) = (*(byte*)(local11) - 1);    // $825E
    }
L_825F:
    local11 = (local11 + 1);    // $8261
    local9 = (local9 - 1);    // $8264
    if (local9) goto L_8255;    // $8266
    local10 = (local10 + 1);    // $826B
    if (((unsigned)local10 < (unsigned)11)) goto L_824B;    // $826F
    return ((unsigned)local10 < (unsigned)11);    // $8272
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank14.asm sub $8273
// $8273 advance_month
// (body @ $8278)

word advance_month(void) {
    rebuild_census();    // $8278
    if ((scenario == 12)) {    // $8280
    turn_counter = (turn_counter + 1);    // $8287
    phi_val_8292 = 1;    // $828B
    } else {
    phi_val_8292 = (scenario + 1);    // $8291
    }
L_8292:
    scenario = phi_val_8292;    // $8292
    draw_status_bar(0);    // $829D
    maybe_play_music();    // $82A1
    if ((scenario == 1)) {    // $82A9
    decay_relations();    // $82AC
    adjust_defense_ratings();    // $82AF
    }
L_82B5:
    monthly_econ_phase();    // $82B2
    if (((pending_event == 3))) return (pending_event == 3);    // $82BA
    if (((unsigned)scenario % (unsigned)3)) goto L_82C9;    // $82C3
L_82C9:
    monthly_social_phase();    // $82C6
    yearly_phase();    // $82C9
    sub_DD5C(0x7200, 49, 255);    // $82D4
    local11 = 0;    // $82D9
L_82DA:
    phi_val_82e0 = rand_mod(49);    // $82DC
L_82E0:
    local10 = phi_val_82e0;    // $82E0
L_82E1:
    if ((*(byte*)((local10 + 0x7200)) != 255)) goto L_8301;    // $82EB
    *(byte*)((local10 + 0x7200)) = local11;    // $82F5
    local11 = (local11 + 1);    // $82F8
    if (((unsigned)local11 < (unsigned)49)) goto L_82DA;    // $82FD
    return ((unsigned)local11 < (unsigned)49);    // $8300
L_8301:
    local10 = (local10 + 1);    // $8303
    if (!(((unsigned)local10 >= (unsigned)49))) goto L_82E1;    // $8307
    phi_val_82e0 = 0;    // $830B
    goto L_82E0;    // $830B
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank14.asm sub $830E
// $830E find_bandit_lair
// (body @ $8313)

word find_bandit_lair(void) {
    local11 = 0x733A;    // $8316
    local10 = 49;    // $8319
    do {    // $831A
        if (!(*(word*)((local11 + 22)))) goto L_8330;    // $831E
        if (!(*(byte*)((*(word*)((local11 + 22)) + 17)) & 63)) return local11;    // $832B
        local11 = (local11 + 24);    // $8333
        local10 = (local10 - 1);    // $8336
    } while (local10);    // $8338
    return 0;    // $833C
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank14.asm sub $833D
// $833D count_active_lords
// (body @ $8342)

word count_active_lords(void) {
    local10 = 0;    // $8343
    local11 = 0;    // $8345
    do {    // $8346
        if ((*(byte*)((local11 + 0x7238)) != 255)) {    // $8350
        local10 = (local10 + 1);    // $8355
        }
L_8356:
        local11 = (local11 + 1);    // $8358
    } while (((unsigned)local11 < (unsigned)11));    // $835C
    return local10;    // $8360
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank14.asm sub $8361
// $8361 prefecture_wanderer_room
// (body @ $8366)

word prefecture_wanderer_room(word arg1) {
    return ((unsigned)prefecture_wanderer_count(arg1) < (unsigned)35);    // $836E
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank14.asm sub $836F
// $836F prefecture_officer_room
// (body @ $8374)

word prefecture_officer_room(word arg1) {
    return ((unsigned)(get_prefecture_castles(arg1) * 5) > (unsigned)prefecture_officer_count(arg1));    // $838A
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank14.asm sub $838B
// $838B place_spawned_officer
// (body @ $8390)

word place_spawned_officer(word arg1, word arg2) {
    if (arg1->subordinate) {    // $8394
    if ((*(byte*)(((*(byte*)((arg1->subordinate + 3)) * 18) + 0x6016)) & 63)) goto L_83CA;    // $83A8
    if (prefecture_officer_room(arg1)) {    // $83B0
    list_prepend_i0(arg1, arg2);    // $83B5
    *(byte*)((((unsigned)(arg1 - 0x733A) / (unsigned)24) + 0x7AC6)) = (*(byte*)((((unsigned)(arg1 - 0x733A) / (unsigned)24) + 0x7AC6)) + 1);    // $83C8
    return *(byte*)((((unsigned)(arg1 - 0x733A) / (unsigned)24) + 0x7AC6));    // $83C9
    }
    }
L_83CA:
    local10 = find_bandit_lair();    // $83CD
    if (prefecture_officer_room(local10)) {    // $83D3
    list_prepend_i0(local10, arg2);    // $83D8
    *(byte*)((((unsigned)(local10 - 0x733A) / (unsigned)24) + 0x7AC6)) = (*(byte*)((((unsigned)(local10 - 0x733A) / (unsigned)24) + 0x7AC6)) + 1);    // $83EB
    return *(byte*)((((unsigned)(local10 - 0x733A) / (unsigned)24) + 0x7AC6));    // $83EC
    }
L_83ED:
    *(word*)(fp - 104) = 0;    // $83EE
    local11 = 0;    // $83F1
    local10 = 0x733A;    // $83F5
    while (((unsigned)local11 < (unsigned)49)) {    // $8448
        if (*(word*)((local10 + 22))) {    // $83FD
        if ((*(byte*)(((*(byte*)((*(word*)((local10 + 22)) + 3)) * 18) + 0x6016)) & 63)) goto L_843E;    // $8411
        if (*(word*)((local10 + 22))) {    // $8418
        if (((unsigned)*(byte*)((local10 + 18)) >= (unsigned)40)) {    // $8422
        if (prefecture_officer_room(local10)) {    // $842A
        *(word*)(((*(word*)(fp - 104) << 1) + (fp - 102))) = local10;    // $8438
        *(word*)(fp - 104) = (*(word*)(fp - 104) + 1);    // $843C
        }
        }
        }
        }
L_843E:
        local11 = (local11 + 1);    // $8440
        local10 = (local10 + 24);    // $8445
    }
    if (*(word*)(fp - 104)) {    // $8451
    *(word*)(fp - 104) = rand_mod(*(word*)(fp - 104));    // $845A
    list_prepend_i0(*(word*)(((*(word*)(fp - 104) << 1) + (fp - 102))), arg2);    // $8468
    *(byte*)((*(word*)(fp - 104) + 0x7AC6)) = (*(byte*)((*(word*)(fp - 104) + 0x7AC6)) + 1);    // $8475
    return *(byte*)((*(word*)(fp - 104) + 0x7AC6));    // $8476
    }
L_8477:
    *(word*)(fp - 104) = 0;    // $8478
    local11 = 0;    // $847B
    local10 = 0x733A;    // $847F
    while (((unsigned)local11 < (unsigned)49)) {    // $84C1
        if (*(word*)((local10 + 22))) {    // $8487
        if ((*(byte*)(((*(byte*)((*(word*)((local10 + 22)) + 3)) * 18) + 0x6016)) & 63)) goto L_84B7;    // $849B
        if (prefecture_officer_room(local10)) {    // $84A3
        *(word*)(((*(word*)(fp - 104) << 1) + (fp - 102))) = local10;    // $84B1
        *(word*)(fp - 104) = (*(word*)(fp - 104) + 1);    // $84B5
        }
        }
L_84B7:
        local11 = (local11 + 1);    // $84B9
        local10 = (local10 + 24);    // $84BE
    }
    if (*(word*)(fp - 104)) {    // $84CA
    *(word*)(fp - 104) = rand_mod(*(word*)(fp - 104));    // $84D3
    list_prepend_i0(*(word*)(((*(word*)(fp - 104) << 1) + (fp - 102))), arg2);    // $84E1
    *(byte*)((*(word*)(fp - 104) + 0x7AC6)) = (*(byte*)((*(word*)(fp - 104) + 0x7AC6)) + 1);    // $84EE
    return *(byte*)((*(word*)(fp - 104) + 0x7AC6));    // $84EF
    }
L_84F0:
    return exile_officer_wander(arg1, arg2);    // $84F6
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank14.asm sub $84F7
// $84F7 link_wanderer_to
// (body @ $84FC)

word link_wanderer_to(word arg1, word arg2, word arg3, word arg4) {
    if (arg4) {    // $84FD
    list_relink_u0_i2(arg1, arg2, arg3);    // $8503
    } else {
    }
L_8510:
    list_prepend_i2(arg2, arg3);    // $850C
    *(byte*)((*(byte*)((arg3 + 4)) + 0x7AF7)) = (*(byte*)((*(byte*)((arg3 + 4)) + 0x7AF7)) + 1);    // $851A
    return *(byte*)((*(byte*)((arg3 + 4)) + 0x7AF7));    // $851B
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank14.asm sub $851C
// $851C exile_officer_wander
// (body @ $8521)

word exile_officer_wander(word arg1, word arg2) {
    local7 = 0;    // $8522
    local10 = 0;    // $8524
    local6 = (*(byte*)((arg2 + 17)) & 128);    // $852D
    if (local6) {    // $852F
    if (((*(byte*)((arg2 + 17)) & 63) & 32)) goto L_855C;    // $853C
    *(byte*)((*(byte*)((arg2 + 4)) + 0x7AC6)) = (*(byte*)((*(byte*)((arg2 + 4)) + 0x7AC6)) - 1);    // $8549
    }
L_855C:
    sub_word_saturating(((*(byte*)((arg2 + 4)) << 1) + 0x7B28), *(byte*)((arg2 + 16)));    // $8558
    if ((*(byte*)(((*(byte*)((arg2 + 3)) * 18) + 0x6016)) & 63)) goto L_8572;    // $856A
    goto L_8574;    // $856F
L_8572:
L_8574:
    set_officer_type(arg2, 55);    // $8575
    get_prefecture_adjacency(arg1, &local2);    // $8585
    phi_val_85af = &local2;    // $858C
    while ((*(byte*)(local11) != 255)) {    // $85AF
        local8 = ((*(byte*)(local11) * 24) + 0x733A);    // $8598
        local9 = (35 - prefecture_wanderer_count(local8));    // $85A3
        if (((unsigned)(35 - prefecture_wanderer_count(local8)) > (unsigned)local10)) {    // $85A6
        local7 = local8;    // $85AA
        local10 = local9;    // $85AC
        }
L_85AD:
        phi_val_85af = (local11 + 1);    // $85AE
        local11 = phi_val_85af;    // $85AF
    }
    phi_val_85ba = local7;    // $85B9
    while (!(phi_val_85ba)) {    // $85BA
        local7 = ((rand_mod(49) * 24) + 0x733A);    // $85D3
        phi_val_85ba = ((unsigned)(35 - prefecture_wanderer_count(local7)) > (unsigned)0);    // $85E0
    }
    return link_wanderer_to(arg1, local7, arg2, local6);    // $85C5
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank14.asm sub $85E4
// $85E4 highest_popularity_lord
// (body @ $85E9)

word highest_popularity_lord(void) {
    local8 = 0;    // $85EA
    local9 = 0;    // $85EC
    local11 = 0;    // $85EE
    do {    // $85EF
        if ((*(byte*)((local11 + 0x7238)) == 255)) goto L_861A;    // $85F9
        local10 = ((*(byte*)((local11 + 0x7238)) * 18) + 0x6005);    // $8609
        if (((unsigned)local9 <= (unsigned)*(word*)((local10 + 14)))) {    // $8611
        local9 = *(word*)((local10 + 14));    // $8617
        local8 = local10;    // $8619
        }
L_861A:
        local11 = (local11 + 1);    // $861C
    } while (((unsigned)local11 < (unsigned)11));    // $8620
    return local8;    // $8624
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank14.asm sub $8625
// $8625 random_lord
// (body @ $862A)

word random_lord(void) {
    do {    // $862A
        local11 = rand_mod(11);    // $862F
    } while ((*(byte*)((local11 + 0x7238)) == 255));    // $863A
    return ((*(byte*)((local11 + 0x7238)) * 18) + 0x6005);    // $864A
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank14.asm sub $864B
// $864B has_gold_surplus
// (body @ $8650)

word has_gold_surplus(word arg1) {
    local11 = arg1->gold;    // $8653
    sub_word_saturating(&local11, (rand_mod(6) + 30));    // $8660
    local10 = prefecture_officer_count(arg1);    // $8669
    local9 = ((rand_mod(6) + 13) - scenario);    // $8676
    local8 = muldiv(local10, 2, local9);    // $867E
    return ((unsigned)local11 > (unsigned)local8);    // $8682
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank14.asm sub $8683
// $8683 has_food_surplus
// (body @ $8688)

word has_food_surplus(word arg1) {
    local11 = arg1->food;    // $868B
    sub_word_saturating(&local11, (rand_mod(6) + 30));    // $8698
    local10 = (prefecture_population(arg1) + 5);    // $86A2
    local9 = ((rand_mod(6) + 13) - scenario);    // $86AF
    local8 = (((unsigned)local10 / (unsigned)5) * local9);    // $86B5
    return ((unsigned)local11 > (unsigned)local8);    // $86B9
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank14.asm sub $86BA
// $86BA prefecture_population
// (body @ $86BF)

word prefecture_population(word arg1) {
    return *(word*)(((((unsigned)(arg1 - 0x733A) / (unsigned)24) << 1) + 0x7B28));    // $86CD
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank14.asm sub $86CE
// $86CE prefecture_officer_count
// (body @ $86D3)

word prefecture_officer_count(word arg1) {
    return *(byte*)((((unsigned)(arg1 - 0x733A) / (unsigned)24) + 0x7AC6));    // $86E0
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank14.asm sub $86E1
// $86E1 prefecture_wanderer_count
// (body @ $86E6)

word prefecture_wanderer_count(word arg1) {
    return *(byte*)((((unsigned)(arg1 - 0x733A) / (unsigned)24) + 0x7AF7));    // $86F3
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank14.asm sub $86F4
// $86F4 migrate_officer
// (body @ $86F9)

word migrate_officer(word arg1, word arg2, word arg3) {
    local11 = ((unsigned)(arg1 - 0x6005) / (unsigned)18);    // $8701
    *(byte*)((local11 + 0x7B8A)) = arg3;    // $8709
    sub_word_saturating(((arg2 << 1) + 0x7B28), *(byte*)((arg1 + 16)));    // $8716
    add_word_clamped(((arg3 << 1) + 0x7B28), *(byte*)((arg1 + 16)), 0x0DAC);    // $8729
    *(byte*)((arg2 + 0x7AC6)) = (*(byte*)((arg2 + 0x7AC6)) - 1);    // $8735
    *(byte*)((arg3 + 0x7AC6)) = (*(byte*)((arg3 + 0x7AC6)) + 1);    // $873E
    return list_relink_u0_i0(((arg2 * 24) + 0x733A), ((arg3 * 24) + 0x733A), arg1);    // $8756
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank14.asm sub $8757
// $8757 migrate_wanderer
// (body @ $875C)

word migrate_wanderer(word arg1, word arg2, word arg3) {
    if ((!(((*(byte*)((arg1 + 17)) & 63) != 33)))) return ((*(byte*)((arg1 + 17)) & 63) == 33);    // $8766
    local11 = ((unsigned)(arg1 - 0x6005) / (unsigned)18);    // $8772
    *(byte*)((local11 + 0x7B8A)) = arg3;    // $877A
    *(byte*)((arg2 + 0x7AF7)) = (*(byte*)((arg2 + 0x7AF7)) - 1);    // $8783
    *(byte*)((arg3 + 0x7AF7)) = (*(byte*)((arg3 + 0x7AF7)) + 1);    // $878C
    return list_relink_u2_i2(((arg2 * 24) + 0x733A), ((arg3 * 24) + 0x733A), arg1);    // $87A4
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank14.asm sub $87A5
// $87A5 rebuild_census
// (body @ $87AA)

word rebuild_census(void) {
    sub_DD5C(0x7AC6, 49, 0);    // $87B0
    sub_DD5C(0x7AF7, 49, 0);    // $87BA
    sub_DD5C(0x7B28, 98, 0);    // $87C4
    sub_DD5C(0x7B8A, 255, 255);    // $87D1
    local10 = 0x6005;    // $87D8
    local11 = 0;    // $87DA
L_87DB:
    if (!((*(byte*)((local10 + 17)) & 128))) goto L_8858;    // $87E3
    *(byte*)((local11 + 0x7B8A)) = *(byte*)((local10 + 4));    // $87EF
    local9 = *(byte*)((local10 + 4));    // $87F0
    if (!(((*(byte*)((local10 + 17)) & 160) == 160))) goto L_880C;    // $87FD
    *(byte*)((local9 + 0x7AF7)) = (*(byte*)((local9 + 0x7AF7)) + 1);    // $8808
    goto L_8858;    // $8809
L_880C:
    if (!((*(byte*)((local10 + 17)) & 128))) goto L_8858;    // $8814
    if (((*(byte*)((local10 + 17)) & 160) == 160)) goto L_8858;    // $8823
    if (!((!(is_recruitable(local10)) || !((*(byte*)(((*(byte*)((local10 + 3)) * 18) + 0x6016)) & 63))))) goto L_8858;    // $883C
    *(byte*)((local9 + 0x7AC6)) = (*(byte*)((local9 + 0x7AC6)) + 1);    // $8847
    *(word*)(((local9 << 1) + 0x7B28)) = (*(word*)(((local9 << 1) + 0x7B28)) + *(byte*)((local10 + 16)));    // $8857
L_8858:
    local10 = (local10 + 18);    // $885B
    local11 = (local11 + 1);    // $885E
    if (((unsigned)local11 < (unsigned)255)) goto L_87DB;    // $8864
    return ((unsigned)local11 < (unsigned)255);    // $8867
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank14.asm sub $8868
// $8868 collect_taxes
// (body @ $886D)

word collect_taxes(word arg1) {
    local11 = (arg1 + 15);    // $886F
    if (!(arg1->subordinate)) return arg1->subordinate;    // $8874
    local10 = muldiv((200 - get_char_stat(arg1->subordinate, 1)), 100, 200);    // $8892
    local9 = muldiv(*(byte*)((local11 + 3)), 100, 75);    // $889F
    if (sub_matches_player(arg1)) {    // $88A5
    local5 = (38 - (difficulty * 3));    // $88B2
    phi_val_88cb = (70 - (difficulty * 5));    // $88BD
    } else {
    local5 = (difficulty + 34);    // $88C5
    phi_val_88cb = (difficulty + 64);    // $88C9
    }
L_88CB:
    local4 = phi_val_88cb;    // $88CB
    local8 = ((*(byte*)((local11 + 2)) + 1) * local5);    // $88D2
    local7 = ((*(byte*)((local11 + 1)) + 1) * local4);    // $88D9
    local6 = muldiv(local8, local9, 100);    // $88E2
    add_word_clamped((arg1 + 6), muldiv(local6, local10, 100), 0x270F);    // $88F2
    local6 = muldiv(local7, local9, 100);    // $88FE
    return add_word_clamped((arg1 + 8), muldiv(local6, local10, 100), 0x270F);    // $8912
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank14.asm sub $8913
// $8913 prefecture_tax_income
// (body @ $8918)

word prefecture_tax_income(word arg1) {
    phi_ret_892e = arg1->subordinate;    // $891C
    if (phi_ret_892e) {    // $891C
    phi_ret_892e = ((unsigned)*(byte*)((arg1 + 18)) >= (unsigned)40);    // $8926
    if (phi_ret_892e) {    // $8926
    phi_ret_892e = collect_taxes(arg1);    // $892A
    }
    }
L_892E:
    return phi_ret_892e;    // $892E
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank14.asm sub $892F
// $892F decay_prefecture_stats
// (body @ $8934)

word decay_prefecture_stats(word arg1) {
    local11 = (arg1 + 15);    // $8936
    local10 = (arg1->subordinate && ((unsigned)*(byte*)((arg1 + 18)) >= (unsigned)40));    // $894D
    subtract_pct_byte(local11, 5);    // $8950
    local11 = (local11 + 1);    // $8956
    sub_byte_saturating(local11, muldiv((*(byte*)(local11) + 20), 3, 100));    // $8965
    local11 = (local11 + 1);    // $896B
    sub_byte_saturating(local11, muldiv((*(byte*)(local11) + 20), 3, 100));    // $897A
    local11 = (local11 + 1);    // $8980
    phi_ret_89c8 = arg1->subordinate;    // $8985
    if (phi_ret_89c8) {    // $8985
    subtract_pct_byte(local11, 4);    // $898A
    subtract_pct_byte((arg1 + 19), 5);    // $8993
    subtract_pct_byte((arg1 + 20), 5);    // $899C
    phi_ret_89c8 = local10;    // $89A1
    if (phi_ret_89c8) {    // $89A1
    phi_ret_89c8 = ((unsigned)*(byte*)((arg1 + 18)) >= (unsigned)40);    // $89B2
    if ((!(arg1->subordinate) || !(phi_ret_89c8))) {    // $89B2
    phi_ret_89c8 = sub_word_saturating(((*(byte*)((arg1->subordinate + 3)) * 18) + 0x6013), 12);    // $89C4
    }
    }
    }
L_89C8:
    return phi_ret_89c8;    // $89C8
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank14.asm sub $89C9
// $89C9 officer_aging_phase
// (body @ $89CE)

word officer_aging_phase(void) {
    check_time_limit();    // $89CE
    if (((pending_event == 3))) return (pending_event == 3);    // $89D6
    check_imperial_edict();    // $89DA
    popularity_rank_event();    // $89DD
    local9 = 0;    // $89E1
    phi_val_8a0c = 0;    // $89E3
    while (((unsigned)local10 < (unsigned)count_active_lords())) {    // $8A0C
        if ((*(byte*)((local10 + 0x7238)) != 255)) {    // $89F0
        local8 = *(word*)(((*(byte*)((local10 + 0x7238)) * 18) + 0x6013));    // $8A01
        if (((unsigned)local9 < (unsigned)local8)) {    // $8A05
        local9 = local8;    // $8A09
        }
        }
L_8A0A:
        phi_val_8a0c = (local10 + 1);    // $8A0B
        local10 = phi_val_8a0c;    // $8A0C
    }
    local9 = ((unsigned)local9 / (unsigned)20);    // $8A1C
    local11 = 0x6005;    // $8A20
    local10 = 255;    // $8A24
    do {    // $8A25
        prisoner_release_check(local11);    // $8A26
        process_prisoner(local11, local9);    // $8A2C
        local11 = (local11 + 18);    // $8A33
        local10 = (local10 - 1);    // $8A36
    } while (local10);    // $8A38
    return local10;    // $8A3B
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank14.asm sub $8A3C
// $8A3C update_officer_loyalty
// (body @ $8A41)

word update_officer_loyalty(word arg1) {
    *(byte*)&local7 = (*(byte*)((arg1 + 17)) & 191);    // $8A49
    phi_ret_8b13 = (*(byte*)&local7 == 133);    // $8A71
    if (((*(byte*)&local7 == 129) || ((*(byte*)&local7 == 130) || ((*(byte*)&local7 == 132) || phi_ret_8b13)))) {    // $8A71
    local8 = ((*(byte*)((arg1 + 4)) * 24) + 0x733A);    // $8A7E
    if ((sub_is_type3(local8) || (((*(byte*)((arg1 + 17)) & 63) == 1) || ((*(byte*)((arg1 + 17)) & 63) == 4)))) {    // $8A9C
    local9 = ((*(byte*)((arg1 + 3)) * 18) + 0x6005);    // $8AA9
    local11 = get_char_stat(local9, best_stat_index(arg1));    // $8AB5
    phi_val_8adb = muldiv(local11, sub_E3BF((*(word*)((local9 + 14)) + 150)), 12);    // $8AC8
    } else {
    local9 = *(word*)((local8 + 22));    // $8ACF
    phi_val_8adb = get_char_stat(local9, best_stat_index(arg1));    // $8AD7
    }
L_8ADB:
    local11 = phi_val_8adb;    // $8ADB
    local10 = max_char_stat3(arg1);    // $8AE1
    local10 = min16(muldiv((((unsigned)local10 > (unsigned)local11) ? (local10 - local11) : 0), 2, 3), 15);    // $8AFC
    sub_byte_saturating((arg1 + 13), rand_mod(4));    // $8B06
    phi_ret_8b13 = sub_byte_saturating((arg1 + 13), local10);    // $8B0F
L_8B13:
    return phi_ret_8b13;    // $8B13
    }
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank14.asm sub $8B14
// $8B14 fill_lair_officers
// (body @ $8B19)

word fill_lair_officers(void) {
    local8 = find_bandit_lair();    // $8B1C
    local5 = prefecture_officer_count(local8);    // $8B22
    local4 = (get_prefecture_castles(local8) * 5);    // $8B31
    local11 = 0x6005;    // $8B35
    local10 = 255;    // $8B39
L_8B3A:
    if ((local4 != local5)) goto L_8B50;    // $8B3D
    *(byte*)((((unsigned)(local8 - 0x733A) / (unsigned)24) + 0x7AC6)) = local4;    // $8B4E
    return local4;    // $8B4F
L_8B50:
    memcpy_banked(1, 251, ((((unsigned)(local11 - 0x6005) / (unsigned)18) * 24) + 0x8017), (fp - 17), 1);    // $8B69
    if (!((*(byte*)((local11 + 17)) & 128))) goto L_8C90;    // $8B75
    if (!((*(byte*)(fp - 17) & 128))) goto L_8C90;    // $8B7F
    if (is_recruitable(local11)) goto L_8C90;    // $8B87
    if (!(((*(byte*)((local11 + 17)) & 63) == 5))) goto L_8C90;    // $8B93
    if (!(((unsigned)*(byte*)((local11 + 13)) <= (unsigned)muldiv((100 - get_char_stat(local11, 0)), (rand_mod(6) + 40), 100)))) goto L_8C90;    // $8BB6
    if (!(roll_percent(95))) goto L_8C90;    // $8BBF
    local9 = ((*(byte*)((local11 + 4)) * 24) + 0x733A);    // $8BCC
    msgbox_de5c();    // $8BCD
    if (!(sub_matches_player2(local11))) goto L_8C00;    // $8BD5
    sub_DD7F((fp - 33), load_char_record(((*(byte*)((local11 + 3)) * 18) + 0x6005)));    // $8BEC
    phi_8c13_0 = msg_brother_has_goneover_to_evil;    // $8BFD
    phi_8c13_1 = (fp - 33);    // $8BFD
    phi_8c13_2 = load_char_record(local11);    // $8BFD
    goto L_8C13;    // $8BFD
L_8C00:
    phi_8c13_0 = msg_s_ofprefecture_has_goneover_to;    // $8C10
    phi_8c13_1 = load_char_record(local11);    // $8C10
    phi_8c13_2 = (((unsigned)(local9 - 0x733A) / (unsigned)24) + 1);    // $8C10
L_8C13:
    draw_titled_de64(phi_8c13_0, phi_8c13_1, phi_8c13_2);    // $8C13
    local7 = prefecture_population(local9);    // $8C1C
    local6 = prefecture_population(local8);    // $8C22
    *(byte*)((local11 + 3)) = ((unsigned)(*(word*)((local8 + 22)) - 0x6005) / (unsigned)18);    // $8C31
    set_officer_type(local11, 2);    // $8C34
    migrate_officer(local11, *(byte*)((local11 + 4)), ((unsigned)(local8 - 0x733A) / (unsigned)24));    // $8C46
    *(byte*)((local11 + 13)) = max16((80 - ((difficulty << 1) + *(byte*)((local11 + 13)))), 0);    // $8C62
    *(byte*)((local8 + 19)) = blend_pct_clamped100(*(byte*)((local9 + 19)), local7, *(byte*)((local8 + 19)), local6);    // $8C77
    *(byte*)((local8 + 20)) = blend_pct_clamped100(*(byte*)((local9 + 20)), local7, *(byte*)((local8 + 20)), local6);    // $8C8C
    local5 = (local5 + 1);    // $8C8F
L_8C90:
    local11 = (local11 + 18);    // $8C93
    local10 = (local10 - 1);    // $8C96
    if (local10) goto L_8B3A;    // $8C98
    *(byte*)((((unsigned)(local8 - 0x733A) / (unsigned)24) + 0x7AC6)) = local5;    // $8CA9
    return local5;    // $8CAA
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank14.asm sub $8CAB
// $8CAB is_wandering_ready
// (body @ $8CB0)

word is_wandering_ready(word arg1) {
    return ((*(byte*)((arg1 + 17)) & 128) && (((*(byte*)((arg1 + 17)) & 160) == 160) && (!(*(word*)(((*(byte*)((arg1 + 4)) * 24) + 0x7350))) && ((unsigned)prefecture_wanderer_count(((*(byte*)((arg1 + 4)) * 24) + 0x733A)) > (unsigned)3))));    // $8CF1
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank14.asm sub $8CF2
// $8CF2 find_free_lord_slot
// (body @ $8CF7)

word find_free_lord_slot(void) {
    local11 = 0;    // $8CF8
    do {    // $8CF9
        if ((!((*(byte*)((local11 + 0x7238)) != 255)))) return local11;    // $8D03
        local11 = (local11 + 1);    // $8D0A
    } while (((unsigned)local11 < (unsigned)11));    // $8D0E
    return 255;    // $8D14
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank14.asm sub $8D15
// $8D15 find_lord_candidate
// (body @ $8D1A)

word find_lord_candidate(void) {
    local10 = 0x6005;    // $8D1D
    local11 = 255;    // $8D21
    do {    // $8D22
        if (!(!(is_wandering_ready(local10)))) return local10;    // $8D27
        local10 = (local10 + 18);    // $8D2F
        local11 = (local11 - 1);    // $8D32
    } while (local11);    // $8D34
    return 0;    // $8D38
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank14.asm sub $8D39
// $8D39 spawn_new_lord
// (body @ $8D3E)

word spawn_new_lord(void) {
    if (((unsigned)count_active_lords() >= (unsigned)(rand_mod(3) + 2))) return ((unsigned)count_active_lords() < (unsigned)(rand_mod(3) + 2));    // $8D4A
    local10 = find_lord_candidate();    // $8D51
    if (!(find_lord_candidate())) return find_lord_candidate();    // $8D52
    local8 = ((*(byte*)((local10 + 4)) * 24) + 0x733A);    // $8D60
    if (!(!(*(word*)((local8 + 22))))) return *(word*)((local8 + 22));    // $8D65
    local6 = find_free_lord_slot();    // $8D6C
    if ((!((find_free_lord_slot() != 255)))) return (find_free_lord_slot() == 255);    // $8D71
    set_officer_type(local10, 3);    // $8D77
    *(byte*)((local10 + 3)) = ((unsigned)(local10 - 0x6005) / (unsigned)18);    // $8D86
    *(byte*)((local6 + 0x7238)) = ((unsigned)(local10 - 0x6005) / (unsigned)18);    // $8D95
    *(byte*)((local6 + 0x726F)) = 50;    // $8D9E
    *(byte*)((*(byte*)((local10 + 4)) + 0x7AF7)) = (*(byte*)((*(byte*)((local10 + 4)) + 0x7AF7)) - 1);    // $8DA9
    list_relink_u2_i0(local8, local8, local10);    // $8DAD
    *(word*)(((local6 << 1) + 0x7243)) = 0;    // $8DB9
    *(word*)(((local6 << 1) + 0x7259)) = 0;    // $8DC2
    *(byte*)((*(byte*)((local10 + 4)) + 0x7290)) = 0;    // $8DCC
    local11 = 0;    // $8DCE
    do {    // $8DCF
        *(byte*)((((local6 * 11) + local11) + 0x72C1)) = 0;    // $8DDA
        *(byte*)((((local11 * 11) + local6) + 0x72C1)) = 0;    // $8DE6
        local11 = (local11 + 1);    // $8DE9
    } while (((unsigned)local11 < (unsigned)11));    // $8DED
    local5 = 0;    // $8DF1
    local9 = 0x7947;    // $8DF5
    local7 = build_officer_list(local8, local9, officer_next2);    // $8DFF
    *(byte*)(fp - 15) = get_prefecture_castles(local8);    // $8E0C
    if (((unsigned)(*(byte*)(fp - 15) * 5) < (unsigned)local7)) {    // $8E16
    local7 = (*(byte*)(fp - 15) * 5);    // $8E1E
    }
L_8E1F:
    phi_val_8e9e = 0;    // $8E20
    while (((unsigned)local11 < (unsigned)local7)) {    // $8E9E
        set_officer_type(*(word*)(local9), 5);    // $8E27
        *(byte*)((*(word*)(local9) + 3)) = ((unsigned)(local10 - 0x6005) / (unsigned)18);    // $8E37
        *(byte*)((*(word*)(local9) + 13)) = ((rand_mod(6) + (difficulty << 1)) + 30);    // $8E4A
        local5 = (local5 + *(byte*)((*(word*)(local9) + 16)));    // $8E53
        list_relink_u2_i0(local8, local8, *(word*)(local9));    // $8E59
        *(byte*)((*(byte*)((local10 + 4)) + 0x7AC6)) = (*(byte*)((*(byte*)((local10 + 4)) + 0x7AC6)) + 1);    // $8E67
        *(byte*)((*(byte*)((local10 + 4)) + 0x7AF7)) = (*(byte*)((*(byte*)((local10 + 4)) + 0x7AF7)) - 1);    // $8E72
        *(word*)(((*(byte*)((local10 + 4)) << 1) + 0x7B28)) = (*(word*)(((*(byte*)((local10 + 4)) << 1) + 0x7B28)) + *(byte*)((*(word*)(local9) + 16)));    // $8E85
        *(byte*)((((unsigned)(*(word*)(local9) - 0x6005) / (unsigned)18) + 0x7B8A)) = *(byte*)((*(word*)(local9) + 4));    // $8E98
        local9 = (local9 + 2);    // $8E9B
        phi_val_8e9e = (local11 + 1);    // $8E9D
        local11 = phi_val_8e9e;    // $8E9E
    }
    *(word*)((local8 + 6)) = muldiv(((local7 - 1) * 5), (rand_mod(21) + 280), 100);    // $8EBD
    *(word*)((local8 + 8)) = muldiv(local5, (rand_mod(21) + 280), 100);    // $8ED2
    *(byte*)((local8 + 19)) = 15;    // $8ED8
    *(byte*)((local8 + 20)) = 15;    // $8EDE
    draw_sprite_meta(2, 11, 8, 1, 1);    // $8EEB
    load_palette(0xB03A);    // $8EF2
    syscall_invoke_struct(7, 11, 8, 10, 9, 0, 0);    // $8EFD
    syscall_invoke_struct(8, 12, 9, 8, 7, 0xA620, 0xA658, 243);    // $8F0F
    msgbox_de5c();    // $8F13
    draw_titled_de64(msg_s_ofprefecture_has_come_topower, load_char_record(local10), (((unsigned)(local8 - 0x733A) / (unsigned)24) + 1), load_prefecture_name(local8));    // $8F2F
    render_text_2x(0xB0F1);    // $8F36
    redraw_sprite();    // $8F41
    return reorg_officer_subs(local8);    // $8F51
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank14.asm sub $8F52
// $8F52 run_calamity_events
// (body @ $8F57)

word run_calamity_events(void) {
    event_shown = 0;    // $8F58
    if (((scenario == 3) || (scenario == 9))) {    // $8F68
    }
L_8F6E:
    apply_event_blessing();    // $8F6B
    if ((scenario == 12)) {    // $8F73
    }
L_8F79:
    apply_event_famine();    // $8F76
    if ((scenario == 6)) {    // $8F7E
    }
L_8F84:
    apply_event_flood();    // $8F81
    if (((scenario == 3) || ((scenario == 6) || ((scenario == 9) || (scenario == 12))))) {    // $8FA1
    }
L_8FA7:
    apply_event_plague();    // $8FA4
    phi_ret_8fbd = event_shown;    // $8FAA
    if (phi_ret_8fbd) {    // $8FAA
    delay_abortable(2);    // $8FAE
    phi_ret_8fbd = draw_status_panel();    // $8FB9
    }
L_8FBD:
    return phi_ret_8fbd;    // $8FBD
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank14.asm sub $8FBE
// $8FBE run_prefecture_events
// (body @ $8FC3)

word run_prefecture_events(word arg1) {
    decay_prefecture_edict(arg1);    // $8FC4
    return generate_omen(arg1);    // $8FCD
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank14.asm sub $8FCE
// $8FCE player_popularity_income
// (body @ $8FD3)

word player_popularity_income(void) {
    local9 = 0;    // $8FD4
    local11 = 0;    // $8FD6
    do {    // $8FD7
        if ((*(byte*)((local11 + 0x7238)) != 255)) {    // $8FE1
        local10 = ((*(byte*)((local11 + 0x7238)) * 18) + 0x6005);    // $8FF1
        if (sub_matches_player2(local10)) {    // $8FF7
        if (((unsigned)local9 < (unsigned)*(word*)((local10 + 14)))) {    // $9001
        local9 = *(word*)((local10 + 14));    // $9007
        }
        }
        }
L_9008:
        local11 = (local11 + 1);    // $900A
    } while (((unsigned)local11 < (unsigned)11));    // $900E
    return (sub_E3BF((local9 + 1)) + 9);    // $9019
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank14.asm sub $901A
// $901A ai_income_bonus
// (body @ $901F)

word ai_income_bonus(word arg1) {
    local11 = player_popularity_income();    // $9022
    phi_ret_9053 = sub_matches_player(arg1);    // $9028
    if (phi_ret_9053) goto L_9053;    // $9028
    phi_ret_9053 = arg1->subordinate;    // $902F
    if (phi_ret_9053) {    // $902F
    add_word_clamped((arg1 + 6), (difficulty * local11), 0x270F);    // $903E
    phi_ret_9053 = add_word_clamped((arg1 + 8), ((difficulty << 1) * local11), 0x270F);    // $904F
    }
L_9053:
    return phi_ret_9053;    // $9053
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank14.asm sub $9054
// $9054 roll_incite_success
// (body @ $9059)

word roll_incite_success(word arg1, word arg2) {
    local11 = sub_E3BF(((unsigned)*(word*)(((*(byte*)((arg1->subordinate + 3)) * 18) + 0x6013)) / (unsigned)10));    // $906E
    local10 = (((rand_mod(16) + 25) - local11) * (55 - *(byte*)((arg1 + 18))));    // $9085
    return ((unsigned)arg2 >= (unsigned)local10);    // $9089
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank14.asm sub $908A
// $908A player_incite_citizens
// (body @ $908F)

word player_incite_citizens(word arg1) {
    draw_sprite_meta(2, 11, 8, 1, 1);    // $909B
    load_palette(0xB03A);    // $90A2
    syscall_invoke_struct(7, 11, 8, 10, 9, 0, 0);    // $90AD
    syscall_invoke_struct(8, 12, 9, 8, 7, 0xA8C0, 0xA8F8, 243);    // $90BF
    render_text_2x(0xB141);    // $90C6
    map_focus = arg1;    // $90CB
    msgbox_de5c();    // $90CE
    draw_titled_de64(msg_brother_the_citizens_are_rioting, load_char_record(arg1->subordinate));    // $90DE
    if (confirm_dialog()) goto L_90F9;    // $90E5
    map_focus = 0;    // $90E9
    redraw_sprite();    // $90F3
    return 0;    // $90F8
L_90F9:
    map_focus = 0;    // $90FA
    msgbox_de5c();    // $90FD
    if (!(((unsigned)arg1->gold <= (unsigned)0))) goto L_9124;    // $9105
    if (!(((unsigned)arg1->food <= (unsigned)0))) goto L_9124;    // $910D
    draw_label_de6c(msg_there_is_nothing_to_give);    // $9113
    redraw_sprite();    // $911E
    return 0;    // $9123
    do {    // $9124
        msgbox_de5c();    // $9124
        draw_label_de6c(msg_gold_foodgive_which);    // $912A
        local11 = grid_select(2, 3, 22, 6, 0, 1);    // $9140
    } while ((local11 == 1));    // $9145
    local9 = ((local11 == 1) ? (arg1 + 6) : (arg1 + 8));    // $9155
    do {    // $9156
        msgbox_de5c();    // $9156
        draw_label_de6c(*(word*)((((local11 - 1) << 1) + tbl_incite_str)));    // $9162
        local10 = prompt_number(msg_give_how_much, 1, *(word*)(local9));    // $9171
    } while ((local10 == 1));    // $9176
    sub_word_saturating(local9, local10);    // $917B
    if ((local11 == 2)) {    // $9182
    local10 = muldiv(local10, ((*(byte*)((arg1 + 14)) + 50) * 5), 0x03E8);    // $9195
    }
L_9196:
    redraw_sprite();    // $919D
    return roll_incite_success(arg1, local10);    // $91A7
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank14.asm sub $91A8
// $91A8 ai_incite_citizens
// (body @ $91AD)

word ai_incite_citizens(word arg1) {
    local11 = (arg1 + 15);    // $91AF
    local10 = ((55 - *(byte*)((local11 + 3))) * 30);    // $91BB
    if (((unsigned)arg1->gold >= (unsigned)local10)) {    // $91C1
    sub_word_saturating((arg1 + 6), local10);    // $91C8
    add_byte_clamped((local11 + 3), rand_mod(6), 100);    // $91D7
    return roll_incite_success(arg1, local10);    // $91E1
    }
L_91E2:
    local10 = muldiv((55 - *(byte*)((local11 + 3))), 0x7530, ((*(byte*)((arg1 + 14)) + 50) * 5));    // $91FA
    if (((unsigned)arg1->food >= (unsigned)local10)) {    // $9200
    sub_word_saturating((arg1 + 8), local10);    // $9207
    add_byte_clamped((local11 + 3), rand_mod(6), 100);    // $9216
    return roll_incite_success(arg1, local10);    // $9220
    }
L_9221:
    return 0;    // $9222
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank14.asm sub $9223
// $9223 is_player_leader
// (body @ $9228)

word is_player_leader(word arg1) {
    local11 = arg1->subordinate;    // $922C
    return (sub_matches_player(arg1) && (((*(byte*)((local11 + 17)) & 63) == 3) || (((*(byte*)((local11 + 17)) & 63) == 6) || ((*(byte*)((local11 + 17)) & 63) == 7))));    // $925E
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank14.asm sub $925F
// $925F officer_starve_desert
// (body @ $9264)

word officer_starve_desert(word arg1) {
    phi_ret_92ec = ((unsigned)*(byte*)((arg1 + 5)) <= (unsigned)20);    // $926A
    if (phi_ret_92ec) {    // $926A
    phi_ret_92ec = roll_percent(30);    // $9273
    if (phi_ret_92ec) {    // $9273
    local11 = ((*(byte*)((arg1 + 4)) * 24) + 0x733A);    // $9280
    msgbox_de54();    // $9281
    draw_titled_de64(msg_s_ofprefecture_got_caught_ina, load_char_record(arg1), (*(byte*)((arg1 + 4)) + 1));    // $9292
    set_officer_type(arg1, 32);    // $9299
    try_unlink_0(local11, arg1);    // $929F
    *(byte*)((arg1 + 17)) = (*(byte*)((arg1 + 17)) & 127);    // $92AC
    *(byte*)((*(byte*)((arg1 + 4)) + 0x7AC6)) = (*(byte*)((*(byte*)((arg1 + 4)) + 0x7AC6)) - 1);    // $92B7
    *(word*)(((*(byte*)((arg1 + 4)) << 1) + 0x7B28)) = (*(word*)(((*(byte*)((arg1 + 4)) << 1) + 0x7B28)) - *(byte*)((arg1 + 16)));    // $92C9
    *(byte*)((((unsigned)(arg1 - 0x6005) / (unsigned)18) + 0x7B8A)) = 255;    // $92DA
    delay_abortable(2);    // $92DC
    phi_ret_92ec = reorg_officer_subs(local11);    // $92E8
    }
    }
L_92EC:
    return phi_ret_92ec;    // $92EC
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank14.asm sub $92ED
// $92ED prefecture_desertion_check
// (body @ $92F2)

word prefecture_desertion_check(word arg1) {
    local10 = 0x7947;    // $92F5
    local8 = build_officer_list(arg1, local10, deref_word);    // $92FF
    phi_val_9329 = 0;    // $9301
    while (((unsigned)local11 < (unsigned)local8)) {    // $9329
        local7 = *(word*)(local10);    // $9306
        if (((*(byte*)((local7 + 17)) & 63) == 3)) goto L_9324;    // $9310
        if ((*(byte*)((local7 + 17)) & 63)) {    // $931A
        }
L_9324:
        officer_starve_desert(*(word*)(local10));    // $9320
        local10 = (local10 + 2);    // $9326
        phi_val_9329 = (local11 + 1);    // $9328
        local11 = phi_val_9329;    // $9329
    }
    return ((unsigned)local11 < (unsigned)local8);    // $9330
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank14.asm sub $9331
// $9331 prefecture_revolt
// (body @ $9336)

word prefecture_revolt(word arg1) {
    msgbox_de5c();    // $9336
    if (is_player_leader(arg1)) {    // $933E
    draw_sprite_meta(2, 11, 8, 1, 1);    // $934D
    load_palette(0xB03A);    // $9354
    syscall_invoke_struct(7, 11, 8, 10, 9, 0, 0);    // $935F
    syscall_invoke_struct(8, 12, 9, 8, 7, 0xA930, 0xA968, 243);    // $9371
    draw_titled_de64(msg_brother_a_terrible_riot_hasoccurred, load_char_record(arg1->subordinate));    // $9382
    redraw_sprite();    // $938D
    } else {
    }
L_93A5:
    draw_titled_de64(msg_a_riot_seems_to_havebroken, (((unsigned)(arg1 - 0x733A) / (unsigned)24) + 1));    // $93A1
    local11 = arg1->subordinate;    // $93A9
    *(byte*)((arg1 + 18)) = (rand_mod(16) + 20);    // $93B6
    if ((*(byte*)(((*(byte*)((local11 + 3)) * 18) + 0x6016)) & 63)) {    // $93C5
    }
L_93D8:
    sub_word_saturating(((*(byte*)((local11 + 3)) * 18) + 0x6013), 12);    // $93D4
    return prefecture_desertion_check(arg1);    // $93DD
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank14.asm sub $93DE
// $93DE check_prefecture_unrest
// (body @ $93E3)

word check_prefecture_unrest(word arg1) {
    if ((!((!(arg1->subordinate) || (!(((unsigned)*(byte*)((arg1 + 18)) < (unsigned)40)) || !(arg1->subordinate)))))) return arg1->subordinate;    // $93F8
    local10 = (arg1 + 15);    // $93FE
    phi_ret_9460 = ((unsigned)*(byte*)((local10 + 3)) < (unsigned)55);    // $9405
    if (phi_ret_9460) {    // $9405
    phi_ret_9460 = roll_percent((60 - *(byte*)((local10 + 3))));    // $9415
    if (phi_ret_9460) {    // $9415
    local9 = arg1->subordinate;    // $941C
    if (is_player_leader(arg1)) {    // $9422
    phi_val_9432 = player_incite_citizens(arg1);    // $942A
    } else {
    phi_val_9432 = ai_incite_citizens(arg1);    // $942E
    }
L_9432:
    local11 = phi_val_9432;    // $9432
    if (local11) {    // $9434
    if (!(is_player_leader(arg1))) goto L_9449;    // $943C
    msgbox_de5c();    // $943F
L_9449:
    draw_label_de6c(msg_it_looks_like_we_wereable);    // $9445
    phi_ret_9460 = add_byte_clamped((local10 + 3), rand_mod(6), 100);    // $9458
    } else {
    phi_ret_9460 = prefecture_revolt(arg1);    // $945C
    }
L_9460:
    return phi_ret_9460;    // $9460
    }
    }
    }
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank14.asm sub $9461
// $9461 officer_movement_phase
// (body @ $9466)

word officer_movement_phase(void) {
    local11 = 0x6005;    // $9469
    local10 = 255;    // $946D
L_946E:
    if (!((*(byte*)((local11 + 17)) & 32))) goto L_9495;    // $9475
    if (!((*(byte*)((local11 + 17)) & 128))) goto L_9495;    // $9480
    officer_wander(local11);    // $9484
    if (wanderer_joins(local11)) goto L_9495;    // $948D
L_9495:
    officer_becomes_prisoner(local11);    // $9491
    local11 = (local11 + 18);    // $9498
    local10 = (local10 - 1);    // $949B
    if (local10) goto L_946E;    // $949D
    return local10;    // $94A0
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank14.asm sub $94A1
// $94A1 clear_edict_flags
// (body @ $94A6)

word clear_edict_flags(void) {
    local11 = 0x733A;    // $94A9
    local10 = 49;    // $94AC
    do {    // $94AD
        *(byte*)((local11 + 21)) = (*(byte*)((local11 + 21)) & 191);    // $94B7
        local11 = (local11 + 24);    // $94BB
        local10 = (local10 - 1);    // $94BE
    } while (local10);    // $94C0
    return local10;    // $94C3
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank14.asm sub $94C4
// $94C4 highest_defense_lord
// (body @ $94C9)

word highest_defense_lord(void) {
    local11 = 0x726F;    // $94CC
    local9 = 0;    // $94CE
    *(byte*)(fp - 7) = 255;    // $94D2
    local10 = 0;    // $94D6
    do {    // $94D7
        if (((unsigned)local9 < (unsigned)*(word*)(local11))) {    // $94DD
        *(byte*)(fp - 7) = *(byte*)((local10 + 0x7238));    // $94E6
        local9 = *(word*)(local11);    // $94EB
        }
L_94EC:
        local11 = (local11 + 2);    // $94EE
        local10 = (local10 + 1);    // $94F1
    } while (((unsigned)local10 < (unsigned)11));    // $94F5
    if ((!((*(byte*)(fp - 7) != 255)))) return 0;    // $94FF
    return ((*(byte*)(fp - 7) * 18) + 0x6005);    // $950E
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank14.asm sub $950F
// $950F imperial_edict_event
// (body @ $9514)

word imperial_edict_event(void) {
    local9 = highest_defense_lord();    // $9517
    if (!(highest_defense_lord())) return highest_defense_lord();    // $9518
    local10 = *(word*)((local9 + 14));    // $951F
    if ((!(((unsigned)local10 >= (unsigned)30)))) return ((unsigned)local10 < (unsigned)30);    // $9524
    if (((unsigned)local10 < (unsigned)100)) {    // $952C
    } else {
    }
L_9540:
    local11 = (((unsigned)local10 < (unsigned)0x0190) ? 1 : 2);    // $9540
    msgbox_de5c();    // $9541
    draw_titled_de64(msg_evil_gao_qiu, *(word*)(((local11 << 1) + tbl_pop_title)), load_char_record(local9));    // $9555
    draw_sprite_meta(0, 2, 12, 1, 1);    // $9565
    syscall_invoke_struct(8, 2, 12, 28, 8, msg_ave_waitedlong_enough_prepare_for, 0xBA24, 243);    // $9578
    draw_char_map_cell(3, 13, char_array);    // $9588
    syscall_invoke_struct(8, 8, 13, 21, 6, msg_s_lost, 0, 243);    // $9599
    set_cursor_xy(9, 14);    // $959F
    draw_format(0xB338, *(word*)(((local11 << 1) + tbl_pop_title_fmt)));    // $95AE
    return redraw_sprite();    // $95BD
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank14.asm sub $95BE
// $95BE drift_prefecture_rate
// (body @ $95C3)

word drift_prefecture_rate(word arg1) {
    local11 = arg1;    // $95C4
    local10 = (local11 + 14);    // $95C7
    sub_byte_saturating(local10, ((unsigned)*(byte*)(local10) / (unsigned)7));    // $95CE
    *(byte*)(local10) = (*(byte*)(local10) + rand_mod(14));    // $95DD
    return *(byte*)(local10);    // $95DE
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank14.asm sub $95DF
// $95DF prefecture_supply_upkeep
// (body @ $95E4)

word prefecture_supply_upkeep(word arg1) {
    phi_ret_9653 = arg1->subordinate;    // $95E8
    if (phi_ret_9653) {    // $95E8
    local11 = prefecture_officer_count(arg1);    // $95F0
    if (((unsigned)arg1->gold > (unsigned)((local11 - (sub_is_type3(arg1) ? 1 : 0)) << 1))) {    // $9609
    sub_word_saturating((arg1 + 6), ((local11 - (sub_is_type3(arg1) ? 1 : 0)) << 1));    // $9622
    } else {
    }
L_962E:
    bandit_raid_gold(arg1);    // $962A
    local10 = prefecture_population(arg1);    // $9633
    if (((unsigned)arg1->food > (unsigned)((unsigned)local10 / (unsigned)5))) {    // $963D
    phi_ret_9653 = sub_word_saturating((arg1 + 8), ((unsigned)local10 / (unsigned)5));    // $964B
    } else {
    phi_ret_9653 = distribute_food_relief(arg1);    // $964F
    }
L_9653:
    return phi_ret_9653;    // $9653
    }
    }
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank14.asm sub $9654
// $9654 reclassify_officer
// (body @ $9659)

word reclassify_officer(word arg1) {
    memcpy_banked(1, 251, ((((unsigned)(arg1 - 0x6005) / (unsigned)18) * 24) + 0x8017), (fp - 1), 1);    // $9672
    if (!(*(byte*)(fp - 1) & 128)) return set_officer_type(arg1, 45);    // $967D
    if (((unsigned)*(byte*)((arg1 + 7)) >= (unsigned)80)) {    // $968E
    } else {
    if (!(((unsigned)*(byte*)((arg1 + 9)) >= (unsigned)80))) goto L_96A4;    // $969C
    goto L_96A6;    // $96A1
L_96A4:
    }
L_96A6:
    return set_officer_type(arg1, 55);    // $96AB
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank14.asm sub $96AC
// $96AC officer_defect
// (body @ $96B1)

word officer_defect(word arg1) {
    local7 = 0;    // $96B2
    if (((*(byte*)((arg1 + 17)) & 63) == 3)) goto L_97F9;    // $96BC
    if (!((*(byte*)((arg1 + 17)) & 63))) goto L_97F9;    // $96C6
    local9 = ((*(byte*)((arg1 + 4)) * 24) + 0x733A);    // $96D3
    local8 = ((*(byte*)((arg1 + 3)) * 18) + 0x6005);    // $96DE
    if ((*(byte*)(((*(byte*)((arg1 + 3)) * 18) + 0x6016)) & 63)) goto L_96F9;    // $96ED
    goto L_971C;    // $96F6
L_96F9:
    local11 = *(word*)((local8 + 14));    // $96FC
    local11 = muldiv(local11, 3, 200);    // $9706
    local10 = (rand_mod(6) + 20);    // $970E
L_971C:
    local11 = (((unsigned)local10 < (unsigned)local11) ? 0 : (local10 - local11));    // $971C
    if (!(((unsigned)*(byte*)((arg1 + 13)) <= (unsigned)local11))) goto L_97F9;    // $9724
    if (!(roll_percent(30))) goto L_97F9;    // $972D
    if (!((!(*(word*)((local9 + 22))) || !(((unsigned)*(byte*)((local9 + 18)) >= (unsigned)40))))) goto L_9745;    // $973E
    phi_val_9746 = 0;    // $9742
    goto L_9746;    // $9742
L_9745:
    phi_val_9746 = 1;    // $9745
L_9746:
    local6 = phi_val_9746;    // $9746
    msgbox_de5c();    // $9747
    if (!(sub_matches_player(local9))) goto L_9780;    // $974F
    sub_DD7F((fp - 28), load_char_record(((*(byte*)((arg1 + 3)) * 18) + 0x6005)));    // $9766
    draw_titled_de64(msg_brother_has_had_achange_of, (fp - 28), load_char_record(arg1));    // $9777
    local7 = 1;    // $977C
    goto L_97AE;    // $977D
L_9780:
    sub_DD7F((fp - 28), load_char_record(((*(byte*)((arg1 + 3)) * 18) + 0x6005)));    // $9794
L_97AE:
    draw_titled_de64(msg_s_ofprefecture_seems_to_haveleft, load_char_record(arg1), (*(byte*)((arg1 + 4)) + 1), (fp - 28));    // $97AA
    exile_officer_wander(local9, arg1);    // $97B0
    reorg_officer_subs(local9);    // $97BC
    if (list_sum_field16(local9)) goto L_97D4;    // $97C5
    *(byte*)((local9 + 19)) = 0;    // $97CD
    *(byte*)((local9 + 20)) = 0;    // $97D3
L_97D4:
    if (!(local6)) goto L_97F9;    // $97D5
    if (!((!(*(word*)((local9 + 22))) || !(((unsigned)*(byte*)((local9 + 18)) >= (unsigned)40))))) goto L_97F9;    // $97E6
L_97F9:
    sub_word_saturating(((*(byte*)((arg1 + 3)) * 18) + 0x6013), 12);    // $97F5
    return local7;    // $97FA
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank14.asm sub $97FB
// $97FB play_brotherhood_cutscene
// (body @ $9800)

word play_brotherhood_cutscene(word arg1) {
    syscall_invoke_struct(7, 2, 3, 28, 17, 0, 0);    // $9809
    play_music_if_enabled(18);    // $980F
    set_sound_param(0);    // $9814
    msgbox_de5c();    // $9818
    draw_titled_de64(msg_s_has_createda_mountain_lair, load_char_record(arg1));    // $9824
    load_palette(0xB03A);    // $982B
    syscall_invoke_struct(8, 10, 4, 12, 9, 0xA9A0, 0xAA0C, 243);    // $983D
    draw_format(msg_s_has_unitedthe_prefectures_ofji, load_char_record(arg1));    // $984A
    do {    // $984E
    } while (audio_is_playing());    // $9851
    wait_frames_x9(10);    // $9855
    draw_status_panel();    // $9860
    return play_scenario_music();    // $9867
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank14.asm sub $9868
// $9868 sworn_brotherhood_event
// (body @ $986D)

word sworn_brotherhood_event(void) {
    local11 = 0x7412;    // $9870
    local10 = 0x7502;    // $9874
    local7 = ((*(byte*)((*(word*)((local11 + 22)) + 3)) * 18) + 0x6005);    // $9882
    if (!(!((!(*(word*)((local11 + 22))) || !(*(word*)((local10 + 22))))))) return *(word*)((local10 + 22));    // $988E
    if (!(!((!((*(byte*)(((*(byte*)((*(word*)((local11 + 22)) + 3)) * 18) + 0x6016)) & 63)) || !((*(byte*)(((*(byte*)((*(word*)((local10 + 22)) + 3)) * 18) + 0x6016)) & 63)))))) return (*(byte*)(((*(byte*)((*(word*)((local10 + 22)) + 3)) * 18) + 0x6016)) & 63);    // $98B7
    local9 = (local11 + 15);    // $98BD
    local8 = (local10 + 15);    // $98C0
    phi_ret_9940 = (*(byte*)((*(word*)((local11 + 22)) + 3)) == *(byte*)((*(word*)((local10 + 22)) + 3)));    // $98D0
    if (phi_ret_9940) {    // $98D0
    phi_ret_9940 = ((unsigned)*(byte*)((local9 + 3)) >= (unsigned)90);    // $98D9
    if (phi_ret_9940) {    // $98D9
    phi_ret_9940 = ((unsigned)*(byte*)((local8 + 3)) >= (unsigned)90);    // $98E2
    if (phi_ret_9940) {    // $98E2
    phi_ret_9940 = *(word*)(((sub_C169(((unsigned)(local7 - 0x6005) / (unsigned)18)) << 1) + 0x727A));    // $98F8
    if (phi_ret_9940) goto L_9940;    // $98F8
    add_word_clamped(((*(byte*)((*(word*)((local11 + 22)) + 3)) * 18) + 0x6013), 100, 0x03E7);    // $990E
    *(word*)(((sub_C169(((unsigned)(((*(byte*)((*(word*)((local11 + 22)) + 3)) * 18) + 0x6005) - 0x6005) / (unsigned)18)) << 1) + 0x727A)) = 1;    // $9932
    phi_ret_9940 = sub_matches_player2(local7);    // $9938
    if (phi_ret_9940) {    // $9938
    phi_ret_9940 = play_brotherhood_cutscene(local7);    // $993C
    }
    }
    }
    }
L_9940:
    return phi_ret_9940;    // $9940
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank14.asm sub $9941
// $9941 reveal_all_prefectures
// (body @ $9946)

word reveal_all_prefectures(void) {
    local10 = 0;    // $9947
    do {    // $9948
        local11 = ((((unsigned)(((*(word*)(((local10 << 1) + tbl_pref_reveal_order)) * 24) + 0x733A) - 0x733A) / (unsigned)24) * 27) + 0x97EC);    // $9964
        memcpy_banked(1, 251, (local11 + 12), &local9, 2);    // $9971
        syscall_invoke_struct(8, *(byte*)&local9, *(byte*)(fp - 5), 1, 1, 0xA3C9, 0xA3D7, 243);    // $9989
        wait_frames_x9(2);    // $998E
        local10 = (local10 + 1);    // $9994
    } while (((unsigned)local10 < (unsigned)49));    // $9999
    return ((unsigned)local10 < (unsigned)49);    // $999C
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank14.asm sub $999D
// $999D draw_deadline_banner
// (body @ $99A2)

word draw_deadline_banner(word arg1) {
    draw_sprite_meta(0, 2, 12, 1, 1);    // $99AE
    syscall_invoke_struct(8, 2, 12, 28, 8, msg_ave_waitedlong_enough_prepare_for, 0xBA24, 243);    // $99C1
    draw_map_cell(3, 13, 39);    // $99D0
    syscall_invoke_struct(8, 8, 13, 21, 6, msg_s_lost, 0, 243);    // $99E1
    set_cursor_xy(9, 14);    // $99E7
    draw_format(0xB801, *(word*)(((arg1 << 1) + tbl_deadline_str)));    // $99F6
    return redraw_sprite();    // $9A05
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank14.asm sub $9A06
// $9A06 check_time_limit
// (body @ $9A0B)

word check_time_limit(void) {
    if (((deadline_turn + -2) == turn_counter)) {    // $9A14
    msgbox_de5c();    // $9A17
    phi_9a30_0 = 0;    // $9A22
    draw_label_de6c(msg_the_northern_barbariansare_jealous_of);    // $9A1D
    goto L_9A30;    // $9A22
L_9A25:
    msgbox_de5c();    // $9A25
    phi_9a30_0 = 1;    // $9A2F
L_9A30:
    draw_label_de6c(msg_hordes_of_men_are_stirringon);    // $9A2B
    phi_ret_9a6b = draw_deadline_banner(phi_9a30_0);    // $9A34
    } else {
    if (((deadline_turn - 1) == turn_counter)) goto L_9A25;    // $9A3F
    phi_ret_9a6b = (turn_counter == deadline_turn);    // $9A49
    if (!(phi_ret_9a6b)) goto L_9A6B;    // $9A49
    msgbox_de5c();    // $9A4C
    draw_label_de6c(msg_the_northern_barbarianshave_invaded_the);    // $9A52
    draw_deadline_banner(2);    // $9A57
    reveal_all_prefectures();    // $9A5B
    wait_frames_x9(20);    // $9A60
    pending_event = 3;    // $9A65
    phi_ret_9a6b = fade_out();    // $9A68
    }
L_9A6B:
    return phi_ret_9a6b;    // $9A6B
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank14.asm sub $9A6C
// $9A6C play_edict_cutscene
// (body @ $9A71)

word play_edict_cutscene(void) {
    syscall_invoke_struct(7, 2, 3, 28, 17, 0, 0);    // $9A7A
    play_music_if_enabled(17);    // $9A80
    set_sound_param(0);    // $9A85
    load_palette(0xB03A);    // $9A8C
    syscall_invoke_struct(8, 10, 4, 12, 8, 0xAA78, 0xAAD8, 243);    // $9A9E
    render_text(msg_the_emperor_hui_zhongspeaks);    // $9AA5
    render_text(msg_i_hereby_give_you_theauthority);    // $9AAC
    do {    // $9AB0
    } while (audio_is_playing());    // $9AB3
    wait_frames_x9(10);    // $9AB7
    draw_status_panel();    // $9AC2
    return play_scenario_music();    // $9AC9
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank14.asm sub $9ACA
// $9ACA check_imperial_edict
// (body @ $9ACF)

word check_imperial_edict(void) {
    local10 = 0x7238;    // $9AD2
    local9 = 11;    // $9AD4
L_9AD5:
    if ((*(byte*)(local10) == 255)) goto L_9B4F;    // $9ADB
    local11 = ((*(byte*)(local10) * 18) + 0x6005);    // $9AE7
    if (!(((unsigned)*(word*)((local11 + 14)) >= (unsigned)250))) goto L_9B4F;    // $9AEF
    if (*(word*)(((sub_C169(((unsigned)(local11 - 0x6005) / (unsigned)18)) << 1) + 0x7259))) goto L_9B4F;    // $9B05
    msgbox_de5c();    // $9B08
    if (!(sub_matches_player2(local11))) goto L_9B26;    // $9B10
    draw_titled_de64(msg_brother_we_have_received_theimperial, load_char_record(local11));    // $9B1C
    play_edict_cutscene();    // $9B20
    goto L_9B3A;    // $9B23
L_9B26:
    draw_titled_de64(msg_brother_hasreceived_the_imperial_edict, load_char_record(local11));    // $9B2F
L_9B3A:
    draw_titled_de64(0xB9A9);    // $9B36
    *(word*)(((sub_C169(((unsigned)(local11 - 0x6005) / (unsigned)18)) << 1) + 0x7259)) = 1;    // $9B4E
L_9B4F:
    local9 = (local9 - 1);    // $9B51
    local10 = (local10 + 1);    // $9B55
    if (local9) goto L_9AD5;    // $9B58
    return local9;    // $9B5B
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank14.asm sub $9B5C
// $9B5C popularity_rank_event
// (body @ $9B61)

word popularity_rank_event(void) {
    if (roll_percent(70)) {    // $9B67
    phi_val_9b73 = highest_popularity_lord();    // $9B6D
    } else {
    phi_val_9b73 = random_lord();    // $9B70
    }
L_9B73:
    local11 = phi_val_9b73;    // $9B73
    if (!(local11)) return local11;    // $9B75
    local10 = *(word*)((local11 + 14));    // $9B7C
    if (((unsigned)local10 < (unsigned)50)) {    // $9B81
    } else {
    if (!(((unsigned)local10 < (unsigned)100))) goto L_9B93;    // $9B8C
    goto L_9BC4;    // $9B90
L_9B93:
    if (!(((unsigned)local10 < (unsigned)150))) goto L_9B9F;    // $9B98
    goto L_9BC4;    // $9B9C
L_9B9F:
    if (!(((unsigned)local10 < (unsigned)200))) goto L_9BAB;    // $9BA4
    goto L_9BC4;    // $9BA8
L_9BAB:
    if (!(((unsigned)local10 < (unsigned)250))) goto L_9BB7;    // $9BB0
    goto L_9BC4;    // $9BB4
L_9BB7:
    }
L_9BC4:
    local9 = (((unsigned)local10 < (unsigned)0x0190) ? 5 : 6);    // $9BC4
    msgbox_de5c();    // $9BC5
    if (local9) goto L_9BDB;    // $9BC9
    draw_label_de6c(*(word*)(((local9 << 1) + tbl_edict_str)));    // $9BD4
    goto L_9BF4;    // $9BD8
L_9BDB:
    draw_label_de6c(msg_emperor_hui_zhong);    // $9BDE
L_9BF4:
    draw_titled_de64(*(word*)(((local9 << 1) + tbl_edict_str)), load_char_record(local11));    // $9BF0
    draw_sprite_meta(0, 2, 12, 1, 1);    // $9C00
    syscall_invoke_struct(8, 2, 12, 28, 8, msg_ave_waitedlong_enough_prepare_for, 0xBA24, 243);    // $9C13
    draw_map_cell(3, 13, 38);    // $9C22
    syscall_invoke_struct(8, 8, 13, 21, 6, msg_s_lost, 0, 243);    // $9C33
    set_cursor_xy(9, 14);    // $9C39
    draw_format(0xB9AE, *(word*)(((local9 << 1) + tbl_edict_fmt)));    // $9C48
    return redraw_sprite();    // $9C57
    }
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank14.asm sub $9C58
// $9C58 bandit_extort_gold
// (body @ $9C5D)

word bandit_extort_gold(word arg1) {
    local11 = arg1->gold;    // $9C60
    local10 = prefecture_officer_count(arg1);    // $9C66
    local9 = (13 - scenario);    // $9C6E
    local8 = ((local10 << 1) * local9);    // $9C73
    sub_word_saturating(&local11, local8);    // $9C79
    local7 = ((rand_mod(11) + ((unsigned)local10 >> 1)) + 20);    // $9C8A
    local6 = muldiv(local11, local7, 100);    // $9C93
    sub_word_saturating((arg1 + 6), local6);    // $9C98
    return local6;    // $9C9D
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank14.asm sub $9C9E
// $9C9E bandit_extort_food
// (body @ $9CA3)

word bandit_extort_food(word arg1) {
    local11 = arg1->food;    // $9CA6
    local10 = (prefecture_population(arg1) + 5);    // $9CAD
    local9 = (13 - scenario);    // $9CB5
    local8 = (((unsigned)local10 / (unsigned)5) * local9);    // $9CBB
    sub_word_saturating(&local11, local8);    // $9CC1
    local7 = ((((unsigned)prefecture_population(arg1) / (unsigned)200) + rand_mod(11)) + 20);    // $9CD8
    local6 = muldiv(local11, local7, 100);    // $9CE1
    sub_word_saturating((arg1 + 8), local6);    // $9CE6
    return local6;    // $9CEB
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank14.asm sub $9CEC
// $9CEC bandit_activity
// (body @ $9CF1)

word bandit_activity(word arg1) {
    if (!(arg1->subordinate)) return arg1->subordinate;    // $9CF5
    if (sub_matches_player) {    // $9CFC
    phi_push_9d11 = 5;    // $9D00
    } else {
    phi_push_9d11 = (5 - muldiv(difficulty, 2, 3));    // $9D10
    }
L_9D11:
    if (!(roll_percent(phi_push_9d11))) return roll_percent(phi_push_9d11);    // $9D16
    *(byte*)(fp - 7) = 0;    // $9D1B
    local9 = has_gold_surplus(arg1);    // $9D23
    if (has_gold_surplus(arg1)) {    // $9D24
    local10 = bandit_extort_gold(arg1);    // $9D2C
    *(byte*)(fp - 7) = 1;    // $9D2E
    }
L_9D31:
    if (local9) goto L_9D48;    // $9D32
    local9 = has_food_surplus(arg1);    // $9D3A
    if (has_food_surplus(arg1)) {    // $9D3B
    local10 = bandit_extort_food(arg1);    // $9D43
    *(byte*)(fp - 7) = 2;    // $9D45
    }
L_9D48:
    if (!(!((!(*(byte*)(fp - 7)) || !(local10))))) return local10;    // $9D4F
    phi_ret_9e0c = local9;    // $9D54
    if (phi_ret_9e0c) {    // $9D54
    phi_ret_9e0c = sub_matches_player(arg1);    // $9D5C
    if (phi_ret_9e0c) {    // $9D5C
    local11 = ((*(byte*)((arg1->subordinate + 3)) * 18) + 0x6005);    // $9D6C
    sub_DD7F(&local0, load_char_record(arg1->subordinate));    // $9D7B
    msgbox_de5c();    // $9D7F
    draw_titled_de64(msg_brother_ofprefecture_was_forced_topay, load_char_record(local11), &local0, (((unsigned)(arg1 - 0x733A) / (unsigned)24) + 1), local10, ((*(byte*)(fp - 7) == 1) ? msg_gold : msg_food));    // $9DAC
    draw_sprite_meta(0, 2, 12, 1, 1);    // $9DBC
    syscall_invoke_struct(8, 2, 12, 28, 8, msg_ave_waitedlong_enough_prepare_for, 0xBA24, 243);    // $9DCF
    draw_char_map_cell(3, 13, char_array);    // $9DDF
    syscall_invoke_struct(8, 8, 13, 21, 6, msg_s_lost, 0, 243);    // $9DF0
    set_cursor_clamped(9, 15);    // $9DF6
    render_text_2x(msg_ha_ha_ha_w);    // $9DFD
    phi_ret_9e0c = redraw_sprite();    // $9E08
    }
    }
L_9E0C:
    return phi_ret_9e0c;    // $9E0C
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank14.asm sub $9E0D
// $9E0D retire_or_promote_officer
// (body @ $9E12)

word retire_or_promote_officer(word arg1) {
    local11 = (arg1 + 7);    // $9E14
    memcpy_banked(1, 251, ((((unsigned)(arg1 - 0x6005) / (unsigned)18) * 24) + 0x8017), &local10, 1);    // $9E2E
    if (((unsigned)*(byte*)((local11 + 1)) >= (unsigned)80)) {    // $9E38
L_9E3B:
    } else {
    if ((*(byte*)&local10 & 128)) goto L_9E4F;    // $9E47
    goto L_9E67;    // $9E4C
L_9E4F:
    if (((unsigned)*(byte*)(local11) >= (unsigned)80)) goto L_9E3B;    // $9E54
    }
L_9E67:
    *(byte*)(fp - 3) = (((unsigned)*(byte*)((local11 + 2)) >= (unsigned)70) ? 51 : 54);    // $9E67
    return set_officer_type(arg1, *(byte*)(fp - 3));    // $9E73
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank14.asm sub $9E74
// $9E74 least_crowded_neighbor
// (body @ $9E79)

word least_crowded_neighbor(word arg1) {
    local9 = 35;    // $9E7B
    local8 = 255;    // $9E7F
    get_prefecture_adjacency(arg1, &local4);    // $9E8C
    phi_val_9e93 = &local4;    // $9E90
L_9E93:
    local11 = phi_val_9e93;    // $9E93
    if ((*(byte*)(local11) != 255)) goto L_9EB0;    // $9E9A
    if ((local8 == 255)) {    // $9EA2
    local8 = ((unsigned)(arg1 - 0x733A) / (unsigned)24);    // $9EAD
    }
L_9EAE:
    return local8;    // $9EAF
L_9EB0:
    local10 = prefecture_wanderer_count(((*(byte*)(local11) * 24) + 0x733A));    // $9EBE
    if (((unsigned)local9 > (unsigned)local10)) {    // $9EC2
    local8 = *(byte*)(local11);    // $9EC7
    local9 = local10;    // $9EC9
    }
L_9ECA:
    phi_val_9e93 = (local11 + 1);    // $9ECC
    goto L_9E93;    // $9ECC
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank14.asm sub $9ECF
// $9ECF relocate_prisoner
// (body @ $9ED4)

word relocate_prisoner(word arg1) {
    retire_or_promote_officer(arg1);    // $9ED5
    local11 = ((*(byte*)((arg1 + 4)) * 24) + 0x733A);    // $9EE3
    if (sub_matches_player(local11)) {    // $9EE9
    sub_DD7F((fp - 39), load_char_record(arg1));    // $9EF6
    msgbox_de5c();    // $9EFA
    local10 = ((*(byte*)((*(word*)((local11 + 22)) + 3)) * 18) + 0x6005);    // $9F0A
    draw_titled_de64(msg_brother_the_prisoner_of_prefecture, load_char_record(local10), (fp - 39), (((unsigned)(local11 - 0x733A) / (unsigned)24) + 1));    // $9F22
    draw_sprite_meta(0, 2, 12, 1, 1);    // $9F32
    syscall_invoke_struct(8, 2, 12, 28, 8, msg_ave_waitedlong_enough_prepare_for, 0xBA24, 243);    // $9F45
    draw_char_map_cell(3, 13, char_array);    // $9F55
    syscall_invoke_struct(8, 8, 13, 21, 6, msg_s_lost, 0, 243);    // $9F66
    set_cursor_clamped(9, 15);    // $9F6C
    render_text_2x(msg_ha_ha_ha_ha_ha);    // $9F73
    }
L_9F82:
    redraw_sprite();    // $9F7E
    local9 = least_crowded_neighbor(local11);    // $9F87
    return migrate_wanderer(arg1, *(byte*)((arg1 + 4)), local9);    // $9F92
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank14.asm sub $9F93
// $9F93 prisoner_release_check
// (body @ $9F98)

word prisoner_release_check(word arg1) {
    if ((!(((*(byte*)((arg1 + 17)) & 128) || ((*(byte*)((arg1 + 17)) & 63) != 32))))) return ((*(byte*)((arg1 + 17)) & 63) == 32);    // $9FAD
    local11 = ((*(byte*)((arg1 + 4)) * 24) + 0x733A);    // $9FBB
    memcpy_banked(1, 251, ((((unsigned)(arg1 - 0x6005) / (unsigned)18) * 24) + 0x8017), (fp - 3), 1);    // $9FD5
    if (!(((unsigned)((*(byte*)(fp - 3) & 31) + 1100) <= (unsigned)turn_counter))) goto L_A0C3;    // $9FE6
    if (((*(byte*)((arg1 + 17)) & 63) == 32)) goto L_A0C3;    // $9FF3
}
