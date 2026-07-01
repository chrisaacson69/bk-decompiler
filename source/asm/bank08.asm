VM bytecode disassembly
  ROM:          Bandit Kings of Ancient China (USA).nes
  mode:         bulk dump of bank 8
  opcode spec:  vm-opcodes-v2.toml via nobunaga_vm.OPCODE_INFO (execution-validated lengths)
  labels:       0 CPU addresses named

  bank 8: found 36 bytecode-subroutine stubs

; ============================================================
; sub $A003   (frame_off=+0, body @ $A008)
; ============================================================
  $A008  AA B2 7A                   PUSH_abs               $7AB2 (cur_prefecture)
  $A00B  E9 D7 A3 02                CALL_abs_imm1          $A3D7 (ai_prefecture_turn) {bytecode}, $02
  $A00F  CF                         RETURN

; ============================================================
; sub $A010   (frame_off=+0, body @ $A015)
; ============================================================
  $A015  0C                         LOADL_quick   ; inline operand = 12
  $A016  8F 16                      BYTE_ADD_imm1          +22
  $A018  B0                         DEREF
  $A019  73                         ADD_qimm   ; inline operand = 3
  $A01A  D3                         BYTE_DEREF
  $A01B  8B 12                      BYTE_LOADR_imm1        +18
  $A01D  B5                         MULT
  $A01E  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $A021  BB                         ADD
  $A022  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $A025  BC                         SUB
  $A026  8B 12                      BYTE_LOADR_imm1        +18
  $A028  B8                         UDIV
  $A029  B3                         PUSHL
  $A02A  E9 69 C1 02                CALL_abs_imm1          $C169 {native}, $02
  $A02E  CF                         RETURN

; ============================================================
; sub $A02F   (frame_off=+0, body @ $A034)
; ============================================================
  $A034  A0 0D 00                   BYTE_LOADL_far         $000D
  $A037  8C 6F 72                   LOADR_imm2             $726F
  $A03A  BB                         ADD
  $A03B  D3                         BYTE_DEREF
  $A03C  B3                         PUSHL
  $A03D  A0 0B 00                   BYTE_LOADL_far         $000B
  $A040  B4                         POPR
  $A041  C7                         UCMPLE
  $A042  CF                         RETURN

; ============================================================
; sub $A043   (frame_off=-20, body @ $A048)
; ============================================================
  $A048  DE EC FF                   LEAL_far               $FFEC
  $A04B  B3                         PUSHL
  $A04C  3C                         PUSH_quick   ; inline operand = 12
  $A04D  8E 4F A0                   PUSH_imm2              $A04F
  $A050  8E F0 00                   PUSH_imm2              $00F0
  $A053  62                         PUSH_qimm   ; inline operand = 2
  $A054  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
  $A058  DE EC FF                   LEAL_far               $FFEC
  $A05B  2B                         STORE_quick   ; inline operand = 11
  $A05C  40                         LOADL_qimm   ; inline operand = 0
  $A05D  29                         STORE_quick   ; inline operand = 9
  $A05E  89 FF                      BYTE_LOADL_imm1        -1
  $A060  26                         STORE_quick   ; inline operand = 6
  $A061  40                         LOADL_qimm   ; inline operand = 0
  $A062  A2 F9 FF                   BYTE_STORE_far         $FFF9
  $A065  D6 C6 A0                   JUMP_abs               $A0C6
 >$A068  0B                         LOADL_quick   ; inline operand = 11
  $A069  D3                         BYTE_DEREF
  $A06A  8B 18                      BYTE_LOADR_imm1        +24
  $A06C  B5                         MULT
  $A06D  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $A070  BB                         ADD
  $A071  2A                         STORE_quick   ; inline operand = 10
  $A072  0E                         LOADL_quick   ; inline operand = 14
  $A073  D8 7E A0                   JUMPF_abs              $A07E
  $A076  3A                         PUSH_quick   ; inline operand = 10
  $A077  E9 10 A0 02                CALL_abs_imm1          $A010 (officer_home_region) {bytecode}, $02
  $A07B  D6 7F A0                   JUMP_abs               $A07F
 >$A07E  40                         LOADL_qimm   ; inline operand = 0
 >$A07F  A2 F8 FF                   BYTE_STORE_far         $FFF8
  $A082  3A                         PUSH_quick   ; inline operand = 10
  $A083  3C                         PUSH_quick   ; inline operand = 12
  $A084  0D                         LOADL_quick   ; inline operand = 13
  $A085  EA 04                      CALLPTR_imm1           $04
  $A087  D8 C3 A0                   JUMPF_abs              $A0C3
  $A08A  3A                         PUSH_quick   ; inline operand = 10
  $A08B  E9 2A 93 02                CALL_abs_imm1          $932A (is_officer_captured) {native}, $02
  $A08F  D7 C3 A0                   JUMPT_abs              $A0C3
  $A092  3A                         PUSH_quick   ; inline operand = 10
  $A093  E9 11 9A 02                CALL_abs_imm1          $9A11 (effective_food_supply) {native}, $02
  $A097  27                         STORE_quick   ; inline operand = 7
  $A098  07                         LOADL_quick   ; inline operand = 7
  $A099  16                         LOADR_quick   ; inline operand = 6
  $A09A  C6                         UCMPLT
  $A09B  D8 C3 A0                   JUMPF_abs              $A0C3
  $A09E  0E                         LOADL_quick   ; inline operand = 14
  $A09F  D8 B0 A0                   JUMPF_abs              $A0B0
  $A0A2  A0 F8 FF                   BYTE_LOADL_far         $FFF8
  $A0A5  B3                         PUSHL
  $A0A6  A0 F9 FF                   BYTE_LOADL_far         $FFF9
  $A0A9  B3                         PUSHL
  $A0AA  0E                         LOADL_quick   ; inline operand = 14
  $A0AB  EA 04                      CALLPTR_imm1           $04
  $A0AD  D6 B1 A0                   JUMP_abs               $A0B1
 >$A0B0  41                         LOADL_qimm   ; inline operand = 1
 >$A0B1  D8 C3 A0                   JUMPF_abs              $A0C3
  $A0B4  0A                         LOADL_quick   ; inline operand = 10
  $A0B5  29                         STORE_quick   ; inline operand = 9
  $A0B6  07                         LOADL_quick   ; inline operand = 7
  $A0B7  26                         STORE_quick   ; inline operand = 6
  $A0B8  A0 F8 FF                   BYTE_LOADL_far         $FFF8
  $A0BB  8C 6F 72                   LOADR_imm2             $726F
  $A0BE  BB                         ADD
  $A0BF  D3                         BYTE_DEREF
  $A0C0  A2 F9 FF                   BYTE_STORE_far         $FFF9
 >$A0C3  0B                         LOADL_quick   ; inline operand = 11
  $A0C4  D0                         INC
  $A0C5  2B                         STORE_quick   ; inline operand = 11
 >$A0C6  0B                         LOADL_quick   ; inline operand = 11
  $A0C7  D3                         BYTE_DEREF
  $A0C8  8C FF 00                   LOADR_imm2             $00FF
  $A0CB  C1                         CMPNE
  $A0CC  D7 68 A0                   JUMPT_abs              $A068
  $A0CF  09                         LOADL_quick   ; inline operand = 9
  $A0D0  CF                         RETURN

; ============================================================
; sub $A0D1   (frame_off=+0, body @ $A0D6)
; ============================================================
  $A0D6  0D                         LOADL_quick   ; inline operand = 13
  $A0D7  8F 16                      BYTE_ADD_imm1          +22
  $A0D9  B0                         DEREF
  $A0DA  D7 DF A0                   JUMPT_abs              $A0DF
  $A0DD  40                         LOADL_qimm   ; inline operand = 0
  $A0DE  CF                         RETURN
 >$A0DF  0D                         LOADL_quick   ; inline operand = 13
  $A0E0  8F 16                      BYTE_ADD_imm1          +22
  $A0E2  B0                         DEREF
  $A0E3  8F 11                      BYTE_ADD_imm1          +17
  $A0E5  D3                         BYTE_DEREF
  $A0E6  8B 3F                      BYTE_LOADR_imm1        +63
  $A0E8  DA                         AND
  $A0E9  D7 FC A0                   JUMPT_abs              $A0FC
  $A0EC  3C                         PUSH_quick   ; inline operand = 12
  $A0ED  E9 10 A0 02                CALL_abs_imm1          $A010 (officer_home_region) {bytecode}, $02
  $A0F1  D2                         LSHIFT1
  $A0F2  8C 59 72                   LOADR_imm2             $7259
  $A0F5  BB                         ADD
  $A0F6  B0                         DEREF
  $A0F7  D7 FC A0                   JUMPT_abs              $A0FC
  $A0FA  40                         LOADL_qimm   ; inline operand = 0
  $A0FB  CF                         RETURN
 >$A0FC  0D                         LOADL_quick   ; inline operand = 13
  $A0FD  8F 16                      BYTE_ADD_imm1          +22
  $A0FF  B0                         DEREF
  $A100  73                         ADD_qimm   ; inline operand = 3
  $A101  D3                         BYTE_DEREF
  $A102  8B 12                      BYTE_LOADR_imm1        +18
  $A104  B5                         MULT
  $A105  8C 16 60                   LOADR_imm2             $6016
  $A108  BB                         ADD
  $A109  D3                         BYTE_DEREF
  $A10A  8B 3F                      BYTE_LOADR_imm1        +63
  $A10C  DA                         AND
  $A10D  50                         LOADR_qimm   ; inline operand = 0
  $A10E  C0                         CMPEQ
  $A10F  CF                         RETURN

; ============================================================
; sub $A110   (frame_off=+0, body @ $A115)
; ============================================================
  $A115  0D                         LOADL_quick   ; inline operand = 13
  $A116  8F 16                      BYTE_ADD_imm1          +22
  $A118  B0                         DEREF
  $A119  D8 3E A1                   JUMPF_abs              $A13E
  $A11C  3D                         PUSH_quick   ; inline operand = 13
  $A11D  3C                         PUSH_quick   ; inline operand = 12
  $A11E  E9 53 D0 04                CALL_abs_imm1          $D053 (officers_same_sub3) {bytecode}, $04
  $A122  D7 3E A1                   JUMPT_abs              $A13E
  $A125  3D                         PUSH_quick   ; inline operand = 13
  $A126  E9 10 A0 02                CALL_abs_imm1          $A010 (officer_home_region) {bytecode}, $02
  $A12A  8C 6F 72                   LOADR_imm2             $726F
  $A12D  BB                         ADD
  $A12E  D3                         BYTE_DEREF
  $A12F  B3                         PUSHL
  $A130  89 78                      BYTE_LOADL_imm1        +120
  $A132  B4                         POPR
  $A133  BC                         SUB
  $A134  B3                         PUSHL
  $A135  0D                         LOADL_quick   ; inline operand = 13
  $A136  8F 12                      BYTE_ADD_imm1          +18
  $A138  D3                         BYTE_DEREF
  $A139  B4                         POPR
  $A13A  C8                         UCMPGT
  $A13B  D7 42 A1                   JUMPT_abs              $A142
 >$A13E  40                         LOADL_qimm   ; inline operand = 0
  $A13F  D6 43 A1                   JUMP_abs               $A143
 >$A142  41                         LOADL_qimm   ; inline operand = 1
 >$A143  CF                         RETURN

; ============================================================
; sub $A144   (frame_off=-2, body @ $A149)
; ============================================================
  $A149  0C                         LOADL_quick   ; inline operand = 12
  $A14A  8F 16                      BYTE_ADD_imm1          +22
  $A14C  B0                         DEREF
  $A14D  73                         ADD_qimm   ; inline operand = 3
  $A14E  D3                         BYTE_DEREF
  $A14F  8B 12                      BYTE_LOADR_imm1        +18
  $A151  B5                         MULT
  $A152  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $A155  BB                         ADD
  $A156  2B                         STORE_quick   ; inline operand = 11
  $A157  0D                         LOADL_quick   ; inline operand = 13
  $A158  8F 16                      BYTE_ADD_imm1          +22
  $A15A  B0                         DEREF
  $A15B  8F 11                      BYTE_ADD_imm1          +17
  $A15D  D3                         BYTE_DEREF
  $A15E  8B 3F                      BYTE_LOADR_imm1        +63
  $A160  DA                         AND
  $A161  D7 7C A1                   JUMPT_abs              $A17C
  $A164  0B                         LOADL_quick   ; inline operand = 11
  $A165  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $A168  BC                         SUB
  $A169  8B 12                      BYTE_LOADR_imm1        +18
  $A16B  B8                         UDIV
  $A16C  B3                         PUSHL
  $A16D  E9 69 C1 02                CALL_abs_imm1          $C169 {native}, $02
  $A171  D2                         LSHIFT1
  $A172  8C 59 72                   LOADR_imm2             $7259
  $A175  BB                         ADD
  $A176  B0                         DEREF
  $A177  D7 7C A1                   JUMPT_abs              $A17C
  $A17A  40                         LOADL_qimm   ; inline operand = 0
  $A17B  CF                         RETURN
 >$A17C  0D                         LOADL_quick   ; inline operand = 13
  $A17D  8F 16                      BYTE_ADD_imm1          +22
  $A17F  B0                         DEREF
  $A180  D8 96 A1                   JUMPF_abs              $A196
  $A183  3D                         PUSH_quick   ; inline operand = 13
  $A184  3C                         PUSH_quick   ; inline operand = 12
  $A185  E9 53 D0 04                CALL_abs_imm1          $D053 (officers_same_sub3) {bytecode}, $04
  $A189  D7 96 A1                   JUMPT_abs              $A196
  $A18C  0D                         LOADL_quick   ; inline operand = 13
  $A18D  8F 12                      BYTE_ADD_imm1          +18
  $A18F  D3                         BYTE_DEREF
  $A190  8B 37                      BYTE_LOADR_imm1        +55
  $A192  C8                         UCMPGT
  $A193  D7 9A A1                   JUMPT_abs              $A19A
 >$A196  40                         LOADL_qimm   ; inline operand = 0
  $A197  D6 9B A1                   JUMP_abs               $A19B
 >$A19A  41                         LOADL_qimm   ; inline operand = 1
 >$A19B  CF                         RETURN

; ============================================================
; sub $A19C   (frame_off=+0, body @ $A1A1)
; ============================================================
  $A1A1  60                         PUSH_qimm   ; inline operand = 0
  $A1A2  8E D1 A0                   PUSH_imm2              $A0D1 (is_attack_target)
  $A1A5  3C                         PUSH_quick   ; inline operand = 12
  $A1A6  E9 43 A0 06                CALL_abs_imm1          $A043 (ai_find_best_neighbor) {bytecode}, $06
  $A1AA  CF                         RETURN

; ============================================================
; sub $A1AB   (frame_off=+0, body @ $A1B0)
; ============================================================
  $A1B0  60                         PUSH_qimm   ; inline operand = 0
  $A1B1  8E 44 A1                   PUSH_imm2              $A144 (is_recruit_target)
  $A1B4  3C                         PUSH_quick   ; inline operand = 12
  $A1B5  E9 43 A0 06                CALL_abs_imm1          $A043 (ai_find_best_neighbor) {bytecode}, $06
  $A1B9  CF                         RETURN

; ============================================================
; sub $A1BA   (frame_off=+0, body @ $A1BF)
; ============================================================
  $A1BF  8E 2F A0                   PUSH_imm2              $A02F (rank_le)
  $A1C2  8E 10 A1                   PUSH_imm2              $A110 (is_incite_target)
  $A1C5  3C                         PUSH_quick   ; inline operand = 12
  $A1C6  E9 43 A0 06                CALL_abs_imm1          $A043 (ai_find_best_neighbor) {bytecode}, $06
  $A1CA  CF                         RETURN

; ============================================================
; sub $A1CB   (frame_off=-8, body @ $A1D0)
; ============================================================
  $A1D0  3C                         PUSH_quick   ; inline operand = 12
  $A1D1  E9 BA A1 02                CALL_abs_imm1          $A1BA (ai_find_incite_target) {bytecode}, $02
  $A1D5  2B                         STORE_quick   ; inline operand = 11
  $A1D6  D7 E0 A1                   JUMPT_abs              $A1E0
  $A1D9  3C                         PUSH_quick   ; inline operand = 12
  $A1DA  E9 B1 B1 02                CALL_abs_imm1          $B1B1 (ai_consolidate) {bytecode}, $02
  $A1DE  40                         LOADL_qimm   ; inline operand = 0
  $A1DF  CF                         RETURN
 >$A1E0  3B                         PUSH_quick   ; inline operand = 11
  $A1E1  3C                         PUSH_quick   ; inline operand = 12
  $A1E2  E9 C4 99 04                CALL_abs_imm1          $99C4 (calc_supply_capacity) {native}, $04
  $A1E6  2A                         STORE_quick   ; inline operand = 10
  $A1E7  3B                         PUSH_quick   ; inline operand = 11
  $A1E8  E9 11 9A 02                CALL_abs_imm1          $9A11 (effective_food_supply) {native}, $02
  $A1EC  29                         STORE_quick   ; inline operand = 9
  $A1ED  09                         LOADL_quick   ; inline operand = 9
  $A1EE  D0                         INC
  $A1EF  B3                         PUSHL
  $A1F0  8D 64                      BYTE_PUSH_imm1         +100
  $A1F2  3A                         PUSH_quick   ; inline operand = 10
  $A1F3  E9 3F E1 06                CALL_abs_imm1          $E13F (muldiv) {bytecode}, $06
  $A1F7  28                         STORE_quick   ; inline operand = 8
  $A1F8  3B                         PUSH_quick   ; inline operand = 11
  $A1F9  E9 81 D0 02                CALL_abs_imm1          $D081 (sub_matches_player) {bytecode}, $02
  $A1FD  D8 05 A2                   JUMPF_abs              $A205
  $A200  89 64                      BYTE_LOADL_imm1        +100
  $A202  D6 08 A2                   JUMP_abs               $A208
 >$A205  8A C8 00                   LOADL_imm2             $00C8
 >$A208  B3                         PUSHL
  $A209  08                         LOADL_quick   ; inline operand = 8
  $A20A  B4                         POPR
  $A20B  C6                         UCMPLT
  $A20C  D8 17 A2                   JUMPF_abs              $A217
  $A20F  3C                         PUSH_quick   ; inline operand = 12
  $A210  E9 48 AC 02                CALL_abs_imm1          $AC48 (ai_boost_defense) {bytecode}, $02
  $A214  D6 2F A2                   JUMP_abs               $A22F
 >$A217  3B                         PUSH_quick   ; inline operand = 11
  $A218  E9 10 A0 02                CALL_abs_imm1          $A010 (officer_home_region) {bytecode}, $02
  $A21C  8C 6F 72                   LOADR_imm2             $726F
  $A21F  BB                         ADD
  $A220  D3                         BYTE_DEREF
  $A221  B3                         PUSHL
  $A222  E9 97 DC 02                CALL_abs_imm1          $DC97 (roll_percent) {bytecode}, $02
  $A226  D8 2F A2                   JUMPF_abs              $A22F
  $A229  3B                         PUSH_quick   ; inline operand = 11
  $A22A  3C                         PUSH_quick   ; inline operand = 12
  $A22B  E9 D1 AC 04                CALL_abs_imm1          $ACD1 (ai_launch_attack) {bytecode}, $04
 >$A22F  41                         LOADL_qimm   ; inline operand = 1
  $A230  CF                         RETURN

