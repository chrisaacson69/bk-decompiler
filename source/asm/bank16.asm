VM bytecode disassembly
  ROM:          Bandit Kings of Ancient China (USA).nes
  mode:         bulk dump of bank 16
  opcode spec:  vm-opcodes-v2.toml via nobunaga_vm.OPCODE_INFO (execution-validated lengths)
  labels:       0 CPU addresses named

  bank 16: found 33 bytecode-subroutine stubs

; ============================================================
; sub $A003   (frame_off=-1, body @ $A008)
; ============================================================
  $A008  61                         PUSH_qimm   ; inline operand = 1
  $A009  DE FF FF                   LEAL_far               $FFFF
  $A00C  B3                         PUSHL
  $A00D  0C                         LOADL_quick   ; inline operand = 12
  $A00E  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $A011  BC                         SUB
  $A012  8B 18                      BYTE_LOADR_imm1        +24
  $A014  B8                         UDIV
  $A015  8B 1B                      BYTE_LOADR_imm1        +27
  $A017  B5                         MULT
  $A018  8C F7 97                   LOADR_imm2             $97F7
  $A01B  BB                         ADD
  $A01C  B3                         PUSHL
  $A01D  8E FB 00                   PUSH_imm2              $00FB
  $A020  61                         PUSH_qimm   ; inline operand = 1
  $A021  E9 DC F2 0A                CALL_abs_imm1          $F2DC (memcpy_banked) {native}, $0A
  $A025  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A028  CF                         RETURN

; ============================================================
; sub $A029   (frame_off=-1, body @ $A02E)
; ============================================================
  $A02E  61                         PUSH_qimm   ; inline operand = 1
  $A02F  DE FF FF                   LEAL_far               $FFFF
  $A032  B3                         PUSHL
  $A033  0C                         LOADL_quick   ; inline operand = 12
  $A034  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $A037  BC                         SUB
  $A038  8B 18                      BYTE_LOADR_imm1        +24
  $A03A  B8                         UDIV
  $A03B  8B 1B                      BYTE_LOADR_imm1        +27
  $A03D  B5                         MULT
  $A03E  8C 06 98                   LOADR_imm2             $9806
  $A041  BB                         ADD
  $A042  B3                         PUSHL
  $A043  8E FB 00                   PUSH_imm2              $00FB
  $A046  61                         PUSH_qimm   ; inline operand = 1
  $A047  E9 DC F2 0A                CALL_abs_imm1          $F2DC (memcpy_banked) {native}, $0A
  $A04B  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A04E  CF                         RETURN

; ============================================================
; sub $A04F   (frame_off=+0, body @ $A054)
; ============================================================
  $A054  68                         PUSH_qimm   ; inline operand = 8
  $A055  3D                         PUSH_quick   ; inline operand = 13
  $A056  0C                         LOADL_quick   ; inline operand = 12
  $A057  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $A05A  BC                         SUB
  $A05B  8B 18                      BYTE_LOADR_imm1        +24
  $A05D  B8                         UDIV
  $A05E  8B 1B                      BYTE_LOADR_imm1        +27
  $A060  B5                         MULT
  $A061  8C FE 97                   LOADR_imm2             $97FE
  $A064  BB                         ADD
  $A065  B3                         PUSHL
  $A066  8E FB 00                   PUSH_imm2              $00FB
  $A069  61                         PUSH_qimm   ; inline operand = 1
  $A06A  E9 DC F2 0A                CALL_abs_imm1          $F2DC (memcpy_banked) {native}, $0A
  $A06E  CF                         RETURN

; ============================================================
; sub $A06F   (frame_off=-13, body @ $A074)
; ============================================================
  $A074  40                         LOADL_qimm   ; inline operand = 0
  $A075  2A                         STORE_quick   ; inline operand = 10
  $A076  0C                         LOADL_quick   ; inline operand = 12
  $A077  8F 11                      BYTE_ADD_imm1          +17
  $A079  D3                         BYTE_DEREF
  $A07A  8B 3F                      BYTE_LOADR_imm1        +63
  $A07C  DA                         AND
  $A07D  52                         LOADR_qimm   ; inline operand = 2
  $A07E  C0                         CMPEQ
  $A07F  D7 92 A0                   JUMPT_abs              $A092
  $A082  0C                         LOADL_quick   ; inline operand = 12
  $A083  8F 11                      BYTE_ADD_imm1          +17
  $A085  D3                         BYTE_DEREF
  $A086  8B 3F                      BYTE_LOADR_imm1        +63
  $A088  DA                         AND
  $A089  55                         LOADR_qimm   ; inline operand = 5
  $A08A  C0                         CMPEQ
  $A08B  D7 92 A0                   JUMPT_abs              $A092
  $A08E  40                         LOADL_qimm   ; inline operand = 0
  $A08F  D6 93 A0                   JUMP_abs               $A093
 >$A092  41                         LOADL_qimm   ; inline operand = 1
 >$A093  28                         STORE_quick   ; inline operand = 8
  $A094  61                         PUSH_qimm   ; inline operand = 1
  $A095  DE F3 FF                   LEAL_far               $FFF3
  $A098  B3                         PUSHL
  $A099  0C                         LOADL_quick   ; inline operand = 12
  $A09A  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $A09D  BC                         SUB
  $A09E  8B 12                      BYTE_LOADR_imm1        +18
  $A0A0  B8                         UDIV
  $A0A1  8B 18                      BYTE_LOADR_imm1        +24
  $A0A3  B5                         MULT
  $A0A4  8C 17 80                   LOADR_imm2             $8017
  $A0A7  BB                         ADD
  $A0A8  B3                         PUSHL
  $A0A9  8E FB 00                   PUSH_imm2              $00FB
  $A0AC  61                         PUSH_qimm   ; inline operand = 1
  $A0AD  E9 DC F2 0A                CALL_abs_imm1          $F2DC (memcpy_banked) {native}, $0A
  $A0B1  A0 F3 FF                   BYTE_LOADL_far         $FFF3
  $A0B4  8C 80 00                   LOADR_imm2             $0080
  $A0B7  DA                         AND
  $A0B8  29                         STORE_quick   ; inline operand = 9
  $A0B9  08                         LOADL_quick   ; inline operand = 8
  $A0BA  D8 F4 A0                   JUMPF_abs              $A0F4
  $A0BD  8E 96 00                   PUSH_imm2              $0096
  $A0C0  0C                         LOADL_quick   ; inline operand = 12
  $A0C1  7D                         ADD_qimm   ; inline operand = 13
  $A0C2  D3                         BYTE_DEREF
  $A0C3  8F 32                      BYTE_ADD_imm1          +50
  $A0C5  B3                         PUSHL
  $A0C6  0C                         LOADL_quick   ; inline operand = 12
  $A0C7  75                         ADD_qimm   ; inline operand = 5
  $A0C8  D3                         BYTE_DEREF
  $A0C9  B3                         PUSHL
  $A0CA  E9 3F E1 06                CALL_abs_imm1          $E13F (muldiv) {bytecode}, $06
  $A0CE  27                         STORE_quick   ; inline operand = 7
  $A0CF  09                         LOADL_quick   ; inline operand = 9
  $A0D0  D8 EE A0                   JUMPF_abs              $A0EE
  $A0D3  3C                         PUSH_quick   ; inline operand = 12
  $A0D4  E9 E4 D4 02                CALL_abs_imm1          $D4E4 (get_char_field16) {bytecode}, $02
  $A0D8  D2                         LSHIFT1
  $A0D9  D2                         LSHIFT1
  $A0DA  8C 19 B7                   LOADR_imm2             $B719
  $A0DD  D6 EA A0                   JUMP_abs               $A0EA
 >$A0E0  3C                         PUSH_quick   ; inline operand = 12
  $A0E1  E9 E4 D4 02                CALL_abs_imm1          $D4E4 (get_char_field16) {bytecode}, $02
  $A0E5  D2                         LSHIFT1
  $A0E6  D2                         LSHIFT1
  $A0E7  8C 0C B4                   LOADR_imm2             $B40C
 >$A0EA  BB                         ADD
  $A0EB  D6 FF A0                   JUMP_abs               $A0FF
 >$A0EE  8A 7B BA                   LOADL_imm2             $BA7B
  $A0F1  D6 FF A0                   JUMP_abs               $A0FF
 >$A0F4  0C                         LOADL_quick   ; inline operand = 12
  $A0F5  75                         ADD_qimm   ; inline operand = 5
  $A0F6  D3                         BYTE_DEREF
  $A0F7  27                         STORE_quick   ; inline operand = 7
  $A0F8  09                         LOADL_quick   ; inline operand = 9
  $A0F9  D7 E0 A0                   JUMPT_abs              $A0E0
  $A0FC  8A 47 BA                   LOADL_imm2             $BA47
 >$A0FF  2B                         STORE_quick   ; inline operand = 11
  $A100  07                         LOADL_quick   ; inline operand = 7
  $A101  5F                         LOADR_qimm   ; inline operand = 15
  $A102  C6                         UCMPLT
  $A103  D8 0F A1                   JUMPF_abs              $A10F
  $A106  42                         LOADL_qimm   ; inline operand = 2
  $A107  D6 0B A1                   JUMP_abs               $A10B
 >$A10A  41                         LOADL_qimm   ; inline operand = 1
 >$A10B  26                         STORE_quick   ; inline operand = 6
  $A10C  D6 20 A1                   JUMP_abs               $A120
 >$A10F  3D                         PUSH_quick   ; inline operand = 13
  $A110  3C                         PUSH_quick   ; inline operand = 12
  $A111  E9 42 DC 04                CALL_abs_imm1          $DC42 (get_scaled_stat) {bytecode}, $04
  $A115  B3                         PUSHL
  $A116  07                         LOADL_quick   ; inline operand = 7
  $A117  B4                         POPR
  $A118  C6                         UCMPLT
  $A119  D7 0A A1                   JUMPT_abs              $A10A
  $A11C  40                         LOADL_qimm   ; inline operand = 0
  $A11D  26                         STORE_quick   ; inline operand = 6
  $A11E  41                         LOADL_qimm   ; inline operand = 1
  $A11F  2A                         STORE_quick   ; inline operand = 10
 >$A120  09                         LOADL_quick   ; inline operand = 9
  $A121  D8 32 A1                   JUMPF_abs              $A132
  $A124  06                         LOADL_quick   ; inline operand = 6
  $A125  5A                         LOADR_qimm   ; inline operand = 10
  $A126  B5                         MULT
  $A127  B3                         PUSHL
  $A128  62                         PUSH_qimm   ; inline operand = 2
  $A129  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $A12D  B4                         POPR
  $A12E  BB                         ADD
  $A12F  D6 33 A1                   JUMP_abs               $A133
 >$A132  06                         LOADL_quick   ; inline operand = 6
 >$A133  D2                         LSHIFT1
  $A134  CD                         SWAP
  $A135  0B                         LOADL_quick   ; inline operand = 11
  $A136  BB                         ADD
  $A137  2B                         STORE_quick   ; inline operand = 11
  $A138  0A                         LOADL_quick   ; inline operand = 10
  $A139  D7 7E A1                   JUMPT_abs              $A17E
  $A13C  0E                         LOADL_quick   ; inline operand = 14
  $A13D  D7 63 A1                   JUMPT_abs              $A163
  $A140  09                         LOADL_quick   ; inline operand = 9
  $A141  D8 4A A1                   JUMPF_abs              $A14A
  $A144  8A 0A BB                   LOADL_imm2             $BB0A
  $A147  D6 4D A1                   JUMP_abs               $A14D
 >$A14A  8A 0D BB                   LOADL_imm2             $BB0D
 >$A14D  B3                         PUSHL
  $A14E  08                         LOADL_quick   ; inline operand = 8
  $A14F  D8 58 A1                   JUMPF_abs              $A158
  $A152  8A D8 BA                   LOADL_imm2             $BAD8 (msg_s_hasrefused)
  $A155  D6 5B A1                   JUMP_abs               $A15B
 >$A158  8A F9 BA                   LOADL_imm2             $BAF9 (msg_s_is_tootired)
 >$A15B  B3                         PUSHL
  $A15C  E9 87 C6 04                CALL_abs_imm1          $C687 (draw_format) {bytecode}, $04
  $A160  D6 7E A1                   JUMP_abs               $A17E
 >$A163  AC F5 CE                   CALL_abs               $CEF5 (msgbox_de54) {bytecode}
  $A166  3C                         PUSH_quick   ; inline operand = 12
  $A167  E9 B8 D1 02                CALL_abs_imm1          $D1B8 (load_char_record) {bytecode}, $02
  $A16B  B3                         PUSHL
  $A16C  08                         LOADL_quick   ; inline operand = 8
  $A16D  D8 76 A1                   JUMPF_abs              $A176
  $A170  8A C8 BA                   LOADL_imm2             $BAC8 (msg_has_refused)
  $A173  D6 79 A1                   JUMP_abs               $A179
 >$A176  8A E8 BA                   LOADL_imm2             $BAE8 (msg_s_istoo_tired)
 >$A179  B3                         PUSHL
  $A17A  E9 35 CF 04                CALL_abs_imm1          $CF35 (draw_titled_de64) {bytecode}, $04
 >$A17E  0E                         LOADL_quick   ; inline operand = 14
  $A17F  D8 A0 A1                   JUMPF_abs              $A1A0
  $A182  8E F3 00                   PUSH_imm2              $00F3
  $A185  60                         PUSH_qimm   ; inline operand = 0
  $A186  8E B8 B8                   PUSH_imm2              $B8B8 (msg_orry_i_don_thave_the)
  $A189  66                         PUSH_qimm   ; inline operand = 6
  $A18A  8D 15                      BYTE_PUSH_imm1         +21
  $A18C  6D                         PUSH_qimm   ; inline operand = 13
  $A18D  68                         PUSH_qimm   ; inline operand = 8
  $A18E  68                         PUSH_qimm   ; inline operand = 8
  $A18F  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $A193  0B                         LOADL_quick   ; inline operand = 11
  $A194  B0                         DEREF
  $A195  B3                         PUSHL
  $A196  8E 11 BB                   PUSH_imm2              $BB11
  $A199  E9 87 C6 04                CALL_abs_imm1          $C687 (draw_format) {bytecode}, $04
  $A19D  AC 42 A8                   CALL_abs               $A842 (redraw_sprite) {bytecode}
 >$A1A0  0A                         LOADL_quick   ; inline operand = 10
  $A1A1  CF                         RETURN

; ============================================================
; sub $A1A2   (frame_off=-40, body @ $A1A7)
; ============================================================
  $A1A7  8D 20                      BYTE_PUSH_imm1         +32
  $A1A9  DE D8 FF                   LEAL_far               $FFD8
  $A1AC  B3                         PUSHL
  $A1AD  8E E6 79                   PUSH_imm2              $79E6 (palette_buf)
  $A1B0  E9 CD E2 06                CALL_abs_imm1          $E2CD (memmove) {bytecode}, $06
  $A1B4  61                         PUSH_qimm   ; inline operand = 1
  $A1B5  DE FB FF                   LEAL_far               $FFFB
  $A1B8  B3                         PUSHL
  $A1B9  0D                         LOADL_quick   ; inline operand = 13
  $A1BA  8C 17 9D                   LOADR_imm2             $9D17
  $A1BD  BB                         ADD
  $A1BE  B3                         PUSHL
  $A1BF  8E FB 00                   PUSH_imm2              $00FB
  $A1C2  61                         PUSH_qimm   ; inline operand = 1
  $A1C3  E9 DC F2 0A                CALL_abs_imm1          $F2DC (memcpy_banked) {native}, $0A
  $A1C7  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $A1CA  8C FF 00                   LOADR_imm2             $00FF
  $A1CD  C0                         CMPEQ
  $A1CE  D8 D3 A1                   JUMPF_abs              $A1D3
  $A1D1  41                         LOADL_qimm   ; inline operand = 1
  $A1D2  CF                         RETURN
 >$A1D3  40                         LOADL_qimm   ; inline operand = 0
  $A1D4  2B                         STORE_quick   ; inline operand = 11
  $A1D5  A4 9C 79                   LOADL_abs              $799C (os_mode)
  $A1D8  52                         LOADR_qimm   ; inline operand = 2
  $A1D9  C1                         CMPNE
  $A1DA  D8 02 A2                   JUMPF_abs              $A202
  $A1DD  61                         PUSH_qimm   ; inline operand = 1
  $A1DE  61                         PUSH_qimm   ; inline operand = 1
  $A1DF  6C                         PUSH_qimm   ; inline operand = 12
  $A1E0  62                         PUSH_qimm   ; inline operand = 2
  $A1E1  60                         PUSH_qimm   ; inline operand = 0
  $A1E2  E9 A5 A7 0A                CALL_abs_imm1          $A7A5 (draw_sprite_meta) {bytecode}, $0A
  $A1E6  8E F3 00                   PUSH_imm2              $00F3
  $A1E9  8E 24 BA                   PUSH_imm2              $BA24 (msg_t_goo_on)
  $A1EC  8E D8 B7                   PUSH_imm2              $B7D8
  $A1EF  68                         PUSH_qimm   ; inline operand = 8
  $A1F0  8D 1C                      BYTE_PUSH_imm1         +28
  $A1F2  6C                         PUSH_qimm   ; inline operand = 12
  $A1F3  62                         PUSH_qimm   ; inline operand = 2
  $A1F4  68                         PUSH_qimm   ; inline operand = 8
  $A1F5  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $A1F9  3C                         PUSH_quick   ; inline operand = 12
  $A1FA  6D                         PUSH_qimm   ; inline operand = 13
  $A1FB  63                         PUSH_qimm   ; inline operand = 3
  $A1FC  E9 E1 B3 06                CALL_abs_imm1          $B3E1 (draw_char_map_cell) {bytecode}, $06
  $A200  41                         LOADL_qimm   ; inline operand = 1
  $A201  2B                         STORE_quick   ; inline operand = 11
 >$A202  3B                         PUSH_quick   ; inline operand = 11
  $A203  3D                         PUSH_quick   ; inline operand = 13
  $A204  3C                         PUSH_quick   ; inline operand = 12
  $A205  E9 6F A0 06                CALL_abs_imm1          $A06F (resolve_recruit) {bytecode}, $06
  $A209  2A                         STORE_quick   ; inline operand = 10
  $A20A  A4 06 7A                   LOADL_abs              $7A06 (palette_loaded)
  $A20D  D8 1B A2                   JUMPF_abs              $A21B
  $A210  DE D8 FF                   LEAL_far               $FFD8
  $A213  B3                         PUSHL
  $A214  E9 02 D6 02                CALL_abs_imm1          $D602 (load_palette) {bytecode}, $02
  $A218  D6 28 A2                   JUMP_abs               $A228
 >$A21B  8D 20                      BYTE_PUSH_imm1         +32
  $A21D  8E E6 79                   PUSH_imm2              $79E6 (palette_buf)
  $A220  DE D8 FF                   LEAL_far               $FFD8
  $A223  B3                         PUSHL
  $A224  E9 CD E2 06                CALL_abs_imm1          $E2CD (memmove) {bytecode}, $06
 >$A228  6E                         PUSH_qimm   ; inline operand = 14
  $A229  E9 3F EE 02                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $02
  $A22D  0A                         LOADL_quick   ; inline operand = 10
  $A22E  CF                         RETURN

