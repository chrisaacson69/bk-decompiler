VM bytecode disassembly
  ROM:          Bandit Kings of Ancient China (USA).nes
  mode:         bulk dump of bank 7
  opcode spec:  vm-opcodes-v2.toml via nobunaga_vm.OPCODE_INFO (execution-validated lengths)
  labels:       0 CPU addresses named

  bank 7: found 40 bytecode-subroutine stubs

; ============================================================
; sub $A003   (frame_off=-2, body @ $A008)
; ============================================================
  $A008  A5 B4 7A                   BYTE_LOADL_abs         $7AB4 (cur_command)
  $A00B  D7 16 A0                   JUMPT_abs              $A016
  $A00E  AA B2 7A                   PUSH_abs               $7AB2 (cur_prefecture)
  $A011  E9 C8 A4 02                CALL_abs_imm1          $A4C8 (debug_menu) {bytecode}, $02
  $A015  CF                         RETURN
 >$A016  A5 B4 7A                   BYTE_LOADL_abs         $7AB4 (cur_command)
  $A019  51                         LOADR_qimm   ; inline operand = 1
  $A01A  C0                         CMPEQ
  $A01B  D8 22 A0                   JUMPF_abs              $A022
  $A01E  AC CF AF                   CALL_abs               $AFCF (resolve_prefecture_battle) {bytecode}
  $A021  CF                         RETURN
 >$A022  A5 B4 7A                   BYTE_LOADL_abs         $7AB4 (cur_command)
  $A025  52                         LOADR_qimm   ; inline operand = 2
  $A026  C0                         CMPEQ
  $A027  D8 37 A0                   JUMPF_abs              $A037
  $A02A  A4 CA 79                   LOADL_abs              $79CA (map_focus)
  $A02D  2B                         STORE_quick   ; inline operand = 11
  $A02E  AC B9 B3                   CALL_abs               $B3B9 (simulate_auto_battle) {bytecode}
  $A031  0B                         LOADL_quick   ; inline operand = 11
  $A032  A8 CA 79                   STORE_abs              $79CA (map_focus)
  $A035  41                         LOADL_qimm   ; inline operand = 1
  $A036  CF                         RETURN
 >$A037  A5 B4 7A                   BYTE_LOADL_abs         $7AB4 (cur_command)
  $A03A  55                         LOADR_qimm   ; inline operand = 5
  $A03B  C6                         UCMPLT
  $A03C  D8 50 A0                   JUMPF_abs              $A050
  $A03F  AA 08 7A                   PUSH_abs               $7A08 (recruit_flag)
  $A042  A5 B4 7A                   BYTE_LOADL_abs         $7AB4 (cur_command)
  $A045  8F FD                      BYTE_ADD_imm1          -3
  $A047  D2                         LSHIFT1
  $A048  8C F6 B9                   LOADR_imm2             $B9F6
  $A04B  BB                         ADD
  $A04C  B0                         DEREF
  $A04D  EA 02                      CALLPTR_imm1           $02
  $A04F  CF                         RETURN
 >$A050  CF                         RETURN

; ============================================================
; sub $A051   (frame_off=-4, body @ $A056)
; ============================================================
  $A056  0C                         LOADL_quick   ; inline operand = 12
  $A057  76                         ADD_qimm   ; inline operand = 6
  $A058  B3                         PUSHL
  $A059  8A 0F 27                   LOADL_imm2             $270F
  $A05C  B1                         POPSTORE
  $A05D  0C                         LOADL_quick   ; inline operand = 12
  $A05E  78                         ADD_qimm   ; inline operand = 8
  $A05F  B3                         PUSHL
  $A060  8A 0F 27                   LOADL_imm2             $270F
  $A063  B1                         POPSTORE
  $A064  0C                         LOADL_quick   ; inline operand = 12
  $A065  7A                         ADD_qimm   ; inline operand = 10
  $A066  B3                         PUSHL
  $A067  8A E7 03                   LOADL_imm2             $03E7
  $A06A  B1                         POPSTORE
  $A06B  0C                         LOADL_quick   ; inline operand = 12
  $A06C  7C                         ADD_qimm   ; inline operand = 12
  $A06D  B3                         PUSHL
  $A06E  8A E7 03                   LOADL_imm2             $03E7
  $A071  B1                         POPSTORE
  $A072  0C                         LOADL_quick   ; inline operand = 12
  $A073  8F 13                      BYTE_ADD_imm1          +19
  $A075  B3                         PUSHL
  $A076  89 64                      BYTE_LOADL_imm1        +100
  $A078  D4                         BYTE_POPSTORE
  $A079  0C                         LOADL_quick   ; inline operand = 12
  $A07A  8F 14                      BYTE_ADD_imm1          +20
  $A07C  B3                         PUSHL
  $A07D  89 64                      BYTE_LOADL_imm1        +100
  $A07F  D4                         BYTE_POPSTORE
  $A080  0C                         LOADL_quick   ; inline operand = 12
  $A081  7F                         ADD_qimm   ; inline operand = 15
  $A082  2B                         STORE_quick   ; inline operand = 11
  $A083  43                         LOADL_qimm   ; inline operand = 3
  $A084  2A                         STORE_quick   ; inline operand = 10
 >$A085  3B                         PUSH_quick   ; inline operand = 11
  $A086  89 64                      BYTE_LOADL_imm1        +100
  $A088  D4                         BYTE_POPSTORE
  $A089  0B                         LOADL_quick   ; inline operand = 11
  $A08A  D0                         INC
  $A08B  2B                         STORE_quick   ; inline operand = 11
  $A08C  0A                         LOADL_quick   ; inline operand = 10
  $A08D  D1                         DEC
  $A08E  2A                         STORE_quick   ; inline operand = 10
  $A08F  0A                         LOADL_quick   ; inline operand = 10
  $A090  D7 85 A0                   JUMPT_abs              $A085
  $A093  3C                         PUSH_quick   ; inline operand = 12
  $A094  E9 C6 87 02                CALL_abs_imm1          $87C6 {native}, $02
  $A098  CF                         RETURN

; ============================================================
; sub $A099   (frame_off=-96, body @ $A09E)
; ============================================================
  $A09E  40                         LOADL_qimm   ; inline operand = 0
  $A09F  85 A4                      STORE_near             $A4
  $A0A1  8A 3A 73                   LOADL_imm2             $733A (prefecture_array)
  $A0A4  29                         STORE_quick   ; inline operand = 9
  $A0A5  89 31                      BYTE_LOADL_imm1        +49
  $A0A7  85 A8                      STORE_near             $A8
 >$A0A9  39                         PUSH_quick   ; inline operand = 9
  $A0AA  E9 B0 D0 02                CALL_abs_imm1          $D0B0 (count_list_next2) {bytecode}, $02
  $A0AE  85 AC                      STORE_near             $AC
  $A0B0  81 AC                      LOADL_near             $AC
  $A0B2  8B 23                      BYTE_LOADR_imm1        +35
  $A0B4  C8                         UCMPGT
  $A0B5  D8 D1 A0                   JUMPF_abs              $A0D1
  $A0B8  AC 15 CF                   CALL_abs               $CF15 (msgbox_de5c) {bytecode}
  $A0BB  87 AC                      PUSH_near              $AC
  $A0BD  09                         LOADL_quick   ; inline operand = 9
  $A0BE  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $A0C1  BC                         SUB
  $A0C2  8B 18                      BYTE_LOADR_imm1        +24
  $A0C4  B8                         UDIV
  $A0C5  D0                         INC
  $A0C6  B3                         PUSHL
  $A0C7  8E FA B9                   PUSH_imm2              $B9FA
  $A0CA  E9 35 CF 06                CALL_abs_imm1          $CF35 (draw_titled_de64) {bytecode}, $06
 >$A0CE  D6 CE A0                   JUMP_abs               $A0CE
 >$A0D1  39                         PUSH_quick   ; inline operand = 9
  $A0D2  E9 14 D0 02                CALL_abs_imm1          $D014 (list_count) {bytecode}, $02
  $A0D6  85 AC                      STORE_near             $AC
  $A0D8  39                         PUSH_quick   ; inline operand = 9
  $A0D9  8E 03 A0                   PUSH_imm2              $A003 (cmd_dispatch)
  $A0DC  8E F0 00                   PUSH_imm2              $00F0
  $A0DF  62                         PUSH_qimm   ; inline operand = 2
  $A0E0  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $A0E4  55                         LOADR_qimm   ; inline operand = 5
  $A0E5  B5                         MULT
  $A0E6  B3                         PUSHL
  $A0E7  81 AC                      LOADL_near             $AC
  $A0E9  B4                         POPR
  $A0EA  C8                         UCMPGT
  $A0EB  D8 8D A1                   JUMPF_abs              $A18D
  $A0EE  AC 15 CF                   CALL_abs               $CF15 (msgbox_de5c) {bytecode}
  $A0F1  87 AC                      PUSH_near              $AC
  $A0F3  09                         LOADL_quick   ; inline operand = 9
  $A0F4  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $A0F7  BC                         SUB
  $A0F8  8B 18                      BYTE_LOADR_imm1        +24
  $A0FA  B8                         UDIV
  $A0FB  D0                         INC
  $A0FC  B3                         PUSHL
  $A0FD  8E 18 BA                   PUSH_imm2              $BA18
  $A100  E9 35 CF 06                CALL_abs_imm1          $CF35 (draw_titled_de64) {bytecode}, $06
  $A104  8D 20                      BYTE_PUSH_imm1         +32
  $A106  60                         PUSH_qimm   ; inline operand = 0
  $A107  E9 A7 CF 04                CALL_abs_imm1          $CFA7 (at_saved_cursor) {bytecode}, $04
  $A10B  40                         LOADL_qimm   ; inline operand = 0
  $A10C  85 AA                      STORE_near             $AA
  $A10E  8A 05 60                   LOADL_imm2             $6005 (char_array)
  $A111  85 AE                      STORE_near             $AE
  $A113  D6 7E A1                   JUMP_abs               $A17E
 >$A116  09                         LOADL_quick   ; inline operand = 9
  $A117  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $A11A  BC                         SUB
  $A11B  8B 18                      BYTE_LOADR_imm1        +24
  $A11D  B8                         UDIV
  $A11E  B3                         PUSHL
  $A11F  81 AE                      LOADL_near             $AE
  $A121  74                         ADD_qimm   ; inline operand = 4
  $A122  D3                         BYTE_DEREF
  $A123  B4                         POPR
  $A124  C0                         CMPEQ
  $A125  D8 70 A1                   JUMPF_abs              $A170
  $A128  81 AE                      LOADL_near             $AE
  $A12A  8F 11                      BYTE_ADD_imm1          +17
  $A12C  D3                         BYTE_DEREF
  $A12D  8C 80 00                   LOADR_imm2             $0080
  $A130  DA                         AND
  $A131  D8 70 A1                   JUMPF_abs              $A170
  $A134  81 AE                      LOADL_near             $AE
  $A136  8F 11                      BYTE_ADD_imm1          +17
  $A138  D3                         BYTE_DEREF
  $A139  8C A0 00                   LOADR_imm2             $00A0
  $A13C  DA                         AND
  $A13D  8C A0 00                   LOADR_imm2             $00A0
  $A140  C0                         CMPEQ
  $A141  D7 70 A1                   JUMPT_abs              $A170
  $A144  87 AE                      PUSH_near              $AE
  $A146  E9 6D D7 02                CALL_abs_imm1          $D76D (is_recruitable) {bytecode}, $02
  $A14A  D8 5F A1                   JUMPF_abs              $A15F
  $A14D  81 AE                      LOADL_near             $AE
  $A14F  73                         ADD_qimm   ; inline operand = 3
  $A150  D3                         BYTE_DEREF
  $A151  8B 12                      BYTE_LOADR_imm1        +18
  $A153  B5                         MULT
  $A154  8C 16 60                   LOADR_imm2             $6016
  $A157  BB                         ADD
  $A158  D3                         BYTE_DEREF
  $A159  8B 3F                      BYTE_LOADR_imm1        +63
  $A15B  DA                         AND
  $A15C  D7 70 A1                   JUMPT_abs              $A170
 >$A15F  81 AE                      LOADL_near             $AE
  $A161  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $A164  BC                         SUB
  $A165  8B 12                      BYTE_LOADR_imm1        +18
  $A167  B8                         UDIV
  $A168  B3                         PUSHL
  $A169  8E 32 BA                   PUSH_imm2              $BA32
  $A16C  E9 35 CF 04                CALL_abs_imm1          $CF35 (draw_titled_de64) {bytecode}, $04
 >$A170  81 AA                      LOADL_near             $AA
  $A172  D0                         INC
  $A173  85 AA                      STORE_near             $AA
  $A175  D1                         DEC
  $A176  81 AE                      LOADL_near             $AE
  $A178  8F 12                      BYTE_ADD_imm1          +18
  $A17A  85 AE                      STORE_near             $AE
  $A17C  8F EE                      BYTE_ADD_imm1          -18
 >$A17E  81 AA                      LOADL_near             $AA
  $A180  8C FF 00                   LOADR_imm2             $00FF
  $A183  C6                         UCMPLT
  $A184  D7 16 A1                   JUMPT_abs              $A116
  $A187  41                         LOADL_qimm   ; inline operand = 1
  $A188  85 A4                      STORE_near             $A4
  $A18A  AC 9E C1                   CALL_abs               $C19E (read_input) {bytecode}
 >$A18D  09                         LOADL_quick   ; inline operand = 9
  $A18E  8F 18                      BYTE_ADD_imm1          +24
  $A190  29                         STORE_quick   ; inline operand = 9
  $A191  81 A8                      LOADL_near             $A8
  $A193  D1                         DEC
  $A194  85 A8                      STORE_near             $A8
  $A196  81 A8                      LOADL_near             $A8
  $A198  D7 A9 A0                   JUMPT_abs              $A0A9
  $A19B  8A 3A 73                   LOADL_imm2             $733A (prefecture_array)
  $A19E  29                         STORE_quick   ; inline operand = 9
  $A19F  89 31                      BYTE_LOADL_imm1        +49
  $A1A1  85 A8                      STORE_near             $A8
 >$A1A3  09                         LOADL_quick   ; inline operand = 9
  $A1A4  8F 16                      BYTE_ADD_imm1          +22
  $A1A6  B0                         DEREF
  $A1A7  85 AE                      STORE_near             $AE
  $A1A9  81 AE                      LOADL_near             $AE
  $A1AB  D8 E7 A1                   JUMPF_abs              $A1E7
  $A1AE  09                         LOADL_quick   ; inline operand = 9
  $A1AF  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $A1B2  BC                         SUB
  $A1B3  8B 18                      BYTE_LOADR_imm1        +24
  $A1B5  B8                         UDIV
  $A1B6  B3                         PUSHL
  $A1B7  81 AE                      LOADL_near             $AE
  $A1B9  74                         ADD_qimm   ; inline operand = 4
  $A1BA  D3                         BYTE_DEREF
  $A1BB  B4                         POPR
  $A1BC  C1                         CMPNE
  $A1BD  D8 E7 A1                   JUMPF_abs              $A1E7
  $A1C0  AC 15 CF                   CALL_abs               $CF15 (msgbox_de5c) {bytecode}
  $A1C3  09                         LOADL_quick   ; inline operand = 9
  $A1C4  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $A1C7  BC                         SUB
  $A1C8  8B 18                      BYTE_LOADR_imm1        +24
  $A1CA  B8                         UDIV
  $A1CB  D0                         INC
  $A1CC  B3                         PUSHL
  $A1CD  81 AE                      LOADL_near             $AE
  $A1CF  74                         ADD_qimm   ; inline operand = 4
  $A1D0  D3                         BYTE_DEREF
  $A1D1  D0                         INC
  $A1D2  B3                         PUSHL
  $A1D3  87 AE                      PUSH_near              $AE
  $A1D5  E9 B8 D1 02                CALL_abs_imm1          $D1B8 (load_char_record) {bytecode}, $02
  $A1D9  B3                         PUSHL
  $A1DA  8E 36 BA                   PUSH_imm2              $BA36
  $A1DD  E9 35 CF 08                CALL_abs_imm1          $CF35 (draw_titled_de64) {bytecode}, $08
  $A1E1  41                         LOADL_qimm   ; inline operand = 1
  $A1E2  85 A4                      STORE_near             $A4
  $A1E4  AC 9E C1                   CALL_abs               $C19E (read_input) {bytecode}
 >$A1E7  09                         LOADL_quick   ; inline operand = 9
  $A1E8  8F 18                      BYTE_ADD_imm1          +24
  $A1EA  29                         STORE_quick   ; inline operand = 9
  $A1EB  81 A8                      LOADL_near             $A8
  $A1ED  D1                         DEC
  $A1EE  85 A8                      STORE_near             $A8
  $A1F0  81 A8                      LOADL_near             $A8
  $A1F2  D7 A3 A1                   JUMPT_abs              $A1A3
  $A1F5  8A 05 60                   LOADL_imm2             $6005 (char_array)
  $A1F8  85 AE                      STORE_near             $AE
  $A1FA  8A FF 00                   LOADL_imm2             $00FF
  $A1FD  85 A8                      STORE_near             $A8
 >$A1FF  81 AE                      LOADL_near             $AE
  $A201  74                         ADD_qimm   ; inline operand = 4
  $A202  D3                         BYTE_DEREF
  $A203  8B 30                      BYTE_LOADR_imm1        +48
  $A205  C8                         UCMPGT
  $A206  D8 26 A2                   JUMPF_abs              $A226
  $A209  AC 15 CF                   CALL_abs               $CF15 (msgbox_de5c) {bytecode}
  $A20C  81 AE                      LOADL_near             $AE
  $A20E  74                         ADD_qimm   ; inline operand = 4
  $A20F  D3                         BYTE_DEREF
  $A210  D0                         INC
  $A211  B3                         PUSHL
  $A212  87 AE                      PUSH_near              $AE
  $A214  E9 B8 D1 02                CALL_abs_imm1          $D1B8 (load_char_record) {bytecode}, $02
  $A218  B3                         PUSHL
  $A219  8E 4F BA                   PUSH_imm2              $BA4F
  $A21C  E9 35 CF 06                CALL_abs_imm1          $CF35 (draw_titled_de64) {bytecode}, $06
  $A220  41                         LOADL_qimm   ; inline operand = 1
  $A221  85 A4                      STORE_near             $A4
  $A223  AC 9E C1                   CALL_abs               $C19E (read_input) {bytecode}
 >$A226  81 AE                      LOADL_near             $AE
  $A228  8F 12                      BYTE_ADD_imm1          +18
  $A22A  85 AE                      STORE_near             $AE
  $A22C  81 A8                      LOADL_near             $A8
  $A22E  D1                         DEC
  $A22F  85 A8                      STORE_near             $A8
  $A231  81 A8                      LOADL_near             $A8
  $A233  D7 FF A1                   JUMPT_abs              $A1FF
  $A236  40                         LOADL_qimm   ; inline operand = 0
  $A237  2B                         STORE_quick   ; inline operand = 11
 >$A238  0B                         LOADL_quick   ; inline operand = 11
  $A239  8B 18                      BYTE_LOADR_imm1        +24
  $A23B  B5                         MULT
  $A23C  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $A23F  BB                         ADD
  $A240  2A                         STORE_quick   ; inline operand = 10
  $A241  8E FC D2                   PUSH_imm2              $D2FC (deref_word)
  $A244  DE B2 FF                   LEAL_far               $FFB2
  $A247  B3                         PUSHL
  $A248  3A                         PUSH_quick   ; inline operand = 10
  $A249  E9 5B D4 06                CALL_abs_imm1          $D45B (build_officer_list) {bytecode}, $06
  $A24D  DE B2 FF                   LEAL_far               $FFB2
  $A250  D6 87 A2                   JUMP_abs               $A287
 >$A253  81 B0                      LOADL_near             $B0
  $A255  B0                         DEREF
  $A256  85 A0                      STORE_near             $A0
  $A258  81 A0                      LOADL_near             $A0
  $A25A  73                         ADD_qimm   ; inline operand = 3
  $A25B  D3                         BYTE_DEREF
  $A25C  B3                         PUSHL
  $A25D  0A                         LOADL_quick   ; inline operand = 10
  $A25E  8F 16                      BYTE_ADD_imm1          +22
  $A260  B0                         DEREF
  $A261  73                         ADD_qimm   ; inline operand = 3
  $A262  D3                         BYTE_DEREF
  $A263  B4                         POPR
  $A264  C1                         CMPNE
  $A265  D8 84 A2                   JUMPF_abs              $A284
  $A268  AC 15 CF                   CALL_abs               $CF15 (msgbox_de5c) {bytecode}
  $A26B  81 B0                      LOADL_near             $B0
  $A26D  B0                         DEREF
  $A26E  B3                         PUSHL
  $A26F  E9 B8 D1 02                CALL_abs_imm1          $D1B8 (load_char_record) {bytecode}, $02
  $A273  B3                         PUSHL
  $A274  0B                         LOADL_quick   ; inline operand = 11
  $A275  D0                         INC
  $A276  B3                         PUSHL
  $A277  8E 66 BA                   PUSH_imm2              $BA66
  $A27A  E9 35 CF 06                CALL_abs_imm1          $CF35 (draw_titled_de64) {bytecode}, $06
  $A27E  41                         LOADL_qimm   ; inline operand = 1
  $A27F  85 A4                      STORE_near             $A4
  $A281  AC 9E C1                   CALL_abs               $C19E (read_input) {bytecode}
 >$A284  81 B0                      LOADL_near             $B0
  $A286  72                         ADD_qimm   ; inline operand = 2
 >$A287  85 B0                      STORE_near             $B0
  $A289  81 B0                      LOADL_near             $B0
  $A28B  B0                         DEREF
  $A28C  D7 53 A2                   JUMPT_abs              $A253
  $A28F  0B                         LOADL_quick   ; inline operand = 11
  $A290  D0                         INC
  $A291  2B                         STORE_quick   ; inline operand = 11
  $A292  0B                         LOADL_quick   ; inline operand = 11
  $A293  8B 31                      BYTE_LOADR_imm1        +49
  $A295  C6                         UCMPLT
  $A296  D7 38 A2                   JUMPT_abs              $A238
  $A299  8A 05 60                   LOADL_imm2             $6005 (char_array)
  $A29C  85 AE                      STORE_near             $AE
  $A29E  8A FF 00                   LOADL_imm2             $00FF
  $A2A1  85 A8                      STORE_near             $A8
 >$A2A3  81 AE                      LOADL_near             $AE
  $A2A5  8F 11                      BYTE_ADD_imm1          +17
  $A2A7  D3                         BYTE_DEREF
  $A2A8  8B 3F                      BYTE_LOADR_imm1        +63
  $A2AA  DA                         AND
  $A2AB  8B 20                      BYTE_LOADR_imm1        +32
  $A2AD  C0                         CMPEQ
  $A2AE  D8 D4 A2                   JUMPF_abs              $A2D4
  $A2B1  81 AE                      LOADL_near             $AE
  $A2B3  8F 11                      BYTE_ADD_imm1          +17
  $A2B5  D3                         BYTE_DEREF
  $A2B6  8C 80 00                   LOADR_imm2             $0080
  $A2B9  DA                         AND
  $A2BA  D8 D4 A2                   JUMPF_abs              $A2D4
  $A2BD  AC 15 CF                   CALL_abs               $CF15 (msgbox_de5c) {bytecode}
  $A2C0  87 AE                      PUSH_near              $AE
  $A2C2  E9 B8 D1 02                CALL_abs_imm1          $D1B8 (load_char_record) {bytecode}, $02
  $A2C6  B3                         PUSHL
  $A2C7  8E 7D BA                   PUSH_imm2              $BA7D
  $A2CA  E9 35 CF 04                CALL_abs_imm1          $CF35 (draw_titled_de64) {bytecode}, $04
  $A2CE  41                         LOADL_qimm   ; inline operand = 1
  $A2CF  85 A4                      STORE_near             $A4
  $A2D1  AC 9E C1                   CALL_abs               $C19E (read_input) {bytecode}
 >$A2D4  81 AE                      LOADL_near             $AE
  $A2D6  8F 12                      BYTE_ADD_imm1          +18
  $A2D8  85 AE                      STORE_near             $AE
  $A2DA  81 A8                      LOADL_near             $A8
  $A2DC  D1                         DEC
  $A2DD  85 A8                      STORE_near             $A8
  $A2DF  81 A8                      LOADL_near             $A8
  $A2E1  D7 A3 A2                   JUMPT_abs              $A2A3
  $A2E4  40                         LOADL_qimm   ; inline operand = 0
  $A2E5  85 A8                      STORE_near             $A8
 >$A2E7  81 A8                      LOADL_near             $A8
  $A2E9  8C 38 72                   LOADR_imm2             $7238
  $A2EC  BB                         ADD
  $A2ED  D3                         BYTE_DEREF
  $A2EE  8C FF 00                   LOADR_imm2             $00FF
  $A2F1  C0                         CMPEQ
  $A2F2  D7 30 A3                   JUMPT_abs              $A330
  $A2F5  81 A8                      LOADL_near             $A8
  $A2F7  8C 38 72                   LOADR_imm2             $7238
  $A2FA  BB                         ADD
  $A2FB  D3                         BYTE_DEREF
  $A2FC  8B 12                      BYTE_LOADR_imm1        +18
  $A2FE  B5                         MULT
  $A2FF  8C 16 60                   LOADR_imm2             $6016
  $A302  BB                         ADD
  $A303  D3                         BYTE_DEREF
  $A304  8B 3F                      BYTE_LOADR_imm1        +63
  $A306  DA                         AND
  $A307  53                         LOADR_qimm   ; inline operand = 3
  $A308  C0                         CMPEQ
  $A309  D7 30 A3                   JUMPT_abs              $A330
  $A30C  AC 15 CF                   CALL_abs               $CF15 (msgbox_de5c) {bytecode}
  $A30F  81 A8                      LOADL_near             $A8
  $A311  8C 38 72                   LOADR_imm2             $7238
  $A314  BB                         ADD
  $A315  D3                         BYTE_DEREF
  $A316  8B 12                      BYTE_LOADR_imm1        +18
  $A318  B5                         MULT
  $A319  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $A31C  BB                         ADD
  $A31D  B3                         PUSHL
  $A31E  E9 B8 D1 02                CALL_abs_imm1          $D1B8 (load_char_record) {bytecode}, $02
  $A322  B3                         PUSHL
  $A323  8E 91 BA                   PUSH_imm2              $BA91
  $A326  E9 35 CF 04                CALL_abs_imm1          $CF35 (draw_titled_de64) {bytecode}, $04
  $A32A  41                         LOADL_qimm   ; inline operand = 1
  $A32B  85 A4                      STORE_near             $A4
  $A32D  AC 9E C1                   CALL_abs               $C19E (read_input) {bytecode}
 >$A330  81 A8                      LOADL_near             $A8
  $A332  D0                         INC
  $A333  85 A8                      STORE_near             $A8
  $A335  81 A8                      LOADL_near             $A8
  $A337  5B                         LOADR_qimm   ; inline operand = 11
  $A338  C6                         UCMPLT
  $A339  D7 E7 A2                   JUMPT_abs              $A2E7
  $A33C  40                         LOADL_qimm   ; inline operand = 0
  $A33D  85 A8                      STORE_near             $A8
 >$A33F  81 A8                      LOADL_near             $A8
  $A341  8C 38 72                   LOADR_imm2             $7238
  $A344  BB                         ADD
  $A345  D3                         BYTE_DEREF
  $A346  8C FF 00                   LOADR_imm2             $00FF
  $A349  C0                         CMPEQ
  $A34A  D8 69 A3                   JUMPF_abs              $A369
  $A34D  81 A8                      LOADL_near             $A8
  $A34F  8C 6F 72                   LOADR_imm2             $726F
  $A352  BB                         ADD
  $A353  D3                         BYTE_DEREF
  $A354  D8 69 A3                   JUMPF_abs              $A369
  $A357  AC 15 CF                   CALL_abs               $CF15 (msgbox_de5c) {bytecode}
  $A35A  87 A8                      PUSH_near              $A8
  $A35C  8E AD BA                   PUSH_imm2              $BAAD
  $A35F  E9 35 CF 04                CALL_abs_imm1          $CF35 (draw_titled_de64) {bytecode}, $04
  $A363  41                         LOADL_qimm   ; inline operand = 1
  $A364  85 A4                      STORE_near             $A4
  $A366  AC 9E C1                   CALL_abs               $C19E (read_input) {bytecode}
 >$A369  81 A8                      LOADL_near             $A8
  $A36B  D0                         INC
  $A36C  85 A8                      STORE_near             $A8
  $A36E  81 A8                      LOADL_near             $A8
  $A370  5B                         LOADR_qimm   ; inline operand = 11
  $A371  C6                         UCMPLT
  $A372  D7 3F A3                   JUMPT_abs              $A33F
  $A375  40                         LOADL_qimm   ; inline operand = 0
  $A376  85 A8                      STORE_near             $A8
 >$A378  81 A8                      LOADL_near             $A8
  $A37A  8C 6F 72                   LOADR_imm2             $726F
  $A37D  BB                         ADD
  $A37E  D3                         BYTE_DEREF
  $A37F  8B 64                      BYTE_LOADR_imm1        +100
  $A381  C8                         UCMPGT
  $A382  D8 97 A3                   JUMPF_abs              $A397
  $A385  AC 15 CF                   CALL_abs               $CF15 (msgbox_de5c) {bytecode}
  $A388  87 A8                      PUSH_near              $A8
  $A38A  8E C7 BA                   PUSH_imm2              $BAC7
  $A38D  E9 35 CF 04                CALL_abs_imm1          $CF35 (draw_titled_de64) {bytecode}, $04
  $A391  41                         LOADL_qimm   ; inline operand = 1
  $A392  85 A4                      STORE_near             $A4
  $A394  AC 9E C1                   CALL_abs               $C19E (read_input) {bytecode}
 >$A397  81 A8                      LOADL_near             $A8
  $A399  D0                         INC
  $A39A  85 A8                      STORE_near             $A8
  $A39C  81 A8                      LOADL_near             $A8
  $A39E  5B                         LOADR_qimm   ; inline operand = 11
  $A39F  C6                         UCMPLT
  $A3A0  D7 78 A3                   JUMPT_abs              $A378
  $A3A3  40                         LOADL_qimm   ; inline operand = 0
  $A3A4  85 A2                      STORE_near             $A2
  $A3A6  8A 05 60                   LOADL_imm2             $6005 (char_array)
  $A3A9  85 AE                      STORE_near             $AE
  $A3AB  8A FF 00                   LOADL_imm2             $00FF
  $A3AE  85 A8                      STORE_near             $A8
 >$A3B0  81 AE                      LOADL_near             $AE
  $A3B2  8F 11                      BYTE_ADD_imm1          +17
  $A3B4  D3                         BYTE_DEREF
  $A3B5  8B 3F                      BYTE_LOADR_imm1        +63
  $A3B7  DA                         AND
  $A3B8  53                         LOADR_qimm   ; inline operand = 3
  $A3B9  C0                         CMPEQ
  $A3BA  D8 01 A4                   JUMPF_abs              $A401
  $A3BD  40                         LOADL_qimm   ; inline operand = 0
  $A3BE  85 A6                      STORE_near             $A6
 >$A3C0  81 AE                      LOADL_near             $AE
  $A3C2  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $A3C5  BC                         SUB
  $A3C6  8B 12                      BYTE_LOADR_imm1        +18
  $A3C8  B8                         UDIV
  $A3C9  B3                         PUSHL
  $A3CA  81 A6                      LOADL_near             $A6
  $A3CC  8C 38 72                   LOADR_imm2             $7238
  $A3CF  BB                         ADD
  $A3D0  D3                         BYTE_DEREF
  $A3D1  B4                         POPR
  $A3D2  C0                         CMPEQ
  $A3D3  D8 D9 A3                   JUMPF_abs              $A3D9
  $A3D6  41                         LOADL_qimm   ; inline operand = 1
  $A3D7  85 A2                      STORE_near             $A2
 >$A3D9  81 A6                      LOADL_near             $A6
  $A3DB  D0                         INC
  $A3DC  85 A6                      STORE_near             $A6
  $A3DE  81 A6                      LOADL_near             $A6
  $A3E0  5B                         LOADR_qimm   ; inline operand = 11
  $A3E1  C6                         UCMPLT
  $A3E2  D7 C0 A3                   JUMPT_abs              $A3C0
  $A3E5  81 A2                      LOADL_near             $A2
  $A3E7  D7 01 A4                   JUMPT_abs              $A401
  $A3EA  AC 15 CF                   CALL_abs               $CF15 (msgbox_de5c) {bytecode}
  $A3ED  87 AE                      PUSH_near              $AE
  $A3EF  E9 B8 D1 02                CALL_abs_imm1          $D1B8 (load_char_record) {bytecode}, $02
  $A3F3  B3                         PUSHL
  $A3F4  8E E5 BA                   PUSH_imm2              $BAE5
  $A3F7  E9 35 CF 04                CALL_abs_imm1          $CF35 (draw_titled_de64) {bytecode}, $04
  $A3FB  41                         LOADL_qimm   ; inline operand = 1
  $A3FC  85 A4                      STORE_near             $A4
  $A3FE  AC 9E C1                   CALL_abs               $C19E (read_input) {bytecode}
 >$A401  81 AE                      LOADL_near             $AE
  $A403  8F 12                      BYTE_ADD_imm1          +18
  $A405  85 AE                      STORE_near             $AE
  $A407  81 A8                      LOADL_near             $A8
  $A409  D1                         DEC
  $A40A  85 A8                      STORE_near             $A8
  $A40C  81 A8                      LOADL_near             $A8
  $A40E  D7 B0 A3                   JUMPT_abs              $A3B0
  $A411  81 A4                      LOADL_near             $A4
  $A413  51                         LOADR_qimm   ; inline operand = 1
  $A414  C0                         CMPEQ
  $A415  D8 25 A4                   JUMPF_abs              $A425
  $A418  8E F9 BA                   PUSH_imm2              $BAF9 (msg_entmc_dqqnqrii)
  $A41B  E9 35 CF 02                CALL_abs_imm1          $CF35 (draw_titled_de64) {bytecode}, $02
 >$A41F  D6 1F A4                   JUMP_abs               $A41F
  $A422  D6 2C A4                   JUMP_abs               $A42C
 >$A425  8E 18 BB                   PUSH_imm2              $BB18
  $A428  E9 35 CF 02                CALL_abs_imm1          $CF35 (draw_titled_de64) {bytecode}, $02
 >$A42C  CF                         RETURN

