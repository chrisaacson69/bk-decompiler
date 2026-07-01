VM bytecode disassembly
  ROM:          Bandit Kings of Ancient China (USA).nes
  mode:         bulk dump of bank 26
  opcode spec:  vm-opcodes-v2.toml via nobunaga_vm.OPCODE_INFO (execution-validated lengths)
  labels:       0 CPU addresses named

  bank 26: found 12 bytecode-subroutine stubs

; ============================================================
; sub $8003   (frame_off=+0, body @ $8008)
; ============================================================
  $8008  AC 9C 83                   CALL_abs               $839C (intro_main) {bytecode}
  $800B  CF                         RETURN

; ============================================================
; sub $800C   (frame_off=-32, body @ $8011)
; ============================================================
  $8011  8D 20                      BYTE_PUSH_imm1         +32
  $8013  DE E0 FF                   LEAL_far               $FFE0
  $8016  B3                         PUSHL
  $8017  8E E6 79                   PUSH_imm2              $79E6 (palette_buf)
  $801A  E9 CD E2 06                CALL_abs_imm1          $E2CD (memmove) {bytecode}, $06
  $801E  8D 10                      BYTE_PUSH_imm1         +16
  $8020  DE E0 FF                   LEAL_far               $FFE0
  $8023  B3                         PUSHL
  $8024  3C                         PUSH_quick   ; inline operand = 12
  $8025  8E F3 00                   PUSH_imm2              $00F3
  $8028  62                         PUSH_qimm   ; inline operand = 2
  $8029  E9 DC F2 0A                CALL_abs_imm1          $F2DC (memcpy_banked) {native}, $0A
  $802D  A4 06 7A                   LOADL_abs              $7A06 (palette_loaded)
  $8030  D8 3E 80                   JUMPF_abs              $803E
  $8033  DE E0 FF                   LEAL_far               $FFE0
  $8036  B3                         PUSHL
  $8037  E9 02 D6 02                CALL_abs_imm1          $D602 (load_palette) {bytecode}, $02
  $803B  D6 4B 80                   JUMP_abs               $804B
 >$803E  8D 20                      BYTE_PUSH_imm1         +32
  $8040  8E E6 79                   PUSH_imm2              $79E6 (palette_buf)
  $8043  DE E0 FF                   LEAL_far               $FFE0
  $8046  B3                         PUSHL
  $8047  E9 CD E2 06                CALL_abs_imm1          $E2CD (memmove) {bytecode}, $06
 >$804B  CF                         RETURN

; ============================================================
; sub $804C   (frame_off=-2, body @ $8051)
; ============================================================
  $8051  40                         LOADL_qimm   ; inline operand = 0
  $8052  2B                         STORE_quick   ; inline operand = 11
 >$8053  0C                         LOADL_quick   ; inline operand = 12
  $8054  D0                         INC
  $8055  2C                         STORE_quick   ; inline operand = 12
  $8056  D1                         DEC
  $8057  D3                         BYTE_DEREF
  $8058  B3                         PUSHL
  $8059  3D                         PUSH_quick   ; inline operand = 13
  $805A  6A                         PUSH_qimm   ; inline operand = 10
  $805B  E9 3F EE 06                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $06
  $805F  61                         PUSH_qimm   ; inline operand = 1
  $8060  E9 4C D6 02                CALL_abs_imm1          $D64C (wait_frames_x9) {bytecode}, $02
  $8064  0B                         LOADL_quick   ; inline operand = 11
  $8065  D0                         INC
  $8066  2B                         STORE_quick   ; inline operand = 11
  $8067  0B                         LOADL_quick   ; inline operand = 11
  $8068  54                         LOADR_qimm   ; inline operand = 4
  $8069  C2                         SCMPLT
  $806A  D7 53 80                   JUMPT_abs              $8053
  $806D  CF                         RETURN

