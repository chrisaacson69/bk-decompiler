VM bytecode disassembly
  ROM:          Bandit Kings of Ancient China (USA).nes
  mode:         bulk dump of bank 3
  opcode spec:  vm-opcodes-v2.toml via nobunaga_vm.OPCODE_INFO (execution-validated lengths)
  labels:       0 CPU addresses named

  bank 3: found 45 bytecode-subroutine stubs

; ============================================================
; sub $A003   (frame_off=+0, body @ $A008)
; ============================================================
  $A008  A5 B4 7A                   BYTE_LOADL_abs         $7AB4 (cur_command)
  $A00B  55                         LOADR_qimm   ; inline operand = 5
  $A00C  C6                         UCMPLT
  $A00D  D8 1F A0                   JUMPF_abs              $A01F
  $A010  AA B2 7A                   PUSH_abs               $7AB2 (cur_prefecture)
  $A013  A5 B4 7A                   BYTE_LOADL_abs         $7AB4 (cur_command)
  $A016  D2                         LSHIFT1
  $A017  8C F6 BA                   LOADR_imm2             $BAF6 (dispatch_cmd)
  $A01A  BB                         ADD
  $A01B  B0                         DEREF
  $A01C  EA 02                      CALLPTR_imm1           $02
  $A01E  CF                         RETURN
 >$A01F  CF                         RETURN

; ============================================================
; sub $A020   (frame_off=-10, body @ $A025)
; ============================================================
  $A025  DE F6 FF                   LEAL_far               $FFF6
  $A028  B3                         PUSHL
  $A029  3C                         PUSH_quick   ; inline operand = 12
  $A02A  8E 4F A0                   PUSH_imm2              $A04F
  $A02D  8E F0 00                   PUSH_imm2              $00F0
  $A030  62                         PUSH_qimm   ; inline operand = 2
  $A031  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
  $A035  DE F6 FF                   LEAL_far               $FFF6
 >$A038  2B                         STORE_quick   ; inline operand = 11
  $A039  0B                         LOADL_quick   ; inline operand = 11
  $A03A  D3                         BYTE_DEREF
  $A03B  8C FF 00                   LOADR_imm2             $00FF
  $A03E  C1                         CMPNE
  $A03F  D7 44 A0                   JUMPT_abs              $A044
  $A042  40                         LOADL_qimm   ; inline operand = 0
  $A043  CF                         RETURN
 >$A044  0B                         LOADL_quick   ; inline operand = 11
  $A045  D3                         BYTE_DEREF
  $A046  8B 18                      BYTE_LOADR_imm1        +24
  $A048  B5                         MULT
  $A049  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $A04C  BB                         ADD
  $A04D  B3                         PUSHL
  $A04E  3C                         PUSH_quick   ; inline operand = 12
  $A04F  E9 53 D0 04                CALL_abs_imm1          $D053 (officers_same_sub3) {bytecode}, $04
  $A053  D7 58 A0                   JUMPT_abs              $A058
  $A056  41                         LOADL_qimm   ; inline operand = 1
  $A057  CF                         RETURN
 >$A058  0B                         LOADL_quick   ; inline operand = 11
  $A059  D0                         INC
  $A05A  D6 38 A0                   JUMP_abs               $A038

; ============================================================
; sub $A05D   (frame_off=-84, body @ $A062)
; ============================================================
  $A062  8A 48 BB                   LOADL_imm2             $BB48 (msg_take_who_to_battle)
  $A065  85 AC                      STORE_near             $AC
  $A067  AC 15 CF                   CALL_abs               $CF15 (msgbox_de5c) {bytecode}
  $A06A  8E 3B BB                   PUSH_imm2              $BB3B (msg_go_to_war)
  $A06D  E9 8B CF 02                CALL_abs_imm1          $CF8B (draw_label_de6c) {bytecode}, $02
  $A071  8E 60 BB                   PUSH_imm2              $BB60
  $A074  E9 8B CF 02                CALL_abs_imm1          $CF8B (draw_label_de6c) {bytecode}, $02
  $A078  0C                         LOADL_quick   ; inline operand = 12
  $A079  76                         ADD_qimm   ; inline operand = 6
  $A07A  B0                         DEREF
  $A07B  D8 84 A0                   JUMPF_abs              $A084
  $A07E  0C                         LOADL_quick   ; inline operand = 12
  $A07F  78                         ADD_qimm   ; inline operand = 8
  $A080  B0                         DEREF
  $A081  D7 94 A0                   JUMPT_abs              $A094
 >$A084  61                         PUSH_qimm   ; inline operand = 1
  $A085  8E 45 A2                   PUSH_imm2              $A245
  $A088  8E E2 00                   PUSH_imm2              $00E2
  $A08B  62                         PUSH_qimm   ; inline operand = 2
  $A08C  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $A090  8A FF 00                   LOADL_imm2             $00FF
  $A093  CF                         RETURN
 >$A094  3C                         PUSH_quick   ; inline operand = 12
  $A095  E9 2A 93 02                CALL_abs_imm1          $932A {native}, $02
  $A099  D8 AC A0                   JUMPF_abs              $A0AC
  $A09C  62                         PUSH_qimm   ; inline operand = 2
  $A09D  8E 45 A2                   PUSH_imm2              $A245
  $A0A0  8E E2 00                   PUSH_imm2              $00E2
  $A0A3  62                         PUSH_qimm   ; inline operand = 2
  $A0A4  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $A0A8  8A FF 00                   LOADL_imm2             $00FF
  $A0AB  CF                         RETURN
 >$A0AC  3C                         PUSH_quick   ; inline operand = 12
  $A0AD  E9 20 A0 02                CALL_abs_imm1          $A020 (has_enemy_neighbor) {bytecode}, $02
  $A0B1  D7 C5 A0                   JUMPT_abs              $A0C5
  $A0B4  8D 28                      BYTE_PUSH_imm1         +40
  $A0B6  8E 45 A2                   PUSH_imm2              $A245
  $A0B9  8E E2 00                   PUSH_imm2              $00E2
  $A0BC  62                         PUSH_qimm   ; inline operand = 2
  $A0BD  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $A0C1  8A FF 00                   LOADL_imm2             $00FF
  $A0C4  CF                         RETURN
 >$A0C5  6A                         PUSH_qimm   ; inline operand = 10
  $A0C6  60                         PUSH_qimm   ; inline operand = 0
  $A0C7  DE B6 FF                   LEAL_far               $FFB6
  $A0CA  B3                         PUSHL
  $A0CB  3C                         PUSH_quick   ; inline operand = 12
  $A0CC  87 AC                      PUSH_near              $AC
  $A0CE  E9 5C 8E 0A                CALL_abs_imm1          $8E5C {native}, $0A
  $A0D2  2B                         STORE_quick   ; inline operand = 11
  $A0D3  D7 E5 A0                   JUMPT_abs              $A0E5
  $A0D6  8E 09 A5                   PUSH_imm2              $A509
  $A0D9  8E E2 00                   PUSH_imm2              $00E2
  $A0DC  62                         PUSH_qimm   ; inline operand = 2
  $A0DD  E9 18 C1 06                CALL_abs_imm1          $C118 (call_in_bank) {native}, $06
  $A0E1  8A FF 00                   LOADL_imm2             $00FF
  $A0E4  CF                         RETURN
 >$A0E5  3B                         PUSH_quick   ; inline operand = 11
  $A0E6  DE B6 FF                   LEAL_far               $FFB6
  $A0E9  B3                         PUSHL
  $A0EA  8E 1D A2                   PUSH_imm2              $A21D
  $A0ED  8E E2 00                   PUSH_imm2              $00E2
  $A0F0  62                         PUSH_qimm   ; inline operand = 2
  $A0F1  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
  $A0F5  85 AE                      STORE_near             $AE
 >$A0F7  AC F5 CE                   CALL_abs               $CEF5 (msgbox_de54) {bytecode}
  $A0FA  60                         PUSH_qimm   ; inline operand = 0
  $A0FB  8E C8 D0                   PUSH_imm2              $D0C8 (record_list_has)
  $A0FE  3C                         PUSH_quick   ; inline operand = 12
  $A0FF  60                         PUSH_qimm   ; inline operand = 0
  $A100  8E EE A8                   PUSH_imm2              $A8EE
  $A103  8E F0 00                   PUSH_imm2              $00F0
  $A106  62                         PUSH_qimm   ; inline operand = 2
  $A107  E9 18 C1 0E                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0E
  $A10B  85 B4                      STORE_near             $B4
  $A10D  D7 1F A1                   JUMPT_abs              $A11F
  $A110  8E 09 A5                   PUSH_imm2              $A509
  $A113  8E E2 00                   PUSH_imm2              $00E2
  $A116  62                         PUSH_qimm   ; inline operand = 2
  $A117  E9 18 C1 06                CALL_abs_imm1          $C118 (call_in_bank) {native}, $06
  $A11B  8A FF 00                   LOADL_imm2             $00FF
  $A11E  CF                         RETURN
 >$A11F  81 B4                      LOADL_near             $B4
  $A121  8F 16                      BYTE_ADD_imm1          +22
  $A123  B0                         DEREF
  $A124  D8 F7 A0                   JUMPF_abs              $A0F7
  $A127  AC F5 CE                   CALL_abs               $CEF5 (msgbox_de54) {bytecode}
  $A12A  87 B4                      PUSH_near              $B4
  $A12C  E9 2A 93 02                CALL_abs_imm1          $932A {native}, $02
  $A130  D8 43 A1                   JUMPF_abs              $A143
  $A133  62                         PUSH_qimm   ; inline operand = 2
  $A134  8E 45 A2                   PUSH_imm2              $A245
  $A137  8E E2 00                   PUSH_imm2              $00E2
  $A13A  62                         PUSH_qimm   ; inline operand = 2
  $A13B  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $A13F  8A FF 00                   LOADL_imm2             $00FF
  $A142  CF                         RETURN
 >$A143  81 B4                      LOADL_near             $B4
  $A145  8F 16                      BYTE_ADD_imm1          +22
  $A147  B0                         DEREF
  $A148  8F 11                      BYTE_ADD_imm1          +17
  $A14A  D3                         BYTE_DEREF
  $A14B  8B 3F                      BYTE_LOADR_imm1        +63
  $A14D  DA                         AND
  $A14E  D7 83 A1                   JUMPT_abs              $A183
  $A151  0C                         LOADL_quick   ; inline operand = 12
  $A152  8F 16                      BYTE_ADD_imm1          +22
  $A154  B0                         DEREF
  $A155  73                         ADD_qimm   ; inline operand = 3
  $A156  D3                         BYTE_DEREF
  $A157  8B 12                      BYTE_LOADR_imm1        +18
  $A159  B5                         MULT
  $A15A  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $A15D  BB                         ADD
  $A15E  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $A161  BC                         SUB
  $A162  8B 12                      BYTE_LOADR_imm1        +18
  $A164  B8                         UDIV
  $A165  B3                         PUSHL
  $A166  E9 69 C1 02                CALL_abs_imm1          $C169 {native}, $02
  $A16A  D2                         LSHIFT1
  $A16B  8C 59 72                   LOADR_imm2             $7259
  $A16E  BB                         ADD
  $A16F  B0                         DEREF
  $A170  D7 83 A1                   JUMPT_abs              $A183
  $A173  63                         PUSH_qimm   ; inline operand = 3
  $A174  8E 45 A2                   PUSH_imm2              $A245
  $A177  8E E2 00                   PUSH_imm2              $00E2
  $A17A  62                         PUSH_qimm   ; inline operand = 2
  $A17B  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $A17F  8A FF 00                   LOADL_imm2             $00FF
  $A182  CF                         RETURN
 >$A183  87 B4                      PUSH_near              $B4
  $A185  3C                         PUSH_quick   ; inline operand = 12
  $A186  E9 53 D0 04                CALL_abs_imm1          $D053 (officers_same_sub3) {bytecode}, $04
  $A18A  D8 98 A1                   JUMPF_abs              $A198
  $A18D  8E 63 BB                   PUSH_imm2              $BB63 (msg_that_prefecture_isone_of_ours)
  $A190  E9 8B CF 02                CALL_abs_imm1          $CF8B (draw_label_de6c) {bytecode}, $02
  $A194  8A FF 00                   LOADL_imm2             $00FF
  $A197  CF                         RETURN
 >$A198  87 B4                      PUSH_near              $B4
  $A19A  E9 B9 98 02                CALL_abs_imm1          $98B9 {native}, $02
  $A19E  D7 EC A1                   JUMPT_abs              $A1EC
  $A1A1  81 B4                      LOADL_near             $B4
  $A1A3  8F 16                      BYTE_ADD_imm1          +22
  $A1A5  B0                         DEREF
  $A1A6  73                         ADD_qimm   ; inline operand = 3
  $A1A7  D3                         BYTE_DEREF
  $A1A8  8B 12                      BYTE_LOADR_imm1        +18
  $A1AA  B5                         MULT
  $A1AB  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $A1AE  BB                         ADD
  $A1AF  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $A1B2  BC                         SUB
  $A1B3  8B 12                      BYTE_LOADR_imm1        +18
  $A1B5  B8                         UDIV
  $A1B6  B3                         PUSHL
  $A1B7  E9 69 C1 02                CALL_abs_imm1          $C169 {native}, $02
  $A1BB  B3                         PUSHL
  $A1BC  0C                         LOADL_quick   ; inline operand = 12
  $A1BD  8F 16                      BYTE_ADD_imm1          +22
  $A1BF  B0                         DEREF
  $A1C0  73                         ADD_qimm   ; inline operand = 3
  $A1C1  D3                         BYTE_DEREF
  $A1C2  8B 12                      BYTE_LOADR_imm1        +18
  $A1C4  B5                         MULT
  $A1C5  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $A1C8  BB                         ADD
  $A1C9  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $A1CC  BC                         SUB
  $A1CD  8B 12                      BYTE_LOADR_imm1        +18
  $A1CF  B8                         UDIV
  $A1D0  B3                         PUSHL
  $A1D1  E9 69 C1 02                CALL_abs_imm1          $C169 {native}, $02
  $A1D5  5B                         LOADR_qimm   ; inline operand = 11
  $A1D6  B5                         MULT
  $A1D7  B4                         POPR
  $A1D8  BB                         ADD
  $A1D9  8C C1 72                   LOADR_imm2             $72C1
  $A1DC  BB                         ADD
  $A1DD  D3                         BYTE_DEREF
  $A1DE  D8 EC A1                   JUMPF_abs              $A1EC
  $A1E1  8E 85 BB                   PUSH_imm2              $BB85 (msg_we_are_alliedwith_that_prefecture)
  $A1E4  E9 8B CF 02                CALL_abs_imm1          $CF8B (draw_label_de6c) {bytecode}, $02
  $A1E8  8A FF 00                   LOADL_imm2             $00FF
  $A1EB  CF                         RETURN
 >$A1EC  AC 15 CF                   CALL_abs               $CF15 (msgbox_de5c) {bytecode}
  $A1EF  87 AE                      PUSH_near              $AE
  $A1F1  8E AB BB                   PUSH_imm2              $BBAB (msg_d_provisions_for_30_days)
  $A1F4  E9 55 CF 04                CALL_abs_imm1          $CF55 (draw_titled_de68) {bytecode}, $04
  $A1F8  0C                         LOADL_quick   ; inline operand = 12
  $A1F9  78                         ADD_qimm   ; inline operand = 8
  $A1FA  B0                         DEREF
  $A1FB  B3                         PUSHL
  $A1FC  61                         PUSH_qimm   ; inline operand = 1
  $A1FD  8E CD BB                   PUSH_imm2              $BBCD (msg_take_how_many_provisionswith_you)
  $A200  E9 F4 CD 06                CALL_abs_imm1          $CDF4 (prompt_number) {bytecode}, $06
  $A204  85 B2                      STORE_near             $B2
  $A206  8B FF                      BYTE_LOADR_imm1        -1
  $A208  C0                         CMPEQ
  $A209  D8 1B A2                   JUMPF_abs              $A21B
  $A20C  8E 09 A5                   PUSH_imm2              $A509
  $A20F  8E E2 00                   PUSH_imm2              $00E2
  $A212  62                         PUSH_qimm   ; inline operand = 2
  $A213  E9 18 C1 06                CALL_abs_imm1          $C118 (call_in_bank) {native}, $06
  $A217  8A FF 00                   LOADL_imm2             $00FF
  $A21A  CF                         RETURN
 >$A21B  AC F5 CE                   CALL_abs               $CEF5 (msgbox_de54) {bytecode}
  $A21E  AC 89 CE                   CALL_abs               $CE89 (confirm_dialog_de3a) {bytecode}
  $A221  D7 33 A2                   JUMPT_abs              $A233
  $A224  8E 09 A5                   PUSH_imm2              $A509
  $A227  8E E2 00                   PUSH_imm2              $00E2
  $A22A  62                         PUSH_qimm   ; inline operand = 2
  $A22B  E9 18 C1 06                CALL_abs_imm1          $C118 (call_in_bank) {native}, $06
  $A22F  8A FF 00                   LOADL_imm2             $00FF
  $A232  CF                         RETURN
 >$A233  87 B2                      PUSH_near              $B2
  $A235  3B                         PUSH_quick   ; inline operand = 11
  $A236  DE B6 FF                   LEAL_far               $FFB6
  $A239  B3                         PUSHL
  $A23A  87 B4                      PUSH_near              $B4
  $A23C  3C                         PUSH_quick   ; inline operand = 12
  $A23D  E9 02 91 0A                CALL_abs_imm1          $9102 {native}, $0A
  $A241  41                         LOADL_qimm   ; inline operand = 1
  $A242  A9 FA 71                   BYTE_STORE_abs         $71FA (pending_event)
  $A245  40                         LOADL_qimm   ; inline operand = 0
  $A246  CF                         RETURN

; ============================================================
; sub $A247   (frame_off=-2, body @ $A24C)
; ============================================================
  $A24C  0C                         LOADL_quick   ; inline operand = 12
  $A24D  8F 15                      BYTE_ADD_imm1          +21
  $A24F  D3                         BYTE_DEREF
  $A250  57                         LOADR_qimm   ; inline operand = 7
  $A251  DA                         AND
  $A252  D7 65 A2                   JUMPT_abs              $A265
  $A255  64                         PUSH_qimm   ; inline operand = 4
  $A256  8E 45 A2                   PUSH_imm2              $A245
  $A259  8E E2 00                   PUSH_imm2              $00E2
  $A25C  62                         PUSH_qimm   ; inline operand = 2
  $A25D  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $A261  8A FF 00                   LOADL_imm2             $00FF
  $A264  CF                         RETURN
 >$A265  AC 15 CF                   CALL_abs               $CF15 (msgbox_de5c) {bytecode}
  $A268  8E 12 BB                   PUSH_imm2              $BB12 (msg_beasts)
  $A26B  E9 8B CF 02                CALL_abs_imm1          $CF8B (draw_label_de6c) {bytecode}, $02
  $A26F  61                         PUSH_qimm   ; inline operand = 1
  $A270  E9 5B 8B 02                CALL_abs_imm1          $8B5B {native}, $02
 >$A274  AC F5 CE                   CALL_abs               $CEF5 (msgbox_de54) {bytecode}
  $A277  8E C0 83                   PUSH_imm2              $83C0
  $A27A  8E FC D2                   PUSH_imm2              $D2FC (deref_word)
  $A27D  3C                         PUSH_quick   ; inline operand = 12
  $A27E  8E 1C BB                   PUSH_imm2              $BB1C (msg_who_will_go_on_theexpedition)
  $A281  E9 AA 8C 08                CALL_abs_imm1          $8CAA {native}, $08
  $A285  2B                         STORE_quick   ; inline operand = 11
  $A286  D7 9D A2                   JUMPT_abs              $A29D
  $A289  60                         PUSH_qimm   ; inline operand = 0
  $A28A  E9 5B 8B 02                CALL_abs_imm1          $8B5B {native}, $02
  $A28E  8E 09 A5                   PUSH_imm2              $A509
  $A291  8E E2 00                   PUSH_imm2              $00E2
  $A294  62                         PUSH_qimm   ; inline operand = 2
  $A295  E9 18 C1 06                CALL_abs_imm1          $C118 (call_in_bank) {native}, $06
  $A299  8A FF 00                   LOADL_imm2             $00FF
  $A29C  CF                         RETURN
 >$A29D  61                         PUSH_qimm   ; inline operand = 1
  $A29E  3B                         PUSH_quick   ; inline operand = 11
  $A29F  8E A2 A1                   PUSH_imm2              $A1A2
  $A2A2  8E F0 00                   PUSH_imm2              $00F0
  $A2A5  62                         PUSH_qimm   ; inline operand = 2
  $A2A6  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
  $A2AA  D8 74 A2                   JUMPF_abs              $A274
  $A2AD  0C                         LOADL_quick   ; inline operand = 12
  $A2AE  8F 15                      BYTE_ADD_imm1          +21
  $A2B0  D3                         BYTE_DEREF
  $A2B1  8B 18                      BYTE_LOADR_imm1        +24
  $A2B3  DA                         AND
  $A2B4  53                         LOADR_qimm   ; inline operand = 3
  $A2B5  BE                         URSHIFT
  $A2B6  B3                         PUSHL
  $A2B7  3B                         PUSH_quick   ; inline operand = 11
  $A2B8  E9 9F A3 04                CALL_abs_imm1          $A39F (resolve_beast_fight) {bytecode}, $04
  $A2BC  41                         LOADL_qimm   ; inline operand = 1
  $A2BD  CF                         RETURN

; ============================================================
; sub $A2BE   (frame_off=-4, body @ $A2C3)
; ============================================================
  $A2C3  AC 15 CF                   CALL_abs               $CF15 (msgbox_de5c) {bytecode}
  $A2C6  8E 00 BB                   PUSH_imm2              $BB00 (msg_do_which)
  $A2C9  E9 8B CF 02                CALL_abs_imm1          $CF8B (draw_label_de6c) {bytecode}, $02
  $A2CD  61                         PUSH_qimm   ; inline operand = 1
  $A2CE  61                         PUSH_qimm   ; inline operand = 1
  $A2CF  62                         PUSH_qimm   ; inline operand = 2
  $A2D0  61                         PUSH_qimm   ; inline operand = 1
  $A2D1  8E F2 A5                   PUSH_imm2              $A5F2
  $A2D4  8E F0 00                   PUSH_imm2              $00F0
  $A2D7  62                         PUSH_qimm   ; inline operand = 2
  $A2D8  E9 18 C1 0E                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0E
  $A2DC  2B                         STORE_quick   ; inline operand = 11
  $A2DD  8B FF                      BYTE_LOADR_imm1        -1
  $A2DF  C0                         CMPEQ
  $A2E0  D8 F2 A2                   JUMPF_abs              $A2F2
  $A2E3  8E 09 A5                   PUSH_imm2              $A509
  $A2E6  8E E2 00                   PUSH_imm2              $00E2
  $A2E9  62                         PUSH_qimm   ; inline operand = 2
  $A2EA  E9 18 C1 06                CALL_abs_imm1          $C118 (call_in_bank) {native}, $06
  $A2EE  8A FF 00                   LOADL_imm2             $00FF
  $A2F1  CF                         RETURN
 >$A2F2  0B                         LOADL_quick   ; inline operand = 11
  $A2F3  51                         LOADR_qimm   ; inline operand = 1
  $A2F4  C0                         CMPEQ
  $A2F5  D8 00 A3                   JUMPF_abs              $A300
  $A2F8  3C                         PUSH_quick   ; inline operand = 12
  $A2F9  E9 5D A0 02                CALL_abs_imm1          $A05D (cmd_war) {bytecode}, $02
  $A2FD  D6 0B A3                   JUMP_abs               $A30B
 >$A300  0B                         LOADL_quick   ; inline operand = 11
  $A301  52                         LOADR_qimm   ; inline operand = 2
  $A302  C0                         CMPEQ
  $A303  D8 0C A3                   JUMPF_abs              $A30C
  $A306  3C                         PUSH_quick   ; inline operand = 12
  $A307  E9 47 A2 02                CALL_abs_imm1          $A247 (cmd_hunt_beasts) {bytecode}, $02
 >$A30B  2A                         STORE_quick   ; inline operand = 10
 >$A30C  0A                         LOADL_quick   ; inline operand = 10
  $A30D  CF                         RETURN

; ============================================================
; sub $A30E   (frame_off=-10, body @ $A313)
; ============================================================
  $A313  0D                         LOADL_quick   ; inline operand = 13
  $A314  1D                         LOADR_quick   ; inline operand = 13
  $A315  B5                         MULT
  $A316  2B                         STORE_quick   ; inline operand = 11
  $A317  89 64                      BYTE_LOADL_imm1        +100
  $A319  1D                         LOADR_quick   ; inline operand = 13
  $A31A  BC                         SUB
  $A31B  2A                         STORE_quick   ; inline operand = 10
  $A31C  0A                         LOADL_quick   ; inline operand = 10
  $A31D  1A                         LOADR_quick   ; inline operand = 10
  $A31E  B5                         MULT
  $A31F  29                         STORE_quick   ; inline operand = 9
  $A320  8D 64                      BYTE_PUSH_imm1         +100
  $A322  8D 1F                      BYTE_PUSH_imm1         +31
  $A324  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $A328  8F 55                      BYTE_ADD_imm1          +85
  $A32A  B3                         PUSHL
  $A32B  3C                         PUSH_quick   ; inline operand = 12
  $A32C  E9 3F E1 06                CALL_abs_imm1          $E13F (muldiv) {bytecode}, $06
  $A330  28                         STORE_quick   ; inline operand = 8
  $A331  0B                         LOADL_quick   ; inline operand = 11
  $A332  19                         LOADR_quick   ; inline operand = 9
  $A333  BB                         ADD
  $A334  B3                         PUSHL
  $A335  39                         PUSH_quick   ; inline operand = 9
  $A336  38                         PUSH_quick   ; inline operand = 8
  $A337  E9 3F E1 06                CALL_abs_imm1          $E13F (muldiv) {bytecode}, $06
  $A33B  27                         STORE_quick   ; inline operand = 7
  $A33C  07                         LOADL_quick   ; inline operand = 7
  $A33D  53                         LOADR_qimm   ; inline operand = 3
  $A33E  B8                         UDIV
  $A33F  B3                         PUSHL
  $A340  0D                         LOADL_quick   ; inline operand = 13
  $A341  D2                         LSHIFT1
  $A342  B3                         PUSHL
  $A343  0A                         LOADL_quick   ; inline operand = 10
  $A344  B4                         POPR
  $A345  B8                         UDIV
  $A346  B4                         POPR
  $A347  BB                         ADD
  $A348  D0                         INC
  $A349  CF                         RETURN

; ============================================================
; sub $A34A   (frame_off=+0, body @ $A34F)
; ============================================================
  $A34F  8D 14                      BYTE_PUSH_imm1         +20
  $A351  3F                         PUSH_quick   ; inline operand = 15
  $A352  3E                         PUSH_quick   ; inline operand = 14
  $A353  E9 3F E1 06                CALL_abs_imm1          $E13F (muldiv) {bytecode}, $06
  $A357  B3                         PUSHL
  $A358  8D 4B                      BYTE_PUSH_imm1         +75
  $A35A  3F                         PUSH_quick   ; inline operand = 15
  $A35B  3D                         PUSH_quick   ; inline operand = 13
  $A35C  E9 3F E1 06                CALL_abs_imm1          $E13F (muldiv) {bytecode}, $06
  $A360  B3                         PUSHL
  $A361  8D 32                      BYTE_PUSH_imm1         +50
  $A363  3F                         PUSH_quick   ; inline operand = 15
  $A364  3C                         PUSH_quick   ; inline operand = 12
  $A365  E9 3F E1 06                CALL_abs_imm1          $E13F (muldiv) {bytecode}, $06
  $A369  B4                         POPR
  $A36A  BB                         ADD
  $A36B  B4                         POPR
  $A36C  BB                         ADD
  $A36D  53                         LOADR_qimm   ; inline operand = 3
  $A36E  B8                         UDIV
  $A36F  CF                         RETURN

; ============================================================
; sub $A370   (frame_off=+0, body @ $A375)
; ============================================================
  $A375  8E E7 03                   PUSH_imm2              $03E7
  $A378  3D                         PUSH_quick   ; inline operand = 13
  $A379  0C                         LOADL_quick   ; inline operand = 12
  $A37A  73                         ADD_qimm   ; inline operand = 3
  $A37B  D3                         BYTE_DEREF
  $A37C  8B 12                      BYTE_LOADR_imm1        +18
  $A37E  B5                         MULT
  $A37F  8C 13 60                   LOADR_imm2             $6013 (char0_popularity)
  $A382  BB                         ADD
  $A383  B3                         PUSHL
  $A384  E9 63 E1 06                CALL_abs_imm1          $E163 (add_word_clamped) {bytecode}, $06
  $A388  CF                         RETURN

; ============================================================
; sub $A389   (frame_off=+0, body @ $A38E)
; ============================================================
  $A38E  3D                         PUSH_quick   ; inline operand = 13
  $A38F  0C                         LOADL_quick   ; inline operand = 12
  $A390  73                         ADD_qimm   ; inline operand = 3
  $A391  D3                         BYTE_DEREF
  $A392  8B 12                      BYTE_LOADR_imm1        +18
  $A394  B5                         MULT
  $A395  8C 13 60                   LOADR_imm2             $6013 (char0_popularity)
  $A398  BB                         ADD
  $A399  B3                         PUSHL
  $A39A  E9 75 E1 04                CALL_abs_imm1          $E175 (sub_word_saturating) {bytecode}, $04
  $A39E  CF                         RETURN

