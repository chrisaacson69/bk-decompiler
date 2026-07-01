VM bytecode disassembly
  ROM:          Bandit Kings of Ancient China (USA).nes
  mode:         bulk dump of bank 4
  opcode spec:  vm-opcodes-v2.toml via nobunaga_vm.OPCODE_INFO (execution-validated lengths)
  labels:       0 CPU addresses named

  bank 4: found 35 bytecode-subroutine stubs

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
  $A017  8C A4 B7                   LOADR_imm2             $B7A4 (dispatch_cmd)
  $A01A  BB                         ADD
  $A01B  B0                         DEREF
  $A01C  EA 02                      CALLPTR_imm1           $02
  $A01E  CF                         RETURN
 >$A01F  CF                         RETURN

; ============================================================
; sub $A020   (frame_off=-6, body @ $A025)
; ============================================================
  $A025  40                         LOADL_qimm   ; inline operand = 0
  $A026  29                         STORE_quick   ; inline operand = 9
  $A027  40                         LOADL_qimm   ; inline operand = 0
  $A028  D6 59 A0                   JUMP_abs               $A059
 >$A02B  0A                         LOADL_quick   ; inline operand = 10
  $A02C  8C 38 72                   LOADR_imm2             $7238
  $A02F  BB                         ADD
  $A030  D3                         BYTE_DEREF
  $A031  8C FF 00                   LOADR_imm2             $00FF
  $A034  C1                         CMPNE
  $A035  D8 57 A0                   JUMPF_abs              $A057
  $A038  0A                         LOADL_quick   ; inline operand = 10
  $A039  8C 38 72                   LOADR_imm2             $7238
  $A03C  BB                         ADD
  $A03D  D3                         BYTE_DEREF
  $A03E  8B 12                      BYTE_LOADR_imm1        +18
  $A040  B5                         MULT
  $A041  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $A044  BB                         ADD
  $A045  2B                         STORE_quick   ; inline operand = 11
  $A046  3B                         PUSH_quick   ; inline operand = 11
  $A047  3D                         PUSH_quick   ; inline operand = 13
  $A048  0E                         LOADL_quick   ; inline operand = 14
  $A049  EA 04                      CALLPTR_imm1           $04
  $A04B  D8 57 A0                   JUMPF_abs              $A057
  $A04E  3C                         PUSH_quick   ; inline operand = 12
  $A04F  0B                         LOADL_quick   ; inline operand = 11
  $A050  B1                         POPSTORE
  $A051  0C                         LOADL_quick   ; inline operand = 12
  $A052  72                         ADD_qimm   ; inline operand = 2
  $A053  2C                         STORE_quick   ; inline operand = 12
  $A054  09                         LOADL_quick   ; inline operand = 9
  $A055  D0                         INC
  $A056  29                         STORE_quick   ; inline operand = 9
 >$A057  0A                         LOADL_quick   ; inline operand = 10
  $A058  D0                         INC
 >$A059  2A                         STORE_quick   ; inline operand = 10
  $A05A  0A                         LOADL_quick   ; inline operand = 10
  $A05B  5B                         LOADR_qimm   ; inline operand = 11
  $A05C  C6                         UCMPLT
  $A05D  D7 2B A0                   JUMPT_abs              $A02B
  $A060  09                         LOADL_quick   ; inline operand = 9
  $A061  CF                         RETURN

; ============================================================
; sub $A062   (frame_off=-12, body @ $A067)
; ============================================================
  $A067  8A 47 79                   LOADL_imm2             $7947 (officer_list_buf)
  $A06A  2B                         STORE_quick   ; inline operand = 11
  $A06B  3E                         PUSH_quick   ; inline operand = 14
  $A06C  3D                         PUSH_quick   ; inline operand = 13
  $A06D  3B                         PUSH_quick   ; inline operand = 11
  $A06E  E9 20 A0 06                CALL_abs_imm1          $A020 (build_neighbor_officer_list) {bytecode}, $06
  $A072  29                         STORE_quick   ; inline operand = 9
  $A073  8E A0 02                   PUSH_imm2              $02A0
  $A076  8E 7C A7                   PUSH_imm2              $A77C
  $A079  8E F0 00                   PUSH_imm2              $00F0
  $A07C  62                         PUSH_qimm   ; inline operand = 2
  $A07D  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $A081  28                         STORE_quick   ; inline operand = 8
  $A082  8E A8 00                   PUSH_imm2              $00A8
  $A085  8E 7C A7                   PUSH_imm2              $A77C
  $A088  8E F0 00                   PUSH_imm2              $00F0
  $A08B  62                         PUSH_qimm   ; inline operand = 2
  $A08C  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $A090  27                         STORE_quick   ; inline operand = 7
  $A091  8E A8 00                   PUSH_imm2              $00A8
  $A094  8E 7C A7                   PUSH_imm2              $A77C
  $A097  8E F0 00                   PUSH_imm2              $00F0
  $A09A  62                         PUSH_qimm   ; inline operand = 2
  $A09B  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $A09F  26                         STORE_quick   ; inline operand = 6
  $A0A0  61                         PUSH_qimm   ; inline operand = 1
  $A0A1  38                         PUSH_quick   ; inline operand = 8
  $A0A2  60                         PUSH_qimm   ; inline operand = 0
  $A0A3  8D 18                      BYTE_PUSH_imm1         +24
  $A0A5  8D 1C                      BYTE_PUSH_imm1         +28
  $A0A7  63                         PUSH_qimm   ; inline operand = 3
  $A0A8  62                         PUSH_qimm   ; inline operand = 2
  $A0A9  8D 18                      BYTE_PUSH_imm1         +24
  $A0AB  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $A0AF  61                         PUSH_qimm   ; inline operand = 1
  $A0B0  36                         PUSH_quick   ; inline operand = 6
  $A0B1  37                         PUSH_quick   ; inline operand = 7
  $A0B2  66                         PUSH_qimm   ; inline operand = 6
  $A0B3  8D 1C                      BYTE_PUSH_imm1         +28
  $A0B5  8D 15                      BYTE_PUSH_imm1         +21
  $A0B7  62                         PUSH_qimm   ; inline operand = 2
  $A0B8  8D 18                      BYTE_PUSH_imm1         +24
  $A0BA  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $A0BE  AC F2 D6                   CALL_abs               $D6F2 (fade_out) {bytecode}
  $A0C1  61                         PUSH_qimm   ; inline operand = 1
  $A0C2  61                         PUSH_qimm   ; inline operand = 1
  $A0C3  61                         PUSH_qimm   ; inline operand = 1
  $A0C4  E9 3F EE 06                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $06
  $A0C8  8E DE 00                   PUSH_imm2              $00DE
  $A0CB  8E 8B 00                   PUSH_imm2              $008B
  $A0CE  60                         PUSH_qimm   ; inline operand = 0
  $A0CF  66                         PUSH_qimm   ; inline operand = 6
  $A0D0  E9 3F EE 08                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $08
  $A0D4  39                         PUSH_quick   ; inline operand = 9
  $A0D5  3B                         PUSH_quick   ; inline operand = 11
  $A0D6  0F                         LOADL_quick   ; inline operand = 15
  $A0D7  EA 04                      CALLPTR_imm1           $04
  $A0D9  61                         PUSH_qimm   ; inline operand = 1
  $A0DA  36                         PUSH_quick   ; inline operand = 6
  $A0DB  37                         PUSH_quick   ; inline operand = 7
  $A0DC  66                         PUSH_qimm   ; inline operand = 6
  $A0DD  8D 1C                      BYTE_PUSH_imm1         +28
  $A0DF  8D 15                      BYTE_PUSH_imm1         +21
  $A0E1  62                         PUSH_qimm   ; inline operand = 2
  $A0E2  68                         PUSH_qimm   ; inline operand = 8
  $A0E3  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $A0E7  37                         PUSH_quick   ; inline operand = 7
  $A0E8  8E 9B A7                   PUSH_imm2              $A79B
  $A0EB  8E F0 00                   PUSH_imm2              $00F0
  $A0EE  62                         PUSH_qimm   ; inline operand = 2
  $A0EF  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $A0F3  AC F5 CE                   CALL_abs               $CEF5 (msgbox_de54) {bytecode}
  $A0F6  AC 7C D6                   CALL_abs               $D67C (fade_in) {bytecode}
  $A0F9  3C                         PUSH_quick   ; inline operand = 12
  $A0FA  E9 8B CF 02                CALL_abs_imm1          $CF8B (draw_label_de6c) {bytecode}, $02
  $A0FE  65                         PUSH_qimm   ; inline operand = 5
  $A0FF  63                         PUSH_qimm   ; inline operand = 3
  $A100  6E                         PUSH_qimm   ; inline operand = 14
  $A101  65                         PUSH_qimm   ; inline operand = 5
  $A102  63                         PUSH_qimm   ; inline operand = 3
  $A103  39                         PUSH_quick   ; inline operand = 9
  $A104  8E 86 A4                   PUSH_imm2              $A486
  $A107  8E F0 00                   PUSH_imm2              $00F0
  $A10A  62                         PUSH_qimm   ; inline operand = 2
  $A10B  E9 18 C1 12                CALL_abs_imm1          $C118 (call_in_bank) {native}, $12
  $A10F  2A                         STORE_quick   ; inline operand = 10
  $A110  AC F2 D6                   CALL_abs               $D6F2 (fade_out) {bytecode}
  $A113  61                         PUSH_qimm   ; inline operand = 1
  $A114  60                         PUSH_qimm   ; inline operand = 0
  $A115  61                         PUSH_qimm   ; inline operand = 1
  $A116  E9 3F EE 06                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $06
  $A11A  61                         PUSH_qimm   ; inline operand = 1
  $A11B  38                         PUSH_quick   ; inline operand = 8
  $A11C  60                         PUSH_qimm   ; inline operand = 0
  $A11D  8D 18                      BYTE_PUSH_imm1         +24
  $A11F  8D 1C                      BYTE_PUSH_imm1         +28
  $A121  63                         PUSH_qimm   ; inline operand = 3
  $A122  62                         PUSH_qimm   ; inline operand = 2
  $A123  68                         PUSH_qimm   ; inline operand = 8
  $A124  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $A128  38                         PUSH_quick   ; inline operand = 8
  $A129  8E 9B A7                   PUSH_imm2              $A79B
  $A12C  8E F0 00                   PUSH_imm2              $00F0
  $A12F  62                         PUSH_qimm   ; inline operand = 2
  $A130  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $A134  AC 7C D6                   CALL_abs               $D67C (fade_in) {bytecode}
  $A137  0A                         LOADL_quick   ; inline operand = 10
  $A138  8B FF                      BYTE_LOADR_imm1        -1
  $A13A  C0                         CMPEQ
  $A13B  D8 40 A1                   JUMPF_abs              $A140
  $A13E  40                         LOADL_qimm   ; inline operand = 0
  $A13F  CF                         RETURN
 >$A140  0A                         LOADL_quick   ; inline operand = 10
  $A141  D1                         DEC
  $A142  D2                         LSHIFT1
  $A143  1B                         LOADR_quick   ; inline operand = 11
  $A144  BB                         ADD
  $A145  B0                         DEREF
  $A146  CF                         RETURN

; ============================================================
; sub $A147   (frame_off=-76, body @ $A14C)
; ============================================================
  $A14C  0C                         LOADL_quick   ; inline operand = 12
  $A14D  74                         ADD_qimm   ; inline operand = 4
  $A14E  D3                         BYTE_DEREF
  $A14F  8B 18                      BYTE_LOADR_imm1        +24
  $A151  B5                         MULT
  $A152  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $A155  BB                         ADD
  $A156  85 B6                      STORE_near             $B6
  $A158  0D                         LOADL_quick   ; inline operand = 13
  $A159  8F 11                      BYTE_ADD_imm1          +17
  $A15B  D3                         BYTE_DEREF
  $A15C  8B 3F                      BYTE_LOADR_imm1        +63
  $A15E  DA                         AND
  $A15F  53                         LOADR_qimm   ; inline operand = 3
  $A160  C0                         CMPEQ
  $A161  D8 6A A1                   JUMPF_abs              $A16A
  $A164  0C                         LOADL_quick   ; inline operand = 12
  $A165  1D                         LOADR_quick   ; inline operand = 13
  $A166  C1                         CMPNE
  $A167  D7 6C A1                   JUMPT_abs              $A16C
 >$A16A  40                         LOADL_qimm   ; inline operand = 0
  $A16B  CF                         RETURN
 >$A16C  3D                         PUSH_quick   ; inline operand = 13
  $A16D  E9 6D D7 02                CALL_abs_imm1          $D76D (is_recruitable) {bytecode}, $02
  $A171  D8 A5 A1                   JUMPF_abs              $A1A5
  $A174  0D                         LOADL_quick   ; inline operand = 13
  $A175  A8 08 7A                   STORE_abs              $7A08 (recruit_flag)
  $A178  8E EA D2                   PUSH_imm2              $D2EA (officer_next4)
  $A17B  DE B8 FF                   LEAL_far               $FFB8
  $A17E  B3                         PUSHL
  $A17F  0D                         LOADL_quick   ; inline operand = 13
  $A180  74                         ADD_qimm   ; inline operand = 4
  $A181  D3                         BYTE_DEREF
  $A182  8B 18                      BYTE_LOADR_imm1        +24
  $A184  B5                         MULT
  $A185  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $A188  BB                         ADD
  $A189  B3                         PUSHL
  $A18A  E9 5B D4 06                CALL_abs_imm1          $D45B (build_officer_list) {bytecode}, $06
  $A18E  85 B4                      STORE_near             $B4
  $A190  DE B8 FF                   LEAL_far               $FFB8
  $A193  B3                         PUSHL
  $A194  E9 37 93 02                CALL_abs_imm1          $9337 {native}, $02
  $A198  CD                         SWAP
  $A199  81 B4                      LOADL_near             $B4
  $A19B  BC                         SUB
  $A19C  85 B4                      STORE_near             $B4
  $A19E  40                         LOADL_qimm   ; inline operand = 0
  $A19F  A8 08 7A                   STORE_abs              $7A08 (recruit_flag)
  $A1A2  D6 B6 A1                   JUMP_abs               $A1B6
 >$A1A5  0D                         LOADL_quick   ; inline operand = 13
  $A1A6  74                         ADD_qimm   ; inline operand = 4
  $A1A7  D3                         BYTE_DEREF
  $A1A8  8B 18                      BYTE_LOADR_imm1        +24
  $A1AA  B5                         MULT
  $A1AB  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $A1AE  BB                         ADD
  $A1AF  B3                         PUSHL
  $A1B0  E9 14 D0 02                CALL_abs_imm1          $D014 (list_count) {bytecode}, $02
  $A1B4  85 B4                      STORE_near             $B4
 >$A1B6  87 B6                      PUSH_near              $B6
  $A1B8  8E 03 A0                   PUSH_imm2              $A003 (cmd_dispatch)
  $A1BB  8E F0 00                   PUSH_imm2              $00F0
  $A1BE  62                         PUSH_qimm   ; inline operand = 2
  $A1BF  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $A1C3  55                         LOADR_qimm   ; inline operand = 5
  $A1C4  B5                         MULT
  $A1C5  B3                         PUSHL
  $A1C6  A4 EE 7B                   LOADL_abs              $7BEE (siege_defender)
  $A1C9  83 B4                      LOADR_near             $B4
  $A1CB  BB                         ADD
  $A1CC  B4                         POPR
  $A1CD  C7                         UCMPLE
  $A1CE  D8 E3 A1                   JUMPF_abs              $A1E3
  $A1D1  3D                         PUSH_quick   ; inline operand = 13
  $A1D2  E9 A3 D2 02                CALL_abs_imm1          $D2A3 (count_officers_in_city) {bytecode}, $02
  $A1D6  51                         LOADR_qimm   ; inline operand = 1
  $A1D7  C7                         UCMPLE
  $A1D8  D8 E3 A1                   JUMPF_abs              $A1E3
  $A1DB  3D                         PUSH_quick   ; inline operand = 13
  $A1DC  E9 7F D2 02                CALL_abs_imm1          $D27F (sub_matches_player2) {bytecode}, $02
  $A1E0  D8 E7 A1                   JUMPF_abs              $A1E7
 >$A1E3  40                         LOADL_qimm   ; inline operand = 0
  $A1E4  D6 E8 A1                   JUMP_abs               $A1E8
 >$A1E7  41                         LOADL_qimm   ; inline operand = 1
 >$A1E8  CF                         RETURN

; ============================================================
; sub $A1E9   (frame_off=-84, body @ $A1EE)
; ============================================================
  $A1EE  AC B9 CF                   CALL_abs               $CFB9 (clear_status_line) {bytecode}
  $A1F1  44                         LOADL_qimm   ; inline operand = 4
  $A1F2  85 B4                      STORE_near             $B4
  $A1F4  45                         LOADL_qimm   ; inline operand = 5
  $A1F5  85 B2                      STORE_near             $B2
  $A1F7  8E CC B7                   PUSH_imm2              $B7CC (msg_heroes)
  $A1FA  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
  $A1FE  0D                         LOADL_quick   ; inline operand = 13
  $A1FF  55                         LOADR_qimm   ; inline operand = 5
  $A200  C8                         UCMPGT
  $A201  D8 0B A2                   JUMPF_abs              $A20B
  $A204  8E DB B7                   PUSH_imm2              $B7DB (msg_heroes_b7db)
  $A207  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
 >$A20B  40                         LOADL_qimm   ; inline operand = 0
  $A20C  85 B6                      STORE_near             $B6
  $A20E  85 B0                      STORE_near             $B0
  $A210  D6 AE A2                   JUMP_abs               $A2AE
 >$A213  0C                         LOADL_quick   ; inline operand = 12
  $A214  B0                         DEREF
  $A215  74                         ADD_qimm   ; inline operand = 4
  $A216  D3                         BYTE_DEREF
  $A217  8B 18                      BYTE_LOADR_imm1        +24
  $A219  B5                         MULT
  $A21A  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $A21D  BB                         ADD
  $A21E  85 AC                      STORE_near             $AC
  $A220  0C                         LOADL_quick   ; inline operand = 12
  $A221  B0                         DEREF
  $A222  B3                         PUSHL
  $A223  E9 6D D7 02                CALL_abs_imm1          $D76D (is_recruitable) {bytecode}, $02
  $A227  D7 35 A2                   JUMPT_abs              $A235
  $A22A  87 AC                      PUSH_near              $AC
  $A22C  E9 14 D0 02                CALL_abs_imm1          $D014 (list_count) {bytecode}, $02
  $A230  85 AE                      STORE_near             $AE
  $A232  D6 5B A2                   JUMP_abs               $A25B
 >$A235  0C                         LOADL_quick   ; inline operand = 12
  $A236  B0                         DEREF
  $A237  A8 08 7A                   STORE_abs              $7A08 (recruit_flag)
  $A23A  8E EA D2                   PUSH_imm2              $D2EA (officer_next4)
  $A23D  DE B8 FF                   LEAL_far               $FFB8
  $A240  B3                         PUSHL
  $A241  87 AC                      PUSH_near              $AC
  $A243  E9 5B D4 06                CALL_abs_imm1          $D45B (build_officer_list) {bytecode}, $06
  $A247  85 AE                      STORE_near             $AE
  $A249  DE B8 FF                   LEAL_far               $FFB8
  $A24C  B3                         PUSHL
  $A24D  E9 37 93 02                CALL_abs_imm1          $9337 {native}, $02
  $A251  CD                         SWAP
  $A252  81 AE                      LOADL_near             $AE
  $A254  BC                         SUB
  $A255  85 AE                      STORE_near             $AE
  $A257  40                         LOADL_qimm   ; inline operand = 0
  $A258  A8 08 7A                   STORE_abs              $7A08 (recruit_flag)
 >$A25B  0C                         LOADL_quick   ; inline operand = 12
  $A25C  B0                         DEREF
  $A25D  B3                         PUSHL
  $A25E  81 B0                      LOADL_near             $B0
  $A260  51                         LOADR_qimm   ; inline operand = 1
  $A261  DA                         AND
  $A262  D8 69 A2                   JUMPF_abs              $A269
  $A265  42                         LOADL_qimm   ; inline operand = 2
  $A266  D6 6A A2                   JUMP_abs               $A26A
 >$A269  40                         LOADL_qimm   ; inline operand = 0
 >$A26A  B3                         PUSHL
  $A26B  87 B2                      PUSH_near              $B2
  $A26D  87 B4                      PUSH_near              $B4
  $A26F  E9 0A D5 08                CALL_abs_imm1          $D50A (draw_char_tiles) {bytecode}, $08
  $A273  87 B2                      PUSH_near              $B2
  $A275  81 B4                      LOADL_near             $B4
  $A277  79                         ADD_qimm   ; inline operand = 9
  $A278  B3                         PUSHL
  $A279  E9 FB C6 04                CALL_abs_imm1          $C6FB (set_cursor_clamped) {bytecode}, $04
  $A27D  87 AE                      PUSH_near              $AE
  $A27F  8E EA B7                   PUSH_imm2              $B7EA
  $A282  E9 82 CB 04                CALL_abs_imm1          $CB82 (draw_format_2x) {bytecode}, $04
  $A286  43                         LOADL_qimm   ; inline operand = 3
  $A287  CD                         SWAP
  $A288  81 B2                      LOADL_near             $B2
  $A28A  BB                         ADD
  $A28B  85 B2                      STORE_near             $B2
  $A28D  81 B2                      LOADL_near             $B2
  $A28F  8B 12                      BYTE_LOADR_imm1        +18
  $A291  C8                         UCMPGT
  $A292  D8 9F A2                   JUMPF_abs              $A29F
  $A295  41                         LOADL_qimm   ; inline operand = 1
  $A296  85 B0                      STORE_near             $B0
  $A298  89 12                      BYTE_LOADL_imm1        +18
  $A29A  85 B4                      STORE_near             $B4
  $A29C  45                         LOADL_qimm   ; inline operand = 5
  $A29D  85 B2                      STORE_near             $B2
 >$A29F  0C                         LOADL_quick   ; inline operand = 12
  $A2A0  72                         ADD_qimm   ; inline operand = 2
  $A2A1  2C                         STORE_quick   ; inline operand = 12
  $A2A2  81 B6                      LOADL_near             $B6
  $A2A4  D0                         INC
  $A2A5  85 B6                      STORE_near             $B6
  $A2A7  D1                         DEC
  $A2A8  81 B0                      LOADL_near             $B0
  $A2AA  D0                         INC
  $A2AB  85 B0                      STORE_near             $B0
  $A2AD  D1                         DEC
 >$A2AE  81 B6                      LOADL_near             $B6
  $A2B0  1D                         LOADR_quick   ; inline operand = 13
  $A2B1  C6                         UCMPLT
  $A2B2  D7 13 A2                   JUMPT_abs              $A213
  $A2B5  8E EE B7                   PUSH_imm2              $B7EE
  $A2B8  E9 B5 C7 02                CALL_abs_imm1          $C7B5 (render_text_2x) {bytecode}, $02
  $A2BC  CF                         RETURN

; ============================================================
; sub $A2BD   (frame_off=+0, body @ $A2C2)
; ============================================================
  $A2C2  0D                         LOADL_quick   ; inline operand = 13
  $A2C3  8F 11                      BYTE_ADD_imm1          +17
  $A2C5  D3                         BYTE_DEREF
  $A2C6  8B 3F                      BYTE_LOADR_imm1        +63
  $A2C8  DA                         AND
  $A2C9  53                         LOADR_qimm   ; inline operand = 3
  $A2CA  C0                         CMPEQ
  $A2CB  D8 DC A2                   JUMPF_abs              $A2DC
  $A2CE  0C                         LOADL_quick   ; inline operand = 12
  $A2CF  1D                         LOADR_quick   ; inline operand = 13
  $A2D0  C1                         CMPNE
  $A2D1  D8 DC A2                   JUMPF_abs              $A2DC
  $A2D4  3D                         PUSH_quick   ; inline operand = 13
  $A2D5  E9 6D D7 02                CALL_abs_imm1          $D76D (is_recruitable) {bytecode}, $02
  $A2D9  D8 E0 A2                   JUMPF_abs              $A2E0
 >$A2DC  40                         LOADL_qimm   ; inline operand = 0
  $A2DD  D6 E1 A2                   JUMP_abs               $A2E1
 >$A2E0  41                         LOADL_qimm   ; inline operand = 1
 >$A2E1  CF                         RETURN

; ============================================================
; sub $A2E2   (frame_off=-4, body @ $A2E7)
; ============================================================
  $A2E7  40                         LOADL_qimm   ; inline operand = 0
  $A2E8  2A                         STORE_quick   ; inline operand = 10
  $A2E9  40                         LOADL_qimm   ; inline operand = 0
  $A2EA  2B                         STORE_quick   ; inline operand = 11
 >$A2EB  0B                         LOADL_quick   ; inline operand = 11
  $A2EC  8C 38 72                   LOADR_imm2             $7238
  $A2EF  BB                         ADD
  $A2F0  D3                         BYTE_DEREF
  $A2F1  8C FF 00                   LOADR_imm2             $00FF
  $A2F4  C1                         CMPNE
  $A2F5  D8 FB A2                   JUMPF_abs              $A2FB
  $A2F8  0A                         LOADL_quick   ; inline operand = 10
  $A2F9  D0                         INC
  $A2FA  2A                         STORE_quick   ; inline operand = 10
 >$A2FB  0B                         LOADL_quick   ; inline operand = 11
  $A2FC  D0                         INC
  $A2FD  2B                         STORE_quick   ; inline operand = 11
  $A2FE  0B                         LOADL_quick   ; inline operand = 11
  $A2FF  5B                         LOADR_qimm   ; inline operand = 11
  $A300  C6                         UCMPLT
  $A301  D7 EB A2                   JUMPT_abs              $A2EB
  $A304  0A                         LOADL_quick   ; inline operand = 10
  $A305  CF                         RETURN