; ============================================================
; sub $A231   (frame_off=-8, body @ $A236)
; ============================================================
  $A236  3C                         PUSH_quick   ; inline operand = 12
  $A237  E9 2A 93 02                CALL_abs_imm1          $932A (is_officer_captured) {native}, $02
  $A23B  D8 40 A2                   JUMPF_abs              $A240
  $A23E  40                         LOADL_qimm   ; inline operand = 0
  $A23F  CF                         RETURN
 >$A240  0C                         LOADL_quick   ; inline operand = 12
  $A241  8F 16                      BYTE_ADD_imm1          +22
  $A243  B0                         DEREF
  $A244  73                         ADD_qimm   ; inline operand = 3
  $A245  D3                         BYTE_DEREF
  $A246  8B 12                      BYTE_LOADR_imm1        +18
  $A248  B5                         MULT
  $A249  8C 16 60                   LOADR_imm2             $6016
  $A24C  BB                         ADD
  $A24D  D3                         BYTE_DEREF
  $A24E  8B 3F                      BYTE_LOADR_imm1        +63
  $A250  DA                         AND
  $A251  D7 5A A2                   JUMPT_abs              $A25A
  $A254  3C                         PUSH_quick   ; inline operand = 12
  $A255  E9 CB A1 02                CALL_abs_imm1          $A1CB (ai_try_incite) {bytecode}, $02
  $A259  CF                         RETURN
 >$A25A  0C                         LOADL_quick   ; inline operand = 12
  $A25B  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $A25E  BC                         SUB
  $A25F  8B 18                      BYTE_LOADR_imm1        +24
  $A261  B8                         UDIV
  $A262  8C 90 72                   LOADR_imm2             $7290 (prefecture_flag)
  $A265  BB                         ADD
  $A266  D3                         BYTE_DEREF
  $A267  51                         LOADR_qimm   ; inline operand = 1
  $A268  C0                         CMPEQ
  $A269  D8 6E A2                   JUMPF_abs              $A26E
  $A26C  40                         LOADL_qimm   ; inline operand = 0
  $A26D  CF                         RETURN
 >$A26E  3C                         PUSH_quick   ; inline operand = 12
  $A26F  E9 9C A1 02                CALL_abs_imm1          $A19C (ai_find_attack_target) {bytecode}, $02
  $A273  2B                         STORE_quick   ; inline operand = 11
  $A274  D7 8C A2                   JUMPT_abs              $A28C
  $A277  3C                         PUSH_quick   ; inline operand = 12
  $A278  E9 B1 B1 02                CALL_abs_imm1          $B1B1 (ai_consolidate) {bytecode}, $02
  $A27C  D8 81 A2                   JUMPF_abs              $A281
  $A27F  41                         LOADL_qimm   ; inline operand = 1
  $A280  CF                         RETURN
 >$A281  3C                         PUSH_quick   ; inline operand = 12
  $A282  E9 AB A1 02                CALL_abs_imm1          $A1AB (ai_find_recruit_target) {bytecode}, $02
  $A286  2B                         STORE_quick   ; inline operand = 11
  $A287  D7 8C A2                   JUMPT_abs              $A28C
  $A28A  40                         LOADL_qimm   ; inline operand = 0
  $A28B  CF                         RETURN
 >$A28C  3B                         PUSH_quick   ; inline operand = 11
  $A28D  3C                         PUSH_quick   ; inline operand = 12
  $A28E  E9 C4 99 04                CALL_abs_imm1          $99C4 (calc_supply_capacity) {native}, $04
  $A292  2A                         STORE_quick   ; inline operand = 10
  $A293  3B                         PUSH_quick   ; inline operand = 11
  $A294  E9 11 9A 02                CALL_abs_imm1          $9A11 (effective_food_supply) {native}, $02
  $A298  29                         STORE_quick   ; inline operand = 9
  $A299  09                         LOADL_quick   ; inline operand = 9
  $A29A  D0                         INC
  $A29B  B3                         PUSHL
  $A29C  6A                         PUSH_qimm   ; inline operand = 10
  $A29D  3A                         PUSH_quick   ; inline operand = 10
  $A29E  E9 3F E1 06                CALL_abs_imm1          $E13F (muldiv) {bytecode}, $06
  $A2A2  28                         STORE_quick   ; inline operand = 8
  $A2A3  08                         LOADL_quick   ; inline operand = 8
  $A2A4  53                         LOADR_qimm   ; inline operand = 3
  $A2A5  C6                         UCMPLT
  $A2A6  D8 B2 A2                   JUMPF_abs              $A2B2
  $A2A9  3B                         PUSH_quick   ; inline operand = 11
  $A2AA  3C                         PUSH_quick   ; inline operand = 12
  $A2AB  E9 9C AE 04                CALL_abs_imm1          $AE9C (ai_challenge_duel) {bytecode}, $04
  $A2AF  D6 D5 A2                   JUMP_abs               $A2D5
 >$A2B2  08                         LOADL_quick   ; inline operand = 8
  $A2B3  5A                         LOADR_qimm   ; inline operand = 10
  $A2B4  C6                         UCMPLT
  $A2B5  D8 CF A2                   JUMPF_abs              $A2CF
  $A2B8  A5 F9 71                   BYTE_LOADL_abs         $71F9 (difficulty)
  $A2BB  55                         LOADR_qimm   ; inline operand = 5
  $A2BC  B5                         MULT
  $A2BD  8F 4B                      BYTE_ADD_imm1          +75
  $A2BF  B3                         PUSHL
  $A2C0  E9 97 DC 02                CALL_abs_imm1          $DC97 (roll_percent) {bytecode}, $02
  $A2C4  D8 CF A2                   JUMPF_abs              $A2CF
  $A2C7  3C                         PUSH_quick   ; inline operand = 12
  $A2C8  E9 48 AC 02                CALL_abs_imm1          $AC48 (ai_boost_defense) {bytecode}, $02
  $A2CC  D6 D5 A2                   JUMP_abs               $A2D5
 >$A2CF  3B                         PUSH_quick   ; inline operand = 11
  $A2D0  3C                         PUSH_quick   ; inline operand = 12
  $A2D1  E9 D1 AC 04                CALL_abs_imm1          $ACD1 (ai_launch_attack) {bytecode}, $04
 >$A2D5  41                         LOADL_qimm   ; inline operand = 1
  $A2D6  CF                         RETURN

; ============================================================
; sub $A2D7   (frame_off=-4, body @ $A2DC)
; ============================================================
  $A2DC  0C                         LOADL_quick   ; inline operand = 12
  $A2DD  8F 16                      BYTE_ADD_imm1          +22
  $A2DF  B0                         DEREF
  $A2E0  D8 ED A2                   JUMPF_abs              $A2ED
  $A2E3  0C                         LOADL_quick   ; inline operand = 12
  $A2E4  8F 12                      BYTE_ADD_imm1          +18
  $A2E6  D3                         BYTE_DEREF
  $A2E7  8B 28                      BYTE_LOADR_imm1        +40
  $A2E9  C9                         UCMPGE
  $A2EA  D7 F1 A2                   JUMPT_abs              $A2F1
 >$A2ED  40                         LOADL_qimm   ; inline operand = 0
  $A2EE  D6 F2 A2                   JUMP_abs               $A2F2
 >$A2F1  41                         LOADL_qimm   ; inline operand = 1
 >$A2F2  2B                         STORE_quick   ; inline operand = 11
  $A2F3  0C                         LOADL_quick   ; inline operand = 12
  $A2F4  8F 16                      BYTE_ADD_imm1          +22
  $A2F6  B0                         DEREF
  $A2F7  73                         ADD_qimm   ; inline operand = 3
  $A2F8  D3                         BYTE_DEREF
  $A2F9  8B 12                      BYTE_LOADR_imm1        +18
  $A2FB  B5                         MULT
  $A2FC  8C 16 60                   LOADR_imm2             $6016
  $A2FF  BB                         ADD
  $A300  D3                         BYTE_DEREF
  $A301  8B 3F                      BYTE_LOADR_imm1        +63
  $A303  DA                         AND
  $A304  50                         LOADR_qimm   ; inline operand = 0
  $A305  C0                         CMPEQ
  $A306  2A                         STORE_quick   ; inline operand = 10
  $A307  3C                         PUSH_quick   ; inline operand = 12
  $A308  E9 BB A5 02                CALL_abs_imm1          $A5BB (ai_domestic_action) {bytecode}, $02
  $A30C  3C                         PUSH_quick   ; inline operand = 12
  $A30D  E9 BC A8 02                CALL_abs_imm1          $A8BC (ai_reward_officers) {bytecode}, $02
  $A311  D7 19 A3                   JUMPT_abs              $A319
  $A314  3C                         PUSH_quick   ; inline operand = 12
  $A315  E9 7C A9 02                CALL_abs_imm1          $A97C (ai_recruit_wanderer) {bytecode}, $02
 >$A319  3C                         PUSH_quick   ; inline operand = 12
  $A31A  E9 32 A8 02                CALL_abs_imm1          $A832 (ai_build) {bytecode}, $02
  $A31E  D7 2E A3                   JUMPT_abs              $A32E
  $A321  3C                         PUSH_quick   ; inline operand = 12
  $A322  E9 92 A7 02                CALL_abs_imm1          $A792 (ai_flood_control) {bytecode}, $02
  $A326  D7 2E A3                   JUMPT_abs              $A32E
  $A329  3C                         PUSH_quick   ; inline operand = 12
  $A32A  E9 6D A6 02                CALL_abs_imm1          $A66D (ai_hire_men) {bytecode}, $02
 >$A32E  3C                         PUSH_quick   ; inline operand = 12
  $A32F  E9 8F A5 02                CALL_abs_imm1          $A58F (ai_manage_supply) {bytecode}, $02
  $A333  0A                         LOADL_quick   ; inline operand = 10
  $A334  D7 62 A3                   JUMPT_abs              $A362
  $A337  0B                         LOADL_quick   ; inline operand = 11
  $A338  D7 62 A3                   JUMPT_abs              $A362
  $A33B  0C                         LOADL_quick   ; inline operand = 12
  $A33C  8F 16                      BYTE_ADD_imm1          +22
  $A33E  B0                         DEREF
  $A33F  D8 62 A3                   JUMPF_abs              $A362
  $A342  0C                         LOADL_quick   ; inline operand = 12
  $A343  8F 12                      BYTE_ADD_imm1          +18
  $A345  D3                         BYTE_DEREF
  $A346  8B 28                      BYTE_LOADR_imm1        +40
  $A348  C9                         UCMPGE
  $A349  D8 62 A3                   JUMPF_abs              $A362
  $A34C  8E E7 03                   PUSH_imm2              $03E7
  $A34F  6C                         PUSH_qimm   ; inline operand = 12
  $A350  0C                         LOADL_quick   ; inline operand = 12
  $A351  8F 16                      BYTE_ADD_imm1          +22
  $A353  B0                         DEREF
  $A354  73                         ADD_qimm   ; inline operand = 3
  $A355  D3                         BYTE_DEREF
  $A356  8B 12                      BYTE_LOADR_imm1        +18
  $A358  B5                         MULT
  $A359  8C 13 60                   LOADR_imm2             $6013 (char0_popularity)
  $A35C  BB                         ADD
  $A35D  B3                         PUSHL
  $A35E  E9 63 E1 06                CALL_abs_imm1          $E163 (add_word_clamped) {bytecode}, $06
 >$A362  0A                         LOADL_quick   ; inline operand = 10
  $A363  D7 8E A3                   JUMPT_abs              $A38E
  $A366  0B                         LOADL_quick   ; inline operand = 11
  $A367  D8 8E A3                   JUMPF_abs              $A38E
  $A36A  0C                         LOADL_quick   ; inline operand = 12
  $A36B  8F 16                      BYTE_ADD_imm1          +22
  $A36D  B0                         DEREF
  $A36E  D8 7B A3                   JUMPF_abs              $A37B
  $A371  0C                         LOADL_quick   ; inline operand = 12
  $A372  8F 12                      BYTE_ADD_imm1          +18
  $A374  D3                         BYTE_DEREF
  $A375  8B 28                      BYTE_LOADR_imm1        +40
  $A377  C9                         UCMPGE
  $A378  D7 8E A3                   JUMPT_abs              $A38E
 >$A37B  6C                         PUSH_qimm   ; inline operand = 12
  $A37C  0C                         LOADL_quick   ; inline operand = 12
  $A37D  8F 16                      BYTE_ADD_imm1          +22
  $A37F  B0                         DEREF
  $A380  73                         ADD_qimm   ; inline operand = 3
  $A381  D3                         BYTE_DEREF
  $A382  8B 12                      BYTE_LOADR_imm1        +18
  $A384  B5                         MULT
  $A385  8C 13 60                   LOADR_imm2             $6013 (char0_popularity)
  $A388  BB                         ADD
  $A389  B3                         PUSHL
  $A38A  E9 75 E1 04                CALL_abs_imm1          $E175 (sub_word_saturating) {bytecode}, $04
 >$A38E  CF                         RETURN

; ============================================================
; sub $A38F   (frame_off=-4, body @ $A394)
; ============================================================
  $A394  8D 32                      BYTE_PUSH_imm1         +50
  $A396  E9 97 DC 02                CALL_abs_imm1          $DC97 (roll_percent) {bytecode}, $02
  $A39A  D8 D6 A3                   JUMPF_abs              $A3D6
  $A39D  AC 10 D1                   CALL_abs               $D110 (get_scenario) {bytecode}
  $A3A0  53                         LOADR_qimm   ; inline operand = 3
  $A3A1  C0                         CMPEQ
  $A3A2  D8 A6 A3                   JUMPF_abs              $A3A6
  $A3A5  CF                         RETURN
 >$A3A6  AC 50 9A                   CALL_abs               $9A50 (random_ready_officer) {native}
  $A3A9  2A                         STORE_quick   ; inline operand = 10
  $A3AA  D7 AE A3                   JUMPT_abs              $A3AE
  $A3AD  CF                         RETURN
 >$A3AE  8E E7 03                   PUSH_imm2              $03E7
  $A3B1  8D 64                      BYTE_PUSH_imm1         +100
  $A3B3  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $A3B7  8F 32                      BYTE_ADD_imm1          +50
  $A3B9  B3                         PUSHL
  $A3BA  3C                         PUSH_quick   ; inline operand = 12
  $A3BB  3A                         PUSH_quick   ; inline operand = 10
  $A3BC  8E 3E A1                   PUSH_imm2              $A13E
  $A3BF  8E E2 00                   PUSH_imm2              $00E2
  $A3C2  62                         PUSH_qimm   ; inline operand = 2
  $A3C3  E9 18 C1 0C                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0C
  $A3C7  B3                         PUSHL
  $A3C8  0C                         LOADL_quick   ; inline operand = 12
  $A3C9  7C                         ADD_qimm   ; inline operand = 12
  $A3CA  B3                         PUSHL
  $A3CB  E9 63 E1 06                CALL_abs_imm1          $E163 (add_word_clamped) {bytecode}, $06
  $A3CF  8D 13                      BYTE_PUSH_imm1         +19
  $A3D1  3A                         PUSH_quick   ; inline operand = 10
  $A3D2  E9 51 8C 04                CALL_abs_imm1          $8C51 (apply_command_exp) {native}, $04
 >$A3D6  CF                         RETURN

; ============================================================
; sub $A3D7   (frame_off=+0, body @ $A3DC)
; ============================================================
  $A3DC  0C                         LOADL_quick   ; inline operand = 12
  $A3DD  8F 16                      BYTE_ADD_imm1          +22
  $A3DF  B0                         DEREF
  $A3E0  D7 E4 A3                   JUMPT_abs              $A3E4
  $A3E3  CF                         RETURN
 >$A3E4  40                         LOADL_qimm   ; inline operand = 0
  $A3E5  A8 EC 7B                   STORE_abs              $7BEC (cell_flags)
  $A3E8  3C                         PUSH_quick   ; inline operand = 12
  $A3E9  E9 14 9B 02                CALL_abs_imm1          $9B14 (load_prefecture_battle_stats) {native}, $02
  $A3ED  AC 82 E0                   CALL_abs               $E082 (slots7231_any_active) {bytecode}
  $A3F0  D7 07 A4                   JUMPT_abs              $A407
  $A3F3  3C                         PUSH_quick   ; inline operand = 12
  $A3F4  E9 66 D0 02                CALL_abs_imm1          $D066 (sub_is_type3) {bytecode}, $02
  $A3F8  D8 07 A4                   JUMPF_abs              $A407
  $A3FB  3C                         PUSH_quick   ; inline operand = 12
  $A3FC  8E 2F A7                   PUSH_imm2              $A72F
  $A3FF  8E E2 00                   PUSH_imm2              $00E2
  $A402  62                         PUSH_qimm   ; inline operand = 2
  $A403  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
 >$A407  3C                         PUSH_quick   ; inline operand = 12
  $A408  E9 D7 A2 02                CALL_abs_imm1          $A2D7 (ai_develop) {bytecode}, $02
  $A40C  3C                         PUSH_quick   ; inline operand = 12
  $A40D  E9 31 A2 02                CALL_abs_imm1          $A231 (ai_try_expand) {bytecode}, $02
  $A411  D7 19 A4                   JUMPT_abs              $A419
  $A414  3C                         PUSH_quick   ; inline operand = 12
  $A415  E9 8F A3 02                CALL_abs_imm1          $A38F (ai_solicit_passer) {bytecode}, $02
 >$A419  61                         PUSH_qimm   ; inline operand = 1
  $A41A  0C                         LOADL_quick   ; inline operand = 12
  $A41B  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $A41E  BC                         SUB
  $A41F  8B 18                      BYTE_LOADR_imm1        +24
  $A421  B8                         UDIV
  $A422  8C 10 7A                   LOADR_imm2             $7A10
  $A425  BB                         ADD
  $A426  B3                         PUSHL
  $A427  E9 42 E2 04                CALL_abs_imm1          $E242 (sub_byte_saturating) {bytecode}, $04
  $A42B  CF                         RETURN

; ============================================================
; sub $A42C   (frame_off=+0, body @ $A431)
; ============================================================
  $A431  0D                         LOADL_quick   ; inline operand = 13
  $A432  1E                         LOADR_quick   ; inline operand = 14
  $A433  B5                         MULT
  $A434  5A                         LOADR_qimm   ; inline operand = 10
  $A435  B8                         UDIV
  $A436  B3                         PUSHL
  $A437  0C                         LOADL_quick   ; inline operand = 12
  $A438  76                         ADD_qimm   ; inline operand = 6
  $A439  B3                         PUSHL
  $A43A  E9 75 E1 04                CALL_abs_imm1          $E175 (sub_word_saturating) {bytecode}, $04
  $A43E  8E 0F 27                   PUSH_imm2              $270F
  $A441  3D                         PUSH_quick   ; inline operand = 13
  $A442  0C                         LOADL_quick   ; inline operand = 12
  $A443  78                         ADD_qimm   ; inline operand = 8
  $A444  B3                         PUSHL
  $A445  E9 63 E1 06                CALL_abs_imm1          $E163 (add_word_clamped) {bytecode}, $06
  $A449  CF                         RETURN

