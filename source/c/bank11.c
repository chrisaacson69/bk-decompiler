// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank11.asm sub $A003
// $A003 battle_ui_dispatch2
// (body @ $A008)

word battle_ui_dispatch2(void) {
    switch (battle_ui_arg) {    // $A00B
    case 9:
        if (!(player_side)) goto L_A02A;    // $A023
    default:
L_A029:
        return ai_deploy_side1();    // $A029
L_A02A:
        deploy_side0();    // $A02A
        goto L_A029;    // $A02D
    case 0:
        init_battle();    // $A030
        goto L_A029;    // $A033
    case 16:
        ai_officer_turn();    // $A036
        goto L_A029;    // $A039
    case 17:
        return threat_at(ai_best_cell, ai_best_score);    // $A046
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank11.asm sub $A047
// $A047 place_officer_random
// (body @ $A04C)

word place_officer_random(word arg1) {
    *(byte*)(fp - 1) = *(byte*)(list77df_elem(officer_side(arg1)));    // $A057
L_A05A:
    cur_cell_y = 0;    // $A05B
L_A05E:
    cur_cell_x = 0;    // $A05F
L_A062:
    if (!((*(byte*)((((cur_cell_y * 14) + cur_cell_x) + 0x7C94)) == *(byte*)(fp - 1)))) goto L_A095;    // $A076
    if (!(cell_free(cur_cell_x, cur_cell_y))) goto L_A095;    // $A083
    if (!(!(roll_percent(50)))) return place_unit_cursor(arg1);    // $A08C
    cur_cell_x = (cur_cell_x + 1);    // $A099
    if (((unsigned)cur_cell_x < (unsigned)14)) goto L_A062;    // $A0A1
    cur_cell_y = (cur_cell_y + 1);    // $A0A8
    if (((unsigned)cur_cell_y < (unsigned)12)) goto L_A05E;    // $A0B0
    goto L_A05A;    // $A0B3
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank11.asm sub $A0B7
// $A0B7 try_deploy_adjacent
// (body @ $A0BC)

word try_deploy_adjacent(word arg1, word arg2, word arg3, word arg4) {
    *(word*)(fp - 5) = 0;    // $A0BD
    *(word*)(fp - 3) = (arg2 + 17);    // $A0C2
    *(byte*)(fp - 1) = *(byte*)(*(word*)(fp - 3));    // $A0C7
    *(byte*)(*(word*)(fp - 3)) = 0;    // $A0CD
    if (find_best_adjacent(arg3, arg1, 0)) {    // $A0D5
    if ((*(byte*)((((cur_cell_y * 14) + cur_cell_x) + 0x7C94)) == *(byte*)(list77df_elem(arg4)))) {    // $A0EF
    *(byte*)((arg1 + 5)) = cur_cell_x;    // $A0F8
    *(byte*)((arg1 + 6)) = cur_cell_y;    // $A0FF
    *(word*)(fp - 5) = 1;    // $A101
    }
    }
L_A103:
    *(byte*)(*(word*)(fp - 3)) = *(byte*)(fp - 1);    // $A108
    if (*(word*)(fp - 5)) {    // $A10B
    }
L_A114:
    draw_unit(arg1, 0);    // $A110
    return *(word*)(fp - 5);    // $A116
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank11.asm sub $A117
// $A117 score_cell_neighbors
// (body @ $A11C)

word score_cell_neighbors(word arg1, word arg2) {
    local11 = 0;    // $A11D
    phi_val_a142 = 1;    // $A11F
    while (((unsigned)local10 <= (unsigned)6)) {    // $A142
        local9 = move_cursor_dir(arg1, arg2, local10);    // $A129
        if ((move_cursor_dir(arg1, arg2, local10) != 255)) {    // $A12E
        local11 = (local11 + *(word*)(((lookup_9db8(local9) << 1) + 0xBA5A)));    // $A13F
        }
L_A140:
        phi_val_a142 = (local10 + 1);    // $A141
        local10 = phi_val_a142;    // $A142
    }
    return local11;    // $A14A
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank11.asm sub $A14B
// $A14B find_best_castle
// (body @ $A150)

word find_best_castle(void) {
    local9 = 0;    // $A151
    local6 = 255;    // $A155
    local10 = 0;    // $A157
L_A158:
    local11 = 0;    // $A159
L_A15A:
    local7 = cell_terrain(local11, local10);    // $A160
    if ((local7 == 8)) {    // $A164
    if (cell_free(local11, local10)) {    // $A16D
    local8 = score_cell_neighbors(local11, local10);    // $A176
    if (((unsigned)local8 > (unsigned)local9)) {    // $A17A
    local9 = local8;    // $A17E
    local6 = local11;    // $A180
    local5 = local10;    // $A182
    }
    }
    }
L_A183:
    local11 = (local11 + 1);    // $A185
    if (((unsigned)local11 < (unsigned)14)) goto L_A15A;    // $A189
    local10 = (local10 + 1);    // $A18E
    if (((unsigned)local10 < (unsigned)12)) goto L_A158;    // $A192
    if (((local6 == 255))) return 0;    // $A19A
    cur_cell_x = local6;    // $A1A0
    cur_cell_y = local5;    // $A1A4
    return 1;    // $A1A8
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank11.asm sub $A1A9
// $A1A9 deploy_officer_smart
// (body @ $A1AE)

word deploy_officer_smart(word arg1) {
    if (find_best_castle()) {    // $A1B1
    *(byte*)((arg1 + 5)) = cur_cell_x;    // $A1BA
    *(byte*)((arg1 + 6)) = cur_cell_y;    // $A1C1
    return draw_unit(arg1, 0);    // $A1C8
    }
L_A1C9:
    return place_officer_random(arg1);    // $A1CE
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank11.asm sub $A1CF
// $A1CF ai_deploy_and_announce
// (body @ $A1D4)

word ai_deploy_and_announce(word arg1) {
    local11 = *(word*)(arg1);    // $A1D6
    spend_move_pts(local11);    // $A1DF
    deploy_officer_smart(arg1);    // $A1E4
    draw_action_prompt();    // $A1E8
    render_text(msg_c2hasarrivedwithreinforce_ments);    // $A1EE
    draw_char_at(1, local11);    // $A1F4
    return draw_prompt_2x();    // $A1FB
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank11.asm sub $A1FC
// $A1FC ai_deploy_side1
// (body @ $A201)

word ai_deploy_side1(void) {
    local8 = find_side_free_officer(1);    // $A206
    if (find_side_free_officer(1)) {    // $A207
    }
L_A20F:
    deploy_officer_smart(local8);    // $A20B
    sort_ptrs_by_16(call_in_bank(2, 240, 0xAC4A, 1, 1));    // $A224
    phi_val_a257 = 0x7947;    // $A22B
    while (*(word*)(local11)) {    // $A257
        local9 = find_roster_node(local10);    // $A23A
        if ((local9 != local8)) {    // $A23E
        if (!(local8)) goto L_A250;    // $A242
        if (try_deploy_adjacent(local9, local10, local8, 1)) goto L_A255;    // $A24D
L_A250:
        }
L_A255:
        deploy_officer_smart(local9);    // $A251
        phi_val_a257 = (local11 + 2);    // $A256
        local11 = phi_val_a257;    // $A257
        local10 = *(word*)(local11);    // $A25A
    }
    return *(word*)(local11);    // $A25E
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank11.asm sub $A25F
// $A25F find_best_zone_cell
// (body @ $A264)

word find_best_zone_cell(word arg1) {
    local9 = 0;    // $A265
    local10 = 0;    // $A267
L_A268:
    local11 = 0;    // $A269
L_A26A:
    if ((*(byte*)((((local10 * 14) + local11) + 0x7C94)) == arg1)) {    // $A276
    if (cell_free(local11, local10)) {    // $A27F
    local8 = (terrain_move_cost(local11, local10) + score_cell_neighbors(local11, local10));    // $A291
    if (((unsigned)local8 > (unsigned)local9)) {    // $A295
    local9 = local8;    // $A299
    local7 = local11;    // $A29B
    local6 = local10;    // $A29D
    }
    }
    }
L_A29E:
    local11 = (local11 + 1);    // $A2A0
    if (((unsigned)local11 < (unsigned)14)) goto L_A26A;    // $A2A4
    local10 = (local10 + 1);    // $A2A9
    if (((unsigned)local10 < (unsigned)12)) goto L_A268;    // $A2AD
    cur_cell_x = local7;    // $A2B1
    cur_cell_y = local6;    // $A2B5
    return local6;    // $A2B8
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank11.asm sub $A2B9
// $A2B9 deploy_side0
// (body @ $A2BE)

word deploy_side0(void) {
    local9 = find_side_free_officer(0);    // $A2C3
    if (find_side_free_officer(0)) {    // $A2C4
    find_best_zone_cell(*(byte*)(side0_officer));    // $A2CC
    }
L_A2D5:
    place_unit_cursor(local9);    // $A2D1
    collect_officers(0, 1);    // $A2DE
    phi_val_a311 = 0x7947;    // $A2E5
    while (*(word*)(local10)) {    // $A311
        local8 = find_roster_node(local11);    // $A2F4
        if ((local8 != local9)) {    // $A2F8
        if (!(local9)) goto L_A30A;    // $A2FC
        if (try_deploy_adjacent(local8, local11, local9, 0)) goto L_A30F;    // $A307
L_A30A:
        }
L_A30F:
        place_officer_random(local8);    // $A30B
        phi_val_a311 = (local10 + 2);    // $A310
        local10 = phi_val_a311;    // $A311
        local11 = *(word*)(local10);    // $A314
    }
    return *(word*)(local10);    // $A318
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank11.asm sub $A319
// $A319 draw_battle_map
// (body @ $A31E)

word draw_battle_map(void) {
    local10 = 0;    // $A31F
L_A320:
    local11 = 0;    // $A321
L_A322:
    draw_cell_terrain(local11, local10);    // $A324
    local11 = (local11 + 1);    // $A32A
    if (((unsigned)local11 < (unsigned)14)) goto L_A322;    // $A32E
    local10 = (local10 + 1);    // $A333
    if (((unsigned)local10 < (unsigned)12)) goto L_A320;    // $A337
    return ((unsigned)local10 < (unsigned)12);    // $A33A
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank11.asm sub $A33B
// $A33B load_zone_grid
// (body @ $A340)

word load_zone_grid(void) {
    memcpy_banked(1, 245, ((*(byte*)(side1_officer) << 1) + 0x92F2), (fp - 147), 2);    // $A353
    memcpy_banked(1, 245, *(word*)(fp - 147), (fp - 145), 145);    // $A365
    *(word*)(fp - 149) = (fp - 145);    // $A36C
    *(word*)(fp - 151) = 0x7C94;    // $A372
    *(word*)(fp - 155) = 0;    // $A376
L_A379:
    if (!((*(word*)(fp - 155) < 168))) goto L_A3BD;    // $A380
    *(word*)(fp - 149) = (*(word*)(fp - 149) + 1);    // $A387
    *(byte*)(fp - 152) = *(byte*)((*(word*)(fp - 149) - 1));    // $A38C
    *(word*)(fp - 149) = (*(word*)(fp - 149) + 1);    // $A393
    *(byte*)(fp - 153) = *(byte*)((*(word*)(fp - 149) - 1));    // $A398
L_A39B:
    *(byte*)(fp - 153) = (*(byte*)(fp - 153) - 1);    // $A39F
    if (!((*(byte*)(fp - 153) + 1))) goto L_A379;    // $A3A3
    *(word*)(fp - 151) = (*(word*)(fp - 151) + 1);    // $A3AA
    *(byte*)((*(word*)(fp - 151) - 1)) = *(byte*)(fp - 152);    // $A3B2
    *(word*)(fp - 155) = (*(word*)(fp - 155) + 1);    // $A3B7
    goto L_A39B;    // $A3BA
L_A3BD:
    return *(word*)(fp - 155);    // $A3BD
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank11.asm sub $A3BE
// $A3BE load_terrain_scenario
// (body @ $A3C3)

word load_terrain_scenario(void) {
    local9 = get_scenario();    // $A3C6
    local11 = 0;    // $A3C8
    local10 = 0x7A9C;    // $A3CC
    while (((unsigned)local11 < (unsigned)168)) {    // $A3E5
        *(byte*)(local10) = *(byte*)(((((*(byte*)(local10) << 1) << 1) + local9) + 0xBA94));    // $A3DC
        local11 = (local11 + 1);    // $A3DF
        local10 = (local10 + 1);    // $A3E3
    }
    ai_scratch_0 = 135;    // $A3F0
    ai_scratch_4 = 222;    // $A3F6
    ai_scratch_1 = 136;    // $A3FC
    ai_scratch_5 = 30;    // $A401
    ai_scratch_2 = 137;    // $A407
    ai_scratch_6 = 222;    // $A40D
    ai_scratch_3 = 138;    // $A413
    ai_scratch_7 = 30;    // $A418
    return 30;    // $A41B
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank11.asm sub $A41C
// $A41C load_terrain_bank246
// (body @ $A421)

word load_terrain_bank246(void) {
    memcpy_banked(1, 246, ((*(byte*)(side1_officer) * 84) + 0x8004), (fp - 84), 84);    // $A437
    *(word*)(fp - 90) = 0;    // $A43C
    *(word*)(fp - 86) = (fp - 84);    // $A441
    *(word*)(fp - 88) = 0x7A9C;    // $A446
    while ((*(word*)(fp - 90) < 84)) {    // $A471
        *(word*)(fp - 88) = (*(word*)(fp - 88) + 1);    // $A44E
        *(byte*)((*(word*)(fp - 88) - 1)) = ((unsigned)*(byte*)(*(word*)(fp - 86)) >> 4);    // $A457
        *(word*)(fp - 88) = (*(word*)(fp - 88) + 1);    // $A45B
        *(byte*)((*(word*)(fp - 88) - 1)) = (*(byte*)(*(word*)(fp - 86)) & 15);    // $A464
        *(word*)(fp - 90) = (*(word*)(fp - 90) + 1);    // $A468
        *(word*)(fp - 86) = (*(word*)(fp - 86) + 1);    // $A46E
    }
    return (*(word*)(fp - 90) < 84);    // $A479
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank11.asm sub $A47A
// $A47A load_battle_map
// (body @ $A47F)

word load_battle_map(void) {
    load_terrain_bank246();    // $A47F
    load_terrain_scenario();    // $A482
    return load_zone_grid();    // $A488
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank11.asm sub $A489
// $A489 init_officer_battle
// (body @ $A48E)

word init_officer_battle(void) {
    *(byte*)(fp - 5) = (((unsigned)*(byte*)((side0_officer + 2)) / (unsigned)13) + 3);    // $A496
    phi_val_a4bd = 0x77ED;    // $A49C
    while (*(word*)(local11)) {    // $A4BD
        if (((unsigned)officer_stat(local10, 1) >= (unsigned)60)) {    // $A4AB
        } else {
        }
L_A4B5:
        *(byte*)((local11 + 3)) = 0;    // $A4B5
        *(byte*)((local11 + 4)) = 0;    // $A4BA
        phi_val_a4bd = (local11 + 7);    // $A4BC
        local11 = phi_val_a4bd;    // $A4BD
        local10 = *(word*)(local11);    // $A4C0
    }
    *(byte*)(fp - 5) = (((unsigned)*(byte*)((side1_officer + 2)) / (unsigned)12) + 2);    // $A4CC
    while (*(word*)(local11)) {    // $A4EE
        if (((unsigned)officer_stat(local10, 1) >= (unsigned)60)) {    // $A4DE
        } else {
        }
L_A4E8:
        *(byte*)((local11 + 3)) = 0;    // $A4E8
        *(byte*)((local11 + 4)) = 0;    // $A4ED
        local11 = (local11 + 7);    // $A4F0
        local10 = *(word*)(local11);    // $A4F3
    }
    return *(word*)(local11);    // $A4F7
        }
        }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank11.asm sub $A4F8
// $A4F8 alloc_battle_buffers
// (body @ $A4FD)

word alloc_battle_buffers(void) {
    if (msgbox_overlay_active) {    // $A500
    syscall_invoke_struct(1, 0, 1);    // $A506
    msgbox_overlay_active = 0;    // $A50B
    }
L_A51C:
    set_sprite_vram_ptr(saved_sprite_handle);    // $A518
    deploy_sprite_chr = alloc_sprite_vram(192);    // $A52A
    battle_sprite_h0 = (deploy_sprite_chr + 192);    // $A533
    battle_sprite_h1 = (battle_sprite_h0 + 192);    // $A53C
    battle_sprite_h2 = (battle_sprite_h1 + 132);    // $A545
    battle_sprite_h3 = (battle_sprite_h2 + 132);    // $A54E
    battle_sprite_h4 = (battle_sprite_h3 + 192);    // $A557
    cursor_shown = 0;    // $A55B
    cmd_window_open = 0;    // $A55E
    msg_win_x = 1;    // $A562
    deploy_win_x = 1;    // $A565
    deploy_win_y = 2;    // $A569
    msg_win_y = 18;    // $A56E
    return 18;    // $A571
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank11.asm sub $A572
// $A572 init_battle
// (body @ $A577)

word init_battle(void) {
    init_officer_battle();    // $A577
    load_battle_map();    // $A57A
    sub_DD5C(cell_flags2, 168, 0);    // $A584
    sub_DD5C(cell_flags, 168, 0);    // $A58F
    alloc_battle_buffers();    // $A593
    fade_out();    // $A596
    clear_nametable();    // $A599
    draw_battle_map();    // $A59C
    battle_result = 255;    // $A5A2
    battle_winner = 255;    // $A5A8
    ai_strategy = 255;    // $A5AE
    battle_turn = 0;    // $A5B2
    ai_action_cat = 5;    // $A5B6
    reroll_ai_action();    // $A5B9
    fire_mode = rand_mod(2);    // $A5C1
    local11 = 0;    // $A5C5
    do {    // $A5C6
        *(word*)(((local11 << 1) + 0x7EFE)) = (local11 + 1);    // $A5CF
        local11 = (local11 + 1);    // $A5D2
    } while (((unsigned)local11 < (unsigned)6));    // $A5D6
    return ((unsigned)local11 < (unsigned)6);    // $A5D9
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank11.asm sub $A5DA
// $A5DA ai_reinforce
// (body @ $A5DF)

word ai_reinforce(void) {
    phi_val_a61b = reinforce_list;    // $A5E2
    while ((*(byte*)(local11) != 255)) {    // $A61B
        *(word*)(fp - 5) = ((*(byte*)(fp - 3) * 24) + 0x733A);    // $A5EF
        if (*(word*)((*(word*)(fp - 5) + 22))) {    // $A5F6
        if (can_reinforce(*(word*)(fp - 5), cur_roster_node)) {    // $A602
        unit_enter_prefecture(cur_roster_node, *(byte*)(fp - 3));    // $A613
        return 1;    // $A618
        }
        }
L_A619:
        phi_val_a61b = (local11 + 1);    // $A61A
        local11 = phi_val_a61b;    // $A61B
        *(byte*)(fp - 3) = *(byte*)(local11);    // $A61E
    }
    phi_val_a652 = reinforce_list;    // $A62B
    while ((*(byte*)(local11) != 255)) {    // $A652
        if (*(word*)(((*(byte*)(fp - 3) * 24) + 0x7350))) goto L_A650;    // $A639
        unit_enter_prefecture(cur_roster_node, *(byte*)(fp - 3));    // $A64A
        return 1;    // $A64F
L_A650:
        phi_val_a652 = (local11 + 1);    // $A651
        local11 = phi_val_a652;    // $A652
        *(byte*)(fp - 3) = *(byte*)(local11);    // $A655
    }
    return 0;    // $A660
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank11.asm sub $A661
// $A661 attack_adjacent_castle
// (body @ $A666)

word attack_adjacent_castle(void) {
    if ((cell_terrain(work_cell_x, work_cell_y) != 8)) {    // $A674
    local11 = 1;    // $A678
    do {    // $A679
        if ((move_cursor_dir(work_cell_x, work_cell_y, local11) == 255)) goto L_A6B1;    // $A68A
        if ((cell_terrain(cur_cell_x, cur_cell_y) != 8)) goto L_A6B1;    // $A699
        local10 = enemy_unit_at(cur_cell_x, cur_cell_y);    // $A6A6
        if (enemy_unit_at(cur_cell_x, cur_cell_y)) {    // $A6A7
        ai_melee(local10);    // $A6AB
        return 1;    // $A6B0
        }
L_A6B1:
        local11 = (local11 + 1);    // $A6B3
    } while (((unsigned)local11 <= (unsigned)6));    // $A6B7
    }
L_A6BA:
    return 0;    // $A6BB
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank11.asm sub $A6BC
// $A6BC do_special_at_officer
// (body @ $A6C1)

word do_special_at_officer(word arg1) {
    cur_cell_x = *(byte*)((arg1 + 5));    // $A6C4
    cur_cell_y = *(byte*)((arg1 + 6));    // $A6CA
    if (!(!(try_move_to_target()))) return 1;    // $A6D0
    return 0;    // $A6D6
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank11.asm sub $A6D7
// $A6D7 attack_enemy_in_dir
// (body @ $A6DC)

word attack_enemy_in_dir(word arg1) {
    local11 = 1;    // $A6DD
    do {    // $A6DE
        if ((enemy_in_dir(work_cell_x, work_cell_y, local11) == arg1)) {    // $A6ED
        ai_melee(arg1);    // $A6F1
        return 1;    // $A6F6
        }
L_A6F7:
        local11 = (local11 + 1);    // $A6F9
    } while (((unsigned)local11 <= (unsigned)6));    // $A6FD
    return 0;    // $A701
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank11.asm sub $A702
// $A702 ai_attack_scan
// (body @ $A707)

word ai_attack_scan(word arg1) {
    local10 = 0;    // $A708
L_A709:
    if ((local10 != 1)) goto L_A717;    // $A70C
    if (!(above_avg_troops())) return 0;    // $A712
    shuffle_dirs();    // $A717
    local9 = 0;    // $A71B
L_A71C:
    if (((unsigned)move_cursor_dir(*(byte*)((arg1 + 5)), *(byte*)((arg1 + 6)), *(word*)(((local9 << 1) + 0x7EFE))) >= (unsigned)17)) goto L_A791;    // $A733
    local7 = cur_cell_y;    // $A739
    local8 = cur_cell_x;    // $A73E
    local11 = enemy_unit_at(cur_cell_x, cur_cell_y);    // $A744
    if (!(enemy_unit_at(cur_cell_x, cur_cell_y))) goto L_A757;    // $A745
    if (!(!((*(*(word*)(((local10 << 1) + dispatch_ai_pred))))(local11)))) return 1;    // $A752
    if ((move_cursor_dir(local8, local7, *(word*)(((local9 << 1) + 0x7EFE))) == 255)) goto L_A791;    // $A769
    local11 = enemy_unit_at(cur_cell_x, cur_cell_y);    // $A776
    if (!(enemy_unit_at(cur_cell_x, cur_cell_y))) goto L_A791;    // $A777
    if (!(((unsigned)*(byte*)((local11 + 3)) > (unsigned)0))) goto L_A791;    // $A77F
    if (!(!((*(*(word*)(((local10 << 1) + dispatch_ai_pred))))(local11)))) return 1;    // $A78C
    local9 = (local9 + 1);    // $A793
    if (((unsigned)local9 < (unsigned)6)) goto L_A71C;    // $A797
    local10 = (local10 + 1);    // $A79C
    if (((unsigned)local10 < (unsigned)2)) goto L_A709;    // $A7A0
    return 0;    // $A7A4
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank11.asm sub $A7A5
// $A7A5 castle_adjacent
// (body @ $A7AA)

word castle_adjacent(void) {
    local11 = 1;    // $A7AB
    do {    // $A7AC
        if ((!((move_cursor_dir(work_cell_x, work_cell_y, local11) != 8)))) return 1;    // $A7BB
        local11 = (local11 + 1);    // $A7C2
    } while (((unsigned)local11 <= (unsigned)6));    // $A7C6
    return 0;    // $A7CA
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank11.asm sub $A7CB
// $A7CB ai_move_and_attack
// (body @ $A7D0)

word ai_move_and_attack(word arg1) {
    if (!(arg1)) goto L_A817;    // $A7D1
    if ((arg1 == cur_roster_node)) goto L_A817;    // $A7D9
    if (above_avg_troops()) goto L_A7F9;    // $A7DF
    if (ally_adjacent()) goto L_A7F9;    // $A7E5
    if (find_best_adjacent(arg1, cur_roster_node, 0)) goto L_A7F7;    // $A7F1
L_A7F7:
    pick_fallback_target();    // $A7F4
    return 0;    // $A7F8
L_A7F9:
    if (!(!(ai_attack_scan(arg1)))) return 1;    // $A7FE
    if (ally_adjacent()) goto L_A817;    // $A806
    if (!(!(find_best_adjacent(arg1, cur_roster_node, 0)))) return 0;    // $A812
    if ((cell_terrain(work_cell_x, work_cell_y) == 8)) {    // $A825
    cur_cell_x = work_cell_x;    // $A82B
    cur_cell_y = work_cell_y;    // $A831
    } else {
    if (castle_adjacent()) goto L_A840;    // $A83A
    }
L_A840:
    pick_fallback_target();    // $A83D
    return 0;    // $A841
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank11.asm sub $A842
// $A842 target_weakest_castle
// (body @ $A847)

word target_weakest_castle(void) {
    if ((!((cell_terrain(work_cell_x, work_cell_y) != 8)))) return 0;    // $A855
    local11 = 0x7ED2;    // $A85D
    sort_target_cells(build_target_list(0), 0);    // $A865
    if ((*(word*)(local11) != 255)) {    // $A86F
    cur_cell_x = *(word*)(local11);    // $A874
    cur_cell_y = *(word*)((local11 + 2));    // $A87A
    return 1;    // $A87E
    }
L_A87F:
    return 0;    // $A880
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank11.asm sub $A881
// $A881 target_zone_enemy
// (body @ $A886)

word target_zone_enemy(word arg1) {
    sort_target_cells(build_target_list(arg1), ((arg1 == 3) ? 2 : arg1));    // $A898
    local11 = 255;    // $A89F
    phi_val_a8c8 = 0x7ED2;    // $A8A3
    while ((*(word*)(local7) != 255)) {    // $A8C8
        local8 = *(word*)(local7);    // $A8A8
        local9 = *(word*)((local7 + 2));    // $A8AC
        if (worth_attacking(enemy_unit_at(local8, local9), 80)) goto L_A8C4;    // $A8BA
        local11 = local8;    // $A8BE
        local10 = local9;    // $A8C0
        goto L_A8D2;    // $A8C1
L_A8C4:
        phi_val_a8c8 = (local7 + 4);    // $A8C7
        local7 = phi_val_a8c8;    // $A8C8
    }
L_A8D2:
    if ((local11 != 255)) {    // $A8D7
    if (find_approach_cell(local11, local10)) goto L_A8EB;    // $A8E0
    cur_cell_x = local11;    // $A8E4
    cur_cell_y = local10;    // $A8E8
L_A8EB:
    return 1;    // $A8EC
    }
L_A8ED:
    return 0;    // $A8EE
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank11.asm sub $A8EF
// $A8EF pick_ai_target
// (body @ $A8F4)

word pick_ai_target(void) {
    local8 = 0x7ED2;    // $A8F7
    local11 = find_side_free_officer(1);    // $A8FD
    if (!(find_side_free_officer(1))) goto L_A95D;    // $A8FE
    sort_target_cells(build_target_list(0), 0);    // $A908
    if (above_avg_troops()) {    // $A90F
    local10 = *(byte*)((local11 + 5));    // $A915
    phi_val_a922 = *(byte*)((local11 + 6));    // $A919
    } else {
    local10 = *(word*)(local8);    // $A91E
    phi_val_a922 = *(word*)((local8 + 2));    // $A921
    }
L_A922:
    local9 = phi_val_a922;    // $A922
    if ((local10 == 255)) goto L_A95D;    // $A928
    if (!(((unsigned)*(word*)((((local9 * 28) + (local10 << 1)) + 0x7D3C)) < (unsigned)0x7575))) goto L_A95D;    // $A93D
    if (!(cell_side_occupied(local10, local9, 2))) goto L_A954;    // $A947
    if (!(!(find_approach_cell(local10, local9)))) return find_approach_cell(local10, local9);    // $A950
    cur_cell_x = local10;    // $A955
    cur_cell_y = local9;    // $A959
    return local9;    // $A95C
L_A95D:
    if (!(above_avg_troops())) goto L_A972;    // $A960
    if (target_zone_enemy(1)) goto L_A971;    // $A968
    if (target_weakest_castle()) {    // $A96E
L_A971:
    return target_weakest_castle();    // $A971
L_A972:
    if (target_weakest_castle()) goto L_A980;    // $A975
    if (target_zone_enemy(2)) {    // $A97D
L_A980:
    return target_zone_enemy(2);    // $A980
    }
    }
L_A981:
    return pick_fallback_target();    // $A984
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank11.asm sub $A985
// $A985 ai_plan_charge
// (body @ $A98A)

word ai_plan_charge(void) {
    if (try_charge_castle()) goto L_A99C;    // $A98D
    if (try_capture_move()) goto L_A99C;    // $A993
    if (try_any_attack()) {    // $A999
L_A99C:
    return try_any_attack();    // $A99C
    }
L_A99D:
    return ai_ranged_or_replenish();    // $A9A0
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank11.asm sub $A9A1
// $A9A1 ai_plan_assault
// (body @ $A9A6)

word ai_plan_assault(void) {
    local11 = find_side_free_officer(1);    // $A9AB
    if (!(!(ai_move_and_attack(find_side_free_officer(1))))) return ai_move_and_attack(find_side_free_officer(1));    // $A9B1
    if (!(!(try_move_to_target()))) return try_move_to_target();    // $A9B8
    if (try_capture_move()) goto L_A9DC;    // $A9BF
    if ((local11 == cur_roster_node)) goto L_A9D0;    // $A9C7
    if (attack_adjacent_castle()) goto L_A9DC;    // $A9CD
L_A9D0:
    if (try_any_attack()) goto L_A9DC;    // $A9D3
    if (ai_advance_attack()) {    // $A9D9
L_A9DC:
    return ai_advance_attack();    // $A9DC
    }
L_A9DD:
    return ai_ranged_or_replenish();    // $A9E0
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank11.asm sub $A9E1
// $A9E1 ai_plan_hold
// (body @ $A9E6)

word ai_plan_hold(void) {
    if (on_target_cell()) goto L_A9F9;    // $A9E9
    if (try_any_attack()) goto L_A9F8;    // $A9EF
    if (ai_advance_attack()) {    // $A9F5
L_A9F8:
    return ai_advance_attack();    // $A9F8
    }
L_A9F9:
    if (!(is_last_officer())) goto L_AA24;    // $A9FC
    local11 = find_side_free_officer(0);    // $AA04
    if (!(find_side_free_officer(0))) goto L_AA24;    // $AA05
    if (!(!(ai_attack_scan(local11)))) return ai_attack_scan(local11);    // $AA0D
    cur_cell_x = *(byte*)((local11 + 5));    // $AA14
    cur_cell_y = *(byte*)((local11 + 6));    // $AA1A
    if (!(try_move_to_target())) goto L_AA45;    // $AA20
    return try_move_to_target();    // $AA23
L_AA24:
    if ((cell_terrain(work_cell_x, work_cell_y) != 8)) goto L_AA3B;    // $AA32
    if (!(above_avg_troops())) goto L_AA45;    // $AA38
L_AA3B:
    pick_ai_target();    // $AA3B
    if (!(!(try_move_to_target()))) return try_move_to_target();    // $AA41
    if (!(!(try_capture_move()))) return try_capture_move();    // $AA48
    return ai_ranged_or_replenish();    // $AA4F
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank11.asm sub $AA50
// $AA50 ai_plan_defend
// (body @ $AA55)

word ai_plan_defend(void) {
    if (on_target_cell()) goto L_AA62;    // $AA58
    if (!(!(try_any_attack()))) return try_any_attack();    // $AA5E
    local11 = find_side_free_officer(player_side);    // $AA69
    if (!((!(local11) || (cur_roster_node == local11)))) goto L_AA7D;    // $AA73
    if (!(try_charge_castle())) goto L_AA94;    // $AA79
    return try_charge_castle();    // $AA7C
L_AA7D:
    if (!(local11)) goto L_AA94;    // $AA7E
    cur_cell_x = *(byte*)((local11 + 5));    // $AA84
    cur_cell_y = *(byte*)((local11 + 6));    // $AA8A
    if (!(!(try_move_to_target()))) return try_move_to_target();    // $AA90
    phi_ret_aa9d = try_capture_move();    // $AA97
    if (phi_ret_aa9d) goto L_AA9D;    // $AA97
    phi_ret_aa9d = ai_ranged_or_replenish();    // $AA9A
L_AA9D:
    return phi_ret_aa9d;    // $AA9D
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank11.asm sub $AA9E
// $AA9E ai_plan_burn
// (body @ $AAA3)

word ai_plan_burn(void) {
    if (on_target_cell()) goto L_AAB8;    // $AAA6
    if (try_ai_action(2)) goto L_AAB7;    // $AAAE
    if (ai_advance_attack()) {    // $AAB4
L_AAB7:
    return ai_advance_attack();    // $AAB7
    }
L_AAB8:
    if ((ai_strategy == 6)) {    // $AABD
    if (!(is_last_officer())) goto L_AACC;    // $AAC3
    pick_fallback_target();    // $AAC6
    } else {
    build_enemy_cell_list((above_avg_troops() ? 1 : 0));    // $AAD8
    cur_cell_x = target_cells;    // $AADF
    cur_cell_y = saved_cell_y;    // $AAE5
    }
L_AAE8:
    if (try_move_to_target()) goto L_AAFA;    // $AAEB
    if (try_capture_move()) goto L_AAFA;    // $AAF1
    if (try_any_attack()) {    // $AAF7
L_AAFA:
    return try_any_attack();    // $AAFA
    }
L_AAFB:
    return ai_ranged_or_replenish();    // $AAFE
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank11.asm sub $AAFF
// $AAFF ai_plan_assassinate
// (body @ $AB04)

word ai_plan_assassinate(void) {
    if (on_target_cell()) goto L_AB11;    // $AB07
    if (!(!(try_any_attack()))) return try_any_attack();    // $AB0D
    call_in_bank(2, 244, 0xB52C, work_cell_x, work_cell_y, 0, 0);    // $AB22
    local11 = find_side_free_officer((player_side ^ 1));    // $AB30
    if (find_approach_cell(*(byte*)((local11 + 5)), *(byte*)((local11 + 6)))) goto L_AB4C;    // $AB3D
    cur_cell_x = *(byte*)((local11 + 5));    // $AB43
    cur_cell_y = *(byte*)((local11 + 6));    // $AB49
L_AB4C:
    if (try_move_to_target()) goto L_AB64;    // $AB4F
    if (try_capture_move()) goto L_AB64;    // $AB55
    if (ai_advance_attack()) goto L_AB64;    // $AB5B
    if (try_any_attack()) {    // $AB61
L_AB64:
    return try_any_attack();    // $AB64
    }
L_AB65:
    return ai_ranged_or_replenish();    // $AB68
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank11.asm sub $AB69
// $AB69 ai_plan_reinforce
// (body @ $AB6E)

word ai_plan_reinforce(void) {
    if (ai_reinforce()) goto L_AB80;    // $AB71
    if (try_charge_castle()) goto L_AB80;    // $AB77
    if (try_capture_move()) {    // $AB7D
L_AB80:
    return try_capture_move();    // $AB80
    }
L_AB81:
    return ai_ranged_or_replenish();    // $AB84
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank11.asm sub $AB85
// $AB85 ai_find_safe_cell
// (body @ $AB8A)

word ai_find_safe_cell(void) {
    if ((cell_terrain(work_cell_x, work_cell_y) != 8)) {    // $AB98
    sort_target_cells(build_target_list(0), 0);    // $ABA2
    phi_val_abdf = 0x7ED2;    // $ABA9
    while ((*(word*)(local9) != 255)) {    // $ABDF
        local11 = *(word*)(local9);    // $ABAE
        local10 = *(word*)((local9 + 2));    // $ABB2
        if (cell_side_occupied(local11, local10, 2)) goto L_ABDB;    // $ABBA
        if (((unsigned)sum_adjacent_enemies(local11, local10) < (unsigned)((unsigned)*(byte*)((cur_officer + 16)) >> 1))) {    // $ABCE
        cur_cell_x = local11;    // $ABD2
        cur_cell_y = local10;    // $ABD6
        return 1;    // $ABDA
        }
L_ABDB:
        phi_val_abdf = (local9 + 4);    // $ABDE
        local9 = phi_val_abdf;    // $ABDF
    }
    }
L_ABE9:
    return 0;    // $ABEA
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank11.asm sub $ABEB
// $ABEB ai_maybe_flee
// (body @ $ABF0)

word ai_maybe_flee(void) {
    if (!(!(try_capture_move()))) return 1;    // $ABF3
    if ((ai_strategy != 2)) goto L_AC0B;    // $ABFD
    pick_fallback_target();    // $AC00
    if (!(!(try_move_to_target()))) return 1;    // $AC06
    if ((collect_officers(player_side, 1) > 1)) {    // $AC1C
    if (((unsigned)(sum_officer_field(player_side, 1) - *(byte*)((cur_officer + 16))) > (unsigned)sum_officer_field((player_side ^ 1), 1))) {    // $AC4C
    if (((unsigned)battle_turn < (unsigned)((unsigned)get_char_stat((0x018C - cur_officer), 2) / (unsigned)15))) {    // $AC64
    if (!(!(try_any_attack()))) return 1;    // $AC6A
    if (((unsigned)battle_turn > (unsigned)7)) {    // $AC74
    if (!(ai_find_safe_cell())) goto L_AC83;    // $AC7A
    if (try_move_to_target()) goto L_AC8B;    // $AC80
L_AC83:
    if (try_ai_action(0)) {    // $AC88
L_AC8B:
    return 1;    // $AC8C
    }
    }
L_AC8D:
    ai_ranged_or_replenish();    // $AC8D
    return 1;    // $AC91
    }
    }
    }
L_AC92:
    return 0;    // $AC93
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank11.asm sub $AC94
// $AC94 is_deployed_or_stuck
// (body @ $AC99)

word is_deployed_or_stuck(word arg1) {
    return ((*(byte*)((find_roster_node(arg1) + 4)) & 240) || officer_can_advance(arg1));    // $ACBB
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank11.asm sub $ACBC
// $ACBC ai_dispatch_reinforcement
// (body @ $ACC1)

word ai_dispatch_reinforcement(void) {
    if ((!((!(player_side) || ((unsigned)battle_turn >= (unsigned)5))))) return 0;    // $ACCC
    local6 = muldiv(sum_officer_field(0, 1), 80, 100);    // $ACE7
    local5 = sum_officer_field(1, 1);    // $ACF5
    local9 = roster_leader(1);    // $ACFB
    local8 = collect_officers(1, 1);    // $AD09
    if (((unsigned)local8 >= (unsigned)10)) goto L_AD3E;    // $AD0D
    if (((unsigned)local5 > (unsigned)local6)) goto L_AD3E;    // $AD13
    if (((unsigned)*(word*)((side1_officer + 5)) < (unsigned)(troops_to_units(local5) * (31 - battle_turn)))) goto L_AD3E;    // $AD2E
    if (count_zone_cells(*(byte*)(side1_officer), 0)) goto L_AD40;    // $AD3B
L_AD3E:
    return 0;    // $AD3F
L_AD40:
    local7 = collect_officers(1, 0);    // $AD4D
    sort_ptrs_by_16(call_in_bank(2, 240, 0xAC4A, 1, 0));    // $AD56
    list_array_remove(local7, local9, 1);    // $AD64
    local6 = ((unsigned)local6 >> 1);    // $AD6C
    phi_val_adb4 = 0x7947;    // $AD70
    goto L_ADB4;    // $AD70
L_AD73:
    if (is_deployed_or_stuck(local10)) goto L_ADB2;    // $AD78
    if ((local10 != local9)) goto L_ADBD;    // $AD7E
    if (!((count_zone_cells(*(byte*)(side1_officer), 1) || !(((unsigned)local8 > (unsigned)1))))) goto L_ADB2;    // $AD91
    if (!((!(find_reinforcements(cur_roster_node)) || !(((unsigned)*(byte*)((local10 + 16)) < (unsigned)local6))))) goto L_ADB2;    // $ADA4
    if (!(((unsigned)local5 > (unsigned)(local8 * 20)))) goto L_ADCE;    // $ADAF
L_ADB2:
    phi_val_adb4 = (local11 + 2);    // $ADB3
L_ADB4:
    local11 = phi_val_adb4;    // $ADB4
    local10 = *(word*)(local11);    // $ADB7
    if (*(word*)(local11)) goto L_AD73;    // $ADB8
    return 0;    // $ADBC
L_ADBD:
    if (!(officer_stat_meets(local10, 30))) goto L_ADB2;    // $ADCB
L_ADCE:
    *(byte*)((find_roster_node(local10) + 2)) = (*(byte*)((find_roster_node(local10) + 2)) | 48);    // $ADE1
    local4 = find_roster_node(local10);    // $ADEE
    ai_deploy_and_announce(local4);    // $ADF0
    draw_battle_status();    // $ADF4
    return 1;    // $ADF8
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank11.asm sub $ADF9
// $ADF9 ai_try_ranged
// (body @ $ADFE)

word ai_try_ranged(void) {
    *(byte*)(fp - 1) = officer_stat(cur_officer, 1);    // $AE06
    if (cell_targeted(work_cell_x, work_cell_y)) {    // $AE15
    if (((unsigned)*(byte*)(fp - 1) >= (unsigned)40)) {    // $AE1E
    if (roll_percent(*(byte*)(fp - 1))) {    // $AE29
    resolve_ranged_attack(cur_roster_node);    // $AE36
    return 1;    // $AE3B
    }
    }
    }
L_AE3C:
    return 0;    // $AE3D
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank11.asm sub $AE3E
// $AE3E ai_should_hold
// (body @ $AE43)

word ai_should_hold(void) {
    if (!((roster_leader(player_side) == cur_officer))) goto L_AE77;    // $AE4E
    if (!(((unsigned)((unsigned)sum_adjacent_enemies(work_cell_x, work_cell_y) >> 1) > (unsigned)*(byte*)((cur_officer + 16))))) goto L_AE71;    // $AE68
    if (!(above_avg_troops())) goto L_AE75;    // $AE6E
L_AE71:
    phi_ret_ae76 = 0;    // $AE72
    goto L_AE76;    // $AE72
L_AE75:
    phi_ret_ae76 = 1;    // $AE75
L_AE76:
    return phi_ret_ae76;    // $AE76
L_AE77:
    if (!((!(officer_can_advance(cur_officer)) || (ai_strategy == 4)))) goto L_AE8D;    // $AE86
    phi_ret_ae8e = 0;    // $AE8A
    goto L_AE8E;    // $AE8A
L_AE8D:
    phi_ret_ae8e = 1;    // $AE8D
L_AE8E:
    return phi_ret_ae8e;    // $AE8E
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank11.asm sub $AE8F
// $AE8F ai_retreat_if_crowded
// (body @ $AE94)

word ai_retreat_if_crowded(void) {
    if (!((collect_officers(0, 1) < call_in_bank(2, 240, battle_ui_dispatch2, battle_prefecture)))) goto L_AEBD;    // $AEB2
    if (!(!(try_charge_castle()))) return 1;    // $AEB8
    return 0;    // $AEBE
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank11.asm sub $AEBF
// $AEBF ai_leader_action
// (body @ $AEC4)

word ai_leader_action(void) {
    if (player_side) goto L_AEF6;    // $AEC7
    if (!((roster_leader(0) == cur_officer))) goto L_AEDE;    // $AED3
    if (!(try_charge_castle())) goto L_AEF1;    // $AED9
    return 1;    // $AEDD
L_AEDE:
    if ((!((cell_terrain(work_cell_x, work_cell_y) != 8)))) return 0;    // $AEEC
    ai_reinforce();    // $AEF1
    return 1;    // $AEF5
L_AEF6:
    if ((roster_leader(1) == cur_officer)) {    // $AEFF
    if ((collect_officers(1, 1) > 1)) {    // $AF11
    unit_enter_prefecture(cur_roster_node, *(byte*)(side1_officer));    // $AF23
    return 1;    // $AF28
    }
L_AF29:
    return ai_retreat_if_crowded();    // $AF2C
    }
L_AF2D:
    if ((collect_officers(1, 1) > 1)) {    // $AF3C
    if (ai_reinforce()) goto L_AF58;    // $AF42
L_AF58:
    unit_enter_prefecture(cur_roster_node, *(byte*)(side1_officer));    // $AF54
    return 1;    // $AF59
    }
L_AF5A:
    return ai_retreat_if_crowded();    // $AF5D
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank11.asm sub $AF5E
// $AF5E ai_decide_action
// (body @ $AF63)

word ai_decide_action(void) {
    if (!(ai_strategy)) return 0;    // $AF66
    if (!(ai_should_hold())) goto L_AF79;    // $AF6E
    if (!(!(ai_leader_action()))) return 1;    // $AF74
    if (ai_try_ranged()) goto L_AF99;    // $AF7C
    if (ai_dispatch_reinforcement()) goto L_AF99;    // $AF82
    if ((roster_leader(player_side) == cur_officer)) {    // $AF90
    if (ai_maybe_flee()) {    // $AF96
L_AF99:
    return 1;    // $AF9A
    }
    }
L_AF9B:
    return 0;    // $AF9C
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank11.asm sub $AF9D
// $AF9D ai_officer_turn
// (body @ $AFA2)

word ai_officer_turn(void) {
    draw_action_prompt();    // $AFA2
    set_unit_screen_pos(*(byte*)((cur_roster_node + 5)), *(byte*)((cur_roster_node + 6)));    // $AFB1
    toggle_cursor_sprite(1);    // $AFB6
    draw_action_prompt();    // $AFBA
    toggle_cursor_sprite(0);    // $AFBE
    draw_char_tiles((msg_win_x + 1), (msg_win_y + 1), 0, cur_officer);    // $AFD0
    render_text(msg_tactics);    // $AFD7
    phi_ret_afeb = ai_decide_action();    // $AFDE
    if (phi_ret_afeb) goto L_AFEB;    // $AFDE
    phi_ret_afeb = (*(*(word*)(((ai_strategy << 1) + dispatch_ai_planner))))();    // $AFEA
L_AFEB:
    return phi_ret_afeb;    // $AFEB
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank11.asm sub $AFEC
// $AFEC above_avg_troops
// (body @ $AFF1)

word above_avg_troops(void) {
    return ((unsigned)*(byte*)((cur_officer + 16)) >= (unsigned)((unsigned)sum_officer_field(player_side, 1) / (unsigned)(collect_officers(player_side, 1) << 1)));    // $B01C
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank11.asm sub $B01D
// $B01D worth_attacking
// (body @ $B022)

word worth_attacking(word arg1, word arg2) {
    local11 = player_side;    // $B025
    player_side = (player_side ^ 1);    // $B02C
    local10 = ((unsigned)threat_at(arg1, arg2) >> 1);    // $B037
    player_side = local11;    // $B039
    if (cell_reachable(work_cell_x, work_cell_y)) {    // $B048
    local10 = (local10 - (officer_rating(cur_officer) >> 1));    // $B05E
    }
L_B05F:
    return ((unsigned)local10 > (unsigned)officer_rating(*(word*)(arg1)));    // $B071
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank11.asm sub $B072
// $B072 ai_advance_attack
// (body @ $B077)

word ai_advance_attack(void) {
    return (((find_side_free_officer(player_side) != cur_roster_node) && (try_ai_action(3) || try_ai_action(0))) || (!((find_side_free_officer(player_side) != cur_roster_node)) && try_ai_action(0)));    // $B09A
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank11.asm sub $B09B
// $B09B ai_melee
// (body @ $B0A0)

word ai_melee(word arg1) {
    if (action_precondition(2)) {    // $B0A5
    phi_b0cc_0 = 2;    // $B0AA
    phi_b0cc_1 = arg1;    // $B0AA
    } else {
    if (!(action_precondition(4))) goto L_B0CA;    // $B0B2
    if (!(roll_percent(officer_stat(cur_officer, 2)))) goto L_B0CA;    // $B0C2
    phi_b0cc_0 = 4;    // $B0C7
    phi_b0cc_1 = arg1;    // $B0C7
    goto L_B0CC;    // $B0C7
L_B0CA:
    phi_b0cc_0 = 0;    // $B0CB
    phi_b0cc_1 = arg1;    // $B0CB
    }
L_B0CC:
    return execute_attack(phi_b0cc_0, phi_b0cc_1);    // $B0D0
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank11.asm sub $B0D1
// $B0D1 officer_can_advance
// (body @ $B0D6)

word officer_can_advance(word arg1) {
    return (!(*(byte*)((arg1 + 16))) && ((unsigned)*(byte*)((arg1 + 5)) < (unsigned)(110 - officer_stat(arg1, 0))));    // $B0F6
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank11.asm sub $B0F7
// $B0F7 ally_adjacent
// (body @ $B0FC)

word ally_adjacent(void) {
    local11 = find_side_free_officer(player_side);    // $B103
    if (!(find_side_free_officer(player_side))) return 0;    // $B104
    local10 = 1;    // $B10A
    do {    // $B10B
        move_cursor_dir(*(byte*)((local11 + 5)), *(byte*)((local11 + 6)), local10);    // $B114
        if ((!((unit_at_cell(cur_cell_x, cur_cell_y) != cur_roster_node)))) return 1;    // $B126
        local10 = (local10 + 1);    // $B12D
    } while (((unsigned)local10 <= (unsigned)6));    // $B131
    return 0;    // $B135
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank11.asm sub $B136
// $B136 is_last_officer
// (body @ $B13B)

word is_last_officer(void) {
    collect_officers(player_side, 1);    // $B146
    phi_val_b152 = 0x7947;    // $B14D
    while (*(word*)(local11)) {    // $B152
        phi_val_b152 = (local11 + 2);    // $B151
        local11 = phi_val_b152;    // $B152
    }
    return (*(word*)((local11 + -2)) == cur_officer);    // $B160
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank11.asm sub $B161
// $B161 threat_at
// (body @ $B166)

word threat_at(word arg1, word arg2) {
    mark_reachable(arg1, arg2);    // $B16F
    return sum_battle_power();    // $B17E
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank11.asm sub $B17F
// $B17F enemy_adjacent_untargeted
// (body @ $B184)

word enemy_adjacent_untargeted(void) {
    local11 = 1;    // $B185
    do {    // $B186
        if (!((move_cursor_dir(work_cell_x, work_cell_y, local11) != 255))) goto L_B1B9;    // $B197
        if (!(cell_side_occupied(cur_cell_x, cur_cell_y, player_side))) goto L_B1B9;    // $B1A7
        if (!(!(cell_targeted(cur_cell_x, cur_cell_y)))) return 1;    // $B1B4
        local11 = (local11 + 1);    // $B1BB
    } while (((unsigned)local11 <= (unsigned)6));    // $B1BF
    return 0;    // $B1C3
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank11.asm sub $B1C4
// $B1C4 ai_ranged_or_replenish
// (body @ $B1C9)

word ai_ranged_or_replenish(void) {
    if (!(enemy_adjacent_untargeted())) goto L_B1EC;    // $B1CC
    if ((!(((unsigned)officer_stat(cur_officer, 1) <= (unsigned)39)))) return resolve_ranged_attack(cur_roster_node);    // $B1DA
    return replenish_troops(cur_roster_node);    // $B1FA
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank11.asm sub $B1FB
// $B1FB execute_attack
// (body @ $B200)

word execute_attack(word arg1, word arg2) {
    switch (arg1) {    // $B201
    case 0:
        phi_b236_0 = 0xBB31;    // $B233
        phi_b236_1 = cur_roster_node;    // $B233
        phi_b236_2 = arg2;    // $B233
L_B236:
        animate_clash(work_cell_x, work_cell_y, *(byte*)((arg2 + 5)), *(byte*)((arg2 + 6)), stat_tier(cur_roster_node, 0));    // $B22B
    default:
L_B23E:
        return call_in_bank(2, 226, phi_b236_0, phi_b236_1, phi_b236_2);    // $B23E
    case 1:
        phi_b245_0 = 0xB9A0;    // $B242
        phi_b245_1 = cur_roster_node;    // $B242
L_B245:
        call_in_bank(2, 226, phi_b245_0, phi_b245_1);    // $B249
        goto L_B23E;    // $B24D
    case 2:
        phi_b245_0 = 0xB7C4;    // $B256
        phi_b245_1 = cur_roster_node;    // $B256
        goto L_B245;    // $B256
    case 3:
        phi_b236_0 = 0xB5B1;    // $B263
        phi_b236_1 = cur_roster_node;    // $B263
        phi_b236_2 = arg2;    // $B263
        draw_action_prompt();    // $B259
        goto L_B236;    // $B263
    case 4:
        spend_stamina(cur_officer);    // $B270
        try_move_to_cell(officer_stat(cur_officer, 2), cur_cell_x, cur_cell_y);    // $B28A
        draw_unit(cur_roster_node, 0);    // $B292
        goto L_B23E;    // $B296
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank11.asm sub $B299
// $B299 action_precondition
// (body @ $B29E)

word action_precondition(word arg1) {
    *(byte*)(fp - 1) = officer_stat(cur_officer, 2);    // $B2A6
    switch (arg1) {    // $B2AA
    case 0:
    case 3:
        if (has_enemy_adjacent(work_cell_x, work_cell_y)) goto L_B36B;    // $B2C7
        return 0;    // $B2CB
    case 1:
        if (!((!(*(byte*)((cur_roster_node + 3))) || (((unsigned)battle_turn > (unsigned)18) || ((ai_strategy == 5) || (ai_strategy == 6)))))) goto L_B36B;    // $B2EA
        return 0;    // $B2EE
    case 2:
        if ((!(((fire_mode != 1) || (((unsigned)*(byte*)(fp - 1) >= (unsigned)80) || ((unsigned)*(byte*)((cur_officer + 5)) < (unsigned)50)))))) return 0;    // $B308
        if (!(((unsigned)threat_at(cur_roster_node, *(byte*)(fp - 1)) < (unsigned)muldiv(sum_officer_field((player_side ^ 1), 3), (*(byte*)(fp - 1) + -60), 100)))) goto L_B36B;    // $B33A
        return 0;    // $B33E
    case 4:
        if ((!((((unsigned)*(byte*)(fp - 1) >= (unsigned)60) || (((unsigned)fire_mode > (unsigned)1) || (((unsigned)battle_turn > (unsigned)20) || ((ai_strategy == 5) || (ai_strategy == 6)))))))) return 0;    // $B366
        return 1;    // $B36C
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank11.asm sub $B36D
// $B36D should_engage_target
// (body @ $B372)

word should_engage_target(word arg1) {
    *(byte*)(fp - 5) = *(byte*)((cur_officer + 16));    // $B378
    local7 = (roster_leader(player_side) == cur_officer);    // $B386
    if ((roster_leader(player_side) == cur_officer)) {    // $B387
    *(byte*)(fp - 5) = ((unsigned)*(byte*)(fp - 5) >> 1);    // $B390
    }
L_B393:
    local11 = *(word*)(arg1);    // $B395
    *(byte*)&local9 = *(byte*)((*(word*)(arg1) + 16));    // $B399
    local10 = roster_leader((player_side ^ 1));    // $B3A6
    local8 = cell_terrain(*(byte*)((arg1 + 5)), *(byte*)((arg1 + 6)));    // $B3B3
    switch (ai_strategy) {    // $B3B7
    case 2:
    case 4:
        if (!(((local11 == local10) || (((unsigned)*(byte*)&local9 < (unsigned)*(byte*)(fp - 5)) || (local8 == 8))))) goto L_B42C;    // $B3DF
        return 1;    // $B3E3
    case 3:
        if ((local8 == 8)) goto L_B404;    // $B3E7
        if ((local11 == local10)) goto L_B404;    // $B3ED
        if (!(((unsigned)((unsigned)*(byte*)&local9 >> 1) > (unsigned)*(byte*)(fp - 5)))) goto L_B404;    // $B3FB
        if (!(ally_adjacent())) goto L_B42C;    // $B401
    case 1:
    case 5:
    case 6:
L_B404:
        if (!(local7)) goto L_B42A;    // $B405
        if (!(((unsigned)*(byte*)(fp - 5) < (unsigned)((unsigned)*(byte*)&local9 >> 2)))) goto L_B42A;    // $B413
        if ((collect_officers(player_side, 1) > 1)) goto L_B42C;    // $B427
L_B42A:
        return 1;    // $B42B
    default:
L_B42C:
        return 0;    // $B42D
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank11.asm sub $B42E
// $B42E try_ai_action
// (body @ $B433)

word try_ai_action(word arg1) {
    if (!(action_precondition(arg1))) return 0;    // $B438
    *(word*)(fp - 11) = 0;    // $B43E
    if ((arg1 == 2)) {    // $B443
    execute_attack(2, *(word*)(fp - 11));    // $B449
    return 1;    // $B44E
    }
L_B44F:
    *(word*)(fp - 13) = find_side_free_officer((player_side ^ 1));    // $B459
    local11 = 0;    // $B45C
L_B45D:
    shuffle_dirs();    // $B45D
    local10 = 0;    // $B461
L_B462:
    local8 = *(word*)(((local10 << 1) + 0x7EFE));    // $B469
    local9 = move_cursor_dir(work_cell_x, work_cell_y, local8);    // $B477
    if ((move_cursor_dir(work_cell_x, work_cell_y, local8) == 255)) goto L_B543;    // $B47C
    switch (arg1) {    // $B480
        case 0: goto L_B491;    // $B480
        case 1: goto L_B4AC;    // $B480
        case 2: goto L_B593;    // $B480
        case 3: goto L_B4ED;    // $B480
        case 4: goto L_B557;    // $B480
        default: goto L_B593;    // $B480
    }    // $B480
L_B491:
    *(word*)(fp - 11) = enemy_in_dir(work_cell_x, work_cell_y, local8);    // $B49E
    if (!(enemy_in_dir(work_cell_x, work_cell_y, local8))) goto L_B543;    // $B4A0
    phi_val_b590 = should_engage_target(*(word*)(fp - 11));    // $B4A9
    goto L_B590;    // $B4A9
L_B4AC:
    if (((unsigned)local9 >= (unsigned)17)) goto L_B543;    // $B4B0
    if ((move_cursor_dir(cur_cell_x, cur_cell_y, local8) == 255)) goto L_B543;    // $B4C2
    *(word*)(fp - 11) = enemy_unit_at(cur_cell_x, cur_cell_y);    // $B4CF
    if (!(enemy_unit_at(cur_cell_x, cur_cell_y))) goto L_B543;    // $B4D1
    if (!(((ai_strategy != 1) || !((*(word*)(fp - 11) != *(word*)(fp - 13)))))) goto L_B543;    // $B4E1
    phi_val_b590 = *(byte*)((*(word*)(*(word*)(fp - 11)) + 16));    // $B4EA
    goto L_B590;    // $B4EA
L_B4ED:
    *(word*)(fp - 11) = enemy_in_dir(work_cell_x, work_cell_y, local8);    // $B4FA
    if (!(enemy_in_dir(work_cell_x, work_cell_y, local8))) goto L_B543;    // $B4FC
    *(word*)(fp - 15) = *(word*)(*(word*)(fp - 11));    // $B502
    *(byte*)(fp - 9) = ((unsigned)*(byte*)((*(word*)(*(word*)(fp - 11)) + 16)) >> 1);    // $B509
    if ((cell_terrain(*(byte*)((*(word*)(fp - 11) + 5)), *(byte*)((*(word*)(fp - 11) + 6))) == 8)) goto L_B543;    // $B51C
    if (((unsigned)*(byte*)((cur_officer + 16)) > (unsigned)*(byte*)(fp - 9))) goto L_B543;    // $B52B
    if (!(((unsigned)*(byte*)((cur_officer + 5)) < (unsigned)(*(byte*)((*(word*)(fp - 15) + 5)) + *(byte*)(fp - 9))))) goto L_B593;    // $B540
L_B543:
    local10 = (local10 + 1);    // $B545
    if (((unsigned)local10 < (unsigned)6)) goto L_B462;    // $B549
    local11 = (local11 + 1);    // $B54E
    if (((unsigned)local11 < (unsigned)2)) goto L_B45D;    // $B552
    return 0;    // $B556
L_B557:
    *(word*)(fp - 11) = enemy_unit_at(cur_cell_x, cur_cell_y);    // $B561
    if (!(enemy_unit_at(cur_cell_x, cur_cell_y))) goto L_B543;    // $B563
    if (((unsigned)*(byte*)((*(word*)(*(word*)(fp - 11)) + 16)) < (unsigned)((unsigned)*(byte*)((cur_officer + 16)) >> 1))) goto L_B543;    // $B577
    if (officer_health(*(word*)(fp - 11))) goto L_B593;    // $B580
    phi_val_b590 = roll_percent(officer_stat(cur_officer, 1));    // $B58C
L_B590:
    if (!(phi_val_b590)) goto L_B543;    // $B590
L_B593:
    if ((local11 == 1)) goto L_B5A1;    // $B596
    if (!((*(word*)(fp - 11) == *(word*)(fp - 13)))) goto L_B543;    // $B59E
L_B5A1:
    execute_attack(arg1, *(word*)(fp - 11));    // $B5A4
    return 1;    // $B5A9
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank11.asm sub $B5AA
// $B5AA on_target_cell
// (body @ $B5AF)

word on_target_cell(void) {
    return cell_targeted(work_cell_x, work_cell_y);    // $B5BB
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank11.asm sub $B5BC
// $B5BC try_capture_move
// (body @ $B5C1)

word try_capture_move(void) {
    if (!(on_target_cell())) goto L_B62C;    // $B5C4
    if (!(find_best_adjacent(cur_roster_node, cur_roster_node, 1))) goto L_B5FD;    // $B5D2
    move_unit_cursor(cur_roster_node);    // $B5D8
    local11 = cell_terrain(work_cell_x, work_cell_y);    // $B5E8
    if ((local11 == 16)) goto L_B5FB;    // $B5ED
    if ((local11 == 9)) goto L_B5FB;    // $B5F3
L_B5FB:
    try_ai_action(0);    // $B5F7
    return 1;    // $B5FC
L_B5FD:
    if ((player_side != 1)) goto L_B62C;    // $B602
    if (!((collect_officers(1, 1) > 1))) goto L_B62C;    // $B614
    unit_enter_prefecture(cur_roster_node, *(byte*)(side1_officer));    // $B626
    return 1;    // $B62B
L_B62C:
    return 0;    // $B62D
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank11.asm sub $B62E
// $B62E try_move_to_target
// (body @ $B633)

word try_move_to_target(void) {
    if ((work_cell_x != cur_cell_x)) goto L_B649;    // $B63A
    if (((work_cell_y == cur_cell_y))) return 0;    // $B644
    if (call_in_bank(2, 244, 0xB0ED)) {    // $B654
    if (battle_multi_flag) {    // $B65A
    }
L_B662:
    try_ai_action(0);    // $B65E
    return 1;    // $B663
    }
L_B664:
    return 0;    // $B665
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank11.asm sub $B666
// $B666 try_charge_castle
// (body @ $B66B)

word try_charge_castle(void) {
    if (threat_at(cur_roster_node, 90)) goto L_B689;    // $B674
    if ((cell_terrain(work_cell_x, work_cell_y) == 16)) {    // $B686
L_B689:
    return call_in_bank(2, 244, 0xB0C2);    // $B694
    }
L_B695:
    return 0;    // $B696
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank11.asm sub $B697
// $B697 sort_target_cells
// (body @ $B69C)

word sort_target_cells(word arg1, word arg2) {
    call_in_bank(2, 244, 0xB52C, work_cell_x, work_cell_y, 0, 0);    // $B6AD
    if ((!(((unsigned)arg1 >= (unsigned)2)))) return ((unsigned)arg1 < (unsigned)2);    // $B6B4
    local9 = 0x7ED2;    // $B6BB
    local11 = 0;    // $B6BD
    goto L_B774;    // $B6BE
L_B6C1:
    local7 = *(word*)(local9);    // $B6C3
    local6 = *(word*)((local9 + 2));    // $B6C7
    local1 = *(word*)((((local6 * 28) + (local7 << 1)) + 0x7D3C));    // $B6D6
    local8 = (local9 + 4);    // $B6D9
    local10 = (local11 + 1);    // $B6DC
    goto L_B765;    // $B6DD
L_B6E0:
    local5 = *(word*)(local8);    // $B6E2
    local4 = *(word*)((local8 + 2));    // $B6E6
    local0 = *(word*)((((local4 * 28) + (local5 << 1)) + 0x7D3C));    // $B6F5
    if (arg2) goto L_B703;    // $B6F7
    if (!(((unsigned)local0 >= (unsigned)local1))) goto L_B74C;    // $B6FD
    goto L_B75C;    // $B700
L_B703:
    local3 = officer_rating(*(word*)(unit_at_cell(local7, local6)));    // $B716
    local2 = officer_rating(*(word*)(unit_at_cell(local5, local4)));    // $B72A
    if ((arg2 != 1)) goto L_B73A;    // $B72E
    if (!(((unsigned)local2 < (unsigned)local3))) goto L_B740;    // $B734
    goto L_B75C;    // $B737
L_B73A:
    if (((unsigned)local2 > (unsigned)local3)) goto L_B75C;    // $B73D
L_B740:
    if ((local3 != local2)) goto L_B74C;    // $B743
    if (((unsigned)local0 >= (unsigned)local1)) goto L_B75C;    // $B749
L_B74C:
    swap_bytes(local9, local8);    // $B74E
L_B75C:
    swap_bytes((local9 + 2), (local8 + 2));    // $B758
    local10 = (local10 + 1);    // $B75E
    local8 = (local8 + 4);    // $B764
L_B765:
    if (((unsigned)local10 < (unsigned)arg1)) goto L_B6E0;    // $B768
    local11 = (local11 + 1);    // $B76D
    local9 = (local9 + 4);    // $B773
L_B774:
    if (((unsigned)local11 < (unsigned)(arg1 - 1))) goto L_B6C1;    // $B77A
    return ((unsigned)local11 < (unsigned)(arg1 - 1));    // $B77D
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank11.asm sub $B77E
// $B77E build_enemy_cell_list
// (body @ $B783)

word build_enemy_cell_list(word arg1) {
    local10 = 0x7ED2;    // $B786
    local11 = 0;    // $B788
    phi_val_b7bc = 0;    // $B78A
    goto L_B7BC;    // $B78A
L_B78D:
    local9 = 0;    // $B78E
L_B78F:
    if (cell_side_occupied(local9, local8, (player_side ^ 1))) {    // $B79B
    local10 = (local10 + 2);    // $B7A0
    *(word*)((local10 + -2)) = local9;    // $B7A5
    local10 = (local10 + 2);    // $B7A8
    *(word*)((local10 + -2)) = local8;    // $B7AD
    local11 = (local11 + 1);    // $B7B0
    }
L_B7B1:
    local9 = (local9 + 1);    // $B7B3
    if (((unsigned)local9 < (unsigned)14)) goto L_B78F;    // $B7B7
    phi_val_b7bc = (local8 + 1);    // $B7BB
L_B7BC:
    local8 = phi_val_b7bc;    // $B7BC
    if (((unsigned)local8 < (unsigned)12)) goto L_B78D;    // $B7C0
    *(word*)(local10) = 255;    // $B7C7
    return sort_target_cells(local11, arg1);    // $B7CE
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank11.asm sub $B7CF
// $B7CF try_any_attack
// (body @ $B7D4)

word try_any_attack(void) {
    return (try_ai_action(2) || (try_ai_action(4) || try_ai_action(1)));    // $B7F1
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank11.asm sub $B7F2
// $B7F2 pick_fallback_target
// (body @ $B7F7)

word pick_fallback_target(void) {
    local11 = 0x7ED2;    // $B7FA
    if ((cell_terrain(work_cell_x, work_cell_y) != 8)) {    // $B809
    local10 = 0;    // $B80D
    do {    // $B80E
        dsel_b825 = (*(word*)(((local10 << 1) + 0xBAD2)) == 3);    // $B825
        sort_target_cells(build_target_list(*(word*)(((local10 << 1) + 0xBAD2))), (dsel_b825 ? 2 : *(word*)(((local10 << 1) + 0xBAD2))));    // $B833
        if ((*(word*)(local11) != 255)) {    // $B83D
        cur_cell_x = *(word*)(local11);    // $B842
        cur_cell_y = *(word*)((local11 + 2));    // $B848
        return *(word*)((local11 + 2));    // $B84B
        }
L_B84C:
        local10 = (local10 + 1);    // $B84E
    } while (((unsigned)local10 < (unsigned)3));    // $B852
    }
L_B855:
    cur_cell_x = work_cell_x;    // $B858
    cur_cell_y = work_cell_y;    // $B85E
    return work_cell_y;    // $B861
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank11.asm sub $B862
// $B862 find_approach_cell
// (body @ $B867)

word find_approach_cell(word arg1, word arg2) {
    *(word*)(fp - 15) = unit_at_cell(arg1, arg2);    // $B86D
    local10 = *(word*)(unit_at_cell(arg1, arg2));    // $B870
    *(byte*)(fp - 11) = ((unsigned)*(byte*)((local10 + 16)) >> 1);    // $B877
    if (!(*(byte*)((cur_roster_node + 3)))) goto L_B8AC;    // $B87F
    if (!(*(byte*)(fp - 11))) goto L_B8AC;    // $B885
    if (((unsigned)battle_turn > (unsigned)18)) goto L_B8AC;    // $B88E
    if (((unsigned)officer_stat(local10, 1) >= (unsigned)60)) {    // $B89A
    if (((unsigned)*(byte*)(fp - 11) > (unsigned)*(byte*)((cur_officer + 16)))) {    // $B8A9
L_B8AC:
    return 0;    // $B8AD
    }
    }
L_B8AE:
    *(word*)(fp - 13) = 0x7575;    // $B8B1
    local11 = 1;    // $B8B4
    do {    // $B8B5
        if (((unsigned)move_cursor_dir(*(byte*)((*(word*)(fp - 15) + 5)), *(byte*)((*(word*)(fp - 15) + 6)), local11) >= (unsigned)17)) goto L_B93E;    // $B8C7
        local9 = move_cursor_dir(cur_cell_x, cur_cell_y, local11);    // $B8D5
        if ((move_cursor_dir(cur_cell_x, cur_cell_y, local11) == 255)) goto L_B93E;    // $B8DA
        if (cell_free(cur_cell_x, cur_cell_y)) {    // $B8E7
        switch (local9) {    // $B8EB
            case 9: goto L_B900;    // $B8EB
            case 16: goto L_B93E;    // $B8EB
            case 17: goto L_B93E;    // $B8EB
            case 18: goto L_B93E;    // $B8EB
            default: goto L_B90A;    // $B8EB
        }    // $B8EB
L_B900:
        if (officer_captured(cur_roster_node)) {    // $B907
L_B90A:
        if (((unsigned)*(word*)((((cur_cell_y * 28) + (cur_cell_x << 1)) + 0x7D3C)) < (unsigned)*(word*)(fp - 13))) {    // $B91F
        *(word*)(fp - 13) = *(word*)((((cur_cell_y * 28) + (cur_cell_x << 1)) + 0x7D3C));    // $B934
        local8 = cur_cell_x;    // $B939
        local7 = cur_cell_y;    // $B93D
        }
        }
        }
L_B93E:
        local11 = (local11 + 1);    // $B940
    } while (((unsigned)local11 <= (unsigned)6));    // $B944
    if (((unsigned)*(word*)(fp - 13) < (unsigned)0x7575)) {    // $B94D
    cur_cell_x = local8;    // $B951
    cur_cell_y = local7;    // $B955
    return 1;    // $B959
    }
L_B95A:
    return 0;    // $B95B
}
