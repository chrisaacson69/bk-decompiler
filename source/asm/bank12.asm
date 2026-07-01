VM bytecode disassembly
  ROM:          Bandit Kings of Ancient China (USA).nes
  mode:         bulk dump of bank 12
  opcode spec:  vm-opcodes-v2.toml via nobunaga_vm.OPCODE_INFO (execution-validated lengths)
  labels:       0 CPU addresses named

  bank 12: found 56 bytecode-subroutine stubs

; ============================================================
; sub $8003   (frame_off=+0, body @ $8008)
; ============================================================
  $8008  8E ED 00                   PUSH_imm2              $00ED
  $800B  62                         PUSH_qimm   ; inline operand = 2
  $800C  63                         PUSH_qimm   ; inline operand = 3
  $800D  E9 3F EE 06                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $06
  $8011  A5 41 7A                   BYTE_LOADL_abs         $7A41 (msgbox_overlay_active)
  $8014  D8 30 80                   JUMPF_abs              $8030
  $8017  61                         PUSH_qimm   ; inline operand = 1
  $8018  60                         PUSH_qimm   ; inline operand = 0
  $8019  61                         PUSH_qimm   ; inline operand = 1
  $801A  E9 3F EE 06                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $06
  $801E  40                         LOADL_qimm   ; inline operand = 0
  $801F  A9 41 7A                   BYTE_STORE_abs         $7A41 (msgbox_overlay_active)
  $8022  AA 42 7A                   PUSH_abs               $7A42 (saved_sprite_handle)
  $8025  8E 9B A7                   PUSH_imm2              $A79B
  $8028  8E F0 00                   PUSH_imm2              $00F0
  $802B  62                         PUSH_qimm   ; inline operand = 2
  $802C  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
 >$8030  AC 54 80                   CALL_abs               $8054 (run_battle_aftermath) {bytecode}
  $8033  A5 FA 71                   BYTE_LOADL_abs         $71FA (pending_event)
  $8036  D7 53 80                   JUMPT_abs              $8053
  $8039  A4 DA 77                   LOADL_abs              $77DA (status_active)
  $803C  D7 4D 80                   JUMPT_abs              $804D
  $803F  AC F2 D6                   CALL_abs               $D6F2 (fade_out) {bytecode}
  $8042  8E 05 AD                   PUSH_imm2              $AD05
  $8045  8E F0 00                   PUSH_imm2              $00F0
  $8048  62                         PUSH_qimm   ; inline operand = 2
  $8049  E9 18 C1 06                CALL_abs_imm1          $C118 (call_in_bank) {native}, $06
 >$804D  AC 15 CF                   CALL_abs               $CF15 (msgbox_de5c) {bytecode}
  $8050  AC A5 DC                   CALL_abs               $DCA5 (play_scenario_music) {bytecode}
 >$8053  CF                         RETURN

; ============================================================
; sub $8054   (frame_off=+0, body @ $8059)
; ============================================================
  $8059  8A FF 00                   LOADL_imm2             $00FF
  $805C  A9 64 7A                   BYTE_STORE_abs         $7A64 (battle_ui_arg)
  $805F  A5 0A 7A                   BYTE_LOADL_abs         $7A0A (battle_active)
  $8062  51                         LOADR_qimm   ; inline operand = 1
  $8063  C0                         CMPEQ
  $8064  D8 82 80                   JUMPF_abs              $8082
  $8067  AC A6 84                   CALL_abs               $84A6 (init_aftermath) {bytecode}
  $806A  AC F7 8A                   CALL_abs               $8AF7 (release_disbanded_officers) {bytecode}
  $806D  AC E0 8A                   CALL_abs               $8AE0 (process_all_captives) {bytecode}
  $8070  AC 3F 90                   CALL_abs               $903F (process_battle_result) {bytecode}
  $8073  AC 13 9C                   CALL_abs               $9C13 (process_captives) {bytecode}
  $8076  AC C7 9C                   CALL_abs               $9CC7 (finalize_prefecture_econ) {bytecode}
  $8079  AC BD A0                   CALL_abs               $A0BD (resolve_battle_officers) {native}
  $807C  AC 7F A6                   CALL_abs               $A67F (finalize_battle_aftermath) {native}
  $807F  D6 A1 80                   JUMP_abs               $80A1
 >$8082  AA 0E 7A                   PUSH_abs               $7A0E (captured_officer)
  $8085  E9 95 AB 02                CALL_abs_imm1          $AB95 (officer_defeated) {native}, $02
  $8089  A4 0E 7A                   LOADL_abs              $7A0E (captured_officer)
  $808C  74                         ADD_qimm   ; inline operand = 4
  $808D  D3                         BYTE_DEREF
  $808E  8B 18                      BYTE_LOADR_imm1        +24
  $8090  B5                         MULT
  $8091  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $8094  BB                         ADD
  $8095  B3                         PUSHL
  $8096  8E 2F A2                   PUSH_imm2              $A22F
  $8099  8E F0 00                   PUSH_imm2              $00F0
  $809C  62                         PUSH_qimm   ; inline operand = 2
  $809D  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
 >$80A1  CF                         RETURN

; ============================================================
; sub $80A2   (frame_off=-32, body @ $80A7)
; ============================================================
  $80A7  8A A8 B2                   LOADL_imm2             $B2A8
  $80AA  2A                         STORE_quick   ; inline operand = 10
  $80AB  2B                         STORE_quick   ; inline operand = 11
  $80AC  AC 74 B2                   CALL_abs               $B274 (battle_attacker_prefecture) {native}
  $80AF  24                         STORE_quick   ; inline operand = 4
  $80B0  0C                         LOADL_quick   ; inline operand = 12
  $80B1  54                         LOADR_qimm   ; inline operand = 4
  $80B2  C7                         UCMPLE
  $80B3  D8 CE 80                   JUMPF_abs              $80CE
  $80B6  AC BD A8                   CALL_abs               $A8BD (draw_result_screen_win) {native}
  $80B9  0C                         LOADL_quick   ; inline operand = 12
  $80BA  51                         LOADR_qimm   ; inline operand = 1
  $80BB  C0                         CMPEQ
  $80BC  D7 C5 80                   JUMPT_abs              $80C5
  $80BF  0C                         LOADL_quick   ; inline operand = 12
  $80C0  54                         LOADR_qimm   ; inline operand = 4
  $80C1  C0                         CMPEQ
  $80C2  D8 C9 80                   JUMPF_abs              $80C9
 >$80C5  6C                         PUSH_qimm   ; inline operand = 12
  $80C6  D6 CA 80                   JUMP_abs               $80CA
 >$80C9  6D                         PUSH_qimm   ; inline operand = 13
 >$80CA  E9 8E E2 02                CALL_abs_imm1          $E28E (play_music_if_enabled) {bytecode}, $02
 >$80CE  AC 54 B2                   CALL_abs               $B254 (battle_attacker_officer) {native}
  $80D1  73                         ADD_qimm   ; inline operand = 3
  $80D2  D3                         BYTE_DEREF
  $80D3  8B 12                      BYTE_LOADR_imm1        +18
  $80D5  B5                         MULT
  $80D6  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $80D9  BB                         ADD
  $80DA  26                         STORE_quick   ; inline operand = 6
  $80DB  AC 47 B2                   CALL_abs               $B247 (battle_defender_officer) {native}
  $80DE  73                         ADD_qimm   ; inline operand = 3
  $80DF  D3                         BYTE_DEREF
  $80E0  8B 12                      BYTE_LOADR_imm1        +18
  $80E2  B5                         MULT
  $80E3  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $80E6  BB                         ADD
  $80E7  25                         STORE_quick   ; inline operand = 5
  $80E8  36                         PUSH_quick   ; inline operand = 6
  $80E9  E9 B8 D1 02                CALL_abs_imm1          $D1B8 (load_char_record) {bytecode}, $02
  $80ED  B3                         PUSHL
  $80EE  E9 DA DD 02                CALL_abs_imm1          $DDDA {native}, $02
  $80F2  29                         STORE_quick   ; inline operand = 9
  $80F3  35                         PUSH_quick   ; inline operand = 5
  $80F4  E9 B8 D1 02                CALL_abs_imm1          $D1B8 (load_char_record) {bytecode}, $02
  $80F8  B3                         PUSHL
  $80F9  E9 DA DD 02                CALL_abs_imm1          $DDDA {native}, $02
  $80FD  27                         STORE_quick   ; inline operand = 7
  $80FE  34                         PUSH_quick   ; inline operand = 4
  $80FF  E9 D8 CF 02                CALL_abs_imm1          $CFD8 (load_prefecture_name) {bytecode}, $02
  $8103  B3                         PUSHL
  $8104  E9 DA DD 02                CALL_abs_imm1          $DDDA {native}, $02
  $8108  28                         STORE_quick   ; inline operand = 8
  $8109  8D 20                      BYTE_PUSH_imm1         +32
  $810B  8E E6 79                   PUSH_imm2              $79E6 (palette_buf)
  $810E  8E 88 B2                   PUSH_imm2              $B288
  $8111  E9 CD E2 06                CALL_abs_imm1          $E2CD (memmove) {bytecode}, $06
  $8115  0C                         LOADL_quick   ; inline operand = 12
  $8116  D5 FF FF 06 00 CF 82 29 81 8B 81 D7 ... SWITCH_contig          limit=6   ; .table 6 word targets (contiguous); SWITCH 1=>$8129 2=>$818B 3=>$81D7 4=>$8240 5=>$8289 6=>$82AE default=>$82CF
 >$8129  8E F3 00                   PUSH_imm2              $00F3
  $812C  8E 1E AC                   PUSH_imm2              $AC1E
  $812F  8E D8 AB                   PUSH_imm2              $ABD8
  $8132  67                         PUSH_qimm   ; inline operand = 7
  $8133  6A                         PUSH_qimm   ; inline operand = 10
  $8134  66                         PUSH_qimm   ; inline operand = 6
  $8135  6B                         PUSH_qimm   ; inline operand = 11
  $8136  68                         PUSH_qimm   ; inline operand = 8
  $8137  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $813B  07                         LOADL_quick   ; inline operand = 7
  $813C  79                         ADD_qimm   ; inline operand = 9
  $813D  B3                         PUSHL
  $813E  61                         PUSH_qimm   ; inline operand = 1
  $813F  E9 3F A9 04                CALL_abs_imm1          $A93F (set_result_cursor) {native}, $04
  $8143  35                         PUSH_quick   ; inline operand = 5
  $8144  E9 B8 D1 02                CALL_abs_imm1          $D1B8 (load_char_record) {bytecode}, $02
  $8148  B3                         PUSHL
  $8149  8E A9 B2                   PUSH_imm2              $B2A9 (msg_brother)
  $814C  E9 87 C6 04                CALL_abs_imm1          $C687 (draw_format) {bytecode}, $04
  $8150  6E                         PUSH_qimm   ; inline operand = 14
  $8151  63                         PUSH_qimm   ; inline operand = 3
  $8152  E9 3F A9 04                CALL_abs_imm1          $A93F (set_result_cursor) {native}, $04
  $8156  8E B5 B2                   PUSH_imm2              $B2B5 (msg_we_have_routed)
  $8159  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
  $815D  09                         LOADL_quick   ; inline operand = 9
  $815E  77                         ADD_qimm   ; inline operand = 7
  $815F  B3                         PUSHL
  $8160  65                         PUSH_qimm   ; inline operand = 5
  $8161  E9 3F A9 04                CALL_abs_imm1          $A93F (set_result_cursor) {native}, $04
  $8165  36                         PUSH_quick   ; inline operand = 6
  $8166  E9 B8 D1 02                CALL_abs_imm1          $D1B8 (load_char_record) {bytecode}, $02
  $816A  B3                         PUSHL
  $816B  8E C4 B2                   PUSH_imm2              $B2C4 (msg_s_men)
  $816E  E9 87 C6 04                CALL_abs_imm1          $C687 (draw_format) {bytecode}, $04
  $8172  08                         LOADL_quick   ; inline operand = 8
  $8173  79                         ADD_qimm   ; inline operand = 9
  $8174  B3                         PUSHL
  $8175  69                         PUSH_qimm   ; inline operand = 9
  $8176  E9 3F A9 04                CALL_abs_imm1          $A93F (set_result_cursor) {native}, $04
  $817A  34                         PUSH_quick   ; inline operand = 4
  $817B  E9 D8 CF 02                CALL_abs_imm1          $CFD8 (load_prefecture_name) {bytecode}, $02
  $817F  B3                         PUSHL
  $8180  8E CE B2                   PUSH_imm2              $B2CE (msg_is_ours)
  $8183  E9 87 C6 04                CALL_abs_imm1          $C687 (draw_format) {bytecode}, $04
 >$8187  AC 7C D6                   CALL_abs               $D67C (fade_in) {bytecode}
 >$818A  CF                         RETURN
 >$818B  8E F3 00                   PUSH_imm2              $00F3
  $818E  8E AA AC                   PUSH_imm2              $ACAA
  $8191  8E 64 AC                   PUSH_imm2              $AC64
  $8194  67                         PUSH_qimm   ; inline operand = 7
  $8195  6A                         PUSH_qimm   ; inline operand = 10
  $8196  66                         PUSH_qimm   ; inline operand = 6
  $8197  6B                         PUSH_qimm   ; inline operand = 11
  $8198  68                         PUSH_qimm   ; inline operand = 8
  $8199  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $819D  07                         LOADL_quick   ; inline operand = 7
  $819E  79                         ADD_qimm   ; inline operand = 9
  $819F  B3                         PUSHL
  $81A0  62                         PUSH_qimm   ; inline operand = 2
  $81A1  E9 3F A9 04                CALL_abs_imm1          $A93F (set_result_cursor) {native}, $04
  $81A5  35                         PUSH_quick   ; inline operand = 5
  $81A6  E9 B8 D1 02                CALL_abs_imm1          $D1B8 (load_char_record) {bytecode}, $02
  $81AA  B3                         PUSHL
  $81AB  8E DA B2                   PUSH_imm2              $B2DA (msg_brother_b2da)
  $81AE  E9 87 C6 04                CALL_abs_imm1          $C687 (draw_format) {bytecode}, $04
  $81B2  09                         LOADL_quick   ; inline operand = 9
  $81B3  77                         ADD_qimm   ; inline operand = 7
  $81B4  B3                         PUSHL
  $81B5  65                         PUSH_qimm   ; inline operand = 5
  $81B6  E9 3F A9 04                CALL_abs_imm1          $A93F (set_result_cursor) {native}, $04
  $81BA  36                         PUSH_quick   ; inline operand = 6
  $81BB  E9 B8 D1 02                CALL_abs_imm1          $D1B8 (load_char_record) {bytecode}, $02
  $81BF  B3                         PUSHL
  $81C0  8E E6 B2                   PUSH_imm2              $B2E6 (msg_s_army)
  $81C3  E9 87 C6 04                CALL_abs_imm1          $C687 (draw_format) {bytecode}, $04
  $81C7  6F                         PUSH_qimm   ; inline operand = 15
  $81C8  68                         PUSH_qimm   ; inline operand = 8
  $81C9  E9 3F A9 04                CALL_abs_imm1          $A93F (set_result_cursor) {native}, $04
  $81CD  8E F0 B2                   PUSH_imm2              $B2F0 (msg_was_too_strong)
 >$81D0  E9 87 C6 02                CALL_abs_imm1          $C687 (draw_format) {bytecode}, $02
  $81D4  D6 87 81                   JUMP_abs               $8187
 >$81D7  8E F3 00                   PUSH_imm2              $00F3
  $81DA  8E AA AC                   PUSH_imm2              $ACAA
  $81DD  8E 64 AC                   PUSH_imm2              $AC64
  $81E0  67                         PUSH_qimm   ; inline operand = 7
  $81E1  6A                         PUSH_qimm   ; inline operand = 10
  $81E2  66                         PUSH_qimm   ; inline operand = 6
  $81E3  6B                         PUSH_qimm   ; inline operand = 11
  $81E4  68                         PUSH_qimm   ; inline operand = 8
  $81E5  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $81E9  09                         LOADL_quick   ; inline operand = 9
  $81EA  79                         ADD_qimm   ; inline operand = 9
  $81EB  B3                         PUSHL
  $81EC  61                         PUSH_qimm   ; inline operand = 1
  $81ED  E9 3F A9 04                CALL_abs_imm1          $A93F (set_result_cursor) {native}, $04
  $81F1  36                         PUSH_quick   ; inline operand = 6
  $81F2  E9 B8 D1 02                CALL_abs_imm1          $D1B8 (load_char_record) {bytecode}, $02
  $81F6  B3                         PUSHL
  $81F7  8E 00 B3                   PUSH_imm2              $B300 (msg_brother_b300)
  $81FA  E9 87 C6 04                CALL_abs_imm1          $C687 (draw_format) {bytecode}, $04
  $81FE  8D 12                      BYTE_PUSH_imm1         +18
  $8200  63                         PUSH_qimm   ; inline operand = 3
  $8201  E9 3F A9 04                CALL_abs_imm1          $A93F (set_result_cursor) {native}, $04
  $8205  8E 0C B3                   PUSH_imm2              $B30C (msg_i_regret_to_inform)
  $8208  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
  $820C  8D 16                      BYTE_PUSH_imm1         +22
  $820E  65                         PUSH_qimm   ; inline operand = 5
  $820F  E9 3F A9 04                CALL_abs_imm1          $A93F (set_result_cursor) {native}, $04
  $8213  8E 1F B3                   PUSH_imm2              $B31F (msg_you_that_we_have_lost)
  $8216  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
  $821A  08                         LOADL_quick   ; inline operand = 8
  $821B  74                         ADD_qimm   ; inline operand = 4
  $821C  B3                         PUSHL
  $821D  67                         PUSH_qimm   ; inline operand = 7
  $821E  E9 3F A9 04                CALL_abs_imm1          $A93F (set_result_cursor) {native}, $04
  $8222  34                         PUSH_quick   ; inline operand = 4
  $8223  E9 D8 CF 02                CALL_abs_imm1          $CFD8 (load_prefecture_name) {bytecode}, $02
  $8227  B3                         PUSHL
  $8228  8E 36 B3                   PUSH_imm2              $B336 (msg_has)
  $822B  E9 87 C6 04                CALL_abs_imm1          $C687 (draw_format) {bytecode}, $04
  $822F  8D 18                      BYTE_PUSH_imm1         +24
  $8231  69                         PUSH_qimm   ; inline operand = 9
  $8232  E9 3F A9 04                CALL_abs_imm1          $A93F (set_result_cursor) {native}, $04
  $8236  8E 3D B3                   PUSH_imm2              $B33D (msg_fallen_into_enemy_hands)
  $8239  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
  $823D  D6 87 81                   JUMP_abs               $8187
 >$8240  8E F3 00                   PUSH_imm2              $00F3
  $8243  8E 1E AC                   PUSH_imm2              $AC1E
  $8246  8E D8 AB                   PUSH_imm2              $ABD8
  $8249  67                         PUSH_qimm   ; inline operand = 7
  $824A  6A                         PUSH_qimm   ; inline operand = 10
  $824B  66                         PUSH_qimm   ; inline operand = 6
  $824C  6B                         PUSH_qimm   ; inline operand = 11
  $824D  68                         PUSH_qimm   ; inline operand = 8
  $824E  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $8252  09                         LOADL_quick   ; inline operand = 9
  $8253  79                         ADD_qimm   ; inline operand = 9
  $8254  B3                         PUSHL
  $8255  62                         PUSH_qimm   ; inline operand = 2
  $8256  E9 3F A9 04                CALL_abs_imm1          $A93F (set_result_cursor) {native}, $04
  $825A  36                         PUSH_quick   ; inline operand = 6
  $825B  E9 B8 D1 02                CALL_abs_imm1          $D1B8 (load_char_record) {bytecode}, $02
  $825F  B3                         PUSHL
  $8260  8E 56 B3                   PUSH_imm2              $B356 (msg_brother_b356)
  $8263  E9 87 C6 04                CALL_abs_imm1          $C687 (draw_format) {bytecode}, $04
  $8267  07                         LOADL_quick   ; inline operand = 7
  $8268  77                         ADD_qimm   ; inline operand = 7
  $8269  B3                         PUSHL
  $826A  65                         PUSH_qimm   ; inline operand = 5
  $826B  E9 3F A9 04                CALL_abs_imm1          $A93F (set_result_cursor) {native}, $04
  $826F  35                         PUSH_quick   ; inline operand = 5
  $8270  E9 B8 D1 02                CALL_abs_imm1          $D1B8 (load_char_record) {bytecode}, $02
  $8274  B3                         PUSHL
  $8275  8E 62 B3                   PUSH_imm2              $B362 (msg_s_army_b362)
  $8278  E9 87 C6 04                CALL_abs_imm1          $C687 (draw_format) {bytecode}, $04
  $827C  8D 10                      BYTE_PUSH_imm1         +16
  $827E  68                         PUSH_qimm   ; inline operand = 8
  $827F  E9 3F A9 04                CALL_abs_imm1          $A93F (set_result_cursor) {native}, $04
  $8283  8E 6C B3                   PUSH_imm2              $B36C (msg_has_been_routed)
  $8286  D6 D0 81                   JUMP_abs               $81D0
 >$8289  AC 15 CF                   CALL_abs               $CF15 (msgbox_de5c) {bytecode}
  $828C  35                         PUSH_quick   ; inline operand = 5
  $828D  E9 B8 D1 02                CALL_abs_imm1          $D1B8 (load_char_record) {bytecode}, $02
  $8291  B3                         PUSHL
  $8292  DE E0 FF                   LEAL_far               $FFE0
  $8295  B3                         PUSHL
  $8296  E9 7F DD 04                CALL_abs_imm1          $DD7F {native}, $04
  $829A  36                         PUSH_quick   ; inline operand = 6
  $829B  E9 B8 D1 02                CALL_abs_imm1          $D1B8 (load_char_record) {bytecode}, $02
  $829F  B3                         PUSHL
  $82A0  DE E0 FF                   LEAL_far               $FFE0
  $82A3  B3                         PUSHL
  $82A4  8E 7D B3                   PUSH_imm2              $B37D (msg_s_broke_s_army_andhas)
 >$82A7  E9 35 CF 06                CALL_abs_imm1          $CF35 (draw_titled_de64) {bytecode}, $06
  $82AB  D6 8A 81                   JUMP_abs               $818A
 >$82AE  AC 15 CF                   CALL_abs               $CF15 (msgbox_de5c) {bytecode}
  $82B1  36                         PUSH_quick   ; inline operand = 6
  $82B2  E9 B8 D1 02                CALL_abs_imm1          $D1B8 (load_char_record) {bytecode}, $02
  $82B6  B3                         PUSHL
  $82B7  DE E0 FF                   LEAL_far               $FFE0
  $82BA  B3                         PUSHL
  $82BB  E9 7F DD 04                CALL_abs_imm1          $DD7F {native}, $04
  $82BF  35                         PUSH_quick   ; inline operand = 5
  $82C0  E9 B8 D1 02                CALL_abs_imm1          $D1B8 (load_char_record) {bytecode}, $02
  $82C4  B3                         PUSHL
  $82C5  DE E0 FF                   LEAL_far               $FFE0
  $82C8  B3                         PUSHL
  $82C9  8E AF B3                   PUSH_imm2              $B3AF (msg_s_seems_tohave_driven_off)
  $82CC  D6 A7 82                   JUMP_abs               $82A7
 >$82CF  AC 15 CF                   CALL_abs               $CF15 (msgbox_de5c) {bytecode}
  $82D2  36                         PUSH_quick   ; inline operand = 6
  $82D3  E9 B8 D1 02                CALL_abs_imm1          $D1B8 (load_char_record) {bytecode}, $02
  $82D7  B3                         PUSHL
  $82D8  DE E0 FF                   LEAL_far               $FFE0
  $82DB  B3                         PUSHL
  $82DC  E9 7F DD 04                CALL_abs_imm1          $DD7F {native}, $04
  $82E0  35                         PUSH_quick   ; inline operand = 5
  $82E1  E9 B8 D1 02                CALL_abs_imm1          $D1B8 (load_char_record) {bytecode}, $02
  $82E5  B3                         PUSHL
  $82E6  DE E0 FF                   LEAL_far               $FFE0
  $82E9  B3                         PUSHL
  $82EA  8E D8 B3                   PUSH_imm2              $B3D8 (msg_s_seems_tohave_fled_in)
  $82ED  D6 A7 82                   JUMP_abs               $82A7

; ============================================================
; sub $82F0   (frame_off=-10, body @ $82F5)
; ============================================================
  $82F5  43                         LOADL_qimm   ; inline operand = 3
  $82F6  2B                         STORE_quick   ; inline operand = 11
  $82F7  43                         LOADL_qimm   ; inline operand = 3
  $82F8  2A                         STORE_quick   ; inline operand = 10
  $82F9  AC 54 B2                   CALL_abs               $B254 (battle_attacker_officer) {native}
  $82FC  28                         STORE_quick   ; inline operand = 8
  $82FD  AC 47 B2                   CALL_abs               $B247 (battle_defender_officer) {native}
  $8300  27                         STORE_quick   ; inline operand = 7
  $8301  38                         PUSH_quick   ; inline operand = 8
  $8302  E9 7F D2 02                CALL_abs_imm1          $D27F (sub_matches_player2) {bytecode}, $02
  $8306  D8 1B 83                   JUMPF_abs              $831B
  $8309  0B                         LOADL_quick   ; inline operand = 11
  $830A  D1                         DEC
  $830B  2B                         STORE_quick   ; inline operand = 11
  $830C  08                         LOADL_quick   ; inline operand = 8
  $830D  8F 11                      BYTE_ADD_imm1          +17
  $830F  D3                         BYTE_DEREF
  $8310  8B 3F                      BYTE_LOADR_imm1        +63
  $8312  DA                         AND
  $8313  53                         LOADR_qimm   ; inline operand = 3
  $8314  C0                         CMPEQ
  $8315  D8 1B 83                   JUMPF_abs              $831B
  $8318  0B                         LOADL_quick   ; inline operand = 11
  $8319  D1                         DEC
  $831A  2B                         STORE_quick   ; inline operand = 11
 >$831B  37                         PUSH_quick   ; inline operand = 7
  $831C  E9 7F D2 02                CALL_abs_imm1          $D27F (sub_matches_player2) {bytecode}, $02
  $8320  D8 35 83                   JUMPF_abs              $8335
  $8323  0A                         LOADL_quick   ; inline operand = 10
  $8324  D1                         DEC
  $8325  2A                         STORE_quick   ; inline operand = 10
  $8326  07                         LOADL_quick   ; inline operand = 7
  $8327  8F 11                      BYTE_ADD_imm1          +17
  $8329  D3                         BYTE_DEREF
  $832A  8B 3F                      BYTE_LOADR_imm1        +63
  $832C  DA                         AND
  $832D  53                         LOADR_qimm   ; inline operand = 3
  $832E  C0                         CMPEQ
  $832F  D8 35 83                   JUMPF_abs              $8335
  $8332  0A                         LOADL_quick   ; inline operand = 10
  $8333  D1                         DEC
  $8334  2A                         STORE_quick   ; inline operand = 10
 >$8335  0A                         LOADL_quick   ; inline operand = 10
  $8336  D9 02 00 01 00 43 83 02 00 6C 83 89 ... SWITCH_noncontig       count=2   ; .table 2 (key,target) + default (noncontiguous); SWITCH 1=>$8343 2=>$836C default=>$8389
 >$8343  A5 DC 77                   BYTE_LOADL_abs         $77DC (battle_winner)
 >$8346  D0                         INC
 >$8347  29                         STORE_quick   ; inline operand = 9
  $8348  A5 DD 77                   BYTE_LOADL_abs         $77DD (battle_result)
  $834B  56                         LOADR_qimm   ; inline operand = 6
  $834C  C0                         CMPEQ
  $834D  D8 58 83                   JUMPF_abs              $8358
  $8350  09                         LOADL_quick   ; inline operand = 9
  $8351  55                         LOADR_qimm   ; inline operand = 5
  $8352  C0                         CMPEQ
  $8353  D8 58 83                   JUMPF_abs              $8358
  $8356  47                         LOADL_qimm   ; inline operand = 7
  $8357  29                         STORE_quick   ; inline operand = 9
 >$8358  39                         PUSH_quick   ; inline operand = 9
  $8359  E9 A2 80 02                CALL_abs_imm1          $80A2 (draw_battle_outcome) {bytecode}, $02
  $835D  63                         PUSH_qimm   ; inline operand = 3
  $835E  E9 5A D6 02                CALL_abs_imm1          $D65A (delay_abortable) {bytecode}, $02
  $8362  09                         LOADL_quick   ; inline operand = 9
  $8363  55                         LOADR_qimm   ; inline operand = 5
  $8364  C9                         UCMPGE
  $8365  D8 6B 83                   JUMPF_abs              $836B
  $8368  AC 15 CF                   CALL_abs               $CF15 (msgbox_de5c) {bytecode}
 >$836B  CF                         RETURN
 >$836C  0B                         LOADL_quick   ; inline operand = 11
  $836D  D9 02 00 01 00 7A 83 02 00 81 83 43 ... SWITCH_noncontig       count=2   ; .table 2 (key,target) + default (noncontiguous); SWITCH 1=>$837A 2=>$8381 default=>$8343
 >$837A  A5 DC 77                   BYTE_LOADL_abs         $77DC (battle_winner)
  $837D  73                         ADD_qimm   ; inline operand = 3
  $837E  D6 47 83                   JUMP_abs               $8347
 >$8381  A5 DC 77                   BYTE_LOADL_abs         $77DC (battle_winner)
  $8384  53                         LOADR_qimm   ; inline operand = 3
  $8385  B5                         MULT
  $8386  D6 46 83                   JUMP_abs               $8346
 >$8389  0B                         LOADL_quick   ; inline operand = 11
  $838A  D9 02 00 01 00 7A 83 02 00 7A 83 97 ... SWITCH_noncontig       count=2   ; .table 2 (key,target) + default (noncontiguous); SWITCH 1=>$837A 2=>$837A default=>$8397
 >$8397  A5 DC 77                   BYTE_LOADL_abs         $77DC (battle_winner)
  $839A  75                         ADD_qimm   ; inline operand = 5
  $839B  D6 47 83                   JUMP_abs               $8347

; ============================================================
; sub $839E   (frame_off=-13, body @ $83A3)
; ============================================================
  $83A3  A0 0B 00                   BYTE_LOADL_far         $000B
  $83A6  D7 AD 83                   JUMPT_abs              $83AD
  $83A9  60                         PUSH_qimm   ; inline operand = 0
  $83AA  D6 AE 83                   JUMP_abs               $83AE
 >$83AD  61                         PUSH_qimm   ; inline operand = 1
 >$83AE  E9 F7 D1 02                CALL_abs_imm1          $D1F7 (list_walk_77ed) {bytecode}, $02
  $83B2  2B                         STORE_quick   ; inline operand = 11
  $83B3  0B                         LOADL_quick   ; inline operand = 11
  $83B4  D6 0C 84                   JUMP_abs               $840C
 >$83B7  0B                         LOADL_quick   ; inline operand = 11
  $83B8  D6 04 84                   JUMP_abs               $8404
 >$83BB  0B                         LOADL_quick   ; inline operand = 11
  $83BC  B0                         DEREF
  $83BD  8F 11                      BYTE_ADD_imm1          +17
  $83BF  D3                         BYTE_DEREF
  $83C0  8B 3F                      BYTE_LOADR_imm1        +63
  $83C2  DA                         AND
  $83C3  A2 FB FF                   BYTE_STORE_far         $FFFB
  $83C6  0A                         LOADL_quick   ; inline operand = 10
  $83C7  B0                         DEREF
  $83C8  8F 11                      BYTE_ADD_imm1          +17
  $83CA  D3                         BYTE_DEREF
  $83CB  8B 3F                      BYTE_LOADR_imm1        +63
  $83CD  DA                         AND
  $83CE  A2 FA FF                   BYTE_STORE_far         $FFFA
  $83D1  A0 FA FF                   BYTE_LOADL_far         $FFFA
  $83D4  8C 01 B4                   LOADR_imm2             $B401
  $83D7  BB                         ADD
  $83D8  D3                         BYTE_DEREF
  $83D9  B3                         PUSHL
  $83DA  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $83DD  8C 01 B4                   LOADR_imm2             $B401
  $83E0  BB                         ADD
  $83E1  D3                         BYTE_DEREF
  $83E2  B4                         POPR
  $83E3  C8                         UCMPGT
  $83E4  D8 02 84                   JUMPF_abs              $8402
  $83E7  67                         PUSH_qimm   ; inline operand = 7
  $83E8  DE F3 FF                   LEAL_far               $FFF3
  $83EB  B3                         PUSHL
  $83EC  3B                         PUSH_quick   ; inline operand = 11
  $83ED  E9 CD E2 06                CALL_abs_imm1          $E2CD (memmove) {bytecode}, $06
  $83F1  67                         PUSH_qimm   ; inline operand = 7
  $83F2  3B                         PUSH_quick   ; inline operand = 11
  $83F3  3A                         PUSH_quick   ; inline operand = 10
  $83F4  E9 CD E2 06                CALL_abs_imm1          $E2CD (memmove) {bytecode}, $06
  $83F8  67                         PUSH_qimm   ; inline operand = 7
  $83F9  3A                         PUSH_quick   ; inline operand = 10
  $83FA  DE F3 FF                   LEAL_far               $FFF3
  $83FD  B3                         PUSHL
  $83FE  E9 CD E2 06                CALL_abs_imm1          $E2CD (memmove) {bytecode}, $06
 >$8402  0A                         LOADL_quick   ; inline operand = 10
  $8403  77                         ADD_qimm   ; inline operand = 7
 >$8404  2A                         STORE_quick   ; inline operand = 10
  $8405  0A                         LOADL_quick   ; inline operand = 10
  $8406  B0                         DEREF
  $8407  D7 BB 83                   JUMPT_abs              $83BB
  $840A  0B                         LOADL_quick   ; inline operand = 11
  $840B  77                         ADD_qimm   ; inline operand = 7
 >$840C  2B                         STORE_quick   ; inline operand = 11
  $840D  0B                         LOADL_quick   ; inline operand = 11
  $840E  B0                         DEREF
  $840F  D7 B7 83                   JUMPT_abs              $83B7
  $8412  CF                         RETURN