; ============================================================
; sub $A22F   (frame_off=-96, body @ $A234)
; ============================================================
  $A234  0C                         LOADL_quick   ; inline operand = 12
  $A235  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $A238  BC                         SUB
  $A239  8B 18                      BYTE_LOADR_imm1        +24
  $A23B  B8                         UDIV
  $A23C  8B 1B                      BYTE_LOADR_imm1        +27
  $A23E  B5                         MULT
  $A23F  8C EC 97                   LOADR_imm2             $97EC
  $A242  BB                         ADD
  $A243  85 AC                      STORE_near             $AC
  $A245  0C                         LOADL_quick   ; inline operand = 12
  $A246  8F 16                      BYTE_ADD_imm1          +22
  $A248  85 B0                      STORE_near             $B0
  $A24A  81 B0                      LOADL_near             $B0
  $A24C  B0                         DEREF
  $A24D  85 AE                      STORE_near             $AE
  $A24F  40                         LOADL_qimm   ; inline operand = 0
  $A250  85 B2                      STORE_near             $B2
  $A252  81 B0                      LOADL_near             $B0
  $A254  B0                         DEREF
  $A255  D8 97 A2                   JUMPF_abs              $A297
  $A258  81 B0                      LOADL_near             $B0
  $A25A  B0                         DEREF
  $A25B  74                         ADD_qimm   ; inline operand = 4
  $A25C  D3                         BYTE_DEREF
  $A25D  B3                         PUSHL
  $A25E  0C                         LOADL_quick   ; inline operand = 12
  $A25F  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $A262  BC                         SUB
  $A263  8B 18                      BYTE_LOADR_imm1        +24
  $A265  B8                         UDIV
  $A266  B4                         POPR
  $A267  C0                         CMPEQ
  $A268  D8 97 A2                   JUMPF_abs              $A297
  $A26B  81 B0                      LOADL_near             $B0
  $A26D  B0                         DEREF
  $A26E  85 A0                      STORE_near             $A0
  $A270  81 A0                      LOADL_near             $A0
  $A272  8F 11                      BYTE_ADD_imm1          +17
  $A274  D3                         BYTE_DEREF
  $A275  8B 3F                      BYTE_LOADR_imm1        +63
  $A277  DA                         AND
  $A278  54                         LOADR_qimm   ; inline operand = 4
  $A279  C0                         CMPEQ
  $A27A  D8 81 A2                   JUMPF_abs              $A281
  $A27D  65                         PUSH_qimm   ; inline operand = 5
  $A27E  D6 8F A2                   JUMP_abs               $A28F
 >$A281  81 A0                      LOADL_near             $A0
  $A283  8F 11                      BYTE_ADD_imm1          +17
  $A285  D3                         BYTE_DEREF
  $A286  8B 3F                      BYTE_LOADR_imm1        +63
  $A288  DA                         AND
  $A289  51                         LOADR_qimm   ; inline operand = 1
  $A28A  C0                         CMPEQ
  $A28B  D8 97 A2                   JUMPF_abs              $A297
  $A28E  62                         PUSH_qimm   ; inline operand = 2
 >$A28F  81 B0                      LOADL_near             $B0
  $A291  B0                         DEREF
  $A292  B3                         PUSHL
  $A293  E9 18 D2 04                CALL_abs_imm1          $D218 (set_officer_type) {bytecode}, $04
 >$A297  DE B8 FF                   LEAL_far               $FFB8
  $A29A  85 B6                      STORE_near             $B6
  $A29C  87 B0                      PUSH_near              $B0
  $A29E  40                         LOADL_qimm   ; inline operand = 0
  $A29F  B1                         POPSTORE
  $A2A0  8E FC D2                   PUSH_imm2              $D2FC (deref_word)
  $A2A3  87 B6                      PUSH_near              $B6
  $A2A5  3C                         PUSH_quick   ; inline operand = 12
  $A2A6  E9 5B D4 06                CALL_abs_imm1          $D45B (build_officer_list) {bytecode}, $06
  $A2AA  85 A4                      STORE_near             $A4
  $A2AC  81 A4                      LOADL_near             $A4
  $A2AE  50                         LOADR_qimm   ; inline operand = 0
  $A2AF  C7                         UCMPLE
  $A2B0  D8 E9 A2                   JUMPF_abs              $A2E9
  $A2B3  0C                         LOADL_quick   ; inline operand = 12
  $A2B4  8F 13                      BYTE_ADD_imm1          +19
  $A2B6  B3                         PUSHL
  $A2B7  40                         LOADL_qimm   ; inline operand = 0
  $A2B8  D4                         BYTE_POPSTORE
  $A2B9  0C                         LOADL_quick   ; inline operand = 12
  $A2BA  8F 14                      BYTE_ADD_imm1          +20
  $A2BC  B3                         PUSHL
  $A2BD  40                         LOADL_qimm   ; inline operand = 0
  $A2BE  D4                         BYTE_POPSTORE
  $A2BF  0C                         LOADL_quick   ; inline operand = 12
  $A2C0  8F 12                      BYTE_ADD_imm1          +18
  $A2C2  B3                         PUSHL
  $A2C3  40                         LOADL_qimm   ; inline operand = 0
  $A2C4  D4                         BYTE_POPSTORE
  $A2C5  0C                         LOADL_quick   ; inline operand = 12
  $A2C6  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $A2C9  BC                         SUB
  $A2CA  8B 18                      BYTE_LOADR_imm1        +24
  $A2CC  B8                         UDIV
  $A2CD  8C 90 72                   LOADR_imm2             $7290 (prefecture_flag)
  $A2D0  BB                         ADD
  $A2D1  B3                         PUSHL
  $A2D2  40                         LOADL_qimm   ; inline operand = 0
  $A2D3  D4                         BYTE_POPSTORE
  $A2D4  81 B0                      LOADL_near             $B0
  $A2D6  B0                         DEREF
  $A2D7  83 AE                      LOADR_near             $AE
  $A2D9  C1                         CMPNE
  $A2DA  D8 E8 A2                   JUMPF_abs              $A2E8
  $A2DD  A4 DA 77                   LOADL_abs              $77DA (status_active)
  $A2E0  D8 E8 A2                   JUMPF_abs              $A2E8
  $A2E3  3C                         PUSH_quick   ; inline operand = 12
  $A2E4  E9 5A AD 02                CALL_abs_imm1          $AD5A (draw_officer_status) {bytecode}, $02
 >$A2E8  CF                         RETURN
 >$A2E9  81 B6                      LOADL_near             $B6
  $A2EB  85 B4                      STORE_near             $B4
  $A2ED  81 A4                      LOADL_near             $A4
  $A2EF  D6 26 A3                   JUMP_abs               $A326
 >$A2F2  81 B4                      LOADL_near             $B4
  $A2F4  B0                         DEREF
  $A2F5  85 A0                      STORE_near             $A0
  $A2F7  81 A0                      LOADL_near             $A0
  $A2F9  8F 11                      BYTE_ADD_imm1          +17
  $A2FB  D3                         BYTE_DEREF
  $A2FC  8B 3F                      BYTE_LOADR_imm1        +63
  $A2FE  DA                         AND
  $A2FF  54                         LOADR_qimm   ; inline operand = 4
  $A300  C0                         CMPEQ
  $A301  D8 08 A3                   JUMPF_abs              $A308
  $A304  65                         PUSH_qimm   ; inline operand = 5
  $A305  D6 16 A3                   JUMP_abs               $A316
 >$A308  81 A0                      LOADL_near             $A0
  $A30A  8F 11                      BYTE_ADD_imm1          +17
  $A30C  D3                         BYTE_DEREF
  $A30D  8B 3F                      BYTE_LOADR_imm1        +63
  $A30F  DA                         AND
  $A310  51                         LOADR_qimm   ; inline operand = 1
  $A311  C0                         CMPEQ
  $A312  D8 1E A3                   JUMPF_abs              $A31E
  $A315  62                         PUSH_qimm   ; inline operand = 2
 >$A316  81 B4                      LOADL_near             $B4
  $A318  B0                         DEREF
  $A319  B3                         PUSHL
  $A31A  E9 18 D2 04                CALL_abs_imm1          $D218 (set_officer_type) {bytecode}, $04
 >$A31E  81 B4                      LOADL_near             $B4
  $A320  72                         ADD_qimm   ; inline operand = 2
  $A321  85 B4                      STORE_near             $B4
  $A323  81 A2                      LOADL_near             $A2
  $A325  D1                         DEC
 >$A326  85 A2                      STORE_near             $A2
  $A328  81 A2                      LOADL_near             $A2
  $A32A  D7 F2 A2                   JUMPT_abs              $A2F2
  $A32D  40                         LOADL_qimm   ; inline operand = 0
  $A32E  85 A6                      STORE_near             $A6
  $A330  D6 27 A4                   JUMP_abs               $A427
 >$A333  81 B6                      LOADL_near             $B6
  $A335  B0                         DEREF
  $A336  85 A0                      STORE_near             $A0
  $A338  81 A0                      LOADL_near             $A0
  $A33A  8F 11                      BYTE_ADD_imm1          +17
  $A33C  D3                         BYTE_DEREF
  $A33D  8B 3F                      BYTE_LOADR_imm1        +63
  $A33F  DA                         AND
  $A340  D8 50 A3                   JUMPF_abs              $A350
  $A343  81 A0                      LOADL_near             $A0
  $A345  8F 11                      BYTE_ADD_imm1          +17
  $A347  D3                         BYTE_DEREF
  $A348  8B 3F                      BYTE_LOADR_imm1        +63
  $A34A  DA                         AND
  $A34B  53                         LOADR_qimm   ; inline operand = 3
  $A34C  C0                         CMPEQ
  $A34D  D8 7F A3                   JUMPF_abs              $A37F
 >$A350  87 B0                      PUSH_near              $B0
  $A352  81 B6                      LOADL_near             $B6
  $A354  B0                         DEREF
  $A355  B1                         POPSTORE
  $A356  81 B0                      LOADL_near             $B0
  $A358  B0                         DEREF
  $A359  83 AE                      LOADR_near             $AE
  $A35B  C1                         CMPNE
  $A35C  D8 7E A3                   JUMPF_abs              $A37E
  $A35F  81 AE                      LOADL_near             $AE
  $A361  D8 73 A3                   JUMPF_abs              $A373
  $A364  81 B0                      LOADL_near             $B0
  $A366  B0                         DEREF
  $A367  73                         ADD_qimm   ; inline operand = 3
  $A368  D3                         BYTE_DEREF
  $A369  B3                         PUSHL
  $A36A  81 AE                      LOADL_near             $AE
  $A36C  73                         ADD_qimm   ; inline operand = 3
  $A36D  D3                         BYTE_DEREF
  $A36E  B4                         POPR
  $A36F  C1                         CMPNE
  $A370  D8 7E A3                   JUMPF_abs              $A37E
 >$A373  A4 DA 77                   LOADL_abs              $77DA (status_active)
  $A376  D8 7E A3                   JUMPF_abs              $A37E
  $A379  3C                         PUSH_quick   ; inline operand = 12
  $A37A  E9 5A AD 02                CALL_abs_imm1          $AD5A (draw_officer_status) {bytecode}, $02
 >$A37E  CF                         RETURN
 >$A37F  81 B0                      LOADL_near             $B0
  $A381  B0                         DEREF
  $A382  D7 F3 A3                   JUMPT_abs              $A3F3
  $A385  81 B6                      LOADL_near             $B6
  $A387  B0                         DEREF
  $A388  85 A0                      STORE_near             $A0
  $A38A  81 A0                      LOADL_near             $A0
  $A38C  8F 11                      BYTE_ADD_imm1          +17
  $A38E  D3                         BYTE_DEREF
  $A38F  8B 3F                      BYTE_LOADR_imm1        +63
  $A391  DA                         AND
  $A392  56                         LOADR_qimm   ; inline operand = 6
  $A393  C0                         CMPEQ
  $A394  D7 17 A4                   JUMPT_abs              $A417
  $A397  81 A0                      LOADL_near             $A0
  $A399  8F 11                      BYTE_ADD_imm1          +17
  $A39B  D3                         BYTE_DEREF
  $A39C  8B 3F                      BYTE_LOADR_imm1        +63
  $A39E  DA                         AND
  $A39F  57                         LOADR_qimm   ; inline operand = 7
  $A3A0  C0                         CMPEQ
  $A3A1  D7 17 A4                   JUMPT_abs              $A417
  $A3A4  40                         LOADL_qimm   ; inline operand = 0
  $A3A5  85 A8                      STORE_near             $A8
  $A3A7  81 B6                      LOADL_near             $B6
  $A3A9  77                         ADD_qimm   ; inline operand = 7
  $A3AA  D3                         BYTE_DEREF
  $A3AB  85 AA                      STORE_near             $AA
  $A3AD  43                         LOADL_qimm   ; inline operand = 3
  $A3AE  85 A2                      STORE_near             $A2
 >$A3B0  81 AA                      LOADL_near             $AA
  $A3B2  D3                         BYTE_DEREF
  $A3B3  CD                         SWAP
  $A3B4  81 A8                      LOADL_near             $A8
  $A3B6  BB                         ADD
  $A3B7  85 A8                      STORE_near             $A8
  $A3B9  81 AA                      LOADL_near             $AA
  $A3BB  D0                         INC
  $A3BC  85 AA                      STORE_near             $AA
  $A3BE  81 A2                      LOADL_near             $A2
  $A3C0  D1                         DEC
  $A3C1  85 A2                      STORE_near             $A2
  $A3C3  81 A2                      LOADL_near             $A2
  $A3C5  D7 B0 A3                   JUMPT_abs              $A3B0
  $A3C8  81 A8                      LOADL_near             $A8
  $A3CA  8C C8 00                   LOADR_imm2             $00C8
  $A3CD  C9                         UCMPGE
  $A3CE  D8 D4 A3                   JUMPF_abs              $A3D4
  $A3D1  40                         LOADL_qimm   ; inline operand = 0
  $A3D2  85 A8                      STORE_near             $A8
 >$A3D4  81 B6                      LOADL_near             $B6
  $A3D6  B0                         DEREF
  $A3D7  7D                         ADD_qimm   ; inline operand = 13
  $A3D8  D3                         BYTE_DEREF
  $A3D9  CD                         SWAP
  $A3DA  81 A8                      LOADL_near             $A8
  $A3DC  B5                         MULT
  $A3DD  85 A8                      STORE_near             $A8
  $A3DF  81 A8                      LOADL_near             $A8
  $A3E1  83 A6                      LOADR_near             $A6
  $A3E3  C9                         UCMPGE
  $A3E4  D8 1D A4                   JUMPF_abs              $A41D
  $A3E7  81 B6                      LOADL_near             $B6
  $A3E9  B0                         DEREF
  $A3EA  85 B2                      STORE_near             $B2
  $A3EC  81 A8                      LOADL_near             $A8
  $A3EE  85 A6                      STORE_near             $A6
  $A3F0  D6 1D A4                   JUMP_abs               $A41D
 >$A3F3  81 B6                      LOADL_near             $B6
  $A3F5  B0                         DEREF
  $A3F6  85 A0                      STORE_near             $A0
  $A3F8  81 A0                      LOADL_near             $A0
  $A3FA  8F 11                      BYTE_ADD_imm1          +17
  $A3FC  D3                         BYTE_DEREF
  $A3FD  8B 3F                      BYTE_LOADR_imm1        +63
  $A3FF  DA                         AND
  $A400  56                         LOADR_qimm   ; inline operand = 6
  $A401  C0                         CMPEQ
  $A402  D8 1D A4                   JUMPF_abs              $A41D
  $A405  81 B0                      LOADL_near             $B0
  $A407  B0                         DEREF
  $A408  85 A0                      STORE_near             $A0
  $A40A  81 A0                      LOADL_near             $A0
  $A40C  8F 11                      BYTE_ADD_imm1          +17
  $A40E  D3                         BYTE_DEREF
  $A40F  8B 3F                      BYTE_LOADR_imm1        +63
  $A411  DA                         AND
  $A412  57                         LOADR_qimm   ; inline operand = 7
  $A413  C0                         CMPEQ
  $A414  D8 1D A4                   JUMPF_abs              $A41D
 >$A417  87 B0                      PUSH_near              $B0
  $A419  81 B6                      LOADL_near             $B6
  $A41B  B0                         DEREF
  $A41C  B1                         POPSTORE
 >$A41D  81 A4                      LOADL_near             $A4
  $A41F  D1                         DEC
  $A420  85 A4                      STORE_near             $A4
  $A422  81 B6                      LOADL_near             $B6
  $A424  72                         ADD_qimm   ; inline operand = 2
  $A425  85 B6                      STORE_near             $B6
 >$A427  81 A4                      LOADL_near             $A4
  $A429  D7 33 A3                   JUMPT_abs              $A333
  $A42C  81 B2                      LOADL_near             $B2
  $A42E  D7 35 A4                   JUMPT_abs              $A435
  $A431  81 B8                      LOADL_near             $B8
  $A433  85 B2                      STORE_near             $B2
 >$A435  81 B0                      LOADL_near             $B0
  $A437  B0                         DEREF
  $A438  D7 5D A4                   JUMPT_abs              $A45D
  $A43B  87 B0                      PUSH_near              $B0
  $A43D  81 B2                      LOADL_near             $B2
  $A43F  B1                         POPSTORE
  $A440  81 B2                      LOADL_near             $B2
  $A442  73                         ADD_qimm   ; inline operand = 3
  $A443  D3                         BYTE_DEREF
  $A444  8B 12                      BYTE_LOADR_imm1        +18
  $A446  B5                         MULT
  $A447  8C 16 60                   LOADR_imm2             $6016
  $A44A  BB                         ADD
  $A44B  D3                         BYTE_DEREF
  $A44C  8B 3F                      BYTE_LOADR_imm1        +63
  $A44E  DA                         AND
  $A44F  D7 56 A4                   JUMPT_abs              $A456
  $A452  61                         PUSH_qimm   ; inline operand = 1
  $A453  D6 57 A4                   JUMP_abs               $A457
 >$A456  64                         PUSH_qimm   ; inline operand = 4
 >$A457  87 B2                      PUSH_near              $B2
  $A459  E9 18 D2 04                CALL_abs_imm1          $D218 (set_officer_type) {bytecode}, $04
 >$A45D  81 B0                      LOADL_near             $B0
  $A45F  B0                         DEREF
  $A460  83 AE                      LOADR_near             $AE
  $A462  C1                         CMPNE
  $A463  D8 85 A4                   JUMPF_abs              $A485
  $A466  81 AE                      LOADL_near             $AE
  $A468  D8 7A A4                   JUMPF_abs              $A47A
  $A46B  81 B0                      LOADL_near             $B0
  $A46D  B0                         DEREF
  $A46E  73                         ADD_qimm   ; inline operand = 3
  $A46F  D3                         BYTE_DEREF
  $A470  B3                         PUSHL
  $A471  81 AE                      LOADL_near             $AE
  $A473  73                         ADD_qimm   ; inline operand = 3
  $A474  D3                         BYTE_DEREF
  $A475  B4                         POPR
  $A476  C1                         CMPNE
  $A477  D8 85 A4                   JUMPF_abs              $A485
 >$A47A  A4 DA 77                   LOADL_abs              $77DA (status_active)
  $A47D  D8 85 A4                   JUMPF_abs              $A485
  $A480  3C                         PUSH_quick   ; inline operand = 12
  $A481  E9 5A AD 02                CALL_abs_imm1          $AD5A (draw_officer_status) {bytecode}, $02
 >$A485  CF                         RETURN

; ============================================================
; sub $A486   (frame_off=-8, body @ $A48B)
; ============================================================
  $A48B  A4 BC 79                   LOADL_abs              $79BC (menu_init_flag)
  $A48E  D7 99 A4                   JUMPT_abs              $A499
  $A491  0D                         LOADL_quick   ; inline operand = 13
  $A492  A8 B8 79                   STORE_abs              $79B8 (menu_cursor_col)
  $A495  0E                         LOADL_quick   ; inline operand = 14
  $A496  A8 BA 79                   STORE_abs              $79BA (menu_cursor_row)
 >$A499  0F                         LOADL_quick   ; inline operand = 15
  $A49A  D8 A1 A4                   JUMPF_abs              $A4A1
  $A49D  0F                         LOADL_quick   ; inline operand = 15
  $A49E  D6 A2 A4                   JUMP_abs               $A4A2
 >$A4A1  41                         LOADL_qimm   ; inline operand = 1
 >$A4A2  B3                         PUSHL
  $A4A3  A4 B8 79                   LOADL_abs              $79B8 (menu_cursor_col)
  $A4A6  1D                         LOADR_quick   ; inline operand = 13
  $A4A7  BC                         SUB
  $A4A8  B4                         POPR
  $A4A9  B8                         UDIV
  $A4AA  D0                         INC
  $A4AB  2B                         STORE_quick   ; inline operand = 11
  $A4AC  40                         LOADL_qimm   ; inline operand = 0
  $A4AD  29                         STORE_quick   ; inline operand = 9
  $A4AE  0C                         LOADL_quick   ; inline operand = 12
  $A4AF  83 15                      LOADR_near             $15
  $A4B1  B8                         UDIV
  $A4B2  B3                         PUSHL
  $A4B3  0C                         LOADL_quick   ; inline operand = 12
  $A4B4  83 15                      LOADR_near             $15
  $A4B6  BA                         UMOD
  $A4B7  D8 BE A4                   JUMPF_abs              $A4BE
  $A4BA  41                         LOADL_qimm   ; inline operand = 1
  $A4BB  D6 BF A4                   JUMP_abs               $A4BF
 >$A4BE  40                         LOADL_qimm   ; inline operand = 0
 >$A4BF  B4                         POPR
  $A4C0  BB                         ADD
  $A4C1  28                         STORE_quick   ; inline operand = 8
 >$A4C2  8E E1 00                   PUSH_imm2              $00E1
  $A4C5  60                         PUSH_qimm   ; inline operand = 0
  $A4C6  A4 BA 79                   LOADL_abs              $79BA (menu_cursor_row)
  $A4C9  53                         LOADR_qimm   ; inline operand = 3
  $A4CA  BD                         LSHIFT
  $A4CB  D1                         DEC
  $A4CC  B3                         PUSHL
  $A4CD  A4 B8 79                   LOADL_abs              $79B8 (menu_cursor_col)
  $A4D0  53                         LOADR_qimm   ; inline operand = 3
  $A4D1  BD                         LSHIFT
  $A4D2  B3                         PUSHL
  $A4D3  60                         PUSH_qimm   ; inline operand = 0
  $A4D4  69                         PUSH_qimm   ; inline operand = 9
  $A4D5  E9 3F EE 0C                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0C
  $A4D9  81 13                      LOADL_near             $13
  $A4DB  D8 E3 A4                   JUMPF_abs              $A4E3
  $A4DE  81 13                      LOADL_near             $13
  $A4E0  D6 E4 A4                   JUMP_abs               $A4E4
 >$A4E3  41                         LOADL_qimm   ; inline operand = 1
 >$A4E4  B3                         PUSHL
  $A4E5  A4 BA 79                   LOADL_abs              $79BA (menu_cursor_row)
  $A4E8  1E                         LOADR_quick   ; inline operand = 14
  $A4E9  BC                         SUB
  $A4EA  B4                         POPR
  $A4EB  B8                         UDIV
  $A4EC  B3                         PUSHL
  $A4ED  0F                         LOADL_quick   ; inline operand = 15
  $A4EE  D8 F5 A4                   JUMPF_abs              $A4F5
  $A4F1  0F                         LOADL_quick   ; inline operand = 15
  $A4F2  D6 F6 A4                   JUMP_abs               $A4F6
 >$A4F5  41                         LOADL_qimm   ; inline operand = 1
 >$A4F6  B3                         PUSHL
  $A4F7  A4 B8 79                   LOADL_abs              $79B8 (menu_cursor_col)
  $A4FA  1D                         LOADR_quick   ; inline operand = 13
  $A4FB  BC                         SUB
  $A4FC  B4                         POPR
  $A4FD  B8                         UDIV
  $A4FE  83 15                      LOADR_near             $15
  $A500  B5                         MULT
  $A501  B4                         POPR
  $A502  BB                         ADD
  $A503  D0                         INC
  $A504  2A                         STORE_quick   ; inline operand = 10
  $A505  63                         PUSH_qimm   ; inline operand = 3
  $A506  E9 37 D6 02                CALL_abs_imm1          $D637 (wait_frames) {bytecode}, $02
  $A50A  39                         PUSH_quick   ; inline operand = 9
  $A50B  6A                         PUSH_qimm   ; inline operand = 10
  $A50C  E9 0D CC 04                CALL_abs_imm1          $CC0D (read_input_repeat) {bytecode}, $04
  $A510  29                         STORE_quick   ; inline operand = 9
  $A511  D9 07 00 00 00 32 A5 01 00 3F A5 02 ... SWITCH_noncontig       count=7   ; .table 7 (key,target) + default (noncontiguous); SWITCH 0=>$A532 1=>$A53F 2=>$A53C 16=>$A54D 32=>$A585 64=>$A5B7 128=>$A5D0 default=>$A4C2
 >$A532  40                         LOADL_qimm   ; inline operand = 0
  $A533  A8 D0 79                   STORE_abs              $79D0 (input_repeat_active)
  $A536  A8 CE 79                   STORE_abs              $79CE (input_repeat_mode)
  $A539  D6 C2 A4                   JUMP_abs               $A4C2
 >$A53C  89 FF                      BYTE_LOADL_imm1        -1
  $A53E  2A                         STORE_quick   ; inline operand = 10
 >$A53F  60                         PUSH_qimm   ; inline operand = 0
  $A540  60                         PUSH_qimm   ; inline operand = 0
  $A541  8E F8 00                   PUSH_imm2              $00F8
  $A544  60                         PUSH_qimm   ; inline operand = 0
  $A545  60                         PUSH_qimm   ; inline operand = 0
  $A546  69                         PUSH_qimm   ; inline operand = 9
  $A547  E9 3F EE 0C                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0C
  $A54B  0A                         LOADL_quick   ; inline operand = 10
  $A54C  CF                         RETURN
 >$A54D  41                         LOADL_qimm   ; inline operand = 1
  $A54E  A8 CE 79                   STORE_abs              $79CE (input_repeat_mode)
  $A551  A4 BA 79                   LOADL_abs              $79BA (menu_cursor_row)
  $A554  1E                         LOADR_quick   ; inline operand = 14
  $A555  C8                         UCMPGT
  $A556  D8 74 A5                   JUMPF_abs              $A574
  $A559  81 13                      LOADL_near             $13
  $A55B  CD                         SWAP
  $A55C  A4 BA 79                   LOADL_abs              $79BA (menu_cursor_row)
  $A55F  BC                         SUB
 >$A560  A8 BA 79                   STORE_abs              $79BA (menu_cursor_row)
  $A563  D6 C2 A4                   JUMP_abs               $A4C2
 >$A566  0C                         LOADL_quick   ; inline operand = 12
  $A567  83 15                      LOADR_near             $15
  $A569  BA                         UMOD
  $A56A  D8 7A A5                   JUMPF_abs              $A57A
 >$A56D  0C                         LOADL_quick   ; inline operand = 12
  $A56E  83 15                      LOADR_near             $15
  $A570  BA                         UMOD
  $A571  D6 7C A5                   JUMP_abs               $A57C
 >$A574  0B                         LOADL_quick   ; inline operand = 11
  $A575  18                         LOADR_quick   ; inline operand = 8
  $A576  C0                         CMPEQ
  $A577  D7 66 A5                   JUMPT_abs              $A566
 >$A57A  81 15                      LOADL_near             $15
 >$A57C  D1                         DEC
  $A57D  83 13                      LOADR_near             $13
  $A57F  B5                         MULT
  $A580  1E                         LOADR_quick   ; inline operand = 14
 >$A581  BB                         ADD
  $A582  D6 60 A5                   JUMP_abs               $A560
 >$A585  41                         LOADL_qimm   ; inline operand = 1
  $A586  A8 CE 79                   STORE_abs              $79CE (input_repeat_mode)
  $A589  81 13                      LOADL_near             $13
  $A58B  D8 93 A5                   JUMPF_abs              $A593
  $A58E  81 13                      LOADL_near             $13
  $A590  D6 94 A5                   JUMP_abs               $A594
 >$A593  41                         LOADL_qimm   ; inline operand = 1
 >$A594  B3                         PUSHL
  $A595  A4 BA 79                   LOADL_abs              $79BA (menu_cursor_row)
  $A598  1E                         LOADR_quick   ; inline operand = 14
  $A599  BC                         SUB
  $A59A  B4                         POPR
  $A59B  B8                         UDIV
  $A59C  D0                         INC
  $A59D  83 15                      LOADR_near             $15
  $A59F  C6                         UCMPLT
  $A5A0  D8 B3 A5                   JUMPF_abs              $A5B3
  $A5A3  0A                         LOADL_quick   ; inline operand = 10
  $A5A4  D0                         INC
  $A5A5  1C                         LOADR_quick   ; inline operand = 12
  $A5A6  C7                         UCMPLE
  $A5A7  D8 B3 A5                   JUMPF_abs              $A5B3
  $A5AA  81 13                      LOADL_near             $13
  $A5AC  CD                         SWAP
  $A5AD  A4 BA 79                   LOADL_abs              $79BA (menu_cursor_row)
  $A5B0  D6 81 A5                   JUMP_abs               $A581
 >$A5B3  0E                         LOADL_quick   ; inline operand = 14
  $A5B4  D6 60 A5                   JUMP_abs               $A560
 >$A5B7  41                         LOADL_qimm   ; inline operand = 1
  $A5B8  A8 CE 79                   STORE_abs              $79CE (input_repeat_mode)
  $A5BB  0B                         LOADL_quick   ; inline operand = 11
  $A5BC  51                         LOADR_qimm   ; inline operand = 1
  $A5BD  C8                         UCMPGT
  $A5BE  D8 C2 A4                   JUMPF_abs              $A4C2
  $A5C1  0B                         LOADL_quick   ; inline operand = 11
  $A5C2  D1                         DEC
  $A5C3  2B                         STORE_quick   ; inline operand = 11
  $A5C4  0F                         LOADL_quick   ; inline operand = 15
  $A5C5  CD                         SWAP
  $A5C6  A4 B8 79                   LOADL_abs              $79B8 (menu_cursor_col)
  $A5C9  BC                         SUB
  $A5CA  A8 B8 79                   STORE_abs              $79B8 (menu_cursor_col)
  $A5CD  D6 C2 A4                   JUMP_abs               $A4C2
 >$A5D0  41                         LOADL_qimm   ; inline operand = 1
  $A5D1  A8 CE 79                   STORE_abs              $79CE (input_repeat_mode)
  $A5D4  0B                         LOADL_quick   ; inline operand = 11
  $A5D5  18                         LOADR_quick   ; inline operand = 8
  $A5D6  C6                         UCMPLT
  $A5D7  D8 C2 A4                   JUMPF_abs              $A4C2
  $A5DA  0B                         LOADL_quick   ; inline operand = 11
  $A5DB  D0                         INC
  $A5DC  2B                         STORE_quick   ; inline operand = 11
  $A5DD  0F                         LOADL_quick   ; inline operand = 15
  $A5DE  CD                         SWAP
  $A5DF  A4 B8 79                   LOADL_abs              $79B8 (menu_cursor_col)
  $A5E2  BB                         ADD
  $A5E3  A8 B8 79                   STORE_abs              $79B8 (menu_cursor_col)
  $A5E6  0A                         LOADL_quick   ; inline operand = 10
  $A5E7  83 15                      LOADR_near             $15
  $A5E9  BB                         ADD
  $A5EA  1C                         LOADR_quick   ; inline operand = 12
  $A5EB  C7                         UCMPLE
  $A5EC  D7 C2 A4                   JUMPT_abs              $A4C2
  $A5EF  D6 6D A5                   JUMP_abs               $A56D