; ============================================================
; sub $A306   (frame_off=-62, body @ $A30B)
; ============================================================
  $A30B  0D                         LOADL_quick   ; inline operand = 13
  $A30C  74                         ADD_qimm   ; inline operand = 4
  $A30D  D3                         BYTE_DEREF
  $A30E  8B 18                      BYTE_LOADR_imm1        +24
  $A310  B5                         MULT
  $A311  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $A314  BB                         ADD
  $A315  85 E4                      STORE_near             $E4
  $A317  0C                         LOADL_quick   ; inline operand = 12
  $A318  8F 16                      BYTE_ADD_imm1          +22
  $A31A  B0                         DEREF
  $A31B  2B                         STORE_quick   ; inline operand = 11
  $A31C  3D                         PUSH_quick   ; inline operand = 13
  $A31D  E9 9F D4 02                CALL_abs_imm1          $D49F (best_stat_index) {bytecode}, $02
  $A321  20                         STORE_quick   ; inline operand = 0
  $A322  30                         PUSH_quick   ; inline operand = 0
  $A323  3D                         PUSH_quick   ; inline operand = 13
  $A324  E9 5E D1 04                CALL_abs_imm1          $D15E (get_char_stat) {bytecode}, $04
  $A328  29                         STORE_quick   ; inline operand = 9
  $A329  30                         PUSH_quick   ; inline operand = 0
  $A32A  3B                         PUSH_quick   ; inline operand = 11
  $A32B  E9 5E D1 04                CALL_abs_imm1          $D15E (get_char_stat) {bytecode}, $04
  $A32F  28                         STORE_quick   ; inline operand = 8
  $A330  0B                         LOADL_quick   ; inline operand = 11
  $A331  7E                         ADD_qimm   ; inline operand = 14
  $A332  B0                         DEREF
  $A333  90 90 01                   ADD_imm2               $0190
  $A336  B3                         PUSHL
  $A337  E9 BF E3 02                CALL_abs_imm1          $E3BF {native}, $02
  $A33B  27                         STORE_quick   ; inline operand = 7
  $A33C  3D                         PUSH_quick   ; inline operand = 13
  $A33D  E9 8C D1 02                CALL_abs_imm1          $D18C (get_char_field23) {bytecode}, $02
  $A341  53                         LOADR_qimm   ; inline operand = 3
  $A342  BD                         LSHIFT
  $A343  26                         STORE_quick   ; inline operand = 6
  $A344  3D                         PUSH_quick   ; inline operand = 13
  $A345  E9 6D D7 02                CALL_abs_imm1          $D76D (is_recruitable) {bytecode}, $02
  $A349  D8 51 A3                   JUMPF_abs              $A351
  $A34C  8D 32                      BYTE_PUSH_imm1         +50
  $A34E  D6 5A A3                   JUMP_abs               $A35A
 >$A351  87 E4                      PUSH_near              $E4
  $A353  E9 34 99 02                CALL_abs_imm1          $9934 {native}, $02
  $A357  5A                         LOADR_qimm   ; inline operand = 10
  $A358  B5                         MULT
  $A359  B3                         PUSHL
 >$A35A  DE F4 FF                   LEAL_far               $FFF4
  $A35D  B3                         PUSHL
  $A35E  E9 75 E1 04                CALL_abs_imm1          $E175 (sub_word_saturating) {bytecode}, $04
  $A362  06                         LOADL_quick   ; inline operand = 6
  $A363  90 90 01                   ADD_imm2               $0190
  $A366  B3                         PUSHL
  $A367  E9 BF E3 02                CALL_abs_imm1          $E3BF {native}, $02
  $A36B  25                         STORE_quick   ; inline operand = 5
  $A36C  67                         PUSH_qimm   ; inline operand = 7
  $A36D  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $A371  19                         LOADR_quick   ; inline operand = 9
  $A372  BB                         ADD
  $A373  B3                         PUSHL
  $A374  35                         PUSH_quick   ; inline operand = 5
  $A375  37                         PUSH_quick   ; inline operand = 7
  $A376  38                         PUSH_quick   ; inline operand = 8
  $A377  E9 3F E1 06                CALL_abs_imm1          $E13F (muldiv) {bytecode}, $06
  $A37B  73                         ADD_qimm   ; inline operand = 3
  $A37C  B4                         POPR
  $A37D  C6                         UCMPLT
  $A37E  D8 87 A3                   JUMPF_abs              $A387
  $A381  4B                         LOADL_qimm   ; inline operand = 11
  $A382  A8 EC 7B                   STORE_abs              $7BEC (cell_flags)
  $A385  40                         LOADL_qimm   ; inline operand = 0
  $A386  CF                         RETURN
 >$A387  3D                         PUSH_quick   ; inline operand = 13
  $A388  E9 6D D7 02                CALL_abs_imm1          $D76D (is_recruitable) {bytecode}, $02
  $A38C  D8 B2 A3                   JUMPF_abs              $A3B2
  $A38F  0D                         LOADL_quick   ; inline operand = 13
  $A390  A8 08 7A                   STORE_abs              $7A08 (recruit_flag)
  $A393  8E EA D2                   PUSH_imm2              $D2EA (officer_next4)
  $A396  8E 47 79                   PUSH_imm2              $7947 (officer_list_buf)
  $A399  87 E4                      PUSH_near              $E4
  $A39B  E9 5B D4 06                CALL_abs_imm1          $D45B (build_officer_list) {bytecode}, $06
  $A39F  21                         STORE_quick   ; inline operand = 1
  $A3A0  8E 47 79                   PUSH_imm2              $7947 (officer_list_buf)
  $A3A3  E9 37 93 02                CALL_abs_imm1          $9337 {native}, $02
  $A3A7  CD                         SWAP
  $A3A8  01                         LOADL_quick   ; inline operand = 1
  $A3A9  BC                         SUB
  $A3AA  21                         STORE_quick   ; inline operand = 1
  $A3AB  40                         LOADL_qimm   ; inline operand = 0
  $A3AC  A8 08 7A                   STORE_abs              $7A08 (recruit_flag)
  $A3AF  D6 BF A3                   JUMP_abs               $A3BF
 >$A3B2  8E FC D2                   PUSH_imm2              $D2FC (deref_word)
  $A3B5  8E 47 79                   PUSH_imm2              $7947 (officer_list_buf)
  $A3B8  87 E4                      PUSH_near              $E4
  $A3BA  E9 5B D4 06                CALL_abs_imm1          $D45B (build_officer_list) {bytecode}, $06
  $A3BE  21                         STORE_quick   ; inline operand = 1
 >$A3BF  63                         PUSH_qimm   ; inline operand = 3
  $A3C0  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $A3C4  73                         ADD_qimm   ; inline operand = 3
  $A3C5  11                         LOADR_quick   ; inline operand = 1
  $A3C6  B5                         MULT
  $A3C7  8B 32                      BYTE_LOADR_imm1        +50
  $A3C9  B5                         MULT
  $A3CA  24                         STORE_quick   ; inline operand = 4
  $A3CB  AC 15 CF                   CALL_abs               $CF15 (msgbox_de5c) {bytecode}
  $A3CE  0C                         LOADL_quick   ; inline operand = 12
  $A3CF  8F 16                      BYTE_ADD_imm1          +22
  $A3D1  B0                         DEREF
  $A3D2  B3                         PUSHL
  $A3D3  E9 B8 D1 02                CALL_abs_imm1          $D1B8 (load_char_record) {bytecode}, $02
  $A3D7  B3                         PUSHL
  $A3D8  DE C4 FF                   LEAL_far               $FFC4
  $A3DB  B3                         PUSHL
  $A3DC  E9 7F DD 04                CALL_abs_imm1          $DD7F {native}, $04
  $A3E0  34                         PUSH_quick   ; inline operand = 4
  $A3E1  3D                         PUSH_quick   ; inline operand = 13
  $A3E2  E9 B8 D1 02                CALL_abs_imm1          $D1B8 (load_char_record) {bytecode}, $02
  $A3E6  B3                         PUSHL
  $A3E7  DE C4 FF                   LEAL_far               $FFC4
  $A3EA  B3                         PUSHL
  $A3EB  8E F3 B7                   PUSH_imm2              $B7F3 (msg_brother_requests_gold_travellingexpenses)
  $A3EE  E9 35 CF 08                CALL_abs_imm1          $CF35 (draw_titled_de64) {bytecode}, $08
  $A3F2  AC 71 CE                   CALL_abs               $CE71 (confirm_dialog) {bytecode}
  $A3F5  D8 37 A4                   JUMPF_abs              $A437
  $A3F8  0C                         LOADL_quick   ; inline operand = 12
  $A3F9  76                         ADD_qimm   ; inline operand = 6
  $A3FA  B0                         DEREF
  $A3FB  14                         LOADR_quick   ; inline operand = 4
  $A3FC  C6                         UCMPLT
  $A3FD  D8 12 A4                   JUMPF_abs              $A412
  $A400  60                         PUSH_qimm   ; inline operand = 0
  $A401  8E 45 A2                   PUSH_imm2              $A245
  $A404  8E E2 00                   PUSH_imm2              $00E2
  $A407  62                         PUSH_qimm   ; inline operand = 2
  $A408  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $A40C  4B                         LOADL_qimm   ; inline operand = 11
  $A40D  A8 EC 7B                   STORE_abs              $7BEC (cell_flags)
  $A410  40                         LOADL_qimm   ; inline operand = 0
  $A411  CF                         RETURN
 >$A412  3C                         PUSH_quick   ; inline operand = 12
  $A413  E9 35 D0 02                CALL_abs_imm1          $D035 (list_sum_field16) {bytecode}, $02
  $A417  23                         STORE_quick   ; inline operand = 3
  $A418  34                         PUSH_quick   ; inline operand = 4
  $A419  0C                         LOADL_quick   ; inline operand = 12
  $A41A  76                         ADD_qimm   ; inline operand = 6
  $A41B  B3                         PUSHL
  $A41C  E9 75 E1 04                CALL_abs_imm1          $E175 (sub_word_saturating) {bytecode}, $04
  $A420  8A 47 79                   LOADL_imm2             $7947 (officer_list_buf)
  $A423  2A                         STORE_quick   ; inline operand = 10
  $A424  0D                         LOADL_quick   ; inline operand = 13
  $A425  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $A428  BC                         SUB
  $A429  8B 12                      BYTE_LOADR_imm1        +18
  $A42B  B8                         UDIV
  $A42C  B3                         PUSHL
  $A42D  E9 69 C1 02                CALL_abs_imm1          $C169 {native}, $02
  $A431  85 E6                      STORE_near             $E6
  $A433  40                         LOADL_qimm   ; inline operand = 0
  $A434  D6 BC A4                   JUMP_abs               $A4BC
 >$A437  4B                         LOADL_qimm   ; inline operand = 11
  $A438  A8 EC 7B                   STORE_abs              $7BEC (cell_flags)
  $A43B  40                         LOADL_qimm   ; inline operand = 0
  $A43C  CF                         RETURN
 >$A43D  0A                         LOADL_quick   ; inline operand = 10
  $A43E  B0                         DEREF
  $A43F  85 C2                      STORE_near             $C2
  $A441  81 C2                      LOADL_near             $C2
  $A443  8F 11                      BYTE_ADD_imm1          +17
  $A445  D3                         BYTE_DEREF
  $A446  8B 3F                      BYTE_LOADR_imm1        +63
  $A448  DA                         AND
  $A449  53                         LOADR_qimm   ; inline operand = 3
  $A44A  C0                         CMPEQ
  $A44B  D8 64 A4                   JUMPF_abs              $A464
  $A44E  65                         PUSH_qimm   ; inline operand = 5
  $A44F  0A                         LOADL_quick   ; inline operand = 10
  $A450  B0                         DEREF
  $A451  B3                         PUSHL
  $A452  E9 18 D2 04                CALL_abs_imm1          $D218 (set_officer_type) {bytecode}, $04
  $A456  0A                         LOADL_quick   ; inline operand = 10
  $A457  B0                         DEREF
  $A458  7D                         ADD_qimm   ; inline operand = 13
  $A459  B3                         PUSHL
  $A45A  6B                         PUSH_qimm   ; inline operand = 11
  $A45B  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $A45F  8F 28                      BYTE_ADD_imm1          +40
  $A461  D6 78 A4                   JUMP_abs               $A478
 >$A464  0A                         LOADL_quick   ; inline operand = 10
  $A465  B0                         DEREF
  $A466  7D                         ADD_qimm   ; inline operand = 13
  $A467  B3                         PUSHL
  $A468  0A                         LOADL_quick   ; inline operand = 10
  $A469  B0                         DEREF
  $A46A  7D                         ADD_qimm   ; inline operand = 13
  $A46B  D3                         BYTE_DEREF
  $A46C  5C                         LOADR_qimm   ; inline operand = 12
  $A46D  B8                         UDIV
  $A46E  B3                         PUSHL
  $A46F  6B                         PUSH_qimm   ; inline operand = 11
  $A470  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $A474  8F 28                      BYTE_ADD_imm1          +40
  $A476  B4                         POPR
  $A477  BC                         SUB
 >$A478  D4                         BYTE_POPSTORE
  $A479  0A                         LOADL_quick   ; inline operand = 10
  $A47A  B0                         DEREF
  $A47B  B3                         PUSHL
  $A47C  E9 6D D7 02                CALL_abs_imm1          $D76D (is_recruitable) {bytecode}, $02
  $A480  D8 90 A4                   JUMPF_abs              $A490
  $A483  0A                         LOADL_quick   ; inline operand = 10
  $A484  B0                         DEREF
  $A485  B3                         PUSHL
  $A486  3C                         PUSH_quick   ; inline operand = 12
  $A487  87 E4                      PUSH_near              $E4
  $A489  E9 21 DB 06                CALL_abs_imm1          $DB21 (list_relink_u4_i0) {bytecode}, $06
  $A48D  D6 9A A4                   JUMP_abs               $A49A
 >$A490  0A                         LOADL_quick   ; inline operand = 10
  $A491  B0                         DEREF
  $A492  B3                         PUSHL
  $A493  3C                         PUSH_quick   ; inline operand = 12
  $A494  87 E4                      PUSH_near              $E4
  $A496  E9 A6 D9 06                CALL_abs_imm1          $D9A6 (list_relink_u0_i0) {bytecode}, $06
 >$A49A  0A                         LOADL_quick   ; inline operand = 10
  $A49B  B0                         DEREF
  $A49C  74                         ADD_qimm   ; inline operand = 4
  $A49D  B3                         PUSHL
  $A49E  0C                         LOADL_quick   ; inline operand = 12
  $A49F  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $A4A2  BC                         SUB
  $A4A3  8B 18                      BYTE_LOADR_imm1        +24
  $A4A5  B8                         UDIV
  $A4A6  D4                         BYTE_POPSTORE
  $A4A7  0A                         LOADL_quick   ; inline operand = 10
  $A4A8  B0                         DEREF
  $A4A9  73                         ADD_qimm   ; inline operand = 3
  $A4AA  B3                         PUSHL
  $A4AB  0C                         LOADL_quick   ; inline operand = 12
  $A4AC  8F 16                      BYTE_ADD_imm1          +22
  $A4AE  B0                         DEREF
  $A4AF  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $A4B2  BC                         SUB
  $A4B3  8B 12                      BYTE_LOADR_imm1        +18
  $A4B5  B8                         UDIV
  $A4B6  D4                         BYTE_POPSTORE
  $A4B7  0A                         LOADL_quick   ; inline operand = 10
  $A4B8  72                         ADD_qimm   ; inline operand = 2
  $A4B9  2A                         STORE_quick   ; inline operand = 10
  $A4BA  02                         LOADL_quick   ; inline operand = 2
  $A4BB  D0                         INC
 >$A4BC  22                         STORE_quick   ; inline operand = 2
  $A4BD  02                         LOADL_quick   ; inline operand = 2
  $A4BE  11                         LOADR_quick   ; inline operand = 1
  $A4BF  C6                         UCMPLT
  $A4C0  D7 3D A4                   JUMPT_abs              $A43D
  $A4C3  81 E6                      LOADL_near             $E6
  $A4C5  8C 38 72                   LOADR_imm2             $7238
  $A4C8  BB                         ADD
  $A4C9  B3                         PUSHL
  $A4CA  8A FF 00                   LOADL_imm2             $00FF
  $A4CD  D4                         BYTE_POPSTORE
  $A4CE  81 E6                      LOADL_near             $E6
  $A4D0  8C 6F 72                   LOADR_imm2             $726F
  $A4D3  BB                         ADD
  $A4D4  B3                         PUSHL
  $A4D5  40                         LOADL_qimm   ; inline operand = 0
  $A4D6  D4                         BYTE_POPSTORE
  $A4D7  81 E4                      LOADL_near             $E4
  $A4D9  76                         ADD_qimm   ; inline operand = 6
  $A4DA  B3                         PUSHL
  $A4DB  40                         LOADL_qimm   ; inline operand = 0
  $A4DC  B1                         POPSTORE
  $A4DD  81 E4                      LOADL_near             $E4
  $A4DF  78                         ADD_qimm   ; inline operand = 8
  $A4E0  B3                         PUSHL
  $A4E1  40                         LOADL_qimm   ; inline operand = 0
  $A4E2  B1                         POPSTORE
  $A4E3  81 E4                      LOADL_near             $E4
  $A4E5  7A                         ADD_qimm   ; inline operand = 10
  $A4E6  B3                         PUSHL
  $A4E7  40                         LOADL_qimm   ; inline operand = 0
  $A4E8  B1                         POPSTORE
  $A4E9  81 E4                      LOADL_near             $E4
  $A4EB  7C                         ADD_qimm   ; inline operand = 12
  $A4EC  B3                         PUSHL
  $A4ED  40                         LOADL_qimm   ; inline operand = 0
  $A4EE  B1                         POPSTORE
  $A4EF  0D                         LOADL_quick   ; inline operand = 13
  $A4F0  74                         ADD_qimm   ; inline operand = 4
  $A4F1  D3                         BYTE_DEREF
  $A4F2  8C 90 72                   LOADR_imm2             $7290 (prefecture_flag)
  $A4F5  BB                         ADD
  $A4F6  B3                         PUSHL
  $A4F7  40                         LOADL_qimm   ; inline operand = 0
  $A4F8  D4                         BYTE_POPSTORE
  $A4F9  81 E6                      LOADL_near             $E6
  $A4FB  D2                         LSHIFT1
  $A4FC  8C 43 72                   LOADR_imm2             $7243 (lord_turn_flag)
  $A4FF  BB                         ADD
  $A500  B3                         PUSHL
  $A501  40                         LOADL_qimm   ; inline operand = 0
  $A502  B1                         POPSTORE
  $A503  81 E6                      LOADL_near             $E6
  $A505  D2                         LSHIFT1
  $A506  8C 59 72                   LOADR_imm2             $7259
  $A509  BB                         ADD
  $A50A  B3                         PUSHL
  $A50B  40                         LOADL_qimm   ; inline operand = 0
  $A50C  B1                         POPSTORE
  $A50D  40                         LOADL_qimm   ; inline operand = 0
  $A50E  22                         STORE_quick   ; inline operand = 2
 >$A50F  81 E6                      LOADL_near             $E6
  $A511  5B                         LOADR_qimm   ; inline operand = 11
  $A512  B5                         MULT
  $A513  12                         LOADR_quick   ; inline operand = 2
  $A514  BB                         ADD
  $A515  8C C1 72                   LOADR_imm2             $72C1
  $A518  BB                         ADD
  $A519  B3                         PUSHL
  $A51A  40                         LOADL_qimm   ; inline operand = 0
  $A51B  D4                         BYTE_POPSTORE
  $A51C  02                         LOADL_quick   ; inline operand = 2
  $A51D  5B                         LOADR_qimm   ; inline operand = 11
  $A51E  B5                         MULT
  $A51F  83 E6                      LOADR_near             $E6
  $A521  BB                         ADD
  $A522  8C C1 72                   LOADR_imm2             $72C1
  $A525  BB                         ADD
  $A526  B3                         PUSHL
  $A527  40                         LOADL_qimm   ; inline operand = 0
  $A528  D4                         BYTE_POPSTORE
  $A529  02                         LOADL_quick   ; inline operand = 2
  $A52A  D0                         INC
  $A52B  22                         STORE_quick   ; inline operand = 2
  $A52C  02                         LOADL_quick   ; inline operand = 2
  $A52D  5B                         LOADR_qimm   ; inline operand = 11
  $A52E  C6                         UCMPLT
  $A52F  D7 0F A5                   JUMPT_abs              $A50F
  $A532  03                         LOADL_quick   ; inline operand = 3
  $A533  D7 4C A5                   JUMPT_abs              $A54C
  $A536  3C                         PUSH_quick   ; inline operand = 12
  $A537  E9 35 D0 02                CALL_abs_imm1          $D035 (list_sum_field16) {bytecode}, $02
  $A53B  50                         LOADR_qimm   ; inline operand = 0
  $A53C  C8                         UCMPGT
  $A53D  D8 4C A5                   JUMPF_abs              $A54C
  $A540  0C                         LOADL_quick   ; inline operand = 12
  $A541  8F 13                      BYTE_ADD_imm1          +19
  $A543  B3                         PUSHL
  $A544  4F                         LOADL_qimm   ; inline operand = 15
  $A545  D4                         BYTE_POPSTORE
  $A546  0C                         LOADL_quick   ; inline operand = 12
  $A547  8F 14                      BYTE_ADD_imm1          +20
  $A549  B3                         PUSHL
  $A54A  4F                         LOADL_qimm   ; inline operand = 15
  $A54B  D4                         BYTE_POPSTORE
 >$A54C  41                         LOADL_qimm   ; inline operand = 1
  $A54D  CF                         RETURN

; ============================================================
; sub $A54E   (frame_off=-4, body @ $A553)
; ============================================================
  $A553  3D                         PUSH_quick   ; inline operand = 13
  $A554  E9 6D D7 02                CALL_abs_imm1          $D76D (is_recruitable) {bytecode}, $02
  $A558  D7 68 A5                   JUMPT_abs              $A568
  $A55B  0D                         LOADL_quick   ; inline operand = 13
  $A55C  74                         ADD_qimm   ; inline operand = 4
  $A55D  D3                         BYTE_DEREF
  $A55E  8B 18                      BYTE_LOADR_imm1        +24
  $A560  B5                         MULT
  $A561  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $A564  BB                         ADD
  $A565  D6 69 A5                   JUMP_abs               $A569
 >$A568  40                         LOADL_qimm   ; inline operand = 0
 >$A569  2B                         STORE_quick   ; inline operand = 11
  $A56A  AC F5 CE                   CALL_abs               $CEF5 (msgbox_de54) {bytecode}
  $A56D  0E                         LOADL_quick   ; inline operand = 14
  $A56E  79                         ADD_qimm   ; inline operand = 9
  $A56F  D3                         BYTE_DEREF
  $A570  B3                         PUSHL
  $A571  8A C8 00                   LOADL_imm2             $00C8
  $A574  B4                         POPR
  $A575  BC                         SUB
  $A576  D2                         LSHIFT1
  $A577  2A                         STORE_quick   ; inline operand = 10
  $A578  0C                         LOADL_quick   ; inline operand = 12
  $A579  76                         ADD_qimm   ; inline operand = 6
  $A57A  B0                         DEREF
  $A57B  1A                         LOADR_quick   ; inline operand = 10
  $A57C  C6                         UCMPLT
  $A57D  D8 91 A5                   JUMPF_abs              $A591
  $A580  AC F5 CE                   CALL_abs               $CEF5 (msgbox_de54) {bytecode}
  $A583  60                         PUSH_qimm   ; inline operand = 0
  $A584  8E 45 A2                   PUSH_imm2              $A245
  $A587  8E E2 00                   PUSH_imm2              $00E2
  $A58A  62                         PUSH_qimm   ; inline operand = 2
  $A58B  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $A58F  40                         LOADL_qimm   ; inline operand = 0
  $A590  CF                         RETURN
 >$A591  3A                         PUSH_quick   ; inline operand = 10
  $A592  8E 36 B8                   PUSH_imm2              $B836 (msg_d_gold_is_necessary)
  $A595  E9 35 CF 04                CALL_abs_imm1          $CF35 (draw_titled_de64) {bytecode}, $04
  $A599  AC 89 CE                   CALL_abs               $CE89 (confirm_dialog_de3a) {bytecode}
  $A59C  D7 AC A5                   JUMPT_abs              $A5AC
  $A59F  8E 09 A5                   PUSH_imm2              $A509
  $A5A2  8E E2 00                   PUSH_imm2              $00E2
  $A5A5  62                         PUSH_qimm   ; inline operand = 2
  $A5A6  E9 18 C1 06                CALL_abs_imm1          $C118 (call_in_bank) {native}, $06
  $A5AA  40                         LOADL_qimm   ; inline operand = 0
  $A5AB  CF                         RETURN
 >$A5AC  3A                         PUSH_quick   ; inline operand = 10
  $A5AD  0C                         LOADL_quick   ; inline operand = 12
  $A5AE  76                         ADD_qimm   ; inline operand = 6
  $A5AF  B3                         PUSHL
  $A5B0  E9 75 E1 04                CALL_abs_imm1          $E175 (sub_word_saturating) {bytecode}, $04
  $A5B4  0B                         LOADL_quick   ; inline operand = 11
  $A5B5  D8 C3 A5                   JUMPF_abs              $A5C3
  $A5B8  8E 0F 27                   PUSH_imm2              $270F
  $A5BB  3A                         PUSH_quick   ; inline operand = 10
  $A5BC  0B                         LOADL_quick   ; inline operand = 11
  $A5BD  76                         ADD_qimm   ; inline operand = 6
  $A5BE  B3                         PUSHL
  $A5BF  E9 63 E1 06                CALL_abs_imm1          $E163 (add_word_clamped) {bytecode}, $06
 >$A5C3  0C                         LOADL_quick   ; inline operand = 12
  $A5C4  8F 16                      BYTE_ADD_imm1          +22
  $A5C6  B0                         DEREF
  $A5C7  7E                         ADD_qimm   ; inline operand = 14
  $A5C8  B0                         DEREF
  $A5C9  B3                         PUSHL
  $A5CA  0D                         LOADL_quick   ; inline operand = 13
  $A5CB  7E                         ADD_qimm   ; inline operand = 14
  $A5CC  B0                         DEREF
  $A5CD  B3                         PUSHL
  $A5CE  3D                         PUSH_quick   ; inline operand = 13
  $A5CF  E9 8C D1 02                CALL_abs_imm1          $D18C (get_char_field23) {bytecode}, $02
  $A5D3  B3                         PUSHL
  $A5D4  A5 F9 71                   BYTE_LOADL_abs         $71F9 (difficulty)
  $A5D7  D0                         INC
  $A5D8  B4                         POPR
  $A5D9  B5                         MULT
  $A5DA  B4                         POPR
  $A5DB  BB                         ADD
  $A5DC  B4                         POPR
  $A5DD  C9                         UCMPGE
  $A5DE  D8 E7 A5                   JUMPF_abs              $A5E7
  $A5E1  4B                         LOADL_qimm   ; inline operand = 11
  $A5E2  A8 EC 7B                   STORE_abs              $7BEC (cell_flags)
  $A5E5  40                         LOADL_qimm   ; inline operand = 0
  $A5E6  CF                         RETURN
 >$A5E7  3E                         PUSH_quick   ; inline operand = 14
  $A5E8  3D                         PUSH_quick   ; inline operand = 13
  $A5E9  3C                         PUSH_quick   ; inline operand = 12
  $A5EA  E9 06 A3 06                CALL_abs_imm1          $A306 (resolve_invite_prefecture) {bytecode}, $06
  $A5EE  CF                         RETURN