; ============================================================
; sub $8413   (frame_off=-10, body @ $8418)
; ============================================================
  $8418  AC 54 B2                   CALL_abs               $B254 (battle_attacker_officer) {native}
  $841B  73                         ADD_qimm   ; inline operand = 3
  $841C  D3                         BYTE_DEREF
  $841D  8B 12                      BYTE_LOADR_imm1        +18
  $841F  B5                         MULT
  $8420  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $8423  BB                         ADD
  $8424  28                         STORE_quick   ; inline operand = 8
  $8425  AC 74 B2                   CALL_abs               $B274 (battle_attacker_prefecture) {native}
  $8428  27                         STORE_quick   ; inline operand = 7
  $8429  07                         LOADL_quick   ; inline operand = 7
  $842A  8F 16                      BYTE_ADD_imm1          +22
  $842C  B0                         DEREF
  $842D  D8 3A 84                   JUMPF_abs              $843A
  $8430  07                         LOADL_quick   ; inline operand = 7
  $8431  8F 12                      BYTE_ADD_imm1          +18
  $8433  D3                         BYTE_DEREF
  $8434  8B 28                      BYTE_LOADR_imm1        +40
  $8436  C9                         UCMPGE
  $8437  D7 3E 84                   JUMPT_abs              $843E
 >$843A  40                         LOADL_qimm   ; inline operand = 0
  $843B  D6 3F 84                   JUMP_abs               $843F
 >$843E  41                         LOADL_qimm   ; inline operand = 1
 >$843F  29                         STORE_quick   ; inline operand = 9
  $8440  40                         LOADL_qimm   ; inline operand = 0
  $8441  2B                         STORE_quick   ; inline operand = 11
  $8442  A5 DC 77                   BYTE_LOADL_abs         $77DC (battle_winner)
  $8445  51                         LOADR_qimm   ; inline operand = 1
  $8446  C0                         CMPEQ
  $8447  D8 82 84                   JUMPF_abs              $8482
  $844A  07                         LOADL_quick   ; inline operand = 7
  $844B  8F 12                      BYTE_ADD_imm1          +18
  $844D  D3                         BYTE_DEREF
  $844E  2B                         STORE_quick   ; inline operand = 11
  $844F  A5 DD 77                   BYTE_LOADL_abs         $77DD (battle_result)
  $8452  D8 5D 84                   JUMPF_abs              $845D
  $8455  A5 DD 77                   BYTE_LOADL_abs         $77DD (battle_result)
  $8458  51                         LOADR_qimm   ; inline operand = 1
  $8459  C0                         CMPEQ
  $845A  D8 70 84                   JUMPF_abs              $8470
 >$845D  A5 DE 77                   BYTE_LOADL_abs         $77DE (battle_turn)
  $8460  D2                         LSHIFT1
  $8461  53                         LOADR_qimm   ; inline operand = 3
  $8462  B8                         UDIV
  $8463  B3                         PUSHL
  $8464  66                         PUSH_qimm   ; inline operand = 6
  $8465  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $8469  8F 5A                      BYTE_ADD_imm1          +90
  $846B  B4                         POPR
  $846C  BC                         SUB
  $846D  D6 78 84                   JUMP_abs               $8478
 >$8470  8D 10                      BYTE_PUSH_imm1         +16
  $8472  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $8476  8F 4B                      BYTE_ADD_imm1          +75
 >$8478  2A                         STORE_quick   ; inline operand = 10
  $8479  8D 64                      BYTE_PUSH_imm1         +100
  $847B  3A                         PUSH_quick   ; inline operand = 10
  $847C  3B                         PUSH_quick   ; inline operand = 11
  $847D  E9 3F E1 06                CALL_abs_imm1          $E13F (muldiv) {bytecode}, $06
  $8481  2B                         STORE_quick   ; inline operand = 11
 >$8482  07                         LOADL_quick   ; inline operand = 7
  $8483  8F 12                      BYTE_ADD_imm1          +18
  $8485  B3                         PUSHL
  $8486  0B                         LOADL_quick   ; inline operand = 11
  $8487  D4                         BYTE_POPSTORE
  $8488  09                         LOADL_quick   ; inline operand = 9
  $8489  D8 A5 84                   JUMPF_abs              $84A5
  $848C  07                         LOADL_quick   ; inline operand = 7
  $848D  8F 16                      BYTE_ADD_imm1          +22
  $848F  B0                         DEREF
  $8490  D8 9D 84                   JUMPF_abs              $849D
  $8493  07                         LOADL_quick   ; inline operand = 7
  $8494  8F 12                      BYTE_ADD_imm1          +18
  $8496  D3                         BYTE_DEREF
  $8497  8B 28                      BYTE_LOADR_imm1        +40
  $8499  C9                         UCMPGE
  $849A  D7 A5 84                   JUMPT_abs              $84A5
 >$849D  6C                         PUSH_qimm   ; inline operand = 12
  $849E  08                         LOADL_quick   ; inline operand = 8
  $849F  7E                         ADD_qimm   ; inline operand = 14
  $84A0  B3                         PUSHL
  $84A1  E9 75 E1 04                CALL_abs_imm1          $E175 (sub_word_saturating) {bytecode}, $04
 >$84A5  CF                         RETURN

; ============================================================
; sub $84A6   (frame_off=-2, body @ $84AB)
; ============================================================
  $84AB  60                         PUSH_qimm   ; inline operand = 0
  $84AC  E9 33 C7 02                CALL_abs_imm1          $C733 (set_text_mode) {bytecode}, $02
  $84B0  AC F0 82                   CALL_abs               $82F0 (compute_outcome_code) {bytecode}
  $84B3  AC 13 84                   CALL_abs               $8413 (adjust_defender_support) {bytecode}
  $84B6  AC 61 B2                   CALL_abs               $B261 (battle_defender_prefecture) {native}
  $84B9  B3                         PUSHL
  $84BA  AC 74 B2                   CALL_abs               $B274 (battle_attacker_prefecture) {native}
  $84BD  B4                         POPR
  $84BE  C0                         CMPEQ
  $84BF  A8 66 7A                   STORE_abs              $7A66 (player_side)
  $84C2  60                         PUSH_qimm   ; inline operand = 0
  $84C3  E9 9E 83 02                CALL_abs_imm1          $839E (sort_side_by_rank) {bytecode}, $02
  $84C7  61                         PUSH_qimm   ; inline operand = 1
  $84C8  E9 9E 83 02                CALL_abs_imm1          $839E (sort_side_by_rank) {bytecode}, $02
  $84CC  8A 68 7A                   LOADL_imm2             $7A68 (side0_officer)
  $84CF  2B                         STORE_quick   ; inline operand = 11
  $84D0  3B                         PUSH_quick   ; inline operand = 11
  $84D1  40                         LOADL_qimm   ; inline operand = 0
  $84D2  B1                         POPSTORE
  $84D3  40                         LOADL_qimm   ; inline operand = 0
  $84D4  A9 FA 71                   BYTE_STORE_abs         $71FA (pending_event)
  $84D7  CF                         RETURN

; ============================================================
; sub $84D8   (frame_off=-4, body @ $84DD)
; ============================================================
  $84DD  AC 74 B2                   CALL_abs               $B274 (battle_attacker_prefecture) {native}
  $84E0  2B                         STORE_quick   ; inline operand = 11
  $84E1  3C                         PUSH_quick   ; inline operand = 12
  $84E2  E9 74 AA 02                CALL_abs_imm1          $AA74 (find_adjacent_enemy_pref) {native}, $02
  $84E6  2A                         STORE_quick   ; inline operand = 10
  $84E7  D8 F9 84                   JUMPF_abs              $84F9
  $84EA  3A                         PUSH_quick   ; inline operand = 10
  $84EB  E9 A6 A9 02                CALL_abs_imm1          $A9A6 (prefecture_has_room) {native}, $02
  $84EF  D8 F9 84                   JUMPF_abs              $84F9
  $84F2  3C                         PUSH_quick   ; inline operand = 12
  $84F3  3A                         PUSH_quick   ; inline operand = 10
  $84F4  E9 B7 AC 04                CALL_abs_imm1          $ACB7 (relink_officer_to) {native}, $04
  $84F8  CF                         RETURN
 >$84F9  3C                         PUSH_quick   ; inline operand = 12
  $84FA  3B                         PUSH_quick   ; inline operand = 11
  $84FB  E9 5C B1 04                CALL_abs_imm1          $B15C (strongest_neighbor_with_room) {native}, $04
  $84FF  2A                         STORE_quick   ; inline operand = 10
  $8500  D8 0A 85                   JUMPF_abs              $850A
  $8503  3C                         PUSH_quick   ; inline operand = 12
  $8504  3A                         PUSH_quick   ; inline operand = 10
  $8505  E9 B7 AC 04                CALL_abs_imm1          $ACB7 (relink_officer_to) {native}, $04
  $8509  CF                         RETURN
 >$850A  3C                         PUSH_quick   ; inline operand = 12
  $850B  61                         PUSH_qimm   ; inline operand = 1
  $850C  E9 38 AC 04                CALL_abs_imm1          $AC38 (capture_officer) {native}, $04
  $8510  CF                         RETURN

; ============================================================
; sub $8511   (frame_off=-6, body @ $8516)
; ============================================================
  $8516  AC 74 B2                   CALL_abs               $B274 (battle_attacker_prefecture) {native}
  $8519  2B                         STORE_quick   ; inline operand = 11
  $851A  3C                         PUSH_quick   ; inline operand = 12
  $851B  E9 74 AA 02                CALL_abs_imm1          $AA74 (find_adjacent_enemy_pref) {native}, $02
  $851F  2A                         STORE_quick   ; inline operand = 10
  $8520  D8 32 85                   JUMPF_abs              $8532
  $8523  3A                         PUSH_quick   ; inline operand = 10
  $8524  E9 A6 A9 02                CALL_abs_imm1          $A9A6 (prefecture_has_room) {native}, $02
  $8528  D8 4F 85                   JUMPF_abs              $854F
  $852B  3C                         PUSH_quick   ; inline operand = 12
  $852C  3A                         PUSH_quick   ; inline operand = 10
  $852D  E9 B7 AC 04                CALL_abs_imm1          $ACB7 (relink_officer_to) {native}, $04
  $8531  CF                         RETURN
 >$8532  3C                         PUSH_quick   ; inline operand = 12
  $8533  3B                         PUSH_quick   ; inline operand = 11
  $8534  E9 5C B1 04                CALL_abs_imm1          $B15C (strongest_neighbor_with_room) {native}, $04
  $8538  29                         STORE_quick   ; inline operand = 9
  $8539  D8 43 85                   JUMPF_abs              $8543
  $853C  3C                         PUSH_quick   ; inline operand = 12
  $853D  39                         PUSH_quick   ; inline operand = 9
  $853E  E9 B7 AC 04                CALL_abs_imm1          $ACB7 (relink_officer_to) {native}, $04
  $8542  CF                         RETURN
 >$8543  0A                         LOADL_quick   ; inline operand = 10
  $8544  D8 4F 85                   JUMPF_abs              $854F
  $8547  3C                         PUSH_quick   ; inline operand = 12
  $8548  3A                         PUSH_quick   ; inline operand = 10
  $8549  61                         PUSH_qimm   ; inline operand = 1
  $854A  E9 20 AE 06                CALL_abs_imm1          $AE20 (capture_to_prefecture) {native}, $06
  $854E  CF                         RETURN
 >$854F  3C                         PUSH_quick   ; inline operand = 12
  $8550  3B                         PUSH_quick   ; inline operand = 11
  $8551  E9 01 B1 04                CALL_abs_imm1          $B101 (strongest_serving_neighbor) {native}, $04
  $8555  2A                         STORE_quick   ; inline operand = 10
  $8556  D8 61 85                   JUMPF_abs              $8561
  $8559  3C                         PUSH_quick   ; inline operand = 12
  $855A  3A                         PUSH_quick   ; inline operand = 10
  $855B  61                         PUSH_qimm   ; inline operand = 1
  $855C  E9 20 AE 06                CALL_abs_imm1          $AE20 (capture_to_prefecture) {native}, $06
  $8560  CF                         RETURN
 >$8561  3B                         PUSH_quick   ; inline operand = 11
  $8562  E9 6E AF 02                CALL_abs_imm1          $AF6E (best_empty_neighbor) {native}, $02
  $8566  29                         STORE_quick   ; inline operand = 9
  $8567  D8 71 85                   JUMPF_abs              $8571
  $856A  3C                         PUSH_quick   ; inline operand = 12
  $856B  39                         PUSH_quick   ; inline operand = 9
  $856C  E9 B7 AC 04                CALL_abs_imm1          $ACB7 (relink_officer_to) {native}, $04
  $8570  CF                         RETURN
 >$8571  3C                         PUSH_quick   ; inline operand = 12
  $8572  61                         PUSH_qimm   ; inline operand = 1
  $8573  E9 38 AC 04                CALL_abs_imm1          $AC38 (capture_officer) {native}, $04
  $8577  CF                         RETURN

; ============================================================
; sub $8578   (frame_off=-6, body @ $857D)
; ============================================================
  $857D  AC 74 B2                   CALL_abs               $B274 (battle_attacker_prefecture) {native}
  $8580  2B                         STORE_quick   ; inline operand = 11
  $8581  3C                         PUSH_quick   ; inline operand = 12
  $8582  3B                         PUSH_quick   ; inline operand = 11
  $8583  E9 C1 AA 04                CALL_abs_imm1          $AAC1 (classify_flee_target) {native}, $04
  $8587  A2 FD FF                   BYTE_STORE_far         $FFFD
  $858A  0C                         LOADL_quick   ; inline operand = 12
  $858B  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $858E  BC                         SUB
  $858F  8B 12                      BYTE_LOADR_imm1        +18
  $8591  B8                         UDIV
  $8592  B3                         PUSHL
  $8593  E9 69 C1 02                CALL_abs_imm1          $C169 {native}, $02
  $8597  A2 FC FF                   BYTE_STORE_far         $FFFC
  $859A  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $859D  8C FF 00                   LOADR_imm2             $00FF
  $85A0  C0                         CMPEQ
  $85A1  D7 B0 85                   JUMPT_abs              $85B0
  $85A4  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $85A7  8B 64                      BYTE_LOADR_imm1        +100
  $85A9  BA                         UMOD
  $85AA  8B 30                      BYTE_LOADR_imm1        +48
  $85AC  C8                         UCMPGT
  $85AD  D8 01 86                   JUMPF_abs              $8601
 >$85B0  3C                         PUSH_quick   ; inline operand = 12
  $85B1  3B                         PUSH_quick   ; inline operand = 11
  $85B2  3B                         PUSH_quick   ; inline operand = 11
  $85B3  E9 EA DA 06                CALL_abs_imm1          $DAEA (list_relink_u0_i4) {bytecode}, $06
  $85B7  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $85BA  D2                         LSHIFT1
  $85BB  8C 43 72                   LOADR_imm2             $7243 (lord_turn_flag)
  $85BE  BB                         ADD
  $85BF  B3                         PUSHL
  $85C0  41                         LOADL_qimm   ; inline operand = 1
  $85C1  B1                         POPSTORE
  $85C2  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $85C5  D2                         LSHIFT1
  $85C6  8C 59 72                   LOADR_imm2             $7259
  $85C9  BB                         ADD
  $85CA  B3                         PUSHL
  $85CB  40                         LOADL_qimm   ; inline operand = 0
  $85CC  B1                         POPSTORE
  $85CD  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $85D0  8C 6F 72                   LOADR_imm2             $726F
  $85D3  BB                         ADD
  $85D4  B3                         PUSHL
  $85D5  40                         LOADL_qimm   ; inline operand = 0
  $85D6  D4                         BYTE_POPSTORE
  $85D7  40                         LOADL_qimm   ; inline operand = 0
  $85D8  29                         STORE_quick   ; inline operand = 9
 >$85D9  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $85DC  5B                         LOADR_qimm   ; inline operand = 11
  $85DD  B5                         MULT
  $85DE  19                         LOADR_quick   ; inline operand = 9
  $85DF  BB                         ADD
  $85E0  8C C1 72                   LOADR_imm2             $72C1
  $85E3  BB                         ADD
  $85E4  B3                         PUSHL
  $85E5  40                         LOADL_qimm   ; inline operand = 0
  $85E6  D4                         BYTE_POPSTORE
  $85E7  09                         LOADL_quick   ; inline operand = 9
  $85E8  5B                         LOADR_qimm   ; inline operand = 11
  $85E9  B5                         MULT
  $85EA  B3                         PUSHL
  $85EB  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $85EE  B4                         POPR
  $85EF  BB                         ADD
  $85F0  8C C1 72                   LOADR_imm2             $72C1
  $85F3  BB                         ADD
  $85F4  B3                         PUSHL
  $85F5  40                         LOADL_qimm   ; inline operand = 0
  $85F6  D4                         BYTE_POPSTORE
  $85F7  09                         LOADL_quick   ; inline operand = 9
  $85F8  D0                         INC
  $85F9  29                         STORE_quick   ; inline operand = 9
  $85FA  09                         LOADL_quick   ; inline operand = 9
  $85FB  5B                         LOADR_qimm   ; inline operand = 11
  $85FC  C6                         UCMPLT
  $85FD  D7 D9 85                   JUMPT_abs              $85D9
  $8600  CF                         RETURN
 >$8601  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $8604  8B 64                      BYTE_LOADR_imm1        +100
  $8606  B8                         UDIV
  $8607  D9 03 00 00 00 37 86 01 00 18 86 02 ... SWITCH_noncontig       count=3   ; .table 3 (key,target) + default (noncontiguous); SWITCH 0=>$8637 1=>$8618 2=>$8648 default=>$8637
 >$8618  89 64                      BYTE_LOADL_imm1        +100
  $861A  CD                         SWAP
  $861B  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $861E  BC                         SUB
  $861F  A2 FD FF                   BYTE_STORE_far         $FFFD
  $8622  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $8625  8B 18                      BYTE_LOADR_imm1        +24
  $8627  B5                         MULT
  $8628  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $862B  BB                         ADD
  $862C  B3                         PUSHL
  $862D  E9 0C AF 02                CALL_abs_imm1          $AF0C (lowest_loyalty_officer) {native}, $02
  $8631  B3                         PUSHL
  $8632  61                         PUSH_qimm   ; inline operand = 1
  $8633  E9 38 AC 04                CALL_abs_imm1          $AC38 (capture_officer) {native}, $04
 >$8637  3C                         PUSH_quick   ; inline operand = 12
  $8638  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $863B  8B 18                      BYTE_LOADR_imm1        +24
  $863D  B5                         MULT
  $863E  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $8641  BB                         ADD
  $8642  B3                         PUSHL
  $8643  E9 B7 AC 04                CALL_abs_imm1          $ACB7 (relink_officer_to) {native}, $04
  $8647  CF                         RETURN
 >$8648  8A C8 00                   LOADL_imm2             $00C8
  $864B  CD                         SWAP
  $864C  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $864F  BC                         SUB
  $8650  A2 FD FF                   BYTE_STORE_far         $FFFD
  $8653  D6 37 86                   JUMP_abs               $8637

; ============================================================
; sub $8656   (frame_off=-1, body @ $865B)
; ============================================================
  $865B  3C                         PUSH_quick   ; inline operand = 12
  $865C  AC 74 B2                   CALL_abs               $B274 (battle_attacker_prefecture) {native}
  $865F  B3                         PUSHL
  $8660  E9 C1 AA 04                CALL_abs_imm1          $AAC1 (classify_flee_target) {native}, $04
  $8664  A2 FF FF                   BYTE_STORE_far         $FFFF
  $8667  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $866A  8C FF 00                   LOADR_imm2             $00FF
  $866D  C0                         CMPEQ
  $866E  D7 7D 86                   JUMPT_abs              $867D
  $8671  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8674  8B 64                      BYTE_LOADR_imm1        +100
  $8676  BA                         UMOD
  $8677  8B 30                      BYTE_LOADR_imm1        +48
  $8679  C8                         UCMPGT
  $867A  D8 83 86                   JUMPF_abs              $8683
 >$867D  3C                         PUSH_quick   ; inline operand = 12
  $867E  E9 3C AB 02                CALL_abs_imm1          $AB3C (release_officer_to_pool) {native}, $02
  $8682  CF                         RETURN
 >$8683  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8686  8B 64                      BYTE_LOADR_imm1        +100
  $8688  B8                         UDIV
  $8689  D9 03 00 00 00 B9 86 01 00 9A 86 02 ... SWITCH_noncontig       count=3   ; .table 3 (key,target) + default (noncontiguous); SWITCH 0=>$86B9 1=>$869A 2=>$86D4 default=>$86B9
 >$869A  89 64                      BYTE_LOADL_imm1        +100
  $869C  CD                         SWAP
  $869D  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $86A0  BC                         SUB
  $86A1  A2 FF FF                   BYTE_STORE_far         $FFFF
  $86A4  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $86A7  8B 18                      BYTE_LOADR_imm1        +24
  $86A9  B5                         MULT
  $86AA  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $86AD  BB                         ADD
  $86AE  B3                         PUSHL
  $86AF  E9 0C AF 02                CALL_abs_imm1          $AF0C (lowest_loyalty_officer) {native}, $02
  $86B3  B3                         PUSHL
  $86B4  61                         PUSH_qimm   ; inline operand = 1
  $86B5  E9 38 AC 04                CALL_abs_imm1          $AC38 (capture_officer) {native}, $04
 >$86B9  3C                         PUSH_quick   ; inline operand = 12
  $86BA  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $86BD  8B 18                      BYTE_LOADR_imm1        +24
  $86BF  B5                         MULT
  $86C0  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $86C3  BB                         ADD
  $86C4  B3                         PUSHL
  $86C5  E9 B7 AC 04                CALL_abs_imm1          $ACB7 (relink_officer_to) {native}, $04
  $86C9  3C                         PUSH_quick   ; inline operand = 12
  $86CA  E9 D5 AE 02                CALL_abs_imm1          $AED5 (officer_roster_node) {native}, $02
  $86CE  B3                         PUSHL
  $86CF  E9 2A AC 02                CALL_abs_imm1          $AC2A (mark_officer_processed) {bytecode}, $02
  $86D3  CF                         RETURN
 >$86D4  8A C8 00                   LOADL_imm2             $00C8
  $86D7  CD                         SWAP
  $86D8  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $86DB  BC                         SUB
  $86DC  A2 FF FF                   BYTE_STORE_far         $FFFF
  $86DF  D6 B9 86                   JUMP_abs               $86B9

; ============================================================
; sub $86E2   (frame_off=+0, body @ $86E7)
; ============================================================
  $86E7  0C                         LOADL_quick   ; inline operand = 12
  $86E8  8F 11                      BYTE_ADD_imm1          +17
  $86EA  D3                         BYTE_DEREF
  $86EB  8B 3F                      BYTE_LOADR_imm1        +63
  $86ED  DA                         AND
  $86EE  D5 00 00 08 00 25 87 05 87 25 87 25 ... SWITCH_contig          limit=8   ; .table 8 word targets (contiguous); SWITCH 0=>$8705 1=>$8725 2=>$8725 3=>$870B 4=>$8725 5=>$8725 6=>$871D 7=>$871D default=>$8725
 >$8705  3C                         PUSH_quick   ; inline operand = 12
  $8706  E9 56 86 02                CALL_abs_imm1          $8656 (place_win_officer_common) {bytecode}, $02
 >$870A  CF                         RETURN
 >$870B  3C                         PUSH_quick   ; inline operand = 12
  $870C  E9 78 85 02                CALL_abs_imm1          $8578 (place_win_officer_ruler) {bytecode}, $02
 >$8710  3C                         PUSH_quick   ; inline operand = 12
  $8711  E9 D5 AE 02                CALL_abs_imm1          $AED5 (officer_roster_node) {native}, $02
  $8715  B3                         PUSHL
  $8716  E9 2A AC 02                CALL_abs_imm1          $AC2A (mark_officer_processed) {bytecode}, $02
  $871A  D6 0A 87                   JUMP_abs               $870A
 >$871D  3C                         PUSH_quick   ; inline operand = 12
  $871E  E9 11 85 02                CALL_abs_imm1          $8511 (place_win_officer_wanderer) {bytecode}, $02
  $8722  D6 10 87                   JUMP_abs               $8710
 >$8725  3C                         PUSH_quick   ; inline operand = 12
  $8726  E9 D8 84 02                CALL_abs_imm1          $84D8 (place_win_officer_gen) {bytecode}, $02
  $872A  D6 10 87                   JUMP_abs               $8710

; ============================================================
; sub $872D   (frame_off=-4, body @ $8732)
; ============================================================
  $8732  61                         PUSH_qimm   ; inline operand = 1
  $8733  E9 F7 D1 02                CALL_abs_imm1          $D1F7 (list_walk_77ed) {bytecode}, $02
  $8737  D6 6A 87                   JUMP_abs               $876A
 >$873A  3B                         PUSH_quick   ; inline operand = 11
  $873B  E9 25 AA 02                CALL_abs_imm1          $AA25 (officer_flag80) {native}, $02
  $873F  D8 68 87                   JUMPF_abs              $8768
  $8742  3B                         PUSH_quick   ; inline operand = 11
  $8743  E9 12 AA 02                CALL_abs_imm1          $AA12 (officer_processed) {native}, $02
  $8747  D7 68 87                   JUMPT_abs              $8768
  $874A  AC 54 B2                   CALL_abs               $B254 (battle_attacker_officer) {native}
  $874D  1A                         LOADR_quick   ; inline operand = 10
  $874E  C0                         CMPEQ
  $874F  D8 58 87                   JUMPF_abs              $8758
  $8752  3A                         PUSH_quick   ; inline operand = 10
  $8753  E9 E2 86 02                CALL_abs_imm1          $86E2 (place_win_officer) {bytecode}, $02
  $8757  CF                         RETURN
 >$8758  0A                         LOADL_quick   ; inline operand = 10
  $8759  74                         ADD_qimm   ; inline operand = 4
  $875A  B3                         PUSHL
  $875B  8A FF 00                   LOADL_imm2             $00FF
  $875E  D4                         BYTE_POPSTORE
  $875F  3A                         PUSH_quick   ; inline operand = 10
  $8760  AC 74 B2                   CALL_abs               $B274 (battle_attacker_prefecture) {native}
  $8763  B3                         PUSHL
  $8764  E9 64 D9 04                CALL_abs_imm1          $D964 (try_unlink_0) {bytecode}, $04
 >$8768  0B                         LOADL_quick   ; inline operand = 11
  $8769  77                         ADD_qimm   ; inline operand = 7
 >$876A  2B                         STORE_quick   ; inline operand = 11
  $876B  0B                         LOADL_quick   ; inline operand = 11
  $876C  B0                         DEREF
  $876D  2A                         STORE_quick   ; inline operand = 10
  $876E  D7 3A 87                   JUMPT_abs              $873A
  $8771  CF                         RETURN

; ============================================================
; sub $8772   (frame_off=-6, body @ $8777)
; ============================================================
  $8777  AC 61 B2                   CALL_abs               $B261 (battle_defender_prefecture) {native}
  $877A  2B                         STORE_quick   ; inline operand = 11
  $877B  AC 74 B2                   CALL_abs               $B274 (battle_attacker_prefecture) {native}
  $877E  2A                         STORE_quick   ; inline operand = 10
  $877F  0B                         LOADL_quick   ; inline operand = 11
  $8780  1A                         LOADR_quick   ; inline operand = 10
  $8781  C1                         CMPNE
  $8782  D8 9F 87                   JUMPF_abs              $879F
  $8785  0C                         LOADL_quick   ; inline operand = 12
  $8786  73                         ADD_qimm   ; inline operand = 3
  $8787  D3                         BYTE_DEREF
  $8788  8B 12                      BYTE_LOADR_imm1        +18
  $878A  B5                         MULT
  $878B  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $878E  BB                         ADD
  $878F  B3                         PUSHL
  $8790  3B                         PUSH_quick   ; inline operand = 11
  $8791  E9 58 AA 04                CALL_abs_imm1          $AA58 (officer_serves_prefecture) {native}, $04
  $8795  D8 9F 87                   JUMPF_abs              $879F
  $8798  3C                         PUSH_quick   ; inline operand = 12
  $8799  3B                         PUSH_quick   ; inline operand = 11
  $879A  E9 B7 AC 04                CALL_abs_imm1          $ACB7 (relink_officer_to) {native}, $04
  $879E  CF                         RETURN
 >$879F  3C                         PUSH_quick   ; inline operand = 12
  $87A0  E9 74 AA 02                CALL_abs_imm1          $AA74 (find_adjacent_enemy_pref) {native}, $02
  $87A4  29                         STORE_quick   ; inline operand = 9
  $87A5  D8 B7 87                   JUMPF_abs              $87B7
  $87A8  39                         PUSH_quick   ; inline operand = 9
  $87A9  E9 A6 A9 02                CALL_abs_imm1          $A9A6 (prefecture_has_room) {native}, $02
  $87AD  D8 B7 87                   JUMPF_abs              $87B7
  $87B0  3C                         PUSH_quick   ; inline operand = 12
  $87B1  39                         PUSH_quick   ; inline operand = 9
  $87B2  E9 B7 AC 04                CALL_abs_imm1          $ACB7 (relink_officer_to) {native}, $04
  $87B6  CF                         RETURN
 >$87B7  3C                         PUSH_quick   ; inline operand = 12
  $87B8  3B                         PUSH_quick   ; inline operand = 11
  $87B9  E9 5C B1 04                CALL_abs_imm1          $B15C (strongest_neighbor_with_room) {native}, $04
  $87BD  29                         STORE_quick   ; inline operand = 9
  $87BE  D8 C8 87                   JUMPF_abs              $87C8
  $87C1  3C                         PUSH_quick   ; inline operand = 12
  $87C2  39                         PUSH_quick   ; inline operand = 9
  $87C3  E9 B7 AC 04                CALL_abs_imm1          $ACB7 (relink_officer_to) {native}, $04
  $87C7  CF                         RETURN
 >$87C8  3C                         PUSH_quick   ; inline operand = 12
  $87C9  61                         PUSH_qimm   ; inline operand = 1
  $87CA  E9 38 AC 04                CALL_abs_imm1          $AC38 (capture_officer) {native}, $04
  $87CE  CF                         RETURN

; ============================================================
; sub $87CF   (frame_off=-8, body @ $87D4)
; ============================================================
  $87D4  AC 61 B2                   CALL_abs               $B261 (battle_defender_prefecture) {native}
  $87D7  2B                         STORE_quick   ; inline operand = 11
  $87D8  AC 74 B2                   CALL_abs               $B274 (battle_attacker_prefecture) {native}
  $87DB  2A                         STORE_quick   ; inline operand = 10
  $87DC  0B                         LOADL_quick   ; inline operand = 11
  $87DD  1A                         LOADR_quick   ; inline operand = 10
  $87DE  C1                         CMPNE
  $87DF  D8 FC 87                   JUMPF_abs              $87FC
  $87E2  0C                         LOADL_quick   ; inline operand = 12
  $87E3  73                         ADD_qimm   ; inline operand = 3
  $87E4  D3                         BYTE_DEREF
  $87E5  8B 12                      BYTE_LOADR_imm1        +18
  $87E7  B5                         MULT
  $87E8  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $87EB  BB                         ADD
  $87EC  B3                         PUSHL
  $87ED  3B                         PUSH_quick   ; inline operand = 11
  $87EE  E9 58 AA 04                CALL_abs_imm1          $AA58 (officer_serves_prefecture) {native}, $04
  $87F2  D8 FC 87                   JUMPF_abs              $87FC
  $87F5  3C                         PUSH_quick   ; inline operand = 12
  $87F6  3B                         PUSH_quick   ; inline operand = 11
  $87F7  E9 B7 AC 04                CALL_abs_imm1          $ACB7 (relink_officer_to) {native}, $04
  $87FB  CF                         RETURN
 >$87FC  3C                         PUSH_quick   ; inline operand = 12
  $87FD  E9 74 AA 02                CALL_abs_imm1          $AA74 (find_adjacent_enemy_pref) {native}, $02
  $8801  29                         STORE_quick   ; inline operand = 9
  $8802  D8 14 88                   JUMPF_abs              $8814
  $8805  39                         PUSH_quick   ; inline operand = 9
  $8806  E9 A6 A9 02                CALL_abs_imm1          $A9A6 (prefecture_has_room) {native}, $02
  $880A  D8 31 88                   JUMPF_abs              $8831
  $880D  3C                         PUSH_quick   ; inline operand = 12
  $880E  39                         PUSH_quick   ; inline operand = 9
  $880F  E9 B7 AC 04                CALL_abs_imm1          $ACB7 (relink_officer_to) {native}, $04
  $8813  CF                         RETURN
 >$8814  3C                         PUSH_quick   ; inline operand = 12
  $8815  3B                         PUSH_quick   ; inline operand = 11
  $8816  E9 5C B1 04                CALL_abs_imm1          $B15C (strongest_neighbor_with_room) {native}, $04
  $881A  28                         STORE_quick   ; inline operand = 8
  $881B  D8 25 88                   JUMPF_abs              $8825
  $881E  3C                         PUSH_quick   ; inline operand = 12
  $881F  38                         PUSH_quick   ; inline operand = 8
  $8820  E9 B7 AC 04                CALL_abs_imm1          $ACB7 (relink_officer_to) {native}, $04
  $8824  CF                         RETURN
 >$8825  09                         LOADL_quick   ; inline operand = 9
  $8826  D8 31 88                   JUMPF_abs              $8831
  $8829  3C                         PUSH_quick   ; inline operand = 12
  $882A  39                         PUSH_quick   ; inline operand = 9
  $882B  61                         PUSH_qimm   ; inline operand = 1
  $882C  E9 20 AE 06                CALL_abs_imm1          $AE20 (capture_to_prefecture) {native}, $06
  $8830  CF                         RETURN
 >$8831  3C                         PUSH_quick   ; inline operand = 12
  $8832  3B                         PUSH_quick   ; inline operand = 11
  $8833  E9 01 B1 04                CALL_abs_imm1          $B101 (strongest_serving_neighbor) {native}, $04
  $8837  29                         STORE_quick   ; inline operand = 9
  $8838  D8 43 88                   JUMPF_abs              $8843
  $883B  3C                         PUSH_quick   ; inline operand = 12
  $883C  39                         PUSH_quick   ; inline operand = 9
  $883D  61                         PUSH_qimm   ; inline operand = 1
  $883E  E9 20 AE 06                CALL_abs_imm1          $AE20 (capture_to_prefecture) {native}, $06
  $8842  CF                         RETURN
 >$8843  3B                         PUSH_quick   ; inline operand = 11
  $8844  E9 6E AF 02                CALL_abs_imm1          $AF6E (best_empty_neighbor) {native}, $02
  $8848  28                         STORE_quick   ; inline operand = 8
  $8849  D8 53 88                   JUMPF_abs              $8853
  $884C  3C                         PUSH_quick   ; inline operand = 12
  $884D  38                         PUSH_quick   ; inline operand = 8
  $884E  E9 B7 AC 04                CALL_abs_imm1          $ACB7 (relink_officer_to) {native}, $04
  $8852  CF                         RETURN
 >$8853  3C                         PUSH_quick   ; inline operand = 12
  $8854  61                         PUSH_qimm   ; inline operand = 1
  $8855  E9 38 AC 04                CALL_abs_imm1          $AC38 (capture_officer) {native}, $04
  $8859  CF                         RETURN

