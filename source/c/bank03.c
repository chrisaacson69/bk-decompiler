// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank03.asm sub $A003
// $A003 cmd_dispatch
// (body @ $A008)

word cmd_dispatch(void) {
    if ((!(((unsigned)cur_command >= (unsigned)5)))) return (*(*(word*)(((cur_command << 1) + dispatch_cmd))))(cur_prefecture);    // $A00D
    return (*(*(word*)(((cur_command << 1) + dispatch_cmd))))(cur_prefecture);    // $A01F
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank03.asm sub $A020
// $A020 has_enemy_neighbor
// (body @ $A025)

word has_enemy_neighbor(word arg1) {
    get_prefecture_adjacency(arg1, &local7);    // $A031
    phi_val_a038 = &local7;    // $A035
L_A038:
    local11 = phi_val_a038;    // $A038
    if ((*(byte*)(local11) == 255)) return 0;    // $A03F
    if (!(officers_same_sub3(arg1, ((*(byte*)(local11) * 24) + 0x733A)))) return 1;    // $A053
    phi_val_a038 = (local11 + 1);    // $A05A
    goto L_A038;    // $A05A
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank03.asm sub $A05D
// $A05D cmd_war
// (body @ $A062)

word cmd_war(word arg1) {
    *(word*)(fp - 84) = msg_take_who_to_battle;    // $A065
    msgbox_de5c();    // $A067
    draw_label_de6c(msg_go_to_war);    // $A06D
    draw_label_de6c(0xBB60);    // $A074
    if ((!(arg1->gold) || !(arg1->food))) {    // $A081
    show_msg_a7de(1);    // $A08C
    return 255;    // $A093
    }
L_A094:
    if (sub_932A(arg1)) {    // $A099
    show_msg_a7de(2);    // $A0A4
    return 255;    // $A0AB
    }
L_A0AC:
    if (has_enemy_neighbor(arg1)) goto L_A0C5;    // $A0B1
    show_msg_a7de(40);    // $A0BD
    return 255;    // $A0C4
L_A0C5:
    local11 = sub_8E5C(*(word*)(fp - 84), arg1, (fp - 74), 0, 10);    // $A0D2
    if (sub_8E5C(*(word*)(fp - 84), arg1, (fp - 74), 0, 10)) goto L_A0E5;    // $A0D3
    show_msg_a7e3();    // $A0DD
    return 255;    // $A0E4
L_A0E5:
    *(word*)(fp - 82) = sum_troops_round30((fp - 74), local11);    // $A0F5
    do {    // $A0F7
        msgbox_de54();    // $A0F7
        *(word*)(fp - 76) = select_officer_grid(0, arg1, record_list_has, 0);    // $A10B
        if (select_officer_grid(0, arg1, record_list_has, 0)) goto L_A11F;    // $A10D
        show_msg_a7e3();    // $A117
        return 255;    // $A11E
L_A11F:
    } while (!(*(word*)((*(word*)(fp - 76) + 22))));    // $A124
    msgbox_de54();    // $A127
    if (sub_932A(*(word*)(fp - 76))) {    // $A130
    show_msg_a7de(2);    // $A13B
    return 255;    // $A142
    }
L_A143:
    if ((*(byte*)((*(word*)((*(word*)(fp - 76) + 22)) + 17)) & 63)) goto L_A183;    // $A14E
    if (*(word*)(((sub_C169(((unsigned)(((*(byte*)((arg1->subordinate + 3)) * 18) + 0x6005) - 0x6005) / (unsigned)18)) << 1) + 0x7259))) goto L_A183;    // $A170
    show_msg_a7de(3);    // $A17B
    return 255;    // $A182
L_A183:
    if (officers_same_sub3(arg1, *(word*)(fp - 76))) {    // $A18A
    draw_label_de6c(msg_that_prefecture_isone_of_ours);    // $A190
    return 255;    // $A197
    }
L_A198:
    if (sub_98B9(*(word*)(fp - 76))) goto L_A1EC;    // $A19E
    if (*(byte*)((((sub_C169(((unsigned)(((*(byte*)((arg1->subordinate + 3)) * 18) + 0x6005) - 0x6005) / (unsigned)18)) * 11) + sub_C169(((unsigned)(((*(byte*)((*(word*)((*(word*)(fp - 76) + 22)) + 3)) * 18) + 0x6005) - 0x6005) / (unsigned)18))) + 0x72C1))) {    // $A1DE
    draw_label_de6c(msg_we_are_alliedwith_that_prefecture);    // $A1E4
    return 255;    // $A1EB
    }
L_A1EC:
    msgbox_de5c();    // $A1EC
    draw_titled_de68(msg_d_provisions_for_30_days, *(word*)(fp - 82));    // $A1F4
    *(word*)(fp - 78) = prompt_number(msg_take_how_many_provisionswith_you, 1, arg1->food);    // $A204
    if ((prompt_number(msg_take_how_many_provisionswith_you, 1, arg1->food) == 1)) {    // $A209
    show_msg_a7e3();    // $A213
    return 255;    // $A21A
    }
L_A21B:
    msgbox_de54();    // $A21B
    if (confirm_dialog_de3a()) goto L_A233;    // $A221
    show_msg_a7e3();    // $A22B
    return 255;    // $A232
L_A233:
    sub_9102(arg1, *(word*)(fp - 76), (fp - 74), local11, *(word*)(fp - 78));    // $A23D
    pending_event = 1;    // $A242
    return 0;    // $A246
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank03.asm sub $A247
// $A247 cmd_hunt_beasts
// (body @ $A24C)

word cmd_hunt_beasts(word arg1) {
    if ((*(byte*)((arg1 + 21)) & 7)) goto L_A265;    // $A252
    show_msg_a7de(4);    // $A25D
    return 255;    // $A264
L_A265:
    msgbox_de5c();    // $A265
    draw_label_de6c(msg_beasts);    // $A26B
    sub_8B5B(1);    // $A270
    do {    // $A274
        msgbox_de54();    // $A274
        local11 = sub_8CAA(msg_who_will_go_on_theexpedition, arg1, deref_word, 0x83C0);    // $A285
        if (sub_8CAA(msg_who_will_go_on_theexpedition, arg1, deref_word, 0x83C0)) goto L_A29D;    // $A286
        sub_8B5B(0);    // $A28A
        show_msg_a7e3();    // $A295
        return 255;    // $A29C
L_A29D:
    } while (!(recruit_officer_ui(local11, 1)));    // $A2AA
    resolve_beast_fight(local11, ((unsigned)(*(byte*)((arg1 + 21)) & 24) >> 3));    // $A2B8
    return 1;    // $A2BD
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank03.asm sub $A2BE
// $A2BE cmd_fight
// (body @ $A2C3)

word cmd_fight(word arg1) {
    msgbox_de5c();    // $A2C3
    draw_label_de6c(msg_do_which);    // $A2C9
    local11 = list_select(1, 2, 1, 1);    // $A2DC
    if ((list_select(1, 2, 1, 1) == 1)) {    // $A2E0
    show_msg_a7e3();    // $A2EA
    return 255;    // $A2F1
    }
L_A2F2:
    if ((local11 == 1)) {    // $A2F5
    phi_val_a30b = cmd_war(arg1);    // $A2FD
    } else {
    if ((local11 != 2)) goto L_A30C;    // $A303
    phi_val_a30b = cmd_hunt_beasts(arg1);    // $A307
    }
L_A30B:
    local10 = phi_val_a30b;    // $A30B
L_A30C:
    return local10;    // $A30D
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank03.asm sub $A30E
// $A30E calc_casualties
// (body @ $A313)

word calc_casualties(word arg1, word arg2) {
    local11 = (arg2 * arg2);    // $A316
    local10 = (100 - arg2);    // $A31B
    local9 = (local10 * local10);    // $A31F
    local8 = muldiv(arg1, (rand_mod(31) + 85), 100);    // $A330
    local7 = muldiv(local8, local9, (local11 + local9));    // $A33B
    return ((((unsigned)local10 / (unsigned)(arg2 << 1)) + ((unsigned)local7 / (unsigned)3)) + 1);    // $A349
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank03.asm sub $A34A
// $A34A weighted_stat_avg
// (body @ $A34F)

word weighted_stat_avg(word arg1, word arg2, word arg3, word arg4) {
    return ((unsigned)((muldiv(arg1, arg4, 50) + muldiv(arg2, arg4, 75)) + muldiv(arg3, arg4, 20)) / (unsigned)3);    // $A36F
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank03.asm sub $A370
// $A370 add_char_field14
// (body @ $A375)

word add_char_field14(word arg1, word arg2) {
    return add_word_clamped(((*(byte*)((arg1 + 3)) * 18) + 0x6013), arg2, 0x03E7);    // $A388
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank03.asm sub $A389
// $A389 sub_char_field14
// (body @ $A38E)

word sub_char_field14(word arg1, word arg2) {
    return sub_word_saturating(((*(byte*)((arg1 + 3)) * 18) + 0x6013), arg2);    // $A39E
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank03.asm sub $A39F
// $A39F resolve_beast_fight
// (body @ $A3A4)

word resolve_beast_fight(word arg1, word arg2) {
    local11 = ((*(byte*)((arg1 + 4)) * 24) + 0x733A);    // $A3AE
    local7 = (((unsigned)*(byte*)((arg1 + 5)) / (unsigned)5) + *(byte*)((arg1 + 16)));    // $A3BB
    local1 = (arg1 + 7);    // $A3BE
    local6 = weighted_stat_avg((*(byte*)((local11 + 19)) + 50), (*(byte*)((local11 + 20)) + 75), ((*(byte*)(local1) + *(byte*)((local1 + 1))) + 20), local7);    // $A3DD
    local5 = (((rand_mod(3) + 4) * local6) + 1);    // $A3E7
    local1 = (((*(byte*)&arg2 << 1) << 1) + 0xBC07);    // $A3F1
    local0 = (*(byte*)((local11 + 21)) & 7);    // $A3FC
    local10 = ((*(byte*)((local11 + 21)) & 7) * *(byte*)((local1 + 3)));    // $A3FF
    local1 = (local1 + 1);    // $A406
    local1 = (local1 + 1);    // $A40C
    local9 = weighted_stat_avg(*(byte*)((local1 - 1)), *(byte*)((local1 - 1)), *(byte*)(local1), local10);    // $A414
    local8 = (((rand_mod(3) + 2) * local9) + 1);    // $A41E
    local3 = ratio_percent(local5, local8);    // $A425
    local2 = (100 - local3);    // $A42A
L_A42B:
    local4 = calc_casualties(local7, local3);    // $A431
    if (!(((unsigned)local4 >= (unsigned)*(byte*)((arg1 + 16))))) goto L_A469;    // $A43A
    local4 = (local4 - *(byte*)((arg1 + 16)));    // $A444
    *(byte*)((arg1 + 16)) = 0;    // $A44A
    local4 = (local4 * 5);    // $A44F
    if (!(((unsigned)local4 >= (unsigned)*(byte*)((arg1 + 5))))) goto L_A462;    // $A457
    *(byte*)((arg1 + 5)) = 0;    // $A45E
    goto L_A472;    // $A45F
L_A462:
    phi_push_a46d = (arg1 + 5);    // $A466
    goto L_A46D;    // $A466
L_A469:
    phi_push_a46d = (arg1 + 16);    // $A46B
L_A46D:
L_A472:
    sub_byte_saturating(phi_push_a46d, local4);    // $A46E
    local4 = calc_casualties(local10, local2);    // $A478
    if (!(((unsigned)local4 >= (unsigned)local10))) goto L_A484;    // $A47C
    local10 = 0;    // $A480
    goto L_A48E;    // $A481
L_A484:
L_A48E:
    sub_word_saturating(&local10, local4);    // $A48A
    if (!(*(byte*)((arg1 + 5)))) goto L_A498;    // $A491
    if (local10) goto L_A42B;    // $A495
L_A498:
    msgbox_de54();    // $A498
    if (*(byte*)((arg1 + 5))) goto L_A531;    // $A49E
    if (((*(byte*)((arg1 + 17)) & 63) == 3)) goto L_A511;    // $A4AA
    if (!(roll_percent(15))) goto L_A511;    // $A4B2
    draw_titled_de64(msg_s_waseradicated_in_the_hunt, load_char_record(arg1));    // $A4BE
    captured_officer = arg1;    // $A4C3
    battle_active = 0;    // $A4C7
    encounter_flag = 1;    // $A4CB
    if (local10) goto L_A4DB;    // $A4CF
    add_char_field14(arg1, 1);    // $A4D4
    goto L_A4E1;    // $A4D8
L_A4DB:
L_A4E1:
    sub_char_field14(arg1, 1);    // $A4DD
    if (!(msgbox_overlay_active)) goto L_A578;    // $A4E4
    fade_out();    // $A4E7
    msgbox_overlay_active = 0;    // $A4EB
    set_sprite_vram_ptr(saved_sprite_handle);    // $A4F8
    syscall_invoke_struct(1, 0, 1);    // $A4FF
    refresh_screen();    // $A50A
    goto L_A578;    // $A50E
L_A511:
    draw_titled_de64(msg_s_wasseriously_woundedin_the_hunt, load_char_record(arg1));    // $A51A
    *(byte*)((arg1 + 5)) = rand_mod(11);    // $A526
    *(byte*)((arg1 + 16)) = 0;    // $A52C
    goto L_A573;    // $A52E
L_A531:
    if ((local0 != 1)) goto L_A54D;    // $A534
    phi_a56e_0 = msg_s_successfullyhunted_down_the;    // $A54A
    phi_a56e_1 = load_char_record(arg1);    // $A54A
    phi_a56e_2 = *(word*)(((*(byte*)&arg2 << 1) + tbl_beast_name));    // $A54A
    goto L_A56E;    // $A54A
L_A54D:
    if (!((*(byte*)&arg2 == 1))) goto L_A55B;    // $A552
    phi_push_a564 = msg_wolve;    // $A558
    goto L_A564;    // $A558
L_A55B:
    phi_push_a564 = *(word*)(((*(byte*)&arg2 << 1) + tbl_beast_name));    // $A563
L_A564:
    phi_a56e_0 = msg_s_successfullyhunted_down_the_s;    // $A56B
    phi_a56e_1 = load_char_record(arg1);    // $A56B
    phi_a56e_2 = phi_push_a564;    // $A56B
L_A56E:
L_A573:
    draw_titled_de64(phi_a56e_0, phi_a56e_1, phi_a56e_2);    // $A56E
L_A578:
    add_char_field14(arg1, 5);    // $A574
    sub_8C51(arg1, 1);    // $A57A
    sub_8C89(arg1, 1);    // $A580
    *(byte*)((local11 + 21)) = (*(byte*)((local11 + 21)) & 248);    // $A58E
    phi_ret_a5a3 = list_sum_field16(local11);    // $A594
    if (phi_ret_a5a3) goto L_A5A3;    // $A594
    *(byte*)((local11 + 19)) = 0;    // $A59C
    *(byte*)((local11 + 20)) = 0;    // $A5A2
    phi_ret_a5a3 = 0;    // $A5A2
L_A5A3:
    return phi_ret_a5a3;    // $A5A3
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank03.asm sub $A5A4
// $A5A4 apply_service_effect
// (body @ $A5A9)

word apply_service_effect(word arg1, word arg2, word arg3) {
    local11 = (arg1 + 15);    // $A5AB
    call_in_bank(2, 226, cmd_dispatch, arg2, local11, *(byte*)&arg3);    // $A5B9
    msgbox_de54();    // $A5BD
    draw_titled_de64(msg_s_is_now, *(word*)(((*(byte*)&arg3 << 1) + 0xBCED)), *(byte*)((*(byte*)&arg3 + local11)));    // $A5D4
    return (*(byte*)&arg3 + 2);    // $A5DC
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank03.asm sub $A5DD
// $A5DD cmd_service
// (body @ $A5E2)

word cmd_service(word arg1) {
    *(word*)(fp - 9) = (arg1->subordinate && ((unsigned)*(byte*)((arg1 + 18)) >= (unsigned)40));    // $A5F8
    msgbox_de5c();    // $A5FA
    draw_label_de6c(msg_do_which_bcb4);    // $A600
    local11 = list_select(2, 3, 1, 1);    // $A613
    if (!((list_select(2, 3, 1, 1) == 1))) goto L_A629;    // $A617
    show_msg_a7e3();    // $A621
    return 255;    // $A628
L_A629:
    if ((local11 != 1)) goto L_A633;    // $A62C
    goto L_A63E;    // $A630
L_A633:
L_A63E:
    *(byte*)(fp - 5) = ((local11 == 2) ? 1 : 2);    // $A63E
    if (!(((unsigned)*(byte*)(((*(byte*)(fp - 5) + arg1) + 15)) >= (unsigned)100))) goto L_A65C;    // $A64B
    msgbox_de54();    // $A64E
    draw_label_de6c_2(msg_nothing_more_can_be_donehere);    // $A654
    return 255;    // $A65B
L_A65C:
    msgbox_de5c();    // $A65C
    draw_label_de6c(*(word*)((((local11 - 1) << 1) + 0xBCC8)));    // $A668
L_A671:
    sub_8B5B(1);    // $A66D
    msgbox_de54();    // $A671
    *(word*)(fp - 7) = sub_8CAA(0x9F46, arg1, deref_word, 0x83C0);    // $A682
    if (sub_8CAA(0x9F46, arg1, deref_word, 0x83C0)) goto L_A69B;    // $A684
    sub_8B5B(0);    // $A688
    show_msg_a7e3();    // $A693
    return 255;    // $A69A
L_A69B:
    if (!(recruit_officer_ui(*(word*)(fp - 7), (local11 + 1)))) goto L_A671;    // $A6AB
    local10 = apply_service_effect(arg1, *(word*)(fp - 7), *(byte*)(fp - 5));    // $A6B9
    sub_8C51(*(word*)(fp - 7), local10);    // $A6BD
    sub_8C89(*(word*)(fp - 7), local10);    // $A6C4
    if (*(word*)(fp - 9)) goto L_A6F2;    // $A6CA
    if (!(arg1->subordinate)) goto L_A6F2;    // $A6D1
    if (!(((unsigned)*(byte*)((arg1 + 18)) >= (unsigned)40))) goto L_A6F2;    // $A6DB
L_A6F2:
    add_word_clamped(((*(byte*)((*(word*)(fp - 7) + 3)) * 18) + 0x6013), 12, 0x03E7);    // $A6EE
    return local10;    // $A6F3
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank03.asm sub $A6F4
// $A6F4 list_filter_out
// (body @ $A6F9)

word list_filter_out(word arg1, word arg2) {
    *(byte*)(fp - 5) = ((unsigned)(recruit_flag - 0x6005) / (unsigned)18);    // $A703
    *(word*)(fp - 7) = 0;    // $A707
    goto L_A732;    // $A709
L_A70C:
    *(word*)(fp - 7) = (*(word*)(fp - 7) + 1);    // $A70F
    local11 = arg1;    // $A712
    local10 = arg1;    // $A713
L_A714:
    local10 = (local10 + 2);    // $A716
    *(word*)(local11) = *(word*)(local10);    // $A71A
    if (!(*(word*)(local11))) goto L_A732;    // $A71D
    local11 = (local11 + 2);    // $A722
    goto L_A714;    // $A723
L_A726:
    if (!((*(arg2))(*(word*)(arg1)))) goto L_A70C;    // $A72C
    arg1 = (arg1 + 2);    // $A731
L_A732:
    if (*(word*)(arg1)) goto L_A726;    // $A734
    return *(word*)(fp - 7);    // $A739
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank03.asm sub $A73A
// $A73A count_unready_officers
// (body @ $A73F)

word count_unready_officers(word arg1, word arg2) {
    local10 = 0;    // $A740
    local11 = 0x7947;    // $A744
    while (arg2) {    // $A75C
        if ((*(byte*)((*(word*)(local11) + 17)) & 64)) goto L_A756;    // $A750
        local10 = (local10 + 1);    // $A755
L_A756:
        local11 = (local11 + 2);    // $A758
        arg2 = (arg2 - 1);    // $A75B
    }
    return local10;    // $A761
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank03.asm sub $A762
// $A762 all_officers_ready
// (body @ $A767)

word all_officers_ready(word arg1, word arg2) {
    local11 = 0x7947;    // $A76A
    while (arg2) {    // $A781
        if (!(*(byte*)((*(word*)(local11) + 17)) & 64)) return 0;    // $A776
        local11 = (local11 + 2);    // $A77D
        arg2 = (arg2 - 1);    // $A780
    }
    return 1;    // $A786
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank03.asm sub $A787
// $A787 can_buy_ship
// (body @ $A78C)

word can_buy_ship(word arg1) {
    memcpy_banked(1, 251, ((((unsigned)(arg1 - 0x6005) / (unsigned)18) * 24) + 0x8017), (fp - 1), 1);    // $A7A5
    return ((*(byte*)((arg1 + 17)) & 128) && (!(((*(byte*)((arg1 + 17)) & 160) == 160)) && ((is_recruitable(arg1) && (!((*(byte*)(((*(byte*)((arg1 + 3)) * 18) + 0x6016)) & 63)) && (((unsigned)*(byte*)((arg1 + 8)) >= (unsigned)70) && (*(byte*)(fp - 1) & 64)))) || (!(is_recruitable(arg1)) && (((unsigned)*(byte*)((arg1 + 8)) >= (unsigned)70) && (*(byte*)(fp - 1) & 64))))));    // $A7F3
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank03.asm sub $A7F4
// $A7F4 can_make_weapons
// (body @ $A7F9)

word can_make_weapons(word arg1) {
    return ((*(byte*)((arg1 + 17)) & 128) && (!(((*(byte*)((arg1 + 17)) & 160) == 160)) && ((is_recruitable(arg1) && (!((*(byte*)(((*(byte*)((arg1 + 3)) * 18) + 0x6016)) & 63)) && (((unsigned)*(byte*)((arg1 + 8)) >= (unsigned)60) && ((unsigned)*(byte*)((arg1 + 9)) >= (unsigned)50)))) || (!(is_recruitable(arg1)) && (((unsigned)*(byte*)((arg1 + 8)) >= (unsigned)60) && ((unsigned)*(byte*)((arg1 + 9)) >= (unsigned)50))))));    // $A843
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank03.asm sub $A844
// $A844 ship_unit_cost
// (body @ $A849)

word ship_unit_cost(word arg1, word arg2) {
    local11 = ((unsigned)*(byte*)((arg2 + 8)) / (unsigned)10);    // $A84E
    local11 = (local11 * local11);    // $A853
    local10 = muldiv(100, (200 - local11), 100);    // $A862
    return muldiv(local10, (*(byte*)((arg1 + 14)) + 50), 100);    // $A870
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank03.asm sub $A871
// $A871 pick_highest_stat_officer
// (body @ $A876)

word pick_highest_stat_officer(word arg1, word arg2) {
    local11 = 0x7947;    // $A879
    local8 = build_officer_list(arg1, local11, deref_word);    // $A883
    local10 = *(word*)(local11);    // $A886
    local7 = 0;    // $A888
    phi_val_a8ae = 0;    // $A88A
    while (((unsigned)local9 < (unsigned)local8)) {    // $A8AE
        local6 = *(byte*)((*(word*)(local11) + 8));    // $A891
        if (arg2) {    // $A893
        local6 = (local6 + *(byte*)((*(word*)(local11) + 9)));    // $A89D
        }
L_A89E:
        if (((unsigned)local7 < (unsigned)local6)) {    // $A8A1
        local7 = local6;    // $A8A5
        local10 = *(word*)(local11);    // $A8A8
        }
L_A8A9:
        local11 = (local11 + 2);    // $A8AB
        phi_val_a8ae = (local9 + 1);    // $A8AD
        local9 = phi_val_a8ae;    // $A8AE
    }
    return local10;    // $A8B6
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank03.asm sub $A8B7
// $A8B7 select_officer_filtered_paged
// (body @ $A8BC)

word select_officer_filtered_paged(word arg1, word arg2, word arg3) {
    local11 = (fp - 74);    // $A8BF
    *(word*)(fp - 78) = build_officer_list(arg2, local11, deref_word);    // $A8C9
    *(word*)(fp - 78) = (*(word*)(fp - 78) - list_filter_out(local11, arg3));    // $A8D5
    if (!(*(word*)(fp - 78))) return 0;    // $A8D9
    list_page = 0;    // $A8DF
    list_page_max = ((unsigned)(*(word*)(fp - 78) - 1) / (unsigned)13);    // $A8E7
    if (list_page_max) {    // $A8ED
    phi_push_a8f6 = 13;    // $A8F1
    } else {
    phi_push_a8f6 = *(word*)(fp - 78);    // $A8F4
    }
L_A8F6:
    phi_a8f9_0 = local11;    // $A8F8
    phi_a8f9_1 = 1;    // $A8F8
    phi_a8f9_2 = phi_push_a8f6;    // $A8F8
L_A8F9:
L_A8FD:
    sub_83C0(phi_a8f9_0, phi_a8f9_1, phi_a8f9_2);    // $A8F9
    msgbox_de54();    // $A8FD
    draw_label_de6c(arg1);    // $A901
    if (((unsigned)list_page_max > (unsigned)list_page)) {    // $A90C
    } else {
    }
L_A91D:
    *(word*)(fp - 80) = (*(word*)(fp - 78) - (list_page_max * 13));    // $A91D
    *(word*)(fp - 76) = grid_select(*(word*)(fp - 80), 3, 5, 0, 1, 13);    // $A931
    if ((*(word*)(fp - 76) != 1)) {    // $A938
    *(word*)(fp - 76) = ((list_page * 13) + *(word*)(fp - 76));    // $A943
    }
L_A945:
    if (!((*(word*)(fp - 76) != 1))) goto L_A95C;    // $A94A
    if (!(((unsigned)*(word*)(fp - 76) >= (unsigned)1))) goto L_A8FD;    // $A951
    if (!(((unsigned)*(word*)(fp - 76) <= (unsigned)*(word*)(fp - 78)))) goto L_A8FD;    // $A959
L_A95C:
    if (!((*(word*)(fp - 76) == 1))) goto L_A9EF;    // $A961
    if (!(list_page_max)) goto L_A9ED;    // $A967
    set_cursor_xy(3, 19);    // $A96D
L_A978:
    render_text(msg_change);    // $A974
    if (input_pending()) goto L_A978;    // $A97B
    menu_init_flag = 0;    // $A97F
    *(word*)(fp - 76) = grid_select(1, 2, 19, 0, 0, 1);    // $A994
    syscall_invoke_struct(7, 3, 19, 6, 1, 0, 0);    // $A99E
    if ((!((*(word*)(fp - 76) != 1)))) return 0;    // $A9A7
    list_page = (list_page + 1);    // $A9B0
    if (((unsigned)list_page > (unsigned)list_page_max)) {    // $A9BA
    list_page_max = 0;    // $A9BE
    }
L_A9C1:
    if (((unsigned)list_page_max > (unsigned)list_page)) {    // $A9C8
    phi_push_a9d9 = 13;    // $A9CC
    } else {
    phi_push_a9d9 = (*(word*)(fp - 78) - (list_page_max * 13));    // $A9D8
    }
L_A9D9:
    phi_a8f9_0 = ((list_page * 26) + local11);    // $A9EA
    phi_a8f9_1 = ((list_page * 13) + 1);    // $A9EA
    phi_a8f9_2 = phi_push_a9d9;    // $A9EA
    goto L_A8F9;    // $A9EA
L_A9ED:
    return 0;    // $A9EE
L_A9EF:
    return *(word*)((((*(word*)(fp - 76) - 1) << 1) + local11));    // $A9F6
    }
    }
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank03.asm sub $A9F7
// $A9F7 cmd_make_ships
// (body @ $A9FC)

word cmd_make_ships(word arg1) {
    local11 = build_officer_list(arg1, officer_list_buf, deref_word);    // $AA07
    local9 = count_unready_officers(arg1, local11);    // $AA0E
    msgbox_de54();    // $AA0F
    if (all_officers_ready(arg1, local11)) {    // $AA18
    draw_label_de6c(msg_everyone_already_has_a_ship);    // $AA1E
    return 255;    // $AA25
    }
L_AA26:
    local6 = pick_highest_stat_officer(arg1, 0);    // $AA2C
    if (((unsigned)arg1->gold < (unsigned)ship_unit_cost(arg1, local6))) {    // $AA39
    show_msg_a7de(0);    // $AA44
    return 255;    // $AA4B
    }
L_AA4C:
L_AA51:
    sub_8B5B(1);    // $AA4D
    msgbox_de54();    // $AA51
    local6 = select_officer_filtered_paged(0x9F46, arg1, can_buy_ship);    // $AA5F
    if (select_officer_filtered_paged(0x9F46, arg1, can_buy_ship)) goto L_AA77;    // $AA60
    sub_8B5B(0);    // $AA64
    show_msg_a7e3();    // $AA6F
    return 255;    // $AA76
L_AA77:
    if (!(recruit_officer_ui(local6, 5))) goto L_AA51;    // $AA84
    sub_8B5B(0);    // $AA88
    local7 = ship_unit_cost(arg1, local6);    // $AA92
    if (((unsigned)arg1->gold < (unsigned)local7)) {    // $AA98
    show_msg_a7de(0);    // $AAA3
    return 255;    // $AAAA
    }
L_AAAB:
    msgbox_de54();    // $AAAB
    local9 = min16((((unsigned)(*(byte*)((local6 + 8)) + -60) / (unsigned)10) + 1), local9);    // $AABC
    local9 = min16(((unsigned)arg1->gold / (unsigned)local7), local9);    // $AAC8
    local10 = prompt_number(msg_make_how_many_ships, 1, local9);    // $AAD2
    if ((prompt_number(msg_make_how_many_ships, 1, local9) == 1)) {    // $AAD6
    show_msg_a7e3();    // $AAE0
    return 255;    // $AAE7
    }
L_AAE8:
    local7 = (local7 * local10);    // $AAEC
    msgbox_de54();    // $AAED
    draw_titled_de64(msg_it_will_require_gold, local7);    // $AAF4
    if (((unsigned)arg1->gold < (unsigned)local7)) {    // $AAFD
    show_msg_a7de(0);    // $AB08
    return 255;    // $AB0F
    }
L_AB10:
    if (confirm_dialog_de3a()) goto L_AB25;    // $AB13
    show_msg_a7e3();    // $AB1D
    return 255;    // $AB24
L_AB25:
    sub_8B5B(1);    // $AB26
    local4 = 0x7B00;    // $AB2D
    local8 = build_officer_list(arg1, local4, deref_word);    // $AB37
    list_page = 0;    // $AB39
    sel_officer = 0;    // $AB3C
    list_page_max = ((unsigned)(local8 - 1) / (unsigned)13);    // $AB43
    draw_officer_roster_sel(local4, 1, (list_page_max ? 13 : local8));    // $AB5B
    goto L_ABA9;    // $AB5F
L_AB62:
    draw_titled_de64(msg_tremaining, local10);    // $AB66
    msgbox_de54();    // $AB6A
    local5 = select_officer_paged(0, local4, local8);    // $AB7B
    if (!(select_officer_paged(0, local4, local8))) goto L_AB62;    // $AB7C
    if ((*(byte*)((local5 + 17)) & 64)) goto L_AB62;    // $AB86
    *(byte*)((local5 + 17)) = (*(byte*)((local5 + 17)) | 64);    // $AB92
    menu_init_flag = 1;    // $AB94
    draw_roster_cursor(sel_officer, 1);    // $ABA2
    local10 = (local10 - 1);    // $ABA8
L_ABA9:
    if (local10) goto L_AB62;    // $ABAA
    menu_init_flag = 0;    // $ABAE
    sub_word_saturating((arg1 + 6), local7);    // $ABB5
    sub_8C51(local6, 5);    // $ABBB
    sub_8C89(local6, 5);    // $ABC1
    return 5;    // $ABC6
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank03.asm sub $ABC7
// $ABC7 weapon_batch_cost
// (body @ $ABCC)

word weapon_batch_cost(word arg1, word arg2) {
    local11 = ((*(byte*)((arg1 + 1)) + *(byte*)((arg1 + 2))) << 1);    // $ABD6
    return (muldiv(list_sum_field16(arg2), 5, local11) + 1);    // $ABE4
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank03.asm sub $ABE5
// $ABE5 max_weapons_makeable
// (body @ $ABEA)

word max_weapons_makeable(word arg1, word arg2) {
    local11 = ((*(byte*)((arg1 + 1)) + *(byte*)((arg1 + 2))) << 1);    // $ABF4
    local10 = (100 - *(byte*)((arg2 + 19)));    // $ABFE
    return min16((muldiv((list_sum_field16(arg2) * 5), local10, local11) + 1), arg2->field_10);    // $AC17
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank03.asm sub $AC18
// $AC18 cmd_make_weapons
// (body @ $AC1D)

word cmd_make_weapons(word arg1) {
    msgbox_de54();    // $AC1D
    if (list_sum_field16(arg1)) goto L_AC39;    // $AC25
    show_msg_a7de(16);    // $AC31
    return 255;    // $AC38
L_AC39:
    if ((*(byte*)((arg1 + 19)) == 100)) {    // $AC40
    show_msg_a7de(17);    // $AC4C
    return 255;    // $AC53
    }
L_AC54:
    local11 = pick_highest_stat_officer(arg1, 1);    // $AC5A
    local10 = (local11 + 7);    // $AC5D
    *(word*)(fp - 9) = weapon_batch_cost(local10, arg1);    // $AC64
    if (((unsigned)arg1->field_10 < (unsigned)*(word*)(fp - 9))) {    // $AC6C
    show_msg_a7de(18);    // $AC78
    return 255;    // $AC7F
    }
L_AC80:
    sub_8B5B(1);    // $AC81
    do {    // $AC85
        msgbox_de54();    // $AC85
        local11 = select_officer_filtered_paged(0x9F46, arg1, can_make_weapons);    // $AC93
        if (select_officer_filtered_paged(0x9F46, arg1, can_make_weapons)) goto L_ACAB;    // $AC94
        sub_8B5B(0);    // $AC98
        show_msg_a7e3();    // $ACA3
        return 255;    // $ACAA
L_ACAB:
    } while (!(recruit_officer_ui(local11, 6)));    // $ACB8
    sub_8B5B(0);    // $ACBC
    local10 = (local11 + 7);    // $ACC2
    *(word*)(fp - 9) = weapon_batch_cost(local10, arg1);    // $ACC9
    if (((unsigned)arg1->field_10 < (unsigned)*(word*)(fp - 9))) {    // $ACD1
    show_msg_a7de(18);    // $ACDD
    return 255;    // $ACE4
    }
L_ACE5:
    msgbox_de54();    // $ACE5
    *(word*)(fp - 11) = prompt_number(msg_use_how_muchmetal, *(word*)(fp - 9), max_weapons_makeable(local10, arg1));    // $ACF8
    if ((prompt_number(msg_use_how_muchmetal, *(word*)(fp - 9), max_weapons_makeable(local10, arg1)) == 1)) {    // $ACFD
    show_msg_a7e3();    // $AD07
    return 255;    // $AD0E
    }
L_AD0F:
    *(byte*)(fp - 5) = (*(byte*)((local10 + 1)) + *(byte*)((local10 + 2)));    // $AD18
    *(word*)(fp - 7) = (muldiv(*(word*)(fp - 11), *(byte*)(fp - 5), 250) + 1);    // $AD29
    *(word*)(fp - 7) = muldiv(*(word*)(fp - 7), 100, list_sum_field16(arg1));    // $AD39
    add_byte_clamped((arg1 + 19), *(word*)(fp - 7), 100);    // $AD44
    sub_word_saturating((arg1 + 10), *(word*)(fp - 11));    // $AD4D
    msgbox_de54();    // $AD51
    draw_titled_de64(msg_arms_is_now, *(byte*)((arg1 + 19)));    // $AD5C
    sub_8C51(local11, 6);    // $AD62
    sub_8C89(local11, 6);    // $AD68
    return 6;    // $AD6D
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank03.asm sub $AD6E
// $AD6E cmd_make
// (body @ $AD73)

word cmd_make(word arg1) {
    draw_label_de6c(msg_do_which_bd38);    // $AD76
    local11 = list_select(3, 2, 1, 1);    // $AD89
    if ((list_select(3, 2, 1, 1) == 1)) {    // $AD8D
    show_msg_a7e3();    // $AD97
    return 255;    // $AD9E
    }
L_AD9F:
    msgbox_de5c();    // $AD9F
    draw_label_de6c(*(word*)((((local11 - 1) << 1) + 0xBD49)));    // $ADAB
    local10 = build_officer_list(arg1, officer_list_buf, deref_word);    // $ADBA
    local10 = (local10 - list_filter_out(officer_list_buf, ((local11 == 1) ? can_buy_ship : can_make_weapons)));    // $ADD5
    if (local10) goto L_ADEB;    // $ADD7
    show_msg_a7de(19);    // $ADE3
    return 255;    // $ADEA
L_ADEB:
    if ((local11 == 1)) {    // $ADEE
    phi_val_ae04 = cmd_make_ships(arg1);    // $ADF6
    } else {
    if ((local11 != 2)) goto L_AE05;    // $ADFC
    phi_val_ae04 = cmd_make_weapons(arg1);    // $AE00
    }
L_AE04:
    local9 = phi_val_ae04;    // $AE04
L_AE05:
    return local9;    // $AE06
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank03.asm sub $AE07
// $AE07 count_own_prefectures
// (body @ $AE0C)

word count_own_prefectures(word arg1) {
    local11 = 0x733A;    // $AE0F
    local9 = 0;    // $AE11
    local10 = 49;    // $AE14
    do {    // $AE15
        if (officers_same_sub3(arg1, local11)) {    // $AE1B
        local9 = (local9 + 1);    // $AE20
        }
L_AE21:
        local11 = (local11 + 24);    // $AE24
        local10 = (local10 - 1);    // $AE27
    } while (local10);    // $AE29
    return local9;    // $AE2D
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank03.asm sub $AE2E
// $AE2E count_ruled_prefectures
// (body @ $AE33)

word count_ruled_prefectures(word arg1) {
    if (((*(byte*)((arg1 + 17)) & 63) != 3)) return 0;    // $AE3C
    local11 = 0x733A;    // $AE44
    local9 = 0;    // $AE46
    local10 = 49;    // $AE49
    do {    // $AE4A
        if (*(word*)((local11 + 22))) {    // $AE4E
        if (*(word*)((local11 + 22))) {    // $AE55
        if (((unsigned)*(byte*)((local11 + 18)) >= (unsigned)40)) {    // $AE5F
        if ((*(byte*)((*(word*)((local11 + 22)) + 3)) == ((unsigned)(arg1 - 0x6005) / (unsigned)18))) {    // $AE73
        local9 = (local9 + 1);    // $AE78
        }
        }
        }
        }
L_AE79:
        local11 = (local11 + 24);    // $AE7C
        local10 = (local10 - 1);    // $AE7F
    } while (local10);    // $AE81
    return local9;    // $AE85
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank03.asm sub $AE86
// $AE86 prefecture_has_slots
// (body @ $AE8B)

word prefecture_has_slots(word arg1, word arg2) {
    return ((unsigned)(list_count(arg1) + arg2) <= (unsigned)(call_in_bank(2, 240, cmd_dispatch, arg1) * 5));    // $AEA3
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank03.asm sub $AEA4
// $AEA4 can_move_hero_to
// (body @ $AEA9)

word can_move_hero_to(word arg1, word arg2) {
    if (((arg1 == arg2))) return 0;    // $AEAC
    if (!(arg2->subordinate)) return 1;    // $AEB5
    if (!(!(officers_same_sub3(arg1, arg2)))) return 1;    // $AEC0
    return 0;    // $AEC6
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank03.asm sub $AEC7
// $AEC7 check_not_captured
// (body @ $AECC)

word check_not_captured(word arg1) {
    if (sub_932A(arg1)) {    // $AED1
    sub_8B5B(0);    // $AED5
    show_msg_a7de(20);    // $AEE2
    return 0;    // $AEE7
    }
L_AEE8:
    return 1;    // $AEE9
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank03.asm sub $AEEA
// $AEEA can_receive_hero
// (body @ $AEEF)

word can_receive_hero(word arg1, word arg2) {
    if (((arg1 == arg2))) return 0;    // $AEF2
    if (!(arg2->subordinate)) return 0;    // $AEFB
    if (!(!(officers_same_sub3(arg1, arg2)))) return 1;    // $AF06
    return 0;    // $AF0C
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank03.asm sub $AF0D
// $AF0D prompt_gold_food_amounts
// (body @ $AF12)

word prompt_gold_food_amounts(word arg1, word arg2, word arg3, word arg4) {
    *(word*)(arg3) = 0;    // $AF14
    *(word*)(arg4) = 0;    // $AF17
    if (arg1->gold) {    // $AF1B
    msgbox_de54();    // $AF1E
    local11 = min16(arg1->gold, (0x270F - arg2->gold));    // $AF33
    *(word*)(arg3) = prompt_number(msg_gold, 0, local11);    // $AF3E
    if ((prompt_number(msg_gold, 0, local11) == 1)) {    // $AF42
    show_msg_a7e3();    // $AF4C
    return 0;    // $AF51
    }
    }
L_AF52:
    if (arg1->food) {    // $AF55
    msgbox_de54();    // $AF58
    local11 = min16(arg1->food, (0x270F - arg2->food));    // $AF6D
    *(word*)(arg4) = prompt_number(msg_food, 0, local11);    // $AF78
    if ((prompt_number(msg_food, 0, local11) == 1)) {    // $AF7C
    show_msg_a7e3();    // $AF86
    return 0;    // $AF8B
    }
    }
L_AF8C:
    return 1;    // $AF8D
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank03.asm sub $AF8E
// $AF8E cmd_move_hero
// (body @ $AF93)

word cmd_move_hero(word arg1) {
    *(word*)(fp - 94) = msg_move_who;    // $AF96
    if (!(sub_is_type3(arg1))) goto L_AFE4;    // $AF9D
    if ((count_own_prefectures(arg1) == 1)) {    // $AFA7
    local11 = arg1;    // $AFAB
L_AFAC:
    draw_format(0xBE3D, (((unsigned)(local11 - 0x733A) / (unsigned)24) + 1));    // $AFB9
    } else {
    local11 = select_officer_grid(3, arg1, officers_same_sub3, 1);    // $AFD1
    if (select_officer_grid(3, arg1, officers_same_sub3, 1)) goto L_AFAC;    // $AFD2
    show_msg_a7e3();    // $AFDC
    return 255;    // $AFE3
L_AFE4:
    local11 = arg1;    // $AFE5
    }
L_AFE6:
    if (!(check_not_captured(local11))) return 255;    // $AFEB
    local10 = select_officer_grid(4, local11, record_list_has, 0);    // $B003
    if (!(select_officer_grid(4, local11, record_list_has, 0))) goto L_B010;    // $B004
    if (can_move_hero_to(local11, local10)) goto L_B01F;    // $B00D
L_B010:
    show_msg_a7e3();    // $B017
    return 255;    // $B01E
L_B01F:
    if (!(check_not_captured(local10))) return 255;    // $B024
    if (prefecture_has_slots(local10, 1)) goto L_B048;    // $B031
    msgbox_de54();    // $B034
    show_msg_a7de(21);    // $B040
    return 255;    // $B047
L_B048:
    local9 = (fp - 76);    // $B04B
    *(word*)(fp - 78) = sub_8E5C(*(word*)(fp - 94), local11, local9, 7, ((call_in_bank(2, 240, cmd_dispatch, local10) * 5) - list_count(local10)));    // $B06C
    if (sub_8E5C(*(word*)(fp - 94), local11, local9, 7, ((call_in_bank(2, 240, cmd_dispatch, local10) * 5) - list_count(local10)))) goto L_B080;    // $B06E
    show_msg_a7e3();    // $B078
    return 255;    // $B07F
L_B080:
    if (prefecture_has_slots(local10, *(word*)(fp - 78))) goto L_B095;    // $B087
    draw_label_de6c(msg_there_are_too_many_heroesin);    // $B08D
    return 255;    // $B094
L_B095:
    if (!(prompt_gold_food_amounts(local11, local10, (fp - 80), (fp - 82)))) return 255;    // $B0A3
    *(word*)(fp - 88) = list_sum_field16(local10);    // $B0AF
    *(word*)(fp - 86) = 0;    // $B0B2
    if ((!(*(word*)((local11 + 22))) || !(((unsigned)*(byte*)((local11 + 18)) >= (unsigned)40)))) {    // $B0C2
    } else {
    }
L_B0CA:
    *(word*)(fp - 92) = 1;    // $B0CA
    while (*(word*)(fp - 78)) {    // $B108
        *(word*)(fp - 86) = (*(word*)(fp - 86) + *(byte*)((*(word*)(local9) + 16)));    // $B0D8
        list_relink_u0_i0(local11, local10, *(word*)(local9));    // $B0DF
        *(byte*)((*(word*)(local9) + 4)) = ((unsigned)(local10 - 0x733A) / (unsigned)24);    // $B0EF
        sub_8C51(*(word*)(local9), 7);    // $B0F4
        sub_8C89(*(word*)(local9), 7);    // $B0FC
        local9 = (local9 + 2);    // $B102
        *(word*)(fp - 78) = (*(word*)(fp - 78) - 1);    // $B106
    }
    *(byte*)((local10 + 19)) = blend_pct_clamped100(*(byte*)((local11 + 19)), *(word*)(fp - 86), *(byte*)((local10 + 19)), *(word*)(fp - 88));    // $B123
    *(byte*)((local10 + 20)) = blend_pct_clamped100(*(byte*)((local11 + 20)), *(word*)(fp - 86), *(byte*)((local10 + 20)), *(word*)(fp - 88));    // $B13A
    reorg_officer_subs(local11);    // $B143
    reorg_officer_subs(local10);    // $B14F
    if (list_sum_field16(local11)) goto L_B167;    // $B158
    *(byte*)((local11 + 19)) = 0;    // $B160
    *(byte*)((local11 + 20)) = 0;    // $B166
L_B167:
    if (list_sum_field16(local10)) {    // $B16C
    if (((unsigned)*(byte*)((local10 + 19)) < (unsigned)15)) {    // $B175
    *(byte*)((local10 + 19)) = 15;    // $B17D
    }
L_B17E:
    if (((unsigned)*(byte*)((local10 + 20)) < (unsigned)15)) {    // $B184
    *(byte*)((local10 + 20)) = 15;    // $B18C
    }
    }
L_B18D:
    sub_word_saturating((local11 + 6), *(word*)(fp - 80));    // $B192
    sub_word_saturating((local11 + 8), *(word*)(fp - 82));    // $B19B
    add_word_clamped((local10 + 6), *(word*)(fp - 80), 0x270F);    // $B1A7
    add_word_clamped((local10 + 8), *(word*)(fp - 82), 0x270F);    // $B1B3
    if (*(word*)((local11 + 22))) goto L_B1E5;    // $B1BB
    if (*(word*)(fp - 92)) {    // $B1C0
    }
L_B1D6:
    sub_word_saturating(((*(byte*)((*(word*)((local10 + 22)) + 3)) * 18) + 0x6013), 12);    // $B1D2
    *(byte*)((((unsigned)(local11 - 0x733A) / (unsigned)24) + 0x7290)) = 0;    // $B1E4
L_B1E5:
    msgbox_de5c();    // $B1E5
    return 7;    // $B1E9
    }
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank03.asm sub $B1EA
// $B1EA has_any_supply
// (body @ $B1EF)

word has_any_supply(word arg1) {
    if (arg1->gold) goto L_B21E;    // $B1F2
    if (arg1->food) goto L_B21E;    // $B1F8
    if (arg1->field_10) goto L_B21E;    // $B1FE
    if (arg1->metal) goto L_B21E;    // $B204
    sub_8B5B(0);    // $B208
    msgbox_de54();    // $B20C
    show_msg_a7de(22);    // $B218
    return 0;    // $B21D
L_B21E:
    return 1;    // $B21F
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank03.asm sub $B220
// $B220 supplies_maxed
// (body @ $B225)

word supplies_maxed(word arg1) {
    if ((arg1->gold == 0x270F)) {    // $B22C
    if ((arg1->food == 0x270F)) {    // $B236
    if ((arg1->field_10 == 0x03E7)) {    // $B240
    if ((arg1->metal == 0x03E7)) {    // $B24A
    msgbox_de54();    // $B24D
    show_msg_a7de(23);    // $B259
    return 0;    // $B25E
    }
    }
    }
    }
L_B25F:
    return 1;    // $B260
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank03.asm sub $B261
// $B261 transfer_supplies
// (body @ $B266)

word transfer_supplies(word arg1, word arg2, word arg3) {
    local9 = 0;    // $B267
    local8 = 0;    // $B269
    if (!(prompt_gold_food_amounts(arg1, arg2, &local11, &local10))) return 255;    // $B278
    if (arg1->field_10) {    // $B282
    msgbox_de54();    // $B285
    local7 = min16(arg1->field_10, (0x03E7 - arg2->field_10));    // $B29A
    local9 = prompt_number(msg_metal_be76, 0, local7);    // $B2A4
    if ((prompt_number(msg_metal_be76, 0, local7) == 1)) {    // $B2A8
    show_msg_a7e3();    // $B2B2
    return 255;    // $B2B9
    }
    }
L_B2BA:
    if (arg1->metal) {    // $B2BD
    msgbox_de54();    // $B2C0
    local7 = min16(arg1->metal, (0x03E7 - arg2->metal));    // $B2D5
    local8 = prompt_number(0xBE7C, 0, local7);    // $B2DF
    if ((prompt_number(0xBE7C, 0, local7) == 1)) {    // $B2E3
    show_msg_a7e3();    // $B2ED
    return 255;    // $B2F4
    }
    }
L_B2F5:
    msgbox_de54();    // $B2F5
    if (confirm_dialog_de3a()) goto L_B30D;    // $B2FB
    show_msg_a7e3();    // $B305
    return 255;    // $B30C
L_B30D:
    sub_word_saturating((arg1 + 6), local11);    // $B311
    sub_word_saturating((arg1 + 8), local10);    // $B319
    sub_word_saturating((arg1 + 10), local9);    // $B321
    sub_word_saturating((arg1 + 12), local8);    // $B329
    local7 = ((rand_mod(6) + *(byte*)((arg3 + 9))) + 95);    // $B33A
    add_word_clamped((arg2 + 6), muldiv(local11, local7, 200), 0x270F);    // $B34B
    add_word_clamped((arg2 + 8), muldiv(local10, local7, 200), 0x270F);    // $B35F
    add_word_clamped((arg2 + 10), muldiv(local9, local7, 200), 0x03E7);    // $B373
    add_word_clamped((arg2 + 12), muldiv(local8, local7, 200), 0x03E7);    // $B387
    return 8;    // $B38C
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank03.asm sub $B38D
// $B38D neighbor_occupied
// (body @ $B392)

word neighbor_occupied(word arg1) {
    get_prefecture_adjacency(arg1, &local7);    // $B39E
    phi_val_b3a5 = &local7;    // $B3A2
L_B3A5:
    local11 = phi_val_b3a5;    // $B3A5
    if ((*(byte*)(local11) == 255)) return 0;    // $B3AC
    if (!(!((officers_same_sub3(arg1, ((*(byte*)(local11) * 24) + 0x733A)) || !(*(word*)(((*(byte*)(local11) * 24) + 0x7350))))))) return 1;    // $B3CD
    phi_val_b3a5 = (local11 + 1);    // $B3D4
    goto L_B3A5;    // $B3D4
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank03.asm sub $B3D7
// $B3D7 check_can_move_out
// (body @ $B3DC)

word check_can_move_out(word arg1) {
    if (check_not_captured(arg1)) goto L_B3EB;    // $B3E1
    sub_8B5B(0);    // $B3E5
    return 0;    // $B3EA
L_B3EB:
    if (neighbor_occupied(arg1)) goto L_B41E;    // $B3F0
    if (((unsigned)count_officers_in_city(((*(byte*)((arg1->subordinate + 3)) * 18) + 0x6005)) <= (unsigned)1)) {    // $B407
    sub_8B5B(0);    // $B40B
    show_msg_a7de(24);    // $B418
    return 0;    // $B41D
    }
L_B41E:
    return 1;    // $B41F
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank03.asm sub $B420
// $B420 cmd_move_supplies
// (body @ $B425)

word cmd_move_supplies(word arg1) {
    if ((count_own_prefectures(arg1) == 1)) {    // $B42C
    show_msg_a7de(24);    // $B438
    return 255;    // $B43F
    }
L_B440:
    if (sub_is_type3(arg1)) {    // $B445
    local11 = select_officer_grid(3, arg1, officers_same_sub3, 1);    // $B459
    if (select_officer_grid(3, arg1, officers_same_sub3, 1)) goto L_B46C;    // $B45A
    show_msg_a7e3();    // $B464
    return 255;    // $B46B
L_B46C:
    draw_format(0xBE80, (((unsigned)(local11 - 0x733A) / (unsigned)24) + 1));    // $B479
    } else {
    local11 = arg1;    // $B481
    }
L_B482:
    if (!(has_any_supply(local11))) return 255;    // $B487
    if (!(check_can_move_out(local11))) return 255;    // $B493
    if (!(check_not_captured(local11))) return 255;    // $B49F
    local10 = select_officer_grid(4, local11, 0xA8CB, 0);    // $B4B7
    if (select_officer_grid(4, local11, 0xA8CB, 0)) goto L_B4CA;    // $B4B8
    show_msg_a7e3();    // $B4C2
    return 255;    // $B4C9
L_B4CA:
    if (!(supplies_maxed(local10))) return 255;    // $B4CF
    if (!(check_not_captured(local10))) return 255;    // $B4DB
    sub_8B5B(1);    // $B4E3
    do {    // $B4E7
        msgbox_de54();    // $B4E7
        local9 = sub_8CAA(0x9F46, local11, deref_word, 0x83C0);    // $B4F8
        if (sub_8CAA(0x9F46, local11, deref_word, 0x83C0)) goto L_B510;    // $B4F9
        sub_8B5B(0);    // $B4FD
        show_msg_a7e3();    // $B508
        return 255;    // $B50F
L_B510:
    } while (!(recruit_officer_ui(local9, 8)));    // $B51D
    sub_8B5B(0);    // $B521
    if ((transfer_supplies(local11, local10, local9) != 255)) {    // $B530
    sub_8C51(local9, 8);    // $B535
    sub_8C89(local9, 8);    // $B53B
    return 8;    // $B540
    }
L_B541:
    return 255;    // $B544
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank03.asm sub $B545
// $B545 dissolve_prefecture
// (body @ $B54A)

word dissolve_prefecture(word arg1, word arg2) {
    local9 = ((*(byte*)((arg1 + 4)) * 24) + 0x733A);    // $B554
    try_unlink_0(local9, arg1);    // $B557
    *(byte*)((arg1 + 4)) = 255;    // $B561
    local6 = list_count(local9);    // $B567
    if (((unsigned)list_count(local9) > (unsigned)9)) {    // $B56A
    local6 = 9;    // $B56E
    }
L_B56F:
    local11 = 0x7A64;    // $B572
    if (list_count(local9)) {    // $B578
    sub_8E5C(msg_take_who_with_you, local9, local11, 9, local6);    // $B582
    } else {
    }
L_B58A:
    *(byte*)(fp - 9) = 0;    // $B58A
    *(byte*)&local7 = *(byte*)(fp - 9);    // $B590
    msgbox_de54();    // $B593
    draw_label_de6c(0xBEB5);    // $B599
    if (confirm_dialog_de3a()) goto L_B5C4;    // $B5A0
    show_msg_a7e3();    // $B5AA
    list_prepend_i0(local9, arg1);    // $B5B0
    *(byte*)((arg1 + 4)) = ((unsigned)(local9 - 0x733A) / (unsigned)24);    // $B5BF
    return 255;    // $B5C3
L_B5C4:
    sub_word_saturating((arg1 + 14), (count_ruled_prefectures(arg1) * 12));    // $B5CF
    arg1->field_14 = ((unsigned)arg1->field_14 / (unsigned)2);    // $B5DA
    phi_val_b5de = 0x7A64;    // $B5DB
L_B5DE:
    local11 = phi_val_b5de;    // $B5DE
    if (*(byte*)(fp - 9)) goto L_B61F;    // $B5E2
    local8 = 0x733A;    // $B5E8
    local6 = 0;    // $B5EA
L_B5EB:
    if ((local9 == local8)) goto L_B66C;    // $B5EE
    if (!(officers_same_sub3(local9, local8))) goto L_B66C;    // $B5F7
    local11 = 0x7947;    // $B5FD
    *(byte*)((((unsigned)(local8 - 0x733A) / (unsigned)24) + 0x7290)) = 0;    // $B60C
    *(byte*)(fp - 9) = build_officer_list(local8, local11, deref_word);    // $B616
    if (!(build_officer_list(local8, local11, deref_word))) goto L_B66C;    // $B619
    goto L_B65A;    // $B61C
L_B61F:
    *(byte*)((*(word*)(local11) + 4)) = 255;    // $B626
    try_unlink_0(local9, *(word*)(local11));    // $B62B
    *(byte*)(fp - 9) = (*(byte*)(fp - 9) - 1);    // $B633
    phi_val_b5de = (local11 + 2);    // $B638
    goto L_B5DE;    // $B638
L_B63B:
    assign_officer_prefecture(local8, *(word*)(local11));    // $B646
    *(byte*)((*(word*)(local11) + 13)) = 0;    // $B64F
    local11 = (local11 + 2);    // $B652
    *(byte*)(fp - 9) = (*(byte*)(fp - 9) - 1);    // $B657
L_B65A:
    if (*(byte*)(fp - 9)) goto L_B63B;    // $B65D
L_B66C:
    reorg_officer_subs(local8);    // $B668
    local8 = (local8 + 24);    // $B66F
    local6 = (local6 + 1);    // $B672
    if (((unsigned)local6 < (unsigned)49)) goto L_B5EB;    // $B677
    local11 = 0x7947;    // $B67D
    *(byte*)(fp - 9) = build_officer_list(local9, local11, deref_word);    // $B687
    if (build_officer_list(local9, local11, deref_word)) {    // $B68A
    goto L_B6AF;    // $B68D
L_B690:
    assign_officer_prefecture(local9, *(word*)(local11));    // $B69B
    *(byte*)((*(word*)(local11) + 13)) = 0;    // $B6A4
    local11 = (local11 + 2);    // $B6A7
    *(byte*)(fp - 9) = (*(byte*)(fp - 9) - 1);    // $B6AC
L_B6AF:
    if (*(byte*)(fp - 9)) goto L_B690;    // $B6B2
    }
L_B6C1:
    reorg_officer_subs(local9);    // $B6BD
    local11 = 0x7A64;    // $B6C4
    *(byte*)(fp - 9) = *(byte*)&local7;    // $B6C8
    goto L_B719;    // $B6CB
L_B6CE:
    sub_8C89(*(word*)(local11), 9);    // $B6D2
    list_prepend_i4(arg2, *(word*)(local11));    // $B6DA
    *(byte*)((*(word*)(local11) + 4)) = ((unsigned)(arg2 - 0x733A) / (unsigned)24);    // $B6EA
    local5 = *(word*)(local11);    // $B6ED
    if (((*(byte*)((local5 + 17)) & 63) == 6)) goto L_B70F;    // $B6F7
    if (((*(byte*)((local5 + 17)) & 63) == 7)) goto L_B70F;    // $B703
L_B70F:
    subtract_pct_byte((*(word*)(local11) + 13), 3);    // $B70B
    *(byte*)(fp - 9) = (*(byte*)(fp - 9) - 1);    // $B713
    local11 = (local11 + 2);    // $B718
L_B719:
    if (*(byte*)(fp - 9)) goto L_B6CE;    // $B71C
    *(byte*)((arg1 + 4)) = ((unsigned)(arg2 - 0x733A) / (unsigned)24);    // $B72A
    list_prepend_i4(arg2, arg1);    // $B72D
    local6 = 0;    // $B732
L_B733:
    *(byte*)((((sub_C169(((unsigned)(((*(byte*)((arg1 + 3)) * 18) + 0x6005) - 0x6005) / (unsigned)18)) * 11) + local6) + 0x72C1)) = 0;    // $B753
    *(byte*)(((sub_C169(((unsigned)(((*(byte*)((arg1 + 3)) * 18) + 0x6005) - 0x6005) / (unsigned)18)) + (local6 * 11)) + 0x72C1)) = 0;    // $B776
    local6 = (local6 + 1);    // $B779
    if (((unsigned)local6 < (unsigned)11)) goto L_B733;    // $B77D
    sub_8C89(arg1, 9);    // $B782
    *(byte*)((local9 + 18)) = 0;    // $B78B
    *(byte*)((local9 + 19)) = 0;    // $B791
    *(byte*)((local9 + 20)) = 0;    // $B797
    *(word*)((local9 + 22)) = 0;    // $B79D
    *(word*)(((sub_C169(((unsigned)(arg1 - 0x6005) / (unsigned)18)) << 1) + 0x7259)) = 0;    // $B7B2
    *(word*)(((sub_C169(((unsigned)(arg1 - 0x6005) / (unsigned)18)) << 1) + 0x7243)) = 1;    // $B7C7
    *(byte*)((sub_C169(((unsigned)(arg1 - 0x6005) / (unsigned)18)) + 0x726F)) = 0;    // $B7DB
    draw_officer_status(local9);    // $B7E4
    return 9;    // $B7E9
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank03.asm sub $B7EA
// $B7EA cmd_move_exile
// (body @ $B7EF)

word cmd_move_exile(word arg1) {
    if (sub_is_type3(arg1)) goto L_B80B;    // $B7F4
    msgbox_de54();    // $B7F7
    show_msg_a7de(25);    // $B803
    return 255;    // $B80A
L_B80B:
    msgbox_de54();    // $B80B
    draw_label_de6c(msg_going_into_exile);    // $B811
    if (confirm_dialog_de3a()) goto L_B82A;    // $B818
    show_msg_a7e3();    // $B822
    return 255;    // $B829
L_B82A:
    msgbox_de54();    // $B82A
    local11 = select_officer_grid(5, arg1, record_list_has, 0);    // $B83E
    if (select_officer_grid(5, arg1, record_list_has, 0)) goto L_B851;    // $B83F
    show_msg_a7e3();    // $B849
    return 255;    // $B850
L_B851:
    draw_titled_de64(0xBEB7);    // $B854
    local10 = dissolve_prefecture(arg1->subordinate, local11);    // $B862
    return local10;    // $B864
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank03.asm sub $B865
// $B865 cmd_move
// (body @ $B86A)

word cmd_move(word arg1) {
    draw_label_de6c(msg_do_which_bdec);    // $B86D
    local11 = list_select(4, 3, 1, 1);    // $B880
    if ((list_select(4, 3, 1, 1) == 1)) {    // $B884
    show_msg_a7e3();    // $B88E
    return 255;    // $B895
    }
L_B896:
    msgbox_de5c();    // $B896
    draw_label_de6c(*(word*)((((local11 - 1) << 1) + 0xBDFD)));    // $B8A2
    if (!(((unsigned)local11 < (unsigned)3))) goto L_B8C0;    // $B8A9
    if (sub_is_type3(arg1)) goto L_B8C0;    // $B8B1
    if (!(check_can_move_out(arg1))) return 255;    // $B8B9
    return (*(*(word*)((((local11 - 1) << 1) + dispatch_make))))(arg1);    // $B8CB
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank03.asm sub $B8CC
// $B8CC solicit_gold
// (body @ $B8D1)

word solicit_gold(word arg1, word arg2) {
    local8 = (arg2 + 7);    // $B8D3
    local9 = (muldiv(*(byte*)((local8 + 2)), 2, 3) + ((unsigned)*(byte*)((arg1 + 18)) / (unsigned)3));    // $B8E7
    if (roll_percent(local9)) {    // $B8ED
    local10 = (rand_mod(51) + 300);    // $B8F9
    local11 = calc_action_str(arg2, local10);    // $B907
    draw_titled_de64(msg_you_received, local11, msg_gold_bf44);    // $B90F
    add_word_clamped((arg1 + 6), local11, 0x270F);    // $B91A
    sub_byte_saturating((arg1 + 18), ((unsigned)local10 / (unsigned)50));    // $B927
    phi_val_b939 = 16;    // $B92D
    } else {
    draw_label_de6c_2(msg_you_didn_t_receive_anything);    // $B933
    phi_val_b939 = 17;    // $B937
    }
L_B939:
    local7 = phi_val_b939;    // $B939
    sub_byte_saturating((arg1 + 18), (rand_mod(4) + 3));    // $B945
    return local7;    // $B94A
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank03.asm sub $B94B
// $B94B solicit_metal
// (body @ $B950)

word solicit_metal(word arg1, word arg2) {
    *(word*)(fp - 7) = (arg2 + 7);    // $B952
    local10 = (muldiv(*(byte*)((*(word*)(fp - 7) + 2)), 4, 5) + muldiv(*(byte*)((arg1 + 18)), 2, 5));    // $B96D
    if (roll_percent(local10)) {    // $B973
    local11 = (rand_mod(51) + 280);    // $B97F
    *(byte*)(fp - 5) = calc_action_str(arg2, local11);    // $B98D
    draw_titled_de64(msg_you_received, *(byte*)(fp - 5), msg_metal_bf49);    // $B99A
    add_word_clamped((arg1 + 10), *(byte*)(fp - 5), 0x03E7);    // $B9A8
    sub_byte_saturating((arg1 + 18), 5);    // $B9B1
    } else {
    draw_titled_de68(msg_you_didn_t_receive_anything);    // $B9BD
    }
L_B9C3:
    *(word*)(fp - 9) = 17;    // $B9C3
    sub_byte_saturating((arg1 + 18), rand_mod(6));    // $B9CF
    return *(word*)(fp - 9);    // $B9D5
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank03.asm sub $B9D6
// $B9D6 cmd_solicit
// (body @ $B9DB)

word cmd_solicit(word arg1) {
    local8 = (arg1->subordinate && ((unsigned)*(byte*)((arg1 + 18)) >= (unsigned)40));    // $B9F1
    draw_label_de6c(msg_do_which_bec0);    // $B9F5
    local11 = list_select(7, 2, 1, 1);    // $BA08
    if (!((list_select(7, 2, 1, 1) == 1))) goto L_BA1E;    // $BA0C
    show_msg_a7e3();    // $BA16
    return 255;    // $BA1D
L_BA1E:
    if (!(((unsigned)arg1->gold >= (unsigned)0x270F))) goto L_BA3C;    // $BA25
    if ((local11 != 1)) goto L_BA3C;    // $BA2B
    msgbox_de54();    // $BA2E
    draw_label_de6c_2(msg_you_have_already_reachedthe_limit);    // $BA34
    return 255;    // $BA3B
L_BA3C:
    if (!(((unsigned)arg1->field_10 >= (unsigned)0x03E7))) goto L_BA5A;    // $BA43
    if ((local11 != 2)) goto L_BA5A;    // $BA49
    msgbox_de54();    // $BA4C
    draw_label_de6c_2(msg_you_have_already_reachedthe_limit);    // $BA52
    return 255;    // $BA59
L_BA5A:
    msgbox_de5c();    // $BA5A
    draw_label_de6c(*(word*)((((local11 - 1) << 1) + 0xBED4)));    // $BA66
L_BA6F:
    sub_8B5B(1);    // $BA6B
    msgbox_de54();    // $BA6F
    local9 = sub_8CAA(0x9F46, arg1, deref_word, 0x83C0);    // $BA80
    if (sub_8CAA(0x9F46, arg1, deref_word, 0x83C0)) goto L_BA98;    // $BA81
    sub_8B5B(0);    // $BA85
    show_msg_a7e3();    // $BA90
    return 255;    // $BA97
L_BA98:
    if (!(recruit_officer_ui(local9, (local11 + 15)))) goto L_BA6F;    // $BAA7
    if ((local11 != 1)) goto L_BAB9;    // $BAAD
    phi_val_babf = solicit_gold(arg1, local9);    // $BAB6
    goto L_BABF;    // $BAB6
L_BAB9:
    phi_val_babf = solicit_metal(arg1, local9);    // $BABB
L_BABF:
    local10 = phi_val_babf;    // $BABF
    sub_8C51(local9, local10);    // $BAC2
    sub_8C89(local9, local10);    // $BAC8
    if (!(local8)) goto L_BAF4;    // $BACD
    if (!((!(arg1->subordinate) || !(((unsigned)*(byte*)((arg1 + 18)) >= (unsigned)40))))) goto L_BAF4;    // $BADE
L_BAF4:
    sub_word_saturating(((*(byte*)((arg1->subordinate + 3)) * 18) + 0x6013), 12);    // $BAF0
    return local10;    // $BAF5
}
