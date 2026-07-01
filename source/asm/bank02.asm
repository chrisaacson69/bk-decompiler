VM bytecode disassembly
  ROM:          Bandit Kings of Ancient China (USA).nes
  mode:         bulk dump of bank 2
  opcode spec:  vm-opcodes-v2.toml via nobunaga_vm.OPCODE_INFO (execution-validated lengths)
  labels:       0 CPU addresses named

  bank 2: found 48 bytecode-subroutine stubs

; ============================================================
; sub $A003   (frame_off=-8, body @ $A008)
; ============================================================
  $A008  A0 0F 00                   BYTE_LOADL_far         $000F
  $A00B  D7 14 A0                   JUMPT_abs              $A014
  $A00E  47                         LOADL_qimm   ; inline operand = 7
  $A00F  29                         STORE_quick   ; inline operand = 9
  $A010  4A                         LOADL_qimm   ; inline operand = 10
  $A011  D6 18 A0                   JUMP_abs               $A018
 >$A014  44                         LOADL_qimm   ; inline operand = 4
  $A015  29                         STORE_quick   ; inline operand = 9
  $A016  89 14                      BYTE_LOADL_imm1        +20
 >$A018  28                         STORE_quick   ; inline operand = 8
  $A019  0C                         LOADL_quick   ; inline operand = 12
  $A01A  74                         ADD_qimm   ; inline operand = 4
  $A01B  D3                         BYTE_DEREF
  $A01C  8B 18                      BYTE_LOADR_imm1        +24
  $A01E  B5                         MULT
  $A01F  8C 50 73                   LOADR_imm2             $7350 (prefecture_alt)
  $A022  BB                         ADD
  $A023  B0                         DEREF
  $A024  2B                         STORE_quick   ; inline operand = 11
  $A025  63                         PUSH_qimm   ; inline operand = 3
  $A026  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $A02A  19                         LOADR_quick   ; inline operand = 9
  $A02B  BB                         ADD
  $A02C  2A                         STORE_quick   ; inline operand = 10
  $A02D  8D 64                      BYTE_PUSH_imm1         +100
  $A02F  8D 64                      BYTE_PUSH_imm1         +100
  $A031  0C                         LOADL_quick   ; inline operand = 12
  $A032  77                         ADD_qimm   ; inline operand = 7
  $A033  D3                         BYTE_DEREF
  $A034  18                         LOADR_quick   ; inline operand = 8
  $A035  BB                         ADD
  $A036  B3                         PUSHL
  $A037  3A                         PUSH_quick   ; inline operand = 10
  $A038  E9 3F E1 06                CALL_abs_imm1          $E13F (muldiv) {bytecode}, $06
  $A03C  B3                         PUSHL
  $A03D  A0 0F 00                   BYTE_LOADL_far         $000F
  $A040  1D                         LOADR_quick   ; inline operand = 13
  $A041  BB                         ADD
  $A042  B3                         PUSHL
  $A043  E9 29 E2 06                CALL_abs_imm1          $E229 (add_byte_clamped) {bytecode}, $06
  $A047  8D 64                      BYTE_PUSH_imm1         +100
  $A049  8E 96 00                   PUSH_imm2              $0096
  $A04C  61                         PUSH_qimm   ; inline operand = 1
  $A04D  3B                         PUSH_quick   ; inline operand = 11
  $A04E  E9 5E D1 04                CALL_abs_imm1          $D15E (get_char_stat) {bytecode}, $04
  $A052  D2                         LSHIFT1
  $A053  D2                         LSHIFT1
  $A054  B3                         PUSHL
  $A055  63                         PUSH_qimm   ; inline operand = 3
  $A056  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $A05A  72                         ADD_qimm   ; inline operand = 2
  $A05B  B3                         PUSHL
  $A05C  E9 3F E1 06                CALL_abs_imm1          $E13F (muldiv) {bytecode}, $06
  $A060  B3                         PUSHL
  $A061  0D                         LOADL_quick   ; inline operand = 13
  $A062  73                         ADD_qimm   ; inline operand = 3
  $A063  B3                         PUSHL
  $A064  E9 29 E2 06                CALL_abs_imm1          $E229 (add_byte_clamped) {bytecode}, $06
  $A068  CF                         RETURN

; ============================================================
; sub $A069   (frame_off=-18, body @ $A06E)
; ============================================================
  $A06E  3C                         PUSH_quick   ; inline operand = 12
  $A06F  E9 9F D4 02                CALL_abs_imm1          $D49F (best_stat_index) {bytecode}, $02
  $A073  23                         STORE_quick   ; inline operand = 3
  $A074  0C                         LOADL_quick   ; inline operand = 12
  $A075  74                         ADD_qimm   ; inline operand = 4
  $A076  D3                         BYTE_DEREF
  $A077  8B 18                      BYTE_LOADR_imm1        +24
  $A079  B5                         MULT
  $A07A  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $A07D  BB                         ADD
  $A07E  B3                         PUSHL
  $A07F  E9 81 D0 02                CALL_abs_imm1          $D081 (sub_matches_player) {bytecode}, $02
  $A083  D8 8E A0                   JUMPF_abs              $A08E
  $A086  A5 F9 71                   BYTE_LOADL_abs         $71F9 (difficulty)
  $A089  53                         LOADR_qimm   ; inline operand = 3
  $A08A  B5                         MULT
  $A08B  D6 8F A0                   JUMP_abs               $A08F
 >$A08E  40                         LOADL_qimm   ; inline operand = 0
 >$A08F  2B                         STORE_quick   ; inline operand = 11
  $A090  3C                         PUSH_quick   ; inline operand = 12
  $A091  E9 34 D2 02                CALL_abs_imm1          $D234 (max_char_stat3) {bytecode}, $02
  $A095  1B                         LOADR_quick   ; inline operand = 11
  $A096  BB                         ADD
  $A097  2A                         STORE_quick   ; inline operand = 10
  $A098  33                         PUSH_quick   ; inline operand = 3
  $A099  0C                         LOADL_quick   ; inline operand = 12
  $A09A  73                         ADD_qimm   ; inline operand = 3
  $A09B  D3                         BYTE_DEREF
  $A09C  8B 12                      BYTE_LOADR_imm1        +18
  $A09E  B5                         MULT
  $A09F  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $A0A2  BB                         ADD
  $A0A3  B3                         PUSHL
  $A0A4  E9 5E D1 04                CALL_abs_imm1          $D15E (get_char_stat) {bytecode}, $04
  $A0A8  29                         STORE_quick   ; inline operand = 9
  $A0A9  3D                         PUSH_quick   ; inline operand = 13
  $A0AA  E9 BF E3 02                CALL_abs_imm1          $E3BF {native}, $02
  $A0AE  27                         STORE_quick   ; inline operand = 7
  $A0AF  64                         PUSH_qimm   ; inline operand = 4
  $A0B0  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $A0B4  77                         ADD_qimm   ; inline operand = 7
  $A0B5  19                         LOADR_quick   ; inline operand = 9
  $A0B6  B5                         MULT
  $A0B7  26                         STORE_quick   ; inline operand = 6
  $A0B8  0A                         LOADL_quick   ; inline operand = 10
  $A0B9  19                         LOADR_quick   ; inline operand = 9
  $A0BA  BB                         ADD
  $A0BB  25                         STORE_quick   ; inline operand = 5
  $A0BC  35                         PUSH_quick   ; inline operand = 5
  $A0BD  36                         PUSH_quick   ; inline operand = 6
  $A0BE  37                         PUSH_quick   ; inline operand = 7
  $A0BF  E9 3F E1 06                CALL_abs_imm1          $E13F (muldiv) {bytecode}, $06
  $A0C3  28                         STORE_quick   ; inline operand = 8
  $A0C4  8D 64                      BYTE_PUSH_imm1         +100
  $A0C6  08                         LOADL_quick   ; inline operand = 8
  $A0C7  B3                         PUSHL
  $A0C8  0C                         LOADL_quick   ; inline operand = 12
  $A0C9  7D                         ADD_qimm   ; inline operand = 13
  $A0CA  B3                         PUSHL
  $A0CB  E9 29 E2 06                CALL_abs_imm1          $E229 (add_byte_clamped) {bytecode}, $06
  $A0CF  CF                         RETURN

; ============================================================
; sub $A0D0   (frame_off=-14, body @ $A0D5)
; ============================================================
  $A0D5  3C                         PUSH_quick   ; inline operand = 12
  $A0D6  E9 81 D0 02                CALL_abs_imm1          $D081 (sub_matches_player) {bytecode}, $02
  $A0DA  D8 E5 A0                   JUMPF_abs              $A0E5
  $A0DD  A5 F9 71                   BYTE_LOADL_abs         $71F9 (difficulty)
  $A0E0  55                         LOADR_qimm   ; inline operand = 5
  $A0E1  B5                         MULT
  $A0E2  D6 E6 A0                   JUMP_abs               $A0E6
 >$A0E5  40                         LOADL_qimm   ; inline operand = 0
 >$A0E6  28                         STORE_quick   ; inline operand = 8
  $A0E7  3D                         PUSH_quick   ; inline operand = 13
  $A0E8  E9 BF E3 02                CALL_abs_imm1          $E3BF {native}, $02
  $A0EC  27                         STORE_quick   ; inline operand = 7
  $A0ED  0C                         LOADL_quick   ; inline operand = 12
  $A0EE  7E                         ADD_qimm   ; inline operand = 14
  $A0EF  D3                         BYTE_DEREF
  $A0F0  8F 32                      BYTE_ADD_imm1          +50
  $A0F2  55                         LOADR_qimm   ; inline operand = 5
  $A0F3  B5                         MULT
  $A0F4  26                         STORE_quick   ; inline operand = 6
  $A0F5  8D 15                      BYTE_PUSH_imm1         +21
  $A0F7  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $A0FB  18                         LOADR_quick   ; inline operand = 8
  $A0FC  BB                         ADD
  $A0FD  90 E1 00                   ADD_imm2               $00E1
  $A100  25                         STORE_quick   ; inline operand = 5
  $A101  35                         PUSH_quick   ; inline operand = 5
  $A102  36                         PUSH_quick   ; inline operand = 6
  $A103  37                         PUSH_quick   ; inline operand = 7
  $A104  E9 3F E1 06                CALL_abs_imm1          $E13F (muldiv) {bytecode}, $06
  $A108  2A                         STORE_quick   ; inline operand = 10
  $A109  61                         PUSH_qimm   ; inline operand = 1
  $A10A  0C                         LOADL_quick   ; inline operand = 12
  $A10B  8F 16                      BYTE_ADD_imm1          +22
  $A10D  B0                         DEREF
  $A10E  B3                         PUSHL
  $A10F  E9 5E D1 04                CALL_abs_imm1          $D15E (get_char_stat) {bytecode}, $04
  $A113  8F 64                      BYTE_ADD_imm1          +100
  $A115  26                         STORE_quick   ; inline operand = 6
  $A116  8E C8 00                   PUSH_imm2              $00C8
  $A119  36                         PUSH_quick   ; inline operand = 6
  $A11A  3A                         PUSH_quick   ; inline operand = 10
  $A11B  E9 3F E1 06                CALL_abs_imm1          $E13F (muldiv) {bytecode}, $06
  $A11F  29                         STORE_quick   ; inline operand = 9
  $A120  09                         LOADL_quick   ; inline operand = 9
  $A121  D7 26 A1                   JUMPT_abs              $A126
  $A124  41                         LOADL_qimm   ; inline operand = 1
  $A125  29                         STORE_quick   ; inline operand = 9
 >$A126  0C                         LOADL_quick   ; inline operand = 12
  $A127  7F                         ADD_qimm   ; inline operand = 15
  $A128  2B                         STORE_quick   ; inline operand = 11
  $A129  8D 64                      BYTE_PUSH_imm1         +100
  $A12B  09                         LOADL_quick   ; inline operand = 9
  $A12C  B3                         PUSHL
  $A12D  0B                         LOADL_quick   ; inline operand = 11
  $A12E  73                         ADD_qimm   ; inline operand = 3
  $A12F  B3                         PUSHL
  $A130  E9 29 E2 06                CALL_abs_imm1          $E229 (add_byte_clamped) {bytecode}, $06
  $A134  3D                         PUSH_quick   ; inline operand = 13
  $A135  0C                         LOADL_quick   ; inline operand = 12
  $A136  78                         ADD_qimm   ; inline operand = 8
  $A137  B3                         PUSHL
  $A138  E9 75 E1 04                CALL_abs_imm1          $E175 (sub_word_saturating) {bytecode}, $04
  $A13C  09                         LOADL_quick   ; inline operand = 9
  $A13D  CF                         RETURN

; ============================================================
; sub $A13E   (frame_off=-2, body @ $A143)
; ============================================================
  $A143  8D 64                      BYTE_PUSH_imm1         +100
  $A145  0C                         LOADL_quick   ; inline operand = 12
  $A146  78                         ADD_qimm   ; inline operand = 8
  $A147  D3                         BYTE_DEREF
  $A148  B3                         PUSHL
  $A149  3E                         PUSH_quick   ; inline operand = 14
  $A14A  E9 3F E1 06                CALL_abs_imm1          $E13F (muldiv) {bytecode}, $06
  $A14E  2B                         STORE_quick   ; inline operand = 11
  $A14F  8E C8 00                   PUSH_imm2              $00C8
  $A152  62                         PUSH_qimm   ; inline operand = 2
  $A153  0D                         LOADL_quick   ; inline operand = 13
  $A154  8F 16                      BYTE_ADD_imm1          +22
  $A156  B0                         DEREF
  $A157  B3                         PUSHL
  $A158  E9 5E D1 04                CALL_abs_imm1          $D15E (get_char_stat) {bytecode}, $04
  $A15C  8F 64                      BYTE_ADD_imm1          +100
  $A15E  B3                         PUSHL
  $A15F  3B                         PUSH_quick   ; inline operand = 11
  $A160  E9 3F E1 06                CALL_abs_imm1          $E13F (muldiv) {bytecode}, $06
  $A164  CF                         RETURN

; ============================================================
; sub $A165   (frame_off=-8, body @ $A16A)
; ============================================================
  $A16A  0C                         LOADL_quick   ; inline operand = 12
  $A16B  77                         ADD_qimm   ; inline operand = 7
  $A16C  2B                         STORE_quick   ; inline operand = 11
  $A16D  0B                         LOADL_quick   ; inline operand = 11
  $A16E  72                         ADD_qimm   ; inline operand = 2
  $A16F  D3                         BYTE_DEREF
  $A170  B3                         PUSHL
  $A171  8D 64                      BYTE_PUSH_imm1         +100
  $A173  8D 50                      BYTE_PUSH_imm1         +80
  $A175  0B                         LOADL_quick   ; inline operand = 11
  $A176  D0                         INC
  $A177  D3                         BYTE_DEREF
  $A178  B3                         PUSHL
  $A179  E9 3F E1 06                CALL_abs_imm1          $E13F (muldiv) {bytecode}, $06
  $A17D  B4                         POPR
  $A17E  BB                         ADD
  $A17F  2A                         STORE_quick   ; inline operand = 10
  $A180  61                         PUSH_qimm   ; inline operand = 1
  $A181  0C                         LOADL_quick   ; inline operand = 12
  $A182  74                         ADD_qimm   ; inline operand = 4
  $A183  D3                         BYTE_DEREF
  $A184  8B 18                      BYTE_LOADR_imm1        +24
  $A186  B5                         MULT
  $A187  8C 50 73                   LOADR_imm2             $7350 (prefecture_alt)
  $A18A  BB                         ADD
  $A18B  B0                         DEREF
  $A18C  B3                         PUSHL
  $A18D  E9 5E D1 04                CALL_abs_imm1          $D15E (get_char_stat) {bytecode}, $04
  $A191  B3                         PUSHL
  $A192  8A C8 00                   LOADL_imm2             $00C8
  $A195  B4                         POPR
  $A196  BC                         SUB
  $A197  28                         STORE_quick   ; inline operand = 8
  $A198  8E B4 00                   PUSH_imm2              $00B4
  $A19B  3A                         PUSH_quick   ; inline operand = 10
  $A19C  3D                         PUSH_quick   ; inline operand = 13
  $A19D  E9 3F E1 06                CALL_abs_imm1          $E13F (muldiv) {bytecode}, $06
  $A1A1  29                         STORE_quick   ; inline operand = 9
  $A1A2  8E C8 00                   PUSH_imm2              $00C8
  $A1A5  38                         PUSH_quick   ; inline operand = 8
  $A1A6  39                         PUSH_quick   ; inline operand = 9
  $A1A7  E9 3F E1 06                CALL_abs_imm1          $E13F (muldiv) {bytecode}, $06
  $A1AB  CF                         RETURN

; ============================================================
; sub $A1AC   (frame_off=-4, body @ $A1B1)
; ============================================================
  $A1B1  0D                         LOADL_quick   ; inline operand = 13
  $A1B2  77                         ADD_qimm   ; inline operand = 7
  $A1B3  2B                         STORE_quick   ; inline operand = 11
  $A1B4  0B                         LOADL_quick   ; inline operand = 11
  $A1B5  D0                         INC
  $A1B6  D3                         BYTE_DEREF
  $A1B7  B3                         PUSHL
  $A1B8  0B                         LOADL_quick   ; inline operand = 11
  $A1B9  D3                         BYTE_DEREF
  $A1BA  B4                         POPR
  $A1BB  BB                         ADD
  $A1BC  8F 64                      BYTE_ADD_imm1          +100
  $A1BE  53                         LOADR_qimm   ; inline operand = 3
  $A1BF  B5                         MULT
  $A1C0  2A                         STORE_quick   ; inline operand = 10
  $A1C1  3C                         PUSH_quick   ; inline operand = 12
  $A1C2  E9 35 D0 02                CALL_abs_imm1          $D035 (list_sum_field16) {bytecode}, $02
  $A1C6  B3                         PUSHL
  $A1C7  E9 BF E3 02                CALL_abs_imm1          $E3BF {native}, $02
  $A1CB  B3                         PUSHL
  $A1CC  8E 90 01                   PUSH_imm2              $0190
  $A1CF  60                         PUSH_qimm   ; inline operand = 0
  $A1D0  0C                         LOADL_quick   ; inline operand = 12
  $A1D1  8F 16                      BYTE_ADD_imm1          +22
  $A1D3  B0                         DEREF
  $A1D4  B3                         PUSHL
  $A1D5  E9 5E D1 04                CALL_abs_imm1          $D15E (get_char_stat) {bytecode}, $04
  $A1D9  8F 64                      BYTE_ADD_imm1          +100
  $A1DB  B3                         PUSHL
  $A1DC  3A                         PUSH_quick   ; inline operand = 10
  $A1DD  E9 3F E1 06                CALL_abs_imm1          $E13F (muldiv) {bytecode}, $06
  $A1E1  B4                         POPR
  $A1E2  B8                         UDIV
  $A1E3  CF                         RETURN

; ============================================================
; sub $A1E4   (frame_off=+0, body @ $A1E9)
; ============================================================
  $A1E9  8D 32                      BYTE_PUSH_imm1         +50
  $A1EB  60                         PUSH_qimm   ; inline operand = 0
  $A1EC  0C                         LOADL_quick   ; inline operand = 12
  $A1ED  8F 16                      BYTE_ADD_imm1          +22
  $A1EF  B0                         DEREF
  $A1F0  B3                         PUSHL
  $A1F1  E9 5E D1 04                CALL_abs_imm1          $D15E (get_char_stat) {bytecode}, $04
  $A1F5  D2                         LSHIFT1
  $A1F6  D2                         LSHIFT1
  $A1F7  B3                         PUSHL
  $A1F8  8A F4 01                   LOADL_imm2             $01F4
  $A1FB  B4                         POPR
  $A1FC  BC                         SUB
  $A1FD  B3                         PUSHL
  $A1FE  63                         PUSH_qimm   ; inline operand = 3
  $A1FF  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $A203  D0                         INC
  $A204  B3                         PUSHL
  $A205  E9 3F E1 06                CALL_abs_imm1          $E13F (muldiv) {bytecode}, $06
  $A209  CF                         RETURN

; ============================================================
; sub $A20A   (frame_off=+0, body @ $A20F)
; ============================================================
  $A20F  8D 64                      BYTE_PUSH_imm1         +100
  $A211  3D                         PUSH_quick   ; inline operand = 13
  $A212  0C                         LOADL_quick   ; inline operand = 12
  $A213  7E                         ADD_qimm   ; inline operand = 14
  $A214  D3                         BYTE_DEREF
  $A215  8F 32                      BYTE_ADD_imm1          +50
  $A217  B3                         PUSHL
  $A218  E9 3F E1 06                CALL_abs_imm1          $E13F (muldiv) {bytecode}, $06
  $A21C  CF                         RETURN

; ============================================================
; sub $A21D   (frame_off=-4, body @ $A222)
; ============================================================
  $A222  40                         LOADL_qimm   ; inline operand = 0
  $A223  2A                         STORE_quick   ; inline operand = 10
  $A224  0D                         LOADL_quick   ; inline operand = 13
  $A225  D6 36 A2                   JUMP_abs               $A236
 >$A228  0C                         LOADL_quick   ; inline operand = 12
  $A229  B0                         DEREF
  $A22A  8F 10                      BYTE_ADD_imm1          +16
  $A22C  D3                         BYTE_DEREF
  $A22D  CD                         SWAP
  $A22E  0A                         LOADL_quick   ; inline operand = 10
  $A22F  BB                         ADD
  $A230  2A                         STORE_quick   ; inline operand = 10
  $A231  0C                         LOADL_quick   ; inline operand = 12
  $A232  72                         ADD_qimm   ; inline operand = 2
  $A233  2C                         STORE_quick   ; inline operand = 12
  $A234  0B                         LOADL_quick   ; inline operand = 11
  $A235  D1                         DEC
 >$A236  2B                         STORE_quick   ; inline operand = 11
  $A237  0B                         LOADL_quick   ; inline operand = 11
  $A238  D7 28 A2                   JUMPT_abs              $A228
  $A23B  0A                         LOADL_quick   ; inline operand = 10
  $A23C  8B 1E                      BYTE_LOADR_imm1        +30
  $A23E  B8                         UDIV
  $A23F  8B 1E                      BYTE_LOADR_imm1        +30
  $A241  B5                         MULT
  $A242  8F 1E                      BYTE_ADD_imm1          +30
  $A244  CF                         RETURN

; ============================================================
; sub $A245   (frame_off=+0, body @ $A24A)
; ============================================================
  $A24A  AC F5 CE                   CALL_abs               $CEF5 (msgbox_de54) {bytecode}
  $A24D  0C                         LOADL_quick   ; inline operand = 12
  $A24E  D2                         LSHIFT1
  $A24F  8C FE A8                   LOADR_imm2             $A8FE
  $A252  BB                         ADD
  $A253  B0                         DEREF
  $A254  B3                         PUSHL
  $A255  8E DE A7                   PUSH_imm2              $A7DE
  $A258  E9 55 CF 04                CALL_abs_imm1          $CF55 (draw_titled_de68) {bytecode}, $04
  $A25C  CF                         RETURN

