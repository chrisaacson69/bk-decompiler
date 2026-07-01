VM bytecode disassembly
  ROM:          Bandit Kings of Ancient China (USA).nes
  mode:         bulk dump of bank 13
  opcode spec:  vm-opcodes-v2.toml via nobunaga_vm.OPCODE_INFO (execution-validated lengths)
  labels:       0 CPU addresses named

  bank 13: found 54 bytecode-subroutine stubs

; ============================================================
; sub $A048   (frame_off=+0, body @ $A04D)
; ============================================================
  $A04D  0C                         LOADL_quick   ; inline operand = 12
  $A04E  8F 11                      BYTE_ADD_imm1          +17
  $A050  D3                         BYTE_DEREF
  $A051  8B 3F                      BYTE_LOADR_imm1        +63
  $A053  DA                         AND
  $A054  D9 02 00 06 00 61 A0 07 00 61 A0 67 ... SWITCH_noncontig       count=2   ; .table 2 (key,target) + default (noncontiguous); SWITCH 6=>$A061 7=>$A061 default=>$A067
 >$A061  3C                         PUSH_quick   ; inline operand = 12
  $A062  E9 53 9F 02                CALL_abs_imm1          $9F53 (place_defeated_wanderer) {native}, $02
 >$A066  CF                         RETURN
 >$A067  3C                         PUSH_quick   ; inline operand = 12
  $A068  E9 A1 9E 02                CALL_abs_imm1          $9EA1 (place_defeated_general) {native}, $02
  $A06C  D6 66 A0                   JUMP_abs               $A066

; ============================================================
; sub $A06F   (frame_off=-4, body @ $A074)
; ============================================================
  $A074  8A ED 77                   LOADL_imm2             $77ED
  $A077  D6 97 A0                   JUMP_abs               $A097
 >$A07A  3B                         PUSH_quick   ; inline operand = 11
  $A07B  E9 12 AA 02                CALL_abs_imm1          $AA12 (officer_processed) {bytecode}, $02
  $A07F  D8 8B A0                   JUMPF_abs              $A08B
  $A082  0A                         LOADL_quick   ; inline operand = 10
  $A083  74                         ADD_qimm   ; inline operand = 4
  $A084  D3                         BYTE_DEREF
  $A085  8B 31                      BYTE_LOADR_imm1        +49
  $A087  C9                         UCMPGE
  $A088  D8 95 A0                   JUMPF_abs              $A095
 >$A08B  3A                         PUSH_quick   ; inline operand = 10
  $A08C  E9 48 A0 02                CALL_abs_imm1          $A048 (process_defeated_officer) {bytecode}, $02
  $A090  3B                         PUSH_quick   ; inline operand = 11
  $A091  E9 2A AC 02                CALL_abs_imm1          $AC2A (mark_officer_processed) {bytecode}, $02
 >$A095  0B                         LOADL_quick   ; inline operand = 11
  $A096  77                         ADD_qimm   ; inline operand = 7
 >$A097  2B                         STORE_quick   ; inline operand = 11
  $A098  0B                         LOADL_quick   ; inline operand = 11
  $A099  B0                         DEREF
  $A09A  2A                         STORE_quick   ; inline operand = 10
  $A09B  D7 7A A0                   JUMPT_abs              $A07A
  $A09E  61                         PUSH_qimm   ; inline operand = 1
  $A09F  E9 F7 D1 02                CALL_abs_imm1          $D1F7 (list_walk_77ed) {bytecode}, $02
  $A0A3  D6 B5 A0                   JUMP_abs               $A0B5
 >$A0A6  3B                         PUSH_quick   ; inline operand = 11
  $A0A7  E9 12 AA 02                CALL_abs_imm1          $AA12 (officer_processed) {bytecode}, $02
  $A0AB  D7 B3 A0                   JUMPT_abs              $A0B3
  $A0AE  3B                         PUSH_quick   ; inline operand = 11
  $A0AF  E9 2A AC 02                CALL_abs_imm1          $AC2A (mark_officer_processed) {bytecode}, $02
 >$A0B3  0B                         LOADL_quick   ; inline operand = 11
  $A0B4  77                         ADD_qimm   ; inline operand = 7
 >$A0B5  2B                         STORE_quick   ; inline operand = 11
  $A0B6  0B                         LOADL_quick   ; inline operand = 11
  $A0B7  B0                         DEREF
  $A0B8  2A                         STORE_quick   ; inline operand = 10
  $A0B9  D7 A6 A0                   JUMPT_abs              $A0A6
  $A0BC  CF                         RETURN

; ============================================================
; sub $A0BD   (frame_off=+0, body @ $A0C2)
; ============================================================
  $A0C2  A5 DC 77                   BYTE_LOADL_abs         $77DC (battle_winner)
  $A0C5  51                         LOADR_qimm   ; inline operand = 1
  $A0C6  C0                         CMPEQ
  $A0C7  D8 D0 A0                   JUMPF_abs              $A0D0
  $A0CA  AC 6F A0                   CALL_abs               $A06F (process_all_defeated) {bytecode}
  $A0CD  D6 D3 A0                   JUMP_abs               $A0D3
 >$A0D0  AC 51 9E                   CALL_abs               $9E51 (process_defeated_side) {native}
 >$A0D3  CF                         RETURN

; ============================================================
; sub $A0D4   (frame_off=-4, body @ $A0D9)
; ============================================================
  $A0D9  40                         LOADL_qimm   ; inline operand = 0
  $A0DA  2A                         STORE_quick   ; inline operand = 10
  $A0DB  40                         LOADL_qimm   ; inline operand = 0
  $A0DC  D6 EB A0                   JUMP_abs               $A0EB
 >$A0DF  3B                         PUSH_quick   ; inline operand = 11
  $A0E0  3C                         PUSH_quick   ; inline operand = 12
  $A0E1  E9 5E D1 04                CALL_abs_imm1          $D15E (get_char_stat) {bytecode}, $04
  $A0E5  CD                         SWAP
  $A0E6  0A                         LOADL_quick   ; inline operand = 10
  $A0E7  BB                         ADD
  $A0E8  2A                         STORE_quick   ; inline operand = 10
  $A0E9  0B                         LOADL_quick   ; inline operand = 11
  $A0EA  D0                         INC
 >$A0EB  2B                         STORE_quick   ; inline operand = 11
  $A0EC  0B                         LOADL_quick   ; inline operand = 11
  $A0ED  53                         LOADR_qimm   ; inline operand = 3
  $A0EE  C6                         UCMPLT
  $A0EF  D7 DF A0                   JUMPT_abs              $A0DF
  $A0F2  0A                         LOADL_quick   ; inline operand = 10
  $A0F3  CF                         RETURN

; ============================================================
; sub $A0F4   (frame_off=+0, body @ $A0F9)
; ============================================================
  $A0F9  0C                         LOADL_quick   ; inline operand = 12
  $A0FA  8F 11                      BYTE_ADD_imm1          +17
  $A0FC  D3                         BYTE_DEREF
  $A0FD  8B 3F                      BYTE_LOADR_imm1        +63
  $A0FF  DA                         AND
  $A100  57                         LOADR_qimm   ; inline operand = 7
  $A101  C7                         UCMPLE
  $A102  D8 0F A1                   JUMPF_abs              $A10F
  $A105  0C                         LOADL_quick   ; inline operand = 12
  $A106  74                         ADD_qimm   ; inline operand = 4
  $A107  D3                         BYTE_DEREF
  $A108  8C FF 00                   LOADR_imm2             $00FF
  $A10B  C1                         CMPNE
  $A10C  D7 13 A1                   JUMPT_abs              $A113
 >$A10F  40                         LOADL_qimm   ; inline operand = 0
  $A110  D6 14 A1                   JUMP_abs               $A114
 >$A113  41                         LOADL_qimm   ; inline operand = 1
 >$A114  CF                         RETURN

; ============================================================
; sub $A115   (frame_off=+0, body @ $A11A)
; ============================================================
  $A11A  0C                         LOADL_quick   ; inline operand = 12
  $A11B  8F 11                      BYTE_ADD_imm1          +17
  $A11D  D3                         BYTE_DEREF
  $A11E  8C 80 00                   LOADR_imm2             $0080
  $A121  DA                         AND
  $A122  D8 2D A1                   JUMPF_abs              $A12D
  $A125  3C                         PUSH_quick   ; inline operand = 12
  $A126  E9 F4 A0 02                CALL_abs_imm1          $A0F4 (officer_active) {bytecode}, $02
  $A12A  D7 31 A1                   JUMPT_abs              $A131
 >$A12D  40                         LOADL_qimm   ; inline operand = 0
  $A12E  D6 32 A1                   JUMP_abs               $A132
 >$A131  41                         LOADL_qimm   ; inline operand = 1
 >$A132  CF                         RETURN

; ============================================================
; sub $A133   (frame_off=-4, body @ $A138)
; ============================================================
  $A138  0C                         LOADL_quick   ; inline operand = 12
  $A139  8F 11                      BYTE_ADD_imm1          +17
  $A13B  D3                         BYTE_DEREF
  $A13C  8B 3F                      BYTE_LOADR_imm1        +63
  $A13E  DA                         AND
  $A13F  A2 FF FF                   BYTE_STORE_far         $FFFF
  $A142  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A145  8B 20                      BYTE_LOADR_imm1        +32
  $A147  C0                         CMPEQ
  $A148  D8 4F A1                   JUMPF_abs              $A14F
  $A14B  8A 84 BE                   LOADL_imm2             $BE84 (msg_died)
  $A14E  CF                         RETURN
 >$A14F  0C                         LOADL_quick   ; inline operand = 12
  $A150  74                         ADD_qimm   ; inline operand = 4
  $A151  D3                         BYTE_DEREF
  $A152  8B 18                      BYTE_LOADR_imm1        +24
  $A154  B5                         MULT
  $A155  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $A158  BB                         ADD
  $A159  2A                         STORE_quick   ; inline operand = 10
  $A15A  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A15D  8B 21                      BYTE_LOADR_imm1        +33
  $A15F  C0                         CMPEQ
  $A160  D8 82 A1                   JUMPF_abs              $A182
  $A163  0A                         LOADL_quick   ; inline operand = 10
  $A164  8F 16                      BYTE_ADD_imm1          +22
  $A166  B0                         DEREF
  $A167  D8 82 A1                   JUMPF_abs              $A182
  $A16A  0A                         LOADL_quick   ; inline operand = 10
  $A16B  8F 16                      BYTE_ADD_imm1          +22
  $A16D  B0                         DEREF
  $A16E  73                         ADD_qimm   ; inline operand = 3
  $A16F  D3                         BYTE_DEREF
  $A170  8B 12                      BYTE_LOADR_imm1        +18
  $A172  B5                         MULT
  $A173  8C 16 60                   LOADR_imm2             $6016
  $A176  BB                         ADD
  $A177  D3                         BYTE_DEREF
  $A178  8B 3F                      BYTE_LOADR_imm1        +63
  $A17A  DA                         AND
  $A17B  D8 82 A1                   JUMPF_abs              $A182
  $A17E  8A 89 BE                   LOADL_imm2             $BE89 (msg_become_a_prisoner_be89)
  $A181  CF                         RETURN
 >$A182  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A185  8B 10                      BYTE_LOADR_imm1        +16
  $A187  DA                         AND
  $A188  D8 A8 A1                   JUMPF_abs              $A1A8
  $A18B  89 16                      BYTE_LOADL_imm1        +22
  $A18D  A2 FE FF                   BYTE_STORE_far         $FFFE
  $A190  8A CF 00                   LOADL_imm2             $00CF
  $A193  D6 9D A1                   JUMP_abs               $A19D
 >$A196  48                         LOADL_qimm   ; inline operand = 8
  $A197  A2 FE FF                   BYTE_STORE_far         $FFFE
  $A19A  8A DF 00                   LOADL_imm2             $00DF
 >$A19D  CD                         SWAP
  $A19E  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A1A1  DA                         AND
  $A1A2  A2 FF FF                   BYTE_STORE_far         $FFFF
  $A1A5  D6 B5 A1                   JUMP_abs               $A1B5
 >$A1A8  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A1AB  8B 20                      BYTE_LOADR_imm1        +32
  $A1AD  DA                         AND
  $A1AE  D7 96 A1                   JUMPT_abs              $A196
  $A1B1  40                         LOADL_qimm   ; inline operand = 0
  $A1B2  A2 FE FF                   BYTE_STORE_far         $FFFE
 >$A1B5  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $A1B8  B3                         PUSHL
  $A1B9  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A1BC  B4                         POPR
  $A1BD  BB                         ADD
  $A1BE  D2                         LSHIFT1
  $A1BF  8C 5C F3                   LOADR_imm2             $F35C (tbl_officer_fate_msg)
  $A1C2  BB                         ADD
  $A1C3  B0                         DEREF
  $A1C4  CF                         RETURN