; ============================================================
; sub $885A   (frame_off=-8, body @ $885F)
; ============================================================
  $885F  AC 61 B2                   CALL_abs               $B261 (battle_defender_prefecture) {native}
  $8862  29                         STORE_quick   ; inline operand = 9
  $8863  AC 74 B2                   CALL_abs               $B274 (battle_attacker_prefecture) {native}
  $8866  28                         STORE_quick   ; inline operand = 8
  $8867  09                         LOADL_quick   ; inline operand = 9
  $8868  18                         LOADR_quick   ; inline operand = 8
  $8869  C1                         CMPNE
  $886A  D8 7D 88                   JUMPF_abs              $887D
  $886D  3C                         PUSH_quick   ; inline operand = 12
  $886E  39                         PUSH_quick   ; inline operand = 9
  $886F  E9 58 AA 04                CALL_abs_imm1          $AA58 (officer_serves_prefecture) {native}, $04
  $8873  D8 7D 88                   JUMPF_abs              $887D
  $8876  3C                         PUSH_quick   ; inline operand = 12
  $8877  39                         PUSH_quick   ; inline operand = 9
  $8878  E9 B7 AC 04                CALL_abs_imm1          $ACB7 (relink_officer_to) {native}, $04
  $887C  CF                         RETURN
 >$887D  3C                         PUSH_quick   ; inline operand = 12
  $887E  38                         PUSH_quick   ; inline operand = 8
  $887F  E9 C1 AA 04                CALL_abs_imm1          $AAC1 (classify_flee_target) {native}, $04
  $8883  A2 FF FF                   BYTE_STORE_far         $FFFF
  $8886  0C                         LOADL_quick   ; inline operand = 12
  $8887  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $888A  BC                         SUB
  $888B  8B 12                      BYTE_LOADR_imm1        +18
  $888D  B8                         UDIV
  $888E  B3                         PUSHL
  $888F  E9 69 C1 02                CALL_abs_imm1          $C169 {native}, $02
  $8893  A2 FE FF                   BYTE_STORE_far         $FFFE
  $8896  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8899  8C FF 00                   LOADR_imm2             $00FF
  $889C  C0                         CMPEQ
  $889D  D7 AC 88                   JUMPT_abs              $88AC
  $88A0  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $88A3  8B 64                      BYTE_LOADR_imm1        +100
  $88A5  BA                         UMOD
  $88A6  8B 30                      BYTE_LOADR_imm1        +48
  $88A8  C8                         UCMPGT
  $88A9  D8 FD 88                   JUMPF_abs              $88FD
 >$88AC  3C                         PUSH_quick   ; inline operand = 12
  $88AD  38                         PUSH_quick   ; inline operand = 8
  $88AE  39                         PUSH_quick   ; inline operand = 9
  $88AF  E9 EA DA 06                CALL_abs_imm1          $DAEA (list_relink_u0_i4) {bytecode}, $06
  $88B3  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $88B6  D2                         LSHIFT1
  $88B7  8C 43 72                   LOADR_imm2             $7243 (lord_turn_flag)
  $88BA  BB                         ADD
  $88BB  B3                         PUSHL
  $88BC  41                         LOADL_qimm   ; inline operand = 1
  $88BD  B1                         POPSTORE
  $88BE  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $88C1  D2                         LSHIFT1
  $88C2  8C 59 72                   LOADR_imm2             $7259
  $88C5  BB                         ADD
  $88C6  B3                         PUSHL
  $88C7  40                         LOADL_qimm   ; inline operand = 0
  $88C8  B1                         POPSTORE
  $88C9  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $88CC  8C 6F 72                   LOADR_imm2             $726F
  $88CF  BB                         ADD
  $88D0  B3                         PUSHL
  $88D1  40                         LOADL_qimm   ; inline operand = 0
  $88D2  D4                         BYTE_POPSTORE
  $88D3  40                         LOADL_qimm   ; inline operand = 0
  $88D4  2A                         STORE_quick   ; inline operand = 10
 >$88D5  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $88D8  5B                         LOADR_qimm   ; inline operand = 11
  $88D9  B5                         MULT
  $88DA  1A                         LOADR_quick   ; inline operand = 10
  $88DB  BB                         ADD
  $88DC  8C C1 72                   LOADR_imm2             $72C1
  $88DF  BB                         ADD
  $88E0  B3                         PUSHL
  $88E1  40                         LOADL_qimm   ; inline operand = 0
  $88E2  D4                         BYTE_POPSTORE
  $88E3  0A                         LOADL_quick   ; inline operand = 10
  $88E4  5B                         LOADR_qimm   ; inline operand = 11
  $88E5  B5                         MULT
  $88E6  B3                         PUSHL
  $88E7  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $88EA  B4                         POPR
  $88EB  BB                         ADD
  $88EC  8C C1 72                   LOADR_imm2             $72C1
  $88EF  BB                         ADD
  $88F0  B3                         PUSHL
  $88F1  40                         LOADL_qimm   ; inline operand = 0
  $88F2  D4                         BYTE_POPSTORE
  $88F3  0A                         LOADL_quick   ; inline operand = 10
  $88F4  D0                         INC
  $88F5  2A                         STORE_quick   ; inline operand = 10
  $88F6  0A                         LOADL_quick   ; inline operand = 10
  $88F7  5B                         LOADR_qimm   ; inline operand = 11
  $88F8  C6                         UCMPLT
  $88F9  D7 D5 88                   JUMPT_abs              $88D5
  $88FC  CF                         RETURN
 >$88FD  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8900  8B 64                      BYTE_LOADR_imm1        +100
  $8902  B8                         UDIV
  $8903  D9 03 00 00 00 33 89 01 00 14 89 02 ... SWITCH_noncontig       count=3   ; .table 3 (key,target) + default (noncontiguous); SWITCH 0=>$8933 1=>$8914 2=>$8944 default=>$8933
 >$8914  89 64                      BYTE_LOADL_imm1        +100
  $8916  CD                         SWAP
  $8917  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $891A  BC                         SUB
  $891B  A2 FF FF                   BYTE_STORE_far         $FFFF
  $891E  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8921  8B 18                      BYTE_LOADR_imm1        +24
  $8923  B5                         MULT
  $8924  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $8927  BB                         ADD
  $8928  B3                         PUSHL
  $8929  E9 0C AF 02                CALL_abs_imm1          $AF0C (lowest_loyalty_officer) {native}, $02
  $892D  B3                         PUSHL
  $892E  61                         PUSH_qimm   ; inline operand = 1
  $892F  E9 38 AC 04                CALL_abs_imm1          $AC38 (capture_officer) {native}, $04
 >$8933  3C                         PUSH_quick   ; inline operand = 12
  $8934  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8937  8B 18                      BYTE_LOADR_imm1        +24
  $8939  B5                         MULT
  $893A  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $893D  BB                         ADD
  $893E  B3                         PUSHL
  $893F  E9 B7 AC 04                CALL_abs_imm1          $ACB7 (relink_officer_to) {native}, $04
  $8943  CF                         RETURN
 >$8944  8A C8 00                   LOADL_imm2             $00C8
  $8947  CD                         SWAP
  $8948  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $894B  BC                         SUB
  $894C  A2 FF FF                   BYTE_STORE_far         $FFFF
  $894F  D6 33 89                   JUMP_abs               $8933

; ============================================================
; sub $8952   (frame_off=-5, body @ $8957)
; ============================================================
  $8957  AC 61 B2                   CALL_abs               $B261 (battle_defender_prefecture) {native}
  $895A  85 FD                      STORE_near             $FD
  $895C  AC 74 B2                   CALL_abs               $B274 (battle_attacker_prefecture) {native}
  $895F  85 FB                      STORE_near             $FB
  $8961  81 FD                      LOADL_near             $FD
  $8963  83 FB                      LOADR_near             $FB
  $8965  C1                         CMPNE
  $8966  D8 85 89                   JUMPF_abs              $8985
  $8969  3C                         PUSH_quick   ; inline operand = 12
  $896A  87 FD                      PUSH_near              $FD
  $896C  E9 58 AA 04                CALL_abs_imm1          $AA58 (officer_serves_prefecture) {native}, $04
  $8970  D8 85 89                   JUMPF_abs              $8985
  $8973  3C                         PUSH_quick   ; inline operand = 12
  $8974  87 FD                      PUSH_near              $FD
  $8976  E9 B7 AC 04                CALL_abs_imm1          $ACB7 (relink_officer_to) {native}, $04
  $897A  3C                         PUSH_quick   ; inline operand = 12
  $897B  E9 D5 AE 02                CALL_abs_imm1          $AED5 (officer_roster_node) {native}, $02
  $897F  B3                         PUSHL
  $8980  E9 2A AC 02                CALL_abs_imm1          $AC2A (mark_officer_processed) {bytecode}, $02
  $8984  CF                         RETURN
 >$8985  3C                         PUSH_quick   ; inline operand = 12
  $8986  87 FB                      PUSH_near              $FB
  $8988  E9 C1 AA 04                CALL_abs_imm1          $AAC1 (classify_flee_target) {native}, $04
  $898C  A2 FF FF                   BYTE_STORE_far         $FFFF
  $898F  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8992  8C FF 00                   LOADR_imm2             $00FF
  $8995  C0                         CMPEQ
  $8996  D7 A5 89                   JUMPT_abs              $89A5
  $8999  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $899C  8B 64                      BYTE_LOADR_imm1        +100
  $899E  BA                         UMOD
  $899F  8B 30                      BYTE_LOADR_imm1        +48
  $89A1  C8                         UCMPGT
  $89A2  D8 AB 89                   JUMPF_abs              $89AB
 >$89A5  3C                         PUSH_quick   ; inline operand = 12
  $89A6  E9 3C AB 02                CALL_abs_imm1          $AB3C (release_officer_to_pool) {native}, $02
  $89AA  CF                         RETURN
 >$89AB  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $89AE  8B 64                      BYTE_LOADR_imm1        +100
  $89B0  B8                         UDIV
  $89B1  D9 03 00 00 00 E1 89 01 00 C2 89 02 ... SWITCH_noncontig       count=3   ; .table 3 (key,target) + default (noncontiguous); SWITCH 0=>$89E1 1=>$89C2 2=>$89FC default=>$89E1
 >$89C2  89 64                      BYTE_LOADL_imm1        +100
  $89C4  CD                         SWAP
  $89C5  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $89C8  BC                         SUB
  $89C9  A2 FF FF                   BYTE_STORE_far         $FFFF
  $89CC  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $89CF  8B 18                      BYTE_LOADR_imm1        +24
  $89D1  B5                         MULT
  $89D2  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $89D5  BB                         ADD
  $89D6  B3                         PUSHL
  $89D7  E9 0C AF 02                CALL_abs_imm1          $AF0C (lowest_loyalty_officer) {native}, $02
  $89DB  B3                         PUSHL
  $89DC  61                         PUSH_qimm   ; inline operand = 1
  $89DD  E9 38 AC 04                CALL_abs_imm1          $AC38 (capture_officer) {native}, $04
 >$89E1  3C                         PUSH_quick   ; inline operand = 12
  $89E2  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $89E5  8B 18                      BYTE_LOADR_imm1        +24
  $89E7  B5                         MULT
  $89E8  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $89EB  BB                         ADD
  $89EC  B3                         PUSHL
  $89ED  E9 B7 AC 04                CALL_abs_imm1          $ACB7 (relink_officer_to) {native}, $04
  $89F1  3C                         PUSH_quick   ; inline operand = 12
  $89F2  E9 D5 AE 02                CALL_abs_imm1          $AED5 (officer_roster_node) {native}, $02
  $89F6  B3                         PUSHL
  $89F7  E9 2A AC 02                CALL_abs_imm1          $AC2A (mark_officer_processed) {bytecode}, $02
  $89FB  CF                         RETURN
 >$89FC  8A C8 00                   LOADL_imm2             $00C8
  $89FF  CD                         SWAP
  $8A00  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8A03  BC                         SUB
  $8A04  A2 FF FF                   BYTE_STORE_far         $FFFF
  $8A07  D6 E1 89                   JUMP_abs               $89E1

; ============================================================
; sub $8A0A   (frame_off=+0, body @ $8A0F)
; ============================================================
  $8A0F  0C                         LOADL_quick   ; inline operand = 12
  $8A10  8F 11                      BYTE_ADD_imm1          +17
  $8A12  D3                         BYTE_DEREF
  $8A13  8B 3F                      BYTE_LOADR_imm1        +63
  $8A15  DA                         AND
  $8A16  D5 00 00 08 00 4A 8A 2D 8A 4A 8A 4A ... SWITCH_contig          limit=8   ; .table 8 word targets (contiguous); SWITCH 0=>$8A2D 1=>$8A4A 2=>$8A4A 3=>$8A32 4=>$8A4A 5=>$8A4A 6=>$8A42 7=>$8A42 default=>$8A4A
 >$8A2D  3C                         PUSH_quick   ; inline operand = 12
  $8A2E  E9 52 89 02                CALL_abs_imm1          $8952 (place_pl_officer_common) {bytecode}, $02
 >$8A32  3C                         PUSH_quick   ; inline operand = 12
  $8A33  E9 5A 88 02                CALL_abs_imm1          $885A (place_pl_officer_ruler) {bytecode}, $02
 >$8A37  3C                         PUSH_quick   ; inline operand = 12
  $8A38  E9 D5 AE 02                CALL_abs_imm1          $AED5 (officer_roster_node) {native}, $02
  $8A3C  B3                         PUSHL
  $8A3D  E9 2A AC 02                CALL_abs_imm1          $AC2A (mark_officer_processed) {bytecode}, $02
  $8A41  CF                         RETURN
 >$8A42  3C                         PUSH_quick   ; inline operand = 12
  $8A43  E9 CF 87 02                CALL_abs_imm1          $87CF (place_pl_officer_wanderer) {bytecode}, $02
  $8A47  D6 37 8A                   JUMP_abs               $8A37
 >$8A4A  3C                         PUSH_quick   ; inline operand = 12
  $8A4B  E9 72 87 02                CALL_abs_imm1          $8772 (place_pl_officer_gen) {bytecode}, $02
  $8A4F  D6 37 8A                   JUMP_abs               $8A37

; ============================================================
; sub $8A52   (frame_off=-4, body @ $8A57)
; ============================================================
  $8A57  61                         PUSH_qimm   ; inline operand = 1
  $8A58  E9 F7 D1 02                CALL_abs_imm1          $D1F7 (list_walk_77ed) {bytecode}, $02
  $8A5C  D6 6E 8A                   JUMP_abs               $8A6E
 >$8A5F  3B                         PUSH_quick   ; inline operand = 11
  $8A60  E9 12 AA 02                CALL_abs_imm1          $AA12 (officer_processed) {native}, $02
  $8A64  D7 6C 8A                   JUMPT_abs              $8A6C
  $8A67  3B                         PUSH_quick   ; inline operand = 11
  $8A68  E9 2A AC 02                CALL_abs_imm1          $AC2A (mark_officer_processed) {bytecode}, $02
 >$8A6C  0B                         LOADL_quick   ; inline operand = 11
  $8A6D  77                         ADD_qimm   ; inline operand = 7
 >$8A6E  2B                         STORE_quick   ; inline operand = 11
  $8A6F  0B                         LOADL_quick   ; inline operand = 11
  $8A70  B0                         DEREF
  $8A71  2A                         STORE_quick   ; inline operand = 10
  $8A72  D7 5F 8A                   JUMPT_abs              $8A5F
  $8A75  A5 DD 77                   BYTE_LOADL_abs         $77DD (battle_result)
  $8A78  D8 84 8A                   JUMPF_abs              $8A84
  $8A7B  A5 DD 77                   BYTE_LOADL_abs         $77DD (battle_result)
  $8A7E  51                         LOADR_qimm   ; inline operand = 1
  $8A7F  C1                         CMPNE
  $8A80  D8 84 8A                   JUMPF_abs              $8A84
  $8A83  CF                         RETURN
 >$8A84  60                         PUSH_qimm   ; inline operand = 0
  $8A85  E9 F7 D1 02                CALL_abs_imm1          $D1F7 (list_walk_77ed) {bytecode}, $02
  $8A89  D6 D8 8A                   JUMP_abs               $8AD8
 >$8A8C  3B                         PUSH_quick   ; inline operand = 11
  $8A8D  E9 12 AA 02                CALL_abs_imm1          $AA12 (officer_processed) {native}, $02
  $8A91  D7 D6 8A                   JUMPT_abs              $8AD6
  $8A94  3B                         PUSH_quick   ; inline operand = 11
  $8A95  E9 25 AA 02                CALL_abs_imm1          $AA25 (officer_flag80) {native}, $02
  $8A99  D8 D1 8A                   JUMPF_abs              $8AD1
  $8A9C  AC 47 B2                   CALL_abs               $B247 (battle_defender_officer) {native}
  $8A9F  1A                         LOADR_quick   ; inline operand = 10
  $8AA0  C0                         CMPEQ
  $8AA1  D8 AC 8A                   JUMPF_abs              $8AAC
  $8AA4  3A                         PUSH_quick   ; inline operand = 10
  $8AA5  E9 0A 8A 02                CALL_abs_imm1          $8A0A (place_pl_officer) {bytecode}, $02
  $8AA9  D6 D6 8A                   JUMP_abs               $8AD6
 >$8AAC  0A                         LOADL_quick   ; inline operand = 10
  $8AAD  74                         ADD_qimm   ; inline operand = 4
  $8AAE  B3                         PUSHL
  $8AAF  8A FF 00                   LOADL_imm2             $00FF
  $8AB2  D4                         BYTE_POPSTORE
  $8AB3  A4 66 7A                   LOADL_abs              $7A66 (player_side)
  $8AB6  D8 C5 8A                   JUMPF_abs              $8AC5
  $8AB9  3A                         PUSH_quick   ; inline operand = 10
  $8ABA  AC 74 B2                   CALL_abs               $B274 (battle_attacker_prefecture) {native}
  $8ABD  B3                         PUSHL
  $8ABE  E9 90 D9 04                CALL_abs_imm1          $D990 (try_unlink_4) {bytecode}, $04
  $8AC2  D6 D6 8A                   JUMP_abs               $8AD6
 >$8AC5  3A                         PUSH_quick   ; inline operand = 10
  $8AC6  AC 61 B2                   CALL_abs               $B261 (battle_defender_prefecture) {native}
  $8AC9  B3                         PUSHL
  $8ACA  E9 64 D9 04                CALL_abs_imm1          $D964 (try_unlink_0) {bytecode}, $04
  $8ACE  D6 D6 8A                   JUMP_abs               $8AD6
 >$8AD1  3A                         PUSH_quick   ; inline operand = 10
  $8AD2  E9 3C AB 02                CALL_abs_imm1          $AB3C (release_officer_to_pool) {native}, $02
 >$8AD6  0B                         LOADL_quick   ; inline operand = 11
  $8AD7  77                         ADD_qimm   ; inline operand = 7
 >$8AD8  2B                         STORE_quick   ; inline operand = 11
  $8AD9  0B                         LOADL_quick   ; inline operand = 11
  $8ADA  B0                         DEREF
  $8ADB  2A                         STORE_quick   ; inline operand = 10
  $8ADC  D7 8C 8A                   JUMPT_abs              $8A8C
  $8ADF  CF                         RETURN

; ============================================================
; sub $8AE0   (frame_off=+0, body @ $8AE5)
; ============================================================
  $8AE5  A5 DC 77                   BYTE_LOADL_abs         $77DC (battle_winner)
  $8AE8  51                         LOADR_qimm   ; inline operand = 1
  $8AE9  C0                         CMPEQ
  $8AEA  D8 F3 8A                   JUMPF_abs              $8AF3
  $8AED  AC 52 8A                   CALL_abs               $8A52 (process_pl_captives) {bytecode}
  $8AF0  D6 F6 8A                   JUMP_abs               $8AF6
 >$8AF3  AC 2D 87                   CALL_abs               $872D (process_win_captives) {bytecode}
 >$8AF6  CF                         RETURN

; ============================================================
; sub $8AF7   (frame_off=-5, body @ $8AFC)
; ============================================================
  $8AFC  A5 DC 77                   BYTE_LOADL_abs         $77DC (battle_winner)
  $8AFF  D7 36 8B                   JUMPT_abs              $8B36
  $8B02  61                         PUSH_qimm   ; inline operand = 1
  $8B03  E9 F7 D1 02                CALL_abs_imm1          $D1F7 (list_walk_77ed) {bytecode}, $02
  $8B07  D6 2C 8B                   JUMP_abs               $8B2C
 >$8B0A  81 FD                      LOADL_near             $FD
  $8B0C  72                         ADD_qimm   ; inline operand = 2
  $8B0D  D3                         BYTE_DEREF
  $8B0E  A2 FF FF                   BYTE_STORE_far         $FFFF
  $8B11  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8B14  8B 40                      BYTE_LOADR_imm1        +64
  $8B16  DA                         AND
  $8B17  D8 29 8B                   JUMPF_abs              $8B29
  $8B1A  87 FD                      PUSH_near              $FD
  $8B1C  E9 12 AA 02                CALL_abs_imm1          $AA12 (officer_processed) {native}, $02
  $8B20  D7 29 8B                   JUMPT_abs              $8B29
  $8B23  87 FB                      PUSH_near              $FB
  $8B25  E9 3C AB 02                CALL_abs_imm1          $AB3C (release_officer_to_pool) {native}, $02
 >$8B29  81 FD                      LOADL_near             $FD
  $8B2B  77                         ADD_qimm   ; inline operand = 7
 >$8B2C  85 FD                      STORE_near             $FD
  $8B2E  81 FD                      LOADL_near             $FD
  $8B30  B0                         DEREF
  $8B31  85 FB                      STORE_near             $FB
  $8B33  D7 0A 8B                   JUMPT_abs              $8B0A
 >$8B36  CF                         RETURN

; ============================================================
; sub $8B37   (frame_off=-10, body @ $8B3C)
; ============================================================
  $8B3C  41                         LOADL_qimm   ; inline operand = 1
  $8B3D  27                         STORE_quick   ; inline operand = 7
  $8B3E  60                         PUSH_qimm   ; inline operand = 0
  $8B3F  E9 4F DD 02                CALL_abs_imm1          $DD4F (list77df_elem) {bytecode}, $02
  $8B43  29                         STORE_quick   ; inline operand = 9
  $8B44  AC 74 B2                   CALL_abs               $B274 (battle_attacker_prefecture) {native}
  $8B47  28                         STORE_quick   ; inline operand = 8
  $8B48  60                         PUSH_qimm   ; inline operand = 0
  $8B49  E9 F7 D1 02                CALL_abs_imm1          $D1F7 (list_walk_77ed) {bytecode}, $02
  $8B4D  D6 96 8B                   JUMP_abs               $8B96
 >$8B50  0A                         LOADL_quick   ; inline operand = 10
  $8B51  8F 11                      BYTE_ADD_imm1          +17
  $8B53  D3                         BYTE_DEREF
  $8B54  8B 3F                      BYTE_LOADR_imm1        +63
  $8B56  DA                         AND
  $8B57  53                         LOADR_qimm   ; inline operand = 3
  $8B58  C0                         CMPEQ
  $8B59  D8 71 8B                   JUMPF_abs              $8B71
  $8B5C  0A                         LOADL_quick   ; inline operand = 10
  $8B5D  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $8B60  BC                         SUB
  $8B61  8B 12                      BYTE_LOADR_imm1        +18
  $8B63  B8                         UDIV
  $8B64  B3                         PUSHL
  $8B65  E9 69 C1 02                CALL_abs_imm1          $C169 {native}, $02
  $8B69  D2                         LSHIFT1
  $8B6A  8C 43 72                   LOADR_imm2             $7243 (lord_turn_flag)
  $8B6D  BB                         ADD
  $8B6E  B3                         PUSHL
  $8B6F  40                         LOADL_qimm   ; inline operand = 0
  $8B70  B1                         POPSTORE
 >$8B71  3B                         PUSH_quick   ; inline operand = 11
  $8B72  E9 12 AA 02                CALL_abs_imm1          $AA12 (officer_processed) {native}, $02
  $8B76  D7 94 8B                   JUMPT_abs              $8B94
  $8B79  A4 66 7A                   LOADL_abs              $7A66 (player_side)
  $8B7C  D8 89 8B                   JUMPF_abs              $8B89
  $8B7F  3A                         PUSH_quick   ; inline operand = 10
  $8B80  38                         PUSH_quick   ; inline operand = 8
  $8B81  38                         PUSH_quick   ; inline operand = 8
  $8B82  E9 21 DB 06                CALL_abs_imm1          $DB21 (list_relink_u4_i0) {bytecode}, $06
  $8B86  D6 8F 8B                   JUMP_abs               $8B8F
 >$8B89  3A                         PUSH_quick   ; inline operand = 10
  $8B8A  38                         PUSH_quick   ; inline operand = 8
  $8B8B  E9 B7 AC 04                CALL_abs_imm1          $ACB7 (relink_officer_to) {native}, $04
 >$8B8F  3B                         PUSH_quick   ; inline operand = 11
  $8B90  E9 2A AC 02                CALL_abs_imm1          $AC2A (mark_officer_processed) {bytecode}, $02
 >$8B94  0B                         LOADL_quick   ; inline operand = 11
  $8B95  77                         ADD_qimm   ; inline operand = 7
 >$8B96  2B                         STORE_quick   ; inline operand = 11
  $8B97  0B                         LOADL_quick   ; inline operand = 11
  $8B98  B0                         DEREF
  $8B99  2A                         STORE_quick   ; inline operand = 10
  $8B9A  D7 50 8B                   JUMPT_abs              $8B50
  $8B9D  38                         PUSH_quick   ; inline operand = 8
  $8B9E  8E 2F A2                   PUSH_imm2              $A22F
  $8BA1  8E F0 00                   PUSH_imm2              $00F0
  $8BA4  62                         PUSH_qimm   ; inline operand = 2
  $8BA5  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $8BA9  08                         LOADL_quick   ; inline operand = 8
  $8BAA  8F 13                      BYTE_ADD_imm1          +19
  $8BAC  B3                         PUSHL
  $8BAD  09                         LOADL_quick   ; inline operand = 9
  $8BAE  72                         ADD_qimm   ; inline operand = 2
  $8BAF  D3                         BYTE_DEREF
  $8BB0  D4                         BYTE_POPSTORE
  $8BB1  08                         LOADL_quick   ; inline operand = 8
  $8BB2  8F 14                      BYTE_ADD_imm1          +20
  $8BB4  B3                         PUSHL
  $8BB5  09                         LOADL_quick   ; inline operand = 9
  $8BB6  D0                         INC
  $8BB7  D3                         BYTE_DEREF
  $8BB8  D4                         BYTE_POPSTORE
  $8BB9  CF                         RETURN

; ============================================================
; sub $8BBA   (frame_off=-10, body @ $8BBF)
; ============================================================
  $8BBF  0C                         LOADL_quick   ; inline operand = 12
  $8BC0  D8 C7 8B                   JUMPF_abs              $8BC7
  $8BC3  0D                         LOADL_quick   ; inline operand = 13
  $8BC4  D7 C8 8B                   JUMPT_abs              $8BC8
 >$8BC7  CF                         RETURN
 >$8BC8  A5 DD 77                   BYTE_LOADL_abs         $77DD (battle_result)
  $8BCB  56                         LOADR_qimm   ; inline operand = 6
  $8BCC  C0                         CMPEQ
  $8BCD  D8 D1 8B                   JUMPF_abs              $8BD1
  $8BD0  CF                         RETURN
 >$8BD1  AC 74 B2                   CALL_abs               $B274 (battle_attacker_prefecture) {native}
  $8BD4  2A                         STORE_quick   ; inline operand = 10
  $8BD5  61                         PUSH_qimm   ; inline operand = 1
  $8BD6  E9 4F DD 02                CALL_abs_imm1          $DD4F (list77df_elem) {bytecode}, $02
  $8BDA  2B                         STORE_quick   ; inline operand = 11
  $8BDB  0B                         LOADL_quick   ; inline operand = 11
  $8BDC  75                         ADD_qimm   ; inline operand = 5
  $8BDD  B0                         DEREF
  $8BDE  29                         STORE_quick   ; inline operand = 9
  $8BDF  0A                         LOADL_quick   ; inline operand = 10
  $8BE0  76                         ADD_qimm   ; inline operand = 6
  $8BE1  B0                         DEREF
  $8BE2  28                         STORE_quick   ; inline operand = 8
  $8BE3  0D                         LOADL_quick   ; inline operand = 13
  $8BE4  79                         ADD_qimm   ; inline operand = 9
  $8BE5  D3                         BYTE_DEREF
  $8BE6  27                         STORE_quick   ; inline operand = 7
  $8BE7  8E C8 00                   PUSH_imm2              $00C8
  $8BEA  89 64                      BYTE_LOADL_imm1        +100
  $8BEC  17                         LOADR_quick   ; inline operand = 7
  $8BED  BC                         SUB
  $8BEE  B3                         PUSHL
  $8BEF  39                         PUSH_quick   ; inline operand = 9
  $8BF0  E9 3F E1 06                CALL_abs_imm1          $E13F (muldiv) {bytecode}, $06
  $8BF4  29                         STORE_quick   ; inline operand = 9
  $8BF5  8E C8 00                   PUSH_imm2              $00C8
  $8BF8  89 64                      BYTE_LOADL_imm1        +100
  $8BFA  17                         LOADR_quick   ; inline operand = 7
  $8BFB  BC                         SUB
  $8BFC  B3                         PUSHL
  $8BFD  38                         PUSH_quick   ; inline operand = 8
  $8BFE  E9 3F E1 06                CALL_abs_imm1          $E13F (muldiv) {bytecode}, $06
  $8C02  28                         STORE_quick   ; inline operand = 8
  $8C03  39                         PUSH_quick   ; inline operand = 9
  $8C04  0B                         LOADL_quick   ; inline operand = 11
  $8C05  75                         ADD_qimm   ; inline operand = 5
  $8C06  B3                         PUSHL
  $8C07  E9 75 E1 04                CALL_abs_imm1          $E175 (sub_word_saturating) {bytecode}, $04
  $8C0B  8E 0F 27                   PUSH_imm2              $270F
  $8C0E  39                         PUSH_quick   ; inline operand = 9
  $8C0F  0C                         LOADL_quick   ; inline operand = 12
  $8C10  78                         ADD_qimm   ; inline operand = 8
  $8C11  B3                         PUSHL
  $8C12  E9 63 E1 06                CALL_abs_imm1          $E163 (add_word_clamped) {bytecode}, $06
  $8C16  38                         PUSH_quick   ; inline operand = 8
  $8C17  0A                         LOADL_quick   ; inline operand = 10
  $8C18  76                         ADD_qimm   ; inline operand = 6
  $8C19  B3                         PUSHL
  $8C1A  E9 75 E1 04                CALL_abs_imm1          $E175 (sub_word_saturating) {bytecode}, $04
  $8C1E  8E 0F 27                   PUSH_imm2              $270F
  $8C21  38                         PUSH_quick   ; inline operand = 8
  $8C22  0C                         LOADL_quick   ; inline operand = 12
  $8C23  76                         ADD_qimm   ; inline operand = 6
  $8C24  B3                         PUSHL
  $8C25  E9 63 E1 06                CALL_abs_imm1          $E163 (add_word_clamped) {bytecode}, $06
  $8C29  CF                         RETURN

