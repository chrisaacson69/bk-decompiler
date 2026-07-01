// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank00.asm sub $8003
// $8003 bank0_dispatch
// (body @ $8008)

word bank0_dispatch(void) {
    switch (os_mode) {    // $800B
    case 4:
    default:
L_801B:
        return title_menu();    // $801B
    case 3:
        endgame_dispatch();    // $801C
        goto L_801B;    // $801F
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank00.asm sub $8022
// $8022 load_palette_banked
// (body @ $8027)

word load_palette_banked(word arg1) {
    memmove(palette_buf, (fp - 32), 32);    // $8030
    memcpy_banked(2, 243, arg1, (fp - 32), 16);    // $803F
    if (palette_loaded) {    // $8046
    phi_ret_8061 = load_palette((fp - 32));    // $8051
    } else {
    phi_ret_8061 = memmove((fp - 32), palette_buf, 32);    // $805D
    }
L_8061:
    return phi_ret_8061;    // $8061
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank00.asm sub $8062
// $8062 text_mode_0
// (body @ $8067)

word text_mode_0(void) {
    return set_text_mode(0);    // $806C
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank00.asm sub $806D
// $806D text_mode_3
// (body @ $8072)

word text_mode_3(void) {
    return set_text_mode(3);    // $8077
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank00.asm sub $8078
// $8078 draw_main_window
// (body @ $807D)

word draw_main_window(void) {
    syscall_invoke_struct(6, 0, 143, 222);    // $8085
    return syscall_invoke_struct(7, 2, 3, 28, 24, 0, 0);    // $8096
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank00.asm sub $8097
// $8097 draw_menu_box
// (body @ $809C)

word draw_menu_box(word arg1) {
    syscall_invoke_struct(7, *(byte*)((((arg1 << 1) << 1) + tbl_menu_box_geom)), *(byte*)((((arg1 << 1) << 1) + 0x9390)), *(byte*)((((arg1 << 1) << 1) + 0x9391)), *(byte*)((((arg1 << 1) << 1) + 0x9392)), 148, 158);    // $80C7
    return syscall_invoke_struct(7, (*(byte*)((((arg1 << 1) << 1) + tbl_menu_box_geom)) + 1), (*(byte*)((((arg1 << 1) << 1) + 0x9390)) + 1), (*(byte*)((((arg1 << 1) << 1) + 0x9391)) + -2), (*(byte*)((((arg1 << 1) << 1) + 0x9392)) + -2), 0, 0);    // $80FC
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank00.asm sub $80FD
// $80FD draw_prompt_row23
// (body @ $8102)

word draw_prompt_row23(word arg1) {
    syscall_invoke_struct(7, 2, 23, 28, 4, 0, 0);    // $810B
    set_text_mode(0);    // $8110
    at_saved_cursor((16 - ((unsigned)sub_DDDA(arg1) >> 1)), 23);    // $8123
    return draw_label_de6c(arg1);    // $812C
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank00.asm sub $812D
// $812D draw_prompt_row24
// (body @ $8132)

word draw_prompt_row24(word arg1) {
    syscall_invoke_struct(7, 2, 23, 28, 4, 0, 0);    // $813B
    set_text_mode(0);    // $8140
    at_saved_cursor((16 - ((unsigned)sub_DDDA(arg1) >> 1)), 24);    // $8153
    return draw_label_de6c(arg1);    // $815C
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank00.asm sub $815D
// $815D draw_indexed_title
// (body @ $8162)

word draw_indexed_title(word arg1) {
    text_mode_0();    // $8162
    at_saved_cursor(4, 25);    // $8168
    return draw_titled_de64(msg_player_choose_which_character, *(byte*)&arg1);    // $8177
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank00.asm sub $8178
// $8178 draw_labeled_field
// (body @ $817D)

word draw_labeled_field(word arg1, word arg2, word arg3, word arg4) {
    set_text_mode(*(byte*)&arg3);    // $8181
    at_saved_cursor(*(byte*)&arg1, *(byte*)&arg2);    // $818D
    return draw_titled_de64(0x93BC, arg4);    // $8199
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank00.asm sub $819A
// $819A draw_numbered_field
// (body @ $819F)

word draw_numbered_field(word arg1, word arg2, word arg3, word arg4, word arg5) {
    set_text_mode(*(byte*)&arg4);    // $81A3
    at_saved_cursor(*(byte*)&arg1, *(byte*)&arg2);    // $81AF
    return draw_titled_de64(0x93C3, *(byte*)&arg3, arg5);    // $81C0
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank00.asm sub $81C1
// $81C1 a_button_pressed
// (body @ $81C6)

word a_button_pressed(void) {
    return (input_pending() && (read_input() == 1));    // $81D9
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank00.asm sub $81DA
// $81DA finalize_player_slots
// (body @ $81DF)

word finalize_player_slots(void) {
    local9 = 0x6005;    // $81E2
    local8 = 0x7A66;    // $81E6
    goto L_8240;    // $81E8
L_81EB:
    *(byte*)(fp - 1) = *(byte*)(((*(word*)(fp - 3) << 3) + local8));    // $81F2
    *(byte*)((*(word*)(fp - 3) + 0x7231)) = *(byte*)(fp - 1);    // $81FF
    *(byte*)((((*(byte*)(fp - 1) * 18) + local9) + 5)) = *(byte*)((((*(word*)(fp - 3) << 3) + local8) + 1));    // $8212
    *(byte*)((((*(byte*)(fp - 1) * 18) + local9) + 6)) = *(byte*)((((*(word*)(fp - 3) << 3) + local8) + 1));    // $8225
    memmove((((*(word*)(fp - 3) << 3) + local8) + 5), (((*(byte*)(fp - 1) * 18) + local9) + 7), 3);    // $8239
L_8240:
    *(word*)(fp - 3) = (*(word*)(fp - 3) + 1);    // $8240
    if (!(((unsigned)*(word*)(fp - 3) < (unsigned)7))) goto L_8257;    // $8246
    if ((*(byte*)(((*(word*)(fp - 3) << 3) + local8)) != 255)) goto L_81EB;    // $8254
L_8257:
    local9 = 0x6005;    // $825A
    while (*(word*)(fp - 3)) {    // $82AD
        memcpy_banked(1, 251, ((((unsigned)(local9 - 0x6005) / (unsigned)18) * 24) + 0x8017), &local10, 1);    // $827A
        if (((unsigned)((*(byte*)&local10 & 31) + 1100) <= (unsigned)turn_counter)) {    // $828B
        if (((*(byte*)((local9 + 17)) & 63) == 32)) goto L_82A6;    // $8298
        *(byte*)((local9 + 17)) = (*(byte*)((local9 + 17)) | 128);    // $82A5
        }
L_82A6:
        local9 = (local9 + 18);    // $82A9
        *(word*)(fp - 3) = (*(word*)(fp - 3) - 1);    // $82AD
    }
    return clear_nametable();    // $82B7
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank00.asm sub $82B8
// $82B8 draw_continue_status
// (body @ $82BD)

word draw_continue_status(void) {
    local10 = sub_8C27();    // $82C0
    local11 = (local10 ? 0 : 1);    // $82CA
    resume_flag = local11;    // $82CC
    if (local11) goto L_82E3;    // $82D0
    render_text(*(word*)((((local10 - 1) << 1) + tbl_savemsg_str)));    // $82DC
    goto L_8303;    // $82E0
L_82E3:
    draw_format(msg_c0game_level_c2, difficulty);    // $82EA
L_8303:
    draw_format(msg_c0start_year_c2_c0, turn_counter, *(word*)((((scenario - 1) << 1) + 0x93D1)));    // $82FF
    return local11;    // $8304
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank00.asm sub $8305
// $8305 show_continue_status
// (body @ $830A)

word show_continue_status(void) {
    local11 = draw_continue_status();    // $830D
    return local11;    // $830F
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank00.asm sub $8310
// $8310 ai_boost_ruler_men
// (body @ $8315)

word ai_boost_ruler_men(void) {
    local11 = 0;    // $8316
    do {    // $8317
        if (*(word*)(((local11 << 1) + 0x7243))) {    // $831E
        local10 = ((lord_turn_flag * 18) + 0x6005);    // $832B
        if (sub_matches_player2(local10)) goto L_8363;    // $8331
        *(byte*)(fp - 5) = *(byte*)((local10 + 16));    // $8338
        add_byte_clamped((fp - 5), (difficulty << 1), 100);    // $8346
        add_byte_clamped((fp - 5), (rand_mod(6) + 8), 100);    // $8357
        *(byte*)((local10 + 16)) = *(byte*)(fp - 5);    // $8362
        }
L_8363:
        local11 = (local11 + 1);    // $8365
    } while (((unsigned)local11 < (unsigned)11));    // $8369
    return ((unsigned)local11 < (unsigned)11);    // $836C
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank00.asm sub $836D
// $836D select_difficulty
// (body @ $8372)

word select_difficulty(void) {
    if (new_game_flag) {    // $8375
    draw_prompt_row23(msg_set_game_at_what_level);    // $837B
    set_cursor_xy(10, 25);    // $8382
    render_text(0x94B4);    // $8389
    do {    // $838D
        local11 = grid_select(5, 9, 25, 3, 0, 1);    // $839F
    } while ((local11 == 1));    // $83A4
    phi_val_83ac = local11;    // $83A8
    } else {
    phi_val_83ac = 3;    // $83AB
    }
L_83AC:
    difficulty = phi_val_83ac;    // $83AC
    deadline_turn = 0x0467;    // $83B2
    return 0x0467;    // $83B5
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank00.asm sub $83B6
// $83B6 roll_stat_display
// (body @ $83BB)

word roll_stat_display(word arg1, word arg2) {
    if (((unsigned)*(byte*)&arg2 > (unsigned)100)) {    // $83C1
    *(byte*)&arg2 = 100;    // $83C6
    }
L_83C9:
L_83CE:
    set_text_mode(3);    // $83CA
    *(byte*)(fp - 1) = ((rand_mod(11) + *(byte*)&arg2) + -6);    // $83DB
    if (((unsigned)*(byte*)(fp - 1) > (unsigned)100)) goto L_83CE;    // $83E4
    at_saved_cursor(12, ((*(byte*)&arg1 << 1) + 14));    // $83EE
    draw_titled_de64(0x94C2, *(byte*)(fp - 1));    // $83F9
    if (!(a_button_pressed())) goto L_83CE;    // $8400
    do {    // $8403
    } while (a_button_pressed());    // $8406
    set_text_mode(0);    // $840A
    at_saved_cursor(12, ((*(byte*)&arg1 << 1) + 14));    // $8415
    draw_titled_de64(0x94C6, *(byte*)(fp - 1));    // $8420
    return *(byte*)(fp - 1);    // $8427
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank00.asm sub $8428
// $8428 draw_stat_labels
// (body @ $842D)

word draw_stat_labels(void) {
    draw_labeled_field(3, 14, 2, msg_body);    // $8433
    draw_labeled_field(3, 16, 2, msg_strength);    // $843E
    draw_labeled_field(3, 18, 2, msg_dexterity);    // $8449
    draw_labeled_field(3, 20, 2, msg_wisdom);    // $8454
    draw_labeled_field(17, 15, 2, msg_integrity);    // $845F
    draw_labeled_field(17, 17, 2, msg_mercy);    // $846B
    return draw_labeled_field(17, 19, 2, msg_courage);    // $847B
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank00.asm sub $847C
// $847C create_player_officer
// (body @ $8481)

word create_player_officer(word arg1) {
    *(word*)(fp - 7) = 0x6005;    // $8484
    *(word*)(fp - 11) = 0x8004;    // $8489
    *(word*)(fp - 13) = 0x7A66;    // $848E
    *(word*)(fp - 9) = ((*(byte*)(((*(byte*)&arg1 << 3) + *(word*)(fp - 13))) * 18) + *(word*)(fp - 7));    // $849F
    text_mode_0();    // $84A1
    draw_char_map_cell(6, 6, *(word*)(fp - 9));    // $84AF
    at_saved_cursor(13, 6);    // $84B5
    draw_titled_de64(msg_player, (*(byte*)&arg1 + 1));    // $84C1
    at_saved_cursor(13, 8);    // $84C7
    draw_titled_de64(0x950B, load_char_record(*(word*)(fp - 9)));    // $84D5
    text_mode_3();    // $84D9
    draw_stat_labels();    // $84DC
    local11 = 0;    // $84E0
L_84E1:
    *(byte*)(fp - 3) = get_char_stat(*(word*)(fp - 9), local11);    // $84E8
    *(byte*)(((((*(byte*)&arg1 << 3) + *(word*)(fp - 13)) + local11) + 2)) = *(byte*)(fp - 3);    // $84FA
    at_saved_cursor(26, ((local11 << 1) + 15));    // $8501
    draw_titled_de64(0x9510, *(byte*)(fp - 3));    // $850C
    local11 = (local11 + 1);    // $8512
    if (((unsigned)local11 < (unsigned)3)) goto L_84E1;    // $8516
L_851C:
    fade_in();    // $8519
    draw_prompt_row24(msg_please_press_the_a_button);    // $851F
    *(byte*)(fp - 3) = *(byte*)((*(word*)(fp - 9) + 5));    // $8527
    *(byte*)((((*(byte*)&arg1 << 3) + *(word*)(fp - 13)) + 1)) = roll_stat_display(0, *(byte*)(fp - 3));    // $853D
    local11 = 0;    // $853F
L_8540:
    *(byte*)(fp - 3) = *(byte*)(((((*(byte*)(((*(byte*)&arg1 << 3) + *(word*)(fp - 13))) * 18) + *(word*)(fp - 7)) + local11) + 7));    // $8553
    *(byte*)(((((*(byte*)&arg1 << 3) + *(word*)(fp - 13)) + local11) + 5)) = roll_stat_display((local11 + 1), *(byte*)(fp - 3));    // $856D
    local11 = (local11 + 1);    // $8570
    if (((unsigned)local11 < (unsigned)3)) goto L_8540;    // $8574
    syscall_invoke_struct(7, 2, 23, 28, 3, 0, 0);    // $8580
    set_text_mode(0);    // $8585
    at_saved_cursor(4, 24);    // $858C
    draw_label_de6c(msg_is_this_all_right);    // $8593
    if (!(confirm_dialog())) goto L_851C;    // $859A
    return confirm_dialog();    // $859D
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank00.asm sub $859E
// $859E select_starting_officer
// (body @ $85A3)

word select_starting_officer(word arg1) {
    local11 = (*(byte*)((*(byte*)&arg1 + 0x984E)) - 1);    // $85AC
    local10 = 0;    // $85AE
    local9 = battle_ui_arg;    // $85B2
    local8 = 255;    // $85B6
    local7 = *(byte*)((((*(byte*)&arg1 * 7) + local9) + 0x9540));    // $85C3
    if (!(((unsigned)battle_ui_arg < (unsigned)4))) goto L_868C;    // $85C9
L_85CC:
    phi_val_868e = 11;    // $85CD
    goto L_868E;    // $85CD
L_85D0:
    local8 = local9;    // $85D1
    local5 = ((*(word*)((((*(byte*)&arg1 * 14) + (local9 << 1)) + tbl_scenario_officers)) * 24) + 0x8004);    // $85E8
    memcpy_banked(1, 251, local5, (fp - 46), 16);    // $85F4
    syscall_invoke_struct(7, 8, 22, 16, 1, 0, 0);    // $8601
    set_cursor_xy((16 - ((unsigned)sub_DDDA((fp - 46)) >> 1)), 22);    // $8617
L_8623:
    render_text((fp - 46));    // $861F
    local10 = read_input_repeat(10, local10);    // $8629
    switch (local10) {    // $862A
        case 0: goto L_8647;    // $862A
        case 1: goto L_86F6;    // $862A
        case 16: goto L_8651;    // $862A
        case 32: goto L_866D;    // $862A
        case 64: goto L_86B0;    // $862A
        case 128: goto L_86D3;    // $862A
        default: goto L_868F;    // $862A
    }    // $862A
L_8647:
    input_repeat_active = 0;    // $8648
    input_repeat_mode = 0;    // $864B
    goto L_868F;    // $864E
L_8651:
    input_repeat_mode = 1;    // $8652
    if (!(((unsigned)local9 > (unsigned)3))) goto L_868F;    // $8658
    local9 = 0;    // $865C
    local7 = *(byte*)((((*(byte*)&arg1 * 7) + local9) + 0x9540));    // $8669
    goto L_85CC;    // $866A
L_866D:
    input_repeat_mode = 1;    // $866E
    if (((unsigned)local9 < (unsigned)4)) {    // $8674
    if (((unsigned)local11 > (unsigned)3)) {    // $867A
    local9 = 4;    // $867E
    local7 = *(byte*)((((*(byte*)&arg1 * 7) + local9) + 0x9540));    // $868B
L_868C:
    phi_val_868e = 19;    // $868C
L_868E:
    local6 = phi_val_868e;    // $868E
    }
    }
L_868F:
    syscall_invoke_struct(9, 0, (local7 << 3), ((local6 << 3) - 1), 0, 226);    // $869E
    if ((local9 != local8)) goto L_85D0;    // $86A5
    wait_frames(3);    // $86A9
    goto L_8623;    // $86AD
L_86B0:
    input_repeat_mode = 1;    // $86B1
    if (!(((unsigned)local9 > (unsigned)0))) goto L_868F;    // $86B7
    local9 = (local9 - 1);    // $86BC
    local7 = *(byte*)((((*(byte*)&arg1 * 7) + local9) + 0x9540));    // $86C9
    if ((local9 != 3)) goto L_868F;    // $86CD
    goto L_85CC;    // $86D0
L_86D3:
    input_repeat_mode = 1;    // $86D4
    if (!(((unsigned)local9 < (unsigned)local11))) goto L_868F;    // $86DA
    local9 = (local9 + 1);    // $86DF
    local7 = *(byte*)((((*(byte*)&arg1 * 7) + local9) + 0x9540));    // $86EC
    if ((local9 != 4)) goto L_868F;    // $86F0
    goto L_868C;    // $86F3
L_86F6:
    syscall_invoke_struct(9, 0, 0, 248, 0, 0);    // $86FE
    battle_ui_arg = local9;    // $8703
    return (local9 + 1);    // $8708
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank00.asm sub $8709
// $8709 draw_candidate_roster
// (body @ $870E)

word draw_candidate_roster(word arg1, word arg2, word arg3) {
    *(word*)(fp - 95) = 0x6005;    // $8711
    *(word*)(fp - 99) = 0x8004;    // $8716
    *(word*)(fp - 103) = 0x7A66;    // $871B
    *(byte*)(fp - 57) = ((*(byte*)((*(byte*)&arg1 + 0x984E)) == 5) ? 1 : 0);    // $872F
    draw_main_window();    // $8732
    text_mode_0();    // $8735
    local11 = 0;    // $8739
L_873A:
    *(word*)(fp - 97) = ((*(byte*)((arg3 + local11)) * 18) + *(word*)(fp - 95));    // $8744
    *(byte*)(fp - 58) = *(byte*)((((*(byte*)(fp - 57) * 7) + local11) + 0x9568));    // $8752
    *(byte*)(fp - 59) = *(byte*)((local11 + 0x9576));    // $875B
    *(word*)(fp - 101) = ((*(byte*)((arg3 + local11)) * 24) + *(word*)(fp - 99));    // $8768
    if ((*(byte*)((arg3 + local11)) != 255)) {    // $8772
    }
L_878A:
    draw_char_map_cell(*(byte*)(fp - 58), *(byte*)(fp - 59), *(word*)(fp - 97));    // $8786
    local11 = (local11 + 1);    // $878C
    if (((unsigned)local11 < (unsigned)7)) goto L_873A;    // $8790
    syscall_invoke_struct(8, 7, 21, 18, 3, 0x957D, 0, syscall_invoke_struct(4, 2));    // $87A5
    memmove(palette_buf, (fp - 91), 32);    // $87B2
    memmove(0x955C, palette_buf, 8);    // $87BD
    memmove(0x9564, 0x79EE, 4);    // $87C8
    fade_in();    // $87CC
    text_mode_0();    // $87CF
    battle_ui_arg = 0;    // $87D3
    phi_val_88b9 = 0;    // $87D7
    goto L_88B9;    // $87D7
L_87DA:
    *(byte*)(fp - 55) = *(byte*)((*(byte*)&arg1 + 0x984E));    // $87E2
    draw_indexed_title((local10 + 1), *(byte*)(fp - 55));    // $87EC
    *(word*)(fp - 93) = select_starting_officer(*(byte*)&arg1);    // $87F8
    *(byte*)(fp - 56) = (*(word*)(fp - 93) - 1);    // $87FD
    if (!((*(byte*)((*(byte*)(fp - 56) + arg3)) != 255))) goto L_87DA;    // $880A
    *(word*)(fp - 97) = ((*(byte*)((*(byte*)(fp - 56) + arg3)) * 18) + *(word*)(fp - 95));    // $8819
    *(byte*)(((local10 << 3) + *(word*)(fp - 103))) = *(byte*)((*(byte*)(fp - 56) + arg3));    // $8828
    *(byte*)((*(byte*)(fp - 56) + arg3)) = 255;    // $8832
    *(byte*)(fp - 58) = *(byte*)((((*(byte*)(fp - 57) * 7) + *(byte*)(fp - 56)) + 0x9568));    // $8843
    *(byte*)(fp - 59) = *(byte*)((*(byte*)(fp - 56) + 0x9576));    // $884E
    syscall_invoke_struct(24, *(byte*)(fp - 58), *(byte*)(fp - 59), 5, 6, 0, (fp - 50), syscall_invoke_struct(4, 2));    // $8869
    *(word*)(fp - 54) = 0;    // $886E
    *(word*)(fp - 52) = (fp - 50);    // $8873
    goto L_8894;    // $8875
L_8878:
    *(byte*)(*(word*)(fp - 52)) = (*(byte*)(*(word*)(fp - 52)) & 63);    // $8880
    *(byte*)(*(word*)(fp - 52)) = (*(byte*)(*(word*)(fp - 52)) | -128);    // $8889
    *(word*)(fp - 52) = (*(word*)(fp - 52) + 1);    // $888D
    *(word*)(fp - 54) = (*(word*)(fp - 54) + 1);    // $8892
L_8894:
    if ((*(word*)(fp - 54) < 30)) goto L_8878;    // $8899
    syscall_invoke_struct(8, *(byte*)(fp - 58), *(byte*)(fp - 59), 5, 6, 0, (fp - 50), syscall_invoke_struct(4, 2));    // $88B3
    phi_val_88b9 = (local10 + 1);    // $88B8
L_88B9:
    local10 = phi_val_88b9;    // $88B9
    if (((unsigned)local10 <= (unsigned)*(byte*)&arg2)) goto L_87DA;    // $88C1
    memmove((fp - 91), palette_buf, 32);    // $88CD
    text_mode_3();    // $88D1
    return wait_frames_x9(3);    // $88D9
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank00.asm sub $88DA
// $88DA prompt_player_count
// (body @ $88DF)

word prompt_player_count(word arg1) {
    draw_prompt_row24(msg_how_many_players);    // $88E2
    set_cursor_xy(9, 25);    // $88E9
    phi_val_88ff = 0;    // $88EE
    while (((unsigned)local11 < (unsigned)(*(byte*)((*(byte*)&arg1 + 0x984E)) + 1))) {    // $88FF
        render_text(*(word*)(((local11 << 1) + tbl_playercount_str)));    // $88F9
        phi_val_88ff = (local11 + 1);    // $88FE
        local11 = phi_val_88ff;    // $88FF
    }
    do {    // $8910
        local10 = grid_select((*(byte*)((*(byte*)&arg1 + 0x984E)) + 1), 9, 25, 2, 0, 1);    // $892B
    } while ((local10 == 1));    // $8930
    *(byte*)(fp - 5) = (local10 - 1);    // $8935
    if (!(*(byte*)(fp - 5))) return 255;    // $893B
    return (*(byte*)(fp - 5) - 1);    // $8946
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank00.asm sub $8947
// $8947 load_scenario_data
// (body @ $894C)

word load_scenario_data(word arg1) {
    local11 = (0x77D2 - 0x6004);    // $8953
    if (*(byte*)&arg1) goto L_896C;    // $8957
    phi_ret_8995 = memcpy_banked(2, 247, 0xA004, 0x6004, local11);    // $8969
    goto L_8995;    // $8969
L_896C:
    draw_prompt_row24(msg_please_wait);    // $896F
    syscall_invoke_struct(5, ((*(byte*)&arg1 << 3) + 0x95ED));    // $897E
    syscall_invoke_struct(31, 4, 0x6004, local11);    // $8989
    phi_ret_8995 = syscall_invoke_struct(5, 0x95ED);    // $8991
L_8995:
    return phi_ret_8995;    // $8995
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank00.asm sub $8996
// $8996 select_scenario
// (body @ $899B)

word select_scenario(void) {
    *(byte*)&local11 = 0;    // $899C
    fade_out();    // $899F
    draw_main_window();    // $89A2
    text_mode_0();    // $89A5
    while (((unsigned)*(byte*)(fp - 1) < (unsigned)4)) {    // $89CA
        set_cursor_xy(3, ((*(byte*)(fp - 1) * 5) + 4));    // $89B4
        render_text(*(word*)(((*(byte*)(fp - 1) << 1) + tbl_scenario_str)));    // $89C2
        *(byte*)(fp - 1) = (*(byte*)(fp - 1) + 1);    // $89CA
    }
    render_text(0x97BF);    // $89D8
    text_mode_3();    // $89DC
    fade_in();    // $89DF
    draw_prompt_row24(msg_choose_which_scenario);    // $89E5
    local10 = grid_select(4, 2, 4, 0, 5, 4);    // $89FA
    if ((local10 == 1)) {    // $89FF
    fade_out();    // $8A02
    draw_main_window();    // $8A05
    return 255;    // $8A0B
    }
L_8A0C:
    *(byte*)&local11 = (local10 - 1);    // $8A0E
    text_mode_3();    // $8A11
    set_cursor_xy(3, ((*(byte*)&local11 * 5) + 4));    // $8A1C
    render_text(*(word*)(((*(byte*)&local11 << 1) + tbl_scenario_str)));    // $8A2A
    render_text(0x97DA);    // $8A31
    text_mode_0();    // $8A35
    load_scenario_data(*(byte*)&local11);    // $8A3C
    return *(byte*)&local11;    // $8A43
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank00.asm sub $8A44
// $8A44 setup_new_game
// (body @ $8A49)

word setup_new_game(void) {
    new_game_flag = 1;    // $8A4A
    *(byte*)(fp - 5) = select_scenario();    // $8A50
    if ((!((*(byte*)(fp - 5) != 255)))) return 0;    // $8A5A
    local11 = 0;    // $8A60
    do {    // $8A61
        *(byte*)((local11 + &local5)) = *(word*)((((*(byte*)(fp - 5) * 14) + (local11 << 1)) + tbl_scenario_officers));    // $8A78
        local11 = (local11 + 1);    // $8A7B
    } while (((unsigned)local11 < (unsigned)7));    // $8A7F
    *(byte*)(fp - 7) = 0;    // $8A83
    *(byte*)&local9 = prompt_player_count(*(byte*)(fp - 5));    // $8A8E
    if ((*(byte*)&local9 == 255)) {    // $8A98
    new_game_flag = 0;    // $8A9C
    return 1;    // $8AA0
    }
L_8AA1:
    fade_out();    // $8AA1
    draw_candidate_roster(*(byte*)(fp - 5), *(byte*)&local9, &local5);    // $8AB0
    event_win_b = 56;    // $8AB6
    phi_val_8ad5 = 0;    // $8ABA
    while (((unsigned)local10 <= (unsigned)*(byte*)&local9)) {    // $8AD5
        fade_out();    // $8ABD
        memmove(0x97DE, 0x79F2, 4);    // $8AC7
        draw_main_window();    // $8ACB
        create_player_officer(local10);    // $8ACF
        phi_val_8ad5 = (local10 + 1);    // $8AD4
        local10 = phi_val_8ad5;    // $8AD5
    }
    return 1;    // $8AE1
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank00.asm sub $8AE2
// $8AE2 new_game
// (body @ $8AE7)

word new_game(void) {
    local11 = setup_new_game();    // $8AEA
    if (local11) {    // $8AEC
    }
L_8AF2:
    select_difficulty();    // $8AEF
    return local11;    // $8AF3
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank00.asm sub $8AF4
// $8AF4 clear_player_slots
// (body @ $8AF9)

word clear_player_slots(void) {
    local10 = 0x7A66;    // $8AFC
    local11 = 0;    // $8AFE
    do {    // $8AFF
        *(byte*)(((local11 << 3) + local10)) = 255;    // $8B08
        *(byte*)((((local11 << 3) + local10) + 1)) = 0;    // $8B11
        local11 = (local11 + 1);    // $8B14
    } while (((unsigned)local11 < (unsigned)7));    // $8B18
    return ((unsigned)local11 < (unsigned)7);    // $8B1B
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank00.asm sub $8B1C
// $8B1C title_menu
// (body @ $8B21)

word title_menu(void) {
    play_music_if_enabled(2);    // $8B22
L_8B2B:
    set_sound_param(1);    // $8B27
    clear_player_slots();    // $8B2B
L_8B31:
    draw_main_window();    // $8B2E
    draw_menu_box(0);    // $8B32
    text_mode_0();    // $8B36
    local11 = 0;    // $8B3A
L_8B3B:
    draw_numbered_field(7, ((local11 << 1) + 11), (local11 + 1), 0, *(word*)(((local11 << 1) + tbl_mainmenu_str)));    // $8B4C
    local11 = (local11 + 1);    // $8B52
    if (((unsigned)local11 < (unsigned)2)) goto L_8B3B;    // $8B56
    text_mode_3();    // $8B59
    fade_in();    // $8B5C
L_8B66:
    draw_prompt_row23(msg_select_which_option);    // $8B62
    local10 = grid_select(2, 6, 11, 0, 2, 2);    // $8B77
    if ((local10 == 1)) goto L_8B66;    // $8B7C
    text_mode_0();    // $8B7F
    draw_numbered_field(7, (((local10 - 1) << 1) + 11), local10, 3, *(word*)((((local10 - 1) << 1) + tbl_mainmenu_str)));    // $8B93
    text_mode_3();    // $8B97
    *(byte*)&local9 = 0;    // $8B9B
    switch (local10) {    // $8B9F
    case 1:
        *(byte*)(fp - 5) = new_game();    // $8BAF
        *(byte*)&local9 = 1;    // $8BB3
    default:
L_8BB6:
        if (!(*(byte*)(fp - 5))) goto L_8B31;    // $8BB9
        syscall_invoke_struct(7, 2, 23, 28, 3, 0, 0);    // $8BC5
        at_saved_cursor(4, 23);    // $8BCC
        draw_label_de6c(msg_is_everything);    // $8BD3
        *(byte*)(fp - 7) = confirm_dialog();    // $8BDA
        fade_out();    // $8BDD
        if (!(*(byte*)(fp - 7))) goto L_8B2B;    // $8BE3
        if (*(byte*)&local9) {    // $8BE9
        finalize_player_slots();    // $8BEC
        ai_boost_ruler_men();    // $8BEF
        }
L_8BF5:
        rebuild_officer_lists();    // $8BF2
        text_mode_3();    // $8BF5
        set_sound_param(0);    // $8BF9
        clear_nametable();    // $8BFD
        phi_ret_8c11 = *(byte*)&local9;    // $8C03
        if (phi_ret_8c11) {    // $8C03
        phi_ret_8c11 = refresh_screen();    // $8C0D
        }
L_8C11:
        return phi_ret_8c11;    // $8C11
    case 2:
        *(byte*)(fp - 5) = show_continue_status();    // $8C15
        if (*(byte*)(fp - 5)) goto L_8BB6;    // $8C1B
        fade_out();    // $8C1E
        draw_main_window();    // $8C21
        goto L_8BB6;    // $8C24
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank00.asm sub $8CE9
// $8CE9 draw_the_end
// (body @ $8CEE)

word draw_the_end(void) {
    clear_nametable();    // $8CEE
    syscall_invoke_struct(8, 13, 8, 6, 4, 0xB456, 0xB46E, 243);    // $8CFF
    event_win_a = 22;    // $8D05
    event_win_c = 15;    // $8D09
    event_win_d = 48;    // $8D0E
    draw_fmt_de18(1);    // $8D12
    render_text(msg_koei_co_ltd);    // $8D19
    render_text(msg_made_in_japan);    // $8D20
    syscall_invoke_struct(7, 7, 14, 1, 1, 254, 95);    // $8D2E
L_8D35:
    fade_in();    // $8D32
    goto L_8D35;    // $8D35
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank00.asm sub $8D39
// $8D39 prompt_play_again
// (body @ $8D3E)

word prompt_play_again(void) {
    fade_in();    // $8D3E
    at_saved_cursor(4, 15);    // $8D43
    draw_label_de6c(msg_play_another_game);    // $8D4A
    local11 = confirm_dialog();    // $8D51
    fade_out();    // $8D52
    if (local11) goto L_8D5C;    // $8D56
L_8D5C:
    draw_the_end();    // $8D59
    pending_event = 5;    // $8D5D
    return 5;    // $8D60
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank00.asm sub $8D61
// $8D61 fade_wait_audio
// (body @ $8D66)

word fade_wait_audio(void) {
    fade_in();    // $8D66
    set_sound_param(0);    // $8D6A
    do {    // $8D6E
    } while (audio_is_playing());    // $8D71
    fade_out();    // $8D74
    return clear_nametable();    // $8D7A
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank00.asm sub $8D7B
// $8D7B draw_event_portrait
// (body @ $8D80)

word draw_event_portrait(word arg1, word arg2, word arg3) {
    syscall_invoke_struct(7, 2, 8, 28, 10, 139, 222);    // $8D8C
    syscall_invoke_struct(7, 3, 9, 26, 8, 0, 0);    // $8D98
    draw_char_map_cell(4, 10, captured_officer);    // $8DA8
    syscall_invoke_struct(8, 10, 10, 18, 6, 0xBB12, 0xBA24, 243);    // $8DBB
    draw_format(0x988D, arg1);    // $8DC3
    set_cursor_xy((16 - ((unsigned)sub_DDDA(arg2) >> 1)), 21);    // $8DD6
    render_text(arg2);    // $8DDB
    set_cursor_xy((16 - ((unsigned)sub_DDDA(arg3) >> 1)), 23);    // $8DEE
    render_text(arg3);    // $8DF3
    return fade_wait_audio();    // $8DFA
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank00.asm sub $8DFB
// $8DFB show_captured_msg
// (body @ $8E00)

word show_captured_msg(void) {
    sub_DD7F((fp - 26), 0x7937);    // $8E07
    sub_DDA6((fp - 26), msg_was);    // $8E12
    return draw_event_portrait(msg_one_day_the_goodshall_prevail, (fp - 26), msg_taken_prisoner);    // $8E24
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank00.asm sub $8E25
// $8E25 show_conquered_msg
// (body @ $8E2A)

word show_conquered_msg(void) {
    sub_DD7F((fp - 26), 0x7937);    // $8E31
    sub_DDA6((fp - 26), msg_has);    // $8E3C
    return draw_event_portrait(msg_do_not_grieveover_my_death, (fp - 26), msg_been_conquered);    // $8E4E
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank00.asm sub $8E4F
// $8E4F show_defeat_animation
// (body @ $8E54)

word show_defeat_animation(void) {
    fade_in();    // $8E54
    draw_map_cell(4, 6, 39);    // $8E62
    syscall_invoke_struct(8, 10, 6, 18, 6, 0xBB12, 0xBA24, 243);    // $8E75
    render_text(msg_r_imprisonthe_emperor);    // $8E7C
    memmove(0x79EA, 0x79EE, 4);    // $8E87
    load_palette(palette_buf);    // $8E8E
    syscall_invoke_struct(24, 4, 6, 5, 6, 0, (fp - 30), 243);    // $8EA0
    *(word*)(fp - 32) = 0;    // $8EA5
    do {    // $8EA7
        if ((*(byte*)((*(word*)(fp - 32) + (fp - 30))) & 192)) {    // $8EB4
        *(byte*)((*(word*)(fp - 32) + (fp - 30))) = ((*(byte*)((*(word*)(fp - 32) + (fp - 30))) & 63) | 128);    // $8ED0
        }
L_8ED1:
        *(word*)(fp - 32) = (*(word*)(fp - 32) + 1);    // $8ED4
    } while ((*(word*)(fp - 32) < 30));    // $8EDB
    syscall_invoke_struct(8, 4, 6, 5, 6, 0, (fp - 30), 243);    // $8EEB
    wait_frames_x9(20);    // $8EF1
    draw_map_cell(4, 18, 38);    // $8F01
    syscall_invoke_struct(8, 10, 18, 18, 6, 0xBB12, 0xBA24, 243);    // $8F15
    render_text(mem_98FE);    // $8F1C
    wait_frames_x9(30);    // $8F22
    fade_out();    // $8F26
    clear_nametable();    // $8F29
    load_palette_banked(0xB614);    // $8F2F
    syscall_invoke_struct(8, 10, 8, 12, 10, 0xB02A, 0xB0A2, 243);    // $8F41
    render_text(msg_the_empire_has_been_overrunby);    // $8F48
    return fade_wait_audio();    // $8F4F
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank00.asm sub $8F50
// $8F50 handle_capture_event
// (body @ $8F55)

word handle_capture_event(void) {
    play_music_if_enabled(16);    // $8F57
    set_sound_param(1);    // $8F5C
    if (((*(byte*)((captured_officer + 17)) & 63) == 32)) {    // $8F6C
    show_conquered_msg();    // $8F6F
    } else {
    }
L_8F78:
    show_captured_msg();    // $8F75
    if (slots7231_any_active()) {    // $8F7B
    pending_event = 0;    // $8F7F
    phi_ret_8f88 = 0;    // $8F82
    } else {
    phi_ret_8f88 = prompt_play_again();    // $8F85
    }
L_8F88:
    return phi_ret_8f88;    // $8F88
    }
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank00.asm sub $8F89
// $8F89 handle_conquered_event
// (body @ $8F8E)

word handle_conquered_event(void) {
    play_music_if_enabled(16);    // $8F90
    set_sound_param(1);    // $8F95
    show_defeat_animation();    // $8F99
    return prompt_play_again();    // $8F9F
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank00.asm sub $8FA0
// $8FA0 show_ruler_intro
// (body @ $8FA5)

word show_ruler_intro(void) {
    sub_DD7F((fp - 70), load_char_record(ending_ruler));    // $8FB1
    sub_DDA6((fp - 70), msg_we_meet_at_lastmy_champion);    // $8FBC
    syscall_invoke_struct(6, 0, 149, 158);    // $8FC8
    syscall_invoke_struct(7, 3, 3, 26, 24, 0, 0);    // $8FD5
    draw_map_cell(4, 4, 38);    // $8FE4
    syscall_invoke_struct(8, 9, 4, 18, 6, 0xBB12, 0xBA24, 243);    // $8FF7
    render_text(msg_in_china_s_history_has);    // $8FFE
    set_cursor_xy(10, 5);    // $9004
    draw_format(0x9A32, (fp - 70));    // $900F
    render_text(msg_push_any_button);    // $9016
    fade_in();    // $901A
    do {    // $901D
    } while (!(input_pending()));    // $9020
    return fade_out();    // $9026
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank00.asm sub $9027
// $9027 endgame_dispatch
// (body @ $902C)

word endgame_dispatch(void) {
    audio_reset();    // $902C
    status_active = 0;    // $9030
    ending_ruler = ((defeated_ruler_id * 18) + 0x6005);    // $903D
    ending_is_player = sub_matches_player2(ending_ruler);    // $9047
    clear_nametable();    // $904A
    fade_out();    // $904D
    if ((pending_event != 4)) goto L_9061;    // $9055
    if (!(ending_is_player)) goto L_9061;    // $905B
L_9061:
    show_ruler_intro();    // $905E
    clear_nametable();    // $9061
    set_text_mode(0);    // $9065
    switch (pending_event) {    // $906C
        case 2: goto L_907D;    // $906C
        case 3: goto L_9084;    // $906C
        case 4: goto L_908A;    // $906C
        default: goto L_9090;    // $906C
    }    // $906C
L_907D:
L_9080:
    handle_capture_event();    // $907D
    return clear_nametable();    // $9083
L_9084:
    handle_conquered_event();    // $9084
    goto L_9080;    // $9087
L_908A:
    victory_sequence();    // $908A
    goto L_9080;    // $908D
L_9090:
    draw_the_end();    // $9090
    goto L_9080;    // $9093
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank00.asm sub $9096
// $9096 busy_wait20
// (body @ $909B)

word busy_wait20(void) {
    local11 = 0;    // $909C
    do {    // $909D
        local11 = (local11 + 1);    // $909F
    } while ((local11 < 20));    // $90A4
    return (local11 < 20);    // $90A7
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank00.asm sub $90A8
// $90A8 anim_falling_sprite
// (body @ $90AD)

word anim_falling_sprite(void) {
    local11 = 16;    // $90AF
    local10 = 32;    // $90B2
    wait_frames_x9(20);    // $90B5
    while ((local11 < 112)) {    // $90D1
        syscall_invoke_struct(9, 60, local11, local10, 1, 58);    // $90C4
        busy_wait20();    // $90C8
        local11 = (local11 + 1);    // $90CD
        local10 = (local10 + 1);    // $90D0
    }
    return syscall_invoke_struct(9, 60, 0, 248, 0, 0);    // $90E5
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank00.asm sub $90E6
// $90E6 victory_fireworks
// (body @ $90EB)

word victory_fireworks(void) {
    fade_out();    // $90EB
    wait_frames_x9(20);    // $90F0
    clear_nametable();    // $90F4
    syscall_invoke_struct(5, 0x9AD0);    // $90FB
    load_palette(0x9AD8);    // $9102
    fade_out();    // $9106
    syscall_invoke_struct(8, 2, 3, 12, 24, 0, 0xAECA, 243);    // $9116
    syscall_invoke_struct(8, 0, 30, 32, 2, 0, 0xAFEA, 243);    // $9128
    local11 = 0;    // $912D
    local8 = 0;    // $912F
L_9130:
    local9 = 0;    // $9131
L_9132:
    local6 = *(byte*)((((local8 * 12) + local9) + 0x9A4C));    // $913C
    if (local6) {    // $913E
    syscall_invoke_struct(9, local11, ((local9 + 2) << 3), (((local8 + 12) << 3) - 1), 0, local6);    // $9150
    local11 = (local11 + 1);    // $9156
    }
L_9157:
    local9 = (local9 + 1);    // $9159
    if (((unsigned)local9 < (unsigned)12)) goto L_9132;    // $915D
    local8 = (local8 + 1);    // $9162
    if (((unsigned)local8 < (unsigned)11)) goto L_9130;    // $9166
    syscall_invoke_struct(23, 1, 0, 15, 31);    // $9170
    fade_in();    // $9174
    *(byte*)&local5 = 0;    // $9178
    *(byte*)(fp - 13) = 1;    // $917C
    local4 = 0xB1E7;    // $9182
    local11 = 0;    // $9184
L_9185:
    local8 = 0;    // $9186
L_9187:
    syscall_invoke_struct(7, 18, ((unsigned)local11 % (unsigned)30), 9, 1, 0, 0);    // $9193
    *(byte*)&local5 = (*(byte*)&local5 + 1);    // $919B
    if (((unsigned)*(byte*)&local5 > (unsigned)239)) {    // $91A5
    *(byte*)&local5 = 0;    // $91A9
    *(byte*)(fp - 13) = (*(byte*)(fp - 13) ^ 1);    // $91B2
    }
L_91B5:
    syscall_invoke_struct(18, 0, 0, *(byte*)(fp - 13), *(byte*)&local5);    // $91C1
    wait_frames(2);    // $91C6
    syscall_invoke_struct(8, 18, ((unsigned)(local11 + 29) % (unsigned)30), 9, 1, local4, 0xB1DE, 241);    // $91DD
    local8 = (local8 + 1);    // $91E3
    if (((unsigned)local8 < (unsigned)8)) goto L_9187;    // $91E7
    local4 = (local4 + 9);    // $91EE
    local11 = (local11 + 1);    // $91F1
    if (((unsigned)local11 < (unsigned)144)) goto L_9185;    // $91F7
    anim_falling_sprite();    // $91FA
L_9202:
    set_sound_param(0);    // $91FE
    if (audio_is_playing()) goto L_9202;    // $9205
    fade_out();    // $9208
    syscall_invoke_struct(18, 0, 0, 0, 0);    // $9211
    syscall_invoke_struct(23, 0, 0, 0, 0);    // $921B
    local11 = 0;    // $9220
L_9221:
    syscall_invoke_struct(9, local11, 0, 248, 0, 0);    // $9229
    local11 = (local11 + 1);    // $922F
    if (((unsigned)local11 < (unsigned)64)) goto L_9221;    // $9234
    return draw_the_end();    // $923A
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank00.asm sub $923B
// $923B show_victory_titles
// (body @ $9240)

word show_victory_titles(void) {
    clear_nametable();    // $9240
    local11 = 0;    // $9244
    do {    // $9245
        fade_out();    // $9245
        clear_nametable();    // $9248
        wait_frames_x9(20);    // $924D
        load_palette_banked(*(word*)(((local11 << 1) + tbl_victory_pal)));    // $9259
        syscall_invoke_struct(8, 10, 8, 12, 10, *(word*)(((local11 << 1) + tbl_victory_gfx)), *(word*)(((local11 << 1) + 0x9AFE)), 243);    // $9275
        draw_format(*(word*)(((local11 << 1) + tbl_victory_fmt)), load_char_record(ending_ruler));    // $9289
        fade_in();    // $928D
        wait_frames_x9(70);    // $9292
        local11 = (local11 + 1);    // $9298
    } while ((local11 < 3));    // $929C
    return (local11 < 3);    // $929F
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank00.asm sub $92A0
// $92A0 show_dynasty_restored
// (body @ $92A5)

word show_dynasty_restored(void) {
    fade_out();    // $92A5
    clear_nametable();    // $92A8
    play_music_if_enabled(19);    // $92AD
    set_sound_param(0);    // $92B2
    load_palette_banked(0xB684);    // $92B9
    syscall_invoke_struct(8, 10, 6, 12, 10, 0xB524, 0xB59C, 243);    // $92CB
    local11 = ((unsigned)(32 - (sub_DDDA(load_char_record(ending_ruler)) + 9)) >> 1);    // $92E3
    draw_format(msg_in_the_year, turn_counter);    // $92EA
    set_cursor_xy(local11, 20);    // $92F1
    draw_format(msg_restored, load_char_record(ending_ruler));    // $9300
    render_text(msg_peace_to_the_country_by);    // $9307
    render_text(msg_defeating_the_evil_gao_qiu);    // $930E
    fade_in();    // $9312
    do {    // $9315
    } while (audio_is_playing());    // $9318
    wait_frames_x9(20);    // $931D
    fade_out();    // $9321
    wait_frames_x9(10);    // $9325
    phi_ret_9332 = ending_is_player;    // $932C
    if (phi_ret_9332) goto L_9332;    // $932C
    phi_ret_9332 = draw_the_end();    // $932F
L_9332:
    return phi_ret_9332;    // $9332
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank00.asm sub $9333
// $9333 victory_sequence
// (body @ $9338)

word victory_sequence(void) {
    render_text_2x(0x9C04);    // $933B
    clear_nametable();    // $933F
    syscall_invoke_struct(1, 0, 1);    // $9345
    show_dynasty_restored(ending_is_player);    // $934C
    phi_ret_9366 = ending_is_player;    // $9353
    if (phi_ret_9366) {    // $9353
    play_music_if_enabled(15);    // $9357
    set_sound_param(1);    // $935C
    show_victory_titles();    // $9360
    phi_ret_9366 = victory_fireworks();    // $9363
    }
L_9366:
    return phi_ret_9366;    // $9366
}
