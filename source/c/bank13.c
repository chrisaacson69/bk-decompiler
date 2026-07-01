// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank13.asm sub $A048
// $A048 process_defeated_officer
// (body @ $A04D)

word process_defeated_officer(word arg1) {
    switch ((*(byte*)((arg1 + 17)) & 63)) {    // $A054
    case 6:
    case 7:
        phi_ret_a066 = place_defeated_wanderer(arg1);    // $A062
L_A066:
        return phi_ret_a066;    // $A066
    default:
        phi_ret_a066 = place_defeated_general(arg1);    // $A06C
        goto L_A066;    // $A06C
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank13.asm sub $A06F
// $A06F process_all_defeated
// (body @ $A074)

word process_all_defeated(void) {
    phi_val_a097 = 0x77ED;    // $A077
    while (*(word*)(local11)) {    // $A097
        if ((!(officer_processed(local11)) || ((unsigned)*(byte*)((local10 + 4)) >= (unsigned)49))) {    // $A088
        process_defeated_officer(local10);    // $A08C
        }
L_A095:
        mark_officer_processed(local11);    // $A091
        phi_val_a097 = (local11 + 7);    // $A096
        local11 = phi_val_a097;    // $A097
        local10 = *(word*)(local11);    // $A09A
    }
    phi_val_a0b5 = list_walk_77ed(1);    // $A0A3
    while (*(word*)(local11)) {    // $A0B5
        if (officer_processed(local11)) goto L_A0B3;    // $A0AB
L_A0B3:
        mark_officer_processed(local11);    // $A0AF
        phi_val_a0b5 = (local11 + 7);    // $A0B4
        local11 = phi_val_a0b5;    // $A0B5
        local10 = *(word*)(local11);    // $A0B8
    }
    return *(word*)(local11);    // $A0BC
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank13.asm sub $A0BD
// $A0BD resolve_battle_officers
// (body @ $A0C2)

word resolve_battle_officers(void) {
    if ((battle_winner == 1)) {    // $A0C7
    phi_ret_a0d3 = process_all_defeated();    // $A0CD
    } else {
    phi_ret_a0d3 = process_defeated_side();    // $A0D0
    }
L_A0D3:
    return phi_ret_a0d3;    // $A0D3
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank13.asm sub $A0D4
// $A0D4 sum_moral_stats
// (body @ $A0D9)

word sum_moral_stats(word arg1) {
    local10 = 0;    // $A0DA
    phi_val_a0eb = 0;    // $A0DC
    while (((unsigned)local11 < (unsigned)3)) {    // $A0EB
        local10 = (local10 + get_char_stat(arg1, local11));    // $A0E8
        phi_val_a0eb = (local11 + 1);    // $A0EA
        local11 = phi_val_a0eb;    // $A0EB
    }
    return local10;    // $A0F3
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank13.asm sub $A0F4
// $A0F4 officer_active
// (body @ $A0F9)

word officer_active(word arg1) {
    return (((unsigned)(*(byte*)((arg1 + 17)) & 63) <= (unsigned)7) && (*(byte*)((arg1 + 4)) != 255));    // $A114
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank13.asm sub $A115
// $A115 officer_present
// (body @ $A11A)

word officer_present(word arg1) {
    return ((*(byte*)((arg1 + 17)) & 128) && officer_active(arg1));    // $A132
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank13.asm sub $A133
// $A133 officer_fate_msg
// (body @ $A138)

word officer_fate_msg(word arg1) {
    *(byte*)(fp - 1) = (*(byte*)((arg1 + 17)) & 63);    // $A13F
    if ((!((*(byte*)(fp - 1) != 32)))) return msg_died;    // $A148
    local10 = ((*(byte*)((arg1 + 4)) * 24) + 0x733A);    // $A159
    if (!((*(byte*)(fp - 1) == 33))) goto L_A182;    // $A160
    if (!(*(word*)((local10 + 22)))) goto L_A182;    // $A167
    if (!(!((*(byte*)(((*(byte*)((*(word*)((local10 + 22)) + 3)) * 18) + 0x6016)) & 63)))) return msg_become_a_prisoner_be89;    // $A17B
    if ((*(byte*)(fp - 1) & 16)) {    // $A188
    *(byte*)&local11 = 22;    // $A18D
    goto L_A19D;    // $A193
L_A196:
    *(byte*)&local11 = 8;    // $A197
L_A19D:
    *(byte*)(fp - 1) = (*(byte*)(fp - 1) & 223);    // $A1A2
    } else {
    if ((*(byte*)(fp - 1) & 32)) goto L_A196;    // $A1AE
    *(byte*)&local11 = 0;    // $A1B2
    }
L_A1B5:
    return *(word*)((((*(byte*)(fp - 1) + *(byte*)&local11) << 1) + tbl_officer_fate_msg));    // $A1C4
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank13.asm sub $A1C5
// $A1C5 recompute_all_support
// (body @ $A1CA)

word recompute_all_support(void) {
    goto L_A1FB;    // $A1CB
L_A1CE:
    *(word*)(((*(byte*)(fp - 1) << 1) + (fp - 108))) = 0;    // $A1DA
    *(word*)((((*(byte*)(fp - 1) << 1) << 1) + (fp - 310))) = 0;    // $A1E8
    *(word*)((((*(byte*)(fp - 1) << 1) << 1) + (fp - 308))) = 0;    // $A1F6
L_A1FB:
    *(byte*)(fp - 1) = (*(byte*)(fp - 1) + 1);    // $A1FB
    if (((unsigned)*(byte*)(fp - 1) < (unsigned)49)) goto L_A1CE;    // $A204
    goto L_A291;    // $A208
L_A20B:
    phi_val_a25f = list_walk_77ed(*(byte*)&local11);    // $A213
    goto L_A25F;    // $A213
L_A216:
    if (!(officer_active(local9))) goto L_A258;    // $A21B
    if (is_recruitable(local9)) goto L_A25D;    // $A223
    *(byte*)(fp - 1) = *(byte*)((local9 + 4));    // $A229
    *(word*)(((*(byte*)(fp - 1) << 1) + (fp - 108))) = 1;    // $A238
    *(word*)(((((*(byte*)(fp - 1) << 1) << 1) + (*(byte*)&local11 << 1)) + (fp - 310))) = (*(word*)(((((*(byte*)(fp - 1) << 1) << 1) + (*(byte*)&local11 << 1)) + (fp - 310))) + *(byte*)((local9 + 16)));    // $A254
    goto L_A25D;    // $A255
L_A258:
    *(byte*)((local9 + 13)) = 0;    // $A25C
L_A25D:
    phi_val_a25f = (local8 + 7);    // $A25E
L_A25F:
    local8 = phi_val_a25f;    // $A25F
    local9 = *(word*)(local8);    // $A262
    if (*(word*)(local8)) goto L_A216;    // $A263
    local7 = list77df_elem(*(byte*)&local11);    // $A26E
    *(word*)(((*(byte*)&local11 << 1) + (fp - 314))) = *(byte*)((local7 + 2));    // $A27D
    *(word*)(((*(byte*)&local11 << 1) + (fp - 318))) = *(byte*)((local7 + 1));    // $A28C
L_A291:
    *(byte*)&local11 = (*(byte*)&local11 + 1);    // $A291
    if (((unsigned)*(byte*)&local11 < (unsigned)2)) goto L_A20B;    // $A299
    local10 = battle_attacker_prefecture();    // $A29F
    *(word*)(((((unsigned)(local10 - 0x733A) / (unsigned)24) << 1) + (fp - 108))) = 1;    // $A2B1
    local10 = battle_defender_prefecture();    // $A2B5
    *(word*)(((((unsigned)(local10 - 0x733A) / (unsigned)24) << 1) + (fp - 108))) = 1;    // $A2C7
    goto L_A3E5;    // $A2C9
L_A2CC:
    if (*(word*)(((*(byte*)(fp - 1) << 1) + (fp - 108)))) {    // $A2D7
    local10 = ((*(byte*)(fp - 1) * 24) + 0x733A);    // $A2E4
    reorg_officer_subs(local10);    // $A2ED
    *(word*)(fp - 110) = list_sum_field16(local10);    // $A2F6
    *(word*)(fp - 112) = *(byte*)((local10 + 19));    // $A2FC
    *(word*)(fp - 114) = *(byte*)((local10 + 20));    // $A302
    if (*(word*)(fp - 110)) goto L_A317;    // $A306
    *(byte*)((local10 + 19)) = 0;    // $A30E
    goto L_A3E0;    // $A314
L_A317:
    sub_word_saturating((fp - 110), *(word*)((((*(byte*)(fp - 1) << 1) << 1) + (fp - 310))));    // $A328
    sub_word_saturating((fp - 110), *(word*)((((*(byte*)(fp - 1) << 1) << 1) + (fp - 308))));    // $A33D
    *(word*)(fp - 112) = blend_pct_clamped100(*(word*)(fp - 112), *(word*)(fp - 110), *(word*)(fp - 314), *(word*)((((*(byte*)(fp - 1) << 1) << 1) + (fp - 310))));    // $A359
    *(word*)(fp - 114) = blend_pct_clamped100(*(word*)(fp - 114), *(word*)(fp - 110), *(word*)(fp - 318), *(word*)((((*(byte*)(fp - 1) << 1) << 1) + (fp - 310))));    // $A373
    *(word*)(fp - 110) = (*(word*)(fp - 110) + *(word*)((((*(byte*)(fp - 1) << 1) << 1) + (fp - 310))));    // $A385
    *(word*)(fp - 112) = blend_pct_clamped100(*(word*)(fp - 112), *(word*)(fp - 110), *(word*)(fp - 312), *(word*)((((*(byte*)(fp - 1) << 1) << 1) + (fp - 308))));    // $A39F
    *(word*)(fp - 114) = blend_pct_clamped100(*(word*)(fp - 114), *(word*)(fp - 110), *(word*)(fp - 316), *(word*)((((*(byte*)(fp - 1) << 1) << 1) + (fp - 308))));    // $A3B9
    *(byte*)((local10 + 19)) = min16(max16(15, *(word*)(fp - 112)), 100);    // $A3CD
L_A3E0:
    *(byte*)((local10 + 20)) = min16(max16(15, *(word*)(fp - 114)), 100);    // $A3E0
    }
L_A3E1:
L_A3E5:
    *(byte*)(fp - 1) = (*(byte*)(fp - 1) + 1);    // $A3E5
    if (((unsigned)*(byte*)(fp - 1) < (unsigned)49)) goto L_A2CC;    // $A3EE
    return ((unsigned)*(byte*)(fp - 1) < (unsigned)49);    // $A3F1
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank13.asm sub $A3F2
// $A3F2 liberate_ruler_officers
// (body @ $A3F7)

word liberate_ruler_officers(word arg1) {
    local10 = 0;    // $A3F8
    do {    // $A3F9
        *(word*)(((local10 << 1) + (fp - 106))) = 0;    // $A403
        local10 = (local10 + 1);    // $A406
    } while (((unsigned)local10 < (unsigned)49));    // $A40B
    *(byte*)(fp - 1) = ((unsigned)(arg1 - 0x6005) / (unsigned)18);    // $A416
    *(byte*)&local11 = *(byte*)((arg1 + 4));    // $A41C
    local9 = 0x6005;    // $A422
    local10 = 0;    // $A424
    while (((unsigned)local10 < (unsigned)255)) {    // $A469
        if ((*(byte*)((local9 + 3)) == *(byte*)(fp - 1))) {    // $A431
        if ((*(byte*)((local9 + 4)) != *(byte*)&local11)) {    // $A43D
        if (((unsigned)(*(byte*)((local9 + 17)) & 63) <= (unsigned)7)) {    // $A449
        capture_officer(1, local9);    // $A44E
        *(word*)(((*(byte*)((local9 + 4)) << 1) + (fp - 106))) = 1;    // $A45E
        }
        }
        }
L_A45F:
        local9 = (local9 + 18);    // $A462
        local10 = (local10 + 1);    // $A467
    }
    local10 = 0;    // $A472
    local8 = 0x733A;    // $A476
    while (((unsigned)local10 < (unsigned)49)) {    // $A4A4
        if (*(word*)(((local10 << 1) + (fp - 106)))) {    // $A483
        prefecture_flag[local10] = 0;    // $A48D
        }
L_A49A:
        reorg_officer_subs(local8);    // $A496
        local10 = (local10 + 1);    // $A49C
        local8 = (local8 + 24);    // $A4A1
    }
    return ((unsigned)local10 < (unsigned)49);    // $A4AB
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank13.asm sub $A4AC
// $A4AC mark_kin_processed
// (body @ $A4B1)

word mark_kin_processed(word arg1) {
    *(byte*)(fp - 3) = ((unsigned)(arg1 - 0x6005) / (unsigned)18);    // $A4B9
    *(word*)(fp - 5) = 0x6005;    // $A4BF
    local11 = 0;    // $A4C2
    goto L_A4F6;    // $A4C3
L_A4C6:
    if (!((*(byte*)((*(word*)(fp - 5) + 3)) == *(byte*)(fp - 3)))) goto L_A4EA;    // $A4D0
    if (!((*(word*)(fp - 5) != arg1))) goto L_A4EA;    // $A4D7
    if (!(officer_present(*(word*)(fp - 5)))) goto L_A4EA;    // $A4E0
L_A4EA:
    capture_officer(1, *(word*)(fp - 5));    // $A4E6
    *(word*)(fp - 5) = (*(word*)(fp - 5) + 18);    // $A4EE
    local11 = (local11 + 1);    // $A4F4
L_A4F6:
    if (((unsigned)local11 < (unsigned)255)) goto L_A4C6;    // $A4FB
    return ((unsigned)local11 < (unsigned)255);    // $A4FE
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank13.asm sub $A4FF
// $A4FF transfer_ruler_officers
// (body @ $A504)

word transfer_ruler_officers(word arg1, word arg2) {
    local10 = 0;    // $A505
    do {    // $A506
        *(word*)(((local10 << 1) + (fp - 106))) = 0;    // $A510
        local10 = (local10 + 1);    // $A513
    } while (((unsigned)local10 < (unsigned)49));    // $A518
    *(byte*)(fp - 1) = ((unsigned)(arg1 - 0x6005) / (unsigned)18);    // $A523
    *(byte*)&local11 = ((unsigned)(arg2 - 0x6005) / (unsigned)18);    // $A52E
    local9 = 0x6005;    // $A534
    local10 = 0;    // $A536
    while (((unsigned)local10 < (unsigned)255)) {    // $A59F
        if ((*(byte*)((local9 + 3)) == *(byte*)(fp - 1))) {    // $A543
        if ((*(byte*)((local9 + 17)) & 128)) {    // $A54E
        if (((unsigned)(*(byte*)((local9 + 17)) & 63) <= (unsigned)7)) {    // $A55A
        if ((((*(byte*)((local9 + 17)) & 63) == 6) || ((*(byte*)((local9 + 17)) & 63) == 7))) {    // $A572
        }
L_A57B:
        set_officer_type(local9, 5);    // $A577
        *(byte*)((local9 + 3)) = *(byte*)&local11;    // $A581
        set_loyalty_after_capture(local9, arg2);    // $A584
        *(word*)(((*(byte*)((local9 + 4)) << 1) + (fp - 106))) = 1;    // $A594
        }
        }
        }
L_A595:
        local9 = (local9 + 18);    // $A598
        local10 = (local10 + 1);    // $A59D
    }
    *(word*)(((((unsigned)(battle_attacker_prefecture() - 0x733A) / (unsigned)24) << 1) + (fp - 106))) = 1;    // $A5BA
    *(word*)(((((unsigned)(battle_defender_prefecture() - 0x733A) / (unsigned)24) << 1) + (fp - 106))) = 1;    // $A5CE
    local10 = 0;    // $A5D0
    local8 = 0x733A;    // $A5D4
    while (((unsigned)local10 < (unsigned)49)) {    // $A609
        if (*(word*)(((local10 << 1) + (fp - 106)))) {    // $A5E1
        *(byte*)((((unsigned)(local8 - 0x733A) / (unsigned)24) + 0x7290)) = 0;    // $A5F2
        }
L_A5FF:
        reorg_officer_subs(local8);    // $A5FB
        local10 = (local10 + 1);    // $A601
        local8 = (local8 + 24);    // $A606
    }
    return ((unsigned)local10 < (unsigned)49);    // $A610
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank13.asm sub $A611
// $A611 strongest_vassal_leader
// (body @ $A616)

word strongest_vassal_leader(word arg1) {
    *(word*)(fp - 11) = 0;    // $A617
    *(word*)(fp - 7) = 0;    // $A61A
    *(byte*)(fp - 3) = ((unsigned)(arg1 - 0x6005) / (unsigned)18);    // $A624
    *(word*)(fp - 13) = 0x733A;    // $A62A
    local11 = 0;    // $A62D
    while (((unsigned)local11 < (unsigned)49)) {    // $A675
        *(word*)(fp - 9) = *(word*)((*(word*)(fp - 13) + 22));    // $A636
        if (*(word*)(fp - 9)) {    // $A63A
        if ((*(word*)(fp - 9) != arg1)) {    // $A641
        if ((*(byte*)((*(word*)(fp - 9) + 3)) == *(byte*)(fp - 3))) {    // $A64E
        *(word*)(fp - 5) = sum_moral_stats(*(word*)(fp - 9));    // $A657
        if (((unsigned)*(word*)(fp - 5) >= (unsigned)*(word*)(fp - 7))) {    // $A65E
        *(word*)(fp - 11) = *(word*)(fp - 9);    // $A663
        *(word*)(fp - 7) = *(word*)(fp - 5);    // $A667
        }
        }
        }
        }
L_A669:
        *(word*)(fp - 13) = (*(word*)(fp - 13) + 24);    // $A66D
        local11 = (local11 + 1);    // $A673
    }
    return *(word*)(fp - 11);    // $A67E
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank13.asm sub $A67F
// $A67F finalize_battle_aftermath
// (body @ $A684)

word finalize_battle_aftermath(void) {
    local7 = 0;    // $A685
    set_sound_param(0);    // $A687
    if (status_active) goto L_A6A8;    // $A68E
    fade_out();    // $A691
    clear_nametable();    // $A694
    if (pending_event) goto L_A6A8;    // $A69A
L_A6A8:
    refresh_screen();    // $A6A4
    if ((battle_ui_arg == 255)) goto L_A7AA;    // $A6AF
    local8 = ((*(byte*)((battle_ui_arg + 0x7238)) * 18) + 0x6005);    // $A6C1
    *(byte*)(fp - 5) = ((unsigned)(local8 - 0x6005) / (unsigned)18);    // $A6CA
    local7 = strongest_vassal_leader(local8);    // $A6D2
    *(word*)(((battle_ui_arg << 1) + 0x7243)) = 0;    // $A6DD
    *(word*)(((battle_ui_arg << 1) + 0x7259)) = 0;    // $A6E8
    local11 = find_player_slot_for(local8);    // $A6EE
    if (!(local7)) goto L_A744;    // $A6F0
    set_officer_type(local7, 3);    // $A6F5
    *(byte*)((battle_ui_arg + 0x7238)) = ((unsigned)(local7 - 0x6005) / (unsigned)18);    // $A709
    *(byte*)((local7 + 13)) = 0;    // $A70E
    *(byte*)((battle_ui_arg + 0x726F)) = 50;    // $A719
    *(word*)(fp - 17) = *(word*)((local8 + 14));    // $A71D
    if (!(*(word*)(((battle_ui_arg << 1) + 0x727A)))) goto L_A735;    // $A728
L_A735:
    sub_word_saturating((fp - 17), 100);    // $A731
    *(word*)((local7 + 14)) = *(word*)(fp - 17);    // $A73A
    transfer_ruler_officers(local8, local7);    // $A73D
    goto L_A75F;    // $A741
L_A744:
    *(byte*)((battle_ui_arg + 0x7238)) = 255;    // $A74F
    *(byte*)((battle_ui_arg + 0x726F)) = 0;    // $A759
L_A75F:
    mark_kin_processed(local8);    // $A75B
    *(word*)((local8 + 14)) = 0;    // $A763
    *(word*)(((battle_ui_arg << 1) + 0x727A)) = 0;    // $A76E
    if ((local11 == 255)) goto L_A781;    // $A774
    player_slots[local11] = 255;    // $A780
L_A781:
    local10 = 0;    // $A782
L_A783:
    *(byte*)((((battle_ui_arg * 11) + local10) + 0x72C1)) = 0;    // $A790
    *(byte*)(((battle_ui_arg + (local10 * 11)) + 0x72C1)) = 0;    // $A7A0
    local10 = (local10 + 1);    // $A7A3
    if (((unsigned)local10 < (unsigned)11)) goto L_A783;    // $A7A7
L_A7AA:
    recompute_all_support();    // $A7AA
    if (battle_winner) goto L_A7C6;    // $A7B0
    local5 = ((*(byte*)((battle_defender_officer() + 3)) * 18) + 0x6005);    // $A7BF
    battle_attacker_officer();    // $A7C0
    goto L_A7D6;    // $A7C3
L_A7C6:
    local5 = ((*(byte*)((battle_attacker_officer() + 3)) * 18) + 0x6005);    // $A7D2
L_A7D6:
    local6 = ((*(byte*)((battle_defender_officer() + 3)) * 18) + 0x6005);    // $A7DF
    if ((battle_ui_arg != 255)) goto L_A83A;    // $A7E7
    if (!(is_recruitable(local6))) goto L_A83A;    // $A7EF
    liberate_ruler_officers(local6);    // $A7F3
    *(byte*)(fp - 15) = sub_C169(((unsigned)(local6 - 0x6005) / (unsigned)18));    // $A804
    *(byte*)((*(byte*)(fp - 15) + 0x726F)) = 0;    // $A810
    local10 = 0;    // $A812
L_A813:
    *(byte*)((((*(byte*)(fp - 15) * 11) + local10) + 0x72C1)) = 0;    // $A820
    *(byte*)(((*(byte*)(fp - 15) + (local10 * 11)) + 0x72C1)) = 0;    // $A830
    local10 = (local10 + 1);    // $A833
    if (((unsigned)local10 < (unsigned)11)) goto L_A813;    // $A837
L_A83A:
    sub_DD7F((fp - 33), load_char_record(local6));    // $A844
    phi_ret_a8bc = status_active;    // $A84B
    if (!(phi_ret_a8bc)) goto L_A8BC;    // $A84B
    phi_ret_a8bc = sub_matches_player2(local5);    // $A853
    if (phi_ret_a8bc) goto L_A8BC;    // $A853
    phi_ret_a8bc = officer_in_pool(local6);    // $A85B
    if (!(phi_ret_a8bc)) goto L_A8BC;    // $A85B
    phi_ret_a8bc = ((unsigned)(local6 - 0x6005) / (unsigned)18);    // $A866
    if (!(phi_ret_a8bc)) goto L_A8BC;    // $A866
    msgbox_de5c();    // $A869
    if ((battle_ui_arg != 255)) goto L_A886;    // $A873
    phi_a8b0_0 = msg_s_hasescaped_captureby;    // $A883
    phi_a8b0_1 = (fp - 33);    // $A883
    phi_a8b0_2 = load_char_record(local5);    // $A883
    goto L_A8B0;    // $A883
L_A886:
    if (!(((*(byte*)((local6 + 17)) & 63) == 32))) goto L_A8A3;    // $A890
    phi_a8b0_0 = msg_s_hasfallen_into_s_hands;    // $A8A0
    phi_a8b0_1 = (fp - 33);    // $A8A0
    phi_a8b0_2 = load_char_record(local5);    // $A8A0
    goto L_A8B0;    // $A8A0
L_A8A3:
    phi_a8b0_0 = msg_s_is_nowa;    // $A8AD
    phi_a8b0_1 = (fp - 33);    // $A8AD
    phi_a8b0_2 = officer_fate_msg(local6);    // $A8AD
L_A8B0:
    draw_titled_de64(phi_a8b0_0, phi_a8b0_1, phi_a8b0_2);    // $A8B0
    delay_abortable(2);    // $A8B5
    phi_ret_a8bc = msgbox_de5c();    // $A8B9
L_A8BC:
    return phi_ret_a8bc;    // $A8BC
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank13.asm sub $A8BD
// $A8BD draw_result_screen_win
// (body @ $A8C2)

word draw_result_screen_win(void) {
    fade_out();    // $A8C2
    clear_nametable();    // $A8C5
    status_active = 0;    // $A8C9
    syscall_invoke_struct(6, 0, 152, 158);    // $A8D4
    syscall_invoke_struct(7, 2, 3, 28, 24, 0, 0);    // $A8E1
    syscall_invoke_struct(8, 7, 3, 19, 2, 0xACF0, 0xAD16, 243);    // $A8F4
    return syscall_invoke_struct(8, 2, 14, 28, 13, msg_let_theblow_be_clean, 0, 248);    // $A909
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank13.asm sub $A90A
// $A90A draw_result_screen_lose
// (body @ $A90F)

word draw_result_screen_lose(void) {
    fade_out();    // $A90F
    clear_nametable();    // $A912
    status_active = 0;    // $A916
    syscall_invoke_struct(6, 0, 152, 158);    // $A921
    syscall_invoke_struct(7, 2, 5, 28, 8, 0, 0);    // $A92D
    return syscall_invoke_struct(7, 2, 17, 28, 8, 0, 0);    // $A93E
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank13.asm sub $A93F
// $A93F set_result_cursor
// (body @ $A944)

word set_result_cursor(word arg1, word arg2) {
    *(byte*)(fp - 1) = (*(byte*)&arg1 + 15);    // $A948
    syscall_invoke_struct(7, 3, *(byte*)(fp - 1), 26, 2, 0, 0);    // $A956
    return set_cursor_clamped((15 - ((unsigned)*(byte*)&arg2 >> 1)), *(byte*)(fp - 1));    // $A96C
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank13.asm sub $A96D
// $A96D officer_home_prefecture
// (body @ $A972)

word officer_home_prefecture(word arg1) {
    if ((!((*(byte*)((arg1 + 4)) == 255)))) return ((*(byte*)((arg1 + 4)) * 24) + 0x733A);    // $A979
    phi_val_a99b = list_walk_77ed(0);    // $A98C
    while (*(word*)(local9)) {    // $A99B
        if (((arg1 == local11))) return battle_defender_prefecture();    // $A992
        phi_val_a99b = (local9 + 7);    // $A99A
        local9 = phi_val_a99b;    // $A99B
        local11 = *(word*)(local9);    // $A99E
    }
    return battle_attacker_prefecture();    // $A9A5
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank13.asm sub $A9A6
// $A9A6 prefecture_has_room
// (body @ $A9AB)

word prefecture_has_room(word arg1) {
    *(byte*)&local11 = (get_prefecture_castles(arg1) * 5);    // $A9B9
    *(byte*)(fp - 1) = list_count(arg1);    // $A9C1
    return ((unsigned)*(byte*)(fp - 1) < (unsigned)*(byte*)&local11);    // $A9CD
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank13.asm sub $A9CE
// $A9CE prefecture_under35
// (body @ $A9D3)

word prefecture_under35(word arg1) {
    return ((unsigned)count_list_next2(arg1) < (unsigned)35);    // $A9DB
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank13.asm sub $A9DC
// $A9DC officer_battleworthy
// (body @ $A9E1)

word officer_battleworthy(word arg1) {
    return ((unsigned)muldiv((*(byte*)((arg1 + 13)) + 150), *(byte*)((arg1 + 5)), 250) >= (unsigned)10);    // $A9F5
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank13.asm sub $A9F6
// $A9F6 officer_can_flee
// (body @ $A9FB)

word officer_can_flee(word arg1) {
    return (((unsigned)*(byte*)((arg1 + 5)) >= (unsigned)10) && roll_percent(20));    // $AA11
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank13.asm sub $AA12
// $AA12 officer_processed
// (body @ $AA17)

word officer_processed(word arg1) {
    return ((*(byte*)((arg1 + 2)) & 4) ? 1 : 0);    // $AA24
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank13.asm sub $AA25
// $AA25 officer_flag80
// (body @ $AA2A)

word officer_flag80(word arg1) {
    return ((*(byte*)((arg1 + 2)) & 128) ? 1 : 0);    // $AA39
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank13.asm sub $AA3A
// $AA3A officer_in_pool
// (body @ $AA3F)

word officer_in_pool(word arg1) {
    phi_val_aa50 = 0x7A68;    // $AA42
    while (*(word*)(local11)) {    // $AA50
        if ((!((*(word*)(local11) != arg1)))) return 1;    // $AA49
        phi_val_aa50 = (local11 + 2);    // $AA4F
        local11 = phi_val_aa50;    // $AA50
    }
    return 0;    // $AA57
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank13.asm sub $AA58
// $AA58 officer_serves_prefecture
// (body @ $AA5D)

word officer_serves_prefecture(word arg1, word arg2) {
    local11 = arg1->subordinate;    // $AA61
    if (!(!(arg1->subordinate))) return (((*(byte*)((local11 + 3)) * 18) + 0x6005) == arg2);    // $AA62
    return 0;    // $AA73
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank13.asm sub $AA74
// $AA74 find_adjacent_enemy_pref
// (body @ $AA79)

word find_adjacent_enemy_pref(word arg1) {
    local10 = battle_attacker_prefecture();    // $AA7C
    local8 = ((*(byte*)((arg1 + 3)) * 18) + 0x6005);    // $AA87
    get_prefecture_adjacency(local10, &local4);    // $AA94
    phi_val_aab5 = &local4;    // $AA9B
    while ((*(byte*)(local11) != 255)) {    // $AAB5
        local9 = ((*(byte*)(local11) * 24) + 0x733A);    // $AAA7
        if ((!((*(word*)((local9 + 22)) != local8)))) return local9;    // $AAAE
        phi_val_aab5 = (local11 + 1);    // $AAB4
        local11 = phi_val_aab5;    // $AAB5
    }
    return 0;    // $AAC0
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank13.asm sub $AAC1
// $AAC1 classify_flee_target
// (body @ $AAC6)

word classify_flee_target(word arg1, word arg2) {
    local11 = strongest_neighbor_with_room(arg1, arg2);    // $AACC
    if (!(!(strongest_neighbor_with_room(arg1, arg2)))) return ((unsigned)(local11 - 0x733A) / (unsigned)24);    // $AACD
    local11 = strongest_serving_neighbor(arg1, arg2);    // $AADF
    if (!(!(strongest_serving_neighbor(arg1, arg2)))) return (((unsigned)(local11 - 0x733A) / (unsigned)24) + 100);    // $AAE0
    local11 = best_empty_neighbor(arg1);    // $AAF3
    if (!(!(best_empty_neighbor(arg1)))) return (((unsigned)(local11 - 0x733A) / (unsigned)24) + 200);    // $AAF4
    return 255;    // $AB06
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank13.asm sub $AB07
// $AB07 officer_in_winner_list
// (body @ $AB0C)

word officer_in_winner_list(word arg1) {
    phi_val_ab1e = list_walk_77ed(0);    // $AB11
    while (*(word*)(local11)) {    // $AB1E
        if (((arg1 == local10))) return 1;    // $AB17
        phi_val_ab1e = (local11 + 7);    // $AB1D
        local11 = phi_val_ab1e;    // $AB1E
        local10 = *(word*)(local11);    // $AB21
    }
    return 0;    // $AB26
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank13.asm sub $AB27
// $AB27 pool_list_end
// (body @ $AB2C)

word pool_list_end(void) {
    phi_val_ab34 = 0x7A68;    // $AB2F
    while (*(word*)(local11)) {    // $AB34
        phi_val_ab34 = (local11 + 2);    // $AB33
        local11 = phi_val_ab34;    // $AB34
    }
    return local11;    // $AB3B
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank13.asm sub $AB3C
// $AB3C release_officer_to_pool
// (body @ $AB41)

word release_officer_to_pool(word arg1) {
    if (officer_in_pool(arg1)) goto L_AB93;    // $AB46
    if (officer_processed(officer_roster_node(arg1))) goto L_AB93;    // $AB53
    local11 = pool_list_end();    // $AB59
    if (player_side) {    // $AB5D
    if (!(officer_in_winner_list(arg1))) goto L_AB76;    // $AB65
    try_unlink_4(officer_home_prefecture(arg1), arg1);    // $AB6F
    } else {
    }
L_AB81:
    try_unlink_0(officer_home_prefecture(arg1), arg1);    // $AB7D
    *(byte*)((arg1 + 4)) = 255;    // $AB87
    local11 = (local11 + 2);    // $AB8A
    *(word*)((local11 + -2)) = arg1;    // $AB8F
    *(word*)(local11) = 0;    // $AB92
L_AB93:
    return 1;    // $AB94
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank13.asm sub $AB95
// $AB95 officer_defeated
// (body @ $AB9A)

word officer_defeated(word arg1) {
    local11 = officer_home_prefecture(arg1);    // $AB9F
    if ((battle_active != 1)) goto L_AC0F;    // $ABA5
    if (!(((*(byte*)((arg1 + 17)) & 63) == 3))) goto L_ABE4;    // $ABB1
    battle_ui_arg = sub_C169(((unsigned)(arg1 - 0x6005) / (unsigned)18));    // $ABC1
    sub_DD7F(0x7937, load_char_record(arg1));    // $ABCD
    if (sub_matches_player2(arg1)) {    // $ABD6
    pending_event = 2;    // $ABDA
    captured_officer = arg1;    // $ABDE
    goto L_AC15;    // $ABE1
L_ABE4:
    if ((*(byte*)((arg1 + 17)) & 63)) goto L_AC15;    // $ABEB
    pending_event = 4;    // $ABEF
    defeated_ruler_id = ((unsigned)(battle_loser_leader() - 0x6005) / (unsigned)18);    // $ABFC
    sub_DD7F(0x7937, load_char_record(arg1));    // $AC08
    goto L_AC15;    // $AC0C
L_AC0F:
    }
L_AC15:
    try_unlink_0(local11, arg1);    // $AC11
    *(byte*)((arg1 + 4)) = ((unsigned)(local11 - 0x733A) / (unsigned)24);    // $AC20
    set_officer_type(arg1, 32);    // $AC24
    return 1;    // $AC29
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank13.asm sub $AC2A
// $AC2A mark_officer_processed
// (body @ $AC2F)

word mark_officer_processed(word arg1) {
    *(byte*)((arg1 + 2)) = (*(byte*)((arg1 + 2)) | 4);    // $AC36
    return *(byte*)((arg1 + 2));    // $AC37
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank13.asm sub $AC38
// $AC38 capture_officer
// (body @ $AC3D)

word capture_officer(word arg1, word arg2) {
    if (!(arg2)) return arg2;    // $AC3E
    if ((*(byte*)(((*(byte*)((arg2 + 3)) * 18) + 0x6016)) & 63)) goto L_AC58;    // $AC50
    goto L_AC5A;    // $AC55
L_AC58:
L_AC5A:
    set_officer_type(arg2, 55);    // $AC5B
    if (arg1) {    // $AC60
    phi_ret_ac82 = list_relink_u0_i2(officer_home_prefecture(arg2), pick_capture_prefecture(arg2), arg2);    // $AC74
    } else {
    phi_ret_ac82 = list_prepend_i2(pick_capture_prefecture(arg2), arg2);    // $AC7E
    }
L_AC82:
    return phi_ret_ac82;    // $AC82
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank13.asm sub $AC83
// $AC83 try_flee_or_capture
// (body @ $AC88)

word try_flee_or_capture(word arg1) {
    if (!(!(officer_processed(officer_roster_node(arg1))))) return officer_processed(officer_roster_node(arg1));    // $AC92
    if (officer_can_flee(arg1)) {    // $AC9B
    capture_officer(1, arg1);    // $ACA0
    phi_ret_acb6 = mark_officer_processed(officer_roster_node(arg1));    // $ACAE
    } else {
    phi_ret_acb6 = release_officer_to_pool(arg1);    // $ACB2
    }
L_ACB6:
    return phi_ret_acb6;    // $ACB6
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank13.asm sub $ACB7
// $ACB7 relink_officer_to
// (body @ $ACBC)

word relink_officer_to(word arg1, word arg2) {
    phi_ret_ad20 = officer_processed(officer_roster_node(arg2));    // $ACC6
    if (phi_ret_ad20) goto L_AD20;    // $ACC6
    if (!(player_side)) goto L_AD14;    // $ACCC
    if (!(officer_in_winner_list(arg2))) goto L_AD14;    // $ACD4
    if (*(word*)(((sub_C169(((unsigned)(((*(byte*)((arg2 + 3)) * 18) + 0x6005) - 0x6005) / (unsigned)18)) << 1) + 0x7243))) {    // $ACF3
    phi_ret_ad20 = list_relink_u4_i4(officer_home_prefecture(arg2), arg1, arg2);    // $AD02
    } else {
    phi_ret_ad20 = list_relink_u4_i0(officer_home_prefecture(arg2), arg1, arg2);    // $AD11
    goto L_AD20;    // $AD11
L_AD14:
    phi_ret_ad20 = list_relink_u0_i0(officer_home_prefecture(arg2), arg1, arg2);    // $AD1C
    }
L_AD20:
    return phi_ret_ad20;    // $AD20
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank13.asm sub $AD21
// $AD21 sort_roster_by_men
// (body @ $AD26)

word sort_roster_by_men(word arg1) {
    phi_val_ad5e = arg1;    // $AD27
    goto L_AD5E;    // $AD27
L_AD2A:
    phi_val_ad56 = local10;    // $AD2B
    goto L_AD56;    // $AD2B
L_AD2E:
    *(byte*)(fp - 1) = *(byte*)((*(word*)(local10) + 16));    // $AD33
    *(byte*)&local11 = *(byte*)((*(word*)(local9) + 16));    // $AD3B
    if (((unsigned)*(byte*)(fp - 1) < (unsigned)*(byte*)&local11)) {    // $AD47
    local8 = *(word*)(local10);    // $AD4C
    *(word*)(local10) = *(word*)(local9);    // $AD50
    *(word*)(local9) = local8;    // $AD53
    }
L_AD54:
    phi_val_ad56 = (local9 + 2);    // $AD55
L_AD56:
    local9 = phi_val_ad56;    // $AD56
    if (*(word*)(local9)) goto L_AD2E;    // $AD59
    phi_val_ad5e = (local10 + 2);    // $AD5D
L_AD5E:
    local10 = phi_val_ad5e;    // $AD5E
    if (*(word*)(local10)) goto L_AD2A;    // $AD61
    return *(word*)(local10);    // $AD64
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank13.asm sub $AD65
// $AD65 sort_pool_by_rank
// (body @ $AD6A)

word sort_pool_by_rank(void) {
    phi_val_adb8 = 0x7A68;    // $AD6D
    goto L_ADB8;    // $AD6D
L_AD70:
    phi_val_adb0 = local9;    // $AD71
    goto L_ADB0;    // $AD71
L_AD74:
    local7 = *(word*)(local9);    // $AD76
    local6 = *(word*)(local8);    // $AD79
    *(byte*)(fp - 1) = (*(byte*)((local7 + 17)) & 63);    // $AD81
    *(byte*)&local11 = (*(byte*)((local6 + 17)) & 63);    // $AD8B
    if (((unsigned)*(byte*)((*(byte*)(fp - 1) + 0xBF00)) > (unsigned)*(byte*)((*(byte*)&local11 + 0xBF00)))) {    // $ADA1
    local10 = *(word*)(local9);    // $ADA6
    *(word*)(local9) = *(word*)(local8);    // $ADAA
    *(word*)(local8) = local10;    // $ADAD
    }
L_ADAE:
    phi_val_adb0 = (local8 + 2);    // $ADAF
L_ADB0:
    local8 = phi_val_adb0;    // $ADB0
    if (*(word*)(local8)) goto L_AD74;    // $ADB3
    phi_val_adb8 = (local9 + 2);    // $ADB7
L_ADB8:
    local9 = phi_val_adb8;    // $ADB8
    if (*(word*)(local9)) goto L_AD70;    // $ADBB
    return *(word*)(local9);    // $ADBE
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank13.asm sub $ADBF
// $ADBF set_loyalty_after_capture
// (body @ $ADC4)

word set_loyalty_after_capture(word arg1, word arg2) {
    local11 = (55 - ((unsigned)*(byte*)((arg1 + 13)) >> 2));    // $ADCE
    local8 = get_char_stat(arg2, best_stat_index(arg1));    // $ADDA
    local7 = (max_char_stat3(arg1) + 1);    // $ADE1
    local10 = sub_E3BF((arg2->field_14 + 500));    // $ADED
    local10 = muldiv(local8, local10, 22);    // $ADF6
    local11 = min16(muldiv(local11, local10, local7), 100);    // $AE05
    if (sub_matches_player2(arg2)) {    // $AE0B
    }
L_AE1A:
    sub_word_saturating(&local11, difficulty);    // $AE16
    *(byte*)((arg1 + 13)) = local11;    // $AE1E
    return local11;    // $AE1F
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank13.asm sub $AE20
// $AE20 capture_to_prefecture
// (body @ $AE25)

word capture_to_prefecture(word arg1, word arg2, word arg3) {
    phi_ret_ae43 = officer_processed(officer_roster_node(arg3));    // $AE2F
    if (phi_ret_ae43) goto L_AE43;    // $AE2F
    capture_officer(1, lowest_loyalty_officer(arg2));    // $AE39
    phi_ret_ae43 = relink_officer_to(arg2, arg3);    // $AE3F
L_AE43:
    return phi_ret_ae43;    // $AE43
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank13.asm sub $AE44
// $AE44 rout_officers
// (body @ $AE49)

word rout_officers(word arg1) {
    while (*(word*)(*(word*)(fp - 3))) {    // $AE8E
        if (officer_processed(*(word*)(fp - 3))) goto L_AE8B;    // $AE55
        if (officer_in_pool(*(word*)(fp - 5))) goto L_AE8B;    // $AE5E
        *(byte*)(fp - 1) = *(byte*)((*(word*)(fp - 3) + 2));    // $AE65
        if ((*(byte*)(fp - 1) & 64)) goto L_AE7C;    // $AE6E
        if (roll_percent(*(byte*)&arg1)) {    // $AE79
L_AE7C:
        release_officer_to_pool(*(word*)(fp - 5));    // $AE7E
        } else {
        }
L_AE8B:
        mark_officer_processed(*(word*)(fp - 3));    // $AE87
        *(word*)(fp - 3) = (*(word*)(fp - 3) + 7);    // $AE8E
        *(word*)(fp - 5) = *(word*)(*(word*)(fp - 3));    // $AE93
    }
    return *(word*)(*(word*)(fp - 3));    // $AE98
        }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank13.asm sub $AE99
// $AE99 find_player_slot_for
// (body @ $AE9E)

word find_player_slot_for(word arg1) {
    *(byte*)&local11 = ((unsigned)(arg1 - 0x6005) / (unsigned)18);    // $AEA6
    while (((unsigned)*(byte*)(fp - 1) < (unsigned)7)) {    // $AEC6
        if ((!((*(byte*)((*(byte*)(fp - 1) + 0x7231)) != *(byte*)&local11)))) return *(byte*)(fp - 1);    // $AEBB
        *(byte*)(fp - 1) = (*(byte*)(fp - 1) + 1);    // $AEC6
    }
    return 255;    // $AED4
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank13.asm sub $AED5
// $AED5 officer_roster_node
// (body @ $AEDA)

word officer_roster_node(word arg1) {
    phi_val_aeea = 0x77ED;    // $AEDD
    while (*(word*)(local10)) {    // $AEEA
        if (((local11 == arg1))) return local10;    // $AEE3
        phi_val_aeea = (local10 + 7);    // $AEE9
        local10 = phi_val_aeea;    // $AEEA
        local11 = *(word*)(local10);    // $AEED
    }
    phi_val_af03 = list_walk_77ed(1);    // $AEF6
    while (*(word*)(local10)) {    // $AF03
        if (((local11 == arg1))) return local10;    // $AEFC
        phi_val_af03 = (local10 + 7);    // $AF02
        local10 = phi_val_af03;    // $AF03
        local11 = *(word*)(local10);    // $AF06
    }
    return 0;    // $AF0B
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank13.asm sub $AF0C
// $AF0C lowest_loyalty_officer
// (body @ $AF11)

word lowest_loyalty_officer(word arg1) {
    *(word*)(fp - 86) = 0;    // $AF12
    local9 = 100;    // $AF16
    local10 = build_officer_list(arg1, (fp - 82), deref_word);    // $AF23
    local11 = 0;    // $AF25
    local7 = (fp - 82);    // $AF29
    while (((unsigned)local11 < (unsigned)local10)) {    // $AF65
        *(word*)(fp - 84) = *(word*)(local7);    // $AF2F
        if ((((*(byte*)((*(word*)(fp - 84) + 17)) & 63) == 5) || ((*(byte*)((*(word*)(fp - 84) + 17)) & 63) == 2))) {    // $AF48
        local8 = *(byte*)((*(word*)(fp - 84) + 13));    // $AF4F
        if (((unsigned)local8 <= (unsigned)local9)) {    // $AF53
        local9 = local8;    // $AF57
        *(word*)(fp - 86) = *(word*)(fp - 84);    // $AF5A
        }
        }
L_AF5C:
        local11 = (local11 + 1);    // $AF5E
        local7 = (local7 + 2);    // $AF62
    }
    return *(word*)(fp - 86);    // $AF6D
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank13.asm sub $AF6E
// $AF6E best_empty_neighbor
// (body @ $AF73)

word best_empty_neighbor(word arg1) {
    local8 = 0;    // $AF74
    *(byte*)(fp - 1) = 0;    // $AF76
    get_prefecture_adjacency(arg1, &local4);    // $AF85
    phi_val_afc5 = &local4;    // $AF8C
    while ((*(byte*)(local10) != 255)) {    // $AFC5
        local9 = ((*(byte*)(local10) * 24) + 0x733A);    // $AF98
        *(byte*)&local11 = get_prefecture_castles(local9);    // $AFA5
        if (((unsigned)*(byte*)&local11 >= (unsigned)*(byte*)(fp - 1))) {    // $AFB1
        if (*(word*)((local9 + 22))) goto L_AFC3;    // $AFB8
        *(byte*)(fp - 1) = *(byte*)&local11;    // $AFBE
        local8 = local9;    // $AFC2
        }
L_AFC3:
        phi_val_afc5 = (local10 + 1);    // $AFC4
        local10 = phi_val_afc5;    // $AFC5
    }
    return local8;    // $AFD0
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank13.asm sub $AFD1
// $AFD1 best_room_own_prefecture
// (body @ $AFD6)

word best_room_own_prefecture(word arg1) {
    *(byte*)(fp - 3) = 0;    // $AFD7
    *(word*)(fp - 5) = 0x733A;    // $AFDD
    *(word*)(fp - 7) = 0;    // $AFE0
    *(byte*)(fp - 1) = 0;    // $AFE3
    while (((unsigned)*(byte*)(fp - 1) < (unsigned)49)) {    // $B034
        if (officer_serves_prefecture(*(word*)(fp - 5), arg1)) {    // $AFF0
        *(byte*)&local11 = ((get_prefecture_castles(*(word*)(fp - 5)) * 5) - list_count(*(word*)(fp - 5)));    // $B00B
        if (((unsigned)*(byte*)&local11 > (unsigned)*(byte*)(fp - 3))) {    // $B017
        *(byte*)(fp - 3) = *(byte*)&local11;    // $B01D
        *(word*)(fp - 7) = *(word*)(fp - 5);    // $B022
        }
        }
L_B024:
        *(byte*)(fp - 1) = (*(byte*)(fp - 1) + 1);    // $B028
        *(word*)(fp - 5) = (*(word*)(fp - 5) + 24);    // $B030
    }
    return *(word*)(fp - 7);    // $B03F
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank13.asm sub $B040
// $B040 pick_capture_prefecture
// (body @ $B045)

word pick_capture_prefecture(word arg1) {
    if ((battle_active != 1)) goto L_B06D;    // $B04A
    if (!((*(byte*)((arg1 + 4)) != 255))) goto L_B05B;    // $B054
    goto L_B070;    // $B058
L_B05B:
    if (battle_winner) goto L_B067;    // $B05E
    phi_val_b079 = battle_attacker_prefecture();    // $B064
    goto L_B079;    // $B064
L_B067:
    phi_val_b079 = battle_defender_prefecture();    // $B06A
    goto L_B079;    // $B06A
L_B06D:
L_B070:
    phi_val_b079 = ((*(byte*)((captured_officer + 4)) * 24) + 0x733A);    // $B078
L_B079:
    local9 = phi_val_b079;    // $B079
    if (!(prefecture_under35(local9))) goto L_B084;    // $B07F
    return local9;    // $B083
L_B084:
    local7 = 0;    // $B085
    *(byte*)(fp - 3) = 0;    // $B087
    get_prefecture_adjacency(local9, &local3);    // $B096
    phi_val_b0d9 = &local3;    // $B09D
    goto L_B0D9;    // $B09D
L_B0A0:
    local8 = ((*(byte*)(local11) * 24) + 0x733A);    // $B0A9
    *(byte*)&local10 = ((get_prefecture_castles(local8) * 5) - count_list_next2(local8));    // $B0C0
    if (!(((unsigned)*(byte*)&local10 > (unsigned)*(byte*)(fp - 3)))) goto L_B0D7;    // $B0CC
    *(byte*)(fp - 3) = *(byte*)&local10;    // $B0D2
    local7 = local8;    // $B0D6
L_B0D7:
    phi_val_b0d9 = (local11 + 1);    // $B0D8
L_B0D9:
    local11 = phi_val_b0d9;    // $B0D9
    if ((*(byte*)(local11) != 255)) goto L_B0A0;    // $B0E0
    if (!(local7)) goto L_B0E9;    // $B0E4
    return local7;    // $B0E8
L_B0E9:
    local7 = ((rand_mod(49) * 24) + 0x733A);    // $B0F6
    if (!(prefecture_under35(local7))) goto L_B0E9;    // $B0FC
    return local7;    // $B100
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank13.asm sub $B101
// $B101 strongest_serving_neighbor
// (body @ $B106)

word strongest_serving_neighbor(word arg1, word arg2) {
    local9 = 0;    // $B107
    local8 = ((*(byte*)((arg2 + 3)) * 18) + 0x6005);    // $B112
    local6 = 0;    // $B114
    get_prefecture_adjacency(arg1, &local2);    // $B121
    phi_val_b150 = &local2;    // $B128
    while ((*(byte*)(local11) != 255)) {    // $B150
        local7 = ((*(byte*)(local11) * 24) + 0x733A);    // $B134
        local10 = list_sum_field16(local7);    // $B13A
        if (((unsigned)local10 > (unsigned)local9)) {    // $B13E
        if (officer_serves_prefecture(local7, local8)) {    // $B147
        local9 = local10;    // $B14B
        local6 = local7;    // $B14D
        }
        }
L_B14E:
        phi_val_b150 = (local11 + 1);    // $B14F
        local11 = phi_val_b150;    // $B150
    }
    return local6;    // $B15B
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank13.asm sub $B15C
// $B15C strongest_neighbor_with_room
// (body @ $B161)

word strongest_neighbor_with_room(word arg1, word arg2) {
    local9 = 0;    // $B162
    local8 = ((*(byte*)((arg2 + 3)) * 18) + 0x6005);    // $B16D
    local6 = 0;    // $B16F
    get_prefecture_adjacency(arg1, &local2);    // $B17C
    phi_val_b1b3 = &local2;    // $B183
    while ((*(byte*)(local11) != 255)) {    // $B1B3
        local7 = ((*(byte*)(local11) * 24) + 0x733A);    // $B18F
        local10 = list_sum_field16(local7);    // $B195
        if (((unsigned)local10 >= (unsigned)local9)) {    // $B199
        if (officer_serves_prefecture(local7, local8)) {    // $B1A2
        if (prefecture_has_room(local7)) {    // $B1AA
        local9 = local10;    // $B1AE
        local6 = local7;    // $B1B0
        }
        }
        }
L_B1B1:
        phi_val_b1b3 = (local11 + 1);    // $B1B2
        local11 = phi_val_b1b3;    // $B1B3
    }
    return local6;    // $B1BE
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank13.asm sub $B1BF
// $B1BF best_neighbor_room_serving
// (body @ $B1C4)

word best_neighbor_room_serving(word arg1, word arg2) {
    local8 = 0;    // $B1C5
    *(byte*)(fp - 3) = 0;    // $B1C7
    get_prefecture_adjacency(arg1, &local4);    // $B1D6
    phi_val_b222 = &local4;    // $B1DD
    while ((*(byte*)(local11) != 255)) {    // $B222
        local9 = ((*(byte*)(local11) * 24) + 0x733A);    // $B1E9
        *(byte*)&local10 = ((get_prefecture_castles(local9) * 5) - list_count(local9));    // $B200
        if (((unsigned)*(byte*)&local10 > (unsigned)*(byte*)(fp - 3))) {    // $B20C
        if (officer_serves_prefecture(local9, arg2)) {    // $B215
        *(byte*)(fp - 3) = *(byte*)&local10;    // $B21B
        local8 = local9;    // $B21F
        }
        }
L_B220:
        phi_val_b222 = (local11 + 1);    // $B221
        local11 = phi_val_b222;    // $B222
    }
    return local8;    // $B22D
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank13.asm sub $B22E
// $B22E battle_loser_leader
// (body @ $B233)

word battle_loser_leader(void) {
    return ((*(byte*)((*(word*)((list77df_elem(battle_winner) + 3)) + 3)) * 18) + 0x6005);    // $B246
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank13.asm sub $B247
// $B247 battle_defender_officer
// (body @ $B24C)

word battle_defender_officer(void) {
    return *(word*)((list77df_elem(0) + 3));    // $B253
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank13.asm sub $B254
// $B254 battle_attacker_officer
// (body @ $B259)

word battle_attacker_officer(void) {
    return *(word*)((list77df_elem(1) + 3));    // $B260
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank13.asm sub $B261
// $B261 battle_defender_prefecture
// (body @ $B266)

word battle_defender_prefecture(void) {
    return ((*(byte*)(list77df_elem(0)) * 24) + 0x733A);    // $B273
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank13.asm sub $B274
// $B274 battle_attacker_prefecture
// (body @ $B279)

word battle_attacker_prefecture(void) {
    return ((*(byte*)(list77df_elem(1)) * 24) + 0x733A);    // $B286
}
