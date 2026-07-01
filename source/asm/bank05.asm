VM bytecode disassembly
  ROM:          Bandit Kings of Ancient China (USA).nes
  mode:         bulk dump of bank 5
  opcode spec:  vm-opcodes-v2.toml via nobunaga_vm.OPCODE_INFO (execution-validated lengths)
  labels:       0 CPU addresses named

  bank 5: found 30 bytecode-subroutine stubs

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
  $A017  8C 4C B2                   LOADR_imm2             $B24C (dispatch_cmd)
  $A01A  BB                         ADD
  $A01B  B0                         DEREF
  $A01C  EA 02                      CALLPTR_imm1           $02
  $A01E  CF                         RETURN
 >$A01F  CF                         RETURN

; ============================================================
; sub $A020   (frame_off=-6, body @ $A025)
; ============================================================
  $A025  60                         PUSH_qimm   ; inline operand = 0
  $A026  60                         PUSH_qimm   ; inline operand = 0
  $A027  66                         PUSH_qimm   ; inline operand = 6
  $A028  8D 12                      BYTE_PUSH_imm1         +18
  $A02A  63                         PUSH_qimm   ; inline operand = 3
  $A02B  6C                         PUSH_qimm   ; inline operand = 12
  $A02C  67                         PUSH_qimm   ; inline operand = 7
  $A02D  E9 3F EE 0E                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0E
  $A031  8D 29                      BYTE_PUSH_imm1         +41
  $A033  63                         PUSH_qimm   ; inline operand = 3
  $A034  6C                         PUSH_qimm   ; inline operand = 12
  $A035  8E 66 B3                   PUSH_imm2              $B366
  $A038  8E F0 00                   PUSH_imm2              $00F0
  $A03B  62                         PUSH_qimm   ; inline operand = 2
  $A03C  E9 18 C1 0C                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0C
  $A040  60                         PUSH_qimm   ; inline operand = 0
  $A041  60                         PUSH_qimm   ; inline operand = 0
  $A042  E9 50 AD 04                CALL_abs_imm1          $AD50 (draw_cmd_result) {bytecode}, $04
  $A046  60                         PUSH_qimm   ; inline operand = 0
  $A047  60                         PUSH_qimm   ; inline operand = 0
  $A048  6A                         PUSH_qimm   ; inline operand = 10
  $A049  69                         PUSH_qimm   ; inline operand = 9
  $A04A  6A                         PUSH_qimm   ; inline operand = 10
  $A04B  62                         PUSH_qimm   ; inline operand = 2
  $A04C  67                         PUSH_qimm   ; inline operand = 7
  $A04D  E9 3F EE 0E                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0E
  $A051  8E DB B2                   PUSH_imm2              $B2DB
  $A054  E9 B5 C7 02                CALL_abs_imm1          $C7B5 (render_text_2x) {bytecode}, $02
  $A058  8E E3 B2                   PUSH_imm2              $B2E3 (msg_sell_food_buy_food_sell)
  $A05B  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
 >$A05F  AC F5 CE                   CALL_abs               $CEF5 (msgbox_de54) {bytecode}
  $A062  8E 13 B3                   PUSH_imm2              $B313 (msg_do_what)
  $A065  E9 8B CF 02                CALL_abs_imm1          $CF8B (draw_label_de6c) {bytecode}, $02
  $A069  64                         PUSH_qimm   ; inline operand = 4
  $A06A  62                         PUSH_qimm   ; inline operand = 2
  $A06B  60                         PUSH_qimm   ; inline operand = 0
  $A06C  6A                         PUSH_qimm   ; inline operand = 10
  $A06D  62                         PUSH_qimm   ; inline operand = 2
  $A06E  64                         PUSH_qimm   ; inline operand = 4
  $A06F  8E 86 A4                   PUSH_imm2              $A486
  $A072  8E F0 00                   PUSH_imm2              $00F0
  $A075  62                         PUSH_qimm   ; inline operand = 2
  $A076  E9 18 C1 12                CALL_abs_imm1          $C118 (call_in_bank) {native}, $12
  $A07A  2B                         STORE_quick   ; inline operand = 11
  $A07B  8B FF                      BYTE_LOADR_imm1        -1
  $A07D  C0                         CMPEQ
  $A07E  D8 82 A0                   JUMPF_abs              $A082
  $A081  CF                         RETURN
 >$A082  0C                         LOADL_quick   ; inline operand = 12
  $A083  78                         ADD_qimm   ; inline operand = 8
  $A084  2A                         STORE_quick   ; inline operand = 10
  $A085  0C                         LOADL_quick   ; inline operand = 12
  $A086  7C                         ADD_qimm   ; inline operand = 12
  $A087  29                         STORE_quick   ; inline operand = 9
  $A088  0B                         LOADL_quick   ; inline operand = 11
  $A089  51                         LOADR_qimm   ; inline operand = 1
  $A08A  C0                         CMPEQ
  $A08B  D8 98 A0                   JUMPF_abs              $A098
  $A08E  65                         PUSH_qimm   ; inline operand = 5
  $A08F  3A                         PUSH_quick   ; inline operand = 10
 >$A090  3C                         PUSH_quick   ; inline operand = 12
  $A091  E9 28 AC 06                CALL_abs_imm1          $AC28 (cmd_sell_resource) {bytecode}, $06
  $A095  D6 B5 A0                   JUMP_abs               $A0B5
 >$A098  0B                         LOADL_quick   ; inline operand = 11
  $A099  52                         LOADR_qimm   ; inline operand = 2
  $A09A  C0                         CMPEQ
  $A09B  D8 A3 A0                   JUMPF_abs              $A0A3
  $A09E  65                         PUSH_qimm   ; inline operand = 5
  $A09F  3A                         PUSH_quick   ; inline operand = 10
  $A0A0  D6 B0 A0                   JUMP_abs               $A0B0
 >$A0A3  0B                         LOADL_quick   ; inline operand = 11
  $A0A4  53                         LOADR_qimm   ; inline operand = 3
  $A0A5  C0                         CMPEQ
  $A0A6  D8 AE A0                   JUMPF_abs              $A0AE
  $A0A9  6E                         PUSH_qimm   ; inline operand = 14
  $A0AA  39                         PUSH_quick   ; inline operand = 9
  $A0AB  D6 90 A0                   JUMP_abs               $A090
 >$A0AE  6E                         PUSH_qimm   ; inline operand = 14
  $A0AF  39                         PUSH_quick   ; inline operand = 9
 >$A0B0  3C                         PUSH_quick   ; inline operand = 12
  $A0B1  E9 31 AB 06                CALL_abs_imm1          $AB31 (cmd_buy_resource) {bytecode}, $06
 >$A0B5  0C                         LOADL_quick   ; inline operand = 12
  $A0B6  7C                         ADD_qimm   ; inline operand = 12
  $A0B7  B0                         DEREF
  $A0B8  B3                         PUSHL
  $A0B9  0C                         LOADL_quick   ; inline operand = 12
  $A0BA  78                         ADD_qimm   ; inline operand = 8
  $A0BB  B0                         DEREF
  $A0BC  B3                         PUSHL
  $A0BD  0C                         LOADL_quick   ; inline operand = 12
  $A0BE  76                         ADD_qimm   ; inline operand = 6
  $A0BF  B0                         DEREF
  $A0C0  B3                         PUSHL
  $A0C1  8E 1C B3                   PUSH_imm2              $B31C
  $A0C4  E9 82 CB 08                CALL_abs_imm1          $CB82 (draw_format_2x) {bytecode}, $08
  $A0C8  D6 5F A0                   JUMP_abs               $A05F

; ============================================================
; sub $A0CB   (frame_off=-12, body @ $A0D0)
; ============================================================
  $A0D0  60                         PUSH_qimm   ; inline operand = 0
  $A0D1  60                         PUSH_qimm   ; inline operand = 0
  $A0D2  66                         PUSH_qimm   ; inline operand = 6
  $A0D3  8D 12                      BYTE_PUSH_imm1         +18
  $A0D5  63                         PUSH_qimm   ; inline operand = 3
  $A0D6  6C                         PUSH_qimm   ; inline operand = 12
  $A0D7  67                         PUSH_qimm   ; inline operand = 7
  $A0D8  E9 3F EE 0E                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0E
  $A0DC  8D 2A                      BYTE_PUSH_imm1         +42
  $A0DE  63                         PUSH_qimm   ; inline operand = 3
  $A0DF  6C                         PUSH_qimm   ; inline operand = 12
  $A0E0  8E 66 B3                   PUSH_imm2              $B366
  $A0E3  8E F0 00                   PUSH_imm2              $00F0
  $A0E6  62                         PUSH_qimm   ; inline operand = 2
  $A0E7  E9 18 C1 0C                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0C
  $A0EB  3C                         PUSH_quick   ; inline operand = 12
  $A0EC  E9 35 D0 02                CALL_abs_imm1          $D035 (list_sum_field16) {bytecode}, $02
  $A0F0  26                         STORE_quick   ; inline operand = 6
  $A0F1  06                         LOADL_quick   ; inline operand = 6
  $A0F2  D7 FC A0                   JUMPT_abs              $A0FC
  $A0F5  60                         PUSH_qimm   ; inline operand = 0
  $A0F6  69                         PUSH_qimm   ; inline operand = 9
  $A0F7  E9 50 AD 04                CALL_abs_imm1          $AD50 (draw_cmd_result) {bytecode}, $04
  $A0FB  CF                         RETURN
 >$A0FC  0C                         LOADL_quick   ; inline operand = 12
  $A0FD  8F 13                      BYTE_ADD_imm1          +19
  $A0FF  D3                         BYTE_DEREF
  $A100  8B 64                      BYTE_LOADR_imm1        +100
  $A102  C9                         UCMPGE
  $A103  D8 0D A1                   JUMPF_abs              $A10D
  $A106  60                         PUSH_qimm   ; inline operand = 0
  $A107  63                         PUSH_qimm   ; inline operand = 3
  $A108  E9 50 AD 04                CALL_abs_imm1          $AD50 (draw_cmd_result) {bytecode}, $04
  $A10C  CF                         RETURN
 >$A10D  8D 64                      BYTE_PUSH_imm1         +100
  $A10F  0C                         LOADL_quick   ; inline operand = 12
  $A110  7E                         ADD_qimm   ; inline operand = 14
  $A111  D3                         BYTE_DEREF
  $A112  8F 32                      BYTE_ADD_imm1          +50
  $A114  B3                         PUSHL
  $A115  8D 22                      BYTE_PUSH_imm1         +34
  $A117  E9 3F E1 06                CALL_abs_imm1          $E13F (muldiv) {bytecode}, $06
  $A11B  29                         STORE_quick   ; inline operand = 9
  $A11C  06                         LOADL_quick   ; inline operand = 6
  $A11D  8B 32                      BYTE_LOADR_imm1        +50
  $A11F  B8                         UDIV
  $A120  B3                         PUSHL
  $A121  06                         LOADL_quick   ; inline operand = 6
  $A122  8B 32                      BYTE_LOADR_imm1        +50
  $A124  BA                         UMOD
  $A125  D8 2C A1                   JUMPF_abs              $A12C
  $A128  41                         LOADL_qimm   ; inline operand = 1
  $A129  D6 2D A1                   JUMP_abs               $A12D
 >$A12C  40                         LOADL_qimm   ; inline operand = 0
 >$A12D  B4                         POPR
  $A12E  BB                         ADD
  $A12F  27                         STORE_quick   ; inline operand = 7
  $A130  07                         LOADL_quick   ; inline operand = 7
  $A131  19                         LOADR_quick   ; inline operand = 9
  $A132  B5                         MULT
  $A133  2B                         STORE_quick   ; inline operand = 11
  $A134  8D 32                      BYTE_PUSH_imm1         +50
  $A136  36                         PUSH_quick   ; inline operand = 6
  $A137  0C                         LOADL_quick   ; inline operand = 12
  $A138  8F 13                      BYTE_ADD_imm1          +19
  $A13A  D3                         BYTE_DEREF
  $A13B  B3                         PUSHL
  $A13C  89 64                      BYTE_LOADL_imm1        +100
  $A13E  B4                         POPR
  $A13F  BC                         SUB
  $A140  B3                         PUSHL
  $A141  E9 3F E1 06                CALL_abs_imm1          $E13F (muldiv) {bytecode}, $06
  $A145  D0                         INC
  $A146  B3                         PUSHL
  $A147  39                         PUSH_quick   ; inline operand = 9
  $A148  6A                         PUSH_qimm   ; inline operand = 10
  $A149  0C                         LOADL_quick   ; inline operand = 12
  $A14A  76                         ADD_qimm   ; inline operand = 6
  $A14B  B0                         DEREF
  $A14C  B3                         PUSHL
  $A14D  E9 3F E1 06                CALL_abs_imm1          $E13F (muldiv) {bytecode}, $06
  $A151  B3                         PUSHL
  $A152  E9 A5 F2 04                CALL_abs_imm1          $F2A5 (min16) {native}, $04
  $A156  28                         STORE_quick   ; inline operand = 8
  $A157  0B                         LOADL_quick   ; inline operand = 11
  $A158  5A                         LOADR_qimm   ; inline operand = 10
  $A159  B8                         UDIV
  $A15A  B3                         PUSHL
  $A15B  0B                         LOADL_quick   ; inline operand = 11
  $A15C  5A                         LOADR_qimm   ; inline operand = 10
  $A15D  BA                         UMOD
  $A15E  D8 65 A1                   JUMPF_abs              $A165
  $A161  41                         LOADL_qimm   ; inline operand = 1
  $A162  D6 66 A1                   JUMP_abs               $A166
 >$A165  40                         LOADL_qimm   ; inline operand = 0
 >$A166  B4                         POPR
  $A167  BB                         ADD
  $A168  B3                         PUSHL
  $A169  0C                         LOADL_quick   ; inline operand = 12
  $A16A  76                         ADD_qimm   ; inline operand = 6
  $A16B  B0                         DEREF
  $A16C  B4                         POPR
  $A16D  C6                         UCMPLT
  $A16E  D7 77 A1                   JUMPT_abs              $A177
  $A171  07                         LOADL_quick   ; inline operand = 7
  $A172  18                         LOADR_quick   ; inline operand = 8
  $A173  C8                         UCMPGT
  $A174  D8 7E A1                   JUMPF_abs              $A17E
 >$A177  60                         PUSH_qimm   ; inline operand = 0
  $A178  62                         PUSH_qimm   ; inline operand = 2
  $A179  E9 50 AD 04                CALL_abs_imm1          $AD50 (draw_cmd_result) {bytecode}, $04
  $A17D  CF                         RETURN
 >$A17E  39                         PUSH_quick   ; inline operand = 9
  $A17F  6E                         PUSH_qimm   ; inline operand = 14
  $A180  E9 50 AD 04                CALL_abs_imm1          $AD50 (draw_cmd_result) {bytecode}, $04
  $A184  38                         PUSH_quick   ; inline operand = 8
  $A185  37                         PUSH_quick   ; inline operand = 7
  $A186  8E 37 B3                   PUSH_imm2              $B337 (msg_buy_how_manyweapons)
  $A189  E9 F4 CD 06                CALL_abs_imm1          $CDF4 (prompt_number) {bytecode}, $06
  $A18D  2A                         STORE_quick   ; inline operand = 10
  $A18E  8B FF                      BYTE_LOADR_imm1        -1
  $A190  C0                         CMPEQ
  $A191  D8 95 A1                   JUMPF_abs              $A195
  $A194  CF                         RETURN
 >$A195  8D 64                      BYTE_PUSH_imm1         +100
  $A197  3C                         PUSH_quick   ; inline operand = 12
  $A198  E9 35 D0 02                CALL_abs_imm1          $D035 (list_sum_field16) {bytecode}, $02
  $A19C  B3                         PUSHL
  $A19D  3A                         PUSH_quick   ; inline operand = 10
  $A19E  8D 32                      BYTE_PUSH_imm1         +50
  $A1A0  E9 3F E1 06                CALL_abs_imm1          $E13F (muldiv) {bytecode}, $06
  $A1A4  B3                         PUSHL
  $A1A5  0C                         LOADL_quick   ; inline operand = 12
  $A1A6  8F 13                      BYTE_ADD_imm1          +19
  $A1A8  B3                         PUSHL
  $A1A9  E9 29 E2 06                CALL_abs_imm1          $E229 (add_byte_clamped) {bytecode}, $06
  $A1AD  09                         LOADL_quick   ; inline operand = 9
  $A1AE  1A                         LOADR_quick   ; inline operand = 10
  $A1AF  B5                         MULT
  $A1B0  5A                         LOADR_qimm   ; inline operand = 10
  $A1B1  BA                         UMOD
  $A1B2  D8 B9 A1                   JUMPF_abs              $A1B9
  $A1B5  41                         LOADL_qimm   ; inline operand = 1
  $A1B6  D6 BA A1                   JUMP_abs               $A1BA
 >$A1B9  40                         LOADL_qimm   ; inline operand = 0
 >$A1BA  B3                         PUSHL
  $A1BB  6A                         PUSH_qimm   ; inline operand = 10
  $A1BC  3A                         PUSH_quick   ; inline operand = 10
  $A1BD  39                         PUSH_quick   ; inline operand = 9
  $A1BE  E9 3F E1 06                CALL_abs_imm1          $E13F (muldiv) {bytecode}, $06
  $A1C2  B4                         POPR
  $A1C3  BB                         ADD
  $A1C4  B3                         PUSHL
  $A1C5  0C                         LOADL_quick   ; inline operand = 12
  $A1C6  76                         ADD_qimm   ; inline operand = 6
  $A1C7  B3                         PUSHL
  $A1C8  E9 75 E1 04                CALL_abs_imm1          $E175 (sub_word_saturating) {bytecode}, $04
  $A1CC  AC F5 CE                   CALL_abs               $CEF5 (msgbox_de54) {bytecode}
  $A1CF  0C                         LOADL_quick   ; inline operand = 12
  $A1D0  8F 13                      BYTE_ADD_imm1          +19
  $A1D2  D3                         BYTE_DEREF
  $A1D3  B3                         PUSHL
  $A1D4  8E 4D B3                   PUSH_imm2              $B34D (msg_arms_is_now)
  $A1D7  E9 35 CF 04                CALL_abs_imm1          $CF35 (draw_titled_de64) {bytecode}, $04
  $A1DB  60                         PUSH_qimm   ; inline operand = 0
  $A1DC  6A                         PUSH_qimm   ; inline operand = 10
  $A1DD  E9 50 AD 04                CALL_abs_imm1          $AD50 (draw_cmd_result) {bytecode}, $04
  $A1E1  61                         PUSH_qimm   ; inline operand = 1
  $A1E2  E9 5A D6 02                CALL_abs_imm1          $D65A (delay_abortable) {bytecode}, $02
  $A1E6  0C                         LOADL_quick   ; inline operand = 12
  $A1E7  8F 13                      BYTE_ADD_imm1          +19
  $A1E9  D3                         BYTE_DEREF
  $A1EA  B3                         PUSHL
  $A1EB  0C                         LOADL_quick   ; inline operand = 12
  $A1EC  76                         ADD_qimm   ; inline operand = 6
  $A1ED  B0                         DEREF
  $A1EE  B3                         PUSHL
  $A1EF  8E 60 B3                   PUSH_imm2              $B360
  $A1F2  E9 82 CB 06                CALL_abs_imm1          $CB82 (draw_format_2x) {bytecode}, $06
  $A1F6  CF                         RETURN