; ============================================================
; sub $A39F   (frame_off=-24, body @ $A3A4)
; ============================================================
  $A3A4  0C                         LOADL_quick   ; inline operand = 12
  $A3A5  74                         ADD_qimm   ; inline operand = 4
  $A3A6  D3                         BYTE_DEREF
  $A3A7  8B 18                      BYTE_LOADR_imm1        +24
  $A3A9  B5                         MULT
  $A3AA  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $A3AD  BB                         ADD
  $A3AE  2B                         STORE_quick   ; inline operand = 11
  $A3AF  0C                         LOADL_quick   ; inline operand = 12
  $A3B0  8F 10                      BYTE_ADD_imm1          +16
  $A3B2  D3                         BYTE_DEREF
  $A3B3  B3                         PUSHL
  $A3B4  0C                         LOADL_quick   ; inline operand = 12
  $A3B5  75                         ADD_qimm   ; inline operand = 5
  $A3B6  D3                         BYTE_DEREF
  $A3B7  55                         LOADR_qimm   ; inline operand = 5
  $A3B8  B8                         UDIV
  $A3B9  B4                         POPR
  $A3BA  BB                         ADD
  $A3BB  27                         STORE_quick   ; inline operand = 7
  $A3BC  0C                         LOADL_quick   ; inline operand = 12
  $A3BD  77                         ADD_qimm   ; inline operand = 7
  $A3BE  21                         STORE_quick   ; inline operand = 1
  $A3BF  37                         PUSH_quick   ; inline operand = 7
  $A3C0  01                         LOADL_quick   ; inline operand = 1
  $A3C1  D0                         INC
  $A3C2  D3                         BYTE_DEREF
  $A3C3  B3                         PUSHL
  $A3C4  01                         LOADL_quick   ; inline operand = 1
  $A3C5  D3                         BYTE_DEREF
  $A3C6  B4                         POPR
  $A3C7  BB                         ADD
  $A3C8  8F 14                      BYTE_ADD_imm1          +20
  $A3CA  B3                         PUSHL
  $A3CB  0B                         LOADL_quick   ; inline operand = 11
  $A3CC  8F 14                      BYTE_ADD_imm1          +20
  $A3CE  D3                         BYTE_DEREF
  $A3CF  8F 4B                      BYTE_ADD_imm1          +75
  $A3D1  B3                         PUSHL
  $A3D2  0B                         LOADL_quick   ; inline operand = 11
  $A3D3  8F 13                      BYTE_ADD_imm1          +19
  $A3D5  D3                         BYTE_DEREF
  $A3D6  8F 32                      BYTE_ADD_imm1          +50
  $A3D8  B3                         PUSHL
  $A3D9  E9 4A A3 08                CALL_abs_imm1          $A34A (weighted_stat_avg) {bytecode}, $08
  $A3DD  26                         STORE_quick   ; inline operand = 6
  $A3DE  63                         PUSH_qimm   ; inline operand = 3
  $A3DF  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $A3E3  74                         ADD_qimm   ; inline operand = 4
  $A3E4  16                         LOADR_quick   ; inline operand = 6
  $A3E5  B5                         MULT
  $A3E6  D0                         INC
  $A3E7  25                         STORE_quick   ; inline operand = 5
  $A3E8  A0 0D 00                   BYTE_LOADL_far         $000D
  $A3EB  D2                         LSHIFT1
  $A3EC  D2                         LSHIFT1
  $A3ED  8C 07 BC                   LOADR_imm2             $BC07
  $A3F0  BB                         ADD
  $A3F1  21                         STORE_quick   ; inline operand = 1
  $A3F2  01                         LOADL_quick   ; inline operand = 1
  $A3F3  73                         ADD_qimm   ; inline operand = 3
  $A3F4  D3                         BYTE_DEREF
  $A3F5  B3                         PUSHL
  $A3F6  0B                         LOADL_quick   ; inline operand = 11
  $A3F7  8F 15                      BYTE_ADD_imm1          +21
  $A3F9  D3                         BYTE_DEREF
  $A3FA  57                         LOADR_qimm   ; inline operand = 7
  $A3FB  DA                         AND
  $A3FC  20                         STORE_quick   ; inline operand = 0
  $A3FD  B4                         POPR
  $A3FE  B5                         MULT
  $A3FF  2A                         STORE_quick   ; inline operand = 10
  $A400  3A                         PUSH_quick   ; inline operand = 10
  $A401  01                         LOADL_quick   ; inline operand = 1
  $A402  D3                         BYTE_DEREF
  $A403  B3                         PUSHL
  $A404  01                         LOADL_quick   ; inline operand = 1
  $A405  D0                         INC
  $A406  21                         STORE_quick   ; inline operand = 1
  $A407  D1                         DEC
  $A408  D3                         BYTE_DEREF
  $A409  B3                         PUSHL
  $A40A  01                         LOADL_quick   ; inline operand = 1
  $A40B  D0                         INC
  $A40C  21                         STORE_quick   ; inline operand = 1
  $A40D  D1                         DEC
  $A40E  D3                         BYTE_DEREF
  $A40F  B3                         PUSHL
  $A410  E9 4A A3 08                CALL_abs_imm1          $A34A (weighted_stat_avg) {bytecode}, $08
  $A414  29                         STORE_quick   ; inline operand = 9
  $A415  63                         PUSH_qimm   ; inline operand = 3
  $A416  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $A41A  72                         ADD_qimm   ; inline operand = 2
  $A41B  19                         LOADR_quick   ; inline operand = 9
  $A41C  B5                         MULT
  $A41D  D0                         INC
  $A41E  28                         STORE_quick   ; inline operand = 8
  $A41F  38                         PUSH_quick   ; inline operand = 8
  $A420  35                         PUSH_quick   ; inline operand = 5
  $A421  E9 A3 E1 04                CALL_abs_imm1          $E1A3 (ratio_percent) {bytecode}, $04
  $A425  23                         STORE_quick   ; inline operand = 3
  $A426  89 64                      BYTE_LOADL_imm1        +100
  $A428  13                         LOADR_quick   ; inline operand = 3
  $A429  BC                         SUB
  $A42A  22                         STORE_quick   ; inline operand = 2
 >$A42B  33                         PUSH_quick   ; inline operand = 3
  $A42C  37                         PUSH_quick   ; inline operand = 7
  $A42D  E9 0E A3 04                CALL_abs_imm1          $A30E (calc_casualties) {bytecode}, $04
  $A431  24                         STORE_quick   ; inline operand = 4
  $A432  0C                         LOADL_quick   ; inline operand = 12
  $A433  8F 10                      BYTE_ADD_imm1          +16
  $A435  D3                         BYTE_DEREF
  $A436  B3                         PUSHL
  $A437  04                         LOADL_quick   ; inline operand = 4
  $A438  B4                         POPR
  $A439  C9                         UCMPGE
  $A43A  D8 69 A4                   JUMPF_abs              $A469
  $A43D  0C                         LOADL_quick   ; inline operand = 12
  $A43E  8F 10                      BYTE_ADD_imm1          +16
  $A440  D3                         BYTE_DEREF
  $A441  CD                         SWAP
  $A442  04                         LOADL_quick   ; inline operand = 4
  $A443  BC                         SUB
  $A444  24                         STORE_quick   ; inline operand = 4
  $A445  0C                         LOADL_quick   ; inline operand = 12
  $A446  8F 10                      BYTE_ADD_imm1          +16
  $A448  B3                         PUSHL
  $A449  40                         LOADL_qimm   ; inline operand = 0
  $A44A  D4                         BYTE_POPSTORE
  $A44B  45                         LOADL_qimm   ; inline operand = 5
  $A44C  CD                         SWAP
  $A44D  04                         LOADL_quick   ; inline operand = 4
  $A44E  B5                         MULT
  $A44F  24                         STORE_quick   ; inline operand = 4
  $A450  0C                         LOADL_quick   ; inline operand = 12
  $A451  75                         ADD_qimm   ; inline operand = 5
  $A452  D3                         BYTE_DEREF
  $A453  B3                         PUSHL
  $A454  04                         LOADL_quick   ; inline operand = 4
  $A455  B4                         POPR
  $A456  C9                         UCMPGE
  $A457  D8 62 A4                   JUMPF_abs              $A462
  $A45A  0C                         LOADL_quick   ; inline operand = 12
  $A45B  75                         ADD_qimm   ; inline operand = 5
  $A45C  B3                         PUSHL
  $A45D  40                         LOADL_qimm   ; inline operand = 0
  $A45E  D4                         BYTE_POPSTORE
  $A45F  D6 72 A4                   JUMP_abs               $A472
 >$A462  04                         LOADL_quick   ; inline operand = 4
  $A463  B3                         PUSHL
  $A464  0C                         LOADL_quick   ; inline operand = 12
  $A465  75                         ADD_qimm   ; inline operand = 5
  $A466  D6 6D A4                   JUMP_abs               $A46D
 >$A469  34                         PUSH_quick   ; inline operand = 4
  $A46A  0C                         LOADL_quick   ; inline operand = 12
  $A46B  8F 10                      BYTE_ADD_imm1          +16
 >$A46D  B3                         PUSHL
  $A46E  E9 42 E2 04                CALL_abs_imm1          $E242 (sub_byte_saturating) {bytecode}, $04
 >$A472  32                         PUSH_quick   ; inline operand = 2
  $A473  3A                         PUSH_quick   ; inline operand = 10
  $A474  E9 0E A3 04                CALL_abs_imm1          $A30E (calc_casualties) {bytecode}, $04
  $A478  24                         STORE_quick   ; inline operand = 4
  $A479  04                         LOADL_quick   ; inline operand = 4
  $A47A  1A                         LOADR_quick   ; inline operand = 10
  $A47B  C9                         UCMPGE
  $A47C  D8 84 A4                   JUMPF_abs              $A484
  $A47F  40                         LOADL_qimm   ; inline operand = 0
  $A480  2A                         STORE_quick   ; inline operand = 10
  $A481  D6 8E A4                   JUMP_abs               $A48E
 >$A484  04                         LOADL_quick   ; inline operand = 4
  $A485  B3                         PUSHL
  $A486  DE FC FF                   LEAL_far               $FFFC
  $A489  B3                         PUSHL
  $A48A  E9 75 E1 04                CALL_abs_imm1          $E175 (sub_word_saturating) {bytecode}, $04
 >$A48E  0C                         LOADL_quick   ; inline operand = 12
  $A48F  75                         ADD_qimm   ; inline operand = 5
  $A490  D3                         BYTE_DEREF
  $A491  D8 98 A4                   JUMPF_abs              $A498
  $A494  0A                         LOADL_quick   ; inline operand = 10
  $A495  D7 2B A4                   JUMPT_abs              $A42B
 >$A498  AC F5 CE                   CALL_abs               $CEF5 (msgbox_de54) {bytecode}
  $A49B  0C                         LOADL_quick   ; inline operand = 12
  $A49C  75                         ADD_qimm   ; inline operand = 5
  $A49D  D3                         BYTE_DEREF
  $A49E  D7 31 A5                   JUMPT_abs              $A531
  $A4A1  0C                         LOADL_quick   ; inline operand = 12
  $A4A2  8F 11                      BYTE_ADD_imm1          +17
  $A4A4  D3                         BYTE_DEREF
  $A4A5  8B 3F                      BYTE_LOADR_imm1        +63
  $A4A7  DA                         AND
  $A4A8  53                         LOADR_qimm   ; inline operand = 3
  $A4A9  C0                         CMPEQ
  $A4AA  D7 11 A5                   JUMPT_abs              $A511
  $A4AD  6F                         PUSH_qimm   ; inline operand = 15
  $A4AE  E9 97 DC 02                CALL_abs_imm1          $DC97 (roll_percent) {bytecode}, $02
  $A4B2  D8 11 A5                   JUMPF_abs              $A511
  $A4B5  3C                         PUSH_quick   ; inline operand = 12
  $A4B6  E9 B8 D1 02                CALL_abs_imm1          $D1B8 (load_char_record) {bytecode}, $02
  $A4BA  B3                         PUSHL
  $A4BB  8E 17 BC                   PUSH_imm2              $BC17 (msg_s_waseradicated_in_the_hunt)
  $A4BE  E9 35 CF 04                CALL_abs_imm1          $CF35 (draw_titled_de64) {bytecode}, $04
  $A4C2  0C                         LOADL_quick   ; inline operand = 12
  $A4C3  A8 0E 7A                   STORE_abs              $7A0E (captured_officer)
  $A4C6  40                         LOADL_qimm   ; inline operand = 0
  $A4C7  A9 0A 7A                   BYTE_STORE_abs         $7A0A (battle_active)
  $A4CA  41                         LOADL_qimm   ; inline operand = 1
  $A4CB  A8 4E 7B                   STORE_abs              $7B4E (encounter_flag)
  $A4CE  0A                         LOADL_quick   ; inline operand = 10
  $A4CF  D7 DB A4                   JUMPT_abs              $A4DB
  $A4D2  61                         PUSH_qimm   ; inline operand = 1
  $A4D3  3C                         PUSH_quick   ; inline operand = 12
  $A4D4  E9 70 A3 04                CALL_abs_imm1          $A370 (add_char_field14) {bytecode}, $04
  $A4D8  D6 E1 A4                   JUMP_abs               $A4E1
 >$A4DB  61                         PUSH_qimm   ; inline operand = 1
  $A4DC  3C                         PUSH_quick   ; inline operand = 12
  $A4DD  E9 89 A3 04                CALL_abs_imm1          $A389 (sub_char_field14) {bytecode}, $04
 >$A4E1  A5 41 7A                   BYTE_LOADL_abs         $7A41 (msgbox_overlay_active)
  $A4E4  D8 78 A5                   JUMPF_abs              $A578
  $A4E7  AC F2 D6                   CALL_abs               $D6F2 (fade_out) {bytecode}
  $A4EA  40                         LOADL_qimm   ; inline operand = 0
  $A4EB  A9 41 7A                   BYTE_STORE_abs         $7A41 (msgbox_overlay_active)
  $A4EE  AA 42 7A                   PUSH_abs               $7A42 (saved_sprite_handle)
  $A4F1  8E 9B A7                   PUSH_imm2              $A79B
  $A4F4  8E F0 00                   PUSH_imm2              $00F0
  $A4F7  62                         PUSH_qimm   ; inline operand = 2
  $A4F8  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $A4FC  61                         PUSH_qimm   ; inline operand = 1
  $A4FD  60                         PUSH_qimm   ; inline operand = 0
  $A4FE  61                         PUSH_qimm   ; inline operand = 1
  $A4FF  E9 3F EE 06                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $06
  $A503  8E 05 AD                   PUSH_imm2              $AD05
  $A506  8E F0 00                   PUSH_imm2              $00F0
  $A509  62                         PUSH_qimm   ; inline operand = 2
  $A50A  E9 18 C1 06                CALL_abs_imm1          $C118 (call_in_bank) {native}, $06
  $A50E  D6 78 A5                   JUMP_abs               $A578
 >$A511  3C                         PUSH_quick   ; inline operand = 12
  $A512  E9 B8 D1 02                CALL_abs_imm1          $D1B8 (load_char_record) {bytecode}, $02
  $A516  B3                         PUSHL
  $A517  8E 3A BC                   PUSH_imm2              $BC3A (msg_s_wasseriously_woundedin_the_hunt)
  $A51A  E9 35 CF 04                CALL_abs_imm1          $CF35 (draw_titled_de64) {bytecode}, $04
  $A51E  0C                         LOADL_quick   ; inline operand = 12
  $A51F  75                         ADD_qimm   ; inline operand = 5
  $A520  B3                         PUSHL
  $A521  6B                         PUSH_qimm   ; inline operand = 11
  $A522  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $A526  D4                         BYTE_POPSTORE
  $A527  0C                         LOADL_quick   ; inline operand = 12
  $A528  8F 10                      BYTE_ADD_imm1          +16
  $A52A  B3                         PUSHL
  $A52B  40                         LOADL_qimm   ; inline operand = 0
  $A52C  D4                         BYTE_POPSTORE
  $A52D  63                         PUSH_qimm   ; inline operand = 3
  $A52E  D6 73 A5                   JUMP_abs               $A573
 >$A531  00                         LOADL_quick   ; inline operand = 0
  $A532  51                         LOADR_qimm   ; inline operand = 1
  $A533  C0                         CMPEQ
  $A534  D8 4D A5                   JUMPF_abs              $A54D
  $A537  A0 0D 00                   BYTE_LOADL_far         $000D
  $A53A  D2                         LSHIFT1
  $A53B  8C 99 F4                   LOADR_imm2             $F499 (tbl_beast_name)
  $A53E  BB                         ADD
  $A53F  B0                         DEREF
  $A540  B3                         PUSHL
  $A541  3C                         PUSH_quick   ; inline operand = 12
  $A542  E9 B8 D1 02                CALL_abs_imm1          $D1B8 (load_char_record) {bytecode}, $02
  $A546  B3                         PUSHL
  $A547  8E 61 BC                   PUSH_imm2              $BC61 (msg_s_successfullyhunted_down_the)
  $A54A  D6 6E A5                   JUMP_abs               $A56E
 >$A54D  A0 0D 00                   BYTE_LOADL_far         $000D
  $A550  51                         LOADR_qimm   ; inline operand = 1
  $A551  C0                         CMPEQ
  $A552  D8 5B A5                   JUMPF_abs              $A55B
  $A555  8A AE BC                   LOADL_imm2             $BCAE (msg_wolve)
  $A558  D6 64 A5                   JUMP_abs               $A564
 >$A55B  A0 0D 00                   BYTE_LOADL_far         $000D
  $A55E  D2                         LSHIFT1
  $A55F  8C 99 F4                   LOADR_imm2             $F499 (tbl_beast_name)
  $A562  BB                         ADD
  $A563  B0                         DEREF
 >$A564  B3                         PUSHL
  $A565  3C                         PUSH_quick   ; inline operand = 12
  $A566  E9 B8 D1 02                CALL_abs_imm1          $D1B8 (load_char_record) {bytecode}, $02
  $A56A  B3                         PUSHL
  $A56B  8E 87 BC                   PUSH_imm2              $BC87 (msg_s_successfullyhunted_down_the_s)
 >$A56E  E9 35 CF 06                CALL_abs_imm1          $CF35 (draw_titled_de64) {bytecode}, $06
  $A572  65                         PUSH_qimm   ; inline operand = 5
 >$A573  3C                         PUSH_quick   ; inline operand = 12
  $A574  E9 70 A3 04                CALL_abs_imm1          $A370 (add_char_field14) {bytecode}, $04
 >$A578  61                         PUSH_qimm   ; inline operand = 1
  $A579  3C                         PUSH_quick   ; inline operand = 12
  $A57A  E9 51 8C 04                CALL_abs_imm1          $8C51 {native}, $04
  $A57E  61                         PUSH_qimm   ; inline operand = 1
  $A57F  3C                         PUSH_quick   ; inline operand = 12
  $A580  E9 89 8C 04                CALL_abs_imm1          $8C89 {native}, $04
  $A584  8E F8 00                   PUSH_imm2              $00F8
  $A587  0B                         LOADL_quick   ; inline operand = 11
  $A588  8F 15                      BYTE_ADD_imm1          +21
  $A58A  B4                         POPR
  $A58B  B3                         PUSHL
  $A58C  D3                         BYTE_DEREF
  $A58D  DA                         AND
  $A58E  D4                         BYTE_POPSTORE
  $A58F  3B                         PUSH_quick   ; inline operand = 11
  $A590  E9 35 D0 02                CALL_abs_imm1          $D035 (list_sum_field16) {bytecode}, $02
  $A594  D7 A3 A5                   JUMPT_abs              $A5A3
  $A597  0B                         LOADL_quick   ; inline operand = 11
  $A598  8F 13                      BYTE_ADD_imm1          +19
  $A59A  B3                         PUSHL
  $A59B  40                         LOADL_qimm   ; inline operand = 0
  $A59C  D4                         BYTE_POPSTORE
  $A59D  0B                         LOADL_quick   ; inline operand = 11
  $A59E  8F 14                      BYTE_ADD_imm1          +20
  $A5A0  B3                         PUSHL
  $A5A1  40                         LOADL_qimm   ; inline operand = 0
  $A5A2  D4                         BYTE_POPSTORE
 >$A5A3  CF                         RETURN

; ============================================================
; sub $A5A4   (frame_off=-2, body @ $A5A9)
; ============================================================
  $A5A9  0C                         LOADL_quick   ; inline operand = 12
  $A5AA  7F                         ADD_qimm   ; inline operand = 15
  $A5AB  2B                         STORE_quick   ; inline operand = 11
  $A5AC  A0 0F 00                   BYTE_LOADL_far         $000F
  $A5AF  B3                         PUSHL
  $A5B0  3B                         PUSH_quick   ; inline operand = 11
  $A5B1  3D                         PUSH_quick   ; inline operand = 13
  $A5B2  8E 03 A0                   PUSH_imm2              $A003 (cmd_dispatch)
  $A5B5  8E E2 00                   PUSH_imm2              $00E2
  $A5B8  62                         PUSH_qimm   ; inline operand = 2
  $A5B9  E9 18 C1 0C                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0C
  $A5BD  AC F5 CE                   CALL_abs               $CEF5 (msgbox_de54) {bytecode}
  $A5C0  A0 0F 00                   BYTE_LOADL_far         $000F
  $A5C3  1B                         LOADR_quick   ; inline operand = 11
  $A5C4  BB                         ADD
  $A5C5  D3                         BYTE_DEREF
  $A5C6  B3                         PUSHL
  $A5C7  A0 0F 00                   BYTE_LOADL_far         $000F
  $A5CA  D2                         LSHIFT1
  $A5CB  8C ED BC                   LOADR_imm2             $BCED
  $A5CE  BB                         ADD
  $A5CF  B0                         DEREF
  $A5D0  B3                         PUSHL
  $A5D1  8E 05 BD                   PUSH_imm2              $BD05 (msg_s_is_now)
  $A5D4  E9 35 CF 06                CALL_abs_imm1          $CF35 (draw_titled_de64) {bytecode}, $06
  $A5D8  A0 0F 00                   BYTE_LOADL_far         $000F
  $A5DB  72                         ADD_qimm   ; inline operand = 2
  $A5DC  CF                         RETURN

; ============================================================
; sub $A5DD   (frame_off=-9, body @ $A5E2)
; ============================================================
  $A5E2  0C                         LOADL_quick   ; inline operand = 12
  $A5E3  8F 16                      BYTE_ADD_imm1          +22
  $A5E5  B0                         DEREF
  $A5E6  D8 F3 A5                   JUMPF_abs              $A5F3
  $A5E9  0C                         LOADL_quick   ; inline operand = 12
  $A5EA  8F 12                      BYTE_ADD_imm1          +18
  $A5EC  D3                         BYTE_DEREF
  $A5ED  8B 28                      BYTE_LOADR_imm1        +40
  $A5EF  C9                         UCMPGE
  $A5F0  D7 F7 A5                   JUMPT_abs              $A5F7
 >$A5F3  40                         LOADL_qimm   ; inline operand = 0
  $A5F4  D6 F8 A5                   JUMP_abs               $A5F8
 >$A5F7  41                         LOADL_qimm   ; inline operand = 1
 >$A5F8  85 F7                      STORE_near             $F7
  $A5FA  AC 15 CF                   CALL_abs               $CF15 (msgbox_de5c) {bytecode}
  $A5FD  8E B4 BC                   PUSH_imm2              $BCB4 (msg_do_which_bcb4)
  $A600  E9 8B CF 02                CALL_abs_imm1          $CF8B (draw_label_de6c) {bytecode}, $02
  $A604  61                         PUSH_qimm   ; inline operand = 1
  $A605  61                         PUSH_qimm   ; inline operand = 1
  $A606  63                         PUSH_qimm   ; inline operand = 3
  $A607  62                         PUSH_qimm   ; inline operand = 2
  $A608  8E F2 A5                   PUSH_imm2              $A5F2
  $A60B  8E F0 00                   PUSH_imm2              $00F0
  $A60E  62                         PUSH_qimm   ; inline operand = 2
  $A60F  E9 18 C1 0E                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0E
  $A613  2B                         STORE_quick   ; inline operand = 11
  $A614  8B FF                      BYTE_LOADR_imm1        -1
  $A616  C0                         CMPEQ
  $A617  D8 29 A6                   JUMPF_abs              $A629
  $A61A  8E 09 A5                   PUSH_imm2              $A509
  $A61D  8E E2 00                   PUSH_imm2              $00E2
  $A620  62                         PUSH_qimm   ; inline operand = 2
  $A621  E9 18 C1 06                CALL_abs_imm1          $C118 (call_in_bank) {native}, $06
  $A625  8A FF 00                   LOADL_imm2             $00FF
  $A628  CF                         RETURN
 >$A629  0B                         LOADL_quick   ; inline operand = 11
  $A62A  51                         LOADR_qimm   ; inline operand = 1
  $A62B  C0                         CMPEQ
  $A62C  D8 33 A6                   JUMPF_abs              $A633
  $A62F  40                         LOADL_qimm   ; inline operand = 0
  $A630  D6 3E A6                   JUMP_abs               $A63E
 >$A633  0B                         LOADL_quick   ; inline operand = 11
  $A634  52                         LOADR_qimm   ; inline operand = 2
  $A635  C0                         CMPEQ
  $A636  D8 3D A6                   JUMPF_abs              $A63D
  $A639  41                         LOADL_qimm   ; inline operand = 1
  $A63A  D6 3E A6                   JUMP_abs               $A63E
 >$A63D  42                         LOADL_qimm   ; inline operand = 2
 >$A63E  A2 FB FF                   BYTE_STORE_far         $FFFB
  $A641  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $A644  1C                         LOADR_quick   ; inline operand = 12
  $A645  BB                         ADD
  $A646  7F                         ADD_qimm   ; inline operand = 15
  $A647  D3                         BYTE_DEREF
  $A648  8B 64                      BYTE_LOADR_imm1        +100
  $A64A  C9                         UCMPGE
  $A64B  D8 5C A6                   JUMPF_abs              $A65C
  $A64E  AC F5 CE                   CALL_abs               $CEF5 (msgbox_de54) {bytecode}
  $A651  8E 16 BD                   PUSH_imm2              $BD16 (msg_nothing_more_can_be_donehere)
  $A654  E9 99 CF 02                CALL_abs_imm1          $CF99 (draw_label_de6c_2) {bytecode}, $02
  $A658  8A FF 00                   LOADL_imm2             $00FF
  $A65B  CF                         RETURN
 >$A65C  AC 15 CF                   CALL_abs               $CF15 (msgbox_de5c) {bytecode}
  $A65F  0B                         LOADL_quick   ; inline operand = 11
  $A660  D1                         DEC
  $A661  D2                         LSHIFT1
  $A662  8C C8 BC                   LOADR_imm2             $BCC8
  $A665  BB                         ADD
  $A666  B0                         DEREF
  $A667  B3                         PUSHL
  $A668  E9 8B CF 02                CALL_abs_imm1          $CF8B (draw_label_de6c) {bytecode}, $02
  $A66C  61                         PUSH_qimm   ; inline operand = 1
  $A66D  E9 5B 8B 02                CALL_abs_imm1          $8B5B {native}, $02
 >$A671  AC F5 CE                   CALL_abs               $CEF5 (msgbox_de54) {bytecode}
  $A674  8E C0 83                   PUSH_imm2              $83C0
  $A677  8E FC D2                   PUSH_imm2              $D2FC (deref_word)
  $A67A  3C                         PUSH_quick   ; inline operand = 12
  $A67B  8E 46 9F                   PUSH_imm2              $9F46
  $A67E  E9 AA 8C 08                CALL_abs_imm1          $8CAA {native}, $08
  $A682  85 F9                      STORE_near             $F9
  $A684  D7 9B A6                   JUMPT_abs              $A69B
  $A687  60                         PUSH_qimm   ; inline operand = 0
  $A688  E9 5B 8B 02                CALL_abs_imm1          $8B5B {native}, $02
  $A68C  8E 09 A5                   PUSH_imm2              $A509
  $A68F  8E E2 00                   PUSH_imm2              $00E2
  $A692  62                         PUSH_qimm   ; inline operand = 2
  $A693  E9 18 C1 06                CALL_abs_imm1          $C118 (call_in_bank) {native}, $06
  $A697  8A FF 00                   LOADL_imm2             $00FF
  $A69A  CF                         RETURN
 >$A69B  0B                         LOADL_quick   ; inline operand = 11
  $A69C  D0                         INC
  $A69D  B3                         PUSHL
  $A69E  87 F9                      PUSH_near              $F9
  $A6A0  8E A2 A1                   PUSH_imm2              $A1A2
  $A6A3  8E F0 00                   PUSH_imm2              $00F0
  $A6A6  62                         PUSH_qimm   ; inline operand = 2
  $A6A7  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
  $A6AB  D8 71 A6                   JUMPF_abs              $A671
  $A6AE  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $A6B1  B3                         PUSHL
  $A6B2  87 F9                      PUSH_near              $F9
  $A6B4  3C                         PUSH_quick   ; inline operand = 12
  $A6B5  E9 A4 A5 06                CALL_abs_imm1          $A5A4 (apply_service_effect) {bytecode}, $06
  $A6B9  2A                         STORE_quick   ; inline operand = 10
  $A6BA  3A                         PUSH_quick   ; inline operand = 10
  $A6BB  87 F9                      PUSH_near              $F9
  $A6BD  E9 51 8C 04                CALL_abs_imm1          $8C51 {native}, $04
  $A6C1  3A                         PUSH_quick   ; inline operand = 10
  $A6C2  87 F9                      PUSH_near              $F9
  $A6C4  E9 89 8C 04                CALL_abs_imm1          $8C89 {native}, $04
  $A6C8  81 F7                      LOADL_near             $F7
  $A6CA  D7 F2 A6                   JUMPT_abs              $A6F2
  $A6CD  0C                         LOADL_quick   ; inline operand = 12
  $A6CE  8F 16                      BYTE_ADD_imm1          +22
  $A6D0  B0                         DEREF
  $A6D1  D8 F2 A6                   JUMPF_abs              $A6F2
  $A6D4  0C                         LOADL_quick   ; inline operand = 12
  $A6D5  8F 12                      BYTE_ADD_imm1          +18
  $A6D7  D3                         BYTE_DEREF
  $A6D8  8B 28                      BYTE_LOADR_imm1        +40
  $A6DA  C9                         UCMPGE
  $A6DB  D8 F2 A6                   JUMPF_abs              $A6F2
  $A6DE  8E E7 03                   PUSH_imm2              $03E7
  $A6E1  6C                         PUSH_qimm   ; inline operand = 12
  $A6E2  81 F9                      LOADL_near             $F9
  $A6E4  73                         ADD_qimm   ; inline operand = 3
  $A6E5  D3                         BYTE_DEREF
  $A6E6  8B 12                      BYTE_LOADR_imm1        +18
  $A6E8  B5                         MULT
  $A6E9  8C 13 60                   LOADR_imm2             $6013 (char0_popularity)
  $A6EC  BB                         ADD
  $A6ED  B3                         PUSHL
  $A6EE  E9 63 E1 06                CALL_abs_imm1          $E163 (add_word_clamped) {bytecode}, $06
 >$A6F2  0A                         LOADL_quick   ; inline operand = 10
  $A6F3  CF                         RETURN