; ============================================================
; sub $A1C5   (frame_off=-318, body @ $A1CA)
; ============================================================
  $A1CA  40                         LOADL_qimm   ; inline operand = 0
  $A1CB  D6 FB A1                   JUMP_abs               $A1FB
 >$A1CE  DE 94 FF                   LEAL_far               $FF94
  $A1D1  B3                         PUSHL
  $A1D2  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A1D5  D2                         LSHIFT1
  $A1D6  B4                         POPR
  $A1D7  BB                         ADD
  $A1D8  B3                         PUSHL
  $A1D9  40                         LOADL_qimm   ; inline operand = 0
  $A1DA  B1                         POPSTORE
  $A1DB  DE CA FE                   LEAL_far               $FECA
  $A1DE  B3                         PUSHL
  $A1DF  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A1E2  D2                         LSHIFT1
  $A1E3  D2                         LSHIFT1
  $A1E4  B4                         POPR
  $A1E5  BB                         ADD
  $A1E6  B3                         PUSHL
  $A1E7  40                         LOADL_qimm   ; inline operand = 0
  $A1E8  B1                         POPSTORE
  $A1E9  DE CC FE                   LEAL_far               $FECC
  $A1EC  B3                         PUSHL
  $A1ED  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A1F0  D2                         LSHIFT1
  $A1F1  D2                         LSHIFT1
  $A1F2  B4                         POPR
  $A1F3  BB                         ADD
  $A1F4  B3                         PUSHL
  $A1F5  40                         LOADL_qimm   ; inline operand = 0
  $A1F6  B1                         POPSTORE
  $A1F7  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A1FA  D0                         INC
 >$A1FB  A2 FF FF                   BYTE_STORE_far         $FFFF
  $A1FE  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A201  8B 31                      BYTE_LOADR_imm1        +49
  $A203  C6                         UCMPLT
  $A204  D7 CE A1                   JUMPT_abs              $A1CE
  $A207  40                         LOADL_qimm   ; inline operand = 0
  $A208  D6 91 A2                   JUMP_abs               $A291
 >$A20B  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $A20E  B3                         PUSHL
  $A20F  E9 F7 D1 02                CALL_abs_imm1          $D1F7 (list_walk_77ed) {bytecode}, $02
  $A213  D6 5F A2                   JUMP_abs               $A25F
 >$A216  39                         PUSH_quick   ; inline operand = 9
  $A217  E9 F4 A0 02                CALL_abs_imm1          $A0F4 (officer_active) {bytecode}, $02
  $A21B  D8 58 A2                   JUMPF_abs              $A258
  $A21E  39                         PUSH_quick   ; inline operand = 9
  $A21F  E9 6D D7 02                CALL_abs_imm1          $D76D (is_recruitable) {bytecode}, $02
  $A223  D7 5D A2                   JUMPT_abs              $A25D
  $A226  09                         LOADL_quick   ; inline operand = 9
  $A227  74                         ADD_qimm   ; inline operand = 4
  $A228  D3                         BYTE_DEREF
  $A229  A2 FF FF                   BYTE_STORE_far         $FFFF
  $A22C  DE 94 FF                   LEAL_far               $FF94
  $A22F  B3                         PUSHL
  $A230  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A233  D2                         LSHIFT1
  $A234  B4                         POPR
  $A235  BB                         ADD
  $A236  B3                         PUSHL
  $A237  41                         LOADL_qimm   ; inline operand = 1
  $A238  B1                         POPSTORE
  $A239  09                         LOADL_quick   ; inline operand = 9
  $A23A  8F 10                      BYTE_ADD_imm1          +16
  $A23C  D3                         BYTE_DEREF
  $A23D  B3                         PUSHL
  $A23E  DE CA FE                   LEAL_far               $FECA
  $A241  B3                         PUSHL
  $A242  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $A245  D2                         LSHIFT1
  $A246  B3                         PUSHL
  $A247  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A24A  D2                         LSHIFT1
  $A24B  D2                         LSHIFT1
  $A24C  B4                         POPR
  $A24D  BB                         ADD
  $A24E  B4                         POPR
  $A24F  BB                         ADD
  $A250  B4                         POPR
  $A251  B3                         PUSHL
  $A252  B0                         DEREF
  $A253  BB                         ADD
  $A254  B1                         POPSTORE
  $A255  D6 5D A2                   JUMP_abs               $A25D
 >$A258  09                         LOADL_quick   ; inline operand = 9
  $A259  7D                         ADD_qimm   ; inline operand = 13
  $A25A  B3                         PUSHL
  $A25B  40                         LOADL_qimm   ; inline operand = 0
  $A25C  D4                         BYTE_POPSTORE
 >$A25D  08                         LOADL_quick   ; inline operand = 8
  $A25E  77                         ADD_qimm   ; inline operand = 7
 >$A25F  28                         STORE_quick   ; inline operand = 8
  $A260  08                         LOADL_quick   ; inline operand = 8
  $A261  B0                         DEREF
  $A262  29                         STORE_quick   ; inline operand = 9
  $A263  D7 16 A2                   JUMPT_abs              $A216
  $A266  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $A269  B3                         PUSHL
  $A26A  E9 4F DD 02                CALL_abs_imm1          $DD4F (list77df_elem) {bytecode}, $02
  $A26E  27                         STORE_quick   ; inline operand = 7
  $A26F  DE C6 FE                   LEAL_far               $FEC6
  $A272  B3                         PUSHL
  $A273  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $A276  D2                         LSHIFT1
  $A277  B4                         POPR
  $A278  BB                         ADD
  $A279  B3                         PUSHL
  $A27A  07                         LOADL_quick   ; inline operand = 7
  $A27B  72                         ADD_qimm   ; inline operand = 2
  $A27C  D3                         BYTE_DEREF
  $A27D  B1                         POPSTORE
  $A27E  DE C2 FE                   LEAL_far               $FEC2
  $A281  B3                         PUSHL
  $A282  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $A285  D2                         LSHIFT1
  $A286  B4                         POPR
  $A287  BB                         ADD
  $A288  B3                         PUSHL
  $A289  07                         LOADL_quick   ; inline operand = 7
  $A28A  D0                         INC
  $A28B  D3                         BYTE_DEREF
  $A28C  B1                         POPSTORE
  $A28D  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $A290  D0                         INC
 >$A291  A2 FE FF                   BYTE_STORE_far         $FFFE
  $A294  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $A297  52                         LOADR_qimm   ; inline operand = 2
  $A298  C6                         UCMPLT
  $A299  D7 0B A2                   JUMPT_abs              $A20B
  $A29C  AC 74 B2                   CALL_abs               $B274 (battle_attacker_prefecture) {bytecode}
  $A29F  2A                         STORE_quick   ; inline operand = 10
  $A2A0  DE 94 FF                   LEAL_far               $FF94
  $A2A3  B3                         PUSHL
  $A2A4  0A                         LOADL_quick   ; inline operand = 10
  $A2A5  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $A2A8  BC                         SUB
  $A2A9  8B 18                      BYTE_LOADR_imm1        +24
  $A2AB  B8                         UDIV
  $A2AC  D2                         LSHIFT1
  $A2AD  B4                         POPR
  $A2AE  BB                         ADD
  $A2AF  B3                         PUSHL
  $A2B0  41                         LOADL_qimm   ; inline operand = 1
  $A2B1  B1                         POPSTORE
  $A2B2  AC 61 B2                   CALL_abs               $B261 (battle_defender_prefecture) {bytecode}
  $A2B5  2A                         STORE_quick   ; inline operand = 10
  $A2B6  DE 94 FF                   LEAL_far               $FF94
  $A2B9  B3                         PUSHL
  $A2BA  0A                         LOADL_quick   ; inline operand = 10
  $A2BB  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $A2BE  BC                         SUB
  $A2BF  8B 18                      BYTE_LOADR_imm1        +24
  $A2C1  B8                         UDIV
  $A2C2  D2                         LSHIFT1
  $A2C3  B4                         POPR
  $A2C4  BB                         ADD
  $A2C5  B3                         PUSHL
  $A2C6  41                         LOADL_qimm   ; inline operand = 1
  $A2C7  B1                         POPSTORE
  $A2C8  40                         LOADL_qimm   ; inline operand = 0
  $A2C9  D6 E5 A3                   JUMP_abs               $A3E5
 >$A2CC  DE 94 FF                   LEAL_far               $FF94
  $A2CF  B3                         PUSHL
  $A2D0  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A2D3  D2                         LSHIFT1
  $A2D4  B4                         POPR
  $A2D5  BB                         ADD
  $A2D6  B0                         DEREF
  $A2D7  D8 E1 A3                   JUMPF_abs              $A3E1
  $A2DA  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A2DD  8B 18                      BYTE_LOADR_imm1        +24
  $A2DF  B5                         MULT
  $A2E0  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $A2E3  BB                         ADD
  $A2E4  2A                         STORE_quick   ; inline operand = 10
  $A2E5  3A                         PUSH_quick   ; inline operand = 10
  $A2E6  8E 2F A2                   PUSH_imm2              $A22F
  $A2E9  8E F0 00                   PUSH_imm2              $00F0
  $A2EC  62                         PUSH_qimm   ; inline operand = 2
  $A2ED  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $A2F1  3A                         PUSH_quick   ; inline operand = 10
  $A2F2  E9 35 D0 02                CALL_abs_imm1          $D035 (list_sum_field16) {bytecode}, $02
  $A2F6  85 92                      STORE_near             $92
  $A2F8  0A                         LOADL_quick   ; inline operand = 10
  $A2F9  8F 13                      BYTE_ADD_imm1          +19
  $A2FB  D3                         BYTE_DEREF
  $A2FC  85 90                      STORE_near             $90
  $A2FE  0A                         LOADL_quick   ; inline operand = 10
  $A2FF  8F 14                      BYTE_ADD_imm1          +20
  $A301  D3                         BYTE_DEREF
  $A302  85 8E                      STORE_near             $8E
  $A304  81 92                      LOADL_near             $92
  $A306  D7 17 A3                   JUMPT_abs              $A317
  $A309  0A                         LOADL_quick   ; inline operand = 10
  $A30A  8F 13                      BYTE_ADD_imm1          +19
  $A30C  B3                         PUSHL
  $A30D  40                         LOADL_qimm   ; inline operand = 0
  $A30E  D4                         BYTE_POPSTORE
  $A30F  0A                         LOADL_quick   ; inline operand = 10
  $A310  8F 14                      BYTE_ADD_imm1          +20
  $A312  B3                         PUSHL
  $A313  40                         LOADL_qimm   ; inline operand = 0
  $A314  D6 E0 A3                   JUMP_abs               $A3E0
 >$A317  DE CA FE                   LEAL_far               $FECA
  $A31A  B3                         PUSHL
  $A31B  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A31E  D2                         LSHIFT1
  $A31F  D2                         LSHIFT1
  $A320  B4                         POPR
  $A321  BB                         ADD
  $A322  B0                         DEREF
  $A323  B3                         PUSHL
  $A324  DE 92 FF                   LEAL_far               $FF92
  $A327  B3                         PUSHL
  $A328  E9 75 E1 04                CALL_abs_imm1          $E175 (sub_word_saturating) {bytecode}, $04
  $A32C  DE CC FE                   LEAL_far               $FECC
  $A32F  B3                         PUSHL
  $A330  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A333  D2                         LSHIFT1
  $A334  D2                         LSHIFT1
  $A335  B4                         POPR
  $A336  BB                         ADD
  $A337  B0                         DEREF
  $A338  B3                         PUSHL
  $A339  DE 92 FF                   LEAL_far               $FF92
  $A33C  B3                         PUSHL
  $A33D  E9 75 E1 04                CALL_abs_imm1          $E175 (sub_word_saturating) {bytecode}, $04
  $A341  DE CA FE                   LEAL_far               $FECA
  $A344  B3                         PUSHL
  $A345  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A348  D2                         LSHIFT1
  $A349  D2                         LSHIFT1
  $A34A  B4                         POPR
  $A34B  BB                         ADD
  $A34C  B0                         DEREF
  $A34D  B3                         PUSHL
  $A34E  88 C6 FE                   PUSH_far               $FEC6
  $A351  87 92                      PUSH_near              $92
  $A353  87 90                      PUSH_near              $90
  $A355  E9 CC E1 08                CALL_abs_imm1          $E1CC (blend_pct_clamped100) {bytecode}, $08
  $A359  85 90                      STORE_near             $90
  $A35B  DE CA FE                   LEAL_far               $FECA
  $A35E  B3                         PUSHL
  $A35F  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A362  D2                         LSHIFT1
  $A363  D2                         LSHIFT1
  $A364  B4                         POPR
  $A365  BB                         ADD
  $A366  B0                         DEREF
  $A367  B3                         PUSHL
  $A368  88 C2 FE                   PUSH_far               $FEC2
  $A36B  87 92                      PUSH_near              $92
  $A36D  87 8E                      PUSH_near              $8E
  $A36F  E9 CC E1 08                CALL_abs_imm1          $E1CC (blend_pct_clamped100) {bytecode}, $08
  $A373  85 8E                      STORE_near             $8E
  $A375  DE CA FE                   LEAL_far               $FECA
  $A378  B3                         PUSHL
  $A379  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A37C  D2                         LSHIFT1
  $A37D  D2                         LSHIFT1
  $A37E  B4                         POPR
  $A37F  BB                         ADD
  $A380  B0                         DEREF
  $A381  CD                         SWAP
  $A382  81 92                      LOADL_near             $92
  $A384  BB                         ADD
  $A385  85 92                      STORE_near             $92
  $A387  DE CC FE                   LEAL_far               $FECC
  $A38A  B3                         PUSHL
  $A38B  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A38E  D2                         LSHIFT1
  $A38F  D2                         LSHIFT1
  $A390  B4                         POPR
  $A391  BB                         ADD
  $A392  B0                         DEREF
  $A393  B3                         PUSHL
  $A394  88 C8 FE                   PUSH_far               $FEC8
  $A397  87 92                      PUSH_near              $92
  $A399  87 90                      PUSH_near              $90
  $A39B  E9 CC E1 08                CALL_abs_imm1          $E1CC (blend_pct_clamped100) {bytecode}, $08
  $A39F  85 90                      STORE_near             $90
  $A3A1  DE CC FE                   LEAL_far               $FECC
  $A3A4  B3                         PUSHL
  $A3A5  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A3A8  D2                         LSHIFT1
  $A3A9  D2                         LSHIFT1
  $A3AA  B4                         POPR
  $A3AB  BB                         ADD
  $A3AC  B0                         DEREF
  $A3AD  B3                         PUSHL
  $A3AE  88 C4 FE                   PUSH_far               $FEC4
  $A3B1  87 92                      PUSH_near              $92
  $A3B3  87 8E                      PUSH_near              $8E
  $A3B5  E9 CC E1 08                CALL_abs_imm1          $E1CC (blend_pct_clamped100) {bytecode}, $08
  $A3B9  85 8E                      STORE_near             $8E
  $A3BB  0A                         LOADL_quick   ; inline operand = 10
  $A3BC  8F 13                      BYTE_ADD_imm1          +19
  $A3BE  B3                         PUSHL
  $A3BF  8D 64                      BYTE_PUSH_imm1         +100
  $A3C1  87 90                      PUSH_near              $90
  $A3C3  6F                         PUSH_qimm   ; inline operand = 15
  $A3C4  E9 A9 F2 04                CALL_abs_imm1          $F2A9 (max16) {native}, $04
  $A3C8  B3                         PUSHL
  $A3C9  E9 A5 F2 04                CALL_abs_imm1          $F2A5 (min16) {native}, $04
  $A3CD  D4                         BYTE_POPSTORE
  $A3CE  0A                         LOADL_quick   ; inline operand = 10
  $A3CF  8F 14                      BYTE_ADD_imm1          +20
  $A3D1  B3                         PUSHL
  $A3D2  8D 64                      BYTE_PUSH_imm1         +100
  $A3D4  87 8E                      PUSH_near              $8E
  $A3D6  6F                         PUSH_qimm   ; inline operand = 15
  $A3D7  E9 A9 F2 04                CALL_abs_imm1          $F2A9 (max16) {native}, $04
  $A3DB  B3                         PUSHL
  $A3DC  E9 A5 F2 04                CALL_abs_imm1          $F2A5 (min16) {native}, $04
 >$A3E0  D4                         BYTE_POPSTORE
 >$A3E1  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A3E4  D0                         INC
 >$A3E5  A2 FF FF                   BYTE_STORE_far         $FFFF
  $A3E8  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A3EB  8B 31                      BYTE_LOADR_imm1        +49
  $A3ED  C6                         UCMPLT
  $A3EE  D7 CC A2                   JUMPT_abs              $A2CC
  $A3F1  CF                         RETURN

; ============================================================
; sub $A3F2   (frame_off=-106, body @ $A3F7)
; ============================================================
  $A3F7  40                         LOADL_qimm   ; inline operand = 0
  $A3F8  2A                         STORE_quick   ; inline operand = 10
 >$A3F9  DE 96 FF                   LEAL_far               $FF96
  $A3FC  B3                         PUSHL
  $A3FD  0A                         LOADL_quick   ; inline operand = 10
  $A3FE  D2                         LSHIFT1
  $A3FF  B4                         POPR
  $A400  BB                         ADD
  $A401  B3                         PUSHL
  $A402  40                         LOADL_qimm   ; inline operand = 0
  $A403  B1                         POPSTORE
  $A404  0A                         LOADL_quick   ; inline operand = 10
  $A405  D0                         INC
  $A406  2A                         STORE_quick   ; inline operand = 10
  $A407  0A                         LOADL_quick   ; inline operand = 10
  $A408  8B 31                      BYTE_LOADR_imm1        +49
  $A40A  C6                         UCMPLT
  $A40B  D7 F9 A3                   JUMPT_abs              $A3F9
  $A40E  0C                         LOADL_quick   ; inline operand = 12
  $A40F  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $A412  BC                         SUB
  $A413  8B 12                      BYTE_LOADR_imm1        +18
  $A415  B8                         UDIV
  $A416  A2 FF FF                   BYTE_STORE_far         $FFFF
  $A419  0C                         LOADL_quick   ; inline operand = 12
  $A41A  74                         ADD_qimm   ; inline operand = 4
  $A41B  D3                         BYTE_DEREF
  $A41C  A2 FE FF                   BYTE_STORE_far         $FFFE
  $A41F  8A 05 60                   LOADL_imm2             $6005 (char_array)
  $A422  29                         STORE_quick   ; inline operand = 9
  $A423  40                         LOADL_qimm   ; inline operand = 0
  $A424  2A                         STORE_quick   ; inline operand = 10
  $A425  D6 69 A4                   JUMP_abs               $A469
 >$A428  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A42B  B3                         PUSHL
  $A42C  09                         LOADL_quick   ; inline operand = 9
  $A42D  73                         ADD_qimm   ; inline operand = 3
  $A42E  D3                         BYTE_DEREF
  $A42F  B4                         POPR
  $A430  C0                         CMPEQ
  $A431  D8 5F A4                   JUMPF_abs              $A45F
  $A434  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $A437  B3                         PUSHL
  $A438  09                         LOADL_quick   ; inline operand = 9
  $A439  74                         ADD_qimm   ; inline operand = 4
  $A43A  D3                         BYTE_DEREF
  $A43B  B4                         POPR
  $A43C  C1                         CMPNE
  $A43D  D8 5F A4                   JUMPF_abs              $A45F
  $A440  09                         LOADL_quick   ; inline operand = 9
  $A441  8F 11                      BYTE_ADD_imm1          +17
  $A443  D3                         BYTE_DEREF
  $A444  8B 3F                      BYTE_LOADR_imm1        +63
  $A446  DA                         AND
  $A447  57                         LOADR_qimm   ; inline operand = 7
  $A448  C7                         UCMPLE
  $A449  D8 5F A4                   JUMPF_abs              $A45F
  $A44C  39                         PUSH_quick   ; inline operand = 9
  $A44D  61                         PUSH_qimm   ; inline operand = 1
  $A44E  E9 38 AC 04                CALL_abs_imm1          $AC38 (capture_officer) {bytecode}, $04
  $A452  DE 96 FF                   LEAL_far               $FF96
  $A455  B3                         PUSHL
  $A456  09                         LOADL_quick   ; inline operand = 9
  $A457  74                         ADD_qimm   ; inline operand = 4
  $A458  D3                         BYTE_DEREF
  $A459  D2                         LSHIFT1
  $A45A  B4                         POPR
  $A45B  BB                         ADD
  $A45C  B3                         PUSHL
  $A45D  41                         LOADL_qimm   ; inline operand = 1
  $A45E  B1                         POPSTORE
 >$A45F  09                         LOADL_quick   ; inline operand = 9
  $A460  8F 12                      BYTE_ADD_imm1          +18
  $A462  29                         STORE_quick   ; inline operand = 9
  $A463  8F EE                      BYTE_ADD_imm1          -18
  $A465  0A                         LOADL_quick   ; inline operand = 10
  $A466  D0                         INC
  $A467  2A                         STORE_quick   ; inline operand = 10
  $A468  D1                         DEC
 >$A469  0A                         LOADL_quick   ; inline operand = 10
  $A46A  8C FF 00                   LOADR_imm2             $00FF
  $A46D  C6                         UCMPLT
  $A46E  D7 28 A4                   JUMPT_abs              $A428
  $A471  40                         LOADL_qimm   ; inline operand = 0
  $A472  2A                         STORE_quick   ; inline operand = 10
  $A473  8A 3A 73                   LOADL_imm2             $733A (prefecture_array)
  $A476  28                         STORE_quick   ; inline operand = 8
  $A477  D6 A4 A4                   JUMP_abs               $A4A4
 >$A47A  DE 96 FF                   LEAL_far               $FF96
  $A47D  B3                         PUSHL
  $A47E  0A                         LOADL_quick   ; inline operand = 10
  $A47F  D2                         LSHIFT1
  $A480  B4                         POPR
  $A481  BB                         ADD
  $A482  B0                         DEREF
  $A483  D8 9A A4                   JUMPF_abs              $A49A
  $A486  0A                         LOADL_quick   ; inline operand = 10
  $A487  8C 90 72                   LOADR_imm2             $7290 (prefecture_flag)
  $A48A  BB                         ADD
  $A48B  B3                         PUSHL
  $A48C  40                         LOADL_qimm   ; inline operand = 0
  $A48D  D4                         BYTE_POPSTORE
  $A48E  38                         PUSH_quick   ; inline operand = 8
  $A48F  8E 2F A2                   PUSH_imm2              $A22F
  $A492  8E F0 00                   PUSH_imm2              $00F0
  $A495  62                         PUSH_qimm   ; inline operand = 2
  $A496  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
 >$A49A  0A                         LOADL_quick   ; inline operand = 10
  $A49B  D0                         INC
  $A49C  2A                         STORE_quick   ; inline operand = 10
  $A49D  D1                         DEC
  $A49E  08                         LOADL_quick   ; inline operand = 8
  $A49F  8F 18                      BYTE_ADD_imm1          +24
  $A4A1  28                         STORE_quick   ; inline operand = 8
  $A4A2  8F E8                      BYTE_ADD_imm1          -24
 >$A4A4  0A                         LOADL_quick   ; inline operand = 10
  $A4A5  8B 31                      BYTE_LOADR_imm1        +49
  $A4A7  C6                         UCMPLT
  $A4A8  D7 7A A4                   JUMPT_abs              $A47A
  $A4AB  CF                         RETURN

; ============================================================
; sub $A4AC   (frame_off=-7, body @ $A4B1)
; ============================================================
  $A4B1  0C                         LOADL_quick   ; inline operand = 12
  $A4B2  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $A4B5  BC                         SUB
  $A4B6  8B 12                      BYTE_LOADR_imm1        +18
  $A4B8  B8                         UDIV
  $A4B9  A2 FD FF                   BYTE_STORE_far         $FFFD
  $A4BC  8A 05 60                   LOADL_imm2             $6005 (char_array)
  $A4BF  85 FB                      STORE_near             $FB
  $A4C1  40                         LOADL_qimm   ; inline operand = 0
  $A4C2  2B                         STORE_quick   ; inline operand = 11
  $A4C3  D6 F6 A4                   JUMP_abs               $A4F6
 >$A4C6  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $A4C9  B3                         PUSHL
  $A4CA  81 FB                      LOADL_near             $FB
  $A4CC  73                         ADD_qimm   ; inline operand = 3
  $A4CD  D3                         BYTE_DEREF
  $A4CE  B4                         POPR
  $A4CF  C0                         CMPEQ
  $A4D0  D8 EA A4                   JUMPF_abs              $A4EA
  $A4D3  81 FB                      LOADL_near             $FB
  $A4D5  1C                         LOADR_quick   ; inline operand = 12
  $A4D6  C1                         CMPNE
  $A4D7  D8 EA A4                   JUMPF_abs              $A4EA
  $A4DA  87 FB                      PUSH_near              $FB
  $A4DC  E9 15 A1 02                CALL_abs_imm1          $A115 (officer_present) {bytecode}, $02
  $A4E0  D8 EA A4                   JUMPF_abs              $A4EA
  $A4E3  87 FB                      PUSH_near              $FB
  $A4E5  61                         PUSH_qimm   ; inline operand = 1
  $A4E6  E9 38 AC 04                CALL_abs_imm1          $AC38 (capture_officer) {bytecode}, $04
 >$A4EA  81 FB                      LOADL_near             $FB
  $A4EC  8F 12                      BYTE_ADD_imm1          +18
  $A4EE  85 FB                      STORE_near             $FB
  $A4F0  8F EE                      BYTE_ADD_imm1          -18
  $A4F2  0B                         LOADL_quick   ; inline operand = 11
  $A4F3  D0                         INC
  $A4F4  2B                         STORE_quick   ; inline operand = 11
  $A4F5  D1                         DEC
 >$A4F6  0B                         LOADL_quick   ; inline operand = 11
  $A4F7  8C FF 00                   LOADR_imm2             $00FF
  $A4FA  C6                         UCMPLT
  $A4FB  D7 C6 A4                   JUMPT_abs              $A4C6
  $A4FE  CF                         RETURN

