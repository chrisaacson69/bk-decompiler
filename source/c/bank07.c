// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank07.asm sub $A003
// $A003 cmd_dispatch
// (body @ $A008)

word cmd_dispatch(void) {
    if (!(cur_command)) return debug_menu(cur_prefecture);    // $A00B
    if (((cur_command == 1))) return resolve_prefecture_battle();    // $A01B
    if ((cur_command == 2)) {    // $A027
    local11 = map_focus;    // $A02D
    simulate_auto_battle();    // $A02E
    map_focus = local11;    // $A032
    return 1;    // $A036
    }
L_A037:
    if ((!(((unsigned)cur_command >= (unsigned)5)))) return (*(*(word*)((((cur_command + -3) << 1) + 0xB9F6))))(recruit_flag);    // $A03C
    return (*(*(word*)((((cur_command + -3) << 1) + 0xB9F6))))(recruit_flag);    // $A050
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank07.asm sub $A051
// $A051 max_out_prefecture
// (body @ $A056)

word max_out_prefecture(word arg1) {
    arg1->gold = 0x270F;    // $A05C
    arg1->food = 0x270F;    // $A063
    arg1->field_10 = 0x03E7;    // $A06A
    arg1->metal = 0x03E7;    // $A071
    *(byte*)((arg1 + 19)) = 100;    // $A078
    *(byte*)((arg1 + 20)) = 100;    // $A07F
    local11 = (arg1 + 15);    // $A082
    local10 = 3;    // $A084
    do {    // $A085
        *(byte*)(local11) = 100;    // $A088
        local11 = (local11 + 1);    // $A08B
        local10 = (local10 - 1);    // $A08E
    } while (local10);    // $A090
    return sub_87C6(arg1);    // $A098
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank07.asm sub $A099
// $A099 validate_game_data
// (body @ $A09E)

word validate_game_data(void) {
    *(word*)(fp - 92) = 0;    // $A09F
    local9 = 0x733A;    // $A0A4
    *(word*)(fp - 88) = 49;    // $A0A7
L_A0A9:
    *(word*)(fp - 84) = count_list_next2(local9);    // $A0AE
    if (!(((unsigned)*(word*)(fp - 84) > (unsigned)35))) goto L_A0D1;    // $A0B5
    msgbox_de5c();    // $A0B8
L_A0CE:
    draw_titled_de64(0xB9FA, (((unsigned)(local9 - 0x733A) / (unsigned)24) + 1), *(word*)(fp - 84));    // $A0CA
    goto L_A0CE;    // $A0CE
L_A0D1:
    *(word*)(fp - 84) = list_count(local9);    // $A0D6
    if (!(((unsigned)*(word*)(fp - 84) > (unsigned)(call_in_bank(2, 240, cmd_dispatch, local9) * 5)))) goto L_A18D;    // $A0EB
    msgbox_de5c();    // $A0EE
    draw_titled_de64(0xBA18, (((unsigned)(local9 - 0x733A) / (unsigned)24) + 1), *(word*)(fp - 84));    // $A100
    at_saved_cursor(0, 32);    // $A107
    *(word*)(fp - 86) = 0;    // $A10C
    *(word*)(fp - 82) = 0x6005;    // $A111
    goto L_A17E;    // $A113
L_A116:
    if (!((*(byte*)((*(word*)(fp - 82) + 4)) == ((unsigned)(local9 - 0x733A) / (unsigned)24)))) goto L_A170;    // $A125
    if (!((*(byte*)((*(word*)(fp - 82) + 17)) & 128))) goto L_A170;    // $A131
    if (((*(byte*)((*(word*)(fp - 82) + 17)) & 160) == 160)) goto L_A170;    // $A141
    if (!((!(is_recruitable(*(word*)(fp - 82))) || !((*(byte*)(((*(byte*)((*(word*)(fp - 82) + 3)) * 18) + 0x6016)) & 63))))) goto L_A170;    // $A15C
L_A170:
    draw_titled_de64(0xBA32, ((unsigned)(*(word*)(fp - 82) - 0x6005) / (unsigned)18));    // $A16C
    *(word*)(fp - 86) = (*(word*)(fp - 86) + 1);    // $A173
    *(word*)(fp - 82) = (*(word*)(fp - 82) + 18);    // $A17A
L_A17E:
    if (((unsigned)*(word*)(fp - 86) < (unsigned)255)) goto L_A116;    // $A184
    *(word*)(fp - 92) = 1;    // $A188
L_A18D:
    read_input();    // $A18A
    local9 = (local9 + 24);    // $A190
    *(word*)(fp - 88) = (*(word*)(fp - 88) - 1);    // $A194
    if (*(word*)(fp - 88)) goto L_A0A9;    // $A198
    local9 = 0x733A;    // $A19E
    *(word*)(fp - 88) = 49;    // $A1A1
L_A1A3:
    *(word*)(fp - 82) = *(word*)((local9 + 22));    // $A1A7
    if (!(*(word*)(fp - 82))) goto L_A1E7;    // $A1AB
    if (!((*(byte*)((*(word*)(fp - 82) + 4)) != ((unsigned)(local9 - 0x733A) / (unsigned)24)))) goto L_A1E7;    // $A1BD
    msgbox_de5c();    // $A1C0
    draw_titled_de64(0xBA36, load_char_record(*(word*)(fp - 82)), (*(byte*)((*(word*)(fp - 82) + 4)) + 1), (((unsigned)(local9 - 0x733A) / (unsigned)24) + 1));    // $A1DD
    *(word*)(fp - 92) = 1;    // $A1E2
L_A1E7:
    read_input();    // $A1E4
    local9 = (local9 + 24);    // $A1EA
    *(word*)(fp - 88) = (*(word*)(fp - 88) - 1);    // $A1EE
    if (*(word*)(fp - 88)) goto L_A1A3;    // $A1F2
    *(word*)(fp - 82) = 0x6005;    // $A1F8
    *(word*)(fp - 88) = 255;    // $A1FD
L_A1FF:
    if (!(((unsigned)*(byte*)((*(word*)(fp - 82) + 4)) > (unsigned)48))) goto L_A226;    // $A206
    msgbox_de5c();    // $A209
    draw_titled_de64(0xBA4F, load_char_record(*(word*)(fp - 82)), (*(byte*)((*(word*)(fp - 82) + 4)) + 1));    // $A21C
    *(word*)(fp - 92) = 1;    // $A221
L_A226:
    read_input();    // $A223
    *(word*)(fp - 82) = (*(word*)(fp - 82) + 18);    // $A22A
    *(word*)(fp - 88) = (*(word*)(fp - 88) - 1);    // $A22F
    if (*(word*)(fp - 88)) goto L_A1FF;    // $A233
    local11 = 0;    // $A237
L_A238:
    local10 = ((local11 * 24) + 0x733A);    // $A240
    build_officer_list(local10, (fp - 78), deref_word);    // $A249
    goto L_A287;    // $A250
L_A253:
    *(word*)(fp - 96) = *(word*)(*(word*)(fp - 80));    // $A256
    if (!((*(byte*)((*(word*)((local10 + 22)) + 3)) != *(byte*)((*(word*)(fp - 96) + 3))))) goto L_A284;    // $A265
    msgbox_de5c();    // $A268
    draw_titled_de64(0xBA66, (local11 + 1), load_char_record(*(word*)(*(word*)(fp - 80))));    // $A27A
    *(word*)(fp - 92) = 1;    // $A27F
L_A284:
    read_input();    // $A281
L_A287:
    *(word*)(fp - 80) = (*(word*)(fp - 80) + 2);    // $A287
    if (*(word*)(*(word*)(fp - 80))) goto L_A253;    // $A28C
    local11 = (local11 + 1);    // $A291
    if (((unsigned)local11 < (unsigned)49)) goto L_A238;    // $A296
    *(word*)(fp - 82) = 0x6005;    // $A29C
    *(word*)(fp - 88) = 255;    // $A2A1
L_A2A3:
    if (!(((*(byte*)((*(word*)(fp - 82) + 17)) & 63) == 32))) goto L_A2D4;    // $A2AE
    if (!((*(byte*)((*(word*)(fp - 82) + 17)) & 128))) goto L_A2D4;    // $A2BA
    msgbox_de5c();    // $A2BD
    draw_titled_de64(0xBA7D, load_char_record(*(word*)(fp - 82)));    // $A2CA
    *(word*)(fp - 92) = 1;    // $A2CF
L_A2D4:
    read_input();    // $A2D1
    *(word*)(fp - 82) = (*(word*)(fp - 82) + 18);    // $A2D8
    *(word*)(fp - 88) = (*(word*)(fp - 88) - 1);    // $A2DD
    if (*(word*)(fp - 88)) goto L_A2A3;    // $A2E1
    *(word*)(fp - 88) = 0;    // $A2E5
L_A2E7:
    if ((*(byte*)((*(word*)(fp - 88) + 0x7238)) == 255)) goto L_A330;    // $A2F2
    if (((*(byte*)(((*(byte*)((*(word*)(fp - 88) + 0x7238)) * 18) + 0x6016)) & 63) == 3)) goto L_A330;    // $A309
    msgbox_de5c();    // $A30C
    draw_titled_de64(0xBA91, load_char_record(((*(byte*)((*(word*)(fp - 88) + 0x7238)) * 18) + 0x6005)));    // $A326
    *(word*)(fp - 92) = 1;    // $A32B
L_A330:
    read_input();    // $A32D
    *(word*)(fp - 88) = (*(word*)(fp - 88) + 1);    // $A333
    if (((unsigned)*(word*)(fp - 88) < (unsigned)11)) goto L_A2E7;    // $A339
    *(word*)(fp - 88) = 0;    // $A33D
L_A33F:
    if (!((*(byte*)((*(word*)(fp - 88) + 0x7238)) == 255))) goto L_A369;    // $A34A
    if (!(*(byte*)((*(word*)(fp - 88) + 0x726F)))) goto L_A369;    // $A354
    msgbox_de5c();    // $A357
    draw_titled_de64(0xBAAD, *(word*)(fp - 88));    // $A35F
    *(word*)(fp - 92) = 1;    // $A364
L_A369:
    read_input();    // $A366
    *(word*)(fp - 88) = (*(word*)(fp - 88) + 1);    // $A36C
    if (((unsigned)*(word*)(fp - 88) < (unsigned)11)) goto L_A33F;    // $A372
    *(word*)(fp - 88) = 0;    // $A376
L_A378:
    if (!(((unsigned)*(byte*)((*(word*)(fp - 88) + 0x726F)) > (unsigned)100))) goto L_A397;    // $A382
    msgbox_de5c();    // $A385
    draw_titled_de64(0xBAC7, *(word*)(fp - 88));    // $A38D
    *(word*)(fp - 92) = 1;    // $A392
L_A397:
    read_input();    // $A394
    *(word*)(fp - 88) = (*(word*)(fp - 88) + 1);    // $A39A
    if (((unsigned)*(word*)(fp - 88) < (unsigned)11)) goto L_A378;    // $A3A0
    *(word*)(fp - 94) = 0;    // $A3A4
    *(word*)(fp - 82) = 0x6005;    // $A3A9
    *(word*)(fp - 88) = 255;    // $A3AE
L_A3B0:
    if (!(((*(byte*)((*(word*)(fp - 82) + 17)) & 63) == 3))) goto L_A401;    // $A3BA
    *(word*)(fp - 90) = 0;    // $A3BE
L_A3C0:
    if (!((*(byte*)((*(word*)(fp - 90) + 0x7238)) == ((unsigned)(*(word*)(fp - 82) - 0x6005) / (unsigned)18)))) goto L_A3D9;    // $A3D3
    *(word*)(fp - 94) = 1;    // $A3D7
L_A3D9:
    *(word*)(fp - 90) = (*(word*)(fp - 90) + 1);    // $A3DC
    if (((unsigned)*(word*)(fp - 90) < (unsigned)11)) goto L_A3C0;    // $A3E2
    if (*(word*)(fp - 94)) goto L_A401;    // $A3E7
    msgbox_de5c();    // $A3EA
    draw_titled_de64(0xBAE5, load_char_record(*(word*)(fp - 82)));    // $A3F7
    *(word*)(fp - 92) = 1;    // $A3FC
L_A401:
    read_input();    // $A3FE
    *(word*)(fp - 82) = (*(word*)(fp - 82) + 18);    // $A405
    *(word*)(fp - 88) = (*(word*)(fp - 88) - 1);    // $A40A
    if (*(word*)(fp - 88)) goto L_A3B0;    // $A40E
    if (!((*(word*)(fp - 92) == 1))) goto L_A425;    // $A415
L_A41F:
    draw_titled_de64(msg_entmc_dqqnqrii);    // $A41B
    goto L_A41F;    // $A41F
    phi_ret_a42c = draw_titled_de64(msg_entmc_dqqnqrii);    // $A422
    goto L_A42C;    // $A422
L_A425:
    phi_ret_a42c = draw_titled_de64(0xBB18);    // $A428
L_A42C:
    return phi_ret_a42c;    // $A42C
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank07.asm sub $A42D
// $A42D draw_lord_slots
// (body @ $A432)

word draw_lord_slots(void) {
    clear_status_line();    // $A432
    local10 = 2;    // $A436
    local9 = 16;    // $A439
    local11 = 0;    // $A43B
    do {    // $A43C
        set_cursor_clamped(local10, local9);    // $A43E
        if ((*(byte*)((local11 + 0x7238)) != 255)) {    // $A44C
        draw_format_2x(0xBB2D, (local11 + 1), load_char_record(((*(byte*)((local11 + 0x7238)) * 18) + 0x6005)), *(byte*)((local11 + 0x726F)));    // $A46F
        } else {
        }
L_A480:
        draw_format_2x(0xBB39, (local11 + 1));    // $A47C
        local9 = (local9 + 16);    // $A485
        if (((unsigned)local9 > (unsigned)112)) {    // $A48A
        local10 = 20;    // $A48F
        local9 = 16;    // $A492
        }
L_A493:
        local11 = (local11 + 1);    // $A495
    } while (((unsigned)local11 < (unsigned)11));    // $A499
    return ((unsigned)local11 < (unsigned)11);    // $A49C
        }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank07.asm sub $A49D
// $A49D clear_player_slots
// (body @ $A4A2)

word clear_player_slots(void) {
    local11 = 0;    // $A4A3
    do {    // $A4A4
        player_slots[local11] = 255;    // $A4AD
        local11 = (local11 + 1);    // $A4B0
    } while (((unsigned)local11 < (unsigned)7));    // $A4B4
    return ((unsigned)local11 < (unsigned)7);    // $A4B7
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank07.asm sub $A4B8
// $A4B8 reset_turn_scenario
// (body @ $A4BD)

word reset_turn_scenario(void) {
    turn_counter = 0x0466;    // $A4C0
    scenario = 11;    // $A4C4
    return 11;    // $A4C7
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank07.asm sub $A4C8
// $A4C8 debug_menu
// (body @ $A4CD)

word debug_menu(word arg1) {
    local8 = 0xBB40;    // $A4D0
    local7 = 0xBB64;    // $A4D4
    syscall_invoke_struct(7, 2, 10, 9, 10, 0, 0);    // $A4DC
    draw_format(0xBB76, local8);    // $A4E4
    msgbox_de5c();    // $A4E8
    draw_label_de6c(local7);    // $A4EC
    local10 = grid_select(5, 2, 10, 0, 1, 5);    // $A501
    if ((grid_select(5, 2, 10, 0, 1, 5) == 1)) {    // $A505
    msgbox_de5c();    // $A508
    return 255;    // $A50E
    }
L_A50F:
    if ((local10 == 1)) {    // $A512
    max_out_prefecture(arg1);    // $A516
    } else {
    if ((local10 != 2)) goto L_A529;    // $A520
    validate_game_data();    // $A523
    goto L_A549;    // $A526
L_A529:
    if ((local10 != 3)) goto L_A535;    // $A52C
    draw_lord_slots();    // $A52F
    goto L_A549;    // $A532
L_A535:
    if ((local10 != 4)) goto L_A540;    // $A538
    clear_player_slots();    // $A53B
    return 0;    // $A53F
L_A540:
    if ((local10 != 5)) goto L_A549;    // $A543
    }
L_A549:
    reset_turn_scenario();    // $A546
    msgbox_de5c();    // $A549
    return 255;    // $A54F
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank07.asm sub $A550
// $A550 build_sorted_defenders
// (body @ $A555)

word build_sorted_defenders(void) {
    local11 = build_officer_list(siege_attacker, officer_list_buf, deref_word);    // $A562
    sort_ptrs_by_16(build_officer_list(siege_attacker, officer_list_buf, deref_word));    // $A56B
    return list_array_remove(local11, *(word*)((cell_flags + 3)), 0);    // $A582
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank07.asm sub $A583
// $A583 prefecture_free_slots
// (body @ $A588)

word prefecture_free_slots(word arg1) {
    *(byte*)(fp - 1) = (call_in_bank(2, 240, cmd_dispatch, arg1) * 5);    // $A596
    if (!(arg1->subordinate)) return *(byte*)(fp - 1);    // $A59D
    if (!(!(officers_same_sub3(arg1, siege_attacker)))) return (*(byte*)(fp - 1) - list_count(arg1));    // $A5AC
    return 0;    // $A5BC
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank07.asm sub $A5BD
// $A5BD any_neighbor_has_room
// (body @ $A5C2)

word any_neighbor_has_room(void) {
    phi_val_a5df = siege_adjacency;    // $A5C5
    while ((*(byte*)(local11) != 255)) {    // $A5DF
        if ((!(((unsigned)prefecture_free_slots(((*(byte*)(local11) * 24) + 0x733A)) <= (unsigned)0)))) return 1;    // $A5D8
        phi_val_a5df = (local11 + 1);    // $A5DE
        local11 = phi_val_a5df;    // $A5DF
    }
    return 0;    // $A5EA
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank07.asm sub $A5EB
// $A5EB drain_troops_10
// (body @ $A5F0)

word drain_troops_10(word arg1) {
    local11 = (arg1 + 5);    // $A5F2
    phi_ret_a60b = ((unsigned)*(byte*)(local11) > (unsigned)10);    // $A5F7
    if (phi_ret_a60b) {    // $A5F7
    *(byte*)(local11) = (*(byte*)(local11) - min16(10, (*(byte*)(local11) + -10)));    // $A60A
    phi_ret_a60b = *(byte*)(local11);    // $A60A
    }
L_A60B:
    return phi_ret_a60b;    // $A60B
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank07.asm sub $A60C
// $A60C select_pursuit_officers
// (body @ $A611)

word select_pursuit_officers(void) {
    local6 = (sum_officer_field(0, 1) + 1);    // $A61F
    local8 = min16(list_sum_field16(siege_attacker), min16(((unsigned)(*(word*)((cell_flags + 5)) * 3) >> 1), (local6 << 1)));    // $A63E
    build_sorted_defenders();    // $A63F
    local11 = 0;    // $A643
    local7 = 0;    // $A645
    phi_val_a692 = 0x7949;    // $A649
    goto L_A692;    // $A649
L_A64C:
    if (!(officer_stat_meets(local10, 30))) goto L_A690;    // $A65A
    *(byte*)((local10 + 5)) = (*(byte*)((local10 + 5)) - 10);    // $A664
    *(byte*)((find_roster_node(local10) + 2)) = (*(byte*)((find_roster_node(local10) + 2)) | 16);    // $A678
    local11 = (local11 + 1);    // $A67B
    local7 = (local7 + *(byte*)((local10 + 16)));    // $A683
    if (((unsigned)local11 >= (unsigned)10)) goto L_A699;    // $A687
    if (((unsigned)local7 > (unsigned)local8)) goto L_A699;    // $A68D
L_A690:
    phi_val_a692 = (local9 + 2);    // $A691
L_A692:
    local9 = phi_val_a692;    // $A692
    local10 = *(word*)(local9);    // $A695
    if (*(word*)(local9)) goto L_A64C;    // $A696
L_A699:
    if (!((((unsigned)local11 >= (unsigned)10) || (((unsigned)local7 > (unsigned)local8) || ((unsigned)local7 > (unsigned)local6))))) goto L_A6AC;    // $A6A8
    return ((unsigned)local7 > (unsigned)local6);    // $A6AB
L_A6AC:
    local4 = find_roster_node(officer_list_buf);    // $A6BA
    local5 = *(byte*)((officer_list_buf + 16));    // $A6C1
    phi_ret_a6e0 = ((unsigned)local5 > (unsigned)((unsigned)local6 >> 2));    // $A6CD
    if (!((!(local11) || phi_ret_a6e0))) goto L_A6E0;    // $A6CD
    *(byte*)((local4 + 2)) = (*(byte*)((local4 + 2)) | 16);    // $A6D8
    phi_ret_a6e0 = drain_troops_10(officer_list_buf);    // $A6DC
L_A6E0:
    return phi_ret_a6e0;    // $A6E0
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank07.asm sub $A6E1
// $A6E1 transfer_war_spoils
// (body @ $A6E6)

word transfer_war_spoils(word arg1) {
    local9 = *(byte*)((*(word*)((cell_flags + 3)) + 9));    // $A6ED
    local11 = min16((0x270F - arg1->gold), muldiv(*(word*)((siege_attacker + 6)), local9, 200));    // $A70B
    local10 = min16((0x270F - arg1->food), muldiv(*(word*)((siege_attacker + 8)), local9, 200));    // $A729
    arg1->gold = (arg1->gold + local11);    // $A731
    arg1->food = (arg1->food + local10);    // $A739
    *(word*)((siege_attacker + 6)) = (*(word*)((siege_attacker + 6)) - local11);    // $A743
    *(word*)((siege_attacker + 8)) = (*(word*)((siege_attacker + 8)) - local11);    // $A74D
    return *(word*)((siege_attacker + 8));    // $A74E
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank07.asm sub $A74F
// $A74F find_prefecture_with_room
// (body @ $A754)

word find_prefecture_with_room(void) {
    if ((!(((unsigned)count_list_next2(siege_attacker) >= (unsigned)35)))) return *(byte*)(cell_flags);    // $A75E
    phi_val_a787 = siege_adjacency;    // $A769
    while ((*(byte*)(local11) != 255)) {    // $A787
        if ((!(((unsigned)count_list_next2(((*(byte*)(fp - 3) * 24) + 0x733A)) >= (unsigned)35)))) return *(byte*)(fp - 3);    // $A77E
        phi_val_a787 = (local11 + 1);    // $A786
        local11 = phi_val_a787;    // $A787
        *(byte*)(fp - 3) = *(byte*)(local11);    // $A78A
    }
    do {    // $A794
        *(byte*)(fp - 3) = rand_mod(49);    // $A79A
    } while (!(((unsigned)count_list_next2(((*(byte*)(fp - 3) * 24) + 0x733A)) < (unsigned)35)));    // $A7AF
    return *(byte*)(fp - 3);    // $A7B5
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank07.asm sub $A7BA
// $A7BA scatter_defeated_officers
// (body @ $A7BF)

word scatter_defeated_officers(void) {
    local8 = ((siege_target_idx * 24) + 0x733A);    // $A7C9
    local7 = ((siege_target_idx * 24) + 0x733A);    // $A7CA
    local11 = 0;    // $A7CC
    local10 = 0x7BF6;    // $A7D0
    while (*(word*)(local10)) {    // $A7DD
        local10 = (local10 + 2);    // $A7D6
        local11 = (local11 + 1);    // $A7DB
    }
    phi_val_a825 = 0x7BF6;    // $A7E5
    while (*(word*)(local10)) {    // $A825
        local6 = ((*(byte*)((local5 + 4)) * 24) + 0x733A);    // $A7F2
        add_carry100(local5, 2, 7);    // $A7FD
        sub_byte_saturating((local5 + 5), 15);    // $A805
        list_relink_u0_i0(local6, local8, local5);    // $A80C
        *(byte*)((find_roster_node(local5) + 2)) = (*(byte*)((find_roster_node(local5) + 2)) | 4);    // $A822
        phi_val_a825 = (local10 + 2);    // $A824
        local10 = phi_val_a825;    // $A825
        local5 = *(word*)(local10);    // $A828
    }
    phi_val_a89b = 0x7C3E;    // $A82F
    while (*(word*)(local10)) {    // $A89B
        local9 = find_roster_node(local5);    // $A83E
        if ((*(byte*)((local9 + 2)) & 64)) goto L_A899;    // $A845
        if (((unsigned)rand_mod(10) < (unsigned)7)) {    // $A84F
        local6 = ((*(byte*)((local5 + 4)) * 24) + 0x733A);    // $A85C
        local8 = ((find_prefecture_with_room() * 24) + 0x733A);    // $A867
        if ((*(byte*)(((*(byte*)((local5 + 3)) * 18) + 0x6016)) & 63)) goto L_A87E;    // $A876
        goto L_A880;    // $A87B
L_A87E:
L_A880:
        set_officer_type(local5, 55);    // $A881
        list_relink_u0_i2(local6, local8, local5);    // $A888
        } else {
        }
L_A892:
        *(byte*)((local9 + 2)) = (*(byte*)((local9 + 2)) | 64);    // $A898
L_A899:
        phi_val_a89b = (local10 + 2);    // $A89A
        local10 = phi_val_a89b;    // $A89B
        local5 = *(word*)(local10);    // $A89E
    }
    transfer_war_spoils(local7);    // $A8A3
    battle_result = 6;    // $A8A8
    battle_winner = 0;    // $A8AC
    return 0;    // $A8AF
        }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank07.asm sub $A8B0
// $A8B0 split_army_by_stat
// (body @ $A8B5)

word split_army_by_stat(void) {
    build_sorted_defenders();    // $A8B5
    local9 = 0x7BF6;    // $A8BB
    local8 = 0x7C3E;    // $A8BF
    local9 = (local9 + 2);    // $A8C2
    *(word*)((local9 + -2)) = officer_list_buf;    // $A8C9
    siege_reinforce = (siege_reinforce - 1);    // $A8CE
    phi_val_a915 = 0x7949;    // $A8D4
    while (*(word*)(local11)) {    // $A915
        if (((unsigned)siege_reinforce > (unsigned)0)) {    // $A8DC
        if (!(officer_stat_meets(local10, 20))) goto L_A90B;    // $A8ED
        if (!(roll_percent(95))) goto L_A90B;    // $A8F6
        local9 = (local9 + 2);    // $A8FB
        *(word*)((local9 + -2)) = local10;    // $A900
        siege_reinforce = (siege_reinforce - 1);    // $A905
        } else {
        local8 = (local8 + 2);    // $A90D
        *(word*)((local8 + -2)) = local10;    // $A912
        }
L_A913:
        phi_val_a915 = (local11 + 2);    // $A914
        local11 = phi_val_a915;    // $A915
        local10 = *(word*)(local11);    // $A918
    }
    *(word*)(local9) = 0;    // $A91E
    *(word*)(local8) = 0;    // $A921
    return 0;    // $A922
        }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank07.asm sub $A923
// $A923 find_retreat_prefecture
// (body @ $A928)

word find_retreat_prefecture(void) {
    siege_target_idx = 255;    // $A92B
    siege_reinforce = 0;    // $A92F
    *(byte*)(fp - 1) = 0;    // $A933
    while ((*(byte*)(*(word*)(fp - 3)) != 255)) {    // $A98A
        *(word*)(fp - 5) = ((*(byte*)(*(word*)(fp - 3)) * 24) + 0x733A);    // $A946
        if (officers_same_sub3(*(word*)(fp - 5), siege_attacker)) {    // $A951
        *(byte*)(fp - 1) = ((call_in_bank(2, 240, cmd_dispatch, *(word*)(fp - 5)) * 5) - list_count(*(word*)(fp - 5)));    // $A96C
        if (((unsigned)*(byte*)(fp - 1) > (unsigned)siege_reinforce)) {    // $A978
        siege_reinforce = *(byte*)(fp - 1);    // $A97E
        siege_target_idx = *(byte*)(*(word*)(fp - 3));    // $A984
        }
        }
L_A987:
        *(word*)(fp - 3) = (*(word*)(fp - 3) + 1);    // $A98A
    }
    if (((siege_target_idx != 255))) return (siege_target_idx != 255);    // $A99D
    while ((*(byte*)(*(word*)(fp - 3)) != 255)) {    // $A9E8
        *(word*)(fp - 5) = ((*(byte*)(*(word*)(fp - 3)) * 24) + 0x733A);    // $A9B1
        if (*(word*)((*(word*)(fp - 5) + 22))) goto L_A9E5;    // $A9B8
        *(byte*)(fp - 1) = (call_in_bank(2, 240, cmd_dispatch, *(word*)(fp - 5)) * 5);    // $A9CA
        if (((unsigned)*(byte*)(fp - 1) > (unsigned)siege_reinforce)) {    // $A9D6
        siege_reinforce = *(byte*)(fp - 1);    // $A9DC
        siege_target_idx = *(byte*)(*(word*)(fp - 3));    // $A9E2
        }
L_A9E5:
        *(word*)(fp - 3) = (*(word*)(fp - 3) + 1);    // $A9E8
    }
    return (*(byte*)(*(word*)(fp - 3)) != 255);    // $A9F4
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank07.asm sub $A9F5
// $A9F5 sum_army_stat
// (body @ $A9FA)

word sum_army_stat(word arg1, word arg2) {
    local11 = list_walk_77ed(*(byte*)&arg1);    // $AA02
    local10 = 0;    // $AA04
    while (*(word*)(local11)) {    // $AA35
        if (!(*(byte*)&arg1)) goto L_AA1F;    // $AA0B
        if (officer_stat_meets(local9, 30)) {    // $AA1C
L_AA1F:
        local10 = (local10 + *(byte*)((*(byte*)&arg2 ? (local9 + 5) : (local9 + 16))));    // $AA31
        }
L_AA32:
        local11 = (local11 + 7);    // $AA34
        local9 = *(word*)(local11);    // $AA37
    }
    return (*(byte*)&arg2 ? ((unsigned)local10 / (unsigned)5) : local10);    // $AA48
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank07.asm sub $AA49
// $AA49 eval_battle_odds
// (body @ $AA4E)

word eval_battle_odds(void) {
    local3 = *(word*)((siege_defender + 5));    // $AA53
    local2 = *(word*)((cell_flags + 5));    // $AA59
    local11 = sum_army_stat(0, 0);    // $AA60
    local10 = sum_army_stat(1, 0);    // $AA67
    local9 = sum_army_stat(0, 1);    // $AA6E
    local8 = sum_army_stat(1, 1);    // $AA75
    local7 = (local11 + local9);    // $AA79
    local6 = (local10 + local8);    // $AA7D
    local5 = (((unsigned)local3 / (unsigned)(((unsigned)local11 / (unsigned)30) + 1)) + 1);    // $AA88
    local4 = (((unsigned)local2 / (unsigned)(((unsigned)min16(local11, local10) / (unsigned)30) + 1)) + 1);    // $AA98
    if (!(((unsigned)(local7 * 10) > (unsigned)(local6 * 25)))) goto L_AAB4;    // $AAA3
    if ((!(((unsigned)local3 <= (unsigned)((unsigned)(local11 + 30) >> 1))))) return 1;    // $AAAF
    if (!(local2)) return 1;    // $AAB5
    if (!(((unsigned)(local5 * 10) > (unsigned)(local4 * 35)))) goto L_AACF;    // $AAC4
    if ((!(((unsigned)local7 <= (unsigned)local8)))) return 1;    // $AACA
    return 0;    // $AAD0
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank07.asm sub $AAD1
// $AAD1 try_flee_battle
// (body @ $AAD6)

word try_flee_battle(void) {
    if (eval_battle_odds()) {    // $AAD9
    if (any_neighbor_has_room()) {    // $AADF
    find_retreat_prefecture();    // $AAE2
    split_army_by_stat();    // $AAE5
    return 1;    // $AAE9
    }
    }
L_AAEA:
    return 0;    // $AAEB
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank07.asm sub $AAEC
// $AAEC list_shift_remove
// (body @ $AAF1)

word list_shift_remove(word arg1) {
    phi_val_aafc = arg1;    // $AAF2
    while (*(word*)(local11)) {    // $AAFC
        *(word*)(local11) = *(word*)((local11 + 2));    // $AAF9
        phi_val_aafc = (local11 + 2);    // $AAFB
        local11 = phi_val_aafc;    // $AAFC
    }
    return *(word*)(local11);    // $AB02
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank07.asm sub $AB03
// $AB03 desertion_check
// (body @ $AB08)

word desertion_check(void) {
    phi_val_ab46 = 0x7BF6;    // $AB0B
    goto L_AB46;    // $AB0B
L_AB0E:
    if (roll_percent(5)) {    // $AB13
    list_shift_remove(local10);    // $AB17
    msgbox_de5c();    // $AB1B
    draw_titled_de64(msg_c2_wascaptured_c0, load_char_record(local8));    // $AB27
    delay_abortable(1);    // $AB2C
    *(byte*)((find_roster_node(local8) + 2)) = (*(byte*)((find_roster_node(local8) + 2)) | 64);    // $AB43
    }
L_AB44:
    phi_val_ab46 = (local10 + 2);    // $AB45
L_AB46:
    local10 = phi_val_ab46;    // $AB46
    local8 = *(word*)(local10);    // $AB49
    if (*(word*)(local10)) goto L_AB0E;    // $AB4A
    local9 = 0x7C3E;    // $AB50
    build_officer_list(siege_attacker, officer_list_buf, deref_word);    // $AB5A
    phi_val_ab88 = 0x7947;    // $AB61
    goto L_AB88;    // $AB61
L_AB64:
    phi_val_ab73 = 0x7BF6;    // $AB67
    goto L_AB73;    // $AB67
L_AB6A:
    if ((*(word*)(local10) == local8)) goto L_AB79;    // $AB6E
    phi_val_ab73 = (local10 + 2);    // $AB72
L_AB73:
    local10 = phi_val_ab73;    // $AB73
    if (*(word*)(local10)) goto L_AB6A;    // $AB76
L_AB79:
    if (*(word*)(local10)) goto L_AB86;    // $AB7B
    local9 = (local9 + 2);    // $AB80
    *(word*)((local9 + -2)) = local8;    // $AB85
L_AB86:
    phi_val_ab88 = (local11 + 2);    // $AB87
L_AB88:
    local11 = phi_val_ab88;    // $AB88
    local8 = *(word*)(local11);    // $AB8B
    if (*(word*)(local11)) goto L_AB64;    // $AB8C
    *(word*)(local9) = 0;    // $AB91
    return 0;    // $AB92
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank07.asm sub $AB93
// $AB93 capture_defeated_officer
// (body @ $AB98)

word capture_defeated_officer(void) {
    local8 = *(word*)((cell_flags + 3));    // $AB9D
    local11 = ((*(byte*)((*(word*)((cell_flags + 3)) + 4)) * 24) + 0x733A);    // $ABAC
    list_relink_u0_i0(local11, ((siege_target_idx * 24) + 0x733A), local8);    // $ABBA
    *(byte*)((find_roster_node(local8) + 2)) = (*(byte*)((find_roster_node(local8) + 2)) | 4);    // $ABD0
    if (list_count(siege_attacker)) goto L_ABE0;    // $ABD8
    siege_escape_list = 0;    // $ABDC
    return 0;    // $ABDF
L_ABE0:
    local9 = 0x7BF6;    // $ABE3
    sub_DD5C(0x7AB6, 70, 0);    // $ABEA
    msgbox_de54();    // $ABEE
    local10 = sub_8E5C(msg_take_who_with_you, siege_attacker, local9, 39, (siege_reinforce - 1));    // $AC03
    *(word*)(((local10 << 1) + local9)) = 0;    // $AC0A
    return 0;    // $AC0B
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank07.asm sub $AC0C
// $AC0C select_flee_target
// (body @ $AC11)

word select_flee_target(void) {
    get_prefecture_adjacency(siege_attacker, &local2);    // $AC1F
    msgbox_de54();    // $AC23
    draw_label_de6c(msg_go_where);    // $AC29
    *(word*)(fp - 27) = ((((unsigned)(siege_attacker - 0x733A) / (unsigned)24) * 27) + 0x97EC);    // $AC3E
    memcpy_banked(1, 251, (*(word*)(fp - 27) + 12), &local1, 2);    // $AC4D
    local10 = (*(byte*)&local1 + -2);    // $AC56
    local9 = (*(byte*)(fp - 21) + -3);    // $AC5C
    local7 = 0;    // $AC5E
L_AC5F:
    local8 = 0;    // $AC60
L_AC61:
    local7 = (local7 ^ 2);    // $AC68
    syscall_invoke_struct(9, 0, (((local10 + 2) << 3) + 4), (((local9 + 3) << 3) + 3), local7, 160);    // $AC78
    wait_frames(3);    // $AC7D
    local8 = read_input_repeat(10, local8);    // $AC87
    switch (local8) {    // $AC88
        case 0: goto L_ACA9;    // $AC88
        case 1: goto L_ACCB;    // $AC88
        case 2: goto L_ACB3;    // $AC88
        case 16: goto L_ACEE;    // $AC88
        case 32: goto L_ACFE;    // $AC88
        case 64: goto L_AD0E;    // $AC88
        case 128: goto L_AD1E;    // $AC88
        default: goto L_AC61;    // $AC88
    }    // $AC88
L_ACA9:
    input_repeat_active = 0;    // $ACAA
    input_repeat_mode = 0;    // $ACAD
    goto L_AC61;    // $ACB0
L_ACB3:
    local11 = -1;    // $ACB5
L_ACB6:
    syscall_invoke_struct(9, 0, 0, 248, 0, 0);    // $ACBE
    if ((local11 != 1)) goto L_AD2E;    // $ACC6
    return 0;    // $ACCA
L_ACCB:
    memcpy_banked(1, 251, (((local9 * 28) + local10) + 0x9D40), (fp - 23), 1);    // $ACDF
    local11 = *(byte*)(fp - 23);    // $ACE6
    if (local11) goto L_ACB6;    // $ACE8
    goto L_AC61;    // $ACEB
L_ACEE:
    input_repeat_mode = 1;    // $ACEF
    if (!(((unsigned)local9 > (unsigned)0))) goto L_AC61;    // $ACF5
    phi_val_acfa = (local9 - 1);    // $ACF9
L_ACFA:
    local9 = phi_val_acfa;    // $ACFA
    goto L_AC61;    // $ACFB
L_ACFE:
    input_repeat_mode = 1;    // $ACFF
    if (!(((unsigned)local9 < (unsigned)16))) goto L_AC61;    // $AD06
    phi_val_acfa = (local9 + 1);    // $AD0B
    goto L_ACFA;    // $AD0B
L_AD0E:
    input_repeat_mode = 1;    // $AD0F
    if (!(((unsigned)local10 > (unsigned)0))) goto L_AC61;    // $AD15
    phi_val_ad1a = (local10 - 1);    // $AD19
L_AD1A:
    local10 = phi_val_ad1a;    // $AD1A
    goto L_AC61;    // $AD1B
L_AD1E:
    input_repeat_mode = 1;    // $AD1F
    if (!(((unsigned)local10 < (unsigned)27))) goto L_AC61;    // $AD26
    phi_val_ad1a = (local10 + 1);    // $AD2B
    goto L_AD1A;    // $AD2B
L_AD2E:
    siege_target_idx = (local11 - 1);    // $AD30
    phi_val_ad46 = &local2;    // $AD36
    goto L_AD46;    // $AD36
L_AD39:
    if ((*(byte*)(local6) == siege_target_idx)) goto L_AD50;    // $AD41
    phi_val_ad46 = (local6 + 1);    // $AD45
L_AD46:
    local6 = phi_val_ad46;    // $AD46
    if ((*(byte*)(local6) != 255)) goto L_AD39;    // $AD4D
L_AD50:
    if ((*(byte*)(local6) == 255)) goto L_AC5F;    // $AD56
    *(word*)(fp - 25) = ((siege_target_idx * 24) + 0x733A);    // $AD63
    siege_reinforce = prefecture_free_slots(*(word*)(fp - 25));    // $AD6B
    if (!(((unsigned)siege_reinforce > (unsigned)0))) goto L_AC5F;    // $AD73
    return 1;    // $AD77
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank07.asm sub $AD78
// $AD78 draw_battle_totals
// (body @ $AD7D)

word draw_battle_totals(void) {
    syscall_invoke_struct(24, 7, 7, 18, 9, siege_sprite_a, siege_sprite_b, 1);    // $AD8B
    syscall_invoke_struct(7, 7, 7, 18, 9, 0, 0);    // $AD97
    syscall_invoke_struct(8, 7, 7, 18, 9, 0xBBBA, 0, syscall_invoke_struct(4, 2));    // $ADAC
    draw_format(0xBC5C, (*(byte*)(siege_defender) + 1), (*(byte*)(cell_flags) + 1));    // $ADBF
    draw_format(0xBC7E, *(word*)((siege_defender + 5)), *(word*)((cell_flags + 5)));    // $ADD2
    draw_format(msg_heroes, collect_officers(0, 1), collect_officers(1, 0));    // $ADF5
    return draw_format(0xBCC6, sum_officer_field(0, 1), list_sum_field16(siege_attacker));    // $AE16
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank07.asm sub $AE17
// $AE17 resolve_siege_interactive
// (body @ $AE1C)

word resolve_siege_interactive(void) {
    sub_DD7F(&local4, load_char_record(((subordinate_field3(siege_attacker) * 18) + 0x6005)));    // $AE34
    *(word*)(fp - 61) = *(word*)((cell_flags + 3));    // $AE3D
    sub_DD7F((fp - 59), msg_what_should_we_do);    // $AE46
    *(word*)(fp - 65) = 1;    // $AE4B
    if (status_active) goto L_AE67;    // $AE50
    if (palette_loaded) {    // $AE56
    }
L_AE5C:
    fade_out();    // $AE59
L_AE67:
    refresh_screen();    // $AE63
    siege_sprite_a = alloc_sprite_vram(162);    // $AE75
    siege_sprite_b = alloc_sprite_vram(162);    // $AE86
L_AE8C:
    msgbox_de5c();    // $AE89
    list_relink_u0_i0(((*(byte*)((*(word*)(fp - 61) + 4)) * 24) + 0x733A), ((*(byte*)(cell_flags) * 24) + 0x733A), *(word*)(fp - 61));    // $AEA6
    *(byte*)((find_roster_node(*(word*)(fp - 61)) + 2)) = (*(byte*)((find_roster_node(*(word*)(fp - 61)) + 2)) & 251);    // $AEBF
    if ((*(word*)(fp - 65) == 1)) {    // $AEC4
    draw_battle_totals();    // $AEC7
    msgbox_de5c();    // $AECA
    draw_titled_de64(msg_brother_s_menhave_attacked, &local4, load_char_record(((*(byte*)((*(word*)((siege_defender + 3)) + 3)) * 18) + 0x6005)));    // $AEE8
    *(word*)(fp - 65) = 0;    // $AEED
    }
L_AEEF:
    syscall_invoke_struct(7, 2, 24, 28, 3, 0, 0);    // $AEF8
    draw_label_de6c(msg_fight_2_flee);    // $AEFF
    draw_label_de6c((fp - 59));    // $AF07
    local3 = grid_select(2, 3, 25, 9, 0, 1);    // $AF1D
    if ((local3 != 1)) goto L_AF50;    // $AF22
    syscall_invoke_struct(8, 7, 7, 18, 9, siege_sprite_a, siege_sprite_b, 1);    // $AF32
    *(word*)(fp - 65) = 1;    // $AF37
L_AF46:
    syscall_invoke_struct(7, 2, 24, 28, 3, 0, 0);    // $AF42
    sub_82E9(8, 25);    // $AF49
    goto L_AE8C;    // $AF4D
L_AF50:
    if ((local3 == 1)) {    // $AF53
L_AF57:
    *(word*)(fp - 63) = 0;    // $AF57
    set_sprite_vram_ptr(siege_sprite_a);    // $AF63
    return *(word*)(fp - 63);    // $AF69
    }
L_AF6A:
    if (any_neighbor_has_room()) goto L_AF91;    // $AF6D
    syscall_invoke_struct(8, 7, 7, 18, 9, siege_sprite_a, siege_sprite_b, 1);    // $AF7D
    *(word*)(fp - 65) = 1;    // $AF82
    msgbox_de5c();    // $AF84
    draw_label_de6c(msg_c3there_is_no_place_to);    // $AF8A
    goto L_AF46;    // $AF8E
L_AF91:
    msgbox_de5c();    // $AF91
    draw_label_de6c(msg_fleeing);    // $AF97
    syscall_invoke_struct(8, 7, 7, 18, 9, siege_sprite_a, siege_sprite_b, 1);    // $AFA8
    *(word*)(fp - 65) = 1;    // $AFAD
    if (!(select_flee_target())) goto L_AE8C;    // $AFB2
    capture_defeated_officer();    // $AFB5
    msgbox_de54();    // $AFB8
    draw_label_de6c(msg_is_this_reallyall_right);    // $AFBE
    if (!(confirm_dialog())) goto L_AE8C;    // $AFC5
    desertion_check();    // $AFC8
    goto L_AF57;    // $AFCC
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank07.asm sub $AFCF
// $AFCF resolve_prefecture_battle
// (body @ $AFD4)

word resolve_prefecture_battle(void) {
    cell_flags = 0x77E6;    // $AFD7
    siege_defender = 0x77DF;    // $AFDD
    siege_attacker = ((*(byte*)(cell_flags) * 24) + 0x733A);    // $AFEB
    get_prefecture_adjacency(siege_attacker, &local3);    // $AFFC
    siege_adjacency = &local3;    // $B003
    local11 = *(word*)((cell_flags + 3));    // $B00B
    local10 = *(word*)((siege_defender + 3));    // $B011
    *(byte*)(fp - 5) = (*(byte*)((local11 + 17)) & 63);    // $B019
    *(byte*)&local9 = (*(byte*)((local10 + 17)) & 63);    // $B023
    local8 = (sub_matches_player2(*(word*)((siege_defender + 3))) && (((*(byte*)((local10 + 17)) & 63) == 3) || ((*(byte*)&local9 == 6) || (*(byte*)&local9 == 7))));    // $B054
    if (!(sub_matches_player2(*(word*)((cell_flags + 3))))) goto L_B07E;    // $B05F
    if (((*(byte*)((local11 + 17)) & 63) == 3)) goto L_B082;    // $B06B
    if ((*(byte*)(fp - 5) == 6)) goto L_B082;    // $B073
    if ((*(byte*)(fp - 5) == 7)) goto L_B082;    // $B07B
L_B07E:
    phi_val_b083 = 0;    // $B07F
    goto L_B083;    // $B07F
L_B082:
    phi_val_b083 = 1;    // $B082
L_B083:
    local7 = phi_val_b083;    // $B083
    if (local8) goto L_B106;    // $B085
    if (local7) goto L_B106;    // $B089
    msgbox_de5c();    // $B08C
    draw_titled_de64(msg_s_ofprefecture, load_char_record(*(word*)((siege_defender + 3))), (*(byte*)(siege_defender) + 1));    // $B0A3
    draw_titled_de64(msg_has_attacked_of_prefecture, load_char_record(*(word*)((siege_attacker + 22))), (*(byte*)(cell_flags) + 1));    // $B0BC
    draw_sprite_meta(3, 10, 7, 1, 1);    // $B0CC
    load_palette(0xBD88);    // $B0D3
    syscall_invoke_struct(7, 10, 7, 12, 10, 0, 0);    // $B0DE
    syscall_invoke_struct(8, 11, 8, 10, 8, 0xAB38, 0xAB88, 243);    // $B0F0
    render_text(0xBDDF);    // $B0F7
L_B106:
    redraw_sprite();    // $B102
    if (local7) {    // $B107
    phi_val_b115 = resolve_siege_interactive(local8);    // $B10F
    } else {
    phi_val_b115 = try_flee_battle();    // $B112
    }
L_B115:
    if (phi_val_b115) {    // $B115
    scatter_defeated_officers();    // $B118
    return 0;    // $B11C
    }
L_B11D:
    if (local7) goto L_B124;    // $B11E
L_B124:
    select_pursuit_officers();    // $B121
    return 1;    // $B125
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank07.asm sub $B126
// $B126 draw_prefecture_flag
// (body @ $B12B)

word draw_prefecture_flag(void) {
    local10 = ((((unsigned)(map_focus - 0x733A) / (unsigned)24) * 27) + 0x97EC);    // $B13C
    memcpy_banked(1, 251, (local10 + 12), &local11, 2);    // $B149
    syscall_invoke_struct(9, 0, (*(byte*)&local11 << 3), ((*(byte*)(fp - 1) << 3) - 1), 0, 224);    // $B160
    syscall_invoke_struct(14);    // $B165
    return syscall_invoke_struct(14);    // $B16E
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank07.asm sub $B16F
// $B16F draw_all_prefecture_flags
// (body @ $B174)

word draw_all_prefecture_flags(void) {
    local11 = 0;    // $B175
L_B176:
    local10 = 0;    // $B177
L_B178:
    map_focus = ((*(byte*)(((local10 * 7) + 0x77DF)) * 24) + 0x733A);    // $B187
    draw_prefecture_flag();    // $B18A
    syscall_invoke_struct(30, 0xBDE7, 0xBDE7, 0xBDE4);    // $B198
    local10 = (local10 + 1);    // $B19E
    if (((unsigned)local10 < (unsigned)2)) goto L_B178;    // $B1A2
    local11 = (local11 + 1);    // $B1A7
    if (((unsigned)local11 < (unsigned)5)) goto L_B176;    // $B1AB
    map_focus = 0;    // $B1AF
    return syscall_invoke_struct(9, 0, 0, 248, 0, 0);    // $B1BE
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank07.asm sub $B1BF
// $B1BF level_up_officer_stats
// (body @ $B1C4)

word level_up_officer_stats(word arg1) {
    add_carry100(arg1, 0, (rand_mod(6) + 10));    // $B1D4
    add_carry100(arg1, 1, (rand_mod(6) + 10));    // $B1E8
    return add_carry100(arg1, 2, (rand_mod(6) + 5));    // $B200
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank07.asm sub $B201
// $B201 pick_strongest_officer
// (body @ $B206)

word pick_strongest_officer(void) {
    *(byte*)(fp - 7) = 0;    // $B207
    local10 = 0;    // $B20B
    collect_officers(1, 0);    // $B215
    phi_val_b250 = 0x7947;    // $B21C
    while (*(word*)(local9)) {    // $B250
        if (officer_stat_meets(local11, 30)) {    // $B22D
        if (((unsigned)*(byte*)((local11 + 16)) > (unsigned)*(byte*)(fp - 7))) {    // $B23A
        local10 = local11;    // $B23E
        *(byte*)((local11 + 5)) = (*(byte*)((local11 + 5)) - 10);    // $B246
        *(byte*)(fp - 7) = *(byte*)((local11 + 16));    // $B24B
        }
        }
L_B24E:
        phi_val_b250 = (local9 + 2);    // $B24F
        local9 = phi_val_b250;    // $B250
        local11 = *(word*)(local9);    // $B253
    }
    if (!(local10)) return local10;    // $B258
    *(byte*)((find_roster_node(local10) + 2)) = (*(byte*)((find_roster_node(local10) + 2)) | 16);    // $B26F
    return level_up_officer_stats(local10);    // $B275
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank07.asm sub $B276
// $B276 apply_battle_casualties
// (body @ $B27B)

word apply_battle_casualties(word arg1, word arg2, word arg3, word arg4) {
    *(byte*)(fp - 1) = (((unsigned)muldiv(muldiv(officer_rating(arg1), (rand_mod(31) + 85), 100), arg2, arg3) / (unsigned)5) + *(byte*)&arg4);    // $B2A6
    return officer_consume_16(arg1, *(byte*)(fp - 1));    // $B2B9
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank07.asm sub $B2BA
// $B2BA exchange_casualties
// (body @ $B2BF)

word exchange_casualties(word arg1, word arg2) {
    local8 = (arg2 * arg2);    // $B2C2
    local9 = (arg1 * arg1);    // $B2C7
    local7 = ((arg1 * arg1) + (arg2 * arg2));    // $B2CA
    *(byte*)(fp - 11) = (((unsigned)arg2 / (unsigned)(arg1 * 3)) + 1);    // $B2D3
    *(byte*)&local6 = (((unsigned)arg1 / (unsigned)(arg2 * 3)) + 1);    // $B2DE
    phi_val_b2f4 = 0x77ED;    // $B2E4
    while (*(word*)(local10)) {    // $B2F4
        apply_battle_casualties(local11, local9, local7, *(byte*)&local6);    // $B2EE
        phi_val_b2f4 = (local10 + 7);    // $B2F3
        local10 = phi_val_b2f4;    // $B2F4
        local11 = *(word*)(local10);    // $B2F7
    }
    while (*(word*)(local10)) {    // $B322
        if (!((*(byte*)((local10 + 2)) & 16))) continue;    // $B304
        if (!(apply_battle_casualties(local11, local8, local7, *(byte*)(fp - 11)))) continue;    // $B312
        pick_strongest_officer();    // $B315
        *(byte*)((local10 + 2)) = (*(byte*)((local10 + 2)) & 239);    // $B321
        local10 = (local10 + 7);    // $B324
        local11 = *(word*)(local10);    // $B327
    }
    return *(word*)(local10);    // $B32B
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank07.asm sub $B32C
// $B32C army_strength
// (body @ $B331)

word army_strength(word arg1) {
    return (((unsigned)sum_officer_field(*(byte*)&arg1, 2) / (unsigned)5) + sum_officer_field(*(byte*)&arg1, 1));    // $B356
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank07.asm sub $B357
// $B357 army_power_rating
// (body @ $B35C)

word army_power_rating(word arg1) {
    local11 = army_strength(*(byte*)&arg1);    // $B364
    local10 = ((*(byte*)&arg1 * 7) + 0x77DF);    // $B36E
    return ((unsigned)(muldiv(local11, (*(byte*)((local10 + 2)) + 50), 50) + muldiv(local11, (*(byte*)((local10 + 1)) + 75), 75)) >> 1);    // $B38E
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank07.asm sub $B38F
// $B38F deplete_troop_pool
// (body @ $B394)

word deplete_troop_pool(word arg1) {
    return (sub_word_saturating(((*(byte*)&arg1 * 7) + 0x77E4), (((unsigned)sum_officer_field(*(byte*)&arg1, 1) / (unsigned)6) + 5)) == 0);    // $B3B8
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank07.asm sub $B3B9
// $B3B9 simulate_auto_battle
// (body @ $B3BE)

word simulate_auto_battle(void) {
    phi_val_b3cb = 0x77ED;    // $B3C1
    while (*(word*)(local10)) {    // $B3CB
        level_up_officer_stats(local9);    // $B3C5
        phi_val_b3cb = (local10 + 7);    // $B3CA
        local10 = phi_val_b3cb;    // $B3CB
        local9 = *(word*)(local10);    // $B3CE
    }
    while (*(word*)(local10)) {    // $B3DA
        level_up_officer_stats(local9);    // $B3D6
        local10 = (local10 + 7);    // $B3DC
        local9 = *(word*)(local10);    // $B3DF
    }
    *(byte*)(fp - 7) = 0;    // $B3E4
    battle_winner = 1;    // $B3E8
    local11 = 0;    // $B3EC
    do {    // $B3ED
        draw_all_prefecture_flags();    // $B3ED
        if (deplete_troop_pool(1)) {    // $B3F5
        *(byte*)(fp - 7) = (*(byte*)(fp - 7) | 1);    // $B3FE
        }
L_B401:
        if (deplete_troop_pool(0)) {    // $B406
        *(byte*)(fp - 7) = (*(byte*)(fp - 7) | 2);    // $B40F
        }
L_B412:
        *(word*)(fp - 9) = (((rand_mod(3) + 4) * army_power_rating(1)) + 1);    // $B421
        *(word*)(fp - 11) = (((rand_mod(2) + 3) * army_power_rating(0)) + 1);    // $B432
        *(word*)(fp - 9) = ratio_percent(*(word*)(fp - 9), *(word*)(fp - 11));    // $B43C
        *(word*)(fp - 11) = (100 - *(word*)(fp - 9));    // $B443
        exchange_casualties(*(word*)(fp - 9), *(word*)(fp - 11));    // $B449
        if (sum_officer_field(1, 3)) goto L_B466;    // $B45A
        *(byte*)(fp - 7) = (*(byte*)(fp - 7) | 1);    // $B463
L_B466:
        if (sum_officer_field(0, 3)) goto L_B47F;    // $B473
        *(byte*)(fp - 7) = (*(byte*)(fp - 7) | 2);    // $B47C
L_B47F:
        switch (*(byte*)(fp - 7)) {    // $B482
            case 1: goto L_B493;    // $B482
            case 2: goto L_B49C;    // $B482
            case 3: goto L_B4A1;    // $B482
            default: goto L_B4A6;    // $B482
        }    // $B482
L_B493:
        battle_winner = 0;    // $B494
        battle_result = 2;    // $B498
        return 2;    // $B49B
L_B49C:
        battle_result = 3;    // $B49D
        return 3;    // $B4A0
L_B4A1:
        battle_result = 5;    // $B4A2
        return 5;    // $B4A5
L_B4A6:
        local11 = (local11 + 1);    // $B4A8
    } while (((unsigned)local11 < (unsigned)6));    // $B4AC
    if (((unsigned)((unsigned)army_strength(0) / (unsigned)(army_strength(1) + 1)) >= (unsigned)8)) {    // $B4BF
    battle_result = 2;    // $B4C3
    battle_winner = 0;    // $B4C7
    phi_ret_b4d1 = 0;    // $B4CA
    } else {
    battle_result = 4;    // $B4CE
    phi_ret_b4d1 = 4;    // $B4CE
    }
L_B4D1:
    return phi_ret_b4d1;    // $B4D1
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank07.asm sub $B4D2
// $B4D2 cmd_recruit_defectors
// (body @ $B4D7)

word cmd_recruit_defectors(word arg1) {
    *(word*)(fp - 120) = 0;    // $B4D8
    memmove(palette_buf, (fp - 118), 32);    // $B4E3
    msgbox_de5c();    // $B4E7
    draw_label_de6c(msg_flee);    // $B4ED
    if (recruit_officer_ui(arg1, 9)) goto L_B50D;    // $B4FE
    delay_abortable(1);    // $B502
    msgbox_de5c();    // $B506
    return 255;    // $B50C
L_B50D:
    *(word*)(fp - 78) = (fp - 76);    // $B510
    *(word*)(fp - 80) = ((*(byte*)((arg1 + 4)) * 24) + 0x733A);    // $B51C
    *(word*)(fp - 82) = select_officer_grid(5, *(word*)(fp - 80), record_list_has, 0);    // $B530
    if (select_officer_grid(5, *(word*)(fp - 80), record_list_has, 0)) goto L_B544;    // $B532
    show_msg_a7e3();    // $B53C
    return 255;    // $B543
L_B544:
    *(word*)(fp - 78) = (*(word*)(fp - 78) + 2);    // $B547
    *(word*)((*(word*)(fp - 78) + -2)) = arg1;    // $B54D
    *(word*)(*(word*)(fp - 78)) = 0;    // $B551
    try_unlink_4(*(word*)(fp - 80), arg1);    // $B555
    *(byte*)((arg1 + 4)) = 255;    // $B55F
    local10 = 0x7947;    // $B563
    *(word*)(fp - 84) = build_officer_list(*(word*)(fp - 80), local10, officer_next4);    // $B56E
    *(word*)(fp - 84) = (*(word*)(fp - 84) - sub_9337(local10));    // $B579
    if (!(*(word*)(fp - 84))) goto L_B5E4;    // $B57D
    *(word*)(fp - 120) = 1;    // $B581
    sub_8B5B(1);    // $B584
    memmove(0xBDEA, 0x79EE, 4);    // $B58F
    load_palette(palette_buf);    // $B596
    while (*(word*)(fp - 84)) {    // $B5E4
        msgbox_de54();    // $B59D
        local11 = sub_8CAA(msg_take_who_with_you_bdf6, *(word*)(fp - 80), officer_next4, 0x83C0);    // $B5AF
        if (!(sub_8CAA(msg_take_who_with_you_bdf6, *(word*)(fp - 80), officer_next4, 0x83C0))) break;    // $B5B0
        if (!(recruit_officer_ui(local11, 9))) continue;    // $B5C0
        *(word*)(fp - 78) = (*(word*)(fp - 78) + 2);    // $B5C6
        *(word*)((*(word*)(fp - 78) + -2)) = local11;    // $B5CC
        *(word*)(*(word*)(fp - 78)) = 0;    // $B5D0
        *(byte*)((local11 + 4)) = 255;    // $B5D7
        try_unlink_4(*(word*)(fp - 80), local11);    // $B5DB
        *(word*)(fp - 84) = (*(word*)(fp - 84) - 1);    // $B5E2
    }
L_B5E9:
    if (*(word*)(fp - 120)) {    // $B5EB
    memmove((fp - 118), palette_buf, 32);    // $B5F7
    }
L_B600:
    sub_8B5B(0);    // $B5FC
    msgbox_de54();    // $B600
    if (confirm_dialog_de3a()) goto L_B633;    // $B606
L_B60C:
    *(word*)(fp - 78) = (fp - 76);    // $B60C
    if (*(word*)(*(word*)(fp - 78))) goto L_B623;    // $B611
    show_msg_a7e3();    // $B61B
    return 255;    // $B622
L_B623:
    list_prepend_i4(*(word*)(fp - 80), *(word*)(*(word*)(fp - 78)));    // $B629
    goto L_B60C;    // $B630
L_B633:
    *(word*)(fp - 84) = build_officer_list(*(word*)(fp - 80), local10, officer_next4);    // $B63D
    *(word*)(fp - 84) = (*(word*)(fp - 84) - sub_9337(local10));    // $B648
    if (*(word*)(fp - 84)) {    // $B64C
    while (*(word*)(fp - 84)) {    // $B670
        *(byte*)((*(word*)(local10) + 13)) = 0;    // $B657
        assign_officer_prefecture(*(word*)(fp - 80), *(word*)(local10));    // $B664
        local10 = (local10 + 2);    // $B66A
        *(word*)(fp - 84) = (*(word*)(fp - 84) - 1);    // $B66E
    }
    }
L_B675:
L_B678:
    *(word*)(fp - 78) = (fp - 76);    // $B678
    if (!(*(word*)(*(word*)(fp - 78)))) return 9;    // $B67D
    *(byte*)((*(word*)(*(word*)(fp - 78)) + 4)) = ((unsigned)(*(word*)(fp - 82) - 0x733A) / (unsigned)24);    // $B690
    list_prepend_i4(*(word*)(fp - 82), *(word*)(*(word*)(fp - 78)));    // $B697
    sub_8C89(*(word*)(*(word*)(fp - 78)), 9);    // $B6A0
    *(word*)(fp - 86) = *(word*)(local10);    // $B6A6
    if (((*(byte*)((*(word*)(fp - 86) + 17)) & 63) == 6)) goto L_B6CB;    // $B6B2
    if (((*(byte*)((*(word*)(fp - 86) + 17)) & 63) == 7)) goto L_B6CB;    // $B6BF
L_B6CB:
    subtract_pct_byte((*(word*)(local10) + 13), 3);    // $B6C7
    goto L_B678;    // $B6CE
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank07.asm sub $B6D1
// $B6D1 select_officer_paged
// (body @ $B6D6)

word select_officer_paged(word arg1, word arg2) {
    local11 = 0x7947;    // $B6D9
    local9 = build_officer_list(arg2, local11, officer_next2);    // $B6E3
    sub_DD5C(0x7AB6, 70, 0);    // $B6EA
    if (local9) goto L_B701;    // $B6EF
    show_msg_a7de(29);    // $B6FB
    return 0;    // $B700
L_B701:
    sub_8B5B(1);    // $B702
    memmove(0xBE0A, 0x79EE, 4);    // $B70D
    load_palette(palette_buf);    // $B714
    list_page = 0;    // $B719
    list_page_max = ((unsigned)(local9 - 1) / (unsigned)13);    // $B720
    phi_b731_0 = local11;    // $B730
    phi_b731_1 = 1;    // $B730
    phi_b731_2 = (list_page_max ? 13 : local9);    // $B730
L_B731:
    draw_officer_roster(phi_b731_0, phi_b731_1, phi_b731_2);    // $B738
    msgbox_de54();    // $B73C
    draw_label_de6c(arg1);    // $B740
    if (((unsigned)list_page_max > (unsigned)list_page)) {    // $B750
    phi_push_b760 = 13;    // $B754
    } else {
    phi_push_b760 = (local9 - (list_page * 13));    // $B75F
    }
L_B760:
    local10 = grid_select(phi_push_b760, 3, 5, 0, 1, 13);    // $B76C
    if ((local10 != 1)) goto L_B7F0;    // $B771
    if (!(list_page_max)) goto L_B7EE;    // $B777
    set_cursor_xy(3, 19);    // $B77D
L_B788:
    render_text(msg_change);    // $B784
    if (input_pending()) goto L_B788;    // $B78B
    local10 = grid_select(1, 2, 19, 0, 0, 1);    // $B7A0
    syscall_invoke_struct(7, 3, 19, 6, 1, 0, 0);    // $B7A9
    if (((local10 == 1))) return 0;    // $B7B1
    list_page = (list_page + 1);    // $B7BA
    if (((unsigned)list_page > (unsigned)list_page_max)) {    // $B7C4
    list_page = 0;    // $B7C8
    }
L_B7CB:
    local8 = (list_page * 13);    // $B7D0
    dsel_b7e2 = ((unsigned)list_page_max > (unsigned)list_page);    // $B7E2
    phi_b731_0 = ((local8 << 1) + local11);    // $B7EB
    phi_b731_1 = (local8 + 1);    // $B7EB
    phi_b731_2 = (dsel_b7e2 ? 13 : (local9 - local8));    // $B7EB
    goto L_B731;    // $B7EB
L_B7EE:
    return 0;    // $B7EF
L_B7F0:
    local10 = (local10 + (list_page * 13));    // $B7F8
    return *(word*)((((local10 - 1) << 1) + local11));    // $B7FF
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank07.asm sub $B800
// $B800 cmd_incite_officer
// (body @ $B805)

word cmd_incite_officer(word arg1) {
    memmove(palette_buf, (fp - 46), 32);    // $B80E
    msgbox_de5c();    // $B812
    draw_label_de6c(msg_recruit_hero);    // $B818
    msgbox_de54();    // $B81C
    local11 = ((*(byte*)((arg1 + 4)) * 24) + 0x733A);    // $B829
    local6 = build_officer_list(local11, officer_list_buf, officer_next4);    // $B835
    local6 = (local6 - sub_9337(officer_list_buf));    // $B840
    if (((unsigned)local6 >= (unsigned)10)) {    // $B844
    show_msg_a7de(30);    // $B850
    return 255;    // $B857
    }
L_B858:
    local6 = build_officer_list(local11, officer_list_buf, officer_next2);    // $B863
    if (local6) goto L_B879;    // $B865
    show_msg_a7de(29);    // $B871
    return 255;    // $B878
L_B879:
    local10 = select_officer_paged(msg_recruit_who, local11);    // $B881
    if (select_officer_paged(msg_recruit_who, local11)) goto L_B8A6;    // $B882
    memmove((fp - 46), palette_buf, 32);    // $B88E
    sub_8B5B(0);    // $B893
    show_msg_a7e3();    // $B89E
    return 255;    // $B8A5
L_B8A6:
    if (((*(byte*)((local10 + 17)) & 63) == 33)) {    // $B8B0
    memmove((fp - 46), palette_buf, 32);    // $B8BC
    sub_8B5B(0);    // $B8C1
    draw_label_de6c(msg_you_cannot_meet_this_person);    // $B8C8
    return 255;    // $B8CF
    }
L_B8D0:
    memcpy_banked(1, 251, ((((unsigned)(local10 - 0x6005) / (unsigned)18) * 24) + 0x8017), (fp - 13), 1);    // $B8E9
    local9 = (*(byte*)(fp - 13) & 128);    // $B8F4
    draw_sprite_meta(0, 2, 12, 1, 1);    // $B901
    syscall_invoke_struct(8, 2, 12, 28, 8, 0xB7D8, 0xBA24, 243);    // $B914
    draw_char_map_cell(3, 13, local10);    // $B922
    local7 = rand_mod(2);    // $B92B
    if (apply_incite_prefecture(arg1, local10)) {    // $B939
    *(byte*)((local10 + 3)) = ((unsigned)(arg1 - 0x6005) / (unsigned)18);    // $B947
    if (!(((*(byte*)((local10 + 17)) & 63) == 55))) goto L_B966;    // $B952
    goto L_B974;    // $B963
L_B966:
L_B974:
    *(byte*)((local10 + 13)) = ((rand_mod(6) + 25) - difficulty);    // $B976
    set_officer_type(local10, 5);    // $B979
    list_relink_u2_i4(local11, local11, local10);    // $B980
    local8 = msg_s_has_decidedto_join_your;    // $B987
    } else {
    if (!(roll_percent(5))) goto L_B9A5;    // $B99A
L_B9A5:
    sub_word_saturating((arg1 + 14), 1);    // $B9A1
    local8 = msg_it_was_impossible_to_recruit;    // $B9A8
    }
L_B9B2:
    local7 = (local9 ? local7 : 2);    // $B9B2
    syscall_invoke_struct(8, 8, 13, 21, 6, 0xB8B8, 0, 243);    // $B9C0
    set_cursor_xy(9, 14);    // $B9C6
    draw_format(0xBF63, *(word*)(((local7 << 1) + 0xBE1D)));    // $B9D5
    draw_titled_de68(local8, load_char_record(local10));    // $B9E0
    delay_abortable(1);    // $B9E5
    redraw_sprite();    // $B9F0
    return 13;    // $B9F5
    }
}
