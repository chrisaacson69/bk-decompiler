VM bytecode disassembly
  ROM:          Bandit Kings of Ancient China (USA).nes
  mode:         bulk dump of bank 6
  opcode spec:  vm-opcodes-v2.toml via nobunaga_vm.OPCODE_INFO (execution-validated lengths)
  labels:       0 CPU addresses named

  bank 6: found 39 bytecode-subroutine stubs

; ============================================================
; sub $A003   (frame_off=+0, body @ $A008)
; ============================================================
  $A008  A5 B4 7A                   BYTE_LOADL_abs         $7AB4 (cur_command)
  $A00B  53                         LOADR_qimm   ; inline operand = 3
  $A00C  C6                         UCMPLT
  $A00D  D8 1F A0                   JUMPF_abs              $A01F
  $A010  AA B2 7A                   PUSH_abs               $7AB2 (cur_prefecture)
  $A013  A5 B4 7A                   BYTE_LOADL_abs         $7AB4 (cur_command)
  $A016  D2                         LSHIFT1
  $A017  8C 0A B6                   LOADR_imm2             $B60A (dispatch_view)
  $A01A  BB                         ADD
  $A01B  B0                         DEREF
  $A01C  EA 02                      CALLPTR_imm1           $02
  $A01E  CF                         RETURN
 >$A01F  A5 B4 7A                   BYTE_LOADL_abs         $7AB4 (cur_command)
  $A022  56                         LOADR_qimm   ; inline operand = 6
  $A023  C6                         UCMPLT
  $A024  D8 38 A0                   JUMPF_abs              $A038
  $A027  AA 08 7A                   PUSH_abs               $7A08 (recruit_flag)
  $A02A  A5 B4 7A                   BYTE_LOADL_abs         $7AB4 (cur_command)
  $A02D  8F FD                      BYTE_ADD_imm1          -3
  $A02F  D2                         LSHIFT1
  $A030  8C 10 B6                   LOADR_imm2             $B610 (dispatch_solicit)
  $A033  BB                         ADD
  $A034  B0                         DEREF
  $A035  EA 02                      CALLPTR_imm1           $02
  $A037  CF                         RETURN
 >$A038  CF                         RETURN

; ============================================================
; sub $A039   (frame_off=-2, body @ $A03E)
; ============================================================
  $A03E  8D 33                      BYTE_PUSH_imm1         +51
  $A040  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $A044  90 18 01                   ADD_imm2               $0118
  $A047  B3                         PUSHL
  $A048  3C                         PUSH_quick   ; inline operand = 12
  $A049  3D                         PUSH_quick   ; inline operand = 13
  $A04A  8E 3E A1                   PUSH_imm2              $A13E
  $A04D  8E E2 00                   PUSH_imm2              $00E2
  $A050  62                         PUSH_qimm   ; inline operand = 2
  $A051  E9 18 C1 0C                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0C
  $A055  2B                         STORE_quick   ; inline operand = 11
  $A056  3B                         PUSH_quick   ; inline operand = 11
  $A057  8E 54 B6                   PUSH_imm2              $B654 (msg_food_b654)
  $A05A  8E 38 B6                   PUSH_imm2              $B638 (msg_s_has_beenraised_by)
  $A05D  E9 35 CF 06                CALL_abs_imm1          $CF35 (draw_titled_de64) {bytecode}, $06
  $A061  8E 0F 27                   PUSH_imm2              $270F
  $A064  3B                         PUSH_quick   ; inline operand = 11
  $A065  0C                         LOADL_quick   ; inline operand = 12
  $A066  78                         ADD_qimm   ; inline operand = 8
  $A067  B3                         PUSHL
  $A068  E9 63 E1 06                CALL_abs_imm1          $E163 (add_word_clamped) {bytecode}, $06
  $A06C  89 12                      BYTE_LOADL_imm1        +18
  $A06E  CF                         RETURN

; ============================================================
; sub $A06F   (frame_off=-2, body @ $A074)
; ============================================================
  $A074  8D 33                      BYTE_PUSH_imm1         +51
  $A076  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $A07A  8F 64                      BYTE_ADD_imm1          +100
  $A07C  B3                         PUSHL
  $A07D  3C                         PUSH_quick   ; inline operand = 12
  $A07E  3D                         PUSH_quick   ; inline operand = 13
  $A07F  8E 3E A1                   PUSH_imm2              $A13E
  $A082  8E E2 00                   PUSH_imm2              $00E2
  $A085  62                         PUSH_qimm   ; inline operand = 2
  $A086  E9 18 C1 0C                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0C
  $A08A  2B                         STORE_quick   ; inline operand = 11
  $A08B  3B                         PUSH_quick   ; inline operand = 11
  $A08C  8E 59 B6                   PUSH_imm2              $B659
  $A08F  8E 38 B6                   PUSH_imm2              $B638 (msg_s_has_beenraised_by)
  $A092  E9 35 CF 06                CALL_abs_imm1          $CF35 (draw_titled_de64) {bytecode}, $06
  $A096  8E E7 03                   PUSH_imm2              $03E7
  $A099  3B                         PUSH_quick   ; inline operand = 11
  $A09A  0C                         LOADL_quick   ; inline operand = 12
  $A09B  7C                         ADD_qimm   ; inline operand = 12
  $A09C  B3                         PUSHL
  $A09D  E9 63 E1 06                CALL_abs_imm1          $E163 (add_word_clamped) {bytecode}, $06
  $A0A1  89 13                      BYTE_LOADL_imm1        +19
  $A0A3  CF                         RETURN

; ============================================================
; sub $A0A4   (frame_off=-6, body @ $A0A9)
; ============================================================
  $A0A9  A5 F6 71                   BYTE_LOADL_abs         $71F6 (scenario)
  $A0AC  5C                         LOADR_qimm   ; inline operand = 12
  $A0AD  C0                         CMPEQ
  $A0AE  D7 B9 A0                   JUMPT_abs              $A0B9
  $A0B1  A5 F6 71                   BYTE_LOADL_abs         $71F6 (scenario)
  $A0B4  53                         LOADR_qimm   ; inline operand = 3
  $A0B5  C6                         UCMPLT
  $A0B6  D8 CA A0                   JUMPF_abs              $A0CA
 >$A0B9  8D 20                      BYTE_PUSH_imm1         +32
  $A0BB  8E 45 A2                   PUSH_imm2              $A245
  $A0BE  8E E2 00                   PUSH_imm2              $00E2
  $A0C1  62                         PUSH_qimm   ; inline operand = 2
  $A0C2  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $A0C6  8A FF 00                   LOADL_imm2             $00FF
  $A0C9  CF                         RETURN
 >$A0CA  8E 16 B6                   PUSH_imm2              $B616 (msg_do_which)
  $A0CD  E9 8B CF 02                CALL_abs_imm1          $CF8B (draw_label_de6c) {bytecode}, $02
  $A0D1  61                         PUSH_qimm   ; inline operand = 1
  $A0D2  61                         PUSH_qimm   ; inline operand = 1
  $A0D3  62                         PUSH_qimm   ; inline operand = 2
  $A0D4  68                         PUSH_qimm   ; inline operand = 8
  $A0D5  8E F2 A5                   PUSH_imm2              $A5F2
  $A0D8  8E F0 00                   PUSH_imm2              $00F0
  $A0DB  62                         PUSH_qimm   ; inline operand = 2
  $A0DC  E9 18 C1 0E                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0E
  $A0E0  2A                         STORE_quick   ; inline operand = 10
  $A0E1  8B FF                      BYTE_LOADR_imm1        -1
  $A0E3  C0                         CMPEQ
  $A0E4  D8 F6 A0                   JUMPF_abs              $A0F6
  $A0E7  8E 09 A5                   PUSH_imm2              $A509
  $A0EA  8E E2 00                   PUSH_imm2              $00E2
  $A0ED  62                         PUSH_qimm   ; inline operand = 2
  $A0EE  E9 18 C1 06                CALL_abs_imm1          $C118 (call_in_bank) {native}, $06
  $A0F2  8A FF 00                   LOADL_imm2             $00FF
  $A0F5  CF                         RETURN
 >$A0F6  0C                         LOADL_quick   ; inline operand = 12
  $A0F7  7C                         ADD_qimm   ; inline operand = 12
  $A0F8  B0                         DEREF
  $A0F9  8C E7 03                   LOADR_imm2             $03E7
  $A0FC  C9                         UCMPGE
  $A0FD  D8 17 A1                   JUMPF_abs              $A117
  $A100  0A                         LOADL_quick   ; inline operand = 10
  $A101  52                         LOADR_qimm   ; inline operand = 2
  $A102  C0                         CMPEQ
  $A103  D8 17 A1                   JUMPF_abs              $A117
  $A106  8D 21                      BYTE_PUSH_imm1         +33
  $A108  8E 45 A2                   PUSH_imm2              $A245
  $A10B  8E E2 00                   PUSH_imm2              $00E2
  $A10E  62                         PUSH_qimm   ; inline operand = 2
  $A10F  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $A113  8A FF 00                   LOADL_imm2             $00FF
  $A116  CF                         RETURN
 >$A117  0C                         LOADL_quick   ; inline operand = 12
  $A118  78                         ADD_qimm   ; inline operand = 8
  $A119  B0                         DEREF
  $A11A  8C 0F 27                   LOADR_imm2             $270F
  $A11D  C9                         UCMPGE
  $A11E  D8 38 A1                   JUMPF_abs              $A138
  $A121  0A                         LOADL_quick   ; inline operand = 10
  $A122  51                         LOADR_qimm   ; inline operand = 1
  $A123  C0                         CMPEQ
  $A124  D8 38 A1                   JUMPF_abs              $A138
  $A127  8D 21                      BYTE_PUSH_imm1         +33
  $A129  8E 45 A2                   PUSH_imm2              $A245
  $A12C  8E E2 00                   PUSH_imm2              $00E2
  $A12F  62                         PUSH_qimm   ; inline operand = 2
  $A130  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $A134  8A FF 00                   LOADL_imm2             $00FF
  $A137  CF                         RETURN
 >$A138  AC 15 CF                   CALL_abs               $CF15 (msgbox_de5c) {bytecode}
  $A13B  0A                         LOADL_quick   ; inline operand = 10
  $A13C  D1                         DEC
  $A13D  D2                         LSHIFT1
  $A13E  8C 27 B6                   LOADR_imm2             $B627
  $A141  BB                         ADD
  $A142  B0                         DEREF
  $A143  B3                         PUSHL
  $A144  E9 8B CF 02                CALL_abs_imm1          $CF8B (draw_label_de6c) {bytecode}, $02
  $A148  61                         PUSH_qimm   ; inline operand = 1
  $A149  E9 5B 8B 02                CALL_abs_imm1          $8B5B {native}, $02
 >$A14D  AC F5 CE                   CALL_abs               $CEF5 (msgbox_de54) {bytecode}
  $A150  8E C0 83                   PUSH_imm2              $83C0
  $A153  8E FC D2                   PUSH_imm2              $D2FC (deref_word)
  $A156  3C                         PUSH_quick   ; inline operand = 12
  $A157  8E 46 9F                   PUSH_imm2              $9F46
  $A15A  E9 AA 8C 08                CALL_abs_imm1          $8CAA {bytecode}, $08
  $A15E  29                         STORE_quick   ; inline operand = 9
  $A15F  D7 76 A1                   JUMPT_abs              $A176
  $A162  60                         PUSH_qimm   ; inline operand = 0
  $A163  E9 5B 8B 02                CALL_abs_imm1          $8B5B {native}, $02
  $A167  8E 09 A5                   PUSH_imm2              $A509
  $A16A  8E E2 00                   PUSH_imm2              $00E2
  $A16D  62                         PUSH_qimm   ; inline operand = 2
  $A16E  E9 18 C1 06                CALL_abs_imm1          $C118 (call_in_bank) {native}, $06
  $A172  8A FF 00                   LOADL_imm2             $00FF
  $A175  CF                         RETURN
 >$A176  0A                         LOADL_quick   ; inline operand = 10
  $A177  8F 11                      BYTE_ADD_imm1          +17
  $A179  B3                         PUSHL
  $A17A  39                         PUSH_quick   ; inline operand = 9
  $A17B  8E A2 A1                   PUSH_imm2              $A1A2
  $A17E  8E F0 00                   PUSH_imm2              $00F0
  $A181  62                         PUSH_qimm   ; inline operand = 2
  $A182  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
  $A186  D8 4D A1                   JUMPF_abs              $A14D
  $A189  0A                         LOADL_quick   ; inline operand = 10
  $A18A  51                         LOADR_qimm   ; inline operand = 1
  $A18B  C0                         CMPEQ
  $A18C  D8 98 A1                   JUMPF_abs              $A198
  $A18F  39                         PUSH_quick   ; inline operand = 9
  $A190  3C                         PUSH_quick   ; inline operand = 12
  $A191  E9 39 A0 04                CALL_abs_imm1          $A039 (solicit_food) {bytecode}, $04
  $A195  D6 9E A1                   JUMP_abs               $A19E
 >$A198  39                         PUSH_quick   ; inline operand = 9
  $A199  3C                         PUSH_quick   ; inline operand = 12
  $A19A  E9 6F A0 04                CALL_abs_imm1          $A06F (solicit_metal) {bytecode}, $04
 >$A19E  2B                         STORE_quick   ; inline operand = 11
  $A19F  3B                         PUSH_quick   ; inline operand = 11
  $A1A0  39                         PUSH_quick   ; inline operand = 9
  $A1A1  E9 51 8C 04                CALL_abs_imm1          $8C51 {native}, $04
  $A1A5  3B                         PUSH_quick   ; inline operand = 11
  $A1A6  39                         PUSH_quick   ; inline operand = 9
  $A1A7  E9 89 8C 04                CALL_abs_imm1          $8C89 {native}, $04
  $A1AB  0B                         LOADL_quick   ; inline operand = 11
  $A1AC  CF                         RETURN

; ============================================================
; sub $A1AD   (frame_off=+0, body @ $A1B2)
; ============================================================
  $A1B2  0C                         LOADL_quick   ; inline operand = 12
  $A1B3  D8 C5 A1                   JUMPF_abs              $A1C5
  $A1B6  64                         PUSH_qimm   ; inline operand = 4
  $A1B7  8E EE 79                   PUSH_imm2              $79EE
  $A1BA  8E 5E B6                   PUSH_imm2              $B65E
  $A1BD  E9 CD E2 06                CALL_abs_imm1          $E2CD (memmove) {bytecode}, $06
  $A1C1  61                         PUSH_qimm   ; inline operand = 1
  $A1C2  D6 D2 A1                   JUMP_abs               $A1D2
 >$A1C5  8D 20                      BYTE_PUSH_imm1         +32
  $A1C7  8E E6 79                   PUSH_imm2              $79E6 (palette_buf)
  $A1CA  8E EC 7B                   PUSH_imm2              $7BEC (cell_flags)
  $A1CD  E9 CD E2 06                CALL_abs_imm1          $E2CD (memmove) {bytecode}, $06
  $A1D1  60                         PUSH_qimm   ; inline operand = 0
 >$A1D2  E9 5B 8B 02                CALL_abs_imm1          $8B5B {native}, $02
  $A1D6  CF                         RETURN

; ============================================================
; sub $A1D7   (frame_off=-6, body @ $A1DC)
; ============================================================
  $A1DC  40                         LOADL_qimm   ; inline operand = 0
  $A1DD  2A                         STORE_quick   ; inline operand = 10
  $A1DE  0C                         LOADL_quick   ; inline operand = 12
  $A1DF  8F 16                      BYTE_ADD_imm1          +22
  $A1E1  B0                         DEREF
  $A1E2  73                         ADD_qimm   ; inline operand = 3
  $A1E3  D3                         BYTE_DEREF
  $A1E4  8B 12                      BYTE_LOADR_imm1        +18
  $A1E6  B5                         MULT
  $A1E7  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $A1EA  BB                         ADD
  $A1EB  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $A1EE  BC                         SUB
  $A1EF  8B 12                      BYTE_LOADR_imm1        +18
  $A1F1  B8                         UDIV
  $A1F2  B3                         PUSHL
  $A1F3  E9 69 C1 02                CALL_abs_imm1          $C169 {native}, $02
  $A1F7  5B                         LOADR_qimm   ; inline operand = 11
  $A1F8  B5                         MULT
  $A1F9  8C C1 72                   LOADR_imm2             $72C1
  $A1FC  BB                         ADD
  $A1FD  29                         STORE_quick   ; inline operand = 9
  $A1FE  40                         LOADL_qimm   ; inline operand = 0
  $A1FF  2B                         STORE_quick   ; inline operand = 11
 >$A200  09                         LOADL_quick   ; inline operand = 9
  $A201  D3                         BYTE_DEREF
  $A202  D8 08 A2                   JUMPF_abs              $A208
  $A205  0A                         LOADL_quick   ; inline operand = 10
  $A206  D0                         INC
  $A207  2A                         STORE_quick   ; inline operand = 10
 >$A208  09                         LOADL_quick   ; inline operand = 9
  $A209  D0                         INC
  $A20A  29                         STORE_quick   ; inline operand = 9
  $A20B  0B                         LOADL_quick   ; inline operand = 11
  $A20C  D0                         INC
  $A20D  2B                         STORE_quick   ; inline operand = 11
  $A20E  0B                         LOADL_quick   ; inline operand = 11
  $A20F  5B                         LOADR_qimm   ; inline operand = 11
  $A210  C6                         UCMPLT
  $A211  D7 00 A2                   JUMPT_abs              $A200
  $A214  0A                         LOADL_quick   ; inline operand = 10
  $A215  CF                         RETURN

