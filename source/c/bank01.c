// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank01.asm sub $8003
// $8003 pre_command_refresh
// (body @ $8008)

word pre_command_refresh(void) {
    phi_ret_8043 = status_active;    // $800B
    if (phi_ret_8043) goto L_8043;    // $800B
    phi_ret_8043 = (pending_event != 4);    // $8013
    if (phi_ret_8043) {    // $8013
    fade_out();    // $8016
    if (msgbox_overlay_active) {    // $801C
    msgbox_overlay_active = 0;    // $8020
    set_sprite_vram_ptr(saved_sprite_handle);    // $802D
    }
L_8038:
    syscall_invoke_struct(1, 0, 1);    // $8034
    phi_ret_8043 = refresh_screen();    // $803F
    }
L_8043:
    return phi_ret_8043;    // $8043
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank01.asm sub $8044
// $8044 run_prefecture_ai
// (body @ $8049)

word run_prefecture_ai(word arg1) {
    local9 = ((*(byte*)((arg1 + 4)) * 24) + 0x733A);    // $8053
    cur_officer_count = build_officer_list(local9, battle_ui_arg, officer_next4);    // $805F
    cur_officer_count = (cur_officer_count - count_recruited_in_list(battle_ui_arg));    // $806E
    local11 = 0x7A64;    // $8074
    cur_men_total = 0;    // $8076
    phi_val_808f = 0;    // $807A
    while (((unsigned)local10 < (unsigned)cur_officer_count)) {    // $808F
        cur_men_total = (cur_men_total + *(byte*)((*(word*)(local11) + 16)));    // $8087
        local11 = (local11 + 2);    // $808C
        phi_val_808f = (local10 + 1);    // $808E
        local10 = phi_val_808f;    // $808F
    }
    if (found_new_prefecture(local9, arg1)) goto L_80AF;    // $80A0
    if (annex_or_scatter(local9, arg1)) goto L_80AF;    // $80A9
L_80AF:
    raise_all_loyalty();    // $80AC
    recruit_flag = 0;    // $80B0
    return 0;    // $80B3
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank01.asm sub $80B4
// $80B4 count_active_rulers
// (body @ $80B9)

word count_active_rulers(void) {
    local11 = 0x7243;    // $80BC
    local9 = 0;    // $80BE
    local10 = 11;    // $80C0
    do {    // $80C1
        local11 = (local11 + 2);    // $80C3
        if (*(word*)((local11 + -2))) {    // $80C7
        local9 = (local9 + 1);    // $80CC
        }
L_80CD:
        local10 = (local10 - 1);    // $80CF
    } while (local10);    // $80D1
    return local9;    // $80D5
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank01.asm sub $80D6
// $80D6 run_ruler_turns
// (body @ $80DB)

word run_ruler_turns(word arg1) {
    local8 = arg1;    // $80DC
    local11 = 0x7243;    // $80E0
    local10 = 0;    // $80E2
L_80E3:
    suppress_recruit_flag = 0;    // $80E4
    if (!(*(word*)(local11))) goto L_8157;    // $80E9
    local9 = ((*(byte*)((local10 + 0x7238)) * 18) + 0x6005);    // $80F9
    recruit_flag = local9;    // $80FB
    cur_prefecture = ((*(byte*)((local9 + 4)) * 24) + 0x733A);    // $8108
    draw_format(msg_s_stturn_in_exilet, load_char_record(local9));    // $8114
    if (local8) {    // $8119
    clear_nametable();    // $811C
    local8 = resume_flag;    // $8122
    }
L_8123:
    if (sub_matches_player2(local9)) {    // $8128
    run_prefecture_menu(local9);    // $812C
    } else {
    }
L_8138:
    run_prefecture_ai(local9);    // $8134
    if (pending_event) {    // $813B
    os_run_mode(3);    // $813F
    if (pending_event) goto L_814C;    // $8146
    }
L_814C:
    play_scenario_music();    // $8149
    if ((pending_event == 5)) goto L_8163;    // $8151
L_8157:
    pre_command_refresh();    // $8154
    local11 = (local11 + 2);    // $8159
    local10 = (local10 + 1);    // $815C
    if (((unsigned)local10 < (unsigned)11)) goto L_80E3;    // $8160
L_8163:
    return ((unsigned)local10 < (unsigned)11);    // $8163
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank01.asm sub $8164
// $8164 clear_empty_pref_stats
// (body @ $8169)

word clear_empty_pref_stats(word arg1) {
    phi_ret_8182 = arg1->subordinate;    // $816D
    if (phi_ret_8182) goto L_8182;    // $816D
    *(byte*)((arg1 + 19)) = 0;    // $8175
    *(byte*)((arg1 + 20)) = 0;    // $817B
    *(byte*)((arg1 + 18)) = 0;    // $8181
    phi_ret_8182 = 0;    // $8181
L_8182:
    return phi_ret_8182;    // $8182
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank01.asm sub $8183
// $8183 is_ruler_or_wanderer
// (body @ $8188)

word is_ruler_or_wanderer(word arg1) {
    return (((*(byte*)((arg1 + 17)) & 63) == 3) || (((*(byte*)((arg1 + 17)) & 63) == 6) || ((*(byte*)((arg1 + 17)) & 63) == 7)));    // $81B1
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank01.asm sub $81B2
// $81B2 player_controls_leader
// (body @ $81B7)

word player_controls_leader(void) {
    local11 = 0;    // $81B8
    do {    // $81B9
        local10 = *(word*)(((local11 * 7) + 0x77E2));    // $81C1
        if (!(sub_matches_player2(local10))) goto L_81D4;    // $81C7
        if (!(!(is_ruler_or_wanderer(local10)))) return 1;    // $81CF
        local11 = (local11 + 1);    // $81D6
    } while (((unsigned)local11 < (unsigned)2));    // $81DA
    return 0;    // $81DE
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank01.asm sub $81DF
// $81DF run_world_turn
// (body @ $81E4)

word run_world_turn(void) {
    msgbox_overlay_active = 0;    // $81E5
    local10 = resume_flag;    // $81EB
    if (resume_flag) goto L_81F9;    // $81EF
    world_turn_idx = 0;    // $81F3
    goto L_81FD;    // $81F6
L_81F9:
    resume_flag = 0;    // $81FA
L_81FD:
    msgbox_de5c();    // $81FD
    goto L_82D1;    // $8200
L_8203:
    suppress_recruit_flag = 0;    // $8204
    local11 = ((*(byte*)((world_turn_idx + 0x7200)) * 24) + 0x733A);    // $8216
    cur_prefecture = ((*(byte*)((world_turn_idx + 0x7200)) * 24) + 0x733A);    // $8217
    draw_format_2x(msg_rotation, (world_turn_idx + 1));    // $8222
    if (!(local10)) goto L_8231;    // $8227
    clear_nametable();    // $822A
    local10 = resume_flag;    // $8230
L_8231:
    recruit_flag = 0;    // $8232
    *(byte*)(fp - 5) = (*(byte*)((*(word*)((local11 + 22)) + 17)) & 63);    // $823F
    if (!(sub_matches_player(local11))) goto L_826D;    // $8247
    if (!(((*(byte*)(fp - 5) == 3) || ((*(byte*)(fp - 5) == 6) || (*(byte*)(fp - 5) == 7))))) goto L_826D;    // $825F
    run_ruler_menu(local11);    // $8263
    msgbox_de4c();    // $8267
    goto L_8273;    // $826A
L_826D:
L_8273:
    set_command_and_run(23);    // $826F
    if ((pending_event != 1)) goto L_82A5;    // $8278
    if (!(set_command_and_run(21))) goto L_829C;    // $8281
    if (!(player_controls_leader())) goto L_8290;    // $8287
L_828A:
    enter_battle_mode();    // $828A
    goto L_829F;    // $828D
L_8290:
    if (!(slots7231_any_active())) goto L_828A;    // $8293
L_829C:
    set_command_and_run(22);    // $8298
L_829F:
    goto_mode5();    // $829C
    cur_command = 255;    // $82A2
L_82A5:
    if (!(pending_event)) goto L_82B9;    // $82A8
    os_run_mode(3);    // $82AC
    if (pending_event) goto L_82B9;    // $82B3
L_82B9:
    play_scenario_music();    // $82B6
    if ((pending_event != 5)) goto L_82C2;    // $82BE
    return (pending_event == 5);    // $82C1
L_82C2:
    pre_command_refresh();    // $82C2
    clear_empty_pref_stats(local11);    // $82C6
    world_turn_idx = (world_turn_idx + 1);    // $82CE
L_82D1:
    if (((unsigned)world_turn_idx < (unsigned)49)) goto L_8203;    // $82D7
    msgbox_de4c();    // $82DA
    phi_ret_82e8 = count_active_rulers();    // $82E0
    if (!(phi_ret_82e8)) goto L_82E8;    // $82E0
    phi_ret_82e8 = run_ruler_turns(local10);    // $82E4
L_82E8:
    return phi_ret_82e8;    // $82E8
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank01.asm sub $82E9
// $82E9 press_a_prompt
// (body @ $82EE)

word press_a_prompt(word arg1, word arg2) {
    local11 = blink_callback;    // $82F1
    blink_callback = 0;    // $82F3
    set_cursor_xy(arg1, arg2);    // $82F8
    render_text(msg_push_any_button);    // $82FF
    do {    // $8303
    } while (!(input_pending()));    // $8306
    blink_callback = local11;    // $830A
    return local11;    // $830D
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank01.asm sub $830E
// $830E officer_status_string
// (body @ $8313)

word officer_status_string(word arg1) {
    *(byte*)(fp - 1) = (*(byte*)((arg1 + 17)) & 63);    // $831A
    local10 = ((*(byte*)((arg1 + 4)) * 24) + 0x733A);    // $8327
    if (!((*(byte*)(fp - 1) == 33))) goto L_8350;    // $832E
    if (!(!((!(*(word*)((local10 + 22))) || (*(byte*)(((*(byte*)((*(word*)((local10 + 22)) + 3)) * 18) + 0x6016)) & 63))))) return msg_prisoner;    // $8349
    if ((*(byte*)(fp - 1) & 16)) {    // $8356
    *(byte*)&local11 = 22;    // $835B
    goto L_836B;    // $8361
L_8364:
    *(byte*)&local11 = 8;    // $8365
L_836B:
    *(byte*)(fp - 1) = (*(byte*)(fp - 1) & 223);    // $8370
    } else {
    if ((*(byte*)(fp - 1) & 32)) goto L_8364;    // $837C
    *(byte*)&local11 = 0;    // $8380
    }
L_8383:
    return *(word*)((((*(byte*)(fp - 1) + *(byte*)&local11) << 1) + tbl_officer_fate_msg));    // $8392
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank01.asm sub $8393
// $8393 draw_supply_marker
// (body @ $8398)

word draw_supply_marker(word arg1) {
    local9 = *(word*)((((arg1 - 1) << 1) + 0x7AB6));    // $83A0
    arg1 = ((unsigned)(arg1 - 1) % (unsigned)13);    // $83A5
    set_cursor_xy(4, (arg1 + 5));    // $83AA
    if (local9) {    // $83AF
    phi_83bb_0 = 0x9BED;    // $83B5
    } else {
    phi_83bb_0 = 0x9BF3;    // $83B8
    }
L_83BB:
    return render_text(phi_83bb_0);    // $83BF
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank01.asm sub $83C0
// $83C0 draw_officer_roster
// (body @ $83C5)

word draw_officer_roster(word arg1, word arg2, word arg3) {
    clear_status_line();    // $83C5
    render_text(msg_men_bod);    // $83CB
    local11 = 0;    // $83D0
    local10 = 5;    // $83D2
    while (((unsigned)local11 < (unsigned)13)) {    // $841A
        local9 = *(word*)(arg1);    // $83D8
        draw_fmt_de18(((local11 & 1) ? 2 : 0));    // $83E5
        set_cursor_xy(5, local10);    // $83EB
        draw_format(0x9C05, load_char_record(local9), *(byte*)((local9 + 16)), *(byte*)((local9 + 5)));    // $8401
        arg1 = (arg1 + 2);    // $8407
        arg2 = (arg2 + 1);    // $840A
        arg3 = (arg3 - 1);    // $840D
        if (!(arg3)) break;    // $840F
        local11 = (local11 + 1);    // $8414
        local10 = (local10 + 1);    // $8418
    }
L_8420:
    return draw_format(0x9C15, (list_page + 1), (list_page_max + 1));    // $8431
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank01.asm sub $8432
// $8432 draw_supply_roster
// (body @ $8437)

word draw_supply_roster(word arg1, word arg2, word arg3) {
    clear_status_line();    // $8437
    render_text(0x9C25);    // $843D
    local11 = 0;    // $8442
    local10 = 5;    // $8444
    while (((unsigned)local11 < (unsigned)13)) {    // $84AD
        draw_supply_marker(arg2);    // $8449
        draw_fmt_de18(((local11 & 1) ? 2 : 0));    // $8459
        set_cursor_xy(5, local10);    // $845F
        draw_format(0x9C31, load_char_record(*(word*)(arg1)), *(byte*)((*(word*)(arg1) + 16)));    // $8474
        if ((*(byte*)((*(word*)(arg1) + 17)) & 64)) {    // $8480
        }
L_8496:
        syscall_invoke_struct(8, 28, local10, 1, 1, 0xAE98, 0xAE99, 243);    // $8492
        arg3 = (arg3 - 1);    // $8498
        arg2 = (arg2 + 1);    // $849B
        if (((unsigned)arg3 <= (unsigned)0)) break;    // $849F
        arg1 = (arg1 + 2);    // $84A4
        local11 = (local11 + 1);    // $84A7
        local10 = (local10 + 1);    // $84AB
    }
L_84B3:
    return draw_format(0x9C40, (list_page + 1), (list_page_max + 1));    // $84C4
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank01.asm sub $84C5
// $84C5 draw_loyalty_roster
// (body @ $84CA)

word draw_loyalty_roster(word arg1, word arg2, word arg3) {
    clear_status_line();    // $84CA
    render_text(msg_loyalty);    // $84D0
    local11 = 0;    // $84D5
    local10 = 5;    // $84D7
    goto L_8561;    // $84D8
L_84DB:
    draw_fmt_de18(((local11 & 1) ? 2 : 0));    // $84E7
    set_cursor_xy(5, local10);    // $84ED
    *(word*)(fp - 7) = *(word*)(arg1);    // $84F3
    if (!((((*(byte*)((*(word*)(fp - 7) + 17)) & 63) == 3) || !((*(byte*)((*(word*)(fp - 7) + 17)) & 63))))) goto L_851E;    // $850A
    draw_format(0x9C60, load_char_record(*(word*)(fp - 7)));    // $8517
    goto L_854A;    // $851B
L_851E:
    *(byte*)(fp - 5) = *(byte*)((*(word*)(fp - 7) + 13));    // $8522
L_854A:
    draw_format(0x9C6D, load_char_record(*(word*)(fp - 7)), (((unsigned)*(byte*)(fp - 5) < (unsigned)40) ? 0x9C7F : 0x9C81), *(byte*)(fp - 5));    // $8546
    arg3 = (arg3 - 1);    // $854C
    arg2 = (arg2 + 1);    // $854F
    if (((unsigned)arg3 <= (unsigned)0)) goto L_8567;    // $8553
    arg1 = (arg1 + 2);    // $8558
    local11 = (local11 + 1);    // $855B
    local10 = (local10 + 1);    // $855F
L_8561:
    if (((unsigned)local11 < (unsigned)13)) goto L_84DB;    // $8564
L_8567:
    return draw_format(0x9C83, (list_page + 1), (list_page_max + 1));    // $8578
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank01.asm sub $8579
// $8579 draw_ship_icons
// (body @ $857E)

word draw_ship_icons(word arg1) {
    if ((*(byte*)((arg1 + 17)) & 64)) {    // $8585
    }
L_859B:
    syscall_invoke_struct(8, 16, 10, 2, 2, 0xA538, 0xA53C, 243);    // $8597
    memcpy_banked(1, 251, ((((unsigned)(arg1 - 0x6005) / (unsigned)18) * 24) + 0x8017), (fp - 1), 1);    // $85B4
    phi_ret_85d4 = (*(byte*)(fp - 1) & 64);    // $85BE
    if (phi_ret_85d4) {    // $85BE
    phi_ret_85d4 = syscall_invoke_struct(8, 19, 10, 2, 2, 0xA540, 0xA544, 243);    // $85D0
    }
L_85D4:
    return phi_ret_85d4;    // $85D4
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank01.asm sub $85D5
// $85D5 draw_pref_feature_icons
// (body @ $85DA)

word draw_pref_feature_icons(word arg1) {
    render_text_2x(0x9C93);    // $85DD
    *(byte*)(fp - 1) = *(byte*)((arg1 + 21));    // $85E5
    *(byte*)&local11 = get_prefecture_terrain(arg1);    // $85F4
    if ((*(byte*)(fp - 1) & 7)) {    // $85FC
    *(byte*)(fp - 3) = (((((unsigned)(*(byte*)(fp - 1) & 24) >> 3) + 3) << 1) << 1);    // $860A
    syscall_invoke_struct(8, 8, 7, 2, 2, (*(byte*)(fp - 3) + 0xA3D8), (*(byte*)(fp - 3) + 0xA430), 243);    // $8625
    set_cursor_clamped(10, 7);    // $862B
    }
L_863C:
    draw_format_2x(0x9C98, (*(byte*)(fp - 1) & 7));    // $8638
    if ((*(byte*)(fp - 1) & 64)) {    // $8642
    }
L_8657:
    syscall_invoke_struct(8, 6, 7, 2, 2, 0xA498, 0xA49C, 243);    // $8653
    if ((*(byte*)&local11 & 1)) {    // $865C
    }
L_8671:
    syscall_invoke_struct(8, 4, 7, 2, 2, 0xA490, 0xA494, 243);    // $866D
    phi_ret_868b = (*(byte*)&local11 & 2);    // $8676
    if (phi_ret_868b) {    // $8676
    phi_ret_868b = syscall_invoke_struct(8, 2, 7, 2, 2, 0xA488, 0xA48C, 243);    // $8687
    }
L_868B:
    return phi_ret_868b;    // $868B
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank01.asm sub $868C
// $868C draw_prefecture_header
// (body @ $8691)

word draw_prefecture_header(word arg1) {
    syscall_invoke_struct(7, 2, 3, 9, 6, 0, 0);    // $8698
    syscall_invoke_struct(7, 12, 3, 18, 6, 0, 0);    // $86A4
    syscall_invoke_struct(7, 12, 9, 18, 1, 232, 0);    // $86B2
    draw_status_bar(1);    // $86BE
    draw_format(0x9C9B, (((unsigned)(arg1 - 0x733A) / (unsigned)24) + 1));    // $86CF
    draw_prefecture_tiles(5, 5, 0, arg1);    // $86D7
    if (arg1->subordinate) {    // $86DF
    syscall_invoke_struct(7, 18, 3, 11, 1, 232, 0);    // $86EC
    render_text(msg_ruler);    // $86F3
    local11 = ((subordinate_field3(arg1) * 18) + 0x6005);    // $8703
    draw_char_tiles(19, 4, 0, local11);    // $8709
    syscall_invoke_struct(7, 18, 6, 11, 1, 232, 0);    // $8717
    render_text(msg_owner);    // $871E
    local11 = arg1->subordinate;    // $8726
    draw_char_tiles(19, 7, 0, local11);    // $872C
    phi_ret_874c = draw_char_map_cell(12, 3, arg1->subordinate);    // $8742
    } else {
    phi_ret_874c = render_text(msg_empty_prefecture);    // $8748
    }
L_874C:
    return phi_ret_874c;    // $874C
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank01.asm sub $874D
// $874D draw_icon_value
// (body @ $8752)

word draw_icon_value(word arg1, word arg2, word arg3, word arg4) {
    syscall_invoke_struct(8, arg3, arg4, 2, 2, (((arg1 << 1) << 1) + 0xA3D8), (((arg1 << 1) << 1) + 0xA430), 243);    // $876A
    set_cursor_clamped((arg3 + 2), arg4);    // $8772
    return draw_format_2x(0x9CD3, arg2);    // $877E
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank01.asm sub $877F
// $877F draw_icon_threshold_value
// (body @ $8784)

word draw_icon_threshold_value(word arg1, word arg2, word arg3, word arg4) {
    syscall_invoke_struct(8, arg3, arg4, 2, 2, (((arg1 << 1) << 1) + 0xA3D8), (((arg1 << 1) << 1) + 0xA430), 243);    // $879C
    set_cursor_clamped((arg3 + 2), arg4);    // $87A4
    render_text_2x((((unsigned)arg2 >= (unsigned)40) ? 0x9CD7 : 0x9CDC));    // $87B9
    return draw_format_2x(0x9CE1, arg2);    // $87C5
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank01.asm sub $87C6
// $87C6 draw_prefecture_screen
// (body @ $87CB)

word draw_prefecture_screen(word arg1) {
    syscall_invoke_struct(7, 2, 3, 28, 17, 139, 222);    // $87D8
    local11 = (arg1 + 15);    // $87DE
    *(byte*)(fp - 3) = list_count(arg1);    // $87E4
    *(byte*)&local10 = count_list_next2(arg1);    // $87EC
    *(word*)(fp - 7) = list_sum_field16(arg1);    // $87F4
    *(byte*)(fp - 5) = get_prefecture_castles(arg1);    // $8802
    draw_prefecture_header(arg1);    // $8806
    syscall_invoke_struct(7, 12, 10, 18, 10, 0, 0);    // $8812
    draw_icon_value(7, arg1->gold, 12, 10);    // $881D
    draw_icon_value(8, arg1->food, 12, 12);    // $8828
    draw_icon_value(9, arg1->field_10, 12, 14);    // $8833
    draw_icon_value(10, arg1->metal, 12, 16);    // $883F
    draw_icon_value(11, *(byte*)((arg1 + 14)), 12, 18);    // $884B
    draw_icon_value(12, *(byte*)(fp - 3), 18, 10);    // $8857
    draw_icon_value(13, *(word*)(fp - 7), 18, 12);    // $8861
    draw_icon_value(14, *(byte*)((arg1 + 19)), 18, 14);    // $886E
    draw_icon_value(15, *(byte*)((arg1 + 20)), 18, 16);    // $887C
    draw_icon_value(16, *(byte*)&local10, 18, 18);    // $888A
    draw_icon_value(17, *(byte*)(fp - 5), 24, 10);    // $8897
    draw_icon_threshold_value(18, *(byte*)((local11 + 3)), 24, 12);    // $88A4
    draw_icon_value(19, *(byte*)(local11), 24, 14);    // $88B0
    draw_icon_value(20, *(byte*)((local11 + 1)), 24, 16);    // $88BE
    draw_icon_value(21, *(byte*)((local11 + 2)), 24, 18);    // $88CC
    return draw_pref_feature_icons(arg1);    // $88D5
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank01.asm sub $88D6
// $88D6 draw_battle_prefecture
// (body @ $88DB)

word draw_battle_prefecture(word arg1) {
    syscall_invoke_struct(7, 2, 3, 28, 17, 139, 222);    // $88E8
    local11 = 0x7947;    // $88EF
    local10 = build_officer_list(arg1, officer_list_buf, officer_next4);    // $88FB
    local10 = (local10 - count_recruited_in_list(officer_list_buf));    // $8906
    local8 = 0;    // $8908
    phi_val_891b = 0;    // $890A
    while (((unsigned)local9 < (unsigned)local10)) {    // $891B
        local8 = (local8 + *(byte*)((*(word*)(local11) + 16)));    // $8915
        local11 = (local11 + 2);    // $8918
        phi_val_891b = (local9 + 1);    // $891A
        local9 = phi_val_891b;    // $891B
    }
    local10 = (local10 - 1);    // $8924
    draw_prefecture_header(arg1);    // $8926
    if (arg1->subordinate) {    // $892E
    memmove(0x9CE9, 0x79EE, 4);    // $8938
    if (palette_loaded) {    // $893F
    local9 = 0;    // $8943
    do {    // $8944
        syscall_invoke_struct(10, (local9 + 8), *(byte*)((local9 + 0x9CE9)));    // $894F
        local9 = (local9 + 1);    // $8955
    } while (((unsigned)local9 < (unsigned)4));    // $8959
    }
L_895C:
    syscall_invoke_struct(24, 12, 3, 5, 6, 0, (fp - 38), syscall_invoke_struct(4, 2));    // $896E
    *(word*)(fp - 40) = (fp - 38);    // $8975
    local9 = 0;    // $8978
    do {    // $8979
        *(byte*)(*(word*)(fp - 40)) = (*(byte*)(*(word*)(fp - 40)) & 63);    // $8981
        *(byte*)(*(word*)(fp - 40)) = (*(byte*)(*(word*)(fp - 40)) | 128);    // $898B
        *(word*)(fp - 40) = (*(word*)(fp - 40) + 1);    // $898F
        local9 = (local9 + 1);    // $8993
    } while (((unsigned)local9 < (unsigned)30));    // $8998
    }
L_89B0:
    syscall_invoke_struct(8, 12, 3, 5, 6, 0, (fp - 38), syscall_invoke_struct(4, 2));    // $89AC
    syscall_invoke_struct(7, 12, 10, 18, 10, 0, 0);    // $89B8
    syscall_invoke_struct(7, 12, 9, 18, 1, 232, 0);    // $89C6
    draw_char_map_cell(12, 10, recruit_flag);    // $89D6
    draw_char_tiles(19, 11, 0, recruit_flag);    // $89E1
    render_text_2x(msg_c3_in_exile_c0);    // $89E8
    syscall_invoke_struct(8, 12, 16, 2, 2, 0xA550, 0xA554, 243);    // $89FB
    syscall_invoke_struct(8, 21, 16, 2, 2, 0xA548, 0xA54C, 243);    // $8A0F
    syscall_invoke_struct(8, 12, 18, 2, 2, 0xA4E8, 0xA4EC, 243);    // $8A22
    syscall_invoke_struct(8, 21, 18, 2, 2, 0xA4F0, 0xA4F4, 243);    // $8A36
    return draw_format(0x9D04, *(byte*)((recruit_flag + 5)), *(word*)((recruit_flag + 14)), local10, local8);    // $8A4F
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank01.asm sub $8A50
// $8A50 list_ruler_prefectures
// (body @ $8A55)

word list_ruler_prefectures(word arg1, word arg2) {
    local8 = arg2->subordinate;    // $8A59
    local9 = 0x733A;    // $8A5D
    local10 = 0;    // $8A5F
    local11 = 49;    // $8A62
    do {    // $8A63
        if (*(word*)((local9 + 22))) {    // $8A67
        if ((*(byte*)((*(word*)((local9 + 22)) + 3)) == *(byte*)((local8 + 3)))) {    // $8A76
        *(word*)(arg1) = local9;    // $8A7B
        arg1 = (arg1 + 2);    // $8A7E
        local10 = (local10 + 1);    // $8A81
        }
        }
L_8A82:
        local9 = (local9 + 24);    // $8A85
        local11 = (local11 - 1);    // $8A88
    } while (local11);    // $8A8A
    return local10;    // $8A8E
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank01.asm sub $8A8F
// $8A8F draw_recruit_target_card
// (body @ $8A94)

word draw_recruit_target_card(word arg1, word arg2, word arg3) {
    local11 = ((*(byte*)((arg2 + 4)) * 24) + 0x733A);    // $8A9E
    syscall_invoke_struct(8, 4, 5, 24, 13, 0xB6C0, 0xB7F8, 248);    // $8AAE
    draw_char_map_cell(5, 6, arg2);    // $8ABC
    draw_format(0x9D21, (((unsigned)(local11 - 0x733A) / (unsigned)24) + 1));    // $8ACD
    draw_format(0x9D32, officer_status_string(arg2));    // $8ADA
    draw_format(0x9D3D, load_char_record(arg2));    // $8AE7
    return draw_format(msg_please_accept_thispaltry_offering_of, arg3);    // $8AF3
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank01.asm sub $8AF4
// $8AF4 draw_officer_join_card
// (body @ $8AF9)

word draw_officer_join_card(word arg1, word arg2) {
    syscall_invoke_struct(8, 4, 5, 24, 13, 0xB6C0, 0xB7F8, 248);    // $8B08
    draw_char_map_cell(5, 6, arg1->subordinate);    // $8B1A
    draw_format(0x9D94, (((unsigned)(arg1 - 0x733A) / (unsigned)24) + 1));    // $8B2B
    render_text(0x9DA5);    // $8B32
    local11 = officer_status_string(arg1->subordinate);    // $8B3F
    draw_format(0x9DAA, local11, load_char_record(arg1->subordinate));    // $8B4E
    return draw_format(msg_bandit_vermin_if_you_give, arg2);    // $8B5A
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank01.asm sub $8B5B
// $8B5B toggle_msgbox_overlay
// (body @ $8B60)

word toggle_msgbox_overlay(word arg1) {
    if (arg1) {    // $8B61
    if (msgbox_overlay_active) goto L_8BD8;    // $8B67
    saved_sprite_handle = alloc_sprite_vram(0x03C0);    // $8B78
    syscall_invoke_struct(24, 0, 0, 32, 30, 0, saved_sprite_handle, 1);    // $8B88
    syscall_invoke_struct(24, 2, 21, 28, 2, (fp - 112), (fp - 56), 1);    // $8B9D
    fade_out();    // $8BA1
    syscall_invoke_struct(1, 1, 1);    // $8BA7
    syscall_invoke_struct(6, 0, 139, 222);    // $8BB3
    clear_status_line();    // $8BB7
    msgbox_de5c();    // $8BBA
    syscall_invoke_struct(8, 2, 21, 28, 2, (fp - 112), (fp - 56), 1);    // $8BCD
    msgbox_overlay_active = 1;    // $8BD2
    } else {
    phi_ret_8c15 = arg1;    // $8BD9
    if (phi_ret_8c15) goto L_8C15;    // $8BD9
    phi_ret_8c15 = msgbox_overlay_active;    // $8BDF
    if (!(phi_ret_8c15)) goto L_8C15;    // $8BDF
    fade_out();    // $8BE2
    syscall_invoke_struct(1, 0, 1);    // $8BE8
    syscall_invoke_struct(8, 0, 0, 32, 30, 0, saved_sprite_handle, 1);    // $8BF8
    msgbox_overlay_active = 0;    // $8BFD
    set_sprite_vram_ptr(saved_sprite_handle);    // $8C0A
    status_active = 0;    // $8C0F
    }
L_8C12:
    phi_ret_8c15 = fade_in();    // $8C12
L_8C15:
    return phi_ret_8c15;    // $8C15
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank01.asm sub $8C16
// $8C16 carry_add_stat
// (body @ $8C1B)

word carry_add_stat(word arg1, word arg2, word arg3) {
    if ((!(((unsigned)*(byte*)(arg1) < (unsigned)100)))) return ((unsigned)*(byte*)(arg1) >= (unsigned)100);    // $8C20
    *(byte*)(arg2) = (*(byte*)(arg2) + *(byte*)&arg3);    // $8C2C
    phi_ret_8c50 = ((unsigned)*(byte*)(arg2) >= (unsigned)100);    // $8C32
    if (phi_ret_8c50) {    // $8C32
    *(byte*)(arg2) = (*(byte*)(arg2) - 100);    // $8C3C
    add_byte_clamped(arg1, 1, 100);    // $8C41
    phi_ret_8c50 = ((unsigned)*(byte*)(arg1) >= (unsigned)100);    // $8C4A
    if (phi_ret_8c50) {    // $8C4A
    *(byte*)(arg2) = 0;    // $8C4F
    phi_ret_8c50 = 0;    // $8C4F
    }
    }
L_8C50:
    return phi_ret_8c50;    // $8C50
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank01.asm sub $8C51
// $8C51 apply_command_exp
// (body @ $8C56)

word apply_command_exp(word arg1, word arg2) {
    local10 = (arg1 + 7);    // $8C58
    local11 = (arg1 + 10);    // $8C5B
    local9 = ((arg2 * 3) + tbl_cmd_stat_gain);    // $8C63
    local8 = 3;    // $8C65
    do {    // $8C66
        if ((*(byte*)(local9) != 255)) {    // $8C6C
        }
L_8C78:
        carry_add_stat(local10, local11, *(byte*)(local9));    // $8C74
        local10 = (local10 + 1);    // $8C7A
        local11 = (local11 + 1);    // $8C7D
        local9 = (local9 + 1);    // $8C80
        local8 = (local8 - 1);    // $8C83
    } while (local8);    // $8C85
    return local8;    // $8C88
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank01.asm sub $8C89
// $8C89 apply_command_body
// (body @ $8C8E)

word apply_command_body(word arg1, word arg2) {
    *(byte*)(fp - 1) = tbl_cmd_body_cost[arg2];    // $8C94
    phi_ret_8ca9 = (tbl_cmd_body_cost[arg2] != 255);    // $8C9B
    if (phi_ret_8ca9) {    // $8C9B
    phi_ret_8ca9 = sub_byte_saturating((arg1 + 5), *(byte*)(fp - 1));    // $8CA5
    }
L_8CA9:
    return phi_ret_8ca9;    // $8CA9
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank01.asm sub $8CAA
// $8CAA select_officer_from_list
// (body @ $8CAF)

word select_officer_from_list(word arg1, word arg2, word arg3, word arg4) {
    local11 = 0x7B00;    // $8CB2
    if ((pick_multi_active != 1)) {    // $8CB8
    phi_val_8cc8 = build_officer_list(arg2, local11, arg3);    // $8CC2
    } else {
    phi_val_8cc8 = pick_saved_count;    // $8CC5
    }
L_8CC8:
    local9 = phi_val_8cc8;    // $8CC8
    if ((arg3 == officer_next4)) {    // $8CCE
    local9 = (local9 - count_recruited_in_list(local11));    // $8CD9
    }
L_8CDA:
    if (!(local9)) return 0;    // $8CDB
    list_page = 0;    // $8CE1
    list_page_max = ((unsigned)(local9 - 1) / (unsigned)13);    // $8CE8
    if ((pick_multi_active != 1)) {    // $8CF0
L_8D01:
    (*(arg4))(local11, 1, (list_page_max ? 13 : local9));    // $8D02
    } else {
    list_page = pick_saved_page;    // $8D0A
    }
L_8D0D:
    msgbox_de54();    // $8D0D
    draw_label_de6c(arg1);    // $8D11
    if (((unsigned)list_page_max > (unsigned)list_page)) {    // $8D1C
    phi_val_8d2c = 13;    // $8D20
    } else {
    phi_val_8d2c = (local9 - (list_page_max * 13));    // $8D2B
    }
L_8D2C:
    local8 = phi_val_8d2c;    // $8D2C
    local10 = grid_select(local8, 3, 5, 0, 1, 13);    // $8D3E
    if ((local10 != 1)) {    // $8D43
    local10 = ((list_page * 13) + local10);    // $8D4D
    }
L_8D4E:
    if ((local10 == 1)) goto L_8D61;    // $8D52
    if (!(((unsigned)local10 >= (unsigned)1))) goto L_8D0D;    // $8D58
    if (!(((unsigned)local10 <= (unsigned)local9))) goto L_8D0D;    // $8D5E
L_8D61:
    if ((local10 != 1)) goto L_8DF0;    // $8D65
    if (!(list_page_max)) goto L_8DEE;    // $8D6B
    set_cursor_xy(3, 19);    // $8D71
    render_text(msg_change);    // $8D78
    do {    // $8D7C
    } while (input_pending());    // $8D7F
    menu_init_flag = 0;    // $8D83
    local10 = grid_select(1, 2, 19, 0, 0, 1);    // $8D98
    syscall_invoke_struct(7, 3, 19, 6, 1, 0, 0);    // $8DA1
    if (((local10 == 1))) return 0;    // $8DA9
    list_page = (list_page + 1);    // $8DB2
    if (((unsigned)list_page > (unsigned)list_page_max)) {    // $8DBC
    list_page = 0;    // $8DC0
    }
L_8DC3:
    if (((unsigned)list_page_max > (unsigned)list_page)) {    // $8DCA
    phi_push_8dda = 13;    // $8DCE
    } else {
    phi_push_8dda = (local9 - (list_page_max * 13));    // $8DD9
    }
L_8DDA:
    goto L_8D01;    // $8DEB
L_8DEE:
    return 0;    // $8DEF
L_8DF0:
    pick_saved_page = list_page;    // $8DF3
    return *(word*)((((local10 - 1) << 1) + local11));    // $8DFC
    }
    }
    }
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank01.asm sub $8DFE
// $8DFE find_selection_index
// (body @ $8E03)

word find_selection_index(word arg1) {
    local11 = 0x7B00;    // $8E06
    local9 = 0;    // $8E08
    local10 = 35;    // $8E0B
    do {    // $8E0C
        if ((!((*(word*)(local11) != arg1)))) return local9;    // $8E10
        local9 = (local9 + 1);    // $8E17
        local11 = (local11 + 2);    // $8E1A
        local10 = (local10 - 1);    // $8E1D
    } while (local10);    // $8E1F
    return 255;    // $8E25
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank01.asm sub $8E26
// $8E26 officer_ship_count
// (body @ $8E2B)

word officer_ship_count(word arg1) {
    local11 = max16(*(byte*)((arg1 + 16)), 1);    // $8E35
    return (((unsigned)(local11 - 1) / (unsigned)3) + 1);    // $8E3B
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank01.asm sub $8E3C
// $8E3C check_gold_for_ships
// (body @ $8E41)

word check_gold_for_ships(word arg1, word arg2, word arg3) {
    if (((unsigned)arg1->gold < (unsigned)(officer_ship_count(arg2) + arg3))) {    // $8E4E
    draw_label_de6c(msg_war_funds_are_insufficient_w);    // $8E54
    return 0;    // $8E59
    }
L_8E5A:
    return 1;    // $8E5B
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank01.asm sub $8E5C
// $8E5C multi_select_officers
// (body @ $8E61)

word multi_select_officers(word arg1, word arg2, word arg3, word arg4, word arg5) {
    sub_DD5C(0x7AB6, 70, 0);    // $8E67
    pick_multi_active = 1;    // $8E6C
    local10 = 0x7B00;    // $8E72
    local6 = 0;    // $8E74
    local4 = 0;    // $8E76
    local3 = (arg4 == 0);    // $8E7A
    local5 = build_officer_list(arg2, local10, deref_word);    // $8E84
    pick_saved_count = build_officer_list(arg2, local10, deref_word);    // $8E85
    list_page = 0;    // $8E89
    pick_saved_page = 0;    // $8E8C
    list_page_max = ((unsigned)(local5 - 1) / (unsigned)13);    // $8E93
    *(byte*)&arg5 = min16(*(byte*)&arg5, local5);    // $8E9F
    toggle_msgbox_overlay(1);    // $8EA3
    draw_supply_roster(local10, 1, (list_page_max ? 13 : local5));    // $8EB5
    while (((unsigned)local6 < (unsigned)*(byte*)&arg5)) {    // $8F4D
        local11 = select_officer_from_list(arg1, arg2, deref_word, draw_supply_roster);    // $8EC8
        if (!(select_officer_from_list(arg1, arg2, deref_word, draw_supply_roster))) break;    // $8EC9
        local8 = find_selection_index(local11);    // $8ED1
        if (*(word*)(((local8 << 1) + 0x7AB6))) goto L_8EEE;    // $8ED9
        if (!(local3)) goto L_8EEA;    // $8EDD
        if (!(check_gold_for_ships(arg2, local11, local4))) goto L_8F29;    // $8EE7
L_8EEA:
        phi_val_8eeb = 0;    // $8EEA
L_8EEB:
        if (phi_val_8eeb) continue;    // $8EEB
L_8EEE:
        if (*(word*)(((local8 << 1) + 0x7AB6))) goto L_8F08;    // $8EF5
        if (!(recruit_officer_ui(local11, arg4))) continue;    // $8F05
L_8F08:
        if (!(*(word*)(((local8 << 1) + 0x7AB6)))) goto L_8F2D;    // $8F0F
        local4 = (local4 - officer_ship_count(local11));    // $8F1A
        *(word*)(((local8 << 1) + 0x7AB6)) = 0;    // $8F23
        phi_val_8f41 = (local6 - 1);    // $8F26
        goto L_8F41;    // $8F26
L_8F29:
        phi_val_8eeb = 1;    // $8F2A
        goto L_8EEB;    // $8F2A
L_8F2D:
        local4 = (local4 + officer_ship_count(local11));    // $8F35
        *(word*)(((local8 << 1) + 0x7AB6)) = 1;    // $8F3E
        phi_val_8f41 = (local6 + 1);    // $8F40
L_8F41:
        local6 = phi_val_8f41;    // $8F41
        draw_supply_marker((local8 + 1));    // $8F45
        menu_init_flag = 1;    // $8F4A
    }
L_8F57:
    menu_init_flag = 0;    // $8F58
    local8 = 0;    // $8F5C
    local9 = 0;    // $8F5E
    local7 = 0;    // $8F60
    do {    // $8F61
        if (*(word*)(((local8 << 1) + 0x7AB6))) {    // $8F68
        *(word*)(arg3) = *(word*)(local10);    // $8F6E
        arg3 = (arg3 + 2);    // $8F71
        local9 = (local9 + 1);    // $8F74
        }
L_8F75:
        local10 = (local10 + 2);    // $8F77
        local8 = (local8 + 1);    // $8F7A
        local7 = (local7 + 1);    // $8F7D
    } while (((unsigned)local7 < (unsigned)35));    // $8F82
    pick_multi_active = 0;    // $8F86
    sub_DD5C(0x7AB6, 70, 0);    // $8F8F
    toggle_msgbox_overlay(0);    // $8F94
    return local9;    // $8F99
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank01.asm sub $8F9A
// $8F9A prompt_quantity
// (body @ $8F9F)

word prompt_quantity(word arg1, word arg2) {
    return prompt_number(arg1, 1, arg2);    // $8FA6
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank01.asm sub $8FA7
// $8FA7 count_flagged_officers
// (body @ $8FAC)

word count_flagged_officers(word arg1) {
    local11 = 0x7947;    // $8FAF
    local10 = build_officer_list(arg1, local11, deref_word);    // $8FB9
    local9 = 0;    // $8FBB
    while (local10) {    // $8FD3
        if ((*(byte*)((*(word*)(local11) + 17)) & 64)) {    // $8FC7
        local9 = (local9 + 1);    // $8FCC
        }
L_8FCD:
        local11 = (local11 + 2);    // $8FCF
        local10 = (local10 - 1);    // $8FD2
    }
    return local9;    // $8FD8
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank01.asm sub $8FD9
// $8FD9 officer_target_prefecture
// (body @ $8FDE)

word officer_target_prefecture(word arg1) {
    return ((*(byte*)(((*(byte*)((*(byte*)&arg1 + 0x7238)) * 18) + 0x6009)) * 24) + 0x733A);    // $8FF5
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank01.asm sub $8FF6
// $8FF6 confirm_officer_action
// (body @ $8FFB)

word confirm_officer_action(word arg1, word arg2, word arg3, word arg4) {
    local11 = officer_target_prefecture(*(byte*)&arg1);    // $9003
    local10 = officer_target_prefecture(*(byte*)&arg2);    // $900C
    local9 = map_focus;    // $9010
    map_focus = local11;    // $9012
L_9015:
    draw_sprite_meta(5, 4, 5, 1, 1);    // $9021
    draw_recruit_target_card(local10, arg4, arg3);    // $9028
    local7 = sub_matches_player(local10);    // $9031
    msgbox_de5c();    // $9032
    sub_DD7F((fp - 28), load_char_record(((*(byte*)((*(byte*)&arg2 + 0x7238)) * 18) + 0x6005)));    // $904E
    draw_titled_de64(msg_brother_ofprefecture_has_offeredto_form, (fp - 28), load_char_record(((*(byte*)((*(byte*)&arg1 + 0x7238)) * 18) + 0x6005)), (((unsigned)(local11 - 0x733A) / (unsigned)24) + 1));    // $9078
    local6 = grid_select(2, 3, 26, 7, 0, 1);    // $908E
    if ((local6 != 1)) goto L_90AE;    // $9093
    redraw_sprite();    // $909D
    msgbox_de5c();    // $90A1
    press_a_prompt(9, 23);    // $90A7
    goto L_9015;    // $90AB
L_90AE:
    local8 = (local6 == 1);    // $90B1
    map_focus = local9;    // $90B3
    msgbox_de5c();    // $90B6
    draw_label_de6c(0x9EA2);    // $90BC
    if (local8) {    // $90C1
    draw_titled_de64(msg_we_have_allied_withbrother_w, load_char_record(((*(byte*)((*(byte*)&arg1 + 0x7238)) * 18) + 0x6005)));    // $90DC
    } else {
    }
L_90EA:
    draw_label_de6c(msg_we_didn_t_ally_with);    // $90E6
    if (local7) {    // $90EB
    }
L_90F5:
    draw_label_de6c(0x9EE6);    // $90F1
    redraw_sprite();    // $90FC
    return local8;    // $9101
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank01.asm sub $9102
// $9102 init_battle
// (body @ $9107)

word init_battle(word arg1, word arg2, word arg3, word arg4, word arg5) {
    local9 = 0x77ED;    // $910A
    local11 = 0x77DF;    // $910E
    local10 = (local11 + 7);    // $9111
    *(byte*)(local11) = ((unsigned)(arg1 - 0x733A) / (unsigned)24);    // $911B
    local8 = 0;    // $911D
    if ((*(byte*)(((*(byte*)((arg2->subordinate + 3)) * 18) + 0x6016)) & 63)) goto L_9157;    // $912F
L_9157:
    add_byte_clamped((sub_C169(((unsigned)(((*(byte*)((arg1->subordinate + 3)) * 18) + 0x6005) - 0x6005) / (unsigned)18)) + 0x726F), 10, 100);    // $9153
    if (!(is_recruitable(*(word*)(arg3)))) goto L_91AE;    // $915E
    *(byte*)((local11 + 1)) = 15;    // $9165
    *(byte*)((local11 + 2)) = 15;    // $916A
    local4 = *(word*)(arg3);    // $916D
    if (((*(byte*)((local4 + 17)) & 63) == 3)) {    // $9177
    phi_val_917e = arg3;    // $917D
L_917E:
    *(word*)((local11 + 3)) = *(word*)(phi_val_917e);    // $917F
    } else {
    *(word*)(fp - 13) = arg3;    // $9184
    phi_val_9187 = arg4;    // $9186
L_9187:
    local7 = phi_val_9187;    // $9187
    if (!(local7)) goto L_9224;    // $9189
    local4 = *(word*)(*(word*)(fp - 13));    // $918F
    if (!(((*(byte*)((local4 + 17)) & 63) == 3))) goto L_91A4;    // $9199
    phi_val_917e = *(word*)(fp - 13);    // $91A1
    goto L_917E;    // $91A1
L_91A4:
    *(word*)(fp - 13) = (*(word*)(fp - 13) + 2);    // $91A7
    phi_val_9187 = (local7 - 1);    // $91AB
    goto L_9187;    // $91AB
L_91AE:
    *(byte*)((local11 + 1)) = *(byte*)((arg1 + 20));    // $91B5
    *(byte*)((local11 + 2)) = *(byte*)((arg1 + 19));    // $91BD
    *(word*)((local11 + 3)) = arg1->subordinate;    // $91C5
    sub_word_saturating((arg1 + 8), arg5);    // $91CB
    if (!((list_count(arg1) == arg4))) goto L_9224;    // $91D6
    if (!(arg1->subordinate)) goto L_91FD;    // $91DD
    if (!(((unsigned)*(byte*)((arg1 + 18)) >= (unsigned)40))) goto L_91FD;    // $91E7
L_91FD:
    sub_word_saturating(((*(byte*)((arg1->subordinate + 3)) * 18) + 0x6013), 12);    // $91F9
    arg1->subordinate = 0;    // $9202
    *(byte*)((((unsigned)(arg1 - 0x733A) / (unsigned)24) + 0x7290)) = 0;    // $9211
    *(byte*)((arg1 + 19)) = 0;    // $9217
    *(byte*)((arg1 + 20)) = 0;    // $921D
    *(byte*)((arg1 + 18)) = 0;    // $9223
    }
L_9224:
    *(word*)((local11 + 5)) = arg5;    // $9229
    *(byte*)(local10) = ((unsigned)(arg2 - 0x733A) / (unsigned)24);    // $9233
    *(byte*)((local10 + 1)) = *(byte*)((arg2 + 20));    // $923B
    *(byte*)((local10 + 2)) = *(byte*)((arg2 + 19));    // $9243
    *(word*)((local10 + 5)) = arg2->food;    // $924A
    *(word*)((local10 + 3)) = arg2->subordinate;    // $9252
    while (arg4) {    // $92B2
        apply_command_body(*(word*)(arg3), 0);    // $925A
        *(word*)(local9) = *(word*)(arg3);    // $9261
        *(byte*)(fp - 11) = 16;    // $9264
        local8 = (local8 + officer_ship_count(*(word*)(arg3)));    // $9271
        memcpy_banked(1, 251, ((((unsigned)(*(word*)(arg3) - 0x6005) / (unsigned)18) * 24) + 0x8017), &local5, 1);    // $928C
        if ((*(byte*)&local5 & 64)) {    // $9296
        *(byte*)(fp - 11) = (*(byte*)(fp - 11) + 8);    // $929F
        }
L_92A2:
        *(byte*)((local9 + 2)) = *(byte*)(fp - 11);    // $92A8
        arg3 = (arg3 + 2);    // $92AB
        local9 = (local9 + 7);    // $92AE
        arg4 = (arg4 - 1);    // $92B1
    }
    *(word*)(local9) = 0;    // $92B8
    local9 = (local9 + 7);    // $92BB
    *(word*)(fp - 13) = 0x7947;    // $92BF
    phi_val_92cb = build_officer_list(arg2, *(word*)(fp - 13), deref_word);    // $92C7
L_92CB:
    local7 = phi_val_92cb;    // $92CB
    if (local7) goto L_92DC;    // $92CD
    *(word*)(local9) = 0;    // $92D2
    return sub_word_saturating((arg1 + 6), local8);    // $92DB
L_92DC:
    *(word*)(local9) = *(word*)(*(word*)(fp - 13));    // $92E0
    *(byte*)(fp - 11) = 0;    // $92E2
    memcpy_banked(1, 251, ((((unsigned)(*(word*)(*(word*)(fp - 13)) - 0x6005) / (unsigned)18) * 24) + 0x8017), &local5, 1);    // $9300
    if ((*(byte*)&local5 & 64)) {    // $930A
    *(byte*)(fp - 11) = (*(byte*)(fp - 11) + 8);    // $9313
    }
L_9316:
    *(byte*)((local9 + 2)) = *(byte*)(fp - 11);    // $931C
    *(word*)(fp - 13) = (*(word*)(fp - 13) + 2);    // $9320
    local9 = (local9 + 7);    // $9324
    phi_val_92cb = (local7 - 1);    // $9327
    goto L_92CB;    // $9327
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank01.asm sub $932A
// $932A is_officer_captured
// (body @ $932F)

word is_officer_captured(word arg1) {
    return (*(byte*)((arg1 + 21)) & 64);    // $9336
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank01.asm sub $9337
// $9337 count_recruited_in_list
// (body @ $933C)

word count_recruited_in_list(word arg1) {
    if (!(!((!(recruit_flag) || suppress_recruit_flag)))) return 0;    // $9345
    *(byte*)(fp - 5) = ((unsigned)(recruit_flag - 0x6005) / (unsigned)18);    // $9354
    *(word*)(fp - 7) = 0;    // $9358
    goto L_9387;    // $935A
L_935D:
    *(word*)(fp - 7) = (*(word*)(fp - 7) + 1);    // $9360
    local11 = arg1;    // $9363
    local10 = arg1;    // $9364
L_9365:
    local10 = (local10 + 2);    // $9367
    *(word*)(local11) = *(word*)(local10);    // $936B
    if (!(*(word*)(local11))) goto L_9387;    // $936E
    local11 = (local11 + 2);    // $9373
    goto L_9365;    // $9374
L_9377:
    if ((*(byte*)((*(word*)(arg1) + 3)) != *(byte*)(fp - 5))) goto L_935D;    // $9381
    arg1 = (arg1 + 2);    // $9386
L_9387:
    if (*(word*)(arg1)) goto L_9377;    // $9389
    return *(word*)(fp - 7);    // $938E
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank01.asm sub $938F
// $938F set_command_and_run
// (body @ $9394)

word set_command_and_run(word arg1) {
    cur_command = tbl_cmd_id[arg1];    // $939A
    return syscall_invoke_struct(2, 2, tbl_cmd_mode[arg1]);    // $93AA
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank01.asm sub $93AB
// $93AB show_prefecture_zoom
// (body @ $93B0)

word show_prefecture_zoom(void) {
    local11 = alloc_sprite_vram(0x02A0);    // $93BE
    syscall_invoke_struct(24, 2, 3, 28, 24, 0, local11, 1);    // $93CA
    fade_out();    // $93CE
    memmove(0x79EE, &local9, 4);    // $93D9
    memmove(0x9F1A, 0x79EE, 4);    // $93E4
    syscall_invoke_struct(1, 1, 1);    // $93EB
    syscall_invoke_struct(6, 0, 139, 222);    // $93F7
    draw_status_panel();    // $9402
    msgbox_de5c();    // $9406
    memcpy_banked(1, 251, ((((unsigned)(map_focus - 0x733A) / (unsigned)24) * 27) + 0x97F8), &local8, 2);    // $9424
    syscall_invoke_struct(25, 1, ((((*(byte*)(fp - 7) << 3) - 1) << 8) + (*(byte*)&local8 << 3)), 224, 0, 0);    // $9441
    fade_in();    // $9445
    press_a_prompt(9, 23);    // $944B
    fade_out();    // $944F
    syscall_invoke_struct(25, 0, 0, 0, 0, 0);    // $9459
    syscall_invoke_struct(1, 0, 1);    // $9460
    syscall_invoke_struct(8, 2, 3, 28, 24, 0, local11, 1);    // $946E
    set_sprite_vram_ptr(local11);    // $947A
    memmove(&local9, 0x79EE, 4);    // $9486
    fade_in();    // $948A
    status_active = 0;    // $948E
    return 255;    // $9494
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank01.asm sub $9495
// $9495 draw_pref_or_officer_screen
// (body @ $949A)

word draw_pref_or_officer_screen(word arg1, word arg2) {
    fade_out();    // $949A
    syscall_invoke_struct(6, 0, 139, 222);    // $94A5
    if (arg2) {    // $94AA
    draw_prefecture_screen(arg1);    // $94AE
    } else {
    }
L_94BA:
    draw_battle_prefecture(arg1);    // $94B6
    msgbox_de5c();    // $94BA
    status_active = 0;    // $94BE
    return fade_in();    // $94C4
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank01.asm sub $94C5
// $94C5 run_prefecture_menu
// (body @ $94CA)

word run_prefecture_menu(word arg1) {
    local10 = ((*(byte*)((arg1 + 4)) * 24) + 0x733A);    // $94D4
    map_focus = ((*(byte*)((arg1 + 4)) * 24) + 0x733A);    // $94D5
    sub_DD5C(0x7AB6, 70, 0);    // $94DE
L_94E8:
    draw_pref_or_officer_screen(local10, 0);    // $94E4
    msgbox_de4c();    // $94E8
    draw_titled_de64(mem_9F1E, load_char_record(arg1));    // $94F4
    local11 = list_select(15, 6, 1, 1);    // $9507
    msgbox_de5c();    // $9508
    if ((local11 == 1)) {    // $950F
    phi_val_9529 = show_prefecture_zoom();    // $9515
    } else {
    phi_val_9529 = set_command_and_run(((local11 == 6) ? 15 : (local11 + 15)));    // $9525
    }
L_9529:
    local9 = phi_val_9529;    // $9529
    if ((pending_event != 1)) goto L_9569;    // $952F
    memmove(0x9F3B, 0x79EE, 4);    // $9539
    if (!(set_command_and_run(21))) goto L_9558;    // $9543
    if (player_controls_leader()) {    // $9549
    enter_battle_mode();    // $954C
    } else {
L_9558:
    set_command_and_run(22);    // $9554
    }
L_955B:
    goto_mode5();    // $9558
    cur_command = 255;    // $955E
    if ((pending_event == 5)) goto L_9571;    // $9566
L_9569:
    if ((local9 == 255)) goto L_94E8;    // $956E
L_9571:
    map_focus = 0;    // $9572
    recruit_flag = 0;    // $9576
    render_text(0x9F3F);    // $957C
    return memmove(0x9F3B, 0x79EE, 4);    // $958B
    }
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank01.asm sub $958C
// $958C run_ruler_menu
// (body @ $9591)

word run_ruler_menu(word arg1) {
    sub_DD5C(0x7AB6, 70, 0);    // $9597
    draw_pref_or_officer_screen(arg1, 1);    // $959D
    pick_multi_active = 0;    // $95A2
    do {    // $95A5
        map_focus = arg1;    // $95A6
        encounter_flag = 0;    // $95AA
        sub_DD5C(0x7AB6, 70, 0);    // $95B3
        msgbox_de4c();    // $95B7
        draw_titled_de64(mem_9F1E, load_char_record(arg1->subordinate));    // $95C7
        local11 = list_select(0, 16, 1, 1);    // $95DB
        msgbox_de5c();    // $95DC
        if ((local11 == 1)) {    // $95E3
        phi_val_960a = show_prefecture_zoom();    // $95E9
        } else {
        if ((local11 == 17)) goto L_95FD;    // $95F0
        phi_val_960a = set_command_and_run((local11 - 1));    // $95FA
        goto L_960A;    // $95FA
L_95FD:
        cur_command = 0;    // $95FE
        phi_val_960a = syscall_invoke_struct(2, 2, 231);    // $9606
        }
L_960A:
        local10 = phi_val_960a;    // $960A
        map_focus = 0;    // $960C
        if (encounter_flag) {    // $9612
        }
L_961A:
        os_run_mode(5);    // $9616
    } while ((local10 == 255));    // $961F
    return render_text(0x9F42);    // $9629
        }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank01.asm sub $962A
// $962A count_occupied_neighbors
// (body @ $962F)

word count_occupied_neighbors(word arg1) {
    get_prefecture_adjacency(arg1, &local5);    // $963B
    local11 = &local5;    // $9642
    local9 = 0;    // $9644
    while ((*(byte*)(local11) != 255)) {    // $9673
        local10 = ((*(byte*)(local11) * 24) + 0x733A);    // $9651
        if (*(word*)((local10 + 22))) {    // $9656
        if ((*(byte*)(((*(byte*)((*(word*)((local10 + 22)) + 3)) * 18) + 0x6016)) & 63)) goto L_9670;    // $966A
        local9 = (local9 + 1);    // $966F
        }
L_9670:
        local11 = (local11 + 1);    // $9672
    }
    return local9;    // $967D
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank01.asm sub $967E
// $967E annex_or_scatter
// (body @ $9683)

word annex_or_scatter(word arg1) {
    get_prefecture_adjacency(arg1, &local1);    // $968F
    local11 = &local1;    // $9696
    local8 = arg1;    // $9698
    local7 = arg1;    // $969A
    local9 = *(byte*)((local8 + 14));    // $969E
    local10 = 7;    // $96A0
L_96A1:
    if ((*(byte*)(local11) == 255)) goto L_96D7;    // $96A7
    local6 = ((*(byte*)(local11) * 24) + 0x733A);    // $96B3
    if (*(word*)((local6 + 22))) goto L_96CD;    // $96B8
    local7 = local6;    // $96BC
    if (!(((unsigned)local9 > (unsigned)*(byte*)((local6 + 14))))) goto L_96CD;    // $96C4
    local8 = local6;    // $96C8
    local9 = *(byte*)((local6 + 14));    // $96CC
L_96CD:
    local11 = (local11 + 1);    // $96CF
    local10 = (local10 - 1);    // $96D2
    if (local10) goto L_96A1;    // $96D4
L_96D7:
    if (!(((arg1 == local8) || *(word*)((local8 + 22))))) goto L_973A;    // $96E1
    if ((arg1 == local7)) goto L_96EE;    // $96E7
    phi_val_9739 = local7;    // $96EB
    goto L_9739;    // $96EB
L_96EE:
    get_prefecture_adjacency(arg1, &local1);    // $96FA
    local11 = &local1;    // $9701
    local10 = 0;    // $9703
    goto L_970D;    // $9704
L_9707:
    local10 = (local10 + 1);    // $9709
    local11 = (local11 + 1);    // $970C
L_970D:
    if ((*(byte*)(local11) != 255)) goto L_9707;    // $9713
    get_prefecture_adjacency(arg1, &local1);    // $9722
    local11 = &local1;    // $9729
    phi_val_9739 = ((*(byte*)((rand_mod(local10) + local11)) * 24) + 0x733A);    // $9738
L_9739:
    local8 = phi_val_9739;    // $9739
L_973A:
    if (!(roll_percent((25 - (difficulty * 5))))) goto L_974E;    // $9749
    return 0;    // $974D
L_974E:
    local5 = 0x7A64;    // $9751
    phi_val_9771 = 0;    // $9753
    goto L_9771;    // $9753
L_9756:
    *(byte*)((*(word*)(local5) + 4)) = ((unsigned)(local8 - 0x733A) / (unsigned)24);    // $9762
    list_relink_u4_i4(arg1, local8, *(word*)(local5));    // $9768
    local5 = (local5 + 2);    // $976E
    phi_val_9771 = (local10 + 1);    // $9770
L_9771:
    local10 = phi_val_9771;    // $9771
    if (((unsigned)local10 < (unsigned)cur_officer_count)) goto L_9756;    // $9779
    return 1;    // $977D
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank01.asm sub $977E
// $977E roll_annex_empty
// (body @ $9783)

word roll_annex_empty(word arg1) {
    if ((!(((unsigned)count_occupied_neighbors(arg1) <= (unsigned)0)))) return 0;    // $978A
    local11 = (80 - (difficulty * 10));    // $9799
    if ((get_prefecture_terrain(arg1) & 1)) {    // $97A8
    local11 = (local11 + 30);    // $97B0
    }
L_97B1:
    return roll_percent(local11);    // $97B6
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank01.asm sub $97B7
// $97B7 found_new_prefecture
// (body @ $97BC)

word found_new_prefecture(word arg1, word arg2) {
    if (arg1->subordinate) goto L_988E;    // $97C0
    if (roll_annex_empty(arg1)) {    // $97C8
    phi_val_97ce = 0x7A64;    // $97CB
L_97CE:
    local9 = phi_val_97ce;    // $97CE
    if (*(word*)(local9)) goto L_9880;    // $97D1
    arg1->subordinate = arg2;    // $97D9
    *(word*)(((sub_C169(((unsigned)(arg2 - 0x6005) / (unsigned)18)) << 1) + 0x7243)) = 0;    // $97EE
    local11 = muldiv((cur_officer_count * 5), ((rand_mod(21) + ((unsigned)arg2->field_14 / (unsigned)10)) + 260), 100);    // $980D
    local10 = muldiv((((unsigned)cur_men_total >> 1) + 10), ((rand_mod(21) + ((unsigned)arg2->field_14 / (unsigned)10)) + 260), 100);    // $982D
    add_word_clamped((arg1 + 6), local11, 0x270F);    // $9835
    add_word_clamped((arg1 + 8), local10, 0x270F);    // $9840
    add_byte_clamped((sub_C169(((unsigned)(arg2 - 0x6005) / (unsigned)18)) + 0x726F), 50, 100);    // $985A
    if (list_sum_field16(arg1)) {    // $9863
    *(byte*)((arg1 + 19)) = 15;    // $986B
    *(byte*)((arg1 + 20)) = 15;    // $9871
    }
L_9872:
    draw_officer_status(arg1);    // $987A
    return 1;    // $987F
L_9880:
    list_relink_u4_i0(arg1, arg1, *(word*)(local9));    // $9885
    phi_val_97ce = (local9 + 2);    // $988B
    goto L_97CE;    // $988B
    }
L_988E:
    return 0;    // $988F
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank01.asm sub $9890
// $9890 raise_all_loyalty
// (body @ $9895)

word raise_all_loyalty(void) {
    local11 = 0x7A64;    // $9898
    phi_val_98ad = 0;    // $989A
    while (((unsigned)local10 < (unsigned)cur_officer_count)) {    // $98AD
        add_byte_clamped((*(word*)(local11) + 13), 1, 100);    // $98A4
        local11 = (local11 + 2);    // $98AA
        phi_val_98ad = (local10 + 1);    // $98AC
        local10 = phi_val_98ad;    // $98AD
    }
    return ((unsigned)local10 < (unsigned)cur_officer_count);    // $98B8
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank01.asm sub $98B9
// $98B9 leader_is_bandit
// (body @ $98BE)

word leader_is_bandit(word arg1) {
    return ((*(byte*)(((*(byte*)((arg1->subordinate + 3)) * 18) + 0x6016)) & 63) == 0);    // $98D1
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank01.asm sub $98D2
// $98D2 prefectures_at_war
// (body @ $98D7)

word prefectures_at_war(word arg1, word arg2) {
    if (!(arg1->subordinate)) goto L_98F5;    // $98DB
    if (!(arg2->subordinate)) goto L_98F5;    // $98E2
    if (leader_is_bandit(arg1)) goto L_98F5;    // $98EA
    if (leader_is_bandit(arg2)) {    // $98F2
L_98F5:
    return 0;    // $98F6
    }
L_98F7:
    return *(byte*)((((sub_C169(((unsigned)(((*(byte*)((arg1->subordinate + 3)) * 18) + 0x6005) - 0x6005) / (unsigned)18)) * 11) + sub_C169(((unsigned)(((*(byte*)((arg2->subordinate + 3)) * 18) + 0x6005) - 0x6005) / (unsigned)18))) + 0x72C1));    // $9933
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank01.asm sub $9934
// $9934 count_hostile_neighbors
// (body @ $9939)

word count_hostile_neighbors(word arg1) {
    local11 = 0;    // $993A
    get_prefecture_adjacency(arg1, &local5);    // $9947
    phi_val_994e = &local5;    // $994B
L_994E:
    local10 = phi_val_994e;    // $994E
    if ((*(byte*)(local10) == 255)) return local11;    // $9955
    local9 = ((*(byte*)(local10) * 24) + 0x733A);    // $9963
    if (*(word*)((local9 + 22))) {    // $9968
    if (officers_same_sub3(arg1, local9)) goto L_9980;    // $9971
    if (prefectures_at_war(arg1, local9)) goto L_9980;    // $997A
    local11 = (local11 + 1);    // $997F
    }
L_9980:
    phi_val_994e = (local10 + 1);    // $9982
    goto L_994E;    // $9982
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank01.asm sub $9985
// $9985 count_empty_neighbors
// (body @ $998A)

word count_empty_neighbors(word arg1) {
    local11 = 0;    // $998B
    get_prefecture_adjacency(arg1, &local5);    // $9998
    phi_val_999f = &local5;    // $999C
L_999F:
    local10 = phi_val_999f;    // $999F
    if ((*(byte*)(local10) == 255)) return local11;    // $99A6
    local9 = ((*(byte*)(local10) * 24) + 0x733A);    // $99B4
    if (*(word*)((local9 + 22))) goto L_99BF;    // $99B9
    local11 = (local11 + 1);    // $99BE
L_99BF:
    phi_val_999f = (local10 + 1);    // $99C1
    goto L_999F;    // $99C1
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank01.asm sub $99C4
// $99C4 calc_supply_capacity
// (body @ $99C9)

word calc_supply_capacity(word arg1, word arg2) {
    local11 = ((count_hostile_neighbors(arg1) != 1) ? 70 : 90);    // $99DA
    local10 = ((get_prefecture_terrain(arg2) & 4) ? cur_ready_men : cur_men_total);    // $99F5
    return muldiv(min16(local10, min16(arg1->gold, arg1->food)), local11, 100);    // $9A10
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank01.asm sub $9A11
// $9A11 effective_food_supply
// (body @ $9A16)

word effective_food_supply(word arg1) {
    if (!(arg1)) return 0;    // $9A17
    local11 = arg1->food;    // $9A1F
    local10 = prefecture_wealth(arg1);    // $9A25
    if (!(local11)) goto L_9A39;    // $9A27
    if (((unsigned)local11 < (unsigned)muldiv(local10, 10, 100))) {    // $9A36
L_9A39:
    return 0;    // $9A3A
    }
L_9A3B:
    return local10;    // $9A3C
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank01.asm sub $9A3D
// $9A3D max_affordable
// (body @ $9A42)

word max_affordable(word arg1, word arg2, word arg3) {
    return min16(((unsigned)(arg1->gold * 10) / (unsigned)arg2), arg3);    // $9A4F
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank01.asm sub $9A50
// $9A50 random_ready_officer
// (body @ $9A55)

word random_ready_officer(void) {
    local11 = *(word*)(((rand_mod(cur_officer_count) << 1) + 0x7A64));    // $9A63
    if ((!(((unsigned)*(byte*)((local11 + 5)) >= (unsigned)(*(byte*)((local11 + 6)) + -30))))) return 0;    // $9A6F
    return local11;    // $9A75
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank01.asm sub $9A76
// $9A76 highest_loyalty_officer
// (body @ $9A7B)

word highest_loyalty_officer(void) {
    local11 = 0x7A64;    // $9A7E
    local9 = *(word*)(local11);    // $9A81
    phi_val_9a9b = 0;    // $9A83
    while (((unsigned)local10 < (unsigned)cur_officer_count)) {    // $9A9B
        if (((unsigned)*(byte*)((local9 + 13)) > (unsigned)*(byte*)((*(word*)(local11) + 13)))) {    // $9A90
        local9 = *(word*)(local11);    // $9A95
        }
L_9A96:
        local11 = (local11 + 2);    // $9A98
        phi_val_9a9b = (local10 + 1);    // $9A9A
        local10 = phi_val_9a9b;    // $9A9B
    }
    return local9;    // $9AA7
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank01.asm sub $9AA8
// $9AA8 prefecture_defense_value
// (body @ $9AAD)

word prefecture_defense_value(word arg1) {
    return *(byte*)((((unsigned)(arg1 - 0x733A) / (unsigned)24) + 0x7B52));    // $9ABA
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank01.asm sub $9ABB
// $9ABB prefecture_wealth
// (body @ $9AC0)

word prefecture_wealth(word arg1) {
    return *(word*)(((((unsigned)(arg1 - 0x733A) / (unsigned)24) << 1) + 0x7B84));    // $9ACE
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank01.asm sub $9ACF
// $9ACF sum_ready_men
// (body @ $9AD4)

word sum_ready_men(void) {
    local11 = 0x7A64;    // $9AD7
    local9 = 0;    // $9AD9
    phi_val_9b07 = 0;    // $9ADB
    while (((unsigned)local10 < (unsigned)cur_officer_count)) {    // $9B07
        if (((unsigned)(*(byte*)((*(word*)(local11) + 6)) + -30) <= (unsigned)*(byte*)((*(word*)(local11) + 5)))) {    // $9AEB
        if ((*(byte*)((*(word*)(local11) + 17)) & 64)) {    // $9AF6
        local9 = (local9 + *(byte*)((*(word*)(local11) + 16)));    // $9B01
        }
        }
L_9B02:
        local11 = (local11 + 2);    // $9B04
        phi_val_9b07 = (local10 + 1);    // $9B06
        local10 = phi_val_9b07;    // $9B07
    }
    return local9;    // $9B13
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank01.asm sub $9B14
// $9B14 load_prefecture_battle_stats
// (body @ $9B19)

word load_prefecture_battle_stats(word arg1) {
    cur_officer_count = build_officer_list(arg1, battle_ui_arg, deref_word);    // $9B24
    cur_men_total = list_sum_field16(arg1);    // $9B2C
    cur_ready_men = sum_ready_men(arg1);    // $9B34
    return sub_9B3B();    // $9B3A
}