; ============================================================
; sub $A5F2   (frame_off=-10, body @ $A5F7)
; ============================================================
  $A5F7  60                         PUSH_qimm   ; inline operand = 0
  $A5F8  60                         PUSH_qimm   ; inline operand = 0
  $A5F9  6A                         PUSH_qimm   ; inline operand = 10
  $A5FA  69                         PUSH_qimm   ; inline operand = 9
  $A5FB  6A                         PUSH_qimm   ; inline operand = 10
  $A5FC  62                         PUSH_qimm   ; inline operand = 2
  $A5FD  67                         PUSH_qimm   ; inline operand = 7
  $A5FE  E9 3F EE 0E                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0E
  $A602  40                         LOADL_qimm   ; inline operand = 0
  $A603  27                         STORE_quick   ; inline operand = 7
  $A604  2B                         STORE_quick   ; inline operand = 11
  $A605  D6 2A A6                   JUMP_abs               $A62A
 >$A608  0B                         LOADL_quick   ; inline operand = 11
  $A609  7A                         ADD_qimm   ; inline operand = 10
  $A60A  B3                         PUSHL
  $A60B  63                         PUSH_qimm   ; inline operand = 3
  $A60C  E9 3A C4 04                CALL_abs_imm1          $C43A (set_cursor_xy) {bytecode}, $04
  $A610  0B                         LOADL_quick   ; inline operand = 11
  $A611  D2                         LSHIFT1
  $A612  B3                         PUSHL
  $A613  0C                         LOADL_quick   ; inline operand = 12
  $A614  D2                         LSHIFT1
  $A615  8C 18 BD                   LOADR_imm2             $BD18
  $A618  BB                         ADD
  $A619  B0                         DEREF
  $A61A  B4                         POPR
  $A61B  BB                         ADD
  $A61C  B0                         DEREF
  $A61D  B3                         PUSHL
  $A61E  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
  $A622  0B                         LOADL_quick   ; inline operand = 11
  $A623  D0                         INC
  $A624  2B                         STORE_quick   ; inline operand = 11
  $A625  D1                         DEC
  $A626  07                         LOADL_quick   ; inline operand = 7
  $A627  D0                         INC
  $A628  27                         STORE_quick   ; inline operand = 7
  $A629  D1                         DEC
 >$A62A  4A                         LOADL_qimm   ; inline operand = 10
  $A62B  1E                         LOADR_quick   ; inline operand = 14
  $A62C  B6                         SDIV
  $A62D  B3                         PUSHL
  $A62E  0B                         LOADL_quick   ; inline operand = 11
  $A62F  B4                         POPR
  $A630  C6                         UCMPLT
  $A631  D8 3A A6                   JUMPF_abs              $A63A
  $A634  0B                         LOADL_quick   ; inline operand = 11
  $A635  1D                         LOADR_quick   ; inline operand = 13
  $A636  C6                         UCMPLT
  $A637  D7 08 A6                   JUMPT_abs              $A608
 >$A63A  4A                         LOADL_qimm   ; inline operand = 10
  $A63B  2B                         STORE_quick   ; inline operand = 11
  $A63C  40                         LOADL_qimm   ; inline operand = 0
  $A63D  2A                         STORE_quick   ; inline operand = 10
  $A63E  40                         LOADL_qimm   ; inline operand = 0
  $A63F  28                         STORE_quick   ; inline operand = 8
 >$A640  8E E1 00                   PUSH_imm2              $00E1
  $A643  60                         PUSH_qimm   ; inline operand = 0
  $A644  0B                         LOADL_quick   ; inline operand = 11
  $A645  53                         LOADR_qimm   ; inline operand = 3
  $A646  BD                         LSHIFT
  $A647  D1                         DEC
  $A648  B3                         PUSHL
  $A649  8D 10                      BYTE_PUSH_imm1         +16
  $A64B  60                         PUSH_qimm   ; inline operand = 0
  $A64C  69                         PUSH_qimm   ; inline operand = 9
  $A64D  E9 3F EE 0C                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0C
  $A651  0B                         LOADL_quick   ; inline operand = 11
  $A652  8F F6                      BYTE_ADD_imm1          -10
  $A654  1E                         LOADR_quick   ; inline operand = 14
  $A655  B8                         UDIV
  $A656  1A                         LOADR_quick   ; inline operand = 10
  $A657  BB                         ADD
  $A658  D0                         INC
  $A659  29                         STORE_quick   ; inline operand = 9
  $A65A  63                         PUSH_qimm   ; inline operand = 3
  $A65B  E9 37 D6 02                CALL_abs_imm1          $D637 (wait_frames) {bytecode}, $02
  $A65F  38                         PUSH_quick   ; inline operand = 8
  $A660  6A                         PUSH_qimm   ; inline operand = 10
  $A661  E9 0D CC 04                CALL_abs_imm1          $CC0D (read_input_repeat) {bytecode}, $04
  $A665  28                         STORE_quick   ; inline operand = 8
  $A666  D9 07 00 00 00 87 A6 01 00 98 A6 02 ... SWITCH_noncontig       count=7   ; .table 7 (key,target) + default (noncontiguous); SWITCH 0=>$A687 1=>$A698 2=>$A691 16=>$A6A6 32=>$A6C0 64=>$A6D8 128=>$A6D8 default=>$A640
 >$A687  40                         LOADL_qimm   ; inline operand = 0
  $A688  A8 D0 79                   STORE_abs              $79D0 (input_repeat_active)
  $A68B  A8 CE 79                   STORE_abs              $79CE (input_repeat_mode)
  $A68E  D6 40 A6                   JUMP_abs               $A640
 >$A691  0F                         LOADL_quick   ; inline operand = 15
  $A692  D8 40 A6                   JUMPF_abs              $A640
  $A695  89 FF                      BYTE_LOADL_imm1        -1
  $A697  29                         STORE_quick   ; inline operand = 9
 >$A698  60                         PUSH_qimm   ; inline operand = 0
  $A699  60                         PUSH_qimm   ; inline operand = 0
  $A69A  8E F8 00                   PUSH_imm2              $00F8
  $A69D  60                         PUSH_qimm   ; inline operand = 0
  $A69E  60                         PUSH_qimm   ; inline operand = 0
  $A69F  69                         PUSH_qimm   ; inline operand = 9
  $A6A0  E9 3F EE 0C                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0C
  $A6A4  09                         LOADL_quick   ; inline operand = 9
  $A6A5  CF                         RETURN
 >$A6A6  41                         LOADL_qimm   ; inline operand = 1
  $A6A7  A8 CE 79                   STORE_abs              $79CE (input_repeat_mode)
  $A6AA  0B                         LOADL_quick   ; inline operand = 11
  $A6AB  5A                         LOADR_qimm   ; inline operand = 10
  $A6AC  C8                         UCMPGT
  $A6AD  D8 B8 A6                   JUMPF_abs              $A6B8
  $A6B0  0E                         LOADL_quick   ; inline operand = 14
  $A6B1  CD                         SWAP
  $A6B2  0B                         LOADL_quick   ; inline operand = 11
  $A6B3  BC                         SUB
 >$A6B4  2B                         STORE_quick   ; inline operand = 11
  $A6B5  D6 40 A6                   JUMP_abs               $A640
 >$A6B8  07                         LOADL_quick   ; inline operand = 7
  $A6B9  D1                         DEC
  $A6BA  1E                         LOADR_quick   ; inline operand = 14
  $A6BB  B5                         MULT
  $A6BC  7A                         ADD_qimm   ; inline operand = 10
  $A6BD  D6 B4 A6                   JUMP_abs               $A6B4
 >$A6C0  41                         LOADL_qimm   ; inline operand = 1
  $A6C1  A8 CE 79                   STORE_abs              $79CE (input_repeat_mode)
  $A6C4  0B                         LOADL_quick   ; inline operand = 11
  $A6C5  8B 13                      BYTE_LOADR_imm1        +19
  $A6C7  C6                         UCMPLT
  $A6C8  D8 3B A7                   JUMPF_abs              $A73B
  $A6CB  09                         LOADL_quick   ; inline operand = 9
  $A6CC  1D                         LOADR_quick   ; inline operand = 13
  $A6CD  C6                         UCMPLT
  $A6CE  D8 3B A7                   JUMPF_abs              $A73B
  $A6D1  0E                         LOADL_quick   ; inline operand = 14
  $A6D2  CD                         SWAP
  $A6D3  0B                         LOADL_quick   ; inline operand = 11
  $A6D4  BB                         ADD
  $A6D5  D6 B4 A6                   JUMP_abs               $A6B4
 >$A6D8  41                         LOADL_qimm   ; inline operand = 1
  $A6D9  A8 CE 79                   STORE_abs              $79CE (input_repeat_mode)
  $A6DC  4A                         LOADL_qimm   ; inline operand = 10
  $A6DD  1E                         LOADR_quick   ; inline operand = 14
  $A6DE  B6                         SDIV
  $A6DF  B3                         PUSHL
  $A6E0  0D                         LOADL_quick   ; inline operand = 13
  $A6E1  B4                         POPR
  $A6E2  C8                         UCMPGT
  $A6E3  D8 40 A6                   JUMPF_abs              $A640
  $A6E6  60                         PUSH_qimm   ; inline operand = 0
  $A6E7  60                         PUSH_qimm   ; inline operand = 0
  $A6E8  8E F8 00                   PUSH_imm2              $00F8
  $A6EB  60                         PUSH_qimm   ; inline operand = 0
  $A6EC  60                         PUSH_qimm   ; inline operand = 0
  $A6ED  69                         PUSH_qimm   ; inline operand = 9
  $A6EE  E9 3F EE 0C                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0C
  $A6F2  60                         PUSH_qimm   ; inline operand = 0
  $A6F3  60                         PUSH_qimm   ; inline operand = 0
  $A6F4  6A                         PUSH_qimm   ; inline operand = 10
  $A6F5  69                         PUSH_qimm   ; inline operand = 9
  $A6F6  6A                         PUSH_qimm   ; inline operand = 10
  $A6F7  62                         PUSH_qimm   ; inline operand = 2
  $A6F8  67                         PUSH_qimm   ; inline operand = 7
  $A6F9  E9 3F EE 0E                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0E
  $A6FD  0A                         LOADL_quick   ; inline operand = 10
  $A6FE  D8 05 A7                   JUMPF_abs              $A705
  $A701  40                         LOADL_qimm   ; inline operand = 0
  $A702  D6 08 A7                   JUMP_abs               $A708
 >$A705  4A                         LOADL_qimm   ; inline operand = 10
  $A706  1E                         LOADR_quick   ; inline operand = 14
  $A707  B6                         SDIV
 >$A708  2A                         STORE_quick   ; inline operand = 10
  $A709  40                         LOADL_qimm   ; inline operand = 0
  $A70A  27                         STORE_quick   ; inline operand = 7
  $A70B  0A                         LOADL_quick   ; inline operand = 10
  $A70C  D8 3F A7                   JUMPF_abs              $A73F
  $A70F  0A                         LOADL_quick   ; inline operand = 10
  $A710  D6 34 A7                   JUMP_abs               $A734
 >$A713  0B                         LOADL_quick   ; inline operand = 11
  $A714  1A                         LOADR_quick   ; inline operand = 10
  $A715  BC                         SUB
  $A716  7A                         ADD_qimm   ; inline operand = 10
  $A717  B3                         PUSHL
  $A718  63                         PUSH_qimm   ; inline operand = 3
  $A719  E9 3A C4 04                CALL_abs_imm1          $C43A (set_cursor_xy) {bytecode}, $04
  $A71D  0B                         LOADL_quick   ; inline operand = 11
  $A71E  D2                         LSHIFT1
  $A71F  B3                         PUSHL
  $A720  0C                         LOADL_quick   ; inline operand = 12
  $A721  D2                         LSHIFT1
  $A722  8C 18 BD                   LOADR_imm2             $BD18
  $A725  BB                         ADD
  $A726  B0                         DEREF
  $A727  B4                         POPR
  $A728  BB                         ADD
  $A729  B0                         DEREF
  $A72A  B3                         PUSHL
  $A72B  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
  $A72F  07                         LOADL_quick   ; inline operand = 7
  $A730  D0                         INC
  $A731  27                         STORE_quick   ; inline operand = 7
  $A732  0B                         LOADL_quick   ; inline operand = 11
  $A733  D0                         INC
 >$A734  2B                         STORE_quick   ; inline operand = 11
  $A735  0B                         LOADL_quick   ; inline operand = 11
  $A736  1D                         LOADR_quick   ; inline operand = 13
  $A737  C6                         UCMPLT
  $A738  D7 13 A7                   JUMPT_abs              $A713
 >$A73B  4A                         LOADL_qimm   ; inline operand = 10
  $A73C  D6 B4 A6                   JUMP_abs               $A6B4
 >$A73F  40                         LOADL_qimm   ; inline operand = 0
  $A740  D6 62 A7                   JUMP_abs               $A762
 >$A743  0B                         LOADL_quick   ; inline operand = 11
  $A744  7A                         ADD_qimm   ; inline operand = 10
  $A745  B3                         PUSHL
  $A746  63                         PUSH_qimm   ; inline operand = 3
  $A747  E9 3A C4 04                CALL_abs_imm1          $C43A (set_cursor_xy) {bytecode}, $04
  $A74B  0B                         LOADL_quick   ; inline operand = 11
  $A74C  D2                         LSHIFT1
  $A74D  B3                         PUSHL
  $A74E  0C                         LOADL_quick   ; inline operand = 12
  $A74F  D2                         LSHIFT1
  $A750  8C 18 BD                   LOADR_imm2             $BD18
  $A753  BB                         ADD
  $A754  B0                         DEREF
  $A755  B4                         POPR
  $A756  BB                         ADD
  $A757  B0                         DEREF
  $A758  B3                         PUSHL
  $A759  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
  $A75D  07                         LOADL_quick   ; inline operand = 7
  $A75E  D0                         INC
  $A75F  27                         STORE_quick   ; inline operand = 7
  $A760  0B                         LOADL_quick   ; inline operand = 11
  $A761  D0                         INC
 >$A762  2B                         STORE_quick   ; inline operand = 11
  $A763  4A                         LOADL_qimm   ; inline operand = 10
  $A764  1E                         LOADR_quick   ; inline operand = 14
  $A765  B6                         SDIV
  $A766  B3                         PUSHL
  $A767  0B                         LOADL_quick   ; inline operand = 11
  $A768  B4                         POPR
  $A769  C6                         UCMPLT
  $A76A  D8 3B A7                   JUMPF_abs              $A73B
  $A76D  0B                         LOADL_quick   ; inline operand = 11
  $A76E  1D                         LOADR_quick   ; inline operand = 13
  $A76F  C6                         UCMPLT
  $A770  D7 43 A7                   JUMPT_abs              $A743
  $A773  D6 3B A7                   JUMP_abs               $A73B

; ============================================================
; sub $A776   (frame_off=+0, body @ $A77B)
; ============================================================
  $A77B  CF                         RETURN

; ============================================================
; sub $A77C   (frame_off=-4, body @ $A781)
; ============================================================
  $A781  A4 60 7A                   LOADL_abs              $7A60 (sprite_vram_ptr)
  $A784  2B                         STORE_quick   ; inline operand = 11
  $A785  A4 60 7A                   LOADL_abs              $7A60 (sprite_vram_ptr)
  $A788  1C                         LOADR_quick   ; inline operand = 12
  $A789  BB                         ADD
  $A78A  2A                         STORE_quick   ; inline operand = 10
  $A78B  0A                         LOADL_quick   ; inline operand = 10
  $A78C  8C 00 C0                   LOADR_imm2             $C000
  $A78F  C9                         UCMPGE
  $A790  D8 95 A7                   JUMPF_abs              $A795
  $A793  40                         LOADL_qimm   ; inline operand = 0
  $A794  CF                         RETURN
 >$A795  0A                         LOADL_quick   ; inline operand = 10
  $A796  A8 60 7A                   STORE_abs              $7A60 (sprite_vram_ptr)
  $A799  0B                         LOADL_quick   ; inline operand = 11
  $A79A  CF                         RETURN

; ============================================================
; sub $A79B   (frame_off=+0, body @ $A7A0)
; ============================================================
  $A7A0  0C                         LOADL_quick   ; inline operand = 12
  $A7A1  A8 60 7A                   STORE_abs              $7A60 (sprite_vram_ptr)
  $A7A4  CF                         RETURN