; ============================================================
; sub $8C2A   (frame_off=-2, body @ $8C2F)
; ============================================================
  $8C2F  40                         LOADL_qimm   ; inline operand = 0
  $8C30  2B                         STORE_quick   ; inline operand = 11
  $8C31  0D                         LOADL_quick   ; inline operand = 13
  $8C32  75                         ADD_qimm   ; inline operand = 5
  $8C33  D3                         BYTE_DEREF
  $8C34  B3                         PUSHL
  $8C35  0D                         LOADL_quick   ; inline operand = 13
  $8C36  7D                         ADD_qimm   ; inline operand = 13
  $8C37  D3                         BYTE_DEREF
  $8C38  90 96 00                   ADD_imm2               $0096
  $8C3B  B4                         POPR
  $8C3C  B5                         MULT
  $8C3D  8C C4 09                   LOADR_imm2             $09C4
  $8C40  C6                         UCMPLT
  $8C41  D8 5F 8C                   JUMPF_abs              $8C5F
  $8C44  6A                         PUSH_qimm   ; inline operand = 10
  $8C45  E9 97 DC 02                CALL_abs_imm1          $DC97 (roll_percent) {bytecode}, $02
  $8C49  D8 7D 8C                   JUMPF_abs              $8C7D
  $8C4C  3D                         PUSH_quick   ; inline operand = 13
  $8C4D  61                         PUSH_qimm   ; inline operand = 1
  $8C4E  E9 38 AC 04                CALL_abs_imm1          $AC38 (capture_officer) {native}, $04
  $8C52  3D                         PUSH_quick   ; inline operand = 13
  $8C53  E9 D5 AE 02                CALL_abs_imm1          $AED5 (officer_roster_node) {native}, $02
  $8C57  B3                         PUSHL
  $8C58  E9 2A AC 02                CALL_abs_imm1          $AC2A (mark_officer_processed) {bytecode}, $02
  $8C5C  D6 82 8C                   JUMP_abs               $8C82
 >$8C5F  8D 32                      BYTE_PUSH_imm1         +50
  $8C61  E9 97 DC 02                CALL_abs_imm1          $DC97 (roll_percent) {bytecode}, $02
  $8C65  D8 7D 8C                   JUMPF_abs              $8C7D
  $8C68  3D                         PUSH_quick   ; inline operand = 13
  $8C69  3C                         PUSH_quick   ; inline operand = 12
  $8C6A  E9 B7 AC 04                CALL_abs_imm1          $ACB7 (relink_officer_to) {native}, $04
  $8C6E  3D                         PUSH_quick   ; inline operand = 13
  $8C6F  E9 D5 AE 02                CALL_abs_imm1          $AED5 (officer_roster_node) {native}, $02
  $8C73  B3                         PUSHL
  $8C74  E9 2A AC 02                CALL_abs_imm1          $AC2A (mark_officer_processed) {bytecode}, $02
  $8C78  41                         LOADL_qimm   ; inline operand = 1
  $8C79  2B                         STORE_quick   ; inline operand = 11
  $8C7A  D6 82 8C                   JUMP_abs               $8C82
 >$8C7D  3D                         PUSH_quick   ; inline operand = 13
  $8C7E  E9 3C AB 02                CALL_abs_imm1          $AB3C (release_officer_to_pool) {native}, $02
 >$8C82  0B                         LOADL_quick   ; inline operand = 11
  $8C83  CF                         RETURN

; ============================================================
; sub $8C84   (frame_off=-14, body @ $8C89)
; ============================================================
  $8C89  40                         LOADL_qimm   ; inline operand = 0
  $8C8A  25                         STORE_quick   ; inline operand = 5
  $8C8B  AC 74 B2                   CALL_abs               $B274 (battle_attacker_prefecture) {native}
  $8C8E  2B                         STORE_quick   ; inline operand = 11
  $8C8F  AC 54 B2                   CALL_abs               $B254 (battle_attacker_officer) {native}
  $8C92  73                         ADD_qimm   ; inline operand = 3
  $8C93  D3                         BYTE_DEREF
  $8C94  8B 12                      BYTE_LOADR_imm1        +18
  $8C96  B5                         MULT
  $8C97  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $8C9A  BB                         ADD
  $8C9B  26                         STORE_quick   ; inline operand = 6
  $8C9C  36                         PUSH_quick   ; inline operand = 6
  $8C9D  3B                         PUSH_quick   ; inline operand = 11
  $8C9E  E9 BF B1 04                CALL_abs_imm1          $B1BF (best_neighbor_room_serving) {native}, $04
  $8CA2  2A                         STORE_quick   ; inline operand = 10
  $8CA3  D8 AA 8C                   JUMPF_abs              $8CAA
  $8CA6  0A                         LOADL_quick   ; inline operand = 10
  $8CA7  D6 AF 8C                   JUMP_abs               $8CAF
 >$8CAA  3B                         PUSH_quick   ; inline operand = 11
  $8CAB  E9 6E AF 02                CALL_abs_imm1          $AF6E (best_empty_neighbor) {native}, $02
 >$8CAF  29                         STORE_quick   ; inline operand = 9
  $8CB0  61                         PUSH_qimm   ; inline operand = 1
  $8CB1  E9 F7 D1 02                CALL_abs_imm1          $D1F7 (list_walk_77ed) {bytecode}, $02
  $8CB5  D6 DB 8C                   JUMP_abs               $8CDB
 >$8CB8  38                         PUSH_quick   ; inline operand = 8
  $8CB9  E9 12 AA 02                CALL_abs_imm1          $AA12 (officer_processed) {native}, $02
  $8CBD  D7 D9 8C                   JUMPT_abs              $8CD9
  $8CC0  38                         PUSH_quick   ; inline operand = 8
  $8CC1  E9 25 AA 02                CALL_abs_imm1          $AA25 (officer_flag80) {native}, $02
  $8CC5  D7 D9 8C                   JUMPT_abs              $8CD9
  $8CC8  37                         PUSH_quick   ; inline operand = 7
  $8CC9  E9 3A AA 02                CALL_abs_imm1          $AA3A (officer_in_pool) {native}, $02
  $8CCD  D7 D9 8C                   JUMPT_abs              $8CD9
  $8CD0  09                         LOADL_quick   ; inline operand = 9
  $8CD1  D7 F0 8C                   JUMPT_abs              $8CF0
 >$8CD4  37                         PUSH_quick   ; inline operand = 7
  $8CD5  E9 83 AC 02                CALL_abs_imm1          $AC83 (try_flee_or_capture) {native}, $02
 >$8CD9  08                         LOADL_quick   ; inline operand = 8
  $8CDA  77                         ADD_qimm   ; inline operand = 7
 >$8CDB  28                         STORE_quick   ; inline operand = 8
  $8CDC  08                         LOADL_quick   ; inline operand = 8
  $8CDD  B0                         DEREF
  $8CDE  27                         STORE_quick   ; inline operand = 7
  $8CDF  D7 B8 8C                   JUMPT_abs              $8CB8
  $8CE2  05                         LOADL_quick   ; inline operand = 5
  $8CE3  D8 EF 8C                   JUMPF_abs              $8CEF
  $8CE6  AC 54 B2                   CALL_abs               $B254 (battle_attacker_officer) {native}
  $8CE9  B3                         PUSHL
  $8CEA  39                         PUSH_quick   ; inline operand = 9
  $8CEB  E9 BA 8B 04                CALL_abs_imm1          $8BBA (transfer_supplies_to_victor) {bytecode}, $04
 >$8CEF  CF                         RETURN
 >$8CF0  39                         PUSH_quick   ; inline operand = 9
  $8CF1  E9 A6 A9 02                CALL_abs_imm1          $A9A6 (prefecture_has_room) {native}, $02
  $8CF5  D8 D4 8C                   JUMPF_abs              $8CD4
  $8CF8  37                         PUSH_quick   ; inline operand = 7
  $8CF9  39                         PUSH_quick   ; inline operand = 9
  $8CFA  E9 2A 8C 04                CALL_abs_imm1          $8C2A (roll_recruit_captive) {bytecode}, $04
  $8CFE  D8 D9 8C                   JUMPF_abs              $8CD9
  $8D01  41                         LOADL_qimm   ; inline operand = 1
  $8D02  25                         STORE_quick   ; inline operand = 5
  $8D03  D6 D9 8C                   JUMP_abs               $8CD9

; ============================================================
; sub $8D06   (frame_off=-82, body @ $8D0B)
; ============================================================
  $8D0B  DE B4 FF                   LEAL_far               $FFB4
  $8D0E  2A                         STORE_quick   ; inline operand = 10
  $8D0F  61                         PUSH_qimm   ; inline operand = 1
  $8D10  E9 F7 D1 02                CALL_abs_imm1          $D1F7 (list_walk_77ed) {bytecode}, $02
  $8D14  D6 42 8D                   JUMP_abs               $8D42
 >$8D17  3B                         PUSH_quick   ; inline operand = 11
  $8D18  E9 25 AA 02                CALL_abs_imm1          $AA25 (officer_flag80) {native}, $02
  $8D1C  D7 40 8D                   JUMPT_abs              $8D40
  $8D1F  3B                         PUSH_quick   ; inline operand = 11
  $8D20  E9 12 AA 02                CALL_abs_imm1          $AA12 (officer_processed) {native}, $02
  $8D24  D7 40 8D                   JUMPT_abs              $8D40
  $8D27  87 B2                      PUSH_near              $B2
  $8D29  E9 3A AA 02                CALL_abs_imm1          $AA3A (officer_in_pool) {native}, $02
  $8D2D  D7 40 8D                   JUMPT_abs              $8D40
  $8D30  AC 54 B2                   CALL_abs               $B254 (battle_attacker_officer) {native}
  $8D33  83 B2                      LOADR_near             $B2
  $8D35  C1                         CMPNE
  $8D36  D8 40 8D                   JUMPF_abs              $8D40
  $8D39  3A                         PUSH_quick   ; inline operand = 10
  $8D3A  81 B2                      LOADL_near             $B2
  $8D3C  B1                         POPSTORE
  $8D3D  0A                         LOADL_quick   ; inline operand = 10
  $8D3E  72                         ADD_qimm   ; inline operand = 2
  $8D3F  2A                         STORE_quick   ; inline operand = 10
 >$8D40  0B                         LOADL_quick   ; inline operand = 11
  $8D41  77                         ADD_qimm   ; inline operand = 7
 >$8D42  2B                         STORE_quick   ; inline operand = 11
  $8D43  0B                         LOADL_quick   ; inline operand = 11
  $8D44  B0                         DEREF
  $8D45  85 B2                      STORE_near             $B2
  $8D47  D7 17 8D                   JUMPT_abs              $8D17
  $8D4A  3A                         PUSH_quick   ; inline operand = 10
  $8D4B  40                         LOADL_qimm   ; inline operand = 0
  $8D4C  B1                         POPSTORE
  $8D4D  DE B4 FF                   LEAL_far               $FFB4
  $8D50  B3                         PUSHL
  $8D51  E9 21 AD 02                CALL_abs_imm1          $AD21 (sort_roster_by_men) {native}, $02
  $8D55  AC 54 B2                   CALL_abs               $B254 (battle_attacker_officer) {native}
  $8D58  85 B0                      STORE_near             $B0
  $8D5A  DE B4 FF                   LEAL_far               $FFB4
  $8D5D  D6 C2 8D                   JUMP_abs               $8DC2
 >$8D60  0A                         LOADL_quick   ; inline operand = 10
  $8D61  B0                         DEREF
  $8D62  85 B2                      STORE_near             $B2
  $8D64  A0 0B 00                   BYTE_LOADL_far         $000B
  $8D67  D5 FF FF 04 00 C0 8D 76 8D E0 8D E9 ... SWITCH_contig          limit=4   ; .table 4 word targets (contiguous); SWITCH 1=>$8D76 2=>$8DE0 3=>$8DE9 4=>$8E1E default=>$8DC0
 >$8D76  81 B0                      LOADL_near             $B0
  $8D78  74                         ADD_qimm   ; inline operand = 4
  $8D79  D3                         BYTE_DEREF
  $8D7A  8B 18                      BYTE_LOADR_imm1        +24
  $8D7C  B5                         MULT
  $8D7D  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $8D80  BB                         ADD
  $8D81  85 AE                      STORE_near             $AE
  $8D83  87 B2                      PUSH_near              $B2
  $8D85  E9 DC A9 02                CALL_abs_imm1          $A9DC (officer_battleworthy) {native}, $02
  $8D89  D8 C9 8D                   JUMPF_abs              $8DC9
  $8D8C  A5 F9 71                   BYTE_LOADL_abs         $71F9 (difficulty)
  $8D8F  55                         LOADR_qimm   ; inline operand = 5
  $8D90  B5                         MULT
  $8D91  8F 32                      BYTE_ADD_imm1          +50
  $8D93  B3                         PUSHL
  $8D94  E9 97 DC 02                CALL_abs_imm1          $DC97 (roll_percent) {bytecode}, $02
  $8D98  D8 C9 8D                   JUMPF_abs              $8DC9
  $8D9B  87 AE                      PUSH_near              $AE
  $8D9D  E9 A6 A9 02                CALL_abs_imm1          $A9A6 (prefecture_has_room) {native}, $02
  $8DA1  D8 C9 8D                   JUMPF_abs              $8DC9
  $8DA4  AC 74 B2                   CALL_abs               $B274 (battle_attacker_prefecture) {native}
  $8DA7  83 AE                      LOADR_near             $AE
  $8DA9  C1                         CMPNE
  $8DAA  D8 C9 8D                   JUMPF_abs              $8DC9
 >$8DAD  87 B2                      PUSH_near              $B2
  $8DAF  87 AE                      PUSH_near              $AE
  $8DB1  E9 B7 AC 04                CALL_abs_imm1          $ACB7 (relink_officer_to) {native}, $04
 >$8DB5  87 B2                      PUSH_near              $B2
  $8DB7  E9 D5 AE 02                CALL_abs_imm1          $AED5 (officer_roster_node) {native}, $02
  $8DBB  B3                         PUSHL
  $8DBC  E9 2A AC 02                CALL_abs_imm1          $AC2A (mark_officer_processed) {bytecode}, $02
 >$8DC0  0A                         LOADL_quick   ; inline operand = 10
  $8DC1  72                         ADD_qimm   ; inline operand = 2
 >$8DC2  2A                         STORE_quick   ; inline operand = 10
  $8DC3  0A                         LOADL_quick   ; inline operand = 10
  $8DC4  B0                         DEREF
  $8DC5  D7 60 8D                   JUMPT_abs              $8D60
  $8DC8  CF                         RETURN
 >$8DC9  A5 F9 71                   BYTE_LOADL_abs         $71F9 (difficulty)
  $8DCC  56                         LOADR_qimm   ; inline operand = 6
  $8DCD  B5                         MULT
  $8DCE  B3                         PUSHL
 >$8DCF  E9 97 DC 02                CALL_abs_imm1          $DC97 (roll_percent) {bytecode}, $02
 >$8DD3  D8 E0 8D                   JUMPF_abs              $8DE0
  $8DD6  87 B2                      PUSH_near              $B2
  $8DD8  61                         PUSH_qimm   ; inline operand = 1
  $8DD9  E9 38 AC 04                CALL_abs_imm1          $AC38 (capture_officer) {native}, $04
  $8DDD  D6 B5 8D                   JUMP_abs               $8DB5
 >$8DE0  87 B2                      PUSH_near              $B2
  $8DE2  E9 3C AB 02                CALL_abs_imm1          $AB3C (release_officer_to_pool) {native}, $02
  $8DE6  D6 C0 8D                   JUMP_abs               $8DC0
 >$8DE9  81 B0                      LOADL_near             $B0
  $8DEB  74                         ADD_qimm   ; inline operand = 4
  $8DEC  D3                         BYTE_DEREF
  $8DED  8B 18                      BYTE_LOADR_imm1        +24
  $8DEF  B5                         MULT
  $8DF0  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $8DF3  BB                         ADD
  $8DF4  85 AE                      STORE_near             $AE
  $8DF6  87 B2                      PUSH_near              $B2
  $8DF8  E9 DC A9 02                CALL_abs_imm1          $A9DC (officer_battleworthy) {native}, $02
  $8DFC  D8 1A 8E                   JUMPF_abs              $8E1A
  $8DFF  8D 32                      BYTE_PUSH_imm1         +50
  $8E01  E9 97 DC 02                CALL_abs_imm1          $DC97 (roll_percent) {bytecode}, $02
  $8E05  D8 1A 8E                   JUMPF_abs              $8E1A
  $8E08  87 AE                      PUSH_near              $AE
  $8E0A  E9 A6 A9 02                CALL_abs_imm1          $A9A6 (prefecture_has_room) {native}, $02
  $8E0E  D8 1A 8E                   JUMPF_abs              $8E1A
  $8E11  AC 74 B2                   CALL_abs               $B274 (battle_attacker_prefecture) {native}
  $8E14  83 AE                      LOADR_near             $AE
  $8E16  C1                         CMPNE
  $8E17  D7 AD 8D                   JUMPT_abs              $8DAD
 >$8E1A  6A                         PUSH_qimm   ; inline operand = 10
  $8E1B  D6 CF 8D                   JUMP_abs               $8DCF
 >$8E1E  87 B2                      PUSH_near              $B2
  $8E20  E9 F6 A9 02                CALL_abs_imm1          $A9F6 (officer_can_flee) {native}, $02
  $8E24  D6 D3 8D                   JUMP_abs               $8DD3

; ============================================================
; sub $8E27   (frame_off=-2, body @ $8E2C)
; ============================================================
  $8E2C  A5 DD 77                   BYTE_LOADL_abs         $77DD (battle_result)
  $8E2F  51                         LOADR_qimm   ; inline operand = 1
  $8E30  C0                         CMPEQ
  $8E31  D7 3C 8E                   JUMPT_abs              $8E3C
  $8E34  A5 DD 77                   BYTE_LOADL_abs         $77DD (battle_result)
  $8E37  56                         LOADR_qimm   ; inline operand = 6
  $8E38  C0                         CMPEQ
  $8E39  D8 47 8E                   JUMPF_abs              $8E47
 >$8E3C  3C                         PUSH_quick   ; inline operand = 12
  $8E3D  E9 D5 AE 02                CALL_abs_imm1          $AED5 (officer_roster_node) {native}, $02
  $8E41  B3                         PUSHL
  $8E42  E9 2A AC 02                CALL_abs_imm1          $AC2A (mark_officer_processed) {bytecode}, $02
  $8E46  CF                         RETURN
 >$8E47  3C                         PUSH_quick   ; inline operand = 12
  $8E48  E9 F6 A9 02                CALL_abs_imm1          $A9F6 (officer_can_flee) {native}, $02
  $8E4C  D7 55 8E                   JUMPT_abs              $8E55
  $8E4F  3C                         PUSH_quick   ; inline operand = 12
  $8E50  E9 3C AB 02                CALL_abs_imm1          $AB3C (release_officer_to_pool) {native}, $02
  $8E54  CF                         RETURN
 >$8E55  3C                         PUSH_quick   ; inline operand = 12
  $8E56  AC 74 B2                   CALL_abs               $B274 (battle_attacker_prefecture) {native}
  $8E59  B3                         PUSHL
  $8E5A  E9 C1 AA 04                CALL_abs_imm1          $AAC1 (classify_flee_target) {native}, $04
  $8E5E  A2 FF FF                   BYTE_STORE_far         $FFFF
  $8E61  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8E64  8C FF 00                   LOADR_imm2             $00FF
  $8E67  C0                         CMPEQ
  $8E68  D8 71 8E                   JUMPF_abs              $8E71
  $8E6B  3C                         PUSH_quick   ; inline operand = 12
  $8E6C  E9 3C AB 02                CALL_abs_imm1          $AB3C (release_officer_to_pool) {native}, $02
  $8E70  CF                         RETURN
 >$8E71  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8E74  8B 64                      BYTE_LOADR_imm1        +100
  $8E76  B8                         UDIV
  $8E77  A2 FE FF                   BYTE_STORE_far         $FFFE
  $8E7A  89 64                      BYTE_LOADL_imm1        +100
  $8E7C  CD                         SWAP
  $8E7D  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8E80  BA                         UMOD
  $8E81  A2 FF FF                   BYTE_STORE_far         $FFFF
  $8E84  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8E87  8B 31                      BYTE_LOADR_imm1        +49
  $8E89  C9                         UCMPGE
  $8E8A  D8 93 8E                   JUMPF_abs              $8E93
  $8E8D  3C                         PUSH_quick   ; inline operand = 12
  $8E8E  E9 3C AB 02                CALL_abs_imm1          $AB3C (release_officer_to_pool) {native}, $02
  $8E92  CF                         RETURN
 >$8E93  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $8E96  51                         LOADR_qimm   ; inline operand = 1
  $8E97  C0                         CMPEQ
  $8E98  D8 B0 8E                   JUMPF_abs              $8EB0
  $8E9B  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8E9E  8B 18                      BYTE_LOADR_imm1        +24
  $8EA0  B5                         MULT
  $8EA1  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $8EA4  BB                         ADD
  $8EA5  B3                         PUSHL
  $8EA6  E9 0C AF 02                CALL_abs_imm1          $AF0C (lowest_loyalty_officer) {native}, $02
  $8EAA  B3                         PUSHL
  $8EAB  61                         PUSH_qimm   ; inline operand = 1
  $8EAC  E9 38 AC 04                CALL_abs_imm1          $AC38 (capture_officer) {native}, $04
 >$8EB0  3C                         PUSH_quick   ; inline operand = 12
  $8EB1  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8EB4  8B 18                      BYTE_LOADR_imm1        +24
  $8EB6  B5                         MULT
  $8EB7  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $8EBA  BB                         ADD
  $8EBB  B3                         PUSHL
  $8EBC  E9 B7 AC 04                CALL_abs_imm1          $ACB7 (relink_officer_to) {native}, $04
  $8EC0  3C                         PUSH_quick   ; inline operand = 12
  $8EC1  E9 D5 AE 02                CALL_abs_imm1          $AED5 (officer_roster_node) {native}, $02
  $8EC5  B3                         PUSHL
  $8EC6  E9 2A AC 02                CALL_abs_imm1          $AC2A (mark_officer_processed) {bytecode}, $02
  $8ECA  CF                         RETURN

; ============================================================
; sub $8ECB   (frame_off=-4, body @ $8ED0)
; ============================================================
  $8ED0  A5 DD 77                   BYTE_LOADL_abs         $77DD (battle_result)
  $8ED3  51                         LOADR_qimm   ; inline operand = 1
  $8ED4  C0                         CMPEQ
  $8ED5  D7 E0 8E                   JUMPT_abs              $8EE0
  $8ED8  A5 DD 77                   BYTE_LOADL_abs         $77DD (battle_result)
  $8EDB  56                         LOADR_qimm   ; inline operand = 6
  $8EDC  C0                         CMPEQ
  $8EDD  D8 EB 8E                   JUMPF_abs              $8EEB
 >$8EE0  3C                         PUSH_quick   ; inline operand = 12
  $8EE1  E9 D5 AE 02                CALL_abs_imm1          $AED5 (officer_roster_node) {native}, $02
  $8EE5  B3                         PUSHL
  $8EE6  E9 2A AC 02                CALL_abs_imm1          $AC2A (mark_officer_processed) {bytecode}, $02
  $8EEA  CF                         RETURN
 >$8EEB  0C                         LOADL_quick   ; inline operand = 12
  $8EEC  75                         ADD_qimm   ; inline operand = 5
  $8EED  D3                         BYTE_DEREF
  $8EEE  5A                         LOADR_qimm   ; inline operand = 10
  $8EEF  C6                         UCMPLT
  $8EF0  D8 F9 8E                   JUMPF_abs              $8EF9
  $8EF3  3C                         PUSH_quick   ; inline operand = 12
  $8EF4  E9 3C AB 02                CALL_abs_imm1          $AB3C (release_officer_to_pool) {native}, $02
  $8EF8  CF                         RETURN
 >$8EF9  3C                         PUSH_quick   ; inline operand = 12
  $8EFA  AC 74 B2                   CALL_abs               $B274 (battle_attacker_prefecture) {native}
  $8EFD  B3                         PUSHL
  $8EFE  E9 C1 AA 04                CALL_abs_imm1          $AAC1 (classify_flee_target) {native}, $04
  $8F02  A2 FF FF                   BYTE_STORE_far         $FFFF
  $8F05  8C FF 00                   LOADR_imm2             $00FF
  $8F08  C0                         CMPEQ
  $8F09  D8 12 8F                   JUMPF_abs              $8F12
  $8F0C  3C                         PUSH_quick   ; inline operand = 12
  $8F0D  E9 3C AB 02                CALL_abs_imm1          $AB3C (release_officer_to_pool) {native}, $02
  $8F11  CF                         RETURN
 >$8F12  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8F15  8B 64                      BYTE_LOADR_imm1        +100
  $8F17  B8                         UDIV
  $8F18  A2 FE FF                   BYTE_STORE_far         $FFFE
  $8F1B  89 64                      BYTE_LOADL_imm1        +100
  $8F1D  CD                         SWAP
  $8F1E  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8F21  BA                         UMOD
  $8F22  A2 FF FF                   BYTE_STORE_far         $FFFF
  $8F25  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8F28  8B 31                      BYTE_LOADR_imm1        +49
  $8F2A  C9                         UCMPGE
  $8F2B  D8 34 8F                   JUMPF_abs              $8F34
  $8F2E  3C                         PUSH_quick   ; inline operand = 12
  $8F2F  E9 3C AB 02                CALL_abs_imm1          $AB3C (release_officer_to_pool) {native}, $02
  $8F33  CF                         RETURN
 >$8F34  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $8F37  51                         LOADR_qimm   ; inline operand = 1
  $8F38  C0                         CMPEQ
  $8F39  D8 51 8F                   JUMPF_abs              $8F51
  $8F3C  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8F3F  8B 18                      BYTE_LOADR_imm1        +24
  $8F41  B5                         MULT
  $8F42  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $8F45  BB                         ADD
  $8F46  B3                         PUSHL
  $8F47  E9 0C AF 02                CALL_abs_imm1          $AF0C (lowest_loyalty_officer) {native}, $02
  $8F4B  B3                         PUSHL
  $8F4C  61                         PUSH_qimm   ; inline operand = 1
  $8F4D  E9 38 AC 04                CALL_abs_imm1          $AC38 (capture_officer) {native}, $04
 >$8F51  A5 F9 71                   BYTE_LOADL_abs         $71F9 (difficulty)
  $8F54  55                         LOADR_qimm   ; inline operand = 5
  $8F55  B5                         MULT
  $8F56  8F 4B                      BYTE_ADD_imm1          +75
  $8F58  B3                         PUSHL
  $8F59  E9 97 DC 02                CALL_abs_imm1          $DC97 (roll_percent) {bytecode}, $02
  $8F5D  D8 7D 8F                   JUMPF_abs              $8F7D
  $8F60  3C                         PUSH_quick   ; inline operand = 12
  $8F61  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8F64  8B 18                      BYTE_LOADR_imm1        +24
  $8F66  B5                         MULT
  $8F67  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $8F6A  BB                         ADD
  $8F6B  B3                         PUSHL
  $8F6C  E9 B7 AC 04                CALL_abs_imm1          $ACB7 (relink_officer_to) {native}, $04
  $8F70  3C                         PUSH_quick   ; inline operand = 12
  $8F71  E9 D5 AE 02                CALL_abs_imm1          $AED5 (officer_roster_node) {native}, $02
  $8F75  B3                         PUSHL
  $8F76  E9 2A AC 02                CALL_abs_imm1          $AC2A (mark_officer_processed) {bytecode}, $02
  $8F7A  D6 82 8F                   JUMP_abs               $8F82
 >$8F7D  3C                         PUSH_quick   ; inline operand = 12
  $8F7E  E9 3C AB 02                CALL_abs_imm1          $AB3C (release_officer_to_pool) {native}, $02
 >$8F82  CF                         RETURN

; ============================================================
; sub $8F83   (frame_off=-4, body @ $8F88)
; ============================================================
  $8F88  AC 54 B2                   CALL_abs               $B254 (battle_attacker_officer) {native}
  $8F8B  2A                         STORE_quick   ; inline operand = 10
  $8F8C  3A                         PUSH_quick   ; inline operand = 10
  $8F8D  E9 D5 AE 02                CALL_abs_imm1          $AED5 (officer_roster_node) {native}, $02
  $8F91  2B                         STORE_quick   ; inline operand = 11
  $8F92  0A                         LOADL_quick   ; inline operand = 10
  $8F93  8F 11                      BYTE_ADD_imm1          +17
  $8F95  D3                         BYTE_DEREF
  $8F96  8B 3F                      BYTE_LOADR_imm1        +63
  $8F98  DA                         AND
  $8F99  D9 02 00 00 00 A6 8F 03 00 E1 8F 06 ... SWITCH_noncontig       count=2   ; .table 2 (key,target) + default (noncontiguous); SWITCH 0=>$8FA6 3=>$8FE1 default=>$9006
 >$8FA6  3B                         PUSH_quick   ; inline operand = 11
  $8FA7  E9 12 AA 02                CALL_abs_imm1          $AA12 (officer_processed) {native}, $02
  $8FAB  D7 BB 8F                   JUMPT_abs              $8FBB
  $8FAE  3A                         PUSH_quick   ; inline operand = 10
  $8FAF  E9 3A AA 02                CALL_abs_imm1          $AA3A (officer_in_pool) {native}, $02
  $8FB3  D7 BB 8F                   JUMPT_abs              $8FBB
  $8FB6  3A                         PUSH_quick   ; inline operand = 10
  $8FB7  E9 CB 8E 02                CALL_abs_imm1          $8ECB (recruit_captive_common) {bytecode}, $02
 >$8FBB  3A                         PUSH_quick   ; inline operand = 10
  $8FBC  E9 3A AA 02                CALL_abs_imm1          $AA3A (officer_in_pool) {native}, $02
  $8FC0  D7 D9 8F                   JUMPT_abs              $8FD9
  $8FC3  61                         PUSH_qimm   ; inline operand = 1
 >$8FC4  E9 06 8D 02                CALL_abs_imm1          $8D06 (distribute_captives) {bytecode}, $02
  $8FC8  3A                         PUSH_quick   ; inline operand = 10
  $8FC9  0A                         LOADL_quick   ; inline operand = 10
  $8FCA  74                         ADD_qimm   ; inline operand = 4
  $8FCB  D3                         BYTE_DEREF
  $8FCC  8B 18                      BYTE_LOADR_imm1        +24
  $8FCE  B5                         MULT
  $8FCF  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $8FD2  BB                         ADD
  $8FD3  B3                         PUSHL
  $8FD4  E9 BA 8B 04                CALL_abs_imm1          $8BBA (transfer_supplies_to_victor) {bytecode}, $04
 >$8FD8  CF                         RETURN
 >$8FD9  62                         PUSH_qimm   ; inline operand = 2
 >$8FDA  E9 06 8D 02                CALL_abs_imm1          $8D06 (distribute_captives) {bytecode}, $02
  $8FDE  D6 D8 8F                   JUMP_abs               $8FD8
 >$8FE1  3B                         PUSH_quick   ; inline operand = 11
  $8FE2  E9 12 AA 02                CALL_abs_imm1          $AA12 (officer_processed) {native}, $02
  $8FE6  D7 F6 8F                   JUMPT_abs              $8FF6
  $8FE9  3A                         PUSH_quick   ; inline operand = 10
  $8FEA  E9 3A AA 02                CALL_abs_imm1          $AA3A (officer_in_pool) {native}, $02
  $8FEE  D7 F6 8F                   JUMPT_abs              $8FF6
  $8FF1  3A                         PUSH_quick   ; inline operand = 10
  $8FF2  E9 27 8E 02                CALL_abs_imm1          $8E27 (recruit_captive_wanderer) {bytecode}, $02
 >$8FF6  3A                         PUSH_quick   ; inline operand = 10
  $8FF7  E9 3A AA 02                CALL_abs_imm1          $AA3A (officer_in_pool) {native}, $02
  $8FFB  D7 02 90                   JUMPT_abs              $9002
  $8FFE  63                         PUSH_qimm   ; inline operand = 3
  $8FFF  D6 C4 8F                   JUMP_abs               $8FC4
 >$9002  64                         PUSH_qimm   ; inline operand = 4
  $9003  D6 DA 8F                   JUMP_abs               $8FDA
 >$9006  AC 84 8C                   CALL_abs               $8C84 (recruit_defeated_officers) {bytecode}
  $9009  D6 D8 8F                   JUMP_abs               $8FD8

; ============================================================
; sub $900C   (frame_off=+0, body @ $9011)
; ============================================================
  $9011  A5 DD 77                   BYTE_LOADL_abs         $77DD (battle_result)
  $9014  D5 FE FF 05 00 2D 90 3B 90 25 90 2D ... SWITCH_contig          limit=5   ; .table 5 word targets (contiguous); SWITCH 2=>$903B 3=>$9025 4=>$902D 5=>$9031 6=>$9035 default=>$902D
 >$9025  6F                         PUSH_qimm   ; inline operand = 15
 >$9026  E9 44 AE 02                CALL_abs_imm1          $AE44 (rout_officers) {native}, $02
  $902A  D6 3E 90                   JUMP_abs               $903E
 >$902D  60                         PUSH_qimm   ; inline operand = 0
  $902E  D6 26 90                   JUMP_abs               $9026
 >$9031  6A                         PUSH_qimm   ; inline operand = 10
  $9032  D6 26 90                   JUMP_abs               $9026
 >$9035  A5 DC 77                   BYTE_LOADL_abs         $77DC (battle_winner)
  $9038  D7 2D 90                   JUMPT_abs              $902D
 >$903B  AC 83 8F                   CALL_abs               $8F83 (process_defeated_leader) {bytecode}
 >$903E  CF                         RETURN

; ============================================================
; sub $903F   (frame_off=+0, body @ $9044)
; ============================================================
  $9044  A5 DD 77                   BYTE_LOADL_abs         $77DD (battle_result)
  $9047  D9 02 00 00 00 54 90 01 00 54 90 61 ... SWITCH_noncontig       count=2   ; .table 2 (key,target) + default (noncontiguous); SWITCH 0=>$9054 1=>$9054 default=>$9061
 >$9054  A5 DC 77                   BYTE_LOADL_abs         $77DC (battle_winner)
  $9057  D7 60 90                   JUMPT_abs              $9060
  $905A  AC 83 8F                   CALL_abs               $8F83 (process_defeated_leader) {bytecode}
 >$905D  AC 37 8B                   CALL_abs               $8B37 (install_new_ruler) {bytecode}
 >$9060  CF                         RETURN
 >$9061  AC 0C 90                   CALL_abs               $900C (dispatch_by_result) {bytecode}
  $9064  A5 DC 77                   BYTE_LOADL_abs         $77DC (battle_winner)
  $9067  D7 60 90                   JUMPT_abs              $9060
  $906A  D6 5D 90                   JUMP_abs               $905D

