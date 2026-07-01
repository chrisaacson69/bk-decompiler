// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank15.asm sub $A0C4
// $A0C4 check_officer_aging
// (body @ $A0C9)

word check_officer_aging(word arg1, word arg2) {
    if ((!(((unsigned)turn_counter >= (unsigned)0x045B)))) return ((unsigned)turn_counter < (unsigned)0x045B);    // $A0D0
    if ((!(((*(byte*)((arg1 + 17)) & 63) != 33)))) return ((*(byte*)((arg1 + 17)) & 63) == 33);    // $A0DE
    phi_ret_a10c = ((*(byte*)((arg1 + 17)) & 160) == 160);    // $A0EE
    if (phi_ret_a10c) {    // $A0EE
    phi_ret_a10c = ((unsigned)arg2 > (unsigned)get_char_field23(arg1));    // $A0FA
    if (phi_ret_a10c) {    // $A0FA
    phi_ret_a10c = roll_percent(5);    // $A102
    if (phi_ret_a10c) {    // $A102
    phi_ret_a10c = set_officer_type(arg1, 55);    // $A108
    }
    }
    }
L_A10C:
    return phi_ret_a10c;    // $A10C
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank15.asm sub $A10D
// $A10D captured_officer_flee
// (body @ $A112)

word captured_officer_flee(word arg1) {
    local11 = *(byte*)((arg1 + 4));    // $A115
    local10 = ((local11 * 24) + 0x733A);    // $A11E
    if (!(((*(byte*)((arg1 + 17)) & 63) == 33))) goto L_A13C;    // $A129
    if (!(*(word*)((local10 + 22)))) goto L_A13C;    // $A130
    if (roll_percent(90)) {    // $A139
L_A13C:
    return roll_percent(90);    // $A13C
    }
L_A13D:
    if (!((*(byte*)(((*(byte*)((*(word*)((local10 + 22)) + 3)) * 18) + 0x6016)) & 63))) goto L_A152;    // $A14E
    return (*(byte*)(((*(byte*)((*(word*)((local10 + 22)) + 3)) * 18) + 0x6016)) & 63);    // $A151
    do {    // $A152
        local11 = rand_mod(49);    // $A158
        local10 = ((local11 * 24) + 0x733A);    // $A161
        if (!(*(word*)((local10 + 22)))) break;    // $A166
        if (!(((unsigned)*(byte*)((local10 + 18)) >= (unsigned)40))) break;    // $A170
    } while (!((*(byte*)(((*(byte*)((*(word*)((local10 + 22)) + 3)) * 18) + 0x6016)) & 63)));    // $A184
L_A187:
    if ((!(((unsigned)count_list_next2(local10) < (unsigned)35)))) return ((unsigned)count_list_next2(local10) >= (unsigned)35);    // $A18F
    migrate_wanderer(arg1, *(byte*)((arg1 + 4)), local11);    // $A199
    *(byte*)((arg1 + 5)) = muldiv(*(byte*)((arg1 + 5)), 3, 5);    // $A1AA
    return *(byte*)((arg1 + 5));    // $A1AB
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank15.asm sub $A1AC
// $A1AC process_prisoner
// (body @ $A1B1)

word process_prisoner(word arg1, word arg2) {
    check_officer_aging(arg1, arg2);    // $A1B3
    return captured_officer_flee(arg1);    // $A1BC
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank15.asm sub $A1BD
// $A1BD draw_event_banner
// (body @ $A1C2)

word draw_event_banner(void) {
    syscall_invoke_struct(8, 2, 3, 28, 17, 0xA004, 0xA1E0, 243);    // $A1D2
    return draw_status_bar(0);    // $A1E2
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank15.asm sub $A1E3
// $A1E3 mark_prefecture_event
// (body @ $A1E8)

word mark_prefecture_event(word arg1, word arg2) {
    local11 = ((arg1 * 27) + 0x97EC);    // $A1F0
    memcpy_banked(1, 251, (local11 + 12), &local10, 2);    // $A1FD
    return syscall_invoke_struct(7, *(byte*)&local10, *(byte*)(fp - 3), 1, 1, *(byte*)((arg2 + 0xBA99)), *(byte*)((arg2 + 0xBA9D)));    // $A21E
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank15.asm sub $A21F
// $A21F roll_5pct
// (body @ $A224)

word roll_5pct(void) {
    return roll_percent(5);    // $A229
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank15.asm sub $A22A
// $A22A roll_disaster_terrain
// (body @ $A22F)

word roll_disaster_terrain(word arg1) {
    local11 = ((arg1 * 24) + 0x7349);    // $A237
    return roll_percent((100 - *(byte*)(local11)));    // $A244
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank15.asm sub $A245
// $A245 prefecture_occupied
// (body @ $A24A)

word prefecture_occupied(word arg1) {
    return (*(word*)(((arg1 * 24) + 0x7350)) ? 1 : 0);    // $A25B
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank15.asm sub $A25C
// $A25C roll_scaled_event
// (body @ $A261)

word roll_scaled_event(void) {
    local11 = muldiv(((unsigned)turn_counter % (unsigned)6), 3, 2);    // $A26D
    return roll_percent(((rand_mod(6) + difficulty) + local11));    // $A280
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank15.asm sub $A281
// $A281 select_affected_prefectures
// (body @ $A286)

word select_affected_prefectures(word arg1) {
    local10 = 0x7A64;    // $A289
    local9 = 0;    // $A28B
    local11 = 0;    // $A28D
    do {    // $A28E
        if (!(roll_5pct())) goto L_A2C9;    // $A291
        if (sub_matches_player(((local11 * 24) + 0x733A))) {    // $A2A1
        phi_val_a2b7 = 1;    // $A2A5
        } else {
        phi_val_a2b7 = roll_percent((100 - (difficulty * 10)));    // $A2B3
        }
L_A2B7:
        if (!(phi_val_a2b7)) goto L_A2C9;    // $A2B7
        if (arg1) {    // $A2BB
        phi_val_a2c6 = (*(arg1))(local11);    // $A2C2
        } else {
        phi_val_a2c6 = 1;    // $A2C5
        }
L_A2C6:
        if (phi_val_a2c6) goto L_A2CD;    // $A2C6
L_A2C9:
        phi_val_a2ce = 0;    // $A2CA
        goto L_A2CE;    // $A2CA
L_A2CD:
        phi_val_a2ce = 1;    // $A2CD
L_A2CE:
        local8 = phi_val_a2ce;    // $A2CE
        local9 = (local8 ? local8 : local9);    // $A2D8
        local10 = (local10 + 2);    // $A2DB
        *(word*)((local10 + -2)) = local8;    // $A2E0
        local11 = (local11 + 1);    // $A2E3
    } while (((unsigned)local11 < (unsigned)49));    // $A2E8
    return local9;    // $A2EC
        }
        }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank15.asm sub $A2ED
// $A2ED random_damage_small
// (body @ $A2F2)

word random_damage_small(void) {
    return ((rand_mod(6) + (difficulty << 1)) + 10);    // $A2FF
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank15.asm sub $A300
// $A300 random_damage_med
// (body @ $A305)

word random_damage_med(void) {
    return ((rand_mod(11) + (difficulty << 1)) + 10);    // $A312
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank15.asm sub $A313
// $A313 random_damage_large
// (body @ $A318)

word random_damage_large(void) {
    return ((rand_mod(11) + (difficulty << 1)) + 25);    // $A326
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank15.asm sub $A327
// $A327 apply_event_blessing
// (body @ $A32C)

word apply_event_blessing(void) {
    if (!(roll_percent(90))) goto L_A336;    // $A332
    return roll_percent(90);    // $A335
L_A336:
    if (select_affected_prefectures(prefecture_occupied)) goto L_A341;    // $A33D
    return select_affected_prefectures(prefecture_occupied);    // $A340
L_A341:
    msgbox_de5c();    // $A341
    draw_label_de6c(msg_the_citizens_have_starteda_festival);    // $A347
    draw_sprite_meta(2, 11, 8, 1, 1);    // $A357
    load_palette(0xB03A);    // $A35E
    syscall_invoke_struct(7, 11, 8, 10, 9, 0, 0);    // $A369
    syscall_invoke_struct(8, 12, 9, 8, 7, 0xA7E0, 0xA818, 243);    // $A37B
    render_text_2x(0xBADC);    // $A382
    redraw_sprite();    // $A38D
    event_shown = 1;    // $A392
    draw_event_banner();    // $A395
    local6 = 0x7A64;    // $A39B
    local11 = 0;    // $A39D
L_A39E:
    local8 = ((local11 * 24) + 0x733A);    // $A3A6
    local6 = (local6 + 2);    // $A3A9
    if (!(*(word*)((local6 + -2)))) goto L_A454;    // $A3AD
    if (!((!(*(word*)((local8 + 22))) || !(((unsigned)*(byte*)((local8 + 18)) >= (unsigned)40))))) goto L_A3C5;    // $A3BE
    phi_val_a3c6 = 0;    // $A3C2
    goto L_A3C6;    // $A3C2
L_A3C5:
    phi_val_a3c6 = 1;    // $A3C5
L_A3C6:
    local5 = phi_val_a3c6;    // $A3C6
    mark_prefecture_event(local11, 0);    // $A3C9
    add_byte_clamped((local8 + 18), ((rand_mod(6) + 15) - difficulty), 100);    // $A3E0
    sub_byte_saturating((local8 + 14), (rand_mod(11) + 5));    // $A3EE
    local9 = build_officer_list(local8, officer_list_buf, deref_word);    // $A3FD
    local7 = 0x7947;    // $A401
    if (local5) goto L_A42D;    // $A403
    if (!(*(word*)((local8 + 22)))) goto L_A42D;    // $A40A
    if (!(((unsigned)*(byte*)((local8 + 18)) >= (unsigned)40))) goto L_A42D;    // $A414
L_A42D:
    add_word_clamped(((*(byte*)((*(word*)((local8 + 22)) + 3)) * 18) + 0x6013), 12, 0x03E7);    // $A429
    phi_val_a44d = 0;    // $A42E
    goto L_A44D;    // $A42E
L_A431:
    add_byte_clamped((*(word*)(local7) + 13), ((rand_mod(6) + 10) - difficulty), 100);    // $A444
    local7 = (local7 + 2);    // $A44A
    phi_val_a44d = (local10 + 1);    // $A44C
L_A44D:
    local10 = phi_val_a44d;    // $A44D
    if (((unsigned)local10 < (unsigned)local9)) goto L_A431;    // $A451
L_A454:
    local11 = (local11 + 1);    // $A456
    if (((unsigned)local11 < (unsigned)49)) goto L_A39E;    // $A45B
    return ((unsigned)local11 < (unsigned)49);    // $A45E
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank15.asm sub $A45F
// $A45F apply_event_famine
// (body @ $A464)

word apply_event_famine(void) {
    if (!(roll_percent((65 - difficulty)))) goto L_A475;    // $A471
    return roll_percent((65 - difficulty));    // $A474
L_A475:
    if (select_affected_prefectures(0)) goto L_A47E;    // $A47A
    return select_affected_prefectures(0);    // $A47D
L_A47E:
    msgbox_de5c();    // $A47E
    draw_label_de6c(msg_this_year_s_heavy_snowfallhas);    // $A484
    draw_sprite_meta(2, 11, 8, 1, 1);    // $A494
    load_palette(0xB03A);    // $A49B
    syscall_invoke_struct(7, 11, 8, 10, 9, 0, 0);    // $A4A6
    syscall_invoke_struct(8, 12, 9, 8, 7, 0xA700, 0xA738, 243);    // $A4B8
    render_text_2x(0xBB11);    // $A4BF
    redraw_sprite();    // $A4CA
    local8 = 0x7A64;    // $A4D1
    event_shown = 1;    // $A4D3
    draw_event_banner();    // $A4D6
    local11 = 0;    // $A4DA
L_A4DB:
    local10 = ((local11 * 24) + 0x733A);    // $A4E3
    local8 = (local8 + 2);    // $A4E6
    if (!(*(word*)((local8 + -2)))) goto L_A581;    // $A4EA
    mark_prefecture_event(local11, 1);    // $A4EF
    if (!((!(*(word*)((local10 + 22))) || !(((unsigned)*(byte*)((local10 + 18)) >= (unsigned)40))))) goto L_A508;    // $A501
    phi_val_a509 = 0;    // $A505
    goto L_A509;    // $A505
L_A508:
    phi_val_a509 = 1;    // $A508
L_A509:
    local9 = phi_val_a509;    // $A509
    subtract_pct_byte((local10 + 18), random_damage_small());    // $A512
    subtract_pct_byte((local10 + 16), 5);    // $A51B
    if (!(sub_matches_player(local10))) goto L_A533;    // $A52A
    goto L_A534;    // $A530
L_A533:
L_A534:
    sub_byte_saturating((local10 + 16), (0 + rand_mod(2)));    // $A53B
    add_byte_clamped((local10 + 14), (rand_mod(6) + 5), 100);    // $A54B
    if (!(local9)) goto L_A577;    // $A550
    if (!((!(*(word*)((local10 + 22))) || !(((unsigned)*(byte*)((local10 + 18)) >= (unsigned)40))))) goto L_A577;    // $A561
L_A577:
    sub_word_saturating(((*(byte*)((*(word*)((local10 + 22)) + 3)) * 18) + 0x6013), 12);    // $A573
    *(byte*)((local10 + 21)) = (*(byte*)((local10 + 21)) | 64);    // $A580
L_A581:
    local11 = (local11 + 1);    // $A583
    if (((unsigned)local11 < (unsigned)49)) goto L_A4DB;    // $A588
    return ((unsigned)local11 < (unsigned)49);    // $A58B
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank15.asm sub $A58C
// $A58C apply_event_flood
// (body @ $A591)

word apply_event_flood(void) {
    if (!(roll_percent((60 - difficulty)))) goto L_A5A2;    // $A59E
    return roll_percent((60 - difficulty));    // $A5A1
L_A5A2:
    if (select_affected_prefectures(roll_disaster_terrain)) goto L_A5AD;    // $A5A9
    return select_affected_prefectures(roll_disaster_terrain);    // $A5AC
L_A5AD:
    msgbox_de5c();    // $A5AD
    draw_label_de6c(msg_summer_has_brought_typhoons_the);    // $A5B3
    draw_sprite_meta(2, 11, 8, 1, 1);    // $A5C3
    load_palette(0xB03A);    // $A5CA
    syscall_invoke_struct(7, 11, 8, 10, 9, 0, 0);    // $A5D5
    syscall_invoke_struct(8, 12, 9, 8, 7, 0xA770, 0xA7A8, 243);    // $A5E7
    render_text_2x(0xBB4E);    // $A5EE
    redraw_sprite();    // $A5F9
    local7 = 0x7A64;    // $A600
    event_shown = 1;    // $A602
    draw_event_banner();    // $A605
    local11 = 0;    // $A609
L_A60A:
    local9 = ((local11 * 24) + 0x733A);    // $A612
    local10 = (local9 + 15);    // $A615
    local7 = (local7 + 2);    // $A618
    if (!(*(word*)((local7 + -2)))) goto L_A6A1;    // $A61C
    mark_prefecture_event(local11, 2);    // $A621
    if (!((!(*(word*)((local9 + 22))) || !(((unsigned)*(byte*)((local9 + 18)) >= (unsigned)40))))) goto L_A63A;    // $A633
    phi_val_a63b = 0;    // $A637
    goto L_A63B;    // $A637
L_A63A:
    phi_val_a63b = 1;    // $A63A
L_A63B:
    local8 = phi_val_a63b;    // $A63B
    subtract_pct_byte(local10, random_damage_large());    // $A641
    local10 = (local10 + 1);    // $A647
    subtract_pct_byte(local10, random_damage_small());    // $A64D
    local10 = (local10 + 1);    // $A653
    subtract_pct_byte(local10, random_damage_small());    // $A659
    local10 = (local10 + 1);    // $A65F
    subtract_pct_byte(local10, random_damage_large());    // $A665
    if (!(local8)) goto L_A691;    // $A66A
    if (!((!(*(word*)((local9 + 22))) || !(((unsigned)*(byte*)((local9 + 18)) >= (unsigned)40))))) goto L_A691;    // $A67B
L_A691:
    sub_word_saturating(((*(byte*)((*(word*)((local9 + 22)) + 3)) * 18) + 0x6013), 12);    // $A68D
L_A6A1:
    add_byte_clamped((local9 + 14), (rand_mod(6) + 15), 100);    // $A69D
    local11 = (local11 + 1);    // $A6A3
    if (((unsigned)local11 < (unsigned)49)) goto L_A60A;    // $A6A8
    return ((unsigned)local11 < (unsigned)49);    // $A6AB
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank15.asm sub $A6AC
// $A6AC apply_event_plague
// (body @ $A6B1)

word apply_event_plague(void) {
    if (!(roll_percent((85 - difficulty)))) goto L_A6C2;    // $A6BE
    return roll_percent((85 - difficulty));    // $A6C1
L_A6C2:
    if (select_affected_prefectures(roll_scaled_event)) goto L_A6CD;    // $A6C9
    return select_affected_prefectures(roll_scaled_event);    // $A6CC
L_A6CD:
    msgbox_de5c();    // $A6CD
    draw_label_de6c(msg_a_mysterious_epidemicis_spreading_the);    // $A6D3
    draw_sprite_meta(2, 11, 8, 1, 1);    // $A6E3
    load_palette(0xB03A);    // $A6EA
    syscall_invoke_struct(7, 11, 8, 10, 9, 0, 0);    // $A6F5
    syscall_invoke_struct(8, 12, 9, 8, 7, 0xA690, 0xA6C8, 243);    // $A707
    render_text_2x(0xBB8B);    // $A70E
    redraw_sprite();    // $A719
    if (event_shown) goto L_A72A;    // $A720
    draw_event_banner();    // $A723
    event_shown = 1;    // $A727
L_A72A:
    local4 = 0x7A64;    // $A72D
    local11 = 0;    // $A72F
L_A730:
    local7 = ((local11 * 24) + 0x733A);    // $A738
    local8 = (local7 + 15);    // $A73B
    local4 = (local4 + 2);    // $A73E
    if (!(*(word*)((local4 + -2)))) goto L_A7FA;    // $A742
    mark_prefecture_event(local11, 3);    // $A747
    if (!((!(*(word*)((local7 + 22))) || !(((unsigned)*(byte*)((local7 + 18)) >= (unsigned)40))))) goto L_A760;    // $A759
    phi_val_a761 = 0;    // $A75D
    goto L_A761;    // $A75D
L_A760:
    phi_val_a761 = 1;    // $A760
L_A761:
    local5 = phi_val_a761;    // $A761
    local8 = (local7 + 17);    // $A765
    subtract_pct_byte(local8, 5);    // $A768
    sub_byte_saturating(local8, (rand_mod(2) + difficulty));    // $A779
    local8 = (local8 + 1);    // $A77F
    subtract_pct_byte(local8, random_damage_small());    // $A785
    add_byte_clamped((local7 + 14), (rand_mod(6) + 5), 100);    // $A795
    if (!(local5)) goto L_A7C1;    // $A79A
    if (!((!(*(word*)((local7 + 22))) || !(((unsigned)*(byte*)((local7 + 18)) >= (unsigned)40))))) goto L_A7C1;    // $A7AB
L_A7C1:
    sub_word_saturating(((*(byte*)((*(word*)((local7 + 22)) + 3)) * 18) + 0x6013), 12);    // $A7BD
    local9 = build_officer_list(local7, officer_list_buf, deref_word);    // $A7CC
    local6 = 0x7947;    // $A7D0
    phi_val_a7f3 = 0;    // $A7D2
    goto L_A7F3;    // $A7D2
L_A7D5:
    subtract_pct_byte((*(word*)(local6) + 5), random_damage_med());    // $A7DD
    subtract_pct_byte((*(word*)(local6) + 16), random_damage_med());    // $A7EA
    local6 = (local6 + 2);    // $A7F0
    phi_val_a7f3 = (local10 + 1);    // $A7F2
L_A7F3:
    local10 = phi_val_a7f3;    // $A7F3
    if (((unsigned)local10 < (unsigned)local9)) goto L_A7D5;    // $A7F7
L_A7FA:
    local11 = (local11 + 1);    // $A7FC
    if (((unsigned)local11 < (unsigned)49)) goto L_A730;    // $A801
    return ((unsigned)local11 < (unsigned)49);    // $A804
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank15.asm sub $A805
// $A805 count_supporting_prefectures
// (body @ $A80A)

word count_supporting_prefectures(word arg1) {
    local7 = ((*(byte*)((arg1 + 3)) * 18) + 0x6005);    // $A814
    local8 = ((*(byte*)((local7 + 4)) * 24) + 0x733A);    // $A81F
    local9 = 0x733A;    // $A823
    local11 = 0;    // $A825
    local10 = 0;    // $A826
    while (((unsigned)local11 < (unsigned)49)) {    // $A855
        if (*(word*)((local9 + 22))) {    // $A82E
        if (officers_same_sub3(local8, local9)) {    // $A837
        if (*(word*)((local9 + 22))) {    // $A83E
        if (((unsigned)*(byte*)((local9 + 18)) >= (unsigned)40)) {    // $A848
        local10 = (local10 + 1);    // $A84D
        }
        }
        }
        }
L_A84E:
        local9 = (local9 + 24);    // $A851
        local11 = (local11 + 1);    // $A854
    }
    return local10;    // $A85D
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank15.asm sub $A85E
// $A85E decay_prefecture_edict
// (body @ $A863)

word decay_prefecture_edict(word arg1) {
    if (!((*(byte*)((arg1 + 21)) & 7))) goto L_A8B4;    // $A869
    if (!(arg1->subordinate)) goto L_A8B4;    // $A870
    local11 = ((*(byte*)((arg1->subordinate + 3)) * 18) + 0x6013);    // $A880
    if (sub_matches_player(arg1)) {    // $A886
L_A889:
    if (((unsigned)(count_supporting_prefectures(arg1->subordinate) * 12) > (unsigned)*(word*)(((*(byte*)((arg1->subordinate + 3)) * 18) + 0x6013)))) {    // $A8A5
    }
L_A8B4:
    sub_word_saturating(local11, (rand_mod(2) + 2));    // $A8B0
    *(byte*)((arg1 + 21)) = (*(byte*)((arg1 + 21)) & 248);    // $A8BE
    return *(byte*)((arg1 + 21));    // $A8BF
    }
L_A8C0:
    local10 = rand_mod(101);    // $A8C6
    if (!(((unsigned)local10 < (unsigned)60))) goto L_A8D9;    // $A8CB
L_A8D1:
    add_word_clamped(local11, 5, 100);    // $A8D2
    goto L_A8B4;    // $A8D6
L_A8D9:
    if (!(((unsigned)local10 < (unsigned)85))) goto L_A889;    // $A8DD
    goto L_A8D1;    // $A8E3
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank15.asm sub $A8E6
// $A8E6 generate_omen
// (body @ $A8EB)

word generate_omen(word arg1) {
    local9 = 5;    // $A8EC
    if (sub_matches_player(arg1)) {    // $A8F2
    local9 = (local9 + 10);    // $A8F9
    }
L_A8FA:
    phi_ret_aa37 = sub_is_type3(arg1);    // $A8FF
    if (phi_ret_aa37) {    // $A8FF
    phi_ret_aa37 = roll_percent(local9);    // $A907
    if (phi_ret_aa37) {    // $A907
    if (!(roll_percent(50))) goto L_A92C;    // $A910
    if (roll_percent(30)) {    // $A919
    *(byte*)(fp - 3) = 0;    // $A91D
    } else {
    *(byte*)(fp - 3) = 8;    // $A925
    goto L_A944;    // $A929
L_A92C:
    if (!(roll_percent(50))) goto L_A93E;    // $A932
    *(byte*)(fp - 3) = 16;    // $A937
    goto L_A944;    // $A93B
L_A93E:
    *(byte*)(fp - 3) = 24;    // $A940
    }
L_A944:
    *(byte*)&local10 = 3;    // $A944
    local11 = (rand_mod(3) + 1);    // $A94D
    if (arg1->subordinate) {    // $A952
    local11 = (local11 + ((unsigned)*(word*)(((*(byte*)((arg1->subordinate + 3)) * 18) + 0x6013)) / (unsigned)0x014A));    // $A96A
    }
L_A96B:
    local11 = (local11 & 7);    // $A96F
    *(byte*)((arg1 + 21)) = (*(byte*)((arg1 + 21)) & 224);    // $A97A
    *(byte*)((arg1 + 21)) = (*(byte*)((arg1 + 21)) | *(byte*)(fp - 3));    // $A985
    *(byte*)((arg1 + 21)) = (*(byte*)((arg1 + 21)) | local11);    // $A98F
    phi_ret_aa37 = sub_matches_player(arg1);    // $A995
    if (phi_ret_aa37) {    // $A995
    phi_ret_aa37 = sub_is_type3(arg1);    // $A99D
    if (phi_ret_aa37) {    // $A99D
    msgbox_de5c();    // $A9A0
    if ((local11 == 1)) {    // $A9A6
    draw_titled_de64(msg_brother_a_isterrorizing_the_townspeople, load_char_record(arg1->subordinate), *(word*)(((*(byte*)&local10 << 1) + tbl_beast_name)));    // $A9C0
    } else {
    if (!((*(byte*)&local10 == 1))) goto L_A9D5;    // $A9CC
    phi_push_a9de = msg_wolve;    // $A9D2
    goto L_A9DE;    // $A9D2
L_A9D5:
    phi_push_a9de = *(word*)(((*(byte*)&local10 << 1) + tbl_beast_name));    // $A9DD
L_A9DE:
    }
L_A9F1:
    draw_titled_de64(msg_brother_s_areterrorizing_the_townspeople, load_char_record(arg1->subordinate), local11, phi_push_a9de);    // $A9ED
    draw_sprite_meta(2, 11, 8, 1, 1);    // $A9FD
    load_palette(0xB03A);    // $AA04
    syscall_invoke_struct(7, 11, 8, 10, 9, 0, 0);    // $AA0F
    syscall_invoke_struct(8, 12, 9, 8, 7, 0xA850, 0xA888, 243);    // $AA21
    render_text_2x(0xBC29);    // $AA28
    phi_ret_aa37 = redraw_sprite();    // $AA33
L_AA37:
    return phi_ret_aa37;    // $AA37
    }
    }
    }
    }
    }
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank15.asm sub $AA38
// $AA38 bandit_raid_gold
// (body @ $AA3D)

word bandit_raid_gold(word arg1) {
    local9 = 0x7947;    // $AA40
    local10 = build_officer_list(arg1, local9, deref_word);    // $AA4A
    phi_val_aa70 = 0;    // $AA4C
    while (((unsigned)local11 < (unsigned)((unsigned)((local10 << 1) - arg1->gold) >> 1))) {    // $AA70
        if (((*(byte*)((*(word*)(local9) + 17)) & 63) == 5)) {    // $AA59
        }
L_AA6B:
        subtract_pct_byte((*(word*)(local9) + 13), (rand_mod(6) + 10));    // $AA67
        local9 = (local9 + 2);    // $AA6D
        phi_val_aa70 = (local11 + 1);    // $AA6F
        local11 = phi_val_aa70;    // $AA70
    }
    arg1->gold = 0;    // $AA86
    return 0;    // $AA87
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank15.asm sub $AA88
// $AA88 distribute_food_relief
// (body @ $AA8D)

word distribute_food_relief(word arg1) {
    local7 = 0x7947;    // $AA90
    local8 = build_officer_list(arg1, officer_list_buf, deref_word);    // $AA9C
    local11 = (((unsigned)prefecture_population(arg1) / (unsigned)5) - arg1->food);    // $AAAA
    local7 = (local7 + ((local8 - 1) << 1));    // $AAB1
    local10 = ((unsigned)local11 / (unsigned)local8);    // $AAB5
    if (!(((unsigned)((unsigned)local11 / (unsigned)local8) >= (unsigned)1))) goto L_AAD9;    // $AAB8
    phi_val_aacf = 0;    // $AABC
    goto L_AACF;    // $AABC
L_AABF:
    sub_byte_saturating((*(word*)(local7) + 16), local10);    // $AAC5
    local7 = (local7 + -2);    // $AACC
    phi_val_aacf = (local9 + 1);    // $AACE
L_AACF:
    local9 = phi_val_aacf;    // $AACF
    if (((unsigned)local9 < (unsigned)local8)) goto L_AABF;    // $AAD3
    goto L_AAFD;    // $AAD6
L_AAD9:
    phi_val_aaf2 = 0;    // $AADA
    goto L_AAF2;    // $AADA
L_AADD:
    sub_byte_saturating((*(word*)(((rand_mod(local8) << 1) + 0x7947)) + 16), 1);    // $AAEC
    phi_val_aaf2 = (local9 + 1);    // $AAF1
L_AAF2:
    local9 = phi_val_aaf2;    // $AAF2
    if (((unsigned)local9 < (unsigned)((unsigned)local11 % (unsigned)local8))) goto L_AADD;    // $AAFA
L_AAFD:
    arg1->food = 0;    // $AB01
    return 0;    // $AB02
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank15.asm sub $AB03
// $AB03 compute_national_power
// (body @ $AB08)

word compute_national_power(void) {
    local10 = 0;    // $AB09
    local11 = 0;    // $AB0B
    do {    // $AB0C
        if ((*(byte*)((local11 + 0x7238)) != 255)) {    // $AB16
        local10 = (local10 + *(word*)(((*(byte*)((local11 + 0x7238)) * 18) + 0x6013)));    // $AB2A
        }
L_AB2B:
        local11 = (local11 + 1);    // $AB2D
    } while (((unsigned)local11 < (unsigned)11));    // $AB31
    local10 = ((unsigned)local10 / (unsigned)count_active_lords());    // $AB3A
    char0_popularity = ((difficulty * 10) + local10);    // $AB42
    return ((difficulty * 10) + local10);    // $AB45
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank15.asm sub $AB46
// $AB46 officer_has_flag16
// (body @ $AB4B)

word officer_has_flag16(word arg1) {
    return (((*(byte*)((arg1 + 17)) & 63) & 16) == 16);    // $AB58
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank15.asm sub $AB59
// $AB59 check_wanderer_recruit
// (body @ $AB5E)

word check_wanderer_recruit(word arg1, word arg2) {
    if (!(arg2->subordinate)) return 0;    // $AB62
    local11 = ((*(byte*)((arg2->subordinate + 3)) * 18) + 0x6005);    // $AB74
    local10 = best_stat_index(arg1);    // $AB7A
    local9 = get_char_stat(local11, local10);    // $AB81
    local8 = get_char_field23(arg1);    // $AB87
    local7 = *(word*)((local11 + 14));    // $AB8B
    if ((!(((unsigned)local7 >= (unsigned)(local8 * 6))))) return 0;    // $AB93
    local9 = (muldiv(local9, sub_E3BF((local7 + 300)), sub_E3BF(((local8 * 10) + 300))) + 3);    // $ABB4
    return ((unsigned)(rand_mod(7) + max_char_stat3(arg1)) <= (unsigned)local9);    // $ABC4
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank15.asm sub $ABC5
// $ABC5 officer_wander
// (body @ $ABCA)

word officer_wander(word arg1) {
    *(word*)(fp - 15) = ((*(byte*)((arg1 + 4)) * 24) + 0x733A);    // $ABD4
    if ((!((!(((*(byte*)((arg1 + 17)) & 160) != 160)) || ((*(byte*)((arg1 + 17)) & 63) == 33))))) return ((*(byte*)((arg1 + 17)) & 63) == 33);    // $ABEF
    *(word*)(fp - 17) = 0;    // $ABF4
    if (!(officer_has_flag16(arg1))) goto L_AC69;    // $ABFB
    if (*(word*)((*(word*)(fp - 15) + 22))) goto L_AC0B;    // $AC03
    goto L_AC87;    // $AC08
L_AC0B:
    if ((*(byte*)(((*(byte*)((*(word*)((*(word*)(fp - 15) + 22)) + 3)) * 18) + 0x6016)) & 63)) goto L_AC4F;    // $AC1D
    if (!(((*(byte*)((arg1 + 17)) & 63) == 55))) goto L_AC4A;    // $AC2A
    if (*(word*)((*(word*)(fp - 15) + 22))) {    // $AC32
    if (!(((unsigned)*(byte*)((*(word*)(fp - 15) + 18)) >= (unsigned)40))) goto L_AC45;    // $AC3D
    } else {
    goto L_AC87;    // $AC47
L_AC4A:
    goto L_AC87;    // $AC4C
L_AC4F:
    if (!(sub_matches_player(*(word*)(fp - 15)))) goto L_AC61;    // $AC55
    goto L_AC87;    // $AC5E
L_AC61:
    goto L_AC87;    // $AC63
    goto L_AC89;    // $AC66
L_AC69:
    if (!(*(word*)((*(word*)(fp - 15) + 22)))) goto L_AC89;    // $AC6E
    if ((*(byte*)(((*(byte*)((*(word*)((*(word*)(fp - 15) + 22)) + 3)) * 18) + 0x6016)) & 63)) goto L_AC89;    // $AC83
    }
L_AC87:
    *(word*)(fp - 17) = 10;    // $AC87
L_AC89:
    phi_ret_ad1b = roll_percent(*(word*)(fp - 17));    // $AC8F
    if (phi_ret_ad1b) {    // $AC8F
    get_prefecture_adjacency(((*(byte*)((arg1 + 4)) * 24) + 0x733A), (fp - 25));    // $ACA8
    local11 = (fp - 25);    // $ACAF
    *(word*)(fp - 11) = 0;    // $ACB1
    *(byte*)(fp - 9) = 255;    // $ACB6
    while ((*(byte*)(local11) != 255)) {    // $ACE1
        if (prefecture_wanderer_room(((*(byte*)(local11) * 24) + 0x733A))) {    // $ACCA
        *(byte*)((*(word*)(fp - 11) + (fp - 9))) = *(byte*)(local11);    // $ACD8
        *(word*)(fp - 11) = (*(word*)(fp - 11) + 1);    // $ACDC
        }
L_ACDE:
        local11 = (local11 + 1);    // $ACE0
    }
    if (!(*(word*)(fp - 11))) return *(word*)(fp - 11);    // $ACEC
    *(word*)(fp - 13) = rand_mod(*(word*)(fp - 11));    // $ACF6
    phi_ret_ad1b = (*(byte*)((*(word*)(fp - 13) + (fp - 9))) != 255);    // $AD05
    if (phi_ret_ad1b) {    // $AD05
    phi_ret_ad1b = migrate_wanderer(arg1, *(byte*)((arg1 + 4)), *(byte*)((*(word*)(fp - 13) + (fp - 9))));    // $AD17
    }
    }
L_AD1B:
    return phi_ret_ad1b;    // $AD1B
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank15.asm sub $AD1C
// $AD1C prompt_officer_join
// (body @ $AD21)

word prompt_officer_join(word arg1, word arg2) {
    draw_sprite_meta(0, 2, 12, 1, 1);    // $AD2D
    syscall_invoke_struct(8, 2, 12, 28, 8, msg_ave_waitedlong_enough_prepare_for, 0xBA24, 243);    // $AD40
    draw_char_map_cell(3, 13, arg1);    // $AD4E
    syscall_invoke_struct(8, 8, 13, 21, 6, msg_s_lost, 0, 243);    // $AD5F
    set_cursor_xy(9, 14);    // $AD65
    draw_format(0xBCB6, msg_please_recruit_me);    // $AD6F
    map_focus = arg2;    // $AD74
    sub_DD7F(&local4, load_char_record(arg1));    // $AD81
    msgbox_de5c();    // $AD85
    draw_titled_de64(msg_brother_ofprefecture_wantsto_serve_you, load_char_record(((*(byte*)((arg2->subordinate + 3)) * 18) + 0x6005)), &local4, (*(byte*)((arg1 + 4)) + 1));    // $ADA7
    if (confirm_dialog()) {    // $ADAE
    msgbox_de5c();    // $ADB1
    draw_titled_de64(msg_s_hasjoined_your_band, &local4);    // $ADBB
    syscall_invoke_struct(7, 9, 14, 19, 4, 0, 0);    // $ADC7
    set_cursor_xy(9, 14);    // $ADCD
    draw_format(0xBCE0, msg_you_won_t_regretthis_w);    // $ADD7
    map_focus = 0;    // $ADDC
    redraw_sprite();    // $ADE6
    return 1;    // $ADEB
    }
L_ADEC:
    msgbox_de5c();    // $ADEC
    draw_titled_de64(msg_s_returnedhome_in_shame, &local4);    // $ADF6
    syscall_invoke_struct(7, 9, 14, 19, 4, 0, 0);    // $AE02
    set_cursor_xy(9, 14);    // $AE08
    draw_format(0xBD0C, msg_i_see_that_s_too);    // $AE12
    map_focus = 0;    // $AE17
    redraw_sprite();    // $AE21
    return 0;    // $AE26
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank15.asm sub $AE27
// $AE27 roll_join
// (body @ $AE2C)

word roll_join(void) {
    return roll_percent(((difficulty * 10) + 20));    // $AE38
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank15.asm sub $AE39
// $AE39 wanderer_joins
// (body @ $AE3E)

word wanderer_joins(word arg1) {
    local11 = ((*(byte*)((arg1 + 4)) * 24) + 0x733A);    // $AE48
    if (*(word*)((local11 + 22))) goto L_AE52;    // $AE4D
    return 0;    // $AE51
L_AE52:
    if (!((!(((*(byte*)((arg1 + 17)) & 63) == 55)) || (!(*(word*)((local11 + 22))) || (!(((unsigned)*(byte*)((local11 + 18)) >= (unsigned)40)) || !((*(byte*)(((*(byte*)((*(word*)((local11 + 22)) + 3)) * 18) + 0x6016)) & 63))))))) goto L_AE86;    // $AE81
    return 0;    // $AE85
L_AE86:
    if (!(((unsigned)prefecture_officer_count(local11) >= (unsigned)(get_prefecture_castles(local11) * 5)))) goto L_AEA1;    // $AE9C
    return 0;    // $AEA0
L_AEA1:
    if (!(check_wanderer_recruit(arg1, local11))) goto L_AF2E;    // $AEA7
    if (!(roll_percent(40))) goto L_AF2E;    // $AEB0
    if (!(sub_matches_player(local11))) goto L_AEC6;    // $AEB8
    if (prompt_officer_join(arg1, local11)) goto L_AECE;    // $AEC1
    return 0;    // $AEC5
L_AEC6:
    if (roll_join()) goto L_AECE;    // $AEC9
    return 0;    // $AECD
L_AECE:
    list_relink_u2_i0(local11, local11, arg1);    // $AED1
    *(byte*)((arg1 + 3)) = *(byte*)((*(word*)((local11 + 22)) + 3));    // $AEDE
    set_officer_type(arg1, 5);    // $AEE1
    *(byte*)((arg1 + 13)) = (rand_mod(11) + 30);    // $AEEF
    *(byte*)((*(byte*)((arg1 + 4)) + 0x7AC6)) = (*(byte*)((*(byte*)((arg1 + 4)) + 0x7AC6)) + 1);    // $AEFA
    *(byte*)((*(byte*)((arg1 + 4)) + 0x7AF7)) = (*(byte*)((*(byte*)((arg1 + 4)) + 0x7AF7)) - 1);    // $AF05
    if (!(list_sum_field16(local11))) goto L_AF2C;    // $AF0B
    if (!(((unsigned)*(byte*)((local11 + 19)) < (unsigned)15))) goto L_AF1D;    // $AF14
    *(byte*)((local11 + 19)) = 15;    // $AF1C
L_AF1D:
    if (!(((unsigned)*(byte*)((local11 + 20)) < (unsigned)15))) goto L_AF2C;    // $AF23
    *(byte*)((local11 + 20)) = 15;    // $AF2B
L_AF2C:
    return 1;    // $AF2D
L_AF2E:
    return 0;    // $AF2F
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank15.asm sub $AF30
// $AF30 officer_becomes_prisoner
// (body @ $AF35)

word officer_becomes_prisoner(word arg1) {
    local11 = ((*(byte*)((arg1 + 4)) * 24) + 0x733A);    // $AF3F
    if ((!((!(*(word*)((local11 + 22))) || (!(*(word*)((local11 + 22))) || (!(((unsigned)*(byte*)((local11 + 18)) < (unsigned)40)) || (*(byte*)(((*(byte*)((*(word*)((local11 + 22)) + 3)) * 18) + 0x6016)) & 63))))))) return (*(byte*)(((*(byte*)((*(word*)((local11 + 22)) + 3)) * 18) + 0x6016)) & 63);    // $AF69
    phi_ret_b038 = ((unsigned)prefecture_wanderer_count(local11) < (unsigned)35);    // $AF75
    if (phi_ret_b038) {    // $AF75
    phi_ret_b038 = ((*(byte*)((arg1 + 17)) & 63) == 55);    // $AF82
    if (phi_ret_b038) {    // $AF82
    phi_ret_b038 = roll_percent(5);    // $AF8A
    if (phi_ret_b038) {    // $AF8A
    memcpy_banked(1, 251, ((((unsigned)(arg1 - 0x6005) / (unsigned)18) * 24) + 0x8017), (fp - 5), 1);    // $AFA6
    local10 = ((*(byte*)(fp - 5) & 128) ? 0 : 1);    // $AFB9
    msgbox_de5c();    // $AFBA
    draw_titled_de64(msg_s_ofprefecture_has_beenapprehended_by, load_char_record(arg1), (*(byte*)((arg1 + 4)) + 1));    // $AFCB
    set_officer_type(arg1, 33);    // $AFD2
    draw_sprite_meta(0, 2, 12, 1, 1);    // $AFE2
    syscall_invoke_struct(8, 2, 12, 28, 8, msg_ave_waitedlong_enough_prepare_for, 0xBA24, 243);    // $AFF5
    draw_char_map_cell(3, 13, arg1);    // $B003
    syscall_invoke_struct(8, 8, 13, 21, 6, msg_s_lost, 0, 243);    // $B014
    set_cursor_xy(9, 14);    // $B01A
    draw_format(0xBDAB, *(word*)(((local10 << 1) + msg_xyou_must_eradicateevil_gao_qiu)));    // $B029
    phi_ret_b038 = redraw_sprite();    // $B034
    }
    }
    }
L_B038:
    return phi_ret_b038;    // $B038
}
