VM bytecode disassembly
  ROM:          Bandit Kings of Ancient China (USA).nes
  mode:         bulk dump of bank 9
  opcode spec:  vm-opcodes-v2.toml via nobunaga_vm.OPCODE_INFO (execution-validated lengths)
  labels:       0 CPU addresses named

  bank 9: found 98 bytecode-subroutine stubs

; ============================================================
; sub $8003   (frame_off=+0, body @ $8008)
; ============================================================
  $8008  0C                         LOADL_quick   ; inline operand = 12
  $8009  A8 64 7A                   STORE_abs              $7A64 (battle_ui_arg)
  $800C  8E EA 00                   PUSH_imm2              $00EA
  $800F  62                         PUSH_qimm   ; inline operand = 2
  $8010  62                         PUSH_qimm   ; inline operand = 2
  $8011  E9 3F EE 06                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $06
  $8015  CF                         RETURN

; ============================================================
; sub $8016   (frame_off=+0, body @ $801B)
; ============================================================
  $801B  0C                         LOADL_quick   ; inline operand = 12
  $801C  A8 64 7A                   STORE_abs              $7A64 (battle_ui_arg)
  $801F  8E EB 00                   PUSH_imm2              $00EB
  $8022  62                         PUSH_qimm   ; inline operand = 2
  $8023  62                         PUSH_qimm   ; inline operand = 2
  $8024  E9 3F EE 06                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $06
  $8028  CF                         RETURN

; ============================================================
; sub $8029   (frame_off=-2, body @ $802E)
; ============================================================
  $802E  3C                         PUSH_quick   ; inline operand = 12
  $802F  E9 6A 88 02                CALL_abs_imm1          $886A (roster_leader) {bytecode}, $02
  $8033  2B                         STORE_quick   ; inline operand = 11
  $8034  B3                         PUSHL
  $8035  E9 7F D2 02                CALL_abs_imm1          $D27F (sub_matches_player2) {bytecode}, $02
  $8039  D8 60 80                   JUMPF_abs              $8060
  $803C  0B                         LOADL_quick   ; inline operand = 11
  $803D  8F 11                      BYTE_ADD_imm1          +17
  $803F  D3                         BYTE_DEREF
  $8040  8B 3F                      BYTE_LOADR_imm1        +63
  $8042  DA                         AND
  $8043  53                         LOADR_qimm   ; inline operand = 3
  $8044  C0                         CMPEQ
  $8045  D7 64 80                   JUMPT_abs              $8064
  $8048  0B                         LOADL_quick   ; inline operand = 11
  $8049  8F 11                      BYTE_ADD_imm1          +17
  $804B  D3                         BYTE_DEREF
  $804C  8B 3F                      BYTE_LOADR_imm1        +63
  $804E  DA                         AND
  $804F  56                         LOADR_qimm   ; inline operand = 6
  $8050  C0                         CMPEQ
  $8051  D7 64 80                   JUMPT_abs              $8064
  $8054  0B                         LOADL_quick   ; inline operand = 11
  $8055  8F 11                      BYTE_ADD_imm1          +17
  $8057  D3                         BYTE_DEREF
  $8058  8B 3F                      BYTE_LOADR_imm1        +63
  $805A  DA                         AND
  $805B  57                         LOADR_qimm   ; inline operand = 7
  $805C  C0                         CMPEQ
  $805D  D7 64 80                   JUMPT_abs              $8064
 >$8060  40                         LOADL_qimm   ; inline operand = 0
  $8061  D6 65 80                   JUMP_abs               $8065
 >$8064  41                         LOADL_qimm   ; inline operand = 1
 >$8065  CF                         RETURN

; ============================================================
; sub $8066   (frame_off=-2, body @ $806B)
; ============================================================
  $806B  40                         LOADL_qimm   ; inline operand = 0
  $806C  2B                         STORE_quick   ; inline operand = 11
 >$806D  A5 DE 77                   BYTE_LOADL_abs         $77DE (battle_turn)
  $8070  D0                         INC
  $8071  A9 DE 77                   BYTE_STORE_abs         $77DE (battle_turn)
  $8074  42                         LOADL_qimm   ; inline operand = 2
  $8075  A8 66 7A                   STORE_abs              $7A66 (player_side)
 >$8078  A4 66 7A                   LOADL_abs              $7A66 (player_side)
  $807B  D1                         DEC
  $807C  A8 66 7A                   STORE_abs              $7A66 (player_side)
  $807F  B3                         PUSHL
  $8080  E9 29 80 02                CALL_abs_imm1          $8029 (is_side_player) {bytecode}, $02
  $8084  B3                         PUSHL
  $8085  E9 53 84 02                CALL_abs_imm1          $8453 (process_side_turn) {bytecode}, $02
  $8089  A5 DD 77                   BYTE_LOADL_abs         $77DD (battle_result)
  $808C  8C FF 00                   LOADR_imm2             $00FF
  $808F  C1                         CMPNE
  $8090  D8 94 80                   JUMPF_abs              $8094
  $8093  CF                         RETURN
 >$8094  A4 66 7A                   LOADL_abs              $7A66 (player_side)
  $8097  D7 78 80                   JUMPT_abs              $8078
  $809A  AC 29 8D                   CALL_abs               $8D29 (process_captures) {bytecode}
  $809D  D8 A1 80                   JUMPF_abs              $80A1
  $80A0  CF                         RETURN
 >$80A1  AC 60 8B                   CALL_abs               $8B60 (check_leader_gone) {bytecode}
  $80A4  D7 AD 80                   JUMPT_abs              $80AD
  $80A7  AC 26 8B                   CALL_abs               $8B26 (ai_scan_grid) {bytecode}
  $80AA  D8 AE 80                   JUMPF_abs              $80AE
 >$80AD  CF                         RETURN
 >$80AE  AC CD 97                   CALL_abs               $97CD (check_castle_lost) {bytecode}
  $80B1  D8 C5 80                   JUMPF_abs              $80C5
  $80B4  0B                         LOADL_quick   ; inline operand = 11
  $80B5  D8 C1 80                   JUMPF_abs              $80C1
  $80B8  40                         LOADL_qimm   ; inline operand = 0
  $80B9  A9 DD 77                   BYTE_STORE_abs         $77DD (battle_result)
  $80BC  40                         LOADL_qimm   ; inline operand = 0
  $80BD  A9 DC 77                   BYTE_STORE_abs         $77DC (battle_winner)
  $80C0  CF                         RETURN
 >$80C1  41                         LOADL_qimm   ; inline operand = 1
  $80C2  D6 C6 80                   JUMP_abs               $80C6
 >$80C5  40                         LOADL_qimm   ; inline operand = 0
 >$80C6  2B                         STORE_quick   ; inline operand = 11
  $80C7  AC 7E 8E                   CALL_abs               $8E7E (pick_ai_action) {bytecode}
  $80CA  AC E2 8D                   CALL_abs               $8DE2 (maybe_start_fire) {bytecode}
  $80CD  AC C9 8C                   CALL_abs               $8CC9 (process_fire_spread) {bytecode}
  $80D0  AC F8 8E                   CALL_abs               $8EF8 (tick_all_officers) {bytecode}
  $80D3  A5 DE 77                   BYTE_LOADL_abs         $77DE (battle_turn)
  $80D6  8B 1E                      BYTE_LOADR_imm1        +30
  $80D8  C6                         UCMPLT
  $80D9  D7 6D 80                   JUMPT_abs              $806D
  $80DC  40                         LOADL_qimm   ; inline operand = 0
  $80DD  A9 DD 77                   BYTE_STORE_abs         $77DD (battle_result)
  $80E0  41                         LOADL_qimm   ; inline operand = 1
  $80E1  A9 DC 77                   BYTE_STORE_abs         $77DC (battle_winner)
  $80E4  CF                         RETURN

; ============================================================
; sub $80E5   (frame_off=-2, body @ $80EA)
; ============================================================
  $80EA  AC 7C D6                   CALL_abs               $D67C (fade_in) {bytecode}
  $80ED  42                         LOADL_qimm   ; inline operand = 2
  $80EE  A8 66 7A                   STORE_abs              $7A66 (player_side)
 >$80F1  A4 66 7A                   LOADL_abs              $7A66 (player_side)
  $80F4  D1                         DEC
  $80F5  A8 66 7A                   STORE_abs              $7A66 (player_side)
  $80F8  AA 66 7A                   PUSH_abs               $7A66 (player_side)
  $80FB  E9 29 80 02                CALL_abs_imm1          $8029 (is_side_player) {bytecode}, $02
  $80FF  D8 46 81                   JUMPF_abs              $8146
  $8102  A4 66 7A                   LOADL_abs              $7A66 (player_side)
  $8105  D8 0D 81                   JUMPF_abs              $810D
  $8108  67                         PUSH_qimm   ; inline operand = 7
  $8109  E9 03 80 02                CALL_abs_imm1          $8003 (enter_battle_ui) {bytecode}, $02
 >$810D  61                         PUSH_qimm   ; inline operand = 1
  $810E  AA 66 7A                   PUSH_abs               $7A66 (player_side)
  $8111  8E 4A AC                   PUSH_imm2              $AC4A
  $8114  8E F0 00                   PUSH_imm2              $00F0
  $8117  62                         PUSH_qimm   ; inline operand = 2
  $8118  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
  $811C  2B                         STORE_quick   ; inline operand = 11
  $811D  B3                         PUSHL
  $811E  8E A9 AB                   PUSH_imm2              $ABA9
  $8121  8E F0 00                   PUSH_imm2              $00F0
  $8124  62                         PUSH_qimm   ; inline operand = 2
  $8125  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $8129  60                         PUSH_qimm   ; inline operand = 0
  $812A  AA 66 7A                   PUSH_abs               $7A66 (player_side)
  $812D  E9 6A 88 02                CALL_abs_imm1          $886A (roster_leader) {bytecode}, $02
  $8131  B3                         PUSHL
  $8132  3B                         PUSH_quick   ; inline operand = 11
  $8133  8E 54 AB                   PUSH_imm2              $AB54
  $8136  8E F0 00                   PUSH_imm2              $00F0
  $8139  62                         PUSH_qimm   ; inline operand = 2
  $813A  E9 18 C1 0C                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0C
  $813E  68                         PUSH_qimm   ; inline operand = 8
  $813F  E9 03 80 02                CALL_abs_imm1          $8003 (enter_battle_ui) {bytecode}, $02
  $8143  D6 4B 81                   JUMP_abs               $814B
 >$8146  69                         PUSH_qimm   ; inline operand = 9
  $8147  E9 16 80 02                CALL_abs_imm1          $8016 (enter_battle_ui2) {bytecode}, $02
 >$814B  AC 53 93                   CALL_abs               $9353 (draw_battle_status) {bytecode}
  $814E  A4 66 7A                   LOADL_abs              $7A66 (player_side)
  $8151  50                         LOADR_qimm   ; inline operand = 0
  $8152  C8                         UCMPGT
  $8153  D7 F1 80                   JUMPT_abs              $80F1
  $8156  CF                         RETURN

; ============================================================
; sub $8157   (frame_off=+0, body @ $815C)
; ============================================================
  $815C  8A DF 77                   LOADL_imm2             $77DF (battle_roster)
  $815F  A8 68 7A                   STORE_abs              $7A68 (side0_officer)
  $8162  A4 68 7A                   LOADL_abs              $7A68 (side0_officer)
  $8165  77                         ADD_qimm   ; inline operand = 7
  $8166  A8 6A 7A                   STORE_abs              $7A6A (side1_officer)
  $8169  A4 6A 7A                   LOADL_abs              $7A6A (side1_officer)
  $816C  D3                         BYTE_DEREF
  $816D  8B 18                      BYTE_LOADR_imm1        +24
  $816F  B5                         MULT
  $8170  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $8173  BB                         ADD
  $8174  A8 6C 7A                   STORE_abs              $7A6C (battle_prefecture)
  $8177  8E 6E 7A                   PUSH_imm2              $7A6E
  $817A  AA 6C 7A                   PUSH_abs               $7A6C (battle_prefecture)
  $817D  8E 4F A0                   PUSH_imm2              $A04F
  $8180  8E F0 00                   PUSH_imm2              $00F0
  $8183  62                         PUSH_qimm   ; inline operand = 2
  $8184  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
  $8188  8A 6E 7A                   LOADL_imm2             $7A6E
  $818B  A8 76 7A                   STORE_abs              $7A76 (reinforce_list)
  $818E  60                         PUSH_qimm   ; inline operand = 0
  $818F  E9 16 80 02                CALL_abs_imm1          $8016 (enter_battle_ui2) {bytecode}, $02
  $8193  AC E5 80                   CALL_abs               $80E5 (deploy_sides) {bytecode}
  $8196  AC 66 80                   CALL_abs               $8066 (run_battle_loop) {bytecode}
  $8199  40                         LOADL_qimm   ; inline operand = 0
  $819A  A8 CC 79                   STORE_abs              $79CC (blink_callback)
  $819D  AA 78 7A                   PUSH_abs               $7A78 (deploy_sprite_chr)
  $81A0  8E 9B A7                   PUSH_imm2              $A79B
  $81A3  8E F0 00                   PUSH_imm2              $00F0
  $81A6  62                         PUSH_qimm   ; inline operand = 2
  $81A7  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $81AB  61                         PUSH_qimm   ; inline operand = 1
  $81AC  E9 5A D6 02                CALL_abs_imm1          $D65A (delay_abortable) {bytecode}, $02
  $81B0  AC 82 E0                   CALL_abs               $E082 (slots7231_any_active) {bytecode}
  $81B3  D7 C7 81                   JUMPT_abs              $81C7
  $81B6  AC F2 D6                   CALL_abs               $D6F2 (fade_out) {bytecode}
  $81B9  AC 29 D6                   CALL_abs               $D629 (clear_nametable) {bytecode}
  $81BC  8E 05 AD                   PUSH_imm2              $AD05
  $81BF  8E F0 00                   PUSH_imm2              $00F0
  $81C2  62                         PUSH_qimm   ; inline operand = 2
  $81C3  E9 18 C1 06                CALL_abs_imm1          $C118 (call_in_bank) {native}, $06
 >$81C7  CF                         RETURN

; ============================================================
; sub $81C8   (frame_off=-2, body @ $81CD)
; ============================================================
  $81CD  A5 8E 7A                   BYTE_LOADL_abs         $7A8E (work_cell_y)
  $81D0  B3                         PUSHL
  $81D1  A5 8F 7A                   BYTE_LOADL_abs         $7A8F (work_cell_x)
  $81D4  B3                         PUSHL
  $81D5  E9 F0 8F 04                CALL_abs_imm1          $8FF0 (set_unit_screen_pos) {bytecode}, $04
  $81D9  8D 12                      BYTE_PUSH_imm1         +18
 >$81DB  E9 03 80 02                CALL_abs_imm1          $8003 (enter_battle_ui) {bytecode}, $02
 >$81DF  AC 24 90                   CALL_abs               $9024 (draw_action_prompt) {bytecode}
  $81E2  8E 02 9D                   PUSH_imm2              $9D02 (msg_yourorders_for)
  $81E5  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
  $81E9  AA 66 7A                   PUSH_abs               $7A66 (player_side)
  $81EC  E9 6A 88 02                CALL_abs_imm1          $886A (roster_leader) {bytecode}, $02
  $81F0  B3                         PUSHL
  $81F1  64                         PUSH_qimm   ; inline operand = 4
  $81F2  E9 23 8F 04                CALL_abs_imm1          $8F23 (draw_char_at) {bytecode}, $04
  $81F6  AA 90 7A                   PUSH_abs               $7A90 (cur_officer)
  $81F9  68                         PUSH_qimm   ; inline operand = 8
  $81FA  E9 23 8F 04                CALL_abs_imm1          $8F23 (draw_char_at) {bytecode}, $04
  $81FE  A5 8E 7A                   BYTE_LOADL_abs         $7A8E (work_cell_y)
  $8201  B3                         PUSHL
  $8202  A5 8F 7A                   BYTE_LOADL_abs         $7A8F (work_cell_x)
  $8205  B3                         PUSHL
  $8206  E9 F0 8F 04                CALL_abs_imm1          $8FF0 (set_unit_screen_pos) {bytecode}, $04
  $820A  61                         PUSH_qimm   ; inline operand = 1
  $820B  E9 3D 8F 02                CALL_abs_imm1          $8F3D (toggle_cursor_sprite) {bytecode}, $02
  $820F  8D 13                      BYTE_PUSH_imm1         +19
  $8211  E9 03 80 02                CALL_abs_imm1          $8003 (enter_battle_ui) {bytecode}, $02
  $8215  2B                         STORE_quick   ; inline operand = 11
  $8216  0B                         LOADL_quick   ; inline operand = 11
  $8217  8B FF                      BYTE_LOADR_imm1        -1
  $8219  C0                         CMPEQ
  $821A  D8 22 82                   JUMPF_abs              $8222
  $821D  8D 14                      BYTE_PUSH_imm1         +20
  $821F  D6 DB 81                   JUMP_abs               $81DB
 >$8222  3B                         PUSH_quick   ; inline operand = 11
  $8223  E9 03 80 02                CALL_abs_imm1          $8003 (enter_battle_ui) {bytecode}, $02
  $8227  D8 DF 81                   JUMPF_abs              $81DF
  $822A  60                         PUSH_qimm   ; inline operand = 0
  $822B  E9 3D 8F 02                CALL_abs_imm1          $8F3D (toggle_cursor_sprite) {bytecode}, $02
  $822F  CF                         RETURN

; ============================================================
; sub $8234   (frame_off=-20, body @ $8239)
; ============================================================
  $8239  62                         PUSH_qimm   ; inline operand = 2
  $823A  AA 66 7A                   PUSH_abs               $7A66 (player_side)
  $823D  8E 95 AC                   PUSH_imm2              $AC95
  $8240  8E F0 00                   PUSH_imm2              $00F0
  $8243  62                         PUSH_qimm   ; inline operand = 2
  $8244  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
  $8248  55                         LOADR_qimm   ; inline operand = 5
  $8249  B8                         UDIV
  $824A  B3                         PUSHL
  $824B  61                         PUSH_qimm   ; inline operand = 1
  $824C  AA 66 7A                   PUSH_abs               $7A66 (player_side)
  $824F  8E 95 AC                   PUSH_imm2              $AC95
  $8252  8E F0 00                   PUSH_imm2              $00F0
  $8255  62                         PUSH_qimm   ; inline operand = 2
  $8256  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
  $825A  29                         STORE_quick   ; inline operand = 9
  $825B  B4                         POPR
  $825C  BB                         ADD
  $825D  D0                         INC
  $825E  2B                         STORE_quick   ; inline operand = 11
  $825F  62                         PUSH_qimm   ; inline operand = 2
  $8260  37                         PUSH_quick   ; inline operand = 7
  $8261  8E 95 AC                   PUSH_imm2              $AC95
  $8264  8E F0 00                   PUSH_imm2              $00F0
  $8267  62                         PUSH_qimm   ; inline operand = 2
  $8268  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
  $826C  55                         LOADR_qimm   ; inline operand = 5
  $826D  B8                         UDIV
  $826E  B3                         PUSHL
  $826F  61                         PUSH_qimm   ; inline operand = 1
  $8270  A4 66 7A                   LOADL_abs              $7A66 (player_side)
  $8273  51                         LOADR_qimm   ; inline operand = 1
  $8274  DC                         XOR
  $8275  27                         STORE_quick   ; inline operand = 7
  $8276  B3                         PUSHL
  $8277  8E 95 AC                   PUSH_imm2              $AC95
  $827A  8E F0 00                   PUSH_imm2              $00F0
  $827D  62                         PUSH_qimm   ; inline operand = 2
  $827E  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
  $8282  28                         STORE_quick   ; inline operand = 8
  $8283  B4                         POPR
  $8284  BB                         ADD
  $8285  D0                         INC
  $8286  2A                         STORE_quick   ; inline operand = 10
  $8287  61                         PUSH_qimm   ; inline operand = 1
  $8288  60                         PUSH_qimm   ; inline operand = 0
  $8289  8E 4A AC                   PUSH_imm2              $AC4A
  $828C  8E F0 00                   PUSH_imm2              $00F0
  $828F  62                         PUSH_qimm   ; inline operand = 2
  $8290  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
  $8294  26                         STORE_quick   ; inline operand = 6
  $8295  AA 6C 7A                   PUSH_abs               $7A6C (battle_prefecture)
  $8298  8E 03 A0                   PUSH_imm2              $A003
  $829B  8E F0 00                   PUSH_imm2              $00F0
  $829E  62                         PUSH_qimm   ; inline operand = 2
  $829F  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $82A3  25                         STORE_quick   ; inline operand = 5
  $82A4  AA 66 7A                   PUSH_abs               $7A66 (player_side)
  $82A7  E9 2E 88 02                CALL_abs_imm1          $882E (find_side_free_officer) {bytecode}, $02
  $82AB  24                         STORE_quick   ; inline operand = 4
  $82AC  37                         PUSH_quick   ; inline operand = 7
  $82AD  E9 2E 88 02                CALL_abs_imm1          $882E (find_side_free_officer) {bytecode}, $02
  $82B1  23                         STORE_quick   ; inline operand = 3
  $82B2  A4 66 7A                   LOADL_abs              $7A66 (player_side)
  $82B5  D7 32 83                   JUMPT_abs              $8332
  $82B8  08                         LOADL_quick   ; inline operand = 8
  $82B9  8B 32                      BYTE_LOADR_imm1        +50
  $82BB  B8                         UDIV
  $82BC  D0                         INC
  $82BD  B3                         PUSHL
  $82BE  A5 DE 77                   BYTE_LOADL_abs         $77DE (battle_turn)
  $82C1  B3                         PUSHL
  $82C2  89 1F                      BYTE_LOADL_imm1        +31
  $82C4  B4                         POPR
  $82C5  BC                         SUB
  $82C6  B4                         POPR
  $82C7  B5                         MULT
  $82C8  B3                         PUSHL
  $82C9  37                         PUSH_quick   ; inline operand = 7
  $82CA  E9 4F DD 02                CALL_abs_imm1          $DD4F (list77df_elem) {bytecode}, $02
  $82CE  75                         ADD_qimm   ; inline operand = 5
  $82CF  B0                         DEREF
  $82D0  B4                         POPR
  $82D1  C7                         UCMPLE
  $82D2  D8 D7 82                   JUMPF_abs              $82D7
  $82D5  44                         LOADL_qimm   ; inline operand = 4
  $82D6  CF                         RETURN
 >$82D7  04                         LOADL_quick   ; inline operand = 4
  $82D8  A8 8A 7A                   STORE_abs              $7A8A (ai_best_cell)
  $82DB  89 50                      BYTE_LOADL_imm1        +80
  $82DD  A8 8C 7A                   STORE_abs              $7A8C (ai_best_score)
  $82E0  0A                         LOADL_quick   ; inline operand = 10
  $82E1  52                         LOADR_qimm   ; inline operand = 2
  $82E2  BE                         URSHIFT
  $82E3  B3                         PUSHL
  $82E4  0B                         LOADL_quick   ; inline operand = 11
  $82E5  B4                         POPR
  $82E6  C6                         UCMPLT
  $82E7  D7 1D 83                   JUMPT_abs              $831D
  $82EA  A5 DE 77                   BYTE_LOADL_abs         $77DE (battle_turn)
  $82ED  8B 1E                      BYTE_LOADR_imm1        +30
  $82EF  C0                         CMPEQ
  $82F0  D7 1D 83                   JUMPT_abs              $831D
  $82F3  04                         LOADL_quick   ; inline operand = 4
  $82F4  D8 1F 83                   JUMPF_abs              $831F
  $82F7  04                         LOADL_quick   ; inline operand = 4
  $82F8  B0                         DEREF
  $82F9  8F 10                      BYTE_ADD_imm1          +16
  $82FB  D3                         BYTE_DEREF
  $82FC  5A                         LOADR_qimm   ; inline operand = 10
  $82FD  C6                         UCMPLT
  $82FE  D8 1F 83                   JUMPF_abs              $831F
  $8301  04                         LOADL_quick   ; inline operand = 4
  $8302  B0                         DEREF
  $8303  B3                         PUSHL
  $8304  8E F4 AA                   PUSH_imm2              $AAF4
  $8307  8E F0 00                   PUSH_imm2              $00F0
  $830A  62                         PUSH_qimm   ; inline operand = 2
  $830B  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $830F  B3                         PUSHL
  $8310  8D 11                      BYTE_PUSH_imm1         +17
  $8312  E9 16 80 02                CALL_abs_imm1          $8016 (enter_battle_ui2) {bytecode}, $02
  $8316  52                         LOADR_qimm   ; inline operand = 2
  $8317  BE                         URSHIFT
  $8318  B4                         POPR
  $8319  C8                         UCMPGT
  $831A  D8 1F 83                   JUMPF_abs              $831F
 >$831D  40                         LOADL_qimm   ; inline operand = 0
  $831E  CF                         RETURN
 >$831F  05                         LOADL_quick   ; inline operand = 5
  $8320  D0                         INC
  $8321  B3                         PUSHL
  $8322  06                         LOADL_quick   ; inline operand = 6
  $8323  B4                         POPR
  $8324  C8                         UCMPGT
  $8325  D8 2A 83                   JUMPF_abs              $832A
  $8328  43                         LOADL_qimm   ; inline operand = 3
  $8329  CF                         RETURN
 >$832A  03                         LOADL_quick   ; inline operand = 3
  $832B  D8 30 83                   JUMPF_abs              $8330
  $832E  41                         LOADL_qimm   ; inline operand = 1
  $832F  CF                         RETURN
 >$8330  45                         LOADL_qimm   ; inline operand = 5
  $8331  CF                         RETURN
 >$8332  AA 66 7A                   PUSH_abs               $7A66 (player_side)
  $8335  E9 6A 88 02                CALL_abs_imm1          $886A (roster_leader) {bytecode}, $02
  $8339  B3                         PUSHL
  $833A  8E D6 AC                   PUSH_imm2              $ACD6
  $833D  8E F0 00                   PUSH_imm2              $00F0
  $8340  62                         PUSH_qimm   ; inline operand = 2
  $8341  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $8345  B3                         PUSHL
  $8346  E9 C5 96 02                CALL_abs_imm1          $96C5 (find_reinforcements) {bytecode}, $02
  $834A  D8 5E 83                   JUMPF_abs              $835E
  $834D  A5 DE 77                   BYTE_LOADL_abs         $77DE (battle_turn)
  $8350  53                         LOADR_qimm   ; inline operand = 3
  $8351  BE                         URSHIFT
  $8352  75                         ADD_qimm   ; inline operand = 5
  $8353  B3                         PUSHL
  $8354  0A                         LOADL_quick   ; inline operand = 10
  $8355  B4                         POPR
  $8356  B8                         UDIV
  $8357  1B                         LOADR_quick   ; inline operand = 11
  $8358  C8                         UCMPGT
  $8359  D8 5E 83                   JUMPF_abs              $835E
  $835C  40                         LOADL_qimm   ; inline operand = 0
  $835D  CF                         RETURN
 >$835E  06                         LOADL_quick   ; inline operand = 6
  $835F  15                         LOADR_quick   ; inline operand = 5
  $8360  C6                         UCMPLT
  $8361  22                         STORE_quick   ; inline operand = 2
  $8362  0B                         LOADL_quick   ; inline operand = 11
  $8363  51                         LOADR_qimm   ; inline operand = 1
  $8364  BE                         URSHIFT
  $8365  1A                         LOADR_quick   ; inline operand = 10
  $8366  C8                         UCMPGT
  $8367  D8 70 83                   JUMPF_abs              $8370
  $836A  02                         LOADL_quick   ; inline operand = 2
  $836B  D8 70 83                   JUMPF_abs              $8370
  $836E  45                         LOADL_qimm   ; inline operand = 5
  $836F  CF                         RETURN
 >$8370  A5 DE 77                   BYTE_LOADL_abs         $77DE (battle_turn)
  $8373  B3                         PUSHL
  $8374  89 1F                      BYTE_LOADL_imm1        +31
  $8376  B4                         POPR
  $8377  BC                         SUB
  $8378  B3                         PUSHL
  $8379  39                         PUSH_quick   ; inline operand = 9
  $837A  E9 26 87 02                CALL_abs_imm1          $8726 (troops_to_units) {bytecode}, $02
  $837E  B4                         POPR
  $837F  B5                         MULT
  $8380  B3                         PUSHL
  $8381  AA 66 7A                   PUSH_abs               $7A66 (player_side)
  $8384  E9 4F DD 02                CALL_abs_imm1          $DD4F (list77df_elem) {bytecode}, $02
  $8388  75                         ADD_qimm   ; inline operand = 5
  $8389  B0                         DEREF
  $838A  B4                         POPR
  $838B  C7                         UCMPLE
  $838C  D8 AF 83                   JUMPF_abs              $83AF
  $838F  02                         LOADL_quick   ; inline operand = 2
  $8390  D8 99 83                   JUMPF_abs              $8399
  $8393  03                         LOADL_quick   ; inline operand = 3
  $8394  D8 AD 83                   JUMPF_abs              $83AD
  $8397  41                         LOADL_qimm   ; inline operand = 1
  $8398  CF                         RETURN
 >$8399  61                         PUSH_qimm   ; inline operand = 1
  $839A  61                         PUSH_qimm   ; inline operand = 1
  $839B  8E 4A AC                   PUSH_imm2              $AC4A
  $839E  8E F0 00                   PUSH_imm2              $00F0
  $83A1  62                         PUSH_qimm   ; inline operand = 2
  $83A2  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
  $83A6  51                         LOADR_qimm   ; inline operand = 1
  $83A7  C4                         SCMPGT
  $83A8  D8 AD 83                   JUMPF_abs              $83AD
  $83AB  46                         LOADL_qimm   ; inline operand = 6
  $83AC  CF                         RETURN
 >$83AD  45                         LOADL_qimm   ; inline operand = 5
  $83AE  CF                         RETURN
 >$83AF  08                         LOADL_quick   ; inline operand = 8
  $83B0  51                         LOADR_qimm   ; inline operand = 1
  $83B1  BE                         URSHIFT
  $83B2  19                         LOADR_quick   ; inline operand = 9
  $83B3  C8                         UCMPGT
  $83B4  D8 BD 83                   JUMPF_abs              $83BD
  $83B7  02                         LOADL_quick   ; inline operand = 2
  $83B8  D8 BD 83                   JUMPF_abs              $83BD
  $83BB  47                         LOADL_qimm   ; inline operand = 7
  $83BC  CF                         RETURN
 >$83BD  42                         LOADL_qimm   ; inline operand = 2
  $83BE  CF                         RETURN