; ============================================================
; sub $906D   (frame_off=-5, body @ $9072)
; ============================================================
  $9072  0C                         LOADL_quick   ; inline operand = 12
  $9073  D5 00 00 06 00 E3 90 86 90 C5 90 CB ... SWITCH_contig          limit=6   ; .table 6 word targets (contiguous); SWITCH 0=>$9086 1=>$90C5 2=>$90CB 3=>$90D1 4=>$90D7 5=>$90DD default=>$90E3
 >$9086  8A 61 B5                   LOADL_imm2             $B561
 >$9089  2B                         STORE_quick   ; inline operand = 11
  $908A  61                         PUSH_qimm   ; inline operand = 1
  $908B  DE FB FF                   LEAL_far               $FFFB
  $908E  B3                         PUSHL
  $908F  0D                         LOADL_quick   ; inline operand = 13
  $9090  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $9093  BC                         SUB
  $9094  8B 12                      BYTE_LOADR_imm1        +18
  $9096  B8                         UDIV
  $9097  8B 18                      BYTE_LOADR_imm1        +24
  $9099  B5                         MULT
  $909A  8C 17 80                   LOADR_imm2             $8017
  $909D  BB                         ADD
  $909E  B3                         PUSHL
  $909F  8E FB 00                   PUSH_imm2              $00FB
  $90A2  61                         PUSH_qimm   ; inline operand = 1
  $90A3  E9 DC F2 0A                CALL_abs_imm1          $F2DC (memcpy_banked) {native}, $0A
  $90A7  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $90AA  8C 80 00                   LOADR_imm2             $0080
  $90AD  DA                         AND
  $90AE  D8 05 91                   JUMPF_abs              $9105
  $90B1  62                         PUSH_qimm   ; inline operand = 2
  $90B2  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $90B6  B3                         PUSHL
  $90B7  3D                         PUSH_quick   ; inline operand = 13
  $90B8  E9 E4 D4 02                CALL_abs_imm1          $D4E4 (get_char_field16) {bytecode}, $02
  $90BC  D2                         LSHIFT1
  $90BD  B4                         POPR
  $90BE  BB                         ADD
  $90BF  D2                         LSHIFT1
  $90C0  1B                         LOADR_quick   ; inline operand = 11
  $90C1  BB                         ADD
  $90C2  D6 08 91                   JUMP_abs               $9108
 >$90C5  8A 9F B6                   LOADL_imm2             $B69F
  $90C8  D6 89 90                   JUMP_abs               $9089
 >$90CB  8A 10 B8                   LOADL_imm2             $B810
  $90CE  D6 89 90                   JUMP_abs               $9089
 >$90D1  8A 61 B9                   LOADL_imm2             $B961
  $90D4  D6 89 90                   JUMP_abs               $9089
 >$90D7  8A 96 BA                   LOADL_imm2             $BA96
  $90DA  D6 89 90                   JUMP_abs               $9089
 >$90DD  8A 0A B4                   LOADL_imm2             $B40A
  $90E0  D6 89 90                   JUMP_abs               $9089
 >$90E3  8A EF BB                   LOADL_imm2             $BBEF
  $90E6  2B                         STORE_quick   ; inline operand = 11
  $90E7  8E F8 00                   PUSH_imm2              $00F8
  $90EA  8E A2 B9                   PUSH_imm2              $B9A2 (msg_l_devote_mylife_to_charity)
  $90ED  8E 30 B9                   PUSH_imm2              $B930 (msg_don_t_tie_me_up)
  $90F0  66                         PUSH_qimm   ; inline operand = 6
  $90F1  8D 13                      BYTE_PUSH_imm1         +19
  $90F3  67                         PUSH_qimm   ; inline operand = 7
  $90F4  69                         PUSH_qimm   ; inline operand = 9
  $90F5  68                         PUSH_qimm   ; inline operand = 8
  $90F6  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $90FA  0B                         LOADL_quick   ; inline operand = 11
  $90FB  B0                         DEREF
  $90FC  B3                         PUSHL
  $90FD  AA 14 BC                   PUSH_abs               $BC14
  $9100  E9 87 C6 04                CALL_abs_imm1          $C687 (draw_format) {bytecode}, $04
  $9104  CF                         RETURN
 >$9105  0B                         LOADL_quick   ; inline operand = 11
  $9106  8F 14                      BYTE_ADD_imm1          +20
 >$9108  2A                         STORE_quick   ; inline operand = 10
  $9109  8E F8 00                   PUSH_imm2              $00F8
  $910C  8E A2 B9                   PUSH_imm2              $B9A2 (msg_l_devote_mylife_to_charity)
  $910F  8E 30 B9                   PUSH_imm2              $B930 (msg_don_t_tie_me_up)
  $9112  66                         PUSH_qimm   ; inline operand = 6
  $9113  8D 13                      BYTE_PUSH_imm1         +19
  $9115  67                         PUSH_qimm   ; inline operand = 7
  $9116  69                         PUSH_qimm   ; inline operand = 9
  $9117  68                         PUSH_qimm   ; inline operand = 8
  $9118  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $911C  0A                         LOADL_quick   ; inline operand = 10
  $911D  B0                         DEREF
  $911E  B3                         PUSHL
  $911F  AA 14 BC                   PUSH_abs               $BC14
  $9122  E9 87 C6 04                CALL_abs_imm1          $C687 (draw_format) {bytecode}, $04
  $9126  CF                         RETURN

; ============================================================
; sub $9127   (frame_off=-18, body @ $912C)
; ============================================================
  $912C  40                         LOADL_qimm   ; inline operand = 0
  $912D  2A                         STORE_quick   ; inline operand = 10
  $912E  0D                         LOADL_quick   ; inline operand = 13
  $912F  73                         ADD_qimm   ; inline operand = 3
  $9130  D3                         BYTE_DEREF
  $9131  8B 12                      BYTE_LOADR_imm1        +18
  $9133  B5                         MULT
  $9134  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $9137  BB                         ADD
  $9138  28                         STORE_quick   ; inline operand = 8
  $9139  0D                         LOADL_quick   ; inline operand = 13
  $913A  8F 11                      BYTE_ADD_imm1          +17
  $913C  D3                         BYTE_DEREF
  $913D  8B 3F                      BYTE_LOADR_imm1        +63
  $913F  DA                         AND
  $9140  54                         LOADR_qimm   ; inline operand = 4
  $9141  C0                         CMPEQ
  $9142  D8 49 91                   JUMPF_abs              $9149
  $9145  65                         PUSH_qimm   ; inline operand = 5
  $9146  D6 56 91                   JUMP_abs               $9156
 >$9149  0D                         LOADL_quick   ; inline operand = 13
  $914A  8F 11                      BYTE_ADD_imm1          +17
  $914C  D3                         BYTE_DEREF
  $914D  8B 3F                      BYTE_LOADR_imm1        +63
  $914F  DA                         AND
  $9150  51                         LOADR_qimm   ; inline operand = 1
  $9151  C0                         CMPEQ
  $9152  D8 5B 91                   JUMPF_abs              $915B
  $9155  62                         PUSH_qimm   ; inline operand = 2
 >$9156  3D                         PUSH_quick   ; inline operand = 13
  $9157  E9 18 D2 04                CALL_abs_imm1          $D218 (set_officer_type) {bytecode}, $04
 >$915B  DE EE FF                   LEAL_far               $FFEE
  $915E  B3                         PUSHL
  $915F  3C                         PUSH_quick   ; inline operand = 12
  $9160  8E 4F A0                   PUSH_imm2              $A04F
  $9163  8E F0 00                   PUSH_imm2              $00F0
  $9166  62                         PUSH_qimm   ; inline operand = 2
  $9167  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
  $916B  DE EE FF                   LEAL_far               $FFEE
  $916E  D6 AA 91                   JUMP_abs               $91AA
 >$9171  07                         LOADL_quick   ; inline operand = 7
  $9172  D3                         BYTE_DEREF
  $9173  8B 18                      BYTE_LOADR_imm1        +24
  $9175  B5                         MULT
  $9176  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $9179  BB                         ADD
  $917A  2B                         STORE_quick   ; inline operand = 11
  $917B  0B                         LOADL_quick   ; inline operand = 11
  $917C  8F 16                      BYTE_ADD_imm1          +22
  $917E  B0                         DEREF
  $917F  29                         STORE_quick   ; inline operand = 9
  $9180  09                         LOADL_quick   ; inline operand = 9
  $9181  D8 A8 91                   JUMPF_abs              $91A8
  $9184  3B                         PUSH_quick   ; inline operand = 11
  $9185  E9 A6 A9 02                CALL_abs_imm1          $A9A6 (prefecture_has_room) {native}, $02
  $9189  D8 A8 91                   JUMPF_abs              $91A8
  $918C  09                         LOADL_quick   ; inline operand = 9
  $918D  18                         LOADR_quick   ; inline operand = 8
  $918E  C0                         CMPEQ
  $918F  D8 97 91                   JUMPF_abs              $9197
  $9192  0B                         LOADL_quick   ; inline operand = 11
  $9193  2A                         STORE_quick   ; inline operand = 10
  $9194  D6 B4 91                   JUMP_abs               $91B4
 >$9197  09                         LOADL_quick   ; inline operand = 9
  $9198  73                         ADD_qimm   ; inline operand = 3
  $9199  D3                         BYTE_DEREF
  $919A  8B 12                      BYTE_LOADR_imm1        +18
  $919C  B5                         MULT
  $919D  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $91A0  BB                         ADD
  $91A1  18                         LOADR_quick   ; inline operand = 8
  $91A2  C0                         CMPEQ
  $91A3  D8 A8 91                   JUMPF_abs              $91A8
  $91A6  0B                         LOADL_quick   ; inline operand = 11
  $91A7  2A                         STORE_quick   ; inline operand = 10
 >$91A8  07                         LOADL_quick   ; inline operand = 7
  $91A9  D0                         INC
 >$91AA  27                         STORE_quick   ; inline operand = 7
  $91AB  07                         LOADL_quick   ; inline operand = 7
  $91AC  D3                         BYTE_DEREF
  $91AD  8C FF 00                   LOADR_imm2             $00FF
  $91B0  C1                         CMPNE
  $91B1  D7 71 91                   JUMPT_abs              $9171
 >$91B4  0A                         LOADL_quick   ; inline operand = 10
  $91B5  D8 BF 91                   JUMPF_abs              $91BF
  $91B8  3D                         PUSH_quick   ; inline operand = 13
  $91B9  3A                         PUSH_quick   ; inline operand = 10
  $91BA  E9 95 DB 04                CALL_abs_imm1          $DB95 (list_prepend_i0) {bytecode}, $04
  $91BE  CF                         RETURN
 >$91BF  3D                         PUSH_quick   ; inline operand = 13
  $91C0  60                         PUSH_qimm   ; inline operand = 0
  $91C1  E9 38 AC 04                CALL_abs_imm1          $AC38 (capture_officer) {native}, $04
  $91C5  CF                         RETURN

; ============================================================
; sub $91C6   (frame_off=-6, body @ $91CB)
; ============================================================
  $91CB  0C                         LOADL_quick   ; inline operand = 12
  $91CC  73                         ADD_qimm   ; inline operand = 3
  $91CD  D3                         BYTE_DEREF
  $91CE  8B 12                      BYTE_LOADR_imm1        +18
  $91D0  B5                         MULT
  $91D1  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $91D4  BB                         ADD
  $91D5  29                         STORE_quick   ; inline operand = 9
  $91D6  09                         LOADL_quick   ; inline operand = 9
  $91D7  8F 11                      BYTE_ADD_imm1          +17
  $91D9  D3                         BYTE_DEREF
  $91DA  8B 3F                      BYTE_LOADR_imm1        +63
  $91DC  DA                         AND
  $91DD  A2 FE FF                   BYTE_STORE_far         $FFFE
  $91E0  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $91E3  8B 20                      BYTE_LOADR_imm1        +32
  $91E5  C0                         CMPEQ
  $91E6  D7 F2 91                   JUMPT_abs              $91F2
  $91E9  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $91EC  8B 21                      BYTE_LOADR_imm1        +33
  $91EE  C0                         CMPEQ
  $91EF  D8 F9 91                   JUMPF_abs              $91F9
 >$91F2  3C                         PUSH_quick   ; inline operand = 12
  $91F3  60                         PUSH_qimm   ; inline operand = 0
  $91F4  E9 38 AC 04                CALL_abs_imm1          $AC38 (capture_officer) {native}, $04
  $91F8  CF                         RETURN
 >$91F9  09                         LOADL_quick   ; inline operand = 9
  $91FA  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $91FD  BC                         SUB
  $91FE  8B 12                      BYTE_LOADR_imm1        +18
  $9200  B8                         UDIV
  $9201  B3                         PUSHL
  $9202  E9 69 C1 02                CALL_abs_imm1          $C169 {native}, $02
  $9206  D2                         LSHIFT1
  $9207  8C 43 72                   LOADR_imm2             $7243 (lord_turn_flag)
  $920A  BB                         ADD
  $920B  B0                         DEREF
  $920C  D8 20 92                   JUMPF_abs              $9220
  $920F  3C                         PUSH_quick   ; inline operand = 12
  $9210  09                         LOADL_quick   ; inline operand = 9
  $9211  74                         ADD_qimm   ; inline operand = 4
  $9212  D3                         BYTE_DEREF
  $9213  8B 18                      BYTE_LOADR_imm1        +24
  $9215  B5                         MULT
  $9216  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $9219  BB                         ADD
  $921A  B3                         PUSHL
  $921B  E9 E0 DB 04                CALL_abs_imm1          $DBE0 (list_prepend_i4) {bytecode}, $04
  $921F  CF                         RETURN
 >$9220  39                         PUSH_quick   ; inline operand = 9
  $9221  E9 A3 D2 02                CALL_abs_imm1          $D2A3 (count_officers_in_city) {bytecode}, $02
  $9225  50                         LOADR_qimm   ; inline operand = 0
  $9226  C8                         UCMPGT
  $9227  D7 34 92                   JUMPT_abs              $9234
  $922A  09                         LOADL_quick   ; inline operand = 9
  $922B  74                         ADD_qimm   ; inline operand = 4
  $922C  D3                         BYTE_DEREF
  $922D  8C FF 00                   LOADR_imm2             $00FF
  $9230  C1                         CMPNE
  $9231  D8 84 92                   JUMPF_abs              $9284
 >$9234  09                         LOADL_quick   ; inline operand = 9
  $9235  74                         ADD_qimm   ; inline operand = 4
  $9236  D3                         BYTE_DEREF
  $9237  8B 18                      BYTE_LOADR_imm1        +24
  $9239  B5                         MULT
  $923A  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $923D  BB                         ADD
  $923E  2A                         STORE_quick   ; inline operand = 10
  $923F  3A                         PUSH_quick   ; inline operand = 10
  $9240  E9 A6 A9 02                CALL_abs_imm1          $A9A6 (prefecture_has_room) {native}, $02
  $9244  D8 4E 92                   JUMPF_abs              $924E
  $9247  3C                         PUSH_quick   ; inline operand = 12
  $9248  3A                         PUSH_quick   ; inline operand = 10
  $9249  E9 95 DB 04                CALL_abs_imm1          $DB95 (list_prepend_i0) {bytecode}, $04
  $924D  CF                         RETURN
 >$924E  39                         PUSH_quick   ; inline operand = 9
  $924F  E9 D1 AF 02                CALL_abs_imm1          $AFD1 (best_room_own_prefecture) {native}, $02
  $9253  2A                         STORE_quick   ; inline operand = 10
  $9254  0A                         LOADL_quick   ; inline operand = 10
  $9255  D8 67 92                   JUMPF_abs              $9267
  $9258  3A                         PUSH_quick   ; inline operand = 10
  $9259  E9 A6 A9 02                CALL_abs_imm1          $A9A6 (prefecture_has_room) {native}, $02
  $925D  D8 67 92                   JUMPF_abs              $9267
  $9260  3C                         PUSH_quick   ; inline operand = 12
  $9261  3A                         PUSH_quick   ; inline operand = 10
  $9262  E9 95 DB 04                CALL_abs_imm1          $DB95 (list_prepend_i0) {bytecode}, $04
  $9266  CF                         RETURN
 >$9267  09                         LOADL_quick   ; inline operand = 9
  $9268  74                         ADD_qimm   ; inline operand = 4
  $9269  D3                         BYTE_DEREF
  $926A  8B 18                      BYTE_LOADR_imm1        +24
  $926C  B5                         MULT
  $926D  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $9270  BB                         ADD
  $9271  2A                         STORE_quick   ; inline operand = 10
  $9272  3A                         PUSH_quick   ; inline operand = 10
  $9273  E9 0C AF 02                CALL_abs_imm1          $AF0C (lowest_loyalty_officer) {native}, $02
  $9277  B3                         PUSHL
  $9278  61                         PUSH_qimm   ; inline operand = 1
  $9279  E9 38 AC 04                CALL_abs_imm1          $AC38 (capture_officer) {native}, $04
  $927D  3C                         PUSH_quick   ; inline operand = 12
  $927E  3A                         PUSH_quick   ; inline operand = 10
  $927F  E9 95 DB 04                CALL_abs_imm1          $DB95 (list_prepend_i0) {bytecode}, $04
  $9283  CF                         RETURN
 >$9284  3C                         PUSH_quick   ; inline operand = 12
  $9285  60                         PUSH_qimm   ; inline operand = 0
  $9286  E9 38 AC 04                CALL_abs_imm1          $AC38 (capture_officer) {native}, $04
  $928A  CF                         RETURN

; ============================================================
; sub $928B   (frame_off=-12, body @ $9290)
; ============================================================
  $9290  40                         LOADL_qimm   ; inline operand = 0
  $9291  28                         STORE_quick   ; inline operand = 8
  $9292  0D                         LOADL_quick   ; inline operand = 13
  $9293  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $9296  BC                         SUB
  $9297  8B 12                      BYTE_LOADR_imm1        +18
  $9299  B8                         UDIV
  $929A  A2 FD FF                   BYTE_STORE_far         $FFFD
  $929D  0D                         LOADL_quick   ; inline operand = 13
  $929E  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $92A1  BC                         SUB
  $92A2  8B 12                      BYTE_LOADR_imm1        +18
  $92A4  B8                         UDIV
  $92A5  B3                         PUSHL
  $92A6  E9 69 C1 02                CALL_abs_imm1          $C169 {native}, $02
  $92AA  A2 FC FF                   BYTE_STORE_far         $FFFC
  $92AD  40                         LOADL_qimm   ; inline operand = 0
  $92AE  26                         STORE_quick   ; inline operand = 6
  $92AF  8A 3A 73                   LOADL_imm2             $733A (prefecture_array)
  $92B2  27                         STORE_quick   ; inline operand = 7
  $92B3  40                         LOADL_qimm   ; inline operand = 0
  $92B4  2B                         STORE_quick   ; inline operand = 11
 >$92B5  07                         LOADL_quick   ; inline operand = 7
  $92B6  8F 16                      BYTE_ADD_imm1          +22
  $92B8  B0                         DEREF
  $92B9  D8 E1 92                   JUMPF_abs              $92E1
  $92BC  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $92BF  B3                         PUSHL
  $92C0  07                         LOADL_quick   ; inline operand = 7
  $92C1  8F 16                      BYTE_ADD_imm1          +22
  $92C3  B0                         DEREF
  $92C4  73                         ADD_qimm   ; inline operand = 3
  $92C5  D3                         BYTE_DEREF
  $92C6  B4                         POPR
  $92C7  C0                         CMPEQ
  $92C8  D8 E1 92                   JUMPF_abs              $92E1
  $92CB  07                         LOADL_quick   ; inline operand = 7
  $92CC  1C                         LOADR_quick   ; inline operand = 12
  $92CD  C1                         CMPNE
  $92CE  D8 E1 92                   JUMPF_abs              $92E1
  $92D1  37                         PUSH_quick   ; inline operand = 7
  $92D2  E9 35 D0 02                CALL_abs_imm1          $D035 (list_sum_field16) {bytecode}, $02
  $92D6  29                         STORE_quick   ; inline operand = 9
  $92D7  09                         LOADL_quick   ; inline operand = 9
  $92D8  18                         LOADR_quick   ; inline operand = 8
  $92D9  C9                         UCMPGE
  $92DA  D8 E1 92                   JUMPF_abs              $92E1
  $92DD  07                         LOADL_quick   ; inline operand = 7
  $92DE  26                         STORE_quick   ; inline operand = 6
  $92DF  09                         LOADL_quick   ; inline operand = 9
  $92E0  28                         STORE_quick   ; inline operand = 8
 >$92E1  0B                         LOADL_quick   ; inline operand = 11
  $92E2  D0                         INC
  $92E3  2B                         STORE_quick   ; inline operand = 11
  $92E4  D1                         DEC
  $92E5  07                         LOADL_quick   ; inline operand = 7
  $92E6  8F 18                      BYTE_ADD_imm1          +24
  $92E8  27                         STORE_quick   ; inline operand = 7
  $92E9  8F E8                      BYTE_ADD_imm1          -24
  $92EB  0B                         LOADL_quick   ; inline operand = 11
  $92EC  8B 31                      BYTE_LOADR_imm1        +49
  $92EE  C6                         UCMPLT
  $92EF  D7 B5 92                   JUMPT_abs              $92B5
  $92F2  06                         LOADL_quick   ; inline operand = 6
  $92F3  D8 12 93                   JUMPF_abs              $9312
  $92F6  36                         PUSH_quick   ; inline operand = 6
  $92F7  E9 A6 A9 02                CALL_abs_imm1          $A9A6 (prefecture_has_room) {native}, $02
  $92FB  D7 09 93                   JUMPT_abs              $9309
  $92FE  36                         PUSH_quick   ; inline operand = 6
  $92FF  E9 0C AF 02                CALL_abs_imm1          $AF0C (lowest_loyalty_officer) {native}, $02
  $9303  B3                         PUSHL
  $9304  61                         PUSH_qimm   ; inline operand = 1
  $9305  E9 38 AC 04                CALL_abs_imm1          $AC38 (capture_officer) {native}, $04
 >$9309  3D                         PUSH_quick   ; inline operand = 13
  $930A  36                         PUSH_quick   ; inline operand = 6
  $930B  E9 95 DB 04                CALL_abs_imm1          $DB95 (list_prepend_i0) {bytecode}, $04
  $930F  D6 69 93                   JUMP_abs               $9369
 >$9312  62                         PUSH_qimm   ; inline operand = 2
  $9313  0D                         LOADL_quick   ; inline operand = 13
  $9314  7E                         ADD_qimm   ; inline operand = 14
  $9315  B4                         POPR
  $9316  B3                         PUSHL
  $9317  B0                         DEREF
  $9318  B8                         UDIV
  $9319  B1                         POPSTORE
  $931A  3D                         PUSH_quick   ; inline operand = 13
  $931B  3C                         PUSH_quick   ; inline operand = 12
  $931C  E9 E0 DB 04                CALL_abs_imm1          $DBE0 (list_prepend_i4) {bytecode}, $04
  $9320  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $9323  D2                         LSHIFT1
  $9324  8C 43 72                   LOADR_imm2             $7243 (lord_turn_flag)
  $9327  BB                         ADD
  $9328  B3                         PUSHL
  $9329  41                         LOADL_qimm   ; inline operand = 1
  $932A  B1                         POPSTORE
  $932B  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $932E  D2                         LSHIFT1
  $932F  8C 59 72                   LOADR_imm2             $7259
  $9332  BB                         ADD
  $9333  B3                         PUSHL
  $9334  40                         LOADL_qimm   ; inline operand = 0
  $9335  B1                         POPSTORE
  $9336  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $9339  8C 6F 72                   LOADR_imm2             $726F
  $933C  BB                         ADD
  $933D  B3                         PUSHL
  $933E  40                         LOADL_qimm   ; inline operand = 0
  $933F  D4                         BYTE_POPSTORE
  $9340  40                         LOADL_qimm   ; inline operand = 0
  $9341  2B                         STORE_quick   ; inline operand = 11
 >$9342  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $9345  5B                         LOADR_qimm   ; inline operand = 11
  $9346  B5                         MULT
  $9347  1B                         LOADR_quick   ; inline operand = 11
  $9348  BB                         ADD
  $9349  8C C1 72                   LOADR_imm2             $72C1
  $934C  BB                         ADD
  $934D  B3                         PUSHL
  $934E  40                         LOADL_qimm   ; inline operand = 0
  $934F  D4                         BYTE_POPSTORE
  $9350  0B                         LOADL_quick   ; inline operand = 11
  $9351  5B                         LOADR_qimm   ; inline operand = 11
  $9352  B5                         MULT
  $9353  B3                         PUSHL
  $9354  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $9357  B4                         POPR
  $9358  BB                         ADD
  $9359  8C C1 72                   LOADR_imm2             $72C1
  $935C  BB                         ADD
  $935D  B3                         PUSHL
  $935E  40                         LOADL_qimm   ; inline operand = 0
  $935F  D4                         BYTE_POPSTORE
  $9360  0B                         LOADL_quick   ; inline operand = 11
  $9361  D0                         INC
  $9362  2B                         STORE_quick   ; inline operand = 11
  $9363  0B                         LOADL_quick   ; inline operand = 11
  $9364  5B                         LOADR_qimm   ; inline operand = 11
  $9365  C6                         UCMPLT
  $9366  D7 42 93                   JUMPT_abs              $9342
 >$9369  CF                         RETURN

; ============================================================
; sub $936A   (frame_off=+0, body @ $936F)
; ============================================================
  $936F  0D                         LOADL_quick   ; inline operand = 13
  $9370  8F 11                      BYTE_ADD_imm1          +17
  $9372  D3                         BYTE_DEREF
  $9373  8B 3F                      BYTE_LOADR_imm1        +63
  $9375  DA                         AND
  $9376  D5 00 00 08 00 9F 93 8D 93 9F 93 9F ... SWITCH_contig          limit=8   ; .table 8 word targets (contiguous); SWITCH 0=>$938D 1=>$939F 2=>$939F 3=>$938F 4=>$939F 5=>$939F 6=>$9397 7=>$9397 default=>$939F
 >$938D  40                         LOADL_qimm   ; inline operand = 0
  $938E  CF                         RETURN
 >$938F  3D                         PUSH_quick   ; inline operand = 13
  $9390  3C                         PUSH_quick   ; inline operand = 12
  $9391  E9 8B 92 04                CALL_abs_imm1          $928B (reassign_ruler) {bytecode}, $04
 >$9395  41                         LOADL_qimm   ; inline operand = 1
  $9396  CF                         RETURN
 >$9397  3D                         PUSH_quick   ; inline operand = 13
  $9398  E9 C6 91 02                CALL_abs_imm1          $91C6 (reassign_wanderer) {bytecode}, $02
  $939C  D6 95 93                   JUMP_abs               $9395
 >$939F  3D                         PUSH_quick   ; inline operand = 13
  $93A0  3C                         PUSH_quick   ; inline operand = 12
  $93A1  E9 27 91 04                CALL_abs_imm1          $9127 (reassign_general) {bytecode}, $04
  $93A5  D6 95 93                   JUMP_abs               $9395

; ============================================================
; sub $93A8   (frame_off=+0, body @ $93AD)
; ============================================================
  $93AD  0D                         LOADL_quick   ; inline operand = 13
  $93AE  8F 11                      BYTE_ADD_imm1          +17
  $93B0  D3                         BYTE_DEREF
  $93B1  8B 3F                      BYTE_LOADR_imm1        +63
  $93B3  DA                         AND
  $93B4  D8 BF 93                   JUMPF_abs              $93BF
  $93B7  3C                         PUSH_quick   ; inline operand = 12
  $93B8  E9 CE A9 02                CALL_abs_imm1          $A9CE (prefecture_under35) {native}, $02
  $93BC  D7 C1 93                   JUMPT_abs              $93C1
 >$93BF  40                         LOADL_qimm   ; inline operand = 0
  $93C0  CF                         RETURN
 >$93C1  0D                         LOADL_quick   ; inline operand = 13
  $93C2  8F 11                      BYTE_ADD_imm1          +17
  $93C4  D3                         BYTE_DEREF
  $93C5  8B 3F                      BYTE_LOADR_imm1        +63
  $93C7  DA                         AND
  $93C8  53                         LOADR_qimm   ; inline operand = 3
  $93C9  C0                         CMPEQ
  $93CA  D8 0F 94                   JUMPF_abs              $940F
  $93CD  0D                         LOADL_quick   ; inline operand = 13
  $93CE  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $93D1  BC                         SUB
  $93D2  8B 12                      BYTE_LOADR_imm1        +18
  $93D4  B8                         UDIV
  $93D5  B3                         PUSHL
  $93D6  E9 69 C1 02                CALL_abs_imm1          $C169 {native}, $02
  $93DA  A9 64 7A                   BYTE_STORE_abs         $7A64 (battle_ui_arg)
  $93DD  3D                         PUSH_quick   ; inline operand = 13
  $93DE  E9 B8 D1 02                CALL_abs_imm1          $D1B8 (load_char_record) {bytecode}, $02
  $93E2  B3                         PUSHL
  $93E3  8E 37 79                   PUSH_imm2              $7937
  $93E6  E9 7F DD 04                CALL_abs_imm1          $DD7F {native}, $04
  $93EA  A5 64 7A                   BYTE_LOADL_abs         $7A64 (battle_ui_arg)
  $93ED  D2                         LSHIFT1
  $93EE  8C 7A 72                   LOADR_imm2             $727A
  $93F1  BB                         ADD
  $93F2  B3                         PUSHL
  $93F3  40                         LOADL_qimm   ; inline operand = 0
  $93F4  B1                         POPSTORE
  $93F5  A5 64 7A                   BYTE_LOADL_abs         $7A64 (battle_ui_arg)
  $93F8  8C 6F 72                   LOADR_imm2             $726F
  $93FB  BB                         ADD
  $93FC  B3                         PUSHL
  $93FD  40                         LOADL_qimm   ; inline operand = 0
  $93FE  D4                         BYTE_POPSTORE
  $93FF  3D                         PUSH_quick   ; inline operand = 13
  $9400  E9 7F D2 02                CALL_abs_imm1          $D27F (sub_matches_player2) {bytecode}, $02
  $9404  D8 0F 94                   JUMPF_abs              $940F
  $9407  42                         LOADL_qimm   ; inline operand = 2
  $9408  A9 FA 71                   BYTE_STORE_abs         $71FA (pending_event)
  $940B  0D                         LOADL_quick   ; inline operand = 13
  $940C  A8 0E 7A                   STORE_abs              $7A0E (captured_officer)
 >$940F  3D                         PUSH_quick   ; inline operand = 13
  $9410  3C                         PUSH_quick   ; inline operand = 12
  $9411  E9 B9 DB 04                CALL_abs_imm1          $DBB9 (list_prepend_i2) {bytecode}, $04
  $9415  8D 21                      BYTE_PUSH_imm1         +33
  $9417  3D                         PUSH_quick   ; inline operand = 13
  $9418  E9 18 D2 04                CALL_abs_imm1          $D218 (set_officer_type) {bytecode}, $04
  $941C  0D                         LOADL_quick   ; inline operand = 13
  $941D  8F 10                      BYTE_ADD_imm1          +16
  $941F  B3                         PUSHL
  $9420  40                         LOADL_qimm   ; inline operand = 0
  $9421  D4                         BYTE_POPSTORE
  $9422  41                         LOADL_qimm   ; inline operand = 1
  $9423  CF                         RETURN

; ============================================================
; sub $9424   (frame_off=-8, body @ $9429)
; ============================================================
  $9429  3C                         PUSH_quick   ; inline operand = 12
  $942A  E9 8C D1 02                CALL_abs_imm1          $D18C (get_char_field23) {bytecode}, $02
  $942E  55                         LOADR_qimm   ; inline operand = 5
  $942F  B5                         MULT
  $9430  2B                         STORE_quick   ; inline operand = 11
  $9431  0D                         LOADL_quick   ; inline operand = 13
  $9432  7E                         ADD_qimm   ; inline operand = 14
  $9433  B0                         DEREF
  $9434  B3                         PUSHL
  $9435  DE FE FF                   LEAL_far               $FFFE
  $9438  B3                         PUSHL
  $9439  E9 75 E1 04                CALL_abs_imm1          $E175 (sub_word_saturating) {bytecode}, $04
  $943D  89 14                      BYTE_LOADL_imm1        +20
  $943F  1B                         LOADR_quick   ; inline operand = 11
  $9440  C7                         UCMPLE
  $9441  D8 46 94                   JUMPF_abs              $9446
  $9444  40                         LOADL_qimm   ; inline operand = 0
  $9445  CF                         RETURN
 >$9446  3C                         PUSH_quick   ; inline operand = 12
  $9447  E9 34 D2 02                CALL_abs_imm1          $D234 (max_char_stat3) {bytecode}, $02
  $944B  28                         STORE_quick   ; inline operand = 8
  $944C  3C                         PUSH_quick   ; inline operand = 12
  $944D  E9 9F D4 02                CALL_abs_imm1          $D49F (best_stat_index) {bytecode}, $02
  $9451  B3                         PUSHL
  $9452  3D                         PUSH_quick   ; inline operand = 13
  $9453  E9 5E D1 04                CALL_abs_imm1          $D15E (get_char_stat) {bytecode}, $04
  $9457  29                         STORE_quick   ; inline operand = 9
  $9458  0D                         LOADL_quick   ; inline operand = 13
  $9459  7E                         ADD_qimm   ; inline operand = 14
  $945A  B0                         DEREF
  $945B  90 96 00                   ADD_imm2               $0096
  $945E  B3                         PUSHL
  $945F  E9 BF E3 02                CALL_abs_imm1          $E3BF {native}, $02
  $9463  2A                         STORE_quick   ; inline operand = 10
  $9464  6C                         PUSH_qimm   ; inline operand = 12
  $9465  3A                         PUSH_quick   ; inline operand = 10
  $9466  39                         PUSH_quick   ; inline operand = 9
  $9467  E9 3F E1 06                CALL_abs_imm1          $E13F (muldiv) {bytecode}, $06
  $946B  72                         ADD_qimm   ; inline operand = 2
  $946C  29                         STORE_quick   ; inline operand = 9
  $946D  65                         PUSH_qimm   ; inline operand = 5
  $946E  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $9472  B3                         PUSHL
  $9473  DE FA FF                   LEAL_far               $FFFA
  $9476  B3                         PUSHL
  $9477  E9 75 E1 04                CALL_abs_imm1          $E175 (sub_word_saturating) {bytecode}, $04
  $947B  09                         LOADL_quick   ; inline operand = 9
  $947C  18                         LOADR_quick   ; inline operand = 8
  $947D  C6                         UCMPLT
  $947E  D8 83 94                   JUMPF_abs              $9483
  $9481  40                         LOADL_qimm   ; inline operand = 0
  $9482  CF                         RETURN
 >$9483  41                         LOADL_qimm   ; inline operand = 1
  $9484  CF                         RETURN

