// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank30.asm sub $C190
// $C190 input_pending
// (body @ $C195)

word input_pending(void) {
    return (syscall_invoke_struct(15, 0) != 0);    // $C19D
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank30.asm sub $C19E
// $C19E read_input
// (body @ $C1A3)

word read_input(void) {
    return syscall_invoke_struct(15, 0);    // $C1A9
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank30.asm sub $C1AA
// $C1AA parse_text_ctrl
// (body @ $C1AF)

word parse_text_ctrl(word arg1) {
    switch (*(byte*)(arg1)) {    // $C1B1
    case 67:
        arg1 = (arg1 + 1);    // $C1D8
        text_color = (*(byte*)(arg1) + -48);    // $C1DC
    default:
L_C1DF:
        return arg1;    // $C1E0
    case 82:
        arg1 = (arg1 + 1);    // $C1E3
        margin_left = (*(byte*)(arg1) + -32);    // $C1E7
        goto L_C1DF;    // $C1EA
    case 77:
        arg1 = (arg1 + 1);    // $C1EF
        text_ctrl_m = (*(byte*)(arg1) + -48);    // $C1F3
        goto L_C1DF;    // $C1F6
    case 69:
        arg1 = (arg1 + 1);    // $C1FB
        margin_right = (*(byte*)(arg1) + -32);    // $C1FF
        goto L_C1DF;    // $C202
    case 87:
        delay_abortable(1);    // $C206
        goto L_C1DF;    // $C20A
    case 42:
        syscall_invoke_struct(6, 0, 0, 0);    // $C211
        goto L_C1DF;    // $C215
    case 75:
        phi_val_c219 = 1;    // $C218
L_C219:
        text_wide_flag = phi_val_c219;    // $C219
        goto L_C1DF;    // $C21C
    case 72:
        phi_val_c219 = 0;    // $C220
        goto L_C219;    // $C220
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank30.asm sub $C223
// $C223 render_text
// (body @ $C228)

word render_text(word arg1) {
    text_wide_flag = 0;    // $C229
    *(word*)(fp - 66) = (fp - 32);    // $C22F
    *(word*)(fp - 68) = (fp - 64);    // $C234
    *(word*)(fp - 73) = 0;    // $C237
    *(word*)(fp - 71) = cursor_x;    // $C23C
L_C23E:
    *(byte*)(fp - 69) = *(byte*)(arg1);    // $C240
    if (!(*(byte*)(arg1))) goto L_C41C;    // $C243
    if (!(((unsigned)*(byte*)(fp - 69) >= (unsigned)32))) goto L_C27E;    // $C24C
    if (!(((unsigned)*(byte*)(fp - 69) <= (unsigned)127))) goto L_C27E;    // $C255
    *(word*)(fp - 66) = (*(word*)(fp - 66) + 1);    // $C25B
    *(byte*)((*(word*)(fp - 66) - 1)) = (*(byte*)(fp - 69) + -32);    // $C264
    *(word*)(fp - 68) = (*(word*)(fp - 68) + 1);    // $C268
    *(byte*)((*(word*)(fp - 68) - 1)) = (text_color << 6);    // $C271
    cursor_x = (cursor_x + 1);    // $C276
    *(word*)(fp - 73) = (*(word*)(fp - 73) + 1);    // $C27C
L_C27E:
    if (!(((unsigned)*(byte*)(fp - 69) >= (unsigned)160))) goto L_C344;    // $C285
    if (!(((unsigned)*(byte*)(fp - 69) <= (unsigned)223))) goto L_C344;    // $C28F
    if (!(text_wide_flag)) goto L_C2A2;    // $C297
    goto L_C2A5;    // $C29F
L_C2A2:
L_C2A5:
    *(byte*)(*(word*)(fp - 66)) = *(byte*)(fp - 69);    // $C2A5
    *(byte*)(*(word*)(fp - 68)) = (text_color << 6);    // $C2AD
    if (!((*(byte*)((arg1 + 1)) == 222))) goto L_C303;    // $C2B5
    if (!(((unsigned)*(byte*)(*(word*)(fp - 66)) < (unsigned)138))) goto L_C2CC;    // $C2BF
    goto L_C323;    // $C2C9
L_C2CC:
    if (!(((unsigned)*(byte*)(*(word*)(fp - 66)) < (unsigned)143))) goto L_C2E0;    // $C2D3
    goto L_C323;    // $C2DD
L_C2E0:
    if (!(((unsigned)*(byte*)(*(word*)(fp - 66)) < (unsigned)202))) goto L_C2F5;    // $C2E7
    goto L_C323;    // $C2F2
L_C2F5:
    goto L_C323;    // $C2FD
    goto L_C324;    // $C300
L_C303:
    if (!((*(byte*)((arg1 + 1)) == 223))) goto L_C32E;    // $C30A
L_C323:
    *(byte*)(*(word*)(fp - 66)) = (*(byte*)(*(word*)(fp - 66)) - (text_wide_flag ? 118 : 157));    // $C323
L_C324:
    *(byte*)(*(word*)(fp - 68)) = (*(byte*)(*(word*)(fp - 68)) + 1);    // $C32A
    arg1 = (arg1 + 1);    // $C32D
L_C32E:
    *(word*)(fp - 66) = (*(word*)(fp - 66) + 1);    // $C331
    *(word*)(fp - 68) = (*(word*)(fp - 68) + 1);    // $C336
    cursor_x = (cursor_x + 1);    // $C33C
    *(word*)(fp - 73) = (*(word*)(fp - 73) + 1);    // $C342
L_C344:
    if (!(((*(byte*)(fp - 69) == 10) || ((*(word*)(fp - 73) > 31) || ((unsigned)cursor_x > (unsigned)margin_right))))) goto L_C397;    // $C35B
    if (!(*(word*)(fp - 73))) goto L_C37B;    // $C360
L_C37B:
    syscall_invoke_struct(8, *(word*)(fp - 71), cursor_y, *(word*)(fp - 73), 1, (fp - 32), (fp - 64), 255);    // $C377
    cursor_x = margin_left;    // $C37E
    *(word*)(fp - 71) = margin_left;    // $C381
    cursor_y = (cursor_y + 1);    // $C387
    *(word*)(fp - 66) = (fp - 32);    // $C38D
    *(word*)(fp - 68) = (fp - 64);    // $C392
    *(word*)(fp - 73) = 0;    // $C395
L_C397:
    if (!((*(byte*)(fp - 69) == 27))) goto L_C3F5;    // $C39D
    if (!(*(word*)(fp - 73))) goto L_C3CF;    // $C3A2
    syscall_invoke_struct(8, *(word*)(fp - 71), cursor_y, *(word*)(fp - 73), 1, (fp - 32), (fp - 64), 255);    // $C3B9
    *(word*)(fp - 71) = cursor_x;    // $C3C0
    *(word*)(fp - 66) = (fp - 32);    // $C3C5
    *(word*)(fp - 68) = (fp - 64);    // $C3CA
    *(word*)(fp - 73) = 0;    // $C3CD
L_C3CF:
    arg1 = (arg1 + 1);    // $C3D1
    switch (*(byte*)(arg1)) {    // $C3D4
        case 61: goto L_C3E1;    // $C3D4
        case 84: goto L_C3FB;    // $C3D4
        default: goto L_C413;    // $C3D4
    }    // $C3D4
L_C3E1:
    arg1 = (arg1 + 1);    // $C3E3
    cursor_y = (*(byte*)(arg1) + -32);    // $C3E7
    arg1 = (arg1 + 1);    // $C3EC
    cursor_x = (*(byte*)(arg1) + -32);    // $C3F0
    *(word*)(fp - 71) = (*(byte*)(arg1) + -32);    // $C3F3
L_C3F5:
    arg1 = (arg1 + 1);    // $C3F7
    goto L_C23E;    // $C3F8
L_C3FB:
    syscall_invoke_struct(7, cursor_x, cursor_y, (30 - cursor_x), 1, 0, 0);    // $C40C
    goto L_C3F5;    // $C410
L_C413:
    arg1 = parse_text_ctrl(arg1);    // $C418
    goto L_C3F5;    // $C419
L_C41C:
    phi_ret_c439 = *(word*)(fp - 73);    // $C41E
    if (!(phi_ret_c439)) goto L_C439;    // $C41E
    phi_ret_c439 = syscall_invoke_struct(8, *(word*)(fp - 71), cursor_y, *(word*)(fp - 73), 1, (fp - 32), (fp - 64), 255);    // $C435
L_C439:
    return phi_ret_c439;    // $C439
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank30.asm sub $C43A
// $C43A set_cursor_xy
// (body @ $C43F)

word set_cursor_xy(word arg1, word arg2) {
    cursor_x = arg1;    // $C440
    cursor_y = arg2;    // $C444
    return arg2;    // $C447
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank30.asm sub $C448
// $C448 draw_char
// (body @ $C44D)

word draw_char(word arg1) {
    *(byte*)&local11 = *(byte*)&arg1;    // $C450
    *(byte*)(fp - 1) = 0;    // $C454
    render_text(&local11);    // $C45B
    return *(byte*)&arg1;    // $C462
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank30.asm sub $C463
// $C463 parse_uint
// (body @ $C468)

word parse_uint(word arg1) {
    local11 = 0;    // $C469
    while (((unsigned)(*(byte*)(*(word*)(arg1)) + -48) < (unsigned)10)) {    // $C478
        local11 = ((local11 * 10) + local10);    // $C472
        *(word*)(arg1) = (*(word*)(arg1) + 1);    // $C477
        local10 = (*(byte*)(*(word*)(arg1)) + -48);    // $C47D
    }
    return local11;    // $C484
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank30.asm sub $C485
// $C485 format_uint32
// (body @ $C48A)

word format_uint32(word arg1, word arg2) {
    // ext_op load_a32_from_addr
    // ext_op cmp32_a_lt_b_signed
    if (local0) {    // $C496
    *(word*)(arg1) = (*(word*)(arg1) + 1);    // $C49D
    // ext_op load_a32_from_addr
    // ext_op add32
    // ext_op ext_op_F11E
    *(byte*)((*(word*)(arg1) - 1)) = local0;    // $C4AE
    return 1;    // $C4B0
    }
L_C4B1:
    // ext_op load_a32_from_addr
    // ext_op sdiv32
    // ext_op push_a32_to_vm_stack
    local11 = format_uint32(arg1, /*stack underflow*/ regA, /*stack underflow*/ regA);    // $C4C4
    // ext_op load_a32_from_addr
    // ext_op smod32
    // ext_op push_a32_to_vm_stack
    format_uint32(arg1, /*stack underflow*/ regA, /*stack underflow*/ regA);    // $C4D4
    return (local11 + 1);    // $C4DA
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank30.asm sub $C4DB
// $C4DB format_string
// (body @ $C4E0)

word format_string(word arg1, word arg2, word arg3) {
    *(word*)(fp - 27) = (fp - 177);    // $C4E3
    *(word*)(fp - 3) = arg1;    // $C4E6
    goto L_C4F6;    // $C4E8
L_C4EB:
    *(word*)(fp - 27) = (*(word*)(fp - 27) + 1);    // $C4EE
    *(byte*)((*(word*)(fp - 27) - 1)) = *(byte*)(fp - 1);    // $C4F5
L_C4F6:
    *(word*)(fp - 3) = (*(word*)(fp - 3) + 1);    // $C4F9
    *(byte*)(fp - 1) = *(byte*)((*(word*)(fp - 3) - 1));    // $C4FD
    if (!(*(byte*)((*(word*)(fp - 3) - 1)))) goto L_C67B;    // $C500
    if (!((*(byte*)(fp - 1) == 37))) goto L_C4EB;    // $C509
    *(word*)(fp - 15) = (fp - 13);    // $C50F
    *(word*)(fp - 25) = 6;    // $C512
    *(word*)(fp - 21) = 0;    // $C515
    *(word*)(fp - 17) = 0;    // $C517
    *(word*)(fp - 19) = 0;    // $C519
    if ((*(byte*)(*(word*)(fp - 3)) == 45)) {    // $C521
    *(word*)(fp - 3) = (*(word*)(fp - 3) + 1);    // $C527
    *(word*)(fp - 21) = 1;    // $C52A
    }
L_C52C:
    *(byte*)(fp - 1) = *(byte*)(*(word*)(fp - 3));    // $C52F
    if ((48 <= *(byte*)(fp - 1))) {    // $C53A
    if (!((*(byte*)(fp - 1) <= 57))) goto L_C551;    // $C543
    parse_uint((fp - 3));    // $C54A
    } else {
    }
L_C552:
    *(word*)(fp - 23) = 0;    // $C552
    *(word*)(fp - 3) = (*(word*)(fp - 3) + 1);    // $C557
    *(byte*)(fp - 1) = *(byte*)((*(word*)(fp - 3) - 1));    // $C55B
    if ((*(byte*)((*(word*)(fp - 3) - 1)) == 46)) {    // $C561
    *(word*)(fp - 25) = parse_uint((fp - 3));    // $C56C
    *(word*)(fp - 17) = 1;    // $C56F
    *(word*)(fp - 3) = (*(word*)(fp - 3) + 1);    // $C574
    *(byte*)(fp - 1) = *(byte*)((*(word*)(fp - 3) - 1));    // $C578
    }
L_C57B:
    if ((sub_DDFD(*(byte*)(fp - 1)) == 76)) {    // $C586
    *(word*)(fp - 19) = 1;    // $C58A
    *(word*)(fp - 3) = (*(word*)(fp - 3) + 1);    // $C58F
    *(byte*)(fp - 1) = *(byte*)((*(word*)(fp - 3) - 1));    // $C593
    }
L_C596:
    switch (sub_DDFD(*(byte*)(fp - 1))) {    // $C59E
        case 0: goto L_C67A;    // $C59E
        case 67: goto L_C5F4;    // $C59E
        case 68: goto L_C5B3;    // $C59E
        case 83: goto L_C5DD;    // $C59E
        default: goto L_C4EB;    // $C59E
    }    // $C59E
L_C5B3:
    if (*(word*)(fp - 19)) {    // $C5B5
    arg2 = (arg2 + 2);    // $C5BA
    // ext_op load_a32_via_a_ptr
L_C5BF:
    // ext_op push_a32_to_vm_stack
    *(word*)(fp - 23) = (*(word*)(fp - 23) - format_uint32((fp - 15), /*stack underflow*/ regA, /*stack underflow*/ regA));    // $C5CD
    } else {
    arg2 = (arg2 + 2);    // $C5D4
    // ext_op sign_extend16_to_32
    goto L_C5BF;    // $C5DA
L_C5DD:
    arg2 = (arg2 + 2);    // $C5DF
    *(word*)(fp - 15) = *(word*)((arg2 + -2));    // $C5E3
    *(word*)(fp - 23) = (*(word*)(fp - 23) - sub_DDDA(*(word*)(fp - 15)));    // $C5EF
    goto L_C613;    // $C5F1
L_C5F4:
    *(word*)(fp - 23) = (*(word*)(fp - 23) - 1);    // $C5F7
    *(word*)(fp - 15) = (*(word*)(fp - 15) + 1);    // $C5FC
    arg2 = (arg2 + 2);    // $C602
    *(byte*)((*(word*)(fp - 15) - 1)) = *(word*)((arg2 + -2));    // $C606
    }
L_C607:
    *(byte*)(*(word*)(fp - 15)) = 0;    // $C60A
    *(word*)(fp - 15) = (fp - 13);    // $C60E
    *(word*)(fp - 17) = 0;    // $C611
L_C613:
    if (*(word*)(fp - 21)) goto L_C630;    // $C615
L_C618:
    *(word*)(fp - 23) = (*(word*)(fp - 23) - 1);    // $C61B
    if (!(((*(word*)(fp - 23) + 1) > 0))) goto L_C630;    // $C620
    *(word*)(fp - 27) = (*(word*)(fp - 27) + 1);    // $C626
    *(byte*)((*(word*)(fp - 27) - 1)) = 32;    // $C62C
    goto L_C618;    // $C62D
L_C630:
    if (!(*(byte*)(*(word*)(fp - 15)))) goto L_C65A;    // $C633
    if ((!(*(word*)(fp - 17)) || (*(word*)(fp - 25) > 0))) {    // $C63F
    *(word*)(fp - 27) = (*(word*)(fp - 27) + 1);    // $C645
    *(byte*)((*(word*)(fp - 27) - 1)) = *(byte*)(*(word*)(fp - 15));    // $C64C
    *(word*)(fp - 25) = (*(word*)(fp - 25) - 1);    // $C650
    }
L_C652:
    *(word*)(fp - 15) = (*(word*)(fp - 15) + 1);    // $C655
    goto L_C630;    // $C657
L_C65A:
    if (!(*(word*)(fp - 21))) goto L_C4F6;    // $C65C
L_C65F:
    *(word*)(fp - 23) = (*(word*)(fp - 23) - 1);    // $C662
    if (!(((*(word*)(fp - 23) + 1) > 0))) goto L_C4F6;    // $C667
    *(word*)(fp - 27) = (*(word*)(fp - 27) + 1);    // $C66D
    *(byte*)((*(word*)(fp - 27) - 1)) = 32;    // $C673
    goto L_C65F;    // $C674
    goto L_C4F6;    // $C677
L_C67A:
    return 32;    // $C67A
L_C67B:
    *(byte*)(*(word*)(fp - 27)) = 0;    // $C67E
    return (*(arg3))((fp - 177));    // $C686
    }
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank30.asm sub $C687
// $C687 draw_format
// (body @ $C68C)

word draw_format(word arg1, word arg2) {
    local11 = &arg2;    // $C68F
    return format_string(arg1, local11, render_text);    // $C699
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank30.asm sub $C69A
// $C69A draw_str_de14
// (body @ $C69F)

word draw_str_de14(void) {
    return render_text(0xDE14);    // $C6A6
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank30.asm sub $C6A7
// $C6A7 draw_fmt_de18
// (body @ $C6AC)

word draw_fmt_de18(word arg1) {
    return draw_format(0xDE18, arg1);    // $C6B4
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank30.asm sub $C6B5
// $C6B5 clamp_cursor
// (body @ $C6BA)

word clamp_cursor(void) {
    if ((cursor_x < 0)) {    // $C6BF
    } else {
    }
L_C6D7:
    cursor_x = ((cursor_x > 63) ? 63 : cursor_x);    // $C6D7
    if ((cursor_y < 0)) {    // $C6DF
    } else {
    }
L_C6F7:
    cursor_y = ((cursor_y > 29) ? 29 : cursor_y);    // $C6F7
    return cursor_y;    // $C6FA
    }
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank30.asm sub $C6FB
// $C6FB set_cursor_clamped
// (body @ $C700)

word set_cursor_clamped(word arg1, word arg2) {
    if ((arg1 >= 0)) {    // $C703
    cursor_x = arg1;    // $C707
    }
L_C70A:
    if ((arg2 >= 0)) {    // $C70D
    cursor_y = arg2;    // $C711
    }
L_C714:
    return clamp_cursor();    // $C717
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank30.asm sub $C718
// $C718 set_cursor_x
// (body @ $C71D)

word set_cursor_x(word arg1) {
    cursor_x = arg1;    // $C71E
    return clamp_cursor();    // $C724
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank30.asm sub $C725
// $C725 set_cursor_row
// (body @ $C72A)

word set_cursor_row(word arg1) {
    cursor_y = (arg1 << 1);    // $C72C
    return clamp_cursor();    // $C732
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank30.asm sub $C733
// $C733 set_text_mode
// (body @ $C738)

word set_text_mode(word arg1) {
    phi_ret_c742 = ((unsigned)arg1 <= (unsigned)3);    // $C73B
    if (phi_ret_c742) {    // $C73B
    text_color = arg1;    // $C73F
    phi_ret_c742 = arg1;    // $C73F
    }
L_C742:
    return phi_ret_c742;    // $C742
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank30.asm sub $C743
// $C743 get_cursor_x
// (body @ $C748)

word get_cursor_x(void) {
    return cursor_x;    // $C74B
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank30.asm sub $C74C
// $C74C get_cursor_y
// (body @ $C751)

word get_cursor_y(void) {
    return cursor_y;    // $C754
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank30.asm sub $C755
// $C755 text_newline
// (body @ $C75A)

word text_newline(void) {
    cursor_x = margin_left;    // $C75D
    phi_ret_c773 = ((cursor_y + 2) <= 29);    // $C767
    if (phi_ret_c773) {    // $C767
    cursor_y = (cursor_y + 2);    // $C770
    phi_ret_c773 = cursor_y;    // $C770
    }
L_C773:
    return phi_ret_c773;    // $C773
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank30.asm sub $C774
// $C774 emit_ctrl_char
// (body @ $C779)

word emit_ctrl_char(word arg1) {
    switch (*(byte*)&arg1) {    // $C77C
    case 10:
    case 9:
    case 11:
    case 12:
    default:
L_C794:
        return text_newline();    // $C794
    case 13:
        phi_val_c798 = margin_left;    // $C795
L_C798:
        cursor_x = phi_val_c798;    // $C798
        goto L_C794;    // $C79B
    case 8:
        if (!((cursor_x >= 1))) goto L_C794;    // $C7A3
        phi_val_c798 = (cursor_x - 1);    // $C7AA
        goto L_C798;    // $C7AA
    case 7:
        drive_sound_f4ba(6);    // $C7AE
        goto L_C794;    // $C7B2
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank30.asm sub $C7B5
// $C7B5 render_text_2x
// (body @ $C7BA)

word render_text_2x(word arg1) {
    text_wide_flag = 0;    // $C7BB
    *(word*)(fp - 138) = (fp - 64);    // $C7C1
    *(word*)(fp - 142) = (fp - 128);    // $C7C7
    *(word*)(fp - 140) = (fp - 32);    // $C7CD
    *(word*)(fp - 144) = (fp - 96);    // $C7D3
    *(word*)(fp - 150) = 0;    // $C7D7
    *(word*)(fp - 148) = cursor_x;    // $C7DD
    *(byte*)(fp - 146) = (text_color << 6);    // $C7E5
L_C7E8:
    *(byte*)(fp - 145) = *(byte*)(arg1);    // $C7EA
    if (!(*(byte*)(arg1))) goto L_CB45;    // $C7ED
    if (!((!(((unsigned)*(byte*)(fp - 145) >= (unsigned)128)) || !(((unsigned)*(byte*)(fp - 145) <= (unsigned)159))))) goto L_C818;    // $C801
    if (!(((unsigned)*(byte*)(fp - 145) >= (unsigned)224))) goto L_C8E0;    // $C80B
    if (!(((unsigned)*(byte*)(fp - 145) <= (unsigned)252))) goto L_C8E0;    // $C815
L_C818:
    arg1 = (arg1 + 1);    // $C81A
    *(word*)(fp - 152) = ((*(byte*)(fp - 145) << 8) + *(byte*)(arg1));    // $C825
    *(word*)(fp - 156) = syscall_invoke_struct(4, 2);    // $C82E
    syscall_invoke_struct(3, 2, 241);    // $C836
    sub_C003(*(word*)(fp - 152), (fp - 136));    // $C841
    syscall_invoke_struct(3, 2, *(word*)(fp - 156));    // $C84A
    *(word*)(fp - 138) = (*(word*)(fp - 138) + 1);    // $C852
    *(byte*)((*(word*)(fp - 138) - 1)) = *(byte*)(fp - 136);    // $C85A
    *(word*)(fp - 138) = (*(word*)(fp - 138) + 1);    // $C85F
    *(byte*)((*(word*)(fp - 138) - 1)) = *(byte*)(fp - 134);    // $C867
    *(word*)(fp - 140) = (*(word*)(fp - 140) + 1);    // $C86C
    *(byte*)((*(word*)(fp - 140) - 1)) = *(byte*)(fp - 132);    // $C874
    *(word*)(fp - 140) = (*(word*)(fp - 140) + 1);    // $C879
    *(byte*)((*(word*)(fp - 140) - 1)) = *(byte*)(fp - 130);    // $C881
    *(word*)(fp - 142) = (*(word*)(fp - 142) + 1);    // $C886
    *(byte*)((*(word*)(fp - 142) - 1)) = (*(byte*)(fp - 135) + *(byte*)(fp - 146));    // $C894
    *(word*)(fp - 142) = (*(word*)(fp - 142) + 1);    // $C899
    *(byte*)((*(word*)(fp - 142) - 1)) = (*(byte*)(fp - 133) + *(byte*)(fp - 146));    // $C8A7
    *(word*)(fp - 144) = (*(word*)(fp - 144) + 1);    // $C8AC
    *(byte*)((*(word*)(fp - 144) - 1)) = (*(byte*)(fp - 131) + *(byte*)(fp - 146));    // $C8BA
    *(word*)(fp - 144) = (*(word*)(fp - 144) + 1);    // $C8BF
    *(byte*)((*(word*)(fp - 144) - 1)) = (*(byte*)(fp - 129) + *(byte*)(fp - 146));    // $C8CD
    cursor_x = (cursor_x + 2);    // $C8D4
    *(word*)(fp - 150) = (*(word*)(fp - 150) + 2);    // $C8DD
L_C8E0:
    if (!(((unsigned)*(byte*)(fp - 145) >= (unsigned)32))) goto L_C932;    // $C8E6
    if (!(((unsigned)*(byte*)(fp - 145) <= (unsigned)127))) goto L_C932;    // $C8EF
    *(word*)(fp - 140) = (*(word*)(fp - 140) + 1);    // $C8F6
    *(byte*)((*(word*)(fp - 140) - 1)) = (*(byte*)(fp - 145) + -32);    // $C900
    *(word*)(fp - 144) = (*(word*)(fp - 144) + 1);    // $C905
    *(byte*)((*(word*)(fp - 144) - 1)) = *(byte*)(fp - 146);    // $C90D
    *(word*)(fp - 138) = (*(word*)(fp - 138) + 1);    // $C912
    *(byte*)((*(word*)(fp - 138) - 1)) = 0;    // $C918
    *(word*)(fp - 142) = (*(word*)(fp - 142) + 1);    // $C91D
    *(byte*)((*(word*)(fp - 142) - 1)) = 0;    // $C923
    cursor_x = (cursor_x + 1);    // $C928
    *(word*)(fp - 150) = (*(word*)(fp - 150) + 1);    // $C92F
L_C932:
    if (!(((unsigned)*(byte*)(fp - 145) >= (unsigned)160))) goto L_C9F4;    // $C939
    if (!(((unsigned)*(byte*)(fp - 145) <= (unsigned)223))) goto L_C9F4;    // $C943
    if (!(((*(byte*)(fp - 145) == 222) || (*(byte*)(fp - 145) == 223)))) goto L_C96F;    // $C957
    *(byte*)((*(word*)(fp - 138) - 1)) = *(byte*)(fp - 145);    // $C962
    *(byte*)((*(word*)(fp - 142) - 1)) = *(byte*)(fp - 146);    // $C96B
    goto L_C9F4;    // $C96C
L_C96F:
    if (!((*(byte*)(fp - 145) == 162))) goto L_C9A8;    // $C976
    *(word*)(fp - 138) = (*(word*)(fp - 138) + 1);    // $C97D
    *(byte*)((*(word*)(fp - 138) - 1)) = *(byte*)(fp - 145);    // $C985
    *(word*)(fp - 142) = (*(word*)(fp - 142) + 1);    // $C98A
    *(byte*)((*(word*)(fp - 142) - 1)) = *(byte*)(fp - 146);    // $C992
    *(word*)(fp - 140) = (*(word*)(fp - 140) + 1);    // $C997
    *(byte*)((*(word*)(fp - 140) - 1)) = 0;    // $C99D
    *(word*)(fp - 144) = (*(word*)(fp - 144) + 1);    // $C9A2
    goto L_C9E2;    // $C9A5
L_C9A8:
    *(word*)(fp - 140) = (*(word*)(fp - 140) + 1);    // $C9AC
    if (!(text_wide_flag)) goto L_C9BF;    // $C9B4
    goto L_C9C2;    // $C9BC
L_C9BF:
L_C9C2:
    *(byte*)((*(word*)(fp - 140) - 1)) = *(byte*)(fp - 145);    // $C9C2
    *(word*)(fp - 144) = (*(word*)(fp - 144) + 1);    // $C9C7
    *(byte*)((*(word*)(fp - 144) - 1)) = *(byte*)(fp - 146);    // $C9CF
    *(word*)(fp - 138) = (*(word*)(fp - 138) + 1);    // $C9D4
    *(byte*)((*(word*)(fp - 138) - 1)) = 0;    // $C9DA
    *(word*)(fp - 142) = (*(word*)(fp - 142) + 1);    // $C9DF
L_C9E2:
    *(byte*)((*(word*)(fp - 142) - 1)) = 0;    // $C9E5
    cursor_x = (cursor_x + 1);    // $C9EA
    *(word*)(fp - 150) = (*(word*)(fp - 150) + 1);    // $C9F1
L_C9F4:
    if (!(((*(byte*)(fp - 145) == 10) || (((unsigned)*(word*)(fp - 150) > (unsigned)32) || ((unsigned)cursor_x > (unsigned)margin_right))))) goto L_CA88;    // $CA0C
    if (!(*(word*)(fp - 150))) goto L_CA4B;    // $CA12
    memmove((fp - 32), *(word*)(fp - 138), *(word*)(fp - 150));    // $CA1F
    memmove((fp - 96), *(word*)(fp - 142), *(word*)(fp - 150));    // $CA2D
L_CA4B:
    syscall_invoke_struct(8, *(word*)(fp - 148), cursor_y, *(word*)(fp - 150), 2, (fp - 64), (fp - 128), 255);    // $CA47
    cursor_x = margin_left;    // $CA4E
    *(word*)(fp - 148) = margin_left;    // $CA51
    dsel_ca69 = (*(byte*)(fp - 145) == 10);    // $CA69
    cursor_y = (dsel_ca69 ? (cursor_y + 1) : (cursor_y + 2));    // $CA69
    *(word*)(fp - 138) = (fp - 64);    // $CA6F
    *(word*)(fp - 142) = (fp - 128);    // $CA75
    *(word*)(fp - 140) = (fp - 32);    // $CA7B
    *(word*)(fp - 144) = (fp - 96);    // $CA81
    *(word*)(fp - 150) = 0;    // $CA85
L_CA88:
    if (!((*(byte*)(fp - 145) == 27))) goto L_CB16;    // $CA8E
    if (!(*(word*)(fp - 150))) goto L_CAEF;    // $CA94
    memmove((fp - 32), *(word*)(fp - 138), *(word*)(fp - 150));    // $CAA1
    memmove((fp - 96), *(word*)(fp - 142), *(word*)(fp - 150));    // $CAAF
    syscall_invoke_struct(8, *(word*)(fp - 148), cursor_y, *(word*)(fp - 150), 2, (fp - 64), (fp - 128), 255);    // $CAC9
    *(word*)(fp - 148) = cursor_x;    // $CAD0
    *(word*)(fp - 138) = (fp - 64);    // $CAD6
    *(word*)(fp - 142) = (fp - 128);    // $CADC
    *(word*)(fp - 140) = (fp - 32);    // $CAE2
    *(word*)(fp - 144) = (fp - 96);    // $CAE8
    *(word*)(fp - 150) = 0;    // $CAEC
L_CAEF:
    arg1 = (arg1 + 1);    // $CAF1
    switch (*(byte*)(arg1)) {    // $CAF4
        case 61: goto L_CB01;    // $CAF4
        case 84: goto L_CB1C;    // $CAF4
        default: goto L_CB34;    // $CAF4
    }    // $CAF4
L_CB01:
    arg1 = (arg1 + 1);    // $CB03
    cursor_y = (*(byte*)(arg1) + -32);    // $CB07
    arg1 = (arg1 + 1);    // $CB0C
    cursor_x = (*(byte*)(arg1) + -32);    // $CB10
    *(word*)(fp - 148) = (*(byte*)(arg1) + -32);    // $CB13
L_CB16:
    arg1 = (arg1 + 1);    // $CB18
    goto L_C7E8;    // $CB19
L_CB1C:
    syscall_invoke_struct(7, cursor_x, cursor_y, (30 - cursor_x), 2, 0, 0);    // $CB2D
    goto L_CB16;    // $CB31
L_CB34:
    arg1 = parse_text_ctrl(arg1);    // $CB39
    *(byte*)(fp - 146) = (text_color << 6);    // $CB3F
    goto L_CB16;    // $CB42
L_CB45:
    phi_ret_cb81 = *(word*)(fp - 150);    // $CB48
    if (!(phi_ret_cb81)) goto L_CB81;    // $CB48
    memmove((fp - 32), *(word*)(fp - 138), *(word*)(fp - 150));    // $CB55
    memmove((fp - 96), *(word*)(fp - 142), *(word*)(fp - 150));    // $CB63
    phi_ret_cb81 = syscall_invoke_struct(8, *(word*)(fp - 148), cursor_y, *(word*)(fp - 150), 2, (fp - 64), (fp - 128), 255);    // $CB7D
L_CB81:
    return phi_ret_cb81;    // $CB81
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank30.asm sub $CB82
// $CB82 draw_format_2x
// (body @ $CB87)

word draw_format_2x(word arg1, word arg2) {
    local11 = &arg2;    // $CB8A
    return format_string(arg1, local11, render_text_2x);    // $CB94
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank30.asm sub $CB95
// $CB95 draw_str2x_de1f
// (body @ $CB9A)

word draw_str2x_de1f(void) {
    return render_text_2x(0xDE1F);    // $CBA1
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank30.asm sub $CBA2
// $CBA2 poll_hook_stub
// (body @ $CBA7)

word poll_hook_stub(void) {
    return ?;    // $CBA7
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank30.asm sub $CBA8
// $CBA8 get_flag_79ca
// (body @ $CBAD)

word get_flag_79ca(void) {
    if (map_focus) {    // $CBB0
    }
L_CBB3:
    return map_focus;    // $CBB3
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank30.asm sub $CBB4
// $CBB4 wait_input_timeout
// (body @ $CBB9)

word wait_input_timeout(word arg1) {
L_CBB9:
    arg1 = (arg1 - 1);    // $CBBB
    if (!((arg1 + 1))) goto L_CBC8;    // $CBBD
    if (!(input_pending())) goto L_CBB9;    // $CBC3
    return 1;    // $CBC7
L_CBC8:
    return 0;    // $CBC9
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank30.asm sub $CBCA
// $CBCA blink_wait_input
// (body @ $CBCF)

word blink_wait_input(void) {
    do {    // $CBCF
        get_flag_79ca();    // $CBCF
        poll_hook_stub();    // $CBD2
        if (blink_callback) {    // $CBD8
        }
L_CBDF:
        (*(blink_callback))();    // $CBDE
        wait_input_timeout(200);    // $CBE2
        get_flag_79ca();    // $CBE6
        poll_hook_stub();    // $CBE9
        if (blink_callback) {    // $CBEF
        }
L_CBF6:
        (*(blink_callback))();    // $CBF5
    } while (!(wait_input_timeout(200)));    // $CBFD
    return read_input();    // $CC03
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank30.asm sub $CC07
// $CC07 input_hook_stub
// (body @ $CC0C)

word input_hook_stub(void) {
    return ?;    // $CC0C
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank30.asm sub $CC0D
// $CC0D read_input_repeat
// (body @ $CC12)

word read_input_repeat(word arg1, word arg2) {
    if ((input_repeat_mode == 1)) {    // $CC17
    if (input_repeat_active) goto L_CC3A;    // $CC1D
L_CC20:
    arg1 = (arg1 - 1);    // $CC22
    if (!((arg1 + 1))) goto L_CC3A;    // $CC24
    if ((syscall_invoke_struct(15, 0) != arg2)) goto L_CC3A;    // $CC2F
    syscall_invoke_struct(14);    // $CC33
    goto L_CC20;    // $CC37
    }
L_CC3A:
    if ((input_repeat_mode == 1)) {    // $CC3F
    input_repeat_active = 1;    // $CC43
    }
L_CC46:
    return syscall_invoke_struct(15, 0);    // $CC4C
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank30.asm sub $CC4D
// $CC4D format_num_padded
// (body @ $CC52)

word format_num_padded(word arg1, word arg2, word arg3) {
    local10 = 1;    // $CC53
    phi_val_cc5f = 1;    // $CC55
    while (((unsigned)local11 < (unsigned)arg3)) {    // $CC5F
        local10 = (local10 * 10);    // $CC5C
        phi_val_cc5f = (local11 + 1);    // $CC5E
        local11 = phi_val_cc5f;    // $CC5F
    }
    phi_val_cc81 = 0;    // $CC67
    while (((unsigned)local11 < (unsigned)arg3)) {    // $CC81
        arg1 = (arg1 + 1);    // $CC6C
        *(byte*)((arg1 - 1)) = (((unsigned)arg2 / (unsigned)local10) + 48);    // $CC74
        arg2 = ((unsigned)arg2 % (unsigned)local10);    // $CC79
        local10 = ((unsigned)local10 / (unsigned)10);    // $CC7E
        phi_val_cc81 = (local11 + 1);    // $CC80
        local11 = phi_val_cc81;    // $CC81
    }
    return ((unsigned)local11 < (unsigned)arg3);    // $CC88
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank30.asm sub $CC89
// $CC89 input_number
// (body @ $CC8E)

word input_number(word arg1, word arg2) {
    if ((!(((unsigned)arg2 >= (unsigned)arg1)))) return 0;    // $CC91
    save_cursor_swap();    // $CC96
    local9 = cursor_x;    // $CC9C
    local11 = arg2;    // $CC9E
    local10 = 0;    // $CCA0
L_CCA1:
    local10 = (local10 + 1);    // $CCA3
    local11 = ((unsigned)local11 / (unsigned)10);    // $CCA8
    if (local11) goto L_CCA1;    // $CCA9
    local8 = 0;    // $CCAD
    local11 = 0;    // $CCAE
L_CCAF:
    sub_DD5C(&local5, 6, 48);    // $CCB6
    *(byte*)((local10 + &local5)) = 0;    // $CCC3
    set_cursor_xy(local9, cursor_y);    // $CCC8
    render_text(&local5);    // $CCD0
    input_repeat_active = 0;    // $CCD5
    input_repeat_mode = 0;    // $CCD8
    local4 = 0;    // $CCDB
L_CCDC:
    syscall_invoke_struct(9, 0, ((local9 + local8) << 3), (((cursor_y + 1) << 3) - 1), 0, 226);    // $CCF0
    wait_frames(3);    // $CCF5
    local4 = read_input_repeat(10, local4);    // $CCFF
    switch (local4) {    // $CD00
        case 0: goto L_CD21;    // $CD00
        case 1: goto L_CD2B;    // $CD00
        case 2: goto L_CD51;    // $CD00
        case 16: goto L_CD57;    // $CD00
        case 32: goto L_CD94;    // $CD00
        case 64: goto L_CDC0;    // $CD00
        case 128: goto L_CDDD;    // $CD00
        default: goto L_CCDC;    // $CD00
    }    // $CD00
L_CD21:
    input_repeat_active = 0;    // $CD22
    input_repeat_mode = 0;    // $CD25
    goto L_CCDC;    // $CD28
L_CD2B:
    local11 = atoi(&local5);    // $CD33
    if (((unsigned)local11 < (unsigned)arg1)) goto L_CCAF;    // $CD37
    if (((unsigned)local11 > (unsigned)arg2)) goto L_CCAF;    // $CD3D
L_CD40:
    syscall_invoke_struct(9, 0, 0, 248, 0, 0);    // $CD48
    restore_cursor_swap();    // $CD4C
    return local11;    // $CD50
L_CD51:
    local11 = -1;    // $CD53
    goto L_CD40;    // $CD54
L_CD57:
    input_repeat_mode = 1;    // $CD58
    if ((*(byte*)((local8 + &local5)) == 57)) {    // $CD66
    } else {
    }
L_CD80:
    *(byte*)((local8 + &local5)) = (*(byte*)((local8 + &local5)) + 1);    // $CD80
L_CD81:
    set_cursor_xy(local9, cursor_y);    // $CD85
    render_text(&local5);    // $CD8D
    goto L_CCDC;    // $CD91
L_CD94:
    input_repeat_mode = 1;    // $CD95
    if (!((*(byte*)((local8 + &local5)) == 48))) goto L_CDB3;    // $CDA3
    goto L_CD80;    // $CDB0
L_CDB3:
    goto L_CD80;    // $CDBD
L_CDC0:
    input_repeat_mode = 1;    // $CDC1
    if (!(((unsigned)local8 > (unsigned)0))) goto L_CDD0;    // $CDC7
    phi_val_cdcc = (local8 - 1);    // $CDCB
L_CDCC:
    local8 = phi_val_cdcc;    // $CDCC
    goto L_CCDC;    // $CDCD
L_CDD0:
L_CDD2:
    format_num_padded(&local5, arg2, local10);    // $CDD6
    goto L_CD81;    // $CDDA
L_CDDD:
    input_repeat_mode = 1;    // $CDDE
    if (!(((unsigned)local8 < (unsigned)(local10 - 1)))) goto L_CDEF;    // $CDE7
    phi_val_cdcc = (local8 + 1);    // $CDEC
    goto L_CDCC;    // $CDEC
L_CDEF:
    goto L_CDD2;    // $CDF1
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank30.asm sub $CDF4
// $CDF4 prompt_number
// (body @ $CDF9)

word prompt_number(word arg1, word arg2, word arg3) {
    draw_titled_de64(0xDE24, arg1, arg2, arg3);    // $CDFF
    return input_number(arg2, arg3);    // $CE09
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank30.asm sub $CE0A
// $CE0A prompt_number_min1
// (body @ $CE0F)

word prompt_number_min1(word arg1, word arg2) {
    return prompt_number(arg1, 1, arg2);    // $CE16
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank30.asm sub $CE17
// $CE17 yes_no_input
// (body @ $CE1C)

word yes_no_input(void) {
L_CE39:
    syscall_invoke_struct(25, 1, ((((cursor_y << 3) - 1) << 8) + (cursor_x << 3)), 224, 0, 0);    // $CE35
    switch (syscall_invoke_struct(15, 0)) {    // $CE3F
        case 64: goto L_CE56;    // $CE3F
        case 128: goto L_CE52;    // $CE3F
        default: goto L_CE39;    // $CE3F
    }    // $CE3F
L_CE4C:
    phi_push_ce5f = 0xDE2F;    // $CE4F
    goto L_CE5F;    // $CE4F
L_CE52:
    phi_val_ce57 = 0;    // $CE53
    goto L_CE57;    // $CE53
L_CE56:
    phi_val_ce57 = 1;    // $CE56
L_CE57:
    local11 = phi_val_ce57;    // $CE57
    if (local11) goto L_CE4C;    // $CE59
    phi_push_ce5f = 0xDE31;    // $CE5C
L_CE5F:
    render_text(phi_push_ce5f);    // $CE60
    syscall_invoke_struct(25, 0, 0, 0, 0, 0);    // $CE6B
    return local11;    // $CE70
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank30.asm sub $CE71
// $CE71 confirm_dialog
// (body @ $CE76)

word confirm_dialog(void) {
    draw_label_de6c(0xDE33);    // $CE79
    save_cursor_swap();    // $CE7D
    local11 = yes_no_input();    // $CE83
    restore_cursor_swap();    // $CE84
    return local11;    // $CE88
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank30.asm sub $CE89
// $CE89 confirm_dialog_de3a
// (body @ $CE8E)

word confirm_dialog_de3a(void) {
    draw_label_de6c(msg_is_this_all_right);    // $CE91
    return confirm_dialog();    // $CE98
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank30.asm sub $CE99
// $CE99 save_cursor_swap
// (body @ $CE9E)

word save_cursor_swap(void) {
    temp_cursor_x = cursor_x;    // $CEA1
    temp_cursor_y = cursor_y;    // $CEA7
    cursor_x = saved_cursor_x;    // $CEAD
    cursor_y = saved_cursor_y;    // $CEB3
    return saved_cursor_y;    // $CEB6
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank30.asm sub $CEB7
// $CEB7 restore_cursor_swap
// (body @ $CEBC)

word restore_cursor_swap(void) {
    saved_cursor_x = cursor_x;    // $CEBF
    saved_cursor_y = cursor_y;    // $CEC5
    cursor_x = temp_cursor_x;    // $CECB
    cursor_y = temp_cursor_y;    // $CED1
    return temp_cursor_y;    // $CED4
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank30.asm sub $CED5
// $CED5 msgbox_de4c
// (body @ $CEDA)

word msgbox_de4c(void) {
    save_cursor_swap();    // $CEDA
    syscall_invoke_struct(7, 2, 21, 28, 2, 0, 0);    // $CEE6
    render_text(0xDE4C);    // $CEED
    return restore_cursor_swap();    // $CEF4
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank30.asm sub $CEF5
// $CEF5 msgbox_de54
// (body @ $CEFA)

word msgbox_de54(void) {
    save_cursor_swap();    // $CEFA
    syscall_invoke_struct(7, 2, 23, 28, 4, 0, 0);    // $CF06
    render_text(0xDE54);    // $CF0D
    return restore_cursor_swap();    // $CF14
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank30.asm sub $CF15
// $CF15 msgbox_de5c
// (body @ $CF1A)

word msgbox_de5c(void) {
    save_cursor_swap();    // $CF1A
    syscall_invoke_struct(7, 2, 21, 28, 6, 0, 0);    // $CF26
    render_text(0xDE5C);    // $CF2D
    return restore_cursor_swap();    // $CF34
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank30.asm sub $CF35
// $CF35 draw_titled_de64
// (body @ $CF3A)

word draw_titled_de64(word arg1, word arg2) {
    save_cursor_swap();    // $CF3A
    render_text(0xDE64);    // $CF40
    local11 = &arg2;    // $CF47
    format_string(arg1, local11, render_text);    // $CF4D
    return restore_cursor_swap();    // $CF54
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank30.asm sub $CF55
// $CF55 draw_titled_de68
// (body @ $CF5A)

word draw_titled_de68(word arg1, word arg2) {
    save_cursor_swap();    // $CF5A
    render_text(0xDE68);    // $CF60
    local11 = &arg2;    // $CF67
    format_string(arg1, local11, render_text);    // $CF6D
    return restore_cursor_swap();    // $CF74
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank30.asm sub $CF75
// $CF75 draw_labeled_de6c
// (body @ $CF7A)

word draw_labeled_de6c(word arg1, word arg2) {
    save_cursor_swap();    // $CF7A
    (*(arg2))(0xDE6C);    // $CF81
    (*(arg2))(arg1);    // $CF85
    return restore_cursor_swap();    // $CF8A
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank30.asm sub $CF8B
// $CF8B draw_label_de6c
// (body @ $CF90)

word draw_label_de6c(word arg1) {
    return draw_labeled_de6c(arg1, render_text);    // $CF98
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank30.asm sub $CF99
// $CF99 draw_label_de6c_2
// (body @ $CF9E)

word draw_label_de6c_2(word arg1) {
    return draw_labeled_de6c(arg1, render_text);    // $CFA6
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank30.asm sub $CFA7
// $CFA7 at_saved_cursor
// (body @ $CFAC)

word at_saved_cursor(word arg1, word arg2) {
    save_cursor_swap();    // $CFAC
    set_cursor_xy(arg1, arg2);    // $CFB1
    return restore_cursor_swap();    // $CFB8
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank30.asm sub $CFB9
// $CFB9 clear_status_line
// (body @ $CFBE)

word clear_status_line(void) {
    return syscall_invoke_struct(7, 2, 3, 28, 17, 0, 0);    // $CFCB
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank30.asm sub $CFCC
// $CFCC refresh_text_window
// (body @ $CFD1)

word refresh_text_window(void) {
    sub_DD7F();    // $CFD1
    return sub_DDA6();    // $CFD7
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank30.asm sub $CFD8
// $CFD8 load_prefecture_name
// (body @ $CFDD)

word load_prefecture_name(word arg1) {
    memcpy_banked(1, 251, ((((unsigned)(arg1 - 0x733A) / (unsigned)24) * 27) + 0x97EC), 0x798F, 11);    // $CFF5
    return 0x798F;    // $CFFC
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank30.asm sub $CFFD
// $CFFD subordinate_field3
// (body @ $D002)

word subordinate_field3(word arg1) {
    if (!(!(arg1->subordinate))) return *(byte*)((arg1->subordinate + 3));    // $D006
    return 255;    // $D013
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank30.asm sub $D014
// $D014 list_count
// (body @ $D019)

word list_count(word arg1) {
    local11 = *(word*)(arg1);    // $D01B
    *(byte*)(fp - 3) = 0;    // $D01D
    while (local11) {    // $D02D
        *(byte*)(fp - 3) = (*(byte*)(fp - 3) + 1);    // $D027
        local11 = *(word*)(local11);    // $D02C
    }
    return *(byte*)(fp - 3);    // $D034
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank30.asm sub $D035
// $D035 list_sum_field16
// (body @ $D03A)

word list_sum_field16(word arg1) {
    local11 = *(word*)(arg1);    // $D03C
    local10 = 0;    // $D03E
    while (local11) {    // $D04D
        local10 = (local10 + *(byte*)((local11 + 16)));    // $D049
        local11 = *(word*)(local11);    // $D04C
    }
    return local10;    // $D052
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank30.asm sub $D053
// $D053 officers_same_sub3
// (body @ $D058)

word officers_same_sub3(word arg1, word arg2) {
    return (subordinate_field3(arg1) == subordinate_field3(arg2));    // $D065
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank30.asm sub $D066
// $D066 sub_is_type3
// (body @ $D06B)

word sub_is_type3(word arg1) {
    if (!(arg1->subordinate)) return 0;    // $D06F
    return ((*(byte*)((arg1->subordinate + 17)) & 63) == 3);    // $D080
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank30.asm sub $D081
// $D081 sub_matches_player
// (body @ $D086)

word sub_matches_player(word arg1) {
    if (!(arg1->subordinate)) return 0;    // $D08A
    local11 = 0;    // $D090
    do {    // $D091
        if ((!((player_slots[local11] != *(byte*)((arg1->subordinate + 3)))))) return 1;    // $D0A0
        local11 = (local11 + 1);    // $D0A7
    } while (((unsigned)local11 < (unsigned)7));    // $D0AB
    return 0;    // $D0AF
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank30.asm sub $D0B0
// $D0B0 count_list_next2
// (body @ $D0B5)

word count_list_next2(word arg1) {
    local10 = 0;    // $D0B6
    phi_val_d0b9 = (arg1 + 2);    // $D0B8
L_D0B9:
    local11 = *(word*)(phi_val_d0b9);    // $D0BA
    if (!(local11)) return local10;    // $D0BC
    local10 = (local10 + 1);    // $D0C3
    phi_val_d0b9 = local11;    // $D0C5
    goto L_D0B9;    // $D0C5
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank30.asm sub $D0C8
// $D0C8 record_list_has
// (body @ $D0CD)

word record_list_has(word arg1, word arg2) {
    memcpy_banked(1, 251, ((((unsigned)(arg1 - 0x733A) / (unsigned)24) * 27) + 0x97FE), &local7, 8);    // $D0E6
    phi_val_d0ed = &local7;    // $D0EA
L_D0ED:
    local11 = phi_val_d0ed;    // $D0ED
    if ((*(byte*)(local11) == 255)) return 0;    // $D0F4
    if ((!((*(byte*)(local11) != ((unsigned)(arg2 - 0x733A) / (unsigned)24))))) return 1;    // $D106
    phi_val_d0ed = (local11 + 1);    // $D10D
    goto L_D0ED;    // $D10D
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank30.asm sub $D110
// $D110 get_scenario
// (body @ $D115)

word get_scenario(void) {
    switch (((unsigned)scenario / (unsigned)3)) {    // $D11A
    case 1:
        return 0;    // $D12C
    case 2:
        return 1;    // $D12E
    case 3:
        return 2;    // $D130
    default:
        return 3;    // $D132
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank30.asm sub $D134
// $D134 draw_prefecture_tiles
// (body @ $D139)

word draw_prefecture_tiles(word arg1, word arg2, word arg3, word arg4) {
    return syscall_invoke_struct(8, arg1, arg2, 5, 2, ((((unsigned)(arg4 - 0x733A) / (unsigned)24) * 10) + 0xA2E8), ((arg3 * 20) + 0xA004), 248);    // $D15D
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank30.asm sub $D15E
// $D15E get_char_stat
// (body @ $D163)

word get_char_stat(word arg1, word arg2) {
    *(word*)(fp - 3) = ((((unsigned)(arg1 - 0x6005) / (unsigned)18) * 24) + 0x8004);    // $D172
    memcpy_banked(1, 251, ((*(word*)(fp - 3) + arg2) + 20), (fp - 1), 1);    // $D184
    return *(byte*)(fp - 1);    // $D18B
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank30.asm sub $D18C
// $D18C get_char_field23
// (body @ $D191)

word get_char_field23(word arg1) {
    *(word*)(fp - 3) = ((((unsigned)(arg1 - 0x6005) / (unsigned)18) * 24) + 0x8004);    // $D1A0
    memcpy_banked(1, 251, (*(word*)(fp - 3) + 23), (fp - 1), 1);    // $D1B0
    return *(byte*)(fp - 1);    // $D1B7
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank30.asm sub $D1B8
// $D1B8 load_char_record
// (body @ $D1BD)

word load_char_record(word arg1) {
    memcpy_banked(1, 251, ((((unsigned)(arg1 - 0x6005) / (unsigned)18) * 24) + 0x8004), 0x79D6, 16);    // $D1D6
    return 0x79D6;    // $D1DD
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank30.asm sub $D1DE
// $D1DE char_record_ptr20
// (body @ $D1E3)

word char_record_ptr20(word arg1) {
    local11 = ((((unsigned)(arg1 - 0x6005) / (unsigned)18) * 24) + 0x8004);    // $D1F2
    return (local11 + 20);    // $D1F6
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank30.asm sub $D1F7
// $D1F7 list_walk_77ed
// (body @ $D1FC)

word list_walk_77ed(word arg1) {
    if (!(*(byte*)&arg1)) return 0x77ED;    // $D1FF
    phi_val_d20e = 0x77ED;    // $D209
    while (*(word*)(local11)) {    // $D20E
        phi_val_d20e = (local11 + 7);    // $D20D
        local11 = phi_val_d20e;    // $D20E
    }
    local11 = (local11 + 7);    // $D216
    return local11;    // $D217
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank30.asm sub $D218
// $D218 set_officer_type
// (body @ $D21D)

word set_officer_type(word arg1, word arg2) {
    *(byte*)((arg1 + 17)) = (*(byte*)((arg1 + 17)) & 192);    // $D227
    *(byte*)((arg1 + 17)) = (*(byte*)((arg1 + 17)) | *(byte*)&arg2);    // $D232
    return *(byte*)((arg1 + 17));    // $D233
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank30.asm sub $D234
// $D234 max_char_stat3
// (body @ $D239)

word max_char_stat3(word arg1) {
    memcpy_banked(1, 251, ((((unsigned)(arg1 - 0x6005) / (unsigned)18) * 24) + 0x8018), &local8, 3);    // $D252
    local10 = &local8;    // $D259
    *(byte*)(fp - 5) = *(byte*)(local10);    // $D25C
    local11 = 3;    // $D260
    do {    // $D261
        if (((unsigned)*(byte*)(fp - 5) < (unsigned)*(byte*)(local10))) {    // $D269
        *(byte*)(fp - 5) = *(byte*)(local10);    // $D26E
        }
L_D271:
        local10 = (local10 + 1);    // $D273
        local11 = (local11 - 1);    // $D276
    } while (local11);    // $D278
    return *(byte*)(fp - 5);    // $D27E
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank30.asm sub $D27F
// $D27F sub_matches_player2
// (body @ $D284)

word sub_matches_player2(word arg1) {
    local11 = 0x7231;    // $D287
    local10 = 7;    // $D289
    do {    // $D28A
        local11 = (local11 + 1);    // $D290
        if ((!((*(byte*)((local11 - 1)) != *(byte*)((arg1 + 3)))))) return 1;    // $D295
        local10 = (local10 - 1);    // $D29C
    } while (local10);    // $D29E
    return 0;    // $D2A2
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank30.asm sub $D2A3
// $D2A3 count_officers_in_city
// (body @ $D2A8)

word count_officers_in_city(word arg1) {
    if (((*(byte*)((arg1 + 17)) & 63) != 3)) return 0;    // $D2B1
    local11 = 0x733A;    // $D2B9
    local9 = 0;    // $D2BB
    local10 = 49;    // $D2BE
    do {    // $D2BF
        if (*(word*)((local11 + 22))) {    // $D2C3
        if ((*(byte*)((*(word*)((local11 + 22)) + 3)) == ((unsigned)(arg1 - 0x6005) / (unsigned)18))) {    // $D2D7
        local9 = (local9 + 1);    // $D2DC
        }
        }
L_D2DD:
        local11 = (local11 + 24);    // $D2E0
        local10 = (local10 - 1);    // $D2E3
    } while (local10);    // $D2E5
    return local9;    // $D2E9
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank30.asm sub $D2EA
// $D2EA officer_next4
// (body @ $D2EF)

word officer_next4(word arg1) {
    return arg1->next4;    // $D2F2
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank30.asm sub $D2F3
// $D2F3 officer_next2
// (body @ $D2F8)

word officer_next2(word arg1) {
    return arg1->next2;    // $D2FB
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank30.asm sub $D2FC
// $D2FC deref_word
// (body @ $D301)

word deref_word(word arg1) {
    return *(word*)(arg1);    // $D303
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank30.asm sub $D304
// $D304 is_officer_free
// (body @ $D309)

word is_officer_free(word arg1) {
    if (!(arg1)) return 0;    // $D30A
    if (((*(byte*)((arg1 + 17)) & 63) == 3)) goto L_D329;    // $D318
    if ((*(byte*)((arg1 + 17)) & 63)) {    // $D322
    phi_ret_d32a = 0;    // $D326
    } else {
    phi_ret_d32a = 1;    // $D329
    }
L_D32A:
    return phi_ret_d32a;    // $D32A
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank30.asm sub $D32B
// $D32B sum_char_stat3
// (body @ $D330)

word sum_char_stat3(word arg1) {
    if (!(arg1)) return 0;    // $D331
    local10 = 0;    // $D337
    memcpy_banked(1, 251, ((((unsigned)(arg1 - 0x6005) / (unsigned)18) * 24) + 0x8018), (fp - 7), 3);    // $D351
    local11 = 0;    // $D356
    do {    // $D357
        local10 = (local10 + *(byte*)((local11 + (fp - 7))));    // $D362
        local11 = (local11 + 1);    // $D365
    } while (((unsigned)local11 < (unsigned)3));    // $D369
    return local10;    // $D36D
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank30.asm sub $D36E
// $D36E sort_officers
// (body @ $D373)

word sort_officers(word arg1, word arg2) {
    local5 = 0;    // $D374
    local11 = arg1;    // $D376
    local10 = arg1;    // $D377
    if (!(arg2)) return arg2;    // $D379
    phi_val_d39f = 0;    // $D37E
    goto L_D39F;    // $D37E
L_D381:
    if (is_officer_free(*(word*)(local10))) {    // $D388
    local5 = 1;    // $D38C
    local9 = *(word*)(local11);    // $D38F
    *(word*)(local11) = *(word*)(local10);    // $D393
    *(word*)(local10) = local9;    // $D396
    local11 = (local11 + 2);    // $D399
    }
L_D39A:
    local10 = (local10 + 2);    // $D39C
    phi_val_d39f = (local8 + 1);    // $D39E
L_D39F:
    local8 = phi_val_d39f;    // $D39F
    if (((unsigned)local8 < (unsigned)arg2)) goto L_D381;    // $D3A3
    if (local5) {    // $D3A7
L_D3AA:
    if (!(is_officer_free(*(word*)(arg1)))) goto L_D3BD;    // $D3B1
    arg1 = (arg1 + 2);    // $D3B6
    arg2 = (arg2 - 1);    // $D3B9
    goto L_D3AA;    // $D3BA
    }
L_D3BD:
    local8 = 0;    // $D3BE
    local11 = arg1;    // $D3C0
    goto L_D3DB;    // $D3C1
L_D3C4:
    *(word*)(((local8 << 1) + (fp - 84))) = sum_char_stat3(*(word*)(local11));    // $D3D4
    local11 = (local11 + 2);    // $D3D7
    local8 = (local8 + 1);    // $D3DA
L_D3DB:
    if (((unsigned)local8 < (unsigned)arg2)) goto L_D3C4;    // $D3DE
    phi_val_d453 = 0;    // $D3E2
    goto L_D453;    // $D3E2
L_D3E5:
    local11 = arg1;    // $D3E6
    local10 = arg1;    // $D3E7
    local10 = (local10 + 2);    // $D3EA
    local7 = (arg2 - local8);    // $D3EE
    local6 = 0;    // $D3F0
    goto L_D44D;    // $D3F1
L_D3F4:
    if (!(*(word*)(local10))) goto L_D451;    // $D3F6
    *(word*)(fp - 86) = *(word*)(((local6 << 1) + (fp - 84)));    // $D40D
    if (((unsigned)*(word*)(((local6 << 1) + (fp - 84))) < (unsigned)*(word*)((((local6 + 1) << 1) + (fp - 84))))) {    // $D411
    *(word*)(((local6 << 1) + (fp - 84))) = *(word*)((((local6 + 1) << 1) + (fp - 84)));    // $D427
    *(word*)((((local6 + 1) << 1) + (fp - 84))) = *(word*)(fp - 86);    // $D434
    local9 = *(word*)(local10);    // $D437
    *(word*)(local10) = *(word*)(local11);    // $D43B
    *(word*)(local11) = local9;    // $D43E
    }
L_D43F:
    local11 = (local11 + 2);    // $D441
    local10 = (local10 + 2);    // $D444
    local7 = (local7 - 1);    // $D447
    local6 = (local6 + 1);    // $D44B
L_D44D:
    if (local7) goto L_D3F4;    // $D44E
L_D451:
    phi_val_d453 = (local8 + 1);    // $D452
L_D453:
    local8 = phi_val_d453;    // $D453
    if (((unsigned)local8 < (unsigned)arg2)) goto L_D3E5;    // $D457
    return ((unsigned)local8 < (unsigned)arg2);    // $D45A
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank30.asm sub $D45B
// $D45B build_officer_list
// (body @ $D460)

word build_officer_list(word arg1, word arg2, word arg3) {
    local10 = 0;    // $D461
    local9 = arg2;    // $D463
    phi_val_d486 = (*(arg3))(arg1);    // $D468
    goto L_D486;    // $D468
L_D46B:
    *(word*)(arg2) = 0;    // $D46D
    sort_officers(local9, local10);    // $D470
    return local10;    // $D475
L_D476:
    if (!(flag_recruit())) goto L_D493;    // $D479
    if (is_recruitable(local11)) goto L_D493;    // $D481
L_D484:
    phi_val_d486 = *(word*)(local11);    // $D485
L_D486:
    local11 = phi_val_d486;    // $D486
    if (!(local11)) goto L_D46B;    // $D488
    if ((arg3 == officer_next4)) goto L_D476;    // $D490
L_D493:
    *(word*)(arg2) = local11;    // $D495
    local10 = (local10 + 1);    // $D498
    arg2 = (arg2 + 2);    // $D49B
    goto L_D484;    // $D49C
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank30.asm sub $D49F
// $D49F best_stat_index
// (body @ $D4A4)

word best_stat_index(word arg1) {
    *(byte*)(fp - 5) = max_char_stat3(arg1);    // $D4A9
    memcpy_banked(1, 251, ((((unsigned)(arg1 - 0x6005) / (unsigned)18) * 24) + 0x8018), &local8, 3);    // $D4C5
    local11 = &local8;    // $D4CC
    phi_val_d4d6 = 0;    // $D4CE
    while ((*(byte*)(fp - 5) != *(byte*)(local11))) {    // $D4D6
        local11 = (local11 + 1);    // $D4D3
        phi_val_d4d6 = (local10 + 1);    // $D4D5
        local10 = phi_val_d4d6;    // $D4D6
    }
    return local10;    // $D4E3
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank30.asm sub $D4E4
// $D4E4 get_char_field16
// (body @ $D4E9)

word get_char_field16(word arg1) {
    memcpy_banked(1, 251, ((((unsigned)(arg1 - 0x6005) / (unsigned)18) * 24) + 0x8016), (fp - 1), 1);    // $D502
    return *(byte*)(fp - 1);    // $D509
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank30.asm sub $D50A
// $D50A draw_char_tiles
// (body @ $D50F)

word draw_char_tiles(word arg1, word arg2, word arg3, word arg4) {
    return syscall_invoke_struct(8, arg1, arg2, 9, 2, ((((unsigned)(arg4 - 0x6005) / (unsigned)18) * 18) + 0xA4D2), ((arg3 * 20) + 0xA004), 248);    // $D534
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank30.asm sub $D535
// $D535 draw_officer_icon
// (body @ $D53A)

word draw_officer_icon(word arg1, word arg2, word arg3, word arg4) {
    *(byte*)(fp - 1) = (*(byte*)((arg4 + 17)) & 63);    // $D541
    local10 = ((*(byte*)((arg4 + 4)) * 24) + 0x733A);    // $D54E
    if ((*(byte*)(fp - 1) == 33)) {    // $D555
    if (!((!(*(word*)((local10 + 22))) || (*(byte*)(((*(byte*)((*(word*)((local10 + 22)) + 3)) * 18) + 0x6016)) & 63)))) goto L_D57C;    // $D570
    *(byte*)(fp - 1) = 0;    // $D574
    } else {
    if (!((*(byte*)(fp - 1) & 16))) goto L_D5A2;    // $D582
    *(byte*)&local11 = 22;    // $D587
    goto L_D597;    // $D58D
L_D590:
    *(byte*)&local11 = 8;    // $D591
L_D597:
    *(byte*)(fp - 1) = (*(byte*)(fp - 1) & 223);    // $D59C
    goto L_D5DB;    // $D59F
L_D5A2:
    if ((*(byte*)(fp - 1) & 32)) goto L_D590;    // $D5A8
    *(byte*)&local11 = 0;    // $D5AC
    if (!(((*(byte*)(fp - 1) == 6) || (*(byte*)(fp - 1) == 7)))) goto L_D5DB;    // $D5BC
    if ((*(byte*)(((((unsigned)(arg4 - 0x6005) / (unsigned)18) * 24) + 0x8017)) & 128)) goto L_D5DB;    // $D5D3
    }
L_D5D8:
    *(byte*)&local11 = 24;    // $D5D8
L_D5DB:
    return syscall_invoke_struct(8, arg1, arg2, 10, 2, (((*(byte*)(fp - 1) + *(byte*)&local11) * 20) + 0xA054), ((arg3 * 20) + 0xA004), 248);    // $D601
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank30.asm sub $D602
// $D602 load_palette
// (body @ $D607)

word load_palette(word arg1) {
    local11 = 0;    // $D608
    do {    // $D609
        palette_buf[local11] = *(byte*)(arg1);    // $D611
        arg1 = (arg1 + 1);    // $D614
        syscall_invoke_struct(10, local11, *(byte*)((arg1 - 1)));    // $D61A
        local11 = (local11 + 1);    // $D620
    } while ((local11 < 32));    // $D625
    return (local11 < 32);    // $D628
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank30.asm sub $D629
// $D629 clear_nametable
// (body @ $D62E)

word clear_nametable(void) {
    return syscall_invoke_struct(6, 0, 0, 0);    // $D636
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank30.asm sub $D637
// $D637 wait_frames
// (body @ $D63C)

word wait_frames(word arg1) {
    while ((arg1 + 1)) {    // $D644
        syscall_invoke_struct(14);    // $D640
        arg1 = (arg1 - 1);    // $D646
    }
    return (arg1 + 1);    // $D64B
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank30.asm sub $D64C
// $D64C wait_frames_x9
// (body @ $D651)

word wait_frames_x9(word arg1) {
    return wait_frames((arg1 * 9));    // $D659
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank30.asm sub $D65A
// $D65A delay_abortable
// (body @ $D65F)

word delay_abortable(word arg1) {
    phi_val_d674 = (delay_unit * arg1);    // $D664
    while (((unsigned)local11 > (unsigned)0)) {    // $D674
        if (input_pending()) break;    // $D66A
        wait_frames_x9(2);    // $D66E
        phi_val_d674 = (local11 - 1);    // $D673
        local11 = phi_val_d674;    // $D674
    }
L_D67B:
    return ((unsigned)local11 > (unsigned)0);    // $D67B
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank30.asm sub $D67C
// $D67C fade_in
// (body @ $D681)

word fade_in(void) {
    local11 = 0;    // $D682
    do {    // $D683
        syscall_invoke_struct(10, local11, (palette_buf[local11] & 15));    // $D68E
        local11 = (local11 + 1);    // $D694
    } while ((local11 < 32));    // $D699
    local11 = 0;    // $D69D
    do {    // $D69E
        syscall_invoke_struct(10, local11, (palette_buf[local11] & 31));    // $D6AA
        local11 = (local11 + 1);    // $D6B0
    } while ((local11 < 32));    // $D6B5
    local11 = 0;    // $D6B9
    do {    // $D6BA
        syscall_invoke_struct(10, local11, (palette_buf[local11] & 47));    // $D6C6
        local11 = (local11 + 1);    // $D6CC
    } while ((local11 < 32));    // $D6D1
    local11 = 0;    // $D6D5
    do {    // $D6D6
        syscall_invoke_struct(10, local11, palette_buf[local11]);    // $D6DF
        local11 = (local11 + 1);    // $D6E5
    } while ((local11 < 32));    // $D6EA
    palette_loaded = 1;    // $D6EE
    return 1;    // $D6F1
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank30.asm sub $D6F2
// $D6F2 fade_out
// (body @ $D6F7)

word fade_out(void) {
    local11 = 0;    // $D6F8
    do {    // $D6F9
        syscall_invoke_struct(10, local11, (palette_buf[local11] & 47));    // $D705
        local11 = (local11 + 1);    // $D70B
    } while ((local11 < 32));    // $D710
    local11 = 0;    // $D714
    do {    // $D715
        syscall_invoke_struct(10, local11, (palette_buf[local11] & 31));    // $D721
        local11 = (local11 + 1);    // $D727
    } while ((local11 < 32));    // $D72C
    local11 = 0;    // $D730
    do {    // $D731
        syscall_invoke_struct(10, local11, (palette_buf[local11] & 15));    // $D73C
        local11 = (local11 + 1);    // $D742
    } while ((local11 < 32));    // $D747
    local11 = 0;    // $D74B
    do {    // $D74C
        syscall_invoke_struct(10, local11, 15);    // $D74F
        local11 = (local11 + 1);    // $D755
    } while ((local11 < 32));    // $D75A
    palette_loaded = 0;    // $D75E
    return 0;    // $D761
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank30.asm sub $D762
// $D762 flag_recruit
// (body @ $D767)

word flag_recruit(void) {
    return (recruit_flag != 0);    // $D76C
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank30.asm sub $D76D
// $D76D is_recruitable
// (body @ $D772)

word is_recruitable(word arg1) {
    if (!(*(byte*)(((*(byte*)((arg1 + 3)) * 18) + 0x6016)) & 63)) return 0;    // $D780
    if (!((*(byte*)((arg1 + 17)) & 128))) goto L_D7BE;    // $D78D
    if (!(*(word*)(((sub_C169(((unsigned)(((*(byte*)((arg1 + 3)) * 18) + 0x6005) - 0x6005) / (unsigned)18)) << 1) + 0x7243)))) goto L_D7BE;    // $D7AC
    if (((*(byte*)((arg1 + 17)) & 160) == 160)) {    // $D7BB
L_D7BE:
    phi_ret_d7c3 = 0;    // $D7BF
    } else {
    phi_ret_d7c3 = 1;    // $D7C2
    }
L_D7C3:
    return phi_ret_d7c3;    // $D7C3
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank30.asm sub $D7C4
// $D7C4 clear_officer_lists
// (body @ $D7C9)

word clear_officer_lists(void) {
    local10 = 0x733A;    // $D7CC
    local11 = 0;    // $D7CE
    do {    // $D7CF
        *(word*)(local10) = 0;    // $D7D1
        *(word*)((local10 + 2)) = 0;    // $D7D6
        *(word*)((local10 + 4)) = 0;    // $D7DB
        local10 = (local10 + 24);    // $D7DF
        local11 = (local11 + 1);    // $D7E2
    } while (((unsigned)local11 < (unsigned)49));    // $D7E7
    return ((unsigned)local11 < (unsigned)49);    // $D7EA
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank30.asm sub $D7EB
// $D7EB rebuild_officer_lists
// (body @ $D7F0)

word rebuild_officer_lists(void) {
    local10 = 0x71E1;    // $D7F3
    local11 = 0;    // $D7F5
    do {    // $D7F6
        if ((*(byte*)((local10 + 17)) & 128)) {    // $D7FE
        if (((*(byte*)((local10 + 17)) & 160) == 160)) goto L_D848;    // $D80D
        if (!((!(is_recruitable(local10)) || !((*(byte*)(((*(byte*)((local10 + 3)) * 18) + 0x6016)) & 63))))) goto L_D848;    // $D826
        *(byte*)(fp - 5) = *(byte*)((local10 + 4));    // $D82C
        *(word*)(local10) = *(word*)(((*(byte*)(fp - 5) * 24) + 0x733A));    // $D83B
        } else {
        if (!(((*(byte*)((local10 + 17)) & 160) == 160))) goto L_D876;    // $D854
        *(byte*)(fp - 5) = *(byte*)((local10 + 4));    // $D85A
        *(word*)(local10) = *(word*)(((*(byte*)(fp - 5) * 24) + 0x733C));    // $D869
        goto L_D89A;    // $D873
L_D876:
        if (!(is_recruitable(local10))) goto L_D89E;    // $D87B
        *(byte*)(fp - 5) = *(byte*)((local10 + 4));    // $D881
        *(word*)(local10) = *(word*)(((*(byte*)(fp - 5) * 24) + 0x733E));    // $D890
        }
L_D89A:
        *(word*)(((*(byte*)(fp - 5) * 24) + 0x733E)) = local10;    // $D89D
L_D89E:
        local10 = (local10 + -18);    // $D8A1
        local11 = (local11 + 1);    // $D8A4
    } while (((unsigned)local11 < (unsigned)255));    // $D8AA
    return ((unsigned)local11 < (unsigned)255);    // $D8AD
        }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank30.asm sub $D8AE
// $D8AE list_unlink_0
// (body @ $D8B3)

word list_unlink_0(word arg1, word arg2) {
    phi_val_d8b4 = arg1;    // $D8B3
L_D8B4:
    local11 = phi_val_d8b4;    // $D8B4
    if (!(*(word*)(local11))) return -1;    // $D8B7
    if ((*(word*)(local11) == arg2)) {    // $D8C1
    *(word*)(local11) = *(word*)(arg2);    // $D8C7
    *(byte*)((arg2 + 17)) = (*(byte*)((arg2 + 17)) & 127);    // $D8D1
    return 0;    // $D8D3
    }
L_D8D4:
    phi_val_d8b4 = *(word*)(local11);    // $D8D6
    goto L_D8B4;    // $D8D6
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank30.asm sub $D8DC
// $D8DC list_unlink_2
// (body @ $D8E1)

word list_unlink_2(word arg1, word arg2) {
    phi_val_d8e3 = (arg1 + 2);    // $D8E2
L_D8E3:
    local11 = phi_val_d8e3;    // $D8E3
    if (!(*(word*)(local11))) return -1;    // $D8E6
    if ((*(word*)(local11) == arg2)) {    // $D8F0
    *(word*)(local11) = *(word*)(arg2);    // $D8F6
    *(byte*)((arg2 + 17)) = (*(byte*)((arg2 + 17)) & 127);    // $D900
    return 0;    // $D902
    }
L_D903:
    phi_val_d8e3 = *(word*)(local11);    // $D905
    goto L_D8E3;    // $D905
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank30.asm sub $D90B
// $D90B list_unlink_4
// (body @ $D910)

word list_unlink_4(word arg1, word arg2) {
    phi_val_d912 = (arg1 + 4);    // $D911
L_D912:
    local11 = phi_val_d912;    // $D912
    if (!(*(word*)(local11))) return -1;    // $D915
    if ((*(word*)(local11) == arg2)) {    // $D91F
    *(word*)(local11) = *(word*)(arg2);    // $D925
    *(byte*)((arg2 + 17)) = (*(byte*)((arg2 + 17)) & 127);    // $D92F
    return 0;    // $D931
    }
L_D932:
    phi_val_d912 = *(word*)(local11);    // $D934
    goto L_D912;    // $D934
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank30.asm sub $D93A
// $D93A show_notice_de70
// (body @ $D93F)

word show_notice_de70(word arg1, word arg2, word arg3) {
    msgbox_de5c();    // $D93F
    draw_titled_de64(0xDE70, arg1, load_char_record(arg2), (((unsigned)(arg3 - 0x733A) / (unsigned)24) + 1));    // $D956
    do {    // $D95A
    } while (!(syscall_invoke_struct(15, 0)));    // $D960
    return syscall_invoke_struct(15, 0);    // $D963
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank30.asm sub $D964
// $D964 try_unlink_0
// (body @ $D969)

word try_unlink_0(word arg1, word arg2) {
    if ((!((list_unlink_0(arg1, arg2) != 1)))) return -1;    // $D972
    return 0;    // $D979
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank30.asm sub $D97A
// $D97A try_unlink_2
// (body @ $D97F)

word try_unlink_2(word arg1, word arg2) {
    if ((!((list_unlink_2(arg1, arg2) != 1)))) return -1;    // $D988
    return 0;    // $D98F
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank30.asm sub $D990
// $D990 try_unlink_4
// (body @ $D995)

word try_unlink_4(word arg1, word arg2) {
    if ((!((list_unlink_4(arg1, arg2) != 1)))) return -1;    // $D99E
    return 0;    // $D9A5
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank30.asm sub $D9A6
// $D9A6 list_relink_u0_i0
// (body @ $D9AB)

word list_relink_u0_i0(word arg1, word arg2, word arg3) {
    if ((!((list_unlink_0(arg1, arg3) != 1)))) return -1;    // $D9B4
    *(word*)(arg3) = *(word*)(arg2);    // $D9BD
    *(word*)(arg2) = arg3;    // $D9C0
    *(byte*)((arg3 + 4)) = ((unsigned)(arg2 - 0x733A) / (unsigned)24);    // $D9CC
    *(byte*)((arg3 + 17)) = (*(byte*)((arg3 + 17)) | 128);    // $D9D7
    return 0;    // $D9D9
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank30.asm sub $D9DA
// $D9DA list_relink_u2_i2
// (body @ $D9DF)

word list_relink_u2_i2(word arg1, word arg2, word arg3) {
    if ((!((list_unlink_2(arg1, arg3) != 1)))) return -1;    // $D9E8
    *(word*)(arg3) = arg2->next2;    // $D9F2
    arg2->next2 = arg3;    // $D9F7
    *(byte*)((arg3 + 4)) = ((unsigned)(arg2 - 0x733A) / (unsigned)24);    // $DA03
    *(byte*)((arg3 + 17)) = (*(byte*)((arg3 + 17)) | 128);    // $DA0E
    return 0;    // $DA10
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank30.asm sub $DA11
// $DA11 list_relink_u4_i4
// (body @ $DA16)

word list_relink_u4_i4(word arg1, word arg2, word arg3) {
    if ((!((list_unlink_4(arg1, arg3) != 1)))) return -1;    // $DA1F
    *(word*)(arg3) = arg2->next4;    // $DA29
    arg2->next4 = arg3;    // $DA2E
    *(byte*)((arg3 + 4)) = ((unsigned)(arg2 - 0x733A) / (unsigned)24);    // $DA3A
    *(byte*)((arg3 + 17)) = (*(byte*)((arg3 + 17)) | 128);    // $DA45
    return 0;    // $DA47
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank30.asm sub $DA48
// $DA48 list_relink_u0_i2
// (body @ $DA4D)

word list_relink_u0_i2(word arg1, word arg2, word arg3) {
    if ((!((list_unlink_0(arg1, arg3) != 1)))) return -1;    // $DA56
    *(word*)(arg3) = arg2->next2;    // $DA60
    arg2->next2 = arg3;    // $DA65
    *(byte*)((arg3 + 4)) = ((unsigned)(arg2 - 0x733A) / (unsigned)24);    // $DA71
    *(byte*)((arg3 + 17)) = (*(byte*)((arg3 + 17)) | 128);    // $DA7C
    return 0;    // $DA7E
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank30.asm sub $DA7F
// $DA7F list_relink_u2_i0
// (body @ $DA84)

word list_relink_u2_i0(word arg1, word arg2, word arg3) {
    if ((!((list_unlink_2(arg1, arg3) != 1)))) return -1;    // $DA8D
    *(word*)(arg3) = *(word*)(arg2);    // $DA96
    *(word*)(arg2) = arg3;    // $DA99
    *(byte*)((arg3 + 4)) = ((unsigned)(arg2 - 0x733A) / (unsigned)24);    // $DAA5
    *(byte*)((arg3 + 17)) = (*(byte*)((arg3 + 17)) | 128);    // $DAB0
    return 0;    // $DAB2
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank30.asm sub $DAB3
// $DAB3 list_relink_u2_i4
// (body @ $DAB8)

word list_relink_u2_i4(word arg1, word arg2, word arg3) {
    if ((!((list_unlink_2(arg1, arg3) != 1)))) return -1;    // $DAC1
    *(word*)(arg3) = arg2->next4;    // $DACB
    arg2->next4 = arg3;    // $DAD0
    *(byte*)((arg3 + 4)) = ((unsigned)(arg2 - 0x733A) / (unsigned)24);    // $DADC
    *(byte*)((arg3 + 17)) = (*(byte*)((arg3 + 17)) | 128);    // $DAE7
    return 0;    // $DAE9
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank30.asm sub $DAEA
// $DAEA list_relink_u0_i4
// (body @ $DAEF)

word list_relink_u0_i4(word arg1, word arg2, word arg3) {
    if ((!((list_unlink_0(arg1, arg3) != 1)))) return -1;    // $DAF8
    *(word*)(arg3) = arg2->next4;    // $DB02
    arg2->next4 = arg3;    // $DB07
    *(byte*)((arg3 + 4)) = ((unsigned)(arg2 - 0x733A) / (unsigned)24);    // $DB13
    *(byte*)((arg3 + 17)) = (*(byte*)((arg3 + 17)) | 128);    // $DB1E
    return 0;    // $DB20
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank30.asm sub $DB21
// $DB21 list_relink_u4_i0
// (body @ $DB26)

word list_relink_u4_i0(word arg1, word arg2, word arg3) {
    if ((list_unlink_4(arg1, arg3) == 1)) {    // $DB2F
    show_notice_de70(0xDE9D, arg3, arg1);    // $DB37
    return -1;    // $DB3D
    }
L_DB3E:
    *(word*)(arg3) = *(word*)(arg2);    // $DB41
    *(word*)(arg2) = arg3;    // $DB44
    *(byte*)((arg3 + 4)) = ((unsigned)(arg2 - 0x733A) / (unsigned)24);    // $DB50
    *(byte*)((arg3 + 17)) = (*(byte*)((arg3 + 17)) | 128);    // $DB5B
    return 0;    // $DB5D
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank30.asm sub $DB5E
// $DB5E list_relink_u4_i2
// (body @ $DB63)

word list_relink_u4_i2(word arg1, word arg2, word arg3) {
    if ((!((list_unlink_4(arg1, arg3) != 1)))) return -1;    // $DB6C
    *(word*)(arg3) = arg2->next2;    // $DB76
    arg2->next2 = arg3;    // $DB7B
    *(byte*)((arg3 + 4)) = ((unsigned)(arg2 - 0x733A) / (unsigned)24);    // $DB87
    *(byte*)((arg3 + 17)) = (*(byte*)((arg3 + 17)) | 128);    // $DB92
    return 0;    // $DB94
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank30.asm sub $DB95
// $DB95 list_prepend_i0
// (body @ $DB9A)

word list_prepend_i0(word arg1, word arg2) {
    *(word*)(arg2) = *(word*)(arg1);    // $DB9D
    *(word*)(arg1) = arg2;    // $DBA0
    *(byte*)((arg2 + 4)) = ((unsigned)(arg1 - 0x733A) / (unsigned)24);    // $DBAC
    *(byte*)((arg2 + 17)) = (*(byte*)((arg2 + 17)) | 128);    // $DBB7
    return *(byte*)((arg2 + 17));    // $DBB8
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank30.asm sub $DBB9
// $DBB9 list_prepend_i2
// (body @ $DBBE)

word list_prepend_i2(word arg1, word arg2) {
    *(word*)(arg2) = arg1->next2;    // $DBC2
    arg1->next2 = arg2;    // $DBC7
    *(byte*)((arg2 + 4)) = ((unsigned)(arg1 - 0x733A) / (unsigned)24);    // $DBD3
    *(byte*)((arg2 + 17)) = (*(byte*)((arg2 + 17)) | 128);    // $DBDE
    return *(byte*)((arg2 + 17));    // $DBDF
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank30.asm sub $DBE0
// $DBE0 list_prepend_i4
// (body @ $DBE5)

word list_prepend_i4(word arg1, word arg2) {
    *(word*)(arg2) = arg1->next4;    // $DBE9
    arg1->next4 = arg2;    // $DBEE
    *(byte*)((arg2 + 4)) = ((unsigned)(arg1 - 0x733A) / (unsigned)24);    // $DBFA
    *(byte*)((arg2 + 17)) = (*(byte*)((arg2 + 17)) | 128);    // $DC05
    return *(byte*)((arg2 + 17));    // $DC06
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank30.asm sub $DC07
// $DC07 draw_officer_box
// (body @ $DC0C)

word draw_officer_box(word arg1, word arg2, word arg3) {
    local11 = sub_DDDA(arg3);    // $DC11
    if (((unsigned)local11 > (unsigned)12)) {    // $DC15
    local11 = 12;    // $DC19
    }
L_DC1A:
    set_text_mode(0);    // $DC1B
    set_cursor_clamped(arg1, arg2);    // $DC21
    draw_format_2x(0xDEAA, (arg1 + 32));    // $DC2C
    render_text_2x(arg3);    // $DC31
    set_text_mode(0);    // $DC36
    return render_text_2x(0xDEAF);    // $DC41
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank30.asm sub $DC42
// $DC42 get_scaled_stat
// (body @ $DC47)

word get_scaled_stat(word arg1, word arg2) {
    memcpy_banked(1, 251, (*(byte*)&arg2 + 0x9D17), (fp - 1), 1);    // $DC58
    if ((!((((*(byte*)((arg1 + 17)) & 63) != 2) || ((*(byte*)((arg1 + 17)) & 63) == 5))))) return muldiv(*(byte*)(fp - 1), 85, 100);    // $DC71
    if (sub_matches_player2(arg1)) {    // $DC8A
    } else {
    }
L_DC94:
    return (0 + *(byte*)(fp - 1));    // $DC96
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank30.asm sub $DC97
// $DC97 roll_percent
// (body @ $DC9C)

word roll_percent(word arg1) {
    return ((unsigned)rand_mod(100) < (unsigned)arg1);    // $DCA4
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank30.asm sub $DCA5
// $DCA5 play_scenario_music
// (body @ $DCAA)

word play_scenario_music(void) {
    play_music_if_enabled(*(byte*)((get_scenario() + 0xDEB2)));    // $DCB3
    return set_sound_param(1);    // $DCBC
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank30.asm sub $DCBD
// $DCBD maybe_play_music
// (body @ $DCC2)

word maybe_play_music(void) {
    phi_ret_dcce = ((unsigned)(scenario + 3) % (unsigned)3);    // $DCC8
    if (phi_ret_dcce) goto L_DCCE;    // $DCC8
    phi_ret_dcce = play_scenario_music();    // $DCCB
L_DCCE:
    return phi_ret_dcce;    // $DCCE
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank30.asm sub $DCCF
// $DCCF play_scenario_music2
// (body @ $DCD4)

word play_scenario_music2(void) {
    play_music_if_enabled(*(byte*)((get_scenario() + 0xDEB6)));    // $DCDD
    return set_sound_param(1);    // $DCE6
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank30.asm sub $DCE7
// $DCE7 enter_mode5
// (body @ $DCEC)

word enter_mode5(void) {
    battle_active = 1;    // $DCED
    return os_run_mode(5);    // $DCF5
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank30.asm sub $DCF6
// $DCF6 goto_mode5
// (body @ $DCFB)

word goto_mode5(void) {
    local11 = os_mode;    // $DCFE
    return enter_mode5();    // $DD02
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank30.asm sub $DD03
// $DD03 enter_battle_mode
// (body @ $DD08)

word enter_battle_mode(void) {
    local11 = os_mode;    // $DD0B
    play_scenario_music2();    // $DD0C
    status_active = 0;    // $DD10
    os_run_mode(2);    // $DD14
    return enter_mode5();    // $DD1B
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank30.asm sub $DD1C
// $DD1C init_ui_state
// (body @ $DD21)

word init_ui_state(void) {
    blink_callback = 0;    // $DD22
    map_focus = 0;    // $DD26
    sel_map_cell = -1;    // $DD2B
    battle_active = 255;    // $DD31
    captured_officer = 0;    // $DD35
    recruit_flag = 0;    // $DD39
    sub_DD5C(0x7A10, 49, 0);    // $DD42
    msgbox_overlay_active = 0;    // $DD47
    saved_sprite_handle = 0;    // $DD4B
    return 0;    // $DD4E
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank30.asm sub $DD4F
// $DD4F list77df_elem
// (body @ $DD54)

word list77df_elem(word arg1) {
    return ((arg1 * 7) + 0x77DF);    // $DD5B
}
