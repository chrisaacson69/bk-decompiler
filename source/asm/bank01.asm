VM bytecode disassembly
  ROM:          Bandit Kings of Ancient China (USA).nes
  mode:         bulk dump of bank 1
  opcode spec:  vm-opcodes-v2.toml via nobunaga_vm.OPCODE_INFO (execution-validated lengths)
  labels:       0 CPU addresses named

  bank 1: found 63 bytecode-subroutine stubs

; ============================================================
; sub $8003   (frame_off=+0, body @ $8008)
; ============================================================
  $8008  A4 DA 77                   LOADL_abs              $77DA (status_active)
  $800B  D7 43 80                   JUMPT_abs              $8043
  $800E  A5 FA 71                   BYTE_LOADL_abs         $71FA (pending_event)
  $8011  54                         LOADR_qimm   ; inline operand = 4
  $8012  C1                         CMPNE
  $8013  D8 43 80                   JUMPF_abs              $8043
  $8016  AC F2 D6                   CALL_abs               $D6F2 (fade_out) {bytecode}
  $8019  A5 41 7A                   BYTE_LOADL_abs         $7A41 (msgbox_overlay_active)
  $801C  D8 38 80                   JUMPF_abs              $8038
  $801F  40                         LOADL_qimm   ; inline operand = 0
  $8020  A9 41 7A                   BYTE_STORE_abs         $7A41 (msgbox_overlay_active)
  $8023  AA 42 7A                   PUSH_abs               $7A42 (saved_sprite_handle)
  $8026  8E 9B A7                   PUSH_imm2              $A79B
  $8029  8E F0 00                   PUSH_imm2              $00F0
  $802C  62                         PUSH_qimm   ; inline operand = 2
  $802D  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $8031  61                         PUSH_qimm   ; inline operand = 1
  $8032  60                         PUSH_qimm   ; inline operand = 0
  $8033  61                         PUSH_qimm   ; inline operand = 1
  $8034  E9 3F EE 06                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $06
 >$8038  8E 05 AD                   PUSH_imm2              $AD05
  $803B  8E F0 00                   PUSH_imm2              $00F0
  $803E  62                         PUSH_qimm   ; inline operand = 2
  $803F  E9 18 C1 06                CALL_abs_imm1          $C118 (call_in_bank) {native}, $06
 >$8043  CF                         RETURN

; ============================================================
; sub $8044   (frame_off=-6, body @ $8049)
; ============================================================
  $8049  0C                         LOADL_quick   ; inline operand = 12
  $804A  74                         ADD_qimm   ; inline operand = 4
  $804B  D3                         BYTE_DEREF
  $804C  8B 18                      BYTE_LOADR_imm1        +24
  $804E  B5                         MULT
  $804F  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $8052  BB                         ADD
  $8053  29                         STORE_quick   ; inline operand = 9
  $8054  8E EA D2                   PUSH_imm2              $D2EA (officer_next4)
  $8057  8E 64 7A                   PUSH_imm2              $7A64 (battle_ui_arg)
  $805A  39                         PUSH_quick   ; inline operand = 9
  $805B  E9 5B D4 06                CALL_abs_imm1          $D45B (build_officer_list) {bytecode}, $06
  $805F  A9 AC 7A                   BYTE_STORE_abs         $7AAC (cur_officer_count)
  $8062  8E 64 7A                   PUSH_imm2              $7A64 (battle_ui_arg)
  $8065  E9 37 93 02                CALL_abs_imm1          $9337 (count_recruited_in_list) {bytecode}, $02
  $8069  CD                         SWAP
  $806A  A5 AC 7A                   BYTE_LOADL_abs         $7AAC (cur_officer_count)
  $806D  BC                         SUB
  $806E  A9 AC 7A                   BYTE_STORE_abs         $7AAC (cur_officer_count)
  $8071  8A 64 7A                   LOADL_imm2             $7A64 (battle_ui_arg)
  $8074  2B                         STORE_quick   ; inline operand = 11
  $8075  40                         LOADL_qimm   ; inline operand = 0
  $8076  A8 AE 7A                   STORE_abs              $7AAE (cur_men_total)
  $8079  40                         LOADL_qimm   ; inline operand = 0
  $807A  D6 8F 80                   JUMP_abs               $808F
 >$807D  0B                         LOADL_quick   ; inline operand = 11
  $807E  B0                         DEREF
  $807F  8F 10                      BYTE_ADD_imm1          +16
  $8081  D3                         BYTE_DEREF
  $8082  CD                         SWAP
  $8083  A4 AE 7A                   LOADL_abs              $7AAE (cur_men_total)
  $8086  BB                         ADD
  $8087  A8 AE 7A                   STORE_abs              $7AAE (cur_men_total)
  $808A  0B                         LOADL_quick   ; inline operand = 11
  $808B  72                         ADD_qimm   ; inline operand = 2
  $808C  2B                         STORE_quick   ; inline operand = 11
  $808D  0A                         LOADL_quick   ; inline operand = 10
  $808E  D0                         INC
 >$808F  2A                         STORE_quick   ; inline operand = 10
  $8090  A5 AC 7A                   BYTE_LOADL_abs         $7AAC (cur_officer_count)
  $8093  B3                         PUSHL
  $8094  0A                         LOADL_quick   ; inline operand = 10
  $8095  B4                         POPR
  $8096  C6                         UCMPLT
  $8097  D7 7D 80                   JUMPT_abs              $807D
  $809A  3C                         PUSH_quick   ; inline operand = 12
  $809B  39                         PUSH_quick   ; inline operand = 9
  $809C  E9 B7 97 04                CALL_abs_imm1          $97B7 (found_new_prefecture) {bytecode}, $04
  $80A0  D7 AF 80                   JUMPT_abs              $80AF
  $80A3  3C                         PUSH_quick   ; inline operand = 12
  $80A4  39                         PUSH_quick   ; inline operand = 9
  $80A5  E9 7E 96 04                CALL_abs_imm1          $967E (annex_or_scatter) {bytecode}, $04
  $80A9  D7 AF 80                   JUMPT_abs              $80AF
  $80AC  AC 90 98                   CALL_abs               $9890 (raise_all_loyalty) {bytecode}
 >$80AF  40                         LOADL_qimm   ; inline operand = 0
  $80B0  A8 08 7A                   STORE_abs              $7A08 (recruit_flag)
  $80B3  CF                         RETURN

; ============================================================
; sub $80B4   (frame_off=-6, body @ $80B9)
; ============================================================
  $80B9  8A 43 72                   LOADL_imm2             $7243 (lord_turn_flag)
  $80BC  2B                         STORE_quick   ; inline operand = 11
  $80BD  40                         LOADL_qimm   ; inline operand = 0
  $80BE  29                         STORE_quick   ; inline operand = 9
  $80BF  4B                         LOADL_qimm   ; inline operand = 11
  $80C0  2A                         STORE_quick   ; inline operand = 10
 >$80C1  0B                         LOADL_quick   ; inline operand = 11
  $80C2  72                         ADD_qimm   ; inline operand = 2
  $80C3  2B                         STORE_quick   ; inline operand = 11
  $80C4  8F FE                      BYTE_ADD_imm1          -2
  $80C6  B0                         DEREF
  $80C7  D8 CD 80                   JUMPF_abs              $80CD
  $80CA  09                         LOADL_quick   ; inline operand = 9
  $80CB  D0                         INC
  $80CC  29                         STORE_quick   ; inline operand = 9
 >$80CD  0A                         LOADL_quick   ; inline operand = 10
  $80CE  D1                         DEC
  $80CF  2A                         STORE_quick   ; inline operand = 10
  $80D0  0A                         LOADL_quick   ; inline operand = 10
  $80D1  D7 C1 80                   JUMPT_abs              $80C1
  $80D4  09                         LOADL_quick   ; inline operand = 9
  $80D5  CF                         RETURN

; ============================================================
; sub $80D6   (frame_off=-8, body @ $80DB)
; ============================================================
  $80DB  0C                         LOADL_quick   ; inline operand = 12
  $80DC  28                         STORE_quick   ; inline operand = 8
  $80DD  8A 43 72                   LOADL_imm2             $7243 (lord_turn_flag)
  $80E0  2B                         STORE_quick   ; inline operand = 11
  $80E1  40                         LOADL_qimm   ; inline operand = 0
  $80E2  2A                         STORE_quick   ; inline operand = 10
 >$80E3  40                         LOADL_qimm   ; inline operand = 0
  $80E4  A8 B0 7A                   STORE_abs              $7AB0 (suppress_recruit_flag)
  $80E7  0B                         LOADL_quick   ; inline operand = 11
  $80E8  B0                         DEREF
  $80E9  D8 57 81                   JUMPF_abs              $8157
  $80EC  0A                         LOADL_quick   ; inline operand = 10
  $80ED  8C 38 72                   LOADR_imm2             $7238
  $80F0  BB                         ADD
  $80F1  D3                         BYTE_DEREF
  $80F2  8B 12                      BYTE_LOADR_imm1        +18
  $80F4  B5                         MULT
  $80F5  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $80F8  BB                         ADD
  $80F9  29                         STORE_quick   ; inline operand = 9
  $80FA  09                         LOADL_quick   ; inline operand = 9
  $80FB  A8 08 7A                   STORE_abs              $7A08 (recruit_flag)
  $80FE  09                         LOADL_quick   ; inline operand = 9
  $80FF  74                         ADD_qimm   ; inline operand = 4
  $8100  D3                         BYTE_DEREF
  $8101  8B 18                      BYTE_LOADR_imm1        +24
  $8103  B5                         MULT
  $8104  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $8107  BB                         ADD
  $8108  A8 B2 7A                   STORE_abs              $7AB2 (cur_prefecture)
  $810B  39                         PUSH_quick   ; inline operand = 9
  $810C  E9 B8 D1 02                CALL_abs_imm1          $D1B8 (load_char_record) {bytecode}, $02
  $8110  B3                         PUSHL
  $8111  8E A8 9B                   PUSH_imm2              $9BA8 (msg_s_stturn_in_exilet)
  $8114  E9 87 C6 04                CALL_abs_imm1          $C687 (draw_format) {bytecode}, $04
  $8118  08                         LOADL_quick   ; inline operand = 8
  $8119  D8 23 81                   JUMPF_abs              $8123
  $811C  AC 29 D6                   CALL_abs               $D629 (clear_nametable) {bytecode}
  $811F  A4 FD 71                   LOADL_abs              $71FD (resume_flag)
  $8122  28                         STORE_quick   ; inline operand = 8
 >$8123  39                         PUSH_quick   ; inline operand = 9
  $8124  E9 7F D2 02                CALL_abs_imm1          $D27F (sub_matches_player2) {bytecode}, $02
  $8128  D8 33 81                   JUMPF_abs              $8133
  $812B  39                         PUSH_quick   ; inline operand = 9
  $812C  E9 C5 94 02                CALL_abs_imm1          $94C5 (run_prefecture_menu) {bytecode}, $02
  $8130  D6 38 81                   JUMP_abs               $8138
 >$8133  39                         PUSH_quick   ; inline operand = 9
  $8134  E9 44 80 02                CALL_abs_imm1          $8044 (run_prefecture_ai) {bytecode}, $02
 >$8138  A5 FA 71                   BYTE_LOADL_abs         $71FA (pending_event)
  $813B  D8 4C 81                   JUMPF_abs              $814C
  $813E  63                         PUSH_qimm   ; inline operand = 3
  $813F  E9 3B E0 02                CALL_abs_imm1          $E03B (os_run_mode) {bytecode}, $02
  $8143  A5 FA 71                   BYTE_LOADL_abs         $71FA (pending_event)
  $8146  D7 4C 81                   JUMPT_abs              $814C
  $8149  AC A5 DC                   CALL_abs               $DCA5 (play_scenario_music) {bytecode}
 >$814C  A5 FA 71                   BYTE_LOADL_abs         $71FA (pending_event)
  $814F  55                         LOADR_qimm   ; inline operand = 5
  $8150  C0                         CMPEQ
  $8151  D7 63 81                   JUMPT_abs              $8163
  $8154  AC 03 80                   CALL_abs               $8003 (pre_command_refresh) {bytecode}
 >$8157  0B                         LOADL_quick   ; inline operand = 11
  $8158  72                         ADD_qimm   ; inline operand = 2
  $8159  2B                         STORE_quick   ; inline operand = 11
  $815A  0A                         LOADL_quick   ; inline operand = 10
  $815B  D0                         INC
  $815C  2A                         STORE_quick   ; inline operand = 10
  $815D  0A                         LOADL_quick   ; inline operand = 10
  $815E  5B                         LOADR_qimm   ; inline operand = 11
  $815F  C6                         UCMPLT
  $8160  D7 E3 80                   JUMPT_abs              $80E3
 >$8163  CF                         RETURN

; ============================================================
; sub $8164   (frame_off=+0, body @ $8169)
; ============================================================
  $8169  0C                         LOADL_quick   ; inline operand = 12
  $816A  8F 16                      BYTE_ADD_imm1          +22
  $816C  B0                         DEREF
  $816D  D7 82 81                   JUMPT_abs              $8182
  $8170  0C                         LOADL_quick   ; inline operand = 12
  $8171  8F 13                      BYTE_ADD_imm1          +19
  $8173  B3                         PUSHL
  $8174  40                         LOADL_qimm   ; inline operand = 0
  $8175  D4                         BYTE_POPSTORE
  $8176  0C                         LOADL_quick   ; inline operand = 12
  $8177  8F 14                      BYTE_ADD_imm1          +20
  $8179  B3                         PUSHL
  $817A  40                         LOADL_qimm   ; inline operand = 0
  $817B  D4                         BYTE_POPSTORE
  $817C  0C                         LOADL_quick   ; inline operand = 12
  $817D  8F 12                      BYTE_ADD_imm1          +18
  $817F  B3                         PUSHL
  $8180  40                         LOADL_qimm   ; inline operand = 0
  $8181  D4                         BYTE_POPSTORE
 >$8182  CF                         RETURN

; ============================================================
; sub $8183   (frame_off=+0, body @ $8188)
; ============================================================
  $8188  0C                         LOADL_quick   ; inline operand = 12
  $8189  8F 11                      BYTE_ADD_imm1          +17
  $818B  D3                         BYTE_DEREF
  $818C  8B 3F                      BYTE_LOADR_imm1        +63
  $818E  DA                         AND
  $818F  53                         LOADR_qimm   ; inline operand = 3
  $8190  C0                         CMPEQ
  $8191  D7 B0 81                   JUMPT_abs              $81B0
  $8194  0C                         LOADL_quick   ; inline operand = 12
  $8195  8F 11                      BYTE_ADD_imm1          +17
  $8197  D3                         BYTE_DEREF
  $8198  8B 3F                      BYTE_LOADR_imm1        +63
  $819A  DA                         AND
  $819B  56                         LOADR_qimm   ; inline operand = 6
  $819C  C0                         CMPEQ
  $819D  D7 B0 81                   JUMPT_abs              $81B0
  $81A0  0C                         LOADL_quick   ; inline operand = 12
  $81A1  8F 11                      BYTE_ADD_imm1          +17
  $81A3  D3                         BYTE_DEREF
  $81A4  8B 3F                      BYTE_LOADR_imm1        +63
  $81A6  DA                         AND
  $81A7  57                         LOADR_qimm   ; inline operand = 7
  $81A8  C0                         CMPEQ
  $81A9  D7 B0 81                   JUMPT_abs              $81B0
  $81AC  40                         LOADL_qimm   ; inline operand = 0
  $81AD  D6 B1 81                   JUMP_abs               $81B1
 >$81B0  41                         LOADL_qimm   ; inline operand = 1
 >$81B1  CF                         RETURN

; ============================================================
; sub $81B2   (frame_off=-4, body @ $81B7)
; ============================================================
  $81B7  40                         LOADL_qimm   ; inline operand = 0
  $81B8  2B                         STORE_quick   ; inline operand = 11
 >$81B9  0B                         LOADL_quick   ; inline operand = 11
  $81BA  57                         LOADR_qimm   ; inline operand = 7
  $81BB  B5                         MULT
  $81BC  8C E2 77                   LOADR_imm2             $77E2
  $81BF  BB                         ADD
  $81C0  B0                         DEREF
  $81C1  2A                         STORE_quick   ; inline operand = 10
  $81C2  3A                         PUSH_quick   ; inline operand = 10
  $81C3  E9 7F D2 02                CALL_abs_imm1          $D27F (sub_matches_player2) {bytecode}, $02
  $81C7  D8 D4 81                   JUMPF_abs              $81D4
  $81CA  3A                         PUSH_quick   ; inline operand = 10
  $81CB  E9 83 81 02                CALL_abs_imm1          $8183 (is_ruler_or_wanderer) {bytecode}, $02
  $81CF  D8 D4 81                   JUMPF_abs              $81D4
  $81D2  41                         LOADL_qimm   ; inline operand = 1
  $81D3  CF                         RETURN
 >$81D4  0B                         LOADL_quick   ; inline operand = 11
  $81D5  D0                         INC
  $81D6  2B                         STORE_quick   ; inline operand = 11
  $81D7  0B                         LOADL_quick   ; inline operand = 11
  $81D8  52                         LOADR_qimm   ; inline operand = 2
  $81D9  C6                         UCMPLT
  $81DA  D7 B9 81                   JUMPT_abs              $81B9
  $81DD  40                         LOADL_qimm   ; inline operand = 0
  $81DE  CF                         RETURN

; ============================================================
; sub $81DF   (frame_off=-5, body @ $81E4)
; ============================================================
  $81E4  40                         LOADL_qimm   ; inline operand = 0
  $81E5  A9 41 7A                   BYTE_STORE_abs         $7A41 (msgbox_overlay_active)
  $81E8  A4 FD 71                   LOADL_abs              $71FD (resume_flag)
  $81EB  2A                         STORE_quick   ; inline operand = 10
  $81EC  A4 FD 71                   LOADL_abs              $71FD (resume_flag)
  $81EF  D7 F9 81                   JUMPT_abs              $81F9
  $81F2  40                         LOADL_qimm   ; inline operand = 0
  $81F3  A9 FF 71                   BYTE_STORE_abs         $71FF (world_turn_idx)
  $81F6  D6 FD 81                   JUMP_abs               $81FD
 >$81F9  40                         LOADL_qimm   ; inline operand = 0
  $81FA  A8 FD 71                   STORE_abs              $71FD (resume_flag)
 >$81FD  AC 15 CF                   CALL_abs               $CF15 (msgbox_de5c) {bytecode}
  $8200  D6 D1 82                   JUMP_abs               $82D1
 >$8203  40                         LOADL_qimm   ; inline operand = 0
  $8204  A8 B0 7A                   STORE_abs              $7AB0 (suppress_recruit_flag)
  $8207  A5 FF 71                   BYTE_LOADL_abs         $71FF (world_turn_idx)
  $820A  8C 00 72                   LOADR_imm2             $7200
  $820D  BB                         ADD
  $820E  D3                         BYTE_DEREF
  $820F  8B 18                      BYTE_LOADR_imm1        +24
  $8211  B5                         MULT
  $8212  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $8215  BB                         ADD
  $8216  2B                         STORE_quick   ; inline operand = 11
  $8217  A8 B2 7A                   STORE_abs              $7AB2 (cur_prefecture)
  $821A  A5 FF 71                   BYTE_LOADL_abs         $71FF (world_turn_idx)
  $821D  D0                         INC
  $821E  B3                         PUSHL
  $821F  8E C3 9B                   PUSH_imm2              $9BC3 (msg_rotation)
  $8222  E9 82 CB 04                CALL_abs_imm1          $CB82 (draw_format_2x) {bytecode}, $04
  $8226  0A                         LOADL_quick   ; inline operand = 10
  $8227  D8 31 82                   JUMPF_abs              $8231
  $822A  AC 29 D6                   CALL_abs               $D629 (clear_nametable) {bytecode}
  $822D  A4 FD 71                   LOADL_abs              $71FD (resume_flag)
  $8230  2A                         STORE_quick   ; inline operand = 10
 >$8231  40                         LOADL_qimm   ; inline operand = 0
  $8232  A8 08 7A                   STORE_abs              $7A08 (recruit_flag)
  $8235  0B                         LOADL_quick   ; inline operand = 11
  $8236  8F 16                      BYTE_ADD_imm1          +22
  $8238  B0                         DEREF
  $8239  8F 11                      BYTE_ADD_imm1          +17
  $823B  D3                         BYTE_DEREF
  $823C  8B 3F                      BYTE_LOADR_imm1        +63
  $823E  DA                         AND
  $823F  A2 FB FF                   BYTE_STORE_far         $FFFB
  $8242  3B                         PUSH_quick   ; inline operand = 11
  $8243  E9 81 D0 02                CALL_abs_imm1          $D081 (sub_matches_player) {bytecode}, $02
  $8247  D8 6D 82                   JUMPF_abs              $826D
  $824A  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $824D  53                         LOADR_qimm   ; inline operand = 3
  $824E  C0                         CMPEQ
  $824F  D7 62 82                   JUMPT_abs              $8262
  $8252  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $8255  56                         LOADR_qimm   ; inline operand = 6
  $8256  C0                         CMPEQ
  $8257  D7 62 82                   JUMPT_abs              $8262
  $825A  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $825D  57                         LOADR_qimm   ; inline operand = 7
  $825E  C0                         CMPEQ
  $825F  D8 6D 82                   JUMPF_abs              $826D
 >$8262  3B                         PUSH_quick   ; inline operand = 11
  $8263  E9 8C 95 02                CALL_abs_imm1          $958C (run_ruler_menu) {bytecode}, $02
  $8267  AC D5 CE                   CALL_abs               $CED5 (msgbox_de4c) {bytecode}
  $826A  D6 73 82                   JUMP_abs               $8273
 >$826D  8D 17                      BYTE_PUSH_imm1         +23
  $826F  E9 8F 93 02                CALL_abs_imm1          $938F (set_command_and_run) {bytecode}, $02
 >$8273  A5 FA 71                   BYTE_LOADL_abs         $71FA (pending_event)
  $8276  51                         LOADR_qimm   ; inline operand = 1
  $8277  C0                         CMPEQ
  $8278  D8 A5 82                   JUMPF_abs              $82A5
  $827B  8D 15                      BYTE_PUSH_imm1         +21
  $827D  E9 8F 93 02                CALL_abs_imm1          $938F (set_command_and_run) {bytecode}, $02
  $8281  D8 9C 82                   JUMPF_abs              $829C
  $8284  AC B2 81                   CALL_abs               $81B2 (player_controls_leader) {bytecode}
  $8287  D8 90 82                   JUMPF_abs              $8290
 >$828A  AC 03 DD                   CALL_abs               $DD03 (enter_battle_mode) {bytecode}
  $828D  D6 9F 82                   JUMP_abs               $829F
 >$8290  AC 82 E0                   CALL_abs               $E082 (slots7231_any_active) {bytecode}
  $8293  D8 8A 82                   JUMPF_abs              $828A
  $8296  8D 16                      BYTE_PUSH_imm1         +22
  $8298  E9 8F 93 02                CALL_abs_imm1          $938F (set_command_and_run) {bytecode}, $02
 >$829C  AC F6 DC                   CALL_abs               $DCF6 (goto_mode5) {bytecode}
 >$829F  8A FF 00                   LOADL_imm2             $00FF
  $82A2  A9 B4 7A                   BYTE_STORE_abs         $7AB4 (cur_command)
 >$82A5  A5 FA 71                   BYTE_LOADL_abs         $71FA (pending_event)
  $82A8  D8 B9 82                   JUMPF_abs              $82B9
  $82AB  63                         PUSH_qimm   ; inline operand = 3
  $82AC  E9 3B E0 02                CALL_abs_imm1          $E03B (os_run_mode) {bytecode}, $02
  $82B0  A5 FA 71                   BYTE_LOADL_abs         $71FA (pending_event)
  $82B3  D7 B9 82                   JUMPT_abs              $82B9
  $82B6  AC A5 DC                   CALL_abs               $DCA5 (play_scenario_music) {bytecode}
 >$82B9  A5 FA 71                   BYTE_LOADL_abs         $71FA (pending_event)
  $82BC  55                         LOADR_qimm   ; inline operand = 5
  $82BD  C0                         CMPEQ
  $82BE  D8 C2 82                   JUMPF_abs              $82C2
  $82C1  CF                         RETURN
 >$82C2  AC 03 80                   CALL_abs               $8003 (pre_command_refresh) {bytecode}
  $82C5  3B                         PUSH_quick   ; inline operand = 11
  $82C6  E9 64 81 02                CALL_abs_imm1          $8164 (clear_empty_pref_stats) {bytecode}, $02
  $82CA  A5 FF 71                   BYTE_LOADL_abs         $71FF (world_turn_idx)
  $82CD  D0                         INC
  $82CE  A9 FF 71                   BYTE_STORE_abs         $71FF (world_turn_idx)
 >$82D1  A5 FF 71                   BYTE_LOADL_abs         $71FF (world_turn_idx)
  $82D4  8B 31                      BYTE_LOADR_imm1        +49
  $82D6  C6                         UCMPLT
  $82D7  D7 03 82                   JUMPT_abs              $8203
  $82DA  AC D5 CE                   CALL_abs               $CED5 (msgbox_de4c) {bytecode}
  $82DD  AC B4 80                   CALL_abs               $80B4 (count_active_rulers) {bytecode}
  $82E0  D8 E8 82                   JUMPF_abs              $82E8
  $82E3  3A                         PUSH_quick   ; inline operand = 10
  $82E4  E9 D6 80 02                CALL_abs_imm1          $80D6 (run_ruler_turns) {bytecode}, $02
 >$82E8  CF                         RETURN

; ============================================================
; sub $82E9   (frame_off=-2, body @ $82EE)
; ============================================================
  $82EE  A4 CC 79                   LOADL_abs              $79CC (blink_callback)
  $82F1  2B                         STORE_quick   ; inline operand = 11
  $82F2  40                         LOADL_qimm   ; inline operand = 0
  $82F3  A8 CC 79                   STORE_abs              $79CC (blink_callback)
  $82F6  3D                         PUSH_quick   ; inline operand = 13
  $82F7  3C                         PUSH_quick   ; inline operand = 12
  $82F8  E9 3A C4 04                CALL_abs_imm1          $C43A (set_cursor_xy) {bytecode}, $04
  $82FC  8E DD 9B                   PUSH_imm2              $9BDD (msg_push_any_button)
  $82FF  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
 >$8303  AC 90 C1                   CALL_abs               $C190 (input_pending) {bytecode}
  $8306  D8 03 83                   JUMPF_abs              $8303
  $8309  0B                         LOADL_quick   ; inline operand = 11
  $830A  A8 CC 79                   STORE_abs              $79CC (blink_callback)
  $830D  CF                         RETURN

; ============================================================
; sub $830E   (frame_off=-4, body @ $8313)
; ============================================================
  $8313  0C                         LOADL_quick   ; inline operand = 12
  $8314  8F 11                      BYTE_ADD_imm1          +17
  $8316  D3                         BYTE_DEREF
  $8317  8B 3F                      BYTE_LOADR_imm1        +63
  $8319  DA                         AND
  $831A  A2 FF FF                   BYTE_STORE_far         $FFFF
  $831D  0C                         LOADL_quick   ; inline operand = 12
  $831E  74                         ADD_qimm   ; inline operand = 4
  $831F  D3                         BYTE_DEREF
  $8320  8B 18                      BYTE_LOADR_imm1        +24
  $8322  B5                         MULT
  $8323  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $8326  BB                         ADD
  $8327  2A                         STORE_quick   ; inline operand = 10
  $8328  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $832B  8B 21                      BYTE_LOADR_imm1        +33
  $832D  C0                         CMPEQ
  $832E  D8 50 83                   JUMPF_abs              $8350
  $8331  0A                         LOADL_quick   ; inline operand = 10
  $8332  8F 16                      BYTE_ADD_imm1          +22
  $8334  B0                         DEREF
  $8335  D8 4C 83                   JUMPF_abs              $834C
  $8338  0A                         LOADL_quick   ; inline operand = 10
  $8339  8F 16                      BYTE_ADD_imm1          +22
  $833B  B0                         DEREF
  $833C  73                         ADD_qimm   ; inline operand = 3
  $833D  D3                         BYTE_DEREF
  $833E  8B 12                      BYTE_LOADR_imm1        +18
  $8340  B5                         MULT
  $8341  8C 16 60                   LOADR_imm2             $6016
  $8344  BB                         ADD
  $8345  D3                         BYTE_DEREF
  $8346  8B 3F                      BYTE_LOADR_imm1        +63
  $8348  DA                         AND
  $8349  D8 50 83                   JUMPF_abs              $8350
 >$834C  8A D4 9B                   LOADL_imm2             $9BD4 (msg_prisoner)
  $834F  CF                         RETURN
 >$8350  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8353  8B 10                      BYTE_LOADR_imm1        +16
  $8355  DA                         AND
  $8356  D8 76 83                   JUMPF_abs              $8376
  $8359  89 16                      BYTE_LOADL_imm1        +22
  $835B  A2 FE FF                   BYTE_STORE_far         $FFFE
  $835E  8A CF 00                   LOADL_imm2             $00CF
  $8361  D6 6B 83                   JUMP_abs               $836B
 >$8364  48                         LOADL_qimm   ; inline operand = 8
  $8365  A2 FE FF                   BYTE_STORE_far         $FFFE
  $8368  8A DF 00                   LOADL_imm2             $00DF
 >$836B  CD                         SWAP
  $836C  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $836F  DA                         AND
  $8370  A2 FF FF                   BYTE_STORE_far         $FFFF
  $8373  D6 83 83                   JUMP_abs               $8383
 >$8376  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8379  8B 20                      BYTE_LOADR_imm1        +32
  $837B  DA                         AND
  $837C  D7 64 83                   JUMPT_abs              $8364
  $837F  40                         LOADL_qimm   ; inline operand = 0
  $8380  A2 FE FF                   BYTE_STORE_far         $FFFE
 >$8383  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $8386  B3                         PUSHL
  $8387  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $838A  B4                         POPR
  $838B  BB                         ADD
  $838C  D2                         LSHIFT1
  $838D  8C 5C F3                   LOADR_imm2             $F35C (tbl_officer_fate_msg)
  $8390  BB                         ADD
  $8391  B0                         DEREF
  $8392  CF                         RETURN