; ============================================================
; sub $A25D   (frame_off=-15, body @ $A262)
; ============================================================
  $A262  0C                         LOADL_quick   ; inline operand = 12
  $A263  73                         ADD_qimm   ; inline operand = 3
  $A264  D3                         BYTE_DEREF
  $A265  8B 12                      BYTE_LOADR_imm1        +18
  $A267  B5                         MULT
  $A268  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $A26B  BB                         ADD
  $A26C  85 F3                      STORE_near             $F3
  $A26E  0C                         LOADL_quick   ; inline operand = 12
  $A26F  74                         ADD_qimm   ; inline operand = 4
  $A270  D3                         BYTE_DEREF
  $A271  8B 18                      BYTE_LOADR_imm1        +24
  $A273  B5                         MULT
  $A274  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $A277  BB                         ADD
  $A278  85 F1                      STORE_near             $F1
  $A27A  0D                         LOADL_quick   ; inline operand = 13
  $A27B  8F 11                      BYTE_ADD_imm1          +17
  $A27D  D3                         BYTE_DEREF
  $A27E  8B 3F                      BYTE_LOADR_imm1        +63
  $A280  DA                         AND
  $A281  A2 F7 FF                   BYTE_STORE_far         $FFF7
  $A284  A0 F7 FF                   BYTE_LOADL_far         $FFF7
  $A287  8B 37                      BYTE_LOADR_imm1        +55
  $A289  C0                         CMPEQ
  $A28A  D7 9A A2                   JUMPT_abs              $A29A
  $A28D  A0 F7 FF                   BYTE_LOADL_far         $FFF7
  $A290  8B 21                      BYTE_LOADR_imm1        +33
  $A292  C0                         CMPEQ
  $A293  D7 9A A2                   JUMPT_abs              $A29A
  $A296  40                         LOADL_qimm   ; inline operand = 0
  $A297  D6 9B A2                   JUMP_abs               $A29B
 >$A29A  41                         LOADL_qimm   ; inline operand = 1
 >$A29B  2B                         STORE_quick   ; inline operand = 11
  $A29C  0B                         LOADL_quick   ; inline operand = 11
  $A29D  D8 A4 A2                   JUMPF_abs              $A2A4
  $A2A0  44                         LOADL_qimm   ; inline operand = 4
  $A2A1  D6 A5 A2                   JUMP_abs               $A2A5
 >$A2A4  46                         LOADL_qimm   ; inline operand = 6
 >$A2A5  B3                         PUSHL
  $A2A6  3D                         PUSH_quick   ; inline operand = 13
  $A2A7  E9 8C D1 02                CALL_abs_imm1          $D18C (get_char_field23) {bytecode}, $02
  $A2AB  B4                         POPR
  $A2AC  B5                         MULT
  $A2AD  85 F5                      STORE_near             $F5
  $A2AF  81 F3                      LOADL_near             $F3
  $A2B1  7E                         ADD_qimm   ; inline operand = 14
  $A2B2  B0                         DEREF
  $A2B3  B3                         PUSHL
  $A2B4  0B                         LOADL_quick   ; inline operand = 11
  $A2B5  D8 BD A2                   JUMPF_abs              $A2BD
  $A2B8  89 19                      BYTE_LOADL_imm1        +25
  $A2BA  D6 BE A2                   JUMP_abs               $A2BE
 >$A2BD  4F                         LOADL_qimm   ; inline operand = 15
 >$A2BE  B3                         PUSHL
  $A2BF  66                         PUSH_qimm   ; inline operand = 6
  $A2C0  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $A2C4  B4                         POPR
  $A2C5  BB                         ADD
  $A2C6  B4                         POPR
  $A2C7  BB                         ADD
  $A2C8  B3                         PUSHL
  $A2C9  81 F5                      LOADL_near             $F5
  $A2CB  B4                         POPR
  $A2CC  C9                         UCMPGE
  $A2CD  D8 D2 A2                   JUMPF_abs              $A2D2
  $A2D0  40                         LOADL_qimm   ; inline operand = 0
  $A2D1  CF                         RETURN
 >$A2D2  3D                         PUSH_quick   ; inline operand = 13
  $A2D3  E9 34 D2 02                CALL_abs_imm1          $D234 (max_char_stat3) {bytecode}, $02
  $A2D7  A2 F9 FF                   BYTE_STORE_far         $FFF9
  $A2DA  0B                         LOADL_quick   ; inline operand = 11
  $A2DB  D8 E2 A2                   JUMPF_abs              $A2E2
  $A2DE  43                         LOADL_qimm   ; inline operand = 3
  $A2DF  D6 E3 A2                   JUMP_abs               $A2E3
 >$A2E2  44                         LOADL_qimm   ; inline operand = 4
 >$A2E3  85 F5                      STORE_near             $F5
  $A2E5  65                         PUSH_qimm   ; inline operand = 5
  $A2E6  87 F5                      PUSH_near              $F5
  $A2E8  A0 F9 FF                   BYTE_LOADL_far         $FFF9
  $A2EB  B3                         PUSHL
  $A2EC  E9 3F E1 06                CALL_abs_imm1          $E13F (muldiv) {bytecode}, $06
  $A2F0  A2 F9 FF                   BYTE_STORE_far         $FFF9
  $A2F3  65                         PUSH_qimm   ; inline operand = 5
  $A2F4  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $A2F8  CD                         SWAP
  $A2F9  A0 F9 FF                   BYTE_LOADL_far         $FFF9
  $A2FC  BB                         ADD
  $A2FD  A2 F9 FF                   BYTE_STORE_far         $FFF9
  $A300  3D                         PUSH_quick   ; inline operand = 13
  $A301  E9 9F D4 02                CALL_abs_imm1          $D49F (best_stat_index) {bytecode}, $02
  $A305  2A                         STORE_quick   ; inline operand = 10
  $A306  3A                         PUSH_quick   ; inline operand = 10
  $A307  3C                         PUSH_quick   ; inline operand = 12
  $A308  E9 5E D1 04                CALL_abs_imm1          $D15E (get_char_stat) {bytecode}, $04
  $A30C  85 F5                      STORE_near             $F5
  $A30E  6C                         PUSH_qimm   ; inline operand = 12
  $A30F  81 F3                      LOADL_near             $F3
  $A311  7E                         ADD_qimm   ; inline operand = 14
  $A312  B0                         DEREF
  $A313  90 96 00                   ADD_imm2               $0096
  $A316  B3                         PUSHL
  $A317  E9 BF E3 02                CALL_abs_imm1          $E3BF {native}, $02
  $A31B  B3                         PUSHL
  $A31C  87 F5                      PUSH_near              $F5
  $A31E  E9 3F E1 06                CALL_abs_imm1          $E13F (muldiv) {bytecode}, $06
  $A322  72                         ADD_qimm   ; inline operand = 2
  $A323  A2 F8 FF                   BYTE_STORE_far         $FFF8
  $A326  0D                         LOADL_quick   ; inline operand = 13
  $A327  8F 10                      BYTE_ADD_imm1          +16
  $A329  D3                         BYTE_DEREF
  $A32A  29                         STORE_quick   ; inline operand = 9
  $A32B  A0 F9 FF                   BYTE_LOADL_far         $FFF9
  $A32E  B3                         PUSHL
  $A32F  A0 F8 FF                   BYTE_LOADL_far         $FFF8
  $A332  B4                         POPR
  $A333  C9                         UCMPGE
  $A334  D8 6B A3                   JUMPF_abs              $A36B
  $A337  81 F1                      LOADL_near             $F1
  $A339  8F 13                      BYTE_ADD_imm1          +19
  $A33B  B3                         PUSHL
  $A33C  39                         PUSH_quick   ; inline operand = 9
  $A33D  6F                         PUSH_qimm   ; inline operand = 15
  $A33E  87 F1                      PUSH_near              $F1
  $A340  E9 35 D0 02                CALL_abs_imm1          $D035 (list_sum_field16) {bytecode}, $02
  $A344  B3                         PUSHL
  $A345  81 F1                      LOADL_near             $F1
  $A347  8F 13                      BYTE_ADD_imm1          +19
  $A349  D3                         BYTE_DEREF
  $A34A  B3                         PUSHL
  $A34B  E9 CC E1 08                CALL_abs_imm1          $E1CC (blend_pct_clamped100) {bytecode}, $08
  $A34F  D4                         BYTE_POPSTORE
  $A350  81 F1                      LOADL_near             $F1
  $A352  8F 14                      BYTE_ADD_imm1          +20
  $A354  B3                         PUSHL
  $A355  39                         PUSH_quick   ; inline operand = 9
  $A356  6F                         PUSH_qimm   ; inline operand = 15
  $A357  87 F1                      PUSH_near              $F1
  $A359  E9 35 D0 02                CALL_abs_imm1          $D035 (list_sum_field16) {bytecode}, $02
  $A35D  B3                         PUSHL
  $A35E  81 F1                      LOADL_near             $F1
  $A360  8F 14                      BYTE_ADD_imm1          +20
  $A362  D3                         BYTE_DEREF
  $A363  B3                         PUSHL
  $A364  E9 CC E1 08                CALL_abs_imm1          $E1CC (blend_pct_clamped100) {bytecode}, $08
  $A368  D4                         BYTE_POPSTORE
  $A369  41                         LOADL_qimm   ; inline operand = 1
  $A36A  CF                         RETURN
 >$A36B  40                         LOADL_qimm   ; inline operand = 0
  $A36C  CF                         RETURN

; ============================================================
; sub $A36D   (frame_off=-6, body @ $A372)
; ============================================================
  $A372  A0 0B 00                   BYTE_LOADL_far         $000B
  $A375  8C 38 72                   LOADR_imm2             $7238
  $A378  BB                         ADD
  $A379  D3                         BYTE_DEREF
  $A37A  8B 12                      BYTE_LOADR_imm1        +18
  $A37C  B5                         MULT
  $A37D  8C 09 60                   LOADR_imm2             $6009
  $A380  BB                         ADD
  $A381  D3                         BYTE_DEREF
  $A382  8B 18                      BYTE_LOADR_imm1        +24
  $A384  B5                         MULT
  $A385  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $A388  BB                         ADD
  $A389  2B                         STORE_quick   ; inline operand = 11
  $A38A  A0 0D 00                   BYTE_LOADL_far         $000D
  $A38D  8C 38 72                   LOADR_imm2             $7238
  $A390  BB                         ADD
  $A391  D3                         BYTE_DEREF
  $A392  8B 12                      BYTE_LOADR_imm1        +18
  $A394  B5                         MULT
  $A395  8C 09 60                   LOADR_imm2             $6009
  $A398  BB                         ADD
  $A399  D3                         BYTE_DEREF
  $A39A  8B 18                      BYTE_LOADR_imm1        +24
  $A39C  B5                         MULT
  $A39D  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $A3A0  BB                         ADD
  $A3A1  2A                         STORE_quick   ; inline operand = 10
  $A3A2  3A                         PUSH_quick   ; inline operand = 10
  $A3A3  E9 81 D0 02                CALL_abs_imm1          $D081 (sub_matches_player) {bytecode}, $02
  $A3A7  D8 CD A3                   JUMPF_abs              $A3CD
  $A3AA  A4 DA 77                   LOADL_abs              $77DA (status_active)
  $A3AD  D7 BE A3                   JUMPT_abs              $A3BE
  $A3B0  AC F2 D6                   CALL_abs               $D6F2 (fade_out) {bytecode}
  $A3B3  8E 05 AD                   PUSH_imm2              $AD05
  $A3B6  8E F0 00                   PUSH_imm2              $00F0
  $A3B9  62                         PUSH_qimm   ; inline operand = 2
  $A3BA  E9 18 C1 06                CALL_abs_imm1          $C118 (call_in_bank) {native}, $06
 >$A3BE  3E                         PUSH_quick   ; inline operand = 14
  $A3BF  3F                         PUSH_quick   ; inline operand = 15
  $A3C0  A0 0D 00                   BYTE_LOADL_far         $000D
  $A3C3  B3                         PUSHL
  $A3C4  A0 0B 00                   BYTE_LOADL_far         $000B
  $A3C7  B3                         PUSHL
  $A3C8  E9 F6 8F 08                CALL_abs_imm1          $8FF6 {native}, $08
  $A3CC  CF                         RETURN
 >$A3CD  A0 0B 00                   BYTE_LOADL_far         $000B
  $A3D0  8B 12                      BYTE_LOADR_imm1        +18
  $A3D2  B5                         MULT
  $A3D3  8C 0C 60                   LOADR_imm2             $600C
  $A3D6  BB                         ADD
  $A3D7  29                         STORE_quick   ; inline operand = 9
  $A3D8  8D 64                      BYTE_PUSH_imm1         +100
  $A3DA  8D 1F                      BYTE_PUSH_imm1         +31
  $A3DC  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $A3E0  8F 64                      BYTE_ADD_imm1          +100
  $A3E2  B3                         PUSHL
  $A3E3  3A                         PUSH_quick   ; inline operand = 10
  $A3E4  E9 35 D0 02                CALL_abs_imm1          $D035 (list_sum_field16) {bytecode}, $02
  $A3E8  B3                         PUSHL
  $A3E9  E9 3F E1 06                CALL_abs_imm1          $E13F (muldiv) {bytecode}, $06
  $A3ED  B3                         PUSHL
  $A3EE  8D 64                      BYTE_PUSH_imm1         +100
  $A3F0  8D 1F                      BYTE_PUSH_imm1         +31
  $A3F2  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $A3F6  8F 55                      BYTE_ADD_imm1          +85
  $A3F8  B3                         PUSHL
  $A3F9  3B                         PUSH_quick   ; inline operand = 11
  $A3FA  E9 35 D0 02                CALL_abs_imm1          $D035 (list_sum_field16) {bytecode}, $02
  $A3FE  B3                         PUSHL
  $A3FF  E9 3F E1 06                CALL_abs_imm1          $E13F (muldiv) {bytecode}, $06
  $A403  B4                         POPR
  $A404  C9                         UCMPGE
  $A405  D8 1A A4                   JUMPF_abs              $A41A
  $A408  09                         LOADL_quick   ; inline operand = 9
  $A409  72                         ADD_qimm   ; inline operand = 2
  $A40A  D3                         BYTE_DEREF
  $A40B  B3                         PUSHL
  $A40C  89 78                      BYTE_LOADL_imm1        +120
  $A40E  B4                         POPR
  $A40F  BC                         SUB
  $A410  B3                         PUSHL
  $A411  E9 97 DC 02                CALL_abs_imm1          $DC97 (roll_percent) {bytecode}, $02
  $A415  D8 1A A4                   JUMPF_abs              $A41A
  $A418  41                         LOADL_qimm   ; inline operand = 1
  $A419  CF                         RETURN
 >$A41A  40                         LOADL_qimm   ; inline operand = 0
  $A41B  CF                         RETURN

; ============================================================
; sub $A41C   (frame_off=+0, body @ $A421)
; ============================================================
  $A421  0C                         LOADL_quick   ; inline operand = 12
  $A422  73                         ADD_qimm   ; inline operand = 3
  $A423  D3                         BYTE_DEREF
  $A424  8B 12                      BYTE_LOADR_imm1        +18
  $A426  B5                         MULT
  $A427  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $A42A  BB                         ADD
  $A42B  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $A42E  BC                         SUB
  $A42F  8B 12                      BYTE_LOADR_imm1        +18
  $A431  B8                         UDIV
  $A432  B3                         PUSHL
  $A433  E9 69 C1 02                CALL_abs_imm1          $C169 {native}, $02
  $A437  D2                         LSHIFT1
  $A438  8C 43 72                   LOADR_imm2             $7243 (lord_turn_flag)
  $A43B  BB                         ADD
  $A43C  B0                         DEREF
  $A43D  CF                         RETURN

; ============================================================
; sub $A43E   (frame_off=-18, body @ $A443)
; ============================================================
  $A443  40                         LOADL_qimm   ; inline operand = 0
  $A444  27                         STORE_quick   ; inline operand = 7
  $A445  40                         LOADL_qimm   ; inline operand = 0
  $A446  2A                         STORE_quick   ; inline operand = 10
  $A447  0D                         LOADL_quick   ; inline operand = 13
  $A448  73                         ADD_qimm   ; inline operand = 3
  $A449  D3                         BYTE_DEREF
  $A44A  8B 12                      BYTE_LOADR_imm1        +18
  $A44C  B5                         MULT
  $A44D  8C 16 60                   LOADR_imm2             $6016
  $A450  BB                         ADD
  $A451  D3                         BYTE_DEREF
  $A452  8B 3F                      BYTE_LOADR_imm1        +63
  $A454  DA                         AND
  $A455  D7 5D A4                   JUMPT_abs              $A45D
  $A458  8D 36                      BYTE_PUSH_imm1         +54
  $A45A  D6 5F A4                   JUMP_abs               $A45F
 >$A45D  8D 37                      BYTE_PUSH_imm1         +55
 >$A45F  3D                         PUSH_quick   ; inline operand = 13
  $A460  E9 18 D2 04                CALL_abs_imm1          $D218 (set_officer_type) {bytecode}, $04
  $A464  3C                         PUSH_quick   ; inline operand = 12
  $A465  E9 B0 D0 02                CALL_abs_imm1          $D0B0 (count_list_next2) {bytecode}, $02
  $A469  8B 23                      BYTE_LOADR_imm1        +35
  $A46B  C6                         UCMPLT
  $A46C  D8 74 A4                   JUMPF_abs              $A474
  $A46F  0C                         LOADL_quick   ; inline operand = 12
  $A470  27                         STORE_quick   ; inline operand = 7
  $A471  D6 B4 A4                   JUMP_abs               $A4B4
 >$A474  DE EE FF                   LEAL_far               $FFEE
  $A477  B3                         PUSHL
  $A478  3C                         PUSH_quick   ; inline operand = 12
  $A479  8E 4F A0                   PUSH_imm2              $A04F
  $A47C  8E F0 00                   PUSH_imm2              $00F0
  $A47F  62                         PUSH_qimm   ; inline operand = 2
  $A480  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
  $A484  DE EE FF                   LEAL_far               $FFEE
  $A487  D6 AA A4                   JUMP_abs               $A4AA
 >$A48A  0B                         LOADL_quick   ; inline operand = 11
  $A48B  D3                         BYTE_DEREF
  $A48C  8B 18                      BYTE_LOADR_imm1        +24
  $A48E  B5                         MULT
  $A48F  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $A492  BB                         ADD
  $A493  28                         STORE_quick   ; inline operand = 8
  $A494  38                         PUSH_quick   ; inline operand = 8
  $A495  E9 B0 D0 02                CALL_abs_imm1          $D0B0 (count_list_next2) {bytecode}, $02
  $A499  B3                         PUSHL
  $A49A  89 23                      BYTE_LOADL_imm1        +35
  $A49C  B4                         POPR
  $A49D  BC                         SUB
  $A49E  29                         STORE_quick   ; inline operand = 9
  $A49F  1A                         LOADR_quick   ; inline operand = 10
  $A4A0  C8                         UCMPGT
  $A4A1  D8 A8 A4                   JUMPF_abs              $A4A8
  $A4A4  08                         LOADL_quick   ; inline operand = 8
  $A4A5  27                         STORE_quick   ; inline operand = 7
  $A4A6  09                         LOADL_quick   ; inline operand = 9
  $A4A7  2A                         STORE_quick   ; inline operand = 10
 >$A4A8  0B                         LOADL_quick   ; inline operand = 11
  $A4A9  D0                         INC
 >$A4AA  2B                         STORE_quick   ; inline operand = 11
  $A4AB  0B                         LOADL_quick   ; inline operand = 11
  $A4AC  D3                         BYTE_DEREF
  $A4AD  8C FF 00                   LOADR_imm2             $00FF
  $A4B0  C1                         CMPNE
  $A4B1  D7 8A A4                   JUMPT_abs              $A48A
 >$A4B4  07                         LOADL_quick   ; inline operand = 7
  $A4B5  D8 D2 A4                   JUMPF_abs              $A4D2
  $A4B8  3D                         PUSH_quick   ; inline operand = 13
  $A4B9  E9 1C A4 02                CALL_abs_imm1          $A41C (get_char_region) {bytecode}, $02
  $A4BD  D8 CA A4                   JUMPF_abs              $A4CA
  $A4C0  3D                         PUSH_quick   ; inline operand = 13
  $A4C1  37                         PUSH_quick   ; inline operand = 7
  $A4C2  3C                         PUSH_quick   ; inline operand = 12
  $A4C3  E9 5E DB 06                CALL_abs_imm1          $DB5E (list_relink_u4_i2) {bytecode}, $06
  $A4C7  D6 D1 A4                   JUMP_abs               $A4D1
 >$A4CA  3D                         PUSH_quick   ; inline operand = 13
  $A4CB  37                         PUSH_quick   ; inline operand = 7
  $A4CC  3C                         PUSH_quick   ; inline operand = 12
  $A4CD  E9 48 DA 06                CALL_abs_imm1          $DA48 (list_relink_u0_i2) {bytecode}, $06
 >$A4D1  CF                         RETURN
 >$A4D2  8D 31                      BYTE_PUSH_imm1         +49
  $A4D4  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $A4D8  8B 18                      BYTE_LOADR_imm1        +24
  $A4DA  B5                         MULT
  $A4DB  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $A4DE  BB                         ADD
  $A4DF  27                         STORE_quick   ; inline operand = 7
  $A4E0  37                         PUSH_quick   ; inline operand = 7
  $A4E1  E9 B0 D0 02                CALL_abs_imm1          $D0B0 (count_list_next2) {bytecode}, $02
  $A4E5  B3                         PUSHL
  $A4E6  89 23                      BYTE_LOADL_imm1        +35
  $A4E8  B4                         POPR
  $A4E9  BC                         SUB
  $A4EA  50                         LOADR_qimm   ; inline operand = 0
  $A4EB  C8                         UCMPGT
  $A4EC  D8 D2 A4                   JUMPF_abs              $A4D2
  $A4EF  3D                         PUSH_quick   ; inline operand = 13
  $A4F0  E9 1C A4 02                CALL_abs_imm1          $A41C (get_char_region) {bytecode}, $02
  $A4F4  D8 01 A5                   JUMPF_abs              $A501
  $A4F7  3D                         PUSH_quick   ; inline operand = 13
  $A4F8  37                         PUSH_quick   ; inline operand = 7
  $A4F9  3C                         PUSH_quick   ; inline operand = 12
  $A4FA  E9 5E DB 06                CALL_abs_imm1          $DB5E (list_relink_u4_i2) {bytecode}, $06
  $A4FE  D6 08 A5                   JUMP_abs               $A508
 >$A501  3D                         PUSH_quick   ; inline operand = 13
  $A502  37                         PUSH_quick   ; inline operand = 7
  $A503  3C                         PUSH_quick   ; inline operand = 12
  $A504  E9 48 DA 06                CALL_abs_imm1          $DA48 (list_relink_u0_i2) {bytecode}, $06
 >$A508  CF                         RETURN

; ============================================================
; sub $A509   (frame_off=+0, body @ $A50E)
; ============================================================
  $A50E  AC F5 CE                   CALL_abs               $CEF5 (msgbox_de54) {bytecode}
  $A511  8E E3 A7                   PUSH_imm2              $A7E3 (msg_canceled)
  $A514  E9 99 CF 02                CALL_abs_imm1          $CF99 (draw_label_de6c_2) {bytecode}, $02
  $A518  CF                         RETURN

; ============================================================
; sub $A519   (frame_off=-4, body @ $A51E)
; ============================================================
  $A51E  AC B9 CF                   CALL_abs               $CFB9 (clear_status_line) {bytecode}
  $A521  8E EF A7                   PUSH_imm2              $A7EF (msg_namec2_position)
  $A524  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
  $A528  40                         LOADL_qimm   ; inline operand = 0
  $A529  2B                         STORE_quick   ; inline operand = 11
  $A52A  45                         LOADL_qimm   ; inline operand = 5
  $A52B  2A                         STORE_quick   ; inline operand = 10
  $A52C  D6 63 A5                   JUMP_abs               $A563
 >$A52F  3A                         PUSH_quick   ; inline operand = 10
  $A530  64                         PUSH_qimm   ; inline operand = 4
  $A531  E9 3A C4 04                CALL_abs_imm1          $C43A (set_cursor_xy) {bytecode}, $04
  $A535  0C                         LOADL_quick   ; inline operand = 12
  $A536  B0                         DEREF
  $A537  B3                         PUSHL
  $A538  E9 0E 83 02                CALL_abs_imm1          $830E {native}, $02
  $A53C  B3                         PUSHL
  $A53D  0C                         LOADL_quick   ; inline operand = 12
  $A53E  B0                         DEREF
  $A53F  B3                         PUSHL
  $A540  E9 B8 D1 02                CALL_abs_imm1          $D1B8 (load_char_record) {bytecode}, $02
  $A544  B3                         PUSHL
  $A545  8E 09 A8                   PUSH_imm2              $A809
  $A548  E9 87 C6 06                CALL_abs_imm1          $C687 (draw_format) {bytecode}, $06
  $A54C  0E                         LOADL_quick   ; inline operand = 14
  $A54D  D1                         DEC
  $A54E  2E                         STORE_quick   ; inline operand = 14
  $A54F  0D                         LOADL_quick   ; inline operand = 13
  $A550  D0                         INC
  $A551  2D                         STORE_quick   ; inline operand = 13
  $A552  0E                         LOADL_quick   ; inline operand = 14
  $A553  50                         LOADR_qimm   ; inline operand = 0
  $A554  C7                         UCMPLE
  $A555  D7 69 A5                   JUMPT_abs              $A569
  $A558  0C                         LOADL_quick   ; inline operand = 12
  $A559  72                         ADD_qimm   ; inline operand = 2
  $A55A  2C                         STORE_quick   ; inline operand = 12
  $A55B  0B                         LOADL_quick   ; inline operand = 11
  $A55C  D0                         INC
  $A55D  2B                         STORE_quick   ; inline operand = 11
  $A55E  D1                         DEC
  $A55F  0A                         LOADL_quick   ; inline operand = 10
  $A560  D0                         INC
  $A561  2A                         STORE_quick   ; inline operand = 10
  $A562  D1                         DEC
 >$A563  0B                         LOADL_quick   ; inline operand = 11
  $A564  5D                         LOADR_qimm   ; inline operand = 13
  $A565  C6                         UCMPLT
  $A566  D7 2F A5                   JUMPT_abs              $A52F
 >$A569  A4 FC 7A                   LOADL_abs              $7AFC (list_page_max)
  $A56C  D0                         INC
  $A56D  B3                         PUSHL
  $A56E  A4 FE 7A                   LOADL_abs              $7AFE (list_page)
  $A571  D0                         INC
  $A572  B3                         PUSHL
  $A573  8E 17 A8                   PUSH_imm2              $A817
  $A576  E9 87 C6 06                CALL_abs_imm1          $C687 (draw_format) {bytecode}, $06
  $A57A  CF                         RETURN

