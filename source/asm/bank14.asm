VM bytecode disassembly
  ROM:          Bandit Kings of Ancient China (USA).nes
  mode:         bulk dump of bank 14
  opcode spec:  vm-opcodes-v2.toml via nobunaga_vm.OPCODE_INFO (execution-validated lengths)
  labels:       0 CPU addresses named

  bank 14: found 69 bytecode-subroutine stubs

; ============================================================
; sub $8003   (frame_off=+0, body @ $8008)
; ============================================================
  $8008  8E EF 00                   PUSH_imm2              $00EF
  $800B  62                         PUSH_qimm   ; inline operand = 2
  $800C  63                         PUSH_qimm   ; inline operand = 3
  $800D  E9 3F EE 06                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $06
  $8011  AC 73 82                   CALL_abs               $8273 (advance_month) {bytecode}
  $8014  CF                         RETURN

; ============================================================
; sub $8015   (frame_off=-6, body @ $801A)
; ============================================================
  $801A  AC C9 89                   CALL_abs               $89C9 (officer_aging_phase) {bytecode}
  $801D  A5 FA 71                   BYTE_LOADL_abs         $71FA (pending_event)
  $8020  53                         LOADR_qimm   ; inline operand = 3
  $8021  C0                         CMPEQ
  $8022  D8 26 80                   JUMPF_abs              $8026
  $8025  CF                         RETURN
 >$8026  8A 3A 73                   LOADL_imm2             $733A (prefecture_array)
  $8029  2B                         STORE_quick   ; inline operand = 11
  $802A  89 31                      BYTE_LOADL_imm1        +49
  $802C  29                         STORE_quick   ; inline operand = 9
 >$802D  3B                         PUSH_quick   ; inline operand = 11
  $802E  E9 13 89 02                CALL_abs_imm1          $8913 (prefecture_tax_income) {bytecode}, $02
  $8032  3B                         PUSH_quick   ; inline operand = 11
  $8033  E9 2F 89 02                CALL_abs_imm1          $892F (decay_prefecture_stats) {bytecode}, $02
  $8037  0B                         LOADL_quick   ; inline operand = 11
  $8038  8F 18                      BYTE_ADD_imm1          +24
  $803A  2B                         STORE_quick   ; inline operand = 11
  $803B  09                         LOADL_quick   ; inline operand = 9
  $803C  D1                         DEC
  $803D  29                         STORE_quick   ; inline operand = 9
  $803E  09                         LOADL_quick   ; inline operand = 9
  $803F  D7 2D 80                   JUMPT_abs              $802D
  $8042  8A 05 60                   LOADL_imm2             $6005 (char_array)
  $8045  2A                         STORE_quick   ; inline operand = 10
  $8046  8A FF 00                   LOADL_imm2             $00FF
  $8049  29                         STORE_quick   ; inline operand = 9
 >$804A  0A                         LOADL_quick   ; inline operand = 10
  $804B  72                         ADD_qimm   ; inline operand = 2
  $804C  B3                         PUSHL
  $804D  D3                         BYTE_DEREF
  $804E  D0                         INC
  $804F  D4                         BYTE_POPSTORE
  $8050  3A                         PUSH_quick   ; inline operand = 10
  $8051  E9 3C 8A 02                CALL_abs_imm1          $8A3C (update_officer_loyalty) {bytecode}, $02
  $8055  0A                         LOADL_quick   ; inline operand = 10
  $8056  8F 12                      BYTE_ADD_imm1          +18
  $8058  2A                         STORE_quick   ; inline operand = 10
  $8059  09                         LOADL_quick   ; inline operand = 9
  $805A  D1                         DEC
  $805B  29                         STORE_quick   ; inline operand = 9
  $805C  09                         LOADL_quick   ; inline operand = 9
  $805D  D7 4A 80                   JUMPT_abs              $804A
  $8060  AC 14 8B                   CALL_abs               $8B14 (fill_lair_officers) {bytecode}
  $8063  AC 39 8D                   CALL_abs               $8D39 (spawn_new_lord) {bytecode}
  $8066  CF                         RETURN

; ============================================================
; sub $8067   (frame_off=-6, body @ $806C)
; ============================================================
  $806C  AC 52 8F                   CALL_abs               $8F52 (run_calamity_events) {bytecode}
  $806F  AC 61 94                   CALL_abs               $9461 (officer_movement_phase) {bytecode}
  $8072  8A 3A 73                   LOADL_imm2             $733A (prefecture_array)
  $8075  2B                         STORE_quick   ; inline operand = 11
  $8076  89 31                      BYTE_LOADL_imm1        +49
  $8078  29                         STORE_quick   ; inline operand = 9
 >$8079  3B                         PUSH_quick   ; inline operand = 11
  $807A  E9 BE 8F 02                CALL_abs_imm1          $8FBE (run_prefecture_events) {bytecode}, $02
  $807E  3B                         PUSH_quick   ; inline operand = 11
  $807F  E9 DE 93 02                CALL_abs_imm1          $93DE (check_prefecture_unrest) {bytecode}, $02
  $8083  3B                         PUSH_quick   ; inline operand = 11
  $8084  E9 EC 9C 02                CALL_abs_imm1          $9CEC (bandit_activity) {bytecode}, $02
  $8088  3B                         PUSH_quick   ; inline operand = 11
  $8089  E9 81 D0 02                CALL_abs_imm1          $D081 (sub_matches_player) {bytecode}, $02
  $808D  D7 95 80                   JUMPT_abs              $8095
  $8090  3B                         PUSH_quick   ; inline operand = 11
  $8091  E9 1A 90 02                CALL_abs_imm1          $901A (ai_income_bonus) {bytecode}, $02
 >$8095  0B                         LOADL_quick   ; inline operand = 11
  $8096  8F 18                      BYTE_ADD_imm1          +24
  $8098  2B                         STORE_quick   ; inline operand = 11
  $8099  09                         LOADL_quick   ; inline operand = 9
  $809A  D1                         DEC
  $809B  29                         STORE_quick   ; inline operand = 9
  $809C  09                         LOADL_quick   ; inline operand = 9
  $809D  D7 79 80                   JUMPT_abs              $8079
  $80A0  8A 05 60                   LOADL_imm2             $6005 (char_array)
  $80A3  2A                         STORE_quick   ; inline operand = 10
  $80A4  8A FF 00                   LOADL_imm2             $00FF
  $80A7  29                         STORE_quick   ; inline operand = 9
 >$80A8  0A                         LOADL_quick   ; inline operand = 10
  $80A9  8F 11                      BYTE_ADD_imm1          +17
  $80AB  D3                         BYTE_DEREF
  $80AC  8B 3F                      BYTE_LOADR_imm1        +63
  $80AE  DA                         AND
  $80AF  8B 21                      BYTE_LOADR_imm1        +33
  $80B1  C0                         CMPEQ
  $80B2  D8 E9 80                   JUMPF_abs              $80E9
  $80B5  0A                         LOADL_quick   ; inline operand = 10
  $80B6  8F 11                      BYTE_ADD_imm1          +17
  $80B8  D3                         BYTE_DEREF
  $80B9  8C 80 00                   LOADR_imm2             $0080
  $80BC  DA                         AND
  $80BD  D8 E9 80                   JUMPF_abs              $80E9
  $80C0  0A                         LOADL_quick   ; inline operand = 10
  $80C1  73                         ADD_qimm   ; inline operand = 3
  $80C2  D3                         BYTE_DEREF
  $80C3  8B 12                      BYTE_LOADR_imm1        +18
  $80C5  B5                         MULT
  $80C6  8C 16 60                   LOADR_imm2             $6016
  $80C9  BB                         ADD
  $80CA  D3                         BYTE_DEREF
  $80CB  8B 3F                      BYTE_LOADR_imm1        +63
  $80CD  DA                         AND
  $80CE  D7 E9 80                   JUMPT_abs              $80E9
  $80D1  63                         PUSH_qimm   ; inline operand = 3
  $80D2  62                         PUSH_qimm   ; inline operand = 2
  $80D3  A5 F9 71                   BYTE_LOADL_abs         $71F9 (difficulty)
  $80D6  B3                         PUSHL
  $80D7  E9 3F E1 06                CALL_abs_imm1          $E13F (muldiv) {bytecode}, $06
  $80DB  72                         ADD_qimm   ; inline operand = 2
  $80DC  B3                         PUSHL
  $80DD  E9 97 DC 02                CALL_abs_imm1          $DC97 (roll_percent) {bytecode}, $02
  $80E1  D8 E9 80                   JUMPF_abs              $80E9
  $80E4  3A                         PUSH_quick   ; inline operand = 10
  $80E5  E9 CF 9E 02                CALL_abs_imm1          $9ECF (relocate_prisoner) {bytecode}, $02
 >$80E9  0A                         LOADL_quick   ; inline operand = 10
  $80EA  8F 12                      BYTE_ADD_imm1          +18
  $80EC  2A                         STORE_quick   ; inline operand = 10
  $80ED  09                         LOADL_quick   ; inline operand = 9
  $80EE  D1                         DEC
  $80EF  29                         STORE_quick   ; inline operand = 9
  $80F0  09                         LOADL_quick   ; inline operand = 9
  $80F1  D7 A8 80                   JUMPT_abs              $80A8
  $80F4  A5 F6 71                   BYTE_LOADL_abs         $71F6 (scenario)
  $80F7  53                         LOADR_qimm   ; inline operand = 3
  $80F8  C0                         CMPEQ
  $80F9  D8 02 81                   JUMPF_abs              $8102
  $80FC  AC A1 94                   CALL_abs               $94A1 (clear_edict_flags) {bytecode}
  $80FF  AC 0F 95                   CALL_abs               $950F (imperial_edict_event) {bytecode}
 >$8102  CF                         RETURN

; ============================================================
; sub $8103   (frame_off=-6, body @ $8108)
; ============================================================
  $8108  AC 03 AB                   CALL_abs               $AB03 (compute_national_power) {native}
  $810B  8A 3A 73                   LOADL_imm2             $733A (prefecture_array)
  $810E  2B                         STORE_quick   ; inline operand = 11
  $810F  89 31                      BYTE_LOADL_imm1        +49
  $8111  29                         STORE_quick   ; inline operand = 9
 >$8112  3B                         PUSH_quick   ; inline operand = 11
  $8113  E9 BE 95 02                CALL_abs_imm1          $95BE (drift_prefecture_rate) {bytecode}, $02
  $8117  3B                         PUSH_quick   ; inline operand = 11
  $8118  E9 DF 95 02                CALL_abs_imm1          $95DF (prefecture_supply_upkeep) {bytecode}, $02
  $811C  0B                         LOADL_quick   ; inline operand = 11
  $811D  8F 18                      BYTE_ADD_imm1          +24
  $811F  2B                         STORE_quick   ; inline operand = 11
  $8120  09                         LOADL_quick   ; inline operand = 9
  $8121  D1                         DEC
  $8122  29                         STORE_quick   ; inline operand = 9
  $8123  09                         LOADL_quick   ; inline operand = 9
  $8124  D7 12 81                   JUMPT_abs              $8112
  $8127  8A 05 60                   LOADL_imm2             $6005 (char_array)
  $812A  2A                         STORE_quick   ; inline operand = 10
  $812B  8A FF 00                   LOADL_imm2             $00FF
  $812E  29                         STORE_quick   ; inline operand = 9
 >$812F  0A                         LOADL_quick   ; inline operand = 10
  $8130  8F 11                      BYTE_ADD_imm1          +17
  $8132  D3                         BYTE_DEREF
  $8133  8C 80 00                   LOADR_imm2             $0080
  $8136  DA                         AND
  $8137  D8 B0 81                   JUMPF_abs              $81B0
  $813A  0A                         LOADL_quick   ; inline operand = 10
  $813B  8F 11                      BYTE_ADD_imm1          +17
  $813D  D3                         BYTE_DEREF
  $813E  8C A0 00                   LOADR_imm2             $00A0
  $8141  DA                         AND
  $8142  8C A0 00                   LOADR_imm2             $00A0
  $8145  C0                         CMPEQ
  $8146  D7 B0 81                   JUMPT_abs              $81B0
  $8149  3A                         PUSH_quick   ; inline operand = 10
  $814A  E9 6D D7 02                CALL_abs_imm1          $D76D (is_recruitable) {bytecode}, $02
  $814E  D8 62 81                   JUMPF_abs              $8162
  $8151  0A                         LOADL_quick   ; inline operand = 10
  $8152  73                         ADD_qimm   ; inline operand = 3
  $8153  D3                         BYTE_DEREF
  $8154  8B 12                      BYTE_LOADR_imm1        +18
  $8156  B5                         MULT
  $8157  8C 16 60                   LOADR_imm2             $6016
  $815A  BB                         ADD
  $815B  D3                         BYTE_DEREF
  $815C  8B 3F                      BYTE_LOADR_imm1        +63
  $815E  DA                         AND
  $815F  D7 B0 81                   JUMPT_abs              $81B0
 >$8162  3A                         PUSH_quick   ; inline operand = 10
  $8163  E9 AC 96 02                CALL_abs_imm1          $96AC (officer_defect) {bytecode}, $02
  $8167  D8 B0 81                   JUMPF_abs              $81B0
  $816A  61                         PUSH_qimm   ; inline operand = 1
  $816B  61                         PUSH_qimm   ; inline operand = 1
  $816C  68                         PUSH_qimm   ; inline operand = 8
  $816D  6B                         PUSH_qimm   ; inline operand = 11
  $816E  62                         PUSH_qimm   ; inline operand = 2
  $816F  8E A5 A7                   PUSH_imm2              $A7A5
  $8172  8E F0 00                   PUSH_imm2              $00F0
  $8175  62                         PUSH_qimm   ; inline operand = 2
  $8176  E9 18 C1 10                CALL_abs_imm1          $C118 (call_in_bank) {native}, $10
  $817A  8E 3A B0                   PUSH_imm2              $B03A
  $817D  E9 02 D6 02                CALL_abs_imm1          $D602 (load_palette) {bytecode}, $02
  $8181  60                         PUSH_qimm   ; inline operand = 0
  $8182  60                         PUSH_qimm   ; inline operand = 0
  $8183  69                         PUSH_qimm   ; inline operand = 9
  $8184  6A                         PUSH_qimm   ; inline operand = 10
  $8185  68                         PUSH_qimm   ; inline operand = 8
  $8186  6B                         PUSH_qimm   ; inline operand = 11
  $8187  67                         PUSH_qimm   ; inline operand = 7
  $8188  E9 3F EE 0E                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0E
  $818C  8E F3 00                   PUSH_imm2              $00F3
  $818F  8E E8 A5                   PUSH_imm2              $A5E8
  $8192  8E B0 A5                   PUSH_imm2              $A5B0
  $8195  67                         PUSH_qimm   ; inline operand = 7
  $8196  68                         PUSH_qimm   ; inline operand = 8
  $8197  69                         PUSH_qimm   ; inline operand = 9
  $8198  6C                         PUSH_qimm   ; inline operand = 12
  $8199  68                         PUSH_qimm   ; inline operand = 8
  $819A  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $819E  8E 5A B0                   PUSH_imm2              $B05A
  $81A1  E9 B5 C7 02                CALL_abs_imm1          $C7B5 (render_text_2x) {bytecode}, $02
  $81A5  8E 42 A8                   PUSH_imm2              $A842
  $81A8  8E F0 00                   PUSH_imm2              $00F0
  $81AB  62                         PUSH_qimm   ; inline operand = 2
  $81AC  E9 18 C1 06                CALL_abs_imm1          $C118 (call_in_bank) {native}, $06
 >$81B0  0A                         LOADL_quick   ; inline operand = 10
  $81B1  76                         ADD_qimm   ; inline operand = 6
  $81B2  D3                         BYTE_DEREF
  $81B3  B3                         PUSHL
  $81B4  65                         PUSH_qimm   ; inline operand = 5
  $81B5  0A                         LOADL_quick   ; inline operand = 10
  $81B6  75                         ADD_qimm   ; inline operand = 5
  $81B7  B3                         PUSHL
  $81B8  E9 29 E2 06                CALL_abs_imm1          $E229 (add_byte_clamped) {bytecode}, $06
  $81BC  0A                         LOADL_quick   ; inline operand = 10
  $81BD  8F 11                      BYTE_ADD_imm1          +17
  $81BF  D3                         BYTE_DEREF
  $81C0  8B 3F                      BYTE_LOADR_imm1        +63
  $81C2  DA                         AND
  $81C3  8B 21                      BYTE_LOADR_imm1        +33
  $81C5  C0                         CMPEQ
  $81C6  D8 DC 81                   JUMPF_abs              $81DC
  $81C9  0A                         LOADL_quick   ; inline operand = 10
  $81CA  74                         ADD_qimm   ; inline operand = 4
  $81CB  D3                         BYTE_DEREF
  $81CC  8B 18                      BYTE_LOADR_imm1        +24
  $81CE  B5                         MULT
  $81CF  8C 50 73                   LOADR_imm2             $7350 (prefecture_alt)
  $81D2  BB                         ADD
  $81D3  B0                         DEREF
  $81D4  D7 DC 81                   JUMPT_abs              $81DC
  $81D7  3A                         PUSH_quick   ; inline operand = 10
  $81D8  E9 54 96 02                CALL_abs_imm1          $9654 (reclassify_officer) {bytecode}, $02
 >$81DC  0A                         LOADL_quick   ; inline operand = 10
  $81DD  8F 12                      BYTE_ADD_imm1          +18
  $81DF  2A                         STORE_quick   ; inline operand = 10
  $81E0  09                         LOADL_quick   ; inline operand = 9
  $81E1  D1                         DEC
  $81E2  29                         STORE_quick   ; inline operand = 9
  $81E3  09                         LOADL_quick   ; inline operand = 9
  $81E4  D7 2F 81                   JUMPT_abs              $812F
  $81E7  AC 68 98                   CALL_abs               $9868 (sworn_brotherhood_event) {bytecode}
  $81EA  CF                         RETURN

; ============================================================
; sub $81EB   (frame_off=-6, body @ $81F0)
; ============================================================
  $81F0  8A 6F 72                   LOADL_imm2             $726F
  $81F3  2A                         STORE_quick   ; inline operand = 10
  $81F4  8D 64                      BYTE_PUSH_imm1         +100
  $81F6  62                         PUSH_qimm   ; inline operand = 2
  $81F7  AC E4 85                   CALL_abs               $85E4 (highest_popularity_lord) {bytecode}
  $81FA  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $81FD  BC                         SUB
  $81FE  8B 12                      BYTE_LOADR_imm1        +18
  $8200  B8                         UDIV
  $8201  B3                         PUSHL
  $8202  E9 69 C1 02                CALL_abs_imm1          $C169 {native}, $02
  $8206  1A                         LOADR_quick   ; inline operand = 10
  $8207  BB                         ADD
  $8208  B3                         PUSHL
  $8209  E9 29 E2 06                CALL_abs_imm1          $E229 (add_byte_clamped) {bytecode}, $06
  $820D  40                         LOADL_qimm   ; inline operand = 0
  $820E  2B                         STORE_quick   ; inline operand = 11
 >$820F  0A                         LOADL_quick   ; inline operand = 10
  $8210  D3                         BYTE_DEREF
  $8211  D8 37 82                   JUMPF_abs              $8237
  $8214  62                         PUSH_qimm   ; inline operand = 2
  $8215  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $8219  D8 2C 82                   JUMPF_abs              $822C
  $821C  8D 64                      BYTE_PUSH_imm1         +100
  $821E  64                         PUSH_qimm   ; inline operand = 4
  $821F  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $8223  B3                         PUSHL
  $8224  3A                         PUSH_quick   ; inline operand = 10
  $8225  E9 29 E2 06                CALL_abs_imm1          $E229 (add_byte_clamped) {bytecode}, $06
  $8229  D6 37 82                   JUMP_abs               $8237
 >$822C  64                         PUSH_qimm   ; inline operand = 4
  $822D  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $8231  B3                         PUSHL
  $8232  3A                         PUSH_quick   ; inline operand = 10
  $8233  E9 42 E2 04                CALL_abs_imm1          $E242 (sub_byte_saturating) {bytecode}, $04
 >$8237  0A                         LOADL_quick   ; inline operand = 10
  $8238  D0                         INC
  $8239  2A                         STORE_quick   ; inline operand = 10
  $823A  0B                         LOADL_quick   ; inline operand = 11
  $823B  D0                         INC
  $823C  2B                         STORE_quick   ; inline operand = 11
  $823D  0B                         LOADL_quick   ; inline operand = 11
  $823E  5B                         LOADR_qimm   ; inline operand = 11
  $823F  C6                         UCMPLT
  $8240  D7 0F 82                   JUMPT_abs              $820F
  $8243  CF                         RETURN

; ============================================================
; sub $8244   (frame_off=-6, body @ $8249)
; ============================================================
  $8249  40                         LOADL_qimm   ; inline operand = 0
  $824A  2A                         STORE_quick   ; inline operand = 10
 >$824B  0A                         LOADL_quick   ; inline operand = 10
  $824C  5B                         LOADR_qimm   ; inline operand = 11
  $824D  B5                         MULT
  $824E  8C C1 72                   LOADR_imm2             $72C1
  $8251  BB                         ADD
  $8252  2B                         STORE_quick   ; inline operand = 11
  $8253  4B                         LOADL_qimm   ; inline operand = 11
  $8254  29                         STORE_quick   ; inline operand = 9
 >$8255  0B                         LOADL_quick   ; inline operand = 11
  $8256  D3                         BYTE_DEREF
  $8257  D8 5F 82                   JUMPF_abs              $825F
  $825A  0B                         LOADL_quick   ; inline operand = 11
  $825B  B3                         PUSHL
  $825C  D3                         BYTE_DEREF
  $825D  D1                         DEC
  $825E  D4                         BYTE_POPSTORE
 >$825F  0B                         LOADL_quick   ; inline operand = 11
  $8260  D0                         INC
  $8261  2B                         STORE_quick   ; inline operand = 11
  $8262  09                         LOADL_quick   ; inline operand = 9
  $8263  D1                         DEC
  $8264  29                         STORE_quick   ; inline operand = 9
  $8265  09                         LOADL_quick   ; inline operand = 9
  $8266  D7 55 82                   JUMPT_abs              $8255
  $8269  0A                         LOADL_quick   ; inline operand = 10
  $826A  D0                         INC
  $826B  2A                         STORE_quick   ; inline operand = 10
  $826C  0A                         LOADL_quick   ; inline operand = 10
  $826D  5B                         LOADR_qimm   ; inline operand = 11
  $826E  C6                         UCMPLT
  $826F  D7 4B 82                   JUMPT_abs              $824B
  $8272  CF                         RETURN

; ============================================================
; sub $8273   (frame_off=-4, body @ $8278)
; ============================================================
  $8278  AC A5 87                   CALL_abs               $87A5 (rebuild_census) {bytecode}
  $827B  A5 F6 71                   BYTE_LOADL_abs         $71F6 (scenario)
  $827E  5C                         LOADR_qimm   ; inline operand = 12
  $827F  C0                         CMPEQ
  $8280  D8 8E 82                   JUMPF_abs              $828E
  $8283  A4 F4 71                   LOADL_abs              $71F4 (turn_counter)
  $8286  D0                         INC
  $8287  A8 F4 71                   STORE_abs              $71F4 (turn_counter)
  $828A  41                         LOADL_qimm   ; inline operand = 1
  $828B  D6 92 82                   JUMP_abs               $8292
 >$828E  A5 F6 71                   BYTE_LOADL_abs         $71F6 (scenario)
  $8291  D0                         INC
 >$8292  A9 F6 71                   BYTE_STORE_abs         $71F6 (scenario)
  $8295  60                         PUSH_qimm   ; inline operand = 0
  $8296  8E 20 AD                   PUSH_imm2              $AD20
  $8299  8E F0 00                   PUSH_imm2              $00F0
  $829C  62                         PUSH_qimm   ; inline operand = 2
  $829D  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $82A1  AC BD DC                   CALL_abs               $DCBD (maybe_play_music) {bytecode}
  $82A4  A5 F6 71                   BYTE_LOADL_abs         $71F6 (scenario)
  $82A7  51                         LOADR_qimm   ; inline operand = 1
  $82A8  C0                         CMPEQ
  $82A9  D8 B5 82                   JUMPF_abs              $82B5
  $82AC  AC 44 82                   CALL_abs               $8244 (decay_relations) {bytecode}
  $82AF  AC EB 81                   CALL_abs               $81EB (adjust_defense_ratings) {bytecode}
  $82B2  AC 15 80                   CALL_abs               $8015 (monthly_econ_phase) {bytecode}
 >$82B5  A5 FA 71                   BYTE_LOADL_abs         $71FA (pending_event)
  $82B8  53                         LOADR_qimm   ; inline operand = 3
  $82B9  C0                         CMPEQ
  $82BA  D8 BE 82                   JUMPF_abs              $82BE
  $82BD  CF                         RETURN
 >$82BE  A5 F6 71                   BYTE_LOADL_abs         $71F6 (scenario)
  $82C1  53                         LOADR_qimm   ; inline operand = 3
  $82C2  BA                         UMOD
  $82C3  D7 C9 82                   JUMPT_abs              $82C9
  $82C6  AC 67 80                   CALL_abs               $8067 (monthly_social_phase) {bytecode}
 >$82C9  AC 03 81                   CALL_abs               $8103 (yearly_phase) {bytecode}
  $82CC  8E FF 00                   PUSH_imm2              $00FF
  $82CF  8D 31                      BYTE_PUSH_imm1         +49
  $82D1  8E 00 72                   PUSH_imm2              $7200
  $82D4  E9 5C DD 06                CALL_abs_imm1          $DD5C {native}, $06
  $82D8  40                         LOADL_qimm   ; inline operand = 0
  $82D9  2B                         STORE_quick   ; inline operand = 11
 >$82DA  8D 31                      BYTE_PUSH_imm1         +49
  $82DC  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
 >$82E0  2A                         STORE_quick   ; inline operand = 10
 >$82E1  0A                         LOADL_quick   ; inline operand = 10
  $82E2  8C 00 72                   LOADR_imm2             $7200
  $82E5  BB                         ADD
  $82E6  D3                         BYTE_DEREF
  $82E7  8C FF 00                   LOADR_imm2             $00FF
  $82EA  C1                         CMPNE
  $82EB  D7 01 83                   JUMPT_abs              $8301
  $82EE  0A                         LOADL_quick   ; inline operand = 10
  $82EF  8C 00 72                   LOADR_imm2             $7200
  $82F2  BB                         ADD
  $82F3  B3                         PUSHL
  $82F4  0B                         LOADL_quick   ; inline operand = 11
  $82F5  D4                         BYTE_POPSTORE
  $82F6  0B                         LOADL_quick   ; inline operand = 11
  $82F7  D0                         INC
  $82F8  2B                         STORE_quick   ; inline operand = 11
  $82F9  0B                         LOADL_quick   ; inline operand = 11
  $82FA  8B 31                      BYTE_LOADR_imm1        +49
  $82FC  C6                         UCMPLT
  $82FD  D7 DA 82                   JUMPT_abs              $82DA
  $8300  CF                         RETURN
 >$8301  0A                         LOADL_quick   ; inline operand = 10
  $8302  D0                         INC
  $8303  2A                         STORE_quick   ; inline operand = 10
  $8304  8B 31                      BYTE_LOADR_imm1        +49
  $8306  C9                         UCMPGE
  $8307  D8 E1 82                   JUMPF_abs              $82E1
  $830A  40                         LOADL_qimm   ; inline operand = 0
  $830B  D6 E0 82                   JUMP_abs               $82E0

; ============================================================
; sub $830E   (frame_off=-4, body @ $8313)
; ============================================================
  $8313  8A 3A 73                   LOADL_imm2             $733A (prefecture_array)
  $8316  2B                         STORE_quick   ; inline operand = 11
  $8317  89 31                      BYTE_LOADL_imm1        +49
  $8319  2A                         STORE_quick   ; inline operand = 10
 >$831A  0B                         LOADL_quick   ; inline operand = 11
  $831B  8F 16                      BYTE_ADD_imm1          +22
  $831D  B0                         DEREF
  $831E  D8 30 83                   JUMPF_abs              $8330
  $8321  0B                         LOADL_quick   ; inline operand = 11
  $8322  8F 16                      BYTE_ADD_imm1          +22
  $8324  B0                         DEREF
  $8325  8F 11                      BYTE_ADD_imm1          +17
  $8327  D3                         BYTE_DEREF
  $8328  8B 3F                      BYTE_LOADR_imm1        +63
  $832A  DA                         AND
  $832B  D7 30 83                   JUMPT_abs              $8330
  $832E  0B                         LOADL_quick   ; inline operand = 11
  $832F  CF                         RETURN
 >$8330  0B                         LOADL_quick   ; inline operand = 11
  $8331  8F 18                      BYTE_ADD_imm1          +24
  $8333  2B                         STORE_quick   ; inline operand = 11
  $8334  0A                         LOADL_quick   ; inline operand = 10
  $8335  D1                         DEC
  $8336  2A                         STORE_quick   ; inline operand = 10
  $8337  0A                         LOADL_quick   ; inline operand = 10
  $8338  D7 1A 83                   JUMPT_abs              $831A
  $833B  40                         LOADL_qimm   ; inline operand = 0
  $833C  CF                         RETURN

; ============================================================
; sub $833D   (frame_off=-4, body @ $8342)
; ============================================================
  $8342  40                         LOADL_qimm   ; inline operand = 0
  $8343  2A                         STORE_quick   ; inline operand = 10
  $8344  40                         LOADL_qimm   ; inline operand = 0
  $8345  2B                         STORE_quick   ; inline operand = 11
 >$8346  0B                         LOADL_quick   ; inline operand = 11
  $8347  8C 38 72                   LOADR_imm2             $7238
  $834A  BB                         ADD
  $834B  D3                         BYTE_DEREF
  $834C  8C FF 00                   LOADR_imm2             $00FF
  $834F  C1                         CMPNE
  $8350  D8 56 83                   JUMPF_abs              $8356
  $8353  0A                         LOADL_quick   ; inline operand = 10
  $8354  D0                         INC
  $8355  2A                         STORE_quick   ; inline operand = 10
 >$8356  0B                         LOADL_quick   ; inline operand = 11
  $8357  D0                         INC
  $8358  2B                         STORE_quick   ; inline operand = 11
  $8359  0B                         LOADL_quick   ; inline operand = 11
  $835A  5B                         LOADR_qimm   ; inline operand = 11
  $835B  C6                         UCMPLT
  $835C  D7 46 83                   JUMPT_abs              $8346
  $835F  0A                         LOADL_quick   ; inline operand = 10
  $8360  CF                         RETURN

; ============================================================
; sub $8361   (frame_off=+0, body @ $8366)
; ============================================================
  $8366  3C                         PUSH_quick   ; inline operand = 12
  $8367  E9 E1 86 02                CALL_abs_imm1          $86E1 (prefecture_wanderer_count) {bytecode}, $02
  $836B  8B 23                      BYTE_LOADR_imm1        +35
  $836D  C6                         UCMPLT
  $836E  CF                         RETURN

; ============================================================
; sub $836F   (frame_off=+0, body @ $8374)
; ============================================================
  $8374  3C                         PUSH_quick   ; inline operand = 12
  $8375  E9 CE 86 02                CALL_abs_imm1          $86CE (prefecture_officer_count) {bytecode}, $02
  $8379  B3                         PUSHL
  $837A  3C                         PUSH_quick   ; inline operand = 12
  $837B  8E 03 A0                   PUSH_imm2              $A003
  $837E  8E F0 00                   PUSH_imm2              $00F0
  $8381  62                         PUSH_qimm   ; inline operand = 2
  $8382  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $8386  55                         LOADR_qimm   ; inline operand = 5
  $8387  B5                         MULT
  $8388  B4                         POPR
  $8389  C8                         UCMPGT
  $838A  CF                         RETURN