; ============================================================
; sub $A216   (frame_off=-14, body @ $A21B)
; ============================================================
  $A21B  8E A0 02                   PUSH_imm2              $02A0
  $A21E  8E 7C A7                   PUSH_imm2              $A77C
  $A221  8E F0 00                   PUSH_imm2              $00F0
  $A224  62                         PUSH_qimm   ; inline operand = 2
  $A225  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $A229  25                         STORE_quick   ; inline operand = 5
  $A22A  61                         PUSH_qimm   ; inline operand = 1
  $A22B  35                         PUSH_quick   ; inline operand = 5
  $A22C  60                         PUSH_qimm   ; inline operand = 0
  $A22D  8D 18                      BYTE_PUSH_imm1         +24
  $A22F  8D 1C                      BYTE_PUSH_imm1         +28
  $A231  63                         PUSH_qimm   ; inline operand = 3
  $A232  62                         PUSH_qimm   ; inline operand = 2
  $A233  8D 18                      BYTE_PUSH_imm1         +24
  $A235  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $A239  AC F2 D6                   CALL_abs               $D6F2 (fade_out) {bytecode}
  $A23C  61                         PUSH_qimm   ; inline operand = 1
  $A23D  61                         PUSH_qimm   ; inline operand = 1
  $A23E  61                         PUSH_qimm   ; inline operand = 1
  $A23F  E9 3F EE 06                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $06
  $A243  8E DE 00                   PUSH_imm2              $00DE
  $A246  8E 8B 00                   PUSH_imm2              $008B
  $A249  60                         PUSH_qimm   ; inline operand = 0
  $A24A  66                         PUSH_qimm   ; inline operand = 6
  $A24B  E9 3F EE 08                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $08
  $A24F  AC B9 CF                   CALL_abs               $CFB9 (clear_status_line) {bytecode}
  $A252  AC 15 CF                   CALL_abs               $CF15 (msgbox_de5c) {bytecode}
  $A255  43                         LOADL_qimm   ; inline operand = 3
  $A256  28                         STORE_quick   ; inline operand = 8
  $A257  45                         LOADL_qimm   ; inline operand = 5
  $A258  27                         STORE_quick   ; inline operand = 7
  $A259  0C                         LOADL_quick   ; inline operand = 12
  $A25A  8F 16                      BYTE_ADD_imm1          +22
  $A25C  B0                         DEREF
  $A25D  73                         ADD_qimm   ; inline operand = 3
  $A25E  D3                         BYTE_DEREF
  $A25F  8B 12                      BYTE_LOADR_imm1        +18
  $A261  B5                         MULT
  $A262  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $A265  BB                         ADD
  $A266  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $A269  BC                         SUB
  $A26A  8B 12                      BYTE_LOADR_imm1        +18
  $A26C  B8                         UDIV
  $A26D  B3                         PUSHL
  $A26E  E9 69 C1 02                CALL_abs_imm1          $C169 {native}, $02
  $A272  5B                         LOADR_qimm   ; inline operand = 11
  $A273  B5                         MULT
  $A274  8C C1 72                   LOADR_imm2             $72C1
  $A277  BB                         ADD
  $A278  2A                         STORE_quick   ; inline operand = 10
  $A279  8E E8 B6                   PUSH_imm2              $B6E8 (msg_c0years)
  $A27C  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
  $A280  40                         LOADL_qimm   ; inline operand = 0
  $A281  29                         STORE_quick   ; inline operand = 9
  $A282  26                         STORE_quick   ; inline operand = 6
  $A283  D6 10 A3                   JUMP_abs               $A310
 >$A286  09                         LOADL_quick   ; inline operand = 9
  $A287  8C 38 72                   LOADR_imm2             $7238
  $A28A  BB                         ADD
  $A28B  D3                         BYTE_DEREF
  $A28C  8C FF 00                   LOADR_imm2             $00FF
  $A28F  C1                         CMPNE
  $A290  D8 A3 A2                   JUMPF_abs              $A2A3
  $A293  09                         LOADL_quick   ; inline operand = 9
  $A294  8C 38 72                   LOADR_imm2             $7238
  $A297  BB                         ADD
  $A298  D3                         BYTE_DEREF
  $A299  8B 12                      BYTE_LOADR_imm1        +18
  $A29B  B5                         MULT
  $A29C  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $A29F  BB                         ADD
  $A2A0  D6 A4 A2                   JUMP_abs               $A2A4
 >$A2A3  40                         LOADL_qimm   ; inline operand = 0
 >$A2A4  2B                         STORE_quick   ; inline operand = 11
  $A2A5  0B                         LOADL_quick   ; inline operand = 11
  $A2A6  D8 0A A3                   JUMPF_abs              $A30A
  $A2A9  0A                         LOADL_quick   ; inline operand = 10
  $A2AA  D3                         BYTE_DEREF
  $A2AB  D8 0A A3                   JUMPF_abs              $A30A
  $A2AE  3B                         PUSH_quick   ; inline operand = 11
  $A2AF  06                         LOADL_quick   ; inline operand = 6
  $A2B0  51                         LOADR_qimm   ; inline operand = 1
  $A2B1  DA                         AND
  $A2B2  D2                         LSHIFT1
  $A2B3  B3                         PUSHL
  $A2B4  37                         PUSH_quick   ; inline operand = 7
  $A2B5  38                         PUSH_quick   ; inline operand = 8
  $A2B6  E9 0A D5 08                CALL_abs_imm1          $D50A (draw_char_tiles) {bytecode}, $08
  $A2BA  07                         LOADL_quick   ; inline operand = 7
  $A2BB  D0                         INC
  $A2BC  B3                         PUSHL
  $A2BD  08                         LOADL_quick   ; inline operand = 8
  $A2BE  7A                         ADD_qimm   ; inline operand = 10
  $A2BF  B3                         PUSHL
  $A2C0  E9 3A C4 04                CALL_abs_imm1          $C43A (set_cursor_xy) {bytecode}, $04
  $A2C4  0A                         LOADL_quick   ; inline operand = 10
  $A2C5  D3                         BYTE_DEREF
  $A2C6  B3                         PUSHL
  $A2C7  06                         LOADL_quick   ; inline operand = 6
  $A2C8  51                         LOADR_qimm   ; inline operand = 1
  $A2C9  DA                         AND
  $A2CA  D2                         LSHIFT1
  $A2CB  B3                         PUSHL
  $A2CC  8E F6 B6                   PUSH_imm2              $B6F6
  $A2CF  E9 87 C6 06                CALL_abs_imm1          $C687 (draw_format) {bytecode}, $06
  $A2D3  8E F3 00                   PUSH_imm2              $00F3
  $A2D6  09                         LOADL_quick   ; inline operand = 9
  $A2D7  8C CB A3                   LOADR_imm2             $A3CB
  $A2DA  BB                         ADD
  $A2DB  B3                         PUSHL
  $A2DC  09                         LOADL_quick   ; inline operand = 9
  $A2DD  8C BD A3                   LOADR_imm2             $A3BD
  $A2E0  BB                         ADD
  $A2E1  B3                         PUSHL
  $A2E2  61                         PUSH_qimm   ; inline operand = 1
  $A2E3  61                         PUSH_qimm   ; inline operand = 1
  $A2E4  37                         PUSH_quick   ; inline operand = 7
  $A2E5  08                         LOADL_quick   ; inline operand = 8
  $A2E6  7A                         ADD_qimm   ; inline operand = 10
  $A2E7  B3                         PUSHL
  $A2E8  68                         PUSH_qimm   ; inline operand = 8
  $A2E9  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $A2ED  43                         LOADL_qimm   ; inline operand = 3
  $A2EE  CD                         SWAP
  $A2EF  07                         LOADL_quick   ; inline operand = 7
  $A2F0  BB                         ADD
  $A2F1  27                         STORE_quick   ; inline operand = 7
  $A2F2  06                         LOADL_quick   ; inline operand = 6
  $A2F3  D0                         INC
  $A2F4  26                         STORE_quick   ; inline operand = 6
  $A2F5  07                         LOADL_quick   ; inline operand = 7
  $A2F6  8B 12                      BYTE_LOADR_imm1        +18
  $A2F8  C9                         UCMPGE
  $A2F9  D8 0A A3                   JUMPF_abs              $A30A
  $A2FC  41                         LOADL_qimm   ; inline operand = 1
  $A2FD  26                         STORE_quick   ; inline operand = 6
  $A2FE  8E FF B6                   PUSH_imm2              $B6FF (msg_c0years_b6ff)
  $A301  E9 B5 C7 02                CALL_abs_imm1          $C7B5 (render_text_2x) {bytecode}, $02
  $A305  89 11                      BYTE_LOADL_imm1        +17
  $A307  28                         STORE_quick   ; inline operand = 8
  $A308  45                         LOADL_qimm   ; inline operand = 5
  $A309  27                         STORE_quick   ; inline operand = 7
 >$A30A  0A                         LOADL_quick   ; inline operand = 10
  $A30B  D0                         INC
  $A30C  2A                         STORE_quick   ; inline operand = 10
  $A30D  09                         LOADL_quick   ; inline operand = 9
  $A30E  D0                         INC
  $A30F  29                         STORE_quick   ; inline operand = 9
 >$A310  09                         LOADL_quick   ; inline operand = 9
  $A311  5B                         LOADR_qimm   ; inline operand = 11
  $A312  C6                         UCMPLT
  $A313  D7 86 A2                   JUMPT_abs              $A286
  $A316  8E 0D B7                   PUSH_imm2              $B70D
  $A319  E9 B5 C7 02                CALL_abs_imm1          $C7B5 (render_text_2x) {bytecode}, $02
  $A31D  AC 7C D6                   CALL_abs               $D67C (fade_in) {bytecode}
  $A320  8D 17                      BYTE_PUSH_imm1         +23
  $A322  69                         PUSH_qimm   ; inline operand = 9
  $A323  E9 E9 82 04                CALL_abs_imm1          $82E9 {native}, $04
  $A327  AC F2 D6                   CALL_abs               $D6F2 (fade_out) {bytecode}
  $A32A  61                         PUSH_qimm   ; inline operand = 1
  $A32B  60                         PUSH_qimm   ; inline operand = 0
  $A32C  61                         PUSH_qimm   ; inline operand = 1
  $A32D  E9 3F EE 06                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $06
  $A331  61                         PUSH_qimm   ; inline operand = 1
  $A332  35                         PUSH_quick   ; inline operand = 5
  $A333  60                         PUSH_qimm   ; inline operand = 0
  $A334  8D 18                      BYTE_PUSH_imm1         +24
  $A336  8D 1C                      BYTE_PUSH_imm1         +28
  $A338  63                         PUSH_qimm   ; inline operand = 3
  $A339  62                         PUSH_qimm   ; inline operand = 2
  $A33A  68                         PUSH_qimm   ; inline operand = 8
  $A33B  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $A33F  35                         PUSH_quick   ; inline operand = 5
  $A340  8E 9B A7                   PUSH_imm2              $A79B
  $A343  8E F0 00                   PUSH_imm2              $00F0
  $A346  62                         PUSH_qimm   ; inline operand = 2
  $A347  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $A34B  AC 7C D6                   CALL_abs               $D67C (fade_in) {bytecode}
  $A34E  CF                         RETURN

; ============================================================
; sub $A34F   (frame_off=-18, body @ $A354)
; ============================================================
  $A354  0C                         LOADL_quick   ; inline operand = 12
  $A355  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $A358  BC                         SUB
  $A359  8B 12                      BYTE_LOADR_imm1        +18
  $A35B  B8                         UDIV
  $A35C  8B 18                      BYTE_LOADR_imm1        +24
  $A35E  B5                         MULT
  $A35F  8C 04 80                   LOADR_imm2             $8004
  $A362  BB                         ADD
  $A363  2B                         STORE_quick   ; inline operand = 11
  $A364  63                         PUSH_qimm   ; inline operand = 3
  $A365  DE F5 FF                   LEAL_far               $FFF5
  $A368  B3                         PUSHL
  $A369  0C                         LOADL_quick   ; inline operand = 12
  $A36A  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $A36D  BC                         SUB
  $A36E  8B 12                      BYTE_LOADR_imm1        +18
  $A370  B8                         UDIV
  $A371  8B 18                      BYTE_LOADR_imm1        +24
  $A373  B5                         MULT
  $A374  8C 18 80                   LOADR_imm2             $8018
  $A377  BB                         ADD
  $A378  B3                         PUSHL
  $A379  8E FB 00                   PUSH_imm2              $00FB
  $A37C  61                         PUSH_qimm   ; inline operand = 1
  $A37D  E9 DC F2 0A                CALL_abs_imm1          $F2DC (memcpy_banked) {native}, $0A
  $A381  DE F5 FF                   LEAL_far               $FFF5
  $A384  2A                         STORE_quick   ; inline operand = 10
  $A385  0C                         LOADL_quick   ; inline operand = 12
  $A386  77                         ADD_qimm   ; inline operand = 7
  $A387  29                         STORE_quick   ; inline operand = 9
  $A388  0C                         LOADL_quick   ; inline operand = 12
  $A389  7A                         ADD_qimm   ; inline operand = 10
  $A38A  28                         STORE_quick   ; inline operand = 8
  $A38B  8E DE 00                   PUSH_imm2              $00DE
  $A38E  8E 8B 00                   PUSH_imm2              $008B
  $A391  8D 11                      BYTE_PUSH_imm1         +17
  $A393  8D 1C                      BYTE_PUSH_imm1         +28
  $A395  63                         PUSH_qimm   ; inline operand = 3
  $A396  62                         PUSH_qimm   ; inline operand = 2
  $A397  67                         PUSH_qimm   ; inline operand = 7
  $A398  E9 3F EE 0E                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0E
  $A39C  60                         PUSH_qimm   ; inline operand = 0
  $A39D  60                         PUSH_qimm   ; inline operand = 0
  $A39E  8D 11                      BYTE_PUSH_imm1         +17
  $A3A0  8D 15                      BYTE_PUSH_imm1         +21
  $A3A2  63                         PUSH_qimm   ; inline operand = 3
  $A3A3  69                         PUSH_qimm   ; inline operand = 9
  $A3A4  67                         PUSH_qimm   ; inline operand = 7
  $A3A5  E9 3F EE 0E                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0E
  $A3A9  60                         PUSH_qimm   ; inline operand = 0
  $A3AA  8E E8 00                   PUSH_imm2              $00E8
  $A3AD  61                         PUSH_qimm   ; inline operand = 1
  $A3AE  8D 15                      BYTE_PUSH_imm1         +21
  $A3B0  69                         PUSH_qimm   ; inline operand = 9
  $A3B1  69                         PUSH_qimm   ; inline operand = 9
  $A3B2  67                         PUSH_qimm   ; inline operand = 7
  $A3B3  E9 3F EE 0E                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0E
  $A3B7  8E 12 B7                   PUSH_imm2              $B712
  $A3BA  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
  $A3BE  60                         PUSH_qimm   ; inline operand = 0
  $A3BF  8E E8 00                   PUSH_imm2              $00E8
  $A3C2  61                         PUSH_qimm   ; inline operand = 1
  $A3C3  6F                         PUSH_qimm   ; inline operand = 15
  $A3C4  63                         PUSH_qimm   ; inline operand = 3
  $A3C5  6F                         PUSH_qimm   ; inline operand = 15
  $A3C6  67                         PUSH_qimm   ; inline operand = 7
  $A3C7  E9 3F EE 0E                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0E
  $A3CB  8E 17 B7                   PUSH_imm2              $B717 (msg_name)
  $A3CE  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
  $A3D2  3C                         PUSH_quick   ; inline operand = 12
  $A3D3  E9 B8 D1 02                CALL_abs_imm1          $D1B8 (load_char_record) {bytecode}, $02
  $A3D7  B3                         PUSHL
  $A3D8  8E 20 B7                   PUSH_imm2              $B720
  $A3DB  E9 87 C6 04                CALL_abs_imm1          $C687 (draw_format) {bytecode}, $04
  $A3DF  60                         PUSH_qimm   ; inline operand = 0
  $A3E0  8E E8 00                   PUSH_imm2              $00E8
  $A3E3  61                         PUSH_qimm   ; inline operand = 1
  $A3E4  6F                         PUSH_qimm   ; inline operand = 15
  $A3E5  65                         PUSH_qimm   ; inline operand = 5
  $A3E6  6F                         PUSH_qimm   ; inline operand = 15
  $A3E7  67                         PUSH_qimm   ; inline operand = 7
  $A3E8  E9 3F EE 0E                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0E
  $A3EC  8E 29 B7                   PUSH_imm2              $B729 (msg_position)
  $A3EF  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
  $A3F3  3C                         PUSH_quick   ; inline operand = 12
  $A3F4  E9 0E 83 02                CALL_abs_imm1          $830E {native}, $02
  $A3F8  B3                         PUSHL
  $A3F9  8E 36 B7                   PUSH_imm2              $B736
  $A3FC  E9 87 C6 04                CALL_abs_imm1          $C687 (draw_format) {bytecode}, $04
  $A400  0C                         LOADL_quick   ; inline operand = 12
  $A401  8F 11                      BYTE_ADD_imm1          +17
  $A403  D3                         BYTE_DEREF
  $A404  8B 3F                      BYTE_LOADR_imm1        +63
  $A406  DA                         AND
  $A407  53                         LOADR_qimm   ; inline operand = 3
  $A408  C0                         CMPEQ
  $A409  D7 16 A4                   JUMPT_abs              $A416
  $A40C  0C                         LOADL_quick   ; inline operand = 12
  $A40D  8F 11                      BYTE_ADD_imm1          +17
  $A40F  D3                         BYTE_DEREF
  $A410  8B 3F                      BYTE_LOADR_imm1        +63
  $A412  DA                         AND
  $A413  D7 67 A4                   JUMPT_abs              $A467
 >$A416  0C                         LOADL_quick   ; inline operand = 12
  $A417  8F 11                      BYTE_ADD_imm1          +17
  $A419  D3                         BYTE_DEREF
  $A41A  8B 3F                      BYTE_LOADR_imm1        +63
  $A41C  DA                         AND
  $A41D  D8 BF A4                   JUMPF_abs              $A4BF
  $A420  0C                         LOADL_quick   ; inline operand = 12
  $A421  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $A424  BC                         SUB
  $A425  8B 12                      BYTE_LOADR_imm1        +18
  $A427  B8                         UDIV
  $A428  B3                         PUSHL
  $A429  E9 69 C1 02                CALL_abs_imm1          $C169 {native}, $02
  $A42D  D2                         LSHIFT1
  $A42E  8C 59 72                   LOADR_imm2             $7259
  $A431  BB                         ADD
  $A432  B0                         DEREF
  $A433  D8 43 A4                   JUMPF_abs              $A443
  $A436  67                         PUSH_qimm   ; inline operand = 7
  $A437  6F                         PUSH_qimm   ; inline operand = 15
  $A438  E9 FB C6 04                CALL_abs_imm1          $C6FB (set_cursor_clamped) {bytecode}, $04
  $A43C  8E 3D B7                   PUSH_imm2              $B73D (msg_c3imperial_edictc0)
  $A43F  E9 B5 C7 02                CALL_abs_imm1          $C7B5 (render_text_2x) {bytecode}, $02
 >$A443  8E F3 00                   PUSH_imm2              $00F3
  $A446  AA 84 B6                   PUSH_abs               $B684
  $A449  AA 66 B6                   PUSH_abs               $B666
  $A44C  62                         PUSH_qimm   ; inline operand = 2
  $A44D  62                         PUSH_qimm   ; inline operand = 2
  $A44E  6A                         PUSH_qimm   ; inline operand = 10
  $A44F  8D 17                      BYTE_PUSH_imm1         +23
  $A451  68                         PUSH_qimm   ; inline operand = 8
  $A452  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $A456  6A                         PUSH_qimm   ; inline operand = 10
  $A457  8D 1A                      BYTE_PUSH_imm1         +26
  $A459  E9 FB C6 04                CALL_abs_imm1          $C6FB (set_cursor_clamped) {bytecode}, $04
  $A45D  0C                         LOADL_quick   ; inline operand = 12
  $A45E  7E                         ADD_qimm   ; inline operand = 14
  $A45F  B0                         DEREF
  $A460  B3                         PUSHL
  $A461  8E 54 B7                   PUSH_imm2              $B754
  $A464  D6 BB A4                   JUMP_abs               $A4BB
 >$A467  0C                         LOADL_quick   ; inline operand = 12
  $A468  8F 11                      BYTE_ADD_imm1          +17
  $A46A  D3                         BYTE_DEREF
  $A46B  8C A0 00                   LOADR_imm2             $00A0
  $A46E  DA                         AND
  $A46F  8C A0 00                   LOADR_imm2             $00A0
  $A472  C0                         CMPEQ
  $A473  D7 BF A4                   JUMPT_abs              $A4BF
  $A476  60                         PUSH_qimm   ; inline operand = 0
  $A477  8E E8 00                   PUSH_imm2              $00E8
  $A47A  61                         PUSH_qimm   ; inline operand = 1
  $A47B  6F                         PUSH_qimm   ; inline operand = 15
  $A47C  67                         PUSH_qimm   ; inline operand = 7
  $A47D  6F                         PUSH_qimm   ; inline operand = 15
  $A47E  67                         PUSH_qimm   ; inline operand = 7
  $A47F  E9 3F EE 0E                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0E
  $A483  8E 58 B7                   PUSH_imm2              $B758 (msg_serves)
  $A486  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
  $A48A  0C                         LOADL_quick   ; inline operand = 12
  $A48B  73                         ADD_qimm   ; inline operand = 3
  $A48C  D3                         BYTE_DEREF
  $A48D  8B 12                      BYTE_LOADR_imm1        +18
  $A48F  B5                         MULT
  $A490  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $A493  BB                         ADD
  $A494  B3                         PUSHL
  $A495  E9 B8 D1 02                CALL_abs_imm1          $D1B8 (load_char_record) {bytecode}, $02
  $A499  B3                         PUSHL
  $A49A  8E 63 B7                   PUSH_imm2              $B763
  $A49D  E9 87 C6 04                CALL_abs_imm1          $C687 (draw_format) {bytecode}, $04
  $A4A1  8E F3 00                   PUSH_imm2              $00F3
  $A4A4  8E AC A5                   PUSH_imm2              $A5AC
  $A4A7  8E A8 A5                   PUSH_imm2              $A5A8
  $A4AA  62                         PUSH_qimm   ; inline operand = 2
  $A4AB  62                         PUSH_qimm   ; inline operand = 2
  $A4AC  6A                         PUSH_qimm   ; inline operand = 10
  $A4AD  8D 17                      BYTE_PUSH_imm1         +23
  $A4AF  68                         PUSH_qimm   ; inline operand = 8
  $A4B0  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $A4B4  0C                         LOADL_quick   ; inline operand = 12
  $A4B5  7D                         ADD_qimm   ; inline operand = 13
  $A4B6  D3                         BYTE_DEREF
  $A4B7  B3                         PUSHL
  $A4B8  8E 6C B7                   PUSH_imm2              $B76C
 >$A4BB  E9 82 CB 04                CALL_abs_imm1          $CB82 (draw_format_2x) {bytecode}, $04
 >$A4BF  0C                         LOADL_quick   ; inline operand = 12
  $A4C0  72                         ADD_qimm   ; inline operand = 2
  $A4C1  D3                         BYTE_DEREF
  $A4C2  B3                         PUSHL
  $A4C3  8E 74 B7                   PUSH_imm2              $B774 (msg_age)
  $A4C6  E9 82 CB 04                CALL_abs_imm1          $CB82 (draw_format_2x) {bytecode}, $04
  $A4CA  3C                         PUSH_quick   ; inline operand = 12
  $A4CB  63                         PUSH_qimm   ; inline operand = 3
  $A4CC  69                         PUSH_qimm   ; inline operand = 9
  $A4CD  8E E1 B3                   PUSH_imm2              $B3E1
  $A4D0  8E F0 00                   PUSH_imm2              $00F0
  $A4D3  62                         PUSH_qimm   ; inline operand = 2
  $A4D4  E9 18 C1 0C                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0C
  $A4D8  40                         LOADL_qimm   ; inline operand = 0
  $A4D9  25                         STORE_quick   ; inline operand = 5
 >$A4DA  05                         LOADL_quick   ; inline operand = 5
  $A4DB  54                         LOADR_qimm   ; inline operand = 4
  $A4DC  B6                         SDIV
  $A4DD  57                         LOADR_qimm   ; inline operand = 7
  $A4DE  B5                         MULT
  $A4DF  79                         ADD_qimm   ; inline operand = 9
  $A4E0  24                         STORE_quick   ; inline operand = 4
  $A4E1  05                         LOADL_quick   ; inline operand = 5
  $A4E2  54                         LOADR_qimm   ; inline operand = 4
  $A4E3  B9                         SMOD
  $A4E4  D2                         LSHIFT1
  $A4E5  7C                         ADD_qimm   ; inline operand = 12
  $A4E6  23                         STORE_quick   ; inline operand = 3
  $A4E7  8E F3 00                   PUSH_imm2              $00F3
  $A4EA  05                         LOADL_quick   ; inline operand = 5
  $A4EB  73                         ADD_qimm   ; inline operand = 3
  $A4EC  D2                         LSHIFT1
  $A4ED  8C 80 B6                   LOADR_imm2             $B680
  $A4F0  BB                         ADD
  $A4F1  B0                         DEREF
  $A4F2  B3                         PUSHL
  $A4F3  05                         LOADL_quick   ; inline operand = 5
  $A4F4  73                         ADD_qimm   ; inline operand = 3
  $A4F5  D2                         LSHIFT1
  $A4F6  8C 62 B6                   LOADR_imm2             $B662
  $A4F9  BB                         ADD
  $A4FA  B0                         DEREF
  $A4FB  B3                         PUSHL
  $A4FC  62                         PUSH_qimm   ; inline operand = 2
  $A4FD  62                         PUSH_qimm   ; inline operand = 2
  $A4FE  33                         PUSH_quick   ; inline operand = 3
  $A4FF  34                         PUSH_quick   ; inline operand = 4
  $A500  68                         PUSH_qimm   ; inline operand = 8
  $A501  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $A505  05                         LOADL_quick   ; inline operand = 5
  $A506  D0                         INC
  $A507  25                         STORE_quick   ; inline operand = 5
  $A508  05                         LOADL_quick   ; inline operand = 5
  $A509  5C                         LOADR_qimm   ; inline operand = 12
  $A50A  C2                         SCMPLT
  $A50B  D7 DA A4                   JUMPT_abs              $A4DA
  $A50E  0A                         LOADL_quick   ; inline operand = 10
  $A50F  72                         ADD_qimm   ; inline operand = 2
  $A510  D3                         BYTE_DEREF
  $A511  B3                         PUSHL
  $A512  0A                         LOADL_quick   ; inline operand = 10
  $A513  D0                         INC
  $A514  D3                         BYTE_DEREF
  $A515  B3                         PUSHL
  $A516  0A                         LOADL_quick   ; inline operand = 10
  $A517  D3                         BYTE_DEREF
  $A518  B3                         PUSHL
  $A519  0C                         LOADL_quick   ; inline operand = 12
  $A51A  8F 10                      BYTE_ADD_imm1          +16
  $A51C  D3                         BYTE_DEREF
  $A51D  B3                         PUSHL
  $A51E  09                         LOADL_quick   ; inline operand = 9
  $A51F  72                         ADD_qimm   ; inline operand = 2
  $A520  D3                         BYTE_DEREF
  $A521  B3                         PUSHL
  $A522  09                         LOADL_quick   ; inline operand = 9
  $A523  D0                         INC
  $A524  D3                         BYTE_DEREF
  $A525  B3                         PUSHL
  $A526  09                         LOADL_quick   ; inline operand = 9
  $A527  D3                         BYTE_DEREF
  $A528  B3                         PUSHL
  $A529  0C                         LOADL_quick   ; inline operand = 12
  $A52A  75                         ADD_qimm   ; inline operand = 5
  $A52B  D3                         BYTE_DEREF
  $A52C  B3                         PUSHL
  $A52D  8E 7F B7                   PUSH_imm2              $B77F
  $A530  E9 82 CB 12                CALL_abs_imm1          $CB82 (draw_format_2x) {bytecode}, $12
  $A534  0C                         LOADL_quick   ; inline operand = 12
  $A535  76                         ADD_qimm   ; inline operand = 6
  $A536  D3                         BYTE_DEREF
  $A537  B3                         PUSHL
  $A538  8E B2 B7                   PUSH_imm2              $B7B2
  $A53B  E9 82 CB 04                CALL_abs_imm1          $CB82 (draw_format_2x) {bytecode}, $04
  $A53F  09                         LOADL_quick   ; inline operand = 9
  $A540  D3                         BYTE_DEREF
  $A541  8B 64                      BYTE_LOADR_imm1        +100
  $A543  C9                         UCMPGE
  $A544  D8 50 A5                   JUMPF_abs              $A550
  $A547  8E C5 B7                   PUSH_imm2              $B7C5
  $A54A  8E BF B7                   PUSH_imm2              $B7BF
  $A54D  D6 56 A5                   JUMP_abs               $A556
 >$A550  08                         LOADL_quick   ; inline operand = 8
  $A551  D3                         BYTE_DEREF
  $A552  B3                         PUSHL
  $A553  8E C9 B7                   PUSH_imm2              $B7C9
 >$A556  E9 82 CB 04                CALL_abs_imm1          $CB82 (draw_format_2x) {bytecode}, $04
  $A55A  09                         LOADL_quick   ; inline operand = 9
  $A55B  D0                         INC
  $A55C  D3                         BYTE_DEREF
  $A55D  8B 64                      BYTE_LOADR_imm1        +100
  $A55F  C9                         UCMPGE
  $A560  D8 6C A5                   JUMPF_abs              $A56C
  $A563  8E D5 B7                   PUSH_imm2              $B7D5
  $A566  8E CF B7                   PUSH_imm2              $B7CF
  $A569  D6 73 A5                   JUMP_abs               $A573
 >$A56C  08                         LOADL_quick   ; inline operand = 8
  $A56D  D0                         INC
  $A56E  D3                         BYTE_DEREF
  $A56F  B3                         PUSHL
  $A570  8E D9 B7                   PUSH_imm2              $B7D9
 >$A573  E9 82 CB 04                CALL_abs_imm1          $CB82 (draw_format_2x) {bytecode}, $04
  $A577  09                         LOADL_quick   ; inline operand = 9
  $A578  72                         ADD_qimm   ; inline operand = 2
  $A579  D3                         BYTE_DEREF
  $A57A  8B 64                      BYTE_LOADR_imm1        +100
  $A57C  C9                         UCMPGE
  $A57D  D8 89 A5                   JUMPF_abs              $A589
  $A580  8E E5 B7                   PUSH_imm2              $B7E5
  $A583  8E DF B7                   PUSH_imm2              $B7DF
  $A586  D6 90 A5                   JUMP_abs               $A590
 >$A589  08                         LOADL_quick   ; inline operand = 8
  $A58A  72                         ADD_qimm   ; inline operand = 2
  $A58B  D3                         BYTE_DEREF
  $A58C  B3                         PUSHL
  $A58D  8E E9 B7                   PUSH_imm2              $B7E9
 >$A590  E9 82 CB 04                CALL_abs_imm1          $CB82 (draw_format_2x) {bytecode}, $04
  $A594  3C                         PUSH_quick   ; inline operand = 12
  $A595  E9 79 85 02                CALL_abs_imm1          $8579 {native}, $02
  $A599  CF                         RETURN