; ============================================================
; sub $A1F7   (frame_off=-2, body @ $A1FC)
; ============================================================
 >$A1FC  60                         PUSH_qimm   ; inline operand = 0
  $A1FD  60                         PUSH_qimm   ; inline operand = 0
  $A1FE  6A                         PUSH_qimm   ; inline operand = 10
  $A1FF  69                         PUSH_qimm   ; inline operand = 9
  $A200  6A                         PUSH_qimm   ; inline operand = 10
  $A201  62                         PUSH_qimm   ; inline operand = 2
  $A202  67                         PUSH_qimm   ; inline operand = 7
  $A203  E9 3F EE 0E                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0E
  $A207  8E 6F B3                   PUSH_imm2              $B36F
  $A20A  E9 B5 C7 02                CALL_abs_imm1          $C7B5 (render_text_2x) {bytecode}, $02
  $A20E  8E B4 B2                   PUSH_imm2              $B2B4 (msg_recruitdivinerumor)
  $A211  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
  $A215  AC D5 CE                   CALL_abs               $CED5 (msgbox_de4c) {bytecode}
  $A218  AA 58 B2                   PUSH_abs               $B258
  $A21B  8E AF B2                   PUSH_imm2              $B2AF
  $A21E  E9 35 CF 04                CALL_abs_imm1          $CF35 (draw_titled_de64) {bytecode}, $04
  $A222  8E C9 B2                   PUSH_imm2              $B2C9 (msg_tchoose_which)
  $A225  E9 8B CF 02                CALL_abs_imm1          $CF8B (draw_label_de6c) {bytecode}, $02
  $A229  63                         PUSH_qimm   ; inline operand = 3
  $A22A  61                         PUSH_qimm   ; inline operand = 1
  $A22B  60                         PUSH_qimm   ; inline operand = 0
  $A22C  6A                         PUSH_qimm   ; inline operand = 10
  $A22D  62                         PUSH_qimm   ; inline operand = 2
  $A22E  63                         PUSH_qimm   ; inline operand = 3
  $A22F  8E 86 A4                   PUSH_imm2              $A486
  $A232  8E F0 00                   PUSH_imm2              $00F0
  $A235  62                         PUSH_qimm   ; inline operand = 2
  $A236  E9 18 C1 12                CALL_abs_imm1          $C118 (call_in_bank) {native}, $12
  $A23A  2B                         STORE_quick   ; inline operand = 11
  $A23B  8B FF                      BYTE_LOADR_imm1        -1
  $A23D  C0                         CMPEQ
  $A23E  D8 42 A2                   JUMPF_abs              $A242
  $A241  CF                         RETURN
 >$A242  AC F5 CE                   CALL_abs               $CEF5 (msgbox_de54) {bytecode}
  $A245  0B                         LOADL_quick   ; inline operand = 11
  $A246  51                         LOADR_qimm   ; inline operand = 1
  $A247  C0                         CMPEQ
  $A248  D8 53 A2                   JUMPF_abs              $A253
  $A24B  3C                         PUSH_quick   ; inline operand = 12
  $A24C  E9 ED A6 02                CALL_abs_imm1          $A6ED (cmd_recruit) {bytecode}, $02
  $A250  D6 FC A1                   JUMP_abs               $A1FC
 >$A253  0B                         LOADL_quick   ; inline operand = 11
  $A254  52                         LOADR_qimm   ; inline operand = 2
  $A255  C0                         CMPEQ
  $A256  D8 61 A2                   JUMPF_abs              $A261
  $A259  3C                         PUSH_quick   ; inline operand = 12
  $A25A  E9 94 A9 02                CALL_abs_imm1          $A994 (cmd_divine) {bytecode}, $02
  $A25E  D6 FC A1                   JUMP_abs               $A1FC
 >$A261  3C                         PUSH_quick   ; inline operand = 12
  $A262  E9 85 AA 02                CALL_abs_imm1          $AA85 (cmd_rumors) {bytecode}, $02
  $A266  D6 FC A1                   JUMP_abs               $A1FC

; ============================================================
; sub $A269   (frame_off=-16, body @ $A26E)
; ============================================================
  $A26E  8D 64                      BYTE_PUSH_imm1         +100
  $A270  0C                         LOADL_quick   ; inline operand = 12
  $A271  7E                         ADD_qimm   ; inline operand = 14
  $A272  D3                         BYTE_DEREF
  $A273  8F 32                      BYTE_ADD_imm1          +50
  $A275  B3                         PUSHL
  $A276  8E F0 0A                   PUSH_imm2              $0AF0
  $A279  E9 3F E1 06                CALL_abs_imm1          $E13F (muldiv) {bytecode}, $06
  $A27D  2B                         STORE_quick   ; inline operand = 11
  $A27E  0B                         LOADL_quick   ; inline operand = 11
  $A27F  5A                         LOADR_qimm   ; inline operand = 10
  $A280  BA                         UMOD
  $A281  D8 89 A2                   JUMPF_abs              $A289
  $A284  4A                         LOADL_qimm   ; inline operand = 10
  $A285  CD                         SWAP
  $A286  0B                         LOADL_quick   ; inline operand = 11
  $A287  BB                         ADD
  $A288  2B                         STORE_quick   ; inline operand = 11
 >$A289  8E FC D2                   PUSH_imm2              $D2FC (deref_word)
  $A28C  8E 47 79                   PUSH_imm2              $7947 (officer_list_buf)
  $A28F  3C                         PUSH_quick   ; inline operand = 12
  $A290  E9 5B D4 06                CALL_abs_imm1          $D45B (build_officer_list) {bytecode}, $06
  $A294  28                         STORE_quick   ; inline operand = 8
  $A295  3C                         PUSH_quick   ; inline operand = 12
  $A296  E9 A7 8F 02                CALL_abs_imm1          $8FA7 {native}, $02
  $A29A  26                         STORE_quick   ; inline operand = 6
  $A29B  18                         LOADR_quick   ; inline operand = 8
  $A29C  C0                         CMPEQ
  $A29D  D8 C2 A2                   JUMPF_abs              $A2C2
  $A2A0  60                         PUSH_qimm   ; inline operand = 0
  $A2A1  60                         PUSH_qimm   ; inline operand = 0
  $A2A2  66                         PUSH_qimm   ; inline operand = 6
  $A2A3  8D 12                      BYTE_PUSH_imm1         +18
  $A2A5  63                         PUSH_qimm   ; inline operand = 3
  $A2A6  6C                         PUSH_qimm   ; inline operand = 12
  $A2A7  67                         PUSH_qimm   ; inline operand = 7
  $A2A8  E9 3F EE 0E                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0E
  $A2AC  8D 28                      BYTE_PUSH_imm1         +40
  $A2AE  63                         PUSH_qimm   ; inline operand = 3
  $A2AF  6C                         PUSH_qimm   ; inline operand = 12
  $A2B0  8E 66 B3                   PUSH_imm2              $B366
  $A2B3  8E F0 00                   PUSH_imm2              $00F0
  $A2B6  62                         PUSH_qimm   ; inline operand = 2
  $A2B7  E9 18 C1 0C                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0C
  $A2BB  60                         PUSH_qimm   ; inline operand = 0
  $A2BC  6C                         PUSH_qimm   ; inline operand = 12
  $A2BD  E9 50 AD 04                CALL_abs_imm1          $AD50 (draw_cmd_result) {bytecode}, $04
  $A2C1  CF                         RETURN
 >$A2C2  08                         LOADL_quick   ; inline operand = 8
  $A2C3  16                         LOADR_quick   ; inline operand = 6
  $A2C4  BC                         SUB
  $A2C5  B3                         PUSHL
  $A2C6  0B                         LOADL_quick   ; inline operand = 11
  $A2C7  5A                         LOADR_qimm   ; inline operand = 10
  $A2C8  B8                         UDIV
  $A2C9  B3                         PUSHL
  $A2CA  0B                         LOADL_quick   ; inline operand = 11
  $A2CB  5A                         LOADR_qimm   ; inline operand = 10
  $A2CC  BA                         UMOD
  $A2CD  D8 D4 A2                   JUMPF_abs              $A2D4
  $A2D0  41                         LOADL_qimm   ; inline operand = 1
  $A2D1  D6 D5 A2                   JUMP_abs               $A2D5
 >$A2D4  40                         LOADL_qimm   ; inline operand = 0
 >$A2D5  B4                         POPR
  $A2D6  BB                         ADD
  $A2D7  B3                         PUSHL
  $A2D8  0C                         LOADL_quick   ; inline operand = 12
  $A2D9  76                         ADD_qimm   ; inline operand = 6
  $A2DA  B0                         DEREF
  $A2DB  B4                         POPR
  $A2DC  B8                         UDIV
  $A2DD  B3                         PUSHL
  $A2DE  E9 A5 F2 04                CALL_abs_imm1          $F2A5 (min16) {native}, $04
  $A2E2  24                         STORE_quick   ; inline operand = 4
  $A2E3  60                         PUSH_qimm   ; inline operand = 0
  $A2E4  60                         PUSH_qimm   ; inline operand = 0
  $A2E5  66                         PUSH_qimm   ; inline operand = 6
  $A2E6  8D 12                      BYTE_PUSH_imm1         +18
  $A2E8  63                         PUSH_qimm   ; inline operand = 3
  $A2E9  6C                         PUSH_qimm   ; inline operand = 12
  $A2EA  67                         PUSH_qimm   ; inline operand = 7
  $A2EB  E9 3F EE 0E                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0E
  $A2EF  8D 28                      BYTE_PUSH_imm1         +40
  $A2F1  63                         PUSH_qimm   ; inline operand = 3
  $A2F2  6C                         PUSH_qimm   ; inline operand = 12
  $A2F3  8E 66 B3                   PUSH_imm2              $B366
  $A2F6  8E F0 00                   PUSH_imm2              $00F0
  $A2F9  62                         PUSH_qimm   ; inline operand = 2
  $A2FA  E9 18 C1 0C                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0C
  $A2FE  04                         LOADL_quick   ; inline operand = 4
  $A2FF  D7 09 A3                   JUMPT_abs              $A309
  $A302  60                         PUSH_qimm   ; inline operand = 0
  $A303  6B                         PUSH_qimm   ; inline operand = 11
  $A304  E9 50 AD 04                CALL_abs_imm1          $AD50 (draw_cmd_result) {bytecode}, $04
  $A308  CF                         RETURN
 >$A309  3B                         PUSH_quick   ; inline operand = 11
  $A30A  6F                         PUSH_qimm   ; inline operand = 15
  $A30B  E9 50 AD 04                CALL_abs_imm1          $AD50 (draw_cmd_result) {bytecode}, $04
  $A30F  AC F5 CE                   CALL_abs               $CEF5 (msgbox_de54) {bytecode}
  $A312  34                         PUSH_quick   ; inline operand = 4
  $A313  61                         PUSH_qimm   ; inline operand = 1
  $A314  8E 77 B3                   PUSH_imm2              $B377 (msg_buy_how_many_ships)
  $A317  E9 F4 CD 06                CALL_abs_imm1          $CDF4 (prompt_number) {bytecode}, $06
  $A31B  25                         STORE_quick   ; inline operand = 5
  $A31C  8B FF                      BYTE_LOADR_imm1        -1
  $A31E  C0                         CMPEQ
  $A31F  D8 23 A3                   JUMPF_abs              $A323
  $A322  CF                         RETURN
 >$A323  AC F5 CE                   CALL_abs               $CEF5 (msgbox_de54) {bytecode}
  $A326  0B                         LOADL_quick   ; inline operand = 11
  $A327  5A                         LOADR_qimm   ; inline operand = 10
  $A328  B8                         UDIV
  $A329  15                         LOADR_quick   ; inline operand = 5
  $A32A  B5                         MULT
  $A32B  B3                         PUSHL
  $A32C  8E 8A B3                   PUSH_imm2              $B38A (msg_it_will_require_gold)
  $A32F  E9 35 CF 04                CALL_abs_imm1          $CF35 (draw_titled_de64) {bytecode}, $04
  $A333  AC 89 CE                   CALL_abs               $CE89 (confirm_dialog_de3a) {bytecode}
  $A336  D7 3A A3                   JUMPT_abs              $A33A
  $A339  CF                         RETURN
 >$A33A  0B                         LOADL_quick   ; inline operand = 11
  $A33B  5A                         LOADR_qimm   ; inline operand = 10
  $A33C  B8                         UDIV
  $A33D  15                         LOADR_quick   ; inline operand = 5
  $A33E  B5                         MULT
  $A33F  B3                         PUSHL
  $A340  0C                         LOADL_quick   ; inline operand = 12
  $A341  76                         ADD_qimm   ; inline operand = 6
  $A342  B3                         PUSHL
  $A343  E9 75 E1 04                CALL_abs_imm1          $E175 (sub_word_saturating) {bytecode}, $04
  $A347  0C                         LOADL_quick   ; inline operand = 12
  $A348  76                         ADD_qimm   ; inline operand = 6
  $A349  B0                         DEREF
  $A34A  B3                         PUSHL
  $A34B  8E A4 B3                   PUSH_imm2              $B3A4
  $A34E  E9 82 CB 04                CALL_abs_imm1          $CB82 (draw_format_2x) {bytecode}, $04
  $A352  8A 00 7B                   LOADL_imm2             $7B00
  $A355  29                         STORE_quick   ; inline operand = 9
  $A356  8E FC D2                   PUSH_imm2              $D2FC (deref_word)
  $A359  39                         PUSH_quick   ; inline operand = 9
  $A35A  3C                         PUSH_quick   ; inline operand = 12
  $A35B  E9 5B D4 06                CALL_abs_imm1          $D45B (build_officer_list) {bytecode}, $06
  $A35F  27                         STORE_quick   ; inline operand = 7
  $A360  08                         LOADL_quick   ; inline operand = 8
  $A361  16                         LOADR_quick   ; inline operand = 6
  $A362  BC                         SUB
  $A363  15                         LOADR_quick   ; inline operand = 5
  $A364  C0                         CMPEQ
  $A365  D8 90 A3                   JUMPF_abs              $A390
  $A368  60                         PUSH_qimm   ; inline operand = 0
  $A369  6D                         PUSH_qimm   ; inline operand = 13
  $A36A  E9 50 AD 04                CALL_abs_imm1          $AD50 (draw_cmd_result) {bytecode}, $04
 >$A36E  09                         LOADL_quick   ; inline operand = 9
  $A36F  B0                         DEREF
  $A370  2A                         STORE_quick   ; inline operand = 10
  $A371  0A                         LOADL_quick   ; inline operand = 10
  $A372  D7 76 A3                   JUMPT_abs              $A376
  $A375  CF                         RETURN
 >$A376  0A                         LOADL_quick   ; inline operand = 10
  $A377  8F 11                      BYTE_ADD_imm1          +17
  $A379  D3                         BYTE_DEREF
  $A37A  8B 40                      BYTE_LOADR_imm1        +64
  $A37C  DA                         AND
  $A37D  D7 8A A3                   JUMPT_abs              $A38A
  $A380  8D 40                      BYTE_PUSH_imm1         +64
  $A382  0A                         LOADL_quick   ; inline operand = 10
  $A383  8F 11                      BYTE_ADD_imm1          +17
  $A385  B4                         POPR
  $A386  B3                         PUSHL
  $A387  D3                         BYTE_DEREF
  $A388  DB                         OR
  $A389  D4                         BYTE_POPSTORE
 >$A38A  09                         LOADL_quick   ; inline operand = 9
  $A38B  72                         ADD_qimm   ; inline operand = 2
  $A38C  29                         STORE_quick   ; inline operand = 9
  $A38D  D6 6E A3                   JUMP_abs               $A36E
 >$A390  61                         PUSH_qimm   ; inline operand = 1
  $A391  E9 5B 8B 02                CALL_abs_imm1          $8B5B {native}, $02
  $A395  8A 00 7B                   LOADL_imm2             $7B00
  $A398  29                         STORE_quick   ; inline operand = 9
  $A399  8E FC D2                   PUSH_imm2              $D2FC (deref_word)
  $A39C  39                         PUSH_quick   ; inline operand = 9
  $A39D  3C                         PUSH_quick   ; inline operand = 12
  $A39E  E9 5B D4 06                CALL_abs_imm1          $D45B (build_officer_list) {bytecode}, $06
  $A3A2  27                         STORE_quick   ; inline operand = 7
  $A3A3  40                         LOADL_qimm   ; inline operand = 0
  $A3A4  A8 FE 7A                   STORE_abs              $7AFE (list_page)
  $A3A7  A8 E6 7B                   STORE_abs              $7BE6 (sel_officer)
  $A3AA  07                         LOADL_quick   ; inline operand = 7
  $A3AB  D1                         DEC
  $A3AC  5D                         LOADR_qimm   ; inline operand = 13
  $A3AD  B8                         UDIV
  $A3AE  A8 FC 7A                   STORE_abs              $7AFC (list_page_max)
  $A3B1  A4 FC 7A                   LOADL_abs              $7AFC (list_page_max)
  $A3B4  D8 BB A3                   JUMPF_abs              $A3BB
  $A3B7  4D                         LOADL_qimm   ; inline operand = 13
  $A3B8  D6 BC A3                   JUMP_abs               $A3BC
 >$A3BB  07                         LOADL_quick   ; inline operand = 7
 >$A3BC  B3                         PUSHL
  $A3BD  61                         PUSH_qimm   ; inline operand = 1
  $A3BE  39                         PUSH_quick   ; inline operand = 9
  $A3BF  8E 7B A5                   PUSH_imm2              $A57B
  $A3C2  8E E2 00                   PUSH_imm2              $00E2
  $A3C5  62                         PUSH_qimm   ; inline operand = 2
  $A3C6  E9 18 C1 0C                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0C
  $A3CA  D6 14 A4                   JUMP_abs               $A414
 >$A3CD  35                         PUSH_quick   ; inline operand = 5
  $A3CE  8E B0 B3                   PUSH_imm2              $B3B0 (msg_tremaining)
  $A3D1  E9 35 CF 04                CALL_abs_imm1          $CF35 (draw_titled_de64) {bytecode}, $04
  $A3D5  AC F5 CE                   CALL_abs               $CEF5 (msgbox_de54) {bytecode}
  $A3D8  37                         PUSH_quick   ; inline operand = 7
  $A3D9  39                         PUSH_quick   ; inline operand = 9
  $A3DA  60                         PUSH_qimm   ; inline operand = 0
  $A3DB  8E 42 A6                   PUSH_imm2              $A642
  $A3DE  8E E2 00                   PUSH_imm2              $00E2
  $A3E1  62                         PUSH_qimm   ; inline operand = 2
  $A3E2  E9 18 C1 0C                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0C
  $A3E6  2A                         STORE_quick   ; inline operand = 10
  $A3E7  D8 CD A3                   JUMPF_abs              $A3CD
  $A3EA  0A                         LOADL_quick   ; inline operand = 10
  $A3EB  8F 11                      BYTE_ADD_imm1          +17
  $A3ED  D3                         BYTE_DEREF
  $A3EE  8B 40                      BYTE_LOADR_imm1        +64
  $A3F0  DA                         AND
  $A3F1  D7 CD A3                   JUMPT_abs              $A3CD
  $A3F4  8D 40                      BYTE_PUSH_imm1         +64
  $A3F6  0A                         LOADL_quick   ; inline operand = 10
  $A3F7  8F 11                      BYTE_ADD_imm1          +17
  $A3F9  B4                         POPR
  $A3FA  B3                         PUSHL
  $A3FB  D3                         BYTE_DEREF
  $A3FC  DB                         OR
  $A3FD  D4                         BYTE_POPSTORE
  $A3FE  41                         LOADL_qimm   ; inline operand = 1
  $A3FF  A8 BC 79                   STORE_abs              $79BC (menu_init_flag)
  $A402  61                         PUSH_qimm   ; inline operand = 1
  $A403  AA E6 7B                   PUSH_abs               $7BE6 (sel_officer)
  $A406  8E 03 A6                   PUSH_imm2              $A603
  $A409  8E E2 00                   PUSH_imm2              $00E2
  $A40C  62                         PUSH_qimm   ; inline operand = 2
  $A40D  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
  $A411  05                         LOADL_quick   ; inline operand = 5
  $A412  D1                         DEC
  $A413  25                         STORE_quick   ; inline operand = 5
 >$A414  05                         LOADL_quick   ; inline operand = 5
  $A415  D7 CD A3                   JUMPT_abs              $A3CD
  $A418  40                         LOADL_qimm   ; inline operand = 0
  $A419  A8 BC 79                   STORE_abs              $79BC (menu_init_flag)
  $A41C  60                         PUSH_qimm   ; inline operand = 0
  $A41D  E9 5B 8B 02                CALL_abs_imm1          $8B5B {native}, $02
  $A421  60                         PUSH_qimm   ; inline operand = 0
  $A422  6D                         PUSH_qimm   ; inline operand = 13
  $A423  E9 50 AD 04                CALL_abs_imm1          $AD50 (draw_cmd_result) {bytecode}, $04
  $A427  CF                         RETURN