; ============================================================
; sub $838B   (frame_off=-104, body @ $8390)
; ============================================================
  $8390  0C                         LOADL_quick   ; inline operand = 12
  $8391  8F 16                      BYTE_ADD_imm1          +22
  $8393  B0                         DEREF
  $8394  D8 CA 83                   JUMPF_abs              $83CA
  $8397  0C                         LOADL_quick   ; inline operand = 12
  $8398  8F 16                      BYTE_ADD_imm1          +22
  $839A  B0                         DEREF
  $839B  73                         ADD_qimm   ; inline operand = 3
  $839C  D3                         BYTE_DEREF
  $839D  8B 12                      BYTE_LOADR_imm1        +18
  $839F  B5                         MULT
  $83A0  8C 16 60                   LOADR_imm2             $6016
  $83A3  BB                         ADD
  $83A4  D3                         BYTE_DEREF
  $83A5  8B 3F                      BYTE_LOADR_imm1        +63
  $83A7  DA                         AND
  $83A8  D7 CA 83                   JUMPT_abs              $83CA
  $83AB  3C                         PUSH_quick   ; inline operand = 12
  $83AC  E9 6F 83 02                CALL_abs_imm1          $836F (prefecture_officer_room) {bytecode}, $02
  $83B0  D8 CA 83                   JUMPF_abs              $83CA
  $83B3  3D                         PUSH_quick   ; inline operand = 13
  $83B4  3C                         PUSH_quick   ; inline operand = 12
  $83B5  E9 95 DB 04                CALL_abs_imm1          $DB95 (list_prepend_i0) {bytecode}, $04
  $83B9  0C                         LOADL_quick   ; inline operand = 12
  $83BA  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $83BD  BC                         SUB
  $83BE  8B 18                      BYTE_LOADR_imm1        +24
  $83C0  B8                         UDIV
  $83C1  8C C6 7A                   LOADR_imm2             $7AC6
  $83C4  BB                         ADD
  $83C5  B3                         PUSHL
  $83C6  D3                         BYTE_DEREF
  $83C7  D0                         INC
  $83C8  D4                         BYTE_POPSTORE
  $83C9  CF                         RETURN
 >$83CA  AC 0E 83                   CALL_abs               $830E (find_bandit_lair) {bytecode}
  $83CD  2A                         STORE_quick   ; inline operand = 10
  $83CE  3A                         PUSH_quick   ; inline operand = 10
  $83CF  E9 6F 83 02                CALL_abs_imm1          $836F (prefecture_officer_room) {bytecode}, $02
  $83D3  D8 ED 83                   JUMPF_abs              $83ED
  $83D6  3D                         PUSH_quick   ; inline operand = 13
  $83D7  3A                         PUSH_quick   ; inline operand = 10
  $83D8  E9 95 DB 04                CALL_abs_imm1          $DB95 (list_prepend_i0) {bytecode}, $04
  $83DC  0A                         LOADL_quick   ; inline operand = 10
  $83DD  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $83E0  BC                         SUB
  $83E1  8B 18                      BYTE_LOADR_imm1        +24
  $83E3  B8                         UDIV
  $83E4  8C C6 7A                   LOADR_imm2             $7AC6
  $83E7  BB                         ADD
  $83E8  B3                         PUSHL
  $83E9  D3                         BYTE_DEREF
  $83EA  D0                         INC
  $83EB  D4                         BYTE_POPSTORE
  $83EC  CF                         RETURN
 >$83ED  40                         LOADL_qimm   ; inline operand = 0
  $83EE  85 98                      STORE_near             $98
  $83F0  40                         LOADL_qimm   ; inline operand = 0
  $83F1  2B                         STORE_quick   ; inline operand = 11
  $83F2  8A 3A 73                   LOADL_imm2             $733A (prefecture_array)
  $83F5  2A                         STORE_quick   ; inline operand = 10
  $83F6  D6 48 84                   JUMP_abs               $8448
 >$83F9  0A                         LOADL_quick   ; inline operand = 10
  $83FA  8F 16                      BYTE_ADD_imm1          +22
  $83FC  B0                         DEREF
  $83FD  D8 3E 84                   JUMPF_abs              $843E
  $8400  0A                         LOADL_quick   ; inline operand = 10
  $8401  8F 16                      BYTE_ADD_imm1          +22
  $8403  B0                         DEREF
  $8404  73                         ADD_qimm   ; inline operand = 3
  $8405  D3                         BYTE_DEREF
  $8406  8B 12                      BYTE_LOADR_imm1        +18
  $8408  B5                         MULT
  $8409  8C 16 60                   LOADR_imm2             $6016
  $840C  BB                         ADD
  $840D  D3                         BYTE_DEREF
  $840E  8B 3F                      BYTE_LOADR_imm1        +63
  $8410  DA                         AND
  $8411  D7 3E 84                   JUMPT_abs              $843E
  $8414  0A                         LOADL_quick   ; inline operand = 10
  $8415  8F 16                      BYTE_ADD_imm1          +22
  $8417  B0                         DEREF
  $8418  D8 3E 84                   JUMPF_abs              $843E
  $841B  0A                         LOADL_quick   ; inline operand = 10
  $841C  8F 12                      BYTE_ADD_imm1          +18
  $841E  D3                         BYTE_DEREF
  $841F  8B 28                      BYTE_LOADR_imm1        +40
  $8421  C9                         UCMPGE
  $8422  D8 3E 84                   JUMPF_abs              $843E
  $8425  3A                         PUSH_quick   ; inline operand = 10
  $8426  E9 6F 83 02                CALL_abs_imm1          $836F (prefecture_officer_room) {bytecode}, $02
  $842A  D8 3E 84                   JUMPF_abs              $843E
  $842D  DE 9A FF                   LEAL_far               $FF9A
  $8430  B3                         PUSHL
  $8431  81 98                      LOADL_near             $98
  $8433  D2                         LSHIFT1
  $8434  B4                         POPR
  $8435  BB                         ADD
  $8436  B3                         PUSHL
  $8437  0A                         LOADL_quick   ; inline operand = 10
  $8438  B1                         POPSTORE
  $8439  81 98                      LOADL_near             $98
  $843B  D0                         INC
  $843C  85 98                      STORE_near             $98
 >$843E  0B                         LOADL_quick   ; inline operand = 11
  $843F  D0                         INC
  $8440  2B                         STORE_quick   ; inline operand = 11
  $8441  D1                         DEC
  $8442  0A                         LOADL_quick   ; inline operand = 10
  $8443  8F 18                      BYTE_ADD_imm1          +24
  $8445  2A                         STORE_quick   ; inline operand = 10
  $8446  8F E8                      BYTE_ADD_imm1          -24
 >$8448  0B                         LOADL_quick   ; inline operand = 11
  $8449  8B 31                      BYTE_LOADR_imm1        +49
  $844B  C6                         UCMPLT
  $844C  D7 F9 83                   JUMPT_abs              $83F9
  $844F  81 98                      LOADL_near             $98
  $8451  D8 77 84                   JUMPF_abs              $8477
  $8454  87 98                      PUSH_near              $98
  $8456  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $845A  85 98                      STORE_near             $98
  $845C  3D                         PUSH_quick   ; inline operand = 13
  $845D  DE 9A FF                   LEAL_far               $FF9A
  $8460  B3                         PUSHL
  $8461  81 98                      LOADL_near             $98
  $8463  D2                         LSHIFT1
  $8464  B4                         POPR
  $8465  BB                         ADD
  $8466  B0                         DEREF
  $8467  B3                         PUSHL
  $8468  E9 95 DB 04                CALL_abs_imm1          $DB95 (list_prepend_i0) {bytecode}, $04
  $846C  81 98                      LOADL_near             $98
  $846E  8C C6 7A                   LOADR_imm2             $7AC6
  $8471  BB                         ADD
  $8472  B3                         PUSHL
  $8473  D3                         BYTE_DEREF
  $8474  D0                         INC
  $8475  D4                         BYTE_POPSTORE
  $8476  CF                         RETURN
 >$8477  40                         LOADL_qimm   ; inline operand = 0
  $8478  85 98                      STORE_near             $98
  $847A  40                         LOADL_qimm   ; inline operand = 0
  $847B  2B                         STORE_quick   ; inline operand = 11
  $847C  8A 3A 73                   LOADL_imm2             $733A (prefecture_array)
  $847F  2A                         STORE_quick   ; inline operand = 10
  $8480  D6 C1 84                   JUMP_abs               $84C1
 >$8483  0A                         LOADL_quick   ; inline operand = 10
  $8484  8F 16                      BYTE_ADD_imm1          +22
  $8486  B0                         DEREF
  $8487  D8 B7 84                   JUMPF_abs              $84B7
  $848A  0A                         LOADL_quick   ; inline operand = 10
  $848B  8F 16                      BYTE_ADD_imm1          +22
  $848D  B0                         DEREF
  $848E  73                         ADD_qimm   ; inline operand = 3
  $848F  D3                         BYTE_DEREF
  $8490  8B 12                      BYTE_LOADR_imm1        +18
  $8492  B5                         MULT
  $8493  8C 16 60                   LOADR_imm2             $6016
  $8496  BB                         ADD
  $8497  D3                         BYTE_DEREF
  $8498  8B 3F                      BYTE_LOADR_imm1        +63
  $849A  DA                         AND
  $849B  D7 B7 84                   JUMPT_abs              $84B7
  $849E  3A                         PUSH_quick   ; inline operand = 10
  $849F  E9 6F 83 02                CALL_abs_imm1          $836F (prefecture_officer_room) {bytecode}, $02
  $84A3  D8 B7 84                   JUMPF_abs              $84B7
  $84A6  DE 9A FF                   LEAL_far               $FF9A
  $84A9  B3                         PUSHL
  $84AA  81 98                      LOADL_near             $98
  $84AC  D2                         LSHIFT1
  $84AD  B4                         POPR
  $84AE  BB                         ADD
  $84AF  B3                         PUSHL
  $84B0  0A                         LOADL_quick   ; inline operand = 10
  $84B1  B1                         POPSTORE
  $84B2  81 98                      LOADL_near             $98
  $84B4  D0                         INC
  $84B5  85 98                      STORE_near             $98
 >$84B7  0B                         LOADL_quick   ; inline operand = 11
  $84B8  D0                         INC
  $84B9  2B                         STORE_quick   ; inline operand = 11
  $84BA  D1                         DEC
  $84BB  0A                         LOADL_quick   ; inline operand = 10
  $84BC  8F 18                      BYTE_ADD_imm1          +24
  $84BE  2A                         STORE_quick   ; inline operand = 10
  $84BF  8F E8                      BYTE_ADD_imm1          -24
 >$84C1  0B                         LOADL_quick   ; inline operand = 11
  $84C2  8B 31                      BYTE_LOADR_imm1        +49
  $84C4  C6                         UCMPLT
  $84C5  D7 83 84                   JUMPT_abs              $8483
  $84C8  81 98                      LOADL_near             $98
  $84CA  D8 F0 84                   JUMPF_abs              $84F0
  $84CD  87 98                      PUSH_near              $98
  $84CF  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $84D3  85 98                      STORE_near             $98
  $84D5  3D                         PUSH_quick   ; inline operand = 13
  $84D6  DE 9A FF                   LEAL_far               $FF9A
  $84D9  B3                         PUSHL
  $84DA  81 98                      LOADL_near             $98
  $84DC  D2                         LSHIFT1
  $84DD  B4                         POPR
  $84DE  BB                         ADD
  $84DF  B0                         DEREF
  $84E0  B3                         PUSHL
  $84E1  E9 95 DB 04                CALL_abs_imm1          $DB95 (list_prepend_i0) {bytecode}, $04
  $84E5  81 98                      LOADL_near             $98
  $84E7  8C C6 7A                   LOADR_imm2             $7AC6
  $84EA  BB                         ADD
  $84EB  B3                         PUSHL
  $84EC  D3                         BYTE_DEREF
  $84ED  D0                         INC
  $84EE  D4                         BYTE_POPSTORE
  $84EF  CF                         RETURN
 >$84F0  3D                         PUSH_quick   ; inline operand = 13
  $84F1  3C                         PUSH_quick   ; inline operand = 12
  $84F2  E9 1C 85 04                CALL_abs_imm1          $851C (exile_officer_wander) {bytecode}, $04
  $84F6  CF                         RETURN

; ============================================================
; sub $84F7   (frame_off=+0, body @ $84FC)
; ============================================================
  $84FC  0F                         LOADL_quick   ; inline operand = 15
  $84FD  D8 0A 85                   JUMPF_abs              $850A
  $8500  3E                         PUSH_quick   ; inline operand = 14
  $8501  3D                         PUSH_quick   ; inline operand = 13
  $8502  3C                         PUSH_quick   ; inline operand = 12
  $8503  E9 48 DA 06                CALL_abs_imm1          $DA48 (list_relink_u0_i2) {bytecode}, $06
  $8507  D6 10 85                   JUMP_abs               $8510
 >$850A  3E                         PUSH_quick   ; inline operand = 14
  $850B  3D                         PUSH_quick   ; inline operand = 13
  $850C  E9 B9 DB 04                CALL_abs_imm1          $DBB9 (list_prepend_i2) {bytecode}, $04
 >$8510  0E                         LOADL_quick   ; inline operand = 14
  $8511  74                         ADD_qimm   ; inline operand = 4
  $8512  D3                         BYTE_DEREF
  $8513  8C F7 7A                   LOADR_imm2             $7AF7
  $8516  BB                         ADD
  $8517  B3                         PUSHL
  $8518  D3                         BYTE_DEREF
  $8519  D0                         INC
  $851A  D4                         BYTE_POPSTORE
  $851B  CF                         RETURN

; ============================================================
; sub $851C   (frame_off=-20, body @ $8521)
; ============================================================
  $8521  40                         LOADL_qimm   ; inline operand = 0
  $8522  27                         STORE_quick   ; inline operand = 7
  $8523  40                         LOADL_qimm   ; inline operand = 0
  $8524  2A                         STORE_quick   ; inline operand = 10
  $8525  0D                         LOADL_quick   ; inline operand = 13
  $8526  8F 11                      BYTE_ADD_imm1          +17
  $8528  D3                         BYTE_DEREF
  $8529  8C 80 00                   LOADR_imm2             $0080
  $852C  DA                         AND
  $852D  26                         STORE_quick   ; inline operand = 6
  $852E  06                         LOADL_quick   ; inline operand = 6
  $852F  D8 5C 85                   JUMPF_abs              $855C
  $8532  0D                         LOADL_quick   ; inline operand = 13
  $8533  8F 11                      BYTE_ADD_imm1          +17
  $8535  D3                         BYTE_DEREF
  $8536  8B 3F                      BYTE_LOADR_imm1        +63
  $8538  DA                         AND
  $8539  8B 20                      BYTE_LOADR_imm1        +32
  $853B  DA                         AND
  $853C  D7 5C 85                   JUMPT_abs              $855C
  $853F  0D                         LOADL_quick   ; inline operand = 13
  $8540  74                         ADD_qimm   ; inline operand = 4
  $8541  D3                         BYTE_DEREF
  $8542  8C C6 7A                   LOADR_imm2             $7AC6
  $8545  BB                         ADD
  $8546  B3                         PUSHL
  $8547  D3                         BYTE_DEREF
  $8548  D1                         DEC
  $8549  D4                         BYTE_POPSTORE
  $854A  0D                         LOADL_quick   ; inline operand = 13
  $854B  8F 10                      BYTE_ADD_imm1          +16
  $854D  D3                         BYTE_DEREF
  $854E  B3                         PUSHL
  $854F  0D                         LOADL_quick   ; inline operand = 13
  $8550  74                         ADD_qimm   ; inline operand = 4
  $8551  D3                         BYTE_DEREF
  $8552  D2                         LSHIFT1
  $8553  8C 28 7B                   LOADR_imm2             $7B28
  $8556  BB                         ADD
  $8557  B3                         PUSHL
  $8558  E9 75 E1 04                CALL_abs_imm1          $E175 (sub_word_saturating) {bytecode}, $04
 >$855C  0D                         LOADL_quick   ; inline operand = 13
  $855D  73                         ADD_qimm   ; inline operand = 3
  $855E  D3                         BYTE_DEREF
  $855F  8B 12                      BYTE_LOADR_imm1        +18
  $8561  B5                         MULT
  $8562  8C 16 60                   LOADR_imm2             $6016
  $8565  BB                         ADD
  $8566  D3                         BYTE_DEREF
  $8567  8B 3F                      BYTE_LOADR_imm1        +63
  $8569  DA                         AND
  $856A  D7 72 85                   JUMPT_abs              $8572
  $856D  8D 36                      BYTE_PUSH_imm1         +54
  $856F  D6 74 85                   JUMP_abs               $8574
 >$8572  8D 37                      BYTE_PUSH_imm1         +55
 >$8574  3D                         PUSH_quick   ; inline operand = 13
  $8575  E9 18 D2 04                CALL_abs_imm1          $D218 (set_officer_type) {bytecode}, $04
  $8579  DE EC FF                   LEAL_far               $FFEC
  $857C  B3                         PUSHL
  $857D  3C                         PUSH_quick   ; inline operand = 12
  $857E  8E 4F A0                   PUSH_imm2              $A04F
  $8581  8E F0 00                   PUSH_imm2              $00F0
  $8584  62                         PUSH_qimm   ; inline operand = 2
  $8585  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
  $8589  DE EC FF                   LEAL_far               $FFEC
  $858C  D6 AF 85                   JUMP_abs               $85AF
 >$858F  0B                         LOADL_quick   ; inline operand = 11
  $8590  D3                         BYTE_DEREF
  $8591  8B 18                      BYTE_LOADR_imm1        +24
  $8593  B5                         MULT
  $8594  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $8597  BB                         ADD
  $8598  28                         STORE_quick   ; inline operand = 8
  $8599  38                         PUSH_quick   ; inline operand = 8
  $859A  E9 E1 86 02                CALL_abs_imm1          $86E1 (prefecture_wanderer_count) {bytecode}, $02
  $859E  B3                         PUSHL
  $859F  89 23                      BYTE_LOADL_imm1        +35
  $85A1  B4                         POPR
  $85A2  BC                         SUB
  $85A3  29                         STORE_quick   ; inline operand = 9
  $85A4  1A                         LOADR_quick   ; inline operand = 10
  $85A5  C8                         UCMPGT
  $85A6  D8 AD 85                   JUMPF_abs              $85AD
  $85A9  08                         LOADL_quick   ; inline operand = 8
  $85AA  27                         STORE_quick   ; inline operand = 7
  $85AB  09                         LOADL_quick   ; inline operand = 9
  $85AC  2A                         STORE_quick   ; inline operand = 10
 >$85AD  0B                         LOADL_quick   ; inline operand = 11
  $85AE  D0                         INC
 >$85AF  2B                         STORE_quick   ; inline operand = 11
  $85B0  0B                         LOADL_quick   ; inline operand = 11
  $85B1  D3                         BYTE_DEREF
  $85B2  8C FF 00                   LOADR_imm2             $00FF
  $85B5  C1                         CMPNE
  $85B6  D7 8F 85                   JUMPT_abs              $858F
  $85B9  07                         LOADL_quick   ; inline operand = 7
 >$85BA  D8 C6 85                   JUMPF_abs              $85C6
  $85BD  36                         PUSH_quick   ; inline operand = 6
  $85BE  3D                         PUSH_quick   ; inline operand = 13
  $85BF  37                         PUSH_quick   ; inline operand = 7
  $85C0  3C                         PUSH_quick   ; inline operand = 12
  $85C1  E9 F7 84 08                CALL_abs_imm1          $84F7 (link_wanderer_to) {bytecode}, $08
  $85C5  CF                         RETURN
 >$85C6  8D 31                      BYTE_PUSH_imm1         +49
  $85C8  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $85CC  8B 18                      BYTE_LOADR_imm1        +24
  $85CE  B5                         MULT
  $85CF  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $85D2  BB                         ADD
  $85D3  27                         STORE_quick   ; inline operand = 7
  $85D4  37                         PUSH_quick   ; inline operand = 7
  $85D5  E9 E1 86 02                CALL_abs_imm1          $86E1 (prefecture_wanderer_count) {bytecode}, $02
  $85D9  B3                         PUSHL
  $85DA  89 23                      BYTE_LOADL_imm1        +35
  $85DC  B4                         POPR
  $85DD  BC                         SUB
  $85DE  50                         LOADR_qimm   ; inline operand = 0
  $85DF  C8                         UCMPGT
  $85E0  D6 BA 85                   JUMP_abs               $85BA

; ============================================================
; sub $85E4   (frame_off=-8, body @ $85E9)
; ============================================================
  $85E9  40                         LOADL_qimm   ; inline operand = 0
  $85EA  28                         STORE_quick   ; inline operand = 8
  $85EB  40                         LOADL_qimm   ; inline operand = 0
  $85EC  29                         STORE_quick   ; inline operand = 9
  $85ED  40                         LOADL_qimm   ; inline operand = 0
  $85EE  2B                         STORE_quick   ; inline operand = 11
 >$85EF  0B                         LOADL_quick   ; inline operand = 11
  $85F0  8C 38 72                   LOADR_imm2             $7238
  $85F3  BB                         ADD
  $85F4  D3                         BYTE_DEREF
  $85F5  8C FF 00                   LOADR_imm2             $00FF
  $85F8  C0                         CMPEQ
  $85F9  D7 1A 86                   JUMPT_abs              $861A
  $85FC  0B                         LOADL_quick   ; inline operand = 11
  $85FD  8C 38 72                   LOADR_imm2             $7238
  $8600  BB                         ADD
  $8601  D3                         BYTE_DEREF
  $8602  8B 12                      BYTE_LOADR_imm1        +18
  $8604  B5                         MULT
  $8605  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $8608  BB                         ADD
  $8609  2A                         STORE_quick   ; inline operand = 10
  $860A  0A                         LOADL_quick   ; inline operand = 10
  $860B  7E                         ADD_qimm   ; inline operand = 14
  $860C  B0                         DEREF
  $860D  B3                         PUSHL
  $860E  09                         LOADL_quick   ; inline operand = 9
  $860F  B4                         POPR
  $8610  C7                         UCMPLE
  $8611  D8 1A 86                   JUMPF_abs              $861A
  $8614  0A                         LOADL_quick   ; inline operand = 10
  $8615  7E                         ADD_qimm   ; inline operand = 14
  $8616  B0                         DEREF
  $8617  29                         STORE_quick   ; inline operand = 9
  $8618  0A                         LOADL_quick   ; inline operand = 10
  $8619  28                         STORE_quick   ; inline operand = 8
 >$861A  0B                         LOADL_quick   ; inline operand = 11
  $861B  D0                         INC
  $861C  2B                         STORE_quick   ; inline operand = 11
  $861D  0B                         LOADL_quick   ; inline operand = 11
  $861E  5B                         LOADR_qimm   ; inline operand = 11
  $861F  C6                         UCMPLT
  $8620  D7 EF 85                   JUMPT_abs              $85EF
  $8623  08                         LOADL_quick   ; inline operand = 8
  $8624  CF                         RETURN

; ============================================================
; sub $8625   (frame_off=-2, body @ $862A)
; ============================================================
 >$862A  6B                         PUSH_qimm   ; inline operand = 11
  $862B  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $862F  2B                         STORE_quick   ; inline operand = 11
  $8630  0B                         LOADL_quick   ; inline operand = 11
  $8631  8C 38 72                   LOADR_imm2             $7238
  $8634  BB                         ADD
  $8635  D3                         BYTE_DEREF
  $8636  8C FF 00                   LOADR_imm2             $00FF
  $8639  C0                         CMPEQ
  $863A  D7 2A 86                   JUMPT_abs              $862A
  $863D  0B                         LOADL_quick   ; inline operand = 11
  $863E  8C 38 72                   LOADR_imm2             $7238
  $8641  BB                         ADD
  $8642  D3                         BYTE_DEREF
  $8643  8B 12                      BYTE_LOADR_imm1        +18
  $8645  B5                         MULT
  $8646  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $8649  BB                         ADD
  $864A  CF                         RETURN

; ============================================================
; sub $864B   (frame_off=-8, body @ $8650)
; ============================================================
  $8650  0C                         LOADL_quick   ; inline operand = 12
  $8651  76                         ADD_qimm   ; inline operand = 6
  $8652  B0                         DEREF
  $8653  2B                         STORE_quick   ; inline operand = 11
  $8654  66                         PUSH_qimm   ; inline operand = 6
  $8655  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $8659  8F 1E                      BYTE_ADD_imm1          +30
  $865B  B3                         PUSHL
  $865C  DE FE FF                   LEAL_far               $FFFE
  $865F  B3                         PUSHL
  $8660  E9 75 E1 04                CALL_abs_imm1          $E175 (sub_word_saturating) {bytecode}, $04
  $8664  3C                         PUSH_quick   ; inline operand = 12
  $8665  E9 CE 86 02                CALL_abs_imm1          $86CE (prefecture_officer_count) {bytecode}, $02
  $8669  2A                         STORE_quick   ; inline operand = 10
  $866A  A5 F6 71                   BYTE_LOADL_abs         $71F6 (scenario)
  $866D  B3                         PUSHL
  $866E  66                         PUSH_qimm   ; inline operand = 6
  $866F  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $8673  7D                         ADD_qimm   ; inline operand = 13
  $8674  B4                         POPR
  $8675  BC                         SUB
  $8676  29                         STORE_quick   ; inline operand = 9
  $8677  39                         PUSH_quick   ; inline operand = 9
  $8678  62                         PUSH_qimm   ; inline operand = 2
  $8679  3A                         PUSH_quick   ; inline operand = 10
  $867A  E9 3F E1 06                CALL_abs_imm1          $E13F (muldiv) {bytecode}, $06
  $867E  28                         STORE_quick   ; inline operand = 8
  $867F  0B                         LOADL_quick   ; inline operand = 11
  $8680  18                         LOADR_quick   ; inline operand = 8
  $8681  C8                         UCMPGT
  $8682  CF                         RETURN

; ============================================================
; sub $8683   (frame_off=-8, body @ $8688)
; ============================================================
  $8688  0C                         LOADL_quick   ; inline operand = 12
  $8689  78                         ADD_qimm   ; inline operand = 8
  $868A  B0                         DEREF
  $868B  2B                         STORE_quick   ; inline operand = 11
  $868C  66                         PUSH_qimm   ; inline operand = 6
  $868D  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $8691  8F 1E                      BYTE_ADD_imm1          +30
  $8693  B3                         PUSHL
  $8694  DE FE FF                   LEAL_far               $FFFE
  $8697  B3                         PUSHL
  $8698  E9 75 E1 04                CALL_abs_imm1          $E175 (sub_word_saturating) {bytecode}, $04
  $869C  3C                         PUSH_quick   ; inline operand = 12
  $869D  E9 BA 86 02                CALL_abs_imm1          $86BA (prefecture_population) {bytecode}, $02
  $86A1  75                         ADD_qimm   ; inline operand = 5
  $86A2  2A                         STORE_quick   ; inline operand = 10
  $86A3  A5 F6 71                   BYTE_LOADL_abs         $71F6 (scenario)
  $86A6  B3                         PUSHL
  $86A7  66                         PUSH_qimm   ; inline operand = 6
  $86A8  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $86AC  7D                         ADD_qimm   ; inline operand = 13
  $86AD  B4                         POPR
  $86AE  BC                         SUB
  $86AF  29                         STORE_quick   ; inline operand = 9
  $86B0  0A                         LOADL_quick   ; inline operand = 10
  $86B1  55                         LOADR_qimm   ; inline operand = 5
  $86B2  B8                         UDIV
  $86B3  19                         LOADR_quick   ; inline operand = 9
  $86B4  B5                         MULT
  $86B5  28                         STORE_quick   ; inline operand = 8
  $86B6  0B                         LOADL_quick   ; inline operand = 11
  $86B7  18                         LOADR_quick   ; inline operand = 8
  $86B8  C8                         UCMPGT
  $86B9  CF                         RETURN

; ============================================================
; sub $86BA   (frame_off=+0, body @ $86BF)
; ============================================================
  $86BF  0C                         LOADL_quick   ; inline operand = 12
  $86C0  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $86C3  BC                         SUB
  $86C4  8B 18                      BYTE_LOADR_imm1        +24
  $86C6  B8                         UDIV
  $86C7  D2                         LSHIFT1
  $86C8  8C 28 7B                   LOADR_imm2             $7B28
  $86CB  BB                         ADD
  $86CC  B0                         DEREF
  $86CD  CF                         RETURN

; ============================================================
; sub $86CE   (frame_off=+0, body @ $86D3)
; ============================================================
  $86D3  0C                         LOADL_quick   ; inline operand = 12
  $86D4  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $86D7  BC                         SUB
  $86D8  8B 18                      BYTE_LOADR_imm1        +24
  $86DA  B8                         UDIV
  $86DB  8C C6 7A                   LOADR_imm2             $7AC6
  $86DE  BB                         ADD
  $86DF  D3                         BYTE_DEREF
  $86E0  CF                         RETURN

; ============================================================
; sub $86E1   (frame_off=+0, body @ $86E6)
; ============================================================
  $86E6  0C                         LOADL_quick   ; inline operand = 12
  $86E7  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $86EA  BC                         SUB
  $86EB  8B 18                      BYTE_LOADR_imm1        +24
  $86ED  B8                         UDIV
  $86EE  8C F7 7A                   LOADR_imm2             $7AF7
  $86F1  BB                         ADD
  $86F2  D3                         BYTE_DEREF
  $86F3  CF                         RETURN

; ============================================================
; sub $86F4   (frame_off=-2, body @ $86F9)
; ============================================================
  $86F9  0C                         LOADL_quick   ; inline operand = 12
  $86FA  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $86FD  BC                         SUB
  $86FE  8B 12                      BYTE_LOADR_imm1        +18
  $8700  B8                         UDIV
  $8701  2B                         STORE_quick   ; inline operand = 11
  $8702  0B                         LOADL_quick   ; inline operand = 11
  $8703  8C 8A 7B                   LOADR_imm2             $7B8A
  $8706  BB                         ADD
  $8707  B3                         PUSHL
  $8708  0E                         LOADL_quick   ; inline operand = 14
  $8709  D4                         BYTE_POPSTORE
  $870A  0C                         LOADL_quick   ; inline operand = 12
  $870B  8F 10                      BYTE_ADD_imm1          +16
  $870D  D3                         BYTE_DEREF
  $870E  B3                         PUSHL
  $870F  0D                         LOADL_quick   ; inline operand = 13
  $8710  D2                         LSHIFT1
  $8711  8C 28 7B                   LOADR_imm2             $7B28
  $8714  BB                         ADD
  $8715  B3                         PUSHL
  $8716  E9 75 E1 04                CALL_abs_imm1          $E175 (sub_word_saturating) {bytecode}, $04
  $871A  8E AC 0D                   PUSH_imm2              $0DAC
  $871D  0C                         LOADL_quick   ; inline operand = 12
  $871E  8F 10                      BYTE_ADD_imm1          +16
  $8720  D3                         BYTE_DEREF
  $8721  B3                         PUSHL
  $8722  0E                         LOADL_quick   ; inline operand = 14
  $8723  D2                         LSHIFT1
  $8724  8C 28 7B                   LOADR_imm2             $7B28
  $8727  BB                         ADD
  $8728  B3                         PUSHL
  $8729  E9 63 E1 06                CALL_abs_imm1          $E163 (add_word_clamped) {bytecode}, $06
  $872D  0D                         LOADL_quick   ; inline operand = 13
  $872E  8C C6 7A                   LOADR_imm2             $7AC6
  $8731  BB                         ADD
  $8732  B3                         PUSHL
  $8733  D3                         BYTE_DEREF
  $8734  D1                         DEC
  $8735  D4                         BYTE_POPSTORE
  $8736  0E                         LOADL_quick   ; inline operand = 14
  $8737  8C C6 7A                   LOADR_imm2             $7AC6
  $873A  BB                         ADD
  $873B  B3                         PUSHL
  $873C  D3                         BYTE_DEREF
  $873D  D0                         INC
  $873E  D4                         BYTE_POPSTORE
  $873F  3C                         PUSH_quick   ; inline operand = 12
  $8740  0E                         LOADL_quick   ; inline operand = 14
  $8741  8B 18                      BYTE_LOADR_imm1        +24
  $8743  B5                         MULT
  $8744  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $8747  BB                         ADD
  $8748  B3                         PUSHL
  $8749  0D                         LOADL_quick   ; inline operand = 13
  $874A  8B 18                      BYTE_LOADR_imm1        +24
  $874C  B5                         MULT
  $874D  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $8750  BB                         ADD
  $8751  B3                         PUSHL
  $8752  E9 A6 D9 06                CALL_abs_imm1          $D9A6 (list_relink_u0_i0) {bytecode}, $06
  $8756  CF                         RETURN

; ============================================================
; sub $8757   (frame_off=-2, body @ $875C)
; ============================================================
  $875C  0C                         LOADL_quick   ; inline operand = 12
  $875D  8F 11                      BYTE_ADD_imm1          +17
  $875F  D3                         BYTE_DEREF
  $8760  8B 3F                      BYTE_LOADR_imm1        +63
  $8762  DA                         AND
  $8763  8B 21                      BYTE_LOADR_imm1        +33
  $8765  C0                         CMPEQ
  $8766  D8 6A 87                   JUMPF_abs              $876A
  $8769  CF                         RETURN
 >$876A  0C                         LOADL_quick   ; inline operand = 12
  $876B  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $876E  BC                         SUB
  $876F  8B 12                      BYTE_LOADR_imm1        +18
  $8771  B8                         UDIV
  $8772  2B                         STORE_quick   ; inline operand = 11
  $8773  0B                         LOADL_quick   ; inline operand = 11
  $8774  8C 8A 7B                   LOADR_imm2             $7B8A
  $8777  BB                         ADD
  $8778  B3                         PUSHL
  $8779  0E                         LOADL_quick   ; inline operand = 14
  $877A  D4                         BYTE_POPSTORE
  $877B  0D                         LOADL_quick   ; inline operand = 13
  $877C  8C F7 7A                   LOADR_imm2             $7AF7
  $877F  BB                         ADD
  $8780  B3                         PUSHL
  $8781  D3                         BYTE_DEREF
  $8782  D1                         DEC
  $8783  D4                         BYTE_POPSTORE
  $8784  0E                         LOADL_quick   ; inline operand = 14
  $8785  8C F7 7A                   LOADR_imm2             $7AF7
  $8788  BB                         ADD
  $8789  B3                         PUSHL
  $878A  D3                         BYTE_DEREF
  $878B  D0                         INC
  $878C  D4                         BYTE_POPSTORE
  $878D  3C                         PUSH_quick   ; inline operand = 12
  $878E  0E                         LOADL_quick   ; inline operand = 14
  $878F  8B 18                      BYTE_LOADR_imm1        +24
  $8791  B5                         MULT
  $8792  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $8795  BB                         ADD
  $8796  B3                         PUSHL
  $8797  0D                         LOADL_quick   ; inline operand = 13
  $8798  8B 18                      BYTE_LOADR_imm1        +24
  $879A  B5                         MULT
  $879B  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $879E  BB                         ADD
  $879F  B3                         PUSHL
  $87A0  E9 DA D9 06                CALL_abs_imm1          $D9DA (list_relink_u2_i2) {bytecode}, $06
  $87A4  CF                         RETURN

; ============================================================
; sub $87A5   (frame_off=-6, body @ $87AA)
; ============================================================
  $87AA  60                         PUSH_qimm   ; inline operand = 0
  $87AB  8D 31                      BYTE_PUSH_imm1         +49
  $87AD  8E C6 7A                   PUSH_imm2              $7AC6
  $87B0  E9 5C DD 06                CALL_abs_imm1          $DD5C {native}, $06
  $87B4  60                         PUSH_qimm   ; inline operand = 0
  $87B5  8D 31                      BYTE_PUSH_imm1         +49
  $87B7  8E F7 7A                   PUSH_imm2              $7AF7
  $87BA  E9 5C DD 06                CALL_abs_imm1          $DD5C {native}, $06
  $87BE  60                         PUSH_qimm   ; inline operand = 0
  $87BF  8D 62                      BYTE_PUSH_imm1         +98
  $87C1  8E 28 7B                   PUSH_imm2              $7B28
  $87C4  E9 5C DD 06                CALL_abs_imm1          $DD5C {native}, $06
  $87C8  8E FF 00                   PUSH_imm2              $00FF
  $87CB  8E FF 00                   PUSH_imm2              $00FF
  $87CE  8E 8A 7B                   PUSH_imm2              $7B8A
  $87D1  E9 5C DD 06                CALL_abs_imm1          $DD5C {native}, $06
  $87D5  8A 05 60                   LOADL_imm2             $6005 (char_array)
  $87D8  2A                         STORE_quick   ; inline operand = 10
  $87D9  40                         LOADL_qimm   ; inline operand = 0
  $87DA  2B                         STORE_quick   ; inline operand = 11
 >$87DB  0A                         LOADL_quick   ; inline operand = 10
  $87DC  8F 11                      BYTE_ADD_imm1          +17
  $87DE  D3                         BYTE_DEREF
  $87DF  8C 80 00                   LOADR_imm2             $0080
  $87E2  DA                         AND
  $87E3  D8 58 88                   JUMPF_abs              $8858
  $87E6  0B                         LOADL_quick   ; inline operand = 11
  $87E7  8C 8A 7B                   LOADR_imm2             $7B8A
  $87EA  BB                         ADD
  $87EB  B3                         PUSHL
  $87EC  0A                         LOADL_quick   ; inline operand = 10
  $87ED  74                         ADD_qimm   ; inline operand = 4
  $87EE  D3                         BYTE_DEREF
  $87EF  D4                         BYTE_POPSTORE
  $87F0  29                         STORE_quick   ; inline operand = 9
  $87F1  0A                         LOADL_quick   ; inline operand = 10
  $87F2  8F 11                      BYTE_ADD_imm1          +17
  $87F4  D3                         BYTE_DEREF
  $87F5  8C A0 00                   LOADR_imm2             $00A0
  $87F8  DA                         AND
  $87F9  8C A0 00                   LOADR_imm2             $00A0
  $87FC  C0                         CMPEQ
  $87FD  D8 0C 88                   JUMPF_abs              $880C
  $8800  09                         LOADL_quick   ; inline operand = 9
  $8801  8C F7 7A                   LOADR_imm2             $7AF7
  $8804  BB                         ADD
  $8805  B3                         PUSHL
  $8806  D3                         BYTE_DEREF
  $8807  D0                         INC
  $8808  D4                         BYTE_POPSTORE
  $8809  D6 58 88                   JUMP_abs               $8858
 >$880C  0A                         LOADL_quick   ; inline operand = 10
  $880D  8F 11                      BYTE_ADD_imm1          +17
  $880F  D3                         BYTE_DEREF
  $8810  8C 80 00                   LOADR_imm2             $0080
  $8813  DA                         AND
  $8814  D8 58 88                   JUMPF_abs              $8858
  $8817  0A                         LOADL_quick   ; inline operand = 10
  $8818  8F 11                      BYTE_ADD_imm1          +17
  $881A  D3                         BYTE_DEREF
  $881B  8C A0 00                   LOADR_imm2             $00A0
  $881E  DA                         AND
  $881F  8C A0 00                   LOADR_imm2             $00A0
  $8822  C0                         CMPEQ
  $8823  D7 58 88                   JUMPT_abs              $8858
  $8826  3A                         PUSH_quick   ; inline operand = 10
  $8827  E9 6D D7 02                CALL_abs_imm1          $D76D (is_recruitable) {bytecode}, $02
  $882B  D8 3F 88                   JUMPF_abs              $883F
  $882E  0A                         LOADL_quick   ; inline operand = 10
  $882F  73                         ADD_qimm   ; inline operand = 3
  $8830  D3                         BYTE_DEREF
  $8831  8B 12                      BYTE_LOADR_imm1        +18
  $8833  B5                         MULT
  $8834  8C 16 60                   LOADR_imm2             $6016
  $8837  BB                         ADD
  $8838  D3                         BYTE_DEREF
  $8839  8B 3F                      BYTE_LOADR_imm1        +63
  $883B  DA                         AND
  $883C  D7 58 88                   JUMPT_abs              $8858
 >$883F  09                         LOADL_quick   ; inline operand = 9
  $8840  8C C6 7A                   LOADR_imm2             $7AC6
  $8843  BB                         ADD
  $8844  B3                         PUSHL
  $8845  D3                         BYTE_DEREF
  $8846  D0                         INC
  $8847  D4                         BYTE_POPSTORE
  $8848  0A                         LOADL_quick   ; inline operand = 10
  $8849  8F 10                      BYTE_ADD_imm1          +16
  $884B  D3                         BYTE_DEREF
  $884C  B3                         PUSHL
  $884D  09                         LOADL_quick   ; inline operand = 9
  $884E  D2                         LSHIFT1
  $884F  8C 28 7B                   LOADR_imm2             $7B28
  $8852  BB                         ADD
  $8853  B4                         POPR
  $8854  B3                         PUSHL
  $8855  B0                         DEREF
  $8856  BB                         ADD
  $8857  B1                         POPSTORE
 >$8858  0A                         LOADL_quick   ; inline operand = 10
  $8859  8F 12                      BYTE_ADD_imm1          +18
  $885B  2A                         STORE_quick   ; inline operand = 10
  $885C  0B                         LOADL_quick   ; inline operand = 11
  $885D  D0                         INC
  $885E  2B                         STORE_quick   ; inline operand = 11
  $885F  0B                         LOADL_quick   ; inline operand = 11
  $8860  8C FF 00                   LOADR_imm2             $00FF
  $8863  C6                         UCMPLT
  $8864  D7 DB 87                   JUMPT_abs              $87DB
  $8867  CF                         RETURN