; ============================================================
; sub $A59A   (frame_off=-5, body @ $A59F)
; ============================================================
  $A59F  0C                         LOADL_quick   ; inline operand = 12
  $A5A0  7F                         ADD_qimm   ; inline operand = 15
  $A5A1  2B                         STORE_quick   ; inline operand = 11
  $A5A2  3C                         PUSH_quick   ; inline operand = 12
  $A5A3  8E 29 A0                   PUSH_imm2              $A029
  $A5A6  8E F0 00                   PUSH_imm2              $00F0
  $A5A9  62                         PUSH_qimm   ; inline operand = 2
  $A5AA  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $A5AE  A2 FD FF                   BYTE_STORE_far         $FFFD
  $A5B1  0C                         LOADL_quick   ; inline operand = 12
  $A5B2  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $A5B5  BC                         SUB
  $A5B6  8B 18                      BYTE_LOADR_imm1        +24
  $A5B8  B8                         UDIV
  $A5B9  D0                         INC
  $A5BA  85 FB                      STORE_near             $FB
  $A5BC  3E                         PUSH_quick   ; inline operand = 14
  $A5BD  3D                         PUSH_quick   ; inline operand = 13
  $A5BE  E9 FB C6 04                CALL_abs_imm1          $C6FB (set_cursor_clamped) {bytecode}, $04
  $A5C2  0F                         LOADL_quick   ; inline operand = 15
  $A5C3  D9 03 00 00 00 D4 A5 01 00 FF A5 02 ... SWITCH_noncontig       count=3   ; .table 3 (key,target) + default (noncontiguous); SWITCH 0=>$A5D4 1=>$A5FF 2=>$A62E default=>$A5FE
 >$A5D4  0B                         LOADL_quick   ; inline operand = 11
  $A5D5  73                         ADD_qimm   ; inline operand = 3
  $A5D6  D3                         BYTE_DEREF
  $A5D7  B3                         PUSHL
  $A5D8  3C                         PUSH_quick   ; inline operand = 12
  $A5D9  8E 03 A0                   PUSH_imm2              $A003 (cmd_dispatch)
  $A5DC  8E F0 00                   PUSH_imm2              $00F0
  $A5DF  62                         PUSH_qimm   ; inline operand = 2
  $A5E0  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $A5E4  B3                         PUSHL
  $A5E5  0C                         LOADL_quick   ; inline operand = 12
  $A5E6  7C                         ADD_qimm   ; inline operand = 12
  $A5E7  B0                         DEREF
  $A5E8  B3                         PUSHL
  $A5E9  0C                         LOADL_quick   ; inline operand = 12
  $A5EA  7A                         ADD_qimm   ; inline operand = 10
  $A5EB  B0                         DEREF
  $A5EC  B3                         PUSHL
  $A5ED  0C                         LOADL_quick   ; inline operand = 12
  $A5EE  78                         ADD_qimm   ; inline operand = 8
  $A5EF  B0                         DEREF
  $A5F0  B3                         PUSHL
  $A5F1  0C                         LOADL_quick   ; inline operand = 12
  $A5F2  76                         ADD_qimm   ; inline operand = 6
  $A5F3  B0                         DEREF
  $A5F4  B3                         PUSHL
  $A5F5  87 FB                      PUSH_near              $FB
  $A5F7  8E EF B7                   PUSH_imm2              $B7EF
 >$A5FA  E9 82 CB 10                CALL_abs_imm1          $CB82 (draw_format_2x) {bytecode}, $10
 >$A5FE  CF                         RETURN
 >$A5FF  3C                         PUSH_quick   ; inline operand = 12
  $A600  E9 B0 D0 02                CALL_abs_imm1          $D0B0 (count_list_next2) {bytecode}, $02
  $A604  B3                         PUSHL
  $A605  0B                         LOADL_quick   ; inline operand = 11
  $A606  72                         ADD_qimm   ; inline operand = 2
  $A607  D3                         BYTE_DEREF
  $A608  B3                         PUSHL
  $A609  0B                         LOADL_quick   ; inline operand = 11
  $A60A  D0                         INC
  $A60B  D3                         BYTE_DEREF
  $A60C  B3                         PUSHL
  $A60D  0B                         LOADL_quick   ; inline operand = 11
  $A60E  D3                         BYTE_DEREF
  $A60F  B3                         PUSHL
  $A610  8E 25 B8                   PUSH_imm2              $B825
  $A613  87 FB                      PUSH_near              $FB
  $A615  8E 0C B8                   PUSH_imm2              $B80C
  $A618  E9 82 CB 0E                CALL_abs_imm1          $CB82 (draw_format_2x) {bytecode}, $0E
  $A61C  0C                         LOADL_quick   ; inline operand = 12
  $A61D  8F 16                      BYTE_ADD_imm1          +22
  $A61F  B0                         DEREF
  $A620  B3                         PUSHL
  $A621  A5 A7 79                   BYTE_LOADL_abs         $79A7 (text_color)
  $A624  B3                         PUSHL
  $A625  3E                         PUSH_quick   ; inline operand = 14
  $A626  65                         PUSH_qimm   ; inline operand = 5
  $A627  E9 0A D5 08                CALL_abs_imm1          $D50A (draw_char_tiles) {bytecode}, $08
  $A62B  D6 FE A5                   JUMP_abs               $A5FE
 >$A62E  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $A631  52                         LOADR_qimm   ; inline operand = 2
  $A632  DA                         AND
  $A633  D8 3C A6                   JUMPF_abs              $A63C
  $A636  8A 48 B8                   LOADL_imm2             $B848
  $A639  D6 3F A6                   JUMP_abs               $A63F
 >$A63C  8A 4A B8                   LOADL_imm2             $B84A
 >$A63F  B3                         PUSHL
  $A640  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $A643  51                         LOADR_qimm   ; inline operand = 1
  $A644  DA                         AND
  $A645  D8 4E A6                   JUMPF_abs              $A64E
  $A648  8A 44 B8                   LOADL_imm2             $B844
  $A64B  D6 51 A6                   JUMP_abs               $A651
 >$A64E  8A 46 B8                   LOADL_imm2             $B846
 >$A651  B3                         PUSHL
  $A652  0C                         LOADL_quick   ; inline operand = 12
  $A653  8F 14                      BYTE_ADD_imm1          +20
  $A655  D3                         BYTE_DEREF
  $A656  B3                         PUSHL
  $A657  0C                         LOADL_quick   ; inline operand = 12
  $A658  8F 13                      BYTE_ADD_imm1          +19
  $A65A  D3                         BYTE_DEREF
  $A65B  B3                         PUSHL
  $A65C  3C                         PUSH_quick   ; inline operand = 12
  $A65D  E9 35 D0 02                CALL_abs_imm1          $D035 (list_sum_field16) {bytecode}, $02
  $A661  B3                         PUSHL
  $A662  3C                         PUSH_quick   ; inline operand = 12
  $A663  E9 14 D0 02                CALL_abs_imm1          $D014 (list_count) {bytecode}, $02
  $A667  B3                         PUSHL
  $A668  87 FB                      PUSH_near              $FB
  $A66A  8E 26 B8                   PUSH_imm2              $B826
  $A66D  D6 FA A5                   JUMP_abs               $A5FA

; ============================================================
; sub $A670   (frame_off=-14, body @ $A675)
; ============================================================
  $A675  0C                         LOADL_quick   ; inline operand = 12
  $A676  8F 11                      BYTE_ADD_imm1          +17
  $A678  D3                         BYTE_DEREF
  $A679  8B 3F                      BYTE_LOADR_imm1        +63
  $A67B  DA                         AND
  $A67C  53                         LOADR_qimm   ; inline operand = 3
  $A67D  C0                         CMPEQ
  $A67E  D7 9E A6                   JUMPT_abs              $A69E
  $A681  0C                         LOADL_quick   ; inline operand = 12
  $A682  8F 11                      BYTE_ADD_imm1          +17
  $A684  D3                         BYTE_DEREF
  $A685  8B 3F                      BYTE_LOADR_imm1        +63
  $A687  DA                         AND
  $A688  D8 9E A6                   JUMPF_abs              $A69E
  $A68B  0C                         LOADL_quick   ; inline operand = 12
  $A68C  8F 11                      BYTE_ADD_imm1          +17
  $A68E  D3                         BYTE_DEREF
  $A68F  8C A0 00                   LOADR_imm2             $00A0
  $A692  DA                         AND
  $A693  8C A0 00                   LOADR_imm2             $00A0
  $A696  C0                         CMPEQ
  $A697  D7 9E A6                   JUMPT_abs              $A69E
  $A69A  40                         LOADL_qimm   ; inline operand = 0
  $A69B  D6 9F A6                   JUMP_abs               $A69F
 >$A69E  41                         LOADL_qimm   ; inline operand = 1
 >$A69F  27                         STORE_quick   ; inline operand = 7
  $A6A0  61                         PUSH_qimm   ; inline operand = 1
  $A6A1  DE F2 FF                   LEAL_far               $FFF2
  $A6A4  B3                         PUSHL
  $A6A5  0C                         LOADL_quick   ; inline operand = 12
  $A6A6  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $A6A9  BC                         SUB
  $A6AA  8B 12                      BYTE_LOADR_imm1        +18
  $A6AC  B8                         UDIV
  $A6AD  8B 18                      BYTE_LOADR_imm1        +24
  $A6AF  B5                         MULT
  $A6B0  8C 17 80                   LOADR_imm2             $8017
  $A6B3  BB                         ADD
  $A6B4  B3                         PUSHL
  $A6B5  8E FB 00                   PUSH_imm2              $00FB
  $A6B8  61                         PUSH_qimm   ; inline operand = 1
  $A6B9  E9 DC F2 0A                CALL_abs_imm1          $F2DC (memcpy_banked) {native}, $0A
  $A6BD  A0 F2 FF                   BYTE_LOADL_far         $FFF2
  $A6C0  8C 80 00                   LOADR_imm2             $0080
  $A6C3  DA                         AND
  $A6C4  D8 CD A6                   JUMPF_abs              $A6CD
  $A6C7  8A 4C B8                   LOADL_imm2             $B84C
  $A6CA  D6 D0 A6                   JUMP_abs               $A6D0
 >$A6CD  8A 4E B8                   LOADL_imm2             $B84E
 >$A6D0  2B                         STORE_quick   ; inline operand = 11
  $A6D1  63                         PUSH_qimm   ; inline operand = 3
  $A6D2  DE F3 FF                   LEAL_far               $FFF3
  $A6D5  B3                         PUSHL
  $A6D6  0C                         LOADL_quick   ; inline operand = 12
  $A6D7  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $A6DA  BC                         SUB
  $A6DB  8B 12                      BYTE_LOADR_imm1        +18
  $A6DD  B8                         UDIV
  $A6DE  8B 18                      BYTE_LOADR_imm1        +24
  $A6E0  B5                         MULT
  $A6E1  8C 18 80                   LOADR_imm2             $8018
  $A6E4  BB                         ADD
  $A6E5  B3                         PUSHL
  $A6E6  8E FB 00                   PUSH_imm2              $00FB
  $A6E9  61                         PUSH_qimm   ; inline operand = 1
  $A6EA  E9 DC F2 0A                CALL_abs_imm1          $F2DC (memcpy_banked) {native}, $0A
  $A6EE  DE F3 FF                   LEAL_far               $FFF3
  $A6F1  29                         STORE_quick   ; inline operand = 9
  $A6F2  0C                         LOADL_quick   ; inline operand = 12
  $A6F3  77                         ADD_qimm   ; inline operand = 7
  $A6F4  28                         STORE_quick   ; inline operand = 8
  $A6F5  3E                         PUSH_quick   ; inline operand = 14
  $A6F6  3D                         PUSH_quick   ; inline operand = 13
  $A6F7  E9 FB C6 04                CALL_abs_imm1          $C6FB (set_cursor_clamped) {bytecode}, $04
  $A6FB  0F                         LOADL_quick   ; inline operand = 15
  $A6FC  D5 00 00 04 00 33 A7 0B A7 71 A7 B0 ... SWITCH_contig          limit=4   ; .table 4 word targets (contiguous); SWITCH 0=>$A70B 1=>$A771 2=>$A7B0 3=>$A7C4 default=>$A733
 >$A70B  3B                         PUSH_quick   ; inline operand = 11
  $A70C  0C                         LOADL_quick   ; inline operand = 12
  $A70D  72                         ADD_qimm   ; inline operand = 2
  $A70E  D3                         BYTE_DEREF
  $A70F  B3                         PUSHL
  $A710  8E 64 B8                   PUSH_imm2              $B864
  $A713  8E 63 B8                   PUSH_imm2              $B863
  $A716  8E 50 B8                   PUSH_imm2              $B850
  $A719  E9 82 CB 0A                CALL_abs_imm1          $CB82 (draw_format_2x) {bytecode}, $0A
  $A71D  3C                         PUSH_quick   ; inline operand = 12
  $A71E  A5 A7 79                   BYTE_LOADL_abs         $79A7 (text_color)
  $A721  B3                         PUSHL
  $A722  3E                         PUSH_quick   ; inline operand = 14
  $A723  62                         PUSH_qimm   ; inline operand = 2
  $A724  E9 0A D5 08                CALL_abs_imm1          $D50A (draw_char_tiles) {bytecode}, $08
  $A728  3C                         PUSH_quick   ; inline operand = 12
  $A729  A5 A7 79                   BYTE_LOADL_abs         $79A7 (text_color)
  $A72C  B3                         PUSHL
  $A72D  3E                         PUSH_quick   ; inline operand = 14
  $A72E  6C                         PUSH_qimm   ; inline operand = 12
  $A72F  E9 35 D5 08                CALL_abs_imm1          $D535 (draw_officer_icon) {bytecode}, $08
 >$A733  0F                         LOADL_quick   ; inline operand = 15
  $A734  D8 70 A7                   JUMPF_abs              $A770
  $A737  0C                         LOADL_quick   ; inline operand = 12
  $A738  8F 11                      BYTE_ADD_imm1          +17
  $A73A  D3                         BYTE_DEREF
  $A73B  8B 40                      BYTE_LOADR_imm1        +64
  $A73D  DA                         AND
  $A73E  D8 54 A7                   JUMPF_abs              $A754
  $A741  8E F3 00                   PUSH_imm2              $00F3
  $A744  8E 3C A5                   PUSH_imm2              $A53C
  $A747  8E 38 A5                   PUSH_imm2              $A538
  $A74A  62                         PUSH_qimm   ; inline operand = 2
  $A74B  62                         PUSH_qimm   ; inline operand = 2
  $A74C  3E                         PUSH_quick   ; inline operand = 14
  $A74D  8D 18                      BYTE_PUSH_imm1         +24
  $A74F  68                         PUSH_qimm   ; inline operand = 8
  $A750  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
 >$A754  A0 F2 FF                   BYTE_LOADL_far         $FFF2
  $A757  8B 40                      BYTE_LOADR_imm1        +64
  $A759  DA                         AND
  $A75A  D8 70 A7                   JUMPF_abs              $A770
  $A75D  8E F3 00                   PUSH_imm2              $00F3
  $A760  8E 44 A5                   PUSH_imm2              $A544
  $A763  8E 40 A5                   PUSH_imm2              $A540
  $A766  62                         PUSH_qimm   ; inline operand = 2
  $A767  62                         PUSH_qimm   ; inline operand = 2
  $A768  3E                         PUSH_quick   ; inline operand = 14
  $A769  8D 1B                      BYTE_PUSH_imm1         +27
  $A76B  68                         PUSH_qimm   ; inline operand = 8
  $A76C  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
 >$A770  CF                         RETURN
 >$A771  07                         LOADL_quick   ; inline operand = 7
  $A772  D8 8B A7                   JUMPF_abs              $A78B
  $A775  0C                         LOADL_quick   ; inline operand = 12
  $A776  75                         ADD_qimm   ; inline operand = 5
  $A777  D3                         BYTE_DEREF
  $A778  B3                         PUSHL
  $A779  0C                         LOADL_quick   ; inline operand = 12
  $A77A  8F 10                      BYTE_ADD_imm1          +16
  $A77C  D3                         BYTE_DEREF
  $A77D  B3                         PUSHL
  $A77E  8E 76 B8                   PUSH_imm2              $B876
  $A781  8E 65 B8                   PUSH_imm2              $B865
  $A784  E9 82 CB 08                CALL_abs_imm1          $CB82 (draw_format_2x) {bytecode}, $08
  $A788  D6 A2 A7                   JUMP_abs               $A7A2
 >$A78B  0C                         LOADL_quick   ; inline operand = 12
  $A78C  75                         ADD_qimm   ; inline operand = 5
  $A78D  D3                         BYTE_DEREF
  $A78E  B3                         PUSHL
  $A78F  0C                         LOADL_quick   ; inline operand = 12
  $A790  8F 10                      BYTE_ADD_imm1          +16
  $A792  D3                         BYTE_DEREF
  $A793  B3                         PUSHL
  $A794  0C                         LOADL_quick   ; inline operand = 12
  $A795  7D                         ADD_qimm   ; inline operand = 13
  $A796  D3                         BYTE_DEREF
  $A797  B3                         PUSHL
  $A798  8E 88 B8                   PUSH_imm2              $B888
  $A79B  8E 77 B8                   PUSH_imm2              $B877
 >$A79E  E9 82 CB 0A                CALL_abs_imm1          $CB82 (draw_format_2x) {bytecode}, $0A
 >$A7A2  3C                         PUSH_quick   ; inline operand = 12
  $A7A3  A5 A7 79                   BYTE_LOADL_abs         $79A7 (text_color)
  $A7A6  B3                         PUSHL
  $A7A7  3E                         PUSH_quick   ; inline operand = 14
  $A7A8  62                         PUSH_qimm   ; inline operand = 2
  $A7A9  E9 0A D5 08                CALL_abs_imm1          $D50A (draw_char_tiles) {bytecode}, $08
  $A7AD  D6 33 A7                   JUMP_abs               $A733
 >$A7B0  08                         LOADL_quick   ; inline operand = 8
  $A7B1  72                         ADD_qimm   ; inline operand = 2
  $A7B2  D3                         BYTE_DEREF
  $A7B3  B3                         PUSHL
  $A7B4  08                         LOADL_quick   ; inline operand = 8
  $A7B5  D0                         INC
  $A7B6  D3                         BYTE_DEREF
  $A7B7  B3                         PUSHL
  $A7B8  08                         LOADL_quick   ; inline operand = 8
  $A7B9  D3                         BYTE_DEREF
  $A7BA  B3                         PUSHL
  $A7BB  8E 9A B8                   PUSH_imm2              $B89A
  $A7BE  8E 89 B8                   PUSH_imm2              $B889
  $A7C1  D6 9E A7                   JUMP_abs               $A79E
 >$A7C4  09                         LOADL_quick   ; inline operand = 9
  $A7C5  72                         ADD_qimm   ; inline operand = 2
  $A7C6  D3                         BYTE_DEREF
  $A7C7  B3                         PUSHL
  $A7C8  09                         LOADL_quick   ; inline operand = 9
  $A7C9  D0                         INC
  $A7CA  D3                         BYTE_DEREF
  $A7CB  B3                         PUSHL
  $A7CC  09                         LOADL_quick   ; inline operand = 9
  $A7CD  D3                         BYTE_DEREF
  $A7CE  B3                         PUSHL
  $A7CF  8E AC B8                   PUSH_imm2              $B8AC
  $A7D2  8E 9B B8                   PUSH_imm2              $B89B
  $A7D5  D6 9E A7                   JUMP_abs               $A79E

