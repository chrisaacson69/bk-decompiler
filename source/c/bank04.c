// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank04.asm sub $A003
// $A003 cmd_dispatch
// (body @ $A008)

word cmd_dispatch(void) {
    if ((!(((unsigned)cur_command >= (unsigned)3)))) return (*(*(word*)(((cur_command << 1) + dispatch_cmd))))(cur_prefecture);    // $A00D
    return (*(*(word*)(((cur_command << 1) + dispatch_cmd))))(cur_prefecture);    // $A01F
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank04.asm sub $A020
// $A020 build_neighbor_officer_list
// (body @ $A025)

word build_neighbor_officer_list(word arg1, word arg2, word arg3) {
    local9 = 0;    // $A026
    phi_val_a059 = 0;    // $A028
    while (((unsigned)local10 < (unsigned)11)) {    // $A059
        if ((*(byte*)((local10 + 0x7238)) != 255)) {    // $A035
        local11 = ((*(byte*)((local10 + 0x7238)) * 18) + 0x6005);    // $A045
        if ((*(arg3))(arg2, local11)) {    // $A04B
        *(word*)(arg1) = local11;    // $A050
        arg1 = (arg1 + 2);    // $A053
        local9 = (local9 + 1);    // $A056
        }
        }
L_A057:
        phi_val_a059 = (local10 + 1);    // $A058
        local10 = phi_val_a059;    // $A059
    }
    return local9;    // $A061
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank04.asm sub $A062
// $A062 select_officer_portrait
// (body @ $A067)

word select_officer_portrait(word arg1, word arg2, word arg3, word arg4) {
    local11 = 0x7947;    // $A06A
    local9 = build_neighbor_officer_list(local11, arg2, arg3);    // $A072
    local8 = alloc_sprite_vram(0x02A0);    // $A081
    local7 = alloc_sprite_vram(168);    // $A090
    local6 = alloc_sprite_vram(168);    // $A09F
    syscall_invoke_struct(24, 2, 3, 28, 24, 0, local8, 1);    // $A0AB
    syscall_invoke_struct(24, 2, 21, 28, 6, local7, local6, 1);    // $A0BA
    fade_out();    // $A0BE
    syscall_invoke_struct(1, 1, 1);    // $A0C4
    syscall_invoke_struct(6, 0, 139, 222);    // $A0D0
    (*(arg4))(local11, local9);    // $A0D7
    syscall_invoke_struct(8, 2, 21, 28, 6, local7, local6, 1);    // $A0E3
    set_sprite_vram_ptr(local7);    // $A0EF
    msgbox_de54();    // $A0F3
    fade_in();    // $A0F6
    draw_label_de6c(arg1);    // $A0FA
    local10 = grid_select(local9, 3, 5, 14, 3, 5);    // $A10F
    fade_out();    // $A110
    syscall_invoke_struct(1, 0, 1);    // $A116
    syscall_invoke_struct(8, 2, 3, 28, 24, 0, local8, 1);    // $A124
    set_sprite_vram_ptr(local8);    // $A130
    fade_in();    // $A134
    if (((local10 == 1))) return 0;    // $A13B
    return *(word*)((((local10 - 1) << 1) + local11));    // $A146
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank04.asm sub $A147
// $A147 can_invite_officer
// (body @ $A14C)

word can_invite_officer(word arg1, word arg2) {
    *(word*)(fp - 74) = ((*(byte*)((arg1 + 4)) * 24) + 0x733A);    // $A156
    if ((!((!(((*(byte*)((arg2 + 17)) & 63) != 3)) || (arg1 == arg2))))) return 0;    // $A167
    if (is_recruitable(arg2)) {    // $A171
    recruit_flag = arg2;    // $A175
    *(word*)(fp - 76) = build_officer_list(((*(byte*)((arg2 + 4)) * 24) + 0x733A), (fp - 72), officer_next4);    // $A18E
    *(word*)(fp - 76) = (*(word*)(fp - 76) - sub_9337((fp - 72)));    // $A19C
    recruit_flag = 0;    // $A19F
    } else {
    *(word*)(fp - 76) = list_count(((*(byte*)((arg2 + 4)) * 24) + 0x733A));    // $A1B4
    }
L_A1B6:
    if (!(((unsigned)(siege_defender + *(word*)(fp - 76)) <= (unsigned)(call_in_bank(2, 240, cmd_dispatch, *(word*)(fp - 74)) * 5)))) goto L_A1E3;    // $A1CE
    if (!(((unsigned)count_officers_in_city(arg2) <= (unsigned)1))) goto L_A1E3;    // $A1D8
    if (sub_matches_player2(arg2)) {    // $A1E0
L_A1E3:
    phi_ret_a1e8 = 0;    // $A1E4
    } else {
    phi_ret_a1e8 = 1;    // $A1E7
    }
L_A1E8:
    return phi_ret_a1e8;    // $A1E8
    }
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank04.asm sub $A1E9
// $A1E9 draw_invite_list
// (body @ $A1EE)

word draw_invite_list(word arg1, word arg2) {
    clear_status_line();    // $A1EE
    *(word*)(fp - 76) = 4;    // $A1F2
    *(word*)(fp - 78) = 5;    // $A1F5
    render_text(msg_heroes);    // $A1FA
    if (((unsigned)arg2 > (unsigned)5)) {    // $A201
    }
L_A20B:
    render_text(msg_heroes_b7db);    // $A207
    *(word*)(fp - 74) = 0;    // $A20C
    *(word*)(fp - 80) = 0;    // $A20E
    while (((unsigned)*(word*)(fp - 74) < (unsigned)arg2)) {    // $A2AE
        *(word*)(fp - 84) = ((*(byte*)((*(word*)(arg1) + 4)) * 24) + 0x733A);    // $A21E
        if (is_recruitable(*(word*)(arg1))) goto L_A235;    // $A227
        *(word*)(fp - 82) = list_count(*(word*)(fp - 84));    // $A230
        goto L_A25B;    // $A232
L_A235:
        recruit_flag = *(word*)(arg1);    // $A237
        *(word*)(fp - 82) = build_officer_list(*(word*)(fp - 84), (fp - 72), officer_next4);    // $A247
        *(word*)(fp - 82) = (*(word*)(fp - 82) - sub_9337((fp - 72)));    // $A255
        recruit_flag = 0;    // $A258
L_A25B:
        draw_char_tiles(*(word*)(fp - 76), *(word*)(fp - 78), ((*(word*)(fp - 80) & 1) ? 2 : 0), *(word*)(arg1));    // $A26F
        set_cursor_clamped((*(word*)(fp - 76) + 9), *(word*)(fp - 78));    // $A279
        draw_format_2x(0xB7EA, *(word*)(fp - 82));    // $A282
        *(word*)(fp - 78) = (*(word*)(fp - 78) + 3);    // $A28B
        if (((unsigned)*(word*)(fp - 78) > (unsigned)18)) {    // $A292
        *(word*)(fp - 80) = 1;    // $A296
        *(word*)(fp - 76) = 18;    // $A29A
        *(word*)(fp - 78) = 5;    // $A29D
        }
L_A29F:
        arg1 = (arg1 + 2);    // $A2A1
        *(word*)(fp - 74) = (*(word*)(fp - 74) + 1);    // $A2A5
        *(word*)(fp - 80) = (*(word*)(fp - 80) + 1);    // $A2AB
    }
    return render_text_2x(0xB7EE);    // $A2BC
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank04.asm sub $A2BD
// $A2BD can_treaty_with
// (body @ $A2C2)

word can_treaty_with(word arg1, word arg2) {
    return (((*(byte*)((arg2 + 17)) & 63) == 3) && ((arg1 != arg2) && !(is_recruitable(arg2))));    // $A2E1
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank04.asm sub $A2E2
// $A2E2 count_active_neighbors
// (body @ $A2E7)

word count_active_neighbors(void) {
    local10 = 0;    // $A2E8
    local11 = 0;    // $A2EA
    do {    // $A2EB
        if ((*(byte*)((local11 + 0x7238)) != 255)) {    // $A2F5
        local10 = (local10 + 1);    // $A2FA
        }
L_A2FB:
        local11 = (local11 + 1);    // $A2FD
    } while (((unsigned)local11 < (unsigned)11));    // $A301
    return local10;    // $A305
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank04.asm sub $A306
// $A306 resolve_invite_prefecture
// (body @ $A30B)

word resolve_invite_prefecture(word arg1, word arg2) {
    *(word*)(fp - 28) = ((*(byte*)((arg2 + 4)) * 24) + 0x733A);    // $A315
    local11 = arg1->subordinate;    // $A31B
    local0 = best_stat_index(arg2);    // $A321
    local9 = get_char_stat(arg2, local0);    // $A328
    local8 = get_char_stat(local11, local0);    // $A32F
    local7 = sub_E3BF((*(word*)((local11 + 14)) + 400));    // $A33B
    local6 = (get_char_field23(arg2) << 3);    // $A343
    if (is_recruitable(arg2)) {    // $A349
    } else {
    }
L_A35A:
    sub_word_saturating(&local6, (sub_9934(*(word*)(fp - 28)) * 10));    // $A35E
    local5 = sub_E3BF((local6 + 400));    // $A36B
    if (((unsigned)(muldiv(local8, local7, local5) + 3) < (unsigned)(rand_mod(7) + local9))) {    // $A37E
    cell_flags = 11;    // $A382
    return 0;    // $A386
    }
L_A387:
    if (is_recruitable(arg2)) {    // $A38C
    recruit_flag = arg2;    // $A390
    local1 = build_officer_list(*(word*)(fp - 28), officer_list_buf, officer_next4);    // $A39F
    local1 = (local1 - sub_9337(officer_list_buf));    // $A3AA
    recruit_flag = 0;    // $A3AC
    } else {
    local1 = build_officer_list(*(word*)(fp - 28), officer_list_buf, deref_word);    // $A3BE
    }
L_A3BF:
    local4 = (((rand_mod(3) + 3) * local1) * 50);    // $A3CA
    msgbox_de5c();    // $A3CB
    sub_DD7F((fp - 60), load_char_record(arg1->subordinate));    // $A3DC
    draw_titled_de64(msg_brother_requests_gold_travellingexpenses, (fp - 60), load_char_record(arg2), local4);    // $A3EE
    if (confirm_dialog()) {    // $A3F5
    if (!(((unsigned)arg1->gold < (unsigned)local4))) goto L_A412;    // $A3FD
    show_msg_a7de(0);    // $A408
    cell_flags = 11;    // $A40D
    return 0;    // $A411
L_A412:
    local3 = list_sum_field16(arg1);    // $A417
    sub_word_saturating((arg1 + 6), local4);    // $A41C
    local10 = 0x7947;    // $A423
    *(word*)(fp - 26) = sub_C169(((unsigned)(arg2 - 0x6005) / (unsigned)18));    // $A431
    phi_val_a4bc = 0;    // $A434
    } else {
    cell_flags = 11;    // $A438
    return 0;    // $A43C
L_A43D:
    *(word*)(fp - 62) = *(word*)(local10);    // $A43F
    if (!(((*(byte*)((*(word*)(fp - 62) + 17)) & 63) == 3))) goto L_A464;    // $A44B
    set_officer_type(*(word*)(local10), 5);    // $A452
    goto L_A478;    // $A461
L_A464:
L_A478:
    *(byte*)((*(word*)(local10) + 13)) = ((rand_mod(11) + 40) - ((unsigned)*(byte*)((*(word*)(local10) + 13)) / (unsigned)12));    // $A478
    if (!(is_recruitable(*(word*)(local10)))) goto L_A490;    // $A480
    list_relink_u4_i0(*(word*)(fp - 28), arg1, *(word*)(local10));    // $A489
    goto L_A49A;    // $A48D
L_A490:
L_A49A:
    list_relink_u0_i0(*(word*)(fp - 28), arg1, *(word*)(local10));    // $A496
    *(byte*)((*(word*)(local10) + 4)) = ((unsigned)(arg1 - 0x733A) / (unsigned)24);    // $A4A6
    *(byte*)((*(word*)(local10) + 3)) = ((unsigned)(arg1->subordinate - 0x6005) / (unsigned)18);    // $A4B6
    local10 = (local10 + 2);    // $A4B9
    phi_val_a4bc = (local2 + 1);    // $A4BB
    }
L_A4BC:
    local2 = phi_val_a4bc;    // $A4BC
    if (((unsigned)local2 < (unsigned)local1)) goto L_A43D;    // $A4C0
    *(byte*)((*(word*)(fp - 26) + 0x7238)) = 255;    // $A4CD
    *(byte*)((*(word*)(fp - 26) + 0x726F)) = 0;    // $A4D6
    *(word*)((*(word*)(fp - 28) + 6)) = 0;    // $A4DC
    *(word*)((*(word*)(fp - 28) + 8)) = 0;    // $A4E2
    *(word*)((*(word*)(fp - 28) + 10)) = 0;    // $A4E8
    *(word*)((*(word*)(fp - 28) + 12)) = 0;    // $A4EE
    *(byte*)((*(byte*)((arg2 + 4)) + 0x7290)) = 0;    // $A4F8
    *(word*)(((*(word*)(fp - 26) << 1) + 0x7243)) = 0;    // $A502
    *(word*)(((*(word*)(fp - 26) << 1) + 0x7259)) = 0;    // $A50C
    local2 = 0;    // $A50E
    do {    // $A50F
        *(byte*)((((*(word*)(fp - 26) * 11) + local2) + 0x72C1)) = 0;    // $A51B
        *(byte*)((((local2 * 11) + *(word*)(fp - 26)) + 0x72C1)) = 0;    // $A528
        local2 = (local2 + 1);    // $A52B
    } while (((unsigned)local2 < (unsigned)11));    // $A52F
    if (local3) goto L_A54C;    // $A533
    if (((unsigned)list_sum_field16(arg1) > (unsigned)0)) {    // $A53D
    *(byte*)((arg1 + 19)) = 15;    // $A545
    *(byte*)((arg1 + 20)) = 15;    // $A54B
    }
L_A54C:
    return 1;    // $A54D
    }
    }
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank04.asm sub $A54E
// $A54E negotiate_invite
// (body @ $A553)

word negotiate_invite(word arg1, word arg2, word arg3) {
    local11 = (is_recruitable(arg2) ? 0 : ((*(byte*)((arg2 + 4)) * 24) + 0x733A));    // $A569
    msgbox_de54();    // $A56A
    local10 = ((200 - *(byte*)((arg3 + 9))) << 1);    // $A577
    if (((unsigned)arg1->gold < (unsigned)local10)) {    // $A57D
    msgbox_de54();    // $A580
    show_msg_a7de(0);    // $A58B
    return 0;    // $A590
    }
L_A591:
    draw_titled_de64(msg_d_gold_is_necessary, local10);    // $A595
    if (confirm_dialog_de3a()) goto L_A5AC;    // $A59C
    show_msg_a7e3();    // $A5A6
    return 0;    // $A5AB
L_A5AC:
    sub_word_saturating((arg1 + 6), local10);    // $A5B0
    if (local11) {    // $A5B5
    }
L_A5C3:
    add_word_clamped((local11 + 6), local10, 0x270F);    // $A5BF
    if (((unsigned)(((difficulty + 1) * get_char_field23(arg2)) + arg2->field_14) >= (unsigned)*(word*)((arg1->subordinate + 14)))) {    // $A5DE
    cell_flags = 11;    // $A5E2
    return 0;    // $A5E6
    }
L_A5E7:
    return resolve_invite_prefecture(arg1, arg2, arg3);    // $A5EE
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank04.asm sub $A5EF
// $A5EF cmd_invite_lair
// (body @ $A5F4)

word cmd_invite_lair(word arg1) {
    cell_flags = 255;    // $A5F7
    msgbox_de5c();    // $A5FA
    draw_label_de6c(msg_invite_to_lair);    // $A600
    msgbox_de54();    // $A604
    if (((unsigned)count_active_neighbors() <= (unsigned)1)) {    // $A60C
    show_msg_a7de(26);    // $A618
    return 255;    // $A61F
    }
L_A620:
    if (((unsigned)arg1->gold < (unsigned)200)) {    // $A627
    msgbox_de54();    // $A62A
    show_msg_a7de(0);    // $A635
    return 255;    // $A63C
    }
L_A63D:
    local9 = ((*(byte*)((sub_C169(((unsigned)(arg1->subordinate - 0x6005) / (unsigned)18)) + 0x7238)) * 18) + 0x6005);    // $A659
    if (build_neighbor_officer_list(officer_list_buf, local9, can_invite_officer)) goto L_A679;    // $A665
    show_msg_a7de(27);    // $A671
    return 255;    // $A678
L_A679:
    msgbox_de54();    // $A679
    local10 = select_officer_portrait(msg_invite_who_to_the_lair, local9, can_invite_officer, draw_invite_list);    // $A68A
    if (select_officer_portrait(msg_invite_who_to_the_lair, local9, can_invite_officer, draw_invite_list)) goto L_A69D;    // $A68B
    show_msg_a7e3();    // $A695
    return 255;    // $A69C
L_A69D:
    local8 = ((*(byte*)((local10 + 4)) * 24) + 0x733A);    // $A6A7
    sub_8B5B(1);    // $A6A9
    do {    // $A6AD
        msgbox_de54();    // $A6AD
        local11 = sub_8CAA(msg_send_who_as_a_messenger, arg1, deref_word, 0x83C0);    // $A6BE
        if (sub_8CAA(msg_send_who_as_a_messenger, arg1, deref_word, 0x83C0)) goto L_A6D6;    // $A6BF
        sub_8B5B(0);    // $A6C3
        show_msg_a7e3();    // $A6CE
        return 255;    // $A6D5
L_A6D6:
    } while (!(recruit_officer_ui(local11, 11)));    // $A6E3
    sub_8B5B(0);    // $A6E7
    sub_DD7F(&local0, load_char_record(local10));    // $A6F5
    if (negotiate_invite(arg1, local10, local11)) {    // $A700
    msgbox_de5c();    // $A703
    draw_titled_de64(msg_s_has_acceptedour_invitation, &local0);    // $A70D
    *(byte*)((local8 + 18)) = 0;    // $A716
    reorg_officer_subs(local8);    // $A71F
    sub_8C51(local11, 11);    // $A725
    } else {
    if (((cell_flags == 255))) return 255;    // $A733
    msgbox_de5c();    // $A73A
    draw_titled_de64(msg_s_has_refusedour_invitation, &local0);    // $A744
    }
L_A754:
    sub_8C16((local11 + 9), (local11 + 12), 23);    // $A750
    sub_8C89(local11, 11);    // $A756
    return 11;    // $A75B
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank04.asm sub $A75C
// $A75C cmd_ally
// (body @ $A761)

word cmd_ally(word arg1) {
    msgbox_de5c();    // $A761
    if (((*(byte*)((arg1->subordinate + 17)) & 63) == 3)) goto L_A784;    // $A770
    show_msg_a7de(25);    // $A77C
    return 255;    // $A783
L_A784:
    draw_label_de6c(msg_do_which);    // $A787
    local11 = list_select(5, 2, 1, 1);    // $A79A
    if ((list_select(5, 2, 1, 1) == 1)) {    // $A79E
    show_msg_a7e3();    // $A7A8
    return 255;    // $A7AF
    }
L_A7B0:
    if ((local11 == 1)) {    // $A7B3
    phi_val_a7d1 = cmd_treaty(arg1);    // $A7BB
    } else {
    if ((local11 != 2)) goto L_A7D2;    // $A7C1
    siege_defender = list_count(arg1);    // $A7C9
    phi_val_a7d1 = cmd_invite_lair(arg1);    // $A7CD
    }
L_A7D1:
    local10 = phi_val_a7d1;    // $A7D1
L_A7D2:
    recruit_flag = 0;    // $A7D3
    return local10;    // $A7D7
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank04.asm sub $A7D8
// $A7D8 draw_ally_list
// (body @ $A7DD)

word draw_ally_list(word arg1, word arg2) {
    clear_status_line();    // $A7DD
    local10 = 4;    // $A7E1
    local9 = 5;    // $A7E3
    render_text(msg_terr);    // $A7E7
    if (((unsigned)arg2 > (unsigned)5)) {    // $A7EE
    }
L_A7F8:
    render_text(msg_terr_b8d3);    // $A7F4
    local11 = 0;    // $A7F9
    local8 = 0;    // $A7FA
    while (((unsigned)local11 < (unsigned)arg2)) {    // $A867
        draw_char_tiles(local10, local9, ((local8 & 1) ? 2 : 0), *(word*)(arg1));    // $A80F
        if (is_recruitable(*(word*)(arg1))) goto L_A849;    // $A81A
        local7 = (sub_C169(((unsigned)(*(word*)(arg1) - 0x6005) / (unsigned)18)) + 1);    // $A82C
L_A849:
        syscall_invoke_struct(8, (local10 + 10), (local9 + 1), 1, 1, (local7 + 0xA3BC), (local7 + 0xA3CA), 243);    // $A845
        local9 = (local9 + 3);    // $A84D
        if (((unsigned)local9 > (unsigned)18)) {    // $A852
        local8 = 1;    // $A856
        local10 = 18;    // $A859
        local9 = 5;    // $A85B
        }
L_A85C:
        arg1 = (arg1 + 2);    // $A85E
        local11 = (local11 + 1);    // $A861
        local8 = (local8 + 1);    // $A865
    }
    return render_text_2x(0xB8E0);    // $A874
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank04.asm sub $A875
// $A875 get_relation
// (body @ $A87A)

word get_relation(word arg1, word arg2) {
    return *(byte*)((((sub_C169(((unsigned)(((*(byte*)((arg1->subordinate + 3)) * 18) + 0x6005) - 0x6005) / (unsigned)18)) * 11) + sub_C169(((unsigned)(((*(byte*)((arg2->subordinate + 3)) * 18) + 0x6005) - 0x6005) / (unsigned)18))) + 0x72C1));    // $A8B6
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank04.asm sub $A8B7
// $A8B7 has_no_relation
// (body @ $A8BC)

word has_no_relation(word arg1, word arg2) {
    if (!(!(get_relation(arg1, arg2)))) return 0;    // $A8C2
    return 1;    // $A8C8
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank04.asm sub $A8C9
// $A8C9 cmd_treaty
// (body @ $A8CE)

word cmd_treaty(word arg1) {
    msgbox_de5c();    // $A8CE
    draw_label_de6c(msg_treaty);    // $A8D4
    if (sub_is_type3(arg1)) goto L_A8F1;    // $A8DD
    show_msg_a7de(28);    // $A8E9
    return 255;    // $A8F0
L_A8F1:
    if (((unsigned)arg1->gold < (unsigned)100)) {    // $A8F7
    show_msg_a7de(0);    // $A902
    return 255;    // $A909
    }
L_A90A:
    local9 = ((*(byte*)((arg1->subordinate + 3)) * 18) + 0x6005);    // $A917
    if (build_neighbor_officer_list(officer_list_buf, local9, can_treaty_with)) goto L_A937;    // $A923
    show_msg_a7de(42);    // $A92F
    return 255;    // $A936
L_A937:
    local8 = select_officer_portrait(msg_ally_with_who, local9, can_treaty_with, draw_ally_list);    // $A945
    if (select_officer_portrait(msg_ally_with_who, local9, can_treaty_with, draw_ally_list)) goto L_A958;    // $A946
    show_msg_a7e3();    // $A950
    return 255;    // $A957
L_A958:
    local11 = ((*(byte*)((local8 + 4)) * 24) + 0x733A);    // $A962
    if ((get_relation(arg1, local11) == 3)) {    // $A96B
    msgbox_de54();    // $A96E
    draw_label_de6c(msg_such_an_alliance_ismeaningless);    // $A974
    return 255;    // $A97B
    }
L_A97C:
    if (has_no_relation(arg1, local11)) goto L_A999;    // $A982
    msgbox_de54();    // $A985
    draw_label_de6c(msg_extend_alliance);    // $A98B
    if (!(confirm_dialog())) return 255;    // $A992
    sub_8B5B(1);    // $A99A
    do {    // $A99E
        msgbox_de54();    // $A99E
        local10 = sub_8CAA(msg_send_who_as_a_messenger_b930, arg1, deref_word, 0x83C0);    // $A9AF
        if (sub_8CAA(msg_send_who_as_a_messenger_b930, arg1, deref_word, 0x83C0)) goto L_A9C7;    // $A9B0
        sub_8B5B(0);    // $A9B4
        show_msg_a7e3();    // $A9BF
        return 255;    // $A9C6
L_A9C7:
    } while (!(recruit_officer_ui(local10, 10)));    // $A9D4
    sub_8B5B(0);    // $A9D8
    local7 = (200 - *(byte*)((local10 + 9)));    // $A9E5
    msgbox_de54();    // $A9E6
    draw_titled_de64(msg_it_costs_gold, local7);    // $A9ED
    if (((unsigned)arg1->gold < (unsigned)local7)) {    // $A9F6
    show_msg_a7de(0);    // $AA01
    return 255;    // $AA08
    }
L_AA09:
    if (confirm_dialog_de3a()) goto L_AA1E;    // $AA0C
    show_msg_a7e3();    // $AA16
    return 255;    // $AA1D
L_AA1E:
    add_word_clamped((local11 + 6), local7, 0x270F);    // $AA25
    sub_word_saturating((arg1 + 6), local7);    // $AA2D
    *(byte*)(fp - 11) = sub_C169(((unsigned)(local9 - 0x6005) / (unsigned)18));    // $AA3E
    *(byte*)&local6 = sub_C169(((unsigned)(local8 - 0x6005) / (unsigned)18));    // $AA4E
    sub_DD7F((fp - 28), load_char_record(arg1->subordinate));    // $AA5F
    sub_DD7F((fp - 44), load_char_record(*(word*)((local11 + 22))));    // $AA71
    if (resolve_unit_attack(*(byte*)(fp - 11), *(byte*)&local6, local10, local7)) {    // $AA8A
    msgbox_de54();    // $AA8D
    draw_titled_de64(msg_s_has_agreedto_ally_with, (fp - 44));    // $AA97
    *(byte*)((((*(byte*)(fp - 11) * 11) + *(byte*)&local6) + 0x72C1)) = 3;    // $AAAC
    *(byte*)((((*(byte*)&local6 * 11) + *(byte*)(fp - 11)) + 0x72C1)) = 3;    // $AABE
    sub_8C51(local10, 10);    // $AAC1
    } else {
    msgbox_de54();    // $AAC8
    draw_titled_de64(msg_brother_negotiations_havebroken_down, (fp - 28));    // $AAD2
    }
L_AAE2:
    sub_8C16((local10 + 9), (local10 + 12), 18);    // $AADE
    sub_8C89(local10, 10);    // $AAE4
    return 10;    // $AAE9
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank04.asm sub $AAEA
// $AAEA count_same_liege
// (body @ $AAEF)

word count_same_liege(word arg1) {
    local11 = 0x733A;    // $AAF2
    local9 = 0;    // $AAF4
    local10 = 49;    // $AAF7
    do {    // $AAF8
        if (officers_same_sub3(arg1, local11)) {    // $AAFE
        local9 = (local9 + 1);    // $AB03
        }
L_AB04:
        local11 = (local11 + 24);    // $AB07
        local10 = (local10 - 1);    // $AB0A
    } while (local10);    // $AB0C
    return local9;    // $AB10
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank04.asm sub $AB11
// $AB11 count_wanderers
// (body @ $AB16)

word count_wanderers(word arg1) {
    local11 = 0x6005;    // $AB19
    local9 = 0;    // $AB1B
    local10 = 255;    // $AB1F
    do {    // $AB20
        if ((*(byte*)((local11 + 3)) == ((unsigned)(arg1 - 0x6005) / (unsigned)18))) {    // $AB2E
        if ((((*(byte*)((local11 + 17)) & 63) == 6) || ((*(byte*)((local11 + 17)) & 63) == 7))) {    // $AB46
        local9 = (local9 + 1);    // $AB4B
        }
        }
L_AB4C:
        local11 = (local11 + 18);    // $AB4F
        local10 = (local10 - 1);    // $AB52
    } while (local10);    // $AB54
    return local9;    // $AB58
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank04.asm sub $AB59
// $AB59 check_brotherhood_accept
// (body @ $AB5E)

word check_brotherhood_accept(word arg1) {
    local11 = ((*(byte*)((arg1 + 3)) * 18) + 0x6005);    // $AB68
    local10 = best_stat_index(arg1);    // $AB6E
    return ((unsigned)((muldiv(get_char_stat(local11, local10), sub_E3BF((*(word*)((local11 + 14)) + 350)), 18) + 2) - rand_mod(4)) >= (unsigned)max_char_stat3(arg1));    // $AB99
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank04.asm sub $AB9A
// $AB9A brother_rank
// (body @ $AB9F)

word brother_rank(word arg1, word arg2) {
    if ((!(((unsigned)*(byte*)((arg1 + 2)) > (unsigned)*(byte*)((arg2 + 2)))))) return 7;    // $ABA8
    return 6;    // $ABAE
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank04.asm sub $ABAF
// $ABAF draw_officer_portrait
// (body @ $ABB4)

word draw_officer_portrait(word arg1) {
    draw_char_map_cell(3, 13, arg1);    // $ABBE
    set_cursor_clamped(9, 15);    // $ABC4
    return render_text_2x(load_char_record(arg1));    // $ABD2
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank04.asm sub $ABD3
// $ABD3 cmd_brotherhood
// (body @ $ABD8)

word cmd_brotherhood(word arg1) {
    local10 = ((*(byte*)((arg1->subordinate + 3)) * 18) + 0x6005);    // $ABE5
    local9 = count_wanderers(local10);    // $ABF3
    if (!(((unsigned)count_wanderers(local10) >= (unsigned)(10 - difficulty)))) goto L_AC05;    // $ABF6
    draw_titled_de64(msg_you_cannot_have_more_than, local9);    // $ABFD
    return 255;    // $AC04
L_AC05:
    if (!(((unsigned)list_count(arg1) <= (unsigned)1))) goto L_AC20;    // $AC0C
    show_msg_a7de(34);    // $AC18
    return 255;    // $AC1F
L_AC20:
    msgbox_de5c();    // $AC20
    draw_titled_de64(0xBB55, mem_B9AA);    // $AC29
    msgbox_de54();    // $AC2D
    memmove(palette_buf, (fp - 44), 32);    // $AC39
    sub_8B5B(1);    // $AC3E
    local11 = sub_8CAA(msg_choose_who, arg1, deref_word, 0x83C0);    // $AC50
    if (!((!(sub_8CAA(msg_choose_who, arg1, deref_word, 0x83C0)) || ((*(byte*)((local11 + 17)) & 63) == 3)))) goto L_AC74;    // $AC5D
    sub_8B5B(0);    // $AC61
    show_msg_a7e3();    // $AC6C
    return 255;    // $AC73
L_AC74:
    memcpy_banked(1, 251, ((((unsigned)(local11 - 0x6005) / (unsigned)18) * 24) + 0x8017), (fp - 11), 1);    // $AC8D
    *(word*)(fp - 62) = (*(byte*)(fp - 11) & 128);    // $AC98
    if (!((((*(byte*)((local11 + 17)) & 63) == 6) || ((*(byte*)((local11 + 17)) & 63) == 7)))) goto L_ACEA;    // $ACAF
    sub_8B5B(0);    // $ACB3
    if (!(*(word*)(fp - 62))) goto L_ACC6;    // $ACB9
    draw_label_de6c(msg_he_is_alreadyyour_sworn_brother);    // $ACBF
    goto L_ACE6;    // $ACC3
L_ACC6:
L_ACE6:
    draw_titled_de64(msg_she_is_already_your_sister, (((unsigned)*(byte*)((arg1->subordinate + 2)) < (unsigned)*(byte*)((local11 + 2))) ? msg_elder : msg_younger));    // $ACE2
    return 255;    // $ACE9
L_ACEA:
    if (!(((unsigned)*(byte*)((local11 + 13)) < (unsigned)95))) goto L_AD03;    // $ACF0
    sub_8B5B(0);    // $ACF4
    draw_label_de6c(msg_loyalty_is_too_low);    // $ACFB
    return 255;    // $AD02
L_AD03:
    draw_sprite_meta(0, 2, 12, 1, 1);    // $AD0F
    syscall_invoke_struct(8, 2, 12, 28, 8, 0xB7D8, msg_toodifferent_w, 243);    // $AD22
    draw_officer_portrait(local11);    // $AD27
    msgbox_de54();    // $AD2B
    if (confirm_dialog_de3a()) goto L_AD60;    // $AD31
    redraw_sprite();    // $AD3B
    memmove((fp - 44), palette_buf, 32);    // $AD48
    sub_8B5B(0);    // $AD4D
    show_msg_a7e3();    // $AD58
    return 255;    // $AD5F
L_AD60:
    msgbox_de54();    // $AD60
    syscall_invoke_struct(8, 8, 13, 21, 6, msg_invitation, msg_toodifferent_w, 243);    // $AD72
    set_cursor_clamped(9, 15);    // $AD78
    if (check_brotherhood_accept(local11)) goto L_ADB5;    // $AD81
    draw_format(0xBBD2, (*(word*)(fp - 62) ? msg_we_re_just_toodifferent_w : msg_i_just_can_tthink_of));    // $AD96
    draw_titled_de64(msg_s_isnot_interested, load_char_record(local11));    // $ADA3
    redraw_sprite();    // $ADAE
    goto L_AE2E;    // $ADB2
L_ADB5:
    if (!(*(word*)(fp - 62))) goto L_ADC8;    // $ADB7
    phi_push_adcb = *(word*)(((get_char_field16(local11) << 1) + 0xBA5F));    // $ADC5
    goto L_ADCB;    // $ADC5
L_ADC8:
    phi_push_adcb = mem_BA69;    // $ADC8
L_ADCB:
    draw_format(0xBBF7, phi_push_adcb);    // $ADCF
    local8 = brother_rank(local11, local10);    // $ADD9
    sub_DD7F((fp - 60), load_char_record(local10));    // $ADE4
    draw_titled_de64(msg_s_and_have_w, (*(word*)(fp - 62) ? 0xBC1B : 0xBC1D), (fp - 60), load_char_record(local11), (*(word*)(fp - 62) ? msg_sworn_eternal_brotherhood : msg_become_asbrother_and_sister));    // $AE13
    redraw_sprite();    // $AE1E
    set_officer_type(local11, local8);    // $AE24
    *(byte*)((local11 + 13)) = 100;    // $AE2D
L_AE2E:
    return 20;    // $AE30
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank04.asm sub $AE31
// $AE31 find_exile_prefecture
// (body @ $AE36)

word find_exile_prefecture(word arg1) {
    get_prefecture_adjacency(arg1, &local6);    // $AE42
    local11 = &local6;    // $AE49
    local10 = 0;    // $AE4B
    while ((*(byte*)(local11) != 255)) {    // $AE69
        local10 = ((*(byte*)(local11) * 24) + 0x733A);    // $AE58
        if ((!(((unsigned)count_list_next2(local10) >= (unsigned)35)))) return local10;    // $AE61
        local11 = (local11 + 1);    // $AE68
    }
    do {    // $AE72
        local10 = ((rand_mod(49) * 24) + 0x733A);    // $AE7F
    } while (((unsigned)count_list_next2(local10) >= (unsigned)35));    // $AE88
    return local10;    // $AE8C
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank04.asm sub $AE8D
// $AE8D cmd_exile
// (body @ $AE92)

word cmd_exile(word arg1) {
    local10 = ((*(byte*)((arg1->subordinate + 3)) * 18) + 0x6005);    // $AE9F
    if (!(((unsigned)list_count(arg1) <= (unsigned)1))) goto L_AEBB;    // $AEA7
    show_msg_a7de(35);    // $AEB3
    return 255;    // $AEBA
L_AEBB:
    msgbox_de5c();    // $AEBB
    draw_titled_de64(0xBC73, mem_B9AC);    // $AEC4
    memmove(palette_buf, (fp - 40), 32);    // $AED1
L_AEDA:
    sub_8B5B(1);    // $AED6
    msgbox_de54();    // $AEDA
    local11 = sub_8CAA(msg_exile_who, arg1, deref_word, 0x83C0);    // $AEEB
    if (sub_8CAA(msg_exile_who, arg1, deref_word, 0x83C0)) goto L_AF03;    // $AEEC
    sub_8B5B(0);    // $AEF0
    show_msg_a7e3();    // $AEFB
    return 255;    // $AF02
L_AF03:
    if (((*(byte*)((local11 + 17)) & 63) == 3)) goto L_AEDA;    // $AF0C
    msgbox_de54();    // $AF0F
    draw_sprite_meta(0, 2, 12, 1, 1);    // $AF1E
    syscall_invoke_struct(8, 2, 12, 28, 8, 0xB7D8, msg_toodifferent_w, 243);    // $AF31
    draw_officer_portrait(local11);    // $AF36
    draw_label_de6c(msg_do_you_really_wish_to);    // $AF3D
    if (confirm_dialog()) goto L_AF73;    // $AF44
    redraw_sprite();    // $AF4E
    memmove((fp - 40), palette_buf, 32);    // $AF5B
    sub_8B5B(0);    // $AF60
    show_msg_a7e3();    // $AF6B
    return 255;    // $AF72
L_AF73:
    msgbox_de54();    // $AF73
    draw_titled_de64(msg_s_has_beensent_into_exile, load_char_record(local11));    // $AF7F
    if (!((((*(byte*)((local11 + 17)) & 63) == 6) || ((*(byte*)((local11 + 17)) & 63) == 7)))) goto L_AF9F;    // $AF98
    goto L_AFA9;    // $AF9C
L_AF9F:
    if (!(roll_percent(50))) goto L_AFB0;    // $AFA5
L_AFA9:
L_AFB0:
    sub_word_saturating((local10 + 14), 1);    // $AFAC
    local8 = find_exile_prefecture(arg1);    // $AFB5
    *(byte*)((local11 + 4)) = ((unsigned)(local8 - 0x733A) / (unsigned)24);    // $AFC1
    set_officer_type(local11, 55);    // $AFC5
    list_relink_u0_i2(arg1, local8, local11);    // $AFCC
    syscall_invoke_struct(8, 8, 13, 21, 6, msg_invitation, msg_toodifferent_w, 243);    // $AFDF
    set_cursor_xy(9, 15);    // $AFE5
    draw_format(0xBCC6, msg_may_we_meetagain_someday_w);    // $AFEF
    redraw_sprite();    // $AFFA
    return 21;    // $B000
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank04.asm sub $B001
// $B001 cmd_promote
// (body @ $B006)

word cmd_promote(word arg1) {
    if (!(((unsigned)count_same_liege(arg1) <= (unsigned)1))) goto L_B03F;    // $B00D
    show_msg_a7de(36);    // $B019
    return 255;    // $B020
L_B021:
    if (!(((unsigned)list_count(local11) <= (unsigned)1))) goto L_B076;    // $B028
    phi_b03b_0 = 0xBCD8;    // $B038
L_B03B:
    show_msg_a7de(37);    // $B034
L_B03F:
    render_text(phi_b03b_0);    // $B03B
    msgbox_de5c();    // $B03F
    draw_titled_de64(0xBCD3, mem_B9AE);    // $B048
    local11 = select_officer_grid(6, arg1, officers_same_sub3, 0);    // $B05D
    if (!(select_officer_grid(6, arg1, officers_same_sub3, 0))) goto L_B067;    // $B05E
    if ((local11 != arg1)) goto L_B021;    // $B064
L_B067:
    show_msg_a7e3();    // $B06E
    return 255;    // $B075
L_B076:
    *(byte*)(fp - 7) = (*(byte*)((*(word*)((local11 + 22)) + 17)) & 63);    // $B080
    msgbox_de54();    // $B083
    sub_8B5B(1);    // $B087
    local10 = sub_8CAA(msg_promote_who, local11, deref_word, 0x83C0);    // $B099
    if (sub_8CAA(msg_promote_who, local11, deref_word, 0x83C0)) goto L_B0A5;    // $B09A
    sub_8B5B(0);    // $B09E
    goto L_B03F;    // $B0A2
L_B0A5:
    if (!(((*(byte*)(fp - 7) == 6) || (*(byte*)(fp - 7) == 7)))) goto L_B0E5;    // $B0B2
    if (!(((*(byte*)((local10 + 17)) & 63) != 6))) goto L_B0E5;    // $B0BE
    if (!(((*(byte*)((local10 + 17)) & 63) != 7))) goto L_B0E5;    // $B0CA
    sub_8B5B(0);    // $B0CE
    phi_b03b_0 = 0xBCE8;    // $B0E2
    show_msg_a7de(38);    // $B0DB
    goto L_B03B;    // $B0E2
L_B0E5:
    local9 = *(word*)((local11 + 22));    // $B0E9
    if (((*(byte*)((local9 + 17)) & 63) == 4)) {    // $B0F3
    }
L_B0FC:
    set_officer_type(local9, 5);    // $B0F8
    if (((*(byte*)((local10 + 17)) & 63) == 5)) {    // $B105
    }
L_B10E:
    set_officer_type(local10, 4);    // $B10A
    *(word*)((local11 + 22)) = local10;    // $B113
    sub_8B5B(0);    // $B115
    draw_titled_de64(msg_s_becamechieftain_w, load_char_record(local10));    // $B122
    goto L_B03F;    // $B126
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank04.asm sub $B129
// $B129 cmd_orders
// (body @ $B12E)

word cmd_orders(word arg1) {
    if (!(((unsigned)count_same_liege(arg1) <= (unsigned)1))) goto L_B171;    // $B135
    show_msg_a7de(39);    // $B141
    return 255;    // $B148
L_B149:
    if (!((((*(byte*)((*(word*)((local10 + 22)) + 17)) & 63) == 6) || ((*(byte*)((*(word*)((local10 + 22)) + 17)) & 63) == 7)))) goto L_B1AB;    // $B164
    msgbox_de54();    // $B167
L_B171:
    draw_label_de6c(msg_you_cannot_issue_ordersto_a);    // $B16D
    msgbox_de5c();    // $B171
    draw_titled_de64(0xBD04, mem_B9B0);    // $B17A
    msgbox_de54();    // $B17E
    local10 = select_officer_grid(7, arg1, officers_same_sub3, 0);    // $B192
    if (!(select_officer_grid(7, arg1, officers_same_sub3, 0))) goto L_B19C;    // $B193
    if ((local10 != arg1)) goto L_B149;    // $B199
L_B19C:
    show_msg_a7e3();    // $B1A3
    return 255;    // $B1AA
L_B1AB:
    msgbox_de5c();    // $B1AB
    draw_titled_de64(msg_now_doing_c3c0, mem_B9B0, *(word*)(((*(byte*)((((unsigned)(local10 - 0x733A) / (unsigned)24) + 0x7290)) << 1) + 0xB9F6)));    // $B1C8
    draw_label_de6c(msg_entrust_develop_expandissue_what_orders);    // $B1CF
    local11 = grid_select(3, 2, 24, 9, 0, 1);    // $B1E5
    if ((grid_select(3, 2, 24, 9, 0, 1) == 1)) goto L_B171;    // $B1E9
    *(byte*)((((unsigned)(local10 - 0x733A) / (unsigned)24) + 0x7290)) = (local11 - 1);    // $B1FB
    goto L_B171;    // $B1FC
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank04.asm sub $B1FF
// $B1FF cmd_heroes
// (body @ $B204)

word cmd_heroes(word arg1) {
    msgbox_de5c();    // $B204
    if (((*(byte*)((arg1->subordinate + 17)) & 63) == 3)) goto L_B227;    // $B213
    show_msg_a7de(25);    // $B21F
    return 255;    // $B226
L_B227:
    draw_label_de6c(msg_choose_which);    // $B22A
    local11 = list_select(9, 4, 1, 1);    // $B23D
    if ((list_select(9, 4, 1, 1) == 1)) {    // $B241
    show_msg_a7e3();    // $B24B
    return 255;    // $B252
    }
L_B253:
    return (*(*(word*)((((local11 - 1) << 1) + dispatch_heroes))))(arg1);    // $B25E
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank04.asm sub $B25F
// $B25F draw_give_men_row
// (body @ $B264)

word draw_give_men_row(word arg1, word arg2) {
    arg1 = (arg1 - 1);    // $B266
    arg1 = ((unsigned)arg1 % (unsigned)13);    // $B26B
    set_cursor_xy(24, (arg1 + 5));    // $B271
    return draw_format(0xBDCF, ((arg1 & 1) ? 2 : 0), arg2);    // $B289
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank04.asm sub $B28A
// $B28A draw_men_list
// (body @ $B28F)

word draw_men_list(word arg1, word arg2, word arg3) {
    clear_status_line();    // $B28F
    render_text(0xBDDC);    // $B295
    local11 = 0;    // $B29A
    local10 = 5;    // $B29C
    while (((unsigned)local11 < (unsigned)13)) {    // $B2E2
        draw_fmt_de18(((local11 & 1) ? 2 : 0));    // $B2AC
        set_cursor_xy(5, local10);    // $B2B2
        draw_format(0xBDE8, load_char_record(*(word*)(arg1)), *(byte*)((*(word*)(arg1) + 16)));    // $B2C7
        arg3 = (arg3 - 1);    // $B2CD
        arg2 = (arg2 + 1);    // $B2D0
        if (((unsigned)arg3 <= (unsigned)0)) break;    // $B2D4
        arg1 = (arg1 + 2);    // $B2D9
        local11 = (local11 + 1);    // $B2DC
        local10 = (local10 + 1);    // $B2E0
    }
L_B2E8:
    return draw_format(0xBDF7, (siege_attacker + 1), (siege_adjacency + 1));    // $B2F9
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank04.asm sub $B2FA
// $B2FA select_men_target
// (body @ $B2FF)

word select_men_target(word arg1, word arg2, word arg3) {
L_B30C:
    syscall_invoke_struct(7, 2, 22, 28, 1, 0, 0);    // $B308
    msgbox_de54();    // $B30C
    draw_label_de6c(arg1);    // $B310
    if (((unsigned)siege_adjacency > (unsigned)siege_attacker)) {    // $B31B
    phi_val_b32b = 13;    // $B31F
    } else {
    phi_val_b32b = (arg3 - (siege_adjacency * 13));    // $B32A
    }
L_B32B:
    local10 = phi_val_b32b;    // $B32B
    local11 = grid_select(local10, 3, 5, 0, 1, 13);    // $B33D
    if ((local11 != 1)) {    // $B342
    local11 = (local11 + (siege_attacker * 13));    // $B34D
    }
L_B34E:
    if ((local11 != 1)) goto L_B3D4;    // $B352
    if (!(siege_adjacency)) goto L_B3D2;    // $B358
L_B362:
    render_text(msg_change);    // $B35E
    if (input_pending()) goto L_B362;    // $B365
    menu_init_flag = 0;    // $B369
    local11 = grid_select(1, 2, 19, 0, 0, 1);    // $B37E
    syscall_invoke_struct(7, 3, 19, 6, 1, 0, 0);    // $B387
    if (((local11 == 1))) return 0;    // $B38F
    siege_attacker = (siege_attacker + 1);    // $B398
    if (((unsigned)siege_attacker > (unsigned)siege_adjacency)) {    // $B3A2
    siege_attacker = 0;    // $B3A6
    }
L_B3A9:
    if (((unsigned)siege_adjacency > (unsigned)siege_attacker)) {    // $B3B0
    phi_push_b3c0 = 13;    // $B3B4
    } else {
    phi_push_b3c0 = (arg3 - (siege_adjacency * 13));    // $B3BF
    }
L_B3C0:
    draw_men_list(((siege_attacker * 26) + arg2), 1, phi_push_b3c0);    // $B3CB
    goto L_B30C;    // $B3CF
L_B3D2:
    return 0;    // $B3D3
L_B3D4:
    siege_reinforce = local11;    // $B3D5
    return *(word*)((((local11 - 1) << 1) + arg2));    // $B3DE
    }
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank04.asm sub $B3DF
// $B3DF distribute_men
// (body @ $B3E4)

word distribute_men(word arg1, word arg2) {
    local7 = build_officer_list(arg1, officer_list_buf, deref_word);    // $B3EF
    clear_status_line();    // $B3F0
    local8 = 0;    // $B3F4
    siege_reinforce = 0;    // $B3F6
    siege_attacker = 0;    // $B3F9
    siege_adjacency = ((unsigned)(local7 - 1) / (unsigned)13);    // $B400
L_B417:
    draw_men_list(officer_list_buf, 1, (((unsigned)local7 > (unsigned)13) ? 13 : local7));    // $B413
    draw_titled_de68(msg_tremaining, arg2);    // $B41B
    msgbox_de54();    // $B41F
    local11 = select_men_target(msg_change_who, officer_list_buf, local7);    // $B42D
    if (select_men_target(msg_change_who, officer_list_buf, local7)) goto L_B44F;    // $B42E
    if (arg2) goto L_B417;    // $B432
    menu_init_flag = 0;    // $B436
    msgbox_de54();    // $B439
    if (!(confirm_dialog_de3a())) goto L_B417;    // $B43F
    return (local8 ? 25 : 255);    // $B44E
L_B44F:
    menu_init_flag = 1;    // $B450
    dsel_b46a = ((unsigned)(*(byte*)((local11 + 16)) + arg2) > (unsigned)100);    // $B46A
    local9 = (dsel_b46a ? 100 : (*(byte*)((local11 + 16)) + arg2));    // $B46A
    msgbox_de54();    // $B46B
    local10 = prompt_number(msg_assign_how_manymen, 0, local9);    // $B477
    if ((prompt_number(msg_assign_how_manymen, 0, local9) == 1)) goto L_B417;    // $B47B
    if (((unsigned)*(byte*)((local11 + 16)) > (unsigned)local10)) {    // $B484
    phi_val_b49e = (arg2 + (*(byte*)((local11 + 16)) - local10));    // $B490
    } else {
    phi_val_b49e = (arg2 - (local10 - *(byte*)((local11 + 16))));    // $B49D
    }
L_B49E:
    arg2 = phi_val_b49e;    // $B49E
    *(byte*)((local11 + 16)) = local10;    // $B4A4
    draw_give_men_row(siege_reinforce, local10);    // $B4A9
    local8 = 1;    // $B4AE
    goto L_B417;    // $B4AF
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank04.asm sub $B4B2
// $B4B2 max_all_men
// (body @ $B4B7)

word max_all_men(word arg1) {
    local11 = 0x7947;    // $B4BA
    local9 = build_officer_list(arg1, local11, deref_word);    // $B4C4
    phi_val_b4d6 = 0;    // $B4C6
    while (((unsigned)local10 < (unsigned)local9)) {    // $B4D6
        *(byte*)((*(word*)(local11) + 16)) = 100;    // $B4D0
        local11 = (local11 + 2);    // $B4D3
        phi_val_b4d6 = (local10 + 1);    // $B4D5
        local10 = phi_val_b4d6;    // $B4D6
    }
    return ((unsigned)local10 < (unsigned)local9);    // $B4DD
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank04.asm sub $B4DE
// $B4DE cmd_hire_men
// (body @ $B4E3)

word cmd_hire_men(word arg1) {
    local11 = scale_by_charisma(arg1, 70);    // $B4F1
    draw_titled_de68(msg_it_costs_goldfor_each_man, ((unsigned)local11 / (unsigned)10), ((unsigned)local11 % (unsigned)10));    // $B4FD
    local5 = ((unsigned)muldiv(arg1->gold, 10, local11) < (unsigned)((list_count(arg1) * 100) - list_sum_field16(arg1)));    // $B51E
    local7 = ((list_count(arg1) * 100) - list_sum_field16(arg1));    // $B52F
    local8 = muldiv(arg1->gold, 10, local11);    // $B53B
    local9 = min16(muldiv(arg1->gold, 10, local11), ((list_count(arg1) * 100) - list_sum_field16(arg1)));    // $B541
    if (local8) goto L_B556;    // $B543
    show_msg_a7de(0);    // $B54E
    return 255;    // $B555
L_B556:
    if (local7) goto L_B56A;    // $B557
    show_msg_a7de(5);    // $B562
    return 255;    // $B569
L_B56A:
    local10 = sub_8F9A(msg_hire_how_manymen, local9);    // $B572
    if ((sub_8F9A(msg_hire_how_manymen, local9) == 1)) {    // $B576
    show_msg_a7e3();    // $B580
    return 255;    // $B587
    }
L_B588:
    // ext_op clear_a_high16
    // ext_op smod32
    // ext_op test_nonzero32
    sub_word_saturating((arg1 + 6), (((local11 * local10) ? 1 : 0) + muldiv(local11, local10, 10)));    // $B5AD
    *(byte*)((arg1 + 19)) = blend_pct_clamped100(*(byte*)((arg1 + 19)), list_sum_field16(arg1), 15, local10);    // $B5C6
    *(byte*)((arg1 + 20)) = blend_pct_clamped100(*(byte*)((arg1 + 20)), list_sum_field16(arg1), 15, local10);    // $B5DC
    if (local5) {    // $B5DE
L_B5E1:
    sub_8B5B(1);    // $B5E2
L_B5EC:
    distribute_men(arg1, local10);    // $B5E8
    return 24;    // $B5EE
    }
L_B5EF:
    if ((local10 != local9)) goto L_B5E1;    // $B5F2
    max_all_men(arg1);    // $B5F6
    goto L_B5EC;    // $B5FA
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank04.asm sub $B5FD
// $B5FD cmd_give_men
// (body @ $B602)

word cmd_give_men(word arg1) {
    local11 = list_sum_field16(arg1);    // $B607
    if (((unsigned)local11 <= (unsigned)0)) goto L_B61D;    // $B60B
    if (((unsigned)local11 >= (unsigned)(list_count(arg1) * 100))) {    // $B61A
L_B61D:
    show_msg_a7de(6);    // $B625
    return 255;    // $B62C
    }
L_B62D:
    sub_8B5B(1);    // $B62E
    local10 = distribute_men(arg1, 0);    // $B638
    if ((local10 == 255)) {    // $B63E
    }
L_B646:
    sub_8B5B(0);    // $B642
    return local10;    // $B647
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank04.asm sub $B648
// $B648 select_men_donors
// (body @ $B64D)

word select_men_donors(word arg1) {
    local7 = sub_8FA7(arg1);    // $B652
    if (!(local7)) goto L_B661;    // $B654
    if ((list_count(arg1) == local7)) {    // $B65E
L_B661:
    show_msg_a7de(7);    // $B669
    return 255;    // $B670
    }
L_B671:
    local11 = 0;    // $B672
    sub_8B5B(1);    // $B674
    local8 = 0x7B00;    // $B67B
    local6 = build_officer_list(arg1, local8, deref_word);    // $B685
    list_page = 0;    // $B687
    sel_officer = 0;    // $B68A
    list_page_max = ((unsigned)(local6 - 1) / (unsigned)13);    // $B691
L_B6AD:
    draw_officer_roster_sel(local8, 1, (list_page_max ? 13 : local6));    // $B6A9
    msgbox_de54();    // $B6AD
    local10 = select_officer_paged(1, local8, local6);    // $B6BE
    if (select_officer_paged(1, local8, local6)) goto L_B6E9;    // $B6BF
    menu_init_flag = 0;    // $B6C3
    draw_label_de6c(0xBE7B);    // $B6C9
    if (!(confirm_dialog_de3a())) goto L_B6AD;    // $B6D0
    if (local11) goto L_B6DC;    // $B6D4
L_B6DC:
    sub_8B5B(0);    // $B6D8
    return (local11 ? 26 : 255);    // $B6E8
L_B6E9:
    menu_init_flag = 1;    // $B6EA
    if (!((*(byte*)((local10 + 17)) & 64))) goto L_B6AD;    // $B6F4
    draw_roster_cursor(sel_officer, 0);    // $B702
    *(byte*)((local10 + 17)) = (*(byte*)((local10 + 17)) & 191);    // $B710
L_B711:
    msgbox_de54();    // $B711
    local9 = select_officer_paged(2, local8, local6);    // $B722
    if (select_officer_paged(2, local8, local6)) {    // $B723
    menu_init_flag = 1;    // $B727
    }
L_B72A:
    if (!(local9)) goto L_B711;    // $B72B
    if ((*(byte*)((local9 + 17)) & 64)) goto L_B711;    // $B735
    *(byte*)((local9 + 17)) = (*(byte*)((local9 + 17)) | 64);    // $B741
    local11 = 1;    // $B743
    draw_roster_cursor(sel_officer, 1);    // $B74F
    goto L_B6AD;    // $B753
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank04.asm sub $B756
// $B756 cmd_organize
// (body @ $B75B)

word cmd_organize(word arg1) {
    draw_label_de6c(msg_do_which_bd8c);    // $B75E
    local11 = list_select(10, 3, 1, 1);    // $B771
    if ((list_select(10, 3, 1, 1) == 1)) {    // $B775
    show_msg_a7e3();    // $B77F
    return 255;    // $B786
    }
L_B787:
    msgbox_de5c();    // $B787
    draw_label_de6c_2(*(word*)((((local11 - 1) << 1) + 0xBDA1)));    // $B793
    return (*(*(word*)((((local11 - 1) << 1) + dispatch_organize))))(arg1);    // $B7A2
}