; ============================================================
; sub $A428   (frame_off=-9, body @ $A42D)
; ============================================================
  $A42D  67                         PUSH_qimm   ; inline operand = 7
  $A42E  E9 8E E2 02                CALL_abs_imm1          $E28E (play_music_if_enabled) {bytecode}, $02
  $A432  61                         PUSH_qimm   ; inline operand = 1
  $A433  E9 A8 E2 02                CALL_abs_imm1          $E2A8 (set_sound_param) {bytecode}, $02
  $A437  40                         LOADL_qimm   ; inline operand = 0
  $A438  29                         STORE_quick   ; inline operand = 9
  $A439  3C                         PUSH_quick   ; inline operand = 12
  $A43A  8E 29 A0                   PUSH_imm2              $A029
  $A43D  8E F0 00                   PUSH_imm2              $00F0
  $A440  62                         PUSH_qimm   ; inline operand = 2
  $A441  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $A445  A2 F9 FF                   BYTE_STORE_far         $FFF9
 >$A448  AC 15 CF                   CALL_abs               $CF15 (msgbox_de5c) {bytecode}
  $A44B  60                         PUSH_qimm   ; inline operand = 0
  $A44C  60                         PUSH_qimm   ; inline operand = 0
  $A44D  6A                         PUSH_qimm   ; inline operand = 10
  $A44E  69                         PUSH_qimm   ; inline operand = 9
  $A44F  6A                         PUSH_qimm   ; inline operand = 10
  $A450  62                         PUSH_qimm   ; inline operand = 2
  $A451  67                         PUSH_qimm   ; inline operand = 7
  $A452  E9 3F EE 0E                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0E
  $A456  8E CD B3                   PUSH_imm2              $B3CD
  $A459  E9 B5 C7 02                CALL_abs_imm1          $C7B5 (render_text_2x) {bytecode}, $02
  $A45D  AA 58 B2                   PUSH_abs               $B258
  $A460  AA 56 B2                   PUSH_abs               $B256
  $A463  8E 84 B2                   PUSH_imm2              $B284 (msg_return)
  $A466  E9 87 C6 06                CALL_abs_imm1          $C687 (draw_format) {bytecode}, $06
  $A46A  A0 F9 FF                   BYTE_LOADL_far         $FFF9
  $A46D  52                         LOADR_qimm   ; inline operand = 2
  $A46E  DA                         AND
  $A46F  2A                         STORE_quick   ; inline operand = 10
  $A470  D7 78 A4                   JUMPT_abs              $A478
  $A473  63                         PUSH_qimm   ; inline operand = 3
  $A474  E9 A7 C6 02                CALL_abs_imm1          $C6A7 (draw_fmt_de18) {bytecode}, $02
 >$A478  AA 5A B2                   PUSH_abs               $B25A
  $A47B  8E 92 B2                   PUSH_imm2              $B292
  $A47E  E9 87 C6 04                CALL_abs_imm1          $C687 (draw_format) {bytecode}, $04
  $A482  60                         PUSH_qimm   ; inline operand = 0
  $A483  E9 A7 C6 02                CALL_abs_imm1          $C6A7 (draw_fmt_de18) {bytecode}, $02
  $A487  A0 F9 FF                   BYTE_LOADL_far         $FFF9
  $A48A  51                         LOADR_qimm   ; inline operand = 1
  $A48B  DA                         AND
  $A48C  2B                         STORE_quick   ; inline operand = 11
  $A48D  D7 95 A4                   JUMPT_abs              $A495
  $A490  63                         PUSH_qimm   ; inline operand = 3
  $A491  E9 A7 C6 02                CALL_abs_imm1          $C6A7 (draw_fmt_de18) {bytecode}, $02
 >$A495  AA 5C B2                   PUSH_abs               $B25C
  $A498  8E 96 B2                   PUSH_imm2              $B296
  $A49B  E9 87 C6 04                CALL_abs_imm1          $C687 (draw_format) {bytecode}, $04
  $A49F  60                         PUSH_qimm   ; inline operand = 0
  $A4A0  E9 A7 C6 02                CALL_abs_imm1          $C6A7 (draw_fmt_de18) {bytecode}, $02
 >$A4A4  AC D5 CE                   CALL_abs               $CED5 (msgbox_de4c) {bytecode}
  $A4A7  8E A4 B2                   PUSH_imm2              $B2A4 (msg_go_where)
  $A4AA  E9 8B CF 02                CALL_abs_imm1          $CF8B (draw_label_de6c) {bytecode}, $02
  $A4AE  65                         PUSH_qimm   ; inline operand = 5
  $A4AF  61                         PUSH_qimm   ; inline operand = 1
  $A4B0  60                         PUSH_qimm   ; inline operand = 0
  $A4B1  6A                         PUSH_qimm   ; inline operand = 10
  $A4B2  62                         PUSH_qimm   ; inline operand = 2
  $A4B3  65                         PUSH_qimm   ; inline operand = 5
  $A4B4  8E 86 A4                   PUSH_imm2              $A486
  $A4B7  8E F0 00                   PUSH_imm2              $00F0
  $A4BA  62                         PUSH_qimm   ; inline operand = 2
  $A4BB  E9 18 C1 12                CALL_abs_imm1          $C118 (call_in_bank) {native}, $12
  $A4BF  85 F7                      STORE_near             $F7
  $A4C1  41                         LOADL_qimm   ; inline operand = 1
  $A4C2  A8 BC 79                   STORE_abs              $79BC (menu_init_flag)
  $A4C5  81 F7                      LOADL_near             $F7
  $A4C7  8B FF                      BYTE_LOADR_imm1        -1
  $A4C9  C0                         CMPEQ
  $A4CA  D7 A4 A4                   JUMPT_abs              $A4A4
  $A4CD  0B                         LOADL_quick   ; inline operand = 11
  $A4CE  D8 D5 A4                   JUMPF_abs              $A4D5
  $A4D1  40                         LOADL_qimm   ; inline operand = 0
  $A4D2  D6 D9 A4                   JUMP_abs               $A4D9
 >$A4D5  81 F7                      LOADL_near             $F7
  $A4D7  55                         LOADR_qimm   ; inline operand = 5
  $A4D8  C0                         CMPEQ
 >$A4D9  D7 A4 A4                   JUMPT_abs              $A4A4
  $A4DC  0A                         LOADL_quick   ; inline operand = 10
  $A4DD  D8 E4 A4                   JUMPF_abs              $A4E4
  $A4E0  40                         LOADL_qimm   ; inline operand = 0
  $A4E1  D6 E8 A4                   JUMP_abs               $A4E8
 >$A4E4  81 F7                      LOADL_near             $F7
  $A4E6  54                         LOADR_qimm   ; inline operand = 4
  $A4E7  C0                         CMPEQ
 >$A4E8  D7 A4 A4                   JUMPT_abs              $A4A4
  $A4EB  40                         LOADL_qimm   ; inline operand = 0
  $A4EC  A8 BC 79                   STORE_abs              $79BC (menu_init_flag)
  $A4EF  41                         LOADL_qimm   ; inline operand = 1
  $A4F0  29                         STORE_quick   ; inline operand = 9
  $A4F1  81 F7                      LOADL_near             $F7
  $A4F3  51                         LOADR_qimm   ; inline operand = 1
  $A4F4  C8                         UCMPGT
  $A4F5  D8 1D A5                   JUMPF_abs              $A51D
  $A4F8  AC 15 CF                   CALL_abs               $CF15 (msgbox_de5c) {bytecode}
  $A4FB  81 F7                      LOADL_near             $F7
  $A4FD  8F FE                      BYTE_ADD_imm1          -2
  $A4FF  D2                         LSHIFT1
  $A500  8C 56 B2                   LOADR_imm2             $B256
  $A503  BB                         ADD
  $A504  B0                         DEREF
  $A505  B3                         PUSHL
  $A506  8E AF B2                   PUSH_imm2              $B2AF
  $A509  E9 35 CF 04                CALL_abs_imm1          $CF35 (draw_titled_de64) {bytecode}, $04
  $A50D  3C                         PUSH_quick   ; inline operand = 12
  $A50E  81 F7                      LOADL_near             $F7
  $A510  8F FE                      BYTE_ADD_imm1          -2
  $A512  D2                         LSHIFT1
  $A513  8C C5 B3                   LOADR_imm2             $B3C5 (dispatch_market)
  $A516  BB                         ADD
  $A517  B0                         DEREF
  $A518  EA 02                      CALLPTR_imm1           $02
  $A51A  D6 48 A4                   JUMP_abs               $A448
 >$A51D  AC A5 DC                   CALL_abs               $DCA5 (play_scenario_music) {bytecode}
  $A520  6C                         PUSH_qimm   ; inline operand = 12
  $A521  0C                         LOADL_quick   ; inline operand = 12
  $A522  8F 16                      BYTE_ADD_imm1          +22
  $A524  B0                         DEREF
  $A525  B3                         PUSHL
  $A526  E9 89 8C 04                CALL_abs_imm1          $8C89 {native}, $04
  $A52A  4C                         LOADL_qimm   ; inline operand = 12
  $A52B  CF                         RETURN

; ============================================================
; sub $A52C   (frame_off=-2, body @ $A531)
; ============================================================
  $A531  0C                         LOADL_quick   ; inline operand = 12
  $A532  8F 16                      BYTE_ADD_imm1          +22
  $A534  B0                         DEREF
  $A535  2B                         STORE_quick   ; inline operand = 11
  $A536  40                         LOADL_qimm   ; inline operand = 0
  $A537  A8 CA 79                   STORE_abs              $79CA (map_focus)
  $A53A  0B                         LOADL_quick   ; inline operand = 11
  $A53B  D8 7C A5                   JUMPF_abs              $A57C
  $A53E  6C                         PUSH_qimm   ; inline operand = 12
  $A53F  3B                         PUSH_quick   ; inline operand = 11
  $A540  8E A2 A1                   PUSH_imm2              $A1A2
  $A543  8E F0 00                   PUSH_imm2              $00F0
  $A546  62                         PUSH_qimm   ; inline operand = 2
  $A547  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
  $A54B  D7 5A A5                   JUMPT_abs              $A55A
  $A54E  61                         PUSH_qimm   ; inline operand = 1
  $A54F  E9 5A D6 02                CALL_abs_imm1          $D65A (delay_abortable) {bytecode}, $02
  $A553  AC F5 CE                   CALL_abs               $CEF5 (msgbox_de54) {bytecode}
  $A556  8A FF 00                   LOADL_imm2             $00FF
  $A559  CF                         RETURN
 >$A55A  8E 9A B2                   PUSH_imm2              $B29A (msg_travel)
  $A55D  E9 8B CF 02                CALL_abs_imm1          $CF8B (draw_label_de6c) {bytecode}, $02
  $A561  AC 89 CE                   CALL_abs               $CE89 (confirm_dialog_de3a) {bytecode}
  $A564  D7 76 A5                   JUMPT_abs              $A576
  $A567  8E 09 A5                   PUSH_imm2              $A509
  $A56A  8E E2 00                   PUSH_imm2              $00E2
  $A56D  62                         PUSH_qimm   ; inline operand = 2
  $A56E  E9 18 C1 06                CALL_abs_imm1          $C118 (call_in_bank) {native}, $06
  $A572  8A FF 00                   LOADL_imm2             $00FF
  $A575  CF                         RETURN
 >$A576  3C                         PUSH_quick   ; inline operand = 12
  $A577  E9 28 A4 02                CALL_abs_imm1          $A428 (cmd_travel) {bytecode}, $02
  $A57B  CF                         RETURN
 >$A57C  0C                         LOADL_quick   ; inline operand = 12
  $A57D  A8 CA 79                   STORE_abs              $79CA (map_focus)
  $A580  8A FF 00                   LOADL_imm2             $00FF
  $A583  CF                         RETURN

; ============================================================
; sub $A584   (frame_off=-12, body @ $A589)
; ============================================================
  $A589  61                         PUSH_qimm   ; inline operand = 1
  $A58A  E9 5B 8B 02                CALL_abs_imm1          $8B5B {native}, $02
  $A58E  3C                         PUSH_quick   ; inline operand = 12
  $A58F  8E AC B7                   PUSH_imm2              $B7AC (msg_d_people_total)
  $A592  E9 87 C6 04                CALL_abs_imm1          $C687 (draw_format) {bytecode}, $04
  $A596  0C                         LOADL_quick   ; inline operand = 12
  $A597  57                         LOADR_qimm   ; inline operand = 7
  $A598  C8                         UCMPGT
  $A599  D8 D1 A5                   JUMPF_abs              $A5D1
  $A59C  0C                         LOADL_quick   ; inline operand = 12
  $A59D  26                         STORE_quick   ; inline operand = 6
  $A59E  40                         LOADL_qimm   ; inline operand = 0
  $A59F  D6 C8 A5                   JUMP_abs               $A5C8
 >$A5A2  36                         PUSH_quick   ; inline operand = 6
  $A5A3  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $A5A7  28                         STORE_quick   ; inline operand = 8
  $A5A8  36                         PUSH_quick   ; inline operand = 6
  $A5A9  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $A5AD  27                         STORE_quick   ; inline operand = 7
  $A5AE  08                         LOADL_quick   ; inline operand = 8
  $A5AF  D2                         LSHIFT1
  $A5B0  1D                         LOADR_quick   ; inline operand = 13
  $A5B1  BB                         ADD
  $A5B2  B0                         DEREF
  $A5B3  2A                         STORE_quick   ; inline operand = 10
  $A5B4  08                         LOADL_quick   ; inline operand = 8
  $A5B5  D2                         LSHIFT1
  $A5B6  1D                         LOADR_quick   ; inline operand = 13
  $A5B7  BB                         ADD
  $A5B8  B3                         PUSHL
  $A5B9  07                         LOADL_quick   ; inline operand = 7
  $A5BA  D2                         LSHIFT1
  $A5BB  1D                         LOADR_quick   ; inline operand = 13
  $A5BC  BB                         ADD
  $A5BD  B0                         DEREF
  $A5BE  B1                         POPSTORE
  $A5BF  07                         LOADL_quick   ; inline operand = 7
  $A5C0  D2                         LSHIFT1
  $A5C1  1D                         LOADR_quick   ; inline operand = 13
  $A5C2  BB                         ADD
  $A5C3  B3                         PUSHL
  $A5C4  0A                         LOADL_quick   ; inline operand = 10
  $A5C5  B1                         POPSTORE
  $A5C6  09                         LOADL_quick   ; inline operand = 9
  $A5C7  D0                         INC
 >$A5C8  29                         STORE_quick   ; inline operand = 9
  $A5C9  09                         LOADL_quick   ; inline operand = 9
  $A5CA  1C                         LOADR_quick   ; inline operand = 12
  $A5CB  C6                         UCMPLT
  $A5CC  D7 A2 A5                   JUMPT_abs              $A5A2
  $A5CF  47                         LOADL_qimm   ; inline operand = 7
  $A5D0  2C                         STORE_quick   ; inline operand = 12
 >$A5D1  40                         LOADL_qimm   ; inline operand = 0
  $A5D2  D6 2D A6                   JUMP_abs               $A62D
 >$A5D5  0D                         LOADL_quick   ; inline operand = 13
  $A5D6  B0                         DEREF
  $A5D7  74                         ADD_qimm   ; inline operand = 4
  $A5D8  D3                         BYTE_DEREF
  $A5D9  8B 18                      BYTE_LOADR_imm1        +24
  $A5DB  B5                         MULT
  $A5DC  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $A5DF  BB                         ADD
  $A5E0  2B                         STORE_quick   ; inline operand = 11
  $A5E1  09                         LOADL_quick   ; inline operand = 9
  $A5E2  51                         LOADR_qimm   ; inline operand = 1
  $A5E3  DA                         AND
  $A5E4  D8 EB A5                   JUMPF_abs              $A5EB
  $A5E7  42                         LOADL_qimm   ; inline operand = 2
  $A5E8  D6 EC A5                   JUMP_abs               $A5EC
 >$A5EB  40                         LOADL_qimm   ; inline operand = 0
 >$A5EC  B3                         PUSHL
  $A5ED  E9 A7 C6 02                CALL_abs_imm1          $C6A7 (draw_fmt_de18) {bytecode}, $02
  $A5F1  09                         LOADL_quick   ; inline operand = 9
  $A5F2  D2                         LSHIFT1
  $A5F3  73                         ADD_qimm   ; inline operand = 3
  $A5F4  B3                         PUSHL
  $A5F5  63                         PUSH_qimm   ; inline operand = 3
  $A5F6  E9 3A C4 04                CALL_abs_imm1          $C43A (set_cursor_xy) {bytecode}, $04
  $A5FA  0D                         LOADL_quick   ; inline operand = 13
  $A5FB  B0                         DEREF
  $A5FC  B3                         PUSHL
  $A5FD  E9 0E 83 02                CALL_abs_imm1          $830E {native}, $02
  $A601  B3                         PUSHL
  $A602  0B                         LOADL_quick   ; inline operand = 11
  $A603  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $A606  BC                         SUB
  $A607  8B 18                      BYTE_LOADR_imm1        +24
  $A609  B8                         UDIV
  $A60A  D0                         INC
  $A60B  B3                         PUSHL
  $A60C  8E C1 B7                   PUSH_imm2              $B7C1 (msg_the)
  $A60F  E9 87 C6 06                CALL_abs_imm1          $C687 (draw_format) {bytecode}, $06
  $A613  09                         LOADL_quick   ; inline operand = 9
  $A614  D2                         LSHIFT1
  $A615  74                         ADD_qimm   ; inline operand = 4
  $A616  B3                         PUSHL
  $A617  6E                         PUSH_qimm   ; inline operand = 14
  $A618  E9 3A C4 04                CALL_abs_imm1          $C43A (set_cursor_xy) {bytecode}, $04
  $A61C  0D                         LOADL_quick   ; inline operand = 13
  $A61D  B0                         DEREF
  $A61E  B3                         PUSHL
  $A61F  E9 B8 D1 02                CALL_abs_imm1          $D1B8 (load_char_record) {bytecode}, $02
  $A623  B3                         PUSHL
  $A624  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
  $A628  0D                         LOADL_quick   ; inline operand = 13
  $A629  72                         ADD_qimm   ; inline operand = 2
  $A62A  2D                         STORE_quick   ; inline operand = 13
  $A62B  09                         LOADL_quick   ; inline operand = 9
  $A62C  D0                         INC
 >$A62D  29                         STORE_quick   ; inline operand = 9
  $A62E  09                         LOADL_quick   ; inline operand = 9
  $A62F  1C                         LOADR_quick   ; inline operand = 12
  $A630  C6                         UCMPLT
  $A631  D7 D5 A5                   JUMPT_abs              $A5D5
  $A634  AC 15 CF                   CALL_abs               $CF15 (msgbox_de5c) {bytecode}
  $A637  8E CC B7                   PUSH_imm2              $B7CC (msg_rumor_has_it_that_thesepeople)
  $A63A  E9 99 CF 02                CALL_abs_imm1          $CF99 (draw_label_de6c_2) {bytecode}, $02
  $A63E  8D 19                      BYTE_PUSH_imm1         +25
  $A640  6D                         PUSH_qimm   ; inline operand = 13
  $A641  E9 E9 82 04                CALL_abs_imm1          $82E9 {native}, $04
  $A645  60                         PUSH_qimm   ; inline operand = 0
  $A646  E9 5B 8B 02                CALL_abs_imm1          $8B5B {native}, $02
  $A64A  CF                         RETURN

; ============================================================
; sub $A64B   (frame_off=-4, body @ $A650)
; ============================================================
  $A650  AC B9 CF                   CALL_abs               $CFB9 (clear_status_line) {bytecode}
  $A653  8E 05 B8                   PUSH_imm2              $B805 (msg_namec2_position)
  $A656  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
  $A65A  40                         LOADL_qimm   ; inline operand = 0
  $A65B  2B                         STORE_quick   ; inline operand = 11
  $A65C  45                         LOADL_qimm   ; inline operand = 5
  $A65D  2A                         STORE_quick   ; inline operand = 10
  $A65E  D6 95 A6                   JUMP_abs               $A695
 >$A661  3A                         PUSH_quick   ; inline operand = 10
  $A662  64                         PUSH_qimm   ; inline operand = 4
  $A663  E9 3A C4 04                CALL_abs_imm1          $C43A (set_cursor_xy) {bytecode}, $04
  $A667  0C                         LOADL_quick   ; inline operand = 12
  $A668  B0                         DEREF
  $A669  B3                         PUSHL
  $A66A  E9 0E 83 02                CALL_abs_imm1          $830E {native}, $02
  $A66E  B3                         PUSHL
  $A66F  0C                         LOADL_quick   ; inline operand = 12
  $A670  B0                         DEREF
  $A671  B3                         PUSHL
  $A672  E9 B8 D1 02                CALL_abs_imm1          $D1B8 (load_char_record) {bytecode}, $02
  $A676  B3                         PUSHL
  $A677  8E 1F B8                   PUSH_imm2              $B81F
  $A67A  E9 87 C6 06                CALL_abs_imm1          $C687 (draw_format) {bytecode}, $06
  $A67E  0E                         LOADL_quick   ; inline operand = 14
  $A67F  D1                         DEC
  $A680  2E                         STORE_quick   ; inline operand = 14
  $A681  0D                         LOADL_quick   ; inline operand = 13
  $A682  D0                         INC
  $A683  2D                         STORE_quick   ; inline operand = 13
  $A684  0E                         LOADL_quick   ; inline operand = 14
  $A685  50                         LOADR_qimm   ; inline operand = 0
  $A686  C7                         UCMPLE
  $A687  D7 9B A6                   JUMPT_abs              $A69B
  $A68A  0C                         LOADL_quick   ; inline operand = 12
  $A68B  72                         ADD_qimm   ; inline operand = 2
  $A68C  2C                         STORE_quick   ; inline operand = 12
  $A68D  0B                         LOADL_quick   ; inline operand = 11
  $A68E  D0                         INC
  $A68F  2B                         STORE_quick   ; inline operand = 11
  $A690  D1                         DEC
  $A691  0A                         LOADL_quick   ; inline operand = 10
  $A692  D0                         INC
  $A693  2A                         STORE_quick   ; inline operand = 10
  $A694  D1                         DEC
 >$A695  0B                         LOADL_quick   ; inline operand = 11
  $A696  5D                         LOADR_qimm   ; inline operand = 13
  $A697  C6                         UCMPLT
  $A698  D7 61 A6                   JUMPT_abs              $A661
 >$A69B  A4 FC 7A                   LOADL_abs              $7AFC (list_page_max)
  $A69E  D0                         INC
  $A69F  B3                         PUSHL
  $A6A0  A4 FE 7A                   LOADL_abs              $7AFE (list_page)
  $A6A3  D0                         INC
  $A6A4  B3                         PUSHL
  $A6A5  8E 2F B8                   PUSH_imm2              $B82F
  $A6A8  E9 87 C6 06                CALL_abs_imm1          $C687 (draw_format) {bytecode}, $06
  $A6AC  CF                         RETURN