; ============================================================
; sub $A7D8   (frame_off=+0, body @ $A7DD)
; ============================================================
  $A7DD  62                         PUSH_qimm   ; inline operand = 2
  $A7DE  64                         PUSH_qimm   ; inline operand = 4
  $A7DF  E9 3F EE 04                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $04
  $A7E3  B3                         PUSHL
  $A7E4  8E B5 B6                   PUSH_imm2              $B6B5
  $A7E7  8E 9E B6                   PUSH_imm2              $B69E
  $A7EA  8D 17                      BYTE_PUSH_imm1         +23
  $A7EC  61                         PUSH_qimm   ; inline operand = 1
  $A7ED  63                         PUSH_qimm   ; inline operand = 3
  $A7EE  3C                         PUSH_quick   ; inline operand = 12
  $A7EF  68                         PUSH_qimm   ; inline operand = 8
  $A7F0  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $A7F4  CF                         RETURN

; ============================================================
; sub $A7F5   (frame_off=-126, body @ $A7FA)
; ============================================================
  $A7FA  40                         LOADL_qimm   ; inline operand = 0
  $A7FB  85 90                      STORE_near             $90
  $A7FD  40                         LOADL_qimm   ; inline operand = 0
  $A7FE  85 8E                      STORE_near             $8E
  $A800  0D                         LOADL_quick   ; inline operand = 13
  $A801  D8 08 A8                   JUMPF_abs              $A808
  $A804  42                         LOADL_qimm   ; inline operand = 2
  $A805  D6 09 A8                   JUMP_abs               $A809
 >$A808  43                         LOADL_qimm   ; inline operand = 3
 >$A809  85 8C                      STORE_near             $8C
  $A80B  40                         LOADL_qimm   ; inline operand = 0
  $A80C  85 8A                      STORE_near             $8A
  $A80E  8A 47 79                   LOADL_imm2             $7947 (officer_list_buf)
  $A811  85 9A                      STORE_near             $9A
  $A813  DE 9E FF                   LEAL_far               $FF9E
  $A816  85 9C                      STORE_near             $9C
  $A818  0D                         LOADL_quick   ; inline operand = 13
  $A819  D8 26 A8                   JUMPF_abs              $A826
  $A81C  3C                         PUSH_quick   ; inline operand = 12
  $A81D  87 9C                      PUSH_near              $9C
  $A81F  E9 50 8A 04                CALL_abs_imm1          $8A50 {native}, $04
  $A823  D6 2E A8                   JUMP_abs               $A82E
 >$A826  3E                         PUSH_quick   ; inline operand = 14
  $A827  87 9A                      PUSH_near              $9A
  $A829  3C                         PUSH_quick   ; inline operand = 12
  $A82A  E9 5B D4 06                CALL_abs_imm1          $D45B (build_officer_list) {bytecode}, $06
 >$A82E  85 96                      STORE_near             $96
  $A830  81 96                      LOADL_near             $96
  $A832  50                         LOADR_qimm   ; inline operand = 0
  $A833  C7                         UCMPLE
  $A834  D8 39 A8                   JUMPF_abs              $A839
  $A837  40                         LOADL_qimm   ; inline operand = 0
  $A838  CF                         RETURN
 >$A839  81 96                      LOADL_near             $96
  $A83B  D1                         DEC
  $A83C  5A                         LOADR_qimm   ; inline operand = 10
  $A83D  B8                         UDIV
  $A83E  85 88                      STORE_near             $88
  $A840  8E C0 03                   PUSH_imm2              $03C0
  $A843  8E 7C A7                   PUSH_imm2              $A77C
  $A846  8E F0 00                   PUSH_imm2              $00F0
  $A849  62                         PUSH_qimm   ; inline operand = 2
  $A84A  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $A84E  85 82                      STORE_near             $82
  $A850  61                         PUSH_qimm   ; inline operand = 1
  $A851  87 82                      PUSH_near              $82
  $A853  60                         PUSH_qimm   ; inline operand = 0
  $A854  8D 1E                      BYTE_PUSH_imm1         +30
  $A856  8D 20                      BYTE_PUSH_imm1         +32
  $A858  60                         PUSH_qimm   ; inline operand = 0
  $A859  60                         PUSH_qimm   ; inline operand = 0
  $A85A  8D 18                      BYTE_PUSH_imm1         +24
  $A85C  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $A860  62                         PUSH_qimm   ; inline operand = 2
  $A861  64                         PUSH_qimm   ; inline operand = 4
  $A862  E9 3F EE 04                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $04
  $A866  85 84                      STORE_near             $84
  $A868  AC F2 D6                   CALL_abs               $D6F2 (fade_out) {bytecode}
  $A86B  64                         PUSH_qimm   ; inline operand = 4
  $A86C  8E EE 79                   PUSH_imm2              $79EE
  $A86F  8E 5E B6                   PUSH_imm2              $B65E
  $A872  E9 CD E2 06                CALL_abs_imm1          $E2CD (memmove) {bytecode}, $06
  $A876  61                         PUSH_qimm   ; inline operand = 1
  $A877  61                         PUSH_qimm   ; inline operand = 1
  $A878  61                         PUSH_qimm   ; inline operand = 1
  $A879  E9 3F EE 06                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $06
  $A87D  AC 29 D6                   CALL_abs               $D629 (clear_nametable) {bytecode}
 >$A880  AC F2 D6                   CALL_abs               $D6F2 (fade_out) {bytecode}
  $A883  8E DE 00                   PUSH_imm2              $00DE
  $A886  8E 8B 00                   PUSH_imm2              $008B
  $A889  60                         PUSH_qimm   ; inline operand = 0
  $A88A  66                         PUSH_qimm   ; inline operand = 6
  $A88B  E9 3F EE 08                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $08
  $A88F  60                         PUSH_qimm   ; inline operand = 0
  $A890  60                         PUSH_qimm   ; inline operand = 0
  $A891  8D 18                      BYTE_PUSH_imm1         +24
  $A893  8D 1C                      BYTE_PUSH_imm1         +28
  $A895  63                         PUSH_qimm   ; inline operand = 3
  $A896  62                         PUSH_qimm   ; inline operand = 2
  $A897  67                         PUSH_qimm   ; inline operand = 7
  $A898  E9 3F EE 0E                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0E
  $A89C  87 84                      PUSH_near              $84
  $A89E  60                         PUSH_qimm   ; inline operand = 0
  $A89F  8E CC B6                   PUSH_imm2              $B6CC
  $A8A2  61                         PUSH_qimm   ; inline operand = 1
  $A8A3  8D 1C                      BYTE_PUSH_imm1         +28
  $A8A5  8D 19                      BYTE_PUSH_imm1         +25
  $A8A7  62                         PUSH_qimm   ; inline operand = 2
  $A8A8  68                         PUSH_qimm   ; inline operand = 8
  $A8A9  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $A8AD  63                         PUSH_qimm   ; inline operand = 3
  $A8AE  62                         PUSH_qimm   ; inline operand = 2
  $A8AF  E9 3A C4 04                CALL_abs_imm1          $C43A (set_cursor_xy) {bytecode}, $04
  $A8B3  8E AD B8                   PUSH_imm2              $B8AD
  $A8B6  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
  $A8BA  0D                         LOADL_quick   ; inline operand = 13
  $A8BB  D8 F4 A8                   JUMPF_abs              $A8F4
  $A8BE  81 8E                      LOADL_near             $8E
  $A8C0  D9 03 00 00 00 D1 A8 01 00 E8 A8 02 ... SWITCH_noncontig       count=3   ; .table 3 (key,target) + default (noncontiguous); SWITCH 0=>$A8D1 1=>$A8E8 2=>$A8EE default=>$A8D8
 >$A8D1  8E B5 B8                   PUSH_imm2              $B8B5 (msg_no_gold_food_met_fur)
 >$A8D4  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
 >$A8D8  DE 9E FF                   LEAL_far               $FF9E
  $A8DB  B3                         PUSHL
  $A8DC  81 8A                      LOADL_near             $8A
  $A8DE  8B 14                      BYTE_LOADR_imm1        +20
  $A8E0  B5                         MULT
  $A8E1  B4                         POPR
  $A8E2  BB                         ADD
  $A8E3  85 9C                      STORE_near             $9C
  $A8E5  D6 17 A9                   JUMP_abs               $A917
 >$A8E8  8E D2 B8                   PUSH_imm2              $B8D2 (msg_no_ruler_fld_lan_wea)
  $A8EB  D6 D4 A8                   JUMP_abs               $A8D4
 >$A8EE  8E EF B8                   PUSH_imm2              $B8EF (msg_no_her_men_arm_ski)
  $A8F1  D6 D4 A8                   JUMP_abs               $A8D4
 >$A8F4  81 8E                      LOADL_near             $8E
  $A8F6  D5 00 00 04 00 0C A9 05 A9 30 A9 36 ... SWITCH_contig          limit=4   ; .table 4 word targets (contiguous); SWITCH 0=>$A905 1=>$A930 2=>$A936 3=>$A93C default=>$A90C
 >$A905  8E 0C B9                   PUSH_imm2              $B90C (msg_name_position_age_sex)
 >$A908  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
 >$A90C  81 8A                      LOADL_near             $8A
  $A90E  8B 14                      BYTE_LOADR_imm1        +20
  $A910  B5                         MULT
  $A911  8C 47 79                   LOADR_imm2             $7947 (officer_list_buf)
  $A914  BB                         ADD
  $A915  85 9A                      STORE_near             $9A
 >$A917  45                         LOADL_qimm   ; inline operand = 5
  $A918  85 92                      STORE_near             $92
  $A91A  81 8A                      LOADL_near             $8A
  $A91C  5A                         LOADR_qimm   ; inline operand = 10
  $A91D  B5                         MULT
  $A91E  85 90                      STORE_near             $90
  $A920  40                         LOADL_qimm   ; inline operand = 0
  $A921  85 98                      STORE_near             $98
 >$A923  81 98                      LOADL_near             $98
  $A925  51                         LOADR_qimm   ; inline operand = 1
  $A926  DA                         AND
  $A927  D8 42 A9                   JUMPF_abs              $A942
  $A92A  8A 80 B9                   LOADL_imm2             $B980
  $A92D  D6 45 A9                   JUMP_abs               $A945
 >$A930  8E 29 B9                   PUSH_imm2              $B929 (msg_name_loy_men_bod_shpste)
  $A933  D6 08 A9                   JUMP_abs               $A908
 >$A936  8E 46 B9                   PUSH_imm2              $B946 (msg_name_str_dex_wis_shpste)
  $A939  D6 08 A9                   JUMP_abs               $A908
 >$A93C  8E 63 B9                   PUSH_imm2              $B963 (msg_name_int_mer_cou_shpste)
  $A93F  D6 08 A9                   JUMP_abs               $A908
 >$A942  8A 85 B9                   LOADL_imm2             $B985
 >$A945  B3                         PUSHL
  $A946  E9 B5 C7 02                CALL_abs_imm1          $C7B5 (render_text_2x) {bytecode}, $02
  $A94A  0D                         LOADL_quick   ; inline operand = 13
  $A94B  D8 63 A9                   JUMPF_abs              $A963
  $A94E  87 8E                      PUSH_near              $8E
  $A950  87 92                      PUSH_near              $92
  $A952  62                         PUSH_qimm   ; inline operand = 2
  $A953  81 9C                      LOADL_near             $9C
  $A955  B0                         DEREF
  $A956  B3                         PUSHL
  $A957  E9 9A A5 08                CALL_abs_imm1          $A59A (draw_prefecture_row) {bytecode}, $08
  $A95B  81 9C                      LOADL_near             $9C
  $A95D  72                         ADD_qimm   ; inline operand = 2
  $A95E  85 9C                      STORE_near             $9C
  $A960  D6 75 A9                   JUMP_abs               $A975
 >$A963  87 8E                      PUSH_near              $8E
  $A965  87 92                      PUSH_near              $92
  $A967  62                         PUSH_qimm   ; inline operand = 2
  $A968  81 9A                      LOADL_near             $9A
  $A96A  B0                         DEREF
  $A96B  B3                         PUSHL
  $A96C  E9 70 A6 08                CALL_abs_imm1          $A670 (draw_officer_row) {bytecode}, $08
  $A970  81 9A                      LOADL_near             $9A
  $A972  72                         ADD_qimm   ; inline operand = 2
  $A973  85 9A                      STORE_near             $9A
 >$A975  81 90                      LOADL_near             $90
  $A977  D0                         INC
  $A978  85 90                      STORE_near             $90
  $A97A  8E 8A B9                   PUSH_imm2              $B98A
  $A97D  E9 B5 C7 02                CALL_abs_imm1          $C7B5 (render_text_2x) {bytecode}, $02
  $A981  42                         LOADL_qimm   ; inline operand = 2
  $A982  CD                         SWAP
  $A983  81 92                      LOADL_near             $92
  $A985  BB                         ADD
  $A986  85 92                      STORE_near             $92
  $A988  81 90                      LOADL_near             $90
  $A98A  83 96                      LOADR_near             $96
  $A98C  C9                         UCMPGE
  $A98D  D7 9C A9                   JUMPT_abs              $A99C
  $A990  81 98                      LOADL_near             $98
  $A992  D0                         INC
  $A993  85 98                      STORE_near             $98
  $A995  81 98                      LOADL_near             $98
  $A997  5A                         LOADR_qimm   ; inline operand = 10
  $A998  C6                         UCMPLT
  $A999  D7 23 A9                   JUMPT_abs              $A923
 >$A99C  8D 1A                      BYTE_PUSH_imm1         +26
  $A99E  65                         PUSH_qimm   ; inline operand = 5
  $A99F  E9 3A C4 04                CALL_abs_imm1          $C43A (set_cursor_xy) {bytecode}, $04
  $A9A3  81 88                      LOADL_near             $88
  $A9A5  D0                         INC
  $A9A6  B3                         PUSHL
  $A9A7  81 8A                      LOADL_near             $8A
  $A9A9  D0                         INC
  $A9AA  B3                         PUSHL
  $A9AB  8E 8F B9                   PUSH_imm2              $B98F (msg_data_page_p)
  $A9AE  E9 87 C6 06                CALL_abs_imm1          $C687 (draw_format) {bytecode}, $06
  $A9B2  8E E1 00                   PUSH_imm2              $00E1
  $A9B5  8D 40                      BYTE_PUSH_imm1         +64
  $A9B7  8E CF 00                   PUSH_imm2              $00CF
  $A9BA  8D 1A                      BYTE_PUSH_imm1         +26
  $A9BC  60                         PUSH_qimm   ; inline operand = 0
  $A9BD  69                         PUSH_qimm   ; inline operand = 9
  $A9BE  E9 3F EE 0C                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0C
  $A9C2  8E E1 00                   PUSH_imm2              $00E1
  $A9C5  60                         PUSH_qimm   ; inline operand = 0
  $A9C6  8E CF 00                   PUSH_imm2              $00CF
  $A9C9  8D 1E                      BYTE_PUSH_imm1         +30
  $A9CB  61                         PUSH_qimm   ; inline operand = 1
  $A9CC  69                         PUSH_qimm   ; inline operand = 9
  $A9CD  E9 3F EE 0C                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0C
  $A9D1  8E E2 00                   PUSH_imm2              $00E2
  $A9D4  60                         PUSH_qimm   ; inline operand = 0
  $A9D5  8E D0 00                   PUSH_imm2              $00D0
  $A9D8  8D 58                      BYTE_PUSH_imm1         +88
  $A9DA  62                         PUSH_qimm   ; inline operand = 2
  $A9DB  69                         PUSH_qimm   ; inline operand = 9
  $A9DC  E9 3F EE 0C                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0C
  $A9E0  8E E2 00                   PUSH_imm2              $00E2
  $A9E3  8E 80 00                   PUSH_imm2              $0080
  $A9E6  8E CE 00                   PUSH_imm2              $00CE
  $A9E9  8D 60                      BYTE_PUSH_imm1         +96
  $A9EB  63                         PUSH_qimm   ; inline operand = 3
  $A9EC  69                         PUSH_qimm   ; inline operand = 9
  $A9ED  E9 3F EE 0C                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0C
  $A9F1  0D                         LOADL_quick   ; inline operand = 13
  $A9F2  D8 62 AA                   JUMPF_abs              $AA62
  $A9F5  64                         PUSH_qimm   ; inline operand = 4
  $A9F6  E9 D8 A7 02                CALL_abs_imm1          $A7D8 (draw_sort_tab) {bytecode}, $02
  $A9FA  8D 16                      BYTE_PUSH_imm1         +22
  $A9FC  E9 D8 A7 02                CALL_abs_imm1          $A7D8 (draw_sort_tab) {bytecode}, $02
  $AA00  8D 1A                      BYTE_PUSH_imm1         +26
  $AA02  E9 D8 A7 02                CALL_abs_imm1          $A7D8 (draw_sort_tab) {bytecode}, $02
  $AA06  81 8E                      LOADL_near             $8E
  $AA08  D9 03 00 00 00 19 AA 01 00 1E AA 02 ... SWITCH_noncontig       count=3   ; .table 3 (key,target) + default (noncontiguous); SWITCH 0=>$AA19 1=>$AA1E 2=>$AA4D default=>$AA29
 >$AA19  69                         PUSH_qimm   ; inline operand = 9
  $AA1A  E9 D8 A7 02                CALL_abs_imm1          $A7D8 (draw_sort_tab) {bytecode}, $02
 >$AA1E  6E                         PUSH_qimm   ; inline operand = 14
  $AA1F  E9 D8 A7 02                CALL_abs_imm1          $A7D8 (draw_sort_tab) {bytecode}, $02
  $AA23  8D 12                      BYTE_PUSH_imm1         +18
 >$AA25  E9 D8 A7 02                CALL_abs_imm1          $A7D8 (draw_sort_tab) {bytecode}, $02
 >$AA29  AC 7C D6                   CALL_abs               $D67C (fade_in) {bytecode}
 >$AA2C  60                         PUSH_qimm   ; inline operand = 0
  $AA2D  6F                         PUSH_qimm   ; inline operand = 15
  $AA2E  E9 3F EE 04                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $04
  $AA32  85 86                      STORE_near             $86
  $AA34  D9 05 00 02 00 DB AA 10 00 B7 AA 20 ... SWITCH_noncontig       count=5   ; .table 5 (key,target) + default (noncontiguous); SWITCH 2=>$AADB 16=>$AAB7 32=>$AACF 64=>$AA93 128=>$AAAB default=>$AA2C
 >$AA4D  68                         PUSH_qimm   ; inline operand = 8
  $AA4E  E9 D8 A7 02                CALL_abs_imm1          $A7D8 (draw_sort_tab) {bytecode}, $02
  $AA52  6D                         PUSH_qimm   ; inline operand = 13
  $AA53  E9 D8 A7 02                CALL_abs_imm1          $A7D8 (draw_sort_tab) {bytecode}, $02
  $AA57  8D 11                      BYTE_PUSH_imm1         +17
  $AA59  E9 D8 A7 02                CALL_abs_imm1          $A7D8 (draw_sort_tab) {bytecode}, $02
  $AA5D  8D 15                      BYTE_PUSH_imm1         +21
  $AA5F  D6 25 AA                   JUMP_abs               $AA25
 >$AA62  6B                         PUSH_qimm   ; inline operand = 11
  $AA63  E9 D8 A7 02                CALL_abs_imm1          $A7D8 (draw_sort_tab) {bytecode}, $02
  $AA67  81 8E                      LOADL_near             $8E
  $AA69  D5 00 00 04 00 29 AA 78 AA 83 AA 83 ... SWITCH_contig          limit=4   ; .table 4 word targets (contiguous); SWITCH 0=>$AA78 1=>$AA83 2=>$AA83 3=>$AA83 default=>$AA29
 >$AA78  8D 16                      BYTE_PUSH_imm1         +22
  $AA7A  E9 D8 A7 02                CALL_abs_imm1          $A7D8 (draw_sort_tab) {bytecode}, $02
  $AA7E  8D 1A                      BYTE_PUSH_imm1         +26
  $AA80  D6 25 AA                   JUMP_abs               $AA25
 >$AA83  6F                         PUSH_qimm   ; inline operand = 15
  $AA84  E9 D8 A7 02                CALL_abs_imm1          $A7D8 (draw_sort_tab) {bytecode}, $02
  $AA88  8D 13                      BYTE_PUSH_imm1         +19
  $AA8A  E9 D8 A7 02                CALL_abs_imm1          $A7D8 (draw_sort_tab) {bytecode}, $02
  $AA8E  8D 17                      BYTE_PUSH_imm1         +23
  $AA90  D6 25 AA                   JUMP_abs               $AA25
 >$AA93  81 8E                      LOADL_near             $8E
  $AA95  D8 9E AA                   JUMPF_abs              $AA9E
  $AA98  81 8E                      LOADL_near             $8E
  $AA9A  D1                         DEC
  $AA9B  D6 A6 AA                   JUMP_abs               $AAA6
 >$AA9E  81 8C                      LOADL_near             $8C
  $AAA0  D6 A6 AA                   JUMP_abs               $AAA6
 >$AAA3  81 8E                      LOADL_near             $8E
  $AAA5  D0                         INC
 >$AAA6  85 8E                      STORE_near             $8E
  $AAA8  D6 80 A8                   JUMP_abs               $A880
 >$AAAB  81 8E                      LOADL_near             $8E
  $AAAD  83 8C                      LOADR_near             $8C
  $AAAF  C6                         UCMPLT
  $AAB0  D7 A3 AA                   JUMPT_abs              $AAA3
  $AAB3  40                         LOADL_qimm   ; inline operand = 0
  $AAB4  D6 A6 AA                   JUMP_abs               $AAA6
 >$AAB7  81 8A                      LOADL_near             $8A
  $AAB9  D8 C2 AA                   JUMPF_abs              $AAC2
  $AABC  81 8A                      LOADL_near             $8A
  $AABE  D1                         DEC
  $AABF  D6 CA AA                   JUMP_abs               $AACA
 >$AAC2  81 88                      LOADL_near             $88
  $AAC4  D6 CA AA                   JUMP_abs               $AACA
 >$AAC7  81 8A                      LOADL_near             $8A
  $AAC9  D0                         INC
 >$AACA  85 8A                      STORE_near             $8A
  $AACC  D6 80 A8                   JUMP_abs               $A880
 >$AACF  81 8A                      LOADL_near             $8A
  $AAD1  83 88                      LOADR_near             $88
  $AAD3  C6                         UCMPLT
  $AAD4  D7 C7 AA                   JUMPT_abs              $AAC7
  $AAD7  40                         LOADL_qimm   ; inline operand = 0
  $AAD8  D6 CA AA                   JUMP_abs               $AACA
 >$AADB  AC F2 D6                   CALL_abs               $D6F2 (fade_out) {bytecode}
  $AADE  60                         PUSH_qimm   ; inline operand = 0
  $AADF  60                         PUSH_qimm   ; inline operand = 0
  $AAE0  8E F8 00                   PUSH_imm2              $00F8
  $AAE3  60                         PUSH_qimm   ; inline operand = 0
  $AAE4  60                         PUSH_qimm   ; inline operand = 0
  $AAE5  69                         PUSH_qimm   ; inline operand = 9
  $AAE6  E9 3F EE 0C                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0C
  $AAEA  60                         PUSH_qimm   ; inline operand = 0
  $AAEB  60                         PUSH_qimm   ; inline operand = 0
  $AAEC  8E F8 00                   PUSH_imm2              $00F8
  $AAEF  60                         PUSH_qimm   ; inline operand = 0
  $AAF0  61                         PUSH_qimm   ; inline operand = 1
  $AAF1  69                         PUSH_qimm   ; inline operand = 9
  $AAF2  E9 3F EE 0C                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0C
  $AAF6  60                         PUSH_qimm   ; inline operand = 0
  $AAF7  60                         PUSH_qimm   ; inline operand = 0
  $AAF8  8E F8 00                   PUSH_imm2              $00F8
  $AAFB  60                         PUSH_qimm   ; inline operand = 0
  $AAFC  62                         PUSH_qimm   ; inline operand = 2
  $AAFD  69                         PUSH_qimm   ; inline operand = 9
  $AAFE  E9 3F EE 0C                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0C
  $AB02  60                         PUSH_qimm   ; inline operand = 0
  $AB03  60                         PUSH_qimm   ; inline operand = 0
  $AB04  8E F8 00                   PUSH_imm2              $00F8
  $AB07  60                         PUSH_qimm   ; inline operand = 0
  $AB08  63                         PUSH_qimm   ; inline operand = 3
  $AB09  69                         PUSH_qimm   ; inline operand = 9
  $AB0A  E9 3F EE 0C                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0C
  $AB0E  61                         PUSH_qimm   ; inline operand = 1
  $AB0F  60                         PUSH_qimm   ; inline operand = 0
  $AB10  61                         PUSH_qimm   ; inline operand = 1
  $AB11  E9 3F EE 06                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $06
  $AB15  61                         PUSH_qimm   ; inline operand = 1
  $AB16  87 82                      PUSH_near              $82
  $AB18  60                         PUSH_qimm   ; inline operand = 0
  $AB19  8D 1E                      BYTE_PUSH_imm1         +30
  $AB1B  8D 20                      BYTE_PUSH_imm1         +32
  $AB1D  60                         PUSH_qimm   ; inline operand = 0
  $AB1E  60                         PUSH_qimm   ; inline operand = 0
  $AB1F  68                         PUSH_qimm   ; inline operand = 8
  $AB20  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $AB24  87 82                      PUSH_near              $82
  $AB26  8E 9B A7                   PUSH_imm2              $A79B
  $AB29  8E F0 00                   PUSH_imm2              $00F0
  $AB2C  62                         PUSH_qimm   ; inline operand = 2
  $AB2D  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $AB31  8D 20                      BYTE_PUSH_imm1         +32
  $AB33  8E E6 79                   PUSH_imm2              $79E6 (palette_buf)
  $AB36  8E EC 7B                   PUSH_imm2              $7BEC (cell_flags)
  $AB39  E9 CD E2 06                CALL_abs_imm1          $E2CD (memmove) {bytecode}, $06
  $AB3D  AC 7C D6                   CALL_abs               $D67C (fade_in) {bytecode}
  $AB40  41                         LOADL_qimm   ; inline operand = 1
  $AB41  CF                         RETURN