; ============================================================
; sub $806E   (frame_off=+0, body @ $8073)
; ============================================================
  $8073  48                         LOADL_qimm   ; inline operand = 8
  $8074  CD                         SWAP
  $8075  0C                         LOADL_quick   ; inline operand = 12
  $8076  B5                         MULT
  $8077  2C                         STORE_quick   ; inline operand = 12
  $8078  D6 91 80                   JUMP_abs               $8091
 >$807B  A4 64 7A                   LOADL_abs              $7A64 (battle_ui_arg)
  $807E  D7 98 80                   JUMPT_abs              $8098
  $8081  AC 90 C1                   CALL_abs               $C190 (input_pending) {bytecode}
  $8084  CD                         SWAP
  $8085  A4 64 7A                   LOADL_abs              $7A64 (battle_ui_arg)
  $8088  DB                         OR
  $8089  A8 64 7A                   STORE_abs              $7A64 (battle_ui_arg)
  $808C  6E                         PUSH_qimm   ; inline operand = 14
  $808D  E9 3F EE 02                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $02
 >$8091  0C                         LOADL_quick   ; inline operand = 12
  $8092  D1                         DEC
  $8093  2C                         STORE_quick   ; inline operand = 12
  $8094  D0                         INC
  $8095  D7 7B 80                   JUMPT_abs              $807B
 >$8098  CF                         RETURN

; ============================================================
; sub $8099   (frame_off=+0, body @ $809E)
; ============================================================
  $809E  0C                         LOADL_quick   ; inline operand = 12
  $809F  8C D9 83                   LOADR_imm2             $83D9
  $80A2  BB                         ADD
  $80A3  D3                         BYTE_DEREF
  $80A4  B3                         PUSHL
  $80A5  A5 D6 83                   BYTE_LOADL_abs         $83D6
  $80A8  B4                         POPR
  $80A9  DA                         AND
  $80AA  B3                         PUSHL
  $80AB  6D                         PUSH_qimm   ; inline operand = 13
  $80AC  6A                         PUSH_qimm   ; inline operand = 10
  $80AD  E9 3F EE 06                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $06
  $80B1  0C                         LOADL_quick   ; inline operand = 12
  $80B2  8C D9 83                   LOADR_imm2             $83D9
  $80B5  BB                         ADD
  $80B6  D3                         BYTE_DEREF
  $80B7  B3                         PUSHL
  $80B8  A5 D7 83                   BYTE_LOADL_abs         $83D7
  $80BB  B4                         POPR
  $80BC  DA                         AND
  $80BD  B3                         PUSHL
  $80BE  6E                         PUSH_qimm   ; inline operand = 14
  $80BF  6A                         PUSH_qimm   ; inline operand = 10
  $80C0  E9 3F EE 06                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $06
  $80C4  0C                         LOADL_quick   ; inline operand = 12
  $80C5  8C D9 83                   LOADR_imm2             $83D9
  $80C8  BB                         ADD
  $80C9  D3                         BYTE_DEREF
  $80CA  B3                         PUSHL
  $80CB  A5 D8 83                   BYTE_LOADL_abs         $83D8
  $80CE  B4                         POPR
  $80CF  DA                         AND
  $80D0  B3                         PUSHL
  $80D1  6F                         PUSH_qimm   ; inline operand = 15
  $80D2  6A                         PUSH_qimm   ; inline operand = 10
  $80D3  E9 3F EE 06                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $06
  $80D7  CF                         RETURN