; ============================================================
; sub $A42D   (frame_off=-6, body @ $A432)
; ============================================================
  $A432  AC B9 CF                   CALL_abs               $CFB9 (clear_status_line) {bytecode}
  $A435  42                         LOADL_qimm   ; inline operand = 2
  $A436  2A                         STORE_quick   ; inline operand = 10
  $A437  89 10                      BYTE_LOADL_imm1        +16
  $A439  29                         STORE_quick   ; inline operand = 9
  $A43A  40                         LOADL_qimm   ; inline operand = 0
  $A43B  2B                         STORE_quick   ; inline operand = 11
 >$A43C  39                         PUSH_quick   ; inline operand = 9
  $A43D  3A                         PUSH_quick   ; inline operand = 10
  $A43E  E9 FB C6 04                CALL_abs_imm1          $C6FB (set_cursor_clamped) {bytecode}, $04
  $A442  0B                         LOADL_quick   ; inline operand = 11
  $A443  8C 38 72                   LOADR_imm2             $7238
  $A446  BB                         ADD
  $A447  D3                         BYTE_DEREF
  $A448  8C FF 00                   LOADR_imm2             $00FF
  $A44B  C1                         CMPNE
  $A44C  D8 76 A4                   JUMPF_abs              $A476
  $A44F  0B                         LOADL_quick   ; inline operand = 11
  $A450  8C 6F 72                   LOADR_imm2             $726F
  $A453  BB                         ADD
  $A454  D3                         BYTE_DEREF
  $A455  B3                         PUSHL
  $A456  0B                         LOADL_quick   ; inline operand = 11
  $A457  8C 38 72                   LOADR_imm2             $7238
  $A45A  BB                         ADD
  $A45B  D3                         BYTE_DEREF
  $A45C  8B 12                      BYTE_LOADR_imm1        +18
  $A45E  B5                         MULT
  $A45F  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $A462  BB                         ADD
  $A463  B3                         PUSHL
  $A464  E9 B8 D1 02                CALL_abs_imm1          $D1B8 (load_char_record) {bytecode}, $02
  $A468  B3                         PUSHL
  $A469  0B                         LOADL_quick   ; inline operand = 11
  $A46A  D0                         INC
  $A46B  B3                         PUSHL
  $A46C  8E 2D BB                   PUSH_imm2              $BB2D
  $A46F  E9 82 CB 08                CALL_abs_imm1          $CB82 (draw_format_2x) {bytecode}, $08
  $A473  D6 80 A4                   JUMP_abs               $A480
 >$A476  0B                         LOADL_quick   ; inline operand = 11
  $A477  D0                         INC
  $A478  B3                         PUSHL
  $A479  8E 39 BB                   PUSH_imm2              $BB39
  $A47C  E9 82 CB 04                CALL_abs_imm1          $CB82 (draw_format_2x) {bytecode}, $04
 >$A480  89 10                      BYTE_LOADL_imm1        +16
  $A482  CD                         SWAP
  $A483  09                         LOADL_quick   ; inline operand = 9
  $A484  BB                         ADD
  $A485  29                         STORE_quick   ; inline operand = 9
  $A486  09                         LOADL_quick   ; inline operand = 9
  $A487  8B 70                      BYTE_LOADR_imm1        +112
  $A489  C8                         UCMPGT
  $A48A  D8 93 A4                   JUMPF_abs              $A493
  $A48D  89 14                      BYTE_LOADL_imm1        +20
  $A48F  2A                         STORE_quick   ; inline operand = 10
  $A490  89 10                      BYTE_LOADL_imm1        +16
  $A492  29                         STORE_quick   ; inline operand = 9
 >$A493  0B                         LOADL_quick   ; inline operand = 11
  $A494  D0                         INC
  $A495  2B                         STORE_quick   ; inline operand = 11
  $A496  0B                         LOADL_quick   ; inline operand = 11
  $A497  5B                         LOADR_qimm   ; inline operand = 11
  $A498  C6                         UCMPLT
  $A499  D7 3C A4                   JUMPT_abs              $A43C
  $A49C  CF                         RETURN

; ============================================================
; sub $A49D   (frame_off=-2, body @ $A4A2)
; ============================================================
  $A4A2  40                         LOADL_qimm   ; inline operand = 0
  $A4A3  2B                         STORE_quick   ; inline operand = 11
 >$A4A4  0B                         LOADL_quick   ; inline operand = 11
  $A4A5  8C 31 72                   LOADR_imm2             $7231 (player_slots)
  $A4A8  BB                         ADD
  $A4A9  B3                         PUSHL
  $A4AA  8A FF 00                   LOADL_imm2             $00FF
  $A4AD  D4                         BYTE_POPSTORE
  $A4AE  0B                         LOADL_quick   ; inline operand = 11
  $A4AF  D0                         INC
  $A4B0  2B                         STORE_quick   ; inline operand = 11
  $A4B1  0B                         LOADL_quick   ; inline operand = 11
  $A4B2  57                         LOADR_qimm   ; inline operand = 7
  $A4B3  C6                         UCMPLT
  $A4B4  D7 A4 A4                   JUMPT_abs              $A4A4
  $A4B7  CF                         RETURN

; ============================================================
; sub $A4B8   (frame_off=+0, body @ $A4BD)
; ============================================================
  $A4BD  8A 66 04                   LOADL_imm2             $0466
  $A4C0  A8 F4 71                   STORE_abs              $71F4 (turn_counter)
  $A4C3  4B                         LOADL_qimm   ; inline operand = 11
  $A4C4  A9 F6 71                   BYTE_STORE_abs         $71F6 (scenario)
  $A4C7  CF                         RETURN

; ============================================================
; sub $A4C8   (frame_off=-10, body @ $A4CD)
; ============================================================
  $A4CD  8A 40 BB                   LOADL_imm2             $BB40
  $A4D0  28                         STORE_quick   ; inline operand = 8
  $A4D1  8A 64 BB                   LOADL_imm2             $BB64
  $A4D4  27                         STORE_quick   ; inline operand = 7
  $A4D5  60                         PUSH_qimm   ; inline operand = 0
  $A4D6  60                         PUSH_qimm   ; inline operand = 0
  $A4D7  6A                         PUSH_qimm   ; inline operand = 10
  $A4D8  69                         PUSH_qimm   ; inline operand = 9
  $A4D9  6A                         PUSH_qimm   ; inline operand = 10
  $A4DA  62                         PUSH_qimm   ; inline operand = 2
  $A4DB  67                         PUSH_qimm   ; inline operand = 7
  $A4DC  E9 3F EE 0E                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0E
  $A4E0  38                         PUSH_quick   ; inline operand = 8
  $A4E1  8E 76 BB                   PUSH_imm2              $BB76
  $A4E4  E9 87 C6 04                CALL_abs_imm1          $C687 (draw_format) {bytecode}, $04
  $A4E8  AC 15 CF                   CALL_abs               $CF15 (msgbox_de5c) {bytecode}
  $A4EB  37                         PUSH_quick   ; inline operand = 7
  $A4EC  E9 8B CF 02                CALL_abs_imm1          $CF8B (draw_label_de6c) {bytecode}, $02
  $A4F0  65                         PUSH_qimm   ; inline operand = 5
  $A4F1  61                         PUSH_qimm   ; inline operand = 1
  $A4F2  60                         PUSH_qimm   ; inline operand = 0
  $A4F3  6A                         PUSH_qimm   ; inline operand = 10
  $A4F4  62                         PUSH_qimm   ; inline operand = 2
  $A4F5  65                         PUSH_qimm   ; inline operand = 5
  $A4F6  8E 86 A4                   PUSH_imm2              $A486
  $A4F9  8E F0 00                   PUSH_imm2              $00F0
  $A4FC  62                         PUSH_qimm   ; inline operand = 2
  $A4FD  E9 18 C1 12                CALL_abs_imm1          $C118 (call_in_bank) {native}, $12
  $A501  2A                         STORE_quick   ; inline operand = 10
  $A502  8B FF                      BYTE_LOADR_imm1        -1
  $A504  C0                         CMPEQ
  $A505  D8 0F A5                   JUMPF_abs              $A50F
  $A508  AC 15 CF                   CALL_abs               $CF15 (msgbox_de5c) {bytecode}
  $A50B  8A FF 00                   LOADL_imm2             $00FF
  $A50E  CF                         RETURN
 >$A50F  0A                         LOADL_quick   ; inline operand = 10
  $A510  51                         LOADR_qimm   ; inline operand = 1
  $A511  C0                         CMPEQ
  $A512  D8 1D A5                   JUMPF_abs              $A51D
  $A515  3C                         PUSH_quick   ; inline operand = 12
  $A516  E9 51 A0 02                CALL_abs_imm1          $A051 (max_out_prefecture) {bytecode}, $02
  $A51A  D6 49 A5                   JUMP_abs               $A549
 >$A51D  0A                         LOADL_quick   ; inline operand = 10
  $A51E  52                         LOADR_qimm   ; inline operand = 2
  $A51F  C0                         CMPEQ
  $A520  D8 29 A5                   JUMPF_abs              $A529
  $A523  AC 99 A0                   CALL_abs               $A099 (validate_game_data) {bytecode}
  $A526  D6 49 A5                   JUMP_abs               $A549
 >$A529  0A                         LOADL_quick   ; inline operand = 10
  $A52A  53                         LOADR_qimm   ; inline operand = 3
  $A52B  C0                         CMPEQ
  $A52C  D8 35 A5                   JUMPF_abs              $A535
  $A52F  AC 2D A4                   CALL_abs               $A42D (draw_lord_slots) {bytecode}
  $A532  D6 49 A5                   JUMP_abs               $A549
 >$A535  0A                         LOADL_quick   ; inline operand = 10
  $A536  54                         LOADR_qimm   ; inline operand = 4
  $A537  C0                         CMPEQ
  $A538  D8 40 A5                   JUMPF_abs              $A540
  $A53B  AC 9D A4                   CALL_abs               $A49D (clear_player_slots) {bytecode}
  $A53E  40                         LOADL_qimm   ; inline operand = 0
  $A53F  CF                         RETURN
 >$A540  0A                         LOADL_quick   ; inline operand = 10
  $A541  55                         LOADR_qimm   ; inline operand = 5
  $A542  C0                         CMPEQ
  $A543  D8 49 A5                   JUMPF_abs              $A549
  $A546  AC B8 A4                   CALL_abs               $A4B8 (reset_turn_scenario) {bytecode}
 >$A549  AC 15 CF                   CALL_abs               $CF15 (msgbox_de5c) {bytecode}
  $A54C  8A FF 00                   LOADL_imm2             $00FF
  $A54F  CF                         RETURN

; ============================================================
; sub $A550   (frame_off=-2, body @ $A555)
; ============================================================
  $A555  8E FC D2                   PUSH_imm2              $D2FC (deref_word)
  $A558  8E 47 79                   PUSH_imm2              $7947 (officer_list_buf)
  $A55B  AA F0 7B                   PUSH_abs               $7BF0 (siege_attacker)
  $A55E  E9 5B D4 06                CALL_abs_imm1          $D45B (build_officer_list) {bytecode}, $06
  $A562  2B                         STORE_quick   ; inline operand = 11
  $A563  B3                         PUSHL
  $A564  8E A9 AB                   PUSH_imm2              $ABA9
  $A567  8E F0 00                   PUSH_imm2              $00F0
  $A56A  62                         PUSH_qimm   ; inline operand = 2
  $A56B  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $A56F  60                         PUSH_qimm   ; inline operand = 0
  $A570  A4 EC 7B                   LOADL_abs              $7BEC (cell_flags)
  $A573  73                         ADD_qimm   ; inline operand = 3
  $A574  B0                         DEREF
  $A575  B3                         PUSHL
  $A576  3B                         PUSH_quick   ; inline operand = 11
  $A577  8E 54 AB                   PUSH_imm2              $AB54
  $A57A  8E F0 00                   PUSH_imm2              $00F0
  $A57D  62                         PUSH_qimm   ; inline operand = 2
  $A57E  E9 18 C1 0C                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0C
  $A582  CF                         RETURN

; ============================================================
; sub $A583   (frame_off=-1, body @ $A588)
; ============================================================
  $A588  3C                         PUSH_quick   ; inline operand = 12
  $A589  8E 03 A0                   PUSH_imm2              $A003 (cmd_dispatch)
  $A58C  8E F0 00                   PUSH_imm2              $00F0
  $A58F  62                         PUSH_qimm   ; inline operand = 2
  $A590  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $A594  55                         LOADR_qimm   ; inline operand = 5
  $A595  B5                         MULT
  $A596  A2 FF FF                   BYTE_STORE_far         $FFFF
  $A599  0C                         LOADL_quick   ; inline operand = 12
  $A59A  8F 16                      BYTE_ADD_imm1          +22
  $A59C  B0                         DEREF
  $A59D  D7 A4 A5                   JUMPT_abs              $A5A4
  $A5A0  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A5A3  CF                         RETURN
 >$A5A4  AA F0 7B                   PUSH_abs               $7BF0 (siege_attacker)
  $A5A7  3C                         PUSH_quick   ; inline operand = 12
  $A5A8  E9 53 D0 04                CALL_abs_imm1          $D053 (officers_same_sub3) {bytecode}, $04
  $A5AC  D8 BB A5                   JUMPF_abs              $A5BB
  $A5AF  3C                         PUSH_quick   ; inline operand = 12
  $A5B0  E9 14 D0 02                CALL_abs_imm1          $D014 (list_count) {bytecode}, $02
  $A5B4  B3                         PUSHL
  $A5B5  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A5B8  B4                         POPR
  $A5B9  BC                         SUB
  $A5BA  CF                         RETURN
 >$A5BB  40                         LOADL_qimm   ; inline operand = 0
  $A5BC  CF                         RETURN

; ============================================================
; sub $A5BD   (frame_off=-2, body @ $A5C2)
; ============================================================
  $A5C2  A4 F2 7B                   LOADL_abs              $7BF2 (siege_adjacency)
  $A5C5  D6 DF A5                   JUMP_abs               $A5DF
 >$A5C8  0B                         LOADL_quick   ; inline operand = 11
  $A5C9  D3                         BYTE_DEREF
  $A5CA  8B 18                      BYTE_LOADR_imm1        +24
  $A5CC  B5                         MULT
  $A5CD  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $A5D0  BB                         ADD
  $A5D1  B3                         PUSHL
  $A5D2  E9 83 A5 02                CALL_abs_imm1          $A583 (prefecture_free_slots) {bytecode}, $02
  $A5D6  50                         LOADR_qimm   ; inline operand = 0
  $A5D7  C8                         UCMPGT
  $A5D8  D8 DD A5                   JUMPF_abs              $A5DD
  $A5DB  41                         LOADL_qimm   ; inline operand = 1
  $A5DC  CF                         RETURN
 >$A5DD  0B                         LOADL_quick   ; inline operand = 11
  $A5DE  D0                         INC
 >$A5DF  2B                         STORE_quick   ; inline operand = 11
  $A5E0  0B                         LOADL_quick   ; inline operand = 11
  $A5E1  D3                         BYTE_DEREF
  $A5E2  8C FF 00                   LOADR_imm2             $00FF
  $A5E5  C1                         CMPNE
  $A5E6  D7 C8 A5                   JUMPT_abs              $A5C8
  $A5E9  40                         LOADL_qimm   ; inline operand = 0
  $A5EA  CF                         RETURN

; ============================================================
; sub $A5EB   (frame_off=-2, body @ $A5F0)
; ============================================================
  $A5F0  0C                         LOADL_quick   ; inline operand = 12
  $A5F1  75                         ADD_qimm   ; inline operand = 5
  $A5F2  2B                         STORE_quick   ; inline operand = 11
  $A5F3  0B                         LOADL_quick   ; inline operand = 11
  $A5F4  D3                         BYTE_DEREF
  $A5F5  5A                         LOADR_qimm   ; inline operand = 10
  $A5F6  C8                         UCMPGT
  $A5F7  D8 0B A6                   JUMPF_abs              $A60B
  $A5FA  0B                         LOADL_quick   ; inline operand = 11
  $A5FB  D3                         BYTE_DEREF
  $A5FC  8F F6                      BYTE_ADD_imm1          -10
  $A5FE  B3                         PUSHL
  $A5FF  6A                         PUSH_qimm   ; inline operand = 10
  $A600  E9 A5 F2 04                CALL_abs_imm1          $F2A5 (min16) {native}, $04
  $A604  B3                         PUSHL
  $A605  0B                         LOADL_quick   ; inline operand = 11
  $A606  B4                         POPR
  $A607  B3                         PUSHL
  $A608  D3                         BYTE_DEREF
  $A609  BC                         SUB
  $A60A  D4                         BYTE_POPSTORE
 >$A60B  CF                         RETURN

; ============================================================
; sub $A60C   (frame_off=-16, body @ $A611)
; ============================================================
  $A611  61                         PUSH_qimm   ; inline operand = 1
  $A612  60                         PUSH_qimm   ; inline operand = 0
  $A613  8E 95 AC                   PUSH_imm2              $AC95
  $A616  8E F0 00                   PUSH_imm2              $00F0
  $A619  62                         PUSH_qimm   ; inline operand = 2
  $A61A  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
  $A61E  D0                         INC
  $A61F  26                         STORE_quick   ; inline operand = 6
  $A620  06                         LOADL_quick   ; inline operand = 6
  $A621  D2                         LSHIFT1
  $A622  B3                         PUSHL
  $A623  A4 EC 7B                   LOADL_abs              $7BEC (cell_flags)
  $A626  75                         ADD_qimm   ; inline operand = 5
  $A627  B0                         DEREF
  $A628  53                         LOADR_qimm   ; inline operand = 3
  $A629  B5                         MULT
  $A62A  51                         LOADR_qimm   ; inline operand = 1
  $A62B  BE                         URSHIFT
  $A62C  B3                         PUSHL
  $A62D  E9 A5 F2 04                CALL_abs_imm1          $F2A5 (min16) {native}, $04
  $A631  B3                         PUSHL
  $A632  AA F0 7B                   PUSH_abs               $7BF0 (siege_attacker)
  $A635  E9 35 D0 02                CALL_abs_imm1          $D035 (list_sum_field16) {bytecode}, $02
  $A639  B3                         PUSHL
  $A63A  E9 A5 F2 04                CALL_abs_imm1          $F2A5 (min16) {native}, $04
  $A63E  28                         STORE_quick   ; inline operand = 8
  $A63F  AC 50 A5                   CALL_abs               $A550 (build_sorted_defenders) {bytecode}
  $A642  40                         LOADL_qimm   ; inline operand = 0
  $A643  2B                         STORE_quick   ; inline operand = 11
  $A644  40                         LOADL_qimm   ; inline operand = 0
  $A645  27                         STORE_quick   ; inline operand = 7
  $A646  8A 49 79                   LOADL_imm2             $7949
  $A649  D6 92 A6                   JUMP_abs               $A692
 >$A64C  8D 1E                      BYTE_PUSH_imm1         +30
  $A64E  3A                         PUSH_quick   ; inline operand = 10
  $A64F  8E 2F AC                   PUSH_imm2              $AC2F
  $A652  8E F0 00                   PUSH_imm2              $00F0
  $A655  62                         PUSH_qimm   ; inline operand = 2
  $A656  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
  $A65A  D8 90 A6                   JUMPF_abs              $A690
  $A65D  6A                         PUSH_qimm   ; inline operand = 10
  $A65E  0A                         LOADL_quick   ; inline operand = 10
  $A65F  75                         ADD_qimm   ; inline operand = 5
  $A660  B4                         POPR
  $A661  B3                         PUSHL
  $A662  D3                         BYTE_DEREF
  $A663  BC                         SUB
  $A664  D4                         BYTE_POPSTORE
  $A665  8D 10                      BYTE_PUSH_imm1         +16
  $A667  3A                         PUSH_quick   ; inline operand = 10
  $A668  8E D6 AC                   PUSH_imm2              $ACD6
  $A66B  8E F0 00                   PUSH_imm2              $00F0
  $A66E  62                         PUSH_qimm   ; inline operand = 2
  $A66F  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $A673  72                         ADD_qimm   ; inline operand = 2
  $A674  B4                         POPR
  $A675  B3                         PUSHL
  $A676  D3                         BYTE_DEREF
  $A677  DB                         OR
  $A678  D4                         BYTE_POPSTORE
  $A679  0B                         LOADL_quick   ; inline operand = 11
  $A67A  D0                         INC
  $A67B  2B                         STORE_quick   ; inline operand = 11
  $A67C  0A                         LOADL_quick   ; inline operand = 10
  $A67D  8F 10                      BYTE_ADD_imm1          +16
  $A67F  D3                         BYTE_DEREF
  $A680  CD                         SWAP
  $A681  07                         LOADL_quick   ; inline operand = 7
  $A682  BB                         ADD
  $A683  27                         STORE_quick   ; inline operand = 7
  $A684  0B                         LOADL_quick   ; inline operand = 11
  $A685  5A                         LOADR_qimm   ; inline operand = 10
  $A686  C9                         UCMPGE
  $A687  D7 99 A6                   JUMPT_abs              $A699
  $A68A  07                         LOADL_quick   ; inline operand = 7
  $A68B  18                         LOADR_quick   ; inline operand = 8
  $A68C  C8                         UCMPGT
  $A68D  D7 99 A6                   JUMPT_abs              $A699
 >$A690  09                         LOADL_quick   ; inline operand = 9
  $A691  72                         ADD_qimm   ; inline operand = 2
 >$A692  29                         STORE_quick   ; inline operand = 9
  $A693  09                         LOADL_quick   ; inline operand = 9
  $A694  B0                         DEREF
  $A695  2A                         STORE_quick   ; inline operand = 10
  $A696  D7 4C A6                   JUMPT_abs              $A64C
 >$A699  0B                         LOADL_quick   ; inline operand = 11
  $A69A  5A                         LOADR_qimm   ; inline operand = 10
  $A69B  C9                         UCMPGE
  $A69C  D7 AB A6                   JUMPT_abs              $A6AB
  $A69F  07                         LOADL_quick   ; inline operand = 7
  $A6A0  18                         LOADR_quick   ; inline operand = 8
  $A6A1  C8                         UCMPGT
  $A6A2  D7 AB A6                   JUMPT_abs              $A6AB
  $A6A5  07                         LOADL_quick   ; inline operand = 7
  $A6A6  16                         LOADR_quick   ; inline operand = 6
  $A6A7  C8                         UCMPGT
  $A6A8  D8 AC A6                   JUMPF_abs              $A6AC
 >$A6AB  CF                         RETURN
 >$A6AC  AA 47 79                   PUSH_abs               $7947 (officer_list_buf)
  $A6AF  8E D6 AC                   PUSH_imm2              $ACD6
  $A6B2  8E F0 00                   PUSH_imm2              $00F0
  $A6B5  62                         PUSH_qimm   ; inline operand = 2
  $A6B6  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $A6BA  24                         STORE_quick   ; inline operand = 4
  $A6BB  A4 47 79                   LOADL_abs              $7947 (officer_list_buf)
  $A6BE  8F 10                      BYTE_ADD_imm1          +16
  $A6C0  D3                         BYTE_DEREF
  $A6C1  25                         STORE_quick   ; inline operand = 5
  $A6C2  0B                         LOADL_quick   ; inline operand = 11
  $A6C3  D8 D0 A6                   JUMPF_abs              $A6D0
  $A6C6  06                         LOADL_quick   ; inline operand = 6
  $A6C7  52                         LOADR_qimm   ; inline operand = 2
  $A6C8  BE                         URSHIFT
  $A6C9  B3                         PUSHL
  $A6CA  05                         LOADL_quick   ; inline operand = 5
  $A6CB  B4                         POPR
  $A6CC  C8                         UCMPGT
  $A6CD  D8 E0 A6                   JUMPF_abs              $A6E0
 >$A6D0  8D 10                      BYTE_PUSH_imm1         +16
  $A6D2  04                         LOADL_quick   ; inline operand = 4
  $A6D3  72                         ADD_qimm   ; inline operand = 2
  $A6D4  B4                         POPR
  $A6D5  B3                         PUSHL
  $A6D6  D3                         BYTE_DEREF
  $A6D7  DB                         OR
  $A6D8  D4                         BYTE_POPSTORE
  $A6D9  AA 47 79                   PUSH_abs               $7947 (officer_list_buf)
  $A6DC  E9 EB A5 02                CALL_abs_imm1          $A5EB (drain_troops_10) {bytecode}, $02
 >$A6E0  CF                         RETURN

