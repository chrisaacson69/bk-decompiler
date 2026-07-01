// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank12.asm sub $8003
// $8003 post_battle_entry
// (body @ $8008)

word post_battle_entry(void) {
    syscall_invoke_struct(3, 2, 237);    // $800D
    if (msgbox_overlay_active) {    // $8014
    syscall_invoke_struct(1, 0, 1);    // $801A
    msgbox_overlay_active = 0;    // $801F
    }
L_8030:
    set_sprite_vram_ptr(saved_sprite_handle);    // $802C
    run_battle_aftermath();    // $8030
    phi_ret_8053 = pending_event;    // $8036
    if (phi_ret_8053) goto L_8053;    // $8036
    if (status_active) goto L_804D;    // $803C
    fade_out();    // $803F
L_804D:
    refresh_screen();    // $8049
    msgbox_de5c();    // $804D
    phi_ret_8053 = play_scenario_music();    // $8050
L_8053:
    return phi_ret_8053;    // $8053
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank12.asm sub $8054
// $8054 run_battle_aftermath
// (body @ $8059)

word run_battle_aftermath(void) {
    battle_ui_arg = 255;    // $805C
    if ((battle_active == 1)) {    // $8064
    init_aftermath();    // $8067
    release_disbanded_officers();    // $806A
    process_all_captives();    // $806D
    process_battle_result();    // $8070
    process_captives();    // $8073
    finalize_prefecture_econ();    // $8076
    resolve_battle_officers();    // $8079
    phi_ret_80a1 = finalize_battle_aftermath();    // $807F
    } else {
    officer_defeated(captured_officer);    // $8085
    phi_ret_80a1 = reorg_officer_subs(((*(byte*)((captured_officer + 4)) * 24) + 0x733A));    // $809D
    }
L_80A1:
    return phi_ret_80a1;    // $80A1
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank12.asm sub $80A2
// $80A2 draw_battle_outcome
// (body @ $80A7)

word draw_battle_outcome(word arg1) {
    local10 = 0xB2A8;    // $80AA
    local11 = 0xB2A8;    // $80AB
    local4 = battle_attacker_prefecture();    // $80AF
    if (!(((unsigned)arg1 <= (unsigned)4))) goto L_80CE;    // $80B3
    draw_result_screen_win();    // $80B6
    if (!(((arg1 == 1) || (arg1 == 4)))) goto L_80C9;    // $80C2
    phi_80ca_0 = 12;    // $80C6
    goto L_80CA;    // $80C6
L_80C9:
    phi_80ca_0 = 13;    // $80C9
L_80CA:
L_80CE:
    play_music_if_enabled(phi_80ca_0);    // $80CA
    local6 = ((*(byte*)((battle_attacker_officer() + 3)) * 18) + 0x6005);    // $80DA
    local5 = ((*(byte*)((battle_defender_officer() + 3)) * 18) + 0x6005);    // $80E7
    local9 = sub_DDDA(load_char_record(local6));    // $80F2
    local7 = sub_DDDA(load_char_record(local5));    // $80FD
    local8 = sub_DDDA(load_prefecture_name(local4));    // $8108
    memmove(0xB288, palette_buf, 32);    // $8111
    switch (arg1) {    // $8116
        case 1: goto L_8129;    // $8116
        case 2: goto L_818B;    // $8116
        case 3: goto L_81D7;    // $8116
        case 4: goto L_8240;    // $8116
        case 5: goto L_8289;    // $8116
        case 6: goto L_82AE;    // $8116
        default: goto L_82CF;    // $8116
    }    // $8116
L_8129:
    syscall_invoke_struct(8, 11, 6, 10, 7, 0xABD8, 0xAC1E, 243);    // $8137
    set_result_cursor(1, (local7 + 9));    // $813F
    draw_format(msg_brother, load_char_record(local5));    // $814C
    set_result_cursor(3, 14);    // $8152
    render_text(msg_we_have_routed);    // $8159
    set_result_cursor(5, (local9 + 7));    // $8161
    draw_format(msg_s_men, load_char_record(local6));    // $816E
    set_result_cursor(9, (local8 + 9));    // $8176
L_8187:
    draw_format(msg_is_ours, load_prefecture_name(local4));    // $8183
    phi_ret_818a = fade_in();    // $8187
L_818A:
    return phi_ret_818a;    // $818A
L_818B:
    syscall_invoke_struct(8, 11, 6, 10, 7, 0xAC64, 0xACAA, 243);    // $8199
    set_result_cursor(2, (local7 + 9));    // $81A1
    draw_format(msg_brother_b2da, load_char_record(local5));    // $81AE
    set_result_cursor(5, (local9 + 7));    // $81B6
    draw_format(msg_s_army, load_char_record(local6));    // $81C3
    phi_81d0_0 = msg_was_too_strong;    // $81CD
L_81D0:
    set_result_cursor(8, 15);    // $81C9
    draw_format(phi_81d0_0);    // $81D0
    goto L_8187;    // $81D4
L_81D7:
    syscall_invoke_struct(8, 11, 6, 10, 7, 0xAC64, 0xACAA, 243);    // $81E5
    set_result_cursor(1, (local9 + 9));    // $81ED
    draw_format(msg_brother_b300, load_char_record(local6));    // $81FA
    set_result_cursor(3, 18);    // $8201
    render_text(msg_i_regret_to_inform);    // $8208
    set_result_cursor(5, 22);    // $820F
    render_text(msg_you_that_we_have_lost);    // $8216
    set_result_cursor(7, (local8 + 4));    // $821E
    draw_format(msg_has, load_prefecture_name(local4));    // $822B
    set_result_cursor(9, 24);    // $8232
    render_text(msg_fallen_into_enemy_hands);    // $8239
    goto L_8187;    // $823D
L_8240:
    syscall_invoke_struct(8, 11, 6, 10, 7, 0xABD8, 0xAC1E, 243);    // $824E
    set_result_cursor(2, (local9 + 9));    // $8256
    draw_format(msg_brother_b356, load_char_record(local6));    // $8263
    set_result_cursor(5, (local7 + 7));    // $826B
    draw_format(msg_s_army_b362, load_char_record(local5));    // $8278
    phi_81d0_0 = msg_has_been_routed;    // $8286
    set_result_cursor(8, 16);    // $827F
    goto L_81D0;    // $8286
L_8289:
    msgbox_de5c();    // $8289
    sub_DD7F((fp - 32), load_char_record(local5));    // $8296
    phi_82a7_0 = msg_s_broke_s_army_andhas;    // $82A4
    phi_82a7_1 = (fp - 32);    // $82A4
    phi_82a7_2 = load_char_record(local6);    // $82A4
L_82A7:
    phi_ret_818a = draw_titled_de64(phi_82a7_0, phi_82a7_1, phi_82a7_2);    // $82AB
    goto L_818A;    // $82AB
L_82AE:
    msgbox_de5c();    // $82AE
    sub_DD7F((fp - 32), load_char_record(local6));    // $82BB
    phi_82a7_0 = msg_s_seems_tohave_driven_off;    // $82CC
    phi_82a7_1 = (fp - 32);    // $82CC
    phi_82a7_2 = load_char_record(local5);    // $82CC
    goto L_82A7;    // $82CC
L_82CF:
    msgbox_de5c();    // $82CF
    sub_DD7F((fp - 32), load_char_record(local6));    // $82DC
    phi_82a7_0 = msg_s_seems_tohave_fled_in;    // $82ED
    phi_82a7_1 = (fp - 32);    // $82ED
    phi_82a7_2 = load_char_record(local5);    // $82ED
    goto L_82A7;    // $82ED
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank12.asm sub $82F0
// $82F0 compute_outcome_code
// (body @ $82F5)

word compute_outcome_code(void) {
    local11 = 3;    // $82F6
    local10 = 3;    // $82F8
    local8 = battle_attacker_officer();    // $82FC
    local7 = battle_defender_officer();    // $8300
    if (sub_matches_player2(local8)) {    // $8306
    local11 = (local11 - 1);    // $830B
    if (((*(byte*)((local8 + 17)) & 63) == 3)) {    // $8315
    local11 = (local11 - 1);    // $831A
    }
    }
L_831B:
    if (sub_matches_player2(local7)) {    // $8320
    local10 = (local10 - 1);    // $8325
    if (((*(byte*)((local7 + 17)) & 63) == 3)) {    // $832F
    local10 = (local10 - 1);    // $8334
    }
    }
L_8335:
    switch (local10) {    // $8336
    case 1:
L_8343:
L_8346:
        phi_val_8347 = (battle_winner + 1);    // $8346
L_8347:
        local9 = phi_val_8347;    // $8347
        if ((battle_result == 6)) {    // $834D
        if ((local9 == 5)) {    // $8353
        local9 = 7;    // $8357
        }
        }
L_8358:
        draw_battle_outcome(local9);    // $8359
        delay_abortable(3);    // $835E
        phi_ret_836b = ((unsigned)local9 >= (unsigned)5);    // $8365
        if (phi_ret_836b) {    // $8365
        phi_ret_836b = msgbox_de5c();    // $8368
        }
L_836B:
        return phi_ret_836b;    // $836B
    case 2:
        switch (local11) {    // $836D
            case 1: goto L_837A;    // $836D
            case 2: goto L_8381;    // $836D
            default: goto L_8343;    // $836D
        }    // $836D
L_837A:
        phi_val_8347 = (battle_winner + 3);    // $837E
        goto L_8347;    // $837E
L_8381:
        goto L_8346;    // $8386
    default:
        switch (local11) {    // $838A
            case 1: goto L_837A;    // $838A
            case 2: goto L_837A;    // $838A
            default: goto L_8397;    // $838A
        }    // $838A
L_8397:
        phi_val_8347 = (battle_winner + 5);    // $839B
        goto L_8347;    // $839B
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank12.asm sub $839E
// $839E sort_side_by_rank
// (body @ $83A3)

word sort_side_by_rank(word arg1) {
    if (*(byte*)&arg1) goto L_83AD;    // $83A6
    phi_83ae_0 = 0;    // $83AA
    goto L_83AE;    // $83AA
L_83AD:
    phi_83ae_0 = 1;    // $83AD
L_83AE:
    local11 = list_walk_77ed(phi_83ae_0);    // $83B2
    phi_val_840c = local11;    // $83B4
    goto L_840C;    // $83B4
L_83B7:
    phi_val_8404 = local11;    // $83B8
    goto L_8404;    // $83B8
L_83BB:
    *(byte*)(fp - 5) = (*(byte*)((*(word*)(local11) + 17)) & 63);    // $83C3
    *(byte*)&local9 = (*(byte*)((*(word*)(local10) + 17)) & 63);    // $83CE
    if (((unsigned)*(byte*)((*(byte*)(fp - 5) + 0xB401)) > (unsigned)*(byte*)((*(byte*)&local9 + 0xB401)))) {    // $83E4
    memmove(local11, (fp - 13), 7);    // $83ED
    memmove(local10, local11, 7);    // $83F4
    }
L_8402:
    memmove((fp - 13), local10, 7);    // $83FE
    phi_val_8404 = (local10 + 7);    // $8403
L_8404:
    local10 = phi_val_8404;    // $8404
    if (*(word*)(local10)) goto L_83BB;    // $8407
    phi_val_840c = (local11 + 7);    // $840B
L_840C:
    local11 = phi_val_840c;    // $840C
    if (*(word*)(local11)) goto L_83B7;    // $840F
    return *(word*)(local11);    // $8412
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank12.asm sub $8413
// $8413 adjust_defender_support
// (body @ $8418)

word adjust_defender_support(void) {
    local8 = ((*(byte*)((battle_attacker_officer() + 3)) * 18) + 0x6005);    // $8424
    local7 = battle_attacker_prefecture();    // $8428
    local9 = (*(word*)((local7 + 22)) && ((unsigned)*(byte*)((local7 + 18)) >= (unsigned)40));    // $843F
    local11 = 0;    // $8441
    if ((battle_winner != 1)) goto L_8482;    // $8447
    local11 = *(byte*)((local7 + 18));    // $844E
    if (!((!(battle_result) || (battle_result == 1)))) goto L_8470;    // $845A
    phi_val_8478 = ((rand_mod(6) + 90) - ((unsigned)(battle_turn << 1) / (unsigned)3));    // $846D
    goto L_8478;    // $846D
L_8470:
    phi_val_8478 = (rand_mod(16) + 75);    // $8476
L_8478:
    local10 = phi_val_8478;    // $8478
    local11 = muldiv(local11, local10, 100);    // $8481
L_8482:
    *(byte*)((local7 + 18)) = local11;    // $8487
    phi_ret_84a5 = local9;    // $8489
    if (!(phi_ret_84a5)) goto L_84A5;    // $8489
    phi_ret_84a5 = ((unsigned)*(byte*)((local7 + 18)) >= (unsigned)40);    // $849A
    if (!((!(*(word*)((local7 + 22))) || !(phi_ret_84a5)))) goto L_84A5;    // $849A
    phi_ret_84a5 = sub_word_saturating((local8 + 14), 12);    // $84A1
L_84A5:
    return phi_ret_84a5;    // $84A5
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank12.asm sub $84A6
// $84A6 init_aftermath
// (body @ $84AB)

word init_aftermath(void) {
    set_text_mode(0);    // $84AC
    compute_outcome_code();    // $84B0
    adjust_defender_support();    // $84B3
    player_side = (battle_attacker_prefecture() == battle_defender_prefecture());    // $84BF
    sort_side_by_rank(0);    // $84C3
    sort_side_by_rank(1);    // $84C8
    local11 = 0x7A68;    // $84CF
    *(word*)(local11) = 0;    // $84D2
    pending_event = 0;    // $84D4
    return 0;    // $84D7
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank12.asm sub $84D8
// $84D8 place_win_officer_gen
// (body @ $84DD)

word place_win_officer_gen(word arg1) {
    local11 = battle_attacker_prefecture();    // $84E0
    local10 = find_adjacent_enemy_pref(arg1);    // $84E6
    if (!(find_adjacent_enemy_pref(arg1))) goto L_84F9;    // $84E7
    if (!(!(prefecture_has_room(local10)))) return relink_officer_to(local10, arg1);    // $84EF
    local10 = strongest_neighbor_with_room(local11, arg1);    // $84FF
    if (!(!(strongest_neighbor_with_room(local11, arg1)))) return relink_officer_to(local10, arg1);    // $8500
    return capture_officer(1, arg1);    // $8510
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank12.asm sub $8511
// $8511 place_win_officer_wanderer
// (body @ $8516)

word place_win_officer_wanderer(word arg1) {
    local11 = battle_attacker_prefecture();    // $8519
    local10 = find_adjacent_enemy_pref(arg1);    // $851F
    if (!(find_adjacent_enemy_pref(arg1))) goto L_8532;    // $8520
    if (!(prefecture_has_room(local10))) goto L_854F;    // $8528
    return relink_officer_to(local10, arg1);    // $8531
L_8532:
    local9 = strongest_neighbor_with_room(local11, arg1);    // $8538
    if (!(!(strongest_neighbor_with_room(local11, arg1)))) return relink_officer_to(local9, arg1);    // $8539
    if (!(!(local10))) return capture_to_prefecture(1, local10, arg1);    // $8544
    local10 = strongest_serving_neighbor(local11, arg1);    // $8555
    if (!(!(strongest_serving_neighbor(local11, arg1)))) return capture_to_prefecture(1, local10, arg1);    // $8556
    local9 = best_empty_neighbor(local11);    // $8566
    if (!(!(best_empty_neighbor(local11)))) return relink_officer_to(local9, arg1);    // $8567
    return capture_officer(1, arg1);    // $8577
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank12.asm sub $8578
// $8578 place_win_officer_ruler
// (body @ $857D)

word place_win_officer_ruler(word arg1) {
    local11 = battle_attacker_prefecture();    // $8580
    *(byte*)(fp - 3) = classify_flee_target(local11, arg1);    // $8587
    *(byte*)&local10 = sub_C169(((unsigned)(arg1 - 0x6005) / (unsigned)18));    // $8597
    if (((*(byte*)(fp - 3) == 255) || ((unsigned)((unsigned)*(byte*)(fp - 3) % (unsigned)100) > (unsigned)48))) {    // $85AD
    list_relink_u0_i4(local11, local11, arg1);    // $85B3
    *(word*)(((*(byte*)&local10 << 1) + 0x7243)) = 1;    // $85C1
    *(word*)(((*(byte*)&local10 << 1) + 0x7259)) = 0;    // $85CC
    *(byte*)((*(byte*)&local10 + 0x726F)) = 0;    // $85D6
    local9 = 0;    // $85D8
    do {    // $85D9
        *(byte*)((((*(byte*)&local10 * 11) + local9) + 0x72C1)) = 0;    // $85E6
        *(byte*)(((*(byte*)&local10 + (local9 * 11)) + 0x72C1)) = 0;    // $85F6
        local9 = (local9 + 1);    // $85F9
    } while (((unsigned)local9 < (unsigned)11));    // $85FD
    return ((unsigned)local9 < (unsigned)11);    // $8600
    }
L_8601:
    switch (((unsigned)*(byte*)(fp - 3) / (unsigned)100)) {    // $8607
    case 1:
        *(byte*)(fp - 3) = (*(byte*)(fp - 3) - 100);    // $861F
    case 0:
    default:
L_8637:
        capture_officer(1, lowest_loyalty_officer(((*(byte*)(fp - 3) * 24) + 0x733A)));    // $8633
        return relink_officer_to(((*(byte*)(fp - 3) * 24) + 0x733A), arg1);    // $8647
    case 2:
        *(byte*)(fp - 3) = (*(byte*)(fp - 3) - 200);    // $8650
        goto L_8637;    // $8653
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank12.asm sub $8656
// $8656 place_win_officer_common
// (body @ $865B)

word place_win_officer_common(word arg1) {
    *(byte*)(fp - 1) = classify_flee_target(battle_attacker_prefecture(), arg1);    // $8664
    if (!(((*(byte*)(fp - 1) == 255) || ((unsigned)((unsigned)*(byte*)(fp - 1) % (unsigned)100) > (unsigned)48)))) goto L_8683;    // $867A
    return release_officer_to_pool(arg1);    // $8682
L_8683:
    switch (((unsigned)*(byte*)(fp - 1) / (unsigned)100)) {    // $8689
        case 0: goto L_86B9;    // $8689
        case 1: goto L_869A;    // $8689
        case 2: goto L_86D4;    // $8689
        default: goto L_86B9;    // $8689
    }    // $8689
L_869A:
    *(byte*)(fp - 1) = (*(byte*)(fp - 1) - 100);    // $86A1
L_86B9:
    capture_officer(1, lowest_loyalty_officer(((*(byte*)(fp - 1) * 24) + 0x733A)));    // $86B5
    relink_officer_to(((*(byte*)(fp - 1) * 24) + 0x733A), arg1);    // $86C5
    return mark_officer_processed(officer_roster_node(arg1));    // $86D3
L_86D4:
    *(byte*)(fp - 1) = (*(byte*)(fp - 1) - 200);    // $86DC
    goto L_86B9;    // $86DF
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank12.asm sub $86E2
// $86E2 place_win_officer
// (body @ $86E7)

word place_win_officer(word arg1) {
    switch ((*(byte*)((arg1 + 17)) & 63)) {    // $86EE
    case 0:
        phi_ret_870a = place_win_officer_common(arg1);    // $8706
L_870A:
        return phi_ret_870a;    // $870A
    case 3:
L_8710:
        place_win_officer_ruler(arg1);    // $870C
        phi_ret_870a = mark_officer_processed(officer_roster_node(arg1));    // $871A
        goto L_870A;    // $871A
    case 6:
    case 7:
        place_win_officer_wanderer(arg1);    // $871E
        goto L_8710;    // $8722
    case 1:
    case 2:
    case 4:
    case 5:
    default:
        place_win_officer_gen(arg1);    // $8726
        goto L_8710;    // $872A
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank12.asm sub $872D
// $872D process_win_captives
// (body @ $8732)

word process_win_captives(void) {
    phi_val_876a = list_walk_77ed(1);    // $8737
    while (*(word*)(local11)) {    // $876A
        if (officer_flag80(local11)) {    // $873F
        if (officer_processed(local11)) goto L_8768;    // $8747
        if ((!((battle_attacker_officer() != local10)))) return place_win_officer(local10);    // $874F
        *(byte*)((local10 + 4)) = 255;    // $875E
        }
L_8768:
        try_unlink_0(battle_attacker_prefecture(), local10);    // $8764
        phi_val_876a = (local11 + 7);    // $8769
        local11 = phi_val_876a;    // $876A
        local10 = *(word*)(local11);    // $876D
    }
    return *(word*)(local11);    // $8771
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank12.asm sub $8772
// $8772 place_pl_officer_gen
// (body @ $8777)

word place_pl_officer_gen(word arg1) {
    local11 = battle_defender_prefecture();    // $877A
    local10 = battle_attacker_prefecture();    // $877E
    if ((local11 == local10)) goto L_879F;    // $8782
    if (!(!(officer_serves_prefecture(local11, ((*(byte*)((arg1 + 3)) * 18) + 0x6005))))) return relink_officer_to(local11, arg1);    // $8795
    local9 = find_adjacent_enemy_pref(arg1);    // $87A4
    if (!(find_adjacent_enemy_pref(arg1))) goto L_87B7;    // $87A5
    if (!(!(prefecture_has_room(local9)))) return relink_officer_to(local9, arg1);    // $87AD
    local9 = strongest_neighbor_with_room(local11, arg1);    // $87BD
    if (!(!(strongest_neighbor_with_room(local11, arg1)))) return relink_officer_to(local9, arg1);    // $87BE
    return capture_officer(1, arg1);    // $87CE
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank12.asm sub $87CF
// $87CF place_pl_officer_wanderer
// (body @ $87D4)

word place_pl_officer_wanderer(word arg1) {
    local11 = battle_defender_prefecture();    // $87D7
    local10 = battle_attacker_prefecture();    // $87DB
    if ((local11 == local10)) goto L_87FC;    // $87DF
    if (!(!(officer_serves_prefecture(local11, ((*(byte*)((arg1 + 3)) * 18) + 0x6005))))) return relink_officer_to(local11, arg1);    // $87F2
    local9 = find_adjacent_enemy_pref(arg1);    // $8801
    if (!(find_adjacent_enemy_pref(arg1))) goto L_8814;    // $8802
    if (!(prefecture_has_room(local9))) goto L_8831;    // $880A
    return relink_officer_to(local9, arg1);    // $8813
L_8814:
    local8 = strongest_neighbor_with_room(local11, arg1);    // $881A
    if (!(!(strongest_neighbor_with_room(local11, arg1)))) return relink_officer_to(local8, arg1);    // $881B
    if (!(!(local9))) return capture_to_prefecture(1, local9, arg1);    // $8826
    local9 = strongest_serving_neighbor(local11, arg1);    // $8837
    if (!(!(strongest_serving_neighbor(local11, arg1)))) return capture_to_prefecture(1, local9, arg1);    // $8838
    local8 = best_empty_neighbor(local11);    // $8848
    if (!(!(best_empty_neighbor(local11)))) return relink_officer_to(local8, arg1);    // $8849
    return capture_officer(1, arg1);    // $8859
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank12.asm sub $885A
// $885A place_pl_officer_ruler
// (body @ $885F)

word place_pl_officer_ruler(word arg1) {
    local9 = battle_defender_prefecture();    // $8862
    local8 = battle_attacker_prefecture();    // $8866
    if ((local9 == local8)) goto L_887D;    // $886A
    if (!(!(officer_serves_prefecture(local9, arg1)))) return relink_officer_to(local9, arg1);    // $8873
    *(byte*)(fp - 1) = classify_flee_target(local8, arg1);    // $8883
    *(byte*)&local11 = sub_C169(((unsigned)(arg1 - 0x6005) / (unsigned)18));    // $8893
    if (((*(byte*)(fp - 1) == 255) || ((unsigned)((unsigned)*(byte*)(fp - 1) % (unsigned)100) > (unsigned)48))) {    // $88A9
    list_relink_u0_i4(local9, local8, arg1);    // $88AF
    *(word*)(((*(byte*)&local11 << 1) + 0x7243)) = 1;    // $88BD
    *(word*)(((*(byte*)&local11 << 1) + 0x7259)) = 0;    // $88C8
    *(byte*)((*(byte*)&local11 + 0x726F)) = 0;    // $88D2
    local10 = 0;    // $88D4
    do {    // $88D5
        *(byte*)((((*(byte*)&local11 * 11) + local10) + 0x72C1)) = 0;    // $88E2
        *(byte*)(((*(byte*)&local11 + (local10 * 11)) + 0x72C1)) = 0;    // $88F2
        local10 = (local10 + 1);    // $88F5
    } while (((unsigned)local10 < (unsigned)11));    // $88F9
    return ((unsigned)local10 < (unsigned)11);    // $88FC
    }
L_88FD:
    switch (((unsigned)*(byte*)(fp - 1) / (unsigned)100)) {    // $8903
    case 1:
        *(byte*)(fp - 1) = (*(byte*)(fp - 1) - 100);    // $891B
    case 0:
    default:
L_8933:
        capture_officer(1, lowest_loyalty_officer(((*(byte*)(fp - 1) * 24) + 0x733A)));    // $892F
        return relink_officer_to(((*(byte*)(fp - 1) * 24) + 0x733A), arg1);    // $8943
    case 2:
        *(byte*)(fp - 1) = (*(byte*)(fp - 1) - 200);    // $894C
        goto L_8933;    // $894F
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank12.asm sub $8952
// $8952 place_pl_officer_common
// (body @ $8957)

word place_pl_officer_common(word arg1) {
    *(word*)(fp - 3) = battle_defender_prefecture();    // $895A
    *(word*)(fp - 5) = battle_attacker_prefecture();    // $895F
    if (!((*(word*)(fp - 3) != *(word*)(fp - 5)))) goto L_8985;    // $8966
    if (!(officer_serves_prefecture(*(word*)(fp - 3), arg1))) goto L_8985;    // $8970
    relink_officer_to(*(word*)(fp - 3), arg1);    // $8976
    return mark_officer_processed(officer_roster_node(arg1));    // $8984
L_8985:
    *(byte*)(fp - 1) = classify_flee_target(*(word*)(fp - 5), arg1);    // $898C
    if (!(((*(byte*)(fp - 1) == 255) || ((unsigned)((unsigned)*(byte*)(fp - 1) % (unsigned)100) > (unsigned)48)))) goto L_89AB;    // $89A2
    return release_officer_to_pool(arg1);    // $89AA
L_89AB:
    switch (((unsigned)*(byte*)(fp - 1) / (unsigned)100)) {    // $89B1
        case 0: goto L_89E1;    // $89B1
        case 1: goto L_89C2;    // $89B1
        case 2: goto L_89FC;    // $89B1
        default: goto L_89E1;    // $89B1
    }    // $89B1
L_89C2:
    *(byte*)(fp - 1) = (*(byte*)(fp - 1) - 100);    // $89C9
L_89E1:
    capture_officer(1, lowest_loyalty_officer(((*(byte*)(fp - 1) * 24) + 0x733A)));    // $89DD
    relink_officer_to(((*(byte*)(fp - 1) * 24) + 0x733A), arg1);    // $89ED
    return mark_officer_processed(officer_roster_node(arg1));    // $89FB
L_89FC:
    *(byte*)(fp - 1) = (*(byte*)(fp - 1) - 200);    // $8A04
    goto L_89E1;    // $8A07
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank12.asm sub $8A0A
// $8A0A place_pl_officer
// (body @ $8A0F)

word place_pl_officer(word arg1) {
    switch ((*(byte*)((arg1 + 17)) & 63)) {    // $8A16
    case 0:
    case 3:
        place_pl_officer_common(arg1);    // $8A2E
L_8A37:
        place_pl_officer_ruler(arg1);    // $8A33
        return mark_officer_processed(officer_roster_node(arg1));    // $8A41
    case 6:
    case 7:
        place_pl_officer_wanderer(arg1);    // $8A43
        goto L_8A37;    // $8A47
    case 1:
    case 2:
    case 4:
    case 5:
    default:
        place_pl_officer_gen(arg1);    // $8A4B
        goto L_8A37;    // $8A4F
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank12.asm sub $8A52
// $8A52 process_pl_captives
// (body @ $8A57)

word process_pl_captives(void) {
    phi_val_8a6e = list_walk_77ed(1);    // $8A5C
    while (*(word*)(local11)) {    // $8A6E
        if (officer_processed(local11)) goto L_8A6C;    // $8A64
L_8A6C:
        mark_officer_processed(local11);    // $8A68
        phi_val_8a6e = (local11 + 7);    // $8A6D
        local11 = phi_val_8a6e;    // $8A6E
        local10 = *(word*)(local11);    // $8A71
    }
    if (!(battle_result)) goto L_8A84;    // $8A78
    if (((battle_result != 1))) return (battle_result != 1);    // $8A80
    phi_val_8ad8 = list_walk_77ed(0);    // $8A89
    while (*(word*)(local11)) {    // $8AD8
        if (officer_processed(local11)) goto L_8AD6;    // $8A91
        if (!(officer_flag80(local11))) goto L_8AD1;    // $8A99
        if ((battle_defender_officer() == local10)) {    // $8AA1
        place_pl_officer(local10);    // $8AA5
        } else {
        *(byte*)((local10 + 4)) = 255;    // $8AB2
        if (!(player_side)) goto L_8AC5;    // $8AB6
        try_unlink_4(battle_attacker_prefecture(), local10);    // $8ABE
        goto L_8AD6;    // $8AC2
L_8AC5:
        try_unlink_0(battle_defender_prefecture(), local10);    // $8ACA
        goto L_8AD6;    // $8ACE
L_8AD1:
        }
L_8AD6:
        release_officer_to_pool(local10);    // $8AD2
        phi_val_8ad8 = (local11 + 7);    // $8AD7
        local11 = phi_val_8ad8;    // $8AD8
        local10 = *(word*)(local11);    // $8ADB
    }
    return *(word*)(local11);    // $8ADF
        }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank12.asm sub $8AE0
// $8AE0 process_all_captives
// (body @ $8AE5)

word process_all_captives(void) {
    if ((battle_winner == 1)) {    // $8AEA
    phi_ret_8af6 = process_pl_captives();    // $8AF0
    } else {
    phi_ret_8af6 = process_win_captives();    // $8AF3
    }
L_8AF6:
    return phi_ret_8af6;    // $8AF6
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank12.asm sub $8AF7
// $8AF7 release_disbanded_officers
// (body @ $8AFC)

word release_disbanded_officers(void) {
    if (battle_winner) goto L_8B36;    // $8AFF
    list_walk_77ed(1);    // $8B03
    while (*(word*)(*(word*)(fp - 3))) {    // $8B2C
        *(byte*)(fp - 1) = *(byte*)((*(word*)(fp - 3) + 2));    // $8B0E
        if ((*(byte*)(fp - 1) & 64)) {    // $8B17
        if (officer_processed(*(word*)(fp - 3))) goto L_8B29;    // $8B20
        }
L_8B29:
        release_officer_to_pool(*(word*)(fp - 5));    // $8B25
        *(word*)(fp - 3) = (*(word*)(fp - 3) + 7);    // $8B2C
        *(word*)(fp - 5) = *(word*)(*(word*)(fp - 3));    // $8B31
    }
L_8B36:
    return *(word*)(*(word*)(fp - 3));    // $8B36
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank12.asm sub $8B37
// $8B37 install_new_ruler
// (body @ $8B3C)

word install_new_ruler(void) {
    local7 = 1;    // $8B3D
    local9 = list77df_elem(0);    // $8B43
    local8 = battle_attacker_prefecture();    // $8B47
    phi_val_8b96 = list_walk_77ed(0);    // $8B4D
    while (*(word*)(local11)) {    // $8B96
        if (((*(byte*)((local10 + 17)) & 63) == 3)) {    // $8B59
        *(word*)(((sub_C169(((unsigned)(local10 - 0x6005) / (unsigned)18)) << 1) + 0x7243)) = 0;    // $8B70
        }
L_8B71:
        if (officer_processed(local11)) goto L_8B94;    // $8B76
        if (player_side) {    // $8B7C
        list_relink_u4_i0(local8, local8, local10);    // $8B82
        } else {
        }
L_8B8F:
        relink_officer_to(local8, local10);    // $8B8B
L_8B94:
        mark_officer_processed(local11);    // $8B90
        phi_val_8b96 = (local11 + 7);    // $8B95
        local11 = phi_val_8b96;    // $8B96
        local10 = *(word*)(local11);    // $8B99
    }
    reorg_officer_subs(local8);    // $8BA5
    *(byte*)((local8 + 19)) = *(byte*)((local9 + 2));    // $8BB0
    *(byte*)((local8 + 20)) = *(byte*)((local9 + 1));    // $8BB8
    return *(byte*)((local9 + 1));    // $8BB9
        }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank12.asm sub $8BBA
// $8BBA transfer_supplies_to_victor
// (body @ $8BBF)

word transfer_supplies_to_victor(word arg1, word arg2) {
    if (!(!((!(arg1) || !(arg2))))) return arg2;    // $8BC4
    if (((battle_result == 6))) return (battle_result == 6);    // $8BCD
    local10 = battle_attacker_prefecture();    // $8BD4
    local11 = list77df_elem(1);    // $8BDA
    local9 = *(word*)((local11 + 5));    // $8BDE
    local8 = *(word*)((local10 + 6));    // $8BE2
    local7 = *(byte*)((arg2 + 9));    // $8BE6
    local9 = muldiv(local9, (100 - local7), 200);    // $8BF4
    local8 = muldiv(local8, (100 - local7), 200);    // $8C02
    sub_word_saturating((local11 + 5), local9);    // $8C07
    add_word_clamped((arg1 + 8), local9, 0x270F);    // $8C12
    sub_word_saturating((local10 + 6), local8);    // $8C1A
    return add_word_clamped((arg1 + 6), local8, 0x270F);    // $8C29
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank12.asm sub $8C2A
// $8C2A roll_recruit_captive
// (body @ $8C2F)

word roll_recruit_captive(word arg1, word arg2) {
    local11 = 0;    // $8C30
    if (!(((unsigned)((*(byte*)((arg2 + 13)) + 150) * *(byte*)((arg2 + 5))) < (unsigned)0x09C4))) goto L_8C5F;    // $8C41
    if (!(roll_percent(10))) goto L_8C7D;    // $8C49
    capture_officer(1, arg2);    // $8C4E
    mark_officer_processed(officer_roster_node(arg2));    // $8C58
    goto L_8C82;    // $8C5C
L_8C5F:
    if (roll_percent(50)) {    // $8C65
    relink_officer_to(arg1, arg2);    // $8C6A
    mark_officer_processed(officer_roster_node(arg2));    // $8C74
    local11 = 1;    // $8C79
    } else {
    }
L_8C82:
    release_officer_to_pool(arg2);    // $8C7E
    return local11;    // $8C83
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank12.asm sub $8C84
// $8C84 recruit_defeated_officers
// (body @ $8C89)

word recruit_defeated_officers(void) {
    local5 = 0;    // $8C8A
    local11 = battle_attacker_prefecture();    // $8C8E
    local6 = ((*(byte*)((battle_attacker_officer() + 3)) * 18) + 0x6005);    // $8C9B
    local10 = best_neighbor_room_serving(local11, local6);    // $8CA2
    if (best_neighbor_room_serving(local11, local6)) {    // $8CA3
    phi_val_8caf = local10;    // $8CA7
    } else {
    phi_val_8caf = best_empty_neighbor(local11);    // $8CAB
    }
L_8CAF:
    local9 = phi_val_8caf;    // $8CAF
    phi_val_8cdb = list_walk_77ed(1);    // $8CB5
    goto L_8CDB;    // $8CB5
L_8CB8:
    if (officer_processed(local8)) goto L_8CD9;    // $8CBD
    if (officer_flag80(local8)) goto L_8CD9;    // $8CC5
    if (officer_in_pool(local7)) goto L_8CD9;    // $8CCD
    if (local9) goto L_8CF0;    // $8CD1
L_8CD4:
L_8CD9:
    try_flee_or_capture(local7);    // $8CD5
    phi_val_8cdb = (local8 + 7);    // $8CDA
L_8CDB:
    local8 = phi_val_8cdb;    // $8CDB
    local7 = *(word*)(local8);    // $8CDE
    if (*(word*)(local8)) goto L_8CB8;    // $8CDF
    phi_ret_8cef = local5;    // $8CE3
    if (phi_ret_8cef) {    // $8CE3
    phi_ret_8cef = transfer_supplies_to_victor(local9, battle_attacker_officer());    // $8CEB
    }
L_8CEF:
    return phi_ret_8cef;    // $8CEF
L_8CF0:
    if (!(prefecture_has_room(local9))) goto L_8CD4;    // $8CF5
    if (!(roll_recruit_captive(local9, local7))) goto L_8CD9;    // $8CFE
    local5 = 1;    // $8D02
    goto L_8CD9;    // $8D03
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank12.asm sub $8D06
// $8D06 distribute_captives
// (body @ $8D0B)

word distribute_captives(word arg1) {
    local10 = (fp - 76);    // $8D0E
    phi_val_8d42 = list_walk_77ed(1);    // $8D14
    while (*(word*)(local11)) {    // $8D42
        if (officer_flag80(local11)) goto L_8D40;    // $8D1C
        if (officer_processed(local11)) goto L_8D40;    // $8D24
        if (officer_in_pool(*(word*)(fp - 78))) goto L_8D40;    // $8D2D
        if ((battle_attacker_officer() != *(word*)(fp - 78))) {    // $8D36
        *(word*)(local10) = *(word*)(fp - 78);    // $8D3C
        local10 = (local10 + 2);    // $8D3F
        }
L_8D40:
        phi_val_8d42 = (local11 + 7);    // $8D41
        local11 = phi_val_8d42;    // $8D42
        *(word*)(fp - 78) = *(word*)(local11);    // $8D45
    }
    *(word*)(local10) = 0;    // $8D4C
    sort_roster_by_men((fp - 76));    // $8D51
    *(word*)(fp - 80) = battle_attacker_officer();    // $8D58
    phi_val_8dc2 = (fp - 76);    // $8D5D
    while (*(word*)(local10)) {    // $8DC2
        *(word*)(fp - 78) = *(word*)(local10);    // $8D62
        switch (*(byte*)&arg1) {    // $8D67
            case 1: goto L_8D76;    // $8D67
            case 2: goto L_8DE0;    // $8D67
            case 3: goto L_8DE9;    // $8D67
            case 4: goto L_8E1E;    // $8D67
            default: goto L_8DC0;    // $8D67
        }    // $8D67
L_8D76:
        *(word*)(fp - 82) = ((*(byte*)((*(word*)(fp - 80) + 4)) * 24) + 0x733A);    // $8D81
        if (officer_battleworthy(*(word*)(fp - 78))) {    // $8D89
        if (roll_percent(((difficulty * 5) + 50))) {    // $8D98
        if (prefecture_has_room(*(word*)(fp - 82))) {    // $8DA1
        if ((battle_attacker_prefecture() != *(word*)(fp - 82))) {    // $8DAA
L_8DAD:
L_8DB5:
        relink_officer_to(*(word*)(fp - 82), *(word*)(fp - 78));    // $8DB1
L_8DC0:
        mark_officer_processed(officer_roster_node(*(word*)(fp - 78)));    // $8DBC
        phi_val_8dc2 = (local10 + 2);    // $8DC1
        local10 = phi_val_8dc2;    // $8DC2
        return *(word*)(local10);    // $8DC8
        }
        }
        }
        }
L_8DC9:
        phi_8dcf_0 = (difficulty * 6);    // $8DCE
L_8DCF:
        phi_val_8dd3 = roll_percent(phi_8dcf_0);    // $8DCF
L_8DD3:
        if (!(phi_val_8dd3)) goto L_8DE0;    // $8DD3
        capture_officer(1, *(word*)(fp - 78));    // $8DD9
        goto L_8DB5;    // $8DDD
L_8DE0:
        release_officer_to_pool(*(word*)(fp - 78));    // $8DE2
        goto L_8DC0;    // $8DE6
L_8DE9:
        *(word*)(fp - 82) = ((*(byte*)((*(word*)(fp - 80) + 4)) * 24) + 0x733A);    // $8DF4
        if (!(officer_battleworthy(*(word*)(fp - 78)))) goto L_8E1A;    // $8DFC
        if (!(roll_percent(50))) goto L_8E1A;    // $8E05
        if (!(prefecture_has_room(*(word*)(fp - 82)))) goto L_8E1A;    // $8E0E
        if ((battle_attacker_prefecture() != *(word*)(fp - 82))) goto L_8DAD;    // $8E17
L_8E1A:
        phi_8dcf_0 = 10;    // $8E1B
        goto L_8DCF;    // $8E1B
L_8E1E:
        phi_val_8dd3 = officer_can_flee(*(word*)(fp - 78));    // $8E24
        goto L_8DD3;    // $8E24
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank12.asm sub $8E27
// $8E27 recruit_captive_wanderer
// (body @ $8E2C)

word recruit_captive_wanderer(word arg1) {
    if ((!(((battle_result != 1) || (battle_result == 6))))) return mark_officer_processed(officer_roster_node(arg1));    // $8E39
    if (!(officer_can_flee(arg1))) return release_officer_to_pool(arg1);    // $8E4C
    *(byte*)(fp - 1) = classify_flee_target(battle_attacker_prefecture(), arg1);    // $8E5E
    if ((!((*(byte*)(fp - 1) != 255)))) return release_officer_to_pool(arg1);    // $8E68
    *(byte*)&local11 = ((unsigned)*(byte*)(fp - 1) / (unsigned)100);    // $8E77
    *(byte*)(fp - 1) = ((unsigned)*(byte*)(fp - 1) % (unsigned)100);    // $8E81
    if ((!(((unsigned)*(byte*)(fp - 1) < (unsigned)49)))) return release_officer_to_pool(arg1);    // $8E8A
    if ((*(byte*)&local11 == 1)) {    // $8E98
    }
L_8EB0:
    capture_officer(1, lowest_loyalty_officer(((*(byte*)(fp - 1) * 24) + 0x733A)));    // $8EAC
    relink_officer_to(((*(byte*)(fp - 1) * 24) + 0x733A), arg1);    // $8EBC
    return mark_officer_processed(officer_roster_node(arg1));    // $8ECA
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank12.asm sub $8ECB
// $8ECB recruit_captive_common
// (body @ $8ED0)

word recruit_captive_common(word arg1) {
    if ((!(((battle_result != 1) || (battle_result == 6))))) return mark_officer_processed(officer_roster_node(arg1));    // $8EDD
    if ((!(((unsigned)*(byte*)((arg1 + 5)) >= (unsigned)10)))) return release_officer_to_pool(arg1);    // $8EF0
    *(byte*)(fp - 1) = classify_flee_target(battle_attacker_prefecture(), arg1);    // $8F02
    if ((!((classify_flee_target(battle_attacker_prefecture(), arg1) != 255)))) return release_officer_to_pool(arg1);    // $8F09
    *(byte*)&local11 = ((unsigned)*(byte*)(fp - 1) / (unsigned)100);    // $8F18
    *(byte*)(fp - 1) = ((unsigned)*(byte*)(fp - 1) % (unsigned)100);    // $8F22
    if ((!(((unsigned)*(byte*)(fp - 1) < (unsigned)49)))) return release_officer_to_pool(arg1);    // $8F2B
    if ((*(byte*)&local11 == 1)) {    // $8F39
    }
L_8F51:
    capture_officer(1, lowest_loyalty_officer(((*(byte*)(fp - 1) * 24) + 0x733A)));    // $8F4D
    if (roll_percent(((difficulty * 5) + 75))) {    // $8F5D
    relink_officer_to(((*(byte*)(fp - 1) * 24) + 0x733A), arg1);    // $8F6C
    phi_ret_8f82 = mark_officer_processed(officer_roster_node(arg1));    // $8F7A
    } else {
    phi_ret_8f82 = release_officer_to_pool(arg1);    // $8F7E
    }
L_8F82:
    return phi_ret_8f82;    // $8F82
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank12.asm sub $8F83
// $8F83 process_defeated_leader
// (body @ $8F88)

word process_defeated_leader(void) {
    local10 = battle_attacker_officer();    // $8F8B
    local11 = officer_roster_node(local10);    // $8F91
    switch ((*(byte*)((local10 + 17)) & 63)) {    // $8F99
    case 0:
        if (officer_processed(local11)) goto L_8FBB;    // $8FAB
        if (officer_in_pool(local10)) goto L_8FBB;    // $8FB3
L_8FBB:
        recruit_captive_common(local10);    // $8FB7
        if (officer_in_pool(local10)) goto L_8FD9;    // $8FC0
        phi_8fc4_0 = 1;    // $8FC3
L_8FC4:
        distribute_captives(phi_8fc4_0);    // $8FC4
        phi_ret_8fd8 = transfer_supplies_to_victor(((*(byte*)((local10 + 4)) * 24) + 0x733A), local10);    // $8FD4
L_8FD8:
        return phi_ret_8fd8;    // $8FD8
L_8FD9:
        phi_8fda_0 = 2;    // $8FD9
L_8FDA:
        phi_ret_8fd8 = distribute_captives(phi_8fda_0);    // $8FDE
        goto L_8FD8;    // $8FDE
    case 3:
        if (officer_processed(local11)) goto L_8FF6;    // $8FE6
        if (officer_in_pool(local10)) goto L_8FF6;    // $8FEE
L_8FF6:
        recruit_captive_wanderer(local10);    // $8FF2
        if (officer_in_pool(local10)) goto L_9002;    // $8FFB
        phi_8fc4_0 = 3;    // $8FFF
        goto L_8FC4;    // $8FFF
L_9002:
        phi_8fda_0 = 4;    // $9003
        goto L_8FDA;    // $9003
    default:
        phi_ret_8fd8 = recruit_defeated_officers();    // $9009
        goto L_8FD8;    // $9009
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank12.asm sub $900C
// $900C dispatch_by_result
// (body @ $9011)

word dispatch_by_result(void) {
    switch (battle_result) {    // $9014
    case 3:
        phi_9026_0 = 15;    // $9025
L_9026:
        phi_ret_903e = rout_officers(phi_9026_0);    // $902A
        goto L_903E;    // $902A
    case 4:
    default:
L_902D:
        phi_9026_0 = 0;    // $902E
        goto L_9026;    // $902E
    case 5:
        phi_9026_0 = 10;    // $9032
        goto L_9026;    // $9032
    case 6:
        if (battle_winner) goto L_902D;    // $9038
    case 2:
        phi_ret_903e = process_defeated_leader();    // $903B
    }
L_903E:
    return phi_ret_903e;    // $903E
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank12.asm sub $903F
// $903F process_battle_result
// (body @ $9044)

word process_battle_result(void) {
    switch (battle_result) {    // $9047
    case 0:
    case 1:
        phi_ret_9060 = battle_winner;    // $9057
        if (phi_ret_9060) goto L_9060;    // $9057
L_905D:
        process_defeated_leader();    // $905A
        phi_ret_9060 = install_new_ruler();    // $905D
L_9060:
        return phi_ret_9060;    // $9060
    default:
        dispatch_by_result();    // $9061
        phi_ret_9060 = battle_winner;    // $9067
        if (phi_ret_9060) goto L_9060;    // $9067
        goto L_905D;    // $906A
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank12.asm sub $906D
// $906D draw_officer_result_line
// (body @ $9072)

word draw_officer_result_line(word arg1, word arg2) {
    switch (arg1) {    // $9073
    case 0:
        phi_val_9089 = 0xB561;    // $9086
L_9089:
        local11 = phi_val_9089;    // $9089
        memcpy_banked(1, 251, ((((unsigned)(arg2 - 0x6005) / (unsigned)18) * 24) + 0x8017), (fp - 5), 1);    // $90A3
        if (!((*(byte*)(fp - 5) & 128))) goto L_9105;    // $90AE
        phi_val_9108 = ((((get_char_field16(arg2) << 1) + rand_mod(2)) << 1) + local11);    // $90C2
        goto L_9108;    // $90C2
    case 1:
        phi_val_9089 = 0xB69F;    // $90C8
        goto L_9089;    // $90C8
    case 2:
        phi_val_9089 = 0xB810;    // $90CE
        goto L_9089;    // $90CE
    case 3:
        phi_val_9089 = 0xB961;    // $90D4
        goto L_9089;    // $90D4
    case 4:
        phi_val_9089 = 0xBA96;    // $90DA
        goto L_9089;    // $90DA
    case 5:
        phi_val_9089 = 0xB40A;    // $90E0
        goto L_9089;    // $90E0
    default:
        local11 = 0xBBEF;    // $90E6
        syscall_invoke_struct(8, 9, 7, 19, 6, msg_don_t_tie_me_up, msg_l_devote_mylife_to_charity, 248);    // $90F6
        return draw_format(mem_BC14, *(word*)(local11));    // $9104
L_9105:
        phi_val_9108 = (local11 + 20);    // $9106
L_9108:
        local10 = phi_val_9108;    // $9108
        syscall_invoke_struct(8, 9, 7, 19, 6, msg_don_t_tie_me_up, msg_l_devote_mylife_to_charity, 248);    // $9118
        return draw_format(mem_BC14, *(word*)(local10));    // $9126
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank12.asm sub $9127
// $9127 reassign_general
// (body @ $912C)

word reassign_general(word arg1, word arg2) {
    local10 = 0;    // $912D
    local8 = ((*(byte*)((arg2 + 3)) * 18) + 0x6005);    // $9138
    if (!(((*(byte*)((arg2 + 17)) & 63) == 4))) goto L_9149;    // $9142
    goto L_9156;    // $9146
L_9149:
    if (!(((*(byte*)((arg2 + 17)) & 63) == 1))) goto L_915B;    // $9152
L_9156:
L_915B:
    set_officer_type(arg2, 2);    // $9157
    get_prefecture_adjacency(arg1, &local3);    // $9167
    phi_val_91aa = &local3;    // $916E
    goto L_91AA;    // $916E
L_9171:
    local11 = ((*(byte*)(local7) * 24) + 0x733A);    // $917A
    local9 = *(word*)((local11 + 22));    // $917F
    if (!(local9)) goto L_91A8;    // $9181
    if (!(prefecture_has_room(local11))) goto L_91A8;    // $9189
    if ((local9 != local8)) goto L_9197;    // $918F
    local10 = local11;    // $9193
    goto L_91B4;    // $9194
L_9197:
    if (!((((*(byte*)((local9 + 3)) * 18) + 0x6005) == local8))) goto L_91A8;    // $91A3
    local10 = local11;    // $91A7
L_91A8:
    phi_val_91aa = (local7 + 1);    // $91A9
L_91AA:
    local7 = phi_val_91aa;    // $91AA
    if ((*(byte*)(local7) != 255)) goto L_9171;    // $91B1
L_91B4:
    if (!(local10)) goto L_91BF;    // $91B5
    return list_prepend_i0(local10, arg2);    // $91BE
L_91BF:
    return capture_officer(0, arg2);    // $91C5
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank12.asm sub $91C6
// $91C6 reassign_wanderer
// (body @ $91CB)

word reassign_wanderer(word arg1) {
    local9 = ((*(byte*)((arg1 + 3)) * 18) + 0x6005);    // $91D5
    *(byte*)&local11 = (*(byte*)((local9 + 17)) & 63);    // $91DD
    if ((!(((*(byte*)&local11 != 32) || (*(byte*)&local11 == 33))))) return capture_officer(0, arg1);    // $91EF
    if (!(!(*(word*)(((sub_C169(((unsigned)(local9 - 0x6005) / (unsigned)18)) << 1) + 0x7243))))) return list_prepend_i4(((*(byte*)((local9 + 4)) * 24) + 0x733A), arg1);    // $920C
    if (!((((unsigned)count_officers_in_city(local9) > (unsigned)0) || (*(byte*)((local9 + 4)) != 255)))) goto L_9284;    // $9231
    local10 = ((*(byte*)((local9 + 4)) * 24) + 0x733A);    // $923E
    if (!(!(prefecture_has_room(local10)))) return list_prepend_i0(local10, arg1);    // $9244
    local10 = best_room_own_prefecture(local9);    // $9253
    if (!(local10)) goto L_9267;    // $9255
    if (!(!(prefecture_has_room(local10)))) return list_prepend_i0(local10, arg1);    // $925D
    local10 = ((*(byte*)((local9 + 4)) * 24) + 0x733A);    // $9271
    capture_officer(1, lowest_loyalty_officer(local10));    // $9279
    return list_prepend_i0(local10, arg1);    // $9283
L_9284:
    return capture_officer(0, arg1);    // $928A
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank12.asm sub $928B
// $928B reassign_ruler
// (body @ $9290)

word reassign_ruler(word arg1, word arg2) {
    local8 = 0;    // $9291
    *(byte*)(fp - 3) = ((unsigned)(arg2 - 0x6005) / (unsigned)18);    // $929A
    *(byte*)&local10 = sub_C169(((unsigned)(arg2 - 0x6005) / (unsigned)18));    // $92AA
    local6 = 0;    // $92AE
    local7 = 0x733A;    // $92B2
    local11 = 0;    // $92B4
    do {    // $92B5
        if (*(word*)((local7 + 22))) {    // $92B9
        if ((*(byte*)((*(word*)((local7 + 22)) + 3)) == *(byte*)(fp - 3))) {    // $92C8
        if ((local7 != arg1)) {    // $92CE
        local9 = list_sum_field16(local7);    // $92D6
        if (((unsigned)local9 >= (unsigned)local8)) {    // $92DA
        local6 = local7;    // $92DE
        local8 = local9;    // $92E0
        }
        }
        }
        }
L_92E1:
        local11 = (local11 + 1);    // $92E3
        local7 = (local7 + 24);    // $92E8
    } while (((unsigned)local11 < (unsigned)49));    // $92EF
    if (local6) {    // $92F3
    if (prefecture_has_room(local6)) goto L_9309;    // $92FB
L_9309:
    capture_officer(1, lowest_loyalty_officer(local6));    // $9305
    list_prepend_i0(local6, arg2);    // $930B
    } else {
    arg2->field_14 = ((unsigned)arg2->field_14 / (unsigned)2);    // $9319
    list_prepend_i4(arg1, arg2);    // $931C
    *(word*)(((*(byte*)&local10 << 1) + 0x7243)) = 1;    // $932A
    *(word*)(((*(byte*)&local10 << 1) + 0x7259)) = 0;    // $9335
    *(byte*)((*(byte*)&local10 + 0x726F)) = 0;    // $933F
    local11 = 0;    // $9341
    do {    // $9342
        *(byte*)((((*(byte*)&local10 * 11) + local11) + 0x72C1)) = 0;    // $934F
        *(byte*)(((*(byte*)&local10 + (local11 * 11)) + 0x72C1)) = 0;    // $935F
        local11 = (local11 + 1);    // $9362
    } while (((unsigned)local11 < (unsigned)11));    // $9366
    }
L_9369:
    return ((unsigned)local11 < (unsigned)11);    // $9369
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank12.asm sub $936A
// $936A reassign_officer
// (body @ $936F)

word reassign_officer(word arg1, word arg2) {
    switch ((*(byte*)((arg2 + 17)) & 63)) {    // $9376
    case 0:
        return 0;    // $938E
    case 3:
L_9395:
        reassign_ruler(arg1, arg2);    // $9391
        return 1;    // $9396
    case 6:
    case 7:
        reassign_wanderer(arg2);    // $9398
        goto L_9395;    // $939C
    case 1:
    case 2:
    case 4:
    case 5:
    default:
        reassign_general(arg1, arg2);    // $93A1
        goto L_9395;    // $93A5
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank12.asm sub $93A8
// $93A8 capture_as_prisoner
// (body @ $93AD)

word capture_as_prisoner(word arg1, word arg2) {
    if (!((*(byte*)((arg2 + 17)) & 63))) goto L_93BF;    // $93B4
    if (prefecture_under35(arg1)) goto L_93C1;    // $93BC
L_93BF:
    return 0;    // $93C0
L_93C1:
    if (((*(byte*)((arg2 + 17)) & 63) == 3)) {    // $93CA
    battle_ui_arg = sub_C169(((unsigned)(arg2 - 0x6005) / (unsigned)18));    // $93DA
    sub_DD7F(0x7937, load_char_record(arg2));    // $93E6
    *(word*)(((battle_ui_arg << 1) + 0x727A)) = 0;    // $93F4
    *(byte*)((battle_ui_arg + 0x726F)) = 0;    // $93FE
    if (sub_matches_player2(arg2)) {    // $9404
    pending_event = 2;    // $9408
    captured_officer = arg2;    // $940C
    }
    }
L_940F:
    list_prepend_i2(arg1, arg2);    // $9411
    set_officer_type(arg2, 33);    // $9418
    *(byte*)((arg2 + 16)) = 0;    // $9421
    return 1;    // $9423
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank12.asm sub $9424
// $9424 recruit_stat_check
// (body @ $9429)

word recruit_stat_check(word arg1, word arg2) {
    local11 = (get_char_field23(arg1) * 5);    // $9430
    sub_word_saturating(&local11, arg2->field_14);    // $9439
    if ((!(((unsigned)20 > (unsigned)local11)))) return 0;    // $9441
    local8 = max_char_stat3(arg1);    // $944B
    local9 = get_char_stat(arg2, best_stat_index(arg1));    // $9457
    local10 = sub_E3BF((arg2->field_14 + 150));    // $9463
    local9 = (muldiv(local9, local10, 12) + 2);    // $946C
    sub_word_saturating(&local9, rand_mod(5));    // $9477
    if ((!(((unsigned)local9 >= (unsigned)local8)))) return 0;    // $947E
    return 1;    // $9484
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank12.asm sub $9485
// $9485 try_recruit_captive
// (body @ $948A)

word try_recruit_captive(word arg1, word arg2) {
    local9 = battle_loser_leader();    // $948D
    if (!(prefecture_has_room(arg1))) return 0;    // $9493
    local11 = (*(byte*)((arg2 + 17)) & 63);    // $949F
    if ((!((!(local11) || ((local11 != 3) || ((local11 == 6) || (local11 == 7))))))) return 0;    // $94B3
    local10 = ((((unsigned)(arg2 - 0x6005) / (unsigned)18) * 24) + 0x8004);    // $94C7
    memcpy_banked(1, 251, (local10 + 19), (fp - 7), 1);    // $94D5
    if ((*(byte*)((local9 + 17)) & 63)) goto L_94EF;    // $94E0
    if (!(*(byte*)(fp - 7) & 128)) return 0;    // $94EA
    if (!(recruit_stat_check(arg2, local9))) return 0;    // $94F5
    *(byte*)((arg2 + 3)) = ((unsigned)(local9 - 0x6005) / (unsigned)18);    // $9505
    set_loyalty_after_capture(arg2, local9);    // $9508
    list_prepend_i0(arg1, arg2);    // $950E
    if ((*(byte*)(((*(byte*)((local9 + 3)) * 18) + 0x6016)) & 63)) goto L_9527;    // $9520
    goto L_9528;    // $9524
L_9527:
L_9528:
    set_officer_type(arg2, 5);    // $9529
    mark_officer_processed(officer_roster_node(arg2));    // $9533
    return 1;    // $9538
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank12.asm sub $9539
// $9539 resolve_ai_loser_officer
// (body @ $953E)

word resolve_ai_loser_officer(word arg1) {
    if ((!(((*(byte*)((arg1 + 17)) & 63) != 3)))) return reassign_officer(battle_attacker_prefecture(), arg1);    // $9547
    if (((*(byte*)((arg1 + 17)) & 63) == 6)) goto L_9579;    // $955D
    if (((*(byte*)((arg1 + 17)) & 63) == 7)) goto L_9579;    // $9569
    if (!(!(try_recruit_captive(battle_attacker_prefecture(), arg1)))) return try_recruit_captive(battle_attacker_prefecture(), arg1);    // $9575
    if (!(!(roll_percent(1)))) return officer_defeated(arg1);    // $957E
    local9 = 0x015E;    // $958A
    local11 = 0;    // $958C
    do {    // $958D
        local9 = (local9 - get_char_stat(arg1, local11));    // $9596
        local11 = (local11 + 1);    // $9599
    } while (((unsigned)local11 < (unsigned)3));    // $959D
    local10 = min16(100, ((unsigned)local9 / (unsigned)5));    // $95AA
    if (!(roll_percent(local10))) goto L_95C0;    // $95B0
    if (!(!(capture_as_prisoner(battle_attacker_prefecture(), arg1)))) return capture_as_prisoner(battle_attacker_prefecture(), arg1);    // $95BC
    return reassign_officer(battle_attacker_prefecture(), arg1);    // $95C9
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank12.asm sub $95CA
// $95CA resolve_ai_loser_ruler
// (body @ $95CF)

word resolve_ai_loser_ruler(word arg1) {
    if (((*(byte*)((arg1 + 17)) & 63) != 3)) return reassign_officer(battle_attacker_prefecture(), arg1);    // $95D8
    local9 = sub_matches_player2(arg1);    // $95EA
    if ((*(byte*)((battle_loser_leader() + 17)) & 63)) goto L_9667;    // $95F4
    local11 = (((unsigned)*(byte*)((sub_C169(((unsigned)(arg1 - 0x6005) / (unsigned)18)) + 0x726F)) / (unsigned)10) + ((unsigned)arg1->field_14 / (unsigned)20));    // $9614
    if (local9) {    // $9616
    } else {
    }
L_9622:
    local11 = (local11 + 3);    // $9625
    local11 = min16(local11, 100);    // $962D
    local10 = (((unsigned)*(byte*)((sub_C169(((unsigned)(arg1 - 0x6005) / (unsigned)18)) + 0x726F)) / (unsigned)5) + ((unsigned)arg1->field_14 / (unsigned)20));    // $964B
    if (local9) {    // $964D
    } else {
    }
L_9659:
    local10 = (local10 + 8);    // $965C
    phi_val_968b = min16(local10, 100);    // $9664
    goto L_968B;    // $9664
L_9667:
    if (local9) {    // $9668
    phi_val_9674 = (difficulty * 5);    // $9670
    } else {
    phi_val_9674 = 5;    // $9673
    }
L_9674:
    local11 = phi_val_9674;    // $9674
    if (local9) {    // $967D
    } else {
    }
L_9689:
    phi_val_968b = (10 + ((unsigned)arg1->field_14 / (unsigned)20));    // $968A
L_968B:
    local10 = phi_val_968b;    // $968B
    if (!(!(roll_percent(local11)))) return officer_defeated(arg1);    // $9691
    if (!(roll_percent(local10))) goto L_96AF;    // $969F
    if (!(!(capture_as_prisoner(battle_attacker_prefecture(), arg1)))) return capture_as_prisoner(battle_attacker_prefecture(), arg1);    // $96AB
    return reassign_officer(battle_attacker_prefecture(), arg1);    // $96B8
    }
    }
    }
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank12.asm sub $96B9
// $96B9 process_ai_captives
// (body @ $96BE)

word process_ai_captives(void) {
    phi_val_96ec = 0x7A68;    // $96C1
    while (*(word*)(local10)) {    // $96EC
        local11 = *(word*)(local10);    // $96C6
        switch ((*(byte*)((local11 + 17)) & 63)) {    // $96CE
            case 3: goto L_96DB;    // $96CE
            case 0: goto L_96F3;    // $96CE
            default: goto L_96FB;    // $96CE
        }    // $96CE
L_96DB:
L_96E0:
        resolve_ai_loser_ruler(local11);    // $96DC
        mark_officer_processed(officer_roster_node(local11));    // $96E6
        phi_val_96ec = (local10 + 2);    // $96EB
        local10 = phi_val_96ec;    // $96EC
        return *(word*)(local10);    // $96F2
L_96F3:
        officer_defeated(local11);    // $96F4
        goto L_96E0;    // $96F8
L_96FB:
        resolve_ai_loser_officer(local11);    // $96FC
        goto L_96E0;    // $9700
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank12.asm sub $9703
// $9703 draw_left_portrait_box
// (body @ $9708)

word draw_left_portrait_box(void) {
    syscall_invoke_struct(7, 3, 18, 21, 6, 0, 0);    // $9711
    return syscall_invoke_struct(8, 8, 6, 21, 6, msg_seeing_you, 0, 248);    // $9726
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank12.asm sub $9727
// $9727 draw_right_portrait_box
// (body @ $972C)

word draw_right_portrait_box(void) {
    syscall_invoke_struct(7, 8, 6, 21, 6, 0, 0);    // $9734
    return syscall_invoke_struct(8, 3, 18, 21, 6, 0xBA92, 0, 248);    // $974A
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank12.asm sub $974B
// $974B type_result_message
// (body @ $9750)

word type_result_message(word arg1, word arg2) {
    if ((arg1 == 5)) {    // $9753
    sub_DD7F((fp - 56), msg_i_do_and_i);    // $975D
    sub_DDA6((fp - 56), load_char_record(arg2));    // $976B
    sub_DDA6((fp - 56), msg_judge_you_guilty);    // $9776
    phi_val_9787 = (fp - 56);    // $977D
    } else {
    phi_val_9787 = *(word*)(((arg1 << 1) + 0xBC2E));    // $9786
    }
L_9787:
    local10 = phi_val_9787;    // $9787
    local11 = sub_DDDA(phi_val_9787);    // $978D
    render_text(*(word*)(((arg1 << 1) + 0xBC22)));    // $9796
    *(byte*)(fp - 5) = 0;    // $979B
    while ((local11 + 1)) {    // $97B6
        wait_frames_x9(1);    // $97A2
        *(byte*)&local9 = *(byte*)(local10);    // $97A8
        render_text(&local9);    // $97AF
        local10 = (local10 + 1);    // $97B5
        local11 = (local11 - 1);    // $97B8
    }
    return (local11 + 1);    // $97BD
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank12.asm sub $97BE
// $97BE play_capture_cutscene
// (body @ $97C3)

word play_capture_cutscene(word arg1, word arg2) {
    local11 = 20;    // $97C5
    draw_result_screen_lose();    // $97C6
    memmove(palette_buf, (fp - 38), 32);    // $97D2
    draw_char_map_cell(3, 6, arg2);    // $97E0
    syscall_invoke_struct(24, 3, 6, 5, 6, 0, (fp - 68), syscall_invoke_struct(4, 2));    // $97F6
    *(word*)(fp - 70) = 0;    // $97FB
    do {    // $97FD
        if ((*(byte*)((*(word*)(fp - 70) + (fp - 68))) & 192)) {    // $980A
        *(byte*)((*(word*)(fp - 70) + (fp - 68))) = (*(byte*)((*(word*)(fp - 70) + (fp - 68))) & 63);    // $981B
        *(byte*)((*(word*)(fp - 70) + (fp - 68))) = (*(byte*)((*(word*)(fp - 70) + (fp - 68))) | 192);    // $982B
        }
L_982C:
        *(word*)(fp - 70) = (*(word*)(fp - 70) + 1);    // $982F
    } while ((*(word*)(fp - 70) < 30));    // $9836
    syscall_invoke_struct(8, 3, 6, 5, 6, 0, (fp - 68), syscall_invoke_struct(4, 2));    // $984A
    memmove(0x79EA, &local9, 4);    // $9856
    memmove(&local9, 0x79F2, 4);    // $9862
    fade_in();    // $9866
    wait_frames_x9(5);    // $986A
    draw_left_portrait_box();    // $986E
    type_result_message(0, arg2);    // $9873
    wait_frames_x9(local11);    // $9878
    draw_char_map_cell(24, 18, arg1);    // $9888
    draw_right_portrait_box();    // $988C
    type_result_message(1, arg2);    // $9891
    wait_frames_x9(local11);    // $9896
    draw_left_portrait_box();    // $989A
    type_result_message(2, arg2);    // $989F
    wait_frames_x9(local11);    // $98A4
    draw_right_portrait_box();    // $98A8
    type_result_message(3, arg2);    // $98AD
    wait_frames_x9(local11);    // $98B2
    draw_left_portrait_box();    // $98B6
    type_result_message(4, arg2);    // $98BB
    wait_frames_x9(20);    // $98C1
    *(word*)(fp - 70) = 0;    // $98C6
    do {    // $98C8
        draw_char_map_cell((24 - *(word*)(fp - 70)), 18, arg1);    // $98D8
        syscall_invoke_struct(7, (29 - *(word*)(fp - 70)), 18, 1, 6, 0, 0);    // $98E9
        *(word*)(fp - 70) = (*(word*)(fp - 70) + 1);    // $98F0
    } while ((*(word*)(fp - 70) < 13));    // $98F6
    syscall_invoke_struct(7, 8, 6, 21, 6, 0, 0);    // $9901
    wait_frames_x9(10);    // $9906
    syscall_invoke_struct(24, 12, 18, 5, 6, 0, (fp - 68), syscall_invoke_struct(4, 2));    // $991D
    *(word*)(fp - 70) = 0;    // $9922
    do {    // $9924
        *(byte*)((*(word*)(fp - 70) + (fp - 68))) = (*(byte*)((*(word*)(fp - 70) + (fp - 68))) & 63);    // $9932
        *(byte*)((*(word*)(fp - 70) + (fp - 68))) = (*(byte*)((*(word*)(fp - 70) + (fp - 68))) | 64);    // $9941
        *(word*)(fp - 70) = (*(word*)(fp - 70) + 1);    // $9945
    } while ((*(word*)(fp - 70) < 30));    // $994C
    memmove(0xBD69, 0x79EA, 4);    // $9956
    syscall_invoke_struct(8, 12, 18, 5, 6, 0, (fp - 68), syscall_invoke_struct(4, 2));    // $996C
    load_palette(palette_buf);    // $9973
    wait_frames_x9(20);    // $9979
    syscall_invoke_struct(7, 3, 18, 26, 6, 0, 0);    // $9986
    wait_frames_x9(20);    // $998C
    draw_left_portrait_box();    // $9990
    type_result_message(5, arg2);    // $9995
    wait_frames_x9(local11);    // $999A
    set_sound_param(0);    // $999F
    return memmove((fp - 38), palette_buf, 32);    // $99B0
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank12.asm sub $99B1
// $99B1 player_capture_menu
// (body @ $99B6)

word player_capture_menu(void) {
    local7 = battle_loser_leader();    // $99B9
    local5 = battle_attacker_prefecture();    // $99BD
    local6 = 0x7A68;    // $99C1
    *(byte*)(fp - 15) = 0;    // $99C3
    goto L_99D6;    // $99C6
L_99C9:
    local6 = (local6 + 2);    // $99CB
    *(byte*)(fp - 15) = (*(byte*)(fp - 15) + 1);    // $99D2
L_99D6:
    if (*(word*)(local6)) goto L_99C9;    // $99D8
    if (!(*(byte*)(fp - 15))) return *(byte*)(fp - 15);    // $99DE
    if (audio_is_playing()) goto L_99E2;    // $99E5
    play_music_if_enabled(14);    // $99E9
    set_sound_param(1);    // $99EE
    *(byte*)&local4 = (sub_DDDA(load_char_record(battle_loser_leader())) + 9);    // $9A00
    local8 = 0x6005;    // $9A06
    if (officer_in_pool(local8)) {    // $9A0C
    play_capture_cutscene(local8, local7);    // $9A11
    phi_val_9a2f = 0x7A68;    // $9A18
    goto L_9A2F;    // $9A18
L_9A1B:
    local8 = *(word*)(local6);    // $9A1D
    officer_defeated(local8);    // $9A1F
    mark_officer_processed(officer_roster_node(local8));    // $9A29
    phi_val_9a2f = (local6 + 2);    // $9A2E
L_9A2F:
    local6 = phi_val_9a2f;    // $9A2F
    if (*(word*)(local6)) goto L_9A1B;    // $9A32
L_9A35:
    if (audio_is_playing()) goto L_9A35;    // $9A38
    return audio_is_playing();    // $9A3B
    }
L_9A3C:
    syscall_invoke_struct(7, 3, 15, 26, 11, 0, 0);    // $9A44
    set_result_cursor(0, *(byte*)&local4);    // $9A4D
    draw_format(msg_brother_bd6d, load_char_record(local7));    // $9A5A
    set_result_cursor(1, 13);    // $9A60
    render_text(msg_we_have_taken);    // $9A67
    if ((*(byte*)(fp - 15) == 1)) {    // $9A70
    } else {
    }
L_9A87:
    set_result_cursor(2, (((unsigned)*(byte*)(fp - 15) < (unsigned)10) ? 18 : 19));    // $9A89
    draw_format(msg_prisoner, *(byte*)(fp - 15), (((unsigned)*(byte*)(fp - 15) < (unsigned)2) ? msg_hero : msg_heroes));    // $9AA6
    render_text(msg_recruit_3_exile);    // $9AAD
    render_text(msg_imprison_4_execute);    // $9AB4
    phi_val_9bb2 = 0x7A68;    // $9ABB
    goto L_9BB2;    // $9ABB
L_9ABE:
    local11 = 0;    // $9ABF
    local10 = 0;    // $9AC1
    local8 = *(word*)(local6);    // $9AC4
    syscall_invoke_struct(7, 2, 5, 28, 9, 0, 0);    // $9ACD
    draw_char_map_cell(4, 7, local8);    // $9ADB
    draw_officer_result_line(5, local8);    // $9AE1
    sub_DD7F((fp - 54), msg_do_what_with);    // $9AEC
    sub_DDA6((fp - 54), load_char_record(local8));    // $9AFA
L_9B09:
    sub_DDA6((fp - 54), 0xBDE7);    // $9B05
    syscall_invoke_struct(7, 3, 23, 26, 3, 0, 0);    // $9B12
L_9B21:
    draw_format(0xBDEA, (fp - 54));    // $9B1D
    local9 = grid_select(4, 5, 19, 12, 2, 2);    // $9B33
    if ((grid_select(4, 5, 19, 12, 2, 2) == 1)) goto L_9B21;    // $9B37
    syscall_invoke_struct(7, 3, 23, 26, 3, 0, 0);    // $9B43
    syscall_invoke_struct(7, 9, 7, 19, 6, 0, 0);    // $9B4F
    set_cursor_xy(4, 23);    // $9B56
    switch (local9) {    // $9B5B
        case 1: goto L_9B6A;    // $9B5B
        case 2: goto L_9BB9;    // $9B5B
        case 3: goto L_9BE8;    // $9B5B
        case 4: goto L_9C01;    // $9B5B
        default: goto L_9BA2;    // $9B5B
    }    // $9B5B
L_9B6A:
    if (local11) goto L_9B75;    // $9B6B
    local10 = try_recruit_captive(local5, local8);    // $9B74
L_9B75:
    if ((local10 == 1)) {    // $9B78
    phi_9b9c_0 = 0;    // $9B8A
    phi_9b9c_1 = local8;    // $9B8A
    draw_format(msg_s_hasjoined_your_band, load_char_record(local8));    // $9B84
    } else {
    phi_9b9c_0 = 1;    // $9B9B
    phi_9b9c_1 = local8;    // $9B9B
    }
L_9B9C:
    draw_format(msg_s_hasno_desire_to_join, load_char_record(local8));    // $9B96
    draw_officer_result_line(phi_9b9c_0, phi_9b9c_1);    // $9B9C
    local11 = 1;    // $9BA1
L_9BA2:
    if (!(local10)) goto L_9B09;    // $9BA3
    mark_officer_processed(officer_roster_node(local8));    // $9BAC
    phi_val_9bb2 = (local6 + 2);    // $9BB1
L_9BB2:
    local6 = phi_val_9bb2;    // $9BB2
    if (*(word*)(local6)) goto L_9ABE;    // $9BB5
    return *(word*)(local6);    // $9BB8
L_9BB9:
    local10 = capture_as_prisoner(local5, local8);    // $9BBF
    if ((local10 != 1)) goto L_9BDC;    // $9BC3
    phi_9bd5_0 = 2;    // $9BD4
    phi_9bd5_1 = local8;    // $9BD4
L_9BD5:
    draw_format(msg_s_hasbecome_a_prisoner, load_char_record(local8));    // $9BCF
    draw_officer_result_line(phi_9bd5_0, phi_9bd5_1);    // $9BD5
    goto L_9BA2;    // $9BD9
L_9BDC:
    phi_9bd5_0 = 6;    // $9BE5
    phi_9bd5_1 = local8;    // $9BE5
    draw_format(msg_you_can_t_take_anymoreprisoners);    // $9BDF
    goto L_9BD5;    // $9BE5
L_9BE8:
    local10 = reassign_officer(local5, local8);    // $9BEE
    phi_9bd5_0 = 3;    // $9BFE
    phi_9bd5_1 = local8;    // $9BFE
    draw_format(msg_s_hasbeen_exiled, load_char_record(local8));    // $9BF8
    goto L_9BD5;    // $9BFE
L_9C01:
    local10 = officer_defeated(local8);    // $9C06
    phi_9bd5_0 = 4;    // $9C10
    phi_9bd5_1 = local8;    // $9C10
    render_text(msg_it_is_done);    // $9C0A
    goto L_9BD5;    // $9C10
    }
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank12.asm sub $9C13
// $9C13 process_captives
// (body @ $9C18)

word process_captives(void) {
    sort_pool_by_rank();    // $9C18
    if (sub_matches_player2(battle_loser_leader())) {    // $9C23
    phi_ret_9c2f = player_capture_menu();    // $9C29
    } else {
    phi_ret_9c2f = process_ai_captives();    // $9C2C
    }
L_9C2F:
    return phi_ret_9c2f;    // $9C2F
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank12.asm sub $9C30
// $9C30 adjust_stats_postbattle
// (body @ $9C35)

word adjust_stats_postbattle(word arg1) {
    local8 = (battle_result == 6);    // $9C3A
    local7 = (!(battle_result) || (battle_result == 1));    // $9C4E
    local9 = (arg1 + 15);    // $9C51
    local10 = 0;    // $9C53
    do {    // $9C54
        local6 = (local10 == 0);    // $9C57
        if (local8) {    // $9C59
        phi_val_9caa = rand_mod(3);    // $9C61
        } else {
        if (!(local7)) goto L_9C84;    // $9C65
        phi_val_9c92 = muldiv(*(byte*)(local9), ((unsigned)battle_turn / (unsigned)3), (local6 ? 60 : 45));    // $9C81
        goto L_9C92;    // $9C81
L_9C84:
        phi_val_9c92 = ((unsigned)*(byte*)(local9) / (unsigned)(local6 ? 13 : 10));    // $9C91
L_9C92:
        local11 = phi_val_9c92;    // $9C92
        phi_val_9caa = (local11 + rand_mod((((unsigned)*(byte*)(local9) / (unsigned)(local6 ? 15 : 13)) + 2)));    // $9CA9
        }
L_9CAA:
        local11 = phi_val_9caa;    // $9CAA
        sub_byte_saturating(local9, min16(local11, 100));    // $9CB4
        local10 = (local10 + 1);    // $9CBA
        local9 = (local9 + 1);    // $9CBE
    } while (((unsigned)local10 < (unsigned)3));    // $9CC3
    return ((unsigned)local10 < (unsigned)3);    // $9CC6
        }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank12.asm sub $9CC7
// $9CC7 finalize_prefecture_econ
// (body @ $9CCC)

word finalize_prefecture_econ(void) {
    local11 = battle_attacker_prefecture();    // $9CCF
    adjust_stats_postbattle(local11);    // $9CD1
    if (battle_winner) goto L_9CF5;    // $9CD8
    *(byte*)((local11 + 21)) = (*(byte*)((local11 + 21)) & 248);    // $9CE5
    *(byte*)((((unsigned)(local11 - 0x733A) / (unsigned)24) + 0x7290)) = 0;    // $9CF4
L_9CF5:
    local10 = list77df_elem(0);    // $9CFA
    local9 = list77df_elem(1);    // $9D00
    *(word*)((local11 + 8)) = min16((*(word*)((local10 + 5)) + *(word*)((local9 + 5))), 0x270F);    // $9D15
    return min16((*(word*)((local10 + 5)) + *(word*)((local9 + 5))), 0x270F);    // $9D16
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank12.asm sub $9D17
// $9D17 place_captured_general
// (body @ $9D1C)

word place_captured_general(word arg1) {
    local11 = find_adjacent_enemy_pref(arg1);    // $9D21
    if (!(local11)) goto L_9D35;    // $9D23
    if (!(!(prefecture_has_room(local11)))) return list_prepend_i0(local11, arg1);    // $9D2B
    local11 = strongest_neighbor_with_room(battle_attacker_prefecture(), arg1);    // $9D3E
    if (!(!(local11))) return list_prepend_i0(local11, arg1);    // $9D40
    return capture_officer(0, arg1);    // $9D50
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank12.asm sub $9D51
// $9D51 place_captured_wanderer
// (body @ $9D56)

word place_captured_wanderer(word arg1) {
    *(word*)(fp - 3) = ((*(byte*)((arg1 + 3)) * 18) + 0x6005);    // $9D60
    *(byte*)(fp - 1) = (*(byte*)((*(word*)(fp - 3) + 17)) & 63);    // $9D6A
    if (!(((*(byte*)(fp - 1) == 32) || (*(byte*)(fp - 1) == 33)))) goto L_9D86;    // $9D7C
    return capture_officer(0, arg1);    // $9D85
L_9D86:
    if (!((*(word*)(((sub_C169(((unsigned)(*(word*)(fp - 3) - 0x6005) / (unsigned)18)) << 1) + 0x7243)) == 1))) goto L_9DB1;    // $9D9C
    return list_prepend_i4(((*(byte*)((*(word*)(fp - 3) + 4)) * 24) + 0x733A), arg1);    // $9DB0
L_9DB1:
    *(word*)(fp - 9) = battle_attacker_prefecture();    // $9DB4
    *(word*)(fp - 5) = find_adjacent_enemy_pref(arg1);    // $9DBB
    if (!(*(word*)(fp - 5))) goto L_9DD3;    // $9DBF
    if (!(prefecture_has_room(*(word*)(fp - 5)))) goto L_9DD3;    // $9DC8
    return list_prepend_i0(*(word*)(fp - 5), arg1);    // $9DD2
L_9DD3:
    *(word*)(fp - 7) = strongest_neighbor_with_room(*(word*)(fp - 9), arg1);    // $9DDA
    if (!(*(word*)(fp - 7))) goto L_9DE9;    // $9DDE
    return list_prepend_i0(*(word*)(fp - 7), arg1);    // $9DE8
L_9DE9:
    if (!(*(word*)(fp - 5))) goto L_9DF7;    // $9DEB
    return capture_to_prefecture(0, *(word*)(fp - 5), arg1);    // $9DF6
L_9DF7:
    *(word*)(fp - 5) = strongest_serving_neighbor(*(word*)(fp - 9), arg1);    // $9DFE
    if (!(*(word*)(fp - 5))) goto L_9E0E;    // $9E02
    return capture_to_prefecture(0, *(word*)(fp - 5), arg1);    // $9E0D
L_9E0E:
    *(word*)(fp - 5) = best_empty_neighbor(*(word*)(fp - 9));    // $9E14
    if (!(*(word*)(fp - 5))) goto L_9E23;    // $9E18
    return list_prepend_i0(*(word*)(fp - 5), arg1);    // $9E22
L_9E23:
    return capture_officer(0, arg1);    // $9E29
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank12.asm sub $9E2A
// $9E2A place_captured_officer
// (body @ $9E2F)

word place_captured_officer(word arg1) {
    switch ((*(byte*)((arg1 + 17)) & 63)) {    // $9E36
    case 6:
    case 7:
        phi_ret_9e48 = place_captured_wanderer(arg1);    // $9E44
L_9E48:
        return phi_ret_9e48;    // $9E48
    default:
        phi_ret_9e48 = place_captured_general(arg1);    // $9E4E
        goto L_9E48;    // $9E4E
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank12.asm sub $9E51
// $9E51 process_defeated_side
// (body @ $9E56)

word process_defeated_side(void) {
    phi_val_9e6d = list_walk_77ed(0);    // $9E5B
    while (*(word*)(local11)) {    // $9E6D
        if (officer_processed(local11)) goto L_9E6B;    // $9E63
L_9E6B:
        mark_officer_processed(local11);    // $9E67
        phi_val_9e6d = (local11 + 7);    // $9E6C
        local11 = phi_val_9e6d;    // $9E6D
        local10 = *(word*)(local11);    // $9E70
    }
    phi_val_9e99 = list_walk_77ed(1);    // $9E79
    while (*(word*)(local11)) {    // $9E99
        if ((!(officer_processed(local11)) || ((unsigned)*(byte*)((local10 + 4)) >= (unsigned)49))) {    // $9E8A
        place_captured_officer(local10);    // $9E8E
        }
L_9E97:
        mark_officer_processed(local11);    // $9E93
        phi_val_9e99 = (local11 + 7);    // $9E98
        local11 = phi_val_9e99;    // $9E99
        local10 = *(word*)(local11);    // $9E9C
    }
    return *(word*)(local11);    // $9EA0
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank12.asm sub $9EA1
// $9EA1 place_defeated_general
// (body @ $9EA6)

word place_defeated_general(word arg1) {
    *(word*)(fp - 3) = ((*(byte*)((arg1 + 3)) * 18) + 0x6005);    // $9EB0
    *(byte*)(fp - 1) = (*(byte*)((*(word*)(fp - 3) + 17)) & 63);    // $9EBA
    if (!(((*(byte*)(fp - 1) == 32) || (*(byte*)(fp - 1) == 33)))) goto L_9ED6;    // $9ECC
    return capture_officer(0, arg1);    // $9ED5
L_9ED6:
    if (!((*(word*)(((sub_C169(((unsigned)(*(word*)(fp - 3) - 0x6005) / (unsigned)18)) << 1) + 0x7243)) == 1))) goto L_9EF6;    // $9EEC
    return capture_officer(0, arg1);    // $9EF5
L_9EF6:
    *(word*)(fp - 9) = battle_attacker_prefecture();    // $9EF9
    *(word*)(fp - 5) = battle_defender_prefecture();    // $9EFE
    if (!((battle_defender_prefecture() != *(word*)(fp - 9)))) goto L_9F19;    // $9F03
    if (!(officer_serves_prefecture(*(word*)(fp - 5), *(word*)(fp - 3)))) goto L_9F19;    // $9F0E
    return list_prepend_i0(*(word*)(fp - 5), arg1);    // $9F18
L_9F19:
    *(word*)(fp - 5) = find_adjacent_enemy_pref(arg1);    // $9F1E
    if (!(*(word*)(fp - 5))) goto L_9F36;    // $9F22
    if (!(prefecture_has_room(*(word*)(fp - 5)))) goto L_9F36;    // $9F2B
    return list_prepend_i0(*(word*)(fp - 5), arg1);    // $9F35
L_9F36:
    *(word*)(fp - 7) = strongest_neighbor_with_room(*(word*)(fp - 9), arg1);    // $9F3D
    if (!(*(word*)(fp - 7))) goto L_9F4C;    // $9F41
    return list_prepend_i0(*(word*)(fp - 7), arg1);    // $9F4B
L_9F4C:
    return capture_officer(0, arg1);    // $9F52
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank12.asm sub $9F53
// $9F53 place_defeated_wanderer
// (body @ $9F58)

word place_defeated_wanderer(word arg1) {
    *(word*)(fp - 3) = ((*(byte*)((arg1 + 3)) * 18) + 0x6005);    // $9F62
    *(byte*)(fp - 1) = (*(byte*)((*(word*)(fp - 3) + 17)) & 63);    // $9F6C
    if ((!(((*(byte*)(fp - 1) != 32) || (*(byte*)(fp - 1) == 33))))) return capture_officer(0, arg1);    // $9F7E
    *(word*)(fp - 9) = battle_attacker_prefecture();    // $9F8B
    if (!(!(*(word*)(((sub_C169(((unsigned)(*(word*)(fp - 3) - 0x6005) / (unsigned)18)) << 1) + 0x7243))))) return list_prepend_i4(((*(byte*)((*(word*)(fp - 3) + 4)) * 24) + 0x733A), arg1);    // $9FA1
    *(word*)(fp - 5) = battle_defender_prefecture();    // $9FB9
    if (!((battle_defender_prefecture() != *(word*)(fp - 9)))) goto L_9FD4;    // $9FBE
    if (!(!(officer_serves_prefecture(*(word*)(fp - 5), *(word*)(fp - 3))))) return list_prepend_i0(*(word*)(fp - 5), arg1);    // $9FC9
    *(word*)(fp - 5) = find_adjacent_enemy_pref(arg1);    // $9FD9
    if (!(*(word*)(fp - 5))) goto L_9FF1;    // $9FDD
    if (!(!(prefecture_has_room(*(word*)(fp - 5))))) return list_prepend_i0(*(word*)(fp - 5), arg1);    // $9FE6
    *(word*)(fp - 7) = strongest_neighbor_with_room(*(word*)(fp - 9), arg1);    // $9FF8
    if (!(*(word*)(fp - 7))) goto L_A007;    // $9FFC
}