; ============================================================
; sub $A7A5   (frame_off=-4, body @ $A7AA)
; ============================================================
  $A7AA  8A 44 7A                   LOADL_imm2             $7A44 (sprite_state)
  $A7AD  2A                         STORE_quick   ; inline operand = 10
  $A7AE  A0 0B 00                   BYTE_LOADL_far         $000B
  $A7B1  D2                         LSHIFT1
  $A7B2  8C 38 BD                   LOADR_imm2             $BD38
  $A7B5  BB                         ADD
  $A7B6  D3                         BYTE_DEREF
  $A7B7  A2 FF FF                   BYTE_STORE_far         $FFFF
  $A7BA  A0 0B 00                   BYTE_LOADL_far         $000B
  $A7BD  D2                         LSHIFT1
  $A7BE  8C 39 BD                   LOADR_imm2             $BD39
  $A7C1  BB                         ADD
  $A7C2  D3                         BYTE_DEREF
  $A7C3  A2 FE FF                   BYTE_STORE_far         $FFFE
  $A7C6  3A                         PUSH_quick   ; inline operand = 10
  $A7C7  A0 0D 00                   BYTE_LOADL_far         $000D
  $A7CA  D4                         BYTE_POPSTORE
  $A7CB  0A                         LOADL_quick   ; inline operand = 10
  $A7CC  D0                         INC
  $A7CD  B3                         PUSHL
  $A7CE  A0 0F 00                   BYTE_LOADL_far         $000F
  $A7D1  D4                         BYTE_POPSTORE
  $A7D2  0A                         LOADL_quick   ; inline operand = 10
  $A7D3  76                         ADD_qimm   ; inline operand = 6
  $A7D4  B3                         PUSHL
  $A7D5  A0 0B 00                   BYTE_LOADL_far         $000B
  $A7D8  D4                         BYTE_POPSTORE
  $A7D9  0F                         LOADL_quick   ; inline operand = 15
  $A7DA  D8 F8 A7                   JUMPF_abs              $A7F8
  $A7DD  0A                         LOADL_quick   ; inline operand = 10
  $A7DE  72                         ADD_qimm   ; inline operand = 2
  $A7DF  B3                         PUSHL
  $A7E0  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $A7E3  B3                         PUSHL
  $A7E4  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A7E7  B4                         POPR
  $A7E8  B5                         MULT
  $A7E9  B3                         PUSHL
  $A7EA  E9 7C A7 02                CALL_abs_imm1          $A77C (alloc_sprite_vram) {bytecode}, $02
  $A7EE  B1                         POPSTORE
  $A7EF  D7 FD A7                   JUMPT_abs              $A7FD
  $A7F2  AC 76 A7                   CALL_abs               $A776 (sprite_oom) {bytecode}
  $A7F5  D6 FD A7                   JUMP_abs               $A7FD
 >$A7F8  0A                         LOADL_quick   ; inline operand = 10
  $A7F9  72                         ADD_qimm   ; inline operand = 2
  $A7FA  B3                         PUSHL
  $A7FB  40                         LOADL_qimm   ; inline operand = 0
  $A7FC  B1                         POPSTORE
 >$A7FD  81 13                      LOADL_near             $13
  $A7FF  D8 1D A8                   JUMPF_abs              $A81D
  $A802  0A                         LOADL_quick   ; inline operand = 10
  $A803  74                         ADD_qimm   ; inline operand = 4
  $A804  B3                         PUSHL
  $A805  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $A808  B3                         PUSHL
  $A809  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A80C  B4                         POPR
  $A80D  B5                         MULT
  $A80E  B3                         PUSHL
  $A80F  E9 7C A7 02                CALL_abs_imm1          $A77C (alloc_sprite_vram) {bytecode}, $02
  $A813  B1                         POPSTORE
  $A814  D7 22 A8                   JUMPT_abs              $A822
  $A817  AC 76 A7                   CALL_abs               $A776 (sprite_oom) {bytecode}
  $A81A  D6 22 A8                   JUMP_abs               $A822
 >$A81D  0A                         LOADL_quick   ; inline operand = 10
  $A81E  74                         ADD_qimm   ; inline operand = 4
  $A81F  B3                         PUSHL
  $A820  40                         LOADL_qimm   ; inline operand = 0
  $A821  B1                         POPSTORE
 >$A822  61                         PUSH_qimm   ; inline operand = 1
  $A823  0A                         LOADL_quick   ; inline operand = 10
  $A824  74                         ADD_qimm   ; inline operand = 4
  $A825  B0                         DEREF
  $A826  B3                         PUSHL
  $A827  0A                         LOADL_quick   ; inline operand = 10
  $A828  72                         ADD_qimm   ; inline operand = 2
  $A829  B0                         DEREF
  $A82A  B3                         PUSHL
  $A82B  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $A82E  B3                         PUSHL
  $A82F  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A832  B3                         PUSHL
  $A833  A0 0F 00                   BYTE_LOADL_far         $000F
  $A836  B3                         PUSHL
  $A837  A0 0D 00                   BYTE_LOADL_far         $000D
  $A83A  B3                         PUSHL
  $A83B  8D 18                      BYTE_PUSH_imm1         +24
  $A83D  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $A841  CF                         RETURN

; ============================================================
; sub $A842   (frame_off=-14, body @ $A847)
; ============================================================
  $A847  8A 44 7A                   LOADL_imm2             $7A44 (sprite_state)
  $A84A  2B                         STORE_quick   ; inline operand = 11
  $A84B  0B                         LOADL_quick   ; inline operand = 11
  $A84C  D3                         BYTE_DEREF
  $A84D  A2 FD FF                   BYTE_STORE_far         $FFFD
  $A850  0B                         LOADL_quick   ; inline operand = 11
  $A851  D0                         INC
  $A852  D3                         BYTE_DEREF
  $A853  A2 FC FF                   BYTE_STORE_far         $FFFC
  $A856  0B                         LOADL_quick   ; inline operand = 11
  $A857  76                         ADD_qimm   ; inline operand = 6
  $A858  D3                         BYTE_DEREF
  $A859  D2                         LSHIFT1
  $A85A  8C 38 BD                   LOADR_imm2             $BD38
  $A85D  BB                         ADD
  $A85E  D3                         BYTE_DEREF
  $A85F  A2 FB FF                   BYTE_STORE_far         $FFFB
  $A862  0B                         LOADL_quick   ; inline operand = 11
  $A863  76                         ADD_qimm   ; inline operand = 6
  $A864  D3                         BYTE_DEREF
  $A865  D2                         LSHIFT1
  $A866  8C 39 BD                   LOADR_imm2             $BD39
  $A869  BB                         ADD
  $A86A  D3                         BYTE_DEREF
  $A86B  A2 FA FF                   BYTE_STORE_far         $FFFA
  $A86E  0B                         LOADL_quick   ; inline operand = 11
  $A86F  72                         ADD_qimm   ; inline operand = 2
  $A870  B0                         DEREF
  $A871  28                         STORE_quick   ; inline operand = 8
  $A872  0B                         LOADL_quick   ; inline operand = 11
  $A873  74                         ADD_qimm   ; inline operand = 4
  $A874  B0                         DEREF
  $A875  27                         STORE_quick   ; inline operand = 7
  $A876  A0 FA FF                   BYTE_LOADL_far         $FFFA
  $A879  D6 B0 A8                   JUMP_abs               $A8B0
 >$A87C  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $A87F  16                         LOADR_quick   ; inline operand = 6
  $A880  B5                         MULT
  $A881  25                         STORE_quick   ; inline operand = 5
  $A882  61                         PUSH_qimm   ; inline operand = 1
  $A883  07                         LOADL_quick   ; inline operand = 7
  $A884  D8 8D A8                   JUMPF_abs              $A88D
  $A887  07                         LOADL_quick   ; inline operand = 7
  $A888  15                         LOADR_quick   ; inline operand = 5
  $A889  BB                         ADD
  $A88A  D6 8E A8                   JUMP_abs               $A88E
 >$A88D  40                         LOADL_qimm   ; inline operand = 0
 >$A88E  B3                         PUSHL
  $A88F  08                         LOADL_quick   ; inline operand = 8
  $A890  D8 99 A8                   JUMPF_abs              $A899
  $A893  08                         LOADL_quick   ; inline operand = 8
  $A894  15                         LOADR_quick   ; inline operand = 5
  $A895  BB                         ADD
  $A896  D6 9A A8                   JUMP_abs               $A89A
 >$A899  40                         LOADL_qimm   ; inline operand = 0
 >$A89A  B3                         PUSHL
  $A89B  61                         PUSH_qimm   ; inline operand = 1
  $A89C  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $A89F  B3                         PUSHL
  $A8A0  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $A8A3  16                         LOADR_quick   ; inline operand = 6
  $A8A4  BB                         ADD
  $A8A5  B3                         PUSHL
  $A8A6  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $A8A9  B3                         PUSHL
  $A8AA  68                         PUSH_qimm   ; inline operand = 8
  $A8AB  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $A8AF  06                         LOADL_quick   ; inline operand = 6
 >$A8B0  D1                         DEC
  $A8B1  26                         STORE_quick   ; inline operand = 6
  $A8B2  06                         LOADL_quick   ; inline operand = 6
  $A8B3  50                         LOADR_qimm   ; inline operand = 0
  $A8B4  C5                         SCMPGE
  $A8B5  D7 7C A8                   JUMPT_abs              $A87C
  $A8B8  07                         LOADL_quick   ; inline operand = 7
  $A8B9  D8 C1 A8                   JUMPF_abs              $A8C1
  $A8BC  37                         PUSH_quick   ; inline operand = 7
  $A8BD  E9 9B A7 02                CALL_abs_imm1          $A79B (set_sprite_vram_ptr) {bytecode}, $02
 >$A8C1  08                         LOADL_quick   ; inline operand = 8
  $A8C2  D8 CA A8                   JUMPF_abs              $A8CA
  $A8C5  38                         PUSH_quick   ; inline operand = 8
  $A8C6  E9 9B A7 02                CALL_abs_imm1          $A79B (set_sprite_vram_ptr) {bytecode}, $02
 >$A8CA  CF                         RETURN

; ============================================================
; sub $A8CB   (frame_off=+0, body @ $A8D0)
; ============================================================
  $A8D0  0C                         LOADL_quick   ; inline operand = 12
  $A8D1  1D                         LOADR_quick   ; inline operand = 13
  $A8D2  C0                         CMPEQ
  $A8D3  D8 D8 A8                   JUMPF_abs              $A8D8
  $A8D6  40                         LOADL_qimm   ; inline operand = 0
  $A8D7  CF                         RETURN
 >$A8D8  0D                         LOADL_quick   ; inline operand = 13
  $A8D9  8F 16                      BYTE_ADD_imm1          +22
  $A8DB  B0                         DEREF
  $A8DC  D7 E1 A8                   JUMPT_abs              $A8E1
  $A8DF  40                         LOADL_qimm   ; inline operand = 0
  $A8E0  CF                         RETURN
 >$A8E1  3D                         PUSH_quick   ; inline operand = 13
  $A8E2  3C                         PUSH_quick   ; inline operand = 12
  $A8E3  E9 53 D0 04                CALL_abs_imm1          $D053 (officers_same_sub3) {bytecode}, $04
  $A8E7  D8 EC A8                   JUMPF_abs              $A8EC
  $A8EA  41                         LOADL_qimm   ; inline operand = 1
  $A8EB  CF                         RETURN
 >$A8EC  40                         LOADL_qimm   ; inline operand = 0
  $A8ED  CF                         RETURN

; ============================================================
; sub $A8EE   (frame_off=-23, body @ $A8F3)
; ============================================================
  $A8F3  A4 DA 77                   LOADL_abs              $77DA (status_active)
  $A8F6  D7 88 A9                   JUMPT_abs              $A988
  $A8F9  8E C0 03                   PUSH_imm2              $03C0
  $A8FC  E9 7C A7 02                CALL_abs_imm1          $A77C (alloc_sprite_vram) {bytecode}, $02
  $A900  A8 42 7A                   STORE_abs              $7A42 (saved_sprite_handle)
  $A903  8D 20                      BYTE_PUSH_imm1         +32
  $A905  E9 7C A7 02                CALL_abs_imm1          $A77C (alloc_sprite_vram) {bytecode}, $02
  $A909  A8 62 7A                   STORE_abs              $7A62 (saved_palette_handle)
  $A90C  61                         PUSH_qimm   ; inline operand = 1
  $A90D  AA 42 7A                   PUSH_abs               $7A42 (saved_sprite_handle)
  $A910  60                         PUSH_qimm   ; inline operand = 0
  $A911  8D 1E                      BYTE_PUSH_imm1         +30
  $A913  8D 20                      BYTE_PUSH_imm1         +32
  $A915  60                         PUSH_qimm   ; inline operand = 0
  $A916  60                         PUSH_qimm   ; inline operand = 0
  $A917  8D 18                      BYTE_PUSH_imm1         +24
  $A919  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $A91D  8E A8 00                   PUSH_imm2              $00A8
  $A920  E9 7C A7 02                CALL_abs_imm1          $A77C (alloc_sprite_vram) {bytecode}, $02
  $A924  23                         STORE_quick   ; inline operand = 3
  $A925  8E A8 00                   PUSH_imm2              $00A8
  $A928  E9 7C A7 02                CALL_abs_imm1          $A77C (alloc_sprite_vram) {bytecode}, $02
  $A92C  22                         STORE_quick   ; inline operand = 2
  $A92D  61                         PUSH_qimm   ; inline operand = 1
  $A92E  32                         PUSH_quick   ; inline operand = 2
  $A92F  33                         PUSH_quick   ; inline operand = 3
  $A930  66                         PUSH_qimm   ; inline operand = 6
  $A931  8D 1C                      BYTE_PUSH_imm1         +28
  $A933  8D 15                      BYTE_PUSH_imm1         +21
  $A935  62                         PUSH_qimm   ; inline operand = 2
  $A936  8D 18                      BYTE_PUSH_imm1         +24
  $A938  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $A93C  8D 20                      BYTE_PUSH_imm1         +32
  $A93E  AA 62 7A                   PUSH_abs               $7A62 (saved_palette_handle)
  $A941  8E E6 79                   PUSH_imm2              $79E6 (palette_buf)
  $A944  61                         PUSH_qimm   ; inline operand = 1
  $A945  62                         PUSH_qimm   ; inline operand = 2
  $A946  E9 DC F2 0A                CALL_abs_imm1          $F2DC (memcpy_banked) {native}, $0A
  $A94A  AC F2 D6                   CALL_abs               $D6F2 (fade_out) {bytecode}
  $A94D  61                         PUSH_qimm   ; inline operand = 1
  $A94E  61                         PUSH_qimm   ; inline operand = 1
  $A94F  61                         PUSH_qimm   ; inline operand = 1
  $A950  E9 3F EE 06                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $06
  $A954  8E DE 00                   PUSH_imm2              $00DE
  $A957  8E 8B 00                   PUSH_imm2              $008B
  $A95A  60                         PUSH_qimm   ; inline operand = 0
  $A95B  66                         PUSH_qimm   ; inline operand = 6
  $A95C  E9 3F EE 08                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $08
  $A960  AC F7 AD                   CALL_abs               $ADF7 (draw_status_panel) {bytecode}
  $A963  61                         PUSH_qimm   ; inline operand = 1
  $A964  32                         PUSH_quick   ; inline operand = 2
  $A965  33                         PUSH_quick   ; inline operand = 3
  $A966  66                         PUSH_qimm   ; inline operand = 6
  $A967  8D 1C                      BYTE_PUSH_imm1         +28
  $A969  8D 15                      BYTE_PUSH_imm1         +21
  $A96B  62                         PUSH_qimm   ; inline operand = 2
  $A96C  68                         PUSH_qimm   ; inline operand = 8
  $A96D  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $A971  33                         PUSH_quick   ; inline operand = 3
  $A972  E9 9B A7 02                CALL_abs_imm1          $A79B (set_sprite_vram_ptr) {bytecode}, $02
  $A976  64                         PUSH_qimm   ; inline operand = 4
  $A977  8E EE 79                   PUSH_imm2              $79EE
  $A97A  8E AB BD                   PUSH_imm2              $BDAB
  $A97D  E9 CD E2 06                CALL_abs_imm1          $E2CD (memmove) {bytecode}, $06
  $A981  41                         LOADL_qimm   ; inline operand = 1
  $A982  A9 41 7A                   BYTE_STORE_abs         $7A41 (msgbox_overlay_active)
  $A985  AC 7C D6                   CALL_abs               $D67C (fade_in) {bytecode}
 >$A988  AC F5 CE                   CALL_abs               $CEF5 (msgbox_de54) {bytecode}
  $A98B  0C                         LOADL_quick   ; inline operand = 12
  $A98C  D2                         LSHIFT1
  $A98D  8C 44 BD                   LOADR_imm2             $BD44
  $A990  BB                         ADD
  $A991  B0                         DEREF
  $A992  B3                         PUSHL
  $A993  8E AF BD                   PUSH_imm2              $BDAF (msg_s_which_prefecture)
  $A996  E9 35 CF 04                CALL_abs_imm1          $CF35 (draw_titled_de64) {bytecode}, $04
  $A99A  0D                         LOADL_quick   ; inline operand = 13
  $A99B  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $A99E  BC                         SUB
  $A99F  8B 18                      BYTE_LOADR_imm1        +24
  $A9A1  B8                         UDIV
  $A9A2  8B 1B                      BYTE_LOADR_imm1        +27
  $A9A4  B5                         MULT
  $A9A5  8C EC 97                   LOADR_imm2             $97EC
  $A9A8  BB                         ADD
  $A9A9  24                         STORE_quick   ; inline operand = 4
  $A9AA  62                         PUSH_qimm   ; inline operand = 2
  $A9AB  DE EA FF                   LEAL_far               $FFEA
  $A9AE  B3                         PUSHL
  $A9AF  04                         LOADL_quick   ; inline operand = 4
  $A9B0  7C                         ADD_qimm   ; inline operand = 12
  $A9B1  B3                         PUSHL
  $A9B2  8E FB 00                   PUSH_imm2              $00FB
  $A9B5  61                         PUSH_qimm   ; inline operand = 1
  $A9B6  E9 DC F2 0A                CALL_abs_imm1          $F2DC (memcpy_banked) {native}, $0A
  $A9BA  A0 EA FF                   BYTE_LOADL_far         $FFEA
  $A9BD  8F FE                      BYTE_ADD_imm1          -2
  $A9BF  2A                         STORE_quick   ; inline operand = 10
  $A9C0  A0 EB FF                   BYTE_LOADL_far         $FFEB
  $A9C3  8F FD                      BYTE_ADD_imm1          -3
  $A9C5  29                         STORE_quick   ; inline operand = 9
  $A9C6  40                         LOADL_qimm   ; inline operand = 0
  $A9C7  27                         STORE_quick   ; inline operand = 7
 >$A9C8  40                         LOADL_qimm   ; inline operand = 0
  $A9C9  28                         STORE_quick   ; inline operand = 8
 >$A9CA  8E A0 00                   PUSH_imm2              $00A0
  $A9CD  42                         LOADL_qimm   ; inline operand = 2
  $A9CE  CD                         SWAP
  $A9CF  07                         LOADL_quick   ; inline operand = 7
  $A9D0  DC                         XOR
  $A9D1  27                         STORE_quick   ; inline operand = 7
  $A9D2  B3                         PUSHL
  $A9D3  09                         LOADL_quick   ; inline operand = 9
  $A9D4  73                         ADD_qimm   ; inline operand = 3
  $A9D5  53                         LOADR_qimm   ; inline operand = 3
  $A9D6  BD                         LSHIFT
  $A9D7  73                         ADD_qimm   ; inline operand = 3
  $A9D8  B3                         PUSHL
  $A9D9  0A                         LOADL_quick   ; inline operand = 10
  $A9DA  72                         ADD_qimm   ; inline operand = 2
  $A9DB  53                         LOADR_qimm   ; inline operand = 3
  $A9DC  BD                         LSHIFT
  $A9DD  74                         ADD_qimm   ; inline operand = 4
  $A9DE  B3                         PUSHL
  $A9DF  60                         PUSH_qimm   ; inline operand = 0
  $A9E0  69                         PUSH_qimm   ; inline operand = 9
  $A9E1  E9 3F EE 0C                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0C
  $A9E5  63                         PUSH_qimm   ; inline operand = 3
  $A9E6  E9 37 D6 02                CALL_abs_imm1          $D637 (wait_frames) {bytecode}, $02
  $A9EA  38                         PUSH_quick   ; inline operand = 8
  $A9EB  6A                         PUSH_qimm   ; inline operand = 10
  $A9EC  E9 0D CC 04                CALL_abs_imm1          $CC0D (read_input_repeat) {bytecode}, $04
  $A9F0  28                         STORE_quick   ; inline operand = 8
  $A9F1  D9 07 00 00 00 12 AA 01 00 37 AA 02 ... SWITCH_noncontig       count=7   ; .table 7 (key,target) + default (noncontiguous); SWITCH 0=>$AA12 1=>$AA37 2=>$AA1C 16=>$AA5A 32=>$AA6A 64=>$AA7A 128=>$AA8A default=>$A9CA
 >$AA12  40                         LOADL_qimm   ; inline operand = 0
  $AA13  A8 D0 79                   STORE_abs              $79D0 (input_repeat_active)
  $AA16  A8 CE 79                   STORE_abs              $79CE (input_repeat_mode)
  $AA19  D6 CA A9                   JUMP_abs               $A9CA
 >$AA1C  89 FF                      BYTE_LOADL_imm1        -1
  $AA1E  2B                         STORE_quick   ; inline operand = 11
 >$AA1F  60                         PUSH_qimm   ; inline operand = 0
  $AA20  60                         PUSH_qimm   ; inline operand = 0
  $AA21  8E F8 00                   PUSH_imm2              $00F8
  $AA24  60                         PUSH_qimm   ; inline operand = 0
  $AA25  60                         PUSH_qimm   ; inline operand = 0
  $AA26  69                         PUSH_qimm   ; inline operand = 9
  $AA27  E9 3F EE 0C                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0C
  $AA2B  0B                         LOADL_quick   ; inline operand = 11
  $AA2C  8B FF                      BYTE_LOADR_imm1        -1
  $AA2E  C0                         CMPEQ
  $AA2F  D8 9A AA                   JUMPF_abs              $AA9A
  $AA32  40                         LOADL_qimm   ; inline operand = 0
  $AA33  25                         STORE_quick   ; inline operand = 5
  $AA34  D6 B0 AA                   JUMP_abs               $AAB0
 >$AA37  61                         PUSH_qimm   ; inline operand = 1
  $AA38  DE E9 FF                   LEAL_far               $FFE9
  $AA3B  B3                         PUSHL
  $AA3C  09                         LOADL_quick   ; inline operand = 9
  $AA3D  8B 1C                      BYTE_LOADR_imm1        +28
  $AA3F  B5                         MULT
  $AA40  1A                         LOADR_quick   ; inline operand = 10
  $AA41  BB                         ADD
  $AA42  8C 40 9D                   LOADR_imm2             $9D40
  $AA45  BB                         ADD
  $AA46  B3                         PUSHL
  $AA47  8E FB 00                   PUSH_imm2              $00FB
  $AA4A  61                         PUSH_qimm   ; inline operand = 1
  $AA4B  E9 DC F2 0A                CALL_abs_imm1          $F2DC (memcpy_banked) {native}, $0A
  $AA4F  A0 E9 FF                   BYTE_LOADL_far         $FFE9
  $AA52  2B                         STORE_quick   ; inline operand = 11
  $AA53  0B                         LOADL_quick   ; inline operand = 11
  $AA54  D7 1F AA                   JUMPT_abs              $AA1F
  $AA57  D6 CA A9                   JUMP_abs               $A9CA
 >$AA5A  41                         LOADL_qimm   ; inline operand = 1
  $AA5B  A8 CE 79                   STORE_abs              $79CE (input_repeat_mode)
  $AA5E  09                         LOADL_quick   ; inline operand = 9
  $AA5F  50                         LOADR_qimm   ; inline operand = 0
  $AA60  C8                         UCMPGT
  $AA61  D8 CA A9                   JUMPF_abs              $A9CA
  $AA64  09                         LOADL_quick   ; inline operand = 9
  $AA65  D1                         DEC
 >$AA66  29                         STORE_quick   ; inline operand = 9
  $AA67  D6 CA A9                   JUMP_abs               $A9CA
 >$AA6A  41                         LOADL_qimm   ; inline operand = 1
  $AA6B  A8 CE 79                   STORE_abs              $79CE (input_repeat_mode)
  $AA6E  09                         LOADL_quick   ; inline operand = 9
  $AA6F  8B 10                      BYTE_LOADR_imm1        +16
  $AA71  C6                         UCMPLT
  $AA72  D8 CA A9                   JUMPF_abs              $A9CA
  $AA75  09                         LOADL_quick   ; inline operand = 9
  $AA76  D0                         INC
  $AA77  D6 66 AA                   JUMP_abs               $AA66
 >$AA7A  41                         LOADL_qimm   ; inline operand = 1
  $AA7B  A8 CE 79                   STORE_abs              $79CE (input_repeat_mode)
  $AA7E  0A                         LOADL_quick   ; inline operand = 10
  $AA7F  50                         LOADR_qimm   ; inline operand = 0
  $AA80  C8                         UCMPGT
  $AA81  D8 CA A9                   JUMPF_abs              $A9CA
  $AA84  0A                         LOADL_quick   ; inline operand = 10
  $AA85  D1                         DEC
 >$AA86  2A                         STORE_quick   ; inline operand = 10
  $AA87  D6 CA A9                   JUMP_abs               $A9CA
 >$AA8A  41                         LOADL_qimm   ; inline operand = 1
  $AA8B  A8 CE 79                   STORE_abs              $79CE (input_repeat_mode)
  $AA8E  0A                         LOADL_quick   ; inline operand = 10
  $AA8F  8B 1B                      BYTE_LOADR_imm1        +27
  $AA91  C6                         UCMPLT
  $AA92  D8 CA A9                   JUMPF_abs              $A9CA
  $AA95  0A                         LOADL_quick   ; inline operand = 10
  $AA96  D0                         INC
  $AA97  D6 86 AA                   JUMP_abs               $AA86
 >$AA9A  0B                         LOADL_quick   ; inline operand = 11
  $AA9B  D1                         DEC
  $AA9C  8B 18                      BYTE_LOADR_imm1        +24
  $AA9E  B5                         MULT
  $AA9F  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $AAA2  BB                         ADD
  $AAA3  25                         STORE_quick   ; inline operand = 5
  $AAA4  0E                         LOADL_quick   ; inline operand = 14
  $AAA5  D8 B0 AA                   JUMPF_abs              $AAB0
  $AAA8  35                         PUSH_quick   ; inline operand = 5
  $AAA9  3D                         PUSH_quick   ; inline operand = 13
  $AAAA  0E                         LOADL_quick   ; inline operand = 14
  $AAAB  EA 04                      CALLPTR_imm1           $04
  $AAAD  D8 C8 A9                   JUMPF_abs              $A9C8
 >$AAB0  0F                         LOADL_quick   ; inline operand = 15
  $AAB1  D8 B8 AA                   JUMPF_abs              $AAB8
  $AAB4  05                         LOADL_quick   ; inline operand = 5
  $AAB5  D7 F2 AA                   JUMPT_abs              $AAF2
 >$AAB8  AC F2 D6                   CALL_abs               $D6F2 (fade_out) {bytecode}
  $AABB  61                         PUSH_qimm   ; inline operand = 1
  $AABC  60                         PUSH_qimm   ; inline operand = 0
  $AABD  61                         PUSH_qimm   ; inline operand = 1
  $AABE  E9 3F EE 06                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $06
  $AAC2  61                         PUSH_qimm   ; inline operand = 1
  $AAC3  AA 42 7A                   PUSH_abs               $7A42 (saved_sprite_handle)
  $AAC6  60                         PUSH_qimm   ; inline operand = 0
  $AAC7  8D 1E                      BYTE_PUSH_imm1         +30
  $AAC9  8D 20                      BYTE_PUSH_imm1         +32
  $AACB  60                         PUSH_qimm   ; inline operand = 0
  $AACC  60                         PUSH_qimm   ; inline operand = 0
  $AACD  68                         PUSH_qimm   ; inline operand = 8
  $AACE  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $AAD2  8D 20                      BYTE_PUSH_imm1         +32
  $AAD4  8E E6 79                   PUSH_imm2              $79E6 (palette_buf)
  $AAD7  AA 62 7A                   PUSH_abs               $7A62 (saved_palette_handle)
  $AADA  61                         PUSH_qimm   ; inline operand = 1
  $AADB  62                         PUSH_qimm   ; inline operand = 2
  $AADC  E9 DC F2 0A                CALL_abs_imm1          $F2DC (memcpy_banked) {native}, $0A
  $AAE0  40                         LOADL_qimm   ; inline operand = 0
  $AAE1  A9 41 7A                   BYTE_STORE_abs         $7A41 (msgbox_overlay_active)
  $AAE4  AC 7C D6                   CALL_abs               $D67C (fade_in) {bytecode}
  $AAE7  AA 42 7A                   PUSH_abs               $7A42 (saved_sprite_handle)
  $AAEA  E9 9B A7 02                CALL_abs_imm1          $A79B (set_sprite_vram_ptr) {bytecode}, $02
  $AAEE  40                         LOADL_qimm   ; inline operand = 0
  $AAEF  A8 DA 77                   STORE_abs              $77DA (status_active)
 >$AAF2  05                         LOADL_quick   ; inline operand = 5
  $AAF3  CF                         RETURN