; ============================================================
; sub $80D8   (frame_off=+0, body @ $80DD)
; ============================================================
  $80DD  0C                         LOADL_quick   ; inline operand = 12
  $80DE  D7 22 81                   JUMPT_abs              $8122
  $80E1  8E F1 00                   PUSH_imm2              $00F1
  $80E4  0D                         LOADL_quick   ; inline operand = 13
  $80E5  56                         LOADR_qimm   ; inline operand = 6
  $80E6  B5                         MULT
  $80E7  8C ED 83                   LOADR_imm2             $83ED
  $80EA  BB                         ADD
  $80EB  B0                         DEREF
  $80EC  B3                         PUSHL
  $80ED  0D                         LOADL_quick   ; inline operand = 13
  $80EE  56                         LOADR_qimm   ; inline operand = 6
  $80EF  B5                         MULT
  $80F0  8C E9 83                   LOADR_imm2             $83E9
  $80F3  BB                         ADD
  $80F4  B0                         DEREF
  $80F5  B3                         PUSHL
 >$80F6  0D                         LOADL_quick   ; inline operand = 13
  $80F7  D2                         LSHIFT1
  $80F8  D2                         LSHIFT1
  $80F9  8C E0 83                   LOADR_imm2             $83E0
  $80FC  BB                         ADD
  $80FD  D3                         BYTE_DEREF
  $80FE  B3                         PUSHL
  $80FF  0D                         LOADL_quick   ; inline operand = 13
  $8100  D2                         LSHIFT1
  $8101  D2                         LSHIFT1
  $8102  8C DF 83                   LOADR_imm2             $83DF
  $8105  BB                         ADD
  $8106  D3                         BYTE_DEREF
  $8107  B3                         PUSHL
  $8108  0D                         LOADL_quick   ; inline operand = 13
  $8109  D2                         LSHIFT1
  $810A  D2                         LSHIFT1
  $810B  8C DE 83                   LOADR_imm2             $83DE
  $810E  BB                         ADD
  $810F  D3                         BYTE_DEREF
  $8110  B3                         PUSHL
  $8111  0D                         LOADL_quick   ; inline operand = 13
  $8112  D2                         LSHIFT1
  $8113  D2                         LSHIFT1
  $8114  8C DD 83                   LOADR_imm2             $83DD
  $8117  BB                         ADD
  $8118  D3                         BYTE_DEREF
  $8119  B3                         PUSHL
  $811A  68                         PUSH_qimm   ; inline operand = 8
  $811B  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $811F  D6 67 81                   JUMP_abs               $8167
 >$8122  0C                         LOADL_quick   ; inline operand = 12
  $8123  55                         LOADR_qimm   ; inline operand = 5
  $8124  C0                         CMPEQ
  $8125  D8 38 81                   JUMPF_abs              $8138
  $8128  8E F1 00                   PUSH_imm2              $00F1
  $812B  0D                         LOADL_quick   ; inline operand = 13
  $812C  56                         LOADR_qimm   ; inline operand = 6
  $812D  B5                         MULT
  $812E  8C EB 83                   LOADR_imm2             $83EB
  $8131  BB                         ADD
  $8132  B0                         DEREF
  $8133  B3                         PUSHL
  $8134  60                         PUSH_qimm   ; inline operand = 0
  $8135  D6 F6 80                   JUMP_abs               $80F6
 >$8138  0C                         LOADL_quick   ; inline operand = 12
  $8139  56                         LOADR_qimm   ; inline operand = 6
  $813A  C0                         CMPEQ
  $813B  D8 49 81                   JUMPF_abs              $8149
  $813E  6F                         PUSH_qimm   ; inline operand = 15
  $813F  69                         PUSH_qimm   ; inline operand = 9
  $8140  6A                         PUSH_qimm   ; inline operand = 10
  $8141  E9 3F EE 06                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $06
  $8145  6F                         PUSH_qimm   ; inline operand = 15
  $8146  D6 61 81                   JUMP_abs               $8161
 >$8149  0C                         LOADL_quick   ; inline operand = 12
  $814A  D1                         DEC
  $814B  D2                         LSHIFT1
  $814C  8C FB 83                   LOADR_imm2             $83FB
  $814F  BB                         ADD
  $8150  D3                         BYTE_DEREF
  $8151  B3                         PUSHL
  $8152  69                         PUSH_qimm   ; inline operand = 9
  $8153  6A                         PUSH_qimm   ; inline operand = 10
  $8154  E9 3F EE 06                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $06
  $8158  0C                         LOADL_quick   ; inline operand = 12
  $8159  D1                         DEC
  $815A  D2                         LSHIFT1
  $815B  8C FC 83                   LOADR_imm2             $83FC
  $815E  BB                         ADD
  $815F  D3                         BYTE_DEREF
  $8160  B3                         PUSHL
 >$8161  6B                         PUSH_qimm   ; inline operand = 11
  $8162  6A                         PUSH_qimm   ; inline operand = 10
  $8163  E9 3F EE 06                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $06
 >$8167  CF                         RETURN