; ============================================================
; sub $9485   (frame_off=-7, body @ $948A)
; ============================================================
  $948A  AC 2E B2                   CALL_abs               $B22E (battle_loser_leader) {native}
  $948D  29                         STORE_quick   ; inline operand = 9
  $948E  3C                         PUSH_quick   ; inline operand = 12
  $948F  E9 A6 A9 02                CALL_abs_imm1          $A9A6 (prefecture_has_room) {native}, $02
  $9493  D7 98 94                   JUMPT_abs              $9498
  $9496  40                         LOADL_qimm   ; inline operand = 0
  $9497  CF                         RETURN
 >$9498  0D                         LOADL_quick   ; inline operand = 13
  $9499  8F 11                      BYTE_ADD_imm1          +17
  $949B  D3                         BYTE_DEREF
  $949C  8B 3F                      BYTE_LOADR_imm1        +63
  $949E  DA                         AND
  $949F  2B                         STORE_quick   ; inline operand = 11
  $94A0  0B                         LOADL_quick   ; inline operand = 11
  $94A1  D8 B6 94                   JUMPF_abs              $94B6
  $94A4  0B                         LOADL_quick   ; inline operand = 11
  $94A5  53                         LOADR_qimm   ; inline operand = 3
  $94A6  C0                         CMPEQ
  $94A7  D7 B6 94                   JUMPT_abs              $94B6
  $94AA  0B                         LOADL_quick   ; inline operand = 11
  $94AB  56                         LOADR_qimm   ; inline operand = 6
  $94AC  C0                         CMPEQ
  $94AD  D7 B6 94                   JUMPT_abs              $94B6
  $94B0  0B                         LOADL_quick   ; inline operand = 11
  $94B1  57                         LOADR_qimm   ; inline operand = 7
  $94B2  C0                         CMPEQ
  $94B3  D8 B8 94                   JUMPF_abs              $94B8
 >$94B6  40                         LOADL_qimm   ; inline operand = 0
  $94B7  CF                         RETURN
 >$94B8  0D                         LOADL_quick   ; inline operand = 13
  $94B9  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $94BC  BC                         SUB
  $94BD  8B 12                      BYTE_LOADR_imm1        +18
  $94BF  B8                         UDIV
  $94C0  8B 18                      BYTE_LOADR_imm1        +24
  $94C2  B5                         MULT
  $94C3  8C 04 80                   LOADR_imm2             $8004
  $94C6  BB                         ADD
  $94C7  2A                         STORE_quick   ; inline operand = 10
  $94C8  61                         PUSH_qimm   ; inline operand = 1
  $94C9  DE F9 FF                   LEAL_far               $FFF9
  $94CC  B3                         PUSHL
  $94CD  0A                         LOADL_quick   ; inline operand = 10
  $94CE  8F 13                      BYTE_ADD_imm1          +19
  $94D0  B3                         PUSHL
  $94D1  8E FB 00                   PUSH_imm2              $00FB
  $94D4  61                         PUSH_qimm   ; inline operand = 1
  $94D5  E9 DC F2 0A                CALL_abs_imm1          $F2DC (memcpy_banked) {native}, $0A
  $94D9  09                         LOADL_quick   ; inline operand = 9
  $94DA  8F 11                      BYTE_ADD_imm1          +17
  $94DC  D3                         BYTE_DEREF
  $94DD  8B 3F                      BYTE_LOADR_imm1        +63
  $94DF  DA                         AND
  $94E0  D7 EF 94                   JUMPT_abs              $94EF
  $94E3  A0 F9 FF                   BYTE_LOADL_far         $FFF9
  $94E6  8C 80 00                   LOADR_imm2             $0080
  $94E9  DA                         AND
  $94EA  D7 EF 94                   JUMPT_abs              $94EF
  $94ED  40                         LOADL_qimm   ; inline operand = 0
  $94EE  CF                         RETURN
 >$94EF  39                         PUSH_quick   ; inline operand = 9
  $94F0  3D                         PUSH_quick   ; inline operand = 13
  $94F1  E9 24 94 04                CALL_abs_imm1          $9424 (recruit_stat_check) {bytecode}, $04
  $94F5  D7 FA 94                   JUMPT_abs              $94FA
  $94F8  40                         LOADL_qimm   ; inline operand = 0
  $94F9  CF                         RETURN
 >$94FA  0D                         LOADL_quick   ; inline operand = 13
  $94FB  73                         ADD_qimm   ; inline operand = 3
  $94FC  B3                         PUSHL
  $94FD  09                         LOADL_quick   ; inline operand = 9
  $94FE  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $9501  BC                         SUB
  $9502  8B 12                      BYTE_LOADR_imm1        +18
  $9504  B8                         UDIV
  $9505  D4                         BYTE_POPSTORE
  $9506  39                         PUSH_quick   ; inline operand = 9
  $9507  3D                         PUSH_quick   ; inline operand = 13
  $9508  E9 BF AD 04                CALL_abs_imm1          $ADBF (set_loyalty_after_capture) {native}, $04
  $950C  3D                         PUSH_quick   ; inline operand = 13
  $950D  3C                         PUSH_quick   ; inline operand = 12
  $950E  E9 95 DB 04                CALL_abs_imm1          $DB95 (list_prepend_i0) {bytecode}, $04
  $9512  09                         LOADL_quick   ; inline operand = 9
  $9513  73                         ADD_qimm   ; inline operand = 3
  $9514  D3                         BYTE_DEREF
  $9515  8B 12                      BYTE_LOADR_imm1        +18
  $9517  B5                         MULT
  $9518  8C 16 60                   LOADR_imm2             $6016
  $951B  BB                         ADD
  $951C  D3                         BYTE_DEREF
  $951D  8B 3F                      BYTE_LOADR_imm1        +63
  $951F  DA                         AND
  $9520  D7 27 95                   JUMPT_abs              $9527
  $9523  62                         PUSH_qimm   ; inline operand = 2
  $9524  D6 28 95                   JUMP_abs               $9528
 >$9527  65                         PUSH_qimm   ; inline operand = 5
 >$9528  3D                         PUSH_quick   ; inline operand = 13
  $9529  E9 18 D2 04                CALL_abs_imm1          $D218 (set_officer_type) {bytecode}, $04
  $952D  3D                         PUSH_quick   ; inline operand = 13
  $952E  E9 D5 AE 02                CALL_abs_imm1          $AED5 (officer_roster_node) {native}, $02
  $9532  B3                         PUSHL
  $9533  E9 2A AC 02                CALL_abs_imm1          $AC2A (mark_officer_processed) {bytecode}, $02
  $9537  41                         LOADL_qimm   ; inline operand = 1
  $9538  CF                         RETURN

; ============================================================
; sub $9539   (frame_off=-6, body @ $953E)
; ============================================================
  $953E  0C                         LOADL_quick   ; inline operand = 12
  $953F  8F 11                      BYTE_ADD_imm1          +17
  $9541  D3                         BYTE_DEREF
  $9542  8B 3F                      BYTE_LOADR_imm1        +63
  $9544  DA                         AND
  $9545  53                         LOADR_qimm   ; inline operand = 3
  $9546  C0                         CMPEQ
  $9547  D8 54 95                   JUMPF_abs              $9554
  $954A  3C                         PUSH_quick   ; inline operand = 12
  $954B  AC 74 B2                   CALL_abs               $B274 (battle_attacker_prefecture) {native}
  $954E  B3                         PUSHL
  $954F  E9 6A 93 04                CALL_abs_imm1          $936A (reassign_officer) {bytecode}, $04
  $9553  CF                         RETURN
 >$9554  0C                         LOADL_quick   ; inline operand = 12
  $9555  8F 11                      BYTE_ADD_imm1          +17
  $9557  D3                         BYTE_DEREF
  $9558  8B 3F                      BYTE_LOADR_imm1        +63
  $955A  DA                         AND
  $955B  56                         LOADR_qimm   ; inline operand = 6
  $955C  C0                         CMPEQ
  $955D  D7 79 95                   JUMPT_abs              $9579
  $9560  0C                         LOADL_quick   ; inline operand = 12
  $9561  8F 11                      BYTE_ADD_imm1          +17
  $9563  D3                         BYTE_DEREF
  $9564  8B 3F                      BYTE_LOADR_imm1        +63
  $9566  DA                         AND
  $9567  57                         LOADR_qimm   ; inline operand = 7
  $9568  C0                         CMPEQ
  $9569  D7 79 95                   JUMPT_abs              $9579
  $956C  3C                         PUSH_quick   ; inline operand = 12
  $956D  AC 74 B2                   CALL_abs               $B274 (battle_attacker_prefecture) {native}
  $9570  B3                         PUSHL
  $9571  E9 85 94 04                CALL_abs_imm1          $9485 (try_recruit_captive) {bytecode}, $04
  $9575  D8 79 95                   JUMPF_abs              $9579
  $9578  CF                         RETURN
 >$9579  61                         PUSH_qimm   ; inline operand = 1
  $957A  E9 97 DC 02                CALL_abs_imm1          $DC97 (roll_percent) {bytecode}, $02
  $957E  D8 87 95                   JUMPF_abs              $9587
  $9581  3C                         PUSH_quick   ; inline operand = 12
  $9582  E9 95 AB 02                CALL_abs_imm1          $AB95 (officer_defeated) {native}, $02
  $9586  CF                         RETURN
 >$9587  8A 5E 01                   LOADL_imm2             $015E
  $958A  29                         STORE_quick   ; inline operand = 9
  $958B  40                         LOADL_qimm   ; inline operand = 0
  $958C  2B                         STORE_quick   ; inline operand = 11
 >$958D  3B                         PUSH_quick   ; inline operand = 11
  $958E  3C                         PUSH_quick   ; inline operand = 12
  $958F  E9 5E D1 04                CALL_abs_imm1          $D15E (get_char_stat) {bytecode}, $04
  $9593  CD                         SWAP
  $9594  09                         LOADL_quick   ; inline operand = 9
  $9595  BC                         SUB
  $9596  29                         STORE_quick   ; inline operand = 9
  $9597  0B                         LOADL_quick   ; inline operand = 11
  $9598  D0                         INC
  $9599  2B                         STORE_quick   ; inline operand = 11
  $959A  0B                         LOADL_quick   ; inline operand = 11
  $959B  53                         LOADR_qimm   ; inline operand = 3
  $959C  C6                         UCMPLT
  $959D  D7 8D 95                   JUMPT_abs              $958D
  $95A0  09                         LOADL_quick   ; inline operand = 9
  $95A1  55                         LOADR_qimm   ; inline operand = 5
  $95A2  B8                         UDIV
  $95A3  B3                         PUSHL
  $95A4  8D 64                      BYTE_PUSH_imm1         +100
  $95A6  E9 A5 F2 04                CALL_abs_imm1          $F2A5 (min16) {native}, $04
  $95AA  2A                         STORE_quick   ; inline operand = 10
  $95AB  3A                         PUSH_quick   ; inline operand = 10
  $95AC  E9 97 DC 02                CALL_abs_imm1          $DC97 (roll_percent) {bytecode}, $02
  $95B0  D8 C0 95                   JUMPF_abs              $95C0
  $95B3  3C                         PUSH_quick   ; inline operand = 12
  $95B4  AC 74 B2                   CALL_abs               $B274 (battle_attacker_prefecture) {native}
  $95B7  B3                         PUSHL
  $95B8  E9 A8 93 04                CALL_abs_imm1          $93A8 (capture_as_prisoner) {bytecode}, $04
  $95BC  D8 C0 95                   JUMPF_abs              $95C0
  $95BF  CF                         RETURN
 >$95C0  3C                         PUSH_quick   ; inline operand = 12
  $95C1  AC 74 B2                   CALL_abs               $B274 (battle_attacker_prefecture) {native}
  $95C4  B3                         PUSHL
  $95C5  E9 6A 93 04                CALL_abs_imm1          $936A (reassign_officer) {bytecode}, $04
  $95C9  CF                         RETURN

; ============================================================
; sub $95CA   (frame_off=-6, body @ $95CF)
; ============================================================
  $95CF  0C                         LOADL_quick   ; inline operand = 12
  $95D0  8F 11                      BYTE_ADD_imm1          +17
  $95D2  D3                         BYTE_DEREF
  $95D3  8B 3F                      BYTE_LOADR_imm1        +63
  $95D5  DA                         AND
  $95D6  53                         LOADR_qimm   ; inline operand = 3
  $95D7  C0                         CMPEQ
  $95D8  D7 E5 95                   JUMPT_abs              $95E5
  $95DB  3C                         PUSH_quick   ; inline operand = 12
  $95DC  AC 74 B2                   CALL_abs               $B274 (battle_attacker_prefecture) {native}
  $95DF  B3                         PUSHL
  $95E0  E9 6A 93 04                CALL_abs_imm1          $936A (reassign_officer) {bytecode}, $04
  $95E4  CF                         RETURN
 >$95E5  3C                         PUSH_quick   ; inline operand = 12
  $95E6  E9 7F D2 02                CALL_abs_imm1          $D27F (sub_matches_player2) {bytecode}, $02
  $95EA  29                         STORE_quick   ; inline operand = 9
  $95EB  AC 2E B2                   CALL_abs               $B22E (battle_loser_leader) {native}
  $95EE  8F 11                      BYTE_ADD_imm1          +17
  $95F0  D3                         BYTE_DEREF
  $95F1  8B 3F                      BYTE_LOADR_imm1        +63
  $95F3  DA                         AND
  $95F4  D7 67 96                   JUMPT_abs              $9667
  $95F7  0C                         LOADL_quick   ; inline operand = 12
  $95F8  7E                         ADD_qimm   ; inline operand = 14
  $95F9  B0                         DEREF
  $95FA  8B 14                      BYTE_LOADR_imm1        +20
  $95FC  B8                         UDIV
  $95FD  B3                         PUSHL
  $95FE  0C                         LOADL_quick   ; inline operand = 12
  $95FF  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $9602  BC                         SUB
  $9603  8B 12                      BYTE_LOADR_imm1        +18
  $9605  B8                         UDIV
  $9606  B3                         PUSHL
  $9607  E9 69 C1 02                CALL_abs_imm1          $C169 {native}, $02
  $960B  8C 6F 72                   LOADR_imm2             $726F
  $960E  BB                         ADD
  $960F  D3                         BYTE_DEREF
  $9610  5A                         LOADR_qimm   ; inline operand = 10
  $9611  B8                         UDIV
  $9612  B4                         POPR
  $9613  BB                         ADD
  $9614  2B                         STORE_quick   ; inline operand = 11
  $9615  09                         LOADL_quick   ; inline operand = 9
  $9616  D8 21 96                   JUMPF_abs              $9621
  $9619  A5 F9 71                   BYTE_LOADL_abs         $71F9 (difficulty)
  $961C  53                         LOADR_qimm   ; inline operand = 3
  $961D  B5                         MULT
  $961E  D6 22 96                   JUMP_abs               $9622
 >$9621  43                         LOADL_qimm   ; inline operand = 3
 >$9622  CD                         SWAP
  $9623  0B                         LOADL_quick   ; inline operand = 11
  $9624  BB                         ADD
  $9625  2B                         STORE_quick   ; inline operand = 11
  $9626  8D 64                      BYTE_PUSH_imm1         +100
  $9628  3B                         PUSH_quick   ; inline operand = 11
  $9629  E9 A5 F2 04                CALL_abs_imm1          $F2A5 (min16) {native}, $04
  $962D  2B                         STORE_quick   ; inline operand = 11
  $962E  0C                         LOADL_quick   ; inline operand = 12
  $962F  7E                         ADD_qimm   ; inline operand = 14
  $9630  B0                         DEREF
  $9631  8B 14                      BYTE_LOADR_imm1        +20
  $9633  B8                         UDIV
  $9634  B3                         PUSHL
  $9635  0C                         LOADL_quick   ; inline operand = 12
  $9636  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $9639  BC                         SUB
  $963A  8B 12                      BYTE_LOADR_imm1        +18
  $963C  B8                         UDIV
  $963D  B3                         PUSHL
  $963E  E9 69 C1 02                CALL_abs_imm1          $C169 {native}, $02
  $9642  8C 6F 72                   LOADR_imm2             $726F
  $9645  BB                         ADD
  $9646  D3                         BYTE_DEREF
  $9647  55                         LOADR_qimm   ; inline operand = 5
  $9648  B8                         UDIV
  $9649  B4                         POPR
  $964A  BB                         ADD
  $964B  2A                         STORE_quick   ; inline operand = 10
  $964C  09                         LOADL_quick   ; inline operand = 9
  $964D  D8 58 96                   JUMPF_abs              $9658
  $9650  A5 F9 71                   BYTE_LOADL_abs         $71F9 (difficulty)
  $9653  53                         LOADR_qimm   ; inline operand = 3
  $9654  BD                         LSHIFT
  $9655  D6 59 96                   JUMP_abs               $9659
 >$9658  48                         LOADL_qimm   ; inline operand = 8
 >$9659  CD                         SWAP
  $965A  0A                         LOADL_quick   ; inline operand = 10
  $965B  BB                         ADD
  $965C  2A                         STORE_quick   ; inline operand = 10
  $965D  8D 64                      BYTE_PUSH_imm1         +100
  $965F  3A                         PUSH_quick   ; inline operand = 10
  $9660  E9 A5 F2 04                CALL_abs_imm1          $F2A5 (min16) {native}, $04
  $9664  D6 8B 96                   JUMP_abs               $968B
 >$9667  09                         LOADL_quick   ; inline operand = 9
  $9668  D8 73 96                   JUMPF_abs              $9673
  $966B  A5 F9 71                   BYTE_LOADL_abs         $71F9 (difficulty)
  $966E  55                         LOADR_qimm   ; inline operand = 5
  $966F  B5                         MULT
  $9670  D6 74 96                   JUMP_abs               $9674
 >$9673  45                         LOADL_qimm   ; inline operand = 5
 >$9674  2B                         STORE_quick   ; inline operand = 11
  $9675  0C                         LOADL_quick   ; inline operand = 12
  $9676  7E                         ADD_qimm   ; inline operand = 14
  $9677  B0                         DEREF
  $9678  8B 14                      BYTE_LOADR_imm1        +20
  $967A  B8                         UDIV
  $967B  B3                         PUSHL
  $967C  09                         LOADL_quick   ; inline operand = 9
  $967D  D8 88 96                   JUMPF_abs              $9688
  $9680  A5 F9 71                   BYTE_LOADL_abs         $71F9 (difficulty)
  $9683  5A                         LOADR_qimm   ; inline operand = 10
  $9684  B5                         MULT
  $9685  D6 89 96                   JUMP_abs               $9689
 >$9688  4A                         LOADL_qimm   ; inline operand = 10
 >$9689  B4                         POPR
  $968A  BB                         ADD
 >$968B  2A                         STORE_quick   ; inline operand = 10
  $968C  3B                         PUSH_quick   ; inline operand = 11
  $968D  E9 97 DC 02                CALL_abs_imm1          $DC97 (roll_percent) {bytecode}, $02
  $9691  D8 9A 96                   JUMPF_abs              $969A
  $9694  3C                         PUSH_quick   ; inline operand = 12
  $9695  E9 95 AB 02                CALL_abs_imm1          $AB95 (officer_defeated) {native}, $02
  $9699  CF                         RETURN
 >$969A  3A                         PUSH_quick   ; inline operand = 10
  $969B  E9 97 DC 02                CALL_abs_imm1          $DC97 (roll_percent) {bytecode}, $02
  $969F  D8 AF 96                   JUMPF_abs              $96AF
  $96A2  3C                         PUSH_quick   ; inline operand = 12
  $96A3  AC 74 B2                   CALL_abs               $B274 (battle_attacker_prefecture) {native}
  $96A6  B3                         PUSHL
  $96A7  E9 A8 93 04                CALL_abs_imm1          $93A8 (capture_as_prisoner) {bytecode}, $04
  $96AB  D8 AF 96                   JUMPF_abs              $96AF
  $96AE  CF                         RETURN
 >$96AF  3C                         PUSH_quick   ; inline operand = 12
  $96B0  AC 74 B2                   CALL_abs               $B274 (battle_attacker_prefecture) {native}
  $96B3  B3                         PUSHL
  $96B4  E9 6A 93 04                CALL_abs_imm1          $936A (reassign_officer) {bytecode}, $04
  $96B8  CF                         RETURN

; ============================================================
; sub $96B9   (frame_off=-4, body @ $96BE)
; ============================================================
  $96BE  8A 68 7A                   LOADL_imm2             $7A68 (side0_officer)
  $96C1  D6 EC 96                   JUMP_abs               $96EC
 >$96C4  0A                         LOADL_quick   ; inline operand = 10
  $96C5  B0                         DEREF
  $96C6  2B                         STORE_quick   ; inline operand = 11
  $96C7  0B                         LOADL_quick   ; inline operand = 11
  $96C8  8F 11                      BYTE_ADD_imm1          +17
  $96CA  D3                         BYTE_DEREF
  $96CB  8B 3F                      BYTE_LOADR_imm1        +63
  $96CD  DA                         AND
  $96CE  D9 02 00 03 00 DB 96 00 00 F3 96 FB ... SWITCH_noncontig       count=2   ; .table 2 (key,target) + default (noncontiguous); SWITCH 3=>$96DB 0=>$96F3 default=>$96FB
 >$96DB  3B                         PUSH_quick   ; inline operand = 11
  $96DC  E9 CA 95 02                CALL_abs_imm1          $95CA (resolve_ai_loser_ruler) {bytecode}, $02
 >$96E0  3B                         PUSH_quick   ; inline operand = 11
  $96E1  E9 D5 AE 02                CALL_abs_imm1          $AED5 (officer_roster_node) {native}, $02
  $96E5  B3                         PUSHL
  $96E6  E9 2A AC 02                CALL_abs_imm1          $AC2A (mark_officer_processed) {bytecode}, $02
  $96EA  0A                         LOADL_quick   ; inline operand = 10
  $96EB  72                         ADD_qimm   ; inline operand = 2
 >$96EC  2A                         STORE_quick   ; inline operand = 10
  $96ED  0A                         LOADL_quick   ; inline operand = 10
  $96EE  B0                         DEREF
  $96EF  D7 C4 96                   JUMPT_abs              $96C4
  $96F2  CF                         RETURN
 >$96F3  3B                         PUSH_quick   ; inline operand = 11
  $96F4  E9 95 AB 02                CALL_abs_imm1          $AB95 (officer_defeated) {native}, $02
  $96F8  D6 E0 96                   JUMP_abs               $96E0
 >$96FB  3B                         PUSH_quick   ; inline operand = 11
  $96FC  E9 39 95 02                CALL_abs_imm1          $9539 (resolve_ai_loser_officer) {bytecode}, $02
  $9700  D6 E0 96                   JUMP_abs               $96E0

; ============================================================
; sub $9703   (frame_off=+0, body @ $9708)
; ============================================================
  $9708  60                         PUSH_qimm   ; inline operand = 0
  $9709  60                         PUSH_qimm   ; inline operand = 0
  $970A  66                         PUSH_qimm   ; inline operand = 6
  $970B  8D 15                      BYTE_PUSH_imm1         +21
  $970D  8D 12                      BYTE_PUSH_imm1         +18
  $970F  63                         PUSH_qimm   ; inline operand = 3
  $9710  67                         PUSH_qimm   ; inline operand = 7
  $9711  E9 3F EE 0E                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0E
  $9715  8E F8 00                   PUSH_imm2              $00F8
  $9718  60                         PUSH_qimm   ; inline operand = 0
  $9719  8E 14 BA                   PUSH_imm2              $BA14 (msg_seeing_you)
  $971C  66                         PUSH_qimm   ; inline operand = 6
  $971D  8D 15                      BYTE_PUSH_imm1         +21
  $971F  66                         PUSH_qimm   ; inline operand = 6
  $9720  68                         PUSH_qimm   ; inline operand = 8
  $9721  68                         PUSH_qimm   ; inline operand = 8
  $9722  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $9726  CF                         RETURN

; ============================================================
; sub $9727   (frame_off=+0, body @ $972C)
; ============================================================
  $972C  60                         PUSH_qimm   ; inline operand = 0
  $972D  60                         PUSH_qimm   ; inline operand = 0
  $972E  66                         PUSH_qimm   ; inline operand = 6
  $972F  8D 15                      BYTE_PUSH_imm1         +21
  $9731  66                         PUSH_qimm   ; inline operand = 6
  $9732  68                         PUSH_qimm   ; inline operand = 8
  $9733  67                         PUSH_qimm   ; inline operand = 7
  $9734  E9 3F EE 0E                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0E
  $9738  8E F8 00                   PUSH_imm2              $00F8
  $973B  60                         PUSH_qimm   ; inline operand = 0
  $973C  8E 92 BA                   PUSH_imm2              $BA92
  $973F  66                         PUSH_qimm   ; inline operand = 6
  $9740  8D 15                      BYTE_PUSH_imm1         +21
  $9742  8D 12                      BYTE_PUSH_imm1         +18
  $9744  63                         PUSH_qimm   ; inline operand = 3
  $9745  68                         PUSH_qimm   ; inline operand = 8
  $9746  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $974A  CF                         RETURN

; ============================================================
; sub $974B   (frame_off=-56, body @ $9750)
; ============================================================
  $9750  0C                         LOADL_quick   ; inline operand = 12
  $9751  55                         LOADR_qimm   ; inline operand = 5
  $9752  C0                         CMPEQ
  $9753  D8 80 97                   JUMPF_abs              $9780
  $9756  8E 47 BD                   PUSH_imm2              $BD47 (msg_i_do_and_i)
  $9759  DE C8 FF                   LEAL_far               $FFC8
  $975C  B3                         PUSHL
  $975D  E9 7F DD 04                CALL_abs_imm1          $DD7F {native}, $04
  $9761  3D                         PUSH_quick   ; inline operand = 13
  $9762  E9 B8 D1 02                CALL_abs_imm1          $D1B8 (load_char_record) {bytecode}, $02
  $9766  B3                         PUSHL
  $9767  DE C8 FF                   LEAL_far               $FFC8
  $976A  B3                         PUSHL
  $976B  E9 A6 DD 04                CALL_abs_imm1          $DDA6 {native}, $04
  $976F  8E 55 BD                   PUSH_imm2              $BD55 (msg_judge_you_guilty)
  $9772  DE C8 FF                   LEAL_far               $FFC8
  $9775  B3                         PUSHL
  $9776  E9 A6 DD 04                CALL_abs_imm1          $DDA6 {native}, $04
  $977A  DE C8 FF                   LEAL_far               $FFC8
  $977D  D6 87 97                   JUMP_abs               $9787
 >$9780  0C                         LOADL_quick   ; inline operand = 12
  $9781  D2                         LSHIFT1
  $9782  8C 2E BC                   LOADR_imm2             $BC2E
  $9785  BB                         ADD
  $9786  B0                         DEREF
 >$9787  2A                         STORE_quick   ; inline operand = 10
  $9788  B3                         PUSHL
  $9789  E9 DA DD 02                CALL_abs_imm1          $DDDA {native}, $02
  $978D  2B                         STORE_quick   ; inline operand = 11
  $978E  0C                         LOADL_quick   ; inline operand = 12
  $978F  D2                         LSHIFT1
  $9790  8C 22 BC                   LOADR_imm2             $BC22
  $9793  BB                         ADD
  $9794  B0                         DEREF
  $9795  B3                         PUSHL
  $9796  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
  $979A  40                         LOADL_qimm   ; inline operand = 0
  $979B  A2 FB FF                   BYTE_STORE_far         $FFFB
  $979E  D6 B6 97                   JUMP_abs               $97B6
 >$97A1  61                         PUSH_qimm   ; inline operand = 1
  $97A2  E9 4C D6 02                CALL_abs_imm1          $D64C (wait_frames_x9) {bytecode}, $02
  $97A6  0A                         LOADL_quick   ; inline operand = 10
  $97A7  D3                         BYTE_DEREF
  $97A8  A2 FA FF                   BYTE_STORE_far         $FFFA
  $97AB  DE FA FF                   LEAL_far               $FFFA
  $97AE  B3                         PUSHL
  $97AF  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
  $97B3  0A                         LOADL_quick   ; inline operand = 10
  $97B4  D0                         INC
  $97B5  2A                         STORE_quick   ; inline operand = 10
 >$97B6  0B                         LOADL_quick   ; inline operand = 11
  $97B7  D1                         DEC
  $97B8  2B                         STORE_quick   ; inline operand = 11
  $97B9  D0                         INC
  $97BA  D7 A1 97                   JUMPT_abs              $97A1
  $97BD  CF                         RETURN