; ============================================================
; sub $A57B   (frame_off=-4, body @ $A580)
; ============================================================
  $A580  AC B9 CF                   CALL_abs               $CFB9 (clear_status_line) {bytecode}
  $A583  8E 27 A8                   PUSH_imm2              $A827 (msg_ship)
  $A586  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
  $A58A  40                         LOADL_qimm   ; inline operand = 0
  $A58B  2B                         STORE_quick   ; inline operand = 11
  $A58C  45                         LOADL_qimm   ; inline operand = 5
  $A58D  2A                         STORE_quick   ; inline operand = 10
  $A58E  D6 EB A5                   JUMP_abs               $A5EB
 >$A591  0B                         LOADL_quick   ; inline operand = 11
  $A592  51                         LOADR_qimm   ; inline operand = 1
  $A593  DA                         AND
  $A594  D8 9B A5                   JUMPF_abs              $A59B
  $A597  42                         LOADL_qimm   ; inline operand = 2
  $A598  D6 9C A5                   JUMP_abs               $A59C
 >$A59B  40                         LOADL_qimm   ; inline operand = 0
 >$A59C  B3                         PUSHL
  $A59D  E9 A7 C6 02                CALL_abs_imm1          $C6A7 (draw_fmt_de18) {bytecode}, $02
  $A5A1  3A                         PUSH_quick   ; inline operand = 10
  $A5A2  65                         PUSH_qimm   ; inline operand = 5
  $A5A3  E9 3A C4 04                CALL_abs_imm1          $C43A (set_cursor_xy) {bytecode}, $04
  $A5A7  0C                         LOADL_quick   ; inline operand = 12
  $A5A8  B0                         DEREF
  $A5A9  B3                         PUSHL
  $A5AA  E9 B8 D1 02                CALL_abs_imm1          $D1B8 (load_char_record) {bytecode}, $02
  $A5AE  B3                         PUSHL
  $A5AF  8E 34 A8                   PUSH_imm2              $A834
  $A5B2  E9 87 C6 04                CALL_abs_imm1          $C687 (draw_format) {bytecode}, $04
  $A5B6  0C                         LOADL_quick   ; inline operand = 12
  $A5B7  B0                         DEREF
  $A5B8  8F 11                      BYTE_ADD_imm1          +17
  $A5BA  D3                         BYTE_DEREF
  $A5BB  8B 40                      BYTE_LOADR_imm1        +64
  $A5BD  DA                         AND
  $A5BE  D8 D4 A5                   JUMPF_abs              $A5D4
  $A5C1  8E F3 00                   PUSH_imm2              $00F3
  $A5C4  8E 99 AE                   PUSH_imm2              $AE99 (msg_ld_to_give)
  $A5C7  8E 98 AE                   PUSH_imm2              $AE98 (msg_old_to_give)
  $A5CA  61                         PUSH_qimm   ; inline operand = 1
  $A5CB  61                         PUSH_qimm   ; inline operand = 1
  $A5CC  3A                         PUSH_quick   ; inline operand = 10
  $A5CD  8D 19                      BYTE_PUSH_imm1         +25
  $A5CF  68                         PUSH_qimm   ; inline operand = 8
  $A5D0  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
 >$A5D4  0E                         LOADL_quick   ; inline operand = 14
  $A5D5  D1                         DEC
  $A5D6  2E                         STORE_quick   ; inline operand = 14
  $A5D7  0D                         LOADL_quick   ; inline operand = 13
  $A5D8  D0                         INC
  $A5D9  2D                         STORE_quick   ; inline operand = 13
  $A5DA  0E                         LOADL_quick   ; inline operand = 14
  $A5DB  50                         LOADR_qimm   ; inline operand = 0
  $A5DC  C7                         UCMPLE
  $A5DD  D7 F1 A5                   JUMPT_abs              $A5F1
  $A5E0  0C                         LOADL_quick   ; inline operand = 12
  $A5E1  72                         ADD_qimm   ; inline operand = 2
  $A5E2  2C                         STORE_quick   ; inline operand = 12
  $A5E3  0B                         LOADL_quick   ; inline operand = 11
  $A5E4  D0                         INC
  $A5E5  2B                         STORE_quick   ; inline operand = 11
  $A5E6  D1                         DEC
  $A5E7  0A                         LOADL_quick   ; inline operand = 10
  $A5E8  D0                         INC
  $A5E9  2A                         STORE_quick   ; inline operand = 10
  $A5EA  D1                         DEC
 >$A5EB  0B                         LOADL_quick   ; inline operand = 11
  $A5EC  5D                         LOADR_qimm   ; inline operand = 13
  $A5ED  C6                         UCMPLT
  $A5EE  D7 91 A5                   JUMPT_abs              $A591
 >$A5F1  A4 FC 7A                   LOADL_abs              $7AFC (list_page_max)
  $A5F4  D0                         INC
  $A5F5  B3                         PUSHL
  $A5F6  A4 FE 7A                   LOADL_abs              $7AFE (list_page)
  $A5F9  D0                         INC
  $A5FA  B3                         PUSHL
  $A5FB  8E 40 A8                   PUSH_imm2              $A840
  $A5FE  E9 87 C6 06                CALL_abs_imm1          $C687 (draw_format) {bytecode}, $06
  $A602  CF                         RETURN

; ============================================================
; sub $A603   (frame_off=+0, body @ $A608)
; ============================================================
  $A608  0C                         LOADL_quick   ; inline operand = 12
  $A609  D1                         DEC
  $A60A  2C                         STORE_quick   ; inline operand = 12
  $A60B  4D                         LOADL_qimm   ; inline operand = 13
  $A60C  CD                         SWAP
  $A60D  0C                         LOADL_quick   ; inline operand = 12
  $A60E  BA                         UMOD
  $A60F  2C                         STORE_quick   ; inline operand = 12
  $A610  0D                         LOADL_quick   ; inline operand = 13
  $A611  D8 2C A6                   JUMPF_abs              $A62C
  $A614  8E F3 00                   PUSH_imm2              $00F3
  $A617  8E 99 AE                   PUSH_imm2              $AE99 (msg_ld_to_give)
  $A61A  8E 98 AE                   PUSH_imm2              $AE98 (msg_old_to_give)
  $A61D  61                         PUSH_qimm   ; inline operand = 1
  $A61E  61                         PUSH_qimm   ; inline operand = 1
  $A61F  0C                         LOADL_quick   ; inline operand = 12
  $A620  75                         ADD_qimm   ; inline operand = 5
  $A621  B3                         PUSHL
  $A622  8D 19                      BYTE_PUSH_imm1         +25
  $A624  68                         PUSH_qimm   ; inline operand = 8
  $A625  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $A629  D6 41 A6                   JUMP_abs               $A641
 >$A62C  0C                         LOADL_quick   ; inline operand = 12
  $A62D  75                         ADD_qimm   ; inline operand = 5
  $A62E  B3                         PUSHL
  $A62F  8D 19                      BYTE_PUSH_imm1         +25
  $A631  E9 3A C4 04                CALL_abs_imm1          $C43A (set_cursor_xy) {bytecode}, $04
  $A635  0C                         LOADL_quick   ; inline operand = 12
  $A636  51                         LOADR_qimm   ; inline operand = 1
  $A637  DA                         AND
  $A638  D2                         LSHIFT1
  $A639  B3                         PUSHL
  $A63A  8E 50 A8                   PUSH_imm2              $A850
  $A63D  E9 87 C6 04                CALL_abs_imm1          $C687 (draw_format) {bytecode}, $04
 >$A641  CF                         RETURN

; ============================================================
; sub $A642   (frame_off=-4, body @ $A647)
; ============================================================
  $A647  0E                         LOADL_quick   ; inline operand = 14
  $A648  D7 09 A7                   JUMPT_abs              $A709
  $A64B  40                         LOADL_qimm   ; inline operand = 0
  $A64C  CF                         RETURN
 >$A64D  A4 FE 7A                   LOADL_abs              $7AFE (list_page)
  $A650  5D                         LOADR_qimm   ; inline operand = 13
  $A651  B5                         MULT
  $A652  B3                         PUSHL
  $A653  0E                         LOADL_quick   ; inline operand = 14
  $A654  B4                         POPR
  $A655  BC                         SUB
 >$A656  2A                         STORE_quick   ; inline operand = 10
  $A657  6D                         PUSH_qimm   ; inline operand = 13
  $A658  61                         PUSH_qimm   ; inline operand = 1
  $A659  60                         PUSH_qimm   ; inline operand = 0
  $A65A  65                         PUSH_qimm   ; inline operand = 5
  $A65B  63                         PUSH_qimm   ; inline operand = 3
  $A65C  3A                         PUSH_quick   ; inline operand = 10
  $A65D  8E 86 A4                   PUSH_imm2              $A486
  $A660  8E F0 00                   PUSH_imm2              $00F0
  $A663  62                         PUSH_qimm   ; inline operand = 2
  $A664  E9 18 C1 12                CALL_abs_imm1          $C118 (call_in_bank) {native}, $12
  $A668  2B                         STORE_quick   ; inline operand = 11
  $A669  0B                         LOADL_quick   ; inline operand = 11
  $A66A  8B FF                      BYTE_LOADR_imm1        -1
  $A66C  C1                         CMPNE
  $A66D  D8 7B A6                   JUMPF_abs              $A67B
  $A670  A4 FE 7A                   LOADL_abs              $7AFE (list_page)
  $A673  5D                         LOADR_qimm   ; inline operand = 13
  $A674  B5                         MULT
  $A675  1B                         LOADR_quick   ; inline operand = 11
  $A676  BB                         ADD
  $A677  2B                         STORE_quick   ; inline operand = 11
  $A678  A8 E6 7B                   STORE_abs              $7BE6 (sel_officer)
 >$A67B  0B                         LOADL_quick   ; inline operand = 11
  $A67C  8B FF                      BYTE_LOADR_imm1        -1
  $A67E  C0                         CMPEQ
  $A67F  D8 28 A7                   JUMPF_abs              $A728
  $A682  A4 FC 7A                   LOADL_abs              $7AFC (list_page_max)
  $A685  D8 26 A7                   JUMPF_abs              $A726
  $A688  8D 13                      BYTE_PUSH_imm1         +19
  $A68A  63                         PUSH_qimm   ; inline operand = 3
  $A68B  E9 3A C4 04                CALL_abs_imm1          $C43A (set_cursor_xy) {bytecode}, $04
  $A68F  8E 96 A8                   PUSH_imm2              $A896 (msg_change)
  $A692  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
 >$A696  AC 90 C1                   CALL_abs               $C190 (input_pending) {bytecode}
  $A699  D7 96 A6                   JUMPT_abs              $A696
  $A69C  40                         LOADL_qimm   ; inline operand = 0
  $A69D  A8 BC 79                   STORE_abs              $79BC (menu_init_flag)
  $A6A0  61                         PUSH_qimm   ; inline operand = 1
  $A6A1  60                         PUSH_qimm   ; inline operand = 0
  $A6A2  60                         PUSH_qimm   ; inline operand = 0
  $A6A3  8D 13                      BYTE_PUSH_imm1         +19
  $A6A5  62                         PUSH_qimm   ; inline operand = 2
  $A6A6  61                         PUSH_qimm   ; inline operand = 1
  $A6A7  8E 86 A4                   PUSH_imm2              $A486
  $A6AA  8E F0 00                   PUSH_imm2              $00F0
  $A6AD  62                         PUSH_qimm   ; inline operand = 2
  $A6AE  E9 18 C1 12                CALL_abs_imm1          $C118 (call_in_bank) {native}, $12
  $A6B2  2B                         STORE_quick   ; inline operand = 11
  $A6B3  60                         PUSH_qimm   ; inline operand = 0
  $A6B4  60                         PUSH_qimm   ; inline operand = 0
  $A6B5  61                         PUSH_qimm   ; inline operand = 1
  $A6B6  66                         PUSH_qimm   ; inline operand = 6
  $A6B7  8D 13                      BYTE_PUSH_imm1         +19
  $A6B9  63                         PUSH_qimm   ; inline operand = 3
  $A6BA  67                         PUSH_qimm   ; inline operand = 7
  $A6BB  E9 3F EE 0E                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0E
  $A6BF  0B                         LOADL_quick   ; inline operand = 11
  $A6C0  8B FF                      BYTE_LOADR_imm1        -1
  $A6C2  C0                         CMPEQ
  $A6C3  D8 C8 A6                   JUMPF_abs              $A6C8
  $A6C6  40                         LOADL_qimm   ; inline operand = 0
  $A6C7  CF                         RETURN
 >$A6C8  A4 FE 7A                   LOADL_abs              $7AFE (list_page)
  $A6CB  D0                         INC
  $A6CC  A8 FE 7A                   STORE_abs              $7AFE (list_page)
  $A6CF  A4 FE 7A                   LOADL_abs              $7AFE (list_page)
  $A6D2  A6 FC 7A                   LOADR_abs              $7AFC (list_page_max)
  $A6D5  C8                         UCMPGT
  $A6D6  D8 DD A6                   JUMPF_abs              $A6DD
  $A6D9  40                         LOADL_qimm   ; inline operand = 0
  $A6DA  A8 FE 7A                   STORE_abs              $7AFE (list_page)
 >$A6DD  A4 FC 7A                   LOADL_abs              $7AFC (list_page_max)
  $A6E0  A6 FE 7A                   LOADR_abs              $7AFE (list_page)
  $A6E3  C8                         UCMPGT
  $A6E4  D8 EB A6                   JUMPF_abs              $A6EB
  $A6E7  4D                         LOADL_qimm   ; inline operand = 13
  $A6E8  D6 F4 A6                   JUMP_abs               $A6F4
 >$A6EB  A4 FE 7A                   LOADL_abs              $7AFE (list_page)
  $A6EE  5D                         LOADR_qimm   ; inline operand = 13
  $A6EF  B5                         MULT
  $A6F0  B3                         PUSHL
  $A6F1  0E                         LOADL_quick   ; inline operand = 14
  $A6F2  B4                         POPR
  $A6F3  BC                         SUB
 >$A6F4  B3                         PUSHL
  $A6F5  A4 FE 7A                   LOADL_abs              $7AFE (list_page)
  $A6F8  5D                         LOADR_qimm   ; inline operand = 13
  $A6F9  B5                         MULT
  $A6FA  D0                         INC
  $A6FB  B3                         PUSHL
  $A6FC  A4 FE 7A                   LOADL_abs              $7AFE (list_page)
  $A6FF  8B 1A                      BYTE_LOADR_imm1        +26
  $A701  B5                         MULT
  $A702  1D                         LOADR_quick   ; inline operand = 13
  $A703  BB                         ADD
  $A704  B3                         PUSHL
  $A705  E9 7B A5 06                CALL_abs_imm1          $A57B (draw_officer_roster_sel) {bytecode}, $06
 >$A709  AC F5 CE                   CALL_abs               $CEF5 (msgbox_de54) {bytecode}
  $A70C  0C                         LOADL_quick   ; inline operand = 12
  $A70D  D2                         LSHIFT1
  $A70E  8C 5B A8                   LOADR_imm2             $A85B
  $A711  BB                         ADD
  $A712  B0                         DEREF
  $A713  B3                         PUSHL
  $A714  E9 8B CF 02                CALL_abs_imm1          $CF8B (draw_label_de6c) {bytecode}, $02
  $A718  A4 FC 7A                   LOADL_abs              $7AFC (list_page_max)
  $A71B  A6 FE 7A                   LOADR_abs              $7AFE (list_page)
  $A71E  C8                         UCMPGT
  $A71F  D8 4D A6                   JUMPF_abs              $A64D
  $A722  4D                         LOADL_qimm   ; inline operand = 13
  $A723  D6 56 A6                   JUMP_abs               $A656
 >$A726  40                         LOADL_qimm   ; inline operand = 0
  $A727  CF                         RETURN
 >$A728  0B                         LOADL_quick   ; inline operand = 11
  $A729  D1                         DEC
  $A72A  D2                         LSHIFT1
  $A72B  1D                         LOADR_quick   ; inline operand = 13
  $A72C  BB                         ADD
  $A72D  B0                         DEREF
  $A72E  CF                         RETURN

; ============================================================
; sub $A72F   (frame_off=-3, body @ $A734)
; ============================================================
  $A734  3C                         PUSH_quick   ; inline operand = 12
  $A735  E9 14 D0 02                CALL_abs_imm1          $D014 (list_count) {bytecode}, $02
  $A739  A2 FF FF                   BYTE_STORE_far         $FFFF
  $A73C  3C                         PUSH_quick   ; inline operand = 12
  $A73D  E9 35 D0 02                CALL_abs_imm1          $D035 (list_sum_field16) {bytecode}, $02
  $A741  85 FD                      STORE_near             $FD
  $A743  61                         PUSH_qimm   ; inline operand = 1
  $A744  61                         PUSH_qimm   ; inline operand = 1
  $A745  63                         PUSH_qimm   ; inline operand = 3
  $A746  62                         PUSH_qimm   ; inline operand = 2
  $A747  61                         PUSH_qimm   ; inline operand = 1
  $A748  8E A5 A7                   PUSH_imm2              $A7A5
  $A74B  8E F0 00                   PUSH_imm2              $00F0
  $A74E  62                         PUSH_qimm   ; inline operand = 2
  $A74F  E9 18 C1 10                CALL_abs_imm1          $C118 (call_in_bank) {native}, $10
  $A753  8E F3 00                   PUSH_imm2              $00F3
  $A756  8E 24 BA                   PUSH_imm2              $BA24
  $A759  8E 36 B9                   PUSH_imm2              $B936
  $A75C  8D 11                      BYTE_PUSH_imm1         +17
  $A75E  6E                         PUSH_qimm   ; inline operand = 14
  $A75F  63                         PUSH_qimm   ; inline operand = 3
  $A760  62                         PUSH_qimm   ; inline operand = 2
  $A761  68                         PUSH_qimm   ; inline operand = 8
  $A762  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $A766  0C                         LOADL_quick   ; inline operand = 12
  $A767  8F 16                      BYTE_ADD_imm1          +22
  $A769  B0                         DEREF
  $A76A  B3                         PUSHL
  $A76B  64                         PUSH_qimm   ; inline operand = 4
  $A76C  63                         PUSH_qimm   ; inline operand = 3
  $A76D  8E E1 B3                   PUSH_imm2              $B3E1
  $A770  8E F0 00                   PUSH_imm2              $00F0
  $A773  62                         PUSH_qimm   ; inline operand = 2
  $A774  E9 18 C1 0C                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0C
  $A778  0C                         LOADL_quick   ; inline operand = 12
  $A779  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $A77C  BC                         SUB
  $A77D  8B 18                      BYTE_LOADR_imm1        +24
  $A77F  B8                         UDIV
  $A780  D0                         INC
  $A781  B3                         PUSHL
  $A782  8E 9D A8                   PUSH_imm2              $A89D
  $A785  E9 87 C6 04                CALL_abs_imm1          $C687 (draw_format) {bytecode}, $04
  $A789  3C                         PUSH_quick   ; inline operand = 12
  $A78A  60                         PUSH_qimm   ; inline operand = 0
  $A78B  66                         PUSH_qimm   ; inline operand = 6
  $A78C  69                         PUSH_qimm   ; inline operand = 9
  $A78D  E9 34 D1 08                CALL_abs_imm1          $D134 (draw_prefecture_tiles) {bytecode}, $08
  $A791  3C                         PUSH_quick   ; inline operand = 12
  $A792  E9 FD CF 02                CALL_abs_imm1          $CFFD (subordinate_field3) {bytecode}, $02
  $A796  8B 12                      BYTE_LOADR_imm1        +18
  $A798  B5                         MULT
  $A799  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $A79C  BB                         ADD
  $A79D  B3                         PUSHL
  $A79E  60                         PUSH_qimm   ; inline operand = 0
  $A79F  6A                         PUSH_qimm   ; inline operand = 10
  $A7A0  63                         PUSH_qimm   ; inline operand = 3
  $A7A1  E9 0A D5 08                CALL_abs_imm1          $D50A (draw_char_tiles) {bytecode}, $08
  $A7A5  8E AB A8                   PUSH_imm2              $A8AB
  $A7A8  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
  $A7AC  0C                         LOADL_quick   ; inline operand = 12
  $A7AD  8F 14                      BYTE_ADD_imm1          +20
  $A7AF  D3                         BYTE_DEREF
  $A7B0  B3                         PUSHL
  $A7B1  0C                         LOADL_quick   ; inline operand = 12
  $A7B2  8F 13                      BYTE_ADD_imm1          +19
  $A7B4  D3                         BYTE_DEREF
  $A7B5  B3                         PUSHL
  $A7B6  87 FD                      PUSH_near              $FD
  $A7B8  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A7BB  B3                         PUSHL
  $A7BC  0C                         LOADL_quick   ; inline operand = 12
  $A7BD  78                         ADD_qimm   ; inline operand = 8
  $A7BE  B0                         DEREF
  $A7BF  B3                         PUSHL
  $A7C0  0C                         LOADL_quick   ; inline operand = 12
  $A7C1  76                         ADD_qimm   ; inline operand = 6
  $A7C2  B0                         DEREF
  $A7C3  B3                         PUSHL
  $A7C4  8E B7 A8                   PUSH_imm2              $A8B7 (msg_gold_food_heroesmen_arms_skill)
  $A7C7  E9 87 C6 0E                CALL_abs_imm1          $C687 (draw_format) {bytecode}, $0E
  $A7CB  8E F3 A8                   PUSH_imm2              $A8F3
  $A7CE  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
  $A7D2  8E 42 A8                   PUSH_imm2              $A842
  $A7D5  8E F0 00                   PUSH_imm2              $00F0
  $A7D8  62                         PUSH_qimm   ; inline operand = 2
  $A7D9  E9 18 C1 06                CALL_abs_imm1          $C118 (call_in_bank) {native}, $06
  $A7DD  CF                         RETURN

; ============================================================
; sub $B003   (frame_off=+0, body @ $B008)
; ============================================================
  $B008  3D                         PUSH_quick   ; inline operand = 13
  $B009  3C                         PUSH_quick   ; inline operand = 12
  $B00A  E9 F0 8F 04                CALL_abs_imm1          $8FF0 (set_unit_screen_pos) {native}, $04
  $B00E  8E F3 00                   PUSH_imm2              $00F3
  $B011  0E                         LOADL_quick   ; inline operand = 14
  $B012  D2                         LSHIFT1
  $B013  8C 98 BD                   LOADR_imm2             $BD98
  $B016  BB                         ADD
  $B017  B0                         DEREF
  $B018  B3                         PUSHL
  $B019  0E                         LOADL_quick   ; inline operand = 14
  $B01A  D2                         LSHIFT1
  $B01B  8C 92 BD                   LOADR_imm2             $BD92
  $B01E  BB                         ADD
  $B01F  B0                         DEREF
  $B020  B3                         PUSHL
  $B021  62                         PUSH_qimm   ; inline operand = 2
  $B022  62                         PUSH_qimm   ; inline operand = 2
  $B023  AA 24 7F                   PUSH_abs               $7F24 (unit_scr_y)
  $B026  AA 22 7F                   PUSH_abs               $7F22 (unit_scr_x)
  $B029  68                         PUSH_qimm   ; inline operand = 8
  $B02A  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $B02E  CF                         RETURN

; ============================================================
; sub $B02F   (frame_off=-2, body @ $B034)
; ============================================================
  $B034  0C                         LOADL_quick   ; inline operand = 12
  $B035  B0                         DEREF
  $B036  75                         ADD_qimm   ; inline operand = 5
  $B037  2B                         STORE_quick   ; inline operand = 11
  $B038  0B                         LOADL_quick   ; inline operand = 11
  $B039  D3                         BYTE_DEREF
  $B03A  8B 28                      BYTE_LOADR_imm1        +40
  $B03C  C6                         UCMPLT
  $B03D  D8 4E B0                   JUMPF_abs              $B04E
  $B040  8D 28                      BYTE_PUSH_imm1         +40
  $B042  62                         PUSH_qimm   ; inline operand = 2
  $B043  3B                         PUSH_quick   ; inline operand = 11
  $B044  E9 29 E2 06                CALL_abs_imm1          $E229 (add_byte_clamped) {bytecode}, $06
  $B048  60                         PUSH_qimm   ; inline operand = 0
  $B049  3C                         PUSH_quick   ; inline operand = 12
  $B04A  E9 07 92 04                CALL_abs_imm1          $9207 (draw_unit) {native}, $04
 >$B04E  CF                         RETURN