; ============================================================
; sub $A44A   (frame_off=-4, body @ $A44F)
; ============================================================
  $A44F  0C                         LOADL_quick   ; inline operand = 12
  $A450  7C                         ADD_qimm   ; inline operand = 12
  $A451  B0                         DEREF
  $A452  50                         LOADR_qimm   ; inline operand = 0
  $A453  C8                         UCMPGT
  $A454  D8 7F A4                   JUMPF_abs              $A47F
  $A457  8E 0F 27                   PUSH_imm2              $270F
  $A45A  6A                         PUSH_qimm   ; inline operand = 10
  $A45B  0C                         LOADL_quick   ; inline operand = 12
  $A45C  7C                         ADD_qimm   ; inline operand = 12
  $A45D  B0                         DEREF
  $A45E  B3                         PUSHL
  $A45F  6E                         PUSH_qimm   ; inline operand = 14
  $A460  3C                         PUSH_quick   ; inline operand = 12
  $A461  8E 0A A2                   PUSH_imm2              $A20A
  $A464  8E E2 00                   PUSH_imm2              $00E2
  $A467  62                         PUSH_qimm   ; inline operand = 2
  $A468  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
  $A46C  B3                         PUSHL
  $A46D  E9 3F E1 06                CALL_abs_imm1          $E13F (muldiv) {bytecode}, $06
  $A471  B3                         PUSHL
  $A472  0C                         LOADL_quick   ; inline operand = 12
  $A473  76                         ADD_qimm   ; inline operand = 6
  $A474  B3                         PUSHL
  $A475  E9 63 E1 06                CALL_abs_imm1          $E163 (add_word_clamped) {bytecode}, $06
  $A479  0C                         LOADL_quick   ; inline operand = 12
  $A47A  7C                         ADD_qimm   ; inline operand = 12
  $A47B  B3                         PUSHL
  $A47C  40                         LOADL_qimm   ; inline operand = 0
  $A47D  B1                         POPSTORE
  $A47E  CF                         RETURN
 >$A47F  61                         PUSH_qimm   ; inline operand = 1
  $A480  0C                         LOADL_quick   ; inline operand = 12
  $A481  8F 16                      BYTE_ADD_imm1          +22
  $A483  B0                         DEREF
  $A484  B3                         PUSHL
  $A485  E9 5E D1 04                CALL_abs_imm1          $D15E (get_char_stat) {bytecode}, $04
  $A489  8B 32                      BYTE_LOADR_imm1        +50
  $A48B  C6                         UCMPLT
  $A48C  D8 EC A4                   JUMPF_abs              $A4EC
  $A48F  AC 50 9A                   CALL_abs               $9A50 (random_ready_officer) {native}
  $A492  2A                         STORE_quick   ; inline operand = 10
  $A493  D7 97 A4                   JUMPT_abs              $A497
  $A496  CF                         RETURN
 >$A497  8D 33                      BYTE_PUSH_imm1         +51
  $A499  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $A49D  90 2C 01                   ADD_imm2               $012C
  $A4A0  B3                         PUSHL
  $A4A1  3A                         PUSH_quick   ; inline operand = 10
  $A4A2  8E 65 A1                   PUSH_imm2              $A165
  $A4A5  8E E2 00                   PUSH_imm2              $00E2
  $A4A8  62                         PUSH_qimm   ; inline operand = 2
  $A4A9  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
  $A4AD  2B                         STORE_quick   ; inline operand = 11
  $A4AE  0B                         LOADL_quick   ; inline operand = 11
  $A4AF  D8 F1 A4                   JUMPF_abs              $A4F1
  $A4B2  8E 0F 27                   PUSH_imm2              $270F
  $A4B5  3B                         PUSH_quick   ; inline operand = 11
  $A4B6  0C                         LOADL_quick   ; inline operand = 12
  $A4B7  76                         ADD_qimm   ; inline operand = 6
  $A4B8  B3                         PUSHL
  $A4B9  E9 63 E1 06                CALL_abs_imm1          $E163 (add_word_clamped) {bytecode}, $06
  $A4BD  63                         PUSH_qimm   ; inline operand = 3
  $A4BE  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $A4C2  B3                         PUSHL
  $A4C3  8E C2 01                   PUSH_imm2              $01C2
  $A4C6  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $A4CA  8F 32                      BYTE_ADD_imm1          +50
  $A4CC  8B 32                      BYTE_LOADR_imm1        +50
  $A4CE  B8                         UDIV
  $A4CF  B4                         POPR
  $A4D0  BB                         ADD
  $A4D1  73                         ADD_qimm   ; inline operand = 3
  $A4D2  B3                         PUSHL
  $A4D3  0C                         LOADL_quick   ; inline operand = 12
  $A4D4  8F 12                      BYTE_ADD_imm1          +18
  $A4D6  B3                         PUSHL
  $A4D7  E9 42 E2 04                CALL_abs_imm1          $E242 (sub_byte_saturating) {bytecode}, $04
  $A4DB  8D 10                      BYTE_PUSH_imm1         +16
  $A4DD  3A                         PUSH_quick   ; inline operand = 10
  $A4DE  E9 51 8C 04                CALL_abs_imm1          $8C51 (apply_command_exp) {native}, $04
  $A4E2  8D 10                      BYTE_PUSH_imm1         +16
  $A4E4  3A                         PUSH_quick   ; inline operand = 10
  $A4E5  E9 89 8C 04                CALL_abs_imm1          $8C89 (apply_command_body) {native}, $04
  $A4E9  D6 F1 A4                   JUMP_abs               $A4F1
 >$A4EC  3C                         PUSH_quick   ; inline operand = 12
  $A4ED  E9 8F A3 02                CALL_abs_imm1          $A38F (ai_solicit_passer) {bytecode}, $02
 >$A4F1  CF                         RETURN

; ============================================================
; sub $A4F2   (frame_off=-10, body @ $A4F7)
; ============================================================
  $A4F7  A5 AC 7A                   BYTE_LOADL_abs         $7AAC (cur_officer_count)
  $A4FA  75                         ADD_qimm   ; inline operand = 5
  $A4FB  8B 64                      BYTE_LOADR_imm1        +100
  $A4FD  B5                         MULT
  $A4FE  B3                         PUSHL
  $A4FF  0C                         LOADL_quick   ; inline operand = 12
  $A500  76                         ADD_qimm   ; inline operand = 6
  $A501  B0                         DEREF
  $A502  B4                         POPR
  $A503  C7                         UCMPLE
  $A504  D8 50 A5                   JUMPF_abs              $A550
  $A507  AC 10 D1                   CALL_abs               $D110 (get_scenario) {bytecode}
  $A50A  53                         LOADR_qimm   ; inline operand = 3
  $A50B  C0                         CMPEQ
  $A50C  D8 10 A5                   JUMPF_abs              $A510
  $A50F  CF                         RETURN
 >$A510  AC 50 9A                   CALL_abs               $9A50 (random_ready_officer) {native}
  $A513  2B                         STORE_quick   ; inline operand = 11
  $A514  D7 18 A5                   JUMPT_abs              $A518
  $A517  CF                         RETURN
 >$A518  8E 18 01                   PUSH_imm2              $0118
  $A51B  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $A51F  8F 33                      BYTE_ADD_imm1          +51
  $A521  B3                         PUSHL
  $A522  3C                         PUSH_quick   ; inline operand = 12
  $A523  3B                         PUSH_quick   ; inline operand = 11
  $A524  8E 3E A1                   PUSH_imm2              $A13E
  $A527  8E E2 00                   PUSH_imm2              $00E2
  $A52A  62                         PUSH_qimm   ; inline operand = 2
  $A52B  E9 18 C1 0C                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0C
  $A52F  2A                         STORE_quick   ; inline operand = 10
  $A530  8E 0F 27                   PUSH_imm2              $270F
  $A533  3A                         PUSH_quick   ; inline operand = 10
  $A534  0C                         LOADL_quick   ; inline operand = 12
  $A535  78                         ADD_qimm   ; inline operand = 8
  $A536  B3                         PUSHL
  $A537  E9 63 E1 06                CALL_abs_imm1          $E163 (add_word_clamped) {bytecode}, $06
  $A53B  0A                         LOADL_quick   ; inline operand = 10
  $A53C  D8 8E A5                   JUMPF_abs              $A58E
  $A53F  8D 12                      BYTE_PUSH_imm1         +18
  $A541  3B                         PUSH_quick   ; inline operand = 11
  $A542  E9 51 8C 04                CALL_abs_imm1          $8C51 (apply_command_exp) {native}, $04
  $A546  8D 12                      BYTE_PUSH_imm1         +18
  $A548  3B                         PUSH_quick   ; inline operand = 11
  $A549  E9 89 8C 04                CALL_abs_imm1          $8C89 (apply_command_body) {native}, $04
  $A54D  D6 8E A5                   JUMP_abs               $A58E
 >$A550  65                         PUSH_qimm   ; inline operand = 5
  $A551  3C                         PUSH_quick   ; inline operand = 12
  $A552  8E 0A A2                   PUSH_imm2              $A20A
  $A555  8E E2 00                   PUSH_imm2              $00E2
  $A558  62                         PUSH_qimm   ; inline operand = 2
  $A559  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
  $A55D  27                         STORE_quick   ; inline operand = 7
  $A55E  0C                         LOADL_quick   ; inline operand = 12
  $A55F  76                         ADD_qimm   ; inline operand = 6
  $A560  B0                         DEREF
  $A561  28                         STORE_quick   ; inline operand = 8
  $A562  A5 AC 7A                   BYTE_LOADL_abs         $7AAC (cur_officer_count)
  $A565  56                         LOADR_qimm   ; inline operand = 6
  $A566  B5                         MULT
  $A567  B3                         PUSHL
  $A568  DE F8 FF                   LEAL_far               $FFF8
  $A56B  B3                         PUSHL
  $A56C  E9 75 E1 04                CALL_abs_imm1          $E175 (sub_word_saturating) {bytecode}, $04
  $A570  37                         PUSH_quick   ; inline operand = 7
  $A571  6A                         PUSH_qimm   ; inline operand = 10
  $A572  38                         PUSH_quick   ; inline operand = 8
  $A573  E9 3F E1 06                CALL_abs_imm1          $E13F (muldiv) {bytecode}, $06
  $A577  B3                         PUSHL
  $A578  0C                         LOADL_quick   ; inline operand = 12
  $A579  78                         ADD_qimm   ; inline operand = 8
  $A57A  B0                         DEREF
  $A57B  B3                         PUSHL
  $A57C  8A 0F 27                   LOADL_imm2             $270F
  $A57F  B4                         POPR
  $A580  BC                         SUB
  $A581  B3                         PUSHL
  $A582  E9 A5 F2 04                CALL_abs_imm1          $F2A5 (min16) {native}, $04
  $A586  29                         STORE_quick   ; inline operand = 9
  $A587  37                         PUSH_quick   ; inline operand = 7
  $A588  39                         PUSH_quick   ; inline operand = 9
  $A589  3C                         PUSH_quick   ; inline operand = 12
  $A58A  E9 2C A4 06                CALL_abs_imm1          $A42C (apply_farm_food) {bytecode}, $06
 >$A58E  CF                         RETURN

; ============================================================
; sub $A58F   (frame_off=+0, body @ $A594)
; ============================================================
  $A594  A5 AC 7A                   BYTE_LOADL_abs         $7AAC (cur_officer_count)
  $A597  5A                         LOADR_qimm   ; inline operand = 10
  $A598  B5                         MULT
  $A599  B3                         PUSHL
  $A59A  0C                         LOADL_quick   ; inline operand = 12
  $A59B  76                         ADD_qimm   ; inline operand = 6
  $A59C  B0                         DEREF
  $A59D  B4                         POPR
  $A59E  C6                         UCMPLT
  $A59F  D8 A7 A5                   JUMPF_abs              $A5A7
  $A5A2  3C                         PUSH_quick   ; inline operand = 12
  $A5A3  E9 4A A4 02                CALL_abs_imm1          $A44A (ai_make_weapons) {bytecode}, $02
 >$A5A7  A4 AE 7A                   LOADL_abs              $7AAE (cur_men_total)
  $A5AA  5A                         LOADR_qimm   ; inline operand = 10
  $A5AB  B8                         UDIV
  $A5AC  B3                         PUSHL
  $A5AD  0C                         LOADL_quick   ; inline operand = 12
  $A5AE  78                         ADD_qimm   ; inline operand = 8
  $A5AF  B0                         DEREF
  $A5B0  B4                         POPR
  $A5B1  C6                         UCMPLT
  $A5B2  D8 BA A5                   JUMPF_abs              $A5BA
  $A5B5  3C                         PUSH_quick   ; inline operand = 12
  $A5B6  E9 F2 A4 02                CALL_abs_imm1          $A4F2 (ai_get_food) {bytecode}, $02
 >$A5BA  CF                         RETURN

; ============================================================
; sub $A5BB   (frame_off=-11, body @ $A5C0)
; ============================================================
  $A5C0  A4 AE 7A                   LOADL_abs              $7AAE (cur_men_total)
  $A5C3  5A                         LOADR_qimm   ; inline operand = 10
  $A5C4  B8                         UDIV
  $A5C5  D2                         LSHIFT1
  $A5C6  B3                         PUSHL
  $A5C7  0C                         LOADL_quick   ; inline operand = 12
  $A5C8  78                         ADD_qimm   ; inline operand = 8
  $A5C9  B0                         DEREF
  $A5CA  B4                         POPR
  $A5CB  C9                         UCMPGE
  $A5CC  D8 07 A6                   JUMPF_abs              $A607
  $A5CF  8D 32                      BYTE_PUSH_imm1         +50
  $A5D1  E9 97 DC 02                CALL_abs_imm1          $DC97 (roll_percent) {bytecode}, $02
  $A5D5  D8 07 A6                   JUMPF_abs              $A607
  $A5D8  0C                         LOADL_quick   ; inline operand = 12
  $A5D9  8F 16                      BYTE_ADD_imm1          +22
  $A5DB  B0                         DEREF
  $A5DC  D8 E9 A5                   JUMPF_abs              $A5E9
  $A5DF  0C                         LOADL_quick   ; inline operand = 12
  $A5E0  8F 12                      BYTE_ADD_imm1          +18
  $A5E2  D3                         BYTE_DEREF
  $A5E3  8B 28                      BYTE_LOADR_imm1        +40
  $A5E5  C9                         UCMPGE
  $A5E6  D7 6C A6                   JUMPT_abs              $A66C
 >$A5E9  0C                         LOADL_quick   ; inline operand = 12
  $A5EA  78                         ADD_qimm   ; inline operand = 8
  $A5EB  B0                         DEREF
  $A5EC  53                         LOADR_qimm   ; inline operand = 3
  $A5ED  BE                         URSHIFT
  $A5EE  2A                         STORE_quick   ; inline operand = 10
  $A5EF  3A                         PUSH_quick   ; inline operand = 10
  $A5F0  3C                         PUSH_quick   ; inline operand = 12
  $A5F1  8E D0 A0                   PUSH_imm2              $A0D0
  $A5F4  8E E2 00                   PUSH_imm2              $00E2
  $A5F7  62                         PUSH_qimm   ; inline operand = 2
  $A5F8  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
  $A5FC  3A                         PUSH_quick   ; inline operand = 10
  $A5FD  0C                         LOADL_quick   ; inline operand = 12
  $A5FE  78                         ADD_qimm   ; inline operand = 8
  $A5FF  B3                         PUSHL
  $A600  E9 75 E1 04                CALL_abs_imm1          $E175 (sub_word_saturating) {bytecode}, $04
  $A604  D6 6C A6                   JUMP_abs               $A66C
 >$A607  AC 50 9A                   CALL_abs               $9A50 (random_ready_officer) {native}
  $A60A  2B                         STORE_quick   ; inline operand = 11
  $A60B  D7 0F A6                   JUMPT_abs              $A60F
  $A60E  CF                         RETURN
 >$A60F  0C                         LOADL_quick   ; inline operand = 12
  $A610  7F                         ADD_qimm   ; inline operand = 15
  $A611  29                         STORE_quick   ; inline operand = 9
  $A612  89 64                      BYTE_LOADL_imm1        +100
  $A614  A2 F9 FF                   BYTE_STORE_far         $FFF9
  $A617  40                         LOADL_qimm   ; inline operand = 0
  $A618  85 F5                      STORE_near             $F5
  $A61A  09                         LOADL_quick   ; inline operand = 9
  $A61B  72                         ADD_qimm   ; inline operand = 2
  $A61C  D3                         BYTE_DEREF
  $A61D  8B 32                      BYTE_LOADR_imm1        +50
  $A61F  C6                         UCMPLT
  $A620  D8 29 A6                   JUMPF_abs              $A629
  $A623  42                         LOADL_qimm   ; inline operand = 2
  $A624  85 F5                      STORE_near             $F5
  $A626  D6 4F A6                   JUMP_abs               $A64F
 >$A629  40                         LOADL_qimm   ; inline operand = 0
  $A62A  85 F7                      STORE_near             $F7
 >$A62C  09                         LOADL_quick   ; inline operand = 9
  $A62D  D3                         BYTE_DEREF
  $A62E  B3                         PUSHL
  $A62F  A0 F9 FF                   BYTE_LOADL_far         $FFF9
  $A632  B4                         POPR
  $A633  C8                         UCMPGT
  $A634  D8 40 A6                   JUMPF_abs              $A640
  $A637  81 F7                      LOADL_near             $F7
  $A639  85 F5                      STORE_near             $F5
  $A63B  09                         LOADL_quick   ; inline operand = 9
  $A63C  D3                         BYTE_DEREF
  $A63D  A2 F9 FF                   BYTE_STORE_far         $FFF9
 >$A640  09                         LOADL_quick   ; inline operand = 9
  $A641  D0                         INC
  $A642  29                         STORE_quick   ; inline operand = 9
  $A643  81 F7                      LOADL_near             $F7
  $A645  D0                         INC
  $A646  85 F7                      STORE_near             $F7
  $A648  81 F7                      LOADL_near             $F7
  $A64A  53                         LOADR_qimm   ; inline operand = 3
  $A64B  C6                         UCMPLT
  $A64C  D7 2C A6                   JUMPT_abs              $A62C
 >$A64F  87 F5                      PUSH_near              $F5
  $A651  0C                         LOADL_quick   ; inline operand = 12
  $A652  7F                         ADD_qimm   ; inline operand = 15
  $A653  B3                         PUSHL
  $A654  3B                         PUSH_quick   ; inline operand = 11
  $A655  8E 03 A0                   PUSH_imm2              $A003 (ai_turn_entry)
  $A658  8E E2 00                   PUSH_imm2              $00E2
  $A65B  62                         PUSH_qimm   ; inline operand = 2
  $A65C  E9 18 C1 0C                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0C
  $A660  62                         PUSH_qimm   ; inline operand = 2
  $A661  3B                         PUSH_quick   ; inline operand = 11
  $A662  E9 51 8C 04                CALL_abs_imm1          $8C51 (apply_command_exp) {native}, $04
  $A666  62                         PUSH_qimm   ; inline operand = 2
  $A667  3B                         PUSH_quick   ; inline operand = 11
  $A668  E9 89 8C 04                CALL_abs_imm1          $8C89 (apply_command_body) {native}, $04
 >$A66C  CF                         RETURN