; ============================================================
; sub $AAF4   (frame_off=+0, body @ $AAF9)
; ============================================================
  $AAF9  0C                         LOADL_quick   ; inline operand = 12
  $AAFA  8F 10                      BYTE_ADD_imm1          +16
  $AAFC  D3                         BYTE_DEREF
  $AAFD  B3                         PUSHL
  $AAFE  0C                         LOADL_quick   ; inline operand = 12
  $AAFF  75                         ADD_qimm   ; inline operand = 5
  $AB00  D3                         BYTE_DEREF
  $AB01  55                         LOADR_qimm   ; inline operand = 5
  $AB02  B8                         UDIV
  $AB03  B4                         POPR
  $AB04  BB                         ADD
  $AB05  CF                         RETURN

; ============================================================
; sub $AB06   (frame_off=-2, body @ $AB0B)
; ============================================================
  $AB0B  0C                         LOADL_quick   ; inline operand = 12
  $AB0C  8F 10                      BYTE_ADD_imm1          +16
  $AB0E  D3                         BYTE_DEREF
  $AB0F  1D                         LOADR_quick   ; inline operand = 13
  $AB10  C6                         UCMPLT
  $AB11  D8 38 AB                   JUMPF_abs              $AB38
  $AB14  0C                         LOADL_quick   ; inline operand = 12
  $AB15  8F 10                      BYTE_ADD_imm1          +16
  $AB17  D3                         BYTE_DEREF
  $AB18  B3                         PUSHL
  $AB19  0D                         LOADL_quick   ; inline operand = 13
  $AB1A  B4                         POPR
  $AB1B  BC                         SUB
  $AB1C  2B                         STORE_quick   ; inline operand = 11
  $AB1D  0C                         LOADL_quick   ; inline operand = 12
  $AB1E  8F 10                      BYTE_ADD_imm1          +16
  $AB20  B3                         PUSHL
  $AB21  40                         LOADL_qimm   ; inline operand = 0
  $AB22  D4                         BYTE_POPSTORE
  $AB23  0B                         LOADL_quick   ; inline operand = 11
  $AB24  55                         LOADR_qimm   ; inline operand = 5
  $AB25  B5                         MULT
  $AB26  B3                         PUSHL
  $AB27  8D 64                      BYTE_PUSH_imm1         +100
  $AB29  E9 A5 F2 04                CALL_abs_imm1          $F2A5 (min16) {native}, $04
  $AB2D  B3                         PUSHL
  $AB2E  0C                         LOADL_quick   ; inline operand = 12
  $AB2F  75                         ADD_qimm   ; inline operand = 5
  $AB30  B3                         PUSHL
  $AB31  E9 42 E2 04                CALL_abs_imm1          $E242 (sub_byte_saturating) {bytecode}, $04
  $AB35  50                         LOADR_qimm   ; inline operand = 0
  $AB36  C0                         CMPEQ
  $AB37  CF                         RETURN
 >$AB38  0D                         LOADL_quick   ; inline operand = 13
  $AB39  B3                         PUSHL
  $AB3A  0C                         LOADL_quick   ; inline operand = 12
  $AB3B  8F 10                      BYTE_ADD_imm1          +16
  $AB3D  B4                         POPR
  $AB3E  B3                         PUSHL
  $AB3F  D3                         BYTE_DEREF
  $AB40  BC                         SUB
  $AB41  D4                         BYTE_POPSTORE
  $AB42  40                         LOADL_qimm   ; inline operand = 0
  $AB43  CF                         RETURN

; ============================================================
; sub $AB44   (frame_off=-2, body @ $AB49)
; ============================================================
  $AB49  0C                         LOADL_quick   ; inline operand = 12
  $AB4A  B0                         DEREF
  $AB4B  2B                         STORE_quick   ; inline operand = 11
  $AB4C  3C                         PUSH_quick   ; inline operand = 12
  $AB4D  0D                         LOADL_quick   ; inline operand = 13
  $AB4E  B0                         DEREF
  $AB4F  B1                         POPSTORE
  $AB50  3D                         PUSH_quick   ; inline operand = 13
  $AB51  0B                         LOADL_quick   ; inline operand = 11
  $AB52  B1                         POPSTORE
  $AB53  CF                         RETURN

; ============================================================
; sub $AB54   (frame_off=-2, body @ $AB59)
; ============================================================
  $AB59  0E                         LOADL_quick   ; inline operand = 14
  $AB5A  D8 83 AB                   JUMPF_abs              $AB83
  $AB5D  8A 47 79                   LOADL_imm2             $7947 (officer_list_buf)
  $AB60  D6 7A AB                   JUMP_abs               $AB7A
 >$AB63  0B                         LOADL_quick   ; inline operand = 11
  $AB64  B0                         DEREF
  $AB65  1D                         LOADR_quick   ; inline operand = 13
  $AB66  C0                         CMPEQ
  $AB67  D8 78 AB                   JUMPF_abs              $AB78
  $AB6A  0B                         LOADL_quick   ; inline operand = 11
  $AB6B  72                         ADD_qimm   ; inline operand = 2
  $AB6C  B0                         DEREF
  $AB6D  D8 78 AB                   JUMPF_abs              $AB78
  $AB70  0B                         LOADL_quick   ; inline operand = 11
  $AB71  72                         ADD_qimm   ; inline operand = 2
  $AB72  B3                         PUSHL
  $AB73  3B                         PUSH_quick   ; inline operand = 11
  $AB74  E9 44 AB 04                CALL_abs_imm1          $AB44 (swap_words) {bytecode}, $04
 >$AB78  0B                         LOADL_quick   ; inline operand = 11
  $AB79  72                         ADD_qimm   ; inline operand = 2
 >$AB7A  2B                         STORE_quick   ; inline operand = 11
  $AB7B  0B                         LOADL_quick   ; inline operand = 11
  $AB7C  B0                         DEREF
  $AB7D  D7 63 AB                   JUMPT_abs              $AB63
  $AB80  D6 A8 AB                   JUMP_abs               $ABA8
 >$AB83  0C                         LOADL_quick   ; inline operand = 12
  $AB84  D2                         LSHIFT1
  $AB85  8C 45 79                   LOADR_imm2             $7945
  $AB88  BB                         ADD
  $AB89  D6 9F AB                   JUMP_abs               $AB9F
 >$AB8C  0B                         LOADL_quick   ; inline operand = 11
  $AB8D  B0                         DEREF
  $AB8E  1D                         LOADR_quick   ; inline operand = 13
  $AB8F  C0                         CMPEQ
  $AB90  D8 9C AB                   JUMPF_abs              $AB9C
  $AB93  0B                         LOADL_quick   ; inline operand = 11
  $AB94  8F FE                      BYTE_ADD_imm1          -2
  $AB96  B3                         PUSHL
  $AB97  3B                         PUSH_quick   ; inline operand = 11
  $AB98  E9 44 AB 04                CALL_abs_imm1          $AB44 (swap_words) {bytecode}, $04
 >$AB9C  0B                         LOADL_quick   ; inline operand = 11
  $AB9D  8F FE                      BYTE_ADD_imm1          -2
 >$AB9F  2B                         STORE_quick   ; inline operand = 11
  $ABA0  0B                         LOADL_quick   ; inline operand = 11
  $ABA1  8C 47 79                   LOADR_imm2             $7947 (officer_list_buf)
  $ABA4  C1                         CMPNE
  $ABA5  D7 8C AB                   JUMPT_abs              $AB8C
 >$ABA8  CF                         RETURN

; ============================================================
; sub $ABA9   (frame_off=-8, body @ $ABAE)
; ============================================================
  $ABAE  0C                         LOADL_quick   ; inline operand = 12
  $ABAF  52                         LOADR_qimm   ; inline operand = 2
  $ABB0  C6                         UCMPLT
  $ABB1  D8 B5 AB                   JUMPF_abs              $ABB5
  $ABB4  CF                         RETURN
 >$ABB5  8A 47 79                   LOADL_imm2             $7947 (officer_list_buf)
  $ABB8  2B                         STORE_quick   ; inline operand = 11
  $ABB9  40                         LOADL_qimm   ; inline operand = 0
  $ABBA  29                         STORE_quick   ; inline operand = 9
  $ABBB  D6 F5 AB                   JUMP_abs               $ABF5
 >$ABBE  0B                         LOADL_quick   ; inline operand = 11
  $ABBF  72                         ADD_qimm   ; inline operand = 2
  $ABC0  2A                         STORE_quick   ; inline operand = 10
  $ABC1  09                         LOADL_quick   ; inline operand = 9
  $ABC2  D0                         INC
  $ABC3  28                         STORE_quick   ; inline operand = 8
  $ABC4  D6 E6 AB                   JUMP_abs               $ABE6
 >$ABC7  0A                         LOADL_quick   ; inline operand = 10
  $ABC8  B0                         DEREF
  $ABC9  8F 10                      BYTE_ADD_imm1          +16
  $ABCB  D3                         BYTE_DEREF
  $ABCC  B3                         PUSHL
  $ABCD  0B                         LOADL_quick   ; inline operand = 11
  $ABCE  B0                         DEREF
  $ABCF  8F 10                      BYTE_ADD_imm1          +16
  $ABD1  D3                         BYTE_DEREF
  $ABD2  B4                         POPR
  $ABD3  C6                         UCMPLT
  $ABD4  D8 DD AB                   JUMPF_abs              $ABDD
  $ABD7  3A                         PUSH_quick   ; inline operand = 10
  $ABD8  3B                         PUSH_quick   ; inline operand = 11
  $ABD9  E9 44 AB 04                CALL_abs_imm1          $AB44 (swap_words) {bytecode}, $04
 >$ABDD  08                         LOADL_quick   ; inline operand = 8
  $ABDE  D0                         INC
  $ABDF  28                         STORE_quick   ; inline operand = 8
  $ABE0  D1                         DEC
  $ABE1  0A                         LOADL_quick   ; inline operand = 10
  $ABE2  72                         ADD_qimm   ; inline operand = 2
  $ABE3  2A                         STORE_quick   ; inline operand = 10
  $ABE4  8F FE                      BYTE_ADD_imm1          -2
 >$ABE6  08                         LOADL_quick   ; inline operand = 8
  $ABE7  1C                         LOADR_quick   ; inline operand = 12
  $ABE8  C6                         UCMPLT
  $ABE9  D7 C7 AB                   JUMPT_abs              $ABC7
  $ABEC  09                         LOADL_quick   ; inline operand = 9
  $ABED  D0                         INC
  $ABEE  29                         STORE_quick   ; inline operand = 9
  $ABEF  D1                         DEC
  $ABF0  0B                         LOADL_quick   ; inline operand = 11
  $ABF1  72                         ADD_qimm   ; inline operand = 2
  $ABF2  2B                         STORE_quick   ; inline operand = 11
  $ABF3  8F FE                      BYTE_ADD_imm1          -2
 >$ABF5  0C                         LOADL_quick   ; inline operand = 12
  $ABF6  D1                         DEC
  $ABF7  B3                         PUSHL
  $ABF8  09                         LOADL_quick   ; inline operand = 9
  $ABF9  B4                         POPR
  $ABFA  C6                         UCMPLT
  $ABFB  D7 BE AB                   JUMPT_abs              $ABBE
  $ABFE  CF                         RETURN

; ============================================================
; sub $ABFF   (frame_off=-2, body @ $AC04)
; ============================================================
  $AC04  0C                         LOADL_quick   ; inline operand = 12
  $AC05  1D                         LOADR_quick   ; inline operand = 13
  $AC06  BB                         ADD
  $AC07  7A                         ADD_qimm   ; inline operand = 10
  $AC08  2B                         STORE_quick   ; inline operand = 11
  $AC09  A3 0F 00                   BYTE_PUSH_far          $000F
  $AC0C  0B                         LOADL_quick   ; inline operand = 11
  $AC0D  B4                         POPR
  $AC0E  B3                         PUSHL
  $AC0F  D3                         BYTE_DEREF
  $AC10  BB                         ADD
  $AC11  D4                         BYTE_POPSTORE
  $AC12  0B                         LOADL_quick   ; inline operand = 11
  $AC13  D3                         BYTE_DEREF
  $AC14  8B 64                      BYTE_LOADR_imm1        +100
  $AC16  C9                         UCMPGE
  $AC17  D8 2E AC                   JUMPF_abs              $AC2E
  $AC1A  8D 64                      BYTE_PUSH_imm1         +100
  $AC1C  0B                         LOADL_quick   ; inline operand = 11
  $AC1D  B4                         POPR
  $AC1E  B3                         PUSHL
  $AC1F  D3                         BYTE_DEREF
  $AC20  BC                         SUB
  $AC21  D4                         BYTE_POPSTORE
  $AC22  8D 64                      BYTE_PUSH_imm1         +100
  $AC24  61                         PUSH_qimm   ; inline operand = 1
  $AC25  0C                         LOADL_quick   ; inline operand = 12
  $AC26  1D                         LOADR_quick   ; inline operand = 13
  $AC27  BB                         ADD
  $AC28  77                         ADD_qimm   ; inline operand = 7
  $AC29  B3                         PUSHL
  $AC2A  E9 29 E2 06                CALL_abs_imm1          $E229 (add_byte_clamped) {bytecode}, $06
 >$AC2E  CF                         RETURN

; ============================================================
; sub $AC2F   (frame_off=+0, body @ $AC34)
; ============================================================
  $AC34  A0 0D 00                   BYTE_LOADL_far         $000D
  $AC37  B3                         PUSHL
  $AC38  0C                         LOADL_quick   ; inline operand = 12
  $AC39  75                         ADD_qimm   ; inline operand = 5
  $AC3A  D3                         BYTE_DEREF
  $AC3B  B3                         PUSHL
  $AC3C  0C                         LOADL_quick   ; inline operand = 12
  $AC3D  7D                         ADD_qimm   ; inline operand = 13
  $AC3E  D3                         BYTE_DEREF
  $AC3F  8F 32                      BYTE_ADD_imm1          +50
  $AC41  B4                         POPR
  $AC42  B5                         MULT
  $AC43  8C 96 00                   LOADR_imm2             $0096
  $AC46  B8                         UDIV
  $AC47  B4                         POPR
  $AC48  C9                         UCMPGE
  $AC49  CF                         RETURN

; ============================================================
; sub $AC4A   (frame_off=-8, body @ $AC4F)
; ============================================================
  $AC4F  40                         LOADL_qimm   ; inline operand = 0
  $AC50  28                         STORE_quick   ; inline operand = 8
  $AC51  3C                         PUSH_quick   ; inline operand = 12
  $AC52  E9 F7 D1 02                CALL_abs_imm1          $D1F7 (list_walk_77ed) {bytecode}, $02
  $AC56  2B                         STORE_quick   ; inline operand = 11
  $AC57  8A 47 79                   LOADL_imm2             $7947 (officer_list_buf)
  $AC5A  2A                         STORE_quick   ; inline operand = 10
  $AC5B  D6 8A AC                   JUMP_abs               $AC8A
 >$AC5E  0B                         LOADL_quick   ; inline operand = 11
  $AC5F  72                         ADD_qimm   ; inline operand = 2
  $AC60  D3                         BYTE_DEREF
  $AC61  8B 10                      BYTE_LOADR_imm1        +16
  $AC63  DA                         AND
  $AC64  D8 6E AC                   JUMPF_abs              $AC6E
  $AC67  0D                         LOADL_quick   ; inline operand = 13
  $AC68  D8 87 AC                   JUMPF_abs              $AC87
  $AC6B  D6 7C AC                   JUMP_abs               $AC7C
 >$AC6E  0B                         LOADL_quick   ; inline operand = 11
  $AC6F  72                         ADD_qimm   ; inline operand = 2
  $AC70  D3                         BYTE_DEREF
  $AC71  8C C4 00                   LOADR_imm2             $00C4
  $AC74  DA                         AND
  $AC75  D7 87 AC                   JUMPT_abs              $AC87
  $AC78  0D                         LOADL_quick   ; inline operand = 13
  $AC79  D7 87 AC                   JUMPT_abs              $AC87
 >$AC7C  0A                         LOADL_quick   ; inline operand = 10
  $AC7D  72                         ADD_qimm   ; inline operand = 2
  $AC7E  2A                         STORE_quick   ; inline operand = 10
  $AC7F  8F FE                      BYTE_ADD_imm1          -2
  $AC81  B3                         PUSHL
  $AC82  09                         LOADL_quick   ; inline operand = 9
  $AC83  B1                         POPSTORE
  $AC84  08                         LOADL_quick   ; inline operand = 8
  $AC85  D0                         INC
  $AC86  28                         STORE_quick   ; inline operand = 8
 >$AC87  0B                         LOADL_quick   ; inline operand = 11
  $AC88  77                         ADD_qimm   ; inline operand = 7
  $AC89  2B                         STORE_quick   ; inline operand = 11
 >$AC8A  0B                         LOADL_quick   ; inline operand = 11
  $AC8B  B0                         DEREF
  $AC8C  29                         STORE_quick   ; inline operand = 9
  $AC8D  D7 5E AC                   JUMPT_abs              $AC5E
  $AC90  3A                         PUSH_quick   ; inline operand = 10
  $AC91  40                         LOADL_qimm   ; inline operand = 0
  $AC92  B1                         POPSTORE
  $AC93  08                         LOADL_quick   ; inline operand = 8
  $AC94  CF                         RETURN