; ============================================================
; sub $B04F   (frame_off=-9, body @ $B054)
; ============================================================
  $B054  61                         PUSH_qimm   ; inline operand = 1
  $B055  0C                         LOADL_quick   ; inline operand = 12
  $B056  B0                         DEREF
  $B057  85 F7                      STORE_near             $F7
  $B059  B3                         PUSHL
  $B05A  E9 16 8A 04                CALL_abs_imm1          $8A16 (officer_stat) {native}, $04
  $B05E  D2                         LSHIFT1
  $B05F  A2 F9 FF                   BYTE_STORE_far         $FFF9
  $B062  87 F7                      PUSH_near              $F7
  $B064  E9 AB B2 02                CALL_abs_imm1          $B2AB (spend_stamina) {bytecode}, $02
  $B068  40                         LOADL_qimm   ; inline operand = 0
  $B069  29                         STORE_quick   ; inline operand = 9
 >$B06A  39                         PUSH_quick   ; inline operand = 9
  $B06B  0C                         LOADL_quick   ; inline operand = 12
  $B06C  76                         ADD_qimm   ; inline operand = 6
  $B06D  D3                         BYTE_DEREF
  $B06E  B3                         PUSHL
  $B06F  0C                         LOADL_quick   ; inline operand = 12
  $B070  75                         ADD_qimm   ; inline operand = 5
  $B071  D3                         BYTE_DEREF
  $B072  B3                         PUSHL
  $B073  E9 D8 9B 06                CALL_abs_imm1          $9BD8 (move_cursor_dir) {native}, $06
  $B077  2B                         STORE_quick   ; inline operand = 11
  $B078  40                         LOADL_qimm   ; inline operand = 0
  $B079  2A                         STORE_quick   ; inline operand = 10
  $B07A  09                         LOADL_quick   ; inline operand = 9
  $B07B  D7 B9 B0                   JUMPT_abs              $B0B9
  $B07E  0B                         LOADL_quick   ; inline operand = 11
  $B07F  D2                         LSHIFT1
  $B080  8C 9E BD                   LOADR_imm2             $BD9E
  $B083  BB                         ADD
  $B084  B0                         DEREF
  $B085  B3                         PUSHL
  $B086  A0 F9 FF                   BYTE_LOADL_far         $FFF9
  $B089  53                         LOADR_qimm   ; inline operand = 3
  $B08A  B8                         UDIV
 >$B08B  B4                         POPR
  $B08C  BB                         ADD
 >$B08D  2A                         STORE_quick   ; inline operand = 10
  $B08E  0B                         LOADL_quick   ; inline operand = 11
  $B08F  D2                         LSHIFT1
  $B090  8C C4 BD                   LOADR_imm2             $BDC4
  $B093  BB                         ADD
  $B094  B0                         DEREF
  $B095  1A                         LOADR_quick   ; inline operand = 10
  $B096  BB                         ADD
  $B097  B3                         PUSHL
  $B098  E9 97 DC 02                CALL_abs_imm1          $DC97 (roll_percent) {bytecode}, $02
  $B09C  D8 A9 B0                   JUMPF_abs              $B0A9
  $B09F  AA 28 7F                   PUSH_abs               $7F28 (cur_cell_y)
  $B0A2  AA 26 7F                   PUSH_abs               $7F26 (cur_cell_x)
  $B0A5  E9 93 85 04                CALL_abs_imm1          $8593 (clear_cell_marks) {native}, $04
 >$B0A9  09                         LOADL_quick   ; inline operand = 9
  $B0AA  D0                         INC
  $B0AB  29                         STORE_quick   ; inline operand = 9
  $B0AC  09                         LOADL_quick   ; inline operand = 9
  $B0AD  57                         LOADR_qimm   ; inline operand = 7
  $B0AE  C6                         UCMPLT
  $B0AF  D7 6A B0                   JUMPT_abs              $B06A
  $B0B2  60                         PUSH_qimm   ; inline operand = 0
  $B0B3  3C                         PUSH_quick   ; inline operand = 12
  $B0B4  E9 07 92 04                CALL_abs_imm1          $9207 (draw_unit) {native}, $04
  $B0B8  CF                         RETURN
 >$B0B9  0B                         LOADL_quick   ; inline operand = 11
  $B0BA  D9 05 00 09 00 D3 B0 0A 00 D3 B0 0F ... SWITCH_noncontig       count=5   ; .table 5 (key,target) + default (noncontiguous); SWITCH 9=>$B0D3 10=>$B0D3 15=>$B0D3 16=>$B0D3 255=>$B0A9 default=>$B0DB
 >$B0D3  A0 F9 FF                   BYTE_LOADL_far         $FFF9
  $B0D6  55                         LOADR_qimm   ; inline operand = 5
  $B0D7  B8                         UDIV
  $B0D8  D6 8D B0                   JUMP_abs               $B08D
 >$B0DB  A0 F9 FF                   BYTE_LOADL_far         $FFF9
  $B0DE  56                         LOADR_qimm   ; inline operand = 6
  $B0DF  B8                         UDIV
  $B0E0  B3                         PUSHL
  $B0E1  AC 10 D1                   CALL_abs               $D110 (get_scenario) {bytecode}
  $B0E4  D2                         LSHIFT1
  $B0E5  8C EA BD                   LOADR_imm2             $BDEA
  $B0E8  BB                         ADD
  $B0E9  B0                         DEREF
  $B0EA  D6 8B B0                   JUMP_abs               $B08B

; ============================================================
; sub $B0ED   (frame_off=-4, body @ $B0F2)
; ============================================================
  $B0F2  40                         LOADL_qimm   ; inline operand = 0
  $B0F3  2A                         STORE_quick   ; inline operand = 10
  $B0F4  3E                         PUSH_quick   ; inline operand = 14
  $B0F5  3D                         PUSH_quick   ; inline operand = 13
  $B0F6  E9 78 89 04                CALL_abs_imm1          $8978 (cell_terrain) {native}, $04
  $B0FA  2B                         STORE_quick   ; inline operand = 11
  $B0FB  0B                         LOADL_quick   ; inline operand = 11
  $B0FC  D5 F7 FF 08 00 13 B1 20 B1 20 B1 13 ... SWITCH_contig          limit=8   ; .table 8 word targets (contiguous); SWITCH 9=>$B120 10=>$B120 11=>$B113 12=>$B113 13=>$B113 14=>$B113 15=>$B120 16=>$B120 default=>$B113
 >$B113  AC 10 D1                   CALL_abs               $D110 (get_scenario) {bytecode}
  $B116  D2                         LSHIFT1
  $B117  8C 18 BE                   LOADR_imm2             $BE18
  $B11A  BB                         ADD
  $B11B  B0                         DEREF
  $B11C  CD                         SWAP
  $B11D  0A                         LOADL_quick   ; inline operand = 10
  $B11E  BB                         ADD
  $B11F  2A                         STORE_quick   ; inline operand = 10
 >$B120  0B                         LOADL_quick   ; inline operand = 11
  $B121  D2                         LSHIFT1
  $B122  8C F2 BD                   LOADR_imm2             $BDF2
  $B125  BB                         ADD
  $B126  B0                         DEREF
  $B127  B3                         PUSHL
  $B128  A0 0B 00                   BYTE_LOADL_far         $000B
  $B12B  55                         LOADR_qimm   ; inline operand = 5
  $B12C  B8                         UDIV
  $B12D  B4                         POPR
  $B12E  BB                         ADD
  $B12F  CD                         SWAP
  $B130  0A                         LOADL_quick   ; inline operand = 10
  $B131  BB                         ADD
  $B132  2A                         STORE_quick   ; inline operand = 10
  $B133  62                         PUSH_qimm   ; inline operand = 2
  $B134  3E                         PUSH_quick   ; inline operand = 14
  $B135  3D                         PUSH_quick   ; inline operand = 13
  $B136  E9 3B 97 06                CALL_abs_imm1          $973B (cell_side_occupied) {native}, $06
  $B13A  D8 50 B1                   JUMPF_abs              $B150
  $B13D  62                         PUSH_qimm   ; inline operand = 2
  $B13E  3E                         PUSH_quick   ; inline operand = 14
  $B13F  3D                         PUSH_quick   ; inline operand = 13
  $B140  E9 B7 88 04                CALL_abs_imm1          $88B7 (unit_at_cell) {native}, $04
  $B144  B0                         DEREF
  $B145  B3                         PUSHL
  $B146  E9 16 8A 04                CALL_abs_imm1          $8A16 (officer_stat) {native}, $04
  $B14A  5A                         LOADR_qimm   ; inline operand = 10
  $B14B  B8                         UDIV
  $B14C  CD                         SWAP
  $B14D  0A                         LOADL_quick   ; inline operand = 10
  $B14E  BC                         SUB
  $B14F  2A                         STORE_quick   ; inline operand = 10
 >$B150  3E                         PUSH_quick   ; inline operand = 14
  $B151  3D                         PUSH_quick   ; inline operand = 13
  $B152  E9 28 97 04                CALL_abs_imm1          $9728 (cell_targeted) {native}, $04
  $B156  D8 5C B1                   JUMPF_abs              $B15C
  $B159  89 64                      BYTE_LOADL_imm1        +100
  $B15B  2A                         STORE_quick   ; inline operand = 10
 >$B15C  3A                         PUSH_quick   ; inline operand = 10
  $B15D  E9 97 DC 02                CALL_abs_imm1          $DC97 (roll_percent) {bytecode}, $02
  $B161  D8 8D B1                   JUMPF_abs              $B18D
  $B164  8D 40                      BYTE_PUSH_imm1         +64
  $B166  0E                         LOADL_quick   ; inline operand = 14
  $B167  5E                         LOADR_qimm   ; inline operand = 14
  $B168  B5                         MULT
  $B169  1D                         LOADR_quick   ; inline operand = 13
  $B16A  BB                         ADD
  $B16B  8C EC 7B                   LOADR_imm2             $7BEC (cell_flags)
  $B16E  BB                         ADD
  $B16F  B4                         POPR
  $B170  B3                         PUSHL
  $B171  D3                         BYTE_DEREF
  $B172  DB                         OR
  $B173  D4                         BYTE_POPSTORE
  $B174  8E E0 00                   PUSH_imm2              $00E0
  $B177  0E                         LOADL_quick   ; inline operand = 14
  $B178  5E                         LOADR_qimm   ; inline operand = 14
  $B179  B5                         MULT
  $B17A  1D                         LOADR_quick   ; inline operand = 13
  $B17B  BB                         ADD
  $B17C  8C 44 7B                   LOADR_imm2             $7B44 (cell_flags2)
  $B17F  BB                         ADD
  $B180  B4                         POPR
  $B181  B3                         PUSHL
  $B182  D3                         BYTE_DEREF
  $B183  DA                         AND
  $B184  D4                         BYTE_POPSTORE
  $B185  3E                         PUSH_quick   ; inline operand = 14
  $B186  3D                         PUSH_quick   ; inline operand = 13
  $B187  E9 5E 91 04                CALL_abs_imm1          $915E (refresh_cell) {native}, $04
  $B18B  41                         LOADL_qimm   ; inline operand = 1
  $B18C  CF                         RETURN
 >$B18D  40                         LOADL_qimm   ; inline operand = 0
  $B18E  CF                         RETURN

; ============================================================
; sub $B18F   (frame_off=-6, body @ $B194)
; ============================================================
  $B194  3C                         PUSH_quick   ; inline operand = 12
  $B195  E9 41 93 02                CALL_abs_imm1          $9341 (erase_unit) {native}, $02
  $B199  8E EF 00                   PUSH_imm2              $00EF
  $B19C  0C                         LOADL_quick   ; inline operand = 12
  $B19D  72                         ADD_qimm   ; inline operand = 2
  $B19E  B4                         POPR
  $B19F  B3                         PUSHL
  $B1A0  D3                         BYTE_DEREF
  $B1A1  DA                         AND
  $B1A2  D4                         BYTE_POPSTORE
  $B1A3  0C                         LOADL_quick   ; inline operand = 12
  $B1A4  B0                         DEREF
  $B1A5  2B                         STORE_quick   ; inline operand = 11
  $B1A6  AA 66 7A                   PUSH_abs               $7A66 (player_side)
  $B1A9  E9 6A 88 02                CALL_abs_imm1          $886A (roster_leader) {native}, $02
  $B1AD  1B                         LOADR_quick   ; inline operand = 11
  $B1AE  C1                         CMPNE
  $B1AF  D8 00 B2                   JUMPF_abs              $B200
  $B1B2  0B                         LOADL_quick   ; inline operand = 11
  $B1B3  75                         ADD_qimm   ; inline operand = 5
  $B1B4  D3                         BYTE_DEREF
  $B1B5  59                         LOADR_qimm   ; inline operand = 9
  $B1B6  B8                         UDIV
  $B1B7  B3                         PUSHL
  $B1B8  66                         PUSH_qimm   ; inline operand = 6
  $B1B9  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $B1BD  7B                         ADD_qimm   ; inline operand = 11
  $B1BE  B4                         POPR
  $B1BF  BC                         SUB
  $B1C0  B3                         PUSHL
  $B1C1  E9 97 DC 02                CALL_abs_imm1          $DC97 (roll_percent) {bytecode}, $02
  $B1C5  D8 00 B2                   JUMPF_abs              $B200
  $B1C8  AA 66 7A                   PUSH_abs               $7A66 (player_side)
  $B1CB  E9 29 80 02                CALL_abs_imm1          $8029 (is_side_player) {native}, $02
  $B1CF  D8 E1 B1                   JUMPF_abs              $B1E1
  $B1D2  AC 60 90                   CALL_abs               $9060 (draw_message_row) {native}
  $B1D5  8E 20 BE                   PUSH_imm2              $BE20 (msg_c3they_havetakenprisoner)
  $B1D8  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
  $B1DC  3B                         PUSH_quick   ; inline operand = 11
  $B1DD  64                         PUSH_qimm   ; inline operand = 4
  $B1DE  D6 ED B1                   JUMP_abs               $B1ED
 >$B1E1  AC 24 90                   CALL_abs               $9024 (draw_action_prompt) {native}
  $B1E4  8E 40 BE                   PUSH_imm2              $BE40 (msg_has_beentakenprisoner)
  $B1E7  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
  $B1EB  3B                         PUSH_quick   ; inline operand = 11
  $B1EC  61                         PUSH_qimm   ; inline operand = 1
 >$B1ED  E9 23 8F 04                CALL_abs_imm1          $8F23 (draw_char_at) {native}, $04
  $B1F1  AC 66 8F                   CALL_abs               $8F66 (draw_prompt_2x) {native}
  $B1F4  8D 40                      BYTE_PUSH_imm1         +64
  $B1F6  0C                         LOADL_quick   ; inline operand = 12
  $B1F7  72                         ADD_qimm   ; inline operand = 2
  $B1F8  B4                         POPR
  $B1F9  B3                         PUSHL
  $B1FA  D3                         BYTE_DEREF
  $B1FB  DB                         OR
  $B1FC  D4                         BYTE_POPSTORE
  $B1FD  D6 9D B2                   JUMP_abs               $B29D
 >$B200  A4 6A 7A                   LOADL_abs              $7A6A (side1_officer)
  $B203  D3                         BYTE_DEREF
  $B204  1D                         LOADR_quick   ; inline operand = 13
  $B205  C1                         CMPNE
  $B206  D8 9D B2                   JUMPF_abs              $B29D
  $B209  64                         PUSH_qimm   ; inline operand = 4
  $B20A  0C                         LOADL_quick   ; inline operand = 12
  $B20B  72                         ADD_qimm   ; inline operand = 2
  $B20C  B4                         POPR
  $B20D  B3                         PUSHL
  $B20E  D3                         BYTE_DEREF
  $B20F  DB                         OR
  $B210  D4                         BYTE_POPSTORE
  $B211  0B                         LOADL_quick   ; inline operand = 11
  $B212  74                         ADD_qimm   ; inline operand = 4
  $B213  B3                         PUSHL
  $B214  0D                         LOADL_quick   ; inline operand = 13
  $B215  D4                         BYTE_POPSTORE
  $B216  0D                         LOADL_quick   ; inline operand = 13
  $B217  8B 18                      BYTE_LOADR_imm1        +24
  $B219  B5                         MULT
  $B21A  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $B21D  BB                         ADD
  $B21E  2A                         STORE_quick   ; inline operand = 10
  $B21F  3C                         PUSH_quick   ; inline operand = 12
  $B220  E9 77 88 02                CALL_abs_imm1          $8877 (officer_side) {native}, $02
  $B224  D7 2D B2                   JUMPT_abs              $B22D
  $B227  A4 68 7A                   LOADL_abs              $7A68 (side0_officer)
  $B22A  D6 30 B2                   JUMP_abs               $B230
 >$B22D  A4 6A 7A                   LOADL_abs              $7A6A (side1_officer)
 >$B230  D3                         BYTE_DEREF
  $B231  8B 18                      BYTE_LOADR_imm1        +24
  $B233  B5                         MULT
  $B234  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $B237  BB                         ADD
  $B238  29                         STORE_quick   ; inline operand = 9
  $B239  A4 68 7A                   LOADL_abs              $7A68 (side0_officer)
  $B23C  D3                         BYTE_DEREF
  $B23D  B3                         PUSHL
  $B23E  A4 6A 7A                   LOADL_abs              $7A6A (side1_officer)
  $B241  D3                         BYTE_DEREF
  $B242  B4                         POPR
  $B243  C0                         CMPEQ
  $B244  D8 59 B2                   JUMPF_abs              $B259
  $B247  3C                         PUSH_quick   ; inline operand = 12
  $B248  E9 77 88 02                CALL_abs_imm1          $8877 (officer_side) {native}, $02
  $B24C  D7 59 B2                   JUMPT_abs              $B259
  $B24F  3B                         PUSH_quick   ; inline operand = 11
  $B250  3A                         PUSH_quick   ; inline operand = 10
  $B251  39                         PUSH_quick   ; inline operand = 9
  $B252  E9 11 DA 06                CALL_abs_imm1          $DA11 (list_relink_u4_i4) {bytecode}, $06
  $B256  D6 60 B2                   JUMP_abs               $B260
 >$B259  3B                         PUSH_quick   ; inline operand = 11
  $B25A  3A                         PUSH_quick   ; inline operand = 10
  $B25B  39                         PUSH_quick   ; inline operand = 9
  $B25C  E9 A6 D9 06                CALL_abs_imm1          $D9A6 (list_relink_u0_i0) {bytecode}, $06
 >$B260  A4 68 7A                   LOADL_abs              $7A68 (side0_officer)
  $B263  D3                         BYTE_DEREF
  $B264  1D                         LOADR_quick   ; inline operand = 13
  $B265  C0                         CMPEQ
  $B266  D8 79 B2                   JUMPF_abs              $B279
  $B269  0A                         LOADL_quick   ; inline operand = 10
  $B26A  8F 16                      BYTE_ADD_imm1          +22
  $B26C  B0                         DEREF
  $B26D  D7 85 B2                   JUMPT_abs              $B285
  $B270  0A                         LOADL_quick   ; inline operand = 10
  $B271  8F 16                      BYTE_ADD_imm1          +22
  $B273  B3                         PUSHL
  $B274  0B                         LOADL_quick   ; inline operand = 11
  $B275  B1                         POPSTORE
  $B276  D6 85 B2                   JUMP_abs               $B285
 >$B279  3A                         PUSH_quick   ; inline operand = 10
  $B27A  8E 2F A2                   PUSH_imm2              $A22F
  $B27D  8E F0 00                   PUSH_imm2              $00F0
  $B280  62                         PUSH_qimm   ; inline operand = 2
  $B281  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
 >$B285  AA 66 7A                   PUSH_abs               $7A66 (player_side)
  $B288  E9 6A 88 02                CALL_abs_imm1          $886A (roster_leader) {native}, $02
  $B28C  1B                         LOADR_quick   ; inline operand = 11
  $B28D  C0                         CMPEQ
  $B28E  D8 9D B2                   JUMPF_abs              $B29D
  $B291  41                         LOADL_qimm   ; inline operand = 1
  $B292  A9 DD 77                   BYTE_STORE_abs         $77DD (battle_result)
  $B295  A4 66 7A                   LOADL_abs              $7A66 (player_side)
  $B298  51                         LOADR_qimm   ; inline operand = 1
  $B299  DC                         XOR
  $B29A  A9 DC 77                   BYTE_STORE_abs         $77DC (battle_winner)
 >$B29D  8E 80 00                   PUSH_imm2              $0080
  $B2A0  0C                         LOADL_quick   ; inline operand = 12
  $B2A1  74                         ADD_qimm   ; inline operand = 4
  $B2A2  B4                         POPR
  $B2A3  B3                         PUSHL
  $B2A4  D3                         BYTE_DEREF
  $B2A5  DB                         OR
  $B2A6  D4                         BYTE_POPSTORE
  $B2A7  AC 53 93                   CALL_abs               $9353 (draw_battle_status) {native}
  $B2AA  CF                         RETURN

; ============================================================
; sub $B2AB   (frame_off=+0, body @ $B2B0)
; ============================================================
  $B2B0  0C                         LOADL_quick   ; inline operand = 12
  $B2B1  75                         ADD_qimm   ; inline operand = 5
  $B2B2  B3                         PUSHL
  $B2B3  D3                         BYTE_DEREF
  $B2B4  D1                         DEC
  $B2B5  D4                         BYTE_POPSTORE
  $B2B6  61                         PUSH_qimm   ; inline operand = 1
  $B2B7  62                         PUSH_qimm   ; inline operand = 2
  $B2B8  3C                         PUSH_quick   ; inline operand = 12
  $B2B9  8E FF AB                   PUSH_imm2              $ABFF
  $B2BC  8E F0 00                   PUSH_imm2              $00F0
  $B2BF  62                         PUSH_qimm   ; inline operand = 2
  $B2C0  E9 18 C1 0C                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0C
  $B2C4  61                         PUSH_qimm   ; inline operand = 1
  $B2C5  61                         PUSH_qimm   ; inline operand = 1
  $B2C6  3C                         PUSH_quick   ; inline operand = 12
  $B2C7  8E FF AB                   PUSH_imm2              $ABFF
  $B2CA  8E F0 00                   PUSH_imm2              $00F0
  $B2CD  62                         PUSH_qimm   ; inline operand = 2
  $B2CE  E9 18 C1 0C                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0C
  $B2D2  CF                         RETURN

; ============================================================
; sub $B2D3   (frame_off=+0, body @ $B2D8)
; ============================================================
  $B2D8  8D 40                      BYTE_PUSH_imm1         +64
  $B2DA  0C                         LOADL_quick   ; inline operand = 12
  $B2DB  72                         ADD_qimm   ; inline operand = 2
  $B2DC  B4                         POPR
  $B2DD  B3                         PUSHL
  $B2DE  D3                         BYTE_DEREF
  $B2DF  DB                         OR
  $B2E0  D4                         BYTE_POPSTORE
  $B2E1  8E EF 00                   PUSH_imm2              $00EF
  $B2E4  0C                         LOADL_quick   ; inline operand = 12
  $B2E5  72                         ADD_qimm   ; inline operand = 2
  $B2E6  B4                         POPR
  $B2E7  B3                         PUSHL
  $B2E8  D3                         BYTE_DEREF
  $B2E9  DA                         AND
  $B2EA  D4                         BYTE_POPSTORE
  $B2EB  CF                         RETURN

; ============================================================
; sub $B2EC   (frame_off=+0, body @ $B2F1)
; ============================================================
  $B2F1  3E                         PUSH_quick   ; inline operand = 14
  $B2F2  3C                         PUSH_quick   ; inline operand = 12
  $B2F3  E9 16 8A 04                CALL_abs_imm1          $8A16 (officer_stat) {native}, $04
  $B2F7  B3                         PUSHL
  $B2F8  3E                         PUSH_quick   ; inline operand = 14
  $B2F9  3D                         PUSH_quick   ; inline operand = 13
  $B2FA  E9 16 8A 04                CALL_abs_imm1          $8A16 (officer_stat) {native}, $04
  $B2FE  B4                         POPR
  $B2FF  C8                         UCMPGT
  $B300  D8 12 B3                   JUMPF_abs              $B312
  $B303  8D 64                      BYTE_PUSH_imm1         +100
  $B305  3E                         PUSH_quick   ; inline operand = 14
  $B306  3C                         PUSH_quick   ; inline operand = 12
  $B307  8E FF AB                   PUSH_imm2              $ABFF
  $B30A  8E F0 00                   PUSH_imm2              $00F0
  $B30D  62                         PUSH_qimm   ; inline operand = 2
  $B30E  E9 18 C1 0C                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0C
 >$B312  CF                         RETURN