; ============================================================
; sub $A6F4   (frame_off=-7, body @ $A6F9)
; ============================================================
  $A6F9  A4 08 7A                   LOADL_abs              $7A08 (recruit_flag)
  $A6FC  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $A6FF  BC                         SUB
  $A700  8B 12                      BYTE_LOADR_imm1        +18
  $A702  B8                         UDIV
  $A703  A2 FB FF                   BYTE_STORE_far         $FFFB
  $A706  40                         LOADL_qimm   ; inline operand = 0
  $A707  85 F9                      STORE_near             $F9
  $A709  D6 32 A7                   JUMP_abs               $A732
 >$A70C  81 F9                      LOADL_near             $F9
  $A70E  D0                         INC
  $A70F  85 F9                      STORE_near             $F9
  $A711  0C                         LOADL_quick   ; inline operand = 12
  $A712  2B                         STORE_quick   ; inline operand = 11
  $A713  2A                         STORE_quick   ; inline operand = 10
 >$A714  0A                         LOADL_quick   ; inline operand = 10
  $A715  72                         ADD_qimm   ; inline operand = 2
  $A716  2A                         STORE_quick   ; inline operand = 10
  $A717  3B                         PUSH_quick   ; inline operand = 11
  $A718  0A                         LOADL_quick   ; inline operand = 10
  $A719  B0                         DEREF
  $A71A  B1                         POPSTORE
  $A71B  0B                         LOADL_quick   ; inline operand = 11
  $A71C  B0                         DEREF
  $A71D  D8 32 A7                   JUMPF_abs              $A732
  $A720  0B                         LOADL_quick   ; inline operand = 11
  $A721  72                         ADD_qimm   ; inline operand = 2
  $A722  2B                         STORE_quick   ; inline operand = 11
  $A723  D6 14 A7                   JUMP_abs               $A714
 >$A726  0C                         LOADL_quick   ; inline operand = 12
  $A727  B0                         DEREF
  $A728  B3                         PUSHL
  $A729  0D                         LOADL_quick   ; inline operand = 13
  $A72A  EA 02                      CALLPTR_imm1           $02
  $A72C  D8 0C A7                   JUMPF_abs              $A70C
  $A72F  0C                         LOADL_quick   ; inline operand = 12
  $A730  72                         ADD_qimm   ; inline operand = 2
  $A731  2C                         STORE_quick   ; inline operand = 12
 >$A732  0C                         LOADL_quick   ; inline operand = 12
  $A733  B0                         DEREF
  $A734  D7 26 A7                   JUMPT_abs              $A726
  $A737  81 F9                      LOADL_near             $F9
  $A739  CF                         RETURN

; ============================================================
; sub $A73A   (frame_off=-4, body @ $A73F)
; ============================================================
  $A73F  40                         LOADL_qimm   ; inline operand = 0
  $A740  2A                         STORE_quick   ; inline operand = 10
  $A741  8A 47 79                   LOADL_imm2             $7947 (officer_list_buf)
  $A744  2B                         STORE_quick   ; inline operand = 11
  $A745  D6 5C A7                   JUMP_abs               $A75C
 >$A748  0B                         LOADL_quick   ; inline operand = 11
  $A749  B0                         DEREF
  $A74A  8F 11                      BYTE_ADD_imm1          +17
  $A74C  D3                         BYTE_DEREF
  $A74D  8B 40                      BYTE_LOADR_imm1        +64
  $A74F  DA                         AND
  $A750  D7 56 A7                   JUMPT_abs              $A756
  $A753  0A                         LOADL_quick   ; inline operand = 10
  $A754  D0                         INC
  $A755  2A                         STORE_quick   ; inline operand = 10
 >$A756  0B                         LOADL_quick   ; inline operand = 11
  $A757  72                         ADD_qimm   ; inline operand = 2
  $A758  2B                         STORE_quick   ; inline operand = 11
  $A759  0D                         LOADL_quick   ; inline operand = 13
  $A75A  D1                         DEC
  $A75B  2D                         STORE_quick   ; inline operand = 13
 >$A75C  0D                         LOADL_quick   ; inline operand = 13
  $A75D  D7 48 A7                   JUMPT_abs              $A748
  $A760  0A                         LOADL_quick   ; inline operand = 10
  $A761  CF                         RETURN

; ============================================================
; sub $A762   (frame_off=-2, body @ $A767)
; ============================================================
  $A767  8A 47 79                   LOADL_imm2             $7947 (officer_list_buf)
  $A76A  2B                         STORE_quick   ; inline operand = 11
  $A76B  D6 81 A7                   JUMP_abs               $A781
 >$A76E  0B                         LOADL_quick   ; inline operand = 11
  $A76F  B0                         DEREF
  $A770  8F 11                      BYTE_ADD_imm1          +17
  $A772  D3                         BYTE_DEREF
  $A773  8B 40                      BYTE_LOADR_imm1        +64
  $A775  DA                         AND
  $A776  D7 7B A7                   JUMPT_abs              $A77B
  $A779  40                         LOADL_qimm   ; inline operand = 0
  $A77A  CF                         RETURN
 >$A77B  0B                         LOADL_quick   ; inline operand = 11
  $A77C  72                         ADD_qimm   ; inline operand = 2
  $A77D  2B                         STORE_quick   ; inline operand = 11
  $A77E  0D                         LOADL_quick   ; inline operand = 13
  $A77F  D1                         DEC
  $A780  2D                         STORE_quick   ; inline operand = 13
 >$A781  0D                         LOADL_quick   ; inline operand = 13
  $A782  D7 6E A7                   JUMPT_abs              $A76E
  $A785  41                         LOADL_qimm   ; inline operand = 1
  $A786  CF                         RETURN

; ============================================================
; sub $A787   (frame_off=-1, body @ $A78C)
; ============================================================
  $A78C  61                         PUSH_qimm   ; inline operand = 1
  $A78D  DE FF FF                   LEAL_far               $FFFF
  $A790  B3                         PUSHL
  $A791  0C                         LOADL_quick   ; inline operand = 12
  $A792  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $A795  BC                         SUB
  $A796  8B 12                      BYTE_LOADR_imm1        +18
  $A798  B8                         UDIV
  $A799  8B 18                      BYTE_LOADR_imm1        +24
  $A79B  B5                         MULT
  $A79C  8C 17 80                   LOADR_imm2             $8017
  $A79F  BB                         ADD
  $A7A0  B3                         PUSHL
  $A7A1  8E FB 00                   PUSH_imm2              $00FB
  $A7A4  61                         PUSH_qimm   ; inline operand = 1
  $A7A5  E9 DC F2 0A                CALL_abs_imm1          $F2DC (memcpy_banked) {native}, $0A
  $A7A9  0C                         LOADL_quick   ; inline operand = 12
  $A7AA  8F 11                      BYTE_ADD_imm1          +17
  $A7AC  D3                         BYTE_DEREF
  $A7AD  8C 80 00                   LOADR_imm2             $0080
  $A7B0  DA                         AND
  $A7B1  D8 EE A7                   JUMPF_abs              $A7EE
  $A7B4  0C                         LOADL_quick   ; inline operand = 12
  $A7B5  8F 11                      BYTE_ADD_imm1          +17
  $A7B7  D3                         BYTE_DEREF
  $A7B8  8C A0 00                   LOADR_imm2             $00A0
  $A7BB  DA                         AND
  $A7BC  8C A0 00                   LOADR_imm2             $00A0
  $A7BF  C0                         CMPEQ
  $A7C0  D7 EE A7                   JUMPT_abs              $A7EE
  $A7C3  3C                         PUSH_quick   ; inline operand = 12
  $A7C4  E9 6D D7 02                CALL_abs_imm1          $D76D (is_recruitable) {bytecode}, $02
  $A7C8  D8 DC A7                   JUMPF_abs              $A7DC
  $A7CB  0C                         LOADL_quick   ; inline operand = 12
  $A7CC  73                         ADD_qimm   ; inline operand = 3
  $A7CD  D3                         BYTE_DEREF
  $A7CE  8B 12                      BYTE_LOADR_imm1        +18
  $A7D0  B5                         MULT
  $A7D1  8C 16 60                   LOADR_imm2             $6016
  $A7D4  BB                         ADD
  $A7D5  D3                         BYTE_DEREF
  $A7D6  8B 3F                      BYTE_LOADR_imm1        +63
  $A7D8  DA                         AND
  $A7D9  D7 EE A7                   JUMPT_abs              $A7EE
 >$A7DC  0C                         LOADL_quick   ; inline operand = 12
  $A7DD  78                         ADD_qimm   ; inline operand = 8
  $A7DE  D3                         BYTE_DEREF
  $A7DF  8B 46                      BYTE_LOADR_imm1        +70
  $A7E1  C9                         UCMPGE
  $A7E2  D8 EE A7                   JUMPF_abs              $A7EE
  $A7E5  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A7E8  8B 40                      BYTE_LOADR_imm1        +64
  $A7EA  DA                         AND
  $A7EB  D7 F2 A7                   JUMPT_abs              $A7F2
 >$A7EE  40                         LOADL_qimm   ; inline operand = 0
  $A7EF  D6 F3 A7                   JUMP_abs               $A7F3
 >$A7F2  41                         LOADL_qimm   ; inline operand = 1
 >$A7F3  CF                         RETURN

; ============================================================
; sub $A7F4   (frame_off=+0, body @ $A7F9)
; ============================================================
  $A7F9  0C                         LOADL_quick   ; inline operand = 12
  $A7FA  8F 11                      BYTE_ADD_imm1          +17
  $A7FC  D3                         BYTE_DEREF
  $A7FD  8C 80 00                   LOADR_imm2             $0080
  $A800  DA                         AND
  $A801  D8 3E A8                   JUMPF_abs              $A83E
  $A804  0C                         LOADL_quick   ; inline operand = 12
  $A805  8F 11                      BYTE_ADD_imm1          +17
  $A807  D3                         BYTE_DEREF
  $A808  8C A0 00                   LOADR_imm2             $00A0
  $A80B  DA                         AND
  $A80C  8C A0 00                   LOADR_imm2             $00A0
  $A80F  C0                         CMPEQ
  $A810  D7 3E A8                   JUMPT_abs              $A83E
  $A813  3C                         PUSH_quick   ; inline operand = 12
  $A814  E9 6D D7 02                CALL_abs_imm1          $D76D (is_recruitable) {bytecode}, $02
  $A818  D8 2C A8                   JUMPF_abs              $A82C
  $A81B  0C                         LOADL_quick   ; inline operand = 12
  $A81C  73                         ADD_qimm   ; inline operand = 3
  $A81D  D3                         BYTE_DEREF
  $A81E  8B 12                      BYTE_LOADR_imm1        +18
  $A820  B5                         MULT
  $A821  8C 16 60                   LOADR_imm2             $6016
  $A824  BB                         ADD
  $A825  D3                         BYTE_DEREF
  $A826  8B 3F                      BYTE_LOADR_imm1        +63
  $A828  DA                         AND
  $A829  D7 3E A8                   JUMPT_abs              $A83E
 >$A82C  0C                         LOADL_quick   ; inline operand = 12
  $A82D  78                         ADD_qimm   ; inline operand = 8
  $A82E  D3                         BYTE_DEREF
  $A82F  8B 3C                      BYTE_LOADR_imm1        +60
  $A831  C9                         UCMPGE
  $A832  D8 3E A8                   JUMPF_abs              $A83E
  $A835  0C                         LOADL_quick   ; inline operand = 12
  $A836  79                         ADD_qimm   ; inline operand = 9
  $A837  D3                         BYTE_DEREF
  $A838  8B 32                      BYTE_LOADR_imm1        +50
  $A83A  C9                         UCMPGE
  $A83B  D7 42 A8                   JUMPT_abs              $A842
 >$A83E  40                         LOADL_qimm   ; inline operand = 0
  $A83F  D6 43 A8                   JUMP_abs               $A843
 >$A842  41                         LOADL_qimm   ; inline operand = 1
 >$A843  CF                         RETURN

; ============================================================
; sub $A844   (frame_off=-4, body @ $A849)
; ============================================================
  $A849  0D                         LOADL_quick   ; inline operand = 13
  $A84A  78                         ADD_qimm   ; inline operand = 8
  $A84B  D3                         BYTE_DEREF
  $A84C  5A                         LOADR_qimm   ; inline operand = 10
  $A84D  B8                         UDIV
  $A84E  2B                         STORE_quick   ; inline operand = 11
  $A84F  0B                         LOADL_quick   ; inline operand = 11
  $A850  CD                         SWAP
  $A851  0B                         LOADL_quick   ; inline operand = 11
  $A852  B5                         MULT
  $A853  2B                         STORE_quick   ; inline operand = 11
  $A854  8D 64                      BYTE_PUSH_imm1         +100
  $A856  8A C8 00                   LOADL_imm2             $00C8
  $A859  1B                         LOADR_quick   ; inline operand = 11
  $A85A  BC                         SUB
  $A85B  B3                         PUSHL
  $A85C  8D 64                      BYTE_PUSH_imm1         +100
  $A85E  E9 3F E1 06                CALL_abs_imm1          $E13F (muldiv) {bytecode}, $06
  $A862  2A                         STORE_quick   ; inline operand = 10
  $A863  8D 64                      BYTE_PUSH_imm1         +100
  $A865  0C                         LOADL_quick   ; inline operand = 12
  $A866  7E                         ADD_qimm   ; inline operand = 14
  $A867  D3                         BYTE_DEREF
  $A868  8F 32                      BYTE_ADD_imm1          +50
  $A86A  B3                         PUSHL
  $A86B  3A                         PUSH_quick   ; inline operand = 10
  $A86C  E9 3F E1 06                CALL_abs_imm1          $E13F (muldiv) {bytecode}, $06
  $A870  CF                         RETURN

; ============================================================
; sub $A871   (frame_off=-12, body @ $A876)
; ============================================================
  $A876  8A 47 79                   LOADL_imm2             $7947 (officer_list_buf)
  $A879  2B                         STORE_quick   ; inline operand = 11
  $A87A  8E FC D2                   PUSH_imm2              $D2FC (deref_word)
  $A87D  3B                         PUSH_quick   ; inline operand = 11
  $A87E  3C                         PUSH_quick   ; inline operand = 12
  $A87F  E9 5B D4 06                CALL_abs_imm1          $D45B (build_officer_list) {bytecode}, $06
  $A883  28                         STORE_quick   ; inline operand = 8
  $A884  0B                         LOADL_quick   ; inline operand = 11
  $A885  B0                         DEREF
  $A886  2A                         STORE_quick   ; inline operand = 10
  $A887  40                         LOADL_qimm   ; inline operand = 0
  $A888  27                         STORE_quick   ; inline operand = 7
  $A889  40                         LOADL_qimm   ; inline operand = 0
  $A88A  D6 AE A8                   JUMP_abs               $A8AE
 >$A88D  0B                         LOADL_quick   ; inline operand = 11
  $A88E  B0                         DEREF
  $A88F  78                         ADD_qimm   ; inline operand = 8
  $A890  D3                         BYTE_DEREF
  $A891  26                         STORE_quick   ; inline operand = 6
  $A892  0D                         LOADL_quick   ; inline operand = 13
  $A893  D8 9E A8                   JUMPF_abs              $A89E
  $A896  0B                         LOADL_quick   ; inline operand = 11
  $A897  B0                         DEREF
  $A898  79                         ADD_qimm   ; inline operand = 9
  $A899  D3                         BYTE_DEREF
  $A89A  CD                         SWAP
  $A89B  06                         LOADL_quick   ; inline operand = 6
  $A89C  BB                         ADD
  $A89D  26                         STORE_quick   ; inline operand = 6
 >$A89E  07                         LOADL_quick   ; inline operand = 7
  $A89F  16                         LOADR_quick   ; inline operand = 6
  $A8A0  C6                         UCMPLT
  $A8A1  D8 A9 A8                   JUMPF_abs              $A8A9
  $A8A4  06                         LOADL_quick   ; inline operand = 6
  $A8A5  27                         STORE_quick   ; inline operand = 7
  $A8A6  0B                         LOADL_quick   ; inline operand = 11
  $A8A7  B0                         DEREF
  $A8A8  2A                         STORE_quick   ; inline operand = 10
 >$A8A9  0B                         LOADL_quick   ; inline operand = 11
  $A8AA  72                         ADD_qimm   ; inline operand = 2
  $A8AB  2B                         STORE_quick   ; inline operand = 11
  $A8AC  09                         LOADL_quick   ; inline operand = 9
  $A8AD  D0                         INC
 >$A8AE  29                         STORE_quick   ; inline operand = 9
  $A8AF  09                         LOADL_quick   ; inline operand = 9
  $A8B0  18                         LOADR_quick   ; inline operand = 8
  $A8B1  C6                         UCMPLT
  $A8B2  D7 8D A8                   JUMPT_abs              $A88D
  $A8B5  0A                         LOADL_quick   ; inline operand = 10
  $A8B6  CF                         RETURN

; ============================================================
; sub $A8B7   (frame_off=-84, body @ $A8BC)
; ============================================================
  $A8BC  DE B6 FF                   LEAL_far               $FFB6
  $A8BF  2B                         STORE_quick   ; inline operand = 11
  $A8C0  8E FC D2                   PUSH_imm2              $D2FC (deref_word)
  $A8C3  3B                         PUSH_quick   ; inline operand = 11
  $A8C4  3D                         PUSH_quick   ; inline operand = 13
  $A8C5  E9 5B D4 06                CALL_abs_imm1          $D45B (build_officer_list) {bytecode}, $06
  $A8C9  85 B2                      STORE_near             $B2
  $A8CB  3E                         PUSH_quick   ; inline operand = 14
  $A8CC  3B                         PUSH_quick   ; inline operand = 11
  $A8CD  E9 F4 A6 04                CALL_abs_imm1          $A6F4 (list_filter_out) {bytecode}, $04
  $A8D1  CD                         SWAP
  $A8D2  81 B2                      LOADL_near             $B2
  $A8D4  BC                         SUB
  $A8D5  85 B2                      STORE_near             $B2
  $A8D7  81 B2                      LOADL_near             $B2
  $A8D9  D7 DE A8                   JUMPT_abs              $A8DE
  $A8DC  40                         LOADL_qimm   ; inline operand = 0
  $A8DD  CF                         RETURN
 >$A8DE  40                         LOADL_qimm   ; inline operand = 0
  $A8DF  A8 FE 7A                   STORE_abs              $7AFE (list_page)
  $A8E2  81 B2                      LOADL_near             $B2
  $A8E4  D1                         DEC
  $A8E5  5D                         LOADR_qimm   ; inline operand = 13
  $A8E6  B8                         UDIV
  $A8E7  A8 FC 7A                   STORE_abs              $7AFC (list_page_max)
  $A8EA  A4 FC 7A                   LOADL_abs              $7AFC (list_page_max)
  $A8ED  D8 F4 A8                   JUMPF_abs              $A8F4
  $A8F0  4D                         LOADL_qimm   ; inline operand = 13
  $A8F1  D6 F6 A8                   JUMP_abs               $A8F6
 >$A8F4  81 B2                      LOADL_near             $B2
 >$A8F6  B3                         PUSHL
  $A8F7  61                         PUSH_qimm   ; inline operand = 1
  $A8F8  3B                         PUSH_quick   ; inline operand = 11
 >$A8F9  E9 C0 83 06                CALL_abs_imm1          $83C0 {native}, $06
 >$A8FD  AC F5 CE                   CALL_abs               $CEF5 (msgbox_de54) {bytecode}
  $A900  3C                         PUSH_quick   ; inline operand = 12
  $A901  E9 8B CF 02                CALL_abs_imm1          $CF8B (draw_label_de6c) {bytecode}, $02
  $A905  A4 FC 7A                   LOADL_abs              $7AFC (list_page_max)
  $A908  A6 FE 7A                   LOADR_abs              $7AFE (list_page)
  $A90B  C8                         UCMPGT
  $A90C  D8 13 A9                   JUMPF_abs              $A913
  $A90F  4D                         LOADL_qimm   ; inline operand = 13
  $A910  D6 1D A9                   JUMP_abs               $A91D
 >$A913  A4 FC 7A                   LOADL_abs              $7AFC (list_page_max)
  $A916  5D                         LOADR_qimm   ; inline operand = 13
  $A917  B5                         MULT
  $A918  B3                         PUSHL
  $A919  81 B2                      LOADL_near             $B2
  $A91B  B4                         POPR
  $A91C  BC                         SUB
 >$A91D  85 B0                      STORE_near             $B0
  $A91F  6D                         PUSH_qimm   ; inline operand = 13
  $A920  61                         PUSH_qimm   ; inline operand = 1
  $A921  60                         PUSH_qimm   ; inline operand = 0
  $A922  65                         PUSH_qimm   ; inline operand = 5
  $A923  63                         PUSH_qimm   ; inline operand = 3
  $A924  87 B0                      PUSH_near              $B0
  $A926  8E 86 A4                   PUSH_imm2              $A486
  $A929  8E F0 00                   PUSH_imm2              $00F0
  $A92C  62                         PUSH_qimm   ; inline operand = 2
  $A92D  E9 18 C1 12                CALL_abs_imm1          $C118 (call_in_bank) {native}, $12
  $A931  85 B4                      STORE_near             $B4
  $A933  81 B4                      LOADL_near             $B4
  $A935  8B FF                      BYTE_LOADR_imm1        -1
  $A937  C1                         CMPNE
  $A938  D8 45 A9                   JUMPF_abs              $A945
  $A93B  A4 FE 7A                   LOADL_abs              $7AFE (list_page)
  $A93E  5D                         LOADR_qimm   ; inline operand = 13
  $A93F  B5                         MULT
  $A940  83 B4                      LOADR_near             $B4
  $A942  BB                         ADD
  $A943  85 B4                      STORE_near             $B4
 >$A945  81 B4                      LOADL_near             $B4
  $A947  8B FF                      BYTE_LOADR_imm1        -1
  $A949  C1                         CMPNE
  $A94A  D8 5C A9                   JUMPF_abs              $A95C
  $A94D  81 B4                      LOADL_near             $B4
  $A94F  51                         LOADR_qimm   ; inline operand = 1
  $A950  C9                         UCMPGE
  $A951  D8 FD A8                   JUMPF_abs              $A8FD
  $A954  81 B4                      LOADL_near             $B4
  $A956  83 B2                      LOADR_near             $B2
  $A958  C7                         UCMPLE
  $A959  D8 FD A8                   JUMPF_abs              $A8FD
 >$A95C  81 B4                      LOADL_near             $B4
  $A95E  8B FF                      BYTE_LOADR_imm1        -1
  $A960  C0                         CMPEQ
  $A961  D8 EF A9                   JUMPF_abs              $A9EF
  $A964  A4 FC 7A                   LOADL_abs              $7AFC (list_page_max)
  $A967  D8 ED A9                   JUMPF_abs              $A9ED
  $A96A  8D 13                      BYTE_PUSH_imm1         +19
  $A96C  63                         PUSH_qimm   ; inline operand = 3
  $A96D  E9 3A C4 04                CALL_abs_imm1          $C43A (set_cursor_xy) {bytecode}, $04
  $A971  8E 5C BD                   PUSH_imm2              $BD5C (msg_change)
  $A974  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
 >$A978  AC 90 C1                   CALL_abs               $C190 (input_pending) {bytecode}
  $A97B  D7 78 A9                   JUMPT_abs              $A978
  $A97E  40                         LOADL_qimm   ; inline operand = 0
  $A97F  A8 BC 79                   STORE_abs              $79BC (menu_init_flag)
  $A982  61                         PUSH_qimm   ; inline operand = 1
  $A983  60                         PUSH_qimm   ; inline operand = 0
  $A984  60                         PUSH_qimm   ; inline operand = 0
  $A985  8D 13                      BYTE_PUSH_imm1         +19
  $A987  62                         PUSH_qimm   ; inline operand = 2
  $A988  61                         PUSH_qimm   ; inline operand = 1
  $A989  8E 86 A4                   PUSH_imm2              $A486
  $A98C  8E F0 00                   PUSH_imm2              $00F0
  $A98F  62                         PUSH_qimm   ; inline operand = 2
  $A990  E9 18 C1 12                CALL_abs_imm1          $C118 (call_in_bank) {native}, $12
  $A994  85 B4                      STORE_near             $B4
  $A996  60                         PUSH_qimm   ; inline operand = 0
  $A997  60                         PUSH_qimm   ; inline operand = 0
  $A998  61                         PUSH_qimm   ; inline operand = 1
  $A999  66                         PUSH_qimm   ; inline operand = 6
  $A99A  8D 13                      BYTE_PUSH_imm1         +19
  $A99C  63                         PUSH_qimm   ; inline operand = 3
  $A99D  67                         PUSH_qimm   ; inline operand = 7
  $A99E  E9 3F EE 0E                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0E
  $A9A2  81 B4                      LOADL_near             $B4
  $A9A4  8B FF                      BYTE_LOADR_imm1        -1
  $A9A6  C0                         CMPEQ
  $A9A7  D8 AC A9                   JUMPF_abs              $A9AC
  $A9AA  40                         LOADL_qimm   ; inline operand = 0
  $A9AB  CF                         RETURN
 >$A9AC  A4 FE 7A                   LOADL_abs              $7AFE (list_page)
  $A9AF  D0                         INC
  $A9B0  A8 FE 7A                   STORE_abs              $7AFE (list_page)
  $A9B3  A4 FE 7A                   LOADL_abs              $7AFE (list_page)
  $A9B6  A6 FC 7A                   LOADR_abs              $7AFC (list_page_max)
  $A9B9  C8                         UCMPGT
  $A9BA  D8 C1 A9                   JUMPF_abs              $A9C1
  $A9BD  40                         LOADL_qimm   ; inline operand = 0
  $A9BE  A8 FC 7A                   STORE_abs              $7AFC (list_page_max)
 >$A9C1  A4 FC 7A                   LOADL_abs              $7AFC (list_page_max)
  $A9C4  A6 FE 7A                   LOADR_abs              $7AFE (list_page)
  $A9C7  C8                         UCMPGT
  $A9C8  D8 CF A9                   JUMPF_abs              $A9CF
  $A9CB  4D                         LOADL_qimm   ; inline operand = 13
  $A9CC  D6 D9 A9                   JUMP_abs               $A9D9
 >$A9CF  A4 FC 7A                   LOADL_abs              $7AFC (list_page_max)
  $A9D2  5D                         LOADR_qimm   ; inline operand = 13
  $A9D3  B5                         MULT
  $A9D4  B3                         PUSHL
  $A9D5  81 B2                      LOADL_near             $B2
  $A9D7  B4                         POPR
  $A9D8  BC                         SUB
 >$A9D9  B3                         PUSHL
  $A9DA  A4 FE 7A                   LOADL_abs              $7AFE (list_page)
  $A9DD  5D                         LOADR_qimm   ; inline operand = 13
  $A9DE  B5                         MULT
  $A9DF  D0                         INC
  $A9E0  B3                         PUSHL
  $A9E1  A4 FE 7A                   LOADL_abs              $7AFE (list_page)
  $A9E4  8B 1A                      BYTE_LOADR_imm1        +26
  $A9E6  B5                         MULT
  $A9E7  1B                         LOADR_quick   ; inline operand = 11
  $A9E8  BB                         ADD
  $A9E9  B3                         PUSHL
  $A9EA  D6 F9 A8                   JUMP_abs               $A8F9
 >$A9ED  40                         LOADL_qimm   ; inline operand = 0
  $A9EE  CF                         RETURN
 >$A9EF  81 B4                      LOADL_near             $B4
  $A9F1  D1                         DEC
  $A9F2  D2                         LSHIFT1
  $A9F3  1B                         LOADR_quick   ; inline operand = 11
  $A9F4  BB                         ADD
  $A9F5  B0                         DEREF
  $A9F6  CF                         RETURN

