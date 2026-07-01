VM bytecode disassembly
  ROM:          Bandit Kings of Ancient China (USA).nes
  mode:         bulk dump of bank 10
  opcode spec:  vm-opcodes-v2.toml via nobunaga_vm.OPCODE_INFO (execution-validated lengths)
  labels:       0 CPU addresses named

  bank 10: found 39 bytecode-subroutine stubs

; ============================================================
; sub $A003   (frame_off=+0, body @ $A008)
; ============================================================
  $A008  A4 64 7A                   LOADL_abs              $7A64 (battle_ui_arg)
  $A00B  D5 FF FF 16 00 77 A0 3E A0 42 A0 46 ... SWITCH_contig          limit=22   ; .table 22 word targets (contiguous); SWITCH 1=>$A03E 2=>$A042 3=>$A046 4=>$A04A 5=>$A052 6=>$A04E 7=>$A05B 8=>$A056 9=>$A077 10=>$A077 11=>$A077 12=>$A077 13=>$A077 14=>$A077 15=>$A077 16=>$A077 17=>$A077 18=>$A05F 19=>$A064 20=>$A068 21=>$A06D 22=>$A072 default=>$A077
 >$A03E  AC 89 A1                   CALL_abs               $A189 (cmd_battle_attack) {bytecode}
  $A041  CF                         RETURN
 >$A042  AC 43 A4                   CALL_abs               $A443 (cmd_battle_actions) {bytecode}
  $A045  CF                         RETURN
 >$A046  AC 27 A5                   CALL_abs               $A527 (cmd_battle_replenish) {bytecode}
  $A049  CF                         RETURN
 >$A04A  AC CC A8                   CALL_abs               $A8CC (cmd_battle_move) {bytecode}
  $A04D  CF                         RETURN
 >$A04E  AC 30 AC                   CALL_abs               $AC30 (cmd_battle_transfer) {bytecode}
  $A051  CF                         RETURN
 >$A052  AC 67 AF                   CALL_abs               $AF67 (cmd_battle_retreat) {bytecode}
  $A055  CF                         RETURN
 >$A056  AC 02 B0                   CALL_abs               $B002 (redeploy_units) {bytecode}
  $A059  41                         LOADL_qimm   ; inline operand = 1
  $A05A  CF                         RETURN
 >$A05B  AC C7 B0                   CALL_abs               $B0C7 (deploy_reinforcements) {bytecode}
  $A05E  CF                         RETURN
 >$A05F  AC 26 B3                   CALL_abs               $B326 (draw_battle_window) {bytecode}
  $A062  41                         LOADL_qimm   ; inline operand = 1
  $A063  CF                         RETURN
 >$A064  AC 43 B4                   CALL_abs               $B443 (battle_message_scroll) {bytecode}
  $A067  CF                         RETURN
 >$A068  AC 20 B5                   CALL_abs               $B520 (show_battle_targets) {bytecode}
  $A06B  41                         LOADL_qimm   ; inline operand = 1
  $A06C  CF                         RETURN
 >$A06D  AC FB B5                   CALL_abs               $B5FB (battle_flash_effect) {bytecode}
  $A070  41                         LOADL_qimm   ; inline operand = 1
  $A071  CF                         RETURN
 >$A072  AC 6A B6                   CALL_abs               $B66A (scroll_battle_map) {bytecode}
  $A075  41                         LOADL_qimm   ; inline operand = 1
  $A076  CF                         RETURN
 >$A077  CF                         RETURN

; ============================================================
; sub $A078   (frame_off=+0, body @ $A07D)
; ============================================================
  $A07D  0C                         LOADL_quick   ; inline operand = 12
  $A07E  76                         ADD_qimm   ; inline operand = 6
  $A07F  D3                         BYTE_DEREF
  $A080  B3                         PUSHL
  $A081  0C                         LOADL_quick   ; inline operand = 12
  $A082  75                         ADD_qimm   ; inline operand = 5
  $A083  D3                         BYTE_DEREF
  $A084  B3                         PUSHL
  $A085  E9 01 98 04                CALL_abs_imm1          $9801 (has_enemy_adjacent) {native}, $04
  $A089  D8 A3 A0                   JUMPF_abs              $A0A3
  $A08C  AC 60 90                   CALL_abs               $9060 (draw_message_row) {native}
  $A08F  8E BA B6                   PUSH_imm2              $B6BA (msg_you_areadjacentto_theenemy_attack)
  $A092  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
  $A096  AC B5 9B                   CALL_abs               $9BB5 (confirm_prompt) {native}
  $A099  D8 A3 A0                   JUMPF_abs              $A0A3
  $A09C  3C                         PUSH_quick   ; inline operand = 12
  $A09D  E9 99 A3 02                CALL_abs_imm1          $A399 (do_duel) {bytecode}, $02
  $A0A1  41                         LOADL_qimm   ; inline operand = 1
  $A0A2  CF                         RETURN
 >$A0A3  40                         LOADL_qimm   ; inline operand = 0
  $A0A4  CF                         RETURN

; ============================================================
; sub $A0A5   (frame_off=-12, body @ $A0AA)
; ============================================================
  $A0AA  0C                         LOADL_quick   ; inline operand = 12
  $A0AB  B0                         DEREF
  $A0AC  26                         STORE_quick   ; inline operand = 6
  $A0AD  0D                         LOADL_quick   ; inline operand = 13
  $A0AE  D8 B5 A0                   JUMPF_abs              $A0B5
  $A0B1  46                         LOADL_qimm   ; inline operand = 6
  $A0B2  D6 B6 A0                   JUMP_abs               $A0B6
 >$A0B5  48                         LOADL_qimm   ; inline operand = 8
 >$A0B6  B3                         PUSHL
  $A0B7  06                         LOADL_quick   ; inline operand = 6
  $A0B8  75                         ADD_qimm   ; inline operand = 5
  $A0B9  D3                         BYTE_DEREF
  $A0BA  8B 19                      BYTE_LOADR_imm1        +25
  $A0BC  B8                         UDIV
  $A0BD  B4                         POPR
  $A0BE  BB                         ADD
  $A0BF  28                         STORE_quick   ; inline operand = 8
  $A0C0  27                         STORE_quick   ; inline operand = 7
  $A0C1  40                         LOADL_qimm   ; inline operand = 0
  $A0C2  A9 44 7F                   BYTE_STORE_abs         $7F44 (move_target_dir)
 >$A0C5  08                         LOADL_quick   ; inline operand = 8
  $A0C6  52                         LOADR_qimm   ; inline operand = 2
  $A0C7  C8                         UCMPGT
  $A0C8  D7 E6 A0                   JUMPT_abs              $A0E6
  $A0CB  D6 81 A1                   JUMP_abs               $A181
 >$A0CE  61                         PUSH_qimm   ; inline operand = 1
  $A0CF  06                         LOADL_quick   ; inline operand = 6
  $A0D0  75                         ADD_qimm   ; inline operand = 5
  $A0D1  B3                         PUSHL
  $A0D2  E9 42 E2 04                CALL_abs_imm1          $E242 (sub_byte_saturating) {bytecode}, $04
  $A0D6  3C                         PUSH_quick   ; inline operand = 12
  $A0D7  E9 57 97 02                CALL_abs_imm1          $9757 (officer_routed) {native}, $02
  $A0DB  D8 E4 A0                   JUMPF_abs              $A0E4
  $A0DE  60                         PUSH_qimm   ; inline operand = 0
  $A0DF  3C                         PUSH_quick   ; inline operand = 12
  $A0E0  E9 07 92 04                CALL_abs_imm1          $9207 (draw_unit) {native}, $04
 >$A0E4  41                         LOADL_qimm   ; inline operand = 1
  $A0E5  CF                         RETURN
 >$A0E6  AC DA 8F                   CALL_abs               $8FDA (msg_and_prompt) {native}
  $A0E9  38                         PUSH_quick   ; inline operand = 8
  $A0EA  8E FF B6                   PUSH_imm2              $B6FF (msg_remaining_c2c0)
  $A0ED  E9 87 C6 04                CALL_abs_imm1          $C687 (draw_format) {bytecode}, $04
  $A0F1  0C                         LOADL_quick   ; inline operand = 12
  $A0F2  75                         ADD_qimm   ; inline operand = 5
  $A0F3  D3                         BYTE_DEREF
  $A0F4  2B                         STORE_quick   ; inline operand = 11
  $A0F5  0C                         LOADL_quick   ; inline operand = 12
  $A0F6  76                         ADD_qimm   ; inline operand = 6
  $A0F7  D3                         BYTE_DEREF
  $A0F8  2A                         STORE_quick   ; inline operand = 10
  $A0F9  60                         PUSH_qimm   ; inline operand = 0
  $A0FA  E9 80 9A 02                CALL_abs_imm1          $9A80 (select_move_target) {native}, $02
  $A0FE  29                         STORE_quick   ; inline operand = 9
  $A0FF  8C FF 00                   LOADR_imm2             $00FF
  $A102  C0                         CMPEQ
  $A103  D7 81 A1                   JUMPT_abs              $A181
  $A106  DE F8 FF                   LEAL_far               $FFF8
  $A109  B3                         PUSHL
  $A10A  39                         PUSH_quick   ; inline operand = 9
  $A10B  3C                         PUSH_quick   ; inline operand = 12
  $A10C  8E 0C BC                   PUSH_imm2              $BC0C
  $A10F  8E E2 00                   PUSH_imm2              $00E2
  $A112  62                         PUSH_qimm   ; inline operand = 2
  $A113  E9 18 C1 0C                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0C
  $A117  D8 C5 A0                   JUMPF_abs              $A0C5
  $A11A  39                         PUSH_quick   ; inline operand = 9
  $A11B  3C                         PUSH_quick   ; inline operand = 12
  $A11C  E9 C7 95 04                CALL_abs_imm1          $95C7 (escape_check) {native}, $04
  $A120  D7 3F A1                   JUMPT_abs              $A13F
  $A123  3C                         PUSH_quick   ; inline operand = 12
  $A124  E9 98 86 02                CALL_abs_imm1          $8698 (move_unit_cursor) {native}, $02
  $A128  62                         PUSH_qimm   ; inline operand = 2
  $A129  E9 4C D6 02                CALL_abs_imm1          $D64C (wait_frames_x9) {bytecode}, $02
  $A12D  0B                         LOADL_quick   ; inline operand = 11
  $A12E  A8 26 7F                   STORE_abs              $7F26 (cur_cell_x)
  $A131  0A                         LOADL_quick   ; inline operand = 10
  $A132  A8 28 7F                   STORE_abs              $7F28 (cur_cell_y)
  $A135  3C                         PUSH_quick   ; inline operand = 12
  $A136  E9 98 86 02                CALL_abs_imm1          $8698 (move_unit_cursor) {native}, $02
  $A13A  40                         LOADL_qimm   ; inline operand = 0
  $A13B  28                         STORE_quick   ; inline operand = 8
  $A13C  D6 7A A1                   JUMP_abs               $A17A
 >$A13F  3C                         PUSH_quick   ; inline operand = 12
  $A140  E9 98 86 02                CALL_abs_imm1          $8698 (move_unit_cursor) {native}, $02
  $A144  0D                         LOADL_quick   ; inline operand = 13
  $A145  D8 50 A1                   JUMPF_abs              $A150
  $A148  3C                         PUSH_quick   ; inline operand = 12
  $A149  E9 78 A0 02                CALL_abs_imm1          $A078 (prompt_duel_if_adjacent) {bytecode}, $02
  $A14D  D7 81 A1                   JUMPT_abs              $A181
 >$A150  3C                         PUSH_quick   ; inline operand = 12
  $A151  E9 2F 96 02                CALL_abs_imm1          $962F (is_overwhelmed) {native}, $02
  $A155  D8 5E A1                   JUMPF_abs              $A15E
  $A158  8E 19 B7                   PUSH_imm2              $B719 (msg_we_havebeenstopped_bythe_enemy)
  $A15B  D6 7D A1                   JUMP_abs               $A17D
 >$A15E  3A                         PUSH_quick   ; inline operand = 10
  $A15F  3B                         PUSH_quick   ; inline operand = 11
  $A160  E9 78 89 04                CALL_abs_imm1          $8978 (cell_terrain) {native}, $04
  $A164  8B 10                      BYTE_LOADR_imm1        +16
  $A166  C1                         CMPNE
  $A167  D8 C5 A0                   JUMPF_abs              $A0C5
  $A16A  AA 28 7F                   PUSH_abs               $7F28 (cur_cell_y)
  $A16D  AA 26 7F                   PUSH_abs               $7F26 (cur_cell_x)
  $A170  E9 78 89 04                CALL_abs_imm1          $8978 (cell_terrain) {native}, $04
  $A174  8B 10                      BYTE_LOADR_imm1        +16
  $A176  C0                         CMPEQ
  $A177  D8 C5 A0                   JUMPF_abs              $A0C5
 >$A17A  AA E0 B6                   PUSH_abs               $B6E0
 >$A17D  E9 73 8F 02                CALL_abs_imm1          $8F73 (msg_and_wait) {native}, $02
 >$A181  08                         LOADL_quick   ; inline operand = 8
  $A182  17                         LOADR_quick   ; inline operand = 7
  $A183  C6                         UCMPLT
  $A184  D7 CE A0                   JUMPT_abs              $A0CE
  $A187  40                         LOADL_qimm   ; inline operand = 0
  $A188  CF                         RETURN

; ============================================================
; sub $A189   (frame_off=-2, body @ $A18E)
; ============================================================
 >$A18E  AC 24 90                   CALL_abs               $9024 (draw_action_prompt) {native}
  $A191  61                         PUSH_qimm   ; inline operand = 1
  $A192  E9 3D 8F 02                CALL_abs_imm1          $8F3D (toggle_cursor_sprite) {native}, $02
  $A196  8E 4F B7                   PUSH_imm2              $B74F (msg_regular_chargechoosewhich_typefor)
  $A199  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
  $A19D  AA 90 7A                   PUSH_abs               $7A90 (cur_officer)
  $A1A0  67                         PUSH_qimm   ; inline operand = 7
  $A1A1  E9 23 8F 04                CALL_abs_imm1          $8F23 (draw_char_at) {native}, $04
  $A1A5  62                         PUSH_qimm   ; inline operand = 2
  $A1A6  61                         PUSH_qimm   ; inline operand = 1
  $A1A7  60                         PUSH_qimm   ; inline operand = 0
  $A1A8  A4 94 7A                   LOADL_abs              $7A94 (msg_win_y)
  $A1AB  72                         ADD_qimm   ; inline operand = 2
  $A1AC  B3                         PUSHL
  $A1AD  A4 96 7A                   LOADL_abs              $7A96 (msg_win_x)
  $A1B0  D0                         INC
  $A1B1  B3                         PUSHL
  $A1B2  62                         PUSH_qimm   ; inline operand = 2
  $A1B3  8E 86 A4                   PUSH_imm2              $A486
  $A1B6  8E F0 00                   PUSH_imm2              $00F0
  $A1B9  62                         PUSH_qimm   ; inline operand = 2
  $A1BA  E9 18 C1 12                CALL_abs_imm1          $C118 (call_in_bank) {native}, $12
  $A1BE  2B                         STORE_quick   ; inline operand = 11
  $A1BF  0B                         LOADL_quick   ; inline operand = 11
  $A1C0  8B FF                      BYTE_LOADR_imm1        -1
  $A1C2  C0                         CMPEQ
  $A1C3  D8 C8 A1                   JUMPF_abs              $A1C8
  $A1C6  40                         LOADL_qimm   ; inline operand = 0
  $A1C7  CF                         RETURN
 >$A1C8  0B                         LOADL_quick   ; inline operand = 11
  $A1C9  D1                         DEC
  $A1CA  2B                         STORE_quick   ; inline operand = 11
  $A1CB  AC 24 90                   CALL_abs               $9024 (draw_action_prompt) {native}
  $A1CE  0B                         LOADL_quick   ; inline operand = 11
  $A1CF  D2                         LSHIFT1
  $A1D0  8C 3C B7                   LOADR_imm2             $B73C
  $A1D3  BB                         ADD
  $A1D4  B0                         DEREF
  $A1D5  B3                         PUSHL
  $A1D6  8E 89 B7                   PUSH_imm2              $B789
  $A1D9  E9 87 C6 04                CALL_abs_imm1          $C687 (draw_format) {bytecode}, $04
  $A1DD  3B                         PUSH_quick   ; inline operand = 11
  $A1DE  AA 92 7A                   PUSH_abs               $7A92 (cur_roster_node)
  $A1E1  E9 A5 A0 04                CALL_abs_imm1          $A0A5 (do_move_officer) {bytecode}, $04
  $A1E5  D8 8E A1                   JUMPF_abs              $A18E
  $A1E8  41                         LOADL_qimm   ; inline operand = 1
  $A1E9  CF                         RETURN

; ============================================================
; sub $A1EA   (frame_off=-4, body @ $A1EF)
; ============================================================
  $A1EF  AC DA 8F                   CALL_abs               $8FDA (msg_and_prompt) {native}
  $A1F2  40                         LOADL_qimm   ; inline operand = 0
  $A1F3  A9 44 7F                   BYTE_STORE_abs         $7F44 (move_target_dir)
 >$A1F6  60                         PUSH_qimm   ; inline operand = 0
  $A1F7  E9 80 9A 02                CALL_abs_imm1          $9A80 (select_move_target) {native}, $02
  $A1FB  2B                         STORE_quick   ; inline operand = 11
  $A1FC  8C FF 00                   LOADR_imm2             $00FF
  $A1FF  C0                         CMPEQ
  $A200  D8 05 A2                   JUMPF_abs              $A205
  $A203  40                         LOADL_qimm   ; inline operand = 0
  $A204  CF                         RETURN
 >$A205  3B                         PUSH_quick   ; inline operand = 11
  $A206  0C                         LOADL_quick   ; inline operand = 12
  $A207  76                         ADD_qimm   ; inline operand = 6
  $A208  D3                         BYTE_DEREF
  $A209  B3                         PUSHL
  $A20A  0C                         LOADL_quick   ; inline operand = 12
  $A20B  75                         ADD_qimm   ; inline operand = 5
  $A20C  D3                         BYTE_DEREF
  $A20D  B3                         PUSHL
  $A20E  E9 46 89 06                CALL_abs_imm1          $8946 (enemy_in_dir) {native}, $06
  $A212  2A                         STORE_quick   ; inline operand = 10
  $A213  D8 F6 A1                   JUMPF_abs              $A1F6
  $A216  0A                         LOADL_quick   ; inline operand = 10
  $A217  CF                         RETURN

; ============================================================
; sub $A21C   (frame_off=-2, body @ $A221)
; ============================================================
  $A221  AC 60 90                   CALL_abs               $9060 (draw_message_row) {native}
  $A224  3C                         PUSH_quick   ; inline operand = 12
  $A225  E9 EA A1 02                CALL_abs_imm1          $A1EA (select_adjacent_enemy) {bytecode}, $02
  $A229  2B                         STORE_quick   ; inline operand = 11
  $A22A  D7 2F A2                   JUMPT_abs              $A22F
  $A22D  40                         LOADL_qimm   ; inline operand = 0
  $A22E  CF                         RETURN
 >$A22F  0B                         LOADL_quick   ; inline operand = 11
  $A230  76                         ADD_qimm   ; inline operand = 6
  $A231  D3                         BYTE_DEREF
  $A232  B3                         PUSHL
  $A233  0B                         LOADL_quick   ; inline operand = 11
  $A234  75                         ADD_qimm   ; inline operand = 5
  $A235  D3                         BYTE_DEREF
  $A236  B3                         PUSHL
  $A237  E9 78 89 04                CALL_abs_imm1          $8978 (cell_terrain) {native}, $04
  $A23B  58                         LOADR_qimm   ; inline operand = 8
  $A23C  C0                         CMPEQ
  $A23D  D8 49 A2                   JUMPF_abs              $A249
  $A240  8E 8E B7                   PUSH_imm2              $B78E (msg_the_enemyis_holedup_in_thecastle)
  $A243  E9 73 8F 02                CALL_abs_imm1          $8F73 (msg_and_wait) {native}, $02
  $A247  40                         LOADL_qimm   ; inline operand = 0
  $A248  CF                         RETURN
 >$A249  3B                         PUSH_quick   ; inline operand = 11
  $A24A  3C                         PUSH_quick   ; inline operand = 12
  $A24B  8E B1 B5                   PUSH_imm2              $B5B1
  $A24E  8E E2 00                   PUSH_imm2              $00E2
  $A251  62                         PUSH_qimm   ; inline operand = 2
  $A252  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
  $A256  41                         LOADL_qimm   ; inline operand = 1
  $A257  CF                         RETURN

; ============================================================
; sub $A258   (frame_off=-4, body @ $A25D)
; ============================================================
  $A25D  40                         LOADL_qimm   ; inline operand = 0
  $A25E  A8 CC 79                   STORE_abs              $79CC (blink_callback)
  $A261  40                         LOADL_qimm   ; inline operand = 0
  $A262  2A                         STORE_quick   ; inline operand = 10
 >$A263  40                         LOADL_qimm   ; inline operand = 0
  $A264  2B                         STORE_quick   ; inline operand = 11
 >$A265  3A                         PUSH_quick   ; inline operand = 10
  $A266  3B                         PUSH_quick   ; inline operand = 11
  $A267  E9 14 97 04                CALL_abs_imm1          $9714 (cell_reachable) {native}, $04
  $A26B  D8 74 A2                   JUMPF_abs              $A274
  $A26E  3A                         PUSH_quick   ; inline operand = 10
  $A26F  3B                         PUSH_quick   ; inline operand = 11
  $A270  E9 5E 91 04                CALL_abs_imm1          $915E (refresh_cell) {native}, $04
 >$A274  0B                         LOADL_quick   ; inline operand = 11
  $A275  D0                         INC
  $A276  2B                         STORE_quick   ; inline operand = 11
  $A277  0B                         LOADL_quick   ; inline operand = 11
  $A278  5E                         LOADR_qimm   ; inline operand = 14
  $A279  C6                         UCMPLT
  $A27A  D7 65 A2                   JUMPT_abs              $A265
  $A27D  0A                         LOADL_quick   ; inline operand = 10
  $A27E  D0                         INC
  $A27F  2A                         STORE_quick   ; inline operand = 10
  $A280  0A                         LOADL_quick   ; inline operand = 10
  $A281  5C                         LOADR_qimm   ; inline operand = 12
  $A282  C6                         UCMPLT
  $A283  D7 63 A2                   JUMPT_abs              $A263
  $A286  A5 8E 7A                   BYTE_LOADL_abs         $7A8E (work_cell_y)
  $A289  B3                         PUSHL
  $A28A  A5 8F 7A                   BYTE_LOADL_abs         $7A8F (work_cell_x)
  $A28D  B3                         PUSHL
  $A28E  E9 F0 8F 04                CALL_abs_imm1          $8FF0 (set_unit_screen_pos) {native}, $04
  $A292  8A EA 8F                   LOADL_imm2             $8FEA (anim_frame)
  $A295  A8 CC 79                   STORE_abs              $79CC (blink_callback)
  $A298  CF                         RETURN

; ============================================================
; sub $A299   (frame_off=+0, body @ $A29E)
; ============================================================
  $A29E  AC 21 94                   CALL_abs               $9421 (hide_message_box) {native}
  $A2A1  61                         PUSH_qimm   ; inline operand = 1
  $A2A2  60                         PUSH_qimm   ; inline operand = 0
  $A2A3  61                         PUSH_qimm   ; inline operand = 1
  $A2A4  E9 3F EE 06                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $06
  $A2A8  61                         PUSH_qimm   ; inline operand = 1
  $A2A9  AA 36 7F                   PUSH_abs               $7F36 (battle_sprite_h4)
  $A2AC  60                         PUSH_qimm   ; inline operand = 0
  $A2AD  8D 1E                      BYTE_PUSH_imm1         +30
  $A2AF  8D 20                      BYTE_PUSH_imm1         +32
  $A2B1  60                         PUSH_qimm   ; inline operand = 0
  $A2B2  60                         PUSH_qimm   ; inline operand = 0
  $A2B3  68                         PUSH_qimm   ; inline operand = 8
  $A2B4  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $A2B8  CF                         RETURN