; ============================================================
; sub $A66D   (frame_off=-10, body @ $A672)
; ============================================================
  $A672  3C                         PUSH_quick   ; inline operand = 12
  $A673  E9 81 D0 02                CALL_abs_imm1          $D081 (sub_matches_player) {bytecode}, $02
  $A677  D8 89 A6                   JUMPF_abs              $A689
  $A67A  A5 F9 71                   BYTE_LOADL_abs         $71F9 (difficulty)
  $A67D  5F                         LOADR_qimm   ; inline operand = 15
  $A67E  B5                         MULT
  $A67F  B3                         PUSHL
  $A680  E9 97 DC 02                CALL_abs_imm1          $DC97 (roll_percent) {bytecode}, $02
  $A684  D8 89 A6                   JUMPF_abs              $A689
  $A687  40                         LOADL_qimm   ; inline operand = 0
  $A688  CF                         RETURN
 >$A689  A4 AE 7A                   LOADL_abs              $7AAE (cur_men_total)
  $A68C  5A                         LOADR_qimm   ; inline operand = 10
  $A68D  B8                         UDIV
  $A68E  B3                         PUSHL
  $A68F  0C                         LOADL_quick   ; inline operand = 12
  $A690  78                         ADD_qimm   ; inline operand = 8
  $A691  B0                         DEREF
  $A692  B4                         POPR
  $A693  C6                         UCMPLT
  $A694  D8 99 A6                   JUMPF_abs              $A699
  $A697  40                         LOADL_qimm   ; inline operand = 0
  $A698  CF                         RETURN
 >$A699  40                         LOADL_qimm   ; inline operand = 0
  $A69A  2B                         STORE_quick   ; inline operand = 11
  $A69B  8A 64 7A                   LOADL_imm2             $7A64 (battle_ui_arg)
  $A69E  2A                         STORE_quick   ; inline operand = 10
  $A69F  89 64                      BYTE_LOADL_imm1        +100
  $A6A1  A2 FB FF                   BYTE_STORE_far         $FFFB
  $A6A4  40                         LOADL_qimm   ; inline operand = 0
  $A6A5  D6 CA A6                   JUMP_abs               $A6CA
 >$A6A8  0A                         LOADL_quick   ; inline operand = 10
  $A6A9  B0                         DEREF
  $A6AA  8F 10                      BYTE_ADD_imm1          +16
  $A6AC  D3                         BYTE_DEREF
  $A6AD  A2 FA FF                   BYTE_STORE_far         $FFFA
  $A6B0  A0 FA FF                   BYTE_LOADL_far         $FFFA
  $A6B3  B3                         PUSHL
  $A6B4  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $A6B7  B4                         POPR
  $A6B8  C8                         UCMPGT
  $A6B9  D8 C5 A6                   JUMPF_abs              $A6C5
  $A6BC  0A                         LOADL_quick   ; inline operand = 10
  $A6BD  B0                         DEREF
  $A6BE  2B                         STORE_quick   ; inline operand = 11
  $A6BF  A0 FA FF                   BYTE_LOADL_far         $FFFA
  $A6C2  A2 FB FF                   BYTE_STORE_far         $FFFB
 >$A6C5  0A                         LOADL_quick   ; inline operand = 10
  $A6C6  72                         ADD_qimm   ; inline operand = 2
  $A6C7  2A                         STORE_quick   ; inline operand = 10
  $A6C8  07                         LOADL_quick   ; inline operand = 7
  $A6C9  D0                         INC
 >$A6CA  27                         STORE_quick   ; inline operand = 7
  $A6CB  A5 AC 7A                   BYTE_LOADL_abs         $7AAC (cur_officer_count)
  $A6CE  B3                         PUSHL
  $A6CF  07                         LOADL_quick   ; inline operand = 7
  $A6D0  B4                         POPR
  $A6D1  C6                         UCMPLT
  $A6D2  D7 A8 A6                   JUMPT_abs              $A6A8
  $A6D5  0B                         LOADL_quick   ; inline operand = 11
  $A6D6  D8 E2 A6                   JUMPF_abs              $A6E2
  $A6D9  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $A6DC  8B 64                      BYTE_LOADR_imm1        +100
  $A6DE  C0                         CMPEQ
  $A6DF  D8 E4 A6                   JUMPF_abs              $A6E4
 >$A6E2  40                         LOADL_qimm   ; inline operand = 0
  $A6E3  CF                         RETURN
 >$A6E4  8D 46                      BYTE_PUSH_imm1         +70
  $A6E6  3C                         PUSH_quick   ; inline operand = 12
  $A6E7  8E 0A A2                   PUSH_imm2              $A20A
  $A6EA  8E E2 00                   PUSH_imm2              $00E2
  $A6ED  62                         PUSH_qimm   ; inline operand = 2
  $A6EE  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
  $A6F2  5A                         LOADR_qimm   ; inline operand = 10
  $A6F3  B6                         SDIV
  $A6F4  28                         STORE_quick   ; inline operand = 8
  $A6F5  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $A6F8  B3                         PUSHL
  $A6F9  89 64                      BYTE_LOADL_imm1        +100
  $A6FB  B4                         POPR
  $A6FC  BC                         SUB
  $A6FD  B3                         PUSHL
  $A6FE  0C                         LOADL_quick   ; inline operand = 12
  $A6FF  76                         ADD_qimm   ; inline operand = 6
  $A700  B0                         DEREF
  $A701  18                         LOADR_quick   ; inline operand = 8
  $A702  B8                         UDIV
  $A703  B3                         PUSHL
  $A704  E9 A5 F2 04                CALL_abs_imm1          $F2A5 (min16) {native}, $04
  $A708  A2 FA FF                   BYTE_STORE_far         $FFFA
  $A70B  A0 FA FF                   BYTE_LOADL_far         $FFFA
  $A70E  D7 13 A7                   JUMPT_abs              $A713
  $A711  40                         LOADL_qimm   ; inline operand = 0
  $A712  CF                         RETURN
 >$A713  8D 64                      BYTE_PUSH_imm1         +100
  $A715  A0 FA FF                   BYTE_LOADL_far         $FFFA
  $A718  B3                         PUSHL
  $A719  0B                         LOADL_quick   ; inline operand = 11
  $A71A  8F 10                      BYTE_ADD_imm1          +16
  $A71C  B3                         PUSHL
  $A71D  E9 29 E2 06                CALL_abs_imm1          $E229 (add_byte_clamped) {bytecode}, $06
  $A721  6A                         PUSH_qimm   ; inline operand = 10
  $A722  A0 FA FF                   BYTE_LOADL_far         $FFFA
  $A725  B3                         PUSHL
  $A726  38                         PUSH_quick   ; inline operand = 8
  $A727  E9 3F E1 06                CALL_abs_imm1          $E13F (muldiv) {bytecode}, $06
  $A72B  B3                         PUSHL
  $A72C  A0 FA FF                   BYTE_LOADL_far         $FFFA
  $A72F  B7 26                      LONG                   $26
  $A731  B7 14                      LONG                   $14
  $A733  08                         LOADL_quick   ; inline operand = 8
  $A734  B7 26                      LONG                   $26
  $A736  B7 15                      LONG                   $15
  $A738  B7 01                      LONG                   $01
  $A73A  B7 19 0A 00 00 00          LONG                   $19 $0A $00 $00 $00
  $A740  B7 1E                      LONG                   $1E
  $A742  B7 1D                      LONG                   $1D
  $A744  D8 4B A7                   JUMPF_abs              $A74B
  $A747  41                         LOADL_qimm   ; inline operand = 1
  $A748  D6 4C A7                   JUMP_abs               $A74C
 >$A74B  40                         LOADL_qimm   ; inline operand = 0
 >$A74C  B4                         POPR
  $A74D  BB                         ADD
  $A74E  B3                         PUSHL
  $A74F  0C                         LOADL_quick   ; inline operand = 12
  $A750  76                         ADD_qimm   ; inline operand = 6
  $A751  B3                         PUSHL
  $A752  E9 75 E1 04                CALL_abs_imm1          $E175 (sub_word_saturating) {bytecode}, $04
  $A756  0C                         LOADL_quick   ; inline operand = 12
  $A757  8F 13                      BYTE_ADD_imm1          +19
  $A759  B3                         PUSHL
  $A75A  A0 FA FF                   BYTE_LOADL_far         $FFFA
  $A75D  B3                         PUSHL
  $A75E  6F                         PUSH_qimm   ; inline operand = 15
  $A75F  AA AE 7A                   PUSH_abs               $7AAE (cur_men_total)
  $A762  0C                         LOADL_quick   ; inline operand = 12
  $A763  8F 13                      BYTE_ADD_imm1          +19
  $A765  D3                         BYTE_DEREF
  $A766  B3                         PUSHL
  $A767  E9 CC E1 08                CALL_abs_imm1          $E1CC (blend_pct_clamped100) {bytecode}, $08
  $A76B  D4                         BYTE_POPSTORE
  $A76C  0C                         LOADL_quick   ; inline operand = 12
  $A76D  8F 14                      BYTE_ADD_imm1          +20
  $A76F  B3                         PUSHL
  $A770  A0 FA FF                   BYTE_LOADL_far         $FFFA
  $A773  B3                         PUSHL
  $A774  6F                         PUSH_qimm   ; inline operand = 15
  $A775  AA AE 7A                   PUSH_abs               $7AAE (cur_men_total)
  $A778  0C                         LOADL_quick   ; inline operand = 12
  $A779  8F 14                      BYTE_ADD_imm1          +20
  $A77B  D3                         BYTE_DEREF
  $A77C  B3                         PUSHL
  $A77D  E9 CC E1 08                CALL_abs_imm1          $E1CC (blend_pct_clamped100) {bytecode}, $08
  $A781  D4                         BYTE_POPSTORE
  $A782  8E AC 0D                   PUSH_imm2              $0DAC
  $A785  A0 FA FF                   BYTE_LOADL_far         $FFFA
  $A788  B3                         PUSHL
  $A789  8E AE 7A                   PUSH_imm2              $7AAE (cur_men_total)
  $A78C  E9 63 E1 06                CALL_abs_imm1          $E163 (add_word_clamped) {bytecode}, $06
  $A790  41                         LOADL_qimm   ; inline operand = 1
  $A791  CF                         RETURN

; ============================================================
; sub $A792   (frame_off=-2, body @ $A797)
; ============================================================
  $A797  3C                         PUSH_quick   ; inline operand = 12
  $A798  E9 81 D0 02                CALL_abs_imm1          $D081 (sub_matches_player) {bytecode}, $02
  $A79C  D8 A1 A7                   JUMPF_abs              $A7A1
  $A79F  40                         LOADL_qimm   ; inline operand = 0
  $A7A0  CF                         RETURN
 >$A7A1  8D 32                      BYTE_PUSH_imm1         +50
  $A7A3  E9 97 DC 02                CALL_abs_imm1          $DC97 (roll_percent) {bytecode}, $02
  $A7A7  D8 AC A7                   JUMPF_abs              $A7AC
  $A7AA  40                         LOADL_qimm   ; inline operand = 0
  $A7AB  CF                         RETURN
 >$A7AC  8D 22                      BYTE_PUSH_imm1         +34
  $A7AE  3C                         PUSH_quick   ; inline operand = 12
  $A7AF  8E 0A A2                   PUSH_imm2              $A20A
  $A7B2  8E E2 00                   PUSH_imm2              $00E2
  $A7B5  62                         PUSH_qimm   ; inline operand = 2
  $A7B6  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
  $A7BA  5A                         LOADR_qimm   ; inline operand = 10
  $A7BB  B6                         SDIV
  $A7BC  2B                         STORE_quick   ; inline operand = 11
  $A7BD  0B                         LOADL_quick   ; inline operand = 11
  $A7BE  8B 14                      BYTE_LOADR_imm1        +20
  $A7C0  B5                         MULT
  $A7C1  B3                         PUSHL
  $A7C2  0C                         LOADL_quick   ; inline operand = 12
  $A7C3  76                         ADD_qimm   ; inline operand = 6
  $A7C4  B0                         DEREF
  $A7C5  B4                         POPR
  $A7C6  C6                         UCMPLT
  $A7C7  D7 D4 A7                   JUMPT_abs              $A7D4
  $A7CA  0C                         LOADL_quick   ; inline operand = 12
  $A7CB  8F 13                      BYTE_ADD_imm1          +19
  $A7CD  D3                         BYTE_DEREF
  $A7CE  8B 64                      BYTE_LOADR_imm1        +100
  $A7D0  C9                         UCMPGE
  $A7D1  D8 D6 A7                   JUMPF_abs              $A7D6
 >$A7D4  40                         LOADL_qimm   ; inline operand = 0
  $A7D5  CF                         RETURN
 >$A7D6  3C                         PUSH_quick   ; inline operand = 12
  $A7D7  8E 29 A0                   PUSH_imm2              $A029
  $A7DA  8E F0 00                   PUSH_imm2              $00F0
  $A7DD  62                         PUSH_qimm   ; inline operand = 2
  $A7DE  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $A7E2  52                         LOADR_qimm   ; inline operand = 2
  $A7E3  DA                         AND
  $A7E4  D7 FB A7                   JUMPT_abs              $A7FB
  $A7E7  A5 F9 71                   BYTE_LOADL_abs         $71F9 (difficulty)
  $A7EA  5A                         LOADR_qimm   ; inline operand = 10
  $A7EB  B5                         MULT
  $A7EC  B3                         PUSHL
  $A7ED  89 64                      BYTE_LOADL_imm1        +100
  $A7EF  B4                         POPR
  $A7F0  BC                         SUB
  $A7F1  B3                         PUSHL
  $A7F2  E9 97 DC 02                CALL_abs_imm1          $DC97 (roll_percent) {bytecode}, $02
  $A7F6  D8 FB A7                   JUMPF_abs              $A7FB
  $A7F9  40                         LOADL_qimm   ; inline operand = 0
  $A7FA  CF                         RETURN
 >$A7FB  8D 64                      BYTE_PUSH_imm1         +100
  $A7FD  AA AE 7A                   PUSH_abs               $7AAE (cur_men_total)
  $A800  8D 14                      BYTE_PUSH_imm1         +20
  $A802  8D 32                      BYTE_PUSH_imm1         +50
  $A804  E9 3F E1 06                CALL_abs_imm1          $E13F (muldiv) {bytecode}, $06
  $A808  B3                         PUSHL
  $A809  0C                         LOADL_quick   ; inline operand = 12
  $A80A  8F 13                      BYTE_ADD_imm1          +19
  $A80C  B3                         PUSHL
  $A80D  E9 29 E2 06                CALL_abs_imm1          $E229 (add_byte_clamped) {bytecode}, $06
  $A811  0B                         LOADL_quick   ; inline operand = 11
  $A812  8B 14                      BYTE_LOADR_imm1        +20
  $A814  B5                         MULT
  $A815  D8 1C A8                   JUMPF_abs              $A81C
  $A818  41                         LOADL_qimm   ; inline operand = 1
  $A819  D6 1D A8                   JUMP_abs               $A81D
 >$A81C  40                         LOADL_qimm   ; inline operand = 0
 >$A81D  B3                         PUSHL
  $A81E  6A                         PUSH_qimm   ; inline operand = 10
  $A81F  8D 14                      BYTE_PUSH_imm1         +20
  $A821  3B                         PUSH_quick   ; inline operand = 11
  $A822  E9 3F E1 06                CALL_abs_imm1          $E13F (muldiv) {bytecode}, $06
  $A826  B4                         POPR
  $A827  BC                         SUB
  $A828  B3                         PUSHL
  $A829  0C                         LOADL_quick   ; inline operand = 12
  $A82A  76                         ADD_qimm   ; inline operand = 6
  $A82B  B3                         PUSHL
  $A82C  E9 75 E1 04                CALL_abs_imm1          $E175 (sub_word_saturating) {bytecode}, $04
  $A830  41                         LOADL_qimm   ; inline operand = 1
  $A831  CF                         RETURN

; ============================================================
; sub $A832   (frame_off=-6, body @ $A837)
; ============================================================
  $A837  3C                         PUSH_quick   ; inline operand = 12
  $A838  E9 81 D0 02                CALL_abs_imm1          $D081 (sub_matches_player) {bytecode}, $02
  $A83C  D8 41 A8                   JUMPF_abs              $A841
  $A83F  40                         LOADL_qimm   ; inline operand = 0
  $A840  CF                         RETURN
 >$A841  3C                         PUSH_quick   ; inline operand = 12
  $A842  8E 29 A0                   PUSH_imm2              $A029
  $A845  8E F0 00                   PUSH_imm2              $00F0
  $A848  62                         PUSH_qimm   ; inline operand = 2
  $A849  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $A84D  51                         LOADR_qimm   ; inline operand = 1
  $A84E  DA                         AND
  $A84F  D7 66 A8                   JUMPT_abs              $A866
  $A852  A5 F9 71                   BYTE_LOADL_abs         $71F9 (difficulty)
  $A855  5A                         LOADR_qimm   ; inline operand = 10
  $A856  B5                         MULT
  $A857  B3                         PUSHL
  $A858  89 64                      BYTE_LOADL_imm1        +100
  $A85A  B4                         POPR
  $A85B  BC                         SUB
  $A85C  B3                         PUSHL
  $A85D  E9 97 DC 02                CALL_abs_imm1          $DC97 (roll_percent) {bytecode}, $02
  $A861  D8 66 A8                   JUMPF_abs              $A866
  $A864  40                         LOADL_qimm   ; inline operand = 0
  $A865  CF                         RETURN
 >$A866  8E F0 0A                   PUSH_imm2              $0AF0
  $A869  3C                         PUSH_quick   ; inline operand = 12
  $A86A  8E 0A A2                   PUSH_imm2              $A20A
  $A86D  8E E2 00                   PUSH_imm2              $00E2
  $A870  62                         PUSH_qimm   ; inline operand = 2
  $A871  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
  $A875  5A                         LOADR_qimm   ; inline operand = 10
  $A876  B6                         SDIV
  $A877  2A                         STORE_quick   ; inline operand = 10
  $A878  0C                         LOADL_quick   ; inline operand = 12
  $A879  76                         ADD_qimm   ; inline operand = 6
  $A87A  B0                         DEREF
  $A87B  1A                         LOADR_quick   ; inline operand = 10
  $A87C  C6                         UCMPLT
  $A87D  D8 82 A8                   JUMPF_abs              $A882
  $A880  40                         LOADL_qimm   ; inline operand = 0
  $A881  CF                         RETURN
 >$A882  8A 64 7A                   LOADL_imm2             $7A64 (battle_ui_arg)
  $A885  2B                         STORE_quick   ; inline operand = 11
  $A886  40                         LOADL_qimm   ; inline operand = 0
  $A887  D6 AF A8                   JUMP_abs               $A8AF
 >$A88A  0B                         LOADL_quick   ; inline operand = 11
  $A88B  B0                         DEREF
  $A88C  8F 11                      BYTE_ADD_imm1          +17
  $A88E  D3                         BYTE_DEREF
  $A88F  8B 40                      BYTE_LOADR_imm1        +64
  $A891  DA                         AND
  $A892  D7 AA A8                   JUMPT_abs              $A8AA
  $A895  8D 40                      BYTE_PUSH_imm1         +64
  $A897  0B                         LOADL_quick   ; inline operand = 11
  $A898  B0                         DEREF
  $A899  8F 11                      BYTE_ADD_imm1          +17
  $A89B  B4                         POPR
  $A89C  B3                         PUSHL
  $A89D  D3                         BYTE_DEREF
  $A89E  DB                         OR
  $A89F  D4                         BYTE_POPSTORE
  $A8A0  3A                         PUSH_quick   ; inline operand = 10
  $A8A1  0C                         LOADL_quick   ; inline operand = 12
  $A8A2  76                         ADD_qimm   ; inline operand = 6
  $A8A3  B3                         PUSHL
  $A8A4  E9 75 E1 04                CALL_abs_imm1          $E175 (sub_word_saturating) {bytecode}, $04
  $A8A8  41                         LOADL_qimm   ; inline operand = 1
  $A8A9  CF                         RETURN
 >$A8AA  0B                         LOADL_quick   ; inline operand = 11
  $A8AB  72                         ADD_qimm   ; inline operand = 2
  $A8AC  2B                         STORE_quick   ; inline operand = 11
  $A8AD  09                         LOADL_quick   ; inline operand = 9
  $A8AE  D0                         INC
 >$A8AF  29                         STORE_quick   ; inline operand = 9
  $A8B0  A5 AC 7A                   BYTE_LOADL_abs         $7AAC (cur_officer_count)
  $A8B3  B3                         PUSHL
  $A8B4  09                         LOADL_quick   ; inline operand = 9
  $A8B5  B4                         POPR
  $A8B6  C6                         UCMPLT
  $A8B7  D7 8A A8                   JUMPT_abs              $A88A
  $A8BA  40                         LOADL_qimm   ; inline operand = 0
  $A8BB  CF                         RETURN