; ============================================================
; sub $B313   (frame_off=+0, body @ $B318)
; ============================================================
  $B318  8E 5B BE                   PUSH_imm2              $BE5B (msg_brother)
  $B31B  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
  $B31F  3C                         PUSH_quick   ; inline operand = 12
  $B320  E9 6A 88 02                CALL_abs_imm1          $886A (roster_leader) {native}, $02
  $B324  B3                         PUSHL
  $B325  62                         PUSH_qimm   ; inline operand = 2
  $B326  E9 23 8F 04                CALL_abs_imm1          $8F23 (draw_char_at) {native}, $04
  $B32A  0E                         LOADL_quick   ; inline operand = 14
  $B32B  D8 3B B3                   JUMPF_abs              $B33B
  $B32E  AC CE 85                   CALL_abs               $85CE (msg_defend) {native}
  $B331  8E 6F BE                   PUSH_imm2              $BE6F
  $B334  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
  $B338  D6 45 B3                   JUMP_abs               $B345
 >$B33B  8E 7A BE                   PUSH_imm2              $BE7A (msg_it_s_apity_but)
  $B33E  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
  $B342  AC C1 85                   CALL_abs               $85C1 (msg_attack) {native}
 >$B345  3D                         PUSH_quick   ; inline operand = 13
  $B346  66                         PUSH_qimm   ; inline operand = 6
  $B347  E9 23 8F 04                CALL_abs_imm1          $8F23 (draw_char_at) {native}, $04
  $B34B  CF                         RETURN

; ============================================================
; sub $B34C   (frame_off=+0, body @ $B351)
; ============================================================
  $B351  3E                         PUSH_quick   ; inline operand = 14
  $B352  E9 D3 B2 02                CALL_abs_imm1          $B2D3 (set_moved_flag) {bytecode}, $02
  $B356  AC 24 90                   CALL_abs               $9024 (draw_action_prompt) {native}
  $B359  AA 66 7A                   PUSH_abs               $7A66 (player_side)
  $B35C  E9 29 80 02                CALL_abs_imm1          $8029 (is_side_player) {native}, $02
  $B360  D8 76 B3                   JUMPF_abs              $B376
  $B363  0D                         LOADL_quick   ; inline operand = 13
  $B364  83 13                      LOADR_near             $13
  $B366  C0                         CMPEQ
  $B367  D8 72 B3                   JUMPF_abs              $B372
  $B36A  61                         PUSH_qimm   ; inline operand = 1
 >$B36B  3F                         PUSH_quick   ; inline operand = 15
  $B36C  AA 66 7A                   PUSH_abs               $7A66 (player_side)
  $B36F  D6 89 B3                   JUMP_abs               $B389
 >$B372  60                         PUSH_qimm   ; inline operand = 0
  $B373  D6 6B B3                   JUMP_abs               $B36B
 >$B376  0D                         LOADL_quick   ; inline operand = 13
  $B377  83 13                      LOADR_near             $13
  $B379  C0                         CMPEQ
  $B37A  D8 81 B3                   JUMPF_abs              $B381
  $B37D  60                         PUSH_qimm   ; inline operand = 0
  $B37E  D6 82 B3                   JUMP_abs               $B382
 >$B381  61                         PUSH_qimm   ; inline operand = 1
 >$B382  3F                         PUSH_quick   ; inline operand = 15
  $B383  A4 66 7A                   LOADL_abs              $7A66 (player_side)
  $B386  51                         LOADR_qimm   ; inline operand = 1
  $B387  DC                         XOR
  $B388  B3                         PUSHL
 >$B389  E9 13 B3 06                CALL_abs_imm1          $B313 (announce_side_action) {bytecode}, $06
  $B38D  AC 66 8F                   CALL_abs               $8F66 (draw_prompt_2x) {native}
  $B390  60                         PUSH_qimm   ; inline operand = 0
  $B391  3F                         PUSH_quick   ; inline operand = 15
  $B392  3D                         PUSH_quick   ; inline operand = 13
  $B393  E9 EC B2 06                CALL_abs_imm1          $B2EC (maybe_raise_stat) {bytecode}, $06
  $B397  61                         PUSH_qimm   ; inline operand = 1
  $B398  3F                         PUSH_quick   ; inline operand = 15
  $B399  3D                         PUSH_quick   ; inline operand = 13
  $B39A  E9 EC B2 06                CALL_abs_imm1          $B2EC (maybe_raise_stat) {bytecode}, $06
  $B39E  3E                         PUSH_quick   ; inline operand = 14
  $B39F  E9 41 93 02                CALL_abs_imm1          $9341 (erase_unit) {native}, $02
  $B3A3  60                         PUSH_qimm   ; inline operand = 0
  $B3A4  3C                         PUSH_quick   ; inline operand = 12
  $B3A5  E9 07 92 04                CALL_abs_imm1          $9207 (draw_unit) {native}, $04
  $B3A9  AC 53 93                   CALL_abs               $9353 (draw_battle_status) {native}
  $B3AC  CF                         RETURN

; ============================================================
; sub $B3AD   (frame_off=-2, body @ $B3B2)
; ============================================================
  $B3B2  8D 64                      BYTE_PUSH_imm1         +100
  $B3B4  8D 1F                      BYTE_PUSH_imm1         +31
  $B3B6  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $B3BA  8F 55                      BYTE_ADD_imm1          +85
  $B3BC  B3                         PUSHL
  $B3BD  0C                         LOADL_quick   ; inline operand = 12
  $B3BE  75                         ADD_qimm   ; inline operand = 5
  $B3BF  D3                         BYTE_DEREF
  $B3C0  83 13                      LOADR_near             $13
  $B3C2  BB                         ADD
  $B3C3  B3                         PUSHL
  $B3C4  E9 3F E1 06                CALL_abs_imm1          $E13F (muldiv) {bytecode}, $06
  $B3C8  2B                         STORE_quick   ; inline operand = 11
  $B3C9  3E                         PUSH_quick   ; inline operand = 14
  $B3CA  3D                         PUSH_quick   ; inline operand = 13
  $B3CB  3B                         PUSH_quick   ; inline operand = 11
  $B3CC  E9 3F E1 06                CALL_abs_imm1          $E13F (muldiv) {bytecode}, $06
  $B3D0  53                         LOADR_qimm   ; inline operand = 3
  $B3D1  B8                         UDIV
  $B3D2  1F                         LOADR_quick   ; inline operand = 15
  $B3D3  BB                         ADD
  $B3D4  D0                         INC
  $B3D5  CF                         RETURN

; ============================================================
; sub $B3D6   (frame_off=-10, body @ $B3DB)
; ============================================================
  $B3DB  61                         PUSH_qimm   ; inline operand = 1
  $B3DC  3C                         PUSH_quick   ; inline operand = 12
  $B3DD  E9 07 92 04                CALL_abs_imm1          $9207 (draw_unit) {native}, $04
  $B3E1  61                         PUSH_qimm   ; inline operand = 1
  $B3E2  3E                         PUSH_quick   ; inline operand = 14
  $B3E3  E9 07 92 04                CALL_abs_imm1          $9207 (draw_unit) {native}, $04
 >$B3E7  60                         PUSH_qimm   ; inline operand = 0
  $B3E8  3C                         PUSH_quick   ; inline operand = 12
  $B3E9  E9 CD 86 04                CALL_abs_imm1          $86CD (stat_tier) {native}, $04
  $B3ED  B3                         PUSHL
  $B3EE  0E                         LOADL_quick   ; inline operand = 14
  $B3EF  76                         ADD_qimm   ; inline operand = 6
  $B3F0  D3                         BYTE_DEREF
  $B3F1  B3                         PUSHL
  $B3F2  0E                         LOADL_quick   ; inline operand = 14
  $B3F3  75                         ADD_qimm   ; inline operand = 5
  $B3F4  D3                         BYTE_DEREF
  $B3F5  B3                         PUSHL
  $B3F6  0C                         LOADL_quick   ; inline operand = 12
  $B3F7  76                         ADD_qimm   ; inline operand = 6
  $B3F8  D3                         BYTE_DEREF
  $B3F9  B3                         PUSHL
  $B3FA  0C                         LOADL_quick   ; inline operand = 12
  $B3FB  75                         ADD_qimm   ; inline operand = 5
  $B3FC  D3                         BYTE_DEREF
  $B3FD  B3                         PUSHL
  $B3FE  E9 A5 8F 0A                CALL_abs_imm1          $8FA5 (animate_clash) {native}, $0A
  $B402  60                         PUSH_qimm   ; inline operand = 0
  $B403  60                         PUSH_qimm   ; inline operand = 0
  $B404  AA 68 7A                   PUSH_abs               $7A68 (side0_officer)
  $B407  3F                         PUSH_quick   ; inline operand = 15
  $B408  3D                         PUSH_quick   ; inline operand = 13
  $B409  E9 B2 87 0A                CALL_abs_imm1          $87B2 (calc_unit_strength) {native}, $0A
  $B40D  B3                         PUSHL
  $B40E  60                         PUSH_qimm   ; inline operand = 0
  $B40F  61                         PUSH_qimm   ; inline operand = 1
  $B410  AA 6A 7A                   PUSH_abs               $7A6A (side1_officer)
  $B413  3D                         PUSH_quick   ; inline operand = 13
  $B414  3F                         PUSH_quick   ; inline operand = 15
  $B415  E9 B2 87 0A                CALL_abs_imm1          $87B2 (calc_unit_strength) {native}, $0A
  $B419  B3                         PUSHL
  $B41A  E9 A3 E1 04                CALL_abs_imm1          $E1A3 (ratio_percent) {bytecode}, $04
  $B41E  2B                         STORE_quick   ; inline operand = 11
  $B41F  89 64                      BYTE_LOADL_imm1        +100
  $B421  1B                         LOADR_quick   ; inline operand = 11
  $B422  BC                         SUB
  $B423  2A                         STORE_quick   ; inline operand = 10
  $B424  0A                         LOADL_quick   ; inline operand = 10
  $B425  1A                         LOADR_quick   ; inline operand = 10
  $B426  B5                         MULT
  $B427  28                         STORE_quick   ; inline operand = 8
  $B428  B3                         PUSHL
  $B429  0B                         LOADL_quick   ; inline operand = 11
  $B42A  1B                         LOADR_quick   ; inline operand = 11
  $B42B  B5                         MULT
  $B42C  29                         STORE_quick   ; inline operand = 9
  $B42D  B4                         POPR
  $B42E  BB                         ADD
  $B42F  27                         STORE_quick   ; inline operand = 7
  $B430  61                         PUSH_qimm   ; inline operand = 1
  $B431  0B                         LOADL_quick   ; inline operand = 11
  $B432  D2                         LSHIFT1
  $B433  B3                         PUSHL
  $B434  0A                         LOADL_quick   ; inline operand = 10
  $B435  B4                         POPR
  $B436  B8                         UDIV
  $B437  B3                         PUSHL
  $B438  37                         PUSH_quick   ; inline operand = 7
  $B439  38                         PUSH_quick   ; inline operand = 8
  $B43A  3F                         PUSH_quick   ; inline operand = 15
  $B43B  E9 AD B3 0A                CALL_abs_imm1          $B3AD (calc_melee_damage) {bytecode}, $0A
  $B43F  B3                         PUSHL
  $B440  0F                         LOADL_quick   ; inline operand = 15
  $B441  75                         ADD_qimm   ; inline operand = 5
  $B442  B3                         PUSHL
  $B443  E9 42 E2 04                CALL_abs_imm1          $E242 (sub_byte_saturating) {bytecode}, $04
  $B447  60                         PUSH_qimm   ; inline operand = 0
  $B448  0A                         LOADL_quick   ; inline operand = 10
  $B449  D2                         LSHIFT1
  $B44A  B3                         PUSHL
  $B44B  0B                         LOADL_quick   ; inline operand = 11
  $B44C  B4                         POPR
  $B44D  B8                         UDIV
  $B44E  B3                         PUSHL
  $B44F  37                         PUSH_quick   ; inline operand = 7
  $B450  39                         PUSH_quick   ; inline operand = 9
  $B451  3D                         PUSH_quick   ; inline operand = 13
  $B452  E9 AD B3 0A                CALL_abs_imm1          $B3AD (calc_melee_damage) {bytecode}, $0A
  $B456  B3                         PUSHL
  $B457  0D                         LOADL_quick   ; inline operand = 13
  $B458  75                         ADD_qimm   ; inline operand = 5
  $B459  B3                         PUSHL
  $B45A  E9 42 E2 04                CALL_abs_imm1          $E242 (sub_byte_saturating) {bytecode}, $04
  $B45E  61                         PUSH_qimm   ; inline operand = 1
  $B45F  3C                         PUSH_quick   ; inline operand = 12
  $B460  E9 07 92 04                CALL_abs_imm1          $9207 (draw_unit) {native}, $04
  $B464  61                         PUSH_qimm   ; inline operand = 1
  $B465  3E                         PUSH_quick   ; inline operand = 14
  $B466  E9 07 92 04                CALL_abs_imm1          $9207 (draw_unit) {native}, $04
  $B46A  0D                         LOADL_quick   ; inline operand = 13
  $B46B  75                         ADD_qimm   ; inline operand = 5
  $B46C  D3                         BYTE_DEREF
  $B46D  D7 85 B4                   JUMPT_abs              $B485
  $B470  0F                         LOADL_quick   ; inline operand = 15
  $B471  75                         ADD_qimm   ; inline operand = 5
  $B472  D3                         BYTE_DEREF
  $B473  D7 7B B4                   JUMPT_abs              $B47B
  $B476  0F                         LOADL_quick   ; inline operand = 15
  $B477  75                         ADD_qimm   ; inline operand = 5
  $B478  B3                         PUSHL
  $B479  41                         LOADL_qimm   ; inline operand = 1
  $B47A  D4                         BYTE_POPSTORE
 >$B47B  3D                         PUSH_quick   ; inline operand = 13
  $B47C  3D                         PUSH_quick   ; inline operand = 13
  $B47D  3C                         PUSH_quick   ; inline operand = 12
  $B47E  3F                         PUSH_quick   ; inline operand = 15
  $B47F  3E                         PUSH_quick   ; inline operand = 14
  $B480  E9 4C B3 0A                CALL_abs_imm1          $B34C (apply_battle_result) {bytecode}, $0A
  $B484  CF                         RETURN
 >$B485  0F                         LOADL_quick   ; inline operand = 15
  $B486  75                         ADD_qimm   ; inline operand = 5
  $B487  D3                         BYTE_DEREF
  $B488  D7 E7 B3                   JUMPT_abs              $B3E7
  $B48B  3D                         PUSH_quick   ; inline operand = 13
  $B48C  3F                         PUSH_quick   ; inline operand = 15
  $B48D  3E                         PUSH_quick   ; inline operand = 14
  $B48E  3D                         PUSH_quick   ; inline operand = 13
  $B48F  3C                         PUSH_quick   ; inline operand = 12
  $B490  E9 4C B3 0A                CALL_abs_imm1          $B34C (apply_battle_result) {bytecode}, $0A
  $B494  CF                         RETURN

; ============================================================
; sub $B495   (frame_off=+0, body @ $B49A)
; ============================================================
  $B49A  0C                         LOADL_quick   ; inline operand = 12
  $B49B  75                         ADD_qimm   ; inline operand = 5
  $B49C  B3                         PUSHL
  $B49D  8D 79                      BYTE_PUSH_imm1         +121
  $B49F  0D                         LOADL_quick   ; inline operand = 13
  $B4A0  8F 10                      BYTE_ADD_imm1          +16
  $B4A2  D3                         BYTE_DEREF
  $B4A3  B3                         PUSHL
  $B4A4  89 78                      BYTE_LOADL_imm1        +120
  $B4A6  B4                         POPR
  $B4A7  BC                         SUB
  $B4A8  B3                         PUSHL
  $B4A9  0C                         LOADL_quick   ; inline operand = 12
  $B4AA  75                         ADD_qimm   ; inline operand = 5
  $B4AB  D3                         BYTE_DEREF
  $B4AC  8F FB                      BYTE_ADD_imm1          -5
  $B4AE  B3                         PUSHL
  $B4AF  E9 3F E1 06                CALL_abs_imm1          $E13F (muldiv) {bytecode}, $06
  $B4B3  D0                         INC
  $B4B4  D4                         BYTE_POPSTORE
  $B4B5  6F                         PUSH_qimm   ; inline operand = 15
  $B4B6  60                         PUSH_qimm   ; inline operand = 0
  $B4B7  3C                         PUSH_quick   ; inline operand = 12
  $B4B8  8E FF AB                   PUSH_imm2              $ABFF
  $B4BB  8E F0 00                   PUSH_imm2              $00F0
  $B4BE  62                         PUSH_qimm   ; inline operand = 2
  $B4BF  E9 18 C1 0C                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0C
  $B4C3  6F                         PUSH_qimm   ; inline operand = 15
  $B4C4  61                         PUSH_qimm   ; inline operand = 1
  $B4C5  3C                         PUSH_quick   ; inline operand = 12
  $B4C6  8E FF AB                   PUSH_imm2              $ABFF
  $B4C9  8E F0 00                   PUSH_imm2              $00F0
  $B4CC  62                         PUSH_qimm   ; inline operand = 2
  $B4CD  E9 18 C1 0C                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0C
  $B4D1  6F                         PUSH_qimm   ; inline operand = 15
  $B4D2  60                         PUSH_qimm   ; inline operand = 0
  $B4D3  3D                         PUSH_quick   ; inline operand = 13
  $B4D4  8E FF AB                   PUSH_imm2              $ABFF
  $B4D7  8E F0 00                   PUSH_imm2              $00F0
  $B4DA  62                         PUSH_qimm   ; inline operand = 2
  $B4DB  E9 18 C1 0C                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0C
  $B4DF  6F                         PUSH_qimm   ; inline operand = 15
  $B4E0  61                         PUSH_qimm   ; inline operand = 1
  $B4E1  3D                         PUSH_quick   ; inline operand = 13
  $B4E2  8E FF AB                   PUSH_imm2              $ABFF
  $B4E5  8E F0 00                   PUSH_imm2              $00F0
  $B4E8  62                         PUSH_qimm   ; inline operand = 2
  $B4E9  E9 18 C1 0C                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0C
  $B4ED  CF                         RETURN

; ============================================================
; sub $B4EE   (frame_off=+0, body @ $B4F3)
; ============================================================
  $B4F3  64                         PUSH_qimm   ; inline operand = 4
  $B4F4  0D                         LOADL_quick   ; inline operand = 13
  $B4F5  75                         ADD_qimm   ; inline operand = 5
  $B4F6  B4                         POPR
  $B4F7  B3                         PUSHL
  $B4F8  D3                         BYTE_DEREF
  $B4F9  BC                         SUB
  $B4FA  D4                         BYTE_POPSTORE
  $B4FB  65                         PUSH_qimm   ; inline operand = 5
  $B4FC  60                         PUSH_qimm   ; inline operand = 0
  $B4FD  3D                         PUSH_quick   ; inline operand = 13
  $B4FE  8E FF AB                   PUSH_imm2              $ABFF
  $B501  8E F0 00                   PUSH_imm2              $00F0
  $B504  62                         PUSH_qimm   ; inline operand = 2
  $B505  E9 18 C1 0C                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0C
  $B509  65                         PUSH_qimm   ; inline operand = 5
  $B50A  61                         PUSH_qimm   ; inline operand = 1
  $B50B  3D                         PUSH_quick   ; inline operand = 13
  $B50C  8E FF AB                   PUSH_imm2              $ABFF
  $B50F  8E F0 00                   PUSH_imm2              $00F0
  $B512  62                         PUSH_qimm   ; inline operand = 2
  $B513  E9 18 C1 0C                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0C
  $B517  60                         PUSH_qimm   ; inline operand = 0
  $B518  3C                         PUSH_quick   ; inline operand = 12
  $B519  E9 07 92 04                CALL_abs_imm1          $9207 (draw_unit) {native}, $04
  $B51D  0F                         LOADL_quick   ; inline operand = 15
  $B51E  75                         ADD_qimm   ; inline operand = 5
  $B51F  B3                         PUSHL
  $B520  D3                         BYTE_DEREF
  $B521  D1                         DEC
  $B522  D4                         BYTE_POPSTORE
  $B523  63                         PUSH_qimm   ; inline operand = 3
  $B524  62                         PUSH_qimm   ; inline operand = 2
  $B525  3F                         PUSH_quick   ; inline operand = 15
  $B526  8E FF AB                   PUSH_imm2              $ABFF
  $B529  8E F0 00                   PUSH_imm2              $00F0
  $B52C  62                         PUSH_qimm   ; inline operand = 2
  $B52D  E9 18 C1 0C                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0C
  $B531  60                         PUSH_qimm   ; inline operand = 0
  $B532  3E                         PUSH_quick   ; inline operand = 14
  $B533  E9 07 92 04                CALL_abs_imm1          $9207 (draw_unit) {native}, $04
  $B537  CF                         RETURN

; ============================================================
; sub $B538   (frame_off=-4, body @ $B53D)
; ============================================================
  $B53D  61                         PUSH_qimm   ; inline operand = 1
  $B53E  60                         PUSH_qimm   ; inline operand = 0
  $B53F  60                         PUSH_qimm   ; inline operand = 0
  $B540  E9 4F DD 02                CALL_abs_imm1          $DD4F (list77df_elem) {bytecode}, $02
  $B544  B3                         PUSHL
  $B545  3F                         PUSH_quick   ; inline operand = 15
  $B546  3D                         PUSH_quick   ; inline operand = 13
  $B547  E9 B2 87 0A                CALL_abs_imm1          $87B2 (calc_unit_strength) {native}, $0A
  $B54B  B3                         PUSHL
  $B54C  60                         PUSH_qimm   ; inline operand = 0
  $B54D  61                         PUSH_qimm   ; inline operand = 1
  $B54E  61                         PUSH_qimm   ; inline operand = 1
  $B54F  E9 4F DD 02                CALL_abs_imm1          $DD4F (list77df_elem) {bytecode}, $02
  $B553  B3                         PUSHL
  $B554  3D                         PUSH_quick   ; inline operand = 13
  $B555  3F                         PUSH_quick   ; inline operand = 15
  $B556  E9 B2 87 0A                CALL_abs_imm1          $87B2 (calc_unit_strength) {native}, $0A
  $B55A  B3                         PUSHL
  $B55B  E9 A3 E1 04                CALL_abs_imm1          $E1A3 (ratio_percent) {bytecode}, $04
  $B55F  2B                         STORE_quick   ; inline operand = 11
  $B560  89 64                      BYTE_LOADL_imm1        +100
  $B562  1B                         LOADR_quick   ; inline operand = 11
  $B563  BC                         SUB
  $B564  2A                         STORE_quick   ; inline operand = 10
  $B565  8D 29                      BYTE_PUSH_imm1         +41
  $B567  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $B56B  8F 46                      BYTE_ADD_imm1          +70
  $B56D  B3                         PUSHL
  $B56E  3A                         PUSH_quick   ; inline operand = 10
  $B56F  8D 64                      BYTE_PUSH_imm1         +100
  $B571  3B                         PUSH_quick   ; inline operand = 11
  $B572  E9 3F E1 06                CALL_abs_imm1          $E13F (muldiv) {bytecode}, $06
  $B576  B4                         POPR
  $B577  C9                         UCMPGE
  $B578  CF                         RETURN

; ============================================================
; sub $B579   (frame_off=+0, body @ $B57E)
; ============================================================
  $B57E  0C                         LOADL_quick   ; inline operand = 12
  $B57F  B0                         DEREF
  $B580  2D                         STORE_quick   ; inline operand = 13
  $B581  8D 65                      BYTE_PUSH_imm1         +101
  $B583  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $B587  B3                         PUSHL
  $B588  62                         PUSH_qimm   ; inline operand = 2
  $B589  3D                         PUSH_quick   ; inline operand = 13
  $B58A  E9 5E D1 04                CALL_abs_imm1          $D15E (get_char_stat) {bytecode}, $04
  $B58E  B4                         POPR
  $B58F  C8                         UCMPGT
  $B590  D7 AD B5                   JUMPT_abs              $B5AD
  $B593  0D                         LOADL_quick   ; inline operand = 13
  $B594  75                         ADD_qimm   ; inline operand = 5
  $B595  D3                         BYTE_DEREF
  $B596  5A                         LOADR_qimm   ; inline operand = 10
  $B597  C6                         UCMPLT
  $B598  D7 AD B5                   JUMPT_abs              $B5AD
  $B59B  61                         PUSH_qimm   ; inline operand = 1
  $B59C  3C                         PUSH_quick   ; inline operand = 12
  $B59D  3C                         PUSH_quick   ; inline operand = 12
  $B59E  E9 4D 98 06                CALL_abs_imm1          $984D (find_best_adjacent) {native}, $06
  $B5A2  D8 AD B5                   JUMPF_abs              $B5AD
  $B5A5  3C                         PUSH_quick   ; inline operand = 12
  $B5A6  E9 A3 95 02                CALL_abs_imm1          $95A3 (officer_health) {native}, $02
  $B5AA  D8 AF B5                   JUMPF_abs              $B5AF
 >$B5AD  40                         LOADL_qimm   ; inline operand = 0
  $B5AE  CF                         RETURN
 >$B5AF  41                         LOADL_qimm   ; inline operand = 1
  $B5B0  CF                         RETURN