; ============================================================
; sub $A9F7   (frame_off=-16, body @ $A9FC)
; ============================================================
  $A9FC  8E FC D2                   PUSH_imm2              $D2FC (deref_word)
  $A9FF  8E 47 79                   PUSH_imm2              $7947 (officer_list_buf)
  $AA02  3C                         PUSH_quick   ; inline operand = 12
  $AA03  E9 5B D4 06                CALL_abs_imm1          $D45B (build_officer_list) {bytecode}, $06
  $AA07  2B                         STORE_quick   ; inline operand = 11
  $AA08  3B                         PUSH_quick   ; inline operand = 11
  $AA09  3C                         PUSH_quick   ; inline operand = 12
  $AA0A  E9 3A A7 04                CALL_abs_imm1          $A73A (count_unready_officers) {bytecode}, $04
  $AA0E  29                         STORE_quick   ; inline operand = 9
  $AA0F  AC F5 CE                   CALL_abs               $CEF5 (msgbox_de54) {bytecode}
  $AA12  3B                         PUSH_quick   ; inline operand = 11
  $AA13  3C                         PUSH_quick   ; inline operand = 12
  $AA14  E9 62 A7 04                CALL_abs_imm1          $A762 (all_officers_ready) {bytecode}, $04
  $AA18  D8 26 AA                   JUMPF_abs              $AA26
  $AA1B  8E 63 BD                   PUSH_imm2              $BD63 (msg_everyone_already_has_a_ship)
  $AA1E  E9 8B CF 02                CALL_abs_imm1          $CF8B (draw_label_de6c) {bytecode}, $02
  $AA22  8A FF 00                   LOADL_imm2             $00FF
  $AA25  CF                         RETURN
 >$AA26  60                         PUSH_qimm   ; inline operand = 0
  $AA27  3C                         PUSH_quick   ; inline operand = 12
  $AA28  E9 71 A8 04                CALL_abs_imm1          $A871 (pick_highest_stat_officer) {bytecode}, $04
  $AA2C  26                         STORE_quick   ; inline operand = 6
  $AA2D  36                         PUSH_quick   ; inline operand = 6
  $AA2E  3C                         PUSH_quick   ; inline operand = 12
  $AA2F  E9 44 A8 04                CALL_abs_imm1          $A844 (ship_unit_cost) {bytecode}, $04
  $AA33  B3                         PUSHL
  $AA34  0C                         LOADL_quick   ; inline operand = 12
  $AA35  76                         ADD_qimm   ; inline operand = 6
  $AA36  B0                         DEREF
  $AA37  B4                         POPR
  $AA38  C6                         UCMPLT
  $AA39  D8 4C AA                   JUMPF_abs              $AA4C
  $AA3C  60                         PUSH_qimm   ; inline operand = 0
  $AA3D  8E 45 A2                   PUSH_imm2              $A245
  $AA40  8E E2 00                   PUSH_imm2              $00E2
  $AA43  62                         PUSH_qimm   ; inline operand = 2
  $AA44  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $AA48  8A FF 00                   LOADL_imm2             $00FF
  $AA4B  CF                         RETURN
 >$AA4C  61                         PUSH_qimm   ; inline operand = 1
  $AA4D  E9 5B 8B 02                CALL_abs_imm1          $8B5B {native}, $02
 >$AA51  AC F5 CE                   CALL_abs               $CEF5 (msgbox_de54) {bytecode}
  $AA54  8E 87 A7                   PUSH_imm2              $A787 (can_buy_ship)
  $AA57  3C                         PUSH_quick   ; inline operand = 12
  $AA58  8E 46 9F                   PUSH_imm2              $9F46
  $AA5B  E9 B7 A8 06                CALL_abs_imm1          $A8B7 (select_officer_filtered_paged) {bytecode}, $06
  $AA5F  26                         STORE_quick   ; inline operand = 6
  $AA60  D7 77 AA                   JUMPT_abs              $AA77
  $AA63  60                         PUSH_qimm   ; inline operand = 0
  $AA64  E9 5B 8B 02                CALL_abs_imm1          $8B5B {native}, $02
  $AA68  8E 09 A5                   PUSH_imm2              $A509
  $AA6B  8E E2 00                   PUSH_imm2              $00E2
  $AA6E  62                         PUSH_qimm   ; inline operand = 2
  $AA6F  E9 18 C1 06                CALL_abs_imm1          $C118 (call_in_bank) {native}, $06
  $AA73  8A FF 00                   LOADL_imm2             $00FF
  $AA76  CF                         RETURN
 >$AA77  65                         PUSH_qimm   ; inline operand = 5
  $AA78  36                         PUSH_quick   ; inline operand = 6
  $AA79  8E A2 A1                   PUSH_imm2              $A1A2
  $AA7C  8E F0 00                   PUSH_imm2              $00F0
  $AA7F  62                         PUSH_qimm   ; inline operand = 2
  $AA80  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
  $AA84  D8 51 AA                   JUMPF_abs              $AA51
  $AA87  60                         PUSH_qimm   ; inline operand = 0
  $AA88  E9 5B 8B 02                CALL_abs_imm1          $8B5B {native}, $02
  $AA8C  36                         PUSH_quick   ; inline operand = 6
  $AA8D  3C                         PUSH_quick   ; inline operand = 12
  $AA8E  E9 44 A8 04                CALL_abs_imm1          $A844 (ship_unit_cost) {bytecode}, $04
  $AA92  27                         STORE_quick   ; inline operand = 7
  $AA93  0C                         LOADL_quick   ; inline operand = 12
  $AA94  76                         ADD_qimm   ; inline operand = 6
  $AA95  B0                         DEREF
  $AA96  17                         LOADR_quick   ; inline operand = 7
  $AA97  C6                         UCMPLT
  $AA98  D8 AB AA                   JUMPF_abs              $AAAB
  $AA9B  60                         PUSH_qimm   ; inline operand = 0
  $AA9C  8E 45 A2                   PUSH_imm2              $A245
  $AA9F  8E E2 00                   PUSH_imm2              $00E2
  $AAA2  62                         PUSH_qimm   ; inline operand = 2
  $AAA3  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $AAA7  8A FF 00                   LOADL_imm2             $00FF
  $AAAA  CF                         RETURN
 >$AAAB  AC F5 CE                   CALL_abs               $CEF5 (msgbox_de54) {bytecode}
  $AAAE  39                         PUSH_quick   ; inline operand = 9
  $AAAF  06                         LOADL_quick   ; inline operand = 6
  $AAB0  78                         ADD_qimm   ; inline operand = 8
  $AAB1  D3                         BYTE_DEREF
  $AAB2  8F C4                      BYTE_ADD_imm1          -60
  $AAB4  5A                         LOADR_qimm   ; inline operand = 10
  $AAB5  B8                         UDIV
  $AAB6  D0                         INC
  $AAB7  B3                         PUSHL
  $AAB8  E9 A5 F2 04                CALL_abs_imm1          $F2A5 (min16) {native}, $04
  $AABC  29                         STORE_quick   ; inline operand = 9
  $AABD  39                         PUSH_quick   ; inline operand = 9
  $AABE  0C                         LOADL_quick   ; inline operand = 12
  $AABF  76                         ADD_qimm   ; inline operand = 6
  $AAC0  B0                         DEREF
  $AAC1  17                         LOADR_quick   ; inline operand = 7
  $AAC2  B8                         UDIV
  $AAC3  B3                         PUSHL
  $AAC4  E9 A5 F2 04                CALL_abs_imm1          $F2A5 (min16) {native}, $04
  $AAC8  29                         STORE_quick   ; inline operand = 9
  $AAC9  39                         PUSH_quick   ; inline operand = 9
  $AACA  61                         PUSH_qimm   ; inline operand = 1
  $AACB  8E 83 BD                   PUSH_imm2              $BD83 (msg_make_how_many_ships)
  $AACE  E9 F4 CD 06                CALL_abs_imm1          $CDF4 (prompt_number) {bytecode}, $06
  $AAD2  2A                         STORE_quick   ; inline operand = 10
  $AAD3  8B FF                      BYTE_LOADR_imm1        -1
  $AAD5  C0                         CMPEQ
  $AAD6  D8 E8 AA                   JUMPF_abs              $AAE8
  $AAD9  8E 09 A5                   PUSH_imm2              $A509
  $AADC  8E E2 00                   PUSH_imm2              $00E2
  $AADF  62                         PUSH_qimm   ; inline operand = 2
  $AAE0  E9 18 C1 06                CALL_abs_imm1          $C118 (call_in_bank) {native}, $06
  $AAE4  8A FF 00                   LOADL_imm2             $00FF
  $AAE7  CF                         RETURN
 >$AAE8  0A                         LOADL_quick   ; inline operand = 10
  $AAE9  CD                         SWAP
  $AAEA  07                         LOADL_quick   ; inline operand = 7
  $AAEB  B5                         MULT
  $AAEC  27                         STORE_quick   ; inline operand = 7
  $AAED  AC F5 CE                   CALL_abs               $CEF5 (msgbox_de54) {bytecode}
  $AAF0  37                         PUSH_quick   ; inline operand = 7
  $AAF1  8E 97 BD                   PUSH_imm2              $BD97 (msg_it_will_require_gold)
  $AAF4  E9 35 CF 04                CALL_abs_imm1          $CF35 (draw_titled_de64) {bytecode}, $04
  $AAF8  0C                         LOADL_quick   ; inline operand = 12
  $AAF9  76                         ADD_qimm   ; inline operand = 6
  $AAFA  B0                         DEREF
  $AAFB  17                         LOADR_quick   ; inline operand = 7
  $AAFC  C6                         UCMPLT
  $AAFD  D8 10 AB                   JUMPF_abs              $AB10
  $AB00  60                         PUSH_qimm   ; inline operand = 0
  $AB01  8E 45 A2                   PUSH_imm2              $A245
  $AB04  8E E2 00                   PUSH_imm2              $00E2
  $AB07  62                         PUSH_qimm   ; inline operand = 2
  $AB08  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $AB0C  8A FF 00                   LOADL_imm2             $00FF
  $AB0F  CF                         RETURN
 >$AB10  AC 89 CE                   CALL_abs               $CE89 (confirm_dialog_de3a) {bytecode}
  $AB13  D7 25 AB                   JUMPT_abs              $AB25
  $AB16  8E 09 A5                   PUSH_imm2              $A509
  $AB19  8E E2 00                   PUSH_imm2              $00E2
  $AB1C  62                         PUSH_qimm   ; inline operand = 2
  $AB1D  E9 18 C1 06                CALL_abs_imm1          $C118 (call_in_bank) {native}, $06
  $AB21  8A FF 00                   LOADL_imm2             $00FF
  $AB24  CF                         RETURN
 >$AB25  61                         PUSH_qimm   ; inline operand = 1
  $AB26  E9 5B 8B 02                CALL_abs_imm1          $8B5B {native}, $02
  $AB2A  8A 00 7B                   LOADL_imm2             $7B00
  $AB2D  24                         STORE_quick   ; inline operand = 4
  $AB2E  8E FC D2                   PUSH_imm2              $D2FC (deref_word)
  $AB31  34                         PUSH_quick   ; inline operand = 4
  $AB32  3C                         PUSH_quick   ; inline operand = 12
  $AB33  E9 5B D4 06                CALL_abs_imm1          $D45B (build_officer_list) {bytecode}, $06
  $AB37  28                         STORE_quick   ; inline operand = 8
  $AB38  40                         LOADL_qimm   ; inline operand = 0
  $AB39  A8 FE 7A                   STORE_abs              $7AFE (list_page)
  $AB3C  A8 E6 7B                   STORE_abs              $7BE6 (sel_officer)
  $AB3F  08                         LOADL_quick   ; inline operand = 8
  $AB40  D1                         DEC
  $AB41  5D                         LOADR_qimm   ; inline operand = 13
  $AB42  B8                         UDIV
  $AB43  A8 FC 7A                   STORE_abs              $7AFC (list_page_max)
  $AB46  A4 FC 7A                   LOADL_abs              $7AFC (list_page_max)
  $AB49  D8 50 AB                   JUMPF_abs              $AB50
  $AB4C  4D                         LOADL_qimm   ; inline operand = 13
  $AB4D  D6 51 AB                   JUMP_abs               $AB51
 >$AB50  08                         LOADL_quick   ; inline operand = 8
 >$AB51  B3                         PUSHL
  $AB52  61                         PUSH_qimm   ; inline operand = 1
  $AB53  34                         PUSH_quick   ; inline operand = 4
  $AB54  8E 7B A5                   PUSH_imm2              $A57B
  $AB57  8E E2 00                   PUSH_imm2              $00E2
  $AB5A  62                         PUSH_qimm   ; inline operand = 2
  $AB5B  E9 18 C1 0C                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0C
  $AB5F  D6 A9 AB                   JUMP_abs               $ABA9
 >$AB62  3A                         PUSH_quick   ; inline operand = 10
  $AB63  8E B1 BD                   PUSH_imm2              $BDB1 (msg_tremaining)
  $AB66  E9 35 CF 04                CALL_abs_imm1          $CF35 (draw_titled_de64) {bytecode}, $04
  $AB6A  AC F5 CE                   CALL_abs               $CEF5 (msgbox_de54) {bytecode}
  $AB6D  38                         PUSH_quick   ; inline operand = 8
  $AB6E  34                         PUSH_quick   ; inline operand = 4
  $AB6F  60                         PUSH_qimm   ; inline operand = 0
  $AB70  8E 42 A6                   PUSH_imm2              $A642
  $AB73  8E E2 00                   PUSH_imm2              $00E2
  $AB76  62                         PUSH_qimm   ; inline operand = 2
  $AB77  E9 18 C1 0C                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0C
  $AB7B  25                         STORE_quick   ; inline operand = 5
  $AB7C  D8 62 AB                   JUMPF_abs              $AB62
  $AB7F  05                         LOADL_quick   ; inline operand = 5
  $AB80  8F 11                      BYTE_ADD_imm1          +17
  $AB82  D3                         BYTE_DEREF
  $AB83  8B 40                      BYTE_LOADR_imm1        +64
  $AB85  DA                         AND
  $AB86  D7 62 AB                   JUMPT_abs              $AB62
  $AB89  8D 40                      BYTE_PUSH_imm1         +64
  $AB8B  05                         LOADL_quick   ; inline operand = 5
  $AB8C  8F 11                      BYTE_ADD_imm1          +17
  $AB8E  B4                         POPR
  $AB8F  B3                         PUSHL
  $AB90  D3                         BYTE_DEREF
  $AB91  DB                         OR
  $AB92  D4                         BYTE_POPSTORE
  $AB93  41                         LOADL_qimm   ; inline operand = 1
  $AB94  A8 BC 79                   STORE_abs              $79BC (menu_init_flag)
  $AB97  61                         PUSH_qimm   ; inline operand = 1
  $AB98  AA E6 7B                   PUSH_abs               $7BE6 (sel_officer)
  $AB9B  8E 03 A6                   PUSH_imm2              $A603
  $AB9E  8E E2 00                   PUSH_imm2              $00E2
  $ABA1  62                         PUSH_qimm   ; inline operand = 2
  $ABA2  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
  $ABA6  0A                         LOADL_quick   ; inline operand = 10
  $ABA7  D1                         DEC
  $ABA8  2A                         STORE_quick   ; inline operand = 10
 >$ABA9  0A                         LOADL_quick   ; inline operand = 10
  $ABAA  D7 62 AB                   JUMPT_abs              $AB62
  $ABAD  40                         LOADL_qimm   ; inline operand = 0
  $ABAE  A8 BC 79                   STORE_abs              $79BC (menu_init_flag)
  $ABB1  37                         PUSH_quick   ; inline operand = 7
  $ABB2  0C                         LOADL_quick   ; inline operand = 12
  $ABB3  76                         ADD_qimm   ; inline operand = 6
  $ABB4  B3                         PUSHL
  $ABB5  E9 75 E1 04                CALL_abs_imm1          $E175 (sub_word_saturating) {bytecode}, $04
  $ABB9  65                         PUSH_qimm   ; inline operand = 5
  $ABBA  36                         PUSH_quick   ; inline operand = 6
  $ABBB  E9 51 8C 04                CALL_abs_imm1          $8C51 {native}, $04
  $ABBF  65                         PUSH_qimm   ; inline operand = 5
  $ABC0  36                         PUSH_quick   ; inline operand = 6
  $ABC1  E9 89 8C 04                CALL_abs_imm1          $8C89 {native}, $04
  $ABC5  45                         LOADL_qimm   ; inline operand = 5
  $ABC6  CF                         RETURN

; ============================================================
; sub $ABC7   (frame_off=-2, body @ $ABCC)
; ============================================================
  $ABCC  0C                         LOADL_quick   ; inline operand = 12
  $ABCD  72                         ADD_qimm   ; inline operand = 2
  $ABCE  D3                         BYTE_DEREF
  $ABCF  B3                         PUSHL
  $ABD0  0C                         LOADL_quick   ; inline operand = 12
  $ABD1  D0                         INC
  $ABD2  D3                         BYTE_DEREF
  $ABD3  B4                         POPR
  $ABD4  BB                         ADD
  $ABD5  D2                         LSHIFT1
  $ABD6  2B                         STORE_quick   ; inline operand = 11
  $ABD7  3B                         PUSH_quick   ; inline operand = 11
  $ABD8  65                         PUSH_qimm   ; inline operand = 5
  $ABD9  3D                         PUSH_quick   ; inline operand = 13
  $ABDA  E9 35 D0 02                CALL_abs_imm1          $D035 (list_sum_field16) {bytecode}, $02
  $ABDE  B3                         PUSHL
  $ABDF  E9 3F E1 06                CALL_abs_imm1          $E13F (muldiv) {bytecode}, $06
  $ABE3  D0                         INC
  $ABE4  CF                         RETURN

; ============================================================
; sub $ABE5   (frame_off=-4, body @ $ABEA)
; ============================================================
  $ABEA  0C                         LOADL_quick   ; inline operand = 12
  $ABEB  72                         ADD_qimm   ; inline operand = 2
  $ABEC  D3                         BYTE_DEREF
  $ABED  B3                         PUSHL
  $ABEE  0C                         LOADL_quick   ; inline operand = 12
  $ABEF  D0                         INC
  $ABF0  D3                         BYTE_DEREF
  $ABF1  B4                         POPR
  $ABF2  BB                         ADD
  $ABF3  D2                         LSHIFT1
  $ABF4  2B                         STORE_quick   ; inline operand = 11
  $ABF5  0D                         LOADL_quick   ; inline operand = 13
  $ABF6  8F 13                      BYTE_ADD_imm1          +19
  $ABF8  D3                         BYTE_DEREF
  $ABF9  B3                         PUSHL
  $ABFA  89 64                      BYTE_LOADL_imm1        +100
  $ABFC  B4                         POPR
  $ABFD  BC                         SUB
  $ABFE  2A                         STORE_quick   ; inline operand = 10
  $ABFF  0D                         LOADL_quick   ; inline operand = 13
  $AC00  7A                         ADD_qimm   ; inline operand = 10
  $AC01  B0                         DEREF
  $AC02  B3                         PUSHL
  $AC03  3B                         PUSH_quick   ; inline operand = 11
  $AC04  3A                         PUSH_quick   ; inline operand = 10
  $AC05  3D                         PUSH_quick   ; inline operand = 13
  $AC06  E9 35 D0 02                CALL_abs_imm1          $D035 (list_sum_field16) {bytecode}, $02
  $AC0A  55                         LOADR_qimm   ; inline operand = 5
  $AC0B  B5                         MULT
  $AC0C  B3                         PUSHL
  $AC0D  E9 3F E1 06                CALL_abs_imm1          $E13F (muldiv) {bytecode}, $06
  $AC11  D0                         INC
  $AC12  B3                         PUSHL
  $AC13  E9 A5 F2 04                CALL_abs_imm1          $F2A5 (min16) {native}, $04
  $AC17  CF                         RETURN

; ============================================================
; sub $AC18   (frame_off=-11, body @ $AC1D)
; ============================================================
  $AC1D  AC F5 CE                   CALL_abs               $CEF5 (msgbox_de54) {bytecode}
  $AC20  3C                         PUSH_quick   ; inline operand = 12
  $AC21  E9 35 D0 02                CALL_abs_imm1          $D035 (list_sum_field16) {bytecode}, $02
  $AC25  D7 39 AC                   JUMPT_abs              $AC39
  $AC28  8D 10                      BYTE_PUSH_imm1         +16
  $AC2A  8E 45 A2                   PUSH_imm2              $A245
  $AC2D  8E E2 00                   PUSH_imm2              $00E2
  $AC30  62                         PUSH_qimm   ; inline operand = 2
  $AC31  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $AC35  8A FF 00                   LOADL_imm2             $00FF
  $AC38  CF                         RETURN
 >$AC39  0C                         LOADL_quick   ; inline operand = 12
  $AC3A  8F 13                      BYTE_ADD_imm1          +19
  $AC3C  D3                         BYTE_DEREF
  $AC3D  8B 64                      BYTE_LOADR_imm1        +100
  $AC3F  C0                         CMPEQ
  $AC40  D8 54 AC                   JUMPF_abs              $AC54
  $AC43  8D 11                      BYTE_PUSH_imm1         +17
  $AC45  8E 45 A2                   PUSH_imm2              $A245
  $AC48  8E E2 00                   PUSH_imm2              $00E2
  $AC4B  62                         PUSH_qimm   ; inline operand = 2
  $AC4C  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $AC50  8A FF 00                   LOADL_imm2             $00FF
  $AC53  CF                         RETURN
 >$AC54  61                         PUSH_qimm   ; inline operand = 1
  $AC55  3C                         PUSH_quick   ; inline operand = 12
  $AC56  E9 71 A8 04                CALL_abs_imm1          $A871 (pick_highest_stat_officer) {bytecode}, $04
  $AC5A  2B                         STORE_quick   ; inline operand = 11
  $AC5B  0B                         LOADL_quick   ; inline operand = 11
  $AC5C  77                         ADD_qimm   ; inline operand = 7
  $AC5D  2A                         STORE_quick   ; inline operand = 10
  $AC5E  3C                         PUSH_quick   ; inline operand = 12
  $AC5F  3A                         PUSH_quick   ; inline operand = 10
  $AC60  E9 C7 AB 04                CALL_abs_imm1          $ABC7 (weapon_batch_cost) {bytecode}, $04
  $AC64  85 F7                      STORE_near             $F7
  $AC66  0C                         LOADL_quick   ; inline operand = 12
  $AC67  7A                         ADD_qimm   ; inline operand = 10
  $AC68  B0                         DEREF
  $AC69  83 F7                      LOADR_near             $F7
  $AC6B  C6                         UCMPLT
  $AC6C  D8 80 AC                   JUMPF_abs              $AC80
  $AC6F  8D 12                      BYTE_PUSH_imm1         +18
  $AC71  8E 45 A2                   PUSH_imm2              $A245
  $AC74  8E E2 00                   PUSH_imm2              $00E2
  $AC77  62                         PUSH_qimm   ; inline operand = 2
  $AC78  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $AC7C  8A FF 00                   LOADL_imm2             $00FF
  $AC7F  CF                         RETURN
 >$AC80  61                         PUSH_qimm   ; inline operand = 1
  $AC81  E9 5B 8B 02                CALL_abs_imm1          $8B5B {native}, $02
 >$AC85  AC F5 CE                   CALL_abs               $CEF5 (msgbox_de54) {bytecode}
  $AC88  8E F4 A7                   PUSH_imm2              $A7F4 (can_make_weapons)
  $AC8B  3C                         PUSH_quick   ; inline operand = 12
  $AC8C  8E 46 9F                   PUSH_imm2              $9F46
  $AC8F  E9 B7 A8 06                CALL_abs_imm1          $A8B7 (select_officer_filtered_paged) {bytecode}, $06
  $AC93  2B                         STORE_quick   ; inline operand = 11
  $AC94  D7 AB AC                   JUMPT_abs              $ACAB
  $AC97  60                         PUSH_qimm   ; inline operand = 0
  $AC98  E9 5B 8B 02                CALL_abs_imm1          $8B5B {native}, $02
  $AC9C  8E 09 A5                   PUSH_imm2              $A509
  $AC9F  8E E2 00                   PUSH_imm2              $00E2
  $ACA2  62                         PUSH_qimm   ; inline operand = 2
  $ACA3  E9 18 C1 06                CALL_abs_imm1          $C118 (call_in_bank) {native}, $06
  $ACA7  8A FF 00                   LOADL_imm2             $00FF
  $ACAA  CF                         RETURN
 >$ACAB  66                         PUSH_qimm   ; inline operand = 6
  $ACAC  3B                         PUSH_quick   ; inline operand = 11
  $ACAD  8E A2 A1                   PUSH_imm2              $A1A2
  $ACB0  8E F0 00                   PUSH_imm2              $00F0
  $ACB3  62                         PUSH_qimm   ; inline operand = 2
  $ACB4  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
  $ACB8  D8 85 AC                   JUMPF_abs              $AC85
  $ACBB  60                         PUSH_qimm   ; inline operand = 0
  $ACBC  E9 5B 8B 02                CALL_abs_imm1          $8B5B {native}, $02
  $ACC0  0B                         LOADL_quick   ; inline operand = 11
  $ACC1  77                         ADD_qimm   ; inline operand = 7
  $ACC2  2A                         STORE_quick   ; inline operand = 10
  $ACC3  3C                         PUSH_quick   ; inline operand = 12
  $ACC4  3A                         PUSH_quick   ; inline operand = 10
  $ACC5  E9 C7 AB 04                CALL_abs_imm1          $ABC7 (weapon_batch_cost) {bytecode}, $04
  $ACC9  85 F7                      STORE_near             $F7
  $ACCB  0C                         LOADL_quick   ; inline operand = 12
  $ACCC  7A                         ADD_qimm   ; inline operand = 10
  $ACCD  B0                         DEREF
  $ACCE  83 F7                      LOADR_near             $F7
  $ACD0  C6                         UCMPLT
  $ACD1  D8 E5 AC                   JUMPF_abs              $ACE5
  $ACD4  8D 12                      BYTE_PUSH_imm1         +18
  $ACD6  8E 45 A2                   PUSH_imm2              $A245
  $ACD9  8E E2 00                   PUSH_imm2              $00E2
  $ACDC  62                         PUSH_qimm   ; inline operand = 2
  $ACDD  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $ACE1  8A FF 00                   LOADL_imm2             $00FF
  $ACE4  CF                         RETURN
 >$ACE5  AC F5 CE                   CALL_abs               $CEF5 (msgbox_de54) {bytecode}
  $ACE8  3C                         PUSH_quick   ; inline operand = 12
  $ACE9  3A                         PUSH_quick   ; inline operand = 10
  $ACEA  E9 E5 AB 04                CALL_abs_imm1          $ABE5 (max_weapons_makeable) {bytecode}, $04
  $ACEE  B3                         PUSHL
  $ACEF  87 F7                      PUSH_near              $F7
  $ACF1  8E C6 BD                   PUSH_imm2              $BDC6 (msg_use_how_muchmetal)
  $ACF4  E9 F4 CD 06                CALL_abs_imm1          $CDF4 (prompt_number) {bytecode}, $06
  $ACF8  85 F5                      STORE_near             $F5
  $ACFA  8B FF                      BYTE_LOADR_imm1        -1
  $ACFC  C0                         CMPEQ
  $ACFD  D8 0F AD                   JUMPF_abs              $AD0F
  $AD00  8E 09 A5                   PUSH_imm2              $A509
  $AD03  8E E2 00                   PUSH_imm2              $00E2
  $AD06  62                         PUSH_qimm   ; inline operand = 2
  $AD07  E9 18 C1 06                CALL_abs_imm1          $C118 (call_in_bank) {native}, $06
  $AD0B  8A FF 00                   LOADL_imm2             $00FF
  $AD0E  CF                         RETURN
 >$AD0F  0A                         LOADL_quick   ; inline operand = 10
  $AD10  72                         ADD_qimm   ; inline operand = 2
  $AD11  D3                         BYTE_DEREF
  $AD12  B3                         PUSHL
  $AD13  0A                         LOADL_quick   ; inline operand = 10
  $AD14  D0                         INC
  $AD15  D3                         BYTE_DEREF
  $AD16  B4                         POPR
  $AD17  BB                         ADD
  $AD18  A2 FB FF                   BYTE_STORE_far         $FFFB
  $AD1B  8E FA 00                   PUSH_imm2              $00FA
  $AD1E  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $AD21  B3                         PUSHL
  $AD22  87 F5                      PUSH_near              $F5
  $AD24  E9 3F E1 06                CALL_abs_imm1          $E13F (muldiv) {bytecode}, $06
  $AD28  D0                         INC
  $AD29  85 F9                      STORE_near             $F9
  $AD2B  3C                         PUSH_quick   ; inline operand = 12
  $AD2C  E9 35 D0 02                CALL_abs_imm1          $D035 (list_sum_field16) {bytecode}, $02
  $AD30  B3                         PUSHL
  $AD31  8D 64                      BYTE_PUSH_imm1         +100
  $AD33  87 F9                      PUSH_near              $F9
  $AD35  E9 3F E1 06                CALL_abs_imm1          $E13F (muldiv) {bytecode}, $06
  $AD39  85 F9                      STORE_near             $F9
  $AD3B  8D 64                      BYTE_PUSH_imm1         +100
  $AD3D  81 F9                      LOADL_near             $F9
  $AD3F  B3                         PUSHL
  $AD40  0C                         LOADL_quick   ; inline operand = 12
  $AD41  8F 13                      BYTE_ADD_imm1          +19
  $AD43  B3                         PUSHL
  $AD44  E9 29 E2 06                CALL_abs_imm1          $E229 (add_byte_clamped) {bytecode}, $06
  $AD48  87 F5                      PUSH_near              $F5
  $AD4A  0C                         LOADL_quick   ; inline operand = 12
  $AD4B  7A                         ADD_qimm   ; inline operand = 10
  $AD4C  B3                         PUSHL
  $AD4D  E9 75 E1 04                CALL_abs_imm1          $E175 (sub_word_saturating) {bytecode}, $04
  $AD51  AC F5 CE                   CALL_abs               $CEF5 (msgbox_de54) {bytecode}
  $AD54  0C                         LOADL_quick   ; inline operand = 12
  $AD55  8F 13                      BYTE_ADD_imm1          +19
  $AD57  D3                         BYTE_DEREF
  $AD58  B3                         PUSHL
  $AD59  8E D9 BD                   PUSH_imm2              $BDD9 (msg_arms_is_now)
  $AD5C  E9 35 CF 04                CALL_abs_imm1          $CF35 (draw_titled_de64) {bytecode}, $04
  $AD60  66                         PUSH_qimm   ; inline operand = 6
  $AD61  3B                         PUSH_quick   ; inline operand = 11
  $AD62  E9 51 8C 04                CALL_abs_imm1          $8C51 {native}, $04
  $AD66  66                         PUSH_qimm   ; inline operand = 6
  $AD67  3B                         PUSH_quick   ; inline operand = 11
  $AD68  E9 89 8C 04                CALL_abs_imm1          $8C89 {native}, $04
  $AD6C  46                         LOADL_qimm   ; inline operand = 6
  $AD6D  CF                         RETURN

