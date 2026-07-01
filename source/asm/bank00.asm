VM bytecode disassembly
  ROM:          Bandit Kings of Ancient China (USA).nes
  mode:         bulk dump of bank 0
  opcode spec:  vm-opcodes-v2.toml via nobunaga_vm.OPCODE_INFO (execution-validated lengths)
  labels:       0 CPU addresses named

  bank 0: found 46 bytecode-subroutine stubs

; ============================================================
; sub $8003   (frame_off=+0, body @ $8008)
; ============================================================
  $8008  A4 9C 79                   LOADL_abs              $799C (os_mode)
  $800B  D9 02 00 04 00 18 80 03 00 1C 80 1B ... SWITCH_noncontig       count=2   ; .table 2 (key,target) + default (noncontiguous); SWITCH 4=>$8018 3=>$801C default=>$801B
 >$8018  AC 1C 8B                   CALL_abs               $8B1C (title_menu) {bytecode}
 >$801B  CF                         RETURN
 >$801C  AC 27 90                   CALL_abs               $9027 (endgame_dispatch) {bytecode}
  $801F  D6 1B 80                   JUMP_abs               $801B

; ============================================================
; sub $8022   (frame_off=-32, body @ $8027)
; ============================================================
  $8027  8D 20                      BYTE_PUSH_imm1         +32
  $8029  DE E0 FF                   LEAL_far               $FFE0
  $802C  B3                         PUSHL
  $802D  8E E6 79                   PUSH_imm2              $79E6 (palette_buf)
  $8030  E9 CD E2 06                CALL_abs_imm1          $E2CD (memmove) {bytecode}, $06
  $8034  8D 10                      BYTE_PUSH_imm1         +16
  $8036  DE E0 FF                   LEAL_far               $FFE0
  $8039  B3                         PUSHL
  $803A  3C                         PUSH_quick   ; inline operand = 12
  $803B  8E F3 00                   PUSH_imm2              $00F3
  $803E  62                         PUSH_qimm   ; inline operand = 2
  $803F  E9 DC F2 0A                CALL_abs_imm1          $F2DC (memcpy_banked) {native}, $0A
  $8043  A4 06 7A                   LOADL_abs              $7A06 (palette_loaded)
  $8046  D8 54 80                   JUMPF_abs              $8054
  $8049  DE E0 FF                   LEAL_far               $FFE0
  $804C  B3                         PUSHL
  $804D  E9 02 D6 02                CALL_abs_imm1          $D602 (load_palette) {bytecode}, $02
  $8051  D6 61 80                   JUMP_abs               $8061
 >$8054  8D 20                      BYTE_PUSH_imm1         +32
  $8056  8E E6 79                   PUSH_imm2              $79E6 (palette_buf)
  $8059  DE E0 FF                   LEAL_far               $FFE0
  $805C  B3                         PUSHL
  $805D  E9 CD E2 06                CALL_abs_imm1          $E2CD (memmove) {bytecode}, $06
 >$8061  CF                         RETURN

; ============================================================
; sub $8062   (frame_off=+0, body @ $8067)
; ============================================================
  $8067  60                         PUSH_qimm   ; inline operand = 0
  $8068  E9 33 C7 02                CALL_abs_imm1          $C733 (set_text_mode) {bytecode}, $02
  $806C  CF                         RETURN

; ============================================================
; sub $806D   (frame_off=+0, body @ $8072)
; ============================================================
  $8072  63                         PUSH_qimm   ; inline operand = 3
  $8073  E9 33 C7 02                CALL_abs_imm1          $C733 (set_text_mode) {bytecode}, $02
  $8077  CF                         RETURN

; ============================================================
; sub $8078   (frame_off=+0, body @ $807D)
; ============================================================
  $807D  8E DE 00                   PUSH_imm2              $00DE
  $8080  8E 8F 00                   PUSH_imm2              $008F
  $8083  60                         PUSH_qimm   ; inline operand = 0
  $8084  66                         PUSH_qimm   ; inline operand = 6
  $8085  E9 3F EE 08                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $08
  $8089  60                         PUSH_qimm   ; inline operand = 0
  $808A  60                         PUSH_qimm   ; inline operand = 0
  $808B  8D 18                      BYTE_PUSH_imm1         +24
  $808D  8D 1C                      BYTE_PUSH_imm1         +28
  $808F  63                         PUSH_qimm   ; inline operand = 3
  $8090  62                         PUSH_qimm   ; inline operand = 2
  $8091  67                         PUSH_qimm   ; inline operand = 7
  $8092  E9 3F EE 0E                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0E
  $8096  CF                         RETURN

; ============================================================
; sub $8097   (frame_off=+0, body @ $809C)
; ============================================================
  $809C  8E 9E 00                   PUSH_imm2              $009E
  $809F  8E 94 00                   PUSH_imm2              $0094
  $80A2  0C                         LOADL_quick   ; inline operand = 12
  $80A3  D2                         LSHIFT1
  $80A4  D2                         LSHIFT1
  $80A5  8C 92 93                   LOADR_imm2             $9392
  $80A8  BB                         ADD
  $80A9  D3                         BYTE_DEREF
  $80AA  B3                         PUSHL
  $80AB  0C                         LOADL_quick   ; inline operand = 12
  $80AC  D2                         LSHIFT1
  $80AD  D2                         LSHIFT1
  $80AE  8C 91 93                   LOADR_imm2             $9391
  $80B1  BB                         ADD
  $80B2  D3                         BYTE_DEREF
  $80B3  B3                         PUSHL
  $80B4  0C                         LOADL_quick   ; inline operand = 12
  $80B5  D2                         LSHIFT1
  $80B6  D2                         LSHIFT1
  $80B7  8C 90 93                   LOADR_imm2             $9390
  $80BA  BB                         ADD
  $80BB  D3                         BYTE_DEREF
  $80BC  B3                         PUSHL
  $80BD  0C                         LOADL_quick   ; inline operand = 12
  $80BE  D2                         LSHIFT1
  $80BF  D2                         LSHIFT1
  $80C0  8C 8F 93                   LOADR_imm2             $938F (tbl_menu_box_geom)
  $80C3  BB                         ADD
  $80C4  D3                         BYTE_DEREF
  $80C5  B3                         PUSHL
  $80C6  67                         PUSH_qimm   ; inline operand = 7
  $80C7  E9 3F EE 0E                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0E
  $80CB  60                         PUSH_qimm   ; inline operand = 0
  $80CC  60                         PUSH_qimm   ; inline operand = 0
  $80CD  0C                         LOADL_quick   ; inline operand = 12
  $80CE  D2                         LSHIFT1
  $80CF  D2                         LSHIFT1
  $80D0  8C 92 93                   LOADR_imm2             $9392
  $80D3  BB                         ADD
  $80D4  D3                         BYTE_DEREF
  $80D5  8F FE                      BYTE_ADD_imm1          -2
  $80D7  B3                         PUSHL
  $80D8  0C                         LOADL_quick   ; inline operand = 12
  $80D9  D2                         LSHIFT1
  $80DA  D2                         LSHIFT1
  $80DB  8C 91 93                   LOADR_imm2             $9391
  $80DE  BB                         ADD
  $80DF  D3                         BYTE_DEREF
  $80E0  8F FE                      BYTE_ADD_imm1          -2
  $80E2  B3                         PUSHL
  $80E3  0C                         LOADL_quick   ; inline operand = 12
  $80E4  D2                         LSHIFT1
  $80E5  D2                         LSHIFT1
  $80E6  8C 90 93                   LOADR_imm2             $9390
  $80E9  BB                         ADD
  $80EA  D3                         BYTE_DEREF
  $80EB  D0                         INC
  $80EC  B3                         PUSHL
  $80ED  0C                         LOADL_quick   ; inline operand = 12
  $80EE  D2                         LSHIFT1
  $80EF  D2                         LSHIFT1
  $80F0  8C 8F 93                   LOADR_imm2             $938F (tbl_menu_box_geom)
  $80F3  BB                         ADD
  $80F4  D3                         BYTE_DEREF
  $80F5  D0                         INC
  $80F6  B3                         PUSHL
  $80F7  67                         PUSH_qimm   ; inline operand = 7
  $80F8  E9 3F EE 0E                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0E
  $80FC  CF                         RETURN

; ============================================================
; sub $80FD   (frame_off=+0, body @ $8102)
; ============================================================
  $8102  60                         PUSH_qimm   ; inline operand = 0
  $8103  60                         PUSH_qimm   ; inline operand = 0
  $8104  64                         PUSH_qimm   ; inline operand = 4
  $8105  8D 1C                      BYTE_PUSH_imm1         +28
  $8107  8D 17                      BYTE_PUSH_imm1         +23
  $8109  62                         PUSH_qimm   ; inline operand = 2
  $810A  67                         PUSH_qimm   ; inline operand = 7
  $810B  E9 3F EE 0E                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0E
  $810F  60                         PUSH_qimm   ; inline operand = 0
  $8110  E9 33 C7 02                CALL_abs_imm1          $C733 (set_text_mode) {bytecode}, $02
  $8114  8D 17                      BYTE_PUSH_imm1         +23
  $8116  3C                         PUSH_quick   ; inline operand = 12
  $8117  E9 DA DD 02                CALL_abs_imm1          $DDDA {native}, $02
  $811B  51                         LOADR_qimm   ; inline operand = 1
  $811C  BE                         URSHIFT
  $811D  B3                         PUSHL
  $811E  89 10                      BYTE_LOADL_imm1        +16
  $8120  B4                         POPR
  $8121  BC                         SUB
  $8122  B3                         PUSHL
  $8123  E9 A7 CF 04                CALL_abs_imm1          $CFA7 (at_saved_cursor) {bytecode}, $04
  $8127  3C                         PUSH_quick   ; inline operand = 12
  $8128  E9 8B CF 02                CALL_abs_imm1          $CF8B (draw_label_de6c) {bytecode}, $02
  $812C  CF                         RETURN

; ============================================================
; sub $812D   (frame_off=+0, body @ $8132)
; ============================================================
  $8132  60                         PUSH_qimm   ; inline operand = 0
  $8133  60                         PUSH_qimm   ; inline operand = 0
  $8134  64                         PUSH_qimm   ; inline operand = 4
  $8135  8D 1C                      BYTE_PUSH_imm1         +28
  $8137  8D 17                      BYTE_PUSH_imm1         +23
  $8139  62                         PUSH_qimm   ; inline operand = 2
  $813A  67                         PUSH_qimm   ; inline operand = 7
  $813B  E9 3F EE 0E                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0E
  $813F  60                         PUSH_qimm   ; inline operand = 0
  $8140  E9 33 C7 02                CALL_abs_imm1          $C733 (set_text_mode) {bytecode}, $02
  $8144  8D 18                      BYTE_PUSH_imm1         +24
  $8146  3C                         PUSH_quick   ; inline operand = 12
  $8147  E9 DA DD 02                CALL_abs_imm1          $DDDA {native}, $02
  $814B  51                         LOADR_qimm   ; inline operand = 1
  $814C  BE                         URSHIFT
  $814D  B3                         PUSHL
  $814E  89 10                      BYTE_LOADL_imm1        +16
  $8150  B4                         POPR
  $8151  BC                         SUB
  $8152  B3                         PUSHL
  $8153  E9 A7 CF 04                CALL_abs_imm1          $CFA7 (at_saved_cursor) {bytecode}, $04
  $8157  3C                         PUSH_quick   ; inline operand = 12
  $8158  E9 8B CF 02                CALL_abs_imm1          $CF8B (draw_label_de6c) {bytecode}, $02
  $815C  CF                         RETURN

; ============================================================
; sub $815D   (frame_off=+0, body @ $8162)
; ============================================================
  $8162  AC 62 80                   CALL_abs               $8062 (text_mode_0) {bytecode}
  $8165  8D 19                      BYTE_PUSH_imm1         +25
  $8167  64                         PUSH_qimm   ; inline operand = 4
  $8168  E9 A7 CF 04                CALL_abs_imm1          $CFA7 (at_saved_cursor) {bytecode}, $04
  $816C  A0 0B 00                   BYTE_LOADL_far         $000B
  $816F  B3                         PUSHL
  $8170  8E 97 93                   PUSH_imm2              $9397 (msg_player_choose_which_character)
  $8173  E9 35 CF 04                CALL_abs_imm1          $CF35 (draw_titled_de64) {bytecode}, $04
  $8177  CF                         RETURN

; ============================================================
; sub $8178   (frame_off=+0, body @ $817D)
; ============================================================
  $817D  A0 0F 00                   BYTE_LOADL_far         $000F
  $8180  B3                         PUSHL
  $8181  E9 33 C7 02                CALL_abs_imm1          $C733 (set_text_mode) {bytecode}, $02
  $8185  A0 0D 00                   BYTE_LOADL_far         $000D
  $8188  B3                         PUSHL
  $8189  A0 0B 00                   BYTE_LOADL_far         $000B
  $818C  B3                         PUSHL
  $818D  E9 A7 CF 04                CALL_abs_imm1          $CFA7 (at_saved_cursor) {bytecode}, $04
  $8191  3F                         PUSH_quick   ; inline operand = 15
  $8192  8E BC 93                   PUSH_imm2              $93BC
  $8195  E9 35 CF 04                CALL_abs_imm1          $CF35 (draw_titled_de64) {bytecode}, $04
  $8199  CF                         RETURN

; ============================================================
; sub $819A   (frame_off=+0, body @ $819F)
; ============================================================
  $819F  A0 11 00                   BYTE_LOADL_far         $0011
  $81A2  B3                         PUSHL
  $81A3  E9 33 C7 02                CALL_abs_imm1          $C733 (set_text_mode) {bytecode}, $02
  $81A7  A0 0D 00                   BYTE_LOADL_far         $000D
  $81AA  B3                         PUSHL
  $81AB  A0 0B 00                   BYTE_LOADL_far         $000B
  $81AE  B3                         PUSHL
  $81AF  E9 A7 CF 04                CALL_abs_imm1          $CFA7 (at_saved_cursor) {bytecode}, $04
  $81B3  87 13                      PUSH_near              $13
  $81B5  A0 0F 00                   BYTE_LOADL_far         $000F
  $81B8  B3                         PUSHL
  $81B9  8E C3 93                   PUSH_imm2              $93C3
  $81BC  E9 35 CF 06                CALL_abs_imm1          $CF35 (draw_titled_de64) {bytecode}, $06
  $81C0  CF                         RETURN

; ============================================================
; sub $81C1   (frame_off=+0, body @ $81C6)
; ============================================================
  $81C6  AC 90 C1                   CALL_abs               $C190 (input_pending) {bytecode}
  $81C9  D8 D4 81                   JUMPF_abs              $81D4
  $81CC  AC 9E C1                   CALL_abs               $C19E (read_input) {bytecode}
  $81CF  51                         LOADR_qimm   ; inline operand = 1
  $81D0  C0                         CMPEQ
  $81D1  D7 D8 81                   JUMPT_abs              $81D8
 >$81D4  40                         LOADL_qimm   ; inline operand = 0
  $81D5  D6 D9 81                   JUMP_abs               $81D9
 >$81D8  41                         LOADL_qimm   ; inline operand = 1
 >$81D9  CF                         RETURN

; ============================================================
; sub $81DA   (frame_off=-8, body @ $81DF)
; ============================================================
  $81DF  8A 05 60                   LOADL_imm2             $6005 (char_array)
  $81E2  29                         STORE_quick   ; inline operand = 9
  $81E3  8A 66 7A                   LOADL_imm2             $7A66 (player_side)
  $81E6  28                         STORE_quick   ; inline operand = 8
  $81E7  40                         LOADL_qimm   ; inline operand = 0
  $81E8  D6 40 82                   JUMP_abs               $8240
 >$81EB  81 FD                      LOADL_near             $FD
  $81ED  53                         LOADR_qimm   ; inline operand = 3
  $81EE  BD                         LSHIFT
  $81EF  18                         LOADR_quick   ; inline operand = 8
  $81F0  BB                         ADD
  $81F1  D3                         BYTE_DEREF
  $81F2  A2 FF FF                   BYTE_STORE_far         $FFFF
  $81F5  81 FD                      LOADL_near             $FD
  $81F7  8C 31 72                   LOADR_imm2             $7231 (player_slots)
  $81FA  BB                         ADD
  $81FB  B3                         PUSHL
  $81FC  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $81FF  D4                         BYTE_POPSTORE
  $8200  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8203  8B 12                      BYTE_LOADR_imm1        +18
  $8205  B5                         MULT
  $8206  19                         LOADR_quick   ; inline operand = 9
  $8207  BB                         ADD
  $8208  75                         ADD_qimm   ; inline operand = 5
  $8209  B3                         PUSHL
  $820A  81 FD                      LOADL_near             $FD
  $820C  53                         LOADR_qimm   ; inline operand = 3
  $820D  BD                         LSHIFT
  $820E  18                         LOADR_quick   ; inline operand = 8
  $820F  BB                         ADD
  $8210  D0                         INC
  $8211  D3                         BYTE_DEREF
  $8212  D4                         BYTE_POPSTORE
  $8213  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8216  8B 12                      BYTE_LOADR_imm1        +18
  $8218  B5                         MULT
  $8219  19                         LOADR_quick   ; inline operand = 9
  $821A  BB                         ADD
  $821B  76                         ADD_qimm   ; inline operand = 6
  $821C  B3                         PUSHL
  $821D  81 FD                      LOADL_near             $FD
  $821F  53                         LOADR_qimm   ; inline operand = 3
  $8220  BD                         LSHIFT
  $8221  18                         LOADR_quick   ; inline operand = 8
  $8222  BB                         ADD
  $8223  D0                         INC
  $8224  D3                         BYTE_DEREF
  $8225  D4                         BYTE_POPSTORE
  $8226  63                         PUSH_qimm   ; inline operand = 3
  $8227  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $822A  8B 12                      BYTE_LOADR_imm1        +18
  $822C  B5                         MULT
  $822D  19                         LOADR_quick   ; inline operand = 9
  $822E  BB                         ADD
  $822F  77                         ADD_qimm   ; inline operand = 7
  $8230  B3                         PUSHL
  $8231  81 FD                      LOADL_near             $FD
  $8233  53                         LOADR_qimm   ; inline operand = 3
  $8234  BD                         LSHIFT
  $8235  18                         LOADR_quick   ; inline operand = 8
  $8236  BB                         ADD
  $8237  75                         ADD_qimm   ; inline operand = 5
  $8238  B3                         PUSHL
  $8239  E9 CD E2 06                CALL_abs_imm1          $E2CD (memmove) {bytecode}, $06
  $823D  81 FD                      LOADL_near             $FD
  $823F  D0                         INC
 >$8240  85 FD                      STORE_near             $FD
  $8242  81 FD                      LOADL_near             $FD
  $8244  57                         LOADR_qimm   ; inline operand = 7
  $8245  C6                         UCMPLT
  $8246  D8 57 82                   JUMPF_abs              $8257
  $8249  81 FD                      LOADL_near             $FD
  $824B  53                         LOADR_qimm   ; inline operand = 3
  $824C  BD                         LSHIFT
  $824D  18                         LOADR_quick   ; inline operand = 8
  $824E  BB                         ADD
  $824F  D3                         BYTE_DEREF
  $8250  8C FF 00                   LOADR_imm2             $00FF
  $8253  C1                         CMPNE
  $8254  D7 EB 81                   JUMPT_abs              $81EB
 >$8257  8A 05 60                   LOADL_imm2             $6005 (char_array)
  $825A  29                         STORE_quick   ; inline operand = 9
  $825B  8A FF 00                   LOADL_imm2             $00FF
  $825E  D6 AD 82                   JUMP_abs               $82AD
 >$8261  61                         PUSH_qimm   ; inline operand = 1
  $8262  DE FC FF                   LEAL_far               $FFFC
  $8265  B3                         PUSHL
  $8266  09                         LOADL_quick   ; inline operand = 9
  $8267  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $826A  BC                         SUB
  $826B  8B 12                      BYTE_LOADR_imm1        +18
  $826D  B8                         UDIV
  $826E  8B 18                      BYTE_LOADR_imm1        +24
  $8270  B5                         MULT
  $8271  8C 17 80                   LOADR_imm2             $8017
  $8274  BB                         ADD
  $8275  B3                         PUSHL
  $8276  8E FB 00                   PUSH_imm2              $00FB
  $8279  61                         PUSH_qimm   ; inline operand = 1
  $827A  E9 DC F2 0A                CALL_abs_imm1          $F2DC (memcpy_banked) {native}, $0A
  $827E  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $8281  8B 1F                      BYTE_LOADR_imm1        +31
  $8283  DA                         AND
  $8284  90 4C 04                   ADD_imm2               $044C
  $8287  A6 F4 71                   LOADR_abs              $71F4 (turn_counter)
  $828A  C7                         UCMPLE
  $828B  D8 A6 82                   JUMPF_abs              $82A6
  $828E  09                         LOADL_quick   ; inline operand = 9
  $828F  8F 11                      BYTE_ADD_imm1          +17
  $8291  D3                         BYTE_DEREF
  $8292  8B 3F                      BYTE_LOADR_imm1        +63
  $8294  DA                         AND
  $8295  8B 20                      BYTE_LOADR_imm1        +32
  $8297  C0                         CMPEQ
  $8298  D7 A6 82                   JUMPT_abs              $82A6
  $829B  8E 80 00                   PUSH_imm2              $0080
  $829E  09                         LOADL_quick   ; inline operand = 9
  $829F  8F 11                      BYTE_ADD_imm1          +17
  $82A1  B4                         POPR
  $82A2  B3                         PUSHL
  $82A3  D3                         BYTE_DEREF
  $82A4  DB                         OR
  $82A5  D4                         BYTE_POPSTORE
 >$82A6  09                         LOADL_quick   ; inline operand = 9
  $82A7  8F 12                      BYTE_ADD_imm1          +18
  $82A9  29                         STORE_quick   ; inline operand = 9
  $82AA  81 FD                      LOADL_near             $FD
  $82AC  D1                         DEC
 >$82AD  85 FD                      STORE_near             $FD
  $82AF  81 FD                      LOADL_near             $FD
  $82B1  D7 61 82                   JUMPT_abs              $8261
  $82B4  AC 29 D6                   CALL_abs               $D629 (clear_nametable) {bytecode}
  $82B7  CF                         RETURN