; ============================================================
; sub $AC95   (frame_off=-6, body @ $AC9A)
; ============================================================
  $AC9A  61                         PUSH_qimm   ; inline operand = 1
  $AC9B  A0 0B 00                   BYTE_LOADL_far         $000B
  $AC9E  B3                         PUSHL
  $AC9F  E9 4A AC 04                CALL_abs_imm1          $AC4A (collect_officers) {bytecode}, $04
  $ACA3  8A 47 79                   LOADL_imm2             $7947 (officer_list_buf)
  $ACA6  2A                         STORE_quick   ; inline operand = 10
  $ACA7  40                         LOADL_qimm   ; inline operand = 0
  $ACA8  29                         STORE_quick   ; inline operand = 9
  $ACA9  D6 CE AC                   JUMP_abs               $ACCE
 >$ACAC  A0 0D 00                   BYTE_LOADL_far         $000D
  $ACAF  51                         LOADR_qimm   ; inline operand = 1
  $ACB0  DA                         AND
  $ACB1  D8 BC AC                   JUMPF_abs              $ACBC
  $ACB4  0B                         LOADL_quick   ; inline operand = 11
  $ACB5  8F 10                      BYTE_ADD_imm1          +16
  $ACB7  D3                         BYTE_DEREF
  $ACB8  CD                         SWAP
  $ACB9  09                         LOADL_quick   ; inline operand = 9
  $ACBA  BB                         ADD
  $ACBB  29                         STORE_quick   ; inline operand = 9
 >$ACBC  A0 0D 00                   BYTE_LOADL_far         $000D
  $ACBF  52                         LOADR_qimm   ; inline operand = 2
  $ACC0  DA                         AND
  $ACC1  D8 CB AC                   JUMPF_abs              $ACCB
  $ACC4  0B                         LOADL_quick   ; inline operand = 11
  $ACC5  75                         ADD_qimm   ; inline operand = 5
  $ACC6  D3                         BYTE_DEREF
  $ACC7  CD                         SWAP
  $ACC8  09                         LOADL_quick   ; inline operand = 9
  $ACC9  BB                         ADD
  $ACCA  29                         STORE_quick   ; inline operand = 9
 >$ACCB  0A                         LOADL_quick   ; inline operand = 10
  $ACCC  72                         ADD_qimm   ; inline operand = 2
  $ACCD  2A                         STORE_quick   ; inline operand = 10
 >$ACCE  0A                         LOADL_quick   ; inline operand = 10
  $ACCF  B0                         DEREF
  $ACD0  2B                         STORE_quick   ; inline operand = 11
  $ACD1  D7 AC AC                   JUMPT_abs              $ACAC
  $ACD4  09                         LOADL_quick   ; inline operand = 9
  $ACD5  CF                         RETURN

; ============================================================
; sub $ACD6   (frame_off=-4, body @ $ACDB)
; ============================================================
  $ACDB  8A ED 77                   LOADL_imm2             $77ED
  $ACDE  D6 EB AC                   JUMP_abs               $ACEB
 >$ACE1  0A                         LOADL_quick   ; inline operand = 10
  $ACE2  1C                         LOADR_quick   ; inline operand = 12
  $ACE3  C0                         CMPEQ
  $ACE4  D8 E9 AC                   JUMPF_abs              $ACE9
  $ACE7  0B                         LOADL_quick   ; inline operand = 11
  $ACE8  CF                         RETURN
 >$ACE9  0B                         LOADL_quick   ; inline operand = 11
  $ACEA  77                         ADD_qimm   ; inline operand = 7
 >$ACEB  2B                         STORE_quick   ; inline operand = 11
  $ACEC  0B                         LOADL_quick   ; inline operand = 11
  $ACED  B0                         DEREF
  $ACEE  2A                         STORE_quick   ; inline operand = 10
  $ACEF  D7 E1 AC                   JUMPT_abs              $ACE1
 >$ACF2  0B                         LOADL_quick   ; inline operand = 11
  $ACF3  77                         ADD_qimm   ; inline operand = 7
  $ACF4  2B                         STORE_quick   ; inline operand = 11
  $ACF5  0B                         LOADL_quick   ; inline operand = 11
  $ACF6  B0                         DEREF
  $ACF7  2A                         STORE_quick   ; inline operand = 10
  $ACF8  D7 FD AC                   JUMPT_abs              $ACFD
  $ACFB  40                         LOADL_qimm   ; inline operand = 0
  $ACFC  CF                         RETURN
 >$ACFD  0A                         LOADL_quick   ; inline operand = 10
  $ACFE  1C                         LOADR_quick   ; inline operand = 12
  $ACFF  C0                         CMPEQ
  $AD00  D8 F2 AC                   JUMPF_abs              $ACF2
  $AD03  0B                         LOADL_quick   ; inline operand = 11
  $AD04  CF                         RETURN

; ============================================================
; sub $AD05   (frame_off=+0, body @ $AD0A)
; ============================================================
  $AD0A  8E DE 00                   PUSH_imm2              $00DE
  $AD0D  8E 8B 00                   PUSH_imm2              $008B
  $AD10  60                         PUSH_qimm   ; inline operand = 0
  $AD11  66                         PUSH_qimm   ; inline operand = 6
  $AD12  E9 3F EE 08                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $08
  $AD16  AC F7 AD                   CALL_abs               $ADF7 (draw_status_panel) {bytecode}
  $AD19  AC 15 CF                   CALL_abs               $CF15 (msgbox_de5c) {bytecode}
  $AD1C  AC 7C D6                   CALL_abs               $D67C (fade_in) {bytecode}
  $AD1F  CF                         RETURN

; ============================================================
; sub $AD20   (frame_off=-2, body @ $AD25)
; ============================================================
  $AD25  60                         PUSH_qimm   ; inline operand = 0
  $AD26  E9 A7 C6 02                CALL_abs_imm1          $C6A7 (draw_fmt_de18) {bytecode}, $02
  $AD2A  A5 F6 71                   BYTE_LOADL_abs         $71F6 (scenario)
  $AD2D  D1                         DEC
  $AD2E  D2                         LSHIFT1
  $AD2F  8C EA BD                   LOADR_imm2             $BDEA
  $AD32  BB                         ADD
  $AD33  B0                         DEREF
  $AD34  B3                         PUSHL
  $AD35  AA F4 71                   PUSH_abs               $71F4 (turn_counter)
  $AD38  0C                         LOADL_quick   ; inline operand = 12
  $AD39  D2                         LSHIFT1
  $AD3A  8C E6 BD                   LOADR_imm2             $BDE6
  $AD3D  BB                         ADD
  $AD3E  B0                         DEREF
  $AD3F  B3                         PUSHL
  $AD40  E9 87 C6 06                CALL_abs_imm1          $C687 (draw_format) {bytecode}, $06
  $AD44  0C                         LOADL_quick   ; inline operand = 12
  $AD45  D8 59 AD                   JUMPF_abs              $AD59
  $AD48  AC 10 D1                   CALL_abs               $D110 (get_scenario) {bytecode}
  $AD4B  D2                         LSHIFT1
  $AD4C  8C C4 BD                   LOADR_imm2             $BDC4
  $AD4F  BB                         ADD
  $AD50  B0                         DEREF
  $AD51  B3                         PUSHL
  $AD52  8E 48 BE                   PUSH_imm2              $BE48
  $AD55  E9 87 C6 04                CALL_abs_imm1          $C687 (draw_format) {bytecode}, $04
 >$AD59  CF                         RETURN

; ============================================================
; sub $AD5A   (frame_off=-8, body @ $AD5F)
; ============================================================
  $AD5F  A4 DA 77                   LOADL_abs              $77DA (status_active)
  $AD62  D7 66 AD                   JUMPT_abs              $AD66
  $AD65  CF                         RETURN
 >$AD66  0C                         LOADL_quick   ; inline operand = 12
  $AD67  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $AD6A  BC                         SUB
  $AD6B  8B 18                      BYTE_LOADR_imm1        +24
  $AD6D  B8                         UDIV
  $AD6E  8B 1B                      BYTE_LOADR_imm1        +27
  $AD70  B5                         MULT
  $AD71  8C EC 97                   LOADR_imm2             $97EC
  $AD74  BB                         ADD
  $AD75  29                         STORE_quick   ; inline operand = 9
  $AD76  62                         PUSH_qimm   ; inline operand = 2
  $AD77  DE FC FF                   LEAL_far               $FFFC
  $AD7A  B3                         PUSHL
  $AD7B  09                         LOADL_quick   ; inline operand = 9
  $AD7C  7C                         ADD_qimm   ; inline operand = 12
  $AD7D  B3                         PUSHL
  $AD7E  8E FB 00                   PUSH_imm2              $00FB
  $AD81  61                         PUSH_qimm   ; inline operand = 1
  $AD82  E9 DC F2 0A                CALL_abs_imm1          $F2DC (memcpy_banked) {native}, $0A
  $AD86  0C                         LOADL_quick   ; inline operand = 12
  $AD87  8F 16                      BYTE_ADD_imm1          +22
  $AD89  B0                         DEREF
  $AD8A  D7 A6 AD                   JUMPT_abs              $ADA6
  $AD8D  8E F3 00                   PUSH_imm2              $00F3
  $AD90  8E D6 A3                   PUSH_imm2              $A3D6
  $AD93  8E C8 A3                   PUSH_imm2              $A3C8
  $AD96  61                         PUSH_qimm   ; inline operand = 1
  $AD97  61                         PUSH_qimm   ; inline operand = 1
  $AD98  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $AD9B  B3                         PUSHL
  $AD9C  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $AD9F  B3                         PUSHL
  $ADA0  68                         PUSH_qimm   ; inline operand = 8
  $ADA1  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $ADA5  CF                         RETURN
 >$ADA6  0C                         LOADL_quick   ; inline operand = 12
  $ADA7  8F 16                      BYTE_ADD_imm1          +22
  $ADA9  B0                         DEREF
  $ADAA  28                         STORE_quick   ; inline operand = 8
  $ADAB  08                         LOADL_quick   ; inline operand = 8
  $ADAC  73                         ADD_qimm   ; inline operand = 3
  $ADAD  D3                         BYTE_DEREF
  $ADAE  8B 12                      BYTE_LOADR_imm1        +18
  $ADB0  B5                         MULT
  $ADB1  8C 16 60                   LOADR_imm2             $6016
  $ADB4  BB                         ADD
  $ADB5  D3                         BYTE_DEREF
  $ADB6  8B 3F                      BYTE_LOADR_imm1        +63
  $ADB8  DA                         AND
  $ADB9  D7 C0 AD                   JUMPT_abs              $ADC0
  $ADBC  40                         LOADL_qimm   ; inline operand = 0
  $ADBD  D6 D7 AD                   JUMP_abs               $ADD7
 >$ADC0  08                         LOADL_quick   ; inline operand = 8
  $ADC1  73                         ADD_qimm   ; inline operand = 3
  $ADC2  D3                         BYTE_DEREF
  $ADC3  8B 12                      BYTE_LOADR_imm1        +18
  $ADC5  B5                         MULT
  $ADC6  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $ADC9  BB                         ADD
  $ADCA  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $ADCD  BC                         SUB
  $ADCE  8B 12                      BYTE_LOADR_imm1        +18
  $ADD0  B8                         UDIV
  $ADD1  B3                         PUSHL
  $ADD2  E9 69 C1 02                CALL_abs_imm1          $C169 {native}, $02
  $ADD6  D0                         INC
 >$ADD7  2B                         STORE_quick   ; inline operand = 11
  $ADD8  8E F3 00                   PUSH_imm2              $00F3
  $ADDB  0B                         LOADL_quick   ; inline operand = 11
  $ADDC  8C CA A3                   LOADR_imm2             $A3CA
  $ADDF  BB                         ADD
  $ADE0  B3                         PUSHL
  $ADE1  0B                         LOADL_quick   ; inline operand = 11
  $ADE2  8C BC A3                   LOADR_imm2             $A3BC
  $ADE5  BB                         ADD
  $ADE6  B3                         PUSHL
  $ADE7  61                         PUSH_qimm   ; inline operand = 1
  $ADE8  61                         PUSH_qimm   ; inline operand = 1
  $ADE9  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $ADEC  B3                         PUSHL
  $ADED  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $ADF0  B3                         PUSHL
  $ADF1  68                         PUSH_qimm   ; inline operand = 8
  $ADF2  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $ADF6  CF                         RETURN

; ============================================================
; sub $ADF7   (frame_off=-4, body @ $ADFC)
; ============================================================
  $ADFC  41                         LOADL_qimm   ; inline operand = 1
  $ADFD  A8 DA 77                   STORE_abs              $77DA (status_active)
  $AE00  8E F3 00                   PUSH_imm2              $00F3
  $AE03  8E E0 A1                   PUSH_imm2              $A1E0
  $AE06  8E 04 A0                   PUSH_imm2              $A004
  $AE09  8D 11                      BYTE_PUSH_imm1         +17
  $AE0B  8D 1C                      BYTE_PUSH_imm1         +28
  $AE0D  63                         PUSH_qimm   ; inline operand = 3
  $AE0E  62                         PUSH_qimm   ; inline operand = 2
  $AE0F  68                         PUSH_qimm   ; inline operand = 8
  $AE10  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $AE14  60                         PUSH_qimm   ; inline operand = 0
  $AE15  E9 20 AD 02                CALL_abs_imm1          $AD20 (draw_status_bar) {bytecode}, $02
  $AE19  8A 3A 73                   LOADL_imm2             $733A (prefecture_array)
  $AE1C  2B                         STORE_quick   ; inline operand = 11
  $AE1D  89 31                      BYTE_LOADL_imm1        +49
  $AE1F  2A                         STORE_quick   ; inline operand = 10
 >$AE20  0B                         LOADL_quick   ; inline operand = 11
  $AE21  8F 16                      BYTE_ADD_imm1          +22
  $AE23  B0                         DEREF
  $AE24  D8 2C AE                   JUMPF_abs              $AE2C
  $AE27  3B                         PUSH_quick   ; inline operand = 11
  $AE28  E9 5A AD 02                CALL_abs_imm1          $AD5A (draw_officer_status) {bytecode}, $02
 >$AE2C  0B                         LOADL_quick   ; inline operand = 11
  $AE2D  8F 18                      BYTE_ADD_imm1          +24
  $AE2F  2B                         STORE_quick   ; inline operand = 11
  $AE30  0A                         LOADL_quick   ; inline operand = 10
  $AE31  D1                         DEC
  $AE32  2A                         STORE_quick   ; inline operand = 10
  $AE33  0A                         LOADL_quick   ; inline operand = 10
  $AE34  D7 20 AE                   JUMPT_abs              $AE20
  $AE37  CF                         RETURN

; ============================================================
; sub $AE38   (frame_off=-32, body @ $AE3D)
; ============================================================
  $AE3D  8D 20                      BYTE_PUSH_imm1         +32
  $AE3F  DE E0 FF                   LEAL_far               $FFE0
  $AE42  B3                         PUSHL
  $AE43  8E E6 79                   PUSH_imm2              $79E6 (palette_buf)
  $AE46  E9 CD E2 06                CALL_abs_imm1          $E2CD (memmove) {bytecode}, $06
  $AE4A  68                         PUSH_qimm   ; inline operand = 8
  $AE4B  DE E0 FF                   LEAL_far               $FFE0
  $AE4E  B3                         PUSHL
  $AE4F  3C                         PUSH_quick   ; inline operand = 12
  $AE50  E9 CD E2 06                CALL_abs_imm1          $E2CD (memmove) {bytecode}, $06
  $AE54  A4 06 7A                   LOADL_abs              $7A06 (palette_loaded)
  $AE57  D8 65 AE                   JUMPF_abs              $AE65
  $AE5A  DE E0 FF                   LEAL_far               $FFE0
  $AE5D  B3                         PUSHL
  $AE5E  E9 02 D6 02                CALL_abs_imm1          $D602 (load_palette) {bytecode}, $02
  $AE62  D6 72 AE                   JUMP_abs               $AE72
 >$AE65  8D 20                      BYTE_PUSH_imm1         +32
  $AE67  8E E6 79                   PUSH_imm2              $79E6 (palette_buf)
  $AE6A  DE E0 FF                   LEAL_far               $FFE0
  $AE6D  B3                         PUSHL
  $AE6E  E9 CD E2 06                CALL_abs_imm1          $E2CD (memmove) {bytecode}, $06
 >$AE72  CF                         RETURN