; ============================================================
; sub $B5B1   (frame_off=-8, body @ $B5B6)
; ============================================================
  $B5B6  0C                         LOADL_quick   ; inline operand = 12
  $B5B7  B0                         DEREF
  $B5B8  2A                         STORE_quick   ; inline operand = 10
  $B5B9  0D                         LOADL_quick   ; inline operand = 13
  $B5BA  B0                         DEREF
  $B5BB  29                         STORE_quick   ; inline operand = 9
  $B5BC  A4 66 7A                   LOADL_abs              $7A66 (player_side)
  $B5BF  51                         LOADR_qimm   ; inline operand = 1
  $B5C0  DC                         XOR
  $B5C1  B3                         PUSHL
  $B5C2  E9 29 80 02                CALL_abs_imm1          $8029 (is_side_player) {native}, $02
  $B5C6  D8 80 B6                   JUMPF_abs              $B680
  $B5C9  AC 24 90                   CALL_abs               $9024 (draw_action_prompt) {native}
  $B5CC  A4 96 7A                   LOADL_abs              $7A96 (msg_win_x)
  $B5CF  D0                         INC
  $B5D0  28                         STORE_quick   ; inline operand = 8
  $B5D1  8E 8E BE                   PUSH_imm2              $BE8E (msg_brother_be8e)
  $B5D4  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
  $B5D8  3D                         PUSH_quick   ; inline operand = 13
  $B5D9  E9 77 88 02                CALL_abs_imm1          $8877 (officer_side) {native}, $02
  $B5DD  B3                         PUSHL
  $B5DE  E9 6A 88 02                CALL_abs_imm1          $886A (roster_leader) {native}, $02
  $B5E2  B3                         PUSHL
  $B5E3  62                         PUSH_qimm   ; inline operand = 2
  $B5E4  E9 23 8F 04                CALL_abs_imm1          $8F23 (draw_char_at) {native}, $04
  $B5E8  3A                         PUSH_quick   ; inline operand = 10
  $B5E9  64                         PUSH_qimm   ; inline operand = 4
  $B5EA  E9 23 8F 04                CALL_abs_imm1          $8F23 (draw_char_at) {native}, $04
  $B5EE  39                         PUSH_quick   ; inline operand = 9
  $B5EF  67                         PUSH_qimm   ; inline operand = 7
  $B5F0  E9 23 8F 04                CALL_abs_imm1          $8F23 (draw_char_at) {native}, $04
  $B5F4  8E A2 BE                   PUSH_imm2              $BEA2 (msg_challengesto_a_duel_w)
  $B5F7  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
  $B5FB  0D                         LOADL_quick   ; inline operand = 13
  $B5FC  76                         ADD_qimm   ; inline operand = 6
  $B5FD  D3                         BYTE_DEREF
  $B5FE  B3                         PUSHL
  $B5FF  0D                         LOADL_quick   ; inline operand = 13
  $B600  75                         ADD_qimm   ; inline operand = 5
  $B601  D3                         BYTE_DEREF
  $B602  B3                         PUSHL
  $B603  E9 F0 8F 04                CALL_abs_imm1          $8FF0 (set_unit_screen_pos) {native}, $04
 >$B607  AC 24 90                   CALL_abs               $9024 (draw_action_prompt) {native}
  $B60A  8E BF BE                   PUSH_imm2              $BEBF (msg_action_decline_fight)
  $B60D  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
  $B611  39                         PUSH_quick   ; inline operand = 9
  $B612  61                         PUSH_qimm   ; inline operand = 1
  $B613  E9 23 8F 04                CALL_abs_imm1          $8F23 (draw_char_at) {native}, $04
  $B617  62                         PUSH_qimm   ; inline operand = 2
  $B618  61                         PUSH_qimm   ; inline operand = 1
  $B619  60                         PUSH_qimm   ; inline operand = 0
  $B61A  A4 94 7A                   LOADL_abs              $7A94 (msg_win_y)
  $B61D  75                         ADD_qimm   ; inline operand = 5
  $B61E  B3                         PUSHL
  $B61F  A4 96 7A                   LOADL_abs              $7A96 (msg_win_x)
  $B622  D0                         INC
  $B623  B3                         PUSHL
  $B624  62                         PUSH_qimm   ; inline operand = 2
  $B625  8E 86 A4                   PUSH_imm2              $A486
  $B628  8E F0 00                   PUSH_imm2              $00F0
  $B62B  62                         PUSH_qimm   ; inline operand = 2
  $B62C  E9 18 C1 12                CALL_abs_imm1          $C118 (call_in_bank) {native}, $12
  $B630  2B                         STORE_quick   ; inline operand = 11
  $B631  0B                         LOADL_quick   ; inline operand = 11
  $B632  8B FF                      BYTE_LOADR_imm1        -1
  $B634  C1                         CMPNE
  $B635  D8 07 B6                   JUMPF_abs              $B607
  $B638  0C                         LOADL_quick   ; inline operand = 12
  $B639  76                         ADD_qimm   ; inline operand = 6
  $B63A  D3                         BYTE_DEREF
  $B63B  B3                         PUSHL
  $B63C  0C                         LOADL_quick   ; inline operand = 12
  $B63D  75                         ADD_qimm   ; inline operand = 5
  $B63E  D3                         BYTE_DEREF
  $B63F  B3                         PUSHL
  $B640  E9 F0 8F 04                CALL_abs_imm1          $8FF0 (set_unit_screen_pos) {native}, $04
  $B644  AC 24 90                   CALL_abs               $9024 (draw_action_prompt) {native}
  $B647  39                         PUSH_quick   ; inline operand = 9
  $B648  61                         PUSH_qimm   ; inline operand = 1
  $B649  E9 23 8F 04                CALL_abs_imm1          $8F23 (draw_char_at) {native}, $04
  $B64D  0B                         LOADL_quick   ; inline operand = 11
  $B64E  51                         LOADR_qimm   ; inline operand = 1
  $B64F  C0                         CMPEQ
  $B650  D8 76 B6                   JUMPF_abs              $B676
  $B653  39                         PUSH_quick   ; inline operand = 9
  $B654  3D                         PUSH_quick   ; inline operand = 13
  $B655  E9 79 B5 04                CALL_abs_imm1          $B579 (try_flee) {bytecode}, $04
  $B659  D8 76 B6                   JUMPF_abs              $B676
  $B65C  8E D9 BE                   PUSH_imm2              $BED9 (msg_hasrejectedthechallenge)
  $B65F  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
  $B663  3D                         PUSH_quick   ; inline operand = 13
  $B664  E9 86 8F 02                CALL_abs_imm1          $8F86 (set_officer_cell) {native}, $02
  $B668  39                         PUSH_quick   ; inline operand = 9
  $B669  3D                         PUSH_quick   ; inline operand = 13
  $B66A  3A                         PUSH_quick   ; inline operand = 10
  $B66B  3C                         PUSH_quick   ; inline operand = 12
  $B66C  E9 EE B4 08                CALL_abs_imm1          $B4EE (apply_withdraw) {bytecode}, $08
  $B670  61                         PUSH_qimm   ; inline operand = 1
  $B671  E9 5A D6 02                CALL_abs_imm1          $D65A (delay_abortable) {bytecode}, $02
  $B675  CF                         RETURN
 >$B676  8E F7 BE                   PUSH_imm2              $BEF7 (msg_hasacceptedthechallenge)
  $B679  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
  $B67D  D6 B0 B6                   JUMP_abs               $B6B0
 >$B680  39                         PUSH_quick   ; inline operand = 9
  $B681  3D                         PUSH_quick   ; inline operand = 13
  $B682  3A                         PUSH_quick   ; inline operand = 10
  $B683  3C                         PUSH_quick   ; inline operand = 12
  $B684  E9 38 B5 08                CALL_abs_imm1          $B538 (duel_odds_check) {bytecode}, $08
  $B688  D7 A9 B6                   JUMPT_abs              $B6A9
  $B68B  39                         PUSH_quick   ; inline operand = 9
  $B68C  3D                         PUSH_quick   ; inline operand = 13
  $B68D  E9 79 B5 04                CALL_abs_imm1          $B579 (try_flee) {bytecode}, $04
  $B691  D8 A9 B6                   JUMPF_abs              $B6A9
  $B694  3D                         PUSH_quick   ; inline operand = 13
  $B695  E9 86 8F 02                CALL_abs_imm1          $8F86 (set_officer_cell) {native}, $02
  $B699  39                         PUSH_quick   ; inline operand = 9
  $B69A  3D                         PUSH_quick   ; inline operand = 13
  $B69B  3A                         PUSH_quick   ; inline operand = 10
  $B69C  3C                         PUSH_quick   ; inline operand = 12
  $B69D  E9 EE B4 08                CALL_abs_imm1          $B4EE (apply_withdraw) {bytecode}, $08
  $B6A1  8E 15 BF                   PUSH_imm2              $BF15 (msg_thechallengehas_beendeclined)
  $B6A4  E9 73 8F 02                CALL_abs_imm1          $8F73 (msg_and_wait) {native}, $02
  $B6A8  CF                         RETURN
 >$B6A9  8E 36 BF                   PUSH_imm2              $BF36 (msg_thechallengehas_beenaccepted)
  $B6AC  E9 73 8F 02                CALL_abs_imm1          $8F73 (msg_and_wait) {native}, $02
 >$B6B0  39                         PUSH_quick   ; inline operand = 9
  $B6B1  3A                         PUSH_quick   ; inline operand = 10
  $B6B2  E9 95 B4 04                CALL_abs_imm1          $B495 (apply_melee_result) {bytecode}, $04
  $B6B6  39                         PUSH_quick   ; inline operand = 9
  $B6B7  3D                         PUSH_quick   ; inline operand = 13
  $B6B8  3A                         PUSH_quick   ; inline operand = 10
  $B6B9  3C                         PUSH_quick   ; inline operand = 12
  $B6BA  E9 D6 B3 08                CALL_abs_imm1          $B3D6 (resolve_melee_rounds) {bytecode}, $08
  $B6BE  AC 53 93                   CALL_abs               $9353 (draw_battle_status) {native}
  $B6C1  CF                         RETURN

; ============================================================
; sub $B6C2   (frame_off=-8, body @ $B6C7)
; ============================================================
  $B6C7  40                         LOADL_qimm   ; inline operand = 0
  $B6C8  29                         STORE_quick   ; inline operand = 9
  $B6C9  40                         LOADL_qimm   ; inline operand = 0
  $B6CA  2A                         STORE_quick   ; inline operand = 10
 >$B6CB  40                         LOADL_qimm   ; inline operand = 0
  $B6CC  2B                         STORE_quick   ; inline operand = 11
 >$B6CD  3A                         PUSH_quick   ; inline operand = 10
  $B6CE  3B                         PUSH_quick   ; inline operand = 11
  $B6CF  E9 14 97 04                CALL_abs_imm1          $9714 (cell_reachable) {native}, $04
  $B6D3  D8 F2 B6                   JUMPF_abs              $B6F2
  $B6D6  3A                         PUSH_quick   ; inline operand = 10
  $B6D7  3B                         PUSH_quick   ; inline operand = 11
  $B6D8  E9 29 89 04                CALL_abs_imm1          $8929 (enemy_unit_at) {native}, $04
  $B6DC  28                         STORE_quick   ; inline operand = 8
  $B6DD  D8 F2 B6                   JUMPF_abs              $B6F2
  $B6E0  08                         LOADL_quick   ; inline operand = 8
  $B6E1  B0                         DEREF
  $B6E2  B3                         PUSHL
  $B6E3  8E F4 AA                   PUSH_imm2              $AAF4
  $B6E6  8E F0 00                   PUSH_imm2              $00F0
  $B6E9  62                         PUSH_qimm   ; inline operand = 2
  $B6EA  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $B6EE  CD                         SWAP
  $B6EF  09                         LOADL_quick   ; inline operand = 9
  $B6F0  BB                         ADD
  $B6F1  29                         STORE_quick   ; inline operand = 9
 >$B6F2  0B                         LOADL_quick   ; inline operand = 11
  $B6F3  D0                         INC
  $B6F4  2B                         STORE_quick   ; inline operand = 11
  $B6F5  0B                         LOADL_quick   ; inline operand = 11
  $B6F6  5E                         LOADR_qimm   ; inline operand = 14
  $B6F7  C6                         UCMPLT
  $B6F8  D7 CD B6                   JUMPT_abs              $B6CD
  $B6FB  0A                         LOADL_quick   ; inline operand = 10
  $B6FC  D0                         INC
  $B6FD  2A                         STORE_quick   ; inline operand = 10
  $B6FE  0A                         LOADL_quick   ; inline operand = 10
  $B6FF  5C                         LOADR_qimm   ; inline operand = 12
  $B700  C6                         UCMPLT
  $B701  D7 CB B6                   JUMPT_abs              $B6CB
  $B704  09                         LOADL_quick   ; inline operand = 9
  $B705  CF                         RETURN

; ============================================================
; sub $B706   (frame_off=+0, body @ $B70B)
; ============================================================
  $B70B  8E 80 00                   PUSH_imm2              $0080
  $B70E  A4 28 7F                   LOADL_abs              $7F28 (cur_cell_y)
  $B711  5E                         LOADR_qimm   ; inline operand = 14
  $B712  B5                         MULT
  $B713  A6 26 7F                   LOADR_abs              $7F26 (cur_cell_x)
  $B716  BB                         ADD
  $B717  8C EC 7B                   LOADR_imm2             $7BEC (cell_flags)
  $B71A  BB                         ADD
  $B71B  B4                         POPR
  $B71C  B3                         PUSHL
  $B71D  D3                         BYTE_DEREF
  $B71E  DB                         OR
  $B71F  D4                         BYTE_POPSTORE
  $B720  CF                         RETURN

; ============================================================
; sub $B721   (frame_off=-16, body @ $B726)
; ============================================================
  $B726  8A EC 7B                   LOADL_imm2             $7BEC (cell_flags)
  $B729  24                         STORE_quick   ; inline operand = 4
  $B72A  40                         LOADL_qimm   ; inline operand = 0
  $B72B  2B                         STORE_quick   ; inline operand = 11
  $B72C  D6 3F B7                   JUMP_abs               $B73F
 >$B72F  8D 7F                      BYTE_PUSH_imm1         +127
  $B731  04                         LOADL_quick   ; inline operand = 4
  $B732  B4                         POPR
  $B733  B3                         PUSHL
  $B734  D3                         BYTE_DEREF
  $B735  DA                         AND
  $B736  D4                         BYTE_POPSTORE
  $B737  0B                         LOADL_quick   ; inline operand = 11
  $B738  D0                         INC
  $B739  2B                         STORE_quick   ; inline operand = 11
  $B73A  D1                         DEC
  $B73B  04                         LOADL_quick   ; inline operand = 4
  $B73C  D0                         INC
  $B73D  24                         STORE_quick   ; inline operand = 4
  $B73E  D1                         DEC
 >$B73F  0B                         LOADL_quick   ; inline operand = 11
  $B740  8C A8 00                   LOADR_imm2             $00A8
  $B743  C6                         UCMPLT
  $B744  D7 2F B7                   JUMPT_abs              $B72F
  $B747  41                         LOADL_qimm   ; inline operand = 1
  $B748  27                         STORE_quick   ; inline operand = 7
 >$B749  37                         PUSH_quick   ; inline operand = 7
  $B74A  0C                         LOADL_quick   ; inline operand = 12
  $B74B  76                         ADD_qimm   ; inline operand = 6
  $B74C  D3                         BYTE_DEREF
  $B74D  B3                         PUSHL
  $B74E  0C                         LOADL_quick   ; inline operand = 12
  $B74F  75                         ADD_qimm   ; inline operand = 5
  $B750  D3                         BYTE_DEREF
  $B751  B3                         PUSHL
  $B752  E9 D8 9B 06                CALL_abs_imm1          $9BD8 (move_cursor_dir) {native}, $06
  $B756  8C FF 00                   LOADR_imm2             $00FF
  $B759  C0                         CMPEQ
  $B75A  D7 BA B7                   JUMPT_abs              $B7BA
  $B75D  AC 06 B7                   CALL_abs               $B706 (mark_cell) {bytecode}
  $B760  A0 0D 00                   BYTE_LOADL_far         $000D
  $B763  8B 50                      BYTE_LOADR_imm1        +80
  $B765  C6                         UCMPLT
  $B766  D7 BA B7                   JUMPT_abs              $B7BA
  $B769  A4 26 7F                   LOADL_abs              $7F26 (cur_cell_x)
  $B76C  2B                         STORE_quick   ; inline operand = 11
  $B76D  A4 28 7F                   LOADL_abs              $7F28 (cur_cell_y)
  $B770  2A                         STORE_quick   ; inline operand = 10
  $B771  41                         LOADL_qimm   ; inline operand = 1
  $B772  26                         STORE_quick   ; inline operand = 6
 >$B773  36                         PUSH_quick   ; inline operand = 6
  $B774  3A                         PUSH_quick   ; inline operand = 10
  $B775  3B                         PUSH_quick   ; inline operand = 11
  $B776  E9 D8 9B 06                CALL_abs_imm1          $9BD8 (move_cursor_dir) {native}, $06
  $B77A  8C FF 00                   LOADR_imm2             $00FF
  $B77D  C0                         CMPEQ
  $B77E  D7 B1 B7                   JUMPT_abs              $B7B1
  $B781  AC 06 B7                   CALL_abs               $B706 (mark_cell) {bytecode}
  $B784  A0 0D 00                   BYTE_LOADL_far         $000D
  $B787  8B 5A                      BYTE_LOADR_imm1        +90
  $B789  C6                         UCMPLT
  $B78A  D7 B1 B7                   JUMPT_abs              $B7B1
  $B78D  A4 26 7F                   LOADL_abs              $7F26 (cur_cell_x)
  $B790  29                         STORE_quick   ; inline operand = 9
  $B791  A4 28 7F                   LOADL_abs              $7F28 (cur_cell_y)
  $B794  28                         STORE_quick   ; inline operand = 8
  $B795  41                         LOADL_qimm   ; inline operand = 1
  $B796  25                         STORE_quick   ; inline operand = 5
 >$B797  35                         PUSH_quick   ; inline operand = 5
  $B798  38                         PUSH_quick   ; inline operand = 8
  $B799  39                         PUSH_quick   ; inline operand = 9
  $B79A  E9 D8 9B 06                CALL_abs_imm1          $9BD8 (move_cursor_dir) {native}, $06
  $B79E  8C FF 00                   LOADR_imm2             $00FF
  $B7A1  C0                         CMPEQ
  $B7A2  D7 A8 B7                   JUMPT_abs              $B7A8
  $B7A5  AC 06 B7                   CALL_abs               $B706 (mark_cell) {bytecode}
 >$B7A8  05                         LOADL_quick   ; inline operand = 5
  $B7A9  D0                         INC
  $B7AA  25                         STORE_quick   ; inline operand = 5
  $B7AB  05                         LOADL_quick   ; inline operand = 5
  $B7AC  56                         LOADR_qimm   ; inline operand = 6
  $B7AD  C7                         UCMPLE
  $B7AE  D7 97 B7                   JUMPT_abs              $B797
 >$B7B1  06                         LOADL_quick   ; inline operand = 6
  $B7B2  D0                         INC
  $B7B3  26                         STORE_quick   ; inline operand = 6
  $B7B4  06                         LOADL_quick   ; inline operand = 6
  $B7B5  56                         LOADR_qimm   ; inline operand = 6
  $B7B6  C7                         UCMPLE
  $B7B7  D7 73 B7                   JUMPT_abs              $B773
 >$B7BA  07                         LOADL_quick   ; inline operand = 7
  $B7BB  D0                         INC
  $B7BC  27                         STORE_quick   ; inline operand = 7
  $B7BD  07                         LOADL_quick   ; inline operand = 7
  $B7BE  56                         LOADR_qimm   ; inline operand = 6
  $B7BF  C7                         UCMPLE
  $B7C0  D7 49 B7                   JUMPT_abs              $B749
  $B7C3  CF                         RETURN