; ============================================================
; sub $A6AD   (frame_off=-4, body @ $A6B2)
; ============================================================
  $A6B2  8A 47 79                   LOADL_imm2             $7947 (officer_list_buf)
  $A6B5  2B                         STORE_quick   ; inline operand = 11
  $A6B6  8E F3 D2                   PUSH_imm2              $D2F3 (officer_next2)
  $A6B9  3B                         PUSH_quick   ; inline operand = 11
  $A6BA  3D                         PUSH_quick   ; inline operand = 13
  $A6BB  E9 5B D4 06                CALL_abs_imm1          $D45B (build_officer_list) {bytecode}, $06
  $A6BF  2A                         STORE_quick   ; inline operand = 10
  $A6C0  0A                         LOADL_quick   ; inline operand = 10
  $A6C1  D7 DB A6                   JUMPT_abs              $A6DB
  $A6C4  8D 1D                      BYTE_PUSH_imm1         +29
  $A6C6  8E 45 A2                   PUSH_imm2              $A245
  $A6C9  8E E2 00                   PUSH_imm2              $00E2
  $A6CC  62                         PUSH_qimm   ; inline operand = 2
  $A6CD  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $A6D1  61                         PUSH_qimm   ; inline operand = 1
  $A6D2  E9 5A D6 02                CALL_abs_imm1          $D65A (delay_abortable) {bytecode}, $02
  $A6D6  AC F5 CE                   CALL_abs               $CEF5 (msgbox_de54) {bytecode}
  $A6D9  40                         LOADL_qimm   ; inline operand = 0
  $A6DA  CF                         RETURN
 >$A6DB  61                         PUSH_qimm   ; inline operand = 1
  $A6DC  E9 5B 8B 02                CALL_abs_imm1          $8B5B {native}, $02
  $A6E0  8E 4B A6                   PUSH_imm2              $A64B (draw_officer_select_rows)
  $A6E3  8E F3 D2                   PUSH_imm2              $D2F3 (officer_next2)
  $A6E6  3D                         PUSH_quick   ; inline operand = 13
  $A6E7  3C                         PUSH_quick   ; inline operand = 12
  $A6E8  E9 AA 8C 08                CALL_abs_imm1          $8CAA {native}, $08
  $A6EC  CF                         RETURN

; ============================================================
; sub $A6ED   (frame_off=-45, body @ $A6F2)
; ============================================================
  $A6F2  3C                         PUSH_quick   ; inline operand = 12
  $A6F3  E9 14 D0 02                CALL_abs_imm1          $D014 (list_count) {bytecode}, $02
  $A6F7  B3                         PUSHL
  $A6F8  3C                         PUSH_quick   ; inline operand = 12
  $A6F9  8E 03 A0                   PUSH_imm2              $A003 (cmd_dispatch)
  $A6FC  8E F0 00                   PUSH_imm2              $00F0
  $A6FF  62                         PUSH_qimm   ; inline operand = 2
  $A700  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $A704  55                         LOADR_qimm   ; inline operand = 5
  $A705  B5                         MULT
  $A706  B4                         POPR
  $A707  C7                         UCMPLE
  $A708  D8 19 A7                   JUMPF_abs              $A719
  $A70B  8D 1E                      BYTE_PUSH_imm1         +30
  $A70D  8E 45 A2                   PUSH_imm2              $A245
  $A710  8E E2 00                   PUSH_imm2              $00E2
  $A713  62                         PUSH_qimm   ; inline operand = 2
  $A714  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $A718  CF                         RETURN
 >$A719  8D 20                      BYTE_PUSH_imm1         +32
  $A71B  DE D3 FF                   LEAL_far               $FFD3
  $A71E  B3                         PUSHL
  $A71F  8E E6 79                   PUSH_imm2              $79E6 (palette_buf)
  $A722  E9 CD E2 06                CALL_abs_imm1          $E2CD (memmove) {bytecode}, $06
  $A726  3C                         PUSH_quick   ; inline operand = 12
  $A727  8E 85 B8                   PUSH_imm2              $B885 (msg_recruit_who)
  $A72A  E9 AD A6 04                CALL_abs_imm1          $A6AD (select_recruit_officer) {bytecode}, $04
  $A72E  2B                         STORE_quick   ; inline operand = 11
  $A72F  D7 38 A7                   JUMPT_abs              $A738
  $A732  60                         PUSH_qimm   ; inline operand = 0
  $A733  E9 5B 8B 02                CALL_abs_imm1          $8B5B {native}, $02
  $A737  CF                         RETURN
 >$A738  3B                         PUSH_quick   ; inline operand = 11
  $A739  E9 E4 D4 02                CALL_abs_imm1          $D4E4 (get_char_field16) {bytecode}, $02
  $A73D  A2 F9 FF                   BYTE_STORE_far         $FFF9
  $A740  61                         PUSH_qimm   ; inline operand = 1
  $A741  DE F4 FF                   LEAL_far               $FFF4
  $A744  B3                         PUSHL
  $A745  0B                         LOADL_quick   ; inline operand = 11
  $A746  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $A749  BC                         SUB
  $A74A  8B 12                      BYTE_LOADR_imm1        +18
  $A74C  B8                         UDIV
  $A74D  8B 18                      BYTE_LOADR_imm1        +24
  $A74F  B5                         MULT
  $A750  8C 17 80                   LOADR_imm2             $8017
  $A753  BB                         ADD
  $A754  B3                         PUSHL
  $A755  8E FB 00                   PUSH_imm2              $00FB
  $A758  61                         PUSH_qimm   ; inline operand = 1
  $A759  E9 DC F2 0A                CALL_abs_imm1          $F2DC (memcpy_banked) {native}, $0A
  $A75D  A0 F4 FF                   BYTE_LOADL_far         $FFF4
  $A760  8C 80 00                   LOADR_imm2             $0080
  $A763  DA                         AND
  $A764  29                         STORE_quick   ; inline operand = 9
  $A765  61                         PUSH_qimm   ; inline operand = 1
  $A766  61                         PUSH_qimm   ; inline operand = 1
  $A767  6C                         PUSH_qimm   ; inline operand = 12
  $A768  62                         PUSH_qimm   ; inline operand = 2
  $A769  60                         PUSH_qimm   ; inline operand = 0
  $A76A  8E A5 A7                   PUSH_imm2              $A7A5
  $A76D  8E F0 00                   PUSH_imm2              $00F0
  $A770  62                         PUSH_qimm   ; inline operand = 2
  $A771  E9 18 C1 10                CALL_abs_imm1          $C118 (call_in_bank) {native}, $10
  $A775  8E F3 00                   PUSH_imm2              $00F3
  $A778  8E 24 BA                   PUSH_imm2              $BA24 (msg_re_popular)
  $A77B  8E D8 B7                   PUSH_imm2              $B7D8 (msg_t_that_thesepeople_are_willing)
  $A77E  68                         PUSH_qimm   ; inline operand = 8
  $A77F  8D 1C                      BYTE_PUSH_imm1         +28
  $A781  6C                         PUSH_qimm   ; inline operand = 12
  $A782  62                         PUSH_qimm   ; inline operand = 2
  $A783  68                         PUSH_qimm   ; inline operand = 8
  $A784  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $A788  3B                         PUSH_quick   ; inline operand = 11
  $A789  6D                         PUSH_qimm   ; inline operand = 13
  $A78A  63                         PUSH_qimm   ; inline operand = 3
  $A78B  8E E1 B3                   PUSH_imm2              $B3E1
  $A78E  8E F0 00                   PUSH_imm2              $00F0
  $A791  62                         PUSH_qimm   ; inline operand = 2
  $A792  E9 18 C1 0C                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0C
  $A796  63                         PUSH_qimm   ; inline operand = 3
  $A797  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $A79B  85 F5                      STORE_near             $F5
  $A79D  3B                         PUSH_quick   ; inline operand = 11
  $A79E  0C                         LOADL_quick   ; inline operand = 12
  $A79F  8F 16                      BYTE_ADD_imm1          +22
  $A7A1  B0                         DEREF
  $A7A2  B3                         PUSHL
  $A7A3  8E 5D A2                   PUSH_imm2              $A25D
  $A7A6  8E E2 00                   PUSH_imm2              $00E2
  $A7A9  62                         PUSH_qimm   ; inline operand = 2
  $A7AA  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
  $A7AE  D8 18 A8                   JUMPF_abs              $A818
  $A7B1  0B                         LOADL_quick   ; inline operand = 11
  $A7B2  73                         ADD_qimm   ; inline operand = 3
  $A7B3  B3                         PUSHL
  $A7B4  3C                         PUSH_quick   ; inline operand = 12
  $A7B5  E9 FD CF 02                CALL_abs_imm1          $CFFD (subordinate_field3) {bytecode}, $02
  $A7B9  D4                         BYTE_POPSTORE
  $A7BA  0B                         LOADL_quick   ; inline operand = 11
  $A7BB  8F 11                      BYTE_ADD_imm1          +17
  $A7BD  D3                         BYTE_DEREF
  $A7BE  8B 3F                      BYTE_LOADR_imm1        +63
  $A7C0  DA                         AND
  $A7C1  8B 37                      BYTE_LOADR_imm1        +55
  $A7C3  C0                         CMPEQ
  $A7C4  D7 D8 A7                   JUMPT_abs              $A7D8
  $A7C7  0B                         LOADL_quick   ; inline operand = 11
  $A7C8  8F 11                      BYTE_ADD_imm1          +17
  $A7CA  D3                         BYTE_DEREF
  $A7CB  8B 3F                      BYTE_LOADR_imm1        +63
  $A7CD  DA                         AND
  $A7CE  8B 21                      BYTE_LOADR_imm1        +33
  $A7D0  C0                         CMPEQ
  $A7D1  D7 D8 A7                   JUMPT_abs              $A7D8
  $A7D4  40                         LOADL_qimm   ; inline operand = 0
  $A7D5  D6 D9 A7                   JUMP_abs               $A7D9
 >$A7D8  41                         LOADL_qimm   ; inline operand = 1
 >$A7D9  2A                         STORE_quick   ; inline operand = 10
  $A7DA  0B                         LOADL_quick   ; inline operand = 11
  $A7DB  7D                         ADD_qimm   ; inline operand = 13
  $A7DC  B3                         PUSHL
  $A7DD  A5 F9 71                   BYTE_LOADL_abs         $71F9 (difficulty)
  $A7E0  B3                         PUSHL
  $A7E1  0A                         LOADL_quick   ; inline operand = 10
  $A7E2  D8 EA A7                   JUMPF_abs              $A7EA
  $A7E5  89 1E                      BYTE_LOADL_imm1        +30
  $A7E7  D6 EC A7                   JUMP_abs               $A7EC
 >$A7EA  89 19                      BYTE_LOADL_imm1        +25
 >$A7EC  B3                         PUSHL
  $A7ED  66                         PUSH_qimm   ; inline operand = 6
  $A7EE  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $A7F2  B4                         POPR
  $A7F3  BB                         ADD
  $A7F4  B4                         POPR
  $A7F5  BC                         SUB
  $A7F6  D4                         BYTE_POPSTORE
  $A7F7  65                         PUSH_qimm   ; inline operand = 5
  $A7F8  3B                         PUSH_quick   ; inline operand = 11
  $A7F9  E9 18 D2 04                CALL_abs_imm1          $D218 (set_officer_type) {bytecode}, $04
  $A7FD  3B                         PUSH_quick   ; inline operand = 11
  $A7FE  3C                         PUSH_quick   ; inline operand = 12
  $A7FF  3C                         PUSH_quick   ; inline operand = 12
  $A800  E9 7F DA 06                CALL_abs_imm1          $DA7F (list_relink_u2_i0) {bytecode}, $06
  $A804  8A 3F B8                   LOADL_imm2             $B83F (msg_s_hasdecided_to_join_your)
  $A807  85 F7                      STORE_near             $F7
  $A809  4F                         LOADL_qimm   ; inline operand = 15
  $A80A  CD                         SWAP
  $A80B  81 F5                      LOADL_near             $F5
  $A80D  BB                         ADD
  $A80E  85 F5                      STORE_near             $F5
  $A810  09                         LOADL_quick   ; inline operand = 9
  $A811  D7 3F A8                   JUMPT_abs              $A83F
  $A814  41                         LOADL_qimm   ; inline operand = 1
  $A815  D6 3D A8                   JUMP_abs               $A83D
 >$A818  8D 32                      BYTE_PUSH_imm1         +50
  $A81A  E9 97 DC 02                CALL_abs_imm1          $DC97 (roll_percent) {bytecode}, $02
  $A81E  D8 33 A8                   JUMPF_abs              $A833
  $A821  61                         PUSH_qimm   ; inline operand = 1
  $A822  3C                         PUSH_quick   ; inline operand = 12
  $A823  E9 FD CF 02                CALL_abs_imm1          $CFFD (subordinate_field3) {bytecode}, $02
  $A827  8B 12                      BYTE_LOADR_imm1        +18
  $A829  B5                         MULT
  $A82A  8C 13 60                   LOADR_imm2             $6013 (char0_popularity)
  $A82D  BB                         ADD
  $A82E  B3                         PUSHL
  $A82F  E9 75 E1 04                CALL_abs_imm1          $E175 (sub_word_saturating) {bytecode}, $04
 >$A833  8A 63 B8                   LOADL_imm2             $B863 (msg_it_is_impossible_to_recruit)
  $A836  85 F7                      STORE_near             $F7
  $A838  09                         LOADL_quick   ; inline operand = 9
  $A839  D7 3F A8                   JUMPT_abs              $A83F
  $A83C  40                         LOADL_qimm   ; inline operand = 0
 >$A83D  85 F5                      STORE_near             $F5
 >$A83F  8E F3 00                   PUSH_imm2              $00F3
  $A842  60                         PUSH_qimm   ; inline operand = 0
  $A843  8E B8 B8                   PUSH_imm2              $B8B8
  $A846  66                         PUSH_qimm   ; inline operand = 6
  $A847  8D 15                      BYTE_PUSH_imm1         +21
  $A849  6D                         PUSH_qimm   ; inline operand = 13
  $A84A  68                         PUSH_qimm   ; inline operand = 8
  $A84B  68                         PUSH_qimm   ; inline operand = 8
  $A84C  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $A850  6E                         PUSH_qimm   ; inline operand = 14
  $A851  69                         PUSH_qimm   ; inline operand = 9
  $A852  E9 3A C4 04                CALL_abs_imm1          $C43A (set_cursor_xy) {bytecode}, $04
  $A856  09                         LOADL_quick   ; inline operand = 9
  $A857  D8 74 A8                   JUMPF_abs              $A874
  $A85A  A0 F9 FF                   BYTE_LOADL_far         $FFF9
  $A85D  53                         LOADR_qimm   ; inline operand = 3
  $A85E  B5                         MULT
  $A85F  CD                         SWAP
  $A860  81 F5                      LOADL_near             $F5
  $A862  BB                         ADD
  $A863  85 F5                      STORE_near             $F5
  $A865  81 F5                      LOADL_near             $F5
  $A867  D2                         LSHIFT1
  $A868  8C DA B3                   LOADR_imm2             $B3DA
  $A86B  BB                         ADD
  $A86C  B0                         DEREF
  $A86D  B3                         PUSHL
  $A86E  8E 92 B8                   PUSH_imm2              $B892
  $A871  D6 80 A8                   JUMP_abs               $A880
 >$A874  81 F5                      LOADL_near             $F5
  $A876  D2                         LSHIFT1
  $A877  8C 4D B7                   LOADR_imm2             $B74D (msg_qvbanditry_justisn_t_the_lifefor)
  $A87A  BB                         ADD
  $A87B  B0                         DEREF
  $A87C  B3                         PUSHL
  $A87D  8E 9B B8                   PUSH_imm2              $B89B
 >$A880  E9 87 C6 04                CALL_abs_imm1          $C687 (draw_format) {bytecode}, $04
  $A884  3B                         PUSH_quick   ; inline operand = 11
  $A885  E9 B8 D1 02                CALL_abs_imm1          $D1B8 (load_char_record) {bytecode}, $02
  $A889  B3                         PUSHL
  $A88A  87 F7                      PUSH_near              $F7
  $A88C  E9 35 CF 04                CALL_abs_imm1          $CF35 (draw_titled_de64) {bytecode}, $04
  $A890  8E A4 B8                   PUSH_imm2              $B8A4
  $A893  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
  $A897  8E 42 A8                   PUSH_imm2              $A842
  $A89A  8E F0 00                   PUSH_imm2              $00F0
  $A89D  62                         PUSH_qimm   ; inline operand = 2
  $A89E  E9 18 C1 06                CALL_abs_imm1          $C118 (call_in_bank) {native}, $06
  $A8A2  8D 20                      BYTE_PUSH_imm1         +32
  $A8A4  8E E6 79                   PUSH_imm2              $79E6 (palette_buf)
  $A8A7  DE D3 FF                   LEAL_far               $FFD3
  $A8AA  B3                         PUSHL
  $A8AB  E9 CD E2 06                CALL_abs_imm1          $E2CD (memmove) {bytecode}, $06
  $A8AF  60                         PUSH_qimm   ; inline operand = 0
  $A8B0  E9 5B 8B 02                CALL_abs_imm1          $8B5B {native}, $02
  $A8B4  3C                         PUSH_quick   ; inline operand = 12
  $A8B5  E9 B0 D0 02                CALL_abs_imm1          $D0B0 (count_list_next2) {bytecode}, $02
  $A8B9  B3                         PUSHL
  $A8BA  0C                         LOADL_quick   ; inline operand = 12
  $A8BB  8F 14                      BYTE_ADD_imm1          +20
  $A8BD  D3                         BYTE_DEREF
  $A8BE  B3                         PUSHL
  $A8BF  0C                         LOADL_quick   ; inline operand = 12
  $A8C0  8F 13                      BYTE_ADD_imm1          +19
  $A8C2  D3                         BYTE_DEREF
  $A8C3  B3                         PUSHL
  $A8C4  3C                         PUSH_quick   ; inline operand = 12
  $A8C5  E9 35 D0 02                CALL_abs_imm1          $D035 (list_sum_field16) {bytecode}, $02
  $A8C9  B3                         PUSHL
  $A8CA  3C                         PUSH_quick   ; inline operand = 12
  $A8CB  E9 14 D0 02                CALL_abs_imm1          $D014 (list_count) {bytecode}, $02
  $A8CF  B3                         PUSHL
  $A8D0  8E A7 B8                   PUSH_imm2              $B8A7
  $A8D3  E9 82 CB 0C                CALL_abs_imm1          $CB82 (draw_format_2x) {bytecode}, $0C
  $A8D7  CF                         RETURN