; ============================================================
; sub $A4FF   (frame_off=-106, body @ $A504)
; ============================================================
  $A504  40                         LOADL_qimm   ; inline operand = 0
  $A505  2A                         STORE_quick   ; inline operand = 10
 >$A506  DE 96 FF                   LEAL_far               $FF96
  $A509  B3                         PUSHL
  $A50A  0A                         LOADL_quick   ; inline operand = 10
  $A50B  D2                         LSHIFT1
  $A50C  B4                         POPR
  $A50D  BB                         ADD
  $A50E  B3                         PUSHL
  $A50F  40                         LOADL_qimm   ; inline operand = 0
  $A510  B1                         POPSTORE
  $A511  0A                         LOADL_quick   ; inline operand = 10
  $A512  D0                         INC
  $A513  2A                         STORE_quick   ; inline operand = 10
  $A514  0A                         LOADL_quick   ; inline operand = 10
  $A515  8B 31                      BYTE_LOADR_imm1        +49
  $A517  C6                         UCMPLT
  $A518  D7 06 A5                   JUMPT_abs              $A506
  $A51B  0C                         LOADL_quick   ; inline operand = 12
  $A51C  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $A51F  BC                         SUB
  $A520  8B 12                      BYTE_LOADR_imm1        +18
  $A522  B8                         UDIV
  $A523  A2 FF FF                   BYTE_STORE_far         $FFFF
  $A526  0D                         LOADL_quick   ; inline operand = 13
  $A527  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $A52A  BC                         SUB
  $A52B  8B 12                      BYTE_LOADR_imm1        +18
  $A52D  B8                         UDIV
  $A52E  A2 FE FF                   BYTE_STORE_far         $FFFE
  $A531  8A 05 60                   LOADL_imm2             $6005 (char_array)
  $A534  29                         STORE_quick   ; inline operand = 9
  $A535  40                         LOADL_qimm   ; inline operand = 0
  $A536  2A                         STORE_quick   ; inline operand = 10
  $A537  D6 9F A5                   JUMP_abs               $A59F
 >$A53A  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A53D  B3                         PUSHL
  $A53E  09                         LOADL_quick   ; inline operand = 9
  $A53F  73                         ADD_qimm   ; inline operand = 3
  $A540  D3                         BYTE_DEREF
  $A541  B4                         POPR
  $A542  C0                         CMPEQ
  $A543  D8 95 A5                   JUMPF_abs              $A595
  $A546  09                         LOADL_quick   ; inline operand = 9
  $A547  8F 11                      BYTE_ADD_imm1          +17
  $A549  D3                         BYTE_DEREF
  $A54A  8C 80 00                   LOADR_imm2             $0080
  $A54D  DA                         AND
  $A54E  D8 95 A5                   JUMPF_abs              $A595
  $A551  09                         LOADL_quick   ; inline operand = 9
  $A552  8F 11                      BYTE_ADD_imm1          +17
  $A554  D3                         BYTE_DEREF
  $A555  8B 3F                      BYTE_LOADR_imm1        +63
  $A557  DA                         AND
  $A558  57                         LOADR_qimm   ; inline operand = 7
  $A559  C7                         UCMPLE
  $A55A  D8 95 A5                   JUMPF_abs              $A595
  $A55D  09                         LOADL_quick   ; inline operand = 9
  $A55E  8F 11                      BYTE_ADD_imm1          +17
  $A560  D3                         BYTE_DEREF
  $A561  8B 3F                      BYTE_LOADR_imm1        +63
  $A563  DA                         AND
  $A564  56                         LOADR_qimm   ; inline operand = 6
  $A565  C0                         CMPEQ
  $A566  D7 75 A5                   JUMPT_abs              $A575
  $A569  09                         LOADL_quick   ; inline operand = 9
  $A56A  8F 11                      BYTE_ADD_imm1          +17
  $A56C  D3                         BYTE_DEREF
  $A56D  8B 3F                      BYTE_LOADR_imm1        +63
  $A56F  DA                         AND
  $A570  57                         LOADR_qimm   ; inline operand = 7
  $A571  C0                         CMPEQ
  $A572  D8 7B A5                   JUMPF_abs              $A57B
 >$A575  65                         PUSH_qimm   ; inline operand = 5
  $A576  39                         PUSH_quick   ; inline operand = 9
  $A577  E9 18 D2 04                CALL_abs_imm1          $D218 (set_officer_type) {bytecode}, $04
 >$A57B  09                         LOADL_quick   ; inline operand = 9
  $A57C  73                         ADD_qimm   ; inline operand = 3
  $A57D  B3                         PUSHL
  $A57E  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $A581  D4                         BYTE_POPSTORE
  $A582  3D                         PUSH_quick   ; inline operand = 13
  $A583  39                         PUSH_quick   ; inline operand = 9
  $A584  E9 BF AD 04                CALL_abs_imm1          $ADBF (set_loyalty_after_capture) {bytecode}, $04
  $A588  DE 96 FF                   LEAL_far               $FF96
  $A58B  B3                         PUSHL
  $A58C  09                         LOADL_quick   ; inline operand = 9
  $A58D  74                         ADD_qimm   ; inline operand = 4
  $A58E  D3                         BYTE_DEREF
  $A58F  D2                         LSHIFT1
  $A590  B4                         POPR
  $A591  BB                         ADD
  $A592  B3                         PUSHL
  $A593  41                         LOADL_qimm   ; inline operand = 1
  $A594  B1                         POPSTORE
 >$A595  09                         LOADL_quick   ; inline operand = 9
  $A596  8F 12                      BYTE_ADD_imm1          +18
  $A598  29                         STORE_quick   ; inline operand = 9
  $A599  8F EE                      BYTE_ADD_imm1          -18
  $A59B  0A                         LOADL_quick   ; inline operand = 10
  $A59C  D0                         INC
  $A59D  2A                         STORE_quick   ; inline operand = 10
  $A59E  D1                         DEC
 >$A59F  0A                         LOADL_quick   ; inline operand = 10
  $A5A0  8C FF 00                   LOADR_imm2             $00FF
  $A5A3  C6                         UCMPLT
  $A5A4  D7 3A A5                   JUMPT_abs              $A53A
  $A5A7  DE 96 FF                   LEAL_far               $FF96
  $A5AA  B3                         PUSHL
  $A5AB  AC 74 B2                   CALL_abs               $B274 (battle_attacker_prefecture) {bytecode}
  $A5AE  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $A5B1  BC                         SUB
  $A5B2  8B 18                      BYTE_LOADR_imm1        +24
  $A5B4  B8                         UDIV
  $A5B5  D2                         LSHIFT1
  $A5B6  B4                         POPR
  $A5B7  BB                         ADD
  $A5B8  B3                         PUSHL
  $A5B9  41                         LOADL_qimm   ; inline operand = 1
  $A5BA  B1                         POPSTORE
  $A5BB  DE 96 FF                   LEAL_far               $FF96
  $A5BE  B3                         PUSHL
  $A5BF  AC 61 B2                   CALL_abs               $B261 (battle_defender_prefecture) {bytecode}
  $A5C2  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $A5C5  BC                         SUB
  $A5C6  8B 18                      BYTE_LOADR_imm1        +24
  $A5C8  B8                         UDIV
  $A5C9  D2                         LSHIFT1
  $A5CA  B4                         POPR
  $A5CB  BB                         ADD
  $A5CC  B3                         PUSHL
  $A5CD  41                         LOADL_qimm   ; inline operand = 1
  $A5CE  B1                         POPSTORE
  $A5CF  40                         LOADL_qimm   ; inline operand = 0
  $A5D0  2A                         STORE_quick   ; inline operand = 10
  $A5D1  8A 3A 73                   LOADL_imm2             $733A (prefecture_array)
  $A5D4  28                         STORE_quick   ; inline operand = 8
  $A5D5  D6 09 A6                   JUMP_abs               $A609
 >$A5D8  DE 96 FF                   LEAL_far               $FF96
  $A5DB  B3                         PUSHL
  $A5DC  0A                         LOADL_quick   ; inline operand = 10
  $A5DD  D2                         LSHIFT1
  $A5DE  B4                         POPR
  $A5DF  BB                         ADD
  $A5E0  B0                         DEREF
  $A5E1  D8 FF A5                   JUMPF_abs              $A5FF
  $A5E4  08                         LOADL_quick   ; inline operand = 8
  $A5E5  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $A5E8  BC                         SUB
  $A5E9  8B 18                      BYTE_LOADR_imm1        +24
  $A5EB  B8                         UDIV
  $A5EC  8C 90 72                   LOADR_imm2             $7290 (prefecture_flag)
  $A5EF  BB                         ADD
  $A5F0  B3                         PUSHL
  $A5F1  40                         LOADL_qimm   ; inline operand = 0
  $A5F2  D4                         BYTE_POPSTORE
  $A5F3  38                         PUSH_quick   ; inline operand = 8
  $A5F4  8E 2F A2                   PUSH_imm2              $A22F
  $A5F7  8E F0 00                   PUSH_imm2              $00F0
  $A5FA  62                         PUSH_qimm   ; inline operand = 2
  $A5FB  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
 >$A5FF  0A                         LOADL_quick   ; inline operand = 10
  $A600  D0                         INC
  $A601  2A                         STORE_quick   ; inline operand = 10
  $A602  D1                         DEC
  $A603  08                         LOADL_quick   ; inline operand = 8
  $A604  8F 18                      BYTE_ADD_imm1          +24
  $A606  28                         STORE_quick   ; inline operand = 8
  $A607  8F E8                      BYTE_ADD_imm1          -24
 >$A609  0A                         LOADL_quick   ; inline operand = 10
  $A60A  8B 31                      BYTE_LOADR_imm1        +49
  $A60C  C6                         UCMPLT
  $A60D  D7 D8 A5                   JUMPT_abs              $A5D8
  $A610  CF                         RETURN

; ============================================================
; sub $A611   (frame_off=-13, body @ $A616)
; ============================================================
  $A616  40                         LOADL_qimm   ; inline operand = 0
  $A617  85 F5                      STORE_near             $F5
  $A619  40                         LOADL_qimm   ; inline operand = 0
  $A61A  85 F9                      STORE_near             $F9
  $A61C  0C                         LOADL_quick   ; inline operand = 12
  $A61D  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $A620  BC                         SUB
  $A621  8B 12                      BYTE_LOADR_imm1        +18
  $A623  B8                         UDIV
  $A624  A2 FD FF                   BYTE_STORE_far         $FFFD
  $A627  8A 3A 73                   LOADL_imm2             $733A (prefecture_array)
  $A62A  85 F3                      STORE_near             $F3
  $A62C  40                         LOADL_qimm   ; inline operand = 0
  $A62D  2B                         STORE_quick   ; inline operand = 11
  $A62E  D6 75 A6                   JUMP_abs               $A675
 >$A631  81 F3                      LOADL_near             $F3
  $A633  8F 16                      BYTE_ADD_imm1          +22
  $A635  B0                         DEREF
  $A636  85 F7                      STORE_near             $F7
  $A638  81 F7                      LOADL_near             $F7
  $A63A  D8 69 A6                   JUMPF_abs              $A669
  $A63D  81 F7                      LOADL_near             $F7
  $A63F  1C                         LOADR_quick   ; inline operand = 12
  $A640  C1                         CMPNE
  $A641  D8 69 A6                   JUMPF_abs              $A669
  $A644  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $A647  B3                         PUSHL
  $A648  81 F7                      LOADL_near             $F7
  $A64A  73                         ADD_qimm   ; inline operand = 3
  $A64B  D3                         BYTE_DEREF
  $A64C  B4                         POPR
  $A64D  C0                         CMPEQ
  $A64E  D8 69 A6                   JUMPF_abs              $A669
  $A651  87 F7                      PUSH_near              $F7
  $A653  E9 D4 A0 02                CALL_abs_imm1          $A0D4 (sum_moral_stats) {bytecode}, $02
  $A657  85 FB                      STORE_near             $FB
  $A659  81 FB                      LOADL_near             $FB
  $A65B  83 F9                      LOADR_near             $F9
  $A65D  C9                         UCMPGE
  $A65E  D8 69 A6                   JUMPF_abs              $A669
  $A661  81 F7                      LOADL_near             $F7
  $A663  85 F5                      STORE_near             $F5
  $A665  81 FB                      LOADL_near             $FB
  $A667  85 F9                      STORE_near             $F9
 >$A669  81 F3                      LOADL_near             $F3
  $A66B  8F 18                      BYTE_ADD_imm1          +24
  $A66D  85 F3                      STORE_near             $F3
  $A66F  8F E8                      BYTE_ADD_imm1          -24
  $A671  0B                         LOADL_quick   ; inline operand = 11
  $A672  D0                         INC
  $A673  2B                         STORE_quick   ; inline operand = 11
  $A674  D1                         DEC
 >$A675  0B                         LOADL_quick   ; inline operand = 11
  $A676  8B 31                      BYTE_LOADR_imm1        +49
  $A678  C6                         UCMPLT
  $A679  D7 31 A6                   JUMPT_abs              $A631
  $A67C  81 F5                      LOADL_near             $F5
  $A67E  CF                         RETURN