; ============================================================
; sub $A2B9   (frame_off=+0, body @ $A2BE)
; ============================================================
  $A2BE  60                         PUSH_qimm   ; inline operand = 0
  $A2BF  E9 3D 8F 02                CALL_abs_imm1          $8F3D (toggle_cursor_sprite) {native}, $02
  $A2C3  AC FC 93                   CALL_abs               $93FC (hide_command_box) {native}
  $A2C6  AC 21 94                   CALL_abs               $9421 (hide_message_box) {native}
  $A2C9  61                         PUSH_qimm   ; inline operand = 1
  $A2CA  AA 36 7F                   PUSH_abs               $7F36 (battle_sprite_h4)
  $A2CD  60                         PUSH_qimm   ; inline operand = 0
  $A2CE  8D 1E                      BYTE_PUSH_imm1         +30
  $A2D0  8D 20                      BYTE_PUSH_imm1         +32
  $A2D2  60                         PUSH_qimm   ; inline operand = 0
  $A2D3  60                         PUSH_qimm   ; inline operand = 0
  $A2D4  8D 18                      BYTE_PUSH_imm1         +24
  $A2D6  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $A2DA  AC F2 D6                   CALL_abs               $D6F2 (fade_out) {bytecode}
  $A2DD  61                         PUSH_qimm   ; inline operand = 1
  $A2DE  61                         PUSH_qimm   ; inline operand = 1
  $A2DF  61                         PUSH_qimm   ; inline operand = 1
  $A2E0  E9 3F EE 06                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $06
  $A2E4  AC 29 D6                   CALL_abs               $D629 (clear_nametable) {bytecode}
  $A2E7  AC 58 A2                   CALL_abs               $A258 (redraw_battle_grid) {bytecode}
  $A2EA  AC 7C D6                   CALL_abs               $D67C (fade_in) {bytecode}
  $A2ED  AC 24 90                   CALL_abs               $9024 (draw_action_prompt) {native}
  $A2F0  8E B3 B7                   PUSH_imm2              $B7B3 (msg_magic)
  $A2F3  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
  $A2F7  8E BC B7                   PUSH_imm2              $B7BC (msg_are_yousure)
  $A2FA  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
  $A2FE  AC B5 9B                   CALL_abs               $9BB5 (confirm_prompt) {native}
  $A301  D8 15 A3                   JUMPF_abs              $A315
  $A304  AC 99 A2                   CALL_abs               $A299 (restore_after_battle_ui) {bytecode}
  $A307  3C                         PUSH_quick   ; inline operand = 12
  $A308  8E C4 B7                   PUSH_imm2              $B7C4 (msg_sure)
  $A30B  8E E2 00                   PUSH_imm2              $00E2
  $A30E  62                         PUSH_qimm   ; inline operand = 2
  $A30F  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $A313  41                         LOADL_qimm   ; inline operand = 1
  $A314  CF                         RETURN
 >$A315  AC 99 A2                   CALL_abs               $A299 (restore_after_battle_ui) {bytecode}
  $A318  8D 12                      BYTE_PUSH_imm1         +18
  $A31A  E9 03 80 02                CALL_abs_imm1          $8003 (enter_battle_ui) {bytecode}, $02
  $A31E  40                         LOADL_qimm   ; inline operand = 0
  $A31F  CF                         RETURN

; ============================================================
; sub $A320   (frame_off=-4, body @ $A325)
; ============================================================
  $A325  40                         LOADL_qimm   ; inline operand = 0
  $A326  A9 44 7F                   BYTE_STORE_abs         $7F44 (move_target_dir)
 >$A329  AC DA 8F                   CALL_abs               $8FDA (msg_and_prompt) {native}
  $A32C  A4 94 7A                   LOADL_abs              $7A94 (msg_win_y)
  $A32F  76                         ADD_qimm   ; inline operand = 6
  $A330  B3                         PUSHL
  $A331  A4 96 7A                   LOADL_abs              $7A96 (msg_win_x)
  $A334  D0                         INC
  $A335  B3                         PUSHL
  $A336  E9 3A C4 04                CALL_abs_imm1          $C43A (set_cursor_xy) {bytecode}, $04
  $A33A  0C                         LOADL_quick   ; inline operand = 12
  $A33B  73                         ADD_qimm   ; inline operand = 3
  $A33C  D3                         BYTE_DEREF
  $A33D  B3                         PUSHL
  $A33E  8E C9 B7                   PUSH_imm2              $B7C9 (msg_c2volleysremaining_c0)
  $A341  E9 87 C6 04                CALL_abs_imm1          $C687 (draw_format) {bytecode}, $04
  $A345  60                         PUSH_qimm   ; inline operand = 0
  $A346  E9 80 9A 02                CALL_abs_imm1          $9A80 (select_move_target) {native}, $02
  $A34A  2B                         STORE_quick   ; inline operand = 11
  $A34B  8C FF 00                   LOADR_imm2             $00FF
  $A34E  C0                         CMPEQ
  $A34F  D8 54 A3                   JUMPF_abs              $A354
  $A352  40                         LOADL_qimm   ; inline operand = 0
  $A353  CF                         RETURN
 >$A354  3B                         PUSH_quick   ; inline operand = 11
  $A355  0C                         LOADL_quick   ; inline operand = 12
  $A356  76                         ADD_qimm   ; inline operand = 6
  $A357  D3                         BYTE_DEREF
  $A358  B3                         PUSHL
  $A359  0C                         LOADL_quick   ; inline operand = 12
  $A35A  75                         ADD_qimm   ; inline operand = 5
  $A35B  D3                         BYTE_DEREF
  $A35C  B3                         PUSHL
  $A35D  E9 D8 9B 06                CALL_abs_imm1          $9BD8 (move_cursor_dir) {native}, $06
  $A361  8B 11                      BYTE_LOADR_imm1        +17
  $A363  C9                         UCMPGE
  $A364  D7 29 A3                   JUMPT_abs              $A329
  $A367  3B                         PUSH_quick   ; inline operand = 11
  $A368  AA 28 7F                   PUSH_abs               $7F28 (cur_cell_y)
  $A36B  AA 26 7F                   PUSH_abs               $7F26 (cur_cell_x)
  $A36E  E9 D8 9B 06                CALL_abs_imm1          $9BD8 (move_cursor_dir) {native}, $06
  $A372  2A                         STORE_quick   ; inline operand = 10
  $A373  0A                         LOADL_quick   ; inline operand = 10
  $A374  8C FF 00                   LOADR_imm2             $00FF
  $A377  C1                         CMPNE
  $A378  D8 29 A3                   JUMPF_abs              $A329
  $A37B  AA 66 7A                   PUSH_abs               $7A66 (player_side)
  $A37E  AA 28 7F                   PUSH_abs               $7F28 (cur_cell_y)
  $A381  AA 26 7F                   PUSH_abs               $7F26 (cur_cell_x)
  $A384  E9 3B 97 06                CALL_abs_imm1          $973B (cell_side_occupied) {native}, $06
  $A388  D7 29 A3                   JUMPT_abs              $A329
  $A38B  3C                         PUSH_quick   ; inline operand = 12
  $A38C  8E A0 B9                   PUSH_imm2              $B9A0
  $A38F  8E E2 00                   PUSH_imm2              $00E2
  $A392  62                         PUSH_qimm   ; inline operand = 2
  $A393  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $A397  41                         LOADL_qimm   ; inline operand = 1
  $A398  CF                         RETURN

; ============================================================
; sub $A399   (frame_off=-2, body @ $A39E)
; ============================================================
  $A39E  3C                         PUSH_quick   ; inline operand = 12
  $A39F  E9 EA A1 02                CALL_abs_imm1          $A1EA (select_adjacent_enemy) {bytecode}, $02
  $A3A3  2B                         STORE_quick   ; inline operand = 11
  $A3A4  D8 D1 A3                   JUMPF_abs              $A3D1
  $A3A7  60                         PUSH_qimm   ; inline operand = 0
  $A3A8  3C                         PUSH_quick   ; inline operand = 12
  $A3A9  E9 CD 86 04                CALL_abs_imm1          $86CD (stat_tier) {native}, $04
  $A3AD  B3                         PUSHL
  $A3AE  0B                         LOADL_quick   ; inline operand = 11
  $A3AF  76                         ADD_qimm   ; inline operand = 6
  $A3B0  D3                         BYTE_DEREF
  $A3B1  B3                         PUSHL
  $A3B2  0B                         LOADL_quick   ; inline operand = 11
  $A3B3  75                         ADD_qimm   ; inline operand = 5
  $A3B4  D3                         BYTE_DEREF
  $A3B5  B3                         PUSHL
  $A3B6  0C                         LOADL_quick   ; inline operand = 12
  $A3B7  76                         ADD_qimm   ; inline operand = 6
  $A3B8  D3                         BYTE_DEREF
  $A3B9  B3                         PUSHL
  $A3BA  0C                         LOADL_quick   ; inline operand = 12
  $A3BB  75                         ADD_qimm   ; inline operand = 5
  $A3BC  D3                         BYTE_DEREF
  $A3BD  B3                         PUSHL
  $A3BE  E9 A5 8F 0A                CALL_abs_imm1          $8FA5 (animate_clash) {native}, $0A
  $A3C2  3B                         PUSH_quick   ; inline operand = 11
  $A3C3  3C                         PUSH_quick   ; inline operand = 12
  $A3C4  8E 31 BB                   PUSH_imm2              $BB31
  $A3C7  8E E2 00                   PUSH_imm2              $00E2
  $A3CA  62                         PUSH_qimm   ; inline operand = 2
  $A3CB  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
  $A3CF  41                         LOADL_qimm   ; inline operand = 1
  $A3D0  CF                         RETURN
 >$A3D1  40                         LOADL_qimm   ; inline operand = 0
  $A3D2  CF                         RETURN

; ============================================================
; sub $A3D3   (frame_off=-2, body @ $A3D8)
; ============================================================
  $A3D8  0C                         LOADL_quick   ; inline operand = 12
  $A3D9  B0                         DEREF
  $A3DA  2B                         STORE_quick   ; inline operand = 11
  $A3DB  0C                         LOADL_quick   ; inline operand = 12
  $A3DC  76                         ADD_qimm   ; inline operand = 6
  $A3DD  D3                         BYTE_DEREF
  $A3DE  B3                         PUSHL
  $A3DF  0C                         LOADL_quick   ; inline operand = 12
  $A3E0  75                         ADD_qimm   ; inline operand = 5
  $A3E1  D3                         BYTE_DEREF
  $A3E2  B3                         PUSHL
  $A3E3  E9 01 98 04                CALL_abs_imm1          $9801 (has_enemy_adjacent) {native}, $04
  $A3E7  D8 F2 A3                   JUMPF_abs              $A3F2
  $A3EA  3D                         PUSH_quick   ; inline operand = 13
  $A3EB  41                         LOADL_qimm   ; inline operand = 1
  $A3EC  B1                         POPSTORE
  $A3ED  0D                         LOADL_quick   ; inline operand = 13
  $A3EE  76                         ADD_qimm   ; inline operand = 6
  $A3EF  B3                         PUSHL
  $A3F0  41                         LOADL_qimm   ; inline operand = 1
  $A3F1  B1                         POPSTORE
 >$A3F2  0C                         LOADL_quick   ; inline operand = 12
  $A3F3  73                         ADD_qimm   ; inline operand = 3
  $A3F4  D3                         BYTE_DEREF
  $A3F5  50                         LOADR_qimm   ; inline operand = 0
  $A3F6  C8                         UCMPGT
  $A3F7  D8 FF A3                   JUMPF_abs              $A3FF
  $A3FA  0D                         LOADL_quick   ; inline operand = 13
  $A3FB  72                         ADD_qimm   ; inline operand = 2
  $A3FC  B3                         PUSHL
  $A3FD  41                         LOADL_qimm   ; inline operand = 1
  $A3FE  B1                         POPSTORE
 >$A3FF  A4 1C 7F                   LOADL_abs              $7F1C (fire_mode)
  $A402  51                         LOADR_qimm   ; inline operand = 1
  $A403  C0                         CMPEQ
  $A404  D8 42 A4                   JUMPF_abs              $A442
  $A407  62                         PUSH_qimm   ; inline operand = 2
  $A408  3B                         PUSH_quick   ; inline operand = 11
  $A409  E9 16 8A 04                CALL_abs_imm1          $8A16 (officer_stat) {native}, $04
  $A40D  8B 50                      BYTE_LOADR_imm1        +80
  $A40F  C9                         UCMPGE
  $A410  D8 42 A4                   JUMPF_abs              $A442
  $A413  0B                         LOADL_quick   ; inline operand = 11
  $A414  75                         ADD_qimm   ; inline operand = 5
  $A415  D3                         BYTE_DEREF
  $A416  8B 32                      BYTE_LOADR_imm1        +50
  $A418  C9                         UCMPGE
  $A419  D8 42 A4                   JUMPF_abs              $A442
  $A41C  62                         PUSH_qimm   ; inline operand = 2
  $A41D  3B                         PUSH_quick   ; inline operand = 11
  $A41E  E9 16 8A 04                CALL_abs_imm1          $8A16 (officer_stat) {native}, $04
  $A422  B3                         PUSHL
  $A423  3C                         PUSH_quick   ; inline operand = 12
  $A424  8E 21 B7                   PUSH_imm2              $B721
  $A427  8E E2 00                   PUSH_imm2              $00E2
  $A42A  62                         PUSH_qimm   ; inline operand = 2
  $A42B  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
  $A42F  8E C2 B6                   PUSH_imm2              $B6C2
  $A432  8E E2 00                   PUSH_imm2              $00E2
  $A435  62                         PUSH_qimm   ; inline operand = 2
  $A436  E9 18 C1 06                CALL_abs_imm1          $C118 (call_in_bank) {native}, $06
  $A43A  D8 42 A4                   JUMPF_abs              $A442
  $A43D  0D                         LOADL_quick   ; inline operand = 13
  $A43E  74                         ADD_qimm   ; inline operand = 4
  $A43F  B3                         PUSHL
  $A440  41                         LOADL_qimm   ; inline operand = 1
  $A441  B1                         POPSTORE
 >$A442  CF                         RETURN

; ============================================================
; sub $A443   (frame_off=-14, body @ $A448)
; ============================================================
  $A448  60                         PUSH_qimm   ; inline operand = 0
  $A449  68                         PUSH_qimm   ; inline operand = 8
  $A44A  DE F2 FF                   LEAL_far               $FFF2
  $A44D  B3                         PUSHL
  $A44E  E9 5C DD 06                CALL_abs_imm1          $DD5C {native}, $06
  $A452  DE F2 FF                   LEAL_far               $FFF2
  $A455  B3                         PUSHL
  $A456  AA 92 7A                   PUSH_abs               $7A92 (cur_roster_node)
  $A459  E9 D3 A3 04                CALL_abs_imm1          $A3D3 (ai_eval_move_flags) {bytecode}, $04
 >$A45D  AC 24 90                   CALL_abs               $9024 (draw_action_prompt) {native}
  $A460  61                         PUSH_qimm   ; inline operand = 1
  $A461  E9 3D 8F 02                CALL_abs_imm1          $8F3D (toggle_cursor_sprite) {native}, $02
  $A465  8E 0A B8                   PUSH_imm2              $B80A (msg_attack)
  $A468  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
  $A46C  40                         LOADL_qimm   ; inline operand = 0
  $A46D  2A                         STORE_quick   ; inline operand = 10
 >$A46E  0A                         LOADL_quick   ; inline operand = 10
  $A46F  D2                         LSHIFT1
  $A470  8C E9 B7                   LOADR_imm2             $B7E9
  $A473  BB                         ADD
  $A474  B0                         DEREF
  $A475  B3                         PUSHL
  $A476  DE F2 FF                   LEAL_far               $FFF2
  $A479  B3                         PUSHL
  $A47A  0A                         LOADL_quick   ; inline operand = 10
  $A47B  D2                         LSHIFT1
  $A47C  B4                         POPR
  $A47D  BB                         ADD
  $A47E  B0                         DEREF
  $A47F  D8 86 A4                   JUMPF_abs              $A486
  $A482  40                         LOADL_qimm   ; inline operand = 0
  $A483  D6 87 A4                   JUMP_abs               $A487
 >$A486  43                         LOADL_qimm   ; inline operand = 3
 >$A487  B3                         PUSHL
  $A488  8E 14 B8                   PUSH_imm2              $B814
  $A48B  E9 87 C6 06                CALL_abs_imm1          $C687 (draw_format) {bytecode}, $06
  $A48F  0A                         LOADL_quick   ; inline operand = 10
  $A490  D0                         INC
  $A491  2A                         STORE_quick   ; inline operand = 10
  $A492  0A                         LOADL_quick   ; inline operand = 10
  $A493  54                         LOADR_qimm   ; inline operand = 4
  $A494  C6                         UCMPLT
  $A495  D7 6E A4                   JUMPT_abs              $A46E
  $A498  8E 1F B8                   PUSH_imm2              $B81F (msg_c0_do_which)
  $A49B  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
  $A49F  AA 90 7A                   PUSH_abs               $7A90 (cur_officer)
  $A4A2  66                         PUSH_qimm   ; inline operand = 6
  $A4A3  E9 23 8F 04                CALL_abs_imm1          $8F23 (draw_char_at) {native}, $04
 >$A4A7  64                         PUSH_qimm   ; inline operand = 4
  $A4A8  61                         PUSH_qimm   ; inline operand = 1
  $A4A9  60                         PUSH_qimm   ; inline operand = 0
  $A4AA  A4 94 7A                   LOADL_abs              $7A94 (msg_win_y)
  $A4AD  72                         ADD_qimm   ; inline operand = 2
  $A4AE  B3                         PUSHL
  $A4AF  A4 96 7A                   LOADL_abs              $7A96 (msg_win_x)
  $A4B2  D0                         INC
  $A4B3  B3                         PUSHL
  $A4B4  64                         PUSH_qimm   ; inline operand = 4
  $A4B5  8E 86 A4                   PUSH_imm2              $A486
  $A4B8  8E F0 00                   PUSH_imm2              $00F0
  $A4BB  62                         PUSH_qimm   ; inline operand = 2
  $A4BC  E9 18 C1 12                CALL_abs_imm1          $C118 (call_in_bank) {native}, $12
  $A4C0  2B                         STORE_quick   ; inline operand = 11
  $A4C1  0B                         LOADL_quick   ; inline operand = 11
  $A4C2  8B FF                      BYTE_LOADR_imm1        -1
  $A4C4  C0                         CMPEQ
  $A4C5  D8 CA A4                   JUMPF_abs              $A4CA
  $A4C8  40                         LOADL_qimm   ; inline operand = 0
  $A4C9  CF                         RETURN
 >$A4CA  0B                         LOADL_quick   ; inline operand = 11
  $A4CB  D1                         DEC
  $A4CC  2B                         STORE_quick   ; inline operand = 11
  $A4CD  DE F2 FF                   LEAL_far               $FFF2
  $A4D0  B3                         PUSHL
  $A4D1  0B                         LOADL_quick   ; inline operand = 11
  $A4D2  D2                         LSHIFT1
  $A4D3  B4                         POPR
  $A4D4  BB                         ADD
  $A4D5  B0                         DEREF
  $A4D6  D8 A7 A4                   JUMPF_abs              $A4A7
  $A4D9  AC 24 90                   CALL_abs               $9024 (draw_action_prompt) {native}
  $A4DC  0B                         LOADL_quick   ; inline operand = 11
  $A4DD  D2                         LSHIFT1
  $A4DE  8C E9 B7                   LOADR_imm2             $B7E9
  $A4E1  BB                         ADD
  $A4E2  B0                         DEREF
  $A4E3  B3                         PUSHL
  $A4E4  8E 39 B8                   PUSH_imm2              $B839
  $A4E7  E9 87 C6 04                CALL_abs_imm1          $C687 (draw_format) {bytecode}, $04
  $A4EB  0B                         LOADL_quick   ; inline operand = 11
  $A4EC  D5 00 00 04 00 03 A5 FB A4 09 A5 13 ... SWITCH_contig          limit=4   ; .table 4 word targets (contiguous); SWITCH 0=>$A4FB 1=>$A509 2=>$A513 3=>$A51D default=>$A503
 >$A4FB  AA 92 7A                   PUSH_abs               $7A92 (cur_roster_node)
  $A4FE  E9 99 A3 02                CALL_abs_imm1          $A399 (do_duel) {bytecode}, $02
 >$A502  29                         STORE_quick   ; inline operand = 9
 >$A503  09                         LOADL_quick   ; inline operand = 9
  $A504  D8 5D A4                   JUMPF_abs              $A45D
  $A507  41                         LOADL_qimm   ; inline operand = 1
  $A508  CF                         RETURN
 >$A509  AA 92 7A                   PUSH_abs               $7A92 (cur_roster_node)
  $A50C  E9 20 A3 02                CALL_abs_imm1          $A320 (do_charge_command) {bytecode}, $02
  $A510  D6 02 A5                   JUMP_abs               $A502
 >$A513  AA 92 7A                   PUSH_abs               $7A92 (cur_roster_node)
  $A516  E9 B9 A2 02                CALL_abs_imm1          $A2B9 (confirm_surrender) {bytecode}, $02
  $A51A  D6 02 A5                   JUMP_abs               $A502
 >$A51D  AA 92 7A                   PUSH_abs               $7A92 (cur_roster_node)
  $A520  E9 1C A2 02                CALL_abs_imm1          $A21C (do_duel_command) {bytecode}, $02
  $A524  D6 02 A5                   JUMP_abs               $A502

; ============================================================
; sub $A527   (frame_off=+0, body @ $A52C)
; ============================================================
  $A52C  AC 24 90                   CALL_abs               $9024 (draw_action_prompt) {native}
  $A52F  8E 40 B8                   PUSH_imm2              $B840 (msg_are_yousure_b840)
  $A532  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
  $A536  AC B5 9B                   CALL_abs               $9BB5 (confirm_prompt) {native}
  $A539  D7 3E A5                   JUMPT_abs              $A53E
  $A53C  40                         LOADL_qimm   ; inline operand = 0
  $A53D  CF                         RETURN
 >$A53E  AA 92 7A                   PUSH_abs               $7A92 (cur_roster_node)
  $A541  8E 2F B0                   PUSH_imm2              $B02F
  $A544  8E E2 00                   PUSH_imm2              $00E2
  $A547  62                         PUSH_qimm   ; inline operand = 2
  $A548  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $A54C  41                         LOADL_qimm   ; inline operand = 1
  $A54D  CF                         RETURN

; ============================================================
; sub $A54E   (frame_off=-2, body @ $A553)
; ============================================================
  $A553  40                         LOADL_qimm   ; inline operand = 0
  $A554  2B                         STORE_quick   ; inline operand = 11
 >$A555  3B                         PUSH_quick   ; inline operand = 11
  $A556  0C                         LOADL_quick   ; inline operand = 12
  $A557  76                         ADD_qimm   ; inline operand = 6
  $A558  D3                         BYTE_DEREF
  $A559  B3                         PUSHL
  $A55A  0C                         LOADL_quick   ; inline operand = 12
  $A55B  75                         ADD_qimm   ; inline operand = 5
  $A55C  D3                         BYTE_DEREF
  $A55D  B3                         PUSHL
  $A55E  E9 D8 9B 06                CALL_abs_imm1          $9BD8 (move_cursor_dir) {native}, $06
  $A562  AA 28 7F                   PUSH_abs               $7F28 (cur_cell_y)
  $A565  AA 26 7F                   PUSH_abs               $7F26 (cur_cell_x)
  $A568  E9 28 97 04                CALL_abs_imm1          $9728 (cell_targeted) {native}, $04
  $A56C  D8 71 A5                   JUMPF_abs              $A571
  $A56F  41                         LOADL_qimm   ; inline operand = 1
  $A570  CF                         RETURN
 >$A571  0B                         LOADL_quick   ; inline operand = 11
  $A572  D0                         INC
  $A573  2B                         STORE_quick   ; inline operand = 11
  $A574  0B                         LOADL_quick   ; inline operand = 11
  $A575  57                         LOADR_qimm   ; inline operand = 7
  $A576  C6                         UCMPLT
  $A577  D7 55 A5                   JUMPT_abs              $A555
  $A57A  40                         LOADL_qimm   ; inline operand = 0
  $A57B  CF                         RETURN