; ============================================================
; sub $A6E1   (frame_off=-6, body @ $A6E6)
; ============================================================
  $A6E6  A4 EC 7B                   LOADL_abs              $7BEC (cell_flags)
  $A6E9  73                         ADD_qimm   ; inline operand = 3
  $A6EA  B0                         DEREF
  $A6EB  79                         ADD_qimm   ; inline operand = 9
  $A6EC  D3                         BYTE_DEREF
  $A6ED  29                         STORE_quick   ; inline operand = 9
  $A6EE  8E C8 00                   PUSH_imm2              $00C8
  $A6F1  39                         PUSH_quick   ; inline operand = 9
  $A6F2  A4 F0 7B                   LOADL_abs              $7BF0 (siege_attacker)
  $A6F5  76                         ADD_qimm   ; inline operand = 6
  $A6F6  B0                         DEREF
  $A6F7  B3                         PUSHL
  $A6F8  E9 3F E1 06                CALL_abs_imm1          $E13F (muldiv) {bytecode}, $06
  $A6FC  B3                         PUSHL
  $A6FD  0C                         LOADL_quick   ; inline operand = 12
  $A6FE  76                         ADD_qimm   ; inline operand = 6
  $A6FF  B0                         DEREF
  $A700  B3                         PUSHL
  $A701  8A 0F 27                   LOADL_imm2             $270F
  $A704  B4                         POPR
  $A705  BC                         SUB
  $A706  B3                         PUSHL
  $A707  E9 A5 F2 04                CALL_abs_imm1          $F2A5 (min16) {native}, $04
  $A70B  2B                         STORE_quick   ; inline operand = 11
  $A70C  8E C8 00                   PUSH_imm2              $00C8
  $A70F  39                         PUSH_quick   ; inline operand = 9
  $A710  A4 F0 7B                   LOADL_abs              $7BF0 (siege_attacker)
  $A713  78                         ADD_qimm   ; inline operand = 8
  $A714  B0                         DEREF
  $A715  B3                         PUSHL
  $A716  E9 3F E1 06                CALL_abs_imm1          $E13F (muldiv) {bytecode}, $06
  $A71A  B3                         PUSHL
  $A71B  0C                         LOADL_quick   ; inline operand = 12
  $A71C  78                         ADD_qimm   ; inline operand = 8
  $A71D  B0                         DEREF
  $A71E  B3                         PUSHL
  $A71F  8A 0F 27                   LOADL_imm2             $270F
  $A722  B4                         POPR
  $A723  BC                         SUB
  $A724  B3                         PUSHL
  $A725  E9 A5 F2 04                CALL_abs_imm1          $F2A5 (min16) {native}, $04
  $A729  2A                         STORE_quick   ; inline operand = 10
  $A72A  3B                         PUSH_quick   ; inline operand = 11
  $A72B  0C                         LOADL_quick   ; inline operand = 12
  $A72C  76                         ADD_qimm   ; inline operand = 6
  $A72D  B4                         POPR
  $A72E  B3                         PUSHL
  $A72F  B0                         DEREF
  $A730  BB                         ADD
  $A731  B1                         POPSTORE
  $A732  3A                         PUSH_quick   ; inline operand = 10
  $A733  0C                         LOADL_quick   ; inline operand = 12
  $A734  78                         ADD_qimm   ; inline operand = 8
  $A735  B4                         POPR
  $A736  B3                         PUSHL
  $A737  B0                         DEREF
  $A738  BB                         ADD
  $A739  B1                         POPSTORE
  $A73A  3B                         PUSH_quick   ; inline operand = 11
  $A73B  A4 F0 7B                   LOADL_abs              $7BF0 (siege_attacker)
  $A73E  76                         ADD_qimm   ; inline operand = 6
  $A73F  B4                         POPR
  $A740  B3                         PUSHL
  $A741  B0                         DEREF
  $A742  BC                         SUB
  $A743  B1                         POPSTORE
  $A744  3B                         PUSH_quick   ; inline operand = 11
  $A745  A4 F0 7B                   LOADL_abs              $7BF0 (siege_attacker)
  $A748  78                         ADD_qimm   ; inline operand = 8
  $A749  B4                         POPR
  $A74A  B3                         PUSHL
  $A74B  B0                         DEREF
  $A74C  BC                         SUB
  $A74D  B1                         POPSTORE
  $A74E  CF                         RETURN

; ============================================================
; sub $A74F   (frame_off=-3, body @ $A754)
; ============================================================
  $A754  AA F0 7B                   PUSH_abs               $7BF0 (siege_attacker)
  $A757  E9 B0 D0 02                CALL_abs_imm1          $D0B0 (count_list_next2) {bytecode}, $02
  $A75B  8B 23                      BYTE_LOADR_imm1        +35
  $A75D  C6                         UCMPLT
  $A75E  D8 66 A7                   JUMPF_abs              $A766
  $A761  A4 EC 7B                   LOADL_abs              $7BEC (cell_flags)
  $A764  D3                         BYTE_DEREF
  $A765  CF                         RETURN
 >$A766  A4 F2 7B                   LOADL_abs              $7BF2 (siege_adjacency)
  $A769  D6 87 A7                   JUMP_abs               $A787
 >$A76C  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $A76F  8B 18                      BYTE_LOADR_imm1        +24
  $A771  B5                         MULT
  $A772  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $A775  BB                         ADD
  $A776  B3                         PUSHL
  $A777  E9 B0 D0 02                CALL_abs_imm1          $D0B0 (count_list_next2) {bytecode}, $02
  $A77B  8B 23                      BYTE_LOADR_imm1        +35
  $A77D  C6                         UCMPLT
  $A77E  D8 85 A7                   JUMPF_abs              $A785
  $A781  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $A784  CF                         RETURN
 >$A785  0B                         LOADL_quick   ; inline operand = 11
  $A786  D0                         INC
 >$A787  2B                         STORE_quick   ; inline operand = 11
  $A788  0B                         LOADL_quick   ; inline operand = 11
  $A789  D3                         BYTE_DEREF
  $A78A  A2 FD FF                   BYTE_STORE_far         $FFFD
  $A78D  8C FF 00                   LOADR_imm2             $00FF
  $A790  C1                         CMPNE
  $A791  D7 6C A7                   JUMPT_abs              $A76C
 >$A794  8D 31                      BYTE_PUSH_imm1         +49
  $A796  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $A79A  A2 FD FF                   BYTE_STORE_far         $FFFD
  $A79D  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $A7A0  8B 18                      BYTE_LOADR_imm1        +24
  $A7A2  B5                         MULT
  $A7A3  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $A7A6  BB                         ADD
  $A7A7  B3                         PUSHL
  $A7A8  E9 B0 D0 02                CALL_abs_imm1          $D0B0 (count_list_next2) {bytecode}, $02
  $A7AC  8B 23                      BYTE_LOADR_imm1        +35
  $A7AE  C6                         UCMPLT
  $A7AF  D8 94 A7                   JUMPF_abs              $A794
  $A7B2  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $A7B5  CF                         RETURN

; ============================================================
; sub $A7BA   (frame_off=-14, body @ $A7BF)
; ============================================================
  $A7BF  A5 F5 7B                   BYTE_LOADL_abs         $7BF5 (siege_target_idx)
  $A7C2  8B 18                      BYTE_LOADR_imm1        +24
  $A7C4  B5                         MULT
  $A7C5  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $A7C8  BB                         ADD
  $A7C9  28                         STORE_quick   ; inline operand = 8
  $A7CA  27                         STORE_quick   ; inline operand = 7
  $A7CB  40                         LOADL_qimm   ; inline operand = 0
  $A7CC  2B                         STORE_quick   ; inline operand = 11
  $A7CD  8A F6 7B                   LOADL_imm2             $7BF6 (siege_escape_list)
  $A7D0  2A                         STORE_quick   ; inline operand = 10
  $A7D1  D6 DD A7                   JUMP_abs               $A7DD
 >$A7D4  0A                         LOADL_quick   ; inline operand = 10
  $A7D5  72                         ADD_qimm   ; inline operand = 2
  $A7D6  2A                         STORE_quick   ; inline operand = 10
  $A7D7  8F FE                      BYTE_ADD_imm1          -2
  $A7D9  0B                         LOADL_quick   ; inline operand = 11
  $A7DA  D0                         INC
  $A7DB  2B                         STORE_quick   ; inline operand = 11
  $A7DC  D1                         DEC
 >$A7DD  0A                         LOADL_quick   ; inline operand = 10
  $A7DE  B0                         DEREF
  $A7DF  D7 D4 A7                   JUMPT_abs              $A7D4
  $A7E2  8A F6 7B                   LOADL_imm2             $7BF6 (siege_escape_list)
  $A7E5  D6 25 A8                   JUMP_abs               $A825
 >$A7E8  05                         LOADL_quick   ; inline operand = 5
  $A7E9  74                         ADD_qimm   ; inline operand = 4
  $A7EA  D3                         BYTE_DEREF
  $A7EB  8B 18                      BYTE_LOADR_imm1        +24
  $A7ED  B5                         MULT
  $A7EE  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $A7F1  BB                         ADD
  $A7F2  26                         STORE_quick   ; inline operand = 6
  $A7F3  67                         PUSH_qimm   ; inline operand = 7
  $A7F4  62                         PUSH_qimm   ; inline operand = 2
  $A7F5  35                         PUSH_quick   ; inline operand = 5
  $A7F6  8E FF AB                   PUSH_imm2              $ABFF
  $A7F9  8E F0 00                   PUSH_imm2              $00F0
  $A7FC  62                         PUSH_qimm   ; inline operand = 2
  $A7FD  E9 18 C1 0C                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0C
  $A801  6F                         PUSH_qimm   ; inline operand = 15
  $A802  05                         LOADL_quick   ; inline operand = 5
  $A803  75                         ADD_qimm   ; inline operand = 5
  $A804  B3                         PUSHL
  $A805  E9 42 E2 04                CALL_abs_imm1          $E242 (sub_byte_saturating) {bytecode}, $04
  $A809  35                         PUSH_quick   ; inline operand = 5
  $A80A  38                         PUSH_quick   ; inline operand = 8
  $A80B  36                         PUSH_quick   ; inline operand = 6
  $A80C  E9 A6 D9 06                CALL_abs_imm1          $D9A6 (list_relink_u0_i0) {bytecode}, $06
  $A810  64                         PUSH_qimm   ; inline operand = 4
  $A811  35                         PUSH_quick   ; inline operand = 5
  $A812  8E D6 AC                   PUSH_imm2              $ACD6
  $A815  8E F0 00                   PUSH_imm2              $00F0
  $A818  62                         PUSH_qimm   ; inline operand = 2
  $A819  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $A81D  72                         ADD_qimm   ; inline operand = 2
  $A81E  B4                         POPR
  $A81F  B3                         PUSHL
  $A820  D3                         BYTE_DEREF
  $A821  DB                         OR
  $A822  D4                         BYTE_POPSTORE
  $A823  0A                         LOADL_quick   ; inline operand = 10
  $A824  72                         ADD_qimm   ; inline operand = 2
 >$A825  2A                         STORE_quick   ; inline operand = 10
  $A826  0A                         LOADL_quick   ; inline operand = 10
  $A827  B0                         DEREF
  $A828  25                         STORE_quick   ; inline operand = 5
  $A829  D7 E8 A7                   JUMPT_abs              $A7E8
  $A82C  8A 3E 7C                   LOADL_imm2             $7C3E
  $A82F  D6 9B A8                   JUMP_abs               $A89B
 >$A832  35                         PUSH_quick   ; inline operand = 5
  $A833  8E D6 AC                   PUSH_imm2              $ACD6
  $A836  8E F0 00                   PUSH_imm2              $00F0
  $A839  62                         PUSH_qimm   ; inline operand = 2
  $A83A  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $A83E  29                         STORE_quick   ; inline operand = 9
  $A83F  09                         LOADL_quick   ; inline operand = 9
  $A840  72                         ADD_qimm   ; inline operand = 2
  $A841  D3                         BYTE_DEREF
  $A842  8B 40                      BYTE_LOADR_imm1        +64
  $A844  DA                         AND
  $A845  D7 99 A8                   JUMPT_abs              $A899
  $A848  6A                         PUSH_qimm   ; inline operand = 10
  $A849  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $A84D  57                         LOADR_qimm   ; inline operand = 7
  $A84E  C6                         UCMPLT
  $A84F  D8 90 A8                   JUMPF_abs              $A890
  $A852  05                         LOADL_quick   ; inline operand = 5
  $A853  74                         ADD_qimm   ; inline operand = 4
  $A854  D3                         BYTE_DEREF
  $A855  8B 18                      BYTE_LOADR_imm1        +24
  $A857  B5                         MULT
  $A858  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $A85B  BB                         ADD
  $A85C  26                         STORE_quick   ; inline operand = 6
  $A85D  AC 4F A7                   CALL_abs               $A74F (find_prefecture_with_room) {bytecode}
  $A860  8B 18                      BYTE_LOADR_imm1        +24
  $A862  B5                         MULT
  $A863  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $A866  BB                         ADD
  $A867  28                         STORE_quick   ; inline operand = 8
  $A868  05                         LOADL_quick   ; inline operand = 5
  $A869  73                         ADD_qimm   ; inline operand = 3
  $A86A  D3                         BYTE_DEREF
  $A86B  8B 12                      BYTE_LOADR_imm1        +18
  $A86D  B5                         MULT
  $A86E  8C 16 60                   LOADR_imm2             $6016
  $A871  BB                         ADD
  $A872  D3                         BYTE_DEREF
  $A873  8B 3F                      BYTE_LOADR_imm1        +63
  $A875  DA                         AND
  $A876  D7 7E A8                   JUMPT_abs              $A87E
  $A879  8D 36                      BYTE_PUSH_imm1         +54
  $A87B  D6 80 A8                   JUMP_abs               $A880
 >$A87E  8D 37                      BYTE_PUSH_imm1         +55
 >$A880  35                         PUSH_quick   ; inline operand = 5
  $A881  E9 18 D2 04                CALL_abs_imm1          $D218 (set_officer_type) {bytecode}, $04
  $A885  35                         PUSH_quick   ; inline operand = 5
  $A886  38                         PUSH_quick   ; inline operand = 8
  $A887  36                         PUSH_quick   ; inline operand = 6
  $A888  E9 48 DA 06                CALL_abs_imm1          $DA48 (list_relink_u0_i2) {bytecode}, $06
  $A88C  64                         PUSH_qimm   ; inline operand = 4
  $A88D  D6 92 A8                   JUMP_abs               $A892
 >$A890  8D 40                      BYTE_PUSH_imm1         +64
 >$A892  09                         LOADL_quick   ; inline operand = 9
  $A893  72                         ADD_qimm   ; inline operand = 2
  $A894  B4                         POPR
  $A895  B3                         PUSHL
  $A896  D3                         BYTE_DEREF
  $A897  DB                         OR
  $A898  D4                         BYTE_POPSTORE
 >$A899  0A                         LOADL_quick   ; inline operand = 10
  $A89A  72                         ADD_qimm   ; inline operand = 2
 >$A89B  2A                         STORE_quick   ; inline operand = 10
  $A89C  0A                         LOADL_quick   ; inline operand = 10
  $A89D  B0                         DEREF
  $A89E  25                         STORE_quick   ; inline operand = 5
  $A89F  D7 32 A8                   JUMPT_abs              $A832
  $A8A2  37                         PUSH_quick   ; inline operand = 7
  $A8A3  E9 E1 A6 02                CALL_abs_imm1          $A6E1 (transfer_war_spoils) {bytecode}, $02
  $A8A7  46                         LOADL_qimm   ; inline operand = 6
  $A8A8  A9 DD 77                   BYTE_STORE_abs         $77DD (battle_result)
  $A8AB  40                         LOADL_qimm   ; inline operand = 0
  $A8AC  A9 DC 77                   BYTE_STORE_abs         $77DC (battle_winner)
  $A8AF  CF                         RETURN

; ============================================================
; sub $A8B0   (frame_off=-8, body @ $A8B5)
; ============================================================
  $A8B5  AC 50 A5                   CALL_abs               $A550 (build_sorted_defenders) {bytecode}
  $A8B8  8A F6 7B                   LOADL_imm2             $7BF6 (siege_escape_list)
  $A8BB  29                         STORE_quick   ; inline operand = 9
  $A8BC  8A 3E 7C                   LOADL_imm2             $7C3E
  $A8BF  28                         STORE_quick   ; inline operand = 8
  $A8C0  09                         LOADL_quick   ; inline operand = 9
  $A8C1  72                         ADD_qimm   ; inline operand = 2
  $A8C2  29                         STORE_quick   ; inline operand = 9
  $A8C3  8F FE                      BYTE_ADD_imm1          -2
  $A8C5  B3                         PUSHL
  $A8C6  A4 47 79                   LOADL_abs              $7947 (officer_list_buf)
  $A8C9  B1                         POPSTORE
  $A8CA  A5 F4 7B                   BYTE_LOADL_abs         $7BF4 (siege_reinforce)
  $A8CD  D1                         DEC
  $A8CE  A9 F4 7B                   BYTE_STORE_abs         $7BF4 (siege_reinforce)
  $A8D1  8A 49 79                   LOADL_imm2             $7949
  $A8D4  D6 15 A9                   JUMP_abs               $A915
 >$A8D7  A5 F4 7B                   BYTE_LOADL_abs         $7BF4 (siege_reinforce)
  $A8DA  50                         LOADR_qimm   ; inline operand = 0
  $A8DB  C8                         UCMPGT
  $A8DC  D8 0B A9                   JUMPF_abs              $A90B
  $A8DF  8D 14                      BYTE_PUSH_imm1         +20
  $A8E1  3A                         PUSH_quick   ; inline operand = 10
  $A8E2  8E 2F AC                   PUSH_imm2              $AC2F
  $A8E5  8E F0 00                   PUSH_imm2              $00F0
  $A8E8  62                         PUSH_qimm   ; inline operand = 2
  $A8E9  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
  $A8ED  D8 0B A9                   JUMPF_abs              $A90B
  $A8F0  8D 5F                      BYTE_PUSH_imm1         +95
  $A8F2  E9 97 DC 02                CALL_abs_imm1          $DC97 (roll_percent) {bytecode}, $02
  $A8F6  D8 0B A9                   JUMPF_abs              $A90B
  $A8F9  09                         LOADL_quick   ; inline operand = 9
  $A8FA  72                         ADD_qimm   ; inline operand = 2
  $A8FB  29                         STORE_quick   ; inline operand = 9
  $A8FC  8F FE                      BYTE_ADD_imm1          -2
  $A8FE  B3                         PUSHL
  $A8FF  0A                         LOADL_quick   ; inline operand = 10
  $A900  B1                         POPSTORE
  $A901  A5 F4 7B                   BYTE_LOADL_abs         $7BF4 (siege_reinforce)
  $A904  D1                         DEC
  $A905  A9 F4 7B                   BYTE_STORE_abs         $7BF4 (siege_reinforce)
  $A908  D6 13 A9                   JUMP_abs               $A913
 >$A90B  08                         LOADL_quick   ; inline operand = 8
  $A90C  72                         ADD_qimm   ; inline operand = 2
  $A90D  28                         STORE_quick   ; inline operand = 8
  $A90E  8F FE                      BYTE_ADD_imm1          -2
  $A910  B3                         PUSHL
  $A911  0A                         LOADL_quick   ; inline operand = 10
  $A912  B1                         POPSTORE
 >$A913  0B                         LOADL_quick   ; inline operand = 11
  $A914  72                         ADD_qimm   ; inline operand = 2
 >$A915  2B                         STORE_quick   ; inline operand = 11
  $A916  0B                         LOADL_quick   ; inline operand = 11
  $A917  B0                         DEREF
  $A918  2A                         STORE_quick   ; inline operand = 10
  $A919  D7 D7 A8                   JUMPT_abs              $A8D7
  $A91C  39                         PUSH_quick   ; inline operand = 9
  $A91D  40                         LOADL_qimm   ; inline operand = 0
  $A91E  B1                         POPSTORE
  $A91F  38                         PUSH_quick   ; inline operand = 8
  $A920  40                         LOADL_qimm   ; inline operand = 0
  $A921  B1                         POPSTORE
  $A922  CF                         RETURN

; ============================================================
; sub $A923   (frame_off=-5, body @ $A928)
; ============================================================
  $A928  8A FF 00                   LOADL_imm2             $00FF
  $A92B  A9 F5 7B                   BYTE_STORE_abs         $7BF5 (siege_target_idx)
  $A92E  40                         LOADL_qimm   ; inline operand = 0
  $A92F  A9 F4 7B                   BYTE_STORE_abs         $7BF4 (siege_reinforce)
  $A932  40                         LOADL_qimm   ; inline operand = 0
  $A933  A2 FF FF                   BYTE_STORE_far         $FFFF
  $A936  A4 F2 7B                   LOADL_abs              $7BF2 (siege_adjacency)
  $A939  D6 8A A9                   JUMP_abs               $A98A
 >$A93C  81 FD                      LOADL_near             $FD
  $A93E  D3                         BYTE_DEREF
  $A93F  8B 18                      BYTE_LOADR_imm1        +24
  $A941  B5                         MULT
  $A942  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $A945  BB                         ADD
  $A946  85 FB                      STORE_near             $FB
  $A948  AA F0 7B                   PUSH_abs               $7BF0 (siege_attacker)
  $A94B  87 FB                      PUSH_near              $FB
  $A94D  E9 53 D0 04                CALL_abs_imm1          $D053 (officers_same_sub3) {bytecode}, $04
  $A951  D8 87 A9                   JUMPF_abs              $A987
  $A954  87 FB                      PUSH_near              $FB
  $A956  E9 14 D0 02                CALL_abs_imm1          $D014 (list_count) {bytecode}, $02
  $A95A  B3                         PUSHL
  $A95B  87 FB                      PUSH_near              $FB
  $A95D  8E 03 A0                   PUSH_imm2              $A003 (cmd_dispatch)
  $A960  8E F0 00                   PUSH_imm2              $00F0
  $A963  62                         PUSH_qimm   ; inline operand = 2
  $A964  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $A968  55                         LOADR_qimm   ; inline operand = 5
  $A969  B5                         MULT
  $A96A  B4                         POPR
  $A96B  BC                         SUB
  $A96C  A2 FF FF                   BYTE_STORE_far         $FFFF
  $A96F  A5 F4 7B                   BYTE_LOADL_abs         $7BF4 (siege_reinforce)
  $A972  B3                         PUSHL
  $A973  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A976  B4                         POPR
  $A977  C8                         UCMPGT
  $A978  D8 87 A9                   JUMPF_abs              $A987
  $A97B  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A97E  A9 F4 7B                   BYTE_STORE_abs         $7BF4 (siege_reinforce)
  $A981  81 FD                      LOADL_near             $FD
  $A983  D3                         BYTE_DEREF
  $A984  A9 F5 7B                   BYTE_STORE_abs         $7BF5 (siege_target_idx)
 >$A987  81 FD                      LOADL_near             $FD
  $A989  D0                         INC
 >$A98A  85 FD                      STORE_near             $FD
  $A98C  81 FD                      LOADL_near             $FD
  $A98E  D3                         BYTE_DEREF
  $A98F  8C FF 00                   LOADR_imm2             $00FF
  $A992  C1                         CMPNE
  $A993  D7 3C A9                   JUMPT_abs              $A93C
  $A996  A5 F5 7B                   BYTE_LOADL_abs         $7BF5 (siege_target_idx)
  $A999  8C FF 00                   LOADR_imm2             $00FF
  $A99C  C1                         CMPNE
  $A99D  D8 A1 A9                   JUMPF_abs              $A9A1
  $A9A0  CF                         RETURN
 >$A9A1  A4 F2 7B                   LOADL_abs              $7BF2 (siege_adjacency)
  $A9A4  D6 E8 A9                   JUMP_abs               $A9E8
 >$A9A7  81 FD                      LOADL_near             $FD
  $A9A9  D3                         BYTE_DEREF
  $A9AA  8B 18                      BYTE_LOADR_imm1        +24
  $A9AC  B5                         MULT
  $A9AD  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $A9B0  BB                         ADD
  $A9B1  85 FB                      STORE_near             $FB
  $A9B3  81 FB                      LOADL_near             $FB
  $A9B5  8F 16                      BYTE_ADD_imm1          +22
  $A9B7  B0                         DEREF
  $A9B8  D7 E5 A9                   JUMPT_abs              $A9E5
  $A9BB  87 FB                      PUSH_near              $FB
  $A9BD  8E 03 A0                   PUSH_imm2              $A003 (cmd_dispatch)
  $A9C0  8E F0 00                   PUSH_imm2              $00F0
  $A9C3  62                         PUSH_qimm   ; inline operand = 2
  $A9C4  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $A9C8  55                         LOADR_qimm   ; inline operand = 5
  $A9C9  B5                         MULT
  $A9CA  A2 FF FF                   BYTE_STORE_far         $FFFF
  $A9CD  A5 F4 7B                   BYTE_LOADL_abs         $7BF4 (siege_reinforce)
  $A9D0  B3                         PUSHL
  $A9D1  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A9D4  B4                         POPR
  $A9D5  C8                         UCMPGT
  $A9D6  D8 E5 A9                   JUMPF_abs              $A9E5
  $A9D9  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A9DC  A9 F4 7B                   BYTE_STORE_abs         $7BF4 (siege_reinforce)
  $A9DF  81 FD                      LOADL_near             $FD
  $A9E1  D3                         BYTE_DEREF
  $A9E2  A9 F5 7B                   BYTE_STORE_abs         $7BF5 (siege_target_idx)
 >$A9E5  81 FD                      LOADL_near             $FD
  $A9E7  D0                         INC
 >$A9E8  85 FD                      STORE_near             $FD
  $A9EA  81 FD                      LOADL_near             $FD
  $A9EC  D3                         BYTE_DEREF
  $A9ED  8C FF 00                   LOADR_imm2             $00FF
  $A9F0  C1                         CMPNE
  $A9F1  D7 A7 A9                   JUMPT_abs              $A9A7
  $A9F4  CF                         RETURN