; ============================================================
; sub $8393   (frame_off=-6, body @ $8398)
; ============================================================
  $8398  0C                         LOADL_quick   ; inline operand = 12
  $8399  D1                         DEC
  $839A  D2                         LSHIFT1
  $839B  8C B6 7A                   LOADR_imm2             $7AB6
  $839E  BB                         ADD
  $839F  B0                         DEREF
  $83A0  29                         STORE_quick   ; inline operand = 9
  $83A1  0C                         LOADL_quick   ; inline operand = 12
  $83A2  D1                         DEC
  $83A3  5D                         LOADR_qimm   ; inline operand = 13
  $83A4  BA                         UMOD
  $83A5  2C                         STORE_quick   ; inline operand = 12
  $83A6  0C                         LOADL_quick   ; inline operand = 12
  $83A7  75                         ADD_qimm   ; inline operand = 5
  $83A8  B3                         PUSHL
  $83A9  64                         PUSH_qimm   ; inline operand = 4
  $83AA  E9 3A C4 04                CALL_abs_imm1          $C43A (set_cursor_xy) {bytecode}, $04
  $83AE  09                         LOADL_quick   ; inline operand = 9
  $83AF  D8 B8 83                   JUMPF_abs              $83B8
  $83B2  8E ED 9B                   PUSH_imm2              $9BED
  $83B5  D6 BB 83                   JUMP_abs               $83BB
 >$83B8  8E F3 9B                   PUSH_imm2              $9BF3
 >$83BB  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
  $83BF  CF                         RETURN

; ============================================================
; sub $83C0   (frame_off=-6, body @ $83C5)
; ============================================================
  $83C5  AC B9 CF                   CALL_abs               $CFB9 (clear_status_line) {bytecode}
  $83C8  8E F5 9B                   PUSH_imm2              $9BF5 (msg_men_bod)
  $83CB  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
  $83CF  40                         LOADL_qimm   ; inline operand = 0
  $83D0  2B                         STORE_quick   ; inline operand = 11
  $83D1  45                         LOADL_qimm   ; inline operand = 5
  $83D2  2A                         STORE_quick   ; inline operand = 10
  $83D3  D6 1A 84                   JUMP_abs               $841A
 >$83D6  0C                         LOADL_quick   ; inline operand = 12
  $83D7  B0                         DEREF
  $83D8  29                         STORE_quick   ; inline operand = 9
  $83D9  0B                         LOADL_quick   ; inline operand = 11
  $83DA  51                         LOADR_qimm   ; inline operand = 1
  $83DB  DA                         AND
  $83DC  D8 E3 83                   JUMPF_abs              $83E3
  $83DF  42                         LOADL_qimm   ; inline operand = 2
  $83E0  D6 E4 83                   JUMP_abs               $83E4
 >$83E3  40                         LOADL_qimm   ; inline operand = 0
 >$83E4  B3                         PUSHL
  $83E5  E9 A7 C6 02                CALL_abs_imm1          $C6A7 (draw_fmt_de18) {bytecode}, $02
  $83E9  3A                         PUSH_quick   ; inline operand = 10
  $83EA  65                         PUSH_qimm   ; inline operand = 5
  $83EB  E9 3A C4 04                CALL_abs_imm1          $C43A (set_cursor_xy) {bytecode}, $04
  $83EF  09                         LOADL_quick   ; inline operand = 9
  $83F0  75                         ADD_qimm   ; inline operand = 5
  $83F1  D3                         BYTE_DEREF
  $83F2  B3                         PUSHL
  $83F3  09                         LOADL_quick   ; inline operand = 9
  $83F4  8F 10                      BYTE_ADD_imm1          +16
  $83F6  D3                         BYTE_DEREF
  $83F7  B3                         PUSHL
  $83F8  39                         PUSH_quick   ; inline operand = 9
  $83F9  E9 B8 D1 02                CALL_abs_imm1          $D1B8 (load_char_record) {bytecode}, $02
  $83FD  B3                         PUSHL
  $83FE  8E 05 9C                   PUSH_imm2              $9C05
  $8401  E9 87 C6 08                CALL_abs_imm1          $C687 (draw_format) {bytecode}, $08
  $8405  0C                         LOADL_quick   ; inline operand = 12
  $8406  72                         ADD_qimm   ; inline operand = 2
  $8407  2C                         STORE_quick   ; inline operand = 12
  $8408  0D                         LOADL_quick   ; inline operand = 13
  $8409  D0                         INC
  $840A  2D                         STORE_quick   ; inline operand = 13
  $840B  0E                         LOADL_quick   ; inline operand = 14
  $840C  D1                         DEC
  $840D  2E                         STORE_quick   ; inline operand = 14
  $840E  0E                         LOADL_quick   ; inline operand = 14
  $840F  D8 20 84                   JUMPF_abs              $8420
  $8412  0B                         LOADL_quick   ; inline operand = 11
  $8413  D0                         INC
  $8414  2B                         STORE_quick   ; inline operand = 11
  $8415  D1                         DEC
  $8416  0A                         LOADL_quick   ; inline operand = 10
  $8417  D0                         INC
  $8418  2A                         STORE_quick   ; inline operand = 10
  $8419  D1                         DEC
 >$841A  0B                         LOADL_quick   ; inline operand = 11
  $841B  5D                         LOADR_qimm   ; inline operand = 13
  $841C  C6                         UCMPLT
  $841D  D7 D6 83                   JUMPT_abs              $83D6
 >$8420  A4 FC 7A                   LOADL_abs              $7AFC (list_page_max)
  $8423  D0                         INC
  $8424  B3                         PUSHL
  $8425  A4 FE 7A                   LOADL_abs              $7AFE (list_page)
  $8428  D0                         INC
  $8429  B3                         PUSHL
  $842A  8E 15 9C                   PUSH_imm2              $9C15
  $842D  E9 87 C6 06                CALL_abs_imm1          $C687 (draw_format) {bytecode}, $06
  $8431  CF                         RETURN

; ============================================================
; sub $8432   (frame_off=-4, body @ $8437)
; ============================================================
  $8437  AC B9 CF                   CALL_abs               $CFB9 (clear_status_line) {bytecode}
  $843A  8E 25 9C                   PUSH_imm2              $9C25
  $843D  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
  $8441  40                         LOADL_qimm   ; inline operand = 0
  $8442  2B                         STORE_quick   ; inline operand = 11
  $8443  45                         LOADL_qimm   ; inline operand = 5
  $8444  2A                         STORE_quick   ; inline operand = 10
  $8445  D6 AD 84                   JUMP_abs               $84AD
 >$8448  3D                         PUSH_quick   ; inline operand = 13
  $8449  E9 93 83 02                CALL_abs_imm1          $8393 (draw_supply_marker) {bytecode}, $02
  $844D  0B                         LOADL_quick   ; inline operand = 11
  $844E  51                         LOADR_qimm   ; inline operand = 1
  $844F  DA                         AND
  $8450  D8 57 84                   JUMPF_abs              $8457
  $8453  42                         LOADL_qimm   ; inline operand = 2
  $8454  D6 58 84                   JUMP_abs               $8458
 >$8457  40                         LOADL_qimm   ; inline operand = 0
 >$8458  B3                         PUSHL
  $8459  E9 A7 C6 02                CALL_abs_imm1          $C6A7 (draw_fmt_de18) {bytecode}, $02
  $845D  3A                         PUSH_quick   ; inline operand = 10
  $845E  65                         PUSH_qimm   ; inline operand = 5
  $845F  E9 3A C4 04                CALL_abs_imm1          $C43A (set_cursor_xy) {bytecode}, $04
  $8463  0C                         LOADL_quick   ; inline operand = 12
  $8464  B0                         DEREF
  $8465  8F 10                      BYTE_ADD_imm1          +16
  $8467  D3                         BYTE_DEREF
  $8468  B3                         PUSHL
  $8469  0C                         LOADL_quick   ; inline operand = 12
  $846A  B0                         DEREF
  $846B  B3                         PUSHL
  $846C  E9 B8 D1 02                CALL_abs_imm1          $D1B8 (load_char_record) {bytecode}, $02
  $8470  B3                         PUSHL
  $8471  8E 31 9C                   PUSH_imm2              $9C31
  $8474  E9 87 C6 06                CALL_abs_imm1          $C687 (draw_format) {bytecode}, $06
  $8478  0C                         LOADL_quick   ; inline operand = 12
  $8479  B0                         DEREF
  $847A  8F 11                      BYTE_ADD_imm1          +17
  $847C  D3                         BYTE_DEREF
  $847D  8B 40                      BYTE_LOADR_imm1        +64
  $847F  DA                         AND
  $8480  D8 96 84                   JUMPF_abs              $8496
  $8483  8E F3 00                   PUSH_imm2              $00F3
  $8486  8E 99 AE                   PUSH_imm2              $AE99
  $8489  8E 98 AE                   PUSH_imm2              $AE98
  $848C  61                         PUSH_qimm   ; inline operand = 1
  $848D  61                         PUSH_qimm   ; inline operand = 1
  $848E  3A                         PUSH_quick   ; inline operand = 10
  $848F  8D 1C                      BYTE_PUSH_imm1         +28
  $8491  68                         PUSH_qimm   ; inline operand = 8
  $8492  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
 >$8496  0E                         LOADL_quick   ; inline operand = 14
  $8497  D1                         DEC
  $8498  2E                         STORE_quick   ; inline operand = 14
  $8499  0D                         LOADL_quick   ; inline operand = 13
  $849A  D0                         INC
  $849B  2D                         STORE_quick   ; inline operand = 13
  $849C  0E                         LOADL_quick   ; inline operand = 14
  $849D  50                         LOADR_qimm   ; inline operand = 0
  $849E  C7                         UCMPLE
  $849F  D7 B3 84                   JUMPT_abs              $84B3
  $84A2  0C                         LOADL_quick   ; inline operand = 12
  $84A3  72                         ADD_qimm   ; inline operand = 2
  $84A4  2C                         STORE_quick   ; inline operand = 12
  $84A5  0B                         LOADL_quick   ; inline operand = 11
  $84A6  D0                         INC
  $84A7  2B                         STORE_quick   ; inline operand = 11
  $84A8  D1                         DEC
  $84A9  0A                         LOADL_quick   ; inline operand = 10
  $84AA  D0                         INC
  $84AB  2A                         STORE_quick   ; inline operand = 10
  $84AC  D1                         DEC
 >$84AD  0B                         LOADL_quick   ; inline operand = 11
  $84AE  5D                         LOADR_qimm   ; inline operand = 13
  $84AF  C6                         UCMPLT
  $84B0  D7 48 84                   JUMPT_abs              $8448
 >$84B3  A4 FC 7A                   LOADL_abs              $7AFC (list_page_max)
  $84B6  D0                         INC
  $84B7  B3                         PUSHL
  $84B8  A4 FE 7A                   LOADL_abs              $7AFE (list_page)
  $84BB  D0                         INC
  $84BC  B3                         PUSHL
  $84BD  8E 40 9C                   PUSH_imm2              $9C40
  $84C0  E9 87 C6 06                CALL_abs_imm1          $C687 (draw_format) {bytecode}, $06
  $84C4  CF                         RETURN

; ============================================================
; sub $84C5   (frame_off=-7, body @ $84CA)
; ============================================================
  $84CA  AC B9 CF                   CALL_abs               $CFB9 (clear_status_line) {bytecode}
  $84CD  8E 50 9C                   PUSH_imm2              $9C50 (msg_loyalty)
  $84D0  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
  $84D4  40                         LOADL_qimm   ; inline operand = 0
  $84D5  2B                         STORE_quick   ; inline operand = 11
  $84D6  45                         LOADL_qimm   ; inline operand = 5
  $84D7  2A                         STORE_quick   ; inline operand = 10
  $84D8  D6 61 85                   JUMP_abs               $8561
 >$84DB  0B                         LOADL_quick   ; inline operand = 11
  $84DC  51                         LOADR_qimm   ; inline operand = 1
  $84DD  DA                         AND
  $84DE  D8 E5 84                   JUMPF_abs              $84E5
  $84E1  42                         LOADL_qimm   ; inline operand = 2
  $84E2  D6 E6 84                   JUMP_abs               $84E6
 >$84E5  40                         LOADL_qimm   ; inline operand = 0
 >$84E6  B3                         PUSHL
  $84E7  E9 A7 C6 02                CALL_abs_imm1          $C6A7 (draw_fmt_de18) {bytecode}, $02
  $84EB  3A                         PUSH_quick   ; inline operand = 10
  $84EC  65                         PUSH_qimm   ; inline operand = 5
  $84ED  E9 3A C4 04                CALL_abs_imm1          $C43A (set_cursor_xy) {bytecode}, $04
  $84F1  0C                         LOADL_quick   ; inline operand = 12
  $84F2  B0                         DEREF
  $84F3  85 F9                      STORE_near             $F9
  $84F5  81 F9                      LOADL_near             $F9
  $84F7  8F 11                      BYTE_ADD_imm1          +17
  $84F9  D3                         BYTE_DEREF
  $84FA  8B 3F                      BYTE_LOADR_imm1        +63
  $84FC  DA                         AND
  $84FD  53                         LOADR_qimm   ; inline operand = 3
  $84FE  C0                         CMPEQ
  $84FF  D7 0D 85                   JUMPT_abs              $850D
  $8502  81 F9                      LOADL_near             $F9
  $8504  8F 11                      BYTE_ADD_imm1          +17
  $8506  D3                         BYTE_DEREF
  $8507  8B 3F                      BYTE_LOADR_imm1        +63
  $8509  DA                         AND
  $850A  D7 1E 85                   JUMPT_abs              $851E
 >$850D  87 F9                      PUSH_near              $F9
  $850F  E9 B8 D1 02                CALL_abs_imm1          $D1B8 (load_char_record) {bytecode}, $02
  $8513  B3                         PUSHL
  $8514  8E 60 9C                   PUSH_imm2              $9C60
  $8517  E9 87 C6 04                CALL_abs_imm1          $C687 (draw_format) {bytecode}, $04
  $851B  D6 4A 85                   JUMP_abs               $854A
 >$851E  81 F9                      LOADL_near             $F9
  $8520  7D                         ADD_qimm   ; inline operand = 13
  $8521  D3                         BYTE_DEREF
  $8522  A2 FB FF                   BYTE_STORE_far         $FFFB
  $8525  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $8528  B3                         PUSHL
  $8529  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $852C  8B 28                      BYTE_LOADR_imm1        +40
  $852E  C6                         UCMPLT
  $852F  D8 38 85                   JUMPF_abs              $8538
  $8532  8A 7F 9C                   LOADL_imm2             $9C7F
  $8535  D6 3B 85                   JUMP_abs               $853B
 >$8538  8A 81 9C                   LOADL_imm2             $9C81
 >$853B  B3                         PUSHL
  $853C  87 F9                      PUSH_near              $F9
  $853E  E9 B8 D1 02                CALL_abs_imm1          $D1B8 (load_char_record) {bytecode}, $02
  $8542  B3                         PUSHL
  $8543  8E 6D 9C                   PUSH_imm2              $9C6D
  $8546  E9 87 C6 08                CALL_abs_imm1          $C687 (draw_format) {bytecode}, $08
 >$854A  0E                         LOADL_quick   ; inline operand = 14
  $854B  D1                         DEC
  $854C  2E                         STORE_quick   ; inline operand = 14
  $854D  0D                         LOADL_quick   ; inline operand = 13
  $854E  D0                         INC
  $854F  2D                         STORE_quick   ; inline operand = 13
  $8550  0E                         LOADL_quick   ; inline operand = 14
  $8551  50                         LOADR_qimm   ; inline operand = 0
  $8552  C7                         UCMPLE
  $8553  D7 67 85                   JUMPT_abs              $8567
  $8556  0C                         LOADL_quick   ; inline operand = 12
  $8557  72                         ADD_qimm   ; inline operand = 2
  $8558  2C                         STORE_quick   ; inline operand = 12
  $8559  0B                         LOADL_quick   ; inline operand = 11
  $855A  D0                         INC
  $855B  2B                         STORE_quick   ; inline operand = 11
  $855C  D1                         DEC
  $855D  0A                         LOADL_quick   ; inline operand = 10
  $855E  D0                         INC
  $855F  2A                         STORE_quick   ; inline operand = 10
  $8560  D1                         DEC
 >$8561  0B                         LOADL_quick   ; inline operand = 11
  $8562  5D                         LOADR_qimm   ; inline operand = 13
  $8563  C6                         UCMPLT
  $8564  D7 DB 84                   JUMPT_abs              $84DB
 >$8567  A4 FC 7A                   LOADL_abs              $7AFC (list_page_max)
  $856A  D0                         INC
  $856B  B3                         PUSHL
  $856C  A4 FE 7A                   LOADL_abs              $7AFE (list_page)
  $856F  D0                         INC
  $8570  B3                         PUSHL
  $8571  8E 83 9C                   PUSH_imm2              $9C83
  $8574  E9 87 C6 06                CALL_abs_imm1          $C687 (draw_format) {bytecode}, $06
  $8578  CF                         RETURN

; ============================================================
; sub $8579   (frame_off=-1, body @ $857E)
; ============================================================
  $857E  0C                         LOADL_quick   ; inline operand = 12
  $857F  8F 11                      BYTE_ADD_imm1          +17
  $8581  D3                         BYTE_DEREF
  $8582  8B 40                      BYTE_LOADR_imm1        +64
  $8584  DA                         AND
  $8585  D8 9B 85                   JUMPF_abs              $859B
  $8588  8E F3 00                   PUSH_imm2              $00F3
  $858B  8E 3C A5                   PUSH_imm2              $A53C
  $858E  8E 38 A5                   PUSH_imm2              $A538
  $8591  62                         PUSH_qimm   ; inline operand = 2
  $8592  62                         PUSH_qimm   ; inline operand = 2
  $8593  6A                         PUSH_qimm   ; inline operand = 10
  $8594  8D 10                      BYTE_PUSH_imm1         +16
  $8596  68                         PUSH_qimm   ; inline operand = 8
  $8597  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
 >$859B  61                         PUSH_qimm   ; inline operand = 1
  $859C  DE FF FF                   LEAL_far               $FFFF
  $859F  B3                         PUSHL
  $85A0  0C                         LOADL_quick   ; inline operand = 12
  $85A1  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $85A4  BC                         SUB
  $85A5  8B 12                      BYTE_LOADR_imm1        +18
  $85A7  B8                         UDIV
  $85A8  8B 18                      BYTE_LOADR_imm1        +24
  $85AA  B5                         MULT
  $85AB  8C 17 80                   LOADR_imm2             $8017
  $85AE  BB                         ADD
  $85AF  B3                         PUSHL
  $85B0  8E FB 00                   PUSH_imm2              $00FB
  $85B3  61                         PUSH_qimm   ; inline operand = 1
  $85B4  E9 DC F2 0A                CALL_abs_imm1          $F2DC (memcpy_banked) {native}, $0A
  $85B8  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $85BB  8B 40                      BYTE_LOADR_imm1        +64
  $85BD  DA                         AND
  $85BE  D8 D4 85                   JUMPF_abs              $85D4
  $85C1  8E F3 00                   PUSH_imm2              $00F3
  $85C4  8E 44 A5                   PUSH_imm2              $A544
  $85C7  8E 40 A5                   PUSH_imm2              $A540
  $85CA  62                         PUSH_qimm   ; inline operand = 2
  $85CB  62                         PUSH_qimm   ; inline operand = 2
  $85CC  6A                         PUSH_qimm   ; inline operand = 10
  $85CD  8D 13                      BYTE_PUSH_imm1         +19
  $85CF  68                         PUSH_qimm   ; inline operand = 8
  $85D0  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
 >$85D4  CF                         RETURN

; ============================================================
; sub $85D5   (frame_off=-3, body @ $85DA)
; ============================================================
  $85DA  8E 93 9C                   PUSH_imm2              $9C93
  $85DD  E9 B5 C7 02                CALL_abs_imm1          $C7B5 (render_text_2x) {bytecode}, $02
  $85E1  0C                         LOADL_quick   ; inline operand = 12
  $85E2  8F 15                      BYTE_ADD_imm1          +21
  $85E4  D3                         BYTE_DEREF
  $85E5  A2 FF FF                   BYTE_STORE_far         $FFFF
  $85E8  3C                         PUSH_quick   ; inline operand = 12
  $85E9  8E 29 A0                   PUSH_imm2              $A029
  $85EC  8E F0 00                   PUSH_imm2              $00F0
  $85EF  62                         PUSH_qimm   ; inline operand = 2
  $85F0  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $85F4  A2 FE FF                   BYTE_STORE_far         $FFFE
  $85F7  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $85FA  57                         LOADR_qimm   ; inline operand = 7
  $85FB  DA                         AND
  $85FC  D8 3C 86                   JUMPF_abs              $863C
  $85FF  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8602  8B 18                      BYTE_LOADR_imm1        +24
  $8604  DA                         AND
  $8605  53                         LOADR_qimm   ; inline operand = 3
  $8606  BE                         URSHIFT
  $8607  73                         ADD_qimm   ; inline operand = 3
  $8608  D2                         LSHIFT1
  $8609  D2                         LSHIFT1
  $860A  A2 FD FF                   BYTE_STORE_far         $FFFD
  $860D  8E F3 00                   PUSH_imm2              $00F3
  $8610  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $8613  8C 30 A4                   LOADR_imm2             $A430
  $8616  BB                         ADD
  $8617  B3                         PUSHL
  $8618  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $861B  8C D8 A3                   LOADR_imm2             $A3D8
  $861E  BB                         ADD
  $861F  B3                         PUSHL
  $8620  62                         PUSH_qimm   ; inline operand = 2
  $8621  62                         PUSH_qimm   ; inline operand = 2
  $8622  67                         PUSH_qimm   ; inline operand = 7
  $8623  68                         PUSH_qimm   ; inline operand = 8
  $8624  68                         PUSH_qimm   ; inline operand = 8
  $8625  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $8629  67                         PUSH_qimm   ; inline operand = 7
  $862A  6A                         PUSH_qimm   ; inline operand = 10
  $862B  E9 FB C6 04                CALL_abs_imm1          $C6FB (set_cursor_clamped) {bytecode}, $04
  $862F  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8632  57                         LOADR_qimm   ; inline operand = 7
  $8633  DA                         AND
  $8634  B3                         PUSHL
  $8635  8E 98 9C                   PUSH_imm2              $9C98
  $8638  E9 82 CB 04                CALL_abs_imm1          $CB82 (draw_format_2x) {bytecode}, $04
 >$863C  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $863F  8B 40                      BYTE_LOADR_imm1        +64
  $8641  DA                         AND
  $8642  D8 57 86                   JUMPF_abs              $8657
  $8645  8E F3 00                   PUSH_imm2              $00F3
  $8648  8E 9C A4                   PUSH_imm2              $A49C
  $864B  8E 98 A4                   PUSH_imm2              $A498
  $864E  62                         PUSH_qimm   ; inline operand = 2
  $864F  62                         PUSH_qimm   ; inline operand = 2
  $8650  67                         PUSH_qimm   ; inline operand = 7
  $8651  66                         PUSH_qimm   ; inline operand = 6
  $8652  68                         PUSH_qimm   ; inline operand = 8
  $8653  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
 >$8657  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $865A  51                         LOADR_qimm   ; inline operand = 1
  $865B  DA                         AND
  $865C  D8 71 86                   JUMPF_abs              $8671
  $865F  8E F3 00                   PUSH_imm2              $00F3
  $8662  8E 94 A4                   PUSH_imm2              $A494
  $8665  8E 90 A4                   PUSH_imm2              $A490
  $8668  62                         PUSH_qimm   ; inline operand = 2
  $8669  62                         PUSH_qimm   ; inline operand = 2
  $866A  67                         PUSH_qimm   ; inline operand = 7
  $866B  64                         PUSH_qimm   ; inline operand = 4
  $866C  68                         PUSH_qimm   ; inline operand = 8
  $866D  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
 >$8671  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $8674  52                         LOADR_qimm   ; inline operand = 2
  $8675  DA                         AND
  $8676  D8 8B 86                   JUMPF_abs              $868B
  $8679  8E F3 00                   PUSH_imm2              $00F3
  $867C  8E 8C A4                   PUSH_imm2              $A48C
  $867F  8E 88 A4                   PUSH_imm2              $A488
  $8682  62                         PUSH_qimm   ; inline operand = 2
  $8683  62                         PUSH_qimm   ; inline operand = 2
  $8684  67                         PUSH_qimm   ; inline operand = 7
  $8685  62                         PUSH_qimm   ; inline operand = 2
  $8686  68                         PUSH_qimm   ; inline operand = 8
  $8687  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
 >$868B  CF                         RETURN

; ============================================================
; sub $868C   (frame_off=-2, body @ $8691)
; ============================================================
  $8691  60                         PUSH_qimm   ; inline operand = 0
  $8692  60                         PUSH_qimm   ; inline operand = 0
  $8693  66                         PUSH_qimm   ; inline operand = 6
  $8694  69                         PUSH_qimm   ; inline operand = 9
  $8695  63                         PUSH_qimm   ; inline operand = 3
  $8696  62                         PUSH_qimm   ; inline operand = 2
  $8697  67                         PUSH_qimm   ; inline operand = 7
  $8698  E9 3F EE 0E                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0E
  $869C  60                         PUSH_qimm   ; inline operand = 0
  $869D  60                         PUSH_qimm   ; inline operand = 0
  $869E  66                         PUSH_qimm   ; inline operand = 6
  $869F  8D 12                      BYTE_PUSH_imm1         +18
  $86A1  63                         PUSH_qimm   ; inline operand = 3
  $86A2  6C                         PUSH_qimm   ; inline operand = 12
  $86A3  67                         PUSH_qimm   ; inline operand = 7
  $86A4  E9 3F EE 0E                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0E
  $86A8  60                         PUSH_qimm   ; inline operand = 0
  $86A9  8E E8 00                   PUSH_imm2              $00E8
  $86AC  61                         PUSH_qimm   ; inline operand = 1
  $86AD  8D 12                      BYTE_PUSH_imm1         +18
  $86AF  69                         PUSH_qimm   ; inline operand = 9
  $86B0  6C                         PUSH_qimm   ; inline operand = 12
  $86B1  67                         PUSH_qimm   ; inline operand = 7
  $86B2  E9 3F EE 0E                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0E
  $86B6  61                         PUSH_qimm   ; inline operand = 1
  $86B7  8E 20 AD                   PUSH_imm2              $AD20
  $86BA  8E F0 00                   PUSH_imm2              $00F0
  $86BD  62                         PUSH_qimm   ; inline operand = 2
  $86BE  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $86C2  0C                         LOADL_quick   ; inline operand = 12
  $86C3  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $86C6  BC                         SUB
  $86C7  8B 18                      BYTE_LOADR_imm1        +24
  $86C9  B8                         UDIV
  $86CA  D0                         INC
  $86CB  B3                         PUSHL
  $86CC  8E 9B 9C                   PUSH_imm2              $9C9B
  $86CF  E9 87 C6 04                CALL_abs_imm1          $C687 (draw_format) {bytecode}, $04
  $86D3  3C                         PUSH_quick   ; inline operand = 12
  $86D4  60                         PUSH_qimm   ; inline operand = 0
  $86D5  65                         PUSH_qimm   ; inline operand = 5
  $86D6  65                         PUSH_qimm   ; inline operand = 5
  $86D7  E9 34 D1 08                CALL_abs_imm1          $D134 (draw_prefecture_tiles) {bytecode}, $08
  $86DB  0C                         LOADL_quick   ; inline operand = 12
  $86DC  8F 16                      BYTE_ADD_imm1          +22
  $86DE  B0                         DEREF
  $86DF  D8 45 87                   JUMPF_abs              $8745
  $86E2  60                         PUSH_qimm   ; inline operand = 0
  $86E3  8E E8 00                   PUSH_imm2              $00E8
  $86E6  61                         PUSH_qimm   ; inline operand = 1
  $86E7  6B                         PUSH_qimm   ; inline operand = 11
  $86E8  63                         PUSH_qimm   ; inline operand = 3
  $86E9  8D 12                      BYTE_PUSH_imm1         +18
  $86EB  67                         PUSH_qimm   ; inline operand = 7
  $86EC  E9 3F EE 0E                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0E
  $86F0  8E AA 9C                   PUSH_imm2              $9CAA (msg_ruler)
  $86F3  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
  $86F7  3C                         PUSH_quick   ; inline operand = 12
  $86F8  E9 FD CF 02                CALL_abs_imm1          $CFFD (subordinate_field3) {bytecode}, $02
  $86FC  8B 12                      BYTE_LOADR_imm1        +18
  $86FE  B5                         MULT
  $86FF  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $8702  BB                         ADD
  $8703  2B                         STORE_quick   ; inline operand = 11
  $8704  3B                         PUSH_quick   ; inline operand = 11
  $8705  60                         PUSH_qimm   ; inline operand = 0
  $8706  64                         PUSH_qimm   ; inline operand = 4
  $8707  8D 13                      BYTE_PUSH_imm1         +19
  $8709  E9 0A D5 08                CALL_abs_imm1          $D50A (draw_char_tiles) {bytecode}, $08
  $870D  60                         PUSH_qimm   ; inline operand = 0
  $870E  8E E8 00                   PUSH_imm2              $00E8
  $8711  61                         PUSH_qimm   ; inline operand = 1
  $8712  6B                         PUSH_qimm   ; inline operand = 11
  $8713  66                         PUSH_qimm   ; inline operand = 6
  $8714  8D 12                      BYTE_PUSH_imm1         +18
  $8716  67                         PUSH_qimm   ; inline operand = 7
  $8717  E9 3F EE 0E                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0E
  $871B  8E B4 9C                   PUSH_imm2              $9CB4 (msg_owner)
  $871E  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
  $8722  0C                         LOADL_quick   ; inline operand = 12
  $8723  8F 16                      BYTE_ADD_imm1          +22
  $8725  B0                         DEREF
  $8726  2B                         STORE_quick   ; inline operand = 11
  $8727  3B                         PUSH_quick   ; inline operand = 11
  $8728  60                         PUSH_qimm   ; inline operand = 0
  $8729  67                         PUSH_qimm   ; inline operand = 7
  $872A  8D 13                      BYTE_PUSH_imm1         +19
  $872C  E9 0A D5 08                CALL_abs_imm1          $D50A (draw_char_tiles) {bytecode}, $08
  $8730  0C                         LOADL_quick   ; inline operand = 12
  $8731  8F 16                      BYTE_ADD_imm1          +22
  $8733  B0                         DEREF
  $8734  B3                         PUSHL
  $8735  63                         PUSH_qimm   ; inline operand = 3
  $8736  6C                         PUSH_qimm   ; inline operand = 12
  $8737  8E E1 B3                   PUSH_imm2              $B3E1
  $873A  8E F0 00                   PUSH_imm2              $00F0
  $873D  62                         PUSH_qimm   ; inline operand = 2
  $873E  E9 18 C1 0C                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0C
  $8742  D6 4C 87                   JUMP_abs               $874C
 >$8745  8E BE 9C                   PUSH_imm2              $9CBE (msg_empty_prefecture)
  $8748  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
 >$874C  CF                         RETURN