; ============================================================
; sub $8168   (frame_off=+0, body @ $816D)
; ============================================================
  $816D  0C                         LOADL_quick   ; inline operand = 12
  $816E  D2                         LSHIFT1
  $816F  D2                         LSHIFT1
  $8170  8C 03 84                   LOADR_imm2             $8403
  $8173  BB                         ADD
  $8174  D3                         BYTE_DEREF
  $8175  B3                         PUSHL
  $8176  61                         PUSH_qimm   ; inline operand = 1
  $8177  6A                         PUSH_qimm   ; inline operand = 10
  $8178  E9 3F EE 06                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $06
  $817C  0C                         LOADL_quick   ; inline operand = 12
  $817D  D2                         LSHIFT1
  $817E  D2                         LSHIFT1
  $817F  8C 04 84                   LOADR_imm2             $8404
  $8182  BB                         ADD
  $8183  D3                         BYTE_DEREF
  $8184  B3                         PUSHL
  $8185  62                         PUSH_qimm   ; inline operand = 2
  $8186  6A                         PUSH_qimm   ; inline operand = 10
  $8187  E9 3F EE 06                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $06
  $818B  0C                         LOADL_quick   ; inline operand = 12
  $818C  D2                         LSHIFT1
  $818D  D2                         LSHIFT1
  $818E  8C 05 84                   LOADR_imm2             $8405
  $8191  BB                         ADD
  $8192  D3                         BYTE_DEREF
  $8193  B3                         PUSHL
  $8194  63                         PUSH_qimm   ; inline operand = 3
  $8195  6A                         PUSH_qimm   ; inline operand = 10
  $8196  E9 3F EE 06                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $06
  $819A  0C                         LOADL_quick   ; inline operand = 12
  $819B  D2                         LSHIFT1
  $819C  D2                         LSHIFT1
  $819D  8C 06 84                   LOADR_imm2             $8406
  $81A0  BB                         ADD
  $81A1  D3                         BYTE_DEREF
  $81A2  B3                         PUSHL
  $81A3  66                         PUSH_qimm   ; inline operand = 6
  $81A4  6A                         PUSH_qimm   ; inline operand = 10
  $81A5  E9 3F EE 06                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $06
  $81A9  CF                         RETURN

