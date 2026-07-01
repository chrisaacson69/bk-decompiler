// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank09.asm sub $8003
// $8003 enter_battle_ui
// (body @ $8008)

word enter_battle_ui(word arg1) {
    battle_ui_arg = arg1;    // $8009
    return syscall_invoke_struct(2, 2, 234);    // $8015
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank09.asm sub $8016
// $8016 enter_battle_ui2
// (body @ $801B)

word enter_battle_ui2(word arg1) {
    battle_ui_arg = arg1;    // $801C
    return syscall_invoke_struct(2, 2, 235);    // $8028
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank09.asm sub $8029
// $8029 is_side_player
// (body @ $802E)

word is_side_player(word arg1) {
    local11 = roster_leader(arg1);    // $8033
    return (sub_matches_player2(roster_leader(arg1)) && (((*(byte*)((local11 + 17)) & 63) == 3) || (((*(byte*)((local11 + 17)) & 63) == 6) || ((*(byte*)((local11 + 17)) & 63) == 7))));    // $8065
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank09.asm sub $8066
// $8066 run_battle_loop
// (body @ $806B)

word run_battle_loop(void) {
    local11 = 0;    // $806C
L_806D:
    battle_turn = (battle_turn + 1);    // $8071
    player_side = 2;    // $8075
L_8078:
    player_side = (player_side - 1);    // $807C
    process_side_turn(is_side_player(player_side));    // $8085
    if (((battle_result != 255))) return (battle_result != 255);    // $8090
    if (player_side) goto L_8078;    // $8097
    if (!(!(process_captures()))) return process_captures();    // $809D
    if (check_leader_gone()) goto L_80AD;    // $80A4
    if (ai_scan_grid()) {    // $80AA
L_80AD:
    return ai_scan_grid();    // $80AD
    }
L_80AE:
    if (check_castle_lost()) {    // $80B1
    if (!(local11)) goto L_80C1;    // $80B5
    battle_result = 0;    // $80B9
    battle_winner = 0;    // $80BD
    return 0;    // $80C0
L_80C1:
    phi_val_80c6 = 1;    // $80C2
    } else {
    phi_val_80c6 = 0;    // $80C5
    }
L_80C6:
    local11 = phi_val_80c6;    // $80C6
    pick_ai_action();    // $80C7
    maybe_start_fire();    // $80CA
    process_fire_spread();    // $80CD
    tick_all_officers();    // $80D0
    if (((unsigned)battle_turn < (unsigned)30)) goto L_806D;    // $80D9
    battle_result = 0;    // $80DD
    battle_winner = 1;    // $80E1
    return 1;    // $80E4
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank09.asm sub $80E5
// $80E5 deploy_sides
// (body @ $80EA)

word deploy_sides(void) {
    fade_in();    // $80EA
    player_side = 2;    // $80EE
    do {    // $80F1
        player_side = (player_side - 1);    // $80F5
        if (is_side_player(player_side)) {    // $80FF
        if (!(player_side)) goto L_810D;    // $8105
L_810D:
        enter_battle_ui(7);    // $8109
        local11 = collect_officers(player_side, 1);    // $811C
        sort_ptrs_by_16(call_in_bank(2, 240, 0xAC4A, player_side, 1));    // $8125
        list_array_remove(local11, roster_leader(player_side), 0);    // $813A
        enter_battle_ui(8);    // $813F
        } else {
        }
L_814B:
        enter_battle_ui2(9);    // $8147
        draw_battle_status();    // $814B
    } while (((unsigned)player_side > (unsigned)0));    // $8153
    return ((unsigned)player_side > (unsigned)0);    // $8156
        }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank09.asm sub $8157
// $8157 run_battle
// (body @ $815C)

word run_battle(void) {
    side0_officer = 0x77DF;    // $815F
    side1_officer = (side0_officer + 7);    // $8166
    battle_prefecture = ((*(byte*)(side1_officer) * 24) + 0x733A);    // $8174
    get_prefecture_adjacency(battle_prefecture, 0x7A6E);    // $8184
    reinforce_list = 0x7A6E;    // $818B
    enter_battle_ui2(0);    // $818F
    deploy_sides();    // $8193
    run_battle_loop();    // $8196
    blink_callback = 0;    // $819A
    set_sprite_vram_ptr(deploy_sprite_chr);    // $81A7
    delay_abortable(1);    // $81AC
    phi_ret_81c7 = slots7231_any_active();    // $81B3
    if (phi_ret_81c7) goto L_81C7;    // $81B3
    fade_out();    // $81B6
    clear_nametable();    // $81B9
    phi_ret_81c7 = refresh_screen();    // $81C3
L_81C7:
    return phi_ret_81c7;    // $81C7
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank09.asm sub $81C8
// $81C8 officer_action_menu
// (body @ $81CD)

word officer_action_menu(void) {
    phi_81db_0 = 18;    // $81D9
L_81DB:
    set_unit_screen_pos(work_cell_x, work_cell_y);    // $81D5
L_81DF:
    enter_battle_ui(phi_81db_0);    // $81DB
    draw_action_prompt();    // $81DF
    render_text(msg_yourorders_for);    // $81E5
    draw_char_at(4, roster_leader(player_side));    // $81F2
    draw_char_at(8, cur_officer);    // $81FA
    set_unit_screen_pos(work_cell_x, work_cell_y);    // $8206
    toggle_cursor_sprite(1);    // $820B
    local11 = enter_battle_ui(19);    // $8215
    if ((local11 != 1)) goto L_8222;    // $821A
    phi_81db_0 = 20;    // $821F
    goto L_81DB;    // $821F
L_8222:
    if (!(enter_battle_ui(local11))) goto L_81DF;    // $8227
    return toggle_cursor_sprite(0);    // $822F
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank09.asm sub $8234
// $8234 ai_battle_strategy
// (body @ $8239)

word ai_battle_strategy(void) {
    local9 = sum_officer_field(player_side, 1);    // $825A
    local11 = ((sum_officer_field(player_side, 1) + ((unsigned)sum_officer_field(player_side, 2) / (unsigned)5)) + 1);    // $825E
    local7 = (player_side ^ 1);    // $8275
    local8 = sum_officer_field((player_side ^ 1), 1);    // $8282
    local10 = ((sum_officer_field((player_side ^ 1), 1) + ((unsigned)sum_officer_field(local7, 2) / (unsigned)5)) + 1);    // $8286
    local6 = collect_officers(0, 1);    // $8294
    local5 = get_prefecture_castles(battle_prefecture);    // $82A3
    local4 = find_side_free_officer(player_side);    // $82AB
    local3 = find_side_free_officer(local7);    // $82B1
    if (player_side) goto L_8332;    // $82B5
    if (!(((unsigned)*(word*)((list77df_elem(local7) + 5)) <= (unsigned)((31 - battle_turn) * (((unsigned)local8 / (unsigned)50) + 1))))) goto L_82D7;    // $82D2
    return 4;    // $82D6
L_82D7:
    ai_best_cell = local4;    // $82D8
    ai_best_score = 80;    // $82DD
    if (((unsigned)local11 < (unsigned)((unsigned)local10 >> 2))) goto L_831D;    // $82E7
    if ((battle_turn == 30)) goto L_831D;    // $82F0
    if (!(local4)) goto L_831F;    // $82F4
    if (!(((unsigned)*(byte*)((*(word*)(local4) + 16)) < (unsigned)10))) goto L_831F;    // $82FE
    if (!(((unsigned)((unsigned)enter_battle_ui2(17) >> 2) > (unsigned)officer_rating(*(word*)(local4))))) goto L_831F;    // $831A
L_831D:
    return 0;    // $831E
L_831F:
    if (!(((unsigned)local6 > (unsigned)(local5 + 1)))) goto L_832A;    // $8325
    return 3;    // $8329
L_832A:
    if (!(local3)) goto L_8330;    // $832B
    return 1;    // $832F
L_8330:
    return 5;    // $8331
L_8332:
    if (!(find_reinforcements(find_roster_node(roster_leader(player_side))))) goto L_835E;    // $834A
    if (!(((unsigned)((unsigned)local10 / (unsigned)(((unsigned)battle_turn >> 3) + 5)) > (unsigned)local11))) goto L_835E;    // $8359
    return 0;    // $835D
L_835E:
    local2 = ((unsigned)local6 < (unsigned)local5);    // $8361
    if (!(((unsigned)((unsigned)local11 >> 1) > (unsigned)local10))) goto L_8370;    // $8367
    if (!(local2)) goto L_8370;    // $836B
    return 5;    // $836F
L_8370:
    if (!(((unsigned)*(word*)((list77df_elem(player_side) + 5)) <= (unsigned)(troops_to_units(local9) * (31 - battle_turn))))) goto L_83AF;    // $838C
    if (!(local2)) goto L_8399;    // $8390
    if (!(local3)) goto L_83AD;    // $8394
    return 1;    // $8398
L_8399:
    if (!((collect_officers(1, 1) > 1))) goto L_83AD;    // $83A8
    return 6;    // $83AC
L_83AD:
    return 5;    // $83AE
L_83AF:
    if (!(((unsigned)((unsigned)local8 >> 1) > (unsigned)local9))) goto L_83BD;    // $83B4
    if (!(local2)) goto L_83BD;    // $83B8
    return 7;    // $83BC
L_83BD:
    return 2;    // $83BE
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank09.asm sub $83BF
// $83BF apply_action_result
// (body @ $83C4)

word apply_action_result(word arg1) {
    set_unit_screen_pos(*(byte*)((cur_roster_node + 5)), *(byte*)((cur_roster_node + 6)));    // $83D0
    toggle_cursor_sprite(1);    // $83D5
    draw_action_prompt();    // $83D9
    toggle_cursor_sprite(0);    // $83DD
    draw_char_tiles((msg_win_x + 1), (msg_win_y + 1), 3, cur_officer);    // $83EF
    if (arg1) goto L_8413;    // $83F4
    render_text(msg_c3isexhausted);    // $83FA
    *(byte*)((cur_officer + 5)) = (*(byte*)((cur_officer + 5)) + 2);    // $8407
    draw_unit(cur_roster_node, 0);    // $840C
    goto L_8422;    // $8410
L_8413:
    *(byte*)((cur_roster_node + 4)) = (*(byte*)((cur_roster_node + 4)) - 1);    // $841A
L_8422:
    render_text(msg_c3isdazzled);    // $841E
    return draw_prompt_2x();    // $8425
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank09.asm sub $8426
// $8426 clear_moved_flag
// (body @ $842B)

word clear_moved_flag(void) {
    if (cell_targeted(work_cell_x, work_cell_y)) {    // $8437
    } else {
    }
L_8451:
    *(byte*)((cur_roster_node + 2)) = (*(byte*)((cur_roster_node + 2)) & 253);    // $8451
    return *(byte*)((cur_roster_node + 2));    // $8452
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank09.asm sub $8453
// $8453 process_side_turn
// (body @ $8458)

word process_side_turn(word arg1) {
    sub_DD7F(0x7A7A, load_char_record(roster_leader(player_side)));    // $8468
    if (arg1) goto L_84B3;    // $846D
    enter_battle_ui(18);    // $8472
    delay_abortable(1);    // $8477
    hide_command_box();    // $847B
    ai_strategy = ai_battle_strategy();    // $8481
    draw_action_prompt();    // $8484
    draw_char_tiles((msg_win_x + 1), (msg_win_y + 1), (player_side ? 2 : 3), roster_leader(player_side));    // $84A5
    render_text(msg_turn);    // $84AC
L_84B3:
    draw_prompt_2x();    // $84B0
    local11 = collect_officers(player_side, 1);    // $84C2
    list_array_remove(local11, roster_leader(player_side), 1);    // $84D4
    memmove(officer_list_buf, &local0, 22);    // $84E1
    *(word*)(fp - 26) = &local0;    // $84E8
    goto L_853C;    // $84EA
L_84ED:
    cur_officer = *(word*)(*(word*)(fp - 26));    // $84F0
    cur_roster_node = find_roster_node(cur_officer);    // $8501
    work_cell_x = *(byte*)((cur_roster_node + 5));    // $8509
    work_cell_y = *(byte*)((cur_roster_node + 6));    // $8511
    if ((*(byte*)((cur_roster_node + 2)) & 32)) goto L_852E;    // $851C
    if (!(officer_health(cur_roster_node))) goto L_8544;    // $8526
    phi_852a_0 = 1;    // $8529
L_852A:
L_852E:
    apply_action_result(phi_852a_0);    // $852A
    clear_moved_flag();    // $852E
    *(word*)(fp - 26) = (*(word*)(fp - 26) + 2);    // $8534
    local11 = (local11 - 1);    // $853A
L_853C:
    if (local11) goto L_84ED;    // $853D
    return hide_message_box();    // $8543
L_8544:
    if (!(((unsigned)*(byte*)((cur_officer + 5)) < (unsigned)10))) goto L_8552;    // $854B
    phi_852a_0 = 0;    // $854F
    goto L_852A;    // $854F
L_8552:
    if (arg1) {    // $8553
    officer_action_menu();    // $8556
    } else {
    }
L_8562:
    enter_battle_ui2(16);    // $855E
    if ((battle_result != 255)) goto L_8578;    // $8569
    if (check_leader_routed()) goto L_8578;    // $856F
    if (!(check_side_empty())) goto L_852E;    // $8575
L_8578:
    return check_side_empty();    // $8578
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank09.asm sub $8579
// $8579 place_unit_cursor
// (body @ $857E)

word place_unit_cursor(word arg1) {
    *(byte*)((arg1 + 5)) = cur_cell_x;    // $8584
    *(byte*)((arg1 + 6)) = cur_cell_y;    // $858B
    return draw_unit(arg1, 0);    // $8592
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank09.asm sub $8593
// $8593 clear_cell_marks
// (body @ $8598)

word clear_cell_marks(word arg1, word arg2) {
    *(byte*)((((arg2 * 14) + arg1) + 0x7BEC)) = (*(byte*)((((arg2 * 14) + arg1) + 0x7BEC)) & 191);    // $85A8
    *(byte*)((((arg2 * 14) + arg1) + 0x7B44)) = (*(byte*)((((arg2 * 14) + arg1) + 0x7B44)) & 224);    // $85B9
    return refresh_cell(arg1, arg2);    // $85C0
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank09.asm sub $85C1
// $85C1 msg_attack
// (body @ $85C6)

word msg_attack(void) {
    return render_text(msg_wascaptured);    // $85CD
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank09.asm sub $85CE
// $85CE msg_defend
// (body @ $85D3)

word msg_defend(void) {
    return render_text(msg_wecaptured);    // $85DA
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank09.asm sub $85DB
// $85DB capture_defeated
// (body @ $85E0)

word capture_defeated(word arg1, word arg2) {
    *(byte*)((arg2 + 17)) = (*(byte*)((arg2 + 17)) & 191);    // $85EA
    draw_unit(arg1, 0);    // $85ED
    *(byte*)(fp - 1) = cell_terrain(*(byte*)((arg1 + 5)), *(byte*)((arg1 + 6)));    // $85FD
    phi_ret_8697 = (*(byte*)(fp - 1) == 9);    // $860E
    if (!(((*(byte*)(fp - 1) == 16) || phi_ret_8697))) goto L_8697;    // $860E
    *(byte*)((arg2 + 16)) = muldiv(*(byte*)((arg2 + 16)), 75, 100);    // $8622
    sub_byte_saturating((arg2 + 5), 15);    // $8627
    set_unit_screen_pos(*(byte*)((arg1 + 5)), *(byte*)((arg1 + 6)));    // $8633
    syscall_invoke_struct(8, unit_scr_x, unit_scr_y, 2, 2, 0xAE7C, 0xAE80, 243);    // $8649
    wait_frames_x9(6);    // $864E
    if (!(find_best_adjacent(arg1, arg1, 1))) goto L_8679;    // $8659
    if (!(!(roll_percent((officer_charged(arg1) ? 100 : 75))))) return set_officer_cell(arg1);    // $8670
    flash_unit(arg1);    // $867A
    erase_unit(arg1);    // $867F
    *(byte*)((arg1 + 2)) = (*(byte*)((arg1 + 2)) | 128);    // $868C
    *(byte*)((arg1 + 2)) = (*(byte*)((arg1 + 2)) & 239);    // $8696
    phi_ret_8697 = *(byte*)((arg1 + 2));    // $8696
L_8697:
    return phi_ret_8697;    // $8697
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank09.asm sub $8698
// $8698 move_unit_cursor
// (body @ $869D)

word move_unit_cursor(word arg1) {
    erase_unit(arg1);    // $869E
    set_unit_screen_pos(cur_cell_x, cur_cell_y);    // $86A8
    *(byte*)((arg1 + 5)) = cur_cell_x;    // $86B2
    *(byte*)((arg1 + 6)) = cur_cell_y;    // $86B9
    work_cell_x = cur_cell_x;    // $86BD
    work_cell_y = cur_cell_y;    // $86C3
    return draw_unit(arg1, 0);    // $86CC
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank09.asm sub $86CD
// $86CD stat_tier
// (body @ $86D2)

word stat_tier(word arg1, word arg2) {
    local11 = (*(word*)(arg1) + 7);    // $86D5
    *(byte*)(fp - 3) = *(byte*)((*(byte*)&arg2 + local11));    // $86DC
    if (((unsigned)*(byte*)(fp - 3) > (unsigned)80)) {    // $86E5
    } else {
    if (!(((unsigned)*(byte*)(fp - 3) > (unsigned)75))) goto L_86F9;    // $86F2
    goto L_8721;    // $86F6
L_86F9:
    if (!(((unsigned)*(byte*)(fp - 3) > (unsigned)70))) goto L_8706;    // $86FF
    goto L_8721;    // $8703
L_8706:
    if (!(((unsigned)*(byte*)(fp - 3) > (unsigned)65))) goto L_8713;    // $870C
    goto L_8721;    // $8710
L_8713:
    }
L_8721:
    *(word*)(fp - 5) = (((unsigned)*(byte*)(fp - 3) > (unsigned)60) ? 4 : 5);    // $8721
    return *(word*)(fp - 5);    // $8725
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank09.asm sub $8726
// $8726 troops_to_units
// (body @ $872B)

word troops_to_units(word arg1) {
    return (((unsigned)arg1 / (unsigned)30) + 1);    // $8730
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank09.asm sub $8731
// $8731 calc_attack_damage
// (body @ $8736)

word calc_attack_damage(word arg1, word arg2, word arg3, word arg4) {
    local11 = muldiv(officer_rating(arg1), (rand_mod(31) + 85), 100);    // $8752
    return ((((unsigned)muldiv(local11, arg2, arg3) / (unsigned)3) + arg4) + 1);    // $875F
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank09.asm sub $8760
// $8760 calc_combat_power
// (body @ $8765)

word calc_combat_power(word arg1, word arg2) {
    return (muldiv(arg1, (*(byte*)((arg2 + 2)) + 50), 50) + muldiv(arg1, (*(byte*)((arg2 + 1)) + 75), 75));    // $8782
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank09.asm sub $8783
// $8783 calc_attack_strength
// (body @ $8788)

word calc_attack_strength(word arg1, word arg2) {
    local11 = officer_rating(arg1);    // $8794
    return (((unsigned)(calc_combat_power(local11, arg2) + muldiv(local11, (officer_stat(arg1, 1) + 20), 20)) / (unsigned)3) + 1);    // $87B1
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank09.asm sub $87B2
// $87B2 calc_unit_strength
// (body @ $87B7)

word calc_unit_strength(word arg1, word arg2, word arg3, word arg4, word arg5) {
    if (arg5) {    // $87B9
    phi_val_87dd = (muldiv(*(byte*)((arg1 + 5)), (120 - *(byte*)((arg2 + 16))), 121) + 1);    // $87D1
    } else {
    phi_val_87dd = (*(byte*)((arg1 + 5)) + *(byte*)&arg4);    // $87DC
    }
L_87DD:
    local11 = phi_val_87dd;    // $87DD
    local10 = (arg1 + 7);    // $87E0
    return muldiv(((unsigned)calc_combat_power(local11, arg3) >> 1), (*(byte*)(local10) + *(byte*)((local10 + 1))), 2);    // $87F8
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank09.asm sub $87F9
// $87F9 calc_defense_strength
// (body @ $87FE)

word calc_defense_strength(word arg1, word arg2) {
    return (muldiv(((unsigned)calc_combat_power(officer_rating(arg1), list77df_elem(officer_side(arg2))) >> 1), (officer_stat(arg1, 0) + 20), 20) + 1);    // $882D
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank09.asm sub $882E
// $882E find_side_free_officer
// (body @ $8833)

word find_side_free_officer(word arg1) {
    local9 = roster_leader(arg1);    // $8838
    phi_val_8855 = list_walk_77ed(arg1);    // $883E
    while (*(word*)(local11)) {    // $8855
        if ((local10 != local9)) goto L_8853;    // $8844
        if (!(!((*(byte*)((local11 + 2)) & 208)))) return local11;    // $884E
        phi_val_8855 = (local11 + 7);    // $8854
        local11 = phi_val_8855;    // $8855
        local10 = *(word*)(local11);    // $8858
    }
    return 0;    // $885D
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank09.asm sub $885E
// $885E lookup_9db8
// (body @ $8863)

word lookup_9db8(word arg1) {
    return *(byte*)((arg1 + 0x9DB8));    // $8869
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank09.asm sub $886A
// $886A roster_leader
// (body @ $886F)

word roster_leader(word arg1) {
    return *(word*)((list77df_elem(arg1) + 3));    // $8876
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank09.asm sub $8877
// $8877 officer_side
// (body @ $887C)

word officer_side(word arg1) {
    phi_val_888c = 0x77ED;    // $887F
    while (*(word*)(local11)) {    // $888C
        if (((arg1 == local11))) return 0;    // $8885
        phi_val_888c = (local11 + 7);    // $888B
        local11 = phi_val_888c;    // $888C
    }
    return 1;    // $8893
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank09.asm sub $8894
// $8894 unit_at_matches
// (body @ $8899)

word unit_at_matches(word arg1, word arg2, word arg3) {
    return ((*(byte*)((arg1 + 5)) == arg2) && ((*(byte*)((arg1 + 6)) == arg3) && officer_routed(arg1)));    // $88B6
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank09.asm sub $88B7
// $88B7 unit_at_cell
// (body @ $88BC)

word unit_at_cell(word arg1, word arg2) {
    local10 = 0;    // $88BD
    phi_val_88c8 = 0x77ED;    // $88C1
    goto L_88C8;    // $88C1
L_88C4:
    local10 = 1;    // $88C5
L_88C6:
    phi_val_88c8 = (local11 + 7);    // $88C7
L_88C8:
    local11 = phi_val_88c8;    // $88C8
    if (!(*(word*)(local11))) goto L_88DA;    // $88CB
    if (!(unit_at_matches(local11, arg1, arg2))) goto L_88C6;    // $88D5
    return local11;    // $88D9
L_88DA:
    if (!(local10)) goto L_88C4;    // $88DB
    return 0;    // $88DF
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank09.asm sub $88E0
// $88E0 sum_adjacent_enemies
// (body @ $88E5)

word sum_adjacent_enemies(word arg1, word arg2) {
    local9 = cur_cell_x;    // $88E8
    local8 = cur_cell_y;    // $88EC
    local7 = 0;    // $88EE
    local10 = 1;    // $88F0
    do {    // $88F1
        if ((move_cursor_dir(arg1, arg2, local10) != 255)) {    // $88FC
        local11 = enemy_unit_at(cur_cell_x, cur_cell_y);    // $8909
        if (enemy_unit_at(cur_cell_x, cur_cell_y)) {    // $890A
        local7 = (local7 + *(byte*)((*(word*)(local11) + 16)));    // $8915
        }
        }
L_8916:
        local10 = (local10 + 1);    // $8918
    } while (((unsigned)local10 <= (unsigned)6));    // $891C
    cur_cell_x = local9;    // $8920
    cur_cell_y = local8;    // $8924
    return local7;    // $8928
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank09.asm sub $8929
// $8929 enemy_unit_at
// (body @ $892E)

word enemy_unit_at(word arg1, word arg2) {
    if (!(!(cell_side_occupied(arg1, arg2, (player_side ^ 1))))) return unit_at_cell(arg1, arg2);    // $893A
    return 0;    // $8945
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank09.asm sub $8946
// $8946 enemy_in_dir
// (body @ $894B)

word enemy_in_dir(word arg1, word arg2, word arg3) {
    local11 = cur_cell_x;    // $894E
    local10 = cur_cell_y;    // $8952
    local9 = 0;    // $8954
    if ((move_cursor_dir(arg1, arg2, arg3) != 255)) {    // $8960
    local9 = enemy_unit_at(cur_cell_x, cur_cell_y);    // $896D
    }
L_896E:
    cur_cell_x = local11;    // $896F
    cur_cell_y = local10;    // $8973
    return local9;    // $8977
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank09.asm sub $8978
// $8978 cell_terrain
// (body @ $897D)

word cell_terrain(word arg1, word arg2) {
    return *(byte*)((((arg2 * 14) + arg1) + 0x7A9C));    // $8987
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank09.asm sub $8988
// $8988 terrain_move_cost
// (body @ $898D)

word terrain_move_cost(word arg1, word arg2) {
    return *(word*)(((cell_terrain(arg1, arg2) << 1) + tbl_terrain_move_cost));    // $8999
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank09.asm sub $899A
// $899A count_zone_cells
// (body @ $899F)

word count_zone_cells(word arg1, word arg2) {
    local9 = 0;    // $89A0
    local10 = 0;    // $89A2
L_89A3:
    local11 = 0;    // $89A4
L_89A5:
    if ((*(byte*)((((local10 * 14) + local11) + 0x7C94)) == *(byte*)&arg1)) {    // $89B5
    if (cell_free(local11, local10)) {    // $89BE
    if (!(arg2)) goto L_89D0;    // $89C2
    if ((cell_terrain(local11, local10) != 8)) goto L_89D3;    // $89CD
L_89D0:
    local9 = (local9 + 1);    // $89D2
    }
    }
L_89D3:
    local11 = (local11 + 1);    // $89D5
    if (((unsigned)local11 < (unsigned)14)) goto L_89A5;    // $89D9
    local10 = (local10 + 1);    // $89DE
    if (((unsigned)local10 < (unsigned)12)) goto L_89A3;    // $89E2
    return local9;    // $89E6
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank09.asm sub $89E7
// $89E7 shuffle_dirs
// (body @ $89EC)

word shuffle_dirs(void) {
    local11 = 0;    // $89ED
    do {    // $89EE
        local10 = rand_mod(6);    // $89F3
        local9 = rand_mod(6);    // $89F9
        swap_bytes(((local10 << 1) + 0x7EFE), ((local9 << 1) + 0x7EFE));    // $8A08
        local11 = (local11 + 1);    // $8A0E
    } while (((unsigned)local11 < (unsigned)6));    // $8A12
    return ((unsigned)local11 < (unsigned)6);    // $8A15
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank09.asm sub $8A16
// $8A16 officer_stat
// (body @ $8A1B)

word officer_stat(word arg1, word arg2) {
    return *(byte*)(((arg1 + arg2) + 7));    // $8A20
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank09.asm sub $8A21
// $8A21 ai_try_move_attack
// (body @ $8A26)

word ai_try_move_attack(word arg1, word arg2) {
    local11 = move_cursor_dir(*(byte*)((arg1 + 5)), *(byte*)((arg1 + 6)), arg2);    // $8A33
    switch (local11) {    // $8A35
    case 16:
        if (!(!(cell_side_occupied(cur_cell_x, cur_cell_y, 2)))) return 0;    // $8A4D
        flash_unit(arg1);    // $8A53
        move_unit_cursor(arg1);    // $8A58
        return 1;    // $8A5D
    case 255:
        flash_unit(arg1);    // $8A5F
        erase_unit(arg1);    // $8A64
        *(byte*)((arg1 + 2)) = (*(byte*)((arg1 + 2)) | 128);    // $8A71
        *(byte*)((arg1 + 2)) = (*(byte*)((arg1 + 2)) & 239);    // $8A7B
        draw_battle_status();    // $8A7C
        return 1;    // $8A80
    default:
        return 0;    // $8A82
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank09.asm sub $8A83
// $8A83 ai_officer_act
// (body @ $8A88)

word ai_officer_act(word arg1, word arg2) {
    local7 = 0;    // $8A89
    if ((cell_terrain(arg1, arg2) == 16)) {    // $8A93
    local8 = unit_at_cell(arg1, arg2);    // $8A9C
    if (unit_at_cell(arg1, arg2)) {    // $8A9D
    phi_val_8ab5 = ((officer_charged(local8) ? 0 : 1) + rand_mod(2));    // $8AB4
L_8AB5:
    local10 = phi_val_8ab5;    // $8AB5
L_8AB6:
    if (!(((unsigned)local10 > (unsigned)0))) goto L_8B01;    // $8AB9
    local10 = (local10 - 1);    // $8ABE
    local11 = (roll_percent(34) ? 2 : 3);    // $8ACD
    local9 = 0;    // $8ACF
L_8AD0:
    if (!(ai_try_move_attack(local8, local11))) goto L_8AE7;    // $8AD6
    local7 = 1;    // $8ADA
    if (officer_routed(local8)) goto L_8AB6;    // $8AE0
    phi_val_8ab5 = 0;    // $8AE4
    goto L_8AB5;    // $8AE4
L_8AE7:
    local11 = ((local11 == 2) ? (local11 + 1) : (local11 - 1));    // $8AF4
    local9 = (local9 + 1);    // $8AF7
    if (((unsigned)local9 < (unsigned)2)) goto L_8AD0;    // $8AFB
    goto L_8AB6;    // $8AFE
    }
    }
L_8B01:
    if (local7) {    // $8B02
    draw_action_prompt();    // $8B05
    draw_char_tiles((msg_win_x + 1), (msg_win_y + 1), 2, *(word*)(local8));    // $8B16
    render_text(msg_c2was_sweptdownriver);    // $8B1D
    }
L_8B24:
    draw_prompt_2x();    // $8B21
    return local7;    // $8B25
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank09.asm sub $8B26
// $8B26 ai_scan_grid
// (body @ $8B2B)

word ai_scan_grid(void) {
    hide_command_box();    // $8B2B
    hide_message_box();    // $8B2E
    local10 = 12;    // $8B32
L_8B33:
    local10 = (local10 - 1);    // $8B35
    local11 = 14;    // $8B37
L_8B38:
    local11 = (local11 - 1);    // $8B3A
    if (ai_officer_act(local11, local10)) {    // $8B41
    if (check_leader_routed()) goto L_8B50;    // $8B47
    if (check_side_empty()) {    // $8B4D
L_8B50:
    return 1;    // $8B51
    }
    }
L_8B52:
    if (((unsigned)local11 > (unsigned)0)) goto L_8B38;    // $8B55
    if (((unsigned)local10 > (unsigned)0)) goto L_8B33;    // $8B5B
    return 0;    // $8B5F
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank09.asm sub $8B60
// $8B60 check_leader_gone
// (body @ $8B65)

word check_leader_gone(void) {
    if (*(word*)((side0_officer + 5))) goto L_8B71;    // $8B6A
    phi_val_8b7a = 1;    // $8B6E
    goto L_8B7A;    // $8B6E
L_8B71:
    if (*(word*)((side1_officer + 5))) goto L_8B7D;    // $8B76
    phi_val_8b7a = 0;    // $8B79
L_8B7A:
    battle_winner = phi_val_8b7a;    // $8B7A
L_8B7D:
    if ((battle_winner != 255)) {    // $8B84
    battle_result = 0;    // $8B88
    return 1;    // $8B8C
    }
L_8B8D:
    local11 = 0;    // $8B8E
    do {    // $8B8F
        sub_word_saturating((list77df_elem(local11) + 5), troops_to_units(sum_officer_field(local11, 1)));    // $8BA9
        local11 = (local11 + 1);    // $8BAF
    } while (((unsigned)local11 < (unsigned)2));    // $8BB3
    return 0;    // $8BB7
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank09.asm sub $8BB8
// $8BB8 spread_fire_from
// (body @ $8BBD)

word spread_fire_from(word arg1, word arg2) {
    phi_val_8c61 = ((ai_action << 3) + 0x9DE8);    // $8BC6
    while (*(word*)(local11)) {    // $8C61
        local10 = 0;    // $8BCA
        local8 = 0;    // $8BCC
        local9 = move_cursor_dir(arg1, arg2, *(word*)(local11));    // $8BD6
        if (cell_side_occupied(cur_cell_x, cur_cell_y, 2)) {    // $8BE2
        local7 = *(word*)(unit_at_cell(cur_cell_x, cur_cell_y));    // $8BF0
        local8 = ((unsigned)(officer_stat(local7, 1) + officer_stat(local7, 2)) / (unsigned)10);    // $8C02
        }
L_8C03:
        switch (local9) {    // $8C04
        case 8:
        case 9:
        case 10:
        case 15:
        case 16:
            local10 = *(word*)(((local9 << 1) + 0x9E28));    // $8C28
        default:
            local10 = (local10 + *(word*)(((get_scenario() << 1) + tbl_scenario_battle)));    // $8C35
        case 255:
        }
        if (roll_percent((local10 - local8))) {    // $8C3E
        *(byte*)((((cur_cell_y * 14) + cur_cell_x) + 0x7BEC)) = (*(byte*)((((cur_cell_y * 14) + cur_cell_x) + 0x7BEC)) | 64);    // $8C54
        }
L_8C5F:
        refresh_cell(cur_cell_x, cur_cell_y);    // $8C5B
        phi_val_8c61 = (local11 + 2);    // $8C60
        local11 = phi_val_8c61;    // $8C61
    }
    return *(word*)(local11);    // $8C67
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank09.asm sub $8C68
// $8C68 ignite_cell
// (body @ $8C6D)

word ignite_cell(word arg1, word arg2) {
    local11 = 0;    // $8C6E
    local10 = cell_terrain(arg1, arg2);    // $8C75
    switch (local10) {    // $8C77
    case 11:
    case 12:
    case 13:
    case 14:
    default:
        local11 = *(word*)(((get_scenario() << 1) + tbl_scenario_battle2));    // $8C99
    case 8:
    case 9:
    case 10:
    case 15:
    case 16:
    }
    local11 = (local11 + (((*(byte*)((((arg2 * 14) + arg1) + 0x7B44)) & 31) * 5) + *(word*)(((local10 << 1) + 0x9E56))));    // $8CB6
    if (roll_percent(local11)) {    // $8CBC
    clear_cell_marks(arg1, arg2);    // $8CC1
    return 1;    // $8CC6
    }
L_8CC7:
    return 0;    // $8CC8
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank09.asm sub $8CC9
// $8CC9 process_fire_spread
// (body @ $8CCE)

word process_fire_spread(void) {
    hide_command_box();    // $8CCE
    hide_message_box();    // $8CD1
    local10 = 0;    // $8CD5
L_8CD6:
    local11 = 0;    // $8CD7
L_8CD8:
    if (!(cell_targeted(local11, local10))) goto L_8D16;    // $8CDE
    *(byte*)(fp - 5) = (*(byte*)((((local10 * 14) + local11) + 0x7B44)) & 31);    // $8CEE
    if (!(((unsigned)*(byte*)(fp - 5) > (unsigned)1))) goto L_8D02;    // $8CF6
    if (ignite_cell(local11, local10)) goto L_8D16;    // $8CFF
L_8D02:
    if (!(*(byte*)(fp - 5))) goto L_8D16;    // $8D05
    if (!(((unsigned)ai_action < (unsigned)8))) goto L_8D16;    // $8D0D
L_8D16:
    spread_fire_from(local11, local10);    // $8D12
    local11 = (local11 + 1);    // $8D18
    if (((unsigned)local11 < (unsigned)14)) goto L_8CD8;    // $8D1C
    local10 = (local10 + 1);    // $8D21
    if (((unsigned)local10 < (unsigned)12)) goto L_8CD6;    // $8D25
    return ((unsigned)local10 < (unsigned)12);    // $8D28
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank09.asm sub $8D29
// $8D29 process_captures
// (body @ $8D2E)

word process_captures(void) {
    local10 = 0;    // $8D2F
L_8D30:
    local11 = 0;    // $8D31
L_8D32:
    if (cell_targeted(local11, local10)) {    // $8D38
    *(byte*)((((local10 * 14) + local11) + 0x7B44)) = (*(byte*)((((local10 * 14) + local11) + 0x7B44)) + 1);    // $8D47
    local9 = unit_at_cell(local11, local10);    // $8D4E
    if (unit_at_cell(local11, local10)) {    // $8D4F
    if ((*(byte*)((local9 + 2)) & 2)) {    // $8D57
    local8 = *(word*)(local9);    // $8D5C
    sub_byte_saturating((local8 + 5), 20);    // $8D62
    *(byte*)((local8 + 16)) = muldiv(*(byte*)((local8 + 16)), 60, 100);    // $8D77
    if (!(officer_captured(local9))) goto L_8D9D;    // $8D7D
    if (!(roll_percent(50))) goto L_8D9D;    // $8D86
    capture_defeated(local9, local8);    // $8D8B
    if (check_leader_routed()) goto L_8D9B;    // $8D92
    if (check_side_empty()) {    // $8D98
L_8D9B:
    return 1;    // $8D9C
L_8D9D:
    }
    }
    }
    }
L_8DA3:
    draw_unit(local9, 0);    // $8D9F
    local11 = (local11 + 1);    // $8DA5
    if (((unsigned)local11 < (unsigned)14)) goto L_8D32;    // $8DA9
    local10 = (local10 + 1);    // $8DAE
    if (((unsigned)local10 < (unsigned)12)) goto L_8D30;    // $8DB2
    return 0;    // $8DB6
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank09.asm sub $8DB7
// $8DB7 clear_all_fire
// (body @ $8DBC)

word clear_all_fire(void) {
    local10 = 0;    // $8DBD
L_8DBE:
    local11 = 0;    // $8DBF
L_8DC0:
    if (cell_targeted(local11, local10)) {    // $8DC6
    }
L_8DCF:
    clear_cell_marks(local11, local10);    // $8DCB
    local11 = (local11 + 1);    // $8DD1
    if (((unsigned)local11 < (unsigned)14)) goto L_8DC0;    // $8DD5
    local10 = (local10 + 1);    // $8DDA
    if (((unsigned)local10 < (unsigned)12)) goto L_8DBE;    // $8DDE
    return ((unsigned)local10 < (unsigned)12);    // $8DE1
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank09.asm sub $8DE2
// $8DE2 maybe_start_fire
// (body @ $8DE7)

word maybe_start_fire(void) {
    local11 = rand_mod(100);    // $8DED
    if (((unsigned)local11 < (unsigned)*(word*)(((get_scenario() * 6) + 0x9E88)))) {    // $8DFC
    fire_mode = ((get_scenario() == 3) ? 3 : 2);    // $8E0C
    phi_ret_8e3b = clear_all_fire();    // $8E12
    } else {
    fire_mode = (((unsigned)local11 > (unsigned)(*(word*)(((get_scenario() * 6) + 0x9E84)) + *(word*)(((get_scenario() * 6) + 0x9E88)))) ? 1 : 0);    // $8E38
    phi_ret_8e3b = (((unsigned)local11 > (unsigned)(*(word*)(((get_scenario() * 6) + 0x9E84)) + *(word*)(((get_scenario() * 6) + 0x9E88)))) ? 1 : 0);    // $8E38
    }
L_8E3B:
    return phi_ret_8e3b;    // $8E3B
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank09.asm sub $8E3C
// $8E3C roll_ai_action
// (body @ $8E41)

word roll_ai_action(void) {
    ai_action = *(word*)(((rand_mod(*(word*)(((ai_action_cat << 1) + tbl_ai_action_hi))) << 1) + *(word*)(((ai_action_cat << 1) + tbl_ai_action_lo))));    // $8E5D
    return *(word*)(((rand_mod(*(word*)(((ai_action_cat << 1) + tbl_ai_action_hi))) << 1) + *(word*)(((ai_action_cat << 1) + tbl_ai_action_lo))));    // $8E60
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank09.asm sub $8E61
// $8E61 reroll_ai_action
// (body @ $8E66)

word reroll_ai_action(void) {
    local11 = ai_action_cat;    // $8E69
    do {    // $8E6A
        ai_action_cat = rand_mod(5);    // $8E6F
    } while ((local11 == ai_action_cat));    // $8E77
    return roll_ai_action();    // $8E7D
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank09.asm sub $8E7E
// $8E7E pick_ai_action
// (body @ $8E83)

word pick_ai_action(void) {
    if ((ai_action == 8)) {    // $8E88
    if (!(!(roll_percent(30)))) return roll_percent(30);    // $8E91
    ai_action = rand_mod(9);    // $8E9A
    phi_ret_8ebf = rand_mod(9);    // $8E9D
    } else {
    local11 = rand_mod(100);    // $8EA6
    if ((!(((unsigned)local11 >= (unsigned)65)))) return ((unsigned)local11 < (unsigned)65);    // $8EAB
    if (!(((unsigned)local11 < (unsigned)90))) goto L_8EBC;    // $8EB3
    phi_ret_8ebf = roll_ai_action();    // $8EB9
    goto L_8EBF;    // $8EB9
L_8EBC:
    phi_ret_8ebf = reroll_ai_action();    // $8EBC
    }
L_8EBF:
    return phi_ret_8ebf;    // $8EBF
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank09.asm sub $8EC0
// $8EC0 tick_officer_cooldown
// (body @ $8EC5)

word tick_officer_cooldown(word arg1) {
    *(byte*)((arg1 + 2)) = (*(byte*)((arg1 + 2)) & 223);    // $8ECE
    *(byte*)(fp - 1) = (((unsigned)*(byte*)((arg1 + 4)) >> 4) & 15);    // $8ED6
    sub_byte_saturating((fp - 1), 1);    // $8EDE
    *(byte*)((arg1 + 4)) = (*(byte*)((arg1 + 4)) & 15);    // $8EE9
    *(byte*)((arg1 + 4)) = (*(byte*)((arg1 + 4)) | (*(byte*)(fp - 1) << 4));    // $8EF6
    return *(byte*)((arg1 + 4));    // $8EF7
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank09.asm sub $8EF8
// $8EF8 tick_all_officers
// (body @ $8EFD)

word tick_all_officers(void) {
    phi_val_8f0c = list_walk_77ed(0);    // $8F02
    while (*(word*)(local11)) {    // $8F0C
        tick_officer_cooldown(local11);    // $8F06
        phi_val_8f0c = (local11 + 7);    // $8F0B
        local11 = phi_val_8f0c;    // $8F0C
    }
    while (*(word*)(local11)) {    // $8F1A
        tick_officer_cooldown(local11);    // $8F16
        local11 = (local11 + 7);    // $8F1C
    }
    return *(word*)(local11);    // $8F22
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank09.asm sub $8F23
// $8F23 draw_char_at
// (body @ $8F28)

word draw_char_at(word arg1, word arg2) {
    return draw_char_tiles((msg_win_x + 1), (msg_win_y + arg1), text_color, arg2);    // $8F3C
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank09.asm sub $8F3D
// $8F3D toggle_cursor_sprite
// (body @ $8F42)

word toggle_cursor_sprite(word arg1) {
    return syscall_invoke_struct(25, (arg1 + 256), ((((unit_scr_y << 3) - 1) << 8) + (unit_scr_x << 3)), 0xE0E0, 0xE0E0, 0);    // $8F65
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank09.asm sub $8F66
// $8F66 draw_prompt_2x
// (body @ $8F6B)

word draw_prompt_2x(void) {
    return render_text_2x(0x9EDE);    // $8F72
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank09.asm sub $8F73
// $8F73 msg_and_wait
// (body @ $8F78)

word msg_and_wait(word arg1) {
    draw_message_row();    // $8F78
    render_text(arg1);    // $8F7C
    return delay_abortable(1);    // $8F85
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank09.asm sub $8F86
// $8F86 set_officer_cell
// (body @ $8F8B)

word set_officer_cell(word arg1) {
    erase_unit(arg1);    // $8F8C
    *(byte*)((arg1 + 5)) = cur_cell_x;    // $8F96
    *(byte*)((arg1 + 6)) = cur_cell_y;    // $8F9D
    return draw_unit(arg1, 0);    // $8FA4
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank09.asm sub $8FA5
// $8FA5 animate_clash
// (body @ $8FAA)

word animate_clash(word arg1, word arg2, word arg3, word arg4, word arg5) {
    toggle_cursor_sprite(0);    // $8FAB
    phi_val_8fcd = 0;    // $8FB0
    while (((unsigned)local11 < (unsigned)(7 - arg5))) {    // $8FCD
        set_unit_screen_pos(arg1, arg2);    // $8FB5
        enter_battle_ui(21);    // $8FBB
        set_unit_screen_pos(arg3, arg4);    // $8FC1
        enter_battle_ui(21);    // $8FC7
        phi_val_8fcd = (local11 + 1);    // $8FCC
        local11 = phi_val_8fcd;    // $8FCD
    }
    return ((unsigned)local11 < (unsigned)(7 - arg5));    // $8FD9
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank09.asm sub $8FDA
// $8FDA msg_and_prompt
// (body @ $8FDF)

word msg_and_prompt(void) {
    draw_message_row();    // $8FDF
    return render_text(msg_direction);    // $8FE9
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank09.asm sub $8FEA
// $8FEA anim_frame
// (body @ $8FEF)

word anim_frame(void) {
    return ?;    // $8FEF
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank09.asm sub $8FF0
// $8FF0 set_unit_screen_pos
// (body @ $8FF5)

word set_unit_screen_pos(word arg1, word arg2) {
    unit_scr_x = ((arg1 << 1) + 2);    // $8FF8
    unit_scr_y = (((arg1 & 1) ? 3 : 4) + (arg2 << 1));    // $900B
    if (cmd_window_open) {    // $9011
    }
L_901A:
    enter_battle_ui(18);    // $9016
    phi_ret_9023 = cursor_shown;    // $901D
    if (phi_ret_9023) {    // $901D
    phi_ret_9023 = move_cursor_sprite();    // $9020
    }
L_9023:
    return phi_ret_9023;    // $9023
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank09.asm sub $9024
// $9024 draw_action_prompt
// (body @ $9029)

word draw_action_prompt(void) {
    if (cursor_shown) {    // $902C
    }
L_9042:
    syscall_invoke_struct(7, (msg_win_x + 1), (msg_win_y + 1), 10, 9, 0, 0);    // $903E
    move_cursor_sprite();    // $9042
    local11 = (msg_win_x + 1);    // $9049
    set_cursor_clamped(local11, (msg_win_y + 1));    // $9050
    return draw_format(0x9EF1, (local11 + 32));    // $905F
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank09.asm sub $9060
// $9060 draw_message_row
// (body @ $9065)

word draw_message_row(void) {
    if (cursor_shown) {    // $9068
    }
L_907E:
    syscall_invoke_struct(7, (msg_win_x + 1), (msg_win_y + 2), 10, 8, 0, 0);    // $907A
    move_cursor_sprite();    // $907E
    local11 = (msg_win_x + 1);    // $9085
    set_cursor_clamped(local11, (msg_win_y + 2));    // $908C
    return draw_format(0x9EF6, (local11 + 32));    // $909B
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank09.asm sub $909C
// $909C flash_unit
// (body @ $90A1)

word flash_unit(word arg1) {
    set_unit_screen_pos(*(byte*)((arg1 + 5)), *(byte*)((arg1 + 6)));    // $90A9
    local11 = 0;    // $90AE
    do {    // $90AF
        anim_frame();    // $90AF
        wait_frames(3);    // $90B3
        local11 = (local11 + 1);    // $90B9
    } while (((unsigned)local11 < (unsigned)4));    // $90BD
    return ((unsigned)local11 < (unsigned)4);    // $90C0
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank09.asm sub $90C1
// $90C1 draw_deploy_label
// (body @ $90C6)

word draw_deploy_label(word arg1) {
    set_cursor_xy((deploy_win_x + 1), ((((unsigned)arg1 % (unsigned)10) << 1) + 4));    // $90D1
    return render_text((*(word*)(((arg1 << 1) + 0x7E8C)) ? 0x9EFB : 0x9F05));    // $90ED
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank09.asm sub $90EE
// $90EE draw_deploy_grid
// (body @ $90F3)

word draw_deploy_grid(word arg1, word arg2) {
    syscall_invoke_struct(7, (deploy_win_x + 1), (deploy_win_y + 2), 10, 21, 0, 0);    // $9103
    local11 = (deploy_win_x + 2);    // $910B
    local9 = 0;    // $910D
    local10 = 4;    // $910F
    do {    // $9110
        draw_char_tiles(local11, local10, (officer_routed(find_roster_node(*(word*)(arg1))) ? 0 : 2), *(word*)(arg1));    // $9131
        draw_deploy_label((arg2 - 1));    // $9138
        arg1 = (arg1 + 2);    // $913E
        arg2 = (arg2 + 1);    // $9141
        local9 = (local9 + 1);    // $9144
        if ((!((((unsigned)local9 < (unsigned)10) || !(*(word*)(arg1)))))) return *(word*)(arg1);    // $914D
        local10 = (local10 + 2);    // $9155
    } while (((unsigned)local10 < (unsigned)23));    // $915A
    return ((unsigned)local10 < (unsigned)23);    // $915D
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank09.asm sub $915E
// $915E refresh_cell
// (body @ $9163)

word refresh_cell(word arg1, word arg2) {
    local11 = unit_at_cell(arg1, arg2);    // $9169
    if (unit_at_cell(arg1, arg2)) goto L_9176;    // $916A
    phi_ret_917c = draw_cell_terrain(arg1, arg2);    // $9173
    goto L_917C;    // $9173
L_9176:
    phi_ret_917c = draw_unit(local11, 0);    // $9178
L_917C:
    return phi_ret_917c;    // $917C
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank09.asm sub $917D
// $917D draw_hp_number
// (body @ $9182)

word draw_hp_number(word arg1, word arg2, word arg3, word arg4, word arg5) {
    if (arg5) goto L_918B;    // $9184
    goto L_9195;    // $9188
L_918B:
L_9195:
    *(byte*)(fp - 5) = (arg4 ? 26 : 13);    // $9195
    if (((unsigned)arg3 < (unsigned)100)) {    // $91A0
    } else {
    }
L_91B8:
    *(byte*)&local11 = ((((unsigned)arg3 / (unsigned)10) ? (((unsigned)arg3 / (unsigned)10) + 96) : 106) + *(byte*)(fp - 5));    // $91BA
    *(byte*)(fp - 1) = ((((unsigned)arg3 < (unsigned)100) ? (((unsigned)arg3 % (unsigned)10) + 96) : 107) + *(byte*)(fp - 5));    // $91D4
    if (arg4) {    // $91D8
L_91DB:
    } else {
    if (arg5) goto L_91DB;    // $91E3
    }
L_91E8:
    *(byte*)(fp - 3) = 30;    // $91E8
    *(byte*)&local10 = 30;    // $91EB
    return syscall_invoke_struct(8, arg1, arg2, 2, 1, &local11, &local10, syscall_invoke_struct(4, 0));    // $9206
    }
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank09.asm sub $9207
// $9207 draw_unit
// (body @ $920C)

word draw_unit(word arg1, word arg2) {
    local11 = *(byte*)((arg1 + 5));    // $920F
    local10 = *(byte*)((arg1 + 6));    // $9213
    local9 = ((local11 << 1) + 2);    // $9217
    local8 = (((local11 & 1) ? 3 : 4) + (local10 << 1));    // $9228
    local7 = officer_side(arg1);    // $922E
    *(word*)(fp - 15) = *(word*)(arg1);    // $9231
    local6 = ((((roster_leader(local7) == *(word*)(fp - 15)) ? 1 : 0) + (local7 << 1)) << 1);    // $9249
    *(word*)(fp - 17) = (*(byte*)((((local10 * 14) + local11) + 0x7BEC)) & 64);    // $9257
    draw_cell_terrain(local11, local10);    // $925B
    syscall_invoke_struct(8, local9, local8, 1, 1, *(word*)(((local6 << 1) + 0x9ECE)), *(word*)((((local6 + 1) << 1) + 0x9ECE)), 243);    // $9278
    if (officer_captured(arg1)) {    // $9281
    }
L_9298:
    syscall_invoke_struct(8, (local9 + 1), local8, 1, 1, 0xAE98, 0xAE99, 243);    // $9294
    local8 = (local8 + 1);    // $929A
    *(byte*)(fp - 13) = *(byte*)((*(word*)(fp - 15) + 16));    // $92A0
    if ((!(*(byte*)((*(word*)(fp - 15) + 16))) || arg2)) {    // $92A7
    phi_push_92ba = *(byte*)((*(word*)(fp - 15) + 5));    // $92B1
    } else {
    phi_push_92ba = *(byte*)(fp - 13);    // $92B7
    }
L_92BA:
    draw_hp_number(local9, local8, phi_push_92ba, 0, *(word*)(fp - 17));    // $92BD
    *(byte*)((((local10 * 14) + local11) + 0x7BEC)) = (*(byte*)((((local10 * 14) + local11) + 0x7BEC)) | (local7 ? 32 : 16));    // $92DA
    return *(byte*)((((local10 * 14) + local11) + 0x7BEC));    // $92DB
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank09.asm sub $92DC
// $92DC draw_cell_terrain
// (body @ $92E1)

word draw_cell_terrain(word arg1, word arg2) {
    set_unit_screen_pos(arg1, arg2);    // $92E3
    *(byte*)((((arg2 * 14) + arg1) + 0x7BEC)) = (*(byte*)((((arg2 * 14) + arg1) + 0x7BEC)) & 207);    // $92F7
    local11 = cell_terrain(arg1, arg2);    // $92FE
    syscall_invoke_struct(8, unit_scr_x, unit_scr_y, 2, 2, (((local11 << 1) << 1) + 0xAD3C), (((local11 << 1) << 1) + 0xAD88), 243);    // $931B
    phi_ret_9340 = cell_targeted(arg1, arg2);    // $9325
    if (phi_ret_9340) {    // $9325
    phi_ret_9340 = syscall_invoke_struct(8, unit_scr_x, (unit_scr_y + 1), 2, 1, 0xAE8C, 0xAE8E, 243);    // $933C
    }
L_9340:
    return phi_ret_9340;    // $9340
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank09.asm sub $9341
// $9341 erase_unit
// (body @ $9346)

word erase_unit(word arg1) {
    return draw_cell_terrain(*(byte*)((arg1 + 5)), *(byte*)((arg1 + 6)));    // $9352
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank09.asm sub $9353
// $9353 draw_battle_status
// (body @ $9358)

word draw_battle_status(void) {
    if (!(cmd_window_open)) return cmd_window_open;    // $935B
    local7 = collect_officers(0, 1);    // $936C
    local11 = sum_officer_field(0, 1);    // $937A
    local6 = collect_officers(1, 1);    // $9388
    local9 = sum_officer_field(1, 1);    // $9396
    local5 = (collect_officers(1, 0) + local6);    // $93A6
    local10 = local9;    // $93A8
    phi_val_93b9 = 0x7947;    // $93AC
    while (*(word*)(local4)) {    // $93B9
        local10 = (local10 + *(byte*)((local3 + 16)));    // $93B6
        phi_val_93b9 = (local4 + 2);    // $93B8
        local4 = phi_val_93b9;    // $93B9
        local3 = *(word*)(local4);    // $93BC
    }
    local8 = (deploy_win_x + 1);    // $93C4
    draw_format(0x9F07, (local8 + 32), (local8 + 32), local7, local11);    // $93D2
    local8 = (local8 + 6);    // $93DA
    draw_format(0x9F1E, (local8 + 32), (local8 + 32), local6, local5, local9, local10);    // $93EA
    return draw_format(0x9F43, (deploy_win_x + 33));    // $93FB
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank09.asm sub $93FC
// $93FC hide_command_box
// (body @ $9401)

word hide_command_box(void) {
    phi_ret_9420 = cmd_window_open;    // $9404
    if (phi_ret_9420) {    // $9404
    syscall_invoke_struct(8, deploy_win_x, deploy_win_y, 12, 16, deploy_sprite_chr, battle_sprite_h0, 1);    // $9418
    cmd_window_open = 0;    // $941D
    phi_ret_9420 = 0;    // $941D
    }
L_9420:
    return phi_ret_9420;    // $9420
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank09.asm sub $9421
// $9421 hide_message_box
// (body @ $9426)

word hide_message_box(void) {
    phi_ret_9444 = cursor_shown;    // $9429
    if (phi_ret_9444) {    // $9429
    syscall_invoke_struct(8, msg_win_x, msg_win_y, 12, 11, battle_sprite_h1, battle_sprite_h2, 1);    // $943C
    cursor_shown = 0;    // $9441
    phi_ret_9444 = 0;    // $9441
    }
L_9444:
    return phi_ret_9444;    // $9444
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank09.asm sub $9445
// $9445 move_cursor_sprite
// (body @ $944A)

word move_cursor_sprite(void) {
    if (cmd_window_open) {    // $944D
    } else {
    if (!(((unsigned)unit_scr_x > (unsigned)17))) goto L_9463;    // $945C
    goto L_9473;    // $9460
L_9463:
    }
L_9473:
    local11 = (((unsigned)unit_scr_x < (unsigned)14) ? 19 : msg_win_x);    // $9473
    if (cmd_window_open) {    // $9477
L_947A:
    } else {
    if (((unsigned)unit_scr_y < (unsigned)13)) goto L_947A;    // $9484
    }
L_9497:
    local10 = (((unsigned)unit_scr_y > (unsigned)17) ? 2 : msg_win_y);    // $9497
    if (cursor_shown) goto L_94BB;    // $949B
    syscall_invoke_struct(24, local11, local10, 12, 11, battle_sprite_h1, battle_sprite_h2, 1);    // $94AB
    goto L_950C;    // $94B8
L_94BB:
    if (((local11 != msg_win_x) || (local10 != msg_win_y))) {    // $94C8
    syscall_invoke_struct(24, msg_win_x, msg_win_y, 12, 11, battle_sprite_h3, battle_sprite_h4, 1);    // $94DC
    syscall_invoke_struct(8, msg_win_x, msg_win_y, 12, 11, battle_sprite_h1, battle_sprite_h2, 1);    // $94F0
L_950C:
    syscall_invoke_struct(24, local11, local10, 12, 11, battle_sprite_h1, battle_sprite_h2, 1);    // $9501
    }
L_9515:
    syscall_invoke_struct(8, local11, local10, 12, 11, battle_sprite_h3, battle_sprite_h4, 1);    // $9511
    msg_win_x = local11;    // $9516
    msg_win_y = local10;    // $951A
    cursor_shown = 1;    // $951E
    return 1;    // $9521
    }
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank09.asm sub $9522
// $9522 highlight_zone
// (body @ $9527)

word highlight_zone(word arg1, word arg2) {
    draw_fmt_de18((player_side ? 2 : 3));    // $9533
    local10 = 0;    // $9538
L_9539:
    local11 = 0;    // $953A
L_953B:
    if (!((*(byte*)((((local10 * 14) + local11) + 0x7C94)) == *(byte*)&arg2))) goto L_958B;    // $954B
    if (!(cell_free(local11, local10))) goto L_958B;    // $9554
    if (!(arg1)) goto L_9564;    // $9558
    draw_cell_terrain(local11, local10);    // $955D
    goto L_958B;    // $9561
L_9564:
    local9 = ((local11 << 1) + 2);    // $9567
    local8 = (((local11 & 1) ? 4 : 5) + (local10 << 1));    // $9578
    set_cursor_xy(local9, local8);    // $957B
L_958B:
    draw_format(0x9F4B, (*(byte*)&arg2 + 1));    // $9587
    local11 = (local11 + 1);    // $958D
    if (((unsigned)local11 < (unsigned)14)) goto L_953B;    // $9591
    local10 = (local10 + 1);    // $9596
    if (((unsigned)local10 < (unsigned)12)) goto L_9539;    // $959A
    return draw_fmt_de18(0);    // $95A2
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank09.asm sub $95A3
// $95A3 officer_health
// (body @ $95A8)

word officer_health(word arg1) {
    return (*(byte*)((arg1 + 4)) & 15);    // $95AD
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank09.asm sub $95AE
// $95AE officer_charged
// (body @ $95B3)

word officer_charged(word arg1) {
    return (*(byte*)((arg1 + 2)) & 8);    // $95B8
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank09.asm sub $95B9
// $95B9 officer_captured
// (body @ $95BE)

word officer_captured(word arg1) {
    return (*(byte*)((*(word*)(arg1) + 17)) & 64);    // $95C6
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank09.asm sub $95C7
// $95C7 escape_check
// (body @ $95CC)

word escape_check(word arg1, word arg2) {
    if (!((cell_terrain(*(byte*)((arg1 + 5)), *(byte*)((arg1 + 6))) == 16))) goto L_9626;    // $95DB
    local11 = cell_terrain(cur_cell_x, cur_cell_y);    // $95E8
    local10 = ((officer_charged(arg1) ? 60 : 30) + *(word*)(((local11 << 1) + 0x9F50)));    // $9602
    if ((local11 == 16)) {    // $9607
    if (((arg2 == 2) || (arg2 == 3))) {    // $9613
    phi_val_9628 = (local10 + 30);    // $961B
    } else {
    phi_val_9628 = (local10 - 20);    // $9623
    goto L_9628;    // $9623
L_9626:
    phi_val_9628 = 100;    // $9626
    }
L_9628:
    local10 = phi_val_9628;    // $9628
L_9629:
    return roll_percent(local10);    // $962E
    }
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank09.asm sub $962F
// $962F is_overwhelmed
// (body @ $9634)

word is_overwhelmed(word arg1) {
    return ((unsigned)((unsigned)*(byte*)((*(word*)(arg1) + 16)) >> 2) < (unsigned)sum_adjacent_enemies(*(byte*)((arg1 + 5)), *(byte*)((arg1 + 6))));    // $964A
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank09.asm sub $964B
// $964B can_reinforce
// (body @ $9650)

word can_reinforce(word arg1, word arg2) {
    if ((!((*(byte*)((arg1->subordinate + 3)) == *(byte*)((*(word*)(arg2) + 3)))))) return 0;    // $965D
    local9 = officer_side(arg2);    // $9667
    local8 = 0;    // $9669
    *(byte*)(fp - 9) = ((unsigned)(arg1 - 0x733A) / (unsigned)24);    // $9672
    if ((*(byte*)(list77df_elem(local9)) == *(byte*)(fp - 9))) {    // $9681
    phi_val_96a5 = list_walk_77ed(local9);    // $9689
    while (*(word*)(local11)) {    // $96A5
        if ((*(byte*)((local11 + 2)) & 4)) goto L_96A3;    // $9691
        if ((*(byte*)((local10 + 4)) == *(byte*)(fp - 9))) {    // $969D
        local8 = (local8 + 1);    // $96A2
        }
L_96A3:
        phi_val_96a5 = (local11 + 7);    // $96A4
        local11 = phi_val_96a5;    // $96A5
        local10 = *(word*)(local11);    // $96A8
    }
    }
L_96AC:
    return ((unsigned)(get_prefecture_castles(arg1) * 5) > (unsigned)(list_count(arg1) - local8));    // $96C4
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank09.asm sub $96C5
// $96C5 find_reinforcements
// (body @ $96CA)

word find_reinforcements(word arg1) {
    local10 = 0;    // $96CB
    phi_val_96fb = reinforce_list;    // $96CF
    while ((*(byte*)(local11) != 255)) {    // $96FB
        local9 = ((*(byte*)(local11) * 24) + 0x733A);    // $96DB
        if (!(*(word*)((local9 + 22)))) goto L_96EC;    // $96E0
        if (can_reinforce(local9, arg1)) {    // $96E9
L_96EC:
        local10 = (local10 + 1);    // $96EE
        *(word*)((((local10 - 1) << 1) + 0x7F0A)) = *(byte*)(local11);    // $96F8
        }
L_96F9:
        phi_val_96fb = (local11 + 1);    // $96FA
        local11 = phi_val_96fb;    // $96FB
    }
    *(word*)(((local10 << 1) + 0x7F0A)) = 255;    // $970F
    return ((unsigned)local10 > (unsigned)0);    // $9713
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank09.asm sub $9714
// $9714 cell_reachable
// (body @ $9719)

word cell_reachable(word arg1, word arg2) {
    return (*(byte*)((((arg2 * 14) + arg1) + 0x7BEC)) & 128);    // $9727
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank09.asm sub $9728
// $9728 cell_targeted
// (body @ $972D)

word cell_targeted(word arg1, word arg2) {
    return (*(byte*)((((arg2 * 14) + arg1) + 0x7BEC)) & 64);    // $973A
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank09.asm sub $973B
// $973B cell_side_occupied
// (body @ $9740)

word cell_side_occupied(word arg1, word arg2, word arg3) {
    return ((((*(byte*)&arg3 + 1) << 4) & *(byte*)((((arg2 * 14) + arg1) + 0x7BEC))) & 48);    // $9756
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank09.asm sub $9757
// $9757 officer_routed
// (body @ $975C)

word officer_routed(word arg1) {
    return (*(byte*)((arg1 + 2)) & 16);    // $9762
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank09.asm sub $9763
// $9763 check_leader_routed
// (body @ $9768)

word check_leader_routed(void) {
    local11 = 0;    // $9769
    do {    // $976A
        local10 = find_side_free_officer(local11);    // $976F
        if (find_side_free_officer(local11)) {    // $9770
        if (officer_routed(local10)) goto L_9787;    // $9778
        battle_result = 0;    // $977C
        battle_winner = (local11 ^ 1);    // $9782
        return 1;    // $9786
        }
L_9787:
        local11 = (local11 + 1);    // $9789
    } while (((unsigned)local11 <= (unsigned)1));    // $978D
    return 0;    // $9791
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank09.asm sub $9792
// $9792 check_side_empty
// (body @ $9797)

word check_side_empty(void) {
    if (collect_officers(0, 1)) goto L_97B1;    // $97A4
    battle_result = 0;    // $97A8
    battle_winner = 1;    // $97AC
    return 1;    // $97B0
L_97B1:
    if (collect_officers(1, 1)) goto L_97CB;    // $97BE
    battle_result = 0;    // $97C2
    battle_winner = 0;    // $97C6
    return 1;    // $97CA
L_97CB:
    return 0;    // $97CC
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank09.asm sub $97CD
// $97CD check_castle_lost
// (body @ $97D2)

word check_castle_lost(void) {
    local10 = 0;    // $97D3
L_97D4:
    local11 = 0;    // $97D5
L_97D6:
    if (!((cell_terrain(local11, local10) == 8))) goto L_97ED;    // $97DE
    if (!(cell_side_occupied(local11, local10, 0))) return 0;    // $97E8
    local11 = (local11 + 1);    // $97EF
    if (((unsigned)local11 < (unsigned)14)) goto L_97D6;    // $97F3
    local10 = (local10 + 1);    // $97F8
    if (((unsigned)local10 < (unsigned)12)) goto L_97D4;    // $97FC
    return 1;    // $9800
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank09.asm sub $9801
// $9801 has_enemy_adjacent
// (body @ $9806)

word has_enemy_adjacent(word arg1, word arg2) {
    local10 = cur_cell_x;    // $9809
    local9 = cur_cell_y;    // $980D
    local11 = 1;    // $980F
    do {    // $9810
        if (!(!(enemy_in_dir(arg1, arg2, local11)))) return 1;    // $9817
        local11 = (local11 + 1);    // $981E
    } while (((unsigned)local11 <= (unsigned)6));    // $9822
    cur_cell_x = local10;    // $9826
    cur_cell_y = local9;    // $982A
    return 0;    // $982E
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank09.asm sub $982F
// $982F cell_free
// (body @ $9834)

word cell_free(word arg1, word arg2) {
    return !((cell_side_occupied(arg1, arg2, 2) || cell_targeted(arg1, arg2)));    // $984C
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank09.asm sub $984D
// $984D find_best_adjacent
// (body @ $9852)

word find_best_adjacent(word arg1, word arg2, word arg3) {
    local10 = 0;    // $9853
    local6 = 0;    // $9855
    shuffle_dirs();    // $9856
    local11 = 0;    // $985A
    do {    // $985B
        switch (move_cursor_dir(*(byte*)((arg1 + 5)), *(byte*)((arg1 + 6)), *(word*)(((local11 << 1) + 0x7EFE)))) {    // $986F
        case 16:
            if (!(arg3)) goto L_98B9;    // $9885
        case 9:
            if (!(officer_captured(arg2))) goto L_98B9;    // $988D
        default:
            if (cell_free(cur_cell_x, cur_cell_y)) {    // $989A
            local9 = terrain_move_cost(cur_cell_x, cur_cell_y);    // $98A7
            if (((unsigned)terrain_move_cost(cur_cell_x, cur_cell_y) > (unsigned)local10)) {    // $98AA
            local8 = cur_cell_x;    // $98B0
            local7 = cur_cell_y;    // $98B4
            local10 = local9;    // $98B6
            local6 = 1;    // $98B8
            }
            }
        case 17:
        case 18:
        }
L_98B9:
        local11 = (local11 + 1);    // $98BB
    } while (((unsigned)local11 < (unsigned)6));    // $98BF
    cur_cell_x = local8;    // $98C3
    cur_cell_y = local7;    // $98C7
    return local6;    // $98CB
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank09.asm sub $98CC
// $98CC select_deploy_slot
// (body @ $98D1)

word select_deploy_slot(word arg1) {
    local10 = (deploy_win_x + 1);    // $98D5
    local9 = ((unsigned)(arg1 - 1) / (unsigned)10);    // $98DA
    syscall_invoke_struct(7, local10, 24, 10, 1, 0, 0);    // $98E3
    set_cursor_xy((local10 + 4), 24);    // $98EC
    phi_98fb_0 = 0x9F76;    // $98F8
    phi_98fb_1 = (deploy_page + 1);    // $98F8
    phi_98fb_2 = (local9 + 1);    // $98F8
L_98FB:
    draw_format(phi_98fb_0, phi_98fb_1, phi_98fb_2);    // $98FB
    if (((unsigned)local9 > (unsigned)deploy_page)) {    // $9909
    phi_push_9917 = 10;    // $990D
    } else {
    phi_push_9917 = (arg1 - (local9 * 10));    // $9916
    }
L_9917:
    local11 = grid_select(phi_push_9917, local10, 4, 0, 2, 10);    // $9923
    if ((local11 != 1)) goto L_99BE;    // $9928
    if (!(local9)) goto L_99BA;    // $992C
    syscall_invoke_struct(7, local10, 24, 10, 1, 0, 0);    // $9937
    set_cursor_xy(local10, 24);    // $993E
L_9949:
    render_text(msg_change);    // $9945
    if (input_pending()) goto L_9949;    // $994C
    menu_init_flag = 0;    // $9950
    local11 = grid_select(1, local10, 24, 0, 0, 1);    // $9965
    if (((local11 == 1))) return 255;    // $996A
    deploy_page = (deploy_page + 1);    // $9975
    if (((unsigned)deploy_page > (unsigned)local9)) {    // $997A
    deploy_page = 0;    // $997E
    }
L_9981:
    draw_deploy_grid(((deploy_page * 20) + 0x7947), ((deploy_page * 10) + 1));    // $9993
    syscall_invoke_struct(7, local10, 24, 10, 1, 0, 0);    // $999F
    set_cursor_xy((local10 + 4), 24);    // $99A8
    phi_98fb_0 = 0x9F86;    // $99B7
    phi_98fb_1 = (deploy_page + 1);    // $99B7
    phi_98fb_2 = (local9 + 1);    // $99B7
    goto L_98FB;    // $99B7
L_99BA:
    return 255;    // $99BD
L_99BE:
    return (((deploy_page * 10) + local11) - 1);    // $99C6
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank09.asm sub $99C8
// $99C8 read_move_input
// (body @ $99CD)

word read_move_input(void) {
    set_unit_screen_pos(cur_cell_x, cur_cell_y);    // $99D3
    toggle_cursor_sprite(1);    // $99D8
    local11 = 0;    // $99DD
    while (1) {    // $99DE
L_99DE:
        wait_frames(2);    // $99DF
        local11 = read_input_repeat(10, local11);    // $99E9
        switch (local11) {    // $99EB
            case 0: goto L_9A1C;    // $99EB
            case 1: goto L_9A4A;    // $99EB
            case 2: goto L_9A51;    // $99EB
            case 16: goto L_9A60;    // $99EB
            case 32: goto L_9A58;    // $99EB
            case 64: goto L_9A68;    // $99EB
            case 80: goto L_9A5C;    // $99EB
            case 96: goto L_9A70;    // $99EB
            case 128: goto L_9A74;    // $99EB
            case 144: goto L_9A64;    // $99EB
            case 160: goto L_9A7C;    // $99EB
            default: goto L_9A23;    // $99EB
        }    // $99EB
L_9A1C:
        input_repeat_active = 0;    // $9A1D
        input_repeat_mode = 0;    // $9A20
L_9A23:
        phi_val_9a24 = 0;    // $9A23
L_9A24:
        local10 = phi_val_9a24;    // $9A24
        if (!(local10)) continue;    // $9A26
        input_repeat_mode = 1;    // $9A2A
        move_cursor_dir(cur_cell_x, cur_cell_y, local10);    // $9A34
        set_unit_screen_pos(cur_cell_x, cur_cell_y);    // $9A3E
        toggle_cursor_sprite(1);    // $9A43
        continue;    // $9A47
L_9A4A:
        toggle_cursor_sprite(0);    // $9A4B
        return 1;    // $9A50
L_9A51:
        toggle_cursor_sprite(0);    // $9A52
        return 0;    // $9A57
L_9A58:
        phi_val_9a24 = 2;    // $9A59
        goto L_9A24;    // $9A59
L_9A5C:
        phi_val_9a24 = 4;    // $9A5D
        goto L_9A24;    // $9A5D
L_9A60:
        phi_val_9a24 = 5;    // $9A61
        goto L_9A24;    // $9A61
L_9A64:
        phi_val_9a24 = 6;    // $9A65
        goto L_9A24;    // $9A65
L_9A68:
        if (!((cur_cell_x & 1))) goto L_9A5C;    // $9A6D
L_9A70:
        phi_val_9a24 = 1;    // $9A71
        goto L_9A24;    // $9A71
L_9A74:
        if (!((cur_cell_x & 1))) goto L_9A64;    // $9A79
L_9A7C:
        phi_val_9a24 = 3;    // $9A7D
        goto L_9A24;    // $9A7D
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank09.asm sub $9A80
// $9A80 select_move_target
// (body @ $9A85)

word select_move_target(void) {
L_9ADC:
    syscall_invoke_struct(25, 0x0101, ((((unit_scr_y << 3) - 1) << 8) + (unit_scr_x << 3)), ((*(byte*)((((move_target_dir << 1) << 1) + 0x9F8F)) << 8) + *(byte*)((((move_target_dir << 1) << 1) + 0x9F8E))), ((*(byte*)((((move_target_dir << 1) << 1) + 0x9F91)) << 8) + *(byte*)((((move_target_dir << 1) << 1) + 0x9F90))), *(byte*)((move_target_dir + 0x9FAA)));    // $9AD8
    local11 = move_target_dir;    // $9ADF
    switch (syscall_invoke_struct(15, 0)) {    // $9AE6
    case 1:
        toggle_cursor_sprite(0);    // $9B14
        return move_target_dir;    // $9B1B
    case 2:
        toggle_cursor_sprite(0);    // $9B1D
        return 255;    // $9B24
    case 96:
L_9B25:
        phi_val_9b26 = 1;    // $9B25
L_9B26:
        move_target_dir = phi_val_9b26;    // $9B26
    default:
        if ((move_target_dir == local11)) goto L_9ADC;    // $9B2E
        syscall_invoke_struct(25, 0x0101, ((((unit_scr_y << 3) - 1) << 8) + (unit_scr_x << 3)), ((*(byte*)((((move_target_dir << 1) << 1) + 0x9F8F)) << 8) + *(byte*)((((move_target_dir << 1) << 1) + 0x9F8E))), ((*(byte*)((((move_target_dir << 1) << 1) + 0x9F91)) << 8) + *(byte*)((((move_target_dir << 1) << 1) + 0x9F90))), *(byte*)((move_target_dir + 0x9FAA)));    // $9B84
        enter_battle_ui(22);    // $9B8A
        goto L_9ADC;    // $9B8E
    case 32:
        phi_val_9b26 = 2;    // $9B92
        goto L_9B26;    // $9B92
    case 160:
L_9B95:
        phi_val_9b26 = 3;    // $9B96
        goto L_9B26;    // $9B96
    case 16:
        phi_val_9b26 = 5;    // $9B9A
        goto L_9B26;    // $9B9A
    case 64:
        if (!(((unsigned)move_target_dir > (unsigned)3))) goto L_9B25;    // $9BA2
    case 80:
        phi_val_9b26 = 4;    // $9BA6
        goto L_9B26;    // $9BA6
    case 128:
        if (!(((unsigned)move_target_dir > (unsigned)3))) goto L_9B95;    // $9BAE
    case 144:
        phi_val_9b26 = 6;    // $9BB2
        goto L_9B26;    // $9BB2
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank09.asm sub $9BB5
// $9BB5 confirm_prompt
// (body @ $9BBA)

word confirm_prompt(void) {
    toggle_cursor_sprite(0);    // $9BBB
    render_text(0x9FB1);    // $9BC2
    local11 = yes_no_input();    // $9BC9
    syscall_invoke_struct(9, 0, 0, 248, 0, 0);    // $9BD2
    return local11;    // $9BD7
}