; ============================================================
; sub $874D   (frame_off=+0, body @ $8752)
; ============================================================
  $8752  8E F3 00                   PUSH_imm2              $00F3
  $8755  0C                         LOADL_quick   ; inline operand = 12
  $8756  D2                         LSHIFT1
  $8757  D2                         LSHIFT1
  $8758  8C 30 A4                   LOADR_imm2             $A430
  $875B  BB                         ADD
  $875C  B3                         PUSHL
  $875D  0C                         LOADL_quick   ; inline operand = 12
  $875E  D2                         LSHIFT1
  $875F  D2                         LSHIFT1
  $8760  8C D8 A3                   LOADR_imm2             $A3D8
  $8763  BB                         ADD
  $8764  B3                         PUSHL
  $8765  62                         PUSH_qimm   ; inline operand = 2
  $8766  62                         PUSH_qimm   ; inline operand = 2
  $8767  3F                         PUSH_quick   ; inline operand = 15
  $8768  3E                         PUSH_quick   ; inline operand = 14
  $8769  68                         PUSH_qimm   ; inline operand = 8
  $876A  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $876E  3F                         PUSH_quick   ; inline operand = 15
  $876F  0E                         LOADL_quick   ; inline operand = 14
  $8770  72                         ADD_qimm   ; inline operand = 2
  $8771  B3                         PUSHL
  $8772  E9 FB C6 04                CALL_abs_imm1          $C6FB (set_cursor_clamped) {bytecode}, $04
  $8776  3D                         PUSH_quick   ; inline operand = 13
  $8777  8E D3 9C                   PUSH_imm2              $9CD3
  $877A  E9 82 CB 04                CALL_abs_imm1          $CB82 (draw_format_2x) {bytecode}, $04
  $877E  CF                         RETURN

; ============================================================
; sub $877F   (frame_off=+0, body @ $8784)
; ============================================================
  $8784  8E F3 00                   PUSH_imm2              $00F3
  $8787  0C                         LOADL_quick   ; inline operand = 12
  $8788  D2                         LSHIFT1
  $8789  D2                         LSHIFT1
  $878A  8C 30 A4                   LOADR_imm2             $A430
  $878D  BB                         ADD
  $878E  B3                         PUSHL
  $878F  0C                         LOADL_quick   ; inline operand = 12
  $8790  D2                         LSHIFT1
  $8791  D2                         LSHIFT1
  $8792  8C D8 A3                   LOADR_imm2             $A3D8
  $8795  BB                         ADD
  $8796  B3                         PUSHL
  $8797  62                         PUSH_qimm   ; inline operand = 2
  $8798  62                         PUSH_qimm   ; inline operand = 2
  $8799  3F                         PUSH_quick   ; inline operand = 15
  $879A  3E                         PUSH_quick   ; inline operand = 14
  $879B  68                         PUSH_qimm   ; inline operand = 8
  $879C  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $87A0  3F                         PUSH_quick   ; inline operand = 15
  $87A1  0E                         LOADL_quick   ; inline operand = 14
  $87A2  72                         ADD_qimm   ; inline operand = 2
  $87A3  B3                         PUSHL
  $87A4  E9 FB C6 04                CALL_abs_imm1          $C6FB (set_cursor_clamped) {bytecode}, $04
  $87A8  0D                         LOADL_quick   ; inline operand = 13
  $87A9  8B 28                      BYTE_LOADR_imm1        +40
  $87AB  C9                         UCMPGE
  $87AC  D8 B5 87                   JUMPF_abs              $87B5
  $87AF  8A D7 9C                   LOADL_imm2             $9CD7
  $87B2  D6 B8 87                   JUMP_abs               $87B8
 >$87B5  8A DC 9C                   LOADL_imm2             $9CDC
 >$87B8  B3                         PUSHL
  $87B9  E9 B5 C7 02                CALL_abs_imm1          $C7B5 (render_text_2x) {bytecode}, $02
  $87BD  3D                         PUSH_quick   ; inline operand = 13
  $87BE  8E E1 9C                   PUSH_imm2              $9CE1
  $87C1  E9 82 CB 04                CALL_abs_imm1          $CB82 (draw_format_2x) {bytecode}, $04
  $87C5  CF                         RETURN

; ============================================================
; sub $87C6   (frame_off=-7, body @ $87CB)
; ============================================================
  $87CB  8E DE 00                   PUSH_imm2              $00DE
  $87CE  8E 8B 00                   PUSH_imm2              $008B
  $87D1  8D 11                      BYTE_PUSH_imm1         +17
  $87D3  8D 1C                      BYTE_PUSH_imm1         +28
  $87D5  63                         PUSH_qimm   ; inline operand = 3
  $87D6  62                         PUSH_qimm   ; inline operand = 2
  $87D7  67                         PUSH_qimm   ; inline operand = 7
  $87D8  E9 3F EE 0E                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0E
  $87DC  0C                         LOADL_quick   ; inline operand = 12
  $87DD  7F                         ADD_qimm   ; inline operand = 15
  $87DE  2B                         STORE_quick   ; inline operand = 11
  $87DF  3C                         PUSH_quick   ; inline operand = 12
  $87E0  E9 14 D0 02                CALL_abs_imm1          $D014 (list_count) {bytecode}, $02
  $87E4  A2 FD FF                   BYTE_STORE_far         $FFFD
  $87E7  3C                         PUSH_quick   ; inline operand = 12
  $87E8  E9 B0 D0 02                CALL_abs_imm1          $D0B0 (count_list_next2) {bytecode}, $02
  $87EC  A2 FC FF                   BYTE_STORE_far         $FFFC
  $87EF  3C                         PUSH_quick   ; inline operand = 12
  $87F0  E9 35 D0 02                CALL_abs_imm1          $D035 (list_sum_field16) {bytecode}, $02
  $87F4  85 F9                      STORE_near             $F9
  $87F6  3C                         PUSH_quick   ; inline operand = 12
  $87F7  8E 03 A0                   PUSH_imm2              $A003
  $87FA  8E F0 00                   PUSH_imm2              $00F0
  $87FD  62                         PUSH_qimm   ; inline operand = 2
  $87FE  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $8802  A2 FB FF                   BYTE_STORE_far         $FFFB
  $8805  3C                         PUSH_quick   ; inline operand = 12
  $8806  E9 8C 86 02                CALL_abs_imm1          $868C (draw_prefecture_header) {bytecode}, $02
  $880A  60                         PUSH_qimm   ; inline operand = 0
  $880B  60                         PUSH_qimm   ; inline operand = 0
  $880C  6A                         PUSH_qimm   ; inline operand = 10
  $880D  8D 12                      BYTE_PUSH_imm1         +18
  $880F  6A                         PUSH_qimm   ; inline operand = 10
  $8810  6C                         PUSH_qimm   ; inline operand = 12
  $8811  67                         PUSH_qimm   ; inline operand = 7
  $8812  E9 3F EE 0E                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0E
  $8816  6A                         PUSH_qimm   ; inline operand = 10
  $8817  6C                         PUSH_qimm   ; inline operand = 12
  $8818  0C                         LOADL_quick   ; inline operand = 12
  $8819  76                         ADD_qimm   ; inline operand = 6
  $881A  B0                         DEREF
  $881B  B3                         PUSHL
  $881C  67                         PUSH_qimm   ; inline operand = 7
  $881D  E9 4D 87 08                CALL_abs_imm1          $874D (draw_icon_value) {bytecode}, $08
  $8821  6C                         PUSH_qimm   ; inline operand = 12
  $8822  6C                         PUSH_qimm   ; inline operand = 12
  $8823  0C                         LOADL_quick   ; inline operand = 12
  $8824  78                         ADD_qimm   ; inline operand = 8
  $8825  B0                         DEREF
  $8826  B3                         PUSHL
  $8827  68                         PUSH_qimm   ; inline operand = 8
  $8828  E9 4D 87 08                CALL_abs_imm1          $874D (draw_icon_value) {bytecode}, $08
  $882C  6E                         PUSH_qimm   ; inline operand = 14
  $882D  6C                         PUSH_qimm   ; inline operand = 12
  $882E  0C                         LOADL_quick   ; inline operand = 12
  $882F  7A                         ADD_qimm   ; inline operand = 10
  $8830  B0                         DEREF
  $8831  B3                         PUSHL
  $8832  69                         PUSH_qimm   ; inline operand = 9
  $8833  E9 4D 87 08                CALL_abs_imm1          $874D (draw_icon_value) {bytecode}, $08
  $8837  8D 10                      BYTE_PUSH_imm1         +16
  $8839  6C                         PUSH_qimm   ; inline operand = 12
  $883A  0C                         LOADL_quick   ; inline operand = 12
  $883B  7C                         ADD_qimm   ; inline operand = 12
  $883C  B0                         DEREF
  $883D  B3                         PUSHL
  $883E  6A                         PUSH_qimm   ; inline operand = 10
  $883F  E9 4D 87 08                CALL_abs_imm1          $874D (draw_icon_value) {bytecode}, $08
  $8843  8D 12                      BYTE_PUSH_imm1         +18
  $8845  6C                         PUSH_qimm   ; inline operand = 12
  $8846  0C                         LOADL_quick   ; inline operand = 12
  $8847  7E                         ADD_qimm   ; inline operand = 14
  $8848  D3                         BYTE_DEREF
  $8849  B3                         PUSHL
  $884A  6B                         PUSH_qimm   ; inline operand = 11
  $884B  E9 4D 87 08                CALL_abs_imm1          $874D (draw_icon_value) {bytecode}, $08
  $884F  6A                         PUSH_qimm   ; inline operand = 10
  $8850  8D 12                      BYTE_PUSH_imm1         +18
  $8852  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $8855  B3                         PUSHL
  $8856  6C                         PUSH_qimm   ; inline operand = 12
  $8857  E9 4D 87 08                CALL_abs_imm1          $874D (draw_icon_value) {bytecode}, $08
  $885B  6C                         PUSH_qimm   ; inline operand = 12
  $885C  8D 12                      BYTE_PUSH_imm1         +18
  $885E  87 F9                      PUSH_near              $F9
  $8860  6D                         PUSH_qimm   ; inline operand = 13
  $8861  E9 4D 87 08                CALL_abs_imm1          $874D (draw_icon_value) {bytecode}, $08
  $8865  6E                         PUSH_qimm   ; inline operand = 14
  $8866  8D 12                      BYTE_PUSH_imm1         +18
  $8868  0C                         LOADL_quick   ; inline operand = 12
  $8869  8F 13                      BYTE_ADD_imm1          +19
  $886B  D3                         BYTE_DEREF
  $886C  B3                         PUSHL
  $886D  6E                         PUSH_qimm   ; inline operand = 14
  $886E  E9 4D 87 08                CALL_abs_imm1          $874D (draw_icon_value) {bytecode}, $08
  $8872  8D 10                      BYTE_PUSH_imm1         +16
  $8874  8D 12                      BYTE_PUSH_imm1         +18
  $8876  0C                         LOADL_quick   ; inline operand = 12
  $8877  8F 14                      BYTE_ADD_imm1          +20
  $8879  D3                         BYTE_DEREF
  $887A  B3                         PUSHL
  $887B  6F                         PUSH_qimm   ; inline operand = 15
  $887C  E9 4D 87 08                CALL_abs_imm1          $874D (draw_icon_value) {bytecode}, $08
  $8880  8D 12                      BYTE_PUSH_imm1         +18
  $8882  8D 12                      BYTE_PUSH_imm1         +18
  $8884  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $8887  B3                         PUSHL
  $8888  8D 10                      BYTE_PUSH_imm1         +16
  $888A  E9 4D 87 08                CALL_abs_imm1          $874D (draw_icon_value) {bytecode}, $08
  $888E  6A                         PUSH_qimm   ; inline operand = 10
  $888F  8D 18                      BYTE_PUSH_imm1         +24
  $8891  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $8894  B3                         PUSHL
  $8895  8D 11                      BYTE_PUSH_imm1         +17
  $8897  E9 4D 87 08                CALL_abs_imm1          $874D (draw_icon_value) {bytecode}, $08
  $889B  6C                         PUSH_qimm   ; inline operand = 12
  $889C  8D 18                      BYTE_PUSH_imm1         +24
  $889E  0B                         LOADL_quick   ; inline operand = 11
  $889F  73                         ADD_qimm   ; inline operand = 3
  $88A0  D3                         BYTE_DEREF
  $88A1  B3                         PUSHL
  $88A2  8D 12                      BYTE_PUSH_imm1         +18
  $88A4  E9 7F 87 08                CALL_abs_imm1          $877F (draw_icon_threshold_value) {bytecode}, $08
  $88A8  6E                         PUSH_qimm   ; inline operand = 14
  $88A9  8D 18                      BYTE_PUSH_imm1         +24
  $88AB  0B                         LOADL_quick   ; inline operand = 11
  $88AC  D3                         BYTE_DEREF
  $88AD  B3                         PUSHL
  $88AE  8D 13                      BYTE_PUSH_imm1         +19
  $88B0  E9 4D 87 08                CALL_abs_imm1          $874D (draw_icon_value) {bytecode}, $08
  $88B4  8D 10                      BYTE_PUSH_imm1         +16
  $88B6  8D 18                      BYTE_PUSH_imm1         +24
  $88B8  0B                         LOADL_quick   ; inline operand = 11
  $88B9  D0                         INC
  $88BA  D3                         BYTE_DEREF
  $88BB  B3                         PUSHL
  $88BC  8D 14                      BYTE_PUSH_imm1         +20
  $88BE  E9 4D 87 08                CALL_abs_imm1          $874D (draw_icon_value) {bytecode}, $08
  $88C2  8D 12                      BYTE_PUSH_imm1         +18
  $88C4  8D 18                      BYTE_PUSH_imm1         +24
  $88C6  0B                         LOADL_quick   ; inline operand = 11
  $88C7  72                         ADD_qimm   ; inline operand = 2
  $88C8  D3                         BYTE_DEREF
  $88C9  B3                         PUSHL
  $88CA  8D 15                      BYTE_PUSH_imm1         +21
  $88CC  E9 4D 87 08                CALL_abs_imm1          $874D (draw_icon_value) {bytecode}, $08
  $88D0  3C                         PUSH_quick   ; inline operand = 12
  $88D1  E9 D5 85 02                CALL_abs_imm1          $85D5 (draw_pref_feature_icons) {bytecode}, $02
  $88D5  CF                         RETURN

; ============================================================
; sub $88D6   (frame_off=-40, body @ $88DB)
; ============================================================
  $88DB  8E DE 00                   PUSH_imm2              $00DE
  $88DE  8E 8B 00                   PUSH_imm2              $008B
  $88E1  8D 11                      BYTE_PUSH_imm1         +17
  $88E3  8D 1C                      BYTE_PUSH_imm1         +28
  $88E5  63                         PUSH_qimm   ; inline operand = 3
  $88E6  62                         PUSH_qimm   ; inline operand = 2
  $88E7  67                         PUSH_qimm   ; inline operand = 7
  $88E8  E9 3F EE 0E                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0E
  $88EC  8A 47 79                   LOADL_imm2             $7947 (officer_list_buf)
  $88EF  2B                         STORE_quick   ; inline operand = 11
  $88F0  8E EA D2                   PUSH_imm2              $D2EA (officer_next4)
  $88F3  8E 47 79                   PUSH_imm2              $7947 (officer_list_buf)
  $88F6  3C                         PUSH_quick   ; inline operand = 12
  $88F7  E9 5B D4 06                CALL_abs_imm1          $D45B (build_officer_list) {bytecode}, $06
  $88FB  2A                         STORE_quick   ; inline operand = 10
  $88FC  8E 47 79                   PUSH_imm2              $7947 (officer_list_buf)
  $88FF  E9 37 93 02                CALL_abs_imm1          $9337 (count_recruited_in_list) {bytecode}, $02
  $8903  CD                         SWAP
  $8904  0A                         LOADL_quick   ; inline operand = 10
  $8905  BC                         SUB
  $8906  2A                         STORE_quick   ; inline operand = 10
  $8907  40                         LOADL_qimm   ; inline operand = 0
  $8908  28                         STORE_quick   ; inline operand = 8
  $8909  40                         LOADL_qimm   ; inline operand = 0
  $890A  D6 1B 89                   JUMP_abs               $891B
 >$890D  0B                         LOADL_quick   ; inline operand = 11
  $890E  B0                         DEREF
  $890F  8F 10                      BYTE_ADD_imm1          +16
  $8911  D3                         BYTE_DEREF
  $8912  CD                         SWAP
  $8913  08                         LOADL_quick   ; inline operand = 8
  $8914  BB                         ADD
  $8915  28                         STORE_quick   ; inline operand = 8
  $8916  0B                         LOADL_quick   ; inline operand = 11
  $8917  72                         ADD_qimm   ; inline operand = 2
  $8918  2B                         STORE_quick   ; inline operand = 11
  $8919  09                         LOADL_quick   ; inline operand = 9
  $891A  D0                         INC
 >$891B  29                         STORE_quick   ; inline operand = 9
  $891C  09                         LOADL_quick   ; inline operand = 9
  $891D  1A                         LOADR_quick   ; inline operand = 10
  $891E  C6                         UCMPLT
  $891F  D7 0D 89                   JUMPT_abs              $890D
  $8922  0A                         LOADL_quick   ; inline operand = 10
  $8923  D1                         DEC
  $8924  2A                         STORE_quick   ; inline operand = 10
  $8925  3C                         PUSH_quick   ; inline operand = 12
  $8926  E9 8C 86 02                CALL_abs_imm1          $868C (draw_prefecture_header) {bytecode}, $02
  $892A  0C                         LOADL_quick   ; inline operand = 12
  $892B  8F 16                      BYTE_ADD_imm1          +22
  $892D  B0                         DEREF
  $892E  D8 B0 89                   JUMPF_abs              $89B0
  $8931  64                         PUSH_qimm   ; inline operand = 4
  $8932  8E EE 79                   PUSH_imm2              $79EE
  $8935  8E E9 9C                   PUSH_imm2              $9CE9
  $8938  E9 CD E2 06                CALL_abs_imm1          $E2CD (memmove) {bytecode}, $06
  $893C  A4 06 7A                   LOADL_abs              $7A06 (palette_loaded)
  $893F  D8 5C 89                   JUMPF_abs              $895C
  $8942  40                         LOADL_qimm   ; inline operand = 0
  $8943  29                         STORE_quick   ; inline operand = 9
 >$8944  09                         LOADL_quick   ; inline operand = 9
  $8945  8C E9 9C                   LOADR_imm2             $9CE9
  $8948  BB                         ADD
  $8949  D3                         BYTE_DEREF
  $894A  B3                         PUSHL
  $894B  09                         LOADL_quick   ; inline operand = 9
  $894C  78                         ADD_qimm   ; inline operand = 8
  $894D  B3                         PUSHL
  $894E  6A                         PUSH_qimm   ; inline operand = 10
  $894F  E9 3F EE 06                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $06
  $8953  09                         LOADL_quick   ; inline operand = 9
  $8954  D0                         INC
  $8955  29                         STORE_quick   ; inline operand = 9
  $8956  09                         LOADL_quick   ; inline operand = 9
  $8957  54                         LOADR_qimm   ; inline operand = 4
  $8958  C6                         UCMPLT
  $8959  D7 44 89                   JUMPT_abs              $8944
 >$895C  62                         PUSH_qimm   ; inline operand = 2
  $895D  64                         PUSH_qimm   ; inline operand = 4
  $895E  E9 3F EE 04                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $04
  $8962  B3                         PUSHL
  $8963  DE DA FF                   LEAL_far               $FFDA
  $8966  B3                         PUSHL
  $8967  60                         PUSH_qimm   ; inline operand = 0
  $8968  66                         PUSH_qimm   ; inline operand = 6
  $8969  65                         PUSH_qimm   ; inline operand = 5
  $896A  63                         PUSH_qimm   ; inline operand = 3
  $896B  6C                         PUSH_qimm   ; inline operand = 12
  $896C  8D 18                      BYTE_PUSH_imm1         +24
  $896E  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $8972  DE DA FF                   LEAL_far               $FFDA
  $8975  85 D8                      STORE_near             $D8
  $8977  40                         LOADL_qimm   ; inline operand = 0
  $8978  29                         STORE_quick   ; inline operand = 9
 >$8979  8D 3F                      BYTE_PUSH_imm1         +63
  $897B  81 D8                      LOADL_near             $D8
  $897D  B4                         POPR
  $897E  B3                         PUSHL
  $897F  D3                         BYTE_DEREF
  $8980  DA                         AND
  $8981  D4                         BYTE_POPSTORE
  $8982  8E 80 00                   PUSH_imm2              $0080
  $8985  81 D8                      LOADL_near             $D8
  $8987  B4                         POPR
  $8988  B3                         PUSHL
  $8989  D3                         BYTE_DEREF
  $898A  DB                         OR
  $898B  D4                         BYTE_POPSTORE
  $898C  81 D8                      LOADL_near             $D8
  $898E  D0                         INC
  $898F  85 D8                      STORE_near             $D8
  $8991  09                         LOADL_quick   ; inline operand = 9
  $8992  D0                         INC
  $8993  29                         STORE_quick   ; inline operand = 9
  $8994  09                         LOADL_quick   ; inline operand = 9
  $8995  8B 1E                      BYTE_LOADR_imm1        +30
  $8997  C6                         UCMPLT
  $8998  D7 79 89                   JUMPT_abs              $8979
  $899B  62                         PUSH_qimm   ; inline operand = 2
  $899C  64                         PUSH_qimm   ; inline operand = 4
  $899D  E9 3F EE 04                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $04
  $89A1  B3                         PUSHL
  $89A2  DE DA FF                   LEAL_far               $FFDA
  $89A5  B3                         PUSHL
  $89A6  60                         PUSH_qimm   ; inline operand = 0
  $89A7  66                         PUSH_qimm   ; inline operand = 6
  $89A8  65                         PUSH_qimm   ; inline operand = 5
  $89A9  63                         PUSH_qimm   ; inline operand = 3
  $89AA  6C                         PUSH_qimm   ; inline operand = 12
  $89AB  68                         PUSH_qimm   ; inline operand = 8
  $89AC  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
 >$89B0  60                         PUSH_qimm   ; inline operand = 0
  $89B1  60                         PUSH_qimm   ; inline operand = 0
  $89B2  6A                         PUSH_qimm   ; inline operand = 10
  $89B3  8D 12                      BYTE_PUSH_imm1         +18
  $89B5  6A                         PUSH_qimm   ; inline operand = 10
  $89B6  6C                         PUSH_qimm   ; inline operand = 12
  $89B7  67                         PUSH_qimm   ; inline operand = 7
  $89B8  E9 3F EE 0E                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0E
  $89BC  60                         PUSH_qimm   ; inline operand = 0
  $89BD  8E E8 00                   PUSH_imm2              $00E8
  $89C0  61                         PUSH_qimm   ; inline operand = 1
  $89C1  8D 12                      BYTE_PUSH_imm1         +18
  $89C3  69                         PUSH_qimm   ; inline operand = 9
  $89C4  6C                         PUSH_qimm   ; inline operand = 12
  $89C5  67                         PUSH_qimm   ; inline operand = 7
  $89C6  E9 3F EE 0E                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0E
  $89CA  AA 08 7A                   PUSH_abs               $7A08 (recruit_flag)
  $89CD  6A                         PUSH_qimm   ; inline operand = 10
  $89CE  6C                         PUSH_qimm   ; inline operand = 12
  $89CF  8E E1 B3                   PUSH_imm2              $B3E1
  $89D2  8E F0 00                   PUSH_imm2              $00F0
  $89D5  62                         PUSH_qimm   ; inline operand = 2
  $89D6  E9 18 C1 0C                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0C
  $89DA  AA 08 7A                   PUSH_abs               $7A08 (recruit_flag)
  $89DD  60                         PUSH_qimm   ; inline operand = 0
  $89DE  6B                         PUSH_qimm   ; inline operand = 11
  $89DF  8D 13                      BYTE_PUSH_imm1         +19
  $89E1  E9 0A D5 08                CALL_abs_imm1          $D50A (draw_char_tiles) {bytecode}, $08
  $89E5  8E ED 9C                   PUSH_imm2              $9CED (msg_c3_in_exile_c0)
  $89E8  E9 B5 C7 02                CALL_abs_imm1          $C7B5 (render_text_2x) {bytecode}, $02
  $89EC  8E F3 00                   PUSH_imm2              $00F3
  $89EF  8E 54 A5                   PUSH_imm2              $A554
  $89F2  8E 50 A5                   PUSH_imm2              $A550
  $89F5  62                         PUSH_qimm   ; inline operand = 2
  $89F6  62                         PUSH_qimm   ; inline operand = 2
  $89F7  8D 10                      BYTE_PUSH_imm1         +16
  $89F9  6C                         PUSH_qimm   ; inline operand = 12
  $89FA  68                         PUSH_qimm   ; inline operand = 8
  $89FB  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $89FF  8E F3 00                   PUSH_imm2              $00F3
  $8A02  8E 4C A5                   PUSH_imm2              $A54C
  $8A05  8E 48 A5                   PUSH_imm2              $A548
  $8A08  62                         PUSH_qimm   ; inline operand = 2
  $8A09  62                         PUSH_qimm   ; inline operand = 2
  $8A0A  8D 10                      BYTE_PUSH_imm1         +16
  $8A0C  8D 15                      BYTE_PUSH_imm1         +21
  $8A0E  68                         PUSH_qimm   ; inline operand = 8
  $8A0F  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $8A13  8E F3 00                   PUSH_imm2              $00F3
  $8A16  8E EC A4                   PUSH_imm2              $A4EC
  $8A19  8E E8 A4                   PUSH_imm2              $A4E8
  $8A1C  62                         PUSH_qimm   ; inline operand = 2
  $8A1D  62                         PUSH_qimm   ; inline operand = 2
  $8A1E  8D 12                      BYTE_PUSH_imm1         +18
  $8A20  6C                         PUSH_qimm   ; inline operand = 12
  $8A21  68                         PUSH_qimm   ; inline operand = 8
  $8A22  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $8A26  8E F3 00                   PUSH_imm2              $00F3
  $8A29  8E F4 A4                   PUSH_imm2              $A4F4
  $8A2C  8E F0 A4                   PUSH_imm2              $A4F0
  $8A2F  62                         PUSH_qimm   ; inline operand = 2
  $8A30  62                         PUSH_qimm   ; inline operand = 2
  $8A31  8D 12                      BYTE_PUSH_imm1         +18
  $8A33  8D 15                      BYTE_PUSH_imm1         +21
  $8A35  68                         PUSH_qimm   ; inline operand = 8
  $8A36  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $8A3A  38                         PUSH_quick   ; inline operand = 8
  $8A3B  3A                         PUSH_quick   ; inline operand = 10
  $8A3C  A4 08 7A                   LOADL_abs              $7A08 (recruit_flag)
  $8A3F  7E                         ADD_qimm   ; inline operand = 14
  $8A40  B0                         DEREF
  $8A41  B3                         PUSHL
  $8A42  A4 08 7A                   LOADL_abs              $7A08 (recruit_flag)
  $8A45  75                         ADD_qimm   ; inline operand = 5
  $8A46  D3                         BYTE_DEREF
  $8A47  B3                         PUSHL
  $8A48  8E 04 9D                   PUSH_imm2              $9D04
  $8A4B  E9 87 C6 0A                CALL_abs_imm1          $C687 (draw_format) {bytecode}, $0A
  $8A4F  CF                         RETURN

; ============================================================
; sub $8A50   (frame_off=-8, body @ $8A55)
; ============================================================
  $8A55  0D                         LOADL_quick   ; inline operand = 13
  $8A56  8F 16                      BYTE_ADD_imm1          +22
  $8A58  B0                         DEREF
  $8A59  28                         STORE_quick   ; inline operand = 8
  $8A5A  8A 3A 73                   LOADL_imm2             $733A (prefecture_array)
  $8A5D  29                         STORE_quick   ; inline operand = 9
  $8A5E  40                         LOADL_qimm   ; inline operand = 0
  $8A5F  2A                         STORE_quick   ; inline operand = 10
  $8A60  89 31                      BYTE_LOADL_imm1        +49
  $8A62  2B                         STORE_quick   ; inline operand = 11
 >$8A63  09                         LOADL_quick   ; inline operand = 9
  $8A64  8F 16                      BYTE_ADD_imm1          +22
  $8A66  B0                         DEREF
  $8A67  D8 82 8A                   JUMPF_abs              $8A82
  $8A6A  08                         LOADL_quick   ; inline operand = 8
  $8A6B  73                         ADD_qimm   ; inline operand = 3
  $8A6C  D3                         BYTE_DEREF
  $8A6D  B3                         PUSHL
  $8A6E  09                         LOADL_quick   ; inline operand = 9
  $8A6F  8F 16                      BYTE_ADD_imm1          +22
  $8A71  B0                         DEREF
  $8A72  73                         ADD_qimm   ; inline operand = 3
  $8A73  D3                         BYTE_DEREF
  $8A74  B4                         POPR
  $8A75  C0                         CMPEQ
  $8A76  D8 82 8A                   JUMPF_abs              $8A82
  $8A79  3C                         PUSH_quick   ; inline operand = 12
  $8A7A  09                         LOADL_quick   ; inline operand = 9
  $8A7B  B1                         POPSTORE
  $8A7C  0C                         LOADL_quick   ; inline operand = 12
  $8A7D  72                         ADD_qimm   ; inline operand = 2
  $8A7E  2C                         STORE_quick   ; inline operand = 12
  $8A7F  0A                         LOADL_quick   ; inline operand = 10
  $8A80  D0                         INC
  $8A81  2A                         STORE_quick   ; inline operand = 10
 >$8A82  09                         LOADL_quick   ; inline operand = 9
  $8A83  8F 18                      BYTE_ADD_imm1          +24
  $8A85  29                         STORE_quick   ; inline operand = 9
  $8A86  0B                         LOADL_quick   ; inline operand = 11
  $8A87  D1                         DEC
  $8A88  2B                         STORE_quick   ; inline operand = 11
  $8A89  0B                         LOADL_quick   ; inline operand = 11
  $8A8A  D7 63 8A                   JUMPT_abs              $8A63
  $8A8D  0A                         LOADL_quick   ; inline operand = 10
  $8A8E  CF                         RETURN