; ============================================================
; sub $AB42   (frame_off=-2, body @ $AB47)
; ============================================================
  $AB47  AC 15 CF                   CALL_abs               $CF15 (msgbox_de5c) {bytecode}
  $AB4A  AA 06 BA                   PUSH_abs               $BA06
  $AB4D  8E 33 BA                   PUSH_imm2              $BA33 (msg_data_on)
  $AB50  8E 5C BA                   PUSH_imm2              $BA5C
  $AB53  E9 35 CF 06                CALL_abs_imm1          $CF35 (draw_titled_de64) {bytecode}, $06
  $AB57  3C                         PUSH_quick   ; inline operand = 12
  $AB58  E9 14 D0 02                CALL_abs_imm1          $D014 (list_count) {bytecode}, $02
  $AB5C  D7 71 AB                   JUMPT_abs              $AB71
  $AB5F  6B                         PUSH_qimm   ; inline operand = 11
  $AB60  8E 45 A2                   PUSH_imm2              $A245
  $AB63  8E E2 00                   PUSH_imm2              $00E2
  $AB66  62                         PUSH_qimm   ; inline operand = 2
  $AB67  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $AB6B  61                         PUSH_qimm   ; inline operand = 1
  $AB6C  E9 5A D6 02                CALL_abs_imm1          $D65A (delay_abortable) {bytecode}, $02
  $AB70  CF                         RETURN
 >$AB71  61                         PUSH_qimm   ; inline operand = 1
  $AB72  E9 AD A1 02                CALL_abs_imm1          $A1AD (set_view_palette) {bytecode}, $02
 >$AB76  AC F5 CE                   CALL_abs               $CEF5 (msgbox_de54) {bytecode}
  $AB79  8E C0 83                   PUSH_imm2              $83C0
  $AB7C  8E FC D2                   PUSH_imm2              $D2FC (deref_word)
  $AB7F  3C                         PUSH_quick   ; inline operand = 12
  $AB80  8E 3D BA                   PUSH_imm2              $BA3D (msg_view_who)
  $AB83  E9 AA 8C 08                CALL_abs_imm1          $8CAA {bytecode}, $08
  $AB87  2B                         STORE_quick   ; inline operand = 11
  $AB88  D7 91 AB                   JUMPT_abs              $AB91
  $AB8B  60                         PUSH_qimm   ; inline operand = 0
  $AB8C  E9 AD A1 02                CALL_abs_imm1          $A1AD (set_view_palette) {bytecode}, $02
  $AB90  CF                         RETURN
 >$AB91  3B                         PUSH_quick   ; inline operand = 11
  $AB92  E9 4F A3 02                CALL_abs_imm1          $A34F (draw_officer_info) {bytecode}, $02
  $AB96  AC F5 CE                   CALL_abs               $CEF5 (msgbox_de54) {bytecode}
  $AB99  8E 47 BA                   PUSH_imm2              $BA47 (msg_look_at_another_hero)
  $AB9C  E9 8B CF 02                CALL_abs_imm1          $CF8B (draw_label_de6c) {bytecode}, $02
  $ABA0  AC 71 CE                   CALL_abs               $CE71 (confirm_dialog) {bytecode}
  $ABA3  D7 76 AB                   JUMPT_abs              $AB76
  $ABA6  60                         PUSH_qimm   ; inline operand = 0
  $ABA7  E9 AD A1 02                CALL_abs_imm1          $A1AD (set_view_palette) {bytecode}, $02
  $ABAB  CF                         RETURN

; ============================================================
; sub $ABAC   (frame_off=-2, body @ $ABB1)
; ============================================================
  $ABB1  AC 15 CF                   CALL_abs               $CF15 (msgbox_de5c) {bytecode}
  $ABB4  AA 08 BA                   PUSH_abs               $BA08
  $ABB7  8E 33 BA                   PUSH_imm2              $BA33 (msg_data_on)
  $ABBA  8E 61 BA                   PUSH_imm2              $BA61
  $ABBD  E9 35 CF 06                CALL_abs_imm1          $CF35 (draw_titled_de64) {bytecode}, $06
  $ABC1  3C                         PUSH_quick   ; inline operand = 12
  $ABC2  E9 B0 D0 02                CALL_abs_imm1          $D0B0 (count_list_next2) {bytecode}, $02
  $ABC6  D7 DB AB                   JUMPT_abs              $ABDB
  $ABC9  6C                         PUSH_qimm   ; inline operand = 12
  $ABCA  8E 45 A2                   PUSH_imm2              $A245
  $ABCD  8E E2 00                   PUSH_imm2              $00E2
  $ABD0  62                         PUSH_qimm   ; inline operand = 2
  $ABD1  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $ABD5  61                         PUSH_qimm   ; inline operand = 1
  $ABD6  E9 5A D6 02                CALL_abs_imm1          $D65A (delay_abortable) {bytecode}, $02
  $ABDA  CF                         RETURN
 >$ABDB  61                         PUSH_qimm   ; inline operand = 1
  $ABDC  E9 AD A1 02                CALL_abs_imm1          $A1AD (set_view_palette) {bytecode}, $02
 >$ABE0  8E C0 83                   PUSH_imm2              $83C0
  $ABE3  8E F3 D2                   PUSH_imm2              $D2F3 (officer_next2)
  $ABE6  3C                         PUSH_quick   ; inline operand = 12
  $ABE7  8E 3D BA                   PUSH_imm2              $BA3D (msg_view_who)
  $ABEA  E9 AA 8C 08                CALL_abs_imm1          $8CAA {bytecode}, $08
  $ABEE  2B                         STORE_quick   ; inline operand = 11
  $ABEF  D7 F8 AB                   JUMPT_abs              $ABF8
  $ABF2  60                         PUSH_qimm   ; inline operand = 0
  $ABF3  E9 AD A1 02                CALL_abs_imm1          $A1AD (set_view_palette) {bytecode}, $02
  $ABF7  CF                         RETURN
 >$ABF8  3B                         PUSH_quick   ; inline operand = 11
  $ABF9  E9 4F A3 02                CALL_abs_imm1          $A34F (draw_officer_info) {bytecode}, $02
  $ABFD  AC F5 CE                   CALL_abs               $CEF5 (msgbox_de54) {bytecode}
  $AC00  8E 47 BA                   PUSH_imm2              $BA47 (msg_look_at_another_hero)
  $AC03  E9 8B CF 02                CALL_abs_imm1          $CF8B (draw_label_de6c) {bytecode}, $02
  $AC07  AC 71 CE                   CALL_abs               $CE71 (confirm_dialog) {bytecode}
  $AC0A  D7 E0 AB                   JUMPT_abs              $ABE0
  $AC0D  60                         PUSH_qimm   ; inline operand = 0
  $AC0E  E9 AD A1 02                CALL_abs_imm1          $A1AD (set_view_palette) {bytecode}, $02
  $AC12  CF                         RETURN

; ============================================================
; sub $AC13   (frame_off=-2, body @ $AC18)
; ============================================================
  $AC18  AC 15 CF                   CALL_abs               $CF15 (msgbox_de5c) {bytecode}
  $AC1B  AA 0A BA                   PUSH_abs               $BA0A
  $AC1E  8E 33 BA                   PUSH_imm2              $BA33 (msg_data_on)
  $AC21  8E 66 BA                   PUSH_imm2              $BA66
  $AC24  E9 35 CF 06                CALL_abs_imm1          $CF35 (draw_titled_de64) {bytecode}, $06
  $AC28  3C                         PUSH_quick   ; inline operand = 12
  $AC29  E9 EA D2 02                CALL_abs_imm1          $D2EA (officer_next4) {bytecode}, $02
  $AC2D  D7 42 AC                   JUMPT_abs              $AC42
  $AC30  6D                         PUSH_qimm   ; inline operand = 13
  $AC31  8E 45 A2                   PUSH_imm2              $A245
  $AC34  8E E2 00                   PUSH_imm2              $00E2
  $AC37  62                         PUSH_qimm   ; inline operand = 2
  $AC38  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $AC3C  61                         PUSH_qimm   ; inline operand = 1
  $AC3D  E9 5A D6 02                CALL_abs_imm1          $D65A (delay_abortable) {bytecode}, $02
  $AC41  CF                         RETURN
 >$AC42  61                         PUSH_qimm   ; inline operand = 1
  $AC43  E9 AD A1 02                CALL_abs_imm1          $A1AD (set_view_palette) {bytecode}, $02
 >$AC47  61                         PUSH_qimm   ; inline operand = 1
  $AC48  E9 5B 8B 02                CALL_abs_imm1          $8B5B {native}, $02
  $AC4C  8E C0 83                   PUSH_imm2              $83C0
  $AC4F  8E EA D2                   PUSH_imm2              $D2EA (officer_next4)
  $AC52  3C                         PUSH_quick   ; inline operand = 12
  $AC53  8E 3D BA                   PUSH_imm2              $BA3D (msg_view_who)
  $AC56  E9 AA 8C 08                CALL_abs_imm1          $8CAA {bytecode}, $08
  $AC5A  2B                         STORE_quick   ; inline operand = 11
  $AC5B  D7 64 AC                   JUMPT_abs              $AC64
  $AC5E  60                         PUSH_qimm   ; inline operand = 0
  $AC5F  E9 AD A1 02                CALL_abs_imm1          $A1AD (set_view_palette) {bytecode}, $02
  $AC63  CF                         RETURN
 >$AC64  3B                         PUSH_quick   ; inline operand = 11
  $AC65  E9 4F A3 02                CALL_abs_imm1          $A34F (draw_officer_info) {bytecode}, $02
  $AC69  AC F5 CE                   CALL_abs               $CEF5 (msgbox_de54) {bytecode}
  $AC6C  8E 47 BA                   PUSH_imm2              $BA47 (msg_look_at_another_hero)
  $AC6F  E9 8B CF 02                CALL_abs_imm1          $CF8B (draw_label_de6c) {bytecode}, $02
  $AC73  AC 71 CE                   CALL_abs               $CE71 (confirm_dialog) {bytecode}
  $AC76  D7 47 AC                   JUMPT_abs              $AC47
  $AC79  60                         PUSH_qimm   ; inline operand = 0
  $AC7A  E9 AD A1 02                CALL_abs_imm1          $A1AD (set_view_palette) {bytecode}, $02
  $AC7E  CF                         RETURN

; ============================================================
; sub $AC7F   (frame_off=+0, body @ $AC84)
; ============================================================
  $AC84  40                         LOADL_qimm   ; inline operand = 0
  $AC85  A8 CA 79                   STORE_abs              $79CA (map_focus)
  $AC88  8E FC D2                   PUSH_imm2              $D2FC (deref_word)
  $AC8B  60                         PUSH_qimm   ; inline operand = 0
  $AC8C  3C                         PUSH_quick   ; inline operand = 12
  $AC8D  E9 F5 A7 06                CALL_abs_imm1          $A7F5 (view_list_screen) {bytecode}, $06
  $AC91  D7 A5 AC                   JUMPT_abs              $ACA5
  $AC94  6B                         PUSH_qimm   ; inline operand = 11
  $AC95  8E 45 A2                   PUSH_imm2              $A245
  $AC98  8E E2 00                   PUSH_imm2              $00E2
  $AC9B  62                         PUSH_qimm   ; inline operand = 2
  $AC9C  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $ACA0  61                         PUSH_qimm   ; inline operand = 1
  $ACA1  E9 5A D6 02                CALL_abs_imm1          $D65A (delay_abortable) {bytecode}, $02
 >$ACA5  0C                         LOADL_quick   ; inline operand = 12
  $ACA6  A8 CA 79                   STORE_abs              $79CA (map_focus)
  $ACA9  CF                         RETURN

; ============================================================
; sub $ACAA   (frame_off=+0, body @ $ACAF)
; ============================================================
  $ACAF  40                         LOADL_qimm   ; inline operand = 0
  $ACB0  A8 CA 79                   STORE_abs              $79CA (map_focus)
  $ACB3  8E F3 D2                   PUSH_imm2              $D2F3 (officer_next2)
  $ACB6  60                         PUSH_qimm   ; inline operand = 0
  $ACB7  3C                         PUSH_quick   ; inline operand = 12
  $ACB8  E9 F5 A7 06                CALL_abs_imm1          $A7F5 (view_list_screen) {bytecode}, $06
  $ACBC  D7 D0 AC                   JUMPT_abs              $ACD0
  $ACBF  6C                         PUSH_qimm   ; inline operand = 12
  $ACC0  8E 45 A2                   PUSH_imm2              $A245
  $ACC3  8E E2 00                   PUSH_imm2              $00E2
  $ACC6  62                         PUSH_qimm   ; inline operand = 2
  $ACC7  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $ACCB  61                         PUSH_qimm   ; inline operand = 1
  $ACCC  E9 5A D6 02                CALL_abs_imm1          $D65A (delay_abortable) {bytecode}, $02
 >$ACD0  0C                         LOADL_quick   ; inline operand = 12
  $ACD1  A8 CA 79                   STORE_abs              $79CA (map_focus)
  $ACD4  CF                         RETURN

; ============================================================
; sub $ACD5   (frame_off=+0, body @ $ACDA)
; ============================================================
  $ACDA  40                         LOADL_qimm   ; inline operand = 0
  $ACDB  A8 CA 79                   STORE_abs              $79CA (map_focus)
  $ACDE  8E EA D2                   PUSH_imm2              $D2EA (officer_next4)
  $ACE1  60                         PUSH_qimm   ; inline operand = 0
  $ACE2  3C                         PUSH_quick   ; inline operand = 12
  $ACE3  E9 F5 A7 06                CALL_abs_imm1          $A7F5 (view_list_screen) {bytecode}, $06
  $ACE7  D7 FB AC                   JUMPT_abs              $ACFB
  $ACEA  6D                         PUSH_qimm   ; inline operand = 13
  $ACEB  8E 45 A2                   PUSH_imm2              $A245
  $ACEE  8E E2 00                   PUSH_imm2              $00E2
  $ACF1  62                         PUSH_qimm   ; inline operand = 2
  $ACF2  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $ACF6  61                         PUSH_qimm   ; inline operand = 1
  $ACF7  E9 5A D6 02                CALL_abs_imm1          $D65A (delay_abortable) {bytecode}, $02
 >$ACFB  0C                         LOADL_quick   ; inline operand = 12
  $ACFC  A8 CA 79                   STORE_abs              $79CA (map_focus)
  $ACFF  CF                         RETURN

; ============================================================
; sub $AD00   (frame_off=-2, body @ $AD05)
; ============================================================
  $AD05  0C                         LOADL_quick   ; inline operand = 12
  $AD06  2B                         STORE_quick   ; inline operand = 11
 >$AD07  41                         LOADL_qimm   ; inline operand = 1
  $AD08  A8 0C 7C                   STORE_abs              $7C0C (view_flag_c)
  $AD0B  AC F2 D6                   CALL_abs               $D6F2 (fade_out) {bytecode}
  $AD0E  64                         PUSH_qimm   ; inline operand = 4
  $AD0F  8E EE 79                   PUSH_imm2              $79EE
  $AD12  8E 5E B6                   PUSH_imm2              $B65E
  $AD15  E9 CD E2 06                CALL_abs_imm1          $E2CD (memmove) {bytecode}, $06
  $AD19  AC 15 CF                   CALL_abs               $CF15 (msgbox_de5c) {bytecode}
  $AD1C  AA 0C BA                   PUSH_abs               $BA0C
  $AD1F  8E 33 BA                   PUSH_imm2              $BA33 (msg_data_on)
  $AD22  8E 6B BA                   PUSH_imm2              $BA6B
  $AD25  E9 35 CF 06                CALL_abs_imm1          $CF35 (draw_titled_de64) {bytecode}, $06
  $AD29  3B                         PUSH_quick   ; inline operand = 11
  $AD2A  E9 C6 87 02                CALL_abs_imm1          $87C6 {native}, $02
  $AD2E  AC F5 CE                   CALL_abs               $CEF5 (msgbox_de54) {bytecode}
  $AD31  AC 7C D6                   CALL_abs               $D67C (fade_in) {bytecode}
  $AD34  8D 20                      BYTE_PUSH_imm1         +32
  $AD36  8E EC 7B                   PUSH_imm2              $7BEC (cell_flags)
  $AD39  8E E6 79                   PUSH_imm2              $79E6 (palette_buf)
  $AD3C  E9 CD E2 06                CALL_abs_imm1          $E2CD (memmove) {bytecode}, $06
  $AD40  8E 70 BA                   PUSH_imm2              $BA70 (msg_view_otherprefectures)
  $AD43  E9 8B CF 02                CALL_abs_imm1          $CF8B (draw_label_de6c) {bytecode}, $02
  $AD47  AC 71 CE                   CALL_abs               $CE71 (confirm_dialog) {bytecode}
  $AD4A  D7 4E AD                   JUMPT_abs              $AD4E
  $AD4D  CF                         RETURN
 >$AD4E  AC F5 CE                   CALL_abs               $CEF5 (msgbox_de54) {bytecode}
  $AD51  60                         PUSH_qimm   ; inline operand = 0
  $AD52  60                         PUSH_qimm   ; inline operand = 0
  $AD53  3C                         PUSH_quick   ; inline operand = 12
  $AD54  62                         PUSH_qimm   ; inline operand = 2
  $AD55  8E EE A8                   PUSH_imm2              $A8EE
  $AD58  8E F0 00                   PUSH_imm2              $00F0
  $AD5B  62                         PUSH_qimm   ; inline operand = 2
  $AD5C  E9 18 C1 0E                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0E
  $AD60  2B                         STORE_quick   ; inline operand = 11
  $AD61  D7 65 AD                   JUMPT_abs              $AD65
  $AD64  CF                         RETURN
 >$AD65  3C                         PUSH_quick   ; inline operand = 12
  $AD66  3B                         PUSH_quick   ; inline operand = 11
  $AD67  E9 53 D0 04                CALL_abs_imm1          $D053 (officers_same_sub3) {bytecode}, $04
  $AD6B  D7 86 AD                   JUMPT_abs              $AD86
  $AD6E  A4 0E 7C                   LOADL_abs              $7C0E (view_dirty)
  $AD71  D7 86 AD                   JUMPT_abs              $AD86
  $AD74  8E 87 BA                   PUSH_imm2              $BA87
  $AD77  E9 8B CF 02                CALL_abs_imm1          $CF8B (draw_label_de6c) {bytecode}, $02
  $AD7B  AC 89 CE                   CALL_abs               $CE89 (confirm_dialog_de3a) {bytecode}
  $AD7E  D7 82 AD                   JUMPT_abs              $AD82
  $AD81  CF                         RETURN
 >$AD82  41                         LOADL_qimm   ; inline operand = 1
  $AD83  A8 0E 7C                   STORE_abs              $7C0E (view_dirty)
 >$AD86  0B                         LOADL_quick   ; inline operand = 11
  $AD87  A8 CA 79                   STORE_abs              $79CA (map_focus)
  $AD8A  D6 07 AD                   JUMP_abs               $AD07