; ============================================================
; sub $81AA   (frame_off=-8, body @ $81AF)
; ============================================================
  $81AF  40                         LOADL_qimm   ; inline operand = 0
  $81B0  28                         STORE_quick   ; inline operand = 8
  $81B1  29                         STORE_quick   ; inline operand = 9
  $81B2  2B                         STORE_quick   ; inline operand = 11
  $81B3  45                         LOADL_qimm   ; inline operand = 5
  $81B4  2A                         STORE_quick   ; inline operand = 10
  $81B5  D6 30 82                   JUMP_abs               $8230
 >$81B8  8E F3 00                   PUSH_imm2              $00F3
  $81BB  0B                         LOADL_quick   ; inline operand = 11
  $81BC  D2                         LSHIFT1
  $81BD  8C 27 84                   LOADR_imm2             $8427
  $81C0  BB                         ADD
  $81C1  B0                         DEREF
  $81C2  B3                         PUSHL
  $81C3  0B                         LOADL_quick   ; inline operand = 11
  $81C4  D2                         LSHIFT1
  $81C5  8C 1B 84                   LOADR_imm2             $841B
  $81C8  BB                         ADD
  $81C9  B0                         DEREF
  $81CA  B3                         PUSHL
  $81CB  62                         PUSH_qimm   ; inline operand = 2
  $81CC  8D 20                      BYTE_PUSH_imm1         +32
  $81CE  65                         PUSH_qimm   ; inline operand = 5
  $81CF  60                         PUSH_qimm   ; inline operand = 0
  $81D0  68                         PUSH_qimm   ; inline operand = 8
  $81D1  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $81D5  8E F3 00                   PUSH_imm2              $00F3
  $81D8  0A                         LOADL_quick   ; inline operand = 10
  $81D9  D2                         LSHIFT1
  $81DA  8C 27 84                   LOADR_imm2             $8427
  $81DD  BB                         ADD
  $81DE  B0                         DEREF
  $81DF  B3                         PUSHL
  $81E0  0A                         LOADL_quick   ; inline operand = 10
  $81E1  D2                         LSHIFT1
  $81E2  8C 1B 84                   LOADR_imm2             $841B
  $81E5  BB                         ADD
  $81E6  B0                         DEREF
  $81E7  B3                         PUSHL
  $81E8  62                         PUSH_qimm   ; inline operand = 2
  $81E9  8D 20                      BYTE_PUSH_imm1         +32
  $81EB  8D 17                      BYTE_PUSH_imm1         +23
  $81ED  60                         PUSH_qimm   ; inline operand = 0
  $81EE  68                         PUSH_qimm   ; inline operand = 8
  $81EF  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $81F3  09                         LOADL_quick   ; inline operand = 9
  $81F4  D5 00 00 09 00 18 82 0D 82 37 82 45 ... SWITCH_contig          limit=9   ; .table 9 word targets (contiguous); SWITCH 0=>$820D 1=>$8237 2=>$8245 3=>$8237 4=>$8245 5=>$8237 6=>$8245 7=>$8237 8=>$825A default=>$8218
 >$820D  08                         LOADL_quick   ; inline operand = 8
  $820E  54                         LOADR_qimm   ; inline operand = 4
  $820F  C2                         SCMPLT
  $8210  D8 3D 82                   JUMPF_abs              $823D
  $8213  38                         PUSH_quick   ; inline operand = 8
  $8214  E9 99 80 02                CALL_abs_imm1          $8099 (fade_palette_step) {bytecode}, $02
 >$8218  08                         LOADL_quick   ; inline operand = 8
  $8219  D0                         INC
  $821A  28                         STORE_quick   ; inline operand = 8
  $821B  0B                         LOADL_quick   ; inline operand = 11
  $821C  D0                         INC
  $821D  2B                         STORE_quick   ; inline operand = 11
  $821E  0A                         LOADL_quick   ; inline operand = 10
  $821F  D1                         DEC
  $8220  2A                         STORE_quick   ; inline operand = 10
  $8221  0B                         LOADL_quick   ; inline operand = 11
  $8222  55                         LOADR_qimm   ; inline operand = 5
  $8223  C4                         SCMPGT
  $8224  D8 2B 82                   JUMPF_abs              $822B
  $8227  40                         LOADL_qimm   ; inline operand = 0
  $8228  2B                         STORE_quick   ; inline operand = 11
  $8229  45                         LOADL_qimm   ; inline operand = 5
  $822A  2A                         STORE_quick   ; inline operand = 10
 >$822B  63                         PUSH_qimm   ; inline operand = 3
  $822C  E9 6E 80 02                CALL_abs_imm1          $806E (wait_or_input) {bytecode}, $02
 >$8230  A4 64 7A                   LOADL_abs              $7A64 (battle_ui_arg)
  $8233  D8 B8 81                   JUMPF_abs              $81B8
  $8236  CF                         RETURN
 >$8237  08                         LOADL_quick   ; inline operand = 8
  $8238  55                         LOADR_qimm   ; inline operand = 5
  $8239  C4                         SCMPGT
  $823A  D8 18 82                   JUMPF_abs              $8218
 >$823D  09                         LOADL_quick   ; inline operand = 9
  $823E  D0                         INC
  $823F  29                         STORE_quick   ; inline operand = 9
  $8240  40                         LOADL_qimm   ; inline operand = 0
  $8241  28                         STORE_quick   ; inline operand = 8
  $8242  D6 18 82                   JUMP_abs               $8218
 >$8245  08                         LOADL_quick   ; inline operand = 8
  $8246  58                         LOADR_qimm   ; inline operand = 8
  $8247  C2                         SCMPLT
  $8248  D8 3D 82                   JUMPF_abs              $823D
  $824B  09                         LOADL_quick   ; inline operand = 9
  $824C  D1                         DEC
  $824D  52                         LOADR_qimm   ; inline operand = 2
  $824E  B6                         SDIV
  $824F  B3                         PUSHL
  $8250  08                         LOADL_quick   ; inline operand = 8
  $8251  D1                         DEC
  $8252  B3                         PUSHL
  $8253  E9 D8 80 04                CALL_abs_imm1          $80D8 (draw_intro_element) {bytecode}, $04
  $8257  D6 18 82                   JUMP_abs               $8218
 >$825A  08                         LOADL_quick   ; inline operand = 8
  $825B  57                         LOADR_qimm   ; inline operand = 7
  $825C  C2                         SCMPLT
  $825D  D8 6A 82                   JUMPF_abs              $826A
  $8260  08                         LOADL_quick   ; inline operand = 8
  $8261  D1                         DEC
  $8262  B3                         PUSHL
  $8263  E9 68 81 02                CALL_abs_imm1          $8168 (set_sprite_palette) {bytecode}, $02
  $8267  D6 18 82                   JUMP_abs               $8218
 >$826A  09                         LOADL_quick   ; inline operand = 9
  $826B  D0                         INC
  $826C  29                         STORE_quick   ; inline operand = 9
  $826D  D6 18 82                   JUMP_abs               $8218