; ============================================================
; sub $A9F5   (frame_off=-6, body @ $A9FA)
; ============================================================
  $A9FA  A0 0B 00                   BYTE_LOADL_far         $000B
  $A9FD  B3                         PUSHL
  $A9FE  E9 F7 D1 02                CALL_abs_imm1          $D1F7 (list_walk_77ed) {bytecode}, $02
  $AA02  2B                         STORE_quick   ; inline operand = 11
  $AA03  40                         LOADL_qimm   ; inline operand = 0
  $AA04  2A                         STORE_quick   ; inline operand = 10
  $AA05  D6 35 AA                   JUMP_abs               $AA35
 >$AA08  A0 0B 00                   BYTE_LOADL_far         $000B
  $AA0B  D8 1F AA                   JUMPF_abs              $AA1F
  $AA0E  8D 1E                      BYTE_PUSH_imm1         +30
  $AA10  39                         PUSH_quick   ; inline operand = 9
  $AA11  8E 2F AC                   PUSH_imm2              $AC2F
  $AA14  8E F0 00                   PUSH_imm2              $00F0
  $AA17  62                         PUSH_qimm   ; inline operand = 2
  $AA18  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
  $AA1C  D8 32 AA                   JUMPF_abs              $AA32
 >$AA1F  A0 0D 00                   BYTE_LOADL_far         $000D
  $AA22  D8 2A AA                   JUMPF_abs              $AA2A
  $AA25  09                         LOADL_quick   ; inline operand = 9
  $AA26  75                         ADD_qimm   ; inline operand = 5
  $AA27  D6 2D AA                   JUMP_abs               $AA2D
 >$AA2A  09                         LOADL_quick   ; inline operand = 9
  $AA2B  8F 10                      BYTE_ADD_imm1          +16
 >$AA2D  D3                         BYTE_DEREF
  $AA2E  CD                         SWAP
  $AA2F  0A                         LOADL_quick   ; inline operand = 10
  $AA30  BB                         ADD
  $AA31  2A                         STORE_quick   ; inline operand = 10
 >$AA32  0B                         LOADL_quick   ; inline operand = 11
  $AA33  77                         ADD_qimm   ; inline operand = 7
  $AA34  2B                         STORE_quick   ; inline operand = 11
 >$AA35  0B                         LOADL_quick   ; inline operand = 11
  $AA36  B0                         DEREF
  $AA37  29                         STORE_quick   ; inline operand = 9
  $AA38  D7 08 AA                   JUMPT_abs              $AA08
  $AA3B  A0 0D 00                   BYTE_LOADL_far         $000D
  $AA3E  D8 47 AA                   JUMPF_abs              $AA47
  $AA41  0A                         LOADL_quick   ; inline operand = 10
  $AA42  55                         LOADR_qimm   ; inline operand = 5
  $AA43  B8                         UDIV
  $AA44  D6 48 AA                   JUMP_abs               $AA48
 >$AA47  0A                         LOADL_quick   ; inline operand = 10
 >$AA48  CF                         RETURN

; ============================================================
; sub $AA49   (frame_off=-20, body @ $AA4E)
; ============================================================
  $AA4E  A4 EE 7B                   LOADL_abs              $7BEE (siege_defender)
  $AA51  75                         ADD_qimm   ; inline operand = 5
  $AA52  B0                         DEREF
  $AA53  23                         STORE_quick   ; inline operand = 3
  $AA54  A4 EC 7B                   LOADL_abs              $7BEC (cell_flags)
  $AA57  75                         ADD_qimm   ; inline operand = 5
  $AA58  B0                         DEREF
  $AA59  22                         STORE_quick   ; inline operand = 2
  $AA5A  60                         PUSH_qimm   ; inline operand = 0
  $AA5B  60                         PUSH_qimm   ; inline operand = 0
  $AA5C  E9 F5 A9 04                CALL_abs_imm1          $A9F5 (sum_army_stat) {bytecode}, $04
  $AA60  2B                         STORE_quick   ; inline operand = 11
  $AA61  60                         PUSH_qimm   ; inline operand = 0
  $AA62  61                         PUSH_qimm   ; inline operand = 1
  $AA63  E9 F5 A9 04                CALL_abs_imm1          $A9F5 (sum_army_stat) {bytecode}, $04
  $AA67  2A                         STORE_quick   ; inline operand = 10
  $AA68  61                         PUSH_qimm   ; inline operand = 1
  $AA69  60                         PUSH_qimm   ; inline operand = 0
  $AA6A  E9 F5 A9 04                CALL_abs_imm1          $A9F5 (sum_army_stat) {bytecode}, $04
  $AA6E  29                         STORE_quick   ; inline operand = 9
  $AA6F  61                         PUSH_qimm   ; inline operand = 1
  $AA70  61                         PUSH_qimm   ; inline operand = 1
  $AA71  E9 F5 A9 04                CALL_abs_imm1          $A9F5 (sum_army_stat) {bytecode}, $04
  $AA75  28                         STORE_quick   ; inline operand = 8
  $AA76  0B                         LOADL_quick   ; inline operand = 11
  $AA77  19                         LOADR_quick   ; inline operand = 9
  $AA78  BB                         ADD
  $AA79  27                         STORE_quick   ; inline operand = 7
  $AA7A  0A                         LOADL_quick   ; inline operand = 10
  $AA7B  18                         LOADR_quick   ; inline operand = 8
  $AA7C  BB                         ADD
  $AA7D  26                         STORE_quick   ; inline operand = 6
  $AA7E  0B                         LOADL_quick   ; inline operand = 11
  $AA7F  8B 1E                      BYTE_LOADR_imm1        +30
  $AA81  B8                         UDIV
  $AA82  D0                         INC
  $AA83  B3                         PUSHL
  $AA84  03                         LOADL_quick   ; inline operand = 3
  $AA85  B4                         POPR
  $AA86  B8                         UDIV
  $AA87  D0                         INC
  $AA88  25                         STORE_quick   ; inline operand = 5
  $AA89  3A                         PUSH_quick   ; inline operand = 10
  $AA8A  3B                         PUSH_quick   ; inline operand = 11
  $AA8B  E9 A5 F2 04                CALL_abs_imm1          $F2A5 (min16) {native}, $04
  $AA8F  8B 1E                      BYTE_LOADR_imm1        +30
  $AA91  B8                         UDIV
  $AA92  D0                         INC
  $AA93  B3                         PUSHL
  $AA94  02                         LOADL_quick   ; inline operand = 2
  $AA95  B4                         POPR
  $AA96  B8                         UDIV
  $AA97  D0                         INC
  $AA98  24                         STORE_quick   ; inline operand = 4
  $AA99  06                         LOADL_quick   ; inline operand = 6
  $AA9A  8B 19                      BYTE_LOADR_imm1        +25
  $AA9C  B5                         MULT
  $AA9D  B3                         PUSHL
  $AA9E  07                         LOADL_quick   ; inline operand = 7
  $AA9F  5A                         LOADR_qimm   ; inline operand = 10
  $AAA0  B5                         MULT
  $AAA1  B4                         POPR
  $AAA2  C8                         UCMPGT
  $AAA3  D8 B4 AA                   JUMPF_abs              $AAB4
  $AAA6  0B                         LOADL_quick   ; inline operand = 11
  $AAA7  8F 1E                      BYTE_ADD_imm1          +30
  $AAA9  51                         LOADR_qimm   ; inline operand = 1
  $AAAA  BE                         URSHIFT
  $AAAB  B3                         PUSHL
  $AAAC  03                         LOADL_quick   ; inline operand = 3
  $AAAD  B4                         POPR
  $AAAE  C8                         UCMPGT
  $AAAF  D8 B4 AA                   JUMPF_abs              $AAB4
  $AAB2  41                         LOADL_qimm   ; inline operand = 1
  $AAB3  CF                         RETURN
 >$AAB4  02                         LOADL_quick   ; inline operand = 2
  $AAB5  D7 BA AA                   JUMPT_abs              $AABA
  $AAB8  41                         LOADL_qimm   ; inline operand = 1
  $AAB9  CF                         RETURN
 >$AABA  04                         LOADL_quick   ; inline operand = 4
  $AABB  8B 23                      BYTE_LOADR_imm1        +35
  $AABD  B5                         MULT
  $AABE  B3                         PUSHL
  $AABF  05                         LOADL_quick   ; inline operand = 5
  $AAC0  5A                         LOADR_qimm   ; inline operand = 10
  $AAC1  B5                         MULT
  $AAC2  B4                         POPR
  $AAC3  C8                         UCMPGT
  $AAC4  D8 CF AA                   JUMPF_abs              $AACF
  $AAC7  07                         LOADL_quick   ; inline operand = 7
  $AAC8  18                         LOADR_quick   ; inline operand = 8
  $AAC9  C8                         UCMPGT
  $AACA  D8 CF AA                   JUMPF_abs              $AACF
  $AACD  41                         LOADL_qimm   ; inline operand = 1
  $AACE  CF                         RETURN
 >$AACF  40                         LOADL_qimm   ; inline operand = 0
  $AAD0  CF                         RETURN

; ============================================================
; sub $AAD1   (frame_off=+0, body @ $AAD6)
; ============================================================
  $AAD6  AC 49 AA                   CALL_abs               $AA49 (eval_battle_odds) {bytecode}
  $AAD9  D8 EA AA                   JUMPF_abs              $AAEA
  $AADC  AC BD A5                   CALL_abs               $A5BD (any_neighbor_has_room) {bytecode}
  $AADF  D8 EA AA                   JUMPF_abs              $AAEA
  $AAE2  AC 23 A9                   CALL_abs               $A923 (find_retreat_prefecture) {bytecode}
  $AAE5  AC B0 A8                   CALL_abs               $A8B0 (split_army_by_stat) {bytecode}
  $AAE8  41                         LOADL_qimm   ; inline operand = 1
  $AAE9  CF                         RETURN
 >$AAEA  40                         LOADL_qimm   ; inline operand = 0
  $AAEB  CF                         RETURN

; ============================================================
; sub $AAEC   (frame_off=-2, body @ $AAF1)
; ============================================================
  $AAF1  0C                         LOADL_quick   ; inline operand = 12
  $AAF2  D6 FC AA                   JUMP_abs               $AAFC
 >$AAF5  3B                         PUSH_quick   ; inline operand = 11
  $AAF6  0B                         LOADL_quick   ; inline operand = 11
  $AAF7  72                         ADD_qimm   ; inline operand = 2
  $AAF8  B0                         DEREF
  $AAF9  B1                         POPSTORE
  $AAFA  0B                         LOADL_quick   ; inline operand = 11
  $AAFB  72                         ADD_qimm   ; inline operand = 2
 >$AAFC  2B                         STORE_quick   ; inline operand = 11
  $AAFD  0B                         LOADL_quick   ; inline operand = 11
  $AAFE  B0                         DEREF
  $AAFF  D7 F5 AA                   JUMPT_abs              $AAF5
  $AB02  CF                         RETURN

; ============================================================
; sub $AB03   (frame_off=-8, body @ $AB08)
; ============================================================
  $AB08  8A F6 7B                   LOADL_imm2             $7BF6 (siege_escape_list)
  $AB0B  D6 46 AB                   JUMP_abs               $AB46
 >$AB0E  65                         PUSH_qimm   ; inline operand = 5
  $AB0F  E9 97 DC 02                CALL_abs_imm1          $DC97 (roll_percent) {bytecode}, $02
  $AB13  D8 44 AB                   JUMPF_abs              $AB44
  $AB16  3A                         PUSH_quick   ; inline operand = 10
  $AB17  E9 EC AA 02                CALL_abs_imm1          $AAEC (list_shift_remove) {bytecode}, $02
  $AB1B  AC 15 CF                   CALL_abs               $CF15 (msgbox_de5c) {bytecode}
  $AB1E  38                         PUSH_quick   ; inline operand = 8
  $AB1F  E9 B8 D1 02                CALL_abs_imm1          $D1B8 (load_char_record) {bytecode}, $02
  $AB23  B3                         PUSHL
  $AB24  8E 80 BB                   PUSH_imm2              $BB80 (msg_c2_wascaptured_c0)
  $AB27  E9 35 CF 04                CALL_abs_imm1          $CF35 (draw_titled_de64) {bytecode}, $04
  $AB2B  61                         PUSH_qimm   ; inline operand = 1
  $AB2C  E9 5A D6 02                CALL_abs_imm1          $D65A (delay_abortable) {bytecode}, $02
  $AB30  8D 40                      BYTE_PUSH_imm1         +64
  $AB32  38                         PUSH_quick   ; inline operand = 8
  $AB33  8E D6 AC                   PUSH_imm2              $ACD6
  $AB36  8E F0 00                   PUSH_imm2              $00F0
  $AB39  62                         PUSH_qimm   ; inline operand = 2
  $AB3A  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $AB3E  72                         ADD_qimm   ; inline operand = 2
  $AB3F  B4                         POPR
  $AB40  B3                         PUSHL
  $AB41  D3                         BYTE_DEREF
  $AB42  DB                         OR
  $AB43  D4                         BYTE_POPSTORE
 >$AB44  0A                         LOADL_quick   ; inline operand = 10
  $AB45  72                         ADD_qimm   ; inline operand = 2
 >$AB46  2A                         STORE_quick   ; inline operand = 10
  $AB47  0A                         LOADL_quick   ; inline operand = 10
  $AB48  B0                         DEREF
  $AB49  28                         STORE_quick   ; inline operand = 8
  $AB4A  D7 0E AB                   JUMPT_abs              $AB0E
  $AB4D  8A 3E 7C                   LOADL_imm2             $7C3E
  $AB50  29                         STORE_quick   ; inline operand = 9
  $AB51  8E FC D2                   PUSH_imm2              $D2FC (deref_word)
  $AB54  8E 47 79                   PUSH_imm2              $7947 (officer_list_buf)
  $AB57  AA F0 7B                   PUSH_abs               $7BF0 (siege_attacker)
  $AB5A  E9 5B D4 06                CALL_abs_imm1          $D45B (build_officer_list) {bytecode}, $06
  $AB5E  8A 47 79                   LOADL_imm2             $7947 (officer_list_buf)
  $AB61  D6 88 AB                   JUMP_abs               $AB88
 >$AB64  8A F6 7B                   LOADL_imm2             $7BF6 (siege_escape_list)
  $AB67  D6 73 AB                   JUMP_abs               $AB73
 >$AB6A  0A                         LOADL_quick   ; inline operand = 10
  $AB6B  B0                         DEREF
  $AB6C  18                         LOADR_quick   ; inline operand = 8
  $AB6D  C0                         CMPEQ
  $AB6E  D7 79 AB                   JUMPT_abs              $AB79
  $AB71  0A                         LOADL_quick   ; inline operand = 10
  $AB72  72                         ADD_qimm   ; inline operand = 2
 >$AB73  2A                         STORE_quick   ; inline operand = 10
  $AB74  0A                         LOADL_quick   ; inline operand = 10
  $AB75  B0                         DEREF
  $AB76  D7 6A AB                   JUMPT_abs              $AB6A
 >$AB79  0A                         LOADL_quick   ; inline operand = 10
  $AB7A  B0                         DEREF
  $AB7B  D7 86 AB                   JUMPT_abs              $AB86
  $AB7E  09                         LOADL_quick   ; inline operand = 9
  $AB7F  72                         ADD_qimm   ; inline operand = 2
  $AB80  29                         STORE_quick   ; inline operand = 9
  $AB81  8F FE                      BYTE_ADD_imm1          -2
  $AB83  B3                         PUSHL
  $AB84  08                         LOADL_quick   ; inline operand = 8
  $AB85  B1                         POPSTORE
 >$AB86  0B                         LOADL_quick   ; inline operand = 11
  $AB87  72                         ADD_qimm   ; inline operand = 2
 >$AB88  2B                         STORE_quick   ; inline operand = 11
  $AB89  0B                         LOADL_quick   ; inline operand = 11
  $AB8A  B0                         DEREF
  $AB8B  28                         STORE_quick   ; inline operand = 8
  $AB8C  D7 64 AB                   JUMPT_abs              $AB64
  $AB8F  39                         PUSH_quick   ; inline operand = 9
  $AB90  40                         LOADL_qimm   ; inline operand = 0
  $AB91  B1                         POPSTORE
  $AB92  CF                         RETURN

; ============================================================
; sub $AB93   (frame_off=-8, body @ $AB98)
; ============================================================
  $AB98  A4 EC 7B                   LOADL_abs              $7BEC (cell_flags)
  $AB9B  73                         ADD_qimm   ; inline operand = 3
  $AB9C  B0                         DEREF
  $AB9D  28                         STORE_quick   ; inline operand = 8
  $AB9E  A4 EC 7B                   LOADL_abs              $7BEC (cell_flags)
  $ABA1  73                         ADD_qimm   ; inline operand = 3
  $ABA2  B0                         DEREF
  $ABA3  74                         ADD_qimm   ; inline operand = 4
  $ABA4  D3                         BYTE_DEREF
  $ABA5  8B 18                      BYTE_LOADR_imm1        +24
  $ABA7  B5                         MULT
  $ABA8  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $ABAB  BB                         ADD
  $ABAC  2B                         STORE_quick   ; inline operand = 11
  $ABAD  38                         PUSH_quick   ; inline operand = 8
  $ABAE  A5 F5 7B                   BYTE_LOADL_abs         $7BF5 (siege_target_idx)
  $ABB1  8B 18                      BYTE_LOADR_imm1        +24
  $ABB3  B5                         MULT
  $ABB4  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $ABB7  BB                         ADD
  $ABB8  B3                         PUSHL
  $ABB9  3B                         PUSH_quick   ; inline operand = 11
  $ABBA  E9 A6 D9 06                CALL_abs_imm1          $D9A6 (list_relink_u0_i0) {bytecode}, $06
  $ABBE  64                         PUSH_qimm   ; inline operand = 4
  $ABBF  38                         PUSH_quick   ; inline operand = 8
  $ABC0  8E D6 AC                   PUSH_imm2              $ACD6
  $ABC3  8E F0 00                   PUSH_imm2              $00F0
  $ABC6  62                         PUSH_qimm   ; inline operand = 2
  $ABC7  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $ABCB  72                         ADD_qimm   ; inline operand = 2
  $ABCC  B4                         POPR
  $ABCD  B3                         PUSHL
  $ABCE  D3                         BYTE_DEREF
  $ABCF  DB                         OR
  $ABD0  D4                         BYTE_POPSTORE
  $ABD1  AA F0 7B                   PUSH_abs               $7BF0 (siege_attacker)
  $ABD4  E9 14 D0 02                CALL_abs_imm1          $D014 (list_count) {bytecode}, $02
  $ABD8  D7 E0 AB                   JUMPT_abs              $ABE0
  $ABDB  40                         LOADL_qimm   ; inline operand = 0
  $ABDC  A8 F6 7B                   STORE_abs              $7BF6 (siege_escape_list)
  $ABDF  CF                         RETURN
 >$ABE0  8A F6 7B                   LOADL_imm2             $7BF6 (siege_escape_list)
  $ABE3  29                         STORE_quick   ; inline operand = 9
  $ABE4  60                         PUSH_qimm   ; inline operand = 0
  $ABE5  8D 46                      BYTE_PUSH_imm1         +70
  $ABE7  8E B6 7A                   PUSH_imm2              $7AB6
  $ABEA  E9 5C DD 06                CALL_abs_imm1          $DD5C {native}, $06
  $ABEE  AC F5 CE                   CALL_abs               $CEF5 (msgbox_de54) {bytecode}
  $ABF1  A5 F4 7B                   BYTE_LOADL_abs         $7BF4 (siege_reinforce)
  $ABF4  D1                         DEC
  $ABF5  B3                         PUSHL
  $ABF6  8D 27                      BYTE_PUSH_imm1         +39
  $ABF8  39                         PUSH_quick   ; inline operand = 9
  $ABF9  AA F0 7B                   PUSH_abs               $7BF0 (siege_attacker)
  $ABFC  8E 99 BB                   PUSH_imm2              $BB99 (msg_take_who_with_you)
  $ABFF  E9 5C 8E 0A                CALL_abs_imm1          $8E5C {native}, $0A
  $AC03  2A                         STORE_quick   ; inline operand = 10
  $AC04  0A                         LOADL_quick   ; inline operand = 10
  $AC05  D2                         LSHIFT1
  $AC06  19                         LOADR_quick   ; inline operand = 9
  $AC07  BB                         ADD
  $AC08  B3                         PUSHL
  $AC09  40                         LOADL_qimm   ; inline operand = 0
  $AC0A  B1                         POPSTORE
  $AC0B  CF                         RETURN

; ============================================================
; sub $AC0C   (frame_off=-27, body @ $AC11)
; ============================================================
  $AC11  DE EC FF                   LEAL_far               $FFEC
  $AC14  B3                         PUSHL
  $AC15  AA F0 7B                   PUSH_abs               $7BF0 (siege_attacker)
  $AC18  8E 4F A0                   PUSH_imm2              $A04F
  $AC1B  8E F0 00                   PUSH_imm2              $00F0
  $AC1E  62                         PUSH_qimm   ; inline operand = 2
  $AC1F  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
  $AC23  AC F5 CE                   CALL_abs               $CEF5 (msgbox_de54) {bytecode}
  $AC26  8E B0 BB                   PUSH_imm2              $BBB0 (msg_go_where)
  $AC29  E9 8B CF 02                CALL_abs_imm1          $CF8B (draw_label_de6c) {bytecode}, $02
  $AC2D  A4 F0 7B                   LOADL_abs              $7BF0 (siege_attacker)
  $AC30  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $AC33  BC                         SUB
  $AC34  8B 18                      BYTE_LOADR_imm1        +24
  $AC36  B8                         UDIV
  $AC37  8B 1B                      BYTE_LOADR_imm1        +27
  $AC39  B5                         MULT
  $AC3A  8C EC 97                   LOADR_imm2             $97EC
  $AC3D  BB                         ADD
  $AC3E  85 E5                      STORE_near             $E5
  $AC40  62                         PUSH_qimm   ; inline operand = 2
  $AC41  DE EA FF                   LEAL_far               $FFEA
  $AC44  B3                         PUSHL
  $AC45  81 E5                      LOADL_near             $E5
  $AC47  7C                         ADD_qimm   ; inline operand = 12
  $AC48  B3                         PUSHL
  $AC49  8E FB 00                   PUSH_imm2              $00FB
  $AC4C  61                         PUSH_qimm   ; inline operand = 1
  $AC4D  E9 DC F2 0A                CALL_abs_imm1          $F2DC (memcpy_banked) {native}, $0A
  $AC51  A0 EA FF                   BYTE_LOADL_far         $FFEA
  $AC54  8F FE                      BYTE_ADD_imm1          -2
  $AC56  2A                         STORE_quick   ; inline operand = 10
  $AC57  A0 EB FF                   BYTE_LOADL_far         $FFEB
  $AC5A  8F FD                      BYTE_ADD_imm1          -3
  $AC5C  29                         STORE_quick   ; inline operand = 9
  $AC5D  40                         LOADL_qimm   ; inline operand = 0
  $AC5E  27                         STORE_quick   ; inline operand = 7
 >$AC5F  40                         LOADL_qimm   ; inline operand = 0
  $AC60  28                         STORE_quick   ; inline operand = 8
 >$AC61  8E A0 00                   PUSH_imm2              $00A0
  $AC64  42                         LOADL_qimm   ; inline operand = 2
  $AC65  CD                         SWAP
  $AC66  07                         LOADL_quick   ; inline operand = 7
  $AC67  DC                         XOR
  $AC68  27                         STORE_quick   ; inline operand = 7
  $AC69  B3                         PUSHL
  $AC6A  09                         LOADL_quick   ; inline operand = 9
  $AC6B  73                         ADD_qimm   ; inline operand = 3
  $AC6C  53                         LOADR_qimm   ; inline operand = 3
  $AC6D  BD                         LSHIFT
  $AC6E  73                         ADD_qimm   ; inline operand = 3
  $AC6F  B3                         PUSHL
  $AC70  0A                         LOADL_quick   ; inline operand = 10
  $AC71  72                         ADD_qimm   ; inline operand = 2
  $AC72  53                         LOADR_qimm   ; inline operand = 3
  $AC73  BD                         LSHIFT
  $AC74  74                         ADD_qimm   ; inline operand = 4
  $AC75  B3                         PUSHL
  $AC76  60                         PUSH_qimm   ; inline operand = 0
  $AC77  69                         PUSH_qimm   ; inline operand = 9
  $AC78  E9 3F EE 0C                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0C
  $AC7C  63                         PUSH_qimm   ; inline operand = 3
  $AC7D  E9 37 D6 02                CALL_abs_imm1          $D637 (wait_frames) {bytecode}, $02
  $AC81  38                         PUSH_quick   ; inline operand = 8
  $AC82  6A                         PUSH_qimm   ; inline operand = 10
  $AC83  E9 0D CC 04                CALL_abs_imm1          $CC0D (read_input_repeat) {bytecode}, $04
  $AC87  28                         STORE_quick   ; inline operand = 8
  $AC88  D9 07 00 00 00 A9 AC 01 00 CB AC 02 ... SWITCH_noncontig       count=7   ; .table 7 (key,target) + default (noncontiguous); SWITCH 0=>$ACA9 1=>$ACCB 2=>$ACB3 16=>$ACEE 32=>$ACFE 64=>$AD0E 128=>$AD1E default=>$AC61
 >$ACA9  40                         LOADL_qimm   ; inline operand = 0
  $ACAA  A8 D0 79                   STORE_abs              $79D0 (input_repeat_active)
  $ACAD  A8 CE 79                   STORE_abs              $79CE (input_repeat_mode)
  $ACB0  D6 61 AC                   JUMP_abs               $AC61
 >$ACB3  89 FF                      BYTE_LOADL_imm1        -1
  $ACB5  2B                         STORE_quick   ; inline operand = 11
 >$ACB6  60                         PUSH_qimm   ; inline operand = 0
  $ACB7  60                         PUSH_qimm   ; inline operand = 0
  $ACB8  8E F8 00                   PUSH_imm2              $00F8
  $ACBB  60                         PUSH_qimm   ; inline operand = 0
  $ACBC  60                         PUSH_qimm   ; inline operand = 0
  $ACBD  69                         PUSH_qimm   ; inline operand = 9
  $ACBE  E9 3F EE 0C                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0C
  $ACC2  0B                         LOADL_quick   ; inline operand = 11
  $ACC3  8B FF                      BYTE_LOADR_imm1        -1
  $ACC5  C0                         CMPEQ
  $ACC6  D8 2E AD                   JUMPF_abs              $AD2E
  $ACC9  40                         LOADL_qimm   ; inline operand = 0
  $ACCA  CF                         RETURN
 >$ACCB  61                         PUSH_qimm   ; inline operand = 1
  $ACCC  DE E9 FF                   LEAL_far               $FFE9
  $ACCF  B3                         PUSHL
  $ACD0  09                         LOADL_quick   ; inline operand = 9
  $ACD1  8B 1C                      BYTE_LOADR_imm1        +28
  $ACD3  B5                         MULT
  $ACD4  1A                         LOADR_quick   ; inline operand = 10
  $ACD5  BB                         ADD
  $ACD6  8C 40 9D                   LOADR_imm2             $9D40
  $ACD9  BB                         ADD
  $ACDA  B3                         PUSHL
  $ACDB  8E FB 00                   PUSH_imm2              $00FB
  $ACDE  61                         PUSH_qimm   ; inline operand = 1
  $ACDF  E9 DC F2 0A                CALL_abs_imm1          $F2DC (memcpy_banked) {native}, $0A
  $ACE3  A0 E9 FF                   BYTE_LOADL_far         $FFE9
  $ACE6  2B                         STORE_quick   ; inline operand = 11
  $ACE7  0B                         LOADL_quick   ; inline operand = 11
  $ACE8  D7 B6 AC                   JUMPT_abs              $ACB6
  $ACEB  D6 61 AC                   JUMP_abs               $AC61
 >$ACEE  41                         LOADL_qimm   ; inline operand = 1
  $ACEF  A8 CE 79                   STORE_abs              $79CE (input_repeat_mode)
  $ACF2  09                         LOADL_quick   ; inline operand = 9
  $ACF3  50                         LOADR_qimm   ; inline operand = 0
  $ACF4  C8                         UCMPGT
  $ACF5  D8 61 AC                   JUMPF_abs              $AC61
  $ACF8  09                         LOADL_quick   ; inline operand = 9
  $ACF9  D1                         DEC
 >$ACFA  29                         STORE_quick   ; inline operand = 9
  $ACFB  D6 61 AC                   JUMP_abs               $AC61
 >$ACFE  41                         LOADL_qimm   ; inline operand = 1
  $ACFF  A8 CE 79                   STORE_abs              $79CE (input_repeat_mode)
  $AD02  09                         LOADL_quick   ; inline operand = 9
  $AD03  8B 10                      BYTE_LOADR_imm1        +16
  $AD05  C6                         UCMPLT
  $AD06  D8 61 AC                   JUMPF_abs              $AC61
  $AD09  09                         LOADL_quick   ; inline operand = 9
  $AD0A  D0                         INC
  $AD0B  D6 FA AC                   JUMP_abs               $ACFA
 >$AD0E  41                         LOADL_qimm   ; inline operand = 1
  $AD0F  A8 CE 79                   STORE_abs              $79CE (input_repeat_mode)
  $AD12  0A                         LOADL_quick   ; inline operand = 10
  $AD13  50                         LOADR_qimm   ; inline operand = 0
  $AD14  C8                         UCMPGT
  $AD15  D8 61 AC                   JUMPF_abs              $AC61
  $AD18  0A                         LOADL_quick   ; inline operand = 10
  $AD19  D1                         DEC
 >$AD1A  2A                         STORE_quick   ; inline operand = 10
  $AD1B  D6 61 AC                   JUMP_abs               $AC61
 >$AD1E  41                         LOADL_qimm   ; inline operand = 1
  $AD1F  A8 CE 79                   STORE_abs              $79CE (input_repeat_mode)
  $AD22  0A                         LOADL_quick   ; inline operand = 10
  $AD23  8B 1B                      BYTE_LOADR_imm1        +27
  $AD25  C6                         UCMPLT
  $AD26  D8 61 AC                   JUMPF_abs              $AC61
  $AD29  0A                         LOADL_quick   ; inline operand = 10
  $AD2A  D0                         INC
  $AD2B  D6 1A AD                   JUMP_abs               $AD1A
 >$AD2E  0B                         LOADL_quick   ; inline operand = 11
  $AD2F  D1                         DEC
  $AD30  A9 F5 7B                   BYTE_STORE_abs         $7BF5 (siege_target_idx)
  $AD33  DE EC FF                   LEAL_far               $FFEC
  $AD36  D6 46 AD                   JUMP_abs               $AD46
 >$AD39  A5 F5 7B                   BYTE_LOADL_abs         $7BF5 (siege_target_idx)
  $AD3C  B3                         PUSHL
  $AD3D  06                         LOADL_quick   ; inline operand = 6
  $AD3E  D3                         BYTE_DEREF
  $AD3F  B4                         POPR
  $AD40  C0                         CMPEQ
  $AD41  D7 50 AD                   JUMPT_abs              $AD50
  $AD44  06                         LOADL_quick   ; inline operand = 6
  $AD45  D0                         INC
 >$AD46  26                         STORE_quick   ; inline operand = 6
  $AD47  06                         LOADL_quick   ; inline operand = 6
  $AD48  D3                         BYTE_DEREF
  $AD49  8C FF 00                   LOADR_imm2             $00FF
  $AD4C  C1                         CMPNE
  $AD4D  D7 39 AD                   JUMPT_abs              $AD39
 >$AD50  06                         LOADL_quick   ; inline operand = 6
  $AD51  D3                         BYTE_DEREF
  $AD52  8C FF 00                   LOADR_imm2             $00FF
  $AD55  C0                         CMPEQ
  $AD56  D7 5F AC                   JUMPT_abs              $AC5F
  $AD59  A5 F5 7B                   BYTE_LOADL_abs         $7BF5 (siege_target_idx)
  $AD5C  8B 18                      BYTE_LOADR_imm1        +24
  $AD5E  B5                         MULT
  $AD5F  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $AD62  BB                         ADD
  $AD63  85 E7                      STORE_near             $E7
  $AD65  87 E7                      PUSH_near              $E7
  $AD67  E9 83 A5 02                CALL_abs_imm1          $A583 (prefecture_free_slots) {bytecode}, $02
  $AD6B  A9 F4 7B                   BYTE_STORE_abs         $7BF4 (siege_reinforce)
  $AD6E  A5 F4 7B                   BYTE_LOADL_abs         $7BF4 (siege_reinforce)
  $AD71  50                         LOADR_qimm   ; inline operand = 0
  $AD72  C8                         UCMPGT
  $AD73  D8 5F AC                   JUMPF_abs              $AC5F
  $AD76  41                         LOADL_qimm   ; inline operand = 1
  $AD77  CF                         RETURN

