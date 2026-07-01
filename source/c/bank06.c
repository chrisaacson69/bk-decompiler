// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank06.asm sub $A003
// $A003 cmd_dispatch
// (body @ $A008)

word cmd_dispatch(void) {
    if ((!(((unsigned)cur_command >= (unsigned)3)))) return (*(*(word*)(((cur_command << 1) + dispatch_view))))(cur_prefecture);    // $A00D
    if ((!(((unsigned)cur_command >= (unsigned)6)))) return (*(*(word*)((((cur_command + -3) << 1) + dispatch_solicit))))(recruit_flag);    // $A024
    return (*(*(word*)((((cur_command + -3) << 1) + dispatch_solicit))))(recruit_flag);    // $A038
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank06.asm sub $A039
// $A039 solicit_food
// (body @ $A03E)

word solicit_food(word arg1, word arg2) {
    local11 = calc_persuade_power(arg2, arg1, (rand_mod(51) + 280));    // $A055
    draw_titled_de64(msg_s_has_beenraised_by, msg_food_b654, local11);    // $A05D
    add_word_clamped((arg1 + 8), local11, 0x270F);    // $A068
    return 18;    // $A06E
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank06.asm sub $A06F
// $A06F solicit_metal
// (body @ $A074)

word solicit_metal(word arg1, word arg2) {
    local11 = calc_persuade_power(arg2, arg1, (rand_mod(51) + 100));    // $A08A
    draw_titled_de64(msg_s_has_beenraised_by, 0xB659, local11);    // $A092
    add_word_clamped((arg1 + 12), local11, 0x03E7);    // $A09D
    return 19;    // $A0A3
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank06.asm sub $A0A4
// $A0A4 cmd_solicit
// (body @ $A0A9)

word cmd_solicit(word arg1) {
    if (((scenario == 12) || ((unsigned)scenario < (unsigned)3))) {    // $A0B6
    show_msg_a7de(32);    // $A0C2
    return 255;    // $A0C9
    }
L_A0CA:
    draw_label_de6c(msg_do_which);    // $A0CD
    local10 = list_select(8, 2, 1, 1);    // $A0E0
    if ((list_select(8, 2, 1, 1) == 1)) {    // $A0E4
    show_msg_a7e3();    // $A0EE
    return 255;    // $A0F5
    }
L_A0F6:
    if (((unsigned)arg1->metal >= (unsigned)0x03E7)) {    // $A0FD
    if ((local10 == 2)) {    // $A103
    show_msg_a7de(33);    // $A10F
    return 255;    // $A116
    }
    }
L_A117:
    if (((unsigned)arg1->food >= (unsigned)0x270F)) {    // $A11E
    if ((local10 == 1)) {    // $A124
    show_msg_a7de(33);    // $A130
    return 255;    // $A137
    }
    }
L_A138:
    msgbox_de5c();    // $A138
    draw_label_de6c(*(word*)((((local10 - 1) << 1) + 0xB627)));    // $A144
    sub_8B5B(1);    // $A149
    do {    // $A14D
        msgbox_de54();    // $A14D
        local9 = sub_8CAA(0x9F46, arg1, deref_word, 0x83C0);    // $A15E
        if (sub_8CAA(0x9F46, arg1, deref_word, 0x83C0)) goto L_A176;    // $A15F
        sub_8B5B(0);    // $A163
        show_msg_a7e3();    // $A16E
        return 255;    // $A175
L_A176:
    } while (!(recruit_officer_ui(local9, (local10 + 17))));    // $A186
    if ((local10 == 1)) {    // $A18C
    phi_val_a19e = solicit_food(arg1, local9);    // $A195
    } else {
    phi_val_a19e = solicit_metal(arg1, local9);    // $A19A
    }
L_A19E:
    local11 = phi_val_a19e;    // $A19E
    sub_8C51(local9, local11);    // $A1A1
    sub_8C89(local9, local11);    // $A1A7
    return local11;    // $A1AC
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank06.asm sub $A1AD
// $A1AD set_view_palette
// (body @ $A1B2)

word set_view_palette(word arg1) {
    if (arg1) {    // $A1B3
    phi_a1d2_0 = 1;    // $A1C2
    memmove(0xB65E, 0x79EE, 4);    // $A1BD
    } else {
    phi_a1d2_0 = 0;    // $A1D1
    }
L_A1D2:
    memmove(cell_flags, palette_buf, 32);    // $A1CD
    return sub_8B5B(phi_a1d2_0);    // $A1D6
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank06.asm sub $A1D7
// $A1D7 count_officer_relations
// (body @ $A1DC)

word count_officer_relations(word arg1) {
    local10 = 0;    // $A1DD
    local9 = ((sub_C169(((unsigned)(((*(byte*)((arg1->subordinate + 3)) * 18) + 0x6005) - 0x6005) / (unsigned)18)) * 11) + 0x72C1);    // $A1FD
    local11 = 0;    // $A1FF
    do {    // $A200
        if (*(byte*)(local9)) {    // $A202
        local10 = (local10 + 1);    // $A207
        }
L_A208:
        local9 = (local9 + 1);    // $A20A
        local11 = (local11 + 1);    // $A20D
    } while (((unsigned)local11 < (unsigned)11));    // $A211
    return local10;    // $A215
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank06.asm sub $A216
// $A216 draw_relations_overview
// (body @ $A21B)

word draw_relations_overview(word arg1) {
    local5 = alloc_sprite_vram(0x02A0);    // $A229
    syscall_invoke_struct(24, 2, 3, 28, 24, 0, local5, 1);    // $A235
    fade_out();    // $A239
    syscall_invoke_struct(1, 1, 1);    // $A23F
    syscall_invoke_struct(6, 0, 139, 222);    // $A24B
    clear_status_line();    // $A24F
    msgbox_de5c();    // $A252
    local8 = 3;    // $A256
    local7 = 5;    // $A258
    local10 = ((sub_C169(((unsigned)(((*(byte*)((arg1->subordinate + 3)) * 18) + 0x6005) - 0x6005) / (unsigned)18)) * 11) + 0x72C1);    // $A278
    render_text(msg_c0years);    // $A27C
    local9 = 0;    // $A281
    local6 = 0;    // $A282
    while (((unsigned)local9 < (unsigned)11)) {    // $A310
        local11 = ((*(byte*)((local9 + 0x7238)) != 255) ? ((*(byte*)((local9 + 0x7238)) * 18) + 0x6005) : 0);    // $A2A4
        if (local11) {    // $A2A6
        if (*(byte*)(local10)) {    // $A2AB
        draw_char_tiles(local8, local7, ((local6 & 1) << 1), local11);    // $A2B6
        set_cursor_xy((local8 + 10), (local7 + 1));    // $A2C0
        draw_format(0xB6F6, ((local6 & 1) << 1), *(byte*)(local10));    // $A2CF
        syscall_invoke_struct(8, (local8 + 10), local7, 1, 1, (local9 + 0xA3BD), (local9 + 0xA3CB), 243);    // $A2E9
        local7 = (local7 + 3);    // $A2F1
        local6 = (local6 + 1);    // $A2F4
        if (((unsigned)local7 >= (unsigned)18)) {    // $A2F9
        local6 = 1;    // $A2FD
        render_text_2x(msg_c0years_b6ff);    // $A301
        local8 = 17;    // $A307
        local7 = 5;    // $A309
        }
        }
        }
L_A30A:
        local10 = (local10 + 1);    // $A30C
        local9 = (local9 + 1);    // $A30F
    }
    render_text_2x(0xB70D);    // $A319
    fade_in();    // $A31D
    sub_82E9(9, 23);    // $A323
    fade_out();    // $A327
    syscall_invoke_struct(1, 0, 1);    // $A32D
    syscall_invoke_struct(8, 2, 3, 28, 24, 0, local5, 1);    // $A33B
    set_sprite_vram_ptr(local5);    // $A347
    return fade_in();    // $A34E
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank06.asm sub $A34F
// $A34F draw_officer_info
// (body @ $A354)

word draw_officer_info(word arg1) {
    local11 = ((((unsigned)(arg1 - 0x6005) / (unsigned)18) * 24) + 0x8004);    // $A363
    memcpy_banked(1, 251, ((((unsigned)(arg1 - 0x6005) / (unsigned)18) * 24) + 0x8018), (fp - 11), 3);    // $A37D
    local10 = (fp - 11);    // $A384
    local9 = (arg1 + 7);    // $A387
    local8 = (arg1 + 10);    // $A38A
    syscall_invoke_struct(7, 2, 3, 28, 17, 139, 222);    // $A398
    syscall_invoke_struct(7, 9, 3, 21, 17, 0, 0);    // $A3A5
    syscall_invoke_struct(7, 9, 9, 21, 1, 232, 0);    // $A3B3
    render_text(0xB712);    // $A3BA
    syscall_invoke_struct(7, 15, 3, 15, 1, 232, 0);    // $A3C7
    render_text(msg_name);    // $A3CE
    draw_format(0xB720, load_char_record(arg1));    // $A3DB
    syscall_invoke_struct(7, 15, 5, 15, 1, 232, 0);    // $A3E8
    render_text(msg_position);    // $A3EF
    draw_format(0xB736, sub_830E(arg1));    // $A3FC
    if (!((((*(byte*)((arg1 + 17)) & 63) == 3) || !((*(byte*)((arg1 + 17)) & 63))))) goto L_A467;    // $A413
    if ((*(byte*)((arg1 + 17)) & 63)) {    // $A41D
    if (*(word*)(((sub_C169(((unsigned)(arg1 - 0x6005) / (unsigned)18)) << 1) + 0x7259))) {    // $A433
    set_cursor_clamped(15, 7);    // $A438
    }
L_A443:
    render_text_2x(msg_c3imperial_edictc0);    // $A43F
    syscall_invoke_struct(8, 23, 10, 2, 2, mem_B666, mem_B684, 243);    // $A452
    set_cursor_clamped(26, 10);    // $A459
    phi_a4bb_0 = 0xB754;    // $A464
    phi_a4bb_1 = arg1->field_14;    // $A464
    goto L_A4BB;    // $A464
L_A467:
    if (((*(byte*)((arg1 + 17)) & 160) == 160)) goto L_A4BF;    // $A473
    syscall_invoke_struct(7, 15, 7, 15, 1, 232, 0);    // $A47F
    render_text(msg_serves);    // $A486
    draw_format(0xB763, load_char_record(((*(byte*)((arg1 + 3)) * 18) + 0x6005)));    // $A49D
    syscall_invoke_struct(8, 23, 10, 2, 2, 0xA5A8, 0xA5AC, 243);    // $A4B0
    phi_a4bb_0 = 0xB76C;    // $A4B8
    phi_a4bb_1 = *(byte*)((arg1 + 13));    // $A4B8
L_A4BB:
    }
L_A4BF:
    draw_format_2x(phi_a4bb_0, phi_a4bb_1);    // $A4BB
    draw_format_2x(msg_age, *(byte*)((arg1 + 2)));    // $A4C6
    draw_char_map_cell(9, 3, arg1);    // $A4D4
    local5 = 0;    // $A4D9
    do {    // $A4DA
        local4 = (((local5 / 4) * 7) + 9);    // $A4E0
        local3 = (((local5 % 4) << 1) + 12);    // $A4E6
        syscall_invoke_struct(8, local4, local3, 2, 2, *(word*)((((local5 + 3) << 1) + 0xB662)), *(word*)((((local5 + 3) << 1) + 0xB680)), 243);    // $A501
        local5 = (local5 + 1);    // $A507
    } while ((local5 < 12));    // $A50B
    draw_format_2x(0xB77F, *(byte*)((arg1 + 5)), *(byte*)(local9), *(byte*)((local9 + 1)), *(byte*)((local9 + 2)), *(byte*)((arg1 + 16)), *(byte*)(local10), *(byte*)((local10 + 1)), *(byte*)((local10 + 2)));    // $A530
    draw_format_2x(0xB7B2, *(byte*)((arg1 + 6)));    // $A53B
    if (((unsigned)*(byte*)(local9) >= (unsigned)100)) {    // $A544
    phi_a556_0 = 0xB7BF;    // $A54D
    phi_a556_1 = 0xB7C5;    // $A54D
    } else {
    phi_a556_0 = 0xB7C9;    // $A553
    phi_a556_1 = *(byte*)(local8);    // $A553
    }
L_A556:
    draw_format_2x(phi_a556_0, phi_a556_1);    // $A556
    if (((unsigned)*(byte*)((local9 + 1)) >= (unsigned)100)) {    // $A560
    phi_a573_0 = 0xB7CF;    // $A569
    phi_a573_1 = 0xB7D5;    // $A569
    } else {
    phi_a573_0 = 0xB7D9;    // $A570
    phi_a573_1 = *(byte*)((local8 + 1));    // $A570
    }
L_A573:
    draw_format_2x(phi_a573_0, phi_a573_1);    // $A573
    if (((unsigned)*(byte*)((local9 + 2)) >= (unsigned)100)) {    // $A57D
    phi_a590_0 = 0xB7DF;    // $A586
    phi_a590_1 = 0xB7E5;    // $A586
    } else {
    phi_a590_0 = 0xB7E9;    // $A58D
    phi_a590_1 = *(byte*)((local8 + 2));    // $A58D
    }
L_A590:
    draw_format_2x(phi_a590_0, phi_a590_1);    // $A590
    return sub_8579(arg1);    // $A599
    }
    }
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank06.asm sub $A59A
// $A59A draw_prefecture_row
// (body @ $A59F)

word draw_prefecture_row(word arg1, word arg2, word arg3, word arg4) {
    local11 = (arg1 + 15);    // $A5A1
    *(byte*)(fp - 3) = get_prefecture_terrain(arg1);    // $A5AE
    *(word*)(fp - 5) = (((unsigned)(arg1 - 0x733A) / (unsigned)24) + 1);    // $A5BA
    set_cursor_clamped(arg2, arg3);    // $A5BE
    switch (arg4) {    // $A5C3
    case 0:
        phi_a5fa_0 = 0xB7EF;    // $A5F7
        phi_a5fa_1 = *(word*)(fp - 5);    // $A5F7
        phi_a5fa_2 = arg1->gold;    // $A5F7
        phi_a5fa_3 = arg1->food;    // $A5F7
        phi_a5fa_4 = arg1->field_10;    // $A5F7
        phi_a5fa_5 = arg1->metal;    // $A5F7
        phi_a5fa_6 = call_in_bank(2, 240, cmd_dispatch, arg1);    // $A5F7
        phi_a5fa_7 = *(byte*)((local11 + 3));    // $A5F7
L_A5FA:
    default:
L_A5FE:
        return draw_format_2x(phi_a5fa_0, phi_a5fa_1, phi_a5fa_2, phi_a5fa_3, phi_a5fa_4, phi_a5fa_5, phi_a5fa_6, phi_a5fa_7);    // $A5FE
    case 1:
        draw_format_2x(0xB80C, *(word*)(fp - 5), 0xB825, *(byte*)(local11), *(byte*)((local11 + 1)), *(byte*)((local11 + 2)), count_list_next2(arg1));    // $A618
        draw_char_tiles(5, arg3, text_color, arg1->subordinate);    // $A627
        goto L_A5FE;    // $A62B
    case 2:
        phi_a5fa_0 = 0xB826;    // $A66D
        phi_a5fa_1 = *(word*)(fp - 5);    // $A66D
        phi_a5fa_2 = list_count(arg1);    // $A66D
        phi_a5fa_3 = list_sum_field16(arg1);    // $A66D
        phi_a5fa_4 = *(byte*)((arg1 + 19));    // $A66D
        phi_a5fa_5 = *(byte*)((arg1 + 20));    // $A66D
        phi_a5fa_6 = ((*(byte*)(fp - 3) & 1) ? 0xB844 : 0xB846);    // $A66D
        phi_a5fa_7 = ((*(byte*)(fp - 3) & 2) ? 0xB848 : 0xB84A);    // $A66D
        goto L_A5FA;    // $A66D
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank06.asm sub $A670
// $A670 draw_officer_row
// (body @ $A675)

word draw_officer_row(word arg1, word arg2, word arg3, word arg4) {
    local7 = (((*(byte*)((arg1 + 17)) & 63) == 3) || (!((*(byte*)((arg1 + 17)) & 63)) || ((*(byte*)((arg1 + 17)) & 160) == 160)));    // $A69F
    memcpy_banked(1, 251, ((((unsigned)(arg1 - 0x6005) / (unsigned)18) * 24) + 0x8017), &local5, 1);    // $A6B9
    local11 = ((*(byte*)&local5 & 128) ? 0xB84C : 0xB84E);    // $A6D0
    memcpy_banked(1, 251, ((((unsigned)(arg1 - 0x6005) / (unsigned)18) * 24) + 0x8018), (fp - 13), 3);    // $A6EA
    local9 = (fp - 13);    // $A6F1
    local8 = (arg1 + 7);    // $A6F4
    set_cursor_clamped(arg2, arg3);    // $A6F7
    switch (arg4) {    // $A6FC
        case 0: goto L_A70B;    // $A6FC
        case 1: goto L_A771;    // $A6FC
        case 2: goto L_A7B0;    // $A6FC
        case 3: goto L_A7C4;    // $A6FC
        default: goto L_A733;    // $A6FC
    }    // $A6FC
L_A70B:
    draw_format_2x(0xB850, 0xB863, 0xB864, *(byte*)((arg1 + 2)), local11);    // $A719
    draw_char_tiles(2, arg3, text_color, arg1);    // $A724
L_A733:
    draw_officer_icon(12, arg3, text_color, arg1);    // $A72F
    phi_ret_a770 = arg4;    // $A734
    if (phi_ret_a770) {    // $A734
    if ((*(byte*)((arg1 + 17)) & 64)) {    // $A73E
    }
L_A754:
    syscall_invoke_struct(8, 24, arg3, 2, 2, 0xA538, 0xA53C, 243);    // $A750
    phi_ret_a770 = (*(byte*)&local5 & 64);    // $A75A
    if (phi_ret_a770) {    // $A75A
    phi_ret_a770 = syscall_invoke_struct(8, 27, arg3, 2, 2, 0xA540, 0xA544, 243);    // $A76C
    }
    }
L_A770:
    return phi_ret_a770;    // $A770
L_A771:
    if (local7) {    // $A772
    draw_format_2x(0xB865, 0xB876, *(byte*)((arg1 + 16)), *(byte*)((arg1 + 5)));    // $A784
    } else {
    phi_a79e_0 = 0xB877;    // $A79B
    phi_a79e_1 = 0xB888;    // $A79B
    phi_a79e_2 = *(byte*)((arg1 + 13));    // $A79B
    phi_a79e_3 = *(byte*)((arg1 + 16));    // $A79B
    phi_a79e_4 = *(byte*)((arg1 + 5));    // $A79B
L_A79E:
    }
L_A7A2:
    draw_format_2x(phi_a79e_0, phi_a79e_1, phi_a79e_2, phi_a79e_3, phi_a79e_4);    // $A79E
    draw_char_tiles(2, arg3, text_color, arg1);    // $A7A9
    goto L_A733;    // $A7AD
L_A7B0:
    phi_a79e_0 = 0xB889;    // $A7C1
    phi_a79e_1 = 0xB89A;    // $A7C1
    phi_a79e_2 = *(byte*)(local8);    // $A7C1
    phi_a79e_3 = *(byte*)((local8 + 1));    // $A7C1
    phi_a79e_4 = *(byte*)((local8 + 2));    // $A7C1
    goto L_A79E;    // $A7C1
L_A7C4:
    phi_a79e_0 = 0xB89B;    // $A7D5
    phi_a79e_1 = 0xB8AC;    // $A7D5
    phi_a79e_2 = *(byte*)(local9);    // $A7D5
    phi_a79e_3 = *(byte*)((local9 + 1));    // $A7D5
    phi_a79e_4 = *(byte*)((local9 + 2));    // $A7D5
    goto L_A79E;    // $A7D5
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank06.asm sub $A7D8
// $A7D8 draw_sort_tab
// (body @ $A7DD)

word draw_sort_tab(word arg1) {
    return syscall_invoke_struct(8, arg1, 3, 1, 23, 0xB69E, 0xB6B5, syscall_invoke_struct(4, 2));    // $A7F4
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank06.asm sub $A7F5
// $A7F5 view_list_screen
// (body @ $A7FA)

word view_list_screen(word arg1, word arg2, word arg3) {
    *(word*)(fp - 112) = 0;    // $A7FB
    *(word*)(fp - 114) = 0;    // $A7FE
    *(word*)(fp - 116) = (arg2 ? 2 : 3);    // $A809
    *(word*)(fp - 118) = 0;    // $A80C
    *(word*)(fp - 102) = 0x7947;    // $A811
    *(word*)(fp - 100) = (fp - 98);    // $A816
    if (arg2) {    // $A819
    sub_8A50(*(word*)(fp - 100), arg1);    // $A81F
    } else {
    }
L_A82E:
    *(word*)(fp - 106) = build_officer_list(arg1, *(word*)(fp - 102), arg3);    // $A82E
    if ((!(((unsigned)*(word*)(fp - 106) > (unsigned)0)))) return 0;    // $A834
    *(word*)(fp - 120) = ((unsigned)(*(word*)(fp - 106) - 1) / (unsigned)10);    // $A83E
    *(word*)(fp - 126) = alloc_sprite_vram(0x03C0);    // $A84E
    syscall_invoke_struct(24, 0, 0, 32, 30, 0, *(word*)(fp - 126), 1);    // $A85C
    *(word*)(fp - 124) = syscall_invoke_struct(4, 2);    // $A866
    fade_out();    // $A868
    memmove(0xB65E, 0x79EE, 4);    // $A872
    syscall_invoke_struct(1, 1, 1);    // $A879
L_A880:
    clear_nametable();    // $A87D
    fade_out();    // $A880
    syscall_invoke_struct(6, 0, 139, 222);    // $A88B
    syscall_invoke_struct(7, 2, 3, 28, 24, 0, 0);    // $A898
    syscall_invoke_struct(8, 2, 25, 28, 1, 0xB6CC, 0, *(word*)(fp - 124));    // $A8A9
    set_cursor_xy(2, 3);    // $A8AF
    render_text(0xB8AD);    // $A8B6
    if (!(arg2)) goto L_A8F4;    // $A8BB
    switch (*(word*)(fp - 114)) {    // $A8C0
    case 0:
        phi_a8d4_0 = msg_no_gold_food_met_fur;    // $A8D1
L_A8D4:
    default:
        render_text(phi_a8d4_0);    // $A8D4
        *(word*)(fp - 100) = ((*(word*)(fp - 118) * 20) + (fp - 98));    // $A8E3
        goto L_A917;    // $A8E5
    case 1:
        phi_a8d4_0 = msg_no_ruler_fld_lan_wea;    // $A8EB
        goto L_A8D4;    // $A8EB
    case 2:
        phi_a8d4_0 = msg_no_her_men_arm_ski;    // $A8F1
        goto L_A8D4;    // $A8F1
    }
L_A8F4:
    switch (*(word*)(fp - 114)) {    // $A8F6
        case 0: goto L_A905;    // $A8F6
        case 1: goto L_A930;    // $A8F6
        case 2: goto L_A936;    // $A8F6
        case 3: goto L_A93C;    // $A8F6
        default: goto L_A90C;    // $A8F6
    }    // $A8F6
L_A905:
    phi_a908_0 = msg_name_position_age_sex;    // $A905
L_A908:
L_A90C:
    render_text(phi_a908_0);    // $A908
    *(word*)(fp - 102) = ((*(word*)(fp - 118) * 20) + 0x7947);    // $A915
L_A917:
    *(word*)(fp - 110) = 5;    // $A918
    *(word*)(fp - 112) = (*(word*)(fp - 118) * 10);    // $A91E
    *(word*)(fp - 104) = 0;    // $A921
L_A923:
L_A930:
    phi_a908_0 = msg_name_loy_men_bod_shpste;    // $A933
    goto L_A908;    // $A933
L_A936:
    phi_a908_0 = msg_name_str_dex_wis_shpste;    // $A939
    goto L_A908;    // $A939
L_A93C:
    phi_a908_0 = msg_name_int_mer_cou_shpste;    // $A93F
    goto L_A908;    // $A93F
    render_text_2x(((*(word*)(fp - 104) & 1) ? 0xB980 : 0xB985));    // $A946
    if (arg2) {    // $A94B
    draw_prefecture_row(*(word*)(*(word*)(fp - 100)), 2, *(word*)(fp - 110), *(word*)(fp - 114));    // $A957
    *(word*)(fp - 100) = (*(word*)(fp - 100) + 2);    // $A95E
    } else {
    draw_officer_row(*(word*)(*(word*)(fp - 102)), 2, *(word*)(fp - 110), *(word*)(fp - 114));    // $A96C
    *(word*)(fp - 102) = (*(word*)(fp - 102) + 2);    // $A973
    }
L_A975:
    *(word*)(fp - 112) = (*(word*)(fp - 112) + 1);    // $A978
    render_text_2x(0xB98A);    // $A97D
    *(word*)(fp - 110) = (*(word*)(fp - 110) + 2);    // $A986
    if (((unsigned)*(word*)(fp - 112) >= (unsigned)*(word*)(fp - 106))) goto L_A99C;    // $A98D
    *(word*)(fp - 104) = (*(word*)(fp - 104) + 1);    // $A993
    if (((unsigned)*(word*)(fp - 104) < (unsigned)10)) goto L_A923;    // $A999
L_A99C:
    set_cursor_xy(5, 26);    // $A99F
    draw_format(msg_data_page_p, (*(word*)(fp - 118) + 1), (*(word*)(fp - 120) + 1));    // $A9AE
    syscall_invoke_struct(9, 0, 26, 207, 64, 225);    // $A9BE
    syscall_invoke_struct(9, 1, 30, 207, 0, 225);    // $A9CD
    syscall_invoke_struct(9, 2, 88, 208, 0, 226);    // $A9DC
    syscall_invoke_struct(9, 3, 96, 206, 128, 226);    // $A9ED
    if (!(arg2)) goto L_AA62;    // $A9F2
    draw_sort_tab(4);    // $A9F6
    draw_sort_tab(22);    // $A9FC
    draw_sort_tab(26);    // $AA02
    switch (*(word*)(fp - 114)) {    // $AA08
        case 0: goto L_AA19;    // $AA08
        case 1: goto L_AA1E;    // $AA08
        case 2: goto L_AA4D;    // $AA08
        default: goto L_AA29;    // $AA08
    }    // $AA08
L_AA19:
L_AA1E:
    draw_sort_tab(9);    // $AA1A
    phi_aa25_0 = 18;    // $AA23
L_AA25:
    draw_sort_tab(14);    // $AA1F
L_AA29:
    draw_sort_tab(phi_aa25_0);    // $AA25
L_AA2C:
    fade_in();    // $AA29
    *(word*)(fp - 122) = syscall_invoke_struct(15, 0);    // $AA32
    switch (syscall_invoke_struct(15, 0)) {    // $AA34
        case 2: goto L_AADB;    // $AA34
        case 16: goto L_AAB7;    // $AA34
        case 32: goto L_AACF;    // $AA34
        case 64: goto L_AA93;    // $AA34
        case 128: goto L_AAAB;    // $AA34
        default: goto L_AA2C;    // $AA34
    }    // $AA34
L_AA4D:
    draw_sort_tab(8);    // $AA4E
    draw_sort_tab(13);    // $AA53
    phi_aa25_0 = 21;    // $AA5F
    draw_sort_tab(17);    // $AA59
    goto L_AA25;    // $AA5F
L_AA62:
    draw_sort_tab(11);    // $AA63
    switch (*(word*)(fp - 114)) {    // $AA69
        case 0: goto L_AA78;    // $AA69
        case 1: goto L_AA83;    // $AA69
        case 2: goto L_AA83;    // $AA69
        case 3: goto L_AA83;    // $AA69
        default: goto L_AA29;    // $AA69
    }    // $AA69
L_AA78:
    phi_aa25_0 = 26;    // $AA80
    draw_sort_tab(22);    // $AA7A
    goto L_AA25;    // $AA80
L_AA83:
    draw_sort_tab(15);    // $AA84
    phi_aa25_0 = 23;    // $AA90
    draw_sort_tab(19);    // $AA8A
    goto L_AA25;    // $AA90
L_AA93:
    if (*(word*)(fp - 114)) {    // $AA95
    } else {
    goto L_AAA6;    // $AAA0
L_AAA3:
    }
L_AAA6:
    *(word*)(fp - 114) = (*(word*)(fp - 114) + 1);    // $AAA6
    goto L_A880;    // $AAA8
L_AAAB:
    if (((unsigned)*(word*)(fp - 114) < (unsigned)*(word*)(fp - 116))) goto L_AAA3;    // $AAB0
    goto L_AAA6;    // $AAB4
L_AAB7:
    if (*(word*)(fp - 118)) {    // $AAB9
    } else {
    goto L_AACA;    // $AAC4
L_AAC7:
    }
L_AACA:
    *(word*)(fp - 118) = (*(word*)(fp - 118) + 1);    // $AACA
    goto L_A880;    // $AACC
L_AACF:
    if (((unsigned)*(word*)(fp - 118) < (unsigned)*(word*)(fp - 120))) goto L_AAC7;    // $AAD4
    goto L_AACA;    // $AAD8
L_AADB:
    fade_out();    // $AADB
    syscall_invoke_struct(9, 0, 0, 248, 0, 0);    // $AAE6
    syscall_invoke_struct(9, 1, 0, 248, 0, 0);    // $AAF2
    syscall_invoke_struct(9, 2, 0, 248, 0, 0);    // $AAFE
    syscall_invoke_struct(9, 3, 0, 248, 0, 0);    // $AB0A
    syscall_invoke_struct(1, 0, 1);    // $AB11
    syscall_invoke_struct(8, 0, 0, 32, 30, 0, *(word*)(fp - 126), 1);    // $AB20
    set_sprite_vram_ptr(*(word*)(fp - 126));    // $AB2D
    memmove(cell_flags, palette_buf, 32);    // $AB39
    fade_in();    // $AB3D
    return 1;    // $AB41
    }
    }
    }
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank06.asm sub $AB42
// $AB42 view_hero_detail_l0
// (body @ $AB47)

word view_hero_detail_l0(word arg1) {
    msgbox_de5c();    // $AB47
    draw_titled_de64(0xBA5C, msg_data_on, mem_BA06);    // $AB53
    if (list_count(arg1)) goto L_AB71;    // $AB5C
    show_msg_a7de(11);    // $AB67
    return delay_abortable(1);    // $AB70
L_AB71:
    set_view_palette(1);    // $AB72
    do {    // $AB76
        msgbox_de54();    // $AB76
        local11 = sub_8CAA(msg_view_who, arg1, deref_word, 0x83C0);    // $AB87
        if (!(sub_8CAA(msg_view_who, arg1, deref_word, 0x83C0))) return set_view_palette(0);    // $AB88
        draw_officer_info(local11);    // $AB92
        msgbox_de54();    // $AB96
        draw_label_de6c(msg_look_at_another_hero);    // $AB9C
    } while (confirm_dialog());    // $ABA3
    return set_view_palette(0);    // $ABAB
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank06.asm sub $ABAC
// $ABAC view_hero_detail_n2
// (body @ $ABB1)

word view_hero_detail_n2(word arg1) {
    msgbox_de5c();    // $ABB1
    draw_titled_de64(0xBA61, msg_data_on, mem_BA08);    // $ABBD
    if (count_list_next2(arg1)) goto L_ABDB;    // $ABC6
    show_msg_a7de(12);    // $ABD1
    return delay_abortable(1);    // $ABDA
L_ABDB:
    set_view_palette(1);    // $ABDC
    do {    // $ABE0
        local11 = sub_8CAA(msg_view_who, arg1, officer_next2, 0x83C0);    // $ABEE
        if (!(sub_8CAA(msg_view_who, arg1, officer_next2, 0x83C0))) return set_view_palette(0);    // $ABEF
        draw_officer_info(local11);    // $ABF9
        msgbox_de54();    // $ABFD
        draw_label_de6c(msg_look_at_another_hero);    // $AC03
    } while (confirm_dialog());    // $AC0A
    return set_view_palette(0);    // $AC12
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank06.asm sub $AC13
// $AC13 view_hero_detail_n4
// (body @ $AC18)

word view_hero_detail_n4(word arg1) {
    msgbox_de5c();    // $AC18
    draw_titled_de64(0xBA66, msg_data_on, mem_BA0A);    // $AC24
    if (officer_next4(arg1)) goto L_AC42;    // $AC2D
    show_msg_a7de(13);    // $AC38
    return delay_abortable(1);    // $AC41
L_AC42:
    set_view_palette(1);    // $AC43
    do {    // $AC47
        sub_8B5B(1);    // $AC48
        local11 = sub_8CAA(msg_view_who, arg1, officer_next4, 0x83C0);    // $AC5A
        if (!(sub_8CAA(msg_view_who, arg1, officer_next4, 0x83C0))) return set_view_palette(0);    // $AC5B
        draw_officer_info(local11);    // $AC65
        msgbox_de54();    // $AC69
        draw_label_de6c(msg_look_at_another_hero);    // $AC6F
    } while (confirm_dialog());    // $AC76
    return set_view_palette(0);    // $AC7E
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank06.asm sub $AC7F
// $AC7F view_hero_list_l0
// (body @ $AC84)

word view_hero_list_l0(word arg1) {
    map_focus = 0;    // $AC85
    if (view_list_screen(arg1, 0, deref_word)) goto L_ACA5;    // $AC91
    show_msg_a7de(11);    // $AC9C
L_ACA5:
    delay_abortable(1);    // $ACA1
    map_focus = arg1;    // $ACA6
    return arg1;    // $ACA9
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank06.asm sub $ACAA
// $ACAA view_hero_list_n2
// (body @ $ACAF)

word view_hero_list_n2(word arg1) {
    map_focus = 0;    // $ACB0
    if (view_list_screen(arg1, 0, officer_next2)) goto L_ACD0;    // $ACBC
    show_msg_a7de(12);    // $ACC7
L_ACD0:
    delay_abortable(1);    // $ACCC
    map_focus = arg1;    // $ACD1
    return arg1;    // $ACD4
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank06.asm sub $ACD5
// $ACD5 view_hero_list_n4
// (body @ $ACDA)

word view_hero_list_n4(word arg1) {
    map_focus = 0;    // $ACDB
    if (view_list_screen(arg1, 0, officer_next4)) goto L_ACFB;    // $ACE7
    show_msg_a7de(13);    // $ACF2
L_ACFB:
    delay_abortable(1);    // $ACF7
    map_focus = arg1;    // $ACFC
    return arg1;    // $ACFF
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank06.asm sub $AD00
// $AD00 cmd_view_other
// (body @ $AD05)

word cmd_view_other(word arg1) {
    local11 = arg1;    // $AD06
L_AD07:
    view_flag_c = 1;    // $AD08
    fade_out();    // $AD0B
    memmove(0xB65E, 0x79EE, 4);    // $AD15
    msgbox_de5c();    // $AD19
    draw_titled_de64(0xBA6B, msg_data_on, mem_BA0C);    // $AD25
    sub_87C6(local11);    // $AD2A
    msgbox_de54();    // $AD2E
    fade_in();    // $AD31
    memmove(palette_buf, cell_flags, 32);    // $AD3C
    draw_label_de6c(msg_view_otherprefectures);    // $AD43
    if (!(confirm_dialog())) return confirm_dialog();    // $AD4A
    msgbox_de54();    // $AD4E
    local11 = select_officer_grid(2, arg1, 0, 0);    // $AD60
    if (!(select_officer_grid(2, arg1, 0, 0))) return select_officer_grid(2, arg1, 0, 0);    // $AD61
    if (officers_same_sub3(local11, arg1)) goto L_AD86;    // $AD6B
    if (view_dirty) goto L_AD86;    // $AD71
    draw_label_de6c(0xBA87);    // $AD77
    if (!(confirm_dialog_de3a())) return confirm_dialog_de3a();    // $AD7E
    view_dirty = 1;    // $AD83
L_AD86:
    map_focus = local11;    // $AD87
    goto L_AD07;    // $AD8A
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank06.asm sub $AD8D
// $AD8D cmd_view_relations
// (body @ $AD92)

word cmd_view_relations(word arg1) {
    if (flag_recruit()) goto L_ADA0;    // $AD95
    if (count_officer_relations(arg1)) goto L_ADB5;    // $AD9D
L_ADA0:
    show_msg_a7de(14);    // $ADA8
    delay_abortable(1);    // $ADAD
    return 255;    // $ADB4
L_ADB5:
    msgbox_de5c();    // $ADB5
    draw_relations_overview(arg1);    // $ADB9
    return 255;    // $ADC0
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank06.asm sub $ADC1
// $ADC1 cmd_view_people
// (body @ $ADC6)

word cmd_view_people(word arg1) {
    map_focus = 0;    // $ADC7
    if (flag_recruit()) {    // $ADCD
    show_msg_a7de(15);    // $ADD8
    delay_abortable(1);    // $ADDD
    return 255;    // $ADE4
    }
L_ADE5:
    view_list_screen(arg1, 1, 0);    // $ADE8
    map_focus = arg1;    // $ADED
    return 255;    // $ADF3
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank06.asm sub $ADF4
// $ADF4 view_submenu_hero
// (body @ $ADF9)

word view_submenu_hero(word arg1) {
    msgbox_de5c();    // $ADF9
    draw_label_de6c(mem_B9D9);    // $ADFF
    msgbox_de54();    // $AE03
    local11 = select_officer_grid(2, arg1, 0, 0);    // $AE15
    if (!(select_officer_grid(2, arg1, 0, 0))) return (view_dirty ? 33 : 255);    // $AE16
    if (flag_recruit()) goto L_AE3D;    // $AE2B
    if (officers_same_sub3(local11, arg1)) goto L_AE5D;    // $AE34
    if (view_dirty) goto L_AE5D;    // $AE3A
L_AE3D:
    phi_ae40_0 = 0xBA97;    // $AE3D
L_AE40:
    draw_label_de6c(phi_ae40_0);    // $AE40
    if (!(confirm_dialog_de3a())) return (view_dirty ? 33 : 255);    // $AE47
    view_dirty = 1;    // $AE5A
L_AE5D:
    map_focus = local11;    // $AE5E
L_AE61:
    msgbox_de5c();    // $AE61
    draw_label_de6c(mem_B9D9);    // $AE67
    msgbox_de54();    // $AE6B
    draw_label_de6c(msg_look_at_what);    // $AE71
    local10 = list_select(13, 8, 1, 1);    // $AE84
    if ((!((list_select(13, 8, 1, 1) != 1)))) return (view_dirty ? 33 : 255);    // $AE88
    if ((local10 != 8)) goto L_AEDA;    // $AE9D
    msgbox_de54();    // $AEA0
    local11 = select_officer_grid(2, arg1, 0, 0);    // $AEB2
    if (!(select_officer_grid(2, arg1, 0, 0))) return (view_dirty ? 33 : 255);    // $AEB3
    if (officers_same_sub3(local11, arg1)) goto L_AE5D;    // $AECB
    if (view_dirty) goto L_AE5D;    // $AED1
    phi_ae40_0 = 0xBA99;    // $AED7
    goto L_AE40;    // $AED7
L_AEDA:
    (*(*(word*)((((local10 - 1) << 1) + dispatch_view_hero))))(local11);    // $AEE3
    local11 = map_focus;    // $AEE8
    goto L_AE61;    // $AEE9
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank06.asm sub $AEEC
// $AEEC view_submenu_prefecture
// (body @ $AEF1)

word view_submenu_prefecture(word arg1) {
    map_focus = arg1;    // $AEF2
L_AEF5:
    msgbox_de5c();    // $AEF5
    draw_label_de6c(mem_B9D7);    // $AEFB
    msgbox_de54();    // $AEFF
    local11 = list_select(13, 6, 1, 1);    // $AF11
    if ((!((list_select(13, 6, 1, 1) != 1)))) return 255;    // $AF15
    (*(*(word*)((((local11 - 1) << 1) + dispatch_view_pref))))(arg1);    // $AF25
    goto L_AEF5;    // $AF27
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank06.asm sub $AF2A
// $AF2A cmd_view
// (body @ $AF2F)

word cmd_view(word arg1) {
    view_dirty = 0;    // $AF30
    view_flag_c = 0;    // $AF34
    msgbox_de5c();    // $AF37
L_AF46:
    memmove(palette_buf, cell_flags, 32);    // $AF42
    msgbox_de5c();    // $AF46
    draw_label_de6c(msg_view);    // $AF4C
    msgbox_de54();    // $AF50
    draw_label_de6c(msg_look_at_what);    // $AF56
    local11 = list_select(12, 4, 1, 1);    // $AF69
    if (!((list_select(12, 4, 1, 1) == 1))) goto L_AFC0;    // $AF6D
    draw_label_de6c(0xBAAF);    // $AF73
    if (!(view_dirty)) goto L_AF96;    // $AF7A
    draw_label_de6c(msg_finished_viewing);    // $AF80
    if (!(confirm_dialog())) goto L_AF46;    // $AF87
    msgbox_de54();    // $AF8A
    map_focus = arg1;    // $AF8E
    phi_val_af99 = 32;    // $AF93
    goto L_AF99;    // $AF93
L_AF96:
    phi_val_af99 = 255;    // $AF96
L_AF99:
    local9 = phi_val_af99;    // $AF99
    if (flag_recruit()) goto L_AFAB;    // $AF9D
    if (view_flag_c) {    // $AFA3
    }
L_AFAB:
    sub_87C6(arg1);    // $AFA7
    if ((local9 == 255)) {    // $AFB0
    }
L_AFBE:
    show_msg_a7e3();    // $AFBA
    return local9;    // $AFBF
L_AFC0:
    local10 = (*(*(word*)((((local11 - 1) << 1) + dispatch_view_menu))))(arg1);    // $AFCB
    if ((local10 == 255)) goto L_AF46;    // $AFD1
    view_dirty = 1;    // $AFD5
    goto L_AF46;    // $AFD8
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank06.asm sub $AFDB
// $AFDB cmd_save_game
// (body @ $AFE0)

word cmd_save_game(void) {
    msgbox_de5c();    // $AFE0
    draw_label_de6c(msg_c3saved_data_will_be_erased);    // $AFE6
    *(word*)(fp - 5) = 1;    // $AFEB
    syscall_invoke_struct(3, 0, 1);    // $AFF0
    local11 = turn_counter;    // $AFF7
    *(byte*)(fp - 3) = scenario;    // $AFFB
    if (((save_sig_k != 75) || ((save_sig_o != 79) || ((save_sig_e != 69) || (save_sig_i != 73))))) {    // $B01F
    *(word*)(fp - 5) = 0;    // $B023
    }
L_B025:
    syscall_invoke_struct(3, 0, 5);    // $B028
    if (*(word*)(fp - 5)) {    // $B02E
    draw_titled_de64(msg_data_is_for_a_d, *(word*)((((*(byte*)(fp - 3) - 1) << 1) + 0xBAEE)), local11);    // $B040
    } else {
    }
L_B04E:
    draw_label_de6c(msg_currently_not_able_to_save);    // $B04A
    draw_label_de6c(msg_sure_you_want_to_save);    // $B051
    if (!(confirm_dialog())) return 255;    // $B058
    sub_B2B4();    // $B05F
    msgbox_de5c();    // $B062
    draw_label_de6c(msg_finished_saving_data_w);    // $B068
    return 255;    // $B06F
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank06.asm sub $B070
// $B070 cmd_set_speed
// (body @ $B075)

word cmd_set_speed(void) {
    msgbox_de5c();    // $B075
    draw_titled_de64(msg_hcurrent_state, delay_unit);    // $B07F
    draw_label_de6c_2(msg_fast_slow);    // $B086
    local11 = grid_select(10, 4, 23, 2, 0, 1);    // $B09C
    if ((!((grid_select(10, 4, 23, 2, 0, 1) != 1)))) return 255;    // $B0A0
    delay_unit = (local11 - 1);    // $B0A9
    return 255;    // $B0AF
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank06.asm sub $B0B0
// $B0B0 find_player_slot
// (body @ $B0B5)

word find_player_slot(word arg1) {
    local10 = ((unsigned)(((*(byte*)((arg1 + 3)) * 18) + 0x6005) - 0x6005) / (unsigned)18);    // $B0C6
    local9 = 0x7231;    // $B0CA
    local11 = 0;    // $B0CC
    do {    // $B0CD
        if ((!((*(byte*)(local9) != local10)))) return local11;    // $B0D1
        local9 = (local9 + 1);    // $B0D8
        local11 = (local11 + 1);    // $B0DB
    } while (((unsigned)local11 < (unsigned)7));    // $B0DF
    return 255;    // $B0E5
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank06.asm sub $B0E6
// $B0E6 release_officer
// (body @ $B0EB)

word release_officer(word arg1, word arg2) {
    if ((arg2->subordinate == arg1)) {    // $B0F1
    } else {
    }
L_B0F9:
    return set_officer_type(arg1, 5);    // $B0FE
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank06.asm sub $B0FF
// $B0FF release_prefecture_officers
// (body @ $B104)

word release_prefecture_officers(word arg1) {
    local10 = *(byte*)((arg1 + 3));    // $B107
    local9 = 0x6005;    // $B10B
    local11 = 255;    // $B10F
L_B110:
    if (!((((*(byte*)((local9 + 17)) & 63) == 6) || ((*(byte*)((local9 + 17)) & 63) == 7)))) goto L_B140;    // $B125
    if (!((*(byte*)((local9 + 3)) == local10))) goto L_B140;    // $B12D
L_B140:
    release_officer(local9, ((*(byte*)((local9 + 4)) * 24) + 0x733A));    // $B13C
    local9 = (local9 + 18);    // $B143
    local11 = (local11 - 1);    // $B146
    if (local11) goto L_B110;    // $B148
    return local11;    // $B14B
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank06.asm sub $B14C
// $B14C game_over_screen
// (body @ $B151)

word game_over_screen(void) {
    clear_nametable();    // $B151
    syscall_invoke_struct(8, 13, 8, 6, 4, 0xB456, 0xB46E, 243);    // $B162
    event_win_a = 22;    // $B168
    event_win_c = 15;    // $B16C
    event_win_d = 48;    // $B171
    draw_fmt_de18(1);    // $B175
    render_text(msg_koei_co_ltd);    // $B17C
    render_text(msg_made_in_japan);    // $B183
    syscall_invoke_struct(7, 7, 14, 1, 1, 254, 95);    // $B191
L_B198:
    fade_in();    // $B195
    goto L_B198;    // $B198
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank06.asm sub $B19B
// $B19B cmd_surrender
// (body @ $B1A0)

word cmd_surrender(word arg1) {
    msgbox_de5c();    // $B1A0
    draw_label_de6c(msg_do_you_really_want_toquit);    // $B1A6
    if (confirm_dialog()) {    // $B1AD
    dsel_b1c9 = flag_recruit();    // $B1C9
    local11 = (dsel_b1c9 ? recruit_flag : ((*(byte*)((arg1->subordinate + 3)) * 18) + 0x6005));    // $B1C9
    release_prefecture_officers(local11);    // $B1CB
    local10 = find_player_slot(local11);    // $B1D4
    if ((local10 != 255)) {    // $B1DA
    player_slots[local10] = 255;    // $B1E6
    }
L_B1E7:
    if (slots7231_any_active()) {    // $B1EA
    msgbox_de5c();    // $B1ED
    draw_titled_de64(msg_the_game_is_overfor_w, load_char_record(local11));    // $B1F9
    return 37;    // $B1FF
    }
L_B200:
    msgbox_de5c();    // $B200
    draw_titled_de64(msg_watch_computer_play);    // $B206
    if (confirm_dialog()) goto L_B22F;    // $B20D
    fade_out();    // $B210
    clear_nametable();    // $B213
    render_text(msg_thanks_for_playing);    // $B219
    audio_reset();    // $B21D
    fade_in();    // $B220
    wait_frames_x9(20);    // $B225
    fade_out();    // $B229
L_B22F:
    game_over_screen();    // $B22C
    return 37;    // $B231
    }
L_B232:
    return 255;    // $B235
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank06.asm sub $B236
// $B236 draw_army_totals
// (body @ $B23B)

word draw_army_totals(void) {
    syscall_invoke_struct(7, 2, 10, 9, 10, 0, 0);    // $B242
    render_text(0xBCA5);    // $B249
    return draw_format(0xBAD7, mem_BAC2, mem_BAC4, mem_BAC6);    // $B25D
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank06.asm sub $B25E
// $B25E cmd_fight_menu
// (body @ $B263)

word cmd_fight_menu(word arg1) {
    do {    // $B263
        draw_army_totals();    // $B263
        msgbox_de5c();    // $B266
        draw_label_de6c(msg_other);    // $B26C
        draw_label_de6c(msg_select_which);    // $B273
        local11 = grid_select(3, 2, 10, 0, 1, 3);    // $B288
        if ((grid_select(3, 2, 10, 0, 1, 3) == 1)) {    // $B28C
        show_msg_a7e3();    // $B296
        return 255;    // $B29D
        }
L_B29E:
        local10 = (*(*(word*)((((local11 - 1) << 1) + dispatch_fight))))(arg1);    // $B2A9
    } while ((local10 == 255));    // $B2AF
    return local10;    // $B2B3
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank06.asm sub $B357
// $B357 sum_list_men
// (body @ $B35C)

word sum_list_men(word arg1, word arg2, word arg3) {
    local10 = 0;    // $B35D
    phi_val_b370 = arg3;    // $B35F
    while (local11) {    // $B370
        local10 = (local10 + *(byte*)((*(word*)(arg2) + 16)));    // $B36A
        arg2 = (arg2 + 2);    // $B36D
        phi_val_b370 = (local11 - 1);    // $B36F
        local11 = phi_val_b370;    // $B370
    }
    return local10;    // $B376
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank06.asm sub $B377
// $B377 absorb_prefecture
// (body @ $B37C)

word absorb_prefecture(word arg1, word arg2) {
    local11 = 0x7947;    // $B37F
    local6 = build_officer_list(arg1, local11, officer_next4);    // $B389
    local6 = (local6 - sub_9337(local11));    // $B392
    local5 = local6;    // $B394
    while (*(word*)(local11)) {    // $B3A4
        list_relink_u4_i0(arg1, arg1, *(word*)(local11));    // $B39D
        local11 = (local11 + 2);    // $B3A3
    }
    local5 = local6;    // $B3AA
    local11 = 0x7947;    // $B3AE
    arg1->subordinate = arg2;    // $B3B4
    *(word*)(((sub_C169(((unsigned)(arg2 - 0x6005) / (unsigned)18)) << 1) + 0x7243)) = 0;    // $B3C9
    local8 = sum_list_men(arg2, local11, local6);    // $B3D1
    if (local5) {    // $B3D3
    local5 = (local5 - 1);    // $B3D8
    }
L_B3D9:
    local7 = ((rand_mod(21) + ((unsigned)arg2->field_14 / (unsigned)10)) + 260);    // $B3EA
    local10 = muldiv((local5 * 5), local7, 100);    // $B3F6
    local7 = ((rand_mod(21) + ((unsigned)arg2->field_14 / (unsigned)10)) + 260);    // $B408
    local9 = muldiv((((unsigned)local8 >> 1) + 10), local7, 100);    // $B415
    add_word_clamped((arg1 + 6), local10, 0x270F);    // $B41D
    add_word_clamped((arg1 + 8), local9, 0x270F);    // $B428
    if (local8) {    // $B42D
    *(byte*)((arg1 + 19)) = 15;    // $B435
    } else {
    *(byte*)((arg1 + 19)) = 0;    // $B443
    }
L_B449:
    *(byte*)((arg1 + 20)) = 0;    // $B449
    return 0;    // $B44A
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank06.asm sub $B44B
// $B44B launch_attack_neighbor
// (body @ $B450)

word launch_attack_neighbor(word arg1) {
    *(word*)(fp - 76) = ((*(byte*)((arg1 + 4)) * 24) + 0x733A);    // $B45A
    *(word*)(fp - 74) = *(word*)(fp - 76);    // $B45E
    local11 = build_officer_list(*(word*)(fp - 76), (fp - 72), officer_next4);    // $B46D
    local11 = (local11 - sub_9337((fp - 72)));    // $B479
    *(word*)(fp - 78) = muldiv(sum_list_men(arg1, (fp - 72), local11), ((rand_mod(6) + ((unsigned)arg1->field_14 / (unsigned)30)) + 85), 100);    // $B49C
    *(word*)(fp - 78) = ((rand_mod(6) + *(word*)(fp - 78)) + 20);    // $B4A8
    return sub_9102(*(word*)(fp - 76), *(word*)(fp - 74), (fp - 72), local11, *(word*)(fp - 78));    // $B4B9
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank06.asm sub $B4BA
// $B4BA cmd_war
// (body @ $B4BF)

word cmd_war(word arg1) {
    local11 = ((*(byte*)((arg1 + 4)) * 24) + 0x733A);    // $B4C9
    msgbox_de5c();    // $B4CA
    draw_label_de6c(msg_settle);    // $B4D0
    if (*(word*)((local11 + 22))) {    // $B4D8
    if ((*(byte*)((*(word*)((local11 + 22)) + 17)) & 63)) goto L_B4F8;    // $B4E5
    show_msg_a7de(3);    // $B4F0
    return 255;    // $B4F7
    }
L_B4F8:
    if (*(word*)((local11 + 22))) {    // $B4FC
    if (((unsigned)*(byte*)((local11 + 18)) >= (unsigned)40)) {    // $B506
    draw_label_de6c(msg_this_prefecture_already_hasa_ruler);    // $B50C
    return 255;    // $B513
    }
    }
L_B514:
    draw_label_de6c(msg_settle_in_this_prefecture);    // $B517
    if (confirm_dialog()) goto L_B530;    // $B51E
    show_msg_a7e3();    // $B528
    return 255;    // $B52F
L_B530:
    add_byte_clamped((sub_C169(((unsigned)(arg1 - 0x6005) / (unsigned)18)) + 0x726F), 50, 100);    // $B546
    if (*(word*)((local11 + 22))) goto L_B55A;    // $B54E
    absorb_prefecture(local11, arg1);    // $B553
    goto L_B567;    // $B557
L_B55A:
    map_focus = 0;    // $B55B
    launch_attack_neighbor(arg1);    // $B55F
    pending_event = 1;    // $B564
L_B567:
    return 9;    // $B568
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank06.asm sub $B569
// $B569 cmd_rest
// (body @ $B56E)

word cmd_rest(word arg1) {
    msgbox_de5c();    // $B56E
    draw_label_de6c(msg_are_you_sure);    // $B574
    if (confirm_dialog()) goto L_B58D;    // $B57B
    show_msg_a7e3();    // $B585
    return 255;    // $B58C
L_B58D:
    local9 = ((*(byte*)((arg1 + 4)) * 24) + 0x733A);    // $B597
    local8 = 0x7947;    // $B59B
    local10 = build_officer_list(local9, local8, officer_next4);    // $B5A5
    local10 = (local10 - sub_9337(local8));    // $B5AE
    phi_val_b5c6 = 0;    // $B5B0
    while (((unsigned)local11 < (unsigned)local10)) {    // $B5C6
        add_byte_clamped((*(word*)(local8) + 5), 10, *(byte*)((*(word*)(local8) + 6)));    // $B5BD
        local8 = (local8 + 2);    // $B5C3
        phi_val_b5c6 = (local11 + 1);    // $B5C5
        local11 = phi_val_b5c6;    // $B5C6
    }
    draw_label_de6c(msg_everyone_is_well_rested);    // $B5D0
    return 29;    // $B5D6
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank06.asm sub $B5D7
// $B5D7 view_from_battle
// (body @ $B5DC)

word view_from_battle(word arg1) {
    suppress_recruit_flag = 1;    // $B5DD
    local10 = ((*(byte*)((arg1 + 4)) * 24) + 0x733A);    // $B5EA
    local11 = cmd_view(local10);    // $B5F0
    suppress_recruit_flag = 0;    // $B5F2
    if ((local11 != 255)) goto L_B608;    // $B5FA
    if (!(view_flag_c)) goto L_B608;    // $B600
L_B608:
    sub_88D6(local10);    // $B604
    return local11;    // $B609
}