; ============================================================
; sub $A57C   (frame_off=-2, body @ $A581)
; ============================================================
  $A581  AA 66 7A                   PUSH_abs               $7A66 (player_side)
  $A584  E9 4F DD 02                CALL_abs_imm1          $DD4F (list77df_elem) {bytecode}, $02
  $A588  2B                         STORE_quick   ; inline operand = 11
  $A589  0B                         LOADL_quick   ; inline operand = 11
  $A58A  D3                         BYTE_DEREF
  $A58B  B3                         PUSHL
  $A58C  60                         PUSH_qimm   ; inline operand = 0
  $A58D  E9 22 95 04                CALL_abs_imm1          $9522 (highlight_zone) {native}, $04
  $A591  40                         LOADL_qimm   ; inline operand = 0
  $A592  A8 28 7F                   STORE_abs              $7F28 (cur_cell_y)
  $A595  A8 26 7F                   STORE_abs              $7F26 (cur_cell_x)
  $A598  AC 24 90                   CALL_abs               $9024 (draw_action_prompt) {native}
  $A59B  8E 54 B8                   PUSH_imm2              $B854 (msg_brother_placewhere)
  $A59E  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
  $A5A2  AA 66 7A                   PUSH_abs               $7A66 (player_side)
  $A5A5  E9 6A 88 02                CALL_abs_imm1          $886A (roster_leader) {native}, $02
  $A5A9  B3                         PUSHL
  $A5AA  62                         PUSH_qimm   ; inline operand = 2
  $A5AB  E9 23 8F 04                CALL_abs_imm1          $8F23 (draw_char_at) {native}, $04
  $A5AF  0C                         LOADL_quick   ; inline operand = 12
  $A5B0  B0                         DEREF
  $A5B1  B3                         PUSHL
  $A5B2  65                         PUSH_qimm   ; inline operand = 5
  $A5B3  E9 23 8F 04                CALL_abs_imm1          $8F23 (draw_char_at) {native}, $04
 >$A5B7  AC C8 99                   CALL_abs               $99C8 (read_move_input) {native}
  $A5BA  D8 B7 A5                   JUMPF_abs              $A5B7
  $A5BD  0B                         LOADL_quick   ; inline operand = 11
  $A5BE  D3                         BYTE_DEREF
  $A5BF  B3                         PUSHL
  $A5C0  A4 28 7F                   LOADL_abs              $7F28 (cur_cell_y)
  $A5C3  5E                         LOADR_qimm   ; inline operand = 14
  $A5C4  B5                         MULT
  $A5C5  A6 26 7F                   LOADR_abs              $7F26 (cur_cell_x)
  $A5C8  BB                         ADD
  $A5C9  8C 94 7C                   LOADR_imm2             $7C94 (cell_owner_grid)
  $A5CC  BB                         ADD
  $A5CD  D3                         BYTE_DEREF
  $A5CE  B4                         POPR
  $A5CF  C0                         CMPEQ
  $A5D0  D8 B7 A5                   JUMPF_abs              $A5B7
  $A5D3  62                         PUSH_qimm   ; inline operand = 2
  $A5D4  AA 28 7F                   PUSH_abs               $7F28 (cur_cell_y)
  $A5D7  AA 26 7F                   PUSH_abs               $7F26 (cur_cell_x)
  $A5DA  E9 3B 97 06                CALL_abs_imm1          $973B (cell_side_occupied) {native}, $06
  $A5DE  D7 B7 A5                   JUMPT_abs              $A5B7
  $A5E1  3C                         PUSH_quick   ; inline operand = 12
  $A5E2  E9 79 85 02                CALL_abs_imm1          $8579 (place_unit_cursor) {native}, $02
  $A5E6  AC 21 94                   CALL_abs               $9421 (hide_message_box) {native}
  $A5E9  0B                         LOADL_quick   ; inline operand = 11
  $A5EA  D3                         BYTE_DEREF
  $A5EB  B3                         PUSHL
  $A5EC  61                         PUSH_qimm   ; inline operand = 1
  $A5ED  E9 22 95 04                CALL_abs_imm1          $9522 (highlight_zone) {native}, $04
  $A5F1  CF                         RETURN

; ============================================================
; sub $A5F5   (frame_off=-3, body @ $A5FA)
; ============================================================
  $A5FA  0C                         LOADL_quick   ; inline operand = 12
  $A5FB  74                         ADD_qimm   ; inline operand = 4
  $A5FC  D3                         BYTE_DEREF
  $A5FD  8C F0 00                   LOADR_imm2             $00F0
  $A600  DA                         AND
  $A601  D8 42 A6                   JUMPF_abs              $A642
  $A604  61                         PUSH_qimm   ; inline operand = 1
  $A605  DE FF FF                   LEAL_far               $FFFF
  $A608  B3                         PUSHL
  $A609  0D                         LOADL_quick   ; inline operand = 13
  $A60A  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $A60D  BC                         SUB
  $A60E  8B 12                      BYTE_LOADR_imm1        +18
  $A610  B8                         UDIV
  $A611  8B 18                      BYTE_LOADR_imm1        +24
  $A613  B5                         MULT
  $A614  8C 17 80                   LOADR_imm2             $8017
  $A617  BB                         ADD
  $A618  B3                         PUSHL
  $A619  8E FB 00                   PUSH_imm2              $00FB
  $A61C  61                         PUSH_qimm   ; inline operand = 1
  $A61D  E9 DC F2 0A                CALL_abs_imm1          $F2DC (memcpy_banked) {native}, $0A
  $A621  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A624  8C 80 00                   LOADR_imm2             $0080
  $A627  DA                         AND
  $A628  85 FD                      STORE_near             $FD
  $A62A  81 FD                      LOADL_near             $FD
  $A62C  D8 35 A6                   JUMPF_abs              $A635
  $A62F  8A 88 B8                   LOADL_imm2             $B888
  $A632  D6 38 A6                   JUMP_abs               $A638
 >$A635  8A 8B B8                   LOADL_imm2             $B88B
 >$A638  B3                         PUSHL
  $A639  8E 77 B8                   PUSH_imm2              $B877 (msg_s_ispreparing)
  $A63C  E9 87 C6 04                CALL_abs_imm1          $C687 (draw_format) {bytecode}, $04
  $A640  41                         LOADL_qimm   ; inline operand = 1
  $A641  CF                         RETURN
 >$A642  40                         LOADL_qimm   ; inline operand = 0
  $A643  CF                         RETURN

; ============================================================
; sub $A644   (frame_off=-12, body @ $A649)
; ============================================================
  $A649  41                         LOADL_qimm   ; inline operand = 1
  $A64A  29                         STORE_quick   ; inline operand = 9
  $A64B  60                         PUSH_qimm   ; inline operand = 0
  $A64C  61                         PUSH_qimm   ; inline operand = 1
  $A64D  8E 4A AC                   PUSH_imm2              $AC4A
  $A650  8E F0 00                   PUSH_imm2              $00F0
  $A653  62                         PUSH_qimm   ; inline operand = 2
  $A654  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
  $A658  2A                         STORE_quick   ; inline operand = 10
  $A659  B3                         PUSHL
  $A65A  8E A9 AB                   PUSH_imm2              $ABA9
  $A65D  8E F0 00                   PUSH_imm2              $00F0
  $A660  62                         PUSH_qimm   ; inline operand = 2
  $A661  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $A665  60                         PUSH_qimm   ; inline operand = 0
  $A666  61                         PUSH_qimm   ; inline operand = 1
  $A667  E9 6A 88 02                CALL_abs_imm1          $886A (roster_leader) {native}, $02
  $A66B  B3                         PUSHL
  $A66C  3A                         PUSH_quick   ; inline operand = 10
  $A66D  8E 54 AB                   PUSH_imm2              $AB54
  $A670  8E F0 00                   PUSH_imm2              $00F0
  $A673  62                         PUSH_qimm   ; inline operand = 2
  $A674  E9 18 C1 0C                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0C
  $A678  60                         PUSH_qimm   ; inline operand = 0
  $A679  8D 46                      BYTE_PUSH_imm1         +70
  $A67B  8E 8C 7E                   PUSH_imm2              $7E8C (battle_multi_flag)
  $A67E  E9 5C DD 06                CALL_abs_imm1          $DD5C {native}, $06
  $A682  AC FC 93                   CALL_abs               $93FC (hide_command_box) {native}
  $A685  AC 21 94                   CALL_abs               $9421 (hide_message_box) {native}
  $A688  A4 22 7F                   LOADL_abs              $7F22 (unit_scr_x)
  $A68B  5F                         LOADR_qimm   ; inline operand = 15
  $A68C  C8                         UCMPGT
  $A68D  D8 94 A6                   JUMPF_abs              $A694
  $A690  41                         LOADL_qimm   ; inline operand = 1
  $A691  D6 96 A6                   JUMP_abs               $A696
 >$A694  89 13                      BYTE_LOADL_imm1        +19
 >$A696  A8 2A 7F                   STORE_abs              $7F2A (deploy_win_x)
  $A699  A4 2A 7F                   LOADL_abs              $7F2A (deploy_win_x)
  $A69C  D0                         INC
  $A69D  26                         STORE_quick   ; inline operand = 6
  $A69E  61                         PUSH_qimm   ; inline operand = 1
  $A69F  AA 34 7F                   PUSH_abs               $7F34 (battle_sprite_h3)
  $A6A2  AA 78 7A                   PUSH_abs               $7A78 (deploy_sprite_chr)
  $A6A5  8D 1B                      BYTE_PUSH_imm1         +27
  $A6A7  6C                         PUSH_qimm   ; inline operand = 12
  $A6A8  62                         PUSH_qimm   ; inline operand = 2
  $A6A9  AA 2A 7F                   PUSH_abs               $7F2A (deploy_win_x)
  $A6AC  8D 18                      BYTE_PUSH_imm1         +24
  $A6AE  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $A6B2  8E F6 00                   PUSH_imm2              $00F6
  $A6B5  8E E4 B3                   PUSH_imm2              $B3E4
  $A6B8  8E 5C B1                   PUSH_imm2              $B15C
  $A6BB  8D 1B                      BYTE_PUSH_imm1         +27
  $A6BD  6C                         PUSH_qimm   ; inline operand = 12
  $A6BE  62                         PUSH_qimm   ; inline operand = 2
  $A6BF  AA 2A 7F                   PUSH_abs               $7F2A (deploy_win_x)
  $A6C2  68                         PUSH_qimm   ; inline operand = 8
  $A6C3  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $A6C7  40                         LOADL_qimm   ; inline operand = 0
  $A6C8  A8 1A 7F                   STORE_abs              $7F1A (deploy_page)
  $A6CB  61                         PUSH_qimm   ; inline operand = 1
  $A6CC  8E 47 79                   PUSH_imm2              $7947 (officer_list_buf)
  $A6CF  E9 EE 90 04                CALL_abs_imm1          $90EE (draw_deploy_grid) {native}, $04
 >$A6D3  60                         PUSH_qimm   ; inline operand = 0
  $A6D4  60                         PUSH_qimm   ; inline operand = 0
  $A6D5  63                         PUSH_qimm   ; inline operand = 3
  $A6D6  6A                         PUSH_qimm   ; inline operand = 10
  $A6D7  8D 19                      BYTE_PUSH_imm1         +25
  $A6D9  36                         PUSH_quick   ; inline operand = 6
  $A6DA  67                         PUSH_qimm   ; inline operand = 7
  $A6DB  E9 3F EE 0E                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0E
  $A6DF  8D 19                      BYTE_PUSH_imm1         +25
  $A6E1  36                         PUSH_quick   ; inline operand = 6
  $A6E2  E9 3A C4 04                CALL_abs_imm1          $C43A (set_cursor_xy) {bytecode}, $04
  $A6E6  06                         LOADL_quick   ; inline operand = 6
  $A6E7  8F 20                      BYTE_ADD_imm1          +32
  $A6E9  B3                         PUSHL
  $A6EA  8E 8F B8                   PUSH_imm2              $B88F (msg_rcall_whofor_help)
  $A6ED  E9 87 C6 04                CALL_abs_imm1          $C687 (draw_format) {bytecode}, $04
  $A6F1  3A                         PUSH_quick   ; inline operand = 10
  $A6F2  E9 CC 98 02                CALL_abs_imm1          $98CC (select_deploy_slot) {native}, $02
  $A6F6  2B                         STORE_quick   ; inline operand = 11
  $A6F7  41                         LOADL_qimm   ; inline operand = 1
  $A6F8  A8 BC 79                   STORE_abs              $79BC (menu_init_flag)
  $A6FB  0B                         LOADL_quick   ; inline operand = 11
  $A6FC  8C FF 00                   LOADR_imm2             $00FF
  $A6FF  C0                         CMPEQ
  $A700  D8 1C A7                   JUMPF_abs              $A71C
  $A703  40                         LOADL_qimm   ; inline operand = 0
  $A704  29                         STORE_quick   ; inline operand = 9
  $A705  D6 79 A7                   JUMP_abs               $A779
 >$A708  38                         PUSH_quick   ; inline operand = 8
  $A709  8E 7B BC                   PUSH_imm2              $BC7B
  $A70C  8E E2 00                   PUSH_imm2              $00E2
  $A70F  62                         PUSH_qimm   ; inline operand = 2
  $A710  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $A714  37                         PUSH_quick   ; inline operand = 7
  $A715  E9 7C A5 02                CALL_abs_imm1          $A57C (place_unit_manual) {bytecode}, $02
  $A719  D6 A6 A7                   JUMP_abs               $A7A6
 >$A71C  0B                         LOADL_quick   ; inline operand = 11
  $A71D  D2                         LSHIFT1
  $A71E  8C 47 79                   LOADR_imm2             $7947 (officer_list_buf)
  $A721  BB                         ADD
  $A722  B0                         DEREF
  $A723  28                         STORE_quick   ; inline operand = 8
  $A724  38                         PUSH_quick   ; inline operand = 8
  $A725  8E D6 AC                   PUSH_imm2              $ACD6
  $A728  8E F0 00                   PUSH_imm2              $00F0
  $A72B  62                         PUSH_qimm   ; inline operand = 2
  $A72C  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $A730  27                         STORE_quick   ; inline operand = 7
  $A731  60                         PUSH_qimm   ; inline operand = 0
  $A732  60                         PUSH_qimm   ; inline operand = 0
  $A733  63                         PUSH_qimm   ; inline operand = 3
  $A734  6A                         PUSH_qimm   ; inline operand = 10
  $A735  8D 19                      BYTE_PUSH_imm1         +25
  $A737  36                         PUSH_quick   ; inline operand = 6
  $A738  67                         PUSH_qimm   ; inline operand = 7
  $A739  E9 3F EE 0E                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0E
  $A73D  8D 19                      BYTE_PUSH_imm1         +25
  $A73F  36                         PUSH_quick   ; inline operand = 6
  $A740  E9 FB C6 04                CALL_abs_imm1          $C6FB (set_cursor_clamped) {bytecode}, $04
  $A744  A4 6A 7A                   LOADL_abs              $7A6A (side1_officer)
  $A747  73                         ADD_qimm   ; inline operand = 3
  $A748  B0                         DEREF
  $A749  18                         LOADR_quick   ; inline operand = 8
  $A74A  C1                         CMPNE
  $A74B  D8 5F A7                   JUMPF_abs              $A75F
  $A74E  8D 26                      BYTE_PUSH_imm1         +38
  $A750  38                         PUSH_quick   ; inline operand = 8
  $A751  8E A2 A1                   PUSH_imm2              $A1A2
  $A754  8E F0 00                   PUSH_imm2              $00F0
  $A757  62                         PUSH_qimm   ; inline operand = 2
  $A758  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
  $A75C  D8 68 A7                   JUMPF_abs              $A768
 >$A75F  38                         PUSH_quick   ; inline operand = 8
  $A760  37                         PUSH_quick   ; inline operand = 7
  $A761  E9 F5 A5 04                CALL_abs_imm1          $A5F5 (draw_officer_status_line) {bytecode}, $04
  $A765  D8 70 A7                   JUMPF_abs              $A770
 >$A768  61                         PUSH_qimm   ; inline operand = 1
  $A769  E9 5A D6 02                CALL_abs_imm1          $D65A (delay_abortable) {bytecode}, $02
  $A76D  D6 D3 A6                   JUMP_abs               $A6D3
 >$A770  8D 30                      BYTE_PUSH_imm1         +48
  $A772  07                         LOADL_quick   ; inline operand = 7
  $A773  72                         ADD_qimm   ; inline operand = 2
  $A774  B4                         POPR
  $A775  B3                         PUSHL
  $A776  D3                         BYTE_DEREF
  $A777  DB                         OR
  $A778  D4                         BYTE_POPSTORE
 >$A779  40                         LOADL_qimm   ; inline operand = 0
  $A77A  A8 BC 79                   STORE_abs              $79BC (menu_init_flag)
  $A77D  61                         PUSH_qimm   ; inline operand = 1
  $A77E  AA 34 7F                   PUSH_abs               $7F34 (battle_sprite_h3)
  $A781  AA 78 7A                   PUSH_abs               $7A78 (deploy_sprite_chr)
  $A784  8D 1B                      BYTE_PUSH_imm1         +27
  $A786  6C                         PUSH_qimm   ; inline operand = 12
  $A787  62                         PUSH_qimm   ; inline operand = 2
  $A788  AA 2A 7F                   PUSH_abs               $7F2A (deploy_win_x)
  $A78B  68                         PUSH_qimm   ; inline operand = 8
  $A78C  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $A790  09                         LOADL_quick   ; inline operand = 9
  $A791  D7 08 A7                   JUMPT_abs              $A708
  $A794  A5 8E 7A                   BYTE_LOADL_abs         $7A8E (work_cell_y)
  $A797  B3                         PUSHL
  $A798  A5 8F 7A                   BYTE_LOADL_abs         $7A8F (work_cell_x)
  $A79B  B3                         PUSHL
  $A79C  E9 F0 8F 04                CALL_abs_imm1          $8FF0 (set_unit_screen_pos) {native}, $04
  $A7A0  8D 12                      BYTE_PUSH_imm1         +18
  $A7A2  E9 03 80 02                CALL_abs_imm1          $8003 (enter_battle_ui) {bytecode}, $02
 >$A7A6  09                         LOADL_quick   ; inline operand = 9
  $A7A7  CF                         RETURN

; ============================================================
; sub $A7A8   (frame_off=+0, body @ $A7AD)
; ============================================================
  $A7AD  8E A6 B8                   PUSH_imm2              $B8A6 (msg_are_yousure_b8a6)
  $A7B0  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
  $A7B4  AC B5 9B                   CALL_abs               $9BB5 (confirm_prompt) {native}
  $A7B7  D8 C8 A7                   JUMPF_abs              $A7C8
  $A7BA  3C                         PUSH_quick   ; inline operand = 12
  $A7BB  8E 4F B0                   PUSH_imm2              $B04F
  $A7BE  8E E2 00                   PUSH_imm2              $00E2
  $A7C1  62                         PUSH_qimm   ; inline operand = 2
  $A7C2  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $A7C6  41                         LOADL_qimm   ; inline operand = 1
  $A7C7  CF                         RETURN
 >$A7C8  40                         LOADL_qimm   ; inline operand = 0
  $A7C9  CF                         RETURN

; ============================================================
; sub $A7CA   (frame_off=-7, body @ $A7CF)
; ============================================================
  $A7CF  0C                         LOADL_quick   ; inline operand = 12
  $A7D0  B0                         DEREF
  $A7D1  85 F9                      STORE_near             $F9
  $A7D3  62                         PUSH_qimm   ; inline operand = 2
  $A7D4  87 F9                      PUSH_near              $F9
  $A7D6  E9 16 8A 04                CALL_abs_imm1          $8A16 (officer_stat) {native}, $04
  $A7DA  A2 FB FF                   BYTE_STORE_far         $FFFB
  $A7DD  40                         LOADL_qimm   ; inline operand = 0
  $A7DE  A9 44 7F                   BYTE_STORE_abs         $7F44 (move_target_dir)
 >$A7E1  AC 60 90                   CALL_abs               $9060 (draw_message_row) {native}
  $A7E4  AC DA 8F                   CALL_abs               $8FDA (msg_and_prompt) {native}
  $A7E7  60                         PUSH_qimm   ; inline operand = 0
  $A7E8  E9 80 9A 02                CALL_abs_imm1          $9A80 (select_move_target) {native}, $02
  $A7EC  2B                         STORE_quick   ; inline operand = 11
  $A7ED  8C FF 00                   LOADR_imm2             $00FF
  $A7F0  C0                         CMPEQ
  $A7F1  D8 F6 A7                   JUMPF_abs              $A7F6
  $A7F4  40                         LOADL_qimm   ; inline operand = 0
  $A7F5  CF                         RETURN
 >$A7F6  3B                         PUSH_quick   ; inline operand = 11
  $A7F7  0C                         LOADL_quick   ; inline operand = 12
  $A7F8  76                         ADD_qimm   ; inline operand = 6
  $A7F9  D3                         BYTE_DEREF
  $A7FA  B3                         PUSHL
  $A7FB  0C                         LOADL_quick   ; inline operand = 12
  $A7FC  75                         ADD_qimm   ; inline operand = 5
  $A7FD  D3                         BYTE_DEREF
  $A7FE  B3                         PUSHL
  $A7FF  E9 D8 9B 06                CALL_abs_imm1          $9BD8 (move_cursor_dir) {native}, $06
  $A803  2A                         STORE_quick   ; inline operand = 10
  $A804  0A                         LOADL_quick   ; inline operand = 10
  $A805  8C FF 00                   LOADR_imm2             $00FF
  $A808  C0                         CMPEQ
  $A809  D7 E1 A7                   JUMPT_abs              $A7E1
  $A80C  AA 66 7A                   PUSH_abs               $7A66 (player_side)
  $A80F  AA 28 7F                   PUSH_abs               $7F28 (cur_cell_y)
  $A812  AA 26 7F                   PUSH_abs               $7F26 (cur_cell_x)
  $A815  E9 3B 97 06                CALL_abs_imm1          $973B (cell_side_occupied) {native}, $06
  $A819  D7 E1 A7                   JUMPT_abs              $A7E1
  $A81C  87 F9                      PUSH_near              $F9
  $A81E  8E AB B2                   PUSH_imm2              $B2AB
  $A821  8E E2 00                   PUSH_imm2              $00E2
  $A824  62                         PUSH_qimm   ; inline operand = 2
  $A825  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $A829  AA 28 7F                   PUSH_abs               $7F28 (cur_cell_y)
  $A82C  AA 26 7F                   PUSH_abs               $7F26 (cur_cell_x)
  $A82F  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $A832  B3                         PUSHL
  $A833  8E ED B0                   PUSH_imm2              $B0ED
  $A836  8E E2 00                   PUSH_imm2              $00E2
  $A839  62                         PUSH_qimm   ; inline operand = 2
  $A83A  E9 18 C1 0C                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0C
  $A83E  D8 47 A8                   JUMPF_abs              $A847
  $A841  8E B3 B8                   PUSH_imm2              $B8B3 (msg_you_madea_goodfireball)
  $A844  D6 4A A8                   JUMP_abs               $A84A
 >$A847  8E CD B8                   PUSH_imm2              $B8CD (msg_youcouldn_tmake_agoodfireball)
 >$A84A  E9 73 8F 02                CALL_abs_imm1          $8F73 (msg_and_wait) {native}, $02
  $A84E  60                         PUSH_qimm   ; inline operand = 0
  $A84F  3C                         PUSH_quick   ; inline operand = 12
  $A850  E9 07 92 04                CALL_abs_imm1          $9207 (draw_unit) {native}, $04
  $A854  41                         LOADL_qimm   ; inline operand = 1
  $A855  CF                         RETURN

; ============================================================
; sub $A856   (frame_off=-4, body @ $A85B)
; ============================================================
  $A85B  0C                         LOADL_quick   ; inline operand = 12
  $A85C  B0                         DEREF
  $A85D  2B                         STORE_quick   ; inline operand = 11
  $A85E  0B                         LOADL_quick   ; inline operand = 11
  $A85F  77                         ADD_qimm   ; inline operand = 7
  $A860  2A                         STORE_quick   ; inline operand = 10
  $A861  0A                         LOADL_quick   ; inline operand = 10
  $A862  72                         ADD_qimm   ; inline operand = 2
  $A863  D3                         BYTE_DEREF
  $A864  8B 3C                      BYTE_LOADR_imm1        +60
  $A866  C9                         UCMPGE
  $A867  D8 75 A8                   JUMPF_abs              $A875
  $A86A  A4 1C 7F                   LOADL_abs              $7F1C (fire_mode)
  $A86D  52                         LOADR_qimm   ; inline operand = 2
  $A86E  C6                         UCMPLT
  $A86F  D8 75 A8                   JUMPF_abs              $A875
  $A872  3D                         PUSH_quick   ; inline operand = 13
  $A873  41                         LOADL_qimm   ; inline operand = 1
  $A874  B1                         POPSTORE
 >$A875  0A                         LOADL_quick   ; inline operand = 10
  $A876  D0                         INC
  $A877  D3                         BYTE_DEREF
  $A878  8B 28                      BYTE_LOADR_imm1        +40
  $A87A  C9                         UCMPGE
  $A87B  D8 8B A8                   JUMPF_abs              $A88B
  $A87E  3C                         PUSH_quick   ; inline operand = 12
  $A87F  E9 4E A5 02                CALL_abs_imm1          $A54E (any_adjacent_targeted) {bytecode}, $02
  $A883  D8 8B A8                   JUMPF_abs              $A88B
  $A886  0D                         LOADL_quick   ; inline operand = 13
  $A887  72                         ADD_qimm   ; inline operand = 2
  $A888  B3                         PUSHL
  $A889  41                         LOADL_qimm   ; inline operand = 1
  $A88A  B1                         POPSTORE
 >$A88B  A4 66 7A                   LOADL_abs              $7A66 (player_side)
  $A88E  51                         LOADR_qimm   ; inline operand = 1
  $A88F  C0                         CMPEQ
  $A890  D8 CB A8                   JUMPF_abs              $A8CB
  $A893  61                         PUSH_qimm   ; inline operand = 1
  $A894  61                         PUSH_qimm   ; inline operand = 1
  $A895  8E 4A AC                   PUSH_imm2              $AC4A
  $A898  8E F0 00                   PUSH_imm2              $00F0
  $A89B  62                         PUSH_qimm   ; inline operand = 2
  $A89C  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
  $A8A0  5A                         LOADR_qimm   ; inline operand = 10
  $A8A1  C2                         SCMPLT
  $A8A2  D8 CB A8                   JUMPF_abs              $A8CB
  $A8A5  60                         PUSH_qimm   ; inline operand = 0
  $A8A6  61                         PUSH_qimm   ; inline operand = 1
  $A8A7  8E 4A AC                   PUSH_imm2              $AC4A
  $A8AA  8E F0 00                   PUSH_imm2              $00F0
  $A8AD  62                         PUSH_qimm   ; inline operand = 2
  $A8AE  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
  $A8B2  50                         LOADR_qimm   ; inline operand = 0
  $A8B3  C4                         SCMPGT
  $A8B4  D8 CB A8                   JUMPF_abs              $A8CB
  $A8B7  60                         PUSH_qimm   ; inline operand = 0
  $A8B8  A4 6A 7A                   LOADL_abs              $7A6A (side1_officer)
  $A8BB  D3                         BYTE_DEREF
  $A8BC  B3                         PUSHL
  $A8BD  E9 9A 89 04                CALL_abs_imm1          $899A (count_zone_cells) {native}, $04
  $A8C1  50                         LOADR_qimm   ; inline operand = 0
  $A8C2  C8                         UCMPGT
  $A8C3  D8 CB A8                   JUMPF_abs              $A8CB
  $A8C6  0D                         LOADL_quick   ; inline operand = 13
  $A8C7  74                         ADD_qimm   ; inline operand = 4
  $A8C8  B3                         PUSHL
  $A8C9  41                         LOADL_qimm   ; inline operand = 1
  $A8CA  B1                         POPSTORE
 >$A8CB  CF                         RETURN