; ============================================================
; sub $AE73   (frame_off=-80, body @ $AE78)
; ============================================================
  $AE78  0E                         LOADL_quick   ; inline operand = 14
  $AE79  8C 00 1C                   LOADR_imm2             $1C00
  $AE7C  DA                         AND
  $AE7D  5A                         LOADR_qimm   ; inline operand = 10
  $AE7E  BE                         URSHIFT
  $AE7F  2B                         STORE_quick   ; inline operand = 11
  $AE80  0E                         LOADL_quick   ; inline operand = 14
  $AE81  8C 00 03                   LOADR_imm2             $0300
  $AE84  DA                         AND
  $AE85  58                         LOADR_qimm   ; inline operand = 8
  $AE86  BE                         URSHIFT
  $AE87  2A                         STORE_quick   ; inline operand = 10
  $AE88  0E                         LOADL_quick   ; inline operand = 14
  $AE89  8C C0 00                   LOADR_imm2             $00C0
  $AE8C  DA                         AND
  $AE8D  56                         LOADR_qimm   ; inline operand = 6
  $AE8E  BE                         URSHIFT
  $AE8F  29                         STORE_quick   ; inline operand = 9
  $AE90  0E                         LOADL_quick   ; inline operand = 14
  $AE91  8B 30                      BYTE_LOADR_imm1        +48
  $AE93  DA                         AND
  $AE94  54                         LOADR_qimm   ; inline operand = 4
  $AE95  BE                         URSHIFT
  $AE96  28                         STORE_quick   ; inline operand = 8
  $AE97  0E                         LOADL_quick   ; inline operand = 14
  $AE98  5C                         LOADR_qimm   ; inline operand = 12
  $AE99  DA                         AND
  $AE9A  52                         LOADR_qimm   ; inline operand = 2
  $AE9B  BE                         URSHIFT
  $AE9C  27                         STORE_quick   ; inline operand = 7
  $AE9D  0E                         LOADL_quick   ; inline operand = 14
  $AE9E  53                         LOADR_qimm   ; inline operand = 3
  $AE9F  DA                         AND
  $AEA0  26                         STORE_quick   ; inline operand = 6
  $AEA1  0B                         LOADL_quick   ; inline operand = 11
  $AEA2  D5 00 00 05 00 A1 AF B3 AE C2 AF AB ... SWITCH_contig          limit=5   ; .table 5 word targets (contiguous); SWITCH 0=>$AEB3 1=>$AFC2 2=>$B0AB 3=>$B194 4=>$B27D default=>$AFA1
 >$AEB3  8D 14                      BYTE_PUSH_imm1         +20
  $AEB5  DE D6 FF                   LEAL_far               $FFD6
  $AEB8  B3                         PUSHL
  $AEB9  0A                         LOADL_quick   ; inline operand = 10
  $AEBA  D2                         LSHIFT1
  $AEBB  8C 4F BE                   LOADR_imm2             $BE4F
  $AEBE  BB                         ADD
  $AEBF  B0                         DEREF
  $AEC0  B3                         PUSHL
  $AEC1  8E F4 00                   PUSH_imm2              $00F4
  $AEC4  62                         PUSH_qimm   ; inline operand = 2
  $AEC5  E9 DC F2 0A                CALL_abs_imm1          $F2DC (memcpy_banked) {native}, $0A
  $AEC9  6A                         PUSH_qimm   ; inline operand = 10
  $AECA  DE EA FF                   LEAL_far               $FFEA
  $AECD  B3                         PUSHL
  $AECE  06                         LOADL_quick   ; inline operand = 6
  $AECF  74                         ADD_qimm   ; inline operand = 4
  $AED0  D2                         LSHIFT1
  $AED1  8C 4F BE                   LOADR_imm2             $BE4F
  $AED4  BB                         ADD
  $AED5  B0                         DEREF
  $AED6  B3                         PUSHL
  $AED7  8E F4 00                   PUSH_imm2              $00F4
  $AEDA  62                         PUSH_qimm   ; inline operand = 2
  $AEDB  E9 DC F2 0A                CALL_abs_imm1          $F2DC (memcpy_banked) {native}, $0A
  $AEDF  63                         PUSH_qimm   ; inline operand = 3
  $AEE0  DE E0 FF                   LEAL_far               $FFE0
  $AEE3  B3                         PUSHL
  $AEE4  09                         LOADL_quick   ; inline operand = 9
  $AEE5  78                         ADD_qimm   ; inline operand = 8
  $AEE6  D2                         LSHIFT1
  $AEE7  8C 4F BE                   LOADR_imm2             $BE4F
  $AEEA  BB                         ADD
  $AEEB  B0                         DEREF
  $AEEC  B3                         PUSHL
  $AEED  8E F4 00                   PUSH_imm2              $00F4
  $AEF0  62                         PUSH_qimm   ; inline operand = 2
  $AEF1  E9 DC F2 0A                CALL_abs_imm1          $F2DC (memcpy_banked) {native}, $0A
  $AEF5  63                         PUSH_qimm   ; inline operand = 3
  $AEF6  DE E5 FF                   LEAL_far               $FFE5
  $AEF9  B3                         PUSHL
  $AEFA  08                         LOADL_quick   ; inline operand = 8
  $AEFB  7C                         ADD_qimm   ; inline operand = 12
  $AEFC  D2                         LSHIFT1
  $AEFD  8C 4F BE                   LOADR_imm2             $BE4F
  $AF00  BB                         ADD
  $AF01  B0                         DEREF
  $AF02  B3                         PUSHL
  $AF03  8E F4 00                   PUSH_imm2              $00F4
  $AF06  62                         PUSH_qimm   ; inline operand = 2
  $AF07  E9 DC F2 0A                CALL_abs_imm1          $F2DC (memcpy_banked) {native}, $0A
  $AF0B  63                         PUSH_qimm   ; inline operand = 3
  $AF0C  DE EA FF                   LEAL_far               $FFEA
  $AF0F  B3                         PUSHL
  $AF10  07                         LOADL_quick   ; inline operand = 7
  $AF11  8F 10                      BYTE_ADD_imm1          +16
  $AF13  D2                         LSHIFT1
  $AF14  8C 4F BE                   LOADR_imm2             $BE4F
  $AF17  BB                         ADD
  $AF18  B0                         DEREF
  $AF19  B3                         PUSHL
  $AF1A  8E F4 00                   PUSH_imm2              $00F4
  $AF1D  62                         PUSH_qimm   ; inline operand = 2
  $AF1E  E9 DC F2 0A                CALL_abs_imm1          $F2DC (memcpy_banked) {native}, $0A
  $AF22  8D 14                      BYTE_PUSH_imm1         +20
  $AF24  DE B8 FF                   LEAL_far               $FFB8
  $AF27  B3                         PUSHL
  $AF28  0A                         LOADL_quick   ; inline operand = 10
  $AF29  D2                         LSHIFT1
  $AF2A  8C 77 BE                   LOADR_imm2             $BE77
  $AF2D  BB                         ADD
  $AF2E  B0                         DEREF
  $AF2F  B3                         PUSHL
  $AF30  8E F4 00                   PUSH_imm2              $00F4
  $AF33  62                         PUSH_qimm   ; inline operand = 2
  $AF34  E9 DC F2 0A                CALL_abs_imm1          $F2DC (memcpy_banked) {native}, $0A
  $AF38  6A                         PUSH_qimm   ; inline operand = 10
  $AF39  DE CC FF                   LEAL_far               $FFCC
  $AF3C  B3                         PUSHL
  $AF3D  06                         LOADL_quick   ; inline operand = 6
  $AF3E  74                         ADD_qimm   ; inline operand = 4
  $AF3F  D2                         LSHIFT1
  $AF40  8C 77 BE                   LOADR_imm2             $BE77
  $AF43  BB                         ADD
  $AF44  B0                         DEREF
  $AF45  B3                         PUSHL
  $AF46  8E F4 00                   PUSH_imm2              $00F4
  $AF49  62                         PUSH_qimm   ; inline operand = 2
  $AF4A  E9 DC F2 0A                CALL_abs_imm1          $F2DC (memcpy_banked) {native}, $0A
  $AF4E  63                         PUSH_qimm   ; inline operand = 3
  $AF4F  DE C2 FF                   LEAL_far               $FFC2
  $AF52  B3                         PUSHL
  $AF53  09                         LOADL_quick   ; inline operand = 9
  $AF54  78                         ADD_qimm   ; inline operand = 8
  $AF55  D2                         LSHIFT1
  $AF56  8C 77 BE                   LOADR_imm2             $BE77
  $AF59  BB                         ADD
  $AF5A  B0                         DEREF
  $AF5B  B3                         PUSHL
  $AF5C  8E F4 00                   PUSH_imm2              $00F4
  $AF5F  62                         PUSH_qimm   ; inline operand = 2
  $AF60  E9 DC F2 0A                CALL_abs_imm1          $F2DC (memcpy_banked) {native}, $0A
  $AF64  63                         PUSH_qimm   ; inline operand = 3
  $AF65  DE C7 FF                   LEAL_far               $FFC7
  $AF68  B3                         PUSHL
  $AF69  08                         LOADL_quick   ; inline operand = 8
  $AF6A  7C                         ADD_qimm   ; inline operand = 12
  $AF6B  D2                         LSHIFT1
  $AF6C  8C 77 BE                   LOADR_imm2             $BE77
  $AF6F  BB                         ADD
  $AF70  B0                         DEREF
  $AF71  B3                         PUSHL
  $AF72  8E F4 00                   PUSH_imm2              $00F4
  $AF75  62                         PUSH_qimm   ; inline operand = 2
  $AF76  E9 DC F2 0A                CALL_abs_imm1          $F2DC (memcpy_banked) {native}, $0A
  $AF7A  63                         PUSH_qimm   ; inline operand = 3
  $AF7B  DE CC FF                   LEAL_far               $FFCC
  $AF7E  B3                         PUSHL
  $AF7F  07                         LOADL_quick   ; inline operand = 7
  $AF80  8F 10                      BYTE_ADD_imm1          +16
  $AF82  D2                         LSHIFT1
  $AF83  8C 77 BE                   LOADR_imm2             $BE77
  $AF86  BB                         ADD
  $AF87  B0                         DEREF
  $AF88  B3                         PUSHL
  $AF89  8E F4 00                   PUSH_imm2              $00F4
  $AF8C  62                         PUSH_qimm   ; inline operand = 2
  $AF8D  E9 DC F2 0A                CALL_abs_imm1          $F2DC (memcpy_banked) {native}, $0A
  $AF91  68                         PUSH_qimm   ; inline operand = 8
  $AF92  DE B0 FF                   LEAL_far               $FFB0
  $AF95  B3                         PUSHL
  $AF96  8E C4 A5                   PUSH_imm2              $A5C4
 >$AF99  8E F4 00                   PUSH_imm2              $00F4
  $AF9C  62                         PUSH_qimm   ; inline operand = 2
  $AF9D  E9 DC F2 0A                CALL_abs_imm1          $F2DC (memcpy_banked) {native}, $0A
 >$AFA1  DE B0 FF                   LEAL_far               $FFB0
  $AFA4  B3                         PUSHL
  $AFA5  E9 38 AE 02                CALL_abs_imm1          $AE38 (swap_palette_ctx) {bytecode}, $02
  $AFA9  62                         PUSH_qimm   ; inline operand = 2
  $AFAA  64                         PUSH_qimm   ; inline operand = 4
  $AFAB  E9 3F EE 04                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $04
  $AFAF  B3                         PUSHL
  $AFB0  DE B8 FF                   LEAL_far               $FFB8
  $AFB3  B3                         PUSHL
  $AFB4  DE D6 FF                   LEAL_far               $FFD6
  $AFB7  B3                         PUSHL
  $AFB8  66                         PUSH_qimm   ; inline operand = 6
  $AFB9  65                         PUSH_qimm   ; inline operand = 5
  $AFBA  3D                         PUSH_quick   ; inline operand = 13
  $AFBB  3C                         PUSH_quick   ; inline operand = 12
  $AFBC  68                         PUSH_qimm   ; inline operand = 8
  $AFBD  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $AFC1  CF                         RETURN
 >$AFC2  8D 14                      BYTE_PUSH_imm1         +20
  $AFC4  DE D6 FF                   LEAL_far               $FFD6
  $AFC7  B3                         PUSHL
  $AFC8  0A                         LOADL_quick   ; inline operand = 10
  $AFC9  D2                         LSHIFT1
  $AFCA  8C 9F BE                   LOADR_imm2             $BE9F
  $AFCD  BB                         ADD
  $AFCE  B0                         DEREF
  $AFCF  B3                         PUSHL
  $AFD0  8E F4 00                   PUSH_imm2              $00F4
  $AFD3  62                         PUSH_qimm   ; inline operand = 2
  $AFD4  E9 DC F2 0A                CALL_abs_imm1          $F2DC (memcpy_banked) {native}, $0A
  $AFD8  6A                         PUSH_qimm   ; inline operand = 10
  $AFD9  DE EA FF                   LEAL_far               $FFEA
  $AFDC  B3                         PUSHL
  $AFDD  06                         LOADL_quick   ; inline operand = 6
  $AFDE  74                         ADD_qimm   ; inline operand = 4
  $AFDF  D2                         LSHIFT1
  $AFE0  8C 9F BE                   LOADR_imm2             $BE9F
  $AFE3  BB                         ADD
  $AFE4  B0                         DEREF
  $AFE5  B3                         PUSHL
  $AFE6  8E F4 00                   PUSH_imm2              $00F4
  $AFE9  62                         PUSH_qimm   ; inline operand = 2
  $AFEA  E9 DC F2 0A                CALL_abs_imm1          $F2DC (memcpy_banked) {native}, $0A
  $AFEE  63                         PUSH_qimm   ; inline operand = 3
  $AFEF  DE E2 FF                   LEAL_far               $FFE2
  $AFF2  B3                         PUSHL
  $AFF3  09                         LOADL_quick   ; inline operand = 9
  $AFF4  78                         ADD_qimm   ; inline operand = 8
  $AFF5  D2                         LSHIFT1
  $AFF6  8C 9F BE                   LOADR_imm2             $BE9F
  $AFF9  BB                         ADD
  $AFFA  B0                         DEREF
  $AFFB  B3                         PUSHL
  $AFFC  8E F4 00                   PUSH_imm2              $00F4
  $AFFF  62                         PUSH_qimm   ; inline operand = 2
  $B000  E9 DC F2 0A                CALL_abs_imm1          $F2DC (memcpy_banked) {native}, $0A
  $B004  63                         PUSH_qimm   ; inline operand = 3
  $B005  DE E7 FF                   LEAL_far               $FFE7
  $B008  B3                         PUSHL
  $B009  08                         LOADL_quick   ; inline operand = 8
  $B00A  7C                         ADD_qimm   ; inline operand = 12
  $B00B  D2                         LSHIFT1
  $B00C  8C 9F BE                   LOADR_imm2             $BE9F
  $B00F  BB                         ADD
  $B010  B0                         DEREF
  $B011  B3                         PUSHL
  $B012  8E F4 00                   PUSH_imm2              $00F4
  $B015  62                         PUSH_qimm   ; inline operand = 2
  $B016  E9 DC F2 0A                CALL_abs_imm1          $F2DC (memcpy_banked) {native}, $0A
  $B01A  62                         PUSH_qimm   ; inline operand = 2
  $B01B  DE ED FF                   LEAL_far               $FFED
  $B01E  B3                         PUSHL
  $B01F  07                         LOADL_quick   ; inline operand = 7
  $B020  8F 10                      BYTE_ADD_imm1          +16
  $B022  D2                         LSHIFT1
  $B023  8C 9F BE                   LOADR_imm2             $BE9F
  $B026  BB                         ADD
  $B027  B0                         DEREF
  $B028  B3                         PUSHL
  $B029  8E F4 00                   PUSH_imm2              $00F4
  $B02C  62                         PUSH_qimm   ; inline operand = 2
  $B02D  E9 DC F2 0A                CALL_abs_imm1          $F2DC (memcpy_banked) {native}, $0A
  $B031  8D 14                      BYTE_PUSH_imm1         +20
  $B033  DE B8 FF                   LEAL_far               $FFB8
  $B036  B3                         PUSHL
  $B037  0A                         LOADL_quick   ; inline operand = 10
  $B038  D2                         LSHIFT1
  $B039  8C C7 BE                   LOADR_imm2             $BEC7
  $B03C  BB                         ADD
  $B03D  B0                         DEREF
  $B03E  B3                         PUSHL
  $B03F  8E F4 00                   PUSH_imm2              $00F4
  $B042  62                         PUSH_qimm   ; inline operand = 2
  $B043  E9 DC F2 0A                CALL_abs_imm1          $F2DC (memcpy_banked) {native}, $0A
  $B047  6A                         PUSH_qimm   ; inline operand = 10
  $B048  DE CC FF                   LEAL_far               $FFCC
  $B04B  B3                         PUSHL
  $B04C  06                         LOADL_quick   ; inline operand = 6
  $B04D  74                         ADD_qimm   ; inline operand = 4
  $B04E  D2                         LSHIFT1
  $B04F  8C C7 BE                   LOADR_imm2             $BEC7
  $B052  BB                         ADD
  $B053  B0                         DEREF
  $B054  B3                         PUSHL
  $B055  8E F4 00                   PUSH_imm2              $00F4
  $B058  62                         PUSH_qimm   ; inline operand = 2
  $B059  E9 DC F2 0A                CALL_abs_imm1          $F2DC (memcpy_banked) {native}, $0A
  $B05D  63                         PUSH_qimm   ; inline operand = 3
  $B05E  DE C4 FF                   LEAL_far               $FFC4
  $B061  B3                         PUSHL
  $B062  09                         LOADL_quick   ; inline operand = 9
  $B063  78                         ADD_qimm   ; inline operand = 8
  $B064  D2                         LSHIFT1
  $B065  8C C7 BE                   LOADR_imm2             $BEC7
  $B068  BB                         ADD
  $B069  B0                         DEREF
  $B06A  B3                         PUSHL
  $B06B  8E F4 00                   PUSH_imm2              $00F4
  $B06E  62                         PUSH_qimm   ; inline operand = 2
  $B06F  E9 DC F2 0A                CALL_abs_imm1          $F2DC (memcpy_banked) {native}, $0A
  $B073  63                         PUSH_qimm   ; inline operand = 3
  $B074  DE C9 FF                   LEAL_far               $FFC9
  $B077  B3                         PUSHL
  $B078  08                         LOADL_quick   ; inline operand = 8
  $B079  7C                         ADD_qimm   ; inline operand = 12
  $B07A  D2                         LSHIFT1
  $B07B  8C C7 BE                   LOADR_imm2             $BEC7
  $B07E  BB                         ADD
  $B07F  B0                         DEREF
  $B080  B3                         PUSHL
  $B081  8E F4 00                   PUSH_imm2              $00F4
  $B084  62                         PUSH_qimm   ; inline operand = 2
  $B085  E9 DC F2 0A                CALL_abs_imm1          $F2DC (memcpy_banked) {native}, $0A
  $B089  62                         PUSH_qimm   ; inline operand = 2
  $B08A  DE CF FF                   LEAL_far               $FFCF
  $B08D  B3                         PUSHL
  $B08E  07                         LOADL_quick   ; inline operand = 7
  $B08F  8F 10                      BYTE_ADD_imm1          +16
  $B091  D2                         LSHIFT1
  $B092  8C C7 BE                   LOADR_imm2             $BEC7
  $B095  BB                         ADD
  $B096  B0                         DEREF
  $B097  B3                         PUSHL
  $B098  8E F4 00                   PUSH_imm2              $00F4
  $B09B  62                         PUSH_qimm   ; inline operand = 2
  $B09C  E9 DC F2 0A                CALL_abs_imm1          $F2DC (memcpy_banked) {native}, $0A
  $B0A0  68                         PUSH_qimm   ; inline operand = 8
  $B0A1  DE B0 FF                   LEAL_far               $FFB0
  $B0A4  B3                         PUSHL
  $B0A5  8E CC A5                   PUSH_imm2              $A5CC
  $B0A8  D6 99 AF                   JUMP_abs               $AF99
 >$B0AB  8D 14                      BYTE_PUSH_imm1         +20
  $B0AD  DE D6 FF                   LEAL_far               $FFD6
  $B0B0  B3                         PUSHL
  $B0B1  0A                         LOADL_quick   ; inline operand = 10
  $B0B2  D2                         LSHIFT1
  $B0B3  8C EF BE                   LOADR_imm2             $BEEF
  $B0B6  BB                         ADD
  $B0B7  B0                         DEREF
  $B0B8  B3                         PUSHL
  $B0B9  8E F4 00                   PUSH_imm2              $00F4
  $B0BC  62                         PUSH_qimm   ; inline operand = 2
  $B0BD  E9 DC F2 0A                CALL_abs_imm1          $F2DC (memcpy_banked) {native}, $0A
  $B0C1  6A                         PUSH_qimm   ; inline operand = 10
  $B0C2  DE EA FF                   LEAL_far               $FFEA
  $B0C5  B3                         PUSHL
  $B0C6  06                         LOADL_quick   ; inline operand = 6
  $B0C7  74                         ADD_qimm   ; inline operand = 4
  $B0C8  D2                         LSHIFT1
  $B0C9  8C EF BE                   LOADR_imm2             $BEEF
  $B0CC  BB                         ADD
  $B0CD  B0                         DEREF
  $B0CE  B3                         PUSHL
  $B0CF  8E F4 00                   PUSH_imm2              $00F4
  $B0D2  62                         PUSH_qimm   ; inline operand = 2
  $B0D3  E9 DC F2 0A                CALL_abs_imm1          $F2DC (memcpy_banked) {native}, $0A
  $B0D7  63                         PUSH_qimm   ; inline operand = 3
  $B0D8  DE E1 FF                   LEAL_far               $FFE1
  $B0DB  B3                         PUSHL
  $B0DC  09                         LOADL_quick   ; inline operand = 9
  $B0DD  78                         ADD_qimm   ; inline operand = 8
  $B0DE  D2                         LSHIFT1
  $B0DF  8C EF BE                   LOADR_imm2             $BEEF
  $B0E2  BB                         ADD
  $B0E3  B0                         DEREF
  $B0E4  B3                         PUSHL
  $B0E5  8E F4 00                   PUSH_imm2              $00F4
  $B0E8  62                         PUSH_qimm   ; inline operand = 2
  $B0E9  E9 DC F2 0A                CALL_abs_imm1          $F2DC (memcpy_banked) {native}, $0A
  $B0ED  61                         PUSH_qimm   ; inline operand = 1
  $B0EE  DE E7 FF                   LEAL_far               $FFE7
  $B0F1  B3                         PUSHL
  $B0F2  08                         LOADL_quick   ; inline operand = 8
  $B0F3  7C                         ADD_qimm   ; inline operand = 12
  $B0F4  D2                         LSHIFT1
  $B0F5  8C EF BE                   LOADR_imm2             $BEEF
  $B0F8  BB                         ADD
  $B0F9  B0                         DEREF
  $B0FA  B3                         PUSHL
  $B0FB  8E F4 00                   PUSH_imm2              $00F4
  $B0FE  62                         PUSH_qimm   ; inline operand = 2
  $B0FF  E9 DC F2 0A                CALL_abs_imm1          $F2DC (memcpy_banked) {native}, $0A
  $B103  61                         PUSH_qimm   ; inline operand = 1
  $B104  DE EC FF                   LEAL_far               $FFEC
  $B107  B3                         PUSHL
  $B108  07                         LOADL_quick   ; inline operand = 7
  $B109  8F 10                      BYTE_ADD_imm1          +16
  $B10B  D2                         LSHIFT1
  $B10C  8C EF BE                   LOADR_imm2             $BEEF
  $B10F  BB                         ADD
  $B110  B0                         DEREF
  $B111  B3                         PUSHL
  $B112  8E F4 00                   PUSH_imm2              $00F4
  $B115  62                         PUSH_qimm   ; inline operand = 2
  $B116  E9 DC F2 0A                CALL_abs_imm1          $F2DC (memcpy_banked) {native}, $0A
  $B11A  8D 14                      BYTE_PUSH_imm1         +20
  $B11C  DE B8 FF                   LEAL_far               $FFB8
  $B11F  B3                         PUSHL
  $B120  0A                         LOADL_quick   ; inline operand = 10
  $B121  D2                         LSHIFT1
  $B122  8C 17 BF                   LOADR_imm2             $BF17
  $B125  BB                         ADD
  $B126  B0                         DEREF
  $B127  B3                         PUSHL
  $B128  8E F4 00                   PUSH_imm2              $00F4
  $B12B  62                         PUSH_qimm   ; inline operand = 2
  $B12C  E9 DC F2 0A                CALL_abs_imm1          $F2DC (memcpy_banked) {native}, $0A
  $B130  6A                         PUSH_qimm   ; inline operand = 10
  $B131  DE CC FF                   LEAL_far               $FFCC
  $B134  B3                         PUSHL
  $B135  06                         LOADL_quick   ; inline operand = 6
  $B136  74                         ADD_qimm   ; inline operand = 4
  $B137  D2                         LSHIFT1
  $B138  8C 17 BF                   LOADR_imm2             $BF17
  $B13B  BB                         ADD
  $B13C  B0                         DEREF
  $B13D  B3                         PUSHL
  $B13E  8E F4 00                   PUSH_imm2              $00F4
  $B141  62                         PUSH_qimm   ; inline operand = 2
  $B142  E9 DC F2 0A                CALL_abs_imm1          $F2DC (memcpy_banked) {native}, $0A
  $B146  63                         PUSH_qimm   ; inline operand = 3
  $B147  DE C3 FF                   LEAL_far               $FFC3
  $B14A  B3                         PUSHL
  $B14B  09                         LOADL_quick   ; inline operand = 9
  $B14C  78                         ADD_qimm   ; inline operand = 8
  $B14D  D2                         LSHIFT1
  $B14E  8C 17 BF                   LOADR_imm2             $BF17
  $B151  BB                         ADD
  $B152  B0                         DEREF
  $B153  B3                         PUSHL
  $B154  8E F4 00                   PUSH_imm2              $00F4
  $B157  62                         PUSH_qimm   ; inline operand = 2
  $B158  E9 DC F2 0A                CALL_abs_imm1          $F2DC (memcpy_banked) {native}, $0A
  $B15C  61                         PUSH_qimm   ; inline operand = 1
  $B15D  DE C9 FF                   LEAL_far               $FFC9
  $B160  B3                         PUSHL
  $B161  08                         LOADL_quick   ; inline operand = 8
  $B162  7C                         ADD_qimm   ; inline operand = 12
  $B163  D2                         LSHIFT1
  $B164  8C 17 BF                   LOADR_imm2             $BF17
  $B167  BB                         ADD
  $B168  B0                         DEREF
  $B169  B3                         PUSHL
  $B16A  8E F4 00                   PUSH_imm2              $00F4
  $B16D  62                         PUSH_qimm   ; inline operand = 2
  $B16E  E9 DC F2 0A                CALL_abs_imm1          $F2DC (memcpy_banked) {native}, $0A
  $B172  61                         PUSH_qimm   ; inline operand = 1
  $B173  DE CE FF                   LEAL_far               $FFCE
  $B176  B3                         PUSHL
  $B177  07                         LOADL_quick   ; inline operand = 7
  $B178  8F 10                      BYTE_ADD_imm1          +16
  $B17A  D2                         LSHIFT1
  $B17B  8C 17 BF                   LOADR_imm2             $BF17
  $B17E  BB                         ADD
  $B17F  B0                         DEREF
  $B180  B3                         PUSHL
  $B181  8E F4 00                   PUSH_imm2              $00F4
  $B184  62                         PUSH_qimm   ; inline operand = 2
  $B185  E9 DC F2 0A                CALL_abs_imm1          $F2DC (memcpy_banked) {native}, $0A
  $B189  68                         PUSH_qimm   ; inline operand = 8
  $B18A  DE B0 FF                   LEAL_far               $FFB0
  $B18D  B3                         PUSHL
  $B18E  8E D4 A5                   PUSH_imm2              $A5D4
  $B191  D6 99 AF                   JUMP_abs               $AF99
 >$B194  8D 14                      BYTE_PUSH_imm1         +20
  $B196  DE D6 FF                   LEAL_far               $FFD6
  $B199  B3                         PUSHL
  $B19A  0A                         LOADL_quick   ; inline operand = 10
  $B19B  D2                         LSHIFT1
  $B19C  8C 3F BF                   LOADR_imm2             $BF3F
  $B19F  BB                         ADD
  $B1A0  B0                         DEREF
  $B1A1  B3                         PUSHL
  $B1A2  8E F4 00                   PUSH_imm2              $00F4
  $B1A5  62                         PUSH_qimm   ; inline operand = 2
  $B1A6  E9 DC F2 0A                CALL_abs_imm1          $F2DC (memcpy_banked) {native}, $0A
  $B1AA  6A                         PUSH_qimm   ; inline operand = 10
  $B1AB  DE EA FF                   LEAL_far               $FFEA
  $B1AE  B3                         PUSHL
  $B1AF  06                         LOADL_quick   ; inline operand = 6
  $B1B0  74                         ADD_qimm   ; inline operand = 4
  $B1B1  D2                         LSHIFT1
  $B1B2  8C 3F BF                   LOADR_imm2             $BF3F
  $B1B5  BB                         ADD
  $B1B6  B0                         DEREF
  $B1B7  B3                         PUSHL
  $B1B8  8E F4 00                   PUSH_imm2              $00F4
  $B1BB  62                         PUSH_qimm   ; inline operand = 2
  $B1BC  E9 DC F2 0A                CALL_abs_imm1          $F2DC (memcpy_banked) {native}, $0A
  $B1C0  63                         PUSH_qimm   ; inline operand = 3
  $B1C1  DE E2 FF                   LEAL_far               $FFE2
  $B1C4  B3                         PUSHL
  $B1C5  09                         LOADL_quick   ; inline operand = 9
  $B1C6  78                         ADD_qimm   ; inline operand = 8
  $B1C7  D2                         LSHIFT1
  $B1C8  8C 3F BF                   LOADR_imm2             $BF3F
  $B1CB  BB                         ADD
  $B1CC  B0                         DEREF
  $B1CD  B3                         PUSHL
  $B1CE  8E F4 00                   PUSH_imm2              $00F4
  $B1D1  62                         PUSH_qimm   ; inline operand = 2
  $B1D2  E9 DC F2 0A                CALL_abs_imm1          $F2DC (memcpy_banked) {native}, $0A
  $B1D6  62                         PUSH_qimm   ; inline operand = 2
  $B1D7  DE E7 FF                   LEAL_far               $FFE7
  $B1DA  B3                         PUSHL
  $B1DB  08                         LOADL_quick   ; inline operand = 8
  $B1DC  7C                         ADD_qimm   ; inline operand = 12
  $B1DD  D2                         LSHIFT1
  $B1DE  8C 3F BF                   LOADR_imm2             $BF3F
  $B1E1  BB                         ADD
  $B1E2  B0                         DEREF
  $B1E3  B3                         PUSHL
  $B1E4  8E F4 00                   PUSH_imm2              $00F4
  $B1E7  62                         PUSH_qimm   ; inline operand = 2
  $B1E8  E9 DC F2 0A                CALL_abs_imm1          $F2DC (memcpy_banked) {native}, $0A
  $B1EC  62                         PUSH_qimm   ; inline operand = 2
  $B1ED  DE EC FF                   LEAL_far               $FFEC
  $B1F0  B3                         PUSHL
  $B1F1  07                         LOADL_quick   ; inline operand = 7
  $B1F2  8F 10                      BYTE_ADD_imm1          +16
  $B1F4  D2                         LSHIFT1
  $B1F5  8C 3F BF                   LOADR_imm2             $BF3F
  $B1F8  BB                         ADD
  $B1F9  B0                         DEREF
  $B1FA  B3                         PUSHL
  $B1FB  8E F4 00                   PUSH_imm2              $00F4
  $B1FE  62                         PUSH_qimm   ; inline operand = 2
  $B1FF  E9 DC F2 0A                CALL_abs_imm1          $F2DC (memcpy_banked) {native}, $0A
  $B203  8D 14                      BYTE_PUSH_imm1         +20
  $B205  DE B8 FF                   LEAL_far               $FFB8
  $B208  B3                         PUSHL
  $B209  0A                         LOADL_quick   ; inline operand = 10
  $B20A  D2                         LSHIFT1
  $B20B  8C 67 BF                   LOADR_imm2             $BF67
  $B20E  BB                         ADD
  $B20F  B0                         DEREF
  $B210  B3                         PUSHL
  $B211  8E F4 00                   PUSH_imm2              $00F4
  $B214  62                         PUSH_qimm   ; inline operand = 2
  $B215  E9 DC F2 0A                CALL_abs_imm1          $F2DC (memcpy_banked) {native}, $0A
  $B219  6A                         PUSH_qimm   ; inline operand = 10
  $B21A  DE CC FF                   LEAL_far               $FFCC
  $B21D  B3                         PUSHL
  $B21E  06                         LOADL_quick   ; inline operand = 6
  $B21F  74                         ADD_qimm   ; inline operand = 4
  $B220  D2                         LSHIFT1
  $B221  8C 67 BF                   LOADR_imm2             $BF67
  $B224  BB                         ADD
  $B225  B0                         DEREF
  $B226  B3                         PUSHL
  $B227  8E F4 00                   PUSH_imm2              $00F4
  $B22A  62                         PUSH_qimm   ; inline operand = 2
  $B22B  E9 DC F2 0A                CALL_abs_imm1          $F2DC (memcpy_banked) {native}, $0A
  $B22F  63                         PUSH_qimm   ; inline operand = 3
  $B230  DE C4 FF                   LEAL_far               $FFC4
  $B233  B3                         PUSHL
  $B234  09                         LOADL_quick   ; inline operand = 9
  $B235  78                         ADD_qimm   ; inline operand = 8
  $B236  D2                         LSHIFT1
  $B237  8C 67 BF                   LOADR_imm2             $BF67
  $B23A  BB                         ADD
  $B23B  B0                         DEREF
  $B23C  B3                         PUSHL
  $B23D  8E F4 00                   PUSH_imm2              $00F4
  $B240  62                         PUSH_qimm   ; inline operand = 2
  $B241  E9 DC F2 0A                CALL_abs_imm1          $F2DC (memcpy_banked) {native}, $0A
  $B245  62                         PUSH_qimm   ; inline operand = 2
  $B246  DE C9 FF                   LEAL_far               $FFC9
  $B249  B3                         PUSHL
  $B24A  08                         LOADL_quick   ; inline operand = 8
  $B24B  7C                         ADD_qimm   ; inline operand = 12
  $B24C  D2                         LSHIFT1
  $B24D  8C 67 BF                   LOADR_imm2             $BF67
  $B250  BB                         ADD
  $B251  B0                         DEREF
  $B252  B3                         PUSHL
  $B253  8E F4 00                   PUSH_imm2              $00F4
  $B256  62                         PUSH_qimm   ; inline operand = 2
  $B257  E9 DC F2 0A                CALL_abs_imm1          $F2DC (memcpy_banked) {native}, $0A
  $B25B  62                         PUSH_qimm   ; inline operand = 2
  $B25C  DE CE FF                   LEAL_far               $FFCE
  $B25F  B3                         PUSHL
  $B260  07                         LOADL_quick   ; inline operand = 7
  $B261  8F 10                      BYTE_ADD_imm1          +16
  $B263  D2                         LSHIFT1
  $B264  8C 67 BF                   LOADR_imm2             $BF67
  $B267  BB                         ADD
  $B268  B0                         DEREF
  $B269  B3                         PUSHL
  $B26A  8E F4 00                   PUSH_imm2              $00F4
  $B26D  62                         PUSH_qimm   ; inline operand = 2
  $B26E  E9 DC F2 0A                CALL_abs_imm1          $F2DC (memcpy_banked) {native}, $0A
  $B272  68                         PUSH_qimm   ; inline operand = 8
  $B273  DE B0 FF                   LEAL_far               $FFB0
  $B276  B3                         PUSHL
  $B277  8E DC A5                   PUSH_imm2              $A5DC
  $B27A  D6 99 AF                   JUMP_abs               $AF99
 >$B27D  8D 14                      BYTE_PUSH_imm1         +20
  $B27F  DE D6 FF                   LEAL_far               $FFD6
  $B282  B3                         PUSHL
  $B283  0A                         LOADL_quick   ; inline operand = 10
  $B284  D2                         LSHIFT1
  $B285  8C 8F BF                   LOADR_imm2             $BF8F
  $B288  BB                         ADD
  $B289  B0                         DEREF
  $B28A  B3                         PUSHL
  $B28B  8E F4 00                   PUSH_imm2              $00F4
  $B28E  62                         PUSH_qimm   ; inline operand = 2
  $B28F  E9 DC F2 0A                CALL_abs_imm1          $F2DC (memcpy_banked) {native}, $0A
  $B293  6A                         PUSH_qimm   ; inline operand = 10
  $B294  DE EA FF                   LEAL_far               $FFEA
  $B297  B3                         PUSHL
  $B298  06                         LOADL_quick   ; inline operand = 6
  $B299  74                         ADD_qimm   ; inline operand = 4
  $B29A  D2                         LSHIFT1
  $B29B  8C 8F BF                   LOADR_imm2             $BF8F
  $B29E  BB                         ADD
  $B29F  B0                         DEREF
  $B2A0  B3                         PUSHL
  $B2A1  8E F4 00                   PUSH_imm2              $00F4
  $B2A4  62                         PUSH_qimm   ; inline operand = 2
  $B2A5  E9 DC F2 0A                CALL_abs_imm1          $F2DC (memcpy_banked) {native}, $0A
  $B2A9  63                         PUSH_qimm   ; inline operand = 3
  $B2AA  DE E1 FF                   LEAL_far               $FFE1
  $B2AD  B3                         PUSHL
  $B2AE  09                         LOADL_quick   ; inline operand = 9
  $B2AF  78                         ADD_qimm   ; inline operand = 8
  $B2B0  D2                         LSHIFT1
  $B2B1  8C 8F BF                   LOADR_imm2             $BF8F
  $B2B4  BB                         ADD
  $B2B5  B0                         DEREF
  $B2B6  B3                         PUSHL
  $B2B7  8E F4 00                   PUSH_imm2              $00F4
  $B2BA  62                         PUSH_qimm   ; inline operand = 2
  $B2BB  E9 DC F2 0A                CALL_abs_imm1          $F2DC (memcpy_banked) {native}, $0A
  $B2BF  61                         PUSH_qimm   ; inline operand = 1
  $B2C0  DE E7 FF                   LEAL_far               $FFE7
  $B2C3  B3                         PUSHL
  $B2C4  08                         LOADL_quick   ; inline operand = 8
  $B2C5  7C                         ADD_qimm   ; inline operand = 12
  $B2C6  D2                         LSHIFT1
  $B2C7  8C 8F BF                   LOADR_imm2             $BF8F
  $B2CA  BB                         ADD
  $B2CB  B0                         DEREF
  $B2CC  B3                         PUSHL
  $B2CD  8E F4 00                   PUSH_imm2              $00F4
  $B2D0  62                         PUSH_qimm   ; inline operand = 2
  $B2D1  E9 DC F2 0A                CALL_abs_imm1          $F2DC (memcpy_banked) {native}, $0A
  $B2D5  61                         PUSH_qimm   ; inline operand = 1
  $B2D6  DE EC FF                   LEAL_far               $FFEC
  $B2D9  B3                         PUSHL
  $B2DA  07                         LOADL_quick   ; inline operand = 7
  $B2DB  8F 10                      BYTE_ADD_imm1          +16
  $B2DD  D2                         LSHIFT1
  $B2DE  8C 8F BF                   LOADR_imm2             $BF8F
  $B2E1  BB                         ADD
  $B2E2  B0                         DEREF
  $B2E3  B3                         PUSHL
  $B2E4  8E F4 00                   PUSH_imm2              $00F4
  $B2E7  62                         PUSH_qimm   ; inline operand = 2
  $B2E8  E9 DC F2 0A                CALL_abs_imm1          $F2DC (memcpy_banked) {native}, $0A
  $B2EC  8D 14                      BYTE_PUSH_imm1         +20
  $B2EE  DE B8 FF                   LEAL_far               $FFB8
  $B2F1  B3                         PUSHL
  $B2F2  0A                         LOADL_quick   ; inline operand = 10
  $B2F3  D2                         LSHIFT1
  $B2F4  8C B7 BF                   LOADR_imm2             $BFB7
  $B2F7  BB                         ADD
  $B2F8  B0                         DEREF
  $B2F9  B3                         PUSHL
  $B2FA  8E F4 00                   PUSH_imm2              $00F4
  $B2FD  62                         PUSH_qimm   ; inline operand = 2
  $B2FE  E9 DC F2 0A                CALL_abs_imm1          $F2DC (memcpy_banked) {native}, $0A
  $B302  6A                         PUSH_qimm   ; inline operand = 10
  $B303  DE CC FF                   LEAL_far               $FFCC
  $B306  B3                         PUSHL
  $B307  06                         LOADL_quick   ; inline operand = 6
  $B308  74                         ADD_qimm   ; inline operand = 4
  $B309  D2                         LSHIFT1
  $B30A  8C B7 BF                   LOADR_imm2             $BFB7
  $B30D  BB                         ADD
  $B30E  B0                         DEREF
  $B30F  B3                         PUSHL
  $B310  8E F4 00                   PUSH_imm2              $00F4
  $B313  62                         PUSH_qimm   ; inline operand = 2
  $B314  E9 DC F2 0A                CALL_abs_imm1          $F2DC (memcpy_banked) {native}, $0A
  $B318  63                         PUSH_qimm   ; inline operand = 3
  $B319  DE C3 FF                   LEAL_far               $FFC3
  $B31C  B3                         PUSHL
  $B31D  09                         LOADL_quick   ; inline operand = 9
  $B31E  78                         ADD_qimm   ; inline operand = 8
  $B31F  D2                         LSHIFT1
  $B320  8C B7 BF                   LOADR_imm2             $BFB7
  $B323  BB                         ADD
  $B324  B0                         DEREF
  $B325  B3                         PUSHL
  $B326  8E F4 00                   PUSH_imm2              $00F4
  $B329  62                         PUSH_qimm   ; inline operand = 2
  $B32A  E9 DC F2 0A                CALL_abs_imm1          $F2DC (memcpy_banked) {native}, $0A
  $B32E  61                         PUSH_qimm   ; inline operand = 1
  $B32F  DE C9 FF                   LEAL_far               $FFC9
  $B332  B3                         PUSHL
  $B333  08                         LOADL_quick   ; inline operand = 8
  $B334  7C                         ADD_qimm   ; inline operand = 12
  $B335  D2                         LSHIFT1
  $B336  8C B7 BF                   LOADR_imm2             $BFB7
  $B339  BB                         ADD
  $B33A  B0                         DEREF
  $B33B  B3                         PUSHL
  $B33C  8E F4 00                   PUSH_imm2              $00F4
  $B33F  62                         PUSH_qimm   ; inline operand = 2
  $B340  E9 DC F2 0A                CALL_abs_imm1          $F2DC (memcpy_banked) {native}, $0A
  $B344  61                         PUSH_qimm   ; inline operand = 1
  $B345  DE CE FF                   LEAL_far               $FFCE
  $B348  B3                         PUSHL
  $B349  07                         LOADL_quick   ; inline operand = 7
  $B34A  8F 10                      BYTE_ADD_imm1          +16
  $B34C  D2                         LSHIFT1
  $B34D  8C B7 BF                   LOADR_imm2             $BFB7
  $B350  BB                         ADD
  $B351  B0                         DEREF
  $B352  B3                         PUSHL
  $B353  8E F4 00                   PUSH_imm2              $00F4
  $B356  62                         PUSH_qimm   ; inline operand = 2
  $B357  E9 DC F2 0A                CALL_abs_imm1          $F2DC (memcpy_banked) {native}, $0A
  $B35B  68                         PUSH_qimm   ; inline operand = 8
  $B35C  DE B0 FF                   LEAL_far               $FFB0
  $B35F  B3                         PUSHL
  $B360  8E E4 A5                   PUSH_imm2              $A5E4
  $B363  D6 99 AF                   JUMP_abs               $AF99