; ============================================================
; sub $A67F   (frame_off=-33, body @ $A684)
; ============================================================
  $A684  40                         LOADL_qimm   ; inline operand = 0
  $A685  27                         STORE_quick   ; inline operand = 7
  $A686  60                         PUSH_qimm   ; inline operand = 0
  $A687  E9 A8 E2 02                CALL_abs_imm1          $E2A8 (set_sound_param) {bytecode}, $02
  $A68B  A4 DA 77                   LOADL_abs              $77DA (status_active)
  $A68E  D7 A8 A6                   JUMPT_abs              $A6A8
  $A691  AC F2 D6                   CALL_abs               $D6F2 (fade_out) {bytecode}
  $A694  AC 29 D6                   CALL_abs               $D629 (clear_nametable) {bytecode}
  $A697  A5 FA 71                   BYTE_LOADL_abs         $71FA (pending_event)
  $A69A  D7 A8 A6                   JUMPT_abs              $A6A8
  $A69D  8E 05 AD                   PUSH_imm2              $AD05
  $A6A0  8E F0 00                   PUSH_imm2              $00F0
  $A6A3  62                         PUSH_qimm   ; inline operand = 2
  $A6A4  E9 18 C1 06                CALL_abs_imm1          $C118 (call_in_bank) {native}, $06
 >$A6A8  A5 64 7A                   BYTE_LOADL_abs         $7A64 (battle_ui_arg)
  $A6AB  8C FF 00                   LOADR_imm2             $00FF
  $A6AE  C1                         CMPNE
  $A6AF  D8 AA A7                   JUMPF_abs              $A7AA
  $A6B2  A5 64 7A                   BYTE_LOADL_abs         $7A64 (battle_ui_arg)
  $A6B5  8C 38 72                   LOADR_imm2             $7238
  $A6B8  BB                         ADD
  $A6B9  D3                         BYTE_DEREF
  $A6BA  8B 12                      BYTE_LOADR_imm1        +18
  $A6BC  B5                         MULT
  $A6BD  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $A6C0  BB                         ADD
  $A6C1  28                         STORE_quick   ; inline operand = 8
  $A6C2  08                         LOADL_quick   ; inline operand = 8
  $A6C3  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $A6C6  BC                         SUB
  $A6C7  8B 12                      BYTE_LOADR_imm1        +18
  $A6C9  B8                         UDIV
  $A6CA  A2 FB FF                   BYTE_STORE_far         $FFFB
  $A6CD  38                         PUSH_quick   ; inline operand = 8
  $A6CE  E9 11 A6 02                CALL_abs_imm1          $A611 (strongest_vassal_leader) {bytecode}, $02
  $A6D2  27                         STORE_quick   ; inline operand = 7
  $A6D3  A5 64 7A                   BYTE_LOADL_abs         $7A64 (battle_ui_arg)
  $A6D6  D2                         LSHIFT1
  $A6D7  8C 43 72                   LOADR_imm2             $7243 (lord_turn_flag)
  $A6DA  BB                         ADD
  $A6DB  B3                         PUSHL
  $A6DC  40                         LOADL_qimm   ; inline operand = 0
  $A6DD  B1                         POPSTORE
  $A6DE  A5 64 7A                   BYTE_LOADL_abs         $7A64 (battle_ui_arg)
  $A6E1  D2                         LSHIFT1
  $A6E2  8C 59 72                   LOADR_imm2             $7259
  $A6E5  BB                         ADD
  $A6E6  B3                         PUSHL
  $A6E7  40                         LOADL_qimm   ; inline operand = 0
  $A6E8  B1                         POPSTORE
  $A6E9  38                         PUSH_quick   ; inline operand = 8
  $A6EA  E9 99 AE 02                CALL_abs_imm1          $AE99 (find_player_slot_for) {bytecode}, $02
  $A6EE  2B                         STORE_quick   ; inline operand = 11
  $A6EF  07                         LOADL_quick   ; inline operand = 7
  $A6F0  D8 44 A7                   JUMPF_abs              $A744
  $A6F3  63                         PUSH_qimm   ; inline operand = 3
  $A6F4  37                         PUSH_quick   ; inline operand = 7
  $A6F5  E9 18 D2 04                CALL_abs_imm1          $D218 (set_officer_type) {bytecode}, $04
  $A6F9  A5 64 7A                   BYTE_LOADL_abs         $7A64 (battle_ui_arg)
  $A6FC  8C 38 72                   LOADR_imm2             $7238
  $A6FF  BB                         ADD
  $A700  B3                         PUSHL
  $A701  07                         LOADL_quick   ; inline operand = 7
  $A702  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $A705  BC                         SUB
  $A706  8B 12                      BYTE_LOADR_imm1        +18
  $A708  B8                         UDIV
  $A709  D4                         BYTE_POPSTORE
  $A70A  07                         LOADL_quick   ; inline operand = 7
  $A70B  7D                         ADD_qimm   ; inline operand = 13
  $A70C  B3                         PUSHL
  $A70D  40                         LOADL_qimm   ; inline operand = 0
  $A70E  D4                         BYTE_POPSTORE
  $A70F  A5 64 7A                   BYTE_LOADL_abs         $7A64 (battle_ui_arg)
  $A712  8C 6F 72                   LOADR_imm2             $726F
  $A715  BB                         ADD
  $A716  B3                         PUSHL
  $A717  89 32                      BYTE_LOADL_imm1        +50
  $A719  D4                         BYTE_POPSTORE
  $A71A  08                         LOADL_quick   ; inline operand = 8
  $A71B  7E                         ADD_qimm   ; inline operand = 14
  $A71C  B0                         DEREF
  $A71D  85 EF                      STORE_near             $EF
  $A71F  A5 64 7A                   BYTE_LOADL_abs         $7A64 (battle_ui_arg)
  $A722  D2                         LSHIFT1
  $A723  8C 7A 72                   LOADR_imm2             $727A
  $A726  BB                         ADD
  $A727  B0                         DEREF
  $A728  D8 35 A7                   JUMPF_abs              $A735
  $A72B  8D 64                      BYTE_PUSH_imm1         +100
  $A72D  DE EF FF                   LEAL_far               $FFEF
  $A730  B3                         PUSHL
  $A731  E9 75 E1 04                CALL_abs_imm1          $E175 (sub_word_saturating) {bytecode}, $04
 >$A735  07                         LOADL_quick   ; inline operand = 7
  $A736  7E                         ADD_qimm   ; inline operand = 14
  $A737  B3                         PUSHL
  $A738  81 EF                      LOADL_near             $EF
  $A73A  B1                         POPSTORE
  $A73B  37                         PUSH_quick   ; inline operand = 7
  $A73C  38                         PUSH_quick   ; inline operand = 8
  $A73D  E9 FF A4 04                CALL_abs_imm1          $A4FF (transfer_ruler_officers) {bytecode}, $04
  $A741  D6 5F A7                   JUMP_abs               $A75F
 >$A744  A5 64 7A                   BYTE_LOADL_abs         $7A64 (battle_ui_arg)
  $A747  8C 38 72                   LOADR_imm2             $7238
  $A74A  BB                         ADD
  $A74B  B3                         PUSHL
  $A74C  8A FF 00                   LOADL_imm2             $00FF
  $A74F  D4                         BYTE_POPSTORE
  $A750  A5 64 7A                   BYTE_LOADL_abs         $7A64 (battle_ui_arg)
  $A753  8C 6F 72                   LOADR_imm2             $726F
  $A756  BB                         ADD
  $A757  B3                         PUSHL
  $A758  40                         LOADL_qimm   ; inline operand = 0
  $A759  D4                         BYTE_POPSTORE
  $A75A  38                         PUSH_quick   ; inline operand = 8
  $A75B  E9 AC A4 02                CALL_abs_imm1          $A4AC (mark_kin_processed) {bytecode}, $02
 >$A75F  08                         LOADL_quick   ; inline operand = 8
  $A760  7E                         ADD_qimm   ; inline operand = 14
  $A761  B3                         PUSHL
  $A762  40                         LOADL_qimm   ; inline operand = 0
  $A763  B1                         POPSTORE
  $A764  A5 64 7A                   BYTE_LOADL_abs         $7A64 (battle_ui_arg)
  $A767  D2                         LSHIFT1
  $A768  8C 7A 72                   LOADR_imm2             $727A
  $A76B  BB                         ADD
  $A76C  B3                         PUSHL
  $A76D  40                         LOADL_qimm   ; inline operand = 0
  $A76E  B1                         POPSTORE
  $A76F  0B                         LOADL_quick   ; inline operand = 11
  $A770  8C FF 00                   LOADR_imm2             $00FF
  $A773  C1                         CMPNE
  $A774  D8 81 A7                   JUMPF_abs              $A781
  $A777  0B                         LOADL_quick   ; inline operand = 11
  $A778  8C 31 72                   LOADR_imm2             $7231 (player_slots)
  $A77B  BB                         ADD
  $A77C  B3                         PUSHL
  $A77D  8A FF 00                   LOADL_imm2             $00FF
  $A780  D4                         BYTE_POPSTORE
 >$A781  40                         LOADL_qimm   ; inline operand = 0
  $A782  2A                         STORE_quick   ; inline operand = 10
 >$A783  A5 64 7A                   BYTE_LOADL_abs         $7A64 (battle_ui_arg)
  $A786  5B                         LOADR_qimm   ; inline operand = 11
  $A787  B5                         MULT
  $A788  1A                         LOADR_quick   ; inline operand = 10
  $A789  BB                         ADD
  $A78A  8C C1 72                   LOADR_imm2             $72C1
  $A78D  BB                         ADD
  $A78E  B3                         PUSHL
  $A78F  40                         LOADL_qimm   ; inline operand = 0
  $A790  D4                         BYTE_POPSTORE
  $A791  0A                         LOADL_quick   ; inline operand = 10
  $A792  5B                         LOADR_qimm   ; inline operand = 11
  $A793  B5                         MULT
  $A794  B3                         PUSHL
  $A795  A5 64 7A                   BYTE_LOADL_abs         $7A64 (battle_ui_arg)
  $A798  B4                         POPR
  $A799  BB                         ADD
  $A79A  8C C1 72                   LOADR_imm2             $72C1
  $A79D  BB                         ADD
  $A79E  B3                         PUSHL
  $A79F  40                         LOADL_qimm   ; inline operand = 0
  $A7A0  D4                         BYTE_POPSTORE
  $A7A1  0A                         LOADL_quick   ; inline operand = 10
  $A7A2  D0                         INC
  $A7A3  2A                         STORE_quick   ; inline operand = 10
  $A7A4  0A                         LOADL_quick   ; inline operand = 10
  $A7A5  5B                         LOADR_qimm   ; inline operand = 11
  $A7A6  C6                         UCMPLT
  $A7A7  D7 83 A7                   JUMPT_abs              $A783
 >$A7AA  AC C5 A1                   CALL_abs               $A1C5 (recompute_all_support) {bytecode}
  $A7AD  A5 DC 77                   BYTE_LOADL_abs         $77DC (battle_winner)
  $A7B0  D7 C6 A7                   JUMPT_abs              $A7C6
  $A7B3  AC 47 B2                   CALL_abs               $B247 (battle_defender_officer) {bytecode}
  $A7B6  73                         ADD_qimm   ; inline operand = 3
  $A7B7  D3                         BYTE_DEREF
  $A7B8  8B 12                      BYTE_LOADR_imm1        +18
  $A7BA  B5                         MULT
  $A7BB  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $A7BE  BB                         ADD
  $A7BF  25                         STORE_quick   ; inline operand = 5
  $A7C0  AC 54 B2                   CALL_abs               $B254 (battle_attacker_officer) {bytecode}
  $A7C3  D6 D6 A7                   JUMP_abs               $A7D6
 >$A7C6  AC 54 B2                   CALL_abs               $B254 (battle_attacker_officer) {bytecode}
  $A7C9  73                         ADD_qimm   ; inline operand = 3
  $A7CA  D3                         BYTE_DEREF
  $A7CB  8B 12                      BYTE_LOADR_imm1        +18
  $A7CD  B5                         MULT
  $A7CE  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $A7D1  BB                         ADD
  $A7D2  25                         STORE_quick   ; inline operand = 5
  $A7D3  AC 47 B2                   CALL_abs               $B247 (battle_defender_officer) {bytecode}
 >$A7D6  73                         ADD_qimm   ; inline operand = 3
  $A7D7  D3                         BYTE_DEREF
  $A7D8  8B 12                      BYTE_LOADR_imm1        +18
  $A7DA  B5                         MULT
  $A7DB  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $A7DE  BB                         ADD
  $A7DF  26                         STORE_quick   ; inline operand = 6
  $A7E0  A5 64 7A                   BYTE_LOADL_abs         $7A64 (battle_ui_arg)
  $A7E3  8C FF 00                   LOADR_imm2             $00FF
  $A7E6  C0                         CMPEQ
  $A7E7  D8 3A A8                   JUMPF_abs              $A83A
  $A7EA  36                         PUSH_quick   ; inline operand = 6
  $A7EB  E9 6D D7 02                CALL_abs_imm1          $D76D (is_recruitable) {bytecode}, $02
  $A7EF  D8 3A A8                   JUMPF_abs              $A83A
  $A7F2  36                         PUSH_quick   ; inline operand = 6
  $A7F3  E9 F2 A3 02                CALL_abs_imm1          $A3F2 (liberate_ruler_officers) {bytecode}, $02
  $A7F7  06                         LOADL_quick   ; inline operand = 6
  $A7F8  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $A7FB  BC                         SUB
  $A7FC  8B 12                      BYTE_LOADR_imm1        +18
  $A7FE  B8                         UDIV
  $A7FF  B3                         PUSHL
  $A800  E9 69 C1 02                CALL_abs_imm1          $C169 {native}, $02
  $A804  A2 F1 FF                   BYTE_STORE_far         $FFF1
  $A807  A0 F1 FF                   BYTE_LOADL_far         $FFF1
  $A80A  8C 6F 72                   LOADR_imm2             $726F
  $A80D  BB                         ADD
  $A80E  B3                         PUSHL
  $A80F  40                         LOADL_qimm   ; inline operand = 0
  $A810  D4                         BYTE_POPSTORE
  $A811  40                         LOADL_qimm   ; inline operand = 0
  $A812  2A                         STORE_quick   ; inline operand = 10
 >$A813  A0 F1 FF                   BYTE_LOADL_far         $FFF1
  $A816  5B                         LOADR_qimm   ; inline operand = 11
  $A817  B5                         MULT
  $A818  1A                         LOADR_quick   ; inline operand = 10
  $A819  BB                         ADD
  $A81A  8C C1 72                   LOADR_imm2             $72C1
  $A81D  BB                         ADD
  $A81E  B3                         PUSHL
  $A81F  40                         LOADL_qimm   ; inline operand = 0
  $A820  D4                         BYTE_POPSTORE
  $A821  0A                         LOADL_quick   ; inline operand = 10
  $A822  5B                         LOADR_qimm   ; inline operand = 11
  $A823  B5                         MULT
  $A824  B3                         PUSHL
  $A825  A0 F1 FF                   BYTE_LOADL_far         $FFF1
  $A828  B4                         POPR
  $A829  BB                         ADD
  $A82A  8C C1 72                   LOADR_imm2             $72C1
  $A82D  BB                         ADD
  $A82E  B3                         PUSHL
  $A82F  40                         LOADL_qimm   ; inline operand = 0
  $A830  D4                         BYTE_POPSTORE
  $A831  0A                         LOADL_quick   ; inline operand = 10
  $A832  D0                         INC
  $A833  2A                         STORE_quick   ; inline operand = 10
  $A834  0A                         LOADL_quick   ; inline operand = 10
  $A835  5B                         LOADR_qimm   ; inline operand = 11
  $A836  C6                         UCMPLT
  $A837  D7 13 A8                   JUMPT_abs              $A813
 >$A83A  36                         PUSH_quick   ; inline operand = 6
  $A83B  E9 B8 D1 02                CALL_abs_imm1          $D1B8 (load_char_record) {bytecode}, $02
  $A83F  B3                         PUSHL
  $A840  DE DF FF                   LEAL_far               $FFDF
  $A843  B3                         PUSHL
  $A844  E9 7F DD 04                CALL_abs_imm1          $DD7F {native}, $04
  $A848  A4 DA 77                   LOADL_abs              $77DA (status_active)
  $A84B  D8 BC A8                   JUMPF_abs              $A8BC
  $A84E  35                         PUSH_quick   ; inline operand = 5
  $A84F  E9 7F D2 02                CALL_abs_imm1          $D27F (sub_matches_player2) {bytecode}, $02
  $A853  D7 BC A8                   JUMPT_abs              $A8BC
  $A856  36                         PUSH_quick   ; inline operand = 6
  $A857  E9 3A AA 02                CALL_abs_imm1          $AA3A (officer_in_pool) {bytecode}, $02
  $A85B  D8 BC A8                   JUMPF_abs              $A8BC
  $A85E  06                         LOADL_quick   ; inline operand = 6
  $A85F  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $A862  BC                         SUB
  $A863  8B 12                      BYTE_LOADR_imm1        +18
  $A865  B8                         UDIV
  $A866  D8 BC A8                   JUMPF_abs              $A8BC
  $A869  AC 15 CF                   CALL_abs               $CF15 (msgbox_de5c) {bytecode}
  $A86C  A5 64 7A                   BYTE_LOADL_abs         $7A64 (battle_ui_arg)
  $A86F  8C FF 00                   LOADR_imm2             $00FF
  $A872  C0                         CMPEQ
  $A873  D8 86 A8                   JUMPF_abs              $A886
  $A876  35                         PUSH_quick   ; inline operand = 5
  $A877  E9 B8 D1 02                CALL_abs_imm1          $D1B8 (load_char_record) {bytecode}, $02
  $A87B  B3                         PUSHL
  $A87C  DE DF FF                   LEAL_far               $FFDF
  $A87F  B3                         PUSHL
  $A880  8E 9B BE                   PUSH_imm2              $BE9B (msg_s_hasescaped_captureby)
  $A883  D6 B0 A8                   JUMP_abs               $A8B0
 >$A886  06                         LOADL_quick   ; inline operand = 6
  $A887  8F 11                      BYTE_ADD_imm1          +17
  $A889  D3                         BYTE_DEREF
  $A88A  8B 3F                      BYTE_LOADR_imm1        +63
  $A88C  DA                         AND
  $A88D  8B 20                      BYTE_LOADR_imm1        +32
  $A88F  C0                         CMPEQ
  $A890  D8 A3 A8                   JUMPF_abs              $A8A3
  $A893  35                         PUSH_quick   ; inline operand = 5
  $A894  E9 B8 D1 02                CALL_abs_imm1          $D1B8 (load_char_record) {bytecode}, $02
  $A898  B3                         PUSHL
  $A899  DE DF FF                   LEAL_far               $FFDF
  $A89C  B3                         PUSHL
  $A89D  8E B9 BE                   PUSH_imm2              $BEB9 (msg_s_hasfallen_into_s_hands)
  $A8A0  D6 B0 A8                   JUMP_abs               $A8B0
 >$A8A3  36                         PUSH_quick   ; inline operand = 6
  $A8A4  E9 33 A1 02                CALL_abs_imm1          $A133 (officer_fate_msg) {bytecode}, $02
  $A8A8  B3                         PUSHL
  $A8A9  DE DF FF                   LEAL_far               $FFDF
  $A8AC  B3                         PUSHL
  $A8AD  8E D8 BE                   PUSH_imm2              $BED8 (msg_s_is_nowa)
 >$A8B0  E9 35 CF 06                CALL_abs_imm1          $CF35 (draw_titled_de64) {bytecode}, $06
  $A8B4  62                         PUSH_qimm   ; inline operand = 2
  $A8B5  E9 5A D6 02                CALL_abs_imm1          $D65A (delay_abortable) {bytecode}, $02
  $A8B9  AC 15 CF                   CALL_abs               $CF15 (msgbox_de5c) {bytecode}
 >$A8BC  CF                         RETURN

; ============================================================
; sub $A8BD   (frame_off=+0, body @ $A8C2)
; ============================================================
  $A8C2  AC F2 D6                   CALL_abs               $D6F2 (fade_out) {bytecode}
  $A8C5  AC 29 D6                   CALL_abs               $D629 (clear_nametable) {bytecode}
  $A8C8  40                         LOADL_qimm   ; inline operand = 0
  $A8C9  A8 DA 77                   STORE_abs              $77DA (status_active)
  $A8CC  8E 9E 00                   PUSH_imm2              $009E
  $A8CF  8E 98 00                   PUSH_imm2              $0098
  $A8D2  60                         PUSH_qimm   ; inline operand = 0
  $A8D3  66                         PUSH_qimm   ; inline operand = 6
  $A8D4  E9 3F EE 08                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $08
  $A8D8  60                         PUSH_qimm   ; inline operand = 0
  $A8D9  60                         PUSH_qimm   ; inline operand = 0
  $A8DA  8D 18                      BYTE_PUSH_imm1         +24
  $A8DC  8D 1C                      BYTE_PUSH_imm1         +28
  $A8DE  63                         PUSH_qimm   ; inline operand = 3
  $A8DF  62                         PUSH_qimm   ; inline operand = 2
  $A8E0  67                         PUSH_qimm   ; inline operand = 7
  $A8E1  E9 3F EE 0E                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0E
  $A8E5  8E F3 00                   PUSH_imm2              $00F3
  $A8E8  8E 16 AD                   PUSH_imm2              $AD16
  $A8EB  8E F0 AC                   PUSH_imm2              $ACF0
  $A8EE  62                         PUSH_qimm   ; inline operand = 2
  $A8EF  8D 13                      BYTE_PUSH_imm1         +19
  $A8F1  63                         PUSH_qimm   ; inline operand = 3
  $A8F2  67                         PUSH_qimm   ; inline operand = 7
  $A8F3  68                         PUSH_qimm   ; inline operand = 8
  $A8F4  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $A8F8  8E F8 00                   PUSH_imm2              $00F8
  $A8FB  60                         PUSH_qimm   ; inline operand = 0
  $A8FC  8E 10 BB                   PUSH_imm2              $BB10 (msg_let_theblow_be_clean)
  $A8FF  6D                         PUSH_qimm   ; inline operand = 13
  $A900  8D 1C                      BYTE_PUSH_imm1         +28
  $A902  6E                         PUSH_qimm   ; inline operand = 14
  $A903  62                         PUSH_qimm   ; inline operand = 2
  $A904  68                         PUSH_qimm   ; inline operand = 8
  $A905  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $A909  CF                         RETURN

; ============================================================
; sub $A90A   (frame_off=+0, body @ $A90F)
; ============================================================
  $A90F  AC F2 D6                   CALL_abs               $D6F2 (fade_out) {bytecode}
  $A912  AC 29 D6                   CALL_abs               $D629 (clear_nametable) {bytecode}
  $A915  40                         LOADL_qimm   ; inline operand = 0
  $A916  A8 DA 77                   STORE_abs              $77DA (status_active)
  $A919  8E 9E 00                   PUSH_imm2              $009E
  $A91C  8E 98 00                   PUSH_imm2              $0098
  $A91F  60                         PUSH_qimm   ; inline operand = 0
  $A920  66                         PUSH_qimm   ; inline operand = 6
  $A921  E9 3F EE 08                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $08
  $A925  60                         PUSH_qimm   ; inline operand = 0
  $A926  60                         PUSH_qimm   ; inline operand = 0
  $A927  68                         PUSH_qimm   ; inline operand = 8
  $A928  8D 1C                      BYTE_PUSH_imm1         +28
  $A92A  65                         PUSH_qimm   ; inline operand = 5
  $A92B  62                         PUSH_qimm   ; inline operand = 2
  $A92C  67                         PUSH_qimm   ; inline operand = 7
  $A92D  E9 3F EE 0E                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0E
  $A931  60                         PUSH_qimm   ; inline operand = 0
  $A932  60                         PUSH_qimm   ; inline operand = 0
  $A933  68                         PUSH_qimm   ; inline operand = 8
  $A934  8D 1C                      BYTE_PUSH_imm1         +28
  $A936  8D 11                      BYTE_PUSH_imm1         +17
  $A938  62                         PUSH_qimm   ; inline operand = 2
  $A939  67                         PUSH_qimm   ; inline operand = 7
  $A93A  E9 3F EE 0E                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0E
  $A93E  CF                         RETURN

; ============================================================
; sub $A93F   (frame_off=-1, body @ $A944)
; ============================================================
  $A944  A0 0B 00                   BYTE_LOADL_far         $000B
  $A947  7F                         ADD_qimm   ; inline operand = 15
  $A948  A2 FF FF                   BYTE_STORE_far         $FFFF
  $A94B  60                         PUSH_qimm   ; inline operand = 0
  $A94C  60                         PUSH_qimm   ; inline operand = 0
  $A94D  62                         PUSH_qimm   ; inline operand = 2
  $A94E  8D 1A                      BYTE_PUSH_imm1         +26
  $A950  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A953  B3                         PUSHL
  $A954  63                         PUSH_qimm   ; inline operand = 3
  $A955  67                         PUSH_qimm   ; inline operand = 7
  $A956  E9 3F EE 0E                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0E
  $A95A  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A95D  B3                         PUSHL
  $A95E  A0 0D 00                   BYTE_LOADL_far         $000D
  $A961  51                         LOADR_qimm   ; inline operand = 1
  $A962  BE                         URSHIFT
  $A963  B3                         PUSHL
  $A964  4F                         LOADL_qimm   ; inline operand = 15
  $A965  B4                         POPR
  $A966  BC                         SUB
  $A967  B3                         PUSHL
  $A968  E9 FB C6 04                CALL_abs_imm1          $C6FB (set_cursor_clamped) {bytecode}, $04
  $A96C  CF                         RETURN