; ============================================================
; sub $A8CC   (frame_off=-12, body @ $A8D1)
; ============================================================
  $A8D1  60                         PUSH_qimm   ; inline operand = 0
  $A8D2  66                         PUSH_qimm   ; inline operand = 6
  $A8D3  DE F4 FF                   LEAL_far               $FFF4
  $A8D6  B3                         PUSHL
  $A8D7  E9 5C DD 06                CALL_abs_imm1          $DD5C {native}, $06
  $A8DB  DE F4 FF                   LEAL_far               $FFF4
  $A8DE  B3                         PUSHL
  $A8DF  AA 92 7A                   PUSH_abs               $7A92 (cur_roster_node)
  $A8E2  E9 56 A8 04                CALL_abs_imm1          $A856 (ai_eval_action_flags2) {bytecode}, $04
 >$A8E6  AC 24 90                   CALL_abs               $9024 (draw_action_prompt) {native}
  $A8E9  61                         PUSH_qimm   ; inline operand = 1
  $A8EA  E9 3D 8F 02                CALL_abs_imm1          $8F3D (toggle_cursor_sprite) {native}, $02
  $A8EE  8E 11 B9                   PUSH_imm2              $B911 (msg_special)
  $A8F1  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
  $A8F5  40                         LOADL_qimm   ; inline operand = 0
  $A8F6  2A                         STORE_quick   ; inline operand = 10
 >$A8F7  0A                         LOADL_quick   ; inline operand = 10
  $A8F8  D2                         LSHIFT1
  $A8F9  8C F0 B8                   LOADR_imm2             $B8F0
  $A8FC  BB                         ADD
  $A8FD  B0                         DEREF
  $A8FE  B3                         PUSHL
  $A8FF  DE F4 FF                   LEAL_far               $FFF4
  $A902  B3                         PUSHL
  $A903  0A                         LOADL_quick   ; inline operand = 10
  $A904  D2                         LSHIFT1
  $A905  B4                         POPR
  $A906  BB                         ADD
  $A907  B0                         DEREF
  $A908  D8 0F A9                   JUMPF_abs              $A90F
  $A90B  40                         LOADL_qimm   ; inline operand = 0
  $A90C  D6 10 A9                   JUMP_abs               $A910
 >$A90F  43                         LOADL_qimm   ; inline operand = 3
 >$A910  B3                         PUSHL
  $A911  8E 1C B9                   PUSH_imm2              $B91C
  $A914  E9 87 C6 06                CALL_abs_imm1          $C687 (draw_format) {bytecode}, $06
  $A918  0A                         LOADL_quick   ; inline operand = 10
  $A919  D0                         INC
  $A91A  2A                         STORE_quick   ; inline operand = 10
  $A91B  0A                         LOADL_quick   ; inline operand = 10
  $A91C  53                         LOADR_qimm   ; inline operand = 3
  $A91D  C6                         UCMPLT
  $A91E  D7 F7 A8                   JUMPT_abs              $A8F7
  $A921  8E 27 B9                   PUSH_imm2              $B927 (msg_c0_do_which_b927)
  $A924  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
  $A928  AA 90 7A                   PUSH_abs               $7A90 (cur_officer)
  $A92B  65                         PUSH_qimm   ; inline operand = 5
  $A92C  E9 23 8F 04                CALL_abs_imm1          $8F23 (draw_char_at) {native}, $04
 >$A930  63                         PUSH_qimm   ; inline operand = 3
  $A931  61                         PUSH_qimm   ; inline operand = 1
  $A932  60                         PUSH_qimm   ; inline operand = 0
  $A933  A4 94 7A                   LOADL_abs              $7A94 (msg_win_y)
  $A936  72                         ADD_qimm   ; inline operand = 2
  $A937  B3                         PUSHL
  $A938  A4 96 7A                   LOADL_abs              $7A96 (msg_win_x)
  $A93B  D0                         INC
  $A93C  B3                         PUSHL
  $A93D  63                         PUSH_qimm   ; inline operand = 3
  $A93E  8E 86 A4                   PUSH_imm2              $A486
  $A941  8E F0 00                   PUSH_imm2              $00F0
  $A944  62                         PUSH_qimm   ; inline operand = 2
  $A945  E9 18 C1 12                CALL_abs_imm1          $C118 (call_in_bank) {native}, $12
  $A949  2B                         STORE_quick   ; inline operand = 11
  $A94A  0B                         LOADL_quick   ; inline operand = 11
  $A94B  8B FF                      BYTE_LOADR_imm1        -1
  $A94D  C0                         CMPEQ
  $A94E  D8 53 A9                   JUMPF_abs              $A953
  $A951  40                         LOADL_qimm   ; inline operand = 0
  $A952  CF                         RETURN
 >$A953  0B                         LOADL_quick   ; inline operand = 11
  $A954  D1                         DEC
  $A955  2B                         STORE_quick   ; inline operand = 11
  $A956  DE F4 FF                   LEAL_far               $FFF4
  $A959  B3                         PUSHL
  $A95A  0B                         LOADL_quick   ; inline operand = 11
  $A95B  D2                         LSHIFT1
  $A95C  B4                         POPR
  $A95D  BB                         ADD
  $A95E  B0                         DEREF
  $A95F  D8 30 A9                   JUMPF_abs              $A930
  $A962  AC 24 90                   CALL_abs               $9024 (draw_action_prompt) {native}
  $A965  0B                         LOADL_quick   ; inline operand = 11
  $A966  52                         LOADR_qimm   ; inline operand = 2
  $A967  C6                         UCMPLT
  $A968  D8 7A A9                   JUMPF_abs              $A97A
  $A96B  0B                         LOADL_quick   ; inline operand = 11
  $A96C  D2                         LSHIFT1
  $A96D  8C F0 B8                   LOADR_imm2             $B8F0
  $A970  BB                         ADD
  $A971  B0                         DEREF
  $A972  B3                         PUSHL
  $A973  8E 41 B9                   PUSH_imm2              $B941
  $A976  E9 87 C6 04                CALL_abs_imm1          $C687 (draw_format) {bytecode}, $04
 >$A97A  0B                         LOADL_quick   ; inline operand = 11
  $A97B  D9 03 00 00 00 8C A9 01 00 9A A9 02 ... SWITCH_noncontig       count=3   ; .table 3 (key,target) + default (noncontiguous); SWITCH 0=>$A98C 1=>$A99A 2=>$A9A4 default=>$A994
 >$A98C  AA 92 7A                   PUSH_abs               $7A92 (cur_roster_node)
  $A98F  E9 CA A7 02                CALL_abs_imm1          $A7CA (do_move_command) {bytecode}, $02
 >$A993  29                         STORE_quick   ; inline operand = 9
 >$A994  09                         LOADL_quick   ; inline operand = 9
  $A995  D8 E6 A8                   JUMPF_abs              $A8E6
  $A998  41                         LOADL_qimm   ; inline operand = 1
  $A999  CF                         RETURN
 >$A99A  AA 92 7A                   PUSH_abs               $7A92 (cur_roster_node)
  $A99D  E9 A8 A7 02                CALL_abs_imm1          $A7A8 (do_ranged_command) {bytecode}, $02
  $A9A1  D6 93 A9                   JUMP_abs               $A993
 >$A9A4  AA 92 7A                   PUSH_abs               $7A92 (cur_roster_node)
  $A9A7  E9 44 A6 02                CALL_abs_imm1          $A644 (deploy_menu) {bytecode}, $02
  $A9AB  D6 93 A9                   JUMP_abs               $A993

; ============================================================
; sub $A9AE   (frame_off=-17, body @ $A9B3)
; ============================================================
  $A9B3  0C                         LOADL_quick   ; inline operand = 12
  $A9B4  D2                         LSHIFT1
  $A9B5  8C 47 79                   LOADR_imm2             $7947 (officer_list_buf)
  $A9B8  BB                         ADD
  $A9B9  B0                         DEREF
  $A9BA  2B                         STORE_quick   ; inline operand = 11
  $A9BB  0B                         LOADL_quick   ; inline operand = 11
  $A9BC  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $A9BF  BC                         SUB
  $A9C0  8B 12                      BYTE_LOADR_imm1        +18
  $A9C2  B8                         UDIV
  $A9C3  8B 18                      BYTE_LOADR_imm1        +24
  $A9C5  B5                         MULT
  $A9C6  8C 04 80                   LOADR_imm2             $8004
  $A9C9  BB                         ADD
  $A9CA  2A                         STORE_quick   ; inline operand = 10
  $A9CB  3B                         PUSH_quick   ; inline operand = 11
  $A9CC  8E D6 AC                   PUSH_imm2              $ACD6
  $A9CF  8E F0 00                   PUSH_imm2              $00F0
  $A9D2  62                         PUSH_qimm   ; inline operand = 2
  $A9D3  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $A9D7  29                         STORE_quick   ; inline operand = 9
  $A9D8  63                         PUSH_qimm   ; inline operand = 3
  $A9D9  DE F1 FF                   LEAL_far               $FFF1
  $A9DC  B3                         PUSHL
  $A9DD  0B                         LOADL_quick   ; inline operand = 11
  $A9DE  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $A9E1  BC                         SUB
  $A9E2  8B 12                      BYTE_LOADR_imm1        +18
  $A9E4  B8                         UDIV
  $A9E5  8B 18                      BYTE_LOADR_imm1        +24
  $A9E7  B5                         MULT
  $A9E8  8C 18 80                   LOADR_imm2             $8018
  $A9EB  BB                         ADD
  $A9EC  B3                         PUSHL
  $A9ED  8E FB 00                   PUSH_imm2              $00FB
  $A9F0  61                         PUSH_qimm   ; inline operand = 1
  $A9F1  E9 DC F2 0A                CALL_abs_imm1          $F2DC (memcpy_banked) {native}, $0A
  $A9F5  DE F1 FF                   LEAL_far               $FFF1
  $A9F8  28                         STORE_quick   ; inline operand = 8
  $A9F9  0B                         LOADL_quick   ; inline operand = 11
  $A9FA  77                         ADD_qimm   ; inline operand = 7
  $A9FB  27                         STORE_quick   ; inline operand = 7
  $A9FC  60                         PUSH_qimm   ; inline operand = 0
  $A9FD  60                         PUSH_qimm   ; inline operand = 0
  $A9FE  8D 19                      BYTE_PUSH_imm1         +25
  $AA00  6A                         PUSH_qimm   ; inline operand = 10
  $AA01  A4 2C 7F                   LOADL_abs              $7F2C (deploy_win_y)
  $AA04  D0                         INC
  $AA05  B3                         PUSHL
  $AA06  A4 2A 7F                   LOADL_abs              $7F2A (deploy_win_x)
  $AA09  D0                         INC
  $AA0A  B3                         PUSHL
  $AA0B  67                         PUSH_qimm   ; inline operand = 7
  $AA0C  E9 3F EE 0E                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0E
  $AA10  3B                         PUSH_quick   ; inline operand = 11
  $AA11  A4 2C 7F                   LOADL_abs              $7F2C (deploy_win_y)
  $AA14  D0                         INC
  $AA15  B3                         PUSHL
  $AA16  A4 2A 7F                   LOADL_abs              $7F2A (deploy_win_x)
  $AA19  72                         ADD_qimm   ; inline operand = 2
  $AA1A  B3                         PUSHL
  $AA1B  8E E1 B3                   PUSH_imm2              $B3E1
  $AA1E  8E F0 00                   PUSH_imm2              $00F0
  $AA21  62                         PUSH_qimm   ; inline operand = 2
  $AA22  E9 18 C1 0C                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0C
  $AA26  60                         PUSH_qimm   ; inline operand = 0
  $AA27  E9 A7 C6 02                CALL_abs_imm1          $C6A7 (draw_fmt_de18) {bytecode}, $02
  $AA2B  3B                         PUSH_quick   ; inline operand = 11
  $AA2C  60                         PUSH_qimm   ; inline operand = 0
  $AA2D  69                         PUSH_qimm   ; inline operand = 9
  $AA2E  A4 2A 7F                   LOADL_abs              $7F2A (deploy_win_x)
  $AA31  D0                         INC
  $AA32  B3                         PUSHL
  $AA33  E9 0A D5 08                CALL_abs_imm1          $D50A (draw_char_tiles) {bytecode}, $08
  $AA37  0B                         LOADL_quick   ; inline operand = 11
  $AA38  8F 11                      BYTE_ADD_imm1          +17
  $AA3A  D3                         BYTE_DEREF
  $AA3B  8B 3F                      BYTE_LOADR_imm1        +63
  $AA3D  DA                         AND
  $AA3E  53                         LOADR_qimm   ; inline operand = 3
  $AA3F  C0                         CMPEQ
  $AA40  D7 85 AA                   JUMPT_abs              $AA85
  $AA43  0B                         LOADL_quick   ; inline operand = 11
  $AA44  8F 11                      BYTE_ADD_imm1          +17
  $AA46  D3                         BYTE_DEREF
  $AA47  8B 3F                      BYTE_LOADR_imm1        +63
  $AA49  DA                         AND
  $AA4A  D8 85 AA                   JUMPF_abs              $AA85
  $AA4D  60                         PUSH_qimm   ; inline operand = 0
  $AA4E  8E E8 00                   PUSH_imm2              $00E8
  $AA51  61                         PUSH_qimm   ; inline operand = 1
  $AA52  6A                         PUSH_qimm   ; inline operand = 10
  $AA53  6B                         PUSH_qimm   ; inline operand = 11
  $AA54  A4 2A 7F                   LOADL_abs              $7F2A (deploy_win_x)
  $AA57  D0                         INC
  $AA58  B3                         PUSHL
  $AA59  67                         PUSH_qimm   ; inline operand = 7
  $AA5A  E9 3F EE 0E                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0E
  $AA5E  6B                         PUSH_qimm   ; inline operand = 11
  $AA5F  A4 2A 7F                   LOADL_abs              $7F2A (deploy_win_x)
  $AA62  73                         ADD_qimm   ; inline operand = 3
  $AA63  B3                         PUSHL
  $AA64  E9 3A C4 04                CALL_abs_imm1          $C43A (set_cursor_xy) {bytecode}, $04
  $AA68  8E 88 B9                   PUSH_imm2              $B988 (msg_serves)
  $AA6B  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
  $AA6F  0B                         LOADL_quick   ; inline operand = 11
  $AA70  73                         ADD_qimm   ; inline operand = 3
  $AA71  D3                         BYTE_DEREF
  $AA72  8B 12                      BYTE_LOADR_imm1        +18
  $AA74  B5                         MULT
  $AA75  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $AA78  BB                         ADD
  $AA79  B3                         PUSHL
  $AA7A  60                         PUSH_qimm   ; inline operand = 0
  $AA7B  6C                         PUSH_qimm   ; inline operand = 12
  $AA7C  A4 2A 7F                   LOADL_abs              $7F2A (deploy_win_x)
  $AA7F  D0                         INC
  $AA80  B3                         PUSHL
  $AA81  E9 0A D5 08                CALL_abs_imm1          $D50A (draw_char_tiles) {bytecode}, $08
 >$AA85  40                         LOADL_qimm   ; inline operand = 0
  $AA86  85 EF                      STORE_near             $EF
 >$AA88  8E F3 00                   PUSH_imm2              $00F3
  $AA8B  81 EF                      LOADL_near             $EF
  $AA8D  D2                         LSHIFT1
  $AA8E  8C 5C B9                   LOADR_imm2             $B95C
  $AA91  BB                         ADD
  $AA92  B0                         DEREF
  $AA93  B3                         PUSHL
  $AA94  81 EF                      LOADL_near             $EF
  $AA96  D2                         LSHIFT1
  $AA97  8C 48 B9                   LOADR_imm2             $B948
  $AA9A  BB                         ADD
  $AA9B  B0                         DEREF
  $AA9C  B3                         PUSHL
  $AA9D  62                         PUSH_qimm   ; inline operand = 2
  $AA9E  62                         PUSH_qimm   ; inline operand = 2
  $AA9F  81 EF                      LOADL_near             $EF
  $AAA1  D2                         LSHIFT1
  $AAA2  7E                         ADD_qimm   ; inline operand = 14
  $AAA3  B3                         PUSHL
  $AAA4  A4 2A 7F                   LOADL_abs              $7F2A (deploy_win_x)
  $AAA7  D0                         INC
  $AAA8  B3                         PUSHL
  $AAA9  68                         PUSH_qimm   ; inline operand = 8
  $AAAA  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $AAAE  8E F3 00                   PUSH_imm2              $00F3
  $AAB1  81 EF                      LOADL_near             $EF
  $AAB3  75                         ADD_qimm   ; inline operand = 5
  $AAB4  D2                         LSHIFT1
  $AAB5  8C 5C B9                   LOADR_imm2             $B95C
  $AAB8  BB                         ADD
  $AAB9  B0                         DEREF
  $AABA  B3                         PUSHL
  $AABB  81 EF                      LOADL_near             $EF
  $AABD  75                         ADD_qimm   ; inline operand = 5
  $AABE  D2                         LSHIFT1
  $AABF  8C 48 B9                   LOADR_imm2             $B948
  $AAC2  BB                         ADD
  $AAC3  B0                         DEREF
  $AAC4  B3                         PUSHL
  $AAC5  62                         PUSH_qimm   ; inline operand = 2
  $AAC6  62                         PUSH_qimm   ; inline operand = 2
  $AAC7  81 EF                      LOADL_near             $EF
  $AAC9  D2                         LSHIFT1
  $AACA  7E                         ADD_qimm   ; inline operand = 14
  $AACB  B3                         PUSHL
  $AACC  A4 2A 7F                   LOADL_abs              $7F2A (deploy_win_x)
  $AACF  76                         ADD_qimm   ; inline operand = 6
  $AAD0  B3                         PUSHL
  $AAD1  68                         PUSH_qimm   ; inline operand = 8
  $AAD2  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $AAD6  81 EF                      LOADL_near             $EF
  $AAD8  D0                         INC
  $AAD9  85 EF                      STORE_near             $EF
  $AADB  81 EF                      LOADL_near             $EF
  $AADD  55                         LOADR_qimm   ; inline operand = 5
  $AADE  C2                         SCMPLT
  $AADF  D7 88 AA                   JUMPT_abs              $AA88
  $AAE2  6E                         PUSH_qimm   ; inline operand = 14
  $AAE3  A4 2A 7F                   LOADL_abs              $7F2A (deploy_win_x)
  $AAE6  73                         ADD_qimm   ; inline operand = 3
  $AAE7  B3                         PUSHL
  $AAE8  E9 FB C6 04                CALL_abs_imm1          $C6FB (set_cursor_clamped) {bytecode}, $04
  $AAEC  A4 2A 7F                   LOADL_abs              $7F2A (deploy_win_x)
  $AAEF  8F 23                      BYTE_ADD_imm1          +35
  $AAF1  B3                         PUSHL
  $AAF2  8E 8F B9                   PUSH_imm2              $B98F
  $AAF5  E9 82 CB 04                CALL_abs_imm1          $CB82 (draw_format_2x) {bytecode}, $04
  $AAF9  3D                         PUSH_quick   ; inline operand = 13
  $AAFA  E9 4F DD 02                CALL_abs_imm1          $DD4F (list77df_elem) {bytecode}, $02
  $AAFE  72                         ADD_qimm   ; inline operand = 2
  $AAFF  D3                         BYTE_DEREF
  $AB00  B3                         PUSHL
  $AB01  07                         LOADL_quick   ; inline operand = 7
  $AB02  72                         ADD_qimm   ; inline operand = 2
  $AB03  D3                         BYTE_DEREF
  $AB04  B3                         PUSHL
  $AB05  07                         LOADL_quick   ; inline operand = 7
  $AB06  D0                         INC
  $AB07  D3                         BYTE_DEREF
  $AB08  B3                         PUSHL
  $AB09  07                         LOADL_quick   ; inline operand = 7
  $AB0A  D3                         BYTE_DEREF
  $AB0B  B3                         PUSHL
  $AB0C  0B                         LOADL_quick   ; inline operand = 11
  $AB0D  75                         ADD_qimm   ; inline operand = 5
  $AB0E  D3                         BYTE_DEREF
  $AB0F  B3                         PUSHL
  $AB10  8E 94 B9                   PUSH_imm2              $B994
  $AB13  E9 82 CB 0C                CALL_abs_imm1          $CB82 (draw_format_2x) {bytecode}, $0C
  $AB17  6E                         PUSH_qimm   ; inline operand = 14
  $AB18  A4 2A 7F                   LOADL_abs              $7F2A (deploy_win_x)
  $AB1B  78                         ADD_qimm   ; inline operand = 8
  $AB1C  B3                         PUSHL
  $AB1D  E9 FB C6 04                CALL_abs_imm1          $C6FB (set_cursor_clamped) {bytecode}, $04
  $AB21  A4 2A 7F                   LOADL_abs              $7F2A (deploy_win_x)
  $AB24  8F 28                      BYTE_ADD_imm1          +40
  $AB26  B3                         PUSHL
  $AB27  8E AC B9                   PUSH_imm2              $B9AC
  $AB2A  E9 82 CB 04                CALL_abs_imm1          $CB82 (draw_format_2x) {bytecode}, $04
  $AB2E  3D                         PUSH_quick   ; inline operand = 13
  $AB2F  E9 4F DD 02                CALL_abs_imm1          $DD4F (list77df_elem) {bytecode}, $02
  $AB33  D0                         INC
  $AB34  D3                         BYTE_DEREF
  $AB35  B3                         PUSHL
  $AB36  08                         LOADL_quick   ; inline operand = 8
  $AB37  72                         ADD_qimm   ; inline operand = 2
  $AB38  D3                         BYTE_DEREF
  $AB39  B3                         PUSHL
  $AB3A  08                         LOADL_quick   ; inline operand = 8
  $AB3B  D0                         INC
  $AB3C  D3                         BYTE_DEREF
  $AB3D  B3                         PUSHL
  $AB3E  08                         LOADL_quick   ; inline operand = 8
  $AB3F  D3                         BYTE_DEREF
  $AB40  B3                         PUSHL
  $AB41  0B                         LOADL_quick   ; inline operand = 11
  $AB42  8F 10                      BYTE_ADD_imm1          +16
  $AB44  D3                         BYTE_DEREF
  $AB45  B3                         PUSHL
  $AB46  8E B1 B9                   PUSH_imm2              $B9B1
  $AB49  E9 82 CB 0C                CALL_abs_imm1          $CB82 (draw_format_2x) {bytecode}, $0C
  $AB4D  A4 2A 7F                   LOADL_abs              $7F2A (deploy_win_x)
  $AB50  8F 21                      BYTE_ADD_imm1          +33
  $AB52  B3                         PUSHL
  $AB53  8E C9 B9                   PUSH_imm2              $B9C9
  $AB56  E9 82 CB 04                CALL_abs_imm1          $CB82 (draw_format_2x) {bytecode}, $04
  $AB5A  39                         PUSH_quick   ; inline operand = 9
  $AB5B  E9 B9 95 02                CALL_abs_imm1          $95B9 (officer_captured) {native}, $02
  $AB5F  D8 78 AB                   JUMPF_abs              $AB78
  $AB62  8E F3 00                   PUSH_imm2              $00F3
  $AB65  8E 3C A5                   PUSH_imm2              $A53C
  $AB68  8E 38 A5                   PUSH_imm2              $A538
  $AB6B  62                         PUSH_qimm   ; inline operand = 2
  $AB6C  62                         PUSH_qimm   ; inline operand = 2
  $AB6D  64                         PUSH_qimm   ; inline operand = 4
  $AB6E  A4 2A 7F                   LOADL_abs              $7F2A (deploy_win_x)
  $AB71  78                         ADD_qimm   ; inline operand = 8
  $AB72  B3                         PUSHL
  $AB73  68                         PUSH_qimm   ; inline operand = 8
  $AB74  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
 >$AB78  39                         PUSH_quick   ; inline operand = 9
  $AB79  E9 AE 95 02                CALL_abs_imm1          $95AE (officer_charged) {native}, $02
  $AB7D  D8 96 AB                   JUMPF_abs              $AB96
  $AB80  8E F3 00                   PUSH_imm2              $00F3
  $AB83  8E 44 A5                   PUSH_imm2              $A544
  $AB86  8E 40 A5                   PUSH_imm2              $A540
  $AB89  62                         PUSH_qimm   ; inline operand = 2
  $AB8A  62                         PUSH_qimm   ; inline operand = 2
  $AB8B  67                         PUSH_qimm   ; inline operand = 7
  $AB8C  A4 2A 7F                   LOADL_abs              $7F2A (deploy_win_x)
  $AB8F  78                         ADD_qimm   ; inline operand = 8
  $AB90  B3                         PUSHL
  $AB91  68                         PUSH_qimm   ; inline operand = 8
  $AB92  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
 >$AB96  CF                         RETURN