; ============================================================
; sub $83BF   (frame_off=-4, body @ $83C4)
; ============================================================
  $83C4  A4 92 7A                   LOADL_abs              $7A92 (cur_roster_node)
  $83C7  76                         ADD_qimm   ; inline operand = 6
  $83C8  D3                         BYTE_DEREF
  $83C9  B3                         PUSHL
  $83CA  A4 92 7A                   LOADL_abs              $7A92 (cur_roster_node)
  $83CD  75                         ADD_qimm   ; inline operand = 5
  $83CE  D3                         BYTE_DEREF
  $83CF  B3                         PUSHL
  $83D0  E9 F0 8F 04                CALL_abs_imm1          $8FF0 (set_unit_screen_pos) {bytecode}, $04
  $83D4  61                         PUSH_qimm   ; inline operand = 1
  $83D5  E9 3D 8F 02                CALL_abs_imm1          $8F3D (toggle_cursor_sprite) {bytecode}, $02
  $83D9  AC 24 90                   CALL_abs               $9024 (draw_action_prompt) {bytecode}
  $83DC  60                         PUSH_qimm   ; inline operand = 0
  $83DD  E9 3D 8F 02                CALL_abs_imm1          $8F3D (toggle_cursor_sprite) {bytecode}, $02
  $83E1  AA 90 7A                   PUSH_abs               $7A90 (cur_officer)
  $83E4  63                         PUSH_qimm   ; inline operand = 3
  $83E5  A4 94 7A                   LOADL_abs              $7A94 (msg_win_y)
  $83E8  D0                         INC
  $83E9  B3                         PUSHL
  $83EA  A4 96 7A                   LOADL_abs              $7A96 (msg_win_x)
  $83ED  D0                         INC
  $83EE  B3                         PUSHL
  $83EF  E9 0A D5 08                CALL_abs_imm1          $D50A (draw_char_tiles) {bytecode}, $08
  $83F3  0C                         LOADL_quick   ; inline operand = 12
  $83F4  D7 13 84                   JUMPT_abs              $8413
  $83F7  8E 21 9D                   PUSH_imm2              $9D21 (msg_c3isexhausted)
  $83FA  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
  $83FE  62                         PUSH_qimm   ; inline operand = 2
  $83FF  A4 90 7A                   LOADL_abs              $7A90 (cur_officer)
  $8402  75                         ADD_qimm   ; inline operand = 5
  $8403  B4                         POPR
  $8404  B3                         PUSHL
  $8405  D3                         BYTE_DEREF
  $8406  BB                         ADD
  $8407  D4                         BYTE_POPSTORE
  $8408  60                         PUSH_qimm   ; inline operand = 0
  $8409  AA 92 7A                   PUSH_abs               $7A92 (cur_roster_node)
  $840C  E9 07 92 04                CALL_abs_imm1          $9207 (draw_unit) {bytecode}, $04
  $8410  D6 22 84                   JUMP_abs               $8422
 >$8413  A4 92 7A                   LOADL_abs              $7A92 (cur_roster_node)
  $8416  74                         ADD_qimm   ; inline operand = 4
  $8417  B3                         PUSHL
  $8418  D3                         BYTE_DEREF
  $8419  D1                         DEC
  $841A  D4                         BYTE_POPSTORE
  $841B  8E 35 9D                   PUSH_imm2              $9D35 (msg_c3isdazzled)
  $841E  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
 >$8422  AC 66 8F                   CALL_abs               $8F66 (draw_prompt_2x) {bytecode}
  $8425  CF                         RETURN

; ============================================================
; sub $8426   (frame_off=+0, body @ $842B)
; ============================================================
  $842B  A5 8E 7A                   BYTE_LOADL_abs         $7A8E (work_cell_y)
  $842E  B3                         PUSHL
  $842F  A5 8F 7A                   BYTE_LOADL_abs         $7A8F (work_cell_x)
  $8432  B3                         PUSHL
  $8433  E9 28 97 04                CALL_abs_imm1          $9728 (cell_targeted) {bytecode}, $04
  $8437  D8 46 84                   JUMPF_abs              $8446
  $843A  62                         PUSH_qimm   ; inline operand = 2
  $843B  A4 92 7A                   LOADL_abs              $7A92 (cur_roster_node)
  $843E  72                         ADD_qimm   ; inline operand = 2
  $843F  B4                         POPR
  $8440  B3                         PUSHL
  $8441  D3                         BYTE_DEREF
  $8442  DB                         OR
  $8443  D6 51 84                   JUMP_abs               $8451
 >$8446  8E FD 00                   PUSH_imm2              $00FD
  $8449  A4 92 7A                   LOADL_abs              $7A92 (cur_roster_node)
  $844C  72                         ADD_qimm   ; inline operand = 2
  $844D  B4                         POPR
  $844E  B3                         PUSHL
  $844F  D3                         BYTE_DEREF
  $8450  DA                         AND
 >$8451  D4                         BYTE_POPSTORE
  $8452  CF                         RETURN

; ============================================================
; sub $8453   (frame_off=-26, body @ $8458)
; ============================================================
  $8458  AA 66 7A                   PUSH_abs               $7A66 (player_side)
  $845B  E9 6A 88 02                CALL_abs_imm1          $886A (roster_leader) {bytecode}, $02
  $845F  B3                         PUSHL
  $8460  E9 B8 D1 02                CALL_abs_imm1          $D1B8 (load_char_record) {bytecode}, $02
  $8464  B3                         PUSHL
  $8465  8E 7A 7A                   PUSH_imm2              $7A7A
  $8468  E9 7F DD 04                CALL_abs_imm1          $DD7F {native}, $04
  $846C  0C                         LOADL_quick   ; inline operand = 12
  $846D  D7 B3 84                   JUMPT_abs              $84B3
  $8470  8D 12                      BYTE_PUSH_imm1         +18
  $8472  E9 03 80 02                CALL_abs_imm1          $8003 (enter_battle_ui) {bytecode}, $02
  $8476  61                         PUSH_qimm   ; inline operand = 1
  $8477  E9 5A D6 02                CALL_abs_imm1          $D65A (delay_abortable) {bytecode}, $02
  $847B  AC FC 93                   CALL_abs               $93FC (hide_command_box) {bytecode}
  $847E  AC 34 82                   CALL_abs               $8234 (ai_battle_strategy) {bytecode}
  $8481  A8 98 7A                   STORE_abs              $7A98 (ai_strategy)
  $8484  AC 24 90                   CALL_abs               $9024 (draw_action_prompt) {bytecode}
  $8487  AA 66 7A                   PUSH_abs               $7A66 (player_side)
  $848A  E9 6A 88 02                CALL_abs_imm1          $886A (roster_leader) {bytecode}, $02
  $848E  B3                         PUSHL
  $848F  A4 66 7A                   LOADL_abs              $7A66 (player_side)
  $8492  D8 99 84                   JUMPF_abs              $8499
  $8495  42                         LOADL_qimm   ; inline operand = 2
  $8496  D6 9A 84                   JUMP_abs               $849A
 >$8499  43                         LOADL_qimm   ; inline operand = 3
 >$849A  B3                         PUSHL
  $849B  A4 94 7A                   LOADL_abs              $7A94 (msg_win_y)
  $849E  D0                         INC
  $849F  B3                         PUSHL
  $84A0  A4 96 7A                   LOADL_abs              $7A96 (msg_win_x)
  $84A3  D0                         INC
  $84A4  B3                         PUSHL
  $84A5  E9 0A D5 08                CALL_abs_imm1          $D50A (draw_char_tiles) {bytecode}, $08
  $84A9  8E 47 9D                   PUSH_imm2              $9D47 (msg_turn)
  $84AC  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
  $84B0  AC 66 8F                   CALL_abs               $8F66 (draw_prompt_2x) {bytecode}
 >$84B3  61                         PUSH_qimm   ; inline operand = 1
  $84B4  AA 66 7A                   PUSH_abs               $7A66 (player_side)
  $84B7  8E 4A AC                   PUSH_imm2              $AC4A
  $84BA  8E F0 00                   PUSH_imm2              $00F0
  $84BD  62                         PUSH_qimm   ; inline operand = 2
  $84BE  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
  $84C2  2B                         STORE_quick   ; inline operand = 11
  $84C3  61                         PUSH_qimm   ; inline operand = 1
  $84C4  AA 66 7A                   PUSH_abs               $7A66 (player_side)
  $84C7  E9 6A 88 02                CALL_abs_imm1          $886A (roster_leader) {bytecode}, $02
  $84CB  B3                         PUSHL
  $84CC  3B                         PUSH_quick   ; inline operand = 11
  $84CD  8E 54 AB                   PUSH_imm2              $AB54
  $84D0  8E F0 00                   PUSH_imm2              $00F0
  $84D3  62                         PUSH_qimm   ; inline operand = 2
  $84D4  E9 18 C1 0C                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0C
  $84D8  8D 16                      BYTE_PUSH_imm1         +22
  $84DA  DE E8 FF                   LEAL_far               $FFE8
  $84DD  B3                         PUSHL
  $84DE  8E 47 79                   PUSH_imm2              $7947 (officer_list_buf)
  $84E1  E9 CD E2 06                CALL_abs_imm1          $E2CD (memmove) {bytecode}, $06
  $84E5  DE E8 FF                   LEAL_far               $FFE8
  $84E8  85 E6                      STORE_near             $E6
  $84EA  D6 3C 85                   JUMP_abs               $853C
 >$84ED  81 E6                      LOADL_near             $E6
  $84EF  B0                         DEREF
  $84F0  A8 90 7A                   STORE_abs              $7A90 (cur_officer)
  $84F3  AA 90 7A                   PUSH_abs               $7A90 (cur_officer)
  $84F6  8E D6 AC                   PUSH_imm2              $ACD6
  $84F9  8E F0 00                   PUSH_imm2              $00F0
  $84FC  62                         PUSH_qimm   ; inline operand = 2
  $84FD  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $8501  A8 92 7A                   STORE_abs              $7A92 (cur_roster_node)
  $8504  A4 92 7A                   LOADL_abs              $7A92 (cur_roster_node)
  $8507  75                         ADD_qimm   ; inline operand = 5
  $8508  D3                         BYTE_DEREF
  $8509  A9 8F 7A                   BYTE_STORE_abs         $7A8F (work_cell_x)
  $850C  A4 92 7A                   LOADL_abs              $7A92 (cur_roster_node)
  $850F  76                         ADD_qimm   ; inline operand = 6
  $8510  D3                         BYTE_DEREF
  $8511  A9 8E 7A                   BYTE_STORE_abs         $7A8E (work_cell_y)
  $8514  A4 92 7A                   LOADL_abs              $7A92 (cur_roster_node)
  $8517  72                         ADD_qimm   ; inline operand = 2
  $8518  D3                         BYTE_DEREF
  $8519  8B 20                      BYTE_LOADR_imm1        +32
  $851B  DA                         AND
  $851C  D7 2E 85                   JUMPT_abs              $852E
  $851F  AA 92 7A                   PUSH_abs               $7A92 (cur_roster_node)
  $8522  E9 A3 95 02                CALL_abs_imm1          $95A3 (officer_health) {bytecode}, $02
  $8526  D8 44 85                   JUMPF_abs              $8544
  $8529  61                         PUSH_qimm   ; inline operand = 1
 >$852A  E9 BF 83 02                CALL_abs_imm1          $83BF (apply_action_result) {bytecode}, $02
 >$852E  AC 26 84                   CALL_abs               $8426 (clear_moved_flag) {bytecode}
  $8531  81 E6                      LOADL_near             $E6
  $8533  72                         ADD_qimm   ; inline operand = 2
  $8534  85 E6                      STORE_near             $E6
  $8536  8F FE                      BYTE_ADD_imm1          -2
  $8538  0B                         LOADL_quick   ; inline operand = 11
  $8539  D1                         DEC
  $853A  2B                         STORE_quick   ; inline operand = 11
  $853B  D0                         INC
 >$853C  0B                         LOADL_quick   ; inline operand = 11
  $853D  D7 ED 84                   JUMPT_abs              $84ED
  $8540  AC 21 94                   CALL_abs               $9421 (hide_message_box) {bytecode}
  $8543  CF                         RETURN
 >$8544  A4 90 7A                   LOADL_abs              $7A90 (cur_officer)
  $8547  75                         ADD_qimm   ; inline operand = 5
  $8548  D3                         BYTE_DEREF
  $8549  5A                         LOADR_qimm   ; inline operand = 10
  $854A  C6                         UCMPLT
  $854B  D8 52 85                   JUMPF_abs              $8552
  $854E  60                         PUSH_qimm   ; inline operand = 0
  $854F  D6 2A 85                   JUMP_abs               $852A
 >$8552  0C                         LOADL_quick   ; inline operand = 12
  $8553  D8 5C 85                   JUMPF_abs              $855C
  $8556  AC C8 81                   CALL_abs               $81C8 (officer_action_menu) {bytecode}
  $8559  D6 62 85                   JUMP_abs               $8562
 >$855C  8D 10                      BYTE_PUSH_imm1         +16
  $855E  E9 16 80 02                CALL_abs_imm1          $8016 (enter_battle_ui2) {bytecode}, $02
 >$8562  A5 DD 77                   BYTE_LOADL_abs         $77DD (battle_result)
  $8565  8C FF 00                   LOADR_imm2             $00FF
  $8568  C1                         CMPNE
  $8569  D7 78 85                   JUMPT_abs              $8578
  $856C  AC 63 97                   CALL_abs               $9763 (check_leader_routed) {bytecode}
  $856F  D7 78 85                   JUMPT_abs              $8578
  $8572  AC 92 97                   CALL_abs               $9792 (check_side_empty) {bytecode}
  $8575  D8 2E 85                   JUMPF_abs              $852E
 >$8578  CF                         RETURN

; ============================================================
; sub $8579   (frame_off=+0, body @ $857E)
; ============================================================
  $857E  0C                         LOADL_quick   ; inline operand = 12
  $857F  75                         ADD_qimm   ; inline operand = 5
  $8580  B3                         PUSHL
  $8581  A4 26 7F                   LOADL_abs              $7F26 (cur_cell_x)
  $8584  D4                         BYTE_POPSTORE
  $8585  0C                         LOADL_quick   ; inline operand = 12
  $8586  76                         ADD_qimm   ; inline operand = 6
  $8587  B3                         PUSHL
  $8588  A4 28 7F                   LOADL_abs              $7F28 (cur_cell_y)
  $858B  D4                         BYTE_POPSTORE
  $858C  60                         PUSH_qimm   ; inline operand = 0
  $858D  3C                         PUSH_quick   ; inline operand = 12
  $858E  E9 07 92 04                CALL_abs_imm1          $9207 (draw_unit) {bytecode}, $04
  $8592  CF                         RETURN

; ============================================================
; sub $8593   (frame_off=+0, body @ $8598)
; ============================================================
  $8598  8E BF 00                   PUSH_imm2              $00BF
  $859B  0D                         LOADL_quick   ; inline operand = 13
  $859C  5E                         LOADR_qimm   ; inline operand = 14
  $859D  B5                         MULT
  $859E  1C                         LOADR_quick   ; inline operand = 12
  $859F  BB                         ADD
  $85A0  8C EC 7B                   LOADR_imm2             $7BEC (cell_flags)
  $85A3  BB                         ADD
  $85A4  B4                         POPR
  $85A5  B3                         PUSHL
  $85A6  D3                         BYTE_DEREF
  $85A7  DA                         AND
  $85A8  D4                         BYTE_POPSTORE
  $85A9  8E E0 00                   PUSH_imm2              $00E0
  $85AC  0D                         LOADL_quick   ; inline operand = 13
  $85AD  5E                         LOADR_qimm   ; inline operand = 14
  $85AE  B5                         MULT
  $85AF  1C                         LOADR_quick   ; inline operand = 12
  $85B0  BB                         ADD
  $85B1  8C 44 7B                   LOADR_imm2             $7B44 (cell_flags2)
  $85B4  BB                         ADD
  $85B5  B4                         POPR
  $85B6  B3                         PUSHL
  $85B7  D3                         BYTE_DEREF
  $85B8  DA                         AND
  $85B9  D4                         BYTE_POPSTORE
  $85BA  3D                         PUSH_quick   ; inline operand = 13
  $85BB  3C                         PUSH_quick   ; inline operand = 12
  $85BC  E9 5E 91 04                CALL_abs_imm1          $915E (refresh_cell) {bytecode}, $04
  $85C0  CF                         RETURN

; ============================================================
; sub $85C1   (frame_off=+0, body @ $85C6)
; ============================================================
  $85C6  8E 9A 9D                   PUSH_imm2              $9D9A (msg_wascaptured)
  $85C9  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
  $85CD  CF                         RETURN

; ============================================================
; sub $85CE   (frame_off=+0, body @ $85D3)
; ============================================================
  $85D3  8E A9 9D                   PUSH_imm2              $9DA9 (msg_wecaptured)
  $85D6  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
  $85DA  CF                         RETURN

; ============================================================
; sub $85DB   (frame_off=-1, body @ $85E0)
; ============================================================
  $85E0  8E BF 00                   PUSH_imm2              $00BF
  $85E3  0D                         LOADL_quick   ; inline operand = 13
  $85E4  8F 11                      BYTE_ADD_imm1          +17
  $85E6  B4                         POPR
  $85E7  B3                         PUSHL
  $85E8  D3                         BYTE_DEREF
  $85E9  DA                         AND
  $85EA  D4                         BYTE_POPSTORE
  $85EB  60                         PUSH_qimm   ; inline operand = 0
  $85EC  3C                         PUSH_quick   ; inline operand = 12
  $85ED  E9 07 92 04                CALL_abs_imm1          $9207 (draw_unit) {bytecode}, $04
  $85F1  0C                         LOADL_quick   ; inline operand = 12
  $85F2  76                         ADD_qimm   ; inline operand = 6
  $85F3  D3                         BYTE_DEREF
  $85F4  B3                         PUSHL
  $85F5  0C                         LOADL_quick   ; inline operand = 12
  $85F6  75                         ADD_qimm   ; inline operand = 5
  $85F7  D3                         BYTE_DEREF
  $85F8  B3                         PUSHL
  $85F9  E9 78 89 04                CALL_abs_imm1          $8978 (cell_terrain) {bytecode}, $04
  $85FD  A2 FF FF                   BYTE_STORE_far         $FFFF
  $8600  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8603  8B 10                      BYTE_LOADR_imm1        +16
  $8605  C0                         CMPEQ
  $8606  D7 11 86                   JUMPT_abs              $8611
  $8609  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $860C  59                         LOADR_qimm   ; inline operand = 9
  $860D  C0                         CMPEQ
  $860E  D8 97 86                   JUMPF_abs              $8697
 >$8611  0D                         LOADL_quick   ; inline operand = 13
  $8612  8F 10                      BYTE_ADD_imm1          +16
  $8614  B3                         PUSHL
  $8615  8D 64                      BYTE_PUSH_imm1         +100
  $8617  8D 4B                      BYTE_PUSH_imm1         +75
  $8619  0D                         LOADL_quick   ; inline operand = 13
  $861A  8F 10                      BYTE_ADD_imm1          +16
  $861C  D3                         BYTE_DEREF
  $861D  B3                         PUSHL
  $861E  E9 3F E1 06                CALL_abs_imm1          $E13F (muldiv) {bytecode}, $06
  $8622  D4                         BYTE_POPSTORE
  $8623  6F                         PUSH_qimm   ; inline operand = 15
  $8624  0D                         LOADL_quick   ; inline operand = 13
  $8625  75                         ADD_qimm   ; inline operand = 5
  $8626  B3                         PUSHL
  $8627  E9 42 E2 04                CALL_abs_imm1          $E242 (sub_byte_saturating) {bytecode}, $04
  $862B  0C                         LOADL_quick   ; inline operand = 12
  $862C  76                         ADD_qimm   ; inline operand = 6
  $862D  D3                         BYTE_DEREF
  $862E  B3                         PUSHL
  $862F  0C                         LOADL_quick   ; inline operand = 12
  $8630  75                         ADD_qimm   ; inline operand = 5
  $8631  D3                         BYTE_DEREF
  $8632  B3                         PUSHL
  $8633  E9 F0 8F 04                CALL_abs_imm1          $8FF0 (set_unit_screen_pos) {bytecode}, $04
  $8637  8E F3 00                   PUSH_imm2              $00F3
  $863A  8E 80 AE                   PUSH_imm2              $AE80
  $863D  8E 7C AE                   PUSH_imm2              $AE7C
  $8640  62                         PUSH_qimm   ; inline operand = 2
  $8641  62                         PUSH_qimm   ; inline operand = 2
  $8642  AA 24 7F                   PUSH_abs               $7F24 (unit_scr_y)
  $8645  AA 22 7F                   PUSH_abs               $7F22 (unit_scr_x)
  $8648  68                         PUSH_qimm   ; inline operand = 8
  $8649  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $864D  66                         PUSH_qimm   ; inline operand = 6
  $864E  E9 4C D6 02                CALL_abs_imm1          $D64C (wait_frames_x9) {bytecode}, $02
  $8652  61                         PUSH_qimm   ; inline operand = 1
  $8653  3C                         PUSH_quick   ; inline operand = 12
  $8654  3C                         PUSH_quick   ; inline operand = 12
  $8655  E9 4D 98 06                CALL_abs_imm1          $984D (find_best_adjacent) {bytecode}, $06
  $8659  D8 79 86                   JUMPF_abs              $8679
  $865C  3C                         PUSH_quick   ; inline operand = 12
  $865D  E9 AE 95 02                CALL_abs_imm1          $95AE (officer_charged) {bytecode}, $02
  $8661  D8 69 86                   JUMPF_abs              $8669
  $8664  89 64                      BYTE_LOADL_imm1        +100
  $8666  D6 6B 86                   JUMP_abs               $866B
 >$8669  89 4B                      BYTE_LOADL_imm1        +75
 >$866B  B3                         PUSHL
  $866C  E9 97 DC 02                CALL_abs_imm1          $DC97 (roll_percent) {bytecode}, $02
  $8670  D8 79 86                   JUMPF_abs              $8679
  $8673  3C                         PUSH_quick   ; inline operand = 12
  $8674  E9 86 8F 02                CALL_abs_imm1          $8F86 (set_officer_cell) {bytecode}, $02
  $8678  CF                         RETURN
 >$8679  3C                         PUSH_quick   ; inline operand = 12
  $867A  E9 9C 90 02                CALL_abs_imm1          $909C (flash_unit) {bytecode}, $02
  $867E  3C                         PUSH_quick   ; inline operand = 12
  $867F  E9 41 93 02                CALL_abs_imm1          $9341 (erase_unit) {bytecode}, $02
  $8683  8E 80 00                   PUSH_imm2              $0080
  $8686  0C                         LOADL_quick   ; inline operand = 12
  $8687  72                         ADD_qimm   ; inline operand = 2
  $8688  B4                         POPR
  $8689  B3                         PUSHL
  $868A  D3                         BYTE_DEREF
  $868B  DB                         OR
  $868C  D4                         BYTE_POPSTORE
  $868D  8E EF 00                   PUSH_imm2              $00EF
  $8690  0C                         LOADL_quick   ; inline operand = 12
  $8691  72                         ADD_qimm   ; inline operand = 2
  $8692  B4                         POPR
  $8693  B3                         PUSHL
  $8694  D3                         BYTE_DEREF
  $8695  DA                         AND
  $8696  D4                         BYTE_POPSTORE
 >$8697  CF                         RETURN

; ============================================================
; sub $8698   (frame_off=+0, body @ $869D)
; ============================================================
  $869D  3C                         PUSH_quick   ; inline operand = 12
  $869E  E9 41 93 02                CALL_abs_imm1          $9341 (erase_unit) {bytecode}, $02
  $86A2  AA 28 7F                   PUSH_abs               $7F28 (cur_cell_y)
  $86A5  AA 26 7F                   PUSH_abs               $7F26 (cur_cell_x)
  $86A8  E9 F0 8F 04                CALL_abs_imm1          $8FF0 (set_unit_screen_pos) {bytecode}, $04
  $86AC  0C                         LOADL_quick   ; inline operand = 12
  $86AD  75                         ADD_qimm   ; inline operand = 5
  $86AE  B3                         PUSHL
  $86AF  A4 26 7F                   LOADL_abs              $7F26 (cur_cell_x)
  $86B2  D4                         BYTE_POPSTORE
  $86B3  0C                         LOADL_quick   ; inline operand = 12
  $86B4  76                         ADD_qimm   ; inline operand = 6
  $86B5  B3                         PUSHL
  $86B6  A4 28 7F                   LOADL_abs              $7F28 (cur_cell_y)
  $86B9  D4                         BYTE_POPSTORE
  $86BA  A4 26 7F                   LOADL_abs              $7F26 (cur_cell_x)
  $86BD  A9 8F 7A                   BYTE_STORE_abs         $7A8F (work_cell_x)
  $86C0  A4 28 7F                   LOADL_abs              $7F28 (cur_cell_y)
  $86C3  A9 8E 7A                   BYTE_STORE_abs         $7A8E (work_cell_y)
  $86C6  60                         PUSH_qimm   ; inline operand = 0
  $86C7  3C                         PUSH_quick   ; inline operand = 12
  $86C8  E9 07 92 04                CALL_abs_imm1          $9207 (draw_unit) {bytecode}, $04
  $86CC  CF                         RETURN

; ============================================================
; sub $86CD   (frame_off=-5, body @ $86D2)
; ============================================================
  $86D2  0C                         LOADL_quick   ; inline operand = 12
  $86D3  B0                         DEREF
  $86D4  77                         ADD_qimm   ; inline operand = 7
  $86D5  2B                         STORE_quick   ; inline operand = 11
  $86D6  A0 0D 00                   BYTE_LOADL_far         $000D
  $86D9  1B                         LOADR_quick   ; inline operand = 11
  $86DA  BB                         ADD
  $86DB  D3                         BYTE_DEREF
  $86DC  A2 FD FF                   BYTE_STORE_far         $FFFD
  $86DF  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $86E2  8B 50                      BYTE_LOADR_imm1        +80
  $86E4  C8                         UCMPGT
  $86E5  D8 EC 86                   JUMPF_abs              $86EC
  $86E8  40                         LOADL_qimm   ; inline operand = 0
  $86E9  D6 21 87                   JUMP_abs               $8721
 >$86EC  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $86EF  8B 4B                      BYTE_LOADR_imm1        +75
  $86F1  C8                         UCMPGT
  $86F2  D8 F9 86                   JUMPF_abs              $86F9
  $86F5  41                         LOADL_qimm   ; inline operand = 1
  $86F6  D6 21 87                   JUMP_abs               $8721
 >$86F9  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $86FC  8B 46                      BYTE_LOADR_imm1        +70
  $86FE  C8                         UCMPGT
  $86FF  D8 06 87                   JUMPF_abs              $8706
  $8702  42                         LOADL_qimm   ; inline operand = 2
  $8703  D6 21 87                   JUMP_abs               $8721
 >$8706  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $8709  8B 41                      BYTE_LOADR_imm1        +65
  $870B  C8                         UCMPGT
  $870C  D8 13 87                   JUMPF_abs              $8713
  $870F  43                         LOADL_qimm   ; inline operand = 3
  $8710  D6 21 87                   JUMP_abs               $8721
 >$8713  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $8716  8B 3C                      BYTE_LOADR_imm1        +60
  $8718  C8                         UCMPGT
  $8719  D8 20 87                   JUMPF_abs              $8720
  $871C  44                         LOADL_qimm   ; inline operand = 4
  $871D  D6 21 87                   JUMP_abs               $8721
 >$8720  45                         LOADL_qimm   ; inline operand = 5
 >$8721  85 FB                      STORE_near             $FB
  $8723  81 FB                      LOADL_near             $FB
  $8725  CF                         RETURN

; ============================================================
; sub $8726   (frame_off=+0, body @ $872B)
; ============================================================
  $872B  0C                         LOADL_quick   ; inline operand = 12
  $872C  8B 1E                      BYTE_LOADR_imm1        +30
  $872E  B8                         UDIV
  $872F  D0                         INC
  $8730  CF                         RETURN

; ============================================================
; sub $8731   (frame_off=-2, body @ $8736)
; ============================================================
  $8736  8D 64                      BYTE_PUSH_imm1         +100
  $8738  8D 1F                      BYTE_PUSH_imm1         +31
  $873A  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $873E  8F 55                      BYTE_ADD_imm1          +85
  $8740  B3                         PUSHL
  $8741  3C                         PUSH_quick   ; inline operand = 12
  $8742  8E F4 AA                   PUSH_imm2              $AAF4
  $8745  8E F0 00                   PUSH_imm2              $00F0
  $8748  62                         PUSH_qimm   ; inline operand = 2
  $8749  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $874D  B3                         PUSHL
  $874E  E9 3F E1 06                CALL_abs_imm1          $E13F (muldiv) {bytecode}, $06
  $8752  2B                         STORE_quick   ; inline operand = 11
  $8753  3E                         PUSH_quick   ; inline operand = 14
  $8754  3D                         PUSH_quick   ; inline operand = 13
  $8755  3B                         PUSH_quick   ; inline operand = 11
  $8756  E9 3F E1 06                CALL_abs_imm1          $E13F (muldiv) {bytecode}, $06
  $875A  53                         LOADR_qimm   ; inline operand = 3
  $875B  B8                         UDIV
  $875C  1F                         LOADR_quick   ; inline operand = 15
  $875D  BB                         ADD
  $875E  D0                         INC
  $875F  CF                         RETURN

; ============================================================
; sub $8760   (frame_off=+0, body @ $8765)
; ============================================================
  $8765  8D 4B                      BYTE_PUSH_imm1         +75
  $8767  0D                         LOADL_quick   ; inline operand = 13
  $8768  D0                         INC
  $8769  D3                         BYTE_DEREF
  $876A  8F 4B                      BYTE_ADD_imm1          +75
  $876C  B3                         PUSHL
  $876D  3C                         PUSH_quick   ; inline operand = 12
  $876E  E9 3F E1 06                CALL_abs_imm1          $E13F (muldiv) {bytecode}, $06
  $8772  B3                         PUSHL
  $8773  8D 32                      BYTE_PUSH_imm1         +50
  $8775  0D                         LOADL_quick   ; inline operand = 13
  $8776  72                         ADD_qimm   ; inline operand = 2
  $8777  D3                         BYTE_DEREF
  $8778  8F 32                      BYTE_ADD_imm1          +50
  $877A  B3                         PUSHL
  $877B  3C                         PUSH_quick   ; inline operand = 12
  $877C  E9 3F E1 06                CALL_abs_imm1          $E13F (muldiv) {bytecode}, $06
  $8780  B4                         POPR
  $8781  BB                         ADD
  $8782  CF                         RETURN