; ============================================================
; sub $A96D   (frame_off=-6, body @ $A972)
; ============================================================
  $A972  0C                         LOADL_quick   ; inline operand = 12
  $A973  74                         ADD_qimm   ; inline operand = 4
  $A974  D3                         BYTE_DEREF
  $A975  8C FF 00                   LOADR_imm2             $00FF
  $A978  C1                         CMPNE
  $A979  D8 87 A9                   JUMPF_abs              $A987
  $A97C  0C                         LOADL_quick   ; inline operand = 12
  $A97D  74                         ADD_qimm   ; inline operand = 4
  $A97E  D3                         BYTE_DEREF
  $A97F  8B 18                      BYTE_LOADR_imm1        +24
  $A981  B5                         MULT
  $A982  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $A985  BB                         ADD
  $A986  CF                         RETURN
 >$A987  60                         PUSH_qimm   ; inline operand = 0
  $A988  E9 F7 D1 02                CALL_abs_imm1          $D1F7 (list_walk_77ed) {bytecode}, $02
  $A98C  D6 9B A9                   JUMP_abs               $A99B
 >$A98F  0C                         LOADL_quick   ; inline operand = 12
  $A990  1B                         LOADR_quick   ; inline operand = 11
  $A991  C0                         CMPEQ
  $A992  D8 99 A9                   JUMPF_abs              $A999
  $A995  AC 61 B2                   CALL_abs               $B261 (battle_defender_prefecture) {bytecode}
  $A998  CF                         RETURN
 >$A999  09                         LOADL_quick   ; inline operand = 9
  $A99A  77                         ADD_qimm   ; inline operand = 7
 >$A99B  29                         STORE_quick   ; inline operand = 9
  $A99C  09                         LOADL_quick   ; inline operand = 9
  $A99D  B0                         DEREF
  $A99E  2B                         STORE_quick   ; inline operand = 11
  $A99F  D7 8F A9                   JUMPT_abs              $A98F
  $A9A2  AC 74 B2                   CALL_abs               $B274 (battle_attacker_prefecture) {bytecode}
  $A9A5  CF                         RETURN

; ============================================================
; sub $A9A6   (frame_off=-2, body @ $A9AB)
; ============================================================
  $A9AB  3C                         PUSH_quick   ; inline operand = 12
  $A9AC  8E 03 A0                   PUSH_imm2              $A003
  $A9AF  8E F0 00                   PUSH_imm2              $00F0
  $A9B2  62                         PUSH_qimm   ; inline operand = 2
  $A9B3  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $A9B7  55                         LOADR_qimm   ; inline operand = 5
  $A9B8  B5                         MULT
  $A9B9  A2 FE FF                   BYTE_STORE_far         $FFFE
  $A9BC  3C                         PUSH_quick   ; inline operand = 12
  $A9BD  E9 14 D0 02                CALL_abs_imm1          $D014 (list_count) {bytecode}, $02
  $A9C1  A2 FF FF                   BYTE_STORE_far         $FFFF
  $A9C4  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $A9C7  B3                         PUSHL
  $A9C8  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A9CB  B4                         POPR
  $A9CC  C6                         UCMPLT
  $A9CD  CF                         RETURN

; ============================================================
; sub $A9CE   (frame_off=+0, body @ $A9D3)
; ============================================================
  $A9D3  3C                         PUSH_quick   ; inline operand = 12
  $A9D4  E9 B0 D0 02                CALL_abs_imm1          $D0B0 (count_list_next2) {bytecode}, $02
  $A9D8  8B 23                      BYTE_LOADR_imm1        +35
  $A9DA  C6                         UCMPLT
  $A9DB  CF                         RETURN

; ============================================================
; sub $A9DC   (frame_off=+0, body @ $A9E1)
; ============================================================
  $A9E1  8E FA 00                   PUSH_imm2              $00FA
  $A9E4  0C                         LOADL_quick   ; inline operand = 12
  $A9E5  75                         ADD_qimm   ; inline operand = 5
  $A9E6  D3                         BYTE_DEREF
  $A9E7  B3                         PUSHL
  $A9E8  0C                         LOADL_quick   ; inline operand = 12
  $A9E9  7D                         ADD_qimm   ; inline operand = 13
  $A9EA  D3                         BYTE_DEREF
  $A9EB  90 96 00                   ADD_imm2               $0096
  $A9EE  B3                         PUSHL
  $A9EF  E9 3F E1 06                CALL_abs_imm1          $E13F (muldiv) {bytecode}, $06
  $A9F3  5A                         LOADR_qimm   ; inline operand = 10
  $A9F4  C9                         UCMPGE
  $A9F5  CF                         RETURN

; ============================================================
; sub $A9F6   (frame_off=+0, body @ $A9FB)
; ============================================================
  $A9FB  0C                         LOADL_quick   ; inline operand = 12
  $A9FC  75                         ADD_qimm   ; inline operand = 5
  $A9FD  D3                         BYTE_DEREF
  $A9FE  5A                         LOADR_qimm   ; inline operand = 10
  $A9FF  C9                         UCMPGE
  $AA00  D8 0C AA                   JUMPF_abs              $AA0C
  $AA03  8D 14                      BYTE_PUSH_imm1         +20
  $AA05  E9 97 DC 02                CALL_abs_imm1          $DC97 (roll_percent) {bytecode}, $02
  $AA09  D7 10 AA                   JUMPT_abs              $AA10
 >$AA0C  40                         LOADL_qimm   ; inline operand = 0
  $AA0D  D6 11 AA                   JUMP_abs               $AA11
 >$AA10  41                         LOADL_qimm   ; inline operand = 1
 >$AA11  CF                         RETURN

; ============================================================
; sub $AA12   (frame_off=+0, body @ $AA17)
; ============================================================
  $AA17  0C                         LOADL_quick   ; inline operand = 12
  $AA18  72                         ADD_qimm   ; inline operand = 2
  $AA19  D3                         BYTE_DEREF
  $AA1A  54                         LOADR_qimm   ; inline operand = 4
  $AA1B  DA                         AND
  $AA1C  D8 23 AA                   JUMPF_abs              $AA23
  $AA1F  41                         LOADL_qimm   ; inline operand = 1
  $AA20  D6 24 AA                   JUMP_abs               $AA24
 >$AA23  40                         LOADL_qimm   ; inline operand = 0
 >$AA24  CF                         RETURN

; ============================================================
; sub $AA25   (frame_off=+0, body @ $AA2A)
; ============================================================
  $AA2A  0C                         LOADL_quick   ; inline operand = 12
  $AA2B  72                         ADD_qimm   ; inline operand = 2
  $AA2C  D3                         BYTE_DEREF
  $AA2D  8C 80 00                   LOADR_imm2             $0080
  $AA30  DA                         AND
  $AA31  D8 38 AA                   JUMPF_abs              $AA38
  $AA34  41                         LOADL_qimm   ; inline operand = 1
  $AA35  D6 39 AA                   JUMP_abs               $AA39
 >$AA38  40                         LOADL_qimm   ; inline operand = 0
 >$AA39  CF                         RETURN

; ============================================================
; sub $AA3A   (frame_off=-2, body @ $AA3F)
; ============================================================
  $AA3F  8A 68 7A                   LOADL_imm2             $7A68 (side0_officer)
  $AA42  D6 50 AA                   JUMP_abs               $AA50
 >$AA45  0B                         LOADL_quick   ; inline operand = 11
  $AA46  B0                         DEREF
  $AA47  1C                         LOADR_quick   ; inline operand = 12
  $AA48  C0                         CMPEQ
  $AA49  D8 4E AA                   JUMPF_abs              $AA4E
  $AA4C  41                         LOADL_qimm   ; inline operand = 1
  $AA4D  CF                         RETURN
 >$AA4E  0B                         LOADL_quick   ; inline operand = 11
  $AA4F  72                         ADD_qimm   ; inline operand = 2
 >$AA50  2B                         STORE_quick   ; inline operand = 11
  $AA51  0B                         LOADL_quick   ; inline operand = 11
  $AA52  B0                         DEREF
  $AA53  D7 45 AA                   JUMPT_abs              $AA45
  $AA56  40                         LOADL_qimm   ; inline operand = 0
  $AA57  CF                         RETURN

; ============================================================
; sub $AA58   (frame_off=-2, body @ $AA5D)
; ============================================================
  $AA5D  0C                         LOADL_quick   ; inline operand = 12
  $AA5E  8F 16                      BYTE_ADD_imm1          +22
  $AA60  B0                         DEREF
  $AA61  2B                         STORE_quick   ; inline operand = 11
  $AA62  D8 72 AA                   JUMPF_abs              $AA72
  $AA65  0B                         LOADL_quick   ; inline operand = 11
  $AA66  73                         ADD_qimm   ; inline operand = 3
  $AA67  D3                         BYTE_DEREF
  $AA68  8B 12                      BYTE_LOADR_imm1        +18
  $AA6A  B5                         MULT
  $AA6B  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $AA6E  BB                         ADD
  $AA6F  1D                         LOADR_quick   ; inline operand = 13
  $AA70  C0                         CMPEQ
  $AA71  CF                         RETURN
 >$AA72  40                         LOADL_qimm   ; inline operand = 0
  $AA73  CF                         RETURN

; ============================================================
; sub $AA74   (frame_off=-16, body @ $AA79)
; ============================================================
  $AA79  AC 74 B2                   CALL_abs               $B274 (battle_attacker_prefecture) {bytecode}
  $AA7C  2A                         STORE_quick   ; inline operand = 10
  $AA7D  0C                         LOADL_quick   ; inline operand = 12
  $AA7E  73                         ADD_qimm   ; inline operand = 3
  $AA7F  D3                         BYTE_DEREF
  $AA80  8B 12                      BYTE_LOADR_imm1        +18
  $AA82  B5                         MULT
  $AA83  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $AA86  BB                         ADD
  $AA87  28                         STORE_quick   ; inline operand = 8
  $AA88  DE F0 FF                   LEAL_far               $FFF0
  $AA8B  B3                         PUSHL
  $AA8C  3A                         PUSH_quick   ; inline operand = 10
  $AA8D  8E 4F A0                   PUSH_imm2              $A04F
  $AA90  8E F0 00                   PUSH_imm2              $00F0
  $AA93  62                         PUSH_qimm   ; inline operand = 2
  $AA94  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
  $AA98  DE F0 FF                   LEAL_far               $FFF0
  $AA9B  D6 B5 AA                   JUMP_abs               $AAB5
 >$AA9E  0B                         LOADL_quick   ; inline operand = 11
  $AA9F  D3                         BYTE_DEREF
  $AAA0  8B 18                      BYTE_LOADR_imm1        +24
  $AAA2  B5                         MULT
  $AAA3  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $AAA6  BB                         ADD
  $AAA7  29                         STORE_quick   ; inline operand = 9
  $AAA8  09                         LOADL_quick   ; inline operand = 9
  $AAA9  8F 16                      BYTE_ADD_imm1          +22
  $AAAB  B0                         DEREF
  $AAAC  18                         LOADR_quick   ; inline operand = 8
  $AAAD  C0                         CMPEQ
  $AAAE  D8 B3 AA                   JUMPF_abs              $AAB3
  $AAB1  09                         LOADL_quick   ; inline operand = 9
  $AAB2  CF                         RETURN
 >$AAB3  0B                         LOADL_quick   ; inline operand = 11
  $AAB4  D0                         INC
 >$AAB5  2B                         STORE_quick   ; inline operand = 11
  $AAB6  0B                         LOADL_quick   ; inline operand = 11
  $AAB7  D3                         BYTE_DEREF
  $AAB8  8C FF 00                   LOADR_imm2             $00FF
  $AABB  C1                         CMPNE
  $AABC  D7 9E AA                   JUMPT_abs              $AA9E
  $AABF  40                         LOADL_qimm   ; inline operand = 0
  $AAC0  CF                         RETURN

; ============================================================
; sub $AAC1   (frame_off=-2, body @ $AAC6)
; ============================================================
  $AAC6  3D                         PUSH_quick   ; inline operand = 13
  $AAC7  3C                         PUSH_quick   ; inline operand = 12
  $AAC8  E9 5C B1 04                CALL_abs_imm1          $B15C (strongest_neighbor_with_room) {bytecode}, $04
  $AACC  2B                         STORE_quick   ; inline operand = 11
  $AACD  D8 D9 AA                   JUMPF_abs              $AAD9
  $AAD0  0B                         LOADL_quick   ; inline operand = 11
  $AAD1  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $AAD4  BC                         SUB
  $AAD5  8B 18                      BYTE_LOADR_imm1        +24
  $AAD7  B8                         UDIV
  $AAD8  CF                         RETURN
 >$AAD9  3D                         PUSH_quick   ; inline operand = 13
  $AADA  3C                         PUSH_quick   ; inline operand = 12
  $AADB  E9 01 B1 04                CALL_abs_imm1          $B101 (strongest_serving_neighbor) {bytecode}, $04
  $AADF  2B                         STORE_quick   ; inline operand = 11
  $AAE0  D8 EE AA                   JUMPF_abs              $AAEE
  $AAE3  0B                         LOADL_quick   ; inline operand = 11
  $AAE4  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $AAE7  BC                         SUB
  $AAE8  8B 18                      BYTE_LOADR_imm1        +24
  $AAEA  B8                         UDIV
  $AAEB  8F 64                      BYTE_ADD_imm1          +100
  $AAED  CF                         RETURN
 >$AAEE  3C                         PUSH_quick   ; inline operand = 12
  $AAEF  E9 6E AF 02                CALL_abs_imm1          $AF6E (best_empty_neighbor) {bytecode}, $02
  $AAF3  2B                         STORE_quick   ; inline operand = 11
  $AAF4  D8 03 AB                   JUMPF_abs              $AB03
  $AAF7  0B                         LOADL_quick   ; inline operand = 11
  $AAF8  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $AAFB  BC                         SUB
  $AAFC  8B 18                      BYTE_LOADR_imm1        +24
  $AAFE  B8                         UDIV
  $AAFF  90 C8 00                   ADD_imm2               $00C8
  $AB02  CF                         RETURN
 >$AB03  8A FF 00                   LOADL_imm2             $00FF
  $AB06  CF                         RETURN

; ============================================================
; sub $AB07   (frame_off=-4, body @ $AB0C)
; ============================================================
  $AB0C  60                         PUSH_qimm   ; inline operand = 0
  $AB0D  E9 F7 D1 02                CALL_abs_imm1          $D1F7 (list_walk_77ed) {bytecode}, $02
  $AB11  D6 1E AB                   JUMP_abs               $AB1E
 >$AB14  0C                         LOADL_quick   ; inline operand = 12
  $AB15  1A                         LOADR_quick   ; inline operand = 10
  $AB16  C0                         CMPEQ
  $AB17  D8 1C AB                   JUMPF_abs              $AB1C
  $AB1A  41                         LOADL_qimm   ; inline operand = 1
  $AB1B  CF                         RETURN
 >$AB1C  0B                         LOADL_quick   ; inline operand = 11
  $AB1D  77                         ADD_qimm   ; inline operand = 7
 >$AB1E  2B                         STORE_quick   ; inline operand = 11
  $AB1F  0B                         LOADL_quick   ; inline operand = 11
  $AB20  B0                         DEREF
  $AB21  2A                         STORE_quick   ; inline operand = 10
  $AB22  D7 14 AB                   JUMPT_abs              $AB14
  $AB25  40                         LOADL_qimm   ; inline operand = 0
  $AB26  CF                         RETURN

; ============================================================
; sub $AB27   (frame_off=-2, body @ $AB2C)
; ============================================================
  $AB2C  8A 68 7A                   LOADL_imm2             $7A68 (side0_officer)
  $AB2F  D6 34 AB                   JUMP_abs               $AB34
 >$AB32  0B                         LOADL_quick   ; inline operand = 11
  $AB33  72                         ADD_qimm   ; inline operand = 2
 >$AB34  2B                         STORE_quick   ; inline operand = 11
  $AB35  0B                         LOADL_quick   ; inline operand = 11
  $AB36  B0                         DEREF
  $AB37  D7 32 AB                   JUMPT_abs              $AB32
  $AB3A  0B                         LOADL_quick   ; inline operand = 11
  $AB3B  CF                         RETURN

; ============================================================
; sub $AB3C   (frame_off=-2, body @ $AB41)
; ============================================================
  $AB41  3C                         PUSH_quick   ; inline operand = 12
  $AB42  E9 3A AA 02                CALL_abs_imm1          $AA3A (officer_in_pool) {bytecode}, $02
  $AB46  D7 93 AB                   JUMPT_abs              $AB93
  $AB49  3C                         PUSH_quick   ; inline operand = 12
  $AB4A  E9 D5 AE 02                CALL_abs_imm1          $AED5 (officer_roster_node) {bytecode}, $02
  $AB4E  B3                         PUSHL
  $AB4F  E9 12 AA 02                CALL_abs_imm1          $AA12 (officer_processed) {bytecode}, $02
  $AB53  D7 93 AB                   JUMPT_abs              $AB93
  $AB56  AC 27 AB                   CALL_abs               $AB27 (pool_list_end) {bytecode}
  $AB59  2B                         STORE_quick   ; inline operand = 11
  $AB5A  A4 66 7A                   LOADL_abs              $7A66 (player_side)
  $AB5D  D8 76 AB                   JUMPF_abs              $AB76
  $AB60  3C                         PUSH_quick   ; inline operand = 12
  $AB61  E9 07 AB 02                CALL_abs_imm1          $AB07 (officer_in_winner_list) {bytecode}, $02
  $AB65  D8 76 AB                   JUMPF_abs              $AB76
  $AB68  3C                         PUSH_quick   ; inline operand = 12
  $AB69  3C                         PUSH_quick   ; inline operand = 12
  $AB6A  E9 6D A9 02                CALL_abs_imm1          $A96D (officer_home_prefecture) {bytecode}, $02
  $AB6E  B3                         PUSHL
  $AB6F  E9 90 D9 04                CALL_abs_imm1          $D990 (try_unlink_4) {bytecode}, $04
  $AB73  D6 81 AB                   JUMP_abs               $AB81
 >$AB76  3C                         PUSH_quick   ; inline operand = 12
  $AB77  3C                         PUSH_quick   ; inline operand = 12
  $AB78  E9 6D A9 02                CALL_abs_imm1          $A96D (officer_home_prefecture) {bytecode}, $02
  $AB7C  B3                         PUSHL
  $AB7D  E9 64 D9 04                CALL_abs_imm1          $D964 (try_unlink_0) {bytecode}, $04
 >$AB81  0C                         LOADL_quick   ; inline operand = 12
  $AB82  74                         ADD_qimm   ; inline operand = 4
  $AB83  B3                         PUSHL
  $AB84  8A FF 00                   LOADL_imm2             $00FF
  $AB87  D4                         BYTE_POPSTORE
  $AB88  0B                         LOADL_quick   ; inline operand = 11
  $AB89  72                         ADD_qimm   ; inline operand = 2
  $AB8A  2B                         STORE_quick   ; inline operand = 11
  $AB8B  8F FE                      BYTE_ADD_imm1          -2
  $AB8D  B3                         PUSHL
  $AB8E  0C                         LOADL_quick   ; inline operand = 12
  $AB8F  B1                         POPSTORE
  $AB90  3B                         PUSH_quick   ; inline operand = 11
  $AB91  40                         LOADL_qimm   ; inline operand = 0
  $AB92  B1                         POPSTORE
 >$AB93  41                         LOADL_qimm   ; inline operand = 1
  $AB94  CF                         RETURN