; ============================================================
; sub $AB97   (frame_off=+0, body @ $AB9C)
; ============================================================
  $AB9C  0C                         LOADL_quick   ; inline operand = 12
  $AB9D  76                         ADD_qimm   ; inline operand = 6
  $AB9E  D3                         BYTE_DEREF
  $AB9F  B3                         PUSHL
  $ABA0  0C                         LOADL_quick   ; inline operand = 12
  $ABA1  75                         ADD_qimm   ; inline operand = 5
  $ABA2  D3                         BYTE_DEREF
  $ABA3  B3                         PUSHL
  $ABA4  E9 F0 8F 04                CALL_abs_imm1          $8FF0 (set_unit_screen_pos) {native}, $04
  $ABA8  61                         PUSH_qimm   ; inline operand = 1
  $ABA9  E9 3D 8F 02                CALL_abs_imm1          $8F3D (toggle_cursor_sprite) {native}, $02
  $ABAD  CF                         RETURN

; ============================================================
; sub $ABAE   (frame_off=-2, body @ $ABB3)
; ============================================================
  $ABB3  A4 2A 7F                   LOADL_abs              $7F2A (deploy_win_x)
  $ABB6  D0                         INC
  $ABB7  2B                         STORE_quick   ; inline operand = 11
  $ABB8  60                         PUSH_qimm   ; inline operand = 0
  $ABB9  60                         PUSH_qimm   ; inline operand = 0
  $ABBA  8D 19                      BYTE_PUSH_imm1         +25
  $ABBC  6A                         PUSH_qimm   ; inline operand = 10
  $ABBD  63                         PUSH_qimm   ; inline operand = 3
  $ABBE  3B                         PUSH_quick   ; inline operand = 11
  $ABBF  67                         PUSH_qimm   ; inline operand = 7
  $ABC0  E9 3F EE 0E                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0E
  $ABC4  63                         PUSH_qimm   ; inline operand = 3
  $ABC5  3B                         PUSH_quick   ; inline operand = 11
  $ABC6  E9 3A C4 04                CALL_abs_imm1          $C43A (set_cursor_xy) {bytecode}, $04
  $ABCA  0D                         LOADL_quick   ; inline operand = 13
  $ABCB  D2                         LSHIFT1
  $ABCC  8C 70 B9                   LOADR_imm2             $B970
  $ABCF  BB                         ADD
  $ABD0  B0                         DEREF
  $ABD1  B3                         PUSHL
  $ABD2  0D                         LOADL_quick   ; inline operand = 13
  $ABD3  D8 DA AB                   JUMPF_abs              $ABDA
  $ABD6  42                         LOADL_qimm   ; inline operand = 2
  $ABD7  D6 DB AB                   JUMP_abs               $ABDB
 >$ABDA  43                         LOADL_qimm   ; inline operand = 3
 >$ABDB  B3                         PUSHL
  $ABDC  8E CE B9                   PUSH_imm2              $B9CE
  $ABDF  E9 87 C6 06                CALL_abs_imm1          $C687 (draw_format) {bytecode}, $06
  $ABE3  40                         LOADL_qimm   ; inline operand = 0
  $ABE4  A8 1A 7F                   STORE_abs              $7F1A (deploy_page)
  $ABE7  61                         PUSH_qimm   ; inline operand = 1
  $ABE8  8E 47 79                   PUSH_imm2              $7947 (officer_list_buf)
  $ABEB  E9 EE 90 04                CALL_abs_imm1          $90EE (draw_deploy_grid) {native}, $04
  $ABEF  8D 19                      BYTE_PUSH_imm1         +25
  $ABF1  3B                         PUSH_quick   ; inline operand = 11
  $ABF2  E9 3A C4 04                CALL_abs_imm1          $C43A (set_cursor_xy) {bytecode}, $04
  $ABF6  0B                         LOADL_quick   ; inline operand = 11
  $ABF7  8F 20                      BYTE_ADD_imm1          +32
  $ABF9  B3                         PUSHL
  $ABFA  8E DA B9                   PUSH_imm2              $B9DA (msg_rlook_atwho)
  $ABFD  E9 87 C6 04                CALL_abs_imm1          $C687 (draw_format) {bytecode}, $04
  $AC01  3C                         PUSH_quick   ; inline operand = 12
  $AC02  E9 CC 98 02                CALL_abs_imm1          $98CC (select_deploy_slot) {native}, $02
  $AC06  CF                         RETURN

; ============================================================
; sub $AC07   (frame_off=+0, body @ $AC0C)
; ============================================================
  $AC0C  D6 12 AC                   JUMP_abs               $AC12
 >$AC0F  0C                         LOADL_quick   ; inline operand = 12
  $AC10  72                         ADD_qimm   ; inline operand = 2
  $AC11  2C                         STORE_quick   ; inline operand = 12
 >$AC12  0C                         LOADL_quick   ; inline operand = 12
  $AC13  B0                         DEREF
  $AC14  D7 0F AC                   JUMPT_abs              $AC0F
  $AC17  D6 27 AC                   JUMP_abs               $AC27
 >$AC1A  0C                         LOADL_quick   ; inline operand = 12
  $AC1B  72                         ADD_qimm   ; inline operand = 2
  $AC1C  2C                         STORE_quick   ; inline operand = 12
  $AC1D  8F FE                      BYTE_ADD_imm1          -2
  $AC1F  B3                         PUSHL
  $AC20  0D                         LOADL_quick   ; inline operand = 13
  $AC21  72                         ADD_qimm   ; inline operand = 2
  $AC22  2D                         STORE_quick   ; inline operand = 13
  $AC23  8F FE                      BYTE_ADD_imm1          -2
  $AC25  B0                         DEREF
  $AC26  B1                         POPSTORE
 >$AC27  0D                         LOADL_quick   ; inline operand = 13
  $AC28  B0                         DEREF
  $AC29  D7 1A AC                   JUMPT_abs              $AC1A
  $AC2C  3C                         PUSH_quick   ; inline operand = 12
  $AC2D  40                         LOADL_qimm   ; inline operand = 0
  $AC2E  B1                         POPSTORE
  $AC2F  CF                         RETURN

; ============================================================
; sub $AC30   (frame_off=-86, body @ $AC35)
; ============================================================
  $AC35  40                         LOADL_qimm   ; inline operand = 0
  $AC36  2B                         STORE_quick   ; inline operand = 11
  $AC37  60                         PUSH_qimm   ; inline operand = 0
  $AC38  8D 46                      BYTE_PUSH_imm1         +70
  $AC3A  8E 8C 7E                   PUSH_imm2              $7E8C (battle_multi_flag)
  $AC3D  E9 5C DD 06                CALL_abs_imm1          $DD5C {native}, $06
 >$AC41  AA 92 7A                   PUSH_abs               $7A92 (cur_roster_node)
  $AC44  E9 97 AB 02                CALL_abs_imm1          $AB97 (focus_officer) {bytecode}, $02
  $AC48  AC 24 90                   CALL_abs               $9024 (draw_action_prompt) {native}
  $AC4B  61                         PUSH_qimm   ; inline operand = 1
  $AC4C  E9 3D 8F 02                CALL_abs_imm1          $8F3D (toggle_cursor_sprite) {native}, $02
  $AC50  AA 72 B9                   PUSH_abs               $B972
  $AC53  AA 70 B9                   PUSH_abs               $B970
  $AC56  8E EB B9                   PUSH_imm2              $B9EB (msg_s_choosewhich)
  $AC59  E9 87 C6 06                CALL_abs_imm1          $C687 (draw_format) {bytecode}, $06
  $AC5D  A4 96 7A                   LOADL_abs              $7A96 (msg_win_x)
  $AC60  D0                         INC
  $AC61  85 AA                      STORE_near             $AA
  $AC63  62                         PUSH_qimm   ; inline operand = 2
  $AC64  61                         PUSH_qimm   ; inline operand = 1
  $AC65  60                         PUSH_qimm   ; inline operand = 0
  $AC66  A4 94 7A                   LOADL_abs              $7A94 (msg_win_y)
  $AC69  72                         ADD_qimm   ; inline operand = 2
  $AC6A  B3                         PUSHL
  $AC6B  87 AA                      PUSH_near              $AA
  $AC6D  62                         PUSH_qimm   ; inline operand = 2
  $AC6E  8E 86 A4                   PUSH_imm2              $A486
  $AC71  8E F0 00                   PUSH_imm2              $00F0
  $AC74  62                         PUSH_qimm   ; inline operand = 2
  $AC75  E9 18 C1 12                CALL_abs_imm1          $C118 (call_in_bank) {native}, $12
  $AC79  2A                         STORE_quick   ; inline operand = 10
  $AC7A  0A                         LOADL_quick   ; inline operand = 10
  $AC7B  8B FF                      BYTE_LOADR_imm1        -1
  $AC7D  C0                         CMPEQ
  $AC7E  D8 B4 AC                   JUMPF_abs              $ACB4
  $AC81  0B                         LOADL_quick   ; inline operand = 11
  $AC82  D8 B2 AC                   JUMPF_abs              $ACB2
  $AC85  60                         PUSH_qimm   ; inline operand = 0
  $AC86  E9 3D 8F 02                CALL_abs_imm1          $8F3D (toggle_cursor_sprite) {native}, $02
  $AC8A  60                         PUSH_qimm   ; inline operand = 0
  $AC8B  60                         PUSH_qimm   ; inline operand = 0
  $AC8C  68                         PUSH_qimm   ; inline operand = 8
  $AC8D  6A                         PUSH_qimm   ; inline operand = 10
  $AC8E  A4 94 7A                   LOADL_abs              $7A94 (msg_win_y)
  $AC91  72                         ADD_qimm   ; inline operand = 2
  $AC92  B3                         PUSHL
  $AC93  87 AA                      PUSH_near              $AA
  $AC95  67                         PUSH_qimm   ; inline operand = 7
  $AC96  E9 3F EE 0E                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0E
  $AC9A  A4 94 7A                   LOADL_abs              $7A94 (msg_win_y)
  $AC9D  72                         ADD_qimm   ; inline operand = 2
  $AC9E  B3                         PUSHL
  $AC9F  87 AA                      PUSH_near              $AA
  $ACA1  E9 3A C4 04                CALL_abs_imm1          $C43A (set_cursor_xy) {bytecode}, $04
  $ACA5  8E 09 BA                   PUSH_imm2              $BA09 (msg_finishedviewing)
  $ACA8  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
  $ACAC  AC B5 9B                   CALL_abs               $9BB5 (confirm_prompt) {native}
  $ACAF  D8 41 AC                   JUMPF_abs              $AC41
 >$ACB2  0B                         LOADL_quick   ; inline operand = 11
  $ACB3  CF                         RETURN
 >$ACB4  0A                         LOADL_quick   ; inline operand = 10
  $ACB5  D1                         DEC
  $ACB6  2A                         STORE_quick   ; inline operand = 10
  $ACB7  0B                         LOADL_quick   ; inline operand = 11
  $ACB8  D7 EC AC                   JUMPT_abs              $ACEC
  $ACBB  0A                         LOADL_quick   ; inline operand = 10
  $ACBC  A6 66 7A                   LOADR_abs              $7A66 (player_side)
  $ACBF  C1                         CMPNE
  $ACC0  D8 EC AC                   JUMPF_abs              $ACEC
  $ACC3  60                         PUSH_qimm   ; inline operand = 0
  $ACC4  60                         PUSH_qimm   ; inline operand = 0
  $ACC5  68                         PUSH_qimm   ; inline operand = 8
  $ACC6  6A                         PUSH_qimm   ; inline operand = 10
  $ACC7  A4 94 7A                   LOADL_abs              $7A94 (msg_win_y)
  $ACCA  72                         ADD_qimm   ; inline operand = 2
  $ACCB  B3                         PUSHL
  $ACCC  87 AA                      PUSH_near              $AA
  $ACCE  67                         PUSH_qimm   ; inline operand = 7
  $ACCF  E9 3F EE 0E                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0E
  $ACD3  A4 94 7A                   LOADL_abs              $7A94 (msg_win_y)
  $ACD6  72                         ADD_qimm   ; inline operand = 2
  $ACD7  B3                         PUSHL
  $ACD8  87 AA                      PUSH_near              $AA
  $ACDA  E9 3A C4 04                CALL_abs_imm1          $C43A (set_cursor_xy) {bytecode}, $04
  $ACDE  8E 1A BA                   PUSH_imm2              $BA1A (msg_are_yousure_ba1a)
  $ACE1  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
  $ACE5  AC B5 9B                   CALL_abs               $9BB5 (confirm_prompt) {native}
  $ACE8  2B                         STORE_quick   ; inline operand = 11
  $ACE9  D8 41 AC                   JUMPF_abs              $AC41
 >$ACEC  60                         PUSH_qimm   ; inline operand = 0
  $ACED  3A                         PUSH_quick   ; inline operand = 10
  $ACEE  8E 4A AC                   PUSH_imm2              $AC4A
  $ACF1  8E F0 00                   PUSH_imm2              $00F0
  $ACF4  62                         PUSH_qimm   ; inline operand = 2
  $ACF5  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
  $ACF9  28                         STORE_quick   ; inline operand = 8
  $ACFA  B3                         PUSHL
  $ACFB  8E A9 AB                   PUSH_imm2              $ABA9
  $ACFE  8E F0 00                   PUSH_imm2              $00F0
  $AD01  62                         PUSH_qimm   ; inline operand = 2
  $AD02  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $AD06  8D 48                      BYTE_PUSH_imm1         +72
  $AD08  DE AC FF                   LEAL_far               $FFAC
  $AD0B  B3                         PUSHL
  $AD0C  8E 47 79                   PUSH_imm2              $7947 (officer_list_buf)
  $AD0F  E9 CD E2 06                CALL_abs_imm1          $E2CD (memmove) {bytecode}, $06
  $AD13  61                         PUSH_qimm   ; inline operand = 1
  $AD14  3A                         PUSH_quick   ; inline operand = 10
  $AD15  8E 4A AC                   PUSH_imm2              $AC4A
  $AD18  8E F0 00                   PUSH_imm2              $00F0
  $AD1B  62                         PUSH_qimm   ; inline operand = 2
  $AD1C  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
  $AD20  27                         STORE_quick   ; inline operand = 7
  $AD21  B3                         PUSHL
  $AD22  8E A9 AB                   PUSH_imm2              $ABA9
  $AD25  8E F0 00                   PUSH_imm2              $00F0
  $AD28  62                         PUSH_qimm   ; inline operand = 2
  $AD29  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $AD2D  07                         LOADL_quick   ; inline operand = 7
  $AD2E  CD                         SWAP
  $AD2F  08                         LOADL_quick   ; inline operand = 8
  $AD30  BB                         ADD
  $AD31  28                         STORE_quick   ; inline operand = 8
  $AD32  DE AC FF                   LEAL_far               $FFAC
  $AD35  B3                         PUSHL
  $AD36  8E 47 79                   PUSH_imm2              $7947 (officer_list_buf)
  $AD39  E9 07 AC 04                CALL_abs_imm1          $AC07 (merge_ptr_arrays) {bytecode}, $04
  $AD3D  60                         PUSH_qimm   ; inline operand = 0
  $AD3E  3A                         PUSH_quick   ; inline operand = 10
  $AD3F  E9 6A 88 02                CALL_abs_imm1          $886A (roster_leader) {native}, $02
  $AD43  B3                         PUSHL
  $AD44  38                         PUSH_quick   ; inline operand = 8
  $AD45  8E 54 AB                   PUSH_imm2              $AB54
  $AD48  8E F0 00                   PUSH_imm2              $00F0
  $AD4B  62                         PUSH_qimm   ; inline operand = 2
  $AD4C  E9 18 C1 0C                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0C
  $AD50  60                         PUSH_qimm   ; inline operand = 0
  $AD51  E9 3D 8F 02                CALL_abs_imm1          $8F3D (toggle_cursor_sprite) {native}, $02
  $AD55  AC FC 93                   CALL_abs               $93FC (hide_command_box) {native}
  $AD58  AC 21 94                   CALL_abs               $9421 (hide_message_box) {native}
  $AD5B  A4 22 7F                   LOADL_abs              $7F22 (unit_scr_x)
  $AD5E  5F                         LOADR_qimm   ; inline operand = 15
  $AD5F  C8                         UCMPGT
  $AD60  D8 67 AD                   JUMPF_abs              $AD67
  $AD63  41                         LOADL_qimm   ; inline operand = 1
  $AD64  D6 69 AD                   JUMP_abs               $AD69
 >$AD67  89 13                      BYTE_LOADL_imm1        +19
 >$AD69  A8 2A 7F                   STORE_abs              $7F2A (deploy_win_x)
  $AD6C  A4 2A 7F                   LOADL_abs              $7F2A (deploy_win_x)
  $AD6F  D0                         INC
  $AD70  85 AA                      STORE_near             $AA
  $AD72  61                         PUSH_qimm   ; inline operand = 1
  $AD73  AA 34 7F                   PUSH_abs               $7F34 (battle_sprite_h3)
  $AD76  AA 78 7A                   PUSH_abs               $7A78 (deploy_sprite_chr)
  $AD79  8D 1B                      BYTE_PUSH_imm1         +27
  $AD7B  6C                         PUSH_qimm   ; inline operand = 12
  $AD7C  62                         PUSH_qimm   ; inline operand = 2
  $AD7D  AA 2A 7F                   PUSH_abs               $7F2A (deploy_win_x)
  $AD80  8D 18                      BYTE_PUSH_imm1         +24
  $AD82  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $AD86  8E F6 00                   PUSH_imm2              $00F6
  $AD89  8E E4 B3                   PUSH_imm2              $B3E4
  $AD8C  8E 5C B1                   PUSH_imm2              $B15C
  $AD8F  8D 1B                      BYTE_PUSH_imm1         +27
  $AD91  6C                         PUSH_qimm   ; inline operand = 12
  $AD92  62                         PUSH_qimm   ; inline operand = 2
  $AD93  AA 2A 7F                   PUSH_abs               $7F2A (deploy_win_x)
  $AD96  68                         PUSH_qimm   ; inline operand = 8
  $AD97  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
 >$AD9B  3A                         PUSH_quick   ; inline operand = 10
  $AD9C  38                         PUSH_quick   ; inline operand = 8
  $AD9D  E9 AE AB 04                CALL_abs_imm1          $ABAE (deploy_select_ui) {bytecode}, $04
  $ADA1  29                         STORE_quick   ; inline operand = 9
  $ADA2  8C FF 00                   LOADR_imm2             $00FF
  $ADA5  C0                         CMPEQ
  $ADA6  D8 CA AD                   JUMPF_abs              $ADCA
 >$ADA9  61                         PUSH_qimm   ; inline operand = 1
  $ADAA  AA 34 7F                   PUSH_abs               $7F34 (battle_sprite_h3)
  $ADAD  AA 78 7A                   PUSH_abs               $7A78 (deploy_sprite_chr)
  $ADB0  8D 1B                      BYTE_PUSH_imm1         +27
  $ADB2  6C                         PUSH_qimm   ; inline operand = 12
  $ADB3  62                         PUSH_qimm   ; inline operand = 2
  $ADB4  AA 2A 7F                   PUSH_abs               $7F2A (deploy_win_x)
  $ADB7  68                         PUSH_qimm   ; inline operand = 8
  $ADB8  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $ADBC  AC 26 B3                   CALL_abs               $B326 (draw_battle_window) {bytecode}
  $ADBF  AC 45 94                   CALL_abs               $9445 (move_cursor_sprite) {native}
  $ADC2  60                         PUSH_qimm   ; inline operand = 0
  $ADC3  E9 3D 8F 02                CALL_abs_imm1          $8F3D (toggle_cursor_sprite) {native}, $02
  $ADC7  D6 41 AC                   JUMP_abs               $AC41
 >$ADCA  09                         LOADL_quick   ; inline operand = 9
  $ADCB  D2                         LSHIFT1
  $ADCC  8C 47 79                   LOADR_imm2             $7947 (officer_list_buf)
  $ADCF  BB                         ADD
  $ADD0  B0                         DEREF
  $ADD1  B3                         PUSHL
  $ADD2  8E D6 AC                   PUSH_imm2              $ACD6
  $ADD5  8E F0 00                   PUSH_imm2              $00F0
  $ADD8  62                         PUSH_qimm   ; inline operand = 2
  $ADD9  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $ADDD  26                         STORE_quick   ; inline operand = 6
  $ADDE  36                         PUSH_quick   ; inline operand = 6
  $ADDF  E9 57 97 02                CALL_abs_imm1          $9757 (officer_routed) {native}, $02
  $ADE3  D8 EE AD                   JUMPF_abs              $ADEE
  $ADE6  36                         PUSH_quick   ; inline operand = 6
  $ADE7  E9 97 AB 02                CALL_abs_imm1          $AB97 (focus_officer) {bytecode}, $02
  $ADEB  D6 F3 AD                   JUMP_abs               $ADF3
 >$ADEE  60                         PUSH_qimm   ; inline operand = 0
  $ADEF  E9 3D 8F 02                CALL_abs_imm1          $8F3D (toggle_cursor_sprite) {native}, $02
 >$ADF3  A4 22 7F                   LOADL_abs              $7F22 (unit_scr_x)
  $ADF6  5F                         LOADR_qimm   ; inline operand = 15
  $ADF7  C8                         UCMPGT
  $ADF8  D8 FF AD                   JUMPF_abs              $ADFF
  $ADFB  41                         LOADL_qimm   ; inline operand = 1
  $ADFC  D6 01 AE                   JUMP_abs               $AE01
 >$ADFF  89 13                      BYTE_LOADL_imm1        +19
 >$AE01  85 AA                      STORE_near             $AA
  $AE03  A6 2A 7F                   LOADR_abs              $7F2A (deploy_win_x)
  $AE06  C1                         CMPNE
  $AE07  D8 50 AE                   JUMPF_abs              $AE50
  $AE0A  61                         PUSH_qimm   ; inline operand = 1
  $AE0B  AA 34 7F                   PUSH_abs               $7F34 (battle_sprite_h3)
  $AE0E  AA 78 7A                   PUSH_abs               $7A78 (deploy_sprite_chr)
  $AE11  8D 1B                      BYTE_PUSH_imm1         +27
  $AE13  6C                         PUSH_qimm   ; inline operand = 12
  $AE14  62                         PUSH_qimm   ; inline operand = 2
  $AE15  AA 2A 7F                   PUSH_abs               $7F2A (deploy_win_x)
  $AE18  68                         PUSH_qimm   ; inline operand = 8
  $AE19  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $AE1D  81 AA                      LOADL_near             $AA
  $AE1F  A8 2A 7F                   STORE_abs              $7F2A (deploy_win_x)
  $AE22  81 AA                      LOADL_near             $AA
  $AE24  D0                         INC
  $AE25  85 AA                      STORE_near             $AA
  $AE27  61                         PUSH_qimm   ; inline operand = 1
  $AE28  AA 34 7F                   PUSH_abs               $7F34 (battle_sprite_h3)
  $AE2B  AA 78 7A                   PUSH_abs               $7A78 (deploy_sprite_chr)
  $AE2E  8D 1B                      BYTE_PUSH_imm1         +27
  $AE30  6C                         PUSH_qimm   ; inline operand = 12
  $AE31  62                         PUSH_qimm   ; inline operand = 2
  $AE32  AA 2A 7F                   PUSH_abs               $7F2A (deploy_win_x)
  $AE35  8D 18                      BYTE_PUSH_imm1         +24
  $AE37  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $AE3B  8E F6 00                   PUSH_imm2              $00F6
  $AE3E  8E E4 B3                   PUSH_imm2              $B3E4
  $AE41  8E 5C B1                   PUSH_imm2              $B15C
  $AE44  8D 1B                      BYTE_PUSH_imm1         +27
  $AE46  6C                         PUSH_qimm   ; inline operand = 12
  $AE47  62                         PUSH_qimm   ; inline operand = 2
  $AE48  AA 2A 7F                   PUSH_abs               $7F2A (deploy_win_x)
  $AE4B  68                         PUSH_qimm   ; inline operand = 8
  $AE4C  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
 >$AE50  3A                         PUSH_quick   ; inline operand = 10
  $AE51  39                         PUSH_quick   ; inline operand = 9
  $AE52  E9 AE A9 04                CALL_abs_imm1          $A9AE (draw_officer_panel) {bytecode}, $04
  $AE56  8D 19                      BYTE_PUSH_imm1         +25
  $AE58  A4 2A 7F                   LOADL_abs              $7F2A (deploy_win_x)
  $AE5B  D0                         INC
  $AE5C  B3                         PUSHL
  $AE5D  E9 3A C4 04                CALL_abs_imm1          $C43A (set_cursor_xy) {bytecode}, $04
  $AE61  8E 27 BA                   PUSH_imm2              $BA27 (msg_look_atanotherhero_y_n)
  $AE64  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
 >$AE68  60                         PUSH_qimm   ; inline operand = 0
  $AE69  6F                         PUSH_qimm   ; inline operand = 15
  $AE6A  E9 3F EE 04                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $04
  $AE6E  D9 02 00 40 00 7B AE 80 00 A9 AD 68 ... SWITCH_noncontig       count=2   ; .table 2 (key,target) + default (noncontiguous); SWITCH 64=>$AE7B 128=>$ADA9 default=>$AE68
 >$AE7B  60                         PUSH_qimm   ; inline operand = 0
  $AE7C  E9 3D 8F 02                CALL_abs_imm1          $8F3D (toggle_cursor_sprite) {native}, $02
  $AE80  D6 9B AD                   JUMP_abs               $AD9B