; ============================================================
; sub $8868   (frame_off=-16, body @ $886D)
; ============================================================
  $886D  0C                         LOADL_quick   ; inline operand = 12
  $886E  7F                         ADD_qimm   ; inline operand = 15
  $886F  2B                         STORE_quick   ; inline operand = 11
  $8870  0C                         LOADL_quick   ; inline operand = 12
  $8871  8F 16                      BYTE_ADD_imm1          +22
  $8873  B0                         DEREF
  $8874  D7 78 88                   JUMPT_abs              $8878
  $8877  CF                         RETURN
 >$8878  8E C8 00                   PUSH_imm2              $00C8
  $887B  8D 64                      BYTE_PUSH_imm1         +100
  $887D  61                         PUSH_qimm   ; inline operand = 1
  $887E  0C                         LOADL_quick   ; inline operand = 12
  $887F  8F 16                      BYTE_ADD_imm1          +22
  $8881  B0                         DEREF
  $8882  B3                         PUSHL
  $8883  E9 5E D1 04                CALL_abs_imm1          $D15E (get_char_stat) {bytecode}, $04
  $8887  B3                         PUSHL
  $8888  8A C8 00                   LOADL_imm2             $00C8
  $888B  B4                         POPR
  $888C  BC                         SUB
  $888D  B3                         PUSHL
  $888E  E9 3F E1 06                CALL_abs_imm1          $E13F (muldiv) {bytecode}, $06
  $8892  2A                         STORE_quick   ; inline operand = 10
  $8893  8D 4B                      BYTE_PUSH_imm1         +75
  $8895  8D 64                      BYTE_PUSH_imm1         +100
  $8897  0B                         LOADL_quick   ; inline operand = 11
  $8898  73                         ADD_qimm   ; inline operand = 3
  $8899  D3                         BYTE_DEREF
  $889A  B3                         PUSHL
  $889B  E9 3F E1 06                CALL_abs_imm1          $E13F (muldiv) {bytecode}, $06
  $889F  29                         STORE_quick   ; inline operand = 9
  $88A0  3C                         PUSH_quick   ; inline operand = 12
  $88A1  E9 81 D0 02                CALL_abs_imm1          $D081 (sub_matches_player) {bytecode}, $02
  $88A5  D8 C0 88                   JUMPF_abs              $88C0
  $88A8  A5 F9 71                   BYTE_LOADL_abs         $71F9 (difficulty)
  $88AB  53                         LOADR_qimm   ; inline operand = 3
  $88AC  B5                         MULT
  $88AD  B3                         PUSHL
  $88AE  89 26                      BYTE_LOADL_imm1        +38
  $88B0  B4                         POPR
  $88B1  BC                         SUB
  $88B2  25                         STORE_quick   ; inline operand = 5
  $88B3  A5 F9 71                   BYTE_LOADL_abs         $71F9 (difficulty)
  $88B6  55                         LOADR_qimm   ; inline operand = 5
  $88B7  B5                         MULT
  $88B8  B3                         PUSHL
  $88B9  89 46                      BYTE_LOADL_imm1        +70
  $88BB  B4                         POPR
  $88BC  BC                         SUB
  $88BD  D6 CB 88                   JUMP_abs               $88CB
 >$88C0  A5 F9 71                   BYTE_LOADL_abs         $71F9 (difficulty)
  $88C3  8F 22                      BYTE_ADD_imm1          +34
  $88C5  25                         STORE_quick   ; inline operand = 5
  $88C6  A5 F9 71                   BYTE_LOADL_abs         $71F9 (difficulty)
  $88C9  8F 40                      BYTE_ADD_imm1          +64
 >$88CB  24                         STORE_quick   ; inline operand = 4
  $88CC  0B                         LOADL_quick   ; inline operand = 11
  $88CD  72                         ADD_qimm   ; inline operand = 2
  $88CE  D3                         BYTE_DEREF
  $88CF  D0                         INC
  $88D0  15                         LOADR_quick   ; inline operand = 5
  $88D1  B5                         MULT
  $88D2  28                         STORE_quick   ; inline operand = 8
  $88D3  0B                         LOADL_quick   ; inline operand = 11
  $88D4  D0                         INC
  $88D5  D3                         BYTE_DEREF
  $88D6  D0                         INC
  $88D7  14                         LOADR_quick   ; inline operand = 4
  $88D8  B5                         MULT
  $88D9  27                         STORE_quick   ; inline operand = 7
  $88DA  8D 64                      BYTE_PUSH_imm1         +100
  $88DC  39                         PUSH_quick   ; inline operand = 9
  $88DD  38                         PUSH_quick   ; inline operand = 8
  $88DE  E9 3F E1 06                CALL_abs_imm1          $E13F (muldiv) {bytecode}, $06
  $88E2  26                         STORE_quick   ; inline operand = 6
  $88E3  8E 0F 27                   PUSH_imm2              $270F
  $88E6  8D 64                      BYTE_PUSH_imm1         +100
  $88E8  3A                         PUSH_quick   ; inline operand = 10
  $88E9  36                         PUSH_quick   ; inline operand = 6
  $88EA  E9 3F E1 06                CALL_abs_imm1          $E13F (muldiv) {bytecode}, $06
  $88EE  B3                         PUSHL
  $88EF  0C                         LOADL_quick   ; inline operand = 12
  $88F0  76                         ADD_qimm   ; inline operand = 6
  $88F1  B3                         PUSHL
  $88F2  E9 63 E1 06                CALL_abs_imm1          $E163 (add_word_clamped) {bytecode}, $06
  $88F6  8D 64                      BYTE_PUSH_imm1         +100
  $88F8  39                         PUSH_quick   ; inline operand = 9
  $88F9  37                         PUSH_quick   ; inline operand = 7
  $88FA  E9 3F E1 06                CALL_abs_imm1          $E13F (muldiv) {bytecode}, $06
  $88FE  26                         STORE_quick   ; inline operand = 6
  $88FF  8E 0F 27                   PUSH_imm2              $270F
  $8902  8D 64                      BYTE_PUSH_imm1         +100
  $8904  3A                         PUSH_quick   ; inline operand = 10
  $8905  36                         PUSH_quick   ; inline operand = 6
  $8906  E9 3F E1 06                CALL_abs_imm1          $E13F (muldiv) {bytecode}, $06
  $890A  B3                         PUSHL
  $890B  0C                         LOADL_quick   ; inline operand = 12
  $890C  78                         ADD_qimm   ; inline operand = 8
  $890D  B3                         PUSHL
  $890E  E9 63 E1 06                CALL_abs_imm1          $E163 (add_word_clamped) {bytecode}, $06
  $8912  CF                         RETURN

; ============================================================
; sub $8913   (frame_off=+0, body @ $8918)
; ============================================================
  $8918  0C                         LOADL_quick   ; inline operand = 12
  $8919  8F 16                      BYTE_ADD_imm1          +22
  $891B  B0                         DEREF
  $891C  D8 2E 89                   JUMPF_abs              $892E
  $891F  0C                         LOADL_quick   ; inline operand = 12
  $8920  8F 12                      BYTE_ADD_imm1          +18
  $8922  D3                         BYTE_DEREF
  $8923  8B 28                      BYTE_LOADR_imm1        +40
  $8925  C9                         UCMPGE
  $8926  D8 2E 89                   JUMPF_abs              $892E
  $8929  3C                         PUSH_quick   ; inline operand = 12
  $892A  E9 68 88 02                CALL_abs_imm1          $8868 (collect_taxes) {bytecode}, $02
 >$892E  CF                         RETURN

; ============================================================
; sub $892F   (frame_off=-4, body @ $8934)
; ============================================================
  $8934  0C                         LOADL_quick   ; inline operand = 12
  $8935  7F                         ADD_qimm   ; inline operand = 15
  $8936  2B                         STORE_quick   ; inline operand = 11
  $8937  0C                         LOADL_quick   ; inline operand = 12
  $8938  8F 16                      BYTE_ADD_imm1          +22
  $893A  B0                         DEREF
  $893B  D8 48 89                   JUMPF_abs              $8948
  $893E  0C                         LOADL_quick   ; inline operand = 12
  $893F  8F 12                      BYTE_ADD_imm1          +18
  $8941  D3                         BYTE_DEREF
  $8942  8B 28                      BYTE_LOADR_imm1        +40
  $8944  C9                         UCMPGE
  $8945  D7 4C 89                   JUMPT_abs              $894C
 >$8948  40                         LOADL_qimm   ; inline operand = 0
  $8949  D6 4D 89                   JUMP_abs               $894D
 >$894C  41                         LOADL_qimm   ; inline operand = 1
 >$894D  2A                         STORE_quick   ; inline operand = 10
  $894E  65                         PUSH_qimm   ; inline operand = 5
  $894F  3B                         PUSH_quick   ; inline operand = 11
  $8950  E9 5A E2 04                CALL_abs_imm1          $E25A (subtract_pct_byte) {bytecode}, $04
  $8954  0B                         LOADL_quick   ; inline operand = 11
  $8955  D0                         INC
  $8956  2B                         STORE_quick   ; inline operand = 11
  $8957  8D 64                      BYTE_PUSH_imm1         +100
  $8959  63                         PUSH_qimm   ; inline operand = 3
  $895A  0B                         LOADL_quick   ; inline operand = 11
  $895B  D3                         BYTE_DEREF
  $895C  8F 14                      BYTE_ADD_imm1          +20
  $895E  B3                         PUSHL
  $895F  E9 3F E1 06                CALL_abs_imm1          $E13F (muldiv) {bytecode}, $06
  $8963  B3                         PUSHL
  $8964  3B                         PUSH_quick   ; inline operand = 11
  $8965  E9 42 E2 04                CALL_abs_imm1          $E242 (sub_byte_saturating) {bytecode}, $04
  $8969  0B                         LOADL_quick   ; inline operand = 11
  $896A  D0                         INC
  $896B  2B                         STORE_quick   ; inline operand = 11
  $896C  8D 64                      BYTE_PUSH_imm1         +100
  $896E  63                         PUSH_qimm   ; inline operand = 3
  $896F  0B                         LOADL_quick   ; inline operand = 11
  $8970  D3                         BYTE_DEREF
  $8971  8F 14                      BYTE_ADD_imm1          +20
  $8973  B3                         PUSHL
  $8974  E9 3F E1 06                CALL_abs_imm1          $E13F (muldiv) {bytecode}, $06
  $8978  B3                         PUSHL
  $8979  3B                         PUSH_quick   ; inline operand = 11
  $897A  E9 42 E2 04                CALL_abs_imm1          $E242 (sub_byte_saturating) {bytecode}, $04
  $897E  0B                         LOADL_quick   ; inline operand = 11
  $897F  D0                         INC
  $8980  2B                         STORE_quick   ; inline operand = 11
  $8981  0C                         LOADL_quick   ; inline operand = 12
  $8982  8F 16                      BYTE_ADD_imm1          +22
  $8984  B0                         DEREF
  $8985  D8 C8 89                   JUMPF_abs              $89C8
  $8988  64                         PUSH_qimm   ; inline operand = 4
  $8989  3B                         PUSH_quick   ; inline operand = 11
  $898A  E9 5A E2 04                CALL_abs_imm1          $E25A (subtract_pct_byte) {bytecode}, $04
  $898E  65                         PUSH_qimm   ; inline operand = 5
  $898F  0C                         LOADL_quick   ; inline operand = 12
  $8990  8F 13                      BYTE_ADD_imm1          +19
  $8992  B3                         PUSHL
  $8993  E9 5A E2 04                CALL_abs_imm1          $E25A (subtract_pct_byte) {bytecode}, $04
  $8997  65                         PUSH_qimm   ; inline operand = 5
  $8998  0C                         LOADL_quick   ; inline operand = 12
  $8999  8F 14                      BYTE_ADD_imm1          +20
  $899B  B3                         PUSHL
  $899C  E9 5A E2 04                CALL_abs_imm1          $E25A (subtract_pct_byte) {bytecode}, $04
  $89A0  0A                         LOADL_quick   ; inline operand = 10
  $89A1  D8 C8 89                   JUMPF_abs              $89C8
  $89A4  0C                         LOADL_quick   ; inline operand = 12
  $89A5  8F 16                      BYTE_ADD_imm1          +22
  $89A7  B0                         DEREF
  $89A8  D8 B5 89                   JUMPF_abs              $89B5
  $89AB  0C                         LOADL_quick   ; inline operand = 12
  $89AC  8F 12                      BYTE_ADD_imm1          +18
  $89AE  D3                         BYTE_DEREF
  $89AF  8B 28                      BYTE_LOADR_imm1        +40
  $89B1  C9                         UCMPGE
  $89B2  D7 C8 89                   JUMPT_abs              $89C8
 >$89B5  6C                         PUSH_qimm   ; inline operand = 12
  $89B6  0C                         LOADL_quick   ; inline operand = 12
  $89B7  8F 16                      BYTE_ADD_imm1          +22
  $89B9  B0                         DEREF
  $89BA  73                         ADD_qimm   ; inline operand = 3
  $89BB  D3                         BYTE_DEREF
  $89BC  8B 12                      BYTE_LOADR_imm1        +18
  $89BE  B5                         MULT
  $89BF  8C 13 60                   LOADR_imm2             $6013 (char0_popularity)
  $89C2  BB                         ADD
  $89C3  B3                         PUSHL
  $89C4  E9 75 E1 04                CALL_abs_imm1          $E175 (sub_word_saturating) {bytecode}, $04
 >$89C8  CF                         RETURN

; ============================================================
; sub $89C9   (frame_off=-8, body @ $89CE)
; ============================================================
  $89CE  AC 06 9A                   CALL_abs               $9A06 (check_time_limit) {bytecode}
  $89D1  A5 FA 71                   BYTE_LOADL_abs         $71FA (pending_event)
  $89D4  53                         LOADR_qimm   ; inline operand = 3
  $89D5  C0                         CMPEQ
  $89D6  D8 DA 89                   JUMPF_abs              $89DA
  $89D9  CF                         RETURN
 >$89DA  AC CA 9A                   CALL_abs               $9ACA (check_imperial_edict) {bytecode}
  $89DD  AC 5C 9B                   CALL_abs               $9B5C (popularity_rank_event) {bytecode}
  $89E0  40                         LOADL_qimm   ; inline operand = 0
  $89E1  29                         STORE_quick   ; inline operand = 9
  $89E2  40                         LOADL_qimm   ; inline operand = 0
  $89E3  D6 0C 8A                   JUMP_abs               $8A0C
 >$89E6  0A                         LOADL_quick   ; inline operand = 10
  $89E7  8C 38 72                   LOADR_imm2             $7238
  $89EA  BB                         ADD
  $89EB  D3                         BYTE_DEREF
  $89EC  8C FF 00                   LOADR_imm2             $00FF
  $89EF  C1                         CMPNE
  $89F0  D8 0A 8A                   JUMPF_abs              $8A0A
  $89F3  0A                         LOADL_quick   ; inline operand = 10
  $89F4  8C 38 72                   LOADR_imm2             $7238
  $89F7  BB                         ADD
  $89F8  D3                         BYTE_DEREF
  $89F9  8B 12                      BYTE_LOADR_imm1        +18
  $89FB  B5                         MULT
  $89FC  8C 13 60                   LOADR_imm2             $6013 (char0_popularity)
  $89FF  BB                         ADD
  $8A00  B0                         DEREF
  $8A01  28                         STORE_quick   ; inline operand = 8
  $8A02  09                         LOADL_quick   ; inline operand = 9
  $8A03  18                         LOADR_quick   ; inline operand = 8
  $8A04  C6                         UCMPLT
  $8A05  D8 0A 8A                   JUMPF_abs              $8A0A
  $8A08  08                         LOADL_quick   ; inline operand = 8
  $8A09  29                         STORE_quick   ; inline operand = 9
 >$8A0A  0A                         LOADL_quick   ; inline operand = 10
  $8A0B  D0                         INC
 >$8A0C  2A                         STORE_quick   ; inline operand = 10
  $8A0D  AC 3D 83                   CALL_abs               $833D (count_active_lords) {bytecode}
  $8A10  B3                         PUSHL
  $8A11  0A                         LOADL_quick   ; inline operand = 10
  $8A12  B4                         POPR
  $8A13  C6                         UCMPLT
  $8A14  D7 E6 89                   JUMPT_abs              $89E6
  $8A17  89 14                      BYTE_LOADL_imm1        +20
  $8A19  CD                         SWAP
  $8A1A  09                         LOADL_quick   ; inline operand = 9
  $8A1B  B8                         UDIV
  $8A1C  29                         STORE_quick   ; inline operand = 9
  $8A1D  8A 05 60                   LOADL_imm2             $6005 (char_array)
  $8A20  2B                         STORE_quick   ; inline operand = 11
  $8A21  8A FF 00                   LOADL_imm2             $00FF
  $8A24  2A                         STORE_quick   ; inline operand = 10
 >$8A25  3B                         PUSH_quick   ; inline operand = 11
  $8A26  E9 93 9F 02                CALL_abs_imm1          $9F93 (prisoner_release_check) {bytecode}, $02
  $8A2A  39                         PUSH_quick   ; inline operand = 9
  $8A2B  3B                         PUSH_quick   ; inline operand = 11
  $8A2C  E9 AC A1 04                CALL_abs_imm1          $A1AC (process_prisoner) {native}, $04
  $8A30  0B                         LOADL_quick   ; inline operand = 11
  $8A31  8F 12                      BYTE_ADD_imm1          +18
  $8A33  2B                         STORE_quick   ; inline operand = 11
  $8A34  0A                         LOADL_quick   ; inline operand = 10
  $8A35  D1                         DEC
  $8A36  2A                         STORE_quick   ; inline operand = 10
  $8A37  0A                         LOADL_quick   ; inline operand = 10
  $8A38  D7 25 8A                   JUMPT_abs              $8A25
  $8A3B  CF                         RETURN

; ============================================================
; sub $8A3C   (frame_off=-10, body @ $8A41)
; ============================================================
  $8A41  0C                         LOADL_quick   ; inline operand = 12
  $8A42  8F 11                      BYTE_ADD_imm1          +17
  $8A44  D3                         BYTE_DEREF
  $8A45  8C BF 00                   LOADR_imm2             $00BF
  $8A48  DA                         AND
  $8A49  A2 F6 FF                   BYTE_STORE_far         $FFF6
  $8A4C  A0 F6 FF                   BYTE_LOADL_far         $FFF6
  $8A4F  8C 81 00                   LOADR_imm2             $0081
  $8A52  C0                         CMPEQ
  $8A53  D7 74 8A                   JUMPT_abs              $8A74
  $8A56  A0 F6 FF                   BYTE_LOADL_far         $FFF6
  $8A59  8C 82 00                   LOADR_imm2             $0082
  $8A5C  C0                         CMPEQ
  $8A5D  D7 74 8A                   JUMPT_abs              $8A74
  $8A60  A0 F6 FF                   BYTE_LOADL_far         $FFF6
  $8A63  8C 84 00                   LOADR_imm2             $0084
  $8A66  C0                         CMPEQ
  $8A67  D7 74 8A                   JUMPT_abs              $8A74
  $8A6A  A0 F6 FF                   BYTE_LOADL_far         $FFF6
  $8A6D  8C 85 00                   LOADR_imm2             $0085
  $8A70  C0                         CMPEQ
  $8A71  D8 13 8B                   JUMPF_abs              $8B13
 >$8A74  0C                         LOADL_quick   ; inline operand = 12
  $8A75  74                         ADD_qimm   ; inline operand = 4
  $8A76  D3                         BYTE_DEREF
  $8A77  8B 18                      BYTE_LOADR_imm1        +24
  $8A79  B5                         MULT
  $8A7A  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $8A7D  BB                         ADD
  $8A7E  28                         STORE_quick   ; inline operand = 8
  $8A7F  38                         PUSH_quick   ; inline operand = 8
  $8A80  E9 66 D0 02                CALL_abs_imm1          $D066 (sub_is_type3) {bytecode}, $02
  $8A84  D7 9F 8A                   JUMPT_abs              $8A9F
  $8A87  0C                         LOADL_quick   ; inline operand = 12
  $8A88  8F 11                      BYTE_ADD_imm1          +17
  $8A8A  D3                         BYTE_DEREF
  $8A8B  8B 3F                      BYTE_LOADR_imm1        +63
  $8A8D  DA                         AND
  $8A8E  51                         LOADR_qimm   ; inline operand = 1
  $8A8F  C0                         CMPEQ
  $8A90  D7 9F 8A                   JUMPT_abs              $8A9F
  $8A93  0C                         LOADL_quick   ; inline operand = 12
  $8A94  8F 11                      BYTE_ADD_imm1          +17
  $8A96  D3                         BYTE_DEREF
  $8A97  8B 3F                      BYTE_LOADR_imm1        +63
  $8A99  DA                         AND
  $8A9A  54                         LOADR_qimm   ; inline operand = 4
  $8A9B  C0                         CMPEQ
  $8A9C  D8 CB 8A                   JUMPF_abs              $8ACB
 >$8A9F  0C                         LOADL_quick   ; inline operand = 12
  $8AA0  73                         ADD_qimm   ; inline operand = 3
  $8AA1  D3                         BYTE_DEREF
  $8AA2  8B 12                      BYTE_LOADR_imm1        +18
  $8AA4  B5                         MULT
  $8AA5  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $8AA8  BB                         ADD
  $8AA9  29                         STORE_quick   ; inline operand = 9
  $8AAA  3C                         PUSH_quick   ; inline operand = 12
  $8AAB  E9 9F D4 02                CALL_abs_imm1          $D49F (best_stat_index) {bytecode}, $02
  $8AAF  B3                         PUSHL
  $8AB0  39                         PUSH_quick   ; inline operand = 9
  $8AB1  E9 5E D1 04                CALL_abs_imm1          $D15E (get_char_stat) {bytecode}, $04
  $8AB5  2B                         STORE_quick   ; inline operand = 11
  $8AB6  6C                         PUSH_qimm   ; inline operand = 12
  $8AB7  09                         LOADL_quick   ; inline operand = 9
  $8AB8  7E                         ADD_qimm   ; inline operand = 14
  $8AB9  B0                         DEREF
  $8ABA  90 96 00                   ADD_imm2               $0096
  $8ABD  B3                         PUSHL
  $8ABE  E9 BF E3 02                CALL_abs_imm1          $E3BF {native}, $02
  $8AC2  B3                         PUSHL
  $8AC3  3B                         PUSH_quick   ; inline operand = 11
  $8AC4  E9 3F E1 06                CALL_abs_imm1          $E13F (muldiv) {bytecode}, $06
  $8AC8  D6 DB 8A                   JUMP_abs               $8ADB
 >$8ACB  08                         LOADL_quick   ; inline operand = 8
  $8ACC  8F 16                      BYTE_ADD_imm1          +22
  $8ACE  B0                         DEREF
  $8ACF  29                         STORE_quick   ; inline operand = 9
  $8AD0  3C                         PUSH_quick   ; inline operand = 12
  $8AD1  E9 9F D4 02                CALL_abs_imm1          $D49F (best_stat_index) {bytecode}, $02
  $8AD5  B3                         PUSHL
  $8AD6  39                         PUSH_quick   ; inline operand = 9
  $8AD7  E9 5E D1 04                CALL_abs_imm1          $D15E (get_char_stat) {bytecode}, $04
 >$8ADB  2B                         STORE_quick   ; inline operand = 11
  $8ADC  3C                         PUSH_quick   ; inline operand = 12
  $8ADD  E9 34 D2 02                CALL_abs_imm1          $D234 (max_char_stat3) {bytecode}, $02
  $8AE1  2A                         STORE_quick   ; inline operand = 10
  $8AE2  6F                         PUSH_qimm   ; inline operand = 15
  $8AE3  63                         PUSH_qimm   ; inline operand = 3
  $8AE4  62                         PUSH_qimm   ; inline operand = 2
  $8AE5  0A                         LOADL_quick   ; inline operand = 10
  $8AE6  1B                         LOADR_quick   ; inline operand = 11
  $8AE7  C8                         UCMPGT
  $8AE8  D8 F1 8A                   JUMPF_abs              $8AF1
  $8AEB  0A                         LOADL_quick   ; inline operand = 10
  $8AEC  1B                         LOADR_quick   ; inline operand = 11
  $8AED  BC                         SUB
  $8AEE  D6 F2 8A                   JUMP_abs               $8AF2
 >$8AF1  40                         LOADL_qimm   ; inline operand = 0
 >$8AF2  B3                         PUSHL
  $8AF3  E9 3F E1 06                CALL_abs_imm1          $E13F (muldiv) {bytecode}, $06
  $8AF7  B3                         PUSHL
  $8AF8  E9 A5 F2 04                CALL_abs_imm1          $F2A5 (min16) {native}, $04
  $8AFC  2A                         STORE_quick   ; inline operand = 10
  $8AFD  64                         PUSH_qimm   ; inline operand = 4
  $8AFE  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $8B02  B3                         PUSHL
  $8B03  0C                         LOADL_quick   ; inline operand = 12
  $8B04  7D                         ADD_qimm   ; inline operand = 13
  $8B05  B3                         PUSHL
  $8B06  E9 42 E2 04                CALL_abs_imm1          $E242 (sub_byte_saturating) {bytecode}, $04
  $8B0A  0A                         LOADL_quick   ; inline operand = 10
  $8B0B  B3                         PUSHL
  $8B0C  0C                         LOADL_quick   ; inline operand = 12
  $8B0D  7D                         ADD_qimm   ; inline operand = 13
  $8B0E  B3                         PUSHL
  $8B0F  E9 42 E2 04                CALL_abs_imm1          $E242 (sub_byte_saturating) {bytecode}, $04
 >$8B13  CF                         RETURN

; ============================================================
; sub $8B14   (frame_off=-33, body @ $8B19)
; ============================================================
  $8B19  AC 0E 83                   CALL_abs               $830E (find_bandit_lair) {bytecode}
  $8B1C  28                         STORE_quick   ; inline operand = 8
  $8B1D  38                         PUSH_quick   ; inline operand = 8
  $8B1E  E9 CE 86 02                CALL_abs_imm1          $86CE (prefecture_officer_count) {bytecode}, $02
  $8B22  25                         STORE_quick   ; inline operand = 5
  $8B23  38                         PUSH_quick   ; inline operand = 8
  $8B24  8E 03 A0                   PUSH_imm2              $A003
  $8B27  8E F0 00                   PUSH_imm2              $00F0
  $8B2A  62                         PUSH_qimm   ; inline operand = 2
  $8B2B  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $8B2F  55                         LOADR_qimm   ; inline operand = 5
  $8B30  B5                         MULT
  $8B31  24                         STORE_quick   ; inline operand = 4
  $8B32  8A 05 60                   LOADL_imm2             $6005 (char_array)
  $8B35  2B                         STORE_quick   ; inline operand = 11
  $8B36  8A FF 00                   LOADL_imm2             $00FF
  $8B39  2A                         STORE_quick   ; inline operand = 10
 >$8B3A  04                         LOADL_quick   ; inline operand = 4
  $8B3B  15                         LOADR_quick   ; inline operand = 5
  $8B3C  C0                         CMPEQ
  $8B3D  D8 50 8B                   JUMPF_abs              $8B50
  $8B40  08                         LOADL_quick   ; inline operand = 8
  $8B41  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $8B44  BC                         SUB
  $8B45  8B 18                      BYTE_LOADR_imm1        +24
  $8B47  B8                         UDIV
  $8B48  8C C6 7A                   LOADR_imm2             $7AC6
  $8B4B  BB                         ADD
  $8B4C  B3                         PUSHL
  $8B4D  04                         LOADL_quick   ; inline operand = 4
  $8B4E  D4                         BYTE_POPSTORE
  $8B4F  CF                         RETURN
 >$8B50  61                         PUSH_qimm   ; inline operand = 1
  $8B51  DE EF FF                   LEAL_far               $FFEF
  $8B54  B3                         PUSHL
  $8B55  0B                         LOADL_quick   ; inline operand = 11
  $8B56  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $8B59  BC                         SUB
  $8B5A  8B 12                      BYTE_LOADR_imm1        +18
  $8B5C  B8                         UDIV
  $8B5D  8B 18                      BYTE_LOADR_imm1        +24
  $8B5F  B5                         MULT
  $8B60  8C 17 80                   LOADR_imm2             $8017
  $8B63  BB                         ADD
  $8B64  B3                         PUSHL
  $8B65  8E FB 00                   PUSH_imm2              $00FB
  $8B68  61                         PUSH_qimm   ; inline operand = 1
  $8B69  E9 DC F2 0A                CALL_abs_imm1          $F2DC (memcpy_banked) {native}, $0A
  $8B6D  0B                         LOADL_quick   ; inline operand = 11
  $8B6E  8F 11                      BYTE_ADD_imm1          +17
  $8B70  D3                         BYTE_DEREF
  $8B71  8C 80 00                   LOADR_imm2             $0080
  $8B74  DA                         AND
  $8B75  D8 90 8C                   JUMPF_abs              $8C90
  $8B78  A0 EF FF                   BYTE_LOADL_far         $FFEF
  $8B7B  8C 80 00                   LOADR_imm2             $0080
  $8B7E  DA                         AND
  $8B7F  D8 90 8C                   JUMPF_abs              $8C90
  $8B82  3B                         PUSH_quick   ; inline operand = 11
  $8B83  E9 6D D7 02                CALL_abs_imm1          $D76D (is_recruitable) {bytecode}, $02
  $8B87  D7 90 8C                   JUMPT_abs              $8C90
  $8B8A  0B                         LOADL_quick   ; inline operand = 11
  $8B8B  8F 11                      BYTE_ADD_imm1          +17
  $8B8D  D3                         BYTE_DEREF
  $8B8E  8B 3F                      BYTE_LOADR_imm1        +63
  $8B90  DA                         AND
  $8B91  55                         LOADR_qimm   ; inline operand = 5
  $8B92  C0                         CMPEQ
  $8B93  D8 90 8C                   JUMPF_abs              $8C90
  $8B96  8D 64                      BYTE_PUSH_imm1         +100
  $8B98  66                         PUSH_qimm   ; inline operand = 6
  $8B99  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $8B9D  8F 28                      BYTE_ADD_imm1          +40
  $8B9F  B3                         PUSHL
  $8BA0  60                         PUSH_qimm   ; inline operand = 0
  $8BA1  3B                         PUSH_quick   ; inline operand = 11
  $8BA2  E9 5E D1 04                CALL_abs_imm1          $D15E (get_char_stat) {bytecode}, $04
  $8BA6  B3                         PUSHL
  $8BA7  89 64                      BYTE_LOADL_imm1        +100
  $8BA9  B4                         POPR
  $8BAA  BC                         SUB
  $8BAB  B3                         PUSHL
  $8BAC  E9 3F E1 06                CALL_abs_imm1          $E13F (muldiv) {bytecode}, $06
  $8BB0  B3                         PUSHL
  $8BB1  0B                         LOADL_quick   ; inline operand = 11
  $8BB2  7D                         ADD_qimm   ; inline operand = 13
  $8BB3  D3                         BYTE_DEREF
  $8BB4  B4                         POPR
  $8BB5  C7                         UCMPLE
  $8BB6  D8 90 8C                   JUMPF_abs              $8C90
  $8BB9  8D 5F                      BYTE_PUSH_imm1         +95
  $8BBB  E9 97 DC 02                CALL_abs_imm1          $DC97 (roll_percent) {bytecode}, $02
  $8BBF  D8 90 8C                   JUMPF_abs              $8C90
  $8BC2  0B                         LOADL_quick   ; inline operand = 11
  $8BC3  74                         ADD_qimm   ; inline operand = 4
  $8BC4  D3                         BYTE_DEREF
  $8BC5  8B 18                      BYTE_LOADR_imm1        +24
  $8BC7  B5                         MULT
  $8BC8  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $8BCB  BB                         ADD
  $8BCC  29                         STORE_quick   ; inline operand = 9
  $8BCD  AC 15 CF                   CALL_abs               $CF15 (msgbox_de5c) {bytecode}
  $8BD0  3B                         PUSH_quick   ; inline operand = 11
  $8BD1  E9 7F D2 02                CALL_abs_imm1          $D27F (sub_matches_player2) {bytecode}, $02
  $8BD5  D8 00 8C                   JUMPF_abs              $8C00
  $8BD8  0B                         LOADL_quick   ; inline operand = 11
  $8BD9  73                         ADD_qimm   ; inline operand = 3
  $8BDA  D3                         BYTE_DEREF
  $8BDB  8B 12                      BYTE_LOADR_imm1        +18
  $8BDD  B5                         MULT
  $8BDE  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $8BE1  BB                         ADD
  $8BE2  B3                         PUSHL
  $8BE3  E9 B8 D1 02                CALL_abs_imm1          $D1B8 (load_char_record) {bytecode}, $02
  $8BE7  B3                         PUSHL
  $8BE8  DE DF FF                   LEAL_far               $FFDF
  $8BEB  B3                         PUSHL
  $8BEC  E9 7F DD 04                CALL_abs_imm1          $DD7F {native}, $04
  $8BF0  3B                         PUSH_quick   ; inline operand = 11
  $8BF1  E9 B8 D1 02                CALL_abs_imm1          $D1B8 (load_char_record) {bytecode}, $02
  $8BF5  B3                         PUSHL
  $8BF6  DE DF FF                   LEAL_far               $FFDF
  $8BF9  B3                         PUSHL
  $8BFA  8E 5E B0                   PUSH_imm2              $B05E (msg_brother_has_goneover_to_evil)
  $8BFD  D6 13 8C                   JUMP_abs               $8C13
 >$8C00  09                         LOADL_quick   ; inline operand = 9
  $8C01  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $8C04  BC                         SUB
  $8C05  8B 18                      BYTE_LOADR_imm1        +24
  $8C07  B8                         UDIV
  $8C08  D0                         INC
  $8C09  B3                         PUSHL
  $8C0A  3B                         PUSH_quick   ; inline operand = 11
  $8C0B  E9 B8 D1 02                CALL_abs_imm1          $D1B8 (load_char_record) {bytecode}, $02
  $8C0F  B3                         PUSHL
  $8C10  8E 8E B0                   PUSH_imm2              $B08E (msg_s_ofprefecture_has_goneover_to)
 >$8C13  E9 35 CF 06                CALL_abs_imm1          $CF35 (draw_titled_de64) {bytecode}, $06
  $8C17  39                         PUSH_quick   ; inline operand = 9
  $8C18  E9 BA 86 02                CALL_abs_imm1          $86BA (prefecture_population) {bytecode}, $02
  $8C1C  27                         STORE_quick   ; inline operand = 7
  $8C1D  38                         PUSH_quick   ; inline operand = 8
  $8C1E  E9 BA 86 02                CALL_abs_imm1          $86BA (prefecture_population) {bytecode}, $02
  $8C22  26                         STORE_quick   ; inline operand = 6
  $8C23  0B                         LOADL_quick   ; inline operand = 11
  $8C24  73                         ADD_qimm   ; inline operand = 3
  $8C25  B3                         PUSHL
  $8C26  08                         LOADL_quick   ; inline operand = 8
  $8C27  8F 16                      BYTE_ADD_imm1          +22
  $8C29  B0                         DEREF
  $8C2A  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $8C2D  BC                         SUB
  $8C2E  8B 12                      BYTE_LOADR_imm1        +18
  $8C30  B8                         UDIV
  $8C31  D4                         BYTE_POPSTORE
  $8C32  62                         PUSH_qimm   ; inline operand = 2
  $8C33  3B                         PUSH_quick   ; inline operand = 11
  $8C34  E9 18 D2 04                CALL_abs_imm1          $D218 (set_officer_type) {bytecode}, $04
  $8C38  08                         LOADL_quick   ; inline operand = 8
  $8C39  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $8C3C  BC                         SUB
  $8C3D  8B 18                      BYTE_LOADR_imm1        +24
  $8C3F  B8                         UDIV
  $8C40  B3                         PUSHL
  $8C41  0B                         LOADL_quick   ; inline operand = 11
  $8C42  74                         ADD_qimm   ; inline operand = 4
  $8C43  D3                         BYTE_DEREF
  $8C44  B3                         PUSHL
  $8C45  3B                         PUSH_quick   ; inline operand = 11
  $8C46  E9 F4 86 06                CALL_abs_imm1          $86F4 (migrate_officer) {bytecode}, $06
  $8C4A  0B                         LOADL_quick   ; inline operand = 11
  $8C4B  7D                         ADD_qimm   ; inline operand = 13
  $8C4C  B3                         PUSHL
  $8C4D  60                         PUSH_qimm   ; inline operand = 0
  $8C4E  0B                         LOADL_quick   ; inline operand = 11
  $8C4F  7D                         ADD_qimm   ; inline operand = 13
  $8C50  D3                         BYTE_DEREF
  $8C51  B3                         PUSHL
  $8C52  A5 F9 71                   BYTE_LOADL_abs         $71F9 (difficulty)
  $8C55  D2                         LSHIFT1
  $8C56  B4                         POPR
  $8C57  BB                         ADD
  $8C58  B3                         PUSHL
  $8C59  89 50                      BYTE_LOADL_imm1        +80
  $8C5B  B4                         POPR
  $8C5C  BC                         SUB
  $8C5D  B3                         PUSHL
  $8C5E  E9 A9 F2 04                CALL_abs_imm1          $F2A9 (max16) {native}, $04
  $8C62  D4                         BYTE_POPSTORE
  $8C63  08                         LOADL_quick   ; inline operand = 8
  $8C64  8F 13                      BYTE_ADD_imm1          +19
  $8C66  B3                         PUSHL
  $8C67  36                         PUSH_quick   ; inline operand = 6
  $8C68  08                         LOADL_quick   ; inline operand = 8
  $8C69  8F 13                      BYTE_ADD_imm1          +19
  $8C6B  D3                         BYTE_DEREF
  $8C6C  B3                         PUSHL
  $8C6D  37                         PUSH_quick   ; inline operand = 7
  $8C6E  09                         LOADL_quick   ; inline operand = 9
  $8C6F  8F 13                      BYTE_ADD_imm1          +19
  $8C71  D3                         BYTE_DEREF
  $8C72  B3                         PUSHL
  $8C73  E9 CC E1 08                CALL_abs_imm1          $E1CC (blend_pct_clamped100) {bytecode}, $08
  $8C77  D4                         BYTE_POPSTORE
  $8C78  08                         LOADL_quick   ; inline operand = 8
  $8C79  8F 14                      BYTE_ADD_imm1          +20
  $8C7B  B3                         PUSHL
  $8C7C  36                         PUSH_quick   ; inline operand = 6
  $8C7D  08                         LOADL_quick   ; inline operand = 8
  $8C7E  8F 14                      BYTE_ADD_imm1          +20
  $8C80  D3                         BYTE_DEREF
  $8C81  B3                         PUSHL
  $8C82  37                         PUSH_quick   ; inline operand = 7
  $8C83  09                         LOADL_quick   ; inline operand = 9
  $8C84  8F 14                      BYTE_ADD_imm1          +20
  $8C86  D3                         BYTE_DEREF
  $8C87  B3                         PUSHL
  $8C88  E9 CC E1 08                CALL_abs_imm1          $E1CC (blend_pct_clamped100) {bytecode}, $08
  $8C8C  D4                         BYTE_POPSTORE
  $8C8D  05                         LOADL_quick   ; inline operand = 5
  $8C8E  D0                         INC
  $8C8F  25                         STORE_quick   ; inline operand = 5
 >$8C90  0B                         LOADL_quick   ; inline operand = 11
  $8C91  8F 12                      BYTE_ADD_imm1          +18
  $8C93  2B                         STORE_quick   ; inline operand = 11
  $8C94  0A                         LOADL_quick   ; inline operand = 10
  $8C95  D1                         DEC
  $8C96  2A                         STORE_quick   ; inline operand = 10
  $8C97  0A                         LOADL_quick   ; inline operand = 10
  $8C98  D7 3A 8B                   JUMPT_abs              $8B3A
  $8C9B  08                         LOADL_quick   ; inline operand = 8
  $8C9C  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $8C9F  BC                         SUB
  $8CA0  8B 18                      BYTE_LOADR_imm1        +24
  $8CA2  B8                         UDIV
  $8CA3  8C C6 7A                   LOADR_imm2             $7AC6
  $8CA6  BB                         ADD
  $8CA7  B3                         PUSHL
  $8CA8  05                         LOADL_quick   ; inline operand = 5
  $8CA9  D4                         BYTE_POPSTORE
  $8CAA  CF                         RETURN