; ============================================================
; sub $AD78   (frame_off=-4, body @ $AD7D)
; ============================================================
  $AD7D  61                         PUSH_qimm   ; inline operand = 1
  $AD7E  AA 88 7C                   PUSH_abs               $7C88 (siege_sprite_b)
  $AD81  AA 86 7C                   PUSH_abs               $7C86 (siege_sprite_a)
  $AD84  69                         PUSH_qimm   ; inline operand = 9
  $AD85  8D 12                      BYTE_PUSH_imm1         +18
  $AD87  67                         PUSH_qimm   ; inline operand = 7
  $AD88  67                         PUSH_qimm   ; inline operand = 7
  $AD89  8D 18                      BYTE_PUSH_imm1         +24
  $AD8B  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $AD8F  60                         PUSH_qimm   ; inline operand = 0
  $AD90  60                         PUSH_qimm   ; inline operand = 0
  $AD91  69                         PUSH_qimm   ; inline operand = 9
  $AD92  8D 12                      BYTE_PUSH_imm1         +18
  $AD94  67                         PUSH_qimm   ; inline operand = 7
  $AD95  67                         PUSH_qimm   ; inline operand = 7
  $AD96  67                         PUSH_qimm   ; inline operand = 7
  $AD97  E9 3F EE 0E                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0E
  $AD9B  62                         PUSH_qimm   ; inline operand = 2
  $AD9C  64                         PUSH_qimm   ; inline operand = 4
  $AD9D  E9 3F EE 04                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $04
  $ADA1  B3                         PUSHL
  $ADA2  60                         PUSH_qimm   ; inline operand = 0
  $ADA3  8E BA BB                   PUSH_imm2              $BBBA
  $ADA6  69                         PUSH_qimm   ; inline operand = 9
  $ADA7  8D 12                      BYTE_PUSH_imm1         +18
  $ADA9  67                         PUSH_qimm   ; inline operand = 7
  $ADAA  67                         PUSH_qimm   ; inline operand = 7
  $ADAB  68                         PUSH_qimm   ; inline operand = 8
  $ADAC  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $ADB0  A4 EC 7B                   LOADL_abs              $7BEC (cell_flags)
  $ADB3  D3                         BYTE_DEREF
  $ADB4  D0                         INC
  $ADB5  B3                         PUSHL
  $ADB6  A4 EE 7B                   LOADL_abs              $7BEE (siege_defender)
  $ADB9  D3                         BYTE_DEREF
  $ADBA  D0                         INC
  $ADBB  B3                         PUSHL
  $ADBC  8E 5C BC                   PUSH_imm2              $BC5C
  $ADBF  E9 87 C6 06                CALL_abs_imm1          $C687 (draw_format) {bytecode}, $06
  $ADC3  A4 EC 7B                   LOADL_abs              $7BEC (cell_flags)
  $ADC6  75                         ADD_qimm   ; inline operand = 5
  $ADC7  B0                         DEREF
  $ADC8  B3                         PUSHL
  $ADC9  A4 EE 7B                   LOADL_abs              $7BEE (siege_defender)
  $ADCC  75                         ADD_qimm   ; inline operand = 5
  $ADCD  B0                         DEREF
  $ADCE  B3                         PUSHL
  $ADCF  8E 7E BC                   PUSH_imm2              $BC7E
  $ADD2  E9 87 C6 06                CALL_abs_imm1          $C687 (draw_format) {bytecode}, $06
  $ADD6  60                         PUSH_qimm   ; inline operand = 0
  $ADD7  61                         PUSH_qimm   ; inline operand = 1
  $ADD8  8E 4A AC                   PUSH_imm2              $AC4A
  $ADDB  8E F0 00                   PUSH_imm2              $00F0
  $ADDE  62                         PUSH_qimm   ; inline operand = 2
  $ADDF  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
  $ADE3  B3                         PUSHL
  $ADE4  61                         PUSH_qimm   ; inline operand = 1
  $ADE5  60                         PUSH_qimm   ; inline operand = 0
  $ADE6  8E 4A AC                   PUSH_imm2              $AC4A
  $ADE9  8E F0 00                   PUSH_imm2              $00F0
  $ADEC  62                         PUSH_qimm   ; inline operand = 2
  $ADED  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
  $ADF1  B3                         PUSHL
  $ADF2  8E A1 BC                   PUSH_imm2              $BCA1 (msg_heroes)
  $ADF5  E9 87 C6 06                CALL_abs_imm1          $C687 (draw_format) {bytecode}, $06
  $ADF9  AA F0 7B                   PUSH_abs               $7BF0 (siege_attacker)
  $ADFC  E9 35 D0 02                CALL_abs_imm1          $D035 (list_sum_field16) {bytecode}, $02
  $AE00  B3                         PUSHL
  $AE01  61                         PUSH_qimm   ; inline operand = 1
  $AE02  60                         PUSH_qimm   ; inline operand = 0
  $AE03  8E 95 AC                   PUSH_imm2              $AC95
  $AE06  8E F0 00                   PUSH_imm2              $00F0
  $AE09  62                         PUSH_qimm   ; inline operand = 2
  $AE0A  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
  $AE0E  B3                         PUSHL
  $AE0F  8E C6 BC                   PUSH_imm2              $BCC6
  $AE12  E9 87 C6 06                CALL_abs_imm1          $C687 (draw_format) {bytecode}, $06
  $AE16  CF                         RETURN

; ============================================================
; sub $AE17   (frame_off=-65, body @ $AE1C)
; ============================================================
  $AE1C  AA F0 7B                   PUSH_abs               $7BF0 (siege_attacker)
  $AE1F  E9 FD CF 02                CALL_abs_imm1          $CFFD (subordinate_field3) {bytecode}, $02
  $AE23  8B 12                      BYTE_LOADR_imm1        +18
  $AE25  B5                         MULT
  $AE26  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $AE29  BB                         ADD
  $AE2A  B3                         PUSHL
  $AE2B  E9 B8 D1 02                CALL_abs_imm1          $D1B8 (load_char_record) {bytecode}, $02
  $AE2F  B3                         PUSHL
  $AE30  DE F0 FF                   LEAL_far               $FFF0
  $AE33  B3                         PUSHL
  $AE34  E9 7F DD 04                CALL_abs_imm1          $DD7F {native}, $04
  $AE38  A4 EC 7B                   LOADL_abs              $7BEC (cell_flags)
  $AE3B  73                         ADD_qimm   ; inline operand = 3
  $AE3C  B0                         DEREF
  $AE3D  85 C3                      STORE_near             $C3
  $AE3F  8E EC BC                   PUSH_imm2              $BCEC (msg_what_should_we_do)
  $AE42  DE C5 FF                   LEAL_far               $FFC5
  $AE45  B3                         PUSHL
  $AE46  E9 7F DD 04                CALL_abs_imm1          $DD7F {native}, $04
  $AE4A  41                         LOADL_qimm   ; inline operand = 1
  $AE4B  85 BF                      STORE_near             $BF
  $AE4D  A4 DA 77                   LOADL_abs              $77DA (status_active)
  $AE50  D7 67 AE                   JUMPT_abs              $AE67
  $AE53  A4 06 7A                   LOADL_abs              $7A06 (palette_loaded)
  $AE56  D8 5C AE                   JUMPF_abs              $AE5C
  $AE59  AC F2 D6                   CALL_abs               $D6F2 (fade_out) {bytecode}
 >$AE5C  8E 05 AD                   PUSH_imm2              $AD05
  $AE5F  8E F0 00                   PUSH_imm2              $00F0
  $AE62  62                         PUSH_qimm   ; inline operand = 2
  $AE63  E9 18 C1 06                CALL_abs_imm1          $C118 (call_in_bank) {native}, $06
 >$AE67  8E A2 00                   PUSH_imm2              $00A2
  $AE6A  8E 7C A7                   PUSH_imm2              $A77C
  $AE6D  8E F0 00                   PUSH_imm2              $00F0
  $AE70  62                         PUSH_qimm   ; inline operand = 2
  $AE71  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $AE75  A8 86 7C                   STORE_abs              $7C86 (siege_sprite_a)
  $AE78  8E A2 00                   PUSH_imm2              $00A2
  $AE7B  8E 7C A7                   PUSH_imm2              $A77C
  $AE7E  8E F0 00                   PUSH_imm2              $00F0
  $AE81  62                         PUSH_qimm   ; inline operand = 2
  $AE82  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $AE86  A8 88 7C                   STORE_abs              $7C88 (siege_sprite_b)
  $AE89  AC 15 CF                   CALL_abs               $CF15 (msgbox_de5c) {bytecode}
 >$AE8C  87 C3                      PUSH_near              $C3
  $AE8E  A4 EC 7B                   LOADL_abs              $7BEC (cell_flags)
  $AE91  D3                         BYTE_DEREF
  $AE92  8B 18                      BYTE_LOADR_imm1        +24
  $AE94  B5                         MULT
  $AE95  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $AE98  BB                         ADD
  $AE99  B3                         PUSHL
  $AE9A  81 C3                      LOADL_near             $C3
  $AE9C  74                         ADD_qimm   ; inline operand = 4
  $AE9D  D3                         BYTE_DEREF
  $AE9E  8B 18                      BYTE_LOADR_imm1        +24
  $AEA0  B5                         MULT
  $AEA1  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $AEA4  BB                         ADD
  $AEA5  B3                         PUSHL
  $AEA6  E9 A6 D9 06                CALL_abs_imm1          $D9A6 (list_relink_u0_i0) {bytecode}, $06
  $AEAA  8E FB 00                   PUSH_imm2              $00FB
  $AEAD  87 C3                      PUSH_near              $C3
  $AEAF  8E D6 AC                   PUSH_imm2              $ACD6
  $AEB2  8E F0 00                   PUSH_imm2              $00F0
  $AEB5  62                         PUSH_qimm   ; inline operand = 2
  $AEB6  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $AEBA  72                         ADD_qimm   ; inline operand = 2
  $AEBB  B4                         POPR
  $AEBC  B3                         PUSHL
  $AEBD  D3                         BYTE_DEREF
  $AEBE  DA                         AND
  $AEBF  D4                         BYTE_POPSTORE
  $AEC0  81 BF                      LOADL_near             $BF
  $AEC2  51                         LOADR_qimm   ; inline operand = 1
  $AEC3  C0                         CMPEQ
  $AEC4  D8 EF AE                   JUMPF_abs              $AEEF
  $AEC7  AC 78 AD                   CALL_abs               $AD78 (draw_battle_totals) {bytecode}
  $AECA  AC 15 CF                   CALL_abs               $CF15 (msgbox_de5c) {bytecode}
  $AECD  A4 EE 7B                   LOADL_abs              $7BEE (siege_defender)
  $AED0  73                         ADD_qimm   ; inline operand = 3
  $AED1  B0                         DEREF
  $AED2  73                         ADD_qimm   ; inline operand = 3
  $AED3  D3                         BYTE_DEREF
  $AED4  8B 12                      BYTE_LOADR_imm1        +18
  $AED6  B5                         MULT
  $AED7  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $AEDA  BB                         ADD
  $AEDB  B3                         PUSHL
  $AEDC  E9 B8 D1 02                CALL_abs_imm1          $D1B8 (load_char_record) {bytecode}, $02
  $AEE0  B3                         PUSHL
  $AEE1  DE F0 FF                   LEAL_far               $FFF0
  $AEE4  B3                         PUSHL
  $AEE5  8E FF BC                   PUSH_imm2              $BCFF (msg_brother_s_menhave_attacked)
  $AEE8  E9 35 CF 06                CALL_abs_imm1          $CF35 (draw_titled_de64) {bytecode}, $06
  $AEEC  40                         LOADL_qimm   ; inline operand = 0
  $AEED  85 BF                      STORE_near             $BF
 >$AEEF  60                         PUSH_qimm   ; inline operand = 0
  $AEF0  60                         PUSH_qimm   ; inline operand = 0
  $AEF1  63                         PUSH_qimm   ; inline operand = 3
  $AEF2  8D 1C                      BYTE_PUSH_imm1         +28
  $AEF4  8D 18                      BYTE_PUSH_imm1         +24
  $AEF6  62                         PUSH_qimm   ; inline operand = 2
  $AEF7  67                         PUSH_qimm   ; inline operand = 7
  $AEF8  E9 3F EE 0E                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0E
  $AEFC  8E 25 BD                   PUSH_imm2              $BD25 (msg_fight_2_flee)
  $AEFF  E9 8B CF 02                CALL_abs_imm1          $CF8B (draw_label_de6c) {bytecode}, $02
  $AF03  DE C5 FF                   LEAL_far               $FFC5
  $AF06  B3                         PUSHL
  $AF07  E9 8B CF 02                CALL_abs_imm1          $CF8B (draw_label_de6c) {bytecode}, $02
  $AF0B  61                         PUSH_qimm   ; inline operand = 1
  $AF0C  60                         PUSH_qimm   ; inline operand = 0
  $AF0D  69                         PUSH_qimm   ; inline operand = 9
  $AF0E  8D 19                      BYTE_PUSH_imm1         +25
  $AF10  63                         PUSH_qimm   ; inline operand = 3
  $AF11  62                         PUSH_qimm   ; inline operand = 2
  $AF12  8E 86 A4                   PUSH_imm2              $A486
  $AF15  8E F0 00                   PUSH_imm2              $00F0
  $AF18  62                         PUSH_qimm   ; inline operand = 2
  $AF19  E9 18 C1 12                CALL_abs_imm1          $C118 (call_in_bank) {native}, $12
  $AF1D  23                         STORE_quick   ; inline operand = 3
  $AF1E  03                         LOADL_quick   ; inline operand = 3
  $AF1F  8B FF                      BYTE_LOADR_imm1        -1
  $AF21  C0                         CMPEQ
  $AF22  D8 50 AF                   JUMPF_abs              $AF50
  $AF25  61                         PUSH_qimm   ; inline operand = 1
  $AF26  AA 88 7C                   PUSH_abs               $7C88 (siege_sprite_b)
  $AF29  AA 86 7C                   PUSH_abs               $7C86 (siege_sprite_a)
  $AF2C  69                         PUSH_qimm   ; inline operand = 9
  $AF2D  8D 12                      BYTE_PUSH_imm1         +18
  $AF2F  67                         PUSH_qimm   ; inline operand = 7
  $AF30  67                         PUSH_qimm   ; inline operand = 7
  $AF31  68                         PUSH_qimm   ; inline operand = 8
  $AF32  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $AF36  41                         LOADL_qimm   ; inline operand = 1
  $AF37  85 BF                      STORE_near             $BF
  $AF39  60                         PUSH_qimm   ; inline operand = 0
  $AF3A  60                         PUSH_qimm   ; inline operand = 0
  $AF3B  63                         PUSH_qimm   ; inline operand = 3
  $AF3C  8D 1C                      BYTE_PUSH_imm1         +28
  $AF3E  8D 18                      BYTE_PUSH_imm1         +24
  $AF40  62                         PUSH_qimm   ; inline operand = 2
  $AF41  67                         PUSH_qimm   ; inline operand = 7
  $AF42  E9 3F EE 0E                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0E
 >$AF46  8D 19                      BYTE_PUSH_imm1         +25
  $AF48  68                         PUSH_qimm   ; inline operand = 8
  $AF49  E9 E9 82 04                CALL_abs_imm1          $82E9 {native}, $04
  $AF4D  D6 8C AE                   JUMP_abs               $AE8C
 >$AF50  03                         LOADL_quick   ; inline operand = 3
  $AF51  51                         LOADR_qimm   ; inline operand = 1
  $AF52  C0                         CMPEQ
  $AF53  D8 6A AF                   JUMPF_abs              $AF6A
  $AF56  40                         LOADL_qimm   ; inline operand = 0
 >$AF57  85 C1                      STORE_near             $C1
  $AF59  AA 86 7C                   PUSH_abs               $7C86 (siege_sprite_a)
  $AF5C  8E 9B A7                   PUSH_imm2              $A79B
  $AF5F  8E F0 00                   PUSH_imm2              $00F0
  $AF62  62                         PUSH_qimm   ; inline operand = 2
  $AF63  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $AF67  81 C1                      LOADL_near             $C1
  $AF69  CF                         RETURN
 >$AF6A  AC BD A5                   CALL_abs               $A5BD (any_neighbor_has_room) {bytecode}
  $AF6D  D7 91 AF                   JUMPT_abs              $AF91
  $AF70  61                         PUSH_qimm   ; inline operand = 1
  $AF71  AA 88 7C                   PUSH_abs               $7C88 (siege_sprite_b)
  $AF74  AA 86 7C                   PUSH_abs               $7C86 (siege_sprite_a)
  $AF77  69                         PUSH_qimm   ; inline operand = 9
  $AF78  8D 12                      BYTE_PUSH_imm1         +18
  $AF7A  67                         PUSH_qimm   ; inline operand = 7
  $AF7B  67                         PUSH_qimm   ; inline operand = 7
  $AF7C  68                         PUSH_qimm   ; inline operand = 8
  $AF7D  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $AF81  41                         LOADL_qimm   ; inline operand = 1
  $AF82  85 BF                      STORE_near             $BF
  $AF84  AC 15 CF                   CALL_abs               $CF15 (msgbox_de5c) {bytecode}
  $AF87  8E 3C BD                   PUSH_imm2              $BD3C (msg_c3there_is_no_place_to)
  $AF8A  E9 8B CF 02                CALL_abs_imm1          $CF8B (draw_label_de6c) {bytecode}, $02
  $AF8E  D6 46 AF                   JUMP_abs               $AF46
 >$AF91  AC 15 CF                   CALL_abs               $CF15 (msgbox_de5c) {bytecode}
  $AF94  8E 63 BD                   PUSH_imm2              $BD63 (msg_fleeing)
  $AF97  E9 8B CF 02                CALL_abs_imm1          $CF8B (draw_label_de6c) {bytecode}, $02
  $AF9B  61                         PUSH_qimm   ; inline operand = 1
  $AF9C  AA 88 7C                   PUSH_abs               $7C88 (siege_sprite_b)
  $AF9F  AA 86 7C                   PUSH_abs               $7C86 (siege_sprite_a)
  $AFA2  69                         PUSH_qimm   ; inline operand = 9
  $AFA3  8D 12                      BYTE_PUSH_imm1         +18
  $AFA5  67                         PUSH_qimm   ; inline operand = 7
  $AFA6  67                         PUSH_qimm   ; inline operand = 7
  $AFA7  68                         PUSH_qimm   ; inline operand = 8
  $AFA8  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $AFAC  41                         LOADL_qimm   ; inline operand = 1
  $AFAD  85 BF                      STORE_near             $BF
  $AFAF  AC 0C AC                   CALL_abs               $AC0C (select_flee_target) {bytecode}
  $AFB2  D8 8C AE                   JUMPF_abs              $AE8C
  $AFB5  AC 93 AB                   CALL_abs               $AB93 (capture_defeated_officer) {bytecode}
  $AFB8  AC F5 CE                   CALL_abs               $CEF5 (msgbox_de54) {bytecode}
  $AFBB  8E 6F BD                   PUSH_imm2              $BD6F (msg_is_this_reallyall_right)
  $AFBE  E9 8B CF 02                CALL_abs_imm1          $CF8B (draw_label_de6c) {bytecode}, $02
  $AFC2  AC 71 CE                   CALL_abs               $CE71 (confirm_dialog) {bytecode}
  $AFC5  D8 8C AE                   JUMPF_abs              $AE8C
  $AFC8  AC 03 AB                   CALL_abs               $AB03 (desertion_check) {bytecode}
  $AFCB  41                         LOADL_qimm   ; inline operand = 1
  $AFCC  D6 57 AF                   JUMP_abs               $AF57