; ============================================================
; sub $82B8   (frame_off=-4, body @ $82BD)
; ============================================================
  $82BD  AC 27 8C                   CALL_abs               $8C27 {native}
  $82C0  2A                         STORE_quick   ; inline operand = 10
  $82C1  0A                         LOADL_quick   ; inline operand = 10
  $82C2  D8 C9 82                   JUMPF_abs              $82C9
  $82C5  40                         LOADL_qimm   ; inline operand = 0
  $82C6  D6 CA 82                   JUMP_abs               $82CA
 >$82C9  41                         LOADL_qimm   ; inline operand = 1
 >$82CA  2B                         STORE_quick   ; inline operand = 11
  $82CB  0B                         LOADL_quick   ; inline operand = 11
  $82CC  A8 FD 71                   STORE_abs              $71FD (resume_flag)
  $82CF  0B                         LOADL_quick   ; inline operand = 11
  $82D0  D7 E3 82                   JUMPT_abs              $82E3
  $82D3  0A                         LOADL_quick   ; inline operand = 10
  $82D4  D1                         DEC
  $82D5  D2                         LSHIFT1
  $82D6  8C CD 93                   LOADR_imm2             $93CD (tbl_savemsg_str)
  $82D9  BB                         ADD
  $82DA  B0                         DEREF
  $82DB  B3                         PUSHL
  $82DC  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
  $82E0  D6 03 83                   JUMP_abs               $8303
 >$82E3  A5 F9 71                   BYTE_LOADL_abs         $71F9 (difficulty)
  $82E6  B3                         PUSHL
  $82E7  8E 5E 94                   PUSH_imm2              $945E (msg_c0game_level_c2)
  $82EA  E9 87 C6 04                CALL_abs_imm1          $C687 (draw_format) {bytecode}, $04
  $82EE  A5 F6 71                   BYTE_LOADL_abs         $71F6 (scenario)
  $82F1  D1                         DEC
  $82F2  D2                         LSHIFT1
  $82F3  8C D1 93                   LOADR_imm2             $93D1
  $82F6  BB                         ADD
  $82F7  B0                         DEREF
  $82F8  B3                         PUSHL
  $82F9  AA F4 71                   PUSH_abs               $71F4 (turn_counter)
  $82FC  8E 79 94                   PUSH_imm2              $9479 (msg_c0start_year_c2_c0)
  $82FF  E9 87 C6 06                CALL_abs_imm1          $C687 (draw_format) {bytecode}, $06
 >$8303  0B                         LOADL_quick   ; inline operand = 11
  $8304  CF                         RETURN

; ============================================================
; sub $8305   (frame_off=-2, body @ $830A)
; ============================================================
  $830A  AC B8 82                   CALL_abs               $82B8 (draw_continue_status) {bytecode}
  $830D  2B                         STORE_quick   ; inline operand = 11
  $830E  0B                         LOADL_quick   ; inline operand = 11
  $830F  CF                         RETURN

; ============================================================
; sub $8310   (frame_off=-5, body @ $8315)
; ============================================================
  $8315  40                         LOADL_qimm   ; inline operand = 0
  $8316  2B                         STORE_quick   ; inline operand = 11
 >$8317  0B                         LOADL_quick   ; inline operand = 11
  $8318  D2                         LSHIFT1
  $8319  8C 43 72                   LOADR_imm2             $7243 (lord_turn_flag)
  $831C  BB                         ADD
  $831D  B0                         DEREF
  $831E  D8 63 83                   JUMPF_abs              $8363
  $8321  A5 43 72                   BYTE_LOADL_abs         $7243 (lord_turn_flag)
  $8324  8B 12                      BYTE_LOADR_imm1        +18
  $8326  B5                         MULT
  $8327  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $832A  BB                         ADD
  $832B  2A                         STORE_quick   ; inline operand = 10
  $832C  3A                         PUSH_quick   ; inline operand = 10
  $832D  E9 7F D2 02                CALL_abs_imm1          $D27F (sub_matches_player2) {bytecode}, $02
  $8331  D7 63 83                   JUMPT_abs              $8363
  $8334  0A                         LOADL_quick   ; inline operand = 10
  $8335  8F 10                      BYTE_ADD_imm1          +16
  $8337  D3                         BYTE_DEREF
  $8338  A2 FB FF                   BYTE_STORE_far         $FFFB
  $833B  8D 64                      BYTE_PUSH_imm1         +100
  $833D  A5 F9 71                   BYTE_LOADL_abs         $71F9 (difficulty)
  $8340  D2                         LSHIFT1
  $8341  B3                         PUSHL
  $8342  DE FB FF                   LEAL_far               $FFFB
  $8345  B3                         PUSHL
  $8346  E9 29 E2 06                CALL_abs_imm1          $E229 (add_byte_clamped) {bytecode}, $06
  $834A  8D 64                      BYTE_PUSH_imm1         +100
  $834C  66                         PUSH_qimm   ; inline operand = 6
  $834D  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $8351  78                         ADD_qimm   ; inline operand = 8
  $8352  B3                         PUSHL
  $8353  DE FB FF                   LEAL_far               $FFFB
  $8356  B3                         PUSHL
  $8357  E9 29 E2 06                CALL_abs_imm1          $E229 (add_byte_clamped) {bytecode}, $06
  $835B  0A                         LOADL_quick   ; inline operand = 10
  $835C  8F 10                      BYTE_ADD_imm1          +16
  $835E  B3                         PUSHL
  $835F  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $8362  D4                         BYTE_POPSTORE
 >$8363  0B                         LOADL_quick   ; inline operand = 11
  $8364  D0                         INC
  $8365  2B                         STORE_quick   ; inline operand = 11
  $8366  0B                         LOADL_quick   ; inline operand = 11
  $8367  5B                         LOADR_qimm   ; inline operand = 11
  $8368  C6                         UCMPLT
  $8369  D7 17 83                   JUMPT_abs              $8317
  $836C  CF                         RETURN

; ============================================================
; sub $836D   (frame_off=-2, body @ $8372)
; ============================================================
  $8372  A4 9E 7A                   LOADL_abs              $7A9E (new_game_flag)
  $8375  D8 AB 83                   JUMPF_abs              $83AB
  $8378  8E 9C 94                   PUSH_imm2              $949C (msg_set_game_at_what_level)
  $837B  E9 FD 80 02                CALL_abs_imm1          $80FD (draw_prompt_row23) {bytecode}, $02
  $837F  8D 19                      BYTE_PUSH_imm1         +25
  $8381  6A                         PUSH_qimm   ; inline operand = 10
  $8382  E9 3A C4 04                CALL_abs_imm1          $C43A (set_cursor_xy) {bytecode}, $04
  $8386  8E B4 94                   PUSH_imm2              $94B4
  $8389  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
 >$838D  61                         PUSH_qimm   ; inline operand = 1
  $838E  60                         PUSH_qimm   ; inline operand = 0
  $838F  63                         PUSH_qimm   ; inline operand = 3
  $8390  8D 19                      BYTE_PUSH_imm1         +25
  $8392  69                         PUSH_qimm   ; inline operand = 9
  $8393  65                         PUSH_qimm   ; inline operand = 5
  $8394  8E 86 A4                   PUSH_imm2              $A486
  $8397  8E F0 00                   PUSH_imm2              $00F0
  $839A  62                         PUSH_qimm   ; inline operand = 2
  $839B  E9 18 C1 12                CALL_abs_imm1          $C118 (call_in_bank) {native}, $12
  $839F  2B                         STORE_quick   ; inline operand = 11
  $83A0  0B                         LOADL_quick   ; inline operand = 11
  $83A1  8B FF                      BYTE_LOADR_imm1        -1
  $83A3  C0                         CMPEQ
  $83A4  D7 8D 83                   JUMPT_abs              $838D
  $83A7  0B                         LOADL_quick   ; inline operand = 11
  $83A8  D6 AC 83                   JUMP_abs               $83AC
 >$83AB  43                         LOADL_qimm   ; inline operand = 3
 >$83AC  A9 F9 71                   BYTE_STORE_abs         $71F9 (difficulty)
  $83AF  8A 67 04                   LOADL_imm2             $0467
  $83B2  A8 F7 71                   STORE_abs              $71F7 (deadline_turn)
  $83B5  CF                         RETURN

; ============================================================
; sub $83B6   (frame_off=-1, body @ $83BB)
; ============================================================
  $83BB  A0 0D 00                   BYTE_LOADL_far         $000D
  $83BE  8B 64                      BYTE_LOADR_imm1        +100
  $83C0  C8                         UCMPGT
  $83C1  D8 C9 83                   JUMPF_abs              $83C9
  $83C4  89 64                      BYTE_LOADL_imm1        +100
  $83C6  A2 0D 00                   BYTE_STORE_far         $000D
 >$83C9  63                         PUSH_qimm   ; inline operand = 3
  $83CA  E9 33 C7 02                CALL_abs_imm1          $C733 (set_text_mode) {bytecode}, $02
 >$83CE  A0 0D 00                   BYTE_LOADL_far         $000D
  $83D1  B3                         PUSHL
  $83D2  6B                         PUSH_qimm   ; inline operand = 11
  $83D3  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $83D7  B4                         POPR
  $83D8  BB                         ADD
  $83D9  8F FA                      BYTE_ADD_imm1          -6
  $83DB  A2 FF FF                   BYTE_STORE_far         $FFFF
  $83DE  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $83E1  8B 64                      BYTE_LOADR_imm1        +100
  $83E3  C8                         UCMPGT
  $83E4  D7 CE 83                   JUMPT_abs              $83CE
  $83E7  A0 0B 00                   BYTE_LOADL_far         $000B
  $83EA  D2                         LSHIFT1
  $83EB  7E                         ADD_qimm   ; inline operand = 14
  $83EC  B3                         PUSHL
  $83ED  6C                         PUSH_qimm   ; inline operand = 12
  $83EE  E9 A7 CF 04                CALL_abs_imm1          $CFA7 (at_saved_cursor) {bytecode}, $04
  $83F2  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $83F5  B3                         PUSHL
  $83F6  8E C2 94                   PUSH_imm2              $94C2
  $83F9  E9 35 CF 04                CALL_abs_imm1          $CF35 (draw_titled_de64) {bytecode}, $04
  $83FD  AC C1 81                   CALL_abs               $81C1 (a_button_pressed) {bytecode}
  $8400  D8 CE 83                   JUMPF_abs              $83CE
 >$8403  AC C1 81                   CALL_abs               $81C1 (a_button_pressed) {bytecode}
  $8406  D7 03 84                   JUMPT_abs              $8403
  $8409  60                         PUSH_qimm   ; inline operand = 0
  $840A  E9 33 C7 02                CALL_abs_imm1          $C733 (set_text_mode) {bytecode}, $02
  $840E  A0 0B 00                   BYTE_LOADL_far         $000B
  $8411  D2                         LSHIFT1
  $8412  7E                         ADD_qimm   ; inline operand = 14
  $8413  B3                         PUSHL
  $8414  6C                         PUSH_qimm   ; inline operand = 12
  $8415  E9 A7 CF 04                CALL_abs_imm1          $CFA7 (at_saved_cursor) {bytecode}, $04
  $8419  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $841C  B3                         PUSHL
  $841D  8E C6 94                   PUSH_imm2              $94C6
  $8420  E9 35 CF 04                CALL_abs_imm1          $CF35 (draw_titled_de64) {bytecode}, $04
  $8424  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $8427  CF                         RETURN

; ============================================================
; sub $8428   (frame_off=+0, body @ $842D)
; ============================================================
  $842D  8E CA 94                   PUSH_imm2              $94CA (msg_body)
  $8430  62                         PUSH_qimm   ; inline operand = 2
  $8431  6E                         PUSH_qimm   ; inline operand = 14
  $8432  63                         PUSH_qimm   ; inline operand = 3
  $8433  E9 78 81 08                CALL_abs_imm1          $8178 (draw_labeled_field) {bytecode}, $08
  $8437  8E CF 94                   PUSH_imm2              $94CF (msg_strength)
  $843A  62                         PUSH_qimm   ; inline operand = 2
  $843B  8D 10                      BYTE_PUSH_imm1         +16
  $843D  63                         PUSH_qimm   ; inline operand = 3
  $843E  E9 78 81 08                CALL_abs_imm1          $8178 (draw_labeled_field) {bytecode}, $08
  $8442  8E D8 94                   PUSH_imm2              $94D8 (msg_dexterity)
  $8445  62                         PUSH_qimm   ; inline operand = 2
  $8446  8D 12                      BYTE_PUSH_imm1         +18
  $8448  63                         PUSH_qimm   ; inline operand = 3
  $8449  E9 78 81 08                CALL_abs_imm1          $8178 (draw_labeled_field) {bytecode}, $08
  $844D  8E E2 94                   PUSH_imm2              $94E2 (msg_wisdom)
  $8450  62                         PUSH_qimm   ; inline operand = 2
  $8451  8D 14                      BYTE_PUSH_imm1         +20
  $8453  63                         PUSH_qimm   ; inline operand = 3
  $8454  E9 78 81 08                CALL_abs_imm1          $8178 (draw_labeled_field) {bytecode}, $08
  $8458  8E E9 94                   PUSH_imm2              $94E9 (msg_integrity)
  $845B  62                         PUSH_qimm   ; inline operand = 2
  $845C  6F                         PUSH_qimm   ; inline operand = 15
  $845D  8D 11                      BYTE_PUSH_imm1         +17
  $845F  E9 78 81 08                CALL_abs_imm1          $8178 (draw_labeled_field) {bytecode}, $08
  $8463  8E F3 94                   PUSH_imm2              $94F3 (msg_mercy)
  $8466  62                         PUSH_qimm   ; inline operand = 2
  $8467  8D 11                      BYTE_PUSH_imm1         +17
  $8469  8D 11                      BYTE_PUSH_imm1         +17
  $846B  E9 78 81 08                CALL_abs_imm1          $8178 (draw_labeled_field) {bytecode}, $08
  $846F  8E F9 94                   PUSH_imm2              $94F9 (msg_courage)
  $8472  62                         PUSH_qimm   ; inline operand = 2
  $8473  8D 13                      BYTE_PUSH_imm1         +19
  $8475  8D 11                      BYTE_PUSH_imm1         +17
  $8477  E9 78 81 08                CALL_abs_imm1          $8178 (draw_labeled_field) {bytecode}, $08
  $847B  CF                         RETURN