; ============================================================
; sub $8CAB   (frame_off=+0, body @ $8CB0)
; ============================================================
  $8CB0  0C                         LOADL_quick   ; inline operand = 12
  $8CB1  8F 11                      BYTE_ADD_imm1          +17
  $8CB3  D3                         BYTE_DEREF
  $8CB4  8C 80 00                   LOADR_imm2             $0080
  $8CB7  DA                         AND
  $8CB8  D8 EC 8C                   JUMPF_abs              $8CEC
  $8CBB  0C                         LOADL_quick   ; inline operand = 12
  $8CBC  8F 11                      BYTE_ADD_imm1          +17
  $8CBE  D3                         BYTE_DEREF
  $8CBF  8C A0 00                   LOADR_imm2             $00A0
  $8CC2  DA                         AND
  $8CC3  8C A0 00                   LOADR_imm2             $00A0
  $8CC6  C0                         CMPEQ
  $8CC7  D8 EC 8C                   JUMPF_abs              $8CEC
  $8CCA  0C                         LOADL_quick   ; inline operand = 12
  $8CCB  74                         ADD_qimm   ; inline operand = 4
  $8CCC  D3                         BYTE_DEREF
  $8CCD  8B 18                      BYTE_LOADR_imm1        +24
  $8CCF  B5                         MULT
  $8CD0  8C 50 73                   LOADR_imm2             $7350 (prefecture_alt)
  $8CD3  BB                         ADD
  $8CD4  B0                         DEREF
  $8CD5  D7 EC 8C                   JUMPT_abs              $8CEC
  $8CD8  0C                         LOADL_quick   ; inline operand = 12
  $8CD9  74                         ADD_qimm   ; inline operand = 4
  $8CDA  D3                         BYTE_DEREF
  $8CDB  8B 18                      BYTE_LOADR_imm1        +24
  $8CDD  B5                         MULT
  $8CDE  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $8CE1  BB                         ADD
  $8CE2  B3                         PUSHL
  $8CE3  E9 E1 86 02                CALL_abs_imm1          $86E1 (prefecture_wanderer_count) {bytecode}, $02
  $8CE7  53                         LOADR_qimm   ; inline operand = 3
  $8CE8  C8                         UCMPGT
  $8CE9  D7 F0 8C                   JUMPT_abs              $8CF0
 >$8CEC  40                         LOADL_qimm   ; inline operand = 0
  $8CED  D6 F1 8C                   JUMP_abs               $8CF1
 >$8CF0  41                         LOADL_qimm   ; inline operand = 1
 >$8CF1  CF                         RETURN

; ============================================================
; sub $8CF2   (frame_off=-2, body @ $8CF7)
; ============================================================
  $8CF7  40                         LOADL_qimm   ; inline operand = 0
  $8CF8  2B                         STORE_quick   ; inline operand = 11
 >$8CF9  0B                         LOADL_quick   ; inline operand = 11
  $8CFA  8C 38 72                   LOADR_imm2             $7238
  $8CFD  BB                         ADD
  $8CFE  D3                         BYTE_DEREF
  $8CFF  8C FF 00                   LOADR_imm2             $00FF
  $8D02  C0                         CMPEQ
  $8D03  D8 08 8D                   JUMPF_abs              $8D08
  $8D06  0B                         LOADL_quick   ; inline operand = 11
  $8D07  CF                         RETURN
 >$8D08  0B                         LOADL_quick   ; inline operand = 11
  $8D09  D0                         INC
  $8D0A  2B                         STORE_quick   ; inline operand = 11
  $8D0B  0B                         LOADL_quick   ; inline operand = 11
  $8D0C  5B                         LOADR_qimm   ; inline operand = 11
  $8D0D  C6                         UCMPLT
  $8D0E  D7 F9 8C                   JUMPT_abs              $8CF9
  $8D11  8A FF 00                   LOADL_imm2             $00FF
  $8D14  CF                         RETURN

; ============================================================
; sub $8D15   (frame_off=-4, body @ $8D1A)
; ============================================================
  $8D1A  8A 05 60                   LOADL_imm2             $6005 (char_array)
  $8D1D  2A                         STORE_quick   ; inline operand = 10
  $8D1E  8A FF 00                   LOADL_imm2             $00FF
  $8D21  2B                         STORE_quick   ; inline operand = 11
 >$8D22  3A                         PUSH_quick   ; inline operand = 10
  $8D23  E9 AB 8C 02                CALL_abs_imm1          $8CAB (is_wandering_ready) {bytecode}, $02
  $8D27  D8 2C 8D                   JUMPF_abs              $8D2C
  $8D2A  0A                         LOADL_quick   ; inline operand = 10
  $8D2B  CF                         RETURN
 >$8D2C  0A                         LOADL_quick   ; inline operand = 10
  $8D2D  8F 12                      BYTE_ADD_imm1          +18
  $8D2F  2A                         STORE_quick   ; inline operand = 10
  $8D30  0B                         LOADL_quick   ; inline operand = 11
  $8D31  D1                         DEC
  $8D32  2B                         STORE_quick   ; inline operand = 11
  $8D33  0B                         LOADL_quick   ; inline operand = 11
  $8D34  D7 22 8D                   JUMPT_abs              $8D22
  $8D37  40                         LOADL_qimm   ; inline operand = 0
  $8D38  CF                         RETURN

; ============================================================
; sub $8D39   (frame_off=-15, body @ $8D3E)
; ============================================================
  $8D3E  63                         PUSH_qimm   ; inline operand = 3
  $8D3F  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $8D43  72                         ADD_qimm   ; inline operand = 2
  $8D44  B3                         PUSHL
  $8D45  AC 3D 83                   CALL_abs               $833D (count_active_lords) {bytecode}
  $8D48  B4                         POPR
  $8D49  C6                         UCMPLT
  $8D4A  D7 4E 8D                   JUMPT_abs              $8D4E
  $8D4D  CF                         RETURN
 >$8D4E  AC 15 8D                   CALL_abs               $8D15 (find_lord_candidate) {bytecode}
  $8D51  2A                         STORE_quick   ; inline operand = 10
  $8D52  D7 56 8D                   JUMPT_abs              $8D56
  $8D55  CF                         RETURN
 >$8D56  0A                         LOADL_quick   ; inline operand = 10
  $8D57  74                         ADD_qimm   ; inline operand = 4
  $8D58  D3                         BYTE_DEREF
  $8D59  8B 18                      BYTE_LOADR_imm1        +24
  $8D5B  B5                         MULT
  $8D5C  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $8D5F  BB                         ADD
  $8D60  28                         STORE_quick   ; inline operand = 8
  $8D61  08                         LOADL_quick   ; inline operand = 8
  $8D62  8F 16                      BYTE_ADD_imm1          +22
  $8D64  B0                         DEREF
  $8D65  D8 69 8D                   JUMPF_abs              $8D69
  $8D68  CF                         RETURN
 >$8D69  AC F2 8C                   CALL_abs               $8CF2 (find_free_lord_slot) {bytecode}
  $8D6C  26                         STORE_quick   ; inline operand = 6
  $8D6D  8C FF 00                   LOADR_imm2             $00FF
  $8D70  C0                         CMPEQ
  $8D71  D8 75 8D                   JUMPF_abs              $8D75
  $8D74  CF                         RETURN
 >$8D75  63                         PUSH_qimm   ; inline operand = 3
  $8D76  3A                         PUSH_quick   ; inline operand = 10
  $8D77  E9 18 D2 04                CALL_abs_imm1          $D218 (set_officer_type) {bytecode}, $04
  $8D7B  0A                         LOADL_quick   ; inline operand = 10
  $8D7C  73                         ADD_qimm   ; inline operand = 3
  $8D7D  B3                         PUSHL
  $8D7E  0A                         LOADL_quick   ; inline operand = 10
  $8D7F  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $8D82  BC                         SUB
  $8D83  8B 12                      BYTE_LOADR_imm1        +18
  $8D85  B8                         UDIV
  $8D86  D4                         BYTE_POPSTORE
  $8D87  06                         LOADL_quick   ; inline operand = 6
  $8D88  8C 38 72                   LOADR_imm2             $7238
  $8D8B  BB                         ADD
  $8D8C  B3                         PUSHL
  $8D8D  0A                         LOADL_quick   ; inline operand = 10
  $8D8E  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $8D91  BC                         SUB
  $8D92  8B 12                      BYTE_LOADR_imm1        +18
  $8D94  B8                         UDIV
  $8D95  D4                         BYTE_POPSTORE
  $8D96  06                         LOADL_quick   ; inline operand = 6
  $8D97  8C 6F 72                   LOADR_imm2             $726F
  $8D9A  BB                         ADD
  $8D9B  B3                         PUSHL
  $8D9C  89 32                      BYTE_LOADL_imm1        +50
  $8D9E  D4                         BYTE_POPSTORE
  $8D9F  0A                         LOADL_quick   ; inline operand = 10
  $8DA0  74                         ADD_qimm   ; inline operand = 4
  $8DA1  D3                         BYTE_DEREF
  $8DA2  8C F7 7A                   LOADR_imm2             $7AF7
  $8DA5  BB                         ADD
  $8DA6  B3                         PUSHL
  $8DA7  D3                         BYTE_DEREF
  $8DA8  D1                         DEC
  $8DA9  D4                         BYTE_POPSTORE
  $8DAA  3A                         PUSH_quick   ; inline operand = 10
  $8DAB  38                         PUSH_quick   ; inline operand = 8
  $8DAC  38                         PUSH_quick   ; inline operand = 8
  $8DAD  E9 7F DA 06                CALL_abs_imm1          $DA7F (list_relink_u2_i0) {bytecode}, $06
  $8DB1  06                         LOADL_quick   ; inline operand = 6
  $8DB2  D2                         LSHIFT1
  $8DB3  8C 43 72                   LOADR_imm2             $7243 (lord_turn_flag)
  $8DB6  BB                         ADD
  $8DB7  B3                         PUSHL
  $8DB8  40                         LOADL_qimm   ; inline operand = 0
  $8DB9  B1                         POPSTORE
  $8DBA  06                         LOADL_quick   ; inline operand = 6
  $8DBB  D2                         LSHIFT1
  $8DBC  8C 59 72                   LOADR_imm2             $7259
  $8DBF  BB                         ADD
  $8DC0  B3                         PUSHL
  $8DC1  40                         LOADL_qimm   ; inline operand = 0
  $8DC2  B1                         POPSTORE
  $8DC3  0A                         LOADL_quick   ; inline operand = 10
  $8DC4  74                         ADD_qimm   ; inline operand = 4
  $8DC5  D3                         BYTE_DEREF
  $8DC6  8C 90 72                   LOADR_imm2             $7290 (prefecture_flag)
  $8DC9  BB                         ADD
  $8DCA  B3                         PUSHL
  $8DCB  40                         LOADL_qimm   ; inline operand = 0
  $8DCC  D4                         BYTE_POPSTORE
  $8DCD  40                         LOADL_qimm   ; inline operand = 0
  $8DCE  2B                         STORE_quick   ; inline operand = 11
 >$8DCF  06                         LOADL_quick   ; inline operand = 6
  $8DD0  5B                         LOADR_qimm   ; inline operand = 11
  $8DD1  B5                         MULT
  $8DD2  1B                         LOADR_quick   ; inline operand = 11
  $8DD3  BB                         ADD
  $8DD4  8C C1 72                   LOADR_imm2             $72C1
  $8DD7  BB                         ADD
  $8DD8  B3                         PUSHL
  $8DD9  40                         LOADL_qimm   ; inline operand = 0
  $8DDA  D4                         BYTE_POPSTORE
  $8DDB  0B                         LOADL_quick   ; inline operand = 11
  $8DDC  5B                         LOADR_qimm   ; inline operand = 11
  $8DDD  B5                         MULT
  $8DDE  16                         LOADR_quick   ; inline operand = 6
  $8DDF  BB                         ADD
  $8DE0  8C C1 72                   LOADR_imm2             $72C1
  $8DE3  BB                         ADD
  $8DE4  B3                         PUSHL
  $8DE5  40                         LOADL_qimm   ; inline operand = 0
  $8DE6  D4                         BYTE_POPSTORE
  $8DE7  0B                         LOADL_quick   ; inline operand = 11
  $8DE8  D0                         INC
  $8DE9  2B                         STORE_quick   ; inline operand = 11
  $8DEA  0B                         LOADL_quick   ; inline operand = 11
  $8DEB  5B                         LOADR_qimm   ; inline operand = 11
  $8DEC  C6                         UCMPLT
  $8DED  D7 CF 8D                   JUMPT_abs              $8DCF
  $8DF0  40                         LOADL_qimm   ; inline operand = 0
  $8DF1  25                         STORE_quick   ; inline operand = 5
  $8DF2  8A 47 79                   LOADL_imm2             $7947 (officer_list_buf)
  $8DF5  29                         STORE_quick   ; inline operand = 9
  $8DF6  8E F3 D2                   PUSH_imm2              $D2F3 (officer_next2)
  $8DF9  39                         PUSH_quick   ; inline operand = 9
  $8DFA  38                         PUSH_quick   ; inline operand = 8
  $8DFB  E9 5B D4 06                CALL_abs_imm1          $D45B (build_officer_list) {bytecode}, $06
  $8DFF  27                         STORE_quick   ; inline operand = 7
  $8E00  38                         PUSH_quick   ; inline operand = 8
  $8E01  8E 03 A0                   PUSH_imm2              $A003
  $8E04  8E F0 00                   PUSH_imm2              $00F0
  $8E07  62                         PUSH_qimm   ; inline operand = 2
  $8E08  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $8E0C  A2 F1 FF                   BYTE_STORE_far         $FFF1
  $8E0F  A0 F1 FF                   BYTE_LOADL_far         $FFF1
  $8E12  55                         LOADR_qimm   ; inline operand = 5
  $8E13  B5                         MULT
  $8E14  17                         LOADR_quick   ; inline operand = 7
  $8E15  C6                         UCMPLT
  $8E16  D8 1F 8E                   JUMPF_abs              $8E1F
  $8E19  A0 F1 FF                   BYTE_LOADL_far         $FFF1
  $8E1C  55                         LOADR_qimm   ; inline operand = 5
  $8E1D  B5                         MULT
  $8E1E  27                         STORE_quick   ; inline operand = 7
 >$8E1F  40                         LOADL_qimm   ; inline operand = 0
  $8E20  D6 9E 8E                   JUMP_abs               $8E9E
 >$8E23  65                         PUSH_qimm   ; inline operand = 5
  $8E24  09                         LOADL_quick   ; inline operand = 9
  $8E25  B0                         DEREF
  $8E26  B3                         PUSHL
  $8E27  E9 18 D2 04                CALL_abs_imm1          $D218 (set_officer_type) {bytecode}, $04
  $8E2B  09                         LOADL_quick   ; inline operand = 9
  $8E2C  B0                         DEREF
  $8E2D  73                         ADD_qimm   ; inline operand = 3
  $8E2E  B3                         PUSHL
  $8E2F  0A                         LOADL_quick   ; inline operand = 10
  $8E30  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $8E33  BC                         SUB
  $8E34  8B 12                      BYTE_LOADR_imm1        +18
  $8E36  B8                         UDIV
  $8E37  D4                         BYTE_POPSTORE
  $8E38  09                         LOADL_quick   ; inline operand = 9
  $8E39  B0                         DEREF
  $8E3A  7D                         ADD_qimm   ; inline operand = 13
  $8E3B  B3                         PUSHL
  $8E3C  A5 F9 71                   BYTE_LOADL_abs         $71F9 (difficulty)
  $8E3F  D2                         LSHIFT1
  $8E40  B3                         PUSHL
  $8E41  66                         PUSH_qimm   ; inline operand = 6
  $8E42  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $8E46  B4                         POPR
  $8E47  BB                         ADD
  $8E48  8F 1E                      BYTE_ADD_imm1          +30
  $8E4A  D4                         BYTE_POPSTORE
  $8E4B  09                         LOADL_quick   ; inline operand = 9
  $8E4C  B0                         DEREF
  $8E4D  8F 10                      BYTE_ADD_imm1          +16
  $8E4F  D3                         BYTE_DEREF
  $8E50  CD                         SWAP
  $8E51  05                         LOADL_quick   ; inline operand = 5
  $8E52  BB                         ADD
  $8E53  25                         STORE_quick   ; inline operand = 5
  $8E54  09                         LOADL_quick   ; inline operand = 9
  $8E55  B0                         DEREF
  $8E56  B3                         PUSHL
  $8E57  38                         PUSH_quick   ; inline operand = 8
  $8E58  38                         PUSH_quick   ; inline operand = 8
  $8E59  E9 7F DA 06                CALL_abs_imm1          $DA7F (list_relink_u2_i0) {bytecode}, $06
  $8E5D  0A                         LOADL_quick   ; inline operand = 10
  $8E5E  74                         ADD_qimm   ; inline operand = 4
  $8E5F  D3                         BYTE_DEREF
  $8E60  8C C6 7A                   LOADR_imm2             $7AC6
  $8E63  BB                         ADD
  $8E64  B3                         PUSHL
  $8E65  D3                         BYTE_DEREF
  $8E66  D0                         INC
  $8E67  D4                         BYTE_POPSTORE
  $8E68  0A                         LOADL_quick   ; inline operand = 10
  $8E69  74                         ADD_qimm   ; inline operand = 4
  $8E6A  D3                         BYTE_DEREF
  $8E6B  8C F7 7A                   LOADR_imm2             $7AF7
  $8E6E  BB                         ADD
  $8E6F  B3                         PUSHL
  $8E70  D3                         BYTE_DEREF
  $8E71  D1                         DEC
  $8E72  D4                         BYTE_POPSTORE
  $8E73  09                         LOADL_quick   ; inline operand = 9
  $8E74  B0                         DEREF
  $8E75  8F 10                      BYTE_ADD_imm1          +16
  $8E77  D3                         BYTE_DEREF
  $8E78  B3                         PUSHL
  $8E79  0A                         LOADL_quick   ; inline operand = 10
  $8E7A  74                         ADD_qimm   ; inline operand = 4
  $8E7B  D3                         BYTE_DEREF
  $8E7C  D2                         LSHIFT1
  $8E7D  8C 28 7B                   LOADR_imm2             $7B28
  $8E80  BB                         ADD
  $8E81  B4                         POPR
  $8E82  B3                         PUSHL
  $8E83  B0                         DEREF
  $8E84  BB                         ADD
  $8E85  B1                         POPSTORE
  $8E86  09                         LOADL_quick   ; inline operand = 9
  $8E87  B0                         DEREF
  $8E88  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $8E8B  BC                         SUB
  $8E8C  8B 12                      BYTE_LOADR_imm1        +18
  $8E8E  B8                         UDIV
  $8E8F  8C 8A 7B                   LOADR_imm2             $7B8A
  $8E92  BB                         ADD
  $8E93  B3                         PUSHL
  $8E94  09                         LOADL_quick   ; inline operand = 9
  $8E95  B0                         DEREF
  $8E96  74                         ADD_qimm   ; inline operand = 4
  $8E97  D3                         BYTE_DEREF
  $8E98  D4                         BYTE_POPSTORE
  $8E99  09                         LOADL_quick   ; inline operand = 9
  $8E9A  72                         ADD_qimm   ; inline operand = 2
  $8E9B  29                         STORE_quick   ; inline operand = 9
  $8E9C  0B                         LOADL_quick   ; inline operand = 11
  $8E9D  D0                         INC
 >$8E9E  2B                         STORE_quick   ; inline operand = 11
  $8E9F  0B                         LOADL_quick   ; inline operand = 11
  $8EA0  17                         LOADR_quick   ; inline operand = 7
  $8EA1  C6                         UCMPLT
  $8EA2  D7 23 8E                   JUMPT_abs              $8E23
  $8EA5  08                         LOADL_quick   ; inline operand = 8
  $8EA6  76                         ADD_qimm   ; inline operand = 6
  $8EA7  B3                         PUSHL
  $8EA8  8D 64                      BYTE_PUSH_imm1         +100
  $8EAA  8D 15                      BYTE_PUSH_imm1         +21
  $8EAC  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $8EB0  90 18 01                   ADD_imm2               $0118
  $8EB3  B3                         PUSHL
  $8EB4  07                         LOADL_quick   ; inline operand = 7
  $8EB5  D1                         DEC
  $8EB6  55                         LOADR_qimm   ; inline operand = 5
  $8EB7  B5                         MULT
  $8EB8  B3                         PUSHL
  $8EB9  E9 3F E1 06                CALL_abs_imm1          $E13F (muldiv) {bytecode}, $06
  $8EBD  B1                         POPSTORE
  $8EBE  08                         LOADL_quick   ; inline operand = 8
  $8EBF  78                         ADD_qimm   ; inline operand = 8
  $8EC0  B3                         PUSHL
  $8EC1  8D 64                      BYTE_PUSH_imm1         +100
  $8EC3  8D 15                      BYTE_PUSH_imm1         +21
  $8EC5  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $8EC9  90 18 01                   ADD_imm2               $0118
  $8ECC  B3                         PUSHL
  $8ECD  35                         PUSH_quick   ; inline operand = 5
  $8ECE  E9 3F E1 06                CALL_abs_imm1          $E13F (muldiv) {bytecode}, $06
  $8ED2  B1                         POPSTORE
  $8ED3  08                         LOADL_quick   ; inline operand = 8
  $8ED4  8F 13                      BYTE_ADD_imm1          +19
  $8ED6  B3                         PUSHL
  $8ED7  4F                         LOADL_qimm   ; inline operand = 15
  $8ED8  D4                         BYTE_POPSTORE
  $8ED9  08                         LOADL_quick   ; inline operand = 8
  $8EDA  8F 14                      BYTE_ADD_imm1          +20
  $8EDC  B3                         PUSHL
  $8EDD  4F                         LOADL_qimm   ; inline operand = 15
  $8EDE  D4                         BYTE_POPSTORE
  $8EDF  61                         PUSH_qimm   ; inline operand = 1
  $8EE0  61                         PUSH_qimm   ; inline operand = 1
  $8EE1  68                         PUSH_qimm   ; inline operand = 8
  $8EE2  6B                         PUSH_qimm   ; inline operand = 11
  $8EE3  62                         PUSH_qimm   ; inline operand = 2
  $8EE4  8E A5 A7                   PUSH_imm2              $A7A5
  $8EE7  8E F0 00                   PUSH_imm2              $00F0
  $8EEA  62                         PUSH_qimm   ; inline operand = 2
  $8EEB  E9 18 C1 10                CALL_abs_imm1          $C118 (call_in_bank) {native}, $10
  $8EEF  8E 3A B0                   PUSH_imm2              $B03A
  $8EF2  E9 02 D6 02                CALL_abs_imm1          $D602 (load_palette) {bytecode}, $02
  $8EF6  60                         PUSH_qimm   ; inline operand = 0
  $8EF7  60                         PUSH_qimm   ; inline operand = 0
  $8EF8  69                         PUSH_qimm   ; inline operand = 9
  $8EF9  6A                         PUSH_qimm   ; inline operand = 10
  $8EFA  68                         PUSH_qimm   ; inline operand = 8
  $8EFB  6B                         PUSH_qimm   ; inline operand = 11
  $8EFC  67                         PUSH_qimm   ; inline operand = 7
  $8EFD  E9 3F EE 0E                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0E
  $8F01  8E F3 00                   PUSH_imm2              $00F3
  $8F04  8E 58 A6                   PUSH_imm2              $A658
  $8F07  8E 20 A6                   PUSH_imm2              $A620
  $8F0A  67                         PUSH_qimm   ; inline operand = 7
  $8F0B  68                         PUSH_qimm   ; inline operand = 8
  $8F0C  69                         PUSH_qimm   ; inline operand = 9
  $8F0D  6C                         PUSH_qimm   ; inline operand = 12
  $8F0E  68                         PUSH_qimm   ; inline operand = 8
  $8F0F  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $8F13  AC 15 CF                   CALL_abs               $CF15 (msgbox_de5c) {bytecode}
  $8F16  38                         PUSH_quick   ; inline operand = 8
  $8F17  E9 D8 CF 02                CALL_abs_imm1          $CFD8 (load_prefecture_name) {bytecode}, $02
  $8F1B  B3                         PUSHL
  $8F1C  08                         LOADL_quick   ; inline operand = 8
  $8F1D  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $8F20  BC                         SUB
  $8F21  8B 18                      BYTE_LOADR_imm1        +24
  $8F23  B8                         UDIV
  $8F24  D0                         INC
  $8F25  B3                         PUSHL
  $8F26  3A                         PUSH_quick   ; inline operand = 10
  $8F27  E9 B8 D1 02                CALL_abs_imm1          $D1B8 (load_char_record) {bytecode}, $02
  $8F2B  B3                         PUSHL
  $8F2C  8E C3 B0                   PUSH_imm2              $B0C3 (msg_s_ofprefecture_has_come_topower)
  $8F2F  E9 35 CF 08                CALL_abs_imm1          $CF35 (draw_titled_de64) {bytecode}, $08
  $8F33  8E F1 B0                   PUSH_imm2              $B0F1
  $8F36  E9 B5 C7 02                CALL_abs_imm1          $C7B5 (render_text_2x) {bytecode}, $02
  $8F3A  8E 42 A8                   PUSH_imm2              $A842
  $8F3D  8E F0 00                   PUSH_imm2              $00F0
  $8F40  62                         PUSH_qimm   ; inline operand = 2
  $8F41  E9 18 C1 06                CALL_abs_imm1          $C118 (call_in_bank) {native}, $06
  $8F45  38                         PUSH_quick   ; inline operand = 8
  $8F46  8E 2F A2                   PUSH_imm2              $A22F
  $8F49  8E F0 00                   PUSH_imm2              $00F0
  $8F4C  62                         PUSH_qimm   ; inline operand = 2
  $8F4D  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $8F51  CF                         RETURN

; ============================================================
; sub $8F52   (frame_off=+0, body @ $8F57)
; ============================================================
  $8F57  40                         LOADL_qimm   ; inline operand = 0
  $8F58  A8 8A 7C                   STORE_abs              $7C8A (event_shown)
  $8F5B  A5 F6 71                   BYTE_LOADL_abs         $71F6 (scenario)
  $8F5E  53                         LOADR_qimm   ; inline operand = 3
  $8F5F  C0                         CMPEQ
  $8F60  D7 6B 8F                   JUMPT_abs              $8F6B
  $8F63  A5 F6 71                   BYTE_LOADL_abs         $71F6 (scenario)
  $8F66  59                         LOADR_qimm   ; inline operand = 9
  $8F67  C0                         CMPEQ
  $8F68  D8 6E 8F                   JUMPF_abs              $8F6E
 >$8F6B  AC 27 A3                   CALL_abs               $A327 (apply_event_blessing) {native}
 >$8F6E  A5 F6 71                   BYTE_LOADL_abs         $71F6 (scenario)
  $8F71  5C                         LOADR_qimm   ; inline operand = 12
  $8F72  C0                         CMPEQ
  $8F73  D8 79 8F                   JUMPF_abs              $8F79
  $8F76  AC 5F A4                   CALL_abs               $A45F (apply_event_famine) {native}
 >$8F79  A5 F6 71                   BYTE_LOADL_abs         $71F6 (scenario)
  $8F7C  56                         LOADR_qimm   ; inline operand = 6
  $8F7D  C0                         CMPEQ
  $8F7E  D8 84 8F                   JUMPF_abs              $8F84
  $8F81  AC 8C A5                   CALL_abs               $A58C (apply_event_flood) {native}
 >$8F84  A5 F6 71                   BYTE_LOADL_abs         $71F6 (scenario)
  $8F87  53                         LOADR_qimm   ; inline operand = 3
  $8F88  C0                         CMPEQ
  $8F89  D7 A4 8F                   JUMPT_abs              $8FA4
  $8F8C  A5 F6 71                   BYTE_LOADL_abs         $71F6 (scenario)
  $8F8F  56                         LOADR_qimm   ; inline operand = 6
  $8F90  C0                         CMPEQ
  $8F91  D7 A4 8F                   JUMPT_abs              $8FA4
  $8F94  A5 F6 71                   BYTE_LOADL_abs         $71F6 (scenario)
  $8F97  59                         LOADR_qimm   ; inline operand = 9
  $8F98  C0                         CMPEQ
  $8F99  D7 A4 8F                   JUMPT_abs              $8FA4
  $8F9C  A5 F6 71                   BYTE_LOADL_abs         $71F6 (scenario)
  $8F9F  5C                         LOADR_qimm   ; inline operand = 12
  $8FA0  C0                         CMPEQ
  $8FA1  D8 A7 8F                   JUMPF_abs              $8FA7
 >$8FA4  AC AC A6                   CALL_abs               $A6AC (apply_event_plague) {native}
 >$8FA7  A4 8A 7C                   LOADL_abs              $7C8A (event_shown)
  $8FAA  D8 BD 8F                   JUMPF_abs              $8FBD
  $8FAD  62                         PUSH_qimm   ; inline operand = 2
  $8FAE  E9 5A D6 02                CALL_abs_imm1          $D65A (delay_abortable) {bytecode}, $02
  $8FB2  8E F7 AD                   PUSH_imm2              $ADF7
  $8FB5  8E F0 00                   PUSH_imm2              $00F0
  $8FB8  62                         PUSH_qimm   ; inline operand = 2
  $8FB9  E9 18 C1 06                CALL_abs_imm1          $C118 (call_in_bank) {native}, $06
 >$8FBD  CF                         RETURN

; ============================================================
; sub $8FBE   (frame_off=+0, body @ $8FC3)
; ============================================================
  $8FC3  3C                         PUSH_quick   ; inline operand = 12
  $8FC4  E9 5E A8 02                CALL_abs_imm1          $A85E (decay_prefecture_edict) {native}, $02
  $8FC8  3C                         PUSH_quick   ; inline operand = 12
  $8FC9  E9 E6 A8 02                CALL_abs_imm1          $A8E6 (generate_omen) {native}, $02
  $8FCD  CF                         RETURN