; ============================================================
; sub $AD8D   (frame_off=+0, body @ $AD92)
; ============================================================
  $AD92  AC 62 D7                   CALL_abs               $D762 (flag_recruit) {bytecode}
  $AD95  D7 A0 AD                   JUMPT_abs              $ADA0
  $AD98  3C                         PUSH_quick   ; inline operand = 12
  $AD99  E9 D7 A1 02                CALL_abs_imm1          $A1D7 (count_officer_relations) {bytecode}, $02
  $AD9D  D7 B5 AD                   JUMPT_abs              $ADB5
 >$ADA0  6E                         PUSH_qimm   ; inline operand = 14
  $ADA1  8E 45 A2                   PUSH_imm2              $A245
  $ADA4  8E E2 00                   PUSH_imm2              $00E2
  $ADA7  62                         PUSH_qimm   ; inline operand = 2
  $ADA8  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $ADAC  61                         PUSH_qimm   ; inline operand = 1
  $ADAD  E9 5A D6 02                CALL_abs_imm1          $D65A (delay_abortable) {bytecode}, $02
  $ADB1  8A FF 00                   LOADL_imm2             $00FF
  $ADB4  CF                         RETURN
 >$ADB5  AC 15 CF                   CALL_abs               $CF15 (msgbox_de5c) {bytecode}
  $ADB8  3C                         PUSH_quick   ; inline operand = 12
  $ADB9  E9 16 A2 02                CALL_abs_imm1          $A216 (draw_relations_overview) {bytecode}, $02
  $ADBD  8A FF 00                   LOADL_imm2             $00FF
  $ADC0  CF                         RETURN

; ============================================================
; sub $ADC1   (frame_off=+0, body @ $ADC6)
; ============================================================
  $ADC6  40                         LOADL_qimm   ; inline operand = 0
  $ADC7  A8 CA 79                   STORE_abs              $79CA (map_focus)
  $ADCA  AC 62 D7                   CALL_abs               $D762 (flag_recruit) {bytecode}
  $ADCD  D8 E5 AD                   JUMPF_abs              $ADE5
  $ADD0  6F                         PUSH_qimm   ; inline operand = 15
  $ADD1  8E 45 A2                   PUSH_imm2              $A245
  $ADD4  8E E2 00                   PUSH_imm2              $00E2
  $ADD7  62                         PUSH_qimm   ; inline operand = 2
  $ADD8  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $ADDC  61                         PUSH_qimm   ; inline operand = 1
  $ADDD  E9 5A D6 02                CALL_abs_imm1          $D65A (delay_abortable) {bytecode}, $02
  $ADE1  8A FF 00                   LOADL_imm2             $00FF
  $ADE4  CF                         RETURN
 >$ADE5  60                         PUSH_qimm   ; inline operand = 0
  $ADE6  61                         PUSH_qimm   ; inline operand = 1
  $ADE7  3C                         PUSH_quick   ; inline operand = 12
  $ADE8  E9 F5 A7 06                CALL_abs_imm1          $A7F5 (view_list_screen) {bytecode}, $06
  $ADEC  0C                         LOADL_quick   ; inline operand = 12
  $ADED  A8 CA 79                   STORE_abs              $79CA (map_focus)
  $ADF0  8A FF 00                   LOADL_imm2             $00FF
  $ADF3  CF                         RETURN

; ============================================================
; sub $ADF4   (frame_off=-4, body @ $ADF9)
; ============================================================
  $ADF9  AC 15 CF                   CALL_abs               $CF15 (msgbox_de5c) {bytecode}
  $ADFC  AA D9 B9                   PUSH_abs               $B9D9
  $ADFF  E9 8B CF 02                CALL_abs_imm1          $CF8B (draw_label_de6c) {bytecode}, $02
  $AE03  AC F5 CE                   CALL_abs               $CEF5 (msgbox_de54) {bytecode}
  $AE06  60                         PUSH_qimm   ; inline operand = 0
  $AE07  60                         PUSH_qimm   ; inline operand = 0
  $AE08  3C                         PUSH_quick   ; inline operand = 12
  $AE09  62                         PUSH_qimm   ; inline operand = 2
  $AE0A  8E EE A8                   PUSH_imm2              $A8EE
  $AE0D  8E F0 00                   PUSH_imm2              $00F0
  $AE10  62                         PUSH_qimm   ; inline operand = 2
  $AE11  E9 18 C1 0E                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0E
  $AE15  2B                         STORE_quick   ; inline operand = 11
  $AE16  D7 28 AE                   JUMPT_abs              $AE28
  $AE19  A4 0E 7C                   LOADL_abs              $7C0E (view_dirty)
  $AE1C  D8 24 AE                   JUMPF_abs              $AE24
  $AE1F  89 21                      BYTE_LOADL_imm1        +33
  $AE21  D6 27 AE                   JUMP_abs               $AE27
 >$AE24  8A FF 00                   LOADL_imm2             $00FF
 >$AE27  CF                         RETURN
 >$AE28  AC 62 D7                   CALL_abs               $D762 (flag_recruit) {bytecode}
  $AE2B  D7 3D AE                   JUMPT_abs              $AE3D
  $AE2E  3C                         PUSH_quick   ; inline operand = 12
  $AE2F  3B                         PUSH_quick   ; inline operand = 11
  $AE30  E9 53 D0 04                CALL_abs_imm1          $D053 (officers_same_sub3) {bytecode}, $04
  $AE34  D7 5D AE                   JUMPT_abs              $AE5D
  $AE37  A4 0E 7C                   LOADL_abs              $7C0E (view_dirty)
  $AE3A  D7 5D AE                   JUMPT_abs              $AE5D
 >$AE3D  8E 97 BA                   PUSH_imm2              $BA97
 >$AE40  E9 8B CF 02                CALL_abs_imm1          $CF8B (draw_label_de6c) {bytecode}, $02
  $AE44  AC 89 CE                   CALL_abs               $CE89 (confirm_dialog_de3a) {bytecode}
  $AE47  D7 59 AE                   JUMPT_abs              $AE59
  $AE4A  A4 0E 7C                   LOADL_abs              $7C0E (view_dirty)
  $AE4D  D8 55 AE                   JUMPF_abs              $AE55
  $AE50  89 21                      BYTE_LOADL_imm1        +33
  $AE52  D6 58 AE                   JUMP_abs               $AE58
 >$AE55  8A FF 00                   LOADL_imm2             $00FF
 >$AE58  CF                         RETURN
 >$AE59  41                         LOADL_qimm   ; inline operand = 1
  $AE5A  A8 0E 7C                   STORE_abs              $7C0E (view_dirty)
 >$AE5D  0B                         LOADL_quick   ; inline operand = 11
  $AE5E  A8 CA 79                   STORE_abs              $79CA (map_focus)
 >$AE61  AC 15 CF                   CALL_abs               $CF15 (msgbox_de5c) {bytecode}
  $AE64  AA D9 B9                   PUSH_abs               $B9D9
  $AE67  E9 8B CF 02                CALL_abs_imm1          $CF8B (draw_label_de6c) {bytecode}, $02
  $AE6B  AC F5 CE                   CALL_abs               $CEF5 (msgbox_de54) {bytecode}
  $AE6E  8E AA B9                   PUSH_imm2              $B9AA (msg_look_at_what)
  $AE71  E9 8B CF 02                CALL_abs_imm1          $CF8B (draw_label_de6c) {bytecode}, $02
  $AE75  61                         PUSH_qimm   ; inline operand = 1
  $AE76  61                         PUSH_qimm   ; inline operand = 1
  $AE77  68                         PUSH_qimm   ; inline operand = 8
  $AE78  6D                         PUSH_qimm   ; inline operand = 13
  $AE79  8E F2 A5                   PUSH_imm2              $A5F2
  $AE7C  8E F0 00                   PUSH_imm2              $00F0
  $AE7F  62                         PUSH_qimm   ; inline operand = 2
  $AE80  E9 18 C1 0E                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0E
  $AE84  2A                         STORE_quick   ; inline operand = 10
  $AE85  8B FF                      BYTE_LOADR_imm1        -1
  $AE87  C0                         CMPEQ
  $AE88  D8 9A AE                   JUMPF_abs              $AE9A
  $AE8B  A4 0E 7C                   LOADL_abs              $7C0E (view_dirty)
  $AE8E  D8 96 AE                   JUMPF_abs              $AE96
  $AE91  89 21                      BYTE_LOADL_imm1        +33
  $AE93  D6 99 AE                   JUMP_abs               $AE99
 >$AE96  8A FF 00                   LOADL_imm2             $00FF
 >$AE99  CF                         RETURN
 >$AE9A  0A                         LOADL_quick   ; inline operand = 10
  $AE9B  58                         LOADR_qimm   ; inline operand = 8
  $AE9C  C0                         CMPEQ
  $AE9D  D8 DA AE                   JUMPF_abs              $AEDA
  $AEA0  AC F5 CE                   CALL_abs               $CEF5 (msgbox_de54) {bytecode}
  $AEA3  60                         PUSH_qimm   ; inline operand = 0
  $AEA4  60                         PUSH_qimm   ; inline operand = 0
  $AEA5  3C                         PUSH_quick   ; inline operand = 12
  $AEA6  62                         PUSH_qimm   ; inline operand = 2
  $AEA7  8E EE A8                   PUSH_imm2              $A8EE
  $AEAA  8E F0 00                   PUSH_imm2              $00F0
  $AEAD  62                         PUSH_qimm   ; inline operand = 2
  $AEAE  E9 18 C1 0E                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0E
  $AEB2  2B                         STORE_quick   ; inline operand = 11
  $AEB3  D7 C5 AE                   JUMPT_abs              $AEC5
  $AEB6  A4 0E 7C                   LOADL_abs              $7C0E (view_dirty)
  $AEB9  D8 C1 AE                   JUMPF_abs              $AEC1
  $AEBC  89 21                      BYTE_LOADL_imm1        +33
  $AEBE  D6 C4 AE                   JUMP_abs               $AEC4
 >$AEC1  8A FF 00                   LOADL_imm2             $00FF
 >$AEC4  CF                         RETURN
 >$AEC5  3C                         PUSH_quick   ; inline operand = 12
  $AEC6  3B                         PUSH_quick   ; inline operand = 11
  $AEC7  E9 53 D0 04                CALL_abs_imm1          $D053 (officers_same_sub3) {bytecode}, $04
  $AECB  D7 5D AE                   JUMPT_abs              $AE5D
  $AECE  A4 0E 7C                   LOADL_abs              $7C0E (view_dirty)
  $AED1  D7 5D AE                   JUMPT_abs              $AE5D
  $AED4  8E 99 BA                   PUSH_imm2              $BA99
  $AED7  D6 40 AE                   JUMP_abs               $AE40
 >$AEDA  3B                         PUSH_quick   ; inline operand = 11
  $AEDB  0A                         LOADL_quick   ; inline operand = 10
  $AEDC  D1                         DEC
  $AEDD  D2                         LSHIFT1
  $AEDE  8C 89 BA                   LOADR_imm2             $BA89 (dispatch_view_hero)
  $AEE1  BB                         ADD
  $AEE2  B0                         DEREF
  $AEE3  EA 02                      CALLPTR_imm1           $02
  $AEE5  A4 CA 79                   LOADL_abs              $79CA (map_focus)
  $AEE8  2B                         STORE_quick   ; inline operand = 11
  $AEE9  D6 61 AE                   JUMP_abs               $AE61

; ============================================================
; sub $AEEC   (frame_off=-2, body @ $AEF1)
; ============================================================
  $AEF1  0C                         LOADL_quick   ; inline operand = 12
  $AEF2  A8 CA 79                   STORE_abs              $79CA (map_focus)
 >$AEF5  AC 15 CF                   CALL_abs               $CF15 (msgbox_de5c) {bytecode}
  $AEF8  AA D7 B9                   PUSH_abs               $B9D7
  $AEFB  E9 8B CF 02                CALL_abs_imm1          $CF8B (draw_label_de6c) {bytecode}, $02
  $AEFF  AC F5 CE                   CALL_abs               $CEF5 (msgbox_de54) {bytecode}
  $AF02  61                         PUSH_qimm   ; inline operand = 1
  $AF03  61                         PUSH_qimm   ; inline operand = 1
  $AF04  66                         PUSH_qimm   ; inline operand = 6
  $AF05  6D                         PUSH_qimm   ; inline operand = 13
  $AF06  8E F2 A5                   PUSH_imm2              $A5F2
  $AF09  8E F0 00                   PUSH_imm2              $00F0
  $AF0C  62                         PUSH_qimm   ; inline operand = 2
  $AF0D  E9 18 C1 0E                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0E
  $AF11  2B                         STORE_quick   ; inline operand = 11
  $AF12  8B FF                      BYTE_LOADR_imm1        -1
  $AF14  C0                         CMPEQ
  $AF15  D8 1C AF                   JUMPF_abs              $AF1C
  $AF18  8A FF 00                   LOADL_imm2             $00FF
  $AF1B  CF                         RETURN
 >$AF1C  3C                         PUSH_quick   ; inline operand = 12
  $AF1D  0B                         LOADL_quick   ; inline operand = 11
  $AF1E  D1                         DEC
  $AF1F  D2                         LSHIFT1
  $AF20  8C 9B BA                   LOADR_imm2             $BA9B (dispatch_view_pref)
  $AF23  BB                         ADD
  $AF24  B0                         DEREF
  $AF25  EA 02                      CALLPTR_imm1           $02
  $AF27  D6 F5 AE                   JUMP_abs               $AEF5

; ============================================================
; sub $AF2A   (frame_off=-6, body @ $AF2F)
; ============================================================
  $AF2F  40                         LOADL_qimm   ; inline operand = 0
  $AF30  A8 0E 7C                   STORE_abs              $7C0E (view_dirty)
  $AF33  40                         LOADL_qimm   ; inline operand = 0
  $AF34  A8 0C 7C                   STORE_abs              $7C0C (view_flag_c)
  $AF37  AC 15 CF                   CALL_abs               $CF15 (msgbox_de5c) {bytecode}
  $AF3A  8D 20                      BYTE_PUSH_imm1         +32
  $AF3C  8E EC 7B                   PUSH_imm2              $7BEC (cell_flags)
  $AF3F  8E E6 79                   PUSH_imm2              $79E6 (palette_buf)
  $AF42  E9 CD E2 06                CALL_abs_imm1          $E2CD (memmove) {bytecode}, $06
 >$AF46  AC 15 CF                   CALL_abs               $CF15 (msgbox_de5c) {bytecode}
  $AF49  8E D0 B9                   PUSH_imm2              $B9D0 (msg_view)
  $AF4C  E9 8B CF 02                CALL_abs_imm1          $CF8B (draw_label_de6c) {bytecode}, $02
  $AF50  AC F5 CE                   CALL_abs               $CEF5 (msgbox_de54) {bytecode}
  $AF53  8E AA B9                   PUSH_imm2              $B9AA (msg_look_at_what)
  $AF56  E9 8B CF 02                CALL_abs_imm1          $CF8B (draw_label_de6c) {bytecode}, $02
  $AF5A  61                         PUSH_qimm   ; inline operand = 1
  $AF5B  61                         PUSH_qimm   ; inline operand = 1
  $AF5C  64                         PUSH_qimm   ; inline operand = 4
  $AF5D  6C                         PUSH_qimm   ; inline operand = 12
  $AF5E  8E F2 A5                   PUSH_imm2              $A5F2
  $AF61  8E F0 00                   PUSH_imm2              $00F0
  $AF64  62                         PUSH_qimm   ; inline operand = 2
  $AF65  E9 18 C1 0E                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0E
  $AF69  2B                         STORE_quick   ; inline operand = 11
  $AF6A  8B FF                      BYTE_LOADR_imm1        -1
  $AF6C  C0                         CMPEQ
  $AF6D  D8 C0 AF                   JUMPF_abs              $AFC0
  $AF70  8E AF BA                   PUSH_imm2              $BAAF
  $AF73  E9 8B CF 02                CALL_abs_imm1          $CF8B (draw_label_de6c) {bytecode}, $02
  $AF77  A4 0E 7C                   LOADL_abs              $7C0E (view_dirty)
  $AF7A  D8 96 AF                   JUMPF_abs              $AF96
  $AF7D  8E B1 BA                   PUSH_imm2              $BAB1 (msg_finished_viewing)
  $AF80  E9 8B CF 02                CALL_abs_imm1          $CF8B (draw_label_de6c) {bytecode}, $02
  $AF84  AC 71 CE                   CALL_abs               $CE71 (confirm_dialog) {bytecode}
  $AF87  D8 46 AF                   JUMPF_abs              $AF46
  $AF8A  AC F5 CE                   CALL_abs               $CEF5 (msgbox_de54) {bytecode}
  $AF8D  0C                         LOADL_quick   ; inline operand = 12
  $AF8E  A8 CA 79                   STORE_abs              $79CA (map_focus)
  $AF91  89 20                      BYTE_LOADL_imm1        +32
  $AF93  D6 99 AF                   JUMP_abs               $AF99
 >$AF96  8A FF 00                   LOADL_imm2             $00FF
 >$AF99  29                         STORE_quick   ; inline operand = 9
  $AF9A  AC 62 D7                   CALL_abs               $D762 (flag_recruit) {bytecode}
  $AF9D  D7 AB AF                   JUMPT_abs              $AFAB
  $AFA0  A4 0C 7C                   LOADL_abs              $7C0C (view_flag_c)
  $AFA3  D8 AB AF                   JUMPF_abs              $AFAB
  $AFA6  3C                         PUSH_quick   ; inline operand = 12
  $AFA7  E9 C6 87 02                CALL_abs_imm1          $87C6 {native}, $02
 >$AFAB  09                         LOADL_quick   ; inline operand = 9
  $AFAC  8C FF 00                   LOADR_imm2             $00FF
  $AFAF  C0                         CMPEQ
  $AFB0  D8 BE AF                   JUMPF_abs              $AFBE
  $AFB3  8E 09 A5                   PUSH_imm2              $A509
  $AFB6  8E E2 00                   PUSH_imm2              $00E2
  $AFB9  62                         PUSH_qimm   ; inline operand = 2
  $AFBA  E9 18 C1 06                CALL_abs_imm1          $C118 (call_in_bank) {native}, $06
 >$AFBE  09                         LOADL_quick   ; inline operand = 9
  $AFBF  CF                         RETURN
 >$AFC0  3C                         PUSH_quick   ; inline operand = 12
  $AFC1  0B                         LOADL_quick   ; inline operand = 11
  $AFC2  D1                         DEC
  $AFC3  D2                         LSHIFT1
  $AFC4  8C A7 BA                   LOADR_imm2             $BAA7 (dispatch_view_menu)
  $AFC7  BB                         ADD
  $AFC8  B0                         DEREF
  $AFC9  EA 02                      CALLPTR_imm1           $02
  $AFCB  2A                         STORE_quick   ; inline operand = 10
  $AFCC  0A                         LOADL_quick   ; inline operand = 10
  $AFCD  8C FF 00                   LOADR_imm2             $00FF
  $AFD0  C1                         CMPNE
  $AFD1  D8 46 AF                   JUMPF_abs              $AF46
  $AFD4  41                         LOADL_qimm   ; inline operand = 1
  $AFD5  A8 0E 7C                   STORE_abs              $7C0E (view_dirty)
  $AFD8  D6 46 AF                   JUMP_abs               $AF46

; ============================================================
; sub $AFDB   (frame_off=-5, body @ $AFE0)
; ============================================================
  $AFE0  AC 15 CF                   CALL_abs               $CF15 (msgbox_de5c) {bytecode}
  $AFE3  8E 36 BB                   PUSH_imm2              $BB36 (msg_c3saved_data_will_be_erased)
  $AFE6  E9 8B CF 02                CALL_abs_imm1          $CF8B (draw_label_de6c) {bytecode}, $02
  $AFEA  41                         LOADL_qimm   ; inline operand = 1
  $AFEB  85 FB                      STORE_near             $FB
  $AFED  61                         PUSH_qimm   ; inline operand = 1
  $AFEE  60                         PUSH_qimm   ; inline operand = 0
  $AFEF  63                         PUSH_qimm   ; inline operand = 3
  $AFF0  E9 3F EE 06                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $06
  $AFF4  A4 F4 71                   LOADL_abs              $71F4 (turn_counter)
  $AFF7  2B                         STORE_quick   ; inline operand = 11
  $AFF8  A5 F6 71                   BYTE_LOADL_abs         $71F6 (scenario)
  $AFFB  A2 FD FF                   BYTE_STORE_far         $FFFD
  $AFFE  A5 D5 77                   BYTE_LOADL_abs         $77D5 (save_sig_k)
  $B001  8B 4B                      BYTE_LOADR_imm1        +75
  $B003  C1                         CMPNE
  $B004  D7 22 B0                   JUMPT_abs              $B022
  $B007  A5 D6 77                   BYTE_LOADL_abs         $77D6 (save_sig_o)
  $B00A  8B 4F                      BYTE_LOADR_imm1        +79
  $B00C  C1                         CMPNE
  $B00D  D7 22 B0                   JUMPT_abs              $B022
  $B010  A5 D7 77                   BYTE_LOADL_abs         $77D7 (save_sig_e)
  $B013  8B 45                      BYTE_LOADR_imm1        +69
  $B015  C1                         CMPNE
  $B016  D7 22 B0                   JUMPT_abs              $B022
  $B019  A5 D8 77                   BYTE_LOADL_abs         $77D8 (save_sig_i)
  $B01C  8B 49                      BYTE_LOADR_imm1        +73
  $B01E  C1                         CMPNE
  $B01F  D8 25 B0                   JUMPF_abs              $B025
 >$B022  40                         LOADL_qimm   ; inline operand = 0
  $B023  85 FB                      STORE_near             $FB
 >$B025  65                         PUSH_qimm   ; inline operand = 5
  $B026  60                         PUSH_qimm   ; inline operand = 0
  $B027  63                         PUSH_qimm   ; inline operand = 3
  $B028  E9 3F EE 06                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $06
  $B02C  81 FB                      LOADL_near             $FB
  $B02E  D8 47 B0                   JUMPF_abs              $B047
  $B031  3B                         PUSH_quick   ; inline operand = 11
  $B032  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $B035  D1                         DEC
  $B036  D2                         LSHIFT1
  $B037  8C EE BA                   LOADR_imm2             $BAEE
  $B03A  BB                         ADD
  $B03B  B0                         DEREF
  $B03C  B3                         PUSHL
  $B03D  8E 61 BB                   PUSH_imm2              $BB61 (msg_data_is_for_a_d)
  $B040  E9 35 CF 06                CALL_abs_imm1          $CF35 (draw_titled_de64) {bytecode}, $06
  $B044  D6 4E B0                   JUMP_abs               $B04E
 >$B047  8E 79 BB                   PUSH_imm2              $BB79 (msg_currently_not_able_to_save)
  $B04A  E9 8B CF 02                CALL_abs_imm1          $CF8B (draw_label_de6c) {bytecode}, $02
 >$B04E  8E 95 BB                   PUSH_imm2              $BB95 (msg_sure_you_want_to_save)
  $B051  E9 8B CF 02                CALL_abs_imm1          $CF8B (draw_label_de6c) {bytecode}, $02
  $B055  AC 71 CE                   CALL_abs               $CE71 (confirm_dialog) {bytecode}
  $B058  D7 5F B0                   JUMPT_abs              $B05F
  $B05B  8A FF 00                   LOADL_imm2             $00FF
  $B05E  CF                         RETURN
 >$B05F  AC B4 B2                   CALL_abs               $B2B4 {native}
  $B062  AC 15 CF                   CALL_abs               $CF15 (msgbox_de5c) {bytecode}
  $B065  8E AC BB                   PUSH_imm2              $BBAC (msg_finished_saving_data_w)
  $B068  E9 8B CF 02                CALL_abs_imm1          $CF8B (draw_label_de6c) {bytecode}, $02
  $B06C  8A FF 00                   LOADL_imm2             $00FF
  $B06F  CF                         RETURN