; ============================================================
; sub $AD6E   (frame_off=-6, body @ $AD73)
; ============================================================
  $AD73  8E 38 BD                   PUSH_imm2              $BD38 (msg_do_which_bd38)
  $AD76  E9 8B CF 02                CALL_abs_imm1          $CF8B (draw_label_de6c) {bytecode}, $02
  $AD7A  61                         PUSH_qimm   ; inline operand = 1
  $AD7B  61                         PUSH_qimm   ; inline operand = 1
  $AD7C  62                         PUSH_qimm   ; inline operand = 2
  $AD7D  63                         PUSH_qimm   ; inline operand = 3
  $AD7E  8E F2 A5                   PUSH_imm2              $A5F2
  $AD81  8E F0 00                   PUSH_imm2              $00F0
  $AD84  62                         PUSH_qimm   ; inline operand = 2
  $AD85  E9 18 C1 0E                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0E
  $AD89  2B                         STORE_quick   ; inline operand = 11
  $AD8A  8B FF                      BYTE_LOADR_imm1        -1
  $AD8C  C0                         CMPEQ
  $AD8D  D8 9F AD                   JUMPF_abs              $AD9F
  $AD90  8E 09 A5                   PUSH_imm2              $A509
  $AD93  8E E2 00                   PUSH_imm2              $00E2
  $AD96  62                         PUSH_qimm   ; inline operand = 2
  $AD97  E9 18 C1 06                CALL_abs_imm1          $C118 (call_in_bank) {native}, $06
  $AD9B  8A FF 00                   LOADL_imm2             $00FF
  $AD9E  CF                         RETURN
 >$AD9F  AC 15 CF                   CALL_abs               $CF15 (msgbox_de5c) {bytecode}
  $ADA2  0B                         LOADL_quick   ; inline operand = 11
  $ADA3  D1                         DEC
  $ADA4  D2                         LSHIFT1
  $ADA5  8C 49 BD                   LOADR_imm2             $BD49
  $ADA8  BB                         ADD
  $ADA9  B0                         DEREF
  $ADAA  B3                         PUSHL
  $ADAB  E9 8B CF 02                CALL_abs_imm1          $CF8B (draw_label_de6c) {bytecode}, $02
  $ADAF  8E FC D2                   PUSH_imm2              $D2FC (deref_word)
  $ADB2  8E 47 79                   PUSH_imm2              $7947 (officer_list_buf)
  $ADB5  3C                         PUSH_quick   ; inline operand = 12
  $ADB6  E9 5B D4 06                CALL_abs_imm1          $D45B (build_officer_list) {bytecode}, $06
  $ADBA  2A                         STORE_quick   ; inline operand = 10
  $ADBB  0B                         LOADL_quick   ; inline operand = 11
  $ADBC  51                         LOADR_qimm   ; inline operand = 1
  $ADBD  C0                         CMPEQ
  $ADBE  D8 C7 AD                   JUMPF_abs              $ADC7
  $ADC1  8A 87 A7                   LOADL_imm2             $A787 (can_buy_ship)
  $ADC4  D6 CA AD                   JUMP_abs               $ADCA
 >$ADC7  8A F4 A7                   LOADL_imm2             $A7F4 (can_make_weapons)
 >$ADCA  B3                         PUSHL
  $ADCB  8E 47 79                   PUSH_imm2              $7947 (officer_list_buf)
  $ADCE  E9 F4 A6 04                CALL_abs_imm1          $A6F4 (list_filter_out) {bytecode}, $04
  $ADD2  CD                         SWAP
  $ADD3  0A                         LOADL_quick   ; inline operand = 10
  $ADD4  BC                         SUB
  $ADD5  2A                         STORE_quick   ; inline operand = 10
  $ADD6  0A                         LOADL_quick   ; inline operand = 10
  $ADD7  D7 EB AD                   JUMPT_abs              $ADEB
  $ADDA  8D 13                      BYTE_PUSH_imm1         +19
  $ADDC  8E 45 A2                   PUSH_imm2              $A245
  $ADDF  8E E2 00                   PUSH_imm2              $00E2
  $ADE2  62                         PUSH_qimm   ; inline operand = 2
  $ADE3  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $ADE7  8A FF 00                   LOADL_imm2             $00FF
  $ADEA  CF                         RETURN
 >$ADEB  0B                         LOADL_quick   ; inline operand = 11
  $ADEC  51                         LOADR_qimm   ; inline operand = 1
  $ADED  C0                         CMPEQ
  $ADEE  D8 F9 AD                   JUMPF_abs              $ADF9
  $ADF1  3C                         PUSH_quick   ; inline operand = 12
  $ADF2  E9 F7 A9 02                CALL_abs_imm1          $A9F7 (cmd_make_ships) {bytecode}, $02
  $ADF6  D6 04 AE                   JUMP_abs               $AE04
 >$ADF9  0B                         LOADL_quick   ; inline operand = 11
  $ADFA  52                         LOADR_qimm   ; inline operand = 2
  $ADFB  C0                         CMPEQ
  $ADFC  D8 05 AE                   JUMPF_abs              $AE05
  $ADFF  3C                         PUSH_quick   ; inline operand = 12
  $AE00  E9 18 AC 02                CALL_abs_imm1          $AC18 (cmd_make_weapons) {bytecode}, $02
 >$AE04  29                         STORE_quick   ; inline operand = 9
 >$AE05  09                         LOADL_quick   ; inline operand = 9
  $AE06  CF                         RETURN

; ============================================================
; sub $AE07   (frame_off=-6, body @ $AE0C)
; ============================================================
  $AE0C  8A 3A 73                   LOADL_imm2             $733A (prefecture_array)
  $AE0F  2B                         STORE_quick   ; inline operand = 11
  $AE10  40                         LOADL_qimm   ; inline operand = 0
  $AE11  29                         STORE_quick   ; inline operand = 9
  $AE12  89 31                      BYTE_LOADL_imm1        +49
  $AE14  2A                         STORE_quick   ; inline operand = 10
 >$AE15  3B                         PUSH_quick   ; inline operand = 11
  $AE16  3C                         PUSH_quick   ; inline operand = 12
  $AE17  E9 53 D0 04                CALL_abs_imm1          $D053 (officers_same_sub3) {bytecode}, $04
  $AE1B  D8 21 AE                   JUMPF_abs              $AE21
  $AE1E  09                         LOADL_quick   ; inline operand = 9
  $AE1F  D0                         INC
  $AE20  29                         STORE_quick   ; inline operand = 9
 >$AE21  0B                         LOADL_quick   ; inline operand = 11
  $AE22  8F 18                      BYTE_ADD_imm1          +24
  $AE24  2B                         STORE_quick   ; inline operand = 11
  $AE25  0A                         LOADL_quick   ; inline operand = 10
  $AE26  D1                         DEC
  $AE27  2A                         STORE_quick   ; inline operand = 10
  $AE28  0A                         LOADL_quick   ; inline operand = 10
  $AE29  D7 15 AE                   JUMPT_abs              $AE15
  $AE2C  09                         LOADL_quick   ; inline operand = 9
  $AE2D  CF                         RETURN

; ============================================================
; sub $AE2E   (frame_off=-6, body @ $AE33)
; ============================================================
  $AE33  0C                         LOADL_quick   ; inline operand = 12
  $AE34  8F 11                      BYTE_ADD_imm1          +17
  $AE36  D3                         BYTE_DEREF
  $AE37  8B 3F                      BYTE_LOADR_imm1        +63
  $AE39  DA                         AND
  $AE3A  53                         LOADR_qimm   ; inline operand = 3
  $AE3B  C0                         CMPEQ
  $AE3C  D7 41 AE                   JUMPT_abs              $AE41
  $AE3F  40                         LOADL_qimm   ; inline operand = 0
  $AE40  CF                         RETURN
 >$AE41  8A 3A 73                   LOADL_imm2             $733A (prefecture_array)
  $AE44  2B                         STORE_quick   ; inline operand = 11
  $AE45  40                         LOADL_qimm   ; inline operand = 0
  $AE46  29                         STORE_quick   ; inline operand = 9
  $AE47  89 31                      BYTE_LOADL_imm1        +49
  $AE49  2A                         STORE_quick   ; inline operand = 10
 >$AE4A  0B                         LOADL_quick   ; inline operand = 11
  $AE4B  8F 16                      BYTE_ADD_imm1          +22
  $AE4D  B0                         DEREF
  $AE4E  D8 79 AE                   JUMPF_abs              $AE79
  $AE51  0B                         LOADL_quick   ; inline operand = 11
  $AE52  8F 16                      BYTE_ADD_imm1          +22
  $AE54  B0                         DEREF
  $AE55  D8 79 AE                   JUMPF_abs              $AE79
  $AE58  0B                         LOADL_quick   ; inline operand = 11
  $AE59  8F 12                      BYTE_ADD_imm1          +18
  $AE5B  D3                         BYTE_DEREF
  $AE5C  8B 28                      BYTE_LOADR_imm1        +40
  $AE5E  C9                         UCMPGE
  $AE5F  D8 79 AE                   JUMPF_abs              $AE79
  $AE62  0C                         LOADL_quick   ; inline operand = 12
  $AE63  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $AE66  BC                         SUB
  $AE67  8B 12                      BYTE_LOADR_imm1        +18
  $AE69  B8                         UDIV
  $AE6A  B3                         PUSHL
  $AE6B  0B                         LOADL_quick   ; inline operand = 11
  $AE6C  8F 16                      BYTE_ADD_imm1          +22
  $AE6E  B0                         DEREF
  $AE6F  73                         ADD_qimm   ; inline operand = 3
  $AE70  D3                         BYTE_DEREF
  $AE71  B4                         POPR
  $AE72  C0                         CMPEQ
  $AE73  D8 79 AE                   JUMPF_abs              $AE79
  $AE76  09                         LOADL_quick   ; inline operand = 9
  $AE77  D0                         INC
  $AE78  29                         STORE_quick   ; inline operand = 9
 >$AE79  0B                         LOADL_quick   ; inline operand = 11
  $AE7A  8F 18                      BYTE_ADD_imm1          +24
  $AE7C  2B                         STORE_quick   ; inline operand = 11
  $AE7D  0A                         LOADL_quick   ; inline operand = 10
  $AE7E  D1                         DEC
  $AE7F  2A                         STORE_quick   ; inline operand = 10
  $AE80  0A                         LOADL_quick   ; inline operand = 10
  $AE81  D7 4A AE                   JUMPT_abs              $AE4A
  $AE84  09                         LOADL_quick   ; inline operand = 9
  $AE85  CF                         RETURN

; ============================================================
; sub $AE86   (frame_off=+0, body @ $AE8B)
; ============================================================
  $AE8B  3C                         PUSH_quick   ; inline operand = 12
  $AE8C  8E 03 A0                   PUSH_imm2              $A003 (cmd_dispatch)
  $AE8F  8E F0 00                   PUSH_imm2              $00F0
  $AE92  62                         PUSH_qimm   ; inline operand = 2
  $AE93  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $AE97  55                         LOADR_qimm   ; inline operand = 5
  $AE98  B5                         MULT
  $AE99  B3                         PUSHL
  $AE9A  3C                         PUSH_quick   ; inline operand = 12
  $AE9B  E9 14 D0 02                CALL_abs_imm1          $D014 (list_count) {bytecode}, $02
  $AE9F  1D                         LOADR_quick   ; inline operand = 13
  $AEA0  BB                         ADD
  $AEA1  B4                         POPR
  $AEA2  C7                         UCMPLE
  $AEA3  CF                         RETURN

; ============================================================
; sub $AEA4   (frame_off=+0, body @ $AEA9)
; ============================================================
  $AEA9  0C                         LOADL_quick   ; inline operand = 12
  $AEAA  1D                         LOADR_quick   ; inline operand = 13
  $AEAB  C0                         CMPEQ
  $AEAC  D8 B1 AE                   JUMPF_abs              $AEB1
  $AEAF  40                         LOADL_qimm   ; inline operand = 0
  $AEB0  CF                         RETURN
 >$AEB1  0D                         LOADL_quick   ; inline operand = 13
  $AEB2  8F 16                      BYTE_ADD_imm1          +22
  $AEB4  B0                         DEREF
  $AEB5  D7 BA AE                   JUMPT_abs              $AEBA
  $AEB8  41                         LOADL_qimm   ; inline operand = 1
  $AEB9  CF                         RETURN
 >$AEBA  3D                         PUSH_quick   ; inline operand = 13
  $AEBB  3C                         PUSH_quick   ; inline operand = 12
  $AEBC  E9 53 D0 04                CALL_abs_imm1          $D053 (officers_same_sub3) {bytecode}, $04
  $AEC0  D8 C5 AE                   JUMPF_abs              $AEC5
  $AEC3  41                         LOADL_qimm   ; inline operand = 1
  $AEC4  CF                         RETURN
 >$AEC5  40                         LOADL_qimm   ; inline operand = 0
  $AEC6  CF                         RETURN

; ============================================================
; sub $AEC7   (frame_off=+0, body @ $AECC)
; ============================================================
  $AECC  3C                         PUSH_quick   ; inline operand = 12
  $AECD  E9 2A 93 02                CALL_abs_imm1          $932A {native}, $02
  $AED1  D8 E8 AE                   JUMPF_abs              $AEE8
  $AED4  60                         PUSH_qimm   ; inline operand = 0
  $AED5  E9 5B 8B 02                CALL_abs_imm1          $8B5B {native}, $02
  $AED9  8D 14                      BYTE_PUSH_imm1         +20
  $AEDB  8E 45 A2                   PUSH_imm2              $A245
  $AEDE  8E E2 00                   PUSH_imm2              $00E2
  $AEE1  62                         PUSH_qimm   ; inline operand = 2
  $AEE2  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $AEE6  40                         LOADL_qimm   ; inline operand = 0
  $AEE7  CF                         RETURN
 >$AEE8  41                         LOADL_qimm   ; inline operand = 1
  $AEE9  CF                         RETURN

; ============================================================
; sub $AEEA   (frame_off=+0, body @ $AEEF)
; ============================================================
  $AEEF  0C                         LOADL_quick   ; inline operand = 12
  $AEF0  1D                         LOADR_quick   ; inline operand = 13
  $AEF1  C0                         CMPEQ
  $AEF2  D8 F7 AE                   JUMPF_abs              $AEF7
  $AEF5  40                         LOADL_qimm   ; inline operand = 0
  $AEF6  CF                         RETURN
 >$AEF7  0D                         LOADL_quick   ; inline operand = 13
  $AEF8  8F 16                      BYTE_ADD_imm1          +22
  $AEFA  B0                         DEREF
  $AEFB  D7 00 AF                   JUMPT_abs              $AF00
  $AEFE  40                         LOADL_qimm   ; inline operand = 0
  $AEFF  CF                         RETURN
 >$AF00  3D                         PUSH_quick   ; inline operand = 13
  $AF01  3C                         PUSH_quick   ; inline operand = 12
  $AF02  E9 53 D0 04                CALL_abs_imm1          $D053 (officers_same_sub3) {bytecode}, $04
  $AF06  D8 0B AF                   JUMPF_abs              $AF0B
  $AF09  41                         LOADL_qimm   ; inline operand = 1
  $AF0A  CF                         RETURN
 >$AF0B  40                         LOADL_qimm   ; inline operand = 0
  $AF0C  CF                         RETURN

; ============================================================
; sub $AF0D   (frame_off=-2, body @ $AF12)
; ============================================================
  $AF12  3E                         PUSH_quick   ; inline operand = 14
  $AF13  40                         LOADL_qimm   ; inline operand = 0
  $AF14  B1                         POPSTORE
  $AF15  3F                         PUSH_quick   ; inline operand = 15
  $AF16  40                         LOADL_qimm   ; inline operand = 0
  $AF17  B1                         POPSTORE
  $AF18  0C                         LOADL_quick   ; inline operand = 12
  $AF19  76                         ADD_qimm   ; inline operand = 6
  $AF1A  B0                         DEREF
  $AF1B  D8 52 AF                   JUMPF_abs              $AF52
  $AF1E  AC F5 CE                   CALL_abs               $CEF5 (msgbox_de54) {bytecode}
  $AF21  0D                         LOADL_quick   ; inline operand = 13
  $AF22  76                         ADD_qimm   ; inline operand = 6
  $AF23  B0                         DEREF
  $AF24  B3                         PUSHL
  $AF25  8A 0F 27                   LOADL_imm2             $270F
  $AF28  B4                         POPR
  $AF29  BC                         SUB
  $AF2A  B3                         PUSHL
  $AF2B  0C                         LOADL_quick   ; inline operand = 12
  $AF2C  76                         ADD_qimm   ; inline operand = 6
  $AF2D  B0                         DEREF
  $AF2E  B3                         PUSHL
  $AF2F  E9 A5 F2 04                CALL_abs_imm1          $F2A5 (min16) {native}, $04
  $AF33  2B                         STORE_quick   ; inline operand = 11
  $AF34  3E                         PUSH_quick   ; inline operand = 14
  $AF35  3B                         PUSH_quick   ; inline operand = 11
  $AF36  60                         PUSH_qimm   ; inline operand = 0
  $AF37  8E 25 BE                   PUSH_imm2              $BE25 (msg_gold)
  $AF3A  E9 F4 CD 06                CALL_abs_imm1          $CDF4 (prompt_number) {bytecode}, $06
  $AF3E  B1                         POPSTORE
  $AF3F  8B FF                      BYTE_LOADR_imm1        -1
  $AF41  C0                         CMPEQ
  $AF42  D8 52 AF                   JUMPF_abs              $AF52
  $AF45  8E 09 A5                   PUSH_imm2              $A509
  $AF48  8E E2 00                   PUSH_imm2              $00E2
  $AF4B  62                         PUSH_qimm   ; inline operand = 2
  $AF4C  E9 18 C1 06                CALL_abs_imm1          $C118 (call_in_bank) {native}, $06
  $AF50  40                         LOADL_qimm   ; inline operand = 0
  $AF51  CF                         RETURN
 >$AF52  0C                         LOADL_quick   ; inline operand = 12
  $AF53  78                         ADD_qimm   ; inline operand = 8
  $AF54  B0                         DEREF
  $AF55  D8 8C AF                   JUMPF_abs              $AF8C
  $AF58  AC F5 CE                   CALL_abs               $CEF5 (msgbox_de54) {bytecode}
  $AF5B  0D                         LOADL_quick   ; inline operand = 13
  $AF5C  78                         ADD_qimm   ; inline operand = 8
  $AF5D  B0                         DEREF
  $AF5E  B3                         PUSHL
  $AF5F  8A 0F 27                   LOADL_imm2             $270F
  $AF62  B4                         POPR
  $AF63  BC                         SUB
  $AF64  B3                         PUSHL
  $AF65  0C                         LOADL_quick   ; inline operand = 12
  $AF66  78                         ADD_qimm   ; inline operand = 8
  $AF67  B0                         DEREF
  $AF68  B3                         PUSHL
  $AF69  E9 A5 F2 04                CALL_abs_imm1          $F2A5 (min16) {native}, $04
  $AF6D  2B                         STORE_quick   ; inline operand = 11
  $AF6E  3F                         PUSH_quick   ; inline operand = 15
  $AF6F  3B                         PUSH_quick   ; inline operand = 11
  $AF70  60                         PUSH_qimm   ; inline operand = 0
  $AF71  8E 2A BE                   PUSH_imm2              $BE2A (msg_food)
  $AF74  E9 F4 CD 06                CALL_abs_imm1          $CDF4 (prompt_number) {bytecode}, $06
  $AF78  B1                         POPSTORE
  $AF79  8B FF                      BYTE_LOADR_imm1        -1
  $AF7B  C0                         CMPEQ
  $AF7C  D8 8C AF                   JUMPF_abs              $AF8C
  $AF7F  8E 09 A5                   PUSH_imm2              $A509
  $AF82  8E E2 00                   PUSH_imm2              $00E2
  $AF85  62                         PUSH_qimm   ; inline operand = 2
  $AF86  E9 18 C1 06                CALL_abs_imm1          $C118 (call_in_bank) {native}, $06
  $AF8A  40                         LOADL_qimm   ; inline operand = 0
  $AF8B  CF                         RETURN
 >$AF8C  41                         LOADL_qimm   ; inline operand = 1
  $AF8D  CF                         RETURN