; ============================================================
; sub $847C   (frame_off=-31, body @ $8481)
; ============================================================
  $8481  8A 05 60                   LOADL_imm2             $6005 (char_array)
  $8484  85 F9                      STORE_near             $F9
  $8486  8A 04 80                   LOADL_imm2             $8004
  $8489  85 F5                      STORE_near             $F5
  $848B  8A 66 7A                   LOADL_imm2             $7A66 (player_side)
  $848E  85 F3                      STORE_near             $F3
  $8490  A0 0B 00                   BYTE_LOADL_far         $000B
  $8493  53                         LOADR_qimm   ; inline operand = 3
  $8494  BD                         LSHIFT
  $8495  83 F3                      LOADR_near             $F3
  $8497  BB                         ADD
  $8498  D3                         BYTE_DEREF
  $8499  8B 12                      BYTE_LOADR_imm1        +18
  $849B  B5                         MULT
  $849C  83 F9                      LOADR_near             $F9
  $849E  BB                         ADD
  $849F  85 F7                      STORE_near             $F7
  $84A1  AC 62 80                   CALL_abs               $8062 (text_mode_0) {bytecode}
  $84A4  87 F7                      PUSH_near              $F7
  $84A6  66                         PUSH_qimm   ; inline operand = 6
  $84A7  66                         PUSH_qimm   ; inline operand = 6
  $84A8  8E E1 B3                   PUSH_imm2              $B3E1
  $84AB  8E F0 00                   PUSH_imm2              $00F0
  $84AE  62                         PUSH_qimm   ; inline operand = 2
  $84AF  E9 18 C1 0C                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0C
  $84B3  66                         PUSH_qimm   ; inline operand = 6
  $84B4  6D                         PUSH_qimm   ; inline operand = 13
  $84B5  E9 A7 CF 04                CALL_abs_imm1          $CFA7 (at_saved_cursor) {bytecode}, $04
  $84B9  A0 0B 00                   BYTE_LOADL_far         $000B
  $84BC  D0                         INC
  $84BD  B3                         PUSHL
  $84BE  8E 01 95                   PUSH_imm2              $9501 (msg_player)
  $84C1  E9 35 CF 04                CALL_abs_imm1          $CF35 (draw_titled_de64) {bytecode}, $04
  $84C5  68                         PUSH_qimm   ; inline operand = 8
  $84C6  6D                         PUSH_qimm   ; inline operand = 13
  $84C7  E9 A7 CF 04                CALL_abs_imm1          $CFA7 (at_saved_cursor) {bytecode}, $04
  $84CB  87 F7                      PUSH_near              $F7
  $84CD  E9 B8 D1 02                CALL_abs_imm1          $D1B8 (load_char_record) {bytecode}, $02
  $84D1  B3                         PUSHL
  $84D2  8E 0B 95                   PUSH_imm2              $950B
  $84D5  E9 35 CF 04                CALL_abs_imm1          $CF35 (draw_titled_de64) {bytecode}, $04
  $84D9  AC 6D 80                   CALL_abs               $806D (text_mode_3) {bytecode}
  $84DC  AC 28 84                   CALL_abs               $8428 (draw_stat_labels) {bytecode}
  $84DF  40                         LOADL_qimm   ; inline operand = 0
  $84E0  2B                         STORE_quick   ; inline operand = 11
 >$84E1  3B                         PUSH_quick   ; inline operand = 11
  $84E2  87 F7                      PUSH_near              $F7
  $84E4  E9 5E D1 04                CALL_abs_imm1          $D15E (get_char_stat) {bytecode}, $04
  $84E8  A2 FD FF                   BYTE_STORE_far         $FFFD
  $84EB  A0 0B 00                   BYTE_LOADL_far         $000B
  $84EE  53                         LOADR_qimm   ; inline operand = 3
  $84EF  BD                         LSHIFT
  $84F0  83 F3                      LOADR_near             $F3
  $84F2  BB                         ADD
  $84F3  1B                         LOADR_quick   ; inline operand = 11
  $84F4  BB                         ADD
  $84F5  72                         ADD_qimm   ; inline operand = 2
  $84F6  B3                         PUSHL
  $84F7  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $84FA  D4                         BYTE_POPSTORE
  $84FB  0B                         LOADL_quick   ; inline operand = 11
  $84FC  D2                         LSHIFT1
  $84FD  7F                         ADD_qimm   ; inline operand = 15
  $84FE  B3                         PUSHL
  $84FF  8D 1A                      BYTE_PUSH_imm1         +26
  $8501  E9 A7 CF 04                CALL_abs_imm1          $CFA7 (at_saved_cursor) {bytecode}, $04
  $8505  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $8508  B3                         PUSHL
  $8509  8E 10 95                   PUSH_imm2              $9510
  $850C  E9 35 CF 04                CALL_abs_imm1          $CF35 (draw_titled_de64) {bytecode}, $04
  $8510  0B                         LOADL_quick   ; inline operand = 11
  $8511  D0                         INC
  $8512  2B                         STORE_quick   ; inline operand = 11
  $8513  0B                         LOADL_quick   ; inline operand = 11
  $8514  53                         LOADR_qimm   ; inline operand = 3
  $8515  C6                         UCMPLT
  $8516  D7 E1 84                   JUMPT_abs              $84E1
  $8519  AC 7C D6                   CALL_abs               $D67C (fade_in) {bytecode}
 >$851C  8E 14 95                   PUSH_imm2              $9514 (msg_please_press_the_a_button)
  $851F  E9 2D 81 02                CALL_abs_imm1          $812D (draw_prompt_row24) {bytecode}, $02
  $8523  81 F7                      LOADL_near             $F7
  $8525  75                         ADD_qimm   ; inline operand = 5
  $8526  D3                         BYTE_DEREF
  $8527  A2 FD FF                   BYTE_STORE_far         $FFFD
  $852A  A0 0B 00                   BYTE_LOADL_far         $000B
  $852D  53                         LOADR_qimm   ; inline operand = 3
  $852E  BD                         LSHIFT
  $852F  83 F3                      LOADR_near             $F3
  $8531  BB                         ADD
  $8532  D0                         INC
  $8533  B3                         PUSHL
  $8534  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $8537  B3                         PUSHL
  $8538  60                         PUSH_qimm   ; inline operand = 0
  $8539  E9 B6 83 04                CALL_abs_imm1          $83B6 (roll_stat_display) {bytecode}, $04
  $853D  D4                         BYTE_POPSTORE
  $853E  40                         LOADL_qimm   ; inline operand = 0
  $853F  2B                         STORE_quick   ; inline operand = 11
 >$8540  A0 0B 00                   BYTE_LOADL_far         $000B
  $8543  53                         LOADR_qimm   ; inline operand = 3
  $8544  BD                         LSHIFT
  $8545  83 F3                      LOADR_near             $F3
  $8547  BB                         ADD
  $8548  D3                         BYTE_DEREF
  $8549  8B 12                      BYTE_LOADR_imm1        +18
  $854B  B5                         MULT
  $854C  83 F9                      LOADR_near             $F9
  $854E  BB                         ADD
  $854F  1B                         LOADR_quick   ; inline operand = 11
  $8550  BB                         ADD
  $8551  77                         ADD_qimm   ; inline operand = 7
  $8552  D3                         BYTE_DEREF
  $8553  A2 FD FF                   BYTE_STORE_far         $FFFD
  $8556  A0 0B 00                   BYTE_LOADL_far         $000B
  $8559  53                         LOADR_qimm   ; inline operand = 3
  $855A  BD                         LSHIFT
  $855B  83 F3                      LOADR_near             $F3
  $855D  BB                         ADD
  $855E  1B                         LOADR_quick   ; inline operand = 11
  $855F  BB                         ADD
  $8560  75                         ADD_qimm   ; inline operand = 5
  $8561  B3                         PUSHL
  $8562  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $8565  B3                         PUSHL
  $8566  0B                         LOADL_quick   ; inline operand = 11
  $8567  D0                         INC
  $8568  B3                         PUSHL
  $8569  E9 B6 83 04                CALL_abs_imm1          $83B6 (roll_stat_display) {bytecode}, $04
  $856D  D4                         BYTE_POPSTORE
  $856E  0B                         LOADL_quick   ; inline operand = 11
  $856F  D0                         INC
  $8570  2B                         STORE_quick   ; inline operand = 11
  $8571  0B                         LOADL_quick   ; inline operand = 11
  $8572  53                         LOADR_qimm   ; inline operand = 3
  $8573  C6                         UCMPLT
  $8574  D7 40 85                   JUMPT_abs              $8540
  $8577  60                         PUSH_qimm   ; inline operand = 0
  $8578  60                         PUSH_qimm   ; inline operand = 0
  $8579  63                         PUSH_qimm   ; inline operand = 3
  $857A  8D 1C                      BYTE_PUSH_imm1         +28
  $857C  8D 17                      BYTE_PUSH_imm1         +23
  $857E  62                         PUSH_qimm   ; inline operand = 2
  $857F  67                         PUSH_qimm   ; inline operand = 7
  $8580  E9 3F EE 0E                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0E
  $8584  60                         PUSH_qimm   ; inline operand = 0
  $8585  E9 33 C7 02                CALL_abs_imm1          $C733 (set_text_mode) {bytecode}, $02
  $8589  8D 18                      BYTE_PUSH_imm1         +24
  $858B  64                         PUSH_qimm   ; inline operand = 4
  $858C  E9 A7 CF 04                CALL_abs_imm1          $CFA7 (at_saved_cursor) {bytecode}, $04
  $8590  8E 2E 95                   PUSH_imm2              $952E (msg_is_this_all_right)
  $8593  E9 8B CF 02                CALL_abs_imm1          $CF8B (draw_label_de6c) {bytecode}, $02
  $8597  AC 71 CE                   CALL_abs               $CE71 (confirm_dialog) {bytecode}
  $859A  D8 1C 85                   JUMPF_abs              $851C
  $859D  CF                         RETURN

; ============================================================
; sub $859E   (frame_off=-46, body @ $85A3)
; ============================================================
  $85A3  A0 0B 00                   BYTE_LOADL_far         $000B
  $85A6  8C 4E 98                   LOADR_imm2             $984E
  $85A9  BB                         ADD
  $85AA  D3                         BYTE_DEREF
  $85AB  D1                         DEC
  $85AC  2B                         STORE_quick   ; inline operand = 11
  $85AD  40                         LOADL_qimm   ; inline operand = 0
  $85AE  2A                         STORE_quick   ; inline operand = 10
  $85AF  A5 64 7A                   BYTE_LOADL_abs         $7A64 (battle_ui_arg)
  $85B2  29                         STORE_quick   ; inline operand = 9
  $85B3  8A FF 00                   LOADL_imm2             $00FF
  $85B6  28                         STORE_quick   ; inline operand = 8
  $85B7  A0 0B 00                   BYTE_LOADL_far         $000B
  $85BA  57                         LOADR_qimm   ; inline operand = 7
  $85BB  B5                         MULT
  $85BC  19                         LOADR_quick   ; inline operand = 9
  $85BD  BB                         ADD
  $85BE  8C 40 95                   LOADR_imm2             $9540
  $85C1  BB                         ADD
  $85C2  D3                         BYTE_DEREF
  $85C3  27                         STORE_quick   ; inline operand = 7
  $85C4  A5 64 7A                   BYTE_LOADL_abs         $7A64 (battle_ui_arg)
  $85C7  54                         LOADR_qimm   ; inline operand = 4
  $85C8  C6                         UCMPLT
  $85C9  D8 8C 86                   JUMPF_abs              $868C
 >$85CC  4B                         LOADL_qimm   ; inline operand = 11
  $85CD  D6 8E 86                   JUMP_abs               $868E
 >$85D0  09                         LOADL_quick   ; inline operand = 9
  $85D1  28                         STORE_quick   ; inline operand = 8
  $85D2  09                         LOADL_quick   ; inline operand = 9
  $85D3  D2                         LSHIFT1
  $85D4  B3                         PUSHL
  $85D5  A0 0B 00                   BYTE_LOADL_far         $000B
  $85D8  5E                         LOADR_qimm   ; inline operand = 14
  $85D9  B5                         MULT
  $85DA  B4                         POPR
  $85DB  BB                         ADD
  $85DC  8C 16 98                   LOADR_imm2             $9816 (tbl_scenario_officers)
  $85DF  BB                         ADD
  $85E0  B0                         DEREF
  $85E1  8B 18                      BYTE_LOADR_imm1        +24
  $85E3  B5                         MULT
  $85E4  8C 04 80                   LOADR_imm2             $8004
  $85E7  BB                         ADD
  $85E8  25                         STORE_quick   ; inline operand = 5
  $85E9  8D 10                      BYTE_PUSH_imm1         +16
  $85EB  DE D2 FF                   LEAL_far               $FFD2
  $85EE  B3                         PUSHL
  $85EF  35                         PUSH_quick   ; inline operand = 5
  $85F0  8E FB 00                   PUSH_imm2              $00FB
  $85F3  61                         PUSH_qimm   ; inline operand = 1
  $85F4  E9 DC F2 0A                CALL_abs_imm1          $F2DC (memcpy_banked) {native}, $0A
  $85F8  60                         PUSH_qimm   ; inline operand = 0
  $85F9  60                         PUSH_qimm   ; inline operand = 0
  $85FA  61                         PUSH_qimm   ; inline operand = 1
  $85FB  8D 10                      BYTE_PUSH_imm1         +16
  $85FD  8D 16                      BYTE_PUSH_imm1         +22
  $85FF  68                         PUSH_qimm   ; inline operand = 8
  $8600  67                         PUSH_qimm   ; inline operand = 7
  $8601  E9 3F EE 0E                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0E
  $8605  8D 16                      BYTE_PUSH_imm1         +22
  $8607  DE D2 FF                   LEAL_far               $FFD2
  $860A  B3                         PUSHL
  $860B  E9 DA DD 02                CALL_abs_imm1          $DDDA {native}, $02
  $860F  51                         LOADR_qimm   ; inline operand = 1
  $8610  BE                         URSHIFT
  $8611  B3                         PUSHL
  $8612  89 10                      BYTE_LOADL_imm1        +16
  $8614  B4                         POPR
  $8615  BC                         SUB
  $8616  B3                         PUSHL
  $8617  E9 3A C4 04                CALL_abs_imm1          $C43A (set_cursor_xy) {bytecode}, $04
  $861B  DE D2 FF                   LEAL_far               $FFD2
  $861E  B3                         PUSHL
  $861F  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
 >$8623  3A                         PUSH_quick   ; inline operand = 10
  $8624  6A                         PUSH_qimm   ; inline operand = 10
  $8625  E9 0D CC 04                CALL_abs_imm1          $CC0D (read_input_repeat) {bytecode}, $04
  $8629  2A                         STORE_quick   ; inline operand = 10
  $862A  D9 06 00 00 00 47 86 01 00 F6 86 10 ... SWITCH_noncontig       count=6   ; .table 6 (key,target) + default (noncontiguous); SWITCH 0=>$8647 1=>$86F6 16=>$8651 32=>$866D 64=>$86B0 128=>$86D3 default=>$868F
 >$8647  40                         LOADL_qimm   ; inline operand = 0
  $8648  A8 D0 79                   STORE_abs              $79D0 (input_repeat_active)
  $864B  A8 CE 79                   STORE_abs              $79CE (input_repeat_mode)
  $864E  D6 8F 86                   JUMP_abs               $868F
 >$8651  41                         LOADL_qimm   ; inline operand = 1
  $8652  A8 CE 79                   STORE_abs              $79CE (input_repeat_mode)
  $8655  09                         LOADL_quick   ; inline operand = 9
  $8656  53                         LOADR_qimm   ; inline operand = 3
  $8657  C8                         UCMPGT
  $8658  D8 8F 86                   JUMPF_abs              $868F
  $865B  40                         LOADL_qimm   ; inline operand = 0
  $865C  29                         STORE_quick   ; inline operand = 9
  $865D  A0 0B 00                   BYTE_LOADL_far         $000B
  $8660  57                         LOADR_qimm   ; inline operand = 7
  $8661  B5                         MULT
  $8662  19                         LOADR_quick   ; inline operand = 9
  $8663  BB                         ADD
  $8664  8C 40 95                   LOADR_imm2             $9540
  $8667  BB                         ADD
  $8668  D3                         BYTE_DEREF
  $8669  27                         STORE_quick   ; inline operand = 7
  $866A  D6 CC 85                   JUMP_abs               $85CC
 >$866D  41                         LOADL_qimm   ; inline operand = 1
  $866E  A8 CE 79                   STORE_abs              $79CE (input_repeat_mode)
  $8671  09                         LOADL_quick   ; inline operand = 9
  $8672  54                         LOADR_qimm   ; inline operand = 4
  $8673  C6                         UCMPLT
  $8674  D8 8F 86                   JUMPF_abs              $868F
  $8677  0B                         LOADL_quick   ; inline operand = 11
  $8678  53                         LOADR_qimm   ; inline operand = 3
  $8679  C8                         UCMPGT
  $867A  D8 8F 86                   JUMPF_abs              $868F
  $867D  44                         LOADL_qimm   ; inline operand = 4
  $867E  29                         STORE_quick   ; inline operand = 9
  $867F  A0 0B 00                   BYTE_LOADL_far         $000B
  $8682  57                         LOADR_qimm   ; inline operand = 7
  $8683  B5                         MULT
  $8684  19                         LOADR_quick   ; inline operand = 9
  $8685  BB                         ADD
  $8686  8C 40 95                   LOADR_imm2             $9540
  $8689  BB                         ADD
  $868A  D3                         BYTE_DEREF
  $868B  27                         STORE_quick   ; inline operand = 7
 >$868C  89 13                      BYTE_LOADL_imm1        +19
 >$868E  26                         STORE_quick   ; inline operand = 6
 >$868F  8E E2 00                   PUSH_imm2              $00E2
  $8692  60                         PUSH_qimm   ; inline operand = 0
  $8693  06                         LOADL_quick   ; inline operand = 6
  $8694  53                         LOADR_qimm   ; inline operand = 3
  $8695  BD                         LSHIFT
  $8696  D1                         DEC
  $8697  B3                         PUSHL
  $8698  07                         LOADL_quick   ; inline operand = 7
  $8699  53                         LOADR_qimm   ; inline operand = 3
  $869A  BD                         LSHIFT
  $869B  B3                         PUSHL
  $869C  60                         PUSH_qimm   ; inline operand = 0
  $869D  69                         PUSH_qimm   ; inline operand = 9
  $869E  E9 3F EE 0C                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0C
  $86A2  09                         LOADL_quick   ; inline operand = 9
  $86A3  18                         LOADR_quick   ; inline operand = 8
  $86A4  C0                         CMPEQ
  $86A5  D8 D0 85                   JUMPF_abs              $85D0
  $86A8  63                         PUSH_qimm   ; inline operand = 3
  $86A9  E9 37 D6 02                CALL_abs_imm1          $D637 (wait_frames) {bytecode}, $02
  $86AD  D6 23 86                   JUMP_abs               $8623
 >$86B0  41                         LOADL_qimm   ; inline operand = 1
  $86B1  A8 CE 79                   STORE_abs              $79CE (input_repeat_mode)
  $86B4  09                         LOADL_quick   ; inline operand = 9
  $86B5  50                         LOADR_qimm   ; inline operand = 0
  $86B6  C8                         UCMPGT
  $86B7  D8 8F 86                   JUMPF_abs              $868F
  $86BA  09                         LOADL_quick   ; inline operand = 9
  $86BB  D1                         DEC
  $86BC  29                         STORE_quick   ; inline operand = 9
  $86BD  A0 0B 00                   BYTE_LOADL_far         $000B
  $86C0  57                         LOADR_qimm   ; inline operand = 7
  $86C1  B5                         MULT
  $86C2  19                         LOADR_quick   ; inline operand = 9
  $86C3  BB                         ADD
  $86C4  8C 40 95                   LOADR_imm2             $9540
  $86C7  BB                         ADD
  $86C8  D3                         BYTE_DEREF
  $86C9  27                         STORE_quick   ; inline operand = 7
  $86CA  09                         LOADL_quick   ; inline operand = 9
  $86CB  53                         LOADR_qimm   ; inline operand = 3
  $86CC  C0                         CMPEQ
  $86CD  D8 8F 86                   JUMPF_abs              $868F
  $86D0  D6 CC 85                   JUMP_abs               $85CC
 >$86D3  41                         LOADL_qimm   ; inline operand = 1
  $86D4  A8 CE 79                   STORE_abs              $79CE (input_repeat_mode)
  $86D7  09                         LOADL_quick   ; inline operand = 9
  $86D8  1B                         LOADR_quick   ; inline operand = 11
  $86D9  C6                         UCMPLT
  $86DA  D8 8F 86                   JUMPF_abs              $868F
  $86DD  09                         LOADL_quick   ; inline operand = 9
  $86DE  D0                         INC
  $86DF  29                         STORE_quick   ; inline operand = 9
  $86E0  A0 0B 00                   BYTE_LOADL_far         $000B
  $86E3  57                         LOADR_qimm   ; inline operand = 7
  $86E4  B5                         MULT
  $86E5  19                         LOADR_quick   ; inline operand = 9
  $86E6  BB                         ADD
  $86E7  8C 40 95                   LOADR_imm2             $9540
  $86EA  BB                         ADD
  $86EB  D3                         BYTE_DEREF
  $86EC  27                         STORE_quick   ; inline operand = 7
  $86ED  09                         LOADL_quick   ; inline operand = 9
  $86EE  54                         LOADR_qimm   ; inline operand = 4
  $86EF  C0                         CMPEQ
  $86F0  D8 8F 86                   JUMPF_abs              $868F
  $86F3  D6 8C 86                   JUMP_abs               $868C
 >$86F6  60                         PUSH_qimm   ; inline operand = 0
  $86F7  60                         PUSH_qimm   ; inline operand = 0
  $86F8  8E F8 00                   PUSH_imm2              $00F8
  $86FB  60                         PUSH_qimm   ; inline operand = 0
  $86FC  60                         PUSH_qimm   ; inline operand = 0
  $86FD  69                         PUSH_qimm   ; inline operand = 9
  $86FE  E9 3F EE 0C                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0C
  $8702  09                         LOADL_quick   ; inline operand = 9
  $8703  A9 64 7A                   BYTE_STORE_abs         $7A64 (battle_ui_arg)
  $8706  09                         LOADL_quick   ; inline operand = 9
  $8707  D0                         INC
  $8708  CF                         RETURN