; ============================================================
; sub $B366   (frame_off=-14, body @ $B36B)
; ============================================================
  $B36B  0E                         LOADL_quick   ; inline operand = 14
  $B36C  A8 0C 7A                   STORE_abs              $7A0C (sel_map_cell)
  $B36F  0E                         LOADL_quick   ; inline operand = 14
  $B370  8B 64                      BYTE_LOADR_imm1        +100
  $B372  C6                         UCMPLT
  $B373  D8 D9 B3                   JUMPF_abs              $B3D9
  $B376  62                         PUSH_qimm   ; inline operand = 2
  $B377  DE FE FF                   LEAL_far               $FFFE
  $B37A  B3                         PUSHL
  $B37B  0E                         LOADL_quick   ; inline operand = 14
  $B37C  D2                         LSHIFT1
  $B37D  8C 74 B7                   LOADR_imm2             $B774 (msg_i_will_endeavorto_do_my)
  $B380  BB                         ADD
  $B381  B3                         PUSHL
  $B382  8E F2 00                   PUSH_imm2              $00F2
  $B385  62                         PUSH_qimm   ; inline operand = 2
  $B386  E9 DC F2 0A                CALL_abs_imm1          $F2DC (memcpy_banked) {native}, $0A
  $B38A  62                         PUSH_qimm   ; inline operand = 2
  $B38B  DE FC FF                   LEAL_far               $FFFC
  $B38E  B3                         PUSHL
  $B38F  0E                         LOADL_quick   ; inline operand = 14
  $B390  D2                         LSHIFT1
  $B391  8C 3C B8                   LOADR_imm2             $B83C (msg_let_s_getto_it)
  $B394  BB                         ADD
  $B395  B3                         PUSHL
  $B396  8E F2 00                   PUSH_imm2              $00F2
  $B399  62                         PUSH_qimm   ; inline operand = 2
  $B39A  E9 DC F2 0A                CALL_abs_imm1          $F2DC (memcpy_banked) {native}, $0A
  $B39E  62                         PUSH_qimm   ; inline operand = 2
  $B39F  DE FA FF                   LEAL_far               $FFFA
  $B3A2  B3                         PUSHL
  $B3A3  0E                         LOADL_quick   ; inline operand = 14
  $B3A4  D2                         LSHIFT1
  $B3A5  8C 24 BC                   LOADR_imm2             $BC24 (msg_food)
  $B3A8  BB                         ADD
  $B3A9  B3                         PUSHL
  $B3AA  8E F2 00                   PUSH_imm2              $00F2
  $B3AD  62                         PUSH_qimm   ; inline operand = 2
  $B3AE  E9 DC F2 0A                CALL_abs_imm1          $F2DC (memcpy_banked) {native}, $0A
  $B3B2  68                         PUSH_qimm   ; inline operand = 8
  $B3B3  DE F2 FF                   LEAL_far               $FFF2
  $B3B6  B3                         PUSHL
  $B3B7  39                         PUSH_quick   ; inline operand = 9
  $B3B8  8E F2 00                   PUSH_imm2              $00F2
  $B3BB  62                         PUSH_qimm   ; inline operand = 2
  $B3BC  E9 DC F2 0A                CALL_abs_imm1          $F2DC (memcpy_banked) {native}, $0A
  $B3C0  DE F2 FF                   LEAL_far               $FFF2
  $B3C3  B3                         PUSHL
  $B3C4  E9 38 AE 02                CALL_abs_imm1          $AE38 (swap_palette_ctx) {bytecode}, $02
  $B3C8  8E F2 00                   PUSH_imm2              $00F2
  $B3CB  3A                         PUSH_quick   ; inline operand = 10
  $B3CC  3B                         PUSH_quick   ; inline operand = 11
  $B3CD  66                         PUSH_qimm   ; inline operand = 6
  $B3CE  65                         PUSH_qimm   ; inline operand = 5
  $B3CF  3D                         PUSH_quick   ; inline operand = 13
  $B3D0  3C                         PUSH_quick   ; inline operand = 12
  $B3D1  68                         PUSH_qimm   ; inline operand = 8
  $B3D2  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $B3D6  D6 E0 B3                   JUMP_abs               $B3E0
 >$B3D9  3E                         PUSH_quick   ; inline operand = 14
  $B3DA  3D                         PUSH_quick   ; inline operand = 13
  $B3DB  3C                         PUSH_quick   ; inline operand = 12
  $B3DC  E9 73 AE 06                CALL_abs_imm1          $AE73 (compose_map_tile) {bytecode}, $06
 >$B3E0  CF                         RETURN

; ============================================================
; sub $B3E1   (frame_off=-2, body @ $B3E6)
; ============================================================
  $B3E6  62                         PUSH_qimm   ; inline operand = 2
  $B3E7  DE FE FF                   LEAL_far               $FFFE
  $B3EA  B3                         PUSHL
  $B3EB  0E                         LOADL_quick   ; inline operand = 14
  $B3EC  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $B3EF  BC                         SUB
  $B3F0  8B 12                      BYTE_LOADR_imm1        +18
  $B3F2  B8                         UDIV
  $B3F3  8B 18                      BYTE_LOADR_imm1        +24
  $B3F5  B5                         MULT
  $B3F6  8C 14 80                   LOADR_imm2             $8014
  $B3F9  BB                         ADD
  $B3FA  B3                         PUSHL
  $B3FB  8E FB 00                   PUSH_imm2              $00FB
  $B3FE  61                         PUSH_qimm   ; inline operand = 1
  $B3FF  E9 DC F2 0A                CALL_abs_imm1          $F2DC (memcpy_banked) {native}, $0A
  $B403  3B                         PUSH_quick   ; inline operand = 11
  $B404  3D                         PUSH_quick   ; inline operand = 13
  $B405  3C                         PUSH_quick   ; inline operand = 12
  $B406  E9 66 B3 06                CALL_abs_imm1          $B366 (draw_map_cell) {bytecode}, $06
  $B40A  CF                         RETURN