; ============================================================
; sub $A8D8   (frame_off=-18, body @ $A8DD)
; ============================================================
  $A8DD  0D                         LOADL_quick   ; inline operand = 13
  $A8DE  8F 16                      BYTE_ADD_imm1          +22
  $A8E0  B0                         DEREF
  $A8E1  2A                         STORE_quick   ; inline operand = 10
  $A8E2  0A                         LOADL_quick   ; inline operand = 10
  $A8E3  73                         ADD_qimm   ; inline operand = 3
  $A8E4  D3                         BYTE_DEREF
  $A8E5  8B 12                      BYTE_LOADR_imm1        +18
  $A8E7  B5                         MULT
  $A8E8  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $A8EB  BB                         ADD
  $A8EC  2B                         STORE_quick   ; inline operand = 11
  $A8ED  0C                         LOADL_quick   ; inline operand = 12
  $A8EE  8F 11                      BYTE_ADD_imm1          +17
  $A8F0  D3                         BYTE_DEREF
  $A8F1  8B 3F                      BYTE_LOADR_imm1        +63
  $A8F3  DA                         AND
  $A8F4  8B 37                      BYTE_LOADR_imm1        +55
  $A8F6  C0                         CMPEQ
  $A8F7  D7 0B A9                   JUMPT_abs              $A90B
  $A8FA  0C                         LOADL_quick   ; inline operand = 12
  $A8FB  8F 11                      BYTE_ADD_imm1          +17
  $A8FD  D3                         BYTE_DEREF
  $A8FE  8B 3F                      BYTE_LOADR_imm1        +63
  $A900  DA                         AND
  $A901  8B 21                      BYTE_LOADR_imm1        +33
  $A903  C0                         CMPEQ
  $A904  D7 0B A9                   JUMPT_abs              $A90B
  $A907  40                         LOADL_qimm   ; inline operand = 0
  $A908  D6 0C A9                   JUMP_abs               $A90C
 >$A90B  41                         LOADL_qimm   ; inline operand = 1
 >$A90C  23                         STORE_quick   ; inline operand = 3
  $A90D  03                         LOADL_quick   ; inline operand = 3
  $A90E  D8 16 A9                   JUMPF_abs              $A916
  $A911  89 19                      BYTE_LOADL_imm1        +25
  $A913  D6 17 A9                   JUMP_abs               $A917
 >$A916  4F                         LOADL_qimm   ; inline operand = 15
 >$A917  29                         STORE_quick   ; inline operand = 9
  $A918  03                         LOADL_quick   ; inline operand = 3
  $A919  D8 20 A9                   JUMPF_abs              $A920
  $A91C  44                         LOADL_qimm   ; inline operand = 4
  $A91D  D6 21 A9                   JUMP_abs               $A921
 >$A920  46                         LOADL_qimm   ; inline operand = 6
 >$A921  B3                         PUSHL
  $A922  3C                         PUSH_quick   ; inline operand = 12
  $A923  E9 8C D1 02                CALL_abs_imm1          $D18C (get_char_field23) {bytecode}, $02
  $A927  B4                         POPR
  $A928  B5                         MULT
  $A929  25                         STORE_quick   ; inline operand = 5
  $A92A  0B                         LOADL_quick   ; inline operand = 11
  $A92B  7E                         ADD_qimm   ; inline operand = 14
  $A92C  B0                         DEREF
  $A92D  24                         STORE_quick   ; inline operand = 4
  $A92E  05                         LOADL_quick   ; inline operand = 5
  $A92F  14                         LOADR_quick   ; inline operand = 4
  $A930  C8                         UCMPGT
  $A931  D8 3A A9                   JUMPF_abs              $A93A
  $A934  05                         LOADL_quick   ; inline operand = 5
  $A935  14                         LOADR_quick   ; inline operand = 4
  $A936  BC                         SUB
  $A937  D6 3B A9                   JUMP_abs               $A93B
 >$A93A  40                         LOADL_qimm   ; inline operand = 0
 >$A93B  26                         STORE_quick   ; inline operand = 6
  $A93C  06                         LOADL_quick   ; inline operand = 6
  $A93D  19                         LOADR_quick   ; inline operand = 9
  $A93E  C6                         UCMPLT
  $A93F  D8 81 A9                   JUMPF_abs              $A981
  $A942  65                         PUSH_qimm   ; inline operand = 5
  $A943  03                         LOADL_quick   ; inline operand = 3
  $A944  D8 4B A9                   JUMPF_abs              $A94B
  $A947  43                         LOADL_qimm   ; inline operand = 3
  $A948  D6 4C A9                   JUMP_abs               $A94C
 >$A94B  44                         LOADL_qimm   ; inline operand = 4
 >$A94C  B3                         PUSHL
  $A94D  3C                         PUSH_quick   ; inline operand = 12
  $A94E  E9 34 D2 02                CALL_abs_imm1          $D234 (max_char_stat3) {bytecode}, $02
  $A952  B3                         PUSHL
  $A953  E9 3F E1 06                CALL_abs_imm1          $E13F (muldiv) {bytecode}, $06
  $A957  28                         STORE_quick   ; inline operand = 8
  $A958  6C                         PUSH_qimm   ; inline operand = 12
  $A959  04                         LOADL_quick   ; inline operand = 4
  $A95A  90 96 00                   ADD_imm2               $0096
  $A95D  B3                         PUSHL
  $A95E  E9 BF E3 02                CALL_abs_imm1          $E3BF {native}, $02
  $A962  B3                         PUSHL
  $A963  3C                         PUSH_quick   ; inline operand = 12
  $A964  E9 9F D4 02                CALL_abs_imm1          $D49F (best_stat_index) {bytecode}, $02
  $A968  B3                         PUSHL
  $A969  3A                         PUSH_quick   ; inline operand = 10
  $A96A  E9 5E D1 04                CALL_abs_imm1          $D15E (get_char_stat) {bytecode}, $04
  $A96E  B3                         PUSHL
  $A96F  E9 3F E1 06                CALL_abs_imm1          $E13F (muldiv) {bytecode}, $06
  $A973  27                         STORE_quick   ; inline operand = 7
  $A974  08                         LOADL_quick   ; inline operand = 8
  $A975  72                         ADD_qimm   ; inline operand = 2
  $A976  B3                         PUSHL
  $A977  07                         LOADL_quick   ; inline operand = 7
  $A978  B4                         POPR
  $A979  C6                         UCMPLT
  $A97A  D8 7F A9                   JUMPF_abs              $A97F
  $A97D  41                         LOADL_qimm   ; inline operand = 1
  $A97E  CF                         RETURN
 >$A97F  42                         LOADL_qimm   ; inline operand = 2
  $A980  CF                         RETURN
 >$A981  40                         LOADL_qimm   ; inline operand = 0
  $A982  CF                         RETURN

; ============================================================
; sub $A983   (frame_off=+0, body @ $A988)
; ============================================================
  $A988  0C                         LOADL_quick   ; inline operand = 12
  $A989  76                         ADD_qimm   ; inline operand = 6
  $A98A  B0                         DEREF
  $A98B  B3                         PUSHL
  $A98C  8E CA B8                   PUSH_imm2              $B8CA
  $A98F  E9 82 CB 04                CALL_abs_imm1          $CB82 (draw_format_2x) {bytecode}, $04
  $A993  CF                         RETURN

; ============================================================
; sub $A994   (frame_off=-37, body @ $A999)
; ============================================================
  $A999  0C                         LOADL_quick   ; inline operand = 12
  $A99A  76                         ADD_qimm   ; inline operand = 6
  $A99B  B0                         DEREF
  $A99C  51                         LOADR_qimm   ; inline operand = 1
  $A99D  C6                         UCMPLT
  $A99E  D8 AE A9                   JUMPF_abs              $A9AE
  $A9A1  60                         PUSH_qimm   ; inline operand = 0
  $A9A2  8E 45 A2                   PUSH_imm2              $A245
  $A9A5  8E E2 00                   PUSH_imm2              $00E2
  $A9A8  62                         PUSH_qimm   ; inline operand = 2
  $A9A9  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $A9AD  CF                         RETURN
 >$A9AE  8D 20                      BYTE_PUSH_imm1         +32
  $A9B0  DE DB FF                   LEAL_far               $FFDB
  $A9B3  B3                         PUSHL
  $A9B4  8E E6 79                   PUSH_imm2              $79E6 (palette_buf)
  $A9B7  E9 CD E2 06                CALL_abs_imm1          $E2CD (memmove) {bytecode}, $06
  $A9BB  3C                         PUSH_quick   ; inline operand = 12
  $A9BC  8E D6 B8                   PUSH_imm2              $B8D6 (msg_divine_who_s_thoughts)
  $A9BF  E9 AD A6 04                CALL_abs_imm1          $A6AD (select_recruit_officer) {bytecode}, $04
  $A9C3  2B                         STORE_quick   ; inline operand = 11
  $A9C4  D7 CD A9                   JUMPT_abs              $A9CD
  $A9C7  60                         PUSH_qimm   ; inline operand = 0
  $A9C8  E9 5B 8B 02                CALL_abs_imm1          $8B5B {native}, $02
  $A9CC  CF                         RETURN
 >$A9CD  AC 15 CF                   CALL_abs               $CF15 (msgbox_de5c) {bytecode}
  $A9D0  AC B9 CF                   CALL_abs               $CFB9 (clear_status_line) {bytecode}
  $A9D3  3B                         PUSH_quick   ; inline operand = 11
  $A9D4  64                         PUSH_qimm   ; inline operand = 4
  $A9D5  63                         PUSH_qimm   ; inline operand = 3
  $A9D6  8E E1 B3                   PUSH_imm2              $B3E1
  $A9D9  8E F0 00                   PUSH_imm2              $00F0
  $A9DC  62                         PUSH_qimm   ; inline operand = 2
  $A9DD  E9 18 C1 0C                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0C
  $A9E1  3B                         PUSH_quick   ; inline operand = 11
  $A9E2  E9 0E 83 02                CALL_abs_imm1          $830E {native}, $02
  $A9E6  B3                         PUSHL
  $A9E7  8E ED B8                   PUSH_imm2              $B8ED
  $A9EA  E9 87 C6 04                CALL_abs_imm1          $C687 (draw_format) {bytecode}, $04
  $A9EE  3B                         PUSH_quick   ; inline operand = 11
  $A9EF  E9 B8 D1 02                CALL_abs_imm1          $D1B8 (load_char_record) {bytecode}, $02
  $A9F3  B3                         PUSHL
  $A9F4  8E F9 B8                   PUSH_imm2              $B8F9
  $A9F7  E9 87 C6 04                CALL_abs_imm1          $C687 (draw_format) {bytecode}, $04
  $A9FB  3B                         PUSH_quick   ; inline operand = 11
  $A9FC  0C                         LOADL_quick   ; inline operand = 12
  $A9FD  8F 16                      BYTE_ADD_imm1          +22
  $A9FF  B0                         DEREF
  $AA00  B3                         PUSHL
  $AA01  3C                         PUSH_quick   ; inline operand = 12
  $AA02  3B                         PUSH_quick   ; inline operand = 11
  $AA03  E9 D8 A8 04                CALL_abs_imm1          $A8D8 (calc_recruit_result) {bytecode}, $04
  $AA07  B3                         PUSHL
  $AA08  E9 E5 AC 06                CALL_abs_imm1          $ACE5 (draw_divine_result) {bytecode}, $06
  $AA0C  61                         PUSH_qimm   ; inline operand = 1
  $AA0D  0C                         LOADL_quick   ; inline operand = 12
  $AA0E  76                         ADD_qimm   ; inline operand = 6
  $AA0F  B3                         PUSHL
  $AA10  E9 75 E1 04                CALL_abs_imm1          $E175 (sub_word_saturating) {bytecode}, $04
  $AA14  8D 20                      BYTE_PUSH_imm1         +32
  $AA16  8E E6 79                   PUSH_imm2              $79E6 (palette_buf)
  $AA19  DE DB FF                   LEAL_far               $FFDB
  $AA1C  B3                         PUSHL
  $AA1D  E9 CD E2 06                CALL_abs_imm1          $E2CD (memmove) {bytecode}, $06
  $AA21  60                         PUSH_qimm   ; inline operand = 0
  $AA22  E9 5B 8B 02                CALL_abs_imm1          $8B5B {native}, $02
  $AA26  3C                         PUSH_quick   ; inline operand = 12
  $AA27  E9 83 A9 02                CALL_abs_imm1          $A983 (draw_gold_left) {bytecode}, $02
  $AA2B  CF                         RETURN

; ============================================================
; sub $AA2C   (frame_off=-3, body @ $AA31)
; ============================================================
  $AA31  0C                         LOADL_quick   ; inline operand = 12
  $AA32  8F 11                      BYTE_ADD_imm1          +17
  $AA34  D3                         BYTE_DEREF
  $AA35  8C A0 00                   LOADR_imm2             $00A0
  $AA38  DA                         AND
  $AA39  8C A0 00                   LOADR_imm2             $00A0
  $AA3C  C0                         CMPEQ
  $AA3D  D7 42 AA                   JUMPT_abs              $AA42
  $AA40  40                         LOADL_qimm   ; inline operand = 0
  $AA41  CF                         RETURN
 >$AA42  3C                         PUSH_quick   ; inline operand = 12
  $AA43  E9 8C D1 02                CALL_abs_imm1          $D18C (get_char_field23) {bytecode}, $02
  $AA47  A2 FF FF                   BYTE_STORE_far         $FFFF
  $AA4A  0C                         LOADL_quick   ; inline operand = 12
  $AA4B  8F 11                      BYTE_ADD_imm1          +17
  $AA4D  D3                         BYTE_DEREF
  $AA4E  8B 3F                      BYTE_LOADR_imm1        +63
  $AA50  DA                         AND
  $AA51  8B 21                      BYTE_LOADR_imm1        +33
  $AA53  C0                         CMPEQ
  $AA54  D7 64 AA                   JUMPT_abs              $AA64
  $AA57  0C                         LOADL_quick   ; inline operand = 12
  $AA58  8F 11                      BYTE_ADD_imm1          +17
  $AA5A  D3                         BYTE_DEREF
  $AA5B  8B 3F                      BYTE_LOADR_imm1        +63
  $AA5D  DA                         AND
  $AA5E  8B 37                      BYTE_LOADR_imm1        +55
  $AA60  C0                         CMPEQ
  $AA61  D8 6C AA                   JUMPF_abs              $AA6C
 >$AA64  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $AA67  D2                         LSHIFT1
  $AA68  D2                         LSHIFT1
  $AA69  D6 71 AA                   JUMP_abs               $AA71
 >$AA6C  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $AA6F  56                         LOADR_qimm   ; inline operand = 6
  $AA70  B5                         MULT
 >$AA71  85 FD                      STORE_near             $FD
  $AA73  A4 EC 7B                   LOADL_abs              $7BEC (cell_flags)
  $AA76  73                         ADD_qimm   ; inline operand = 3
  $AA77  D3                         BYTE_DEREF
  $AA78  8B 12                      BYTE_LOADR_imm1        +18
  $AA7A  B5                         MULT
  $AA7B  8C 13 60                   LOADR_imm2             $6013 (char0_popularity)
  $AA7E  BB                         ADD
  $AA7F  B0                         DEREF
  $AA80  7F                         ADD_qimm   ; inline operand = 15
  $AA81  83 FD                      LOADR_near             $FD
  $AA83  C8                         UCMPGT
  $AA84  CF                         RETURN

; ============================================================
; sub $AA85   (frame_off=-8, body @ $AA8A)
; ============================================================
  $AA8A  0C                         LOADL_quick   ; inline operand = 12
  $AA8B  76                         ADD_qimm   ; inline operand = 6
  $AA8C  B0                         DEREF
  $AA8D  5A                         LOADR_qimm   ; inline operand = 10
  $AA8E  C6                         UCMPLT
  $AA8F  D8 9F AA                   JUMPF_abs              $AA9F
  $AA92  60                         PUSH_qimm   ; inline operand = 0
  $AA93  8E 45 A2                   PUSH_imm2              $A245
  $AA96  8E E2 00                   PUSH_imm2              $00E2
  $AA99  62                         PUSH_qimm   ; inline operand = 2
  $AA9A  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $AA9E  CF                         RETURN
 >$AA9F  8E 04 B9                   PUSH_imm2              $B904 (msg_listen_to_rumors)
  $AAA2  E9 8B CF 02                CALL_abs_imm1          $CF8B (draw_label_de6c) {bytecode}, $02
  $AAA6  AC 71 CE                   CALL_abs               $CE71 (confirm_dialog) {bytecode}
  $AAA9  D7 AD AA                   JUMPT_abs              $AAAD
  $AAAC  CF                         RETURN
 >$AAAD  8A EE 7B                   LOADL_imm2             $7BEE (siege_defender)
  $AAB0  2B                         STORE_quick   ; inline operand = 11
  $AAB1  0C                         LOADL_quick   ; inline operand = 12
  $AAB2  8F 16                      BYTE_ADD_imm1          +22
  $AAB4  B0                         DEREF
  $AAB5  A8 EC 7B                   STORE_abs              $7BEC (cell_flags)
  $AAB8  40                         LOADL_qimm   ; inline operand = 0
  $AAB9  28                         STORE_quick   ; inline operand = 8
  $AABA  40                         LOADL_qimm   ; inline operand = 0
  $AABB  29                         STORE_quick   ; inline operand = 9
  $AABC  8A 05 60                   LOADL_imm2             $6005 (char_array)
  $AABF  2A                         STORE_quick   ; inline operand = 10
  $AAC0  D6 DE AA                   JUMP_abs               $AADE
 >$AAC3  3A                         PUSH_quick   ; inline operand = 10
  $AAC4  E9 2C AA 02                CALL_abs_imm1          $AA2C (is_wanderer_available) {bytecode}, $02
  $AAC8  D8 D4 AA                   JUMPF_abs              $AAD4
  $AACB  3B                         PUSH_quick   ; inline operand = 11
  $AACC  0A                         LOADL_quick   ; inline operand = 10
  $AACD  B1                         POPSTORE
  $AACE  0B                         LOADL_quick   ; inline operand = 11
  $AACF  72                         ADD_qimm   ; inline operand = 2
  $AAD0  2B                         STORE_quick   ; inline operand = 11
  $AAD1  09                         LOADL_quick   ; inline operand = 9
  $AAD2  D0                         INC
  $AAD3  29                         STORE_quick   ; inline operand = 9
 >$AAD4  08                         LOADL_quick   ; inline operand = 8
  $AAD5  D0                         INC
  $AAD6  28                         STORE_quick   ; inline operand = 8
  $AAD7  D1                         DEC
  $AAD8  0A                         LOADL_quick   ; inline operand = 10
  $AAD9  8F 12                      BYTE_ADD_imm1          +18
  $AADB  2A                         STORE_quick   ; inline operand = 10
  $AADC  8F EE                      BYTE_ADD_imm1          -18
 >$AADE  08                         LOADL_quick   ; inline operand = 8
  $AADF  8C FF 00                   LOADR_imm2             $00FF
  $AAE2  C6                         UCMPLT
  $AAE3  D7 C3 AA                   JUMPT_abs              $AAC3
  $AAE6  3B                         PUSH_quick   ; inline operand = 11
  $AAE7  40                         LOADL_qimm   ; inline operand = 0
  $AAE8  B1                         POPSTORE
  $AAE9  09                         LOADL_quick   ; inline operand = 9
  $AAEA  D7 FB AA                   JUMPT_abs              $AAFB
  $AAED  8D 1F                      BYTE_PUSH_imm1         +31
  $AAEF  8E 45 A2                   PUSH_imm2              $A245
  $AAF2  8E E2 00                   PUSH_imm2              $00E2
  $AAF5  62                         PUSH_qimm   ; inline operand = 2
  $AAF6  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $AAFA  CF                         RETURN
 >$AAFB  8E EE 7B                   PUSH_imm2              $7BEE (siege_defender)
  $AAFE  39                         PUSH_quick   ; inline operand = 9
  $AAFF  E9 84 A5 04                CALL_abs_imm1          $A584 (show_rumor_results) {bytecode}, $04
  $AB03  6A                         PUSH_qimm   ; inline operand = 10
  $AB04  0C                         LOADL_quick   ; inline operand = 12
  $AB05  76                         ADD_qimm   ; inline operand = 6
  $AB06  B3                         PUSHL
  $AB07  E9 75 E1 04                CALL_abs_imm1          $E175 (sub_word_saturating) {bytecode}, $04
  $AB0B  3C                         PUSH_quick   ; inline operand = 12
  $AB0C  E9 83 A9 02                CALL_abs_imm1          $A983 (draw_gold_left) {bytecode}, $02
  $AB10  CF                         RETURN

; ============================================================
; sub $AB11   (frame_off=+0, body @ $AB16)
; ============================================================
  $AB16  60                         PUSH_qimm   ; inline operand = 0
  $AB17  60                         PUSH_qimm   ; inline operand = 0
  $AB18  61                         PUSH_qimm   ; inline operand = 1
  $AB19  8D 12                      BYTE_PUSH_imm1         +18
  $AB1B  8D 15                      BYTE_PUSH_imm1         +21
  $AB1D  6B                         PUSH_qimm   ; inline operand = 11
  $AB1E  67                         PUSH_qimm   ; inline operand = 7
  $AB1F  E9 3F EE 0E                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0E
  $AB23  60                         PUSH_qimm   ; inline operand = 0
  $AB24  60                         PUSH_qimm   ; inline operand = 0
  $AB25  61                         PUSH_qimm   ; inline operand = 1
  $AB26  8D 1C                      BYTE_PUSH_imm1         +28
  $AB28  8D 16                      BYTE_PUSH_imm1         +22
  $AB2A  62                         PUSH_qimm   ; inline operand = 2
  $AB2B  67                         PUSH_qimm   ; inline operand = 7
  $AB2C  E9 3F EE 0E                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0E
  $AB30  CF                         RETURN