; ============================================================
; sub $AE83   (frame_off=+0, body @ $AE88)
; ============================================================
  $AE88  60                         PUSH_qimm   ; inline operand = 0
  $AE89  E9 3D 8F 02                CALL_abs_imm1          $8F3D (toggle_cursor_sprite) {native}, $02
  $AE8D  AC 60 90                   CALL_abs               $9060 (draw_message_row) {native}
  $AE90  8E 42 BA                   PUSH_imm2              $BA42 (msg_are_yousure_y_n)
  $AE93  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
  $AE97  AC 17 CE                   CALL_abs               $CE17 (yes_no_input) {bytecode}
  $AE9A  CF                         RETURN

; ============================================================
; sub $AE9B   (frame_off=-12, body @ $AEA0)
; ============================================================
  $AEA0  0C                         LOADL_quick   ; inline operand = 12
  $AEA1  B0                         DEREF
  $AEA2  B3                         PUSHL
  $AEA3  AA 66 7A                   PUSH_abs               $7A66 (player_side)
  $AEA6  E9 6A 88 02                CALL_abs_imm1          $886A (roster_leader) {native}, $02
  $AEAA  B4                         POPR
  $AEAB  C0                         CMPEQ
  $AEAC  D8 B5 AE                   JUMPF_abs              $AEB5
  $AEAF  8A 77 BA                   LOADL_imm2             $BA77 (msg_everyone)
  $AEB2  D6 B8 AE                   JUMP_abs               $AEB8
 >$AEB5  8A 80 BA                   LOADL_imm2             $BA80 (msg_hero)
 >$AEB8  B3                         PUSHL
  $AEB9  8E 56 BA                   PUSH_imm2              $BA56 (msg_sis_forcedto_flee_flee_where)
  $AEBC  E9 87 C6 04                CALL_abs_imm1          $C687 (draw_format) {bytecode}, $04
  $AEC0  40                         LOADL_qimm   ; inline operand = 0
  $AEC1  D6 11 AF                   JUMP_abs               $AF11
 >$AEC4  0B                         LOADL_quick   ; inline operand = 11
  $AEC5  D6 29 AF                   JUMP_abs               $AF29
 >$AEC8  0B                         LOADL_quick   ; inline operand = 11
  $AEC9  52                         LOADR_qimm   ; inline operand = 2
  $AECA  BE                         URSHIFT
  $AECB  D2                         LSHIFT1
  $AECC  D2                         LSHIFT1
  $AECD  A6 96 7A                   LOADR_abs              $7A96 (msg_win_x)
  $AED0  BB                         ADD
  $AED1  73                         ADD_qimm   ; inline operand = 3
  $AED2  27                         STORE_quick   ; inline operand = 7
  $AED3  0B                         LOADL_quick   ; inline operand = 11
  $AED4  53                         LOADR_qimm   ; inline operand = 3
  $AED5  DA                         AND
  $AED6  A6 94 7A                   LOADR_abs              $7A94 (msg_win_y)
  $AED9  BB                         ADD
  $AEDA  76                         ADD_qimm   ; inline operand = 6
  $AEDB  26                         STORE_quick   ; inline operand = 6
  $AEDC  36                         PUSH_quick   ; inline operand = 6
  $AEDD  37                         PUSH_quick   ; inline operand = 7
  $AEDE  E9 3A C4 04                CALL_abs_imm1          $C43A (set_cursor_xy) {bytecode}, $04
  $AEE2  08                         LOADL_quick   ; inline operand = 8
  $AEE3  D0                         INC
  $AEE4  B3                         PUSHL
  $AEE5  AA 66 7A                   PUSH_abs               $7A66 (player_side)
  $AEE8  E9 4F DD 02                CALL_abs_imm1          $DD4F (list77df_elem) {bytecode}, $02
  $AEEC  D3                         BYTE_DEREF
  $AEED  18                         LOADR_quick   ; inline operand = 8
  $AEEE  C0                         CMPEQ
  $AEEF  D8 F6 AE                   JUMPF_abs              $AEF6
  $AEF2  43                         LOADL_qimm   ; inline operand = 3
  $AEF3  D6 07 AF                   JUMP_abs               $AF07
 >$AEF6  08                         LOADL_quick   ; inline operand = 8
  $AEF7  8B 18                      BYTE_LOADR_imm1        +24
  $AEF9  B5                         MULT
  $AEFA  8C 50 73                   LOADR_imm2             $7350 (prefecture_alt)
  $AEFD  BB                         ADD
  $AEFE  B0                         DEREF
  $AEFF  D7 06 AF                   JUMPT_abs              $AF06
  $AF02  40                         LOADL_qimm   ; inline operand = 0
  $AF03  D6 07 AF                   JUMP_abs               $AF07
 >$AF06  42                         LOADL_qimm   ; inline operand = 2
 >$AF07  B3                         PUSHL
  $AF08  8E 85 BA                   PUSH_imm2              $BA85
  $AF0B  E9 87 C6 06                CALL_abs_imm1          $C687 (draw_format) {bytecode}, $06
  $AF0F  0B                         LOADL_quick   ; inline operand = 11
  $AF10  D0                         INC
 >$AF11  2B                         STORE_quick   ; inline operand = 11
  $AF12  0B                         LOADL_quick   ; inline operand = 11
  $AF13  D2                         LSHIFT1
  $AF14  8C 0A 7F                   LOADR_imm2             $7F0A (reinforce_cand)
  $AF17  BB                         ADD
  $AF18  B0                         DEREF
  $AF19  28                         STORE_quick   ; inline operand = 8
  $AF1A  08                         LOADL_quick   ; inline operand = 8
  $AF1B  8C FF 00                   LOADR_imm2             $00FF
  $AF1E  C0                         CMPEQ
  $AF1F  D8 C8 AE                   JUMPF_abs              $AEC8
  $AF22  0B                         LOADL_quick   ; inline operand = 11
  $AF23  54                         LOADR_qimm   ; inline operand = 4
  $AF24  C6                         UCMPLT
  $AF25  D7 C4 AE                   JUMPT_abs              $AEC4
  $AF28  44                         LOADL_qimm   ; inline operand = 4
 >$AF29  B3                         PUSHL
  $AF2A  61                         PUSH_qimm   ; inline operand = 1
  $AF2B  64                         PUSH_qimm   ; inline operand = 4
  $AF2C  A4 94 7A                   LOADL_abs              $7A94 (msg_win_y)
  $AF2F  76                         ADD_qimm   ; inline operand = 6
  $AF30  B3                         PUSHL
  $AF31  A4 96 7A                   LOADL_abs              $7A96 (msg_win_x)
  $AF34  72                         ADD_qimm   ; inline operand = 2
  $AF35  B3                         PUSHL
  $AF36  3B                         PUSH_quick   ; inline operand = 11
  $AF37  8E 86 A4                   PUSH_imm2              $A486
  $AF3A  8E F0 00                   PUSH_imm2              $00F0
  $AF3D  62                         PUSH_qimm   ; inline operand = 2
  $AF3E  E9 18 C1 12                CALL_abs_imm1          $C118 (call_in_bank) {native}, $12
  $AF42  27                         STORE_quick   ; inline operand = 7
  $AF43  07                         LOADL_quick   ; inline operand = 7
  $AF44  8B FF                      BYTE_LOADR_imm1        -1
  $AF46  C0                         CMPEQ
  $AF47  D8 4E AF                   JUMPF_abs              $AF4E
  $AF4A  8A FF 00                   LOADL_imm2             $00FF
  $AF4D  CF                         RETURN
 >$AF4E  07                         LOADL_quick   ; inline operand = 7
  $AF4F  D1                         DEC
  $AF50  D2                         LSHIFT1
  $AF51  8C 0A 7F                   LOADR_imm2             $7F0A (reinforce_cand)
  $AF54  BB                         ADD
  $AF55  B0                         DEREF
  $AF56  CF                         RETURN

; ============================================================
; sub $AF57   (frame_off=+0, body @ $AF5C)
; ============================================================
  $AF5C  AC 24 90                   CALL_abs               $9024 (draw_action_prompt) {native}
  $AF5F  8E 92 BA                   PUSH_imm2              $BA92 (msg_flee)
  $AF62  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
  $AF66  CF                         RETURN

; ============================================================
; sub $AF67   (frame_off=-2, body @ $AF6C)
; ============================================================
  $AF6C  A4 66 7A                   LOADL_abs              $7A66 (player_side)
  $AF6F  51                         LOADR_qimm   ; inline operand = 1
  $AF70  C0                         CMPEQ
  $AF71  D8 AB AF                   JUMPF_abs              $AFAB
  $AF74  AC 57 AF                   CALL_abs               $AF57 (draw_retreat_prompt) {bytecode}
  $AF77  8E 9A BA                   PUSH_imm2              $BA9A (msg_flee_toneighbor_ingprefecture)
  $AF7A  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
  $AF7E  AC B5 9B                   CALL_abs               $9BB5 (confirm_prompt) {native}
  $AF81  D7 AB AF                   JUMPT_abs              $AFAB
  $AF84  AC 24 90                   CALL_abs               $9024 (draw_action_prompt) {native}
  $AF87  8E BB BA                   PUSH_imm2              $BABB (msg_within)
  $AF8A  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
  $AF8E  AC 83 AE                   CALL_abs               $AE83 (confirm_dispatch) {bytecode}
  $AF91  D8 A9 AF                   JUMPF_abs              $AFA9
  $AF94  A4 6A 7A                   LOADL_abs              $7A6A (side1_officer)
  $AF97  D3                         BYTE_DEREF
  $AF98  B3                         PUSHL
  $AF99  AA 92 7A                   PUSH_abs               $7A92 (cur_roster_node)
  $AF9C  8E 8F B1                   PUSH_imm2              $B18F
  $AF9F  8E E2 00                   PUSH_imm2              $00E2
  $AFA2  62                         PUSH_qimm   ; inline operand = 2
  $AFA3  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
  $AFA7  41                         LOADL_qimm   ; inline operand = 1
  $AFA8  CF                         RETURN
 >$AFA9  40                         LOADL_qimm   ; inline operand = 0
  $AFAA  CF                         RETURN
 >$AFAB  AA 92 7A                   PUSH_abs               $7A92 (cur_roster_node)
  $AFAE  E9 C5 96 02                CALL_abs_imm1          $96C5 (find_reinforcements) {native}, $02
  $AFB2  D7 D0 AF                   JUMPT_abs              $AFD0
  $AFB5  A4 66 7A                   LOADL_abs              $7A66 (player_side)
  $AFB8  D7 C1 AF                   JUMPT_abs              $AFC1
  $AFBB  AC 57 AF                   CALL_abs               $AF57 (draw_retreat_prompt) {bytecode}
  $AFBE  D6 C4 AF                   JUMP_abs               $AFC4
 >$AFC1  AC 60 90                   CALL_abs               $9060 (draw_message_row) {native}
 >$AFC4  8E C5 BA                   PUSH_imm2              $BAC5 (msg_c3there_isnowhere_toflee_to)
  $AFC7  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
  $AFCB  AC 66 8F                   CALL_abs               $8F66 (draw_prompt_2x) {native}
  $AFCE  40                         LOADL_qimm   ; inline operand = 0
  $AFCF  CF                         RETURN
 >$AFD0  AC 24 90                   CALL_abs               $9024 (draw_action_prompt) {native}
  $AFD3  8E E6 BA                   PUSH_imm2              $BAE6 (msg_neighbor)
  $AFD6  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
  $AFDA  AA 92 7A                   PUSH_abs               $7A92 (cur_roster_node)
  $AFDD  E9 9B AE 02                CALL_abs_imm1          $AE9B (select_reinforce_source) {bytecode}, $02
  $AFE1  2B                         STORE_quick   ; inline operand = 11
  $AFE2  8C FF 00                   LOADR_imm2             $00FF
  $AFE5  C1                         CMPNE
  $AFE6  D8 00 B0                   JUMPF_abs              $B000
  $AFE9  AC 83 AE                   CALL_abs               $AE83 (confirm_dispatch) {bytecode}
  $AFEC  D8 00 B0                   JUMPF_abs              $B000
  $AFEF  3B                         PUSH_quick   ; inline operand = 11
  $AFF0  AA 92 7A                   PUSH_abs               $7A92 (cur_roster_node)
  $AFF3  8E 8F B1                   PUSH_imm2              $B18F
  $AFF6  8E E2 00                   PUSH_imm2              $00E2
  $AFF9  62                         PUSH_qimm   ; inline operand = 2
  $AFFA  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
  $AFFE  41                         LOADL_qimm   ; inline operand = 1
  $AFFF  CF                         RETURN
 >$B000  40                         LOADL_qimm   ; inline operand = 0
  $B001  CF                         RETURN

; ============================================================
; sub $B002   (frame_off=-8, body @ $B007)
; ============================================================
  $B007  AA 66 7A                   PUSH_abs               $7A66 (player_side)
  $B00A  E9 4F DD 02                CALL_abs_imm1          $DD4F (list77df_elem) {bytecode}, $02
  $B00E  28                         STORE_quick   ; inline operand = 8
  $B00F  60                         PUSH_qimm   ; inline operand = 0
  $B010  60                         PUSH_qimm   ; inline operand = 0
  $B011  E9 F0 8F 04                CALL_abs_imm1          $8FF0 (set_unit_screen_pos) {native}, $04
  $B015  08                         LOADL_quick   ; inline operand = 8
  $B016  D3                         BYTE_DEREF
  $B017  B3                         PUSHL
  $B018  60                         PUSH_qimm   ; inline operand = 0
  $B019  E9 22 95 04                CALL_abs_imm1          $9522 (highlight_zone) {native}, $04
  $B01D  40                         LOADL_qimm   ; inline operand = 0
  $B01E  A8 26 7F                   STORE_abs              $7F26 (cur_cell_x)
  $B021  40                         LOADL_qimm   ; inline operand = 0
  $B022  A8 28 7F                   STORE_abs              $7F28 (cur_cell_y)
  $B025  8A 47 79                   LOADL_imm2             $7947 (officer_list_buf)
  $B028  D6 B1 B0                   JUMP_abs               $B0B1
 >$B02B  3A                         PUSH_quick   ; inline operand = 10
  $B02C  8E D6 AC                   PUSH_imm2              $ACD6
  $B02F  8E F0 00                   PUSH_imm2              $00F0
  $B032  62                         PUSH_qimm   ; inline operand = 2
  $B033  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $B037  29                         STORE_quick   ; inline operand = 9
  $B038  39                         PUSH_quick   ; inline operand = 9
  $B039  E9 57 97 02                CALL_abs_imm1          $9757 (officer_routed) {native}, $02
  $B03D  D8 AF B0                   JUMPF_abs              $B0AF
  $B040  A4 66 7A                   LOADL_abs              $7A66 (player_side)
  $B043  51                         LOADR_qimm   ; inline operand = 1
  $B044  C0                         CMPEQ
  $B045  D8 54 B0                   JUMPF_abs              $B054
  $B048  3A                         PUSH_quick   ; inline operand = 10
  $B049  8E 7B BC                   PUSH_imm2              $BC7B
  $B04C  8E E2 00                   PUSH_imm2              $00E2
  $B04F  62                         PUSH_qimm   ; inline operand = 2
  $B050  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
 >$B054  AC 24 90                   CALL_abs               $9024 (draw_action_prompt) {native}
  $B057  8E F2 BA                   PUSH_imm2              $BAF2 (msg_brother_deploywhere)
  $B05A  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
  $B05E  08                         LOADL_quick   ; inline operand = 8
  $B05F  73                         ADD_qimm   ; inline operand = 3
  $B060  B0                         DEREF
  $B061  B3                         PUSHL
  $B062  60                         PUSH_qimm   ; inline operand = 0
  $B063  A4 94 7A                   LOADL_abs              $7A94 (msg_win_y)
  $B066  72                         ADD_qimm   ; inline operand = 2
  $B067  B3                         PUSHL
  $B068  A4 96 7A                   LOADL_abs              $7A96 (msg_win_x)
  $B06B  D0                         INC
  $B06C  B3                         PUSHL
  $B06D  E9 0A D5 08                CALL_abs_imm1          $D50A (draw_char_tiles) {bytecode}, $08
  $B071  3A                         PUSH_quick   ; inline operand = 10
  $B072  60                         PUSH_qimm   ; inline operand = 0
  $B073  A4 94 7A                   LOADL_abs              $7A94 (msg_win_y)
  $B076  75                         ADD_qimm   ; inline operand = 5
  $B077  B3                         PUSHL
  $B078  A4 96 7A                   LOADL_abs              $7A96 (msg_win_x)
  $B07B  D0                         INC
  $B07C  B3                         PUSHL
  $B07D  E9 0A D5 08                CALL_abs_imm1          $D50A (draw_char_tiles) {bytecode}, $08
 >$B081  AC C8 99                   CALL_abs               $99C8 (read_move_input) {native}
  $B084  D8 81 B0                   JUMPF_abs              $B081
  $B087  08                         LOADL_quick   ; inline operand = 8
  $B088  D3                         BYTE_DEREF
  $B089  B3                         PUSHL
  $B08A  A4 28 7F                   LOADL_abs              $7F28 (cur_cell_y)
  $B08D  5E                         LOADR_qimm   ; inline operand = 14
  $B08E  B5                         MULT
  $B08F  A6 26 7F                   LOADR_abs              $7F26 (cur_cell_x)
  $B092  BB                         ADD
  $B093  8C 94 7C                   LOADR_imm2             $7C94 (cell_owner_grid)
  $B096  BB                         ADD
  $B097  D3                         BYTE_DEREF
  $B098  B4                         POPR
  $B099  C0                         CMPEQ
  $B09A  D8 81 B0                   JUMPF_abs              $B081
  $B09D  AA 28 7F                   PUSH_abs               $7F28 (cur_cell_y)
  $B0A0  AA 26 7F                   PUSH_abs               $7F26 (cur_cell_x)
  $B0A3  E9 2F 98 04                CALL_abs_imm1          $982F (cell_free) {native}, $04
  $B0A7  D8 81 B0                   JUMPF_abs              $B081
  $B0AA  39                         PUSH_quick   ; inline operand = 9
  $B0AB  E9 79 85 02                CALL_abs_imm1          $8579 (place_unit_cursor) {native}, $02
 >$B0AF  0B                         LOADL_quick   ; inline operand = 11
  $B0B0  72                         ADD_qimm   ; inline operand = 2
 >$B0B1  2B                         STORE_quick   ; inline operand = 11
  $B0B2  0B                         LOADL_quick   ; inline operand = 11
  $B0B3  B0                         DEREF
  $B0B4  2A                         STORE_quick   ; inline operand = 10
  $B0B5  D7 2B B0                   JUMPT_abs              $B02B
  $B0B8  AC 21 94                   CALL_abs               $9421 (hide_message_box) {native}
  $B0BB  08                         LOADL_quick   ; inline operand = 8
  $B0BC  D3                         BYTE_DEREF
  $B0BD  B3                         PUSHL
  $B0BE  61                         PUSH_qimm   ; inline operand = 1
  $B0BF  E9 22 95 04                CALL_abs_imm1          $9522 (highlight_zone) {native}, $04
  $B0C3  CF                         RETURN