; ============================================================
; sub $8FCE   (frame_off=-6, body @ $8FD3)
; ============================================================
  $8FD3  40                         LOADL_qimm   ; inline operand = 0
  $8FD4  29                         STORE_quick   ; inline operand = 9
  $8FD5  40                         LOADL_qimm   ; inline operand = 0
  $8FD6  2B                         STORE_quick   ; inline operand = 11
 >$8FD7  0B                         LOADL_quick   ; inline operand = 11
  $8FD8  8C 38 72                   LOADR_imm2             $7238
  $8FDB  BB                         ADD
  $8FDC  D3                         BYTE_DEREF
  $8FDD  8C FF 00                   LOADR_imm2             $00FF
  $8FE0  C1                         CMPNE
  $8FE1  D8 08 90                   JUMPF_abs              $9008
  $8FE4  0B                         LOADL_quick   ; inline operand = 11
  $8FE5  8C 38 72                   LOADR_imm2             $7238
  $8FE8  BB                         ADD
  $8FE9  D3                         BYTE_DEREF
  $8FEA  8B 12                      BYTE_LOADR_imm1        +18
  $8FEC  B5                         MULT
  $8FED  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $8FF0  BB                         ADD
  $8FF1  2A                         STORE_quick   ; inline operand = 10
  $8FF2  3A                         PUSH_quick   ; inline operand = 10
  $8FF3  E9 7F D2 02                CALL_abs_imm1          $D27F (sub_matches_player2) {bytecode}, $02
  $8FF7  D8 08 90                   JUMPF_abs              $9008
  $8FFA  0A                         LOADL_quick   ; inline operand = 10
  $8FFB  7E                         ADD_qimm   ; inline operand = 14
  $8FFC  B0                         DEREF
  $8FFD  B3                         PUSHL
  $8FFE  09                         LOADL_quick   ; inline operand = 9
  $8FFF  B4                         POPR
  $9000  C6                         UCMPLT
  $9001  D8 08 90                   JUMPF_abs              $9008
  $9004  0A                         LOADL_quick   ; inline operand = 10
  $9005  7E                         ADD_qimm   ; inline operand = 14
  $9006  B0                         DEREF
  $9007  29                         STORE_quick   ; inline operand = 9
 >$9008  0B                         LOADL_quick   ; inline operand = 11
  $9009  D0                         INC
  $900A  2B                         STORE_quick   ; inline operand = 11
  $900B  0B                         LOADL_quick   ; inline operand = 11
  $900C  5B                         LOADR_qimm   ; inline operand = 11
  $900D  C6                         UCMPLT
  $900E  D7 D7 8F                   JUMPT_abs              $8FD7
  $9011  09                         LOADL_quick   ; inline operand = 9
  $9012  D0                         INC
  $9013  B3                         PUSHL
  $9014  E9 BF E3 02                CALL_abs_imm1          $E3BF {native}, $02
  $9018  79                         ADD_qimm   ; inline operand = 9
  $9019  CF                         RETURN

; ============================================================
; sub $901A   (frame_off=-2, body @ $901F)
; ============================================================
  $901F  AC CE 8F                   CALL_abs               $8FCE (player_popularity_income) {bytecode}
  $9022  2B                         STORE_quick   ; inline operand = 11
  $9023  3C                         PUSH_quick   ; inline operand = 12
  $9024  E9 81 D0 02                CALL_abs_imm1          $D081 (sub_matches_player) {bytecode}, $02
  $9028  D7 53 90                   JUMPT_abs              $9053
  $902B  0C                         LOADL_quick   ; inline operand = 12
  $902C  8F 16                      BYTE_ADD_imm1          +22
  $902E  B0                         DEREF
  $902F  D8 53 90                   JUMPF_abs              $9053
  $9032  8E 0F 27                   PUSH_imm2              $270F
  $9035  A5 F9 71                   BYTE_LOADL_abs         $71F9 (difficulty)
  $9038  1B                         LOADR_quick   ; inline operand = 11
  $9039  B5                         MULT
  $903A  B3                         PUSHL
  $903B  0C                         LOADL_quick   ; inline operand = 12
  $903C  76                         ADD_qimm   ; inline operand = 6
  $903D  B3                         PUSHL
  $903E  E9 63 E1 06                CALL_abs_imm1          $E163 (add_word_clamped) {bytecode}, $06
  $9042  8E 0F 27                   PUSH_imm2              $270F
  $9045  A5 F9 71                   BYTE_LOADL_abs         $71F9 (difficulty)
  $9048  D2                         LSHIFT1
  $9049  1B                         LOADR_quick   ; inline operand = 11
  $904A  B5                         MULT
  $904B  B3                         PUSHL
  $904C  0C                         LOADL_quick   ; inline operand = 12
  $904D  78                         ADD_qimm   ; inline operand = 8
  $904E  B3                         PUSHL
  $904F  E9 63 E1 06                CALL_abs_imm1          $E163 (add_word_clamped) {bytecode}, $06
 >$9053  CF                         RETURN

; ============================================================
; sub $9054   (frame_off=-4, body @ $9059)
; ============================================================
  $9059  0C                         LOADL_quick   ; inline operand = 12
  $905A  8F 16                      BYTE_ADD_imm1          +22
  $905C  B0                         DEREF
  $905D  73                         ADD_qimm   ; inline operand = 3
  $905E  D3                         BYTE_DEREF
  $905F  8B 12                      BYTE_LOADR_imm1        +18
  $9061  B5                         MULT
  $9062  8C 13 60                   LOADR_imm2             $6013 (char0_popularity)
  $9065  BB                         ADD
  $9066  B0                         DEREF
  $9067  5A                         LOADR_qimm   ; inline operand = 10
  $9068  B8                         UDIV
  $9069  B3                         PUSHL
  $906A  E9 BF E3 02                CALL_abs_imm1          $E3BF {native}, $02
  $906E  2B                         STORE_quick   ; inline operand = 11
  $906F  0C                         LOADL_quick   ; inline operand = 12
  $9070  8F 12                      BYTE_ADD_imm1          +18
  $9072  D3                         BYTE_DEREF
  $9073  B3                         PUSHL
  $9074  89 37                      BYTE_LOADL_imm1        +55
  $9076  B4                         POPR
  $9077  BC                         SUB
  $9078  B3                         PUSHL
  $9079  8D 10                      BYTE_PUSH_imm1         +16
  $907B  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $907F  8F 19                      BYTE_ADD_imm1          +25
  $9081  1B                         LOADR_quick   ; inline operand = 11
  $9082  BC                         SUB
  $9083  B4                         POPR
  $9084  B5                         MULT
  $9085  2A                         STORE_quick   ; inline operand = 10
  $9086  0D                         LOADL_quick   ; inline operand = 13
  $9087  1A                         LOADR_quick   ; inline operand = 10
  $9088  C9                         UCMPGE
  $9089  CF                         RETURN

; ============================================================
; sub $908A   (frame_off=-6, body @ $908F)
; ============================================================
  $908F  61                         PUSH_qimm   ; inline operand = 1
  $9090  61                         PUSH_qimm   ; inline operand = 1
  $9091  68                         PUSH_qimm   ; inline operand = 8
  $9092  6B                         PUSH_qimm   ; inline operand = 11
  $9093  62                         PUSH_qimm   ; inline operand = 2
  $9094  8E A5 A7                   PUSH_imm2              $A7A5
  $9097  8E F0 00                   PUSH_imm2              $00F0
  $909A  62                         PUSH_qimm   ; inline operand = 2
  $909B  E9 18 C1 10                CALL_abs_imm1          $C118 (call_in_bank) {native}, $10
  $909F  8E 3A B0                   PUSH_imm2              $B03A
  $90A2  E9 02 D6 02                CALL_abs_imm1          $D602 (load_palette) {bytecode}, $02
  $90A6  60                         PUSH_qimm   ; inline operand = 0
  $90A7  60                         PUSH_qimm   ; inline operand = 0
  $90A8  69                         PUSH_qimm   ; inline operand = 9
  $90A9  6A                         PUSH_qimm   ; inline operand = 10
  $90AA  68                         PUSH_qimm   ; inline operand = 8
  $90AB  6B                         PUSH_qimm   ; inline operand = 11
  $90AC  67                         PUSH_qimm   ; inline operand = 7
  $90AD  E9 3F EE 0E                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0E
  $90B1  8E F3 00                   PUSH_imm2              $00F3
  $90B4  8E F8 A8                   PUSH_imm2              $A8F8
  $90B7  8E C0 A8                   PUSH_imm2              $A8C0
  $90BA  67                         PUSH_qimm   ; inline operand = 7
  $90BB  68                         PUSH_qimm   ; inline operand = 8
  $90BC  69                         PUSH_qimm   ; inline operand = 9
  $90BD  6C                         PUSH_qimm   ; inline operand = 12
  $90BE  68                         PUSH_qimm   ; inline operand = 8
  $90BF  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $90C3  8E 41 B1                   PUSH_imm2              $B141
  $90C6  E9 B5 C7 02                CALL_abs_imm1          $C7B5 (render_text_2x) {bytecode}, $02
  $90CA  0C                         LOADL_quick   ; inline operand = 12
  $90CB  A8 CA 79                   STORE_abs              $79CA (map_focus)
  $90CE  AC 15 CF                   CALL_abs               $CF15 (msgbox_de5c) {bytecode}
  $90D1  0C                         LOADL_quick   ; inline operand = 12
  $90D2  8F 16                      BYTE_ADD_imm1          +22
  $90D4  B0                         DEREF
  $90D5  B3                         PUSHL
  $90D6  E9 B8 D1 02                CALL_abs_imm1          $D1B8 (load_char_record) {bytecode}, $02
  $90DA  B3                         PUSHL
  $90DB  8E 44 B1                   PUSH_imm2              $B144 (msg_brother_the_citizens_are_rioting)
  $90DE  E9 35 CF 04                CALL_abs_imm1          $CF35 (draw_titled_de64) {bytecode}, $04
  $90E2  AC 71 CE                   CALL_abs               $CE71 (confirm_dialog) {bytecode}
  $90E5  D7 F9 90                   JUMPT_abs              $90F9
  $90E8  40                         LOADL_qimm   ; inline operand = 0
  $90E9  A8 CA 79                   STORE_abs              $79CA (map_focus)
  $90EC  8E 42 A8                   PUSH_imm2              $A842
  $90EF  8E F0 00                   PUSH_imm2              $00F0
  $90F2  62                         PUSH_qimm   ; inline operand = 2
  $90F3  E9 18 C1 06                CALL_abs_imm1          $C118 (call_in_bank) {native}, $06
  $90F7  40                         LOADL_qimm   ; inline operand = 0
  $90F8  CF                         RETURN
 >$90F9  40                         LOADL_qimm   ; inline operand = 0
  $90FA  A8 CA 79                   STORE_abs              $79CA (map_focus)
  $90FD  AC 15 CF                   CALL_abs               $CF15 (msgbox_de5c) {bytecode}
  $9100  0C                         LOADL_quick   ; inline operand = 12
  $9101  76                         ADD_qimm   ; inline operand = 6
  $9102  B0                         DEREF
  $9103  50                         LOADR_qimm   ; inline operand = 0
  $9104  C7                         UCMPLE
  $9105  D8 24 91                   JUMPF_abs              $9124
  $9108  0C                         LOADL_quick   ; inline operand = 12
  $9109  78                         ADD_qimm   ; inline operand = 8
  $910A  B0                         DEREF
  $910B  50                         LOADR_qimm   ; inline operand = 0
  $910C  C7                         UCMPLE
  $910D  D8 24 91                   JUMPF_abs              $9124
  $9110  8E 8E B1                   PUSH_imm2              $B18E (msg_there_is_nothing_to_give)
  $9113  E9 8B CF 02                CALL_abs_imm1          $CF8B (draw_label_de6c) {bytecode}, $02
  $9117  8E 42 A8                   PUSH_imm2              $A842
  $911A  8E F0 00                   PUSH_imm2              $00F0
  $911D  62                         PUSH_qimm   ; inline operand = 2
  $911E  E9 18 C1 06                CALL_abs_imm1          $C118 (call_in_bank) {native}, $06
  $9122  40                         LOADL_qimm   ; inline operand = 0
  $9123  CF                         RETURN
 >$9124  AC 15 CF                   CALL_abs               $CF15 (msgbox_de5c) {bytecode}
  $9127  8E F4 B0                   PUSH_imm2              $B0F4 (msg_gold_foodgive_which)
  $912A  E9 8B CF 02                CALL_abs_imm1          $CF8B (draw_label_de6c) {bytecode}, $02
  $912E  61                         PUSH_qimm   ; inline operand = 1
  $912F  60                         PUSH_qimm   ; inline operand = 0
  $9130  66                         PUSH_qimm   ; inline operand = 6
  $9131  8D 16                      BYTE_PUSH_imm1         +22
  $9133  63                         PUSH_qimm   ; inline operand = 3
  $9134  62                         PUSH_qimm   ; inline operand = 2
  $9135  8E 86 A4                   PUSH_imm2              $A486
  $9138  8E F0 00                   PUSH_imm2              $00F0
  $913B  62                         PUSH_qimm   ; inline operand = 2
  $913C  E9 18 C1 12                CALL_abs_imm1          $C118 (call_in_bank) {native}, $12
  $9140  2B                         STORE_quick   ; inline operand = 11
  $9141  0B                         LOADL_quick   ; inline operand = 11
  $9142  8B FF                      BYTE_LOADR_imm1        -1
  $9144  C0                         CMPEQ
  $9145  D7 24 91                   JUMPT_abs              $9124
  $9148  0B                         LOADL_quick   ; inline operand = 11
  $9149  51                         LOADR_qimm   ; inline operand = 1
  $914A  C0                         CMPEQ
  $914B  D8 53 91                   JUMPF_abs              $9153
  $914E  0C                         LOADL_quick   ; inline operand = 12
  $914F  76                         ADD_qimm   ; inline operand = 6
  $9150  D6 55 91                   JUMP_abs               $9155
 >$9153  0C                         LOADL_quick   ; inline operand = 12
  $9154  78                         ADD_qimm   ; inline operand = 8
 >$9155  29                         STORE_quick   ; inline operand = 9
 >$9156  AC 15 CF                   CALL_abs               $CF15 (msgbox_de5c) {bytecode}
  $9159  0B                         LOADL_quick   ; inline operand = 11
  $915A  D1                         DEC
  $915B  D2                         LSHIFT1
  $915C  8C 15 B1                   LOADR_imm2             $B115 (tbl_incite_str)
  $915F  BB                         ADD
  $9160  B0                         DEREF
  $9161  B3                         PUSHL
  $9162  E9 8B CF 02                CALL_abs_imm1          $CF8B (draw_label_de6c) {bytecode}, $02
  $9166  09                         LOADL_quick   ; inline operand = 9
  $9167  B0                         DEREF
  $9168  B3                         PUSHL
  $9169  61                         PUSH_qimm   ; inline operand = 1
  $916A  8E 32 B1                   PUSH_imm2              $B132 (msg_give_how_much)
  $916D  E9 F4 CD 06                CALL_abs_imm1          $CDF4 (prompt_number) {bytecode}, $06
  $9171  2A                         STORE_quick   ; inline operand = 10
  $9172  0A                         LOADL_quick   ; inline operand = 10
  $9173  8B FF                      BYTE_LOADR_imm1        -1
  $9175  C0                         CMPEQ
  $9176  D7 56 91                   JUMPT_abs              $9156
  $9179  3A                         PUSH_quick   ; inline operand = 10
  $917A  39                         PUSH_quick   ; inline operand = 9
  $917B  E9 75 E1 04                CALL_abs_imm1          $E175 (sub_word_saturating) {bytecode}, $04
  $917F  0B                         LOADL_quick   ; inline operand = 11
  $9180  52                         LOADR_qimm   ; inline operand = 2
  $9181  C0                         CMPEQ
  $9182  D8 96 91                   JUMPF_abs              $9196
  $9185  8E E8 03                   PUSH_imm2              $03E8
  $9188  0C                         LOADL_quick   ; inline operand = 12
  $9189  7E                         ADD_qimm   ; inline operand = 14
  $918A  D3                         BYTE_DEREF
  $918B  8F 32                      BYTE_ADD_imm1          +50
  $918D  55                         LOADR_qimm   ; inline operand = 5
  $918E  B5                         MULT
  $918F  B3                         PUSHL
  $9190  3A                         PUSH_quick   ; inline operand = 10
  $9191  E9 3F E1 06                CALL_abs_imm1          $E13F (muldiv) {bytecode}, $06
  $9195  2A                         STORE_quick   ; inline operand = 10
 >$9196  8E 42 A8                   PUSH_imm2              $A842
  $9199  8E F0 00                   PUSH_imm2              $00F0
  $919C  62                         PUSH_qimm   ; inline operand = 2
  $919D  E9 18 C1 06                CALL_abs_imm1          $C118 (call_in_bank) {native}, $06
  $91A1  3A                         PUSH_quick   ; inline operand = 10
  $91A2  3C                         PUSH_quick   ; inline operand = 12
  $91A3  E9 54 90 04                CALL_abs_imm1          $9054 (roll_incite_success) {bytecode}, $04
  $91A7  CF                         RETURN

; ============================================================
; sub $91A8   (frame_off=-4, body @ $91AD)
; ============================================================
  $91AD  0C                         LOADL_quick   ; inline operand = 12
  $91AE  7F                         ADD_qimm   ; inline operand = 15
  $91AF  2B                         STORE_quick   ; inline operand = 11
  $91B0  0B                         LOADL_quick   ; inline operand = 11
  $91B1  73                         ADD_qimm   ; inline operand = 3
  $91B2  D3                         BYTE_DEREF
  $91B3  B3                         PUSHL
  $91B4  89 37                      BYTE_LOADL_imm1        +55
  $91B6  B4                         POPR
  $91B7  BC                         SUB
  $91B8  8B 1E                      BYTE_LOADR_imm1        +30
  $91BA  B5                         MULT
  $91BB  2A                         STORE_quick   ; inline operand = 10
  $91BC  0C                         LOADL_quick   ; inline operand = 12
  $91BD  76                         ADD_qimm   ; inline operand = 6
  $91BE  B0                         DEREF
  $91BF  1A                         LOADR_quick   ; inline operand = 10
  $91C0  C9                         UCMPGE
  $91C1  D8 E2 91                   JUMPF_abs              $91E2
  $91C4  3A                         PUSH_quick   ; inline operand = 10
  $91C5  0C                         LOADL_quick   ; inline operand = 12
  $91C6  76                         ADD_qimm   ; inline operand = 6
  $91C7  B3                         PUSHL
  $91C8  E9 75 E1 04                CALL_abs_imm1          $E175 (sub_word_saturating) {bytecode}, $04
  $91CC  8D 64                      BYTE_PUSH_imm1         +100
  $91CE  66                         PUSH_qimm   ; inline operand = 6
  $91CF  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $91D3  B3                         PUSHL
  $91D4  0B                         LOADL_quick   ; inline operand = 11
  $91D5  73                         ADD_qimm   ; inline operand = 3
  $91D6  B3                         PUSHL
  $91D7  E9 29 E2 06                CALL_abs_imm1          $E229 (add_byte_clamped) {bytecode}, $06
  $91DB  3A                         PUSH_quick   ; inline operand = 10
  $91DC  3C                         PUSH_quick   ; inline operand = 12
  $91DD  E9 54 90 04                CALL_abs_imm1          $9054 (roll_incite_success) {bytecode}, $04
  $91E1  CF                         RETURN
 >$91E2  0C                         LOADL_quick   ; inline operand = 12
  $91E3  7E                         ADD_qimm   ; inline operand = 14
  $91E4  D3                         BYTE_DEREF
  $91E5  8F 32                      BYTE_ADD_imm1          +50
  $91E7  55                         LOADR_qimm   ; inline operand = 5
  $91E8  B5                         MULT
  $91E9  B3                         PUSHL
  $91EA  8E 30 75                   PUSH_imm2              $7530
  $91ED  0B                         LOADL_quick   ; inline operand = 11
  $91EE  73                         ADD_qimm   ; inline operand = 3
  $91EF  D3                         BYTE_DEREF
  $91F0  B3                         PUSHL
  $91F1  89 37                      BYTE_LOADL_imm1        +55
  $91F3  B4                         POPR
  $91F4  BC                         SUB
  $91F5  B3                         PUSHL
  $91F6  E9 3F E1 06                CALL_abs_imm1          $E13F (muldiv) {bytecode}, $06
  $91FA  2A                         STORE_quick   ; inline operand = 10
  $91FB  0C                         LOADL_quick   ; inline operand = 12
  $91FC  78                         ADD_qimm   ; inline operand = 8
  $91FD  B0                         DEREF
  $91FE  1A                         LOADR_quick   ; inline operand = 10
  $91FF  C9                         UCMPGE
  $9200  D8 21 92                   JUMPF_abs              $9221
  $9203  3A                         PUSH_quick   ; inline operand = 10
  $9204  0C                         LOADL_quick   ; inline operand = 12
  $9205  78                         ADD_qimm   ; inline operand = 8
  $9206  B3                         PUSHL
  $9207  E9 75 E1 04                CALL_abs_imm1          $E175 (sub_word_saturating) {bytecode}, $04
  $920B  8D 64                      BYTE_PUSH_imm1         +100
  $920D  66                         PUSH_qimm   ; inline operand = 6
  $920E  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $9212  B3                         PUSHL
  $9213  0B                         LOADL_quick   ; inline operand = 11
  $9214  73                         ADD_qimm   ; inline operand = 3
  $9215  B3                         PUSHL
  $9216  E9 29 E2 06                CALL_abs_imm1          $E229 (add_byte_clamped) {bytecode}, $06
  $921A  3A                         PUSH_quick   ; inline operand = 10
  $921B  3C                         PUSH_quick   ; inline operand = 12
  $921C  E9 54 90 04                CALL_abs_imm1          $9054 (roll_incite_success) {bytecode}, $04
  $9220  CF                         RETURN
 >$9221  40                         LOADL_qimm   ; inline operand = 0
  $9222  CF                         RETURN

; ============================================================
; sub $9223   (frame_off=-2, body @ $9228)
; ============================================================
  $9228  0C                         LOADL_quick   ; inline operand = 12
  $9229  8F 16                      BYTE_ADD_imm1          +22
  $922B  B0                         DEREF
  $922C  2B                         STORE_quick   ; inline operand = 11
  $922D  3C                         PUSH_quick   ; inline operand = 12
  $922E  E9 81 D0 02                CALL_abs_imm1          $D081 (sub_matches_player) {bytecode}, $02
  $9232  D8 59 92                   JUMPF_abs              $9259
  $9235  0B                         LOADL_quick   ; inline operand = 11
  $9236  8F 11                      BYTE_ADD_imm1          +17
  $9238  D3                         BYTE_DEREF
  $9239  8B 3F                      BYTE_LOADR_imm1        +63
  $923B  DA                         AND
  $923C  53                         LOADR_qimm   ; inline operand = 3
  $923D  C0                         CMPEQ
  $923E  D7 5D 92                   JUMPT_abs              $925D
  $9241  0B                         LOADL_quick   ; inline operand = 11
  $9242  8F 11                      BYTE_ADD_imm1          +17
  $9244  D3                         BYTE_DEREF
  $9245  8B 3F                      BYTE_LOADR_imm1        +63
  $9247  DA                         AND
  $9248  56                         LOADR_qimm   ; inline operand = 6
  $9249  C0                         CMPEQ
  $924A  D7 5D 92                   JUMPT_abs              $925D
  $924D  0B                         LOADL_quick   ; inline operand = 11
  $924E  8F 11                      BYTE_ADD_imm1          +17
  $9250  D3                         BYTE_DEREF
  $9251  8B 3F                      BYTE_LOADR_imm1        +63
  $9253  DA                         AND
  $9254  57                         LOADR_qimm   ; inline operand = 7
  $9255  C0                         CMPEQ
  $9256  D7 5D 92                   JUMPT_abs              $925D
 >$9259  40                         LOADL_qimm   ; inline operand = 0
  $925A  D6 5E 92                   JUMP_abs               $925E
 >$925D  41                         LOADL_qimm   ; inline operand = 1
 >$925E  CF                         RETURN

; ============================================================
; sub $925F   (frame_off=-2, body @ $9264)
; ============================================================
  $9264  0C                         LOADL_quick   ; inline operand = 12
  $9265  75                         ADD_qimm   ; inline operand = 5
  $9266  D3                         BYTE_DEREF
  $9267  8B 14                      BYTE_LOADR_imm1        +20
  $9269  C7                         UCMPLE
  $926A  D8 EC 92                   JUMPF_abs              $92EC
  $926D  8D 1E                      BYTE_PUSH_imm1         +30
  $926F  E9 97 DC 02                CALL_abs_imm1          $DC97 (roll_percent) {bytecode}, $02
  $9273  D8 EC 92                   JUMPF_abs              $92EC
  $9276  0C                         LOADL_quick   ; inline operand = 12
  $9277  74                         ADD_qimm   ; inline operand = 4
  $9278  D3                         BYTE_DEREF
  $9279  8B 18                      BYTE_LOADR_imm1        +24
  $927B  B5                         MULT
  $927C  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $927F  BB                         ADD
  $9280  2B                         STORE_quick   ; inline operand = 11
  $9281  AC F5 CE                   CALL_abs               $CEF5 (msgbox_de54) {bytecode}
  $9284  0C                         LOADL_quick   ; inline operand = 12
  $9285  74                         ADD_qimm   ; inline operand = 4
  $9286  D3                         BYTE_DEREF
  $9287  D0                         INC
  $9288  B3                         PUSHL
  $9289  3C                         PUSH_quick   ; inline operand = 12
  $928A  E9 B8 D1 02                CALL_abs_imm1          $D1B8 (load_char_record) {bytecode}, $02
  $928E  B3                         PUSHL
  $928F  8E AA B1                   PUSH_imm2              $B1AA (msg_s_ofprefecture_got_caught_ina)
  $9292  E9 35 CF 06                CALL_abs_imm1          $CF35 (draw_titled_de64) {bytecode}, $06
  $9296  8D 20                      BYTE_PUSH_imm1         +32
  $9298  3C                         PUSH_quick   ; inline operand = 12
  $9299  E9 18 D2 04                CALL_abs_imm1          $D218 (set_officer_type) {bytecode}, $04
  $929D  3C                         PUSH_quick   ; inline operand = 12
  $929E  3B                         PUSH_quick   ; inline operand = 11
  $929F  E9 64 D9 04                CALL_abs_imm1          $D964 (try_unlink_0) {bytecode}, $04
  $92A3  8D 7F                      BYTE_PUSH_imm1         +127
  $92A5  0C                         LOADL_quick   ; inline operand = 12
  $92A6  8F 11                      BYTE_ADD_imm1          +17
  $92A8  B4                         POPR
  $92A9  B3                         PUSHL
  $92AA  D3                         BYTE_DEREF
  $92AB  DA                         AND
  $92AC  D4                         BYTE_POPSTORE
  $92AD  0C                         LOADL_quick   ; inline operand = 12
  $92AE  74                         ADD_qimm   ; inline operand = 4
  $92AF  D3                         BYTE_DEREF
  $92B0  8C C6 7A                   LOADR_imm2             $7AC6
  $92B3  BB                         ADD
  $92B4  B3                         PUSHL
  $92B5  D3                         BYTE_DEREF
  $92B6  D1                         DEC
  $92B7  D4                         BYTE_POPSTORE
  $92B8  0C                         LOADL_quick   ; inline operand = 12
  $92B9  8F 10                      BYTE_ADD_imm1          +16
  $92BB  D3                         BYTE_DEREF
  $92BC  B3                         PUSHL
  $92BD  0C                         LOADL_quick   ; inline operand = 12
  $92BE  74                         ADD_qimm   ; inline operand = 4
  $92BF  D3                         BYTE_DEREF
  $92C0  D2                         LSHIFT1
  $92C1  8C 28 7B                   LOADR_imm2             $7B28
  $92C4  BB                         ADD
  $92C5  B4                         POPR
  $92C6  B3                         PUSHL
  $92C7  B0                         DEREF
  $92C8  BC                         SUB
  $92C9  B1                         POPSTORE
  $92CA  0C                         LOADL_quick   ; inline operand = 12
  $92CB  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $92CE  BC                         SUB
  $92CF  8B 12                      BYTE_LOADR_imm1        +18
  $92D1  B8                         UDIV
  $92D2  8C 8A 7B                   LOADR_imm2             $7B8A
  $92D5  BB                         ADD
  $92D6  B3                         PUSHL
  $92D7  8A FF 00                   LOADL_imm2             $00FF
  $92DA  D4                         BYTE_POPSTORE
  $92DB  62                         PUSH_qimm   ; inline operand = 2
  $92DC  E9 5A D6 02                CALL_abs_imm1          $D65A (delay_abortable) {bytecode}, $02
  $92E0  3B                         PUSH_quick   ; inline operand = 11
  $92E1  8E 2F A2                   PUSH_imm2              $A22F
  $92E4  8E F0 00                   PUSH_imm2              $00F0
  $92E7  62                         PUSH_qimm   ; inline operand = 2
  $92E8  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
 >$92EC  CF                         RETURN

; ============================================================
; sub $92ED   (frame_off=-10, body @ $92F2)
; ============================================================
  $92F2  8A 47 79                   LOADL_imm2             $7947 (officer_list_buf)
  $92F5  2A                         STORE_quick   ; inline operand = 10
  $92F6  8E FC D2                   PUSH_imm2              $D2FC (deref_word)
  $92F9  3A                         PUSH_quick   ; inline operand = 10
  $92FA  3C                         PUSH_quick   ; inline operand = 12
  $92FB  E9 5B D4 06                CALL_abs_imm1          $D45B (build_officer_list) {bytecode}, $06
  $92FF  28                         STORE_quick   ; inline operand = 8
  $9300  40                         LOADL_qimm   ; inline operand = 0
  $9301  D6 29 93                   JUMP_abs               $9329
 >$9304  0A                         LOADL_quick   ; inline operand = 10
  $9305  B0                         DEREF
  $9306  27                         STORE_quick   ; inline operand = 7
  $9307  07                         LOADL_quick   ; inline operand = 7
  $9308  8F 11                      BYTE_ADD_imm1          +17
  $930A  D3                         BYTE_DEREF
  $930B  8B 3F                      BYTE_LOADR_imm1        +63
  $930D  DA                         AND
  $930E  53                         LOADR_qimm   ; inline operand = 3
  $930F  C0                         CMPEQ
  $9310  D7 24 93                   JUMPT_abs              $9324
  $9313  07                         LOADL_quick   ; inline operand = 7
  $9314  8F 11                      BYTE_ADD_imm1          +17
  $9316  D3                         BYTE_DEREF
  $9317  8B 3F                      BYTE_LOADR_imm1        +63
  $9319  DA                         AND
  $931A  D8 24 93                   JUMPF_abs              $9324
  $931D  0A                         LOADL_quick   ; inline operand = 10
  $931E  B0                         DEREF
  $931F  B3                         PUSHL
  $9320  E9 5F 92 02                CALL_abs_imm1          $925F (officer_starve_desert) {bytecode}, $02
 >$9324  0A                         LOADL_quick   ; inline operand = 10
  $9325  72                         ADD_qimm   ; inline operand = 2
  $9326  2A                         STORE_quick   ; inline operand = 10
  $9327  0B                         LOADL_quick   ; inline operand = 11
  $9328  D0                         INC
 >$9329  2B                         STORE_quick   ; inline operand = 11
  $932A  0B                         LOADL_quick   ; inline operand = 11
  $932B  18                         LOADR_quick   ; inline operand = 8
  $932C  C6                         UCMPLT
  $932D  D7 04 93                   JUMPT_abs              $9304
  $9330  CF                         RETURN

; ============================================================
; sub $9331   (frame_off=-2, body @ $9336)
; ============================================================
  $9336  AC 15 CF                   CALL_abs               $CF15 (msgbox_de5c) {bytecode}
  $9339  3C                         PUSH_quick   ; inline operand = 12
  $933A  E9 23 92 02                CALL_abs_imm1          $9223 (is_player_leader) {bytecode}, $02
  $933E  D8 94 93                   JUMPF_abs              $9394
  $9341  61                         PUSH_qimm   ; inline operand = 1
  $9342  61                         PUSH_qimm   ; inline operand = 1
  $9343  68                         PUSH_qimm   ; inline operand = 8
  $9344  6B                         PUSH_qimm   ; inline operand = 11
  $9345  62                         PUSH_qimm   ; inline operand = 2
  $9346  8E A5 A7                   PUSH_imm2              $A7A5
  $9349  8E F0 00                   PUSH_imm2              $00F0
  $934C  62                         PUSH_qimm   ; inline operand = 2
  $934D  E9 18 C1 10                CALL_abs_imm1          $C118 (call_in_bank) {native}, $10
  $9351  8E 3A B0                   PUSH_imm2              $B03A
  $9354  E9 02 D6 02                CALL_abs_imm1          $D602 (load_palette) {bytecode}, $02
  $9358  60                         PUSH_qimm   ; inline operand = 0
  $9359  60                         PUSH_qimm   ; inline operand = 0
  $935A  69                         PUSH_qimm   ; inline operand = 9
  $935B  6A                         PUSH_qimm   ; inline operand = 10
  $935C  68                         PUSH_qimm   ; inline operand = 8
  $935D  6B                         PUSH_qimm   ; inline operand = 11
  $935E  67                         PUSH_qimm   ; inline operand = 7
  $935F  E9 3F EE 0E                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0E
  $9363  8E F3 00                   PUSH_imm2              $00F3
  $9366  8E 68 A9                   PUSH_imm2              $A968
  $9369  8E 30 A9                   PUSH_imm2              $A930
  $936C  67                         PUSH_qimm   ; inline operand = 7
  $936D  68                         PUSH_qimm   ; inline operand = 8
  $936E  69                         PUSH_qimm   ; inline operand = 9
  $936F  6C                         PUSH_qimm   ; inline operand = 12
  $9370  68                         PUSH_qimm   ; inline operand = 8
  $9371  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $9375  0C                         LOADL_quick   ; inline operand = 12
  $9376  8F 16                      BYTE_ADD_imm1          +22
  $9378  B0                         DEREF
  $9379  B3                         PUSHL
  $937A  E9 B8 D1 02                CALL_abs_imm1          $D1B8 (load_char_record) {bytecode}, $02
  $937E  B3                         PUSHL
  $937F  8E DE B1                   PUSH_imm2              $B1DE (msg_brother_a_terrible_riot_hasoccurred)
  $9382  E9 35 CF 04                CALL_abs_imm1          $CF35 (draw_titled_de64) {bytecode}, $04
  $9386  8E 42 A8                   PUSH_imm2              $A842
  $9389  8E F0 00                   PUSH_imm2              $00F0
  $938C  62                         PUSH_qimm   ; inline operand = 2
  $938D  E9 18 C1 06                CALL_abs_imm1          $C118 (call_in_bank) {native}, $06
  $9391  D6 A5 93                   JUMP_abs               $93A5
 >$9394  0C                         LOADL_quick   ; inline operand = 12
  $9395  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $9398  BC                         SUB
  $9399  8B 18                      BYTE_LOADR_imm1        +24
  $939B  B8                         UDIV
  $939C  D0                         INC
  $939D  B3                         PUSHL
  $939E  8E 0A B2                   PUSH_imm2              $B20A (msg_a_riot_seems_to_havebroken)
  $93A1  E9 35 CF 04                CALL_abs_imm1          $CF35 (draw_titled_de64) {bytecode}, $04
 >$93A5  0C                         LOADL_quick   ; inline operand = 12
  $93A6  8F 16                      BYTE_ADD_imm1          +22
  $93A8  B0                         DEREF
  $93A9  2B                         STORE_quick   ; inline operand = 11
  $93AA  0C                         LOADL_quick   ; inline operand = 12
  $93AB  8F 12                      BYTE_ADD_imm1          +18
  $93AD  B3                         PUSHL
  $93AE  8D 10                      BYTE_PUSH_imm1         +16
  $93B0  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $93B4  8F 14                      BYTE_ADD_imm1          +20
  $93B6  D4                         BYTE_POPSTORE
  $93B7  0B                         LOADL_quick   ; inline operand = 11
  $93B8  73                         ADD_qimm   ; inline operand = 3
  $93B9  D3                         BYTE_DEREF
  $93BA  8B 12                      BYTE_LOADR_imm1        +18
  $93BC  B5                         MULT
  $93BD  8C 16 60                   LOADR_imm2             $6016
  $93C0  BB                         ADD
  $93C1  D3                         BYTE_DEREF
  $93C2  8B 3F                      BYTE_LOADR_imm1        +63
  $93C4  DA                         AND
  $93C5  D8 D8 93                   JUMPF_abs              $93D8
  $93C8  6C                         PUSH_qimm   ; inline operand = 12
  $93C9  0B                         LOADL_quick   ; inline operand = 11
  $93CA  73                         ADD_qimm   ; inline operand = 3
  $93CB  D3                         BYTE_DEREF
  $93CC  8B 12                      BYTE_LOADR_imm1        +18
  $93CE  B5                         MULT
  $93CF  8C 13 60                   LOADR_imm2             $6013 (char0_popularity)
  $93D2  BB                         ADD
  $93D3  B3                         PUSHL
  $93D4  E9 75 E1 04                CALL_abs_imm1          $E175 (sub_word_saturating) {bytecode}, $04
 >$93D8  3C                         PUSH_quick   ; inline operand = 12
  $93D9  E9 ED 92 02                CALL_abs_imm1          $92ED (prefecture_desertion_check) {bytecode}, $02
  $93DD  CF                         RETURN