; ============================================================
; sub $8783   (frame_off=-2, body @ $8788)
; ============================================================
  $8788  3C                         PUSH_quick   ; inline operand = 12
  $8789  8E F4 AA                   PUSH_imm2              $AAF4
  $878C  8E F0 00                   PUSH_imm2              $00F0
  $878F  62                         PUSH_qimm   ; inline operand = 2
  $8790  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $8794  2B                         STORE_quick   ; inline operand = 11
  $8795  8D 14                      BYTE_PUSH_imm1         +20
  $8797  61                         PUSH_qimm   ; inline operand = 1
  $8798  3C                         PUSH_quick   ; inline operand = 12
  $8799  E9 16 8A 04                CALL_abs_imm1          $8A16 (officer_stat) {bytecode}, $04
  $879D  8F 14                      BYTE_ADD_imm1          +20
  $879F  B3                         PUSHL
  $87A0  3B                         PUSH_quick   ; inline operand = 11
  $87A1  E9 3F E1 06                CALL_abs_imm1          $E13F (muldiv) {bytecode}, $06
  $87A5  B3                         PUSHL
  $87A6  3D                         PUSH_quick   ; inline operand = 13
  $87A7  3B                         PUSH_quick   ; inline operand = 11
  $87A8  E9 60 87 04                CALL_abs_imm1          $8760 (calc_combat_power) {bytecode}, $04
  $87AC  B4                         POPR
  $87AD  BB                         ADD
  $87AE  53                         LOADR_qimm   ; inline operand = 3
  $87AF  B8                         UDIV
  $87B0  D0                         INC
  $87B1  CF                         RETURN

; ============================================================
; sub $87B2   (frame_off=-4, body @ $87B7)
; ============================================================
  $87B7  81 13                      LOADL_near             $13
  $87B9  D8 D4 87                   JUMPF_abs              $87D4
  $87BC  8D 79                      BYTE_PUSH_imm1         +121
  $87BE  0D                         LOADL_quick   ; inline operand = 13
  $87BF  8F 10                      BYTE_ADD_imm1          +16
  $87C1  D3                         BYTE_DEREF
  $87C2  B3                         PUSHL
  $87C3  89 78                      BYTE_LOADL_imm1        +120
  $87C5  B4                         POPR
  $87C6  BC                         SUB
  $87C7  B3                         PUSHL
  $87C8  0C                         LOADL_quick   ; inline operand = 12
  $87C9  75                         ADD_qimm   ; inline operand = 5
  $87CA  D3                         BYTE_DEREF
  $87CB  B3                         PUSHL
  $87CC  E9 3F E1 06                CALL_abs_imm1          $E13F (muldiv) {bytecode}, $06
  $87D0  D0                         INC
  $87D1  D6 DD 87                   JUMP_abs               $87DD
 >$87D4  A0 11 00                   BYTE_LOADL_far         $0011
  $87D7  B3                         PUSHL
  $87D8  0C                         LOADL_quick   ; inline operand = 12
  $87D9  75                         ADD_qimm   ; inline operand = 5
  $87DA  D3                         BYTE_DEREF
  $87DB  B4                         POPR
  $87DC  BB                         ADD
 >$87DD  2B                         STORE_quick   ; inline operand = 11
  $87DE  0C                         LOADL_quick   ; inline operand = 12
  $87DF  77                         ADD_qimm   ; inline operand = 7
  $87E0  2A                         STORE_quick   ; inline operand = 10
  $87E1  62                         PUSH_qimm   ; inline operand = 2
  $87E2  0A                         LOADL_quick   ; inline operand = 10
  $87E3  D0                         INC
  $87E4  D3                         BYTE_DEREF
  $87E5  B3                         PUSHL
  $87E6  0A                         LOADL_quick   ; inline operand = 10
  $87E7  D3                         BYTE_DEREF
  $87E8  B4                         POPR
  $87E9  BB                         ADD
  $87EA  B3                         PUSHL
  $87EB  3E                         PUSH_quick   ; inline operand = 14
  $87EC  3B                         PUSH_quick   ; inline operand = 11
  $87ED  E9 60 87 04                CALL_abs_imm1          $8760 (calc_combat_power) {bytecode}, $04
  $87F1  51                         LOADR_qimm   ; inline operand = 1
  $87F2  BE                         URSHIFT
  $87F3  B3                         PUSHL
  $87F4  E9 3F E1 06                CALL_abs_imm1          $E13F (muldiv) {bytecode}, $06
  $87F8  CF                         RETURN

; ============================================================
; sub $87F9   (frame_off=+0, body @ $87FE)
; ============================================================
  $87FE  8D 14                      BYTE_PUSH_imm1         +20
  $8800  60                         PUSH_qimm   ; inline operand = 0
  $8801  3C                         PUSH_quick   ; inline operand = 12
  $8802  E9 16 8A 04                CALL_abs_imm1          $8A16 (officer_stat) {bytecode}, $04
  $8806  8F 14                      BYTE_ADD_imm1          +20
  $8808  B3                         PUSHL
  $8809  3D                         PUSH_quick   ; inline operand = 13
  $880A  E9 77 88 02                CALL_abs_imm1          $8877 (officer_side) {bytecode}, $02
  $880E  B3                         PUSHL
  $880F  E9 4F DD 02                CALL_abs_imm1          $DD4F (list77df_elem) {bytecode}, $02
  $8813  B3                         PUSHL
  $8814  3C                         PUSH_quick   ; inline operand = 12
  $8815  8E F4 AA                   PUSH_imm2              $AAF4
  $8818  8E F0 00                   PUSH_imm2              $00F0
  $881B  62                         PUSH_qimm   ; inline operand = 2
  $881C  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $8820  B3                         PUSHL
  $8821  E9 60 87 04                CALL_abs_imm1          $8760 (calc_combat_power) {bytecode}, $04
  $8825  51                         LOADR_qimm   ; inline operand = 1
  $8826  BE                         URSHIFT
  $8827  B3                         PUSHL
  $8828  E9 3F E1 06                CALL_abs_imm1          $E13F (muldiv) {bytecode}, $06
  $882C  D0                         INC
  $882D  CF                         RETURN

; ============================================================
; sub $882E   (frame_off=-6, body @ $8833)
; ============================================================
  $8833  3C                         PUSH_quick   ; inline operand = 12
  $8834  E9 6A 88 02                CALL_abs_imm1          $886A (roster_leader) {bytecode}, $02
  $8838  29                         STORE_quick   ; inline operand = 9
  $8839  3C                         PUSH_quick   ; inline operand = 12
  $883A  E9 F7 D1 02                CALL_abs_imm1          $D1F7 (list_walk_77ed) {bytecode}, $02
  $883E  D6 55 88                   JUMP_abs               $8855
 >$8841  0A                         LOADL_quick   ; inline operand = 10
  $8842  19                         LOADR_quick   ; inline operand = 9
  $8843  C0                         CMPEQ
  $8844  D8 53 88                   JUMPF_abs              $8853
  $8847  0B                         LOADL_quick   ; inline operand = 11
  $8848  72                         ADD_qimm   ; inline operand = 2
  $8849  D3                         BYTE_DEREF
  $884A  8C D0 00                   LOADR_imm2             $00D0
  $884D  DA                         AND
  $884E  D8 53 88                   JUMPF_abs              $8853
  $8851  0B                         LOADL_quick   ; inline operand = 11
  $8852  CF                         RETURN
 >$8853  0B                         LOADL_quick   ; inline operand = 11
  $8854  77                         ADD_qimm   ; inline operand = 7
 >$8855  2B                         STORE_quick   ; inline operand = 11
  $8856  0B                         LOADL_quick   ; inline operand = 11
  $8857  B0                         DEREF
  $8858  2A                         STORE_quick   ; inline operand = 10
  $8859  D7 41 88                   JUMPT_abs              $8841
  $885C  40                         LOADL_qimm   ; inline operand = 0
  $885D  CF                         RETURN

; ============================================================
; sub $885E   (frame_off=+0, body @ $8863)
; ============================================================
  $8863  0C                         LOADL_quick   ; inline operand = 12
  $8864  8C B8 9D                   LOADR_imm2             $9DB8
  $8867  BB                         ADD
  $8868  D3                         BYTE_DEREF
  $8869  CF                         RETURN

; ============================================================
; sub $886A   (frame_off=+0, body @ $886F)
; ============================================================
  $886F  3C                         PUSH_quick   ; inline operand = 12
  $8870  E9 4F DD 02                CALL_abs_imm1          $DD4F (list77df_elem) {bytecode}, $02
  $8874  73                         ADD_qimm   ; inline operand = 3
  $8875  B0                         DEREF
  $8876  CF                         RETURN

; ============================================================
; sub $8877   (frame_off=-2, body @ $887C)
; ============================================================
  $887C  8A ED 77                   LOADL_imm2             $77ED
  $887F  D6 8C 88                   JUMP_abs               $888C
 >$8882  0C                         LOADL_quick   ; inline operand = 12
  $8883  1B                         LOADR_quick   ; inline operand = 11
  $8884  C0                         CMPEQ
  $8885  D8 8A 88                   JUMPF_abs              $888A
  $8888  40                         LOADL_qimm   ; inline operand = 0
  $8889  CF                         RETURN
 >$888A  0B                         LOADL_quick   ; inline operand = 11
  $888B  77                         ADD_qimm   ; inline operand = 7
 >$888C  2B                         STORE_quick   ; inline operand = 11
  $888D  0B                         LOADL_quick   ; inline operand = 11
  $888E  B0                         DEREF
  $888F  D7 82 88                   JUMPT_abs              $8882
  $8892  41                         LOADL_qimm   ; inline operand = 1
  $8893  CF                         RETURN

; ============================================================
; sub $8894   (frame_off=+0, body @ $8899)
; ============================================================
  $8899  0C                         LOADL_quick   ; inline operand = 12
  $889A  75                         ADD_qimm   ; inline operand = 5
  $889B  D3                         BYTE_DEREF
  $889C  1D                         LOADR_quick   ; inline operand = 13
  $889D  C0                         CMPEQ
  $889E  D8 B1 88                   JUMPF_abs              $88B1
  $88A1  0C                         LOADL_quick   ; inline operand = 12
  $88A2  76                         ADD_qimm   ; inline operand = 6
  $88A3  D3                         BYTE_DEREF
  $88A4  1E                         LOADR_quick   ; inline operand = 14
  $88A5  C0                         CMPEQ
  $88A6  D8 B1 88                   JUMPF_abs              $88B1
  $88A9  3C                         PUSH_quick   ; inline operand = 12
  $88AA  E9 57 97 02                CALL_abs_imm1          $9757 (officer_routed) {bytecode}, $02
  $88AE  D7 B5 88                   JUMPT_abs              $88B5
 >$88B1  40                         LOADL_qimm   ; inline operand = 0
  $88B2  D6 B6 88                   JUMP_abs               $88B6
 >$88B5  41                         LOADL_qimm   ; inline operand = 1
 >$88B6  CF                         RETURN

; ============================================================
; sub $88B7   (frame_off=-4, body @ $88BC)
; ============================================================
  $88BC  40                         LOADL_qimm   ; inline operand = 0
  $88BD  2A                         STORE_quick   ; inline operand = 10
  $88BE  8A ED 77                   LOADL_imm2             $77ED
  $88C1  D6 C8 88                   JUMP_abs               $88C8
 >$88C4  41                         LOADL_qimm   ; inline operand = 1
  $88C5  2A                         STORE_quick   ; inline operand = 10
 >$88C6  0B                         LOADL_quick   ; inline operand = 11
  $88C7  77                         ADD_qimm   ; inline operand = 7
 >$88C8  2B                         STORE_quick   ; inline operand = 11
  $88C9  0B                         LOADL_quick   ; inline operand = 11
  $88CA  B0                         DEREF
  $88CB  D8 DA 88                   JUMPF_abs              $88DA
  $88CE  3D                         PUSH_quick   ; inline operand = 13
  $88CF  3C                         PUSH_quick   ; inline operand = 12
  $88D0  3B                         PUSH_quick   ; inline operand = 11
  $88D1  E9 94 88 06                CALL_abs_imm1          $8894 (unit_at_matches) {bytecode}, $06
  $88D5  D8 C6 88                   JUMPF_abs              $88C6
  $88D8  0B                         LOADL_quick   ; inline operand = 11
  $88D9  CF                         RETURN
 >$88DA  0A                         LOADL_quick   ; inline operand = 10
  $88DB  D8 C4 88                   JUMPF_abs              $88C4
  $88DE  40                         LOADL_qimm   ; inline operand = 0
  $88DF  CF                         RETURN

; ============================================================
; sub $88E0   (frame_off=-10, body @ $88E5)
; ============================================================
  $88E5  A4 26 7F                   LOADL_abs              $7F26 (cur_cell_x)
  $88E8  29                         STORE_quick   ; inline operand = 9
  $88E9  A4 28 7F                   LOADL_abs              $7F28 (cur_cell_y)
  $88EC  28                         STORE_quick   ; inline operand = 8
  $88ED  40                         LOADL_qimm   ; inline operand = 0
  $88EE  27                         STORE_quick   ; inline operand = 7
  $88EF  41                         LOADL_qimm   ; inline operand = 1
  $88F0  2A                         STORE_quick   ; inline operand = 10
 >$88F1  3A                         PUSH_quick   ; inline operand = 10
  $88F2  3D                         PUSH_quick   ; inline operand = 13
  $88F3  3C                         PUSH_quick   ; inline operand = 12
  $88F4  E9 D8 9B 06                CALL_abs_imm1          $9BD8 (move_cursor_dir) {native}, $06
  $88F8  8C FF 00                   LOADR_imm2             $00FF
  $88FB  C1                         CMPNE
  $88FC  D8 16 89                   JUMPF_abs              $8916
  $88FF  AA 28 7F                   PUSH_abs               $7F28 (cur_cell_y)
  $8902  AA 26 7F                   PUSH_abs               $7F26 (cur_cell_x)
  $8905  E9 29 89 04                CALL_abs_imm1          $8929 (enemy_unit_at) {bytecode}, $04
  $8909  2B                         STORE_quick   ; inline operand = 11
  $890A  D8 16 89                   JUMPF_abs              $8916
  $890D  0B                         LOADL_quick   ; inline operand = 11
  $890E  B0                         DEREF
  $890F  8F 10                      BYTE_ADD_imm1          +16
  $8911  D3                         BYTE_DEREF
  $8912  CD                         SWAP
  $8913  07                         LOADL_quick   ; inline operand = 7
  $8914  BB                         ADD
  $8915  27                         STORE_quick   ; inline operand = 7
 >$8916  0A                         LOADL_quick   ; inline operand = 10
  $8917  D0                         INC
  $8918  2A                         STORE_quick   ; inline operand = 10
  $8919  0A                         LOADL_quick   ; inline operand = 10
  $891A  56                         LOADR_qimm   ; inline operand = 6
  $891B  C7                         UCMPLE
  $891C  D7 F1 88                   JUMPT_abs              $88F1
  $891F  09                         LOADL_quick   ; inline operand = 9
  $8920  A8 26 7F                   STORE_abs              $7F26 (cur_cell_x)
  $8923  08                         LOADL_quick   ; inline operand = 8
  $8924  A8 28 7F                   STORE_abs              $7F28 (cur_cell_y)
  $8927  07                         LOADL_quick   ; inline operand = 7
  $8928  CF                         RETURN

; ============================================================
; sub $8929   (frame_off=+0, body @ $892E)
; ============================================================
  $892E  A4 66 7A                   LOADL_abs              $7A66 (player_side)
  $8931  51                         LOADR_qimm   ; inline operand = 1
  $8932  DC                         XOR
  $8933  B3                         PUSHL
  $8934  3D                         PUSH_quick   ; inline operand = 13
  $8935  3C                         PUSH_quick   ; inline operand = 12
  $8936  E9 3B 97 06                CALL_abs_imm1          $973B (cell_side_occupied) {bytecode}, $06
  $893A  D8 44 89                   JUMPF_abs              $8944
  $893D  3D                         PUSH_quick   ; inline operand = 13
  $893E  3C                         PUSH_quick   ; inline operand = 12
  $893F  E9 B7 88 04                CALL_abs_imm1          $88B7 (unit_at_cell) {bytecode}, $04
  $8943  CF                         RETURN
 >$8944  40                         LOADL_qimm   ; inline operand = 0
  $8945  CF                         RETURN

; ============================================================
; sub $8946   (frame_off=-6, body @ $894B)
; ============================================================
  $894B  A4 26 7F                   LOADL_abs              $7F26 (cur_cell_x)
  $894E  2B                         STORE_quick   ; inline operand = 11
  $894F  A4 28 7F                   LOADL_abs              $7F28 (cur_cell_y)
  $8952  2A                         STORE_quick   ; inline operand = 10
  $8953  40                         LOADL_qimm   ; inline operand = 0
  $8954  29                         STORE_quick   ; inline operand = 9
  $8955  3E                         PUSH_quick   ; inline operand = 14
  $8956  3D                         PUSH_quick   ; inline operand = 13
  $8957  3C                         PUSH_quick   ; inline operand = 12
  $8958  E9 D8 9B 06                CALL_abs_imm1          $9BD8 (move_cursor_dir) {native}, $06
  $895C  8C FF 00                   LOADR_imm2             $00FF
  $895F  C1                         CMPNE
  $8960  D8 6E 89                   JUMPF_abs              $896E
  $8963  AA 28 7F                   PUSH_abs               $7F28 (cur_cell_y)
  $8966  AA 26 7F                   PUSH_abs               $7F26 (cur_cell_x)
  $8969  E9 29 89 04                CALL_abs_imm1          $8929 (enemy_unit_at) {bytecode}, $04
  $896D  29                         STORE_quick   ; inline operand = 9
 >$896E  0B                         LOADL_quick   ; inline operand = 11
  $896F  A8 26 7F                   STORE_abs              $7F26 (cur_cell_x)
  $8972  0A                         LOADL_quick   ; inline operand = 10
  $8973  A8 28 7F                   STORE_abs              $7F28 (cur_cell_y)
  $8976  09                         LOADL_quick   ; inline operand = 9
  $8977  CF                         RETURN

; ============================================================
; sub $8978   (frame_off=+0, body @ $897D)
; ============================================================
  $897D  0D                         LOADL_quick   ; inline operand = 13
  $897E  5E                         LOADR_qimm   ; inline operand = 14
  $897F  B5                         MULT
  $8980  1C                         LOADR_quick   ; inline operand = 12
  $8981  BB                         ADD
  $8982  8C 9C 7A                   LOADR_imm2             $7A9C (terrain_grid)
  $8985  BB                         ADD
  $8986  D3                         BYTE_DEREF
  $8987  CF                         RETURN

; ============================================================
; sub $8988   (frame_off=+0, body @ $898D)
; ============================================================
  $898D  3D                         PUSH_quick   ; inline operand = 13
  $898E  3C                         PUSH_quick   ; inline operand = 12
  $898F  E9 78 89 04                CALL_abs_imm1          $8978 (cell_terrain) {bytecode}, $04
  $8993  D2                         LSHIFT1
  $8994  8C 74 9D                   LOADR_imm2             $9D74 (tbl_terrain_move_cost)
  $8997  BB                         ADD
  $8998  B0                         DEREF
  $8999  CF                         RETURN

; ============================================================
; sub $899A   (frame_off=-6, body @ $899F)
; ============================================================
  $899F  40                         LOADL_qimm   ; inline operand = 0
  $89A0  29                         STORE_quick   ; inline operand = 9
  $89A1  40                         LOADL_qimm   ; inline operand = 0
  $89A2  2A                         STORE_quick   ; inline operand = 10
 >$89A3  40                         LOADL_qimm   ; inline operand = 0
  $89A4  2B                         STORE_quick   ; inline operand = 11
 >$89A5  A0 0B 00                   BYTE_LOADL_far         $000B
  $89A8  B3                         PUSHL
  $89A9  0A                         LOADL_quick   ; inline operand = 10
  $89AA  5E                         LOADR_qimm   ; inline operand = 14
  $89AB  B5                         MULT
  $89AC  1B                         LOADR_quick   ; inline operand = 11
  $89AD  BB                         ADD
  $89AE  8C 94 7C                   LOADR_imm2             $7C94 (cell_owner_grid)
  $89B1  BB                         ADD
  $89B2  D3                         BYTE_DEREF
  $89B3  B4                         POPR
  $89B4  C0                         CMPEQ
  $89B5  D8 D3 89                   JUMPF_abs              $89D3
  $89B8  3A                         PUSH_quick   ; inline operand = 10
  $89B9  3B                         PUSH_quick   ; inline operand = 11
  $89BA  E9 2F 98 04                CALL_abs_imm1          $982F (cell_free) {bytecode}, $04
  $89BE  D8 D3 89                   JUMPF_abs              $89D3
  $89C1  0D                         LOADL_quick   ; inline operand = 13
  $89C2  D8 D0 89                   JUMPF_abs              $89D0
  $89C5  3A                         PUSH_quick   ; inline operand = 10
  $89C6  3B                         PUSH_quick   ; inline operand = 11
  $89C7  E9 78 89 04                CALL_abs_imm1          $8978 (cell_terrain) {bytecode}, $04
  $89CB  58                         LOADR_qimm   ; inline operand = 8
  $89CC  C1                         CMPNE
  $89CD  D7 D3 89                   JUMPT_abs              $89D3
 >$89D0  09                         LOADL_quick   ; inline operand = 9
  $89D1  D0                         INC
  $89D2  29                         STORE_quick   ; inline operand = 9
 >$89D3  0B                         LOADL_quick   ; inline operand = 11
  $89D4  D0                         INC
  $89D5  2B                         STORE_quick   ; inline operand = 11
  $89D6  0B                         LOADL_quick   ; inline operand = 11
  $89D7  5E                         LOADR_qimm   ; inline operand = 14
  $89D8  C6                         UCMPLT
  $89D9  D7 A5 89                   JUMPT_abs              $89A5
  $89DC  0A                         LOADL_quick   ; inline operand = 10
  $89DD  D0                         INC
  $89DE  2A                         STORE_quick   ; inline operand = 10
  $89DF  0A                         LOADL_quick   ; inline operand = 10
  $89E0  5C                         LOADR_qimm   ; inline operand = 12
  $89E1  C6                         UCMPLT
  $89E2  D7 A3 89                   JUMPT_abs              $89A3
  $89E5  09                         LOADL_quick   ; inline operand = 9
  $89E6  CF                         RETURN

; ============================================================
; sub $89E7   (frame_off=-6, body @ $89EC)
; ============================================================
  $89EC  40                         LOADL_qimm   ; inline operand = 0
  $89ED  2B                         STORE_quick   ; inline operand = 11
 >$89EE  66                         PUSH_qimm   ; inline operand = 6
  $89EF  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $89F3  2A                         STORE_quick   ; inline operand = 10
  $89F4  66                         PUSH_qimm   ; inline operand = 6
  $89F5  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $89F9  29                         STORE_quick   ; inline operand = 9
  $89FA  09                         LOADL_quick   ; inline operand = 9
  $89FB  D2                         LSHIFT1
  $89FC  8C FE 7E                   LOADR_imm2             $7EFE (dir_order)
  $89FF  BB                         ADD
  $8A00  B3                         PUSHL
  $8A01  0A                         LOADL_quick   ; inline operand = 10
  $8A02  D2                         LSHIFT1
  $8A03  8C FE 7E                   LOADR_imm2             $7EFE (dir_order)
  $8A06  BB                         ADD
  $8A07  B3                         PUSHL
  $8A08  E9 97 E3 04                CALL_abs_imm1          $E397 (swap_bytes) {bytecode}, $04
  $8A0C  0B                         LOADL_quick   ; inline operand = 11
  $8A0D  D0                         INC
  $8A0E  2B                         STORE_quick   ; inline operand = 11
  $8A0F  0B                         LOADL_quick   ; inline operand = 11
  $8A10  56                         LOADR_qimm   ; inline operand = 6
  $8A11  C6                         UCMPLT
  $8A12  D7 EE 89                   JUMPT_abs              $89EE
  $8A15  CF                         RETURN

; ============================================================
; sub $8A16   (frame_off=+0, body @ $8A1B)
; ============================================================
  $8A1B  0C                         LOADL_quick   ; inline operand = 12
  $8A1C  1D                         LOADR_quick   ; inline operand = 13
  $8A1D  BB                         ADD
  $8A1E  77                         ADD_qimm   ; inline operand = 7
  $8A1F  D3                         BYTE_DEREF
  $8A20  CF                         RETURN

; ============================================================
; sub $8A21   (frame_off=-2, body @ $8A26)
; ============================================================
  $8A26  3D                         PUSH_quick   ; inline operand = 13
  $8A27  0C                         LOADL_quick   ; inline operand = 12
  $8A28  76                         ADD_qimm   ; inline operand = 6
  $8A29  D3                         BYTE_DEREF
  $8A2A  B3                         PUSHL
  $8A2B  0C                         LOADL_quick   ; inline operand = 12
  $8A2C  75                         ADD_qimm   ; inline operand = 5
  $8A2D  D3                         BYTE_DEREF
  $8A2E  B3                         PUSHL
  $8A2F  E9 D8 9B 06                CALL_abs_imm1          $9BD8 (move_cursor_dir) {native}, $06
  $8A33  2B                         STORE_quick   ; inline operand = 11
  $8A34  0B                         LOADL_quick   ; inline operand = 11
  $8A35  D9 02 00 10 00 42 8A FF 00 5E 8A 81 ... SWITCH_noncontig       count=2   ; .table 2 (key,target) + default (noncontiguous); SWITCH 16=>$8A42 255=>$8A5E default=>$8A81
 >$8A42  62                         PUSH_qimm   ; inline operand = 2
  $8A43  AA 28 7F                   PUSH_abs               $7F28 (cur_cell_y)
  $8A46  AA 26 7F                   PUSH_abs               $7F26 (cur_cell_x)
  $8A49  E9 3B 97 06                CALL_abs_imm1          $973B (cell_side_occupied) {bytecode}, $06
  $8A4D  D8 52 8A                   JUMPF_abs              $8A52
  $8A50  40                         LOADL_qimm   ; inline operand = 0
  $8A51  CF                         RETURN
 >$8A52  3C                         PUSH_quick   ; inline operand = 12
  $8A53  E9 9C 90 02                CALL_abs_imm1          $909C (flash_unit) {bytecode}, $02
  $8A57  3C                         PUSH_quick   ; inline operand = 12
  $8A58  E9 98 86 02                CALL_abs_imm1          $8698 (move_unit_cursor) {bytecode}, $02
  $8A5C  41                         LOADL_qimm   ; inline operand = 1
  $8A5D  CF                         RETURN
 >$8A5E  3C                         PUSH_quick   ; inline operand = 12
  $8A5F  E9 9C 90 02                CALL_abs_imm1          $909C (flash_unit) {bytecode}, $02
  $8A63  3C                         PUSH_quick   ; inline operand = 12
  $8A64  E9 41 93 02                CALL_abs_imm1          $9341 (erase_unit) {bytecode}, $02
  $8A68  8E 80 00                   PUSH_imm2              $0080
  $8A6B  0C                         LOADL_quick   ; inline operand = 12
  $8A6C  72                         ADD_qimm   ; inline operand = 2
  $8A6D  B4                         POPR
  $8A6E  B3                         PUSHL
  $8A6F  D3                         BYTE_DEREF
  $8A70  DB                         OR
  $8A71  D4                         BYTE_POPSTORE
  $8A72  8E EF 00                   PUSH_imm2              $00EF
  $8A75  0C                         LOADL_quick   ; inline operand = 12
  $8A76  72                         ADD_qimm   ; inline operand = 2
  $8A77  B4                         POPR
  $8A78  B3                         PUSHL
  $8A79  D3                         BYTE_DEREF
  $8A7A  DA                         AND
  $8A7B  D4                         BYTE_POPSTORE
  $8A7C  AC 53 93                   CALL_abs               $9353 (draw_battle_status) {bytecode}
  $8A7F  41                         LOADL_qimm   ; inline operand = 1
  $8A80  CF                         RETURN
 >$8A81  40                         LOADL_qimm   ; inline operand = 0
  $8A82  CF                         RETURN