; ============================================================
; sub $A8BC   (frame_off=-8, body @ $A8C1)
; ============================================================
  $A8C1  3C                         PUSH_quick   ; inline operand = 12
  $A8C2  E9 81 D0 02                CALL_abs_imm1          $D081 (sub_matches_player) {bytecode}, $02
  $A8C6  D8 D8 A8                   JUMPF_abs              $A8D8
  $A8C9  A5 F9 71                   BYTE_LOADL_abs         $71F9 (difficulty)
  $A8CC  5F                         LOADR_qimm   ; inline operand = 15
  $A8CD  B5                         MULT
  $A8CE  B3                         PUSHL
  $A8CF  E9 97 DC 02                CALL_abs_imm1          $DC97 (roll_percent) {bytecode}, $02
  $A8D3  D8 D8 A8                   JUMPF_abs              $A8D8
  $A8D6  40                         LOADL_qimm   ; inline operand = 0
  $A8D7  CF                         RETURN
 >$A8D8  8D 14                      BYTE_PUSH_imm1         +20
  $A8DA  E9 97 DC 02                CALL_abs_imm1          $DC97 (roll_percent) {bytecode}, $02
  $A8DE  D8 43 A9                   JUMPF_abs              $A943
  $A8E1  8A 64 7A                   LOADL_imm2             $7A64 (battle_ui_arg)
  $A8E4  2A                         STORE_quick   ; inline operand = 10
  $A8E5  A5 AC 7A                   BYTE_LOADL_abs         $7AAC (cur_officer_count)
  $A8E8  B3                         PUSHL
  $A8E9  6A                         PUSH_qimm   ; inline operand = 10
  $A8EA  3C                         PUSH_quick   ; inline operand = 12
  $A8EB  8E 0A A2                   PUSH_imm2              $A20A
  $A8EE  8E E2 00                   PUSH_imm2              $00E2
  $A8F1  62                         PUSH_qimm   ; inline operand = 2
  $A8F2  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
  $A8F6  B4                         POPR
  $A8F7  B5                         MULT
  $A8F8  28                         STORE_quick   ; inline operand = 8
  $A8F9  08                         LOADL_quick   ; inline operand = 8
  $A8FA  8F 64                      BYTE_ADD_imm1          +100
  $A8FC  B3                         PUSHL
  $A8FD  0C                         LOADL_quick   ; inline operand = 12
  $A8FE  76                         ADD_qimm   ; inline operand = 6
  $A8FF  B0                         DEREF
  $A900  B4                         POPR
  $A901  C6                         UCMPLT
  $A902  D8 07 A9                   JUMPF_abs              $A907
  $A905  40                         LOADL_qimm   ; inline operand = 0
  $A906  CF                         RETURN
 >$A907  40                         LOADL_qimm   ; inline operand = 0
  $A908  D6 35 A9                   JUMP_abs               $A935
 >$A90B  8D 64                      BYTE_PUSH_imm1         +100
  $A90D  3C                         PUSH_quick   ; inline operand = 12
  $A90E  8E E4 A1                   PUSH_imm2              $A1E4
  $A911  8E E2 00                   PUSH_imm2              $00E2
  $A914  62                         PUSH_qimm   ; inline operand = 2
  $A915  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $A919  B3                         PUSHL
  $A91A  0A                         LOADL_quick   ; inline operand = 10
  $A91B  B0                         DEREF
  $A91C  7D                         ADD_qimm   ; inline operand = 13
  $A91D  B3                         PUSHL
  $A91E  E9 29 E2 06                CALL_abs_imm1          $E229 (add_byte_clamped) {bytecode}, $06
  $A922  0A                         LOADL_quick   ; inline operand = 10
  $A923  B0                         DEREF
  $A924  76                         ADD_qimm   ; inline operand = 6
  $A925  D3                         BYTE_DEREF
  $A926  B3                         PUSHL
  $A927  6A                         PUSH_qimm   ; inline operand = 10
  $A928  0A                         LOADL_quick   ; inline operand = 10
  $A929  B0                         DEREF
  $A92A  75                         ADD_qimm   ; inline operand = 5
  $A92B  B3                         PUSHL
  $A92C  E9 29 E2 06                CALL_abs_imm1          $E229 (add_byte_clamped) {bytecode}, $06
  $A930  0A                         LOADL_quick   ; inline operand = 10
  $A931  72                         ADD_qimm   ; inline operand = 2
  $A932  2A                         STORE_quick   ; inline operand = 10
  $A933  0B                         LOADL_quick   ; inline operand = 11
  $A934  D0                         INC
 >$A935  2B                         STORE_quick   ; inline operand = 11
  $A936  A5 AC 7A                   BYTE_LOADL_abs         $7AAC (cur_officer_count)
  $A939  B3                         PUSHL
  $A93A  0B                         LOADL_quick   ; inline operand = 11
  $A93B  B4                         POPR
  $A93C  C6                         UCMPLT
  $A93D  D7 0B A9                   JUMPT_abs              $A90B
  $A940  D6 72 A9                   JUMP_abs               $A972
 >$A943  AC 76 9A                   CALL_abs               $9A76 (highest_loyalty_officer) {native}
  $A946  29                         STORE_quick   ; inline operand = 9
  $A947  09                         LOADL_quick   ; inline operand = 9
  $A948  7D                         ADD_qimm   ; inline operand = 13
  $A949  D3                         BYTE_DEREF
  $A94A  8B 46                      BYTE_LOADR_imm1        +70
  $A94C  C8                         UCMPGT
  $A94D  D8 52 A9                   JUMPF_abs              $A952
  $A950  40                         LOADL_qimm   ; inline operand = 0
  $A951  CF                         RETURN
 >$A952  8D 64                      BYTE_PUSH_imm1         +100
  $A954  0C                         LOADL_quick   ; inline operand = 12
  $A955  76                         ADD_qimm   ; inline operand = 6
  $A956  B0                         DEREF
  $A957  5A                         LOADR_qimm   ; inline operand = 10
  $A958  B8                         UDIV
  $A959  B3                         PUSHL
  $A95A  E9 A5 F2 04                CALL_abs_imm1          $F2A5 (min16) {native}, $04
  $A95E  28                         STORE_quick   ; inline operand = 8
  $A95F  08                         LOADL_quick   ; inline operand = 8
  $A960  D7 65 A9                   JUMPT_abs              $A965
  $A963  40                         LOADL_qimm   ; inline operand = 0
  $A964  CF                         RETURN
 >$A965  38                         PUSH_quick   ; inline operand = 8
  $A966  39                         PUSH_quick   ; inline operand = 9
  $A967  8E 69 A0                   PUSH_imm2              $A069
  $A96A  8E E2 00                   PUSH_imm2              $00E2
  $A96D  62                         PUSH_qimm   ; inline operand = 2
  $A96E  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
 >$A972  38                         PUSH_quick   ; inline operand = 8
  $A973  0C                         LOADL_quick   ; inline operand = 12
  $A974  76                         ADD_qimm   ; inline operand = 6
  $A975  B3                         PUSHL
  $A976  E9 75 E1 04                CALL_abs_imm1          $E175 (sub_word_saturating) {bytecode}, $04
  $A97A  41                         LOADL_qimm   ; inline operand = 1
  $A97B  CF                         RETURN

; ============================================================
; sub $A97C   (frame_off=-85, body @ $A981)
; ============================================================
  $A981  0C                         LOADL_quick   ; inline operand = 12
  $A982  8F 16                      BYTE_ADD_imm1          +22
  $A984  B0                         DEREF
  $A985  8F 11                      BYTE_ADD_imm1          +17
  $A987  D3                         BYTE_DEREF
  $A988  8B 3F                      BYTE_LOADR_imm1        +63
  $A98A  DA                         AND
  $A98B  53                         LOADR_qimm   ; inline operand = 3
  $A98C  C0                         CMPEQ
  $A98D  D7 9F A9                   JUMPT_abs              $A99F
  $A990  0C                         LOADL_quick   ; inline operand = 12
  $A991  8F 16                      BYTE_ADD_imm1          +22
  $A993  B0                         DEREF
  $A994  8F 11                      BYTE_ADD_imm1          +17
  $A996  D3                         BYTE_DEREF
  $A997  8B 3F                      BYTE_LOADR_imm1        +63
  $A999  DA                         AND
  $A99A  D8 9F A9                   JUMPF_abs              $A99F
  $A99D  40                         LOADL_qimm   ; inline operand = 0
  $A99E  CF                         RETURN
 >$A99F  3C                         PUSH_quick   ; inline operand = 12
  $A9A0  8E 03 A0                   PUSH_imm2              $A003 (ai_turn_entry)
  $A9A3  8E F0 00                   PUSH_imm2              $00F0
  $A9A6  62                         PUSH_qimm   ; inline operand = 2
  $A9A7  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $A9AB  55                         LOADR_qimm   ; inline operand = 5
  $A9AC  B5                         MULT
  $A9AD  B3                         PUSHL
  $A9AE  A5 AC 7A                   BYTE_LOADL_abs         $7AAC (cur_officer_count)
  $A9B1  B4                         POPR
  $A9B2  C9                         UCMPGE
  $A9B3  D8 B8 A9                   JUMPF_abs              $A9B8
  $A9B6  40                         LOADL_qimm   ; inline operand = 0
  $A9B7  CF                         RETURN
 >$A9B8  DE B8 FF                   LEAL_far               $FFB8
  $A9BB  85 B4                      STORE_near             $B4
  $A9BD  8E F3 D2                   PUSH_imm2              $D2F3 (officer_next2)
  $A9C0  DE B8 FF                   LEAL_far               $FFB8
  $A9C3  B3                         PUSHL
  $A9C4  3C                         PUSH_quick   ; inline operand = 12
  $A9C5  E9 5B D4 06                CALL_abs_imm1          $D45B (build_officer_list) {bytecode}, $06
  $A9C9  85 B0                      STORE_near             $B0
  $A9CB  81 B0                      LOADL_near             $B0
  $A9CD  50                         LOADR_qimm   ; inline operand = 0
  $A9CE  C7                         UCMPLE
  $A9CF  D8 D4 A9                   JUMPF_abs              $A9D4
  $A9D2  40                         LOADL_qimm   ; inline operand = 0
  $A9D3  CF                         RETURN
 >$A9D4  40                         LOADL_qimm   ; inline operand = 0
  $A9D5  85 B6                      STORE_near             $B6
  $A9D7  0C                         LOADL_quick   ; inline operand = 12
  $A9D8  8F 16                      BYTE_ADD_imm1          +22
  $A9DA  B0                         DEREF
  $A9DB  8F 11                      BYTE_ADD_imm1          +17
  $A9DD  D3                         BYTE_DEREF
  $A9DE  8B 3F                      BYTE_LOADR_imm1        +63
  $A9E0  DA                         AND
  $A9E1  50                         LOADR_qimm   ; inline operand = 0
  $A9E2  C0                         CMPEQ
  $A9E3  85 AC                      STORE_near             $AC
  $A9E5  89 64                      BYTE_LOADL_imm1        +100
  $A9E7  A2 B3 FF                   BYTE_STORE_far         $FFB3
  $A9EA  40                         LOADL_qimm   ; inline operand = 0
  $A9EB  85 AE                      STORE_near             $AE
  $A9ED  D6 4D AA                   JUMP_abs               $AA4D
 >$A9F0  81 B4                      LOADL_near             $B4
  $A9F2  B0                         DEREF
  $A9F3  B3                         PUSHL
  $A9F4  E9 8C D1 02                CALL_abs_imm1          $D18C (get_char_field23) {bytecode}, $02
  $A9F8  A2 B2 FF                   BYTE_STORE_far         $FFB2
  $A9FB  61                         PUSH_qimm   ; inline operand = 1
  $A9FC  DE AB FF                   LEAL_far               $FFAB
  $A9FF  B3                         PUSHL
  $AA00  81 B4                      LOADL_near             $B4
  $AA02  B0                         DEREF
  $AA03  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $AA06  BC                         SUB
  $AA07  8B 12                      BYTE_LOADR_imm1        +18
  $AA09  B8                         UDIV
  $AA0A  8B 18                      BYTE_LOADR_imm1        +24
  $AA0C  B5                         MULT
  $AA0D  8C 17 80                   LOADR_imm2             $8017
  $AA10  BB                         ADD
  $AA11  B3                         PUSHL
  $AA12  8E FB 00                   PUSH_imm2              $00FB
  $AA15  61                         PUSH_qimm   ; inline operand = 1
  $AA16  E9 DC F2 0A                CALL_abs_imm1          $F2DC (memcpy_banked) {native}, $0A
  $AA1A  81 AC                      LOADL_near             $AC
  $AA1C  D8 29 AA                   JUMPF_abs              $AA29
  $AA1F  A0 AB FF                   BYTE_LOADL_far         $FFAB
  $AA22  8C 80 00                   LOADR_imm2             $0080
  $AA25  DA                         AND
  $AA26  D8 40 AA                   JUMPF_abs              $AA40
 >$AA29  A0 B3 FF                   BYTE_LOADL_far         $FFB3
  $AA2C  B3                         PUSHL
  $AA2D  A0 B2 FF                   BYTE_LOADL_far         $FFB2
  $AA30  B4                         POPR
  $AA31  C6                         UCMPLT
  $AA32  D8 40 AA                   JUMPF_abs              $AA40
  $AA35  81 B4                      LOADL_near             $B4
  $AA37  B0                         DEREF
  $AA38  85 B6                      STORE_near             $B6
  $AA3A  A0 B2 FF                   BYTE_LOADL_far         $FFB2
  $AA3D  A2 B3 FF                   BYTE_STORE_far         $FFB3
 >$AA40  81 AE                      LOADL_near             $AE
  $AA42  D0                         INC
  $AA43  85 AE                      STORE_near             $AE
  $AA45  D1                         DEC
  $AA46  81 B4                      LOADL_near             $B4
  $AA48  72                         ADD_qimm   ; inline operand = 2
  $AA49  85 B4                      STORE_near             $B4
  $AA4B  8F FE                      BYTE_ADD_imm1          -2
 >$AA4D  81 AE                      LOADL_near             $AE
  $AA4F  83 B0                      LOADR_near             $B0
  $AA51  C6                         UCMPLT
  $AA52  D7 F0 A9                   JUMPT_abs              $A9F0
  $AA55  81 B6                      LOADL_near             $B6
  $AA57  D7 5C AA                   JUMPT_abs              $AA5C
  $AA5A  40                         LOADL_qimm   ; inline operand = 0
  $AA5B  CF                         RETURN
 >$AA5C  87 B6                      PUSH_near              $B6
  $AA5E  0C                         LOADL_quick   ; inline operand = 12
  $AA5F  8F 16                      BYTE_ADD_imm1          +22
  $AA61  B0                         DEREF
  $AA62  B3                         PUSHL
  $AA63  8E 5D A2                   PUSH_imm2              $A25D
  $AA66  8E E2 00                   PUSH_imm2              $00E2
  $AA69  62                         PUSH_qimm   ; inline operand = 2
  $AA6A  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
  $AA6E  D7 73 AA                   JUMPT_abs              $AA73
  $AA71  41                         LOADL_qimm   ; inline operand = 1
  $AA72  CF                         RETURN
 >$AA73  81 B6                      LOADL_near             $B6
  $AA75  73                         ADD_qimm   ; inline operand = 3
  $AA76  B3                         PUSHL
  $AA77  3C                         PUSH_quick   ; inline operand = 12
  $AA78  E9 FD CF 02                CALL_abs_imm1          $CFFD (subordinate_field3) {bytecode}, $02
  $AA7C  D4                         BYTE_POPSTORE
  $AA7D  81 B6                      LOADL_near             $B6
  $AA7F  8F 11                      BYTE_ADD_imm1          +17
  $AA81  D3                         BYTE_DEREF
  $AA82  8B 3F                      BYTE_LOADR_imm1        +63
  $AA84  DA                         AND
  $AA85  8B 37                      BYTE_LOADR_imm1        +55
  $AA87  C0                         CMPEQ
  $AA88  D7 99 AA                   JUMPT_abs              $AA99
  $AA8B  81 B6                      LOADL_near             $B6
  $AA8D  8F 11                      BYTE_ADD_imm1          +17
  $AA8F  D3                         BYTE_DEREF
  $AA90  8B 3F                      BYTE_LOADR_imm1        +63
  $AA92  DA                         AND
  $AA93  8B 21                      BYTE_LOADR_imm1        +33
  $AA95  C0                         CMPEQ
  $AA96  D8 A7 AA                   JUMPF_abs              $AAA7
 >$AA99  81 B6                      LOADL_near             $B6
  $AA9B  7D                         ADD_qimm   ; inline operand = 13
  $AA9C  B3                         PUSHL
  $AA9D  66                         PUSH_qimm   ; inline operand = 6
  $AA9E  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $AAA2  8F 1E                      BYTE_ADD_imm1          +30
  $AAA4  D6 B7 AA                   JUMP_abs               $AAB7
 >$AAA7  81 B6                      LOADL_near             $B6
  $AAA9  7D                         ADD_qimm   ; inline operand = 13
  $AAAA  B3                         PUSHL
  $AAAB  A5 F9 71                   BYTE_LOADL_abs         $71F9 (difficulty)
  $AAAE  B3                         PUSHL
  $AAAF  66                         PUSH_qimm   ; inline operand = 6
  $AAB0  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $AAB4  7F                         ADD_qimm   ; inline operand = 15
  $AAB5  B4                         POPR
  $AAB6  BC                         SUB
 >$AAB7  D4                         BYTE_POPSTORE
  $AAB8  87 B6                      PUSH_near              $B6
  $AABA  3C                         PUSH_quick   ; inline operand = 12
  $AABB  3C                         PUSH_quick   ; inline operand = 12
  $AABC  E9 7F DA 06                CALL_abs_imm1          $DA7F (list_relink_u2_i0) {bytecode}, $06
  $AAC0  81 AC                      LOADL_near             $AC
  $AAC2  D8 C9 AA                   JUMPF_abs              $AAC9
  $AAC5  42                         LOADL_qimm   ; inline operand = 2
  $AAC6  D6 CA AA                   JUMP_abs               $AACA
 >$AAC9  45                         LOADL_qimm   ; inline operand = 5
 >$AACA  B3                         PUSHL
  $AACB  87 B6                      PUSH_near              $B6
  $AACD  E9 18 D2 04                CALL_abs_imm1          $D218 (set_officer_type) {bytecode}, $04
  $AAD1  41                         LOADL_qimm   ; inline operand = 1
  $AAD2  CF                         RETURN

; ============================================================
; sub $AAD3   (frame_off=+0, body @ $AAD8)
; ============================================================
  $AAD8  40                         LOADL_qimm   ; inline operand = 0
  $AAD9  A8 CA 79                   STORE_abs              $79CA (map_focus)
  $AADC  CF                         RETURN

