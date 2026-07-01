// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank05.asm sub $A003
// $A003 cmd_dispatch
// (body @ $A008)

word cmd_dispatch(void) {
    if ((!(((unsigned)cur_command >= (unsigned)5)))) return (*(*(word*)(((cur_command << 1) + dispatch_cmd))))(cur_prefecture);    // $A00D
    return (*(*(word*)(((cur_command << 1) + dispatch_cmd))))(cur_prefecture);    // $A01F
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank05.asm sub $A020
// $A020 cmd_marketplace
// (body @ $A025)

word cmd_marketplace(word arg1) {
    syscall_invoke_struct(7, 12, 3, 18, 6, 0, 0);    // $A02D
    draw_map_cell(12, 3, 41);    // $A03C
    draw_cmd_result(0, 0);    // $A042
    syscall_invoke_struct(7, 2, 10, 9, 10, 0, 0);    // $A04D
    render_text_2x(0xB2DB);    // $A054
L_A05F:
    render_text(msg_sell_food_buy_food_sell);    // $A05B
    msgbox_de54();    // $A05F
    draw_label_de6c(msg_do_what);    // $A065
    local11 = grid_select(4, 2, 10, 0, 2, 4);    // $A07A
    if ((!((grid_select(4, 2, 10, 0, 2, 4) != 1)))) return (grid_select(4, 2, 10, 0, 2, 4) == 1);    // $A07E
    local10 = (arg1 + 8);    // $A084
    local9 = (arg1 + 12);    // $A087
    if ((local11 == 1)) {    // $A08B
L_A090:
    cmd_sell_resource(arg1, local10, 5);    // $A091
    } else {
    if ((local11 != 2)) goto L_A0A3;    // $A09B
    goto L_A0B0;    // $A0A0
L_A0A3:
    if ((local11 != 3)) goto L_A0AE;    // $A0A6
    goto L_A090;    // $A0AB
L_A0AE:
L_A0B0:
    }
L_A0B5:
    cmd_buy_resource(arg1, local9, 14);    // $A0B1
    draw_format_2x(0xB31C, arg1->gold, arg1->food, arg1->metal);    // $A0C4
    goto L_A05F;    // $A0C8
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank05.asm sub $A0CB
// $A0CB cmd_sell_food
// (body @ $A0D0)

word cmd_sell_food(word arg1) {
    syscall_invoke_struct(7, 12, 3, 18, 6, 0, 0);    // $A0D8
    draw_map_cell(12, 3, 42);    // $A0E7
    local6 = list_sum_field16(arg1);    // $A0F0
    if (!(local6)) return draw_cmd_result(9, 0);    // $A0F2
    if ((!(((unsigned)*(byte*)((arg1 + 19)) < (unsigned)100)))) return draw_cmd_result(3, 0);    // $A103
    local9 = muldiv(34, (*(byte*)((arg1 + 14)) + 50), 100);    // $A11B
    local7 = ((((unsigned)local6 % (unsigned)50) ? 1 : 0) + ((unsigned)local6 / (unsigned)50));    // $A12F
    local11 = (local7 * local9);    // $A133
    local8 = min16(muldiv(arg1->gold, 10, local9), (muldiv((100 - *(byte*)((arg1 + 19))), local6, 50) + 1));    // $A156
    if ((!((((unsigned)arg1->gold >= (unsigned)((((unsigned)local11 % (unsigned)10) ? 1 : 0) + ((unsigned)local11 / (unsigned)10))) || ((unsigned)local7 > (unsigned)local8))))) return draw_cmd_result(2, 0);    // $A174
    draw_cmd_result(14, local9);    // $A180
    local10 = prompt_number(msg_buy_how_manyweapons, local7, local8);    // $A18D
    if ((!((prompt_number(msg_buy_how_manyweapons, local7, local8) != 1)))) return (prompt_number(msg_buy_how_manyweapons, local7, local8) == 1);    // $A191
    add_byte_clamped((arg1 + 19), muldiv(50, local10, list_sum_field16(arg1)), 100);    // $A1A9
    sub_word_saturating((arg1 + 6), (muldiv(local9, local10, 10) + (((unsigned)(local9 * local10) % (unsigned)10) ? 1 : 0)));    // $A1C8
    msgbox_de54();    // $A1CC
    draw_titled_de64(msg_arms_is_now, *(byte*)((arg1 + 19)));    // $A1D7
    draw_cmd_result(10, 0);    // $A1DD
    delay_abortable(1);    // $A1E2
    return draw_format_2x(0xB360, arg1->gold, *(byte*)((arg1 + 19)));    // $A1F6
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank05.asm sub $A1F7
// $A1F7 cmd_downtown
// (body @ $A1FC)

word cmd_downtown(word arg1) {
L_A1FC:
    syscall_invoke_struct(7, 2, 10, 9, 10, 0, 0);    // $A203
    render_text_2x(0xB36F);    // $A20A
    render_text(msg_recruitdivinerumor);    // $A211
    msgbox_de4c();    // $A215
    draw_titled_de64(0xB2AF, mem_B258);    // $A21E
    draw_label_de6c(msg_tchoose_which);    // $A225
    local11 = grid_select(3, 2, 10, 0, 1, 3);    // $A23A
    if ((!((grid_select(3, 2, 10, 0, 1, 3) != 1)))) return (grid_select(3, 2, 10, 0, 1, 3) == 1);    // $A23E
    msgbox_de54();    // $A242
    if ((local11 != 1)) goto L_A253;    // $A248
    cmd_recruit(arg1);    // $A24C
    goto L_A1FC;    // $A250
L_A253:
    if ((local11 != 2)) goto L_A261;    // $A256
    cmd_divine(arg1);    // $A25A
    goto L_A1FC;    // $A25E
L_A261:
    cmd_rumors(arg1);    // $A262
    goto L_A1FC;    // $A266
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank05.asm sub $A269
// $A269 cmd_buy_ships
// (body @ $A26E)

word cmd_buy_ships(word arg1) {
    local11 = muldiv(0x0AF0, (*(byte*)((arg1 + 14)) + 50), 100);    // $A27D
    if (((unsigned)local11 % (unsigned)10)) {    // $A281
    local11 = (local11 + 10);    // $A288
    }
L_A289:
    local8 = build_officer_list(arg1, officer_list_buf, deref_word);    // $A294
    local6 = sub_8FA7(arg1);    // $A29A
    if ((sub_8FA7(arg1) == local8)) {    // $A29D
    syscall_invoke_struct(7, 12, 3, 18, 6, 0, 0);    // $A2A8
    draw_map_cell(12, 3, 40);    // $A2B7
    return draw_cmd_result(12, 0);    // $A2C1
    }
L_A2C2:
    local4 = min16(((unsigned)arg1->gold / (unsigned)((((unsigned)local11 % (unsigned)10) ? 1 : 0) + ((unsigned)local11 / (unsigned)10))), (local8 - local6));    // $A2E2
    syscall_invoke_struct(7, 12, 3, 18, 6, 0, 0);    // $A2EB
    draw_map_cell(12, 3, 40);    // $A2FA
    if (!(local4)) return draw_cmd_result(11, 0);    // $A2FF
    draw_cmd_result(15, local11);    // $A30B
    msgbox_de54();    // $A30F
    local5 = prompt_number(msg_buy_how_many_ships, 1, local4);    // $A31B
    if ((!((prompt_number(msg_buy_how_many_ships, 1, local4) != 1)))) return (prompt_number(msg_buy_how_many_ships, 1, local4) == 1);    // $A31F
    msgbox_de54();    // $A323
    draw_titled_de64(msg_it_will_require_gold, (((unsigned)local11 / (unsigned)10) * local5));    // $A32F
    if (!(confirm_dialog_de3a())) return confirm_dialog_de3a();    // $A336
    sub_word_saturating((arg1 + 6), (((unsigned)local11 / (unsigned)10) * local5));    // $A343
    draw_format_2x(0xB3A4, arg1->gold);    // $A34E
    local9 = 0x7B00;    // $A355
    local7 = build_officer_list(arg1, local9, deref_word);    // $A35F
    if (((local8 - local6) == local5)) {    // $A365
L_A36E:
    draw_cmd_result(13, 0);    // $A36A
    local10 = *(word*)(local9);    // $A370
    if (!(local10)) return local10;    // $A372
    if ((*(byte*)((local10 + 17)) & 64)) goto L_A38A;    // $A37D
    *(byte*)((local10 + 17)) = (*(byte*)((local10 + 17)) | 64);    // $A389
L_A38A:
    local9 = (local9 + 2);    // $A38C
    goto L_A36E;    // $A38D
    }
L_A390:
    sub_8B5B(1);    // $A391
    local9 = 0x7B00;    // $A398
    local7 = build_officer_list(arg1, local9, deref_word);    // $A3A2
    list_page = 0;    // $A3A4
    sel_officer = 0;    // $A3A7
    list_page_max = ((unsigned)(local7 - 1) / (unsigned)13);    // $A3AE
    draw_officer_roster_sel(local9, 1, (list_page_max ? 13 : local7));    // $A3C6
    goto L_A414;    // $A3CA
L_A3CD:
    draw_titled_de64(msg_tremaining, local5);    // $A3D1
    msgbox_de54();    // $A3D5
    local10 = select_officer_paged(0, local9, local7);    // $A3E6
    if (!(select_officer_paged(0, local9, local7))) goto L_A3CD;    // $A3E7
    if ((*(byte*)((local10 + 17)) & 64)) goto L_A3CD;    // $A3F1
    *(byte*)((local10 + 17)) = (*(byte*)((local10 + 17)) | 64);    // $A3FD
    menu_init_flag = 1;    // $A3FF
    draw_roster_cursor(sel_officer, 1);    // $A40D
    local5 = (local5 - 1);    // $A413
L_A414:
    if (local5) goto L_A3CD;    // $A415
    menu_init_flag = 0;    // $A419
    sub_8B5B(0);    // $A41D
    return draw_cmd_result(13, 0);    // $A427
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank05.asm sub $A428
// $A428 cmd_travel
// (body @ $A42D)

word cmd_travel(word arg1) {
    play_music_if_enabled(7);    // $A42E
    set_sound_param(1);    // $A433
    local9 = 0;    // $A438
    *(byte*)(fp - 7) = get_prefecture_terrain(arg1);    // $A445
L_A448:
    msgbox_de5c();    // $A448
    syscall_invoke_struct(7, 2, 10, 9, 10, 0, 0);    // $A452
    render_text_2x(0xB3CD);    // $A459
    draw_format(msg_return, mem_B256, mem_B258);    // $A466
    local10 = (*(byte*)(fp - 7) & 2);    // $A46F
    if ((*(byte*)(fp - 7) & 2)) goto L_A478;    // $A470
L_A478:
    draw_fmt_de18(3);    // $A474
    draw_format(0xB292, mem_B25A);    // $A47E
    draw_fmt_de18(0);    // $A483
    local11 = (*(byte*)(fp - 7) & 1);    // $A48C
    if ((*(byte*)(fp - 7) & 1)) goto L_A495;    // $A48D
L_A495:
    draw_fmt_de18(3);    // $A491
    draw_format(0xB296, mem_B25C);    // $A49B
L_A4A4:
    draw_fmt_de18(0);    // $A4A0
    msgbox_de4c();    // $A4A4
    draw_label_de6c(msg_go_where);    // $A4AA
    *(word*)(fp - 9) = grid_select(5, 2, 10, 0, 1, 5);    // $A4BF
    menu_init_flag = 1;    // $A4C2
    if ((*(word*)(fp - 9) == 1)) goto L_A4A4;    // $A4CA
    if (local11) {    // $A4CE
    phi_val_a4d9 = 0;    // $A4D2
    } else {
    phi_val_a4d9 = (*(word*)(fp - 9) == 5);    // $A4D8
    }
L_A4D9:
    if (phi_val_a4d9) goto L_A4A4;    // $A4D9
    if (local10) {    // $A4DD
    phi_val_a4e8 = 0;    // $A4E1
    } else {
    phi_val_a4e8 = (*(word*)(fp - 9) == 4);    // $A4E7
    }
L_A4E8:
    if (phi_val_a4e8) goto L_A4A4;    // $A4E8
    menu_init_flag = 0;    // $A4EC
    local9 = 1;    // $A4F0
    if (!(((unsigned)*(word*)(fp - 9) > (unsigned)1))) goto L_A51D;    // $A4F5
    msgbox_de5c();    // $A4F8
    draw_titled_de64(0xB2AF, *(word*)((((*(word*)(fp - 9) + -2) << 1) + 0xB256)));    // $A509
    (*(*(word*)((((*(word*)(fp - 9) + -2) << 1) + dispatch_market))))(arg1);    // $A518
    goto L_A448;    // $A51A
L_A51D:
    play_scenario_music();    // $A51D
    sub_8C89(arg1->subordinate, 12);    // $A526
    return 12;    // $A52B
    }
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank05.asm sub $A52C
// $A52C cmd_travel_officer
// (body @ $A531)

word cmd_travel_officer(word arg1) {
    local11 = arg1->subordinate;    // $A535
    map_focus = 0;    // $A537
    if (local11) {    // $A53B
    if (recruit_officer_ui(local11, 12)) goto L_A55A;    // $A54B
    delay_abortable(1);    // $A54F
    msgbox_de54();    // $A553
    return 255;    // $A559
L_A55A:
    draw_label_de6c(msg_travel);    // $A55D
    if (confirm_dialog_de3a()) goto L_A576;    // $A564
    show_msg_a7e3();    // $A56E
    return 255;    // $A575
L_A576:
    return cmd_travel(arg1);    // $A57B
    }
L_A57C:
    map_focus = arg1;    // $A57D
    return 255;    // $A583
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank05.asm sub $A584
// $A584 show_rumor_results
// (body @ $A589)

word show_rumor_results(word arg1, word arg2) {
    sub_8B5B(1);    // $A58A
    draw_format(msg_d_people_total, arg1);    // $A592
    if (((unsigned)arg1 > (unsigned)7)) {    // $A599
    local6 = arg1;    // $A59D
    phi_val_a5c8 = 0;    // $A59F
    while (((unsigned)local9 < (unsigned)arg1)) {    // $A5C8
        local8 = rand_mod(local6);    // $A5A7
        local7 = rand_mod(local6);    // $A5AD
        local10 = *(word*)(((local8 << 1) + arg2));    // $A5B3
        *(word*)(((local8 << 1) + arg2)) = *(word*)(((local7 << 1) + arg2));    // $A5BE
        *(word*)(((local7 << 1) + arg2)) = local10;    // $A5C5
        phi_val_a5c8 = (local9 + 1);    // $A5C7
        local9 = phi_val_a5c8;    // $A5C8
    }
    arg1 = 7;    // $A5D0
    }
L_A5D1:
    phi_val_a62d = 0;    // $A5D2
    while (((unsigned)local9 < (unsigned)arg1)) {    // $A62D
        local11 = ((*(byte*)((*(word*)(arg2) + 4)) * 24) + 0x733A);    // $A5E0
        draw_fmt_de18(((local9 & 1) ? 2 : 0));    // $A5ED
        set_cursor_xy(3, ((local9 << 1) + 3));    // $A5F6
        draw_format(msg_the, (((unsigned)(local11 - 0x733A) / (unsigned)24) + 1), sub_830E(*(word*)(arg2)));    // $A60F
        set_cursor_xy(14, ((local9 << 1) + 4));    // $A618
        render_text(load_char_record(*(word*)(arg2)));    // $A624
        arg2 = (arg2 + 2);    // $A62A
        phi_val_a62d = (local9 + 1);    // $A62C
        local9 = phi_val_a62d;    // $A62D
    }
    msgbox_de5c();    // $A634
    draw_label_de6c_2(msg_rumor_has_it_that_thesepeople);    // $A63A
    sub_82E9(13, 25);    // $A641
    return sub_8B5B(0);    // $A64A
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank05.asm sub $A64B
// $A64B draw_officer_select_rows
// (body @ $A650)

word draw_officer_select_rows(word arg1, word arg2, word arg3) {
    clear_status_line();    // $A650
    render_text(msg_namec2_position);    // $A656
    local11 = 0;    // $A65B
    local10 = 5;    // $A65D
    while (((unsigned)local11 < (unsigned)13)) {    // $A695
        set_cursor_xy(4, local10);    // $A663
        draw_format(0xB81F, load_char_record(*(word*)(arg1)), sub_830E(*(word*)(arg1)));    // $A67A
        arg3 = (arg3 - 1);    // $A680
        arg2 = (arg2 + 1);    // $A683
        if (((unsigned)arg3 <= (unsigned)0)) break;    // $A687
        arg1 = (arg1 + 2);    // $A68C
        local11 = (local11 + 1);    // $A68F
        local10 = (local10 + 1);    // $A693
    }
L_A69B:
    return draw_format(0xB82F, (list_page + 1), (list_page_max + 1));    // $A6AC
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank05.asm sub $A6AD
// $A6AD select_recruit_officer
// (body @ $A6B2)

word select_recruit_officer(word arg1, word arg2) {
    local11 = 0x7947;    // $A6B5
    local10 = build_officer_list(arg2, local11, officer_next2);    // $A6BF
    if (local10) goto L_A6DB;    // $A6C1
    show_msg_a7de(29);    // $A6CD
    delay_abortable(1);    // $A6D2
    msgbox_de54();    // $A6D6
    return 0;    // $A6DA
L_A6DB:
    sub_8B5B(1);    // $A6DC
    return sub_8CAA(arg1, arg2, officer_next2, draw_officer_select_rows);    // $A6EC
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank05.asm sub $A6ED
// $A6ED cmd_recruit
// (body @ $A6F2)

word cmd_recruit(word arg1) {
    if ((!(((unsigned)(call_in_bank(2, 240, cmd_dispatch, arg1) * 5) > (unsigned)list_count(arg1))))) return show_msg_a7de(30);    // $A708
    memmove(palette_buf, (fp - 45), 32);    // $A722
    local11 = select_recruit_officer(msg_recruit_who, arg1);    // $A72E
    if (!(select_recruit_officer(msg_recruit_who, arg1))) return sub_8B5B(0);    // $A72F
    *(byte*)(fp - 7) = get_char_field16(local11);    // $A73D
    memcpy_banked(1, 251, ((((unsigned)(local11 - 0x6005) / (unsigned)18) * 24) + 0x8017), &local6, 1);    // $A759
    local9 = (*(byte*)&local6 & 128);    // $A764
    draw_sprite_meta(0, 2, 12, 1, 1);    // $A771
    syscall_invoke_struct(8, 2, 12, 28, 8, msg_t_that_thesepeople_are_willing, msg_re_popular, 243);    // $A784
    draw_char_map_cell(3, 13, local11);    // $A792
    *(word*)(fp - 11) = rand_mod(3);    // $A79B
    if (!(apply_incite_prefecture(arg1->subordinate, local11))) goto L_A818;    // $A7AE
    *(byte*)((local11 + 3)) = subordinate_field3(arg1);    // $A7B9
    if (((*(byte*)((local11 + 17)) & 63) == 55)) goto L_A7D8;    // $A7C4
    if (((*(byte*)((local11 + 17)) & 63) == 33)) goto L_A7D8;    // $A7D1
    phi_val_a7d9 = 0;    // $A7D5
    goto L_A7D9;    // $A7D5
L_A7D8:
    phi_val_a7d9 = 1;    // $A7D8
L_A7D9:
    local10 = phi_val_a7d9;    // $A7D9
    *(byte*)((local11 + 13)) = ((rand_mod(6) + (local10 ? 30 : 25)) - difficulty);    // $A7F6
    set_officer_type(local11, 5);    // $A7F9
    list_relink_u2_i0(arg1, arg1, local11);    // $A800
    *(word*)(fp - 9) = msg_s_hasdecided_to_join_your;    // $A807
    *(word*)(fp - 11) = (*(word*)(fp - 11) + 15);    // $A80E
    if (local9) goto L_A83F;    // $A811
    goto L_A83D;    // $A815
L_A818:
    if (roll_percent(50)) {    // $A81E
    }
L_A833:
    sub_word_saturating(((subordinate_field3(arg1) * 18) + 0x6013), 1);    // $A82F
    *(word*)(fp - 9) = msg_it_is_impossible_to_recruit;    // $A836
    if (local9) goto L_A83F;    // $A839
L_A83D:
    *(word*)(fp - 11) = 0;    // $A83D
L_A83F:
    syscall_invoke_struct(8, 8, 13, 21, 6, 0xB8B8, 0, 243);    // $A84C
    set_cursor_xy(9, 14);    // $A852
    if (local9) {    // $A857
    *(word*)(fp - 11) = (*(word*)(fp - 11) + (*(byte*)(fp - 7) * 3));    // $A863
    phi_a880_0 = 0xB892;    // $A871
    phi_a880_1 = *(word*)(((*(word*)(fp - 11) << 1) + 0xB3DA));    // $A871
    } else {
    phi_a880_0 = 0xB89B;    // $A87D
    phi_a880_1 = *(word*)(((*(word*)(fp - 11) << 1) + msg_qvbanditry_justisn_t_the_lifefor));    // $A87D
    }
L_A880:
    draw_format(phi_a880_0, phi_a880_1);    // $A880
    draw_titled_de64(*(word*)(fp - 9), load_char_record(local11));    // $A88C
    render_text(0xB8A4);    // $A893
    redraw_sprite();    // $A89E
    memmove((fp - 45), palette_buf, 32);    // $A8AB
    sub_8B5B(0);    // $A8B0
    return draw_format_2x(0xB8A7, list_count(arg1), list_sum_field16(arg1), *(byte*)((arg1 + 19)), *(byte*)((arg1 + 20)), count_list_next2(arg1));    // $A8D7
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank05.asm sub $A8D8
// $A8D8 calc_recruit_result
// (body @ $A8DD)

word calc_recruit_result(word arg1, word arg2) {
    local10 = arg2->subordinate;    // $A8E1
    local11 = ((*(byte*)((local10 + 3)) * 18) + 0x6005);    // $A8EC
    local3 = (((*(byte*)((arg1 + 17)) & 63) == 55) || ((*(byte*)((arg1 + 17)) & 63) == 33));    // $A90C
    local9 = (local3 ? 25 : 15);    // $A917
    local5 = (get_char_field23(arg1) * (local3 ? 4 : 6));    // $A929
    local4 = *(word*)((local11 + 14));    // $A92D
    local6 = (((unsigned)local5 > (unsigned)local4) ? (local5 - local4) : 0);    // $A93B
    if (((unsigned)local6 < (unsigned)local9)) {    // $A93F
    local8 = muldiv(max_char_stat3(arg1), (local3 ? 3 : 4), 5);    // $A957
    local7 = muldiv(get_char_stat(local10, best_stat_index(arg1)), sub_E3BF((local4 + 150)), 12);    // $A973
    if ((!(((unsigned)local7 >= (unsigned)(local8 + 2))))) return 1;    // $A97A
    return 2;    // $A980
    }
L_A981:
    return 0;    // $A982
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank05.asm sub $A983
// $A983 draw_gold_left
// (body @ $A988)

word draw_gold_left(word arg1) {
    return draw_format_2x(0xB8CA, arg1->gold);    // $A993
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank05.asm sub $A994
// $A994 cmd_divine
// (body @ $A999)

word cmd_divine(word arg1) {
    if ((!(((unsigned)arg1->gold >= (unsigned)1)))) return show_msg_a7de(0);    // $A99E
    memmove(palette_buf, (fp - 37), 32);    // $A9B7
    local11 = select_recruit_officer(msg_divine_who_s_thoughts, arg1);    // $A9C3
    if (!(select_recruit_officer(msg_divine_who_s_thoughts, arg1))) return sub_8B5B(0);    // $A9C4
    msgbox_de5c();    // $A9CD
    clear_status_line();    // $A9D0
    draw_char_map_cell(3, 4, local11);    // $A9DD
    draw_format(0xB8ED, sub_830E(local11));    // $A9EA
    draw_format(0xB8F9, load_char_record(local11));    // $A9F7
    draw_divine_result(calc_recruit_result(local11, arg1), arg1->subordinate, local11);    // $AA08
    sub_word_saturating((arg1 + 6), 1);    // $AA10
    memmove((fp - 37), palette_buf, 32);    // $AA1D
    sub_8B5B(0);    // $AA22
    return draw_gold_left(arg1);    // $AA2B
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank05.asm sub $AA2C
// $AA2C is_wanderer_available
// (body @ $AA31)

word is_wanderer_available(word arg1) {
    if (((*(byte*)((arg1 + 17)) & 160) != 160)) return 0;    // $AA3D
    *(byte*)(fp - 1) = get_char_field23(arg1);    // $AA47
    if ((((*(byte*)((arg1 + 17)) & 63) == 33) || ((*(byte*)((arg1 + 17)) & 63) == 55))) {    // $AA61
    } else {
    }
L_AA71:
    *(word*)(fp - 3) = (*(byte*)(fp - 1) * 6);    // $AA71
    return ((unsigned)(*(word*)(((*(byte*)((cell_flags + 3)) * 18) + 0x6013)) + 15) > (unsigned)*(word*)(fp - 3));    // $AA84
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank05.asm sub $AA85
// $AA85 cmd_rumors
// (body @ $AA8A)

word cmd_rumors(word arg1) {
    if ((!(((unsigned)arg1->gold >= (unsigned)10)))) return show_msg_a7de(0);    // $AA8F
    draw_label_de6c(msg_listen_to_rumors);    // $AAA2
    if (!(confirm_dialog())) return confirm_dialog();    // $AAA9
    local11 = 0x7BEE;    // $AAB0
    cell_flags = arg1->subordinate;    // $AAB5
    local8 = 0;    // $AAB9
    local9 = 0;    // $AABB
    local10 = 0x6005;    // $AABF
    while (((unsigned)local8 < (unsigned)255)) {    // $AADE
        if (is_wanderer_available(local10)) {    // $AAC8
        *(word*)(local11) = local10;    // $AACD
        local11 = (local11 + 2);    // $AAD0
        local9 = (local9 + 1);    // $AAD3
        }
L_AAD4:
        local8 = (local8 + 1);    // $AAD6
        local10 = (local10 + 18);    // $AADB
    }
    *(word*)(local11) = 0;    // $AAE8
    if (!(local9)) return show_msg_a7de(31);    // $AAEA
    show_rumor_results(local9, siege_defender);    // $AAFF
    sub_word_saturating((arg1 + 6), 10);    // $AB07
    return draw_gold_left(arg1);    // $AB10
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank05.asm sub $AB11
// $AB11 redraw_status_regions
// (body @ $AB16)

word redraw_status_regions(void) {
    syscall_invoke_struct(7, 11, 21, 18, 1, 0, 0);    // $AB1F
    return syscall_invoke_struct(7, 2, 22, 28, 1, 0, 0);    // $AB30
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank05.asm sub $AB31
// $AB31 cmd_buy_resource
// (body @ $AB36)

word cmd_buy_resource(word arg1, word arg2, word arg3) {
    if ((!(((unsigned)arg1->gold > (unsigned)0)))) return draw_cmd_result(5, 0);    // $AB3B
    local5 = (arg3 == 5);    // $AB48
    if ((!(((unsigned)*(word*)(arg2) < (unsigned)(local5 ? 0x270F : 0x03E7))))) return draw_cmd_result(4, 0);    // $AB5B
    local11 = scale_by_charisma(arg1, arg3);    // $AB72
    local10 = ((unsigned)local11 / (unsigned)10);    // $AB76
    local9 = ((unsigned)local11 % (unsigned)10);    // $AB7A
    local8 = min16(((local5 ? 0x270F : 0x03E7) - *(word*)(arg2)), muldiv(arg1->gold, 10, local11));    // $AB9D
    if (((unsigned)local8 < (unsigned)1)) {    // $ABA1
    msgbox_de54();    // $ABA4
    return draw_label_de6c(msg_you_don_t_have_the);    // $ABAE
    }
L_ABAF:
    msgbox_de54();    // $ABAF
    draw_titled_de64(msg_tthe_rate_is, local10, local9);    // $ABB7
    local7 = prompt_number(msg_buy_how_much, 1, local8);    // $ABC4
    if ((!((prompt_number(msg_buy_how_much, 1, local8) != 1)))) return redraw_status_regions();    // $ABC8
    redraw_status_regions();    // $ABCF
    if (local5) {    // $ABD3
    add_word_clamped(arg2, local7, 0x270F);    // $ABDB
    } else {
    add_word_clamped(arg2, local7, 0x03E7);    // $ABFF
    local6 = (local11 * local7);    // $AC06
    local6 = (((unsigned)local6 / (unsigned)10) - (((unsigned)local6 % (unsigned)10) ? 1 : 0));    // $AC18
    }
L_AC1A:
    sub_word_saturating((arg1 + 6), local6);    // $AC1D
    return draw_cmd_result(8, 0);    // $AC27
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank05.asm sub $AC28
// $AC28 cmd_sell_resource
// (body @ $AC2D)

word cmd_sell_resource(word arg1, word arg2, word arg3) {
    if ((!(((unsigned)arg1->gold < (unsigned)0x270F)))) return draw_cmd_result(6, 0);    // $AC34
    if ((!(((unsigned)*(word*)(arg2) > (unsigned)0)))) return draw_cmd_result(7, 0);    // $AC42
    local11 = scale_by_charisma(arg1, arg3);    // $AC59
    local10 = ((unsigned)local11 / (unsigned)10);    // $AC5D
    local9 = ((unsigned)local11 % (unsigned)10);    // $AC61
    local8 = min16(muldiv((0x270F - arg1->gold), 10, local11), *(word*)(arg2));    // $AC7A
    if (((unsigned)local8 < (unsigned)1)) {    // $AC7E
    msgbox_de54();    // $AC81
    return draw_label_de6c(msg_cannot_sell_any_more_w);    // $AC8B
    }
L_AC8C:
    if (((unsigned)muldiv(local11, local8, 10) < (unsigned)1)) {    // $AC95
    msgbox_de54();    // $AC98
    return draw_label_de6c(msg_selling_would_be_a_waste);    // $ACA2
    }
L_ACA3:
    msgbox_de54();    // $ACA3
    draw_titled_de64(msg_tthe_rate_is, local10, local9);    // $ACAB
    local7 = prompt_number(msg_sell_how_much, 1, local8);    // $ACB8
    if ((!((prompt_number(msg_sell_how_much, 1, local8) != 1)))) return redraw_status_regions();    // $ACBC
    redraw_status_regions();    // $ACC3
    sub_word_saturating(arg2, local7);    // $ACC8
    add_word_clamped((arg1 + 6), muldiv(local11, local7, 10), 0x270F);    // $ACDA
    return draw_cmd_result(1, 0);    // $ACE4
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank05.asm sub $ACE5
// $ACE5 draw_divine_result
// (body @ $ACEA)

word draw_divine_result(word arg1, word arg2, word arg3) {
    local11 = (rand_mod(3) + (arg1 * 3));    // $ACF5
    render_text(msg_the_bones_say);    // $ACF9
    draw_format(0xBC05, load_char_record(arg3));    // $AD06
    if ((local11 == 5)) {    // $AD0D
    phi_push_ad23 = load_char_record(arg2);    // $AD15
    goto L_AD23;    // $AD15
L_AD18:
    phi_push_ad23 = *(word*)(((best_stat_index(arg3) << 1) + 0xB982));    // $AD22
L_AD23:
    draw_format(*(word*)(((local11 << 1) + 0xB9A0)), phi_push_ad23);    // $AD2C
    } else {
    if ((local11 == 4)) goto L_AD18;    // $AD36
    }
L_AD45:
    draw_format(*(word*)(((local11 << 1) + 0xB9A0)));    // $AD41
    sub_82E9(8, 23);    // $AD48
    return msgbox_de5c();    // $AD4F
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank05.asm sub $AD50
// $AD50 draw_cmd_result
// (body @ $AD55)

word draw_cmd_result(word arg1, word arg2) {
    syscall_invoke_struct(7, 17, 3, 13, 6, 0, 0);    // $AD5D
    syscall_invoke_struct(8, 17, 3, 13, 6, 0xBC25, 0, syscall_invoke_struct(4, 2));    // $AD72
    render_text(0xBE1A);    // $AD79
    if ((arg1 == 14)) {    // $AD80
    draw_format(msg_d_goldwill_raiseyour_armsby_1, ((unsigned)arg2 / (unsigned)10), ((unsigned)arg2 % (unsigned)10));    // $AD8E
    } else {
    if ((arg1 != 15)) goto L_ADA9;    // $AD98
    draw_format(msg_welcome_1_ship_is_gold, ((unsigned)arg2 / (unsigned)10));    // $ADA2
    goto L_ADB5;    // $ADA6
L_ADA9:
    }
L_ADB5:
    render_text(*(word*)(((arg1 << 1) + 0xBC09)));    // $ADB1
    return render_text_2x(0xBE68);    // $ADBC
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank05.asm sub $ADBD
// $ADBD cmd_train
// (body @ $ADC2)

word cmd_train(word arg1) {
    msgbox_de5c();    // $ADC2
    draw_label_de6c(msg_train);    // $ADC8
    local10 = (arg1 + 20);    // $ADCF
    if (((unsigned)list_sum_field16(arg1) <= (unsigned)0)) {    // $ADD7
    show_msg_a7de(8);    // $ADE2
    return 255;    // $ADE9
    }
L_ADEA:
    if (((unsigned)*(byte*)(local10) >= (unsigned)100)) {    // $ADEF
    show_msg_a7de(9);    // $ADFA
    return 255;    // $AE01
    }
L_AE02:
    sub_8B5B(1);    // $AE03
    do {    // $AE07
        msgbox_de54();    // $AE07
        local11 = sub_8CAA(0x9F46, arg1, deref_word, 0x83C0);    // $AE18
        if (sub_8CAA(0x9F46, arg1, deref_word, 0x83C0)) goto L_AE30;    // $AE19
        sub_8B5B(0);    // $AE1D
        show_msg_a7e3();    // $AE28
        return 255;    // $AE2F
L_AE30:
    } while (!(recruit_officer_ui(local11, 27)));    // $AE3E
    add_byte_clamped(local10, calc_defense_factor(arg1, local11), 100);    // $AE52
    draw_titled_de64(msg_skill_is_now, *(byte*)(local10));    // $AE5C
    sub_8C89(local11, 27);    // $AE63
    sub_8C51(local11, 27);    // $AE6A
    return 27;    // $AE70
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank05.asm sub $AE71
// $AE71 cmd_feast
// (body @ $AE76)

word cmd_feast(word arg1) {
    msgbox_de5c();    // $AE76
    local10 = scale_by_charisma(arg1, 10);    // $AE86
    local11 = (list_count(arg1) * local10);    // $AE8E
    if (((unsigned)arg1->gold < (unsigned)local11)) {    // $AE94
    show_msg_a7de(0);    // $AE9F
    return 255;    // $AEA6
    }
L_AEA7:
    draw_titled_de64(msg_it_will_cost_gold, local11);    // $AEAB
    if (confirm_dialog_de3a()) goto L_AEC4;    // $AEB2
    show_msg_a7e3();    // $AEBC
    return 255;    // $AEC3
L_AEC4:
    local7 = 0x7947;    // $AEC7
    local8 = build_officer_list(arg1, local7, deref_word);    // $AED1
    phi_val_af18 = 0;    // $AED3
    while (((unsigned)local9 < (unsigned)local8)) {    // $AF18
        if (((*(byte*)((*(word*)(local7) + 17)) & 63) == 3)) goto L_AF05;    // $AEE0
        if ((*(byte*)((*(word*)(local7) + 17)) & 63)) {    // $AEEB
        }
L_AF05:
        add_byte_clamped((*(word*)(local7) + 13), calc_random_dmg(arg1), 100);    // $AF01
        add_byte_clamped((*(word*)(local7) + 5), 5, *(byte*)((*(word*)(local7) + 6)));    // $AF0F
        local7 = (local7 + 2);    // $AF15
        phi_val_af18 = (local9 + 1);    // $AF17
        local9 = phi_val_af18;    // $AF18
    }
    draw_label_de6c(msg_body_and_loyalty_haveboth_increased);    // $AF22
    sub_word_saturating((arg1 + 6), local11);    // $AF2A
    return 28;    // $AF30
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank05.asm sub $AF31
// $AF31 cmd_rest
// (body @ $AF36)

word cmd_rest(word arg1) {
    msgbox_de5c();    // $AF36
    draw_label_de6c(msg_are_you_sure);    // $AF3C
    if (confirm_dialog()) goto L_AF55;    // $AF43
    show_msg_a7e3();    // $AF4D
    return 255;    // $AF54
L_AF55:
    local9 = 0x7947;    // $AF58
    local10 = build_officer_list(arg1, local9, deref_word);    // $AF62
    phi_val_af7a = 0;    // $AF64
    while (((unsigned)local11 < (unsigned)local10)) {    // $AF7A
        add_byte_clamped((*(word*)(local9) + 5), 10, *(byte*)((*(word*)(local9) + 6)));    // $AF71
        local9 = (local9 + 2);    // $AF77
        phi_val_af7a = (local11 + 1);    // $AF79
        local11 = phi_val_af7a;    // $AF7A
    }
    draw_label_de6c(msg_everyone_is_well_rested);    // $AF84
    return 29;    // $AF8A
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank05.asm sub $AF8B
// $AF8B can_incite
// (body @ $AF90)

word can_incite(word arg1) {
    if ((!(((unsigned)*(byte*)((arg1 + 18)) < (unsigned)100)))) return 0;    // $AF97
    return 1;    // $AF9D
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank05.asm sub $AF9E
// $AF9E cmd_incite
// (body @ $AFA3)

word cmd_incite(word arg1) {
    local11 = (arg1->subordinate && ((unsigned)*(byte*)((arg1 + 18)) >= (unsigned)40));    // $AFB9
    if (!(((unsigned)arg1->food <= (unsigned)0))) goto L_AFD2;    // $AFBF
    show_msg_a7de(10);    // $AFCA
    return 255;    // $AFD1
L_AFD2:
    if (can_incite(arg1)) goto L_AFE8;    // $AFD7
    msgbox_de54();    // $AFDA
    draw_label_de6c(msg_you_cannot_raise_supportany_further);    // $AFE0
    return 255;    // $AFE7
L_AFE8:
    local9 = sub_8F9A(msg_give_how_muchfood, min16(arg1->food, 0x03E8));    // $AFFB
    if (!((sub_8F9A(msg_give_how_muchfood, min16(arg1->food, 0x03E8)) == 1))) goto L_B011;    // $AFFF
    show_msg_a7e3();    // $B009
    return 255;    // $B010
L_B011:
    apply_incite_effect(arg1, local9);    // $B01A
    msgbox_de54();    // $B01E
    draw_titled_de64(msg_support_is_now, *(byte*)((arg1 + 18)));    // $B029
    if (local11) goto L_B058;    // $B02E
    if (!(arg1->subordinate)) goto L_B058;    // $B035
    if (!(((unsigned)*(byte*)((arg1 + 18)) >= (unsigned)40))) goto L_B058;    // $B03F
L_B058:
    add_word_clamped(((*(byte*)((arg1->subordinate + 3)) * 18) + 0x6013), 12, 0x03E7);    // $B054
    return 30;    // $B05A
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank05.asm sub $B05B
// $B05B can_give_gold
// (body @ $B060)

word can_give_gold(word arg1) {
    if ((!(((unsigned)*(byte*)((arg1 + 13)) < (unsigned)100)))) return 0;    // $B066
    return 1;    // $B06C
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank05.asm sub $B06D
// $B06D count_same_liege
// (body @ $B072)

word count_same_liege(word arg1) {
    local11 = 0x733A;    // $B075
    local9 = 0;    // $B077
    local10 = 49;    // $B07A
    do {    // $B07B
        if (officers_same_sub3(arg1, local11)) {    // $B081
        local9 = (local9 + 1);    // $B086
        }
L_B087:
        local11 = (local11 + 24);    // $B08A
        local10 = (local10 - 1);    // $B08D
    } while (local10);    // $B08F
    return local9;    // $B093
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank05.asm sub $B094
// $B094 cmd_give
// (body @ $B099)

word cmd_give(word arg1) {
    msgbox_de54();    // $B099
    if (!(((*(byte*)((arg1->subordinate + 17)) & 63) == 3))) goto L_B0B5;    // $B0A8
    if (!((count_same_liege(arg1) == 1))) goto L_B0D0;    // $B0B2
L_B0B5:
    local10 = arg1;    // $B0B6
L_B0B7:
    if (!(((unsigned)*(word*)((local10 + 6)) <= (unsigned)0))) goto L_B0F4;    // $B0BC
    show_msg_a7de(41);    // $B0C8
    return 255;    // $B0CF
L_B0D0:
    local10 = select_officer_grid(1, arg1, officers_same_sub3, 0);    // $B0E1
    if (select_officer_grid(1, arg1, officers_same_sub3, 0)) goto L_B0B7;    // $B0E2
    show_msg_a7e3();    // $B0EC
    return 255;    // $B0F3
L_B0F4:
L_B0F9:
    sub_8B5B(1);    // $B0F5
    msgbox_de54();    // $B0F9
    local11 = sub_8CAA(msg_give_to_who, local10, deref_word, 0x84C5);    // $B10A
    if (sub_8CAA(msg_give_to_who, local10, deref_word, 0x84C5)) goto L_B122;    // $B10B
    sub_8B5B(0);    // $B10F
    show_msg_a7e3();    // $B11A
    return 255;    // $B121
L_B122:
    if (((*(byte*)((local11 + 17)) & 63) == 3)) goto L_B0F9;    // $B12B
    if (!(can_give_gold(local11))) goto L_B0F9;    // $B133
    msgbox_de54();    // $B136
    local9 = sub_8F9A(msg_give_how_much, (((unsigned)*(word*)((local10 + 6)) > (unsigned)100) ? 100 : *(word*)((local10 + 6))));    // $B152
    if ((sub_8F9A(msg_give_how_much, (((unsigned)*(word*)((local10 + 6)) > (unsigned)100) ? 100 : *(word*)((local10 + 6)))) == 1)) {    // $B156
    sub_8B5B(0);    // $B15A
    show_msg_a7e3();    // $B165
    return 255;    // $B16C
    }
L_B16D:
    apply_recruit_gain(local11, local9);    // $B176
    draw_sprite_meta(0, 2, 12, 1, 1);    // $B186
    syscall_invoke_struct(8, 2, 12, 28, 8, msg_t_that_thesepeople_are_willing, msg_re_popular, 243);    // $B199
    draw_char_map_cell(3, 13, local11);    // $B1A7
    syscall_invoke_struct(8, 8, 13, 21, 6, 0xB8B8, 0, 243);    // $B1B8
    set_cursor_clamped(9, 15);    // $B1BE
    render_text_2x(msg_i_thank_you_w);    // $B1C5
    redraw_sprite();    // $B1D0
    msgbox_de54();    // $B1D4
    draw_titled_de64(msg_loyalty_has_become, *(byte*)((local11 + 13)));    // $B1DE
    sub_word_saturating((local10 + 6), local9);    // $B1E6
    return 31;    // $B1EC
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank05.asm sub $B1ED
// $B1ED cmd_solicit_menu
// (body @ $B1F2)

word cmd_solicit_menu(word arg1) {
    draw_label_de6c(msg_do_which);    // $B1F5
    local11 = list_select(11, 2, 1, 1);    // $B208
    if ((list_select(11, 2, 1, 1) == 1)) {    // $B20C
    show_msg_a7e3();    // $B216
    return 255;    // $B21D
    }
L_B21E:
    msgbox_de54();    // $B21E
    msgbox_de5c();    // $B221
    if ((local11 == 1)) {    // $B227
    draw_label_de6c(msg_citizens);    // $B22D
    return cmd_incite(arg1);    // $B236
    }
L_B237:
    if ((local11 == 2)) {    // $B23A
    draw_label_de6c(msg_hero);    // $B240
    return cmd_give(arg1);    // $B249
    }
L_B24A:
    return cmd_give(arg1);    // $B24A
}