; ============================================================
; sub $93DE   (frame_off=-6, body @ $93E3)
; ============================================================
  $93E3  0C                         LOADL_quick   ; inline operand = 12
  $93E4  8F 16                      BYTE_ADD_imm1          +22
  $93E6  B0                         DEREF
  $93E7  D8 FB 93                   JUMPF_abs              $93FB
  $93EA  0C                         LOADL_quick   ; inline operand = 12
  $93EB  8F 12                      BYTE_ADD_imm1          +18
  $93ED  D3                         BYTE_DEREF
  $93EE  8B 28                      BYTE_LOADR_imm1        +40
  $93F0  C9                         UCMPGE
  $93F1  D8 FB 93                   JUMPF_abs              $93FB
  $93F4  0C                         LOADL_quick   ; inline operand = 12
  $93F5  8F 16                      BYTE_ADD_imm1          +22
  $93F7  B0                         DEREF
  $93F8  D7 FC 93                   JUMPT_abs              $93FC
 >$93FB  CF                         RETURN
 >$93FC  0C                         LOADL_quick   ; inline operand = 12
  $93FD  7F                         ADD_qimm   ; inline operand = 15
  $93FE  2A                         STORE_quick   ; inline operand = 10
  $93FF  0A                         LOADL_quick   ; inline operand = 10
  $9400  73                         ADD_qimm   ; inline operand = 3
  $9401  D3                         BYTE_DEREF
  $9402  8B 37                      BYTE_LOADR_imm1        +55
  $9404  C6                         UCMPLT
  $9405  D8 60 94                   JUMPF_abs              $9460
  $9408  0A                         LOADL_quick   ; inline operand = 10
  $9409  73                         ADD_qimm   ; inline operand = 3
  $940A  D3                         BYTE_DEREF
  $940B  B3                         PUSHL
  $940C  89 3C                      BYTE_LOADL_imm1        +60
  $940E  B4                         POPR
  $940F  BC                         SUB
  $9410  B3                         PUSHL
  $9411  E9 97 DC 02                CALL_abs_imm1          $DC97 (roll_percent) {bytecode}, $02
  $9415  D8 60 94                   JUMPF_abs              $9460
  $9418  0C                         LOADL_quick   ; inline operand = 12
  $9419  8F 16                      BYTE_ADD_imm1          +22
  $941B  B0                         DEREF
  $941C  29                         STORE_quick   ; inline operand = 9
  $941D  3C                         PUSH_quick   ; inline operand = 12
  $941E  E9 23 92 02                CALL_abs_imm1          $9223 (is_player_leader) {bytecode}, $02
  $9422  D8 2D 94                   JUMPF_abs              $942D
  $9425  3C                         PUSH_quick   ; inline operand = 12
  $9426  E9 8A 90 02                CALL_abs_imm1          $908A (player_incite_citizens) {bytecode}, $02
  $942A  D6 32 94                   JUMP_abs               $9432
 >$942D  3C                         PUSH_quick   ; inline operand = 12
  $942E  E9 A8 91 02                CALL_abs_imm1          $91A8 (ai_incite_citizens) {bytecode}, $02
 >$9432  2B                         STORE_quick   ; inline operand = 11
  $9433  0B                         LOADL_quick   ; inline operand = 11
  $9434  D8 5B 94                   JUMPF_abs              $945B
  $9437  3C                         PUSH_quick   ; inline operand = 12
  $9438  E9 23 92 02                CALL_abs_imm1          $9223 (is_player_leader) {bytecode}, $02
  $943C  D8 49 94                   JUMPF_abs              $9449
  $943F  AC 15 CF                   CALL_abs               $CF15 (msgbox_de5c) {bytecode}
  $9442  8E 3E B2                   PUSH_imm2              $B23E (msg_it_looks_like_we_wereable)
  $9445  E9 8B CF 02                CALL_abs_imm1          $CF8B (draw_label_de6c) {bytecode}, $02
 >$9449  8D 64                      BYTE_PUSH_imm1         +100
  $944B  66                         PUSH_qimm   ; inline operand = 6
  $944C  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $9450  B3                         PUSHL
  $9451  0A                         LOADL_quick   ; inline operand = 10
  $9452  73                         ADD_qimm   ; inline operand = 3
  $9453  B3                         PUSHL
  $9454  E9 29 E2 06                CALL_abs_imm1          $E229 (add_byte_clamped) {bytecode}, $06
  $9458  D6 60 94                   JUMP_abs               $9460
 >$945B  3C                         PUSH_quick   ; inline operand = 12
  $945C  E9 31 93 02                CALL_abs_imm1          $9331 (prefecture_revolt) {bytecode}, $02
 >$9460  CF                         RETURN

; ============================================================
; sub $9461   (frame_off=-4, body @ $9466)
; ============================================================
  $9466  8A 05 60                   LOADL_imm2             $6005 (char_array)
  $9469  2B                         STORE_quick   ; inline operand = 11
  $946A  8A FF 00                   LOADL_imm2             $00FF
  $946D  2A                         STORE_quick   ; inline operand = 10
 >$946E  0B                         LOADL_quick   ; inline operand = 11
  $946F  8F 11                      BYTE_ADD_imm1          +17
  $9471  D3                         BYTE_DEREF
  $9472  8B 20                      BYTE_LOADR_imm1        +32
  $9474  DA                         AND
  $9475  D8 95 94                   JUMPF_abs              $9495
  $9478  0B                         LOADL_quick   ; inline operand = 11
  $9479  8F 11                      BYTE_ADD_imm1          +17
  $947B  D3                         BYTE_DEREF
  $947C  8C 80 00                   LOADR_imm2             $0080
  $947F  DA                         AND
  $9480  D8 95 94                   JUMPF_abs              $9495
  $9483  3B                         PUSH_quick   ; inline operand = 11
  $9484  E9 C5 AB 02                CALL_abs_imm1          $ABC5 (officer_wander) {native}, $02
  $9488  3B                         PUSH_quick   ; inline operand = 11
  $9489  E9 39 AE 02                CALL_abs_imm1          $AE39 (wanderer_joins) {native}, $02
  $948D  D7 95 94                   JUMPT_abs              $9495
  $9490  3B                         PUSH_quick   ; inline operand = 11
  $9491  E9 30 AF 02                CALL_abs_imm1          $AF30 (officer_becomes_prisoner) {native}, $02
 >$9495  0B                         LOADL_quick   ; inline operand = 11
  $9496  8F 12                      BYTE_ADD_imm1          +18
  $9498  2B                         STORE_quick   ; inline operand = 11
  $9499  0A                         LOADL_quick   ; inline operand = 10
  $949A  D1                         DEC
  $949B  2A                         STORE_quick   ; inline operand = 10
  $949C  0A                         LOADL_quick   ; inline operand = 10
  $949D  D7 6E 94                   JUMPT_abs              $946E
  $94A0  CF                         RETURN

; ============================================================
; sub $94A1   (frame_off=-4, body @ $94A6)
; ============================================================
  $94A6  8A 3A 73                   LOADL_imm2             $733A (prefecture_array)
  $94A9  2B                         STORE_quick   ; inline operand = 11
  $94AA  89 31                      BYTE_LOADL_imm1        +49
  $94AC  2A                         STORE_quick   ; inline operand = 10
 >$94AD  8E BF 00                   PUSH_imm2              $00BF
  $94B0  0B                         LOADL_quick   ; inline operand = 11
  $94B1  8F 15                      BYTE_ADD_imm1          +21
  $94B3  B4                         POPR
  $94B4  B3                         PUSHL
  $94B5  D3                         BYTE_DEREF
  $94B6  DA                         AND
  $94B7  D4                         BYTE_POPSTORE
  $94B8  0B                         LOADL_quick   ; inline operand = 11
  $94B9  8F 18                      BYTE_ADD_imm1          +24
  $94BB  2B                         STORE_quick   ; inline operand = 11
  $94BC  0A                         LOADL_quick   ; inline operand = 10
  $94BD  D1                         DEC
  $94BE  2A                         STORE_quick   ; inline operand = 10
  $94BF  0A                         LOADL_quick   ; inline operand = 10
  $94C0  D7 AD 94                   JUMPT_abs              $94AD
  $94C3  CF                         RETURN

; ============================================================
; sub $94C4   (frame_off=-7, body @ $94C9)
; ============================================================
  $94C9  8A 6F 72                   LOADL_imm2             $726F
  $94CC  2B                         STORE_quick   ; inline operand = 11
  $94CD  40                         LOADL_qimm   ; inline operand = 0
  $94CE  29                         STORE_quick   ; inline operand = 9
  $94CF  8A FF 00                   LOADL_imm2             $00FF
  $94D2  A2 F9 FF                   BYTE_STORE_far         $FFF9
  $94D5  40                         LOADL_qimm   ; inline operand = 0
  $94D6  2A                         STORE_quick   ; inline operand = 10
 >$94D7  0B                         LOADL_quick   ; inline operand = 11
  $94D8  B0                         DEREF
  $94D9  B3                         PUSHL
  $94DA  09                         LOADL_quick   ; inline operand = 9
  $94DB  B4                         POPR
  $94DC  C6                         UCMPLT
  $94DD  D8 EC 94                   JUMPF_abs              $94EC
  $94E0  0A                         LOADL_quick   ; inline operand = 10
  $94E1  8C 38 72                   LOADR_imm2             $7238
  $94E4  BB                         ADD
  $94E5  D3                         BYTE_DEREF
  $94E6  A2 F9 FF                   BYTE_STORE_far         $FFF9
  $94E9  0B                         LOADL_quick   ; inline operand = 11
  $94EA  B0                         DEREF
  $94EB  29                         STORE_quick   ; inline operand = 9
 >$94EC  0B                         LOADL_quick   ; inline operand = 11
  $94ED  72                         ADD_qimm   ; inline operand = 2
  $94EE  2B                         STORE_quick   ; inline operand = 11
  $94EF  0A                         LOADL_quick   ; inline operand = 10
  $94F0  D0                         INC
  $94F1  2A                         STORE_quick   ; inline operand = 10
  $94F2  0A                         LOADL_quick   ; inline operand = 10
  $94F3  5B                         LOADR_qimm   ; inline operand = 11
  $94F4  C6                         UCMPLT
  $94F5  D7 D7 94                   JUMPT_abs              $94D7
  $94F8  A0 F9 FF                   BYTE_LOADL_far         $FFF9
  $94FB  8C FF 00                   LOADR_imm2             $00FF
  $94FE  C0                         CMPEQ
  $94FF  D8 04 95                   JUMPF_abs              $9504
  $9502  40                         LOADL_qimm   ; inline operand = 0
  $9503  CF                         RETURN
 >$9504  A0 F9 FF                   BYTE_LOADL_far         $FFF9
  $9507  8B 12                      BYTE_LOADR_imm1        +18
  $9509  B5                         MULT
  $950A  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $950D  BB                         ADD
  $950E  CF                         RETURN

; ============================================================
; sub $950F   (frame_off=-7, body @ $9514)
; ============================================================
  $9514  AC C4 94                   CALL_abs               $94C4 (highest_defense_lord) {bytecode}
  $9517  29                         STORE_quick   ; inline operand = 9
  $9518  D7 1C 95                   JUMPT_abs              $951C
  $951B  CF                         RETURN
 >$951C  09                         LOADL_quick   ; inline operand = 9
  $951D  7E                         ADD_qimm   ; inline operand = 14
  $951E  B0                         DEREF
  $951F  2A                         STORE_quick   ; inline operand = 10
  $9520  0A                         LOADL_quick   ; inline operand = 10
  $9521  8B 1E                      BYTE_LOADR_imm1        +30
  $9523  C6                         UCMPLT
  $9524  D8 28 95                   JUMPF_abs              $9528
  $9527  CF                         RETURN
 >$9528  0A                         LOADL_quick   ; inline operand = 10
  $9529  8B 64                      BYTE_LOADR_imm1        +100
  $952B  C6                         UCMPLT
  $952C  D8 33 95                   JUMPF_abs              $9533
  $952F  40                         LOADL_qimm   ; inline operand = 0
  $9530  D6 40 95                   JUMP_abs               $9540
 >$9533  0A                         LOADL_quick   ; inline operand = 10
  $9534  8C 90 01                   LOADR_imm2             $0190
  $9537  C6                         UCMPLT
  $9538  D8 3F 95                   JUMPF_abs              $953F
  $953B  41                         LOADL_qimm   ; inline operand = 1
  $953C  D6 40 95                   JUMP_abs               $9540
 >$953F  42                         LOADL_qimm   ; inline operand = 2
 >$9540  2B                         STORE_quick   ; inline operand = 11
  $9541  AC 15 CF                   CALL_abs               $CF15 (msgbox_de5c) {bytecode}
  $9544  39                         PUSH_quick   ; inline operand = 9
  $9545  E9 B8 D1 02                CALL_abs_imm1          $D1B8 (load_char_record) {bytecode}, $02
  $9549  B3                         PUSHL
  $954A  0B                         LOADL_quick   ; inline operand = 11
  $954B  D2                         LSHIFT1
  $954C  8C 6F B2                   LOADR_imm2             $B26F (tbl_pop_title)
  $954F  BB                         ADD
  $9550  B0                         DEREF
  $9551  B3                         PUSHL
  $9552  8E 24 B3                   PUSH_imm2              $B324 (msg_evil_gao_qiu)
  $9555  E9 35 CF 06                CALL_abs_imm1          $CF35 (draw_titled_de64) {bytecode}, $06
  $9559  61                         PUSH_qimm   ; inline operand = 1
  $955A  61                         PUSH_qimm   ; inline operand = 1
  $955B  6C                         PUSH_qimm   ; inline operand = 12
  $955C  62                         PUSH_qimm   ; inline operand = 2
  $955D  60                         PUSH_qimm   ; inline operand = 0
  $955E  8E A5 A7                   PUSH_imm2              $A7A5
  $9561  8E F0 00                   PUSH_imm2              $00F0
  $9564  62                         PUSH_qimm   ; inline operand = 2
  $9565  E9 18 C1 10                CALL_abs_imm1          $C118 (call_in_bank) {native}, $10
  $9569  8E F3 00                   PUSH_imm2              $00F3
  $956C  8E 24 BA                   PUSH_imm2              $BA24
  $956F  8E D8 B7                   PUSH_imm2              $B7D8 (msg_ave_waitedlong_enough_prepare_for)
  $9572  68                         PUSH_qimm   ; inline operand = 8
  $9573  8D 1C                      BYTE_PUSH_imm1         +28
  $9575  6C                         PUSH_qimm   ; inline operand = 12
  $9576  62                         PUSH_qimm   ; inline operand = 2
  $9577  68                         PUSH_qimm   ; inline operand = 8
  $9578  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $957C  8E 05 60                   PUSH_imm2              $6005 (char_array)
  $957F  6D                         PUSH_qimm   ; inline operand = 13
  $9580  63                         PUSH_qimm   ; inline operand = 3
  $9581  8E E1 B3                   PUSH_imm2              $B3E1
  $9584  8E F0 00                   PUSH_imm2              $00F0
  $9587  62                         PUSH_qimm   ; inline operand = 2
  $9588  E9 18 C1 0C                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0C
  $958C  8E F3 00                   PUSH_imm2              $00F3
  $958F  60                         PUSH_qimm   ; inline operand = 0
  $9590  8E B8 B8                   PUSH_imm2              $B8B8 (msg_s_lost)
  $9593  66                         PUSH_qimm   ; inline operand = 6
  $9594  8D 15                      BYTE_PUSH_imm1         +21
  $9596  6D                         PUSH_qimm   ; inline operand = 13
  $9597  68                         PUSH_qimm   ; inline operand = 8
  $9598  68                         PUSH_qimm   ; inline operand = 8
  $9599  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $959D  6E                         PUSH_qimm   ; inline operand = 14
  $959E  69                         PUSH_qimm   ; inline operand = 9
  $959F  E9 3A C4 04                CALL_abs_imm1          $C43A (set_cursor_xy) {bytecode}, $04
  $95A3  0B                         LOADL_quick   ; inline operand = 11
  $95A4  D2                         LSHIFT1
  $95A5  8C C6 B2                   LOADR_imm2             $B2C6 (tbl_pop_title_fmt)
  $95A8  BB                         ADD
  $95A9  B0                         DEREF
  $95AA  B3                         PUSHL
  $95AB  8E 38 B3                   PUSH_imm2              $B338
  $95AE  E9 87 C6 04                CALL_abs_imm1          $C687 (draw_format) {bytecode}, $04
  $95B2  8E 42 A8                   PUSH_imm2              $A842
  $95B5  8E F0 00                   PUSH_imm2              $00F0
  $95B8  62                         PUSH_qimm   ; inline operand = 2
  $95B9  E9 18 C1 06                CALL_abs_imm1          $C118 (call_in_bank) {native}, $06
  $95BD  CF                         RETURN

; ============================================================
; sub $95BE   (frame_off=-4, body @ $95C3)
; ============================================================
  $95C3  0C                         LOADL_quick   ; inline operand = 12
  $95C4  2B                         STORE_quick   ; inline operand = 11
  $95C5  0B                         LOADL_quick   ; inline operand = 11
  $95C6  7E                         ADD_qimm   ; inline operand = 14
  $95C7  2A                         STORE_quick   ; inline operand = 10
  $95C8  0A                         LOADL_quick   ; inline operand = 10
  $95C9  D3                         BYTE_DEREF
  $95CA  57                         LOADR_qimm   ; inline operand = 7
  $95CB  B8                         UDIV
  $95CC  B3                         PUSHL
  $95CD  3A                         PUSH_quick   ; inline operand = 10
  $95CE  E9 42 E2 04                CALL_abs_imm1          $E242 (sub_byte_saturating) {bytecode}, $04
  $95D2  6E                         PUSH_qimm   ; inline operand = 14
  $95D3  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $95D7  B3                         PUSHL
  $95D8  0A                         LOADL_quick   ; inline operand = 10
  $95D9  B4                         POPR
  $95DA  B3                         PUSHL
  $95DB  D3                         BYTE_DEREF
  $95DC  BB                         ADD
  $95DD  D4                         BYTE_POPSTORE
  $95DE  CF                         RETURN

; ============================================================
; sub $95DF   (frame_off=-4, body @ $95E4)
; ============================================================
  $95E4  0C                         LOADL_quick   ; inline operand = 12
  $95E5  8F 16                      BYTE_ADD_imm1          +22
  $95E7  B0                         DEREF
  $95E8  D8 53 96                   JUMPF_abs              $9653
  $95EB  3C                         PUSH_quick   ; inline operand = 12
  $95EC  E9 CE 86 02                CALL_abs_imm1          $86CE (prefecture_officer_count) {bytecode}, $02
  $95F0  2B                         STORE_quick   ; inline operand = 11
  $95F1  3C                         PUSH_quick   ; inline operand = 12
  $95F2  E9 66 D0 02                CALL_abs_imm1          $D066 (sub_is_type3) {bytecode}, $02
  $95F6  D8 FD 95                   JUMPF_abs              $95FD
  $95F9  41                         LOADL_qimm   ; inline operand = 1
  $95FA  D6 FE 95                   JUMP_abs               $95FE
 >$95FD  40                         LOADL_qimm   ; inline operand = 0
 >$95FE  B3                         PUSHL
  $95FF  0B                         LOADL_quick   ; inline operand = 11
  $9600  B4                         POPR
  $9601  BC                         SUB
  $9602  D2                         LSHIFT1
  $9603  B3                         PUSHL
  $9604  0C                         LOADL_quick   ; inline operand = 12
  $9605  76                         ADD_qimm   ; inline operand = 6
  $9606  B0                         DEREF
  $9607  B4                         POPR
  $9608  C8                         UCMPGT
  $9609  D8 29 96                   JUMPF_abs              $9629
  $960C  3C                         PUSH_quick   ; inline operand = 12
  $960D  E9 66 D0 02                CALL_abs_imm1          $D066 (sub_is_type3) {bytecode}, $02
  $9611  D8 18 96                   JUMPF_abs              $9618
  $9614  41                         LOADL_qimm   ; inline operand = 1
  $9615  D6 19 96                   JUMP_abs               $9619
 >$9618  40                         LOADL_qimm   ; inline operand = 0
 >$9619  B3                         PUSHL
  $961A  0B                         LOADL_quick   ; inline operand = 11
  $961B  B4                         POPR
  $961C  BC                         SUB
  $961D  D2                         LSHIFT1
  $961E  B3                         PUSHL
  $961F  0C                         LOADL_quick   ; inline operand = 12
  $9620  76                         ADD_qimm   ; inline operand = 6
  $9621  B3                         PUSHL
  $9622  E9 75 E1 04                CALL_abs_imm1          $E175 (sub_word_saturating) {bytecode}, $04
  $9626  D6 2E 96                   JUMP_abs               $962E
 >$9629  3C                         PUSH_quick   ; inline operand = 12
  $962A  E9 38 AA 02                CALL_abs_imm1          $AA38 (bandit_raid_gold) {native}, $02
 >$962E  3C                         PUSH_quick   ; inline operand = 12
  $962F  E9 BA 86 02                CALL_abs_imm1          $86BA (prefecture_population) {bytecode}, $02
  $9633  2A                         STORE_quick   ; inline operand = 10
  $9634  0A                         LOADL_quick   ; inline operand = 10
  $9635  55                         LOADR_qimm   ; inline operand = 5
  $9636  B8                         UDIV
  $9637  B3                         PUSHL
  $9638  0C                         LOADL_quick   ; inline operand = 12
  $9639  78                         ADD_qimm   ; inline operand = 8
  $963A  B0                         DEREF
  $963B  B4                         POPR
  $963C  C8                         UCMPGT
  $963D  D8 4E 96                   JUMPF_abs              $964E
  $9640  0A                         LOADL_quick   ; inline operand = 10
  $9641  55                         LOADR_qimm   ; inline operand = 5
  $9642  B8                         UDIV
  $9643  B3                         PUSHL
  $9644  0C                         LOADL_quick   ; inline operand = 12
  $9645  78                         ADD_qimm   ; inline operand = 8
  $9646  B3                         PUSHL
  $9647  E9 75 E1 04                CALL_abs_imm1          $E175 (sub_word_saturating) {bytecode}, $04
  $964B  D6 53 96                   JUMP_abs               $9653
 >$964E  3C                         PUSH_quick   ; inline operand = 12
  $964F  E9 88 AA 02                CALL_abs_imm1          $AA88 (distribute_food_relief) {native}, $02
 >$9653  CF                         RETURN

; ============================================================
; sub $9654   (frame_off=-1, body @ $9659)
; ============================================================
  $9659  61                         PUSH_qimm   ; inline operand = 1
  $965A  DE FF FF                   LEAL_far               $FFFF
  $965D  B3                         PUSHL
  $965E  0C                         LOADL_quick   ; inline operand = 12
  $965F  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $9662  BC                         SUB
  $9663  8B 12                      BYTE_LOADR_imm1        +18
  $9665  B8                         UDIV
  $9666  8B 18                      BYTE_LOADR_imm1        +24
  $9668  B5                         MULT
  $9669  8C 17 80                   LOADR_imm2             $8017
  $966C  BB                         ADD
  $966D  B3                         PUSHL
  $966E  8E FB 00                   PUSH_imm2              $00FB
  $9671  61                         PUSH_qimm   ; inline operand = 1
  $9672  E9 DC F2 0A                CALL_abs_imm1          $F2DC (memcpy_banked) {native}, $0A
  $9676  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $9679  8C 80 00                   LOADR_imm2             $0080
  $967C  DA                         AND
  $967D  D7 88 96                   JUMPT_abs              $9688
  $9680  8D 2D                      BYTE_PUSH_imm1         +45
  $9682  3C                         PUSH_quick   ; inline operand = 12
  $9683  E9 18 D2 04                CALL_abs_imm1          $D218 (set_officer_type) {bytecode}, $04
  $9687  CF                         RETURN
 >$9688  0C                         LOADL_quick   ; inline operand = 12
  $9689  77                         ADD_qimm   ; inline operand = 7
  $968A  D3                         BYTE_DEREF
  $968B  8B 50                      BYTE_LOADR_imm1        +80
  $968D  C9                         UCMPGE
  $968E  D8 96 96                   JUMPF_abs              $9696
  $9691  8D 32                      BYTE_PUSH_imm1         +50
  $9693  D6 A6 96                   JUMP_abs               $96A6
 >$9696  0C                         LOADL_quick   ; inline operand = 12
  $9697  79                         ADD_qimm   ; inline operand = 9
  $9698  D3                         BYTE_DEREF
  $9699  8B 50                      BYTE_LOADR_imm1        +80
  $969B  C9                         UCMPGE
  $969C  D8 A4 96                   JUMPF_abs              $96A4
  $969F  8D 29                      BYTE_PUSH_imm1         +41
  $96A1  D6 A6 96                   JUMP_abs               $96A6
 >$96A4  8D 37                      BYTE_PUSH_imm1         +55
 >$96A6  3C                         PUSH_quick   ; inline operand = 12
  $96A7  E9 18 D2 04                CALL_abs_imm1          $D218 (set_officer_type) {bytecode}, $04
  $96AB  CF                         RETURN

; ============================================================
; sub $96AC   (frame_off=-28, body @ $96B1)
; ============================================================
  $96B1  40                         LOADL_qimm   ; inline operand = 0
  $96B2  27                         STORE_quick   ; inline operand = 7
  $96B3  0C                         LOADL_quick   ; inline operand = 12
  $96B4  8F 11                      BYTE_ADD_imm1          +17
  $96B6  D3                         BYTE_DEREF
  $96B7  8B 3F                      BYTE_LOADR_imm1        +63
  $96B9  DA                         AND
  $96BA  53                         LOADR_qimm   ; inline operand = 3
  $96BB  C0                         CMPEQ
  $96BC  D7 F9 97                   JUMPT_abs              $97F9
  $96BF  0C                         LOADL_quick   ; inline operand = 12
  $96C0  8F 11                      BYTE_ADD_imm1          +17
  $96C2  D3                         BYTE_DEREF
  $96C3  8B 3F                      BYTE_LOADR_imm1        +63
  $96C5  DA                         AND
  $96C6  D8 F9 97                   JUMPF_abs              $97F9
  $96C9  0C                         LOADL_quick   ; inline operand = 12
  $96CA  74                         ADD_qimm   ; inline operand = 4
  $96CB  D3                         BYTE_DEREF
  $96CC  8B 18                      BYTE_LOADR_imm1        +24
  $96CE  B5                         MULT
  $96CF  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $96D2  BB                         ADD
  $96D3  29                         STORE_quick   ; inline operand = 9
  $96D4  0C                         LOADL_quick   ; inline operand = 12
  $96D5  73                         ADD_qimm   ; inline operand = 3
  $96D6  D3                         BYTE_DEREF
  $96D7  8B 12                      BYTE_LOADR_imm1        +18
  $96D9  B5                         MULT
  $96DA  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $96DD  BB                         ADD
  $96DE  28                         STORE_quick   ; inline operand = 8
  $96DF  0C                         LOADL_quick   ; inline operand = 12
  $96E0  73                         ADD_qimm   ; inline operand = 3
  $96E1  D3                         BYTE_DEREF
  $96E2  8B 12                      BYTE_LOADR_imm1        +18
  $96E4  B5                         MULT
  $96E5  8C 16 60                   LOADR_imm2             $6016
  $96E8  BB                         ADD
  $96E9  D3                         BYTE_DEREF
  $96EA  8B 3F                      BYTE_LOADR_imm1        +63
  $96EC  DA                         AND
  $96ED  D7 F9 96                   JUMPT_abs              $96F9
  $96F0  66                         PUSH_qimm   ; inline operand = 6
  $96F1  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $96F5  7A                         ADD_qimm   ; inline operand = 10
  $96F6  D6 1C 97                   JUMP_abs               $971C
 >$96F9  08                         LOADL_quick   ; inline operand = 8
  $96FA  7E                         ADD_qimm   ; inline operand = 14
  $96FB  B0                         DEREF
  $96FC  2B                         STORE_quick   ; inline operand = 11
  $96FD  8E C8 00                   PUSH_imm2              $00C8
  $9700  63                         PUSH_qimm   ; inline operand = 3
  $9701  3B                         PUSH_quick   ; inline operand = 11
  $9702  E9 3F E1 06                CALL_abs_imm1          $E13F (muldiv) {bytecode}, $06
  $9706  2B                         STORE_quick   ; inline operand = 11
  $9707  66                         PUSH_qimm   ; inline operand = 6
  $9708  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $970C  8F 14                      BYTE_ADD_imm1          +20
  $970E  2A                         STORE_quick   ; inline operand = 10
  $970F  0A                         LOADL_quick   ; inline operand = 10
  $9710  1B                         LOADR_quick   ; inline operand = 11
  $9711  C6                         UCMPLT
  $9712  D8 19 97                   JUMPF_abs              $9719
  $9715  40                         LOADL_qimm   ; inline operand = 0
  $9716  D6 1C 97                   JUMP_abs               $971C
 >$9719  0A                         LOADL_quick   ; inline operand = 10
  $971A  1B                         LOADR_quick   ; inline operand = 11
  $971B  BC                         SUB
 >$971C  2B                         STORE_quick   ; inline operand = 11
  $971D  0B                         LOADL_quick   ; inline operand = 11
  $971E  B3                         PUSHL
  $971F  0C                         LOADL_quick   ; inline operand = 12
  $9720  7D                         ADD_qimm   ; inline operand = 13
  $9721  D3                         BYTE_DEREF
  $9722  B4                         POPR
  $9723  C7                         UCMPLE
  $9724  D8 F9 97                   JUMPF_abs              $97F9
  $9727  8D 1E                      BYTE_PUSH_imm1         +30
  $9729  E9 97 DC 02                CALL_abs_imm1          $DC97 (roll_percent) {bytecode}, $02
  $972D  D8 F9 97                   JUMPF_abs              $97F9
  $9730  09                         LOADL_quick   ; inline operand = 9
  $9731  8F 16                      BYTE_ADD_imm1          +22
  $9733  B0                         DEREF
  $9734  D8 41 97                   JUMPF_abs              $9741
  $9737  09                         LOADL_quick   ; inline operand = 9
  $9738  8F 12                      BYTE_ADD_imm1          +18
  $973A  D3                         BYTE_DEREF
  $973B  8B 28                      BYTE_LOADR_imm1        +40
  $973D  C9                         UCMPGE
  $973E  D7 45 97                   JUMPT_abs              $9745
 >$9741  40                         LOADL_qimm   ; inline operand = 0
  $9742  D6 46 97                   JUMP_abs               $9746
 >$9745  41                         LOADL_qimm   ; inline operand = 1
 >$9746  26                         STORE_quick   ; inline operand = 6
  $9747  AC 15 CF                   CALL_abs               $CF15 (msgbox_de5c) {bytecode}
  $974A  39                         PUSH_quick   ; inline operand = 9
  $974B  E9 81 D0 02                CALL_abs_imm1          $D081 (sub_matches_player) {bytecode}, $02
  $974F  D8 80 97                   JUMPF_abs              $9780
  $9752  0C                         LOADL_quick   ; inline operand = 12
  $9753  73                         ADD_qimm   ; inline operand = 3
  $9754  D3                         BYTE_DEREF
  $9755  8B 12                      BYTE_LOADR_imm1        +18
  $9757  B5                         MULT
  $9758  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $975B  BB                         ADD
  $975C  B3                         PUSHL
  $975D  E9 B8 D1 02                CALL_abs_imm1          $D1B8 (load_char_record) {bytecode}, $02
  $9761  B3                         PUSHL
  $9762  DE E4 FF                   LEAL_far               $FFE4
  $9765  B3                         PUSHL
  $9766  E9 7F DD 04                CALL_abs_imm1          $DD7F {native}, $04
  $976A  3C                         PUSH_quick   ; inline operand = 12
  $976B  E9 B8 D1 02                CALL_abs_imm1          $D1B8 (load_char_record) {bytecode}, $02
  $976F  B3                         PUSHL
  $9770  DE E4 FF                   LEAL_far               $FFE4
  $9773  B3                         PUSHL
  $9774  8E 49 B3                   PUSH_imm2              $B349 (msg_brother_has_had_achange_of)
  $9777  E9 35 CF 06                CALL_abs_imm1          $CF35 (draw_titled_de64) {bytecode}, $06
  $977B  41                         LOADL_qimm   ; inline operand = 1
  $977C  27                         STORE_quick   ; inline operand = 7
  $977D  D6 AE 97                   JUMP_abs               $97AE
 >$9780  0C                         LOADL_quick   ; inline operand = 12
  $9781  73                         ADD_qimm   ; inline operand = 3
  $9782  D3                         BYTE_DEREF
  $9783  8B 12                      BYTE_LOADR_imm1        +18
  $9785  B5                         MULT
  $9786  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $9789  BB                         ADD
  $978A  B3                         PUSHL
  $978B  E9 B8 D1 02                CALL_abs_imm1          $D1B8 (load_char_record) {bytecode}, $02
  $978F  B3                         PUSHL
  $9790  DE E4 FF                   LEAL_far               $FFE4
  $9793  B3                         PUSHL
  $9794  E9 7F DD 04                CALL_abs_imm1          $DD7F {native}, $04
  $9798  DE E4 FF                   LEAL_far               $FFE4
  $979B  B3                         PUSHL
  $979C  0C                         LOADL_quick   ; inline operand = 12
  $979D  74                         ADD_qimm   ; inline operand = 4
  $979E  D3                         BYTE_DEREF
  $979F  D0                         INC
  $97A0  B3                         PUSHL
  $97A1  3C                         PUSH_quick   ; inline operand = 12
  $97A2  E9 B8 D1 02                CALL_abs_imm1          $D1B8 (load_char_record) {bytecode}, $02
  $97A6  B3                         PUSHL
  $97A7  8E 86 B3                   PUSH_imm2              $B386 (msg_s_ofprefecture_seems_to_haveleft)
  $97AA  E9 35 CF 08                CALL_abs_imm1          $CF35 (draw_titled_de64) {bytecode}, $08
 >$97AE  3C                         PUSH_quick   ; inline operand = 12
  $97AF  39                         PUSH_quick   ; inline operand = 9
  $97B0  E9 1C 85 04                CALL_abs_imm1          $851C (exile_officer_wander) {bytecode}, $04
  $97B4  39                         PUSH_quick   ; inline operand = 9
  $97B5  8E 2F A2                   PUSH_imm2              $A22F
  $97B8  8E F0 00                   PUSH_imm2              $00F0
  $97BB  62                         PUSH_qimm   ; inline operand = 2
  $97BC  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $97C0  39                         PUSH_quick   ; inline operand = 9
  $97C1  E9 35 D0 02                CALL_abs_imm1          $D035 (list_sum_field16) {bytecode}, $02
  $97C5  D7 D4 97                   JUMPT_abs              $97D4
  $97C8  09                         LOADL_quick   ; inline operand = 9
  $97C9  8F 13                      BYTE_ADD_imm1          +19
  $97CB  B3                         PUSHL
  $97CC  40                         LOADL_qimm   ; inline operand = 0
  $97CD  D4                         BYTE_POPSTORE
  $97CE  09                         LOADL_quick   ; inline operand = 9
  $97CF  8F 14                      BYTE_ADD_imm1          +20
  $97D1  B3                         PUSHL
  $97D2  40                         LOADL_qimm   ; inline operand = 0
  $97D3  D4                         BYTE_POPSTORE
 >$97D4  06                         LOADL_quick   ; inline operand = 6
  $97D5  D8 F9 97                   JUMPF_abs              $97F9
  $97D8  09                         LOADL_quick   ; inline operand = 9
  $97D9  8F 16                      BYTE_ADD_imm1          +22
  $97DB  B0                         DEREF
  $97DC  D8 E9 97                   JUMPF_abs              $97E9
  $97DF  09                         LOADL_quick   ; inline operand = 9
  $97E0  8F 12                      BYTE_ADD_imm1          +18
  $97E2  D3                         BYTE_DEREF
  $97E3  8B 28                      BYTE_LOADR_imm1        +40
  $97E5  C9                         UCMPGE
  $97E6  D7 F9 97                   JUMPT_abs              $97F9
 >$97E9  6C                         PUSH_qimm   ; inline operand = 12
  $97EA  0C                         LOADL_quick   ; inline operand = 12
  $97EB  73                         ADD_qimm   ; inline operand = 3
  $97EC  D3                         BYTE_DEREF
  $97ED  8B 12                      BYTE_LOADR_imm1        +18
  $97EF  B5                         MULT
  $97F0  8C 13 60                   LOADR_imm2             $6013 (char0_popularity)
  $97F3  BB                         ADD
  $97F4  B3                         PUSHL
  $97F5  E9 75 E1 04                CALL_abs_imm1          $E175 (sub_word_saturating) {bytecode}, $04
 >$97F9  07                         LOADL_quick   ; inline operand = 7
  $97FA  CF                         RETURN