; ============================================================
; sub $AF8E   (frame_off=-94, body @ $AF93)
; ============================================================
  $AF93  8A 2F BE                   LOADL_imm2             $BE2F (msg_move_who)
  $AF96  85 A2                      STORE_near             $A2
  $AF98  3C                         PUSH_quick   ; inline operand = 12
  $AF99  E9 66 D0 02                CALL_abs_imm1          $D066 (sub_is_type3) {bytecode}, $02
  $AF9D  D8 E4 AF                   JUMPF_abs              $AFE4
  $AFA0  3C                         PUSH_quick   ; inline operand = 12
  $AFA1  E9 07 AE 02                CALL_abs_imm1          $AE07 (count_own_prefectures) {bytecode}, $02
  $AFA5  51                         LOADR_qimm   ; inline operand = 1
  $AFA6  C0                         CMPEQ
  $AFA7  D8 C0 AF                   JUMPF_abs              $AFC0
  $AFAA  0C                         LOADL_quick   ; inline operand = 12
  $AFAB  2B                         STORE_quick   ; inline operand = 11
 >$AFAC  0B                         LOADL_quick   ; inline operand = 11
  $AFAD  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $AFB0  BC                         SUB
  $AFB1  8B 18                      BYTE_LOADR_imm1        +24
  $AFB3  B8                         UDIV
  $AFB4  D0                         INC
  $AFB5  B3                         PUSHL
  $AFB6  8E 3D BE                   PUSH_imm2              $BE3D
  $AFB9  E9 87 C6 04                CALL_abs_imm1          $C687 (draw_format) {bytecode}, $04
  $AFBD  D6 E6 AF                   JUMP_abs               $AFE6
 >$AFC0  61                         PUSH_qimm   ; inline operand = 1
  $AFC1  8E 53 D0                   PUSH_imm2              $D053 (officers_same_sub3)
  $AFC4  3C                         PUSH_quick   ; inline operand = 12
  $AFC5  63                         PUSH_qimm   ; inline operand = 3
  $AFC6  8E EE A8                   PUSH_imm2              $A8EE
  $AFC9  8E F0 00                   PUSH_imm2              $00F0
  $AFCC  62                         PUSH_qimm   ; inline operand = 2
  $AFCD  E9 18 C1 0E                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0E
  $AFD1  2B                         STORE_quick   ; inline operand = 11
  $AFD2  D7 AC AF                   JUMPT_abs              $AFAC
  $AFD5  8E 09 A5                   PUSH_imm2              $A509
  $AFD8  8E E2 00                   PUSH_imm2              $00E2
  $AFDB  62                         PUSH_qimm   ; inline operand = 2
  $AFDC  E9 18 C1 06                CALL_abs_imm1          $C118 (call_in_bank) {native}, $06
  $AFE0  8A FF 00                   LOADL_imm2             $00FF
  $AFE3  CF                         RETURN
 >$AFE4  0C                         LOADL_quick   ; inline operand = 12
  $AFE5  2B                         STORE_quick   ; inline operand = 11
 >$AFE6  3B                         PUSH_quick   ; inline operand = 11
  $AFE7  E9 C7 AE 02                CALL_abs_imm1          $AEC7 (check_not_captured) {bytecode}, $02
  $AFEB  D7 F2 AF                   JUMPT_abs              $AFF2
  $AFEE  8A FF 00                   LOADL_imm2             $00FF
  $AFF1  CF                         RETURN
 >$AFF2  60                         PUSH_qimm   ; inline operand = 0
  $AFF3  8E C8 D0                   PUSH_imm2              $D0C8 (record_list_has)
  $AFF6  3B                         PUSH_quick   ; inline operand = 11
  $AFF7  64                         PUSH_qimm   ; inline operand = 4
  $AFF8  8E EE A8                   PUSH_imm2              $A8EE
  $AFFB  8E F0 00                   PUSH_imm2              $00F0
  $AFFE  62                         PUSH_qimm   ; inline operand = 2
  $AFFF  E9 18 C1 0E                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0E
  $B003  2A                         STORE_quick   ; inline operand = 10
  $B004  D8 10 B0                   JUMPF_abs              $B010
  $B007  3A                         PUSH_quick   ; inline operand = 10
  $B008  3B                         PUSH_quick   ; inline operand = 11
  $B009  E9 A4 AE 04                CALL_abs_imm1          $AEA4 (can_move_hero_to) {bytecode}, $04
  $B00D  D7 1F B0                   JUMPT_abs              $B01F
 >$B010  8E 09 A5                   PUSH_imm2              $A509
  $B013  8E E2 00                   PUSH_imm2              $00E2
  $B016  62                         PUSH_qimm   ; inline operand = 2
  $B017  E9 18 C1 06                CALL_abs_imm1          $C118 (call_in_bank) {native}, $06
  $B01B  8A FF 00                   LOADL_imm2             $00FF
  $B01E  CF                         RETURN
 >$B01F  3A                         PUSH_quick   ; inline operand = 10
  $B020  E9 C7 AE 02                CALL_abs_imm1          $AEC7 (check_not_captured) {bytecode}, $02
  $B024  D7 2B B0                   JUMPT_abs              $B02B
  $B027  8A FF 00                   LOADL_imm2             $00FF
  $B02A  CF                         RETURN
 >$B02B  61                         PUSH_qimm   ; inline operand = 1
  $B02C  3A                         PUSH_quick   ; inline operand = 10
  $B02D  E9 86 AE 04                CALL_abs_imm1          $AE86 (prefecture_has_slots) {bytecode}, $04
  $B031  D7 48 B0                   JUMPT_abs              $B048
  $B034  AC F5 CE                   CALL_abs               $CEF5 (msgbox_de54) {bytecode}
  $B037  8D 15                      BYTE_PUSH_imm1         +21
  $B039  8E 45 A2                   PUSH_imm2              $A245
  $B03C  8E E2 00                   PUSH_imm2              $00E2
  $B03F  62                         PUSH_qimm   ; inline operand = 2
  $B040  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $B044  8A FF 00                   LOADL_imm2             $00FF
  $B047  CF                         RETURN
 >$B048  DE B4 FF                   LEAL_far               $FFB4
  $B04B  29                         STORE_quick   ; inline operand = 9
  $B04C  3A                         PUSH_quick   ; inline operand = 10
  $B04D  E9 14 D0 02                CALL_abs_imm1          $D014 (list_count) {bytecode}, $02
  $B051  B3                         PUSHL
  $B052  3A                         PUSH_quick   ; inline operand = 10
  $B053  8E 03 A0                   PUSH_imm2              $A003 (cmd_dispatch)
  $B056  8E F0 00                   PUSH_imm2              $00F0
  $B059  62                         PUSH_qimm   ; inline operand = 2
  $B05A  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $B05E  55                         LOADR_qimm   ; inline operand = 5
  $B05F  B5                         MULT
  $B060  B4                         POPR
  $B061  BC                         SUB
  $B062  B3                         PUSHL
  $B063  67                         PUSH_qimm   ; inline operand = 7
  $B064  39                         PUSH_quick   ; inline operand = 9
  $B065  3B                         PUSH_quick   ; inline operand = 11
  $B066  87 A2                      PUSH_near              $A2
  $B068  E9 5C 8E 0A                CALL_abs_imm1          $8E5C {native}, $0A
  $B06C  85 B2                      STORE_near             $B2
  $B06E  D7 80 B0                   JUMPT_abs              $B080
  $B071  8E 09 A5                   PUSH_imm2              $A509
  $B074  8E E2 00                   PUSH_imm2              $00E2
  $B077  62                         PUSH_qimm   ; inline operand = 2
  $B078  E9 18 C1 06                CALL_abs_imm1          $C118 (call_in_bank) {native}, $06
  $B07C  8A FF 00                   LOADL_imm2             $00FF
  $B07F  CF                         RETURN
 >$B080  87 B2                      PUSH_near              $B2
  $B082  3A                         PUSH_quick   ; inline operand = 10
  $B083  E9 86 AE 04                CALL_abs_imm1          $AE86 (prefecture_has_slots) {bytecode}, $04
  $B087  D7 95 B0                   JUMPT_abs              $B095
  $B08A  8E 48 BE                   PUSH_imm2              $BE48 (msg_there_are_too_many_heroesin)
  $B08D  E9 8B CF 02                CALL_abs_imm1          $CF8B (draw_label_de6c) {bytecode}, $02
  $B091  8A FF 00                   LOADL_imm2             $00FF
  $B094  CF                         RETURN
 >$B095  DE AE FF                   LEAL_far               $FFAE
  $B098  B3                         PUSHL
  $B099  DE B0 FF                   LEAL_far               $FFB0
  $B09C  B3                         PUSHL
  $B09D  3A                         PUSH_quick   ; inline operand = 10
  $B09E  3B                         PUSH_quick   ; inline operand = 11
  $B09F  E9 0D AF 08                CALL_abs_imm1          $AF0D (prompt_gold_food_amounts) {bytecode}, $08
  $B0A3  D7 AA B0                   JUMPT_abs              $B0AA
  $B0A6  8A FF 00                   LOADL_imm2             $00FF
  $B0A9  CF                         RETURN
 >$B0AA  3A                         PUSH_quick   ; inline operand = 10
  $B0AB  E9 35 D0 02                CALL_abs_imm1          $D035 (list_sum_field16) {bytecode}, $02
  $B0AF  85 A8                      STORE_near             $A8
  $B0B1  40                         LOADL_qimm   ; inline operand = 0
  $B0B2  85 AA                      STORE_near             $AA
  $B0B4  0B                         LOADL_quick   ; inline operand = 11
  $B0B5  8F 16                      BYTE_ADD_imm1          +22
  $B0B7  B0                         DEREF
  $B0B8  D8 C5 B0                   JUMPF_abs              $B0C5
  $B0BB  0B                         LOADL_quick   ; inline operand = 11
  $B0BC  8F 12                      BYTE_ADD_imm1          +18
  $B0BE  D3                         BYTE_DEREF
  $B0BF  8B 28                      BYTE_LOADR_imm1        +40
  $B0C1  C9                         UCMPGE
  $B0C2  D7 C9 B0                   JUMPT_abs              $B0C9
 >$B0C5  40                         LOADL_qimm   ; inline operand = 0
  $B0C6  D6 CA B0                   JUMP_abs               $B0CA
 >$B0C9  41                         LOADL_qimm   ; inline operand = 1
 >$B0CA  85 A4                      STORE_near             $A4
  $B0CC  D6 08 B1                   JUMP_abs               $B108
 >$B0CF  09                         LOADL_quick   ; inline operand = 9
  $B0D0  B0                         DEREF
  $B0D1  8F 10                      BYTE_ADD_imm1          +16
  $B0D3  D3                         BYTE_DEREF
  $B0D4  CD                         SWAP
  $B0D5  81 AA                      LOADL_near             $AA
  $B0D7  BB                         ADD
  $B0D8  85 AA                      STORE_near             $AA
  $B0DA  09                         LOADL_quick   ; inline operand = 9
  $B0DB  B0                         DEREF
  $B0DC  B3                         PUSHL
  $B0DD  3A                         PUSH_quick   ; inline operand = 10
  $B0DE  3B                         PUSH_quick   ; inline operand = 11
  $B0DF  E9 A6 D9 06                CALL_abs_imm1          $D9A6 (list_relink_u0_i0) {bytecode}, $06
  $B0E3  09                         LOADL_quick   ; inline operand = 9
  $B0E4  B0                         DEREF
  $B0E5  74                         ADD_qimm   ; inline operand = 4
  $B0E6  B3                         PUSHL
  $B0E7  0A                         LOADL_quick   ; inline operand = 10
  $B0E8  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $B0EB  BC                         SUB
  $B0EC  8B 18                      BYTE_LOADR_imm1        +24
  $B0EE  B8                         UDIV
  $B0EF  D4                         BYTE_POPSTORE
  $B0F0  67                         PUSH_qimm   ; inline operand = 7
  $B0F1  09                         LOADL_quick   ; inline operand = 9
  $B0F2  B0                         DEREF
  $B0F3  B3                         PUSHL
  $B0F4  E9 51 8C 04                CALL_abs_imm1          $8C51 {native}, $04
  $B0F8  67                         PUSH_qimm   ; inline operand = 7
  $B0F9  09                         LOADL_quick   ; inline operand = 9
  $B0FA  B0                         DEREF
  $B0FB  B3                         PUSHL
  $B0FC  E9 89 8C 04                CALL_abs_imm1          $8C89 {native}, $04
  $B100  09                         LOADL_quick   ; inline operand = 9
  $B101  72                         ADD_qimm   ; inline operand = 2
  $B102  29                         STORE_quick   ; inline operand = 9
  $B103  81 B2                      LOADL_near             $B2
  $B105  D1                         DEC
  $B106  85 B2                      STORE_near             $B2
 >$B108  81 B2                      LOADL_near             $B2
  $B10A  D7 CF B0                   JUMPT_abs              $B0CF
  $B10D  0A                         LOADL_quick   ; inline operand = 10
  $B10E  8F 13                      BYTE_ADD_imm1          +19
  $B110  B3                         PUSHL
  $B111  87 A8                      PUSH_near              $A8
  $B113  0A                         LOADL_quick   ; inline operand = 10
  $B114  8F 13                      BYTE_ADD_imm1          +19
  $B116  D3                         BYTE_DEREF
  $B117  B3                         PUSHL
  $B118  87 AA                      PUSH_near              $AA
  $B11A  0B                         LOADL_quick   ; inline operand = 11
  $B11B  8F 13                      BYTE_ADD_imm1          +19
  $B11D  D3                         BYTE_DEREF
  $B11E  B3                         PUSHL
  $B11F  E9 CC E1 08                CALL_abs_imm1          $E1CC (blend_pct_clamped100) {bytecode}, $08
  $B123  D4                         BYTE_POPSTORE
  $B124  0A                         LOADL_quick   ; inline operand = 10
  $B125  8F 14                      BYTE_ADD_imm1          +20
  $B127  B3                         PUSHL
  $B128  87 A8                      PUSH_near              $A8
  $B12A  0A                         LOADL_quick   ; inline operand = 10
  $B12B  8F 14                      BYTE_ADD_imm1          +20
  $B12D  D3                         BYTE_DEREF
  $B12E  B3                         PUSHL
  $B12F  87 AA                      PUSH_near              $AA
  $B131  0B                         LOADL_quick   ; inline operand = 11
  $B132  8F 14                      BYTE_ADD_imm1          +20
  $B134  D3                         BYTE_DEREF
  $B135  B3                         PUSHL
  $B136  E9 CC E1 08                CALL_abs_imm1          $E1CC (blend_pct_clamped100) {bytecode}, $08
  $B13A  D4                         BYTE_POPSTORE
  $B13B  3B                         PUSH_quick   ; inline operand = 11
  $B13C  8E 2F A2                   PUSH_imm2              $A22F
  $B13F  8E F0 00                   PUSH_imm2              $00F0
  $B142  62                         PUSH_qimm   ; inline operand = 2
  $B143  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $B147  3A                         PUSH_quick   ; inline operand = 10
  $B148  8E 2F A2                   PUSH_imm2              $A22F
  $B14B  8E F0 00                   PUSH_imm2              $00F0
  $B14E  62                         PUSH_qimm   ; inline operand = 2
  $B14F  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $B153  3B                         PUSH_quick   ; inline operand = 11
  $B154  E9 35 D0 02                CALL_abs_imm1          $D035 (list_sum_field16) {bytecode}, $02
  $B158  D7 67 B1                   JUMPT_abs              $B167
  $B15B  0B                         LOADL_quick   ; inline operand = 11
  $B15C  8F 13                      BYTE_ADD_imm1          +19
  $B15E  B3                         PUSHL
  $B15F  40                         LOADL_qimm   ; inline operand = 0
  $B160  D4                         BYTE_POPSTORE
  $B161  0B                         LOADL_quick   ; inline operand = 11
  $B162  8F 14                      BYTE_ADD_imm1          +20
  $B164  B3                         PUSHL
  $B165  40                         LOADL_qimm   ; inline operand = 0
  $B166  D4                         BYTE_POPSTORE
 >$B167  3A                         PUSH_quick   ; inline operand = 10
  $B168  E9 35 D0 02                CALL_abs_imm1          $D035 (list_sum_field16) {bytecode}, $02
  $B16C  D8 8D B1                   JUMPF_abs              $B18D
  $B16F  0A                         LOADL_quick   ; inline operand = 10
  $B170  8F 13                      BYTE_ADD_imm1          +19
  $B172  D3                         BYTE_DEREF
  $B173  5F                         LOADR_qimm   ; inline operand = 15
  $B174  C6                         UCMPLT
  $B175  D8 7E B1                   JUMPF_abs              $B17E
  $B178  0A                         LOADL_quick   ; inline operand = 10
  $B179  8F 13                      BYTE_ADD_imm1          +19
  $B17B  B3                         PUSHL
  $B17C  4F                         LOADL_qimm   ; inline operand = 15
  $B17D  D4                         BYTE_POPSTORE
 >$B17E  0A                         LOADL_quick   ; inline operand = 10
  $B17F  8F 14                      BYTE_ADD_imm1          +20
  $B181  D3                         BYTE_DEREF
  $B182  5F                         LOADR_qimm   ; inline operand = 15
  $B183  C6                         UCMPLT
  $B184  D8 8D B1                   JUMPF_abs              $B18D
  $B187  0A                         LOADL_quick   ; inline operand = 10
  $B188  8F 14                      BYTE_ADD_imm1          +20
  $B18A  B3                         PUSHL
  $B18B  4F                         LOADL_qimm   ; inline operand = 15
  $B18C  D4                         BYTE_POPSTORE
 >$B18D  87 B0                      PUSH_near              $B0
  $B18F  0B                         LOADL_quick   ; inline operand = 11
  $B190  76                         ADD_qimm   ; inline operand = 6
  $B191  B3                         PUSHL
  $B192  E9 75 E1 04                CALL_abs_imm1          $E175 (sub_word_saturating) {bytecode}, $04
  $B196  87 AE                      PUSH_near              $AE
  $B198  0B                         LOADL_quick   ; inline operand = 11
  $B199  78                         ADD_qimm   ; inline operand = 8
  $B19A  B3                         PUSHL
  $B19B  E9 75 E1 04                CALL_abs_imm1          $E175 (sub_word_saturating) {bytecode}, $04
  $B19F  8E 0F 27                   PUSH_imm2              $270F
  $B1A2  87 B0                      PUSH_near              $B0
  $B1A4  0A                         LOADL_quick   ; inline operand = 10
  $B1A5  76                         ADD_qimm   ; inline operand = 6
  $B1A6  B3                         PUSHL
  $B1A7  E9 63 E1 06                CALL_abs_imm1          $E163 (add_word_clamped) {bytecode}, $06
  $B1AB  8E 0F 27                   PUSH_imm2              $270F
  $B1AE  87 AE                      PUSH_near              $AE
  $B1B0  0A                         LOADL_quick   ; inline operand = 10
  $B1B1  78                         ADD_qimm   ; inline operand = 8
  $B1B2  B3                         PUSHL
  $B1B3  E9 63 E1 06                CALL_abs_imm1          $E163 (add_word_clamped) {bytecode}, $06
  $B1B7  0B                         LOADL_quick   ; inline operand = 11
  $B1B8  8F 16                      BYTE_ADD_imm1          +22
  $B1BA  B0                         DEREF
  $B1BB  D7 E5 B1                   JUMPT_abs              $B1E5
  $B1BE  81 A4                      LOADL_near             $A4
  $B1C0  D8 D6 B1                   JUMPF_abs              $B1D6
  $B1C3  6C                         PUSH_qimm   ; inline operand = 12
  $B1C4  0A                         LOADL_quick   ; inline operand = 10
  $B1C5  8F 16                      BYTE_ADD_imm1          +22
  $B1C7  B0                         DEREF
  $B1C8  73                         ADD_qimm   ; inline operand = 3
  $B1C9  D3                         BYTE_DEREF
  $B1CA  8B 12                      BYTE_LOADR_imm1        +18
  $B1CC  B5                         MULT
  $B1CD  8C 13 60                   LOADR_imm2             $6013 (char0_popularity)
  $B1D0  BB                         ADD
  $B1D1  B3                         PUSHL
  $B1D2  E9 75 E1 04                CALL_abs_imm1          $E175 (sub_word_saturating) {bytecode}, $04
 >$B1D6  0B                         LOADL_quick   ; inline operand = 11
  $B1D7  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $B1DA  BC                         SUB
  $B1DB  8B 18                      BYTE_LOADR_imm1        +24
  $B1DD  B8                         UDIV
  $B1DE  8C 90 72                   LOADR_imm2             $7290 (prefecture_flag)
  $B1E1  BB                         ADD
  $B1E2  B3                         PUSHL
  $B1E3  40                         LOADL_qimm   ; inline operand = 0
  $B1E4  D4                         BYTE_POPSTORE
 >$B1E5  AC 15 CF                   CALL_abs               $CF15 (msgbox_de5c) {bytecode}
  $B1E8  47                         LOADL_qimm   ; inline operand = 7
  $B1E9  CF                         RETURN

; ============================================================
; sub $B1EA   (frame_off=+0, body @ $B1EF)
; ============================================================
  $B1EF  0C                         LOADL_quick   ; inline operand = 12
  $B1F0  76                         ADD_qimm   ; inline operand = 6
  $B1F1  B0                         DEREF
  $B1F2  D7 1E B2                   JUMPT_abs              $B21E
  $B1F5  0C                         LOADL_quick   ; inline operand = 12
  $B1F6  78                         ADD_qimm   ; inline operand = 8
  $B1F7  B0                         DEREF
  $B1F8  D7 1E B2                   JUMPT_abs              $B21E
  $B1FB  0C                         LOADL_quick   ; inline operand = 12
  $B1FC  7A                         ADD_qimm   ; inline operand = 10
  $B1FD  B0                         DEREF
  $B1FE  D7 1E B2                   JUMPT_abs              $B21E
  $B201  0C                         LOADL_quick   ; inline operand = 12
  $B202  7C                         ADD_qimm   ; inline operand = 12
  $B203  B0                         DEREF
  $B204  D7 1E B2                   JUMPT_abs              $B21E
  $B207  60                         PUSH_qimm   ; inline operand = 0
  $B208  E9 5B 8B 02                CALL_abs_imm1          $8B5B {native}, $02
  $B20C  AC F5 CE                   CALL_abs               $CEF5 (msgbox_de54) {bytecode}
  $B20F  8D 16                      BYTE_PUSH_imm1         +22
  $B211  8E 45 A2                   PUSH_imm2              $A245
  $B214  8E E2 00                   PUSH_imm2              $00E2
  $B217  62                         PUSH_qimm   ; inline operand = 2
  $B218  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $B21C  40                         LOADL_qimm   ; inline operand = 0
  $B21D  CF                         RETURN
 >$B21E  41                         LOADL_qimm   ; inline operand = 1
  $B21F  CF                         RETURN

; ============================================================
; sub $B220   (frame_off=+0, body @ $B225)
; ============================================================
  $B225  0C                         LOADL_quick   ; inline operand = 12
  $B226  76                         ADD_qimm   ; inline operand = 6
  $B227  B0                         DEREF
  $B228  8C 0F 27                   LOADR_imm2             $270F
  $B22B  C0                         CMPEQ
  $B22C  D8 5F B2                   JUMPF_abs              $B25F
  $B22F  0C                         LOADL_quick   ; inline operand = 12
  $B230  78                         ADD_qimm   ; inline operand = 8
  $B231  B0                         DEREF
  $B232  8C 0F 27                   LOADR_imm2             $270F
  $B235  C0                         CMPEQ
  $B236  D8 5F B2                   JUMPF_abs              $B25F
  $B239  0C                         LOADL_quick   ; inline operand = 12
  $B23A  7A                         ADD_qimm   ; inline operand = 10
  $B23B  B0                         DEREF
  $B23C  8C E7 03                   LOADR_imm2             $03E7
  $B23F  C0                         CMPEQ
  $B240  D8 5F B2                   JUMPF_abs              $B25F
  $B243  0C                         LOADL_quick   ; inline operand = 12
  $B244  7C                         ADD_qimm   ; inline operand = 12
  $B245  B0                         DEREF
  $B246  8C E7 03                   LOADR_imm2             $03E7
  $B249  C0                         CMPEQ
  $B24A  D8 5F B2                   JUMPF_abs              $B25F
  $B24D  AC F5 CE                   CALL_abs               $CEF5 (msgbox_de54) {bytecode}
  $B250  8D 17                      BYTE_PUSH_imm1         +23
  $B252  8E 45 A2                   PUSH_imm2              $A245
  $B255  8E E2 00                   PUSH_imm2              $00E2
  $B258  62                         PUSH_qimm   ; inline operand = 2
  $B259  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $B25D  40                         LOADL_qimm   ; inline operand = 0
  $B25E  CF                         RETURN
 >$B25F  41                         LOADL_qimm   ; inline operand = 1
  $B260  CF                         RETURN

; ============================================================
; sub $B261   (frame_off=-10, body @ $B266)
; ============================================================
  $B266  40                         LOADL_qimm   ; inline operand = 0
  $B267  29                         STORE_quick   ; inline operand = 9
  $B268  40                         LOADL_qimm   ; inline operand = 0
  $B269  28                         STORE_quick   ; inline operand = 8
  $B26A  DE FC FF                   LEAL_far               $FFFC
  $B26D  B3                         PUSHL
  $B26E  DE FE FF                   LEAL_far               $FFFE
  $B271  B3                         PUSHL
  $B272  3D                         PUSH_quick   ; inline operand = 13
  $B273  3C                         PUSH_quick   ; inline operand = 12
  $B274  E9 0D AF 08                CALL_abs_imm1          $AF0D (prompt_gold_food_amounts) {bytecode}, $08
  $B278  D7 7F B2                   JUMPT_abs              $B27F
  $B27B  8A FF 00                   LOADL_imm2             $00FF
  $B27E  CF                         RETURN
 >$B27F  0C                         LOADL_quick   ; inline operand = 12
  $B280  7A                         ADD_qimm   ; inline operand = 10
  $B281  B0                         DEREF
  $B282  D8 BA B2                   JUMPF_abs              $B2BA
  $B285  AC F5 CE                   CALL_abs               $CEF5 (msgbox_de54) {bytecode}
  $B288  0D                         LOADL_quick   ; inline operand = 13
  $B289  7A                         ADD_qimm   ; inline operand = 10
  $B28A  B0                         DEREF
  $B28B  B3                         PUSHL
  $B28C  8A E7 03                   LOADL_imm2             $03E7
  $B28F  B4                         POPR
  $B290  BC                         SUB
  $B291  B3                         PUSHL
  $B292  0C                         LOADL_quick   ; inline operand = 12
  $B293  7A                         ADD_qimm   ; inline operand = 10
  $B294  B0                         DEREF
  $B295  B3                         PUSHL
  $B296  E9 A5 F2 04                CALL_abs_imm1          $F2A5 (min16) {native}, $04
  $B29A  27                         STORE_quick   ; inline operand = 7
  $B29B  37                         PUSH_quick   ; inline operand = 7
  $B29C  60                         PUSH_qimm   ; inline operand = 0
  $B29D  8E 76 BE                   PUSH_imm2              $BE76 (msg_metal_be76)
  $B2A0  E9 F4 CD 06                CALL_abs_imm1          $CDF4 (prompt_number) {bytecode}, $06
  $B2A4  29                         STORE_quick   ; inline operand = 9
  $B2A5  8B FF                      BYTE_LOADR_imm1        -1
  $B2A7  C0                         CMPEQ
  $B2A8  D8 BA B2                   JUMPF_abs              $B2BA
  $B2AB  8E 09 A5                   PUSH_imm2              $A509
  $B2AE  8E E2 00                   PUSH_imm2              $00E2
  $B2B1  62                         PUSH_qimm   ; inline operand = 2
  $B2B2  E9 18 C1 06                CALL_abs_imm1          $C118 (call_in_bank) {native}, $06
  $B2B6  8A FF 00                   LOADL_imm2             $00FF
  $B2B9  CF                         RETURN
 >$B2BA  0C                         LOADL_quick   ; inline operand = 12
  $B2BB  7C                         ADD_qimm   ; inline operand = 12
  $B2BC  B0                         DEREF
  $B2BD  D8 F5 B2                   JUMPF_abs              $B2F5
  $B2C0  AC F5 CE                   CALL_abs               $CEF5 (msgbox_de54) {bytecode}
  $B2C3  0D                         LOADL_quick   ; inline operand = 13
  $B2C4  7C                         ADD_qimm   ; inline operand = 12
  $B2C5  B0                         DEREF
  $B2C6  B3                         PUSHL
  $B2C7  8A E7 03                   LOADL_imm2             $03E7
  $B2CA  B4                         POPR
  $B2CB  BC                         SUB
  $B2CC  B3                         PUSHL
  $B2CD  0C                         LOADL_quick   ; inline operand = 12
  $B2CE  7C                         ADD_qimm   ; inline operand = 12
  $B2CF  B0                         DEREF
  $B2D0  B3                         PUSHL
  $B2D1  E9 A5 F2 04                CALL_abs_imm1          $F2A5 (min16) {native}, $04
  $B2D5  27                         STORE_quick   ; inline operand = 7
  $B2D6  37                         PUSH_quick   ; inline operand = 7
  $B2D7  60                         PUSH_qimm   ; inline operand = 0
  $B2D8  8E 7C BE                   PUSH_imm2              $BE7C
  $B2DB  E9 F4 CD 06                CALL_abs_imm1          $CDF4 (prompt_number) {bytecode}, $06
  $B2DF  28                         STORE_quick   ; inline operand = 8
  $B2E0  8B FF                      BYTE_LOADR_imm1        -1
  $B2E2  C0                         CMPEQ
  $B2E3  D8 F5 B2                   JUMPF_abs              $B2F5
  $B2E6  8E 09 A5                   PUSH_imm2              $A509
  $B2E9  8E E2 00                   PUSH_imm2              $00E2
  $B2EC  62                         PUSH_qimm   ; inline operand = 2
  $B2ED  E9 18 C1 06                CALL_abs_imm1          $C118 (call_in_bank) {native}, $06
  $B2F1  8A FF 00                   LOADL_imm2             $00FF
  $B2F4  CF                         RETURN
 >$B2F5  AC F5 CE                   CALL_abs               $CEF5 (msgbox_de54) {bytecode}
  $B2F8  AC 89 CE                   CALL_abs               $CE89 (confirm_dialog_de3a) {bytecode}
  $B2FB  D7 0D B3                   JUMPT_abs              $B30D
  $B2FE  8E 09 A5                   PUSH_imm2              $A509
  $B301  8E E2 00                   PUSH_imm2              $00E2
  $B304  62                         PUSH_qimm   ; inline operand = 2
  $B305  E9 18 C1 06                CALL_abs_imm1          $C118 (call_in_bank) {native}, $06
  $B309  8A FF 00                   LOADL_imm2             $00FF
  $B30C  CF                         RETURN
 >$B30D  3B                         PUSH_quick   ; inline operand = 11
  $B30E  0C                         LOADL_quick   ; inline operand = 12
  $B30F  76                         ADD_qimm   ; inline operand = 6
  $B310  B3                         PUSHL
  $B311  E9 75 E1 04                CALL_abs_imm1          $E175 (sub_word_saturating) {bytecode}, $04
  $B315  3A                         PUSH_quick   ; inline operand = 10
  $B316  0C                         LOADL_quick   ; inline operand = 12
  $B317  78                         ADD_qimm   ; inline operand = 8
  $B318  B3                         PUSHL
  $B319  E9 75 E1 04                CALL_abs_imm1          $E175 (sub_word_saturating) {bytecode}, $04
  $B31D  39                         PUSH_quick   ; inline operand = 9
  $B31E  0C                         LOADL_quick   ; inline operand = 12
  $B31F  7A                         ADD_qimm   ; inline operand = 10
  $B320  B3                         PUSHL
  $B321  E9 75 E1 04                CALL_abs_imm1          $E175 (sub_word_saturating) {bytecode}, $04
  $B325  38                         PUSH_quick   ; inline operand = 8
  $B326  0C                         LOADL_quick   ; inline operand = 12
  $B327  7C                         ADD_qimm   ; inline operand = 12
  $B328  B3                         PUSHL
  $B329  E9 75 E1 04                CALL_abs_imm1          $E175 (sub_word_saturating) {bytecode}, $04
  $B32D  0E                         LOADL_quick   ; inline operand = 14
  $B32E  79                         ADD_qimm   ; inline operand = 9
  $B32F  D3                         BYTE_DEREF
  $B330  B3                         PUSHL
  $B331  66                         PUSH_qimm   ; inline operand = 6
  $B332  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $B336  B4                         POPR
  $B337  BB                         ADD
  $B338  8F 5F                      BYTE_ADD_imm1          +95
  $B33A  27                         STORE_quick   ; inline operand = 7
  $B33B  8E 0F 27                   PUSH_imm2              $270F
  $B33E  8E C8 00                   PUSH_imm2              $00C8
  $B341  37                         PUSH_quick   ; inline operand = 7
  $B342  3B                         PUSH_quick   ; inline operand = 11
  $B343  E9 3F E1 06                CALL_abs_imm1          $E13F (muldiv) {bytecode}, $06
  $B347  B3                         PUSHL
  $B348  0D                         LOADL_quick   ; inline operand = 13
  $B349  76                         ADD_qimm   ; inline operand = 6
  $B34A  B3                         PUSHL
  $B34B  E9 63 E1 06                CALL_abs_imm1          $E163 (add_word_clamped) {bytecode}, $06
  $B34F  8E 0F 27                   PUSH_imm2              $270F
  $B352  8E C8 00                   PUSH_imm2              $00C8
  $B355  37                         PUSH_quick   ; inline operand = 7
  $B356  3A                         PUSH_quick   ; inline operand = 10
  $B357  E9 3F E1 06                CALL_abs_imm1          $E13F (muldiv) {bytecode}, $06
  $B35B  B3                         PUSHL
  $B35C  0D                         LOADL_quick   ; inline operand = 13
  $B35D  78                         ADD_qimm   ; inline operand = 8
  $B35E  B3                         PUSHL
  $B35F  E9 63 E1 06                CALL_abs_imm1          $E163 (add_word_clamped) {bytecode}, $06
  $B363  8E E7 03                   PUSH_imm2              $03E7
  $B366  8E C8 00                   PUSH_imm2              $00C8
  $B369  37                         PUSH_quick   ; inline operand = 7
  $B36A  39                         PUSH_quick   ; inline operand = 9
  $B36B  E9 3F E1 06                CALL_abs_imm1          $E13F (muldiv) {bytecode}, $06
  $B36F  B3                         PUSHL
  $B370  0D                         LOADL_quick   ; inline operand = 13
  $B371  7A                         ADD_qimm   ; inline operand = 10
  $B372  B3                         PUSHL
  $B373  E9 63 E1 06                CALL_abs_imm1          $E163 (add_word_clamped) {bytecode}, $06
  $B377  8E E7 03                   PUSH_imm2              $03E7
  $B37A  8E C8 00                   PUSH_imm2              $00C8
  $B37D  37                         PUSH_quick   ; inline operand = 7
  $B37E  38                         PUSH_quick   ; inline operand = 8
  $B37F  E9 3F E1 06                CALL_abs_imm1          $E13F (muldiv) {bytecode}, $06
  $B383  B3                         PUSHL
  $B384  0D                         LOADL_quick   ; inline operand = 13
  $B385  7C                         ADD_qimm   ; inline operand = 12
  $B386  B3                         PUSHL
  $B387  E9 63 E1 06                CALL_abs_imm1          $E163 (add_word_clamped) {bytecode}, $06
  $B38B  48                         LOADL_qimm   ; inline operand = 8
  $B38C  CF                         RETURN

; ============================================================
; sub $B38D   (frame_off=-10, body @ $B392)
; ============================================================
  $B392  DE F6 FF                   LEAL_far               $FFF6
  $B395  B3                         PUSHL
  $B396  3C                         PUSH_quick   ; inline operand = 12
  $B397  8E 4F A0                   PUSH_imm2              $A04F
  $B39A  8E F0 00                   PUSH_imm2              $00F0
  $B39D  62                         PUSH_qimm   ; inline operand = 2
  $B39E  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
  $B3A2  DE F6 FF                   LEAL_far               $FFF6
 >$B3A5  2B                         STORE_quick   ; inline operand = 11
  $B3A6  0B                         LOADL_quick   ; inline operand = 11
  $B3A7  D3                         BYTE_DEREF
  $B3A8  8C FF 00                   LOADR_imm2             $00FF
  $B3AB  C1                         CMPNE
  $B3AC  D7 B1 B3                   JUMPT_abs              $B3B1
  $B3AF  40                         LOADL_qimm   ; inline operand = 0
  $B3B0  CF                         RETURN
 >$B3B1  0B                         LOADL_quick   ; inline operand = 11
  $B3B2  D3                         BYTE_DEREF
  $B3B3  8B 18                      BYTE_LOADR_imm1        +24
  $B3B5  B5                         MULT
  $B3B6  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $B3B9  BB                         ADD
  $B3BA  B3                         PUSHL
  $B3BB  3C                         PUSH_quick   ; inline operand = 12
  $B3BC  E9 53 D0 04                CALL_abs_imm1          $D053 (officers_same_sub3) {bytecode}, $04
  $B3C0  D7 D0 B3                   JUMPT_abs              $B3D0
  $B3C3  0B                         LOADL_quick   ; inline operand = 11
  $B3C4  D3                         BYTE_DEREF
  $B3C5  8B 18                      BYTE_LOADR_imm1        +24
  $B3C7  B5                         MULT
  $B3C8  8C 50 73                   LOADR_imm2             $7350 (prefecture_alt)
  $B3CB  BB                         ADD
  $B3CC  B0                         DEREF
  $B3CD  D7 D2 B3                   JUMPT_abs              $B3D2
 >$B3D0  41                         LOADL_qimm   ; inline operand = 1
  $B3D1  CF                         RETURN
 >$B3D2  0B                         LOADL_quick   ; inline operand = 11
  $B3D3  D0                         INC
  $B3D4  D6 A5 B3                   JUMP_abs               $B3A5

; ============================================================
; sub $B3D7   (frame_off=+0, body @ $B3DC)
; ============================================================
  $B3DC  3C                         PUSH_quick   ; inline operand = 12
  $B3DD  E9 C7 AE 02                CALL_abs_imm1          $AEC7 (check_not_captured) {bytecode}, $02
  $B3E1  D7 EB B3                   JUMPT_abs              $B3EB
  $B3E4  60                         PUSH_qimm   ; inline operand = 0
  $B3E5  E9 5B 8B 02                CALL_abs_imm1          $8B5B {native}, $02
  $B3E9  40                         LOADL_qimm   ; inline operand = 0
  $B3EA  CF                         RETURN
 >$B3EB  3C                         PUSH_quick   ; inline operand = 12
  $B3EC  E9 8D B3 02                CALL_abs_imm1          $B38D (neighbor_occupied) {bytecode}, $02
  $B3F0  D7 1E B4                   JUMPT_abs              $B41E
  $B3F3  0C                         LOADL_quick   ; inline operand = 12
  $B3F4  8F 16                      BYTE_ADD_imm1          +22
  $B3F6  B0                         DEREF
  $B3F7  73                         ADD_qimm   ; inline operand = 3
  $B3F8  D3                         BYTE_DEREF
  $B3F9  8B 12                      BYTE_LOADR_imm1        +18
  $B3FB  B5                         MULT
  $B3FC  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $B3FF  BB                         ADD
  $B400  B3                         PUSHL
  $B401  E9 A3 D2 02                CALL_abs_imm1          $D2A3 (count_officers_in_city) {bytecode}, $02
  $B405  51                         LOADR_qimm   ; inline operand = 1
  $B406  C7                         UCMPLE
  $B407  D8 1E B4                   JUMPF_abs              $B41E
  $B40A  60                         PUSH_qimm   ; inline operand = 0
  $B40B  E9 5B 8B 02                CALL_abs_imm1          $8B5B {native}, $02
  $B40F  8D 18                      BYTE_PUSH_imm1         +24
  $B411  8E 45 A2                   PUSH_imm2              $A245
  $B414  8E E2 00                   PUSH_imm2              $00E2
  $B417  62                         PUSH_qimm   ; inline operand = 2
  $B418  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $B41C  40                         LOADL_qimm   ; inline operand = 0
  $B41D  CF                         RETURN
 >$B41E  41                         LOADL_qimm   ; inline operand = 1
  $B41F  CF                         RETURN