; ============================================================
; sub $A5EF   (frame_off=-24, body @ $A5F4)
; ============================================================
  $A5F4  8A FF 00                   LOADL_imm2             $00FF
  $A5F7  A8 EC 7B                   STORE_abs              $7BEC (cell_flags)
  $A5FA  AC 15 CF                   CALL_abs               $CF15 (msgbox_de5c) {bytecode}
  $A5FD  8E BB B7                   PUSH_imm2              $B7BB (msg_invite_to_lair)
  $A600  E9 8B CF 02                CALL_abs_imm1          $CF8B (draw_label_de6c) {bytecode}, $02
  $A604  AC F5 CE                   CALL_abs               $CEF5 (msgbox_de54) {bytecode}
  $A607  AC E2 A2                   CALL_abs               $A2E2 (count_active_neighbors) {bytecode}
  $A60A  51                         LOADR_qimm   ; inline operand = 1
  $A60B  C7                         UCMPLE
  $A60C  D8 20 A6                   JUMPF_abs              $A620
  $A60F  8D 1A                      BYTE_PUSH_imm1         +26
  $A611  8E 45 A2                   PUSH_imm2              $A245
  $A614  8E E2 00                   PUSH_imm2              $00E2
  $A617  62                         PUSH_qimm   ; inline operand = 2
  $A618  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $A61C  8A FF 00                   LOADL_imm2             $00FF
  $A61F  CF                         RETURN
 >$A620  0C                         LOADL_quick   ; inline operand = 12
  $A621  76                         ADD_qimm   ; inline operand = 6
  $A622  B0                         DEREF
  $A623  8C C8 00                   LOADR_imm2             $00C8
  $A626  C6                         UCMPLT
  $A627  D8 3D A6                   JUMPF_abs              $A63D
  $A62A  AC F5 CE                   CALL_abs               $CEF5 (msgbox_de54) {bytecode}
  $A62D  60                         PUSH_qimm   ; inline operand = 0
  $A62E  8E 45 A2                   PUSH_imm2              $A245
  $A631  8E E2 00                   PUSH_imm2              $00E2
  $A634  62                         PUSH_qimm   ; inline operand = 2
  $A635  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $A639  8A FF 00                   LOADL_imm2             $00FF
  $A63C  CF                         RETURN
 >$A63D  0C                         LOADL_quick   ; inline operand = 12
  $A63E  8F 16                      BYTE_ADD_imm1          +22
  $A640  B0                         DEREF
  $A641  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $A644  BC                         SUB
  $A645  8B 12                      BYTE_LOADR_imm1        +18
  $A647  B8                         UDIV
  $A648  B3                         PUSHL
  $A649  E9 69 C1 02                CALL_abs_imm1          $C169 {native}, $02
  $A64D  8C 38 72                   LOADR_imm2             $7238
  $A650  BB                         ADD
  $A651  D3                         BYTE_DEREF
  $A652  8B 12                      BYTE_LOADR_imm1        +18
  $A654  B5                         MULT
  $A655  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $A658  BB                         ADD
  $A659  29                         STORE_quick   ; inline operand = 9
  $A65A  8E 47 A1                   PUSH_imm2              $A147 (can_invite_officer)
  $A65D  39                         PUSH_quick   ; inline operand = 9
  $A65E  8E 47 79                   PUSH_imm2              $7947 (officer_list_buf)
  $A661  E9 20 A0 06                CALL_abs_imm1          $A020 (build_neighbor_officer_list) {bytecode}, $06
  $A665  D7 79 A6                   JUMPT_abs              $A679
  $A668  8D 1B                      BYTE_PUSH_imm1         +27
  $A66A  8E 45 A2                   PUSH_imm2              $A245
  $A66D  8E E2 00                   PUSH_imm2              $00E2
  $A670  62                         PUSH_qimm   ; inline operand = 2
  $A671  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $A675  8A FF 00                   LOADL_imm2             $00FF
  $A678  CF                         RETURN
 >$A679  AC F5 CE                   CALL_abs               $CEF5 (msgbox_de54) {bytecode}
  $A67C  8E E9 A1                   PUSH_imm2              $A1E9 (draw_invite_list)
  $A67F  8E 47 A1                   PUSH_imm2              $A147 (can_invite_officer)
  $A682  39                         PUSH_quick   ; inline operand = 9
  $A683  8E 4D B8                   PUSH_imm2              $B84D (msg_invite_who_to_the_lair)
  $A686  E9 62 A0 08                CALL_abs_imm1          $A062 (select_officer_portrait) {bytecode}, $08
  $A68A  2A                         STORE_quick   ; inline operand = 10
  $A68B  D7 9D A6                   JUMPT_abs              $A69D
  $A68E  8E 09 A5                   PUSH_imm2              $A509
  $A691  8E E2 00                   PUSH_imm2              $00E2
  $A694  62                         PUSH_qimm   ; inline operand = 2
  $A695  E9 18 C1 06                CALL_abs_imm1          $C118 (call_in_bank) {native}, $06
  $A699  8A FF 00                   LOADL_imm2             $00FF
  $A69C  CF                         RETURN
 >$A69D  0A                         LOADL_quick   ; inline operand = 10
  $A69E  74                         ADD_qimm   ; inline operand = 4
  $A69F  D3                         BYTE_DEREF
  $A6A0  8B 18                      BYTE_LOADR_imm1        +24
  $A6A2  B5                         MULT
  $A6A3  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $A6A6  BB                         ADD
  $A6A7  28                         STORE_quick   ; inline operand = 8
  $A6A8  61                         PUSH_qimm   ; inline operand = 1
  $A6A9  E9 5B 8B 02                CALL_abs_imm1          $8B5B {native}, $02
 >$A6AD  AC F5 CE                   CALL_abs               $CEF5 (msgbox_de54) {bytecode}
  $A6B0  8E C0 83                   PUSH_imm2              $83C0
  $A6B3  8E FC D2                   PUSH_imm2              $D2FC (deref_word)
  $A6B6  3C                         PUSH_quick   ; inline operand = 12
  $A6B7  8E 65 B8                   PUSH_imm2              $B865 (msg_send_who_as_a_messenger)
  $A6BA  E9 AA 8C 08                CALL_abs_imm1          $8CAA {native}, $08
  $A6BE  2B                         STORE_quick   ; inline operand = 11
  $A6BF  D7 D6 A6                   JUMPT_abs              $A6D6
  $A6C2  60                         PUSH_qimm   ; inline operand = 0
  $A6C3  E9 5B 8B 02                CALL_abs_imm1          $8B5B {native}, $02
  $A6C7  8E 09 A5                   PUSH_imm2              $A509
  $A6CA  8E E2 00                   PUSH_imm2              $00E2
  $A6CD  62                         PUSH_qimm   ; inline operand = 2
  $A6CE  E9 18 C1 06                CALL_abs_imm1          $C118 (call_in_bank) {native}, $06
  $A6D2  8A FF 00                   LOADL_imm2             $00FF
  $A6D5  CF                         RETURN
 >$A6D6  6B                         PUSH_qimm   ; inline operand = 11
  $A6D7  3B                         PUSH_quick   ; inline operand = 11
  $A6D8  8E A2 A1                   PUSH_imm2              $A1A2
  $A6DB  8E F0 00                   PUSH_imm2              $00F0
  $A6DE  62                         PUSH_qimm   ; inline operand = 2
  $A6DF  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
  $A6E3  D8 AD A6                   JUMPF_abs              $A6AD
  $A6E6  60                         PUSH_qimm   ; inline operand = 0
  $A6E7  E9 5B 8B 02                CALL_abs_imm1          $8B5B {native}, $02
  $A6EB  3A                         PUSH_quick   ; inline operand = 10
  $A6EC  E9 B8 D1 02                CALL_abs_imm1          $D1B8 (load_char_record) {bytecode}, $02
  $A6F0  B3                         PUSHL
  $A6F1  DE E8 FF                   LEAL_far               $FFE8
  $A6F4  B3                         PUSHL
  $A6F5  E9 7F DD 04                CALL_abs_imm1          $DD7F {native}, $04
  $A6F9  3B                         PUSH_quick   ; inline operand = 11
  $A6FA  3A                         PUSH_quick   ; inline operand = 10
  $A6FB  3C                         PUSH_quick   ; inline operand = 12
  $A6FC  E9 4E A5 06                CALL_abs_imm1          $A54E (negotiate_invite) {bytecode}, $06
  $A700  D8 2C A7                   JUMPF_abs              $A72C
  $A703  AC 15 CF                   CALL_abs               $CF15 (msgbox_de5c) {bytecode}
  $A706  DE E8 FF                   LEAL_far               $FFE8
  $A709  B3                         PUSHL
  $A70A  8E 7E B8                   PUSH_imm2              $B87E (msg_s_has_acceptedour_invitation)
  $A70D  E9 35 CF 04                CALL_abs_imm1          $CF35 (draw_titled_de64) {bytecode}, $04
  $A711  08                         LOADL_quick   ; inline operand = 8
  $A712  8F 12                      BYTE_ADD_imm1          +18
  $A714  B3                         PUSHL
  $A715  40                         LOADL_qimm   ; inline operand = 0
  $A716  D4                         BYTE_POPSTORE
  $A717  38                         PUSH_quick   ; inline operand = 8
  $A718  8E 2F A2                   PUSH_imm2              $A22F
  $A71B  8E F0 00                   PUSH_imm2              $00F0
  $A71E  62                         PUSH_qimm   ; inline operand = 2
  $A71F  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $A723  6B                         PUSH_qimm   ; inline operand = 11
  $A724  3B                         PUSH_quick   ; inline operand = 11
  $A725  E9 51 8C 04                CALL_abs_imm1          $8C51 {native}, $04
  $A729  D6 54 A7                   JUMP_abs               $A754
 >$A72C  A4 EC 7B                   LOADL_abs              $7BEC (cell_flags)
  $A72F  8C FF 00                   LOADR_imm2             $00FF
  $A732  C0                         CMPEQ
  $A733  D8 3A A7                   JUMPF_abs              $A73A
  $A736  8A FF 00                   LOADL_imm2             $00FF
  $A739  CF                         RETURN
 >$A73A  AC 15 CF                   CALL_abs               $CF15 (msgbox_de5c) {bytecode}
  $A73D  DE E8 FF                   LEAL_far               $FFE8
  $A740  B3                         PUSHL
  $A741  8E A2 B8                   PUSH_imm2              $B8A2 (msg_s_has_refusedour_invitation)
  $A744  E9 35 CF 04                CALL_abs_imm1          $CF35 (draw_titled_de64) {bytecode}, $04
  $A748  8D 17                      BYTE_PUSH_imm1         +23
  $A74A  0B                         LOADL_quick   ; inline operand = 11
  $A74B  7C                         ADD_qimm   ; inline operand = 12
  $A74C  B3                         PUSHL
  $A74D  0B                         LOADL_quick   ; inline operand = 11
  $A74E  79                         ADD_qimm   ; inline operand = 9
  $A74F  B3                         PUSHL
  $A750  E9 16 8C 06                CALL_abs_imm1          $8C16 {native}, $06
 >$A754  6B                         PUSH_qimm   ; inline operand = 11
  $A755  3B                         PUSH_quick   ; inline operand = 11
  $A756  E9 89 8C 04                CALL_abs_imm1          $8C89 {native}, $04
  $A75A  4B                         LOADL_qimm   ; inline operand = 11
  $A75B  CF                         RETURN

; ============================================================
; sub $A75C   (frame_off=-4, body @ $A761)
; ============================================================
  $A761  AC 15 CF                   CALL_abs               $CF15 (msgbox_de5c) {bytecode}
  $A764  0C                         LOADL_quick   ; inline operand = 12
  $A765  8F 16                      BYTE_ADD_imm1          +22
  $A767  B0                         DEREF
  $A768  8F 11                      BYTE_ADD_imm1          +17
  $A76A  D3                         BYTE_DEREF
  $A76B  8B 3F                      BYTE_LOADR_imm1        +63
  $A76D  DA                         AND
  $A76E  53                         LOADR_qimm   ; inline operand = 3
  $A76F  C0                         CMPEQ
  $A770  D7 84 A7                   JUMPT_abs              $A784
  $A773  8D 19                      BYTE_PUSH_imm1         +25
  $A775  8E 45 A2                   PUSH_imm2              $A245
  $A778  8E E2 00                   PUSH_imm2              $00E2
  $A77B  62                         PUSH_qimm   ; inline operand = 2
  $A77C  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $A780  8A FF 00                   LOADL_imm2             $00FF
  $A783  CF                         RETURN
 >$A784  8E AA B7                   PUSH_imm2              $B7AA (msg_do_which)
  $A787  E9 8B CF 02                CALL_abs_imm1          $CF8B (draw_label_de6c) {bytecode}, $02
  $A78B  61                         PUSH_qimm   ; inline operand = 1
  $A78C  61                         PUSH_qimm   ; inline operand = 1
  $A78D  62                         PUSH_qimm   ; inline operand = 2
  $A78E  65                         PUSH_qimm   ; inline operand = 5
  $A78F  8E F2 A5                   PUSH_imm2              $A5F2
  $A792  8E F0 00                   PUSH_imm2              $00F0
  $A795  62                         PUSH_qimm   ; inline operand = 2
  $A796  E9 18 C1 0E                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0E
  $A79A  2B                         STORE_quick   ; inline operand = 11
  $A79B  8B FF                      BYTE_LOADR_imm1        -1
  $A79D  C0                         CMPEQ
  $A79E  D8 B0 A7                   JUMPF_abs              $A7B0
  $A7A1  8E 09 A5                   PUSH_imm2              $A509
  $A7A4  8E E2 00                   PUSH_imm2              $00E2
  $A7A7  62                         PUSH_qimm   ; inline operand = 2
  $A7A8  E9 18 C1 06                CALL_abs_imm1          $C118 (call_in_bank) {native}, $06
  $A7AC  8A FF 00                   LOADL_imm2             $00FF
  $A7AF  CF                         RETURN
 >$A7B0  0B                         LOADL_quick   ; inline operand = 11
  $A7B1  51                         LOADR_qimm   ; inline operand = 1
  $A7B2  C0                         CMPEQ
  $A7B3  D8 BE A7                   JUMPF_abs              $A7BE
  $A7B6  3C                         PUSH_quick   ; inline operand = 12
  $A7B7  E9 C9 A8 02                CALL_abs_imm1          $A8C9 (cmd_treaty) {bytecode}, $02
  $A7BB  D6 D1 A7                   JUMP_abs               $A7D1
 >$A7BE  0B                         LOADL_quick   ; inline operand = 11
  $A7BF  52                         LOADR_qimm   ; inline operand = 2
  $A7C0  C0                         CMPEQ
  $A7C1  D8 D2 A7                   JUMPF_abs              $A7D2
  $A7C4  3C                         PUSH_quick   ; inline operand = 12
  $A7C5  E9 14 D0 02                CALL_abs_imm1          $D014 (list_count) {bytecode}, $02
  $A7C9  A8 EE 7B                   STORE_abs              $7BEE (siege_defender)
  $A7CC  3C                         PUSH_quick   ; inline operand = 12
  $A7CD  E9 EF A5 02                CALL_abs_imm1          $A5EF (cmd_invite_lair) {bytecode}, $02
 >$A7D1  2A                         STORE_quick   ; inline operand = 10
 >$A7D2  40                         LOADL_qimm   ; inline operand = 0
  $A7D3  A8 08 7A                   STORE_abs              $7A08 (recruit_flag)
  $A7D6  0A                         LOADL_quick   ; inline operand = 10
  $A7D7  CF                         RETURN

; ============================================================
; sub $A7D8   (frame_off=-10, body @ $A7DD)
; ============================================================
  $A7DD  AC B9 CF                   CALL_abs               $CFB9 (clear_status_line) {bytecode}
  $A7E0  44                         LOADL_qimm   ; inline operand = 4
  $A7E1  2A                         STORE_quick   ; inline operand = 10
  $A7E2  45                         LOADL_qimm   ; inline operand = 5
  $A7E3  29                         STORE_quick   ; inline operand = 9
  $A7E4  8E C6 B8                   PUSH_imm2              $B8C6 (msg_terr)
  $A7E7  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
  $A7EB  0D                         LOADL_quick   ; inline operand = 13
  $A7EC  55                         LOADR_qimm   ; inline operand = 5
  $A7ED  C8                         UCMPGT
  $A7EE  D8 F8 A7                   JUMPF_abs              $A7F8
  $A7F1  8E D3 B8                   PUSH_imm2              $B8D3 (msg_terr_b8d3)
  $A7F4  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
 >$A7F8  40                         LOADL_qimm   ; inline operand = 0
  $A7F9  2B                         STORE_quick   ; inline operand = 11
  $A7FA  28                         STORE_quick   ; inline operand = 8
  $A7FB  D6 67 A8                   JUMP_abs               $A867
 >$A7FE  0C                         LOADL_quick   ; inline operand = 12
  $A7FF  B0                         DEREF
  $A800  B3                         PUSHL
  $A801  08                         LOADL_quick   ; inline operand = 8
  $A802  51                         LOADR_qimm   ; inline operand = 1
  $A803  DA                         AND
  $A804  D8 0B A8                   JUMPF_abs              $A80B
  $A807  42                         LOADL_qimm   ; inline operand = 2
  $A808  D6 0C A8                   JUMP_abs               $A80C
 >$A80B  40                         LOADL_qimm   ; inline operand = 0
 >$A80C  B3                         PUSHL
  $A80D  39                         PUSH_quick   ; inline operand = 9
  $A80E  3A                         PUSH_quick   ; inline operand = 10
  $A80F  E9 0A D5 08                CALL_abs_imm1          $D50A (draw_char_tiles) {bytecode}, $08
  $A813  0C                         LOADL_quick   ; inline operand = 12
  $A814  B0                         DEREF
  $A815  B3                         PUSHL
  $A816  E9 6D D7 02                CALL_abs_imm1          $D76D (is_recruitable) {bytecode}, $02
  $A81A  D7 49 A8                   JUMPT_abs              $A849
  $A81D  0C                         LOADL_quick   ; inline operand = 12
  $A81E  B0                         DEREF
  $A81F  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $A822  BC                         SUB
  $A823  8B 12                      BYTE_LOADR_imm1        +18
  $A825  B8                         UDIV
  $A826  B3                         PUSHL
  $A827  E9 69 C1 02                CALL_abs_imm1          $C169 {native}, $02
  $A82B  D0                         INC
  $A82C  27                         STORE_quick   ; inline operand = 7
  $A82D  8E F3 00                   PUSH_imm2              $00F3
  $A830  07                         LOADL_quick   ; inline operand = 7
  $A831  8C CA A3                   LOADR_imm2             $A3CA
  $A834  BB                         ADD
  $A835  B3                         PUSHL
  $A836  07                         LOADL_quick   ; inline operand = 7
  $A837  8C BC A3                   LOADR_imm2             $A3BC
  $A83A  BB                         ADD
  $A83B  B3                         PUSHL
  $A83C  61                         PUSH_qimm   ; inline operand = 1
  $A83D  61                         PUSH_qimm   ; inline operand = 1
  $A83E  09                         LOADL_quick   ; inline operand = 9
  $A83F  D0                         INC
  $A840  B3                         PUSHL
  $A841  0A                         LOADL_quick   ; inline operand = 10
  $A842  7A                         ADD_qimm   ; inline operand = 10
  $A843  B3                         PUSHL
  $A844  68                         PUSH_qimm   ; inline operand = 8
  $A845  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
 >$A849  43                         LOADL_qimm   ; inline operand = 3
  $A84A  CD                         SWAP
  $A84B  09                         LOADL_quick   ; inline operand = 9
  $A84C  BB                         ADD
  $A84D  29                         STORE_quick   ; inline operand = 9
  $A84E  09                         LOADL_quick   ; inline operand = 9
  $A84F  8B 12                      BYTE_LOADR_imm1        +18
  $A851  C8                         UCMPGT
  $A852  D8 5C A8                   JUMPF_abs              $A85C
  $A855  41                         LOADL_qimm   ; inline operand = 1
  $A856  28                         STORE_quick   ; inline operand = 8
  $A857  89 12                      BYTE_LOADL_imm1        +18
  $A859  2A                         STORE_quick   ; inline operand = 10
  $A85A  45                         LOADL_qimm   ; inline operand = 5
  $A85B  29                         STORE_quick   ; inline operand = 9
 >$A85C  0C                         LOADL_quick   ; inline operand = 12
  $A85D  72                         ADD_qimm   ; inline operand = 2
  $A85E  2C                         STORE_quick   ; inline operand = 12
  $A85F  0B                         LOADL_quick   ; inline operand = 11
  $A860  D0                         INC
  $A861  2B                         STORE_quick   ; inline operand = 11
  $A862  D1                         DEC
  $A863  08                         LOADL_quick   ; inline operand = 8
  $A864  D0                         INC
  $A865  28                         STORE_quick   ; inline operand = 8
  $A866  D1                         DEC
 >$A867  0B                         LOADL_quick   ; inline operand = 11
  $A868  1D                         LOADR_quick   ; inline operand = 13
  $A869  C6                         UCMPLT
  $A86A  D7 FE A7                   JUMPT_abs              $A7FE
  $A86D  8E E0 B8                   PUSH_imm2              $B8E0
  $A870  E9 B5 C7 02                CALL_abs_imm1          $C7B5 (render_text_2x) {bytecode}, $02
  $A874  CF                         RETURN

; ============================================================
; sub $A875   (frame_off=+0, body @ $A87A)
; ============================================================
  $A87A  0D                         LOADL_quick   ; inline operand = 13
  $A87B  8F 16                      BYTE_ADD_imm1          +22
  $A87D  B0                         DEREF
  $A87E  73                         ADD_qimm   ; inline operand = 3
  $A87F  D3                         BYTE_DEREF
  $A880  8B 12                      BYTE_LOADR_imm1        +18
  $A882  B5                         MULT
  $A883  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $A886  BB                         ADD
  $A887  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $A88A  BC                         SUB
  $A88B  8B 12                      BYTE_LOADR_imm1        +18
  $A88D  B8                         UDIV
  $A88E  B3                         PUSHL
  $A88F  E9 69 C1 02                CALL_abs_imm1          $C169 {native}, $02
  $A893  B3                         PUSHL
  $A894  0C                         LOADL_quick   ; inline operand = 12
  $A895  8F 16                      BYTE_ADD_imm1          +22
  $A897  B0                         DEREF
  $A898  73                         ADD_qimm   ; inline operand = 3
  $A899  D3                         BYTE_DEREF
  $A89A  8B 12                      BYTE_LOADR_imm1        +18
  $A89C  B5                         MULT
  $A89D  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $A8A0  BB                         ADD
  $A8A1  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $A8A4  BC                         SUB
  $A8A5  8B 12                      BYTE_LOADR_imm1        +18
  $A8A7  B8                         UDIV
  $A8A8  B3                         PUSHL
  $A8A9  E9 69 C1 02                CALL_abs_imm1          $C169 {native}, $02
  $A8AD  5B                         LOADR_qimm   ; inline operand = 11
  $A8AE  B5                         MULT
  $A8AF  B4                         POPR
  $A8B0  BB                         ADD
  $A8B1  8C C1 72                   LOADR_imm2             $72C1
  $A8B4  BB                         ADD
  $A8B5  D3                         BYTE_DEREF
  $A8B6  CF                         RETURN

; ============================================================
; sub $A8B7   (frame_off=+0, body @ $A8BC)
; ============================================================
  $A8BC  3D                         PUSH_quick   ; inline operand = 13
  $A8BD  3C                         PUSH_quick   ; inline operand = 12
  $A8BE  E9 75 A8 04                CALL_abs_imm1          $A875 (get_relation) {bytecode}, $04
  $A8C2  D8 C7 A8                   JUMPF_abs              $A8C7
  $A8C5  40                         LOADL_qimm   ; inline operand = 0
  $A8C6  CF                         RETURN
 >$A8C7  41                         LOADL_qimm   ; inline operand = 1
  $A8C8  CF                         RETURN