; ============================================================
; sub $AADD   (frame_off=-22, body @ $AAE2)
; ============================================================
  $AAE2  0D                         LOADL_quick   ; inline operand = 13
  $AAE3  8F 16                      BYTE_ADD_imm1          +22
  $AAE5  B0                         DEREF
  $AAE6  73                         ADD_qimm   ; inline operand = 3
  $AAE7  D3                         BYTE_DEREF
  $AAE8  8B 12                      BYTE_LOADR_imm1        +18
  $AAEA  B5                         MULT
  $AAEB  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $AAEE  BB                         ADD
  $AAEF  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $AAF2  BC                         SUB
  $AAF3  8B 12                      BYTE_LOADR_imm1        +18
  $AAF5  B8                         UDIV
  $AAF6  B3                         PUSHL
  $AAF7  E9 69 C1 02                CALL_abs_imm1          $C169 {native}, $02
  $AAFB  29                         STORE_quick   ; inline operand = 9
  $AAFC  8D 64                      BYTE_PUSH_imm1         +100
  $AAFE  65                         PUSH_qimm   ; inline operand = 5
  $AAFF  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $AB03  D0                         INC
  $AB04  B3                         PUSHL
  $AB05  0D                         LOADL_quick   ; inline operand = 13
  $AB06  76                         ADD_qimm   ; inline operand = 6
  $AB07  B0                         DEREF
  $AB08  B3                         PUSHL
  $AB09  E9 3F E1 06                CALL_abs_imm1          $E13F (muldiv) {bytecode}, $06
  $AB0D  2B                         STORE_quick   ; inline operand = 11
  $AB0E  0B                         LOADL_quick   ; inline operand = 11
  $AB0F  5A                         LOADR_qimm   ; inline operand = 10
  $AB10  B5                         MULT
  $AB11  B3                         PUSHL
  $AB12  65                         PUSH_qimm   ; inline operand = 5
  $AB13  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $AB17  75                         ADD_qimm   ; inline operand = 5
  $AB18  5A                         LOADR_qimm   ; inline operand = 10
  $AB19  B5                         MULT
  $AB1A  B4                         POPR
  $AB1B  BB                         ADD
  $AB1C  2B                         STORE_quick   ; inline operand = 11
 >$AB1D  61                         PUSH_qimm   ; inline operand = 1
  $AB1E  61                         PUSH_qimm   ; inline operand = 1
  $AB1F  65                         PUSH_qimm   ; inline operand = 5
  $AB20  64                         PUSH_qimm   ; inline operand = 4
  $AB21  65                         PUSH_qimm   ; inline operand = 5
  $AB22  8E A5 A7                   PUSH_imm2              $A7A5
  $AB25  8E F0 00                   PUSH_imm2              $00F0
  $AB28  62                         PUSH_qimm   ; inline operand = 2
  $AB29  E9 18 C1 10                CALL_abs_imm1          $C118 (call_in_bank) {native}, $10
  $AB2D  AC D5 CE                   CALL_abs               $CED5 (msgbox_de4c) {bytecode}
  $AB30  3B                         PUSH_quick   ; inline operand = 11
  $AB31  3C                         PUSH_quick   ; inline operand = 12
  $AB32  E9 F4 8A 04                CALL_abs_imm1          $8AF4 (draw_officer_join_card) {native}, $04
  $AB36  0D                         LOADL_quick   ; inline operand = 13
  $AB37  8F 16                      BYTE_ADD_imm1          +22
  $AB39  B0                         DEREF
  $AB3A  B3                         PUSHL
  $AB3B  E9 B8 D1 02                CALL_abs_imm1          $D1B8 (load_char_record) {bytecode}, $02
  $AB3F  B3                         PUSHL
  $AB40  DE EA FF                   LEAL_far               $FFEA
  $AB43  B3                         PUSHL
  $AB44  E9 7F DD 04                CALL_abs_imm1          $DD7F {native}, $04
  $AB48  AC 15 CF                   CALL_abs               $CF15 (msgbox_de5c) {bytecode}
  $AB4B  0D                         LOADL_quick   ; inline operand = 13
  $AB4C  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $AB4F  BC                         SUB
  $AB50  8B 18                      BYTE_LOADR_imm1        +24
  $AB52  B8                         UDIV
  $AB53  D0                         INC
  $AB54  B3                         PUSHL
  $AB55  DE EA FF                   LEAL_far               $FFEA
  $AB58  B3                         PUSHL
  $AB59  0D                         LOADL_quick   ; inline operand = 13
  $AB5A  8F 16                      BYTE_ADD_imm1          +22
  $AB5C  B0                         DEREF
  $AB5D  73                         ADD_qimm   ; inline operand = 3
  $AB5E  D3                         BYTE_DEREF
  $AB5F  8B 12                      BYTE_LOADR_imm1        +18
  $AB61  B5                         MULT
  $AB62  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $AB65  BB                         ADD
  $AB66  B3                         PUSHL
  $AB67  E9 B8 D1 02                CALL_abs_imm1          $D1B8 (load_char_record) {bytecode}, $02
  $AB6B  B3                         PUSHL
  $AB6C  8E DC B1                   PUSH_imm2              $B1DC (msg_brother_ofprefecture_has_beenordered_to)
  $AB6F  E9 55 CF 08                CALL_abs_imm1          $CF55 (draw_titled_de68) {bytecode}, $08
  $AB73  0D                         LOADL_quick   ; inline operand = 13
  $AB74  A8 CA 79                   STORE_abs              $79CA (map_focus)
  $AB77  61                         PUSH_qimm   ; inline operand = 1
  $AB78  60                         PUSH_qimm   ; inline operand = 0
  $AB79  67                         PUSH_qimm   ; inline operand = 7
  $AB7A  8D 1A                      BYTE_PUSH_imm1         +26
  $AB7C  63                         PUSH_qimm   ; inline operand = 3
  $AB7D  62                         PUSH_qimm   ; inline operand = 2
  $AB7E  8E 86 A4                   PUSH_imm2              $A486
  $AB81  8E F0 00                   PUSH_imm2              $00F0
  $AB84  62                         PUSH_qimm   ; inline operand = 2
  $AB85  E9 18 C1 12                CALL_abs_imm1          $C118 (call_in_bank) {native}, $12
  $AB89  2A                         STORE_quick   ; inline operand = 10
  $AB8A  0A                         LOADL_quick   ; inline operand = 10
  $AB8B  8B FF                      BYTE_LOADR_imm1        -1
  $AB8D  C0                         CMPEQ
  $AB8E  D8 AC AB                   JUMPF_abs              $ABAC
  $AB91  8E 42 A8                   PUSH_imm2              $A842
  $AB94  8E F0 00                   PUSH_imm2              $00F0
  $AB97  62                         PUSH_qimm   ; inline operand = 2
  $AB98  E9 18 C1 06                CALL_abs_imm1          $C118 (call_in_bank) {native}, $06
  $AB9C  AC 15 CF                   CALL_abs               $CF15 (msgbox_de5c) {bytecode}
  $AB9F  8D 17                      BYTE_PUSH_imm1         +23
  $ABA1  69                         PUSH_qimm   ; inline operand = 9
  $ABA2  E9 E9 82 04                CALL_abs_imm1          $82E9 (press_a_prompt) {native}, $04
  $ABA6  AC 15 CF                   CALL_abs               $CF15 (msgbox_de5c) {bytecode}
  $ABA9  D6 1D AB                   JUMP_abs               $AB1D
 >$ABAC  0A                         LOADL_quick   ; inline operand = 10
  $ABAD  51                         LOADR_qimm   ; inline operand = 1
  $ABAE  C0                         CMPEQ
  $ABAF  D8 1E AC                   JUMPF_abs              $AC1E
  $ABB2  AC D3 AA                   CALL_abs               $AAD3 (clear_bribe_flag) {bytecode}
  $ABB5  AC F5 CE                   CALL_abs               $CEF5 (msgbox_de54) {bytecode}
  $ABB8  0D                         LOADL_quick   ; inline operand = 13
  $ABB9  76                         ADD_qimm   ; inline operand = 6
  $ABBA  B0                         DEREF
  $ABBB  1B                         LOADR_quick   ; inline operand = 11
  $ABBC  C9                         UCMPGE
  $ABBD  D8 F5 AB                   JUMPF_abs              $ABF5
  $ABC0  3B                         PUSH_quick   ; inline operand = 11
  $ABC1  0D                         LOADL_quick   ; inline operand = 13
  $ABC2  76                         ADD_qimm   ; inline operand = 6
  $ABC3  B3                         PUSHL
  $ABC4  E9 75 E1 04                CALL_abs_imm1          $E175 (sub_word_saturating) {bytecode}, $04
  $ABC8  8E 0F 27                   PUSH_imm2              $270F
  $ABCB  3B                         PUSH_quick   ; inline operand = 11
  $ABCC  0C                         LOADL_quick   ; inline operand = 12
  $ABCD  76                         ADD_qimm   ; inline operand = 6
  $ABCE  B3                         PUSHL
  $ABCF  E9 63 E1 06                CALL_abs_imm1          $E163 (add_word_clamped) {bytecode}, $06
  $ABD3  65                         PUSH_qimm   ; inline operand = 5
  $ABD4  09                         LOADL_quick   ; inline operand = 9
  $ABD5  8C 6F 72                   LOADR_imm2             $726F
  $ABD8  BB                         ADD
  $ABD9  B3                         PUSHL
  $ABDA  E9 42 E2 04                CALL_abs_imm1          $E242 (sub_byte_saturating) {bytecode}, $04
  $ABDE  8E 49 B2                   PUSH_imm2              $B249 (msg_we_had_no_choice_but)
  $ABE1  E9 8B CF 02                CALL_abs_imm1          $CF8B (draw_label_de6c) {bytecode}, $02
  $ABE5  8E 42 A8                   PUSH_imm2              $A842
  $ABE8  8E F0 00                   PUSH_imm2              $00F0
  $ABEB  62                         PUSH_qimm   ; inline operand = 2
  $ABEC  E9 18 C1 06                CALL_abs_imm1          $C118 (call_in_bank) {native}, $06
  $ABF0  AC D5 CE                   CALL_abs               $CED5 (msgbox_de4c) {bytecode}
  $ABF3  40                         LOADL_qimm   ; inline operand = 0
  $ABF4  CF                         RETURN
 >$ABF5  60                         PUSH_qimm   ; inline operand = 0
  $ABF6  8E 45 A2                   PUSH_imm2              $A245
  $ABF9  8E E2 00                   PUSH_imm2              $00E2
  $ABFC  62                         PUSH_qimm   ; inline operand = 2
  $ABFD  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $AC01  8D 64                      BYTE_PUSH_imm1         +100
  $AC03  65                         PUSH_qimm   ; inline operand = 5
  $AC04  09                         LOADL_quick   ; inline operand = 9
  $AC05  8C 6F 72                   LOADR_imm2             $726F
  $AC08  BB                         ADD
  $AC09  B3                         PUSHL
  $AC0A  E9 29 E2 06                CALL_abs_imm1          $E229 (add_byte_clamped) {bytecode}, $06
  $AC0E  8E 42 A8                   PUSH_imm2              $A842
  $AC11  8E F0 00                   PUSH_imm2              $00F0
  $AC14  62                         PUSH_qimm   ; inline operand = 2
  $AC15  E9 18 C1 06                CALL_abs_imm1          $C118 (call_in_bank) {native}, $06
  $AC19  AC D5 CE                   CALL_abs               $CED5 (msgbox_de4c) {bytecode}
  $AC1C  41                         LOADL_qimm   ; inline operand = 1
  $AC1D  CF                         RETURN
 >$AC1E  AC D3 AA                   CALL_abs               $AAD3 (clear_bribe_flag) {bytecode}
  $AC21  AC F5 CE                   CALL_abs               $CEF5 (msgbox_de54) {bytecode}
  $AC24  8E 82 B2                   PUSH_imm2              $B282 (msg_we_refused_to_pay_the)
  $AC27  E9 8B CF 02                CALL_abs_imm1          $CF8B (draw_label_de6c) {bytecode}, $02
  $AC2B  8D 64                      BYTE_PUSH_imm1         +100
  $AC2D  65                         PUSH_qimm   ; inline operand = 5
  $AC2E  09                         LOADL_quick   ; inline operand = 9
  $AC2F  8C 6F 72                   LOADR_imm2             $726F
  $AC32  BB                         ADD
  $AC33  B3                         PUSHL
  $AC34  E9 29 E2 06                CALL_abs_imm1          $E229 (add_byte_clamped) {bytecode}, $06
  $AC38  8E 42 A8                   PUSH_imm2              $A842
  $AC3B  8E F0 00                   PUSH_imm2              $00F0
  $AC3E  62                         PUSH_qimm   ; inline operand = 2
  $AC3F  E9 18 C1 06                CALL_abs_imm1          $C118 (call_in_bank) {native}, $06
  $AC43  AC D5 CE                   CALL_abs               $CED5 (msgbox_de4c) {bytecode}
  $AC46  41                         LOADL_qimm   ; inline operand = 1
  $AC47  CF                         RETURN

; ============================================================
; sub $AC48   (frame_off=-2, body @ $AC4D)
; ============================================================
  $AC4D  AC 50 9A                   CALL_abs               $9A50 (random_ready_officer) {native}
  $AC50  2B                         STORE_quick   ; inline operand = 11
  $AC51  D7 55 AC                   JUMPT_abs              $AC55
  $AC54  CF                         RETURN
 >$AC55  8D 64                      BYTE_PUSH_imm1         +100
  $AC57  3B                         PUSH_quick   ; inline operand = 11
  $AC58  3C                         PUSH_quick   ; inline operand = 12
  $AC59  8E AC A1                   PUSH_imm2              $A1AC
  $AC5C  8E E2 00                   PUSH_imm2              $00E2
  $AC5F  62                         PUSH_qimm   ; inline operand = 2
  $AC60  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
  $AC64  B3                         PUSHL
  $AC65  0C                         LOADL_quick   ; inline operand = 12
  $AC66  8F 14                      BYTE_ADD_imm1          +20
  $AC68  B3                         PUSHL
  $AC69  E9 29 E2 06                CALL_abs_imm1          $E229 (add_byte_clamped) {bytecode}, $06
  $AC6D  8D 1B                      BYTE_PUSH_imm1         +27
  $AC6F  3B                         PUSH_quick   ; inline operand = 11
  $AC70  E9 51 8C 04                CALL_abs_imm1          $8C51 (apply_command_exp) {native}, $04
  $AC74  CF                         RETURN

; ============================================================
; sub $AC75   (frame_off=+0, body @ $AC7A)
; ============================================================
  $AC7A  0C                         LOADL_quick   ; inline operand = 12
  $AC7B  8F 11                      BYTE_ADD_imm1          +17
  $AC7D  D3                         BYTE_DEREF
  $AC7E  8B 3F                      BYTE_LOADR_imm1        +63
  $AC80  DA                         AND
  $AC81  54                         LOADR_qimm   ; inline operand = 4
  $AC82  C0                         CMPEQ
  $AC83  D7 92 AC                   JUMPT_abs              $AC92
  $AC86  0C                         LOADL_quick   ; inline operand = 12
  $AC87  8F 11                      BYTE_ADD_imm1          +17
  $AC89  D3                         BYTE_DEREF
  $AC8A  8B 3F                      BYTE_LOADR_imm1        +63
  $AC8C  DA                         AND
  $AC8D  51                         LOADR_qimm   ; inline operand = 1
  $AC8E  C0                         CMPEQ
  $AC8F  D8 A7 AC                   JUMPF_abs              $ACA7
 >$AC92  0C                         LOADL_quick   ; inline operand = 12
  $AC93  8F 10                      BYTE_ADD_imm1          +16
  $AC95  D3                         BYTE_DEREF
  $AC96  8B 50                      BYTE_LOADR_imm1        +80
  $AC98  C6                         UCMPLT
  $AC99  D8 A7 AC                   JUMPF_abs              $ACA7
  $AC9C  8D 32                      BYTE_PUSH_imm1         +50
  $AC9E  E9 97 DC 02                CALL_abs_imm1          $DC97 (roll_percent) {bytecode}, $02
  $ACA2  D8 A7 AC                   JUMPF_abs              $ACA7
  $ACA5  40                         LOADL_qimm   ; inline operand = 0
  $ACA6  CF                         RETURN
 >$ACA7  0C                         LOADL_quick   ; inline operand = 12
  $ACA8  8F 11                      BYTE_ADD_imm1          +17
  $ACAA  D3                         BYTE_DEREF
  $ACAB  8B 3F                      BYTE_LOADR_imm1        +63
  $ACAD  DA                         AND
  $ACAE  53                         LOADR_qimm   ; inline operand = 3
  $ACAF  C0                         CMPEQ
  $ACB0  D7 CB AC                   JUMPT_abs              $ACCB
  $ACB3  0C                         LOADL_quick   ; inline operand = 12
  $ACB4  8F 11                      BYTE_ADD_imm1          +17
  $ACB6  D3                         BYTE_DEREF
  $ACB7  8B 3F                      BYTE_LOADR_imm1        +63
  $ACB9  DA                         AND
  $ACBA  D8 CB AC                   JUMPF_abs              $ACCB
  $ACBD  0C                         LOADL_quick   ; inline operand = 12
  $ACBE  76                         ADD_qimm   ; inline operand = 6
  $ACBF  D3                         BYTE_DEREF
  $ACC0  8F E2                      BYTE_ADD_imm1          -30
  $ACC2  B3                         PUSHL
  $ACC3  0C                         LOADL_quick   ; inline operand = 12
  $ACC4  75                         ADD_qimm   ; inline operand = 5
  $ACC5  D3                         BYTE_DEREF
  $ACC6  B4                         POPR
  $ACC7  C9                         UCMPGE
  $ACC8  D7 CF AC                   JUMPT_abs              $ACCF
 >$ACCB  40                         LOADL_qimm   ; inline operand = 0
  $ACCC  D6 D0 AC                   JUMP_abs               $ACD0
 >$ACCF  41                         LOADL_qimm   ; inline operand = 1
 >$ACD0  CF                         RETURN