; ============================================================
; sub $AFCF   (frame_off=-18, body @ $AFD4)
; ============================================================
  $AFD4  8A E6 77                   LOADL_imm2             $77E6
  $AFD7  A8 EC 7B                   STORE_abs              $7BEC (cell_flags)
  $AFDA  8A DF 77                   LOADL_imm2             $77DF (battle_roster)
  $AFDD  A8 EE 7B                   STORE_abs              $7BEE (siege_defender)
  $AFE0  A4 EC 7B                   LOADL_abs              $7BEC (cell_flags)
  $AFE3  D3                         BYTE_DEREF
  $AFE4  8B 18                      BYTE_LOADR_imm1        +24
  $AFE6  B5                         MULT
  $AFE7  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $AFEA  BB                         ADD
  $AFEB  A8 F0 7B                   STORE_abs              $7BF0 (siege_attacker)
  $AFEE  DE EE FF                   LEAL_far               $FFEE
  $AFF1  B3                         PUSHL
  $AFF2  AA F0 7B                   PUSH_abs               $7BF0 (siege_attacker)
  $AFF5  8E 4F A0                   PUSH_imm2              $A04F
  $AFF8  8E F0 00                   PUSH_imm2              $00F0
  $AFFB  62                         PUSH_qimm   ; inline operand = 2
  $AFFC  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
  $B000  DE EE FF                   LEAL_far               $FFEE
  $B003  A8 F2 7B                   STORE_abs              $7BF2 (siege_adjacency)
  $B006  A4 EC 7B                   LOADL_abs              $7BEC (cell_flags)
  $B009  73                         ADD_qimm   ; inline operand = 3
  $B00A  B0                         DEREF
  $B00B  2B                         STORE_quick   ; inline operand = 11
  $B00C  A4 EE 7B                   LOADL_abs              $7BEE (siege_defender)
  $B00F  73                         ADD_qimm   ; inline operand = 3
  $B010  B0                         DEREF
  $B011  2A                         STORE_quick   ; inline operand = 10
  $B012  0B                         LOADL_quick   ; inline operand = 11
  $B013  8F 11                      BYTE_ADD_imm1          +17
  $B015  D3                         BYTE_DEREF
  $B016  8B 3F                      BYTE_LOADR_imm1        +63
  $B018  DA                         AND
  $B019  A2 FB FF                   BYTE_STORE_far         $FFFB
  $B01C  0A                         LOADL_quick   ; inline operand = 10
  $B01D  8F 11                      BYTE_ADD_imm1          +17
  $B01F  D3                         BYTE_DEREF
  $B020  8B 3F                      BYTE_LOADR_imm1        +63
  $B022  DA                         AND
  $B023  A2 FA FF                   BYTE_STORE_far         $FFFA
  $B026  A4 EE 7B                   LOADL_abs              $7BEE (siege_defender)
  $B029  73                         ADD_qimm   ; inline operand = 3
  $B02A  B0                         DEREF
  $B02B  B3                         PUSHL
  $B02C  E9 7F D2 02                CALL_abs_imm1          $D27F (sub_matches_player2) {bytecode}, $02
  $B030  D8 4F B0                   JUMPF_abs              $B04F
  $B033  0A                         LOADL_quick   ; inline operand = 10
  $B034  8F 11                      BYTE_ADD_imm1          +17
  $B036  D3                         BYTE_DEREF
  $B037  8B 3F                      BYTE_LOADR_imm1        +63
  $B039  DA                         AND
  $B03A  53                         LOADR_qimm   ; inline operand = 3
  $B03B  C0                         CMPEQ
  $B03C  D7 53 B0                   JUMPT_abs              $B053
  $B03F  A0 FA FF                   BYTE_LOADL_far         $FFFA
  $B042  56                         LOADR_qimm   ; inline operand = 6
  $B043  C0                         CMPEQ
  $B044  D7 53 B0                   JUMPT_abs              $B053
  $B047  A0 FA FF                   BYTE_LOADL_far         $FFFA
  $B04A  57                         LOADR_qimm   ; inline operand = 7
  $B04B  C0                         CMPEQ
  $B04C  D7 53 B0                   JUMPT_abs              $B053
 >$B04F  40                         LOADL_qimm   ; inline operand = 0
  $B050  D6 54 B0                   JUMP_abs               $B054
 >$B053  41                         LOADL_qimm   ; inline operand = 1
 >$B054  28                         STORE_quick   ; inline operand = 8
  $B055  A4 EC 7B                   LOADL_abs              $7BEC (cell_flags)
  $B058  73                         ADD_qimm   ; inline operand = 3
  $B059  B0                         DEREF
  $B05A  B3                         PUSHL
  $B05B  E9 7F D2 02                CALL_abs_imm1          $D27F (sub_matches_player2) {bytecode}, $02
  $B05F  D8 7E B0                   JUMPF_abs              $B07E
  $B062  0B                         LOADL_quick   ; inline operand = 11
  $B063  8F 11                      BYTE_ADD_imm1          +17
  $B065  D3                         BYTE_DEREF
  $B066  8B 3F                      BYTE_LOADR_imm1        +63
  $B068  DA                         AND
  $B069  53                         LOADR_qimm   ; inline operand = 3
  $B06A  C0                         CMPEQ
  $B06B  D7 82 B0                   JUMPT_abs              $B082
  $B06E  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $B071  56                         LOADR_qimm   ; inline operand = 6
  $B072  C0                         CMPEQ
  $B073  D7 82 B0                   JUMPT_abs              $B082
  $B076  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $B079  57                         LOADR_qimm   ; inline operand = 7
  $B07A  C0                         CMPEQ
  $B07B  D7 82 B0                   JUMPT_abs              $B082
 >$B07E  40                         LOADL_qimm   ; inline operand = 0
  $B07F  D6 83 B0                   JUMP_abs               $B083
 >$B082  41                         LOADL_qimm   ; inline operand = 1
 >$B083  27                         STORE_quick   ; inline operand = 7
  $B084  08                         LOADL_quick   ; inline operand = 8
  $B085  D7 06 B1                   JUMPT_abs              $B106
  $B088  07                         LOADL_quick   ; inline operand = 7
  $B089  D7 06 B1                   JUMPT_abs              $B106
  $B08C  AC 15 CF                   CALL_abs               $CF15 (msgbox_de5c) {bytecode}
  $B08F  A4 EE 7B                   LOADL_abs              $7BEE (siege_defender)
  $B092  D3                         BYTE_DEREF
  $B093  D0                         INC
  $B094  B3                         PUSHL
  $B095  A4 EE 7B                   LOADL_abs              $7BEE (siege_defender)
  $B098  73                         ADD_qimm   ; inline operand = 3
  $B099  B0                         DEREF
  $B09A  B3                         PUSHL
  $B09B  E9 B8 D1 02                CALL_abs_imm1          $D1B8 (load_char_record) {bytecode}, $02
  $B09F  B3                         PUSHL
  $B0A0  8E A8 BD                   PUSH_imm2              $BDA8 (msg_s_ofprefecture)
  $B0A3  E9 35 CF 06                CALL_abs_imm1          $CF35 (draw_titled_de64) {bytecode}, $06
  $B0A7  A4 EC 7B                   LOADL_abs              $7BEC (cell_flags)
  $B0AA  D3                         BYTE_DEREF
  $B0AB  D0                         INC
  $B0AC  B3                         PUSHL
  $B0AD  A4 F0 7B                   LOADL_abs              $7BF0 (siege_attacker)
  $B0B0  8F 16                      BYTE_ADD_imm1          +22
  $B0B2  B0                         DEREF
  $B0B3  B3                         PUSHL
  $B0B4  E9 B8 D1 02                CALL_abs_imm1          $D1B8 (load_char_record) {bytecode}, $02
  $B0B8  B3                         PUSHL
  $B0B9  8E BD BD                   PUSH_imm2              $BDBD (msg_has_attacked_of_prefecture)
  $B0BC  E9 35 CF 06                CALL_abs_imm1          $CF35 (draw_titled_de64) {bytecode}, $06
  $B0C0  61                         PUSH_qimm   ; inline operand = 1
  $B0C1  61                         PUSH_qimm   ; inline operand = 1
  $B0C2  67                         PUSH_qimm   ; inline operand = 7
  $B0C3  6A                         PUSH_qimm   ; inline operand = 10
  $B0C4  63                         PUSH_qimm   ; inline operand = 3
  $B0C5  8E A5 A7                   PUSH_imm2              $A7A5
  $B0C8  8E F0 00                   PUSH_imm2              $00F0
  $B0CB  62                         PUSH_qimm   ; inline operand = 2
  $B0CC  E9 18 C1 10                CALL_abs_imm1          $C118 (call_in_bank) {native}, $10
  $B0D0  8E 88 BD                   PUSH_imm2              $BD88
  $B0D3  E9 02 D6 02                CALL_abs_imm1          $D602 (load_palette) {bytecode}, $02
  $B0D7  60                         PUSH_qimm   ; inline operand = 0
  $B0D8  60                         PUSH_qimm   ; inline operand = 0
  $B0D9  6A                         PUSH_qimm   ; inline operand = 10
  $B0DA  6C                         PUSH_qimm   ; inline operand = 12
  $B0DB  67                         PUSH_qimm   ; inline operand = 7
  $B0DC  6A                         PUSH_qimm   ; inline operand = 10
  $B0DD  67                         PUSH_qimm   ; inline operand = 7
  $B0DE  E9 3F EE 0E                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0E
  $B0E2  8E F3 00                   PUSH_imm2              $00F3
  $B0E5  8E 88 AB                   PUSH_imm2              $AB88
  $B0E8  8E 38 AB                   PUSH_imm2              $AB38
  $B0EB  68                         PUSH_qimm   ; inline operand = 8
  $B0EC  6A                         PUSH_qimm   ; inline operand = 10
  $B0ED  68                         PUSH_qimm   ; inline operand = 8
  $B0EE  6B                         PUSH_qimm   ; inline operand = 11
  $B0EF  68                         PUSH_qimm   ; inline operand = 8
  $B0F0  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $B0F4  8E DF BD                   PUSH_imm2              $BDDF
  $B0F7  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
  $B0FB  8E 42 A8                   PUSH_imm2              $A842
  $B0FE  8E F0 00                   PUSH_imm2              $00F0
  $B101  62                         PUSH_qimm   ; inline operand = 2
  $B102  E9 18 C1 06                CALL_abs_imm1          $C118 (call_in_bank) {native}, $06
 >$B106  07                         LOADL_quick   ; inline operand = 7
  $B107  D8 12 B1                   JUMPF_abs              $B112
  $B10A  38                         PUSH_quick   ; inline operand = 8
  $B10B  E9 17 AE 02                CALL_abs_imm1          $AE17 (resolve_siege_interactive) {bytecode}, $02
  $B10F  D6 15 B1                   JUMP_abs               $B115
 >$B112  AC D1 AA                   CALL_abs               $AAD1 (try_flee_battle) {bytecode}
 >$B115  D8 1D B1                   JUMPF_abs              $B11D
  $B118  AC BA A7                   CALL_abs               $A7BA (scatter_defeated_officers) {bytecode}
  $B11B  40                         LOADL_qimm   ; inline operand = 0
  $B11C  CF                         RETURN
 >$B11D  07                         LOADL_quick   ; inline operand = 7
  $B11E  D7 24 B1                   JUMPT_abs              $B124
  $B121  AC 0C A6                   CALL_abs               $A60C (select_pursuit_officers) {bytecode}
 >$B124  41                         LOADL_qimm   ; inline operand = 1
  $B125  CF                         RETURN

; ============================================================
; sub $B126   (frame_off=-4, body @ $B12B)
; ============================================================
  $B12B  A4 CA 79                   LOADL_abs              $79CA (map_focus)
  $B12E  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $B131  BC                         SUB
  $B132  8B 18                      BYTE_LOADR_imm1        +24
  $B134  B8                         UDIV
  $B135  8B 1B                      BYTE_LOADR_imm1        +27
  $B137  B5                         MULT
  $B138  8C EC 97                   LOADR_imm2             $97EC
  $B13B  BB                         ADD
  $B13C  2A                         STORE_quick   ; inline operand = 10
  $B13D  62                         PUSH_qimm   ; inline operand = 2
  $B13E  DE FE FF                   LEAL_far               $FFFE
  $B141  B3                         PUSHL
  $B142  0A                         LOADL_quick   ; inline operand = 10
  $B143  7C                         ADD_qimm   ; inline operand = 12
  $B144  B3                         PUSHL
  $B145  8E FB 00                   PUSH_imm2              $00FB
  $B148  61                         PUSH_qimm   ; inline operand = 1
  $B149  E9 DC F2 0A                CALL_abs_imm1          $F2DC (memcpy_banked) {native}, $0A
  $B14D  8E E0 00                   PUSH_imm2              $00E0
  $B150  60                         PUSH_qimm   ; inline operand = 0
  $B151  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B154  53                         LOADR_qimm   ; inline operand = 3
  $B155  BD                         LSHIFT
  $B156  D1                         DEC
  $B157  B3                         PUSHL
  $B158  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $B15B  53                         LOADR_qimm   ; inline operand = 3
  $B15C  BD                         LSHIFT
  $B15D  B3                         PUSHL
  $B15E  60                         PUSH_qimm   ; inline operand = 0
  $B15F  69                         PUSH_qimm   ; inline operand = 9
  $B160  E9 3F EE 0C                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0C
  $B164  6E                         PUSH_qimm   ; inline operand = 14
  $B165  E9 3F EE 02                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $02
  $B169  6E                         PUSH_qimm   ; inline operand = 14
  $B16A  E9 3F EE 02                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $02
  $B16E  CF                         RETURN

; ============================================================
; sub $B16F   (frame_off=-4, body @ $B174)
; ============================================================
  $B174  40                         LOADL_qimm   ; inline operand = 0
  $B175  2B                         STORE_quick   ; inline operand = 11
 >$B176  40                         LOADL_qimm   ; inline operand = 0
  $B177  2A                         STORE_quick   ; inline operand = 10
 >$B178  0A                         LOADL_quick   ; inline operand = 10
  $B179  57                         LOADR_qimm   ; inline operand = 7
  $B17A  B5                         MULT
  $B17B  8C DF 77                   LOADR_imm2             $77DF (battle_roster)
  $B17E  BB                         ADD
  $B17F  D3                         BYTE_DEREF
  $B180  8B 18                      BYTE_LOADR_imm1        +24
  $B182  B5                         MULT
  $B183  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $B186  BB                         ADD
  $B187  A8 CA 79                   STORE_abs              $79CA (map_focus)
  $B18A  AC 26 B1                   CALL_abs               $B126 (draw_prefecture_flag) {bytecode}
  $B18D  8E E4 BD                   PUSH_imm2              $BDE4
  $B190  8E E7 BD                   PUSH_imm2              $BDE7
  $B193  8E E7 BD                   PUSH_imm2              $BDE7
  $B196  8D 1E                      BYTE_PUSH_imm1         +30
  $B198  E9 3F EE 08                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $08
  $B19C  0A                         LOADL_quick   ; inline operand = 10
  $B19D  D0                         INC
  $B19E  2A                         STORE_quick   ; inline operand = 10
  $B19F  0A                         LOADL_quick   ; inline operand = 10
  $B1A0  52                         LOADR_qimm   ; inline operand = 2
  $B1A1  C6                         UCMPLT
  $B1A2  D7 78 B1                   JUMPT_abs              $B178
  $B1A5  0B                         LOADL_quick   ; inline operand = 11
  $B1A6  D0                         INC
  $B1A7  2B                         STORE_quick   ; inline operand = 11
  $B1A8  0B                         LOADL_quick   ; inline operand = 11
  $B1A9  55                         LOADR_qimm   ; inline operand = 5
  $B1AA  C6                         UCMPLT
  $B1AB  D7 76 B1                   JUMPT_abs              $B176
  $B1AE  40                         LOADL_qimm   ; inline operand = 0
  $B1AF  A8 CA 79                   STORE_abs              $79CA (map_focus)
  $B1B2  60                         PUSH_qimm   ; inline operand = 0
  $B1B3  60                         PUSH_qimm   ; inline operand = 0
  $B1B4  8E F8 00                   PUSH_imm2              $00F8
  $B1B7  60                         PUSH_qimm   ; inline operand = 0
  $B1B8  60                         PUSH_qimm   ; inline operand = 0
  $B1B9  69                         PUSH_qimm   ; inline operand = 9
  $B1BA  E9 3F EE 0C                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0C
  $B1BE  CF                         RETURN

; ============================================================
; sub $B1BF   (frame_off=+0, body @ $B1C4)
; ============================================================
  $B1C4  66                         PUSH_qimm   ; inline operand = 6
  $B1C5  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $B1C9  7A                         ADD_qimm   ; inline operand = 10
  $B1CA  B3                         PUSHL
  $B1CB  60                         PUSH_qimm   ; inline operand = 0
  $B1CC  3C                         PUSH_quick   ; inline operand = 12
  $B1CD  8E FF AB                   PUSH_imm2              $ABFF
  $B1D0  8E F0 00                   PUSH_imm2              $00F0
  $B1D3  62                         PUSH_qimm   ; inline operand = 2
  $B1D4  E9 18 C1 0C                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0C
  $B1D8  66                         PUSH_qimm   ; inline operand = 6
  $B1D9  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $B1DD  7A                         ADD_qimm   ; inline operand = 10
  $B1DE  B3                         PUSHL
  $B1DF  61                         PUSH_qimm   ; inline operand = 1
  $B1E0  3C                         PUSH_quick   ; inline operand = 12
  $B1E1  8E FF AB                   PUSH_imm2              $ABFF
  $B1E4  8E F0 00                   PUSH_imm2              $00F0
  $B1E7  62                         PUSH_qimm   ; inline operand = 2
  $B1E8  E9 18 C1 0C                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0C
  $B1EC  66                         PUSH_qimm   ; inline operand = 6
  $B1ED  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $B1F1  75                         ADD_qimm   ; inline operand = 5
  $B1F2  B3                         PUSHL
  $B1F3  62                         PUSH_qimm   ; inline operand = 2
  $B1F4  3C                         PUSH_quick   ; inline operand = 12
  $B1F5  8E FF AB                   PUSH_imm2              $ABFF
  $B1F8  8E F0 00                   PUSH_imm2              $00F0
  $B1FB  62                         PUSH_qimm   ; inline operand = 2
  $B1FC  E9 18 C1 0C                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0C
  $B200  CF                         RETURN

; ============================================================
; sub $B201   (frame_off=-7, body @ $B206)
; ============================================================
  $B206  40                         LOADL_qimm   ; inline operand = 0
  $B207  A2 F9 FF                   BYTE_STORE_far         $FFF9
  $B20A  40                         LOADL_qimm   ; inline operand = 0
  $B20B  2A                         STORE_quick   ; inline operand = 10
  $B20C  60                         PUSH_qimm   ; inline operand = 0
  $B20D  61                         PUSH_qimm   ; inline operand = 1
  $B20E  8E 4A AC                   PUSH_imm2              $AC4A
  $B211  8E F0 00                   PUSH_imm2              $00F0
  $B214  62                         PUSH_qimm   ; inline operand = 2
  $B215  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
  $B219  8A 47 79                   LOADL_imm2             $7947 (officer_list_buf)
  $B21C  D6 50 B2                   JUMP_abs               $B250
 >$B21F  8D 1E                      BYTE_PUSH_imm1         +30
  $B221  3B                         PUSH_quick   ; inline operand = 11
  $B222  8E 2F AC                   PUSH_imm2              $AC2F
  $B225  8E F0 00                   PUSH_imm2              $00F0
  $B228  62                         PUSH_qimm   ; inline operand = 2
  $B229  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
  $B22D  D8 4E B2                   JUMPF_abs              $B24E
  $B230  A0 F9 FF                   BYTE_LOADL_far         $FFF9
  $B233  B3                         PUSHL
  $B234  0B                         LOADL_quick   ; inline operand = 11
  $B235  8F 10                      BYTE_ADD_imm1          +16
  $B237  D3                         BYTE_DEREF
  $B238  B4                         POPR
  $B239  C8                         UCMPGT
  $B23A  D8 4E B2                   JUMPF_abs              $B24E
  $B23D  0B                         LOADL_quick   ; inline operand = 11
  $B23E  2A                         STORE_quick   ; inline operand = 10
  $B23F  6A                         PUSH_qimm   ; inline operand = 10
  $B240  0B                         LOADL_quick   ; inline operand = 11
  $B241  75                         ADD_qimm   ; inline operand = 5
  $B242  B4                         POPR
  $B243  B3                         PUSHL
  $B244  D3                         BYTE_DEREF
  $B245  BC                         SUB
  $B246  D4                         BYTE_POPSTORE
  $B247  0B                         LOADL_quick   ; inline operand = 11
  $B248  8F 10                      BYTE_ADD_imm1          +16
  $B24A  D3                         BYTE_DEREF
  $B24B  A2 F9 FF                   BYTE_STORE_far         $FFF9
 >$B24E  09                         LOADL_quick   ; inline operand = 9
  $B24F  72                         ADD_qimm   ; inline operand = 2
 >$B250  29                         STORE_quick   ; inline operand = 9
  $B251  09                         LOADL_quick   ; inline operand = 9
  $B252  B0                         DEREF
  $B253  2B                         STORE_quick   ; inline operand = 11
  $B254  D7 1F B2                   JUMPT_abs              $B21F
  $B257  0A                         LOADL_quick   ; inline operand = 10
  $B258  D7 5C B2                   JUMPT_abs              $B25C
  $B25B  CF                         RETURN
 >$B25C  8D 10                      BYTE_PUSH_imm1         +16
  $B25E  3A                         PUSH_quick   ; inline operand = 10
  $B25F  8E D6 AC                   PUSH_imm2              $ACD6
  $B262  8E F0 00                   PUSH_imm2              $00F0
  $B265  62                         PUSH_qimm   ; inline operand = 2
  $B266  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $B26A  72                         ADD_qimm   ; inline operand = 2
  $B26B  B4                         POPR
  $B26C  B3                         PUSHL
  $B26D  D3                         BYTE_DEREF
  $B26E  DB                         OR
  $B26F  D4                         BYTE_POPSTORE
  $B270  3A                         PUSH_quick   ; inline operand = 10
  $B271  E9 BF B1 02                CALL_abs_imm1          $B1BF (level_up_officer_stats) {bytecode}, $02
  $B275  CF                         RETURN

; ============================================================
; sub $B276   (frame_off=-1, body @ $B27B)
; ============================================================
  $B27B  A0 11 00                   BYTE_LOADL_far         $0011
  $B27E  B3                         PUSHL
  $B27F  3E                         PUSH_quick   ; inline operand = 14
  $B280  3D                         PUSH_quick   ; inline operand = 13
  $B281  8D 64                      BYTE_PUSH_imm1         +100
  $B283  8D 1F                      BYTE_PUSH_imm1         +31
  $B285  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $B289  8F 55                      BYTE_ADD_imm1          +85
  $B28B  B3                         PUSHL
  $B28C  3C                         PUSH_quick   ; inline operand = 12
  $B28D  8E F4 AA                   PUSH_imm2              $AAF4
  $B290  8E F0 00                   PUSH_imm2              $00F0
  $B293  62                         PUSH_qimm   ; inline operand = 2
  $B294  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $B298  B3                         PUSHL
  $B299  E9 3F E1 06                CALL_abs_imm1          $E13F (muldiv) {bytecode}, $06
  $B29D  B3                         PUSHL
  $B29E  E9 3F E1 06                CALL_abs_imm1          $E13F (muldiv) {bytecode}, $06
  $B2A2  55                         LOADR_qimm   ; inline operand = 5
  $B2A3  B8                         UDIV
  $B2A4  B4                         POPR
  $B2A5  BB                         ADD
  $B2A6  A2 FF FF                   BYTE_STORE_far         $FFFF
  $B2A9  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B2AC  B3                         PUSHL
  $B2AD  3C                         PUSH_quick   ; inline operand = 12
  $B2AE  8E 06 AB                   PUSH_imm2              $AB06
  $B2B1  8E F0 00                   PUSH_imm2              $00F0
  $B2B4  62                         PUSH_qimm   ; inline operand = 2
  $B2B5  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
  $B2B9  CF                         RETURN

; ============================================================
; sub $B2BA   (frame_off=-12, body @ $B2BF)
; ============================================================
  $B2BF  0D                         LOADL_quick   ; inline operand = 13
  $B2C0  1D                         LOADR_quick   ; inline operand = 13
  $B2C1  B5                         MULT
  $B2C2  28                         STORE_quick   ; inline operand = 8
  $B2C3  B3                         PUSHL
  $B2C4  0C                         LOADL_quick   ; inline operand = 12
  $B2C5  1C                         LOADR_quick   ; inline operand = 12
  $B2C6  B5                         MULT
  $B2C7  29                         STORE_quick   ; inline operand = 9
  $B2C8  B4                         POPR
  $B2C9  BB                         ADD
  $B2CA  27                         STORE_quick   ; inline operand = 7
  $B2CB  0C                         LOADL_quick   ; inline operand = 12
  $B2CC  53                         LOADR_qimm   ; inline operand = 3
  $B2CD  B5                         MULT
  $B2CE  B3                         PUSHL
  $B2CF  0D                         LOADL_quick   ; inline operand = 13
  $B2D0  B4                         POPR
  $B2D1  B8                         UDIV
  $B2D2  D0                         INC
  $B2D3  A2 F5 FF                   BYTE_STORE_far         $FFF5
  $B2D6  0D                         LOADL_quick   ; inline operand = 13
  $B2D7  53                         LOADR_qimm   ; inline operand = 3
  $B2D8  B5                         MULT
  $B2D9  B3                         PUSHL
  $B2DA  0C                         LOADL_quick   ; inline operand = 12
  $B2DB  B4                         POPR
  $B2DC  B8                         UDIV
  $B2DD  D0                         INC
  $B2DE  A2 F4 FF                   BYTE_STORE_far         $FFF4
  $B2E1  8A ED 77                   LOADL_imm2             $77ED
  $B2E4  D6 F4 B2                   JUMP_abs               $B2F4
 >$B2E7  A0 F4 FF                   BYTE_LOADL_far         $FFF4
  $B2EA  B3                         PUSHL
  $B2EB  37                         PUSH_quick   ; inline operand = 7
  $B2EC  39                         PUSH_quick   ; inline operand = 9
  $B2ED  3B                         PUSH_quick   ; inline operand = 11
  $B2EE  E9 76 B2 08                CALL_abs_imm1          $B276 (apply_battle_casualties) {bytecode}, $08
  $B2F2  0A                         LOADL_quick   ; inline operand = 10
  $B2F3  77                         ADD_qimm   ; inline operand = 7
 >$B2F4  2A                         STORE_quick   ; inline operand = 10
  $B2F5  0A                         LOADL_quick   ; inline operand = 10
  $B2F6  B0                         DEREF
  $B2F7  2B                         STORE_quick   ; inline operand = 11
  $B2F8  D7 E7 B2                   JUMPT_abs              $B2E7
  $B2FB  D6 22 B3                   JUMP_abs               $B322
 >$B2FE  0A                         LOADL_quick   ; inline operand = 10
  $B2FF  72                         ADD_qimm   ; inline operand = 2
  $B300  D3                         BYTE_DEREF
  $B301  8B 10                      BYTE_LOADR_imm1        +16
  $B303  DA                         AND
  $B304  D8 22 B3                   JUMPF_abs              $B322
  $B307  A0 F5 FF                   BYTE_LOADL_far         $FFF5
  $B30A  B3                         PUSHL
  $B30B  37                         PUSH_quick   ; inline operand = 7
  $B30C  38                         PUSH_quick   ; inline operand = 8
  $B30D  3B                         PUSH_quick   ; inline operand = 11
  $B30E  E9 76 B2 08                CALL_abs_imm1          $B276 (apply_battle_casualties) {bytecode}, $08
  $B312  D8 22 B3                   JUMPF_abs              $B322
  $B315  AC 01 B2                   CALL_abs               $B201 (pick_strongest_officer) {bytecode}
  $B318  8E EF 00                   PUSH_imm2              $00EF
  $B31B  0A                         LOADL_quick   ; inline operand = 10
  $B31C  72                         ADD_qimm   ; inline operand = 2
  $B31D  B4                         POPR
  $B31E  B3                         PUSHL
  $B31F  D3                         BYTE_DEREF
  $B320  DA                         AND
  $B321  D4                         BYTE_POPSTORE
 >$B322  0A                         LOADL_quick   ; inline operand = 10
  $B323  77                         ADD_qimm   ; inline operand = 7
  $B324  2A                         STORE_quick   ; inline operand = 10
  $B325  0A                         LOADL_quick   ; inline operand = 10
  $B326  B0                         DEREF
  $B327  2B                         STORE_quick   ; inline operand = 11
  $B328  D7 FE B2                   JUMPT_abs              $B2FE
  $B32B  CF                         RETURN

; ============================================================
; sub $B32C   (frame_off=+0, body @ $B331)
; ============================================================
  $B331  61                         PUSH_qimm   ; inline operand = 1
  $B332  A0 0B 00                   BYTE_LOADL_far         $000B
  $B335  B3                         PUSHL
  $B336  8E 95 AC                   PUSH_imm2              $AC95
  $B339  8E F0 00                   PUSH_imm2              $00F0
  $B33C  62                         PUSH_qimm   ; inline operand = 2
  $B33D  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
  $B341  B3                         PUSHL
  $B342  62                         PUSH_qimm   ; inline operand = 2
  $B343  A0 0B 00                   BYTE_LOADL_far         $000B
  $B346  B3                         PUSHL
  $B347  8E 95 AC                   PUSH_imm2              $AC95
  $B34A  8E F0 00                   PUSH_imm2              $00F0
  $B34D  62                         PUSH_qimm   ; inline operand = 2
  $B34E  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
  $B352  55                         LOADR_qimm   ; inline operand = 5
  $B353  B8                         UDIV
  $B354  B4                         POPR
  $B355  BB                         ADD
  $B356  CF                         RETURN