; ============================================================
; sub $A8C9   (frame_off=-44, body @ $A8CE)
; ============================================================
  $A8CE  AC 15 CF                   CALL_abs               $CF15 (msgbox_de5c) {bytecode}
  $A8D1  8E E5 B8                   PUSH_imm2              $B8E5 (msg_treaty)
  $A8D4  E9 8B CF 02                CALL_abs_imm1          $CF8B (draw_label_de6c) {bytecode}, $02
  $A8D8  3C                         PUSH_quick   ; inline operand = 12
  $A8D9  E9 66 D0 02                CALL_abs_imm1          $D066 (sub_is_type3) {bytecode}, $02
  $A8DD  D7 F1 A8                   JUMPT_abs              $A8F1
  $A8E0  8D 1C                      BYTE_PUSH_imm1         +28
  $A8E2  8E 45 A2                   PUSH_imm2              $A245
  $A8E5  8E E2 00                   PUSH_imm2              $00E2
  $A8E8  62                         PUSH_qimm   ; inline operand = 2
  $A8E9  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $A8ED  8A FF 00                   LOADL_imm2             $00FF
  $A8F0  CF                         RETURN
 >$A8F1  0C                         LOADL_quick   ; inline operand = 12
  $A8F2  76                         ADD_qimm   ; inline operand = 6
  $A8F3  B0                         DEREF
  $A8F4  8B 64                      BYTE_LOADR_imm1        +100
  $A8F6  C6                         UCMPLT
  $A8F7  D8 0A A9                   JUMPF_abs              $A90A
  $A8FA  60                         PUSH_qimm   ; inline operand = 0
  $A8FB  8E 45 A2                   PUSH_imm2              $A245
  $A8FE  8E E2 00                   PUSH_imm2              $00E2
  $A901  62                         PUSH_qimm   ; inline operand = 2
  $A902  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $A906  8A FF 00                   LOADL_imm2             $00FF
  $A909  CF                         RETURN
 >$A90A  0C                         LOADL_quick   ; inline operand = 12
  $A90B  8F 16                      BYTE_ADD_imm1          +22
  $A90D  B0                         DEREF
  $A90E  73                         ADD_qimm   ; inline operand = 3
  $A90F  D3                         BYTE_DEREF
  $A910  8B 12                      BYTE_LOADR_imm1        +18
  $A912  B5                         MULT
  $A913  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $A916  BB                         ADD
  $A917  29                         STORE_quick   ; inline operand = 9
  $A918  8E BD A2                   PUSH_imm2              $A2BD (can_treaty_with)
  $A91B  39                         PUSH_quick   ; inline operand = 9
  $A91C  8E 47 79                   PUSH_imm2              $7947 (officer_list_buf)
  $A91F  E9 20 A0 06                CALL_abs_imm1          $A020 (build_neighbor_officer_list) {bytecode}, $06
  $A923  D7 37 A9                   JUMPT_abs              $A937
  $A926  8D 2A                      BYTE_PUSH_imm1         +42
  $A928  8E 45 A2                   PUSH_imm2              $A245
  $A92B  8E E2 00                   PUSH_imm2              $00E2
  $A92E  62                         PUSH_qimm   ; inline operand = 2
  $A92F  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $A933  8A FF 00                   LOADL_imm2             $00FF
  $A936  CF                         RETURN
 >$A937  8E D8 A7                   PUSH_imm2              $A7D8 (draw_ally_list)
  $A93A  8E BD A2                   PUSH_imm2              $A2BD (can_treaty_with)
  $A93D  39                         PUSH_quick   ; inline operand = 9
  $A93E  8E EE B8                   PUSH_imm2              $B8EE (msg_ally_with_who)
  $A941  E9 62 A0 08                CALL_abs_imm1          $A062 (select_officer_portrait) {bytecode}, $08
  $A945  28                         STORE_quick   ; inline operand = 8
  $A946  D7 58 A9                   JUMPT_abs              $A958
  $A949  8E 09 A5                   PUSH_imm2              $A509
  $A94C  8E E2 00                   PUSH_imm2              $00E2
  $A94F  62                         PUSH_qimm   ; inline operand = 2
  $A950  E9 18 C1 06                CALL_abs_imm1          $C118 (call_in_bank) {native}, $06
  $A954  8A FF 00                   LOADL_imm2             $00FF
  $A957  CF                         RETURN
 >$A958  08                         LOADL_quick   ; inline operand = 8
  $A959  74                         ADD_qimm   ; inline operand = 4
  $A95A  D3                         BYTE_DEREF
  $A95B  8B 18                      BYTE_LOADR_imm1        +24
  $A95D  B5                         MULT
  $A95E  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $A961  BB                         ADD
  $A962  2B                         STORE_quick   ; inline operand = 11
  $A963  3B                         PUSH_quick   ; inline operand = 11
  $A964  3C                         PUSH_quick   ; inline operand = 12
  $A965  E9 75 A8 04                CALL_abs_imm1          $A875 (get_relation) {bytecode}, $04
  $A969  53                         LOADR_qimm   ; inline operand = 3
  $A96A  C0                         CMPEQ
  $A96B  D8 7C A9                   JUMPF_abs              $A97C
  $A96E  AC F5 CE                   CALL_abs               $CEF5 (msgbox_de54) {bytecode}
  $A971  8E FD B8                   PUSH_imm2              $B8FD (msg_such_an_alliance_ismeaningless)
  $A974  E9 8B CF 02                CALL_abs_imm1          $CF8B (draw_label_de6c) {bytecode}, $02
  $A978  8A FF 00                   LOADL_imm2             $00FF
  $A97B  CF                         RETURN
 >$A97C  3B                         PUSH_quick   ; inline operand = 11
  $A97D  3C                         PUSH_quick   ; inline operand = 12
  $A97E  E9 B7 A8 04                CALL_abs_imm1          $A8B7 (has_no_relation) {bytecode}, $04
  $A982  D7 99 A9                   JUMPT_abs              $A999
  $A985  AC F5 CE                   CALL_abs               $CEF5 (msgbox_de54) {bytecode}
  $A988  8E 20 B9                   PUSH_imm2              $B920 (msg_extend_alliance)
  $A98B  E9 8B CF 02                CALL_abs_imm1          $CF8B (draw_label_de6c) {bytecode}, $02
  $A98F  AC 71 CE                   CALL_abs               $CE71 (confirm_dialog) {bytecode}
  $A992  D7 99 A9                   JUMPT_abs              $A999
  $A995  8A FF 00                   LOADL_imm2             $00FF
  $A998  CF                         RETURN
 >$A999  61                         PUSH_qimm   ; inline operand = 1
  $A99A  E9 5B 8B 02                CALL_abs_imm1          $8B5B {native}, $02
 >$A99E  AC F5 CE                   CALL_abs               $CEF5 (msgbox_de54) {bytecode}
  $A9A1  8E C0 83                   PUSH_imm2              $83C0
  $A9A4  8E FC D2                   PUSH_imm2              $D2FC (deref_word)
  $A9A7  3C                         PUSH_quick   ; inline operand = 12
  $A9A8  8E 30 B9                   PUSH_imm2              $B930 (msg_send_who_as_a_messenger_b930)
  $A9AB  E9 AA 8C 08                CALL_abs_imm1          $8CAA {native}, $08
  $A9AF  2A                         STORE_quick   ; inline operand = 10
  $A9B0  D7 C7 A9                   JUMPT_abs              $A9C7
  $A9B3  60                         PUSH_qimm   ; inline operand = 0
  $A9B4  E9 5B 8B 02                CALL_abs_imm1          $8B5B {native}, $02
  $A9B8  8E 09 A5                   PUSH_imm2              $A509
  $A9BB  8E E2 00                   PUSH_imm2              $00E2
  $A9BE  62                         PUSH_qimm   ; inline operand = 2
  $A9BF  E9 18 C1 06                CALL_abs_imm1          $C118 (call_in_bank) {native}, $06
  $A9C3  8A FF 00                   LOADL_imm2             $00FF
  $A9C6  CF                         RETURN
 >$A9C7  6A                         PUSH_qimm   ; inline operand = 10
  $A9C8  3A                         PUSH_quick   ; inline operand = 10
  $A9C9  8E A2 A1                   PUSH_imm2              $A1A2
  $A9CC  8E F0 00                   PUSH_imm2              $00F0
  $A9CF  62                         PUSH_qimm   ; inline operand = 2
  $A9D0  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
  $A9D4  D8 9E A9                   JUMPF_abs              $A99E
  $A9D7  60                         PUSH_qimm   ; inline operand = 0
  $A9D8  E9 5B 8B 02                CALL_abs_imm1          $8B5B {native}, $02
  $A9DC  0A                         LOADL_quick   ; inline operand = 10
  $A9DD  79                         ADD_qimm   ; inline operand = 9
  $A9DE  D3                         BYTE_DEREF
  $A9DF  B3                         PUSHL
  $A9E0  8A C8 00                   LOADL_imm2             $00C8
  $A9E3  B4                         POPR
  $A9E4  BC                         SUB
  $A9E5  27                         STORE_quick   ; inline operand = 7
  $A9E6  AC F5 CE                   CALL_abs               $CEF5 (msgbox_de54) {bytecode}
  $A9E9  37                         PUSH_quick   ; inline operand = 7
  $A9EA  8E 49 B9                   PUSH_imm2              $B949 (msg_it_costs_gold)
  $A9ED  E9 35 CF 04                CALL_abs_imm1          $CF35 (draw_titled_de64) {bytecode}, $04
  $A9F1  0C                         LOADL_quick   ; inline operand = 12
  $A9F2  76                         ADD_qimm   ; inline operand = 6
  $A9F3  B0                         DEREF
  $A9F4  17                         LOADR_quick   ; inline operand = 7
  $A9F5  C6                         UCMPLT
  $A9F6  D8 09 AA                   JUMPF_abs              $AA09
  $A9F9  60                         PUSH_qimm   ; inline operand = 0
  $A9FA  8E 45 A2                   PUSH_imm2              $A245
  $A9FD  8E E2 00                   PUSH_imm2              $00E2
  $AA00  62                         PUSH_qimm   ; inline operand = 2
  $AA01  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $AA05  8A FF 00                   LOADL_imm2             $00FF
  $AA08  CF                         RETURN
 >$AA09  AC 89 CE                   CALL_abs               $CE89 (confirm_dialog_de3a) {bytecode}
  $AA0C  D7 1E AA                   JUMPT_abs              $AA1E
  $AA0F  8E 09 A5                   PUSH_imm2              $A509
  $AA12  8E E2 00                   PUSH_imm2              $00E2
  $AA15  62                         PUSH_qimm   ; inline operand = 2
  $AA16  E9 18 C1 06                CALL_abs_imm1          $C118 (call_in_bank) {native}, $06
  $AA1A  8A FF 00                   LOADL_imm2             $00FF
  $AA1D  CF                         RETURN
 >$AA1E  8E 0F 27                   PUSH_imm2              $270F
  $AA21  37                         PUSH_quick   ; inline operand = 7
  $AA22  0B                         LOADL_quick   ; inline operand = 11
  $AA23  76                         ADD_qimm   ; inline operand = 6
  $AA24  B3                         PUSHL
  $AA25  E9 63 E1 06                CALL_abs_imm1          $E163 (add_word_clamped) {bytecode}, $06
  $AA29  37                         PUSH_quick   ; inline operand = 7
  $AA2A  0C                         LOADL_quick   ; inline operand = 12
  $AA2B  76                         ADD_qimm   ; inline operand = 6
  $AA2C  B3                         PUSHL
  $AA2D  E9 75 E1 04                CALL_abs_imm1          $E175 (sub_word_saturating) {bytecode}, $04
  $AA31  09                         LOADL_quick   ; inline operand = 9
  $AA32  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $AA35  BC                         SUB
  $AA36  8B 12                      BYTE_LOADR_imm1        +18
  $AA38  B8                         UDIV
  $AA39  B3                         PUSHL
  $AA3A  E9 69 C1 02                CALL_abs_imm1          $C169 {native}, $02
  $AA3E  A2 F5 FF                   BYTE_STORE_far         $FFF5
  $AA41  08                         LOADL_quick   ; inline operand = 8
  $AA42  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $AA45  BC                         SUB
  $AA46  8B 12                      BYTE_LOADR_imm1        +18
  $AA48  B8                         UDIV
  $AA49  B3                         PUSHL
  $AA4A  E9 69 C1 02                CALL_abs_imm1          $C169 {native}, $02
  $AA4E  A2 F4 FF                   BYTE_STORE_far         $FFF4
  $AA51  0C                         LOADL_quick   ; inline operand = 12
  $AA52  8F 16                      BYTE_ADD_imm1          +22
  $AA54  B0                         DEREF
  $AA55  B3                         PUSHL
  $AA56  E9 B8 D1 02                CALL_abs_imm1          $D1B8 (load_char_record) {bytecode}, $02
  $AA5A  B3                         PUSHL
  $AA5B  DE E4 FF                   LEAL_far               $FFE4
  $AA5E  B3                         PUSHL
  $AA5F  E9 7F DD 04                CALL_abs_imm1          $DD7F {native}, $04
  $AA63  0B                         LOADL_quick   ; inline operand = 11
  $AA64  8F 16                      BYTE_ADD_imm1          +22
  $AA66  B0                         DEREF
  $AA67  B3                         PUSHL
  $AA68  E9 B8 D1 02                CALL_abs_imm1          $D1B8 (load_char_record) {bytecode}, $02
  $AA6C  B3                         PUSHL
  $AA6D  DE D4 FF                   LEAL_far               $FFD4
  $AA70  B3                         PUSHL
  $AA71  E9 7F DD 04                CALL_abs_imm1          $DD7F {native}, $04
  $AA75  37                         PUSH_quick   ; inline operand = 7
  $AA76  3A                         PUSH_quick   ; inline operand = 10
  $AA77  A0 F4 FF                   BYTE_LOADL_far         $FFF4
  $AA7A  B3                         PUSHL
  $AA7B  A0 F5 FF                   BYTE_LOADL_far         $FFF5
  $AA7E  B3                         PUSHL
  $AA7F  8E 6D A3                   PUSH_imm2              $A36D
  $AA82  8E E2 00                   PUSH_imm2              $00E2
  $AA85  62                         PUSH_qimm   ; inline operand = 2
  $AA86  E9 18 C1 0E                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0E
  $AA8A  D8 C8 AA                   JUMPF_abs              $AAC8
  $AA8D  AC F5 CE                   CALL_abs               $CEF5 (msgbox_de54) {bytecode}
  $AA90  DE D4 FF                   LEAL_far               $FFD4
  $AA93  B3                         PUSHL
  $AA94  8E 5C B9                   PUSH_imm2              $B95C (msg_s_has_agreedto_ally_with)
  $AA97  E9 35 CF 04                CALL_abs_imm1          $CF35 (draw_titled_de64) {bytecode}, $04
  $AA9B  A0 F4 FF                   BYTE_LOADL_far         $FFF4
  $AA9E  B3                         PUSHL
  $AA9F  A0 F5 FF                   BYTE_LOADL_far         $FFF5
  $AAA2  5B                         LOADR_qimm   ; inline operand = 11
  $AAA3  B5                         MULT
  $AAA4  B4                         POPR
  $AAA5  BB                         ADD
  $AAA6  8C C1 72                   LOADR_imm2             $72C1
  $AAA9  BB                         ADD
  $AAAA  B3                         PUSHL
  $AAAB  43                         LOADL_qimm   ; inline operand = 3
  $AAAC  D4                         BYTE_POPSTORE
  $AAAD  A0 F5 FF                   BYTE_LOADL_far         $FFF5
  $AAB0  B3                         PUSHL
  $AAB1  A0 F4 FF                   BYTE_LOADL_far         $FFF4
  $AAB4  5B                         LOADR_qimm   ; inline operand = 11
  $AAB5  B5                         MULT
  $AAB6  B4                         POPR
  $AAB7  BB                         ADD
  $AAB8  8C C1 72                   LOADR_imm2             $72C1
  $AABB  BB                         ADD
  $AABC  B3                         PUSHL
  $AABD  43                         LOADL_qimm   ; inline operand = 3
  $AABE  D4                         BYTE_POPSTORE
  $AABF  6A                         PUSH_qimm   ; inline operand = 10
  $AAC0  3A                         PUSH_quick   ; inline operand = 10
  $AAC1  E9 51 8C 04                CALL_abs_imm1          $8C51 {native}, $04
  $AAC5  D6 E2 AA                   JUMP_abs               $AAE2
 >$AAC8  AC F5 CE                   CALL_abs               $CEF5 (msgbox_de54) {bytecode}
  $AACB  DE E4 FF                   LEAL_far               $FFE4
  $AACE  B3                         PUSHL
  $AACF  8E 7D B9                   PUSH_imm2              $B97D (msg_brother_negotiations_havebroken_down)
  $AAD2  E9 35 CF 04                CALL_abs_imm1          $CF35 (draw_titled_de64) {bytecode}, $04
  $AAD6  8D 12                      BYTE_PUSH_imm1         +18
  $AAD8  0A                         LOADL_quick   ; inline operand = 10
  $AAD9  7C                         ADD_qimm   ; inline operand = 12
  $AADA  B3                         PUSHL
  $AADB  0A                         LOADL_quick   ; inline operand = 10
  $AADC  79                         ADD_qimm   ; inline operand = 9
  $AADD  B3                         PUSHL
  $AADE  E9 16 8C 06                CALL_abs_imm1          $8C16 {native}, $06
 >$AAE2  6A                         PUSH_qimm   ; inline operand = 10
  $AAE3  3A                         PUSH_quick   ; inline operand = 10
  $AAE4  E9 89 8C 04                CALL_abs_imm1          $8C89 {native}, $04
  $AAE8  4A                         LOADL_qimm   ; inline operand = 10
  $AAE9  CF                         RETURN

; ============================================================
; sub $AAEA   (frame_off=-6, body @ $AAEF)
; ============================================================
  $AAEF  8A 3A 73                   LOADL_imm2             $733A (prefecture_array)
  $AAF2  2B                         STORE_quick   ; inline operand = 11
  $AAF3  40                         LOADL_qimm   ; inline operand = 0
  $AAF4  29                         STORE_quick   ; inline operand = 9
  $AAF5  89 31                      BYTE_LOADL_imm1        +49
  $AAF7  2A                         STORE_quick   ; inline operand = 10
 >$AAF8  3B                         PUSH_quick   ; inline operand = 11
  $AAF9  3C                         PUSH_quick   ; inline operand = 12
  $AAFA  E9 53 D0 04                CALL_abs_imm1          $D053 (officers_same_sub3) {bytecode}, $04
  $AAFE  D8 04 AB                   JUMPF_abs              $AB04
  $AB01  09                         LOADL_quick   ; inline operand = 9
  $AB02  D0                         INC
  $AB03  29                         STORE_quick   ; inline operand = 9
 >$AB04  0B                         LOADL_quick   ; inline operand = 11
  $AB05  8F 18                      BYTE_ADD_imm1          +24
  $AB07  2B                         STORE_quick   ; inline operand = 11
  $AB08  0A                         LOADL_quick   ; inline operand = 10
  $AB09  D1                         DEC
  $AB0A  2A                         STORE_quick   ; inline operand = 10
  $AB0B  0A                         LOADL_quick   ; inline operand = 10
  $AB0C  D7 F8 AA                   JUMPT_abs              $AAF8
  $AB0F  09                         LOADL_quick   ; inline operand = 9
  $AB10  CF                         RETURN

; ============================================================
; sub $AB11   (frame_off=-6, body @ $AB16)
; ============================================================
  $AB16  8A 05 60                   LOADL_imm2             $6005 (char_array)
  $AB19  2B                         STORE_quick   ; inline operand = 11
  $AB1A  40                         LOADL_qimm   ; inline operand = 0
  $AB1B  29                         STORE_quick   ; inline operand = 9
  $AB1C  8A FF 00                   LOADL_imm2             $00FF
  $AB1F  2A                         STORE_quick   ; inline operand = 10
 >$AB20  0C                         LOADL_quick   ; inline operand = 12
  $AB21  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $AB24  BC                         SUB
  $AB25  8B 12                      BYTE_LOADR_imm1        +18
  $AB27  B8                         UDIV
  $AB28  B3                         PUSHL
  $AB29  0B                         LOADL_quick   ; inline operand = 11
  $AB2A  73                         ADD_qimm   ; inline operand = 3
  $AB2B  D3                         BYTE_DEREF
  $AB2C  B4                         POPR
  $AB2D  C0                         CMPEQ
  $AB2E  D8 4C AB                   JUMPF_abs              $AB4C
  $AB31  0B                         LOADL_quick   ; inline operand = 11
  $AB32  8F 11                      BYTE_ADD_imm1          +17
  $AB34  D3                         BYTE_DEREF
  $AB35  8B 3F                      BYTE_LOADR_imm1        +63
  $AB37  DA                         AND
  $AB38  56                         LOADR_qimm   ; inline operand = 6
  $AB39  C0                         CMPEQ
  $AB3A  D7 49 AB                   JUMPT_abs              $AB49
  $AB3D  0B                         LOADL_quick   ; inline operand = 11
  $AB3E  8F 11                      BYTE_ADD_imm1          +17
  $AB40  D3                         BYTE_DEREF
  $AB41  8B 3F                      BYTE_LOADR_imm1        +63
  $AB43  DA                         AND
  $AB44  57                         LOADR_qimm   ; inline operand = 7
  $AB45  C0                         CMPEQ
  $AB46  D8 4C AB                   JUMPF_abs              $AB4C
 >$AB49  09                         LOADL_quick   ; inline operand = 9
  $AB4A  D0                         INC
  $AB4B  29                         STORE_quick   ; inline operand = 9
 >$AB4C  0B                         LOADL_quick   ; inline operand = 11
  $AB4D  8F 12                      BYTE_ADD_imm1          +18
  $AB4F  2B                         STORE_quick   ; inline operand = 11
  $AB50  0A                         LOADL_quick   ; inline operand = 10
  $AB51  D1                         DEC
  $AB52  2A                         STORE_quick   ; inline operand = 10
  $AB53  0A                         LOADL_quick   ; inline operand = 10
  $AB54  D7 20 AB                   JUMPT_abs              $AB20
  $AB57  09                         LOADL_quick   ; inline operand = 9
  $AB58  CF                         RETURN

; ============================================================
; sub $AB59   (frame_off=-4, body @ $AB5E)
; ============================================================
  $AB5E  0C                         LOADL_quick   ; inline operand = 12
  $AB5F  73                         ADD_qimm   ; inline operand = 3
  $AB60  D3                         BYTE_DEREF
  $AB61  8B 12                      BYTE_LOADR_imm1        +18
  $AB63  B5                         MULT
  $AB64  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $AB67  BB                         ADD
  $AB68  2B                         STORE_quick   ; inline operand = 11
  $AB69  3C                         PUSH_quick   ; inline operand = 12
  $AB6A  E9 9F D4 02                CALL_abs_imm1          $D49F (best_stat_index) {bytecode}, $02
  $AB6E  2A                         STORE_quick   ; inline operand = 10
  $AB6F  3C                         PUSH_quick   ; inline operand = 12
  $AB70  E9 34 D2 02                CALL_abs_imm1          $D234 (max_char_stat3) {bytecode}, $02
  $AB74  B3                         PUSHL
  $AB75  64                         PUSH_qimm   ; inline operand = 4
  $AB76  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $AB7A  B3                         PUSHL
  $AB7B  8D 12                      BYTE_PUSH_imm1         +18
  $AB7D  0B                         LOADL_quick   ; inline operand = 11
  $AB7E  7E                         ADD_qimm   ; inline operand = 14
  $AB7F  B0                         DEREF
  $AB80  90 5E 01                   ADD_imm2               $015E
  $AB83  B3                         PUSHL
  $AB84  E9 BF E3 02                CALL_abs_imm1          $E3BF {native}, $02
  $AB88  B3                         PUSHL
  $AB89  3A                         PUSH_quick   ; inline operand = 10
  $AB8A  3B                         PUSH_quick   ; inline operand = 11
  $AB8B  E9 5E D1 04                CALL_abs_imm1          $D15E (get_char_stat) {bytecode}, $04
  $AB8F  B3                         PUSHL
  $AB90  E9 3F E1 06                CALL_abs_imm1          $E13F (muldiv) {bytecode}, $06
  $AB94  72                         ADD_qimm   ; inline operand = 2
  $AB95  B4                         POPR
  $AB96  BC                         SUB
  $AB97  B4                         POPR
  $AB98  C9                         UCMPGE
  $AB99  CF                         RETURN

; ============================================================
; sub $AB9A   (frame_off=+0, body @ $AB9F)
; ============================================================
  $AB9F  0D                         LOADL_quick   ; inline operand = 13
  $ABA0  72                         ADD_qimm   ; inline operand = 2
  $ABA1  D3                         BYTE_DEREF
  $ABA2  B3                         PUSHL
  $ABA3  0C                         LOADL_quick   ; inline operand = 12
  $ABA4  72                         ADD_qimm   ; inline operand = 2
  $ABA5  D3                         BYTE_DEREF
  $ABA6  B4                         POPR
  $ABA7  C7                         UCMPLE
  $ABA8  D8 AD AB                   JUMPF_abs              $ABAD
  $ABAB  47                         LOADL_qimm   ; inline operand = 7
  $ABAC  CF                         RETURN
 >$ABAD  46                         LOADL_qimm   ; inline operand = 6
  $ABAE  CF                         RETURN

; ============================================================
; sub $ABAF   (frame_off=-1, body @ $ABB4)
; ============================================================
  $ABB4  3C                         PUSH_quick   ; inline operand = 12
  $ABB5  6D                         PUSH_qimm   ; inline operand = 13
  $ABB6  63                         PUSH_qimm   ; inline operand = 3
  $ABB7  8E E1 B3                   PUSH_imm2              $B3E1
  $ABBA  8E F0 00                   PUSH_imm2              $00F0
  $ABBD  62                         PUSH_qimm   ; inline operand = 2
  $ABBE  E9 18 C1 0C                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0C
  $ABC2  6F                         PUSH_qimm   ; inline operand = 15
  $ABC3  69                         PUSH_qimm   ; inline operand = 9
  $ABC4  E9 FB C6 04                CALL_abs_imm1          $C6FB (set_cursor_clamped) {bytecode}, $04
  $ABC8  3C                         PUSH_quick   ; inline operand = 12
  $ABC9  E9 B8 D1 02                CALL_abs_imm1          $D1B8 (load_char_record) {bytecode}, $02
  $ABCD  B3                         PUSHL
  $ABCE  E9 B5 C7 02                CALL_abs_imm1          $C7B5 (render_text_2x) {bytecode}, $02
  $ABD2  CF                         RETURN