; ============================================================
; sub $8A83   (frame_off=-10, body @ $8A88)
; ============================================================
  $8A88  40                         LOADL_qimm   ; inline operand = 0
  $8A89  27                         STORE_quick   ; inline operand = 7
  $8A8A  3D                         PUSH_quick   ; inline operand = 13
  $8A8B  3C                         PUSH_quick   ; inline operand = 12
  $8A8C  E9 78 89 04                CALL_abs_imm1          $8978 (cell_terrain) {bytecode}, $04
  $8A90  8B 10                      BYTE_LOADR_imm1        +16
  $8A92  C0                         CMPEQ
  $8A93  D8 01 8B                   JUMPF_abs              $8B01
  $8A96  3D                         PUSH_quick   ; inline operand = 13
  $8A97  3C                         PUSH_quick   ; inline operand = 12
  $8A98  E9 B7 88 04                CALL_abs_imm1          $88B7 (unit_at_cell) {bytecode}, $04
  $8A9C  28                         STORE_quick   ; inline operand = 8
  $8A9D  D8 01 8B                   JUMPF_abs              $8B01
  $8AA0  62                         PUSH_qimm   ; inline operand = 2
  $8AA1  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $8AA5  B3                         PUSHL
  $8AA6  38                         PUSH_quick   ; inline operand = 8
  $8AA7  E9 AE 95 02                CALL_abs_imm1          $95AE (officer_charged) {bytecode}, $02
  $8AAB  D8 B2 8A                   JUMPF_abs              $8AB2
  $8AAE  40                         LOADL_qimm   ; inline operand = 0
  $8AAF  D6 B3 8A                   JUMP_abs               $8AB3
 >$8AB2  41                         LOADL_qimm   ; inline operand = 1
 >$8AB3  B4                         POPR
  $8AB4  BB                         ADD
 >$8AB5  2A                         STORE_quick   ; inline operand = 10
 >$8AB6  0A                         LOADL_quick   ; inline operand = 10
  $8AB7  50                         LOADR_qimm   ; inline operand = 0
  $8AB8  C8                         UCMPGT
  $8AB9  D8 01 8B                   JUMPF_abs              $8B01
  $8ABC  0A                         LOADL_quick   ; inline operand = 10
  $8ABD  D1                         DEC
  $8ABE  2A                         STORE_quick   ; inline operand = 10
  $8ABF  8D 22                      BYTE_PUSH_imm1         +34
  $8AC1  E9 97 DC 02                CALL_abs_imm1          $DC97 (roll_percent) {bytecode}, $02
  $8AC5  D8 CC 8A                   JUMPF_abs              $8ACC
  $8AC8  42                         LOADL_qimm   ; inline operand = 2
  $8AC9  D6 CD 8A                   JUMP_abs               $8ACD
 >$8ACC  43                         LOADL_qimm   ; inline operand = 3
 >$8ACD  2B                         STORE_quick   ; inline operand = 11
  $8ACE  40                         LOADL_qimm   ; inline operand = 0
  $8ACF  29                         STORE_quick   ; inline operand = 9
 >$8AD0  3B                         PUSH_quick   ; inline operand = 11
  $8AD1  38                         PUSH_quick   ; inline operand = 8
  $8AD2  E9 21 8A 04                CALL_abs_imm1          $8A21 (ai_try_move_attack) {bytecode}, $04
  $8AD6  D8 E7 8A                   JUMPF_abs              $8AE7
  $8AD9  41                         LOADL_qimm   ; inline operand = 1
  $8ADA  27                         STORE_quick   ; inline operand = 7
  $8ADB  38                         PUSH_quick   ; inline operand = 8
  $8ADC  E9 57 97 02                CALL_abs_imm1          $9757 (officer_routed) {bytecode}, $02
  $8AE0  D7 B6 8A                   JUMPT_abs              $8AB6
  $8AE3  40                         LOADL_qimm   ; inline operand = 0
  $8AE4  D6 B5 8A                   JUMP_abs               $8AB5
 >$8AE7  0B                         LOADL_quick   ; inline operand = 11
  $8AE8  52                         LOADR_qimm   ; inline operand = 2
  $8AE9  C0                         CMPEQ
  $8AEA  D8 F2 8A                   JUMPF_abs              $8AF2
  $8AED  0B                         LOADL_quick   ; inline operand = 11
  $8AEE  D0                         INC
  $8AEF  D6 F4 8A                   JUMP_abs               $8AF4
 >$8AF2  0B                         LOADL_quick   ; inline operand = 11
  $8AF3  D1                         DEC
 >$8AF4  2B                         STORE_quick   ; inline operand = 11
  $8AF5  09                         LOADL_quick   ; inline operand = 9
  $8AF6  D0                         INC
  $8AF7  29                         STORE_quick   ; inline operand = 9
  $8AF8  09                         LOADL_quick   ; inline operand = 9
  $8AF9  52                         LOADR_qimm   ; inline operand = 2
  $8AFA  C6                         UCMPLT
  $8AFB  D7 D0 8A                   JUMPT_abs              $8AD0
  $8AFE  D6 B6 8A                   JUMP_abs               $8AB6
 >$8B01  07                         LOADL_quick   ; inline operand = 7
  $8B02  D8 24 8B                   JUMPF_abs              $8B24
  $8B05  AC 24 90                   CALL_abs               $9024 (draw_action_prompt) {bytecode}
  $8B08  08                         LOADL_quick   ; inline operand = 8
  $8B09  B0                         DEREF
  $8B0A  B3                         PUSHL
  $8B0B  62                         PUSH_qimm   ; inline operand = 2
  $8B0C  A4 94 7A                   LOADL_abs              $7A94 (msg_win_y)
  $8B0F  D0                         INC
  $8B10  B3                         PUSHL
  $8B11  A4 96 7A                   LOADL_abs              $7A96 (msg_win_x)
  $8B14  D0                         INC
  $8B15  B3                         PUSHL
  $8B16  E9 0A D5 08                CALL_abs_imm1          $D50A (draw_char_tiles) {bytecode}, $08
  $8B1A  8E CC 9D                   PUSH_imm2              $9DCC (msg_c2was_sweptdownriver)
  $8B1D  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
  $8B21  AC 66 8F                   CALL_abs               $8F66 (draw_prompt_2x) {bytecode}
 >$8B24  07                         LOADL_quick   ; inline operand = 7
  $8B25  CF                         RETURN

; ============================================================
; sub $8B26   (frame_off=-4, body @ $8B2B)
; ============================================================
  $8B2B  AC FC 93                   CALL_abs               $93FC (hide_command_box) {bytecode}
  $8B2E  AC 21 94                   CALL_abs               $9421 (hide_message_box) {bytecode}
  $8B31  4C                         LOADL_qimm   ; inline operand = 12
  $8B32  2A                         STORE_quick   ; inline operand = 10
 >$8B33  0A                         LOADL_quick   ; inline operand = 10
  $8B34  D1                         DEC
  $8B35  2A                         STORE_quick   ; inline operand = 10
  $8B36  4E                         LOADL_qimm   ; inline operand = 14
  $8B37  2B                         STORE_quick   ; inline operand = 11
 >$8B38  0B                         LOADL_quick   ; inline operand = 11
  $8B39  D1                         DEC
  $8B3A  2B                         STORE_quick   ; inline operand = 11
  $8B3B  3A                         PUSH_quick   ; inline operand = 10
  $8B3C  3B                         PUSH_quick   ; inline operand = 11
  $8B3D  E9 83 8A 04                CALL_abs_imm1          $8A83 (ai_officer_act) {bytecode}, $04
  $8B41  D8 52 8B                   JUMPF_abs              $8B52
  $8B44  AC 63 97                   CALL_abs               $9763 (check_leader_routed) {bytecode}
  $8B47  D7 50 8B                   JUMPT_abs              $8B50
  $8B4A  AC 92 97                   CALL_abs               $9792 (check_side_empty) {bytecode}
  $8B4D  D8 52 8B                   JUMPF_abs              $8B52
 >$8B50  41                         LOADL_qimm   ; inline operand = 1
  $8B51  CF                         RETURN
 >$8B52  0B                         LOADL_quick   ; inline operand = 11
  $8B53  50                         LOADR_qimm   ; inline operand = 0
  $8B54  C8                         UCMPGT
  $8B55  D7 38 8B                   JUMPT_abs              $8B38
  $8B58  0A                         LOADL_quick   ; inline operand = 10
  $8B59  50                         LOADR_qimm   ; inline operand = 0
  $8B5A  C8                         UCMPGT
  $8B5B  D7 33 8B                   JUMPT_abs              $8B33
  $8B5E  40                         LOADL_qimm   ; inline operand = 0
  $8B5F  CF                         RETURN

; ============================================================
; sub $8B60   (frame_off=-2, body @ $8B65)
; ============================================================
  $8B65  A4 68 7A                   LOADL_abs              $7A68 (side0_officer)
  $8B68  75                         ADD_qimm   ; inline operand = 5
  $8B69  B0                         DEREF
  $8B6A  D7 71 8B                   JUMPT_abs              $8B71
  $8B6D  41                         LOADL_qimm   ; inline operand = 1
  $8B6E  D6 7A 8B                   JUMP_abs               $8B7A
 >$8B71  A4 6A 7A                   LOADL_abs              $7A6A (side1_officer)
  $8B74  75                         ADD_qimm   ; inline operand = 5
  $8B75  B0                         DEREF
  $8B76  D7 7D 8B                   JUMPT_abs              $8B7D
  $8B79  40                         LOADL_qimm   ; inline operand = 0
 >$8B7A  A9 DC 77                   BYTE_STORE_abs         $77DC (battle_winner)
 >$8B7D  A5 DC 77                   BYTE_LOADL_abs         $77DC (battle_winner)
  $8B80  8C FF 00                   LOADR_imm2             $00FF
  $8B83  C1                         CMPNE
  $8B84  D8 8D 8B                   JUMPF_abs              $8B8D
  $8B87  40                         LOADL_qimm   ; inline operand = 0
  $8B88  A9 DD 77                   BYTE_STORE_abs         $77DD (battle_result)
  $8B8B  41                         LOADL_qimm   ; inline operand = 1
  $8B8C  CF                         RETURN
 >$8B8D  40                         LOADL_qimm   ; inline operand = 0
  $8B8E  2B                         STORE_quick   ; inline operand = 11
 >$8B8F  61                         PUSH_qimm   ; inline operand = 1
  $8B90  3B                         PUSH_quick   ; inline operand = 11
  $8B91  8E 95 AC                   PUSH_imm2              $AC95
  $8B94  8E F0 00                   PUSH_imm2              $00F0
  $8B97  62                         PUSH_qimm   ; inline operand = 2
  $8B98  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
  $8B9C  B3                         PUSHL
  $8B9D  E9 26 87 02                CALL_abs_imm1          $8726 (troops_to_units) {bytecode}, $02
  $8BA1  B3                         PUSHL
  $8BA2  3B                         PUSH_quick   ; inline operand = 11
  $8BA3  E9 4F DD 02                CALL_abs_imm1          $DD4F (list77df_elem) {bytecode}, $02
  $8BA7  75                         ADD_qimm   ; inline operand = 5
  $8BA8  B3                         PUSHL
  $8BA9  E9 75 E1 04                CALL_abs_imm1          $E175 (sub_word_saturating) {bytecode}, $04
  $8BAD  0B                         LOADL_quick   ; inline operand = 11
  $8BAE  D0                         INC
  $8BAF  2B                         STORE_quick   ; inline operand = 11
  $8BB0  0B                         LOADL_quick   ; inline operand = 11
  $8BB1  52                         LOADR_qimm   ; inline operand = 2
  $8BB2  C6                         UCMPLT
  $8BB3  D7 8F 8B                   JUMPT_abs              $8B8F
  $8BB6  40                         LOADL_qimm   ; inline operand = 0
  $8BB7  CF                         RETURN

; ============================================================
; sub $8BB8   (frame_off=-10, body @ $8BBD)
; ============================================================
  $8BBD  A4 1E 7F                   LOADL_abs              $7F1E (ai_action)
  $8BC0  53                         LOADR_qimm   ; inline operand = 3
  $8BC1  BD                         LSHIFT
  $8BC2  8C E8 9D                   LOADR_imm2             $9DE8
  $8BC5  BB                         ADD
  $8BC6  D6 61 8C                   JUMP_abs               $8C61
 >$8BC9  40                         LOADL_qimm   ; inline operand = 0
  $8BCA  2A                         STORE_quick   ; inline operand = 10
  $8BCB  40                         LOADL_qimm   ; inline operand = 0
  $8BCC  28                         STORE_quick   ; inline operand = 8
  $8BCD  0B                         LOADL_quick   ; inline operand = 11
  $8BCE  B0                         DEREF
  $8BCF  B3                         PUSHL
  $8BD0  3D                         PUSH_quick   ; inline operand = 13
  $8BD1  3C                         PUSH_quick   ; inline operand = 12
  $8BD2  E9 D8 9B 06                CALL_abs_imm1          $9BD8 (move_cursor_dir) {native}, $06
  $8BD6  29                         STORE_quick   ; inline operand = 9
  $8BD7  62                         PUSH_qimm   ; inline operand = 2
  $8BD8  AA 28 7F                   PUSH_abs               $7F28 (cur_cell_y)
  $8BDB  AA 26 7F                   PUSH_abs               $7F26 (cur_cell_x)
  $8BDE  E9 3B 97 06                CALL_abs_imm1          $973B (cell_side_occupied) {bytecode}, $06
  $8BE2  D8 03 8C                   JUMPF_abs              $8C03
  $8BE5  AA 28 7F                   PUSH_abs               $7F28 (cur_cell_y)
  $8BE8  AA 26 7F                   PUSH_abs               $7F26 (cur_cell_x)
  $8BEB  E9 B7 88 04                CALL_abs_imm1          $88B7 (unit_at_cell) {bytecode}, $04
  $8BEF  B0                         DEREF
  $8BF0  27                         STORE_quick   ; inline operand = 7
  $8BF1  62                         PUSH_qimm   ; inline operand = 2
  $8BF2  37                         PUSH_quick   ; inline operand = 7
  $8BF3  E9 16 8A 04                CALL_abs_imm1          $8A16 (officer_stat) {bytecode}, $04
  $8BF7  B3                         PUSHL
  $8BF8  61                         PUSH_qimm   ; inline operand = 1
  $8BF9  37                         PUSH_quick   ; inline operand = 7
  $8BFA  E9 16 8A 04                CALL_abs_imm1          $8A16 (officer_stat) {bytecode}, $04
  $8BFE  B4                         POPR
  $8BFF  BB                         ADD
  $8C00  5A                         LOADR_qimm   ; inline operand = 10
  $8C01  B8                         UDIV
  $8C02  28                         STORE_quick   ; inline operand = 8
 >$8C03  09                         LOADL_quick   ; inline operand = 9
  $8C04  D9 06 00 08 00 21 8C 09 00 21 8C 0A ... SWITCH_noncontig       count=6   ; .table 6 (key,target) + default (noncontiguous); SWITCH 8=>$8C21 9=>$8C21 10=>$8C21 15=>$8C21 16=>$8C21 255=>$8C36 default=>$8C29
 >$8C21  09                         LOADL_quick   ; inline operand = 9
  $8C22  D2                         LSHIFT1
  $8C23  8C 28 9E                   LOADR_imm2             $9E28
  $8C26  BB                         ADD
  $8C27  B0                         DEREF
  $8C28  2A                         STORE_quick   ; inline operand = 10
 >$8C29  AC 10 D1                   CALL_abs               $D110 (get_scenario) {bytecode}
  $8C2C  D2                         LSHIFT1
  $8C2D  8C 4E 9E                   LOADR_imm2             $9E4E (tbl_scenario_battle)
  $8C30  BB                         ADD
  $8C31  B0                         DEREF
  $8C32  CD                         SWAP
  $8C33  0A                         LOADL_quick   ; inline operand = 10
  $8C34  BB                         ADD
  $8C35  2A                         STORE_quick   ; inline operand = 10
 >$8C36  0A                         LOADL_quick   ; inline operand = 10
  $8C37  18                         LOADR_quick   ; inline operand = 8
  $8C38  BC                         SUB
  $8C39  B3                         PUSHL
  $8C3A  E9 97 DC 02                CALL_abs_imm1          $DC97 (roll_percent) {bytecode}, $02
  $8C3E  D8 5F 8C                   JUMPF_abs              $8C5F
  $8C41  8D 40                      BYTE_PUSH_imm1         +64
  $8C43  A4 28 7F                   LOADL_abs              $7F28 (cur_cell_y)
  $8C46  5E                         LOADR_qimm   ; inline operand = 14
  $8C47  B5                         MULT
  $8C48  A6 26 7F                   LOADR_abs              $7F26 (cur_cell_x)
  $8C4B  BB                         ADD
  $8C4C  8C EC 7B                   LOADR_imm2             $7BEC (cell_flags)
  $8C4F  BB                         ADD
  $8C50  B4                         POPR
  $8C51  B3                         PUSHL
  $8C52  D3                         BYTE_DEREF
  $8C53  DB                         OR
  $8C54  D4                         BYTE_POPSTORE
  $8C55  AA 28 7F                   PUSH_abs               $7F28 (cur_cell_y)
  $8C58  AA 26 7F                   PUSH_abs               $7F26 (cur_cell_x)
  $8C5B  E9 5E 91 04                CALL_abs_imm1          $915E (refresh_cell) {bytecode}, $04
 >$8C5F  0B                         LOADL_quick   ; inline operand = 11
  $8C60  72                         ADD_qimm   ; inline operand = 2
 >$8C61  2B                         STORE_quick   ; inline operand = 11
  $8C62  0B                         LOADL_quick   ; inline operand = 11
  $8C63  B0                         DEREF
  $8C64  D7 C9 8B                   JUMPT_abs              $8BC9
  $8C67  CF                         RETURN

; ============================================================
; sub $8C68   (frame_off=-4, body @ $8C6D)
; ============================================================
  $8C6D  40                         LOADL_qimm   ; inline operand = 0
  $8C6E  2B                         STORE_quick   ; inline operand = 11
  $8C6F  3D                         PUSH_quick   ; inline operand = 13
  $8C70  3C                         PUSH_quick   ; inline operand = 12
  $8C71  E9 78 89 04                CALL_abs_imm1          $8978 (cell_terrain) {bytecode}, $04
  $8C75  2A                         STORE_quick   ; inline operand = 10
  $8C76  0A                         LOADL_quick   ; inline operand = 10
  $8C77  D5 F8 FF 09 00 90 8C 9A 8C 9A 8C 9A ... SWITCH_contig          limit=9   ; .table 9 word targets (contiguous); SWITCH 8=>$8C9A 9=>$8C9A 10=>$8C9A 11=>$8C90 12=>$8C90 13=>$8C90 14=>$8C90 15=>$8C9A 16=>$8C9A default=>$8C90
 >$8C90  AC 10 D1                   CALL_abs               $D110 (get_scenario) {bytecode}
  $8C93  D2                         LSHIFT1
  $8C94  8C 7C 9E                   LOADR_imm2             $9E7C (tbl_scenario_battle2)
  $8C97  BB                         ADD
  $8C98  B0                         DEREF
  $8C99  2B                         STORE_quick   ; inline operand = 11
 >$8C9A  0A                         LOADL_quick   ; inline operand = 10
  $8C9B  D2                         LSHIFT1
  $8C9C  8C 56 9E                   LOADR_imm2             $9E56
  $8C9F  BB                         ADD
  $8CA0  B0                         DEREF
  $8CA1  B3                         PUSHL
  $8CA2  0D                         LOADL_quick   ; inline operand = 13
  $8CA3  5E                         LOADR_qimm   ; inline operand = 14
  $8CA4  B5                         MULT
  $8CA5  1C                         LOADR_quick   ; inline operand = 12
  $8CA6  BB                         ADD
  $8CA7  8C 44 7B                   LOADR_imm2             $7B44 (cell_flags2)
  $8CAA  BB                         ADD
  $8CAB  D3                         BYTE_DEREF
  $8CAC  8B 1F                      BYTE_LOADR_imm1        +31
  $8CAE  DA                         AND
  $8CAF  55                         LOADR_qimm   ; inline operand = 5
  $8CB0  B5                         MULT
  $8CB1  B4                         POPR
  $8CB2  BB                         ADD
  $8CB3  CD                         SWAP
  $8CB4  0B                         LOADL_quick   ; inline operand = 11
  $8CB5  BB                         ADD
  $8CB6  2B                         STORE_quick   ; inline operand = 11
  $8CB7  3B                         PUSH_quick   ; inline operand = 11
  $8CB8  E9 97 DC 02                CALL_abs_imm1          $DC97 (roll_percent) {bytecode}, $02
  $8CBC  D8 C7 8C                   JUMPF_abs              $8CC7
  $8CBF  3D                         PUSH_quick   ; inline operand = 13
  $8CC0  3C                         PUSH_quick   ; inline operand = 12
  $8CC1  E9 93 85 04                CALL_abs_imm1          $8593 (clear_cell_marks) {bytecode}, $04
  $8CC5  41                         LOADL_qimm   ; inline operand = 1
  $8CC6  CF                         RETURN
 >$8CC7  40                         LOADL_qimm   ; inline operand = 0
  $8CC8  CF                         RETURN

; ============================================================
; sub $8CC9   (frame_off=-5, body @ $8CCE)
; ============================================================
  $8CCE  AC FC 93                   CALL_abs               $93FC (hide_command_box) {bytecode}
  $8CD1  AC 21 94                   CALL_abs               $9421 (hide_message_box) {bytecode}
  $8CD4  40                         LOADL_qimm   ; inline operand = 0
  $8CD5  2A                         STORE_quick   ; inline operand = 10
 >$8CD6  40                         LOADL_qimm   ; inline operand = 0
  $8CD7  2B                         STORE_quick   ; inline operand = 11
 >$8CD8  3A                         PUSH_quick   ; inline operand = 10
  $8CD9  3B                         PUSH_quick   ; inline operand = 11
  $8CDA  E9 28 97 04                CALL_abs_imm1          $9728 (cell_targeted) {bytecode}, $04
  $8CDE  D8 16 8D                   JUMPF_abs              $8D16
  $8CE1  0A                         LOADL_quick   ; inline operand = 10
  $8CE2  5E                         LOADR_qimm   ; inline operand = 14
  $8CE3  B5                         MULT
  $8CE4  1B                         LOADR_quick   ; inline operand = 11
  $8CE5  BB                         ADD
  $8CE6  8C 44 7B                   LOADR_imm2             $7B44 (cell_flags2)
  $8CE9  BB                         ADD
  $8CEA  D3                         BYTE_DEREF
  $8CEB  8B 1F                      BYTE_LOADR_imm1        +31
  $8CED  DA                         AND
  $8CEE  A2 FB FF                   BYTE_STORE_far         $FFFB
  $8CF1  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $8CF4  51                         LOADR_qimm   ; inline operand = 1
  $8CF5  C8                         UCMPGT
  $8CF6  D8 02 8D                   JUMPF_abs              $8D02
  $8CF9  3A                         PUSH_quick   ; inline operand = 10
  $8CFA  3B                         PUSH_quick   ; inline operand = 11
  $8CFB  E9 68 8C 04                CALL_abs_imm1          $8C68 (ignite_cell) {bytecode}, $04
  $8CFF  D7 16 8D                   JUMPT_abs              $8D16
 >$8D02  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $8D05  D8 16 8D                   JUMPF_abs              $8D16
  $8D08  A4 1E 7F                   LOADL_abs              $7F1E (ai_action)
  $8D0B  58                         LOADR_qimm   ; inline operand = 8
  $8D0C  C6                         UCMPLT
  $8D0D  D8 16 8D                   JUMPF_abs              $8D16
  $8D10  3A                         PUSH_quick   ; inline operand = 10
  $8D11  3B                         PUSH_quick   ; inline operand = 11
  $8D12  E9 B8 8B 04                CALL_abs_imm1          $8BB8 (spread_fire_from) {bytecode}, $04
 >$8D16  0B                         LOADL_quick   ; inline operand = 11
  $8D17  D0                         INC
  $8D18  2B                         STORE_quick   ; inline operand = 11
  $8D19  0B                         LOADL_quick   ; inline operand = 11
  $8D1A  5E                         LOADR_qimm   ; inline operand = 14
  $8D1B  C6                         UCMPLT
  $8D1C  D7 D8 8C                   JUMPT_abs              $8CD8
  $8D1F  0A                         LOADL_quick   ; inline operand = 10
  $8D20  D0                         INC
  $8D21  2A                         STORE_quick   ; inline operand = 10
  $8D22  0A                         LOADL_quick   ; inline operand = 10
  $8D23  5C                         LOADR_qimm   ; inline operand = 12
  $8D24  C6                         UCMPLT
  $8D25  D7 D6 8C                   JUMPT_abs              $8CD6
  $8D28  CF                         RETURN

; ============================================================
; sub $8D29   (frame_off=-8, body @ $8D2E)
; ============================================================
  $8D2E  40                         LOADL_qimm   ; inline operand = 0
  $8D2F  2A                         STORE_quick   ; inline operand = 10
 >$8D30  40                         LOADL_qimm   ; inline operand = 0
  $8D31  2B                         STORE_quick   ; inline operand = 11
 >$8D32  3A                         PUSH_quick   ; inline operand = 10
  $8D33  3B                         PUSH_quick   ; inline operand = 11
  $8D34  E9 28 97 04                CALL_abs_imm1          $9728 (cell_targeted) {bytecode}, $04
  $8D38  D8 A3 8D                   JUMPF_abs              $8DA3
  $8D3B  0A                         LOADL_quick   ; inline operand = 10
  $8D3C  5E                         LOADR_qimm   ; inline operand = 14
  $8D3D  B5                         MULT
  $8D3E  1B                         LOADR_quick   ; inline operand = 11
  $8D3F  BB                         ADD
  $8D40  8C 44 7B                   LOADR_imm2             $7B44 (cell_flags2)
  $8D43  BB                         ADD
  $8D44  B3                         PUSHL
  $8D45  D3                         BYTE_DEREF
  $8D46  D0                         INC
  $8D47  D4                         BYTE_POPSTORE
  $8D48  3A                         PUSH_quick   ; inline operand = 10
  $8D49  3B                         PUSH_quick   ; inline operand = 11
  $8D4A  E9 B7 88 04                CALL_abs_imm1          $88B7 (unit_at_cell) {bytecode}, $04
  $8D4E  29                         STORE_quick   ; inline operand = 9
  $8D4F  D8 A3 8D                   JUMPF_abs              $8DA3
  $8D52  09                         LOADL_quick   ; inline operand = 9
  $8D53  72                         ADD_qimm   ; inline operand = 2
  $8D54  D3                         BYTE_DEREF
  $8D55  52                         LOADR_qimm   ; inline operand = 2
  $8D56  DA                         AND
  $8D57  D8 A3 8D                   JUMPF_abs              $8DA3
  $8D5A  09                         LOADL_quick   ; inline operand = 9
  $8D5B  B0                         DEREF
  $8D5C  28                         STORE_quick   ; inline operand = 8
  $8D5D  8D 14                      BYTE_PUSH_imm1         +20
  $8D5F  08                         LOADL_quick   ; inline operand = 8
  $8D60  75                         ADD_qimm   ; inline operand = 5
  $8D61  B3                         PUSHL
  $8D62  E9 42 E2 04                CALL_abs_imm1          $E242 (sub_byte_saturating) {bytecode}, $04
  $8D66  08                         LOADL_quick   ; inline operand = 8
  $8D67  8F 10                      BYTE_ADD_imm1          +16
  $8D69  B3                         PUSHL
  $8D6A  8D 64                      BYTE_PUSH_imm1         +100
  $8D6C  8D 3C                      BYTE_PUSH_imm1         +60
  $8D6E  08                         LOADL_quick   ; inline operand = 8
  $8D6F  8F 10                      BYTE_ADD_imm1          +16
  $8D71  D3                         BYTE_DEREF
  $8D72  B3                         PUSHL
  $8D73  E9 3F E1 06                CALL_abs_imm1          $E13F (muldiv) {bytecode}, $06
  $8D77  D4                         BYTE_POPSTORE
  $8D78  39                         PUSH_quick   ; inline operand = 9
  $8D79  E9 B9 95 02                CALL_abs_imm1          $95B9 (officer_captured) {bytecode}, $02
  $8D7D  D8 9D 8D                   JUMPF_abs              $8D9D
  $8D80  8D 32                      BYTE_PUSH_imm1         +50
  $8D82  E9 97 DC 02                CALL_abs_imm1          $DC97 (roll_percent) {bytecode}, $02
  $8D86  D8 9D 8D                   JUMPF_abs              $8D9D
  $8D89  38                         PUSH_quick   ; inline operand = 8
  $8D8A  39                         PUSH_quick   ; inline operand = 9
  $8D8B  E9 DB 85 04                CALL_abs_imm1          $85DB (capture_defeated) {bytecode}, $04
  $8D8F  AC 63 97                   CALL_abs               $9763 (check_leader_routed) {bytecode}
  $8D92  D7 9B 8D                   JUMPT_abs              $8D9B
  $8D95  AC 92 97                   CALL_abs               $9792 (check_side_empty) {bytecode}
  $8D98  D8 A3 8D                   JUMPF_abs              $8DA3
 >$8D9B  41                         LOADL_qimm   ; inline operand = 1
  $8D9C  CF                         RETURN
 >$8D9D  60                         PUSH_qimm   ; inline operand = 0
  $8D9E  39                         PUSH_quick   ; inline operand = 9
  $8D9F  E9 07 92 04                CALL_abs_imm1          $9207 (draw_unit) {bytecode}, $04
 >$8DA3  0B                         LOADL_quick   ; inline operand = 11
  $8DA4  D0                         INC
  $8DA5  2B                         STORE_quick   ; inline operand = 11
  $8DA6  0B                         LOADL_quick   ; inline operand = 11
  $8DA7  5E                         LOADR_qimm   ; inline operand = 14
  $8DA8  C6                         UCMPLT
  $8DA9  D7 32 8D                   JUMPT_abs              $8D32
  $8DAC  0A                         LOADL_quick   ; inline operand = 10
  $8DAD  D0                         INC
  $8DAE  2A                         STORE_quick   ; inline operand = 10
  $8DAF  0A                         LOADL_quick   ; inline operand = 10
  $8DB0  5C                         LOADR_qimm   ; inline operand = 12
  $8DB1  C6                         UCMPLT
  $8DB2  D7 30 8D                   JUMPT_abs              $8D30
  $8DB5  40                         LOADL_qimm   ; inline operand = 0
  $8DB6  CF                         RETURN

; ============================================================
; sub $8DB7   (frame_off=-4, body @ $8DBC)
; ============================================================
  $8DBC  40                         LOADL_qimm   ; inline operand = 0
  $8DBD  2A                         STORE_quick   ; inline operand = 10
 >$8DBE  40                         LOADL_qimm   ; inline operand = 0
  $8DBF  2B                         STORE_quick   ; inline operand = 11
 >$8DC0  3A                         PUSH_quick   ; inline operand = 10
  $8DC1  3B                         PUSH_quick   ; inline operand = 11
  $8DC2  E9 28 97 04                CALL_abs_imm1          $9728 (cell_targeted) {bytecode}, $04
  $8DC6  D8 CF 8D                   JUMPF_abs              $8DCF
  $8DC9  3A                         PUSH_quick   ; inline operand = 10
  $8DCA  3B                         PUSH_quick   ; inline operand = 11
  $8DCB  E9 93 85 04                CALL_abs_imm1          $8593 (clear_cell_marks) {bytecode}, $04
 >$8DCF  0B                         LOADL_quick   ; inline operand = 11
  $8DD0  D0                         INC
  $8DD1  2B                         STORE_quick   ; inline operand = 11
  $8DD2  0B                         LOADL_quick   ; inline operand = 11
  $8DD3  5E                         LOADR_qimm   ; inline operand = 14
  $8DD4  C6                         UCMPLT
  $8DD5  D7 C0 8D                   JUMPT_abs              $8DC0
  $8DD8  0A                         LOADL_quick   ; inline operand = 10
  $8DD9  D0                         INC
  $8DDA  2A                         STORE_quick   ; inline operand = 10
  $8DDB  0A                         LOADL_quick   ; inline operand = 10
  $8DDC  5C                         LOADR_qimm   ; inline operand = 12
  $8DDD  C6                         UCMPLT
  $8DDE  D7 BE 8D                   JUMPT_abs              $8DBE
  $8DE1  CF                         RETURN