; ============================================================
; sub $ACD1   (frame_off=-90, body @ $ACD6)
; ============================================================
  $ACD6  A5 AC 7A                   BYTE_LOADL_abs         $7AAC (cur_officer_count)
  $ACD9  53                         LOADR_qimm   ; inline operand = 3
  $ACDA  C6                         UCMPLT
  $ACDB  D8 DF AC                   JUMPF_abs              $ACDF
  $ACDE  CF                         RETURN
 >$ACDF  0C                         LOADL_quick   ; inline operand = 12
  $ACE0  8F 16                      BYTE_ADD_imm1          +22
  $ACE2  B0                         DEREF
  $ACE3  73                         ADD_qimm   ; inline operand = 3
  $ACE4  D3                         BYTE_DEREF
  $ACE5  8B 12                      BYTE_LOADR_imm1        +18
  $ACE7  B5                         MULT
  $ACE8  8C 16 60                   LOADR_imm2             $6016
  $ACEB  BB                         ADD
  $ACEC  D3                         BYTE_DEREF
  $ACED  8B 3F                      BYTE_LOADR_imm1        +63
  $ACEF  DA                         AND
  $ACF0  D7 05 AD                   JUMPT_abs              $AD05
  $ACF3  3D                         PUSH_quick   ; inline operand = 13
  $ACF4  E9 81 D0 02                CALL_abs_imm1          $D081 (sub_matches_player) {bytecode}, $02
  $ACF8  D8 05 AD                   JUMPF_abs              $AD05
  $ACFB  3D                         PUSH_quick   ; inline operand = 13
  $ACFC  3C                         PUSH_quick   ; inline operand = 12
  $ACFD  E9 DD AA 04                CALL_abs_imm1          $AADD (ai_offer_bribe) {bytecode}, $04
  $AD01  D7 05 AD                   JUMPT_abs              $AD05
  $AD04  CF                         RETURN
 >$AD05  0C                         LOADL_quick   ; inline operand = 12
  $AD06  8F 16                      BYTE_ADD_imm1          +22
  $AD08  B0                         DEREF
  $AD09  73                         ADD_qimm   ; inline operand = 3
  $AD0A  D3                         BYTE_DEREF
  $AD0B  8B 12                      BYTE_LOADR_imm1        +18
  $AD0D  B5                         MULT
  $AD0E  8C 16 60                   LOADR_imm2             $6016
  $AD11  BB                         ADD
  $AD12  D3                         BYTE_DEREF
  $AD13  8B 3F                      BYTE_LOADR_imm1        +63
  $AD15  DA                         AND
  $AD16  D8 6D AD                   JUMPF_abs              $AD6D
  $AD19  0D                         LOADL_quick   ; inline operand = 13
  $AD1A  8F 16                      BYTE_ADD_imm1          +22
  $AD1C  B0                         DEREF
  $AD1D  73                         ADD_qimm   ; inline operand = 3
  $AD1E  D3                         BYTE_DEREF
  $AD1F  8B 12                      BYTE_LOADR_imm1        +18
  $AD21  B5                         MULT
  $AD22  8C 16 60                   LOADR_imm2             $6016
  $AD25  BB                         ADD
  $AD26  D3                         BYTE_DEREF
  $AD27  8B 3F                      BYTE_LOADR_imm1        +63
  $AD29  DA                         AND
  $AD2A  D8 6D AD                   JUMPF_abs              $AD6D
  $AD2D  0D                         LOADL_quick   ; inline operand = 13
  $AD2E  8F 16                      BYTE_ADD_imm1          +22
  $AD30  B0                         DEREF
  $AD31  73                         ADD_qimm   ; inline operand = 3
  $AD32  D3                         BYTE_DEREF
  $AD33  8B 12                      BYTE_LOADR_imm1        +18
  $AD35  B5                         MULT
  $AD36  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $AD39  BB                         ADD
  $AD3A  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $AD3D  BC                         SUB
  $AD3E  8B 12                      BYTE_LOADR_imm1        +18
  $AD40  B8                         UDIV
  $AD41  B3                         PUSHL
  $AD42  E9 69 C1 02                CALL_abs_imm1          $C169 {native}, $02
  $AD46  B3                         PUSHL
  $AD47  0C                         LOADL_quick   ; inline operand = 12
  $AD48  8F 16                      BYTE_ADD_imm1          +22
  $AD4A  B0                         DEREF
  $AD4B  73                         ADD_qimm   ; inline operand = 3
  $AD4C  D3                         BYTE_DEREF
  $AD4D  8B 12                      BYTE_LOADR_imm1        +18
  $AD4F  B5                         MULT
  $AD50  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $AD53  BB                         ADD
  $AD54  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $AD57  BC                         SUB
  $AD58  8B 12                      BYTE_LOADR_imm1        +18
  $AD5A  B8                         UDIV
  $AD5B  B3                         PUSHL
  $AD5C  E9 69 C1 02                CALL_abs_imm1          $C169 {native}, $02
  $AD60  5B                         LOADR_qimm   ; inline operand = 11
  $AD61  B5                         MULT
  $AD62  B4                         POPR
  $AD63  BB                         ADD
  $AD64  8C C1 72                   LOADR_imm2             $72C1
  $AD67  BB                         ADD
  $AD68  D3                         BYTE_DEREF
  $AD69  D8 6D AD                   JUMPF_abs              $AD6D
  $AD6C  CF                         RETURN
 >$AD6D  8A 64 7A                   LOADL_imm2             $7A64 (battle_ui_arg)
  $AD70  2B                         STORE_quick   ; inline operand = 11
  $AD71  DE B6 FF                   LEAL_far               $FFB6
  $AD74  85 B4                      STORE_near             $B4
  $AD76  40                         LOADL_qimm   ; inline operand = 0
  $AD77  85 A8                      STORE_near             $A8
  $AD79  40                         LOADL_qimm   ; inline operand = 0
  $AD7A  85 B0                      STORE_near             $B0
  $AD7C  40                         LOADL_qimm   ; inline operand = 0
  $AD7D  85 AC                      STORE_near             $AC
  $AD7F  63                         PUSH_qimm   ; inline operand = 3
  $AD80  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $AD84  D0                         INC
  $AD85  B3                         PUSHL
  $AD86  A5 AC 7A                   BYTE_LOADL_abs         $7AAC (cur_officer_count)
  $AD89  B4                         POPR
  $AD8A  BC                         SUB
  $AD8B  85 A6                      STORE_near             $A6
  $AD8D  81 A6                      LOADL_near             $A6
  $AD8F  50                         LOADR_qimm   ; inline operand = 0
  $AD90  C7                         UCMPLE
  $AD91  D8 95 AD                   JUMPF_abs              $AD95
  $AD94  CF                         RETURN
 >$AD95  40                         LOADL_qimm   ; inline operand = 0
  $AD96  D6 F7 AD                   JUMP_abs               $ADF7
 >$AD99  81 A8                      LOADL_near             $A8
  $AD9B  5A                         LOADR_qimm   ; inline operand = 10
  $AD9C  C9                         UCMPGE
  $AD9D  D7 01 AE                   JUMPT_abs              $AE01
  $ADA0  0B                         LOADL_quick   ; inline operand = 11
  $ADA1  B0                         DEREF
  $ADA2  B3                         PUSHL
  $ADA3  E9 75 AC 02                CALL_abs_imm1          $AC75 (is_deployable_officer) {bytecode}, $02
  $ADA7  D8 F1 AD                   JUMPF_abs              $ADF1
  $ADAA  3D                         PUSH_quick   ; inline operand = 13
  $ADAB  8E 29 A0                   PUSH_imm2              $A029
  $ADAE  8E F0 00                   PUSH_imm2              $00F0
  $ADB1  62                         PUSH_qimm   ; inline operand = 2
  $ADB2  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $ADB6  54                         LOADR_qimm   ; inline operand = 4
  $ADB7  DA                         AND
  $ADB8  D8 C6 AD                   JUMPF_abs              $ADC6
  $ADBB  0B                         LOADL_quick   ; inline operand = 11
  $ADBC  B0                         DEREF
  $ADBD  8F 11                      BYTE_ADD_imm1          +17
  $ADBF  D3                         BYTE_DEREF
  $ADC0  8B 40                      BYTE_LOADR_imm1        +64
  $ADC2  DA                         AND
  $ADC3  D6 C7 AD                   JUMP_abs               $ADC7
 >$ADC6  41                         LOADL_qimm   ; inline operand = 1
 >$ADC7  D8 F1 AD                   JUMPF_abs              $ADF1
  $ADCA  87 B4                      PUSH_near              $B4
  $ADCC  0B                         LOADL_quick   ; inline operand = 11
  $ADCD  B0                         DEREF
  $ADCE  B1                         POPSTORE
  $ADCF  81 B4                      LOADL_near             $B4
  $ADD1  72                         ADD_qimm   ; inline operand = 2
  $ADD2  85 B4                      STORE_near             $B4
  $ADD4  81 A8                      LOADL_near             $A8
  $ADD6  D0                         INC
  $ADD7  85 A8                      STORE_near             $A8
  $ADD9  0B                         LOADL_quick   ; inline operand = 11
  $ADDA  B0                         DEREF
  $ADDB  8F 10                      BYTE_ADD_imm1          +16
  $ADDD  D3                         BYTE_DEREF
  $ADDE  CD                         SWAP
  $ADDF  81 B0                      LOADL_near             $B0
  $ADE1  BB                         ADD
  $ADE2  85 B0                      STORE_near             $B0
  $ADE4  0B                         LOADL_quick   ; inline operand = 11
  $ADE5  B0                         DEREF
  $ADE6  B3                         PUSHL
  $ADE7  E9 26 8E 02                CALL_abs_imm1          $8E26 (officer_ship_count) {native}, $02
  $ADEB  CD                         SWAP
  $ADEC  81 AC                      LOADL_near             $AC
  $ADEE  BB                         ADD
  $ADEF  85 AC                      STORE_near             $AC
 >$ADF1  0B                         LOADL_quick   ; inline operand = 11
  $ADF2  72                         ADD_qimm   ; inline operand = 2
  $ADF3  2B                         STORE_quick   ; inline operand = 11
  $ADF4  81 AA                      LOADL_near             $AA
  $ADF6  D0                         INC
 >$ADF7  85 AA                      STORE_near             $AA
  $ADF9  81 AA                      LOADL_near             $AA
  $ADFB  83 A6                      LOADR_near             $A6
  $ADFD  C6                         UCMPLT
  $ADFE  D7 99 AD                   JUMPT_abs              $AD99
 >$AE01  81 A8                      LOADL_near             $A8
  $AE03  50                         LOADR_qimm   ; inline operand = 0
  $AE04  C7                         UCMPLE
  $AE05  D8 09 AE                   JUMPF_abs              $AE09
  $AE08  CF                         RETURN
 >$AE09  8D 64                      BYTE_PUSH_imm1         +100
  $AE0B  8D 78                      BYTE_PUSH_imm1         +120
  $AE0D  87 A8                      PUSH_near              $A8
  $AE0F  DE B6 FF                   LEAL_far               $FFB6
  $AE12  B3                         PUSHL
  $AE13  8E 1D A2                   PUSH_imm2              $A21D
  $AE16  8E E2 00                   PUSH_imm2              $00E2
  $AE19  62                         PUSH_qimm   ; inline operand = 2
  $AE1A  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
  $AE1E  B3                         PUSHL
  $AE1F  E9 3F E1 06                CALL_abs_imm1          $E13F (muldiv) {bytecode}, $06
  $AE23  85 B2                      STORE_near             $B2
  $AE25  0C                         LOADL_quick   ; inline operand = 12
  $AE26  78                         ADD_qimm   ; inline operand = 8
  $AE27  B0                         DEREF
  $AE28  83 B2                      LOADR_near             $B2
  $AE2A  C6                         UCMPLT
  $AE2B  D8 2F AE                   JUMPF_abs              $AE2F
  $AE2E  CF                         RETURN
 >$AE2F  8D 64                      BYTE_PUSH_imm1         +100
  $AE31  3C                         PUSH_quick   ; inline operand = 12
  $AE32  E9 34 99 02                CALL_abs_imm1          $9934 (count_hostile_neighbors) {native}, $02
  $AE36  51                         LOADR_qimm   ; inline operand = 1
  $AE37  C1                         CMPNE
  $AE38  D8 40 AE                   JUMPF_abs              $AE40
  $AE3B  89 46                      BYTE_LOADL_imm1        +70
  $AE3D  D6 42 AE                   JUMP_abs               $AE42
 >$AE40  89 5A                      BYTE_LOADL_imm1        +90
 >$AE42  B3                         PUSHL
  $AE43  87 B0                      PUSH_near              $B0
  $AE45  E9 3F E1 06                CALL_abs_imm1          $E13F (muldiv) {bytecode}, $06
  $AE49  85 AE                      STORE_near             $AE
  $AE4B  3D                         PUSH_quick   ; inline operand = 13
  $AE4C  E9 11 9A 02                CALL_abs_imm1          $9A11 (effective_food_supply) {native}, $02
  $AE50  D0                         INC
  $AE51  B3                         PUSHL
  $AE52  8D 64                      BYTE_PUSH_imm1         +100
  $AE54  87 AE                      PUSH_near              $AE
  $AE56  E9 3F E1 06                CALL_abs_imm1          $E13F (muldiv) {bytecode}, $06
  $AE5A  8B 64                      BYTE_LOADR_imm1        +100
  $AE5C  C6                         UCMPLT
  $AE5D  D7 69 AE                   JUMPT_abs              $AE69
  $AE60  0C                         LOADL_quick   ; inline operand = 12
  $AE61  76                         ADD_qimm   ; inline operand = 6
  $AE62  B0                         DEREF
  $AE63  83 AC                      LOADR_near             $AC
  $AE65  C6                         UCMPLT
  $AE66  D8 6A AE                   JUMPF_abs              $AE6A
 >$AE69  CF                         RETURN
 >$AE6A  87 B2                      PUSH_near              $B2
  $AE6C  87 A8                      PUSH_near              $A8
  $AE6E  DE B6 FF                   LEAL_far               $FFB6
  $AE71  B3                         PUSHL
  $AE72  3D                         PUSH_quick   ; inline operand = 13
  $AE73  3C                         PUSH_quick   ; inline operand = 12
  $AE74  E9 02 91 0A                CALL_abs_imm1          $9102 (init_battle) {native}, $0A
  $AE78  41                         LOADL_qimm   ; inline operand = 1
  $AE79  A9 FA 71                   BYTE_STORE_abs         $71FA (pending_event)
  $AE7C  CF                         RETURN

; ============================================================
; sub $AE7D   (frame_off=+0, body @ $AE82)
; ============================================================
  $AE82  0C                         LOADL_quick   ; inline operand = 12
  $AE83  8F 16                      BYTE_ADD_imm1          +22
  $AE85  B0                         DEREF
  $AE86  73                         ADD_qimm   ; inline operand = 3
  $AE87  D3                         BYTE_DEREF
  $AE88  8B 12                      BYTE_LOADR_imm1        +18
  $AE8A  B5                         MULT
  $AE8B  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $AE8E  BB                         ADD
  $AE8F  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $AE92  BC                         SUB
  $AE93  8B 12                      BYTE_LOADR_imm1        +18
  $AE95  B8                         UDIV
  $AE96  B3                         PUSHL
  $AE97  E9 69 C1 02                CALL_abs_imm1          $C169 {native}, $02
  $AE9B  CF                         RETURN

; ============================================================
; sub $AE9C   (frame_off=-6, body @ $AEA1)
; ============================================================
  $AEA1  3C                         PUSH_quick   ; inline operand = 12
  $AEA2  E9 B9 98 02                CALL_abs_imm1          $98B9 (leader_is_bandit) {native}, $02
  $AEA6  D7 B1 AE                   JUMPT_abs              $AEB1
  $AEA9  3D                         PUSH_quick   ; inline operand = 13
  $AEAA  E9 B9 98 02                CALL_abs_imm1          $98B9 (leader_is_bandit) {native}, $02
  $AEAE  D8 B2 AE                   JUMPF_abs              $AEB2
 >$AEB1  CF                         RETURN
 >$AEB2  0C                         LOADL_quick   ; inline operand = 12
  $AEB3  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $AEB6  BC                         SUB
  $AEB7  8B 18                      BYTE_LOADR_imm1        +24
  $AEB9  B8                         UDIV
  $AEBA  8C 10 7A                   LOADR_imm2             $7A10
  $AEBD  BB                         ADD
  $AEBE  D3                         BYTE_DEREF
  $AEBF  D8 C3 AE                   JUMPF_abs              $AEC3
  $AEC2  CF                         RETURN
 >$AEC3  3C                         PUSH_quick   ; inline operand = 12
  $AEC4  E9 7D AE 02                CALL_abs_imm1          $AE7D (prefecture_leader_region) {bytecode}, $02
  $AEC8  A2 FB FF                   BYTE_STORE_far         $FFFB
  $AECB  3D                         PUSH_quick   ; inline operand = 13
  $AECC  E9 7D AE 02                CALL_abs_imm1          $AE7D (prefecture_leader_region) {bytecode}, $02
  $AED0  A2 FA FF                   BYTE_STORE_far         $FFFA
  $AED3  3C                         PUSH_quick   ; inline operand = 12
  $AED4  E9 66 D0 02                CALL_abs_imm1          $D066 (sub_is_type3) {bytecode}, $02
  $AED8  D8 EE AE                   JUMPF_abs              $AEEE
  $AEDB  A0 FA FF                   BYTE_LOADL_far         $FFFA
  $AEDE  B3                         PUSHL
  $AEDF  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $AEE2  5B                         LOADR_qimm   ; inline operand = 11
  $AEE3  B5                         MULT
  $AEE4  B4                         POPR
  $AEE5  BB                         ADD
  $AEE6  8C C1 72                   LOADR_imm2             $72C1
  $AEE9  BB                         ADD
  $AEEA  D3                         BYTE_DEREF
  $AEEB  D8 EF AE                   JUMPF_abs              $AEEF
 >$AEEE  CF                         RETURN
 >$AEEF  AC 50 9A                   CALL_abs               $9A50 (random_ready_officer) {native}
  $AEF2  2B                         STORE_quick   ; inline operand = 11
  $AEF3  D7 F7 AE                   JUMPT_abs              $AEF7
  $AEF6  CF                         RETURN
 >$AEF7  0B                         LOADL_quick   ; inline operand = 11
  $AEF8  79                         ADD_qimm   ; inline operand = 9
  $AEF9  D3                         BYTE_DEREF
  $AEFA  B3                         PUSHL
  $AEFB  8A C8 00                   LOADL_imm2             $00C8
  $AEFE  B4                         POPR
  $AEFF  BC                         SUB
  $AF00  2A                         STORE_quick   ; inline operand = 10
  $AF01  0C                         LOADL_quick   ; inline operand = 12
  $AF02  76                         ADD_qimm   ; inline operand = 6
  $AF03  B0                         DEREF
  $AF04  1A                         LOADR_quick   ; inline operand = 10
  $AF05  C6                         UCMPLT
  $AF06  D8 0A AF                   JUMPF_abs              $AF0A
  $AF09  CF                         RETURN
 >$AF0A  3A                         PUSH_quick   ; inline operand = 10
  $AF0B  0C                         LOADL_quick   ; inline operand = 12
  $AF0C  76                         ADD_qimm   ; inline operand = 6
  $AF0D  B3                         PUSHL
  $AF0E  E9 75 E1 04                CALL_abs_imm1          $E175 (sub_word_saturating) {bytecode}, $04
  $AF12  8E 0F 27                   PUSH_imm2              $270F
  $AF15  3A                         PUSH_quick   ; inline operand = 10
  $AF16  0D                         LOADL_quick   ; inline operand = 13
  $AF17  76                         ADD_qimm   ; inline operand = 6
  $AF18  B3                         PUSHL
  $AF19  E9 63 E1 06                CALL_abs_imm1          $E163 (add_word_clamped) {bytecode}, $06
  $AF1D  3A                         PUSH_quick   ; inline operand = 10
  $AF1E  3B                         PUSH_quick   ; inline operand = 11
  $AF1F  A0 FA FF                   BYTE_LOADL_far         $FFFA
  $AF22  B3                         PUSHL
  $AF23  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $AF26  B3                         PUSHL
  $AF27  8E 6D A3                   PUSH_imm2              $A36D
  $AF2A  8E E2 00                   PUSH_imm2              $00E2
  $AF2D  62                         PUSH_qimm   ; inline operand = 2
  $AF2E  E9 18 C1 0E                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0E
  $AF32  D8 5B AF                   JUMPF_abs              $AF5B
  $AF35  A0 FA FF                   BYTE_LOADL_far         $FFFA
  $AF38  B3                         PUSHL
  $AF39  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $AF3C  5B                         LOADR_qimm   ; inline operand = 11
  $AF3D  B5                         MULT
  $AF3E  B4                         POPR
  $AF3F  BB                         ADD
  $AF40  8C C1 72                   LOADR_imm2             $72C1
  $AF43  BB                         ADD
  $AF44  B3                         PUSHL
  $AF45  43                         LOADL_qimm   ; inline operand = 3
  $AF46  D4                         BYTE_POPSTORE
  $AF47  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $AF4A  B3                         PUSHL
  $AF4B  A0 FA FF                   BYTE_LOADL_far         $FFFA
  $AF4E  5B                         LOADR_qimm   ; inline operand = 11
  $AF4F  B5                         MULT
  $AF50  B4                         POPR
  $AF51  BB                         ADD
  $AF52  8C C1 72                   LOADR_imm2             $72C1
  $AF55  BB                         ADD
  $AF56  B3                         PUSHL
  $AF57  43                         LOADL_qimm   ; inline operand = 3
  $AF58  D6 6C AF                   JUMP_abs               $AF6C
 >$AF5B  0C                         LOADL_quick   ; inline operand = 12
  $AF5C  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $AF5F  BC                         SUB
  $AF60  8B 18                      BYTE_LOADR_imm1        +24
  $AF62  B8                         UDIV
  $AF63  8C 10 7A                   LOADR_imm2             $7A10
  $AF66  BB                         ADD
  $AF67  B3                         PUSHL
  $AF68  A5 F9 71                   BYTE_LOADL_abs         $71F9 (difficulty)
  $AF6B  73                         ADD_qimm   ; inline operand = 3
 >$AF6C  D4                         BYTE_POPSTORE
  $AF6D  6A                         PUSH_qimm   ; inline operand = 10
  $AF6E  3B                         PUSH_quick   ; inline operand = 11
  $AF6F  E9 51 8C 04                CALL_abs_imm1          $8C51 (apply_command_exp) {native}, $04
  $AF73  CF                         RETURN