; ============================================================
; sub $ABD3   (frame_off=-62, body @ $ABD8)
; ============================================================
  $ABD8  0C                         LOADL_quick   ; inline operand = 12
  $ABD9  8F 16                      BYTE_ADD_imm1          +22
  $ABDB  B0                         DEREF
  $ABDC  73                         ADD_qimm   ; inline operand = 3
  $ABDD  D3                         BYTE_DEREF
  $ABDE  8B 12                      BYTE_LOADR_imm1        +18
  $ABE0  B5                         MULT
  $ABE1  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $ABE4  BB                         ADD
  $ABE5  2A                         STORE_quick   ; inline operand = 10
  $ABE6  A5 F9 71                   BYTE_LOADL_abs         $71F9 (difficulty)
  $ABE9  B3                         PUSHL
  $ABEA  4A                         LOADL_qimm   ; inline operand = 10
  $ABEB  B4                         POPR
  $ABEC  BC                         SUB
  $ABED  B3                         PUSHL
  $ABEE  3A                         PUSH_quick   ; inline operand = 10
  $ABEF  E9 11 AB 02                CALL_abs_imm1          $AB11 (count_wanderers) {bytecode}, $02
  $ABF3  29                         STORE_quick   ; inline operand = 9
  $ABF4  B4                         POPR
  $ABF5  C9                         UCMPGE
  $ABF6  D8 05 AC                   JUMPF_abs              $AC05
  $ABF9  39                         PUSH_quick   ; inline operand = 9
  $ABFA  8E 26 BB                   PUSH_imm2              $BB26 (msg_you_cannot_have_more_than)
  $ABFD  E9 35 CF 04                CALL_abs_imm1          $CF35 (draw_titled_de64) {bytecode}, $04
  $AC01  8A FF 00                   LOADL_imm2             $00FF
  $AC04  CF                         RETURN
 >$AC05  3C                         PUSH_quick   ; inline operand = 12
  $AC06  E9 14 D0 02                CALL_abs_imm1          $D014 (list_count) {bytecode}, $02
  $AC0A  51                         LOADR_qimm   ; inline operand = 1
  $AC0B  C7                         UCMPLE
  $AC0C  D8 20 AC                   JUMPF_abs              $AC20
  $AC0F  8D 22                      BYTE_PUSH_imm1         +34
  $AC11  8E 45 A2                   PUSH_imm2              $A245
  $AC14  8E E2 00                   PUSH_imm2              $00E2
  $AC17  62                         PUSH_qimm   ; inline operand = 2
  $AC18  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $AC1C  8A FF 00                   LOADL_imm2             $00FF
  $AC1F  CF                         RETURN
 >$AC20  AC 15 CF                   CALL_abs               $CF15 (msgbox_de5c) {bytecode}
  $AC23  AA AA B9                   PUSH_abs               $B9AA
  $AC26  8E 55 BB                   PUSH_imm2              $BB55
  $AC29  E9 35 CF 04                CALL_abs_imm1          $CF35 (draw_titled_de64) {bytecode}, $04
  $AC2D  AC F5 CE                   CALL_abs               $CEF5 (msgbox_de54) {bytecode}
  $AC30  8D 20                      BYTE_PUSH_imm1         +32
  $AC32  DE D4 FF                   LEAL_far               $FFD4
  $AC35  B3                         PUSHL
  $AC36  8E E6 79                   PUSH_imm2              $79E6 (palette_buf)
  $AC39  E9 CD E2 06                CALL_abs_imm1          $E2CD (memmove) {bytecode}, $06
  $AC3D  61                         PUSH_qimm   ; inline operand = 1
  $AC3E  E9 5B 8B 02                CALL_abs_imm1          $8B5B {native}, $02
  $AC42  8E C0 83                   PUSH_imm2              $83C0
  $AC45  8E FC D2                   PUSH_imm2              $D2FC (deref_word)
  $AC48  3C                         PUSH_quick   ; inline operand = 12
  $AC49  8E 5A BB                   PUSH_imm2              $BB5A (msg_choose_who)
  $AC4C  E9 AA 8C 08                CALL_abs_imm1          $8CAA {native}, $08
  $AC50  2B                         STORE_quick   ; inline operand = 11
  $AC51  D8 60 AC                   JUMPF_abs              $AC60
  $AC54  0B                         LOADL_quick   ; inline operand = 11
  $AC55  8F 11                      BYTE_ADD_imm1          +17
  $AC57  D3                         BYTE_DEREF
  $AC58  8B 3F                      BYTE_LOADR_imm1        +63
  $AC5A  DA                         AND
  $AC5B  53                         LOADR_qimm   ; inline operand = 3
  $AC5C  C0                         CMPEQ
  $AC5D  D8 74 AC                   JUMPF_abs              $AC74
 >$AC60  60                         PUSH_qimm   ; inline operand = 0
  $AC61  E9 5B 8B 02                CALL_abs_imm1          $8B5B {native}, $02
  $AC65  8E 09 A5                   PUSH_imm2              $A509
  $AC68  8E E2 00                   PUSH_imm2              $00E2
  $AC6B  62                         PUSH_qimm   ; inline operand = 2
  $AC6C  E9 18 C1 06                CALL_abs_imm1          $C118 (call_in_bank) {native}, $06
  $AC70  8A FF 00                   LOADL_imm2             $00FF
  $AC73  CF                         RETURN
 >$AC74  61                         PUSH_qimm   ; inline operand = 1
  $AC75  DE F5 FF                   LEAL_far               $FFF5
  $AC78  B3                         PUSHL
  $AC79  0B                         LOADL_quick   ; inline operand = 11
  $AC7A  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $AC7D  BC                         SUB
  $AC7E  8B 12                      BYTE_LOADR_imm1        +18
  $AC80  B8                         UDIV
  $AC81  8B 18                      BYTE_LOADR_imm1        +24
  $AC83  B5                         MULT
  $AC84  8C 17 80                   LOADR_imm2             $8017
  $AC87  BB                         ADD
  $AC88  B3                         PUSHL
  $AC89  8E FB 00                   PUSH_imm2              $00FB
  $AC8C  61                         PUSH_qimm   ; inline operand = 1
  $AC8D  E9 DC F2 0A                CALL_abs_imm1          $F2DC (memcpy_banked) {native}, $0A
  $AC91  A0 F5 FF                   BYTE_LOADL_far         $FFF5
  $AC94  8C 80 00                   LOADR_imm2             $0080
  $AC97  DA                         AND
  $AC98  85 C2                      STORE_near             $C2
  $AC9A  0B                         LOADL_quick   ; inline operand = 11
  $AC9B  8F 11                      BYTE_ADD_imm1          +17
  $AC9D  D3                         BYTE_DEREF
  $AC9E  8B 3F                      BYTE_LOADR_imm1        +63
  $ACA0  DA                         AND
  $ACA1  56                         LOADR_qimm   ; inline operand = 6
  $ACA2  C0                         CMPEQ
  $ACA3  D7 B2 AC                   JUMPT_abs              $ACB2
  $ACA6  0B                         LOADL_quick   ; inline operand = 11
  $ACA7  8F 11                      BYTE_ADD_imm1          +17
  $ACA9  D3                         BYTE_DEREF
  $ACAA  8B 3F                      BYTE_LOADR_imm1        +63
  $ACAC  DA                         AND
  $ACAD  57                         LOADR_qimm   ; inline operand = 7
  $ACAE  C0                         CMPEQ
  $ACAF  D8 EA AC                   JUMPF_abs              $ACEA
 >$ACB2  60                         PUSH_qimm   ; inline operand = 0
  $ACB3  E9 5B 8B 02                CALL_abs_imm1          $8B5B {native}, $02
  $ACB7  81 C2                      LOADL_near             $C2
  $ACB9  D8 C6 AC                   JUMPF_abs              $ACC6
  $ACBC  8E 66 BB                   PUSH_imm2              $BB66 (msg_he_is_alreadyyour_sworn_brother)
  $ACBF  E9 8B CF 02                CALL_abs_imm1          $CF8B (draw_label_de6c) {bytecode}, $02
  $ACC3  D6 E6 AC                   JUMP_abs               $ACE6
 >$ACC6  0B                         LOADL_quick   ; inline operand = 11
  $ACC7  72                         ADD_qimm   ; inline operand = 2
  $ACC8  D3                         BYTE_DEREF
  $ACC9  B3                         PUSHL
  $ACCA  0C                         LOADL_quick   ; inline operand = 12
  $ACCB  8F 16                      BYTE_ADD_imm1          +22
  $ACCD  B0                         DEREF
  $ACCE  72                         ADD_qimm   ; inline operand = 2
  $ACCF  D3                         BYTE_DEREF
  $ACD0  B4                         POPR
  $ACD1  C6                         UCMPLT
  $ACD2  D8 DB AC                   JUMPF_abs              $ACDB
  $ACD5  8A AD BB                   LOADL_imm2             $BBAD (msg_elder)
  $ACD8  D6 DE AC                   JUMP_abs               $ACDE
 >$ACDB  8A B3 BB                   LOADL_imm2             $BBB3 (msg_younger)
 >$ACDE  B3                         PUSHL
  $ACDF  8E 8A BB                   PUSH_imm2              $BB8A (msg_she_is_already_your_sister)
  $ACE2  E9 35 CF 04                CALL_abs_imm1          $CF35 (draw_titled_de64) {bytecode}, $04
 >$ACE6  8A FF 00                   LOADL_imm2             $00FF
  $ACE9  CF                         RETURN
 >$ACEA  0B                         LOADL_quick   ; inline operand = 11
  $ACEB  7D                         ADD_qimm   ; inline operand = 13
  $ACEC  D3                         BYTE_DEREF
  $ACED  8B 5F                      BYTE_LOADR_imm1        +95
  $ACEF  C6                         UCMPLT
  $ACF0  D8 03 AD                   JUMPF_abs              $AD03
  $ACF3  60                         PUSH_qimm   ; inline operand = 0
  $ACF4  E9 5B 8B 02                CALL_abs_imm1          $8B5B {native}, $02
  $ACF8  8E BB BB                   PUSH_imm2              $BBBB (msg_loyalty_is_too_low)
  $ACFB  E9 8B CF 02                CALL_abs_imm1          $CF8B (draw_label_de6c) {bytecode}, $02
  $ACFF  8A FF 00                   LOADL_imm2             $00FF
  $AD02  CF                         RETURN
 >$AD03  61                         PUSH_qimm   ; inline operand = 1
  $AD04  61                         PUSH_qimm   ; inline operand = 1
  $AD05  6C                         PUSH_qimm   ; inline operand = 12
  $AD06  62                         PUSH_qimm   ; inline operand = 2
  $AD07  60                         PUSH_qimm   ; inline operand = 0
  $AD08  8E A5 A7                   PUSH_imm2              $A7A5
  $AD0B  8E F0 00                   PUSH_imm2              $00F0
  $AD0E  62                         PUSH_qimm   ; inline operand = 2
  $AD0F  E9 18 C1 10                CALL_abs_imm1          $C118 (call_in_bank) {native}, $10
  $AD13  8E F3 00                   PUSH_imm2              $00F3
  $AD16  8E 24 BA                   PUSH_imm2              $BA24 (msg_toodifferent_w)
  $AD19  8E D8 B7                   PUSH_imm2              $B7D8
  $AD1C  68                         PUSH_qimm   ; inline operand = 8
  $AD1D  8D 1C                      BYTE_PUSH_imm1         +28
  $AD1F  6C                         PUSH_qimm   ; inline operand = 12
  $AD20  62                         PUSH_qimm   ; inline operand = 2
  $AD21  68                         PUSH_qimm   ; inline operand = 8
  $AD22  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $AD26  3B                         PUSH_quick   ; inline operand = 11
  $AD27  E9 AF AB 02                CALL_abs_imm1          $ABAF (draw_officer_portrait) {bytecode}, $02
  $AD2B  AC F5 CE                   CALL_abs               $CEF5 (msgbox_de54) {bytecode}
  $AD2E  AC 89 CE                   CALL_abs               $CE89 (confirm_dialog_de3a) {bytecode}
  $AD31  D7 60 AD                   JUMPT_abs              $AD60
  $AD34  8E 42 A8                   PUSH_imm2              $A842
  $AD37  8E F0 00                   PUSH_imm2              $00F0
  $AD3A  62                         PUSH_qimm   ; inline operand = 2
  $AD3B  E9 18 C1 06                CALL_abs_imm1          $C118 (call_in_bank) {native}, $06
  $AD3F  8D 20                      BYTE_PUSH_imm1         +32
  $AD41  8E E6 79                   PUSH_imm2              $79E6 (palette_buf)
  $AD44  DE D4 FF                   LEAL_far               $FFD4
  $AD47  B3                         PUSHL
  $AD48  E9 CD E2 06                CALL_abs_imm1          $E2CD (memmove) {bytecode}, $06
  $AD4C  60                         PUSH_qimm   ; inline operand = 0
  $AD4D  E9 5B 8B 02                CALL_abs_imm1          $8B5B {native}, $02
  $AD51  8E 09 A5                   PUSH_imm2              $A509
  $AD54  8E E2 00                   PUSH_imm2              $00E2
  $AD57  62                         PUSH_qimm   ; inline operand = 2
  $AD58  E9 18 C1 06                CALL_abs_imm1          $C118 (call_in_bank) {native}, $06
  $AD5C  8A FF 00                   LOADL_imm2             $00FF
  $AD5F  CF                         RETURN
 >$AD60  AC F5 CE                   CALL_abs               $CEF5 (msgbox_de54) {bytecode}
  $AD63  8E F3 00                   PUSH_imm2              $00F3
  $AD66  8E 24 BA                   PUSH_imm2              $BA24 (msg_toodifferent_w)
  $AD69  8E B8 B8                   PUSH_imm2              $B8B8 (msg_invitation)
  $AD6C  66                         PUSH_qimm   ; inline operand = 6
  $AD6D  8D 15                      BYTE_PUSH_imm1         +21
  $AD6F  6D                         PUSH_qimm   ; inline operand = 13
  $AD70  68                         PUSH_qimm   ; inline operand = 8
  $AD71  68                         PUSH_qimm   ; inline operand = 8
  $AD72  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $AD76  6F                         PUSH_qimm   ; inline operand = 15
  $AD77  69                         PUSH_qimm   ; inline operand = 9
  $AD78  E9 FB C6 04                CALL_abs_imm1          $C6FB (set_cursor_clamped) {bytecode}, $04
  $AD7C  3B                         PUSH_quick   ; inline operand = 11
  $AD7D  E9 59 AB 02                CALL_abs_imm1          $AB59 (check_brotherhood_accept) {bytecode}, $02
  $AD81  D7 B5 AD                   JUMPT_abs              $ADB5
  $AD84  81 C2                      LOADL_near             $C2
  $AD86  D8 8F AD                   JUMPF_abs              $AD8F
  $AD89  8A 1A BA                   LOADL_imm2             $BA1A (msg_we_re_just_toodifferent_w)
  $AD8C  D6 92 AD                   JUMP_abs               $AD92
 >$AD8F  8A 36 BA                   LOADL_imm2             $BA36 (msg_i_just_can_tthink_of)
 >$AD92  B3                         PUSHL
  $AD93  8E D2 BB                   PUSH_imm2              $BBD2
  $AD96  E9 87 C6 04                CALL_abs_imm1          $C687 (draw_format) {bytecode}, $04
  $AD9A  3B                         PUSH_quick   ; inline operand = 11
  $AD9B  E9 B8 D1 02                CALL_abs_imm1          $D1B8 (load_char_record) {bytecode}, $02
  $AD9F  B3                         PUSHL
  $ADA0  8E DF BB                   PUSH_imm2              $BBDF (msg_s_isnot_interested)
  $ADA3  E9 35 CF 04                CALL_abs_imm1          $CF35 (draw_titled_de64) {bytecode}, $04
  $ADA7  8E 42 A8                   PUSH_imm2              $A842
  $ADAA  8E F0 00                   PUSH_imm2              $00F0
  $ADAD  62                         PUSH_qimm   ; inline operand = 2
  $ADAE  E9 18 C1 06                CALL_abs_imm1          $C118 (call_in_bank) {native}, $06
  $ADB2  D6 2E AE                   JUMP_abs               $AE2E
 >$ADB5  81 C2                      LOADL_near             $C2
  $ADB7  D8 C8 AD                   JUMPF_abs              $ADC8
  $ADBA  3B                         PUSH_quick   ; inline operand = 11
  $ADBB  E9 E4 D4 02                CALL_abs_imm1          $D4E4 (get_char_field16) {bytecode}, $02
  $ADBF  D2                         LSHIFT1
  $ADC0  8C 5F BA                   LOADR_imm2             $BA5F
  $ADC3  BB                         ADD
  $ADC4  B0                         DEREF
  $ADC5  D6 CB AD                   JUMP_abs               $ADCB
 >$ADC8  A4 69 BA                   LOADL_abs              $BA69
 >$ADCB  B3                         PUSHL
  $ADCC  8E F7 BB                   PUSH_imm2              $BBF7
  $ADCF  E9 87 C6 04                CALL_abs_imm1          $C687 (draw_format) {bytecode}, $04
  $ADD3  3A                         PUSH_quick   ; inline operand = 10
  $ADD4  3B                         PUSH_quick   ; inline operand = 11
  $ADD5  E9 9A AB 04                CALL_abs_imm1          $AB9A (brother_rank) {bytecode}, $04
  $ADD9  28                         STORE_quick   ; inline operand = 8
  $ADDA  3A                         PUSH_quick   ; inline operand = 10
  $ADDB  E9 B8 D1 02                CALL_abs_imm1          $D1B8 (load_char_record) {bytecode}, $02
  $ADDF  B3                         PUSHL
  $ADE0  DE C4 FF                   LEAL_far               $FFC4
  $ADE3  B3                         PUSHL
  $ADE4  E9 7F DD 04                CALL_abs_imm1          $DD7F {native}, $04
  $ADE8  81 C2                      LOADL_near             $C2
  $ADEA  D8 F3 AD                   JUMPF_abs              $ADF3
  $ADED  8A 1E BC                   LOADL_imm2             $BC1E (msg_sworn_eternal_brotherhood)
  $ADF0  D6 F6 AD                   JUMP_abs               $ADF6
 >$ADF3  8A 38 BC                   LOADL_imm2             $BC38 (msg_become_asbrother_and_sister)
 >$ADF6  B3                         PUSHL
  $ADF7  3B                         PUSH_quick   ; inline operand = 11
  $ADF8  E9 B8 D1 02                CALL_abs_imm1          $D1B8 (load_char_record) {bytecode}, $02
  $ADFC  B3                         PUSHL
  $ADFD  DE C4 FF                   LEAL_far               $FFC4
  $AE00  B3                         PUSHL
  $AE01  81 C2                      LOADL_near             $C2
  $AE03  D8 0C AE                   JUMPF_abs              $AE0C
  $AE06  8A 1B BC                   LOADL_imm2             $BC1B
  $AE09  D6 0F AE                   JUMP_abs               $AE0F
 >$AE0C  8A 1D BC                   LOADL_imm2             $BC1D
 >$AE0F  B3                         PUSHL
  $AE10  8E 04 BC                   PUSH_imm2              $BC04 (msg_s_and_have_w)
  $AE13  E9 35 CF 0A                CALL_abs_imm1          $CF35 (draw_titled_de64) {bytecode}, $0A
  $AE17  8E 42 A8                   PUSH_imm2              $A842
  $AE1A  8E F0 00                   PUSH_imm2              $00F0
  $AE1D  62                         PUSH_qimm   ; inline operand = 2
  $AE1E  E9 18 C1 06                CALL_abs_imm1          $C118 (call_in_bank) {native}, $06
  $AE22  38                         PUSH_quick   ; inline operand = 8
  $AE23  3B                         PUSH_quick   ; inline operand = 11
  $AE24  E9 18 D2 04                CALL_abs_imm1          $D218 (set_officer_type) {bytecode}, $04
  $AE28  0B                         LOADL_quick   ; inline operand = 11
  $AE29  7D                         ADD_qimm   ; inline operand = 13
  $AE2A  B3                         PUSHL
  $AE2B  89 64                      BYTE_LOADL_imm1        +100
  $AE2D  D4                         BYTE_POPSTORE
 >$AE2E  89 14                      BYTE_LOADL_imm1        +20
  $AE30  CF                         RETURN

; ============================================================
; sub $AE31   (frame_off=-12, body @ $AE36)
; ============================================================
  $AE36  DE F4 FF                   LEAL_far               $FFF4
  $AE39  B3                         PUSHL
  $AE3A  3C                         PUSH_quick   ; inline operand = 12
  $AE3B  8E 4F A0                   PUSH_imm2              $A04F
  $AE3E  8E F0 00                   PUSH_imm2              $00F0
  $AE41  62                         PUSH_qimm   ; inline operand = 2
  $AE42  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
  $AE46  DE F4 FF                   LEAL_far               $FFF4
  $AE49  2B                         STORE_quick   ; inline operand = 11
  $AE4A  40                         LOADL_qimm   ; inline operand = 0
  $AE4B  2A                         STORE_quick   ; inline operand = 10
  $AE4C  D6 69 AE                   JUMP_abs               $AE69
 >$AE4F  0B                         LOADL_quick   ; inline operand = 11
  $AE50  D3                         BYTE_DEREF
  $AE51  8B 18                      BYTE_LOADR_imm1        +24
  $AE53  B5                         MULT
  $AE54  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $AE57  BB                         ADD
  $AE58  2A                         STORE_quick   ; inline operand = 10
  $AE59  3A                         PUSH_quick   ; inline operand = 10
  $AE5A  E9 B0 D0 02                CALL_abs_imm1          $D0B0 (count_list_next2) {bytecode}, $02
  $AE5E  8B 23                      BYTE_LOADR_imm1        +35
  $AE60  C6                         UCMPLT
  $AE61  D8 66 AE                   JUMPF_abs              $AE66
  $AE64  0A                         LOADL_quick   ; inline operand = 10
  $AE65  CF                         RETURN
 >$AE66  0B                         LOADL_quick   ; inline operand = 11
  $AE67  D0                         INC
  $AE68  2B                         STORE_quick   ; inline operand = 11
 >$AE69  0B                         LOADL_quick   ; inline operand = 11
  $AE6A  D3                         BYTE_DEREF
  $AE6B  8C FF 00                   LOADR_imm2             $00FF
  $AE6E  C1                         CMPNE
  $AE6F  D7 4F AE                   JUMPT_abs              $AE4F
 >$AE72  8D 31                      BYTE_PUSH_imm1         +49
  $AE74  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $AE78  8B 18                      BYTE_LOADR_imm1        +24
  $AE7A  B5                         MULT
  $AE7B  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $AE7E  BB                         ADD
  $AE7F  2A                         STORE_quick   ; inline operand = 10
  $AE80  3A                         PUSH_quick   ; inline operand = 10
  $AE81  E9 B0 D0 02                CALL_abs_imm1          $D0B0 (count_list_next2) {bytecode}, $02
  $AE85  8B 23                      BYTE_LOADR_imm1        +35
  $AE87  C9                         UCMPGE
  $AE88  D7 72 AE                   JUMPT_abs              $AE72
  $AE8B  0A                         LOADL_quick   ; inline operand = 10
  $AE8C  CF                         RETURN