; ============================================================
; sub $B0C7   (frame_off=-16, body @ $B0CC)
; ============================================================
  $B0CC  61                         PUSH_qimm   ; inline operand = 1
  $B0CD  61                         PUSH_qimm   ; inline operand = 1
  $B0CE  8E 4A AC                   PUSH_imm2              $AC4A
  $B0D1  8E F0 00                   PUSH_imm2              $00F0
  $B0D4  62                         PUSH_qimm   ; inline operand = 2
  $B0D5  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
  $B0D9  29                         STORE_quick   ; inline operand = 9
  $B0DA  60                         PUSH_qimm   ; inline operand = 0
  $B0DB  61                         PUSH_qimm   ; inline operand = 1
  $B0DC  8E 4A AC                   PUSH_imm2              $AC4A
  $B0DF  8E F0 00                   PUSH_imm2              $00F0
  $B0E2  62                         PUSH_qimm   ; inline operand = 2
  $B0E3  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
  $B0E7  28                         STORE_quick   ; inline operand = 8
  $B0E8  B3                         PUSHL
  $B0E9  8E A9 AB                   PUSH_imm2              $ABA9
  $B0EC  8E F0 00                   PUSH_imm2              $00F0
  $B0EF  62                         PUSH_qimm   ; inline operand = 2
  $B0F0  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $B0F4  60                         PUSH_qimm   ; inline operand = 0
  $B0F5  61                         PUSH_qimm   ; inline operand = 1
  $B0F6  E9 6A 88 02                CALL_abs_imm1          $886A (roster_leader) {native}, $02
  $B0FA  B3                         PUSHL
  $B0FB  38                         PUSH_quick   ; inline operand = 8
  $B0FC  8E 54 AB                   PUSH_imm2              $AB54
  $B0FF  8E F0 00                   PUSH_imm2              $00F0
  $B102  62                         PUSH_qimm   ; inline operand = 2
  $B103  E9 18 C1 0C                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0C
  $B107  60                         PUSH_qimm   ; inline operand = 0
  $B108  A4 6A 7A                   LOADL_abs              $7A6A (side1_officer)
  $B10B  D3                         BYTE_DEREF
  $B10C  B3                         PUSHL
  $B10D  E9 9A 89 04                CALL_abs_imm1          $899A (count_zone_cells) {native}, $04
  $B111  27                         STORE_quick   ; inline operand = 7
  $B112  60                         PUSH_qimm   ; inline operand = 0
  $B113  8D 46                      BYTE_PUSH_imm1         +70
  $B115  8E 8C 7E                   PUSH_imm2              $7E8C (battle_multi_flag)
  $B118  E9 5C DD 06                CALL_abs_imm1          $DD5C {native}, $06
  $B11C  AC FC 93                   CALL_abs               $93FC (hide_command_box) {native}
  $B11F  AC 21 94                   CALL_abs               $9421 (hide_message_box) {native}
  $B122  A4 22 7F                   LOADL_abs              $7F22 (unit_scr_x)
  $B125  5F                         LOADR_qimm   ; inline operand = 15
  $B126  C8                         UCMPGT
  $B127  D8 2E B1                   JUMPF_abs              $B12E
  $B12A  41                         LOADL_qimm   ; inline operand = 1
  $B12B  D6 30 B1                   JUMP_abs               $B130
 >$B12E  89 13                      BYTE_LOADL_imm1        +19
 >$B130  A8 2A 7F                   STORE_abs              $7F2A (deploy_win_x)
  $B133  A4 2A 7F                   LOADL_abs              $7F2A (deploy_win_x)
  $B136  D0                         INC
  $B137  24                         STORE_quick   ; inline operand = 4
  $B138  61                         PUSH_qimm   ; inline operand = 1
  $B139  AA 34 7F                   PUSH_abs               $7F34 (battle_sprite_h3)
  $B13C  AA 78 7A                   PUSH_abs               $7A78 (deploy_sprite_chr)
  $B13F  8D 1B                      BYTE_PUSH_imm1         +27
  $B141  6C                         PUSH_qimm   ; inline operand = 12
  $B142  62                         PUSH_qimm   ; inline operand = 2
  $B143  AA 2A 7F                   PUSH_abs               $7F2A (deploy_win_x)
  $B146  8D 18                      BYTE_PUSH_imm1         +24
  $B148  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $B14C  8E F6 00                   PUSH_imm2              $00F6
  $B14F  8E E4 B3                   PUSH_imm2              $B3E4
  $B152  8E 5C B1                   PUSH_imm2              $B15C
  $B155  8D 1B                      BYTE_PUSH_imm1         +27
  $B157  6C                         PUSH_qimm   ; inline operand = 12
  $B158  62                         PUSH_qimm   ; inline operand = 2
  $B159  AA 2A 7F                   PUSH_abs               $7F2A (deploy_win_x)
  $B15C  68                         PUSH_qimm   ; inline operand = 8
  $B15D  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $B161  40                         LOADL_qimm   ; inline operand = 0
  $B162  A8 1A 7F                   STORE_abs              $7F1A (deploy_page)
  $B165  61                         PUSH_qimm   ; inline operand = 1
  $B166  8E 47 79                   PUSH_imm2              $7947 (officer_list_buf)
  $B169  E9 EE 90 04                CALL_abs_imm1          $90EE (draw_deploy_grid) {native}, $04
  $B16D  09                         LOADL_quick   ; inline operand = 9
  $B16E  2A                         STORE_quick   ; inline operand = 10
  $B16F  D6 1A B2                   JUMP_abs               $B21A
 >$B172  60                         PUSH_qimm   ; inline operand = 0
  $B173  60                         PUSH_qimm   ; inline operand = 0
  $B174  63                         PUSH_qimm   ; inline operand = 3
  $B175  6A                         PUSH_qimm   ; inline operand = 10
  $B176  8D 19                      BYTE_PUSH_imm1         +25
  $B178  34                         PUSH_quick   ; inline operand = 4
  $B179  67                         PUSH_qimm   ; inline operand = 7
  $B17A  E9 3F EE 0E                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0E
  $B17E  8D 19                      BYTE_PUSH_imm1         +25
  $B180  34                         PUSH_quick   ; inline operand = 4
  $B181  E9 3A C4 04                CALL_abs_imm1          $C43A (set_cursor_xy) {bytecode}, $04
  $B185  8E 16 BB                   PUSH_imm2              $BB16 (msg_send_whoto_battle)
  $B188  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
  $B18C  38                         PUSH_quick   ; inline operand = 8
  $B18D  E9 CC 98 02                CALL_abs_imm1          $98CC (select_deploy_slot) {native}, $02
  $B191  2B                         STORE_quick   ; inline operand = 11
  $B192  41                         LOADL_qimm   ; inline operand = 1
  $B193  A8 BC 79                   STORE_abs              $79BC (menu_init_flag)
  $B196  0B                         LOADL_quick   ; inline operand = 11
  $B197  8C FF 00                   LOADR_imm2             $00FF
  $B19A  C0                         CMPEQ
  $B19B  D8 AB B1                   JUMPF_abs              $B1AB
  $B19E  0A                         LOADL_quick   ; inline operand = 10
  $B19F  50                         LOADR_qimm   ; inline operand = 0
  $B1A0  C8                         UCMPGT
  $B1A1  D7 26 B2                   JUMPT_abs              $B226
  $B1A4  40                         LOADL_qimm   ; inline operand = 0
  $B1A5  A8 BC 79                   STORE_abs              $79BC (menu_init_flag)
  $B1A8  D6 1A B2                   JUMP_abs               $B21A
 >$B1AB  0B                         LOADL_quick   ; inline operand = 11
  $B1AC  D2                         LSHIFT1
  $B1AD  8C 47 79                   LOADR_imm2             $7947 (officer_list_buf)
  $B1B0  BB                         ADD
  $B1B1  B0                         DEREF
  $B1B2  26                         STORE_quick   ; inline operand = 6
  $B1B3  60                         PUSH_qimm   ; inline operand = 0
  $B1B4  60                         PUSH_qimm   ; inline operand = 0
  $B1B5  63                         PUSH_qimm   ; inline operand = 3
  $B1B6  6A                         PUSH_qimm   ; inline operand = 10
  $B1B7  8D 19                      BYTE_PUSH_imm1         +25
  $B1B9  34                         PUSH_quick   ; inline operand = 4
  $B1BA  67                         PUSH_qimm   ; inline operand = 7
  $B1BB  E9 3F EE 0E                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0E
  $B1BF  8D 19                      BYTE_PUSH_imm1         +25
  $B1C1  34                         PUSH_quick   ; inline operand = 4
  $B1C2  E9 FB C6 04                CALL_abs_imm1          $C6FB (set_cursor_clamped) {bytecode}, $04
  $B1C6  A4 6A 7A                   LOADL_abs              $7A6A (side1_officer)
  $B1C9  73                         ADD_qimm   ; inline operand = 3
  $B1CA  B0                         DEREF
  $B1CB  16                         LOADR_quick   ; inline operand = 6
  $B1CC  C1                         CMPNE
  $B1CD  D8 E9 B1                   JUMPF_abs              $B1E9
  $B1D0  8D 26                      BYTE_PUSH_imm1         +38
  $B1D2  36                         PUSH_quick   ; inline operand = 6
  $B1D3  8E A2 A1                   PUSH_imm2              $A1A2
  $B1D6  8E F0 00                   PUSH_imm2              $00F0
  $B1D9  62                         PUSH_qimm   ; inline operand = 2
  $B1DA  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
  $B1DE  D7 E9 B1                   JUMPT_abs              $B1E9
  $B1E1  61                         PUSH_qimm   ; inline operand = 1
  $B1E2  E9 5A D6 02                CALL_abs_imm1          $D65A (delay_abortable) {bytecode}, $02
  $B1E6  D6 1A B2                   JUMP_abs               $B21A
 >$B1E9  0B                         LOADL_quick   ; inline operand = 11
  $B1EA  D2                         LSHIFT1
  $B1EB  8C 8C 7E                   LOADR_imm2             $7E8C (battle_multi_flag)
  $B1EE  BB                         ADD
  $B1EF  B0                         DEREF
  $B1F0  51                         LOADR_qimm   ; inline operand = 1
  $B1F1  C0                         CMPEQ
  $B1F2  D8 06 B2                   JUMPF_abs              $B206
  $B1F5  0A                         LOADL_quick   ; inline operand = 10
  $B1F6  D1                         DEC
  $B1F7  2A                         STORE_quick   ; inline operand = 10
  $B1F8  07                         LOADL_quick   ; inline operand = 7
  $B1F9  D0                         INC
  $B1FA  27                         STORE_quick   ; inline operand = 7
  $B1FB  0B                         LOADL_quick   ; inline operand = 11
  $B1FC  D2                         LSHIFT1
  $B1FD  8C 8C 7E                   LOADR_imm2             $7E8C (battle_multi_flag)
  $B200  BB                         ADD
  $B201  B3                         PUSHL
  $B202  40                         LOADL_qimm   ; inline operand = 0
  $B203  D6 14 B2                   JUMP_abs               $B214
 >$B206  0A                         LOADL_quick   ; inline operand = 10
  $B207  D0                         INC
  $B208  2A                         STORE_quick   ; inline operand = 10
  $B209  07                         LOADL_quick   ; inline operand = 7
  $B20A  D1                         DEC
  $B20B  27                         STORE_quick   ; inline operand = 7
  $B20C  0B                         LOADL_quick   ; inline operand = 11
  $B20D  D2                         LSHIFT1
  $B20E  8C 8C 7E                   LOADR_imm2             $7E8C (battle_multi_flag)
  $B211  BB                         ADD
  $B212  B3                         PUSHL
  $B213  41                         LOADL_qimm   ; inline operand = 1
 >$B214  B1                         POPSTORE
  $B215  3B                         PUSH_quick   ; inline operand = 11
  $B216  E9 C1 90 02                CALL_abs_imm1          $90C1 (draw_deploy_label) {native}, $02
 >$B21A  0A                         LOADL_quick   ; inline operand = 10
  $B21B  5A                         LOADR_qimm   ; inline operand = 10
  $B21C  C6                         UCMPLT
  $B21D  D8 26 B2                   JUMPF_abs              $B226
  $B220  07                         LOADL_quick   ; inline operand = 7
  $B221  50                         LOADR_qimm   ; inline operand = 0
  $B222  C8                         UCMPGT
  $B223  D7 72 B1                   JUMPT_abs              $B172
 >$B226  40                         LOADL_qimm   ; inline operand = 0
  $B227  A8 BC 79                   STORE_abs              $79BC (menu_init_flag)
  $B22A  09                         LOADL_quick   ; inline operand = 9
  $B22B  1A                         LOADR_quick   ; inline operand = 10
  $B22C  C0                         CMPEQ
  $B22D  D8 45 B2                   JUMPF_abs              $B245
  $B230  61                         PUSH_qimm   ; inline operand = 1
  $B231  AA 34 7F                   PUSH_abs               $7F34 (battle_sprite_h3)
  $B234  AA 78 7A                   PUSH_abs               $7A78 (deploy_sprite_chr)
  $B237  8D 1B                      BYTE_PUSH_imm1         +27
  $B239  6C                         PUSH_qimm   ; inline operand = 12
  $B23A  62                         PUSH_qimm   ; inline operand = 2
  $B23B  AA 2A 7F                   PUSH_abs               $7F2A (deploy_win_x)
  $B23E  68                         PUSH_qimm   ; inline operand = 8
  $B23F  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $B243  40                         LOADL_qimm   ; inline operand = 0
  $B244  CF                         RETURN
 >$B245  40                         LOADL_qimm   ; inline operand = 0
  $B246  2B                         STORE_quick   ; inline operand = 11
  $B247  8A 47 79                   LOADL_imm2             $7947 (officer_list_buf)
  $B24A  25                         STORE_quick   ; inline operand = 5
  $B24B  D6 77 B2                   JUMP_abs               $B277
 >$B24E  0B                         LOADL_quick   ; inline operand = 11
  $B24F  D2                         LSHIFT1
  $B250  8C 8C 7E                   LOADR_imm2             $7E8C (battle_multi_flag)
  $B253  BB                         ADD
  $B254  B0                         DEREF
  $B255  51                         LOADR_qimm   ; inline operand = 1
  $B256  C0                         CMPEQ
  $B257  D8 6E B2                   JUMPF_abs              $B26E
  $B25A  8D 10                      BYTE_PUSH_imm1         +16
  $B25C  36                         PUSH_quick   ; inline operand = 6
  $B25D  8E D6 AC                   PUSH_imm2              $ACD6
  $B260  8E F0 00                   PUSH_imm2              $00F0
  $B263  62                         PUSH_qimm   ; inline operand = 2
  $B264  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $B268  72                         ADD_qimm   ; inline operand = 2
  $B269  B4                         POPR
  $B26A  B3                         PUSHL
  $B26B  D3                         BYTE_DEREF
  $B26C  DB                         OR
  $B26D  D4                         BYTE_POPSTORE
 >$B26E  0B                         LOADL_quick   ; inline operand = 11
  $B26F  D0                         INC
  $B270  2B                         STORE_quick   ; inline operand = 11
  $B271  D1                         DEC
  $B272  05                         LOADL_quick   ; inline operand = 5
  $B273  72                         ADD_qimm   ; inline operand = 2
  $B274  25                         STORE_quick   ; inline operand = 5
  $B275  8F FE                      BYTE_ADD_imm1          -2
 >$B277  05                         LOADL_quick   ; inline operand = 5
  $B278  B0                         DEREF
  $B279  26                         STORE_quick   ; inline operand = 6
  $B27A  D7 4E B2                   JUMPT_abs              $B24E
  $B27D  61                         PUSH_qimm   ; inline operand = 1
  $B27E  AA 34 7F                   PUSH_abs               $7F34 (battle_sprite_h3)
  $B281  AA 78 7A                   PUSH_abs               $7A78 (deploy_sprite_chr)
  $B284  8D 1B                      BYTE_PUSH_imm1         +27
  $B286  6C                         PUSH_qimm   ; inline operand = 12
  $B287  62                         PUSH_qimm   ; inline operand = 2
  $B288  AA 2A 7F                   PUSH_abs               $7F2A (deploy_win_x)
  $B28B  68                         PUSH_qimm   ; inline operand = 8
  $B28C  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $B290  41                         LOADL_qimm   ; inline operand = 1
  $B291  CF                         RETURN

; ============================================================
; sub $B292   (frame_off=-2, body @ $B297)
; ============================================================
  $B297  A4 38 7F                   LOADL_abs              $7F38 (cmd_window_open)
  $B29A  D7 9E B2                   JUMPT_abs              $B29E
  $B29D  CF                         RETURN
 >$B29E  A4 2A 7F                   LOADL_abs              $7F2A (deploy_win_x)
  $B2A1  75                         ADD_qimm   ; inline operand = 5
  $B2A2  2B                         STORE_quick   ; inline operand = 11
  $B2A3  6A                         PUSH_qimm   ; inline operand = 10
  $B2A4  A4 2A 7F                   LOADL_abs              $7F2A (deploy_win_x)
  $B2A7  D0                         INC
  $B2A8  B3                         PUSHL
  $B2A9  E9 3A C4 04                CALL_abs_imm1          $C43A (set_cursor_xy) {bytecode}, $04
  $B2AD  8E 2C BB                   PUSH_imm2              $BB2C (msg_c3atk_c2defc0)
  $B2B0  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
  $B2B4  A4 68 7A                   LOADL_abs              $7A68 (side0_officer)
  $B2B7  75                         ADD_qimm   ; inline operand = 5
  $B2B8  B0                         DEREF
  $B2B9  B3                         PUSHL
  $B2BA  8E 44 BB                   PUSH_imm2              $BB44
  $B2BD  E9 87 C6 04                CALL_abs_imm1          $C687 (draw_format) {bytecode}, $04
  $B2C1  6C                         PUSH_qimm   ; inline operand = 12
  $B2C2  A4 2A 7F                   LOADL_abs              $7F2A (deploy_win_x)
  $B2C5  77                         ADD_qimm   ; inline operand = 7
  $B2C6  B3                         PUSHL
  $B2C7  E9 3A C4 04                CALL_abs_imm1          $C43A (set_cursor_xy) {bytecode}, $04
  $B2CB  A4 6A 7A                   LOADL_abs              $7A6A (side1_officer)
  $B2CE  75                         ADD_qimm   ; inline operand = 5
  $B2CF  B0                         DEREF
  $B2D0  B3                         PUSHL
  $B2D1  8E 48 BB                   PUSH_imm2              $BB48
  $B2D4  E9 87 C6 04                CALL_abs_imm1          $C687 (draw_format) {bytecode}, $04
  $B2D8  AC 53 93                   CALL_abs               $9353 (draw_battle_status) {native}
  $B2DB  64                         PUSH_qimm   ; inline operand = 4
  $B2DC  A4 2A 7F                   LOADL_abs              $7F2A (deploy_win_x)
  $B2DF  72                         ADD_qimm   ; inline operand = 2
  $B2E0  B3                         PUSHL
  $B2E1  E9 3A C4 04                CALL_abs_imm1          $C43A (set_cursor_xy) {bytecode}, $04
  $B2E5  A5 DE 77                   BYTE_LOADL_abs         $77DE (battle_turn)
  $B2E8  B3                         PUSHL
  $B2E9  8E 4C BB                   PUSH_imm2              $BB4C
  $B2EC  E9 87 C6 04                CALL_abs_imm1          $C687 (draw_format) {bytecode}, $04
  $B2F0  A4 1C 7F                   LOADL_abs              $7F1C (fire_mode)
  $B2F3  8C 40 7F                   LOADR_imm2             $7F40 (ai_scratch_4)
  $B2F6  BB                         ADD
  $B2F7  D3                         BYTE_DEREF
  $B2F8  B3                         PUSHL
  $B2F9  A4 1C 7F                   LOADL_abs              $7F1C (fire_mode)
  $B2FC  8C 3C 7F                   LOADR_imm2             $7F3C (ai_scratch_0)
  $B2FF  BB                         ADD
  $B300  D3                         BYTE_DEREF
  $B301  B3                         PUSHL
  $B302  61                         PUSH_qimm   ; inline operand = 1
  $B303  61                         PUSH_qimm   ; inline operand = 1
  $B304  64                         PUSH_qimm   ; inline operand = 4
  $B305  A4 2A 7F                   LOADL_abs              $7F2A (deploy_win_x)
  $B308  77                         ADD_qimm   ; inline operand = 7
  $B309  B3                         PUSHL
  $B30A  67                         PUSH_qimm   ; inline operand = 7
  $B30B  E9 3F EE 0E                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0E
  $B30F  8D 1E                      BYTE_PUSH_imm1         +30
  $B311  A4 1E 7F                   LOADL_abs              $7F1E (ai_action)
  $B314  90 9E 00                   ADD_imm2               $009E
  $B317  B3                         PUSHL
  $B318  61                         PUSH_qimm   ; inline operand = 1
  $B319  61                         PUSH_qimm   ; inline operand = 1
  $B31A  64                         PUSH_qimm   ; inline operand = 4
  $B31B  A4 2A 7F                   LOADL_abs              $7F2A (deploy_win_x)
  $B31E  79                         ADD_qimm   ; inline operand = 9
  $B31F  B3                         PUSHL
  $B320  67                         PUSH_qimm   ; inline operand = 7
  $B321  E9 3F EE 0E                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0E
  $B325  CF                         RETURN

; ============================================================
; sub $B326   (frame_off=-2, body @ $B32B)
; ============================================================
  $B32B  A4 22 7F                   LOADL_abs              $7F22 (unit_scr_x)
  $B32E  8B 11                      BYTE_LOADR_imm1        +17
  $B330  C8                         UCMPGT
  $B331  D8 38 B3                   JUMPF_abs              $B338
  $B334  41                         LOADL_qimm   ; inline operand = 1
  $B335  D6 48 B3                   JUMP_abs               $B348
 >$B338  A4 22 7F                   LOADL_abs              $7F22 (unit_scr_x)
  $B33B  5E                         LOADR_qimm   ; inline operand = 14
  $B33C  C6                         UCMPLT
  $B33D  D8 45 B3                   JUMPF_abs              $B345
  $B340  89 13                      BYTE_LOADL_imm1        +19
  $B342  D6 48 B3                   JUMP_abs               $B348
 >$B345  A4 2A 7F                   LOADL_abs              $7F2A (deploy_win_x)
 >$B348  2B                         STORE_quick   ; inline operand = 11
  $B349  A4 3A 7F                   LOADL_abs              $7F3A (cursor_shown)
  $B34C  D8 5A B3                   JUMPF_abs              $B35A
  $B34F  A4 94 7A                   LOADL_abs              $7A94 (msg_win_y)
  $B352  5F                         LOADR_qimm   ; inline operand = 15
  $B353  C2                         SCMPLT
  $B354  D8 5A B3                   JUMPF_abs              $B35A
  $B357  AC 21 94                   CALL_abs               $9421 (hide_message_box) {native}
 >$B35A  A4 38 7F                   LOADL_abs              $7F38 (cmd_window_open)
  $B35D  D7 E8 B3                   JUMPT_abs              $B3E8
  $B360  61                         PUSH_qimm   ; inline operand = 1
  $B361  AA 2E 7F                   PUSH_abs               $7F2E (battle_sprite_h0)
  $B364  AA 78 7A                   PUSH_abs               $7A78 (deploy_sprite_chr)
  $B367  8D 10                      BYTE_PUSH_imm1         +16
  $B369  6C                         PUSH_qimm   ; inline operand = 12
  $B36A  62                         PUSH_qimm   ; inline operand = 2
  $B36B  3B                         PUSH_quick   ; inline operand = 11
  $B36C  8D 18                      BYTE_PUSH_imm1         +24
  $B36E  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $B372  8E F6 00                   PUSH_imm2              $00F6
  $B375  8E A0 B2                   PUSH_imm2              $B2A0
  $B378  8E 18 B0                   PUSH_imm2              $B018
  $B37B  8D 10                      BYTE_PUSH_imm1         +16
  $B37D  6C                         PUSH_qimm   ; inline operand = 12
  $B37E  62                         PUSH_qimm   ; inline operand = 2
  $B37F  3B                         PUSH_quick   ; inline operand = 11
  $B380  68                         PUSH_qimm   ; inline operand = 8
  $B381  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $B385  41                         LOADL_qimm   ; inline operand = 1
  $B386  A8 38 7F                   STORE_abs              $7F38 (cmd_window_open)
  $B389  0B                         LOADL_quick   ; inline operand = 11
  $B38A  A8 2A 7F                   STORE_abs              $7F2A (deploy_win_x)
  $B38D  42                         LOADL_qimm   ; inline operand = 2
  $B38E  A8 2C 7F                   STORE_abs              $7F2C (deploy_win_y)
  $B391  63                         PUSH_qimm   ; inline operand = 3
  $B392  0B                         LOADL_quick   ; inline operand = 11
  $B393  D0                         INC
  $B394  B3                         PUSHL
  $B395  E9 3A C4 04                CALL_abs_imm1          $C43A (set_cursor_xy) {bytecode}, $04
  $B399  0B                         LOADL_quick   ; inline operand = 11
  $B39A  8F 21                      BYTE_ADD_imm1          +33
  $B39C  B3                         PUSHL
  $B39D  8E 9E BB                   PUSH_imm2              $BB9E
  $B3A0  E9 87 C6 04                CALL_abs_imm1          $C687 (draw_format) {bytecode}, $04
  $B3A4  A5 F6 71                   BYTE_LOADL_abs         $71F6 (scenario)
  $B3A7  D1                         DEC
  $B3A8  D2                         LSHIFT1
  $B3A9  8C 56 BB                   LOADR_imm2             $BB56
  $B3AC  BB                         ADD
  $B3AD  B0                         DEREF
  $B3AE  B3                         PUSHL
  $B3AF  AA F4 71                   PUSH_abs               $71F4 (turn_counter)
  $B3B2  8E A3 BB                   PUSH_imm2              $BBA3
  $B3B5  E9 87 C6 06                CALL_abs_imm1          $C687 (draw_format) {bytecode}, $06
  $B3B9  A4 6A 7A                   LOADL_abs              $7A6A (side1_officer)
  $B3BC  D3                         BYTE_DEREF
  $B3BD  D0                         INC
  $B3BE  B3                         PUSHL
  $B3BF  8E B0 BB                   PUSH_imm2              $BBB0
  $B3C2  E9 87 C6 04                CALL_abs_imm1          $C687 (draw_format) {bytecode}, $04
  $B3C6  AA 6C 7A                   PUSH_abs               $7A6C (battle_prefecture)
  $B3C9  60                         PUSH_qimm   ; inline operand = 0
  $B3CA  65                         PUSH_qimm   ; inline operand = 5
  $B3CB  0B                         LOADL_quick   ; inline operand = 11
  $B3CC  74                         ADD_qimm   ; inline operand = 4
  $B3CD  B3                         PUSHL
  $B3CE  E9 34 D1 08                CALL_abs_imm1          $D134 (draw_prefecture_tiles) {bytecode}, $08
  $B3D2  A4 6C 7A                   LOADL_abs              $7A6C (battle_prefecture)
  $B3D5  8F 16                      BYTE_ADD_imm1          +22
  $B3D7  B0                         DEREF
  $B3D8  B3                         PUSHL
  $B3D9  60                         PUSH_qimm   ; inline operand = 0
  $B3DA  67                         PUSH_qimm   ; inline operand = 7
  $B3DB  0B                         LOADL_quick   ; inline operand = 11
  $B3DC  D0                         INC
  $B3DD  B3                         PUSHL
  $B3DE  E9 0A D5 08                CALL_abs_imm1          $D50A (draw_char_tiles) {bytecode}, $08
  $B3E2  AC 92 B2                   CALL_abs               $B292 (draw_battle_info) {bytecode}
  $B3E5  D6 42 B4                   JUMP_abs               $B442
 >$B3E8  0B                         LOADL_quick   ; inline operand = 11
  $B3E9  A6 2A 7F                   LOADR_abs              $7F2A (deploy_win_x)
  $B3EC  C1                         CMPNE
  $B3ED  D8 42 B4                   JUMPF_abs              $B442
  $B3F0  61                         PUSH_qimm   ; inline operand = 1
  $B3F1  AA 36 7F                   PUSH_abs               $7F36 (battle_sprite_h4)
  $B3F4  AA 34 7F                   PUSH_abs               $7F34 (battle_sprite_h3)
  $B3F7  8D 10                      BYTE_PUSH_imm1         +16
  $B3F9  6C                         PUSH_qimm   ; inline operand = 12
  $B3FA  62                         PUSH_qimm   ; inline operand = 2
  $B3FB  AA 2A 7F                   PUSH_abs               $7F2A (deploy_win_x)
  $B3FE  8D 18                      BYTE_PUSH_imm1         +24
  $B400  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $B404  61                         PUSH_qimm   ; inline operand = 1
  $B405  AA 2E 7F                   PUSH_abs               $7F2E (battle_sprite_h0)
  $B408  AA 78 7A                   PUSH_abs               $7A78 (deploy_sprite_chr)
  $B40B  8D 10                      BYTE_PUSH_imm1         +16
  $B40D  6C                         PUSH_qimm   ; inline operand = 12
  $B40E  62                         PUSH_qimm   ; inline operand = 2
  $B40F  AA 2A 7F                   PUSH_abs               $7F2A (deploy_win_x)
  $B412  68                         PUSH_qimm   ; inline operand = 8
  $B413  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $B417  61                         PUSH_qimm   ; inline operand = 1
  $B418  AA 2E 7F                   PUSH_abs               $7F2E (battle_sprite_h0)
  $B41B  AA 78 7A                   PUSH_abs               $7A78 (deploy_sprite_chr)
  $B41E  8D 10                      BYTE_PUSH_imm1         +16
  $B420  6C                         PUSH_qimm   ; inline operand = 12
  $B421  62                         PUSH_qimm   ; inline operand = 2
  $B422  3B                         PUSH_quick   ; inline operand = 11
  $B423  8D 18                      BYTE_PUSH_imm1         +24
  $B425  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $B429  61                         PUSH_qimm   ; inline operand = 1
  $B42A  AA 36 7F                   PUSH_abs               $7F36 (battle_sprite_h4)
  $B42D  AA 34 7F                   PUSH_abs               $7F34 (battle_sprite_h3)
  $B430  8D 10                      BYTE_PUSH_imm1         +16
  $B432  6C                         PUSH_qimm   ; inline operand = 12
  $B433  62                         PUSH_qimm   ; inline operand = 2
  $B434  3B                         PUSH_quick   ; inline operand = 11
  $B435  68                         PUSH_qimm   ; inline operand = 8
  $B436  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $B43A  0B                         LOADL_quick   ; inline operand = 11
  $B43B  A8 2A 7F                   STORE_abs              $7F2A (deploy_win_x)
  $B43E  42                         LOADL_qimm   ; inline operand = 2
  $B43F  A8 2C 7F                   STORE_abs              $7F2C (deploy_win_y)
 >$B442  CF                         RETURN