; ============================================================
; sub $97FB   (frame_off=+0, body @ $9800)
; ============================================================
  $9800  60                         PUSH_qimm   ; inline operand = 0
  $9801  60                         PUSH_qimm   ; inline operand = 0
  $9802  8D 11                      BYTE_PUSH_imm1         +17
  $9804  8D 1C                      BYTE_PUSH_imm1         +28
  $9806  63                         PUSH_qimm   ; inline operand = 3
  $9807  62                         PUSH_qimm   ; inline operand = 2
  $9808  67                         PUSH_qimm   ; inline operand = 7
  $9809  E9 3F EE 0E                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0E
  $980D  8D 12                      BYTE_PUSH_imm1         +18
  $980F  E9 8E E2 02                CALL_abs_imm1          $E28E (play_music_if_enabled) {bytecode}, $02
  $9813  60                         PUSH_qimm   ; inline operand = 0
  $9814  E9 A8 E2 02                CALL_abs_imm1          $E2A8 (set_sound_param) {bytecode}, $02
  $9818  AC 15 CF                   CALL_abs               $CF15 (msgbox_de5c) {bytecode}
  $981B  3C                         PUSH_quick   ; inline operand = 12
  $981C  E9 B8 D1 02                CALL_abs_imm1          $D1B8 (load_char_record) {bytecode}, $02
  $9820  B3                         PUSHL
  $9821  8E BB B3                   PUSH_imm2              $B3BB (msg_s_has_createda_mountain_lair)
  $9824  E9 35 CF 04                CALL_abs_imm1          $CF35 (draw_titled_de64) {bytecode}, $04
  $9828  8E 3A B0                   PUSH_imm2              $B03A
  $982B  E9 02 D6 02                CALL_abs_imm1          $D602 (load_palette) {bytecode}, $02
  $982F  8E F3 00                   PUSH_imm2              $00F3
  $9832  8E 0C AA                   PUSH_imm2              $AA0C
  $9835  8E A0 A9                   PUSH_imm2              $A9A0
  $9838  69                         PUSH_qimm   ; inline operand = 9
  $9839  6C                         PUSH_qimm   ; inline operand = 12
  $983A  64                         PUSH_qimm   ; inline operand = 4
  $983B  6A                         PUSH_qimm   ; inline operand = 10
  $983C  68                         PUSH_qimm   ; inline operand = 8
  $983D  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $9841  3C                         PUSH_quick   ; inline operand = 12
  $9842  E9 B8 D1 02                CALL_abs_imm1          $D1B8 (load_char_record) {bytecode}, $02
  $9846  B3                         PUSHL
  $9847  8E EB B3                   PUSH_imm2              $B3EB (msg_s_has_unitedthe_prefectures_ofji)
  $984A  E9 87 C6 04                CALL_abs_imm1          $C687 (draw_format) {bytecode}, $04
 >$984E  AC C1 E2                   CALL_abs               $E2C1 (audio_is_playing) {bytecode}
  $9851  D7 4E 98                   JUMPT_abs              $984E
  $9854  6A                         PUSH_qimm   ; inline operand = 10
  $9855  E9 4C D6 02                CALL_abs_imm1          $D64C (wait_frames_x9) {bytecode}, $02
  $9859  8E F7 AD                   PUSH_imm2              $ADF7
  $985C  8E F0 00                   PUSH_imm2              $00F0
  $985F  62                         PUSH_qimm   ; inline operand = 2
  $9860  E9 18 C1 06                CALL_abs_imm1          $C118 (call_in_bank) {native}, $06
  $9864  AC A5 DC                   CALL_abs               $DCA5 (play_scenario_music) {bytecode}
  $9867  CF                         RETURN

; ============================================================
; sub $9868   (frame_off=-10, body @ $986D)
; ============================================================
  $986D  8A 12 74                   LOADL_imm2             $7412
  $9870  2B                         STORE_quick   ; inline operand = 11
  $9871  8A 02 75                   LOADL_imm2             $7502
  $9874  2A                         STORE_quick   ; inline operand = 10
  $9875  0B                         LOADL_quick   ; inline operand = 11
  $9876  8F 16                      BYTE_ADD_imm1          +22
  $9878  B0                         DEREF
  $9879  73                         ADD_qimm   ; inline operand = 3
  $987A  D3                         BYTE_DEREF
  $987B  8B 12                      BYTE_LOADR_imm1        +18
  $987D  B5                         MULT
  $987E  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $9881  BB                         ADD
  $9882  27                         STORE_quick   ; inline operand = 7
  $9883  0B                         LOADL_quick   ; inline operand = 11
  $9884  8F 16                      BYTE_ADD_imm1          +22
  $9886  B0                         DEREF
  $9887  D8 91 98                   JUMPF_abs              $9891
  $988A  0A                         LOADL_quick   ; inline operand = 10
  $988B  8F 16                      BYTE_ADD_imm1          +22
  $988D  B0                         DEREF
  $988E  D7 92 98                   JUMPT_abs              $9892
 >$9891  CF                         RETURN
 >$9892  0B                         LOADL_quick   ; inline operand = 11
  $9893  8F 16                      BYTE_ADD_imm1          +22
  $9895  B0                         DEREF
  $9896  73                         ADD_qimm   ; inline operand = 3
  $9897  D3                         BYTE_DEREF
  $9898  8B 12                      BYTE_LOADR_imm1        +18
  $989A  B5                         MULT
  $989B  8C 16 60                   LOADR_imm2             $6016
  $989E  BB                         ADD
  $989F  D3                         BYTE_DEREF
  $98A0  8B 3F                      BYTE_LOADR_imm1        +63
  $98A2  DA                         AND
  $98A3  D8 BA 98                   JUMPF_abs              $98BA
  $98A6  0A                         LOADL_quick   ; inline operand = 10
  $98A7  8F 16                      BYTE_ADD_imm1          +22
  $98A9  B0                         DEREF
  $98AA  73                         ADD_qimm   ; inline operand = 3
  $98AB  D3                         BYTE_DEREF
  $98AC  8B 12                      BYTE_LOADR_imm1        +18
  $98AE  B5                         MULT
  $98AF  8C 16 60                   LOADR_imm2             $6016
  $98B2  BB                         ADD
  $98B3  D3                         BYTE_DEREF
  $98B4  8B 3F                      BYTE_LOADR_imm1        +63
  $98B6  DA                         AND
  $98B7  D7 BB 98                   JUMPT_abs              $98BB
 >$98BA  CF                         RETURN
 >$98BB  0B                         LOADL_quick   ; inline operand = 11
  $98BC  7F                         ADD_qimm   ; inline operand = 15
  $98BD  29                         STORE_quick   ; inline operand = 9
  $98BE  0A                         LOADL_quick   ; inline operand = 10
  $98BF  7F                         ADD_qimm   ; inline operand = 15
  $98C0  28                         STORE_quick   ; inline operand = 8
  $98C1  0A                         LOADL_quick   ; inline operand = 10
  $98C2  8F 16                      BYTE_ADD_imm1          +22
  $98C4  B0                         DEREF
  $98C5  73                         ADD_qimm   ; inline operand = 3
  $98C6  D3                         BYTE_DEREF
  $98C7  B3                         PUSHL
  $98C8  0B                         LOADL_quick   ; inline operand = 11
  $98C9  8F 16                      BYTE_ADD_imm1          +22
  $98CB  B0                         DEREF
  $98CC  73                         ADD_qimm   ; inline operand = 3
  $98CD  D3                         BYTE_DEREF
  $98CE  B4                         POPR
  $98CF  C0                         CMPEQ
  $98D0  D8 40 99                   JUMPF_abs              $9940
  $98D3  09                         LOADL_quick   ; inline operand = 9
  $98D4  73                         ADD_qimm   ; inline operand = 3
  $98D5  D3                         BYTE_DEREF
  $98D6  8B 5A                      BYTE_LOADR_imm1        +90
  $98D8  C9                         UCMPGE
  $98D9  D8 40 99                   JUMPF_abs              $9940
  $98DC  08                         LOADL_quick   ; inline operand = 8
  $98DD  73                         ADD_qimm   ; inline operand = 3
  $98DE  D3                         BYTE_DEREF
  $98DF  8B 5A                      BYTE_LOADR_imm1        +90
  $98E1  C9                         UCMPGE
  $98E2  D8 40 99                   JUMPF_abs              $9940
  $98E5  07                         LOADL_quick   ; inline operand = 7
  $98E6  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $98E9  BC                         SUB
  $98EA  8B 12                      BYTE_LOADR_imm1        +18
  $98EC  B8                         UDIV
  $98ED  B3                         PUSHL
  $98EE  E9 69 C1 02                CALL_abs_imm1          $C169 {native}, $02
  $98F2  D2                         LSHIFT1
  $98F3  8C 7A 72                   LOADR_imm2             $727A
  $98F6  BB                         ADD
  $98F7  B0                         DEREF
  $98F8  D7 40 99                   JUMPT_abs              $9940
  $98FB  8E E7 03                   PUSH_imm2              $03E7
  $98FE  8D 64                      BYTE_PUSH_imm1         +100
  $9900  0B                         LOADL_quick   ; inline operand = 11
  $9901  8F 16                      BYTE_ADD_imm1          +22
  $9903  B0                         DEREF
  $9904  73                         ADD_qimm   ; inline operand = 3
  $9905  D3                         BYTE_DEREF
  $9906  8B 12                      BYTE_LOADR_imm1        +18
  $9908  B5                         MULT
  $9909  8C 13 60                   LOADR_imm2             $6013 (char0_popularity)
  $990C  BB                         ADD
  $990D  B3                         PUSHL
  $990E  E9 63 E1 06                CALL_abs_imm1          $E163 (add_word_clamped) {bytecode}, $06
  $9912  0B                         LOADL_quick   ; inline operand = 11
  $9913  8F 16                      BYTE_ADD_imm1          +22
  $9915  B0                         DEREF
  $9916  73                         ADD_qimm   ; inline operand = 3
  $9917  D3                         BYTE_DEREF
  $9918  8B 12                      BYTE_LOADR_imm1        +18
  $991A  B5                         MULT
  $991B  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $991E  BB                         ADD
  $991F  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $9922  BC                         SUB
  $9923  8B 12                      BYTE_LOADR_imm1        +18
  $9925  B8                         UDIV
  $9926  B3                         PUSHL
  $9927  E9 69 C1 02                CALL_abs_imm1          $C169 {native}, $02
  $992B  D2                         LSHIFT1
  $992C  8C 7A 72                   LOADR_imm2             $727A
  $992F  BB                         ADD
  $9930  B3                         PUSHL
  $9931  41                         LOADL_qimm   ; inline operand = 1
  $9932  B1                         POPSTORE
  $9933  37                         PUSH_quick   ; inline operand = 7
  $9934  E9 7F D2 02                CALL_abs_imm1          $D27F (sub_matches_player2) {bytecode}, $02
  $9938  D8 40 99                   JUMPF_abs              $9940
  $993B  37                         PUSH_quick   ; inline operand = 7
  $993C  E9 FB 97 02                CALL_abs_imm1          $97FB (play_brotherhood_cutscene) {bytecode}, $02
 >$9940  CF                         RETURN

; ============================================================
; sub $9941   (frame_off=-6, body @ $9946)
; ============================================================
  $9946  40                         LOADL_qimm   ; inline operand = 0
  $9947  2A                         STORE_quick   ; inline operand = 10
 >$9948  0A                         LOADL_quick   ; inline operand = 10
  $9949  D2                         LSHIFT1
  $994A  8C 05 B7                   LOADR_imm2             $B705 (tbl_pref_reveal_order)
  $994D  BB                         ADD
  $994E  B0                         DEREF
  $994F  8B 18                      BYTE_LOADR_imm1        +24
  $9951  B5                         MULT
  $9952  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $9955  BB                         ADD
  $9956  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $9959  BC                         SUB
  $995A  8B 18                      BYTE_LOADR_imm1        +24
  $995C  B8                         UDIV
  $995D  8B 1B                      BYTE_LOADR_imm1        +27
  $995F  B5                         MULT
  $9960  8C EC 97                   LOADR_imm2             $97EC
  $9963  BB                         ADD
  $9964  2B                         STORE_quick   ; inline operand = 11
  $9965  62                         PUSH_qimm   ; inline operand = 2
  $9966  DE FA FF                   LEAL_far               $FFFA
  $9969  B3                         PUSHL
  $996A  0B                         LOADL_quick   ; inline operand = 11
  $996B  7C                         ADD_qimm   ; inline operand = 12
  $996C  B3                         PUSHL
  $996D  8E FB 00                   PUSH_imm2              $00FB
  $9970  61                         PUSH_qimm   ; inline operand = 1
  $9971  E9 DC F2 0A                CALL_abs_imm1          $F2DC (memcpy_banked) {native}, $0A
  $9975  8E F3 00                   PUSH_imm2              $00F3
  $9978  8E D7 A3                   PUSH_imm2              $A3D7
  $997B  8E C9 A3                   PUSH_imm2              $A3C9
  $997E  61                         PUSH_qimm   ; inline operand = 1
  $997F  61                         PUSH_qimm   ; inline operand = 1
  $9980  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $9983  B3                         PUSHL
  $9984  A0 FA FF                   BYTE_LOADL_far         $FFFA
  $9987  B3                         PUSHL
  $9988  68                         PUSH_qimm   ; inline operand = 8
  $9989  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $998D  62                         PUSH_qimm   ; inline operand = 2
  $998E  E9 4C D6 02                CALL_abs_imm1          $D64C (wait_frames_x9) {bytecode}, $02
  $9992  0A                         LOADL_quick   ; inline operand = 10
  $9993  D0                         INC
  $9994  2A                         STORE_quick   ; inline operand = 10
  $9995  0A                         LOADL_quick   ; inline operand = 10
  $9996  8B 31                      BYTE_LOADR_imm1        +49
  $9998  C6                         UCMPLT
  $9999  D7 48 99                   JUMPT_abs              $9948
  $999C  CF                         RETURN

; ============================================================
; sub $999D   (frame_off=+0, body @ $99A2)
; ============================================================
  $99A2  61                         PUSH_qimm   ; inline operand = 1
  $99A3  61                         PUSH_qimm   ; inline operand = 1
  $99A4  6C                         PUSH_qimm   ; inline operand = 12
  $99A5  62                         PUSH_qimm   ; inline operand = 2
  $99A6  60                         PUSH_qimm   ; inline operand = 0
  $99A7  8E A5 A7                   PUSH_imm2              $A7A5
  $99AA  8E F0 00                   PUSH_imm2              $00F0
  $99AD  62                         PUSH_qimm   ; inline operand = 2
  $99AE  E9 18 C1 10                CALL_abs_imm1          $C118 (call_in_bank) {native}, $10
  $99B2  8E F3 00                   PUSH_imm2              $00F3
  $99B5  8E 24 BA                   PUSH_imm2              $BA24
  $99B8  8E D8 B7                   PUSH_imm2              $B7D8 (msg_ave_waitedlong_enough_prepare_for)
  $99BB  68                         PUSH_qimm   ; inline operand = 8
  $99BC  8D 1C                      BYTE_PUSH_imm1         +28
  $99BE  6C                         PUSH_qimm   ; inline operand = 12
  $99BF  62                         PUSH_qimm   ; inline operand = 2
  $99C0  68                         PUSH_qimm   ; inline operand = 8
  $99C1  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $99C5  8D 27                      BYTE_PUSH_imm1         +39
  $99C7  6D                         PUSH_qimm   ; inline operand = 13
  $99C8  63                         PUSH_qimm   ; inline operand = 3
  $99C9  8E 66 B3                   PUSH_imm2              $B366
  $99CC  8E F0 00                   PUSH_imm2              $00F0
  $99CF  62                         PUSH_qimm   ; inline operand = 2
  $99D0  E9 18 C1 0C                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0C
  $99D4  8E F3 00                   PUSH_imm2              $00F3
  $99D7  60                         PUSH_qimm   ; inline operand = 0
  $99D8  8E B8 B8                   PUSH_imm2              $B8B8 (msg_s_lost)
  $99DB  66                         PUSH_qimm   ; inline operand = 6
  $99DC  8D 15                      BYTE_PUSH_imm1         +21
  $99DE  6D                         PUSH_qimm   ; inline operand = 13
  $99DF  68                         PUSH_qimm   ; inline operand = 8
  $99E0  68                         PUSH_qimm   ; inline operand = 8
  $99E1  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $99E5  6E                         PUSH_qimm   ; inline operand = 14
  $99E6  69                         PUSH_qimm   ; inline operand = 9
  $99E7  E9 3A C4 04                CALL_abs_imm1          $C43A (set_cursor_xy) {bytecode}, $04
  $99EB  0C                         LOADL_quick   ; inline operand = 12
  $99EC  D2                         LSHIFT1
  $99ED  8C 67 B7                   LOADR_imm2             $B767 (tbl_deadline_str)
  $99F0  BB                         ADD
  $99F1  B0                         DEREF
  $99F2  B3                         PUSHL
  $99F3  8E 01 B8                   PUSH_imm2              $B801
  $99F6  E9 87 C6 04                CALL_abs_imm1          $C687 (draw_format) {bytecode}, $04
  $99FA  8E 42 A8                   PUSH_imm2              $A842
  $99FD  8E F0 00                   PUSH_imm2              $00F0
  $9A00  62                         PUSH_qimm   ; inline operand = 2
  $9A01  E9 18 C1 06                CALL_abs_imm1          $C118 (call_in_bank) {native}, $06
  $9A05  CF                         RETURN

; ============================================================
; sub $9A06   (frame_off=+0, body @ $9A0B)
; ============================================================
  $9A0B  A4 F7 71                   LOADL_abs              $71F7 (deadline_turn)
  $9A0E  8F FE                      BYTE_ADD_imm1          -2
  $9A10  A6 F4 71                   LOADR_abs              $71F4 (turn_counter)
  $9A13  C0                         CMPEQ
  $9A14  D8 37 9A                   JUMPF_abs              $9A37
  $9A17  AC 15 CF                   CALL_abs               $CF15 (msgbox_de5c) {bytecode}
  $9A1A  8E 12 B8                   PUSH_imm2              $B812 (msg_the_northern_barbariansare_jealous_of)
  $9A1D  E9 8B CF 02                CALL_abs_imm1          $CF8B (draw_label_de6c) {bytecode}, $02
  $9A21  60                         PUSH_qimm   ; inline operand = 0
  $9A22  D6 30 9A                   JUMP_abs               $9A30
 >$9A25  AC 15 CF                   CALL_abs               $CF15 (msgbox_de5c) {bytecode}
  $9A28  8E 4E B8                   PUSH_imm2              $B84E (msg_hordes_of_men_are_stirringon)
  $9A2B  E9 8B CF 02                CALL_abs_imm1          $CF8B (draw_label_de6c) {bytecode}, $02
  $9A2F  61                         PUSH_qimm   ; inline operand = 1
 >$9A30  E9 9D 99 02                CALL_abs_imm1          $999D (draw_deadline_banner) {bytecode}, $02
  $9A34  D6 6B 9A                   JUMP_abs               $9A6B
 >$9A37  A4 F7 71                   LOADL_abs              $71F7 (deadline_turn)
  $9A3A  D1                         DEC
  $9A3B  A6 F4 71                   LOADR_abs              $71F4 (turn_counter)
  $9A3E  C0                         CMPEQ
  $9A3F  D7 25 9A                   JUMPT_abs              $9A25
  $9A42  A4 F4 71                   LOADL_abs              $71F4 (turn_counter)
  $9A45  A6 F7 71                   LOADR_abs              $71F7 (deadline_turn)
  $9A48  C0                         CMPEQ
  $9A49  D8 6B 9A                   JUMPF_abs              $9A6B
  $9A4C  AC 15 CF                   CALL_abs               $CF15 (msgbox_de5c) {bytecode}
  $9A4F  8E 82 B8                   PUSH_imm2              $B882 (msg_the_northern_barbarianshave_invaded_the)
  $9A52  E9 8B CF 02                CALL_abs_imm1          $CF8B (draw_label_de6c) {bytecode}, $02
  $9A56  62                         PUSH_qimm   ; inline operand = 2
  $9A57  E9 9D 99 02                CALL_abs_imm1          $999D (draw_deadline_banner) {bytecode}, $02
  $9A5B  AC 41 99                   CALL_abs               $9941 (reveal_all_prefectures) {bytecode}
  $9A5E  8D 14                      BYTE_PUSH_imm1         +20
  $9A60  E9 4C D6 02                CALL_abs_imm1          $D64C (wait_frames_x9) {bytecode}, $02
  $9A64  43                         LOADL_qimm   ; inline operand = 3
  $9A65  A9 FA 71                   BYTE_STORE_abs         $71FA (pending_event)
  $9A68  AC F2 D6                   CALL_abs               $D6F2 (fade_out) {bytecode}
 >$9A6B  CF                         RETURN

; ============================================================
; sub $9A6C   (frame_off=+0, body @ $9A71)
; ============================================================
  $9A71  60                         PUSH_qimm   ; inline operand = 0
  $9A72  60                         PUSH_qimm   ; inline operand = 0
  $9A73  8D 11                      BYTE_PUSH_imm1         +17
  $9A75  8D 1C                      BYTE_PUSH_imm1         +28
  $9A77  63                         PUSH_qimm   ; inline operand = 3
  $9A78  62                         PUSH_qimm   ; inline operand = 2
  $9A79  67                         PUSH_qimm   ; inline operand = 7
  $9A7A  E9 3F EE 0E                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0E
  $9A7E  8D 11                      BYTE_PUSH_imm1         +17
  $9A80  E9 8E E2 02                CALL_abs_imm1          $E28E (play_music_if_enabled) {bytecode}, $02
  $9A84  60                         PUSH_qimm   ; inline operand = 0
  $9A85  E9 A8 E2 02                CALL_abs_imm1          $E2A8 (set_sound_param) {bytecode}, $02
  $9A89  8E 3A B0                   PUSH_imm2              $B03A
  $9A8C  E9 02 D6 02                CALL_abs_imm1          $D602 (load_palette) {bytecode}, $02
  $9A90  8E F3 00                   PUSH_imm2              $00F3
  $9A93  8E D8 AA                   PUSH_imm2              $AAD8
  $9A96  8E 78 AA                   PUSH_imm2              $AA78
  $9A99  68                         PUSH_qimm   ; inline operand = 8
  $9A9A  6C                         PUSH_qimm   ; inline operand = 12
  $9A9B  64                         PUSH_qimm   ; inline operand = 4
  $9A9C  6A                         PUSH_qimm   ; inline operand = 10
  $9A9D  68                         PUSH_qimm   ; inline operand = 8
  $9A9E  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $9AA2  8E C0 B8                   PUSH_imm2              $B8C0 (msg_the_emperor_hui_zhongspeaks)
  $9AA5  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
  $9AA9  8E E6 B8                   PUSH_imm2              $B8E6 (msg_i_hereby_give_you_theauthority)
  $9AAC  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
 >$9AB0  AC C1 E2                   CALL_abs               $E2C1 (audio_is_playing) {bytecode}
  $9AB3  D7 B0 9A                   JUMPT_abs              $9AB0
  $9AB6  6A                         PUSH_qimm   ; inline operand = 10
  $9AB7  E9 4C D6 02                CALL_abs_imm1          $D64C (wait_frames_x9) {bytecode}, $02
  $9ABB  8E F7 AD                   PUSH_imm2              $ADF7
  $9ABE  8E F0 00                   PUSH_imm2              $00F0
  $9AC1  62                         PUSH_qimm   ; inline operand = 2
  $9AC2  E9 18 C1 06                CALL_abs_imm1          $C118 (call_in_bank) {native}, $06
  $9AC6  AC A5 DC                   CALL_abs               $DCA5 (play_scenario_music) {bytecode}
  $9AC9  CF                         RETURN

; ============================================================
; sub $9ACA   (frame_off=-6, body @ $9ACF)
; ============================================================
  $9ACF  8A 38 72                   LOADL_imm2             $7238
  $9AD2  2A                         STORE_quick   ; inline operand = 10
  $9AD3  4B                         LOADL_qimm   ; inline operand = 11
  $9AD4  29                         STORE_quick   ; inline operand = 9
 >$9AD5  0A                         LOADL_quick   ; inline operand = 10
  $9AD6  D3                         BYTE_DEREF
  $9AD7  8C FF 00                   LOADR_imm2             $00FF
  $9ADA  C0                         CMPEQ
  $9ADB  D7 4F 9B                   JUMPT_abs              $9B4F
  $9ADE  0A                         LOADL_quick   ; inline operand = 10
  $9ADF  D3                         BYTE_DEREF
  $9AE0  8B 12                      BYTE_LOADR_imm1        +18
  $9AE2  B5                         MULT
  $9AE3  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $9AE6  BB                         ADD
  $9AE7  2B                         STORE_quick   ; inline operand = 11
  $9AE8  0B                         LOADL_quick   ; inline operand = 11
  $9AE9  7E                         ADD_qimm   ; inline operand = 14
  $9AEA  B0                         DEREF
  $9AEB  8C FA 00                   LOADR_imm2             $00FA
  $9AEE  C9                         UCMPGE
  $9AEF  D8 4F 9B                   JUMPF_abs              $9B4F
  $9AF2  0B                         LOADL_quick   ; inline operand = 11
  $9AF3  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $9AF6  BC                         SUB
  $9AF7  8B 12                      BYTE_LOADR_imm1        +18
  $9AF9  B8                         UDIV
  $9AFA  B3                         PUSHL
  $9AFB  E9 69 C1 02                CALL_abs_imm1          $C169 {native}, $02
  $9AFF  D2                         LSHIFT1
  $9B00  8C 59 72                   LOADR_imm2             $7259
  $9B03  BB                         ADD
  $9B04  B0                         DEREF
  $9B05  D7 4F 9B                   JUMPT_abs              $9B4F
  $9B08  AC 15 CF                   CALL_abs               $CF15 (msgbox_de5c) {bytecode}
  $9B0B  3B                         PUSH_quick   ; inline operand = 11
  $9B0C  E9 7F D2 02                CALL_abs_imm1          $D27F (sub_matches_player2) {bytecode}, $02
  $9B10  D8 26 9B                   JUMPF_abs              $9B26
  $9B13  3B                         PUSH_quick   ; inline operand = 11
  $9B14  E9 B8 D1 02                CALL_abs_imm1          $D1B8 (load_char_record) {bytecode}, $02
  $9B18  B3                         PUSHL
  $9B19  8E 4C B9                   PUSH_imm2              $B94C (msg_brother_we_have_received_theimperial)
  $9B1C  E9 35 CF 04                CALL_abs_imm1          $CF35 (draw_titled_de64) {bytecode}, $04
  $9B20  AC 6C 9A                   CALL_abs               $9A6C (play_edict_cutscene) {bytecode}
  $9B23  D6 3A 9B                   JUMP_abs               $9B3A
 >$9B26  3B                         PUSH_quick   ; inline operand = 11
  $9B27  E9 B8 D1 02                CALL_abs_imm1          $D1B8 (load_char_record) {bytecode}, $02
  $9B2B  B3                         PUSHL
  $9B2C  8E 7D B9                   PUSH_imm2              $B97D (msg_brother_hasreceived_the_imperial_edict)
  $9B2F  E9 35 CF 04                CALL_abs_imm1          $CF35 (draw_titled_de64) {bytecode}, $04
  $9B33  8E A9 B9                   PUSH_imm2              $B9A9
  $9B36  E9 35 CF 02                CALL_abs_imm1          $CF35 (draw_titled_de64) {bytecode}, $02
 >$9B3A  0B                         LOADL_quick   ; inline operand = 11
  $9B3B  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $9B3E  BC                         SUB
  $9B3F  8B 12                      BYTE_LOADR_imm1        +18
  $9B41  B8                         UDIV
  $9B42  B3                         PUSHL
  $9B43  E9 69 C1 02                CALL_abs_imm1          $C169 {native}, $02
  $9B47  D2                         LSHIFT1
  $9B48  8C 59 72                   LOADR_imm2             $7259
  $9B4B  BB                         ADD
  $9B4C  B3                         PUSHL
  $9B4D  41                         LOADL_qimm   ; inline operand = 1
  $9B4E  B1                         POPSTORE
 >$9B4F  09                         LOADL_quick   ; inline operand = 9
  $9B50  D1                         DEC
  $9B51  29                         STORE_quick   ; inline operand = 9
  $9B52  D0                         INC
  $9B53  0A                         LOADL_quick   ; inline operand = 10
  $9B54  D0                         INC
  $9B55  2A                         STORE_quick   ; inline operand = 10
  $9B56  D1                         DEC
  $9B57  09                         LOADL_quick   ; inline operand = 9
  $9B58  D7 D5 9A                   JUMPT_abs              $9AD5
  $9B5B  CF                         RETURN

; ============================================================
; sub $9B5C   (frame_off=-6, body @ $9B61)
; ============================================================
  $9B61  8D 46                      BYTE_PUSH_imm1         +70
  $9B63  E9 97 DC 02                CALL_abs_imm1          $DC97 (roll_percent) {bytecode}, $02
  $9B67  D8 70 9B                   JUMPF_abs              $9B70
  $9B6A  AC E4 85                   CALL_abs               $85E4 (highest_popularity_lord) {bytecode}
  $9B6D  D6 73 9B                   JUMP_abs               $9B73
 >$9B70  AC 25 86                   CALL_abs               $8625 (random_lord) {bytecode}
 >$9B73  2B                         STORE_quick   ; inline operand = 11
  $9B74  0B                         LOADL_quick   ; inline operand = 11
  $9B75  D7 79 9B                   JUMPT_abs              $9B79
  $9B78  CF                         RETURN
 >$9B79  0B                         LOADL_quick   ; inline operand = 11
  $9B7A  7E                         ADD_qimm   ; inline operand = 14
  $9B7B  B0                         DEREF
  $9B7C  2A                         STORE_quick   ; inline operand = 10
  $9B7D  0A                         LOADL_quick   ; inline operand = 10
  $9B7E  8B 32                      BYTE_LOADR_imm1        +50
  $9B80  C6                         UCMPLT
  $9B81  D8 88 9B                   JUMPF_abs              $9B88
  $9B84  40                         LOADL_qimm   ; inline operand = 0
  $9B85  D6 C4 9B                   JUMP_abs               $9BC4
 >$9B88  0A                         LOADL_quick   ; inline operand = 10
  $9B89  8B 64                      BYTE_LOADR_imm1        +100
  $9B8B  C6                         UCMPLT
  $9B8C  D8 93 9B                   JUMPF_abs              $9B93
  $9B8F  41                         LOADL_qimm   ; inline operand = 1
  $9B90  D6 C4 9B                   JUMP_abs               $9BC4
 >$9B93  0A                         LOADL_quick   ; inline operand = 10
  $9B94  8C 96 00                   LOADR_imm2             $0096
  $9B97  C6                         UCMPLT
  $9B98  D8 9F 9B                   JUMPF_abs              $9B9F
  $9B9B  42                         LOADL_qimm   ; inline operand = 2
  $9B9C  D6 C4 9B                   JUMP_abs               $9BC4
 >$9B9F  0A                         LOADL_quick   ; inline operand = 10
  $9BA0  8C C8 00                   LOADR_imm2             $00C8
  $9BA3  C6                         UCMPLT
  $9BA4  D8 AB 9B                   JUMPF_abs              $9BAB
  $9BA7  43                         LOADL_qimm   ; inline operand = 3
  $9BA8  D6 C4 9B                   JUMP_abs               $9BC4
 >$9BAB  0A                         LOADL_quick   ; inline operand = 10
  $9BAC  8C FA 00                   LOADR_imm2             $00FA
  $9BAF  C6                         UCMPLT
  $9BB0  D8 B7 9B                   JUMPF_abs              $9BB7
  $9BB3  44                         LOADL_qimm   ; inline operand = 4
  $9BB4  D6 C4 9B                   JUMP_abs               $9BC4
 >$9BB7  0A                         LOADL_quick   ; inline operand = 10
  $9BB8  8C 90 01                   LOADR_imm2             $0190
  $9BBB  C6                         UCMPLT
  $9BBC  D8 C3 9B                   JUMPF_abs              $9BC3
  $9BBF  45                         LOADL_qimm   ; inline operand = 5
  $9BC0  D6 C4 9B                   JUMP_abs               $9BC4
 >$9BC3  46                         LOADL_qimm   ; inline operand = 6
 >$9BC4  29                         STORE_quick   ; inline operand = 9
  $9BC5  AC 15 CF                   CALL_abs               $CF15 (msgbox_de5c) {bytecode}
  $9BC8  09                         LOADL_quick   ; inline operand = 9
  $9BC9  D7 DB 9B                   JUMPT_abs              $9BDB
  $9BCC  09                         LOADL_quick   ; inline operand = 9
  $9BCD  D2                         LSHIFT1
  $9BCE  8C 67 B4                   LOADR_imm2             $B467 (tbl_edict_str)
  $9BD1  BB                         ADD
  $9BD2  B0                         DEREF
  $9BD3  B3                         PUSHL
  $9BD4  E9 8B CF 02                CALL_abs_imm1          $CF8B (draw_label_de6c) {bytecode}, $02
  $9BD8  D6 F4 9B                   JUMP_abs               $9BF4
 >$9BDB  8E 54 B4                   PUSH_imm2              $B454 (msg_emperor_hui_zhong)
  $9BDE  E9 8B CF 02                CALL_abs_imm1          $CF8B (draw_label_de6c) {bytecode}, $02
  $9BE2  3B                         PUSH_quick   ; inline operand = 11
  $9BE3  E9 B8 D1 02                CALL_abs_imm1          $D1B8 (load_char_record) {bytecode}, $02
  $9BE7  B3                         PUSHL
  $9BE8  09                         LOADL_quick   ; inline operand = 9
  $9BE9  D2                         LSHIFT1
  $9BEA  8C 67 B4                   LOADR_imm2             $B467 (tbl_edict_str)
  $9BED  BB                         ADD
  $9BEE  B0                         DEREF
  $9BEF  B3                         PUSHL
  $9BF0  E9 35 CF 04                CALL_abs_imm1          $CF35 (draw_titled_de64) {bytecode}, $04
 >$9BF4  61                         PUSH_qimm   ; inline operand = 1
  $9BF5  61                         PUSH_qimm   ; inline operand = 1
  $9BF6  6C                         PUSH_qimm   ; inline operand = 12
  $9BF7  62                         PUSH_qimm   ; inline operand = 2
  $9BF8  60                         PUSH_qimm   ; inline operand = 0
  $9BF9  8E A5 A7                   PUSH_imm2              $A7A5
  $9BFC  8E F0 00                   PUSH_imm2              $00F0
  $9BFF  62                         PUSH_qimm   ; inline operand = 2
  $9C00  E9 18 C1 10                CALL_abs_imm1          $C118 (call_in_bank) {native}, $10
  $9C04  8E F3 00                   PUSH_imm2              $00F3
  $9C07  8E 24 BA                   PUSH_imm2              $BA24
  $9C0A  8E D8 B7                   PUSH_imm2              $B7D8 (msg_ave_waitedlong_enough_prepare_for)
  $9C0D  68                         PUSH_qimm   ; inline operand = 8
  $9C0E  8D 1C                      BYTE_PUSH_imm1         +28
  $9C10  6C                         PUSH_qimm   ; inline operand = 12
  $9C11  62                         PUSH_qimm   ; inline operand = 2
  $9C12  68                         PUSH_qimm   ; inline operand = 8
  $9C13  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $9C17  8D 26                      BYTE_PUSH_imm1         +38
  $9C19  6D                         PUSH_qimm   ; inline operand = 13
  $9C1A  63                         PUSH_qimm   ; inline operand = 3
  $9C1B  8E 66 B3                   PUSH_imm2              $B366
  $9C1E  8E F0 00                   PUSH_imm2              $00F0
  $9C21  62                         PUSH_qimm   ; inline operand = 2
  $9C22  E9 18 C1 0C                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0C
  $9C26  8E F3 00                   PUSH_imm2              $00F3
  $9C29  60                         PUSH_qimm   ; inline operand = 0
  $9C2A  8E B8 B8                   PUSH_imm2              $B8B8 (msg_s_lost)
  $9C2D  66                         PUSH_qimm   ; inline operand = 6
  $9C2E  8D 15                      BYTE_PUSH_imm1         +21
  $9C30  6D                         PUSH_qimm   ; inline operand = 13
  $9C31  68                         PUSH_qimm   ; inline operand = 8
  $9C32  68                         PUSH_qimm   ; inline operand = 8
  $9C33  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $9C37  6E                         PUSH_qimm   ; inline operand = 14
  $9C38  69                         PUSH_qimm   ; inline operand = 9
  $9C39  E9 3A C4 04                CALL_abs_imm1          $C43A (set_cursor_xy) {bytecode}, $04
  $9C3D  09                         LOADL_quick   ; inline operand = 9
  $9C3E  D2                         LSHIFT1
  $9C3F  8C B5 B5                   LOADR_imm2             $B5B5 (tbl_edict_fmt)
  $9C42  BB                         ADD
  $9C43  B0                         DEREF
  $9C44  B3                         PUSHL
  $9C45  8E AE B9                   PUSH_imm2              $B9AE
  $9C48  E9 87 C6 04                CALL_abs_imm1          $C687 (draw_format) {bytecode}, $04
  $9C4C  8E 42 A8                   PUSH_imm2              $A842
  $9C4F  8E F0 00                   PUSH_imm2              $00F0
  $9C52  62                         PUSH_qimm   ; inline operand = 2
  $9C53  E9 18 C1 06                CALL_abs_imm1          $C118 (call_in_bank) {native}, $06
  $9C57  CF                         RETURN