; ============================================================
; sub $AB31   (frame_off=-14, body @ $AB36)
; ============================================================
  $AB36  0C                         LOADL_quick   ; inline operand = 12
  $AB37  76                         ADD_qimm   ; inline operand = 6
  $AB38  B0                         DEREF
  $AB39  50                         LOADR_qimm   ; inline operand = 0
  $AB3A  C7                         UCMPLE
  $AB3B  D8 45 AB                   JUMPF_abs              $AB45
  $AB3E  60                         PUSH_qimm   ; inline operand = 0
  $AB3F  65                         PUSH_qimm   ; inline operand = 5
  $AB40  E9 50 AD 04                CALL_abs_imm1          $AD50 (draw_cmd_result) {bytecode}, $04
  $AB44  CF                         RETURN
 >$AB45  0E                         LOADL_quick   ; inline operand = 14
  $AB46  55                         LOADR_qimm   ; inline operand = 5
  $AB47  C0                         CMPEQ
  $AB48  25                         STORE_quick   ; inline operand = 5
  $AB49  05                         LOADL_quick   ; inline operand = 5
  $AB4A  D8 53 AB                   JUMPF_abs              $AB53
  $AB4D  8A 0F 27                   LOADL_imm2             $270F
  $AB50  D6 56 AB                   JUMP_abs               $AB56
 >$AB53  8A E7 03                   LOADL_imm2             $03E7
 >$AB56  B3                         PUSHL
  $AB57  0D                         LOADL_quick   ; inline operand = 13
  $AB58  B0                         DEREF
  $AB59  B4                         POPR
  $AB5A  C9                         UCMPGE
  $AB5B  D8 65 AB                   JUMPF_abs              $AB65
  $AB5E  60                         PUSH_qimm   ; inline operand = 0
  $AB5F  64                         PUSH_qimm   ; inline operand = 4
  $AB60  E9 50 AD 04                CALL_abs_imm1          $AD50 (draw_cmd_result) {bytecode}, $04
  $AB64  CF                         RETURN
 >$AB65  3E                         PUSH_quick   ; inline operand = 14
  $AB66  3C                         PUSH_quick   ; inline operand = 12
  $AB67  8E 0A A2                   PUSH_imm2              $A20A
  $AB6A  8E E2 00                   PUSH_imm2              $00E2
  $AB6D  62                         PUSH_qimm   ; inline operand = 2
  $AB6E  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
  $AB72  2B                         STORE_quick   ; inline operand = 11
  $AB73  0B                         LOADL_quick   ; inline operand = 11
  $AB74  5A                         LOADR_qimm   ; inline operand = 10
  $AB75  B8                         UDIV
  $AB76  2A                         STORE_quick   ; inline operand = 10
  $AB77  0B                         LOADL_quick   ; inline operand = 11
  $AB78  5A                         LOADR_qimm   ; inline operand = 10
  $AB79  BA                         UMOD
  $AB7A  29                         STORE_quick   ; inline operand = 9
  $AB7B  3B                         PUSH_quick   ; inline operand = 11
  $AB7C  6A                         PUSH_qimm   ; inline operand = 10
  $AB7D  0C                         LOADL_quick   ; inline operand = 12
  $AB7E  76                         ADD_qimm   ; inline operand = 6
  $AB7F  B0                         DEREF
  $AB80  B3                         PUSHL
  $AB81  E9 3F E1 06                CALL_abs_imm1          $E13F (muldiv) {bytecode}, $06
  $AB85  B3                         PUSHL
  $AB86  0D                         LOADL_quick   ; inline operand = 13
  $AB87  B0                         DEREF
  $AB88  B3                         PUSHL
  $AB89  05                         LOADL_quick   ; inline operand = 5
  $AB8A  D8 93 AB                   JUMPF_abs              $AB93
  $AB8D  8A 0F 27                   LOADL_imm2             $270F
  $AB90  D6 96 AB                   JUMP_abs               $AB96
 >$AB93  8A E7 03                   LOADL_imm2             $03E7
 >$AB96  B4                         POPR
  $AB97  BC                         SUB
  $AB98  B3                         PUSHL
  $AB99  E9 A5 F2 04                CALL_abs_imm1          $F2A5 (min16) {native}, $04
  $AB9D  28                         STORE_quick   ; inline operand = 8
  $AB9E  08                         LOADL_quick   ; inline operand = 8
  $AB9F  51                         LOADR_qimm   ; inline operand = 1
  $ABA0  C6                         UCMPLT
  $ABA1  D8 AF AB                   JUMPF_abs              $ABAF
  $ABA4  AC F5 CE                   CALL_abs               $CEF5 (msgbox_de54) {bytecode}
  $ABA7  8E 15 B9                   PUSH_imm2              $B915 (msg_you_don_t_have_the)
  $ABAA  E9 8B CF 02                CALL_abs_imm1          $CF8B (draw_label_de6c) {bytecode}, $02
  $ABAE  CF                         RETURN
 >$ABAF  AC F5 CE                   CALL_abs               $CEF5 (msgbox_de54) {bytecode}
  $ABB2  39                         PUSH_quick   ; inline operand = 9
  $ABB3  3A                         PUSH_quick   ; inline operand = 10
  $ABB4  8E 94 B7                   PUSH_imm2              $B794 (msg_tthe_rate_is)
  $ABB7  E9 35 CF 06                CALL_abs_imm1          $CF35 (draw_titled_de64) {bytecode}, $06
  $ABBB  38                         PUSH_quick   ; inline operand = 8
  $ABBC  61                         PUSH_qimm   ; inline operand = 1
  $ABBD  8E 31 B9                   PUSH_imm2              $B931 (msg_buy_how_much)
  $ABC0  E9 F4 CD 06                CALL_abs_imm1          $CDF4 (prompt_number) {bytecode}, $06
  $ABC4  27                         STORE_quick   ; inline operand = 7
  $ABC5  8B FF                      BYTE_LOADR_imm1        -1
  $ABC7  C0                         CMPEQ
  $ABC8  D8 CF AB                   JUMPF_abs              $ABCF
  $ABCB  AC 11 AB                   CALL_abs               $AB11 (redraw_status_regions) {bytecode}
  $ABCE  CF                         RETURN
 >$ABCF  AC 11 AB                   CALL_abs               $AB11 (redraw_status_regions) {bytecode}
  $ABD2  05                         LOADL_quick   ; inline operand = 5
  $ABD3  D8 FA AB                   JUMPF_abs              $ABFA
  $ABD6  8E 0F 27                   PUSH_imm2              $270F
  $ABD9  37                         PUSH_quick   ; inline operand = 7
  $ABDA  3D                         PUSH_quick   ; inline operand = 13
  $ABDB  E9 63 E1 06                CALL_abs_imm1          $E163 (add_word_clamped) {bytecode}, $06
  $ABDF  0B                         LOADL_quick   ; inline operand = 11
  $ABE0  17                         LOADR_quick   ; inline operand = 7
  $ABE1  B5                         MULT
  $ABE2  5A                         LOADR_qimm   ; inline operand = 10
  $ABE3  BA                         UMOD
  $ABE4  D8 EB AB                   JUMPF_abs              $ABEB
  $ABE7  41                         LOADL_qimm   ; inline operand = 1
  $ABE8  D6 EC AB                   JUMP_abs               $ABEC
 >$ABEB  40                         LOADL_qimm   ; inline operand = 0
 >$ABEC  B3                         PUSHL
  $ABED  6A                         PUSH_qimm   ; inline operand = 10
  $ABEE  37                         PUSH_quick   ; inline operand = 7
  $ABEF  3B                         PUSH_quick   ; inline operand = 11
  $ABF0  E9 3F E1 06                CALL_abs_imm1          $E13F (muldiv) {bytecode}, $06
  $ABF4  B4                         POPR
  $ABF5  BB                         ADD
  $ABF6  B3                         PUSHL
  $ABF7  D6 1A AC                   JUMP_abs               $AC1A
 >$ABFA  8E E7 03                   PUSH_imm2              $03E7
  $ABFD  37                         PUSH_quick   ; inline operand = 7
  $ABFE  3D                         PUSH_quick   ; inline operand = 13
  $ABFF  E9 63 E1 06                CALL_abs_imm1          $E163 (add_word_clamped) {bytecode}, $06
  $AC03  0B                         LOADL_quick   ; inline operand = 11
  $AC04  17                         LOADR_quick   ; inline operand = 7
  $AC05  B5                         MULT
  $AC06  26                         STORE_quick   ; inline operand = 6
  $AC07  06                         LOADL_quick   ; inline operand = 6
  $AC08  5A                         LOADR_qimm   ; inline operand = 10
  $AC09  BA                         UMOD
  $AC0A  D8 11 AC                   JUMPF_abs              $AC11
  $AC0D  41                         LOADL_qimm   ; inline operand = 1
  $AC0E  D6 12 AC                   JUMP_abs               $AC12
 >$AC11  40                         LOADL_qimm   ; inline operand = 0
 >$AC12  B3                         PUSHL
  $AC13  06                         LOADL_quick   ; inline operand = 6
  $AC14  5A                         LOADR_qimm   ; inline operand = 10
  $AC15  B8                         UDIV
  $AC16  B4                         POPR
  $AC17  BC                         SUB
  $AC18  26                         STORE_quick   ; inline operand = 6
  $AC19  36                         PUSH_quick   ; inline operand = 6
 >$AC1A  0C                         LOADL_quick   ; inline operand = 12
  $AC1B  76                         ADD_qimm   ; inline operand = 6
  $AC1C  B3                         PUSHL
  $AC1D  E9 75 E1 04                CALL_abs_imm1          $E175 (sub_word_saturating) {bytecode}, $04
  $AC21  60                         PUSH_qimm   ; inline operand = 0
  $AC22  68                         PUSH_qimm   ; inline operand = 8
  $AC23  E9 50 AD 04                CALL_abs_imm1          $AD50 (draw_cmd_result) {bytecode}, $04
  $AC27  CF                         RETURN

; ============================================================
; sub $AC28   (frame_off=-10, body @ $AC2D)
; ============================================================
  $AC2D  0C                         LOADL_quick   ; inline operand = 12
  $AC2E  76                         ADD_qimm   ; inline operand = 6
  $AC2F  B0                         DEREF
  $AC30  8C 0F 27                   LOADR_imm2             $270F
  $AC33  C9                         UCMPGE
  $AC34  D8 3E AC                   JUMPF_abs              $AC3E
  $AC37  60                         PUSH_qimm   ; inline operand = 0
  $AC38  66                         PUSH_qimm   ; inline operand = 6
  $AC39  E9 50 AD 04                CALL_abs_imm1          $AD50 (draw_cmd_result) {bytecode}, $04
  $AC3D  CF                         RETURN
 >$AC3E  0D                         LOADL_quick   ; inline operand = 13
  $AC3F  B0                         DEREF
  $AC40  50                         LOADR_qimm   ; inline operand = 0
  $AC41  C7                         UCMPLE
  $AC42  D8 4C AC                   JUMPF_abs              $AC4C
  $AC45  60                         PUSH_qimm   ; inline operand = 0
  $AC46  67                         PUSH_qimm   ; inline operand = 7
  $AC47  E9 50 AD 04                CALL_abs_imm1          $AD50 (draw_cmd_result) {bytecode}, $04
  $AC4B  CF                         RETURN
 >$AC4C  3E                         PUSH_quick   ; inline operand = 14
  $AC4D  3C                         PUSH_quick   ; inline operand = 12
  $AC4E  8E 0A A2                   PUSH_imm2              $A20A
  $AC51  8E E2 00                   PUSH_imm2              $00E2
  $AC54  62                         PUSH_qimm   ; inline operand = 2
  $AC55  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
  $AC59  2B                         STORE_quick   ; inline operand = 11
  $AC5A  0B                         LOADL_quick   ; inline operand = 11
  $AC5B  5A                         LOADR_qimm   ; inline operand = 10
  $AC5C  B8                         UDIV
  $AC5D  2A                         STORE_quick   ; inline operand = 10
  $AC5E  0B                         LOADL_quick   ; inline operand = 11
  $AC5F  5A                         LOADR_qimm   ; inline operand = 10
  $AC60  BA                         UMOD
  $AC61  29                         STORE_quick   ; inline operand = 9
  $AC62  0D                         LOADL_quick   ; inline operand = 13
  $AC63  B0                         DEREF
  $AC64  B3                         PUSHL
  $AC65  3B                         PUSH_quick   ; inline operand = 11
  $AC66  6A                         PUSH_qimm   ; inline operand = 10
  $AC67  0C                         LOADL_quick   ; inline operand = 12
  $AC68  76                         ADD_qimm   ; inline operand = 6
  $AC69  B0                         DEREF
  $AC6A  B3                         PUSHL
  $AC6B  8A 0F 27                   LOADL_imm2             $270F
  $AC6E  B4                         POPR
  $AC6F  BC                         SUB
  $AC70  B3                         PUSHL
  $AC71  E9 3F E1 06                CALL_abs_imm1          $E13F (muldiv) {bytecode}, $06
  $AC75  B3                         PUSHL
  $AC76  E9 A5 F2 04                CALL_abs_imm1          $F2A5 (min16) {native}, $04
  $AC7A  28                         STORE_quick   ; inline operand = 8
  $AC7B  08                         LOADL_quick   ; inline operand = 8
  $AC7C  51                         LOADR_qimm   ; inline operand = 1
  $AC7D  C6                         UCMPLT
  $AC7E  D8 8C AC                   JUMPF_abs              $AC8C
  $AC81  AC F5 CE                   CALL_abs               $CEF5 (msgbox_de54) {bytecode}
  $AC84  8E 3F B9                   PUSH_imm2              $B93F (msg_cannot_sell_any_more_w)
  $AC87  E9 8B CF 02                CALL_abs_imm1          $CF8B (draw_label_de6c) {bytecode}, $02
  $AC8B  CF                         RETURN
 >$AC8C  6A                         PUSH_qimm   ; inline operand = 10
  $AC8D  38                         PUSH_quick   ; inline operand = 8
  $AC8E  3B                         PUSH_quick   ; inline operand = 11
  $AC8F  E9 3F E1 06                CALL_abs_imm1          $E13F (muldiv) {bytecode}, $06
  $AC93  51                         LOADR_qimm   ; inline operand = 1
  $AC94  C6                         UCMPLT
  $AC95  D8 A3 AC                   JUMPF_abs              $ACA3
  $AC98  AC F5 CE                   CALL_abs               $CEF5 (msgbox_de54) {bytecode}
  $AC9B  8E 57 B9                   PUSH_imm2              $B957 (msg_selling_would_be_a_waste)
  $AC9E  E9 8B CF 02                CALL_abs_imm1          $CF8B (draw_label_de6c) {bytecode}, $02
  $ACA2  CF                         RETURN
 >$ACA3  AC F5 CE                   CALL_abs               $CEF5 (msgbox_de54) {bytecode}
  $ACA6  39                         PUSH_quick   ; inline operand = 9
  $ACA7  3A                         PUSH_quick   ; inline operand = 10
  $ACA8  8E 94 B7                   PUSH_imm2              $B794 (msg_tthe_rate_is)
  $ACAB  E9 35 CF 06                CALL_abs_imm1          $CF35 (draw_titled_de64) {bytecode}, $06
  $ACAF  38                         PUSH_quick   ; inline operand = 8
  $ACB0  61                         PUSH_qimm   ; inline operand = 1
  $ACB1  8E 73 B9                   PUSH_imm2              $B973 (msg_sell_how_much)
  $ACB4  E9 F4 CD 06                CALL_abs_imm1          $CDF4 (prompt_number) {bytecode}, $06
  $ACB8  27                         STORE_quick   ; inline operand = 7
  $ACB9  8B FF                      BYTE_LOADR_imm1        -1
  $ACBB  C0                         CMPEQ
  $ACBC  D8 C3 AC                   JUMPF_abs              $ACC3
  $ACBF  AC 11 AB                   CALL_abs               $AB11 (redraw_status_regions) {bytecode}
  $ACC2  CF                         RETURN
 >$ACC3  AC 11 AB                   CALL_abs               $AB11 (redraw_status_regions) {bytecode}
  $ACC6  37                         PUSH_quick   ; inline operand = 7
  $ACC7  3D                         PUSH_quick   ; inline operand = 13
  $ACC8  E9 75 E1 04                CALL_abs_imm1          $E175 (sub_word_saturating) {bytecode}, $04
  $ACCC  8E 0F 27                   PUSH_imm2              $270F
  $ACCF  6A                         PUSH_qimm   ; inline operand = 10
  $ACD0  37                         PUSH_quick   ; inline operand = 7
  $ACD1  3B                         PUSH_quick   ; inline operand = 11
  $ACD2  E9 3F E1 06                CALL_abs_imm1          $E13F (muldiv) {bytecode}, $06
  $ACD6  B3                         PUSHL
  $ACD7  0C                         LOADL_quick   ; inline operand = 12
  $ACD8  76                         ADD_qimm   ; inline operand = 6
  $ACD9  B3                         PUSHL
  $ACDA  E9 63 E1 06                CALL_abs_imm1          $E163 (add_word_clamped) {bytecode}, $06
  $ACDE  60                         PUSH_qimm   ; inline operand = 0
  $ACDF  61                         PUSH_qimm   ; inline operand = 1
  $ACE0  E9 50 AD 04                CALL_abs_imm1          $AD50 (draw_cmd_result) {bytecode}, $04
  $ACE4  CF                         RETURN

; ============================================================
; sub $ACE5   (frame_off=-2, body @ $ACEA)
; ============================================================
  $ACEA  0C                         LOADL_quick   ; inline operand = 12
  $ACEB  53                         LOADR_qimm   ; inline operand = 3
  $ACEC  B5                         MULT
  $ACED  B3                         PUSHL
  $ACEE  63                         PUSH_qimm   ; inline operand = 3
  $ACEF  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $ACF3  B4                         POPR
  $ACF4  BB                         ADD
  $ACF5  2B                         STORE_quick   ; inline operand = 11
  $ACF6  8E ED BB                   PUSH_imm2              $BBED (msg_the_bones_say)
  $ACF9  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
  $ACFD  3E                         PUSH_quick   ; inline operand = 14
  $ACFE  E9 B8 D1 02                CALL_abs_imm1          $D1B8 (load_char_record) {bytecode}, $02
  $AD02  B3                         PUSHL
  $AD03  8E 05 BC                   PUSH_imm2              $BC05
  $AD06  E9 87 C6 04                CALL_abs_imm1          $C687 (draw_format) {bytecode}, $04
  $AD0A  0B                         LOADL_quick   ; inline operand = 11
  $AD0B  55                         LOADR_qimm   ; inline operand = 5
  $AD0C  C0                         CMPEQ
  $AD0D  D8 33 AD                   JUMPF_abs              $AD33
  $AD10  3D                         PUSH_quick   ; inline operand = 13
  $AD11  E9 B8 D1 02                CALL_abs_imm1          $D1B8 (load_char_record) {bytecode}, $02
  $AD15  D6 23 AD                   JUMP_abs               $AD23
 >$AD18  3E                         PUSH_quick   ; inline operand = 14
  $AD19  E9 9F D4 02                CALL_abs_imm1          $D49F (best_stat_index) {bytecode}, $02
  $AD1D  D2                         LSHIFT1
  $AD1E  8C 82 B9                   LOADR_imm2             $B982
  $AD21  BB                         ADD
  $AD22  B0                         DEREF
 >$AD23  B3                         PUSHL
  $AD24  0B                         LOADL_quick   ; inline operand = 11
  $AD25  D2                         LSHIFT1
  $AD26  8C A0 B9                   LOADR_imm2             $B9A0
  $AD29  BB                         ADD
  $AD2A  B0                         DEREF
  $AD2B  B3                         PUSHL
  $AD2C  E9 87 C6 04                CALL_abs_imm1          $C687 (draw_format) {bytecode}, $04
  $AD30  D6 45 AD                   JUMP_abs               $AD45
 >$AD33  0B                         LOADL_quick   ; inline operand = 11
  $AD34  54                         LOADR_qimm   ; inline operand = 4
  $AD35  C0                         CMPEQ
  $AD36  D7 18 AD                   JUMPT_abs              $AD18
  $AD39  0B                         LOADL_quick   ; inline operand = 11
  $AD3A  D2                         LSHIFT1
  $AD3B  8C A0 B9                   LOADR_imm2             $B9A0
  $AD3E  BB                         ADD
  $AD3F  B0                         DEREF
  $AD40  B3                         PUSHL
  $AD41  E9 87 C6 02                CALL_abs_imm1          $C687 (draw_format) {bytecode}, $02
 >$AD45  8D 17                      BYTE_PUSH_imm1         +23
  $AD47  68                         PUSH_qimm   ; inline operand = 8
  $AD48  E9 E9 82 04                CALL_abs_imm1          $82E9 {native}, $04
  $AD4C  AC 15 CF                   CALL_abs               $CF15 (msgbox_de5c) {bytecode}
  $AD4F  CF                         RETURN

; ============================================================
; sub $AD50   (frame_off=+0, body @ $AD55)
; ============================================================
  $AD55  60                         PUSH_qimm   ; inline operand = 0
  $AD56  60                         PUSH_qimm   ; inline operand = 0
  $AD57  66                         PUSH_qimm   ; inline operand = 6
  $AD58  6D                         PUSH_qimm   ; inline operand = 13
  $AD59  63                         PUSH_qimm   ; inline operand = 3
  $AD5A  8D 11                      BYTE_PUSH_imm1         +17
  $AD5C  67                         PUSH_qimm   ; inline operand = 7
  $AD5D  E9 3F EE 0E                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0E
  $AD61  62                         PUSH_qimm   ; inline operand = 2
  $AD62  64                         PUSH_qimm   ; inline operand = 4
  $AD63  E9 3F EE 04                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $04
  $AD67  B3                         PUSHL
  $AD68  60                         PUSH_qimm   ; inline operand = 0
  $AD69  8E 25 BC                   PUSH_imm2              $BC25
  $AD6C  66                         PUSH_qimm   ; inline operand = 6
  $AD6D  6D                         PUSH_qimm   ; inline operand = 13
  $AD6E  63                         PUSH_qimm   ; inline operand = 3
  $AD6F  8D 11                      BYTE_PUSH_imm1         +17
  $AD71  68                         PUSH_qimm   ; inline operand = 8
  $AD72  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $AD76  8E 1A BE                   PUSH_imm2              $BE1A
  $AD79  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
  $AD7D  0C                         LOADL_quick   ; inline operand = 12
  $AD7E  5E                         LOADR_qimm   ; inline operand = 14
  $AD7F  C0                         CMPEQ
  $AD80  D8 95 AD                   JUMPF_abs              $AD95
  $AD83  0D                         LOADL_quick   ; inline operand = 13
  $AD84  5A                         LOADR_qimm   ; inline operand = 10
  $AD85  BA                         UMOD
  $AD86  B3                         PUSHL
  $AD87  0D                         LOADL_quick   ; inline operand = 13
  $AD88  5A                         LOADR_qimm   ; inline operand = 10
  $AD89  B8                         UDIV
  $AD8A  B3                         PUSHL
  $AD8B  8E 26 BE                   PUSH_imm2              $BE26 (msg_d_goldwill_raiseyour_armsby_1)
  $AD8E  E9 87 C6 06                CALL_abs_imm1          $C687 (draw_format) {bytecode}, $06
  $AD92  D6 B5 AD                   JUMP_abs               $ADB5
 >$AD95  0C                         LOADL_quick   ; inline operand = 12
  $AD96  5F                         LOADR_qimm   ; inline operand = 15
  $AD97  C0                         CMPEQ
  $AD98  D8 A9 AD                   JUMPF_abs              $ADA9
  $AD9B  0D                         LOADL_quick   ; inline operand = 13
  $AD9C  5A                         LOADR_qimm   ; inline operand = 10
  $AD9D  B8                         UDIV
  $AD9E  B3                         PUSHL
  $AD9F  8E 4C BE                   PUSH_imm2              $BE4C (msg_welcome_1_ship_is_gold)
  $ADA2  E9 87 C6 04                CALL_abs_imm1          $C687 (draw_format) {bytecode}, $04
  $ADA6  D6 B5 AD                   JUMP_abs               $ADB5
 >$ADA9  0C                         LOADL_quick   ; inline operand = 12
  $ADAA  D2                         LSHIFT1
  $ADAB  8C 09 BC                   LOADR_imm2             $BC09
  $ADAE  BB                         ADD
  $ADAF  B0                         DEREF
  $ADB0  B3                         PUSHL
  $ADB1  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
 >$ADB5  8E 68 BE                   PUSH_imm2              $BE68
  $ADB8  E9 B5 C7 02                CALL_abs_imm1          $C7B5 (render_text_2x) {bytecode}, $02
  $ADBC  CF                         RETURN