; ============================================================
; sub $AF74   (frame_off=-22, body @ $AF79)
; ============================================================
  $AF79  DE EA FF                   LEAL_far               $FFEA
  $AF7C  B3                         PUSHL
  $AF7D  3C                         PUSH_quick   ; inline operand = 12
  $AF7E  8E 4F A0                   PUSH_imm2              $A04F
  $AF81  8E F0 00                   PUSH_imm2              $00F0
  $AF84  62                         PUSH_qimm   ; inline operand = 2
  $AF85  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
  $AF89  DE EA FF                   LEAL_far               $FFEA
  $AF8C  2B                         STORE_quick   ; inline operand = 11
  $AF8D  40                         LOADL_qimm   ; inline operand = 0
  $AF8E  2A                         STORE_quick   ; inline operand = 10
  $AF8F  89 23                      BYTE_LOADL_imm1        +35
  $AF91  27                         STORE_quick   ; inline operand = 7
  $AF92  0C                         LOADL_quick   ; inline operand = 12
  $AF93  8F 16                      BYTE_ADD_imm1          +22
  $AF95  B0                         DEREF
  $AF96  73                         ADD_qimm   ; inline operand = 3
  $AF97  D3                         BYTE_DEREF
  $AF98  8B 12                      BYTE_LOADR_imm1        +18
  $AF9A  B5                         MULT
  $AF9B  8C 16 60                   LOADR_imm2             $6016
  $AF9E  BB                         ADD
  $AF9F  D3                         BYTE_DEREF
  $AFA0  8B 3F                      BYTE_LOADR_imm1        +63
  $AFA2  DA                         AND
  $AFA3  50                         LOADR_qimm   ; inline operand = 0
  $AFA4  C0                         CMPEQ
  $AFA5  25                         STORE_quick   ; inline operand = 5
  $AFA6  3C                         PUSH_quick   ; inline operand = 12
  $AFA7  E9 85 99 02                CALL_abs_imm1          $9985 (count_empty_neighbors) {native}, $02
  $AFAB  D7 B0 AF                   JUMPT_abs              $AFB0
  $AFAE  0A                         LOADL_quick   ; inline operand = 10
  $AFAF  CF                         RETURN
 >$AFB0  05                         LOADL_quick   ; inline operand = 5
  $AFB1  D8 B8 AF                   JUMPF_abs              $AFB8
  $AFB4  47                         LOADL_qimm   ; inline operand = 7
  $AFB5  D6 B9 AF                   JUMP_abs               $AFB9
 >$AFB8  43                         LOADL_qimm   ; inline operand = 3
 >$AFB9  B3                         PUSHL
  $AFBA  A5 AC 7A                   BYTE_LOADL_abs         $7AAC (cur_officer_count)
  $AFBD  B4                         POPR
  $AFBE  C7                         UCMPLE
  $AFBF  D8 C4 AF                   JUMPF_abs              $AFC4
  $AFC2  0A                         LOADL_quick   ; inline operand = 10
  $AFC3  CF                         RETURN
 >$AFC4  47                         LOADL_qimm   ; inline operand = 7
  $AFC5  28                         STORE_quick   ; inline operand = 8
 >$AFC6  0B                         LOADL_quick   ; inline operand = 11
  $AFC7  D3                         BYTE_DEREF
  $AFC8  8C FF 00                   LOADR_imm2             $00FF
  $AFCB  C0                         CMPEQ
  $AFCC  D7 32 B0                   JUMPT_abs              $B032
  $AFCF  0B                         LOADL_quick   ; inline operand = 11
  $AFD0  D3                         BYTE_DEREF
  $AFD1  8B 18                      BYTE_LOADR_imm1        +24
  $AFD3  B5                         MULT
  $AFD4  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $AFD7  BB                         ADD
  $AFD8  29                         STORE_quick   ; inline operand = 9
  $AFD9  39                         PUSH_quick   ; inline operand = 9
  $AFDA  E9 A8 9A 02                CALL_abs_imm1          $9AA8 (prefecture_defense_value) {native}, $02
  $AFDE  26                         STORE_quick   ; inline operand = 6
  $AFDF  09                         LOADL_quick   ; inline operand = 9
  $AFE0  8F 16                      BYTE_ADD_imm1          +22
  $AFE2  B0                         DEREF
  $AFE3  D8 EF AF                   JUMPF_abs              $AFEF
  $AFE6  39                         PUSH_quick   ; inline operand = 9
  $AFE7  3C                         PUSH_quick   ; inline operand = 12
  $AFE8  E9 53 D0 04                CALL_abs_imm1          $D053 (officers_same_sub3) {bytecode}, $04
  $AFEC  D8 28 B0                   JUMPF_abs              $B028
 >$AFEF  0B                         LOADL_quick   ; inline operand = 11
  $AFF0  D3                         BYTE_DEREF
  $AFF1  8B 18                      BYTE_LOADR_imm1        +24
  $AFF3  B5                         MULT
  $AFF4  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $AFF7  BB                         ADD
  $AFF8  B3                         PUSHL
  $AFF9  8E 03 A0                   PUSH_imm2              $A003 (ai_turn_entry)
  $AFFC  8E F0 00                   PUSH_imm2              $00F0
  $AFFF  62                         PUSH_qimm   ; inline operand = 2
  $B000  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $B004  55                         LOADR_qimm   ; inline operand = 5
  $B005  B5                         MULT
  $B006  B3                         PUSHL
  $B007  06                         LOADL_quick   ; inline operand = 6
  $B008  D0                         INC
  $B009  B4                         POPR
  $B00A  C7                         UCMPLE
  $B00B  D8 28 B0                   JUMPF_abs              $B028
  $B00E  07                         LOADL_quick   ; inline operand = 7
  $B00F  16                         LOADR_quick   ; inline operand = 6
  $B010  C8                         UCMPGT
  $B011  D8 28 B0                   JUMPF_abs              $B028
  $B014  05                         LOADL_quick   ; inline operand = 5
  $B015  D8 1C B0                   JUMPF_abs              $B01C
  $B018  41                         LOADL_qimm   ; inline operand = 1
  $B019  D6 1D B0                   JUMP_abs               $B01D
 >$B01C  40                         LOADL_qimm   ; inline operand = 0
 >$B01D  B3                         PUSHL
  $B01E  06                         LOADL_quick   ; inline operand = 6
  $B01F  B4                         POPR
  $B020  C9                         UCMPGE
  $B021  D8 28 B0                   JUMPF_abs              $B028
  $B024  09                         LOADL_quick   ; inline operand = 9
  $B025  2A                         STORE_quick   ; inline operand = 10
  $B026  06                         LOADL_quick   ; inline operand = 6
  $B027  27                         STORE_quick   ; inline operand = 7
 >$B028  0B                         LOADL_quick   ; inline operand = 11
  $B029  D0                         INC
  $B02A  2B                         STORE_quick   ; inline operand = 11
  $B02B  08                         LOADL_quick   ; inline operand = 8
  $B02C  D1                         DEC
  $B02D  28                         STORE_quick   ; inline operand = 8
  $B02E  08                         LOADL_quick   ; inline operand = 8
  $B02F  D7 C6 AF                   JUMPT_abs              $AFC6
 >$B032  0A                         LOADL_quick   ; inline operand = 10
  $B033  CF                         RETURN

; ============================================================
; sub $B034   (frame_off=-6, body @ $B039)
; ============================================================
  $B039  0C                         LOADL_quick   ; inline operand = 12
  $B03A  8F 16                      BYTE_ADD_imm1          +22
  $B03C  B0                         DEREF
  $B03D  73                         ADD_qimm   ; inline operand = 3
  $B03E  D3                         BYTE_DEREF
  $B03F  8B 12                      BYTE_LOADR_imm1        +18
  $B041  B5                         MULT
  $B042  8C 16 60                   LOADR_imm2             $6016
  $B045  BB                         ADD
  $B046  D3                         BYTE_DEREF
  $B047  8B 3F                      BYTE_LOADR_imm1        +63
  $B049  DA                         AND
  $B04A  D7 5F B0                   JUMPT_abs              $B05F
  $B04D  0D                         LOADL_quick   ; inline operand = 13
  $B04E  8F 16                      BYTE_ADD_imm1          +22
  $B050  B0                         DEREF
  $B051  D8 5D B0                   JUMPF_abs              $B05D
  $B054  3D                         PUSH_quick   ; inline operand = 13
  $B055  3C                         PUSH_quick   ; inline operand = 12
  $B056  E9 53 D0 04                CALL_abs_imm1          $D053 (officers_same_sub3) {bytecode}, $04
  $B05A  D7 5F B0                   JUMPT_abs              $B05F
 >$B05D  40                         LOADL_qimm   ; inline operand = 0
  $B05E  CF                         RETURN
 >$B05F  AC 50 9A                   CALL_abs               $9A50 (random_ready_officer) {native}
  $B062  2B                         STORE_quick   ; inline operand = 11
  $B063  D7 68 B0                   JUMPT_abs              $B068
  $B066  40                         LOADL_qimm   ; inline operand = 0
  $B067  CF                         RETURN
 >$B068  0B                         LOADL_quick   ; inline operand = 11
  $B069  D8 76 B0                   JUMPF_abs              $B076
  $B06C  0B                         LOADL_quick   ; inline operand = 11
  $B06D  8F 11                      BYTE_ADD_imm1          +17
  $B06F  D3                         BYTE_DEREF
  $B070  8B 3F                      BYTE_LOADR_imm1        +63
  $B072  DA                         AND
  $B073  D7 78 B0                   JUMPT_abs              $B078
 >$B076  40                         LOADL_qimm   ; inline operand = 0
  $B077  CF                         RETURN
 >$B078  0B                         LOADL_quick   ; inline operand = 11
  $B079  8F 11                      BYTE_ADD_imm1          +17
  $B07B  D3                         BYTE_DEREF
  $B07C  8B 3F                      BYTE_LOADR_imm1        +63
  $B07E  DA                         AND
  $B07F  54                         LOADR_qimm   ; inline operand = 4
  $B080  C0                         CMPEQ
  $B081  D8 88 B0                   JUMPF_abs              $B088
  $B084  65                         PUSH_qimm   ; inline operand = 5
  $B085  D6 95 B0                   JUMP_abs               $B095
 >$B088  0B                         LOADL_quick   ; inline operand = 11
  $B089  8F 11                      BYTE_ADD_imm1          +17
  $B08B  D3                         BYTE_DEREF
  $B08C  8B 3F                      BYTE_LOADR_imm1        +63
  $B08E  DA                         AND
  $B08F  51                         LOADR_qimm   ; inline operand = 1
  $B090  C0                         CMPEQ
  $B091  D8 9A B0                   JUMPF_abs              $B09A
  $B094  62                         PUSH_qimm   ; inline operand = 2
 >$B095  3B                         PUSH_quick   ; inline operand = 11
  $B096  E9 18 D2 04                CALL_abs_imm1          $D218 (set_officer_type) {bytecode}, $04
 >$B09A  3D                         PUSH_quick   ; inline operand = 13
  $B09B  E9 35 D0 02                CALL_abs_imm1          $D035 (list_sum_field16) {bytecode}, $02
  $B09F  2A                         STORE_quick   ; inline operand = 10
  $B0A0  0B                         LOADL_quick   ; inline operand = 11
  $B0A1  8F 10                      BYTE_ADD_imm1          +16
  $B0A3  D3                         BYTE_DEREF
  $B0A4  29                         STORE_quick   ; inline operand = 9
  $B0A5  0B                         LOADL_quick   ; inline operand = 11
  $B0A6  74                         ADD_qimm   ; inline operand = 4
  $B0A7  B3                         PUSHL
  $B0A8  0D                         LOADL_quick   ; inline operand = 13
  $B0A9  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $B0AC  BC                         SUB
  $B0AD  8B 18                      BYTE_LOADR_imm1        +24
  $B0AF  B8                         UDIV
  $B0B0  D4                         BYTE_POPSTORE
  $B0B1  3B                         PUSH_quick   ; inline operand = 11
  $B0B2  3D                         PUSH_quick   ; inline operand = 13
  $B0B3  3C                         PUSH_quick   ; inline operand = 12
  $B0B4  E9 A6 D9 06                CALL_abs_imm1          $D9A6 (list_relink_u0_i0) {bytecode}, $06
  $B0B8  0D                         LOADL_quick   ; inline operand = 13
  $B0B9  8F 13                      BYTE_ADD_imm1          +19
  $B0BB  B3                         PUSHL
  $B0BC  39                         PUSH_quick   ; inline operand = 9
  $B0BD  0C                         LOADL_quick   ; inline operand = 12
  $B0BE  8F 13                      BYTE_ADD_imm1          +19
  $B0C0  D3                         BYTE_DEREF
  $B0C1  B3                         PUSHL
  $B0C2  3A                         PUSH_quick   ; inline operand = 10
  $B0C3  0D                         LOADL_quick   ; inline operand = 13
  $B0C4  8F 13                      BYTE_ADD_imm1          +19
  $B0C6  D3                         BYTE_DEREF
  $B0C7  B3                         PUSHL
  $B0C8  E9 CC E1 08                CALL_abs_imm1          $E1CC (blend_pct_clamped100) {bytecode}, $08
  $B0CC  D4                         BYTE_POPSTORE
  $B0CD  0D                         LOADL_quick   ; inline operand = 13
  $B0CE  8F 14                      BYTE_ADD_imm1          +20
  $B0D0  B3                         PUSHL
  $B0D1  39                         PUSH_quick   ; inline operand = 9
  $B0D2  0C                         LOADL_quick   ; inline operand = 12
  $B0D3  8F 14                      BYTE_ADD_imm1          +20
  $B0D5  D3                         BYTE_DEREF
  $B0D6  B3                         PUSHL
  $B0D7  3A                         PUSH_quick   ; inline operand = 10
  $B0D8  0D                         LOADL_quick   ; inline operand = 13
  $B0D9  8F 14                      BYTE_ADD_imm1          +20
  $B0DB  D3                         BYTE_DEREF
  $B0DC  B3                         PUSHL
  $B0DD  E9 CC E1 08                CALL_abs_imm1          $E1CC (blend_pct_clamped100) {bytecode}, $08
  $B0E1  D4                         BYTE_POPSTORE
  $B0E2  41                         LOADL_qimm   ; inline operand = 1
  $B0E3  CD                         SWAP
  $B0E4  A5 AC 7A                   BYTE_LOADL_abs         $7AAC (cur_officer_count)
  $B0E7  BC                         SUB
  $B0E8  A9 AC 7A                   BYTE_STORE_abs         $7AAC (cur_officer_count)
  $B0EB  67                         PUSH_qimm   ; inline operand = 7
  $B0EC  3B                         PUSH_quick   ; inline operand = 11
  $B0ED  E9 51 8C 04                CALL_abs_imm1          $8C51 (apply_command_exp) {native}, $04
  $B0F1  3C                         PUSH_quick   ; inline operand = 12
  $B0F2  8E 2F A2                   PUSH_imm2              $A22F
  $B0F5  8E F0 00                   PUSH_imm2              $00F0
  $B0F8  62                         PUSH_qimm   ; inline operand = 2
  $B0F9  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $B0FD  3D                         PUSH_quick   ; inline operand = 13
  $B0FE  8E 2F A2                   PUSH_imm2              $A22F
  $B101  8E F0 00                   PUSH_imm2              $00F0
  $B104  62                         PUSH_qimm   ; inline operand = 2
  $B105  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $B109  41                         LOADL_qimm   ; inline operand = 1
  $B10A  CF                         RETURN

; ============================================================
; sub $B10B   (frame_off=-8, body @ $B110)
; ============================================================
  $B110  0D                         LOADL_quick   ; inline operand = 13
  $B111  8F 16                      BYTE_ADD_imm1          +22
  $B113  B0                         DEREF
  $B114  D8 1F B1                   JUMPF_abs              $B11F
  $B117  3C                         PUSH_quick   ; inline operand = 12
  $B118  E9 34 99 02                CALL_abs_imm1          $9934 (count_hostile_neighbors) {native}, $02
  $B11C  D8 20 B1                   JUMPF_abs              $B120
 >$B11F  CF                         RETURN
 >$B120  0C                         LOADL_quick   ; inline operand = 12
  $B121  8F 16                      BYTE_ADD_imm1          +22
  $B123  B0                         DEREF
  $B124  D8 31 B1                   JUMPF_abs              $B131
  $B127  0C                         LOADL_quick   ; inline operand = 12
  $B128  8F 12                      BYTE_ADD_imm1          +18
  $B12A  D3                         BYTE_DEREF
  $B12B  8B 28                      BYTE_LOADR_imm1        +40
  $B12D  C9                         UCMPGE
  $B12E  D7 32 B1                   JUMPT_abs              $B132
 >$B131  CF                         RETURN
 >$B132  AC 50 9A                   CALL_abs               $9A50 (random_ready_officer) {native}
  $B135  2B                         STORE_quick   ; inline operand = 11
  $B136  D7 3A B1                   JUMPT_abs              $B13A
  $B139  CF                         RETURN
 >$B13A  0C                         LOADL_quick   ; inline operand = 12
  $B13B  76                         ADD_qimm   ; inline operand = 6
  $B13C  B0                         DEREF
  $B13D  55                         LOADR_qimm   ; inline operand = 5
  $B13E  B8                         UDIV
  $B13F  B3                         PUSHL
  $B140  0D                         LOADL_quick   ; inline operand = 13
  $B141  76                         ADD_qimm   ; inline operand = 6
  $B142  B0                         DEREF
  $B143  B3                         PUSHL
  $B144  8A 0F 27                   LOADL_imm2             $270F
  $B147  B4                         POPR
  $B148  BC                         SUB
  $B149  B3                         PUSHL
  $B14A  E9 A5 F2 04                CALL_abs_imm1          $F2A5 (min16) {native}, $04
  $B14E  2A                         STORE_quick   ; inline operand = 10
  $B14F  0C                         LOADL_quick   ; inline operand = 12
  $B150  78                         ADD_qimm   ; inline operand = 8
  $B151  B0                         DEREF
  $B152  5A                         LOADR_qimm   ; inline operand = 10
  $B153  B8                         UDIV
  $B154  B3                         PUSHL
  $B155  0D                         LOADL_quick   ; inline operand = 13
  $B156  78                         ADD_qimm   ; inline operand = 8
  $B157  B0                         DEREF
  $B158  B3                         PUSHL
  $B159  8A 0F 27                   LOADL_imm2             $270F
  $B15C  B4                         POPR
  $B15D  BC                         SUB
  $B15E  B3                         PUSHL
  $B15F  E9 A5 F2 04                CALL_abs_imm1          $F2A5 (min16) {native}, $04
  $B163  29                         STORE_quick   ; inline operand = 9
  $B164  3A                         PUSH_quick   ; inline operand = 10
  $B165  0C                         LOADL_quick   ; inline operand = 12
  $B166  76                         ADD_qimm   ; inline operand = 6
  $B167  B3                         PUSHL
  $B168  E9 75 E1 04                CALL_abs_imm1          $E175 (sub_word_saturating) {bytecode}, $04
  $B16C  39                         PUSH_quick   ; inline operand = 9
  $B16D  0C                         LOADL_quick   ; inline operand = 12
  $B16E  78                         ADD_qimm   ; inline operand = 8
  $B16F  B3                         PUSHL
  $B170  E9 75 E1 04                CALL_abs_imm1          $E175 (sub_word_saturating) {bytecode}, $04
  $B174  0B                         LOADL_quick   ; inline operand = 11
  $B175  79                         ADD_qimm   ; inline operand = 9
  $B176  D3                         BYTE_DEREF
  $B177  B3                         PUSHL
  $B178  66                         PUSH_qimm   ; inline operand = 6
  $B179  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $B17D  B4                         POPR
  $B17E  BB                         ADD
  $B17F  8F 5F                      BYTE_ADD_imm1          +95
  $B181  28                         STORE_quick   ; inline operand = 8
  $B182  8E 0F 27                   PUSH_imm2              $270F
  $B185  8E C8 00                   PUSH_imm2              $00C8
  $B188  38                         PUSH_quick   ; inline operand = 8
  $B189  3A                         PUSH_quick   ; inline operand = 10
  $B18A  E9 3F E1 06                CALL_abs_imm1          $E13F (muldiv) {bytecode}, $06
  $B18E  B3                         PUSHL
  $B18F  0D                         LOADL_quick   ; inline operand = 13
  $B190  76                         ADD_qimm   ; inline operand = 6
  $B191  B3                         PUSHL
  $B192  E9 63 E1 06                CALL_abs_imm1          $E163 (add_word_clamped) {bytecode}, $06
  $B196  8E 0F 27                   PUSH_imm2              $270F
  $B199  8E C8 00                   PUSH_imm2              $00C8
  $B19C  38                         PUSH_quick   ; inline operand = 8
  $B19D  39                         PUSH_quick   ; inline operand = 9
  $B19E  E9 3F E1 06                CALL_abs_imm1          $E13F (muldiv) {bytecode}, $06
  $B1A2  B3                         PUSHL
  $B1A3  0D                         LOADL_quick   ; inline operand = 13
  $B1A4  78                         ADD_qimm   ; inline operand = 8
  $B1A5  B3                         PUSHL
  $B1A6  E9 63 E1 06                CALL_abs_imm1          $E163 (add_word_clamped) {bytecode}, $06
  $B1AA  68                         PUSH_qimm   ; inline operand = 8
  $B1AB  3B                         PUSH_quick   ; inline operand = 11
  $B1AC  E9 51 8C 04                CALL_abs_imm1          $8C51 (apply_command_exp) {native}, $04
  $B1B0  CF                         RETURN

; ============================================================
; sub $B1B1   (frame_off=-6, body @ $B1B6)
; ============================================================
  $B1B6  3C                         PUSH_quick   ; inline operand = 12
  $B1B7  E9 74 AF 02                CALL_abs_imm1          $AF74 (ai_find_consolidate) {bytecode}, $02
  $B1BB  2B                         STORE_quick   ; inline operand = 11
  $B1BC  0B                         LOADL_quick   ; inline operand = 11
  $B1BD  D7 C2 B1                   JUMPT_abs              $B1C2
  $B1C0  40                         LOADL_qimm   ; inline operand = 0
  $B1C1  CF                         RETURN
 >$B1C2  3B                         PUSH_quick   ; inline operand = 11
  $B1C3  3C                         PUSH_quick   ; inline operand = 12
  $B1C4  E9 34 B0 04                CALL_abs_imm1          $B034 (ai_transfer_officer) {bytecode}, $04
  $B1C8  29                         STORE_quick   ; inline operand = 9
  $B1C9  09                         LOADL_quick   ; inline operand = 9
  $B1CA  D7 DA B1                   JUMPT_abs              $B1DA
  $B1CD  0B                         LOADL_quick   ; inline operand = 11
  $B1CE  8F 16                      BYTE_ADD_imm1          +22
  $B1D0  B0                         DEREF
  $B1D1  D8 DA B1                   JUMPF_abs              $B1DA
  $B1D4  3B                         PUSH_quick   ; inline operand = 11
  $B1D5  3C                         PUSH_quick   ; inline operand = 12
  $B1D6  E9 0B B1 04                CALL_abs_imm1          $B10B (ai_send_supplies) {bytecode}, $04
 >$B1DA  09                         LOADL_quick   ; inline operand = 9
  $B1DB  CF                         RETURN