; ============================================================
; sub $8709   (frame_off=-103, body @ $870E)
; ============================================================
  $870E  8A 05 60                   LOADL_imm2             $6005 (char_array)
  $8711  85 A1                      STORE_near             $A1
  $8713  8A 04 80                   LOADL_imm2             $8004
  $8716  85 9D                      STORE_near             $9D
  $8718  8A 66 7A                   LOADL_imm2             $7A66 (player_side)
  $871B  85 99                      STORE_near             $99
  $871D  A0 0B 00                   BYTE_LOADL_far         $000B
  $8720  8C 4E 98                   LOADR_imm2             $984E
  $8723  BB                         ADD
  $8724  D3                         BYTE_DEREF
  $8725  55                         LOADR_qimm   ; inline operand = 5
  $8726  C0                         CMPEQ
  $8727  D8 2E 87                   JUMPF_abs              $872E
  $872A  41                         LOADL_qimm   ; inline operand = 1
  $872B  D6 2F 87                   JUMP_abs               $872F
 >$872E  40                         LOADL_qimm   ; inline operand = 0
 >$872F  A2 C7 FF                   BYTE_STORE_far         $FFC7
  $8732  AC 78 80                   CALL_abs               $8078 (draw_main_window) {bytecode}
  $8735  AC 62 80                   CALL_abs               $8062 (text_mode_0) {bytecode}
  $8738  40                         LOADL_qimm   ; inline operand = 0
  $8739  2B                         STORE_quick   ; inline operand = 11
 >$873A  0E                         LOADL_quick   ; inline operand = 14
  $873B  1B                         LOADR_quick   ; inline operand = 11
  $873C  BB                         ADD
  $873D  D3                         BYTE_DEREF
  $873E  8B 12                      BYTE_LOADR_imm1        +18
  $8740  B5                         MULT
  $8741  83 A1                      LOADR_near             $A1
  $8743  BB                         ADD
  $8744  85 9F                      STORE_near             $9F
  $8746  A0 C7 FF                   BYTE_LOADL_far         $FFC7
  $8749  57                         LOADR_qimm   ; inline operand = 7
  $874A  B5                         MULT
  $874B  1B                         LOADR_quick   ; inline operand = 11
  $874C  BB                         ADD
  $874D  8C 68 95                   LOADR_imm2             $9568
  $8750  BB                         ADD
  $8751  D3                         BYTE_DEREF
  $8752  A2 C6 FF                   BYTE_STORE_far         $FFC6
  $8755  0B                         LOADL_quick   ; inline operand = 11
  $8756  8C 76 95                   LOADR_imm2             $9576
  $8759  BB                         ADD
  $875A  D3                         BYTE_DEREF
  $875B  A2 C5 FF                   BYTE_STORE_far         $FFC5
  $875E  0E                         LOADL_quick   ; inline operand = 14
  $875F  1B                         LOADR_quick   ; inline operand = 11
  $8760  BB                         ADD
  $8761  D3                         BYTE_DEREF
  $8762  8B 18                      BYTE_LOADR_imm1        +24
  $8764  B5                         MULT
  $8765  83 9D                      LOADR_near             $9D
  $8767  BB                         ADD
  $8768  85 9B                      STORE_near             $9B
  $876A  0E                         LOADL_quick   ; inline operand = 14
  $876B  1B                         LOADR_quick   ; inline operand = 11
  $876C  BB                         ADD
  $876D  D3                         BYTE_DEREF
  $876E  8C FF 00                   LOADR_imm2             $00FF
  $8771  C1                         CMPNE
  $8772  D8 8A 87                   JUMPF_abs              $878A
  $8775  87 9F                      PUSH_near              $9F
  $8777  A0 C5 FF                   BYTE_LOADL_far         $FFC5
  $877A  B3                         PUSHL
  $877B  A0 C6 FF                   BYTE_LOADL_far         $FFC6
  $877E  B3                         PUSHL
  $877F  8E E1 B3                   PUSH_imm2              $B3E1
  $8782  8E F0 00                   PUSH_imm2              $00F0
  $8785  62                         PUSH_qimm   ; inline operand = 2
  $8786  E9 18 C1 0C                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0C
 >$878A  0B                         LOADL_quick   ; inline operand = 11
  $878B  D0                         INC
  $878C  2B                         STORE_quick   ; inline operand = 11
  $878D  0B                         LOADL_quick   ; inline operand = 11
  $878E  57                         LOADR_qimm   ; inline operand = 7
  $878F  C6                         UCMPLT
  $8790  D7 3A 87                   JUMPT_abs              $873A
  $8793  62                         PUSH_qimm   ; inline operand = 2
  $8794  64                         PUSH_qimm   ; inline operand = 4
  $8795  E9 3F EE 04                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $04
  $8799  B3                         PUSHL
  $879A  60                         PUSH_qimm   ; inline operand = 0
  $879B  8E 7D 95                   PUSH_imm2              $957D
  $879E  63                         PUSH_qimm   ; inline operand = 3
  $879F  8D 12                      BYTE_PUSH_imm1         +18
  $87A1  8D 15                      BYTE_PUSH_imm1         +21
  $87A3  67                         PUSH_qimm   ; inline operand = 7
  $87A4  68                         PUSH_qimm   ; inline operand = 8
  $87A5  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $87A9  8D 20                      BYTE_PUSH_imm1         +32
  $87AB  DE A5 FF                   LEAL_far               $FFA5
  $87AE  B3                         PUSHL
  $87AF  8E E6 79                   PUSH_imm2              $79E6 (palette_buf)
  $87B2  E9 CD E2 06                CALL_abs_imm1          $E2CD (memmove) {bytecode}, $06
  $87B6  68                         PUSH_qimm   ; inline operand = 8
  $87B7  8E E6 79                   PUSH_imm2              $79E6 (palette_buf)
  $87BA  8E 5C 95                   PUSH_imm2              $955C
  $87BD  E9 CD E2 06                CALL_abs_imm1          $E2CD (memmove) {bytecode}, $06
  $87C1  64                         PUSH_qimm   ; inline operand = 4
  $87C2  8E EE 79                   PUSH_imm2              $79EE
  $87C5  8E 64 95                   PUSH_imm2              $9564
  $87C8  E9 CD E2 06                CALL_abs_imm1          $E2CD (memmove) {bytecode}, $06
  $87CC  AC 7C D6                   CALL_abs               $D67C (fade_in) {bytecode}
  $87CF  AC 62 80                   CALL_abs               $8062 (text_mode_0) {bytecode}
  $87D2  40                         LOADL_qimm   ; inline operand = 0
  $87D3  A9 64 7A                   BYTE_STORE_abs         $7A64 (battle_ui_arg)
  $87D6  40                         LOADL_qimm   ; inline operand = 0
  $87D7  D6 B9 88                   JUMP_abs               $88B9
 >$87DA  A0 0B 00                   BYTE_LOADL_far         $000B
  $87DD  8C 4E 98                   LOADR_imm2             $984E
  $87E0  BB                         ADD
  $87E1  D3                         BYTE_DEREF
  $87E2  A2 C9 FF                   BYTE_STORE_far         $FFC9
  $87E5  A0 C9 FF                   BYTE_LOADL_far         $FFC9
  $87E8  B3                         PUSHL
  $87E9  0A                         LOADL_quick   ; inline operand = 10
  $87EA  D0                         INC
  $87EB  B3                         PUSHL
  $87EC  E9 5D 81 04                CALL_abs_imm1          $815D (draw_indexed_title) {bytecode}, $04
  $87F0  A0 0B 00                   BYTE_LOADL_far         $000B
  $87F3  B3                         PUSHL
  $87F4  E9 9E 85 02                CALL_abs_imm1          $859E (select_starting_officer) {bytecode}, $02
  $87F8  85 A3                      STORE_near             $A3
  $87FA  81 A3                      LOADL_near             $A3
  $87FC  D1                         DEC
  $87FD  A2 C8 FF                   BYTE_STORE_far         $FFC8
  $8800  A0 C8 FF                   BYTE_LOADL_far         $FFC8
  $8803  1E                         LOADR_quick   ; inline operand = 14
  $8804  BB                         ADD
  $8805  D3                         BYTE_DEREF
  $8806  8C FF 00                   LOADR_imm2             $00FF
  $8809  C1                         CMPNE
  $880A  D8 DA 87                   JUMPF_abs              $87DA
  $880D  A0 C8 FF                   BYTE_LOADL_far         $FFC8
  $8810  1E                         LOADR_quick   ; inline operand = 14
  $8811  BB                         ADD
  $8812  D3                         BYTE_DEREF
  $8813  8B 12                      BYTE_LOADR_imm1        +18
  $8815  B5                         MULT
  $8816  83 A1                      LOADR_near             $A1
  $8818  BB                         ADD
  $8819  85 9F                      STORE_near             $9F
  $881B  0A                         LOADL_quick   ; inline operand = 10
  $881C  53                         LOADR_qimm   ; inline operand = 3
  $881D  BD                         LSHIFT
  $881E  83 99                      LOADR_near             $99
  $8820  BB                         ADD
  $8821  B3                         PUSHL
  $8822  A0 C8 FF                   BYTE_LOADL_far         $FFC8
  $8825  1E                         LOADR_quick   ; inline operand = 14
  $8826  BB                         ADD
  $8827  D3                         BYTE_DEREF
  $8828  D4                         BYTE_POPSTORE
  $8829  A0 C8 FF                   BYTE_LOADL_far         $FFC8
  $882C  1E                         LOADR_quick   ; inline operand = 14
  $882D  BB                         ADD
  $882E  B3                         PUSHL
  $882F  8A FF 00                   LOADL_imm2             $00FF
  $8832  D4                         BYTE_POPSTORE
  $8833  A0 C8 FF                   BYTE_LOADL_far         $FFC8
  $8836  B3                         PUSHL
  $8837  A0 C7 FF                   BYTE_LOADL_far         $FFC7
  $883A  57                         LOADR_qimm   ; inline operand = 7
  $883B  B5                         MULT
  $883C  B4                         POPR
  $883D  BB                         ADD
  $883E  8C 68 95                   LOADR_imm2             $9568
  $8841  BB                         ADD
  $8842  D3                         BYTE_DEREF
  $8843  A2 C6 FF                   BYTE_STORE_far         $FFC6
  $8846  A0 C8 FF                   BYTE_LOADL_far         $FFC8
  $8849  8C 76 95                   LOADR_imm2             $9576
  $884C  BB                         ADD
  $884D  D3                         BYTE_DEREF
  $884E  A2 C5 FF                   BYTE_STORE_far         $FFC5
  $8851  62                         PUSH_qimm   ; inline operand = 2
  $8852  64                         PUSH_qimm   ; inline operand = 4
  $8853  E9 3F EE 04                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $04
  $8857  B3                         PUSHL
  $8858  DE CE FF                   LEAL_far               $FFCE
  $885B  B3                         PUSHL
  $885C  60                         PUSH_qimm   ; inline operand = 0
  $885D  66                         PUSH_qimm   ; inline operand = 6
  $885E  65                         PUSH_qimm   ; inline operand = 5
  $885F  A0 C5 FF                   BYTE_LOADL_far         $FFC5
  $8862  B3                         PUSHL
  $8863  A0 C6 FF                   BYTE_LOADL_far         $FFC6
  $8866  B3                         PUSHL
  $8867  8D 18                      BYTE_PUSH_imm1         +24
  $8869  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $886D  40                         LOADL_qimm   ; inline operand = 0
  $886E  85 CA                      STORE_near             $CA
  $8870  DE CE FF                   LEAL_far               $FFCE
  $8873  85 CC                      STORE_near             $CC
  $8875  D6 94 88                   JUMP_abs               $8894
 >$8878  8D 3F                      BYTE_PUSH_imm1         +63
  $887A  81 CC                      LOADL_near             $CC
  $887C  B4                         POPR
  $887D  B3                         PUSHL
  $887E  D3                         BYTE_DEREF
  $887F  DA                         AND
  $8880  D4                         BYTE_POPSTORE
  $8881  8D 80                      BYTE_PUSH_imm1         -128
  $8883  81 CC                      LOADL_near             $CC
  $8885  B4                         POPR
  $8886  B3                         PUSHL
  $8887  D3                         BYTE_DEREF
  $8888  DB                         OR
  $8889  D4                         BYTE_POPSTORE
  $888A  81 CC                      LOADL_near             $CC
  $888C  D0                         INC
  $888D  85 CC                      STORE_near             $CC
  $888F  81 CA                      LOADL_near             $CA
  $8891  D0                         INC
  $8892  85 CA                      STORE_near             $CA
 >$8894  81 CA                      LOADL_near             $CA
  $8896  8B 1E                      BYTE_LOADR_imm1        +30
  $8898  C2                         SCMPLT
  $8899  D7 78 88                   JUMPT_abs              $8878
  $889C  62                         PUSH_qimm   ; inline operand = 2
  $889D  64                         PUSH_qimm   ; inline operand = 4
  $889E  E9 3F EE 04                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $04
  $88A2  B3                         PUSHL
  $88A3  DE CE FF                   LEAL_far               $FFCE
  $88A6  B3                         PUSHL
  $88A7  60                         PUSH_qimm   ; inline operand = 0
  $88A8  66                         PUSH_qimm   ; inline operand = 6
  $88A9  65                         PUSH_qimm   ; inline operand = 5
  $88AA  A0 C5 FF                   BYTE_LOADL_far         $FFC5
  $88AD  B3                         PUSHL
  $88AE  A0 C6 FF                   BYTE_LOADL_far         $FFC6
  $88B1  B3                         PUSHL
  $88B2  68                         PUSH_qimm   ; inline operand = 8
  $88B3  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $88B7  0A                         LOADL_quick   ; inline operand = 10
  $88B8  D0                         INC
 >$88B9  2A                         STORE_quick   ; inline operand = 10
  $88BA  A0 0D 00                   BYTE_LOADL_far         $000D
  $88BD  B3                         PUSHL
  $88BE  0A                         LOADL_quick   ; inline operand = 10
  $88BF  B4                         POPR
  $88C0  C7                         UCMPLE
  $88C1  D7 DA 87                   JUMPT_abs              $87DA
  $88C4  8D 20                      BYTE_PUSH_imm1         +32
  $88C6  8E E6 79                   PUSH_imm2              $79E6 (palette_buf)
  $88C9  DE A5 FF                   LEAL_far               $FFA5
  $88CC  B3                         PUSHL
  $88CD  E9 CD E2 06                CALL_abs_imm1          $E2CD (memmove) {bytecode}, $06
  $88D1  AC 6D 80                   CALL_abs               $806D (text_mode_3) {bytecode}
  $88D4  63                         PUSH_qimm   ; inline operand = 3
  $88D5  E9 4C D6 02                CALL_abs_imm1          $D64C (wait_frames_x9) {bytecode}, $02
  $88D9  CF                         RETURN

; ============================================================
; sub $88DA   (frame_off=-5, body @ $88DF)
; ============================================================
  $88DF  8E DB 95                   PUSH_imm2              $95DB (msg_how_many_players)
  $88E2  E9 2D 81 02                CALL_abs_imm1          $812D (draw_prompt_row24) {bytecode}, $02
  $88E6  8D 19                      BYTE_PUSH_imm1         +25
  $88E8  69                         PUSH_qimm   ; inline operand = 9
  $88E9  E9 3A C4 04                CALL_abs_imm1          $C43A (set_cursor_xy) {bytecode}, $04
  $88ED  40                         LOADL_qimm   ; inline operand = 0
  $88EE  D6 FF 88                   JUMP_abs               $88FF
 >$88F1  0B                         LOADL_quick   ; inline operand = 11
  $88F2  D2                         LSHIFT1
  $88F3  8C B3 95                   LOADR_imm2             $95B3 (tbl_playercount_str)
  $88F6  BB                         ADD
  $88F7  B0                         DEREF
  $88F8  B3                         PUSHL
  $88F9  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
  $88FD  0B                         LOADL_quick   ; inline operand = 11
  $88FE  D0                         INC
 >$88FF  2B                         STORE_quick   ; inline operand = 11
  $8900  A0 0B 00                   BYTE_LOADL_far         $000B
  $8903  8C 4E 98                   LOADR_imm2             $984E
  $8906  BB                         ADD
  $8907  D3                         BYTE_DEREF
  $8908  D0                         INC
  $8909  B3                         PUSHL
  $890A  0B                         LOADL_quick   ; inline operand = 11
  $890B  B4                         POPR
  $890C  C6                         UCMPLT
  $890D  D7 F1 88                   JUMPT_abs              $88F1
 >$8910  61                         PUSH_qimm   ; inline operand = 1
  $8911  60                         PUSH_qimm   ; inline operand = 0
  $8912  62                         PUSH_qimm   ; inline operand = 2
  $8913  8D 19                      BYTE_PUSH_imm1         +25
  $8915  69                         PUSH_qimm   ; inline operand = 9
  $8916  A0 0B 00                   BYTE_LOADL_far         $000B
  $8919  8C 4E 98                   LOADR_imm2             $984E
  $891C  BB                         ADD
  $891D  D3                         BYTE_DEREF
  $891E  D0                         INC
  $891F  B3                         PUSHL
  $8920  8E 86 A4                   PUSH_imm2              $A486
  $8923  8E F0 00                   PUSH_imm2              $00F0
  $8926  62                         PUSH_qimm   ; inline operand = 2
  $8927  E9 18 C1 12                CALL_abs_imm1          $C118 (call_in_bank) {native}, $12
  $892B  2A                         STORE_quick   ; inline operand = 10
  $892C  0A                         LOADL_quick   ; inline operand = 10
  $892D  8B FF                      BYTE_LOADR_imm1        -1
  $892F  C0                         CMPEQ
  $8930  D7 10 89                   JUMPT_abs              $8910
  $8933  0A                         LOADL_quick   ; inline operand = 10
  $8934  D1                         DEC
  $8935  A2 FB FF                   BYTE_STORE_far         $FFFB
  $8938  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $893B  D7 42 89                   JUMPT_abs              $8942
  $893E  8A FF 00                   LOADL_imm2             $00FF
  $8941  CF                         RETURN
 >$8942  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $8945  D1                         DEC
  $8946  CF                         RETURN