; ============================================================
; sub $B070   (frame_off=-2, body @ $B075)
; ============================================================
  $B075  AC 15 CF                   CALL_abs               $CF15 (msgbox_de5c) {bytecode}
  $B078  A5 FC 71                   BYTE_LOADL_abs         $71FC (delay_unit)
  $B07B  B3                         PUSHL
  $B07C  8E C4 BB                   PUSH_imm2              $BBC4 (msg_hcurrent_state)
  $B07F  E9 35 CF 04                CALL_abs_imm1          $CF35 (draw_titled_de64) {bytecode}, $04
  $B083  8E E0 BB                   PUSH_imm2              $BBE0 (msg_fast_slow)
  $B086  E9 99 CF 02                CALL_abs_imm1          $CF99 (draw_label_de6c_2) {bytecode}, $02
  $B08A  61                         PUSH_qimm   ; inline operand = 1
  $B08B  60                         PUSH_qimm   ; inline operand = 0
  $B08C  62                         PUSH_qimm   ; inline operand = 2
  $B08D  8D 17                      BYTE_PUSH_imm1         +23
  $B08F  64                         PUSH_qimm   ; inline operand = 4
  $B090  6A                         PUSH_qimm   ; inline operand = 10
  $B091  8E 86 A4                   PUSH_imm2              $A486
  $B094  8E F0 00                   PUSH_imm2              $00F0
  $B097  62                         PUSH_qimm   ; inline operand = 2
  $B098  E9 18 C1 12                CALL_abs_imm1          $C118 (call_in_bank) {native}, $12
  $B09C  2B                         STORE_quick   ; inline operand = 11
  $B09D  8B FF                      BYTE_LOADR_imm1        -1
  $B09F  C0                         CMPEQ
  $B0A0  D8 A7 B0                   JUMPF_abs              $B0A7
  $B0A3  8A FF 00                   LOADL_imm2             $00FF
  $B0A6  CF                         RETURN
 >$B0A7  0B                         LOADL_quick   ; inline operand = 11
  $B0A8  D1                         DEC
  $B0A9  A9 FC 71                   BYTE_STORE_abs         $71FC (delay_unit)
  $B0AC  8A FF 00                   LOADL_imm2             $00FF
  $B0AF  CF                         RETURN

; ============================================================
; sub $B0B0   (frame_off=-6, body @ $B0B5)
; ============================================================
  $B0B5  0C                         LOADL_quick   ; inline operand = 12
  $B0B6  73                         ADD_qimm   ; inline operand = 3
  $B0B7  D3                         BYTE_DEREF
  $B0B8  8B 12                      BYTE_LOADR_imm1        +18
  $B0BA  B5                         MULT
  $B0BB  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $B0BE  BB                         ADD
  $B0BF  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $B0C2  BC                         SUB
  $B0C3  8B 12                      BYTE_LOADR_imm1        +18
  $B0C5  B8                         UDIV
  $B0C6  2A                         STORE_quick   ; inline operand = 10
  $B0C7  8A 31 72                   LOADL_imm2             $7231 (player_slots)
  $B0CA  29                         STORE_quick   ; inline operand = 9
  $B0CB  40                         LOADL_qimm   ; inline operand = 0
  $B0CC  2B                         STORE_quick   ; inline operand = 11
 >$B0CD  09                         LOADL_quick   ; inline operand = 9
  $B0CE  D3                         BYTE_DEREF
  $B0CF  1A                         LOADR_quick   ; inline operand = 10
  $B0D0  C0                         CMPEQ
  $B0D1  D8 D6 B0                   JUMPF_abs              $B0D6
  $B0D4  0B                         LOADL_quick   ; inline operand = 11
  $B0D5  CF                         RETURN
 >$B0D6  09                         LOADL_quick   ; inline operand = 9
  $B0D7  D0                         INC
  $B0D8  29                         STORE_quick   ; inline operand = 9
  $B0D9  0B                         LOADL_quick   ; inline operand = 11
  $B0DA  D0                         INC
  $B0DB  2B                         STORE_quick   ; inline operand = 11
  $B0DC  0B                         LOADL_quick   ; inline operand = 11
  $B0DD  57                         LOADR_qimm   ; inline operand = 7
  $B0DE  C6                         UCMPLT
  $B0DF  D7 CD B0                   JUMPT_abs              $B0CD
  $B0E2  8A FF 00                   LOADL_imm2             $00FF
  $B0E5  CF                         RETURN

; ============================================================
; sub $B0E6   (frame_off=+0, body @ $B0EB)
; ============================================================
  $B0EB  0D                         LOADL_quick   ; inline operand = 13
  $B0EC  8F 16                      BYTE_ADD_imm1          +22
  $B0EE  B0                         DEREF
  $B0EF  1C                         LOADR_quick   ; inline operand = 12
  $B0F0  C0                         CMPEQ
  $B0F1  D8 F8 B0                   JUMPF_abs              $B0F8
  $B0F4  64                         PUSH_qimm   ; inline operand = 4
  $B0F5  D6 F9 B0                   JUMP_abs               $B0F9
 >$B0F8  65                         PUSH_qimm   ; inline operand = 5
 >$B0F9  3C                         PUSH_quick   ; inline operand = 12
  $B0FA  E9 18 D2 04                CALL_abs_imm1          $D218 (set_officer_type) {bytecode}, $04
  $B0FE  CF                         RETURN

; ============================================================
; sub $B0FF   (frame_off=-6, body @ $B104)
; ============================================================
  $B104  0C                         LOADL_quick   ; inline operand = 12
  $B105  73                         ADD_qimm   ; inline operand = 3
  $B106  D3                         BYTE_DEREF
  $B107  2A                         STORE_quick   ; inline operand = 10
  $B108  8A 05 60                   LOADL_imm2             $6005 (char_array)
  $B10B  29                         STORE_quick   ; inline operand = 9
  $B10C  8A FF 00                   LOADL_imm2             $00FF
  $B10F  2B                         STORE_quick   ; inline operand = 11
 >$B110  09                         LOADL_quick   ; inline operand = 9
  $B111  8F 11                      BYTE_ADD_imm1          +17
  $B113  D3                         BYTE_DEREF
  $B114  8B 3F                      BYTE_LOADR_imm1        +63
  $B116  DA                         AND
  $B117  56                         LOADR_qimm   ; inline operand = 6
  $B118  C0                         CMPEQ
  $B119  D7 28 B1                   JUMPT_abs              $B128
  $B11C  09                         LOADL_quick   ; inline operand = 9
  $B11D  8F 11                      BYTE_ADD_imm1          +17
  $B11F  D3                         BYTE_DEREF
  $B120  8B 3F                      BYTE_LOADR_imm1        +63
  $B122  DA                         AND
  $B123  57                         LOADR_qimm   ; inline operand = 7
  $B124  C0                         CMPEQ
  $B125  D8 40 B1                   JUMPF_abs              $B140
 >$B128  09                         LOADL_quick   ; inline operand = 9
  $B129  73                         ADD_qimm   ; inline operand = 3
  $B12A  D3                         BYTE_DEREF
  $B12B  1A                         LOADR_quick   ; inline operand = 10
  $B12C  C0                         CMPEQ
  $B12D  D8 40 B1                   JUMPF_abs              $B140
  $B130  09                         LOADL_quick   ; inline operand = 9
  $B131  74                         ADD_qimm   ; inline operand = 4
  $B132  D3                         BYTE_DEREF
  $B133  8B 18                      BYTE_LOADR_imm1        +24
  $B135  B5                         MULT
  $B136  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $B139  BB                         ADD
  $B13A  B3                         PUSHL
  $B13B  39                         PUSH_quick   ; inline operand = 9
  $B13C  E9 E6 B0 04                CALL_abs_imm1          $B0E6 (release_officer) {bytecode}, $04
 >$B140  09                         LOADL_quick   ; inline operand = 9
  $B141  8F 12                      BYTE_ADD_imm1          +18
  $B143  29                         STORE_quick   ; inline operand = 9
  $B144  0B                         LOADL_quick   ; inline operand = 11
  $B145  D1                         DEC
  $B146  2B                         STORE_quick   ; inline operand = 11
  $B147  0B                         LOADL_quick   ; inline operand = 11
  $B148  D7 10 B1                   JUMPT_abs              $B110
  $B14B  CF                         RETURN

; ============================================================
; sub $B14C   (frame_off=+0, body @ $B151)
; ============================================================
  $B151  AC 29 D6                   CALL_abs               $D629 (clear_nametable) {bytecode}
  $B154  8E F3 00                   PUSH_imm2              $00F3
  $B157  8E 6E B4                   PUSH_imm2              $B46E
  $B15A  8E 56 B4                   PUSH_imm2              $B456
  $B15D  64                         PUSH_qimm   ; inline operand = 4
  $B15E  66                         PUSH_qimm   ; inline operand = 6
  $B15F  68                         PUSH_qimm   ; inline operand = 8
  $B160  6D                         PUSH_qimm   ; inline operand = 13
  $B161  68                         PUSH_qimm   ; inline operand = 8
  $B162  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $B166  89 16                      BYTE_LOADL_imm1        +22
  $B168  A9 E7 79                   BYTE_STORE_abs         $79E7 (event_win_a)
  $B16B  4F                         LOADL_qimm   ; inline operand = 15
  $B16C  A9 E9 79                   BYTE_STORE_abs         $79E9 (event_win_c)
  $B16F  89 30                      BYTE_LOADL_imm1        +48
  $B171  A9 ED 79                   BYTE_STORE_abs         $79ED (event_win_d)
  $B174  61                         PUSH_qimm   ; inline operand = 1
  $B175  E9 A7 C6 02                CALL_abs_imm1          $C6A7 (draw_fmt_de18) {bytecode}, $02
  $B179  8E 12 BC                   PUSH_imm2              $BC12 (msg_koei_co_ltd)
  $B17C  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
  $B180  8E 29 BC                   PUSH_imm2              $BC29 (msg_made_in_japan)
  $B183  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
  $B187  8D 5F                      BYTE_PUSH_imm1         +95
  $B189  8E FE 00                   PUSH_imm2              $00FE
  $B18C  61                         PUSH_qimm   ; inline operand = 1
  $B18D  61                         PUSH_qimm   ; inline operand = 1
  $B18E  6E                         PUSH_qimm   ; inline operand = 14
  $B18F  67                         PUSH_qimm   ; inline operand = 7
  $B190  67                         PUSH_qimm   ; inline operand = 7
  $B191  E9 3F EE 0E                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0E
  $B195  AC 7C D6                   CALL_abs               $D67C (fade_in) {bytecode}
 >$B198  D6 98 B1                   JUMP_abs               $B198

; ============================================================
; sub $B19B   (frame_off=-4, body @ $B1A0)
; ============================================================
  $B1A0  AC 15 CF                   CALL_abs               $CF15 (msgbox_de5c) {bytecode}
  $B1A3  8E 3B BC                   PUSH_imm2              $BC3B (msg_do_you_really_want_toquit)
  $B1A6  E9 8B CF 02                CALL_abs_imm1          $CF8B (draw_label_de6c) {bytecode}, $02
  $B1AA  AC 71 CE                   CALL_abs               $CE71 (confirm_dialog) {bytecode}
  $B1AD  D8 32 B2                   JUMPF_abs              $B232
  $B1B0  AC 62 D7                   CALL_abs               $D762 (flag_recruit) {bytecode}
  $B1B3  D8 BC B1                   JUMPF_abs              $B1BC
  $B1B6  A4 08 7A                   LOADL_abs              $7A08 (recruit_flag)
  $B1B9  D6 C9 B1                   JUMP_abs               $B1C9
 >$B1BC  0C                         LOADL_quick   ; inline operand = 12
  $B1BD  8F 16                      BYTE_ADD_imm1          +22
  $B1BF  B0                         DEREF
  $B1C0  73                         ADD_qimm   ; inline operand = 3
  $B1C1  D3                         BYTE_DEREF
  $B1C2  8B 12                      BYTE_LOADR_imm1        +18
  $B1C4  B5                         MULT
  $B1C5  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $B1C8  BB                         ADD
 >$B1C9  2B                         STORE_quick   ; inline operand = 11
  $B1CA  3B                         PUSH_quick   ; inline operand = 11
  $B1CB  E9 FF B0 02                CALL_abs_imm1          $B0FF (release_prefecture_officers) {bytecode}, $02
  $B1CF  3B                         PUSH_quick   ; inline operand = 11
  $B1D0  E9 B0 B0 02                CALL_abs_imm1          $B0B0 (find_player_slot) {bytecode}, $02
  $B1D4  2A                         STORE_quick   ; inline operand = 10
  $B1D5  0A                         LOADL_quick   ; inline operand = 10
  $B1D6  8C FF 00                   LOADR_imm2             $00FF
  $B1D9  C1                         CMPNE
  $B1DA  D8 E7 B1                   JUMPF_abs              $B1E7
  $B1DD  0A                         LOADL_quick   ; inline operand = 10
  $B1DE  8C 31 72                   LOADR_imm2             $7231 (player_slots)
  $B1E1  BB                         ADD
  $B1E2  B3                         PUSHL
  $B1E3  8A FF 00                   LOADL_imm2             $00FF
  $B1E6  D4                         BYTE_POPSTORE
 >$B1E7  AC 82 E0                   CALL_abs               $E082 (slots7231_any_active) {bytecode}
  $B1EA  D8 00 B2                   JUMPF_abs              $B200
  $B1ED  AC 15 CF                   CALL_abs               $CF15 (msgbox_de5c) {bytecode}
  $B1F0  3B                         PUSH_quick   ; inline operand = 11
  $B1F1  E9 B8 D1 02                CALL_abs_imm1          $D1B8 (load_char_record) {bytecode}, $02
  $B1F5  B3                         PUSHL
  $B1F6  8E 5F BC                   PUSH_imm2              $BC5F (msg_the_game_is_overfor_w)
  $B1F9  E9 35 CF 04                CALL_abs_imm1          $CF35 (draw_titled_de64) {bytecode}, $04
  $B1FD  89 25                      BYTE_LOADL_imm1        +37
  $B1FF  CF                         RETURN
 >$B200  AC 15 CF                   CALL_abs               $CF15 (msgbox_de5c) {bytecode}
  $B203  8E 7A BC                   PUSH_imm2              $BC7A (msg_watch_computer_play)
  $B206  E9 35 CF 02                CALL_abs_imm1          $CF35 (draw_titled_de64) {bytecode}, $02
  $B20A  AC 71 CE                   CALL_abs               $CE71 (confirm_dialog) {bytecode}
  $B20D  D7 2F B2                   JUMPT_abs              $B22F
  $B210  AC F2 D6                   CALL_abs               $D6F2 (fade_out) {bytecode}
  $B213  AC 29 D6                   CALL_abs               $D629 (clear_nametable) {bytecode}
  $B216  8E 8E BC                   PUSH_imm2              $BC8E (msg_thanks_for_playing)
  $B219  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
  $B21D  AC B5 E2                   CALL_abs               $E2B5 (audio_reset) {bytecode}
  $B220  AC 7C D6                   CALL_abs               $D67C (fade_in) {bytecode}
  $B223  8D 14                      BYTE_PUSH_imm1         +20
  $B225  E9 4C D6 02                CALL_abs_imm1          $D64C (wait_frames_x9) {bytecode}, $02
  $B229  AC F2 D6                   CALL_abs               $D6F2 (fade_out) {bytecode}
  $B22C  AC 4C B1                   CALL_abs               $B14C (game_over_screen) {bytecode}
 >$B22F  89 25                      BYTE_LOADL_imm1        +37
  $B231  CF                         RETURN
 >$B232  8A FF 00                   LOADL_imm2             $00FF
  $B235  CF                         RETURN

; ============================================================
; sub $B236   (frame_off=+0, body @ $B23B)
; ============================================================
  $B23B  60                         PUSH_qimm   ; inline operand = 0
  $B23C  60                         PUSH_qimm   ; inline operand = 0
  $B23D  6A                         PUSH_qimm   ; inline operand = 10
  $B23E  69                         PUSH_qimm   ; inline operand = 9
  $B23F  6A                         PUSH_qimm   ; inline operand = 10
  $B240  62                         PUSH_qimm   ; inline operand = 2
  $B241  67                         PUSH_qimm   ; inline operand = 7
  $B242  E9 3F EE 0E                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0E
  $B246  8E A5 BC                   PUSH_imm2              $BCA5
  $B249  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
  $B24D  AA C6 BA                   PUSH_abs               $BAC6
  $B250  AA C4 BA                   PUSH_abs               $BAC4
  $B253  AA C2 BA                   PUSH_abs               $BAC2
  $B256  8E D7 BA                   PUSH_imm2              $BAD7
  $B259  E9 87 C6 08                CALL_abs_imm1          $C687 (draw_format) {bytecode}, $08
  $B25D  CF                         RETURN

; ============================================================
; sub $B25E   (frame_off=-4, body @ $B263)
; ============================================================
 >$B263  AC 36 B2                   CALL_abs               $B236 (draw_army_totals) {bytecode}
  $B266  AC 15 CF                   CALL_abs               $CF15 (msgbox_de5c) {bytecode}
  $B269  8E B3 BC                   PUSH_imm2              $BCB3 (msg_other)
  $B26C  E9 8B CF 02                CALL_abs_imm1          $CF8B (draw_label_de6c) {bytecode}, $02
  $B270  8E E0 BA                   PUSH_imm2              $BAE0 (msg_select_which)
  $B273  E9 8B CF 02                CALL_abs_imm1          $CF8B (draw_label_de6c) {bytecode}, $02
  $B277  63                         PUSH_qimm   ; inline operand = 3
  $B278  61                         PUSH_qimm   ; inline operand = 1
  $B279  60                         PUSH_qimm   ; inline operand = 0
  $B27A  6A                         PUSH_qimm   ; inline operand = 10
  $B27B  62                         PUSH_qimm   ; inline operand = 2
  $B27C  63                         PUSH_qimm   ; inline operand = 3
  $B27D  8E 86 A4                   PUSH_imm2              $A486
  $B280  8E F0 00                   PUSH_imm2              $00F0
  $B283  62                         PUSH_qimm   ; inline operand = 2
  $B284  E9 18 C1 12                CALL_abs_imm1          $C118 (call_in_bank) {native}, $12
  $B288  2B                         STORE_quick   ; inline operand = 11
  $B289  8B FF                      BYTE_LOADR_imm1        -1
  $B28B  C0                         CMPEQ
  $B28C  D8 9E B2                   JUMPF_abs              $B29E
  $B28F  8E 09 A5                   PUSH_imm2              $A509
  $B292  8E E2 00                   PUSH_imm2              $00E2
  $B295  62                         PUSH_qimm   ; inline operand = 2
  $B296  E9 18 C1 06                CALL_abs_imm1          $C118 (call_in_bank) {native}, $06
  $B29A  8A FF 00                   LOADL_imm2             $00FF
  $B29D  CF                         RETURN
 >$B29E  3C                         PUSH_quick   ; inline operand = 12
  $B29F  0B                         LOADL_quick   ; inline operand = 11
  $B2A0  D1                         DEC
  $B2A1  D2                         LSHIFT1
  $B2A2  8C AD BC                   LOADR_imm2             $BCAD (dispatch_fight)
  $B2A5  BB                         ADD
  $B2A6  B0                         DEREF
  $B2A7  EA 02                      CALLPTR_imm1           $02
  $B2A9  2A                         STORE_quick   ; inline operand = 10
  $B2AA  0A                         LOADL_quick   ; inline operand = 10
  $B2AB  8C FF 00                   LOADR_imm2             $00FF
  $B2AE  C1                         CMPNE
  $B2AF  D8 63 B2                   JUMPF_abs              $B263
  $B2B2  0A                         LOADL_quick   ; inline operand = 10
  $B2B3  CF                         RETURN

; ============================================================
; sub $B357   (frame_off=-4, body @ $B35C)
; ============================================================
  $B35C  40                         LOADL_qimm   ; inline operand = 0
  $B35D  2A                         STORE_quick   ; inline operand = 10
  $B35E  0E                         LOADL_quick   ; inline operand = 14
  $B35F  D6 70 B3                   JUMP_abs               $B370
 >$B362  0D                         LOADL_quick   ; inline operand = 13
  $B363  B0                         DEREF
  $B364  8F 10                      BYTE_ADD_imm1          +16
  $B366  D3                         BYTE_DEREF
  $B367  CD                         SWAP
  $B368  0A                         LOADL_quick   ; inline operand = 10
  $B369  BB                         ADD
  $B36A  2A                         STORE_quick   ; inline operand = 10
  $B36B  0D                         LOADL_quick   ; inline operand = 13
  $B36C  72                         ADD_qimm   ; inline operand = 2
  $B36D  2D                         STORE_quick   ; inline operand = 13
  $B36E  0B                         LOADL_quick   ; inline operand = 11
  $B36F  D1                         DEC
 >$B370  2B                         STORE_quick   ; inline operand = 11
  $B371  0B                         LOADL_quick   ; inline operand = 11
  $B372  D7 62 B3                   JUMPT_abs              $B362
  $B375  0A                         LOADL_quick   ; inline operand = 10
  $B376  CF                         RETURN