; ============================================================
; sub $8DE2   (frame_off=-2, body @ $8DE7)
; ============================================================
  $8DE7  8D 64                      BYTE_PUSH_imm1         +100
  $8DE9  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $8DED  2B                         STORE_quick   ; inline operand = 11
  $8DEE  AC 10 D1                   CALL_abs               $D110 (get_scenario) {bytecode}
  $8DF1  56                         LOADR_qimm   ; inline operand = 6
  $8DF2  B5                         MULT
  $8DF3  8C 88 9E                   LOADR_imm2             $9E88
  $8DF6  BB                         ADD
  $8DF7  B0                         DEREF
  $8DF8  B3                         PUSHL
  $8DF9  0B                         LOADL_quick   ; inline operand = 11
  $8DFA  B4                         POPR
  $8DFB  C6                         UCMPLT
  $8DFC  D8 15 8E                   JUMPF_abs              $8E15
  $8DFF  AC 10 D1                   CALL_abs               $D110 (get_scenario) {bytecode}
  $8E02  53                         LOADR_qimm   ; inline operand = 3
  $8E03  C0                         CMPEQ
  $8E04  D8 0B 8E                   JUMPF_abs              $8E0B
  $8E07  43                         LOADL_qimm   ; inline operand = 3
  $8E08  D6 0C 8E                   JUMP_abs               $8E0C
 >$8E0B  42                         LOADL_qimm   ; inline operand = 2
 >$8E0C  A8 1C 7F                   STORE_abs              $7F1C (fire_mode)
  $8E0F  AC B7 8D                   CALL_abs               $8DB7 (clear_all_fire) {bytecode}
  $8E12  D6 3B 8E                   JUMP_abs               $8E3B
 >$8E15  AC 10 D1                   CALL_abs               $D110 (get_scenario) {bytecode}
  $8E18  56                         LOADR_qimm   ; inline operand = 6
  $8E19  B5                         MULT
  $8E1A  8C 88 9E                   LOADR_imm2             $9E88
  $8E1D  BB                         ADD
  $8E1E  B0                         DEREF
  $8E1F  B3                         PUSHL
  $8E20  AC 10 D1                   CALL_abs               $D110 (get_scenario) {bytecode}
  $8E23  56                         LOADR_qimm   ; inline operand = 6
  $8E24  B5                         MULT
  $8E25  8C 84 9E                   LOADR_imm2             $9E84
  $8E28  BB                         ADD
  $8E29  B0                         DEREF
  $8E2A  B4                         POPR
  $8E2B  BB                         ADD
  $8E2C  B3                         PUSHL
  $8E2D  0B                         LOADL_quick   ; inline operand = 11
  $8E2E  B4                         POPR
  $8E2F  C8                         UCMPGT
  $8E30  D8 37 8E                   JUMPF_abs              $8E37
  $8E33  41                         LOADL_qimm   ; inline operand = 1
  $8E34  D6 38 8E                   JUMP_abs               $8E38
 >$8E37  40                         LOADL_qimm   ; inline operand = 0
 >$8E38  A8 1C 7F                   STORE_abs              $7F1C (fire_mode)
 >$8E3B  CF                         RETURN

; ============================================================
; sub $8E3C   (frame_off=+0, body @ $8E41)
; ============================================================
  $8E41  A4 20 7F                   LOADL_abs              $7F20 (ai_action_cat)
  $8E44  D2                         LSHIFT1
  $8E45  8C BA 9E                   LOADR_imm2             $9EBA (tbl_ai_action_lo)
  $8E48  BB                         ADD
  $8E49  B0                         DEREF
  $8E4A  B3                         PUSHL
  $8E4B  A4 20 7F                   LOADL_abs              $7F20 (ai_action_cat)
  $8E4E  D2                         LSHIFT1
  $8E4F  8C C4 9E                   LOADR_imm2             $9EC4 (tbl_ai_action_hi)
  $8E52  BB                         ADD
  $8E53  B0                         DEREF
  $8E54  B3                         PUSHL
  $8E55  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $8E59  D2                         LSHIFT1
  $8E5A  B4                         POPR
  $8E5B  BB                         ADD
  $8E5C  B0                         DEREF
  $8E5D  A8 1E 7F                   STORE_abs              $7F1E (ai_action)
  $8E60  CF                         RETURN

; ============================================================
; sub $8E61   (frame_off=-2, body @ $8E66)
; ============================================================
  $8E66  A4 20 7F                   LOADL_abs              $7F20 (ai_action_cat)
  $8E69  2B                         STORE_quick   ; inline operand = 11
 >$8E6A  65                         PUSH_qimm   ; inline operand = 5
  $8E6B  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $8E6F  A8 20 7F                   STORE_abs              $7F20 (ai_action_cat)
  $8E72  0B                         LOADL_quick   ; inline operand = 11
  $8E73  A6 20 7F                   LOADR_abs              $7F20 (ai_action_cat)
  $8E76  C1                         CMPNE
  $8E77  D8 6A 8E                   JUMPF_abs              $8E6A
  $8E7A  AC 3C 8E                   CALL_abs               $8E3C (roll_ai_action) {bytecode}
  $8E7D  CF                         RETURN

; ============================================================
; sub $8E7E   (frame_off=-2, body @ $8E83)
; ============================================================
  $8E83  A4 1E 7F                   LOADL_abs              $7F1E (ai_action)
  $8E86  58                         LOADR_qimm   ; inline operand = 8
  $8E87  C0                         CMPEQ
  $8E88  D8 A0 8E                   JUMPF_abs              $8EA0
  $8E8B  8D 1E                      BYTE_PUSH_imm1         +30
  $8E8D  E9 97 DC 02                CALL_abs_imm1          $DC97 (roll_percent) {bytecode}, $02
  $8E91  D8 95 8E                   JUMPF_abs              $8E95
  $8E94  CF                         RETURN
 >$8E95  69                         PUSH_qimm   ; inline operand = 9
  $8E96  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $8E9A  A8 1E 7F                   STORE_abs              $7F1E (ai_action)
  $8E9D  D6 BF 8E                   JUMP_abs               $8EBF
 >$8EA0  8D 64                      BYTE_PUSH_imm1         +100
  $8EA2  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $8EA6  2B                         STORE_quick   ; inline operand = 11
  $8EA7  0B                         LOADL_quick   ; inline operand = 11
  $8EA8  8B 41                      BYTE_LOADR_imm1        +65
  $8EAA  C6                         UCMPLT
  $8EAB  D8 AF 8E                   JUMPF_abs              $8EAF
  $8EAE  CF                         RETURN
 >$8EAF  0B                         LOADL_quick   ; inline operand = 11
  $8EB0  8B 5A                      BYTE_LOADR_imm1        +90
  $8EB2  C6                         UCMPLT
  $8EB3  D8 BC 8E                   JUMPF_abs              $8EBC
  $8EB6  AC 3C 8E                   CALL_abs               $8E3C (roll_ai_action) {bytecode}
  $8EB9  D6 BF 8E                   JUMP_abs               $8EBF
 >$8EBC  AC 61 8E                   CALL_abs               $8E61 (reroll_ai_action) {bytecode}
 >$8EBF  CF                         RETURN

; ============================================================
; sub $8EC0   (frame_off=-1, body @ $8EC5)
; ============================================================
  $8EC5  8E DF 00                   PUSH_imm2              $00DF
  $8EC8  0C                         LOADL_quick   ; inline operand = 12
  $8EC9  72                         ADD_qimm   ; inline operand = 2
  $8ECA  B4                         POPR
  $8ECB  B3                         PUSHL
  $8ECC  D3                         BYTE_DEREF
  $8ECD  DA                         AND
  $8ECE  D4                         BYTE_POPSTORE
  $8ECF  0C                         LOADL_quick   ; inline operand = 12
  $8ED0  74                         ADD_qimm   ; inline operand = 4
  $8ED1  D3                         BYTE_DEREF
  $8ED2  54                         LOADR_qimm   ; inline operand = 4
  $8ED3  BE                         URSHIFT
  $8ED4  5F                         LOADR_qimm   ; inline operand = 15
  $8ED5  DA                         AND
  $8ED6  A2 FF FF                   BYTE_STORE_far         $FFFF
  $8ED9  61                         PUSH_qimm   ; inline operand = 1
  $8EDA  DE FF FF                   LEAL_far               $FFFF
  $8EDD  B3                         PUSHL
  $8EDE  E9 42 E2 04                CALL_abs_imm1          $E242 (sub_byte_saturating) {bytecode}, $04
  $8EE2  6F                         PUSH_qimm   ; inline operand = 15
  $8EE3  0C                         LOADL_quick   ; inline operand = 12
  $8EE4  74                         ADD_qimm   ; inline operand = 4
  $8EE5  B4                         POPR
  $8EE6  B3                         PUSHL
  $8EE7  D3                         BYTE_DEREF
  $8EE8  DA                         AND
  $8EE9  D4                         BYTE_POPSTORE
  $8EEA  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8EED  54                         LOADR_qimm   ; inline operand = 4
  $8EEE  BD                         LSHIFT
  $8EEF  B3                         PUSHL
  $8EF0  0C                         LOADL_quick   ; inline operand = 12
  $8EF1  74                         ADD_qimm   ; inline operand = 4
  $8EF2  B4                         POPR
  $8EF3  B3                         PUSHL
  $8EF4  D3                         BYTE_DEREF
  $8EF5  DB                         OR
  $8EF6  D4                         BYTE_POPSTORE
  $8EF7  CF                         RETURN

; ============================================================
; sub $8EF8   (frame_off=-2, body @ $8EFD)
; ============================================================
  $8EFD  60                         PUSH_qimm   ; inline operand = 0
  $8EFE  E9 F7 D1 02                CALL_abs_imm1          $D1F7 (list_walk_77ed) {bytecode}, $02
  $8F02  D6 0C 8F                   JUMP_abs               $8F0C
 >$8F05  3B                         PUSH_quick   ; inline operand = 11
  $8F06  E9 C0 8E 02                CALL_abs_imm1          $8EC0 (tick_officer_cooldown) {bytecode}, $02
  $8F0A  0B                         LOADL_quick   ; inline operand = 11
  $8F0B  77                         ADD_qimm   ; inline operand = 7
 >$8F0C  2B                         STORE_quick   ; inline operand = 11
  $8F0D  0B                         LOADL_quick   ; inline operand = 11
  $8F0E  B0                         DEREF
  $8F0F  D7 05 8F                   JUMPT_abs              $8F05
  $8F12  D6 1A 8F                   JUMP_abs               $8F1A
 >$8F15  3B                         PUSH_quick   ; inline operand = 11
  $8F16  E9 C0 8E 02                CALL_abs_imm1          $8EC0 (tick_officer_cooldown) {bytecode}, $02
 >$8F1A  0B                         LOADL_quick   ; inline operand = 11
  $8F1B  77                         ADD_qimm   ; inline operand = 7
  $8F1C  2B                         STORE_quick   ; inline operand = 11
  $8F1D  0B                         LOADL_quick   ; inline operand = 11
  $8F1E  B0                         DEREF
  $8F1F  D7 15 8F                   JUMPT_abs              $8F15
  $8F22  CF                         RETURN

; ============================================================
; sub $8F23   (frame_off=+0, body @ $8F28)
; ============================================================
  $8F28  3D                         PUSH_quick   ; inline operand = 13
  $8F29  A5 A7 79                   BYTE_LOADL_abs         $79A7 (text_color)
  $8F2C  B3                         PUSHL
  $8F2D  A4 94 7A                   LOADL_abs              $7A94 (msg_win_y)
  $8F30  1C                         LOADR_quick   ; inline operand = 12
  $8F31  BB                         ADD
  $8F32  B3                         PUSHL
  $8F33  A4 96 7A                   LOADL_abs              $7A96 (msg_win_x)
  $8F36  D0                         INC
  $8F37  B3                         PUSHL
  $8F38  E9 0A D5 08                CALL_abs_imm1          $D50A (draw_char_tiles) {bytecode}, $08
  $8F3C  CF                         RETURN

; ============================================================
; sub $8F3D   (frame_off=+0, body @ $8F42)
; ============================================================
  $8F42  60                         PUSH_qimm   ; inline operand = 0
  $8F43  8E E0 E0                   PUSH_imm2              $E0E0
  $8F46  8E E0 E0                   PUSH_imm2              $E0E0
  $8F49  A4 22 7F                   LOADL_abs              $7F22 (unit_scr_x)
  $8F4C  53                         LOADR_qimm   ; inline operand = 3
  $8F4D  BD                         LSHIFT
  $8F4E  B3                         PUSHL
  $8F4F  A4 24 7F                   LOADL_abs              $7F24 (unit_scr_y)
  $8F52  53                         LOADR_qimm   ; inline operand = 3
  $8F53  BD                         LSHIFT
  $8F54  D1                         DEC
  $8F55  58                         LOADR_qimm   ; inline operand = 8
  $8F56  BD                         LSHIFT
  $8F57  B4                         POPR
  $8F58  BB                         ADD
  $8F59  B3                         PUSHL
  $8F5A  0C                         LOADL_quick   ; inline operand = 12
  $8F5B  90 00 01                   ADD_imm2               $0100
  $8F5E  B3                         PUSHL
  $8F5F  8D 19                      BYTE_PUSH_imm1         +25
  $8F61  E9 3F EE 0C                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0C
  $8F65  CF                         RETURN

; ============================================================
; sub $8F66   (frame_off=+0, body @ $8F6B)
; ============================================================
  $8F6B  8E DE 9E                   PUSH_imm2              $9EDE
  $8F6E  E9 B5 C7 02                CALL_abs_imm1          $C7B5 (render_text_2x) {bytecode}, $02
  $8F72  CF                         RETURN

; ============================================================
; sub $8F73   (frame_off=+0, body @ $8F78)
; ============================================================
  $8F78  AC 60 90                   CALL_abs               $9060 (draw_message_row) {bytecode}
  $8F7B  3C                         PUSH_quick   ; inline operand = 12
  $8F7C  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
  $8F80  61                         PUSH_qimm   ; inline operand = 1
  $8F81  E9 5A D6 02                CALL_abs_imm1          $D65A (delay_abortable) {bytecode}, $02
  $8F85  CF                         RETURN

; ============================================================
; sub $8F86   (frame_off=+0, body @ $8F8B)
; ============================================================
  $8F8B  3C                         PUSH_quick   ; inline operand = 12
  $8F8C  E9 41 93 02                CALL_abs_imm1          $9341 (erase_unit) {bytecode}, $02
  $8F90  0C                         LOADL_quick   ; inline operand = 12
  $8F91  75                         ADD_qimm   ; inline operand = 5
  $8F92  B3                         PUSHL
  $8F93  A4 26 7F                   LOADL_abs              $7F26 (cur_cell_x)
  $8F96  D4                         BYTE_POPSTORE
  $8F97  0C                         LOADL_quick   ; inline operand = 12
  $8F98  76                         ADD_qimm   ; inline operand = 6
  $8F99  B3                         PUSHL
  $8F9A  A4 28 7F                   LOADL_abs              $7F28 (cur_cell_y)
  $8F9D  D4                         BYTE_POPSTORE
  $8F9E  60                         PUSH_qimm   ; inline operand = 0
  $8F9F  3C                         PUSH_quick   ; inline operand = 12
  $8FA0  E9 07 92 04                CALL_abs_imm1          $9207 (draw_unit) {bytecode}, $04
  $8FA4  CF                         RETURN

; ============================================================
; sub $8FA5   (frame_off=-2, body @ $8FAA)
; ============================================================
  $8FAA  60                         PUSH_qimm   ; inline operand = 0
  $8FAB  E9 3D 8F 02                CALL_abs_imm1          $8F3D (toggle_cursor_sprite) {bytecode}, $02
  $8FAF  40                         LOADL_qimm   ; inline operand = 0
  $8FB0  D6 CD 8F                   JUMP_abs               $8FCD
 >$8FB3  3D                         PUSH_quick   ; inline operand = 13
  $8FB4  3C                         PUSH_quick   ; inline operand = 12
  $8FB5  E9 F0 8F 04                CALL_abs_imm1          $8FF0 (set_unit_screen_pos) {bytecode}, $04
  $8FB9  8D 15                      BYTE_PUSH_imm1         +21
  $8FBB  E9 03 80 02                CALL_abs_imm1          $8003 (enter_battle_ui) {bytecode}, $02
  $8FBF  3F                         PUSH_quick   ; inline operand = 15
  $8FC0  3E                         PUSH_quick   ; inline operand = 14
  $8FC1  E9 F0 8F 04                CALL_abs_imm1          $8FF0 (set_unit_screen_pos) {bytecode}, $04
  $8FC5  8D 15                      BYTE_PUSH_imm1         +21
  $8FC7  E9 03 80 02                CALL_abs_imm1          $8003 (enter_battle_ui) {bytecode}, $02
  $8FCB  0B                         LOADL_quick   ; inline operand = 11
  $8FCC  D0                         INC
 >$8FCD  2B                         STORE_quick   ; inline operand = 11
  $8FCE  47                         LOADL_qimm   ; inline operand = 7
  $8FCF  83 13                      LOADR_near             $13
  $8FD1  BC                         SUB
  $8FD2  B3                         PUSHL
  $8FD3  0B                         LOADL_quick   ; inline operand = 11
  $8FD4  B4                         POPR
  $8FD5  C6                         UCMPLT
  $8FD6  D7 B3 8F                   JUMPT_abs              $8FB3
  $8FD9  CF                         RETURN

; ============================================================
; sub $8FDA   (frame_off=+0, body @ $8FDF)
; ============================================================
  $8FDF  AC 60 90                   CALL_abs               $9060 (draw_message_row) {bytecode}
  $8FE2  8E E5 9E                   PUSH_imm2              $9EE5 (msg_direction)
  $8FE5  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
  $8FE9  CF                         RETURN

; ============================================================
; sub $8FEA   (frame_off=+0, body @ $8FEF)
; ============================================================
  $8FEF  CF                         RETURN

; ============================================================
; sub $8FF0   (frame_off=+0, body @ $8FF5)
; ============================================================
  $8FF5  0C                         LOADL_quick   ; inline operand = 12
  $8FF6  D2                         LSHIFT1
  $8FF7  72                         ADD_qimm   ; inline operand = 2
  $8FF8  A8 22 7F                   STORE_abs              $7F22 (unit_scr_x)
  $8FFB  0D                         LOADL_quick   ; inline operand = 13
  $8FFC  D2                         LSHIFT1
  $8FFD  B3                         PUSHL
  $8FFE  0C                         LOADL_quick   ; inline operand = 12
  $8FFF  51                         LOADR_qimm   ; inline operand = 1
  $9000  DA                         AND
  $9001  D8 08 90                   JUMPF_abs              $9008
  $9004  43                         LOADL_qimm   ; inline operand = 3
  $9005  D6 09 90                   JUMP_abs               $9009
 >$9008  44                         LOADL_qimm   ; inline operand = 4
 >$9009  B4                         POPR
  $900A  BB                         ADD
  $900B  A8 24 7F                   STORE_abs              $7F24 (unit_scr_y)
  $900E  A4 38 7F                   LOADL_abs              $7F38 (cmd_window_open)
  $9011  D8 1A 90                   JUMPF_abs              $901A
  $9014  8D 12                      BYTE_PUSH_imm1         +18
  $9016  E9 03 80 02                CALL_abs_imm1          $8003 (enter_battle_ui) {bytecode}, $02
 >$901A  A4 3A 7F                   LOADL_abs              $7F3A (cursor_shown)
  $901D  D8 23 90                   JUMPF_abs              $9023
  $9020  AC 45 94                   CALL_abs               $9445 (move_cursor_sprite) {bytecode}
 >$9023  CF                         RETURN

; ============================================================
; sub $9024   (frame_off=-2, body @ $9029)
; ============================================================
  $9029  A4 3A 7F                   LOADL_abs              $7F3A (cursor_shown)
  $902C  D8 42 90                   JUMPF_abs              $9042
  $902F  60                         PUSH_qimm   ; inline operand = 0
  $9030  60                         PUSH_qimm   ; inline operand = 0
  $9031  69                         PUSH_qimm   ; inline operand = 9
  $9032  6A                         PUSH_qimm   ; inline operand = 10
  $9033  A4 94 7A                   LOADL_abs              $7A94 (msg_win_y)
  $9036  D0                         INC
  $9037  B3                         PUSHL
  $9038  A4 96 7A                   LOADL_abs              $7A96 (msg_win_x)
  $903B  D0                         INC
  $903C  B3                         PUSHL
  $903D  67                         PUSH_qimm   ; inline operand = 7
  $903E  E9 3F EE 0E                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0E
 >$9042  AC 45 94                   CALL_abs               $9445 (move_cursor_sprite) {bytecode}
  $9045  A4 96 7A                   LOADL_abs              $7A96 (msg_win_x)
  $9048  D0                         INC
  $9049  2B                         STORE_quick   ; inline operand = 11
  $904A  A4 94 7A                   LOADL_abs              $7A94 (msg_win_y)
  $904D  D0                         INC
  $904E  B3                         PUSHL
  $904F  3B                         PUSH_quick   ; inline operand = 11
  $9050  E9 FB C6 04                CALL_abs_imm1          $C6FB (set_cursor_clamped) {bytecode}, $04
  $9054  0B                         LOADL_quick   ; inline operand = 11
  $9055  8F 20                      BYTE_ADD_imm1          +32
  $9057  B3                         PUSHL
  $9058  8E F1 9E                   PUSH_imm2              $9EF1
  $905B  E9 87 C6 04                CALL_abs_imm1          $C687 (draw_format) {bytecode}, $04
  $905F  CF                         RETURN

; ============================================================
; sub $9060   (frame_off=-2, body @ $9065)
; ============================================================
  $9065  A4 3A 7F                   LOADL_abs              $7F3A (cursor_shown)
  $9068  D8 7E 90                   JUMPF_abs              $907E
  $906B  60                         PUSH_qimm   ; inline operand = 0
  $906C  60                         PUSH_qimm   ; inline operand = 0
  $906D  68                         PUSH_qimm   ; inline operand = 8
  $906E  6A                         PUSH_qimm   ; inline operand = 10
  $906F  A4 94 7A                   LOADL_abs              $7A94 (msg_win_y)
  $9072  72                         ADD_qimm   ; inline operand = 2
  $9073  B3                         PUSHL
  $9074  A4 96 7A                   LOADL_abs              $7A96 (msg_win_x)
  $9077  D0                         INC
  $9078  B3                         PUSHL
  $9079  67                         PUSH_qimm   ; inline operand = 7
  $907A  E9 3F EE 0E                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0E
 >$907E  AC 45 94                   CALL_abs               $9445 (move_cursor_sprite) {bytecode}
  $9081  A4 96 7A                   LOADL_abs              $7A96 (msg_win_x)
  $9084  D0                         INC
  $9085  2B                         STORE_quick   ; inline operand = 11
  $9086  A4 94 7A                   LOADL_abs              $7A94 (msg_win_y)
  $9089  72                         ADD_qimm   ; inline operand = 2
  $908A  B3                         PUSHL
  $908B  3B                         PUSH_quick   ; inline operand = 11
  $908C  E9 FB C6 04                CALL_abs_imm1          $C6FB (set_cursor_clamped) {bytecode}, $04
  $9090  0B                         LOADL_quick   ; inline operand = 11
  $9091  8F 20                      BYTE_ADD_imm1          +32
  $9093  B3                         PUSHL
  $9094  8E F6 9E                   PUSH_imm2              $9EF6
  $9097  E9 87 C6 04                CALL_abs_imm1          $C687 (draw_format) {bytecode}, $04
  $909B  CF                         RETURN

; ============================================================
; sub $909C   (frame_off=-2, body @ $90A1)
; ============================================================
  $90A1  0C                         LOADL_quick   ; inline operand = 12
  $90A2  76                         ADD_qimm   ; inline operand = 6
  $90A3  D3                         BYTE_DEREF
  $90A4  B3                         PUSHL
  $90A5  0C                         LOADL_quick   ; inline operand = 12
  $90A6  75                         ADD_qimm   ; inline operand = 5
  $90A7  D3                         BYTE_DEREF
  $90A8  B3                         PUSHL
  $90A9  E9 F0 8F 04                CALL_abs_imm1          $8FF0 (set_unit_screen_pos) {bytecode}, $04
  $90AD  40                         LOADL_qimm   ; inline operand = 0
  $90AE  2B                         STORE_quick   ; inline operand = 11
 >$90AF  AC EA 8F                   CALL_abs               $8FEA (anim_frame) {bytecode}
  $90B2  63                         PUSH_qimm   ; inline operand = 3
  $90B3  E9 37 D6 02                CALL_abs_imm1          $D637 (wait_frames) {bytecode}, $02
  $90B7  0B                         LOADL_quick   ; inline operand = 11
  $90B8  D0                         INC
  $90B9  2B                         STORE_quick   ; inline operand = 11
  $90BA  0B                         LOADL_quick   ; inline operand = 11
  $90BB  54                         LOADR_qimm   ; inline operand = 4
  $90BC  C6                         UCMPLT
  $90BD  D7 AF 90                   JUMPT_abs              $90AF
  $90C0  CF                         RETURN

; ============================================================
; sub $90C1   (frame_off=+0, body @ $90C6)
; ============================================================
  $90C6  0C                         LOADL_quick   ; inline operand = 12
  $90C7  5A                         LOADR_qimm   ; inline operand = 10
  $90C8  BA                         UMOD
  $90C9  D2                         LSHIFT1
  $90CA  74                         ADD_qimm   ; inline operand = 4
  $90CB  B3                         PUSHL
  $90CC  A4 2A 7F                   LOADL_abs              $7F2A (deploy_win_x)
  $90CF  D0                         INC
  $90D0  B3                         PUSHL
  $90D1  E9 3A C4 04                CALL_abs_imm1          $C43A (set_cursor_xy) {bytecode}, $04
  $90D5  0C                         LOADL_quick   ; inline operand = 12
  $90D6  D2                         LSHIFT1
  $90D7  8C 8C 7E                   LOADR_imm2             $7E8C (battle_multi_flag)
  $90DA  BB                         ADD
  $90DB  B0                         DEREF
  $90DC  D8 E5 90                   JUMPF_abs              $90E5
  $90DF  8A FB 9E                   LOADL_imm2             $9EFB
  $90E2  D6 E8 90                   JUMP_abs               $90E8
 >$90E5  8A 05 9F                   LOADL_imm2             $9F05
 >$90E8  B3                         PUSHL
  $90E9  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
  $90ED  CF                         RETURN

; ============================================================
; sub $90EE   (frame_off=-6, body @ $90F3)
; ============================================================
  $90F3  60                         PUSH_qimm   ; inline operand = 0
  $90F4  60                         PUSH_qimm   ; inline operand = 0
  $90F5  8D 15                      BYTE_PUSH_imm1         +21
  $90F7  6A                         PUSH_qimm   ; inline operand = 10
  $90F8  A4 2C 7F                   LOADL_abs              $7F2C (deploy_win_y)
  $90FB  72                         ADD_qimm   ; inline operand = 2
  $90FC  B3                         PUSHL
  $90FD  A4 2A 7F                   LOADL_abs              $7F2A (deploy_win_x)
  $9100  D0                         INC
  $9101  B3                         PUSHL
  $9102  67                         PUSH_qimm   ; inline operand = 7
  $9103  E9 3F EE 0E                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0E
  $9107  A4 2A 7F                   LOADL_abs              $7F2A (deploy_win_x)
  $910A  72                         ADD_qimm   ; inline operand = 2
  $910B  2B                         STORE_quick   ; inline operand = 11
  $910C  40                         LOADL_qimm   ; inline operand = 0
  $910D  29                         STORE_quick   ; inline operand = 9
  $910E  44                         LOADL_qimm   ; inline operand = 4
  $910F  2A                         STORE_quick   ; inline operand = 10
 >$9110  0C                         LOADL_quick   ; inline operand = 12
  $9111  B0                         DEREF
  $9112  B3                         PUSHL
  $9113  0C                         LOADL_quick   ; inline operand = 12
  $9114  B0                         DEREF
  $9115  B3                         PUSHL
  $9116  8E D6 AC                   PUSH_imm2              $ACD6
  $9119  8E F0 00                   PUSH_imm2              $00F0
  $911C  62                         PUSH_qimm   ; inline operand = 2
  $911D  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $9121  B3                         PUSHL
  $9122  E9 57 97 02                CALL_abs_imm1          $9757 (officer_routed) {bytecode}, $02
  $9126  D8 2D 91                   JUMPF_abs              $912D
  $9129  40                         LOADL_qimm   ; inline operand = 0
  $912A  D6 2E 91                   JUMP_abs               $912E
 >$912D  42                         LOADL_qimm   ; inline operand = 2
 >$912E  B3                         PUSHL
  $912F  3A                         PUSH_quick   ; inline operand = 10
  $9130  3B                         PUSH_quick   ; inline operand = 11
  $9131  E9 0A D5 08                CALL_abs_imm1          $D50A (draw_char_tiles) {bytecode}, $08
  $9135  0D                         LOADL_quick   ; inline operand = 13
  $9136  D1                         DEC
  $9137  B3                         PUSHL
  $9138  E9 C1 90 02                CALL_abs_imm1          $90C1 (draw_deploy_label) {bytecode}, $02
  $913C  0C                         LOADL_quick   ; inline operand = 12
  $913D  72                         ADD_qimm   ; inline operand = 2
  $913E  2C                         STORE_quick   ; inline operand = 12
  $913F  0D                         LOADL_quick   ; inline operand = 13
  $9140  D0                         INC
  $9141  2D                         STORE_quick   ; inline operand = 13
  $9142  09                         LOADL_quick   ; inline operand = 9
  $9143  D0                         INC
  $9144  29                         STORE_quick   ; inline operand = 9
  $9145  09                         LOADL_quick   ; inline operand = 9
  $9146  5A                         LOADR_qimm   ; inline operand = 10
  $9147  C9                         UCMPGE
  $9148  D7 50 91                   JUMPT_abs              $9150
  $914B  0C                         LOADL_quick   ; inline operand = 12
  $914C  B0                         DEREF
  $914D  D7 51 91                   JUMPT_abs              $9151
 >$9150  CF                         RETURN
 >$9151  42                         LOADL_qimm   ; inline operand = 2
  $9152  CD                         SWAP
  $9153  0A                         LOADL_quick   ; inline operand = 10
  $9154  BB                         ADD
  $9155  2A                         STORE_quick   ; inline operand = 10
  $9156  0A                         LOADL_quick   ; inline operand = 10
  $9157  8B 17                      BYTE_LOADR_imm1        +23
  $9159  C6                         UCMPLT
  $915A  D7 10 91                   JUMPT_abs              $9110
  $915D  CF                         RETURN