; ============================================================
; sub $ADBD   (frame_off=-4, body @ $ADC2)
; ============================================================
  $ADC2  AC 15 CF                   CALL_abs               $CF15 (msgbox_de5c) {bytecode}
  $ADC5  8E 6E BE                   PUSH_imm2              $BE6E (msg_train)
  $ADC8  E9 8B CF 02                CALL_abs_imm1          $CF8B (draw_label_de6c) {bytecode}, $02
  $ADCC  0C                         LOADL_quick   ; inline operand = 12
  $ADCD  8F 14                      BYTE_ADD_imm1          +20
  $ADCF  2A                         STORE_quick   ; inline operand = 10
  $ADD0  3C                         PUSH_quick   ; inline operand = 12
  $ADD1  E9 35 D0 02                CALL_abs_imm1          $D035 (list_sum_field16) {bytecode}, $02
  $ADD5  50                         LOADR_qimm   ; inline operand = 0
  $ADD6  C7                         UCMPLE
  $ADD7  D8 EA AD                   JUMPF_abs              $ADEA
  $ADDA  68                         PUSH_qimm   ; inline operand = 8
  $ADDB  8E 45 A2                   PUSH_imm2              $A245
  $ADDE  8E E2 00                   PUSH_imm2              $00E2
  $ADE1  62                         PUSH_qimm   ; inline operand = 2
  $ADE2  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $ADE6  8A FF 00                   LOADL_imm2             $00FF
  $ADE9  CF                         RETURN
 >$ADEA  0A                         LOADL_quick   ; inline operand = 10
  $ADEB  D3                         BYTE_DEREF
  $ADEC  8B 64                      BYTE_LOADR_imm1        +100
  $ADEE  C9                         UCMPGE
  $ADEF  D8 02 AE                   JUMPF_abs              $AE02
  $ADF2  69                         PUSH_qimm   ; inline operand = 9
  $ADF3  8E 45 A2                   PUSH_imm2              $A245
  $ADF6  8E E2 00                   PUSH_imm2              $00E2
  $ADF9  62                         PUSH_qimm   ; inline operand = 2
  $ADFA  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $ADFE  8A FF 00                   LOADL_imm2             $00FF
  $AE01  CF                         RETURN
 >$AE02  61                         PUSH_qimm   ; inline operand = 1
  $AE03  E9 5B 8B 02                CALL_abs_imm1          $8B5B {native}, $02
 >$AE07  AC F5 CE                   CALL_abs               $CEF5 (msgbox_de54) {bytecode}
  $AE0A  8E C0 83                   PUSH_imm2              $83C0
  $AE0D  8E FC D2                   PUSH_imm2              $D2FC (deref_word)
  $AE10  3C                         PUSH_quick   ; inline operand = 12
  $AE11  8E 46 9F                   PUSH_imm2              $9F46
  $AE14  E9 AA 8C 08                CALL_abs_imm1          $8CAA {native}, $08
  $AE18  2B                         STORE_quick   ; inline operand = 11
  $AE19  D7 30 AE                   JUMPT_abs              $AE30
  $AE1C  60                         PUSH_qimm   ; inline operand = 0
  $AE1D  E9 5B 8B 02                CALL_abs_imm1          $8B5B {native}, $02
  $AE21  8E 09 A5                   PUSH_imm2              $A509
  $AE24  8E E2 00                   PUSH_imm2              $00E2
  $AE27  62                         PUSH_qimm   ; inline operand = 2
  $AE28  E9 18 C1 06                CALL_abs_imm1          $C118 (call_in_bank) {native}, $06
  $AE2C  8A FF 00                   LOADL_imm2             $00FF
  $AE2F  CF                         RETURN
 >$AE30  8D 1B                      BYTE_PUSH_imm1         +27
  $AE32  3B                         PUSH_quick   ; inline operand = 11
  $AE33  8E A2 A1                   PUSH_imm2              $A1A2
  $AE36  8E F0 00                   PUSH_imm2              $00F0
  $AE39  62                         PUSH_qimm   ; inline operand = 2
  $AE3A  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
  $AE3E  D8 07 AE                   JUMPF_abs              $AE07
  $AE41  8D 64                      BYTE_PUSH_imm1         +100
  $AE43  3B                         PUSH_quick   ; inline operand = 11
  $AE44  3C                         PUSH_quick   ; inline operand = 12
  $AE45  8E AC A1                   PUSH_imm2              $A1AC
  $AE48  8E E2 00                   PUSH_imm2              $00E2
  $AE4B  62                         PUSH_qimm   ; inline operand = 2
  $AE4C  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
  $AE50  B3                         PUSHL
  $AE51  3A                         PUSH_quick   ; inline operand = 10
  $AE52  E9 29 E2 06                CALL_abs_imm1          $E229 (add_byte_clamped) {bytecode}, $06
  $AE56  0A                         LOADL_quick   ; inline operand = 10
  $AE57  D3                         BYTE_DEREF
  $AE58  B3                         PUSHL
  $AE59  8E 76 BE                   PUSH_imm2              $BE76 (msg_skill_is_now)
  $AE5C  E9 35 CF 04                CALL_abs_imm1          $CF35 (draw_titled_de64) {bytecode}, $04
  $AE60  8D 1B                      BYTE_PUSH_imm1         +27
  $AE62  3B                         PUSH_quick   ; inline operand = 11
  $AE63  E9 89 8C 04                CALL_abs_imm1          $8C89 {native}, $04
  $AE67  8D 1B                      BYTE_PUSH_imm1         +27
  $AE69  3B                         PUSH_quick   ; inline operand = 11
  $AE6A  E9 51 8C 04                CALL_abs_imm1          $8C51 {native}, $04
  $AE6E  89 1B                      BYTE_LOADL_imm1        +27
  $AE70  CF                         RETURN

; ============================================================
; sub $AE71   (frame_off=-10, body @ $AE76)
; ============================================================
  $AE76  AC 15 CF                   CALL_abs               $CF15 (msgbox_de5c) {bytecode}
  $AE79  6A                         PUSH_qimm   ; inline operand = 10
  $AE7A  3C                         PUSH_quick   ; inline operand = 12
  $AE7B  8E 0A A2                   PUSH_imm2              $A20A
  $AE7E  8E E2 00                   PUSH_imm2              $00E2
  $AE81  62                         PUSH_qimm   ; inline operand = 2
  $AE82  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
  $AE86  2A                         STORE_quick   ; inline operand = 10
  $AE87  3C                         PUSH_quick   ; inline operand = 12
  $AE88  E9 14 D0 02                CALL_abs_imm1          $D014 (list_count) {bytecode}, $02
  $AE8C  1A                         LOADR_quick   ; inline operand = 10
  $AE8D  B5                         MULT
  $AE8E  2B                         STORE_quick   ; inline operand = 11
  $AE8F  0C                         LOADL_quick   ; inline operand = 12
  $AE90  76                         ADD_qimm   ; inline operand = 6
  $AE91  B0                         DEREF
  $AE92  1B                         LOADR_quick   ; inline operand = 11
  $AE93  C6                         UCMPLT
  $AE94  D8 A7 AE                   JUMPF_abs              $AEA7
  $AE97  60                         PUSH_qimm   ; inline operand = 0
  $AE98  8E 45 A2                   PUSH_imm2              $A245
  $AE9B  8E E2 00                   PUSH_imm2              $00E2
  $AE9E  62                         PUSH_qimm   ; inline operand = 2
  $AE9F  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $AEA3  8A FF 00                   LOADL_imm2             $00FF
  $AEA6  CF                         RETURN
 >$AEA7  3B                         PUSH_quick   ; inline operand = 11
  $AEA8  8E 8A BE                   PUSH_imm2              $BE8A (msg_it_will_cost_gold)
  $AEAB  E9 35 CF 04                CALL_abs_imm1          $CF35 (draw_titled_de64) {bytecode}, $04
  $AEAF  AC 89 CE                   CALL_abs               $CE89 (confirm_dialog_de3a) {bytecode}
  $AEB2  D7 C4 AE                   JUMPT_abs              $AEC4
  $AEB5  8E 09 A5                   PUSH_imm2              $A509
  $AEB8  8E E2 00                   PUSH_imm2              $00E2
  $AEBB  62                         PUSH_qimm   ; inline operand = 2
  $AEBC  E9 18 C1 06                CALL_abs_imm1          $C118 (call_in_bank) {native}, $06
  $AEC0  8A FF 00                   LOADL_imm2             $00FF
  $AEC3  CF                         RETURN
 >$AEC4  8A 47 79                   LOADL_imm2             $7947 (officer_list_buf)
  $AEC7  27                         STORE_quick   ; inline operand = 7
  $AEC8  8E FC D2                   PUSH_imm2              $D2FC (deref_word)
  $AECB  37                         PUSH_quick   ; inline operand = 7
  $AECC  3C                         PUSH_quick   ; inline operand = 12
  $AECD  E9 5B D4 06                CALL_abs_imm1          $D45B (build_officer_list) {bytecode}, $06
  $AED1  28                         STORE_quick   ; inline operand = 8
  $AED2  40                         LOADL_qimm   ; inline operand = 0
  $AED3  D6 18 AF                   JUMP_abs               $AF18
 >$AED6  07                         LOADL_quick   ; inline operand = 7
  $AED7  B0                         DEREF
  $AED8  8F 11                      BYTE_ADD_imm1          +17
  $AEDA  D3                         BYTE_DEREF
  $AEDB  8B 3F                      BYTE_LOADR_imm1        +63
  $AEDD  DA                         AND
  $AEDE  53                         LOADR_qimm   ; inline operand = 3
  $AEDF  C0                         CMPEQ
  $AEE0  D7 05 AF                   JUMPT_abs              $AF05
  $AEE3  07                         LOADL_quick   ; inline operand = 7
  $AEE4  B0                         DEREF
  $AEE5  8F 11                      BYTE_ADD_imm1          +17
  $AEE7  D3                         BYTE_DEREF
  $AEE8  8B 3F                      BYTE_LOADR_imm1        +63
  $AEEA  DA                         AND
  $AEEB  D8 05 AF                   JUMPF_abs              $AF05
  $AEEE  8D 64                      BYTE_PUSH_imm1         +100
  $AEF0  3C                         PUSH_quick   ; inline operand = 12
  $AEF1  8E E4 A1                   PUSH_imm2              $A1E4
  $AEF4  8E E2 00                   PUSH_imm2              $00E2
  $AEF7  62                         PUSH_qimm   ; inline operand = 2
  $AEF8  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $AEFC  B3                         PUSHL
  $AEFD  07                         LOADL_quick   ; inline operand = 7
  $AEFE  B0                         DEREF
  $AEFF  7D                         ADD_qimm   ; inline operand = 13
  $AF00  B3                         PUSHL
  $AF01  E9 29 E2 06                CALL_abs_imm1          $E229 (add_byte_clamped) {bytecode}, $06
 >$AF05  07                         LOADL_quick   ; inline operand = 7
  $AF06  B0                         DEREF
  $AF07  76                         ADD_qimm   ; inline operand = 6
  $AF08  D3                         BYTE_DEREF
  $AF09  B3                         PUSHL
  $AF0A  65                         PUSH_qimm   ; inline operand = 5
  $AF0B  07                         LOADL_quick   ; inline operand = 7
  $AF0C  B0                         DEREF
  $AF0D  75                         ADD_qimm   ; inline operand = 5
  $AF0E  B3                         PUSHL
  $AF0F  E9 29 E2 06                CALL_abs_imm1          $E229 (add_byte_clamped) {bytecode}, $06
  $AF13  07                         LOADL_quick   ; inline operand = 7
  $AF14  72                         ADD_qimm   ; inline operand = 2
  $AF15  27                         STORE_quick   ; inline operand = 7
  $AF16  09                         LOADL_quick   ; inline operand = 9
  $AF17  D0                         INC
 >$AF18  29                         STORE_quick   ; inline operand = 9
  $AF19  09                         LOADL_quick   ; inline operand = 9
  $AF1A  18                         LOADR_quick   ; inline operand = 8
  $AF1B  C6                         UCMPLT
  $AF1C  D7 D6 AE                   JUMPT_abs              $AED6
  $AF1F  8E A9 BE                   PUSH_imm2              $BEA9 (msg_body_and_loyalty_haveboth_increased)
  $AF22  E9 8B CF 02                CALL_abs_imm1          $CF8B (draw_label_de6c) {bytecode}, $02
  $AF26  3B                         PUSH_quick   ; inline operand = 11
  $AF27  0C                         LOADL_quick   ; inline operand = 12
  $AF28  76                         ADD_qimm   ; inline operand = 6
  $AF29  B3                         PUSHL
  $AF2A  E9 75 E1 04                CALL_abs_imm1          $E175 (sub_word_saturating) {bytecode}, $04
  $AF2E  89 1C                      BYTE_LOADL_imm1        +28
  $AF30  CF                         RETURN

; ============================================================
; sub $AF31   (frame_off=-6, body @ $AF36)
; ============================================================
  $AF36  AC 15 CF                   CALL_abs               $CF15 (msgbox_de5c) {bytecode}
  $AF39  8E D2 BE                   PUSH_imm2              $BED2 (msg_are_you_sure)
  $AF3C  E9 8B CF 02                CALL_abs_imm1          $CF8B (draw_label_de6c) {bytecode}, $02
  $AF40  AC 71 CE                   CALL_abs               $CE71 (confirm_dialog) {bytecode}
  $AF43  D7 55 AF                   JUMPT_abs              $AF55
  $AF46  8E 09 A5                   PUSH_imm2              $A509
  $AF49  8E E2 00                   PUSH_imm2              $00E2
  $AF4C  62                         PUSH_qimm   ; inline operand = 2
  $AF4D  E9 18 C1 06                CALL_abs_imm1          $C118 (call_in_bank) {native}, $06
  $AF51  8A FF 00                   LOADL_imm2             $00FF
  $AF54  CF                         RETURN
 >$AF55  8A 47 79                   LOADL_imm2             $7947 (officer_list_buf)
  $AF58  29                         STORE_quick   ; inline operand = 9
  $AF59  8E FC D2                   PUSH_imm2              $D2FC (deref_word)
  $AF5C  39                         PUSH_quick   ; inline operand = 9
  $AF5D  3C                         PUSH_quick   ; inline operand = 12
  $AF5E  E9 5B D4 06                CALL_abs_imm1          $D45B (build_officer_list) {bytecode}, $06
  $AF62  2A                         STORE_quick   ; inline operand = 10
  $AF63  40                         LOADL_qimm   ; inline operand = 0
  $AF64  D6 7A AF                   JUMP_abs               $AF7A
 >$AF67  09                         LOADL_quick   ; inline operand = 9
  $AF68  B0                         DEREF
  $AF69  76                         ADD_qimm   ; inline operand = 6
  $AF6A  D3                         BYTE_DEREF
  $AF6B  B3                         PUSHL
  $AF6C  6A                         PUSH_qimm   ; inline operand = 10
  $AF6D  09                         LOADL_quick   ; inline operand = 9
  $AF6E  B0                         DEREF
  $AF6F  75                         ADD_qimm   ; inline operand = 5
  $AF70  B3                         PUSHL
  $AF71  E9 29 E2 06                CALL_abs_imm1          $E229 (add_byte_clamped) {bytecode}, $06
  $AF75  09                         LOADL_quick   ; inline operand = 9
  $AF76  72                         ADD_qimm   ; inline operand = 2
  $AF77  29                         STORE_quick   ; inline operand = 9
  $AF78  0B                         LOADL_quick   ; inline operand = 11
  $AF79  D0                         INC
 >$AF7A  2B                         STORE_quick   ; inline operand = 11
  $AF7B  0B                         LOADL_quick   ; inline operand = 11
  $AF7C  1A                         LOADR_quick   ; inline operand = 10
  $AF7D  C6                         UCMPLT
  $AF7E  D7 67 AF                   JUMPT_abs              $AF67
  $AF81  8E E6 BE                   PUSH_imm2              $BEE6 (msg_everyone_is_well_rested)
  $AF84  E9 8B CF 02                CALL_abs_imm1          $CF8B (draw_label_de6c) {bytecode}, $02
  $AF88  89 1D                      BYTE_LOADL_imm1        +29
  $AF8A  CF                         RETURN

; ============================================================
; sub $AF8B   (frame_off=+0, body @ $AF90)
; ============================================================
  $AF90  0C                         LOADL_quick   ; inline operand = 12
  $AF91  8F 12                      BYTE_ADD_imm1          +18
  $AF93  D3                         BYTE_DEREF
  $AF94  8B 64                      BYTE_LOADR_imm1        +100
  $AF96  C9                         UCMPGE
  $AF97  D8 9C AF                   JUMPF_abs              $AF9C
  $AF9A  40                         LOADL_qimm   ; inline operand = 0
  $AF9B  CF                         RETURN
 >$AF9C  41                         LOADL_qimm   ; inline operand = 1
  $AF9D  CF                         RETURN