; ============================================================
; sub $AB95   (frame_off=-2, body @ $AB9A)
; ============================================================
  $AB9A  3C                         PUSH_quick   ; inline operand = 12
  $AB9B  E9 6D A9 02                CALL_abs_imm1          $A96D (officer_home_prefecture) {bytecode}, $02
  $AB9F  2B                         STORE_quick   ; inline operand = 11
  $ABA0  A5 0A 7A                   BYTE_LOADL_abs         $7A0A (battle_active)
  $ABA3  51                         LOADR_qimm   ; inline operand = 1
  $ABA4  C0                         CMPEQ
  $ABA5  D8 0F AC                   JUMPF_abs              $AC0F
  $ABA8  0C                         LOADL_quick   ; inline operand = 12
  $ABA9  8F 11                      BYTE_ADD_imm1          +17
  $ABAB  D3                         BYTE_DEREF
  $ABAC  8B 3F                      BYTE_LOADR_imm1        +63
  $ABAE  DA                         AND
  $ABAF  53                         LOADR_qimm   ; inline operand = 3
  $ABB0  C0                         CMPEQ
  $ABB1  D8 E4 AB                   JUMPF_abs              $ABE4
  $ABB4  0C                         LOADL_quick   ; inline operand = 12
  $ABB5  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $ABB8  BC                         SUB
  $ABB9  8B 12                      BYTE_LOADR_imm1        +18
  $ABBB  B8                         UDIV
  $ABBC  B3                         PUSHL
  $ABBD  E9 69 C1 02                CALL_abs_imm1          $C169 {native}, $02
  $ABC1  A9 64 7A                   BYTE_STORE_abs         $7A64 (battle_ui_arg)
  $ABC4  3C                         PUSH_quick   ; inline operand = 12
  $ABC5  E9 B8 D1 02                CALL_abs_imm1          $D1B8 (load_char_record) {bytecode}, $02
  $ABC9  B3                         PUSHL
  $ABCA  8E 37 79                   PUSH_imm2              $7937
  $ABCD  E9 7F DD 04                CALL_abs_imm1          $DD7F {native}, $04
  $ABD1  3C                         PUSH_quick   ; inline operand = 12
  $ABD2  E9 7F D2 02                CALL_abs_imm1          $D27F (sub_matches_player2) {bytecode}, $02
  $ABD6  D8 15 AC                   JUMPF_abs              $AC15
  $ABD9  42                         LOADL_qimm   ; inline operand = 2
  $ABDA  A9 FA 71                   BYTE_STORE_abs         $71FA (pending_event)
  $ABDD  0C                         LOADL_quick   ; inline operand = 12
  $ABDE  A8 0E 7A                   STORE_abs              $7A0E (captured_officer)
  $ABE1  D6 15 AC                   JUMP_abs               $AC15
 >$ABE4  0C                         LOADL_quick   ; inline operand = 12
  $ABE5  8F 11                      BYTE_ADD_imm1          +17
  $ABE7  D3                         BYTE_DEREF
  $ABE8  8B 3F                      BYTE_LOADR_imm1        +63
  $ABEA  DA                         AND
  $ABEB  D7 15 AC                   JUMPT_abs              $AC15
  $ABEE  44                         LOADL_qimm   ; inline operand = 4
  $ABEF  A9 FA 71                   BYTE_STORE_abs         $71FA (pending_event)
  $ABF2  AC 2E B2                   CALL_abs               $B22E (battle_loser_leader) {bytecode}
  $ABF5  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $ABF8  BC                         SUB
  $ABF9  8B 12                      BYTE_LOADR_imm1        +18
  $ABFB  B8                         UDIV
  $ABFC  A9 36 79                   BYTE_STORE_abs         $7936 (defeated_ruler_id)
  $ABFF  3C                         PUSH_quick   ; inline operand = 12
  $AC00  E9 B8 D1 02                CALL_abs_imm1          $D1B8 (load_char_record) {bytecode}, $02
  $AC04  B3                         PUSHL
  $AC05  8E 37 79                   PUSH_imm2              $7937
  $AC08  E9 7F DD 04                CALL_abs_imm1          $DD7F {native}, $04
  $AC0C  D6 15 AC                   JUMP_abs               $AC15
 >$AC0F  3C                         PUSH_quick   ; inline operand = 12
  $AC10  3B                         PUSH_quick   ; inline operand = 11
  $AC11  E9 64 D9 04                CALL_abs_imm1          $D964 (try_unlink_0) {bytecode}, $04
 >$AC15  0C                         LOADL_quick   ; inline operand = 12
  $AC16  74                         ADD_qimm   ; inline operand = 4
  $AC17  B3                         PUSHL
  $AC18  0B                         LOADL_quick   ; inline operand = 11
  $AC19  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $AC1C  BC                         SUB
  $AC1D  8B 18                      BYTE_LOADR_imm1        +24
  $AC1F  B8                         UDIV
  $AC20  D4                         BYTE_POPSTORE
  $AC21  8D 20                      BYTE_PUSH_imm1         +32
  $AC23  3C                         PUSH_quick   ; inline operand = 12
  $AC24  E9 18 D2 04                CALL_abs_imm1          $D218 (set_officer_type) {bytecode}, $04
  $AC28  41                         LOADL_qimm   ; inline operand = 1
  $AC29  CF                         RETURN

; ============================================================
; sub $AC2A   (frame_off=+0, body @ $AC2F)
; ============================================================
  $AC2F  64                         PUSH_qimm   ; inline operand = 4
  $AC30  0C                         LOADL_quick   ; inline operand = 12
  $AC31  72                         ADD_qimm   ; inline operand = 2
  $AC32  B4                         POPR
  $AC33  B3                         PUSHL
  $AC34  D3                         BYTE_DEREF
  $AC35  DB                         OR
  $AC36  D4                         BYTE_POPSTORE
  $AC37  CF                         RETURN

; ============================================================
; sub $AC38   (frame_off=+0, body @ $AC3D)
; ============================================================
  $AC3D  0D                         LOADL_quick   ; inline operand = 13
  $AC3E  D7 42 AC                   JUMPT_abs              $AC42
  $AC41  CF                         RETURN
 >$AC42  0D                         LOADL_quick   ; inline operand = 13
  $AC43  73                         ADD_qimm   ; inline operand = 3
  $AC44  D3                         BYTE_DEREF
  $AC45  8B 12                      BYTE_LOADR_imm1        +18
  $AC47  B5                         MULT
  $AC48  8C 16 60                   LOADR_imm2             $6016
  $AC4B  BB                         ADD
  $AC4C  D3                         BYTE_DEREF
  $AC4D  8B 3F                      BYTE_LOADR_imm1        +63
  $AC4F  DA                         AND
  $AC50  D7 58 AC                   JUMPT_abs              $AC58
  $AC53  8D 36                      BYTE_PUSH_imm1         +54
  $AC55  D6 5A AC                   JUMP_abs               $AC5A
 >$AC58  8D 37                      BYTE_PUSH_imm1         +55
 >$AC5A  3D                         PUSH_quick   ; inline operand = 13
  $AC5B  E9 18 D2 04                CALL_abs_imm1          $D218 (set_officer_type) {bytecode}, $04
  $AC5F  0C                         LOADL_quick   ; inline operand = 12
  $AC60  D8 77 AC                   JUMPF_abs              $AC77
  $AC63  3D                         PUSH_quick   ; inline operand = 13
  $AC64  3D                         PUSH_quick   ; inline operand = 13
  $AC65  E9 40 B0 02                CALL_abs_imm1          $B040 (pick_capture_prefecture) {bytecode}, $02
  $AC69  B3                         PUSHL
  $AC6A  3D                         PUSH_quick   ; inline operand = 13
  $AC6B  E9 6D A9 02                CALL_abs_imm1          $A96D (officer_home_prefecture) {bytecode}, $02
  $AC6F  B3                         PUSHL
  $AC70  E9 48 DA 06                CALL_abs_imm1          $DA48 (list_relink_u0_i2) {bytecode}, $06
  $AC74  D6 82 AC                   JUMP_abs               $AC82
 >$AC77  3D                         PUSH_quick   ; inline operand = 13
  $AC78  3D                         PUSH_quick   ; inline operand = 13
  $AC79  E9 40 B0 02                CALL_abs_imm1          $B040 (pick_capture_prefecture) {bytecode}, $02
  $AC7D  B3                         PUSHL
  $AC7E  E9 B9 DB 04                CALL_abs_imm1          $DBB9 (list_prepend_i2) {bytecode}, $04
 >$AC82  CF                         RETURN

; ============================================================
; sub $AC83   (frame_off=+0, body @ $AC88)
; ============================================================
  $AC88  3C                         PUSH_quick   ; inline operand = 12
  $AC89  E9 D5 AE 02                CALL_abs_imm1          $AED5 (officer_roster_node) {bytecode}, $02
  $AC8D  B3                         PUSHL
  $AC8E  E9 12 AA 02                CALL_abs_imm1          $AA12 (officer_processed) {bytecode}, $02
  $AC92  D8 96 AC                   JUMPF_abs              $AC96
  $AC95  CF                         RETURN
 >$AC96  3C                         PUSH_quick   ; inline operand = 12
  $AC97  E9 F6 A9 02                CALL_abs_imm1          $A9F6 (officer_can_flee) {bytecode}, $02
  $AC9B  D8 B1 AC                   JUMPF_abs              $ACB1
  $AC9E  3C                         PUSH_quick   ; inline operand = 12
  $AC9F  61                         PUSH_qimm   ; inline operand = 1
  $ACA0  E9 38 AC 04                CALL_abs_imm1          $AC38 (capture_officer) {bytecode}, $04
  $ACA4  3C                         PUSH_quick   ; inline operand = 12
  $ACA5  E9 D5 AE 02                CALL_abs_imm1          $AED5 (officer_roster_node) {bytecode}, $02
  $ACA9  B3                         PUSHL
  $ACAA  E9 2A AC 02                CALL_abs_imm1          $AC2A (mark_officer_processed) {bytecode}, $02
  $ACAE  D6 B6 AC                   JUMP_abs               $ACB6
 >$ACB1  3C                         PUSH_quick   ; inline operand = 12
  $ACB2  E9 3C AB 02                CALL_abs_imm1          $AB3C (release_officer_to_pool) {bytecode}, $02
 >$ACB6  CF                         RETURN

; ============================================================
; sub $ACB7   (frame_off=+0, body @ $ACBC)
; ============================================================
  $ACBC  3D                         PUSH_quick   ; inline operand = 13
  $ACBD  E9 D5 AE 02                CALL_abs_imm1          $AED5 (officer_roster_node) {bytecode}, $02
  $ACC1  B3                         PUSHL
  $ACC2  E9 12 AA 02                CALL_abs_imm1          $AA12 (officer_processed) {bytecode}, $02
  $ACC6  D7 20 AD                   JUMPT_abs              $AD20
  $ACC9  A4 66 7A                   LOADL_abs              $7A66 (player_side)
  $ACCC  D8 14 AD                   JUMPF_abs              $AD14
  $ACCF  3D                         PUSH_quick   ; inline operand = 13
  $ACD0  E9 07 AB 02                CALL_abs_imm1          $AB07 (officer_in_winner_list) {bytecode}, $02
  $ACD4  D8 14 AD                   JUMPF_abs              $AD14
  $ACD7  0D                         LOADL_quick   ; inline operand = 13
  $ACD8  73                         ADD_qimm   ; inline operand = 3
  $ACD9  D3                         BYTE_DEREF
  $ACDA  8B 12                      BYTE_LOADR_imm1        +18
  $ACDC  B5                         MULT
  $ACDD  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $ACE0  BB                         ADD
  $ACE1  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $ACE4  BC                         SUB
  $ACE5  8B 12                      BYTE_LOADR_imm1        +18
  $ACE7  B8                         UDIV
  $ACE8  B3                         PUSHL
  $ACE9  E9 69 C1 02                CALL_abs_imm1          $C169 {native}, $02
  $ACED  D2                         LSHIFT1
  $ACEE  8C 43 72                   LOADR_imm2             $7243 (lord_turn_flag)
  $ACF1  BB                         ADD
  $ACF2  B0                         DEREF
  $ACF3  D8 05 AD                   JUMPF_abs              $AD05
  $ACF6  3D                         PUSH_quick   ; inline operand = 13
  $ACF7  3C                         PUSH_quick   ; inline operand = 12
  $ACF8  3D                         PUSH_quick   ; inline operand = 13
  $ACF9  E9 6D A9 02                CALL_abs_imm1          $A96D (officer_home_prefecture) {bytecode}, $02
  $ACFD  B3                         PUSHL
  $ACFE  E9 11 DA 06                CALL_abs_imm1          $DA11 (list_relink_u4_i4) {bytecode}, $06
  $AD02  D6 20 AD                   JUMP_abs               $AD20
 >$AD05  3D                         PUSH_quick   ; inline operand = 13
  $AD06  3C                         PUSH_quick   ; inline operand = 12
  $AD07  3D                         PUSH_quick   ; inline operand = 13
  $AD08  E9 6D A9 02                CALL_abs_imm1          $A96D (officer_home_prefecture) {bytecode}, $02
  $AD0C  B3                         PUSHL
  $AD0D  E9 21 DB 06                CALL_abs_imm1          $DB21 (list_relink_u4_i0) {bytecode}, $06
  $AD11  D6 20 AD                   JUMP_abs               $AD20
 >$AD14  3D                         PUSH_quick   ; inline operand = 13
  $AD15  3C                         PUSH_quick   ; inline operand = 12
  $AD16  3D                         PUSH_quick   ; inline operand = 13
  $AD17  E9 6D A9 02                CALL_abs_imm1          $A96D (officer_home_prefecture) {bytecode}, $02
  $AD1B  B3                         PUSHL
  $AD1C  E9 A6 D9 06                CALL_abs_imm1          $D9A6 (list_relink_u0_i0) {bytecode}, $06
 >$AD20  CF                         RETURN

; ============================================================
; sub $AD21   (frame_off=-8, body @ $AD26)
; ============================================================
  $AD26  0C                         LOADL_quick   ; inline operand = 12
  $AD27  D6 5E AD                   JUMP_abs               $AD5E
 >$AD2A  0A                         LOADL_quick   ; inline operand = 10
  $AD2B  D6 56 AD                   JUMP_abs               $AD56
 >$AD2E  0A                         LOADL_quick   ; inline operand = 10
  $AD2F  B0                         DEREF
  $AD30  8F 10                      BYTE_ADD_imm1          +16
  $AD32  D3                         BYTE_DEREF
  $AD33  A2 FF FF                   BYTE_STORE_far         $FFFF
  $AD36  09                         LOADL_quick   ; inline operand = 9
  $AD37  B0                         DEREF
  $AD38  8F 10                      BYTE_ADD_imm1          +16
  $AD3A  D3                         BYTE_DEREF
  $AD3B  A2 FE FF                   BYTE_STORE_far         $FFFE
  $AD3E  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $AD41  B3                         PUSHL
  $AD42  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $AD45  B4                         POPR
  $AD46  C6                         UCMPLT
  $AD47  D8 54 AD                   JUMPF_abs              $AD54
  $AD4A  0A                         LOADL_quick   ; inline operand = 10
  $AD4B  B0                         DEREF
  $AD4C  28                         STORE_quick   ; inline operand = 8
  $AD4D  3A                         PUSH_quick   ; inline operand = 10
  $AD4E  09                         LOADL_quick   ; inline operand = 9
  $AD4F  B0                         DEREF
  $AD50  B1                         POPSTORE
  $AD51  39                         PUSH_quick   ; inline operand = 9
  $AD52  08                         LOADL_quick   ; inline operand = 8
  $AD53  B1                         POPSTORE
 >$AD54  09                         LOADL_quick   ; inline operand = 9
  $AD55  72                         ADD_qimm   ; inline operand = 2
 >$AD56  29                         STORE_quick   ; inline operand = 9
  $AD57  09                         LOADL_quick   ; inline operand = 9
  $AD58  B0                         DEREF
  $AD59  D7 2E AD                   JUMPT_abs              $AD2E
  $AD5C  0A                         LOADL_quick   ; inline operand = 10
  $AD5D  72                         ADD_qimm   ; inline operand = 2
 >$AD5E  2A                         STORE_quick   ; inline operand = 10
  $AD5F  0A                         LOADL_quick   ; inline operand = 10
  $AD60  B0                         DEREF
  $AD61  D7 2A AD                   JUMPT_abs              $AD2A
  $AD64  CF                         RETURN

; ============================================================
; sub $AD65   (frame_off=-12, body @ $AD6A)
; ============================================================
  $AD6A  8A 68 7A                   LOADL_imm2             $7A68 (side0_officer)
  $AD6D  D6 B8 AD                   JUMP_abs               $ADB8
 >$AD70  09                         LOADL_quick   ; inline operand = 9
  $AD71  D6 B0 AD                   JUMP_abs               $ADB0
 >$AD74  09                         LOADL_quick   ; inline operand = 9
  $AD75  B0                         DEREF
  $AD76  27                         STORE_quick   ; inline operand = 7
  $AD77  08                         LOADL_quick   ; inline operand = 8
  $AD78  B0                         DEREF
  $AD79  26                         STORE_quick   ; inline operand = 6
  $AD7A  07                         LOADL_quick   ; inline operand = 7
  $AD7B  8F 11                      BYTE_ADD_imm1          +17
  $AD7D  D3                         BYTE_DEREF
  $AD7E  8B 3F                      BYTE_LOADR_imm1        +63
  $AD80  DA                         AND
  $AD81  A2 FF FF                   BYTE_STORE_far         $FFFF
  $AD84  06                         LOADL_quick   ; inline operand = 6
  $AD85  8F 11                      BYTE_ADD_imm1          +17
  $AD87  D3                         BYTE_DEREF
  $AD88  8B 3F                      BYTE_LOADR_imm1        +63
  $AD8A  DA                         AND
  $AD8B  A2 FE FF                   BYTE_STORE_far         $FFFE
  $AD8E  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $AD91  8C 00 BF                   LOADR_imm2             $BF00
  $AD94  BB                         ADD
  $AD95  D3                         BYTE_DEREF
  $AD96  B3                         PUSHL
  $AD97  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $AD9A  8C 00 BF                   LOADR_imm2             $BF00
  $AD9D  BB                         ADD
  $AD9E  D3                         BYTE_DEREF
  $AD9F  B4                         POPR
  $ADA0  C8                         UCMPGT
  $ADA1  D8 AE AD                   JUMPF_abs              $ADAE
  $ADA4  09                         LOADL_quick   ; inline operand = 9
  $ADA5  B0                         DEREF
  $ADA6  2A                         STORE_quick   ; inline operand = 10
  $ADA7  39                         PUSH_quick   ; inline operand = 9
  $ADA8  08                         LOADL_quick   ; inline operand = 8
  $ADA9  B0                         DEREF
  $ADAA  B1                         POPSTORE
  $ADAB  38                         PUSH_quick   ; inline operand = 8
  $ADAC  0A                         LOADL_quick   ; inline operand = 10
  $ADAD  B1                         POPSTORE
 >$ADAE  08                         LOADL_quick   ; inline operand = 8
  $ADAF  72                         ADD_qimm   ; inline operand = 2
 >$ADB0  28                         STORE_quick   ; inline operand = 8
  $ADB1  08                         LOADL_quick   ; inline operand = 8
  $ADB2  B0                         DEREF
  $ADB3  D7 74 AD                   JUMPT_abs              $AD74
  $ADB6  09                         LOADL_quick   ; inline operand = 9
  $ADB7  72                         ADD_qimm   ; inline operand = 2
 >$ADB8  29                         STORE_quick   ; inline operand = 9
  $ADB9  09                         LOADL_quick   ; inline operand = 9
  $ADBA  B0                         DEREF
  $ADBB  D7 70 AD                   JUMPT_abs              $AD70
  $ADBE  CF                         RETURN

