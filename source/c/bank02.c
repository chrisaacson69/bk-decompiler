// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank02.asm sub $A003
// $A003 calc_action_effect
// (body @ $A008)

word calc_action_effect(word arg1, word arg2, word arg3) {
    if (*(byte*)&arg3) goto L_A014;    // $A00B
    local9 = 7;    // $A00F
    phi_val_a018 = 10;    // $A011
    goto L_A018;    // $A011
L_A014:
    local9 = 4;    // $A015
    phi_val_a018 = 20;    // $A016
L_A018:
    local8 = phi_val_a018;    // $A018
    local11 = *(word*)(((*(byte*)((arg1 + 4)) * 24) + 0x7350));    // $A024
    local10 = (rand_mod(3) + local9);    // $A02C
    add_byte_clamped((*(byte*)&arg3 + arg2), muldiv(local10, (*(byte*)((arg1 + 7)) + local8), 100), 100);    // $A043
    return add_byte_clamped((arg2 + 3), muldiv((rand_mod(3) + 2), ((get_char_stat(local11, 1) << 1) << 1), 150), 100);    // $A068
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank02.asm sub $A069
// $A069 apply_recruit_gain
// (body @ $A06E)

word apply_recruit_gain(word arg1, word arg2) {
    local3 = best_stat_index(arg1);    // $A073
    if (sub_matches_player(((*(byte*)((arg1 + 4)) * 24) + 0x733A))) {    // $A083
    phi_val_a08f = (difficulty * 3);    // $A08B
    } else {
    phi_val_a08f = 0;    // $A08E
    }
L_A08F:
    local11 = phi_val_a08f;    // $A08F
    local10 = (max_char_stat3(arg1) + local11);    // $A097
    local9 = get_char_stat(((*(byte*)((arg1 + 3)) * 18) + 0x6005), local3);    // $A0A8
    local7 = sub_E3BF(arg2);    // $A0AE
    local6 = ((rand_mod(4) + 7) * local9);    // $A0B7
    local5 = (local10 + local9);    // $A0BB
    local8 = muldiv(local7, local6, local5);    // $A0C3
    return add_byte_clamped((arg1 + 13), local8, 100);    // $A0CF
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank02.asm sub $A0D0
// $A0D0 apply_incite_effect
// (body @ $A0D5)

word apply_incite_effect(word arg1, word arg2) {
    if (sub_matches_player(arg1)) {    // $A0DA
    phi_val_a0e6 = (difficulty * 5);    // $A0E2
    } else {
    phi_val_a0e6 = 0;    // $A0E5
    }
L_A0E6:
    local8 = phi_val_a0e6;    // $A0E6
    local7 = sub_E3BF(arg2);    // $A0EC
    local6 = ((*(byte*)((arg1 + 14)) + 50) * 5);    // $A0F4
    local5 = ((rand_mod(21) + local8) + 225);    // $A100
    local10 = muldiv(local7, local6, local5);    // $A108
    local6 = (get_char_stat(arg1->subordinate, 1) + 100);    // $A115
    local9 = muldiv(local10, local6, 200);    // $A11F
    if (local9) goto L_A126;    // $A121
    local9 = 1;    // $A125
L_A126:
    local11 = (arg1 + 15);    // $A128
    add_byte_clamped((local11 + 3), local9, 100);    // $A130
    sub_word_saturating((arg1 + 8), arg2);    // $A138
    return local9;    // $A13D
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank02.asm sub $A13E
// $A13E calc_persuade_power
// (body @ $A143)

word calc_persuade_power(word arg1, word arg2, word arg3) {
    local11 = muldiv(arg3, *(byte*)((arg1 + 8)), 100);    // $A14E
    return muldiv(local11, (get_char_stat(arg2->subordinate, 2) + 100), 200);    // $A164
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank02.asm sub $A165
// $A165 calc_action_str
// (body @ $A16A)

word calc_action_str(word arg1, word arg2) {
    local11 = (arg1 + 7);    // $A16C
    local10 = (muldiv(*(byte*)((local11 + 1)), 80, 100) + *(byte*)((local11 + 2)));    // $A17F
    local8 = (200 - get_char_stat(*(word*)(((*(byte*)((arg1 + 4)) * 24) + 0x7350)), 1));    // $A197
    local9 = muldiv(arg2, local10, 180);    // $A1A1
    return muldiv(local9, local8, 200);    // $A1AB
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank02.asm sub $A1AC
// $A1AC calc_defense_factor
// (body @ $A1B1)

word calc_defense_factor(word arg1, word arg2) {
    local11 = (arg2 + 7);    // $A1B3
    local10 = (((*(byte*)(local11) + *(byte*)((local11 + 1))) + 100) * 3);    // $A1C0
    return ((unsigned)muldiv(local10, (get_char_stat(arg1->subordinate, 0) + 100), 0x0190) / (unsigned)sub_E3BF(list_sum_field16(arg1)));    // $A1E3
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank02.asm sub $A1E4
// $A1E4 calc_random_dmg
// (body @ $A1E9)

word calc_random_dmg(word arg1) {
    return muldiv((rand_mod(3) + 1), (0x01F4 - ((get_char_stat(arg1->subordinate, 0) << 1) << 1)), 50);    // $A209
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank02.asm sub $A20A
// $A20A scale_by_charisma
// (body @ $A20F)

word scale_by_charisma(word arg1, word arg2) {
    return muldiv((*(byte*)((arg1 + 14)) + 50), arg2, 100);    // $A21C
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank02.asm sub $A21D
// $A21D sum_troops_round30
// (body @ $A222)

word sum_troops_round30(word arg1, word arg2) {
    local10 = 0;    // $A223
    phi_val_a236 = arg2;    // $A225
    while (local11) {    // $A236
        local10 = (local10 + *(byte*)((*(word*)(arg1) + 16)));    // $A230
        arg1 = (arg1 + 2);    // $A233
        phi_val_a236 = (local11 - 1);    // $A235
        local11 = phi_val_a236;    // $A236
    }
    return ((((unsigned)local10 / (unsigned)30) * 30) + 30);    // $A244
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank02.asm sub $A245
// $A245 show_msg_a7de
// (body @ $A24A)

word show_msg_a7de(word arg1) {
    msgbox_de54();    // $A24A
    return draw_titled_de68(0xA7DE, *(word*)(((arg1 << 1) + 0xA8FE)));    // $A25C
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank02.asm sub $A25D
// $A25D apply_incite_prefecture
// (body @ $A262)

word apply_incite_prefecture(word arg1, word arg2) {
    *(word*)(fp - 13) = ((*(byte*)((arg1 + 3)) * 18) + 0x6005);    // $A26C
    *(word*)(fp - 15) = ((*(byte*)((arg1 + 4)) * 24) + 0x733A);    // $A278
    *(byte*)(fp - 9) = (*(byte*)((arg2 + 17)) & 63);    // $A281
    local11 = ((*(byte*)(fp - 9) == 55) || (*(byte*)(fp - 9) == 33));    // $A29B
    *(word*)(fp - 11) = (get_char_field23(arg2) * (local11 ? 4 : 6));    // $A2AD
    if ((!(((unsigned)*(word*)(fp - 11) < (unsigned)((rand_mod(6) + (local11 ? 25 : 15)) + *(word*)((*(word*)(fp - 13) + 14))))))) return 0;    // $A2CD
    *(byte*)(fp - 7) = max_char_stat3(arg2);    // $A2D7
    *(word*)(fp - 11) = (local11 ? 3 : 4);    // $A2E3
    *(byte*)(fp - 7) = muldiv(*(byte*)(fp - 7), *(word*)(fp - 11), 5);    // $A2F0
    *(byte*)(fp - 7) = (*(byte*)(fp - 7) + rand_mod(5));    // $A2FD
    local10 = best_stat_index(arg2);    // $A305
    *(word*)(fp - 11) = get_char_stat(arg1, local10);    // $A30C
    *(byte*)&local8 = (muldiv(*(word*)(fp - 11), sub_E3BF((*(word*)((*(word*)(fp - 13) + 14)) + 150)), 12) + 2);    // $A323
    local9 = *(byte*)((arg2 + 16));    // $A32A
    if (((unsigned)*(byte*)&local8 >= (unsigned)*(byte*)(fp - 7))) {    // $A334
    *(byte*)((*(word*)(fp - 15) + 19)) = blend_pct_clamped100(*(byte*)((*(word*)(fp - 15) + 19)), list_sum_field16(*(word*)(fp - 15)), 15, local9);    // $A34F
    *(byte*)((*(word*)(fp - 15) + 20)) = blend_pct_clamped100(*(byte*)((*(word*)(fp - 15) + 20)), list_sum_field16(*(word*)(fp - 15)), 15, local9);    // $A368
    return 1;    // $A36A
    }
L_A36B:
    return 0;    // $A36C
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank02.asm sub $A36D
// $A36D resolve_unit_attack
// (body @ $A372)

word resolve_unit_attack(word arg1, word arg2, word arg3, word arg4) {
    local11 = ((*(byte*)(((*(byte*)((*(byte*)&arg1 + 0x7238)) * 18) + 0x6009)) * 24) + 0x733A);    // $A389
    local10 = ((*(byte*)(((*(byte*)((*(byte*)&arg2 + 0x7238)) * 18) + 0x6009)) * 24) + 0x733A);    // $A3A1
    if (sub_matches_player(local10)) {    // $A3A7
    if (status_active) goto L_A3BE;    // $A3AD
    fade_out();    // $A3B0
L_A3BE:
    refresh_screen();    // $A3BA
    return sub_8FF6(*(byte*)&arg1, *(byte*)&arg2, arg4, arg3);    // $A3CC
    }
L_A3CD:
    local9 = ((*(byte*)&arg1 * 18) + 0x600C);    // $A3D7
    if (!(((unsigned)muldiv(list_sum_field16(local11), (rand_mod(31) + 85), 100) >= (unsigned)muldiv(list_sum_field16(local10), (rand_mod(31) + 100), 100)))) goto L_A41A;    // $A405
    if (!(!(roll_percent((120 - *(byte*)((local9 + 2))))))) return 1;    // $A415
    return 0;    // $A41B
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank02.asm sub $A41C
// $A41C get_char_region
// (body @ $A421)

word get_char_region(word arg1) {
    return *(word*)(((sub_C169(((unsigned)(((*(byte*)((arg1 + 3)) * 18) + 0x6005) - 0x6005) / (unsigned)18)) << 1) + 0x7243));    // $A43D
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank02.asm sub $A43E
// $A43E assign_officer_prefecture
// (body @ $A443)

word assign_officer_prefecture(word arg1, word arg2) {
    local7 = 0;    // $A444
    local10 = 0;    // $A446
    if ((*(byte*)(((*(byte*)((arg2 + 3)) * 18) + 0x6016)) & 63)) goto L_A45D;    // $A455
    goto L_A45F;    // $A45A
L_A45D:
L_A45F:
    set_officer_type(arg2, 55);    // $A460
    if (((unsigned)count_list_next2(arg1) < (unsigned)35)) {    // $A46C
    local7 = arg1;    // $A470
    } else {
    get_prefecture_adjacency(arg1, &local3);    // $A480
    phi_val_a4aa = &local3;    // $A487
    while ((*(byte*)(local11) != 255)) {    // $A4AA
        local8 = ((*(byte*)(local11) * 24) + 0x733A);    // $A493
        local9 = (35 - count_list_next2(local8));    // $A49E
        if (!(((unsigned)(35 - count_list_next2(local8)) > (unsigned)local10))) goto L_A4A8;    // $A4A1
        local7 = local8;    // $A4A5
        local10 = local9;    // $A4A7
L_A4A8:
        phi_val_a4aa = (local11 + 1);    // $A4A9
        local11 = phi_val_a4aa;    // $A4AA
    }
    }
L_A4B4:
    if (!(local7)) goto L_A4D2;    // $A4B5
    if (get_char_region(arg2)) {    // $A4BD
    phi_ret_a4d1 = list_relink_u4_i2(arg1, local7, arg2);    // $A4C7
    } else {
    phi_ret_a4d1 = list_relink_u0_i2(arg1, local7, arg2);    // $A4CD
    }
L_A4D1:
    return phi_ret_a4d1;    // $A4D1
    do {    // $A4D2
        local7 = ((rand_mod(49) * 24) + 0x733A);    // $A4DF
    } while (!(((unsigned)(35 - count_list_next2(local7)) > (unsigned)0)));    // $A4EC
    if (get_char_region(arg2)) {    // $A4F4
    phi_ret_a508 = list_relink_u4_i2(arg1, local7, arg2);    // $A4FE
    } else {
    phi_ret_a508 = list_relink_u0_i2(arg1, local7, arg2);    // $A504
    }
L_A508:
    return phi_ret_a508;    // $A508
    }
    }
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank02.asm sub $A509
// $A509 show_msg_a7e3
// (body @ $A50E)

word show_msg_a7e3(void) {
    msgbox_de54();    // $A50E
    return draw_label_de6c_2(msg_canceled);    // $A518
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank02.asm sub $A519
// $A519 draw_officer_roster
// (body @ $A51E)

word draw_officer_roster(word arg1, word arg2, word arg3) {
    clear_status_line();    // $A51E
    render_text(msg_namec2_position);    // $A524
    local11 = 0;    // $A529
    local10 = 5;    // $A52B
    while (((unsigned)local11 < (unsigned)13)) {    // $A563
        set_cursor_xy(4, local10);    // $A531
        draw_format(0xA809, load_char_record(*(word*)(arg1)), sub_830E(*(word*)(arg1)));    // $A548
        arg3 = (arg3 - 1);    // $A54E
        arg2 = (arg2 + 1);    // $A551
        if (((unsigned)arg3 <= (unsigned)0)) break;    // $A555
        arg1 = (arg1 + 2);    // $A55A
        local11 = (local11 + 1);    // $A55D
        local10 = (local10 + 1);    // $A561
    }
L_A569:
    return draw_format(0xA817, (list_page + 1), (list_page_max + 1));    // $A57A
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank02.asm sub $A57B
// $A57B draw_officer_roster_sel
// (body @ $A580)

word draw_officer_roster_sel(word arg1, word arg2, word arg3) {
    clear_status_line();    // $A580
    render_text(msg_ship);    // $A586
    local11 = 0;    // $A58B
    local10 = 5;    // $A58D
    while (((unsigned)local11 < (unsigned)13)) {    // $A5EB
        draw_fmt_de18(((local11 & 1) ? 2 : 0));    // $A59D
        set_cursor_xy(5, local10);    // $A5A3
        draw_format(0xA834, load_char_record(*(word*)(arg1)));    // $A5B2
        if ((*(byte*)((*(word*)(arg1) + 17)) & 64)) {    // $A5BE
        }
L_A5D4:
        syscall_invoke_struct(8, 25, local10, 1, 1, msg_old_to_give, msg_ld_to_give, 243);    // $A5D0
        arg3 = (arg3 - 1);    // $A5D6
        arg2 = (arg2 + 1);    // $A5D9
        if (((unsigned)arg3 <= (unsigned)0)) break;    // $A5DD
        arg1 = (arg1 + 2);    // $A5E2
        local11 = (local11 + 1);    // $A5E5
        local10 = (local10 + 1);    // $A5E9
    }
L_A5F1:
    return draw_format(0xA840, (list_page + 1), (list_page_max + 1));    // $A602
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank02.asm sub $A603
// $A603 draw_roster_cursor
// (body @ $A608)

word draw_roster_cursor(word arg1, word arg2) {
    arg1 = (arg1 - 1);    // $A60A
    arg1 = ((unsigned)arg1 % (unsigned)13);    // $A60F
    if (arg2) {    // $A611
    phi_ret_a641 = syscall_invoke_struct(8, 25, (arg1 + 5), 1, 1, msg_old_to_give, msg_ld_to_give, 243);    // $A629
    } else {
    set_cursor_xy(25, (arg1 + 5));    // $A631
    phi_ret_a641 = draw_format(0xA850, ((arg1 & 1) << 1));    // $A63D
    }
L_A641:
    return phi_ret_a641;    // $A641
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank02.asm sub $A642
// $A642 select_officer_paged
// (body @ $A647)

word select_officer_paged(word arg1, word arg2, word arg3) {
    if (arg3) goto L_A709;    // $A648
    return 0;    // $A64C
L_A64D:
    phi_val_a656 = (arg3 - (list_page * 13));    // $A655
L_A656:
    local10 = phi_val_a656;    // $A656
    local11 = grid_select(local10, 3, 5, 0, 1, 13);    // $A668
    if ((local11 != 1)) {    // $A66D
    local11 = ((list_page * 13) + local11);    // $A677
    sel_officer = local11;    // $A678
    }
L_A67B:
    if ((local11 != 1)) goto L_A728;    // $A67F
    if (!(list_page_max)) goto L_A726;    // $A685
    set_cursor_xy(3, 19);    // $A68B
L_A696:
    render_text(msg_change);    // $A692
    if (input_pending()) goto L_A696;    // $A699
    menu_init_flag = 0;    // $A69D
    local11 = grid_select(1, 2, 19, 0, 0, 1);    // $A6B2
    syscall_invoke_struct(7, 3, 19, 6, 1, 0, 0);    // $A6BB
    if (((local11 == 1))) return 0;    // $A6C3
    list_page = (list_page + 1);    // $A6CC
    if (((unsigned)list_page > (unsigned)list_page_max)) {    // $A6D6
    list_page = 0;    // $A6DA
    }
L_A6DD:
    if (((unsigned)list_page_max > (unsigned)list_page)) {    // $A6E4
    phi_push_a6f4 = 13;    // $A6E8
    } else {
    phi_push_a6f4 = (arg3 - (list_page * 13));    // $A6F3
    }
L_A6F4:
L_A709:
    draw_officer_roster_sel(((list_page * 26) + arg2), ((list_page * 13) + 1), phi_push_a6f4);    // $A705
    msgbox_de54();    // $A709
    draw_label_de6c(*(word*)(((arg1 << 1) + 0xA85B)));    // $A714
    if (!(((unsigned)list_page_max > (unsigned)list_page))) goto L_A64D;    // $A71F
    phi_val_a656 = 13;    // $A723
    goto L_A656;    // $A723
L_A726:
    return 0;    // $A727
L_A728:
    return *(word*)((((local11 - 1) << 1) + arg2));    // $A72E
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank02.asm sub $A72F
// $A72F draw_prefecture_card
// (body @ $A734)

word draw_prefecture_card(word arg1) {
    *(byte*)(fp - 1) = list_count(arg1);    // $A739
    *(word*)(fp - 3) = list_sum_field16(arg1);    // $A741
    draw_sprite_meta(1, 2, 3, 1, 1);    // $A74F
    syscall_invoke_struct(8, 2, 3, 14, 17, 0xB936, 0xBA24, 243);    // $A762
    draw_char_map_cell(3, 4, arg1->subordinate);    // $A774
    draw_format(0xA89D, (((unsigned)(arg1 - 0x733A) / (unsigned)24) + 1));    // $A785
    draw_prefecture_tiles(9, 6, 0, arg1);    // $A78D
    draw_char_tiles(3, 10, 0, ((subordinate_field3(arg1) * 18) + 0x6005));    // $A7A1
    render_text(0xA8AB);    // $A7A8
    draw_format(msg_gold_food_heroesmen_arms_skill, arg1->gold, arg1->food, *(byte*)(fp - 1), *(word*)(fp - 3), *(byte*)((arg1 + 19)), *(byte*)((arg1 + 20)));    // $A7C7
    render_text(0xA8F3);    // $A7CE
    return redraw_sprite();    // $A7DD
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank02.asm sub $B003
// $B003 draw_unit_sprite
// (body @ $B008)

word draw_unit_sprite(word arg1, word arg2, word arg3) {
    set_unit_screen_pos(arg1, arg2);    // $B00A
    return syscall_invoke_struct(8, unit_scr_x, unit_scr_y, 2, 2, *(word*)(((arg3 << 1) + 0xBD92)), *(word*)(((arg3 << 1) + 0xBD98)), 243);    // $B02E
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank02.asm sub $B02F
// $B02F replenish_troops
// (body @ $B034)

word replenish_troops(word arg1) {
    local11 = (*(word*)(arg1) + 5);    // $B037
    phi_ret_b04e = ((unsigned)*(byte*)(local11) < (unsigned)40);    // $B03D
    if (phi_ret_b04e) {    // $B03D
    add_byte_clamped(local11, 2, 40);    // $B044
    phi_ret_b04e = draw_unit(arg1, 0);    // $B04A
    }
L_B04E:
    return phi_ret_b04e;    // $B04E
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank02.asm sub $B04F
// $B04F resolve_ranged_attack
// (body @ $B054)

word resolve_ranged_attack(word arg1) {
    *(word*)(fp - 9) = *(word*)(arg1);    // $B057
    *(byte*)(fp - 7) = (officer_stat(*(word*)(arg1), 1) << 1);    // $B05F
    spend_stamina(*(word*)(fp - 9));    // $B064
    local9 = 0;    // $B069
    while (1) {    // $B06A
L_B06A:
        local11 = move_cursor_dir(*(byte*)((arg1 + 5)), *(byte*)((arg1 + 6)), local9);    // $B077
        local10 = 0;    // $B079
        if (local9) goto L_B0B9;    // $B07B
L_B08B:
        phi_val_b08d = (((unsigned)*(byte*)(fp - 7) / (unsigned)3) + *(word*)(((local11 << 1) + 0xBD9E)));    // $B08C
L_B08D:
        local10 = phi_val_b08d;    // $B08D
        if (roll_percent((*(word*)(((local11 << 1) + 0xBDC4)) + local10))) {    // $B09C
        }
L_B0A9:
        clear_cell_marks(cur_cell_x, cur_cell_y);    // $B0A5
        local9 = (local9 + 1);    // $B0AB
        if (((unsigned)local9 < (unsigned)7)) continue;    // $B0AF
        return draw_unit(arg1, 0);    // $B0B8
L_B0B9:
        switch (local11) {    // $B0BA
            case 9: goto L_B0D3;    // $B0BA
            case 10: goto L_B0D3;    // $B0BA
            case 15: goto L_B0D3;    // $B0BA
            case 16: goto L_B0D3;    // $B0BA
            case 255: goto L_B0A9;    // $B0BA
            default: goto L_B0DB;    // $B0BA
        }    // $B0BA
L_B0D3:
        phi_val_b08d = ((unsigned)*(byte*)(fp - 7) / (unsigned)5);    // $B0D8
        goto L_B08D;    // $B0D8
L_B0DB:
        goto L_B08B;    // $B0EA
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank02.asm sub $B0ED
// $B0ED try_move_to_cell
// (body @ $B0F2)

word try_move_to_cell(word arg1, word arg2, word arg3) {
    local10 = 0;    // $B0F3
    local11 = cell_terrain(arg2, arg3);    // $B0FA
    switch (local11) {    // $B0FC
    case 11:
    case 12:
    case 13:
    case 14:
    default:
        local10 = (local10 + *(word*)(((get_scenario() << 1) + 0xBE18)));    // $B11F
    case 9:
    case 10:
    case 15:
    case 16:
    }
    local10 = (local10 + (((unsigned)*(byte*)&arg1 / (unsigned)5) + *(word*)(((local11 << 1) + 0xBDF2))));    // $B132
    if (cell_side_occupied(arg2, arg3, 2)) {    // $B13A
    local10 = (local10 - ((unsigned)officer_stat(*(word*)(unit_at_cell(arg2, arg3)), 2) / (unsigned)10));    // $B14F
    }
L_B150:
    if (cell_targeted(arg2, arg3)) {    // $B156
    local10 = 100;    // $B15B
    }
L_B15C:
    if (roll_percent(local10)) {    // $B161
    *(byte*)((((arg3 * 14) + arg2) + 0x7BEC)) = (*(byte*)((((arg3 * 14) + arg2) + 0x7BEC)) | 64);    // $B173
    *(byte*)((((arg3 * 14) + arg2) + 0x7B44)) = (*(byte*)((((arg3 * 14) + arg2) + 0x7B44)) & 224);    // $B184
    refresh_cell(arg2, arg3);    // $B187
    return 1;    // $B18C
    }
L_B18D:
    return 0;    // $B18E
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank02.asm sub $B18F
// $B18F unit_enter_prefecture
// (body @ $B194)

word unit_enter_prefecture(word arg1, word arg2) {
    erase_unit(arg1);    // $B195
    *(byte*)((arg1 + 2)) = (*(byte*)((arg1 + 2)) & 239);    // $B1A2
    local11 = *(word*)(arg1);    // $B1A5
    if ((roster_leader(player_side) != local11)) {    // $B1AF
    if (!(roll_percent(((rand_mod(6) + 11) - ((unsigned)*(byte*)((local11 + 5)) / (unsigned)9))))) goto L_B200;    // $B1C5
    if (!(is_side_player(player_side))) goto L_B1E1;    // $B1CF
    draw_message_row();    // $B1D2
    phi_b1ed_0 = 4;    // $B1DE
    phi_b1ed_1 = local11;    // $B1DE
    render_text(msg_c3they_havetakenprisoner);    // $B1D8
    goto L_B1ED;    // $B1DE
L_B1E1:
    draw_action_prompt();    // $B1E1
    phi_b1ed_0 = 1;    // $B1EC
    phi_b1ed_1 = local11;    // $B1EC
L_B1ED:
    render_text(msg_has_beentakenprisoner);    // $B1E7
    draw_char_at(phi_b1ed_0, phi_b1ed_1);    // $B1ED
    draw_prompt_2x();    // $B1F1
    *(byte*)((arg1 + 2)) = (*(byte*)((arg1 + 2)) | 64);    // $B1FC
    } else {
    if (!((*(byte*)(side1_officer) != arg2))) goto L_B29D;    // $B206
    *(byte*)((arg1 + 2)) = (*(byte*)((arg1 + 2)) | 4);    // $B210
    *(byte*)((local11 + 4)) = arg2;    // $B215
    local10 = ((arg2 * 24) + 0x733A);    // $B21E
    local9 = ((*(byte*)((officer_side(arg1) ? side1_officer : side0_officer)) * 24) + 0x733A);    // $B238
    if (!((*(byte*)(side1_officer) == *(byte*)(side0_officer)))) goto L_B259;    // $B244
    if (officer_side(arg1)) goto L_B259;    // $B24C
    list_relink_u4_i4(local9, local10, local11);    // $B252
    goto L_B260;    // $B256
L_B259:
L_B260:
    list_relink_u0_i0(local9, local10, local11);    // $B25C
    if (!((*(byte*)(side0_officer) == arg2))) goto L_B279;    // $B266
    if (*(word*)((local10 + 22))) goto L_B285;    // $B26D
    *(word*)((local10 + 22)) = local11;    // $B275
    goto L_B285;    // $B276
L_B279:
L_B285:
    reorg_officer_subs(local10);    // $B281
    if (!((roster_leader(player_side) == local11))) goto L_B29D;    // $B28E
    battle_result = 1;    // $B292
    battle_winner = (player_side ^ 1);    // $B29A
    }
L_B29D:
    *(byte*)((arg1 + 4)) = (*(byte*)((arg1 + 4)) | 128);    // $B2A6
    return draw_battle_status();    // $B2AA
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank02.asm sub $B2AB
// $B2AB spend_stamina
// (body @ $B2B0)

word spend_stamina(word arg1) {
    *(byte*)((arg1 + 5)) = (*(byte*)((arg1 + 5)) - 1);    // $B2B5
    add_carry100(arg1, 2, 1);    // $B2C0
    return add_carry100(arg1, 1, 1);    // $B2D2
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank02.asm sub $B2D3
// $B2D3 set_moved_flag
// (body @ $B2D8)

word set_moved_flag(word arg1) {
    *(byte*)((arg1 + 2)) = (*(byte*)((arg1 + 2)) | 64);    // $B2E0
    *(byte*)((arg1 + 2)) = (*(byte*)((arg1 + 2)) & 239);    // $B2EA
    return *(byte*)((arg1 + 2));    // $B2EB
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank02.asm sub $B2EC
// $B2EC maybe_raise_stat
// (body @ $B2F1)

word maybe_raise_stat(word arg1, word arg2, word arg3) {
    phi_ret_b312 = ((unsigned)officer_stat(arg2, arg3) > (unsigned)officer_stat(arg1, arg3));    // $B300
    if (phi_ret_b312) {    // $B300
    phi_ret_b312 = add_carry100(arg1, arg3, 100);    // $B30E
    }
L_B312:
    return phi_ret_b312;    // $B312
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank02.asm sub $B313
// $B313 announce_side_action
// (body @ $B318)

word announce_side_action(word arg1, word arg2, word arg3) {
    render_text(msg_brother);    // $B31B
    draw_char_at(2, roster_leader(arg1));    // $B326
    if (arg3) {    // $B32B
    msg_defend();    // $B32E
    render_text(0xBE6F);    // $B334
    } else {
    render_text(msg_it_s_apity_but);    // $B33E
    }
L_B345:
    msg_attack();    // $B342
    return draw_char_at(6, arg2);    // $B34B
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank02.asm sub $B34C
// $B34C apply_battle_result
// (body @ $B351)

word apply_battle_result(word arg1, word arg2, word arg3, word arg4, word arg5) {
    set_moved_flag(arg3);    // $B352
    draw_action_prompt();    // $B356
    if (!(is_side_player(player_side))) goto L_B376;    // $B360
    if ((arg2 == arg5)) {    // $B367
L_B36B:
    phi_b389_0 = player_side;    // $B36F
    phi_b389_1 = arg4;    // $B36F
    phi_b389_2 = 1;    // $B36F
    } else {
    goto L_B36B;    // $B373
L_B376:
    if ((arg2 != arg5)) goto L_B381;    // $B37A
    goto L_B382;    // $B37E
L_B381:
L_B382:
    phi_b389_0 = (player_side ^ 1);    // $B388
    phi_b389_1 = arg4;    // $B388
    phi_b389_2 = 1;    // $B388
    }
L_B389:
    announce_side_action(phi_b389_0, phi_b389_1, phi_b389_2);    // $B389
    draw_prompt_2x();    // $B38D
    maybe_raise_stat(arg2, arg4, 0);    // $B393
    maybe_raise_stat(arg2, arg4, 1);    // $B39A
    erase_unit(arg3);    // $B39F
    draw_unit(arg1, 0);    // $B3A5
    return draw_battle_status();    // $B3AC
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank02.asm sub $B3AD
// $B3AD calc_melee_damage
// (body @ $B3B2)

word calc_melee_damage(word arg1, word arg2, word arg3, word arg4, word arg5) {
    local11 = muldiv((*(byte*)((arg1 + 5)) + arg5), (rand_mod(31) + 85), 100);    // $B3C8
    return ((((unsigned)muldiv(local11, arg2, arg3) / (unsigned)3) + arg4) + 1);    // $B3D5
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank02.asm sub $B3D6
// $B3D6 resolve_melee_rounds
// (body @ $B3DB)

word resolve_melee_rounds(word arg1, word arg2, word arg3, word arg4) {
    draw_unit(arg1, 1);    // $B3DD
    draw_unit(arg3, 1);    // $B3E3
    do {    // $B3E7
        animate_clash(*(byte*)((arg1 + 5)), *(byte*)((arg1 + 6)), *(byte*)((arg3 + 5)), *(byte*)((arg3 + 6)), stat_tier(arg1, 0));    // $B3FE
        local11 = ratio_percent(calc_unit_strength(arg4, arg2, side1_officer, 1, 0), calc_unit_strength(arg2, arg4, side0_officer, 0, 0));    // $B41E
        local10 = (100 - local11);    // $B423
        local8 = (local10 * local10);    // $B427
        local9 = (local11 * local11);    // $B42C
        local7 = ((local11 * local11) + (local10 * local10));    // $B42F
        sub_byte_saturating((arg4 + 5), calc_melee_damage(arg4, local8, local7, ((unsigned)local10 / (unsigned)(local11 << 1)), 1));    // $B443
        sub_byte_saturating((arg2 + 5), calc_melee_damage(arg2, local9, local7, ((unsigned)local11 / (unsigned)(local10 << 1)), 0));    // $B45A
        draw_unit(arg1, 1);    // $B460
        draw_unit(arg3, 1);    // $B466
        if (*(byte*)((arg2 + 5))) goto L_B485;    // $B46D
        if (*(byte*)((arg4 + 5))) goto L_B47B;    // $B473
        *(byte*)((arg4 + 5)) = 1;    // $B47A
L_B47B:
        return apply_battle_result(arg3, arg4, arg1, arg2, arg2);    // $B484
L_B485:
    } while (*(byte*)((arg4 + 5)));    // $B488
    return apply_battle_result(arg1, arg2, arg3, arg4, arg2);    // $B494
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank02.asm sub $B495
// $B495 apply_melee_result
// (body @ $B49A)

word apply_melee_result(word arg1, word arg2) {
    *(byte*)((arg1 + 5)) = (muldiv((*(byte*)((arg1 + 5)) + -5), (120 - *(byte*)((arg2 + 16))), 121) + 1);    // $B4B4
    add_carry100(arg1, 0, 15);    // $B4BF
    add_carry100(arg1, 1, 15);    // $B4CD
    add_carry100(arg2, 0, 15);    // $B4DB
    return add_carry100(arg2, 1, 15);    // $B4ED
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank02.asm sub $B4EE
// $B4EE apply_withdraw
// (body @ $B4F3)

word apply_withdraw(word arg1, word arg2, word arg3, word arg4) {
    *(byte*)((arg2 + 5)) = (*(byte*)((arg2 + 5)) - 4);    // $B4FA
    add_carry100(arg2, 0, 5);    // $B505
    add_carry100(arg2, 1, 5);    // $B513
    draw_unit(arg1, 0);    // $B519
    *(byte*)((arg4 + 5)) = (*(byte*)((arg4 + 5)) - 1);    // $B522
    add_carry100(arg4, 2, 3);    // $B52D
    return draw_unit(arg3, 0);    // $B537
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank02.asm sub $B538
// $B538 duel_odds_check
// (body @ $B53D)

word duel_odds_check(word arg1, word arg2, word arg3, word arg4) {
    local11 = ratio_percent(calc_unit_strength(arg4, arg2, list77df_elem(1), 1, 0), calc_unit_strength(arg2, arg4, list77df_elem(0), 0, 1));    // $B55F
    local10 = (100 - local11);    // $B564
    return ((unsigned)muldiv(local11, 100, local10) >= (unsigned)(rand_mod(41) + 70));    // $B578
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank02.asm sub $B579
// $B579 try_flee
// (body @ $B57E)

word try_flee(word arg1, word arg2) {
    arg2 = *(word*)(arg1);    // $B580
    if (((unsigned)get_char_stat(arg2, 2) > (unsigned)rand_mod(101))) goto L_B5AD;    // $B590
    if (((unsigned)*(byte*)((arg2 + 5)) < (unsigned)10)) goto L_B5AD;    // $B598
    if (!(find_best_adjacent(arg1, arg1, 1))) goto L_B5AD;    // $B5A2
    if (officer_health(arg1)) {    // $B5AA
L_B5AD:
    return 0;    // $B5AE
    }
L_B5AF:
    return 1;    // $B5B0
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank02.asm sub $B5B1
// $B5B1 cmd_duel
// (body @ $B5B6)

word cmd_duel(word arg1, word arg2) {
    local10 = *(word*)(arg1);    // $B5B8
    local9 = *(word*)(arg2);    // $B5BB
    if (is_side_player((player_side ^ 1))) {    // $B5C6
    draw_action_prompt();    // $B5C9
    local8 = (msg_win_x + 1);    // $B5D0
    render_text(msg_brother_be8e);    // $B5D4
    draw_char_at(2, roster_leader(officer_side(arg2)));    // $B5E4
    draw_char_at(4, local10);    // $B5EA
    draw_char_at(7, local9);    // $B5F0
    render_text(msg_challengesto_a_duel_w);    // $B5F7
    set_unit_screen_pos(*(byte*)((arg2 + 5)), *(byte*)((arg2 + 6)));    // $B603
    do {    // $B607
        draw_action_prompt();    // $B607
        render_text(msg_action_decline_fight);    // $B60D
        draw_char_at(1, local9);    // $B613
        local11 = grid_select(2, (msg_win_x + 1), (msg_win_y + 5), 0, 1, 2);    // $B630
    } while ((local11 == 1));    // $B635
    set_unit_screen_pos(*(byte*)((arg1 + 5)), *(byte*)((arg1 + 6)));    // $B640
    draw_action_prompt();    // $B644
    draw_char_at(1, local9);    // $B649
    if ((local11 != 1)) goto L_B676;    // $B650
    if (!(try_flee(arg2, local9))) goto L_B676;    // $B659
    render_text(msg_hasrejectedthechallenge);    // $B65F
    set_officer_cell(arg2);    // $B664
    apply_withdraw(arg1, local10, arg2, local9);    // $B66C
    return delay_abortable(1);    // $B675
L_B676:
    render_text(msg_hasacceptedthechallenge);    // $B679
    } else {
    if (duel_odds_check(arg1, local10, arg2, local9)) goto L_B6A9;    // $B688
    if (!(try_flee(arg2, local9))) goto L_B6A9;    // $B691
    set_officer_cell(arg2);    // $B695
    apply_withdraw(arg1, local10, arg2, local9);    // $B69D
    return msg_and_wait(msg_thechallengehas_beendeclined);    // $B6A8
L_B6A9:
    }
L_B6B0:
    msg_and_wait(msg_thechallengehas_beenaccepted);    // $B6AC
    apply_melee_result(local10, local9);    // $B6B2
    resolve_melee_rounds(arg1, local10, arg2, local9);    // $B6BA
    return draw_battle_status();    // $B6C1
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank02.asm sub $B6C2
// $B6C2 sum_battle_power
// (body @ $B6C7)

word sum_battle_power(void) {
    local9 = 0;    // $B6C8
    local10 = 0;    // $B6CA
L_B6CB:
    local11 = 0;    // $B6CC
L_B6CD:
    if (cell_reachable(local11, local10)) {    // $B6D3
    local8 = enemy_unit_at(local11, local10);    // $B6DC
    if (enemy_unit_at(local11, local10)) {    // $B6DD
    local9 = (local9 + officer_rating(*(word*)(local8)));    // $B6F1
    }
    }
L_B6F2:
    local11 = (local11 + 1);    // $B6F4
    if (((unsigned)local11 < (unsigned)14)) goto L_B6CD;    // $B6F8
    local10 = (local10 + 1);    // $B6FD
    if (((unsigned)local10 < (unsigned)12)) goto L_B6CB;    // $B701
    return local9;    // $B705
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank02.asm sub $B706
// $B706 mark_cell
// (body @ $B70B)

word mark_cell(void) {
    *(byte*)((((cur_cell_y * 14) + cur_cell_x) + 0x7BEC)) = (*(byte*)((((cur_cell_y * 14) + cur_cell_x) + 0x7BEC)) | 128);    // $B71F
    return *(byte*)((((cur_cell_y * 14) + cur_cell_x) + 0x7BEC));    // $B720
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank02.asm sub $B721
// $B721 mark_reachable
// (body @ $B726)

word mark_reachable(word arg1, word arg2) {
    local4 = 0x7BEC;    // $B729
    local11 = 0;    // $B72B
    goto L_B73F;    // $B72C
L_B72F:
    *(byte*)(local4) = (*(byte*)(local4) & 127);    // $B736
    local11 = (local11 + 1);    // $B739
    local4 = (local4 + 1);    // $B73D
L_B73F:
    if (((unsigned)local11 < (unsigned)168)) goto L_B72F;    // $B744
    local7 = 1;    // $B748
L_B749:
    if ((move_cursor_dir(*(byte*)((arg1 + 5)), *(byte*)((arg1 + 6)), local7) == 255)) goto L_B7BA;    // $B75A
    mark_cell();    // $B75D
    if (((unsigned)*(byte*)&arg2 < (unsigned)80)) goto L_B7BA;    // $B766
    local11 = cur_cell_x;    // $B76C
    local10 = cur_cell_y;    // $B770
    local6 = 1;    // $B772
L_B773:
    if ((move_cursor_dir(local11, local10, local6) == 255)) goto L_B7B1;    // $B77E
    mark_cell();    // $B781
    if (((unsigned)*(byte*)&arg2 < (unsigned)90)) goto L_B7B1;    // $B78A
    local9 = cur_cell_x;    // $B790
    local8 = cur_cell_y;    // $B794
    local5 = 1;    // $B796
L_B797:
    if ((move_cursor_dir(local9, local8, local5) == 255)) goto L_B7A8;    // $B7A2
L_B7A8:
    mark_cell();    // $B7A5
    local5 = (local5 + 1);    // $B7AA
    if (((unsigned)local5 <= (unsigned)6)) goto L_B797;    // $B7AE
L_B7B1:
    local6 = (local6 + 1);    // $B7B3
    if (((unsigned)local6 <= (unsigned)6)) goto L_B773;    // $B7B7
L_B7BA:
    local7 = (local7 + 1);    // $B7BC
    if (((unsigned)local7 <= (unsigned)6)) goto L_B749;    // $B7C0
    return ((unsigned)local7 <= (unsigned)6);    // $B7C3
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank02.asm sub $B7C4
// $B7C4 resolve_multi_attack
// (body @ $B7C9)

word resolve_multi_attack(word arg1) {
    local9 = *(word*)(arg1);    // $B7CB
    *(byte*)((local9 + 5)) = (*(byte*)((local9 + 5)) - 20);    // $B7D4
    add_carry100(local9, 2, 5);    // $B7DF
    collect_officers((player_side ^ 1), 1);    // $B7F1
    phi_val_b990 = 0x7947;    // $B7F8
    goto L_B990;    // $B7F8
L_B7FB:
    local8 = *(word*)(local10);    // $B7FD
    local11 = find_roster_node(local8);    // $B80A
    local6 = *(byte*)((local11 + 5));    // $B80E
    local5 = *(byte*)((local11 + 6));    // $B812
    if (!(cell_reachable(local6, local5))) goto L_B98E;    // $B819
    *(byte*)(fp - 15) = officer_stat(local9, 2);    // $B822
    *(byte*)&local4 = officer_stat(local8, 2);    // $B82B
    if (!(((unsigned)*(byte*)(fp - 15) > (unsigned)*(byte*)&local4))) goto L_B84A;    // $B83B
    phi_push_b84b = (*(byte*)(fp - 15) - *(byte*)&local4);    // $B847
    goto L_B84B;    // $B847
L_B84A:
    phi_push_b84b = 0;    // $B84A
L_B84B:
    local7 = muldiv(phi_push_b84b, 90, 100);    // $B850
    draw_unit_sprite(local6, local5, 0);    // $B854
    wait_frames_x9(6);    // $B859
    if (officer_health(local11)) goto L_B875;    // $B862
    if (!(roll_percent(((rand_mod(6) + local7) + 5)))) goto L_B962;    // $B872
L_B875:
    animate_clash(local6, local5, local6, local5, stat_tier(arg1, 2));    // $B880
    *(byte*)(fp - 15) = (*(byte*)(fp - 15) + 30);    // $B88B
    *(byte*)(fp - 17) = muldiv(*(byte*)(fp - 15), 40, (((rand_mod(11) + *(byte*)(fp - 15)) + *(byte*)&local4) + 30));    // $B8AC
    sub_byte_saturating((local8 + 5), *(byte*)(fp - 17));    // $B8B6
    *(word*)(fp - 19) = muldiv(muldiv(*(byte*)((local9 + 5)), *(byte*)(fp - 15), 30), (35 - terrain_move_cost(local6, local5)), 55);    // $B8DB
    *(byte*)(fp - 17) = (((unsigned)muldiv(*(word*)(fp - 19), (125 - *(byte*)((list77df_elem(officer_side(local11)) + 1))), (rand_mod(21) + 120)) / (unsigned)3) + muldiv(*(word*)(fp - 19), (110 - *(byte*)&local4), (rand_mod(21) + 120)));    // $B91B
    sub_byte_saturating((local8 + 16), *(byte*)(fp - 17));    // $B926
    draw_unit(local11, 0);    // $B92C
    if (!(is_side_player(player_side))) goto L_B94A;    // $B937
    draw_message_row();    // $B93A
    draw_char_at(2, local8);    // $B93F
L_B94A:
    render_text(msg_has_beendazzled_w);    // $B946
    add_byte_clamped((local11 + 4), (((unsigned)(100 - *(byte*)&local4) / (unsigned)25) + 1), 15);    // $B95B
    goto L_B98E;    // $B95F
L_B962:
    draw_unit_sprite(local6, local5, 1);    // $B965
    wait_frames_x9(6);    // $B96A
    draw_unit(local11, 0);    // $B970
    if (!(is_side_player(player_side))) goto L_B98E;    // $B97B
    draw_message_row();    // $B97E
    draw_char_at(2, local8);    // $B983
L_B98E:
    render_text(msg_managed_toseethroughtheillusion_w);    // $B98A
    phi_val_b990 = (local10 + 2);    // $B98F
L_B990:
    local10 = phi_val_b990;    // $B990
    if (*(word*)(local10)) goto L_B7FB;    // $B993
    draw_unit(arg1, 0);    // $B998
    return draw_battle_status();    // $B99F
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank02.asm sub $B9A0
// $B9A0 resolve_charge_attack
// (body @ $B9A5)

word resolve_charge_attack(word arg1) {
    local11 = *(word*)(arg1);    // $B9A7
    local7 = (local11 + 8);    // $B9AA
    add_carry100(local11, 1, 1);    // $B9B5
    *(byte*)((local11 + 5)) = (*(byte*)((local11 + 5)) - 1);    // $B9BE
    *(byte*)((arg1 + 3)) = (*(byte*)((arg1 + 3)) - 1);    // $B9C4
    animate_clash(cur_cell_x, cur_cell_y, cur_cell_x, cur_cell_y, stat_tier(arg1, 1));    // $B9D8
    local9 = unit_at_cell(cur_cell_x, cur_cell_y);    // $B9E6
    if (unit_at_cell(cur_cell_x, cur_cell_y)) {    // $B9E7
    *(word*)(fp - 13) = muldiv(calc_attack_strength(*(word*)(arg1), list77df_elem(player_side)), (30 - terrain_move_cost(*(byte*)((local9 + 5)), *(byte*)((local9 + 6)))), 40);    // $BA12
    local8 = list77df_elem((player_side ^ 1));    // $BA1E
    *(byte*)(fp - 11) = ((unsigned)(muldiv(*(word*)(fp - 13), (110 - *(byte*)((local8 + 2))), (rand_mod(21) + 80)) + muldiv(*(word*)(fp - 13), (125 - *(byte*)((local8 + 1))), (rand_mod(21) + 80))) / (unsigned)23);    // $BA55
    local10 = *(word*)(local9);    // $BA5E
    officer_consume_16(*(word*)(local9), *(byte*)(fp - 11));    // $BA67
    if (((unsigned)*(byte*)(local7) >= (unsigned)85)) {    // $BA70
    if (roll_percent((*(byte*)(local7) + -70))) {    // $BA7C
    draw_unit_sprite(cur_cell_x, cur_cell_y, 2);    // $BA86
    wait_frames_x9(6);    // $BA8B
    sub_byte_saturating((local10 + 5), ((rand_mod(3) + 1) * (((unsigned)*(byte*)((local11 + 5)) / (unsigned)10) + 5)));    // $BAA2
    draw_unit(local9, 1);    // $BAA8
    }
    }
L_BAB1:
    wait_frames_x9(6);    // $BAAD
    }
L_BAB7:
    draw_unit(local9, 0);    // $BAB3
    draw_unit(arg1, 0);    // $BAB9
    return draw_battle_status();    // $BAC0
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank02.asm sub $BAC1
// $BAC1 announce_defeat
// (body @ $BAC6)

word announce_defeat(word arg1, word arg2, word arg3) {
    set_moved_flag(arg2);    // $BAC7
    draw_action_prompt();    // $BACB
    render_text(msg_c3wascapturedby);    // $BAD1
    draw_char_at(1, arg3);    // $BAD7
    draw_char_at(6, arg1);    // $BADD
    draw_prompt_2x();    // $BAE1
    return erase_unit(arg2);    // $BAE9
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank02.asm sub $BAEA
// $BAEA try_capture
// (body @ $BAEF)

word try_capture(word arg1, word arg2, word arg3, word arg4) {
    if (!(officer_captured(arg3))) return officer_captured(arg3);    // $BAF4
    if ((!(((unsigned)rand_mod(100) < (unsigned)min16(10, (((unsigned)((unsigned)*(byte*)((arg2 + 16)) / (unsigned)(*(byte*)((arg4 + 16)) + 1)) / (unsigned)10) + 2)))))) return ((unsigned)rand_mod(100) >= (unsigned)min16(10, (((unsigned)((unsigned)*(byte*)((arg2 + 16)) / (unsigned)(*(byte*)((arg4 + 16)) + 1)) / (unsigned)10) + 2)));    // $BB16
    draw_action_prompt();    // $BB1A
    draw_char_at(1, arg4);    // $BB1F
    render_text(msg_s_shiphas_beendestroyed_w);    // $BB26
    return capture_defeated(arg3, arg4);    // $BB30
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank02.asm sub $BB31
// $BB31 resolve_duel
// (body @ $BB36)

word resolve_duel(word arg1, word arg2) {
    local10 = *(word*)(arg2);    // $BB38
    local11 = *(word*)(arg1);    // $BB3D
    add_carry100(*(word*)(arg1), 0, 1);    // $BB46
    *(byte*)((local11 + 5)) = (*(byte*)((local11 + 5)) - 2);    // $BB51
    local9 = ratio_percent((calc_defense_strength(local10, arg2) * terrain_move_cost(*(byte*)((arg2 + 5)), *(byte*)((arg2 + 6)))), (((rand_mod(3) + ((unsigned)*(byte*)((local11 + 5)) / (unsigned)15)) + 11) * calc_defense_strength(local11, arg1)));    // $BB84
    local8 = (100 - local9);    // $BB89
    local6 = (local8 * local8);    // $BB8D
    local7 = (local9 * local9);    // $BB92
    local5 = ((local9 * local9) + (local8 * local8));    // $BB95
    local4 = officer_consume_16(local11, calc_attack_damage(local11, local7, local5, ((unsigned)local9 / (unsigned)(local8 << 1))));    // $BBB1
    local3 = officer_consume_16(local10, calc_attack_damage(local10, local6, local5, ((unsigned)local8 / (unsigned)(local9 << 1))));    // $BBCD
    draw_unit(arg1, 0);    // $BBD0
    draw_unit(arg2, 0);    // $BBD6
    local2 = 0;    // $BBDB
    if (local4) {    // $BBDD
    if (!(local3)) goto L_BBE9;    // $BBE1
    *(byte*)((local10 + 5)) = 1;    // $BBE8
L_BBE9:
    phi_bbf6_0 = local10;    // $BBEC
    phi_bbf6_1 = arg1;    // $BBEC
    phi_bbf6_2 = local11;    // $BBEC
    } else {
    if (!(local3)) goto L_BBFC;    // $BBF0
    phi_bbf6_0 = local11;    // $BBF5
    phi_bbf6_1 = arg2;    // $BBF5
    phi_bbf6_2 = local10;    // $BBF5
    }
L_BBF6:
    announce_defeat(phi_bbf6_0, phi_bbf6_1, phi_bbf6_2);    // $BBF6
    local2 = 1;    // $BBFB
L_BBFC:
    if (local2) goto L_BC08;    // $BBFD
L_BC08:
    try_capture(arg1, local11, arg2, local10);    // $BC04
    return draw_battle_status();    // $BC0B
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank02.asm sub $BC0C
// $BC0C pay_cell_cost
// (body @ $BC11)

word pay_cell_cost(word arg1, word arg2, word arg3) {
    local11 = move_cursor_dir(*(byte*)((arg1 + 5)), *(byte*)((arg1 + 6)), arg2);    // $BC1E
    if (!(cell_free(cur_cell_x, cur_cell_y))) return 0;    // $BC29
    local10 = *(word*)(((local11 << 1) + 0x9D4E));    // $BC35
    switch (local11) {    // $BC37
    case 17:
    case 18:
    case 255:
        return 0;    // $BC51
    case 9:
    case 16:
        if (!(officer_captured(arg1))) goto L_BC70;    // $BC57
        if (officer_charged(arg1)) {    // $BC5F
        local10 = (local10 - 4);    // $BC66
        }
    default:
        if (((unsigned)*(word*)(arg3) < (unsigned)local10)) {    // $BC6B
        return 0;    // $BC6F
L_BC70:
        return 0;    // $BC71
        }
L_BC72:
        *(word*)(arg3) = (*(word*)(arg3) - local10);    // $BC78
        return 1;    // $BC7A
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank02.asm sub $BC7B
// $BC7B spend_move_pts
// (body @ $BC80)

word spend_move_pts(word arg1) {
    local11 = (arg1 + 5);    // $BC82
    phi_ret_bc9b = ((unsigned)*(byte*)(local11) > (unsigned)10);    // $BC87
    if (phi_ret_bc9b) {    // $BC87
    *(byte*)(local11) = (*(byte*)(local11) - min16(10, (*(byte*)(local11) + -10)));    // $BC9A
    phi_ret_bc9b = *(byte*)(local11);    // $BC9A
    }
L_BC9B:
    return phi_ret_bc9b;    // $BC9B
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank02.asm sub $BC9C
// $BC9C ai_advance_unit
// (body @ $BCA1)

word ai_advance_unit(word arg1) {
    local3 = *(word*)(arg1);    // $BCA3
    local6 = (((unsigned)*(byte*)((local3 + 5)) / (unsigned)25) + 8);    // $BCAB
    local7 = (((unsigned)*(byte*)((local3 + 5)) / (unsigned)25) + 8);    // $BCAC
L_BCAD:
    local10 = *(byte*)((arg1 + 5));    // $BCB0
    local9 = *(byte*)((arg1 + 6));    // $BCB4
    local5 = *(word*)((((local9 * 28) + (local10 << 1)) + 0x7D3C));    // $BCC3
    if (!(*(word*)((((local9 * 28) + (local10 << 1)) + 0x7D3C)))) goto L_BD4A;    // $BCC4
    shuffle_dirs();    // $BCC7
    local8 = 255;    // $BCCD
    phi_val_bd0c = 0;    // $BCCF
    goto L_BD0C;    // $BCCF
L_BCD2:
    if ((move_cursor_dir(local10, local9, *(word*)(((local11 << 1) + 0x7EFE))) != 255)) {    // $BCE4
    local4 = *(word*)((((cur_cell_y * 28) + (cur_cell_x << 1)) + 0x7D3C));    // $BCF9
    if (((unsigned)local4 < (unsigned)local5)) {    // $BCFD
    local5 = local4;    // $BD01
    local8 = *(word*)(((local11 << 1) + 0x7EFE));    // $BD09
    }
    }
L_BD0A:
    phi_val_bd0c = (local11 + 1);    // $BD0B
L_BD0C:
    local11 = phi_val_bd0c;    // $BD0C
    if (((unsigned)local11 < (unsigned)6)) goto L_BCD2;    // $BD10
    if ((local8 == 255)) goto L_BD4A;    // $BD18
    if (!(pay_cell_cost(arg1, local8, &local6))) goto L_BD4A;    // $BD25
    if (escape_check(arg1, local8)) goto L_BD66;    // $BD2E
    move_unit_cursor(arg1);    // $BD32
    wait_frames_x9(2);    // $BD37
    cur_cell_x = local10;    // $BD3C
    cur_cell_y = local9;    // $BD40
L_BD48:
    move_unit_cursor(arg1);    // $BD44
    local6 = 0;    // $BD49
L_BD4A:
    if (((unsigned)local6 < (unsigned)local7)) {    // $BD4D
    *(byte*)((local3 + 5)) = (*(byte*)((local3 + 5)) - 1);    // $BD55
    }
L_BD5C:
    draw_unit(arg1, 0);    // $BD58
    battle_multi_flag = ((unsigned)local6 >= (unsigned)2);    // $BD5F
    return ((unsigned)local6 < (unsigned)local7);    // $BD65
L_BD66:
    move_unit_cursor(arg1);    // $BD67
    if (is_overwhelmed(arg1)) goto L_BD4A;    // $BD70
    if (!((cell_terrain(local10, local9) != 16))) goto L_BCAD;    // $BD7C
    if (!((cell_terrain(cur_cell_x, cur_cell_y) == 16))) goto L_BCAD;    // $BD8C
    goto L_BD48;    // $BD8F
}