; ============================================================
; sub $AE8D   (frame_off=-40, body @ $AE92)
; ============================================================
  $AE92  0C                         LOADL_quick   ; inline operand = 12
  $AE93  8F 16                      BYTE_ADD_imm1          +22
  $AE95  B0                         DEREF
  $AE96  73                         ADD_qimm   ; inline operand = 3
  $AE97  D3                         BYTE_DEREF
  $AE98  8B 12                      BYTE_LOADR_imm1        +18
  $AE9A  B5                         MULT
  $AE9B  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $AE9E  BB                         ADD
  $AE9F  2A                         STORE_quick   ; inline operand = 10
  $AEA0  3C                         PUSH_quick   ; inline operand = 12
  $AEA1  E9 14 D0 02                CALL_abs_imm1          $D014 (list_count) {bytecode}, $02
  $AEA5  51                         LOADR_qimm   ; inline operand = 1
  $AEA6  C7                         UCMPLE
  $AEA7  D8 BB AE                   JUMPF_abs              $AEBB
  $AEAA  8D 23                      BYTE_PUSH_imm1         +35
  $AEAC  8E 45 A2                   PUSH_imm2              $A245
  $AEAF  8E E2 00                   PUSH_imm2              $00E2
  $AEB2  62                         PUSH_qimm   ; inline operand = 2
  $AEB3  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $AEB7  8A FF 00                   LOADL_imm2             $00FF
  $AEBA  CF                         RETURN
 >$AEBB  AC 15 CF                   CALL_abs               $CF15 (msgbox_de5c) {bytecode}
  $AEBE  AA AC B9                   PUSH_abs               $B9AC
  $AEC1  8E 73 BC                   PUSH_imm2              $BC73
  $AEC4  E9 35 CF 04                CALL_abs_imm1          $CF35 (draw_titled_de64) {bytecode}, $04
  $AEC8  8D 20                      BYTE_PUSH_imm1         +32
  $AECA  DE D8 FF                   LEAL_far               $FFD8
  $AECD  B3                         PUSHL
  $AECE  8E E6 79                   PUSH_imm2              $79E6 (palette_buf)
  $AED1  E9 CD E2 06                CALL_abs_imm1          $E2CD (memmove) {bytecode}, $06
  $AED5  61                         PUSH_qimm   ; inline operand = 1
  $AED6  E9 5B 8B 02                CALL_abs_imm1          $8B5B {native}, $02
 >$AEDA  AC F5 CE                   CALL_abs               $CEF5 (msgbox_de54) {bytecode}
  $AEDD  8E C0 83                   PUSH_imm2              $83C0
  $AEE0  8E FC D2                   PUSH_imm2              $D2FC (deref_word)
  $AEE3  3C                         PUSH_quick   ; inline operand = 12
  $AEE4  8E 78 BC                   PUSH_imm2              $BC78 (msg_exile_who)
  $AEE7  E9 AA 8C 08                CALL_abs_imm1          $8CAA {native}, $08
  $AEEB  2B                         STORE_quick   ; inline operand = 11
  $AEEC  D7 03 AF                   JUMPT_abs              $AF03
  $AEEF  60                         PUSH_qimm   ; inline operand = 0
  $AEF0  E9 5B 8B 02                CALL_abs_imm1          $8B5B {native}, $02
  $AEF4  8E 09 A5                   PUSH_imm2              $A509
  $AEF7  8E E2 00                   PUSH_imm2              $00E2
  $AEFA  62                         PUSH_qimm   ; inline operand = 2
  $AEFB  E9 18 C1 06                CALL_abs_imm1          $C118 (call_in_bank) {native}, $06
  $AEFF  8A FF 00                   LOADL_imm2             $00FF
  $AF02  CF                         RETURN
 >$AF03  0B                         LOADL_quick   ; inline operand = 11
  $AF04  8F 11                      BYTE_ADD_imm1          +17
  $AF06  D3                         BYTE_DEREF
  $AF07  8B 3F                      BYTE_LOADR_imm1        +63
  $AF09  DA                         AND
  $AF0A  53                         LOADR_qimm   ; inline operand = 3
  $AF0B  C0                         CMPEQ
  $AF0C  D7 DA AE                   JUMPT_abs              $AEDA
  $AF0F  AC F5 CE                   CALL_abs               $CEF5 (msgbox_de54) {bytecode}
  $AF12  61                         PUSH_qimm   ; inline operand = 1
  $AF13  61                         PUSH_qimm   ; inline operand = 1
  $AF14  6C                         PUSH_qimm   ; inline operand = 12
  $AF15  62                         PUSH_qimm   ; inline operand = 2
  $AF16  60                         PUSH_qimm   ; inline operand = 0
  $AF17  8E A5 A7                   PUSH_imm2              $A7A5
  $AF1A  8E F0 00                   PUSH_imm2              $00F0
  $AF1D  62                         PUSH_qimm   ; inline operand = 2
  $AF1E  E9 18 C1 10                CALL_abs_imm1          $C118 (call_in_bank) {native}, $10
  $AF22  8E F3 00                   PUSH_imm2              $00F3
  $AF25  8E 24 BA                   PUSH_imm2              $BA24 (msg_toodifferent_w)
  $AF28  8E D8 B7                   PUSH_imm2              $B7D8
  $AF2B  68                         PUSH_qimm   ; inline operand = 8
  $AF2C  8D 1C                      BYTE_PUSH_imm1         +28
  $AF2E  6C                         PUSH_qimm   ; inline operand = 12
  $AF2F  62                         PUSH_qimm   ; inline operand = 2
  $AF30  68                         PUSH_qimm   ; inline operand = 8
  $AF31  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $AF35  3B                         PUSH_quick   ; inline operand = 11
  $AF36  E9 AF AB 02                CALL_abs_imm1          $ABAF (draw_officer_portrait) {bytecode}, $02
  $AF3A  8E 83 BC                   PUSH_imm2              $BC83 (msg_do_you_really_wish_to)
  $AF3D  E9 8B CF 02                CALL_abs_imm1          $CF8B (draw_label_de6c) {bytecode}, $02
  $AF41  AC 71 CE                   CALL_abs               $CE71 (confirm_dialog) {bytecode}
  $AF44  D7 73 AF                   JUMPT_abs              $AF73
  $AF47  8E 42 A8                   PUSH_imm2              $A842
  $AF4A  8E F0 00                   PUSH_imm2              $00F0
  $AF4D  62                         PUSH_qimm   ; inline operand = 2
  $AF4E  E9 18 C1 06                CALL_abs_imm1          $C118 (call_in_bank) {native}, $06
  $AF52  8D 20                      BYTE_PUSH_imm1         +32
  $AF54  8E E6 79                   PUSH_imm2              $79E6 (palette_buf)
  $AF57  DE D8 FF                   LEAL_far               $FFD8
  $AF5A  B3                         PUSHL
  $AF5B  E9 CD E2 06                CALL_abs_imm1          $E2CD (memmove) {bytecode}, $06
  $AF5F  60                         PUSH_qimm   ; inline operand = 0
  $AF60  E9 5B 8B 02                CALL_abs_imm1          $8B5B {native}, $02
  $AF64  8E 09 A5                   PUSH_imm2              $A509
  $AF67  8E E2 00                   PUSH_imm2              $00E2
  $AF6A  62                         PUSH_qimm   ; inline operand = 2
  $AF6B  E9 18 C1 06                CALL_abs_imm1          $C118 (call_in_bank) {native}, $06
  $AF6F  8A FF 00                   LOADL_imm2             $00FF
  $AF72  CF                         RETURN
 >$AF73  AC F5 CE                   CALL_abs               $CEF5 (msgbox_de54) {bytecode}
  $AF76  3B                         PUSH_quick   ; inline operand = 11
  $AF77  E9 B8 D1 02                CALL_abs_imm1          $D1B8 (load_char_record) {bytecode}, $02
  $AF7B  B3                         PUSHL
  $AF7C  8E A9 BC                   PUSH_imm2              $BCA9 (msg_s_has_beensent_into_exile)
  $AF7F  E9 35 CF 04                CALL_abs_imm1          $CF35 (draw_titled_de64) {bytecode}, $04
  $AF83  0B                         LOADL_quick   ; inline operand = 11
  $AF84  8F 11                      BYTE_ADD_imm1          +17
  $AF86  D3                         BYTE_DEREF
  $AF87  8B 3F                      BYTE_LOADR_imm1        +63
  $AF89  DA                         AND
  $AF8A  56                         LOADR_qimm   ; inline operand = 6
  $AF8B  C0                         CMPEQ
  $AF8C  D7 9B AF                   JUMPT_abs              $AF9B
  $AF8F  0B                         LOADL_quick   ; inline operand = 11
  $AF90  8F 11                      BYTE_ADD_imm1          +17
  $AF92  D3                         BYTE_DEREF
  $AF93  8B 3F                      BYTE_LOADR_imm1        +63
  $AF95  DA                         AND
  $AF96  57                         LOADR_qimm   ; inline operand = 7
  $AF97  C0                         CMPEQ
  $AF98  D8 9F AF                   JUMPF_abs              $AF9F
 >$AF9B  6A                         PUSH_qimm   ; inline operand = 10
  $AF9C  D6 A9 AF                   JUMP_abs               $AFA9
 >$AF9F  8D 32                      BYTE_PUSH_imm1         +50
  $AFA1  E9 97 DC 02                CALL_abs_imm1          $DC97 (roll_percent) {bytecode}, $02
  $AFA5  D8 B0 AF                   JUMPF_abs              $AFB0
  $AFA8  61                         PUSH_qimm   ; inline operand = 1
 >$AFA9  0A                         LOADL_quick   ; inline operand = 10
  $AFAA  7E                         ADD_qimm   ; inline operand = 14
  $AFAB  B3                         PUSHL
  $AFAC  E9 75 E1 04                CALL_abs_imm1          $E175 (sub_word_saturating) {bytecode}, $04
 >$AFB0  3C                         PUSH_quick   ; inline operand = 12
  $AFB1  E9 31 AE 02                CALL_abs_imm1          $AE31 (find_exile_prefecture) {bytecode}, $02
  $AFB5  28                         STORE_quick   ; inline operand = 8
  $AFB6  0B                         LOADL_quick   ; inline operand = 11
  $AFB7  74                         ADD_qimm   ; inline operand = 4
  $AFB8  B3                         PUSHL
  $AFB9  08                         LOADL_quick   ; inline operand = 8
  $AFBA  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $AFBD  BC                         SUB
  $AFBE  8B 18                      BYTE_LOADR_imm1        +24
  $AFC0  B8                         UDIV
  $AFC1  D4                         BYTE_POPSTORE
  $AFC2  8D 37                      BYTE_PUSH_imm1         +55
  $AFC4  3B                         PUSH_quick   ; inline operand = 11
  $AFC5  E9 18 D2 04                CALL_abs_imm1          $D218 (set_officer_type) {bytecode}, $04
  $AFC9  3B                         PUSH_quick   ; inline operand = 11
  $AFCA  38                         PUSH_quick   ; inline operand = 8
  $AFCB  3C                         PUSH_quick   ; inline operand = 12
  $AFCC  E9 48 DA 06                CALL_abs_imm1          $DA48 (list_relink_u0_i2) {bytecode}, $06
  $AFD0  8E F3 00                   PUSH_imm2              $00F3
  $AFD3  8E 24 BA                   PUSH_imm2              $BA24 (msg_toodifferent_w)
  $AFD6  8E B8 B8                   PUSH_imm2              $B8B8 (msg_invitation)
  $AFD9  66                         PUSH_qimm   ; inline operand = 6
  $AFDA  8D 15                      BYTE_PUSH_imm1         +21
  $AFDC  6D                         PUSH_qimm   ; inline operand = 13
  $AFDD  68                         PUSH_qimm   ; inline operand = 8
  $AFDE  68                         PUSH_qimm   ; inline operand = 8
  $AFDF  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $AFE3  6F                         PUSH_qimm   ; inline operand = 15
  $AFE4  69                         PUSH_qimm   ; inline operand = 9
  $AFE5  E9 3A C4 04                CALL_abs_imm1          $C43A (set_cursor_xy) {bytecode}, $04
  $AFE9  8E 55 BC                   PUSH_imm2              $BC55 (msg_may_we_meetagain_someday_w)
  $AFEC  8E C6 BC                   PUSH_imm2              $BCC6
  $AFEF  E9 87 C6 04                CALL_abs_imm1          $C687 (draw_format) {bytecode}, $04
  $AFF3  8E 42 A8                   PUSH_imm2              $A842
  $AFF6  8E F0 00                   PUSH_imm2              $00F0
  $AFF9  62                         PUSH_qimm   ; inline operand = 2
  $AFFA  E9 18 C1 06                CALL_abs_imm1          $C118 (call_in_bank) {native}, $06
  $AFFE  89 15                      BYTE_LOADL_imm1        +21
  $B000  CF                         RETURN

; ============================================================
; sub $B001   (frame_off=-7, body @ $B006)
; ============================================================
  $B006  3C                         PUSH_quick   ; inline operand = 12
  $B007  E9 EA AA 02                CALL_abs_imm1          $AAEA (count_same_liege) {bytecode}, $02
  $B00B  51                         LOADR_qimm   ; inline operand = 1
  $B00C  C7                         UCMPLE
  $B00D  D8 3F B0                   JUMPF_abs              $B03F
  $B010  8D 24                      BYTE_PUSH_imm1         +36
  $B012  8E 45 A2                   PUSH_imm2              $A245
  $B015  8E E2 00                   PUSH_imm2              $00E2
  $B018  62                         PUSH_qimm   ; inline operand = 2
  $B019  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $B01D  8A FF 00                   LOADL_imm2             $00FF
  $B020  CF                         RETURN
 >$B021  3B                         PUSH_quick   ; inline operand = 11
  $B022  E9 14 D0 02                CALL_abs_imm1          $D014 (list_count) {bytecode}, $02
  $B026  51                         LOADR_qimm   ; inline operand = 1
  $B027  C7                         UCMPLE
  $B028  D8 76 B0                   JUMPF_abs              $B076
  $B02B  8D 25                      BYTE_PUSH_imm1         +37
  $B02D  8E 45 A2                   PUSH_imm2              $A245
  $B030  8E E2 00                   PUSH_imm2              $00E2
  $B033  62                         PUSH_qimm   ; inline operand = 2
  $B034  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $B038  8E D8 BC                   PUSH_imm2              $BCD8
 >$B03B  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
 >$B03F  AC 15 CF                   CALL_abs               $CF15 (msgbox_de5c) {bytecode}
  $B042  AA AE B9                   PUSH_abs               $B9AE
  $B045  8E D3 BC                   PUSH_imm2              $BCD3
  $B048  E9 35 CF 04                CALL_abs_imm1          $CF35 (draw_titled_de64) {bytecode}, $04
  $B04C  60                         PUSH_qimm   ; inline operand = 0
  $B04D  8E 53 D0                   PUSH_imm2              $D053 (officers_same_sub3)
  $B050  3C                         PUSH_quick   ; inline operand = 12
  $B051  66                         PUSH_qimm   ; inline operand = 6
  $B052  8E EE A8                   PUSH_imm2              $A8EE
  $B055  8E F0 00                   PUSH_imm2              $00F0
  $B058  62                         PUSH_qimm   ; inline operand = 2
  $B059  E9 18 C1 0E                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0E
  $B05D  2B                         STORE_quick   ; inline operand = 11
  $B05E  D8 67 B0                   JUMPF_abs              $B067
  $B061  0B                         LOADL_quick   ; inline operand = 11
  $B062  1C                         LOADR_quick   ; inline operand = 12
  $B063  C0                         CMPEQ
  $B064  D8 21 B0                   JUMPF_abs              $B021
 >$B067  8E 09 A5                   PUSH_imm2              $A509
  $B06A  8E E2 00                   PUSH_imm2              $00E2
  $B06D  62                         PUSH_qimm   ; inline operand = 2
  $B06E  E9 18 C1 06                CALL_abs_imm1          $C118 (call_in_bank) {native}, $06
  $B072  8A FF 00                   LOADL_imm2             $00FF
  $B075  CF                         RETURN
 >$B076  0B                         LOADL_quick   ; inline operand = 11
  $B077  8F 16                      BYTE_ADD_imm1          +22
  $B079  B0                         DEREF
  $B07A  8F 11                      BYTE_ADD_imm1          +17
  $B07C  D3                         BYTE_DEREF
  $B07D  8B 3F                      BYTE_LOADR_imm1        +63
  $B07F  DA                         AND
  $B080  A2 F9 FF                   BYTE_STORE_far         $FFF9
  $B083  AC F5 CE                   CALL_abs               $CEF5 (msgbox_de54) {bytecode}
  $B086  61                         PUSH_qimm   ; inline operand = 1
  $B087  E9 5B 8B 02                CALL_abs_imm1          $8B5B {native}, $02
  $B08B  8E C0 83                   PUSH_imm2              $83C0
  $B08E  8E FC D2                   PUSH_imm2              $D2FC (deref_word)
  $B091  3B                         PUSH_quick   ; inline operand = 11
  $B092  8E DB BC                   PUSH_imm2              $BCDB (msg_promote_who)
  $B095  E9 AA 8C 08                CALL_abs_imm1          $8CAA {native}, $08
  $B099  2A                         STORE_quick   ; inline operand = 10
  $B09A  D7 A5 B0                   JUMPT_abs              $B0A5
  $B09D  60                         PUSH_qimm   ; inline operand = 0
  $B09E  E9 5B 8B 02                CALL_abs_imm1          $8B5B {native}, $02
  $B0A2  D6 3F B0                   JUMP_abs               $B03F
 >$B0A5  A0 F9 FF                   BYTE_LOADL_far         $FFF9
  $B0A8  56                         LOADR_qimm   ; inline operand = 6
  $B0A9  C0                         CMPEQ
  $B0AA  D7 B5 B0                   JUMPT_abs              $B0B5
  $B0AD  A0 F9 FF                   BYTE_LOADL_far         $FFF9
  $B0B0  57                         LOADR_qimm   ; inline operand = 7
  $B0B1  C0                         CMPEQ
  $B0B2  D8 E5 B0                   JUMPF_abs              $B0E5
 >$B0B5  0A                         LOADL_quick   ; inline operand = 10
  $B0B6  8F 11                      BYTE_ADD_imm1          +17
  $B0B8  D3                         BYTE_DEREF
  $B0B9  8B 3F                      BYTE_LOADR_imm1        +63
  $B0BB  DA                         AND
  $B0BC  56                         LOADR_qimm   ; inline operand = 6
  $B0BD  C1                         CMPNE
  $B0BE  D8 E5 B0                   JUMPF_abs              $B0E5
  $B0C1  0A                         LOADL_quick   ; inline operand = 10
  $B0C2  8F 11                      BYTE_ADD_imm1          +17
  $B0C4  D3                         BYTE_DEREF
  $B0C5  8B 3F                      BYTE_LOADR_imm1        +63
  $B0C7  DA                         AND
  $B0C8  57                         LOADR_qimm   ; inline operand = 7
  $B0C9  C1                         CMPNE
  $B0CA  D8 E5 B0                   JUMPF_abs              $B0E5
  $B0CD  60                         PUSH_qimm   ; inline operand = 0
  $B0CE  E9 5B 8B 02                CALL_abs_imm1          $8B5B {native}, $02
  $B0D2  8D 26                      BYTE_PUSH_imm1         +38
  $B0D4  8E 45 A2                   PUSH_imm2              $A245
  $B0D7  8E E2 00                   PUSH_imm2              $00E2
  $B0DA  62                         PUSH_qimm   ; inline operand = 2
  $B0DB  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $B0DF  8E E8 BC                   PUSH_imm2              $BCE8
  $B0E2  D6 3B B0                   JUMP_abs               $B03B
 >$B0E5  0B                         LOADL_quick   ; inline operand = 11
  $B0E6  8F 16                      BYTE_ADD_imm1          +22
  $B0E8  B0                         DEREF
  $B0E9  29                         STORE_quick   ; inline operand = 9
  $B0EA  09                         LOADL_quick   ; inline operand = 9
  $B0EB  8F 11                      BYTE_ADD_imm1          +17
  $B0ED  D3                         BYTE_DEREF
  $B0EE  8B 3F                      BYTE_LOADR_imm1        +63
  $B0F0  DA                         AND
  $B0F1  54                         LOADR_qimm   ; inline operand = 4
  $B0F2  C0                         CMPEQ
  $B0F3  D8 FC B0                   JUMPF_abs              $B0FC
  $B0F6  65                         PUSH_qimm   ; inline operand = 5
  $B0F7  39                         PUSH_quick   ; inline operand = 9
  $B0F8  E9 18 D2 04                CALL_abs_imm1          $D218 (set_officer_type) {bytecode}, $04
 >$B0FC  0A                         LOADL_quick   ; inline operand = 10
  $B0FD  8F 11                      BYTE_ADD_imm1          +17
  $B0FF  D3                         BYTE_DEREF
  $B100  8B 3F                      BYTE_LOADR_imm1        +63
  $B102  DA                         AND
  $B103  55                         LOADR_qimm   ; inline operand = 5
  $B104  C0                         CMPEQ
  $B105  D8 0E B1                   JUMPF_abs              $B10E
  $B108  64                         PUSH_qimm   ; inline operand = 4
  $B109  3A                         PUSH_quick   ; inline operand = 10
  $B10A  E9 18 D2 04                CALL_abs_imm1          $D218 (set_officer_type) {bytecode}, $04
 >$B10E  0B                         LOADL_quick   ; inline operand = 11
  $B10F  8F 16                      BYTE_ADD_imm1          +22
  $B111  B3                         PUSHL
  $B112  0A                         LOADL_quick   ; inline operand = 10
  $B113  B1                         POPSTORE
  $B114  60                         PUSH_qimm   ; inline operand = 0
  $B115  E9 5B 8B 02                CALL_abs_imm1          $8B5B {native}, $02
  $B119  3A                         PUSH_quick   ; inline operand = 10
  $B11A  E9 B8 D1 02                CALL_abs_imm1          $D1B8 (load_char_record) {bytecode}, $02
  $B11E  B3                         PUSHL
  $B11F  8E EB BC                   PUSH_imm2              $BCEB (msg_s_becamechieftain_w)
  $B122  E9 35 CF 04                CALL_abs_imm1          $CF35 (draw_titled_de64) {bytecode}, $04
  $B126  D6 3F B0                   JUMP_abs               $B03F

; ============================================================
; sub $B129   (frame_off=-4, body @ $B12E)
; ============================================================
  $B12E  3C                         PUSH_quick   ; inline operand = 12
  $B12F  E9 EA AA 02                CALL_abs_imm1          $AAEA (count_same_liege) {bytecode}, $02
  $B133  51                         LOADR_qimm   ; inline operand = 1
  $B134  C7                         UCMPLE
  $B135  D8 71 B1                   JUMPF_abs              $B171
  $B138  8D 27                      BYTE_PUSH_imm1         +39
  $B13A  8E 45 A2                   PUSH_imm2              $A245
  $B13D  8E E2 00                   PUSH_imm2              $00E2
  $B140  62                         PUSH_qimm   ; inline operand = 2
  $B141  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $B145  8A FF 00                   LOADL_imm2             $00FF
  $B148  CF                         RETURN
 >$B149  0A                         LOADL_quick   ; inline operand = 10
  $B14A  8F 16                      BYTE_ADD_imm1          +22
  $B14C  B0                         DEREF
  $B14D  8F 11                      BYTE_ADD_imm1          +17
  $B14F  D3                         BYTE_DEREF
  $B150  8B 3F                      BYTE_LOADR_imm1        +63
  $B152  DA                         AND
  $B153  56                         LOADR_qimm   ; inline operand = 6
  $B154  C0                         CMPEQ
  $B155  D7 67 B1                   JUMPT_abs              $B167
  $B158  0A                         LOADL_quick   ; inline operand = 10
  $B159  8F 16                      BYTE_ADD_imm1          +22
  $B15B  B0                         DEREF
  $B15C  8F 11                      BYTE_ADD_imm1          +17
  $B15E  D3                         BYTE_DEREF
  $B15F  8B 3F                      BYTE_LOADR_imm1        +63
  $B161  DA                         AND
  $B162  57                         LOADR_qimm   ; inline operand = 7
  $B163  C0                         CMPEQ
  $B164  D8 AB B1                   JUMPF_abs              $B1AB
 >$B167  AC F5 CE                   CALL_abs               $CEF5 (msgbox_de54) {bytecode}
  $B16A  8E 09 BD                   PUSH_imm2              $BD09 (msg_you_cannot_issue_ordersto_a)
  $B16D  E9 8B CF 02                CALL_abs_imm1          $CF8B (draw_label_de6c) {bytecode}, $02
 >$B171  AC 15 CF                   CALL_abs               $CF15 (msgbox_de5c) {bytecode}
  $B174  AA B0 B9                   PUSH_abs               $B9B0
  $B177  8E 04 BD                   PUSH_imm2              $BD04
  $B17A  E9 35 CF 04                CALL_abs_imm1          $CF35 (draw_titled_de64) {bytecode}, $04
  $B17E  AC F5 CE                   CALL_abs               $CEF5 (msgbox_de54) {bytecode}
  $B181  60                         PUSH_qimm   ; inline operand = 0
  $B182  8E 53 D0                   PUSH_imm2              $D053 (officers_same_sub3)
  $B185  3C                         PUSH_quick   ; inline operand = 12
  $B186  67                         PUSH_qimm   ; inline operand = 7
  $B187  8E EE A8                   PUSH_imm2              $A8EE
  $B18A  8E F0 00                   PUSH_imm2              $00F0
  $B18D  62                         PUSH_qimm   ; inline operand = 2
  $B18E  E9 18 C1 0E                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0E
  $B192  2A                         STORE_quick   ; inline operand = 10
  $B193  D8 9C B1                   JUMPF_abs              $B19C
  $B196  0A                         LOADL_quick   ; inline operand = 10
  $B197  1C                         LOADR_quick   ; inline operand = 12
  $B198  C0                         CMPEQ
  $B199  D8 49 B1                   JUMPF_abs              $B149
 >$B19C  8E 09 A5                   PUSH_imm2              $A509
  $B19F  8E E2 00                   PUSH_imm2              $00E2
  $B1A2  62                         PUSH_qimm   ; inline operand = 2
  $B1A3  E9 18 C1 06                CALL_abs_imm1          $C118 (call_in_bank) {native}, $06
  $B1A7  8A FF 00                   LOADL_imm2             $00FF
  $B1AA  CF                         RETURN
 >$B1AB  AC 15 CF                   CALL_abs               $CF15 (msgbox_de5c) {bytecode}
  $B1AE  0A                         LOADL_quick   ; inline operand = 10
  $B1AF  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $B1B2  BC                         SUB
  $B1B3  8B 18                      BYTE_LOADR_imm1        +24
  $B1B5  B8                         UDIV
  $B1B6  8C 90 72                   LOADR_imm2             $7290 (prefecture_flag)
  $B1B9  BB                         ADD
  $B1BA  D3                         BYTE_DEREF
  $B1BB  D2                         LSHIFT1
  $B1BC  8C F6 B9                   LOADR_imm2             $B9F6
  $B1BF  BB                         ADD
  $B1C0  B0                         DEREF
  $B1C1  B3                         PUSHL
  $B1C2  AA B0 B9                   PUSH_abs               $B9B0
  $B1C5  8E 39 BD                   PUSH_imm2              $BD39 (msg_now_doing_c3c0)
  $B1C8  E9 35 CF 06                CALL_abs_imm1          $CF35 (draw_titled_de64) {bytecode}, $06
  $B1CC  8E 56 BD                   PUSH_imm2              $BD56 (msg_entrust_develop_expandissue_what_orders)
  $B1CF  E9 8B CF 02                CALL_abs_imm1          $CF8B (draw_label_de6c) {bytecode}, $02
  $B1D3  61                         PUSH_qimm   ; inline operand = 1
  $B1D4  60                         PUSH_qimm   ; inline operand = 0
  $B1D5  69                         PUSH_qimm   ; inline operand = 9
  $B1D6  8D 18                      BYTE_PUSH_imm1         +24
  $B1D8  62                         PUSH_qimm   ; inline operand = 2
  $B1D9  63                         PUSH_qimm   ; inline operand = 3
  $B1DA  8E 86 A4                   PUSH_imm2              $A486
  $B1DD  8E F0 00                   PUSH_imm2              $00F0
  $B1E0  62                         PUSH_qimm   ; inline operand = 2
  $B1E1  E9 18 C1 12                CALL_abs_imm1          $C118 (call_in_bank) {native}, $12
  $B1E5  2B                         STORE_quick   ; inline operand = 11
  $B1E6  8B FF                      BYTE_LOADR_imm1        -1
  $B1E8  C0                         CMPEQ
  $B1E9  D7 71 B1                   JUMPT_abs              $B171
  $B1EC  0A                         LOADL_quick   ; inline operand = 10
  $B1ED  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $B1F0  BC                         SUB
  $B1F1  8B 18                      BYTE_LOADR_imm1        +24
  $B1F3  B8                         UDIV
  $B1F4  8C 90 72                   LOADR_imm2             $7290 (prefecture_flag)
  $B1F7  BB                         ADD
  $B1F8  B3                         PUSHL
  $B1F9  0B                         LOADL_quick   ; inline operand = 11
  $B1FA  D1                         DEC
  $B1FB  D4                         BYTE_POPSTORE
  $B1FC  D6 71 B1                   JUMP_abs               $B171