; ============================================================
; sub $B443   (frame_off=-14, body @ $B448)
; ============================================================
  $B448  40                         LOADL_qimm   ; inline operand = 0
 >$B449  26                         STORE_quick   ; inline operand = 6
  $B44A  A4 96 7A                   LOADL_abs              $7A96 (msg_win_x)
  $B44D  D0                         INC
  $B44E  28                         STORE_quick   ; inline operand = 8
  $B44F  2A                         STORE_quick   ; inline operand = 10
  $B450  A4 94 7A                   LOADL_abs              $7A94 (msg_win_y)
  $B453  D0                         INC
  $B454  27                         STORE_quick   ; inline operand = 7
  $B455  29                         STORE_quick   ; inline operand = 9
  $B456  60                         PUSH_qimm   ; inline operand = 0
  $B457  60                         PUSH_qimm   ; inline operand = 0
  $B458  63                         PUSH_qimm   ; inline operand = 3
  $B459  6A                         PUSH_qimm   ; inline operand = 10
  $B45A  39                         PUSH_quick   ; inline operand = 9
  $B45B  3A                         PUSH_quick   ; inline operand = 10
  $B45C  67                         PUSH_qimm   ; inline operand = 7
  $B45D  E9 3F EE 0E                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0E
  $B461  39                         PUSH_quick   ; inline operand = 9
  $B462  3A                         PUSH_quick   ; inline operand = 10
  $B463  E9 3A C4 04                CALL_abs_imm1          $C43A (set_cursor_xy) {bytecode}, $04
  $B467  06                         LOADL_quick   ; inline operand = 6
  $B468  D2                         LSHIFT1
  $B469  8C B5 BB                   LOADR_imm2             $BBB5
  $B46C  BB                         ADD
  $B46D  B0                         DEREF
  $B46E  B3                         PUSHL
  $B46F  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
  $B473  40                         LOADL_qimm   ; inline operand = 0
  $B474  25                         STORE_quick   ; inline operand = 5
 >$B475  8E E1 00                   PUSH_imm2              $00E1
  $B478  60                         PUSH_qimm   ; inline operand = 0
  $B479  07                         LOADL_quick   ; inline operand = 7
  $B47A  53                         LOADR_qimm   ; inline operand = 3
  $B47B  BD                         LSHIFT
  $B47C  D1                         DEC
  $B47D  B3                         PUSHL
  $B47E  08                         LOADL_quick   ; inline operand = 8
  $B47F  53                         LOADR_qimm   ; inline operand = 3
  $B480  BD                         LSHIFT
  $B481  B3                         PUSHL
  $B482  60                         PUSH_qimm   ; inline operand = 0
  $B483  69                         PUSH_qimm   ; inline operand = 9
  $B484  E9 3F EE 0C                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0C
  $B488  07                         LOADL_quick   ; inline operand = 7
  $B489  19                         LOADR_quick   ; inline operand = 9
  $B48A  BC                         SUB
  $B48B  B3                         PUSHL
  $B48C  06                         LOADL_quick   ; inline operand = 6
  $B48D  53                         LOADR_qimm   ; inline operand = 3
  $B48E  B5                         MULT
  $B48F  B4                         POPR
  $B490  BB                         ADD
  $B491  D0                         INC
  $B492  2B                         STORE_quick   ; inline operand = 11
  $B493  63                         PUSH_qimm   ; inline operand = 3
  $B494  E9 37 D6 02                CALL_abs_imm1          $D637 (wait_frames) {bytecode}, $02
  $B498  35                         PUSH_quick   ; inline operand = 5
  $B499  6A                         PUSH_qimm   ; inline operand = 10
  $B49A  E9 0D CC 04                CALL_abs_imm1          $CC0D (read_input_repeat) {bytecode}, $04
  $B49E  25                         STORE_quick   ; inline operand = 5
  $B49F  D9 07 00 00 00 C0 B4 01 00 CD B4 02 ... SWITCH_noncontig       count=7   ; .table 7 (key,target) + default (noncontiguous); SWITCH 0=>$B4C0 1=>$B4CD 2=>$B4CA 16=>$B4DB 32=>$B4F0 64=>$B506 128=>$B506 default=>$B475
 >$B4C0  40                         LOADL_qimm   ; inline operand = 0
  $B4C1  A8 D0 79                   STORE_abs              $79D0 (input_repeat_active)
  $B4C4  A8 CE 79                   STORE_abs              $79CE (input_repeat_mode)
  $B4C7  D6 75 B4                   JUMP_abs               $B475
 >$B4CA  89 FF                      BYTE_LOADL_imm1        -1
  $B4CC  2B                         STORE_quick   ; inline operand = 11
 >$B4CD  60                         PUSH_qimm   ; inline operand = 0
  $B4CE  60                         PUSH_qimm   ; inline operand = 0
  $B4CF  8E F8 00                   PUSH_imm2              $00F8
  $B4D2  60                         PUSH_qimm   ; inline operand = 0
  $B4D3  60                         PUSH_qimm   ; inline operand = 0
  $B4D4  69                         PUSH_qimm   ; inline operand = 9
  $B4D5  E9 3F EE 0C                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0C
  $B4D9  0B                         LOADL_quick   ; inline operand = 11
  $B4DA  CF                         RETURN
 >$B4DB  41                         LOADL_qimm   ; inline operand = 1
  $B4DC  A8 CE 79                   STORE_abs              $79CE (input_repeat_mode)
  $B4DF  07                         LOADL_quick   ; inline operand = 7
  $B4E0  19                         LOADR_quick   ; inline operand = 9
  $B4E1  C4                         SCMPGT
  $B4E2  D8 EB B4                   JUMPF_abs              $B4EB
  $B4E5  07                         LOADL_quick   ; inline operand = 7
  $B4E6  D1                         DEC
 >$B4E7  27                         STORE_quick   ; inline operand = 7
  $B4E8  D6 75 B4                   JUMP_abs               $B475
 >$B4EB  09                         LOADL_quick   ; inline operand = 9
  $B4EC  72                         ADD_qimm   ; inline operand = 2
  $B4ED  D6 E7 B4                   JUMP_abs               $B4E7
 >$B4F0  41                         LOADL_qimm   ; inline operand = 1
  $B4F1  A8 CE 79                   STORE_abs              $79CE (input_repeat_mode)
  $B4F4  09                         LOADL_quick   ; inline operand = 9
  $B4F5  72                         ADD_qimm   ; inline operand = 2
  $B4F6  B3                         PUSHL
  $B4F7  07                         LOADL_quick   ; inline operand = 7
  $B4F8  B4                         POPR
  $B4F9  C2                         SCMPLT
  $B4FA  D8 02 B5                   JUMPF_abs              $B502
  $B4FD  07                         LOADL_quick   ; inline operand = 7
  $B4FE  D0                         INC
  $B4FF  D6 E7 B4                   JUMP_abs               $B4E7
 >$B502  09                         LOADL_quick   ; inline operand = 9
  $B503  D6 E7 B4                   JUMP_abs               $B4E7
 >$B506  40                         LOADL_qimm   ; inline operand = 0
  $B507  A8 D0 79                   STORE_abs              $79D0 (input_repeat_active)
  $B50A  A8 CE 79                   STORE_abs              $79CE (input_repeat_mode)
  $B50D  60                         PUSH_qimm   ; inline operand = 0
  $B50E  60                         PUSH_qimm   ; inline operand = 0
  $B50F  8E F8 00                   PUSH_imm2              $00F8
  $B512  60                         PUSH_qimm   ; inline operand = 0
  $B513  60                         PUSH_qimm   ; inline operand = 0
  $B514  69                         PUSH_qimm   ; inline operand = 9
  $B515  E9 3F EE 0C                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0C
  $B519  41                         LOADL_qimm   ; inline operand = 1
  $B51A  CD                         SWAP
  $B51B  06                         LOADL_quick   ; inline operand = 6
  $B51C  DC                         XOR
  $B51D  D6 49 B4                   JUMP_abs               $B449

; ============================================================
; sub $B520   (frame_off=-10, body @ $B525)
; ============================================================
  $B525  60                         PUSH_qimm   ; inline operand = 0
  $B526  E9 3D 8F 02                CALL_abs_imm1          $8F3D (toggle_cursor_sprite) {native}, $02
  $B52A  AC FC 93                   CALL_abs               $93FC (hide_command_box) {native}
  $B52D  AC 21 94                   CALL_abs               $9421 (hide_message_box) {native}
 >$B530  AC 90 C1                   CALL_abs               $C190 (input_pending) {bytecode}
  $B533  D7 30 B5                   JUMPT_abs              $B530
 >$B536  AC 90 C1                   CALL_abs               $C190 (input_pending) {bytecode}
  $B539  D8 36 B5                   JUMPF_abs              $B536
  $B53C  60                         PUSH_qimm   ; inline operand = 0
  $B53D  6F                         PUSH_qimm   ; inline operand = 15
  $B53E  E9 3F EE 04                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $04
  $B542  52                         LOADR_qimm   ; inline operand = 2
  $B543  C0                         CMPEQ
  $B544  D8 E3 B5                   JUMPF_abs              $B5E3
  $B547  40                         LOADL_qimm   ; inline operand = 0
  $B548  29                         STORE_quick   ; inline operand = 9
 >$B549  40                         LOADL_qimm   ; inline operand = 0
  $B54A  2A                         STORE_quick   ; inline operand = 10
 >$B54B  40                         LOADL_qimm   ; inline operand = 0
  $B54C  2B                         STORE_quick   ; inline operand = 11
 >$B54D  0A                         LOADL_quick   ; inline operand = 10
  $B54E  5E                         LOADR_qimm   ; inline operand = 14
  $B54F  B5                         MULT
  $B550  1B                         LOADR_quick   ; inline operand = 11
  $B551  BB                         ADD
  $B552  8C EC 7B                   LOADR_imm2             $7BEC (cell_flags)
  $B555  BB                         ADD
  $B556  D3                         BYTE_DEREF
  $B557  8B 30                      BYTE_LOADR_imm1        +48
  $B559  DA                         AND
  $B55A  D8 B8 B5                   JUMPF_abs              $B5B8
  $B55D  09                         LOADL_quick   ; inline operand = 9
  $B55E  D7 B2 B5                   JUMPT_abs              $B5B2
  $B561  3A                         PUSH_quick   ; inline operand = 10
  $B562  3B                         PUSH_quick   ; inline operand = 11
  $B563  E9 F0 8F 04                CALL_abs_imm1          $8FF0 (set_unit_screen_pos) {native}, $04
  $B567  3A                         PUSH_quick   ; inline operand = 10
  $B568  3B                         PUSH_quick   ; inline operand = 11
  $B569  E9 78 89 04                CALL_abs_imm1          $8978 (cell_terrain) {native}, $04
  $B56D  28                         STORE_quick   ; inline operand = 8
  $B56E  8E F3 00                   PUSH_imm2              $00F3
  $B571  08                         LOADL_quick   ; inline operand = 8
  $B572  D2                         LSHIFT1
  $B573  D2                         LSHIFT1
  $B574  8C 88 AD                   LOADR_imm2             $AD88
  $B577  BB                         ADD
  $B578  B3                         PUSHL
  $B579  08                         LOADL_quick   ; inline operand = 8
  $B57A  D2                         LSHIFT1
  $B57B  D2                         LSHIFT1
  $B57C  8C 3C AD                   LOADR_imm2             $AD3C
  $B57F  BB                         ADD
  $B580  B3                         PUSHL
  $B581  62                         PUSH_qimm   ; inline operand = 2
  $B582  62                         PUSH_qimm   ; inline operand = 2
  $B583  AA 24 7F                   PUSH_abs               $7F24 (unit_scr_y)
  $B586  AA 22 7F                   PUSH_abs               $7F22 (unit_scr_x)
  $B589  68                         PUSH_qimm   ; inline operand = 8
  $B58A  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $B58E  3A                         PUSH_quick   ; inline operand = 10
  $B58F  3B                         PUSH_quick   ; inline operand = 11
  $B590  E9 28 97 04                CALL_abs_imm1          $9728 (cell_targeted) {native}, $04
  $B594  D8 B8 B5                   JUMPF_abs              $B5B8
  $B597  8E F3 00                   PUSH_imm2              $00F3
  $B59A  8E 8E AE                   PUSH_imm2              $AE8E
  $B59D  8E 8C AE                   PUSH_imm2              $AE8C
  $B5A0  61                         PUSH_qimm   ; inline operand = 1
  $B5A1  62                         PUSH_qimm   ; inline operand = 2
  $B5A2  A4 24 7F                   LOADL_abs              $7F24 (unit_scr_y)
  $B5A5  D0                         INC
  $B5A6  B3                         PUSHL
  $B5A7  AA 22 7F                   PUSH_abs               $7F22 (unit_scr_x)
  $B5AA  68                         PUSH_qimm   ; inline operand = 8
  $B5AB  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $B5AF  D6 B8 B5                   JUMP_abs               $B5B8
 >$B5B2  3A                         PUSH_quick   ; inline operand = 10
  $B5B3  3B                         PUSH_quick   ; inline operand = 11
  $B5B4  E9 5E 91 04                CALL_abs_imm1          $915E (refresh_cell) {native}, $04
 >$B5B8  0B                         LOADL_quick   ; inline operand = 11
  $B5B9  D0                         INC
  $B5BA  2B                         STORE_quick   ; inline operand = 11
  $B5BB  0B                         LOADL_quick   ; inline operand = 11
  $B5BC  5E                         LOADR_qimm   ; inline operand = 14
  $B5BD  C6                         UCMPLT
  $B5BE  D7 4D B5                   JUMPT_abs              $B54D
  $B5C1  0A                         LOADL_quick   ; inline operand = 10
  $B5C2  D0                         INC
  $B5C3  2A                         STORE_quick   ; inline operand = 10
  $B5C4  0A                         LOADL_quick   ; inline operand = 10
  $B5C5  5C                         LOADR_qimm   ; inline operand = 12
  $B5C6  C6                         UCMPLT
  $B5C7  D7 4B B5                   JUMPT_abs              $B54B
  $B5CA  09                         LOADL_quick   ; inline operand = 9
  $B5CB  D7 DA B5                   JUMPT_abs              $B5DA
 >$B5CE  AC 90 C1                   CALL_abs               $C190 (input_pending) {bytecode}
  $B5D1  D7 CE B5                   JUMPT_abs              $B5CE
 >$B5D4  AC 90 C1                   CALL_abs               $C190 (input_pending) {bytecode}
  $B5D7  D8 D4 B5                   JUMPF_abs              $B5D4
 >$B5DA  09                         LOADL_quick   ; inline operand = 9
  $B5DB  D0                         INC
  $B5DC  29                         STORE_quick   ; inline operand = 9
  $B5DD  09                         LOADL_quick   ; inline operand = 9
  $B5DE  52                         LOADR_qimm   ; inline operand = 2
  $B5DF  C6                         UCMPLT
  $B5E0  D7 49 B5                   JUMPT_abs              $B549
 >$B5E3  A5 8E 7A                   BYTE_LOADL_abs         $7A8E (work_cell_y)
  $B5E6  B3                         PUSHL
  $B5E7  A5 8F 7A                   BYTE_LOADL_abs         $7A8F (work_cell_x)
  $B5EA  B3                         PUSHL
  $B5EB  E9 F0 8F 04                CALL_abs_imm1          $8FF0 (set_unit_screen_pos) {native}, $04
  $B5EF  AC 26 B3                   CALL_abs               $B326 (draw_battle_window) {bytecode}
  $B5F2  AC 24 90                   CALL_abs               $9024 (draw_action_prompt) {native}
  $B5F5  61                         PUSH_qimm   ; inline operand = 1
  $B5F6  E9 3D 8F 02                CALL_abs_imm1          $8F3D (toggle_cursor_sprite) {native}, $02
  $B5FA  CF                         RETURN

; ============================================================
; sub $B5FB   (frame_off=-6, body @ $B600)
; ============================================================
  $B600  41                         LOADL_qimm   ; inline operand = 1
  $B601  29                         STORE_quick   ; inline operand = 9
  $B602  A4 24 7F                   LOADL_abs              $7F24 (unit_scr_y)
  $B605  D6 35 B6                   JUMP_abs               $B635
 >$B608  A4 22 7F                   LOADL_abs              $7F22 (unit_scr_x)
  $B60B  D6 27 B6                   JUMP_abs               $B627
 >$B60E  8E E0 00                   PUSH_imm2              $00E0
  $B611  60                         PUSH_qimm   ; inline operand = 0
  $B612  0A                         LOADL_quick   ; inline operand = 10
  $B613  53                         LOADR_qimm   ; inline operand = 3
  $B614  BD                         LSHIFT
  $B615  D1                         DEC
  $B616  B3                         PUSHL
  $B617  0B                         LOADL_quick   ; inline operand = 11
  $B618  53                         LOADR_qimm   ; inline operand = 3
  $B619  BD                         LSHIFT
  $B61A  B3                         PUSHL
  $B61B  09                         LOADL_quick   ; inline operand = 9
  $B61C  D0                         INC
  $B61D  29                         STORE_quick   ; inline operand = 9
  $B61E  D1                         DEC
  $B61F  B3                         PUSHL
  $B620  69                         PUSH_qimm   ; inline operand = 9
  $B621  E9 3F EE 0C                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0C
  $B625  0B                         LOADL_quick   ; inline operand = 11
  $B626  D0                         INC
 >$B627  2B                         STORE_quick   ; inline operand = 11
  $B628  A4 22 7F                   LOADL_abs              $7F22 (unit_scr_x)
  $B62B  72                         ADD_qimm   ; inline operand = 2
  $B62C  B3                         PUSHL
  $B62D  0B                         LOADL_quick   ; inline operand = 11
  $B62E  B4                         POPR
  $B62F  C6                         UCMPLT
  $B630  D7 0E B6                   JUMPT_abs              $B60E
  $B633  0A                         LOADL_quick   ; inline operand = 10
  $B634  D0                         INC
 >$B635  2A                         STORE_quick   ; inline operand = 10
  $B636  A4 24 7F                   LOADL_abs              $7F24 (unit_scr_y)
  $B639  72                         ADD_qimm   ; inline operand = 2
  $B63A  B3                         PUSHL
  $B63B  0A                         LOADL_quick   ; inline operand = 10
  $B63C  B4                         POPR
  $B63D  C6                         UCMPLT
  $B63E  D7 08 B6                   JUMPT_abs              $B608
  $B641  8E E2 BB                   PUSH_imm2              $BBE2
  $B644  8E E5 BB                   PUSH_imm2              $BBE5
  $B647  8E E5 BB                   PUSH_imm2              $BBE5
  $B64A  8D 1E                      BYTE_PUSH_imm1         +30
  $B64C  E9 3F EE 08                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $08
  $B650  41                         LOADL_qimm   ; inline operand = 1
  $B651  2B                         STORE_quick   ; inline operand = 11
 >$B652  8E E0 00                   PUSH_imm2              $00E0
  $B655  60                         PUSH_qimm   ; inline operand = 0
  $B656  8E F8 00                   PUSH_imm2              $00F8
  $B659  60                         PUSH_qimm   ; inline operand = 0
  $B65A  3B                         PUSH_quick   ; inline operand = 11
  $B65B  69                         PUSH_qimm   ; inline operand = 9
  $B65C  E9 3F EE 0C                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0C
  $B660  0B                         LOADL_quick   ; inline operand = 11
  $B661  D0                         INC
  $B662  2B                         STORE_quick   ; inline operand = 11
  $B663  0B                         LOADL_quick   ; inline operand = 11
  $B664  55                         LOADR_qimm   ; inline operand = 5
  $B665  C6                         UCMPLT
  $B666  D7 52 B6                   JUMPT_abs              $B652
  $B669  CF                         RETURN

; ============================================================
; sub $B66A   (frame_off=-2, body @ $B66F)
; ============================================================
  $B66F  A4 22 7F                   LOADL_abs              $7F22 (unit_scr_x)
  $B672  2B                         STORE_quick   ; inline operand = 11
  $B673  A5 44 7F                   BYTE_LOADL_abs         $7F44 (move_target_dir)
  $B676  D5 FF FF 06 00 9A B6 89 B6 9A B6 B1 ... SWITCH_contig          limit=6   ; .table 6 word targets (contiguous); SWITCH 1=>$B689 2=>$B69A 3=>$B6B1 4=>$B689 5=>$B69A 6=>$B6B1 default=>$B69A
 >$B689  A4 22 7F                   LOADL_abs              $7F22 (unit_scr_x)
  $B68C  54                         LOADR_qimm   ; inline operand = 4
  $B68D  C8                         UCMPGT
  $B68E  D8 9A B6                   JUMPF_abs              $B69A
  $B691  44                         LOADL_qimm   ; inline operand = 4
  $B692  CD                         SWAP
  $B693  A4 22 7F                   LOADL_abs              $7F22 (unit_scr_x)
  $B696  BC                         SUB
 >$B697  A8 22 7F                   STORE_abs              $7F22 (unit_scr_x)
 >$B69A  A4 38 7F                   LOADL_abs              $7F38 (cmd_window_open)
  $B69D  D8 A3 B6                   JUMPF_abs              $B6A3
  $B6A0  AC 26 B3                   CALL_abs               $B326 (draw_battle_window) {bytecode}
 >$B6A3  A4 3A 7F                   LOADL_abs              $7F3A (cursor_shown)
  $B6A6  D8 AC B6                   JUMPF_abs              $B6AC
  $B6A9  AC 45 94                   CALL_abs               $9445 (move_cursor_sprite) {native}
 >$B6AC  0B                         LOADL_quick   ; inline operand = 11
  $B6AD  A8 22 7F                   STORE_abs              $7F22 (unit_scr_x)
  $B6B0  CF                         RETURN
 >$B6B1  44                         LOADL_qimm   ; inline operand = 4
  $B6B2  CD                         SWAP
  $B6B3  A4 22 7F                   LOADL_abs              $7F22 (unit_scr_x)
  $B6B6  BB                         ADD
  $B6B7  D6 97 B6                   JUMP_abs               $B697