; ============================================================
; sub $8A8F   (frame_off=-3, body @ $8A94)
; ============================================================
  $8A94  0D                         LOADL_quick   ; inline operand = 13
  $8A95  74                         ADD_qimm   ; inline operand = 4
  $8A96  D3                         BYTE_DEREF
  $8A97  8B 18                      BYTE_LOADR_imm1        +24
  $8A99  B5                         MULT
  $8A9A  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $8A9D  BB                         ADD
  $8A9E  2B                         STORE_quick   ; inline operand = 11
  $8A9F  8E F8 00                   PUSH_imm2              $00F8
  $8AA2  8E F8 B7                   PUSH_imm2              $B7F8
  $8AA5  8E C0 B6                   PUSH_imm2              $B6C0
  $8AA8  6D                         PUSH_qimm   ; inline operand = 13
  $8AA9  8D 18                      BYTE_PUSH_imm1         +24
  $8AAB  65                         PUSH_qimm   ; inline operand = 5
  $8AAC  64                         PUSH_qimm   ; inline operand = 4
  $8AAD  68                         PUSH_qimm   ; inline operand = 8
  $8AAE  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $8AB2  3D                         PUSH_quick   ; inline operand = 13
  $8AB3  66                         PUSH_qimm   ; inline operand = 6
  $8AB4  65                         PUSH_qimm   ; inline operand = 5
  $8AB5  8E E1 B3                   PUSH_imm2              $B3E1
  $8AB8  8E F0 00                   PUSH_imm2              $00F0
  $8ABB  62                         PUSH_qimm   ; inline operand = 2
  $8ABC  E9 18 C1 0C                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0C
  $8AC0  0B                         LOADL_quick   ; inline operand = 11
  $8AC1  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $8AC4  BC                         SUB
  $8AC5  8B 18                      BYTE_LOADR_imm1        +24
  $8AC7  B8                         UDIV
  $8AC8  D0                         INC
  $8AC9  B3                         PUSHL
  $8ACA  8E 21 9D                   PUSH_imm2              $9D21
  $8ACD  E9 87 C6 04                CALL_abs_imm1          $C687 (draw_format) {bytecode}, $04
  $8AD1  3D                         PUSH_quick   ; inline operand = 13
  $8AD2  E9 0E 83 02                CALL_abs_imm1          $830E (officer_status_string) {bytecode}, $02
  $8AD6  B3                         PUSHL
  $8AD7  8E 32 9D                   PUSH_imm2              $9D32
  $8ADA  E9 87 C6 04                CALL_abs_imm1          $C687 (draw_format) {bytecode}, $04
  $8ADE  3D                         PUSH_quick   ; inline operand = 13
  $8ADF  E9 B8 D1 02                CALL_abs_imm1          $D1B8 (load_char_record) {bytecode}, $02
  $8AE3  B3                         PUSHL
  $8AE4  8E 3D 9D                   PUSH_imm2              $9D3D
  $8AE7  E9 87 C6 04                CALL_abs_imm1          $C687 (draw_format) {bytecode}, $04
  $8AEB  3E                         PUSH_quick   ; inline operand = 14
  $8AEC  8E 48 9D                   PUSH_imm2              $9D48 (msg_please_accept_thispaltry_offering_of)
  $8AEF  E9 87 C6 04                CALL_abs_imm1          $C687 (draw_format) {bytecode}, $04
  $8AF3  CF                         RETURN

; ============================================================
; sub $8AF4   (frame_off=-3, body @ $8AF9)
; ============================================================
  $8AF9  8E F8 00                   PUSH_imm2              $00F8
  $8AFC  8E F8 B7                   PUSH_imm2              $B7F8
  $8AFF  8E C0 B6                   PUSH_imm2              $B6C0
  $8B02  6D                         PUSH_qimm   ; inline operand = 13
  $8B03  8D 18                      BYTE_PUSH_imm1         +24
  $8B05  65                         PUSH_qimm   ; inline operand = 5
  $8B06  64                         PUSH_qimm   ; inline operand = 4
  $8B07  68                         PUSH_qimm   ; inline operand = 8
  $8B08  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $8B0C  0C                         LOADL_quick   ; inline operand = 12
  $8B0D  8F 16                      BYTE_ADD_imm1          +22
  $8B0F  B0                         DEREF
  $8B10  B3                         PUSHL
  $8B11  66                         PUSH_qimm   ; inline operand = 6
  $8B12  65                         PUSH_qimm   ; inline operand = 5
  $8B13  8E E1 B3                   PUSH_imm2              $B3E1
  $8B16  8E F0 00                   PUSH_imm2              $00F0
  $8B19  62                         PUSH_qimm   ; inline operand = 2
  $8B1A  E9 18 C1 0C                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0C
  $8B1E  0C                         LOADL_quick   ; inline operand = 12
  $8B1F  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $8B22  BC                         SUB
  $8B23  8B 18                      BYTE_LOADR_imm1        +24
  $8B25  B8                         UDIV
  $8B26  D0                         INC
  $8B27  B3                         PUSHL
  $8B28  8E 94 9D                   PUSH_imm2              $9D94
  $8B2B  E9 87 C6 04                CALL_abs_imm1          $C687 (draw_format) {bytecode}, $04
  $8B2F  8E A5 9D                   PUSH_imm2              $9DA5
  $8B32  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
  $8B36  0C                         LOADL_quick   ; inline operand = 12
  $8B37  8F 16                      BYTE_ADD_imm1          +22
  $8B39  B0                         DEREF
  $8B3A  B3                         PUSHL
  $8B3B  E9 0E 83 02                CALL_abs_imm1          $830E (officer_status_string) {bytecode}, $02
  $8B3F  2B                         STORE_quick   ; inline operand = 11
  $8B40  0C                         LOADL_quick   ; inline operand = 12
  $8B41  8F 16                      BYTE_ADD_imm1          +22
  $8B43  B0                         DEREF
  $8B44  B3                         PUSHL
  $8B45  E9 B8 D1 02                CALL_abs_imm1          $D1B8 (load_char_record) {bytecode}, $02
  $8B49  B3                         PUSHL
  $8B4A  3B                         PUSH_quick   ; inline operand = 11
  $8B4B  8E AA 9D                   PUSH_imm2              $9DAA
  $8B4E  E9 87 C6 06                CALL_abs_imm1          $C687 (draw_format) {bytecode}, $06
  $8B52  3D                         PUSH_quick   ; inline operand = 13
  $8B53  8E B2 9D                   PUSH_imm2              $9DB2 (msg_bandit_vermin_if_you_give)
  $8B56  E9 87 C6 04                CALL_abs_imm1          $C687 (draw_format) {bytecode}, $04
  $8B5A  CF                         RETURN

; ============================================================
; sub $8B5B   (frame_off=-112, body @ $8B60)
; ============================================================
  $8B60  0C                         LOADL_quick   ; inline operand = 12
  $8B61  D8 D8 8B                   JUMPF_abs              $8BD8
  $8B64  A5 41 7A                   BYTE_LOADL_abs         $7A41 (msgbox_overlay_active)
  $8B67  D7 D8 8B                   JUMPT_abs              $8BD8
  $8B6A  8E C0 03                   PUSH_imm2              $03C0
  $8B6D  8E 7C A7                   PUSH_imm2              $A77C
  $8B70  8E F0 00                   PUSH_imm2              $00F0
  $8B73  62                         PUSH_qimm   ; inline operand = 2
  $8B74  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $8B78  A8 42 7A                   STORE_abs              $7A42 (saved_sprite_handle)
  $8B7B  61                         PUSH_qimm   ; inline operand = 1
  $8B7C  AA 42 7A                   PUSH_abs               $7A42 (saved_sprite_handle)
  $8B7F  60                         PUSH_qimm   ; inline operand = 0
  $8B80  8D 1E                      BYTE_PUSH_imm1         +30
  $8B82  8D 20                      BYTE_PUSH_imm1         +32
  $8B84  60                         PUSH_qimm   ; inline operand = 0
  $8B85  60                         PUSH_qimm   ; inline operand = 0
  $8B86  8D 18                      BYTE_PUSH_imm1         +24
  $8B88  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $8B8C  61                         PUSH_qimm   ; inline operand = 1
  $8B8D  DE C8 FF                   LEAL_far               $FFC8
  $8B90  B3                         PUSHL
  $8B91  DE 90 FF                   LEAL_far               $FF90
  $8B94  B3                         PUSHL
  $8B95  62                         PUSH_qimm   ; inline operand = 2
  $8B96  8D 1C                      BYTE_PUSH_imm1         +28
  $8B98  8D 15                      BYTE_PUSH_imm1         +21
  $8B9A  62                         PUSH_qimm   ; inline operand = 2
  $8B9B  8D 18                      BYTE_PUSH_imm1         +24
  $8B9D  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $8BA1  AC F2 D6                   CALL_abs               $D6F2 (fade_out) {bytecode}
  $8BA4  61                         PUSH_qimm   ; inline operand = 1
  $8BA5  61                         PUSH_qimm   ; inline operand = 1
  $8BA6  61                         PUSH_qimm   ; inline operand = 1
  $8BA7  E9 3F EE 06                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $06
  $8BAB  8E DE 00                   PUSH_imm2              $00DE
  $8BAE  8E 8B 00                   PUSH_imm2              $008B
  $8BB1  60                         PUSH_qimm   ; inline operand = 0
  $8BB2  66                         PUSH_qimm   ; inline operand = 6
  $8BB3  E9 3F EE 08                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $08
  $8BB7  AC B9 CF                   CALL_abs               $CFB9 (clear_status_line) {bytecode}
  $8BBA  AC 15 CF                   CALL_abs               $CF15 (msgbox_de5c) {bytecode}
  $8BBD  61                         PUSH_qimm   ; inline operand = 1
  $8BBE  DE C8 FF                   LEAL_far               $FFC8
  $8BC1  B3                         PUSHL
  $8BC2  DE 90 FF                   LEAL_far               $FF90
  $8BC5  B3                         PUSHL
  $8BC6  62                         PUSH_qimm   ; inline operand = 2
  $8BC7  8D 1C                      BYTE_PUSH_imm1         +28
  $8BC9  8D 15                      BYTE_PUSH_imm1         +21
  $8BCB  62                         PUSH_qimm   ; inline operand = 2
  $8BCC  68                         PUSH_qimm   ; inline operand = 8
  $8BCD  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $8BD1  41                         LOADL_qimm   ; inline operand = 1
  $8BD2  A9 41 7A                   BYTE_STORE_abs         $7A41 (msgbox_overlay_active)
  $8BD5  D6 12 8C                   JUMP_abs               $8C12
 >$8BD8  0C                         LOADL_quick   ; inline operand = 12
  $8BD9  D7 15 8C                   JUMPT_abs              $8C15
  $8BDC  A5 41 7A                   BYTE_LOADL_abs         $7A41 (msgbox_overlay_active)
  $8BDF  D8 15 8C                   JUMPF_abs              $8C15
  $8BE2  AC F2 D6                   CALL_abs               $D6F2 (fade_out) {bytecode}
  $8BE5  61                         PUSH_qimm   ; inline operand = 1
  $8BE6  60                         PUSH_qimm   ; inline operand = 0
  $8BE7  61                         PUSH_qimm   ; inline operand = 1
  $8BE8  E9 3F EE 06                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $06
  $8BEC  61                         PUSH_qimm   ; inline operand = 1
  $8BED  AA 42 7A                   PUSH_abs               $7A42 (saved_sprite_handle)
  $8BF0  60                         PUSH_qimm   ; inline operand = 0
  $8BF1  8D 1E                      BYTE_PUSH_imm1         +30
  $8BF3  8D 20                      BYTE_PUSH_imm1         +32
  $8BF5  60                         PUSH_qimm   ; inline operand = 0
  $8BF6  60                         PUSH_qimm   ; inline operand = 0
  $8BF7  68                         PUSH_qimm   ; inline operand = 8
  $8BF8  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $8BFC  40                         LOADL_qimm   ; inline operand = 0
  $8BFD  A9 41 7A                   BYTE_STORE_abs         $7A41 (msgbox_overlay_active)
  $8C00  AA 42 7A                   PUSH_abs               $7A42 (saved_sprite_handle)
  $8C03  8E 9B A7                   PUSH_imm2              $A79B
  $8C06  8E F0 00                   PUSH_imm2              $00F0
  $8C09  62                         PUSH_qimm   ; inline operand = 2
  $8C0A  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $8C0E  40                         LOADL_qimm   ; inline operand = 0
  $8C0F  A8 DA 77                   STORE_abs              $77DA (status_active)
 >$8C12  AC 7C D6                   CALL_abs               $D67C (fade_in) {bytecode}
 >$8C15  CF                         RETURN

; ============================================================
; sub $8C16   (frame_off=+0, body @ $8C1B)
; ============================================================
  $8C1B  0C                         LOADL_quick   ; inline operand = 12
  $8C1C  D3                         BYTE_DEREF
  $8C1D  8B 64                      BYTE_LOADR_imm1        +100
  $8C1F  C9                         UCMPGE
  $8C20  D8 24 8C                   JUMPF_abs              $8C24
  $8C23  CF                         RETURN
 >$8C24  A3 0F 00                   BYTE_PUSH_far          $000F
  $8C27  0D                         LOADL_quick   ; inline operand = 13
  $8C28  B4                         POPR
  $8C29  B3                         PUSHL
  $8C2A  D3                         BYTE_DEREF
  $8C2B  BB                         ADD
  $8C2C  D4                         BYTE_POPSTORE
  $8C2D  0D                         LOADL_quick   ; inline operand = 13
  $8C2E  D3                         BYTE_DEREF
  $8C2F  8B 64                      BYTE_LOADR_imm1        +100
  $8C31  C9                         UCMPGE
  $8C32  D8 50 8C                   JUMPF_abs              $8C50
  $8C35  8D 64                      BYTE_PUSH_imm1         +100
  $8C37  0D                         LOADL_quick   ; inline operand = 13
  $8C38  B4                         POPR
  $8C39  B3                         PUSHL
  $8C3A  D3                         BYTE_DEREF
  $8C3B  BC                         SUB
  $8C3C  D4                         BYTE_POPSTORE
  $8C3D  8D 64                      BYTE_PUSH_imm1         +100
  $8C3F  61                         PUSH_qimm   ; inline operand = 1
  $8C40  3C                         PUSH_quick   ; inline operand = 12
  $8C41  E9 29 E2 06                CALL_abs_imm1          $E229 (add_byte_clamped) {bytecode}, $06
  $8C45  0C                         LOADL_quick   ; inline operand = 12
  $8C46  D3                         BYTE_DEREF
  $8C47  8B 64                      BYTE_LOADR_imm1        +100
  $8C49  C9                         UCMPGE
  $8C4A  D8 50 8C                   JUMPF_abs              $8C50
  $8C4D  3D                         PUSH_quick   ; inline operand = 13
  $8C4E  40                         LOADL_qimm   ; inline operand = 0
  $8C4F  D4                         BYTE_POPSTORE
 >$8C50  CF                         RETURN

; ============================================================
; sub $8C51   (frame_off=-8, body @ $8C56)
; ============================================================
  $8C56  0C                         LOADL_quick   ; inline operand = 12
  $8C57  77                         ADD_qimm   ; inline operand = 7
  $8C58  2A                         STORE_quick   ; inline operand = 10
  $8C59  0C                         LOADL_quick   ; inline operand = 12
  $8C5A  7A                         ADD_qimm   ; inline operand = 10
  $8C5B  2B                         STORE_quick   ; inline operand = 11
  $8C5C  0D                         LOADL_quick   ; inline operand = 13
  $8C5D  53                         LOADR_qimm   ; inline operand = 3
  $8C5E  B5                         MULT
  $8C5F  8C 5B 9F                   LOADR_imm2             $9F5B (tbl_cmd_stat_gain)
  $8C62  BB                         ADD
  $8C63  29                         STORE_quick   ; inline operand = 9
  $8C64  43                         LOADL_qimm   ; inline operand = 3
  $8C65  28                         STORE_quick   ; inline operand = 8
 >$8C66  09                         LOADL_quick   ; inline operand = 9
  $8C67  D3                         BYTE_DEREF
  $8C68  8C FF 00                   LOADR_imm2             $00FF
  $8C6B  C1                         CMPNE
  $8C6C  D8 78 8C                   JUMPF_abs              $8C78
  $8C6F  09                         LOADL_quick   ; inline operand = 9
  $8C70  D3                         BYTE_DEREF
  $8C71  B3                         PUSHL
  $8C72  3B                         PUSH_quick   ; inline operand = 11
  $8C73  3A                         PUSH_quick   ; inline operand = 10
  $8C74  E9 16 8C 06                CALL_abs_imm1          $8C16 (carry_add_stat) {bytecode}, $06
 >$8C78  0A                         LOADL_quick   ; inline operand = 10
  $8C79  D0                         INC
  $8C7A  2A                         STORE_quick   ; inline operand = 10
  $8C7B  0B                         LOADL_quick   ; inline operand = 11
  $8C7C  D0                         INC
  $8C7D  2B                         STORE_quick   ; inline operand = 11
  $8C7E  09                         LOADL_quick   ; inline operand = 9
  $8C7F  D0                         INC
  $8C80  29                         STORE_quick   ; inline operand = 9
  $8C81  08                         LOADL_quick   ; inline operand = 8
  $8C82  D1                         DEC
  $8C83  28                         STORE_quick   ; inline operand = 8
  $8C84  08                         LOADL_quick   ; inline operand = 8
  $8C85  D7 66 8C                   JUMPT_abs              $8C66
  $8C88  CF                         RETURN

; ============================================================
; sub $8C89   (frame_off=-1, body @ $8C8E)
; ============================================================
  $8C8E  0D                         LOADL_quick   ; inline operand = 13
  $8C8F  8C CD 9F                   LOADR_imm2             $9FCD (tbl_cmd_body_cost)
  $8C92  BB                         ADD
  $8C93  D3                         BYTE_DEREF
  $8C94  A2 FF FF                   BYTE_STORE_far         $FFFF
  $8C97  8C FF 00                   LOADR_imm2             $00FF
  $8C9A  C1                         CMPNE
  $8C9B  D8 A9 8C                   JUMPF_abs              $8CA9
  $8C9E  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8CA1  B3                         PUSHL
  $8CA2  0C                         LOADL_quick   ; inline operand = 12
  $8CA3  75                         ADD_qimm   ; inline operand = 5
  $8CA4  B3                         PUSHL
  $8CA5  E9 42 E2 04                CALL_abs_imm1          $E242 (sub_byte_saturating) {bytecode}, $04
 >$8CA9  CF                         RETURN

; ============================================================
; sub $8CAA   (frame_off=-8, body @ $8CAF)
; ============================================================
  $8CAF  8A 00 7B                   LOADL_imm2             $7B00
  $8CB2  2B                         STORE_quick   ; inline operand = 11
  $8CB3  A4 4C 7B                   LOADL_abs              $7B4C (pick_multi_active)
  $8CB6  51                         LOADR_qimm   ; inline operand = 1
  $8CB7  C1                         CMPNE
  $8CB8  D8 C5 8C                   JUMPF_abs              $8CC5
  $8CBB  3E                         PUSH_quick   ; inline operand = 14
  $8CBC  3B                         PUSH_quick   ; inline operand = 11
  $8CBD  3D                         PUSH_quick   ; inline operand = 13
  $8CBE  E9 5B D4 06                CALL_abs_imm1          $D45B (build_officer_list) {bytecode}, $06
  $8CC2  D6 C8 8C                   JUMP_abs               $8CC8
 >$8CC5  A4 48 7B                   LOADL_abs              $7B48 (pick_saved_count)
 >$8CC8  29                         STORE_quick   ; inline operand = 9
  $8CC9  0E                         LOADL_quick   ; inline operand = 14
  $8CCA  8C EA D2                   LOADR_imm2             $D2EA (officer_next4)
  $8CCD  C0                         CMPEQ
  $8CCE  D8 DA 8C                   JUMPF_abs              $8CDA
  $8CD1  3B                         PUSH_quick   ; inline operand = 11
  $8CD2  E9 37 93 02                CALL_abs_imm1          $9337 (count_recruited_in_list) {bytecode}, $02
  $8CD6  CD                         SWAP
  $8CD7  09                         LOADL_quick   ; inline operand = 9
  $8CD8  BC                         SUB
  $8CD9  29                         STORE_quick   ; inline operand = 9
 >$8CDA  09                         LOADL_quick   ; inline operand = 9
  $8CDB  D7 E0 8C                   JUMPT_abs              $8CE0
  $8CDE  40                         LOADL_qimm   ; inline operand = 0
  $8CDF  CF                         RETURN
 >$8CE0  40                         LOADL_qimm   ; inline operand = 0
  $8CE1  A8 FE 7A                   STORE_abs              $7AFE (list_page)
  $8CE4  09                         LOADL_quick   ; inline operand = 9
  $8CE5  D1                         DEC
  $8CE6  5D                         LOADR_qimm   ; inline operand = 13
  $8CE7  B8                         UDIV
  $8CE8  A8 FC 7A                   STORE_abs              $7AFC (list_page_max)
  $8CEB  A4 4C 7B                   LOADL_abs              $7B4C (pick_multi_active)
  $8CEE  51                         LOADR_qimm   ; inline operand = 1
  $8CEF  C1                         CMPNE
  $8CF0  D8 07 8D                   JUMPF_abs              $8D07
  $8CF3  A4 FC 7A                   LOADL_abs              $7AFC (list_page_max)
  $8CF6  D7 FD 8C                   JUMPT_abs              $8CFD
  $8CF9  09                         LOADL_quick   ; inline operand = 9
  $8CFA  D6 FE 8C                   JUMP_abs               $8CFE
 >$8CFD  4D                         LOADL_qimm   ; inline operand = 13
 >$8CFE  B3                         PUSHL
  $8CFF  61                         PUSH_qimm   ; inline operand = 1
  $8D00  3B                         PUSH_quick   ; inline operand = 11
 >$8D01  0F                         LOADL_quick   ; inline operand = 15
  $8D02  EA 06                      CALLPTR_imm1           $06
  $8D04  D6 0D 8D                   JUMP_abs               $8D0D
 >$8D07  A4 4A 7B                   LOADL_abs              $7B4A (pick_saved_page)
  $8D0A  A8 FE 7A                   STORE_abs              $7AFE (list_page)
 >$8D0D  AC F5 CE                   CALL_abs               $CEF5 (msgbox_de54) {bytecode}
  $8D10  3C                         PUSH_quick   ; inline operand = 12
  $8D11  E9 8B CF 02                CALL_abs_imm1          $CF8B (draw_label_de6c) {bytecode}, $02
  $8D15  A4 FC 7A                   LOADL_abs              $7AFC (list_page_max)
  $8D18  A6 FE 7A                   LOADR_abs              $7AFE (list_page)
  $8D1B  C8                         UCMPGT
  $8D1C  D8 23 8D                   JUMPF_abs              $8D23
  $8D1F  4D                         LOADL_qimm   ; inline operand = 13
  $8D20  D6 2C 8D                   JUMP_abs               $8D2C
 >$8D23  A4 FC 7A                   LOADL_abs              $7AFC (list_page_max)
  $8D26  5D                         LOADR_qimm   ; inline operand = 13
  $8D27  B5                         MULT
  $8D28  B3                         PUSHL
  $8D29  09                         LOADL_quick   ; inline operand = 9
  $8D2A  B4                         POPR
  $8D2B  BC                         SUB
 >$8D2C  28                         STORE_quick   ; inline operand = 8
  $8D2D  6D                         PUSH_qimm   ; inline operand = 13
  $8D2E  61                         PUSH_qimm   ; inline operand = 1
  $8D2F  60                         PUSH_qimm   ; inline operand = 0
  $8D30  65                         PUSH_qimm   ; inline operand = 5
  $8D31  63                         PUSH_qimm   ; inline operand = 3
  $8D32  38                         PUSH_quick   ; inline operand = 8
  $8D33  8E 86 A4                   PUSH_imm2              $A486
  $8D36  8E F0 00                   PUSH_imm2              $00F0
  $8D39  62                         PUSH_qimm   ; inline operand = 2
  $8D3A  E9 18 C1 12                CALL_abs_imm1          $C118 (call_in_bank) {native}, $12
  $8D3E  2A                         STORE_quick   ; inline operand = 10
  $8D3F  0A                         LOADL_quick   ; inline operand = 10
  $8D40  8B FF                      BYTE_LOADR_imm1        -1
  $8D42  C1                         CMPNE
  $8D43  D8 4E 8D                   JUMPF_abs              $8D4E
  $8D46  A4 FE 7A                   LOADL_abs              $7AFE (list_page)
  $8D49  5D                         LOADR_qimm   ; inline operand = 13
  $8D4A  B5                         MULT
  $8D4B  1A                         LOADR_quick   ; inline operand = 10
  $8D4C  BB                         ADD
  $8D4D  2A                         STORE_quick   ; inline operand = 10
 >$8D4E  0A                         LOADL_quick   ; inline operand = 10
  $8D4F  8B FF                      BYTE_LOADR_imm1        -1
  $8D51  C1                         CMPNE
  $8D52  D8 61 8D                   JUMPF_abs              $8D61
  $8D55  0A                         LOADL_quick   ; inline operand = 10
  $8D56  51                         LOADR_qimm   ; inline operand = 1
  $8D57  C9                         UCMPGE
  $8D58  D8 0D 8D                   JUMPF_abs              $8D0D
  $8D5B  0A                         LOADL_quick   ; inline operand = 10
  $8D5C  19                         LOADR_quick   ; inline operand = 9
  $8D5D  C7                         UCMPLE
  $8D5E  D8 0D 8D                   JUMPF_abs              $8D0D
 >$8D61  0A                         LOADL_quick   ; inline operand = 10
  $8D62  8B FF                      BYTE_LOADR_imm1        -1
  $8D64  C0                         CMPEQ
  $8D65  D8 F0 8D                   JUMPF_abs              $8DF0
  $8D68  A4 FC 7A                   LOADL_abs              $7AFC (list_page_max)
  $8D6B  D8 EE 8D                   JUMPF_abs              $8DEE
  $8D6E  8D 13                      BYTE_PUSH_imm1         +19
  $8D70  63                         PUSH_qimm   ; inline operand = 3
  $8D71  E9 3A C4 04                CALL_abs_imm1          $C43A (set_cursor_xy) {bytecode}, $04
  $8D75  8E 1C 9E                   PUSH_imm2              $9E1C (msg_change)
  $8D78  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
 >$8D7C  AC 90 C1                   CALL_abs               $C190 (input_pending) {bytecode}
  $8D7F  D7 7C 8D                   JUMPT_abs              $8D7C
  $8D82  40                         LOADL_qimm   ; inline operand = 0
  $8D83  A8 BC 79                   STORE_abs              $79BC (menu_init_flag)
  $8D86  61                         PUSH_qimm   ; inline operand = 1
  $8D87  60                         PUSH_qimm   ; inline operand = 0
  $8D88  60                         PUSH_qimm   ; inline operand = 0
  $8D89  8D 13                      BYTE_PUSH_imm1         +19
  $8D8B  62                         PUSH_qimm   ; inline operand = 2
  $8D8C  61                         PUSH_qimm   ; inline operand = 1
  $8D8D  8E 86 A4                   PUSH_imm2              $A486
  $8D90  8E F0 00                   PUSH_imm2              $00F0
  $8D93  62                         PUSH_qimm   ; inline operand = 2
  $8D94  E9 18 C1 12                CALL_abs_imm1          $C118 (call_in_bank) {native}, $12
  $8D98  2A                         STORE_quick   ; inline operand = 10
  $8D99  60                         PUSH_qimm   ; inline operand = 0
  $8D9A  60                         PUSH_qimm   ; inline operand = 0
  $8D9B  61                         PUSH_qimm   ; inline operand = 1
  $8D9C  66                         PUSH_qimm   ; inline operand = 6
  $8D9D  8D 13                      BYTE_PUSH_imm1         +19
  $8D9F  63                         PUSH_qimm   ; inline operand = 3
  $8DA0  67                         PUSH_qimm   ; inline operand = 7
  $8DA1  E9 3F EE 0E                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0E
  $8DA5  0A                         LOADL_quick   ; inline operand = 10
  $8DA6  8B FF                      BYTE_LOADR_imm1        -1
  $8DA8  C0                         CMPEQ
  $8DA9  D8 AE 8D                   JUMPF_abs              $8DAE
  $8DAC  40                         LOADL_qimm   ; inline operand = 0
  $8DAD  CF                         RETURN
 >$8DAE  A4 FE 7A                   LOADL_abs              $7AFE (list_page)
  $8DB1  D0                         INC
  $8DB2  A8 FE 7A                   STORE_abs              $7AFE (list_page)
  $8DB5  A4 FE 7A                   LOADL_abs              $7AFE (list_page)
  $8DB8  A6 FC 7A                   LOADR_abs              $7AFC (list_page_max)
  $8DBB  C8                         UCMPGT
  $8DBC  D8 C3 8D                   JUMPF_abs              $8DC3
  $8DBF  40                         LOADL_qimm   ; inline operand = 0
  $8DC0  A8 FE 7A                   STORE_abs              $7AFE (list_page)
 >$8DC3  A4 FC 7A                   LOADL_abs              $7AFC (list_page_max)
  $8DC6  A6 FE 7A                   LOADR_abs              $7AFE (list_page)
  $8DC9  C8                         UCMPGT
  $8DCA  D8 D1 8D                   JUMPF_abs              $8DD1
  $8DCD  4D                         LOADL_qimm   ; inline operand = 13
  $8DCE  D6 DA 8D                   JUMP_abs               $8DDA
 >$8DD1  A4 FC 7A                   LOADL_abs              $7AFC (list_page_max)
  $8DD4  5D                         LOADR_qimm   ; inline operand = 13
  $8DD5  B5                         MULT
  $8DD6  B3                         PUSHL
  $8DD7  09                         LOADL_quick   ; inline operand = 9
  $8DD8  B4                         POPR
  $8DD9  BC                         SUB
 >$8DDA  B3                         PUSHL
  $8DDB  A4 FE 7A                   LOADL_abs              $7AFE (list_page)
  $8DDE  5D                         LOADR_qimm   ; inline operand = 13
  $8DDF  B5                         MULT
  $8DE0  D0                         INC
  $8DE1  B3                         PUSHL
  $8DE2  A4 FE 7A                   LOADL_abs              $7AFE (list_page)
  $8DE5  8B 1A                      BYTE_LOADR_imm1        +26
  $8DE7  B5                         MULT
  $8DE8  1B                         LOADR_quick   ; inline operand = 11
  $8DE9  BB                         ADD
  $8DEA  B3                         PUSHL
  $8DEB  D6 01 8D                   JUMP_abs               $8D01
 >$8DEE  40                         LOADL_qimm   ; inline operand = 0
  $8DEF  CF                         RETURN
 >$8DF0  A4 FE 7A                   LOADL_abs              $7AFE (list_page)
  $8DF3  A8 4A 7B                   STORE_abs              $7B4A (pick_saved_page)
  $8DF6  0A                         LOADL_quick   ; inline operand = 10
  $8DF7  D1                         DEC
  $8DF8  D2                         LSHIFT1
  $8DF9  1B                         LOADR_quick   ; inline operand = 11
  $8DFA  BB                         ADD
  $8DFB  B0                         DEREF
  $8DFC  CF                         RETURN