; ============================================================
; sub $B7C4   (frame_off=-19, body @ $B7C9)
; ============================================================
  $B7C9  0C                         LOADL_quick   ; inline operand = 12
  $B7CA  B0                         DEREF
  $B7CB  29                         STORE_quick   ; inline operand = 9
  $B7CC  8D 14                      BYTE_PUSH_imm1         +20
  $B7CE  09                         LOADL_quick   ; inline operand = 9
  $B7CF  75                         ADD_qimm   ; inline operand = 5
  $B7D0  B4                         POPR
  $B7D1  B3                         PUSHL
  $B7D2  D3                         BYTE_DEREF
  $B7D3  BC                         SUB
  $B7D4  D4                         BYTE_POPSTORE
  $B7D5  65                         PUSH_qimm   ; inline operand = 5
  $B7D6  62                         PUSH_qimm   ; inline operand = 2
  $B7D7  39                         PUSH_quick   ; inline operand = 9
  $B7D8  8E FF AB                   PUSH_imm2              $ABFF
  $B7DB  8E F0 00                   PUSH_imm2              $00F0
  $B7DE  62                         PUSH_qimm   ; inline operand = 2
  $B7DF  E9 18 C1 0C                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0C
  $B7E3  61                         PUSH_qimm   ; inline operand = 1
  $B7E4  A4 66 7A                   LOADL_abs              $7A66 (player_side)
  $B7E7  51                         LOADR_qimm   ; inline operand = 1
  $B7E8  DC                         XOR
  $B7E9  B3                         PUSHL
  $B7EA  8E 4A AC                   PUSH_imm2              $AC4A
  $B7ED  8E F0 00                   PUSH_imm2              $00F0
  $B7F0  62                         PUSH_qimm   ; inline operand = 2
  $B7F1  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
  $B7F5  8A 47 79                   LOADL_imm2             $7947 (officer_list_buf)
  $B7F8  D6 90 B9                   JUMP_abs               $B990
 >$B7FB  0A                         LOADL_quick   ; inline operand = 10
  $B7FC  B0                         DEREF
  $B7FD  28                         STORE_quick   ; inline operand = 8
  $B7FE  38                         PUSH_quick   ; inline operand = 8
  $B7FF  8E D6 AC                   PUSH_imm2              $ACD6
  $B802  8E F0 00                   PUSH_imm2              $00F0
  $B805  62                         PUSH_qimm   ; inline operand = 2
  $B806  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $B80A  2B                         STORE_quick   ; inline operand = 11
  $B80B  0B                         LOADL_quick   ; inline operand = 11
  $B80C  75                         ADD_qimm   ; inline operand = 5
  $B80D  D3                         BYTE_DEREF
  $B80E  26                         STORE_quick   ; inline operand = 6
  $B80F  0B                         LOADL_quick   ; inline operand = 11
  $B810  76                         ADD_qimm   ; inline operand = 6
  $B811  D3                         BYTE_DEREF
  $B812  25                         STORE_quick   ; inline operand = 5
  $B813  35                         PUSH_quick   ; inline operand = 5
  $B814  36                         PUSH_quick   ; inline operand = 6
  $B815  E9 14 97 04                CALL_abs_imm1          $9714 (cell_reachable) {native}, $04
  $B819  D8 8E B9                   JUMPF_abs              $B98E
  $B81C  62                         PUSH_qimm   ; inline operand = 2
  $B81D  39                         PUSH_quick   ; inline operand = 9
  $B81E  E9 16 8A 04                CALL_abs_imm1          $8A16 (officer_stat) {native}, $04
  $B822  A2 F1 FF                   BYTE_STORE_far         $FFF1
  $B825  62                         PUSH_qimm   ; inline operand = 2
  $B826  38                         PUSH_quick   ; inline operand = 8
  $B827  E9 16 8A 04                CALL_abs_imm1          $8A16 (officer_stat) {native}, $04
  $B82B  A2 F0 FF                   BYTE_STORE_far         $FFF0
  $B82E  8D 64                      BYTE_PUSH_imm1         +100
  $B830  8D 5A                      BYTE_PUSH_imm1         +90
  $B832  A0 F0 FF                   BYTE_LOADL_far         $FFF0
  $B835  B3                         PUSHL
  $B836  A0 F1 FF                   BYTE_LOADL_far         $FFF1
  $B839  B4                         POPR
  $B83A  C8                         UCMPGT
  $B83B  D8 4A B8                   JUMPF_abs              $B84A
  $B83E  A0 F0 FF                   BYTE_LOADL_far         $FFF0
  $B841  B3                         PUSHL
  $B842  A0 F1 FF                   BYTE_LOADL_far         $FFF1
  $B845  B4                         POPR
  $B846  BC                         SUB
  $B847  D6 4B B8                   JUMP_abs               $B84B
 >$B84A  40                         LOADL_qimm   ; inline operand = 0
 >$B84B  B3                         PUSHL
  $B84C  E9 3F E1 06                CALL_abs_imm1          $E13F (muldiv) {bytecode}, $06
  $B850  27                         STORE_quick   ; inline operand = 7
  $B851  60                         PUSH_qimm   ; inline operand = 0
  $B852  35                         PUSH_quick   ; inline operand = 5
  $B853  36                         PUSH_quick   ; inline operand = 6
  $B854  E9 03 B0 06                CALL_abs_imm1          $B003 (draw_unit_sprite) {bytecode}, $06
  $B858  66                         PUSH_qimm   ; inline operand = 6
  $B859  E9 4C D6 02                CALL_abs_imm1          $D64C (wait_frames_x9) {bytecode}, $02
  $B85D  3B                         PUSH_quick   ; inline operand = 11
  $B85E  E9 A3 95 02                CALL_abs_imm1          $95A3 (officer_health) {native}, $02
  $B862  D7 75 B8                   JUMPT_abs              $B875
  $B865  66                         PUSH_qimm   ; inline operand = 6
  $B866  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $B86A  17                         LOADR_quick   ; inline operand = 7
  $B86B  BB                         ADD
  $B86C  75                         ADD_qimm   ; inline operand = 5
  $B86D  B3                         PUSHL
  $B86E  E9 97 DC 02                CALL_abs_imm1          $DC97 (roll_percent) {bytecode}, $02
  $B872  D8 62 B9                   JUMPF_abs              $B962
 >$B875  62                         PUSH_qimm   ; inline operand = 2
  $B876  3C                         PUSH_quick   ; inline operand = 12
  $B877  E9 CD 86 04                CALL_abs_imm1          $86CD (stat_tier) {native}, $04
  $B87B  B3                         PUSHL
  $B87C  35                         PUSH_quick   ; inline operand = 5
  $B87D  36                         PUSH_quick   ; inline operand = 6
  $B87E  35                         PUSH_quick   ; inline operand = 5
  $B87F  36                         PUSH_quick   ; inline operand = 6
  $B880  E9 A5 8F 0A                CALL_abs_imm1          $8FA5 (animate_clash) {native}, $0A
  $B884  89 1E                      BYTE_LOADL_imm1        +30
  $B886  CD                         SWAP
  $B887  A0 F1 FF                   BYTE_LOADL_far         $FFF1
  $B88A  BB                         ADD
  $B88B  A2 F1 FF                   BYTE_STORE_far         $FFF1
  $B88E  A0 F0 FF                   BYTE_LOADL_far         $FFF0
  $B891  B3                         PUSHL
  $B892  A0 F1 FF                   BYTE_LOADL_far         $FFF1
  $B895  B3                         PUSHL
  $B896  6B                         PUSH_qimm   ; inline operand = 11
  $B897  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $B89B  B4                         POPR
  $B89C  BB                         ADD
  $B89D  B4                         POPR
  $B89E  BB                         ADD
  $B89F  8F 1E                      BYTE_ADD_imm1          +30
  $B8A1  B3                         PUSHL
  $B8A2  8D 28                      BYTE_PUSH_imm1         +40
  $B8A4  A0 F1 FF                   BYTE_LOADL_far         $FFF1
  $B8A7  B3                         PUSHL
  $B8A8  E9 3F E1 06                CALL_abs_imm1          $E13F (muldiv) {bytecode}, $06
  $B8AC  A2 EF FF                   BYTE_STORE_far         $FFEF
  $B8AF  A0 EF FF                   BYTE_LOADL_far         $FFEF
  $B8B2  B3                         PUSHL
  $B8B3  08                         LOADL_quick   ; inline operand = 8
  $B8B4  75                         ADD_qimm   ; inline operand = 5
  $B8B5  B3                         PUSHL
  $B8B6  E9 42 E2 04                CALL_abs_imm1          $E242 (sub_byte_saturating) {bytecode}, $04
  $B8BA  8D 37                      BYTE_PUSH_imm1         +55
  $B8BC  35                         PUSH_quick   ; inline operand = 5
  $B8BD  36                         PUSH_quick   ; inline operand = 6
  $B8BE  E9 88 89 04                CALL_abs_imm1          $8988 (terrain_move_cost) {native}, $04
  $B8C2  B3                         PUSHL
  $B8C3  89 23                      BYTE_LOADL_imm1        +35
  $B8C5  B4                         POPR
  $B8C6  BC                         SUB
  $B8C7  B3                         PUSHL
  $B8C8  8D 1E                      BYTE_PUSH_imm1         +30
  $B8CA  A0 F1 FF                   BYTE_LOADL_far         $FFF1
  $B8CD  B3                         PUSHL
  $B8CE  09                         LOADL_quick   ; inline operand = 9
  $B8CF  75                         ADD_qimm   ; inline operand = 5
  $B8D0  D3                         BYTE_DEREF
  $B8D1  B3                         PUSHL
  $B8D2  E9 3F E1 06                CALL_abs_imm1          $E13F (muldiv) {bytecode}, $06
  $B8D6  B3                         PUSHL
  $B8D7  E9 3F E1 06                CALL_abs_imm1          $E13F (muldiv) {bytecode}, $06
  $B8DB  85 ED                      STORE_near             $ED
  $B8DD  8D 15                      BYTE_PUSH_imm1         +21
  $B8DF  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $B8E3  8F 78                      BYTE_ADD_imm1          +120
  $B8E5  B3                         PUSHL
  $B8E6  A0 F0 FF                   BYTE_LOADL_far         $FFF0
  $B8E9  B3                         PUSHL
  $B8EA  89 6E                      BYTE_LOADL_imm1        +110
  $B8EC  B4                         POPR
  $B8ED  BC                         SUB
  $B8EE  B3                         PUSHL
  $B8EF  87 ED                      PUSH_near              $ED
  $B8F1  E9 3F E1 06                CALL_abs_imm1          $E13F (muldiv) {bytecode}, $06
  $B8F5  B3                         PUSHL
  $B8F6  8D 15                      BYTE_PUSH_imm1         +21
  $B8F8  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $B8FC  8F 78                      BYTE_ADD_imm1          +120
  $B8FE  B3                         PUSHL
  $B8FF  3B                         PUSH_quick   ; inline operand = 11
  $B900  E9 77 88 02                CALL_abs_imm1          $8877 (officer_side) {native}, $02
  $B904  B3                         PUSHL
  $B905  E9 4F DD 02                CALL_abs_imm1          $DD4F (list77df_elem) {bytecode}, $02
  $B909  D0                         INC
  $B90A  D3                         BYTE_DEREF
  $B90B  B3                         PUSHL
  $B90C  89 7D                      BYTE_LOADL_imm1        +125
  $B90E  B4                         POPR
  $B90F  BC                         SUB
  $B910  B3                         PUSHL
  $B911  87 ED                      PUSH_near              $ED
  $B913  E9 3F E1 06                CALL_abs_imm1          $E13F (muldiv) {bytecode}, $06
  $B917  53                         LOADR_qimm   ; inline operand = 3
  $B918  B8                         UDIV
  $B919  B4                         POPR
  $B91A  BB                         ADD
  $B91B  A2 EF FF                   BYTE_STORE_far         $FFEF
  $B91E  A0 EF FF                   BYTE_LOADL_far         $FFEF
  $B921  B3                         PUSHL
  $B922  08                         LOADL_quick   ; inline operand = 8
  $B923  8F 10                      BYTE_ADD_imm1          +16
  $B925  B3                         PUSHL
  $B926  E9 42 E2 04                CALL_abs_imm1          $E242 (sub_byte_saturating) {bytecode}, $04
  $B92A  60                         PUSH_qimm   ; inline operand = 0
  $B92B  3B                         PUSH_quick   ; inline operand = 11
  $B92C  E9 07 92 04                CALL_abs_imm1          $9207 (draw_unit) {native}, $04
  $B930  AA 66 7A                   PUSH_abs               $7A66 (player_side)
  $B933  E9 29 80 02                CALL_abs_imm1          $8029 (is_side_player) {native}, $02
  $B937  D8 4A B9                   JUMPF_abs              $B94A
  $B93A  AC 60 90                   CALL_abs               $9060 (draw_message_row) {native}
  $B93D  38                         PUSH_quick   ; inline operand = 8
  $B93E  62                         PUSH_qimm   ; inline operand = 2
  $B93F  E9 23 8F 04                CALL_abs_imm1          $8F23 (draw_char_at) {native}, $04
  $B943  8E 57 BF                   PUSH_imm2              $BF57 (msg_has_beendazzled_w)
  $B946  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
 >$B94A  6F                         PUSH_qimm   ; inline operand = 15
  $B94B  A0 F0 FF                   BYTE_LOADL_far         $FFF0
  $B94E  B3                         PUSHL
  $B94F  89 64                      BYTE_LOADL_imm1        +100
  $B951  B4                         POPR
  $B952  BC                         SUB
  $B953  8B 19                      BYTE_LOADR_imm1        +25
  $B955  B8                         UDIV
  $B956  D0                         INC
  $B957  B3                         PUSHL
  $B958  0B                         LOADL_quick   ; inline operand = 11
  $B959  74                         ADD_qimm   ; inline operand = 4
  $B95A  B3                         PUSHL
  $B95B  E9 29 E2 06                CALL_abs_imm1          $E229 (add_byte_clamped) {bytecode}, $06
  $B95F  D6 8E B9                   JUMP_abs               $B98E
 >$B962  61                         PUSH_qimm   ; inline operand = 1
  $B963  35                         PUSH_quick   ; inline operand = 5
  $B964  36                         PUSH_quick   ; inline operand = 6
  $B965  E9 03 B0 06                CALL_abs_imm1          $B003 (draw_unit_sprite) {bytecode}, $06
  $B969  66                         PUSH_qimm   ; inline operand = 6
  $B96A  E9 4C D6 02                CALL_abs_imm1          $D64C (wait_frames_x9) {bytecode}, $02
  $B96E  60                         PUSH_qimm   ; inline operand = 0
  $B96F  3B                         PUSH_quick   ; inline operand = 11
  $B970  E9 07 92 04                CALL_abs_imm1          $9207 (draw_unit) {native}, $04
  $B974  AA 66 7A                   PUSH_abs               $7A66 (player_side)
  $B977  E9 29 80 02                CALL_abs_imm1          $8029 (is_side_player) {native}, $02
  $B97B  D8 8E B9                   JUMPF_abs              $B98E
  $B97E  AC 60 90                   CALL_abs               $9060 (draw_message_row) {native}
  $B981  38                         PUSH_quick   ; inline operand = 8
  $B982  62                         PUSH_qimm   ; inline operand = 2
  $B983  E9 23 8F 04                CALL_abs_imm1          $8F23 (draw_char_at) {native}, $04
  $B987  8E 6D BF                   PUSH_imm2              $BF6D (msg_managed_toseethroughtheillusion_w)
  $B98A  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
 >$B98E  0A                         LOADL_quick   ; inline operand = 10
  $B98F  72                         ADD_qimm   ; inline operand = 2
 >$B990  2A                         STORE_quick   ; inline operand = 10
  $B991  0A                         LOADL_quick   ; inline operand = 10
  $B992  B0                         DEREF
  $B993  D7 FB B7                   JUMPT_abs              $B7FB
  $B996  60                         PUSH_qimm   ; inline operand = 0
  $B997  3C                         PUSH_quick   ; inline operand = 12
  $B998  E9 07 92 04                CALL_abs_imm1          $9207 (draw_unit) {native}, $04
  $B99C  AC 53 93                   CALL_abs               $9353 (draw_battle_status) {native}
  $B99F  CF                         RETURN

; ============================================================
; sub $B9A0   (frame_off=-13, body @ $B9A5)
; ============================================================
  $B9A5  0C                         LOADL_quick   ; inline operand = 12
  $B9A6  B0                         DEREF
  $B9A7  2B                         STORE_quick   ; inline operand = 11
  $B9A8  0B                         LOADL_quick   ; inline operand = 11
  $B9A9  78                         ADD_qimm   ; inline operand = 8
  $B9AA  27                         STORE_quick   ; inline operand = 7
  $B9AB  61                         PUSH_qimm   ; inline operand = 1
  $B9AC  61                         PUSH_qimm   ; inline operand = 1
  $B9AD  3B                         PUSH_quick   ; inline operand = 11
  $B9AE  8E FF AB                   PUSH_imm2              $ABFF
  $B9B1  8E F0 00                   PUSH_imm2              $00F0
  $B9B4  62                         PUSH_qimm   ; inline operand = 2
  $B9B5  E9 18 C1 0C                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0C
  $B9B9  0B                         LOADL_quick   ; inline operand = 11
  $B9BA  75                         ADD_qimm   ; inline operand = 5
  $B9BB  B3                         PUSHL
  $B9BC  D3                         BYTE_DEREF
  $B9BD  D1                         DEC
  $B9BE  D4                         BYTE_POPSTORE
  $B9BF  0C                         LOADL_quick   ; inline operand = 12
  $B9C0  73                         ADD_qimm   ; inline operand = 3
  $B9C1  B3                         PUSHL
  $B9C2  D3                         BYTE_DEREF
  $B9C3  D1                         DEC
  $B9C4  D4                         BYTE_POPSTORE
  $B9C5  61                         PUSH_qimm   ; inline operand = 1
  $B9C6  3C                         PUSH_quick   ; inline operand = 12
  $B9C7  E9 CD 86 04                CALL_abs_imm1          $86CD (stat_tier) {native}, $04
  $B9CB  B3                         PUSHL
  $B9CC  AA 28 7F                   PUSH_abs               $7F28 (cur_cell_y)
  $B9CF  AA 26 7F                   PUSH_abs               $7F26 (cur_cell_x)
  $B9D2  AA 28 7F                   PUSH_abs               $7F28 (cur_cell_y)
  $B9D5  AA 26 7F                   PUSH_abs               $7F26 (cur_cell_x)
  $B9D8  E9 A5 8F 0A                CALL_abs_imm1          $8FA5 (animate_clash) {native}, $0A
  $B9DC  AA 28 7F                   PUSH_abs               $7F28 (cur_cell_y)
  $B9DF  AA 26 7F                   PUSH_abs               $7F26 (cur_cell_x)
  $B9E2  E9 B7 88 04                CALL_abs_imm1          $88B7 (unit_at_cell) {native}, $04
  $B9E6  29                         STORE_quick   ; inline operand = 9
  $B9E7  D8 B7 BA                   JUMPF_abs              $BAB7
  $B9EA  8D 28                      BYTE_PUSH_imm1         +40
  $B9EC  09                         LOADL_quick   ; inline operand = 9
  $B9ED  76                         ADD_qimm   ; inline operand = 6
  $B9EE  D3                         BYTE_DEREF
  $B9EF  B3                         PUSHL
  $B9F0  09                         LOADL_quick   ; inline operand = 9
  $B9F1  75                         ADD_qimm   ; inline operand = 5
  $B9F2  D3                         BYTE_DEREF
  $B9F3  B3                         PUSHL
  $B9F4  E9 88 89 04                CALL_abs_imm1          $8988 (terrain_move_cost) {native}, $04
  $B9F8  B3                         PUSHL
  $B9F9  89 1E                      BYTE_LOADL_imm1        +30
  $B9FB  B4                         POPR
  $B9FC  BC                         SUB
  $B9FD  B3                         PUSHL
  $B9FE  AA 66 7A                   PUSH_abs               $7A66 (player_side)
  $BA01  E9 4F DD 02                CALL_abs_imm1          $DD4F (list77df_elem) {bytecode}, $02
  $BA05  B3                         PUSHL
  $BA06  0C                         LOADL_quick   ; inline operand = 12
  $BA07  B0                         DEREF
  $BA08  B3                         PUSHL
  $BA09  E9 83 87 04                CALL_abs_imm1          $8783 (calc_attack_strength) {native}, $04
  $BA0D  B3                         PUSHL
  $BA0E  E9 3F E1 06                CALL_abs_imm1          $E13F (muldiv) {bytecode}, $06
  $BA12  85 F3                      STORE_near             $F3
  $BA14  A4 66 7A                   LOADL_abs              $7A66 (player_side)
  $BA17  51                         LOADR_qimm   ; inline operand = 1
  $BA18  DC                         XOR
  $BA19  B3                         PUSHL
  $BA1A  E9 4F DD 02                CALL_abs_imm1          $DD4F (list77df_elem) {bytecode}, $02
  $BA1E  28                         STORE_quick   ; inline operand = 8
  $BA1F  8D 15                      BYTE_PUSH_imm1         +21
  $BA21  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $BA25  8F 50                      BYTE_ADD_imm1          +80
  $BA27  B3                         PUSHL
  $BA28  08                         LOADL_quick   ; inline operand = 8
  $BA29  D0                         INC
  $BA2A  D3                         BYTE_DEREF
  $BA2B  B3                         PUSHL
  $BA2C  89 7D                      BYTE_LOADL_imm1        +125
  $BA2E  B4                         POPR
  $BA2F  BC                         SUB
  $BA30  B3                         PUSHL
  $BA31  87 F3                      PUSH_near              $F3
  $BA33  E9 3F E1 06                CALL_abs_imm1          $E13F (muldiv) {bytecode}, $06
  $BA37  B3                         PUSHL
  $BA38  8D 15                      BYTE_PUSH_imm1         +21
  $BA3A  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $BA3E  8F 50                      BYTE_ADD_imm1          +80
  $BA40  B3                         PUSHL
  $BA41  08                         LOADL_quick   ; inline operand = 8
  $BA42  72                         ADD_qimm   ; inline operand = 2
  $BA43  D3                         BYTE_DEREF
  $BA44  B3                         PUSHL
  $BA45  89 6E                      BYTE_LOADL_imm1        +110
  $BA47  B4                         POPR
  $BA48  BC                         SUB
  $BA49  B3                         PUSHL
  $BA4A  87 F3                      PUSH_near              $F3
  $BA4C  E9 3F E1 06                CALL_abs_imm1          $E13F (muldiv) {bytecode}, $06
  $BA50  B4                         POPR
  $BA51  BB                         ADD
  $BA52  8B 17                      BYTE_LOADR_imm1        +23
  $BA54  B8                         UDIV
  $BA55  A2 F5 FF                   BYTE_STORE_far         $FFF5
  $BA58  A0 F5 FF                   BYTE_LOADL_far         $FFF5
  $BA5B  B3                         PUSHL
  $BA5C  09                         LOADL_quick   ; inline operand = 9
  $BA5D  B0                         DEREF
  $BA5E  2A                         STORE_quick   ; inline operand = 10
  $BA5F  B3                         PUSHL
  $BA60  8E 06 AB                   PUSH_imm2              $AB06
  $BA63  8E F0 00                   PUSH_imm2              $00F0
  $BA66  62                         PUSH_qimm   ; inline operand = 2
  $BA67  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
  $BA6B  07                         LOADL_quick   ; inline operand = 7
  $BA6C  D3                         BYTE_DEREF
  $BA6D  8B 55                      BYTE_LOADR_imm1        +85
  $BA6F  C9                         UCMPGE
  $BA70  D8 B1 BA                   JUMPF_abs              $BAB1
  $BA73  07                         LOADL_quick   ; inline operand = 7
  $BA74  D3                         BYTE_DEREF
  $BA75  8F BA                      BYTE_ADD_imm1          -70
  $BA77  B3                         PUSHL
  $BA78  E9 97 DC 02                CALL_abs_imm1          $DC97 (roll_percent) {bytecode}, $02
  $BA7C  D8 B1 BA                   JUMPF_abs              $BAB1
  $BA7F  62                         PUSH_qimm   ; inline operand = 2
  $BA80  AA 28 7F                   PUSH_abs               $7F28 (cur_cell_y)
  $BA83  AA 26 7F                   PUSH_abs               $7F26 (cur_cell_x)
  $BA86  E9 03 B0 06                CALL_abs_imm1          $B003 (draw_unit_sprite) {bytecode}, $06
  $BA8A  66                         PUSH_qimm   ; inline operand = 6
  $BA8B  E9 4C D6 02                CALL_abs_imm1          $D64C (wait_frames_x9) {bytecode}, $02
  $BA8F  0B                         LOADL_quick   ; inline operand = 11
  $BA90  75                         ADD_qimm   ; inline operand = 5
  $BA91  D3                         BYTE_DEREF
  $BA92  5A                         LOADR_qimm   ; inline operand = 10
  $BA93  B8                         UDIV
  $BA94  75                         ADD_qimm   ; inline operand = 5
  $BA95  B3                         PUSHL
  $BA96  63                         PUSH_qimm   ; inline operand = 3
  $BA97  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $BA9B  D0                         INC
  $BA9C  B4                         POPR
  $BA9D  B5                         MULT
  $BA9E  B3                         PUSHL
  $BA9F  0A                         LOADL_quick   ; inline operand = 10
  $BAA0  75                         ADD_qimm   ; inline operand = 5
  $BAA1  B3                         PUSHL
  $BAA2  E9 42 E2 04                CALL_abs_imm1          $E242 (sub_byte_saturating) {bytecode}, $04
  $BAA6  61                         PUSH_qimm   ; inline operand = 1
  $BAA7  39                         PUSH_quick   ; inline operand = 9
  $BAA8  E9 07 92 04                CALL_abs_imm1          $9207 (draw_unit) {native}, $04
  $BAAC  66                         PUSH_qimm   ; inline operand = 6
  $BAAD  E9 4C D6 02                CALL_abs_imm1          $D64C (wait_frames_x9) {bytecode}, $02
 >$BAB1  60                         PUSH_qimm   ; inline operand = 0
  $BAB2  39                         PUSH_quick   ; inline operand = 9
  $BAB3  E9 07 92 04                CALL_abs_imm1          $9207 (draw_unit) {native}, $04
 >$BAB7  60                         PUSH_qimm   ; inline operand = 0
  $BAB8  3C                         PUSH_quick   ; inline operand = 12
  $BAB9  E9 07 92 04                CALL_abs_imm1          $9207 (draw_unit) {native}, $04
  $BABD  AC 53 93                   CALL_abs               $9353 (draw_battle_status) {native}
  $BAC0  CF                         RETURN

; ============================================================
; sub $BAC1   (frame_off=+0, body @ $BAC6)
; ============================================================
  $BAC6  3D                         PUSH_quick   ; inline operand = 13
  $BAC7  E9 D3 B2 02                CALL_abs_imm1          $B2D3 (set_moved_flag) {bytecode}, $02
  $BACB  AC 24 90                   CALL_abs               $9024 (draw_action_prompt) {native}
  $BACE  8E 96 BF                   PUSH_imm2              $BF96 (msg_c3wascapturedby)
  $BAD1  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
  $BAD5  3E                         PUSH_quick   ; inline operand = 14
  $BAD6  61                         PUSH_qimm   ; inline operand = 1
  $BAD7  E9 23 8F 04                CALL_abs_imm1          $8F23 (draw_char_at) {native}, $04
  $BADB  3C                         PUSH_quick   ; inline operand = 12
  $BADC  66                         PUSH_qimm   ; inline operand = 6
  $BADD  E9 23 8F 04                CALL_abs_imm1          $8F23 (draw_char_at) {native}, $04
  $BAE1  AC 66 8F                   CALL_abs               $8F66 (draw_prompt_2x) {native}
  $BAE4  3D                         PUSH_quick   ; inline operand = 13
  $BAE5  E9 41 93 02                CALL_abs_imm1          $9341 (erase_unit) {native}, $02
  $BAE9  CF                         RETURN

; ============================================================
; sub $BAEA   (frame_off=+0, body @ $BAEF)
; ============================================================
  $BAEF  3E                         PUSH_quick   ; inline operand = 14
  $BAF0  E9 B9 95 02                CALL_abs_imm1          $95B9 (officer_captured) {native}, $02
  $BAF4  D7 F8 BA                   JUMPT_abs              $BAF8
  $BAF7  CF                         RETURN
 >$BAF8  0F                         LOADL_quick   ; inline operand = 15
  $BAF9  8F 10                      BYTE_ADD_imm1          +16
  $BAFB  D3                         BYTE_DEREF
  $BAFC  D0                         INC
  $BAFD  B3                         PUSHL
  $BAFE  0D                         LOADL_quick   ; inline operand = 13
  $BAFF  8F 10                      BYTE_ADD_imm1          +16
  $BB01  D3                         BYTE_DEREF
  $BB02  B4                         POPR
  $BB03  B8                         UDIV
  $BB04  5A                         LOADR_qimm   ; inline operand = 10
  $BB05  B8                         UDIV
  $BB06  72                         ADD_qimm   ; inline operand = 2
  $BB07  B3                         PUSHL
  $BB08  6A                         PUSH_qimm   ; inline operand = 10
  $BB09  E9 A5 F2 04                CALL_abs_imm1          $F2A5 (min16) {native}, $04
  $BB0D  B3                         PUSHL
  $BB0E  8D 64                      BYTE_PUSH_imm1         +100
  $BB10  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $BB14  B4                         POPR
  $BB15  C9                         UCMPGE
  $BB16  D8 1A BB                   JUMPF_abs              $BB1A
  $BB19  CF                         RETURN
 >$BB1A  AC 24 90                   CALL_abs               $9024 (draw_action_prompt) {native}
  $BB1D  3F                         PUSH_quick   ; inline operand = 15
  $BB1E  61                         PUSH_qimm   ; inline operand = 1
  $BB1F  E9 23 8F 04                CALL_abs_imm1          $8F23 (draw_char_at) {native}, $04
  $BB23  8E B8 BF                   PUSH_imm2              $BFB8 (msg_s_shiphas_beendestroyed_w)
  $BB26  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
  $BB2A  3F                         PUSH_quick   ; inline operand = 15
  $BB2B  3E                         PUSH_quick   ; inline operand = 14
  $BB2C  E9 DB 85 04                CALL_abs_imm1          $85DB (capture_defeated) {native}, $04
  $BB30  CF                         RETURN