; ============================================================
; sub $ADBF   (frame_off=-10, body @ $ADC4)
; ============================================================
  $ADC4  0C                         LOADL_quick   ; inline operand = 12
  $ADC5  7D                         ADD_qimm   ; inline operand = 13
  $ADC6  D3                         BYTE_DEREF
  $ADC7  52                         LOADR_qimm   ; inline operand = 2
  $ADC8  BE                         URSHIFT
  $ADC9  B3                         PUSHL
  $ADCA  89 37                      BYTE_LOADL_imm1        +55
  $ADCC  B4                         POPR
  $ADCD  BC                         SUB
  $ADCE  2B                         STORE_quick   ; inline operand = 11
  $ADCF  3C                         PUSH_quick   ; inline operand = 12
  $ADD0  E9 9F D4 02                CALL_abs_imm1          $D49F (best_stat_index) {bytecode}, $02
  $ADD4  B3                         PUSHL
  $ADD5  3D                         PUSH_quick   ; inline operand = 13
  $ADD6  E9 5E D1 04                CALL_abs_imm1          $D15E (get_char_stat) {bytecode}, $04
  $ADDA  28                         STORE_quick   ; inline operand = 8
  $ADDB  3C                         PUSH_quick   ; inline operand = 12
  $ADDC  E9 34 D2 02                CALL_abs_imm1          $D234 (max_char_stat3) {bytecode}, $02
  $ADE0  D0                         INC
  $ADE1  27                         STORE_quick   ; inline operand = 7
  $ADE2  0D                         LOADL_quick   ; inline operand = 13
  $ADE3  7E                         ADD_qimm   ; inline operand = 14
  $ADE4  B0                         DEREF
  $ADE5  90 F4 01                   ADD_imm2               $01F4
  $ADE8  B3                         PUSHL
  $ADE9  E9 BF E3 02                CALL_abs_imm1          $E3BF {native}, $02
  $ADED  2A                         STORE_quick   ; inline operand = 10
  $ADEE  8D 16                      BYTE_PUSH_imm1         +22
  $ADF0  3A                         PUSH_quick   ; inline operand = 10
  $ADF1  38                         PUSH_quick   ; inline operand = 8
  $ADF2  E9 3F E1 06                CALL_abs_imm1          $E13F (muldiv) {bytecode}, $06
  $ADF6  2A                         STORE_quick   ; inline operand = 10
  $ADF7  8D 64                      BYTE_PUSH_imm1         +100
  $ADF9  37                         PUSH_quick   ; inline operand = 7
  $ADFA  3A                         PUSH_quick   ; inline operand = 10
  $ADFB  3B                         PUSH_quick   ; inline operand = 11
  $ADFC  E9 3F E1 06                CALL_abs_imm1          $E13F (muldiv) {bytecode}, $06
  $AE00  B3                         PUSHL
  $AE01  E9 A5 F2 04                CALL_abs_imm1          $F2A5 (min16) {native}, $04
  $AE05  2B                         STORE_quick   ; inline operand = 11
  $AE06  3D                         PUSH_quick   ; inline operand = 13
  $AE07  E9 7F D2 02                CALL_abs_imm1          $D27F (sub_matches_player2) {bytecode}, $02
  $AE0B  D8 1A AE                   JUMPF_abs              $AE1A
  $AE0E  A5 F9 71                   BYTE_LOADL_abs         $71F9 (difficulty)
  $AE11  B3                         PUSHL
  $AE12  DE FE FF                   LEAL_far               $FFFE
  $AE15  B3                         PUSHL
  $AE16  E9 75 E1 04                CALL_abs_imm1          $E175 (sub_word_saturating) {bytecode}, $04
 >$AE1A  0C                         LOADL_quick   ; inline operand = 12
  $AE1B  7D                         ADD_qimm   ; inline operand = 13
  $AE1C  B3                         PUSHL
  $AE1D  0B                         LOADL_quick   ; inline operand = 11
  $AE1E  D4                         BYTE_POPSTORE
  $AE1F  CF                         RETURN

; ============================================================
; sub $AE20   (frame_off=+0, body @ $AE25)
; ============================================================
  $AE25  3E                         PUSH_quick   ; inline operand = 14
  $AE26  E9 D5 AE 02                CALL_abs_imm1          $AED5 (officer_roster_node) {bytecode}, $02
  $AE2A  B3                         PUSHL
  $AE2B  E9 12 AA 02                CALL_abs_imm1          $AA12 (officer_processed) {bytecode}, $02
  $AE2F  D7 43 AE                   JUMPT_abs              $AE43
  $AE32  3D                         PUSH_quick   ; inline operand = 13
  $AE33  E9 0C AF 02                CALL_abs_imm1          $AF0C (lowest_loyalty_officer) {bytecode}, $02
  $AE37  B3                         PUSHL
  $AE38  61                         PUSH_qimm   ; inline operand = 1
  $AE39  E9 38 AC 04                CALL_abs_imm1          $AC38 (capture_officer) {bytecode}, $04
  $AE3D  3E                         PUSH_quick   ; inline operand = 14
  $AE3E  3D                         PUSH_quick   ; inline operand = 13
  $AE3F  E9 B7 AC 04                CALL_abs_imm1          $ACB7 (relink_officer_to) {bytecode}, $04
 >$AE43  CF                         RETURN

; ============================================================
; sub $AE44   (frame_off=-5, body @ $AE49)
; ============================================================
  $AE49  8A ED 77                   LOADL_imm2             $77ED
  $AE4C  D6 8E AE                   JUMP_abs               $AE8E
 >$AE4F  87 FD                      PUSH_near              $FD
  $AE51  E9 12 AA 02                CALL_abs_imm1          $AA12 (officer_processed) {bytecode}, $02
  $AE55  D7 8B AE                   JUMPT_abs              $AE8B
  $AE58  87 FB                      PUSH_near              $FB
  $AE5A  E9 3A AA 02                CALL_abs_imm1          $AA3A (officer_in_pool) {bytecode}, $02
  $AE5E  D7 8B AE                   JUMPT_abs              $AE8B
  $AE61  81 FD                      LOADL_near             $FD
  $AE63  72                         ADD_qimm   ; inline operand = 2
  $AE64  D3                         BYTE_DEREF
  $AE65  A2 FF FF                   BYTE_STORE_far         $FFFF
  $AE68  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $AE6B  8B 40                      BYTE_LOADR_imm1        +64
  $AE6D  DA                         AND
  $AE6E  D7 7C AE                   JUMPT_abs              $AE7C
  $AE71  A0 0B 00                   BYTE_LOADL_far         $000B
  $AE74  B3                         PUSHL
  $AE75  E9 97 DC 02                CALL_abs_imm1          $DC97 (roll_percent) {bytecode}, $02
  $AE79  D8 85 AE                   JUMPF_abs              $AE85
 >$AE7C  87 FB                      PUSH_near              $FB
  $AE7E  E9 3C AB 02                CALL_abs_imm1          $AB3C (release_officer_to_pool) {bytecode}, $02
  $AE82  D6 8B AE                   JUMP_abs               $AE8B
 >$AE85  87 FD                      PUSH_near              $FD
  $AE87  E9 2A AC 02                CALL_abs_imm1          $AC2A (mark_officer_processed) {bytecode}, $02
 >$AE8B  81 FD                      LOADL_near             $FD
  $AE8D  77                         ADD_qimm   ; inline operand = 7
 >$AE8E  85 FD                      STORE_near             $FD
  $AE90  81 FD                      LOADL_near             $FD
  $AE92  B0                         DEREF
  $AE93  85 FB                      STORE_near             $FB
  $AE95  D7 4F AE                   JUMPT_abs              $AE4F
  $AE98  CF                         RETURN

; ============================================================
; sub $AE99   (frame_off=-2, body @ $AE9E)
; ============================================================
  $AE9E  0C                         LOADL_quick   ; inline operand = 12
  $AE9F  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $AEA2  BC                         SUB
  $AEA3  8B 12                      BYTE_LOADR_imm1        +18
  $AEA5  B8                         UDIV
  $AEA6  A2 FE FF                   BYTE_STORE_far         $FFFE
  $AEA9  40                         LOADL_qimm   ; inline operand = 0
  $AEAA  D6 C6 AE                   JUMP_abs               $AEC6
 >$AEAD  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $AEB0  B3                         PUSHL
  $AEB1  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $AEB4  8C 31 72                   LOADR_imm2             $7231 (player_slots)
  $AEB7  BB                         ADD
  $AEB8  D3                         BYTE_DEREF
  $AEB9  B4                         POPR
  $AEBA  C0                         CMPEQ
  $AEBB  D8 C2 AE                   JUMPF_abs              $AEC2
  $AEBE  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $AEC1  CF                         RETURN
 >$AEC2  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $AEC5  D0                         INC
 >$AEC6  A2 FF FF                   BYTE_STORE_far         $FFFF
  $AEC9  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $AECC  57                         LOADR_qimm   ; inline operand = 7
  $AECD  C6                         UCMPLT
  $AECE  D7 AD AE                   JUMPT_abs              $AEAD
  $AED1  8A FF 00                   LOADL_imm2             $00FF
  $AED4  CF                         RETURN

; ============================================================
; sub $AED5   (frame_off=-4, body @ $AEDA)
; ============================================================
  $AEDA  8A ED 77                   LOADL_imm2             $77ED
  $AEDD  D6 EA AE                   JUMP_abs               $AEEA
 >$AEE0  0B                         LOADL_quick   ; inline operand = 11
  $AEE1  1C                         LOADR_quick   ; inline operand = 12
  $AEE2  C0                         CMPEQ
  $AEE3  D8 E8 AE                   JUMPF_abs              $AEE8
  $AEE6  0A                         LOADL_quick   ; inline operand = 10
  $AEE7  CF                         RETURN
 >$AEE8  0A                         LOADL_quick   ; inline operand = 10
  $AEE9  77                         ADD_qimm   ; inline operand = 7
 >$AEEA  2A                         STORE_quick   ; inline operand = 10
  $AEEB  0A                         LOADL_quick   ; inline operand = 10
  $AEEC  B0                         DEREF
  $AEED  2B                         STORE_quick   ; inline operand = 11
  $AEEE  D7 E0 AE                   JUMPT_abs              $AEE0
  $AEF1  61                         PUSH_qimm   ; inline operand = 1
  $AEF2  E9 F7 D1 02                CALL_abs_imm1          $D1F7 (list_walk_77ed) {bytecode}, $02
  $AEF6  D6 03 AF                   JUMP_abs               $AF03
 >$AEF9  0B                         LOADL_quick   ; inline operand = 11
  $AEFA  1C                         LOADR_quick   ; inline operand = 12
  $AEFB  C0                         CMPEQ
  $AEFC  D8 01 AF                   JUMPF_abs              $AF01
  $AEFF  0A                         LOADL_quick   ; inline operand = 10
  $AF00  CF                         RETURN
 >$AF01  0A                         LOADL_quick   ; inline operand = 10
  $AF02  77                         ADD_qimm   ; inline operand = 7
 >$AF03  2A                         STORE_quick   ; inline operand = 10
  $AF04  0A                         LOADL_quick   ; inline operand = 10
  $AF05  B0                         DEREF
  $AF06  2B                         STORE_quick   ; inline operand = 11
  $AF07  D7 F9 AE                   JUMPT_abs              $AEF9
  $AF0A  40                         LOADL_qimm   ; inline operand = 0
  $AF0B  CF                         RETURN

; ============================================================
; sub $AF0C   (frame_off=-86, body @ $AF11)
; ============================================================
  $AF11  40                         LOADL_qimm   ; inline operand = 0
  $AF12  85 AA                      STORE_near             $AA
  $AF14  89 64                      BYTE_LOADL_imm1        +100
  $AF16  29                         STORE_quick   ; inline operand = 9
  $AF17  8E FC D2                   PUSH_imm2              $D2FC (deref_word)
  $AF1A  DE AE FF                   LEAL_far               $FFAE
  $AF1D  B3                         PUSHL
  $AF1E  3C                         PUSH_quick   ; inline operand = 12
  $AF1F  E9 5B D4 06                CALL_abs_imm1          $D45B (build_officer_list) {bytecode}, $06
  $AF23  2A                         STORE_quick   ; inline operand = 10
  $AF24  40                         LOADL_qimm   ; inline operand = 0
  $AF25  2B                         STORE_quick   ; inline operand = 11
  $AF26  DE AE FF                   LEAL_far               $FFAE
  $AF29  27                         STORE_quick   ; inline operand = 7
  $AF2A  D6 65 AF                   JUMP_abs               $AF65
 >$AF2D  07                         LOADL_quick   ; inline operand = 7
  $AF2E  B0                         DEREF
  $AF2F  85 AC                      STORE_near             $AC
  $AF31  81 AC                      LOADL_near             $AC
  $AF33  8F 11                      BYTE_ADD_imm1          +17
  $AF35  D3                         BYTE_DEREF
  $AF36  8B 3F                      BYTE_LOADR_imm1        +63
  $AF38  DA                         AND
  $AF39  55                         LOADR_qimm   ; inline operand = 5
  $AF3A  C0                         CMPEQ
  $AF3B  D7 4B AF                   JUMPT_abs              $AF4B
  $AF3E  81 AC                      LOADL_near             $AC
  $AF40  8F 11                      BYTE_ADD_imm1          +17
  $AF42  D3                         BYTE_DEREF
  $AF43  8B 3F                      BYTE_LOADR_imm1        +63
  $AF45  DA                         AND
  $AF46  52                         LOADR_qimm   ; inline operand = 2
  $AF47  C0                         CMPEQ
  $AF48  D8 5C AF                   JUMPF_abs              $AF5C
 >$AF4B  81 AC                      LOADL_near             $AC
  $AF4D  7D                         ADD_qimm   ; inline operand = 13
  $AF4E  D3                         BYTE_DEREF
  $AF4F  28                         STORE_quick   ; inline operand = 8
  $AF50  08                         LOADL_quick   ; inline operand = 8
  $AF51  19                         LOADR_quick   ; inline operand = 9
  $AF52  C7                         UCMPLE
  $AF53  D8 5C AF                   JUMPF_abs              $AF5C
  $AF56  08                         LOADL_quick   ; inline operand = 8
  $AF57  29                         STORE_quick   ; inline operand = 9
  $AF58  81 AC                      LOADL_near             $AC
  $AF5A  85 AA                      STORE_near             $AA
 >$AF5C  0B                         LOADL_quick   ; inline operand = 11
  $AF5D  D0                         INC
  $AF5E  2B                         STORE_quick   ; inline operand = 11
  $AF5F  D1                         DEC
  $AF60  07                         LOADL_quick   ; inline operand = 7
  $AF61  72                         ADD_qimm   ; inline operand = 2
  $AF62  27                         STORE_quick   ; inline operand = 7
  $AF63  8F FE                      BYTE_ADD_imm1          -2
 >$AF65  0B                         LOADL_quick   ; inline operand = 11
  $AF66  1A                         LOADR_quick   ; inline operand = 10
  $AF67  C6                         UCMPLT
  $AF68  D7 2D AF                   JUMPT_abs              $AF2D
  $AF6B  81 AA                      LOADL_near             $AA
  $AF6D  CF                         RETURN

; ============================================================
; sub $AF6E   (frame_off=-16, body @ $AF73)
; ============================================================
  $AF73  40                         LOADL_qimm   ; inline operand = 0
  $AF74  28                         STORE_quick   ; inline operand = 8
  $AF75  40                         LOADL_qimm   ; inline operand = 0
  $AF76  A2 FF FF                   BYTE_STORE_far         $FFFF
  $AF79  DE F0 FF                   LEAL_far               $FFF0
  $AF7C  B3                         PUSHL
  $AF7D  3C                         PUSH_quick   ; inline operand = 12
  $AF7E  8E 4F A0                   PUSH_imm2              $A04F
  $AF81  8E F0 00                   PUSH_imm2              $00F0
  $AF84  62                         PUSH_qimm   ; inline operand = 2
  $AF85  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
  $AF89  DE F0 FF                   LEAL_far               $FFF0
  $AF8C  D6 C5 AF                   JUMP_abs               $AFC5
 >$AF8F  0A                         LOADL_quick   ; inline operand = 10
  $AF90  D3                         BYTE_DEREF
  $AF91  8B 18                      BYTE_LOADR_imm1        +24
  $AF93  B5                         MULT
  $AF94  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $AF97  BB                         ADD
  $AF98  29                         STORE_quick   ; inline operand = 9
  $AF99  39                         PUSH_quick   ; inline operand = 9
  $AF9A  8E 03 A0                   PUSH_imm2              $A003
  $AF9D  8E F0 00                   PUSH_imm2              $00F0
  $AFA0  62                         PUSH_qimm   ; inline operand = 2
  $AFA1  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $AFA5  A2 FE FF                   BYTE_STORE_far         $FFFE
  $AFA8  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $AFAB  B3                         PUSHL
  $AFAC  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $AFAF  B4                         POPR
  $AFB0  C9                         UCMPGE
  $AFB1  D8 C3 AF                   JUMPF_abs              $AFC3
  $AFB4  09                         LOADL_quick   ; inline operand = 9
  $AFB5  8F 16                      BYTE_ADD_imm1          +22
  $AFB7  B0                         DEREF
  $AFB8  D7 C3 AF                   JUMPT_abs              $AFC3
  $AFBB  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $AFBE  A2 FF FF                   BYTE_STORE_far         $FFFF
  $AFC1  09                         LOADL_quick   ; inline operand = 9
  $AFC2  28                         STORE_quick   ; inline operand = 8
 >$AFC3  0A                         LOADL_quick   ; inline operand = 10
  $AFC4  D0                         INC
 >$AFC5  2A                         STORE_quick   ; inline operand = 10
  $AFC6  0A                         LOADL_quick   ; inline operand = 10
  $AFC7  D3                         BYTE_DEREF
  $AFC8  8C FF 00                   LOADR_imm2             $00FF
  $AFCB  C1                         CMPNE
  $AFCC  D7 8F AF                   JUMPT_abs              $AF8F
  $AFCF  08                         LOADL_quick   ; inline operand = 8
  $AFD0  CF                         RETURN

; ============================================================
; sub $AFD1   (frame_off=-7, body @ $AFD6)
; ============================================================
  $AFD6  40                         LOADL_qimm   ; inline operand = 0
  $AFD7  A2 FD FF                   BYTE_STORE_far         $FFFD
  $AFDA  8A 3A 73                   LOADL_imm2             $733A (prefecture_array)
  $AFDD  85 FB                      STORE_near             $FB
  $AFDF  40                         LOADL_qimm   ; inline operand = 0
  $AFE0  85 F9                      STORE_near             $F9
  $AFE2  40                         LOADL_qimm   ; inline operand = 0
  $AFE3  A2 FF FF                   BYTE_STORE_far         $FFFF
  $AFE6  D6 34 B0                   JUMP_abs               $B034
 >$AFE9  3C                         PUSH_quick   ; inline operand = 12
  $AFEA  87 FB                      PUSH_near              $FB
  $AFEC  E9 58 AA 04                CALL_abs_imm1          $AA58 (officer_serves_prefecture) {bytecode}, $04
  $AFF0  D8 24 B0                   JUMPF_abs              $B024
  $AFF3  87 FB                      PUSH_near              $FB
  $AFF5  E9 14 D0 02                CALL_abs_imm1          $D014 (list_count) {bytecode}, $02
  $AFF9  B3                         PUSHL
  $AFFA  87 FB                      PUSH_near              $FB
  $AFFC  8E 03 A0                   PUSH_imm2              $A003
  $AFFF  8E F0 00                   PUSH_imm2              $00F0
  $B002  62                         PUSH_qimm   ; inline operand = 2
  $B003  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $B007  55                         LOADR_qimm   ; inline operand = 5
  $B008  B5                         MULT
  $B009  B4                         POPR
  $B00A  BC                         SUB
  $B00B  A2 FE FF                   BYTE_STORE_far         $FFFE
  $B00E  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $B011  B3                         PUSHL
  $B012  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $B015  B4                         POPR
  $B016  C8                         UCMPGT
  $B017  D8 24 B0                   JUMPF_abs              $B024
  $B01A  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $B01D  A2 FD FF                   BYTE_STORE_far         $FFFD
  $B020  81 FB                      LOADL_near             $FB
  $B022  85 F9                      STORE_near             $F9
 >$B024  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B027  D0                         INC
  $B028  A2 FF FF                   BYTE_STORE_far         $FFFF
  $B02B  D1                         DEC
  $B02C  81 FB                      LOADL_near             $FB
  $B02E  8F 18                      BYTE_ADD_imm1          +24
  $B030  85 FB                      STORE_near             $FB
  $B032  8F E8                      BYTE_ADD_imm1          -24
 >$B034  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B037  8B 31                      BYTE_LOADR_imm1        +49
  $B039  C6                         UCMPLT
  $B03A  D7 E9 AF                   JUMPT_abs              $AFE9
  $B03D  81 F9                      LOADL_near             $F9
  $B03F  CF                         RETURN