; ============================================================
; sub $8DFE   (frame_off=-6, body @ $8E03)
; ============================================================
  $8E03  8A 00 7B                   LOADL_imm2             $7B00
  $8E06  2B                         STORE_quick   ; inline operand = 11
  $8E07  40                         LOADL_qimm   ; inline operand = 0
  $8E08  29                         STORE_quick   ; inline operand = 9
  $8E09  89 23                      BYTE_LOADL_imm1        +35
  $8E0B  2A                         STORE_quick   ; inline operand = 10
 >$8E0C  0B                         LOADL_quick   ; inline operand = 11
  $8E0D  B0                         DEREF
  $8E0E  1C                         LOADR_quick   ; inline operand = 12
  $8E0F  C0                         CMPEQ
  $8E10  D8 15 8E                   JUMPF_abs              $8E15
  $8E13  09                         LOADL_quick   ; inline operand = 9
  $8E14  CF                         RETURN
 >$8E15  09                         LOADL_quick   ; inline operand = 9
  $8E16  D0                         INC
  $8E17  29                         STORE_quick   ; inline operand = 9
  $8E18  0B                         LOADL_quick   ; inline operand = 11
  $8E19  72                         ADD_qimm   ; inline operand = 2
  $8E1A  2B                         STORE_quick   ; inline operand = 11
  $8E1B  0A                         LOADL_quick   ; inline operand = 10
  $8E1C  D1                         DEC
  $8E1D  2A                         STORE_quick   ; inline operand = 10
  $8E1E  0A                         LOADL_quick   ; inline operand = 10
  $8E1F  D7 0C 8E                   JUMPT_abs              $8E0C
  $8E22  8A FF 00                   LOADL_imm2             $00FF
  $8E25  CF                         RETURN

; ============================================================
; sub $8E26   (frame_off=-2, body @ $8E2B)
; ============================================================
  $8E2B  61                         PUSH_qimm   ; inline operand = 1
  $8E2C  0C                         LOADL_quick   ; inline operand = 12
  $8E2D  8F 10                      BYTE_ADD_imm1          +16
  $8E2F  D3                         BYTE_DEREF
  $8E30  B3                         PUSHL
  $8E31  E9 A9 F2 04                CALL_abs_imm1          $F2A9 (max16) {native}, $04
  $8E35  2B                         STORE_quick   ; inline operand = 11
  $8E36  0B                         LOADL_quick   ; inline operand = 11
  $8E37  D1                         DEC
  $8E38  53                         LOADR_qimm   ; inline operand = 3
  $8E39  B8                         UDIV
  $8E3A  D0                         INC
  $8E3B  CF                         RETURN

; ============================================================
; sub $8E3C   (frame_off=+0, body @ $8E41)
; ============================================================
  $8E41  3D                         PUSH_quick   ; inline operand = 13
  $8E42  E9 26 8E 02                CALL_abs_imm1          $8E26 (officer_ship_count) {bytecode}, $02
  $8E46  1E                         LOADR_quick   ; inline operand = 14
  $8E47  BB                         ADD
  $8E48  B3                         PUSHL
  $8E49  0C                         LOADL_quick   ; inline operand = 12
  $8E4A  76                         ADD_qimm   ; inline operand = 6
  $8E4B  B0                         DEREF
  $8E4C  B4                         POPR
  $8E4D  C6                         UCMPLT
  $8E4E  D8 5A 8E                   JUMPF_abs              $8E5A
  $8E51  8E 23 9E                   PUSH_imm2              $9E23 (msg_war_funds_are_insufficient_w)
  $8E54  E9 8B CF 02                CALL_abs_imm1          $CF8B (draw_label_de6c) {bytecode}, $02
  $8E58  40                         LOADL_qimm   ; inline operand = 0
  $8E59  CF                         RETURN
 >$8E5A  41                         LOADL_qimm   ; inline operand = 1
  $8E5B  CF                         RETURN

; ============================================================
; sub $8E5C   (frame_off=-18, body @ $8E61)
; ============================================================
  $8E61  60                         PUSH_qimm   ; inline operand = 0
  $8E62  8D 46                      BYTE_PUSH_imm1         +70
  $8E64  8E B6 7A                   PUSH_imm2              $7AB6
  $8E67  E9 5C DD 06                CALL_abs_imm1          $DD5C {native}, $06
  $8E6B  41                         LOADL_qimm   ; inline operand = 1
  $8E6C  A8 4C 7B                   STORE_abs              $7B4C (pick_multi_active)
  $8E6F  8A 00 7B                   LOADL_imm2             $7B00
  $8E72  2A                         STORE_quick   ; inline operand = 10
  $8E73  40                         LOADL_qimm   ; inline operand = 0
  $8E74  26                         STORE_quick   ; inline operand = 6
  $8E75  40                         LOADL_qimm   ; inline operand = 0
  $8E76  24                         STORE_quick   ; inline operand = 4
  $8E77  0F                         LOADL_quick   ; inline operand = 15
  $8E78  50                         LOADR_qimm   ; inline operand = 0
  $8E79  C0                         CMPEQ
  $8E7A  23                         STORE_quick   ; inline operand = 3
  $8E7B  8E FC D2                   PUSH_imm2              $D2FC (deref_word)
  $8E7E  3A                         PUSH_quick   ; inline operand = 10
  $8E7F  3D                         PUSH_quick   ; inline operand = 13
  $8E80  E9 5B D4 06                CALL_abs_imm1          $D45B (build_officer_list) {bytecode}, $06
  $8E84  25                         STORE_quick   ; inline operand = 5
  $8E85  A8 48 7B                   STORE_abs              $7B48 (pick_saved_count)
  $8E88  40                         LOADL_qimm   ; inline operand = 0
  $8E89  A8 FE 7A                   STORE_abs              $7AFE (list_page)
  $8E8C  A8 4A 7B                   STORE_abs              $7B4A (pick_saved_page)
  $8E8F  05                         LOADL_quick   ; inline operand = 5
  $8E90  D1                         DEC
  $8E91  5D                         LOADR_qimm   ; inline operand = 13
  $8E92  B8                         UDIV
  $8E93  A8 FC 7A                   STORE_abs              $7AFC (list_page_max)
  $8E96  35                         PUSH_quick   ; inline operand = 5
  $8E97  A0 13 00                   BYTE_LOADL_far         $0013
  $8E9A  B3                         PUSHL
  $8E9B  E9 A5 F2 04                CALL_abs_imm1          $F2A5 (min16) {native}, $04
  $8E9F  A2 13 00                   BYTE_STORE_far         $0013
  $8EA2  61                         PUSH_qimm   ; inline operand = 1
  $8EA3  E9 5B 8B 02                CALL_abs_imm1          $8B5B (toggle_msgbox_overlay) {bytecode}, $02
  $8EA7  A4 FC 7A                   LOADL_abs              $7AFC (list_page_max)
  $8EAA  D8 B1 8E                   JUMPF_abs              $8EB1
  $8EAD  4D                         LOADL_qimm   ; inline operand = 13
  $8EAE  D6 B2 8E                   JUMP_abs               $8EB2
 >$8EB1  05                         LOADL_quick   ; inline operand = 5
 >$8EB2  B3                         PUSHL
  $8EB3  61                         PUSH_qimm   ; inline operand = 1
  $8EB4  3A                         PUSH_quick   ; inline operand = 10
  $8EB5  E9 32 84 06                CALL_abs_imm1          $8432 (draw_supply_roster) {bytecode}, $06
  $8EB9  D6 4D 8F                   JUMP_abs               $8F4D
 >$8EBC  8E 32 84                   PUSH_imm2              $8432 (draw_supply_roster)
  $8EBF  8E FC D2                   PUSH_imm2              $D2FC (deref_word)
  $8EC2  3D                         PUSH_quick   ; inline operand = 13
  $8EC3  3C                         PUSH_quick   ; inline operand = 12
  $8EC4  E9 AA 8C 08                CALL_abs_imm1          $8CAA (select_officer_from_list) {bytecode}, $08
  $8EC8  2B                         STORE_quick   ; inline operand = 11
  $8EC9  D8 57 8F                   JUMPF_abs              $8F57
  $8ECC  3B                         PUSH_quick   ; inline operand = 11
  $8ECD  E9 FE 8D 02                CALL_abs_imm1          $8DFE (find_selection_index) {bytecode}, $02
  $8ED1  28                         STORE_quick   ; inline operand = 8
  $8ED2  08                         LOADL_quick   ; inline operand = 8
  $8ED3  D2                         LSHIFT1
  $8ED4  8C B6 7A                   LOADR_imm2             $7AB6
  $8ED7  BB                         ADD
  $8ED8  B0                         DEREF
  $8ED9  D7 EE 8E                   JUMPT_abs              $8EEE
  $8EDC  03                         LOADL_quick   ; inline operand = 3
  $8EDD  D8 EA 8E                   JUMPF_abs              $8EEA
  $8EE0  34                         PUSH_quick   ; inline operand = 4
  $8EE1  3B                         PUSH_quick   ; inline operand = 11
  $8EE2  3D                         PUSH_quick   ; inline operand = 13
  $8EE3  E9 3C 8E 06                CALL_abs_imm1          $8E3C (check_gold_for_ships) {bytecode}, $06
  $8EE7  D8 29 8F                   JUMPF_abs              $8F29
 >$8EEA  40                         LOADL_qimm   ; inline operand = 0
 >$8EEB  D7 4D 8F                   JUMPT_abs              $8F4D
 >$8EEE  08                         LOADL_quick   ; inline operand = 8
  $8EEF  D2                         LSHIFT1
  $8EF0  8C B6 7A                   LOADR_imm2             $7AB6
  $8EF3  BB                         ADD
  $8EF4  B0                         DEREF
  $8EF5  D7 08 8F                   JUMPT_abs              $8F08
  $8EF8  3F                         PUSH_quick   ; inline operand = 15
  $8EF9  3B                         PUSH_quick   ; inline operand = 11
  $8EFA  8E A2 A1                   PUSH_imm2              $A1A2
  $8EFD  8E F0 00                   PUSH_imm2              $00F0
  $8F00  62                         PUSH_qimm   ; inline operand = 2
  $8F01  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
  $8F05  D8 4D 8F                   JUMPF_abs              $8F4D
 >$8F08  08                         LOADL_quick   ; inline operand = 8
  $8F09  D2                         LSHIFT1
  $8F0A  8C B6 7A                   LOADR_imm2             $7AB6
  $8F0D  BB                         ADD
  $8F0E  B0                         DEREF
  $8F0F  D8 2D 8F                   JUMPF_abs              $8F2D
  $8F12  3B                         PUSH_quick   ; inline operand = 11
  $8F13  E9 26 8E 02                CALL_abs_imm1          $8E26 (officer_ship_count) {bytecode}, $02
  $8F17  CD                         SWAP
  $8F18  04                         LOADL_quick   ; inline operand = 4
  $8F19  BC                         SUB
  $8F1A  24                         STORE_quick   ; inline operand = 4
  $8F1B  08                         LOADL_quick   ; inline operand = 8
  $8F1C  D2                         LSHIFT1
  $8F1D  8C B6 7A                   LOADR_imm2             $7AB6
  $8F20  BB                         ADD
  $8F21  B3                         PUSHL
  $8F22  40                         LOADL_qimm   ; inline operand = 0
  $8F23  B1                         POPSTORE
  $8F24  06                         LOADL_quick   ; inline operand = 6
  $8F25  D1                         DEC
  $8F26  D6 41 8F                   JUMP_abs               $8F41
 >$8F29  41                         LOADL_qimm   ; inline operand = 1
  $8F2A  D6 EB 8E                   JUMP_abs               $8EEB
 >$8F2D  3B                         PUSH_quick   ; inline operand = 11
  $8F2E  E9 26 8E 02                CALL_abs_imm1          $8E26 (officer_ship_count) {bytecode}, $02
  $8F32  CD                         SWAP
  $8F33  04                         LOADL_quick   ; inline operand = 4
  $8F34  BB                         ADD
  $8F35  24                         STORE_quick   ; inline operand = 4
  $8F36  08                         LOADL_quick   ; inline operand = 8
  $8F37  D2                         LSHIFT1
  $8F38  8C B6 7A                   LOADR_imm2             $7AB6
  $8F3B  BB                         ADD
  $8F3C  B3                         PUSHL
  $8F3D  41                         LOADL_qimm   ; inline operand = 1
  $8F3E  B1                         POPSTORE
  $8F3F  06                         LOADL_quick   ; inline operand = 6
  $8F40  D0                         INC
 >$8F41  26                         STORE_quick   ; inline operand = 6
  $8F42  08                         LOADL_quick   ; inline operand = 8
  $8F43  D0                         INC
  $8F44  B3                         PUSHL
  $8F45  E9 93 83 02                CALL_abs_imm1          $8393 (draw_supply_marker) {bytecode}, $02
  $8F49  41                         LOADL_qimm   ; inline operand = 1
  $8F4A  A8 BC 79                   STORE_abs              $79BC (menu_init_flag)
 >$8F4D  A0 13 00                   BYTE_LOADL_far         $0013
  $8F50  B3                         PUSHL
  $8F51  06                         LOADL_quick   ; inline operand = 6
  $8F52  B4                         POPR
  $8F53  C6                         UCMPLT
  $8F54  D7 BC 8E                   JUMPT_abs              $8EBC
 >$8F57  40                         LOADL_qimm   ; inline operand = 0
  $8F58  A8 BC 79                   STORE_abs              $79BC (menu_init_flag)
  $8F5B  40                         LOADL_qimm   ; inline operand = 0
  $8F5C  28                         STORE_quick   ; inline operand = 8
  $8F5D  40                         LOADL_qimm   ; inline operand = 0
  $8F5E  29                         STORE_quick   ; inline operand = 9
  $8F5F  40                         LOADL_qimm   ; inline operand = 0
  $8F60  27                         STORE_quick   ; inline operand = 7
 >$8F61  08                         LOADL_quick   ; inline operand = 8
  $8F62  D2                         LSHIFT1
  $8F63  8C B6 7A                   LOADR_imm2             $7AB6
  $8F66  BB                         ADD
  $8F67  B0                         DEREF
  $8F68  D8 75 8F                   JUMPF_abs              $8F75
  $8F6B  3E                         PUSH_quick   ; inline operand = 14
  $8F6C  0A                         LOADL_quick   ; inline operand = 10
  $8F6D  B0                         DEREF
  $8F6E  B1                         POPSTORE
  $8F6F  0E                         LOADL_quick   ; inline operand = 14
  $8F70  72                         ADD_qimm   ; inline operand = 2
  $8F71  2E                         STORE_quick   ; inline operand = 14
  $8F72  09                         LOADL_quick   ; inline operand = 9
  $8F73  D0                         INC
  $8F74  29                         STORE_quick   ; inline operand = 9
 >$8F75  0A                         LOADL_quick   ; inline operand = 10
  $8F76  72                         ADD_qimm   ; inline operand = 2
  $8F77  2A                         STORE_quick   ; inline operand = 10
  $8F78  08                         LOADL_quick   ; inline operand = 8
  $8F79  D0                         INC
  $8F7A  28                         STORE_quick   ; inline operand = 8
  $8F7B  07                         LOADL_quick   ; inline operand = 7
  $8F7C  D0                         INC
  $8F7D  27                         STORE_quick   ; inline operand = 7
  $8F7E  07                         LOADL_quick   ; inline operand = 7
  $8F7F  8B 23                      BYTE_LOADR_imm1        +35
  $8F81  C6                         UCMPLT
  $8F82  D7 61 8F                   JUMPT_abs              $8F61
  $8F85  40                         LOADL_qimm   ; inline operand = 0
  $8F86  A8 4C 7B                   STORE_abs              $7B4C (pick_multi_active)
  $8F89  60                         PUSH_qimm   ; inline operand = 0
  $8F8A  8D 46                      BYTE_PUSH_imm1         +70
  $8F8C  8E B6 7A                   PUSH_imm2              $7AB6
  $8F8F  E9 5C DD 06                CALL_abs_imm1          $DD5C {native}, $06
  $8F93  60                         PUSH_qimm   ; inline operand = 0
  $8F94  E9 5B 8B 02                CALL_abs_imm1          $8B5B (toggle_msgbox_overlay) {bytecode}, $02
  $8F98  09                         LOADL_quick   ; inline operand = 9
  $8F99  CF                         RETURN

; ============================================================
; sub $8F9A   (frame_off=+0, body @ $8F9F)
; ============================================================
  $8F9F  3D                         PUSH_quick   ; inline operand = 13
  $8FA0  61                         PUSH_qimm   ; inline operand = 1
  $8FA1  3C                         PUSH_quick   ; inline operand = 12
  $8FA2  E9 F4 CD 06                CALL_abs_imm1          $CDF4 (prompt_number) {bytecode}, $06
  $8FA6  CF                         RETURN

; ============================================================
; sub $8FA7   (frame_off=-6, body @ $8FAC)
; ============================================================
  $8FAC  8A 47 79                   LOADL_imm2             $7947 (officer_list_buf)
  $8FAF  2B                         STORE_quick   ; inline operand = 11
  $8FB0  8E FC D2                   PUSH_imm2              $D2FC (deref_word)
  $8FB3  3B                         PUSH_quick   ; inline operand = 11
  $8FB4  3C                         PUSH_quick   ; inline operand = 12
  $8FB5  E9 5B D4 06                CALL_abs_imm1          $D45B (build_officer_list) {bytecode}, $06
  $8FB9  2A                         STORE_quick   ; inline operand = 10
  $8FBA  40                         LOADL_qimm   ; inline operand = 0
  $8FBB  29                         STORE_quick   ; inline operand = 9
  $8FBC  D6 D3 8F                   JUMP_abs               $8FD3
 >$8FBF  0B                         LOADL_quick   ; inline operand = 11
  $8FC0  B0                         DEREF
  $8FC1  8F 11                      BYTE_ADD_imm1          +17
  $8FC3  D3                         BYTE_DEREF
  $8FC4  8B 40                      BYTE_LOADR_imm1        +64
  $8FC6  DA                         AND
  $8FC7  D8 CD 8F                   JUMPF_abs              $8FCD
  $8FCA  09                         LOADL_quick   ; inline operand = 9
  $8FCB  D0                         INC
  $8FCC  29                         STORE_quick   ; inline operand = 9
 >$8FCD  0B                         LOADL_quick   ; inline operand = 11
  $8FCE  72                         ADD_qimm   ; inline operand = 2
  $8FCF  2B                         STORE_quick   ; inline operand = 11
  $8FD0  0A                         LOADL_quick   ; inline operand = 10
  $8FD1  D1                         DEC
  $8FD2  2A                         STORE_quick   ; inline operand = 10
 >$8FD3  0A                         LOADL_quick   ; inline operand = 10
  $8FD4  D7 BF 8F                   JUMPT_abs              $8FBF
  $8FD7  09                         LOADL_quick   ; inline operand = 9
  $8FD8  CF                         RETURN

; ============================================================
; sub $8FD9   (frame_off=+0, body @ $8FDE)
; ============================================================
  $8FDE  A0 0B 00                   BYTE_LOADL_far         $000B
  $8FE1  8C 38 72                   LOADR_imm2             $7238
  $8FE4  BB                         ADD
  $8FE5  D3                         BYTE_DEREF
  $8FE6  8B 12                      BYTE_LOADR_imm1        +18
  $8FE8  B5                         MULT
  $8FE9  8C 09 60                   LOADR_imm2             $6009
  $8FEC  BB                         ADD
  $8FED  D3                         BYTE_DEREF
  $8FEE  8B 18                      BYTE_LOADR_imm1        +24
  $8FF0  B5                         MULT
  $8FF1  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $8FF4  BB                         ADD
  $8FF5  CF                         RETURN

; ============================================================
; sub $8FF6   (frame_off=-28, body @ $8FFB)
; ============================================================
  $8FFB  A0 0B 00                   BYTE_LOADL_far         $000B
  $8FFE  B3                         PUSHL
  $8FFF  E9 D9 8F 02                CALL_abs_imm1          $8FD9 (officer_target_prefecture) {bytecode}, $02
  $9003  2B                         STORE_quick   ; inline operand = 11
  $9004  A0 0D 00                   BYTE_LOADL_far         $000D
  $9007  B3                         PUSHL
  $9008  E9 D9 8F 02                CALL_abs_imm1          $8FD9 (officer_target_prefecture) {bytecode}, $02
  $900C  2A                         STORE_quick   ; inline operand = 10
  $900D  A4 CA 79                   LOADL_abs              $79CA (map_focus)
  $9010  29                         STORE_quick   ; inline operand = 9
  $9011  0B                         LOADL_quick   ; inline operand = 11
  $9012  A8 CA 79                   STORE_abs              $79CA (map_focus)
 >$9015  61                         PUSH_qimm   ; inline operand = 1
  $9016  61                         PUSH_qimm   ; inline operand = 1
  $9017  65                         PUSH_qimm   ; inline operand = 5
  $9018  64                         PUSH_qimm   ; inline operand = 4
  $9019  65                         PUSH_qimm   ; inline operand = 5
  $901A  8E A5 A7                   PUSH_imm2              $A7A5
  $901D  8E F0 00                   PUSH_imm2              $00F0
  $9020  62                         PUSH_qimm   ; inline operand = 2
  $9021  E9 18 C1 10                CALL_abs_imm1          $C118 (call_in_bank) {native}, $10
  $9025  3E                         PUSH_quick   ; inline operand = 14
  $9026  3F                         PUSH_quick   ; inline operand = 15
  $9027  3A                         PUSH_quick   ; inline operand = 10
  $9028  E9 8F 8A 06                CALL_abs_imm1          $8A8F (draw_recruit_target_card) {bytecode}, $06
  $902C  3A                         PUSH_quick   ; inline operand = 10
  $902D  E9 81 D0 02                CALL_abs_imm1          $D081 (sub_matches_player) {bytecode}, $02
  $9031  27                         STORE_quick   ; inline operand = 7
  $9032  AC 15 CF                   CALL_abs               $CF15 (msgbox_de5c) {bytecode}
  $9035  A0 0D 00                   BYTE_LOADL_far         $000D
  $9038  8C 38 72                   LOADR_imm2             $7238
  $903B  BB                         ADD
  $903C  D3                         BYTE_DEREF
  $903D  8B 12                      BYTE_LOADR_imm1        +18
  $903F  B5                         MULT
  $9040  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $9043  BB                         ADD
  $9044  B3                         PUSHL
  $9045  E9 B8 D1 02                CALL_abs_imm1          $D1B8 (load_char_record) {bytecode}, $02
  $9049  B3                         PUSHL
  $904A  DE E4 FF                   LEAL_far               $FFE4
  $904D  B3                         PUSHL
  $904E  E9 7F DD 04                CALL_abs_imm1          $DD7F {native}, $04
  $9052  0B                         LOADL_quick   ; inline operand = 11
  $9053  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $9056  BC                         SUB
  $9057  8B 18                      BYTE_LOADR_imm1        +24
  $9059  B8                         UDIV
  $905A  D0                         INC
  $905B  B3                         PUSHL
  $905C  A0 0B 00                   BYTE_LOADL_far         $000B
  $905F  8C 38 72                   LOADR_imm2             $7238
  $9062  BB                         ADD
  $9063  D3                         BYTE_DEREF
  $9064  8B 12                      BYTE_LOADR_imm1        +18
  $9066  B5                         MULT
  $9067  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $906A  BB                         ADD
  $906B  B3                         PUSHL
  $906C  E9 B8 D1 02                CALL_abs_imm1          $D1B8 (load_char_record) {bytecode}, $02
  $9070  B3                         PUSHL
  $9071  DE E4 FF                   LEAL_far               $FFE4
  $9074  B3                         PUSHL
  $9075  8E 43 9E                   PUSH_imm2              $9E43 (msg_brother_ofprefecture_has_offeredto_form)
  $9078  E9 35 CF 08                CALL_abs_imm1          $CF35 (draw_titled_de64) {bytecode}, $08
  $907C  61                         PUSH_qimm   ; inline operand = 1
  $907D  60                         PUSH_qimm   ; inline operand = 0
  $907E  67                         PUSH_qimm   ; inline operand = 7
  $907F  8D 1A                      BYTE_PUSH_imm1         +26
  $9081  63                         PUSH_qimm   ; inline operand = 3
  $9082  62                         PUSH_qimm   ; inline operand = 2
  $9083  8E 86 A4                   PUSH_imm2              $A486
  $9086  8E F0 00                   PUSH_imm2              $00F0
  $9089  62                         PUSH_qimm   ; inline operand = 2
  $908A  E9 18 C1 12                CALL_abs_imm1          $C118 (call_in_bank) {native}, $12
  $908E  26                         STORE_quick   ; inline operand = 6
  $908F  06                         LOADL_quick   ; inline operand = 6
  $9090  8B FF                      BYTE_LOADR_imm1        -1
  $9092  C0                         CMPEQ
  $9093  D8 AE 90                   JUMPF_abs              $90AE
  $9096  8E 42 A8                   PUSH_imm2              $A842
  $9099  8E F0 00                   PUSH_imm2              $00F0
  $909C  62                         PUSH_qimm   ; inline operand = 2
  $909D  E9 18 C1 06                CALL_abs_imm1          $C118 (call_in_bank) {native}, $06
  $90A1  AC 15 CF                   CALL_abs               $CF15 (msgbox_de5c) {bytecode}
  $90A4  8D 17                      BYTE_PUSH_imm1         +23
  $90A6  69                         PUSH_qimm   ; inline operand = 9
  $90A7  E9 E9 82 04                CALL_abs_imm1          $82E9 (press_a_prompt) {bytecode}, $04
  $90AB  D6 15 90                   JUMP_abs               $9015
 >$90AE  06                         LOADL_quick   ; inline operand = 6
  $90AF  51                         LOADR_qimm   ; inline operand = 1
  $90B0  C0                         CMPEQ
  $90B1  28                         STORE_quick   ; inline operand = 8
  $90B2  09                         LOADL_quick   ; inline operand = 9
  $90B3  A8 CA 79                   STORE_abs              $79CA (map_focus)
  $90B6  AC 15 CF                   CALL_abs               $CF15 (msgbox_de5c) {bytecode}
  $90B9  8E A2 9E                   PUSH_imm2              $9EA2
  $90BC  E9 8B CF 02                CALL_abs_imm1          $CF8B (draw_label_de6c) {bytecode}, $02
  $90C0  08                         LOADL_quick   ; inline operand = 8
  $90C1  D8 E3 90                   JUMPF_abs              $90E3
  $90C4  A0 0B 00                   BYTE_LOADL_far         $000B
  $90C7  8C 38 72                   LOADR_imm2             $7238
  $90CA  BB                         ADD
  $90CB  D3                         BYTE_DEREF
  $90CC  8B 12                      BYTE_LOADR_imm1        +18
  $90CE  B5                         MULT
  $90CF  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $90D2  BB                         ADD
  $90D3  B3                         PUSHL
  $90D4  E9 B8 D1 02                CALL_abs_imm1          $D1B8 (load_char_record) {bytecode}, $02
  $90D8  B3                         PUSHL
  $90D9  8E A7 9E                   PUSH_imm2              $9EA7 (msg_we_have_allied_withbrother_w)
  $90DC  E9 35 CF 04                CALL_abs_imm1          $CF35 (draw_titled_de64) {bytecode}, $04
  $90E0  D6 EA 90                   JUMP_abs               $90EA
 >$90E3  8E C9 9E                   PUSH_imm2              $9EC9 (msg_we_didn_t_ally_with)
  $90E6  E9 8B CF 02                CALL_abs_imm1          $CF8B (draw_label_de6c) {bytecode}, $02
 >$90EA  07                         LOADL_quick   ; inline operand = 7
  $90EB  D8 F5 90                   JUMPF_abs              $90F5
  $90EE  8E E6 9E                   PUSH_imm2              $9EE6
  $90F1  E9 8B CF 02                CALL_abs_imm1          $CF8B (draw_label_de6c) {bytecode}, $02
 >$90F5  8E 42 A8                   PUSH_imm2              $A842
  $90F8  8E F0 00                   PUSH_imm2              $00F0
  $90FB  62                         PUSH_qimm   ; inline operand = 2
  $90FC  E9 18 C1 06                CALL_abs_imm1          $C118 (call_in_bank) {native}, $06
  $9100  08                         LOADL_quick   ; inline operand = 8
  $9101  CF                         RETURN