; ============================================================
; sub $97BE   (frame_off=-74, body @ $97C3)
; ============================================================
  $97C3  89 14                      BYTE_LOADL_imm1        +20
  $97C5  2B                         STORE_quick   ; inline operand = 11
  $97C6  AC 0A A9                   CALL_abs               $A90A (draw_result_screen_lose) {native}
  $97C9  8D 20                      BYTE_PUSH_imm1         +32
  $97CB  DE DA FF                   LEAL_far               $FFDA
  $97CE  B3                         PUSHL
  $97CF  8E E6 79                   PUSH_imm2              $79E6 (palette_buf)
  $97D2  E9 CD E2 06                CALL_abs_imm1          $E2CD (memmove) {bytecode}, $06
  $97D6  3D                         PUSH_quick   ; inline operand = 13
  $97D7  66                         PUSH_qimm   ; inline operand = 6
  $97D8  63                         PUSH_qimm   ; inline operand = 3
  $97D9  8E E1 B3                   PUSH_imm2              $B3E1
  $97DC  8E F0 00                   PUSH_imm2              $00F0
  $97DF  62                         PUSH_qimm   ; inline operand = 2
  $97E0  E9 18 C1 0C                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0C
  $97E4  62                         PUSH_qimm   ; inline operand = 2
  $97E5  64                         PUSH_qimm   ; inline operand = 4
  $97E6  E9 3F EE 04                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $04
  $97EA  B3                         PUSHL
  $97EB  DE BC FF                   LEAL_far               $FFBC
  $97EE  B3                         PUSHL
  $97EF  60                         PUSH_qimm   ; inline operand = 0
  $97F0  66                         PUSH_qimm   ; inline operand = 6
  $97F1  65                         PUSH_qimm   ; inline operand = 5
  $97F2  66                         PUSH_qimm   ; inline operand = 6
  $97F3  63                         PUSH_qimm   ; inline operand = 3
  $97F4  8D 18                      BYTE_PUSH_imm1         +24
  $97F6  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $97FA  40                         LOADL_qimm   ; inline operand = 0
  $97FB  85 BA                      STORE_near             $BA
 >$97FD  DE BC FF                   LEAL_far               $FFBC
  $9800  B3                         PUSHL
  $9801  81 BA                      LOADL_near             $BA
  $9803  B4                         POPR
  $9804  BB                         ADD
  $9805  D3                         BYTE_DEREF
  $9806  8C C0 00                   LOADR_imm2             $00C0
  $9809  DA                         AND
  $980A  D8 2C 98                   JUMPF_abs              $982C
  $980D  8D 3F                      BYTE_PUSH_imm1         +63
  $980F  DE BC FF                   LEAL_far               $FFBC
  $9812  B3                         PUSHL
  $9813  81 BA                      LOADL_near             $BA
  $9815  B4                         POPR
  $9816  BB                         ADD
  $9817  B4                         POPR
  $9818  B3                         PUSHL
  $9819  D3                         BYTE_DEREF
  $981A  DA                         AND
  $981B  D4                         BYTE_POPSTORE
  $981C  8E C0 00                   PUSH_imm2              $00C0
  $981F  DE BC FF                   LEAL_far               $FFBC
  $9822  B3                         PUSHL
  $9823  81 BA                      LOADL_near             $BA
  $9825  B4                         POPR
  $9826  BB                         ADD
  $9827  B4                         POPR
  $9828  B3                         PUSHL
  $9829  D3                         BYTE_DEREF
  $982A  DB                         OR
  $982B  D4                         BYTE_POPSTORE
 >$982C  81 BA                      LOADL_near             $BA
  $982E  D0                         INC
  $982F  85 BA                      STORE_near             $BA
  $9831  81 BA                      LOADL_near             $BA
  $9833  8B 1E                      BYTE_LOADR_imm1        +30
  $9835  C2                         SCMPLT
  $9836  D7 FD 97                   JUMPT_abs              $97FD
  $9839  62                         PUSH_qimm   ; inline operand = 2
  $983A  64                         PUSH_qimm   ; inline operand = 4
  $983B  E9 3F EE 04                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $04
  $983F  B3                         PUSHL
  $9840  DE BC FF                   LEAL_far               $FFBC
  $9843  B3                         PUSHL
  $9844  60                         PUSH_qimm   ; inline operand = 0
  $9845  66                         PUSH_qimm   ; inline operand = 6
  $9846  65                         PUSH_qimm   ; inline operand = 5
  $9847  66                         PUSH_qimm   ; inline operand = 6
  $9848  63                         PUSH_qimm   ; inline operand = 3
  $9849  68                         PUSH_qimm   ; inline operand = 8
  $984A  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $984E  64                         PUSH_qimm   ; inline operand = 4
  $984F  DE FA FF                   LEAL_far               $FFFA
  $9852  B3                         PUSHL
  $9853  8E EA 79                   PUSH_imm2              $79EA
  $9856  E9 CD E2 06                CALL_abs_imm1          $E2CD (memmove) {bytecode}, $06
  $985A  64                         PUSH_qimm   ; inline operand = 4
  $985B  8E F2 79                   PUSH_imm2              $79F2
  $985E  DE FA FF                   LEAL_far               $FFFA
  $9861  B3                         PUSHL
  $9862  E9 CD E2 06                CALL_abs_imm1          $E2CD (memmove) {bytecode}, $06
  $9866  AC 7C D6                   CALL_abs               $D67C (fade_in) {bytecode}
  $9869  65                         PUSH_qimm   ; inline operand = 5
  $986A  E9 4C D6 02                CALL_abs_imm1          $D64C (wait_frames_x9) {bytecode}, $02
  $986E  AC 03 97                   CALL_abs               $9703 (draw_left_portrait_box) {bytecode}
  $9871  3D                         PUSH_quick   ; inline operand = 13
  $9872  60                         PUSH_qimm   ; inline operand = 0
  $9873  E9 4B 97 04                CALL_abs_imm1          $974B (type_result_message) {bytecode}, $04
  $9877  3B                         PUSH_quick   ; inline operand = 11
  $9878  E9 4C D6 02                CALL_abs_imm1          $D64C (wait_frames_x9) {bytecode}, $02
  $987C  3C                         PUSH_quick   ; inline operand = 12
  $987D  8D 12                      BYTE_PUSH_imm1         +18
  $987F  8D 18                      BYTE_PUSH_imm1         +24
  $9881  8E E1 B3                   PUSH_imm2              $B3E1
  $9884  8E F0 00                   PUSH_imm2              $00F0
  $9887  62                         PUSH_qimm   ; inline operand = 2
  $9888  E9 18 C1 0C                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0C
  $988C  AC 27 97                   CALL_abs               $9727 (draw_right_portrait_box) {bytecode}
  $988F  3D                         PUSH_quick   ; inline operand = 13
  $9890  61                         PUSH_qimm   ; inline operand = 1
  $9891  E9 4B 97 04                CALL_abs_imm1          $974B (type_result_message) {bytecode}, $04
  $9895  3B                         PUSH_quick   ; inline operand = 11
  $9896  E9 4C D6 02                CALL_abs_imm1          $D64C (wait_frames_x9) {bytecode}, $02
  $989A  AC 03 97                   CALL_abs               $9703 (draw_left_portrait_box) {bytecode}
  $989D  3D                         PUSH_quick   ; inline operand = 13
  $989E  62                         PUSH_qimm   ; inline operand = 2
  $989F  E9 4B 97 04                CALL_abs_imm1          $974B (type_result_message) {bytecode}, $04
  $98A3  3B                         PUSH_quick   ; inline operand = 11
  $98A4  E9 4C D6 02                CALL_abs_imm1          $D64C (wait_frames_x9) {bytecode}, $02
  $98A8  AC 27 97                   CALL_abs               $9727 (draw_right_portrait_box) {bytecode}
  $98AB  3D                         PUSH_quick   ; inline operand = 13
  $98AC  63                         PUSH_qimm   ; inline operand = 3
  $98AD  E9 4B 97 04                CALL_abs_imm1          $974B (type_result_message) {bytecode}, $04
  $98B1  3B                         PUSH_quick   ; inline operand = 11
  $98B2  E9 4C D6 02                CALL_abs_imm1          $D64C (wait_frames_x9) {bytecode}, $02
  $98B6  AC 03 97                   CALL_abs               $9703 (draw_left_portrait_box) {bytecode}
  $98B9  3D                         PUSH_quick   ; inline operand = 13
  $98BA  64                         PUSH_qimm   ; inline operand = 4
  $98BB  E9 4B 97 04                CALL_abs_imm1          $974B (type_result_message) {bytecode}, $04
  $98BF  8D 14                      BYTE_PUSH_imm1         +20
  $98C1  E9 4C D6 02                CALL_abs_imm1          $D64C (wait_frames_x9) {bytecode}, $02
  $98C5  40                         LOADL_qimm   ; inline operand = 0
  $98C6  85 BA                      STORE_near             $BA
 >$98C8  3C                         PUSH_quick   ; inline operand = 12
  $98C9  8D 12                      BYTE_PUSH_imm1         +18
  $98CB  89 18                      BYTE_LOADL_imm1        +24
  $98CD  83 BA                      LOADR_near             $BA
  $98CF  BC                         SUB
  $98D0  B3                         PUSHL
  $98D1  8E E1 B3                   PUSH_imm2              $B3E1
  $98D4  8E F0 00                   PUSH_imm2              $00F0
  $98D7  62                         PUSH_qimm   ; inline operand = 2
  $98D8  E9 18 C1 0C                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0C
  $98DC  60                         PUSH_qimm   ; inline operand = 0
  $98DD  60                         PUSH_qimm   ; inline operand = 0
  $98DE  66                         PUSH_qimm   ; inline operand = 6
  $98DF  61                         PUSH_qimm   ; inline operand = 1
  $98E0  8D 12                      BYTE_PUSH_imm1         +18
  $98E2  89 1D                      BYTE_LOADL_imm1        +29
  $98E4  83 BA                      LOADR_near             $BA
  $98E6  BC                         SUB
  $98E7  B3                         PUSHL
  $98E8  67                         PUSH_qimm   ; inline operand = 7
  $98E9  E9 3F EE 0E                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0E
  $98ED  81 BA                      LOADL_near             $BA
  $98EF  D0                         INC
  $98F0  85 BA                      STORE_near             $BA
  $98F2  81 BA                      LOADL_near             $BA
  $98F4  5D                         LOADR_qimm   ; inline operand = 13
  $98F5  C2                         SCMPLT
  $98F6  D7 C8 98                   JUMPT_abs              $98C8
  $98F9  60                         PUSH_qimm   ; inline operand = 0
  $98FA  60                         PUSH_qimm   ; inline operand = 0
  $98FB  66                         PUSH_qimm   ; inline operand = 6
  $98FC  8D 15                      BYTE_PUSH_imm1         +21
  $98FE  66                         PUSH_qimm   ; inline operand = 6
  $98FF  68                         PUSH_qimm   ; inline operand = 8
  $9900  67                         PUSH_qimm   ; inline operand = 7
  $9901  E9 3F EE 0E                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0E
  $9905  6A                         PUSH_qimm   ; inline operand = 10
  $9906  E9 4C D6 02                CALL_abs_imm1          $D64C (wait_frames_x9) {bytecode}, $02
  $990A  62                         PUSH_qimm   ; inline operand = 2
  $990B  64                         PUSH_qimm   ; inline operand = 4
  $990C  E9 3F EE 04                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $04
  $9910  B3                         PUSHL
  $9911  DE BC FF                   LEAL_far               $FFBC
  $9914  B3                         PUSHL
  $9915  60                         PUSH_qimm   ; inline operand = 0
  $9916  66                         PUSH_qimm   ; inline operand = 6
  $9917  65                         PUSH_qimm   ; inline operand = 5
  $9918  8D 12                      BYTE_PUSH_imm1         +18
  $991A  6C                         PUSH_qimm   ; inline operand = 12
  $991B  8D 18                      BYTE_PUSH_imm1         +24
  $991D  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $9921  40                         LOADL_qimm   ; inline operand = 0
  $9922  85 BA                      STORE_near             $BA
 >$9924  8D 3F                      BYTE_PUSH_imm1         +63
  $9926  DE BC FF                   LEAL_far               $FFBC
  $9929  B3                         PUSHL
  $992A  81 BA                      LOADL_near             $BA
  $992C  B4                         POPR
  $992D  BB                         ADD
  $992E  B4                         POPR
  $992F  B3                         PUSHL
  $9930  D3                         BYTE_DEREF
  $9931  DA                         AND
  $9932  D4                         BYTE_POPSTORE
  $9933  8D 40                      BYTE_PUSH_imm1         +64
  $9935  DE BC FF                   LEAL_far               $FFBC
  $9938  B3                         PUSHL
  $9939  81 BA                      LOADL_near             $BA
  $993B  B4                         POPR
  $993C  BB                         ADD
  $993D  B4                         POPR
  $993E  B3                         PUSHL
  $993F  D3                         BYTE_DEREF
  $9940  DB                         OR
  $9941  D4                         BYTE_POPSTORE
  $9942  81 BA                      LOADL_near             $BA
  $9944  D0                         INC
  $9945  85 BA                      STORE_near             $BA
  $9947  81 BA                      LOADL_near             $BA
  $9949  8B 1E                      BYTE_LOADR_imm1        +30
  $994B  C2                         SCMPLT
  $994C  D7 24 99                   JUMPT_abs              $9924
  $994F  64                         PUSH_qimm   ; inline operand = 4
  $9950  8E EA 79                   PUSH_imm2              $79EA
  $9953  8E 69 BD                   PUSH_imm2              $BD69
  $9956  E9 CD E2 06                CALL_abs_imm1          $E2CD (memmove) {bytecode}, $06
  $995A  62                         PUSH_qimm   ; inline operand = 2
  $995B  64                         PUSH_qimm   ; inline operand = 4
  $995C  E9 3F EE 04                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $04
  $9960  B3                         PUSHL
  $9961  DE BC FF                   LEAL_far               $FFBC
  $9964  B3                         PUSHL
  $9965  60                         PUSH_qimm   ; inline operand = 0
  $9966  66                         PUSH_qimm   ; inline operand = 6
  $9967  65                         PUSH_qimm   ; inline operand = 5
  $9968  8D 12                      BYTE_PUSH_imm1         +18
  $996A  6C                         PUSH_qimm   ; inline operand = 12
  $996B  68                         PUSH_qimm   ; inline operand = 8
  $996C  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $9970  8E E6 79                   PUSH_imm2              $79E6 (palette_buf)
  $9973  E9 02 D6 02                CALL_abs_imm1          $D602 (load_palette) {bytecode}, $02
  $9977  8D 14                      BYTE_PUSH_imm1         +20
  $9979  E9 4C D6 02                CALL_abs_imm1          $D64C (wait_frames_x9) {bytecode}, $02
  $997D  60                         PUSH_qimm   ; inline operand = 0
  $997E  60                         PUSH_qimm   ; inline operand = 0
  $997F  66                         PUSH_qimm   ; inline operand = 6
  $9980  8D 1A                      BYTE_PUSH_imm1         +26
  $9982  8D 12                      BYTE_PUSH_imm1         +18
  $9984  63                         PUSH_qimm   ; inline operand = 3
  $9985  67                         PUSH_qimm   ; inline operand = 7
  $9986  E9 3F EE 0E                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0E
  $998A  8D 14                      BYTE_PUSH_imm1         +20
  $998C  E9 4C D6 02                CALL_abs_imm1          $D64C (wait_frames_x9) {bytecode}, $02
  $9990  AC 03 97                   CALL_abs               $9703 (draw_left_portrait_box) {bytecode}
  $9993  3D                         PUSH_quick   ; inline operand = 13
  $9994  65                         PUSH_qimm   ; inline operand = 5
  $9995  E9 4B 97 04                CALL_abs_imm1          $974B (type_result_message) {bytecode}, $04
  $9999  3B                         PUSH_quick   ; inline operand = 11
  $999A  E9 4C D6 02                CALL_abs_imm1          $D64C (wait_frames_x9) {bytecode}, $02
  $999E  60                         PUSH_qimm   ; inline operand = 0
  $999F  E9 A8 E2 02                CALL_abs_imm1          $E2A8 (set_sound_param) {bytecode}, $02
  $99A3  8D 20                      BYTE_PUSH_imm1         +32
  $99A5  8E E6 79                   PUSH_imm2              $79E6 (palette_buf)
  $99A8  DE DA FF                   LEAL_far               $FFDA
  $99AB  B3                         PUSHL
  $99AC  E9 CD E2 06                CALL_abs_imm1          $E2CD (memmove) {bytecode}, $06
  $99B0  CF                         RETURN

; ============================================================
; sub $99B1   (frame_off=-55, body @ $99B6)
; ============================================================
  $99B6  AC 2E B2                   CALL_abs               $B22E (battle_loser_leader) {native}
  $99B9  27                         STORE_quick   ; inline operand = 7
  $99BA  AC 74 B2                   CALL_abs               $B274 (battle_attacker_prefecture) {native}
  $99BD  25                         STORE_quick   ; inline operand = 5
  $99BE  8A 68 7A                   LOADL_imm2             $7A68 (side0_officer)
  $99C1  26                         STORE_quick   ; inline operand = 6
  $99C2  40                         LOADL_qimm   ; inline operand = 0
  $99C3  A2 F1 FF                   BYTE_STORE_far         $FFF1
  $99C6  D6 D6 99                   JUMP_abs               $99D6
 >$99C9  06                         LOADL_quick   ; inline operand = 6
  $99CA  72                         ADD_qimm   ; inline operand = 2
  $99CB  26                         STORE_quick   ; inline operand = 6
  $99CC  8F FE                      BYTE_ADD_imm1          -2
  $99CE  A0 F1 FF                   BYTE_LOADL_far         $FFF1
  $99D1  D0                         INC
  $99D2  A2 F1 FF                   BYTE_STORE_far         $FFF1
  $99D5  D1                         DEC
 >$99D6  06                         LOADL_quick   ; inline operand = 6
  $99D7  B0                         DEREF
  $99D8  D7 C9 99                   JUMPT_abs              $99C9
  $99DB  A0 F1 FF                   BYTE_LOADL_far         $FFF1
  $99DE  D7 E2 99                   JUMPT_abs              $99E2
  $99E1  CF                         RETURN
 >$99E2  AC C1 E2                   CALL_abs               $E2C1 (audio_is_playing) {bytecode}
  $99E5  D7 E2 99                   JUMPT_abs              $99E2
  $99E8  6E                         PUSH_qimm   ; inline operand = 14
  $99E9  E9 8E E2 02                CALL_abs_imm1          $E28E (play_music_if_enabled) {bytecode}, $02
  $99ED  61                         PUSH_qimm   ; inline operand = 1
  $99EE  E9 A8 E2 02                CALL_abs_imm1          $E2A8 (set_sound_param) {bytecode}, $02
  $99F2  AC 2E B2                   CALL_abs               $B22E (battle_loser_leader) {native}
  $99F5  B3                         PUSHL
  $99F6  E9 B8 D1 02                CALL_abs_imm1          $D1B8 (load_char_record) {bytecode}, $02
  $99FA  B3                         PUSHL
  $99FB  E9 DA DD 02                CALL_abs_imm1          $DDDA {native}, $02
  $99FF  79                         ADD_qimm   ; inline operand = 9
  $9A00  A2 F0 FF                   BYTE_STORE_far         $FFF0
  $9A03  8A 05 60                   LOADL_imm2             $6005 (char_array)
  $9A06  28                         STORE_quick   ; inline operand = 8
  $9A07  38                         PUSH_quick   ; inline operand = 8
  $9A08  E9 3A AA 02                CALL_abs_imm1          $AA3A (officer_in_pool) {native}, $02
  $9A0C  D8 3C 9A                   JUMPF_abs              $9A3C
  $9A0F  37                         PUSH_quick   ; inline operand = 7
  $9A10  38                         PUSH_quick   ; inline operand = 8
  $9A11  E9 BE 97 04                CALL_abs_imm1          $97BE (play_capture_cutscene) {bytecode}, $04
  $9A15  8A 68 7A                   LOADL_imm2             $7A68 (side0_officer)
  $9A18  D6 2F 9A                   JUMP_abs               $9A2F
 >$9A1B  06                         LOADL_quick   ; inline operand = 6
  $9A1C  B0                         DEREF
  $9A1D  28                         STORE_quick   ; inline operand = 8
  $9A1E  38                         PUSH_quick   ; inline operand = 8
  $9A1F  E9 95 AB 02                CALL_abs_imm1          $AB95 (officer_defeated) {native}, $02
  $9A23  38                         PUSH_quick   ; inline operand = 8
  $9A24  E9 D5 AE 02                CALL_abs_imm1          $AED5 (officer_roster_node) {native}, $02
  $9A28  B3                         PUSHL
  $9A29  E9 2A AC 02                CALL_abs_imm1          $AC2A (mark_officer_processed) {bytecode}, $02
  $9A2D  06                         LOADL_quick   ; inline operand = 6
  $9A2E  72                         ADD_qimm   ; inline operand = 2
 >$9A2F  26                         STORE_quick   ; inline operand = 6
  $9A30  06                         LOADL_quick   ; inline operand = 6
  $9A31  B0                         DEREF
  $9A32  D7 1B 9A                   JUMPT_abs              $9A1B
 >$9A35  AC C1 E2                   CALL_abs               $E2C1 (audio_is_playing) {bytecode}
  $9A38  D7 35 9A                   JUMPT_abs              $9A35
  $9A3B  CF                         RETURN
 >$9A3C  60                         PUSH_qimm   ; inline operand = 0
  $9A3D  60                         PUSH_qimm   ; inline operand = 0
  $9A3E  6B                         PUSH_qimm   ; inline operand = 11
  $9A3F  8D 1A                      BYTE_PUSH_imm1         +26
  $9A41  6F                         PUSH_qimm   ; inline operand = 15
  $9A42  63                         PUSH_qimm   ; inline operand = 3
  $9A43  67                         PUSH_qimm   ; inline operand = 7
  $9A44  E9 3F EE 0E                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0E
  $9A48  A0 F0 FF                   BYTE_LOADL_far         $FFF0
  $9A4B  B3                         PUSHL
  $9A4C  60                         PUSH_qimm   ; inline operand = 0
  $9A4D  E9 3F A9 04                CALL_abs_imm1          $A93F (set_result_cursor) {native}, $04
  $9A51  37                         PUSH_quick   ; inline operand = 7
  $9A52  E9 B8 D1 02                CALL_abs_imm1          $D1B8 (load_char_record) {bytecode}, $02
  $9A56  B3                         PUSHL
  $9A57  8E 6D BD                   PUSH_imm2              $BD6D (msg_brother_bd6d)
  $9A5A  E9 87 C6 04                CALL_abs_imm1          $C687 (draw_format) {bytecode}, $04
  $9A5E  6D                         PUSH_qimm   ; inline operand = 13
  $9A5F  61                         PUSH_qimm   ; inline operand = 1
  $9A60  E9 3F A9 04                CALL_abs_imm1          $A93F (set_result_cursor) {native}, $04
  $9A64  8E 79 BD                   PUSH_imm2              $BD79 (msg_we_have_taken)
  $9A67  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
  $9A6B  A0 F1 FF                   BYTE_LOADL_far         $FFF1
  $9A6E  51                         LOADR_qimm   ; inline operand = 1
  $9A6F  C0                         CMPEQ
  $9A70  D8 78 9A                   JUMPF_abs              $9A78
  $9A73  89 10                      BYTE_LOADL_imm1        +16
  $9A75  D6 87 9A                   JUMP_abs               $9A87
 >$9A78  A0 F1 FF                   BYTE_LOADL_far         $FFF1
  $9A7B  5A                         LOADR_qimm   ; inline operand = 10
  $9A7C  C6                         UCMPLT
  $9A7D  D8 85 9A                   JUMPF_abs              $9A85
  $9A80  89 12                      BYTE_LOADL_imm1        +18
  $9A82  D6 87 9A                   JUMP_abs               $9A87
 >$9A85  89 13                      BYTE_LOADL_imm1        +19
 >$9A87  B3                         PUSHL
  $9A88  62                         PUSH_qimm   ; inline operand = 2
  $9A89  E9 3F A9 04                CALL_abs_imm1          $A93F (set_result_cursor) {native}, $04
  $9A8D  A0 F1 FF                   BYTE_LOADL_far         $FFF1
  $9A90  52                         LOADR_qimm   ; inline operand = 2
  $9A91  C6                         UCMPLT
  $9A92  D8 9B 9A                   JUMPF_abs              $9A9B
  $9A95  8A 98 BD                   LOADL_imm2             $BD98 (msg_hero)
  $9A98  D6 9E 9A                   JUMP_abs               $9A9E
 >$9A9B  8A 9D BD                   LOADL_imm2             $BD9D (msg_heroes)
 >$9A9E  B3                         PUSHL
  $9A9F  A0 F1 FF                   BYTE_LOADL_far         $FFF1
  $9AA2  B3                         PUSHL
  $9AA3  8E 87 BD                   PUSH_imm2              $BD87 (msg_prisoner)
  $9AA6  E9 87 C6 06                CALL_abs_imm1          $C687 (draw_format) {bytecode}, $06
  $9AAA  8E A4 BD                   PUSH_imm2              $BDA4 (msg_recruit_3_exile)
  $9AAD  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
  $9AB1  8E BC BD                   PUSH_imm2              $BDBC (msg_imprison_4_execute)
  $9AB4  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
  $9AB8  8A 68 7A                   LOADL_imm2             $7A68 (side0_officer)
  $9ABB  D6 B2 9B                   JUMP_abs               $9BB2
 >$9ABE  40                         LOADL_qimm   ; inline operand = 0
  $9ABF  2B                         STORE_quick   ; inline operand = 11
  $9AC0  40                         LOADL_qimm   ; inline operand = 0
  $9AC1  2A                         STORE_quick   ; inline operand = 10
  $9AC2  06                         LOADL_quick   ; inline operand = 6
  $9AC3  B0                         DEREF
  $9AC4  28                         STORE_quick   ; inline operand = 8
  $9AC5  60                         PUSH_qimm   ; inline operand = 0
  $9AC6  60                         PUSH_qimm   ; inline operand = 0
  $9AC7  69                         PUSH_qimm   ; inline operand = 9
  $9AC8  8D 1C                      BYTE_PUSH_imm1         +28
  $9ACA  65                         PUSH_qimm   ; inline operand = 5
  $9ACB  62                         PUSH_qimm   ; inline operand = 2
  $9ACC  67                         PUSH_qimm   ; inline operand = 7
  $9ACD  E9 3F EE 0E                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0E
  $9AD1  38                         PUSH_quick   ; inline operand = 8
  $9AD2  67                         PUSH_qimm   ; inline operand = 7
  $9AD3  64                         PUSH_qimm   ; inline operand = 4
  $9AD4  8E E1 B3                   PUSH_imm2              $B3E1
  $9AD7  8E F0 00                   PUSH_imm2              $00F0
  $9ADA  62                         PUSH_qimm   ; inline operand = 2
  $9ADB  E9 18 C1 0C                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0C
  $9ADF  38                         PUSH_quick   ; inline operand = 8
  $9AE0  65                         PUSH_qimm   ; inline operand = 5
  $9AE1  E9 6D 90 04                CALL_abs_imm1          $906D (draw_officer_result_line) {bytecode}, $04
  $9AE5  8E D6 BD                   PUSH_imm2              $BDD6 (msg_do_what_with)
  $9AE8  DE CA FF                   LEAL_far               $FFCA
  $9AEB  B3                         PUSHL
  $9AEC  E9 7F DD 04                CALL_abs_imm1          $DD7F {native}, $04
  $9AF0  38                         PUSH_quick   ; inline operand = 8
  $9AF1  E9 B8 D1 02                CALL_abs_imm1          $D1B8 (load_char_record) {bytecode}, $02
  $9AF5  B3                         PUSHL
  $9AF6  DE CA FF                   LEAL_far               $FFCA
  $9AF9  B3                         PUSHL
  $9AFA  E9 A6 DD 04                CALL_abs_imm1          $DDA6 {native}, $04
  $9AFE  8E E7 BD                   PUSH_imm2              $BDE7
  $9B01  DE CA FF                   LEAL_far               $FFCA
  $9B04  B3                         PUSHL
  $9B05  E9 A6 DD 04                CALL_abs_imm1          $DDA6 {native}, $04
 >$9B09  60                         PUSH_qimm   ; inline operand = 0
  $9B0A  60                         PUSH_qimm   ; inline operand = 0
  $9B0B  63                         PUSH_qimm   ; inline operand = 3
  $9B0C  8D 1A                      BYTE_PUSH_imm1         +26
  $9B0E  8D 17                      BYTE_PUSH_imm1         +23
  $9B10  63                         PUSH_qimm   ; inline operand = 3
  $9B11  67                         PUSH_qimm   ; inline operand = 7
  $9B12  E9 3F EE 0E                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0E
  $9B16  DE CA FF                   LEAL_far               $FFCA
  $9B19  B3                         PUSHL
  $9B1A  8E EA BD                   PUSH_imm2              $BDEA
  $9B1D  E9 87 C6 04                CALL_abs_imm1          $C687 (draw_format) {bytecode}, $04
 >$9B21  62                         PUSH_qimm   ; inline operand = 2
  $9B22  62                         PUSH_qimm   ; inline operand = 2
  $9B23  6C                         PUSH_qimm   ; inline operand = 12
  $9B24  8D 13                      BYTE_PUSH_imm1         +19
  $9B26  65                         PUSH_qimm   ; inline operand = 5
  $9B27  64                         PUSH_qimm   ; inline operand = 4
  $9B28  8E 86 A4                   PUSH_imm2              $A486
  $9B2B  8E F0 00                   PUSH_imm2              $00F0
  $9B2E  62                         PUSH_qimm   ; inline operand = 2
  $9B2F  E9 18 C1 12                CALL_abs_imm1          $C118 (call_in_bank) {native}, $12
  $9B33  29                         STORE_quick   ; inline operand = 9
  $9B34  8B FF                      BYTE_LOADR_imm1        -1
  $9B36  C0                         CMPEQ
  $9B37  D7 21 9B                   JUMPT_abs              $9B21
  $9B3A  60                         PUSH_qimm   ; inline operand = 0
  $9B3B  60                         PUSH_qimm   ; inline operand = 0
  $9B3C  63                         PUSH_qimm   ; inline operand = 3
  $9B3D  8D 1A                      BYTE_PUSH_imm1         +26
  $9B3F  8D 17                      BYTE_PUSH_imm1         +23
  $9B41  63                         PUSH_qimm   ; inline operand = 3
  $9B42  67                         PUSH_qimm   ; inline operand = 7
  $9B43  E9 3F EE 0E                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0E
  $9B47  60                         PUSH_qimm   ; inline operand = 0
  $9B48  60                         PUSH_qimm   ; inline operand = 0
  $9B49  66                         PUSH_qimm   ; inline operand = 6
  $9B4A  8D 13                      BYTE_PUSH_imm1         +19
  $9B4C  67                         PUSH_qimm   ; inline operand = 7
  $9B4D  69                         PUSH_qimm   ; inline operand = 9
  $9B4E  67                         PUSH_qimm   ; inline operand = 7
  $9B4F  E9 3F EE 0E                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0E
  $9B53  8D 17                      BYTE_PUSH_imm1         +23
  $9B55  64                         PUSH_qimm   ; inline operand = 4
  $9B56  E9 3A C4 04                CALL_abs_imm1          $C43A (set_cursor_xy) {bytecode}, $04
  $9B5A  09                         LOADL_quick   ; inline operand = 9
  $9B5B  D5 FF FF 04 00 A2 9B 6A 9B B9 9B E8 ... SWITCH_contig          limit=4   ; .table 4 word targets (contiguous); SWITCH 1=>$9B6A 2=>$9BB9 3=>$9BE8 4=>$9C01 default=>$9BA2
 >$9B6A  0B                         LOADL_quick   ; inline operand = 11
  $9B6B  D7 75 9B                   JUMPT_abs              $9B75
  $9B6E  38                         PUSH_quick   ; inline operand = 8
  $9B6F  35                         PUSH_quick   ; inline operand = 5
  $9B70  E9 85 94 04                CALL_abs_imm1          $9485 (try_recruit_captive) {bytecode}, $04
  $9B74  2A                         STORE_quick   ; inline operand = 10
 >$9B75  0A                         LOADL_quick   ; inline operand = 10
  $9B76  51                         LOADR_qimm   ; inline operand = 1
  $9B77  C0                         CMPEQ
  $9B78  D8 8D 9B                   JUMPF_abs              $9B8D
  $9B7B  38                         PUSH_quick   ; inline operand = 8
  $9B7C  E9 B8 D1 02                CALL_abs_imm1          $D1B8 (load_char_record) {bytecode}, $02
  $9B80  B3                         PUSHL
  $9B81  8E F1 BD                   PUSH_imm2              $BDF1 (msg_s_hasjoined_your_band)
  $9B84  E9 87 C6 04                CALL_abs_imm1          $C687 (draw_format) {bytecode}, $04
  $9B88  38                         PUSH_quick   ; inline operand = 8
  $9B89  60                         PUSH_qimm   ; inline operand = 0
  $9B8A  D6 9C 9B                   JUMP_abs               $9B9C
 >$9B8D  38                         PUSH_quick   ; inline operand = 8
  $9B8E  E9 B8 D1 02                CALL_abs_imm1          $D1B8 (load_char_record) {bytecode}, $02
  $9B92  B3                         PUSHL
  $9B93  8E 0A BE                   PUSH_imm2              $BE0A (msg_s_hasno_desire_to_join)
  $9B96  E9 87 C6 04                CALL_abs_imm1          $C687 (draw_format) {bytecode}, $04
  $9B9A  38                         PUSH_quick   ; inline operand = 8
  $9B9B  61                         PUSH_qimm   ; inline operand = 1
 >$9B9C  E9 6D 90 04                CALL_abs_imm1          $906D (draw_officer_result_line) {bytecode}, $04
  $9BA0  41                         LOADL_qimm   ; inline operand = 1
  $9BA1  2B                         STORE_quick   ; inline operand = 11
 >$9BA2  0A                         LOADL_quick   ; inline operand = 10
  $9BA3  D8 09 9B                   JUMPF_abs              $9B09
  $9BA6  38                         PUSH_quick   ; inline operand = 8
  $9BA7  E9 D5 AE 02                CALL_abs_imm1          $AED5 (officer_roster_node) {native}, $02
  $9BAB  B3                         PUSHL
  $9BAC  E9 2A AC 02                CALL_abs_imm1          $AC2A (mark_officer_processed) {bytecode}, $02
  $9BB0  06                         LOADL_quick   ; inline operand = 6
  $9BB1  72                         ADD_qimm   ; inline operand = 2
 >$9BB2  26                         STORE_quick   ; inline operand = 6
  $9BB3  06                         LOADL_quick   ; inline operand = 6
  $9BB4  B0                         DEREF
  $9BB5  D7 BE 9A                   JUMPT_abs              $9ABE
  $9BB8  CF                         RETURN
 >$9BB9  38                         PUSH_quick   ; inline operand = 8
  $9BBA  35                         PUSH_quick   ; inline operand = 5
  $9BBB  E9 A8 93 04                CALL_abs_imm1          $93A8 (capture_as_prisoner) {bytecode}, $04
  $9BBF  2A                         STORE_quick   ; inline operand = 10
  $9BC0  0A                         LOADL_quick   ; inline operand = 10
  $9BC1  51                         LOADR_qimm   ; inline operand = 1
  $9BC2  C0                         CMPEQ
  $9BC3  D8 DC 9B                   JUMPF_abs              $9BDC
  $9BC6  38                         PUSH_quick   ; inline operand = 8
  $9BC7  E9 B8 D1 02                CALL_abs_imm1          $D1B8 (load_char_record) {bytecode}, $02
  $9BCB  B3                         PUSHL
  $9BCC  8E 27 BE                   PUSH_imm2              $BE27 (msg_s_hasbecome_a_prisoner)
  $9BCF  E9 87 C6 04                CALL_abs_imm1          $C687 (draw_format) {bytecode}, $04
  $9BD3  38                         PUSH_quick   ; inline operand = 8
  $9BD4  62                         PUSH_qimm   ; inline operand = 2
 >$9BD5  E9 6D 90 04                CALL_abs_imm1          $906D (draw_officer_result_line) {bytecode}, $04
  $9BD9  D6 A2 9B                   JUMP_abs               $9BA2
 >$9BDC  8E 41 BE                   PUSH_imm2              $BE41 (msg_you_can_t_take_anymoreprisoners)
  $9BDF  E9 87 C6 02                CALL_abs_imm1          $C687 (draw_format) {bytecode}, $02
  $9BE3  38                         PUSH_quick   ; inline operand = 8
  $9BE4  66                         PUSH_qimm   ; inline operand = 6
  $9BE5  D6 D5 9B                   JUMP_abs               $9BD5
 >$9BE8  38                         PUSH_quick   ; inline operand = 8
  $9BE9  35                         PUSH_quick   ; inline operand = 5
  $9BEA  E9 6A 93 04                CALL_abs_imm1          $936A (reassign_officer) {bytecode}, $04
  $9BEE  2A                         STORE_quick   ; inline operand = 10
  $9BEF  38                         PUSH_quick   ; inline operand = 8
  $9BF0  E9 B8 D1 02                CALL_abs_imm1          $D1B8 (load_char_record) {bytecode}, $02
  $9BF4  B3                         PUSHL
  $9BF5  8E 63 BE                   PUSH_imm2              $BE63 (msg_s_hasbeen_exiled)
  $9BF8  E9 87 C6 04                CALL_abs_imm1          $C687 (draw_format) {bytecode}, $04
  $9BFC  38                         PUSH_quick   ; inline operand = 8
  $9BFD  63                         PUSH_qimm   ; inline operand = 3
  $9BFE  D6 D5 9B                   JUMP_abs               $9BD5
 >$9C01  38                         PUSH_quick   ; inline operand = 8
  $9C02  E9 95 AB 02                CALL_abs_imm1          $AB95 (officer_defeated) {native}, $02
  $9C06  2A                         STORE_quick   ; inline operand = 10
  $9C07  8E 77 BE                   PUSH_imm2              $BE77 (msg_it_is_done)
  $9C0A  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
  $9C0E  38                         PUSH_quick   ; inline operand = 8
  $9C0F  64                         PUSH_qimm   ; inline operand = 4
  $9C10  D6 D5 9B                   JUMP_abs               $9BD5