; ============================================================
; sub $B1FF   (frame_off=-2, body @ $B204)
; ============================================================
  $B204  AC 15 CF                   CALL_abs               $CF15 (msgbox_de5c) {bytecode}
  $B207  0C                         LOADL_quick   ; inline operand = 12
  $B208  8F 16                      BYTE_ADD_imm1          +22
  $B20A  B0                         DEREF
  $B20B  8F 11                      BYTE_ADD_imm1          +17
  $B20D  D3                         BYTE_DEREF
  $B20E  8B 3F                      BYTE_LOADR_imm1        +63
  $B210  DA                         AND
  $B211  53                         LOADR_qimm   ; inline operand = 3
  $B212  C0                         CMPEQ
  $B213  D7 27 B2                   JUMPT_abs              $B227
  $B216  8D 19                      BYTE_PUSH_imm1         +25
  $B218  8E 45 A2                   PUSH_imm2              $A245
  $B21B  8E E2 00                   PUSH_imm2              $00E2
  $B21E  62                         PUSH_qimm   ; inline operand = 2
  $B21F  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $B223  8A FF 00                   LOADL_imm2             $00FF
  $B226  CF                         RETURN
 >$B227  8E DF B9                   PUSH_imm2              $B9DF (msg_choose_which)
  $B22A  E9 8B CF 02                CALL_abs_imm1          $CF8B (draw_label_de6c) {bytecode}, $02
  $B22E  61                         PUSH_qimm   ; inline operand = 1
  $B22F  61                         PUSH_qimm   ; inline operand = 1
  $B230  64                         PUSH_qimm   ; inline operand = 4
  $B231  69                         PUSH_qimm   ; inline operand = 9
  $B232  8E F2 A5                   PUSH_imm2              $A5F2
  $B235  8E F0 00                   PUSH_imm2              $00F0
  $B238  62                         PUSH_qimm   ; inline operand = 2
  $B239  E9 18 C1 0E                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0E
  $B23D  2B                         STORE_quick   ; inline operand = 11
  $B23E  8B FF                      BYTE_LOADR_imm1        -1
  $B240  C0                         CMPEQ
  $B241  D8 53 B2                   JUMPF_abs              $B253
  $B244  8E 09 A5                   PUSH_imm2              $A509
  $B247  8E E2 00                   PUSH_imm2              $00E2
  $B24A  62                         PUSH_qimm   ; inline operand = 2
  $B24B  E9 18 C1 06                CALL_abs_imm1          $C118 (call_in_bank) {native}, $06
  $B24F  8A FF 00                   LOADL_imm2             $00FF
  $B252  CF                         RETURN
 >$B253  3C                         PUSH_quick   ; inline operand = 12
  $B254  0B                         LOADL_quick   ; inline operand = 11
  $B255  D1                         DEC
  $B256  D2                         LSHIFT1
  $B257  8C 84 BD                   LOADR_imm2             $BD84 (dispatch_heroes)
  $B25A  BB                         ADD
  $B25B  B0                         DEREF
  $B25C  EA 02                      CALLPTR_imm1           $02
  $B25E  CF                         RETURN

; ============================================================
; sub $B25F   (frame_off=+0, body @ $B264)
; ============================================================
  $B264  0C                         LOADL_quick   ; inline operand = 12
  $B265  D1                         DEC
  $B266  2C                         STORE_quick   ; inline operand = 12
  $B267  4D                         LOADL_qimm   ; inline operand = 13
  $B268  CD                         SWAP
  $B269  0C                         LOADL_quick   ; inline operand = 12
  $B26A  BA                         UMOD
  $B26B  2C                         STORE_quick   ; inline operand = 12
  $B26C  0C                         LOADL_quick   ; inline operand = 12
  $B26D  75                         ADD_qimm   ; inline operand = 5
  $B26E  B3                         PUSHL
  $B26F  8D 18                      BYTE_PUSH_imm1         +24
  $B271  E9 3A C4 04                CALL_abs_imm1          $C43A (set_cursor_xy) {bytecode}, $04
  $B275  3D                         PUSH_quick   ; inline operand = 13
  $B276  0C                         LOADL_quick   ; inline operand = 12
  $B277  51                         LOADR_qimm   ; inline operand = 1
  $B278  DA                         AND
  $B279  D8 80 B2                   JUMPF_abs              $B280
  $B27C  42                         LOADL_qimm   ; inline operand = 2
  $B27D  D6 81 B2                   JUMP_abs               $B281
 >$B280  40                         LOADL_qimm   ; inline operand = 0
 >$B281  B3                         PUSHL
  $B282  8E CF BD                   PUSH_imm2              $BDCF
  $B285  E9 87 C6 06                CALL_abs_imm1          $C687 (draw_format) {bytecode}, $06
  $B289  CF                         RETURN

; ============================================================
; sub $B28A   (frame_off=-4, body @ $B28F)
; ============================================================
  $B28F  AC B9 CF                   CALL_abs               $CFB9 (clear_status_line) {bytecode}
  $B292  8E DC BD                   PUSH_imm2              $BDDC
  $B295  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
  $B299  40                         LOADL_qimm   ; inline operand = 0
  $B29A  2B                         STORE_quick   ; inline operand = 11
  $B29B  45                         LOADL_qimm   ; inline operand = 5
  $B29C  2A                         STORE_quick   ; inline operand = 10
  $B29D  D6 E2 B2                   JUMP_abs               $B2E2
 >$B2A0  0B                         LOADL_quick   ; inline operand = 11
  $B2A1  51                         LOADR_qimm   ; inline operand = 1
  $B2A2  DA                         AND
  $B2A3  D8 AA B2                   JUMPF_abs              $B2AA
  $B2A6  42                         LOADL_qimm   ; inline operand = 2
  $B2A7  D6 AB B2                   JUMP_abs               $B2AB
 >$B2AA  40                         LOADL_qimm   ; inline operand = 0
 >$B2AB  B3                         PUSHL
  $B2AC  E9 A7 C6 02                CALL_abs_imm1          $C6A7 (draw_fmt_de18) {bytecode}, $02
  $B2B0  3A                         PUSH_quick   ; inline operand = 10
  $B2B1  65                         PUSH_qimm   ; inline operand = 5
  $B2B2  E9 3A C4 04                CALL_abs_imm1          $C43A (set_cursor_xy) {bytecode}, $04
  $B2B6  0C                         LOADL_quick   ; inline operand = 12
  $B2B7  B0                         DEREF
  $B2B8  8F 10                      BYTE_ADD_imm1          +16
  $B2BA  D3                         BYTE_DEREF
  $B2BB  B3                         PUSHL
  $B2BC  0C                         LOADL_quick   ; inline operand = 12
  $B2BD  B0                         DEREF
  $B2BE  B3                         PUSHL
  $B2BF  E9 B8 D1 02                CALL_abs_imm1          $D1B8 (load_char_record) {bytecode}, $02
  $B2C3  B3                         PUSHL
  $B2C4  8E E8 BD                   PUSH_imm2              $BDE8
  $B2C7  E9 87 C6 06                CALL_abs_imm1          $C687 (draw_format) {bytecode}, $06
  $B2CB  0E                         LOADL_quick   ; inline operand = 14
  $B2CC  D1                         DEC
  $B2CD  2E                         STORE_quick   ; inline operand = 14
  $B2CE  0D                         LOADL_quick   ; inline operand = 13
  $B2CF  D0                         INC
  $B2D0  2D                         STORE_quick   ; inline operand = 13
  $B2D1  0E                         LOADL_quick   ; inline operand = 14
  $B2D2  50                         LOADR_qimm   ; inline operand = 0
  $B2D3  C7                         UCMPLE
  $B2D4  D7 E8 B2                   JUMPT_abs              $B2E8
  $B2D7  0C                         LOADL_quick   ; inline operand = 12
  $B2D8  72                         ADD_qimm   ; inline operand = 2
  $B2D9  2C                         STORE_quick   ; inline operand = 12
  $B2DA  0B                         LOADL_quick   ; inline operand = 11
  $B2DB  D0                         INC
  $B2DC  2B                         STORE_quick   ; inline operand = 11
  $B2DD  D1                         DEC
  $B2DE  0A                         LOADL_quick   ; inline operand = 10
  $B2DF  D0                         INC
  $B2E0  2A                         STORE_quick   ; inline operand = 10
  $B2E1  D1                         DEC
 >$B2E2  0B                         LOADL_quick   ; inline operand = 11
  $B2E3  5D                         LOADR_qimm   ; inline operand = 13
  $B2E4  C6                         UCMPLT
  $B2E5  D7 A0 B2                   JUMPT_abs              $B2A0
 >$B2E8  A4 F2 7B                   LOADL_abs              $7BF2 (siege_adjacency)
  $B2EB  D0                         INC
  $B2EC  B3                         PUSHL
  $B2ED  A4 F0 7B                   LOADL_abs              $7BF0 (siege_attacker)
  $B2F0  D0                         INC
  $B2F1  B3                         PUSHL
  $B2F2  8E F7 BD                   PUSH_imm2              $BDF7
  $B2F5  E9 87 C6 06                CALL_abs_imm1          $C687 (draw_format) {bytecode}, $06
  $B2F9  CF                         RETURN

; ============================================================
; sub $B2FA   (frame_off=-4, body @ $B2FF)
; ============================================================
  $B2FF  60                         PUSH_qimm   ; inline operand = 0
  $B300  60                         PUSH_qimm   ; inline operand = 0
  $B301  61                         PUSH_qimm   ; inline operand = 1
  $B302  8D 1C                      BYTE_PUSH_imm1         +28
  $B304  8D 16                      BYTE_PUSH_imm1         +22
  $B306  62                         PUSH_qimm   ; inline operand = 2
  $B307  67                         PUSH_qimm   ; inline operand = 7
  $B308  E9 3F EE 0E                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0E
 >$B30C  AC F5 CE                   CALL_abs               $CEF5 (msgbox_de54) {bytecode}
  $B30F  3C                         PUSH_quick   ; inline operand = 12
  $B310  E9 8B CF 02                CALL_abs_imm1          $CF8B (draw_label_de6c) {bytecode}, $02
  $B314  A4 F2 7B                   LOADL_abs              $7BF2 (siege_adjacency)
  $B317  A6 F0 7B                   LOADR_abs              $7BF0 (siege_attacker)
  $B31A  C8                         UCMPGT
  $B31B  D8 22 B3                   JUMPF_abs              $B322
  $B31E  4D                         LOADL_qimm   ; inline operand = 13
  $B31F  D6 2B B3                   JUMP_abs               $B32B
 >$B322  A4 F2 7B                   LOADL_abs              $7BF2 (siege_adjacency)
  $B325  5D                         LOADR_qimm   ; inline operand = 13
  $B326  B5                         MULT
  $B327  B3                         PUSHL
  $B328  0E                         LOADL_quick   ; inline operand = 14
  $B329  B4                         POPR
  $B32A  BC                         SUB
 >$B32B  2A                         STORE_quick   ; inline operand = 10
  $B32C  6D                         PUSH_qimm   ; inline operand = 13
  $B32D  61                         PUSH_qimm   ; inline operand = 1
  $B32E  60                         PUSH_qimm   ; inline operand = 0
  $B32F  65                         PUSH_qimm   ; inline operand = 5
  $B330  63                         PUSH_qimm   ; inline operand = 3
  $B331  3A                         PUSH_quick   ; inline operand = 10
  $B332  8E 86 A4                   PUSH_imm2              $A486
  $B335  8E F0 00                   PUSH_imm2              $00F0
  $B338  62                         PUSH_qimm   ; inline operand = 2
  $B339  E9 18 C1 12                CALL_abs_imm1          $C118 (call_in_bank) {native}, $12
  $B33D  2B                         STORE_quick   ; inline operand = 11
  $B33E  0B                         LOADL_quick   ; inline operand = 11
  $B33F  8B FF                      BYTE_LOADR_imm1        -1
  $B341  C1                         CMPNE
  $B342  D8 4E B3                   JUMPF_abs              $B34E
  $B345  A4 F0 7B                   LOADL_abs              $7BF0 (siege_attacker)
  $B348  5D                         LOADR_qimm   ; inline operand = 13
  $B349  B5                         MULT
  $B34A  CD                         SWAP
  $B34B  0B                         LOADL_quick   ; inline operand = 11
  $B34C  BB                         ADD
  $B34D  2B                         STORE_quick   ; inline operand = 11
 >$B34E  0B                         LOADL_quick   ; inline operand = 11
  $B34F  8B FF                      BYTE_LOADR_imm1        -1
  $B351  C0                         CMPEQ
  $B352  D8 D4 B3                   JUMPF_abs              $B3D4
  $B355  A4 F2 7B                   LOADL_abs              $7BF2 (siege_adjacency)
  $B358  D8 D2 B3                   JUMPF_abs              $B3D2
  $B35B  8E 07 BE                   PUSH_imm2              $BE07 (msg_change)
  $B35E  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
 >$B362  AC 90 C1                   CALL_abs               $C190 (input_pending) {bytecode}
  $B365  D7 62 B3                   JUMPT_abs              $B362
  $B368  40                         LOADL_qimm   ; inline operand = 0
  $B369  A8 BC 79                   STORE_abs              $79BC (menu_init_flag)
  $B36C  61                         PUSH_qimm   ; inline operand = 1
  $B36D  60                         PUSH_qimm   ; inline operand = 0
  $B36E  60                         PUSH_qimm   ; inline operand = 0
  $B36F  8D 13                      BYTE_PUSH_imm1         +19
  $B371  62                         PUSH_qimm   ; inline operand = 2
  $B372  61                         PUSH_qimm   ; inline operand = 1
  $B373  8E 86 A4                   PUSH_imm2              $A486
  $B376  8E F0 00                   PUSH_imm2              $00F0
  $B379  62                         PUSH_qimm   ; inline operand = 2
  $B37A  E9 18 C1 12                CALL_abs_imm1          $C118 (call_in_bank) {native}, $12
  $B37E  2B                         STORE_quick   ; inline operand = 11
  $B37F  60                         PUSH_qimm   ; inline operand = 0
  $B380  60                         PUSH_qimm   ; inline operand = 0
  $B381  61                         PUSH_qimm   ; inline operand = 1
  $B382  66                         PUSH_qimm   ; inline operand = 6
  $B383  8D 13                      BYTE_PUSH_imm1         +19
  $B385  63                         PUSH_qimm   ; inline operand = 3
  $B386  67                         PUSH_qimm   ; inline operand = 7
  $B387  E9 3F EE 0E                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0E
  $B38B  0B                         LOADL_quick   ; inline operand = 11
  $B38C  8B FF                      BYTE_LOADR_imm1        -1
  $B38E  C0                         CMPEQ
  $B38F  D8 94 B3                   JUMPF_abs              $B394
  $B392  40                         LOADL_qimm   ; inline operand = 0
  $B393  CF                         RETURN
 >$B394  A4 F0 7B                   LOADL_abs              $7BF0 (siege_attacker)
  $B397  D0                         INC
  $B398  A8 F0 7B                   STORE_abs              $7BF0 (siege_attacker)
  $B39B  A4 F0 7B                   LOADL_abs              $7BF0 (siege_attacker)
  $B39E  A6 F2 7B                   LOADR_abs              $7BF2 (siege_adjacency)
  $B3A1  C8                         UCMPGT
  $B3A2  D8 A9 B3                   JUMPF_abs              $B3A9
  $B3A5  40                         LOADL_qimm   ; inline operand = 0
  $B3A6  A8 F0 7B                   STORE_abs              $7BF0 (siege_attacker)
 >$B3A9  A4 F2 7B                   LOADL_abs              $7BF2 (siege_adjacency)
  $B3AC  A6 F0 7B                   LOADR_abs              $7BF0 (siege_attacker)
  $B3AF  C8                         UCMPGT
  $B3B0  D8 B7 B3                   JUMPF_abs              $B3B7
  $B3B3  4D                         LOADL_qimm   ; inline operand = 13
  $B3B4  D6 C0 B3                   JUMP_abs               $B3C0
 >$B3B7  A4 F2 7B                   LOADL_abs              $7BF2 (siege_adjacency)
  $B3BA  5D                         LOADR_qimm   ; inline operand = 13
  $B3BB  B5                         MULT
  $B3BC  B3                         PUSHL
  $B3BD  0E                         LOADL_quick   ; inline operand = 14
  $B3BE  B4                         POPR
  $B3BF  BC                         SUB
 >$B3C0  B3                         PUSHL
  $B3C1  61                         PUSH_qimm   ; inline operand = 1
  $B3C2  A4 F0 7B                   LOADL_abs              $7BF0 (siege_attacker)
  $B3C5  8B 1A                      BYTE_LOADR_imm1        +26
  $B3C7  B5                         MULT
  $B3C8  1D                         LOADR_quick   ; inline operand = 13
  $B3C9  BB                         ADD
  $B3CA  B3                         PUSHL
  $B3CB  E9 8A B2 06                CALL_abs_imm1          $B28A (draw_men_list) {bytecode}, $06
  $B3CF  D6 0C B3                   JUMP_abs               $B30C
 >$B3D2  40                         LOADL_qimm   ; inline operand = 0
  $B3D3  CF                         RETURN
 >$B3D4  0B                         LOADL_quick   ; inline operand = 11
  $B3D5  A8 F4 7B                   STORE_abs              $7BF4 (siege_reinforce)
  $B3D8  0B                         LOADL_quick   ; inline operand = 11
  $B3D9  D1                         DEC
  $B3DA  D2                         LSHIFT1
  $B3DB  1D                         LOADR_quick   ; inline operand = 13
  $B3DC  BB                         ADD
  $B3DD  B0                         DEREF
  $B3DE  CF                         RETURN

; ============================================================
; sub $B3DF   (frame_off=-10, body @ $B3E4)
; ============================================================
  $B3E4  8E FC D2                   PUSH_imm2              $D2FC (deref_word)
  $B3E7  8E 47 79                   PUSH_imm2              $7947 (officer_list_buf)
  $B3EA  3C                         PUSH_quick   ; inline operand = 12
  $B3EB  E9 5B D4 06                CALL_abs_imm1          $D45B (build_officer_list) {bytecode}, $06
  $B3EF  27                         STORE_quick   ; inline operand = 7
  $B3F0  AC B9 CF                   CALL_abs               $CFB9 (clear_status_line) {bytecode}
  $B3F3  40                         LOADL_qimm   ; inline operand = 0
  $B3F4  28                         STORE_quick   ; inline operand = 8
  $B3F5  40                         LOADL_qimm   ; inline operand = 0
  $B3F6  A8 F4 7B                   STORE_abs              $7BF4 (siege_reinforce)
  $B3F9  A8 F0 7B                   STORE_abs              $7BF0 (siege_attacker)
  $B3FC  07                         LOADL_quick   ; inline operand = 7
  $B3FD  D1                         DEC
  $B3FE  5D                         LOADR_qimm   ; inline operand = 13
  $B3FF  B8                         UDIV
  $B400  A8 F2 7B                   STORE_abs              $7BF2 (siege_adjacency)
  $B403  07                         LOADL_quick   ; inline operand = 7
  $B404  5D                         LOADR_qimm   ; inline operand = 13
  $B405  C8                         UCMPGT
  $B406  D8 0D B4                   JUMPF_abs              $B40D
  $B409  4D                         LOADL_qimm   ; inline operand = 13
  $B40A  D6 0E B4                   JUMP_abs               $B40E
 >$B40D  07                         LOADL_quick   ; inline operand = 7
 >$B40E  B3                         PUSHL
  $B40F  61                         PUSH_qimm   ; inline operand = 1
  $B410  8E 47 79                   PUSH_imm2              $7947 (officer_list_buf)
  $B413  E9 8A B2 06                CALL_abs_imm1          $B28A (draw_men_list) {bytecode}, $06
 >$B417  3D                         PUSH_quick   ; inline operand = 13
  $B418  8E 12 BE                   PUSH_imm2              $BE12 (msg_tremaining)
  $B41B  E9 55 CF 04                CALL_abs_imm1          $CF55 (draw_titled_de68) {bytecode}, $04
  $B41F  AC F5 CE                   CALL_abs               $CEF5 (msgbox_de54) {bytecode}
  $B422  37                         PUSH_quick   ; inline operand = 7
  $B423  8E 47 79                   PUSH_imm2              $7947 (officer_list_buf)
  $B426  8E 26 BE                   PUSH_imm2              $BE26 (msg_change_who)
  $B429  E9 FA B2 06                CALL_abs_imm1          $B2FA (select_men_target) {bytecode}, $06
  $B42D  2B                         STORE_quick   ; inline operand = 11
  $B42E  D7 4F B4                   JUMPT_abs              $B44F
  $B431  0D                         LOADL_quick   ; inline operand = 13
  $B432  D7 17 B4                   JUMPT_abs              $B417
  $B435  40                         LOADL_qimm   ; inline operand = 0
  $B436  A8 BC 79                   STORE_abs              $79BC (menu_init_flag)
  $B439  AC F5 CE                   CALL_abs               $CEF5 (msgbox_de54) {bytecode}
  $B43C  AC 89 CE                   CALL_abs               $CE89 (confirm_dialog_de3a) {bytecode}
  $B43F  D8 17 B4                   JUMPF_abs              $B417
  $B442  08                         LOADL_quick   ; inline operand = 8
  $B443  D8 4B B4                   JUMPF_abs              $B44B
  $B446  89 19                      BYTE_LOADL_imm1        +25
  $B448  D6 4E B4                   JUMP_abs               $B44E
 >$B44B  8A FF 00                   LOADL_imm2             $00FF
 >$B44E  CF                         RETURN
 >$B44F  41                         LOADL_qimm   ; inline operand = 1
  $B450  A8 BC 79                   STORE_abs              $79BC (menu_init_flag)
  $B453  0B                         LOADL_quick   ; inline operand = 11
  $B454  8F 10                      BYTE_ADD_imm1          +16
  $B456  D3                         BYTE_DEREF
  $B457  1D                         LOADR_quick   ; inline operand = 13
  $B458  BB                         ADD
  $B459  8B 64                      BYTE_LOADR_imm1        +100
  $B45B  C8                         UCMPGT
  $B45C  D8 64 B4                   JUMPF_abs              $B464
  $B45F  89 64                      BYTE_LOADL_imm1        +100
  $B461  D6 6A B4                   JUMP_abs               $B46A
 >$B464  0B                         LOADL_quick   ; inline operand = 11
  $B465  8F 10                      BYTE_ADD_imm1          +16
  $B467  D3                         BYTE_DEREF
  $B468  1D                         LOADR_quick   ; inline operand = 13
  $B469  BB                         ADD
 >$B46A  29                         STORE_quick   ; inline operand = 9
  $B46B  AC F5 CE                   CALL_abs               $CEF5 (msgbox_de54) {bytecode}
  $B46E  39                         PUSH_quick   ; inline operand = 9
  $B46F  60                         PUSH_qimm   ; inline operand = 0
  $B470  8E 32 BE                   PUSH_imm2              $BE32 (msg_assign_how_manymen)
  $B473  E9 F4 CD 06                CALL_abs_imm1          $CDF4 (prompt_number) {bytecode}, $06
  $B477  2A                         STORE_quick   ; inline operand = 10
  $B478  8B FF                      BYTE_LOADR_imm1        -1
  $B47A  C0                         CMPEQ
  $B47B  D7 17 B4                   JUMPT_abs              $B417
  $B47E  0B                         LOADL_quick   ; inline operand = 11
  $B47F  8F 10                      BYTE_ADD_imm1          +16
  $B481  D3                         BYTE_DEREF
  $B482  1A                         LOADR_quick   ; inline operand = 10
  $B483  C8                         UCMPGT
  $B484  D8 93 B4                   JUMPF_abs              $B493
  $B487  0B                         LOADL_quick   ; inline operand = 11
  $B488  8F 10                      BYTE_ADD_imm1          +16
  $B48A  D3                         BYTE_DEREF
  $B48B  1A                         LOADR_quick   ; inline operand = 10
  $B48C  BC                         SUB
  $B48D  CD                         SWAP
  $B48E  0D                         LOADL_quick   ; inline operand = 13
  $B48F  BB                         ADD
  $B490  D6 9E B4                   JUMP_abs               $B49E
 >$B493  0B                         LOADL_quick   ; inline operand = 11
  $B494  8F 10                      BYTE_ADD_imm1          +16
  $B496  D3                         BYTE_DEREF
  $B497  B3                         PUSHL
  $B498  0A                         LOADL_quick   ; inline operand = 10
  $B499  B4                         POPR
  $B49A  BC                         SUB
  $B49B  CD                         SWAP
  $B49C  0D                         LOADL_quick   ; inline operand = 13
  $B49D  BC                         SUB
 >$B49E  2D                         STORE_quick   ; inline operand = 13
  $B49F  0B                         LOADL_quick   ; inline operand = 11
  $B4A0  8F 10                      BYTE_ADD_imm1          +16
  $B4A2  B3                         PUSHL
  $B4A3  0A                         LOADL_quick   ; inline operand = 10
  $B4A4  D4                         BYTE_POPSTORE
  $B4A5  3A                         PUSH_quick   ; inline operand = 10
  $B4A6  AA F4 7B                   PUSH_abs               $7BF4 (siege_reinforce)
  $B4A9  E9 5F B2 04                CALL_abs_imm1          $B25F (draw_give_men_row) {bytecode}, $04
  $B4AD  41                         LOADL_qimm   ; inline operand = 1
  $B4AE  28                         STORE_quick   ; inline operand = 8
  $B4AF  D6 17 B4                   JUMP_abs               $B417