; ============================================================
; sub $B377   (frame_off=-14, body @ $B37C)
; ============================================================
  $B37C  8A 47 79                   LOADL_imm2             $7947 (officer_list_buf)
  $B37F  2B                         STORE_quick   ; inline operand = 11
  $B380  8E EA D2                   PUSH_imm2              $D2EA (officer_next4)
  $B383  3B                         PUSH_quick   ; inline operand = 11
  $B384  3C                         PUSH_quick   ; inline operand = 12
  $B385  E9 5B D4 06                CALL_abs_imm1          $D45B (build_officer_list) {bytecode}, $06
  $B389  26                         STORE_quick   ; inline operand = 6
  $B38A  3B                         PUSH_quick   ; inline operand = 11
  $B38B  E9 37 93 02                CALL_abs_imm1          $9337 {native}, $02
  $B38F  CD                         SWAP
  $B390  06                         LOADL_quick   ; inline operand = 6
  $B391  BC                         SUB
  $B392  26                         STORE_quick   ; inline operand = 6
  $B393  06                         LOADL_quick   ; inline operand = 6
  $B394  25                         STORE_quick   ; inline operand = 5
  $B395  D6 A4 B3                   JUMP_abs               $B3A4
 >$B398  0B                         LOADL_quick   ; inline operand = 11
  $B399  B0                         DEREF
  $B39A  B3                         PUSHL
  $B39B  3C                         PUSH_quick   ; inline operand = 12
  $B39C  3C                         PUSH_quick   ; inline operand = 12
  $B39D  E9 21 DB 06                CALL_abs_imm1          $DB21 (list_relink_u4_i0) {bytecode}, $06
  $B3A1  0B                         LOADL_quick   ; inline operand = 11
  $B3A2  72                         ADD_qimm   ; inline operand = 2
  $B3A3  2B                         STORE_quick   ; inline operand = 11
 >$B3A4  0B                         LOADL_quick   ; inline operand = 11
  $B3A5  B0                         DEREF
  $B3A6  D7 98 B3                   JUMPT_abs              $B398
  $B3A9  06                         LOADL_quick   ; inline operand = 6
  $B3AA  25                         STORE_quick   ; inline operand = 5
  $B3AB  8A 47 79                   LOADL_imm2             $7947 (officer_list_buf)
  $B3AE  2B                         STORE_quick   ; inline operand = 11
  $B3AF  0C                         LOADL_quick   ; inline operand = 12
  $B3B0  8F 16                      BYTE_ADD_imm1          +22
  $B3B2  B3                         PUSHL
  $B3B3  0D                         LOADL_quick   ; inline operand = 13
  $B3B4  B1                         POPSTORE
  $B3B5  0D                         LOADL_quick   ; inline operand = 13
  $B3B6  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $B3B9  BC                         SUB
  $B3BA  8B 12                      BYTE_LOADR_imm1        +18
  $B3BC  B8                         UDIV
  $B3BD  B3                         PUSHL
  $B3BE  E9 69 C1 02                CALL_abs_imm1          $C169 {native}, $02
  $B3C2  D2                         LSHIFT1
  $B3C3  8C 43 72                   LOADR_imm2             $7243 (lord_turn_flag)
  $B3C6  BB                         ADD
  $B3C7  B3                         PUSHL
  $B3C8  40                         LOADL_qimm   ; inline operand = 0
  $B3C9  B1                         POPSTORE
  $B3CA  36                         PUSH_quick   ; inline operand = 6
  $B3CB  3B                         PUSH_quick   ; inline operand = 11
  $B3CC  3D                         PUSH_quick   ; inline operand = 13
  $B3CD  E9 57 B3 06                CALL_abs_imm1          $B357 (sum_list_men) {bytecode}, $06
  $B3D1  28                         STORE_quick   ; inline operand = 8
  $B3D2  05                         LOADL_quick   ; inline operand = 5
  $B3D3  D8 D9 B3                   JUMPF_abs              $B3D9
  $B3D6  05                         LOADL_quick   ; inline operand = 5
  $B3D7  D1                         DEC
  $B3D8  25                         STORE_quick   ; inline operand = 5
 >$B3D9  0D                         LOADL_quick   ; inline operand = 13
  $B3DA  7E                         ADD_qimm   ; inline operand = 14
  $B3DB  B0                         DEREF
  $B3DC  5A                         LOADR_qimm   ; inline operand = 10
  $B3DD  B8                         UDIV
  $B3DE  B3                         PUSHL
  $B3DF  8D 15                      BYTE_PUSH_imm1         +21
  $B3E1  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $B3E5  B4                         POPR
  $B3E6  BB                         ADD
  $B3E7  90 04 01                   ADD_imm2               $0104
  $B3EA  27                         STORE_quick   ; inline operand = 7
  $B3EB  8D 64                      BYTE_PUSH_imm1         +100
  $B3ED  37                         PUSH_quick   ; inline operand = 7
  $B3EE  05                         LOADL_quick   ; inline operand = 5
  $B3EF  55                         LOADR_qimm   ; inline operand = 5
  $B3F0  B5                         MULT
  $B3F1  B3                         PUSHL
  $B3F2  E9 3F E1 06                CALL_abs_imm1          $E13F (muldiv) {bytecode}, $06
  $B3F6  2A                         STORE_quick   ; inline operand = 10
  $B3F7  0D                         LOADL_quick   ; inline operand = 13
  $B3F8  7E                         ADD_qimm   ; inline operand = 14
  $B3F9  B0                         DEREF
  $B3FA  5A                         LOADR_qimm   ; inline operand = 10
  $B3FB  B8                         UDIV
  $B3FC  B3                         PUSHL
  $B3FD  8D 15                      BYTE_PUSH_imm1         +21
  $B3FF  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $B403  B4                         POPR
  $B404  BB                         ADD
  $B405  90 04 01                   ADD_imm2               $0104
  $B408  27                         STORE_quick   ; inline operand = 7
  $B409  8D 64                      BYTE_PUSH_imm1         +100
  $B40B  37                         PUSH_quick   ; inline operand = 7
  $B40C  08                         LOADL_quick   ; inline operand = 8
  $B40D  51                         LOADR_qimm   ; inline operand = 1
  $B40E  BE                         URSHIFT
  $B40F  7A                         ADD_qimm   ; inline operand = 10
  $B410  B3                         PUSHL
  $B411  E9 3F E1 06                CALL_abs_imm1          $E13F (muldiv) {bytecode}, $06
  $B415  29                         STORE_quick   ; inline operand = 9
  $B416  8E 0F 27                   PUSH_imm2              $270F
  $B419  3A                         PUSH_quick   ; inline operand = 10
  $B41A  0C                         LOADL_quick   ; inline operand = 12
  $B41B  76                         ADD_qimm   ; inline operand = 6
  $B41C  B3                         PUSHL
  $B41D  E9 63 E1 06                CALL_abs_imm1          $E163 (add_word_clamped) {bytecode}, $06
  $B421  8E 0F 27                   PUSH_imm2              $270F
  $B424  39                         PUSH_quick   ; inline operand = 9
  $B425  0C                         LOADL_quick   ; inline operand = 12
  $B426  78                         ADD_qimm   ; inline operand = 8
  $B427  B3                         PUSHL
  $B428  E9 63 E1 06                CALL_abs_imm1          $E163 (add_word_clamped) {bytecode}, $06
  $B42C  08                         LOADL_quick   ; inline operand = 8
  $B42D  D8 3E B4                   JUMPF_abs              $B43E
  $B430  0C                         LOADL_quick   ; inline operand = 12
  $B431  8F 13                      BYTE_ADD_imm1          +19
  $B433  B3                         PUSHL
  $B434  4F                         LOADL_qimm   ; inline operand = 15
  $B435  D4                         BYTE_POPSTORE
  $B436  0C                         LOADL_quick   ; inline operand = 12
  $B437  8F 14                      BYTE_ADD_imm1          +20
  $B439  B3                         PUSHL
  $B43A  4F                         LOADL_qimm   ; inline operand = 15
  $B43B  D6 49 B4                   JUMP_abs               $B449
 >$B43E  0C                         LOADL_quick   ; inline operand = 12
  $B43F  8F 13                      BYTE_ADD_imm1          +19
  $B441  B3                         PUSHL
  $B442  40                         LOADL_qimm   ; inline operand = 0
  $B443  D4                         BYTE_POPSTORE
  $B444  0C                         LOADL_quick   ; inline operand = 12
  $B445  8F 14                      BYTE_ADD_imm1          +20
  $B447  B3                         PUSHL
  $B448  40                         LOADL_qimm   ; inline operand = 0
 >$B449  D4                         BYTE_POPSTORE
  $B44A  CF                         RETURN

; ============================================================
; sub $B44B   (frame_off=-78, body @ $B450)
; ============================================================
  $B450  0C                         LOADL_quick   ; inline operand = 12
  $B451  74                         ADD_qimm   ; inline operand = 4
  $B452  D3                         BYTE_DEREF
  $B453  8B 18                      BYTE_LOADR_imm1        +24
  $B455  B5                         MULT
  $B456  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $B459  BB                         ADD
  $B45A  85 B4                      STORE_near             $B4
  $B45C  81 B4                      LOADL_near             $B4
  $B45E  85 B6                      STORE_near             $B6
  $B460  8E EA D2                   PUSH_imm2              $D2EA (officer_next4)
  $B463  DE B8 FF                   LEAL_far               $FFB8
  $B466  B3                         PUSHL
  $B467  87 B4                      PUSH_near              $B4
  $B469  E9 5B D4 06                CALL_abs_imm1          $D45B (build_officer_list) {bytecode}, $06
  $B46D  2B                         STORE_quick   ; inline operand = 11
  $B46E  DE B8 FF                   LEAL_far               $FFB8
  $B471  B3                         PUSHL
  $B472  E9 37 93 02                CALL_abs_imm1          $9337 {native}, $02
  $B476  CD                         SWAP
  $B477  0B                         LOADL_quick   ; inline operand = 11
  $B478  BC                         SUB
  $B479  2B                         STORE_quick   ; inline operand = 11
  $B47A  8D 64                      BYTE_PUSH_imm1         +100
  $B47C  0C                         LOADL_quick   ; inline operand = 12
  $B47D  7E                         ADD_qimm   ; inline operand = 14
  $B47E  B0                         DEREF
  $B47F  8B 1E                      BYTE_LOADR_imm1        +30
  $B481  B8                         UDIV
  $B482  B3                         PUSHL
  $B483  66                         PUSH_qimm   ; inline operand = 6
  $B484  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $B488  B4                         POPR
  $B489  BB                         ADD
  $B48A  8F 55                      BYTE_ADD_imm1          +85
  $B48C  B3                         PUSHL
  $B48D  3B                         PUSH_quick   ; inline operand = 11
  $B48E  DE B8 FF                   LEAL_far               $FFB8
  $B491  B3                         PUSHL
  $B492  3C                         PUSH_quick   ; inline operand = 12
  $B493  E9 57 B3 06                CALL_abs_imm1          $B357 (sum_list_men) {bytecode}, $06
  $B497  B3                         PUSHL
  $B498  E9 3F E1 06                CALL_abs_imm1          $E13F (muldiv) {bytecode}, $06
  $B49C  85 B2                      STORE_near             $B2
  $B49E  66                         PUSH_qimm   ; inline operand = 6
  $B49F  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $B4A3  83 B2                      LOADR_near             $B2
  $B4A5  BB                         ADD
  $B4A6  8F 14                      BYTE_ADD_imm1          +20
  $B4A8  85 B2                      STORE_near             $B2
  $B4AA  87 B2                      PUSH_near              $B2
  $B4AC  3B                         PUSH_quick   ; inline operand = 11
  $B4AD  DE B8 FF                   LEAL_far               $FFB8
  $B4B0  B3                         PUSHL
  $B4B1  87 B6                      PUSH_near              $B6
  $B4B3  87 B4                      PUSH_near              $B4
  $B4B5  E9 02 91 0A                CALL_abs_imm1          $9102 {native}, $0A
  $B4B9  CF                         RETURN

; ============================================================
; sub $B4BA   (frame_off=-2, body @ $B4BF)
; ============================================================
  $B4BF  0C                         LOADL_quick   ; inline operand = 12
  $B4C0  74                         ADD_qimm   ; inline operand = 4
  $B4C1  D3                         BYTE_DEREF
  $B4C2  8B 18                      BYTE_LOADR_imm1        +24
  $B4C4  B5                         MULT
  $B4C5  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $B4C8  BB                         ADD
  $B4C9  2B                         STORE_quick   ; inline operand = 11
  $B4CA  AC 15 CF                   CALL_abs               $CF15 (msgbox_de5c) {bytecode}
  $B4CD  8E BC BC                   PUSH_imm2              $BCBC (msg_settle)
  $B4D0  E9 8B CF 02                CALL_abs_imm1          $CF8B (draw_label_de6c) {bytecode}, $02
  $B4D4  0B                         LOADL_quick   ; inline operand = 11
  $B4D5  8F 16                      BYTE_ADD_imm1          +22
  $B4D7  B0                         DEREF
  $B4D8  D8 F8 B4                   JUMPF_abs              $B4F8
  $B4DB  0B                         LOADL_quick   ; inline operand = 11
  $B4DC  8F 16                      BYTE_ADD_imm1          +22
  $B4DE  B0                         DEREF
  $B4DF  8F 11                      BYTE_ADD_imm1          +17
  $B4E1  D3                         BYTE_DEREF
  $B4E2  8B 3F                      BYTE_LOADR_imm1        +63
  $B4E4  DA                         AND
  $B4E5  D7 F8 B4                   JUMPT_abs              $B4F8
  $B4E8  63                         PUSH_qimm   ; inline operand = 3
  $B4E9  8E 45 A2                   PUSH_imm2              $A245
  $B4EC  8E E2 00                   PUSH_imm2              $00E2
  $B4EF  62                         PUSH_qimm   ; inline operand = 2
  $B4F0  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $B4F4  8A FF 00                   LOADL_imm2             $00FF
  $B4F7  CF                         RETURN
 >$B4F8  0B                         LOADL_quick   ; inline operand = 11
  $B4F9  8F 16                      BYTE_ADD_imm1          +22
  $B4FB  B0                         DEREF
  $B4FC  D8 14 B5                   JUMPF_abs              $B514
  $B4FF  0B                         LOADL_quick   ; inline operand = 11
  $B500  8F 12                      BYTE_ADD_imm1          +18
  $B502  D3                         BYTE_DEREF
  $B503  8B 28                      BYTE_LOADR_imm1        +40
  $B505  C9                         UCMPGE
  $B506  D8 14 B5                   JUMPF_abs              $B514
  $B509  8E E1 BC                   PUSH_imm2              $BCE1 (msg_this_prefecture_already_hasa_ruler)
  $B50C  E9 8B CF 02                CALL_abs_imm1          $CF8B (draw_label_de6c) {bytecode}, $02
  $B510  8A FF 00                   LOADL_imm2             $00FF
  $B513  CF                         RETURN
 >$B514  8E C6 BC                   PUSH_imm2              $BCC6 (msg_settle_in_this_prefecture)
  $B517  E9 8B CF 02                CALL_abs_imm1          $CF8B (draw_label_de6c) {bytecode}, $02
  $B51B  AC 71 CE                   CALL_abs               $CE71 (confirm_dialog) {bytecode}
  $B51E  D7 30 B5                   JUMPT_abs              $B530
  $B521  8E 09 A5                   PUSH_imm2              $A509
  $B524  8E E2 00                   PUSH_imm2              $00E2
  $B527  62                         PUSH_qimm   ; inline operand = 2
  $B528  E9 18 C1 06                CALL_abs_imm1          $C118 (call_in_bank) {native}, $06
  $B52C  8A FF 00                   LOADL_imm2             $00FF
  $B52F  CF                         RETURN
 >$B530  8D 64                      BYTE_PUSH_imm1         +100
  $B532  8D 32                      BYTE_PUSH_imm1         +50
  $B534  0C                         LOADL_quick   ; inline operand = 12
  $B535  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $B538  BC                         SUB
  $B539  8B 12                      BYTE_LOADR_imm1        +18
  $B53B  B8                         UDIV
  $B53C  B3                         PUSHL
  $B53D  E9 69 C1 02                CALL_abs_imm1          $C169 {native}, $02
  $B541  8C 6F 72                   LOADR_imm2             $726F
  $B544  BB                         ADD
  $B545  B3                         PUSHL
  $B546  E9 29 E2 06                CALL_abs_imm1          $E229 (add_byte_clamped) {bytecode}, $06
  $B54A  0B                         LOADL_quick   ; inline operand = 11
  $B54B  8F 16                      BYTE_ADD_imm1          +22
  $B54D  B0                         DEREF
  $B54E  D7 5A B5                   JUMPT_abs              $B55A
  $B551  3C                         PUSH_quick   ; inline operand = 12
  $B552  3B                         PUSH_quick   ; inline operand = 11
  $B553  E9 77 B3 04                CALL_abs_imm1          $B377 (absorb_prefecture) {bytecode}, $04
  $B557  D6 67 B5                   JUMP_abs               $B567
 >$B55A  40                         LOADL_qimm   ; inline operand = 0
  $B55B  A8 CA 79                   STORE_abs              $79CA (map_focus)
  $B55E  3C                         PUSH_quick   ; inline operand = 12
  $B55F  E9 4B B4 02                CALL_abs_imm1          $B44B (launch_attack_neighbor) {bytecode}, $02
  $B563  41                         LOADL_qimm   ; inline operand = 1
  $B564  A9 FA 71                   BYTE_STORE_abs         $71FA (pending_event)
 >$B567  49                         LOADL_qimm   ; inline operand = 9
  $B568  CF                         RETURN

; ============================================================
; sub $B569   (frame_off=-8, body @ $B56E)
; ============================================================
  $B56E  AC 15 CF                   CALL_abs               $CF15 (msgbox_de5c) {bytecode}
  $B571  8E 0A BD                   PUSH_imm2              $BD0A (msg_are_you_sure)
  $B574  E9 8B CF 02                CALL_abs_imm1          $CF8B (draw_label_de6c) {bytecode}, $02
  $B578  AC 71 CE                   CALL_abs               $CE71 (confirm_dialog) {bytecode}
  $B57B  D7 8D B5                   JUMPT_abs              $B58D
  $B57E  8E 09 A5                   PUSH_imm2              $A509
  $B581  8E E2 00                   PUSH_imm2              $00E2
  $B584  62                         PUSH_qimm   ; inline operand = 2
  $B585  E9 18 C1 06                CALL_abs_imm1          $C118 (call_in_bank) {native}, $06
  $B589  8A FF 00                   LOADL_imm2             $00FF
  $B58C  CF                         RETURN
 >$B58D  0C                         LOADL_quick   ; inline operand = 12
  $B58E  74                         ADD_qimm   ; inline operand = 4
  $B58F  D3                         BYTE_DEREF
  $B590  8B 18                      BYTE_LOADR_imm1        +24
  $B592  B5                         MULT
  $B593  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $B596  BB                         ADD
  $B597  29                         STORE_quick   ; inline operand = 9
  $B598  8A 47 79                   LOADL_imm2             $7947 (officer_list_buf)
  $B59B  28                         STORE_quick   ; inline operand = 8
  $B59C  8E EA D2                   PUSH_imm2              $D2EA (officer_next4)
  $B59F  38                         PUSH_quick   ; inline operand = 8
  $B5A0  39                         PUSH_quick   ; inline operand = 9
  $B5A1  E9 5B D4 06                CALL_abs_imm1          $D45B (build_officer_list) {bytecode}, $06
  $B5A5  2A                         STORE_quick   ; inline operand = 10
  $B5A6  38                         PUSH_quick   ; inline operand = 8
  $B5A7  E9 37 93 02                CALL_abs_imm1          $9337 {native}, $02
  $B5AB  CD                         SWAP
  $B5AC  0A                         LOADL_quick   ; inline operand = 10
  $B5AD  BC                         SUB
  $B5AE  2A                         STORE_quick   ; inline operand = 10
  $B5AF  40                         LOADL_qimm   ; inline operand = 0
  $B5B0  D6 C6 B5                   JUMP_abs               $B5C6
 >$B5B3  08                         LOADL_quick   ; inline operand = 8
  $B5B4  B0                         DEREF
  $B5B5  76                         ADD_qimm   ; inline operand = 6
  $B5B6  D3                         BYTE_DEREF
  $B5B7  B3                         PUSHL
  $B5B8  6A                         PUSH_qimm   ; inline operand = 10
  $B5B9  08                         LOADL_quick   ; inline operand = 8
  $B5BA  B0                         DEREF
  $B5BB  75                         ADD_qimm   ; inline operand = 5
  $B5BC  B3                         PUSHL
  $B5BD  E9 29 E2 06                CALL_abs_imm1          $E229 (add_byte_clamped) {bytecode}, $06
  $B5C1  08                         LOADL_quick   ; inline operand = 8
  $B5C2  72                         ADD_qimm   ; inline operand = 2
  $B5C3  28                         STORE_quick   ; inline operand = 8
  $B5C4  0B                         LOADL_quick   ; inline operand = 11
  $B5C5  D0                         INC
 >$B5C6  2B                         STORE_quick   ; inline operand = 11
  $B5C7  0B                         LOADL_quick   ; inline operand = 11
  $B5C8  1A                         LOADR_quick   ; inline operand = 10
  $B5C9  C6                         UCMPLT
  $B5CA  D7 B3 B5                   JUMPT_abs              $B5B3
  $B5CD  8E 1E BD                   PUSH_imm2              $BD1E (msg_everyone_is_well_rested)
  $B5D0  E9 8B CF 02                CALL_abs_imm1          $CF8B (draw_label_de6c) {bytecode}, $02
  $B5D4  89 1D                      BYTE_LOADL_imm1        +29
  $B5D6  CF                         RETURN

; ============================================================
; sub $B5D7   (frame_off=-4, body @ $B5DC)
; ============================================================
  $B5DC  41                         LOADL_qimm   ; inline operand = 1
  $B5DD  A8 B0 7A                   STORE_abs              $7AB0 (suppress_recruit_flag)
  $B5E0  0C                         LOADL_quick   ; inline operand = 12
  $B5E1  74                         ADD_qimm   ; inline operand = 4
  $B5E2  D3                         BYTE_DEREF
  $B5E3  8B 18                      BYTE_LOADR_imm1        +24
  $B5E5  B5                         MULT
  $B5E6  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $B5E9  BB                         ADD
  $B5EA  2A                         STORE_quick   ; inline operand = 10
  $B5EB  3A                         PUSH_quick   ; inline operand = 10
  $B5EC  E9 2A AF 02                CALL_abs_imm1          $AF2A (cmd_view) {bytecode}, $02
  $B5F0  2B                         STORE_quick   ; inline operand = 11
  $B5F1  40                         LOADL_qimm   ; inline operand = 0
  $B5F2  A8 B0 7A                   STORE_abs              $7AB0 (suppress_recruit_flag)
  $B5F5  0B                         LOADL_quick   ; inline operand = 11
  $B5F6  8C FF 00                   LOADR_imm2             $00FF
  $B5F9  C0                         CMPEQ
  $B5FA  D8 08 B6                   JUMPF_abs              $B608
  $B5FD  A4 0C 7C                   LOADL_abs              $7C0C (view_flag_c)
  $B600  D8 08 B6                   JUMPF_abs              $B608
  $B603  3A                         PUSH_quick   ; inline operand = 10
  $B604  E9 D6 88 02                CALL_abs_imm1          $88D6 {native}, $02
 >$B608  0B                         LOADL_quick   ; inline operand = 11
  $B609  CF                         RETURN