; ============================================================
; sub $9C13   (frame_off=+0, body @ $9C18)
; ============================================================
  $9C18  AC 65 AD                   CALL_abs               $AD65 (sort_pool_by_rank) {native}
  $9C1B  AC 2E B2                   CALL_abs               $B22E (battle_loser_leader) {native}
  $9C1E  B3                         PUSHL
  $9C1F  E9 7F D2 02                CALL_abs_imm1          $D27F (sub_matches_player2) {bytecode}, $02
  $9C23  D8 2C 9C                   JUMPF_abs              $9C2C
  $9C26  AC B1 99                   CALL_abs               $99B1 (player_capture_menu) {bytecode}
  $9C29  D6 2F 9C                   JUMP_abs               $9C2F
 >$9C2C  AC B9 96                   CALL_abs               $96B9 (process_ai_captives) {bytecode}
 >$9C2F  CF                         RETURN

; ============================================================
; sub $9C30   (frame_off=-12, body @ $9C35)
; ============================================================
  $9C35  A5 DD 77                   BYTE_LOADL_abs         $77DD (battle_result)
  $9C38  56                         LOADR_qimm   ; inline operand = 6
  $9C39  C0                         CMPEQ
  $9C3A  28                         STORE_quick   ; inline operand = 8
  $9C3B  A5 DD 77                   BYTE_LOADL_abs         $77DD (battle_result)
  $9C3E  D8 4D 9C                   JUMPF_abs              $9C4D
  $9C41  A5 DD 77                   BYTE_LOADL_abs         $77DD (battle_result)
  $9C44  51                         LOADR_qimm   ; inline operand = 1
  $9C45  C0                         CMPEQ
  $9C46  D7 4D 9C                   JUMPT_abs              $9C4D
  $9C49  40                         LOADL_qimm   ; inline operand = 0
  $9C4A  D6 4E 9C                   JUMP_abs               $9C4E
 >$9C4D  41                         LOADL_qimm   ; inline operand = 1
 >$9C4E  27                         STORE_quick   ; inline operand = 7
  $9C4F  0C                         LOADL_quick   ; inline operand = 12
  $9C50  7F                         ADD_qimm   ; inline operand = 15
  $9C51  29                         STORE_quick   ; inline operand = 9
  $9C52  40                         LOADL_qimm   ; inline operand = 0
  $9C53  2A                         STORE_quick   ; inline operand = 10
 >$9C54  0A                         LOADL_quick   ; inline operand = 10
  $9C55  50                         LOADR_qimm   ; inline operand = 0
  $9C56  C0                         CMPEQ
  $9C57  26                         STORE_quick   ; inline operand = 6
  $9C58  08                         LOADL_quick   ; inline operand = 8
  $9C59  D8 64 9C                   JUMPF_abs              $9C64
  $9C5C  63                         PUSH_qimm   ; inline operand = 3
  $9C5D  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $9C61  D6 AA 9C                   JUMP_abs               $9CAA
 >$9C64  07                         LOADL_quick   ; inline operand = 7
  $9C65  D8 84 9C                   JUMPF_abs              $9C84
  $9C68  06                         LOADL_quick   ; inline operand = 6
  $9C69  D8 71 9C                   JUMPF_abs              $9C71
  $9C6C  89 3C                      BYTE_LOADL_imm1        +60
  $9C6E  D6 73 9C                   JUMP_abs               $9C73
 >$9C71  89 2D                      BYTE_LOADL_imm1        +45
 >$9C73  B3                         PUSHL
  $9C74  A5 DE 77                   BYTE_LOADL_abs         $77DE (battle_turn)
  $9C77  53                         LOADR_qimm   ; inline operand = 3
  $9C78  B8                         UDIV
  $9C79  B3                         PUSHL
  $9C7A  09                         LOADL_quick   ; inline operand = 9
  $9C7B  D3                         BYTE_DEREF
  $9C7C  B3                         PUSHL
  $9C7D  E9 3F E1 06                CALL_abs_imm1          $E13F (muldiv) {bytecode}, $06
  $9C81  D6 92 9C                   JUMP_abs               $9C92
 >$9C84  06                         LOADL_quick   ; inline operand = 6
  $9C85  D8 8C 9C                   JUMPF_abs              $9C8C
  $9C88  4D                         LOADL_qimm   ; inline operand = 13
  $9C89  D6 8D 9C                   JUMP_abs               $9C8D
 >$9C8C  4A                         LOADL_qimm   ; inline operand = 10
 >$9C8D  B3                         PUSHL
  $9C8E  09                         LOADL_quick   ; inline operand = 9
  $9C8F  D3                         BYTE_DEREF
  $9C90  B4                         POPR
  $9C91  B8                         UDIV
 >$9C92  2B                         STORE_quick   ; inline operand = 11
  $9C93  06                         LOADL_quick   ; inline operand = 6
  $9C94  D8 9B 9C                   JUMPF_abs              $9C9B
  $9C97  4F                         LOADL_qimm   ; inline operand = 15
  $9C98  D6 9C 9C                   JUMP_abs               $9C9C
 >$9C9B  4D                         LOADL_qimm   ; inline operand = 13
 >$9C9C  B3                         PUSHL
  $9C9D  09                         LOADL_quick   ; inline operand = 9
  $9C9E  D3                         BYTE_DEREF
  $9C9F  B4                         POPR
  $9CA0  B8                         UDIV
  $9CA1  72                         ADD_qimm   ; inline operand = 2
  $9CA2  B3                         PUSHL
  $9CA3  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $9CA7  CD                         SWAP
  $9CA8  0B                         LOADL_quick   ; inline operand = 11
  $9CA9  BB                         ADD
 >$9CAA  2B                         STORE_quick   ; inline operand = 11
  $9CAB  8D 64                      BYTE_PUSH_imm1         +100
  $9CAD  3B                         PUSH_quick   ; inline operand = 11
  $9CAE  E9 A5 F2 04                CALL_abs_imm1          $F2A5 (min16) {native}, $04
  $9CB2  B3                         PUSHL
  $9CB3  39                         PUSH_quick   ; inline operand = 9
  $9CB4  E9 42 E2 04                CALL_abs_imm1          $E242 (sub_byte_saturating) {bytecode}, $04
  $9CB8  0A                         LOADL_quick   ; inline operand = 10
  $9CB9  D0                         INC
  $9CBA  2A                         STORE_quick   ; inline operand = 10
  $9CBB  D1                         DEC
  $9CBC  09                         LOADL_quick   ; inline operand = 9
  $9CBD  D0                         INC
  $9CBE  29                         STORE_quick   ; inline operand = 9
  $9CBF  D1                         DEC
  $9CC0  0A                         LOADL_quick   ; inline operand = 10
  $9CC1  53                         LOADR_qimm   ; inline operand = 3
  $9CC2  C6                         UCMPLT
  $9CC3  D7 54 9C                   JUMPT_abs              $9C54
  $9CC6  CF                         RETURN

; ============================================================
; sub $9CC7   (frame_off=-6, body @ $9CCC)
; ============================================================
  $9CCC  AC 74 B2                   CALL_abs               $B274 (battle_attacker_prefecture) {native}
  $9CCF  2B                         STORE_quick   ; inline operand = 11
  $9CD0  3B                         PUSH_quick   ; inline operand = 11
  $9CD1  E9 30 9C 02                CALL_abs_imm1          $9C30 (adjust_stats_postbattle) {bytecode}, $02
  $9CD5  A5 DC 77                   BYTE_LOADL_abs         $77DC (battle_winner)
  $9CD8  D7 F5 9C                   JUMPT_abs              $9CF5
  $9CDB  8E F8 00                   PUSH_imm2              $00F8
  $9CDE  0B                         LOADL_quick   ; inline operand = 11
  $9CDF  8F 15                      BYTE_ADD_imm1          +21
  $9CE1  B4                         POPR
  $9CE2  B3                         PUSHL
  $9CE3  D3                         BYTE_DEREF
  $9CE4  DA                         AND
  $9CE5  D4                         BYTE_POPSTORE
  $9CE6  0B                         LOADL_quick   ; inline operand = 11
  $9CE7  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $9CEA  BC                         SUB
  $9CEB  8B 18                      BYTE_LOADR_imm1        +24
  $9CED  B8                         UDIV
  $9CEE  8C 90 72                   LOADR_imm2             $7290 (prefecture_flag)
  $9CF1  BB                         ADD
  $9CF2  B3                         PUSHL
  $9CF3  40                         LOADL_qimm   ; inline operand = 0
  $9CF4  D4                         BYTE_POPSTORE
 >$9CF5  60                         PUSH_qimm   ; inline operand = 0
  $9CF6  E9 4F DD 02                CALL_abs_imm1          $DD4F (list77df_elem) {bytecode}, $02
  $9CFA  2A                         STORE_quick   ; inline operand = 10
  $9CFB  61                         PUSH_qimm   ; inline operand = 1
  $9CFC  E9 4F DD 02                CALL_abs_imm1          $DD4F (list77df_elem) {bytecode}, $02
  $9D00  29                         STORE_quick   ; inline operand = 9
  $9D01  0B                         LOADL_quick   ; inline operand = 11
  $9D02  78                         ADD_qimm   ; inline operand = 8
  $9D03  B3                         PUSHL
  $9D04  8E 0F 27                   PUSH_imm2              $270F
  $9D07  09                         LOADL_quick   ; inline operand = 9
  $9D08  75                         ADD_qimm   ; inline operand = 5
  $9D09  B0                         DEREF
  $9D0A  B3                         PUSHL
  $9D0B  0A                         LOADL_quick   ; inline operand = 10
  $9D0C  75                         ADD_qimm   ; inline operand = 5
  $9D0D  B0                         DEREF
  $9D0E  B4                         POPR
  $9D0F  BB                         ADD
  $9D10  B3                         PUSHL
  $9D11  E9 A5 F2 04                CALL_abs_imm1          $F2A5 (min16) {native}, $04
  $9D15  B1                         POPSTORE
  $9D16  CF                         RETURN

; ============================================================
; sub $9D17   (frame_off=-2, body @ $9D1C)
; ============================================================
  $9D1C  3C                         PUSH_quick   ; inline operand = 12
  $9D1D  E9 74 AA 02                CALL_abs_imm1          $AA74 (find_adjacent_enemy_pref) {native}, $02
  $9D21  2B                         STORE_quick   ; inline operand = 11
  $9D22  0B                         LOADL_quick   ; inline operand = 11
  $9D23  D8 35 9D                   JUMPF_abs              $9D35
  $9D26  3B                         PUSH_quick   ; inline operand = 11
  $9D27  E9 A6 A9 02                CALL_abs_imm1          $A9A6 (prefecture_has_room) {native}, $02
  $9D2B  D8 35 9D                   JUMPF_abs              $9D35
  $9D2E  3C                         PUSH_quick   ; inline operand = 12
  $9D2F  3B                         PUSH_quick   ; inline operand = 11
  $9D30  E9 95 DB 04                CALL_abs_imm1          $DB95 (list_prepend_i0) {bytecode}, $04
  $9D34  CF                         RETURN
 >$9D35  3C                         PUSH_quick   ; inline operand = 12
  $9D36  AC 74 B2                   CALL_abs               $B274 (battle_attacker_prefecture) {native}
  $9D39  B3                         PUSHL
  $9D3A  E9 5C B1 04                CALL_abs_imm1          $B15C (strongest_neighbor_with_room) {native}, $04
  $9D3E  2B                         STORE_quick   ; inline operand = 11
  $9D3F  0B                         LOADL_quick   ; inline operand = 11
  $9D40  D8 4A 9D                   JUMPF_abs              $9D4A
  $9D43  3C                         PUSH_quick   ; inline operand = 12
  $9D44  3B                         PUSH_quick   ; inline operand = 11
  $9D45  E9 95 DB 04                CALL_abs_imm1          $DB95 (list_prepend_i0) {bytecode}, $04
  $9D49  CF                         RETURN
 >$9D4A  3C                         PUSH_quick   ; inline operand = 12
  $9D4B  60                         PUSH_qimm   ; inline operand = 0
  $9D4C  E9 38 AC 04                CALL_abs_imm1          $AC38 (capture_officer) {native}, $04
  $9D50  CF                         RETURN

; ============================================================
; sub $9D51   (frame_off=-9, body @ $9D56)
; ============================================================
  $9D56  0C                         LOADL_quick   ; inline operand = 12
  $9D57  73                         ADD_qimm   ; inline operand = 3
  $9D58  D3                         BYTE_DEREF
  $9D59  8B 12                      BYTE_LOADR_imm1        +18
  $9D5B  B5                         MULT
  $9D5C  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $9D5F  BB                         ADD
  $9D60  85 FD                      STORE_near             $FD
  $9D62  81 FD                      LOADL_near             $FD
  $9D64  8F 11                      BYTE_ADD_imm1          +17
  $9D66  D3                         BYTE_DEREF
  $9D67  8B 3F                      BYTE_LOADR_imm1        +63
  $9D69  DA                         AND
  $9D6A  A2 FF FF                   BYTE_STORE_far         $FFFF
  $9D6D  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $9D70  8B 20                      BYTE_LOADR_imm1        +32
  $9D72  C0                         CMPEQ
  $9D73  D7 7F 9D                   JUMPT_abs              $9D7F
  $9D76  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $9D79  8B 21                      BYTE_LOADR_imm1        +33
  $9D7B  C0                         CMPEQ
  $9D7C  D8 86 9D                   JUMPF_abs              $9D86
 >$9D7F  3C                         PUSH_quick   ; inline operand = 12
  $9D80  60                         PUSH_qimm   ; inline operand = 0
  $9D81  E9 38 AC 04                CALL_abs_imm1          $AC38 (capture_officer) {native}, $04
  $9D85  CF                         RETURN
 >$9D86  81 FD                      LOADL_near             $FD
  $9D88  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $9D8B  BC                         SUB
  $9D8C  8B 12                      BYTE_LOADR_imm1        +18
  $9D8E  B8                         UDIV
  $9D8F  B3                         PUSHL
  $9D90  E9 69 C1 02                CALL_abs_imm1          $C169 {native}, $02
  $9D94  D2                         LSHIFT1
  $9D95  8C 43 72                   LOADR_imm2             $7243 (lord_turn_flag)
  $9D98  BB                         ADD
  $9D99  B0                         DEREF
  $9D9A  51                         LOADR_qimm   ; inline operand = 1
  $9D9B  C0                         CMPEQ
  $9D9C  D8 B1 9D                   JUMPF_abs              $9DB1
  $9D9F  3C                         PUSH_quick   ; inline operand = 12
  $9DA0  81 FD                      LOADL_near             $FD
  $9DA2  74                         ADD_qimm   ; inline operand = 4
  $9DA3  D3                         BYTE_DEREF
  $9DA4  8B 18                      BYTE_LOADR_imm1        +24
  $9DA6  B5                         MULT
  $9DA7  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $9DAA  BB                         ADD
  $9DAB  B3                         PUSHL
  $9DAC  E9 E0 DB 04                CALL_abs_imm1          $DBE0 (list_prepend_i4) {bytecode}, $04
  $9DB0  CF                         RETURN
 >$9DB1  AC 74 B2                   CALL_abs               $B274 (battle_attacker_prefecture) {native}
  $9DB4  85 F7                      STORE_near             $F7
  $9DB6  3C                         PUSH_quick   ; inline operand = 12
  $9DB7  E9 74 AA 02                CALL_abs_imm1          $AA74 (find_adjacent_enemy_pref) {native}, $02
  $9DBB  85 FB                      STORE_near             $FB
  $9DBD  81 FB                      LOADL_near             $FB
  $9DBF  D8 D3 9D                   JUMPF_abs              $9DD3
  $9DC2  87 FB                      PUSH_near              $FB
  $9DC4  E9 A6 A9 02                CALL_abs_imm1          $A9A6 (prefecture_has_room) {native}, $02
  $9DC8  D8 D3 9D                   JUMPF_abs              $9DD3
  $9DCB  3C                         PUSH_quick   ; inline operand = 12
  $9DCC  87 FB                      PUSH_near              $FB
  $9DCE  E9 95 DB 04                CALL_abs_imm1          $DB95 (list_prepend_i0) {bytecode}, $04
  $9DD2  CF                         RETURN
 >$9DD3  3C                         PUSH_quick   ; inline operand = 12
  $9DD4  87 F7                      PUSH_near              $F7
  $9DD6  E9 5C B1 04                CALL_abs_imm1          $B15C (strongest_neighbor_with_room) {native}, $04
  $9DDA  85 F9                      STORE_near             $F9
  $9DDC  81 F9                      LOADL_near             $F9
  $9DDE  D8 E9 9D                   JUMPF_abs              $9DE9
  $9DE1  3C                         PUSH_quick   ; inline operand = 12
  $9DE2  87 F9                      PUSH_near              $F9
  $9DE4  E9 95 DB 04                CALL_abs_imm1          $DB95 (list_prepend_i0) {bytecode}, $04
  $9DE8  CF                         RETURN
 >$9DE9  81 FB                      LOADL_near             $FB
  $9DEB  D8 F7 9D                   JUMPF_abs              $9DF7
  $9DEE  3C                         PUSH_quick   ; inline operand = 12
  $9DEF  87 FB                      PUSH_near              $FB
  $9DF1  60                         PUSH_qimm   ; inline operand = 0
  $9DF2  E9 20 AE 06                CALL_abs_imm1          $AE20 (capture_to_prefecture) {native}, $06
  $9DF6  CF                         RETURN
 >$9DF7  3C                         PUSH_quick   ; inline operand = 12
  $9DF8  87 F7                      PUSH_near              $F7
  $9DFA  E9 01 B1 04                CALL_abs_imm1          $B101 (strongest_serving_neighbor) {native}, $04
  $9DFE  85 FB                      STORE_near             $FB
  $9E00  81 FB                      LOADL_near             $FB
  $9E02  D8 0E 9E                   JUMPF_abs              $9E0E
  $9E05  3C                         PUSH_quick   ; inline operand = 12
  $9E06  87 FB                      PUSH_near              $FB
  $9E08  60                         PUSH_qimm   ; inline operand = 0
  $9E09  E9 20 AE 06                CALL_abs_imm1          $AE20 (capture_to_prefecture) {native}, $06
  $9E0D  CF                         RETURN
 >$9E0E  87 F7                      PUSH_near              $F7
  $9E10  E9 6E AF 02                CALL_abs_imm1          $AF6E (best_empty_neighbor) {native}, $02
  $9E14  85 FB                      STORE_near             $FB
  $9E16  81 FB                      LOADL_near             $FB
  $9E18  D8 23 9E                   JUMPF_abs              $9E23
  $9E1B  3C                         PUSH_quick   ; inline operand = 12
  $9E1C  87 FB                      PUSH_near              $FB
  $9E1E  E9 95 DB 04                CALL_abs_imm1          $DB95 (list_prepend_i0) {bytecode}, $04
  $9E22  CF                         RETURN
 >$9E23  3C                         PUSH_quick   ; inline operand = 12
  $9E24  60                         PUSH_qimm   ; inline operand = 0
  $9E25  E9 38 AC 04                CALL_abs_imm1          $AC38 (capture_officer) {native}, $04
  $9E29  CF                         RETURN

; ============================================================
; sub $9E2A   (frame_off=+0, body @ $9E2F)
; ============================================================
  $9E2F  0C                         LOADL_quick   ; inline operand = 12
  $9E30  8F 11                      BYTE_ADD_imm1          +17
  $9E32  D3                         BYTE_DEREF
  $9E33  8B 3F                      BYTE_LOADR_imm1        +63
  $9E35  DA                         AND
  $9E36  D9 02 00 06 00 43 9E 07 00 43 9E 49 ... SWITCH_noncontig       count=2   ; .table 2 (key,target) + default (noncontiguous); SWITCH 6=>$9E43 7=>$9E43 default=>$9E49
 >$9E43  3C                         PUSH_quick   ; inline operand = 12
  $9E44  E9 51 9D 02                CALL_abs_imm1          $9D51 (place_captured_wanderer) {bytecode}, $02
 >$9E48  CF                         RETURN
 >$9E49  3C                         PUSH_quick   ; inline operand = 12
  $9E4A  E9 17 9D 02                CALL_abs_imm1          $9D17 (place_captured_general) {bytecode}, $02
  $9E4E  D6 48 9E                   JUMP_abs               $9E48

; ============================================================
; sub $9E51   (frame_off=-4, body @ $9E56)
; ============================================================
  $9E56  60                         PUSH_qimm   ; inline operand = 0
  $9E57  E9 F7 D1 02                CALL_abs_imm1          $D1F7 (list_walk_77ed) {bytecode}, $02
  $9E5B  D6 6D 9E                   JUMP_abs               $9E6D
 >$9E5E  3B                         PUSH_quick   ; inline operand = 11
  $9E5F  E9 12 AA 02                CALL_abs_imm1          $AA12 (officer_processed) {native}, $02
  $9E63  D7 6B 9E                   JUMPT_abs              $9E6B
  $9E66  3B                         PUSH_quick   ; inline operand = 11
  $9E67  E9 2A AC 02                CALL_abs_imm1          $AC2A (mark_officer_processed) {bytecode}, $02
 >$9E6B  0B                         LOADL_quick   ; inline operand = 11
  $9E6C  77                         ADD_qimm   ; inline operand = 7
 >$9E6D  2B                         STORE_quick   ; inline operand = 11
  $9E6E  0B                         LOADL_quick   ; inline operand = 11
  $9E6F  B0                         DEREF
  $9E70  2A                         STORE_quick   ; inline operand = 10
  $9E71  D7 5E 9E                   JUMPT_abs              $9E5E
  $9E74  61                         PUSH_qimm   ; inline operand = 1
  $9E75  E9 F7 D1 02                CALL_abs_imm1          $D1F7 (list_walk_77ed) {bytecode}, $02
  $9E79  D6 99 9E                   JUMP_abs               $9E99
 >$9E7C  3B                         PUSH_quick   ; inline operand = 11
  $9E7D  E9 12 AA 02                CALL_abs_imm1          $AA12 (officer_processed) {native}, $02
  $9E81  D8 8D 9E                   JUMPF_abs              $9E8D
  $9E84  0A                         LOADL_quick   ; inline operand = 10
  $9E85  74                         ADD_qimm   ; inline operand = 4
  $9E86  D3                         BYTE_DEREF
  $9E87  8B 31                      BYTE_LOADR_imm1        +49
  $9E89  C9                         UCMPGE
  $9E8A  D8 97 9E                   JUMPF_abs              $9E97
 >$9E8D  3A                         PUSH_quick   ; inline operand = 10
  $9E8E  E9 2A 9E 02                CALL_abs_imm1          $9E2A (place_captured_officer) {bytecode}, $02
  $9E92  3B                         PUSH_quick   ; inline operand = 11
  $9E93  E9 2A AC 02                CALL_abs_imm1          $AC2A (mark_officer_processed) {bytecode}, $02
 >$9E97  0B                         LOADL_quick   ; inline operand = 11
  $9E98  77                         ADD_qimm   ; inline operand = 7
 >$9E99  2B                         STORE_quick   ; inline operand = 11
  $9E9A  0B                         LOADL_quick   ; inline operand = 11
  $9E9B  B0                         DEREF
  $9E9C  2A                         STORE_quick   ; inline operand = 10
  $9E9D  D7 7C 9E                   JUMPT_abs              $9E7C
  $9EA0  CF                         RETURN

; ============================================================
; sub $9EA1   (frame_off=-9, body @ $9EA6)
; ============================================================
  $9EA6  0C                         LOADL_quick   ; inline operand = 12
  $9EA7  73                         ADD_qimm   ; inline operand = 3
  $9EA8  D3                         BYTE_DEREF
  $9EA9  8B 12                      BYTE_LOADR_imm1        +18
  $9EAB  B5                         MULT
  $9EAC  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $9EAF  BB                         ADD
  $9EB0  85 FD                      STORE_near             $FD
  $9EB2  81 FD                      LOADL_near             $FD
  $9EB4  8F 11                      BYTE_ADD_imm1          +17
  $9EB6  D3                         BYTE_DEREF
  $9EB7  8B 3F                      BYTE_LOADR_imm1        +63
  $9EB9  DA                         AND
  $9EBA  A2 FF FF                   BYTE_STORE_far         $FFFF
  $9EBD  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $9EC0  8B 20                      BYTE_LOADR_imm1        +32
  $9EC2  C0                         CMPEQ
  $9EC3  D7 CF 9E                   JUMPT_abs              $9ECF
  $9EC6  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $9EC9  8B 21                      BYTE_LOADR_imm1        +33
  $9ECB  C0                         CMPEQ
  $9ECC  D8 D6 9E                   JUMPF_abs              $9ED6
 >$9ECF  3C                         PUSH_quick   ; inline operand = 12
  $9ED0  60                         PUSH_qimm   ; inline operand = 0
  $9ED1  E9 38 AC 04                CALL_abs_imm1          $AC38 (capture_officer) {native}, $04
  $9ED5  CF                         RETURN
 >$9ED6  81 FD                      LOADL_near             $FD
  $9ED8  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $9EDB  BC                         SUB
  $9EDC  8B 12                      BYTE_LOADR_imm1        +18
  $9EDE  B8                         UDIV
  $9EDF  B3                         PUSHL
  $9EE0  E9 69 C1 02                CALL_abs_imm1          $C169 {native}, $02
  $9EE4  D2                         LSHIFT1
  $9EE5  8C 43 72                   LOADR_imm2             $7243 (lord_turn_flag)
  $9EE8  BB                         ADD
  $9EE9  B0                         DEREF
  $9EEA  51                         LOADR_qimm   ; inline operand = 1
  $9EEB  C0                         CMPEQ
  $9EEC  D8 F6 9E                   JUMPF_abs              $9EF6
  $9EEF  3C                         PUSH_quick   ; inline operand = 12
  $9EF0  60                         PUSH_qimm   ; inline operand = 0
  $9EF1  E9 38 AC 04                CALL_abs_imm1          $AC38 (capture_officer) {native}, $04
  $9EF5  CF                         RETURN
 >$9EF6  AC 74 B2                   CALL_abs               $B274 (battle_attacker_prefecture) {native}
  $9EF9  85 F7                      STORE_near             $F7
  $9EFB  AC 61 B2                   CALL_abs               $B261 (battle_defender_prefecture) {native}
  $9EFE  85 FB                      STORE_near             $FB
  $9F00  83 F7                      LOADR_near             $F7
  $9F02  C1                         CMPNE
  $9F03  D8 19 9F                   JUMPF_abs              $9F19
  $9F06  87 FD                      PUSH_near              $FD
  $9F08  87 FB                      PUSH_near              $FB
  $9F0A  E9 58 AA 04                CALL_abs_imm1          $AA58 (officer_serves_prefecture) {native}, $04
  $9F0E  D8 19 9F                   JUMPF_abs              $9F19
  $9F11  3C                         PUSH_quick   ; inline operand = 12
  $9F12  87 FB                      PUSH_near              $FB
  $9F14  E9 95 DB 04                CALL_abs_imm1          $DB95 (list_prepend_i0) {bytecode}, $04
  $9F18  CF                         RETURN
 >$9F19  3C                         PUSH_quick   ; inline operand = 12
  $9F1A  E9 74 AA 02                CALL_abs_imm1          $AA74 (find_adjacent_enemy_pref) {native}, $02
  $9F1E  85 FB                      STORE_near             $FB
  $9F20  81 FB                      LOADL_near             $FB
  $9F22  D8 36 9F                   JUMPF_abs              $9F36
  $9F25  87 FB                      PUSH_near              $FB
  $9F27  E9 A6 A9 02                CALL_abs_imm1          $A9A6 (prefecture_has_room) {native}, $02
  $9F2B  D8 36 9F                   JUMPF_abs              $9F36
  $9F2E  3C                         PUSH_quick   ; inline operand = 12
  $9F2F  87 FB                      PUSH_near              $FB
  $9F31  E9 95 DB 04                CALL_abs_imm1          $DB95 (list_prepend_i0) {bytecode}, $04
  $9F35  CF                         RETURN
 >$9F36  3C                         PUSH_quick   ; inline operand = 12
  $9F37  87 F7                      PUSH_near              $F7
  $9F39  E9 5C B1 04                CALL_abs_imm1          $B15C (strongest_neighbor_with_room) {native}, $04
  $9F3D  85 F9                      STORE_near             $F9
  $9F3F  81 F9                      LOADL_near             $F9
  $9F41  D8 4C 9F                   JUMPF_abs              $9F4C
  $9F44  3C                         PUSH_quick   ; inline operand = 12
  $9F45  87 F9                      PUSH_near              $F9
  $9F47  E9 95 DB 04                CALL_abs_imm1          $DB95 (list_prepend_i0) {bytecode}, $04
  $9F4B  CF                         RETURN
 >$9F4C  3C                         PUSH_quick   ; inline operand = 12
  $9F4D  60                         PUSH_qimm   ; inline operand = 0
  $9F4E  E9 38 AC 04                CALL_abs_imm1          $AC38 (capture_officer) {native}, $04
  $9F52  CF                         RETURN

; ============================================================
; sub $9F53   (frame_off=-9, body @ $9F58)
; ============================================================
  $9F58  0C                         LOADL_quick   ; inline operand = 12
  $9F59  73                         ADD_qimm   ; inline operand = 3
  $9F5A  D3                         BYTE_DEREF
  $9F5B  8B 12                      BYTE_LOADR_imm1        +18
  $9F5D  B5                         MULT
  $9F5E  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $9F61  BB                         ADD
  $9F62  85 FD                      STORE_near             $FD
  $9F64  81 FD                      LOADL_near             $FD
  $9F66  8F 11                      BYTE_ADD_imm1          +17
  $9F68  D3                         BYTE_DEREF
  $9F69  8B 3F                      BYTE_LOADR_imm1        +63
  $9F6B  DA                         AND
  $9F6C  A2 FF FF                   BYTE_STORE_far         $FFFF
  $9F6F  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $9F72  8B 20                      BYTE_LOADR_imm1        +32
  $9F74  C0                         CMPEQ
  $9F75  D7 81 9F                   JUMPT_abs              $9F81
  $9F78  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $9F7B  8B 21                      BYTE_LOADR_imm1        +33
  $9F7D  C0                         CMPEQ
  $9F7E  D8 88 9F                   JUMPF_abs              $9F88
 >$9F81  3C                         PUSH_quick   ; inline operand = 12
  $9F82  60                         PUSH_qimm   ; inline operand = 0
  $9F83  E9 38 AC 04                CALL_abs_imm1          $AC38 (capture_officer) {native}, $04
  $9F87  CF                         RETURN
 >$9F88  AC 74 B2                   CALL_abs               $B274 (battle_attacker_prefecture) {native}
  $9F8B  85 F7                      STORE_near             $F7
  $9F8D  81 FD                      LOADL_near             $FD
  $9F8F  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $9F92  BC                         SUB
  $9F93  8B 12                      BYTE_LOADR_imm1        +18
  $9F95  B8                         UDIV
  $9F96  B3                         PUSHL
  $9F97  E9 69 C1 02                CALL_abs_imm1          $C169 {native}, $02
  $9F9B  D2                         LSHIFT1
  $9F9C  8C 43 72                   LOADR_imm2             $7243 (lord_turn_flag)
  $9F9F  BB                         ADD
  $9FA0  B0                         DEREF
  $9FA1  D8 B6 9F                   JUMPF_abs              $9FB6
  $9FA4  3C                         PUSH_quick   ; inline operand = 12
  $9FA5  81 FD                      LOADL_near             $FD
  $9FA7  74                         ADD_qimm   ; inline operand = 4
  $9FA8  D3                         BYTE_DEREF
  $9FA9  8B 18                      BYTE_LOADR_imm1        +24
  $9FAB  B5                         MULT
  $9FAC  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $9FAF  BB                         ADD
  $9FB0  B3                         PUSHL
  $9FB1  E9 E0 DB 04                CALL_abs_imm1          $DBE0 (list_prepend_i4) {bytecode}, $04
  $9FB5  CF                         RETURN
 >$9FB6  AC 61 B2                   CALL_abs               $B261 (battle_defender_prefecture) {native}
  $9FB9  85 FB                      STORE_near             $FB
  $9FBB  83 F7                      LOADR_near             $F7
  $9FBD  C1                         CMPNE
  $9FBE  D8 D4 9F                   JUMPF_abs              $9FD4
  $9FC1  87 FD                      PUSH_near              $FD
  $9FC3  87 FB                      PUSH_near              $FB
  $9FC5  E9 58 AA 04                CALL_abs_imm1          $AA58 (officer_serves_prefecture) {native}, $04
  $9FC9  D8 D4 9F                   JUMPF_abs              $9FD4
  $9FCC  3C                         PUSH_quick   ; inline operand = 12
  $9FCD  87 FB                      PUSH_near              $FB
  $9FCF  E9 95 DB 04                CALL_abs_imm1          $DB95 (list_prepend_i0) {bytecode}, $04
  $9FD3  CF                         RETURN
 >$9FD4  3C                         PUSH_quick   ; inline operand = 12
  $9FD5  E9 74 AA 02                CALL_abs_imm1          $AA74 (find_adjacent_enemy_pref) {native}, $02
  $9FD9  85 FB                      STORE_near             $FB
  $9FDB  81 FB                      LOADL_near             $FB
  $9FDD  D8 F1 9F                   JUMPF_abs              $9FF1
  $9FE0  87 FB                      PUSH_near              $FB
  $9FE2  E9 A6 A9 02                CALL_abs_imm1          $A9A6 (prefecture_has_room) {native}, $02
  $9FE6  D8 F1 9F                   JUMPF_abs              $9FF1
  $9FE9  3C                         PUSH_quick   ; inline operand = 12
  $9FEA  87 FB                      PUSH_near              $FB
  $9FEC  E9 95 DB 04                CALL_abs_imm1          $DB95 (list_prepend_i0) {bytecode}, $04
  $9FF0  CF                         RETURN
 >$9FF1  3C                         PUSH_quick   ; inline operand = 12
  $9FF2  87 F7                      PUSH_near              $F7
  $9FF4  E9 5C B1 04                CALL_abs_imm1          $B15C (strongest_neighbor_with_room) {native}, $04
  $9FF8  85 F9                      STORE_near             $F9
  $9FFA  81 F9                      LOADL_near             $F9
  $9FFC  D8 07 A0                   JUMPF_abs              $A007
  $9FFF  3C                         PUSH_quick   ; inline operand = 12

