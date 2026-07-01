// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank10.asm sub $A003
// $A003 battle_ui_dispatch
// (body @ $A008)

word battle_ui_dispatch(void) {
    switch (battle_ui_arg) {    // $A00B
    case 1:
        return cmd_battle_attack();    // $A041
    case 2:
        return cmd_battle_actions();    // $A045
    case 3:
        return cmd_battle_replenish();    // $A049
    case 4:
        return cmd_battle_move();    // $A04D
    case 6:
        return cmd_battle_transfer();    // $A051
    case 5:
        return cmd_battle_retreat();    // $A055
    case 8:
        redeploy_units();    // $A056
        return 1;    // $A05A
    case 7:
        return deploy_reinforcements();    // $A05E
    case 18:
        draw_battle_window();    // $A05F
        return 1;    // $A063
    case 19:
        return battle_message_scroll();    // $A067
    case 20:
        show_battle_targets();    // $A068
        return 1;    // $A06C
    case 21:
        battle_flash_effect();    // $A06D
        return 1;    // $A071
    case 22:
        scroll_battle_map();    // $A072
        return 1;    // $A076
    case 9:
    case 10:
    case 11:
    case 12:
    case 13:
    case 14:
    case 15:
    case 16:
    case 17:
    default:
        return 1;    // $A077
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank10.asm sub $A078
// $A078 prompt_duel_if_adjacent
// (body @ $A07D)

word prompt_duel_if_adjacent(word arg1) {
    if (has_enemy_adjacent(*(byte*)((arg1 + 5)), *(byte*)((arg1 + 6)))) {    // $A089
    draw_message_row();    // $A08C
    render_text(msg_you_areadjacentto_theenemy_attack);    // $A092
    if (confirm_prompt()) {    // $A099
    do_duel(arg1);    // $A09D
    return 1;    // $A0A2
    }
    }
L_A0A3:
    return 0;    // $A0A4
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank10.asm sub $A0A5
// $A0A5 do_move_officer
// (body @ $A0AA)

word do_move_officer(word arg1, word arg2) {
    local6 = *(word*)(arg1);    // $A0AC
    local8 = (((unsigned)*(byte*)((local6 + 5)) / (unsigned)25) + (arg2 ? 6 : 8));    // $A0BF
    local7 = (((unsigned)*(byte*)((local6 + 5)) / (unsigned)25) + (arg2 ? 6 : 8));    // $A0C0
    move_target_dir = 0;    // $A0C2
L_A0C5:
    if (((unsigned)local8 > (unsigned)2)) goto L_A0E6;    // $A0C8
    goto L_A181;    // $A0CB
L_A0CE:
    sub_byte_saturating((local6 + 5), 1);    // $A0D2
    if (officer_routed(arg1)) {    // $A0DB
    }
L_A0E4:
    draw_unit(arg1, 0);    // $A0E0
    return 1;    // $A0E5
L_A0E6:
    msg_and_prompt();    // $A0E6
    draw_format(msg_remaining_c2c0, local8);    // $A0ED
    local11 = *(byte*)((arg1 + 5));    // $A0F4
    local10 = *(byte*)((arg1 + 6));    // $A0F8
    local9 = select_move_target(0);    // $A0FE
    if ((select_move_target(0) == 255)) goto L_A181;    // $A103
    if (!(pay_cell_cost(arg1, local9, &local8))) goto L_A0C5;    // $A117
    if (escape_check(arg1, local9)) goto L_A13F;    // $A120
    move_unit_cursor(arg1);    // $A124
    wait_frames_x9(2);    // $A129
    cur_cell_x = local11;    // $A12E
    cur_cell_y = local10;    // $A132
    move_unit_cursor(arg1);    // $A136
    local8 = 0;    // $A13B
    goto L_A17A;    // $A13C
L_A13F:
    move_unit_cursor(arg1);    // $A140
    if (!(arg2)) goto L_A150;    // $A145
    if (prompt_duel_if_adjacent(arg1)) goto L_A181;    // $A14D
L_A150:
    if (is_overwhelmed(arg1)) {    // $A155
    phi_a17d_0 = msg_we_havebeenstopped_bythe_enemy;    // $A15B
    } else {
    if (!((cell_terrain(local11, local10) != 16))) goto L_A0C5;    // $A167
    if (!((cell_terrain(cur_cell_x, cur_cell_y) == 16))) goto L_A0C5;    // $A177
L_A17A:
    phi_a17d_0 = mem_B6E0;    // $A17A
    }
L_A17D:
L_A181:
    msg_and_wait(phi_a17d_0);    // $A17D
    if (((unsigned)local8 < (unsigned)local7)) goto L_A0CE;    // $A184
    return 0;    // $A188
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank10.asm sub $A189
// $A189 cmd_battle_attack
// (body @ $A18E)

word cmd_battle_attack(void) {
    do {    // $A18E
        draw_action_prompt();    // $A18E
        toggle_cursor_sprite(1);    // $A192
        render_text(msg_regular_chargechoosewhich_typefor);    // $A199
        draw_char_at(7, cur_officer);    // $A1A1
        local11 = grid_select(2, (msg_win_x + 1), (msg_win_y + 2), 0, 1, 2);    // $A1BE
        if (((local11 == 1))) return 0;    // $A1C3
        local11 = (local11 - 1);    // $A1CA
        draw_action_prompt();    // $A1CB
        draw_format(0xB789, *(word*)(((local11 << 1) + 0xB73C)));    // $A1D9
    } while (!(do_move_officer(cur_roster_node, local11)));    // $A1E5
    return 1;    // $A1E9
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank10.asm sub $A1EA
// $A1EA select_adjacent_enemy
// (body @ $A1EF)

word select_adjacent_enemy(word arg1) {
    msg_and_prompt();    // $A1EF
    move_target_dir = 0;    // $A1F3
    do {    // $A1F6
        local11 = select_move_target(0);    // $A1FB
        if ((!((select_move_target(0) != 255)))) return 0;    // $A200
        local10 = enemy_in_dir(*(byte*)((arg1 + 5)), *(byte*)((arg1 + 6)), local11);    // $A212
    } while (!(enemy_in_dir(*(byte*)((arg1 + 5)), *(byte*)((arg1 + 6)), local11)));    // $A213
    return local10;    // $A217
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank10.asm sub $A21C
// $A21C do_duel_command
// (body @ $A221)

word do_duel_command(word arg1) {
    draw_message_row();    // $A221
    local11 = select_adjacent_enemy(arg1);    // $A229
    if (!(select_adjacent_enemy(arg1))) return 0;    // $A22A
    if ((cell_terrain(*(byte*)((local11 + 5)), *(byte*)((local11 + 6))) == 8)) {    // $A23D
    msg_and_wait(msg_the_enemyis_holedup_in_thecastle);    // $A243
    return 0;    // $A248
    }
L_A249:
    cmd_duel(arg1, local11);    // $A252
    return 1;    // $A257
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank10.asm sub $A258
// $A258 redraw_battle_grid
// (body @ $A25D)

word redraw_battle_grid(void) {
    blink_callback = 0;    // $A25E
    local10 = 0;    // $A262
L_A263:
    local11 = 0;    // $A264
L_A265:
    if (cell_reachable(local11, local10)) {    // $A26B
    }
L_A274:
    refresh_cell(local11, local10);    // $A270
    local11 = (local11 + 1);    // $A276
    if (((unsigned)local11 < (unsigned)14)) goto L_A265;    // $A27A
    local10 = (local10 + 1);    // $A27F
    if (((unsigned)local10 < (unsigned)12)) goto L_A263;    // $A283
    set_unit_screen_pos(work_cell_x, work_cell_y);    // $A28E
    blink_callback = anim_frame;    // $A295
    return anim_frame;    // $A298
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank10.asm sub $A299
// $A299 restore_after_battle_ui
// (body @ $A29E)

word restore_after_battle_ui(void) {
    hide_message_box();    // $A29E
    syscall_invoke_struct(1, 0, 1);    // $A2A4
    return syscall_invoke_struct(8, 0, 0, 32, 30, 0, battle_sprite_h4, 1);    // $A2B8
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank10.asm sub $A2B9
// $A2B9 confirm_surrender
// (body @ $A2BE)

word confirm_surrender(word arg1) {
    toggle_cursor_sprite(0);    // $A2BF
    hide_command_box();    // $A2C3
    hide_message_box();    // $A2C6
    syscall_invoke_struct(24, 0, 0, 32, 30, 0, battle_sprite_h4, 1);    // $A2D6
    fade_out();    // $A2DA
    syscall_invoke_struct(1, 1, 1);    // $A2E0
    clear_nametable();    // $A2E4
    redraw_battle_grid();    // $A2E7
    fade_in();    // $A2EA
    draw_action_prompt();    // $A2ED
    render_text(msg_magic);    // $A2F3
    render_text(msg_are_yousure);    // $A2FA
    if (confirm_prompt()) {    // $A301
    restore_after_battle_ui();    // $A304
    call_in_bank(2, 226, msg_sure, arg1);    // $A30F
    return 1;    // $A314
    }
L_A315:
    restore_after_battle_ui();    // $A315
    enter_battle_ui(18);    // $A31A
    return 0;    // $A31F
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank10.asm sub $A320
// $A320 do_charge_command
// (body @ $A325)

word do_charge_command(word arg1) {
    move_target_dir = 0;    // $A326
L_A329:
    msg_and_prompt();    // $A329
    set_cursor_xy((msg_win_x + 1), (msg_win_y + 6));    // $A336
    draw_format(msg_c2volleysremaining_c0, *(byte*)((arg1 + 3)));    // $A341
    local11 = select_move_target(0);    // $A34A
    if ((!((select_move_target(0) != 255)))) return 0;    // $A34F
    if (((unsigned)move_cursor_dir(*(byte*)((arg1 + 5)), *(byte*)((arg1 + 6)), local11) >= (unsigned)17)) goto L_A329;    // $A364
    local10 = move_cursor_dir(cur_cell_x, cur_cell_y, local11);    // $A372
    if ((local10 == 255)) goto L_A329;    // $A378
    if (cell_side_occupied(cur_cell_x, cur_cell_y, player_side)) goto L_A329;    // $A388
    resolve_charge_attack(arg1);    // $A393
    return 1;    // $A398
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank10.asm sub $A399
// $A399 do_duel
// (body @ $A39E)

word do_duel(word arg1) {
    local11 = select_adjacent_enemy(arg1);    // $A3A3
    if (select_adjacent_enemy(arg1)) {    // $A3A4
    animate_clash(*(byte*)((arg1 + 5)), *(byte*)((arg1 + 6)), *(byte*)((local11 + 5)), *(byte*)((local11 + 6)), stat_tier(arg1, 0));    // $A3BE
    resolve_duel(arg1, local11);    // $A3CB
    return 1;    // $A3D0
    }
L_A3D1:
    return 0;    // $A3D2
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank10.asm sub $A3D3
// $A3D3 ai_eval_move_flags
// (body @ $A3D8)

word ai_eval_move_flags(word arg1, word arg2) {
    local11 = *(word*)(arg1);    // $A3DA
    if (has_enemy_adjacent(*(byte*)((arg1 + 5)), *(byte*)((arg1 + 6)))) {    // $A3E7
    *(word*)(arg2) = 1;    // $A3EC
    arg2->gold = 1;    // $A3F1
    }
L_A3F2:
    if (((unsigned)*(byte*)((arg1 + 3)) > (unsigned)0)) {    // $A3F7
    arg2->next2 = 1;    // $A3FE
    }
L_A3FF:
    phi_ret_a442 = (fire_mode == 1);    // $A404
    if (phi_ret_a442) {    // $A404
    phi_ret_a442 = ((unsigned)officer_stat(local11, 2) >= (unsigned)80);    // $A410
    if (phi_ret_a442) {    // $A410
    phi_ret_a442 = ((unsigned)*(byte*)((local11 + 5)) >= (unsigned)50);    // $A419
    if (phi_ret_a442) {    // $A419
    mark_reachable(arg1, officer_stat(local11, 2));    // $A42B
    phi_ret_a442 = sum_battle_power();    // $A43A
    if (phi_ret_a442) {    // $A43A
    arg2->next4 = 1;    // $A441
    phi_ret_a442 = 1;    // $A441
    }
    }
    }
    }
L_A442:
    return phi_ret_a442;    // $A442
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank10.asm sub $A443
// $A443 cmd_battle_actions
// (body @ $A448)

word cmd_battle_actions(void) {
    sub_DD5C(&local5, 8, 0);    // $A44E
L_A45D:
    ai_eval_move_flags(cur_roster_node, &local5);    // $A459
    draw_action_prompt();    // $A45D
    toggle_cursor_sprite(1);    // $A461
    render_text(msg_attack);    // $A468
    local10 = 0;    // $A46D
L_A46E:
    draw_format(0xB814, (*(word*)(((local10 << 1) + &local5)) ? 0 : 3), *(word*)(((local10 << 1) + 0xB7E9)));    // $A48B
    local10 = (local10 + 1);    // $A491
    if (((unsigned)local10 < (unsigned)4)) goto L_A46E;    // $A495
    render_text(msg_c0_do_which);    // $A49B
L_A4A7:
    draw_char_at(6, cur_officer);    // $A4A3
    local11 = grid_select(4, (msg_win_x + 1), (msg_win_y + 2), 0, 1, 4);    // $A4C0
    if (((local11 == 1))) return 0;    // $A4C5
    local11 = (local11 - 1);    // $A4CC
    if (!(*(word*)(((local11 << 1) + &local5)))) goto L_A4A7;    // $A4D6
    draw_action_prompt();    // $A4D9
    draw_format(0xB839, *(word*)(((local11 << 1) + 0xB7E9)));    // $A4E7
    switch (local11) {    // $A4EC
    case 0:
        phi_val_a502 = do_duel(cur_roster_node);    // $A4FE
L_A502:
        local9 = phi_val_a502;    // $A502
    default:
        if (!(local9)) goto L_A45D;    // $A504
        return 1;    // $A508
    case 1:
        phi_val_a502 = do_charge_command(cur_roster_node);    // $A510
        goto L_A502;    // $A510
    case 2:
        phi_val_a502 = confirm_surrender(cur_roster_node);    // $A51A
        goto L_A502;    // $A51A
    case 3:
        phi_val_a502 = do_duel_command(cur_roster_node);    // $A524
        goto L_A502;    // $A524
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank10.asm sub $A527
// $A527 cmd_battle_replenish
// (body @ $A52C)

word cmd_battle_replenish(void) {
    draw_action_prompt();    // $A52C
    render_text(msg_are_yousure_b840);    // $A532
    if (!(confirm_prompt())) return 0;    // $A539
    replenish_troops(cur_roster_node);    // $A548
    return 1;    // $A54D
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank10.asm sub $A54E
// $A54E any_adjacent_targeted
// (body @ $A553)

word any_adjacent_targeted(word arg1) {
    local11 = 0;    // $A554
    do {    // $A555
        move_cursor_dir(*(byte*)((arg1 + 5)), *(byte*)((arg1 + 6)), local11);    // $A55E
        if (!(!(cell_targeted(cur_cell_x, cur_cell_y)))) return 1;    // $A56C
        local11 = (local11 + 1);    // $A573
    } while (((unsigned)local11 < (unsigned)7));    // $A577
    return 0;    // $A57B
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank10.asm sub $A57C
// $A57C place_unit_manual
// (body @ $A581)

word place_unit_manual(word arg1) {
    local11 = list77df_elem(player_side);    // $A588
    highlight_zone(0, *(byte*)(local11));    // $A58D
    cur_cell_y = 0;    // $A592
    cur_cell_x = 0;    // $A595
    draw_action_prompt();    // $A598
    render_text(msg_brother_placewhere);    // $A59E
    draw_char_at(2, roster_leader(player_side));    // $A5AB
L_A5B7:
    draw_char_at(5, *(word*)(arg1));    // $A5B3
    if (!(read_move_input())) goto L_A5B7;    // $A5BA
    if (!((*(byte*)((((cur_cell_y * 14) + cur_cell_x) + 0x7C94)) == *(byte*)(local11)))) goto L_A5B7;    // $A5D0
    if (cell_side_occupied(cur_cell_x, cur_cell_y, 2)) goto L_A5B7;    // $A5DE
    place_unit_cursor(arg1);    // $A5E2
    hide_message_box();    // $A5E6
    return highlight_zone(1, *(byte*)(local11));    // $A5F1
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank10.asm sub $A5F5
// $A5F5 draw_officer_status_line
// (body @ $A5FA)

word draw_officer_status_line(word arg1, word arg2) {
    if ((*(byte*)((arg1 + 4)) & 240)) {    // $A601
    memcpy_banked(1, 251, ((((unsigned)(arg2 - 0x6005) / (unsigned)18) * 24) + 0x8017), (fp - 1), 1);    // $A61D
    *(word*)(fp - 3) = (*(byte*)(fp - 1) & 128);    // $A628
    draw_format(msg_s_ispreparing, (*(word*)(fp - 3) ? 0xB888 : 0xB88B));    // $A63C
    return 1;    // $A641
    }
L_A642:
    return 0;    // $A643
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank10.asm sub $A644
// $A644 deploy_menu
// (body @ $A649)

word deploy_menu(void) {
    local9 = 1;    // $A64A
    local10 = collect_officers(1, 0);    // $A658
    sort_ptrs_by_16(call_in_bank(2, 240, 0xAC4A, 1, 0));    // $A661
    list_array_remove(local10, roster_leader(1), 0);    // $A674
    sub_DD5C(battle_multi_flag, 70, 0);    // $A67E
    hide_command_box();    // $A682
    hide_message_box();    // $A685
    deploy_win_x = (((unsigned)unit_scr_x > (unsigned)15) ? 1 : 19);    // $A696
    local6 = (deploy_win_x + 1);    // $A69D
    syscall_invoke_struct(24, deploy_win_x, 2, 12, 27, deploy_sprite_chr, battle_sprite_h3, 1);    // $A6AE
    syscall_invoke_struct(8, deploy_win_x, 2, 12, 27, 0xB15C, 0xB3E4, 246);    // $A6C3
    deploy_page = 0;    // $A6C8
L_A6D3:
    draw_deploy_grid(officer_list_buf, 1);    // $A6CF
    syscall_invoke_struct(7, local6, 25, 10, 3, 0, 0);    // $A6DB
    set_cursor_xy(local6, 25);    // $A6E2
    draw_format(msg_rcall_whofor_help, (local6 + 32));    // $A6ED
    local11 = select_deploy_slot(local10);    // $A6F6
    menu_init_flag = 1;    // $A6F8
    if ((local11 != 255)) goto L_A71C;    // $A700
    local9 = 0;    // $A704
    goto L_A779;    // $A705
L_A708:
    spend_move_pts(local8);    // $A710
    place_unit_manual(local7);    // $A715
    goto L_A7A6;    // $A719
L_A71C:
    local8 = *(word*)(((local11 << 1) + 0x7947));    // $A723
    local7 = find_roster_node(local8);    // $A730
    syscall_invoke_struct(7, local6, 25, 10, 3, 0, 0);    // $A739
    set_cursor_clamped(local6, 25);    // $A740
    if (!((*(word*)((side1_officer + 3)) != local8))) goto L_A75F;    // $A74B
    if (!(recruit_officer_ui(local8, 38))) goto L_A768;    // $A75C
L_A75F:
    if (!(draw_officer_status_line(local7, local8))) goto L_A770;    // $A765
L_A768:
    delay_abortable(1);    // $A769
    goto L_A6D3;    // $A76D
L_A770:
    *(byte*)((local7 + 2)) = (*(byte*)((local7 + 2)) | 48);    // $A778
L_A779:
    menu_init_flag = 0;    // $A77A
    syscall_invoke_struct(8, deploy_win_x, 2, 12, 27, deploy_sprite_chr, battle_sprite_h3, 1);    // $A78C
    if (local9) goto L_A708;    // $A791
    set_unit_screen_pos(work_cell_x, work_cell_y);    // $A79C
L_A7A6:
    enter_battle_ui(18);    // $A7A2
    return local9;    // $A7A7
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank10.asm sub $A7A8
// $A7A8 do_ranged_command
// (body @ $A7AD)

word do_ranged_command(word arg1) {
    render_text(msg_are_yousure_b8a6);    // $A7B0
    if (confirm_prompt()) {    // $A7B7
    resolve_ranged_attack(arg1);    // $A7C2
    return 1;    // $A7C7
    }
L_A7C8:
    return 0;    // $A7C9
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank10.asm sub $A7CA
// $A7CA do_move_command
// (body @ $A7CF)

word do_move_command(word arg1) {
    *(word*)(fp - 7) = *(word*)(arg1);    // $A7D1
    *(byte*)(fp - 5) = officer_stat(*(word*)(fp - 7), 2);    // $A7DA
    move_target_dir = 0;    // $A7DE
L_A7E1:
    draw_message_row();    // $A7E1
    msg_and_prompt();    // $A7E4
    local11 = select_move_target(0);    // $A7EC
    if ((!((select_move_target(0) != 255)))) return 0;    // $A7F1
    local10 = move_cursor_dir(*(byte*)((arg1 + 5)), *(byte*)((arg1 + 6)), local11);    // $A803
    if ((local10 == 255)) goto L_A7E1;    // $A809
    if (cell_side_occupied(cur_cell_x, cur_cell_y, player_side)) goto L_A7E1;    // $A819
    spend_stamina(*(word*)(fp - 7));    // $A825
    if (try_move_to_cell(*(byte*)(fp - 5), cur_cell_x, cur_cell_y)) {    // $A83E
    phi_a84a_0 = msg_you_madea_goodfireball;    // $A844
    } else {
    phi_a84a_0 = msg_youcouldn_tmake_agoodfireball;    // $A847
    }
L_A84A:
    msg_and_wait(phi_a84a_0);    // $A84A
    draw_unit(arg1, 0);    // $A850
    return 1;    // $A855
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank10.asm sub $A856
// $A856 ai_eval_action_flags2
// (body @ $A85B)

word ai_eval_action_flags2(word arg1, word arg2) {
    local11 = *(word*)(arg1);    // $A85D
    local10 = (local11 + 7);    // $A860
    if (((unsigned)*(byte*)((local10 + 2)) >= (unsigned)60)) {    // $A867
    if (((unsigned)fire_mode < (unsigned)2)) {    // $A86F
    *(word*)(arg2) = 1;    // $A874
    }
    }
L_A875:
    if (((unsigned)*(byte*)((local10 + 1)) >= (unsigned)40)) {    // $A87B
    if (any_adjacent_targeted(arg1)) {    // $A883
    arg2->next2 = 1;    // $A88A
    }
    }
L_A88B:
    phi_ret_a8cb = (player_side == 1);    // $A890
    if (phi_ret_a8cb) {    // $A890
    phi_ret_a8cb = (collect_officers(1, 1) < 10);    // $A8A2
    if (phi_ret_a8cb) {    // $A8A2
    phi_ret_a8cb = (collect_officers(1, 0) > 0);    // $A8B4
    if (phi_ret_a8cb) {    // $A8B4
    phi_ret_a8cb = ((unsigned)count_zone_cells(*(byte*)(side1_officer), 0) > (unsigned)0);    // $A8C3
    if (phi_ret_a8cb) {    // $A8C3
    arg2->next4 = 1;    // $A8CA
    phi_ret_a8cb = 1;    // $A8CA
    }
    }
    }
    }
L_A8CB:
    return phi_ret_a8cb;    // $A8CB
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank10.asm sub $A8CC
// $A8CC cmd_battle_move
// (body @ $A8D1)

word cmd_battle_move(void) {
    sub_DD5C(&local6, 6, 0);    // $A8D7
L_A8E6:
    ai_eval_action_flags2(cur_roster_node, &local6);    // $A8E2
    draw_action_prompt();    // $A8E6
    toggle_cursor_sprite(1);    // $A8EA
    render_text(msg_special);    // $A8F1
    local10 = 0;    // $A8F6
L_A8F7:
    draw_format(0xB91C, (*(word*)(((local10 << 1) + &local6)) ? 0 : 3), *(word*)(((local10 << 1) + 0xB8F0)));    // $A914
    local10 = (local10 + 1);    // $A91A
    if (((unsigned)local10 < (unsigned)3)) goto L_A8F7;    // $A91E
    render_text(msg_c0_do_which_b927);    // $A924
L_A930:
    draw_char_at(5, cur_officer);    // $A92C
    local11 = grid_select(3, (msg_win_x + 1), (msg_win_y + 2), 0, 1, 3);    // $A949
    if (((local11 == 1))) return 0;    // $A94E
    local11 = (local11 - 1);    // $A955
    if (!(*(word*)(((local11 << 1) + &local6)))) goto L_A930;    // $A95F
    draw_action_prompt();    // $A962
    if (((unsigned)local11 < (unsigned)2)) {    // $A968
    }
L_A97A:
    draw_format(0xB941, *(word*)(((local11 << 1) + 0xB8F0)));    // $A976
    switch (local11) {    // $A97B
    case 0:
        phi_val_a993 = do_move_command(cur_roster_node);    // $A98F
L_A993:
        local9 = phi_val_a993;    // $A993
    default:
        if (!(local9)) goto L_A8E6;    // $A995
        return 1;    // $A999
    case 1:
        phi_val_a993 = do_ranged_command(cur_roster_node);    // $A9A1
        goto L_A993;    // $A9A1
    case 2:
        phi_val_a993 = deploy_menu(cur_roster_node);    // $A9AB
        goto L_A993;    // $A9AB
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank10.asm sub $A9AE
// $A9AE draw_officer_panel
// (body @ $A9B3)

word draw_officer_panel(word arg1, word arg2) {
    local11 = *(word*)(((arg1 << 1) + 0x7947));    // $A9BA
    local10 = ((((unsigned)(local11 - 0x6005) / (unsigned)18) * 24) + 0x8004);    // $A9CA
    local9 = find_roster_node(local11);    // $A9D7
    memcpy_banked(1, 251, ((((unsigned)(local11 - 0x6005) / (unsigned)18) * 24) + 0x8018), (fp - 15), 3);    // $A9F1
    local8 = (fp - 15);    // $A9F8
    local7 = (local11 + 7);    // $A9FB
    syscall_invoke_struct(7, (deploy_win_x + 1), (deploy_win_y + 1), 10, 25, 0, 0);    // $AA0C
    draw_char_map_cell((deploy_win_x + 2), (deploy_win_y + 1), local11);    // $AA22
    draw_fmt_de18(0);    // $AA27
    draw_char_tiles((deploy_win_x + 1), 9, 0, local11);    // $AA33
    if (((*(byte*)((local11 + 17)) & 63) == 3)) goto L_AA85;    // $AA40
    if ((*(byte*)((local11 + 17)) & 63)) {    // $AA4A
    syscall_invoke_struct(7, (deploy_win_x + 1), 11, 10, 1, 232, 0);    // $AA5A
    set_cursor_xy((deploy_win_x + 3), 11);    // $AA64
    render_text(msg_serves);    // $AA6B
    }
L_AA85:
    draw_char_tiles((deploy_win_x + 1), 12, 0, ((*(byte*)((local11 + 3)) * 18) + 0x6005));    // $AA81
    *(word*)(fp - 17) = 0;    // $AA86
    do {    // $AA88
        syscall_invoke_struct(8, (deploy_win_x + 1), ((*(word*)(fp - 17) << 1) + 14), 2, 2, *(word*)(((*(word*)(fp - 17) << 1) + 0xB948)), *(word*)(((*(word*)(fp - 17) << 1) + 0xB95C)), 243);    // $AAAA
        syscall_invoke_struct(8, (deploy_win_x + 6), ((*(word*)(fp - 17) << 1) + 14), 2, 2, *(word*)((((*(word*)(fp - 17) + 5) << 1) + 0xB948)), *(word*)((((*(word*)(fp - 17) + 5) << 1) + 0xB95C)), 243);    // $AAD2
        *(word*)(fp - 17) = (*(word*)(fp - 17) + 1);    // $AAD9
    } while ((*(word*)(fp - 17) < 5));    // $AADF
    set_cursor_clamped((deploy_win_x + 3), 14);    // $AAE8
    draw_format_2x(0xB98F, (deploy_win_x + 35));    // $AAF5
    draw_format_2x(0xB994, *(byte*)((local11 + 5)), *(byte*)(local7), *(byte*)((local7 + 1)), *(byte*)((local7 + 2)), *(byte*)((list77df_elem(arg2) + 2)));    // $AB13
    set_cursor_clamped((deploy_win_x + 8), 14);    // $AB1D
    draw_format_2x(0xB9AC, (deploy_win_x + 40));    // $AB2A
    draw_format_2x(0xB9B1, *(byte*)((local11 + 16)), *(byte*)(local8), *(byte*)((local8 + 1)), *(byte*)((local8 + 2)), *(byte*)((list77df_elem(arg2) + 1)));    // $AB49
    draw_format_2x(0xB9C9, (deploy_win_x + 33));    // $AB56
    if (officer_captured(local9)) {    // $AB5F
    }
L_AB78:
    syscall_invoke_struct(8, (deploy_win_x + 8), 4, 2, 2, 0xA538, 0xA53C, 243);    // $AB74
    phi_ret_ab96 = officer_charged(local9);    // $AB7D
    if (phi_ret_ab96) {    // $AB7D
    phi_ret_ab96 = syscall_invoke_struct(8, (deploy_win_x + 8), 7, 2, 2, 0xA540, 0xA544, 243);    // $AB92
    }
L_AB96:
    return phi_ret_ab96;    // $AB96
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank10.asm sub $AB97
// $AB97 focus_officer
// (body @ $AB9C)

word focus_officer(word arg1) {
    set_unit_screen_pos(*(byte*)((arg1 + 5)), *(byte*)((arg1 + 6)));    // $ABA4
    return toggle_cursor_sprite(1);    // $ABAD
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank10.asm sub $ABAE
// $ABAE deploy_select_ui
// (body @ $ABB3)

word deploy_select_ui(word arg1, word arg2) {
    local11 = (deploy_win_x + 1);    // $ABB7
    syscall_invoke_struct(7, local11, 3, 10, 25, 0, 0);    // $ABC0
    set_cursor_xy(local11, 3);    // $ABC6
    draw_format(0xB9CE, (arg2 ? 2 : 3), *(word*)(((arg2 << 1) + 0xB970)));    // $ABDF
    deploy_page = 0;    // $ABE4
    draw_deploy_grid(officer_list_buf, 1);    // $ABEB
    set_cursor_xy(local11, 25);    // $ABF2
    draw_format(msg_rlook_atwho, (local11 + 32));    // $ABFD
    return select_deploy_slot(arg1);    // $AC06
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank10.asm sub $AC07
// $AC07 merge_ptr_arrays
// (body @ $AC0C)

word merge_ptr_arrays(word arg1, word arg2) {
    while (*(word*)(arg1)) {    // $AC12
        arg1 = (arg1 + 2);    // $AC11
    }
    while (*(word*)(arg2)) {    // $AC27
        arg1 = (arg1 + 2);    // $AC1C
        arg2 = (arg2 + 2);    // $AC22
        *(word*)((arg1 + -2)) = *(word*)((arg2 + -2));    // $AC26
    }
    *(word*)(arg1) = 0;    // $AC2E
    return 0;    // $AC2F
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank10.asm sub $AC30
// $AC30 cmd_battle_transfer
// (body @ $AC35)

word cmd_battle_transfer(void) {
    local11 = 0;    // $AC36
L_AC41:
    sub_DD5C(battle_multi_flag, 70, 0);    // $AC3D
    focus_officer(cur_roster_node);    // $AC44
    draw_action_prompt();    // $AC48
    toggle_cursor_sprite(1);    // $AC4C
    draw_format(msg_s_choosewhich, mem_B970, mem_B972);    // $AC59
    *(word*)(fp - 86) = (msg_win_x + 1);    // $AC61
    local10 = grid_select(2, *(word*)(fp - 86), (msg_win_y + 2), 0, 1, 2);    // $AC79
    if ((local10 != 1)) goto L_ACB4;    // $AC7E
    if (!(local11)) goto L_ACB2;    // $AC82
    toggle_cursor_sprite(0);    // $AC86
    syscall_invoke_struct(7, *(word*)(fp - 86), (msg_win_y + 2), 10, 8, 0, 0);    // $AC96
    set_cursor_xy(*(word*)(fp - 86), (msg_win_y + 2));    // $ACA1
    render_text(msg_finishedviewing);    // $ACA8
    if (!(confirm_prompt())) goto L_AC41;    // $ACAF
L_ACB2:
    return local11;    // $ACB3
L_ACB4:
    local10 = (local10 - 1);    // $ACB6
    if (local11) goto L_ACEC;    // $ACB8
    if ((local10 == player_side)) goto L_ACEC;    // $ACC0
    syscall_invoke_struct(7, *(word*)(fp - 86), (msg_win_y + 2), 10, 8, 0, 0);    // $ACCF
    set_cursor_xy(*(word*)(fp - 86), (msg_win_y + 2));    // $ACDA
    render_text(msg_are_yousure_ba1a);    // $ACE1
    local11 = confirm_prompt();    // $ACE8
    if (!(confirm_prompt())) goto L_AC41;    // $ACE9
L_ACEC:
    local8 = collect_officers(local10, 0);    // $ACF9
    sort_ptrs_by_16(call_in_bank(2, 240, 0xAC4A, local10, 0));    // $AD02
    memmove(officer_list_buf, (fp - 84), 72);    // $AD0F
    local7 = collect_officers(local10, 1);    // $AD20
    sort_ptrs_by_16(call_in_bank(2, 240, 0xAC4A, local10, 1));    // $AD29
    local8 = (local8 + local7);    // $AD31
    merge_ptr_arrays(officer_list_buf, (fp - 84));    // $AD39
    list_array_remove(local8, roster_leader(local10), 0);    // $AD4C
    toggle_cursor_sprite(0);    // $AD51
    hide_command_box();    // $AD55
    hide_message_box();    // $AD58
    deploy_win_x = (((unsigned)unit_scr_x > (unsigned)15) ? 1 : 19);    // $AD69
    *(word*)(fp - 86) = (deploy_win_x + 1);    // $AD70
    syscall_invoke_struct(24, deploy_win_x, 2, 12, 27, deploy_sprite_chr, battle_sprite_h3, 1);    // $AD82
L_AD9B:
    syscall_invoke_struct(8, deploy_win_x, 2, 12, 27, 0xB15C, 0xB3E4, 246);    // $AD97
    local9 = deploy_select_ui(local8, local10);    // $ADA1
    if (!((deploy_select_ui(local8, local10) == 255))) goto L_ADCA;    // $ADA6
L_ADA9:
    syscall_invoke_struct(8, deploy_win_x, 2, 12, 27, deploy_sprite_chr, battle_sprite_h3, 1);    // $ADB8
    draw_battle_window();    // $ADBC
    move_cursor_sprite();    // $ADBF
    toggle_cursor_sprite(0);    // $ADC3
    goto L_AC41;    // $ADC7
L_ADCA:
    local6 = find_roster_node(*(word*)(((local9 << 1) + 0x7947)));    // $ADDD
    if (officer_routed(local6)) {    // $ADE3
    focus_officer(local6);    // $ADE7
    } else {
    }
L_ADF3:
    toggle_cursor_sprite(0);    // $ADEF
    *(word*)(fp - 86) = (((unsigned)unit_scr_x > (unsigned)15) ? 1 : 19);    // $AE01
    if (((((unsigned)unit_scr_x > (unsigned)15) ? 1 : 19) != deploy_win_x)) {    // $AE07
    syscall_invoke_struct(8, deploy_win_x, 2, 12, 27, deploy_sprite_chr, battle_sprite_h3, 1);    // $AE19
    deploy_win_x = *(word*)(fp - 86);    // $AE1F
    *(word*)(fp - 86) = (*(word*)(fp - 86) + 1);    // $AE25
    syscall_invoke_struct(24, deploy_win_x, 2, 12, 27, deploy_sprite_chr, battle_sprite_h3, 1);    // $AE37
    }
L_AE50:
    syscall_invoke_struct(8, deploy_win_x, 2, 12, 27, 0xB15C, 0xB3E4, 246);    // $AE4C
    draw_officer_panel(local9, local10);    // $AE52
    set_cursor_xy((deploy_win_x + 1), 25);    // $AE5D
L_AE68:
    render_text(msg_look_atanotherhero_y_n);    // $AE64
    switch (syscall_invoke_struct(15, 0)) {    // $AE6E
        case 64: goto L_AE7B;    // $AE6E
        case 128: goto L_ADA9;    // $AE6E
        default: goto L_AE68;    // $AE6E
    }    // $AE6E
L_AE7B:
    toggle_cursor_sprite(0);    // $AE7C
    goto L_AD9B;    // $AE80
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank10.asm sub $AE83
// $AE83 confirm_dispatch
// (body @ $AE88)

word confirm_dispatch(void) {
    toggle_cursor_sprite(0);    // $AE89
    draw_message_row();    // $AE8D
    render_text(msg_are_yousure_y_n);    // $AE93
    return yes_no_input();    // $AE9A
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank10.asm sub $AE9B
// $AE9B select_reinforce_source
// (body @ $AEA0)

word select_reinforce_source(word arg1) {
    draw_format(msg_sis_forcedto_flee_flee_where, ((roster_leader(player_side) == *(word*)(arg1)) ? msg_everyone : msg_hero));    // $AEBC
    phi_val_af11 = 0;    // $AEC1
    goto L_AF11;    // $AEC1
L_AEC4:
    phi_push_af29 = local11;    // $AEC5
    goto L_AF29;    // $AEC5
L_AEC8:
    local7 = ((((((unsigned)local11 >> 2) << 1) << 1) + msg_win_x) + 3);    // $AED2
    local6 = (((local11 & 3) + msg_win_y) + 6);    // $AEDB
    set_cursor_xy(local7, local6);    // $AEDE
    if ((*(byte*)(list77df_elem(player_side)) == local8)) {    // $AEEF
    } else {
    }
L_AF07:
    draw_format(0xBA85, (*(word*)(((local8 * 24) + 0x7350)) ? 2 : 0), (local8 + 1));    // $AF0B
    phi_val_af11 = (local11 + 1);    // $AF10
L_AF11:
    local11 = phi_val_af11;    // $AF11
    local8 = *(word*)(((local11 << 1) + 0x7F0A));    // $AF19
    if ((local8 != 255)) goto L_AEC8;    // $AF1F
    if (((unsigned)local11 < (unsigned)4)) goto L_AEC4;    // $AF25
    phi_push_af29 = 4;    // $AF28
L_AF29:
    local7 = grid_select(local11, (msg_win_x + 2), (msg_win_y + 6), 4, 1, phi_push_af29);    // $AF42
    if (((local7 == 1))) return 255;    // $AF47
    return *(word*)((((local7 - 1) << 1) + 0x7F0A));    // $AF56
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank10.asm sub $AF57
// $AF57 draw_retreat_prompt
// (body @ $AF5C)

word draw_retreat_prompt(void) {
    draw_action_prompt();    // $AF5C
    return render_text(msg_flee);    // $AF66
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank10.asm sub $AF67
// $AF67 cmd_battle_retreat
// (body @ $AF6C)

word cmd_battle_retreat(void) {
    if ((player_side == 1)) {    // $AF71
    draw_retreat_prompt();    // $AF74
    render_text(msg_flee_toneighbor_ingprefecture);    // $AF7A
    if (confirm_prompt()) goto L_AFAB;    // $AF81
    draw_action_prompt();    // $AF84
    render_text(msg_within);    // $AF8A
    if (confirm_dispatch()) {    // $AF91
    unit_enter_prefecture(cur_roster_node, *(byte*)(side1_officer));    // $AFA3
    return 1;    // $AFA8
    }
L_AFA9:
    return 0;    // $AFAA
    }
L_AFAB:
    if (find_reinforcements(cur_roster_node)) goto L_AFD0;    // $AFB2
    if (player_side) goto L_AFC1;    // $AFB8
    draw_retreat_prompt();    // $AFBB
    goto L_AFC4;    // $AFBE
L_AFC1:
L_AFC4:
    draw_message_row();    // $AFC1
    render_text(msg_c3there_isnowhere_toflee_to);    // $AFC7
    draw_prompt_2x();    // $AFCB
    return 0;    // $AFCF
L_AFD0:
    draw_action_prompt();    // $AFD0
    render_text(msg_neighbor);    // $AFD6
    local11 = select_reinforce_source(cur_roster_node);    // $AFE1
    if ((select_reinforce_source(cur_roster_node) != 255)) {    // $AFE6
    if (confirm_dispatch()) {    // $AFEC
    unit_enter_prefecture(cur_roster_node, local11);    // $AFFA
    return 1;    // $AFFF
    }
    }
L_B000:
    return 0;    // $B001
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank10.asm sub $B002
// $B002 redeploy_units
// (body @ $B007)

word redeploy_units(void) {
    local8 = list77df_elem(player_side);    // $B00E
    set_unit_screen_pos(0, 0);    // $B011
    highlight_zone(0, *(byte*)(local8));    // $B019
    cur_cell_x = 0;    // $B01E
    cur_cell_y = 0;    // $B022
    phi_val_b0b1 = 0x7947;    // $B028
    goto L_B0B1;    // $B028
L_B02B:
    local9 = find_roster_node(local10);    // $B037
    if (officer_routed(local9)) {    // $B03D
    if ((player_side == 1)) {    // $B045
    }
L_B054:
    spend_move_pts(local10);    // $B050
    draw_action_prompt();    // $B054
    render_text(msg_brother_deploywhere);    // $B05A
    draw_char_tiles((msg_win_x + 1), (msg_win_y + 2), 0, *(word*)((local8 + 3)));    // $B06D
L_B081:
    draw_char_tiles((msg_win_x + 1), (msg_win_y + 5), 0, local10);    // $B07D
    if (!(read_move_input())) goto L_B081;    // $B084
    if (!((*(byte*)((((cur_cell_y * 14) + cur_cell_x) + 0x7C94)) == *(byte*)(local8)))) goto L_B081;    // $B09A
    if (!(cell_free(cur_cell_x, cur_cell_y))) goto L_B081;    // $B0A7
    }
L_B0AF:
    place_unit_cursor(local9);    // $B0AB
    phi_val_b0b1 = (local11 + 2);    // $B0B0
L_B0B1:
    local11 = phi_val_b0b1;    // $B0B1
    local10 = *(word*)(local11);    // $B0B4
    if (*(word*)(local11)) goto L_B02B;    // $B0B5
    hide_message_box();    // $B0B8
    return highlight_zone(1, *(byte*)(local8));    // $B0C3
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank10.asm sub $B0C7
// $B0C7 deploy_reinforcements
// (body @ $B0CC)

word deploy_reinforcements(void) {
    local9 = collect_officers(1, 1);    // $B0D9
    local8 = collect_officers(1, 0);    // $B0E7
    sort_ptrs_by_16(call_in_bank(2, 240, 0xAC4A, 1, 0));    // $B0F0
    list_array_remove(local8, roster_leader(1), 0);    // $B103
    local7 = count_zone_cells(*(byte*)(side1_officer), 0);    // $B111
    sub_DD5C(battle_multi_flag, 70, 0);    // $B118
    hide_command_box();    // $B11C
    hide_message_box();    // $B11F
    deploy_win_x = (((unsigned)unit_scr_x > (unsigned)15) ? 1 : 19);    // $B130
    local4 = (deploy_win_x + 1);    // $B137
    syscall_invoke_struct(24, deploy_win_x, 2, 12, 27, deploy_sprite_chr, battle_sprite_h3, 1);    // $B148
    syscall_invoke_struct(8, deploy_win_x, 2, 12, 27, 0xB15C, 0xB3E4, 246);    // $B15D
    deploy_page = 0;    // $B162
    draw_deploy_grid(officer_list_buf, 1);    // $B169
    local10 = local9;    // $B16E
    goto L_B21A;    // $B16F
L_B172:
    syscall_invoke_struct(7, local4, 25, 10, 3, 0, 0);    // $B17A
    set_cursor_xy(local4, 25);    // $B181
    render_text(msg_send_whoto_battle);    // $B188
    local11 = select_deploy_slot(local8);    // $B191
    menu_init_flag = 1;    // $B193
    if ((local11 != 255)) goto L_B1AB;    // $B19B
    if (((unsigned)local10 > (unsigned)0)) goto L_B226;    // $B1A1
    menu_init_flag = 0;    // $B1A5
    goto L_B21A;    // $B1A8
L_B1AB:
    local6 = *(word*)(((local11 << 1) + 0x7947));    // $B1B2
    syscall_invoke_struct(7, local4, 25, 10, 3, 0, 0);    // $B1BB
    set_cursor_clamped(local4, 25);    // $B1C2
    if ((*(word*)((side1_officer + 3)) != local6)) {    // $B1CD
    if (recruit_officer_ui(local6, 38)) goto L_B1E9;    // $B1DE
    delay_abortable(1);    // $B1E2
    } else {
    if (!((*(word*)(((local11 << 1) + 0x7E8C)) == 1))) goto L_B206;    // $B1F2
    local10 = (local10 - 1);    // $B1F7
    local7 = (local7 + 1);    // $B1FA
    goto L_B214;    // $B203
L_B206:
    local10 = (local10 + 1);    // $B208
    local7 = (local7 - 1);    // $B20B
L_B214:
    *(word*)(((local11 << 1) + 0x7E8C)) = 1;    // $B214
    }
L_B21A:
    draw_deploy_label(local11);    // $B216
    if (!(((unsigned)local10 < (unsigned)10))) goto L_B226;    // $B21D
    if (((unsigned)local7 > (unsigned)0)) goto L_B172;    // $B223
L_B226:
    menu_init_flag = 0;    // $B227
    if ((local9 == local10)) {    // $B22D
    syscall_invoke_struct(8, deploy_win_x, 2, 12, 27, deploy_sprite_chr, battle_sprite_h3, 1);    // $B23F
    return 0;    // $B244
    }
L_B245:
    local11 = 0;    // $B246
    local5 = 0x7947;    // $B24A
    while (*(word*)(local5)) {    // $B277
        if ((*(word*)(((local11 << 1) + 0x7E8C)) == 1)) {    // $B257
        *(byte*)((find_roster_node(local6) + 2)) = (*(byte*)((find_roster_node(local6) + 2)) | 16);    // $B26D
        }
L_B26E:
        local11 = (local11 + 1);    // $B270
        local5 = (local5 + 2);    // $B274
        local6 = *(word*)(local5);    // $B279
    }
    syscall_invoke_struct(8, deploy_win_x, 2, 12, 27, deploy_sprite_chr, battle_sprite_h3, 1);    // $B28C
    return 1;    // $B291
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank10.asm sub $B292
// $B292 draw_battle_info
// (body @ $B297)

word draw_battle_info(void) {
    if (!(cmd_window_open)) return cmd_window_open;    // $B29A
    local11 = (deploy_win_x + 5);    // $B2A2
    set_cursor_xy((deploy_win_x + 1), 10);    // $B2A9
    render_text(msg_c3atk_c2defc0);    // $B2B0
    draw_format(0xBB44, *(word*)((side0_officer + 5)));    // $B2BD
    set_cursor_xy((deploy_win_x + 7), 12);    // $B2C7
    draw_format(0xBB48, *(word*)((side1_officer + 5)));    // $B2D4
    draw_battle_status();    // $B2D8
    set_cursor_xy((deploy_win_x + 2), 4);    // $B2E1
    draw_format(0xBB4C, battle_turn);    // $B2EC
    syscall_invoke_struct(7, (deploy_win_x + 7), 4, 1, 1, ai_scratch_0[fire_mode], ai_scratch_4[fire_mode]);    // $B30B
    return syscall_invoke_struct(7, (deploy_win_x + 9), 4, 1, 1, (ai_action + 158), 30);    // $B325
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank10.asm sub $B326
// $B326 draw_battle_window
// (body @ $B32B)

word draw_battle_window(void) {
    if (!(((unsigned)unit_scr_x > (unsigned)17))) goto L_B338;    // $B331
    goto L_B348;    // $B335
L_B338:
L_B348:
    local11 = (((unsigned)unit_scr_x < (unsigned)14) ? 19 : deploy_win_x);    // $B348
    if (!(cursor_shown)) goto L_B35A;    // $B34C
    if ((msg_win_y >= 15)) goto L_B35A;    // $B354
L_B35A:
    hide_message_box();    // $B357
    if (cmd_window_open) goto L_B3E8;    // $B35D
    syscall_invoke_struct(24, local11, 2, 12, 16, deploy_sprite_chr, battle_sprite_h0, 1);    // $B36E
    syscall_invoke_struct(8, local11, 2, 12, 16, 0xB018, 0xB2A0, 246);    // $B381
    cmd_window_open = 1;    // $B386
    deploy_win_x = local11;    // $B38A
    deploy_win_y = 2;    // $B38E
    set_cursor_xy((local11 + 1), 3);    // $B395
    draw_format(0xBB9E, (local11 + 33));    // $B3A0
    draw_format(0xBBA3, turn_counter, *(word*)((((scenario - 1) << 1) + 0xBB56)));    // $B3B5
    draw_format(0xBBB0, (*(byte*)(side1_officer) + 1));    // $B3C2
    draw_prefecture_tiles((local11 + 4), 5, 0, battle_prefecture);    // $B3CE
    draw_char_tiles((local11 + 1), 7, 0, *(word*)((battle_prefecture + 22)));    // $B3DE
    phi_ret_b442 = draw_battle_info();    // $B3E5
    goto L_B442;    // $B3E5
L_B3E8:
    phi_ret_b442 = (local11 != deploy_win_x);    // $B3ED
    if (!(phi_ret_b442)) goto L_B442;    // $B3ED
    syscall_invoke_struct(24, deploy_win_x, 2, 12, 16, battle_sprite_h3, battle_sprite_h4, 1);    // $B400
    syscall_invoke_struct(8, deploy_win_x, 2, 12, 16, deploy_sprite_chr, battle_sprite_h0, 1);    // $B413
    syscall_invoke_struct(24, local11, 2, 12, 16, deploy_sprite_chr, battle_sprite_h0, 1);    // $B425
    syscall_invoke_struct(8, local11, 2, 12, 16, battle_sprite_h3, battle_sprite_h4, 1);    // $B436
    deploy_win_x = local11;    // $B43B
    deploy_win_y = 2;    // $B43F
    phi_ret_b442 = 2;    // $B43F
L_B442:
    return phi_ret_b442;    // $B442
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank10.asm sub $B443
// $B443 battle_message_scroll
// (body @ $B448)

word battle_message_scroll(void) {
    phi_val_b449 = 0;    // $B448
L_B449:
    local6 = phi_val_b449;    // $B449
    local8 = (msg_win_x + 1);    // $B44E
    local10 = (msg_win_x + 1);    // $B44F
    local7 = (msg_win_y + 1);    // $B454
    local9 = (msg_win_y + 1);    // $B455
    syscall_invoke_struct(7, local10, local9, 10, 3, 0, 0);    // $B45D
    set_cursor_xy(local10, local9);    // $B463
    render_text(*(word*)(((local6 << 1) + 0xBBB5)));    // $B46F
    local5 = 0;    // $B474
L_B475:
    syscall_invoke_struct(9, 0, (local8 << 3), ((local7 << 3) - 1), 0, 225);    // $B484
    local11 = (((local6 * 3) + (local7 - local9)) + 1);    // $B492
    wait_frames(3);    // $B494
    local5 = read_input_repeat(10, local5);    // $B49E
    switch (local5) {    // $B49F
        case 0: goto L_B4C0;    // $B49F
        case 1: goto L_B4CD;    // $B49F
        case 2: goto L_B4CA;    // $B49F
        case 16: goto L_B4DB;    // $B49F
        case 32: goto L_B4F0;    // $B49F
        case 64: goto L_B506;    // $B49F
        case 128: goto L_B506;    // $B49F
        default: goto L_B475;    // $B49F
    }    // $B49F
L_B4C0:
    input_repeat_active = 0;    // $B4C1
    input_repeat_mode = 0;    // $B4C4
    goto L_B475;    // $B4C7
L_B4CA:
    local11 = -1;    // $B4CC
L_B4CD:
    syscall_invoke_struct(9, 0, 0, 248, 0, 0);    // $B4D5
    return local11;    // $B4DA
L_B4DB:
    input_repeat_mode = 1;    // $B4DC
    if ((local7 <= local9)) goto L_B4EB;    // $B4E2
    phi_val_b4e7 = (local7 - 1);    // $B4E6
L_B4E7:
    local7 = phi_val_b4e7;    // $B4E7
    goto L_B475;    // $B4E8
L_B4EB:
    phi_val_b4e7 = (local9 + 2);    // $B4ED
    goto L_B4E7;    // $B4ED
L_B4F0:
    input_repeat_mode = 1;    // $B4F1
    if (!((local7 < (local9 + 2)))) goto L_B502;    // $B4FA
    phi_val_b4e7 = (local7 + 1);    // $B4FF
    goto L_B4E7;    // $B4FF
L_B502:
    phi_val_b4e7 = local9;    // $B503
    goto L_B4E7;    // $B503
L_B506:
    input_repeat_active = 0;    // $B507
    input_repeat_mode = 0;    // $B50A
    syscall_invoke_struct(9, 0, 0, 248, 0, 0);    // $B515
    phi_val_b449 = (local6 ^ 1);    // $B51D
    goto L_B449;    // $B51D
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank10.asm sub $B520
// $B520 show_battle_targets
// (body @ $B525)

word show_battle_targets(void) {
    toggle_cursor_sprite(0);    // $B526
    hide_command_box();    // $B52A
L_B530:
    hide_message_box();    // $B52D
    if (input_pending()) goto L_B530;    // $B533
L_B536:
    if (!(input_pending())) goto L_B536;    // $B539
    if ((syscall_invoke_struct(15, 0) == 2)) {    // $B544
    local9 = 0;    // $B548
L_B549:
    local10 = 0;    // $B54A
L_B54B:
    local11 = 0;    // $B54C
L_B54D:
    if ((*(byte*)((((local10 * 14) + local11) + 0x7BEC)) & 48)) {    // $B55A
    if (local9) goto L_B5B2;    // $B55E
    set_unit_screen_pos(local11, local10);    // $B563
    local8 = cell_terrain(local11, local10);    // $B56D
    syscall_invoke_struct(8, unit_scr_x, unit_scr_y, 2, 2, (((local8 << 1) << 1) + 0xAD3C), (((local8 << 1) << 1) + 0xAD88), 243);    // $B58A
    if (cell_targeted(local11, local10)) {    // $B594
    syscall_invoke_struct(8, unit_scr_x, (unit_scr_y + 1), 2, 1, 0xAE8C, 0xAE8E, 243);    // $B5AB
    goto L_B5B8;    // $B5AF
L_B5B2:
    }
    }
L_B5B8:
    refresh_cell(local11, local10);    // $B5B4
    local11 = (local11 + 1);    // $B5BA
    if (((unsigned)local11 < (unsigned)14)) goto L_B54D;    // $B5BE
    local10 = (local10 + 1);    // $B5C3
    if (((unsigned)local10 < (unsigned)12)) goto L_B54B;    // $B5C7
    if (local9) goto L_B5DA;    // $B5CB
L_B5CE:
    if (input_pending()) goto L_B5CE;    // $B5D1
L_B5D4:
    if (!(input_pending())) goto L_B5D4;    // $B5D7
L_B5DA:
    local9 = (local9 + 1);    // $B5DC
    if (((unsigned)local9 < (unsigned)2)) goto L_B549;    // $B5E0
    }
L_B5E3:
    set_unit_screen_pos(work_cell_x, work_cell_y);    // $B5EB
    draw_battle_window();    // $B5EF
    draw_action_prompt();    // $B5F2
    return toggle_cursor_sprite(1);    // $B5FA
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank10.asm sub $B5FB
// $B5FB battle_flash_effect
// (body @ $B600)

word battle_flash_effect(void) {
    local9 = 1;    // $B601
    phi_val_b635 = unit_scr_y;    // $B605
    goto L_B635;    // $B605
L_B608:
    phi_val_b627 = unit_scr_x;    // $B60B
    goto L_B627;    // $B60B
L_B60E:
    local9 = (local9 + 1);    // $B61D
    syscall_invoke_struct(9, (local9 - 1), (local11 << 3), ((local10 << 3) - 1), 0, 224);    // $B621
    phi_val_b627 = (local11 + 1);    // $B626
L_B627:
    local11 = phi_val_b627;    // $B627
    if (((unsigned)local11 < (unsigned)(unit_scr_x + 2))) goto L_B60E;    // $B630
    phi_val_b635 = (local10 + 1);    // $B634
L_B635:
    local10 = phi_val_b635;    // $B635
    if (((unsigned)local10 < (unsigned)(unit_scr_y + 2))) goto L_B608;    // $B63E
    syscall_invoke_struct(30, 0xBBE5, 0xBBE5, 0xBBE2);    // $B64C
    local11 = 1;    // $B651
L_B652:
    syscall_invoke_struct(9, local11, 0, 248, 0, 224);    // $B65C
    local11 = (local11 + 1);    // $B662
    if (((unsigned)local11 < (unsigned)5)) goto L_B652;    // $B666
    return ((unsigned)local11 < (unsigned)5);    // $B669
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank10.asm sub $B66A
// $B66A scroll_battle_map
// (body @ $B66F)

word scroll_battle_map(void) {
    local11 = unit_scr_x;    // $B672
    switch (move_target_dir) {    // $B676
    case 1:
    case 4:
        if (((unsigned)unit_scr_x > (unsigned)4)) {    // $B68E
        phi_val_b697 = (unit_scr_x - 4);    // $B696
L_B697:
        unit_scr_x = phi_val_b697;    // $B697
        }
    case 2:
    case 5:
    default:
        if (cmd_window_open) {    // $B69D
        }
L_B6A3:
        draw_battle_window();    // $B6A0
        if (cursor_shown) {    // $B6A6
        }
L_B6AC:
        move_cursor_sprite();    // $B6A9
        unit_scr_x = local11;    // $B6AD
        return local11;    // $B6B0
    case 3:
    case 6:
        phi_val_b697 = (unit_scr_x + 4);    // $B6B7
        goto L_B697;    // $B6B7
    }
}