; ============================================================
; sub $9102   (frame_off=-16, body @ $9107)
; ============================================================
  $9107  8A ED 77                   LOADL_imm2             $77ED
  $910A  29                         STORE_quick   ; inline operand = 9
  $910B  8A DF 77                   LOADL_imm2             $77DF (battle_roster)
  $910E  2B                         STORE_quick   ; inline operand = 11
  $910F  0B                         LOADL_quick   ; inline operand = 11
  $9110  77                         ADD_qimm   ; inline operand = 7
  $9111  2A                         STORE_quick   ; inline operand = 10
  $9112  3B                         PUSH_quick   ; inline operand = 11
  $9113  0C                         LOADL_quick   ; inline operand = 12
  $9114  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $9117  BC                         SUB
  $9118  8B 18                      BYTE_LOADR_imm1        +24
  $911A  B8                         UDIV
  $911B  D4                         BYTE_POPSTORE
  $911C  40                         LOADL_qimm   ; inline operand = 0
  $911D  28                         STORE_quick   ; inline operand = 8
  $911E  0D                         LOADL_quick   ; inline operand = 13
  $911F  8F 16                      BYTE_ADD_imm1          +22
  $9121  B0                         DEREF
  $9122  73                         ADD_qimm   ; inline operand = 3
  $9123  D3                         BYTE_DEREF
  $9124  8B 12                      BYTE_LOADR_imm1        +18
  $9126  B5                         MULT
  $9127  8C 16 60                   LOADR_imm2             $6016
  $912A  BB                         ADD
  $912B  D3                         BYTE_DEREF
  $912C  8B 3F                      BYTE_LOADR_imm1        +63
  $912E  DA                         AND
  $912F  D7 57 91                   JUMPT_abs              $9157
  $9132  8D 64                      BYTE_PUSH_imm1         +100
  $9134  6A                         PUSH_qimm   ; inline operand = 10
  $9135  0C                         LOADL_quick   ; inline operand = 12
  $9136  8F 16                      BYTE_ADD_imm1          +22
  $9138  B0                         DEREF
  $9139  73                         ADD_qimm   ; inline operand = 3
  $913A  D3                         BYTE_DEREF
  $913B  8B 12                      BYTE_LOADR_imm1        +18
  $913D  B5                         MULT
  $913E  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $9141  BB                         ADD
  $9142  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $9145  BC                         SUB
  $9146  8B 12                      BYTE_LOADR_imm1        +18
  $9148  B8                         UDIV
  $9149  B3                         PUSHL
  $914A  E9 69 C1 02                CALL_abs_imm1          $C169 {native}, $02
  $914E  8C 6F 72                   LOADR_imm2             $726F
  $9151  BB                         ADD
  $9152  B3                         PUSHL
  $9153  E9 29 E2 06                CALL_abs_imm1          $E229 (add_byte_clamped) {bytecode}, $06
 >$9157  0E                         LOADL_quick   ; inline operand = 14
  $9158  B0                         DEREF
  $9159  B3                         PUSHL
  $915A  E9 6D D7 02                CALL_abs_imm1          $D76D (is_recruitable) {bytecode}, $02
  $915E  D8 AE 91                   JUMPF_abs              $91AE
  $9161  0B                         LOADL_quick   ; inline operand = 11
  $9162  D0                         INC
  $9163  B3                         PUSHL
  $9164  4F                         LOADL_qimm   ; inline operand = 15
  $9165  D4                         BYTE_POPSTORE
  $9166  0B                         LOADL_quick   ; inline operand = 11
  $9167  72                         ADD_qimm   ; inline operand = 2
  $9168  B3                         PUSHL
  $9169  4F                         LOADL_qimm   ; inline operand = 15
  $916A  D4                         BYTE_POPSTORE
  $916B  0E                         LOADL_quick   ; inline operand = 14
  $916C  B0                         DEREF
  $916D  24                         STORE_quick   ; inline operand = 4
  $916E  04                         LOADL_quick   ; inline operand = 4
  $916F  8F 11                      BYTE_ADD_imm1          +17
  $9171  D3                         BYTE_DEREF
  $9172  8B 3F                      BYTE_LOADR_imm1        +63
  $9174  DA                         AND
  $9175  53                         LOADR_qimm   ; inline operand = 3
  $9176  C0                         CMPEQ
  $9177  D8 83 91                   JUMPF_abs              $9183
  $917A  0B                         LOADL_quick   ; inline operand = 11
  $917B  73                         ADD_qimm   ; inline operand = 3
  $917C  B3                         PUSHL
  $917D  0E                         LOADL_quick   ; inline operand = 14
 >$917E  B0                         DEREF
  $917F  B1                         POPSTORE
  $9180  D6 24 92                   JUMP_abs               $9224
 >$9183  0E                         LOADL_quick   ; inline operand = 14
  $9184  85 F3                      STORE_near             $F3
  $9186  0F                         LOADL_quick   ; inline operand = 15
 >$9187  27                         STORE_quick   ; inline operand = 7
  $9188  07                         LOADL_quick   ; inline operand = 7
  $9189  D8 24 92                   JUMPF_abs              $9224
  $918C  81 F3                      LOADL_near             $F3
  $918E  B0                         DEREF
  $918F  24                         STORE_quick   ; inline operand = 4
  $9190  04                         LOADL_quick   ; inline operand = 4
  $9191  8F 11                      BYTE_ADD_imm1          +17
  $9193  D3                         BYTE_DEREF
  $9194  8B 3F                      BYTE_LOADR_imm1        +63
  $9196  DA                         AND
  $9197  53                         LOADR_qimm   ; inline operand = 3
  $9198  C0                         CMPEQ
  $9199  D8 A4 91                   JUMPF_abs              $91A4
  $919C  0B                         LOADL_quick   ; inline operand = 11
  $919D  73                         ADD_qimm   ; inline operand = 3
  $919E  B3                         PUSHL
  $919F  81 F3                      LOADL_near             $F3
  $91A1  D6 7E 91                   JUMP_abs               $917E
 >$91A4  81 F3                      LOADL_near             $F3
  $91A6  72                         ADD_qimm   ; inline operand = 2
  $91A7  85 F3                      STORE_near             $F3
  $91A9  07                         LOADL_quick   ; inline operand = 7
  $91AA  D1                         DEC
  $91AB  D6 87 91                   JUMP_abs               $9187
 >$91AE  0B                         LOADL_quick   ; inline operand = 11
  $91AF  D0                         INC
  $91B0  B3                         PUSHL
  $91B1  0C                         LOADL_quick   ; inline operand = 12
  $91B2  8F 14                      BYTE_ADD_imm1          +20
  $91B4  D3                         BYTE_DEREF
  $91B5  D4                         BYTE_POPSTORE
  $91B6  0B                         LOADL_quick   ; inline operand = 11
  $91B7  72                         ADD_qimm   ; inline operand = 2
  $91B8  B3                         PUSHL
  $91B9  0C                         LOADL_quick   ; inline operand = 12
  $91BA  8F 13                      BYTE_ADD_imm1          +19
  $91BC  D3                         BYTE_DEREF
  $91BD  D4                         BYTE_POPSTORE
  $91BE  0B                         LOADL_quick   ; inline operand = 11
  $91BF  73                         ADD_qimm   ; inline operand = 3
  $91C0  B3                         PUSHL
  $91C1  0C                         LOADL_quick   ; inline operand = 12
  $91C2  8F 16                      BYTE_ADD_imm1          +22
  $91C4  B0                         DEREF
  $91C5  B1                         POPSTORE
  $91C6  87 13                      PUSH_near              $13
  $91C8  0C                         LOADL_quick   ; inline operand = 12
  $91C9  78                         ADD_qimm   ; inline operand = 8
  $91CA  B3                         PUSHL
  $91CB  E9 75 E1 04                CALL_abs_imm1          $E175 (sub_word_saturating) {bytecode}, $04
  $91CF  3C                         PUSH_quick   ; inline operand = 12
  $91D0  E9 14 D0 02                CALL_abs_imm1          $D014 (list_count) {bytecode}, $02
  $91D4  1F                         LOADR_quick   ; inline operand = 15
  $91D5  C0                         CMPEQ
  $91D6  D8 24 92                   JUMPF_abs              $9224
  $91D9  0C                         LOADL_quick   ; inline operand = 12
  $91DA  8F 16                      BYTE_ADD_imm1          +22
  $91DC  B0                         DEREF
  $91DD  D8 FD 91                   JUMPF_abs              $91FD
  $91E0  0C                         LOADL_quick   ; inline operand = 12
  $91E1  8F 12                      BYTE_ADD_imm1          +18
  $91E3  D3                         BYTE_DEREF
  $91E4  8B 28                      BYTE_LOADR_imm1        +40
  $91E6  C9                         UCMPGE
  $91E7  D8 FD 91                   JUMPF_abs              $91FD
  $91EA  6C                         PUSH_qimm   ; inline operand = 12
  $91EB  0C                         LOADL_quick   ; inline operand = 12
  $91EC  8F 16                      BYTE_ADD_imm1          +22
  $91EE  B0                         DEREF
  $91EF  73                         ADD_qimm   ; inline operand = 3
  $91F0  D3                         BYTE_DEREF
  $91F1  8B 12                      BYTE_LOADR_imm1        +18
  $91F3  B5                         MULT
  $91F4  8C 13 60                   LOADR_imm2             $6013 (char0_popularity)
  $91F7  BB                         ADD
  $91F8  B3                         PUSHL
  $91F9  E9 75 E1 04                CALL_abs_imm1          $E175 (sub_word_saturating) {bytecode}, $04
 >$91FD  0C                         LOADL_quick   ; inline operand = 12
  $91FE  8F 16                      BYTE_ADD_imm1          +22
  $9200  B3                         PUSHL
  $9201  40                         LOADL_qimm   ; inline operand = 0
  $9202  B1                         POPSTORE
  $9203  0C                         LOADL_quick   ; inline operand = 12
  $9204  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $9207  BC                         SUB
  $9208  8B 18                      BYTE_LOADR_imm1        +24
  $920A  B8                         UDIV
  $920B  8C 90 72                   LOADR_imm2             $7290 (prefecture_flag)
  $920E  BB                         ADD
  $920F  B3                         PUSHL
  $9210  40                         LOADL_qimm   ; inline operand = 0
  $9211  D4                         BYTE_POPSTORE
  $9212  0C                         LOADL_quick   ; inline operand = 12
  $9213  8F 13                      BYTE_ADD_imm1          +19
  $9215  B3                         PUSHL
  $9216  40                         LOADL_qimm   ; inline operand = 0
  $9217  D4                         BYTE_POPSTORE
  $9218  0C                         LOADL_quick   ; inline operand = 12
  $9219  8F 14                      BYTE_ADD_imm1          +20
  $921B  B3                         PUSHL
  $921C  40                         LOADL_qimm   ; inline operand = 0
  $921D  D4                         BYTE_POPSTORE
  $921E  0C                         LOADL_quick   ; inline operand = 12
  $921F  8F 12                      BYTE_ADD_imm1          +18
  $9221  B3                         PUSHL
  $9222  40                         LOADL_qimm   ; inline operand = 0
  $9223  D4                         BYTE_POPSTORE
 >$9224  0B                         LOADL_quick   ; inline operand = 11
  $9225  75                         ADD_qimm   ; inline operand = 5
  $9226  B3                         PUSHL
  $9227  81 13                      LOADL_near             $13
  $9229  B1                         POPSTORE
  $922A  3A                         PUSH_quick   ; inline operand = 10
  $922B  0D                         LOADL_quick   ; inline operand = 13
  $922C  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $922F  BC                         SUB
  $9230  8B 18                      BYTE_LOADR_imm1        +24
  $9232  B8                         UDIV
  $9233  D4                         BYTE_POPSTORE
  $9234  0A                         LOADL_quick   ; inline operand = 10
  $9235  D0                         INC
  $9236  B3                         PUSHL
  $9237  0D                         LOADL_quick   ; inline operand = 13
  $9238  8F 14                      BYTE_ADD_imm1          +20
  $923A  D3                         BYTE_DEREF
  $923B  D4                         BYTE_POPSTORE
  $923C  0A                         LOADL_quick   ; inline operand = 10
  $923D  72                         ADD_qimm   ; inline operand = 2
  $923E  B3                         PUSHL
  $923F  0D                         LOADL_quick   ; inline operand = 13
  $9240  8F 13                      BYTE_ADD_imm1          +19
  $9242  D3                         BYTE_DEREF
  $9243  D4                         BYTE_POPSTORE
  $9244  0A                         LOADL_quick   ; inline operand = 10
  $9245  75                         ADD_qimm   ; inline operand = 5
  $9246  B3                         PUSHL
  $9247  0D                         LOADL_quick   ; inline operand = 13
  $9248  78                         ADD_qimm   ; inline operand = 8
  $9249  B0                         DEREF
  $924A  B1                         POPSTORE
  $924B  0A                         LOADL_quick   ; inline operand = 10
  $924C  73                         ADD_qimm   ; inline operand = 3
  $924D  B3                         PUSHL
  $924E  0D                         LOADL_quick   ; inline operand = 13
  $924F  8F 16                      BYTE_ADD_imm1          +22
  $9251  B0                         DEREF
  $9252  B1                         POPSTORE
  $9253  D6 B2 92                   JUMP_abs               $92B2
 >$9256  60                         PUSH_qimm   ; inline operand = 0
  $9257  0E                         LOADL_quick   ; inline operand = 14
  $9258  B0                         DEREF
  $9259  B3                         PUSHL
  $925A  E9 89 8C 04                CALL_abs_imm1          $8C89 (apply_command_body) {bytecode}, $04
  $925E  39                         PUSH_quick   ; inline operand = 9
  $925F  0E                         LOADL_quick   ; inline operand = 14
  $9260  B0                         DEREF
  $9261  B1                         POPSTORE
  $9262  89 10                      BYTE_LOADL_imm1        +16
  $9264  A2 F5 FF                   BYTE_STORE_far         $FFF5
  $9267  0E                         LOADL_quick   ; inline operand = 14
  $9268  B0                         DEREF
  $9269  B3                         PUSHL
  $926A  E9 26 8E 02                CALL_abs_imm1          $8E26 (officer_ship_count) {bytecode}, $02
  $926E  CD                         SWAP
  $926F  08                         LOADL_quick   ; inline operand = 8
  $9270  BB                         ADD
  $9271  28                         STORE_quick   ; inline operand = 8
  $9272  61                         PUSH_qimm   ; inline operand = 1
  $9273  DE F2 FF                   LEAL_far               $FFF2
  $9276  B3                         PUSHL
  $9277  0E                         LOADL_quick   ; inline operand = 14
  $9278  B0                         DEREF
  $9279  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $927C  BC                         SUB
  $927D  8B 12                      BYTE_LOADR_imm1        +18
  $927F  B8                         UDIV
  $9280  8B 18                      BYTE_LOADR_imm1        +24
  $9282  B5                         MULT
  $9283  8C 17 80                   LOADR_imm2             $8017
  $9286  BB                         ADD
  $9287  B3                         PUSHL
  $9288  8E FB 00                   PUSH_imm2              $00FB
  $928B  61                         PUSH_qimm   ; inline operand = 1
  $928C  E9 DC F2 0A                CALL_abs_imm1          $F2DC (memcpy_banked) {native}, $0A
  $9290  A0 F2 FF                   BYTE_LOADL_far         $FFF2
  $9293  8B 40                      BYTE_LOADR_imm1        +64
  $9295  DA                         AND
  $9296  D8 A2 92                   JUMPF_abs              $92A2
  $9299  48                         LOADL_qimm   ; inline operand = 8
  $929A  CD                         SWAP
  $929B  A0 F5 FF                   BYTE_LOADL_far         $FFF5
  $929E  BB                         ADD
  $929F  A2 F5 FF                   BYTE_STORE_far         $FFF5
 >$92A2  09                         LOADL_quick   ; inline operand = 9
  $92A3  72                         ADD_qimm   ; inline operand = 2
  $92A4  B3                         PUSHL
  $92A5  A0 F5 FF                   BYTE_LOADL_far         $FFF5
  $92A8  D4                         BYTE_POPSTORE
  $92A9  0E                         LOADL_quick   ; inline operand = 14
  $92AA  72                         ADD_qimm   ; inline operand = 2
  $92AB  2E                         STORE_quick   ; inline operand = 14
  $92AC  09                         LOADL_quick   ; inline operand = 9
  $92AD  77                         ADD_qimm   ; inline operand = 7
  $92AE  29                         STORE_quick   ; inline operand = 9
  $92AF  0F                         LOADL_quick   ; inline operand = 15
  $92B0  D1                         DEC
  $92B1  2F                         STORE_quick   ; inline operand = 15
 >$92B2  0F                         LOADL_quick   ; inline operand = 15
  $92B3  D7 56 92                   JUMPT_abs              $9256
  $92B6  39                         PUSH_quick   ; inline operand = 9
  $92B7  40                         LOADL_qimm   ; inline operand = 0
  $92B8  B1                         POPSTORE
  $92B9  09                         LOADL_quick   ; inline operand = 9
  $92BA  77                         ADD_qimm   ; inline operand = 7
  $92BB  29                         STORE_quick   ; inline operand = 9
  $92BC  8A 47 79                   LOADL_imm2             $7947 (officer_list_buf)
  $92BF  85 F3                      STORE_near             $F3
  $92C1  8E FC D2                   PUSH_imm2              $D2FC (deref_word)
  $92C4  87 F3                      PUSH_near              $F3
  $92C6  3D                         PUSH_quick   ; inline operand = 13
  $92C7  E9 5B D4 06                CALL_abs_imm1          $D45B (build_officer_list) {bytecode}, $06
 >$92CB  27                         STORE_quick   ; inline operand = 7
  $92CC  07                         LOADL_quick   ; inline operand = 7
  $92CD  D7 DC 92                   JUMPT_abs              $92DC
  $92D0  39                         PUSH_quick   ; inline operand = 9
  $92D1  40                         LOADL_qimm   ; inline operand = 0
  $92D2  B1                         POPSTORE
  $92D3  38                         PUSH_quick   ; inline operand = 8
  $92D4  0C                         LOADL_quick   ; inline operand = 12
  $92D5  76                         ADD_qimm   ; inline operand = 6
  $92D6  B3                         PUSHL
  $92D7  E9 75 E1 04                CALL_abs_imm1          $E175 (sub_word_saturating) {bytecode}, $04
  $92DB  CF                         RETURN
 >$92DC  39                         PUSH_quick   ; inline operand = 9
  $92DD  81 F3                      LOADL_near             $F3
  $92DF  B0                         DEREF
  $92E0  B1                         POPSTORE
  $92E1  40                         LOADL_qimm   ; inline operand = 0
  $92E2  A2 F5 FF                   BYTE_STORE_far         $FFF5
  $92E5  61                         PUSH_qimm   ; inline operand = 1
  $92E6  DE F2 FF                   LEAL_far               $FFF2
  $92E9  B3                         PUSHL
  $92EA  81 F3                      LOADL_near             $F3
  $92EC  B0                         DEREF
  $92ED  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $92F0  BC                         SUB
  $92F1  8B 12                      BYTE_LOADR_imm1        +18
  $92F3  B8                         UDIV
  $92F4  8B 18                      BYTE_LOADR_imm1        +24
  $92F6  B5                         MULT
  $92F7  8C 17 80                   LOADR_imm2             $8017
  $92FA  BB                         ADD
  $92FB  B3                         PUSHL
  $92FC  8E FB 00                   PUSH_imm2              $00FB
  $92FF  61                         PUSH_qimm   ; inline operand = 1
  $9300  E9 DC F2 0A                CALL_abs_imm1          $F2DC (memcpy_banked) {native}, $0A
  $9304  A0 F2 FF                   BYTE_LOADL_far         $FFF2
  $9307  8B 40                      BYTE_LOADR_imm1        +64
  $9309  DA                         AND
  $930A  D8 16 93                   JUMPF_abs              $9316
  $930D  48                         LOADL_qimm   ; inline operand = 8
  $930E  CD                         SWAP
  $930F  A0 F5 FF                   BYTE_LOADL_far         $FFF5
  $9312  BB                         ADD
  $9313  A2 F5 FF                   BYTE_STORE_far         $FFF5
 >$9316  09                         LOADL_quick   ; inline operand = 9
  $9317  72                         ADD_qimm   ; inline operand = 2
  $9318  B3                         PUSHL
  $9319  A0 F5 FF                   BYTE_LOADL_far         $FFF5
  $931C  D4                         BYTE_POPSTORE
  $931D  81 F3                      LOADL_near             $F3
  $931F  72                         ADD_qimm   ; inline operand = 2
  $9320  85 F3                      STORE_near             $F3
  $9322  09                         LOADL_quick   ; inline operand = 9
  $9323  77                         ADD_qimm   ; inline operand = 7
  $9324  29                         STORE_quick   ; inline operand = 9
  $9325  07                         LOADL_quick   ; inline operand = 7
  $9326  D1                         DEC
  $9327  D6 CB 92                   JUMP_abs               $92CB

; ============================================================
; sub $932A   (frame_off=+0, body @ $932F)
; ============================================================
  $932F  0C                         LOADL_quick   ; inline operand = 12
  $9330  8F 15                      BYTE_ADD_imm1          +21
  $9332  D3                         BYTE_DEREF
  $9333  8B 40                      BYTE_LOADR_imm1        +64
  $9335  DA                         AND
  $9336  CF                         RETURN

; ============================================================
; sub $9337   (frame_off=-7, body @ $933C)
; ============================================================
  $933C  A4 08 7A                   LOADL_abs              $7A08 (recruit_flag)
  $933F  D8 48 93                   JUMPF_abs              $9348
  $9342  A4 B0 7A                   LOADL_abs              $7AB0 (suppress_recruit_flag)
  $9345  D8 4A 93                   JUMPF_abs              $934A
 >$9348  40                         LOADL_qimm   ; inline operand = 0
  $9349  CF                         RETURN
 >$934A  A4 08 7A                   LOADL_abs              $7A08 (recruit_flag)
  $934D  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $9350  BC                         SUB
  $9351  8B 12                      BYTE_LOADR_imm1        +18
  $9353  B8                         UDIV
  $9354  A2 FB FF                   BYTE_STORE_far         $FFFB
  $9357  40                         LOADL_qimm   ; inline operand = 0
  $9358  85 F9                      STORE_near             $F9
  $935A  D6 87 93                   JUMP_abs               $9387
 >$935D  81 F9                      LOADL_near             $F9
  $935F  D0                         INC
  $9360  85 F9                      STORE_near             $F9
  $9362  0C                         LOADL_quick   ; inline operand = 12
  $9363  2B                         STORE_quick   ; inline operand = 11
  $9364  2A                         STORE_quick   ; inline operand = 10
 >$9365  0A                         LOADL_quick   ; inline operand = 10
  $9366  72                         ADD_qimm   ; inline operand = 2
  $9367  2A                         STORE_quick   ; inline operand = 10
  $9368  3B                         PUSH_quick   ; inline operand = 11
  $9369  0A                         LOADL_quick   ; inline operand = 10
  $936A  B0                         DEREF
  $936B  B1                         POPSTORE
  $936C  0B                         LOADL_quick   ; inline operand = 11
  $936D  B0                         DEREF
  $936E  D8 87 93                   JUMPF_abs              $9387
  $9371  0B                         LOADL_quick   ; inline operand = 11
  $9372  72                         ADD_qimm   ; inline operand = 2
  $9373  2B                         STORE_quick   ; inline operand = 11
  $9374  D6 65 93                   JUMP_abs               $9365
 >$9377  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $937A  B3                         PUSHL
  $937B  0C                         LOADL_quick   ; inline operand = 12
  $937C  B0                         DEREF
  $937D  73                         ADD_qimm   ; inline operand = 3
  $937E  D3                         BYTE_DEREF
  $937F  B4                         POPR
  $9380  C1                         CMPNE
  $9381  D7 5D 93                   JUMPT_abs              $935D
  $9384  0C                         LOADL_quick   ; inline operand = 12
  $9385  72                         ADD_qimm   ; inline operand = 2
  $9386  2C                         STORE_quick   ; inline operand = 12
 >$9387  0C                         LOADL_quick   ; inline operand = 12
  $9388  B0                         DEREF
  $9389  D7 77 93                   JUMPT_abs              $9377
  $938C  81 F9                      LOADL_near             $F9
  $938E  CF                         RETURN

; ============================================================
; sub $938F   (frame_off=+0, body @ $9394)
; ============================================================
  $9394  0C                         LOADL_quick   ; inline operand = 12
  $9395  8C 02 9F                   LOADR_imm2             $9F02 (tbl_cmd_id)
  $9398  BB                         ADD
  $9399  D3                         BYTE_DEREF
  $939A  A9 B4 7A                   BYTE_STORE_abs         $7AB4 (cur_command)
  $939D  0C                         LOADL_quick   ; inline operand = 12
  $939E  8C EA 9E                   LOADR_imm2             $9EEA (tbl_cmd_mode)
  $93A1  BB                         ADD
  $93A2  D3                         BYTE_DEREF
  $93A3  B3                         PUSHL
  $93A4  62                         PUSH_qimm   ; inline operand = 2
  $93A5  62                         PUSH_qimm   ; inline operand = 2
  $93A6  E9 3F EE 06                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $06
  $93AA  CF                         RETURN

; ============================================================
; sub $93AB   (frame_off=-8, body @ $93B0)
; ============================================================
  $93B0  8E A0 02                   PUSH_imm2              $02A0
  $93B3  8E 7C A7                   PUSH_imm2              $A77C
  $93B6  8E F0 00                   PUSH_imm2              $00F0
  $93B9  62                         PUSH_qimm   ; inline operand = 2
  $93BA  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $93BE  2B                         STORE_quick   ; inline operand = 11
  $93BF  61                         PUSH_qimm   ; inline operand = 1
  $93C0  3B                         PUSH_quick   ; inline operand = 11
  $93C1  60                         PUSH_qimm   ; inline operand = 0
  $93C2  8D 18                      BYTE_PUSH_imm1         +24
  $93C4  8D 1C                      BYTE_PUSH_imm1         +28
  $93C6  63                         PUSH_qimm   ; inline operand = 3
  $93C7  62                         PUSH_qimm   ; inline operand = 2
  $93C8  8D 18                      BYTE_PUSH_imm1         +24
  $93CA  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $93CE  AC F2 D6                   CALL_abs               $D6F2 (fade_out) {bytecode}
  $93D1  64                         PUSH_qimm   ; inline operand = 4
  $93D2  DE FA FF                   LEAL_far               $FFFA
  $93D5  B3                         PUSHL
  $93D6  8E EE 79                   PUSH_imm2              $79EE
  $93D9  E9 CD E2 06                CALL_abs_imm1          $E2CD (memmove) {bytecode}, $06
  $93DD  64                         PUSH_qimm   ; inline operand = 4
  $93DE  8E EE 79                   PUSH_imm2              $79EE
  $93E1  8E 1A 9F                   PUSH_imm2              $9F1A
  $93E4  E9 CD E2 06                CALL_abs_imm1          $E2CD (memmove) {bytecode}, $06
  $93E8  61                         PUSH_qimm   ; inline operand = 1
  $93E9  61                         PUSH_qimm   ; inline operand = 1
  $93EA  61                         PUSH_qimm   ; inline operand = 1
  $93EB  E9 3F EE 06                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $06
  $93EF  8E DE 00                   PUSH_imm2              $00DE
  $93F2  8E 8B 00                   PUSH_imm2              $008B
  $93F5  60                         PUSH_qimm   ; inline operand = 0
  $93F6  66                         PUSH_qimm   ; inline operand = 6
  $93F7  E9 3F EE 08                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $08
  $93FB  8E F7 AD                   PUSH_imm2              $ADF7
  $93FE  8E F0 00                   PUSH_imm2              $00F0
  $9401  62                         PUSH_qimm   ; inline operand = 2
  $9402  E9 18 C1 06                CALL_abs_imm1          $C118 (call_in_bank) {native}, $06
  $9406  AC 15 CF                   CALL_abs               $CF15 (msgbox_de5c) {bytecode}
  $9409  62                         PUSH_qimm   ; inline operand = 2
  $940A  DE F8 FF                   LEAL_far               $FFF8
  $940D  B3                         PUSHL
  $940E  A4 CA 79                   LOADL_abs              $79CA (map_focus)
  $9411  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $9414  BC                         SUB
  $9415  8B 18                      BYTE_LOADR_imm1        +24
  $9417  B8                         UDIV
  $9418  8B 1B                      BYTE_LOADR_imm1        +27
  $941A  B5                         MULT
  $941B  8C F8 97                   LOADR_imm2             $97F8
  $941E  BB                         ADD
  $941F  B3                         PUSHL
  $9420  8E FB 00                   PUSH_imm2              $00FB
  $9423  61                         PUSH_qimm   ; inline operand = 1
  $9424  E9 DC F2 0A                CALL_abs_imm1          $F2DC (memcpy_banked) {native}, $0A
  $9428  60                         PUSH_qimm   ; inline operand = 0
  $9429  60                         PUSH_qimm   ; inline operand = 0
  $942A  8E E0 00                   PUSH_imm2              $00E0
  $942D  A0 F8 FF                   BYTE_LOADL_far         $FFF8
  $9430  53                         LOADR_qimm   ; inline operand = 3
  $9431  BD                         LSHIFT
  $9432  B3                         PUSHL
  $9433  A0 F9 FF                   BYTE_LOADL_far         $FFF9
  $9436  53                         LOADR_qimm   ; inline operand = 3
  $9437  BD                         LSHIFT
  $9438  D1                         DEC
  $9439  58                         LOADR_qimm   ; inline operand = 8
  $943A  BD                         LSHIFT
  $943B  B4                         POPR
  $943C  BB                         ADD
  $943D  B3                         PUSHL
  $943E  61                         PUSH_qimm   ; inline operand = 1
  $943F  8D 19                      BYTE_PUSH_imm1         +25
  $9441  E9 3F EE 0C                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0C
  $9445  AC 7C D6                   CALL_abs               $D67C (fade_in) {bytecode}
  $9448  8D 17                      BYTE_PUSH_imm1         +23
  $944A  69                         PUSH_qimm   ; inline operand = 9
  $944B  E9 E9 82 04                CALL_abs_imm1          $82E9 (press_a_prompt) {bytecode}, $04
  $944F  AC F2 D6                   CALL_abs               $D6F2 (fade_out) {bytecode}
  $9452  60                         PUSH_qimm   ; inline operand = 0
  $9453  60                         PUSH_qimm   ; inline operand = 0
  $9454  60                         PUSH_qimm   ; inline operand = 0
  $9455  60                         PUSH_qimm   ; inline operand = 0
  $9456  60                         PUSH_qimm   ; inline operand = 0
  $9457  8D 19                      BYTE_PUSH_imm1         +25
  $9459  E9 3F EE 0C                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0C
  $945D  61                         PUSH_qimm   ; inline operand = 1
  $945E  60                         PUSH_qimm   ; inline operand = 0
  $945F  61                         PUSH_qimm   ; inline operand = 1
  $9460  E9 3F EE 06                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $06
  $9464  61                         PUSH_qimm   ; inline operand = 1
  $9465  3B                         PUSH_quick   ; inline operand = 11
  $9466  60                         PUSH_qimm   ; inline operand = 0
  $9467  8D 18                      BYTE_PUSH_imm1         +24
  $9469  8D 1C                      BYTE_PUSH_imm1         +28
  $946B  63                         PUSH_qimm   ; inline operand = 3
  $946C  62                         PUSH_qimm   ; inline operand = 2
  $946D  68                         PUSH_qimm   ; inline operand = 8
  $946E  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $9472  3B                         PUSH_quick   ; inline operand = 11
  $9473  8E 9B A7                   PUSH_imm2              $A79B
  $9476  8E F0 00                   PUSH_imm2              $00F0
  $9479  62                         PUSH_qimm   ; inline operand = 2
  $947A  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $947E  64                         PUSH_qimm   ; inline operand = 4
  $947F  8E EE 79                   PUSH_imm2              $79EE
  $9482  DE FA FF                   LEAL_far               $FFFA
  $9485  B3                         PUSHL
  $9486  E9 CD E2 06                CALL_abs_imm1          $E2CD (memmove) {bytecode}, $06
  $948A  AC 7C D6                   CALL_abs               $D67C (fade_in) {bytecode}
  $948D  40                         LOADL_qimm   ; inline operand = 0
  $948E  A8 DA 77                   STORE_abs              $77DA (status_active)
  $9491  8A FF 00                   LOADL_imm2             $00FF
  $9494  CF                         RETURN