; ============================================================
; sub $9C58   (frame_off=-12, body @ $9C5D)
; ============================================================
  $9C5D  0C                         LOADL_quick   ; inline operand = 12
  $9C5E  76                         ADD_qimm   ; inline operand = 6
  $9C5F  B0                         DEREF
  $9C60  2B                         STORE_quick   ; inline operand = 11
  $9C61  3C                         PUSH_quick   ; inline operand = 12
  $9C62  E9 CE 86 02                CALL_abs_imm1          $86CE (prefecture_officer_count) {bytecode}, $02
  $9C66  2A                         STORE_quick   ; inline operand = 10
  $9C67  A5 F6 71                   BYTE_LOADL_abs         $71F6 (scenario)
  $9C6A  B3                         PUSHL
  $9C6B  4D                         LOADL_qimm   ; inline operand = 13
  $9C6C  B4                         POPR
  $9C6D  BC                         SUB
  $9C6E  29                         STORE_quick   ; inline operand = 9
  $9C6F  0A                         LOADL_quick   ; inline operand = 10
  $9C70  D2                         LSHIFT1
  $9C71  19                         LOADR_quick   ; inline operand = 9
  $9C72  B5                         MULT
  $9C73  28                         STORE_quick   ; inline operand = 8
  $9C74  38                         PUSH_quick   ; inline operand = 8
  $9C75  DE FE FF                   LEAL_far               $FFFE
  $9C78  B3                         PUSHL
  $9C79  E9 75 E1 04                CALL_abs_imm1          $E175 (sub_word_saturating) {bytecode}, $04
  $9C7D  0A                         LOADL_quick   ; inline operand = 10
  $9C7E  51                         LOADR_qimm   ; inline operand = 1
  $9C7F  BE                         URSHIFT
  $9C80  B3                         PUSHL
  $9C81  6B                         PUSH_qimm   ; inline operand = 11
  $9C82  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $9C86  B4                         POPR
  $9C87  BB                         ADD
  $9C88  8F 14                      BYTE_ADD_imm1          +20
  $9C8A  27                         STORE_quick   ; inline operand = 7
  $9C8B  8D 64                      BYTE_PUSH_imm1         +100
  $9C8D  37                         PUSH_quick   ; inline operand = 7
  $9C8E  3B                         PUSH_quick   ; inline operand = 11
  $9C8F  E9 3F E1 06                CALL_abs_imm1          $E13F (muldiv) {bytecode}, $06
  $9C93  26                         STORE_quick   ; inline operand = 6
  $9C94  36                         PUSH_quick   ; inline operand = 6
  $9C95  0C                         LOADL_quick   ; inline operand = 12
  $9C96  76                         ADD_qimm   ; inline operand = 6
  $9C97  B3                         PUSHL
  $9C98  E9 75 E1 04                CALL_abs_imm1          $E175 (sub_word_saturating) {bytecode}, $04
  $9C9C  06                         LOADL_quick   ; inline operand = 6
  $9C9D  CF                         RETURN

; ============================================================
; sub $9C9E   (frame_off=-12, body @ $9CA3)
; ============================================================
  $9CA3  0C                         LOADL_quick   ; inline operand = 12
  $9CA4  78                         ADD_qimm   ; inline operand = 8
  $9CA5  B0                         DEREF
  $9CA6  2B                         STORE_quick   ; inline operand = 11
  $9CA7  3C                         PUSH_quick   ; inline operand = 12
  $9CA8  E9 BA 86 02                CALL_abs_imm1          $86BA (prefecture_population) {bytecode}, $02
  $9CAC  75                         ADD_qimm   ; inline operand = 5
  $9CAD  2A                         STORE_quick   ; inline operand = 10
  $9CAE  A5 F6 71                   BYTE_LOADL_abs         $71F6 (scenario)
  $9CB1  B3                         PUSHL
  $9CB2  4D                         LOADL_qimm   ; inline operand = 13
  $9CB3  B4                         POPR
  $9CB4  BC                         SUB
  $9CB5  29                         STORE_quick   ; inline operand = 9
  $9CB6  0A                         LOADL_quick   ; inline operand = 10
  $9CB7  55                         LOADR_qimm   ; inline operand = 5
  $9CB8  B8                         UDIV
  $9CB9  19                         LOADR_quick   ; inline operand = 9
  $9CBA  B5                         MULT
  $9CBB  28                         STORE_quick   ; inline operand = 8
  $9CBC  38                         PUSH_quick   ; inline operand = 8
  $9CBD  DE FE FF                   LEAL_far               $FFFE
  $9CC0  B3                         PUSHL
  $9CC1  E9 75 E1 04                CALL_abs_imm1          $E175 (sub_word_saturating) {bytecode}, $04
  $9CC5  6B                         PUSH_qimm   ; inline operand = 11
  $9CC6  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $9CCA  B3                         PUSHL
  $9CCB  3C                         PUSH_quick   ; inline operand = 12
  $9CCC  E9 BA 86 02                CALL_abs_imm1          $86BA (prefecture_population) {bytecode}, $02
  $9CD0  8C C8 00                   LOADR_imm2             $00C8
  $9CD3  B8                         UDIV
  $9CD4  B4                         POPR
  $9CD5  BB                         ADD
  $9CD6  8F 14                      BYTE_ADD_imm1          +20
  $9CD8  27                         STORE_quick   ; inline operand = 7
  $9CD9  8D 64                      BYTE_PUSH_imm1         +100
  $9CDB  37                         PUSH_quick   ; inline operand = 7
  $9CDC  3B                         PUSH_quick   ; inline operand = 11
  $9CDD  E9 3F E1 06                CALL_abs_imm1          $E13F (muldiv) {bytecode}, $06
  $9CE1  26                         STORE_quick   ; inline operand = 6
  $9CE2  36                         PUSH_quick   ; inline operand = 6
  $9CE3  0C                         LOADL_quick   ; inline operand = 12
  $9CE4  78                         ADD_qimm   ; inline operand = 8
  $9CE5  B3                         PUSHL
  $9CE6  E9 75 E1 04                CALL_abs_imm1          $E175 (sub_word_saturating) {bytecode}, $04
  $9CEA  06                         LOADL_quick   ; inline operand = 6
  $9CEB  CF                         RETURN

; ============================================================
; sub $9CEC   (frame_off=-24, body @ $9CF1)
; ============================================================
  $9CF1  0C                         LOADL_quick   ; inline operand = 12
  $9CF2  8F 16                      BYTE_ADD_imm1          +22
  $9CF4  B0                         DEREF
  $9CF5  D7 F9 9C                   JUMPT_abs              $9CF9
  $9CF8  CF                         RETURN
 >$9CF9  8A 81 D0                   LOADL_imm2             $D081 (sub_matches_player)
  $9CFC  D8 03 9D                   JUMPF_abs              $9D03
  $9CFF  45                         LOADL_qimm   ; inline operand = 5
  $9D00  D6 11 9D                   JUMP_abs               $9D11
 >$9D03  63                         PUSH_qimm   ; inline operand = 3
  $9D04  62                         PUSH_qimm   ; inline operand = 2
  $9D05  A5 F9 71                   BYTE_LOADL_abs         $71F9 (difficulty)
  $9D08  B3                         PUSHL
  $9D09  E9 3F E1 06                CALL_abs_imm1          $E13F (muldiv) {bytecode}, $06
  $9D0D  B3                         PUSHL
  $9D0E  45                         LOADL_qimm   ; inline operand = 5
  $9D0F  B4                         POPR
  $9D10  BC                         SUB
 >$9D11  B3                         PUSHL
  $9D12  E9 97 DC 02                CALL_abs_imm1          $DC97 (roll_percent) {bytecode}, $02
  $9D16  D7 1A 9D                   JUMPT_abs              $9D1A
  $9D19  CF                         RETURN
 >$9D1A  40                         LOADL_qimm   ; inline operand = 0
  $9D1B  A2 F9 FF                   BYTE_STORE_far         $FFF9
  $9D1E  3C                         PUSH_quick   ; inline operand = 12
  $9D1F  E9 4B 86 02                CALL_abs_imm1          $864B (has_gold_surplus) {bytecode}, $02
  $9D23  29                         STORE_quick   ; inline operand = 9
  $9D24  D8 31 9D                   JUMPF_abs              $9D31
  $9D27  3C                         PUSH_quick   ; inline operand = 12
  $9D28  E9 58 9C 02                CALL_abs_imm1          $9C58 (bandit_extort_gold) {bytecode}, $02
  $9D2C  2A                         STORE_quick   ; inline operand = 10
  $9D2D  41                         LOADL_qimm   ; inline operand = 1
  $9D2E  A2 F9 FF                   BYTE_STORE_far         $FFF9
 >$9D31  09                         LOADL_quick   ; inline operand = 9
  $9D32  D7 48 9D                   JUMPT_abs              $9D48
  $9D35  3C                         PUSH_quick   ; inline operand = 12
  $9D36  E9 83 86 02                CALL_abs_imm1          $8683 (has_food_surplus) {bytecode}, $02
  $9D3A  29                         STORE_quick   ; inline operand = 9
  $9D3B  D8 48 9D                   JUMPF_abs              $9D48
  $9D3E  3C                         PUSH_quick   ; inline operand = 12
  $9D3F  E9 9E 9C 02                CALL_abs_imm1          $9C9E (bandit_extort_food) {bytecode}, $02
  $9D43  2A                         STORE_quick   ; inline operand = 10
  $9D44  42                         LOADL_qimm   ; inline operand = 2
  $9D45  A2 F9 FF                   BYTE_STORE_far         $FFF9
 >$9D48  A0 F9 FF                   BYTE_LOADL_far         $FFF9
  $9D4B  D8 52 9D                   JUMPF_abs              $9D52
  $9D4E  0A                         LOADL_quick   ; inline operand = 10
  $9D4F  D7 53 9D                   JUMPT_abs              $9D53
 >$9D52  CF                         RETURN
 >$9D53  09                         LOADL_quick   ; inline operand = 9
  $9D54  D8 0C 9E                   JUMPF_abs              $9E0C
  $9D57  3C                         PUSH_quick   ; inline operand = 12
  $9D58  E9 81 D0 02                CALL_abs_imm1          $D081 (sub_matches_player) {bytecode}, $02
  $9D5C  D8 0C 9E                   JUMPF_abs              $9E0C
  $9D5F  0C                         LOADL_quick   ; inline operand = 12
  $9D60  8F 16                      BYTE_ADD_imm1          +22
  $9D62  B0                         DEREF
  $9D63  73                         ADD_qimm   ; inline operand = 3
  $9D64  D3                         BYTE_DEREF
  $9D65  8B 12                      BYTE_LOADR_imm1        +18
  $9D67  B5                         MULT
  $9D68  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $9D6B  BB                         ADD
  $9D6C  2B                         STORE_quick   ; inline operand = 11
  $9D6D  0C                         LOADL_quick   ; inline operand = 12
  $9D6E  8F 16                      BYTE_ADD_imm1          +22
  $9D70  B0                         DEREF
  $9D71  B3                         PUSHL
  $9D72  E9 B8 D1 02                CALL_abs_imm1          $D1B8 (load_char_record) {bytecode}, $02
  $9D76  B3                         PUSHL
  $9D77  DE E8 FF                   LEAL_far               $FFE8
  $9D7A  B3                         PUSHL
  $9D7B  E9 7F DD 04                CALL_abs_imm1          $DD7F {native}, $04
  $9D7F  AC 15 CF                   CALL_abs               $CF15 (msgbox_de5c) {bytecode}
  $9D82  A0 F9 FF                   BYTE_LOADL_far         $FFF9
  $9D85  51                         LOADR_qimm   ; inline operand = 1
  $9D86  C0                         CMPEQ
  $9D87  D8 90 9D                   JUMPF_abs              $9D90
  $9D8A  8A 13 BA                   LOADL_imm2             $BA13 (msg_gold)
  $9D8D  D6 93 9D                   JUMP_abs               $9D93
 >$9D90  8A 18 BA                   LOADL_imm2             $BA18 (msg_food)
 >$9D93  B3                         PUSHL
  $9D94  3A                         PUSH_quick   ; inline operand = 10
  $9D95  0C                         LOADL_quick   ; inline operand = 12
  $9D96  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $9D99  BC                         SUB
  $9D9A  8B 18                      BYTE_LOADR_imm1        +24
  $9D9C  B8                         UDIV
  $9D9D  D0                         INC
  $9D9E  B3                         PUSHL
  $9D9F  DE E8 FF                   LEAL_far               $FFE8
  $9DA2  B3                         PUSHL
  $9DA3  3B                         PUSH_quick   ; inline operand = 11
  $9DA4  E9 B8 D1 02                CALL_abs_imm1          $D1B8 (load_char_record) {bytecode}, $02
  $9DA8  B3                         PUSHL
  $9DA9  8E BF B9                   PUSH_imm2              $B9BF (msg_brother_ofprefecture_was_forced_topay)
  $9DAC  E9 35 CF 0C                CALL_abs_imm1          $CF35 (draw_titled_de64) {bytecode}, $0C
  $9DB0  61                         PUSH_qimm   ; inline operand = 1
  $9DB1  61                         PUSH_qimm   ; inline operand = 1
  $9DB2  6C                         PUSH_qimm   ; inline operand = 12
  $9DB3  62                         PUSH_qimm   ; inline operand = 2
  $9DB4  60                         PUSH_qimm   ; inline operand = 0
  $9DB5  8E A5 A7                   PUSH_imm2              $A7A5
  $9DB8  8E F0 00                   PUSH_imm2              $00F0
  $9DBB  62                         PUSH_qimm   ; inline operand = 2
  $9DBC  E9 18 C1 10                CALL_abs_imm1          $C118 (call_in_bank) {native}, $10
  $9DC0  8E F3 00                   PUSH_imm2              $00F3
  $9DC3  8E 24 BA                   PUSH_imm2              $BA24
  $9DC6  8E D8 B7                   PUSH_imm2              $B7D8 (msg_ave_waitedlong_enough_prepare_for)
  $9DC9  68                         PUSH_qimm   ; inline operand = 8
  $9DCA  8D 1C                      BYTE_PUSH_imm1         +28
  $9DCC  6C                         PUSH_qimm   ; inline operand = 12
  $9DCD  62                         PUSH_qimm   ; inline operand = 2
  $9DCE  68                         PUSH_qimm   ; inline operand = 8
  $9DCF  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $9DD3  8E 05 60                   PUSH_imm2              $6005 (char_array)
  $9DD6  6D                         PUSH_qimm   ; inline operand = 13
  $9DD7  63                         PUSH_qimm   ; inline operand = 3
  $9DD8  8E E1 B3                   PUSH_imm2              $B3E1
  $9DDB  8E F0 00                   PUSH_imm2              $00F0
  $9DDE  62                         PUSH_qimm   ; inline operand = 2
  $9DDF  E9 18 C1 0C                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0C
  $9DE3  8E F3 00                   PUSH_imm2              $00F3
  $9DE6  60                         PUSH_qimm   ; inline operand = 0
  $9DE7  8E B8 B8                   PUSH_imm2              $B8B8 (msg_s_lost)
  $9DEA  66                         PUSH_qimm   ; inline operand = 6
  $9DEB  8D 15                      BYTE_PUSH_imm1         +21
  $9DED  6D                         PUSH_qimm   ; inline operand = 13
  $9DEE  68                         PUSH_qimm   ; inline operand = 8
  $9DEF  68                         PUSH_qimm   ; inline operand = 8
  $9DF0  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $9DF4  6F                         PUSH_qimm   ; inline operand = 15
  $9DF5  69                         PUSH_qimm   ; inline operand = 9
  $9DF6  E9 FB C6 04                CALL_abs_imm1          $C6FB (set_cursor_clamped) {bytecode}, $04
  $9DFA  8E 1D BA                   PUSH_imm2              $BA1D (msg_ha_ha_ha_w)
  $9DFD  E9 B5 C7 02                CALL_abs_imm1          $C7B5 (render_text_2x) {bytecode}, $02
  $9E01  8E 42 A8                   PUSH_imm2              $A842
  $9E04  8E F0 00                   PUSH_imm2              $00F0
  $9E07  62                         PUSH_qimm   ; inline operand = 2
  $9E08  E9 18 C1 06                CALL_abs_imm1          $C118 (call_in_bank) {native}, $06
 >$9E0C  CF                         RETURN

; ============================================================
; sub $9E0D   (frame_off=-4, body @ $9E12)
; ============================================================
  $9E12  0C                         LOADL_quick   ; inline operand = 12
  $9E13  77                         ADD_qimm   ; inline operand = 7
  $9E14  2B                         STORE_quick   ; inline operand = 11
  $9E15  61                         PUSH_qimm   ; inline operand = 1
  $9E16  DE FC FF                   LEAL_far               $FFFC
  $9E19  B3                         PUSHL
  $9E1A  0C                         LOADL_quick   ; inline operand = 12
  $9E1B  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $9E1E  BC                         SUB
  $9E1F  8B 12                      BYTE_LOADR_imm1        +18
  $9E21  B8                         UDIV
  $9E22  8B 18                      BYTE_LOADR_imm1        +24
  $9E24  B5                         MULT
  $9E25  8C 17 80                   LOADR_imm2             $8017
  $9E28  BB                         ADD
  $9E29  B3                         PUSHL
  $9E2A  8E FB 00                   PUSH_imm2              $00FB
  $9E2D  61                         PUSH_qimm   ; inline operand = 1
  $9E2E  E9 DC F2 0A                CALL_abs_imm1          $F2DC (memcpy_banked) {native}, $0A
  $9E32  0B                         LOADL_quick   ; inline operand = 11
  $9E33  D0                         INC
  $9E34  D3                         BYTE_DEREF
  $9E35  8B 50                      BYTE_LOADR_imm1        +80
  $9E37  C9                         UCMPGE
  $9E38  D8 40 9E                   JUMPF_abs              $9E40
 >$9E3B  89 32                      BYTE_LOADL_imm1        +50
  $9E3D  D6 67 9E                   JUMP_abs               $9E67
 >$9E40  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $9E43  8C 80 00                   LOADR_imm2             $0080
  $9E46  DA                         AND
  $9E47  D7 4F 9E                   JUMPT_abs              $9E4F
  $9E4A  89 34                      BYTE_LOADL_imm1        +52
  $9E4C  D6 67 9E                   JUMP_abs               $9E67
 >$9E4F  0B                         LOADL_quick   ; inline operand = 11
  $9E50  D3                         BYTE_DEREF
  $9E51  8B 50                      BYTE_LOADR_imm1        +80
  $9E53  C9                         UCMPGE
  $9E54  D7 3B 9E                   JUMPT_abs              $9E3B
  $9E57  0B                         LOADL_quick   ; inline operand = 11
  $9E58  72                         ADD_qimm   ; inline operand = 2
  $9E59  D3                         BYTE_DEREF
  $9E5A  8B 46                      BYTE_LOADR_imm1        +70
  $9E5C  C9                         UCMPGE
  $9E5D  D8 65 9E                   JUMPF_abs              $9E65
  $9E60  89 33                      BYTE_LOADL_imm1        +51
  $9E62  D6 67 9E                   JUMP_abs               $9E67
 >$9E65  89 36                      BYTE_LOADL_imm1        +54
 >$9E67  A2 FD FF                   BYTE_STORE_far         $FFFD
  $9E6A  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $9E6D  B3                         PUSHL
  $9E6E  3C                         PUSH_quick   ; inline operand = 12
  $9E6F  E9 18 D2 04                CALL_abs_imm1          $D218 (set_officer_type) {bytecode}, $04
  $9E73  CF                         RETURN

; ============================================================
; sub $9E74   (frame_off=-16, body @ $9E79)
; ============================================================
  $9E79  89 23                      BYTE_LOADL_imm1        +35
  $9E7B  29                         STORE_quick   ; inline operand = 9
  $9E7C  8A FF 00                   LOADL_imm2             $00FF
  $9E7F  28                         STORE_quick   ; inline operand = 8
  $9E80  DE F0 FF                   LEAL_far               $FFF0
  $9E83  B3                         PUSHL
  $9E84  3C                         PUSH_quick   ; inline operand = 12
  $9E85  8E 4F A0                   PUSH_imm2              $A04F
  $9E88  8E F0 00                   PUSH_imm2              $00F0
  $9E8B  62                         PUSH_qimm   ; inline operand = 2
  $9E8C  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
  $9E90  DE F0 FF                   LEAL_far               $FFF0
 >$9E93  2B                         STORE_quick   ; inline operand = 11
  $9E94  0B                         LOADL_quick   ; inline operand = 11
  $9E95  D3                         BYTE_DEREF
  $9E96  8C FF 00                   LOADR_imm2             $00FF
  $9E99  C1                         CMPNE
  $9E9A  D7 B0 9E                   JUMPT_abs              $9EB0
  $9E9D  08                         LOADL_quick   ; inline operand = 8
  $9E9E  8C FF 00                   LOADR_imm2             $00FF
  $9EA1  C0                         CMPEQ
  $9EA2  D8 AE 9E                   JUMPF_abs              $9EAE
  $9EA5  0C                         LOADL_quick   ; inline operand = 12
  $9EA6  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $9EA9  BC                         SUB
  $9EAA  8B 18                      BYTE_LOADR_imm1        +24
  $9EAC  B8                         UDIV
  $9EAD  28                         STORE_quick   ; inline operand = 8
 >$9EAE  08                         LOADL_quick   ; inline operand = 8
  $9EAF  CF                         RETURN
 >$9EB0  0B                         LOADL_quick   ; inline operand = 11
  $9EB1  D3                         BYTE_DEREF
  $9EB2  8B 18                      BYTE_LOADR_imm1        +24
  $9EB4  B5                         MULT
  $9EB5  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $9EB8  BB                         ADD
  $9EB9  B3                         PUSHL
  $9EBA  E9 E1 86 02                CALL_abs_imm1          $86E1 (prefecture_wanderer_count) {bytecode}, $02
  $9EBE  2A                         STORE_quick   ; inline operand = 10
  $9EBF  09                         LOADL_quick   ; inline operand = 9
  $9EC0  1A                         LOADR_quick   ; inline operand = 10
  $9EC1  C8                         UCMPGT
  $9EC2  D8 CA 9E                   JUMPF_abs              $9ECA
  $9EC5  0B                         LOADL_quick   ; inline operand = 11
  $9EC6  D3                         BYTE_DEREF
  $9EC7  28                         STORE_quick   ; inline operand = 8
  $9EC8  0A                         LOADL_quick   ; inline operand = 10
  $9EC9  29                         STORE_quick   ; inline operand = 9
 >$9ECA  0B                         LOADL_quick   ; inline operand = 11
  $9ECB  D0                         INC
  $9ECC  D6 93 9E                   JUMP_abs               $9E93

; ============================================================
; sub $9ECF   (frame_off=-39, body @ $9ED4)
; ============================================================
  $9ED4  3C                         PUSH_quick   ; inline operand = 12
  $9ED5  E9 0D 9E 02                CALL_abs_imm1          $9E0D (retire_or_promote_officer) {bytecode}, $02
  $9ED9  0C                         LOADL_quick   ; inline operand = 12
  $9EDA  74                         ADD_qimm   ; inline operand = 4
  $9EDB  D3                         BYTE_DEREF
  $9EDC  8B 18                      BYTE_LOADR_imm1        +24
  $9EDE  B5                         MULT
  $9EDF  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $9EE2  BB                         ADD
  $9EE3  2B                         STORE_quick   ; inline operand = 11
  $9EE4  3B                         PUSH_quick   ; inline operand = 11
  $9EE5  E9 81 D0 02                CALL_abs_imm1          $D081 (sub_matches_player) {bytecode}, $02
  $9EE9  D8 82 9F                   JUMPF_abs              $9F82
  $9EEC  3C                         PUSH_quick   ; inline operand = 12
  $9EED  E9 B8 D1 02                CALL_abs_imm1          $D1B8 (load_char_record) {bytecode}, $02
  $9EF1  B3                         PUSHL
  $9EF2  DE D9 FF                   LEAL_far               $FFD9
  $9EF5  B3                         PUSHL
  $9EF6  E9 7F DD 04                CALL_abs_imm1          $DD7F {native}, $04
  $9EFA  AC 15 CF                   CALL_abs               $CF15 (msgbox_de5c) {bytecode}
  $9EFD  0B                         LOADL_quick   ; inline operand = 11
  $9EFE  8F 16                      BYTE_ADD_imm1          +22
  $9F00  B0                         DEREF
  $9F01  73                         ADD_qimm   ; inline operand = 3
  $9F02  D3                         BYTE_DEREF
  $9F03  8B 12                      BYTE_LOADR_imm1        +18
  $9F05  B5                         MULT
  $9F06  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $9F09  BB                         ADD
  $9F0A  2A                         STORE_quick   ; inline operand = 10
  $9F0B  0B                         LOADL_quick   ; inline operand = 11
  $9F0C  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $9F0F  BC                         SUB
  $9F10  8B 18                      BYTE_LOADR_imm1        +24
  $9F12  B8                         UDIV
  $9F13  D0                         INC
  $9F14  B3                         PUSHL
  $9F15  DE D9 FF                   LEAL_far               $FFD9
  $9F18  B3                         PUSHL
  $9F19  3A                         PUSH_quick   ; inline operand = 10
  $9F1A  E9 B8 D1 02                CALL_abs_imm1          $D1B8 (load_char_record) {bytecode}, $02
  $9F1E  B3                         PUSHL
  $9F1F  8E 29 BA                   PUSH_imm2              $BA29 (msg_brother_the_prisoner_of_prefecture)
  $9F22  E9 35 CF 08                CALL_abs_imm1          $CF35 (draw_titled_de64) {bytecode}, $08
  $9F26  61                         PUSH_qimm   ; inline operand = 1
  $9F27  61                         PUSH_qimm   ; inline operand = 1
  $9F28  6C                         PUSH_qimm   ; inline operand = 12
  $9F29  62                         PUSH_qimm   ; inline operand = 2
  $9F2A  60                         PUSH_qimm   ; inline operand = 0
  $9F2B  8E A5 A7                   PUSH_imm2              $A7A5
  $9F2E  8E F0 00                   PUSH_imm2              $00F0
  $9F31  62                         PUSH_qimm   ; inline operand = 2
  $9F32  E9 18 C1 10                CALL_abs_imm1          $C118 (call_in_bank) {native}, $10
  $9F36  8E F3 00                   PUSH_imm2              $00F3
  $9F39  8E 24 BA                   PUSH_imm2              $BA24
  $9F3C  8E D8 B7                   PUSH_imm2              $B7D8 (msg_ave_waitedlong_enough_prepare_for)
  $9F3F  68                         PUSH_qimm   ; inline operand = 8
  $9F40  8D 1C                      BYTE_PUSH_imm1         +28
  $9F42  6C                         PUSH_qimm   ; inline operand = 12
  $9F43  62                         PUSH_qimm   ; inline operand = 2
  $9F44  68                         PUSH_qimm   ; inline operand = 8
  $9F45  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $9F49  8E 05 60                   PUSH_imm2              $6005 (char_array)
  $9F4C  6D                         PUSH_qimm   ; inline operand = 13
  $9F4D  63                         PUSH_qimm   ; inline operand = 3
  $9F4E  8E E1 B3                   PUSH_imm2              $B3E1
  $9F51  8E F0 00                   PUSH_imm2              $00F0
  $9F54  62                         PUSH_qimm   ; inline operand = 2
  $9F55  E9 18 C1 0C                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0C
  $9F59  8E F3 00                   PUSH_imm2              $00F3
  $9F5C  60                         PUSH_qimm   ; inline operand = 0
  $9F5D  8E B8 B8                   PUSH_imm2              $B8B8 (msg_s_lost)
  $9F60  66                         PUSH_qimm   ; inline operand = 6
  $9F61  8D 15                      BYTE_PUSH_imm1         +21
  $9F63  6D                         PUSH_qimm   ; inline operand = 13
  $9F64  68                         PUSH_qimm   ; inline operand = 8
  $9F65  68                         PUSH_qimm   ; inline operand = 8
  $9F66  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $9F6A  6F                         PUSH_qimm   ; inline operand = 15
  $9F6B  69                         PUSH_qimm   ; inline operand = 9
  $9F6C  E9 FB C6 04                CALL_abs_imm1          $C6FB (set_cursor_clamped) {bytecode}, $04
  $9F70  8E 87 BA                   PUSH_imm2              $BA87 (msg_ha_ha_ha_ha_ha)
  $9F73  E9 B5 C7 02                CALL_abs_imm1          $C7B5 (render_text_2x) {bytecode}, $02
  $9F77  8E 42 A8                   PUSH_imm2              $A842
  $9F7A  8E F0 00                   PUSH_imm2              $00F0
  $9F7D  62                         PUSH_qimm   ; inline operand = 2
  $9F7E  E9 18 C1 06                CALL_abs_imm1          $C118 (call_in_bank) {native}, $06
 >$9F82  3B                         PUSH_quick   ; inline operand = 11
  $9F83  E9 74 9E 02                CALL_abs_imm1          $9E74 (least_crowded_neighbor) {bytecode}, $02
  $9F87  29                         STORE_quick   ; inline operand = 9
  $9F88  39                         PUSH_quick   ; inline operand = 9
  $9F89  0C                         LOADL_quick   ; inline operand = 12
  $9F8A  74                         ADD_qimm   ; inline operand = 4
  $9F8B  D3                         BYTE_DEREF
  $9F8C  B3                         PUSHL
  $9F8D  3C                         PUSH_quick   ; inline operand = 12
  $9F8E  E9 57 87 06                CALL_abs_imm1          $8757 (migrate_wanderer) {bytecode}, $06
  $9F92  CF                         RETURN

; ============================================================
; sub $9F93   (frame_off=-3, body @ $9F98)
; ============================================================
  $9F98  0C                         LOADL_quick   ; inline operand = 12
  $9F99  8F 11                      BYTE_ADD_imm1          +17
  $9F9B  D3                         BYTE_DEREF
  $9F9C  8C 80 00                   LOADR_imm2             $0080
  $9F9F  DA                         AND
  $9FA0  D7 B0 9F                   JUMPT_abs              $9FB0
  $9FA3  0C                         LOADL_quick   ; inline operand = 12
  $9FA4  8F 11                      BYTE_ADD_imm1          +17
  $9FA6  D3                         BYTE_DEREF
  $9FA7  8B 3F                      BYTE_LOADR_imm1        +63
  $9FA9  DA                         AND
  $9FAA  8B 20                      BYTE_LOADR_imm1        +32
  $9FAC  C0                         CMPEQ
  $9FAD  D8 B1 9F                   JUMPF_abs              $9FB1
 >$9FB0  CF                         RETURN
 >$9FB1  0C                         LOADL_quick   ; inline operand = 12
  $9FB2  74                         ADD_qimm   ; inline operand = 4
  $9FB3  D3                         BYTE_DEREF
  $9FB4  8B 18                      BYTE_LOADR_imm1        +24
  $9FB6  B5                         MULT
  $9FB7  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $9FBA  BB                         ADD
  $9FBB  2B                         STORE_quick   ; inline operand = 11
  $9FBC  61                         PUSH_qimm   ; inline operand = 1
  $9FBD  DE FD FF                   LEAL_far               $FFFD
  $9FC0  B3                         PUSHL
  $9FC1  0C                         LOADL_quick   ; inline operand = 12
  $9FC2  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $9FC5  BC                         SUB
  $9FC6  8B 12                      BYTE_LOADR_imm1        +18
  $9FC8  B8                         UDIV
  $9FC9  8B 18                      BYTE_LOADR_imm1        +24
  $9FCB  B5                         MULT
  $9FCC  8C 17 80                   LOADR_imm2             $8017
  $9FCF  BB                         ADD
  $9FD0  B3                         PUSHL
  $9FD1  8E FB 00                   PUSH_imm2              $00FB
  $9FD4  61                         PUSH_qimm   ; inline operand = 1
  $9FD5  E9 DC F2 0A                CALL_abs_imm1          $F2DC (memcpy_banked) {native}, $0A
  $9FD9  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $9FDC  8B 1F                      BYTE_LOADR_imm1        +31
  $9FDE  DA                         AND
  $9FDF  90 4C 04                   ADD_imm2               $044C
  $9FE2  A6 F4 71                   LOADR_abs              $71F4 (turn_counter)
  $9FE5  C7                         UCMPLE
  $9FE6  D8 C3 A0                   JUMPF_abs              $A0C3
  $9FE9  0C                         LOADL_quick   ; inline operand = 12
  $9FEA  8F 11                      BYTE_ADD_imm1          +17
  $9FEC  D3                         BYTE_DEREF
  $9FED  8B 3F                      BYTE_LOADR_imm1        +63
  $9FEF  DA                         AND
  $9FF0  8B 20                      BYTE_LOADR_imm1        +32
  $9FF2  C0                         CMPEQ
  $9FF3  D7 C3 A0                   JUMPT_abs              $A0C3
  $9FF6  0C                         LOADL_quick   ; inline operand = 12
  $9FF7  73                         ADD_qimm   ; inline operand = 3
  $9FF8  D3                         BYTE_DEREF
  $9FF9  8B 12                      BYTE_LOADR_imm1        +18
  $9FFB  B5                         MULT
  $9FFC  8C 16 60                   LOADR_imm2             $6016
  $9FFF  BB                         ADD

