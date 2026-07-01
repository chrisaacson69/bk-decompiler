// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank16.asm sub $A003
// $A003 get_prefecture_castles
// (body @ $A008)

word get_prefecture_castles(word arg1) {
    memcpy_banked(1, 251, ((((unsigned)(arg1 - 0x733A) / (unsigned)24) * 27) + 0x97F7), (fp - 1), 1);    // $A021
    return *(byte*)(fp - 1);    // $A028
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank16.asm sub $A029
// $A029 get_prefecture_terrain
// (body @ $A02E)

word get_prefecture_terrain(word arg1) {
    memcpy_banked(1, 251, ((((unsigned)(arg1 - 0x733A) / (unsigned)24) * 27) + 0x9806), (fp - 1), 1);    // $A047
    return *(byte*)(fp - 1);    // $A04E
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank16.asm sub $A04F
// $A04F get_prefecture_adjacency
// (body @ $A054)

word get_prefecture_adjacency(word arg1, word arg2) {
    return memcpy_banked(1, 251, ((((unsigned)(arg1 - 0x733A) / (unsigned)24) * 27) + 0x97FE), arg2, 8);    // $A06E
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank16.asm sub $A06F
// $A06F resolve_recruit
// (body @ $A074)

word resolve_recruit(word arg1, word arg2, word arg3) {
    local10 = 0;    // $A075
    local8 = (((*(byte*)((arg1 + 17)) & 63) == 2) || ((*(byte*)((arg1 + 17)) & 63) == 5));    // $A093
    memcpy_banked(1, 251, ((((unsigned)(arg1 - 0x6005) / (unsigned)18) * 24) + 0x8017), (fp - 13), 1);    // $A0AD
    local9 = (*(byte*)(fp - 13) & 128);    // $A0B8
    if (!(local8)) goto L_A0F4;    // $A0BA
    local7 = muldiv(*(byte*)((arg1 + 5)), (*(byte*)((arg1 + 13)) + 50), 150);    // $A0CE
    if (local9) {    // $A0D0
    goto L_A0EA;    // $A0DD
L_A0E0:
L_A0EA:
    phi_val_a0ff = (((get_char_field16(arg1) << 1) << 1) + 0xB40C);    // $A0EB
    } else {
    phi_val_a0ff = 0xBA7B;    // $A0F1
    goto L_A0FF;    // $A0F1
L_A0F4:
    local7 = *(byte*)((arg1 + 5));    // $A0F7
    if (local9) goto L_A0E0;    // $A0F9
    phi_val_a0ff = 0xBA47;    // $A0FC
    }
L_A0FF:
    local11 = phi_val_a0ff;    // $A0FF
    if (((unsigned)local7 < (unsigned)15)) {    // $A103
    phi_val_a10b = 2;    // $A107
    goto L_A10B;    // $A107
L_A10A:
    phi_val_a10b = 1;    // $A10A
L_A10B:
    local6 = phi_val_a10b;    // $A10B
    } else {
    if (((unsigned)local7 < (unsigned)get_scaled_stat(arg1, arg2))) goto L_A10A;    // $A119
    local6 = 0;    // $A11D
    local10 = 1;    // $A11F
    }
L_A120:
    if (local9) {    // $A121
    } else {
    }
L_A133:
    local11 = (local11 + (local6 << 1));    // $A137
    if (local10) goto L_A17E;    // $A139
    if (arg3) goto L_A163;    // $A13D
    draw_format((local8 ? msg_s_hasrefused : msg_s_is_tootired), (local9 ? 0xBB0A : 0xBB0D));    // $A15C
    goto L_A17E;    // $A160
L_A163:
    msgbox_de54();    // $A163
L_A17E:
    draw_titled_de64((local8 ? msg_has_refused : msg_s_istoo_tired), load_char_record(arg1));    // $A17A
    if (arg3) {    // $A17F
    syscall_invoke_struct(8, 8, 13, 21, 6, msg_orry_i_don_thave_the, 0, 243);    // $A18F
    draw_format(0xBB11, *(word*)(local11));    // $A199
    }
L_A1A0:
    redraw_sprite();    // $A19D
    return local10;    // $A1A1
    }
    }
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank16.asm sub $A1A2
// $A1A2 recruit_officer_ui
// (body @ $A1A7)

word recruit_officer_ui(word arg1, word arg2) {
    memmove(palette_buf, (fp - 40), 32);    // $A1B0
    memcpy_banked(1, 251, (arg2 + 0x9D17), (fp - 5), 1);    // $A1C3
    if ((!((*(byte*)(fp - 5) != 255)))) return 1;    // $A1CE
    local11 = 0;    // $A1D4
    if ((os_mode != 2)) {    // $A1DA
    draw_sprite_meta(0, 2, 12, 1, 1);    // $A1E2
    syscall_invoke_struct(8, 2, 12, 28, 8, 0xB7D8, msg_t_goo_on, 243);    // $A1F5
    draw_char_map_cell(3, 13, arg1);    // $A1FC
    local11 = 1;    // $A201
    }
L_A202:
    local10 = resolve_recruit(arg1, arg2, local11);    // $A209
    if (palette_loaded) {    // $A20D
    load_palette((fp - 40));    // $A214
    } else {
    }
L_A228:
    memmove((fp - 40), palette_buf, 32);    // $A224
    syscall_invoke_struct(14);    // $A229
    return local10;    // $A22E
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank16.asm sub $A22F
// $A22F reorg_officer_subs
// (body @ $A234)

word reorg_officer_subs(word arg1) {
    *(word*)(fp - 84) = ((((unsigned)(arg1 - 0x733A) / (unsigned)24) * 27) + 0x97EC);    // $A243
    *(word*)(fp - 80) = (arg1 + 22);    // $A248
    *(word*)(fp - 82) = *(word*)(*(word*)(fp - 80));    // $A24D
    *(word*)(fp - 78) = 0;    // $A250
    if (!(*(word*)(*(word*)(fp - 80)))) goto L_A297;    // $A255
    if (!((((unsigned)(arg1 - 0x733A) / (unsigned)24) == *(byte*)((*(word*)(*(word*)(fp - 80)) + 4))))) goto L_A297;    // $A268
    *(word*)(fp - 96) = *(word*)(*(word*)(fp - 80));    // $A26E
    if (!(((*(byte*)((*(word*)(fp - 96) + 17)) & 63) == 4))) goto L_A281;    // $A27A
    goto L_A28F;    // $A27E
L_A281:
    if (!(((*(byte*)((*(word*)(fp - 96) + 17)) & 63) == 1))) goto L_A297;    // $A28B
L_A28F:
L_A297:
    set_officer_type(*(word*)(*(word*)(fp - 80)), 2);    // $A293
    *(word*)(fp - 74) = (fp - 72);    // $A29A
    *(word*)(*(word*)(fp - 80)) = 0;    // $A29F
    *(word*)(fp - 92) = build_officer_list(arg1, *(word*)(fp - 74), deref_word);    // $A2AA
    if (!(((unsigned)*(word*)(fp - 92) <= (unsigned)0))) goto L_A2E9;    // $A2B0
    *(byte*)((arg1 + 19)) = 0;    // $A2B8
    *(byte*)((arg1 + 20)) = 0;    // $A2BE
    *(byte*)((arg1 + 18)) = 0;    // $A2C4
    *(byte*)((((unsigned)(arg1 - 0x733A) / (unsigned)24) + 0x7290)) = 0;    // $A2D3
    phi_ret_a2e8 = (*(word*)(*(word*)(fp - 80)) != *(word*)(fp - 82));    // $A2DA
    if (!(phi_ret_a2e8)) goto L_A2E8;    // $A2DA
    phi_ret_a2e8 = status_active;    // $A2E0
    if (!(phi_ret_a2e8)) goto L_A2E8;    // $A2E0
    phi_ret_a2e8 = draw_officer_status(arg1);    // $A2E4
L_A2E8:
    return phi_ret_a2e8;    // $A2E8
L_A2E9:
    *(word*)(fp - 76) = *(word*)(fp - 74);    // $A2EB
    goto L_A326;    // $A2EF
L_A2F2:
    *(word*)(fp - 96) = *(word*)(*(word*)(fp - 76));    // $A2F5
    if (!(((*(byte*)((*(word*)(fp - 96) + 17)) & 63) == 4))) goto L_A308;    // $A301
    goto L_A316;    // $A305
L_A308:
    if (!(((*(byte*)((*(word*)(fp - 96) + 17)) & 63) == 1))) goto L_A31E;    // $A312
L_A316:
L_A31E:
    set_officer_type(*(word*)(*(word*)(fp - 76)), 2);    // $A31A
    *(word*)(fp - 76) = (*(word*)(fp - 76) + 2);    // $A321
L_A326:
    *(word*)(fp - 94) = (*(word*)(fp - 94) - 1);    // $A326
    if (*(word*)(fp - 94)) goto L_A2F2;    // $A32A
    *(word*)(fp - 90) = 0;    // $A32E
    goto L_A427;    // $A330
L_A333:
    *(word*)(fp - 96) = *(word*)(*(word*)(fp - 74));    // $A336
    if (!((!((*(byte*)((*(word*)(fp - 96) + 17)) & 63)) || ((*(byte*)((*(word*)(fp - 96) + 17)) & 63) == 3)))) goto L_A37F;    // $A34D
    *(word*)(*(word*)(fp - 80)) = *(word*)(*(word*)(fp - 74));    // $A355
    phi_ret_a37e = (*(word*)(*(word*)(fp - 80)) != *(word*)(fp - 82));    // $A35C
    if (!(phi_ret_a37e)) goto L_A37E;    // $A35C
    phi_ret_a37e = (*(byte*)((*(word*)(fp - 82) + 3)) != *(byte*)((*(word*)(*(word*)(fp - 80)) + 3)));    // $A370
    if (!((!(*(word*)(fp - 82)) || phi_ret_a37e))) goto L_A37E;    // $A370
    phi_ret_a37e = status_active;    // $A376
    if (!(phi_ret_a37e)) goto L_A37E;    // $A376
    phi_ret_a37e = draw_officer_status(arg1);    // $A37A
L_A37E:
    return phi_ret_a37e;    // $A37E
L_A37F:
    if (*(word*)(*(word*)(fp - 80))) goto L_A3F3;    // $A382
    *(word*)(fp - 96) = *(word*)(*(word*)(fp - 74));    // $A388
    if (((*(byte*)((*(word*)(fp - 96) + 17)) & 63) == 6)) goto L_A417;    // $A394
    if (((*(byte*)((*(word*)(fp - 96) + 17)) & 63) == 7)) goto L_A417;    // $A3A1
    *(word*)(fp - 88) = 0;    // $A3A5
    *(word*)(fp - 86) = *(byte*)((*(word*)(fp - 74) + 7));    // $A3AB
    *(word*)(fp - 94) = 3;    // $A3AE
L_A3B0:
    *(word*)(fp - 88) = (*(word*)(fp - 88) + *(byte*)(*(word*)(fp - 86)));    // $A3B7
    *(word*)(fp - 86) = (*(word*)(fp - 86) + 1);    // $A3BC
    *(word*)(fp - 94) = (*(word*)(fp - 94) - 1);    // $A3C1
    if (*(word*)(fp - 94)) goto L_A3B0;    // $A3C5
    if (!(((unsigned)*(word*)(fp - 88) >= (unsigned)200))) goto L_A3D4;    // $A3CE
    *(word*)(fp - 88) = 0;    // $A3D2
L_A3D4:
    *(word*)(fp - 88) = (*(word*)(fp - 88) * *(byte*)((*(word*)(*(word*)(fp - 74)) + 13)));    // $A3DD
    if (!(((unsigned)*(word*)(fp - 88) >= (unsigned)*(word*)(fp - 90)))) goto L_A41D;    // $A3E4
    *(word*)(fp - 78) = *(word*)(*(word*)(fp - 74));    // $A3EA
    *(word*)(fp - 90) = *(word*)(fp - 88);    // $A3EE
    goto L_A41D;    // $A3F0
L_A3F3:
    *(word*)(fp - 96) = *(word*)(*(word*)(fp - 74));    // $A3F6
    if (!(((*(byte*)((*(word*)(fp - 96) + 17)) & 63) == 6))) goto L_A41D;    // $A402
    *(word*)(fp - 96) = *(word*)(*(word*)(fp - 80));    // $A408
    if (!(((*(byte*)((*(word*)(fp - 96) + 17)) & 63) == 7))) goto L_A41D;    // $A414
L_A417:
    *(word*)(*(word*)(fp - 80)) = *(word*)(*(word*)(fp - 74));    // $A41C
L_A41D:
    *(word*)(fp - 92) = (*(word*)(fp - 92) - 1);    // $A420
    *(word*)(fp - 74) = (*(word*)(fp - 74) + 2);    // $A425
L_A427:
    if (*(word*)(fp - 92)) goto L_A333;    // $A429
    if (*(word*)(fp - 78)) goto L_A435;    // $A42E
    *(word*)(fp - 78) = *(word*)(fp - 72);    // $A433
L_A435:
    if (*(word*)(*(word*)(fp - 80))) goto L_A45D;    // $A438
    *(word*)(*(word*)(fp - 80)) = *(word*)(fp - 78);    // $A43F
    if ((*(byte*)(((*(byte*)((*(word*)(fp - 78) + 3)) * 18) + 0x6016)) & 63)) goto L_A456;    // $A44F
    goto L_A457;    // $A453
L_A456:
L_A457:
L_A45D:
    set_officer_type(*(word*)(fp - 78), 4);    // $A459
    phi_ret_a485 = (*(word*)(*(word*)(fp - 80)) != *(word*)(fp - 82));    // $A463
    if (!(phi_ret_a485)) goto L_A485;    // $A463
    phi_ret_a485 = (*(byte*)((*(word*)(fp - 82) + 3)) != *(byte*)((*(word*)(*(word*)(fp - 80)) + 3)));    // $A477
    if (!((!(*(word*)(fp - 82)) || phi_ret_a485))) goto L_A485;    // $A477
    phi_ret_a485 = status_active;    // $A47D
    if (!(phi_ret_a485)) goto L_A485;    // $A47D
    phi_ret_a485 = draw_officer_status(arg1);    // $A481
L_A485:
    return phi_ret_a485;    // $A485
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank16.asm sub $A486
// $A486 grid_select
// (body @ $A48B)

word grid_select(word arg1, word arg2, word arg3, word arg4, word arg5, word arg6) {
    if (menu_init_flag) goto L_A499;    // $A48E
    menu_cursor_col = arg2;    // $A492
    menu_cursor_row = arg3;    // $A496
L_A499:
    local11 = (((unsigned)(menu_cursor_col - arg2) / (unsigned)(arg4 ? arg4 : 1)) + 1);    // $A4AB
    local9 = 0;    // $A4AD
    local8 = ((((unsigned)arg1 % (unsigned)arg6) ? 1 : 0) + ((unsigned)arg1 / (unsigned)arg6));    // $A4C1
L_A4C2:
    syscall_invoke_struct(9, 0, (menu_cursor_col << 3), ((menu_cursor_row << 3) - 1), 0, 225);    // $A4D5
    if (arg5) {    // $A4DB
    phi_push_a4e4 = arg5;    // $A4E0
    } else {
    phi_push_a4e4 = 1;    // $A4E3
    }
L_A4E4:
    local10 = (((((unsigned)(menu_cursor_col - arg2) / (unsigned)(arg4 ? arg4 : 1)) * arg6) + ((unsigned)(menu_cursor_row - arg3) / (unsigned)phi_push_a4e4)) + 1);    // $A504
    wait_frames(3);    // $A506
    local9 = read_input_repeat(10, local9);    // $A510
    switch (local9) {    // $A511
        case 0: goto L_A532;    // $A511
        case 1: goto L_A53F;    // $A511
        case 2: goto L_A53C;    // $A511
        case 16: goto L_A54D;    // $A511
        case 32: goto L_A585;    // $A511
        case 64: goto L_A5B7;    // $A511
        case 128: goto L_A5D0;    // $A511
        default: goto L_A4C2;    // $A511
    }    // $A511
L_A532:
    input_repeat_active = 0;    // $A533
    input_repeat_mode = 0;    // $A536
    goto L_A4C2;    // $A539
L_A53C:
    local10 = -1;    // $A53E
L_A53F:
    syscall_invoke_struct(9, 0, 0, 248, 0, 0);    // $A547
    return local10;    // $A54C
L_A54D:
    input_repeat_mode = 1;    // $A54E
    if (!(((unsigned)menu_cursor_row > (unsigned)arg3))) goto L_A574;    // $A556
    phi_val_a560 = (menu_cursor_row - arg5);    // $A55F
L_A560:
    menu_cursor_row = phi_val_a560;    // $A560
    goto L_A4C2;    // $A563
L_A566:
    if (!(((unsigned)arg1 % (unsigned)arg6))) goto L_A57A;    // $A56A
L_A56D:
    goto L_A57C;    // $A571
L_A574:
    if ((local11 == local8)) goto L_A566;    // $A577
L_A57A:
L_A57C:
L_A581:
    phi_val_a560 = (((arg6 - 1) * arg5) + arg3);    // $A582
    goto L_A560;    // $A582
L_A585:
    input_repeat_mode = 1;    // $A586
    if (arg5) {    // $A58B
    phi_push_a594 = arg5;    // $A590
    } else {
    phi_push_a594 = 1;    // $A593
    }
L_A594:
    if (!(((unsigned)(((unsigned)(menu_cursor_row - arg3) / (unsigned)phi_push_a594) + 1) < (unsigned)arg6))) goto L_A5B3;    // $A5A0
    if (!(((unsigned)(local10 + 1) <= (unsigned)arg1))) goto L_A5B3;    // $A5A7
    goto L_A581;    // $A5B0
L_A5B3:
    phi_val_a560 = arg3;    // $A5B4
    goto L_A560;    // $A5B4
L_A5B7:
    input_repeat_mode = 1;    // $A5B8
    if (!(((unsigned)local11 > (unsigned)1))) goto L_A4C2;    // $A5BE
    local11 = (local11 - 1);    // $A5C3
    menu_cursor_col = (menu_cursor_col - arg4);    // $A5CA
    goto L_A4C2;    // $A5CD
L_A5D0:
    input_repeat_mode = 1;    // $A5D1
    if (!(((unsigned)local11 < (unsigned)local8))) goto L_A4C2;    // $A5D7
    local11 = (local11 + 1);    // $A5DC
    menu_cursor_col = (menu_cursor_col + arg4);    // $A5E3
    if (((unsigned)(local10 + arg6) <= (unsigned)arg1)) goto L_A4C2;    // $A5EC
    goto L_A56D;    // $A5EF
    }
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank16.asm sub $A5F2
// $A5F2 list_select
// (body @ $A5F7)

word list_select(word arg1, word arg2, word arg3, word arg4) {
    syscall_invoke_struct(7, 2, 10, 9, 10, 0, 0);    // $A5FE
    local7 = 0;    // $A603
    local11 = 0;    // $A604
    goto L_A62A;    // $A605
L_A608:
    set_cursor_xy(3, (local11 + 10));    // $A60C
    render_text(*(word*)((*(word*)(((arg1 << 1) + 0xBD18)) + (local11 << 1))));    // $A61E
    local11 = (local11 + 1);    // $A624
    local7 = (local7 + 1);    // $A628
L_A62A:
    if (!(((unsigned)local11 < (unsigned)(10 / arg3)))) goto L_A63A;    // $A631
    if (((unsigned)local11 < (unsigned)arg2)) goto L_A608;    // $A637
L_A63A:
    local11 = 10;    // $A63B
    local10 = 0;    // $A63D
    local8 = 0;    // $A63F
L_A640:
    syscall_invoke_struct(9, 0, 16, ((local11 << 3) - 1), 0, 225);    // $A64D
    local9 = ((((unsigned)(local11 + -10) / (unsigned)arg3) + local10) + 1);    // $A659
    wait_frames(3);    // $A65B
    local8 = read_input_repeat(10, local8);    // $A665
    switch (local8) {    // $A666
        case 0: goto L_A687;    // $A666
        case 1: goto L_A698;    // $A666
        case 2: goto L_A691;    // $A666
        case 16: goto L_A6A6;    // $A666
        case 32: goto L_A6C0;    // $A666
        case 64: goto L_A6D8;    // $A666
        case 128: goto L_A6D8;    // $A666
        default: goto L_A640;    // $A666
    }    // $A666
L_A687:
    input_repeat_active = 0;    // $A688
    input_repeat_mode = 0;    // $A68B
    goto L_A640;    // $A68E
L_A691:
    if (!(arg4)) goto L_A640;    // $A692
    local9 = -1;    // $A697
L_A698:
    syscall_invoke_struct(9, 0, 0, 248, 0, 0);    // $A6A0
    return local9;    // $A6A5
L_A6A6:
    input_repeat_mode = 1;    // $A6A7
    if (!(((unsigned)local11 > (unsigned)10))) goto L_A6B8;    // $A6AD
    phi_val_a6b4 = (local11 - arg3);    // $A6B3
L_A6B4:
    local11 = phi_val_a6b4;    // $A6B4
    goto L_A640;    // $A6B5
L_A6B8:
    phi_val_a6b4 = (((local7 - 1) * arg3) + 10);    // $A6BD
    goto L_A6B4;    // $A6BD
L_A6C0:
    input_repeat_mode = 1;    // $A6C1
    if (!(((unsigned)local11 < (unsigned)19))) goto L_A73B;    // $A6C8
    if (!(((unsigned)local9 < (unsigned)arg2))) goto L_A73B;    // $A6CE
    phi_val_a6b4 = (local11 + arg3);    // $A6D5
    goto L_A6B4;    // $A6D5
L_A6D8:
    input_repeat_mode = 1;    // $A6D9
    if (!(((unsigned)arg2 > (unsigned)(10 / arg3)))) goto L_A640;    // $A6E3
    syscall_invoke_struct(9, 0, 0, 248, 0, 0);    // $A6EE
    syscall_invoke_struct(7, 2, 10, 9, 10, 0, 0);    // $A6F9
    dsel_a708 = local10;    // $A708
    local10 = (dsel_a708 ? 0 : (10 / arg3));    // $A708
    local7 = 0;    // $A70A
    if (!(local10)) goto L_A73F;    // $A70C
    phi_val_a734 = local10;    // $A710
    goto L_A734;    // $A710
L_A713:
    set_cursor_xy(3, ((local11 - local10) + 10));    // $A719
    render_text(*(word*)((*(word*)(((arg1 << 1) + 0xBD18)) + (local11 << 1))));    // $A72B
    local7 = (local7 + 1);    // $A731
    phi_val_a734 = (local11 + 1);    // $A733
L_A734:
    local11 = phi_val_a734;    // $A734
    if (((unsigned)local11 < (unsigned)arg2)) goto L_A713;    // $A738
L_A73B:
    phi_val_a6b4 = 10;    // $A73C
    goto L_A6B4;    // $A73C
L_A73F:
    phi_val_a762 = 0;    // $A740
    goto L_A762;    // $A740
L_A743:
    set_cursor_xy(3, (local11 + 10));    // $A747
    render_text(*(word*)((*(word*)(((arg1 << 1) + 0xBD18)) + (local11 << 1))));    // $A759
    local7 = (local7 + 1);    // $A75F
    phi_val_a762 = (local11 + 1);    // $A761
L_A762:
    local11 = phi_val_a762;    // $A762
    if (!(((unsigned)local11 < (unsigned)(10 / arg3)))) goto L_A73B;    // $A76A
    if (((unsigned)local11 < (unsigned)arg2)) goto L_A743;    // $A770
    goto L_A73B;    // $A773
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank16.asm sub $A776
// $A776 sprite_oom
// (body @ $A77B)

word sprite_oom(void) {
    return ?;    // $A77B
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank16.asm sub $A77C
// $A77C alloc_sprite_vram
// (body @ $A781)

word alloc_sprite_vram(word arg1) {
    local11 = sprite_vram_ptr;    // $A784
    local10 = (sprite_vram_ptr + arg1);    // $A78A
    if ((!(((unsigned)local10 < (unsigned)0xC000)))) return 0;    // $A790
    sprite_vram_ptr = local10;    // $A796
    return local11;    // $A79A
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank16.asm sub $A79B
// $A79B set_sprite_vram_ptr
// (body @ $A7A0)

word set_sprite_vram_ptr(word arg1) {
    sprite_vram_ptr = arg1;    // $A7A1
    return arg1;    // $A7A4
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank16.asm sub $A7A5
// $A7A5 draw_sprite_meta
// (body @ $A7AA)

word draw_sprite_meta(word arg1, word arg2, word arg3, word arg4, word arg5) {
    local10 = 0x7A44;    // $A7AD
    *(byte*)(fp - 1) = *(byte*)(((*(byte*)&arg1 << 1) + 0xBD38));    // $A7B7
    *(byte*)&local11 = *(byte*)(((*(byte*)&arg1 << 1) + 0xBD39));    // $A7C3
    *(byte*)(local10) = *(byte*)&arg2;    // $A7CA
    *(byte*)((local10 + 1)) = *(byte*)&arg3;    // $A7D1
    *(byte*)((local10 + 6)) = *(byte*)&arg1;    // $A7D8
    if (!(arg4)) goto L_A7F8;    // $A7DA
    *(word*)((local10 + 2)) = alloc_sprite_vram((*(byte*)(fp - 1) * *(byte*)&local11));    // $A7EE
    if (alloc_sprite_vram((*(byte*)(fp - 1) * *(byte*)&local11))) goto L_A7FD;    // $A7EF
    sprite_oom();    // $A7F2
    goto L_A7FD;    // $A7F5
L_A7F8:
    *(word*)((local10 + 2)) = 0;    // $A7FC
L_A7FD:
    if (!(arg5)) goto L_A81D;    // $A7FF
    *(word*)((local10 + 4)) = alloc_sprite_vram((*(byte*)(fp - 1) * *(byte*)&local11));    // $A813
    if (alloc_sprite_vram((*(byte*)(fp - 1) * *(byte*)&local11))) goto L_A822;    // $A814
    sprite_oom();    // $A817
    goto L_A822;    // $A81A
L_A81D:
    *(word*)((local10 + 4)) = 0;    // $A821
L_A822:
    return syscall_invoke_struct(24, *(byte*)&arg2, *(byte*)&arg3, *(byte*)(fp - 1), *(byte*)&local11, *(word*)((local10 + 2)), *(word*)((local10 + 4)), 1);    // $A841
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank16.asm sub $A842
// $A842 redraw_sprite
// (body @ $A847)

word redraw_sprite(void) {
    local11 = 0x7A44;    // $A84A
    *(byte*)(fp - 3) = *(byte*)(local11);    // $A84D
    *(byte*)&local10 = *(byte*)((local11 + 1));    // $A853
    *(byte*)(fp - 5) = *(byte*)(((*(byte*)((local11 + 6)) << 1) + 0xBD38));    // $A85F
    *(byte*)&local9 = *(byte*)(((*(byte*)((local11 + 6)) << 1) + 0xBD39));    // $A86B
    local8 = *(word*)((local11 + 2));    // $A871
    local7 = *(word*)((local11 + 4));    // $A875
    while ((local6 >= 0)) {    // $A8B0
        local5 = (*(byte*)(fp - 5) * local6);    // $A881
        syscall_invoke_struct(8, *(byte*)(fp - 3), (*(byte*)&local10 + local6), *(byte*)(fp - 5), 1, (local8 ? (local8 + local5) : 0), (local7 ? (local7 + local5) : 0), 1);    // $A8AB
        local6 = (local6 - 1);    // $A8B1
    }
    if (local7) {    // $A8B9
    }
L_A8C1:
    set_sprite_vram_ptr(local7);    // $A8BD
    phi_ret_a8ca = local8;    // $A8C2
    if (phi_ret_a8ca) {    // $A8C2
    phi_ret_a8ca = set_sprite_vram_ptr(local8);    // $A8C6
    }
L_A8CA:
    return phi_ret_a8ca;    // $A8CA
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank16.asm sub $A8CB
// $A8CB officers_compatible
// (body @ $A8D0)

word officers_compatible(word arg1, word arg2) {
    if (((arg1 == arg2))) return 0;    // $A8D3
    if (!(arg2->subordinate)) return 0;    // $A8DC
    if (!(!(officers_same_sub3(arg1, arg2)))) return 1;    // $A8E7
    return 0;    // $A8ED
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank16.asm sub $A8EE
// $A8EE select_officer_grid
// (body @ $A8F3)

word select_officer_grid(word arg1, word arg2, word arg3, word arg4) {
    if (status_active) goto L_A988;    // $A8F6
    saved_sprite_handle = alloc_sprite_vram(0x03C0);    // $A900
    saved_palette_handle = alloc_sprite_vram(32);    // $A909
    syscall_invoke_struct(24, 0, 0, 32, 30, 0, saved_sprite_handle, 1);    // $A919
    local3 = alloc_sprite_vram(168);    // $A924
    local2 = alloc_sprite_vram(168);    // $A92C
    syscall_invoke_struct(24, 2, 21, 28, 6, local3, local2, 1);    // $A938
    memcpy_banked(2, 1, palette_buf, saved_palette_handle, 32);    // $A946
    fade_out();    // $A94A
    syscall_invoke_struct(1, 1, 1);    // $A950
    syscall_invoke_struct(6, 0, 139, 222);    // $A95C
    draw_status_panel();    // $A960
    syscall_invoke_struct(8, 2, 21, 28, 6, local3, local2, 1);    // $A96D
    set_sprite_vram_ptr(local3);    // $A972
    memmove(0xBDAB, 0x79EE, 4);    // $A97D
    msgbox_overlay_active = 1;    // $A982
L_A988:
    fade_in();    // $A985
    msgbox_de54();    // $A988
    draw_titled_de64(msg_s_which_prefecture, *(word*)(((arg1 << 1) + 0xBD44)));    // $A996
    local4 = ((((unsigned)(arg2 - 0x733A) / (unsigned)24) * 27) + 0x97EC);    // $A9A9
    memcpy_banked(1, 251, (local4 + 12), &local1, 2);    // $A9B6
    local10 = (*(byte*)&local1 + -2);    // $A9BF
    local9 = (*(byte*)(fp - 21) + -3);    // $A9C5
    local7 = 0;    // $A9C7
L_A9C8:
    local8 = 0;    // $A9C9
L_A9CA:
    local7 = (local7 ^ 2);    // $A9D1
    syscall_invoke_struct(9, 0, (((local10 + 2) << 3) + 4), (((local9 + 3) << 3) + 3), local7, 160);    // $A9E1
    wait_frames(3);    // $A9E6
    local8 = read_input_repeat(10, local8);    // $A9F0
    switch (local8) {    // $A9F1
        case 0: goto L_AA12;    // $A9F1
        case 1: goto L_AA37;    // $A9F1
        case 2: goto L_AA1C;    // $A9F1
        case 16: goto L_AA5A;    // $A9F1
        case 32: goto L_AA6A;    // $A9F1
        case 64: goto L_AA7A;    // $A9F1
        case 128: goto L_AA8A;    // $A9F1
        default: goto L_A9CA;    // $A9F1
    }    // $A9F1
L_AA12:
    input_repeat_active = 0;    // $AA13
    input_repeat_mode = 0;    // $AA16
    goto L_A9CA;    // $AA19
L_AA1C:
    local11 = -1;    // $AA1E
L_AA1F:
    syscall_invoke_struct(9, 0, 0, 248, 0, 0);    // $AA27
    if ((local11 != 1)) goto L_AA9A;    // $AA2F
    local5 = 0;    // $AA33
    goto L_AAB0;    // $AA34
L_AA37:
    memcpy_banked(1, 251, (((local9 * 28) + local10) + 0x9D40), (fp - 23), 1);    // $AA4B
    local11 = *(byte*)(fp - 23);    // $AA52
    if (local11) goto L_AA1F;    // $AA54
    goto L_A9CA;    // $AA57
L_AA5A:
    input_repeat_mode = 1;    // $AA5B
    if (!(((unsigned)local9 > (unsigned)0))) goto L_A9CA;    // $AA61
    phi_val_aa66 = (local9 - 1);    // $AA65
L_AA66:
    local9 = phi_val_aa66;    // $AA66
    goto L_A9CA;    // $AA67
L_AA6A:
    input_repeat_mode = 1;    // $AA6B
    if (!(((unsigned)local9 < (unsigned)16))) goto L_A9CA;    // $AA72
    phi_val_aa66 = (local9 + 1);    // $AA77
    goto L_AA66;    // $AA77
L_AA7A:
    input_repeat_mode = 1;    // $AA7B
    if (!(((unsigned)local10 > (unsigned)0))) goto L_A9CA;    // $AA81
    phi_val_aa86 = (local10 - 1);    // $AA85
L_AA86:
    local10 = phi_val_aa86;    // $AA86
    goto L_A9CA;    // $AA87
L_AA8A:
    input_repeat_mode = 1;    // $AA8B
    if (!(((unsigned)local10 < (unsigned)27))) goto L_A9CA;    // $AA92
    phi_val_aa86 = (local10 + 1);    // $AA97
    goto L_AA86;    // $AA97
L_AA9A:
    local5 = (((local11 - 1) * 24) + 0x733A);    // $AAA3
    if (!(arg3)) goto L_AAB0;    // $AAA5
    if (!((*(arg3))(arg2, local5))) goto L_A9C8;    // $AAAD
L_AAB0:
    if ((!(arg4) || !(local5))) {    // $AAB5
    fade_out();    // $AAB8
    syscall_invoke_struct(1, 0, 1);    // $AABE
    syscall_invoke_struct(8, 0, 0, 32, 30, 0, saved_sprite_handle, 1);    // $AACE
    memcpy_banked(2, 1, saved_palette_handle, palette_buf, 32);    // $AADC
    msgbox_overlay_active = 0;    // $AAE1
    fade_in();    // $AAE4
    set_sprite_vram_ptr(saved_sprite_handle);    // $AAEA
    status_active = 0;    // $AAEF
    }
L_AAF2:
    return local5;    // $AAF3
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank16.asm sub $AAF4
// $AAF4 officer_rating
// (body @ $AAF9)

word officer_rating(word arg1) {
    return (((unsigned)*(byte*)((arg1 + 5)) / (unsigned)5) + *(byte*)((arg1 + 16)));    // $AB05
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank16.asm sub $AB06
// $AB06 officer_consume_16
// (body @ $AB0B)

word officer_consume_16(word arg1, word arg2) {
    if (((unsigned)*(byte*)((arg1 + 16)) < (unsigned)arg2)) {    // $AB11
    local11 = (arg2 - *(byte*)((arg1 + 16)));    // $AB1C
    *(byte*)((arg1 + 16)) = 0;    // $AB22
    return (sub_byte_saturating((arg1 + 5), min16(100, (local11 * 5))) == 0);    // $AB37
    }
L_AB38:
    *(byte*)((arg1 + 16)) = (*(byte*)((arg1 + 16)) - arg2);    // $AB41
    return 0;    // $AB43
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank16.asm sub $AB44
// $AB44 swap_words
// (body @ $AB49)

word swap_words(word arg1, word arg2) {
    local11 = *(word*)(arg1);    // $AB4B
    *(word*)(arg1) = *(word*)(arg2);    // $AB4F
    *(word*)(arg2) = local11;    // $AB52
    return local11;    // $AB53
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank16.asm sub $AB54
// $AB54 list_array_remove
// (body @ $AB59)

word list_array_remove(word arg1, word arg2, word arg3) {
    if (!(arg3)) goto L_AB83;    // $AB5A
    phi_val_ab7a = 0x7947;    // $AB60
    goto L_AB7A;    // $AB60
L_AB63:
    if (!((*(word*)(local11) == arg2))) goto L_AB78;    // $AB67
    if (!(*(word*)((local11 + 2)))) goto L_AB78;    // $AB6D
L_AB78:
    swap_words(local11, (local11 + 2));    // $AB74
    phi_val_ab7a = (local11 + 2);    // $AB79
L_AB7A:
    local11 = phi_val_ab7a;    // $AB7A
    if (*(word*)(local11)) goto L_AB63;    // $AB7D
    goto L_ABA8;    // $AB80
L_AB83:
    phi_val_ab9f = ((arg1 << 1) + 0x7945);    // $AB89
    goto L_AB9F;    // $AB89
L_AB8C:
    if (!((*(word*)(local11) == arg2))) goto L_AB9C;    // $AB90
L_AB9C:
    swap_words(local11, (local11 + -2));    // $AB98
    phi_val_ab9f = (local11 + -2);    // $AB9D
L_AB9F:
    local11 = phi_val_ab9f;    // $AB9F
    if ((local11 != 0x7947)) goto L_AB8C;    // $ABA5
L_ABA8:
    return (local11 != 0x7947);    // $ABA8
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank16.asm sub $ABA9
// $ABA9 sort_ptrs_by_16
// (body @ $ABAE)

word sort_ptrs_by_16(word arg1) {
    if ((!(((unsigned)arg1 >= (unsigned)2)))) return ((unsigned)arg1 < (unsigned)2);    // $ABB1
    local11 = 0x7947;    // $ABB8
    local9 = 0;    // $ABBA
    goto L_ABF5;    // $ABBB
L_ABBE:
    local10 = (local11 + 2);    // $ABC0
    local8 = (local9 + 1);    // $ABC3
    goto L_ABE6;    // $ABC4
L_ABC7:
    if (((unsigned)*(byte*)((*(word*)(local11) + 16)) < (unsigned)*(byte*)((*(word*)(local10) + 16)))) {    // $ABD4
    }
L_ABDD:
    swap_words(local11, local10);    // $ABD9
    local8 = (local8 + 1);    // $ABDF
    local10 = (local10 + 2);    // $ABE3
L_ABE6:
    if (((unsigned)local8 < (unsigned)arg1)) goto L_ABC7;    // $ABE9
    local9 = (local9 + 1);    // $ABEE
    local11 = (local11 + 2);    // $ABF2
L_ABF5:
    if (((unsigned)local9 < (unsigned)(arg1 - 1))) goto L_ABBE;    // $ABFB
    return ((unsigned)local9 < (unsigned)(arg1 - 1));    // $ABFE
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank16.asm sub $ABFF
// $ABFF add_carry100
// (body @ $AC04)

word add_carry100(word arg1, word arg2, word arg3) {
    local11 = ((arg1 + arg2) + 10);    // $AC08
    *(byte*)(local11) = (*(byte*)(local11) + *(byte*)&arg3);    // $AC11
    phi_ret_ac2e = ((unsigned)*(byte*)(local11) >= (unsigned)100);    // $AC17
    if (phi_ret_ac2e) {    // $AC17
    *(byte*)(local11) = (*(byte*)(local11) - 100);    // $AC21
    phi_ret_ac2e = add_byte_clamped(((arg1 + arg2) + 7), 1, 100);    // $AC2A
    }
L_AC2E:
    return phi_ret_ac2e;    // $AC2E
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank16.asm sub $AC2F
// $AC2F officer_stat_meets
// (body @ $AC34)

word officer_stat_meets(word arg1, word arg2) {
    return ((unsigned)((unsigned)((*(byte*)((arg1 + 13)) + 50) * *(byte*)((arg1 + 5))) / (unsigned)150) >= (unsigned)*(byte*)&arg2);    // $AC49
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank16.asm sub $AC4A
// $AC4A collect_officers
// (body @ $AC4F)

word collect_officers(word arg1, word arg2) {
    local8 = 0;    // $AC50
    local11 = list_walk_77ed(arg1);    // $AC56
    local10 = 0x7947;    // $AC5A
    while (*(word*)(local11)) {    // $AC8A
        if (!((*(byte*)((local11 + 2)) & 16))) goto L_AC6E;    // $AC64
        if (arg2) {    // $AC68
        goto L_AC7C;    // $AC6B
L_AC6E:
        if ((*(byte*)((local11 + 2)) & 196)) goto L_AC87;    // $AC75
        if (arg2) goto L_AC87;    // $AC79
L_AC7C:
        local10 = (local10 + 2);    // $AC7E
        *(word*)((local10 + -2)) = local9;    // $AC83
        local8 = (local8 + 1);    // $AC86
        }
L_AC87:
        local11 = (local11 + 7);    // $AC89
        local9 = *(word*)(local11);    // $AC8C
    }
    *(word*)(local10) = 0;    // $AC92
    return local8;    // $AC94
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank16.asm sub $AC95
// $AC95 sum_officer_field
// (body @ $AC9A)

word sum_officer_field(word arg1, word arg2) {
    collect_officers(*(byte*)&arg1, 1);    // $AC9F
    local10 = 0x7947;    // $ACA6
    local9 = 0;    // $ACA8
    while (*(word*)(local10)) {    // $ACCE
        if ((*(byte*)&arg2 & 1)) {    // $ACB1
        local9 = (local9 + *(byte*)((local11 + 16)));    // $ACBB
        }
L_ACBC:
        if ((*(byte*)&arg2 & 2)) {    // $ACC1
        local9 = (local9 + *(byte*)((local11 + 5)));    // $ACCA
        }
L_ACCB:
        local10 = (local10 + 2);    // $ACCD
        local11 = *(word*)(local10);    // $ACD0
    }
    return local9;    // $ACD5
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank16.asm sub $ACD6
// $ACD6 find_roster_node
// (body @ $ACDB)

word find_roster_node(word arg1) {
    phi_val_aceb = 0x77ED;    // $ACDE
    while (*(word*)(local11)) {    // $ACEB
        if (((local10 == arg1))) return local11;    // $ACE4
        phi_val_aceb = (local11 + 7);    // $ACEA
        local11 = phi_val_aceb;    // $ACEB
        local10 = *(word*)(local11);    // $ACEE
    }
    do {    // $ACF2
        local11 = (local11 + 7);    // $ACF4
        local10 = *(word*)(local11);    // $ACF7
        if (!(*(word*)(local11))) return 0;    // $ACF8
    } while ((local10 != arg1));    // $AD00
    return local11;    // $AD04
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank16.asm sub $AD05
// $AD05 refresh_screen
// (body @ $AD0A)

word refresh_screen(void) {
    syscall_invoke_struct(6, 0, 139, 222);    // $AD12
    draw_status_panel();    // $AD16
    msgbox_de5c();    // $AD19
    return fade_in();    // $AD1F
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank16.asm sub $AD20
// $AD20 draw_status_bar
// (body @ $AD25)

word draw_status_bar(word arg1) {
    draw_fmt_de18(0);    // $AD26
    draw_format(*(word*)(((arg1 << 1) + 0xBDE6)), turn_counter, *(word*)((((scenario - 1) << 1) + 0xBDEA)));    // $AD40
    phi_ret_ad59 = arg1;    // $AD45
    if (phi_ret_ad59) {    // $AD45
    phi_ret_ad59 = draw_format(0xBE48, *(word*)(((get_scenario() << 1) + 0xBDC4)));    // $AD55
    }
L_AD59:
    return phi_ret_ad59;    // $AD59
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank16.asm sub $AD5A
// $AD5A draw_officer_status
// (body @ $AD5F)

word draw_officer_status(word arg1) {
    if (!(status_active)) return status_active;    // $AD62
    local9 = ((((unsigned)(arg1 - 0x733A) / (unsigned)24) * 27) + 0x97EC);    // $AD75
    memcpy_banked(1, 251, (local9 + 12), &local10, 2);    // $AD82
    if (!(arg1->subordinate)) return syscall_invoke_struct(8, *(byte*)&local10, *(byte*)(fp - 3), 1, 1, 0xA3C8, 0xA3D6, 243);    // $AD8A
    local8 = arg1->subordinate;    // $ADAA
    if ((*(byte*)(((*(byte*)((local8 + 3)) * 18) + 0x6016)) & 63)) goto L_ADC0;    // $ADB9
    phi_val_add7 = 0;    // $ADBD
    goto L_ADD7;    // $ADBD
L_ADC0:
    phi_val_add7 = (sub_C169(((unsigned)(((*(byte*)((local8 + 3)) * 18) + 0x6005) - 0x6005) / (unsigned)18)) + 1);    // $ADD6
L_ADD7:
    local11 = phi_val_add7;    // $ADD7
    return syscall_invoke_struct(8, *(byte*)&local10, *(byte*)(fp - 3), 1, 1, (local11 + 0xA3BC), (local11 + 0xA3CA), 243);    // $ADF6
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank16.asm sub $ADF7
// $ADF7 draw_status_panel
// (body @ $ADFC)

word draw_status_panel(void) {
    status_active = 1;    // $ADFD
    syscall_invoke_struct(8, 2, 3, 28, 17, 0xA004, 0xA1E0, 243);    // $AE10
    draw_status_bar(0);    // $AE15
    local11 = 0x733A;    // $AE1C
    local10 = 49;    // $AE1F
    do {    // $AE20
        if (*(word*)((local11 + 22))) {    // $AE24
        }
L_AE2C:
        draw_officer_status(local11);    // $AE28
        local11 = (local11 + 24);    // $AE2F
        local10 = (local10 - 1);    // $AE32
    } while (local10);    // $AE34
    return local10;    // $AE37
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank16.asm sub $AE38
// $AE38 swap_palette_ctx
// (body @ $AE3D)

word swap_palette_ctx(word arg1) {
    memmove(palette_buf, (fp - 32), 32);    // $AE46
    memmove(arg1, (fp - 32), 8);    // $AE50
    if (palette_loaded) {    // $AE57
    phi_ret_ae72 = load_palette((fp - 32));    // $AE62
    } else {
    phi_ret_ae72 = memmove((fp - 32), palette_buf, 32);    // $AE6E
    }
L_AE72:
    return phi_ret_ae72;    // $AE72
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank16.asm sub $AE73
// $AE73 compose_map_tile
// (body @ $AE78)

word compose_map_tile(word arg1, word arg2, word arg3) {
    local11 = ((unsigned)(arg3 & 0x1C00) >> 10);    // $AE7F
    local10 = ((unsigned)(arg3 & 0x0300) >> 8);    // $AE87
    local9 = ((unsigned)(arg3 & 192) >> 6);    // $AE8F
    local8 = ((unsigned)(arg3 & 48) >> 4);    // $AE96
    local7 = ((unsigned)(arg3 & 12) >> 2);    // $AE9C
    local6 = (arg3 & 3);    // $AEA0
    switch (local11) {    // $AEA2
    case 0:
        memcpy_banked(2, 244, *(word*)(((local10 << 1) + 0xBE4F)), (fp - 42), 20);    // $AEC5
        memcpy_banked(2, 244, *(word*)((((local6 + 4) << 1) + 0xBE4F)), &local1, 10);    // $AEDB
        memcpy_banked(2, 244, *(word*)((((local9 + 8) << 1) + 0xBE4F)), (fp - 32), 3);    // $AEF1
        memcpy_banked(2, 244, *(word*)((((local8 + 12) << 1) + 0xBE4F)), (fp - 27), 3);    // $AF07
        memcpy_banked(2, 244, *(word*)((((local7 + 16) << 1) + 0xBE4F)), &local1, 3);    // $AF1E
        memcpy_banked(2, 244, *(word*)(((local10 << 1) + 0xBE77)), (fp - 72), 20);    // $AF34
        memcpy_banked(2, 244, *(word*)((((local6 + 4) << 1) + 0xBE77)), (fp - 52), 10);    // $AF4A
        memcpy_banked(2, 244, *(word*)((((local9 + 8) << 1) + 0xBE77)), (fp - 62), 3);    // $AF60
        memcpy_banked(2, 244, *(word*)((((local8 + 12) << 1) + 0xBE77)), (fp - 57), 3);    // $AF76
        memcpy_banked(2, 244, *(word*)((((local7 + 16) << 1) + 0xBE77)), (fp - 52), 3);    // $AF8D
        phi_af99_0 = 0xA5C4;    // $AF96
        phi_af99_1 = (fp - 80);    // $AF96
        phi_af99_2 = 8;    // $AF96
L_AF99:
    default:
        memcpy_banked(2, 244, phi_af99_0, phi_af99_1, phi_af99_2);    // $AF9D
        swap_palette_ctx((fp - 80));    // $AFA5
        return syscall_invoke_struct(8, arg1, arg2, 5, 6, (fp - 42), (fp - 72), syscall_invoke_struct(4, 2));    // $AFC1
    case 1:
        memcpy_banked(2, 244, *(word*)(((local10 << 1) + 0xBE9F)), (fp - 42), 20);    // $AFD4
        memcpy_banked(2, 244, *(word*)((((local6 + 4) << 1) + 0xBE9F)), &local1, 10);    // $AFEA
        memcpy_banked(2, 244, *(word*)((((local9 + 8) << 1) + 0xBE9F)), (fp - 30), 3);    // $B000
        memcpy_banked(2, 244, *(word*)((((local8 + 12) << 1) + 0xBE9F)), (fp - 25), 3);    // $B016
        memcpy_banked(2, 244, *(word*)((((local7 + 16) << 1) + 0xBE9F)), (fp - 19), 2);    // $B02D
        memcpy_banked(2, 244, *(word*)(((local10 << 1) + 0xBEC7)), (fp - 72), 20);    // $B043
        memcpy_banked(2, 244, *(word*)((((local6 + 4) << 1) + 0xBEC7)), (fp - 52), 10);    // $B059
        memcpy_banked(2, 244, *(word*)((((local9 + 8) << 1) + 0xBEC7)), (fp - 60), 3);    // $B06F
        memcpy_banked(2, 244, *(word*)((((local8 + 12) << 1) + 0xBEC7)), (fp - 55), 3);    // $B085
        memcpy_banked(2, 244, *(word*)((((local7 + 16) << 1) + 0xBEC7)), (fp - 49), 2);    // $B09C
        phi_af99_0 = 0xA5CC;    // $B0A8
        phi_af99_1 = (fp - 80);    // $B0A8
        phi_af99_2 = 8;    // $B0A8
        goto L_AF99;    // $B0A8
    case 2:
        memcpy_banked(2, 244, *(word*)(((local10 << 1) + 0xBEEF)), (fp - 42), 20);    // $B0BD
        memcpy_banked(2, 244, *(word*)((((local6 + 4) << 1) + 0xBEEF)), &local1, 10);    // $B0D3
        memcpy_banked(2, 244, *(word*)((((local9 + 8) << 1) + 0xBEEF)), (fp - 31), 3);    // $B0E9
        memcpy_banked(2, 244, *(word*)((((local8 + 12) << 1) + 0xBEEF)), (fp - 25), 1);    // $B0FF
        memcpy_banked(2, 244, *(word*)((((local7 + 16) << 1) + 0xBEEF)), &local2, 1);    // $B116
        memcpy_banked(2, 244, *(word*)(((local10 << 1) + 0xBF17)), (fp - 72), 20);    // $B12C
        memcpy_banked(2, 244, *(word*)((((local6 + 4) << 1) + 0xBF17)), (fp - 52), 10);    // $B142
        memcpy_banked(2, 244, *(word*)((((local9 + 8) << 1) + 0xBF17)), (fp - 61), 3);    // $B158
        memcpy_banked(2, 244, *(word*)((((local8 + 12) << 1) + 0xBF17)), (fp - 55), 1);    // $B16E
        memcpy_banked(2, 244, *(word*)((((local7 + 16) << 1) + 0xBF17)), (fp - 50), 1);    // $B185
        phi_af99_0 = 0xA5D4;    // $B191
        phi_af99_1 = (fp - 80);    // $B191
        phi_af99_2 = 8;    // $B191
        goto L_AF99;    // $B191
    case 3:
        memcpy_banked(2, 244, *(word*)(((local10 << 1) + 0xBF3F)), (fp - 42), 20);    // $B1A6
        memcpy_banked(2, 244, *(word*)((((local6 + 4) << 1) + 0xBF3F)), &local1, 10);    // $B1BC
        memcpy_banked(2, 244, *(word*)((((local9 + 8) << 1) + 0xBF3F)), (fp - 30), 3);    // $B1D2
        memcpy_banked(2, 244, *(word*)((((local8 + 12) << 1) + 0xBF3F)), (fp - 25), 2);    // $B1E8
        memcpy_banked(2, 244, *(word*)((((local7 + 16) << 1) + 0xBF3F)), &local2, 2);    // $B1FF
        memcpy_banked(2, 244, *(word*)(((local10 << 1) + 0xBF67)), (fp - 72), 20);    // $B215
        memcpy_banked(2, 244, *(word*)((((local6 + 4) << 1) + 0xBF67)), (fp - 52), 10);    // $B22B
        memcpy_banked(2, 244, *(word*)((((local9 + 8) << 1) + 0xBF67)), (fp - 60), 3);    // $B241
        memcpy_banked(2, 244, *(word*)((((local8 + 12) << 1) + 0xBF67)), (fp - 55), 2);    // $B257
        memcpy_banked(2, 244, *(word*)((((local7 + 16) << 1) + 0xBF67)), (fp - 50), 2);    // $B26E
        phi_af99_0 = 0xA5DC;    // $B27A
        phi_af99_1 = (fp - 80);    // $B27A
        phi_af99_2 = 8;    // $B27A
        goto L_AF99;    // $B27A
    case 4:
        memcpy_banked(2, 244, *(word*)(((local10 << 1) + 0xBF8F)), (fp - 42), 20);    // $B28F
        memcpy_banked(2, 244, *(word*)((((local6 + 4) << 1) + 0xBF8F)), &local1, 10);    // $B2A5
        memcpy_banked(2, 244, *(word*)((((local9 + 8) << 1) + 0xBF8F)), (fp - 31), 3);    // $B2BB
        memcpy_banked(2, 244, *(word*)((((local8 + 12) << 1) + 0xBF8F)), (fp - 25), 1);    // $B2D1
        memcpy_banked(2, 244, *(word*)((((local7 + 16) << 1) + 0xBF8F)), &local2, 1);    // $B2E8
        memcpy_banked(2, 244, *(word*)(((local10 << 1) + 0xBFB7)), (fp - 72), 20);    // $B2FE
        memcpy_banked(2, 244, *(word*)((((local6 + 4) << 1) + 0xBFB7)), (fp - 52), 10);    // $B314
        memcpy_banked(2, 244, *(word*)((((local9 + 8) << 1) + 0xBFB7)), (fp - 61), 3);    // $B32A
        memcpy_banked(2, 244, *(word*)((((local8 + 12) << 1) + 0xBFB7)), (fp - 55), 1);    // $B340
        memcpy_banked(2, 244, *(word*)((((local7 + 16) << 1) + 0xBFB7)), (fp - 50), 1);    // $B357
        phi_af99_0 = 0xA5E4;    // $B363
        phi_af99_1 = (fp - 80);    // $B363
        phi_af99_2 = 8;    // $B363
        goto L_AF99;    // $B363
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank16.asm sub $B366
// $B366 draw_map_cell
// (body @ $B36B)

word draw_map_cell(word arg1, word arg2, word arg3) {
    sel_map_cell = arg3;    // $B36C
    if (((unsigned)arg3 < (unsigned)100)) {    // $B373
    memcpy_banked(2, 242, ((arg3 << 1) + msg_i_will_endeavorto_do_my), &local11, 2);    // $B386
    memcpy_banked(2, 242, ((arg3 << 1) + msg_let_s_getto_it), &local10, 2);    // $B39A
    memcpy_banked(2, 242, ((arg3 << 1) + msg_food), &local9, 2);    // $B3AE
    memcpy_banked(2, 242, local9, &local5, 8);    // $B3BC
    swap_palette_ctx(&local5);    // $B3C4
    phi_ret_b3e0 = syscall_invoke_struct(8, arg1, arg2, 5, 6, local11, local10, 242);    // $B3D6
    } else {
    phi_ret_b3e0 = compose_map_tile(arg1, arg2, arg3);    // $B3DC
    }
L_B3E0:
    return phi_ret_b3e0;    // $B3E0
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank16.asm sub $B3E1
// $B3E1 draw_char_map_cell
// (body @ $B3E6)

word draw_char_map_cell(word arg1, word arg2, word arg3) {
    memcpy_banked(1, 251, ((((unsigned)(arg3 - 0x6005) / (unsigned)18) * 24) + 0x8014), &local11, 2);    // $B3FF
    return draw_map_cell(arg1, arg2, local11);    // $B40A
}