; ============================================================
; sub $9495   (frame_off=+0, body @ $949A)
; ============================================================
  $949A  AC F2 D6                   CALL_abs               $D6F2 (fade_out) {bytecode}
  $949D  8E DE 00                   PUSH_imm2              $00DE
  $94A0  8E 8B 00                   PUSH_imm2              $008B
  $94A3  60                         PUSH_qimm   ; inline operand = 0
  $94A4  66                         PUSH_qimm   ; inline operand = 6
  $94A5  E9 3F EE 08                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $08
  $94A9  0D                         LOADL_quick   ; inline operand = 13
  $94AA  D8 B5 94                   JUMPF_abs              $94B5
  $94AD  3C                         PUSH_quick   ; inline operand = 12
  $94AE  E9 C6 87 02                CALL_abs_imm1          $87C6 (draw_prefecture_screen) {bytecode}, $02
  $94B2  D6 BA 94                   JUMP_abs               $94BA
 >$94B5  3C                         PUSH_quick   ; inline operand = 12
  $94B6  E9 D6 88 02                CALL_abs_imm1          $88D6 (draw_battle_prefecture) {bytecode}, $02
 >$94BA  AC 15 CF                   CALL_abs               $CF15 (msgbox_de5c) {bytecode}
  $94BD  40                         LOADL_qimm   ; inline operand = 0
  $94BE  A8 DA 77                   STORE_abs              $77DA (status_active)
  $94C1  AC 7C D6                   CALL_abs               $D67C (fade_in) {bytecode}
  $94C4  CF                         RETURN

; ============================================================
; sub $94C5   (frame_off=-8, body @ $94CA)
; ============================================================
  $94CA  0C                         LOADL_quick   ; inline operand = 12
  $94CB  74                         ADD_qimm   ; inline operand = 4
  $94CC  D3                         BYTE_DEREF
  $94CD  8B 18                      BYTE_LOADR_imm1        +24
  $94CF  B5                         MULT
  $94D0  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $94D3  BB                         ADD
  $94D4  2A                         STORE_quick   ; inline operand = 10
  $94D5  A8 CA 79                   STORE_abs              $79CA (map_focus)
  $94D8  60                         PUSH_qimm   ; inline operand = 0
  $94D9  8D 46                      BYTE_PUSH_imm1         +70
  $94DB  8E B6 7A                   PUSH_imm2              $7AB6
  $94DE  E9 5C DD 06                CALL_abs_imm1          $DD5C {native}, $06
  $94E2  60                         PUSH_qimm   ; inline operand = 0
  $94E3  3A                         PUSH_quick   ; inline operand = 10
  $94E4  E9 95 94 04                CALL_abs_imm1          $9495 (draw_pref_or_officer_screen) {bytecode}, $04
 >$94E8  AC D5 CE                   CALL_abs               $CED5 (msgbox_de4c) {bytecode}
  $94EB  3C                         PUSH_quick   ; inline operand = 12
  $94EC  E9 B8 D1 02                CALL_abs_imm1          $D1B8 (load_char_record) {bytecode}, $02
  $94F0  B3                         PUSHL
  $94F1  AA 1E 9F                   PUSH_abs               $9F1E
  $94F4  E9 35 CF 04                CALL_abs_imm1          $CF35 (draw_titled_de64) {bytecode}, $04
  $94F8  61                         PUSH_qimm   ; inline operand = 1
  $94F9  61                         PUSH_qimm   ; inline operand = 1
  $94FA  66                         PUSH_qimm   ; inline operand = 6
  $94FB  6F                         PUSH_qimm   ; inline operand = 15
  $94FC  8E F2 A5                   PUSH_imm2              $A5F2
  $94FF  8E F0 00                   PUSH_imm2              $00F0
  $9502  62                         PUSH_qimm   ; inline operand = 2
  $9503  E9 18 C1 0E                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0E
  $9507  2B                         STORE_quick   ; inline operand = 11
  $9508  AC 15 CF                   CALL_abs               $CF15 (msgbox_de5c) {bytecode}
  $950B  0B                         LOADL_quick   ; inline operand = 11
  $950C  8B FF                      BYTE_LOADR_imm1        -1
  $950E  C0                         CMPEQ
  $950F  D8 18 95                   JUMPF_abs              $9518
  $9512  AC AB 93                   CALL_abs               $93AB (show_prefecture_zoom) {bytecode}
  $9515  D6 29 95                   JUMP_abs               $9529
 >$9518  0B                         LOADL_quick   ; inline operand = 11
  $9519  56                         LOADR_qimm   ; inline operand = 6
  $951A  C0                         CMPEQ
  $951B  D8 22 95                   JUMPF_abs              $9522
  $951E  4F                         LOADL_qimm   ; inline operand = 15
  $951F  D6 24 95                   JUMP_abs               $9524
 >$9522  0B                         LOADL_quick   ; inline operand = 11
  $9523  7F                         ADD_qimm   ; inline operand = 15
 >$9524  B3                         PUSHL
  $9525  E9 8F 93 02                CALL_abs_imm1          $938F (set_command_and_run) {bytecode}, $02
 >$9529  29                         STORE_quick   ; inline operand = 9
  $952A  A5 FA 71                   BYTE_LOADL_abs         $71FA (pending_event)
  $952D  51                         LOADR_qimm   ; inline operand = 1
  $952E  C0                         CMPEQ
  $952F  D8 69 95                   JUMPF_abs              $9569
  $9532  64                         PUSH_qimm   ; inline operand = 4
  $9533  8E EE 79                   PUSH_imm2              $79EE
  $9536  8E 3B 9F                   PUSH_imm2              $9F3B
  $9539  E9 CD E2 06                CALL_abs_imm1          $E2CD (memmove) {bytecode}, $06
  $953D  8D 15                      BYTE_PUSH_imm1         +21
  $953F  E9 8F 93 02                CALL_abs_imm1          $938F (set_command_and_run) {bytecode}, $02
  $9543  D8 58 95                   JUMPF_abs              $9558
  $9546  AC B2 81                   CALL_abs               $81B2 (player_controls_leader) {bytecode}
  $9549  D8 52 95                   JUMPF_abs              $9552
  $954C  AC 03 DD                   CALL_abs               $DD03 (enter_battle_mode) {bytecode}
  $954F  D6 5B 95                   JUMP_abs               $955B
 >$9552  8D 16                      BYTE_PUSH_imm1         +22
  $9554  E9 8F 93 02                CALL_abs_imm1          $938F (set_command_and_run) {bytecode}, $02
 >$9558  AC F6 DC                   CALL_abs               $DCF6 (goto_mode5) {bytecode}
 >$955B  8A FF 00                   LOADL_imm2             $00FF
  $955E  A9 B4 7A                   BYTE_STORE_abs         $7AB4 (cur_command)
  $9561  A5 FA 71                   BYTE_LOADL_abs         $71FA (pending_event)
  $9564  55                         LOADR_qimm   ; inline operand = 5
  $9565  C0                         CMPEQ
  $9566  D7 71 95                   JUMPT_abs              $9571
 >$9569  09                         LOADL_quick   ; inline operand = 9
  $956A  8C FF 00                   LOADR_imm2             $00FF
  $956D  C0                         CMPEQ
  $956E  D7 E8 94                   JUMPT_abs              $94E8
 >$9571  40                         LOADL_qimm   ; inline operand = 0
  $9572  A8 CA 79                   STORE_abs              $79CA (map_focus)
  $9575  40                         LOADL_qimm   ; inline operand = 0
  $9576  A8 08 7A                   STORE_abs              $7A08 (recruit_flag)
  $9579  8E 3F 9F                   PUSH_imm2              $9F3F
  $957C  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
  $9580  64                         PUSH_qimm   ; inline operand = 4
  $9581  8E EE 79                   PUSH_imm2              $79EE
  $9584  8E 3B 9F                   PUSH_imm2              $9F3B
  $9587  E9 CD E2 06                CALL_abs_imm1          $E2CD (memmove) {bytecode}, $06
  $958B  CF                         RETURN

; ============================================================
; sub $958C   (frame_off=-4, body @ $9591)
; ============================================================
  $9591  60                         PUSH_qimm   ; inline operand = 0
  $9592  8D 46                      BYTE_PUSH_imm1         +70
  $9594  8E B6 7A                   PUSH_imm2              $7AB6
  $9597  E9 5C DD 06                CALL_abs_imm1          $DD5C {native}, $06
  $959B  61                         PUSH_qimm   ; inline operand = 1
  $959C  3C                         PUSH_quick   ; inline operand = 12
  $959D  E9 95 94 04                CALL_abs_imm1          $9495 (draw_pref_or_officer_screen) {bytecode}, $04
  $95A1  40                         LOADL_qimm   ; inline operand = 0
  $95A2  A8 4C 7B                   STORE_abs              $7B4C (pick_multi_active)
 >$95A5  0C                         LOADL_quick   ; inline operand = 12
  $95A6  A8 CA 79                   STORE_abs              $79CA (map_focus)
  $95A9  40                         LOADL_qimm   ; inline operand = 0
  $95AA  A8 4E 7B                   STORE_abs              $7B4E (encounter_flag)
  $95AD  60                         PUSH_qimm   ; inline operand = 0
  $95AE  8D 46                      BYTE_PUSH_imm1         +70
  $95B0  8E B6 7A                   PUSH_imm2              $7AB6
  $95B3  E9 5C DD 06                CALL_abs_imm1          $DD5C {native}, $06
  $95B7  AC D5 CE                   CALL_abs               $CED5 (msgbox_de4c) {bytecode}
  $95BA  0C                         LOADL_quick   ; inline operand = 12
  $95BB  8F 16                      BYTE_ADD_imm1          +22
  $95BD  B0                         DEREF
  $95BE  B3                         PUSHL
  $95BF  E9 B8 D1 02                CALL_abs_imm1          $D1B8 (load_char_record) {bytecode}, $02
  $95C3  B3                         PUSHL
  $95C4  AA 1E 9F                   PUSH_abs               $9F1E
  $95C7  E9 35 CF 04                CALL_abs_imm1          $CF35 (draw_titled_de64) {bytecode}, $04
  $95CB  61                         PUSH_qimm   ; inline operand = 1
  $95CC  61                         PUSH_qimm   ; inline operand = 1
  $95CD  8D 10                      BYTE_PUSH_imm1         +16
  $95CF  60                         PUSH_qimm   ; inline operand = 0
  $95D0  8E F2 A5                   PUSH_imm2              $A5F2
  $95D3  8E F0 00                   PUSH_imm2              $00F0
  $95D6  62                         PUSH_qimm   ; inline operand = 2
  $95D7  E9 18 C1 0E                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0E
  $95DB  2B                         STORE_quick   ; inline operand = 11
  $95DC  AC 15 CF                   CALL_abs               $CF15 (msgbox_de5c) {bytecode}
  $95DF  0B                         LOADL_quick   ; inline operand = 11
  $95E0  8B FF                      BYTE_LOADR_imm1        -1
  $95E2  C0                         CMPEQ
  $95E3  D8 EC 95                   JUMPF_abs              $95EC
  $95E6  AC AB 93                   CALL_abs               $93AB (show_prefecture_zoom) {bytecode}
  $95E9  D6 0A 96                   JUMP_abs               $960A
 >$95EC  0B                         LOADL_quick   ; inline operand = 11
  $95ED  8B 11                      BYTE_LOADR_imm1        +17
  $95EF  C1                         CMPNE
  $95F0  D8 FD 95                   JUMPF_abs              $95FD
  $95F3  0B                         LOADL_quick   ; inline operand = 11
  $95F4  D1                         DEC
  $95F5  B3                         PUSHL
  $95F6  E9 8F 93 02                CALL_abs_imm1          $938F (set_command_and_run) {bytecode}, $02
  $95FA  D6 0A 96                   JUMP_abs               $960A
 >$95FD  40                         LOADL_qimm   ; inline operand = 0
  $95FE  A9 B4 7A                   BYTE_STORE_abs         $7AB4 (cur_command)
  $9601  8E E7 00                   PUSH_imm2              $00E7
  $9604  62                         PUSH_qimm   ; inline operand = 2
  $9605  62                         PUSH_qimm   ; inline operand = 2
  $9606  E9 3F EE 06                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $06
 >$960A  2A                         STORE_quick   ; inline operand = 10
  $960B  40                         LOADL_qimm   ; inline operand = 0
  $960C  A8 CA 79                   STORE_abs              $79CA (map_focus)
  $960F  A4 4E 7B                   LOADL_abs              $7B4E (encounter_flag)
  $9612  D8 1A 96                   JUMPF_abs              $961A
  $9615  65                         PUSH_qimm   ; inline operand = 5
  $9616  E9 3B E0 02                CALL_abs_imm1          $E03B (os_run_mode) {bytecode}, $02
 >$961A  0A                         LOADL_quick   ; inline operand = 10
  $961B  8C FF 00                   LOADR_imm2             $00FF
  $961E  C0                         CMPEQ
  $961F  D7 A5 95                   JUMPT_abs              $95A5
  $9622  8E 42 9F                   PUSH_imm2              $9F42
  $9625  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
  $9629  CF                         RETURN

; ============================================================
; sub $962A   (frame_off=-14, body @ $962F)
; ============================================================
  $962F  DE F2 FF                   LEAL_far               $FFF2
  $9632  B3                         PUSHL
  $9633  3C                         PUSH_quick   ; inline operand = 12
  $9634  8E 4F A0                   PUSH_imm2              $A04F
  $9637  8E F0 00                   PUSH_imm2              $00F0
  $963A  62                         PUSH_qimm   ; inline operand = 2
  $963B  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
  $963F  DE F2 FF                   LEAL_far               $FFF2
  $9642  2B                         STORE_quick   ; inline operand = 11
  $9643  40                         LOADL_qimm   ; inline operand = 0
  $9644  29                         STORE_quick   ; inline operand = 9
  $9645  D6 73 96                   JUMP_abs               $9673
 >$9648  0B                         LOADL_quick   ; inline operand = 11
  $9649  D3                         BYTE_DEREF
  $964A  8B 18                      BYTE_LOADR_imm1        +24
  $964C  B5                         MULT
  $964D  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $9650  BB                         ADD
  $9651  2A                         STORE_quick   ; inline operand = 10
  $9652  0A                         LOADL_quick   ; inline operand = 10
  $9653  8F 16                      BYTE_ADD_imm1          +22
  $9655  B0                         DEREF
  $9656  D8 70 96                   JUMPF_abs              $9670
  $9659  0A                         LOADL_quick   ; inline operand = 10
  $965A  8F 16                      BYTE_ADD_imm1          +22
  $965C  B0                         DEREF
  $965D  73                         ADD_qimm   ; inline operand = 3
  $965E  D3                         BYTE_DEREF
  $965F  8B 12                      BYTE_LOADR_imm1        +18
  $9661  B5                         MULT
  $9662  8C 16 60                   LOADR_imm2             $6016
  $9665  BB                         ADD
  $9666  D3                         BYTE_DEREF
  $9667  8B 3F                      BYTE_LOADR_imm1        +63
  $9669  DA                         AND
  $966A  D7 70 96                   JUMPT_abs              $9670
  $966D  09                         LOADL_quick   ; inline operand = 9
  $966E  D0                         INC
  $966F  29                         STORE_quick   ; inline operand = 9
 >$9670  0B                         LOADL_quick   ; inline operand = 11
  $9671  D0                         INC
  $9672  2B                         STORE_quick   ; inline operand = 11
 >$9673  0B                         LOADL_quick   ; inline operand = 11
  $9674  D3                         BYTE_DEREF
  $9675  8C FF 00                   LOADR_imm2             $00FF
  $9678  C1                         CMPNE
  $9679  D7 48 96                   JUMPT_abs              $9648
  $967C  09                         LOADL_quick   ; inline operand = 9
  $967D  CF                         RETURN

; ============================================================
; sub $967E   (frame_off=-22, body @ $9683)
; ============================================================
  $9683  DE EA FF                   LEAL_far               $FFEA
  $9686  B3                         PUSHL
  $9687  3C                         PUSH_quick   ; inline operand = 12
  $9688  8E 4F A0                   PUSH_imm2              $A04F
  $968B  8E F0 00                   PUSH_imm2              $00F0
  $968E  62                         PUSH_qimm   ; inline operand = 2
  $968F  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
  $9693  DE EA FF                   LEAL_far               $FFEA
  $9696  2B                         STORE_quick   ; inline operand = 11
  $9697  0C                         LOADL_quick   ; inline operand = 12
  $9698  28                         STORE_quick   ; inline operand = 8
  $9699  0C                         LOADL_quick   ; inline operand = 12
  $969A  27                         STORE_quick   ; inline operand = 7
  $969B  08                         LOADL_quick   ; inline operand = 8
  $969C  7E                         ADD_qimm   ; inline operand = 14
  $969D  D3                         BYTE_DEREF
  $969E  29                         STORE_quick   ; inline operand = 9
  $969F  47                         LOADL_qimm   ; inline operand = 7
  $96A0  2A                         STORE_quick   ; inline operand = 10
 >$96A1  0B                         LOADL_quick   ; inline operand = 11
  $96A2  D3                         BYTE_DEREF
  $96A3  8C FF 00                   LOADR_imm2             $00FF
  $96A6  C0                         CMPEQ
  $96A7  D7 D7 96                   JUMPT_abs              $96D7
  $96AA  0B                         LOADL_quick   ; inline operand = 11
  $96AB  D3                         BYTE_DEREF
  $96AC  8B 18                      BYTE_LOADR_imm1        +24
  $96AE  B5                         MULT
  $96AF  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $96B2  BB                         ADD
  $96B3  26                         STORE_quick   ; inline operand = 6
  $96B4  06                         LOADL_quick   ; inline operand = 6
  $96B5  8F 16                      BYTE_ADD_imm1          +22
  $96B7  B0                         DEREF
  $96B8  D7 CD 96                   JUMPT_abs              $96CD
  $96BB  06                         LOADL_quick   ; inline operand = 6
  $96BC  27                         STORE_quick   ; inline operand = 7
  $96BD  06                         LOADL_quick   ; inline operand = 6
  $96BE  7E                         ADD_qimm   ; inline operand = 14
  $96BF  D3                         BYTE_DEREF
  $96C0  B3                         PUSHL
  $96C1  09                         LOADL_quick   ; inline operand = 9
  $96C2  B4                         POPR
  $96C3  C8                         UCMPGT
  $96C4  D8 CD 96                   JUMPF_abs              $96CD
  $96C7  06                         LOADL_quick   ; inline operand = 6
  $96C8  28                         STORE_quick   ; inline operand = 8
  $96C9  06                         LOADL_quick   ; inline operand = 6
  $96CA  7E                         ADD_qimm   ; inline operand = 14
  $96CB  D3                         BYTE_DEREF
  $96CC  29                         STORE_quick   ; inline operand = 9
 >$96CD  0B                         LOADL_quick   ; inline operand = 11
  $96CE  D0                         INC
  $96CF  2B                         STORE_quick   ; inline operand = 11
  $96D0  0A                         LOADL_quick   ; inline operand = 10
  $96D1  D1                         DEC
  $96D2  2A                         STORE_quick   ; inline operand = 10
  $96D3  0A                         LOADL_quick   ; inline operand = 10
  $96D4  D7 A1 96                   JUMPT_abs              $96A1
 >$96D7  0C                         LOADL_quick   ; inline operand = 12
  $96D8  18                         LOADR_quick   ; inline operand = 8
  $96D9  C0                         CMPEQ
  $96DA  D7 E4 96                   JUMPT_abs              $96E4
  $96DD  08                         LOADL_quick   ; inline operand = 8
  $96DE  8F 16                      BYTE_ADD_imm1          +22
  $96E0  B0                         DEREF
  $96E1  D8 3A 97                   JUMPF_abs              $973A
 >$96E4  0C                         LOADL_quick   ; inline operand = 12
  $96E5  17                         LOADR_quick   ; inline operand = 7
  $96E6  C1                         CMPNE
  $96E7  D8 EE 96                   JUMPF_abs              $96EE
  $96EA  07                         LOADL_quick   ; inline operand = 7
  $96EB  D6 39 97                   JUMP_abs               $9739
 >$96EE  DE EA FF                   LEAL_far               $FFEA
  $96F1  B3                         PUSHL
  $96F2  3C                         PUSH_quick   ; inline operand = 12
  $96F3  8E 4F A0                   PUSH_imm2              $A04F
  $96F6  8E F0 00                   PUSH_imm2              $00F0
  $96F9  62                         PUSH_qimm   ; inline operand = 2
  $96FA  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
  $96FE  DE EA FF                   LEAL_far               $FFEA
  $9701  2B                         STORE_quick   ; inline operand = 11
  $9702  40                         LOADL_qimm   ; inline operand = 0
  $9703  2A                         STORE_quick   ; inline operand = 10
  $9704  D6 0D 97                   JUMP_abs               $970D
 >$9707  0A                         LOADL_quick   ; inline operand = 10
  $9708  D0                         INC
  $9709  2A                         STORE_quick   ; inline operand = 10
  $970A  0B                         LOADL_quick   ; inline operand = 11
  $970B  D0                         INC
  $970C  2B                         STORE_quick   ; inline operand = 11
 >$970D  0B                         LOADL_quick   ; inline operand = 11
  $970E  D3                         BYTE_DEREF
  $970F  8C FF 00                   LOADR_imm2             $00FF
  $9712  C1                         CMPNE
  $9713  D7 07 97                   JUMPT_abs              $9707
  $9716  DE EA FF                   LEAL_far               $FFEA
  $9719  B3                         PUSHL
  $971A  3C                         PUSH_quick   ; inline operand = 12
  $971B  8E 4F A0                   PUSH_imm2              $A04F
  $971E  8E F0 00                   PUSH_imm2              $00F0
  $9721  62                         PUSH_qimm   ; inline operand = 2
  $9722  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
  $9726  DE EA FF                   LEAL_far               $FFEA
  $9729  2B                         STORE_quick   ; inline operand = 11
  $972A  3A                         PUSH_quick   ; inline operand = 10
  $972B  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $972F  1B                         LOADR_quick   ; inline operand = 11
  $9730  BB                         ADD
  $9731  D3                         BYTE_DEREF
  $9732  8B 18                      BYTE_LOADR_imm1        +24
  $9734  B5                         MULT
  $9735  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $9738  BB                         ADD
 >$9739  28                         STORE_quick   ; inline operand = 8
 >$973A  A5 F9 71                   BYTE_LOADL_abs         $71F9 (difficulty)
  $973D  55                         LOADR_qimm   ; inline operand = 5
  $973E  B5                         MULT
  $973F  B3                         PUSHL
  $9740  89 19                      BYTE_LOADL_imm1        +25
  $9742  B4                         POPR
  $9743  BC                         SUB
  $9744  B3                         PUSHL
  $9745  E9 97 DC 02                CALL_abs_imm1          $DC97 (roll_percent) {bytecode}, $02
  $9749  D8 4E 97                   JUMPF_abs              $974E
  $974C  40                         LOADL_qimm   ; inline operand = 0
  $974D  CF                         RETURN
 >$974E  8A 64 7A                   LOADL_imm2             $7A64 (battle_ui_arg)
  $9751  25                         STORE_quick   ; inline operand = 5
  $9752  40                         LOADL_qimm   ; inline operand = 0
  $9753  D6 71 97                   JUMP_abs               $9771
 >$9756  05                         LOADL_quick   ; inline operand = 5
  $9757  B0                         DEREF
  $9758  74                         ADD_qimm   ; inline operand = 4
  $9759  B3                         PUSHL
  $975A  08                         LOADL_quick   ; inline operand = 8
  $975B  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $975E  BC                         SUB
  $975F  8B 18                      BYTE_LOADR_imm1        +24
  $9761  B8                         UDIV
  $9762  D4                         BYTE_POPSTORE
  $9763  05                         LOADL_quick   ; inline operand = 5
  $9764  B0                         DEREF
  $9765  B3                         PUSHL
  $9766  38                         PUSH_quick   ; inline operand = 8
  $9767  3C                         PUSH_quick   ; inline operand = 12
  $9768  E9 11 DA 06                CALL_abs_imm1          $DA11 (list_relink_u4_i4) {bytecode}, $06
  $976C  05                         LOADL_quick   ; inline operand = 5
  $976D  72                         ADD_qimm   ; inline operand = 2
  $976E  25                         STORE_quick   ; inline operand = 5
  $976F  0A                         LOADL_quick   ; inline operand = 10
  $9770  D0                         INC
 >$9771  2A                         STORE_quick   ; inline operand = 10
  $9772  A5 AC 7A                   BYTE_LOADL_abs         $7AAC (cur_officer_count)
  $9775  B3                         PUSHL
  $9776  0A                         LOADL_quick   ; inline operand = 10
  $9777  B4                         POPR
  $9778  C6                         UCMPLT
  $9779  D7 56 97                   JUMPT_abs              $9756
  $977C  41                         LOADL_qimm   ; inline operand = 1
  $977D  CF                         RETURN

; ============================================================
; sub $977E   (frame_off=-2, body @ $9783)
; ============================================================
  $9783  3C                         PUSH_quick   ; inline operand = 12
  $9784  E9 2A 96 02                CALL_abs_imm1          $962A (count_occupied_neighbors) {bytecode}, $02
  $9788  50                         LOADR_qimm   ; inline operand = 0
  $9789  C8                         UCMPGT
  $978A  D8 8F 97                   JUMPF_abs              $978F
  $978D  40                         LOADL_qimm   ; inline operand = 0
  $978E  CF                         RETURN
 >$978F  A5 F9 71                   BYTE_LOADL_abs         $71F9 (difficulty)
  $9792  5A                         LOADR_qimm   ; inline operand = 10
  $9793  B5                         MULT
  $9794  B3                         PUSHL
  $9795  89 50                      BYTE_LOADL_imm1        +80
  $9797  B4                         POPR
  $9798  BC                         SUB
  $9799  2B                         STORE_quick   ; inline operand = 11
  $979A  3C                         PUSH_quick   ; inline operand = 12
  $979B  8E 29 A0                   PUSH_imm2              $A029
  $979E  8E F0 00                   PUSH_imm2              $00F0
  $97A1  62                         PUSH_qimm   ; inline operand = 2
  $97A2  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $97A6  51                         LOADR_qimm   ; inline operand = 1
  $97A7  DA                         AND
  $97A8  D8 B1 97                   JUMPF_abs              $97B1
  $97AB  89 1E                      BYTE_LOADL_imm1        +30
  $97AD  CD                         SWAP
  $97AE  0B                         LOADL_quick   ; inline operand = 11
  $97AF  BB                         ADD
  $97B0  2B                         STORE_quick   ; inline operand = 11
 >$97B1  3B                         PUSH_quick   ; inline operand = 11
  $97B2  E9 97 DC 02                CALL_abs_imm1          $DC97 (roll_percent) {bytecode}, $02
  $97B6  CF                         RETURN

