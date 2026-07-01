// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank26.asm sub $8003
// $8003 intro_entry
// (body @ $8008)

word intro_entry(void) {
    return intro_main();    // $800B
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank26.asm sub $800C
// $800C load_intro_palette
// (body @ $8011)

word load_intro_palette(word arg1) {
    memmove(palette_buf, (fp - 32), 32);    // $801A
    memcpy_banked(2, 243, arg1, (fp - 32), 16);    // $8029
    if (palette_loaded) {    // $8030
    phi_ret_804b = load_palette((fp - 32));    // $803B
    } else {
    phi_ret_804b = memmove((fp - 32), palette_buf, 32);    // $8047
    }
L_804B:
    return phi_ret_804b;    // $804B
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank26.asm sub $804C
// $804C animate_palette_entry
// (body @ $8051)

word animate_palette_entry(word arg1, word arg2) {
    local11 = 0;    // $8052
    do {    // $8053
        arg1 = (arg1 + 1);    // $8055
        syscall_invoke_struct(10, arg2, *(byte*)((arg1 - 1)));    // $805B
        wait_frames_x9(1);    // $8060
        local11 = (local11 + 1);    // $8066
    } while ((local11 < 4));    // $806A
    return (local11 < 4);    // $806D
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank26.asm sub $806E
// $806E wait_or_input
// (body @ $8073)

word wait_or_input(word arg1) {
    arg1 = (arg1 * 8);    // $8077
    while ((arg1 + 1)) {    // $8091
        if (battle_ui_arg) break;    // $807E
        battle_ui_arg = (battle_ui_arg | input_pending());    // $8089
        syscall_invoke_struct(14);    // $808D
        arg1 = (arg1 - 1);    // $8093
    }
L_8098:
    return (arg1 + 1);    // $8098
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank26.asm sub $8099
// $8099 fade_palette_step
// (body @ $809E)

word fade_palette_step(word arg1) {
    syscall_invoke_struct(10, 13, (mem_83D6 & *(byte*)((arg1 + 0x83D9))));    // $80AD
    syscall_invoke_struct(10, 14, (mem_83D7 & *(byte*)((arg1 + 0x83D9))));    // $80C0
    return syscall_invoke_struct(10, 15, (mem_83D8 & *(byte*)((arg1 + 0x83D9))));    // $80D7
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank26.asm sub $80D8
// $80D8 draw_intro_element
// (body @ $80DD)

word draw_intro_element(word arg1, word arg2) {
    if (arg1) goto L_8122;    // $80DE
L_80F6:
    phi_ret_8167 = syscall_invoke_struct(8, *(byte*)((((arg2 << 1) << 1) + 0x83DD)), *(byte*)((((arg2 << 1) << 1) + 0x83DE)), *(byte*)((((arg2 << 1) << 1) + 0x83DF)), *(byte*)((((arg2 << 1) << 1) + 0x83E0)), *(word*)(((arg2 * 6) + 0x83E9)), *(word*)(((arg2 * 6) + 0x83ED)), 241);    // $811F
    goto L_8167;    // $811F
L_8122:
    if ((arg1 != 5)) goto L_8138;    // $8125
    goto L_80F6;    // $8135
L_8138:
    if ((arg1 == 6)) {    // $813B
    phi_8161_0 = 15;    // $8146
    syscall_invoke_struct(10, 9, 15);    // $8141
    } else {
    syscall_invoke_struct(10, 9, *(byte*)((((arg1 - 1) << 1) + 0x83FB)));    // $8154
    phi_8161_0 = *(byte*)((((arg1 - 1) << 1) + 0x83FC));    // $8160
    }
L_8161:
    phi_ret_8167 = syscall_invoke_struct(10, 11, phi_8161_0);    // $8163
L_8167:
    return phi_ret_8167;    // $8167
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank26.asm sub $8168
// $8168 set_sprite_palette
// (body @ $816D)

word set_sprite_palette(word arg1) {
    syscall_invoke_struct(10, 1, *(byte*)((((arg1 << 1) << 1) + 0x8403)));    // $8178
    syscall_invoke_struct(10, 2, *(byte*)((((arg1 << 1) << 1) + 0x8404)));    // $8187
    syscall_invoke_struct(10, 3, *(byte*)((((arg1 << 1) << 1) + 0x8405)));    // $8196
    return syscall_invoke_struct(10, 6, *(byte*)((((arg1 << 1) << 1) + 0x8406)));    // $81A9
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank26.asm sub $81AA
// $81AA run_logo_animation
// (body @ $81AF)

word run_logo_animation(void) {
    local8 = 0;    // $81B0
    local9 = 0;    // $81B1
    local11 = 0;    // $81B2
    local10 = 5;    // $81B4
    while (!(battle_ui_arg)) {    // $8230
        syscall_invoke_struct(8, 0, 5, 32, 2, *(word*)(((local11 << 1) + 0x841B)), *(word*)(((local11 << 1) + 0x8427)), 243);    // $81D1
        syscall_invoke_struct(8, 0, 23, 32, 2, *(word*)(((local10 << 1) + 0x841B)), *(word*)(((local10 << 1) + 0x8427)), 243);    // $81EF
        switch (local9) {    // $81F4
            case 0: goto L_820D;    // $81F4
            case 1: goto L_8237;    // $81F4
            case 2: goto L_8245;    // $81F4
            case 3: goto L_8237;    // $81F4
            case 4: goto L_8245;    // $81F4
            case 5: goto L_8237;    // $81F4
            case 6: goto L_8245;    // $81F4
            case 7: goto L_8237;    // $81F4
            case 8: goto L_825A;    // $81F4
            default: goto L_8218;    // $81F4
        }    // $81F4
L_820D:
        if ((local8 < 4)) {    // $8210
L_8218:
        fade_palette_step(local8);    // $8214
        local8 = (local8 + 1);    // $821A
        local11 = (local11 + 1);    // $821D
        local10 = (local10 - 1);    // $8220
        if ((local11 > 5)) {    // $8224
        local11 = 0;    // $8228
        local10 = 5;    // $822A
        }
L_822B:
        wait_or_input(3);    // $822C
        return battle_ui_arg;    // $8236
L_8237:
        if ((local8 <= 5)) goto L_8218;    // $823A
        }
L_823D:
        local9 = (local9 + 1);    // $823F
        local8 = 0;    // $8241
        goto L_8218;    // $8242
L_8245:
        if ((local8 >= 8)) goto L_823D;    // $8248
        draw_intro_element((local8 - 1), ((local9 - 1) / 2));    // $8253
        goto L_8218;    // $8257
L_825A:
        if ((local8 >= 7)) goto L_826A;    // $825D
        set_sprite_palette((local8 - 1));    // $8263
        goto L_8218;    // $8267
L_826A:
        local9 = (local9 + 1);    // $826C
        goto L_8218;    // $826D
    }
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank26.asm sub $8270
// $8270 show_title_screen
// (body @ $8275)

word show_title_screen(void) {
    fade_out();    // $8275
    clear_nametable();    // $8278
    wait_or_input(10);    // $827C
    syscall_invoke_struct(8, 2, 3, 28, 24, 0xB6F8, 0xB998, 241);    // $8290
    syscall_invoke_struct(10, 5, 22);    // $8298
    syscall_invoke_struct(10, 7, 56);    // $82A0
    run_logo_animation();    // $82A4
    local11 = 0;    // $82A8
    do {    // $82A9
        syscall_invoke_struct(10, local11, 15);    // $82AC
        local11 = (local11 + 1);    // $82B2
    } while ((local11 < 32));    // $82B7
    audio_reset();    // $82BA
    return clear_nametable();    // $82C0
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank26.asm sub $82C1
// $82C1 show_credits
// (body @ $82C6)

word show_credits(void) {
    fade_out();    // $82C6
    syscall_invoke_struct(8, 13, 11, 6, 4, 0xB456, 0xB46E, 243);    // $82D7
    syscall_invoke_struct(10, 4, 15);    // $82DE
    syscall_invoke_struct(10, 1, 22);    // $82E6
    wait_frames_x9(10);    // $82EB
    draw_fmt_de18(1);    // $82F0
    render_text(mem_8433);    // $82F7
    syscall_invoke_struct(10, 7, 48);    // $82FF
    wait_frames_x9(20);    // $8305
    syscall_invoke_struct(10, 7, 15);    // $830C
    syscall_invoke_struct(7, 2, 18, 30, 4, 0, 0);    // $8319
    render_text(mem_8435);    // $8320
    wait_frames_x9(5);    // $8325
    syscall_invoke_struct(10, 7, 48);    // $832D
    wait_frames_x9(20);    // $8333
    syscall_invoke_struct(10, 7, 15);    // $833A
    syscall_invoke_struct(7, 2, 18, 30, 4, 0, 0);    // $8347
    render_text(mem_8437);    // $834E
    wait_frames_x9(5);    // $8353
    syscall_invoke_struct(10, 7, 48);    // $835B
    wait_frames_x9(25);    // $8361
    syscall_invoke_struct(10, 7, 15);    // $8368
    syscall_invoke_struct(10, 1, 15);    // $836F
    clear_nametable();    // $8373
    draw_fmt_de18(0);    // $8377
    wait_frames_x9(3);    // $837C
    play_music_if_enabled(1);    // $8381
    set_sound_param(1);    // $8386
    return 0;    // $838B
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank26.asm sub $838C
// $838C run_intro
// (body @ $8391)

word run_intro(void) {
    if (!(!(show_credits()))) return show_credits();    // $8394
    return show_title_screen();    // $839B
}

// Decompiled from C:/Users/Chris.Isaacson/bk-decompiler/source/asm/bank26.asm sub $839C
// $839C intro_main
// (body @ $83A1)

word intro_main(void) {
    syscall_invoke_struct(5, 0x8497);    // $83A5
    clear_nametable();    // $83A9
    load_palette(0x849F);    // $83AF
    fade_out();    // $83B3
    syscall_invoke_struct(1, 0, 1);    // $83B9
    msgbox_overlay_active = 0;    // $83BE
    sprite_vram_ptr = 0xB7DA;    // $83C4
    saved_sprite_handle = 0xB7DA;    // $83C7
    battle_ui_arg = 0;    // $83CB
    run_intro();    // $83CE
    return fade_out();    // $83D4
}