; ============================================================
; sub $8947   (frame_off=-2, body @ $894C)
; ============================================================
  $894C  8A D2 77                   LOADL_imm2             $77D2
  $894F  8C 04 60                   LOADR_imm2             $6004
  $8952  BC                         SUB
  $8953  2B                         STORE_quick   ; inline operand = 11
  $8954  A0 0B 00                   BYTE_LOADL_far         $000B
  $8957  D7 6C 89                   JUMPT_abs              $896C
  $895A  3B                         PUSH_quick   ; inline operand = 11
  $895B  8E 04 60                   PUSH_imm2              $6004
  $895E  8E 04 A0                   PUSH_imm2              $A004
  $8961  8E F7 00                   PUSH_imm2              $00F7
  $8964  62                         PUSH_qimm   ; inline operand = 2
  $8965  E9 DC F2 0A                CALL_abs_imm1          $F2DC (memcpy_banked) {native}, $0A
  $8969  D6 95 89                   JUMP_abs               $8995
 >$896C  8E 0D 96                   PUSH_imm2              $960D (msg_please_wait)
  $896F  E9 2D 81 02                CALL_abs_imm1          $812D (draw_prompt_row24) {bytecode}, $02
  $8973  A0 0B 00                   BYTE_LOADL_far         $000B
  $8976  53                         LOADR_qimm   ; inline operand = 3
  $8977  BD                         LSHIFT
  $8978  8C ED 95                   LOADR_imm2             $95ED
  $897B  BB                         ADD
  $897C  B3                         PUSHL
  $897D  65                         PUSH_qimm   ; inline operand = 5
  $897E  E9 3F EE 04                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $04
  $8982  3B                         PUSH_quick   ; inline operand = 11
  $8983  8E 04 60                   PUSH_imm2              $6004
  $8986  64                         PUSH_qimm   ; inline operand = 4
  $8987  8D 1F                      BYTE_PUSH_imm1         +31
  $8989  E9 3F EE 08                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $08
  $898D  8E ED 95                   PUSH_imm2              $95ED
  $8990  65                         PUSH_qimm   ; inline operand = 5
  $8991  E9 3F EE 04                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $04
 >$8995  CF                         RETURN

; ============================================================
; sub $8996   (frame_off=-4, body @ $899B)
; ============================================================
  $899B  40                         LOADL_qimm   ; inline operand = 0
  $899C  A2 FE FF                   BYTE_STORE_far         $FFFE
  $899F  AC F2 D6                   CALL_abs               $D6F2 (fade_out) {bytecode}
  $89A2  AC 78 80                   CALL_abs               $8078 (draw_main_window) {bytecode}
  $89A5  AC 62 80                   CALL_abs               $8062 (text_mode_0) {bytecode}
  $89A8  40                         LOADL_qimm   ; inline operand = 0
  $89A9  D6 CA 89                   JUMP_abs               $89CA
 >$89AC  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $89AF  55                         LOADR_qimm   ; inline operand = 5
  $89B0  B5                         MULT
  $89B1  74                         ADD_qimm   ; inline operand = 4
  $89B2  B3                         PUSHL
  $89B3  63                         PUSH_qimm   ; inline operand = 3
  $89B4  E9 3A C4 04                CALL_abs_imm1          $C43A (set_cursor_xy) {bytecode}, $04
  $89B8  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $89BB  D2                         LSHIFT1
  $89BC  8C 1C 96                   LOADR_imm2             $961C (tbl_scenario_str)
  $89BF  BB                         ADD
  $89C0  B0                         DEREF
  $89C1  B3                         PUSHL
  $89C2  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
  $89C6  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $89C9  D0                         INC
 >$89CA  A2 FF FF                   BYTE_STORE_far         $FFFF
  $89CD  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $89D0  54                         LOADR_qimm   ; inline operand = 4
  $89D1  C6                         UCMPLT
  $89D2  D7 AC 89                   JUMPT_abs              $89AC
  $89D5  8E BF 97                   PUSH_imm2              $97BF
  $89D8  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
  $89DC  AC 6D 80                   CALL_abs               $806D (text_mode_3) {bytecode}
  $89DF  AC 7C D6                   CALL_abs               $D67C (fade_in) {bytecode}
  $89E2  8E C3 97                   PUSH_imm2              $97C3 (msg_choose_which_scenario)
  $89E5  E9 2D 81 02                CALL_abs_imm1          $812D (draw_prompt_row24) {bytecode}, $02
  $89E9  64                         PUSH_qimm   ; inline operand = 4
  $89EA  65                         PUSH_qimm   ; inline operand = 5
  $89EB  60                         PUSH_qimm   ; inline operand = 0
  $89EC  64                         PUSH_qimm   ; inline operand = 4
  $89ED  62                         PUSH_qimm   ; inline operand = 2
  $89EE  64                         PUSH_qimm   ; inline operand = 4
  $89EF  8E 86 A4                   PUSH_imm2              $A486
  $89F2  8E F0 00                   PUSH_imm2              $00F0
  $89F5  62                         PUSH_qimm   ; inline operand = 2
  $89F6  E9 18 C1 12                CALL_abs_imm1          $C118 (call_in_bank) {native}, $12
  $89FA  2A                         STORE_quick   ; inline operand = 10
  $89FB  0A                         LOADL_quick   ; inline operand = 10
  $89FC  8B FF                      BYTE_LOADR_imm1        -1
  $89FE  C0                         CMPEQ
  $89FF  D8 0C 8A                   JUMPF_abs              $8A0C
  $8A02  AC F2 D6                   CALL_abs               $D6F2 (fade_out) {bytecode}
  $8A05  AC 78 80                   CALL_abs               $8078 (draw_main_window) {bytecode}
  $8A08  8A FF 00                   LOADL_imm2             $00FF
  $8A0B  CF                         RETURN
 >$8A0C  0A                         LOADL_quick   ; inline operand = 10
  $8A0D  D1                         DEC
  $8A0E  A2 FE FF                   BYTE_STORE_far         $FFFE
  $8A11  AC 6D 80                   CALL_abs               $806D (text_mode_3) {bytecode}
  $8A14  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $8A17  55                         LOADR_qimm   ; inline operand = 5
  $8A18  B5                         MULT
  $8A19  74                         ADD_qimm   ; inline operand = 4
  $8A1A  B3                         PUSHL
  $8A1B  63                         PUSH_qimm   ; inline operand = 3
  $8A1C  E9 3A C4 04                CALL_abs_imm1          $C43A (set_cursor_xy) {bytecode}, $04
  $8A20  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $8A23  D2                         LSHIFT1
  $8A24  8C 1C 96                   LOADR_imm2             $961C (tbl_scenario_str)
  $8A27  BB                         ADD
  $8A28  B0                         DEREF
  $8A29  B3                         PUSHL
  $8A2A  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
  $8A2E  8E DA 97                   PUSH_imm2              $97DA
  $8A31  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
  $8A35  AC 62 80                   CALL_abs               $8062 (text_mode_0) {bytecode}
  $8A38  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $8A3B  B3                         PUSHL
  $8A3C  E9 47 89 02                CALL_abs_imm1          $8947 (load_scenario_data) {bytecode}, $02
  $8A40  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $8A43  CF                         RETURN

; ============================================================
; sub $8A44   (frame_off=-14, body @ $8A49)
; ============================================================
  $8A49  41                         LOADL_qimm   ; inline operand = 1
  $8A4A  A8 9E 7A                   STORE_abs              $7A9E (new_game_flag)
  $8A4D  AC 96 89                   CALL_abs               $8996 (select_scenario) {bytecode}
  $8A50  A2 FB FF                   BYTE_STORE_far         $FFFB
  $8A53  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $8A56  8C FF 00                   LOADR_imm2             $00FF
  $8A59  C0                         CMPEQ
  $8A5A  D8 5F 8A                   JUMPF_abs              $8A5F
  $8A5D  40                         LOADL_qimm   ; inline operand = 0
  $8A5E  CF                         RETURN
 >$8A5F  40                         LOADL_qimm   ; inline operand = 0
  $8A60  2B                         STORE_quick   ; inline operand = 11
 >$8A61  DE F2 FF                   LEAL_far               $FFF2
  $8A64  B3                         PUSHL
  $8A65  0B                         LOADL_quick   ; inline operand = 11
  $8A66  B4                         POPR
  $8A67  BB                         ADD
  $8A68  B3                         PUSHL
  $8A69  0B                         LOADL_quick   ; inline operand = 11
  $8A6A  D2                         LSHIFT1
  $8A6B  B3                         PUSHL
  $8A6C  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $8A6F  5E                         LOADR_qimm   ; inline operand = 14
  $8A70  B5                         MULT
  $8A71  B4                         POPR
  $8A72  BB                         ADD
  $8A73  8C 16 98                   LOADR_imm2             $9816 (tbl_scenario_officers)
  $8A76  BB                         ADD
  $8A77  B0                         DEREF
  $8A78  D4                         BYTE_POPSTORE
  $8A79  0B                         LOADL_quick   ; inline operand = 11
  $8A7A  D0                         INC
  $8A7B  2B                         STORE_quick   ; inline operand = 11
  $8A7C  0B                         LOADL_quick   ; inline operand = 11
  $8A7D  57                         LOADR_qimm   ; inline operand = 7
  $8A7E  C6                         UCMPLT
  $8A7F  D7 61 8A                   JUMPT_abs              $8A61
  $8A82  40                         LOADL_qimm   ; inline operand = 0
  $8A83  A2 F9 FF                   BYTE_STORE_far         $FFF9
  $8A86  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $8A89  B3                         PUSHL
  $8A8A  E9 DA 88 02                CALL_abs_imm1          $88DA (prompt_player_count) {bytecode}, $02
  $8A8E  A2 FA FF                   BYTE_STORE_far         $FFFA
  $8A91  A0 FA FF                   BYTE_LOADL_far         $FFFA
  $8A94  8C FF 00                   LOADR_imm2             $00FF
  $8A97  C0                         CMPEQ
  $8A98  D8 A1 8A                   JUMPF_abs              $8AA1
  $8A9B  40                         LOADL_qimm   ; inline operand = 0
  $8A9C  A8 9E 7A                   STORE_abs              $7A9E (new_game_flag)
  $8A9F  41                         LOADL_qimm   ; inline operand = 1
  $8AA0  CF                         RETURN
 >$8AA1  AC F2 D6                   CALL_abs               $D6F2 (fade_out) {bytecode}
  $8AA4  DE F2 FF                   LEAL_far               $FFF2
  $8AA7  B3                         PUSHL
  $8AA8  A0 FA FF                   BYTE_LOADL_far         $FFFA
  $8AAB  B3                         PUSHL
  $8AAC  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $8AAF  B3                         PUSHL
  $8AB0  E9 09 87 06                CALL_abs_imm1          $8709 (draw_candidate_roster) {bytecode}, $06
  $8AB4  89 38                      BYTE_LOADL_imm1        +56
  $8AB6  A9 E8 79                   BYTE_STORE_abs         $79E8 (event_win_b)
  $8AB9  40                         LOADL_qimm   ; inline operand = 0
  $8ABA  D6 D5 8A                   JUMP_abs               $8AD5
 >$8ABD  AC F2 D6                   CALL_abs               $D6F2 (fade_out) {bytecode}
  $8AC0  64                         PUSH_qimm   ; inline operand = 4
  $8AC1  8E F2 79                   PUSH_imm2              $79F2
  $8AC4  8E DE 97                   PUSH_imm2              $97DE
  $8AC7  E9 CD E2 06                CALL_abs_imm1          $E2CD (memmove) {bytecode}, $06
  $8ACB  AC 78 80                   CALL_abs               $8078 (draw_main_window) {bytecode}
  $8ACE  3A                         PUSH_quick   ; inline operand = 10
  $8ACF  E9 7C 84 02                CALL_abs_imm1          $847C (create_player_officer) {bytecode}, $02
  $8AD3  0A                         LOADL_quick   ; inline operand = 10
  $8AD4  D0                         INC
 >$8AD5  2A                         STORE_quick   ; inline operand = 10
  $8AD6  A0 FA FF                   BYTE_LOADL_far         $FFFA
  $8AD9  B3                         PUSHL
  $8ADA  0A                         LOADL_quick   ; inline operand = 10
  $8ADB  B4                         POPR
  $8ADC  C7                         UCMPLE
  $8ADD  D7 BD 8A                   JUMPT_abs              $8ABD
  $8AE0  41                         LOADL_qimm   ; inline operand = 1
  $8AE1  CF                         RETURN

; ============================================================
; sub $8AE2   (frame_off=-2, body @ $8AE7)
; ============================================================
  $8AE7  AC 44 8A                   CALL_abs               $8A44 (setup_new_game) {bytecode}
  $8AEA  2B                         STORE_quick   ; inline operand = 11
  $8AEB  0B                         LOADL_quick   ; inline operand = 11
  $8AEC  D8 F2 8A                   JUMPF_abs              $8AF2
  $8AEF  AC 6D 83                   CALL_abs               $836D (select_difficulty) {bytecode}
 >$8AF2  0B                         LOADL_quick   ; inline operand = 11
  $8AF3  CF                         RETURN

; ============================================================
; sub $8AF4   (frame_off=-4, body @ $8AF9)
; ============================================================
  $8AF9  8A 66 7A                   LOADL_imm2             $7A66 (player_side)
  $8AFC  2A                         STORE_quick   ; inline operand = 10
  $8AFD  40                         LOADL_qimm   ; inline operand = 0
  $8AFE  2B                         STORE_quick   ; inline operand = 11
 >$8AFF  0B                         LOADL_quick   ; inline operand = 11
  $8B00  53                         LOADR_qimm   ; inline operand = 3
  $8B01  BD                         LSHIFT
  $8B02  1A                         LOADR_quick   ; inline operand = 10
  $8B03  BB                         ADD
  $8B04  B3                         PUSHL
  $8B05  8A FF 00                   LOADL_imm2             $00FF
  $8B08  D4                         BYTE_POPSTORE
  $8B09  0B                         LOADL_quick   ; inline operand = 11
  $8B0A  53                         LOADR_qimm   ; inline operand = 3
  $8B0B  BD                         LSHIFT
  $8B0C  1A                         LOADR_quick   ; inline operand = 10
  $8B0D  BB                         ADD
  $8B0E  D0                         INC
  $8B0F  B3                         PUSHL
  $8B10  40                         LOADL_qimm   ; inline operand = 0
  $8B11  D4                         BYTE_POPSTORE
  $8B12  0B                         LOADL_quick   ; inline operand = 11
  $8B13  D0                         INC
  $8B14  2B                         STORE_quick   ; inline operand = 11
  $8B15  0B                         LOADL_quick   ; inline operand = 11
  $8B16  57                         LOADR_qimm   ; inline operand = 7
  $8B17  C6                         UCMPLT
  $8B18  D7 FF 8A                   JUMPT_abs              $8AFF
  $8B1B  CF                         RETURN

; ============================================================
; sub $8B1C   (frame_off=-13, body @ $8B21)
; ============================================================
  $8B21  62                         PUSH_qimm   ; inline operand = 2
  $8B22  E9 8E E2 02                CALL_abs_imm1          $E28E (play_music_if_enabled) {bytecode}, $02
  $8B26  61                         PUSH_qimm   ; inline operand = 1
  $8B27  E9 A8 E2 02                CALL_abs_imm1          $E2A8 (set_sound_param) {bytecode}, $02
 >$8B2B  AC F4 8A                   CALL_abs               $8AF4 (clear_player_slots) {bytecode}
  $8B2E  AC 78 80                   CALL_abs               $8078 (draw_main_window) {bytecode}
 >$8B31  60                         PUSH_qimm   ; inline operand = 0
  $8B32  E9 97 80 02                CALL_abs_imm1          $8097 (draw_menu_box) {bytecode}, $02
  $8B36  AC 62 80                   CALL_abs               $8062 (text_mode_0) {bytecode}
  $8B39  40                         LOADL_qimm   ; inline operand = 0
  $8B3A  2B                         STORE_quick   ; inline operand = 11
 >$8B3B  0B                         LOADL_quick   ; inline operand = 11
  $8B3C  D2                         LSHIFT1
  $8B3D  8C 68 93                   LOADR_imm2             $9368 (tbl_mainmenu_str)
  $8B40  BB                         ADD
  $8B41  B0                         DEREF
  $8B42  B3                         PUSHL
  $8B43  60                         PUSH_qimm   ; inline operand = 0
  $8B44  0B                         LOADL_quick   ; inline operand = 11
  $8B45  D0                         INC
  $8B46  B3                         PUSHL
  $8B47  0B                         LOADL_quick   ; inline operand = 11
  $8B48  D2                         LSHIFT1
  $8B49  7B                         ADD_qimm   ; inline operand = 11
  $8B4A  B3                         PUSHL
  $8B4B  67                         PUSH_qimm   ; inline operand = 7
  $8B4C  E9 9A 81 0A                CALL_abs_imm1          $819A (draw_numbered_field) {bytecode}, $0A
  $8B50  0B                         LOADL_quick   ; inline operand = 11
  $8B51  D0                         INC
  $8B52  2B                         STORE_quick   ; inline operand = 11
  $8B53  0B                         LOADL_quick   ; inline operand = 11
  $8B54  52                         LOADR_qimm   ; inline operand = 2
  $8B55  C6                         UCMPLT
  $8B56  D7 3B 8B                   JUMPT_abs              $8B3B
  $8B59  AC 6D 80                   CALL_abs               $806D (text_mode_3) {bytecode}
  $8B5C  AC 7C D6                   CALL_abs               $D67C (fade_in) {bytecode}
  $8B5F  8E E2 97                   PUSH_imm2              $97E2 (msg_select_which_option)
  $8B62  E9 FD 80 02                CALL_abs_imm1          $80FD (draw_prompt_row23) {bytecode}, $02
 >$8B66  62                         PUSH_qimm   ; inline operand = 2
  $8B67  62                         PUSH_qimm   ; inline operand = 2
  $8B68  60                         PUSH_qimm   ; inline operand = 0
  $8B69  6B                         PUSH_qimm   ; inline operand = 11
  $8B6A  66                         PUSH_qimm   ; inline operand = 6
  $8B6B  62                         PUSH_qimm   ; inline operand = 2
  $8B6C  8E 86 A4                   PUSH_imm2              $A486
  $8B6F  8E F0 00                   PUSH_imm2              $00F0
  $8B72  62                         PUSH_qimm   ; inline operand = 2
  $8B73  E9 18 C1 12                CALL_abs_imm1          $C118 (call_in_bank) {native}, $12
  $8B77  2A                         STORE_quick   ; inline operand = 10
  $8B78  0A                         LOADL_quick   ; inline operand = 10
  $8B79  8B FF                      BYTE_LOADR_imm1        -1
  $8B7B  C0                         CMPEQ
  $8B7C  D7 66 8B                   JUMPT_abs              $8B66
  $8B7F  AC 62 80                   CALL_abs               $8062 (text_mode_0) {bytecode}
  $8B82  0A                         LOADL_quick   ; inline operand = 10
  $8B83  D1                         DEC
  $8B84  D2                         LSHIFT1
  $8B85  8C 68 93                   LOADR_imm2             $9368 (tbl_mainmenu_str)
  $8B88  BB                         ADD
  $8B89  B0                         DEREF
  $8B8A  B3                         PUSHL
  $8B8B  63                         PUSH_qimm   ; inline operand = 3
  $8B8C  3A                         PUSH_quick   ; inline operand = 10
  $8B8D  0A                         LOADL_quick   ; inline operand = 10
  $8B8E  D1                         DEC
  $8B8F  D2                         LSHIFT1
  $8B90  7B                         ADD_qimm   ; inline operand = 11
  $8B91  B3                         PUSHL
  $8B92  67                         PUSH_qimm   ; inline operand = 7
  $8B93  E9 9A 81 0A                CALL_abs_imm1          $819A (draw_numbered_field) {bytecode}, $0A
  $8B97  AC 6D 80                   CALL_abs               $806D (text_mode_3) {bytecode}
  $8B9A  40                         LOADL_qimm   ; inline operand = 0
  $8B9B  A2 FA FF                   BYTE_STORE_far         $FFFA
  $8B9E  0A                         LOADL_quick   ; inline operand = 10
  $8B9F  D9 02 00 01 00 AC 8B 02 00 12 8C B6 ... SWITCH_noncontig       count=2   ; .table 2 (key,target) + default (noncontiguous); SWITCH 1=>$8BAC 2=>$8C12 default=>$8BB6
 >$8BAC  AC E2 8A                   CALL_abs               $8AE2 (new_game) {bytecode}
  $8BAF  A2 FB FF                   BYTE_STORE_far         $FFFB
  $8BB2  41                         LOADL_qimm   ; inline operand = 1
  $8BB3  A2 FA FF                   BYTE_STORE_far         $FFFA
 >$8BB6  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $8BB9  D8 31 8B                   JUMPF_abs              $8B31
  $8BBC  60                         PUSH_qimm   ; inline operand = 0
  $8BBD  60                         PUSH_qimm   ; inline operand = 0
  $8BBE  63                         PUSH_qimm   ; inline operand = 3
  $8BBF  8D 1C                      BYTE_PUSH_imm1         +28
  $8BC1  8D 17                      BYTE_PUSH_imm1         +23
  $8BC3  62                         PUSH_qimm   ; inline operand = 2
  $8BC4  67                         PUSH_qimm   ; inline operand = 7
  $8BC5  E9 3F EE 0E                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0E
  $8BC9  8D 17                      BYTE_PUSH_imm1         +23
  $8BCB  64                         PUSH_qimm   ; inline operand = 4
  $8BCC  E9 A7 CF 04                CALL_abs_imm1          $CFA7 (at_saved_cursor) {bytecode}, $04
  $8BD0  8E F7 97                   PUSH_imm2              $97F7 (msg_is_everything)
  $8BD3  E9 8B CF 02                CALL_abs_imm1          $CF8B (draw_label_de6c) {bytecode}, $02
  $8BD7  AC 71 CE                   CALL_abs               $CE71 (confirm_dialog) {bytecode}
  $8BDA  A2 F9 FF                   BYTE_STORE_far         $FFF9
  $8BDD  AC F2 D6                   CALL_abs               $D6F2 (fade_out) {bytecode}
  $8BE0  A0 F9 FF                   BYTE_LOADL_far         $FFF9
  $8BE3  D8 2B 8B                   JUMPF_abs              $8B2B
  $8BE6  A0 FA FF                   BYTE_LOADL_far         $FFFA
  $8BE9  D8 F5 8B                   JUMPF_abs              $8BF5
  $8BEC  AC DA 81                   CALL_abs               $81DA (finalize_player_slots) {bytecode}
  $8BEF  AC 10 83                   CALL_abs               $8310 (ai_boost_ruler_men) {bytecode}
  $8BF2  AC EB D7                   CALL_abs               $D7EB (rebuild_officer_lists) {bytecode}
 >$8BF5  AC 6D 80                   CALL_abs               $806D (text_mode_3) {bytecode}
  $8BF8  60                         PUSH_qimm   ; inline operand = 0
  $8BF9  E9 A8 E2 02                CALL_abs_imm1          $E2A8 (set_sound_param) {bytecode}, $02
  $8BFD  AC 29 D6                   CALL_abs               $D629 (clear_nametable) {bytecode}
  $8C00  A0 FA FF                   BYTE_LOADL_far         $FFFA
  $8C03  D8 11 8C                   JUMPF_abs              $8C11
  $8C06  8E 05 AD                   PUSH_imm2              $AD05
  $8C09  8E F0 00                   PUSH_imm2              $00F0
  $8C0C  62                         PUSH_qimm   ; inline operand = 2
  $8C0D  E9 18 C1 06                CALL_abs_imm1          $C118 (call_in_bank) {native}, $06
 >$8C11  CF                         RETURN
 >$8C12  AC 05 83                   CALL_abs               $8305 (show_continue_status) {bytecode}
  $8C15  A2 FB FF                   BYTE_STORE_far         $FFFB
  $8C18  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $8C1B  D7 B6 8B                   JUMPT_abs              $8BB6
  $8C1E  AC F2 D6                   CALL_abs               $D6F2 (fade_out) {bytecode}
  $8C21  AC 78 80                   CALL_abs               $8078 (draw_main_window) {bytecode}
  $8C24  D6 B6 8B                   JUMP_abs               $8BB6