; ============================================================
; sub $B420   (frame_off=-6, body @ $B425)
; ============================================================
  $B425  3C                         PUSH_quick   ; inline operand = 12
  $B426  E9 07 AE 02                CALL_abs_imm1          $AE07 (count_own_prefectures) {bytecode}, $02
  $B42A  51                         LOADR_qimm   ; inline operand = 1
  $B42B  C0                         CMPEQ
  $B42C  D8 40 B4                   JUMPF_abs              $B440
  $B42F  8D 18                      BYTE_PUSH_imm1         +24
  $B431  8E 45 A2                   PUSH_imm2              $A245
  $B434  8E E2 00                   PUSH_imm2              $00E2
  $B437  62                         PUSH_qimm   ; inline operand = 2
  $B438  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $B43C  8A FF 00                   LOADL_imm2             $00FF
  $B43F  CF                         RETURN
 >$B440  3C                         PUSH_quick   ; inline operand = 12
  $B441  E9 66 D0 02                CALL_abs_imm1          $D066 (sub_is_type3) {bytecode}, $02
  $B445  D8 80 B4                   JUMPF_abs              $B480
  $B448  61                         PUSH_qimm   ; inline operand = 1
  $B449  8E 53 D0                   PUSH_imm2              $D053 (officers_same_sub3)
  $B44C  3C                         PUSH_quick   ; inline operand = 12
  $B44D  63                         PUSH_qimm   ; inline operand = 3
  $B44E  8E EE A8                   PUSH_imm2              $A8EE
  $B451  8E F0 00                   PUSH_imm2              $00F0
  $B454  62                         PUSH_qimm   ; inline operand = 2
  $B455  E9 18 C1 0E                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0E
  $B459  2B                         STORE_quick   ; inline operand = 11
  $B45A  D7 6C B4                   JUMPT_abs              $B46C
  $B45D  8E 09 A5                   PUSH_imm2              $A509
  $B460  8E E2 00                   PUSH_imm2              $00E2
  $B463  62                         PUSH_qimm   ; inline operand = 2
  $B464  E9 18 C1 06                CALL_abs_imm1          $C118 (call_in_bank) {native}, $06
  $B468  8A FF 00                   LOADL_imm2             $00FF
  $B46B  CF                         RETURN
 >$B46C  0B                         LOADL_quick   ; inline operand = 11
  $B46D  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $B470  BC                         SUB
  $B471  8B 18                      BYTE_LOADR_imm1        +24
  $B473  B8                         UDIV
  $B474  D0                         INC
  $B475  B3                         PUSHL
  $B476  8E 80 BE                   PUSH_imm2              $BE80
  $B479  E9 87 C6 04                CALL_abs_imm1          $C687 (draw_format) {bytecode}, $04
  $B47D  D6 82 B4                   JUMP_abs               $B482
 >$B480  0C                         LOADL_quick   ; inline operand = 12
  $B481  2B                         STORE_quick   ; inline operand = 11
 >$B482  3B                         PUSH_quick   ; inline operand = 11
  $B483  E9 EA B1 02                CALL_abs_imm1          $B1EA (has_any_supply) {bytecode}, $02
  $B487  D7 8E B4                   JUMPT_abs              $B48E
  $B48A  8A FF 00                   LOADL_imm2             $00FF
  $B48D  CF                         RETURN
 >$B48E  3B                         PUSH_quick   ; inline operand = 11
  $B48F  E9 D7 B3 02                CALL_abs_imm1          $B3D7 (check_can_move_out) {bytecode}, $02
  $B493  D7 9A B4                   JUMPT_abs              $B49A
  $B496  8A FF 00                   LOADL_imm2             $00FF
  $B499  CF                         RETURN
 >$B49A  3B                         PUSH_quick   ; inline operand = 11
  $B49B  E9 C7 AE 02                CALL_abs_imm1          $AEC7 (check_not_captured) {bytecode}, $02
  $B49F  D7 A6 B4                   JUMPT_abs              $B4A6
  $B4A2  8A FF 00                   LOADL_imm2             $00FF
  $B4A5  CF                         RETURN
 >$B4A6  60                         PUSH_qimm   ; inline operand = 0
  $B4A7  8E CB A8                   PUSH_imm2              $A8CB
  $B4AA  3B                         PUSH_quick   ; inline operand = 11
  $B4AB  64                         PUSH_qimm   ; inline operand = 4
  $B4AC  8E EE A8                   PUSH_imm2              $A8EE
  $B4AF  8E F0 00                   PUSH_imm2              $00F0
  $B4B2  62                         PUSH_qimm   ; inline operand = 2
  $B4B3  E9 18 C1 0E                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0E
  $B4B7  2A                         STORE_quick   ; inline operand = 10
  $B4B8  D7 CA B4                   JUMPT_abs              $B4CA
  $B4BB  8E 09 A5                   PUSH_imm2              $A509
  $B4BE  8E E2 00                   PUSH_imm2              $00E2
  $B4C1  62                         PUSH_qimm   ; inline operand = 2
  $B4C2  E9 18 C1 06                CALL_abs_imm1          $C118 (call_in_bank) {native}, $06
  $B4C6  8A FF 00                   LOADL_imm2             $00FF
  $B4C9  CF                         RETURN
 >$B4CA  3A                         PUSH_quick   ; inline operand = 10
  $B4CB  E9 20 B2 02                CALL_abs_imm1          $B220 (supplies_maxed) {bytecode}, $02
  $B4CF  D7 D6 B4                   JUMPT_abs              $B4D6
  $B4D2  8A FF 00                   LOADL_imm2             $00FF
  $B4D5  CF                         RETURN
 >$B4D6  3A                         PUSH_quick   ; inline operand = 10
  $B4D7  E9 C7 AE 02                CALL_abs_imm1          $AEC7 (check_not_captured) {bytecode}, $02
  $B4DB  D7 E2 B4                   JUMPT_abs              $B4E2
  $B4DE  8A FF 00                   LOADL_imm2             $00FF
  $B4E1  CF                         RETURN
 >$B4E2  61                         PUSH_qimm   ; inline operand = 1
  $B4E3  E9 5B 8B 02                CALL_abs_imm1          $8B5B {native}, $02
 >$B4E7  AC F5 CE                   CALL_abs               $CEF5 (msgbox_de54) {bytecode}
  $B4EA  8E C0 83                   PUSH_imm2              $83C0
  $B4ED  8E FC D2                   PUSH_imm2              $D2FC (deref_word)
  $B4F0  3B                         PUSH_quick   ; inline operand = 11
  $B4F1  8E 46 9F                   PUSH_imm2              $9F46
  $B4F4  E9 AA 8C 08                CALL_abs_imm1          $8CAA {native}, $08
  $B4F8  29                         STORE_quick   ; inline operand = 9
  $B4F9  D7 10 B5                   JUMPT_abs              $B510
  $B4FC  60                         PUSH_qimm   ; inline operand = 0
  $B4FD  E9 5B 8B 02                CALL_abs_imm1          $8B5B {native}, $02
  $B501  8E 09 A5                   PUSH_imm2              $A509
  $B504  8E E2 00                   PUSH_imm2              $00E2
  $B507  62                         PUSH_qimm   ; inline operand = 2
  $B508  E9 18 C1 06                CALL_abs_imm1          $C118 (call_in_bank) {native}, $06
  $B50C  8A FF 00                   LOADL_imm2             $00FF
  $B50F  CF                         RETURN
 >$B510  68                         PUSH_qimm   ; inline operand = 8
  $B511  39                         PUSH_quick   ; inline operand = 9
  $B512  8E A2 A1                   PUSH_imm2              $A1A2
  $B515  8E F0 00                   PUSH_imm2              $00F0
  $B518  62                         PUSH_qimm   ; inline operand = 2
  $B519  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
  $B51D  D8 E7 B4                   JUMPF_abs              $B4E7
  $B520  60                         PUSH_qimm   ; inline operand = 0
  $B521  E9 5B 8B 02                CALL_abs_imm1          $8B5B {native}, $02
  $B525  39                         PUSH_quick   ; inline operand = 9
  $B526  3A                         PUSH_quick   ; inline operand = 10
  $B527  3B                         PUSH_quick   ; inline operand = 11
  $B528  E9 61 B2 06                CALL_abs_imm1          $B261 (transfer_supplies) {bytecode}, $06
  $B52C  8C FF 00                   LOADR_imm2             $00FF
  $B52F  C1                         CMPNE
  $B530  D8 41 B5                   JUMPF_abs              $B541
  $B533  68                         PUSH_qimm   ; inline operand = 8
  $B534  39                         PUSH_quick   ; inline operand = 9
  $B535  E9 51 8C 04                CALL_abs_imm1          $8C51 {native}, $04
  $B539  68                         PUSH_qimm   ; inline operand = 8
  $B53A  39                         PUSH_quick   ; inline operand = 9
  $B53B  E9 89 8C 04                CALL_abs_imm1          $8C89 {native}, $04
  $B53F  48                         LOADL_qimm   ; inline operand = 8
  $B540  CF                         RETURN
 >$B541  8A FF 00                   LOADL_imm2             $00FF
  $B544  CF                         RETURN

; ============================================================
; sub $B545   (frame_off=-14, body @ $B54A)
; ============================================================
  $B54A  0C                         LOADL_quick   ; inline operand = 12
  $B54B  74                         ADD_qimm   ; inline operand = 4
  $B54C  D3                         BYTE_DEREF
  $B54D  8B 18                      BYTE_LOADR_imm1        +24
  $B54F  B5                         MULT
  $B550  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $B553  BB                         ADD
  $B554  29                         STORE_quick   ; inline operand = 9
  $B555  3C                         PUSH_quick   ; inline operand = 12
  $B556  39                         PUSH_quick   ; inline operand = 9
  $B557  E9 64 D9 04                CALL_abs_imm1          $D964 (try_unlink_0) {bytecode}, $04
  $B55B  0C                         LOADL_quick   ; inline operand = 12
  $B55C  74                         ADD_qimm   ; inline operand = 4
  $B55D  B3                         PUSHL
  $B55E  8A FF 00                   LOADL_imm2             $00FF
  $B561  D4                         BYTE_POPSTORE
  $B562  39                         PUSH_quick   ; inline operand = 9
  $B563  E9 14 D0 02                CALL_abs_imm1          $D014 (list_count) {bytecode}, $02
  $B567  26                         STORE_quick   ; inline operand = 6
  $B568  59                         LOADR_qimm   ; inline operand = 9
  $B569  C8                         UCMPGT
  $B56A  D8 6F B5                   JUMPF_abs              $B56F
  $B56D  49                         LOADL_qimm   ; inline operand = 9
  $B56E  26                         STORE_quick   ; inline operand = 6
 >$B56F  8A 64 7A                   LOADL_imm2             $7A64 (battle_ui_arg)
  $B572  2B                         STORE_quick   ; inline operand = 11
  $B573  39                         PUSH_quick   ; inline operand = 9
  $B574  E9 14 D0 02                CALL_abs_imm1          $D014 (list_count) {bytecode}, $02
  $B578  D8 89 B5                   JUMPF_abs              $B589
  $B57B  36                         PUSH_quick   ; inline operand = 6
  $B57C  69                         PUSH_qimm   ; inline operand = 9
  $B57D  3B                         PUSH_quick   ; inline operand = 11
  $B57E  39                         PUSH_quick   ; inline operand = 9
  $B57F  8E 9E BE                   PUSH_imm2              $BE9E (msg_take_who_with_you)
  $B582  E9 5C 8E 0A                CALL_abs_imm1          $8E5C {native}, $0A
  $B586  D6 8A B5                   JUMP_abs               $B58A
 >$B589  40                         LOADL_qimm   ; inline operand = 0
 >$B58A  A2 F7 FF                   BYTE_STORE_far         $FFF7
  $B58D  A0 F7 FF                   BYTE_LOADL_far         $FFF7
  $B590  A2 F6 FF                   BYTE_STORE_far         $FFF6
  $B593  AC F5 CE                   CALL_abs               $CEF5 (msgbox_de54) {bytecode}
  $B596  8E B5 BE                   PUSH_imm2              $BEB5
  $B599  E9 8B CF 02                CALL_abs_imm1          $CF8B (draw_label_de6c) {bytecode}, $02
  $B59D  AC 89 CE                   CALL_abs               $CE89 (confirm_dialog_de3a) {bytecode}
  $B5A0  D7 C4 B5                   JUMPT_abs              $B5C4
  $B5A3  8E 09 A5                   PUSH_imm2              $A509
  $B5A6  8E E2 00                   PUSH_imm2              $00E2
  $B5A9  62                         PUSH_qimm   ; inline operand = 2
  $B5AA  E9 18 C1 06                CALL_abs_imm1          $C118 (call_in_bank) {native}, $06
  $B5AE  3C                         PUSH_quick   ; inline operand = 12
  $B5AF  39                         PUSH_quick   ; inline operand = 9
  $B5B0  E9 95 DB 04                CALL_abs_imm1          $DB95 (list_prepend_i0) {bytecode}, $04
  $B5B4  0C                         LOADL_quick   ; inline operand = 12
  $B5B5  74                         ADD_qimm   ; inline operand = 4
  $B5B6  B3                         PUSHL
  $B5B7  09                         LOADL_quick   ; inline operand = 9
  $B5B8  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $B5BB  BC                         SUB
  $B5BC  8B 18                      BYTE_LOADR_imm1        +24
  $B5BE  B8                         UDIV
  $B5BF  D4                         BYTE_POPSTORE
  $B5C0  8A FF 00                   LOADL_imm2             $00FF
  $B5C3  CF                         RETURN
 >$B5C4  3C                         PUSH_quick   ; inline operand = 12
  $B5C5  E9 2E AE 02                CALL_abs_imm1          $AE2E (count_ruled_prefectures) {bytecode}, $02
  $B5C9  5C                         LOADR_qimm   ; inline operand = 12
  $B5CA  B5                         MULT
  $B5CB  B3                         PUSHL
  $B5CC  0C                         LOADL_quick   ; inline operand = 12
  $B5CD  7E                         ADD_qimm   ; inline operand = 14
  $B5CE  B3                         PUSHL
  $B5CF  E9 75 E1 04                CALL_abs_imm1          $E175 (sub_word_saturating) {bytecode}, $04
  $B5D3  62                         PUSH_qimm   ; inline operand = 2
  $B5D4  0C                         LOADL_quick   ; inline operand = 12
  $B5D5  7E                         ADD_qimm   ; inline operand = 14
  $B5D6  B4                         POPR
  $B5D7  B3                         PUSHL
  $B5D8  B0                         DEREF
  $B5D9  B8                         UDIV
  $B5DA  B1                         POPSTORE
  $B5DB  8A 64 7A                   LOADL_imm2             $7A64 (battle_ui_arg)
 >$B5DE  2B                         STORE_quick   ; inline operand = 11
  $B5DF  A0 F7 FF                   BYTE_LOADL_far         $FFF7
  $B5E2  D7 1F B6                   JUMPT_abs              $B61F
  $B5E5  8A 3A 73                   LOADL_imm2             $733A (prefecture_array)
  $B5E8  28                         STORE_quick   ; inline operand = 8
  $B5E9  40                         LOADL_qimm   ; inline operand = 0
  $B5EA  26                         STORE_quick   ; inline operand = 6
 >$B5EB  09                         LOADL_quick   ; inline operand = 9
  $B5EC  18                         LOADR_quick   ; inline operand = 8
  $B5ED  C1                         CMPNE
  $B5EE  D8 6C B6                   JUMPF_abs              $B66C
  $B5F1  38                         PUSH_quick   ; inline operand = 8
  $B5F2  39                         PUSH_quick   ; inline operand = 9
  $B5F3  E9 53 D0 04                CALL_abs_imm1          $D053 (officers_same_sub3) {bytecode}, $04
  $B5F7  D8 6C B6                   JUMPF_abs              $B66C
  $B5FA  8A 47 79                   LOADL_imm2             $7947 (officer_list_buf)
  $B5FD  2B                         STORE_quick   ; inline operand = 11
  $B5FE  08                         LOADL_quick   ; inline operand = 8
  $B5FF  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $B602  BC                         SUB
  $B603  8B 18                      BYTE_LOADR_imm1        +24
  $B605  B8                         UDIV
  $B606  8C 90 72                   LOADR_imm2             $7290 (prefecture_flag)
  $B609  BB                         ADD
  $B60A  B3                         PUSHL
  $B60B  40                         LOADL_qimm   ; inline operand = 0
  $B60C  D4                         BYTE_POPSTORE
  $B60D  8E FC D2                   PUSH_imm2              $D2FC (deref_word)
  $B610  3B                         PUSH_quick   ; inline operand = 11
  $B611  38                         PUSH_quick   ; inline operand = 8
  $B612  E9 5B D4 06                CALL_abs_imm1          $D45B (build_officer_list) {bytecode}, $06
  $B616  A2 F7 FF                   BYTE_STORE_far         $FFF7
  $B619  D8 6C B6                   JUMPF_abs              $B66C
  $B61C  D6 5A B6                   JUMP_abs               $B65A
 >$B61F  0B                         LOADL_quick   ; inline operand = 11
  $B620  B0                         DEREF
  $B621  74                         ADD_qimm   ; inline operand = 4
  $B622  B3                         PUSHL
  $B623  8A FF 00                   LOADL_imm2             $00FF
  $B626  D4                         BYTE_POPSTORE
  $B627  0B                         LOADL_quick   ; inline operand = 11
  $B628  B0                         DEREF
  $B629  B3                         PUSHL
  $B62A  39                         PUSH_quick   ; inline operand = 9
  $B62B  E9 64 D9 04                CALL_abs_imm1          $D964 (try_unlink_0) {bytecode}, $04
  $B62F  A0 F7 FF                   BYTE_LOADL_far         $FFF7
  $B632  D1                         DEC
  $B633  A2 F7 FF                   BYTE_STORE_far         $FFF7
  $B636  0B                         LOADL_quick   ; inline operand = 11
  $B637  72                         ADD_qimm   ; inline operand = 2
  $B638  D6 DE B5                   JUMP_abs               $B5DE
 >$B63B  0B                         LOADL_quick   ; inline operand = 11
  $B63C  B0                         DEREF
  $B63D  B3                         PUSHL
  $B63E  38                         PUSH_quick   ; inline operand = 8
  $B63F  8E 3E A4                   PUSH_imm2              $A43E
  $B642  8E E2 00                   PUSH_imm2              $00E2
  $B645  62                         PUSH_qimm   ; inline operand = 2
  $B646  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
  $B64A  0B                         LOADL_quick   ; inline operand = 11
  $B64B  B0                         DEREF
  $B64C  7D                         ADD_qimm   ; inline operand = 13
  $B64D  B3                         PUSHL
  $B64E  40                         LOADL_qimm   ; inline operand = 0
  $B64F  D4                         BYTE_POPSTORE
  $B650  0B                         LOADL_quick   ; inline operand = 11
  $B651  72                         ADD_qimm   ; inline operand = 2
  $B652  2B                         STORE_quick   ; inline operand = 11
  $B653  A0 F7 FF                   BYTE_LOADL_far         $FFF7
  $B656  D1                         DEC
  $B657  A2 F7 FF                   BYTE_STORE_far         $FFF7
 >$B65A  A0 F7 FF                   BYTE_LOADL_far         $FFF7
  $B65D  D7 3B B6                   JUMPT_abs              $B63B
  $B660  38                         PUSH_quick   ; inline operand = 8
  $B661  8E 2F A2                   PUSH_imm2              $A22F
  $B664  8E F0 00                   PUSH_imm2              $00F0
  $B667  62                         PUSH_qimm   ; inline operand = 2
  $B668  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
 >$B66C  08                         LOADL_quick   ; inline operand = 8
  $B66D  8F 18                      BYTE_ADD_imm1          +24
  $B66F  28                         STORE_quick   ; inline operand = 8
  $B670  06                         LOADL_quick   ; inline operand = 6
  $B671  D0                         INC
  $B672  26                         STORE_quick   ; inline operand = 6
  $B673  06                         LOADL_quick   ; inline operand = 6
  $B674  8B 31                      BYTE_LOADR_imm1        +49
  $B676  C6                         UCMPLT
  $B677  D7 EB B5                   JUMPT_abs              $B5EB
  $B67A  8A 47 79                   LOADL_imm2             $7947 (officer_list_buf)
  $B67D  2B                         STORE_quick   ; inline operand = 11
  $B67E  8E FC D2                   PUSH_imm2              $D2FC (deref_word)
  $B681  3B                         PUSH_quick   ; inline operand = 11
  $B682  39                         PUSH_quick   ; inline operand = 9
  $B683  E9 5B D4 06                CALL_abs_imm1          $D45B (build_officer_list) {bytecode}, $06
  $B687  A2 F7 FF                   BYTE_STORE_far         $FFF7
  $B68A  D8 C1 B6                   JUMPF_abs              $B6C1
  $B68D  D6 AF B6                   JUMP_abs               $B6AF
 >$B690  0B                         LOADL_quick   ; inline operand = 11
  $B691  B0                         DEREF
  $B692  B3                         PUSHL
  $B693  39                         PUSH_quick   ; inline operand = 9
  $B694  8E 3E A4                   PUSH_imm2              $A43E
  $B697  8E E2 00                   PUSH_imm2              $00E2
  $B69A  62                         PUSH_qimm   ; inline operand = 2
  $B69B  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
  $B69F  0B                         LOADL_quick   ; inline operand = 11
  $B6A0  B0                         DEREF
  $B6A1  7D                         ADD_qimm   ; inline operand = 13
  $B6A2  B3                         PUSHL
  $B6A3  40                         LOADL_qimm   ; inline operand = 0
  $B6A4  D4                         BYTE_POPSTORE
  $B6A5  0B                         LOADL_quick   ; inline operand = 11
  $B6A6  72                         ADD_qimm   ; inline operand = 2
  $B6A7  2B                         STORE_quick   ; inline operand = 11
  $B6A8  A0 F7 FF                   BYTE_LOADL_far         $FFF7
  $B6AB  D1                         DEC
  $B6AC  A2 F7 FF                   BYTE_STORE_far         $FFF7
 >$B6AF  A0 F7 FF                   BYTE_LOADL_far         $FFF7
  $B6B2  D7 90 B6                   JUMPT_abs              $B690
  $B6B5  39                         PUSH_quick   ; inline operand = 9
  $B6B6  8E 2F A2                   PUSH_imm2              $A22F
  $B6B9  8E F0 00                   PUSH_imm2              $00F0
  $B6BC  62                         PUSH_qimm   ; inline operand = 2
  $B6BD  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
 >$B6C1  8A 64 7A                   LOADL_imm2             $7A64 (battle_ui_arg)
  $B6C4  2B                         STORE_quick   ; inline operand = 11
  $B6C5  A0 F6 FF                   BYTE_LOADL_far         $FFF6
  $B6C8  A2 F7 FF                   BYTE_STORE_far         $FFF7
  $B6CB  D6 19 B7                   JUMP_abs               $B719
 >$B6CE  69                         PUSH_qimm   ; inline operand = 9
  $B6CF  0B                         LOADL_quick   ; inline operand = 11
  $B6D0  B0                         DEREF
  $B6D1  B3                         PUSHL
  $B6D2  E9 89 8C 04                CALL_abs_imm1          $8C89 {native}, $04
  $B6D6  0B                         LOADL_quick   ; inline operand = 11
  $B6D7  B0                         DEREF
  $B6D8  B3                         PUSHL
  $B6D9  3D                         PUSH_quick   ; inline operand = 13
  $B6DA  E9 E0 DB 04                CALL_abs_imm1          $DBE0 (list_prepend_i4) {bytecode}, $04
  $B6DE  0B                         LOADL_quick   ; inline operand = 11
  $B6DF  B0                         DEREF
  $B6E0  74                         ADD_qimm   ; inline operand = 4
  $B6E1  B3                         PUSHL
  $B6E2  0D                         LOADL_quick   ; inline operand = 13
  $B6E3  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $B6E6  BC                         SUB
  $B6E7  8B 18                      BYTE_LOADR_imm1        +24
  $B6E9  B8                         UDIV
  $B6EA  D4                         BYTE_POPSTORE
  $B6EB  0B                         LOADL_quick   ; inline operand = 11
  $B6EC  B0                         DEREF
  $B6ED  25                         STORE_quick   ; inline operand = 5
  $B6EE  05                         LOADL_quick   ; inline operand = 5
  $B6EF  8F 11                      BYTE_ADD_imm1          +17
  $B6F1  D3                         BYTE_DEREF
  $B6F2  8B 3F                      BYTE_LOADR_imm1        +63
  $B6F4  DA                         AND
  $B6F5  56                         LOADR_qimm   ; inline operand = 6
  $B6F6  C0                         CMPEQ
  $B6F7  D7 0F B7                   JUMPT_abs              $B70F
  $B6FA  05                         LOADL_quick   ; inline operand = 5
  $B6FB  8F 11                      BYTE_ADD_imm1          +17
  $B6FD  D3                         BYTE_DEREF
  $B6FE  8B 3F                      BYTE_LOADR_imm1        +63
  $B700  DA                         AND
  $B701  57                         LOADR_qimm   ; inline operand = 7
  $B702  C0                         CMPEQ
  $B703  D7 0F B7                   JUMPT_abs              $B70F
  $B706  63                         PUSH_qimm   ; inline operand = 3
  $B707  0B                         LOADL_quick   ; inline operand = 11
  $B708  B0                         DEREF
  $B709  7D                         ADD_qimm   ; inline operand = 13
  $B70A  B3                         PUSHL
  $B70B  E9 5A E2 04                CALL_abs_imm1          $E25A (subtract_pct_byte) {bytecode}, $04
 >$B70F  A0 F7 FF                   BYTE_LOADL_far         $FFF7
  $B712  D1                         DEC
  $B713  A2 F7 FF                   BYTE_STORE_far         $FFF7
  $B716  0B                         LOADL_quick   ; inline operand = 11
  $B717  72                         ADD_qimm   ; inline operand = 2
  $B718  2B                         STORE_quick   ; inline operand = 11
 >$B719  A0 F7 FF                   BYTE_LOADL_far         $FFF7
  $B71C  D7 CE B6                   JUMPT_abs              $B6CE
  $B71F  0C                         LOADL_quick   ; inline operand = 12
  $B720  74                         ADD_qimm   ; inline operand = 4
  $B721  B3                         PUSHL
  $B722  0D                         LOADL_quick   ; inline operand = 13
  $B723  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $B726  BC                         SUB
  $B727  8B 18                      BYTE_LOADR_imm1        +24
  $B729  B8                         UDIV
  $B72A  D4                         BYTE_POPSTORE
  $B72B  3C                         PUSH_quick   ; inline operand = 12
  $B72C  3D                         PUSH_quick   ; inline operand = 13
  $B72D  E9 E0 DB 04                CALL_abs_imm1          $DBE0 (list_prepend_i4) {bytecode}, $04
  $B731  40                         LOADL_qimm   ; inline operand = 0
  $B732  26                         STORE_quick   ; inline operand = 6
 >$B733  0C                         LOADL_quick   ; inline operand = 12
  $B734  73                         ADD_qimm   ; inline operand = 3
  $B735  D3                         BYTE_DEREF
  $B736  8B 12                      BYTE_LOADR_imm1        +18
  $B738  B5                         MULT
  $B739  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $B73C  BB                         ADD
  $B73D  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $B740  BC                         SUB
  $B741  8B 12                      BYTE_LOADR_imm1        +18
  $B743  B8                         UDIV
  $B744  B3                         PUSHL
  $B745  E9 69 C1 02                CALL_abs_imm1          $C169 {native}, $02
  $B749  5B                         LOADR_qimm   ; inline operand = 11
  $B74A  B5                         MULT
  $B74B  16                         LOADR_quick   ; inline operand = 6
  $B74C  BB                         ADD
  $B74D  8C C1 72                   LOADR_imm2             $72C1
  $B750  BB                         ADD
  $B751  B3                         PUSHL
  $B752  40                         LOADL_qimm   ; inline operand = 0
  $B753  D4                         BYTE_POPSTORE
  $B754  06                         LOADL_quick   ; inline operand = 6
  $B755  5B                         LOADR_qimm   ; inline operand = 11
  $B756  B5                         MULT
  $B757  B3                         PUSHL
  $B758  0C                         LOADL_quick   ; inline operand = 12
  $B759  73                         ADD_qimm   ; inline operand = 3
  $B75A  D3                         BYTE_DEREF
  $B75B  8B 12                      BYTE_LOADR_imm1        +18
  $B75D  B5                         MULT
  $B75E  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $B761  BB                         ADD
  $B762  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $B765  BC                         SUB
  $B766  8B 12                      BYTE_LOADR_imm1        +18
  $B768  B8                         UDIV
  $B769  B3                         PUSHL
  $B76A  E9 69 C1 02                CALL_abs_imm1          $C169 {native}, $02
  $B76E  B4                         POPR
  $B76F  BB                         ADD
  $B770  8C C1 72                   LOADR_imm2             $72C1
  $B773  BB                         ADD
  $B774  B3                         PUSHL
  $B775  40                         LOADL_qimm   ; inline operand = 0
  $B776  D4                         BYTE_POPSTORE
  $B777  06                         LOADL_quick   ; inline operand = 6
  $B778  D0                         INC
  $B779  26                         STORE_quick   ; inline operand = 6
  $B77A  06                         LOADL_quick   ; inline operand = 6
  $B77B  5B                         LOADR_qimm   ; inline operand = 11
  $B77C  C6                         UCMPLT
  $B77D  D7 33 B7                   JUMPT_abs              $B733
  $B780  69                         PUSH_qimm   ; inline operand = 9
  $B781  3C                         PUSH_quick   ; inline operand = 12
  $B782  E9 89 8C 04                CALL_abs_imm1          $8C89 {native}, $04
  $B786  09                         LOADL_quick   ; inline operand = 9
  $B787  8F 12                      BYTE_ADD_imm1          +18
  $B789  B3                         PUSHL
  $B78A  40                         LOADL_qimm   ; inline operand = 0
  $B78B  D4                         BYTE_POPSTORE
  $B78C  09                         LOADL_quick   ; inline operand = 9
  $B78D  8F 13                      BYTE_ADD_imm1          +19
  $B78F  B3                         PUSHL
  $B790  40                         LOADL_qimm   ; inline operand = 0
  $B791  D4                         BYTE_POPSTORE
  $B792  09                         LOADL_quick   ; inline operand = 9
  $B793  8F 14                      BYTE_ADD_imm1          +20
  $B795  B3                         PUSHL
  $B796  40                         LOADL_qimm   ; inline operand = 0
  $B797  D4                         BYTE_POPSTORE
  $B798  09                         LOADL_quick   ; inline operand = 9
  $B799  8F 16                      BYTE_ADD_imm1          +22
  $B79B  B3                         PUSHL
  $B79C  40                         LOADL_qimm   ; inline operand = 0
  $B79D  B1                         POPSTORE
  $B79E  0C                         LOADL_quick   ; inline operand = 12
  $B79F  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $B7A2  BC                         SUB
  $B7A3  8B 12                      BYTE_LOADR_imm1        +18
  $B7A5  B8                         UDIV
  $B7A6  B3                         PUSHL
  $B7A7  E9 69 C1 02                CALL_abs_imm1          $C169 {native}, $02
  $B7AB  D2                         LSHIFT1
  $B7AC  8C 59 72                   LOADR_imm2             $7259
  $B7AF  BB                         ADD
  $B7B0  B3                         PUSHL
  $B7B1  40                         LOADL_qimm   ; inline operand = 0
  $B7B2  B1                         POPSTORE
  $B7B3  0C                         LOADL_quick   ; inline operand = 12
  $B7B4  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $B7B7  BC                         SUB
  $B7B8  8B 12                      BYTE_LOADR_imm1        +18
  $B7BA  B8                         UDIV
  $B7BB  B3                         PUSHL
  $B7BC  E9 69 C1 02                CALL_abs_imm1          $C169 {native}, $02
  $B7C0  D2                         LSHIFT1
  $B7C1  8C 43 72                   LOADR_imm2             $7243 (lord_turn_flag)
  $B7C4  BB                         ADD
  $B7C5  B3                         PUSHL
  $B7C6  41                         LOADL_qimm   ; inline operand = 1
  $B7C7  B1                         POPSTORE
  $B7C8  0C                         LOADL_quick   ; inline operand = 12
  $B7C9  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $B7CC  BC                         SUB
  $B7CD  8B 12                      BYTE_LOADR_imm1        +18
  $B7CF  B8                         UDIV
  $B7D0  B3                         PUSHL
  $B7D1  E9 69 C1 02                CALL_abs_imm1          $C169 {native}, $02
  $B7D5  8C 6F 72                   LOADR_imm2             $726F
  $B7D8  BB                         ADD
  $B7D9  B3                         PUSHL
  $B7DA  40                         LOADL_qimm   ; inline operand = 0
  $B7DB  D4                         BYTE_POPSTORE
  $B7DC  39                         PUSH_quick   ; inline operand = 9
  $B7DD  8E 5A AD                   PUSH_imm2              $AD5A
  $B7E0  8E F0 00                   PUSH_imm2              $00F0
  $B7E3  62                         PUSH_qimm   ; inline operand = 2
  $B7E4  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $B7E8  49                         LOADL_qimm   ; inline operand = 9
  $B7E9  CF                         RETURN