; ============================================================
; sub $AF9E   (frame_off=-6, body @ $AFA3)
; ============================================================
  $AFA3  0C                         LOADL_quick   ; inline operand = 12
  $AFA4  8F 16                      BYTE_ADD_imm1          +22
  $AFA6  B0                         DEREF
  $AFA7  D8 B4 AF                   JUMPF_abs              $AFB4
  $AFAA  0C                         LOADL_quick   ; inline operand = 12
  $AFAB  8F 12                      BYTE_ADD_imm1          +18
  $AFAD  D3                         BYTE_DEREF
  $AFAE  8B 28                      BYTE_LOADR_imm1        +40
  $AFB0  C9                         UCMPGE
  $AFB1  D7 B8 AF                   JUMPT_abs              $AFB8
 >$AFB4  40                         LOADL_qimm   ; inline operand = 0
  $AFB5  D6 B9 AF                   JUMP_abs               $AFB9
 >$AFB8  41                         LOADL_qimm   ; inline operand = 1
 >$AFB9  2B                         STORE_quick   ; inline operand = 11
  $AFBA  0C                         LOADL_quick   ; inline operand = 12
  $AFBB  78                         ADD_qimm   ; inline operand = 8
  $AFBC  B0                         DEREF
  $AFBD  50                         LOADR_qimm   ; inline operand = 0
  $AFBE  C7                         UCMPLE
  $AFBF  D8 D2 AF                   JUMPF_abs              $AFD2
  $AFC2  6A                         PUSH_qimm   ; inline operand = 10
  $AFC3  8E 45 A2                   PUSH_imm2              $A245
  $AFC6  8E E2 00                   PUSH_imm2              $00E2
  $AFC9  62                         PUSH_qimm   ; inline operand = 2
  $AFCA  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $AFCE  8A FF 00                   LOADL_imm2             $00FF
  $AFD1  CF                         RETURN
 >$AFD2  3C                         PUSH_quick   ; inline operand = 12
  $AFD3  E9 8B AF 02                CALL_abs_imm1          $AF8B (can_incite) {bytecode}, $02
  $AFD7  D7 E8 AF                   JUMPT_abs              $AFE8
  $AFDA  AC F5 CE                   CALL_abs               $CEF5 (msgbox_de54) {bytecode}
  $AFDD  8E 15 BF                   PUSH_imm2              $BF15 (msg_you_cannot_raise_supportany_further)
  $AFE0  E9 8B CF 02                CALL_abs_imm1          $CF8B (draw_label_de6c) {bytecode}, $02
  $AFE4  8A FF 00                   LOADL_imm2             $00FF
  $AFE7  CF                         RETURN
 >$AFE8  8E E8 03                   PUSH_imm2              $03E8
  $AFEB  0C                         LOADL_quick   ; inline operand = 12
  $AFEC  78                         ADD_qimm   ; inline operand = 8
  $AFED  B0                         DEREF
  $AFEE  B3                         PUSHL
  $AFEF  E9 A5 F2 04                CALL_abs_imm1          $F2A5 (min16) {native}, $04
  $AFF3  B3                         PUSHL
  $AFF4  8E 3D BF                   PUSH_imm2              $BF3D (msg_give_how_muchfood)
  $AFF7  E9 9A 8F 04                CALL_abs_imm1          $8F9A {native}, $04
  $AFFB  29                         STORE_quick   ; inline operand = 9
  $AFFC  8B FF                      BYTE_LOADR_imm1        -1
  $AFFE  C0                         CMPEQ
  $AFFF  D8 11 B0                   JUMPF_abs              $B011
  $B002  8E 09 A5                   PUSH_imm2              $A509
  $B005  8E E2 00                   PUSH_imm2              $00E2
  $B008  62                         PUSH_qimm   ; inline operand = 2
  $B009  E9 18 C1 06                CALL_abs_imm1          $C118 (call_in_bank) {native}, $06
  $B00D  8A FF 00                   LOADL_imm2             $00FF
  $B010  CF                         RETURN
 >$B011  39                         PUSH_quick   ; inline operand = 9
  $B012  3C                         PUSH_quick   ; inline operand = 12
  $B013  8E D0 A0                   PUSH_imm2              $A0D0
  $B016  8E E2 00                   PUSH_imm2              $00E2
  $B019  62                         PUSH_qimm   ; inline operand = 2
  $B01A  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
  $B01E  AC F5 CE                   CALL_abs               $CEF5 (msgbox_de54) {bytecode}
  $B021  0C                         LOADL_quick   ; inline operand = 12
  $B022  8F 12                      BYTE_ADD_imm1          +18
  $B024  D3                         BYTE_DEREF
  $B025  B3                         PUSHL
  $B026  8E 51 BF                   PUSH_imm2              $BF51 (msg_support_is_now)
  $B029  E9 35 CF 04                CALL_abs_imm1          $CF35 (draw_titled_de64) {bytecode}, $04
  $B02D  0B                         LOADL_quick   ; inline operand = 11
  $B02E  D7 58 B0                   JUMPT_abs              $B058
  $B031  0C                         LOADL_quick   ; inline operand = 12
  $B032  8F 16                      BYTE_ADD_imm1          +22
  $B034  B0                         DEREF
  $B035  D8 58 B0                   JUMPF_abs              $B058
  $B038  0C                         LOADL_quick   ; inline operand = 12
  $B039  8F 12                      BYTE_ADD_imm1          +18
  $B03B  D3                         BYTE_DEREF
  $B03C  8B 28                      BYTE_LOADR_imm1        +40
  $B03E  C9                         UCMPGE
  $B03F  D8 58 B0                   JUMPF_abs              $B058
  $B042  8E E7 03                   PUSH_imm2              $03E7
  $B045  6C                         PUSH_qimm   ; inline operand = 12
  $B046  0C                         LOADL_quick   ; inline operand = 12
  $B047  8F 16                      BYTE_ADD_imm1          +22
  $B049  B0                         DEREF
  $B04A  73                         ADD_qimm   ; inline operand = 3
  $B04B  D3                         BYTE_DEREF
  $B04C  8B 12                      BYTE_LOADR_imm1        +18
  $B04E  B5                         MULT
  $B04F  8C 13 60                   LOADR_imm2             $6013 (char0_popularity)
  $B052  BB                         ADD
  $B053  B3                         PUSHL
  $B054  E9 63 E1 06                CALL_abs_imm1          $E163 (add_word_clamped) {bytecode}, $06
 >$B058  89 1E                      BYTE_LOADL_imm1        +30
  $B05A  CF                         RETURN

; ============================================================
; sub $B05B   (frame_off=+0, body @ $B060)
; ============================================================
  $B060  0C                         LOADL_quick   ; inline operand = 12
  $B061  7D                         ADD_qimm   ; inline operand = 13
  $B062  D3                         BYTE_DEREF
  $B063  8B 64                      BYTE_LOADR_imm1        +100
  $B065  C9                         UCMPGE
  $B066  D8 6B B0                   JUMPF_abs              $B06B
  $B069  40                         LOADL_qimm   ; inline operand = 0
  $B06A  CF                         RETURN
 >$B06B  41                         LOADL_qimm   ; inline operand = 1
  $B06C  CF                         RETURN

; ============================================================
; sub $B06D   (frame_off=-6, body @ $B072)
; ============================================================
  $B072  8A 3A 73                   LOADL_imm2             $733A (prefecture_array)
  $B075  2B                         STORE_quick   ; inline operand = 11
  $B076  40                         LOADL_qimm   ; inline operand = 0
  $B077  29                         STORE_quick   ; inline operand = 9
  $B078  89 31                      BYTE_LOADL_imm1        +49
  $B07A  2A                         STORE_quick   ; inline operand = 10
 >$B07B  3B                         PUSH_quick   ; inline operand = 11
  $B07C  3C                         PUSH_quick   ; inline operand = 12
  $B07D  E9 53 D0 04                CALL_abs_imm1          $D053 (officers_same_sub3) {bytecode}, $04
  $B081  D8 87 B0                   JUMPF_abs              $B087
  $B084  09                         LOADL_quick   ; inline operand = 9
  $B085  D0                         INC
  $B086  29                         STORE_quick   ; inline operand = 9
 >$B087  0B                         LOADL_quick   ; inline operand = 11
  $B088  8F 18                      BYTE_ADD_imm1          +24
  $B08A  2B                         STORE_quick   ; inline operand = 11
  $B08B  0A                         LOADL_quick   ; inline operand = 10
  $B08C  D1                         DEC
  $B08D  2A                         STORE_quick   ; inline operand = 10
  $B08E  0A                         LOADL_quick   ; inline operand = 10
  $B08F  D7 7B B0                   JUMPT_abs              $B07B
  $B092  09                         LOADL_quick   ; inline operand = 9
  $B093  CF                         RETURN

; ============================================================
; sub $B094   (frame_off=-7, body @ $B099)
; ============================================================
  $B099  AC F5 CE                   CALL_abs               $CEF5 (msgbox_de54) {bytecode}
  $B09C  0C                         LOADL_quick   ; inline operand = 12
  $B09D  8F 16                      BYTE_ADD_imm1          +22
  $B09F  B0                         DEREF
  $B0A0  8F 11                      BYTE_ADD_imm1          +17
  $B0A2  D3                         BYTE_DEREF
  $B0A3  8B 3F                      BYTE_LOADR_imm1        +63
  $B0A5  DA                         AND
  $B0A6  53                         LOADR_qimm   ; inline operand = 3
  $B0A7  C0                         CMPEQ
  $B0A8  D8 B5 B0                   JUMPF_abs              $B0B5
  $B0AB  3C                         PUSH_quick   ; inline operand = 12
  $B0AC  E9 6D B0 02                CALL_abs_imm1          $B06D (count_same_liege) {bytecode}, $02
  $B0B0  51                         LOADR_qimm   ; inline operand = 1
  $B0B1  C0                         CMPEQ
  $B0B2  D8 D0 B0                   JUMPF_abs              $B0D0
 >$B0B5  0C                         LOADL_quick   ; inline operand = 12
  $B0B6  2A                         STORE_quick   ; inline operand = 10
 >$B0B7  0A                         LOADL_quick   ; inline operand = 10
  $B0B8  76                         ADD_qimm   ; inline operand = 6
  $B0B9  B0                         DEREF
  $B0BA  50                         LOADR_qimm   ; inline operand = 0
  $B0BB  C7                         UCMPLE
  $B0BC  D8 F4 B0                   JUMPF_abs              $B0F4
  $B0BF  8D 29                      BYTE_PUSH_imm1         +41
  $B0C1  8E 45 A2                   PUSH_imm2              $A245
  $B0C4  8E E2 00                   PUSH_imm2              $00E2
  $B0C7  62                         PUSH_qimm   ; inline operand = 2
  $B0C8  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $B0CC  8A FF 00                   LOADL_imm2             $00FF
  $B0CF  CF                         RETURN
 >$B0D0  60                         PUSH_qimm   ; inline operand = 0
  $B0D1  8E 53 D0                   PUSH_imm2              $D053 (officers_same_sub3)
  $B0D4  3C                         PUSH_quick   ; inline operand = 12
  $B0D5  61                         PUSH_qimm   ; inline operand = 1
  $B0D6  8E EE A8                   PUSH_imm2              $A8EE
  $B0D9  8E F0 00                   PUSH_imm2              $00F0
  $B0DC  62                         PUSH_qimm   ; inline operand = 2
  $B0DD  E9 18 C1 0E                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0E
  $B0E1  2A                         STORE_quick   ; inline operand = 10
  $B0E2  D7 B7 B0                   JUMPT_abs              $B0B7
  $B0E5  8E 09 A5                   PUSH_imm2              $A509
  $B0E8  8E E2 00                   PUSH_imm2              $00E2
  $B0EB  62                         PUSH_qimm   ; inline operand = 2
  $B0EC  E9 18 C1 06                CALL_abs_imm1          $C118 (call_in_bank) {native}, $06
  $B0F0  8A FF 00                   LOADL_imm2             $00FF
  $B0F3  CF                         RETURN
 >$B0F4  61                         PUSH_qimm   ; inline operand = 1
  $B0F5  E9 5B 8B 02                CALL_abs_imm1          $8B5B {native}, $02
 >$B0F9  AC F5 CE                   CALL_abs               $CEF5 (msgbox_de54) {bytecode}
  $B0FC  8E C5 84                   PUSH_imm2              $84C5
  $B0FF  8E FC D2                   PUSH_imm2              $D2FC (deref_word)
  $B102  3A                         PUSH_quick   ; inline operand = 10
  $B103  8E 67 BF                   PUSH_imm2              $BF67 (msg_give_to_who)
  $B106  E9 AA 8C 08                CALL_abs_imm1          $8CAA {native}, $08
  $B10A  2B                         STORE_quick   ; inline operand = 11
  $B10B  D7 22 B1                   JUMPT_abs              $B122
  $B10E  60                         PUSH_qimm   ; inline operand = 0
  $B10F  E9 5B 8B 02                CALL_abs_imm1          $8B5B {native}, $02
  $B113  8E 09 A5                   PUSH_imm2              $A509
  $B116  8E E2 00                   PUSH_imm2              $00E2
  $B119  62                         PUSH_qimm   ; inline operand = 2
  $B11A  E9 18 C1 06                CALL_abs_imm1          $C118 (call_in_bank) {native}, $06
  $B11E  8A FF 00                   LOADL_imm2             $00FF
  $B121  CF                         RETURN
 >$B122  0B                         LOADL_quick   ; inline operand = 11
  $B123  8F 11                      BYTE_ADD_imm1          +17
  $B125  D3                         BYTE_DEREF
  $B126  8B 3F                      BYTE_LOADR_imm1        +63
  $B128  DA                         AND
  $B129  53                         LOADR_qimm   ; inline operand = 3
  $B12A  C0                         CMPEQ
  $B12B  D7 F9 B0                   JUMPT_abs              $B0F9
  $B12E  3B                         PUSH_quick   ; inline operand = 11
  $B12F  E9 5B B0 02                CALL_abs_imm1          $B05B (can_give_gold) {bytecode}, $02
  $B133  D8 F9 B0                   JUMPF_abs              $B0F9
  $B136  AC F5 CE                   CALL_abs               $CEF5 (msgbox_de54) {bytecode}
  $B139  0A                         LOADL_quick   ; inline operand = 10
  $B13A  76                         ADD_qimm   ; inline operand = 6
  $B13B  B0                         DEREF
  $B13C  8B 64                      BYTE_LOADR_imm1        +100
  $B13E  C8                         UCMPGT
  $B13F  D8 47 B1                   JUMPF_abs              $B147
  $B142  89 64                      BYTE_LOADL_imm1        +100
  $B144  D6 4A B1                   JUMP_abs               $B14A
 >$B147  0A                         LOADL_quick   ; inline operand = 10
  $B148  76                         ADD_qimm   ; inline operand = 6
  $B149  B0                         DEREF
 >$B14A  B3                         PUSHL
  $B14B  8E 74 BF                   PUSH_imm2              $BF74 (msg_give_how_much)
  $B14E  E9 9A 8F 04                CALL_abs_imm1          $8F9A {native}, $04
  $B152  29                         STORE_quick   ; inline operand = 9
  $B153  8B FF                      BYTE_LOADR_imm1        -1
  $B155  C0                         CMPEQ
  $B156  D8 6D B1                   JUMPF_abs              $B16D
  $B159  60                         PUSH_qimm   ; inline operand = 0
  $B15A  E9 5B 8B 02                CALL_abs_imm1          $8B5B {native}, $02
  $B15E  8E 09 A5                   PUSH_imm2              $A509
  $B161  8E E2 00                   PUSH_imm2              $00E2
  $B164  62                         PUSH_qimm   ; inline operand = 2
  $B165  E9 18 C1 06                CALL_abs_imm1          $C118 (call_in_bank) {native}, $06
  $B169  8A FF 00                   LOADL_imm2             $00FF
  $B16C  CF                         RETURN
 >$B16D  39                         PUSH_quick   ; inline operand = 9
  $B16E  3B                         PUSH_quick   ; inline operand = 11
  $B16F  8E 69 A0                   PUSH_imm2              $A069
  $B172  8E E2 00                   PUSH_imm2              $00E2
  $B175  62                         PUSH_qimm   ; inline operand = 2
  $B176  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
  $B17A  61                         PUSH_qimm   ; inline operand = 1
  $B17B  61                         PUSH_qimm   ; inline operand = 1
  $B17C  6C                         PUSH_qimm   ; inline operand = 12
  $B17D  62                         PUSH_qimm   ; inline operand = 2
  $B17E  60                         PUSH_qimm   ; inline operand = 0
  $B17F  8E A5 A7                   PUSH_imm2              $A7A5
  $B182  8E F0 00                   PUSH_imm2              $00F0
  $B185  62                         PUSH_qimm   ; inline operand = 2
  $B186  E9 18 C1 10                CALL_abs_imm1          $C118 (call_in_bank) {native}, $10
  $B18A  8E F3 00                   PUSH_imm2              $00F3
  $B18D  8E 24 BA                   PUSH_imm2              $BA24 (msg_re_popular)
  $B190  8E D8 B7                   PUSH_imm2              $B7D8 (msg_t_that_thesepeople_are_willing)
  $B193  68                         PUSH_qimm   ; inline operand = 8
  $B194  8D 1C                      BYTE_PUSH_imm1         +28
  $B196  6C                         PUSH_qimm   ; inline operand = 12
  $B197  62                         PUSH_qimm   ; inline operand = 2
  $B198  68                         PUSH_qimm   ; inline operand = 8
  $B199  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $B19D  3B                         PUSH_quick   ; inline operand = 11
  $B19E  6D                         PUSH_qimm   ; inline operand = 13
  $B19F  63                         PUSH_qimm   ; inline operand = 3
  $B1A0  8E E1 B3                   PUSH_imm2              $B3E1
  $B1A3  8E F0 00                   PUSH_imm2              $00F0
  $B1A6  62                         PUSH_qimm   ; inline operand = 2
  $B1A7  E9 18 C1 0C                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0C
  $B1AB  8E F3 00                   PUSH_imm2              $00F3
  $B1AE  60                         PUSH_qimm   ; inline operand = 0
  $B1AF  8E B8 B8                   PUSH_imm2              $B8B8
  $B1B2  66                         PUSH_qimm   ; inline operand = 6
  $B1B3  8D 15                      BYTE_PUSH_imm1         +21
  $B1B5  6D                         PUSH_qimm   ; inline operand = 13
  $B1B6  68                         PUSH_qimm   ; inline operand = 8
  $B1B7  68                         PUSH_qimm   ; inline operand = 8
  $B1B8  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $B1BC  6F                         PUSH_qimm   ; inline operand = 15
  $B1BD  69                         PUSH_qimm   ; inline operand = 9
  $B1BE  E9 FB C6 04                CALL_abs_imm1          $C6FB (set_cursor_clamped) {bytecode}, $04
  $B1C2  8E 82 BF                   PUSH_imm2              $BF82 (msg_i_thank_you_w)
  $B1C5  E9 B5 C7 02                CALL_abs_imm1          $C7B5 (render_text_2x) {bytecode}, $02
  $B1C9  8E 42 A8                   PUSH_imm2              $A842
  $B1CC  8E F0 00                   PUSH_imm2              $00F0
  $B1CF  62                         PUSH_qimm   ; inline operand = 2
  $B1D0  E9 18 C1 06                CALL_abs_imm1          $C118 (call_in_bank) {native}, $06
  $B1D4  AC F5 CE                   CALL_abs               $CEF5 (msgbox_de54) {bytecode}
  $B1D7  0B                         LOADL_quick   ; inline operand = 11
  $B1D8  7D                         ADD_qimm   ; inline operand = 13
  $B1D9  D3                         BYTE_DEREF
  $B1DA  B3                         PUSHL
  $B1DB  8E 91 BF                   PUSH_imm2              $BF91 (msg_loyalty_has_become)
  $B1DE  E9 35 CF 04                CALL_abs_imm1          $CF35 (draw_titled_de64) {bytecode}, $04
  $B1E2  39                         PUSH_quick   ; inline operand = 9
  $B1E3  0A                         LOADL_quick   ; inline operand = 10
  $B1E4  76                         ADD_qimm   ; inline operand = 6
  $B1E5  B3                         PUSHL
  $B1E6  E9 75 E1 04                CALL_abs_imm1          $E175 (sub_word_saturating) {bytecode}, $04
  $B1EA  89 1F                      BYTE_LOADL_imm1        +31
  $B1EC  CF                         RETURN

; ============================================================
; sub $B1ED   (frame_off=-2, body @ $B1F2)
; ============================================================
  $B1F2  8E 04 BF                   PUSH_imm2              $BF04 (msg_do_which)
  $B1F5  E9 8B CF 02                CALL_abs_imm1          $CF8B (draw_label_de6c) {bytecode}, $02
  $B1F9  61                         PUSH_qimm   ; inline operand = 1
  $B1FA  61                         PUSH_qimm   ; inline operand = 1
  $B1FB  62                         PUSH_qimm   ; inline operand = 2
  $B1FC  6B                         PUSH_qimm   ; inline operand = 11
  $B1FD  8E F2 A5                   PUSH_imm2              $A5F2
  $B200  8E F0 00                   PUSH_imm2              $00F0
  $B203  62                         PUSH_qimm   ; inline operand = 2
  $B204  E9 18 C1 0E                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0E
  $B208  2B                         STORE_quick   ; inline operand = 11
  $B209  8B FF                      BYTE_LOADR_imm1        -1
  $B20B  C0                         CMPEQ
  $B20C  D8 1E B2                   JUMPF_abs              $B21E
  $B20F  8E 09 A5                   PUSH_imm2              $A509
  $B212  8E E2 00                   PUSH_imm2              $00E2
  $B215  62                         PUSH_qimm   ; inline operand = 2
  $B216  E9 18 C1 06                CALL_abs_imm1          $C118 (call_in_bank) {native}, $06
  $B21A  8A FF 00                   LOADL_imm2             $00FF
  $B21D  CF                         RETURN
 >$B21E  AC F5 CE                   CALL_abs               $CEF5 (msgbox_de54) {bytecode}
  $B221  AC 15 CF                   CALL_abs               $CF15 (msgbox_de5c) {bytecode}
  $B224  0B                         LOADL_quick   ; inline operand = 11
  $B225  51                         LOADR_qimm   ; inline operand = 1
  $B226  C0                         CMPEQ
  $B227  D8 37 B2                   JUMPF_abs              $B237
  $B22A  8E AB BF                   PUSH_imm2              $BFAB (msg_citizens)
  $B22D  E9 8B CF 02                CALL_abs_imm1          $CF8B (draw_label_de6c) {bytecode}, $02
  $B231  3C                         PUSH_quick   ; inline operand = 12
  $B232  E9 9E AF 02                CALL_abs_imm1          $AF9E (cmd_incite) {bytecode}, $02
  $B236  CF                         RETURN
 >$B237  0B                         LOADL_quick   ; inline operand = 11
  $B238  52                         LOADR_qimm   ; inline operand = 2
  $B239  C0                         CMPEQ
  $B23A  D8 4A B2                   JUMPF_abs              $B24A
  $B23D  8E B7 BF                   PUSH_imm2              $BFB7 (msg_hero)
  $B240  E9 8B CF 02                CALL_abs_imm1          $CF8B (draw_label_de6c) {bytecode}, $02
  $B244  3C                         PUSH_quick   ; inline operand = 12
  $B245  E9 94 B0 02                CALL_abs_imm1          $B094 (cmd_give) {bytecode}, $02
  $B249  CF                         RETURN
 >$B24A  CF                         RETURN