; ============================================================
; sub $8CE9   (frame_off=+0, body @ $8CEE)
; ============================================================
  $8CEE  AC 29 D6                   CALL_abs               $D629 (clear_nametable) {bytecode}
  $8CF1  8E F3 00                   PUSH_imm2              $00F3
  $8CF4  8E 6E B4                   PUSH_imm2              $B46E
  $8CF7  8E 56 B4                   PUSH_imm2              $B456
  $8CFA  64                         PUSH_qimm   ; inline operand = 4
  $8CFB  66                         PUSH_qimm   ; inline operand = 6
  $8CFC  68                         PUSH_qimm   ; inline operand = 8
  $8CFD  6D                         PUSH_qimm   ; inline operand = 13
  $8CFE  68                         PUSH_qimm   ; inline operand = 8
  $8CFF  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $8D03  89 16                      BYTE_LOADL_imm1        +22
  $8D05  A9 E7 79                   BYTE_STORE_abs         $79E7 (event_win_a)
  $8D08  4F                         LOADL_qimm   ; inline operand = 15
  $8D09  A9 E9 79                   BYTE_STORE_abs         $79E9 (event_win_c)
  $8D0C  89 30                      BYTE_LOADL_imm1        +48
  $8D0E  A9 ED 79                   BYTE_STORE_abs         $79ED (event_win_d)
  $8D11  61                         PUSH_qimm   ; inline operand = 1
  $8D12  E9 A7 C6 02                CALL_abs_imm1          $C6A7 (draw_fmt_de18) {bytecode}, $02
  $8D16  8E 52 98                   PUSH_imm2              $9852 (msg_koei_co_ltd)
  $8D19  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
  $8D1D  8E 69 98                   PUSH_imm2              $9869 (msg_made_in_japan)
  $8D20  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
  $8D24  8D 5F                      BYTE_PUSH_imm1         +95
  $8D26  8E FE 00                   PUSH_imm2              $00FE
  $8D29  61                         PUSH_qimm   ; inline operand = 1
  $8D2A  61                         PUSH_qimm   ; inline operand = 1
  $8D2B  6E                         PUSH_qimm   ; inline operand = 14
  $8D2C  67                         PUSH_qimm   ; inline operand = 7
  $8D2D  67                         PUSH_qimm   ; inline operand = 7
  $8D2E  E9 3F EE 0E                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0E
  $8D32  AC 7C D6                   CALL_abs               $D67C (fade_in) {bytecode}
 >$8D35  D6 35 8D                   JUMP_abs               $8D35

; ============================================================
; sub $8D39   (frame_off=-2, body @ $8D3E)
; ============================================================
  $8D3E  AC 7C D6                   CALL_abs               $D67C (fade_in) {bytecode}
  $8D41  6F                         PUSH_qimm   ; inline operand = 15
  $8D42  64                         PUSH_qimm   ; inline operand = 4
  $8D43  E9 A7 CF 04                CALL_abs_imm1          $CFA7 (at_saved_cursor) {bytecode}, $04
  $8D47  8E 7B 98                   PUSH_imm2              $987B (msg_play_another_game)
  $8D4A  E9 8B CF 02                CALL_abs_imm1          $CF8B (draw_label_de6c) {bytecode}, $02
  $8D4E  AC 71 CE                   CALL_abs               $CE71 (confirm_dialog) {bytecode}
  $8D51  2B                         STORE_quick   ; inline operand = 11
  $8D52  AC F2 D6                   CALL_abs               $D6F2 (fade_out) {bytecode}
  $8D55  0B                         LOADL_quick   ; inline operand = 11
  $8D56  D7 5C 8D                   JUMPT_abs              $8D5C
  $8D59  AC E9 8C                   CALL_abs               $8CE9 (draw_the_end) {bytecode}
 >$8D5C  45                         LOADL_qimm   ; inline operand = 5
  $8D5D  A9 FA 71                   BYTE_STORE_abs         $71FA (pending_event)
  $8D60  CF                         RETURN

; ============================================================
; sub $8D61   (frame_off=+0, body @ $8D66)
; ============================================================
  $8D66  AC 7C D6                   CALL_abs               $D67C (fade_in) {bytecode}
  $8D69  60                         PUSH_qimm   ; inline operand = 0
  $8D6A  E9 A8 E2 02                CALL_abs_imm1          $E2A8 (set_sound_param) {bytecode}, $02
 >$8D6E  AC C1 E2                   CALL_abs               $E2C1 (audio_is_playing) {bytecode}
  $8D71  D7 6E 8D                   JUMPT_abs              $8D6E
  $8D74  AC F2 D6                   CALL_abs               $D6F2 (fade_out) {bytecode}
  $8D77  AC 29 D6                   CALL_abs               $D629 (clear_nametable) {bytecode}
  $8D7A  CF                         RETURN

; ============================================================
; sub $8D7B   (frame_off=+0, body @ $8D80)
; ============================================================
  $8D80  8E DE 00                   PUSH_imm2              $00DE
  $8D83  8E 8B 00                   PUSH_imm2              $008B
  $8D86  6A                         PUSH_qimm   ; inline operand = 10
  $8D87  8D 1C                      BYTE_PUSH_imm1         +28
  $8D89  68                         PUSH_qimm   ; inline operand = 8
  $8D8A  62                         PUSH_qimm   ; inline operand = 2
  $8D8B  67                         PUSH_qimm   ; inline operand = 7
  $8D8C  E9 3F EE 0E                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0E
  $8D90  60                         PUSH_qimm   ; inline operand = 0
  $8D91  60                         PUSH_qimm   ; inline operand = 0
  $8D92  68                         PUSH_qimm   ; inline operand = 8
  $8D93  8D 1A                      BYTE_PUSH_imm1         +26
  $8D95  69                         PUSH_qimm   ; inline operand = 9
  $8D96  63                         PUSH_qimm   ; inline operand = 3
  $8D97  67                         PUSH_qimm   ; inline operand = 7
  $8D98  E9 3F EE 0E                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0E
  $8D9C  AA 0E 7A                   PUSH_abs               $7A0E (captured_officer)
  $8D9F  6A                         PUSH_qimm   ; inline operand = 10
  $8DA0  64                         PUSH_qimm   ; inline operand = 4
  $8DA1  8E E1 B3                   PUSH_imm2              $B3E1
  $8DA4  8E F0 00                   PUSH_imm2              $00F0
  $8DA7  62                         PUSH_qimm   ; inline operand = 2
  $8DA8  E9 18 C1 0C                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0C
  $8DAC  8E F3 00                   PUSH_imm2              $00F3
  $8DAF  8E 24 BA                   PUSH_imm2              $BA24
  $8DB2  8E 12 BB                   PUSH_imm2              $BB12
  $8DB5  66                         PUSH_qimm   ; inline operand = 6
  $8DB6  8D 12                      BYTE_PUSH_imm1         +18
  $8DB8  6A                         PUSH_qimm   ; inline operand = 10
  $8DB9  6A                         PUSH_qimm   ; inline operand = 10
  $8DBA  68                         PUSH_qimm   ; inline operand = 8
  $8DBB  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $8DBF  3C                         PUSH_quick   ; inline operand = 12
  $8DC0  8E 8D 98                   PUSH_imm2              $988D
  $8DC3  E9 87 C6 04                CALL_abs_imm1          $C687 (draw_format) {bytecode}, $04
  $8DC7  8D 15                      BYTE_PUSH_imm1         +21
  $8DC9  3D                         PUSH_quick   ; inline operand = 13
  $8DCA  E9 DA DD 02                CALL_abs_imm1          $DDDA {native}, $02
  $8DCE  51                         LOADR_qimm   ; inline operand = 1
  $8DCF  BE                         URSHIFT
  $8DD0  B3                         PUSHL
  $8DD1  89 10                      BYTE_LOADL_imm1        +16
  $8DD3  B4                         POPR
  $8DD4  BC                         SUB
  $8DD5  B3                         PUSHL
  $8DD6  E9 3A C4 04                CALL_abs_imm1          $C43A (set_cursor_xy) {bytecode}, $04
  $8DDA  3D                         PUSH_quick   ; inline operand = 13
  $8DDB  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
  $8DDF  8D 17                      BYTE_PUSH_imm1         +23
  $8DE1  3E                         PUSH_quick   ; inline operand = 14
  $8DE2  E9 DA DD 02                CALL_abs_imm1          $DDDA {native}, $02
  $8DE6  51                         LOADR_qimm   ; inline operand = 1
  $8DE7  BE                         URSHIFT
  $8DE8  B3                         PUSHL
  $8DE9  89 10                      BYTE_LOADL_imm1        +16
  $8DEB  B4                         POPR
  $8DEC  BC                         SUB
  $8DED  B3                         PUSHL
  $8DEE  E9 3A C4 04                CALL_abs_imm1          $C43A (set_cursor_xy) {bytecode}, $04
  $8DF2  3E                         PUSH_quick   ; inline operand = 14
  $8DF3  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
  $8DF7  AC 61 8D                   CALL_abs               $8D61 (fade_wait_audio) {bytecode}
  $8DFA  CF                         RETURN

; ============================================================
; sub $8DFB   (frame_off=-26, body @ $8E00)
; ============================================================
  $8E00  8E 37 79                   PUSH_imm2              $7937
  $8E03  DE E6 FF                   LEAL_far               $FFE6
  $8E06  B3                         PUSHL
  $8E07  E9 7F DD 04                CALL_abs_imm1          $DD7F {native}, $04
  $8E0B  8E 97 98                   PUSH_imm2              $9897 (msg_was)
  $8E0E  DE E6 FF                   LEAL_far               $FFE6
  $8E11  B3                         PUSHL
  $8E12  E9 A6 DD 04                CALL_abs_imm1          $DDA6 {native}, $04
  $8E16  8E BC 98                   PUSH_imm2              $98BC (msg_taken_prisoner)
  $8E19  DE E6 FF                   LEAL_far               $FFE6
  $8E1C  B3                         PUSHL
  $8E1D  8E 9C 98                   PUSH_imm2              $989C (msg_one_day_the_goodshall_prevail)
  $8E20  E9 7B 8D 06                CALL_abs_imm1          $8D7B (draw_event_portrait) {bytecode}, $06
  $8E24  CF                         RETURN

; ============================================================
; sub $8E25   (frame_off=-26, body @ $8E2A)
; ============================================================
  $8E2A  8E 37 79                   PUSH_imm2              $7937
  $8E2D  DE E6 FF                   LEAL_far               $FFE6
  $8E30  B3                         PUSHL
  $8E31  E9 7F DD 04                CALL_abs_imm1          $DD7F {native}, $04
  $8E35  8E CC 98                   PUSH_imm2              $98CC (msg_has)
  $8E38  DE E6 FF                   LEAL_far               $FFE6
  $8E3B  B3                         PUSHL
  $8E3C  E9 A6 DD 04                CALL_abs_imm1          $DDA6 {native}, $04
  $8E40  8E EE 98                   PUSH_imm2              $98EE (msg_been_conquered)
  $8E43  DE E6 FF                   LEAL_far               $FFE6
  $8E46  B3                         PUSHL
  $8E47  8E D1 98                   PUSH_imm2              $98D1 (msg_do_not_grieveover_my_death)
  $8E4A  E9 7B 8D 06                CALL_abs_imm1          $8D7B (draw_event_portrait) {bytecode}, $06
  $8E4E  CF                         RETURN

