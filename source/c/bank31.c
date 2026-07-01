// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank31.asm sub $E003
// $E003 init_display
// (body @ $E008)

word init_display(void) {
    syscall_invoke_struct(1, 4, 1);    // $E00B
    local11 = 0;    // $E010
    do {    // $E011
        syscall_invoke_struct(10, local11, 15);    // $E014
        local11 = (local11 + 1);    // $E01A
    } while (((unsigned)local11 < (unsigned)32));    // $E01F
    local10 = ((0x79C6 - 0x6004) + 2);    // $E02A
    return memcpy_banked(2, 247, 0xA004, 0x6004, local10);    // $E03A
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank31.asm sub $E03B
// $E03B os_run_mode
// (body @ $E040)

word os_run_mode(word arg1) {
    os_mode = arg1;    // $E041
    switch (arg1) {    // $E045
    case 0:
        phi_e05d_0 = 225;    // $E05A
L_E05D:
    default:
        return syscall_invoke_struct(2, 1, phi_e05d_0);    // $E063
    case 1:
        phi_e05d_0 = 238;    // $E067
        goto L_E05D;    // $E067
    case 2:
        phi_e05d_0 = 233;    // $E06D
        goto L_E05D;    // $E06D
    case 3:
    case 4:
        phi_e05d_0 = 224;    // $E073
        goto L_E05D;    // $E073
    case 6:
        phi_e05d_0 = 250;    // $E079
        goto L_E05D;    // $E079
    case 5:
        phi_e05d_0 = 236;    // $E07F
        goto L_E05D;    // $E07F
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank31.asm sub $E082
// $E082 slots7231_any_active
// (body @ $E087)

word slots7231_any_active(void) {
    local10 = 0x7231;    // $E08A
    local11 = 7;    // $E08C
    do {    // $E08D
        if ((!((*(byte*)(local10) == 255)))) return 1;    // $E093
        local10 = (local10 + 1);    // $E09A
        local11 = (local11 - 1);    // $E09D
    } while (local11);    // $E09F
    return 0;    // $E0A3
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank31.asm sub $E0A4
// $E0A4 slots7231_all_empty
// (body @ $E0A9)

word slots7231_all_empty(void) {
    return (slots7231_any_active() ? 0 : 1);    // $E0B4
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank31.asm sub $E0B5
// $E0B5 play_music_for_71F6
// (body @ $E0BA)

word play_music_for_71F6(void) {
    if (((unsigned)scenario < (unsigned)3)) {    // $E0BF
    } else {
    }
L_E0CC:
    *(byte*)(fp - 1) = (scenario + -3);    // $E0CE
    syscall_invoke_struct(26, (((unsigned)*(byte*)(fp - 1) / (unsigned)3) + 3));    // $E0DA
    return syscall_invoke_struct(27, 1);    // $E0E5
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank31.asm sub $E0E6
// $E0E6 os_main
// (body @ $E0EB)

word os_main(void) {
L_E0EB:
    init_display();    // $E0EB
    os_run_mode(6);    // $E0EF
    os_run_mode(4);    // $E0F4
L_E0FB:
    play_music_for_71F6();    // $E0F8
    if (resume_flag) goto L_E106;    // $E0FE
L_E106:
    os_run_mode(1);    // $E102
    if ((pending_event != 3)) {    // $E10B
    }
L_E113:
    os_run_mode(0);    // $E10F
    if ((pending_event != 3)) goto L_E12D;    // $E118
    if (!(slots7231_all_empty())) goto L_E128;    // $E11E
L_E121:
    pending_event = 0;    // $E122
    goto L_E0EB;    // $E125
L_E128:
L_E12D:
    os_run_mode(3);    // $E129
    if ((pending_event != 5)) goto L_E0FB;    // $E132
    goto L_E121;    // $E135
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank31.asm sub $E13F
// $E13F muldiv
// (body @ $E144)

word muldiv(word arg1, word arg2, word arg3) {
    if (!(arg3)) return -1;    // $E145
    // ext_op clear_a_high16
    // ext_op push_a32_to_vm_stack
    // ext_op clear_a_high16
    // ext_op push_a32_to_vm_stack
    // ext_op clear_a_high16
    // ext_op pop_b32_from_vm_stack
    // ext_op umul32
    // ext_op pop_b32_from_vm_stack
    // ext_op sdiv32
    // ext_op ext_op_F11E
    return arg1;    // $E162
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank31.asm sub $E163
// $E163 add_word_clamped
// (body @ $E168)

word add_word_clamped(word arg1, word arg2, word arg3) {
    *(word*)(arg1) = min16((*(word*)(arg1) + arg2), arg3);    // $E173
    return *(word*)(arg1);    // $E174
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank31.asm sub $E175
// $E175 sub_word_saturating
// (body @ $E17A)

word sub_word_saturating(word arg1, word arg2) {
    *(word*)(arg1) = (*(word*)(arg1) - min16(*(word*)(arg1), arg2));    // $E188
    return *(word*)(arg1);    // $E189
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank31.asm sub $E18A
// $E18A subtract_pct_word
// (body @ $E18F)

word subtract_pct_word(word arg1, word arg2) {
    local11 = muldiv(*(word*)(arg1), arg2, 100);    // $E199
    *(word*)(arg1) = (*(word*)(arg1) - local11);    // $E1A0
    return local11;    // $E1A2
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank31.asm sub $E1A3
// $E1A3 ratio_percent
// (body @ $E1A8)

word ratio_percent(word arg1, word arg2) {
    if (arg1) goto L_E1B3;    // $E1A9
    if (!(arg2)) return 50;    // $E1AD
    return min16(max16(muldiv(arg1, 100, (arg1 + arg2)), 1), 99);    // $E1CB
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank31.asm sub $E1CC
// $E1CC blend_pct_clamped100
// (body @ $E1D1)

word blend_pct_clamped100(word arg1, word arg2, word arg3, word arg4) {
    if (arg2) goto L_E1DB;    // $E1D2
    if (!(arg4)) return 0;    // $E1D6
    // ext_op clear_a_high16
    // ext_op push_a32_to_vm_stack
    // ext_op clear_a_high16
    // ext_op pop_b32_from_vm_stack
    // ext_op add32
    // ext_op push_a32_to_vm_stack
    // ext_op clear_a_high16
    // ext_op push_a32_to_vm_stack
    // ext_op clear_a_high16
    // ext_op pop_b32_from_vm_stack
    // ext_op umul32
    // ext_op push_a32_to_vm_stack
    // ext_op clear_a_high16
    // ext_op push_a32_to_vm_stack
    // ext_op clear_a_high16
    // ext_op pop_b32_from_vm_stack
    // ext_op umul32
    // ext_op pop_b32_from_vm_stack
    // ext_op add32
    // ext_op pop_b32_from_vm_stack
    // ext_op sdiv32
    // ext_op ext_op_F11E
    local11 = arg1;    // $E20D
    return min16(local11, 100);    // $E215
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank31.asm sub $E216
// $E216 rand_mod
// (body @ $E21B)

word rand_mod(word arg1) {
    if (!(arg1)) return 0;    // $E21C
    return ((unsigned)syscall_invoke_struct(12) % (unsigned)arg1);    // $E228
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank31.asm sub $E229
// $E229 add_byte_clamped
// (body @ $E22E)

word add_byte_clamped(word arg1, word arg2, word arg3) {
    *(byte*)(arg1) = min16((*(byte*)(arg1) + *(byte*)&arg2), *(byte*)&arg3);    // $E240
    return *(byte*)(arg1);    // $E241
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank31.asm sub $E242
// $E242 sub_byte_saturating
// (body @ $E247)

word sub_byte_saturating(word arg1, word arg2) {
    *(byte*)(arg1) = (*(byte*)(arg1) - min16(*(byte*)(arg1), *(byte*)&arg2));    // $E258
    return *(byte*)(arg1);    // $E259
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank31.asm sub $E25A
// $E25A subtract_pct_byte
// (body @ $E25F)

word subtract_pct_byte(word arg1, word arg2) {
    *(byte*)(fp - 1) = muldiv(*(byte*)(arg1), arg2, 100);    // $E269
    *(byte*)(arg1) = (*(byte*)(arg1) - *(byte*)(fp - 1));    // $E274
    return *(byte*)(fp - 1);    // $E278
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank31.asm sub $E279
// $E279 drive_sound_f4ba
// (body @ $E27E)

word drive_sound_f4ba(void) {
    return syscall_invoke_struct(30, 0xF4BA, 0xF4BD, 0xF4BD);    // $E28D
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank31.asm sub $E28E
// $E28E play_music_if_enabled
// (body @ $E293)

word play_music_if_enabled(word arg1) {
    phi_ret_e2a7 = (sys_flags & 4);    // $E298
    if (phi_ret_e2a7) {    // $E298
    set_sound_param(0);    // $E29C
    phi_ret_e2a7 = syscall_invoke_struct(26, arg1);    // $E2A3
    }
L_E2A7:
    return phi_ret_e2a7;    // $E2A7
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank31.asm sub $E2A8
// $E2A8 set_sound_param
// (body @ $E2AD)

word set_sound_param(word arg1) {
    return syscall_invoke_struct(27, arg1);    // $E2B4
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank31.asm sub $E2B5
// $E2B5 audio_reset
// (body @ $E2BA)

word audio_reset(void) {
    return syscall_invoke_struct(28);    // $E2C0
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank31.asm sub $E2C1
// $E2C1 audio_is_playing
// (body @ $E2C6)

word audio_is_playing(void) {
    return syscall_invoke_struct(29);    // $E2CC
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank31.asm sub $E2CD
// $E2CD memmove
// (body @ $E2D2)

word memmove(word arg1, word arg2, word arg3) {
    if (!(((unsigned)arg1 > (unsigned)arg2))) goto L_E2F0;    // $E2D5
    goto L_E2E9;    // $E2D8
L_E2DB:
    arg2 = (arg2 + 1);    // $E2DD
    arg1 = (arg1 + 1);    // $E2E2
    *(byte*)((arg2 - 1)) = *(byte*)((arg1 - 1));    // $E2E5
    arg3 = (arg3 - 1);    // $E2E8
L_E2E9:
    if (arg3) goto L_E2DB;    // $E2EA
    goto L_E30D;    // $E2ED
L_E2F0:
    arg2 = (arg2 + arg3);    // $E2F4
    arg1 = (arg1 + arg3);    // $E2F9
    goto L_E309;    // $E2FA
L_E2FD:
    arg2 = (arg2 - 1);    // $E2FF
    arg1 = (arg1 - 1);    // $E303
    *(byte*)(arg2) = *(byte*)(arg1);    // $E305
    arg3 = (arg3 - 1);    // $E308
L_E309:
    if (arg3) goto L_E2FD;    // $E30A
L_E30D:
    return arg3;    // $E30D
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank31.asm sub $E30E
// $E30E mem_equal
// (body @ $E313)

word mem_equal(word arg1, word arg2, word arg3) {
    while (arg3) {    // $E32B
        arg2 = (arg2 + 1);    // $E318
        arg1 = (arg1 + 1);    // $E31E
        if ((!((*(byte*)((arg1 - 1)) == *(byte*)((arg2 - 1)))))) return 0;    // $E323
        arg3 = (arg3 - 1);    // $E32A
    }
    return 1;    // $E330
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank31.asm sub $E331
// $E331 atoi
// (body @ $E336)

word atoi(word arg1) {
    local11 = 0;    // $E337
    local10 = 1;    // $E339
    goto L_E340;    // $E33A
L_E33D:
    arg1 = (arg1 + 1);    // $E33F
L_E340:
    if ((*(byte*)(arg1) == 32)) goto L_E33D;    // $E345
    if ((*(byte*)(arg1) == 9)) goto L_E33D;    // $E34C
    switch (*(byte*)(arg1)) {    // $E351
    case 45:
        local10 = -1;    // $E360
    case 43:
        arg1 = (arg1 + 1);    // $E363
    default:
    }
    while ((48 <= *(byte*)(arg1))) {    // $E364
        if (!((*(byte*)(arg1) <= 57))) break;    // $E373
        if ((local11 >= 0x0CCC)) {    // $E37B
        local11 = 0x7FF8;    // $E381
L_E382:
        return (local11 * local10);    // $E385
        }
L_E386:
        arg1 = (arg1 + 1);    // $E38C
        local11 = ((*(byte*)((arg1 - 1)) + (local11 * 10)) + -48);    // $E393
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank31.asm sub $E397
// $E397 swap_bytes
// (body @ $E39C)

word swap_bytes(word arg1, word arg2) {
    if (((arg1 == arg2))) return (arg1 == arg2);    // $E39F
    *(byte*)(arg1) = (*(byte*)(arg1) ^ *(byte*)(arg2));    // $E3AB
    *(byte*)(arg2) = (*(byte*)(arg2) ^ *(byte*)(arg1));    // $E3B4
    *(byte*)(arg1) = (*(byte*)(arg1) ^ *(byte*)(arg2));    // $E3BD
    return *(byte*)(arg1);    // $E3BE
}