; ============================================================
; sub $B040   (frame_off=-18, body @ $B045)
; ============================================================
  $B045  A5 0A 7A                   BYTE_LOADL_abs         $7A0A (battle_active)
  $B048  51                         LOADR_qimm   ; inline operand = 1
  $B049  C0                         CMPEQ
  $B04A  D8 6D B0                   JUMPF_abs              $B06D
  $B04D  0C                         LOADL_quick   ; inline operand = 12
  $B04E  74                         ADD_qimm   ; inline operand = 4
  $B04F  D3                         BYTE_DEREF
  $B050  8C FF 00                   LOADR_imm2             $00FF
  $B053  C1                         CMPNE
  $B054  D8 5B B0                   JUMPF_abs              $B05B
  $B057  0C                         LOADL_quick   ; inline operand = 12
  $B058  D6 70 B0                   JUMP_abs               $B070
 >$B05B  A5 DC 77                   BYTE_LOADL_abs         $77DC (battle_winner)
  $B05E  D7 67 B0                   JUMPT_abs              $B067
  $B061  AC 74 B2                   CALL_abs               $B274 (battle_attacker_prefecture) {bytecode}
  $B064  D6 79 B0                   JUMP_abs               $B079
 >$B067  AC 61 B2                   CALL_abs               $B261 (battle_defender_prefecture) {bytecode}
  $B06A  D6 79 B0                   JUMP_abs               $B079
 >$B06D  A4 0E 7A                   LOADL_abs              $7A0E (captured_officer)
 >$B070  74                         ADD_qimm   ; inline operand = 4
  $B071  D3                         BYTE_DEREF
  $B072  8B 18                      BYTE_LOADR_imm1        +24
  $B074  B5                         MULT
  $B075  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $B078  BB                         ADD
 >$B079  29                         STORE_quick   ; inline operand = 9
  $B07A  39                         PUSH_quick   ; inline operand = 9
  $B07B  E9 CE A9 02                CALL_abs_imm1          $A9CE (prefecture_under35) {bytecode}, $02
  $B07F  D8 84 B0                   JUMPF_abs              $B084
  $B082  09                         LOADL_quick   ; inline operand = 9
  $B083  CF                         RETURN
 >$B084  40                         LOADL_qimm   ; inline operand = 0
  $B085  27                         STORE_quick   ; inline operand = 7
  $B086  40                         LOADL_qimm   ; inline operand = 0
  $B087  A2 FD FF                   BYTE_STORE_far         $FFFD
  $B08A  DE EE FF                   LEAL_far               $FFEE
  $B08D  B3                         PUSHL
  $B08E  39                         PUSH_quick   ; inline operand = 9
  $B08F  8E 4F A0                   PUSH_imm2              $A04F
  $B092  8E F0 00                   PUSH_imm2              $00F0
  $B095  62                         PUSH_qimm   ; inline operand = 2
  $B096  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
  $B09A  DE EE FF                   LEAL_far               $FFEE
  $B09D  D6 D9 B0                   JUMP_abs               $B0D9
 >$B0A0  0B                         LOADL_quick   ; inline operand = 11
  $B0A1  D3                         BYTE_DEREF
  $B0A2  8B 18                      BYTE_LOADR_imm1        +24
  $B0A4  B5                         MULT
  $B0A5  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $B0A8  BB                         ADD
  $B0A9  28                         STORE_quick   ; inline operand = 8
  $B0AA  38                         PUSH_quick   ; inline operand = 8
  $B0AB  E9 B0 D0 02                CALL_abs_imm1          $D0B0 (count_list_next2) {bytecode}, $02
  $B0AF  B3                         PUSHL
  $B0B0  38                         PUSH_quick   ; inline operand = 8
  $B0B1  8E 03 A0                   PUSH_imm2              $A003
  $B0B4  8E F0 00                   PUSH_imm2              $00F0
  $B0B7  62                         PUSH_qimm   ; inline operand = 2
  $B0B8  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $B0BC  55                         LOADR_qimm   ; inline operand = 5
  $B0BD  B5                         MULT
  $B0BE  B4                         POPR
  $B0BF  BC                         SUB
  $B0C0  A2 FC FF                   BYTE_STORE_far         $FFFC
  $B0C3  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $B0C6  B3                         PUSHL
  $B0C7  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $B0CA  B4                         POPR
  $B0CB  C8                         UCMPGT
  $B0CC  D8 D7 B0                   JUMPF_abs              $B0D7
  $B0CF  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $B0D2  A2 FD FF                   BYTE_STORE_far         $FFFD
  $B0D5  08                         LOADL_quick   ; inline operand = 8
  $B0D6  27                         STORE_quick   ; inline operand = 7
 >$B0D7  0B                         LOADL_quick   ; inline operand = 11
  $B0D8  D0                         INC
 >$B0D9  2B                         STORE_quick   ; inline operand = 11
  $B0DA  0B                         LOADL_quick   ; inline operand = 11
  $B0DB  D3                         BYTE_DEREF
  $B0DC  8C FF 00                   LOADR_imm2             $00FF
  $B0DF  C1                         CMPNE
  $B0E0  D7 A0 B0                   JUMPT_abs              $B0A0
  $B0E3  07                         LOADL_quick   ; inline operand = 7
  $B0E4  D8 E9 B0                   JUMPF_abs              $B0E9
  $B0E7  07                         LOADL_quick   ; inline operand = 7
  $B0E8  CF                         RETURN
 >$B0E9  8D 31                      BYTE_PUSH_imm1         +49
  $B0EB  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $B0EF  8B 18                      BYTE_LOADR_imm1        +24
  $B0F1  B5                         MULT
  $B0F2  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $B0F5  BB                         ADD
  $B0F6  27                         STORE_quick   ; inline operand = 7
  $B0F7  37                         PUSH_quick   ; inline operand = 7
  $B0F8  E9 CE A9 02                CALL_abs_imm1          $A9CE (prefecture_under35) {bytecode}, $02
  $B0FC  D8 E9 B0                   JUMPF_abs              $B0E9
  $B0FF  07                         LOADL_quick   ; inline operand = 7
  $B100  CF                         RETURN

; ============================================================
; sub $B101   (frame_off=-20, body @ $B106)
; ============================================================
  $B106  40                         LOADL_qimm   ; inline operand = 0
  $B107  29                         STORE_quick   ; inline operand = 9
  $B108  0D                         LOADL_quick   ; inline operand = 13
  $B109  73                         ADD_qimm   ; inline operand = 3
  $B10A  D3                         BYTE_DEREF
  $B10B  8B 12                      BYTE_LOADR_imm1        +18
  $B10D  B5                         MULT
  $B10E  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $B111  BB                         ADD
  $B112  28                         STORE_quick   ; inline operand = 8
  $B113  40                         LOADL_qimm   ; inline operand = 0
  $B114  26                         STORE_quick   ; inline operand = 6
  $B115  DE EC FF                   LEAL_far               $FFEC
  $B118  B3                         PUSHL
  $B119  3C                         PUSH_quick   ; inline operand = 12
  $B11A  8E 4F A0                   PUSH_imm2              $A04F
  $B11D  8E F0 00                   PUSH_imm2              $00F0
  $B120  62                         PUSH_qimm   ; inline operand = 2
  $B121  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
  $B125  DE EC FF                   LEAL_far               $FFEC
  $B128  D6 50 B1                   JUMP_abs               $B150
 >$B12B  0B                         LOADL_quick   ; inline operand = 11
  $B12C  D3                         BYTE_DEREF
  $B12D  8B 18                      BYTE_LOADR_imm1        +24
  $B12F  B5                         MULT
  $B130  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $B133  BB                         ADD
  $B134  27                         STORE_quick   ; inline operand = 7
  $B135  37                         PUSH_quick   ; inline operand = 7
  $B136  E9 35 D0 02                CALL_abs_imm1          $D035 (list_sum_field16) {bytecode}, $02
  $B13A  2A                         STORE_quick   ; inline operand = 10
  $B13B  0A                         LOADL_quick   ; inline operand = 10
  $B13C  19                         LOADR_quick   ; inline operand = 9
  $B13D  C8                         UCMPGT
  $B13E  D8 4E B1                   JUMPF_abs              $B14E
  $B141  38                         PUSH_quick   ; inline operand = 8
  $B142  37                         PUSH_quick   ; inline operand = 7
  $B143  E9 58 AA 04                CALL_abs_imm1          $AA58 (officer_serves_prefecture) {bytecode}, $04
  $B147  D8 4E B1                   JUMPF_abs              $B14E
  $B14A  0A                         LOADL_quick   ; inline operand = 10
  $B14B  29                         STORE_quick   ; inline operand = 9
  $B14C  07                         LOADL_quick   ; inline operand = 7
  $B14D  26                         STORE_quick   ; inline operand = 6
 >$B14E  0B                         LOADL_quick   ; inline operand = 11
  $B14F  D0                         INC
 >$B150  2B                         STORE_quick   ; inline operand = 11
  $B151  0B                         LOADL_quick   ; inline operand = 11
  $B152  D3                         BYTE_DEREF
  $B153  8C FF 00                   LOADR_imm2             $00FF
  $B156  C1                         CMPNE
  $B157  D7 2B B1                   JUMPT_abs              $B12B
  $B15A  06                         LOADL_quick   ; inline operand = 6
  $B15B  CF                         RETURN

; ============================================================
; sub $B15C   (frame_off=-20, body @ $B161)
; ============================================================
  $B161  40                         LOADL_qimm   ; inline operand = 0
  $B162  29                         STORE_quick   ; inline operand = 9
  $B163  0D                         LOADL_quick   ; inline operand = 13
  $B164  73                         ADD_qimm   ; inline operand = 3
  $B165  D3                         BYTE_DEREF
  $B166  8B 12                      BYTE_LOADR_imm1        +18
  $B168  B5                         MULT
  $B169  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $B16C  BB                         ADD
  $B16D  28                         STORE_quick   ; inline operand = 8
  $B16E  40                         LOADL_qimm   ; inline operand = 0
  $B16F  26                         STORE_quick   ; inline operand = 6
  $B170  DE EC FF                   LEAL_far               $FFEC
  $B173  B3                         PUSHL
  $B174  3C                         PUSH_quick   ; inline operand = 12
  $B175  8E 4F A0                   PUSH_imm2              $A04F
  $B178  8E F0 00                   PUSH_imm2              $00F0
  $B17B  62                         PUSH_qimm   ; inline operand = 2
  $B17C  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
  $B180  DE EC FF                   LEAL_far               $FFEC
  $B183  D6 B3 B1                   JUMP_abs               $B1B3
 >$B186  0B                         LOADL_quick   ; inline operand = 11
  $B187  D3                         BYTE_DEREF
  $B188  8B 18                      BYTE_LOADR_imm1        +24
  $B18A  B5                         MULT
  $B18B  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $B18E  BB                         ADD
  $B18F  27                         STORE_quick   ; inline operand = 7
  $B190  37                         PUSH_quick   ; inline operand = 7
  $B191  E9 35 D0 02                CALL_abs_imm1          $D035 (list_sum_field16) {bytecode}, $02
  $B195  2A                         STORE_quick   ; inline operand = 10
  $B196  0A                         LOADL_quick   ; inline operand = 10
  $B197  19                         LOADR_quick   ; inline operand = 9
  $B198  C9                         UCMPGE
  $B199  D8 B1 B1                   JUMPF_abs              $B1B1
  $B19C  38                         PUSH_quick   ; inline operand = 8
  $B19D  37                         PUSH_quick   ; inline operand = 7
  $B19E  E9 58 AA 04                CALL_abs_imm1          $AA58 (officer_serves_prefecture) {bytecode}, $04
  $B1A2  D8 B1 B1                   JUMPF_abs              $B1B1
  $B1A5  37                         PUSH_quick   ; inline operand = 7
  $B1A6  E9 A6 A9 02                CALL_abs_imm1          $A9A6 (prefecture_has_room) {bytecode}, $02
  $B1AA  D8 B1 B1                   JUMPF_abs              $B1B1
  $B1AD  0A                         LOADL_quick   ; inline operand = 10
  $B1AE  29                         STORE_quick   ; inline operand = 9
  $B1AF  07                         LOADL_quick   ; inline operand = 7
  $B1B0  26                         STORE_quick   ; inline operand = 6
 >$B1B1  0B                         LOADL_quick   ; inline operand = 11
  $B1B2  D0                         INC
 >$B1B3  2B                         STORE_quick   ; inline operand = 11
  $B1B4  0B                         LOADL_quick   ; inline operand = 11
  $B1B5  D3                         BYTE_DEREF
  $B1B6  8C FF 00                   LOADR_imm2             $00FF
  $B1B9  C1                         CMPNE
  $B1BA  D7 86 B1                   JUMPT_abs              $B186
  $B1BD  06                         LOADL_quick   ; inline operand = 6
  $B1BE  CF                         RETURN

; ============================================================
; sub $B1BF   (frame_off=-16, body @ $B1C4)
; ============================================================
  $B1C4  40                         LOADL_qimm   ; inline operand = 0
  $B1C5  28                         STORE_quick   ; inline operand = 8
  $B1C6  40                         LOADL_qimm   ; inline operand = 0
  $B1C7  A2 FD FF                   BYTE_STORE_far         $FFFD
  $B1CA  DE F0 FF                   LEAL_far               $FFF0
  $B1CD  B3                         PUSHL
  $B1CE  3C                         PUSH_quick   ; inline operand = 12
  $B1CF  8E 4F A0                   PUSH_imm2              $A04F
  $B1D2  8E F0 00                   PUSH_imm2              $00F0
  $B1D5  62                         PUSH_qimm   ; inline operand = 2
  $B1D6  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
  $B1DA  DE F0 FF                   LEAL_far               $FFF0
  $B1DD  D6 22 B2                   JUMP_abs               $B222
 >$B1E0  0B                         LOADL_quick   ; inline operand = 11
  $B1E1  D3                         BYTE_DEREF
  $B1E2  8B 18                      BYTE_LOADR_imm1        +24
  $B1E4  B5                         MULT
  $B1E5  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $B1E8  BB                         ADD
  $B1E9  29                         STORE_quick   ; inline operand = 9
  $B1EA  39                         PUSH_quick   ; inline operand = 9
  $B1EB  E9 14 D0 02                CALL_abs_imm1          $D014 (list_count) {bytecode}, $02
  $B1EF  B3                         PUSHL
  $B1F0  39                         PUSH_quick   ; inline operand = 9
  $B1F1  8E 03 A0                   PUSH_imm2              $A003
  $B1F4  8E F0 00                   PUSH_imm2              $00F0
  $B1F7  62                         PUSH_qimm   ; inline operand = 2
  $B1F8  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $B1FC  55                         LOADR_qimm   ; inline operand = 5
  $B1FD  B5                         MULT
  $B1FE  B4                         POPR
  $B1FF  BC                         SUB
  $B200  A2 FC FF                   BYTE_STORE_far         $FFFC
  $B203  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $B206  B3                         PUSHL
  $B207  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $B20A  B4                         POPR
  $B20B  C8                         UCMPGT
  $B20C  D8 20 B2                   JUMPF_abs              $B220
  $B20F  3D                         PUSH_quick   ; inline operand = 13
  $B210  39                         PUSH_quick   ; inline operand = 9
  $B211  E9 58 AA 04                CALL_abs_imm1          $AA58 (officer_serves_prefecture) {bytecode}, $04
  $B215  D8 20 B2                   JUMPF_abs              $B220
  $B218  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $B21B  A2 FD FF                   BYTE_STORE_far         $FFFD
  $B21E  09                         LOADL_quick   ; inline operand = 9
  $B21F  28                         STORE_quick   ; inline operand = 8
 >$B220  0B                         LOADL_quick   ; inline operand = 11
  $B221  D0                         INC
 >$B222  2B                         STORE_quick   ; inline operand = 11
  $B223  0B                         LOADL_quick   ; inline operand = 11
  $B224  D3                         BYTE_DEREF
  $B225  8C FF 00                   LOADR_imm2             $00FF
  $B228  C1                         CMPNE
  $B229  D7 E0 B1                   JUMPT_abs              $B1E0
  $B22C  08                         LOADL_quick   ; inline operand = 8
  $B22D  CF                         RETURN

; ============================================================
; sub $B22E   (frame_off=+0, body @ $B233)
; ============================================================
  $B233  A5 DC 77                   BYTE_LOADL_abs         $77DC (battle_winner)
  $B236  B3                         PUSHL
  $B237  E9 4F DD 02                CALL_abs_imm1          $DD4F (list77df_elem) {bytecode}, $02
  $B23B  73                         ADD_qimm   ; inline operand = 3
  $B23C  B0                         DEREF
  $B23D  73                         ADD_qimm   ; inline operand = 3
  $B23E  D3                         BYTE_DEREF
  $B23F  8B 12                      BYTE_LOADR_imm1        +18
  $B241  B5                         MULT
  $B242  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $B245  BB                         ADD
  $B246  CF                         RETURN

; ============================================================
; sub $B247   (frame_off=+0, body @ $B24C)
; ============================================================
  $B24C  60                         PUSH_qimm   ; inline operand = 0
  $B24D  E9 4F DD 02                CALL_abs_imm1          $DD4F (list77df_elem) {bytecode}, $02
  $B251  73                         ADD_qimm   ; inline operand = 3
  $B252  B0                         DEREF
  $B253  CF                         RETURN

; ============================================================
; sub $B254   (frame_off=+0, body @ $B259)
; ============================================================
  $B259  61                         PUSH_qimm   ; inline operand = 1
  $B25A  E9 4F DD 02                CALL_abs_imm1          $DD4F (list77df_elem) {bytecode}, $02
  $B25E  73                         ADD_qimm   ; inline operand = 3
  $B25F  B0                         DEREF
  $B260  CF                         RETURN

; ============================================================
; sub $B261   (frame_off=+0, body @ $B266)
; ============================================================
  $B266  60                         PUSH_qimm   ; inline operand = 0
  $B267  E9 4F DD 02                CALL_abs_imm1          $DD4F (list77df_elem) {bytecode}, $02
  $B26B  D3                         BYTE_DEREF
  $B26C  8B 18                      BYTE_LOADR_imm1        +24
  $B26E  B5                         MULT
  $B26F  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $B272  BB                         ADD
  $B273  CF                         RETURN

; ============================================================
; sub $B274   (frame_off=+0, body @ $B279)
; ============================================================
  $B279  61                         PUSH_qimm   ; inline operand = 1
  $B27A  E9 4F DD 02                CALL_abs_imm1          $DD4F (list77df_elem) {bytecode}, $02
  $B27E  D3                         BYTE_DEREF
  $B27F  8B 18                      BYTE_LOADR_imm1        +24
  $B281  B5                         MULT
  $B282  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $B285  BB                         ADD
  $B286  CF                         RETURN