; ============================================================
; sub $8E4F   (frame_off=-32, body @ $8E54)
; ============================================================
  $8E54  AC 7C D6                   CALL_abs               $D67C (fade_in) {bytecode}
  $8E57  8D 27                      BYTE_PUSH_imm1         +39
  $8E59  66                         PUSH_qimm   ; inline operand = 6
  $8E5A  64                         PUSH_qimm   ; inline operand = 4
  $8E5B  8E 66 B3                   PUSH_imm2              $B366
  $8E5E  8E F0 00                   PUSH_imm2              $00F0
  $8E61  62                         PUSH_qimm   ; inline operand = 2
  $8E62  E9 18 C1 0C                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0C
  $8E66  8E F3 00                   PUSH_imm2              $00F3
  $8E69  8E 24 BA                   PUSH_imm2              $BA24
  $8E6C  8E 12 BB                   PUSH_imm2              $BB12
  $8E6F  66                         PUSH_qimm   ; inline operand = 6
  $8E70  8D 12                      BYTE_PUSH_imm1         +18
  $8E72  66                         PUSH_qimm   ; inline operand = 6
  $8E73  6A                         PUSH_qimm   ; inline operand = 10
  $8E74  68                         PUSH_qimm   ; inline operand = 8
  $8E75  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $8E79  8E 2C 99                   PUSH_imm2              $992C (msg_r_imprisonthe_emperor)
  $8E7C  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
  $8E80  64                         PUSH_qimm   ; inline operand = 4
  $8E81  8E EE 79                   PUSH_imm2              $79EE
  $8E84  8E EA 79                   PUSH_imm2              $79EA
  $8E87  E9 CD E2 06                CALL_abs_imm1          $E2CD (memmove) {bytecode}, $06
  $8E8B  8E E6 79                   PUSH_imm2              $79E6 (palette_buf)
  $8E8E  E9 02 D6 02                CALL_abs_imm1          $D602 (load_palette) {bytecode}, $02
  $8E92  8E F3 00                   PUSH_imm2              $00F3
  $8E95  DE E2 FF                   LEAL_far               $FFE2
  $8E98  B3                         PUSHL
  $8E99  60                         PUSH_qimm   ; inline operand = 0
  $8E9A  66                         PUSH_qimm   ; inline operand = 6
  $8E9B  65                         PUSH_qimm   ; inline operand = 5
  $8E9C  66                         PUSH_qimm   ; inline operand = 6
  $8E9D  64                         PUSH_qimm   ; inline operand = 4
  $8E9E  8D 18                      BYTE_PUSH_imm1         +24
  $8EA0  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $8EA4  40                         LOADL_qimm   ; inline operand = 0
  $8EA5  85 E0                      STORE_near             $E0
 >$8EA7  DE E2 FF                   LEAL_far               $FFE2
  $8EAA  B3                         PUSHL
  $8EAB  81 E0                      LOADL_near             $E0
  $8EAD  B4                         POPR
  $8EAE  BB                         ADD
  $8EAF  D3                         BYTE_DEREF
  $8EB0  8C C0 00                   LOADR_imm2             $00C0
  $8EB3  DA                         AND
  $8EB4  D8 D1 8E                   JUMPF_abs              $8ED1
  $8EB7  DE E2 FF                   LEAL_far               $FFE2
  $8EBA  B3                         PUSHL
  $8EBB  81 E0                      LOADL_near             $E0
  $8EBD  B4                         POPR
  $8EBE  BB                         ADD
  $8EBF  B3                         PUSHL
  $8EC0  DE E2 FF                   LEAL_far               $FFE2
  $8EC3  B3                         PUSHL
  $8EC4  81 E0                      LOADL_near             $E0
  $8EC6  B4                         POPR
  $8EC7  BB                         ADD
  $8EC8  D3                         BYTE_DEREF
  $8EC9  8B 3F                      BYTE_LOADR_imm1        +63
  $8ECB  DA                         AND
  $8ECC  8C 80 00                   LOADR_imm2             $0080
  $8ECF  DB                         OR
  $8ED0  D4                         BYTE_POPSTORE
 >$8ED1  81 E0                      LOADL_near             $E0
  $8ED3  D0                         INC
  $8ED4  85 E0                      STORE_near             $E0
  $8ED6  81 E0                      LOADL_near             $E0
  $8ED8  8B 1E                      BYTE_LOADR_imm1        +30
  $8EDA  C2                         SCMPLT
  $8EDB  D7 A7 8E                   JUMPT_abs              $8EA7
  $8EDE  8E F3 00                   PUSH_imm2              $00F3
  $8EE1  DE E2 FF                   LEAL_far               $FFE2
  $8EE4  B3                         PUSHL
  $8EE5  60                         PUSH_qimm   ; inline operand = 0
  $8EE6  66                         PUSH_qimm   ; inline operand = 6
  $8EE7  65                         PUSH_qimm   ; inline operand = 5
  $8EE8  66                         PUSH_qimm   ; inline operand = 6
  $8EE9  64                         PUSH_qimm   ; inline operand = 4
  $8EEA  68                         PUSH_qimm   ; inline operand = 8
  $8EEB  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $8EEF  8D 14                      BYTE_PUSH_imm1         +20
  $8EF1  E9 4C D6 02                CALL_abs_imm1          $D64C (wait_frames_x9) {bytecode}, $02
  $8EF5  8D 26                      BYTE_PUSH_imm1         +38
  $8EF7  8D 12                      BYTE_PUSH_imm1         +18
  $8EF9  64                         PUSH_qimm   ; inline operand = 4
  $8EFA  8E 66 B3                   PUSH_imm2              $B366
  $8EFD  8E F0 00                   PUSH_imm2              $00F0
  $8F00  62                         PUSH_qimm   ; inline operand = 2
  $8F01  E9 18 C1 0C                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0C
  $8F05  8E F3 00                   PUSH_imm2              $00F3
  $8F08  8E 24 BA                   PUSH_imm2              $BA24
  $8F0B  8E 12 BB                   PUSH_imm2              $BB12
  $8F0E  66                         PUSH_qimm   ; inline operand = 6
  $8F0F  8D 12                      BYTE_PUSH_imm1         +18
  $8F11  8D 12                      BYTE_PUSH_imm1         +18
  $8F13  6A                         PUSH_qimm   ; inline operand = 10
  $8F14  68                         PUSH_qimm   ; inline operand = 8
  $8F15  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $8F19  AA FE 98                   PUSH_abs               $98FE
  $8F1C  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
  $8F20  8D 1E                      BYTE_PUSH_imm1         +30
  $8F22  E9 4C D6 02                CALL_abs_imm1          $D64C (wait_frames_x9) {bytecode}, $02
  $8F26  AC F2 D6                   CALL_abs               $D6F2 (fade_out) {bytecode}
  $8F29  AC 29 D6                   CALL_abs               $D629 (clear_nametable) {bytecode}
  $8F2C  8E 14 B6                   PUSH_imm2              $B614
  $8F2F  E9 22 80 02                CALL_abs_imm1          $8022 (load_palette_banked) {bytecode}, $02
  $8F33  8E F3 00                   PUSH_imm2              $00F3
  $8F36  8E A2 B0                   PUSH_imm2              $B0A2
  $8F39  8E 2A B0                   PUSH_imm2              $B02A
  $8F3C  6A                         PUSH_qimm   ; inline operand = 10
  $8F3D  6C                         PUSH_qimm   ; inline operand = 12
  $8F3E  68                         PUSH_qimm   ; inline operand = 8
  $8F3F  6A                         PUSH_qimm   ; inline operand = 10
  $8F40  68                         PUSH_qimm   ; inline operand = 8
  $8F41  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $8F45  8E 49 99                   PUSH_imm2              $9949 (msg_the_empire_has_been_overrunby)
  $8F48  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
  $8F4C  AC 61 8D                   CALL_abs               $8D61 (fade_wait_audio) {bytecode}
  $8F4F  CF                         RETURN

; ============================================================
; sub $8F50   (frame_off=+0, body @ $8F55)
; ============================================================
  $8F55  8D 10                      BYTE_PUSH_imm1         +16
  $8F57  E9 8E E2 02                CALL_abs_imm1          $E28E (play_music_if_enabled) {bytecode}, $02
  $8F5B  61                         PUSH_qimm   ; inline operand = 1
  $8F5C  E9 A8 E2 02                CALL_abs_imm1          $E2A8 (set_sound_param) {bytecode}, $02
  $8F60  A4 0E 7A                   LOADL_abs              $7A0E (captured_officer)
  $8F63  8F 11                      BYTE_ADD_imm1          +17
  $8F65  D3                         BYTE_DEREF
  $8F66  8B 3F                      BYTE_LOADR_imm1        +63
  $8F68  DA                         AND
  $8F69  8B 20                      BYTE_LOADR_imm1        +32
  $8F6B  C0                         CMPEQ
  $8F6C  D8 75 8F                   JUMPF_abs              $8F75
  $8F6F  AC 25 8E                   CALL_abs               $8E25 (show_conquered_msg) {bytecode}
  $8F72  D6 78 8F                   JUMP_abs               $8F78
 >$8F75  AC FB 8D                   CALL_abs               $8DFB (show_captured_msg) {bytecode}
 >$8F78  AC 82 E0                   CALL_abs               $E082 (slots7231_any_active) {bytecode}
  $8F7B  D8 85 8F                   JUMPF_abs              $8F85
  $8F7E  40                         LOADL_qimm   ; inline operand = 0
  $8F7F  A9 FA 71                   BYTE_STORE_abs         $71FA (pending_event)
  $8F82  D6 88 8F                   JUMP_abs               $8F88
 >$8F85  AC 39 8D                   CALL_abs               $8D39 (prompt_play_again) {bytecode}
 >$8F88  CF                         RETURN

; ============================================================
; sub $8F89   (frame_off=+0, body @ $8F8E)
; ============================================================
  $8F8E  8D 10                      BYTE_PUSH_imm1         +16
  $8F90  E9 8E E2 02                CALL_abs_imm1          $E28E (play_music_if_enabled) {bytecode}, $02
  $8F94  61                         PUSH_qimm   ; inline operand = 1
  $8F95  E9 A8 E2 02                CALL_abs_imm1          $E2A8 (set_sound_param) {bytecode}, $02
  $8F99  AC 4F 8E                   CALL_abs               $8E4F (show_defeat_animation) {bytecode}
  $8F9C  AC 39 8D                   CALL_abs               $8D39 (prompt_play_again) {bytecode}
  $8F9F  CF                         RETURN

; ============================================================
; sub $8FA0   (frame_off=-70, body @ $8FA5)
; ============================================================
  $8FA5  AA A0 7A                   PUSH_abs               $7AA0 (ending_ruler)
  $8FA8  E9 B8 D1 02                CALL_abs_imm1          $D1B8 (load_char_record) {bytecode}, $02
  $8FAC  B3                         PUSHL
  $8FAD  DE BA FF                   LEAL_far               $FFBA
  $8FB0  B3                         PUSHL
  $8FB1  E9 7F DD 04                CALL_abs_imm1          $DD7F {native}, $04
  $8FB5  8E 89 99                   PUSH_imm2              $9989 (msg_we_meet_at_lastmy_champion)
  $8FB8  DE BA FF                   LEAL_far               $FFBA
  $8FBB  B3                         PUSHL
  $8FBC  E9 A6 DD 04                CALL_abs_imm1          $DDA6 {native}, $04
  $8FC0  8E 9E 00                   PUSH_imm2              $009E
  $8FC3  8E 95 00                   PUSH_imm2              $0095
  $8FC6  60                         PUSH_qimm   ; inline operand = 0
  $8FC7  66                         PUSH_qimm   ; inline operand = 6
  $8FC8  E9 3F EE 08                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $08
  $8FCC  60                         PUSH_qimm   ; inline operand = 0
  $8FCD  60                         PUSH_qimm   ; inline operand = 0
  $8FCE  8D 18                      BYTE_PUSH_imm1         +24
  $8FD0  8D 1A                      BYTE_PUSH_imm1         +26
  $8FD2  63                         PUSH_qimm   ; inline operand = 3
  $8FD3  63                         PUSH_qimm   ; inline operand = 3
  $8FD4  67                         PUSH_qimm   ; inline operand = 7
  $8FD5  E9 3F EE 0E                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0E
  $8FD9  8D 26                      BYTE_PUSH_imm1         +38
  $8FDB  64                         PUSH_qimm   ; inline operand = 4
  $8FDC  64                         PUSH_qimm   ; inline operand = 4
  $8FDD  8E 66 B3                   PUSH_imm2              $B366
  $8FE0  8E F0 00                   PUSH_imm2              $00F0
  $8FE3  62                         PUSH_qimm   ; inline operand = 2
  $8FE4  E9 18 C1 0C                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0C
  $8FE8  8E F3 00                   PUSH_imm2              $00F3
  $8FEB  8E 24 BA                   PUSH_imm2              $BA24
  $8FEE  8E 12 BB                   PUSH_imm2              $BB12
  $8FF1  66                         PUSH_qimm   ; inline operand = 6
  $8FF2  8D 12                      BYTE_PUSH_imm1         +18
  $8FF4  64                         PUSH_qimm   ; inline operand = 4
  $8FF5  69                         PUSH_qimm   ; inline operand = 9
  $8FF6  68                         PUSH_qimm   ; inline operand = 8
  $8FF7  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $8FFB  8E A8 99                   PUSH_imm2              $99A8 (msg_in_china_s_history_has)
  $8FFE  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
  $9002  65                         PUSH_qimm   ; inline operand = 5
  $9003  6A                         PUSH_qimm   ; inline operand = 10
  $9004  E9 3A C4 04                CALL_abs_imm1          $C43A (set_cursor_xy) {bytecode}, $04
  $9008  DE BA FF                   LEAL_far               $FFBA
  $900B  B3                         PUSHL
  $900C  8E 32 9A                   PUSH_imm2              $9A32
  $900F  E9 87 C6 04                CALL_abs_imm1          $C687 (draw_format) {bytecode}, $04
  $9013  8E 38 9A                   PUSH_imm2              $9A38 (msg_push_any_button)
  $9016  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
  $901A  AC 7C D6                   CALL_abs               $D67C (fade_in) {bytecode}
 >$901D  AC 90 C1                   CALL_abs               $C190 (input_pending) {bytecode}
  $9020  D8 1D 90                   JUMPF_abs              $901D
  $9023  AC F2 D6                   CALL_abs               $D6F2 (fade_out) {bytecode}
  $9026  CF                         RETURN

; ============================================================
; sub $9027   (frame_off=+0, body @ $902C)
; ============================================================
  $902C  AC B5 E2                   CALL_abs               $E2B5 (audio_reset) {bytecode}
  $902F  40                         LOADL_qimm   ; inline operand = 0
  $9030  A8 DA 77                   STORE_abs              $77DA (status_active)
  $9033  A5 36 79                   BYTE_LOADL_abs         $7936 (defeated_ruler_id)
  $9036  8B 12                      BYTE_LOADR_imm1        +18
  $9038  B5                         MULT
  $9039  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $903C  BB                         ADD
  $903D  A8 A0 7A                   STORE_abs              $7AA0 (ending_ruler)
  $9040  AA A0 7A                   PUSH_abs               $7AA0 (ending_ruler)
  $9043  E9 7F D2 02                CALL_abs_imm1          $D27F (sub_matches_player2) {bytecode}, $02
  $9047  A8 A2 7A                   STORE_abs              $7AA2 (ending_is_player)
  $904A  AC 29 D6                   CALL_abs               $D629 (clear_nametable) {bytecode}
  $904D  AC F2 D6                   CALL_abs               $D6F2 (fade_out) {bytecode}
  $9050  A5 FA 71                   BYTE_LOADL_abs         $71FA (pending_event)
  $9053  54                         LOADR_qimm   ; inline operand = 4
  $9054  C0                         CMPEQ
  $9055  D8 61 90                   JUMPF_abs              $9061
  $9058  A4 A2 7A                   LOADL_abs              $7AA2 (ending_is_player)
  $905B  D8 61 90                   JUMPF_abs              $9061
  $905E  AC A0 8F                   CALL_abs               $8FA0 (show_ruler_intro) {bytecode}
 >$9061  AC 29 D6                   CALL_abs               $D629 (clear_nametable) {bytecode}
  $9064  60                         PUSH_qimm   ; inline operand = 0
  $9065  E9 33 C7 02                CALL_abs_imm1          $C733 (set_text_mode) {bytecode}, $02
  $9069  A5 FA 71                   BYTE_LOADL_abs         $71FA (pending_event)
  $906C  D9 03 00 02 00 7D 90 03 00 84 90 04 ... SWITCH_noncontig       count=3   ; .table 3 (key,target) + default (noncontiguous); SWITCH 2=>$907D 3=>$9084 4=>$908A default=>$9090
 >$907D  AC 50 8F                   CALL_abs               $8F50 (handle_capture_event) {bytecode}
 >$9080  AC 29 D6                   CALL_abs               $D629 (clear_nametable) {bytecode}
  $9083  CF                         RETURN
 >$9084  AC 89 8F                   CALL_abs               $8F89 (handle_conquered_event) {bytecode}
  $9087  D6 80 90                   JUMP_abs               $9080
 >$908A  AC 33 93                   CALL_abs               $9333 (victory_sequence) {bytecode}
  $908D  D6 80 90                   JUMP_abs               $9080
 >$9090  AC E9 8C                   CALL_abs               $8CE9 (draw_the_end) {bytecode}
  $9093  D6 80 90                   JUMP_abs               $9080

; ============================================================
; sub $9096   (frame_off=-2, body @ $909B)
; ============================================================
  $909B  40                         LOADL_qimm   ; inline operand = 0
  $909C  2B                         STORE_quick   ; inline operand = 11
 >$909D  0B                         LOADL_quick   ; inline operand = 11
  $909E  D0                         INC
  $909F  2B                         STORE_quick   ; inline operand = 11
  $90A0  0B                         LOADL_quick   ; inline operand = 11
  $90A1  8B 14                      BYTE_LOADR_imm1        +20
  $90A3  C2                         SCMPLT
  $90A4  D7 9D 90                   JUMPT_abs              $909D
  $90A7  CF                         RETURN

; ============================================================
; sub $90A8   (frame_off=-4, body @ $90AD)
; ============================================================
  $90AD  89 10                      BYTE_LOADL_imm1        +16
  $90AF  2B                         STORE_quick   ; inline operand = 11
  $90B0  89 20                      BYTE_LOADL_imm1        +32
  $90B2  2A                         STORE_quick   ; inline operand = 10
  $90B3  8D 14                      BYTE_PUSH_imm1         +20
  $90B5  E9 4C D6 02                CALL_abs_imm1          $D64C (wait_frames_x9) {bytecode}, $02
  $90B9  D6 D1 90                   JUMP_abs               $90D1
 >$90BC  8D 3A                      BYTE_PUSH_imm1         +58
  $90BE  61                         PUSH_qimm   ; inline operand = 1
  $90BF  3A                         PUSH_quick   ; inline operand = 10
  $90C0  3B                         PUSH_quick   ; inline operand = 11
  $90C1  8D 3C                      BYTE_PUSH_imm1         +60
  $90C3  69                         PUSH_qimm   ; inline operand = 9
  $90C4  E9 3F EE 0C                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0C
  $90C8  AC 96 90                   CALL_abs               $9096 (busy_wait20) {bytecode}
  $90CB  0B                         LOADL_quick   ; inline operand = 11
  $90CC  D0                         INC
  $90CD  2B                         STORE_quick   ; inline operand = 11
  $90CE  0A                         LOADL_quick   ; inline operand = 10
  $90CF  D0                         INC
  $90D0  2A                         STORE_quick   ; inline operand = 10
 >$90D1  0B                         LOADL_quick   ; inline operand = 11
  $90D2  8B 70                      BYTE_LOADR_imm1        +112
  $90D4  C2                         SCMPLT
  $90D5  D7 BC 90                   JUMPT_abs              $90BC
  $90D8  60                         PUSH_qimm   ; inline operand = 0
  $90D9  60                         PUSH_qimm   ; inline operand = 0
  $90DA  8E F8 00                   PUSH_imm2              $00F8
  $90DD  60                         PUSH_qimm   ; inline operand = 0
  $90DE  8D 3C                      BYTE_PUSH_imm1         +60
  $90E0  69                         PUSH_qimm   ; inline operand = 9
  $90E1  E9 3F EE 0C                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0C
  $90E5  CF                         RETURN