; ============================================================
; sub $915E   (frame_off=-2, body @ $9163)
; ============================================================
  $9163  3D                         PUSH_quick   ; inline operand = 13
  $9164  3C                         PUSH_quick   ; inline operand = 12
  $9165  E9 B7 88 04                CALL_abs_imm1          $88B7 (unit_at_cell) {bytecode}, $04
  $9169  2B                         STORE_quick   ; inline operand = 11
  $916A  D7 76 91                   JUMPT_abs              $9176
  $916D  3D                         PUSH_quick   ; inline operand = 13
  $916E  3C                         PUSH_quick   ; inline operand = 12
  $916F  E9 DC 92 04                CALL_abs_imm1          $92DC (draw_cell_terrain) {bytecode}, $04
  $9173  D6 7C 91                   JUMP_abs               $917C
 >$9176  60                         PUSH_qimm   ; inline operand = 0
  $9177  3B                         PUSH_quick   ; inline operand = 11
  $9178  E9 07 92 04                CALL_abs_imm1          $9207 (draw_unit) {bytecode}, $04
 >$917C  CF                         RETURN

; ============================================================
; sub $917D   (frame_off=-5, body @ $9182)
; ============================================================
  $9182  81 13                      LOADL_near             $13
  $9184  D7 8B 91                   JUMPT_abs              $918B
  $9187  40                         LOADL_qimm   ; inline operand = 0
  $9188  D6 95 91                   JUMP_abs               $9195
 >$918B  0F                         LOADL_quick   ; inline operand = 15
  $918C  D8 94 91                   JUMPF_abs              $9194
  $918F  89 1A                      BYTE_LOADL_imm1        +26
  $9191  D6 95 91                   JUMP_abs               $9195
 >$9194  4D                         LOADL_qimm   ; inline operand = 13
 >$9195  A2 FB FF                   BYTE_STORE_far         $FFFB
  $9198  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $919B  B3                         PUSHL
  $919C  0E                         LOADL_quick   ; inline operand = 14
  $919D  8B 64                      BYTE_LOADR_imm1        +100
  $919F  C6                         UCMPLT
  $91A0  D8 B6 91                   JUMPF_abs              $91B6
  $91A3  0E                         LOADL_quick   ; inline operand = 14
  $91A4  5A                         LOADR_qimm   ; inline operand = 10
  $91A5  B8                         UDIV
  $91A6  D8 B1 91                   JUMPF_abs              $91B1
  $91A9  0E                         LOADL_quick   ; inline operand = 14
  $91AA  5A                         LOADR_qimm   ; inline operand = 10
  $91AB  B8                         UDIV
  $91AC  8F 60                      BYTE_ADD_imm1          +96
  $91AE  D6 B8 91                   JUMP_abs               $91B8
 >$91B1  89 6C                      BYTE_LOADL_imm1        +108
  $91B3  D6 B8 91                   JUMP_abs               $91B8
 >$91B6  89 6A                      BYTE_LOADL_imm1        +106
 >$91B8  B4                         POPR
  $91B9  BB                         ADD
  $91BA  A2 FE FF                   BYTE_STORE_far         $FFFE
  $91BD  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $91C0  B3                         PUSHL
  $91C1  0E                         LOADL_quick   ; inline operand = 14
  $91C2  8B 64                      BYTE_LOADR_imm1        +100
  $91C4  C6                         UCMPLT
  $91C5  D8 D0 91                   JUMPF_abs              $91D0
  $91C8  0E                         LOADL_quick   ; inline operand = 14
  $91C9  5A                         LOADR_qimm   ; inline operand = 10
  $91CA  BA                         UMOD
  $91CB  8F 60                      BYTE_ADD_imm1          +96
  $91CD  D6 D2 91                   JUMP_abs               $91D2
 >$91D0  89 6B                      BYTE_LOADL_imm1        +107
 >$91D2  B4                         POPR
  $91D3  BB                         ADD
  $91D4  A2 FF FF                   BYTE_STORE_far         $FFFF
  $91D7  0F                         LOADL_quick   ; inline operand = 15
  $91D8  D8 E1 91                   JUMPF_abs              $91E1
 >$91DB  8A DE 00                   LOADL_imm2             $00DE
  $91DE  D6 E8 91                   JUMP_abs               $91E8
 >$91E1  81 13                      LOADL_near             $13
  $91E3  D7 DB 91                   JUMPT_abs              $91DB
  $91E6  89 1E                      BYTE_LOADL_imm1        +30
 >$91E8  A2 FD FF                   BYTE_STORE_far         $FFFD
  $91EB  A2 FC FF                   BYTE_STORE_far         $FFFC
  $91EE  60                         PUSH_qimm   ; inline operand = 0
  $91EF  64                         PUSH_qimm   ; inline operand = 4
  $91F0  E9 3F EE 04                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $04
  $91F4  B3                         PUSHL
  $91F5  DE FC FF                   LEAL_far               $FFFC
  $91F8  B3                         PUSHL
  $91F9  DE FE FF                   LEAL_far               $FFFE
  $91FC  B3                         PUSHL
  $91FD  61                         PUSH_qimm   ; inline operand = 1
  $91FE  62                         PUSH_qimm   ; inline operand = 2
  $91FF  3D                         PUSH_quick   ; inline operand = 13
  $9200  3C                         PUSH_quick   ; inline operand = 12
  $9201  68                         PUSH_qimm   ; inline operand = 8
  $9202  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $9206  CF                         RETURN

; ============================================================
; sub $9207   (frame_off=-17, body @ $920C)
; ============================================================
  $920C  0C                         LOADL_quick   ; inline operand = 12
  $920D  75                         ADD_qimm   ; inline operand = 5
  $920E  D3                         BYTE_DEREF
  $920F  2B                         STORE_quick   ; inline operand = 11
  $9210  0C                         LOADL_quick   ; inline operand = 12
  $9211  76                         ADD_qimm   ; inline operand = 6
  $9212  D3                         BYTE_DEREF
  $9213  2A                         STORE_quick   ; inline operand = 10
  $9214  0B                         LOADL_quick   ; inline operand = 11
  $9215  D2                         LSHIFT1
  $9216  72                         ADD_qimm   ; inline operand = 2
  $9217  29                         STORE_quick   ; inline operand = 9
  $9218  0A                         LOADL_quick   ; inline operand = 10
  $9219  D2                         LSHIFT1
  $921A  B3                         PUSHL
  $921B  0B                         LOADL_quick   ; inline operand = 11
  $921C  51                         LOADR_qimm   ; inline operand = 1
  $921D  DA                         AND
  $921E  D8 25 92                   JUMPF_abs              $9225
  $9221  43                         LOADL_qimm   ; inline operand = 3
  $9222  D6 26 92                   JUMP_abs               $9226
 >$9225  44                         LOADL_qimm   ; inline operand = 4
 >$9226  B4                         POPR
  $9227  BB                         ADD
  $9228  28                         STORE_quick   ; inline operand = 8
  $9229  3C                         PUSH_quick   ; inline operand = 12
  $922A  E9 77 88 02                CALL_abs_imm1          $8877 (officer_side) {bytecode}, $02
  $922E  27                         STORE_quick   ; inline operand = 7
  $922F  0C                         LOADL_quick   ; inline operand = 12
  $9230  B0                         DEREF
  $9231  85 F1                      STORE_near             $F1
  $9233  07                         LOADL_quick   ; inline operand = 7
  $9234  D2                         LSHIFT1
  $9235  B3                         PUSHL
  $9236  37                         PUSH_quick   ; inline operand = 7
  $9237  E9 6A 88 02                CALL_abs_imm1          $886A (roster_leader) {bytecode}, $02
  $923B  83 F1                      LOADR_near             $F1
  $923D  C0                         CMPEQ
  $923E  D8 45 92                   JUMPF_abs              $9245
  $9241  41                         LOADL_qimm   ; inline operand = 1
  $9242  D6 46 92                   JUMP_abs               $9246
 >$9245  40                         LOADL_qimm   ; inline operand = 0
 >$9246  B4                         POPR
  $9247  BB                         ADD
  $9248  D2                         LSHIFT1
  $9249  26                         STORE_quick   ; inline operand = 6
  $924A  0A                         LOADL_quick   ; inline operand = 10
  $924B  5E                         LOADR_qimm   ; inline operand = 14
  $924C  B5                         MULT
  $924D  1B                         LOADR_quick   ; inline operand = 11
  $924E  BB                         ADD
  $924F  8C EC 7B                   LOADR_imm2             $7BEC (cell_flags)
  $9252  BB                         ADD
  $9253  D3                         BYTE_DEREF
  $9254  8B 40                      BYTE_LOADR_imm1        +64
  $9256  DA                         AND
  $9257  85 EF                      STORE_near             $EF
  $9259  3A                         PUSH_quick   ; inline operand = 10
  $925A  3B                         PUSH_quick   ; inline operand = 11
  $925B  E9 DC 92 04                CALL_abs_imm1          $92DC (draw_cell_terrain) {bytecode}, $04
  $925F  8E F3 00                   PUSH_imm2              $00F3
  $9262  06                         LOADL_quick   ; inline operand = 6
  $9263  D0                         INC
  $9264  D2                         LSHIFT1
  $9265  8C CE 9E                   LOADR_imm2             $9ECE
  $9268  BB                         ADD
  $9269  B0                         DEREF
  $926A  B3                         PUSHL
  $926B  06                         LOADL_quick   ; inline operand = 6
  $926C  D2                         LSHIFT1
  $926D  8C CE 9E                   LOADR_imm2             $9ECE
  $9270  BB                         ADD
  $9271  B0                         DEREF
  $9272  B3                         PUSHL
  $9273  61                         PUSH_qimm   ; inline operand = 1
  $9274  61                         PUSH_qimm   ; inline operand = 1
  $9275  38                         PUSH_quick   ; inline operand = 8
  $9276  39                         PUSH_quick   ; inline operand = 9
  $9277  68                         PUSH_qimm   ; inline operand = 8
  $9278  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $927C  3C                         PUSH_quick   ; inline operand = 12
  $927D  E9 B9 95 02                CALL_abs_imm1          $95B9 (officer_captured) {bytecode}, $02
  $9281  D8 98 92                   JUMPF_abs              $9298
  $9284  8E F3 00                   PUSH_imm2              $00F3
  $9287  8E 99 AE                   PUSH_imm2              $AE99
  $928A  8E 98 AE                   PUSH_imm2              $AE98
  $928D  61                         PUSH_qimm   ; inline operand = 1
  $928E  61                         PUSH_qimm   ; inline operand = 1
  $928F  38                         PUSH_quick   ; inline operand = 8
  $9290  09                         LOADL_quick   ; inline operand = 9
  $9291  D0                         INC
  $9292  B3                         PUSHL
  $9293  68                         PUSH_qimm   ; inline operand = 8
  $9294  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
 >$9298  08                         LOADL_quick   ; inline operand = 8
  $9299  D0                         INC
  $929A  28                         STORE_quick   ; inline operand = 8
  $929B  81 F1                      LOADL_near             $F1
  $929D  8F 10                      BYTE_ADD_imm1          +16
  $929F  D3                         BYTE_DEREF
  $92A0  A2 F3 FF                   BYTE_STORE_far         $FFF3
  $92A3  D8 AA 92                   JUMPF_abs              $92AA
  $92A6  0D                         LOADL_quick   ; inline operand = 13
  $92A7  D8 B4 92                   JUMPF_abs              $92B4
 >$92AA  87 EF                      PUSH_near              $EF
  $92AC  61                         PUSH_qimm   ; inline operand = 1
  $92AD  81 F1                      LOADL_near             $F1
  $92AF  75                         ADD_qimm   ; inline operand = 5
  $92B0  D3                         BYTE_DEREF
  $92B1  D6 BA 92                   JUMP_abs               $92BA
 >$92B4  87 EF                      PUSH_near              $EF
  $92B6  60                         PUSH_qimm   ; inline operand = 0
  $92B7  A0 F3 FF                   BYTE_LOADL_far         $FFF3
 >$92BA  B3                         PUSHL
  $92BB  38                         PUSH_quick   ; inline operand = 8
  $92BC  39                         PUSH_quick   ; inline operand = 9
  $92BD  E9 7D 91 0A                CALL_abs_imm1          $917D (draw_hp_number) {bytecode}, $0A
  $92C1  07                         LOADL_quick   ; inline operand = 7
  $92C2  D8 CA 92                   JUMPF_abs              $92CA
  $92C5  89 20                      BYTE_LOADL_imm1        +32
  $92C7  D6 CC 92                   JUMP_abs               $92CC
 >$92CA  89 10                      BYTE_LOADL_imm1        +16
 >$92CC  B3                         PUSHL
  $92CD  0A                         LOADL_quick   ; inline operand = 10
  $92CE  5E                         LOADR_qimm   ; inline operand = 14
  $92CF  B5                         MULT
  $92D0  1B                         LOADR_quick   ; inline operand = 11
  $92D1  BB                         ADD
  $92D2  8C EC 7B                   LOADR_imm2             $7BEC (cell_flags)
  $92D5  BB                         ADD
  $92D6  B4                         POPR
  $92D7  B3                         PUSHL
  $92D8  D3                         BYTE_DEREF
  $92D9  DB                         OR
  $92DA  D4                         BYTE_POPSTORE
  $92DB  CF                         RETURN

; ============================================================
; sub $92DC   (frame_off=-2, body @ $92E1)
; ============================================================
  $92E1  3D                         PUSH_quick   ; inline operand = 13
  $92E2  3C                         PUSH_quick   ; inline operand = 12
  $92E3  E9 F0 8F 04                CALL_abs_imm1          $8FF0 (set_unit_screen_pos) {bytecode}, $04
  $92E7  8E CF 00                   PUSH_imm2              $00CF
  $92EA  0D                         LOADL_quick   ; inline operand = 13
  $92EB  5E                         LOADR_qimm   ; inline operand = 14
  $92EC  B5                         MULT
  $92ED  1C                         LOADR_quick   ; inline operand = 12
  $92EE  BB                         ADD
  $92EF  8C EC 7B                   LOADR_imm2             $7BEC (cell_flags)
  $92F2  BB                         ADD
  $92F3  B4                         POPR
  $92F4  B3                         PUSHL
  $92F5  D3                         BYTE_DEREF
  $92F6  DA                         AND
  $92F7  D4                         BYTE_POPSTORE
  $92F8  3D                         PUSH_quick   ; inline operand = 13
  $92F9  3C                         PUSH_quick   ; inline operand = 12
  $92FA  E9 78 89 04                CALL_abs_imm1          $8978 (cell_terrain) {bytecode}, $04
  $92FE  2B                         STORE_quick   ; inline operand = 11
  $92FF  8E F3 00                   PUSH_imm2              $00F3
  $9302  0B                         LOADL_quick   ; inline operand = 11
  $9303  D2                         LSHIFT1
  $9304  D2                         LSHIFT1
  $9305  8C 88 AD                   LOADR_imm2             $AD88
  $9308  BB                         ADD
  $9309  B3                         PUSHL
  $930A  0B                         LOADL_quick   ; inline operand = 11
  $930B  D2                         LSHIFT1
  $930C  D2                         LSHIFT1
  $930D  8C 3C AD                   LOADR_imm2             $AD3C
  $9310  BB                         ADD
  $9311  B3                         PUSHL
  $9312  62                         PUSH_qimm   ; inline operand = 2
  $9313  62                         PUSH_qimm   ; inline operand = 2
  $9314  AA 24 7F                   PUSH_abs               $7F24 (unit_scr_y)
  $9317  AA 22 7F                   PUSH_abs               $7F22 (unit_scr_x)
  $931A  68                         PUSH_qimm   ; inline operand = 8
  $931B  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $931F  3D                         PUSH_quick   ; inline operand = 13
  $9320  3C                         PUSH_quick   ; inline operand = 12
  $9321  E9 28 97 04                CALL_abs_imm1          $9728 (cell_targeted) {bytecode}, $04
  $9325  D8 40 93                   JUMPF_abs              $9340
  $9328  8E F3 00                   PUSH_imm2              $00F3
  $932B  8E 8E AE                   PUSH_imm2              $AE8E
  $932E  8E 8C AE                   PUSH_imm2              $AE8C
  $9331  61                         PUSH_qimm   ; inline operand = 1
  $9332  62                         PUSH_qimm   ; inline operand = 2
  $9333  A4 24 7F                   LOADL_abs              $7F24 (unit_scr_y)
  $9336  D0                         INC
  $9337  B3                         PUSHL
  $9338  AA 22 7F                   PUSH_abs               $7F22 (unit_scr_x)
  $933B  68                         PUSH_qimm   ; inline operand = 8
  $933C  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
 >$9340  CF                         RETURN

; ============================================================
; sub $9341   (frame_off=+0, body @ $9346)
; ============================================================
  $9346  0C                         LOADL_quick   ; inline operand = 12
  $9347  76                         ADD_qimm   ; inline operand = 6
  $9348  D3                         BYTE_DEREF
  $9349  B3                         PUSHL
  $934A  0C                         LOADL_quick   ; inline operand = 12
  $934B  75                         ADD_qimm   ; inline operand = 5
  $934C  D3                         BYTE_DEREF
  $934D  B3                         PUSHL
  $934E  E9 DC 92 04                CALL_abs_imm1          $92DC (draw_cell_terrain) {bytecode}, $04
  $9352  CF                         RETURN

; ============================================================
; sub $9353   (frame_off=-18, body @ $9358)
; ============================================================
  $9358  A4 38 7F                   LOADL_abs              $7F38 (cmd_window_open)
  $935B  D7 5F 93                   JUMPT_abs              $935F
  $935E  CF                         RETURN
 >$935F  61                         PUSH_qimm   ; inline operand = 1
  $9360  60                         PUSH_qimm   ; inline operand = 0
  $9361  8E 4A AC                   PUSH_imm2              $AC4A
  $9364  8E F0 00                   PUSH_imm2              $00F0
  $9367  62                         PUSH_qimm   ; inline operand = 2
  $9368  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
  $936C  27                         STORE_quick   ; inline operand = 7
  $936D  61                         PUSH_qimm   ; inline operand = 1
  $936E  60                         PUSH_qimm   ; inline operand = 0
  $936F  8E 95 AC                   PUSH_imm2              $AC95
  $9372  8E F0 00                   PUSH_imm2              $00F0
  $9375  62                         PUSH_qimm   ; inline operand = 2
  $9376  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
  $937A  2B                         STORE_quick   ; inline operand = 11
  $937B  61                         PUSH_qimm   ; inline operand = 1
  $937C  61                         PUSH_qimm   ; inline operand = 1
  $937D  8E 4A AC                   PUSH_imm2              $AC4A
  $9380  8E F0 00                   PUSH_imm2              $00F0
  $9383  62                         PUSH_qimm   ; inline operand = 2
  $9384  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
  $9388  26                         STORE_quick   ; inline operand = 6
  $9389  61                         PUSH_qimm   ; inline operand = 1
  $938A  61                         PUSH_qimm   ; inline operand = 1
  $938B  8E 95 AC                   PUSH_imm2              $AC95
  $938E  8E F0 00                   PUSH_imm2              $00F0
  $9391  62                         PUSH_qimm   ; inline operand = 2
  $9392  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
  $9396  29                         STORE_quick   ; inline operand = 9
  $9397  60                         PUSH_qimm   ; inline operand = 0
  $9398  61                         PUSH_qimm   ; inline operand = 1
  $9399  8E 4A AC                   PUSH_imm2              $AC4A
  $939C  8E F0 00                   PUSH_imm2              $00F0
  $939F  62                         PUSH_qimm   ; inline operand = 2
  $93A0  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
  $93A4  16                         LOADR_quick   ; inline operand = 6
  $93A5  BB                         ADD
  $93A6  25                         STORE_quick   ; inline operand = 5
  $93A7  09                         LOADL_quick   ; inline operand = 9
  $93A8  2A                         STORE_quick   ; inline operand = 10
  $93A9  8A 47 79                   LOADL_imm2             $7947 (officer_list_buf)
  $93AC  D6 B9 93                   JUMP_abs               $93B9
 >$93AF  03                         LOADL_quick   ; inline operand = 3
  $93B0  8F 10                      BYTE_ADD_imm1          +16
  $93B2  D3                         BYTE_DEREF
  $93B3  CD                         SWAP
  $93B4  0A                         LOADL_quick   ; inline operand = 10
  $93B5  BB                         ADD
  $93B6  2A                         STORE_quick   ; inline operand = 10
  $93B7  04                         LOADL_quick   ; inline operand = 4
  $93B8  72                         ADD_qimm   ; inline operand = 2
 >$93B9  24                         STORE_quick   ; inline operand = 4
  $93BA  04                         LOADL_quick   ; inline operand = 4
  $93BB  B0                         DEREF
  $93BC  23                         STORE_quick   ; inline operand = 3
  $93BD  D7 AF 93                   JUMPT_abs              $93AF
  $93C0  A4 2A 7F                   LOADL_abs              $7F2A (deploy_win_x)
  $93C3  D0                         INC
  $93C4  28                         STORE_quick   ; inline operand = 8
  $93C5  3B                         PUSH_quick   ; inline operand = 11
  $93C6  37                         PUSH_quick   ; inline operand = 7
  $93C7  08                         LOADL_quick   ; inline operand = 8
  $93C8  8F 20                      BYTE_ADD_imm1          +32
  $93CA  B3                         PUSHL
  $93CB  08                         LOADL_quick   ; inline operand = 8
  $93CC  8F 20                      BYTE_ADD_imm1          +32
  $93CE  B3                         PUSHL
  $93CF  8E 07 9F                   PUSH_imm2              $9F07
  $93D2  E9 87 C6 0A                CALL_abs_imm1          $C687 (draw_format) {bytecode}, $0A
  $93D6  46                         LOADL_qimm   ; inline operand = 6
  $93D7  CD                         SWAP
  $93D8  08                         LOADL_quick   ; inline operand = 8
  $93D9  BB                         ADD
  $93DA  28                         STORE_quick   ; inline operand = 8
  $93DB  3A                         PUSH_quick   ; inline operand = 10
  $93DC  39                         PUSH_quick   ; inline operand = 9
  $93DD  35                         PUSH_quick   ; inline operand = 5
  $93DE  36                         PUSH_quick   ; inline operand = 6
  $93DF  08                         LOADL_quick   ; inline operand = 8
  $93E0  8F 20                      BYTE_ADD_imm1          +32
  $93E2  B3                         PUSHL
  $93E3  08                         LOADL_quick   ; inline operand = 8
  $93E4  8F 20                      BYTE_ADD_imm1          +32
  $93E6  B3                         PUSHL
  $93E7  8E 1E 9F                   PUSH_imm2              $9F1E
  $93EA  E9 87 C6 0E                CALL_abs_imm1          $C687 (draw_format) {bytecode}, $0E
  $93EE  A4 2A 7F                   LOADL_abs              $7F2A (deploy_win_x)
  $93F1  8F 21                      BYTE_ADD_imm1          +33
  $93F3  B3                         PUSHL
  $93F4  8E 43 9F                   PUSH_imm2              $9F43
  $93F7  E9 87 C6 04                CALL_abs_imm1          $C687 (draw_format) {bytecode}, $04
  $93FB  CF                         RETURN

; ============================================================
; sub $93FC   (frame_off=+0, body @ $9401)
; ============================================================
  $9401  A4 38 7F                   LOADL_abs              $7F38 (cmd_window_open)
  $9404  D8 20 94                   JUMPF_abs              $9420
  $9407  61                         PUSH_qimm   ; inline operand = 1
  $9408  AA 2E 7F                   PUSH_abs               $7F2E (battle_sprite_h0)
  $940B  AA 78 7A                   PUSH_abs               $7A78 (deploy_sprite_chr)
  $940E  8D 10                      BYTE_PUSH_imm1         +16
  $9410  6C                         PUSH_qimm   ; inline operand = 12
  $9411  AA 2C 7F                   PUSH_abs               $7F2C (deploy_win_y)
  $9414  AA 2A 7F                   PUSH_abs               $7F2A (deploy_win_x)
  $9417  68                         PUSH_qimm   ; inline operand = 8
  $9418  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $941C  40                         LOADL_qimm   ; inline operand = 0
  $941D  A8 38 7F                   STORE_abs              $7F38 (cmd_window_open)
 >$9420  CF                         RETURN

; ============================================================
; sub $9421   (frame_off=+0, body @ $9426)
; ============================================================
  $9426  A4 3A 7F                   LOADL_abs              $7F3A (cursor_shown)
  $9429  D8 44 94                   JUMPF_abs              $9444
  $942C  61                         PUSH_qimm   ; inline operand = 1
  $942D  AA 32 7F                   PUSH_abs               $7F32 (battle_sprite_h2)
  $9430  AA 30 7F                   PUSH_abs               $7F30 (battle_sprite_h1)
  $9433  6B                         PUSH_qimm   ; inline operand = 11
  $9434  6C                         PUSH_qimm   ; inline operand = 12
  $9435  AA 94 7A                   PUSH_abs               $7A94 (msg_win_y)
  $9438  AA 96 7A                   PUSH_abs               $7A96 (msg_win_x)
  $943B  68                         PUSH_qimm   ; inline operand = 8
  $943C  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $9440  40                         LOADL_qimm   ; inline operand = 0
  $9441  A8 3A 7F                   STORE_abs              $7F3A (cursor_shown)
 >$9444  CF                         RETURN

; ============================================================
; sub $9445   (frame_off=-4, body @ $944A)
; ============================================================
  $944A  A4 38 7F                   LOADL_abs              $7F38 (cmd_window_open)
  $944D  D8 56 94                   JUMPF_abs              $9456
  $9450  A4 2A 7F                   LOADL_abs              $7F2A (deploy_win_x)
  $9453  D6 73 94                   JUMP_abs               $9473
 >$9456  A4 22 7F                   LOADL_abs              $7F22 (unit_scr_x)
  $9459  8B 11                      BYTE_LOADR_imm1        +17
  $945B  C8                         UCMPGT
  $945C  D8 63 94                   JUMPF_abs              $9463
  $945F  41                         LOADL_qimm   ; inline operand = 1
  $9460  D6 73 94                   JUMP_abs               $9473
 >$9463  A4 22 7F                   LOADL_abs              $7F22 (unit_scr_x)
  $9466  5E                         LOADR_qimm   ; inline operand = 14
  $9467  C6                         UCMPLT
  $9468  D8 70 94                   JUMPF_abs              $9470
  $946B  89 13                      BYTE_LOADL_imm1        +19
  $946D  D6 73 94                   JUMP_abs               $9473
 >$9470  A4 96 7A                   LOADL_abs              $7A96 (msg_win_x)
 >$9473  2B                         STORE_quick   ; inline operand = 11
  $9474  A4 38 7F                   LOADL_abs              $7F38 (cmd_window_open)
  $9477  D8 7F 94                   JUMPF_abs              $947F
 >$947A  89 12                      BYTE_LOADL_imm1        +18
  $947C  D6 97 94                   JUMP_abs               $9497
 >$947F  A4 24 7F                   LOADL_abs              $7F24 (unit_scr_y)
  $9482  5D                         LOADR_qimm   ; inline operand = 13
  $9483  C6                         UCMPLT
  $9484  D7 7A 94                   JUMPT_abs              $947A
  $9487  A4 24 7F                   LOADL_abs              $7F24 (unit_scr_y)
  $948A  8B 11                      BYTE_LOADR_imm1        +17
  $948C  C8                         UCMPGT
  $948D  D8 94 94                   JUMPF_abs              $9494
  $9490  42                         LOADL_qimm   ; inline operand = 2
  $9491  D6 97 94                   JUMP_abs               $9497
 >$9494  A4 94 7A                   LOADL_abs              $7A94 (msg_win_y)
 >$9497  2A                         STORE_quick   ; inline operand = 10
  $9498  A4 3A 7F                   LOADL_abs              $7F3A (cursor_shown)
  $949B  D7 BB 94                   JUMPT_abs              $94BB
  $949E  61                         PUSH_qimm   ; inline operand = 1
  $949F  AA 32 7F                   PUSH_abs               $7F32 (battle_sprite_h2)
  $94A2  AA 30 7F                   PUSH_abs               $7F30 (battle_sprite_h1)
  $94A5  6B                         PUSH_qimm   ; inline operand = 11
  $94A6  6C                         PUSH_qimm   ; inline operand = 12
  $94A7  3A                         PUSH_quick   ; inline operand = 10
  $94A8  3B                         PUSH_quick   ; inline operand = 11
  $94A9  8D 18                      BYTE_PUSH_imm1         +24
  $94AB  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $94AF  8E F6 00                   PUSH_imm2              $00F6
  $94B2  8E 60 B3                   PUSH_imm2              $B360
  $94B5  8E D8 B0                   PUSH_imm2              $B0D8
  $94B8  D6 0C 95                   JUMP_abs               $950C
 >$94BB  0B                         LOADL_quick   ; inline operand = 11
  $94BC  A6 96 7A                   LOADR_abs              $7A96 (msg_win_x)
  $94BF  C1                         CMPNE
  $94C0  D7 CB 94                   JUMPT_abs              $94CB
  $94C3  0A                         LOADL_quick   ; inline operand = 10
  $94C4  A6 94 7A                   LOADR_abs              $7A94 (msg_win_y)
  $94C7  C1                         CMPNE
  $94C8  D8 15 95                   JUMPF_abs              $9515
 >$94CB  61                         PUSH_qimm   ; inline operand = 1
  $94CC  AA 36 7F                   PUSH_abs               $7F36 (battle_sprite_h4)
  $94CF  AA 34 7F                   PUSH_abs               $7F34 (battle_sprite_h3)
  $94D2  6B                         PUSH_qimm   ; inline operand = 11
  $94D3  6C                         PUSH_qimm   ; inline operand = 12
  $94D4  AA 94 7A                   PUSH_abs               $7A94 (msg_win_y)
  $94D7  AA 96 7A                   PUSH_abs               $7A96 (msg_win_x)
  $94DA  8D 18                      BYTE_PUSH_imm1         +24
  $94DC  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $94E0  61                         PUSH_qimm   ; inline operand = 1
  $94E1  AA 32 7F                   PUSH_abs               $7F32 (battle_sprite_h2)
  $94E4  AA 30 7F                   PUSH_abs               $7F30 (battle_sprite_h1)
  $94E7  6B                         PUSH_qimm   ; inline operand = 11
  $94E8  6C                         PUSH_qimm   ; inline operand = 12
  $94E9  AA 94 7A                   PUSH_abs               $7A94 (msg_win_y)
  $94EC  AA 96 7A                   PUSH_abs               $7A96 (msg_win_x)
  $94EF  68                         PUSH_qimm   ; inline operand = 8
  $94F0  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $94F4  61                         PUSH_qimm   ; inline operand = 1
  $94F5  AA 32 7F                   PUSH_abs               $7F32 (battle_sprite_h2)
  $94F8  AA 30 7F                   PUSH_abs               $7F30 (battle_sprite_h1)
  $94FB  6B                         PUSH_qimm   ; inline operand = 11
  $94FC  6C                         PUSH_qimm   ; inline operand = 12
  $94FD  3A                         PUSH_quick   ; inline operand = 10
  $94FE  3B                         PUSH_quick   ; inline operand = 11
  $94FF  8D 18                      BYTE_PUSH_imm1         +24
  $9501  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $9505  61                         PUSH_qimm   ; inline operand = 1
  $9506  AA 36 7F                   PUSH_abs               $7F36 (battle_sprite_h4)
  $9509  AA 34 7F                   PUSH_abs               $7F34 (battle_sprite_h3)
 >$950C  6B                         PUSH_qimm   ; inline operand = 11
  $950D  6C                         PUSH_qimm   ; inline operand = 12
  $950E  3A                         PUSH_quick   ; inline operand = 10
  $950F  3B                         PUSH_quick   ; inline operand = 11
  $9510  68                         PUSH_qimm   ; inline operand = 8
  $9511  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
 >$9515  0B                         LOADL_quick   ; inline operand = 11
  $9516  A8 96 7A                   STORE_abs              $7A96 (msg_win_x)
  $9519  0A                         LOADL_quick   ; inline operand = 10
  $951A  A8 94 7A                   STORE_abs              $7A94 (msg_win_y)
  $951D  41                         LOADL_qimm   ; inline operand = 1
  $951E  A8 3A 7F                   STORE_abs              $7F3A (cursor_shown)
  $9521  CF                         RETURN