; ============================================================
; sub $8270   (frame_off=-2, body @ $8275)
; ============================================================
  $8275  AC F2 D6                   CALL_abs               $D6F2 (fade_out) {bytecode}
  $8278  AC 29 D6                   CALL_abs               $D629 (clear_nametable) {bytecode}
  $827B  6A                         PUSH_qimm   ; inline operand = 10
  $827C  E9 6E 80 02                CALL_abs_imm1          $806E (wait_or_input) {bytecode}, $02
  $8280  8E F1 00                   PUSH_imm2              $00F1
  $8283  8E 98 B9                   PUSH_imm2              $B998
  $8286  8E F8 B6                   PUSH_imm2              $B6F8
  $8289  8D 18                      BYTE_PUSH_imm1         +24
  $828B  8D 1C                      BYTE_PUSH_imm1         +28
  $828D  63                         PUSH_qimm   ; inline operand = 3
  $828E  62                         PUSH_qimm   ; inline operand = 2
  $828F  68                         PUSH_qimm   ; inline operand = 8
  $8290  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $8294  8D 16                      BYTE_PUSH_imm1         +22
  $8296  65                         PUSH_qimm   ; inline operand = 5
  $8297  6A                         PUSH_qimm   ; inline operand = 10
  $8298  E9 3F EE 06                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $06
  $829C  8D 38                      BYTE_PUSH_imm1         +56
  $829E  67                         PUSH_qimm   ; inline operand = 7
  $829F  6A                         PUSH_qimm   ; inline operand = 10
  $82A0  E9 3F EE 06                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $06
  $82A4  AC AA 81                   CALL_abs               $81AA (run_logo_animation) {bytecode}
  $82A7  40                         LOADL_qimm   ; inline operand = 0
  $82A8  2B                         STORE_quick   ; inline operand = 11
 >$82A9  6F                         PUSH_qimm   ; inline operand = 15
  $82AA  3B                         PUSH_quick   ; inline operand = 11
  $82AB  6A                         PUSH_qimm   ; inline operand = 10
  $82AC  E9 3F EE 06                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $06
  $82B0  0B                         LOADL_quick   ; inline operand = 11
  $82B1  D0                         INC
  $82B2  2B                         STORE_quick   ; inline operand = 11
  $82B3  0B                         LOADL_quick   ; inline operand = 11
  $82B4  8B 20                      BYTE_LOADR_imm1        +32
  $82B6  C2                         SCMPLT
  $82B7  D7 A9 82                   JUMPT_abs              $82A9
  $82BA  AC B5 E2                   CALL_abs               $E2B5 (audio_reset) {bytecode}
  $82BD  AC 29 D6                   CALL_abs               $D629 (clear_nametable) {bytecode}
  $82C0  CF                         RETURN