; ============================================================
; sub $B357   (frame_off=-4, body @ $B35C)
; ============================================================
  $B35C  A0 0B 00                   BYTE_LOADL_far         $000B
  $B35F  B3                         PUSHL
  $B360  E9 2C B3 02                CALL_abs_imm1          $B32C (army_strength) {bytecode}, $02
  $B364  2B                         STORE_quick   ; inline operand = 11
  $B365  A0 0B 00                   BYTE_LOADL_far         $000B
  $B368  57                         LOADR_qimm   ; inline operand = 7
  $B369  B5                         MULT
  $B36A  8C DF 77                   LOADR_imm2             $77DF (battle_roster)
  $B36D  BB                         ADD
  $B36E  2A                         STORE_quick   ; inline operand = 10
  $B36F  8D 4B                      BYTE_PUSH_imm1         +75
  $B371  0A                         LOADL_quick   ; inline operand = 10
  $B372  D0                         INC
  $B373  D3                         BYTE_DEREF
  $B374  8F 4B                      BYTE_ADD_imm1          +75
  $B376  B3                         PUSHL
  $B377  3B                         PUSH_quick   ; inline operand = 11
  $B378  E9 3F E1 06                CALL_abs_imm1          $E13F (muldiv) {bytecode}, $06
  $B37C  B3                         PUSHL
  $B37D  8D 32                      BYTE_PUSH_imm1         +50
  $B37F  0A                         LOADL_quick   ; inline operand = 10
  $B380  72                         ADD_qimm   ; inline operand = 2
  $B381  D3                         BYTE_DEREF
  $B382  8F 32                      BYTE_ADD_imm1          +50
  $B384  B3                         PUSHL
  $B385  3B                         PUSH_quick   ; inline operand = 11
  $B386  E9 3F E1 06                CALL_abs_imm1          $E13F (muldiv) {bytecode}, $06
  $B38A  B4                         POPR
  $B38B  BB                         ADD
  $B38C  51                         LOADR_qimm   ; inline operand = 1
  $B38D  BE                         URSHIFT
  $B38E  CF                         RETURN

; ============================================================
; sub $B38F   (frame_off=+0, body @ $B394)
; ============================================================
  $B394  61                         PUSH_qimm   ; inline operand = 1
  $B395  A0 0B 00                   BYTE_LOADL_far         $000B
  $B398  B3                         PUSHL
  $B399  8E 95 AC                   PUSH_imm2              $AC95
  $B39C  8E F0 00                   PUSH_imm2              $00F0
  $B39F  62                         PUSH_qimm   ; inline operand = 2
  $B3A0  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
  $B3A4  56                         LOADR_qimm   ; inline operand = 6
  $B3A5  B8                         UDIV
  $B3A6  75                         ADD_qimm   ; inline operand = 5
  $B3A7  B3                         PUSHL
  $B3A8  A0 0B 00                   BYTE_LOADL_far         $000B
  $B3AB  57                         LOADR_qimm   ; inline operand = 7
  $B3AC  B5                         MULT
  $B3AD  8C E4 77                   LOADR_imm2             $77E4
  $B3B0  BB                         ADD
  $B3B1  B3                         PUSHL
  $B3B2  E9 75 E1 04                CALL_abs_imm1          $E175 (sub_word_saturating) {bytecode}, $04
  $B3B6  50                         LOADR_qimm   ; inline operand = 0
  $B3B7  C0                         CMPEQ
  $B3B8  CF                         RETURN

; ============================================================
; sub $B3B9   (frame_off=-11, body @ $B3BE)
; ============================================================
  $B3BE  8A ED 77                   LOADL_imm2             $77ED
  $B3C1  D6 CB B3                   JUMP_abs               $B3CB
 >$B3C4  39                         PUSH_quick   ; inline operand = 9
  $B3C5  E9 BF B1 02                CALL_abs_imm1          $B1BF (level_up_officer_stats) {bytecode}, $02
  $B3C9  0A                         LOADL_quick   ; inline operand = 10
  $B3CA  77                         ADD_qimm   ; inline operand = 7
 >$B3CB  2A                         STORE_quick   ; inline operand = 10
  $B3CC  0A                         LOADL_quick   ; inline operand = 10
  $B3CD  B0                         DEREF
  $B3CE  29                         STORE_quick   ; inline operand = 9
  $B3CF  D7 C4 B3                   JUMPT_abs              $B3C4
  $B3D2  D6 DA B3                   JUMP_abs               $B3DA
 >$B3D5  39                         PUSH_quick   ; inline operand = 9
  $B3D6  E9 BF B1 02                CALL_abs_imm1          $B1BF (level_up_officer_stats) {bytecode}, $02
 >$B3DA  0A                         LOADL_quick   ; inline operand = 10
  $B3DB  77                         ADD_qimm   ; inline operand = 7
  $B3DC  2A                         STORE_quick   ; inline operand = 10
  $B3DD  0A                         LOADL_quick   ; inline operand = 10
  $B3DE  B0                         DEREF
  $B3DF  29                         STORE_quick   ; inline operand = 9
  $B3E0  D7 D5 B3                   JUMPT_abs              $B3D5
  $B3E3  40                         LOADL_qimm   ; inline operand = 0
  $B3E4  A2 F9 FF                   BYTE_STORE_far         $FFF9
  $B3E7  41                         LOADL_qimm   ; inline operand = 1
  $B3E8  A9 DC 77                   BYTE_STORE_abs         $77DC (battle_winner)
  $B3EB  40                         LOADL_qimm   ; inline operand = 0
  $B3EC  2B                         STORE_quick   ; inline operand = 11
 >$B3ED  AC 6F B1                   CALL_abs               $B16F (draw_all_prefecture_flags) {bytecode}
  $B3F0  61                         PUSH_qimm   ; inline operand = 1
  $B3F1  E9 8F B3 02                CALL_abs_imm1          $B38F (deplete_troop_pool) {bytecode}, $02
  $B3F5  D8 01 B4                   JUMPF_abs              $B401
  $B3F8  41                         LOADL_qimm   ; inline operand = 1
  $B3F9  CD                         SWAP
  $B3FA  A0 F9 FF                   BYTE_LOADL_far         $FFF9
  $B3FD  DB                         OR
  $B3FE  A2 F9 FF                   BYTE_STORE_far         $FFF9
 >$B401  60                         PUSH_qimm   ; inline operand = 0
  $B402  E9 8F B3 02                CALL_abs_imm1          $B38F (deplete_troop_pool) {bytecode}, $02
  $B406  D8 12 B4                   JUMPF_abs              $B412
  $B409  42                         LOADL_qimm   ; inline operand = 2
  $B40A  CD                         SWAP
  $B40B  A0 F9 FF                   BYTE_LOADL_far         $FFF9
  $B40E  DB                         OR
  $B40F  A2 F9 FF                   BYTE_STORE_far         $FFF9
 >$B412  61                         PUSH_qimm   ; inline operand = 1
  $B413  E9 57 B3 02                CALL_abs_imm1          $B357 (army_power_rating) {bytecode}, $02
  $B417  B3                         PUSHL
  $B418  63                         PUSH_qimm   ; inline operand = 3
  $B419  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $B41D  74                         ADD_qimm   ; inline operand = 4
  $B41E  B4                         POPR
  $B41F  B5                         MULT
  $B420  D0                         INC
  $B421  85 F7                      STORE_near             $F7
  $B423  60                         PUSH_qimm   ; inline operand = 0
  $B424  E9 57 B3 02                CALL_abs_imm1          $B357 (army_power_rating) {bytecode}, $02
  $B428  B3                         PUSHL
  $B429  62                         PUSH_qimm   ; inline operand = 2
  $B42A  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $B42E  73                         ADD_qimm   ; inline operand = 3
  $B42F  B4                         POPR
  $B430  B5                         MULT
  $B431  D0                         INC
  $B432  85 F5                      STORE_near             $F5
  $B434  87 F5                      PUSH_near              $F5
  $B436  87 F7                      PUSH_near              $F7
  $B438  E9 A3 E1 04                CALL_abs_imm1          $E1A3 (ratio_percent) {bytecode}, $04
  $B43C  85 F7                      STORE_near             $F7
  $B43E  89 64                      BYTE_LOADL_imm1        +100
  $B440  83 F7                      LOADR_near             $F7
  $B442  BC                         SUB
  $B443  85 F5                      STORE_near             $F5
  $B445  87 F5                      PUSH_near              $F5
  $B447  87 F7                      PUSH_near              $F7
  $B449  E9 BA B2 04                CALL_abs_imm1          $B2BA (exchange_casualties) {bytecode}, $04
  $B44D  63                         PUSH_qimm   ; inline operand = 3
  $B44E  61                         PUSH_qimm   ; inline operand = 1
  $B44F  8E 95 AC                   PUSH_imm2              $AC95
  $B452  8E F0 00                   PUSH_imm2              $00F0
  $B455  62                         PUSH_qimm   ; inline operand = 2
  $B456  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
  $B45A  D7 66 B4                   JUMPT_abs              $B466
  $B45D  41                         LOADL_qimm   ; inline operand = 1
  $B45E  CD                         SWAP
  $B45F  A0 F9 FF                   BYTE_LOADL_far         $FFF9
  $B462  DB                         OR
  $B463  A2 F9 FF                   BYTE_STORE_far         $FFF9
 >$B466  63                         PUSH_qimm   ; inline operand = 3
  $B467  60                         PUSH_qimm   ; inline operand = 0
  $B468  8E 95 AC                   PUSH_imm2              $AC95
  $B46B  8E F0 00                   PUSH_imm2              $00F0
  $B46E  62                         PUSH_qimm   ; inline operand = 2
  $B46F  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
  $B473  D7 7F B4                   JUMPT_abs              $B47F
  $B476  42                         LOADL_qimm   ; inline operand = 2
  $B477  CD                         SWAP
  $B478  A0 F9 FF                   BYTE_LOADL_far         $FFF9
  $B47B  DB                         OR
  $B47C  A2 F9 FF                   BYTE_STORE_far         $FFF9
 >$B47F  A0 F9 FF                   BYTE_LOADL_far         $FFF9
  $B482  D9 03 00 01 00 93 B4 02 00 9C B4 03 ... SWITCH_noncontig       count=3   ; .table 3 (key,target) + default (noncontiguous); SWITCH 1=>$B493 2=>$B49C 3=>$B4A1 default=>$B4A6
 >$B493  40                         LOADL_qimm   ; inline operand = 0
  $B494  A9 DC 77                   BYTE_STORE_abs         $77DC (battle_winner)
  $B497  42                         LOADL_qimm   ; inline operand = 2
  $B498  A9 DD 77                   BYTE_STORE_abs         $77DD (battle_result)
  $B49B  CF                         RETURN
 >$B49C  43                         LOADL_qimm   ; inline operand = 3
  $B49D  A9 DD 77                   BYTE_STORE_abs         $77DD (battle_result)
  $B4A0  CF                         RETURN
 >$B4A1  45                         LOADL_qimm   ; inline operand = 5
  $B4A2  A9 DD 77                   BYTE_STORE_abs         $77DD (battle_result)
  $B4A5  CF                         RETURN
 >$B4A6  0B                         LOADL_quick   ; inline operand = 11
  $B4A7  D0                         INC
  $B4A8  2B                         STORE_quick   ; inline operand = 11
  $B4A9  0B                         LOADL_quick   ; inline operand = 11
  $B4AA  56                         LOADR_qimm   ; inline operand = 6
  $B4AB  C6                         UCMPLT
  $B4AC  D7 ED B3                   JUMPT_abs              $B3ED
  $B4AF  61                         PUSH_qimm   ; inline operand = 1
  $B4B0  E9 2C B3 02                CALL_abs_imm1          $B32C (army_strength) {bytecode}, $02
  $B4B4  D0                         INC
  $B4B5  B3                         PUSHL
  $B4B6  60                         PUSH_qimm   ; inline operand = 0
  $B4B7  E9 2C B3 02                CALL_abs_imm1          $B32C (army_strength) {bytecode}, $02
  $B4BB  B4                         POPR
  $B4BC  B8                         UDIV
  $B4BD  58                         LOADR_qimm   ; inline operand = 8
  $B4BE  C9                         UCMPGE
  $B4BF  D8 CD B4                   JUMPF_abs              $B4CD
  $B4C2  42                         LOADL_qimm   ; inline operand = 2
  $B4C3  A9 DD 77                   BYTE_STORE_abs         $77DD (battle_result)
  $B4C6  40                         LOADL_qimm   ; inline operand = 0
  $B4C7  A9 DC 77                   BYTE_STORE_abs         $77DC (battle_winner)
  $B4CA  D6 D1 B4                   JUMP_abs               $B4D1
 >$B4CD  44                         LOADL_qimm   ; inline operand = 4
  $B4CE  A9 DD 77                   BYTE_STORE_abs         $77DD (battle_result)
 >$B4D1  CF                         RETURN

; ============================================================
; sub $B4D2   (frame_off=-120, body @ $B4D7)
; ============================================================
  $B4D7  40                         LOADL_qimm   ; inline operand = 0
  $B4D8  85 88                      STORE_near             $88
  $B4DA  8D 20                      BYTE_PUSH_imm1         +32
  $B4DC  DE 8A FF                   LEAL_far               $FF8A
  $B4DF  B3                         PUSHL
  $B4E0  8E E6 79                   PUSH_imm2              $79E6 (palette_buf)
  $B4E3  E9 CD E2 06                CALL_abs_imm1          $E2CD (memmove) {bytecode}, $06
  $B4E7  AC 15 CF                   CALL_abs               $CF15 (msgbox_de5c) {bytecode}
  $B4EA  8E EE BD                   PUSH_imm2              $BDEE (msg_flee)
  $B4ED  E9 8B CF 02                CALL_abs_imm1          $CF8B (draw_label_de6c) {bytecode}, $02
  $B4F1  69                         PUSH_qimm   ; inline operand = 9
  $B4F2  3C                         PUSH_quick   ; inline operand = 12
  $B4F3  8E A2 A1                   PUSH_imm2              $A1A2
  $B4F6  8E F0 00                   PUSH_imm2              $00F0
  $B4F9  62                         PUSH_qimm   ; inline operand = 2
  $B4FA  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
  $B4FE  D7 0D B5                   JUMPT_abs              $B50D
  $B501  61                         PUSH_qimm   ; inline operand = 1
  $B502  E9 5A D6 02                CALL_abs_imm1          $D65A (delay_abortable) {bytecode}, $02
  $B506  AC 15 CF                   CALL_abs               $CF15 (msgbox_de5c) {bytecode}
  $B509  8A FF 00                   LOADL_imm2             $00FF
  $B50C  CF                         RETURN
 >$B50D  DE B4 FF                   LEAL_far               $FFB4
  $B510  85 B2                      STORE_near             $B2
  $B512  0C                         LOADL_quick   ; inline operand = 12
  $B513  74                         ADD_qimm   ; inline operand = 4
  $B514  D3                         BYTE_DEREF
  $B515  8B 18                      BYTE_LOADR_imm1        +24
  $B517  B5                         MULT
  $B518  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $B51B  BB                         ADD
  $B51C  85 B0                      STORE_near             $B0
  $B51E  60                         PUSH_qimm   ; inline operand = 0
  $B51F  8E C8 D0                   PUSH_imm2              $D0C8 (record_list_has)
  $B522  87 B0                      PUSH_near              $B0
  $B524  65                         PUSH_qimm   ; inline operand = 5
  $B525  8E EE A8                   PUSH_imm2              $A8EE
  $B528  8E F0 00                   PUSH_imm2              $00F0
  $B52B  62                         PUSH_qimm   ; inline operand = 2
  $B52C  E9 18 C1 0E                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0E
  $B530  85 AE                      STORE_near             $AE
  $B532  D7 44 B5                   JUMPT_abs              $B544
  $B535  8E 09 A5                   PUSH_imm2              $A509
  $B538  8E E2 00                   PUSH_imm2              $00E2
  $B53B  62                         PUSH_qimm   ; inline operand = 2
  $B53C  E9 18 C1 06                CALL_abs_imm1          $C118 (call_in_bank) {native}, $06
  $B540  8A FF 00                   LOADL_imm2             $00FF
  $B543  CF                         RETURN
 >$B544  81 B2                      LOADL_near             $B2
  $B546  72                         ADD_qimm   ; inline operand = 2
  $B547  85 B2                      STORE_near             $B2
  $B549  8F FE                      BYTE_ADD_imm1          -2
  $B54B  B3                         PUSHL
  $B54C  0C                         LOADL_quick   ; inline operand = 12
  $B54D  B1                         POPSTORE
  $B54E  87 B2                      PUSH_near              $B2
  $B550  40                         LOADL_qimm   ; inline operand = 0
  $B551  B1                         POPSTORE
  $B552  3C                         PUSH_quick   ; inline operand = 12
  $B553  87 B0                      PUSH_near              $B0
  $B555  E9 90 D9 04                CALL_abs_imm1          $D990 (try_unlink_4) {bytecode}, $04
  $B559  0C                         LOADL_quick   ; inline operand = 12
  $B55A  74                         ADD_qimm   ; inline operand = 4
  $B55B  B3                         PUSHL
  $B55C  8A FF 00                   LOADL_imm2             $00FF
  $B55F  D4                         BYTE_POPSTORE
  $B560  8A 47 79                   LOADL_imm2             $7947 (officer_list_buf)
  $B563  2A                         STORE_quick   ; inline operand = 10
  $B564  8E EA D2                   PUSH_imm2              $D2EA (officer_next4)
  $B567  3A                         PUSH_quick   ; inline operand = 10
  $B568  87 B0                      PUSH_near              $B0
  $B56A  E9 5B D4 06                CALL_abs_imm1          $D45B (build_officer_list) {bytecode}, $06
  $B56E  85 AC                      STORE_near             $AC
  $B570  3A                         PUSH_quick   ; inline operand = 10
  $B571  E9 37 93 02                CALL_abs_imm1          $9337 {native}, $02
  $B575  CD                         SWAP
  $B576  81 AC                      LOADL_near             $AC
  $B578  BC                         SUB
  $B579  85 AC                      STORE_near             $AC
  $B57B  81 AC                      LOADL_near             $AC
  $B57D  D8 E4 B5                   JUMPF_abs              $B5E4
  $B580  41                         LOADL_qimm   ; inline operand = 1
  $B581  85 88                      STORE_near             $88
  $B583  61                         PUSH_qimm   ; inline operand = 1
  $B584  E9 5B 8B 02                CALL_abs_imm1          $8B5B {native}, $02
  $B588  64                         PUSH_qimm   ; inline operand = 4
  $B589  8E EE 79                   PUSH_imm2              $79EE
  $B58C  8E EA BD                   PUSH_imm2              $BDEA
  $B58F  E9 CD E2 06                CALL_abs_imm1          $E2CD (memmove) {bytecode}, $06
  $B593  8E E6 79                   PUSH_imm2              $79E6 (palette_buf)
  $B596  E9 02 D6 02                CALL_abs_imm1          $D602 (load_palette) {bytecode}, $02
  $B59A  D6 E4 B5                   JUMP_abs               $B5E4
 >$B59D  AC F5 CE                   CALL_abs               $CEF5 (msgbox_de54) {bytecode}
  $B5A0  8E C0 83                   PUSH_imm2              $83C0
  $B5A3  8E EA D2                   PUSH_imm2              $D2EA (officer_next4)
  $B5A6  87 B0                      PUSH_near              $B0
  $B5A8  8E F6 BD                   PUSH_imm2              $BDF6 (msg_take_who_with_you_bdf6)
  $B5AB  E9 AA 8C 08                CALL_abs_imm1          $8CAA {native}, $08
  $B5AF  2B                         STORE_quick   ; inline operand = 11
  $B5B0  D8 E9 B5                   JUMPF_abs              $B5E9
  $B5B3  69                         PUSH_qimm   ; inline operand = 9
  $B5B4  3B                         PUSH_quick   ; inline operand = 11
  $B5B5  8E A2 A1                   PUSH_imm2              $A1A2
  $B5B8  8E F0 00                   PUSH_imm2              $00F0
  $B5BB  62                         PUSH_qimm   ; inline operand = 2
  $B5BC  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
  $B5C0  D8 E4 B5                   JUMPF_abs              $B5E4
  $B5C3  81 B2                      LOADL_near             $B2
  $B5C5  72                         ADD_qimm   ; inline operand = 2
  $B5C6  85 B2                      STORE_near             $B2
  $B5C8  8F FE                      BYTE_ADD_imm1          -2
  $B5CA  B3                         PUSHL
  $B5CB  0B                         LOADL_quick   ; inline operand = 11
  $B5CC  B1                         POPSTORE
  $B5CD  87 B2                      PUSH_near              $B2
  $B5CF  40                         LOADL_qimm   ; inline operand = 0
  $B5D0  B1                         POPSTORE
  $B5D1  0B                         LOADL_quick   ; inline operand = 11
  $B5D2  74                         ADD_qimm   ; inline operand = 4
  $B5D3  B3                         PUSHL
  $B5D4  8A FF 00                   LOADL_imm2             $00FF
  $B5D7  D4                         BYTE_POPSTORE
  $B5D8  3B                         PUSH_quick   ; inline operand = 11
  $B5D9  87 B0                      PUSH_near              $B0
  $B5DB  E9 90 D9 04                CALL_abs_imm1          $D990 (try_unlink_4) {bytecode}, $04
  $B5DF  81 AC                      LOADL_near             $AC
  $B5E1  D1                         DEC
  $B5E2  85 AC                      STORE_near             $AC
 >$B5E4  81 AC                      LOADL_near             $AC
  $B5E6  D7 9D B5                   JUMPT_abs              $B59D
 >$B5E9  81 88                      LOADL_near             $88
  $B5EB  D8 00 B6                   JUMPF_abs              $B600
  $B5EE  8D 20                      BYTE_PUSH_imm1         +32
  $B5F0  8E E6 79                   PUSH_imm2              $79E6 (palette_buf)
  $B5F3  DE 8A FF                   LEAL_far               $FF8A
  $B5F6  B3                         PUSHL
  $B5F7  E9 CD E2 06                CALL_abs_imm1          $E2CD (memmove) {bytecode}, $06
  $B5FB  60                         PUSH_qimm   ; inline operand = 0
  $B5FC  E9 5B 8B 02                CALL_abs_imm1          $8B5B {native}, $02
 >$B600  AC F5 CE                   CALL_abs               $CEF5 (msgbox_de54) {bytecode}
  $B603  AC 89 CE                   CALL_abs               $CE89 (confirm_dialog_de3a) {bytecode}
  $B606  D7 33 B6                   JUMPT_abs              $B633
  $B609  DE B4 FF                   LEAL_far               $FFB4
 >$B60C  85 B2                      STORE_near             $B2
  $B60E  81 B2                      LOADL_near             $B2
  $B610  B0                         DEREF
  $B611  D7 23 B6                   JUMPT_abs              $B623
  $B614  8E 09 A5                   PUSH_imm2              $A509
  $B617  8E E2 00                   PUSH_imm2              $00E2
  $B61A  62                         PUSH_qimm   ; inline operand = 2
  $B61B  E9 18 C1 06                CALL_abs_imm1          $C118 (call_in_bank) {native}, $06
  $B61F  8A FF 00                   LOADL_imm2             $00FF
  $B622  CF                         RETURN
 >$B623  81 B2                      LOADL_near             $B2
  $B625  B0                         DEREF
  $B626  B3                         PUSHL
  $B627  87 B0                      PUSH_near              $B0
  $B629  E9 E0 DB 04                CALL_abs_imm1          $DBE0 (list_prepend_i4) {bytecode}, $04
  $B62D  81 B2                      LOADL_near             $B2
  $B62F  72                         ADD_qimm   ; inline operand = 2
  $B630  D6 0C B6                   JUMP_abs               $B60C
 >$B633  8E EA D2                   PUSH_imm2              $D2EA (officer_next4)
  $B636  3A                         PUSH_quick   ; inline operand = 10
  $B637  87 B0                      PUSH_near              $B0
  $B639  E9 5B D4 06                CALL_abs_imm1          $D45B (build_officer_list) {bytecode}, $06
  $B63D  85 AC                      STORE_near             $AC
  $B63F  3A                         PUSH_quick   ; inline operand = 10
  $B640  E9 37 93 02                CALL_abs_imm1          $9337 {native}, $02
  $B644  CD                         SWAP
  $B645  81 AC                      LOADL_near             $AC
  $B647  BC                         SUB
  $B648  85 AC                      STORE_near             $AC
  $B64A  81 AC                      LOADL_near             $AC
  $B64C  D8 75 B6                   JUMPF_abs              $B675
  $B64F  D6 70 B6                   JUMP_abs               $B670
 >$B652  0A                         LOADL_quick   ; inline operand = 10
  $B653  B0                         DEREF
  $B654  7D                         ADD_qimm   ; inline operand = 13
  $B655  B3                         PUSHL
  $B656  40                         LOADL_qimm   ; inline operand = 0
  $B657  D4                         BYTE_POPSTORE
  $B658  0A                         LOADL_quick   ; inline operand = 10
  $B659  B0                         DEREF
  $B65A  B3                         PUSHL
  $B65B  87 B0                      PUSH_near              $B0
  $B65D  8E 3E A4                   PUSH_imm2              $A43E
  $B660  8E E2 00                   PUSH_imm2              $00E2
  $B663  62                         PUSH_qimm   ; inline operand = 2
  $B664  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
  $B668  0A                         LOADL_quick   ; inline operand = 10
  $B669  72                         ADD_qimm   ; inline operand = 2
  $B66A  2A                         STORE_quick   ; inline operand = 10
  $B66B  81 AC                      LOADL_near             $AC
  $B66D  D1                         DEC
  $B66E  85 AC                      STORE_near             $AC
 >$B670  81 AC                      LOADL_near             $AC
  $B672  D7 52 B6                   JUMPT_abs              $B652
 >$B675  DE B4 FF                   LEAL_far               $FFB4
 >$B678  85 B2                      STORE_near             $B2
  $B67A  81 B2                      LOADL_near             $B2
  $B67C  B0                         DEREF
  $B67D  D7 82 B6                   JUMPT_abs              $B682
  $B680  49                         LOADL_qimm   ; inline operand = 9
  $B681  CF                         RETURN
 >$B682  81 B2                      LOADL_near             $B2
  $B684  B0                         DEREF
  $B685  74                         ADD_qimm   ; inline operand = 4
  $B686  B3                         PUSHL
  $B687  81 AE                      LOADL_near             $AE
  $B689  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $B68C  BC                         SUB
  $B68D  8B 18                      BYTE_LOADR_imm1        +24
  $B68F  B8                         UDIV
  $B690  D4                         BYTE_POPSTORE
  $B691  81 B2                      LOADL_near             $B2
  $B693  B0                         DEREF
  $B694  B3                         PUSHL
  $B695  87 AE                      PUSH_near              $AE
  $B697  E9 E0 DB 04                CALL_abs_imm1          $DBE0 (list_prepend_i4) {bytecode}, $04
  $B69B  69                         PUSH_qimm   ; inline operand = 9
  $B69C  81 B2                      LOADL_near             $B2
  $B69E  B0                         DEREF
  $B69F  B3                         PUSHL
  $B6A0  E9 89 8C 04                CALL_abs_imm1          $8C89 {native}, $04
  $B6A4  0A                         LOADL_quick   ; inline operand = 10
  $B6A5  B0                         DEREF
  $B6A6  85 AA                      STORE_near             $AA
  $B6A8  81 AA                      LOADL_near             $AA
  $B6AA  8F 11                      BYTE_ADD_imm1          +17
  $B6AC  D3                         BYTE_DEREF
  $B6AD  8B 3F                      BYTE_LOADR_imm1        +63
  $B6AF  DA                         AND
  $B6B0  56                         LOADR_qimm   ; inline operand = 6
  $B6B1  C0                         CMPEQ
  $B6B2  D7 CB B6                   JUMPT_abs              $B6CB
  $B6B5  81 AA                      LOADL_near             $AA
  $B6B7  8F 11                      BYTE_ADD_imm1          +17
  $B6B9  D3                         BYTE_DEREF
  $B6BA  8B 3F                      BYTE_LOADR_imm1        +63
  $B6BC  DA                         AND
  $B6BD  57                         LOADR_qimm   ; inline operand = 7
  $B6BE  C0                         CMPEQ
  $B6BF  D7 CB B6                   JUMPT_abs              $B6CB
  $B6C2  63                         PUSH_qimm   ; inline operand = 3
  $B6C3  0A                         LOADL_quick   ; inline operand = 10
  $B6C4  B0                         DEREF
  $B6C5  7D                         ADD_qimm   ; inline operand = 13
  $B6C6  B3                         PUSHL
  $B6C7  E9 5A E2 04                CALL_abs_imm1          $E25A (subtract_pct_byte) {bytecode}, $04
 >$B6CB  81 B2                      LOADL_near             $B2
  $B6CD  72                         ADD_qimm   ; inline operand = 2
  $B6CE  D6 78 B6                   JUMP_abs               $B678