; ============================================================
; sub $9522   (frame_off=-8, body @ $9527)
; ============================================================
  $9527  A4 66 7A                   LOADL_abs              $7A66 (player_side)
  $952A  D8 31 95                   JUMPF_abs              $9531
  $952D  42                         LOADL_qimm   ; inline operand = 2
  $952E  D6 32 95                   JUMP_abs               $9532
 >$9531  43                         LOADL_qimm   ; inline operand = 3
 >$9532  B3                         PUSHL
  $9533  E9 A7 C6 02                CALL_abs_imm1          $C6A7 (draw_fmt_de18) {bytecode}, $02
  $9537  40                         LOADL_qimm   ; inline operand = 0
  $9538  2A                         STORE_quick   ; inline operand = 10
 >$9539  40                         LOADL_qimm   ; inline operand = 0
  $953A  2B                         STORE_quick   ; inline operand = 11
 >$953B  A0 0D 00                   BYTE_LOADL_far         $000D
  $953E  B3                         PUSHL
  $953F  0A                         LOADL_quick   ; inline operand = 10
  $9540  5E                         LOADR_qimm   ; inline operand = 14
  $9541  B5                         MULT
  $9542  1B                         LOADR_quick   ; inline operand = 11
  $9543  BB                         ADD
  $9544  8C 94 7C                   LOADR_imm2             $7C94 (cell_owner_grid)
  $9547  BB                         ADD
  $9548  D3                         BYTE_DEREF
  $9549  B4                         POPR
  $954A  C0                         CMPEQ
  $954B  D8 8B 95                   JUMPF_abs              $958B
  $954E  3A                         PUSH_quick   ; inline operand = 10
  $954F  3B                         PUSH_quick   ; inline operand = 11
  $9550  E9 2F 98 04                CALL_abs_imm1          $982F (cell_free) {bytecode}, $04
  $9554  D8 8B 95                   JUMPF_abs              $958B
  $9557  0C                         LOADL_quick   ; inline operand = 12
  $9558  D8 64 95                   JUMPF_abs              $9564
  $955B  3A                         PUSH_quick   ; inline operand = 10
  $955C  3B                         PUSH_quick   ; inline operand = 11
  $955D  E9 DC 92 04                CALL_abs_imm1          $92DC (draw_cell_terrain) {bytecode}, $04
  $9561  D6 8B 95                   JUMP_abs               $958B
 >$9564  0B                         LOADL_quick   ; inline operand = 11
  $9565  D2                         LSHIFT1
  $9566  72                         ADD_qimm   ; inline operand = 2
  $9567  29                         STORE_quick   ; inline operand = 9
  $9568  0A                         LOADL_quick   ; inline operand = 10
  $9569  D2                         LSHIFT1
  $956A  B3                         PUSHL
  $956B  0B                         LOADL_quick   ; inline operand = 11
  $956C  51                         LOADR_qimm   ; inline operand = 1
  $956D  DA                         AND
  $956E  D8 75 95                   JUMPF_abs              $9575
  $9571  44                         LOADL_qimm   ; inline operand = 4
  $9572  D6 76 95                   JUMP_abs               $9576
 >$9575  45                         LOADL_qimm   ; inline operand = 5
 >$9576  B4                         POPR
  $9577  BB                         ADD
  $9578  28                         STORE_quick   ; inline operand = 8
  $9579  38                         PUSH_quick   ; inline operand = 8
  $957A  39                         PUSH_quick   ; inline operand = 9
  $957B  E9 3A C4 04                CALL_abs_imm1          $C43A (set_cursor_xy) {bytecode}, $04
  $957F  A0 0D 00                   BYTE_LOADL_far         $000D
  $9582  D0                         INC
  $9583  B3                         PUSHL
  $9584  8E 4B 9F                   PUSH_imm2              $9F4B
  $9587  E9 87 C6 04                CALL_abs_imm1          $C687 (draw_format) {bytecode}, $04
 >$958B  0B                         LOADL_quick   ; inline operand = 11
  $958C  D0                         INC
  $958D  2B                         STORE_quick   ; inline operand = 11
  $958E  0B                         LOADL_quick   ; inline operand = 11
  $958F  5E                         LOADR_qimm   ; inline operand = 14
  $9590  C6                         UCMPLT
  $9591  D7 3B 95                   JUMPT_abs              $953B
  $9594  0A                         LOADL_quick   ; inline operand = 10
  $9595  D0                         INC
  $9596  2A                         STORE_quick   ; inline operand = 10
  $9597  0A                         LOADL_quick   ; inline operand = 10
  $9598  5C                         LOADR_qimm   ; inline operand = 12
  $9599  C6                         UCMPLT
  $959A  D7 39 95                   JUMPT_abs              $9539
  $959D  60                         PUSH_qimm   ; inline operand = 0
  $959E  E9 A7 C6 02                CALL_abs_imm1          $C6A7 (draw_fmt_de18) {bytecode}, $02
  $95A2  CF                         RETURN

; ============================================================
; sub $95A3   (frame_off=+0, body @ $95A8)
; ============================================================
  $95A8  0C                         LOADL_quick   ; inline operand = 12
  $95A9  74                         ADD_qimm   ; inline operand = 4
  $95AA  D3                         BYTE_DEREF
  $95AB  5F                         LOADR_qimm   ; inline operand = 15
  $95AC  DA                         AND
  $95AD  CF                         RETURN

; ============================================================
; sub $95AE   (frame_off=+0, body @ $95B3)
; ============================================================
  $95B3  0C                         LOADL_quick   ; inline operand = 12
  $95B4  72                         ADD_qimm   ; inline operand = 2
  $95B5  D3                         BYTE_DEREF
  $95B6  58                         LOADR_qimm   ; inline operand = 8
  $95B7  DA                         AND
  $95B8  CF                         RETURN

; ============================================================
; sub $95B9   (frame_off=+0, body @ $95BE)
; ============================================================
  $95BE  0C                         LOADL_quick   ; inline operand = 12
  $95BF  B0                         DEREF
  $95C0  8F 11                      BYTE_ADD_imm1          +17
  $95C2  D3                         BYTE_DEREF
  $95C3  8B 40                      BYTE_LOADR_imm1        +64
  $95C5  DA                         AND
  $95C6  CF                         RETURN

; ============================================================
; sub $95C7   (frame_off=-4, body @ $95CC)
; ============================================================
  $95CC  0C                         LOADL_quick   ; inline operand = 12
  $95CD  76                         ADD_qimm   ; inline operand = 6
  $95CE  D3                         BYTE_DEREF
  $95CF  B3                         PUSHL
  $95D0  0C                         LOADL_quick   ; inline operand = 12
  $95D1  75                         ADD_qimm   ; inline operand = 5
  $95D2  D3                         BYTE_DEREF
  $95D3  B3                         PUSHL
  $95D4  E9 78 89 04                CALL_abs_imm1          $8978 (cell_terrain) {bytecode}, $04
  $95D8  8B 10                      BYTE_LOADR_imm1        +16
  $95DA  C0                         CMPEQ
  $95DB  D8 26 96                   JUMPF_abs              $9626
  $95DE  AA 28 7F                   PUSH_abs               $7F28 (cur_cell_y)
  $95E1  AA 26 7F                   PUSH_abs               $7F26 (cur_cell_x)
  $95E4  E9 78 89 04                CALL_abs_imm1          $8978 (cell_terrain) {bytecode}, $04
  $95E8  2B                         STORE_quick   ; inline operand = 11
  $95E9  0B                         LOADL_quick   ; inline operand = 11
  $95EA  D2                         LSHIFT1
  $95EB  8C 50 9F                   LOADR_imm2             $9F50
  $95EE  BB                         ADD
  $95EF  B0                         DEREF
  $95F0  B3                         PUSHL
  $95F1  3C                         PUSH_quick   ; inline operand = 12
  $95F2  E9 AE 95 02                CALL_abs_imm1          $95AE (officer_charged) {bytecode}, $02
  $95F6  D8 FE 95                   JUMPF_abs              $95FE
  $95F9  89 3C                      BYTE_LOADL_imm1        +60
  $95FB  D6 00 96                   JUMP_abs               $9600
 >$95FE  89 1E                      BYTE_LOADL_imm1        +30
 >$9600  B4                         POPR
  $9601  BB                         ADD
  $9602  2A                         STORE_quick   ; inline operand = 10
  $9603  0B                         LOADL_quick   ; inline operand = 11
  $9604  8B 10                      BYTE_LOADR_imm1        +16
  $9606  C0                         CMPEQ
  $9607  D8 29 96                   JUMPF_abs              $9629
  $960A  0D                         LOADL_quick   ; inline operand = 13
  $960B  52                         LOADR_qimm   ; inline operand = 2
  $960C  C0                         CMPEQ
  $960D  D7 16 96                   JUMPT_abs              $9616
  $9610  0D                         LOADL_quick   ; inline operand = 13
  $9611  53                         LOADR_qimm   ; inline operand = 3
  $9612  C0                         CMPEQ
  $9613  D8 1E 96                   JUMPF_abs              $961E
 >$9616  89 1E                      BYTE_LOADL_imm1        +30
  $9618  CD                         SWAP
  $9619  0A                         LOADL_quick   ; inline operand = 10
  $961A  BB                         ADD
  $961B  D6 28 96                   JUMP_abs               $9628
 >$961E  89 14                      BYTE_LOADL_imm1        +20
  $9620  CD                         SWAP
  $9621  0A                         LOADL_quick   ; inline operand = 10
  $9622  BC                         SUB
  $9623  D6 28 96                   JUMP_abs               $9628
 >$9626  89 64                      BYTE_LOADL_imm1        +100
 >$9628  2A                         STORE_quick   ; inline operand = 10
 >$9629  3A                         PUSH_quick   ; inline operand = 10
  $962A  E9 97 DC 02                CALL_abs_imm1          $DC97 (roll_percent) {bytecode}, $02
  $962E  CF                         RETURN

; ============================================================
; sub $962F   (frame_off=+0, body @ $9634)
; ============================================================
  $9634  0C                         LOADL_quick   ; inline operand = 12
  $9635  76                         ADD_qimm   ; inline operand = 6
  $9636  D3                         BYTE_DEREF
  $9637  B3                         PUSHL
  $9638  0C                         LOADL_quick   ; inline operand = 12
  $9639  75                         ADD_qimm   ; inline operand = 5
  $963A  D3                         BYTE_DEREF
  $963B  B3                         PUSHL
  $963C  E9 E0 88 04                CALL_abs_imm1          $88E0 (sum_adjacent_enemies) {bytecode}, $04
  $9640  B3                         PUSHL
  $9641  0C                         LOADL_quick   ; inline operand = 12
  $9642  B0                         DEREF
  $9643  8F 10                      BYTE_ADD_imm1          +16
  $9645  D3                         BYTE_DEREF
  $9646  52                         LOADR_qimm   ; inline operand = 2
  $9647  BE                         URSHIFT
  $9648  B4                         POPR
  $9649  C6                         UCMPLT
  $964A  CF                         RETURN

; ============================================================
; sub $964B   (frame_off=-9, body @ $9650)
; ============================================================
  $9650  0D                         LOADL_quick   ; inline operand = 13
  $9651  B0                         DEREF
  $9652  73                         ADD_qimm   ; inline operand = 3
  $9653  D3                         BYTE_DEREF
  $9654  B3                         PUSHL
  $9655  0C                         LOADL_quick   ; inline operand = 12
  $9656  8F 16                      BYTE_ADD_imm1          +22
  $9658  B0                         DEREF
  $9659  73                         ADD_qimm   ; inline operand = 3
  $965A  D3                         BYTE_DEREF
  $965B  B4                         POPR
  $965C  C1                         CMPNE
  $965D  D8 62 96                   JUMPF_abs              $9662
  $9660  40                         LOADL_qimm   ; inline operand = 0
  $9661  CF                         RETURN
 >$9662  3D                         PUSH_quick   ; inline operand = 13
  $9663  E9 77 88 02                CALL_abs_imm1          $8877 (officer_side) {bytecode}, $02
  $9667  29                         STORE_quick   ; inline operand = 9
  $9668  40                         LOADL_qimm   ; inline operand = 0
  $9669  28                         STORE_quick   ; inline operand = 8
  $966A  0C                         LOADL_quick   ; inline operand = 12
  $966B  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $966E  BC                         SUB
  $966F  8B 18                      BYTE_LOADR_imm1        +24
  $9671  B8                         UDIV
  $9672  A2 F7 FF                   BYTE_STORE_far         $FFF7
  $9675  A0 F7 FF                   BYTE_LOADL_far         $FFF7
  $9678  B3                         PUSHL
  $9679  39                         PUSH_quick   ; inline operand = 9
  $967A  E9 4F DD 02                CALL_abs_imm1          $DD4F (list77df_elem) {bytecode}, $02
  $967E  D3                         BYTE_DEREF
  $967F  B4                         POPR
  $9680  C0                         CMPEQ
  $9681  D8 AC 96                   JUMPF_abs              $96AC
  $9684  39                         PUSH_quick   ; inline operand = 9
  $9685  E9 F7 D1 02                CALL_abs_imm1          $D1F7 (list_walk_77ed) {bytecode}, $02
  $9689  D6 A5 96                   JUMP_abs               $96A5
 >$968C  0B                         LOADL_quick   ; inline operand = 11
  $968D  72                         ADD_qimm   ; inline operand = 2
  $968E  D3                         BYTE_DEREF
  $968F  54                         LOADR_qimm   ; inline operand = 4
  $9690  DA                         AND
  $9691  D7 A3 96                   JUMPT_abs              $96A3
  $9694  A0 F7 FF                   BYTE_LOADL_far         $FFF7
  $9697  B3                         PUSHL
  $9698  0A                         LOADL_quick   ; inline operand = 10
  $9699  74                         ADD_qimm   ; inline operand = 4
  $969A  D3                         BYTE_DEREF
  $969B  B4                         POPR
  $969C  C0                         CMPEQ
  $969D  D8 A3 96                   JUMPF_abs              $96A3
  $96A0  08                         LOADL_quick   ; inline operand = 8
  $96A1  D0                         INC
  $96A2  28                         STORE_quick   ; inline operand = 8
 >$96A3  0B                         LOADL_quick   ; inline operand = 11
  $96A4  77                         ADD_qimm   ; inline operand = 7
 >$96A5  2B                         STORE_quick   ; inline operand = 11
  $96A6  0B                         LOADL_quick   ; inline operand = 11
  $96A7  B0                         DEREF
  $96A8  2A                         STORE_quick   ; inline operand = 10
  $96A9  D7 8C 96                   JUMPT_abs              $968C
 >$96AC  3C                         PUSH_quick   ; inline operand = 12
  $96AD  E9 14 D0 02                CALL_abs_imm1          $D014 (list_count) {bytecode}, $02
  $96B1  18                         LOADR_quick   ; inline operand = 8
  $96B2  BC                         SUB
  $96B3  B3                         PUSHL
  $96B4  3C                         PUSH_quick   ; inline operand = 12
  $96B5  8E 03 A0                   PUSH_imm2              $A003
  $96B8  8E F0 00                   PUSH_imm2              $00F0
  $96BB  62                         PUSH_qimm   ; inline operand = 2
  $96BC  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $96C0  55                         LOADR_qimm   ; inline operand = 5
  $96C1  B5                         MULT
  $96C2  B4                         POPR
  $96C3  C8                         UCMPGT
  $96C4  CF                         RETURN

; ============================================================
; sub $96C5   (frame_off=-6, body @ $96CA)
; ============================================================
  $96CA  40                         LOADL_qimm   ; inline operand = 0
  $96CB  2A                         STORE_quick   ; inline operand = 10
  $96CC  A4 76 7A                   LOADL_abs              $7A76 (reinforce_list)
  $96CF  D6 FB 96                   JUMP_abs               $96FB
 >$96D2  0B                         LOADL_quick   ; inline operand = 11
  $96D3  D3                         BYTE_DEREF
  $96D4  8B 18                      BYTE_LOADR_imm1        +24
  $96D6  B5                         MULT
  $96D7  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $96DA  BB                         ADD
  $96DB  29                         STORE_quick   ; inline operand = 9
  $96DC  09                         LOADL_quick   ; inline operand = 9
  $96DD  8F 16                      BYTE_ADD_imm1          +22
  $96DF  B0                         DEREF
  $96E0  D8 EC 96                   JUMPF_abs              $96EC
  $96E3  3C                         PUSH_quick   ; inline operand = 12
  $96E4  39                         PUSH_quick   ; inline operand = 9
  $96E5  E9 4B 96 04                CALL_abs_imm1          $964B (can_reinforce) {bytecode}, $04
  $96E9  D8 F9 96                   JUMPF_abs              $96F9
 >$96EC  0A                         LOADL_quick   ; inline operand = 10
  $96ED  D0                         INC
  $96EE  2A                         STORE_quick   ; inline operand = 10
  $96EF  D1                         DEC
  $96F0  D2                         LSHIFT1
  $96F1  8C 0A 7F                   LOADR_imm2             $7F0A (reinforce_cand)
  $96F4  BB                         ADD
  $96F5  B3                         PUSHL
  $96F6  0B                         LOADL_quick   ; inline operand = 11
  $96F7  D3                         BYTE_DEREF
  $96F8  B1                         POPSTORE
 >$96F9  0B                         LOADL_quick   ; inline operand = 11
  $96FA  D0                         INC
 >$96FB  2B                         STORE_quick   ; inline operand = 11
  $96FC  0B                         LOADL_quick   ; inline operand = 11
  $96FD  D3                         BYTE_DEREF
  $96FE  8C FF 00                   LOADR_imm2             $00FF
  $9701  C1                         CMPNE
  $9702  D7 D2 96                   JUMPT_abs              $96D2
  $9705  0A                         LOADL_quick   ; inline operand = 10
  $9706  D2                         LSHIFT1
  $9707  8C 0A 7F                   LOADR_imm2             $7F0A (reinforce_cand)
  $970A  BB                         ADD
  $970B  B3                         PUSHL
  $970C  8A FF 00                   LOADL_imm2             $00FF
  $970F  B1                         POPSTORE
  $9710  0A                         LOADL_quick   ; inline operand = 10
  $9711  50                         LOADR_qimm   ; inline operand = 0
  $9712  C8                         UCMPGT
  $9713  CF                         RETURN

; ============================================================
; sub $9714   (frame_off=+0, body @ $9719)
; ============================================================
  $9719  0D                         LOADL_quick   ; inline operand = 13
  $971A  5E                         LOADR_qimm   ; inline operand = 14
  $971B  B5                         MULT
  $971C  1C                         LOADR_quick   ; inline operand = 12
  $971D  BB                         ADD
  $971E  8C EC 7B                   LOADR_imm2             $7BEC (cell_flags)
  $9721  BB                         ADD
  $9722  D3                         BYTE_DEREF
  $9723  8C 80 00                   LOADR_imm2             $0080
  $9726  DA                         AND
  $9727  CF                         RETURN

; ============================================================
; sub $9728   (frame_off=+0, body @ $972D)
; ============================================================
  $972D  0D                         LOADL_quick   ; inline operand = 13
  $972E  5E                         LOADR_qimm   ; inline operand = 14
  $972F  B5                         MULT
  $9730  1C                         LOADR_quick   ; inline operand = 12
  $9731  BB                         ADD
  $9732  8C EC 7B                   LOADR_imm2             $7BEC (cell_flags)
  $9735  BB                         ADD
  $9736  D3                         BYTE_DEREF
  $9737  8B 40                      BYTE_LOADR_imm1        +64
  $9739  DA                         AND
  $973A  CF                         RETURN

; ============================================================
; sub $973B   (frame_off=+0, body @ $9740)
; ============================================================
  $9740  0D                         LOADL_quick   ; inline operand = 13
  $9741  5E                         LOADR_qimm   ; inline operand = 14
  $9742  B5                         MULT
  $9743  1C                         LOADR_quick   ; inline operand = 12
  $9744  BB                         ADD
  $9745  8C EC 7B                   LOADR_imm2             $7BEC (cell_flags)
  $9748  BB                         ADD
  $9749  D3                         BYTE_DEREF
  $974A  B3                         PUSHL
  $974B  A0 0F 00                   BYTE_LOADL_far         $000F
  $974E  D0                         INC
  $974F  54                         LOADR_qimm   ; inline operand = 4
  $9750  BD                         LSHIFT
  $9751  B4                         POPR
  $9752  DA                         AND
  $9753  8B 30                      BYTE_LOADR_imm1        +48
  $9755  DA                         AND
  $9756  CF                         RETURN

; ============================================================
; sub $9757   (frame_off=+0, body @ $975C)
; ============================================================
  $975C  0C                         LOADL_quick   ; inline operand = 12
  $975D  72                         ADD_qimm   ; inline operand = 2
  $975E  D3                         BYTE_DEREF
  $975F  8B 10                      BYTE_LOADR_imm1        +16
  $9761  DA                         AND
  $9762  CF                         RETURN

; ============================================================
; sub $9763   (frame_off=-4, body @ $9768)
; ============================================================
  $9768  40                         LOADL_qimm   ; inline operand = 0
  $9769  2B                         STORE_quick   ; inline operand = 11
 >$976A  3B                         PUSH_quick   ; inline operand = 11
  $976B  E9 2E 88 02                CALL_abs_imm1          $882E (find_side_free_officer) {bytecode}, $02
  $976F  2A                         STORE_quick   ; inline operand = 10
  $9770  D8 87 97                   JUMPF_abs              $9787
  $9773  3A                         PUSH_quick   ; inline operand = 10
  $9774  E9 57 97 02                CALL_abs_imm1          $9757 (officer_routed) {bytecode}, $02
  $9778  D7 87 97                   JUMPT_abs              $9787
  $977B  40                         LOADL_qimm   ; inline operand = 0
  $977C  A9 DD 77                   BYTE_STORE_abs         $77DD (battle_result)
  $977F  0B                         LOADL_quick   ; inline operand = 11
  $9780  51                         LOADR_qimm   ; inline operand = 1
  $9781  DC                         XOR
  $9782  A9 DC 77                   BYTE_STORE_abs         $77DC (battle_winner)
  $9785  41                         LOADL_qimm   ; inline operand = 1
  $9786  CF                         RETURN
 >$9787  0B                         LOADL_quick   ; inline operand = 11
  $9788  D0                         INC
  $9789  2B                         STORE_quick   ; inline operand = 11
  $978A  0B                         LOADL_quick   ; inline operand = 11
  $978B  51                         LOADR_qimm   ; inline operand = 1
  $978C  C7                         UCMPLE
  $978D  D7 6A 97                   JUMPT_abs              $976A
  $9790  40                         LOADL_qimm   ; inline operand = 0
  $9791  CF                         RETURN

; ============================================================
; sub $9792   (frame_off=+0, body @ $9797)
; ============================================================
  $9797  61                         PUSH_qimm   ; inline operand = 1
  $9798  60                         PUSH_qimm   ; inline operand = 0
  $9799  8E 4A AC                   PUSH_imm2              $AC4A
  $979C  8E F0 00                   PUSH_imm2              $00F0
  $979F  62                         PUSH_qimm   ; inline operand = 2
  $97A0  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
  $97A4  D7 B1 97                   JUMPT_abs              $97B1
  $97A7  40                         LOADL_qimm   ; inline operand = 0
  $97A8  A9 DD 77                   BYTE_STORE_abs         $77DD (battle_result)
  $97AB  41                         LOADL_qimm   ; inline operand = 1
  $97AC  A9 DC 77                   BYTE_STORE_abs         $77DC (battle_winner)
  $97AF  41                         LOADL_qimm   ; inline operand = 1
  $97B0  CF                         RETURN
 >$97B1  61                         PUSH_qimm   ; inline operand = 1
  $97B2  61                         PUSH_qimm   ; inline operand = 1
  $97B3  8E 4A AC                   PUSH_imm2              $AC4A
  $97B6  8E F0 00                   PUSH_imm2              $00F0
  $97B9  62                         PUSH_qimm   ; inline operand = 2
  $97BA  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
  $97BE  D7 CB 97                   JUMPT_abs              $97CB
  $97C1  40                         LOADL_qimm   ; inline operand = 0
  $97C2  A9 DD 77                   BYTE_STORE_abs         $77DD (battle_result)
  $97C5  40                         LOADL_qimm   ; inline operand = 0
  $97C6  A9 DC 77                   BYTE_STORE_abs         $77DC (battle_winner)
  $97C9  41                         LOADL_qimm   ; inline operand = 1
  $97CA  CF                         RETURN
 >$97CB  40                         LOADL_qimm   ; inline operand = 0
  $97CC  CF                         RETURN

; ============================================================
; sub $97CD   (frame_off=-4, body @ $97D2)
; ============================================================
  $97D2  40                         LOADL_qimm   ; inline operand = 0
  $97D3  2A                         STORE_quick   ; inline operand = 10
 >$97D4  40                         LOADL_qimm   ; inline operand = 0
  $97D5  2B                         STORE_quick   ; inline operand = 11
 >$97D6  3A                         PUSH_quick   ; inline operand = 10
  $97D7  3B                         PUSH_quick   ; inline operand = 11
  $97D8  E9 78 89 04                CALL_abs_imm1          $8978 (cell_terrain) {bytecode}, $04
  $97DC  58                         LOADR_qimm   ; inline operand = 8
  $97DD  C0                         CMPEQ
  $97DE  D8 ED 97                   JUMPF_abs              $97ED
  $97E1  60                         PUSH_qimm   ; inline operand = 0
  $97E2  3A                         PUSH_quick   ; inline operand = 10
  $97E3  3B                         PUSH_quick   ; inline operand = 11
  $97E4  E9 3B 97 06                CALL_abs_imm1          $973B (cell_side_occupied) {bytecode}, $06
  $97E8  D7 ED 97                   JUMPT_abs              $97ED
  $97EB  40                         LOADL_qimm   ; inline operand = 0
  $97EC  CF                         RETURN
 >$97ED  0B                         LOADL_quick   ; inline operand = 11
  $97EE  D0                         INC
  $97EF  2B                         STORE_quick   ; inline operand = 11
  $97F0  0B                         LOADL_quick   ; inline operand = 11
  $97F1  5E                         LOADR_qimm   ; inline operand = 14
  $97F2  C6                         UCMPLT
  $97F3  D7 D6 97                   JUMPT_abs              $97D6
  $97F6  0A                         LOADL_quick   ; inline operand = 10
  $97F7  D0                         INC
  $97F8  2A                         STORE_quick   ; inline operand = 10
  $97F9  0A                         LOADL_quick   ; inline operand = 10
  $97FA  5C                         LOADR_qimm   ; inline operand = 12
  $97FB  C6                         UCMPLT
  $97FC  D7 D4 97                   JUMPT_abs              $97D4
  $97FF  41                         LOADL_qimm   ; inline operand = 1
  $9800  CF                         RETURN

; ============================================================
; sub $9801   (frame_off=-6, body @ $9806)
; ============================================================
  $9806  A4 26 7F                   LOADL_abs              $7F26 (cur_cell_x)
  $9809  2A                         STORE_quick   ; inline operand = 10
  $980A  A4 28 7F                   LOADL_abs              $7F28 (cur_cell_y)
  $980D  29                         STORE_quick   ; inline operand = 9
  $980E  41                         LOADL_qimm   ; inline operand = 1
  $980F  2B                         STORE_quick   ; inline operand = 11
 >$9810  3B                         PUSH_quick   ; inline operand = 11
  $9811  3D                         PUSH_quick   ; inline operand = 13
  $9812  3C                         PUSH_quick   ; inline operand = 12
  $9813  E9 46 89 06                CALL_abs_imm1          $8946 (enemy_in_dir) {bytecode}, $06
  $9817  D8 1C 98                   JUMPF_abs              $981C
  $981A  41                         LOADL_qimm   ; inline operand = 1
  $981B  CF                         RETURN
 >$981C  0B                         LOADL_quick   ; inline operand = 11
  $981D  D0                         INC
  $981E  2B                         STORE_quick   ; inline operand = 11
  $981F  0B                         LOADL_quick   ; inline operand = 11
  $9820  56                         LOADR_qimm   ; inline operand = 6
  $9821  C7                         UCMPLE
  $9822  D7 10 98                   JUMPT_abs              $9810
  $9825  0A                         LOADL_quick   ; inline operand = 10
  $9826  A8 26 7F                   STORE_abs              $7F26 (cur_cell_x)
  $9829  09                         LOADL_quick   ; inline operand = 9
  $982A  A8 28 7F                   STORE_abs              $7F28 (cur_cell_y)
  $982D  40                         LOADL_qimm   ; inline operand = 0
  $982E  CF                         RETURN