; ============================================================
; sub $82C1   (frame_off=-2, body @ $82C6)
; ============================================================
  $82C6  AC F2 D6                   CALL_abs               $D6F2 (fade_out) {bytecode}
  $82C9  8E F3 00                   PUSH_imm2              $00F3
  $82CC  8E 6E B4                   PUSH_imm2              $B46E
  $82CF  8E 56 B4                   PUSH_imm2              $B456
  $82D2  64                         PUSH_qimm   ; inline operand = 4
  $82D3  66                         PUSH_qimm   ; inline operand = 6
  $82D4  6B                         PUSH_qimm   ; inline operand = 11
  $82D5  6D                         PUSH_qimm   ; inline operand = 13
  $82D6  68                         PUSH_qimm   ; inline operand = 8
  $82D7  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $82DB  6F                         PUSH_qimm   ; inline operand = 15
  $82DC  64                         PUSH_qimm   ; inline operand = 4
  $82DD  6A                         PUSH_qimm   ; inline operand = 10
  $82DE  E9 3F EE 06                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $06
  $82E2  8D 16                      BYTE_PUSH_imm1         +22
  $82E4  61                         PUSH_qimm   ; inline operand = 1
  $82E5  6A                         PUSH_qimm   ; inline operand = 10
  $82E6  E9 3F EE 06                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $06
  $82EA  6A                         PUSH_qimm   ; inline operand = 10
  $82EB  E9 4C D6 02                CALL_abs_imm1          $D64C (wait_frames_x9) {bytecode}, $02
  $82EF  61                         PUSH_qimm   ; inline operand = 1
  $82F0  E9 A7 C6 02                CALL_abs_imm1          $C6A7 (draw_fmt_de18) {bytecode}, $02
  $82F4  AA 33 84                   PUSH_abs               $8433
  $82F7  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
  $82FB  8D 30                      BYTE_PUSH_imm1         +48
  $82FD  67                         PUSH_qimm   ; inline operand = 7
  $82FE  6A                         PUSH_qimm   ; inline operand = 10
  $82FF  E9 3F EE 06                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $06
  $8303  8D 14                      BYTE_PUSH_imm1         +20
  $8305  E9 4C D6 02                CALL_abs_imm1          $D64C (wait_frames_x9) {bytecode}, $02
  $8309  6F                         PUSH_qimm   ; inline operand = 15
  $830A  67                         PUSH_qimm   ; inline operand = 7
  $830B  6A                         PUSH_qimm   ; inline operand = 10
  $830C  E9 3F EE 06                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $06
  $8310  60                         PUSH_qimm   ; inline operand = 0
  $8311  60                         PUSH_qimm   ; inline operand = 0
  $8312  64                         PUSH_qimm   ; inline operand = 4
  $8313  8D 1E                      BYTE_PUSH_imm1         +30
  $8315  8D 12                      BYTE_PUSH_imm1         +18
  $8317  62                         PUSH_qimm   ; inline operand = 2
  $8318  67                         PUSH_qimm   ; inline operand = 7
  $8319  E9 3F EE 0E                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0E
  $831D  AA 35 84                   PUSH_abs               $8435
  $8320  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
  $8324  65                         PUSH_qimm   ; inline operand = 5
  $8325  E9 4C D6 02                CALL_abs_imm1          $D64C (wait_frames_x9) {bytecode}, $02
  $8329  8D 30                      BYTE_PUSH_imm1         +48
  $832B  67                         PUSH_qimm   ; inline operand = 7
  $832C  6A                         PUSH_qimm   ; inline operand = 10
  $832D  E9 3F EE 06                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $06
  $8331  8D 14                      BYTE_PUSH_imm1         +20
  $8333  E9 4C D6 02                CALL_abs_imm1          $D64C (wait_frames_x9) {bytecode}, $02
  $8337  6F                         PUSH_qimm   ; inline operand = 15
  $8338  67                         PUSH_qimm   ; inline operand = 7
  $8339  6A                         PUSH_qimm   ; inline operand = 10
  $833A  E9 3F EE 06                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $06
  $833E  60                         PUSH_qimm   ; inline operand = 0
  $833F  60                         PUSH_qimm   ; inline operand = 0
  $8340  64                         PUSH_qimm   ; inline operand = 4
  $8341  8D 1E                      BYTE_PUSH_imm1         +30
  $8343  8D 12                      BYTE_PUSH_imm1         +18
  $8345  62                         PUSH_qimm   ; inline operand = 2
  $8346  67                         PUSH_qimm   ; inline operand = 7
  $8347  E9 3F EE 0E                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0E
  $834B  AA 37 84                   PUSH_abs               $8437
  $834E  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
  $8352  65                         PUSH_qimm   ; inline operand = 5
  $8353  E9 4C D6 02                CALL_abs_imm1          $D64C (wait_frames_x9) {bytecode}, $02
  $8357  8D 30                      BYTE_PUSH_imm1         +48
  $8359  67                         PUSH_qimm   ; inline operand = 7
  $835A  6A                         PUSH_qimm   ; inline operand = 10
  $835B  E9 3F EE 06                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $06
  $835F  8D 19                      BYTE_PUSH_imm1         +25
  $8361  E9 4C D6 02                CALL_abs_imm1          $D64C (wait_frames_x9) {bytecode}, $02
  $8365  6F                         PUSH_qimm   ; inline operand = 15
  $8366  67                         PUSH_qimm   ; inline operand = 7
  $8367  6A                         PUSH_qimm   ; inline operand = 10
  $8368  E9 3F EE 06                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $06
  $836C  6F                         PUSH_qimm   ; inline operand = 15
  $836D  61                         PUSH_qimm   ; inline operand = 1
  $836E  6A                         PUSH_qimm   ; inline operand = 10
  $836F  E9 3F EE 06                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $06
  $8373  AC 29 D6                   CALL_abs               $D629 (clear_nametable) {bytecode}
  $8376  60                         PUSH_qimm   ; inline operand = 0
  $8377  E9 A7 C6 02                CALL_abs_imm1          $C6A7 (draw_fmt_de18) {bytecode}, $02
  $837B  63                         PUSH_qimm   ; inline operand = 3
  $837C  E9 4C D6 02                CALL_abs_imm1          $D64C (wait_frames_x9) {bytecode}, $02
  $8380  61                         PUSH_qimm   ; inline operand = 1
  $8381  E9 8E E2 02                CALL_abs_imm1          $E28E (play_music_if_enabled) {bytecode}, $02
  $8385  61                         PUSH_qimm   ; inline operand = 1
  $8386  E9 A8 E2 02                CALL_abs_imm1          $E2A8 (set_sound_param) {bytecode}, $02
  $838A  40                         LOADL_qimm   ; inline operand = 0
  $838B  CF                         RETURN