; ============================================================
; sub $B7EA   (frame_off=-4, body @ $B7EF)
; ============================================================
  $B7EF  3C                         PUSH_quick   ; inline operand = 12
  $B7F0  E9 66 D0 02                CALL_abs_imm1          $D066 (sub_is_type3) {bytecode}, $02
  $B7F4  D7 0B B8                   JUMPT_abs              $B80B
  $B7F7  AC F5 CE                   CALL_abs               $CEF5 (msgbox_de54) {bytecode}
  $B7FA  8D 19                      BYTE_PUSH_imm1         +25
  $B7FC  8E 45 A2                   PUSH_imm2              $A245
  $B7FF  8E E2 00                   PUSH_imm2              $00E2
  $B802  62                         PUSH_qimm   ; inline operand = 2
  $B803  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $B807  8A FF 00                   LOADL_imm2             $00FF
  $B80A  CF                         RETURN
 >$B80B  AC F5 CE                   CALL_abs               $CEF5 (msgbox_de54) {bytecode}
  $B80E  8E 8B BE                   PUSH_imm2              $BE8B (msg_going_into_exile)
  $B811  E9 8B CF 02                CALL_abs_imm1          $CF8B (draw_label_de6c) {bytecode}, $02
  $B815  AC 89 CE                   CALL_abs               $CE89 (confirm_dialog_de3a) {bytecode}
  $B818  D7 2A B8                   JUMPT_abs              $B82A
  $B81B  8E 09 A5                   PUSH_imm2              $A509
  $B81E  8E E2 00                   PUSH_imm2              $00E2
  $B821  62                         PUSH_qimm   ; inline operand = 2
  $B822  E9 18 C1 06                CALL_abs_imm1          $C118 (call_in_bank) {native}, $06
  $B826  8A FF 00                   LOADL_imm2             $00FF
  $B829  CF                         RETURN
 >$B82A  AC F5 CE                   CALL_abs               $CEF5 (msgbox_de54) {bytecode}
  $B82D  60                         PUSH_qimm   ; inline operand = 0
  $B82E  8E C8 D0                   PUSH_imm2              $D0C8 (record_list_has)
  $B831  3C                         PUSH_quick   ; inline operand = 12
  $B832  65                         PUSH_qimm   ; inline operand = 5
  $B833  8E EE A8                   PUSH_imm2              $A8EE
  $B836  8E F0 00                   PUSH_imm2              $00F0
  $B839  62                         PUSH_qimm   ; inline operand = 2
  $B83A  E9 18 C1 0E                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0E
  $B83E  2B                         STORE_quick   ; inline operand = 11
  $B83F  D7 51 B8                   JUMPT_abs              $B851
  $B842  8E 09 A5                   PUSH_imm2              $A509
  $B845  8E E2 00                   PUSH_imm2              $00E2
  $B848  62                         PUSH_qimm   ; inline operand = 2
  $B849  E9 18 C1 06                CALL_abs_imm1          $C118 (call_in_bank) {native}, $06
  $B84D  8A FF 00                   LOADL_imm2             $00FF
  $B850  CF                         RETURN
 >$B851  8E B7 BE                   PUSH_imm2              $BEB7
  $B854  E9 35 CF 02                CALL_abs_imm1          $CF35 (draw_titled_de64) {bytecode}, $02
  $B858  3B                         PUSH_quick   ; inline operand = 11
  $B859  0C                         LOADL_quick   ; inline operand = 12
  $B85A  8F 16                      BYTE_ADD_imm1          +22
  $B85C  B0                         DEREF
  $B85D  B3                         PUSHL
  $B85E  E9 45 B5 04                CALL_abs_imm1          $B545 (dissolve_prefecture) {bytecode}, $04
  $B862  2A                         STORE_quick   ; inline operand = 10
  $B863  0A                         LOADL_quick   ; inline operand = 10
  $B864  CF                         RETURN

; ============================================================
; sub $B865   (frame_off=-2, body @ $B86A)
; ============================================================
  $B86A  8E EC BD                   PUSH_imm2              $BDEC (msg_do_which_bdec)
  $B86D  E9 8B CF 02                CALL_abs_imm1          $CF8B (draw_label_de6c) {bytecode}, $02
  $B871  61                         PUSH_qimm   ; inline operand = 1
  $B872  61                         PUSH_qimm   ; inline operand = 1
  $B873  63                         PUSH_qimm   ; inline operand = 3
  $B874  64                         PUSH_qimm   ; inline operand = 4
  $B875  8E F2 A5                   PUSH_imm2              $A5F2
  $B878  8E F0 00                   PUSH_imm2              $00F0
  $B87B  62                         PUSH_qimm   ; inline operand = 2
  $B87C  E9 18 C1 0E                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0E
  $B880  2B                         STORE_quick   ; inline operand = 11
  $B881  8B FF                      BYTE_LOADR_imm1        -1
  $B883  C0                         CMPEQ
  $B884  D8 96 B8                   JUMPF_abs              $B896
  $B887  8E 09 A5                   PUSH_imm2              $A509
  $B88A  8E E2 00                   PUSH_imm2              $00E2
  $B88D  62                         PUSH_qimm   ; inline operand = 2
  $B88E  E9 18 C1 06                CALL_abs_imm1          $C118 (call_in_bank) {native}, $06
  $B892  8A FF 00                   LOADL_imm2             $00FF
  $B895  CF                         RETURN
 >$B896  AC 15 CF                   CALL_abs               $CF15 (msgbox_de5c) {bytecode}
  $B899  0B                         LOADL_quick   ; inline operand = 11
  $B89A  D1                         DEC
  $B89B  D2                         LSHIFT1
  $B89C  8C FD BD                   LOADR_imm2             $BDFD
  $B89F  BB                         ADD
  $B8A0  B0                         DEREF
  $B8A1  B3                         PUSHL
  $B8A2  E9 8B CF 02                CALL_abs_imm1          $CF8B (draw_label_de6c) {bytecode}, $02
  $B8A6  0B                         LOADL_quick   ; inline operand = 11
  $B8A7  53                         LOADR_qimm   ; inline operand = 3
  $B8A8  C6                         UCMPLT
  $B8A9  D8 C0 B8                   JUMPF_abs              $B8C0
  $B8AC  3C                         PUSH_quick   ; inline operand = 12
  $B8AD  E9 66 D0 02                CALL_abs_imm1          $D066 (sub_is_type3) {bytecode}, $02
  $B8B1  D7 C0 B8                   JUMPT_abs              $B8C0
  $B8B4  3C                         PUSH_quick   ; inline operand = 12
  $B8B5  E9 D7 B3 02                CALL_abs_imm1          $B3D7 (check_can_move_out) {bytecode}, $02
  $B8B9  D7 C0 B8                   JUMPT_abs              $B8C0
  $B8BC  8A FF 00                   LOADL_imm2             $00FF
  $B8BF  CF                         RETURN
 >$B8C0  3C                         PUSH_quick   ; inline operand = 12
  $B8C1  0B                         LOADL_quick   ; inline operand = 11
  $B8C2  D1                         DEC
  $B8C3  D2                         LSHIFT1
  $B8C4  8C B9 BE                   LOADR_imm2             $BEB9 (dispatch_make)
  $B8C7  BB                         ADD
  $B8C8  B0                         DEREF
  $B8C9  EA 02                      CALLPTR_imm1           $02
  $B8CB  CF                         RETURN

; ============================================================
; sub $B8CC   (frame_off=-10, body @ $B8D1)
; ============================================================
  $B8D1  0D                         LOADL_quick   ; inline operand = 13
  $B8D2  77                         ADD_qimm   ; inline operand = 7
  $B8D3  28                         STORE_quick   ; inline operand = 8
  $B8D4  0C                         LOADL_quick   ; inline operand = 12
  $B8D5  8F 12                      BYTE_ADD_imm1          +18
  $B8D7  D3                         BYTE_DEREF
  $B8D8  53                         LOADR_qimm   ; inline operand = 3
  $B8D9  B8                         UDIV
  $B8DA  B3                         PUSHL
  $B8DB  63                         PUSH_qimm   ; inline operand = 3
  $B8DC  62                         PUSH_qimm   ; inline operand = 2
  $B8DD  08                         LOADL_quick   ; inline operand = 8
  $B8DE  72                         ADD_qimm   ; inline operand = 2
  $B8DF  D3                         BYTE_DEREF
  $B8E0  B3                         PUSHL
  $B8E1  E9 3F E1 06                CALL_abs_imm1          $E13F (muldiv) {bytecode}, $06
  $B8E5  B4                         POPR
  $B8E6  BB                         ADD
  $B8E7  29                         STORE_quick   ; inline operand = 9
  $B8E8  39                         PUSH_quick   ; inline operand = 9
  $B8E9  E9 97 DC 02                CALL_abs_imm1          $DC97 (roll_percent) {bytecode}, $02
  $B8ED  D8 30 B9                   JUMPF_abs              $B930
  $B8F0  8D 33                      BYTE_PUSH_imm1         +51
  $B8F2  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $B8F6  90 2C 01                   ADD_imm2               $012C
  $B8F9  2A                         STORE_quick   ; inline operand = 10
  $B8FA  3A                         PUSH_quick   ; inline operand = 10
  $B8FB  3D                         PUSH_quick   ; inline operand = 13
  $B8FC  8E 65 A1                   PUSH_imm2              $A165
  $B8FF  8E E2 00                   PUSH_imm2              $00E2
  $B902  62                         PUSH_qimm   ; inline operand = 2
  $B903  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
  $B907  2B                         STORE_quick   ; inline operand = 11
  $B908  8E 44 BF                   PUSH_imm2              $BF44 (msg_gold_bf44)
  $B90B  3B                         PUSH_quick   ; inline operand = 11
  $B90C  8E 2D BF                   PUSH_imm2              $BF2D (msg_you_received)
  $B90F  E9 35 CF 06                CALL_abs_imm1          $CF35 (draw_titled_de64) {bytecode}, $06
  $B913  8E 0F 27                   PUSH_imm2              $270F
  $B916  3B                         PUSH_quick   ; inline operand = 11
  $B917  0C                         LOADL_quick   ; inline operand = 12
  $B918  76                         ADD_qimm   ; inline operand = 6
  $B919  B3                         PUSHL
  $B91A  E9 63 E1 06                CALL_abs_imm1          $E163 (add_word_clamped) {bytecode}, $06
  $B91E  0A                         LOADL_quick   ; inline operand = 10
  $B91F  8B 32                      BYTE_LOADR_imm1        +50
  $B921  B8                         UDIV
  $B922  B3                         PUSHL
  $B923  0C                         LOADL_quick   ; inline operand = 12
  $B924  8F 12                      BYTE_ADD_imm1          +18
  $B926  B3                         PUSHL
  $B927  E9 42 E2 04                CALL_abs_imm1          $E242 (sub_byte_saturating) {bytecode}, $04
  $B92B  89 10                      BYTE_LOADL_imm1        +16
  $B92D  D6 39 B9                   JUMP_abs               $B939
 >$B930  8E 0D BF                   PUSH_imm2              $BF0D (msg_you_didn_t_receive_anything)
  $B933  E9 99 CF 02                CALL_abs_imm1          $CF99 (draw_label_de6c_2) {bytecode}, $02
  $B937  89 11                      BYTE_LOADL_imm1        +17
 >$B939  27                         STORE_quick   ; inline operand = 7
  $B93A  64                         PUSH_qimm   ; inline operand = 4
  $B93B  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $B93F  73                         ADD_qimm   ; inline operand = 3
  $B940  B3                         PUSHL
  $B941  0C                         LOADL_quick   ; inline operand = 12
  $B942  8F 12                      BYTE_ADD_imm1          +18
  $B944  B3                         PUSHL
  $B945  E9 42 E2 04                CALL_abs_imm1          $E242 (sub_byte_saturating) {bytecode}, $04
  $B949  07                         LOADL_quick   ; inline operand = 7
  $B94A  CF                         RETURN

; ============================================================
; sub $B94B   (frame_off=-9, body @ $B950)
; ============================================================
  $B950  0D                         LOADL_quick   ; inline operand = 13
  $B951  77                         ADD_qimm   ; inline operand = 7
  $B952  85 F9                      STORE_near             $F9
  $B954  65                         PUSH_qimm   ; inline operand = 5
  $B955  62                         PUSH_qimm   ; inline operand = 2
  $B956  0C                         LOADL_quick   ; inline operand = 12
  $B957  8F 12                      BYTE_ADD_imm1          +18
  $B959  D3                         BYTE_DEREF
  $B95A  B3                         PUSHL
  $B95B  E9 3F E1 06                CALL_abs_imm1          $E13F (muldiv) {bytecode}, $06
  $B95F  B3                         PUSHL
  $B960  65                         PUSH_qimm   ; inline operand = 5
  $B961  64                         PUSH_qimm   ; inline operand = 4
  $B962  81 F9                      LOADL_near             $F9
  $B964  72                         ADD_qimm   ; inline operand = 2
  $B965  D3                         BYTE_DEREF
  $B966  B3                         PUSHL
  $B967  E9 3F E1 06                CALL_abs_imm1          $E13F (muldiv) {bytecode}, $06
  $B96B  B4                         POPR
  $B96C  BB                         ADD
  $B96D  2A                         STORE_quick   ; inline operand = 10
  $B96E  3A                         PUSH_quick   ; inline operand = 10
  $B96F  E9 97 DC 02                CALL_abs_imm1          $DC97 (roll_percent) {bytecode}, $02
  $B973  D8 BA B9                   JUMPF_abs              $B9BA
  $B976  8D 33                      BYTE_PUSH_imm1         +51
  $B978  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $B97C  90 18 01                   ADD_imm2               $0118
  $B97F  2B                         STORE_quick   ; inline operand = 11
  $B980  3B                         PUSH_quick   ; inline operand = 11
  $B981  3D                         PUSH_quick   ; inline operand = 13
  $B982  8E 65 A1                   PUSH_imm2              $A165
  $B985  8E E2 00                   PUSH_imm2              $00E2
  $B988  62                         PUSH_qimm   ; inline operand = 2
  $B989  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
  $B98D  A2 FB FF                   BYTE_STORE_far         $FFFB
  $B990  8E 49 BF                   PUSH_imm2              $BF49 (msg_metal_bf49)
  $B993  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $B996  B3                         PUSHL
  $B997  8E 2D BF                   PUSH_imm2              $BF2D (msg_you_received)
  $B99A  E9 35 CF 06                CALL_abs_imm1          $CF35 (draw_titled_de64) {bytecode}, $06
  $B99E  8E E7 03                   PUSH_imm2              $03E7
  $B9A1  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $B9A4  B3                         PUSHL
  $B9A5  0C                         LOADL_quick   ; inline operand = 12
  $B9A6  7A                         ADD_qimm   ; inline operand = 10
  $B9A7  B3                         PUSHL
  $B9A8  E9 63 E1 06                CALL_abs_imm1          $E163 (add_word_clamped) {bytecode}, $06
  $B9AC  65                         PUSH_qimm   ; inline operand = 5
  $B9AD  0C                         LOADL_quick   ; inline operand = 12
  $B9AE  8F 12                      BYTE_ADD_imm1          +18
  $B9B0  B3                         PUSHL
  $B9B1  E9 42 E2 04                CALL_abs_imm1          $E242 (sub_byte_saturating) {bytecode}, $04
  $B9B5  89 10                      BYTE_LOADL_imm1        +16
  $B9B7  D6 C3 B9                   JUMP_abs               $B9C3
 >$B9BA  8E 0D BF                   PUSH_imm2              $BF0D (msg_you_didn_t_receive_anything)
  $B9BD  E9 55 CF 02                CALL_abs_imm1          $CF55 (draw_titled_de68) {bytecode}, $02
  $B9C1  89 11                      BYTE_LOADL_imm1        +17
 >$B9C3  85 F7                      STORE_near             $F7
  $B9C5  66                         PUSH_qimm   ; inline operand = 6
  $B9C6  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $B9CA  B3                         PUSHL
  $B9CB  0C                         LOADL_quick   ; inline operand = 12
  $B9CC  8F 12                      BYTE_ADD_imm1          +18
  $B9CE  B3                         PUSHL
  $B9CF  E9 42 E2 04                CALL_abs_imm1          $E242 (sub_byte_saturating) {bytecode}, $04
  $B9D3  81 F7                      LOADL_near             $F7
  $B9D5  CF                         RETURN

; ============================================================
; sub $B9D6   (frame_off=-8, body @ $B9DB)
; ============================================================
  $B9DB  0C                         LOADL_quick   ; inline operand = 12
  $B9DC  8F 16                      BYTE_ADD_imm1          +22
  $B9DE  B0                         DEREF
  $B9DF  D8 EC B9                   JUMPF_abs              $B9EC
  $B9E2  0C                         LOADL_quick   ; inline operand = 12
  $B9E3  8F 12                      BYTE_ADD_imm1          +18
  $B9E5  D3                         BYTE_DEREF
  $B9E6  8B 28                      BYTE_LOADR_imm1        +40
  $B9E8  C9                         UCMPGE
  $B9E9  D7 F0 B9                   JUMPT_abs              $B9F0
 >$B9EC  40                         LOADL_qimm   ; inline operand = 0
  $B9ED  D6 F1 B9                   JUMP_abs               $B9F1
 >$B9F0  41                         LOADL_qimm   ; inline operand = 1
 >$B9F1  28                         STORE_quick   ; inline operand = 8
  $B9F2  8E C0 BE                   PUSH_imm2              $BEC0 (msg_do_which_bec0)
  $B9F5  E9 8B CF 02                CALL_abs_imm1          $CF8B (draw_label_de6c) {bytecode}, $02
  $B9F9  61                         PUSH_qimm   ; inline operand = 1
  $B9FA  61                         PUSH_qimm   ; inline operand = 1
  $B9FB  62                         PUSH_qimm   ; inline operand = 2
  $B9FC  67                         PUSH_qimm   ; inline operand = 7
  $B9FD  8E F2 A5                   PUSH_imm2              $A5F2
  $BA00  8E F0 00                   PUSH_imm2              $00F0
  $BA03  62                         PUSH_qimm   ; inline operand = 2
  $BA04  E9 18 C1 0E                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0E
  $BA08  2B                         STORE_quick   ; inline operand = 11
  $BA09  8B FF                      BYTE_LOADR_imm1        -1
  $BA0B  C0                         CMPEQ
  $BA0C  D8 1E BA                   JUMPF_abs              $BA1E
  $BA0F  8E 09 A5                   PUSH_imm2              $A509
  $BA12  8E E2 00                   PUSH_imm2              $00E2
  $BA15  62                         PUSH_qimm   ; inline operand = 2
  $BA16  E9 18 C1 06                CALL_abs_imm1          $C118 (call_in_bank) {native}, $06
  $BA1A  8A FF 00                   LOADL_imm2             $00FF
  $BA1D  CF                         RETURN
 >$BA1E  0C                         LOADL_quick   ; inline operand = 12
  $BA1F  76                         ADD_qimm   ; inline operand = 6
  $BA20  B0                         DEREF
  $BA21  8C 0F 27                   LOADR_imm2             $270F
  $BA24  C9                         UCMPGE
  $BA25  D8 3C BA                   JUMPF_abs              $BA3C
  $BA28  0B                         LOADL_quick   ; inline operand = 11
  $BA29  51                         LOADR_qimm   ; inline operand = 1
  $BA2A  C0                         CMPEQ
  $BA2B  D8 3C BA                   JUMPF_abs              $BA3C
  $BA2E  AC F5 CE                   CALL_abs               $CEF5 (msgbox_de54) {bytecode}
  $BA31  8E E7 BE                   PUSH_imm2              $BEE7 (msg_you_have_already_reachedthe_limit)
  $BA34  E9 99 CF 02                CALL_abs_imm1          $CF99 (draw_label_de6c_2) {bytecode}, $02
  $BA38  8A FF 00                   LOADL_imm2             $00FF
  $BA3B  CF                         RETURN
 >$BA3C  0C                         LOADL_quick   ; inline operand = 12
  $BA3D  7A                         ADD_qimm   ; inline operand = 10
  $BA3E  B0                         DEREF
  $BA3F  8C E7 03                   LOADR_imm2             $03E7
  $BA42  C9                         UCMPGE
  $BA43  D8 5A BA                   JUMPF_abs              $BA5A
  $BA46  0B                         LOADL_quick   ; inline operand = 11
  $BA47  52                         LOADR_qimm   ; inline operand = 2
  $BA48  C0                         CMPEQ
  $BA49  D8 5A BA                   JUMPF_abs              $BA5A
  $BA4C  AC F5 CE                   CALL_abs               $CEF5 (msgbox_de54) {bytecode}
  $BA4F  8E E7 BE                   PUSH_imm2              $BEE7 (msg_you_have_already_reachedthe_limit)
  $BA52  E9 99 CF 02                CALL_abs_imm1          $CF99 (draw_label_de6c_2) {bytecode}, $02
  $BA56  8A FF 00                   LOADL_imm2             $00FF
  $BA59  CF                         RETURN
 >$BA5A  AC 15 CF                   CALL_abs               $CF15 (msgbox_de5c) {bytecode}
  $BA5D  0B                         LOADL_quick   ; inline operand = 11
  $BA5E  D1                         DEC
  $BA5F  D2                         LSHIFT1
  $BA60  8C D4 BE                   LOADR_imm2             $BED4
  $BA63  BB                         ADD
  $BA64  B0                         DEREF
  $BA65  B3                         PUSHL
  $BA66  E9 8B CF 02                CALL_abs_imm1          $CF8B (draw_label_de6c) {bytecode}, $02
  $BA6A  61                         PUSH_qimm   ; inline operand = 1
  $BA6B  E9 5B 8B 02                CALL_abs_imm1          $8B5B {native}, $02
 >$BA6F  AC F5 CE                   CALL_abs               $CEF5 (msgbox_de54) {bytecode}
  $BA72  8E C0 83                   PUSH_imm2              $83C0
  $BA75  8E FC D2                   PUSH_imm2              $D2FC (deref_word)
  $BA78  3C                         PUSH_quick   ; inline operand = 12
  $BA79  8E 46 9F                   PUSH_imm2              $9F46
  $BA7C  E9 AA 8C 08                CALL_abs_imm1          $8CAA {native}, $08
  $BA80  29                         STORE_quick   ; inline operand = 9
  $BA81  D7 98 BA                   JUMPT_abs              $BA98
  $BA84  60                         PUSH_qimm   ; inline operand = 0
  $BA85  E9 5B 8B 02                CALL_abs_imm1          $8B5B {native}, $02
  $BA89  8E 09 A5                   PUSH_imm2              $A509
  $BA8C  8E E2 00                   PUSH_imm2              $00E2
  $BA8F  62                         PUSH_qimm   ; inline operand = 2
  $BA90  E9 18 C1 06                CALL_abs_imm1          $C118 (call_in_bank) {native}, $06
  $BA94  8A FF 00                   LOADL_imm2             $00FF
  $BA97  CF                         RETURN
 >$BA98  0B                         LOADL_quick   ; inline operand = 11
  $BA99  7F                         ADD_qimm   ; inline operand = 15
  $BA9A  B3                         PUSHL
  $BA9B  39                         PUSH_quick   ; inline operand = 9
  $BA9C  8E A2 A1                   PUSH_imm2              $A1A2
  $BA9F  8E F0 00                   PUSH_imm2              $00F0
  $BAA2  62                         PUSH_qimm   ; inline operand = 2
  $BAA3  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
  $BAA7  D8 6F BA                   JUMPF_abs              $BA6F
  $BAAA  0B                         LOADL_quick   ; inline operand = 11
  $BAAB  51                         LOADR_qimm   ; inline operand = 1
  $BAAC  C0                         CMPEQ
  $BAAD  D8 B9 BA                   JUMPF_abs              $BAB9
  $BAB0  39                         PUSH_quick   ; inline operand = 9
  $BAB1  3C                         PUSH_quick   ; inline operand = 12
  $BAB2  E9 CC B8 04                CALL_abs_imm1          $B8CC (solicit_gold) {bytecode}, $04
  $BAB6  D6 BF BA                   JUMP_abs               $BABF
 >$BAB9  39                         PUSH_quick   ; inline operand = 9
  $BABA  3C                         PUSH_quick   ; inline operand = 12
  $BABB  E9 4B B9 04                CALL_abs_imm1          $B94B (solicit_metal) {bytecode}, $04
 >$BABF  2A                         STORE_quick   ; inline operand = 10
  $BAC0  3A                         PUSH_quick   ; inline operand = 10
  $BAC1  39                         PUSH_quick   ; inline operand = 9
  $BAC2  E9 51 8C 04                CALL_abs_imm1          $8C51 {native}, $04
  $BAC6  3A                         PUSH_quick   ; inline operand = 10
  $BAC7  39                         PUSH_quick   ; inline operand = 9
  $BAC8  E9 89 8C 04                CALL_abs_imm1          $8C89 {native}, $04
  $BACC  08                         LOADL_quick   ; inline operand = 8
  $BACD  D8 F4 BA                   JUMPF_abs              $BAF4
  $BAD0  0C                         LOADL_quick   ; inline operand = 12
  $BAD1  8F 16                      BYTE_ADD_imm1          +22
  $BAD3  B0                         DEREF
  $BAD4  D8 E1 BA                   JUMPF_abs              $BAE1
  $BAD7  0C                         LOADL_quick   ; inline operand = 12
  $BAD8  8F 12                      BYTE_ADD_imm1          +18
  $BADA  D3                         BYTE_DEREF
  $BADB  8B 28                      BYTE_LOADR_imm1        +40
  $BADD  C9                         UCMPGE
  $BADE  D7 F4 BA                   JUMPT_abs              $BAF4
 >$BAE1  6C                         PUSH_qimm   ; inline operand = 12
  $BAE2  0C                         LOADL_quick   ; inline operand = 12
  $BAE3  8F 16                      BYTE_ADD_imm1          +22
  $BAE5  B0                         DEREF
  $BAE6  73                         ADD_qimm   ; inline operand = 3
  $BAE7  D3                         BYTE_DEREF
  $BAE8  8B 12                      BYTE_LOADR_imm1        +18
  $BAEA  B5                         MULT
  $BAEB  8C 13 60                   LOADR_imm2             $6013 (char0_popularity)
  $BAEE  BB                         ADD
  $BAEF  B3                         PUSHL
  $BAF0  E9 75 E1 04                CALL_abs_imm1          $E175 (sub_word_saturating) {bytecode}, $04
 >$BAF4  0A                         LOADL_quick   ; inline operand = 10
  $BAF5  CF                         RETURN