; ============================================================
; sub $90E6   (frame_off=-16, body @ $90EB)
; ============================================================
  $90EB  AC F2 D6                   CALL_abs               $D6F2 (fade_out) {bytecode}
  $90EE  8D 14                      BYTE_PUSH_imm1         +20
  $90F0  E9 4C D6 02                CALL_abs_imm1          $D64C (wait_frames_x9) {bytecode}, $02
  $90F4  AC 29 D6                   CALL_abs               $D629 (clear_nametable) {bytecode}
  $90F7  8E D0 9A                   PUSH_imm2              $9AD0
  $90FA  65                         PUSH_qimm   ; inline operand = 5
  $90FB  E9 3F EE 04                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $04
  $90FF  8E D8 9A                   PUSH_imm2              $9AD8
  $9102  E9 02 D6 02                CALL_abs_imm1          $D602 (load_palette) {bytecode}, $02
  $9106  AC F2 D6                   CALL_abs               $D6F2 (fade_out) {bytecode}
  $9109  8E F3 00                   PUSH_imm2              $00F3
  $910C  8E CA AE                   PUSH_imm2              $AECA
  $910F  60                         PUSH_qimm   ; inline operand = 0
  $9110  8D 18                      BYTE_PUSH_imm1         +24
  $9112  6C                         PUSH_qimm   ; inline operand = 12
  $9113  63                         PUSH_qimm   ; inline operand = 3
  $9114  62                         PUSH_qimm   ; inline operand = 2
  $9115  68                         PUSH_qimm   ; inline operand = 8
  $9116  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $911A  8E F3 00                   PUSH_imm2              $00F3
  $911D  8E EA AF                   PUSH_imm2              $AFEA
  $9120  60                         PUSH_qimm   ; inline operand = 0
  $9121  62                         PUSH_qimm   ; inline operand = 2
  $9122  8D 20                      BYTE_PUSH_imm1         +32
  $9124  8D 1E                      BYTE_PUSH_imm1         +30
  $9126  60                         PUSH_qimm   ; inline operand = 0
  $9127  68                         PUSH_qimm   ; inline operand = 8
  $9128  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $912C  40                         LOADL_qimm   ; inline operand = 0
  $912D  2B                         STORE_quick   ; inline operand = 11
  $912E  40                         LOADL_qimm   ; inline operand = 0
  $912F  28                         STORE_quick   ; inline operand = 8
 >$9130  40                         LOADL_qimm   ; inline operand = 0
  $9131  29                         STORE_quick   ; inline operand = 9
 >$9132  08                         LOADL_quick   ; inline operand = 8
  $9133  5C                         LOADR_qimm   ; inline operand = 12
  $9134  B5                         MULT
  $9135  19                         LOADR_quick   ; inline operand = 9
  $9136  BB                         ADD
  $9137  8C 4C 9A                   LOADR_imm2             $9A4C
  $913A  BB                         ADD
  $913B  D3                         BYTE_DEREF
  $913C  26                         STORE_quick   ; inline operand = 6
  $913D  06                         LOADL_quick   ; inline operand = 6
  $913E  D8 57 91                   JUMPF_abs              $9157
  $9141  36                         PUSH_quick   ; inline operand = 6
  $9142  60                         PUSH_qimm   ; inline operand = 0
  $9143  08                         LOADL_quick   ; inline operand = 8
  $9144  7C                         ADD_qimm   ; inline operand = 12
  $9145  53                         LOADR_qimm   ; inline operand = 3
  $9146  BD                         LSHIFT
  $9147  D1                         DEC
  $9148  B3                         PUSHL
  $9149  09                         LOADL_quick   ; inline operand = 9
  $914A  72                         ADD_qimm   ; inline operand = 2
  $914B  53                         LOADR_qimm   ; inline operand = 3
  $914C  BD                         LSHIFT
  $914D  B3                         PUSHL
  $914E  3B                         PUSH_quick   ; inline operand = 11
  $914F  69                         PUSH_qimm   ; inline operand = 9
  $9150  E9 3F EE 0C                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0C
  $9154  0B                         LOADL_quick   ; inline operand = 11
  $9155  D0                         INC
  $9156  2B                         STORE_quick   ; inline operand = 11
 >$9157  09                         LOADL_quick   ; inline operand = 9
  $9158  D0                         INC
  $9159  29                         STORE_quick   ; inline operand = 9
  $915A  09                         LOADL_quick   ; inline operand = 9
  $915B  5C                         LOADR_qimm   ; inline operand = 12
  $915C  C6                         UCMPLT
  $915D  D7 32 91                   JUMPT_abs              $9132
  $9160  08                         LOADL_quick   ; inline operand = 8
  $9161  D0                         INC
  $9162  28                         STORE_quick   ; inline operand = 8
  $9163  08                         LOADL_quick   ; inline operand = 8
  $9164  5B                         LOADR_qimm   ; inline operand = 11
  $9165  C6                         UCMPLT
  $9166  D7 30 91                   JUMPT_abs              $9130
  $9169  8D 1F                      BYTE_PUSH_imm1         +31
  $916B  6F                         PUSH_qimm   ; inline operand = 15
  $916C  60                         PUSH_qimm   ; inline operand = 0
  $916D  61                         PUSH_qimm   ; inline operand = 1
  $916E  8D 17                      BYTE_PUSH_imm1         +23
  $9170  E9 3F EE 0A                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0A
  $9174  AC 7C D6                   CALL_abs               $D67C (fade_in) {bytecode}
  $9177  40                         LOADL_qimm   ; inline operand = 0
  $9178  A2 F2 FF                   BYTE_STORE_far         $FFF2
  $917B  41                         LOADL_qimm   ; inline operand = 1
  $917C  A2 F3 FF                   BYTE_STORE_far         $FFF3
  $917F  8A E7 B1                   LOADL_imm2             $B1E7
  $9182  24                         STORE_quick   ; inline operand = 4
  $9183  40                         LOADL_qimm   ; inline operand = 0
  $9184  2B                         STORE_quick   ; inline operand = 11
 >$9185  40                         LOADL_qimm   ; inline operand = 0
  $9186  28                         STORE_quick   ; inline operand = 8
 >$9187  60                         PUSH_qimm   ; inline operand = 0
  $9188  60                         PUSH_qimm   ; inline operand = 0
  $9189  61                         PUSH_qimm   ; inline operand = 1
  $918A  69                         PUSH_qimm   ; inline operand = 9
  $918B  0B                         LOADL_quick   ; inline operand = 11
  $918C  8B 1E                      BYTE_LOADR_imm1        +30
  $918E  BA                         UMOD
  $918F  B3                         PUSHL
  $9190  8D 12                      BYTE_PUSH_imm1         +18
  $9192  67                         PUSH_qimm   ; inline operand = 7
  $9193  E9 3F EE 0E                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0E
  $9197  A0 F2 FF                   BYTE_LOADL_far         $FFF2
  $919A  D0                         INC
  $919B  A2 F2 FF                   BYTE_STORE_far         $FFF2
  $919E  A0 F2 FF                   BYTE_LOADL_far         $FFF2
  $91A1  8C EF 00                   LOADR_imm2             $00EF
  $91A4  C8                         UCMPGT
  $91A5  D8 B5 91                   JUMPF_abs              $91B5
  $91A8  40                         LOADL_qimm   ; inline operand = 0
  $91A9  A2 F2 FF                   BYTE_STORE_far         $FFF2
  $91AC  41                         LOADL_qimm   ; inline operand = 1
  $91AD  CD                         SWAP
  $91AE  A0 F3 FF                   BYTE_LOADL_far         $FFF3
  $91B1  DC                         XOR
  $91B2  A2 F3 FF                   BYTE_STORE_far         $FFF3
 >$91B5  A0 F2 FF                   BYTE_LOADL_far         $FFF2
  $91B8  B3                         PUSHL
  $91B9  A0 F3 FF                   BYTE_LOADL_far         $FFF3
  $91BC  B3                         PUSHL
  $91BD  60                         PUSH_qimm   ; inline operand = 0
  $91BE  60                         PUSH_qimm   ; inline operand = 0
  $91BF  8D 12                      BYTE_PUSH_imm1         +18
  $91C1  E9 3F EE 0A                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0A
  $91C5  62                         PUSH_qimm   ; inline operand = 2
  $91C6  E9 37 D6 02                CALL_abs_imm1          $D637 (wait_frames) {bytecode}, $02
  $91CA  8E F1 00                   PUSH_imm2              $00F1
  $91CD  8E DE B1                   PUSH_imm2              $B1DE
  $91D0  34                         PUSH_quick   ; inline operand = 4
  $91D1  61                         PUSH_qimm   ; inline operand = 1
  $91D2  69                         PUSH_qimm   ; inline operand = 9
  $91D3  0B                         LOADL_quick   ; inline operand = 11
  $91D4  8F 1D                      BYTE_ADD_imm1          +29
  $91D6  8B 1E                      BYTE_LOADR_imm1        +30
  $91D8  BA                         UMOD
  $91D9  B3                         PUSHL
  $91DA  8D 12                      BYTE_PUSH_imm1         +18
  $91DC  68                         PUSH_qimm   ; inline operand = 8
  $91DD  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $91E1  08                         LOADL_quick   ; inline operand = 8
  $91E2  D0                         INC
  $91E3  28                         STORE_quick   ; inline operand = 8
  $91E4  08                         LOADL_quick   ; inline operand = 8
  $91E5  58                         LOADR_qimm   ; inline operand = 8
  $91E6  C6                         UCMPLT
  $91E7  D7 87 91                   JUMPT_abs              $9187
  $91EA  49                         LOADL_qimm   ; inline operand = 9
  $91EB  CD                         SWAP
  $91EC  04                         LOADL_quick   ; inline operand = 4
  $91ED  BB                         ADD
  $91EE  24                         STORE_quick   ; inline operand = 4
  $91EF  0B                         LOADL_quick   ; inline operand = 11
  $91F0  D0                         INC
  $91F1  2B                         STORE_quick   ; inline operand = 11
  $91F2  0B                         LOADL_quick   ; inline operand = 11
  $91F3  8C 90 00                   LOADR_imm2             $0090
  $91F6  C6                         UCMPLT
  $91F7  D7 85 91                   JUMPT_abs              $9185
  $91FA  AC A8 90                   CALL_abs               $90A8 (anim_falling_sprite) {bytecode}
  $91FD  60                         PUSH_qimm   ; inline operand = 0
  $91FE  E9 A8 E2 02                CALL_abs_imm1          $E2A8 (set_sound_param) {bytecode}, $02
 >$9202  AC C1 E2                   CALL_abs               $E2C1 (audio_is_playing) {bytecode}
  $9205  D7 02 92                   JUMPT_abs              $9202
  $9208  AC F2 D6                   CALL_abs               $D6F2 (fade_out) {bytecode}
  $920B  60                         PUSH_qimm   ; inline operand = 0
  $920C  60                         PUSH_qimm   ; inline operand = 0
  $920D  60                         PUSH_qimm   ; inline operand = 0
  $920E  60                         PUSH_qimm   ; inline operand = 0
  $920F  8D 12                      BYTE_PUSH_imm1         +18
  $9211  E9 3F EE 0A                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0A
  $9215  60                         PUSH_qimm   ; inline operand = 0
  $9216  60                         PUSH_qimm   ; inline operand = 0
  $9217  60                         PUSH_qimm   ; inline operand = 0
  $9218  60                         PUSH_qimm   ; inline operand = 0
  $9219  8D 17                      BYTE_PUSH_imm1         +23
  $921B  E9 3F EE 0A                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0A
  $921F  40                         LOADL_qimm   ; inline operand = 0
  $9220  2B                         STORE_quick   ; inline operand = 11
 >$9221  60                         PUSH_qimm   ; inline operand = 0
  $9222  60                         PUSH_qimm   ; inline operand = 0
  $9223  8E F8 00                   PUSH_imm2              $00F8
  $9226  60                         PUSH_qimm   ; inline operand = 0
  $9227  3B                         PUSH_quick   ; inline operand = 11
  $9228  69                         PUSH_qimm   ; inline operand = 9
  $9229  E9 3F EE 0C                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0C
  $922D  0B                         LOADL_quick   ; inline operand = 11
  $922E  D0                         INC
  $922F  2B                         STORE_quick   ; inline operand = 11
  $9230  0B                         LOADL_quick   ; inline operand = 11
  $9231  8B 40                      BYTE_LOADR_imm1        +64
  $9233  C6                         UCMPLT
  $9234  D7 21 92                   JUMPT_abs              $9221
  $9237  AC E9 8C                   CALL_abs               $8CE9 (draw_the_end) {bytecode}
  $923A  CF                         RETURN

; ============================================================
; sub $923B   (frame_off=-2, body @ $9240)
; ============================================================
  $9240  AC 29 D6                   CALL_abs               $D629 (clear_nametable) {bytecode}
  $9243  40                         LOADL_qimm   ; inline operand = 0
  $9244  2B                         STORE_quick   ; inline operand = 11
 >$9245  AC F2 D6                   CALL_abs               $D6F2 (fade_out) {bytecode}
  $9248  AC 29 D6                   CALL_abs               $D629 (clear_nametable) {bytecode}
  $924B  8D 14                      BYTE_PUSH_imm1         +20
  $924D  E9 4C D6 02                CALL_abs_imm1          $D64C (wait_frames_x9) {bytecode}, $02
  $9251  0B                         LOADL_quick   ; inline operand = 11
  $9252  D2                         LSHIFT1
  $9253  8C 04 9B                   LOADR_imm2             $9B04 (tbl_victory_pal)
  $9256  BB                         ADD
  $9257  B0                         DEREF
  $9258  B3                         PUSHL
  $9259  E9 22 80 02                CALL_abs_imm1          $8022 (load_palette_banked) {bytecode}, $02
  $925D  8E F3 00                   PUSH_imm2              $00F3
  $9260  0B                         LOADL_quick   ; inline operand = 11
  $9261  D2                         LSHIFT1
  $9262  8C FE 9A                   LOADR_imm2             $9AFE
  $9265  BB                         ADD
  $9266  B0                         DEREF
  $9267  B3                         PUSHL
  $9268  0B                         LOADL_quick   ; inline operand = 11
  $9269  D2                         LSHIFT1
  $926A  8C F8 9A                   LOADR_imm2             $9AF8 (tbl_victory_gfx)
  $926D  BB                         ADD
  $926E  B0                         DEREF
  $926F  B3                         PUSHL
  $9270  6A                         PUSH_qimm   ; inline operand = 10
  $9271  6C                         PUSH_qimm   ; inline operand = 12
  $9272  68                         PUSH_qimm   ; inline operand = 8
  $9273  6A                         PUSH_qimm   ; inline operand = 10
  $9274  68                         PUSH_qimm   ; inline operand = 8
  $9275  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $9279  AA A0 7A                   PUSH_abs               $7AA0 (ending_ruler)
  $927C  E9 B8 D1 02                CALL_abs_imm1          $D1B8 (load_char_record) {bytecode}, $02
  $9280  B3                         PUSHL
  $9281  0B                         LOADL_quick   ; inline operand = 11
  $9282  D2                         LSHIFT1
  $9283  8C 0A 9B                   LOADR_imm2             $9B0A (tbl_victory_fmt)
  $9286  BB                         ADD
  $9287  B0                         DEREF
  $9288  B3                         PUSHL
  $9289  E9 87 C6 04                CALL_abs_imm1          $C687 (draw_format) {bytecode}, $04
  $928D  AC 7C D6                   CALL_abs               $D67C (fade_in) {bytecode}
  $9290  8D 46                      BYTE_PUSH_imm1         +70
  $9292  E9 4C D6 02                CALL_abs_imm1          $D64C (wait_frames_x9) {bytecode}, $02
  $9296  0B                         LOADL_quick   ; inline operand = 11
  $9297  D0                         INC
  $9298  2B                         STORE_quick   ; inline operand = 11
  $9299  0B                         LOADL_quick   ; inline operand = 11
  $929A  53                         LOADR_qimm   ; inline operand = 3
  $929B  C2                         SCMPLT
  $929C  D7 45 92                   JUMPT_abs              $9245
  $929F  CF                         RETURN

; ============================================================
; sub $92A0   (frame_off=-2, body @ $92A5)
; ============================================================
  $92A5  AC F2 D6                   CALL_abs               $D6F2 (fade_out) {bytecode}
  $92A8  AC 29 D6                   CALL_abs               $D629 (clear_nametable) {bytecode}
  $92AB  8D 13                      BYTE_PUSH_imm1         +19
  $92AD  E9 8E E2 02                CALL_abs_imm1          $E28E (play_music_if_enabled) {bytecode}, $02
  $92B1  60                         PUSH_qimm   ; inline operand = 0
  $92B2  E9 A8 E2 02                CALL_abs_imm1          $E2A8 (set_sound_param) {bytecode}, $02
  $92B6  8E 84 B6                   PUSH_imm2              $B684
  $92B9  E9 22 80 02                CALL_abs_imm1          $8022 (load_palette_banked) {bytecode}, $02
  $92BD  8E F3 00                   PUSH_imm2              $00F3
  $92C0  8E 9C B5                   PUSH_imm2              $B59C
  $92C3  8E 24 B5                   PUSH_imm2              $B524
  $92C6  6A                         PUSH_qimm   ; inline operand = 10
  $92C7  6C                         PUSH_qimm   ; inline operand = 12
  $92C8  66                         PUSH_qimm   ; inline operand = 6
  $92C9  6A                         PUSH_qimm   ; inline operand = 10
  $92CA  68                         PUSH_qimm   ; inline operand = 8
  $92CB  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $92CF  AA A0 7A                   PUSH_abs               $7AA0 (ending_ruler)
  $92D2  E9 B8 D1 02                CALL_abs_imm1          $D1B8 (load_char_record) {bytecode}, $02
  $92D6  B3                         PUSHL
  $92D7  E9 DA DD 02                CALL_abs_imm1          $DDDA {native}, $02
  $92DB  79                         ADD_qimm   ; inline operand = 9
  $92DC  B3                         PUSHL
  $92DD  89 20                      BYTE_LOADL_imm1        +32
  $92DF  B4                         POPR
  $92E0  BC                         SUB
  $92E1  51                         LOADR_qimm   ; inline operand = 1
  $92E2  BE                         URSHIFT
  $92E3  2B                         STORE_quick   ; inline operand = 11
  $92E4  AA F4 71                   PUSH_abs               $71F4 (turn_counter)
  $92E7  8E A7 9B                   PUSH_imm2              $9BA7 (msg_in_the_year)
  $92EA  E9 87 C6 04                CALL_abs_imm1          $C687 (draw_format) {bytecode}, $04
  $92EE  8D 14                      BYTE_PUSH_imm1         +20
  $92F0  3B                         PUSH_quick   ; inline operand = 11
  $92F1  E9 3A C4 04                CALL_abs_imm1          $C43A (set_cursor_xy) {bytecode}, $04
  $92F5  AA A0 7A                   PUSH_abs               $7AA0 (ending_ruler)
  $92F8  E9 B8 D1 02                CALL_abs_imm1          $D1B8 (load_char_record) {bytecode}, $02
  $92FC  B3                         PUSHL
  $92FD  8E BC 9B                   PUSH_imm2              $9BBC (msg_restored)
  $9300  E9 87 C6 04                CALL_abs_imm1          $C687 (draw_format) {bytecode}, $04
  $9304  8E C8 9B                   PUSH_imm2              $9BC8 (msg_peace_to_the_country_by)
  $9307  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
  $930B  8E E4 9B                   PUSH_imm2              $9BE4 (msg_defeating_the_evil_gao_qiu)
  $930E  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
  $9312  AC 7C D6                   CALL_abs               $D67C (fade_in) {bytecode}
 >$9315  AC C1 E2                   CALL_abs               $E2C1 (audio_is_playing) {bytecode}
  $9318  D7 15 93                   JUMPT_abs              $9315
  $931B  8D 14                      BYTE_PUSH_imm1         +20
  $931D  E9 4C D6 02                CALL_abs_imm1          $D64C (wait_frames_x9) {bytecode}, $02
  $9321  AC F2 D6                   CALL_abs               $D6F2 (fade_out) {bytecode}
  $9324  6A                         PUSH_qimm   ; inline operand = 10
  $9325  E9 4C D6 02                CALL_abs_imm1          $D64C (wait_frames_x9) {bytecode}, $02
  $9329  A4 A2 7A                   LOADL_abs              $7AA2 (ending_is_player)
  $932C  D7 32 93                   JUMPT_abs              $9332
  $932F  AC E9 8C                   CALL_abs               $8CE9 (draw_the_end) {bytecode}
 >$9332  CF                         RETURN

; ============================================================
; sub $9333   (frame_off=+0, body @ $9338)
; ============================================================
  $9338  8E 04 9C                   PUSH_imm2              $9C04
  $933B  E9 B5 C7 02                CALL_abs_imm1          $C7B5 (render_text_2x) {bytecode}, $02
  $933F  AC 29 D6                   CALL_abs               $D629 (clear_nametable) {bytecode}
  $9342  61                         PUSH_qimm   ; inline operand = 1
  $9343  60                         PUSH_qimm   ; inline operand = 0
  $9344  61                         PUSH_qimm   ; inline operand = 1
  $9345  E9 3F EE 06                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $06
  $9349  AA A2 7A                   PUSH_abs               $7AA2 (ending_is_player)
  $934C  E9 A0 92 02                CALL_abs_imm1          $92A0 (show_dynasty_restored) {bytecode}, $02
  $9350  A4 A2 7A                   LOADL_abs              $7AA2 (ending_is_player)
  $9353  D8 66 93                   JUMPF_abs              $9366
  $9356  6F                         PUSH_qimm   ; inline operand = 15
  $9357  E9 8E E2 02                CALL_abs_imm1          $E28E (play_music_if_enabled) {bytecode}, $02
  $935B  61                         PUSH_qimm   ; inline operand = 1
  $935C  E9 A8 E2 02                CALL_abs_imm1          $E2A8 (set_sound_param) {bytecode}, $02
  $9360  AC 3B 92                   CALL_abs               $923B (show_victory_titles) {bytecode}
  $9363  AC E6 90                   CALL_abs               $90E6 (victory_fireworks) {bytecode}
 >$9366  CF                         RETURN