; ============================================================
; sub $838C   (frame_off=+0, body @ $8391)
; ============================================================
  $8391  AC C1 82                   CALL_abs               $82C1 (show_credits) {bytecode}
  $8394  D8 98 83                   JUMPF_abs              $8398
  $8397  CF                         RETURN
 >$8398  AC 70 82                   CALL_abs               $8270 (show_title_screen) {bytecode}
  $839B  CF                         RETURN

; ============================================================
; sub $839C   (frame_off=-4, body @ $83A1)
; ============================================================
  $83A1  8E 97 84                   PUSH_imm2              $8497
  $83A4  65                         PUSH_qimm   ; inline operand = 5
  $83A5  E9 3F EE 04                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $04
  $83A9  AC 29 D6                   CALL_abs               $D629 (clear_nametable) {bytecode}
  $83AC  8E 9F 84                   PUSH_imm2              $849F
  $83AF  E9 02 D6 02                CALL_abs_imm1          $D602 (load_palette) {bytecode}, $02
  $83B3  AC F2 D6                   CALL_abs               $D6F2 (fade_out) {bytecode}
  $83B6  61                         PUSH_qimm   ; inline operand = 1
  $83B7  60                         PUSH_qimm   ; inline operand = 0
  $83B8  61                         PUSH_qimm   ; inline operand = 1
  $83B9  E9 3F EE 06                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $06
  $83BD  40                         LOADL_qimm   ; inline operand = 0
  $83BE  A9 41 7A                   BYTE_STORE_abs         $7A41 (msgbox_overlay_active)
  $83C1  8A DA B7                   LOADL_imm2             $B7DA
  $83C4  A8 60 7A                   STORE_abs              $7A60 (sprite_vram_ptr)
  $83C7  A8 42 7A                   STORE_abs              $7A42 (saved_sprite_handle)
  $83CA  40                         LOADL_qimm   ; inline operand = 0
  $83CB  A8 64 7A                   STORE_abs              $7A64 (battle_ui_arg)
  $83CE  AC 8C 83                   CALL_abs               $838C (run_intro) {bytecode}
  $83D1  AC F2 D6                   CALL_abs               $D6F2 (fade_out) {bytecode}
  $83D4  CF                         RETURN