; ============================================================
; sub $B4B2   (frame_off=-6, body @ $B4B7)
; ============================================================
  $B4B7  8A 47 79                   LOADL_imm2             $7947 (officer_list_buf)
  $B4BA  2B                         STORE_quick   ; inline operand = 11
  $B4BB  8E FC D2                   PUSH_imm2              $D2FC (deref_word)
  $B4BE  3B                         PUSH_quick   ; inline operand = 11
  $B4BF  3C                         PUSH_quick   ; inline operand = 12
  $B4C0  E9 5B D4 06                CALL_abs_imm1          $D45B (build_officer_list) {bytecode}, $06
  $B4C4  29                         STORE_quick   ; inline operand = 9
  $B4C5  40                         LOADL_qimm   ; inline operand = 0
  $B4C6  D6 D6 B4                   JUMP_abs               $B4D6
 >$B4C9  0B                         LOADL_quick   ; inline operand = 11
  $B4CA  B0                         DEREF
  $B4CB  8F 10                      BYTE_ADD_imm1          +16
  $B4CD  B3                         PUSHL
  $B4CE  89 64                      BYTE_LOADL_imm1        +100
  $B4D0  D4                         BYTE_POPSTORE
  $B4D1  0B                         LOADL_quick   ; inline operand = 11
  $B4D2  72                         ADD_qimm   ; inline operand = 2
  $B4D3  2B                         STORE_quick   ; inline operand = 11
  $B4D4  0A                         LOADL_quick   ; inline operand = 10
  $B4D5  D0                         INC
 >$B4D6  2A                         STORE_quick   ; inline operand = 10
  $B4D7  0A                         LOADL_quick   ; inline operand = 10
  $B4D8  19                         LOADR_quick   ; inline operand = 9
  $B4D9  C6                         UCMPLT
  $B4DA  D7 C9 B4                   JUMPT_abs              $B4C9
  $B4DD  CF                         RETURN

; ============================================================
; sub $B4DE   (frame_off=-16, body @ $B4E3)
; ============================================================
  $B4E3  8D 46                      BYTE_PUSH_imm1         +70
  $B4E5  3C                         PUSH_quick   ; inline operand = 12
  $B4E6  8E 0A A2                   PUSH_imm2              $A20A
  $B4E9  8E E2 00                   PUSH_imm2              $00E2
  $B4EC  62                         PUSH_qimm   ; inline operand = 2
  $B4ED  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
  $B4F1  2B                         STORE_quick   ; inline operand = 11
  $B4F2  0B                         LOADL_quick   ; inline operand = 11
  $B4F3  5A                         LOADR_qimm   ; inline operand = 10
  $B4F4  BA                         UMOD
  $B4F5  B3                         PUSHL
  $B4F6  0B                         LOADL_quick   ; inline operand = 11
  $B4F7  5A                         LOADR_qimm   ; inline operand = 10
  $B4F8  B8                         UDIV
  $B4F9  B3                         PUSHL
  $B4FA  8E 46 BE                   PUSH_imm2              $BE46 (msg_it_costs_goldfor_each_man)
  $B4FD  E9 55 CF 06                CALL_abs_imm1          $CF55 (draw_titled_de68) {bytecode}, $06
  $B501  3C                         PUSH_quick   ; inline operand = 12
  $B502  E9 35 D0 02                CALL_abs_imm1          $D035 (list_sum_field16) {bytecode}, $02
  $B506  B3                         PUSHL
  $B507  3C                         PUSH_quick   ; inline operand = 12
  $B508  E9 14 D0 02                CALL_abs_imm1          $D014 (list_count) {bytecode}, $02
  $B50C  8B 64                      BYTE_LOADR_imm1        +100
  $B50E  B5                         MULT
  $B50F  B4                         POPR
  $B510  BC                         SUB
  $B511  B3                         PUSHL
  $B512  3B                         PUSH_quick   ; inline operand = 11
  $B513  6A                         PUSH_qimm   ; inline operand = 10
  $B514  0C                         LOADL_quick   ; inline operand = 12
  $B515  76                         ADD_qimm   ; inline operand = 6
  $B516  B0                         DEREF
  $B517  B3                         PUSHL
  $B518  E9 3F E1 06                CALL_abs_imm1          $E13F (muldiv) {bytecode}, $06
  $B51C  B4                         POPR
  $B51D  C6                         UCMPLT
  $B51E  25                         STORE_quick   ; inline operand = 5
  $B51F  3C                         PUSH_quick   ; inline operand = 12
  $B520  E9 35 D0 02                CALL_abs_imm1          $D035 (list_sum_field16) {bytecode}, $02
  $B524  B3                         PUSHL
  $B525  3C                         PUSH_quick   ; inline operand = 12
  $B526  E9 14 D0 02                CALL_abs_imm1          $D014 (list_count) {bytecode}, $02
  $B52A  8B 64                      BYTE_LOADR_imm1        +100
  $B52C  B5                         MULT
  $B52D  B4                         POPR
  $B52E  BC                         SUB
  $B52F  27                         STORE_quick   ; inline operand = 7
  $B530  B3                         PUSHL
  $B531  3B                         PUSH_quick   ; inline operand = 11
  $B532  6A                         PUSH_qimm   ; inline operand = 10
  $B533  0C                         LOADL_quick   ; inline operand = 12
  $B534  76                         ADD_qimm   ; inline operand = 6
  $B535  B0                         DEREF
  $B536  B3                         PUSHL
  $B537  E9 3F E1 06                CALL_abs_imm1          $E13F (muldiv) {bytecode}, $06
  $B53B  28                         STORE_quick   ; inline operand = 8
  $B53C  B3                         PUSHL
  $B53D  E9 A5 F2 04                CALL_abs_imm1          $F2A5 (min16) {native}, $04
  $B541  29                         STORE_quick   ; inline operand = 9
  $B542  08                         LOADL_quick   ; inline operand = 8
  $B543  D7 56 B5                   JUMPT_abs              $B556
  $B546  60                         PUSH_qimm   ; inline operand = 0
  $B547  8E 45 A2                   PUSH_imm2              $A245
  $B54A  8E E2 00                   PUSH_imm2              $00E2
  $B54D  62                         PUSH_qimm   ; inline operand = 2
  $B54E  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $B552  8A FF 00                   LOADL_imm2             $00FF
  $B555  CF                         RETURN
 >$B556  07                         LOADL_quick   ; inline operand = 7
  $B557  D7 6A B5                   JUMPT_abs              $B56A
  $B55A  65                         PUSH_qimm   ; inline operand = 5
  $B55B  8E 45 A2                   PUSH_imm2              $A245
  $B55E  8E E2 00                   PUSH_imm2              $00E2
  $B561  62                         PUSH_qimm   ; inline operand = 2
  $B562  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $B566  8A FF 00                   LOADL_imm2             $00FF
  $B569  CF                         RETURN
 >$B56A  39                         PUSH_quick   ; inline operand = 9
  $B56B  8E 69 BE                   PUSH_imm2              $BE69 (msg_hire_how_manymen)
  $B56E  E9 9A 8F 04                CALL_abs_imm1          $8F9A {native}, $04
  $B572  2A                         STORE_quick   ; inline operand = 10
  $B573  8B FF                      BYTE_LOADR_imm1        -1
  $B575  C0                         CMPEQ
  $B576  D8 88 B5                   JUMPF_abs              $B588
  $B579  8E 09 A5                   PUSH_imm2              $A509
  $B57C  8E E2 00                   PUSH_imm2              $00E2
  $B57F  62                         PUSH_qimm   ; inline operand = 2
  $B580  E9 18 C1 06                CALL_abs_imm1          $C118 (call_in_bank) {native}, $06
  $B584  8A FF 00                   LOADL_imm2             $00FF
  $B587  CF                         RETURN
 >$B588  6A                         PUSH_qimm   ; inline operand = 10
  $B589  3A                         PUSH_quick   ; inline operand = 10
  $B58A  3B                         PUSH_quick   ; inline operand = 11
  $B58B  E9 3F E1 06                CALL_abs_imm1          $E13F (muldiv) {bytecode}, $06
  $B58F  B3                         PUSHL
  $B590  0B                         LOADL_quick   ; inline operand = 11
  $B591  1A                         LOADR_quick   ; inline operand = 10
  $B592  B5                         MULT
  $B593  B7 26                      LONG                   $26
  $B595  B7 19 0A 00 00 00          LONG                   $19 $0A $00 $00 $00
  $B59B  B7 1E                      LONG                   $1E
  $B59D  B7 1D                      LONG                   $1D
  $B59F  D8 A6 B5                   JUMPF_abs              $B5A6
  $B5A2  41                         LOADL_qimm   ; inline operand = 1
  $B5A3  D6 A7 B5                   JUMP_abs               $B5A7
 >$B5A6  40                         LOADL_qimm   ; inline operand = 0
 >$B5A7  B4                         POPR
  $B5A8  BB                         ADD
  $B5A9  B3                         PUSHL
  $B5AA  0C                         LOADL_quick   ; inline operand = 12
  $B5AB  76                         ADD_qimm   ; inline operand = 6
  $B5AC  B3                         PUSHL
  $B5AD  E9 75 E1 04                CALL_abs_imm1          $E175 (sub_word_saturating) {bytecode}, $04
  $B5B1  0C                         LOADL_quick   ; inline operand = 12
  $B5B2  8F 13                      BYTE_ADD_imm1          +19
  $B5B4  B3                         PUSHL
  $B5B5  3A                         PUSH_quick   ; inline operand = 10
  $B5B6  6F                         PUSH_qimm   ; inline operand = 15
  $B5B7  3C                         PUSH_quick   ; inline operand = 12
  $B5B8  E9 35 D0 02                CALL_abs_imm1          $D035 (list_sum_field16) {bytecode}, $02
  $B5BC  B3                         PUSHL
  $B5BD  0C                         LOADL_quick   ; inline operand = 12
  $B5BE  8F 13                      BYTE_ADD_imm1          +19
  $B5C0  D3                         BYTE_DEREF
  $B5C1  B3                         PUSHL
  $B5C2  E9 CC E1 08                CALL_abs_imm1          $E1CC (blend_pct_clamped100) {bytecode}, $08
  $B5C6  D4                         BYTE_POPSTORE
  $B5C7  0C                         LOADL_quick   ; inline operand = 12
  $B5C8  8F 14                      BYTE_ADD_imm1          +20
  $B5CA  B3                         PUSHL
  $B5CB  3A                         PUSH_quick   ; inline operand = 10
  $B5CC  6F                         PUSH_qimm   ; inline operand = 15
  $B5CD  3C                         PUSH_quick   ; inline operand = 12
  $B5CE  E9 35 D0 02                CALL_abs_imm1          $D035 (list_sum_field16) {bytecode}, $02
  $B5D2  B3                         PUSHL
  $B5D3  0C                         LOADL_quick   ; inline operand = 12
  $B5D4  8F 14                      BYTE_ADD_imm1          +20
  $B5D6  D3                         BYTE_DEREF
  $B5D7  B3                         PUSHL
  $B5D8  E9 CC E1 08                CALL_abs_imm1          $E1CC (blend_pct_clamped100) {bytecode}, $08
  $B5DC  D4                         BYTE_POPSTORE
  $B5DD  05                         LOADL_quick   ; inline operand = 5
  $B5DE  D8 EF B5                   JUMPF_abs              $B5EF
 >$B5E1  61                         PUSH_qimm   ; inline operand = 1
  $B5E2  E9 5B 8B 02                CALL_abs_imm1          $8B5B {native}, $02
  $B5E6  3A                         PUSH_quick   ; inline operand = 10
  $B5E7  3C                         PUSH_quick   ; inline operand = 12
  $B5E8  E9 DF B3 04                CALL_abs_imm1          $B3DF (distribute_men) {bytecode}, $04
 >$B5EC  89 18                      BYTE_LOADL_imm1        +24
  $B5EE  CF                         RETURN
 >$B5EF  0A                         LOADL_quick   ; inline operand = 10
  $B5F0  19                         LOADR_quick   ; inline operand = 9
  $B5F1  C0                         CMPEQ
  $B5F2  D8 E1 B5                   JUMPF_abs              $B5E1
  $B5F5  3C                         PUSH_quick   ; inline operand = 12
  $B5F6  E9 B2 B4 02                CALL_abs_imm1          $B4B2 (max_all_men) {bytecode}, $02
  $B5FA  D6 EC B5                   JUMP_abs               $B5EC

; ============================================================
; sub $B5FD   (frame_off=-4, body @ $B602)
; ============================================================
  $B602  3C                         PUSH_quick   ; inline operand = 12
  $B603  E9 35 D0 02                CALL_abs_imm1          $D035 (list_sum_field16) {bytecode}, $02
  $B607  2B                         STORE_quick   ; inline operand = 11
  $B608  0B                         LOADL_quick   ; inline operand = 11
  $B609  50                         LOADR_qimm   ; inline operand = 0
  $B60A  C7                         UCMPLE
  $B60B  D7 1D B6                   JUMPT_abs              $B61D
  $B60E  3C                         PUSH_quick   ; inline operand = 12
  $B60F  E9 14 D0 02                CALL_abs_imm1          $D014 (list_count) {bytecode}, $02
  $B613  8B 64                      BYTE_LOADR_imm1        +100
  $B615  B5                         MULT
  $B616  B3                         PUSHL
  $B617  0B                         LOADL_quick   ; inline operand = 11
  $B618  B4                         POPR
  $B619  C9                         UCMPGE
  $B61A  D8 2D B6                   JUMPF_abs              $B62D
 >$B61D  66                         PUSH_qimm   ; inline operand = 6
  $B61E  8E 45 A2                   PUSH_imm2              $A245
  $B621  8E E2 00                   PUSH_imm2              $00E2
  $B624  62                         PUSH_qimm   ; inline operand = 2
  $B625  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $B629  8A FF 00                   LOADL_imm2             $00FF
  $B62C  CF                         RETURN
 >$B62D  61                         PUSH_qimm   ; inline operand = 1
  $B62E  E9 5B 8B 02                CALL_abs_imm1          $8B5B {native}, $02
  $B632  60                         PUSH_qimm   ; inline operand = 0
  $B633  3C                         PUSH_quick   ; inline operand = 12
  $B634  E9 DF B3 04                CALL_abs_imm1          $B3DF (distribute_men) {bytecode}, $04
  $B638  2A                         STORE_quick   ; inline operand = 10
  $B639  0A                         LOADL_quick   ; inline operand = 10
  $B63A  8C FF 00                   LOADR_imm2             $00FF
  $B63D  C0                         CMPEQ
  $B63E  D8 46 B6                   JUMPF_abs              $B646
  $B641  60                         PUSH_qimm   ; inline operand = 0
  $B642  E9 5B 8B 02                CALL_abs_imm1          $8B5B {native}, $02
 >$B646  0A                         LOADL_quick   ; inline operand = 10
  $B647  CF                         RETURN

; ============================================================
; sub $B648   (frame_off=-12, body @ $B64D)
; ============================================================
  $B64D  3C                         PUSH_quick   ; inline operand = 12
  $B64E  E9 A7 8F 02                CALL_abs_imm1          $8FA7 {native}, $02
  $B652  27                         STORE_quick   ; inline operand = 7
  $B653  07                         LOADL_quick   ; inline operand = 7
  $B654  D8 61 B6                   JUMPF_abs              $B661
  $B657  3C                         PUSH_quick   ; inline operand = 12
  $B658  E9 14 D0 02                CALL_abs_imm1          $D014 (list_count) {bytecode}, $02
  $B65C  17                         LOADR_quick   ; inline operand = 7
  $B65D  C0                         CMPEQ
  $B65E  D8 71 B6                   JUMPF_abs              $B671
 >$B661  67                         PUSH_qimm   ; inline operand = 7
  $B662  8E 45 A2                   PUSH_imm2              $A245
  $B665  8E E2 00                   PUSH_imm2              $00E2
  $B668  62                         PUSH_qimm   ; inline operand = 2
  $B669  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $B66D  8A FF 00                   LOADL_imm2             $00FF
  $B670  CF                         RETURN
 >$B671  40                         LOADL_qimm   ; inline operand = 0
  $B672  2B                         STORE_quick   ; inline operand = 11
  $B673  61                         PUSH_qimm   ; inline operand = 1
  $B674  E9 5B 8B 02                CALL_abs_imm1          $8B5B {native}, $02
  $B678  8A 00 7B                   LOADL_imm2             $7B00
  $B67B  28                         STORE_quick   ; inline operand = 8
  $B67C  8E FC D2                   PUSH_imm2              $D2FC (deref_word)
  $B67F  38                         PUSH_quick   ; inline operand = 8
  $B680  3C                         PUSH_quick   ; inline operand = 12
  $B681  E9 5B D4 06                CALL_abs_imm1          $D45B (build_officer_list) {bytecode}, $06
  $B685  26                         STORE_quick   ; inline operand = 6
  $B686  40                         LOADL_qimm   ; inline operand = 0
  $B687  A8 FE 7A                   STORE_abs              $7AFE (list_page)
  $B68A  A8 E6 7B                   STORE_abs              $7BE6 (sel_officer)
  $B68D  06                         LOADL_quick   ; inline operand = 6
  $B68E  D1                         DEC
  $B68F  5D                         LOADR_qimm   ; inline operand = 13
  $B690  B8                         UDIV
  $B691  A8 FC 7A                   STORE_abs              $7AFC (list_page_max)
  $B694  A4 FC 7A                   LOADL_abs              $7AFC (list_page_max)
  $B697  D8 9E B6                   JUMPF_abs              $B69E
  $B69A  4D                         LOADL_qimm   ; inline operand = 13
  $B69B  D6 9F B6                   JUMP_abs               $B69F
 >$B69E  06                         LOADL_quick   ; inline operand = 6
 >$B69F  B3                         PUSHL
  $B6A0  61                         PUSH_qimm   ; inline operand = 1
  $B6A1  38                         PUSH_quick   ; inline operand = 8
  $B6A2  8E 7B A5                   PUSH_imm2              $A57B
  $B6A5  8E E2 00                   PUSH_imm2              $00E2
  $B6A8  62                         PUSH_qimm   ; inline operand = 2
  $B6A9  E9 18 C1 0C                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0C
 >$B6AD  AC F5 CE                   CALL_abs               $CEF5 (msgbox_de54) {bytecode}
  $B6B0  36                         PUSH_quick   ; inline operand = 6
  $B6B1  38                         PUSH_quick   ; inline operand = 8
  $B6B2  61                         PUSH_qimm   ; inline operand = 1
  $B6B3  8E 42 A6                   PUSH_imm2              $A642
  $B6B6  8E E2 00                   PUSH_imm2              $00E2
  $B6B9  62                         PUSH_qimm   ; inline operand = 2
  $B6BA  E9 18 C1 0C                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0C
  $B6BE  2A                         STORE_quick   ; inline operand = 10
  $B6BF  D7 E9 B6                   JUMPT_abs              $B6E9
  $B6C2  40                         LOADL_qimm   ; inline operand = 0
  $B6C3  A8 BC 79                   STORE_abs              $79BC (menu_init_flag)
  $B6C6  8E 7B BE                   PUSH_imm2              $BE7B
  $B6C9  E9 8B CF 02                CALL_abs_imm1          $CF8B (draw_label_de6c) {bytecode}, $02
  $B6CD  AC 89 CE                   CALL_abs               $CE89 (confirm_dialog_de3a) {bytecode}
  $B6D0  D8 AD B6                   JUMPF_abs              $B6AD
  $B6D3  0B                         LOADL_quick   ; inline operand = 11
  $B6D4  D7 DC B6                   JUMPT_abs              $B6DC
  $B6D7  60                         PUSH_qimm   ; inline operand = 0
  $B6D8  E9 5B 8B 02                CALL_abs_imm1          $8B5B {native}, $02
 >$B6DC  0B                         LOADL_quick   ; inline operand = 11
  $B6DD  D8 E5 B6                   JUMPF_abs              $B6E5
  $B6E0  89 1A                      BYTE_LOADL_imm1        +26
  $B6E2  D6 E8 B6                   JUMP_abs               $B6E8
 >$B6E5  8A FF 00                   LOADL_imm2             $00FF
 >$B6E8  CF                         RETURN
 >$B6E9  41                         LOADL_qimm   ; inline operand = 1
  $B6EA  A8 BC 79                   STORE_abs              $79BC (menu_init_flag)
  $B6ED  0A                         LOADL_quick   ; inline operand = 10
  $B6EE  8F 11                      BYTE_ADD_imm1          +17
  $B6F0  D3                         BYTE_DEREF
  $B6F1  8B 40                      BYTE_LOADR_imm1        +64
  $B6F3  DA                         AND
  $B6F4  D8 AD B6                   JUMPF_abs              $B6AD
  $B6F7  60                         PUSH_qimm   ; inline operand = 0
  $B6F8  AA E6 7B                   PUSH_abs               $7BE6 (sel_officer)
  $B6FB  8E 03 A6                   PUSH_imm2              $A603
  $B6FE  8E E2 00                   PUSH_imm2              $00E2
  $B701  62                         PUSH_qimm   ; inline operand = 2
  $B702  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
  $B706  8E BF 00                   PUSH_imm2              $00BF
  $B709  0A                         LOADL_quick   ; inline operand = 10
  $B70A  8F 11                      BYTE_ADD_imm1          +17
  $B70C  B4                         POPR
  $B70D  B3                         PUSHL
  $B70E  D3                         BYTE_DEREF
  $B70F  DA                         AND
  $B710  D4                         BYTE_POPSTORE
 >$B711  AC F5 CE                   CALL_abs               $CEF5 (msgbox_de54) {bytecode}
  $B714  36                         PUSH_quick   ; inline operand = 6
  $B715  38                         PUSH_quick   ; inline operand = 8
  $B716  62                         PUSH_qimm   ; inline operand = 2
  $B717  8E 42 A6                   PUSH_imm2              $A642
  $B71A  8E E2 00                   PUSH_imm2              $00E2
  $B71D  62                         PUSH_qimm   ; inline operand = 2
  $B71E  E9 18 C1 0C                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0C
  $B722  29                         STORE_quick   ; inline operand = 9
  $B723  D8 2A B7                   JUMPF_abs              $B72A
  $B726  41                         LOADL_qimm   ; inline operand = 1
  $B727  A8 BC 79                   STORE_abs              $79BC (menu_init_flag)
 >$B72A  09                         LOADL_quick   ; inline operand = 9
  $B72B  D8 11 B7                   JUMPF_abs              $B711
  $B72E  09                         LOADL_quick   ; inline operand = 9
  $B72F  8F 11                      BYTE_ADD_imm1          +17
  $B731  D3                         BYTE_DEREF
  $B732  8B 40                      BYTE_LOADR_imm1        +64
  $B734  DA                         AND
  $B735  D7 11 B7                   JUMPT_abs              $B711
  $B738  8D 40                      BYTE_PUSH_imm1         +64
  $B73A  09                         LOADL_quick   ; inline operand = 9
  $B73B  8F 11                      BYTE_ADD_imm1          +17
  $B73D  B4                         POPR
  $B73E  B3                         PUSHL
  $B73F  D3                         BYTE_DEREF
  $B740  DB                         OR
  $B741  D4                         BYTE_POPSTORE
  $B742  41                         LOADL_qimm   ; inline operand = 1
  $B743  2B                         STORE_quick   ; inline operand = 11
  $B744  61                         PUSH_qimm   ; inline operand = 1
  $B745  AA E6 7B                   PUSH_abs               $7BE6 (sel_officer)
  $B748  8E 03 A6                   PUSH_imm2              $A603
  $B74B  8E E2 00                   PUSH_imm2              $00E2
  $B74E  62                         PUSH_qimm   ; inline operand = 2
  $B74F  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
  $B753  D6 AD B6                   JUMP_abs               $B6AD

; ============================================================
; sub $B756   (frame_off=-2, body @ $B75B)
; ============================================================
  $B75B  8E 8C BD                   PUSH_imm2              $BD8C (msg_do_which_bd8c)
  $B75E  E9 8B CF 02                CALL_abs_imm1          $CF8B (draw_label_de6c) {bytecode}, $02
  $B762  61                         PUSH_qimm   ; inline operand = 1
  $B763  61                         PUSH_qimm   ; inline operand = 1
  $B764  63                         PUSH_qimm   ; inline operand = 3
  $B765  6A                         PUSH_qimm   ; inline operand = 10
  $B766  8E F2 A5                   PUSH_imm2              $A5F2
  $B769  8E F0 00                   PUSH_imm2              $00F0
  $B76C  62                         PUSH_qimm   ; inline operand = 2
  $B76D  E9 18 C1 0E                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0E
  $B771  2B                         STORE_quick   ; inline operand = 11
  $B772  8B FF                      BYTE_LOADR_imm1        -1
  $B774  C0                         CMPEQ
  $B775  D8 87 B7                   JUMPF_abs              $B787
  $B778  8E 09 A5                   PUSH_imm2              $A509
  $B77B  8E E2 00                   PUSH_imm2              $00E2
  $B77E  62                         PUSH_qimm   ; inline operand = 2
  $B77F  E9 18 C1 06                CALL_abs_imm1          $C118 (call_in_bank) {native}, $06
  $B783  8A FF 00                   LOADL_imm2             $00FF
  $B786  CF                         RETURN
 >$B787  AC 15 CF                   CALL_abs               $CF15 (msgbox_de5c) {bytecode}
  $B78A  0B                         LOADL_quick   ; inline operand = 11
  $B78B  D1                         DEC
  $B78C  D2                         LSHIFT1
  $B78D  8C A1 BD                   LOADR_imm2             $BDA1
  $B790  BB                         ADD
  $B791  B0                         DEREF
  $B792  B3                         PUSHL
  $B793  E9 99 CF 02                CALL_abs_imm1          $CF99 (draw_label_de6c_2) {bytecode}, $02
  $B797  3C                         PUSH_quick   ; inline operand = 12
  $B798  0B                         LOADL_quick   ; inline operand = 11
  $B799  D1                         DEC
  $B79A  D2                         LSHIFT1
  $B79B  8C 7E BE                   LOADR_imm2             $BE7E (dispatch_organize)
  $B79E  BB                         ADD
  $B79F  B0                         DEREF
  $B7A0  EA 02                      CALLPTR_imm1           $02
  $B7A2  CF                         RETURN