; ============================================================
; sub $97B7   (frame_off=-6, body @ $97BC)
; ============================================================
  $97BC  0C                         LOADL_quick   ; inline operand = 12
  $97BD  8F 16                      BYTE_ADD_imm1          +22
  $97BF  B0                         DEREF
  $97C0  D7 8E 98                   JUMPT_abs              $988E
  $97C3  3C                         PUSH_quick   ; inline operand = 12
  $97C4  E9 7E 97 02                CALL_abs_imm1          $977E (roll_annex_empty) {bytecode}, $02
  $97C8  D8 8E 98                   JUMPF_abs              $988E
  $97CB  8A 64 7A                   LOADL_imm2             $7A64 (battle_ui_arg)
 >$97CE  29                         STORE_quick   ; inline operand = 9
  $97CF  09                         LOADL_quick   ; inline operand = 9
  $97D0  B0                         DEREF
  $97D1  D7 80 98                   JUMPT_abs              $9880
  $97D4  0C                         LOADL_quick   ; inline operand = 12
  $97D5  8F 16                      BYTE_ADD_imm1          +22
  $97D7  B3                         PUSHL
  $97D8  0D                         LOADL_quick   ; inline operand = 13
  $97D9  B1                         POPSTORE
  $97DA  0D                         LOADL_quick   ; inline operand = 13
  $97DB  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $97DE  BC                         SUB
  $97DF  8B 12                      BYTE_LOADR_imm1        +18
  $97E1  B8                         UDIV
  $97E2  B3                         PUSHL
  $97E3  E9 69 C1 02                CALL_abs_imm1          $C169 {native}, $02
  $97E7  D2                         LSHIFT1
  $97E8  8C 43 72                   LOADR_imm2             $7243 (lord_turn_flag)
  $97EB  BB                         ADD
  $97EC  B3                         PUSHL
  $97ED  40                         LOADL_qimm   ; inline operand = 0
  $97EE  B1                         POPSTORE
  $97EF  8D 64                      BYTE_PUSH_imm1         +100
  $97F1  0D                         LOADL_quick   ; inline operand = 13
  $97F2  7E                         ADD_qimm   ; inline operand = 14
  $97F3  B0                         DEREF
  $97F4  5A                         LOADR_qimm   ; inline operand = 10
  $97F5  B8                         UDIV
  $97F6  B3                         PUSHL
  $97F7  8D 15                      BYTE_PUSH_imm1         +21
  $97F9  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $97FD  B4                         POPR
  $97FE  BB                         ADD
  $97FF  90 04 01                   ADD_imm2               $0104
  $9802  B3                         PUSHL
  $9803  A5 AC 7A                   BYTE_LOADL_abs         $7AAC (cur_officer_count)
  $9806  55                         LOADR_qimm   ; inline operand = 5
  $9807  B5                         MULT
  $9808  B3                         PUSHL
  $9809  E9 3F E1 06                CALL_abs_imm1          $E13F (muldiv) {bytecode}, $06
  $980D  2B                         STORE_quick   ; inline operand = 11
  $980E  8D 64                      BYTE_PUSH_imm1         +100
  $9810  0D                         LOADL_quick   ; inline operand = 13
  $9811  7E                         ADD_qimm   ; inline operand = 14
  $9812  B0                         DEREF
  $9813  5A                         LOADR_qimm   ; inline operand = 10
  $9814  B8                         UDIV
  $9815  B3                         PUSHL
  $9816  8D 15                      BYTE_PUSH_imm1         +21
  $9818  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $981C  B4                         POPR
  $981D  BB                         ADD
  $981E  90 04 01                   ADD_imm2               $0104
  $9821  B3                         PUSHL
  $9822  A4 AE 7A                   LOADL_abs              $7AAE (cur_men_total)
  $9825  51                         LOADR_qimm   ; inline operand = 1
  $9826  BE                         URSHIFT
  $9827  7A                         ADD_qimm   ; inline operand = 10
  $9828  B3                         PUSHL
  $9829  E9 3F E1 06                CALL_abs_imm1          $E13F (muldiv) {bytecode}, $06
  $982D  2A                         STORE_quick   ; inline operand = 10
  $982E  8E 0F 27                   PUSH_imm2              $270F
  $9831  3B                         PUSH_quick   ; inline operand = 11
  $9832  0C                         LOADL_quick   ; inline operand = 12
  $9833  76                         ADD_qimm   ; inline operand = 6
  $9834  B3                         PUSHL
  $9835  E9 63 E1 06                CALL_abs_imm1          $E163 (add_word_clamped) {bytecode}, $06
  $9839  8E 0F 27                   PUSH_imm2              $270F
  $983C  3A                         PUSH_quick   ; inline operand = 10
  $983D  0C                         LOADL_quick   ; inline operand = 12
  $983E  78                         ADD_qimm   ; inline operand = 8
  $983F  B3                         PUSHL
  $9840  E9 63 E1 06                CALL_abs_imm1          $E163 (add_word_clamped) {bytecode}, $06
  $9844  8D 64                      BYTE_PUSH_imm1         +100
  $9846  8D 32                      BYTE_PUSH_imm1         +50
  $9848  0D                         LOADL_quick   ; inline operand = 13
  $9849  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $984C  BC                         SUB
  $984D  8B 12                      BYTE_LOADR_imm1        +18
  $984F  B8                         UDIV
  $9850  B3                         PUSHL
  $9851  E9 69 C1 02                CALL_abs_imm1          $C169 {native}, $02
  $9855  8C 6F 72                   LOADR_imm2             $726F
  $9858  BB                         ADD
  $9859  B3                         PUSHL
  $985A  E9 29 E2 06                CALL_abs_imm1          $E229 (add_byte_clamped) {bytecode}, $06
  $985E  3C                         PUSH_quick   ; inline operand = 12
  $985F  E9 35 D0 02                CALL_abs_imm1          $D035 (list_sum_field16) {bytecode}, $02
  $9863  D8 72 98                   JUMPF_abs              $9872
  $9866  0C                         LOADL_quick   ; inline operand = 12
  $9867  8F 13                      BYTE_ADD_imm1          +19
  $9869  B3                         PUSHL
  $986A  4F                         LOADL_qimm   ; inline operand = 15
  $986B  D4                         BYTE_POPSTORE
  $986C  0C                         LOADL_quick   ; inline operand = 12
  $986D  8F 14                      BYTE_ADD_imm1          +20
  $986F  B3                         PUSHL
  $9870  4F                         LOADL_qimm   ; inline operand = 15
  $9871  D4                         BYTE_POPSTORE
 >$9872  3C                         PUSH_quick   ; inline operand = 12
  $9873  8E 5A AD                   PUSH_imm2              $AD5A
  $9876  8E F0 00                   PUSH_imm2              $00F0
  $9879  62                         PUSH_qimm   ; inline operand = 2
  $987A  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $987E  41                         LOADL_qimm   ; inline operand = 1
  $987F  CF                         RETURN
 >$9880  09                         LOADL_quick   ; inline operand = 9
  $9881  B0                         DEREF
  $9882  B3                         PUSHL
  $9883  3C                         PUSH_quick   ; inline operand = 12
  $9884  3C                         PUSH_quick   ; inline operand = 12
  $9885  E9 21 DB 06                CALL_abs_imm1          $DB21 (list_relink_u4_i0) {bytecode}, $06
  $9889  09                         LOADL_quick   ; inline operand = 9
  $988A  72                         ADD_qimm   ; inline operand = 2
  $988B  D6 CE 97                   JUMP_abs               $97CE
 >$988E  40                         LOADL_qimm   ; inline operand = 0
  $988F  CF                         RETURN

; ============================================================
; sub $9890   (frame_off=-4, body @ $9895)
; ============================================================
  $9895  8A 64 7A                   LOADL_imm2             $7A64 (battle_ui_arg)
  $9898  2B                         STORE_quick   ; inline operand = 11
  $9899  40                         LOADL_qimm   ; inline operand = 0
  $989A  D6 AD 98                   JUMP_abs               $98AD
 >$989D  8D 64                      BYTE_PUSH_imm1         +100
  $989F  61                         PUSH_qimm   ; inline operand = 1
  $98A0  0B                         LOADL_quick   ; inline operand = 11
  $98A1  B0                         DEREF
  $98A2  7D                         ADD_qimm   ; inline operand = 13
  $98A3  B3                         PUSHL
  $98A4  E9 29 E2 06                CALL_abs_imm1          $E229 (add_byte_clamped) {bytecode}, $06
  $98A8  0B                         LOADL_quick   ; inline operand = 11
  $98A9  72                         ADD_qimm   ; inline operand = 2
  $98AA  2B                         STORE_quick   ; inline operand = 11
  $98AB  0A                         LOADL_quick   ; inline operand = 10
  $98AC  D0                         INC
 >$98AD  2A                         STORE_quick   ; inline operand = 10
  $98AE  A5 AC 7A                   BYTE_LOADL_abs         $7AAC (cur_officer_count)
  $98B1  B3                         PUSHL
  $98B2  0A                         LOADL_quick   ; inline operand = 10
  $98B3  B4                         POPR
  $98B4  C6                         UCMPLT
  $98B5  D7 9D 98                   JUMPT_abs              $989D
  $98B8  CF                         RETURN

; ============================================================
; sub $98B9   (frame_off=+0, body @ $98BE)
; ============================================================
  $98BE  0C                         LOADL_quick   ; inline operand = 12
  $98BF  8F 16                      BYTE_ADD_imm1          +22
  $98C1  B0                         DEREF
  $98C2  73                         ADD_qimm   ; inline operand = 3
  $98C3  D3                         BYTE_DEREF
  $98C4  8B 12                      BYTE_LOADR_imm1        +18
  $98C6  B5                         MULT
  $98C7  8C 16 60                   LOADR_imm2             $6016
  $98CA  BB                         ADD
  $98CB  D3                         BYTE_DEREF
  $98CC  8B 3F                      BYTE_LOADR_imm1        +63
  $98CE  DA                         AND
  $98CF  50                         LOADR_qimm   ; inline operand = 0
  $98D0  C0                         CMPEQ
  $98D1  CF                         RETURN

; ============================================================
; sub $98D2   (frame_off=+0, body @ $98D7)
; ============================================================
  $98D7  0C                         LOADL_quick   ; inline operand = 12
  $98D8  8F 16                      BYTE_ADD_imm1          +22
  $98DA  B0                         DEREF
  $98DB  D8 F5 98                   JUMPF_abs              $98F5
  $98DE  0D                         LOADL_quick   ; inline operand = 13
  $98DF  8F 16                      BYTE_ADD_imm1          +22
  $98E1  B0                         DEREF
  $98E2  D8 F5 98                   JUMPF_abs              $98F5
  $98E5  3C                         PUSH_quick   ; inline operand = 12
  $98E6  E9 B9 98 02                CALL_abs_imm1          $98B9 (leader_is_bandit) {bytecode}, $02
  $98EA  D7 F5 98                   JUMPT_abs              $98F5
  $98ED  3D                         PUSH_quick   ; inline operand = 13
  $98EE  E9 B9 98 02                CALL_abs_imm1          $98B9 (leader_is_bandit) {bytecode}, $02
  $98F2  D8 F7 98                   JUMPF_abs              $98F7
 >$98F5  40                         LOADL_qimm   ; inline operand = 0
  $98F6  CF                         RETURN
 >$98F7  0D                         LOADL_quick   ; inline operand = 13
  $98F8  8F 16                      BYTE_ADD_imm1          +22
  $98FA  B0                         DEREF
  $98FB  73                         ADD_qimm   ; inline operand = 3
  $98FC  D3                         BYTE_DEREF
  $98FD  8B 12                      BYTE_LOADR_imm1        +18
  $98FF  B5                         MULT
  $9900  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $9903  BB                         ADD
  $9904  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $9907  BC                         SUB
  $9908  8B 12                      BYTE_LOADR_imm1        +18
  $990A  B8                         UDIV
  $990B  B3                         PUSHL
  $990C  E9 69 C1 02                CALL_abs_imm1          $C169 {native}, $02
  $9910  B3                         PUSHL
  $9911  0C                         LOADL_quick   ; inline operand = 12
  $9912  8F 16                      BYTE_ADD_imm1          +22
  $9914  B0                         DEREF
  $9915  73                         ADD_qimm   ; inline operand = 3
  $9916  D3                         BYTE_DEREF
  $9917  8B 12                      BYTE_LOADR_imm1        +18
  $9919  B5                         MULT
  $991A  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $991D  BB                         ADD
  $991E  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $9921  BC                         SUB
  $9922  8B 12                      BYTE_LOADR_imm1        +18
  $9924  B8                         UDIV
  $9925  B3                         PUSHL
  $9926  E9 69 C1 02                CALL_abs_imm1          $C169 {native}, $02
  $992A  5B                         LOADR_qimm   ; inline operand = 11
  $992B  B5                         MULT
  $992C  B4                         POPR
  $992D  BB                         ADD
  $992E  8C C1 72                   LOADR_imm2             $72C1
  $9931  BB                         ADD
  $9932  D3                         BYTE_DEREF
  $9933  CF                         RETURN

; ============================================================
; sub $9934   (frame_off=-14, body @ $9939)
; ============================================================
  $9939  40                         LOADL_qimm   ; inline operand = 0
  $993A  2B                         STORE_quick   ; inline operand = 11
  $993B  DE F2 FF                   LEAL_far               $FFF2
  $993E  B3                         PUSHL
  $993F  3C                         PUSH_quick   ; inline operand = 12
  $9940  8E 4F A0                   PUSH_imm2              $A04F
  $9943  8E F0 00                   PUSH_imm2              $00F0
  $9946  62                         PUSH_qimm   ; inline operand = 2
  $9947  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
  $994B  DE F2 FF                   LEAL_far               $FFF2
 >$994E  2A                         STORE_quick   ; inline operand = 10
  $994F  0A                         LOADL_quick   ; inline operand = 10
  $9950  D3                         BYTE_DEREF
  $9951  8C FF 00                   LOADR_imm2             $00FF
  $9954  C1                         CMPNE
  $9955  D7 5A 99                   JUMPT_abs              $995A
  $9958  0B                         LOADL_quick   ; inline operand = 11
  $9959  CF                         RETURN
 >$995A  0A                         LOADL_quick   ; inline operand = 10
  $995B  D3                         BYTE_DEREF
  $995C  8B 18                      BYTE_LOADR_imm1        +24
  $995E  B5                         MULT
  $995F  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $9962  BB                         ADD
  $9963  29                         STORE_quick   ; inline operand = 9
  $9964  09                         LOADL_quick   ; inline operand = 9
  $9965  8F 16                      BYTE_ADD_imm1          +22
  $9967  B0                         DEREF
  $9968  D8 80 99                   JUMPF_abs              $9980
  $996B  39                         PUSH_quick   ; inline operand = 9
  $996C  3C                         PUSH_quick   ; inline operand = 12
  $996D  E9 53 D0 04                CALL_abs_imm1          $D053 (officers_same_sub3) {bytecode}, $04
  $9971  D7 80 99                   JUMPT_abs              $9980
  $9974  39                         PUSH_quick   ; inline operand = 9
  $9975  3C                         PUSH_quick   ; inline operand = 12
  $9976  E9 D2 98 04                CALL_abs_imm1          $98D2 (prefectures_at_war) {bytecode}, $04
  $997A  D7 80 99                   JUMPT_abs              $9980
  $997D  0B                         LOADL_quick   ; inline operand = 11
  $997E  D0                         INC
  $997F  2B                         STORE_quick   ; inline operand = 11
 >$9980  0A                         LOADL_quick   ; inline operand = 10
  $9981  D0                         INC
  $9982  D6 4E 99                   JUMP_abs               $994E

; ============================================================
; sub $9985   (frame_off=-14, body @ $998A)
; ============================================================
  $998A  40                         LOADL_qimm   ; inline operand = 0
  $998B  2B                         STORE_quick   ; inline operand = 11
  $998C  DE F2 FF                   LEAL_far               $FFF2
  $998F  B3                         PUSHL
  $9990  3C                         PUSH_quick   ; inline operand = 12
  $9991  8E 4F A0                   PUSH_imm2              $A04F
  $9994  8E F0 00                   PUSH_imm2              $00F0
  $9997  62                         PUSH_qimm   ; inline operand = 2
  $9998  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
  $999C  DE F2 FF                   LEAL_far               $FFF2
 >$999F  2A                         STORE_quick   ; inline operand = 10
  $99A0  0A                         LOADL_quick   ; inline operand = 10
  $99A1  D3                         BYTE_DEREF
  $99A2  8C FF 00                   LOADR_imm2             $00FF
  $99A5  C1                         CMPNE
  $99A6  D7 AB 99                   JUMPT_abs              $99AB
  $99A9  0B                         LOADL_quick   ; inline operand = 11
  $99AA  CF                         RETURN
 >$99AB  0A                         LOADL_quick   ; inline operand = 10
  $99AC  D3                         BYTE_DEREF
  $99AD  8B 18                      BYTE_LOADR_imm1        +24
  $99AF  B5                         MULT
  $99B0  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $99B3  BB                         ADD
  $99B4  29                         STORE_quick   ; inline operand = 9
  $99B5  09                         LOADL_quick   ; inline operand = 9
  $99B6  8F 16                      BYTE_ADD_imm1          +22
  $99B8  B0                         DEREF
  $99B9  D7 BF 99                   JUMPT_abs              $99BF
  $99BC  0B                         LOADL_quick   ; inline operand = 11
  $99BD  D0                         INC
  $99BE  2B                         STORE_quick   ; inline operand = 11
 >$99BF  0A                         LOADL_quick   ; inline operand = 10
  $99C0  D0                         INC
  $99C1  D6 9F 99                   JUMP_abs               $999F

; ============================================================
; sub $99C4   (frame_off=-4, body @ $99C9)
; ============================================================
  $99C9  3C                         PUSH_quick   ; inline operand = 12
  $99CA  E9 34 99 02                CALL_abs_imm1          $9934 (count_hostile_neighbors) {bytecode}, $02
  $99CE  51                         LOADR_qimm   ; inline operand = 1
  $99CF  C1                         CMPNE
  $99D0  D8 D8 99                   JUMPF_abs              $99D8
  $99D3  89 46                      BYTE_LOADL_imm1        +70
  $99D5  D6 DA 99                   JUMP_abs               $99DA
 >$99D8  89 5A                      BYTE_LOADL_imm1        +90
 >$99DA  2B                         STORE_quick   ; inline operand = 11
  $99DB  3D                         PUSH_quick   ; inline operand = 13
  $99DC  8E 29 A0                   PUSH_imm2              $A029
  $99DF  8E F0 00                   PUSH_imm2              $00F0
  $99E2  62                         PUSH_qimm   ; inline operand = 2
  $99E3  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $99E7  54                         LOADR_qimm   ; inline operand = 4
  $99E8  DA                         AND
  $99E9  D8 F2 99                   JUMPF_abs              $99F2
  $99EC  A4 50 7B                   LOADL_abs              $7B50 (cur_ready_men)
  $99EF  D6 F5 99                   JUMP_abs               $99F5
 >$99F2  A4 AE 7A                   LOADL_abs              $7AAE (cur_men_total)
 >$99F5  2A                         STORE_quick   ; inline operand = 10
  $99F6  8D 64                      BYTE_PUSH_imm1         +100
  $99F8  3B                         PUSH_quick   ; inline operand = 11
  $99F9  0C                         LOADL_quick   ; inline operand = 12
  $99FA  78                         ADD_qimm   ; inline operand = 8
  $99FB  B0                         DEREF
  $99FC  B3                         PUSHL
  $99FD  0C                         LOADL_quick   ; inline operand = 12
  $99FE  76                         ADD_qimm   ; inline operand = 6
  $99FF  B0                         DEREF
  $9A00  B3                         PUSHL
  $9A01  E9 A5 F2 04                CALL_abs_imm1          $F2A5 (min16) {native}, $04
  $9A05  B3                         PUSHL
  $9A06  3A                         PUSH_quick   ; inline operand = 10
  $9A07  E9 A5 F2 04                CALL_abs_imm1          $F2A5 (min16) {native}, $04
  $9A0B  B3                         PUSHL
  $9A0C  E9 3F E1 06                CALL_abs_imm1          $E13F (muldiv) {bytecode}, $06
  $9A10  CF                         RETURN

; ============================================================
; sub $9A11   (frame_off=-4, body @ $9A16)
; ============================================================
  $9A16  0C                         LOADL_quick   ; inline operand = 12
  $9A17  D7 1C 9A                   JUMPT_abs              $9A1C
  $9A1A  40                         LOADL_qimm   ; inline operand = 0
  $9A1B  CF                         RETURN
 >$9A1C  0C                         LOADL_quick   ; inline operand = 12
  $9A1D  78                         ADD_qimm   ; inline operand = 8
  $9A1E  B0                         DEREF
  $9A1F  2B                         STORE_quick   ; inline operand = 11
  $9A20  3C                         PUSH_quick   ; inline operand = 12
  $9A21  E9 BB 9A 02                CALL_abs_imm1          $9ABB (prefecture_wealth) {bytecode}, $02
  $9A25  2A                         STORE_quick   ; inline operand = 10
  $9A26  0B                         LOADL_quick   ; inline operand = 11
  $9A27  D8 39 9A                   JUMPF_abs              $9A39
  $9A2A  8D 64                      BYTE_PUSH_imm1         +100
  $9A2C  6A                         PUSH_qimm   ; inline operand = 10
  $9A2D  3A                         PUSH_quick   ; inline operand = 10
  $9A2E  E9 3F E1 06                CALL_abs_imm1          $E13F (muldiv) {bytecode}, $06
  $9A32  B3                         PUSHL
  $9A33  0B                         LOADL_quick   ; inline operand = 11
  $9A34  B4                         POPR
  $9A35  C6                         UCMPLT
  $9A36  D8 3B 9A                   JUMPF_abs              $9A3B
 >$9A39  40                         LOADL_qimm   ; inline operand = 0
  $9A3A  CF                         RETURN
 >$9A3B  0A                         LOADL_quick   ; inline operand = 10
  $9A3C  CF                         RETURN

; ============================================================
; sub $9A3D   (frame_off=+0, body @ $9A42)
; ============================================================
  $9A42  3E                         PUSH_quick   ; inline operand = 14
  $9A43  0C                         LOADL_quick   ; inline operand = 12
  $9A44  76                         ADD_qimm   ; inline operand = 6
  $9A45  B0                         DEREF
  $9A46  5A                         LOADR_qimm   ; inline operand = 10
  $9A47  B5                         MULT
  $9A48  1D                         LOADR_quick   ; inline operand = 13
  $9A49  B8                         UDIV
  $9A4A  B3                         PUSHL
  $9A4B  E9 A5 F2 04                CALL_abs_imm1          $F2A5 (min16) {native}, $04
  $9A4F  CF                         RETURN

; ============================================================
; sub $9A50   (frame_off=-2, body @ $9A55)
; ============================================================
  $9A55  A5 AC 7A                   BYTE_LOADL_abs         $7AAC (cur_officer_count)
  $9A58  B3                         PUSHL
  $9A59  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $9A5D  D2                         LSHIFT1
  $9A5E  8C 64 7A                   LOADR_imm2             $7A64 (battle_ui_arg)
  $9A61  BB                         ADD
  $9A62  B0                         DEREF
  $9A63  2B                         STORE_quick   ; inline operand = 11
  $9A64  0B                         LOADL_quick   ; inline operand = 11
  $9A65  76                         ADD_qimm   ; inline operand = 6
  $9A66  D3                         BYTE_DEREF
  $9A67  8F E2                      BYTE_ADD_imm1          -30
  $9A69  B3                         PUSHL
  $9A6A  0B                         LOADL_quick   ; inline operand = 11
  $9A6B  75                         ADD_qimm   ; inline operand = 5
  $9A6C  D3                         BYTE_DEREF
  $9A6D  B4                         POPR
  $9A6E  C6                         UCMPLT
  $9A6F  D8 74 9A                   JUMPF_abs              $9A74
  $9A72  40                         LOADL_qimm   ; inline operand = 0
  $9A73  CF                         RETURN
 >$9A74  0B                         LOADL_quick   ; inline operand = 11
  $9A75  CF                         RETURN

; ============================================================
; sub $9A76   (frame_off=-6, body @ $9A7B)
; ============================================================
  $9A7B  8A 64 7A                   LOADL_imm2             $7A64 (battle_ui_arg)
  $9A7E  2B                         STORE_quick   ; inline operand = 11
  $9A7F  0B                         LOADL_quick   ; inline operand = 11
  $9A80  B0                         DEREF
  $9A81  29                         STORE_quick   ; inline operand = 9
  $9A82  40                         LOADL_qimm   ; inline operand = 0
  $9A83  D6 9B 9A                   JUMP_abs               $9A9B
 >$9A86  0B                         LOADL_quick   ; inline operand = 11
  $9A87  B0                         DEREF
  $9A88  7D                         ADD_qimm   ; inline operand = 13
  $9A89  D3                         BYTE_DEREF
  $9A8A  B3                         PUSHL
  $9A8B  09                         LOADL_quick   ; inline operand = 9
  $9A8C  7D                         ADD_qimm   ; inline operand = 13
  $9A8D  D3                         BYTE_DEREF
  $9A8E  B4                         POPR
  $9A8F  C8                         UCMPGT
  $9A90  D8 96 9A                   JUMPF_abs              $9A96
  $9A93  0B                         LOADL_quick   ; inline operand = 11
  $9A94  B0                         DEREF
  $9A95  29                         STORE_quick   ; inline operand = 9
 >$9A96  0B                         LOADL_quick   ; inline operand = 11
  $9A97  72                         ADD_qimm   ; inline operand = 2
  $9A98  2B                         STORE_quick   ; inline operand = 11
  $9A99  0A                         LOADL_quick   ; inline operand = 10
  $9A9A  D0                         INC
 >$9A9B  2A                         STORE_quick   ; inline operand = 10
  $9A9C  A5 AC 7A                   BYTE_LOADL_abs         $7AAC (cur_officer_count)
  $9A9F  B3                         PUSHL
  $9AA0  0A                         LOADL_quick   ; inline operand = 10
  $9AA1  B4                         POPR
  $9AA2  C6                         UCMPLT
  $9AA3  D7 86 9A                   JUMPT_abs              $9A86
  $9AA6  09                         LOADL_quick   ; inline operand = 9
  $9AA7  CF                         RETURN

; ============================================================
; sub $9AA8   (frame_off=+0, body @ $9AAD)
; ============================================================
  $9AAD  0C                         LOADL_quick   ; inline operand = 12
  $9AAE  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $9AB1  BC                         SUB
  $9AB2  8B 18                      BYTE_LOADR_imm1        +24
  $9AB4  B8                         UDIV
  $9AB5  8C 52 7B                   LOADR_imm2             $7B52
  $9AB8  BB                         ADD
  $9AB9  D3                         BYTE_DEREF
  $9ABA  CF                         RETURN

; ============================================================
; sub $9ABB   (frame_off=+0, body @ $9AC0)
; ============================================================
  $9AC0  0C                         LOADL_quick   ; inline operand = 12
  $9AC1  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $9AC4  BC                         SUB
  $9AC5  8B 18                      BYTE_LOADR_imm1        +24
  $9AC7  B8                         UDIV
  $9AC8  D2                         LSHIFT1
  $9AC9  8C 84 7B                   LOADR_imm2             $7B84
  $9ACC  BB                         ADD
  $9ACD  B0                         DEREF
  $9ACE  CF                         RETURN

; ============================================================
; sub $9ACF   (frame_off=-6, body @ $9AD4)
; ============================================================
  $9AD4  8A 64 7A                   LOADL_imm2             $7A64 (battle_ui_arg)
  $9AD7  2B                         STORE_quick   ; inline operand = 11
  $9AD8  40                         LOADL_qimm   ; inline operand = 0
  $9AD9  29                         STORE_quick   ; inline operand = 9
  $9ADA  40                         LOADL_qimm   ; inline operand = 0
  $9ADB  D6 07 9B                   JUMP_abs               $9B07
 >$9ADE  0B                         LOADL_quick   ; inline operand = 11
  $9ADF  B0                         DEREF
  $9AE0  75                         ADD_qimm   ; inline operand = 5
  $9AE1  D3                         BYTE_DEREF
  $9AE2  B3                         PUSHL
  $9AE3  0B                         LOADL_quick   ; inline operand = 11
  $9AE4  B0                         DEREF
  $9AE5  76                         ADD_qimm   ; inline operand = 6
  $9AE6  D3                         BYTE_DEREF
  $9AE7  8F E2                      BYTE_ADD_imm1          -30
  $9AE9  B4                         POPR
  $9AEA  C7                         UCMPLE
  $9AEB  D8 02 9B                   JUMPF_abs              $9B02
  $9AEE  0B                         LOADL_quick   ; inline operand = 11
  $9AEF  B0                         DEREF
  $9AF0  8F 11                      BYTE_ADD_imm1          +17
  $9AF2  D3                         BYTE_DEREF
  $9AF3  8B 40                      BYTE_LOADR_imm1        +64
  $9AF5  DA                         AND
  $9AF6  D8 02 9B                   JUMPF_abs              $9B02
  $9AF9  0B                         LOADL_quick   ; inline operand = 11
  $9AFA  B0                         DEREF
  $9AFB  8F 10                      BYTE_ADD_imm1          +16
  $9AFD  D3                         BYTE_DEREF
  $9AFE  CD                         SWAP
  $9AFF  09                         LOADL_quick   ; inline operand = 9
  $9B00  BB                         ADD
  $9B01  29                         STORE_quick   ; inline operand = 9
 >$9B02  0B                         LOADL_quick   ; inline operand = 11
  $9B03  72                         ADD_qimm   ; inline operand = 2
  $9B04  2B                         STORE_quick   ; inline operand = 11
  $9B05  0A                         LOADL_quick   ; inline operand = 10
  $9B06  D0                         INC
 >$9B07  2A                         STORE_quick   ; inline operand = 10
  $9B08  A5 AC 7A                   BYTE_LOADL_abs         $7AAC (cur_officer_count)
  $9B0B  B3                         PUSHL
  $9B0C  0A                         LOADL_quick   ; inline operand = 10
  $9B0D  B4                         POPR
  $9B0E  C6                         UCMPLT
  $9B0F  D7 DE 9A                   JUMPT_abs              $9ADE
  $9B12  09                         LOADL_quick   ; inline operand = 9
  $9B13  CF                         RETURN

; ============================================================
; sub $9B14   (frame_off=+0, body @ $9B19)
; ============================================================
  $9B19  8E FC D2                   PUSH_imm2              $D2FC (deref_word)
  $9B1C  8E 64 7A                   PUSH_imm2              $7A64 (battle_ui_arg)
  $9B1F  3C                         PUSH_quick   ; inline operand = 12
  $9B20  E9 5B D4 06                CALL_abs_imm1          $D45B (build_officer_list) {bytecode}, $06
  $9B24  A9 AC 7A                   BYTE_STORE_abs         $7AAC (cur_officer_count)
  $9B27  3C                         PUSH_quick   ; inline operand = 12
  $9B28  E9 35 D0 02                CALL_abs_imm1          $D035 (list_sum_field16) {bytecode}, $02
  $9B2C  A8 AE 7A                   STORE_abs              $7AAE (cur_men_total)
  $9B2F  3C                         PUSH_quick   ; inline operand = 12
  $9B30  E9 CF 9A 02                CALL_abs_imm1          $9ACF (sum_ready_men) {bytecode}, $02
  $9B34  A8 50 7B                   STORE_abs              $7B50 (cur_ready_men)
  $9B37  AC 3B 9B                   CALL_abs               $9B3B {native}
  $9B3A  CF                         RETURN