; ============================================================
; sub $982F   (frame_off=+0, body @ $9834)
; ============================================================
  $9834  62                         PUSH_qimm   ; inline operand = 2
  $9835  3D                         PUSH_quick   ; inline operand = 13
  $9836  3C                         PUSH_quick   ; inline operand = 12
  $9837  E9 3B 97 06                CALL_abs_imm1          $973B (cell_side_occupied) {bytecode}, $06
  $983B  D7 47 98                   JUMPT_abs              $9847
  $983E  3D                         PUSH_quick   ; inline operand = 13
  $983F  3C                         PUSH_quick   ; inline operand = 12
  $9840  E9 28 97 04                CALL_abs_imm1          $9728 (cell_targeted) {bytecode}, $04
  $9844  D8 4B 98                   JUMPF_abs              $984B
 >$9847  40                         LOADL_qimm   ; inline operand = 0
  $9848  D6 4C 98                   JUMP_abs               $984C
 >$984B  41                         LOADL_qimm   ; inline operand = 1
 >$984C  CF                         RETURN

; ============================================================
; sub $984D   (frame_off=-12, body @ $9852)
; ============================================================
  $9852  40                         LOADL_qimm   ; inline operand = 0
  $9853  2A                         STORE_quick   ; inline operand = 10
  $9854  40                         LOADL_qimm   ; inline operand = 0
  $9855  26                         STORE_quick   ; inline operand = 6
  $9856  AC E7 89                   CALL_abs               $89E7 (shuffle_dirs) {bytecode}
  $9859  40                         LOADL_qimm   ; inline operand = 0
  $985A  2B                         STORE_quick   ; inline operand = 11
 >$985B  0B                         LOADL_quick   ; inline operand = 11
  $985C  D2                         LSHIFT1
  $985D  8C FE 7E                   LOADR_imm2             $7EFE (dir_order)
  $9860  BB                         ADD
  $9861  B0                         DEREF
  $9862  B3                         PUSHL
  $9863  0C                         LOADL_quick   ; inline operand = 12
  $9864  76                         ADD_qimm   ; inline operand = 6
  $9865  D3                         BYTE_DEREF
  $9866  B3                         PUSHL
  $9867  0C                         LOADL_quick   ; inline operand = 12
  $9868  75                         ADD_qimm   ; inline operand = 5
  $9869  D3                         BYTE_DEREF
  $986A  B3                         PUSHL
  $986B  E9 D8 9B 06                CALL_abs_imm1          $9BD8 (move_cursor_dir) {native}, $06
  $986F  D9 04 00 09 00 88 98 10 00 84 98 11 ... SWITCH_noncontig       count=4   ; .table 4 (key,target) + default (noncontiguous); SWITCH 9=>$9888 16=>$9884 17=>$98B9 18=>$98B9 default=>$9890
 >$9884  0E                         LOADL_quick   ; inline operand = 14
  $9885  D8 B9 98                   JUMPF_abs              $98B9
 >$9888  3D                         PUSH_quick   ; inline operand = 13
  $9889  E9 B9 95 02                CALL_abs_imm1          $95B9 (officer_captured) {bytecode}, $02
  $988D  D8 B9 98                   JUMPF_abs              $98B9
 >$9890  AA 28 7F                   PUSH_abs               $7F28 (cur_cell_y)
  $9893  AA 26 7F                   PUSH_abs               $7F26 (cur_cell_x)
  $9896  E9 2F 98 04                CALL_abs_imm1          $982F (cell_free) {bytecode}, $04
  $989A  D8 B9 98                   JUMPF_abs              $98B9
  $989D  AA 28 7F                   PUSH_abs               $7F28 (cur_cell_y)
  $98A0  AA 26 7F                   PUSH_abs               $7F26 (cur_cell_x)
  $98A3  E9 88 89 04                CALL_abs_imm1          $8988 (terrain_move_cost) {bytecode}, $04
  $98A7  29                         STORE_quick   ; inline operand = 9
  $98A8  1A                         LOADR_quick   ; inline operand = 10
  $98A9  C8                         UCMPGT
  $98AA  D8 B9 98                   JUMPF_abs              $98B9
  $98AD  A4 26 7F                   LOADL_abs              $7F26 (cur_cell_x)
  $98B0  28                         STORE_quick   ; inline operand = 8
  $98B1  A4 28 7F                   LOADL_abs              $7F28 (cur_cell_y)
  $98B4  27                         STORE_quick   ; inline operand = 7
  $98B5  09                         LOADL_quick   ; inline operand = 9
  $98B6  2A                         STORE_quick   ; inline operand = 10
  $98B7  41                         LOADL_qimm   ; inline operand = 1
  $98B8  26                         STORE_quick   ; inline operand = 6
 >$98B9  0B                         LOADL_quick   ; inline operand = 11
  $98BA  D0                         INC
  $98BB  2B                         STORE_quick   ; inline operand = 11
  $98BC  0B                         LOADL_quick   ; inline operand = 11
  $98BD  56                         LOADR_qimm   ; inline operand = 6
  $98BE  C6                         UCMPLT
  $98BF  D7 5B 98                   JUMPT_abs              $985B
  $98C2  08                         LOADL_quick   ; inline operand = 8
  $98C3  A8 26 7F                   STORE_abs              $7F26 (cur_cell_x)
  $98C6  07                         LOADL_quick   ; inline operand = 7
  $98C7  A8 28 7F                   STORE_abs              $7F28 (cur_cell_y)
  $98CA  06                         LOADL_quick   ; inline operand = 6
  $98CB  CF                         RETURN

; ============================================================
; sub $98CC   (frame_off=-6, body @ $98D1)
; ============================================================
  $98D1  A4 2A 7F                   LOADL_abs              $7F2A (deploy_win_x)
  $98D4  D0                         INC
  $98D5  2A                         STORE_quick   ; inline operand = 10
  $98D6  0C                         LOADL_quick   ; inline operand = 12
  $98D7  D1                         DEC
  $98D8  5A                         LOADR_qimm   ; inline operand = 10
  $98D9  B8                         UDIV
  $98DA  29                         STORE_quick   ; inline operand = 9
  $98DB  60                         PUSH_qimm   ; inline operand = 0
  $98DC  60                         PUSH_qimm   ; inline operand = 0
  $98DD  61                         PUSH_qimm   ; inline operand = 1
  $98DE  6A                         PUSH_qimm   ; inline operand = 10
  $98DF  8D 18                      BYTE_PUSH_imm1         +24
  $98E1  3A                         PUSH_quick   ; inline operand = 10
  $98E2  67                         PUSH_qimm   ; inline operand = 7
  $98E3  E9 3F EE 0E                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0E
  $98E7  8D 18                      BYTE_PUSH_imm1         +24
  $98E9  0A                         LOADL_quick   ; inline operand = 10
  $98EA  74                         ADD_qimm   ; inline operand = 4
  $98EB  B3                         PUSHL
  $98EC  E9 3A C4 04                CALL_abs_imm1          $C43A (set_cursor_xy) {bytecode}, $04
  $98F0  09                         LOADL_quick   ; inline operand = 9
  $98F1  D0                         INC
  $98F2  B3                         PUSHL
  $98F3  A4 1A 7F                   LOADL_abs              $7F1A (deploy_page)
  $98F6  D0                         INC
  $98F7  B3                         PUSHL
  $98F8  8E 76 9F                   PUSH_imm2              $9F76
 >$98FB  E9 87 C6 06                CALL_abs_imm1          $C687 (draw_format) {bytecode}, $06
  $98FF  6A                         PUSH_qimm   ; inline operand = 10
  $9900  62                         PUSH_qimm   ; inline operand = 2
  $9901  60                         PUSH_qimm   ; inline operand = 0
  $9902  64                         PUSH_qimm   ; inline operand = 4
  $9903  3A                         PUSH_quick   ; inline operand = 10
  $9904  09                         LOADL_quick   ; inline operand = 9
  $9905  A6 1A 7F                   LOADR_abs              $7F1A (deploy_page)
  $9908  C8                         UCMPGT
  $9909  D8 10 99                   JUMPF_abs              $9910
  $990C  4A                         LOADL_qimm   ; inline operand = 10
  $990D  D6 17 99                   JUMP_abs               $9917
 >$9910  09                         LOADL_quick   ; inline operand = 9
  $9911  5A                         LOADR_qimm   ; inline operand = 10
  $9912  B5                         MULT
  $9913  B3                         PUSHL
  $9914  0C                         LOADL_quick   ; inline operand = 12
  $9915  B4                         POPR
  $9916  BC                         SUB
 >$9917  B3                         PUSHL
  $9918  8E 86 A4                   PUSH_imm2              $A486
  $991B  8E F0 00                   PUSH_imm2              $00F0
  $991E  62                         PUSH_qimm   ; inline operand = 2
  $991F  E9 18 C1 12                CALL_abs_imm1          $C118 (call_in_bank) {native}, $12
  $9923  2B                         STORE_quick   ; inline operand = 11
  $9924  0B                         LOADL_quick   ; inline operand = 11
  $9925  8B FF                      BYTE_LOADR_imm1        -1
  $9927  C0                         CMPEQ
  $9928  D8 BE 99                   JUMPF_abs              $99BE
  $992B  09                         LOADL_quick   ; inline operand = 9
  $992C  D8 BA 99                   JUMPF_abs              $99BA
  $992F  60                         PUSH_qimm   ; inline operand = 0
  $9930  60                         PUSH_qimm   ; inline operand = 0
  $9931  61                         PUSH_qimm   ; inline operand = 1
  $9932  6A                         PUSH_qimm   ; inline operand = 10
  $9933  8D 18                      BYTE_PUSH_imm1         +24
  $9935  3A                         PUSH_quick   ; inline operand = 10
  $9936  67                         PUSH_qimm   ; inline operand = 7
  $9937  E9 3F EE 0E                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0E
  $993B  8D 18                      BYTE_PUSH_imm1         +24
  $993D  3A                         PUSH_quick   ; inline operand = 10
  $993E  E9 3A C4 04                CALL_abs_imm1          $C43A (set_cursor_xy) {bytecode}, $04
  $9942  8E 7E 9F                   PUSH_imm2              $9F7E (msg_change)
  $9945  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
 >$9949  AC 90 C1                   CALL_abs               $C190 (input_pending) {bytecode}
  $994C  D7 49 99                   JUMPT_abs              $9949
  $994F  40                         LOADL_qimm   ; inline operand = 0
  $9950  A8 BC 79                   STORE_abs              $79BC (menu_init_flag)
  $9953  61                         PUSH_qimm   ; inline operand = 1
  $9954  60                         PUSH_qimm   ; inline operand = 0
  $9955  60                         PUSH_qimm   ; inline operand = 0
  $9956  8D 18                      BYTE_PUSH_imm1         +24
  $9958  3A                         PUSH_quick   ; inline operand = 10
  $9959  61                         PUSH_qimm   ; inline operand = 1
  $995A  8E 86 A4                   PUSH_imm2              $A486
  $995D  8E F0 00                   PUSH_imm2              $00F0
  $9960  62                         PUSH_qimm   ; inline operand = 2
  $9961  E9 18 C1 12                CALL_abs_imm1          $C118 (call_in_bank) {native}, $12
  $9965  2B                         STORE_quick   ; inline operand = 11
  $9966  0B                         LOADL_quick   ; inline operand = 11
  $9967  8B FF                      BYTE_LOADR_imm1        -1
  $9969  C0                         CMPEQ
  $996A  D8 71 99                   JUMPF_abs              $9971
  $996D  8A FF 00                   LOADL_imm2             $00FF
  $9970  CF                         RETURN
 >$9971  A4 1A 7F                   LOADL_abs              $7F1A (deploy_page)
  $9974  D0                         INC
  $9975  A8 1A 7F                   STORE_abs              $7F1A (deploy_page)
  $9978  19                         LOADR_quick   ; inline operand = 9
  $9979  C8                         UCMPGT
  $997A  D8 81 99                   JUMPF_abs              $9981
  $997D  40                         LOADL_qimm   ; inline operand = 0
  $997E  A8 1A 7F                   STORE_abs              $7F1A (deploy_page)
 >$9981  A4 1A 7F                   LOADL_abs              $7F1A (deploy_page)
  $9984  5A                         LOADR_qimm   ; inline operand = 10
  $9985  B5                         MULT
  $9986  D0                         INC
  $9987  B3                         PUSHL
  $9988  A4 1A 7F                   LOADL_abs              $7F1A (deploy_page)
  $998B  8B 14                      BYTE_LOADR_imm1        +20
  $998D  B5                         MULT
  $998E  8C 47 79                   LOADR_imm2             $7947 (officer_list_buf)
  $9991  BB                         ADD
  $9992  B3                         PUSHL
  $9993  E9 EE 90 04                CALL_abs_imm1          $90EE (draw_deploy_grid) {bytecode}, $04
  $9997  60                         PUSH_qimm   ; inline operand = 0
  $9998  60                         PUSH_qimm   ; inline operand = 0
  $9999  61                         PUSH_qimm   ; inline operand = 1
  $999A  6A                         PUSH_qimm   ; inline operand = 10
  $999B  8D 18                      BYTE_PUSH_imm1         +24
  $999D  3A                         PUSH_quick   ; inline operand = 10
  $999E  67                         PUSH_qimm   ; inline operand = 7
  $999F  E9 3F EE 0E                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0E
  $99A3  8D 18                      BYTE_PUSH_imm1         +24
  $99A5  0A                         LOADL_quick   ; inline operand = 10
  $99A6  74                         ADD_qimm   ; inline operand = 4
  $99A7  B3                         PUSHL
  $99A8  E9 3A C4 04                CALL_abs_imm1          $C43A (set_cursor_xy) {bytecode}, $04
  $99AC  09                         LOADL_quick   ; inline operand = 9
  $99AD  D0                         INC
  $99AE  B3                         PUSHL
  $99AF  A4 1A 7F                   LOADL_abs              $7F1A (deploy_page)
  $99B2  D0                         INC
  $99B3  B3                         PUSHL
  $99B4  8E 86 9F                   PUSH_imm2              $9F86
  $99B7  D6 FB 98                   JUMP_abs               $98FB
 >$99BA  8A FF 00                   LOADL_imm2             $00FF
  $99BD  CF                         RETURN
 >$99BE  A4 1A 7F                   LOADL_abs              $7F1A (deploy_page)
  $99C1  5A                         LOADR_qimm   ; inline operand = 10
  $99C2  B5                         MULT
  $99C3  1B                         LOADR_quick   ; inline operand = 11
  $99C4  BB                         ADD
  $99C5  D1                         DEC
  $99C6  CF                         RETURN

; ============================================================
; sub $99C8   (frame_off=-4, body @ $99CD)
; ============================================================
  $99CD  AA 28 7F                   PUSH_abs               $7F28 (cur_cell_y)
  $99D0  AA 26 7F                   PUSH_abs               $7F26 (cur_cell_x)
  $99D3  E9 F0 8F 04                CALL_abs_imm1          $8FF0 (set_unit_screen_pos) {bytecode}, $04
  $99D7  61                         PUSH_qimm   ; inline operand = 1
  $99D8  E9 3D 8F 02                CALL_abs_imm1          $8F3D (toggle_cursor_sprite) {bytecode}, $02
  $99DC  40                         LOADL_qimm   ; inline operand = 0
  $99DD  2B                         STORE_quick   ; inline operand = 11
 >$99DE  62                         PUSH_qimm   ; inline operand = 2
  $99DF  E9 37 D6 02                CALL_abs_imm1          $D637 (wait_frames) {bytecode}, $02
  $99E3  3B                         PUSH_quick   ; inline operand = 11
  $99E4  6A                         PUSH_qimm   ; inline operand = 10
  $99E5  E9 0D CC 04                CALL_abs_imm1          $CC0D (read_input_repeat) {bytecode}, $04
  $99E9  2B                         STORE_quick   ; inline operand = 11
  $99EA  0B                         LOADL_quick   ; inline operand = 11
  $99EB  D9 0B 00 00 00 1C 9A 01 00 4A 9A 02 ... SWITCH_noncontig       count=11   ; .table 11 (key,target) + default (noncontiguous); SWITCH 0=>$9A1C 1=>$9A4A 2=>$9A51 16=>$9A60 32=>$9A58 64=>$9A68 80=>$9A5C 96=>$9A70 128=>$9A74 144=>$9A64 160=>$9A7C default=>$9A23
 >$9A1C  40                         LOADL_qimm   ; inline operand = 0
  $9A1D  A8 D0 79                   STORE_abs              $79D0 (input_repeat_active)
  $9A20  A8 CE 79                   STORE_abs              $79CE (input_repeat_mode)
 >$9A23  40                         LOADL_qimm   ; inline operand = 0
 >$9A24  2A                         STORE_quick   ; inline operand = 10
  $9A25  0A                         LOADL_quick   ; inline operand = 10
  $9A26  D8 DE 99                   JUMPF_abs              $99DE
  $9A29  41                         LOADL_qimm   ; inline operand = 1
  $9A2A  A8 CE 79                   STORE_abs              $79CE (input_repeat_mode)
  $9A2D  3A                         PUSH_quick   ; inline operand = 10
  $9A2E  AA 28 7F                   PUSH_abs               $7F28 (cur_cell_y)
  $9A31  AA 26 7F                   PUSH_abs               $7F26 (cur_cell_x)
  $9A34  E9 D8 9B 06                CALL_abs_imm1          $9BD8 (move_cursor_dir) {native}, $06
  $9A38  AA 28 7F                   PUSH_abs               $7F28 (cur_cell_y)
  $9A3B  AA 26 7F                   PUSH_abs               $7F26 (cur_cell_x)
  $9A3E  E9 F0 8F 04                CALL_abs_imm1          $8FF0 (set_unit_screen_pos) {bytecode}, $04
  $9A42  61                         PUSH_qimm   ; inline operand = 1
  $9A43  E9 3D 8F 02                CALL_abs_imm1          $8F3D (toggle_cursor_sprite) {bytecode}, $02
  $9A47  D6 DE 99                   JUMP_abs               $99DE
 >$9A4A  60                         PUSH_qimm   ; inline operand = 0
  $9A4B  E9 3D 8F 02                CALL_abs_imm1          $8F3D (toggle_cursor_sprite) {bytecode}, $02
  $9A4F  41                         LOADL_qimm   ; inline operand = 1
  $9A50  CF                         RETURN
 >$9A51  60                         PUSH_qimm   ; inline operand = 0
  $9A52  E9 3D 8F 02                CALL_abs_imm1          $8F3D (toggle_cursor_sprite) {bytecode}, $02
  $9A56  40                         LOADL_qimm   ; inline operand = 0
  $9A57  CF                         RETURN
 >$9A58  42                         LOADL_qimm   ; inline operand = 2
  $9A59  D6 24 9A                   JUMP_abs               $9A24
 >$9A5C  44                         LOADL_qimm   ; inline operand = 4
  $9A5D  D6 24 9A                   JUMP_abs               $9A24
 >$9A60  45                         LOADL_qimm   ; inline operand = 5
  $9A61  D6 24 9A                   JUMP_abs               $9A24
 >$9A64  46                         LOADL_qimm   ; inline operand = 6
  $9A65  D6 24 9A                   JUMP_abs               $9A24
 >$9A68  A4 26 7F                   LOADL_abs              $7F26 (cur_cell_x)
  $9A6B  51                         LOADR_qimm   ; inline operand = 1
  $9A6C  DA                         AND
  $9A6D  D8 5C 9A                   JUMPF_abs              $9A5C
 >$9A70  41                         LOADL_qimm   ; inline operand = 1
  $9A71  D6 24 9A                   JUMP_abs               $9A24
 >$9A74  A4 26 7F                   LOADL_abs              $7F26 (cur_cell_x)
  $9A77  51                         LOADR_qimm   ; inline operand = 1
  $9A78  DA                         AND
  $9A79  D8 64 9A                   JUMPF_abs              $9A64
 >$9A7C  43                         LOADL_qimm   ; inline operand = 3
  $9A7D  D6 24 9A                   JUMP_abs               $9A24

; ============================================================
; sub $9A80   (frame_off=-2, body @ $9A85)
; ============================================================
  $9A85  A5 44 7F                   BYTE_LOADL_abs         $7F44 (move_target_dir)
  $9A88  8C AA 9F                   LOADR_imm2             $9FAA
  $9A8B  BB                         ADD
  $9A8C  D3                         BYTE_DEREF
  $9A8D  B3                         PUSHL
  $9A8E  A5 44 7F                   BYTE_LOADL_abs         $7F44 (move_target_dir)
  $9A91  D2                         LSHIFT1
  $9A92  D2                         LSHIFT1
  $9A93  8C 90 9F                   LOADR_imm2             $9F90
  $9A96  BB                         ADD
  $9A97  D3                         BYTE_DEREF
  $9A98  B3                         PUSHL
  $9A99  A5 44 7F                   BYTE_LOADL_abs         $7F44 (move_target_dir)
  $9A9C  D2                         LSHIFT1
  $9A9D  D2                         LSHIFT1
  $9A9E  8C 91 9F                   LOADR_imm2             $9F91
  $9AA1  BB                         ADD
  $9AA2  D3                         BYTE_DEREF
  $9AA3  58                         LOADR_qimm   ; inline operand = 8
  $9AA4  BD                         LSHIFT
  $9AA5  B4                         POPR
  $9AA6  BB                         ADD
  $9AA7  B3                         PUSHL
  $9AA8  A5 44 7F                   BYTE_LOADL_abs         $7F44 (move_target_dir)
  $9AAB  D2                         LSHIFT1
  $9AAC  D2                         LSHIFT1
  $9AAD  8C 8E 9F                   LOADR_imm2             $9F8E
  $9AB0  BB                         ADD
  $9AB1  D3                         BYTE_DEREF
  $9AB2  B3                         PUSHL
  $9AB3  A5 44 7F                   BYTE_LOADL_abs         $7F44 (move_target_dir)
  $9AB6  D2                         LSHIFT1
  $9AB7  D2                         LSHIFT1
  $9AB8  8C 8F 9F                   LOADR_imm2             $9F8F
  $9ABB  BB                         ADD
  $9ABC  D3                         BYTE_DEREF
  $9ABD  58                         LOADR_qimm   ; inline operand = 8
  $9ABE  BD                         LSHIFT
  $9ABF  B4                         POPR
  $9AC0  BB                         ADD
  $9AC1  B3                         PUSHL
  $9AC2  A4 22 7F                   LOADL_abs              $7F22 (unit_scr_x)
  $9AC5  53                         LOADR_qimm   ; inline operand = 3
  $9AC6  BD                         LSHIFT
  $9AC7  B3                         PUSHL
  $9AC8  A4 24 7F                   LOADL_abs              $7F24 (unit_scr_y)
  $9ACB  53                         LOADR_qimm   ; inline operand = 3
  $9ACC  BD                         LSHIFT
  $9ACD  D1                         DEC
  $9ACE  58                         LOADR_qimm   ; inline operand = 8
  $9ACF  BD                         LSHIFT
  $9AD0  B4                         POPR
  $9AD1  BB                         ADD
  $9AD2  B3                         PUSHL
  $9AD3  8E 01 01                   PUSH_imm2              $0101
  $9AD6  8D 19                      BYTE_PUSH_imm1         +25
  $9AD8  E9 3F EE 0C                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0C
 >$9ADC  A5 44 7F                   BYTE_LOADL_abs         $7F44 (move_target_dir)
  $9ADF  2B                         STORE_quick   ; inline operand = 11
  $9AE0  60                         PUSH_qimm   ; inline operand = 0
  $9AE1  6F                         PUSH_qimm   ; inline operand = 15
  $9AE2  E9 3F EE 04                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $04
  $9AE6  D9 0A 00 01 00 13 9B 02 00 1C 9B 10 ... SWITCH_noncontig       count=10   ; .table 10 (key,target) + default (noncontiguous); SWITCH 1=>$9B13 2=>$9B1C 16=>$9B99 32=>$9B91 64=>$9B9D 80=>$9BA5 96=>$9B25 128=>$9BA9 144=>$9BB1 160=>$9B95 default=>$9B29
 >$9B13  60                         PUSH_qimm   ; inline operand = 0
  $9B14  E9 3D 8F 02                CALL_abs_imm1          $8F3D (toggle_cursor_sprite) {bytecode}, $02
  $9B18  A5 44 7F                   BYTE_LOADL_abs         $7F44 (move_target_dir)
  $9B1B  CF                         RETURN
 >$9B1C  60                         PUSH_qimm   ; inline operand = 0
  $9B1D  E9 3D 8F 02                CALL_abs_imm1          $8F3D (toggle_cursor_sprite) {bytecode}, $02
  $9B21  8A FF 00                   LOADL_imm2             $00FF
  $9B24  CF                         RETURN
 >$9B25  41                         LOADL_qimm   ; inline operand = 1
 >$9B26  A9 44 7F                   BYTE_STORE_abs         $7F44 (move_target_dir)
 >$9B29  A5 44 7F                   BYTE_LOADL_abs         $7F44 (move_target_dir)
  $9B2C  1B                         LOADR_quick   ; inline operand = 11
  $9B2D  C1                         CMPNE
  $9B2E  D8 DC 9A                   JUMPF_abs              $9ADC
  $9B31  A5 44 7F                   BYTE_LOADL_abs         $7F44 (move_target_dir)
  $9B34  8C AA 9F                   LOADR_imm2             $9FAA
  $9B37  BB                         ADD
  $9B38  D3                         BYTE_DEREF
  $9B39  B3                         PUSHL
  $9B3A  A5 44 7F                   BYTE_LOADL_abs         $7F44 (move_target_dir)
  $9B3D  D2                         LSHIFT1
  $9B3E  D2                         LSHIFT1
  $9B3F  8C 90 9F                   LOADR_imm2             $9F90
  $9B42  BB                         ADD
  $9B43  D3                         BYTE_DEREF
  $9B44  B3                         PUSHL
  $9B45  A5 44 7F                   BYTE_LOADL_abs         $7F44 (move_target_dir)
  $9B48  D2                         LSHIFT1
  $9B49  D2                         LSHIFT1
  $9B4A  8C 91 9F                   LOADR_imm2             $9F91
  $9B4D  BB                         ADD
  $9B4E  D3                         BYTE_DEREF
  $9B4F  58                         LOADR_qimm   ; inline operand = 8
  $9B50  BD                         LSHIFT
  $9B51  B4                         POPR
  $9B52  BB                         ADD
  $9B53  B3                         PUSHL
  $9B54  A5 44 7F                   BYTE_LOADL_abs         $7F44 (move_target_dir)
  $9B57  D2                         LSHIFT1
  $9B58  D2                         LSHIFT1
  $9B59  8C 8E 9F                   LOADR_imm2             $9F8E
  $9B5C  BB                         ADD
  $9B5D  D3                         BYTE_DEREF
  $9B5E  B3                         PUSHL
  $9B5F  A5 44 7F                   BYTE_LOADL_abs         $7F44 (move_target_dir)
  $9B62  D2                         LSHIFT1
  $9B63  D2                         LSHIFT1
  $9B64  8C 8F 9F                   LOADR_imm2             $9F8F
  $9B67  BB                         ADD
  $9B68  D3                         BYTE_DEREF
  $9B69  58                         LOADR_qimm   ; inline operand = 8
  $9B6A  BD                         LSHIFT
  $9B6B  B4                         POPR
  $9B6C  BB                         ADD
  $9B6D  B3                         PUSHL
  $9B6E  A4 22 7F                   LOADL_abs              $7F22 (unit_scr_x)
  $9B71  53                         LOADR_qimm   ; inline operand = 3
  $9B72  BD                         LSHIFT
  $9B73  B3                         PUSHL
  $9B74  A4 24 7F                   LOADL_abs              $7F24 (unit_scr_y)
  $9B77  53                         LOADR_qimm   ; inline operand = 3
  $9B78  BD                         LSHIFT
  $9B79  D1                         DEC
  $9B7A  58                         LOADR_qimm   ; inline operand = 8
  $9B7B  BD                         LSHIFT
  $9B7C  B4                         POPR
  $9B7D  BB                         ADD
  $9B7E  B3                         PUSHL
  $9B7F  8E 01 01                   PUSH_imm2              $0101
  $9B82  8D 19                      BYTE_PUSH_imm1         +25
  $9B84  E9 3F EE 0C                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0C
  $9B88  8D 16                      BYTE_PUSH_imm1         +22
  $9B8A  E9 03 80 02                CALL_abs_imm1          $8003 (enter_battle_ui) {bytecode}, $02
  $9B8E  D6 DC 9A                   JUMP_abs               $9ADC
 >$9B91  42                         LOADL_qimm   ; inline operand = 2
  $9B92  D6 26 9B                   JUMP_abs               $9B26
 >$9B95  43                         LOADL_qimm   ; inline operand = 3
  $9B96  D6 26 9B                   JUMP_abs               $9B26
 >$9B99  45                         LOADL_qimm   ; inline operand = 5
  $9B9A  D6 26 9B                   JUMP_abs               $9B26
 >$9B9D  A5 44 7F                   BYTE_LOADL_abs         $7F44 (move_target_dir)
  $9BA0  53                         LOADR_qimm   ; inline operand = 3
  $9BA1  C8                         UCMPGT
  $9BA2  D8 25 9B                   JUMPF_abs              $9B25
 >$9BA5  44                         LOADL_qimm   ; inline operand = 4
  $9BA6  D6 26 9B                   JUMP_abs               $9B26
 >$9BA9  A5 44 7F                   BYTE_LOADL_abs         $7F44 (move_target_dir)
  $9BAC  53                         LOADR_qimm   ; inline operand = 3
  $9BAD  C8                         UCMPGT
  $9BAE  D8 95 9B                   JUMPF_abs              $9B95
 >$9BB1  46                         LOADL_qimm   ; inline operand = 6
  $9BB2  D6 26 9B                   JUMP_abs               $9B26

; ============================================================
; sub $9BB5   (frame_off=-2, body @ $9BBA)
; ============================================================
  $9BBA  60                         PUSH_qimm   ; inline operand = 0
  $9BBB  E9 3D 8F 02                CALL_abs_imm1          $8F3D (toggle_cursor_sprite) {bytecode}, $02
  $9BBF  8E B1 9F                   PUSH_imm2              $9FB1
  $9BC2  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
  $9BC6  AC 17 CE                   CALL_abs               $CE17 (yes_no_input) {bytecode}
  $9BC9  2B                         STORE_quick   ; inline operand = 11
  $9BCA  60                         PUSH_qimm   ; inline operand = 0
  $9BCB  60                         PUSH_qimm   ; inline operand = 0
  $9BCC  8E F8 00                   PUSH_imm2              $00F8
  $9BCF  60                         PUSH_qimm   ; inline operand = 0
  $9BD0  60                         PUSH_qimm   ; inline operand = 0
  $9BD1  69                         PUSH_qimm   ; inline operand = 9
  $9BD2  E9 3F EE 0C                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0C
  $9BD6  0B                         LOADL_quick   ; inline operand = 11
  $9BD7  CF                         RETURN