; ============================================================
; sub $BB31   (frame_off=-20, body @ $BB36)
; ============================================================
  $BB36  0D                         LOADL_quick   ; inline operand = 13
  $BB37  B0                         DEREF
  $BB38  2A                         STORE_quick   ; inline operand = 10
  $BB39  61                         PUSH_qimm   ; inline operand = 1
  $BB3A  60                         PUSH_qimm   ; inline operand = 0
  $BB3B  0C                         LOADL_quick   ; inline operand = 12
  $BB3C  B0                         DEREF
  $BB3D  2B                         STORE_quick   ; inline operand = 11
  $BB3E  B3                         PUSHL
  $BB3F  8E FF AB                   PUSH_imm2              $ABFF
  $BB42  8E F0 00                   PUSH_imm2              $00F0
  $BB45  62                         PUSH_qimm   ; inline operand = 2
  $BB46  E9 18 C1 0C                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0C
  $BB4A  62                         PUSH_qimm   ; inline operand = 2
  $BB4B  0B                         LOADL_quick   ; inline operand = 11
  $BB4C  75                         ADD_qimm   ; inline operand = 5
  $BB4D  B4                         POPR
  $BB4E  B3                         PUSHL
  $BB4F  D3                         BYTE_DEREF
  $BB50  BC                         SUB
  $BB51  D4                         BYTE_POPSTORE
  $BB52  3C                         PUSH_quick   ; inline operand = 12
  $BB53  3B                         PUSH_quick   ; inline operand = 11
  $BB54  E9 F9 87 04                CALL_abs_imm1          $87F9 (calc_defense_strength) {native}, $04
  $BB58  B3                         PUSHL
  $BB59  0B                         LOADL_quick   ; inline operand = 11
  $BB5A  75                         ADD_qimm   ; inline operand = 5
  $BB5B  D3                         BYTE_DEREF
  $BB5C  5F                         LOADR_qimm   ; inline operand = 15
  $BB5D  B8                         UDIV
  $BB5E  B3                         PUSHL
  $BB5F  63                         PUSH_qimm   ; inline operand = 3
  $BB60  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $BB64  B4                         POPR
  $BB65  BB                         ADD
  $BB66  7B                         ADD_qimm   ; inline operand = 11
  $BB67  B4                         POPR
  $BB68  B5                         MULT
  $BB69  B3                         PUSHL
  $BB6A  0D                         LOADL_quick   ; inline operand = 13
  $BB6B  76                         ADD_qimm   ; inline operand = 6
  $BB6C  D3                         BYTE_DEREF
  $BB6D  B3                         PUSHL
  $BB6E  0D                         LOADL_quick   ; inline operand = 13
  $BB6F  75                         ADD_qimm   ; inline operand = 5
  $BB70  D3                         BYTE_DEREF
  $BB71  B3                         PUSHL
  $BB72  E9 88 89 04                CALL_abs_imm1          $8988 (terrain_move_cost) {native}, $04
  $BB76  B3                         PUSHL
  $BB77  3D                         PUSH_quick   ; inline operand = 13
  $BB78  3A                         PUSH_quick   ; inline operand = 10
  $BB79  E9 F9 87 04                CALL_abs_imm1          $87F9 (calc_defense_strength) {native}, $04
  $BB7D  B4                         POPR
  $BB7E  B5                         MULT
  $BB7F  B3                         PUSHL
  $BB80  E9 A3 E1 04                CALL_abs_imm1          $E1A3 (ratio_percent) {bytecode}, $04
  $BB84  29                         STORE_quick   ; inline operand = 9
  $BB85  89 64                      BYTE_LOADL_imm1        +100
  $BB87  19                         LOADR_quick   ; inline operand = 9
  $BB88  BC                         SUB
  $BB89  28                         STORE_quick   ; inline operand = 8
  $BB8A  08                         LOADL_quick   ; inline operand = 8
  $BB8B  18                         LOADR_quick   ; inline operand = 8
  $BB8C  B5                         MULT
  $BB8D  26                         STORE_quick   ; inline operand = 6
  $BB8E  B3                         PUSHL
  $BB8F  09                         LOADL_quick   ; inline operand = 9
  $BB90  19                         LOADR_quick   ; inline operand = 9
  $BB91  B5                         MULT
  $BB92  27                         STORE_quick   ; inline operand = 7
  $BB93  B4                         POPR
  $BB94  BB                         ADD
  $BB95  25                         STORE_quick   ; inline operand = 5
  $BB96  08                         LOADL_quick   ; inline operand = 8
  $BB97  D2                         LSHIFT1
  $BB98  B3                         PUSHL
  $BB99  09                         LOADL_quick   ; inline operand = 9
  $BB9A  B4                         POPR
  $BB9B  B8                         UDIV
  $BB9C  B3                         PUSHL
  $BB9D  35                         PUSH_quick   ; inline operand = 5
  $BB9E  37                         PUSH_quick   ; inline operand = 7
  $BB9F  3B                         PUSH_quick   ; inline operand = 11
  $BBA0  E9 31 87 08                CALL_abs_imm1          $8731 (calc_attack_damage) {native}, $08
  $BBA4  B3                         PUSHL
  $BBA5  3B                         PUSH_quick   ; inline operand = 11
  $BBA6  8E 06 AB                   PUSH_imm2              $AB06
  $BBA9  8E F0 00                   PUSH_imm2              $00F0
  $BBAC  62                         PUSH_qimm   ; inline operand = 2
  $BBAD  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
  $BBB1  24                         STORE_quick   ; inline operand = 4
  $BBB2  09                         LOADL_quick   ; inline operand = 9
  $BBB3  D2                         LSHIFT1
  $BBB4  B3                         PUSHL
  $BBB5  08                         LOADL_quick   ; inline operand = 8
  $BBB6  B4                         POPR
  $BBB7  B8                         UDIV
  $BBB8  B3                         PUSHL
  $BBB9  35                         PUSH_quick   ; inline operand = 5
  $BBBA  36                         PUSH_quick   ; inline operand = 6
  $BBBB  3A                         PUSH_quick   ; inline operand = 10
  $BBBC  E9 31 87 08                CALL_abs_imm1          $8731 (calc_attack_damage) {native}, $08
  $BBC0  B3                         PUSHL
  $BBC1  3A                         PUSH_quick   ; inline operand = 10
  $BBC2  8E 06 AB                   PUSH_imm2              $AB06
  $BBC5  8E F0 00                   PUSH_imm2              $00F0
  $BBC8  62                         PUSH_qimm   ; inline operand = 2
  $BBC9  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
  $BBCD  23                         STORE_quick   ; inline operand = 3
  $BBCE  60                         PUSH_qimm   ; inline operand = 0
  $BBCF  3C                         PUSH_quick   ; inline operand = 12
  $BBD0  E9 07 92 04                CALL_abs_imm1          $9207 (draw_unit) {native}, $04
  $BBD4  60                         PUSH_qimm   ; inline operand = 0
  $BBD5  3D                         PUSH_quick   ; inline operand = 13
  $BBD6  E9 07 92 04                CALL_abs_imm1          $9207 (draw_unit) {native}, $04
  $BBDA  40                         LOADL_qimm   ; inline operand = 0
  $BBDB  22                         STORE_quick   ; inline operand = 2
  $BBDC  04                         LOADL_quick   ; inline operand = 4
  $BBDD  D8 EF BB                   JUMPF_abs              $BBEF
  $BBE0  03                         LOADL_quick   ; inline operand = 3
  $BBE1  D8 E9 BB                   JUMPF_abs              $BBE9
  $BBE4  0A                         LOADL_quick   ; inline operand = 10
  $BBE5  75                         ADD_qimm   ; inline operand = 5
  $BBE6  B3                         PUSHL
  $BBE7  41                         LOADL_qimm   ; inline operand = 1
  $BBE8  D4                         BYTE_POPSTORE
 >$BBE9  3B                         PUSH_quick   ; inline operand = 11
  $BBEA  3C                         PUSH_quick   ; inline operand = 12
  $BBEB  3A                         PUSH_quick   ; inline operand = 10
  $BBEC  D6 F6 BB                   JUMP_abs               $BBF6
 >$BBEF  03                         LOADL_quick   ; inline operand = 3
  $BBF0  D8 FC BB                   JUMPF_abs              $BBFC
  $BBF3  3A                         PUSH_quick   ; inline operand = 10
  $BBF4  3D                         PUSH_quick   ; inline operand = 13
  $BBF5  3B                         PUSH_quick   ; inline operand = 11
 >$BBF6  E9 C1 BA 06                CALL_abs_imm1          $BAC1 (announce_defeat) {bytecode}, $06
  $BBFA  41                         LOADL_qimm   ; inline operand = 1
  $BBFB  22                         STORE_quick   ; inline operand = 2
 >$BBFC  02                         LOADL_quick   ; inline operand = 2
  $BBFD  D7 08 BC                   JUMPT_abs              $BC08
  $BC00  3A                         PUSH_quick   ; inline operand = 10
  $BC01  3D                         PUSH_quick   ; inline operand = 13
  $BC02  3B                         PUSH_quick   ; inline operand = 11
  $BC03  3C                         PUSH_quick   ; inline operand = 12
  $BC04  E9 EA BA 08                CALL_abs_imm1          $BAEA (try_capture) {bytecode}, $08
 >$BC08  AC 53 93                   CALL_abs               $9353 (draw_battle_status) {native}
  $BC0B  CF                         RETURN

; ============================================================
; sub $BC0C   (frame_off=-4, body @ $BC11)
; ============================================================
  $BC11  3D                         PUSH_quick   ; inline operand = 13
  $BC12  0C                         LOADL_quick   ; inline operand = 12
  $BC13  76                         ADD_qimm   ; inline operand = 6
  $BC14  D3                         BYTE_DEREF
  $BC15  B3                         PUSHL
  $BC16  0C                         LOADL_quick   ; inline operand = 12
  $BC17  75                         ADD_qimm   ; inline operand = 5
  $BC18  D3                         BYTE_DEREF
  $BC19  B3                         PUSHL
  $BC1A  E9 D8 9B 06                CALL_abs_imm1          $9BD8 (move_cursor_dir) {native}, $06
  $BC1E  2B                         STORE_quick   ; inline operand = 11
  $BC1F  AA 28 7F                   PUSH_abs               $7F28 (cur_cell_y)
  $BC22  AA 26 7F                   PUSH_abs               $7F26 (cur_cell_x)
  $BC25  E9 2F 98 04                CALL_abs_imm1          $982F (cell_free) {native}, $04
  $BC29  D7 2E BC                   JUMPT_abs              $BC2E
  $BC2C  40                         LOADL_qimm   ; inline operand = 0
  $BC2D  CF                         RETURN
 >$BC2E  0B                         LOADL_quick   ; inline operand = 11
  $BC2F  D2                         LSHIFT1
  $BC30  8C 4E 9D                   LOADR_imm2             $9D4E
  $BC33  BB                         ADD
  $BC34  B0                         DEREF
  $BC35  2A                         STORE_quick   ; inline operand = 10
  $BC36  0B                         LOADL_quick   ; inline operand = 11
  $BC37  D9 05 00 09 00 52 BC 10 00 52 BC 11 ... SWITCH_noncontig       count=5   ; .table 5 (key,target) + default (noncontiguous); SWITCH 9=>$BC52 16=>$BC52 17=>$BC50 18=>$BC50 255=>$BC50 default=>$BC67
 >$BC50  40                         LOADL_qimm   ; inline operand = 0
  $BC51  CF                         RETURN
 >$BC52  3C                         PUSH_quick   ; inline operand = 12
  $BC53  E9 B9 95 02                CALL_abs_imm1          $95B9 (officer_captured) {native}, $02
  $BC57  D8 70 BC                   JUMPF_abs              $BC70
  $BC5A  3C                         PUSH_quick   ; inline operand = 12
  $BC5B  E9 AE 95 02                CALL_abs_imm1          $95AE (officer_charged) {native}, $02
  $BC5F  D8 67 BC                   JUMPF_abs              $BC67
  $BC62  44                         LOADL_qimm   ; inline operand = 4
  $BC63  CD                         SWAP
  $BC64  0A                         LOADL_quick   ; inline operand = 10
  $BC65  BC                         SUB
  $BC66  2A                         STORE_quick   ; inline operand = 10
 >$BC67  0E                         LOADL_quick   ; inline operand = 14
  $BC68  B0                         DEREF
  $BC69  1A                         LOADR_quick   ; inline operand = 10
  $BC6A  C6                         UCMPLT
  $BC6B  D8 72 BC                   JUMPF_abs              $BC72
  $BC6E  40                         LOADL_qimm   ; inline operand = 0
  $BC6F  CF                         RETURN
 >$BC70  40                         LOADL_qimm   ; inline operand = 0
  $BC71  CF                         RETURN
 >$BC72  3A                         PUSH_quick   ; inline operand = 10
  $BC73  0E                         LOADL_quick   ; inline operand = 14
  $BC74  B4                         POPR
  $BC75  B3                         PUSHL
  $BC76  B0                         DEREF
  $BC77  BC                         SUB
  $BC78  B1                         POPSTORE
  $BC79  41                         LOADL_qimm   ; inline operand = 1
  $BC7A  CF                         RETURN

; ============================================================
; sub $BC7B   (frame_off=-2, body @ $BC80)
; ============================================================
  $BC80  0C                         LOADL_quick   ; inline operand = 12
  $BC81  75                         ADD_qimm   ; inline operand = 5
  $BC82  2B                         STORE_quick   ; inline operand = 11
  $BC83  0B                         LOADL_quick   ; inline operand = 11
  $BC84  D3                         BYTE_DEREF
  $BC85  5A                         LOADR_qimm   ; inline operand = 10
  $BC86  C8                         UCMPGT
  $BC87  D8 9B BC                   JUMPF_abs              $BC9B
  $BC8A  0B                         LOADL_quick   ; inline operand = 11
  $BC8B  D3                         BYTE_DEREF
  $BC8C  8F F6                      BYTE_ADD_imm1          -10
  $BC8E  B3                         PUSHL
  $BC8F  6A                         PUSH_qimm   ; inline operand = 10
  $BC90  E9 A5 F2 04                CALL_abs_imm1          $F2A5 (min16) {native}, $04
  $BC94  B3                         PUSHL
  $BC95  0B                         LOADL_quick   ; inline operand = 11
  $BC96  B4                         POPR
  $BC97  B3                         PUSHL
  $BC98  D3                         BYTE_DEREF
  $BC99  BC                         SUB
  $BC9A  D4                         BYTE_POPSTORE
 >$BC9B  CF                         RETURN

; ============================================================
; sub $BC9C   (frame_off=-18, body @ $BCA1)
; ============================================================
  $BCA1  0C                         LOADL_quick   ; inline operand = 12
  $BCA2  B0                         DEREF
  $BCA3  23                         STORE_quick   ; inline operand = 3
  $BCA4  03                         LOADL_quick   ; inline operand = 3
  $BCA5  75                         ADD_qimm   ; inline operand = 5
  $BCA6  D3                         BYTE_DEREF
  $BCA7  8B 19                      BYTE_LOADR_imm1        +25
  $BCA9  B8                         UDIV
  $BCAA  78                         ADD_qimm   ; inline operand = 8
  $BCAB  26                         STORE_quick   ; inline operand = 6
  $BCAC  27                         STORE_quick   ; inline operand = 7
 >$BCAD  0C                         LOADL_quick   ; inline operand = 12
  $BCAE  75                         ADD_qimm   ; inline operand = 5
  $BCAF  D3                         BYTE_DEREF
  $BCB0  2A                         STORE_quick   ; inline operand = 10
  $BCB1  0C                         LOADL_quick   ; inline operand = 12
  $BCB2  76                         ADD_qimm   ; inline operand = 6
  $BCB3  D3                         BYTE_DEREF
  $BCB4  29                         STORE_quick   ; inline operand = 9
  $BCB5  0A                         LOADL_quick   ; inline operand = 10
  $BCB6  D2                         LSHIFT1
  $BCB7  B3                         PUSHL
  $BCB8  09                         LOADL_quick   ; inline operand = 9
  $BCB9  8B 1C                      BYTE_LOADR_imm1        +28
  $BCBB  B5                         MULT
  $BCBC  B4                         POPR
  $BCBD  BB                         ADD
  $BCBE  8C 3C 7D                   LOADR_imm2             $7D3C (cell_data)
  $BCC1  BB                         ADD
  $BCC2  B0                         DEREF
  $BCC3  25                         STORE_quick   ; inline operand = 5
  $BCC4  D8 4A BD                   JUMPF_abs              $BD4A
  $BCC7  AC E7 89                   CALL_abs               $89E7 (shuffle_dirs) {native}
  $BCCA  8A FF 00                   LOADL_imm2             $00FF
  $BCCD  28                         STORE_quick   ; inline operand = 8
  $BCCE  40                         LOADL_qimm   ; inline operand = 0
  $BCCF  D6 0C BD                   JUMP_abs               $BD0C
 >$BCD2  0B                         LOADL_quick   ; inline operand = 11
  $BCD3  D2                         LSHIFT1
  $BCD4  8C FE 7E                   LOADR_imm2             $7EFE (dir_order)
  $BCD7  BB                         ADD
  $BCD8  B0                         DEREF
  $BCD9  B3                         PUSHL
  $BCDA  39                         PUSH_quick   ; inline operand = 9
  $BCDB  3A                         PUSH_quick   ; inline operand = 10
  $BCDC  E9 D8 9B 06                CALL_abs_imm1          $9BD8 (move_cursor_dir) {native}, $06
  $BCE0  8C FF 00                   LOADR_imm2             $00FF
  $BCE3  C1                         CMPNE
  $BCE4  D8 0A BD                   JUMPF_abs              $BD0A
  $BCE7  A4 26 7F                   LOADL_abs              $7F26 (cur_cell_x)
  $BCEA  D2                         LSHIFT1
  $BCEB  B3                         PUSHL
  $BCEC  A4 28 7F                   LOADL_abs              $7F28 (cur_cell_y)
  $BCEF  8B 1C                      BYTE_LOADR_imm1        +28
  $BCF1  B5                         MULT
  $BCF2  B4                         POPR
  $BCF3  BB                         ADD
  $BCF4  8C 3C 7D                   LOADR_imm2             $7D3C (cell_data)
  $BCF7  BB                         ADD
  $BCF8  B0                         DEREF
  $BCF9  24                         STORE_quick   ; inline operand = 4
  $BCFA  04                         LOADL_quick   ; inline operand = 4
  $BCFB  15                         LOADR_quick   ; inline operand = 5
  $BCFC  C6                         UCMPLT
  $BCFD  D8 0A BD                   JUMPF_abs              $BD0A
  $BD00  04                         LOADL_quick   ; inline operand = 4
  $BD01  25                         STORE_quick   ; inline operand = 5
  $BD02  0B                         LOADL_quick   ; inline operand = 11
  $BD03  D2                         LSHIFT1
  $BD04  8C FE 7E                   LOADR_imm2             $7EFE (dir_order)
  $BD07  BB                         ADD
  $BD08  B0                         DEREF
  $BD09  28                         STORE_quick   ; inline operand = 8
 >$BD0A  0B                         LOADL_quick   ; inline operand = 11
  $BD0B  D0                         INC
 >$BD0C  2B                         STORE_quick   ; inline operand = 11
  $BD0D  0B                         LOADL_quick   ; inline operand = 11
  $BD0E  56                         LOADR_qimm   ; inline operand = 6
  $BD0F  C6                         UCMPLT
  $BD10  D7 D2 BC                   JUMPT_abs              $BCD2
  $BD13  08                         LOADL_quick   ; inline operand = 8
  $BD14  8C FF 00                   LOADR_imm2             $00FF
  $BD17  C0                         CMPEQ
  $BD18  D7 4A BD                   JUMPT_abs              $BD4A
  $BD1B  DE F4 FF                   LEAL_far               $FFF4
  $BD1E  B3                         PUSHL
  $BD1F  38                         PUSH_quick   ; inline operand = 8
  $BD20  3C                         PUSH_quick   ; inline operand = 12
  $BD21  E9 0C BC 06                CALL_abs_imm1          $BC0C (pay_cell_cost) {bytecode}, $06
  $BD25  D8 4A BD                   JUMPF_abs              $BD4A
  $BD28  38                         PUSH_quick   ; inline operand = 8
  $BD29  3C                         PUSH_quick   ; inline operand = 12
  $BD2A  E9 C7 95 04                CALL_abs_imm1          $95C7 (escape_check) {native}, $04
  $BD2E  D7 66 BD                   JUMPT_abs              $BD66
  $BD31  3C                         PUSH_quick   ; inline operand = 12
  $BD32  E9 98 86 02                CALL_abs_imm1          $8698 (move_unit_cursor) {native}, $02
  $BD36  62                         PUSH_qimm   ; inline operand = 2
  $BD37  E9 4C D6 02                CALL_abs_imm1          $D64C (wait_frames_x9) {bytecode}, $02
  $BD3B  0A                         LOADL_quick   ; inline operand = 10
  $BD3C  A8 26 7F                   STORE_abs              $7F26 (cur_cell_x)
  $BD3F  09                         LOADL_quick   ; inline operand = 9
  $BD40  A8 28 7F                   STORE_abs              $7F28 (cur_cell_y)
  $BD43  3C                         PUSH_quick   ; inline operand = 12
  $BD44  E9 98 86 02                CALL_abs_imm1          $8698 (move_unit_cursor) {native}, $02
 >$BD48  40                         LOADL_qimm   ; inline operand = 0
  $BD49  26                         STORE_quick   ; inline operand = 6
 >$BD4A  06                         LOADL_quick   ; inline operand = 6
  $BD4B  17                         LOADR_quick   ; inline operand = 7
  $BD4C  C6                         UCMPLT
  $BD4D  D8 5C BD                   JUMPF_abs              $BD5C
  $BD50  03                         LOADL_quick   ; inline operand = 3
  $BD51  75                         ADD_qimm   ; inline operand = 5
  $BD52  B3                         PUSHL
  $BD53  D3                         BYTE_DEREF
  $BD54  D1                         DEC
  $BD55  D4                         BYTE_POPSTORE
  $BD56  60                         PUSH_qimm   ; inline operand = 0
  $BD57  3C                         PUSH_quick   ; inline operand = 12
  $BD58  E9 07 92 04                CALL_abs_imm1          $9207 (draw_unit) {native}, $04
 >$BD5C  06                         LOADL_quick   ; inline operand = 6
  $BD5D  52                         LOADR_qimm   ; inline operand = 2
  $BD5E  C9                         UCMPGE
  $BD5F  A8 8C 7E                   STORE_abs              $7E8C (battle_multi_flag)
  $BD62  06                         LOADL_quick   ; inline operand = 6
  $BD63  17                         LOADR_quick   ; inline operand = 7
  $BD64  C6                         UCMPLT
  $BD65  CF                         RETURN
 >$BD66  3C                         PUSH_quick   ; inline operand = 12
  $BD67  E9 98 86 02                CALL_abs_imm1          $8698 (move_unit_cursor) {native}, $02
  $BD6B  3C                         PUSH_quick   ; inline operand = 12
  $BD6C  E9 2F 96 02                CALL_abs_imm1          $962F (is_overwhelmed) {native}, $02
  $BD70  D7 4A BD                   JUMPT_abs              $BD4A
  $BD73  39                         PUSH_quick   ; inline operand = 9
  $BD74  3A                         PUSH_quick   ; inline operand = 10
  $BD75  E9 78 89 04                CALL_abs_imm1          $8978 (cell_terrain) {native}, $04
  $BD79  8B 10                      BYTE_LOADR_imm1        +16
  $BD7B  C1                         CMPNE
  $BD7C  D8 AD BC                   JUMPF_abs              $BCAD
  $BD7F  AA 28 7F                   PUSH_abs               $7F28 (cur_cell_y)
  $BD82  AA 26 7F                   PUSH_abs               $7F26 (cur_cell_x)
  $BD85  E9 78 89 04                CALL_abs_imm1          $8978 (cell_terrain) {native}, $04
  $BD89  8B 10                      BYTE_LOADR_imm1        +16
  $BD8B  C0                         CMPEQ
  $BD8C  D8 AD BC                   JUMPF_abs              $BCAD
  $BD8F  D6 48 BD                   JUMP_abs               $BD48