; ============================================================
; sub $B6D1   (frame_off=-8, body @ $B6D6)
; ============================================================
  $B6D6  8A 47 79                   LOADL_imm2             $7947 (officer_list_buf)
  $B6D9  2B                         STORE_quick   ; inline operand = 11
  $B6DA  8E F3 D2                   PUSH_imm2              $D2F3 (officer_next2)
  $B6DD  3B                         PUSH_quick   ; inline operand = 11
  $B6DE  3D                         PUSH_quick   ; inline operand = 13
  $B6DF  E9 5B D4 06                CALL_abs_imm1          $D45B (build_officer_list) {bytecode}, $06
  $B6E3  29                         STORE_quick   ; inline operand = 9
  $B6E4  60                         PUSH_qimm   ; inline operand = 0
  $B6E5  8D 46                      BYTE_PUSH_imm1         +70
  $B6E7  8E B6 7A                   PUSH_imm2              $7AB6
  $B6EA  E9 5C DD 06                CALL_abs_imm1          $DD5C {native}, $06
  $B6EE  09                         LOADL_quick   ; inline operand = 9
  $B6EF  D7 01 B7                   JUMPT_abs              $B701
  $B6F2  8D 1D                      BYTE_PUSH_imm1         +29
  $B6F4  8E 45 A2                   PUSH_imm2              $A245
  $B6F7  8E E2 00                   PUSH_imm2              $00E2
  $B6FA  62                         PUSH_qimm   ; inline operand = 2
  $B6FB  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $B6FF  40                         LOADL_qimm   ; inline operand = 0
  $B700  CF                         RETURN
 >$B701  61                         PUSH_qimm   ; inline operand = 1
  $B702  E9 5B 8B 02                CALL_abs_imm1          $8B5B {native}, $02
  $B706  64                         PUSH_qimm   ; inline operand = 4
  $B707  8E EE 79                   PUSH_imm2              $79EE
  $B70A  8E 0A BE                   PUSH_imm2              $BE0A
  $B70D  E9 CD E2 06                CALL_abs_imm1          $E2CD (memmove) {bytecode}, $06
  $B711  8E E6 79                   PUSH_imm2              $79E6 (palette_buf)
  $B714  E9 02 D6 02                CALL_abs_imm1          $D602 (load_palette) {bytecode}, $02
  $B718  40                         LOADL_qimm   ; inline operand = 0
  $B719  A8 FE 7A                   STORE_abs              $7AFE (list_page)
  $B71C  09                         LOADL_quick   ; inline operand = 9
  $B71D  D1                         DEC
  $B71E  5D                         LOADR_qimm   ; inline operand = 13
  $B71F  B8                         UDIV
  $B720  A8 FC 7A                   STORE_abs              $7AFC (list_page_max)
  $B723  A4 FC 7A                   LOADL_abs              $7AFC (list_page_max)
  $B726  D8 2D B7                   JUMPF_abs              $B72D
  $B729  4D                         LOADL_qimm   ; inline operand = 13
  $B72A  D6 2E B7                   JUMP_abs               $B72E
 >$B72D  09                         LOADL_quick   ; inline operand = 9
 >$B72E  B3                         PUSHL
  $B72F  61                         PUSH_qimm   ; inline operand = 1
  $B730  3B                         PUSH_quick   ; inline operand = 11
 >$B731  8E 19 A5                   PUSH_imm2              $A519
  $B734  8E E2 00                   PUSH_imm2              $00E2
  $B737  62                         PUSH_qimm   ; inline operand = 2
  $B738  E9 18 C1 0C                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0C
  $B73C  AC F5 CE                   CALL_abs               $CEF5 (msgbox_de54) {bytecode}
  $B73F  3C                         PUSH_quick   ; inline operand = 12
  $B740  E9 8B CF 02                CALL_abs_imm1          $CF8B (draw_label_de6c) {bytecode}, $02
  $B744  6D                         PUSH_qimm   ; inline operand = 13
  $B745  61                         PUSH_qimm   ; inline operand = 1
  $B746  60                         PUSH_qimm   ; inline operand = 0
  $B747  65                         PUSH_qimm   ; inline operand = 5
  $B748  63                         PUSH_qimm   ; inline operand = 3
  $B749  A4 FC 7A                   LOADL_abs              $7AFC (list_page_max)
  $B74C  A6 FE 7A                   LOADR_abs              $7AFE (list_page)
  $B74F  C8                         UCMPGT
  $B750  D8 57 B7                   JUMPF_abs              $B757
  $B753  4D                         LOADL_qimm   ; inline operand = 13
  $B754  D6 60 B7                   JUMP_abs               $B760
 >$B757  A4 FE 7A                   LOADL_abs              $7AFE (list_page)
  $B75A  5D                         LOADR_qimm   ; inline operand = 13
  $B75B  B5                         MULT
  $B75C  B3                         PUSHL
  $B75D  09                         LOADL_quick   ; inline operand = 9
  $B75E  B4                         POPR
  $B75F  BC                         SUB
 >$B760  B3                         PUSHL
  $B761  8E 86 A4                   PUSH_imm2              $A486
  $B764  8E F0 00                   PUSH_imm2              $00F0
  $B767  62                         PUSH_qimm   ; inline operand = 2
  $B768  E9 18 C1 12                CALL_abs_imm1          $C118 (call_in_bank) {native}, $12
  $B76C  2A                         STORE_quick   ; inline operand = 10
  $B76D  0A                         LOADL_quick   ; inline operand = 10
  $B76E  8B FF                      BYTE_LOADR_imm1        -1
  $B770  C0                         CMPEQ
  $B771  D8 F0 B7                   JUMPF_abs              $B7F0
  $B774  A4 FC 7A                   LOADL_abs              $7AFC (list_page_max)
  $B777  D8 EE B7                   JUMPF_abs              $B7EE
  $B77A  8D 13                      BYTE_PUSH_imm1         +19
  $B77C  63                         PUSH_qimm   ; inline operand = 3
  $B77D  E9 3A C4 04                CALL_abs_imm1          $C43A (set_cursor_xy) {bytecode}, $04
  $B781  8E 2F BF                   PUSH_imm2              $BF2F (msg_change)
  $B784  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
 >$B788  AC 90 C1                   CALL_abs               $C190 (input_pending) {bytecode}
  $B78B  D7 88 B7                   JUMPT_abs              $B788
  $B78E  61                         PUSH_qimm   ; inline operand = 1
  $B78F  60                         PUSH_qimm   ; inline operand = 0
  $B790  60                         PUSH_qimm   ; inline operand = 0
  $B791  8D 13                      BYTE_PUSH_imm1         +19
  $B793  62                         PUSH_qimm   ; inline operand = 2
  $B794  61                         PUSH_qimm   ; inline operand = 1
  $B795  8E 86 A4                   PUSH_imm2              $A486
  $B798  8E F0 00                   PUSH_imm2              $00F0
  $B79B  62                         PUSH_qimm   ; inline operand = 2
  $B79C  E9 18 C1 12                CALL_abs_imm1          $C118 (call_in_bank) {native}, $12
  $B7A0  2A                         STORE_quick   ; inline operand = 10
  $B7A1  60                         PUSH_qimm   ; inline operand = 0
  $B7A2  60                         PUSH_qimm   ; inline operand = 0
  $B7A3  61                         PUSH_qimm   ; inline operand = 1
  $B7A4  66                         PUSH_qimm   ; inline operand = 6
  $B7A5  8D 13                      BYTE_PUSH_imm1         +19
  $B7A7  63                         PUSH_qimm   ; inline operand = 3
  $B7A8  67                         PUSH_qimm   ; inline operand = 7
  $B7A9  E9 3F EE 0E                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0E
  $B7AD  0A                         LOADL_quick   ; inline operand = 10
  $B7AE  8B FF                      BYTE_LOADR_imm1        -1
  $B7B0  C0                         CMPEQ
  $B7B1  D8 B6 B7                   JUMPF_abs              $B7B6
  $B7B4  40                         LOADL_qimm   ; inline operand = 0
  $B7B5  CF                         RETURN
 >$B7B6  A4 FE 7A                   LOADL_abs              $7AFE (list_page)
  $B7B9  D0                         INC
  $B7BA  A8 FE 7A                   STORE_abs              $7AFE (list_page)
  $B7BD  A4 FE 7A                   LOADL_abs              $7AFE (list_page)
  $B7C0  A6 FC 7A                   LOADR_abs              $7AFC (list_page_max)
  $B7C3  C8                         UCMPGT
  $B7C4  D8 CB B7                   JUMPF_abs              $B7CB
  $B7C7  40                         LOADL_qimm   ; inline operand = 0
  $B7C8  A8 FE 7A                   STORE_abs              $7AFE (list_page)
 >$B7CB  A4 FE 7A                   LOADL_abs              $7AFE (list_page)
  $B7CE  5D                         LOADR_qimm   ; inline operand = 13
  $B7CF  B5                         MULT
  $B7D0  28                         STORE_quick   ; inline operand = 8
  $B7D1  A4 FC 7A                   LOADL_abs              $7AFC (list_page_max)
  $B7D4  A6 FE 7A                   LOADR_abs              $7AFE (list_page)
  $B7D7  C8                         UCMPGT
  $B7D8  D8 DF B7                   JUMPF_abs              $B7DF
  $B7DB  4D                         LOADL_qimm   ; inline operand = 13
  $B7DC  D6 E2 B7                   JUMP_abs               $B7E2
 >$B7DF  09                         LOADL_quick   ; inline operand = 9
  $B7E0  18                         LOADR_quick   ; inline operand = 8
  $B7E1  BC                         SUB
 >$B7E2  B3                         PUSHL
  $B7E3  08                         LOADL_quick   ; inline operand = 8
  $B7E4  D0                         INC
  $B7E5  B3                         PUSHL
  $B7E6  08                         LOADL_quick   ; inline operand = 8
  $B7E7  D2                         LSHIFT1
  $B7E8  1B                         LOADR_quick   ; inline operand = 11
  $B7E9  BB                         ADD
  $B7EA  B3                         PUSHL
  $B7EB  D6 31 B7                   JUMP_abs               $B731
 >$B7EE  40                         LOADL_qimm   ; inline operand = 0
  $B7EF  CF                         RETURN
 >$B7F0  A4 FE 7A                   LOADL_abs              $7AFE (list_page)
  $B7F3  5D                         LOADR_qimm   ; inline operand = 13
  $B7F4  B5                         MULT
  $B7F5  CD                         SWAP
  $B7F6  0A                         LOADL_quick   ; inline operand = 10
  $B7F7  BB                         ADD
  $B7F8  2A                         STORE_quick   ; inline operand = 10
  $B7F9  0A                         LOADL_quick   ; inline operand = 10
  $B7FA  D1                         DEC
  $B7FB  D2                         LSHIFT1
  $B7FC  1B                         LOADR_quick   ; inline operand = 11
  $B7FD  BB                         ADD
  $B7FE  B0                         DEREF
  $B7FF  CF                         RETURN

; ============================================================
; sub $B800   (frame_off=-46, body @ $B805)
; ============================================================
  $B805  8D 20                      BYTE_PUSH_imm1         +32
  $B807  DE D2 FF                   LEAL_far               $FFD2
  $B80A  B3                         PUSHL
  $B80B  8E E6 79                   PUSH_imm2              $79E6 (palette_buf)
  $B80E  E9 CD E2 06                CALL_abs_imm1          $E2CD (memmove) {bytecode}, $06
  $B812  AC 15 CF                   CALL_abs               $CF15 (msgbox_de5c) {bytecode}
  $B815  8E 0E BE                   PUSH_imm2              $BE0E (msg_recruit_hero)
  $B818  E9 8B CF 02                CALL_abs_imm1          $CF8B (draw_label_de6c) {bytecode}, $02
  $B81C  AC F5 CE                   CALL_abs               $CEF5 (msgbox_de54) {bytecode}
  $B81F  0C                         LOADL_quick   ; inline operand = 12
  $B820  74                         ADD_qimm   ; inline operand = 4
  $B821  D3                         BYTE_DEREF
  $B822  8B 18                      BYTE_LOADR_imm1        +24
  $B824  B5                         MULT
  $B825  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $B828  BB                         ADD
  $B829  2B                         STORE_quick   ; inline operand = 11
  $B82A  8E EA D2                   PUSH_imm2              $D2EA (officer_next4)
  $B82D  8E 47 79                   PUSH_imm2              $7947 (officer_list_buf)
  $B830  3B                         PUSH_quick   ; inline operand = 11
  $B831  E9 5B D4 06                CALL_abs_imm1          $D45B (build_officer_list) {bytecode}, $06
  $B835  26                         STORE_quick   ; inline operand = 6
  $B836  8E 47 79                   PUSH_imm2              $7947 (officer_list_buf)
  $B839  E9 37 93 02                CALL_abs_imm1          $9337 {native}, $02
  $B83D  CD                         SWAP
  $B83E  06                         LOADL_quick   ; inline operand = 6
  $B83F  BC                         SUB
  $B840  26                         STORE_quick   ; inline operand = 6
  $B841  06                         LOADL_quick   ; inline operand = 6
  $B842  5A                         LOADR_qimm   ; inline operand = 10
  $B843  C9                         UCMPGE
  $B844  D8 58 B8                   JUMPF_abs              $B858
  $B847  8D 1E                      BYTE_PUSH_imm1         +30
  $B849  8E 45 A2                   PUSH_imm2              $A245
  $B84C  8E E2 00                   PUSH_imm2              $00E2
  $B84F  62                         PUSH_qimm   ; inline operand = 2
  $B850  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $B854  8A FF 00                   LOADL_imm2             $00FF
  $B857  CF                         RETURN
 >$B858  8E F3 D2                   PUSH_imm2              $D2F3 (officer_next2)
  $B85B  8E 47 79                   PUSH_imm2              $7947 (officer_list_buf)
  $B85E  3B                         PUSH_quick   ; inline operand = 11
  $B85F  E9 5B D4 06                CALL_abs_imm1          $D45B (build_officer_list) {bytecode}, $06
  $B863  26                         STORE_quick   ; inline operand = 6
  $B864  06                         LOADL_quick   ; inline operand = 6
  $B865  D7 79 B8                   JUMPT_abs              $B879
  $B868  8D 1D                      BYTE_PUSH_imm1         +29
  $B86A  8E 45 A2                   PUSH_imm2              $A245
  $B86D  8E E2 00                   PUSH_imm2              $00E2
  $B870  62                         PUSH_qimm   ; inline operand = 2
  $B871  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $B875  8A FF 00                   LOADL_imm2             $00FF
  $B878  CF                         RETURN
 >$B879  3B                         PUSH_quick   ; inline operand = 11
  $B87A  8E 36 BF                   PUSH_imm2              $BF36 (msg_recruit_who)
  $B87D  E9 D1 B6 04                CALL_abs_imm1          $B6D1 (select_officer_paged) {bytecode}, $04
  $B881  2A                         STORE_quick   ; inline operand = 10
  $B882  D7 A6 B8                   JUMPT_abs              $B8A6
  $B885  8D 20                      BYTE_PUSH_imm1         +32
  $B887  8E E6 79                   PUSH_imm2              $79E6 (palette_buf)
  $B88A  DE D2 FF                   LEAL_far               $FFD2
  $B88D  B3                         PUSHL
  $B88E  E9 CD E2 06                CALL_abs_imm1          $E2CD (memmove) {bytecode}, $06
  $B892  60                         PUSH_qimm   ; inline operand = 0
  $B893  E9 5B 8B 02                CALL_abs_imm1          $8B5B {native}, $02
  $B897  8E 09 A5                   PUSH_imm2              $A509
  $B89A  8E E2 00                   PUSH_imm2              $00E2
  $B89D  62                         PUSH_qimm   ; inline operand = 2
  $B89E  E9 18 C1 06                CALL_abs_imm1          $C118 (call_in_bank) {native}, $06
  $B8A2  8A FF 00                   LOADL_imm2             $00FF
  $B8A5  CF                         RETURN
 >$B8A6  0A                         LOADL_quick   ; inline operand = 10
  $B8A7  8F 11                      BYTE_ADD_imm1          +17
  $B8A9  D3                         BYTE_DEREF
  $B8AA  8B 3F                      BYTE_LOADR_imm1        +63
  $B8AC  DA                         AND
  $B8AD  8B 21                      BYTE_LOADR_imm1        +33
  $B8AF  C0                         CMPEQ
  $B8B0  D8 D0 B8                   JUMPF_abs              $B8D0
  $B8B3  8D 20                      BYTE_PUSH_imm1         +32
  $B8B5  8E E6 79                   PUSH_imm2              $79E6 (palette_buf)
  $B8B8  DE D2 FF                   LEAL_far               $FFD2
  $B8BB  B3                         PUSHL
  $B8BC  E9 CD E2 06                CALL_abs_imm1          $E2CD (memmove) {bytecode}, $06
  $B8C0  60                         PUSH_qimm   ; inline operand = 0
  $B8C1  E9 5B 8B 02                CALL_abs_imm1          $8B5B {native}, $02
  $B8C5  8E 43 BF                   PUSH_imm2              $BF43 (msg_you_cannot_meet_this_person)
  $B8C8  E9 8B CF 02                CALL_abs_imm1          $CF8B (draw_label_de6c) {bytecode}, $02
  $B8CC  8A FF 00                   LOADL_imm2             $00FF
  $B8CF  CF                         RETURN
 >$B8D0  61                         PUSH_qimm   ; inline operand = 1
  $B8D1  DE F3 FF                   LEAL_far               $FFF3
  $B8D4  B3                         PUSHL
  $B8D5  0A                         LOADL_quick   ; inline operand = 10
  $B8D6  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $B8D9  BC                         SUB
  $B8DA  8B 12                      BYTE_LOADR_imm1        +18
  $B8DC  B8                         UDIV
  $B8DD  8B 18                      BYTE_LOADR_imm1        +24
  $B8DF  B5                         MULT
  $B8E0  8C 17 80                   LOADR_imm2             $8017
  $B8E3  BB                         ADD
  $B8E4  B3                         PUSHL
  $B8E5  8E FB 00                   PUSH_imm2              $00FB
  $B8E8  61                         PUSH_qimm   ; inline operand = 1
  $B8E9  E9 DC F2 0A                CALL_abs_imm1          $F2DC (memcpy_banked) {native}, $0A
  $B8ED  A0 F3 FF                   BYTE_LOADL_far         $FFF3
  $B8F0  8C 80 00                   LOADR_imm2             $0080
  $B8F3  DA                         AND
  $B8F4  29                         STORE_quick   ; inline operand = 9
  $B8F5  61                         PUSH_qimm   ; inline operand = 1
  $B8F6  61                         PUSH_qimm   ; inline operand = 1
  $B8F7  6C                         PUSH_qimm   ; inline operand = 12
  $B8F8  62                         PUSH_qimm   ; inline operand = 2
  $B8F9  60                         PUSH_qimm   ; inline operand = 0
  $B8FA  8E A5 A7                   PUSH_imm2              $A7A5
  $B8FD  8E F0 00                   PUSH_imm2              $00F0
  $B900  62                         PUSH_qimm   ; inline operand = 2
  $B901  E9 18 C1 10                CALL_abs_imm1          $C118 (call_in_bank) {native}, $10
  $B905  8E F3 00                   PUSH_imm2              $00F3
  $B908  8E 24 BA                   PUSH_imm2              $BA24
  $B90B  8E D8 B7                   PUSH_imm2              $B7D8
  $B90E  68                         PUSH_qimm   ; inline operand = 8
  $B90F  8D 1C                      BYTE_PUSH_imm1         +28
  $B911  6C                         PUSH_qimm   ; inline operand = 12
  $B912  62                         PUSH_qimm   ; inline operand = 2
  $B913  68                         PUSH_qimm   ; inline operand = 8
  $B914  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $B918  3A                         PUSH_quick   ; inline operand = 10
  $B919  6D                         PUSH_qimm   ; inline operand = 13
  $B91A  63                         PUSH_qimm   ; inline operand = 3
  $B91B  8E E1 B3                   PUSH_imm2              $B3E1
  $B91E  8E F0 00                   PUSH_imm2              $00F0
  $B921  62                         PUSH_qimm   ; inline operand = 2
  $B922  E9 18 C1 0C                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0C
  $B926  62                         PUSH_qimm   ; inline operand = 2
  $B927  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $B92B  27                         STORE_quick   ; inline operand = 7
  $B92C  3A                         PUSH_quick   ; inline operand = 10
  $B92D  3C                         PUSH_quick   ; inline operand = 12
  $B92E  8E 5D A2                   PUSH_imm2              $A25D
  $B931  8E E2 00                   PUSH_imm2              $00E2
  $B934  62                         PUSH_qimm   ; inline operand = 2
  $B935  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
  $B939  D8 95 B9                   JUMPF_abs              $B995
  $B93C  0A                         LOADL_quick   ; inline operand = 10
  $B93D  73                         ADD_qimm   ; inline operand = 3
  $B93E  B3                         PUSHL
  $B93F  0C                         LOADL_quick   ; inline operand = 12
  $B940  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $B943  BC                         SUB
  $B944  8B 12                      BYTE_LOADR_imm1        +18
  $B946  B8                         UDIV
  $B947  D4                         BYTE_POPSTORE
  $B948  0A                         LOADL_quick   ; inline operand = 10
  $B949  8F 11                      BYTE_ADD_imm1          +17
  $B94B  D3                         BYTE_DEREF
  $B94C  8B 3F                      BYTE_LOADR_imm1        +63
  $B94E  DA                         AND
  $B94F  8B 37                      BYTE_LOADR_imm1        +55
  $B951  C0                         CMPEQ
  $B952  D8 66 B9                   JUMPF_abs              $B966
  $B955  0A                         LOADL_quick   ; inline operand = 10
  $B956  7D                         ADD_qimm   ; inline operand = 13
  $B957  B3                         PUSHL
  $B958  A5 F9 71                   BYTE_LOADL_abs         $71F9 (difficulty)
  $B95B  B3                         PUSHL
  $B95C  66                         PUSH_qimm   ; inline operand = 6
  $B95D  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $B961  8F 1E                      BYTE_ADD_imm1          +30
  $B963  D6 74 B9                   JUMP_abs               $B974
 >$B966  0A                         LOADL_quick   ; inline operand = 10
  $B967  7D                         ADD_qimm   ; inline operand = 13
  $B968  B3                         PUSHL
  $B969  A5 F9 71                   BYTE_LOADL_abs         $71F9 (difficulty)
  $B96C  B3                         PUSHL
  $B96D  66                         PUSH_qimm   ; inline operand = 6
  $B96E  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $B972  8F 19                      BYTE_ADD_imm1          +25
 >$B974  B4                         POPR
  $B975  BC                         SUB
  $B976  D4                         BYTE_POPSTORE
  $B977  65                         PUSH_qimm   ; inline operand = 5
  $B978  3A                         PUSH_quick   ; inline operand = 10
  $B979  E9 18 D2 04                CALL_abs_imm1          $D218 (set_officer_type) {bytecode}, $04
  $B97D  3A                         PUSH_quick   ; inline operand = 10
  $B97E  3B                         PUSH_quick   ; inline operand = 11
  $B97F  3B                         PUSH_quick   ; inline operand = 11
  $B980  E9 B3 DA 06                CALL_abs_imm1          $DAB3 (list_relink_u2_i4) {bytecode}, $06
  $B984  8A E8 BE                   LOADL_imm2             $BEE8 (msg_s_has_decidedto_join_your)
  $B987  28                         STORE_quick   ; inline operand = 8
  $B988  09                         LOADL_quick   ; inline operand = 9
  $B989  D8 91 B9                   JUMPF_abs              $B991
  $B98C  07                         LOADL_quick   ; inline operand = 7
  $B98D  73                         ADD_qimm   ; inline operand = 3
  $B98E  D6 B2 B9                   JUMP_abs               $B9B2
 >$B991  45                         LOADL_qimm   ; inline operand = 5
  $B992  D6 B2 B9                   JUMP_abs               $B9B2
 >$B995  65                         PUSH_qimm   ; inline operand = 5
  $B996  E9 97 DC 02                CALL_abs_imm1          $DC97 (roll_percent) {bytecode}, $02
  $B99A  D8 A5 B9                   JUMPF_abs              $B9A5
  $B99D  61                         PUSH_qimm   ; inline operand = 1
  $B99E  0C                         LOADL_quick   ; inline operand = 12
  $B99F  7E                         ADD_qimm   ; inline operand = 14
  $B9A0  B3                         PUSHL
  $B9A1  E9 75 E1 04                CALL_abs_imm1          $E175 (sub_word_saturating) {bytecode}, $04
 >$B9A5  8A 0C BF                   LOADL_imm2             $BF0C (msg_it_was_impossible_to_recruit)
  $B9A8  28                         STORE_quick   ; inline operand = 8
  $B9A9  09                         LOADL_quick   ; inline operand = 9
  $B9AA  D8 B1 B9                   JUMPF_abs              $B9B1
  $B9AD  07                         LOADL_quick   ; inline operand = 7
  $B9AE  D6 B2 B9                   JUMP_abs               $B9B2
 >$B9B1  42                         LOADL_qimm   ; inline operand = 2
 >$B9B2  27                         STORE_quick   ; inline operand = 7
  $B9B3  8E F3 00                   PUSH_imm2              $00F3
  $B9B6  60                         PUSH_qimm   ; inline operand = 0
  $B9B7  8E B8 B8                   PUSH_imm2              $B8B8
  $B9BA  66                         PUSH_qimm   ; inline operand = 6
  $B9BB  8D 15                      BYTE_PUSH_imm1         +21
  $B9BD  6D                         PUSH_qimm   ; inline operand = 13
  $B9BE  68                         PUSH_qimm   ; inline operand = 8
  $B9BF  68                         PUSH_qimm   ; inline operand = 8
  $B9C0  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $B9C4  6E                         PUSH_qimm   ; inline operand = 14
  $B9C5  69                         PUSH_qimm   ; inline operand = 9
  $B9C6  E9 3A C4 04                CALL_abs_imm1          $C43A (set_cursor_xy) {bytecode}, $04
  $B9CA  07                         LOADL_quick   ; inline operand = 7
  $B9CB  D2                         LSHIFT1
  $B9CC  8C 1D BE                   LOADR_imm2             $BE1D
  $B9CF  BB                         ADD
  $B9D0  B0                         DEREF
  $B9D1  B3                         PUSHL
  $B9D2  8E 63 BF                   PUSH_imm2              $BF63
  $B9D5  E9 87 C6 04                CALL_abs_imm1          $C687 (draw_format) {bytecode}, $04
  $B9D9  3A                         PUSH_quick   ; inline operand = 10
  $B9DA  E9 B8 D1 02                CALL_abs_imm1          $D1B8 (load_char_record) {bytecode}, $02
  $B9DE  B3                         PUSHL
  $B9DF  38                         PUSH_quick   ; inline operand = 8
  $B9E0  E9 55 CF 04                CALL_abs_imm1          $CF55 (draw_titled_de68) {bytecode}, $04
  $B9E4  61                         PUSH_qimm   ; inline operand = 1
  $B9E5  E9 5A D6 02                CALL_abs_imm1          $D65A (delay_abortable) {bytecode}, $02
  $B9E9  8E 42 A8                   PUSH_imm2              $A842
  $B9EC  8E F0 00                   PUSH_imm2              $00F0
  $B9EF  62                         PUSH_qimm   ; inline operand = 2
  $B9F0  E9 18 C1 06                CALL_abs_imm1          $C118 (call_in_bank) {native}, $06
  $B9F4  4D                         LOADL_qimm   ; inline operand = 13
  $B9F5  CF                         RETURN

