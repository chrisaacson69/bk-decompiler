VM bytecode disassembly
  ROM:          Bandit Kings of Ancient China (USA).nes
  mode:         bulk dump of bank 11
  opcode spec:  vm-opcodes-v2.toml via nobunaga_vm.OPCODE_INFO (execution-validated lengths)
  labels:       0 CPU addresses named

  bank 11: found 68 bytecode-subroutine stubs

; ============================================================
; sub $A003   (frame_off=+0, body @ $A008)
; ============================================================
  $A008  A4 64 7A                   LOADL_abs              $7A64 (battle_ui_arg)
  $A00B  D9 04 00 00 00 30 A0 09 00 20 A0 10 ... SWITCH_noncontig       count=4   ; .table 4 (key,target) + default (noncontiguous); SWITCH 0=>$A030 9=>$A020 16=>$A036 17=>$A03C default=>$A029
 >$A020  A4 66 7A                   LOADL_abs              $7A66 (player_side)
  $A023  D8 2A A0                   JUMPF_abs              $A02A
  $A026  AC FC A1                   CALL_abs               $A1FC (ai_deploy_side1) {bytecode}
 >$A029  CF                         RETURN
 >$A02A  AC B9 A2                   CALL_abs               $A2B9 (deploy_side0) {bytecode}
  $A02D  D6 29 A0                   JUMP_abs               $A029
 >$A030  AC 72 A5                   CALL_abs               $A572 (init_battle) {bytecode}
  $A033  D6 29 A0                   JUMP_abs               $A029
 >$A036  AC 9D AF                   CALL_abs               $AF9D (ai_officer_turn) {bytecode}
  $A039  D6 29 A0                   JUMP_abs               $A029
 >$A03C  AA 8C 7A                   PUSH_abs               $7A8C (ai_best_score)
  $A03F  AA 8A 7A                   PUSH_abs               $7A8A (ai_best_cell)
  $A042  E9 61 B1 04                CALL_abs_imm1          $B161 (threat_at) {bytecode}, $04
  $A046  CF                         RETURN

; ============================================================
; sub $A047   (frame_off=-1, body @ $A04C)
; ============================================================
  $A04C  3C                         PUSH_quick   ; inline operand = 12
  $A04D  E9 77 88 02                CALL_abs_imm1          $8877 (officer_side) {native}, $02
  $A051  B3                         PUSHL
  $A052  E9 4F DD 02                CALL_abs_imm1          $DD4F (list77df_elem) {bytecode}, $02
  $A056  D3                         BYTE_DEREF
  $A057  A2 FF FF                   BYTE_STORE_far         $FFFF
 >$A05A  40                         LOADL_qimm   ; inline operand = 0
  $A05B  A8 28 7F                   STORE_abs              $7F28 (cur_cell_y)
 >$A05E  40                         LOADL_qimm   ; inline operand = 0
  $A05F  A8 26 7F                   STORE_abs              $7F26 (cur_cell_x)
 >$A062  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A065  B3                         PUSHL
  $A066  A4 28 7F                   LOADL_abs              $7F28 (cur_cell_y)
  $A069  5E                         LOADR_qimm   ; inline operand = 14
  $A06A  B5                         MULT
  $A06B  A6 26 7F                   LOADR_abs              $7F26 (cur_cell_x)
  $A06E  BB                         ADD
  $A06F  8C 94 7C                   LOADR_imm2             $7C94 (cell_owner_grid)
  $A072  BB                         ADD
  $A073  D3                         BYTE_DEREF
  $A074  B4                         POPR
  $A075  C0                         CMPEQ
  $A076  D8 95 A0                   JUMPF_abs              $A095
  $A079  AA 28 7F                   PUSH_abs               $7F28 (cur_cell_y)
  $A07C  AA 26 7F                   PUSH_abs               $7F26 (cur_cell_x)
  $A07F  E9 2F 98 04                CALL_abs_imm1          $982F (cell_free) {native}, $04
  $A083  D8 95 A0                   JUMPF_abs              $A095
  $A086  8D 32                      BYTE_PUSH_imm1         +50
  $A088  E9 97 DC 02                CALL_abs_imm1          $DC97 (roll_percent) {bytecode}, $02
  $A08C  D8 95 A0                   JUMPF_abs              $A095
  $A08F  3C                         PUSH_quick   ; inline operand = 12
  $A090  E9 79 85 02                CALL_abs_imm1          $8579 (place_unit_cursor) {native}, $02
  $A094  CF                         RETURN
 >$A095  A4 26 7F                   LOADL_abs              $7F26 (cur_cell_x)
  $A098  D0                         INC
  $A099  A8 26 7F                   STORE_abs              $7F26 (cur_cell_x)
  $A09C  A4 26 7F                   LOADL_abs              $7F26 (cur_cell_x)
  $A09F  5E                         LOADR_qimm   ; inline operand = 14
  $A0A0  C6                         UCMPLT
  $A0A1  D7 62 A0                   JUMPT_abs              $A062
  $A0A4  A4 28 7F                   LOADL_abs              $7F28 (cur_cell_y)
  $A0A7  D0                         INC
  $A0A8  A8 28 7F                   STORE_abs              $7F28 (cur_cell_y)
  $A0AB  A4 28 7F                   LOADL_abs              $7F28 (cur_cell_y)
  $A0AE  5C                         LOADR_qimm   ; inline operand = 12
  $A0AF  C6                         UCMPLT
  $A0B0  D7 5E A0                   JUMPT_abs              $A05E
  $A0B3  D6 5A A0                   JUMP_abs               $A05A

; ============================================================
; sub $A0B7   (frame_off=-5, body @ $A0BC)
; ============================================================
  $A0BC  40                         LOADL_qimm   ; inline operand = 0
  $A0BD  85 FB                      STORE_near             $FB
  $A0BF  0D                         LOADL_quick   ; inline operand = 13
  $A0C0  8F 11                      BYTE_ADD_imm1          +17
  $A0C2  85 FD                      STORE_near             $FD
  $A0C4  81 FD                      LOADL_near             $FD
  $A0C6  D3                         BYTE_DEREF
  $A0C7  A2 FF FF                   BYTE_STORE_far         $FFFF
  $A0CA  87 FD                      PUSH_near              $FD
  $A0CC  40                         LOADL_qimm   ; inline operand = 0
  $A0CD  D4                         BYTE_POPSTORE
  $A0CE  60                         PUSH_qimm   ; inline operand = 0
  $A0CF  3C                         PUSH_quick   ; inline operand = 12
  $A0D0  3E                         PUSH_quick   ; inline operand = 14
  $A0D1  E9 4D 98 06                CALL_abs_imm1          $984D (find_best_adjacent) {native}, $06
  $A0D5  D8 03 A1                   JUMPF_abs              $A103
  $A0D8  3F                         PUSH_quick   ; inline operand = 15
  $A0D9  E9 4F DD 02                CALL_abs_imm1          $DD4F (list77df_elem) {bytecode}, $02
  $A0DD  D3                         BYTE_DEREF
  $A0DE  B3                         PUSHL
  $A0DF  A4 28 7F                   LOADL_abs              $7F28 (cur_cell_y)
  $A0E2  5E                         LOADR_qimm   ; inline operand = 14
  $A0E3  B5                         MULT
  $A0E4  A6 26 7F                   LOADR_abs              $7F26 (cur_cell_x)
  $A0E7  BB                         ADD
  $A0E8  8C 94 7C                   LOADR_imm2             $7C94 (cell_owner_grid)
  $A0EB  BB                         ADD
  $A0EC  D3                         BYTE_DEREF
  $A0ED  B4                         POPR
  $A0EE  C0                         CMPEQ
  $A0EF  D8 03 A1                   JUMPF_abs              $A103
  $A0F2  0C                         LOADL_quick   ; inline operand = 12
  $A0F3  75                         ADD_qimm   ; inline operand = 5
  $A0F4  B3                         PUSHL
  $A0F5  A4 26 7F                   LOADL_abs              $7F26 (cur_cell_x)
  $A0F8  D4                         BYTE_POPSTORE
  $A0F9  0C                         LOADL_quick   ; inline operand = 12
  $A0FA  76                         ADD_qimm   ; inline operand = 6
  $A0FB  B3                         PUSHL
  $A0FC  A4 28 7F                   LOADL_abs              $7F28 (cur_cell_y)
  $A0FF  D4                         BYTE_POPSTORE
  $A100  41                         LOADL_qimm   ; inline operand = 1
  $A101  85 FB                      STORE_near             $FB
 >$A103  87 FD                      PUSH_near              $FD
  $A105  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $A108  D4                         BYTE_POPSTORE
  $A109  81 FB                      LOADL_near             $FB
  $A10B  D8 14 A1                   JUMPF_abs              $A114
  $A10E  60                         PUSH_qimm   ; inline operand = 0
  $A10F  3C                         PUSH_quick   ; inline operand = 12
  $A110  E9 07 92 04                CALL_abs_imm1          $9207 (draw_unit) {native}, $04
 >$A114  81 FB                      LOADL_near             $FB
  $A116  CF                         RETURN

; ============================================================
; sub $A117   (frame_off=-6, body @ $A11C)
; ============================================================
  $A11C  40                         LOADL_qimm   ; inline operand = 0
  $A11D  2B                         STORE_quick   ; inline operand = 11
  $A11E  41                         LOADL_qimm   ; inline operand = 1
  $A11F  D6 42 A1                   JUMP_abs               $A142
 >$A122  3A                         PUSH_quick   ; inline operand = 10
  $A123  3D                         PUSH_quick   ; inline operand = 13
  $A124  3C                         PUSH_quick   ; inline operand = 12
  $A125  E9 D8 9B 06                CALL_abs_imm1          $9BD8 (move_cursor_dir) {native}, $06
  $A129  29                         STORE_quick   ; inline operand = 9
  $A12A  8C FF 00                   LOADR_imm2             $00FF
  $A12D  C1                         CMPNE
  $A12E  D8 40 A1                   JUMPF_abs              $A140
  $A131  39                         PUSH_quick   ; inline operand = 9
  $A132  E9 5E 88 02                CALL_abs_imm1          $885E (lookup_9db8) {native}, $02
  $A136  D2                         LSHIFT1
  $A137  8C 5A BA                   LOADR_imm2             $BA5A
  $A13A  BB                         ADD
  $A13B  B0                         DEREF
  $A13C  CD                         SWAP
  $A13D  0B                         LOADL_quick   ; inline operand = 11
  $A13E  BB                         ADD
  $A13F  2B                         STORE_quick   ; inline operand = 11
 >$A140  0A                         LOADL_quick   ; inline operand = 10
  $A141  D0                         INC
 >$A142  2A                         STORE_quick   ; inline operand = 10
  $A143  0A                         LOADL_quick   ; inline operand = 10
  $A144  56                         LOADR_qimm   ; inline operand = 6
  $A145  C7                         UCMPLE
  $A146  D7 22 A1                   JUMPT_abs              $A122
  $A149  0B                         LOADL_quick   ; inline operand = 11
  $A14A  CF                         RETURN

; ============================================================
; sub $A14B   (frame_off=-14, body @ $A150)
; ============================================================
  $A150  40                         LOADL_qimm   ; inline operand = 0
  $A151  29                         STORE_quick   ; inline operand = 9
  $A152  8A FF 00                   LOADL_imm2             $00FF
  $A155  26                         STORE_quick   ; inline operand = 6
  $A156  40                         LOADL_qimm   ; inline operand = 0
  $A157  2A                         STORE_quick   ; inline operand = 10
 >$A158  40                         LOADL_qimm   ; inline operand = 0
  $A159  2B                         STORE_quick   ; inline operand = 11
 >$A15A  3A                         PUSH_quick   ; inline operand = 10
  $A15B  3B                         PUSH_quick   ; inline operand = 11
  $A15C  E9 78 89 04                CALL_abs_imm1          $8978 (cell_terrain) {native}, $04
  $A160  27                         STORE_quick   ; inline operand = 7
  $A161  07                         LOADL_quick   ; inline operand = 7
  $A162  58                         LOADR_qimm   ; inline operand = 8
  $A163  C0                         CMPEQ
  $A164  D8 83 A1                   JUMPF_abs              $A183
  $A167  3A                         PUSH_quick   ; inline operand = 10
  $A168  3B                         PUSH_quick   ; inline operand = 11
  $A169  E9 2F 98 04                CALL_abs_imm1          $982F (cell_free) {native}, $04
  $A16D  D8 83 A1                   JUMPF_abs              $A183
  $A170  3A                         PUSH_quick   ; inline operand = 10
  $A171  3B                         PUSH_quick   ; inline operand = 11
  $A172  E9 17 A1 04                CALL_abs_imm1          $A117 (score_cell_neighbors) {bytecode}, $04
  $A176  28                         STORE_quick   ; inline operand = 8
  $A177  08                         LOADL_quick   ; inline operand = 8
  $A178  19                         LOADR_quick   ; inline operand = 9
  $A179  C8                         UCMPGT
  $A17A  D8 83 A1                   JUMPF_abs              $A183
  $A17D  08                         LOADL_quick   ; inline operand = 8
  $A17E  29                         STORE_quick   ; inline operand = 9
  $A17F  0B                         LOADL_quick   ; inline operand = 11
  $A180  26                         STORE_quick   ; inline operand = 6
  $A181  0A                         LOADL_quick   ; inline operand = 10
  $A182  25                         STORE_quick   ; inline operand = 5
 >$A183  0B                         LOADL_quick   ; inline operand = 11
  $A184  D0                         INC
  $A185  2B                         STORE_quick   ; inline operand = 11
  $A186  0B                         LOADL_quick   ; inline operand = 11
  $A187  5E                         LOADR_qimm   ; inline operand = 14
  $A188  C6                         UCMPLT
  $A189  D7 5A A1                   JUMPT_abs              $A15A
  $A18C  0A                         LOADL_quick   ; inline operand = 10
  $A18D  D0                         INC
  $A18E  2A                         STORE_quick   ; inline operand = 10
  $A18F  0A                         LOADL_quick   ; inline operand = 10
  $A190  5C                         LOADR_qimm   ; inline operand = 12
  $A191  C6                         UCMPLT
  $A192  D7 58 A1                   JUMPT_abs              $A158
  $A195  06                         LOADL_quick   ; inline operand = 6
  $A196  8C FF 00                   LOADR_imm2             $00FF
  $A199  C0                         CMPEQ
  $A19A  D8 9F A1                   JUMPF_abs              $A19F
  $A19D  40                         LOADL_qimm   ; inline operand = 0
  $A19E  CF                         RETURN
 >$A19F  06                         LOADL_quick   ; inline operand = 6
  $A1A0  A8 26 7F                   STORE_abs              $7F26 (cur_cell_x)
  $A1A3  05                         LOADL_quick   ; inline operand = 5
  $A1A4  A8 28 7F                   STORE_abs              $7F28 (cur_cell_y)
  $A1A7  41                         LOADL_qimm   ; inline operand = 1
  $A1A8  CF                         RETURN

; ============================================================
; sub $A1A9   (frame_off=+0, body @ $A1AE)
; ============================================================
  $A1AE  AC 4B A1                   CALL_abs               $A14B (find_best_castle) {bytecode}
  $A1B1  D8 C9 A1                   JUMPF_abs              $A1C9
  $A1B4  0C                         LOADL_quick   ; inline operand = 12
  $A1B5  75                         ADD_qimm   ; inline operand = 5
  $A1B6  B3                         PUSHL
  $A1B7  A4 26 7F                   LOADL_abs              $7F26 (cur_cell_x)
  $A1BA  D4                         BYTE_POPSTORE
  $A1BB  0C                         LOADL_quick   ; inline operand = 12
  $A1BC  76                         ADD_qimm   ; inline operand = 6
  $A1BD  B3                         PUSHL
  $A1BE  A4 28 7F                   LOADL_abs              $7F28 (cur_cell_y)
  $A1C1  D4                         BYTE_POPSTORE
  $A1C2  60                         PUSH_qimm   ; inline operand = 0
  $A1C3  3C                         PUSH_quick   ; inline operand = 12
  $A1C4  E9 07 92 04                CALL_abs_imm1          $9207 (draw_unit) {native}, $04
  $A1C8  CF                         RETURN
 >$A1C9  3C                         PUSH_quick   ; inline operand = 12
  $A1CA  E9 47 A0 02                CALL_abs_imm1          $A047 (place_officer_random) {bytecode}, $02
  $A1CE  CF                         RETURN

; ============================================================
; sub $A1CF   (frame_off=-2, body @ $A1D4)
; ============================================================
  $A1D4  0C                         LOADL_quick   ; inline operand = 12
  $A1D5  B0                         DEREF
  $A1D6  2B                         STORE_quick   ; inline operand = 11
  $A1D7  3B                         PUSH_quick   ; inline operand = 11
  $A1D8  8E 7B BC                   PUSH_imm2              $BC7B
  $A1DB  8E E2 00                   PUSH_imm2              $00E2
  $A1DE  62                         PUSH_qimm   ; inline operand = 2
  $A1DF  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $A1E3  3C                         PUSH_quick   ; inline operand = 12
  $A1E4  E9 A9 A1 02                CALL_abs_imm1          $A1A9 (deploy_officer_smart) {bytecode}, $02
  $A1E8  AC 24 90                   CALL_abs               $9024 (draw_action_prompt) {native}
  $A1EB  8E 6A BA                   PUSH_imm2              $BA6A (msg_c2hasarrivedwithreinforce_ments)
  $A1EE  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
  $A1F2  3B                         PUSH_quick   ; inline operand = 11
  $A1F3  61                         PUSH_qimm   ; inline operand = 1
  $A1F4  E9 23 8F 04                CALL_abs_imm1          $8F23 (draw_char_at) {native}, $04
  $A1F8  AC 66 8F                   CALL_abs               $8F66 (draw_prompt_2x) {native}
  $A1FB  CF                         RETURN

; ============================================================
; sub $A1FC   (frame_off=-8, body @ $A201)
; ============================================================
  $A201  61                         PUSH_qimm   ; inline operand = 1
  $A202  E9 2E 88 02                CALL_abs_imm1          $882E (find_side_free_officer) {native}, $02
  $A206  28                         STORE_quick   ; inline operand = 8
  $A207  D8 0F A2                   JUMPF_abs              $A20F
  $A20A  38                         PUSH_quick   ; inline operand = 8
  $A20B  E9 A9 A1 02                CALL_abs_imm1          $A1A9 (deploy_officer_smart) {bytecode}, $02
 >$A20F  61                         PUSH_qimm   ; inline operand = 1
  $A210  61                         PUSH_qimm   ; inline operand = 1
  $A211  8E 4A AC                   PUSH_imm2              $AC4A
  $A214  8E F0 00                   PUSH_imm2              $00F0
  $A217  62                         PUSH_qimm   ; inline operand = 2
  $A218  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
  $A21C  B3                         PUSHL
  $A21D  8E A9 AB                   PUSH_imm2              $ABA9
  $A220  8E F0 00                   PUSH_imm2              $00F0
  $A223  62                         PUSH_qimm   ; inline operand = 2
  $A224  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $A228  8A 47 79                   LOADL_imm2             $7947 (officer_list_buf)
  $A22B  D6 57 A2                   JUMP_abs               $A257
 >$A22E  3A                         PUSH_quick   ; inline operand = 10
  $A22F  8E D6 AC                   PUSH_imm2              $ACD6
  $A232  8E F0 00                   PUSH_imm2              $00F0
  $A235  62                         PUSH_qimm   ; inline operand = 2
  $A236  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $A23A  29                         STORE_quick   ; inline operand = 9
  $A23B  09                         LOADL_quick   ; inline operand = 9
  $A23C  18                         LOADR_quick   ; inline operand = 8
  $A23D  C1                         CMPNE
  $A23E  D8 55 A2                   JUMPF_abs              $A255
  $A241  08                         LOADL_quick   ; inline operand = 8
  $A242  D8 50 A2                   JUMPF_abs              $A250
  $A245  61                         PUSH_qimm   ; inline operand = 1
  $A246  38                         PUSH_quick   ; inline operand = 8
  $A247  3A                         PUSH_quick   ; inline operand = 10
  $A248  39                         PUSH_quick   ; inline operand = 9
  $A249  E9 B7 A0 08                CALL_abs_imm1          $A0B7 (try_deploy_adjacent) {bytecode}, $08
  $A24D  D7 55 A2                   JUMPT_abs              $A255
 >$A250  39                         PUSH_quick   ; inline operand = 9
  $A251  E9 A9 A1 02                CALL_abs_imm1          $A1A9 (deploy_officer_smart) {bytecode}, $02
 >$A255  0B                         LOADL_quick   ; inline operand = 11
  $A256  72                         ADD_qimm   ; inline operand = 2
 >$A257  2B                         STORE_quick   ; inline operand = 11
  $A258  0B                         LOADL_quick   ; inline operand = 11
  $A259  B0                         DEREF
  $A25A  2A                         STORE_quick   ; inline operand = 10
  $A25B  D7 2E A2                   JUMPT_abs              $A22E
  $A25E  CF                         RETURN

; ============================================================
; sub $A25F   (frame_off=-12, body @ $A264)
; ============================================================
  $A264  40                         LOADL_qimm   ; inline operand = 0
  $A265  29                         STORE_quick   ; inline operand = 9
  $A266  40                         LOADL_qimm   ; inline operand = 0
  $A267  2A                         STORE_quick   ; inline operand = 10
 >$A268  40                         LOADL_qimm   ; inline operand = 0
  $A269  2B                         STORE_quick   ; inline operand = 11
 >$A26A  0A                         LOADL_quick   ; inline operand = 10
  $A26B  5E                         LOADR_qimm   ; inline operand = 14
  $A26C  B5                         MULT
  $A26D  1B                         LOADR_quick   ; inline operand = 11
  $A26E  BB                         ADD
  $A26F  8C 94 7C                   LOADR_imm2             $7C94 (cell_owner_grid)
  $A272  BB                         ADD
  $A273  D3                         BYTE_DEREF
  $A274  1C                         LOADR_quick   ; inline operand = 12
  $A275  C0                         CMPEQ
  $A276  D8 9E A2                   JUMPF_abs              $A29E
  $A279  3A                         PUSH_quick   ; inline operand = 10
  $A27A  3B                         PUSH_quick   ; inline operand = 11
  $A27B  E9 2F 98 04                CALL_abs_imm1          $982F (cell_free) {native}, $04
  $A27F  D8 9E A2                   JUMPF_abs              $A29E
  $A282  3A                         PUSH_quick   ; inline operand = 10
  $A283  3B                         PUSH_quick   ; inline operand = 11
  $A284  E9 17 A1 04                CALL_abs_imm1          $A117 (score_cell_neighbors) {bytecode}, $04
  $A288  B3                         PUSHL
  $A289  3A                         PUSH_quick   ; inline operand = 10
  $A28A  3B                         PUSH_quick   ; inline operand = 11
  $A28B  E9 88 89 04                CALL_abs_imm1          $8988 (terrain_move_cost) {native}, $04
  $A28F  B4                         POPR
  $A290  BB                         ADD
  $A291  28                         STORE_quick   ; inline operand = 8
  $A292  08                         LOADL_quick   ; inline operand = 8
  $A293  19                         LOADR_quick   ; inline operand = 9
  $A294  C8                         UCMPGT
  $A295  D8 9E A2                   JUMPF_abs              $A29E
  $A298  08                         LOADL_quick   ; inline operand = 8
  $A299  29                         STORE_quick   ; inline operand = 9
  $A29A  0B                         LOADL_quick   ; inline operand = 11
  $A29B  27                         STORE_quick   ; inline operand = 7
  $A29C  0A                         LOADL_quick   ; inline operand = 10
  $A29D  26                         STORE_quick   ; inline operand = 6
 >$A29E  0B                         LOADL_quick   ; inline operand = 11
  $A29F  D0                         INC
  $A2A0  2B                         STORE_quick   ; inline operand = 11
  $A2A1  0B                         LOADL_quick   ; inline operand = 11
  $A2A2  5E                         LOADR_qimm   ; inline operand = 14
  $A2A3  C6                         UCMPLT
  $A2A4  D7 6A A2                   JUMPT_abs              $A26A
  $A2A7  0A                         LOADL_quick   ; inline operand = 10
  $A2A8  D0                         INC
  $A2A9  2A                         STORE_quick   ; inline operand = 10
  $A2AA  0A                         LOADL_quick   ; inline operand = 10
  $A2AB  5C                         LOADR_qimm   ; inline operand = 12
  $A2AC  C6                         UCMPLT
  $A2AD  D7 68 A2                   JUMPT_abs              $A268
  $A2B0  07                         LOADL_quick   ; inline operand = 7
  $A2B1  A8 26 7F                   STORE_abs              $7F26 (cur_cell_x)
  $A2B4  06                         LOADL_quick   ; inline operand = 6
  $A2B5  A8 28 7F                   STORE_abs              $7F28 (cur_cell_y)
  $A2B8  CF                         RETURN

; ============================================================
; sub $A2B9   (frame_off=-8, body @ $A2BE)
; ============================================================
  $A2BE  60                         PUSH_qimm   ; inline operand = 0
  $A2BF  E9 2E 88 02                CALL_abs_imm1          $882E (find_side_free_officer) {native}, $02
  $A2C3  29                         STORE_quick   ; inline operand = 9
  $A2C4  D8 D5 A2                   JUMPF_abs              $A2D5
  $A2C7  A4 68 7A                   LOADL_abs              $7A68 (side0_officer)
  $A2CA  D3                         BYTE_DEREF
  $A2CB  B3                         PUSHL
  $A2CC  E9 5F A2 02                CALL_abs_imm1          $A25F (find_best_zone_cell) {bytecode}, $02
  $A2D0  39                         PUSH_quick   ; inline operand = 9
  $A2D1  E9 79 85 02                CALL_abs_imm1          $8579 (place_unit_cursor) {native}, $02
 >$A2D5  61                         PUSH_qimm   ; inline operand = 1
  $A2D6  60                         PUSH_qimm   ; inline operand = 0
  $A2D7  8E 4A AC                   PUSH_imm2              $AC4A
  $A2DA  8E F0 00                   PUSH_imm2              $00F0
  $A2DD  62                         PUSH_qimm   ; inline operand = 2
  $A2DE  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
  $A2E2  8A 47 79                   LOADL_imm2             $7947 (officer_list_buf)
  $A2E5  D6 11 A3                   JUMP_abs               $A311
 >$A2E8  3B                         PUSH_quick   ; inline operand = 11
  $A2E9  8E D6 AC                   PUSH_imm2              $ACD6
  $A2EC  8E F0 00                   PUSH_imm2              $00F0
  $A2EF  62                         PUSH_qimm   ; inline operand = 2
  $A2F0  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $A2F4  28                         STORE_quick   ; inline operand = 8
  $A2F5  08                         LOADL_quick   ; inline operand = 8
  $A2F6  19                         LOADR_quick   ; inline operand = 9
  $A2F7  C1                         CMPNE
  $A2F8  D8 0F A3                   JUMPF_abs              $A30F
  $A2FB  09                         LOADL_quick   ; inline operand = 9
  $A2FC  D8 0A A3                   JUMPF_abs              $A30A
  $A2FF  60                         PUSH_qimm   ; inline operand = 0
  $A300  39                         PUSH_quick   ; inline operand = 9
  $A301  3B                         PUSH_quick   ; inline operand = 11
  $A302  38                         PUSH_quick   ; inline operand = 8
  $A303  E9 B7 A0 08                CALL_abs_imm1          $A0B7 (try_deploy_adjacent) {bytecode}, $08
  $A307  D7 0F A3                   JUMPT_abs              $A30F
 >$A30A  38                         PUSH_quick   ; inline operand = 8
  $A30B  E9 47 A0 02                CALL_abs_imm1          $A047 (place_officer_random) {bytecode}, $02
 >$A30F  0A                         LOADL_quick   ; inline operand = 10
  $A310  72                         ADD_qimm   ; inline operand = 2
 >$A311  2A                         STORE_quick   ; inline operand = 10
  $A312  0A                         LOADL_quick   ; inline operand = 10
  $A313  B0                         DEREF
  $A314  2B                         STORE_quick   ; inline operand = 11
  $A315  D7 E8 A2                   JUMPT_abs              $A2E8
  $A318  CF                         RETURN

; ============================================================
; sub $A319   (frame_off=-4, body @ $A31E)
; ============================================================
  $A31E  40                         LOADL_qimm   ; inline operand = 0
  $A31F  2A                         STORE_quick   ; inline operand = 10
 >$A320  40                         LOADL_qimm   ; inline operand = 0
  $A321  2B                         STORE_quick   ; inline operand = 11
 >$A322  3A                         PUSH_quick   ; inline operand = 10
  $A323  3B                         PUSH_quick   ; inline operand = 11
  $A324  E9 DC 92 04                CALL_abs_imm1          $92DC (draw_cell_terrain) {native}, $04
  $A328  0B                         LOADL_quick   ; inline operand = 11
  $A329  D0                         INC
  $A32A  2B                         STORE_quick   ; inline operand = 11
  $A32B  0B                         LOADL_quick   ; inline operand = 11
  $A32C  5E                         LOADR_qimm   ; inline operand = 14
  $A32D  C6                         UCMPLT
  $A32E  D7 22 A3                   JUMPT_abs              $A322
  $A331  0A                         LOADL_quick   ; inline operand = 10
  $A332  D0                         INC
  $A333  2A                         STORE_quick   ; inline operand = 10
  $A334  0A                         LOADL_quick   ; inline operand = 10
  $A335  5C                         LOADR_qimm   ; inline operand = 12
  $A336  C6                         UCMPLT
  $A337  D7 20 A3                   JUMPT_abs              $A320
  $A33A  CF                         RETURN

; ============================================================
; sub $A33B   (frame_off=-155, body @ $A340)
; ============================================================
  $A340  62                         PUSH_qimm   ; inline operand = 2
  $A341  DE 6D FF                   LEAL_far               $FF6D
  $A344  B3                         PUSHL
  $A345  A4 6A 7A                   LOADL_abs              $7A6A (side1_officer)
  $A348  D3                         BYTE_DEREF
  $A349  D2                         LSHIFT1
  $A34A  8C F2 92                   LOADR_imm2             $92F2
  $A34D  BB                         ADD
  $A34E  B3                         PUSHL
  $A34F  8E F5 00                   PUSH_imm2              $00F5
  $A352  61                         PUSH_qimm   ; inline operand = 1
  $A353  E9 DC F2 0A                CALL_abs_imm1          $F2DC (memcpy_banked) {native}, $0A
  $A357  8E 91 00                   PUSH_imm2              $0091
  $A35A  DE 6F FF                   LEAL_far               $FF6F
  $A35D  B3                         PUSHL
  $A35E  88 6D FF                   PUSH_far               $FF6D
  $A361  8E F5 00                   PUSH_imm2              $00F5
  $A364  61                         PUSH_qimm   ; inline operand = 1
  $A365  E9 DC F2 0A                CALL_abs_imm1          $F2DC (memcpy_banked) {native}, $0A
  $A369  DE 6F FF                   LEAL_far               $FF6F
  $A36C  86 6B FF                   STORE_far              $FF6B
  $A36F  8A 94 7C                   LOADL_imm2             $7C94 (cell_owner_grid)
  $A372  86 69 FF                   STORE_far              $FF69
  $A375  40                         LOADL_qimm   ; inline operand = 0
  $A376  86 65 FF                   STORE_far              $FF65
 >$A379  82 65 FF                   LOADL_far              $FF65
  $A37C  8C A8 00                   LOADR_imm2             $00A8
  $A37F  C2                         SCMPLT
  $A380  D8 BD A3                   JUMPF_abs              $A3BD
  $A383  82 6B FF                   LOADL_far              $FF6B
  $A386  D0                         INC
  $A387  86 6B FF                   STORE_far              $FF6B
  $A38A  D1                         DEC
  $A38B  D3                         BYTE_DEREF
  $A38C  A2 68 FF                   BYTE_STORE_far         $FF68
  $A38F  82 6B FF                   LOADL_far              $FF6B
  $A392  D0                         INC
  $A393  86 6B FF                   STORE_far              $FF6B
  $A396  D1                         DEC
  $A397  D3                         BYTE_DEREF
  $A398  A2 67 FF                   BYTE_STORE_far         $FF67
 >$A39B  A0 67 FF                   BYTE_LOADL_far         $FF67
  $A39E  D1                         DEC
  $A39F  A2 67 FF                   BYTE_STORE_far         $FF67
  $A3A2  D0                         INC
  $A3A3  D8 79 A3                   JUMPF_abs              $A379
  $A3A6  82 69 FF                   LOADL_far              $FF69
  $A3A9  D0                         INC
  $A3AA  86 69 FF                   STORE_far              $FF69
  $A3AD  D1                         DEC
  $A3AE  B3                         PUSHL
  $A3AF  A0 68 FF                   BYTE_LOADL_far         $FF68
  $A3B2  D4                         BYTE_POPSTORE
  $A3B3  82 65 FF                   LOADL_far              $FF65
  $A3B6  D0                         INC
  $A3B7  86 65 FF                   STORE_far              $FF65
  $A3BA  D6 9B A3                   JUMP_abs               $A39B
 >$A3BD  CF                         RETURN

; ============================================================
; sub $A3BE   (frame_off=-6, body @ $A3C3)
; ============================================================
  $A3C3  AC 10 D1                   CALL_abs               $D110 (get_scenario) {bytecode}
  $A3C6  29                         STORE_quick   ; inline operand = 9
  $A3C7  40                         LOADL_qimm   ; inline operand = 0
  $A3C8  2B                         STORE_quick   ; inline operand = 11
  $A3C9  8A 9C 7A                   LOADL_imm2             $7A9C (terrain_grid)
  $A3CC  2A                         STORE_quick   ; inline operand = 10
  $A3CD  D6 E5 A3                   JUMP_abs               $A3E5
 >$A3D0  3A                         PUSH_quick   ; inline operand = 10
  $A3D1  0A                         LOADL_quick   ; inline operand = 10
  $A3D2  D3                         BYTE_DEREF
  $A3D3  D2                         LSHIFT1
  $A3D4  D2                         LSHIFT1
  $A3D5  19                         LOADR_quick   ; inline operand = 9
  $A3D6  BB                         ADD
  $A3D7  8C 94 BA                   LOADR_imm2             $BA94
  $A3DA  BB                         ADD
  $A3DB  D3                         BYTE_DEREF
  $A3DC  D4                         BYTE_POPSTORE
  $A3DD  0B                         LOADL_quick   ; inline operand = 11
  $A3DE  D0                         INC
  $A3DF  2B                         STORE_quick   ; inline operand = 11
  $A3E0  D1                         DEC
  $A3E1  0A                         LOADL_quick   ; inline operand = 10
  $A3E2  D0                         INC
  $A3E3  2A                         STORE_quick   ; inline operand = 10
  $A3E4  D1                         DEC
 >$A3E5  0B                         LOADL_quick   ; inline operand = 11
  $A3E6  8C A8 00                   LOADR_imm2             $00A8
  $A3E9  C6                         UCMPLT
  $A3EA  D7 D0 A3                   JUMPT_abs              $A3D0
  $A3ED  8A 87 00                   LOADL_imm2             $0087
  $A3F0  A9 3C 7F                   BYTE_STORE_abs         $7F3C (ai_scratch_0)
  $A3F3  8A DE 00                   LOADL_imm2             $00DE
  $A3F6  A9 40 7F                   BYTE_STORE_abs         $7F40 (ai_scratch_4)
  $A3F9  8A 88 00                   LOADL_imm2             $0088
  $A3FC  A9 3D 7F                   BYTE_STORE_abs         $7F3D (ai_scratch_1)
  $A3FF  89 1E                      BYTE_LOADL_imm1        +30
  $A401  A9 41 7F                   BYTE_STORE_abs         $7F41 (ai_scratch_5)
  $A404  8A 89 00                   LOADL_imm2             $0089
  $A407  A9 3E 7F                   BYTE_STORE_abs         $7F3E (ai_scratch_2)
  $A40A  8A DE 00                   LOADL_imm2             $00DE
  $A40D  A9 42 7F                   BYTE_STORE_abs         $7F42 (ai_scratch_6)
  $A410  8A 8A 00                   LOADL_imm2             $008A
  $A413  A9 3F 7F                   BYTE_STORE_abs         $7F3F (ai_scratch_3)
  $A416  89 1E                      BYTE_LOADL_imm1        +30
  $A418  A9 43 7F                   BYTE_STORE_abs         $7F43 (ai_scratch_7)
  $A41B  CF                         RETURN

; ============================================================
; sub $A41C   (frame_off=-90, body @ $A421)
; ============================================================
  $A421  8D 54                      BYTE_PUSH_imm1         +84
  $A423  DE AC FF                   LEAL_far               $FFAC
  $A426  B3                         PUSHL
  $A427  A4 6A 7A                   LOADL_abs              $7A6A (side1_officer)
  $A42A  D3                         BYTE_DEREF
  $A42B  8B 54                      BYTE_LOADR_imm1        +84
  $A42D  B5                         MULT
  $A42E  8C 04 80                   LOADR_imm2             $8004
  $A431  BB                         ADD
  $A432  B3                         PUSHL
  $A433  8E F6 00                   PUSH_imm2              $00F6
  $A436  61                         PUSH_qimm   ; inline operand = 1
  $A437  E9 DC F2 0A                CALL_abs_imm1          $F2DC (memcpy_banked) {native}, $0A
  $A43B  40                         LOADL_qimm   ; inline operand = 0
  $A43C  85 A6                      STORE_near             $A6
  $A43E  DE AC FF                   LEAL_far               $FFAC
  $A441  85 AA                      STORE_near             $AA
  $A443  8A 9C 7A                   LOADL_imm2             $7A9C (terrain_grid)
  $A446  85 A8                      STORE_near             $A8
  $A448  D6 71 A4                   JUMP_abs               $A471
 >$A44B  81 A8                      LOADL_near             $A8
  $A44D  D0                         INC
  $A44E  85 A8                      STORE_near             $A8
  $A450  D1                         DEC
  $A451  B3                         PUSHL
  $A452  81 AA                      LOADL_near             $AA
  $A454  D3                         BYTE_DEREF
  $A455  54                         LOADR_qimm   ; inline operand = 4
  $A456  BE                         URSHIFT
  $A457  D4                         BYTE_POPSTORE
  $A458  81 A8                      LOADL_near             $A8
  $A45A  D0                         INC
  $A45B  85 A8                      STORE_near             $A8
  $A45D  D1                         DEC
  $A45E  B3                         PUSHL
  $A45F  81 AA                      LOADL_near             $AA
  $A461  D3                         BYTE_DEREF
  $A462  5F                         LOADR_qimm   ; inline operand = 15
  $A463  DA                         AND
  $A464  D4                         BYTE_POPSTORE
  $A465  81 A6                      LOADL_near             $A6
  $A467  D0                         INC
  $A468  85 A6                      STORE_near             $A6
  $A46A  D1                         DEC
  $A46B  81 AA                      LOADL_near             $AA
  $A46D  D0                         INC
  $A46E  85 AA                      STORE_near             $AA
  $A470  D1                         DEC
 >$A471  81 A6                      LOADL_near             $A6
  $A473  8B 54                      BYTE_LOADR_imm1        +84
  $A475  C2                         SCMPLT
  $A476  D7 4B A4                   JUMPT_abs              $A44B
  $A479  CF                         RETURN

; ============================================================
; sub $A47A   (frame_off=+0, body @ $A47F)
; ============================================================
  $A47F  AC 1C A4                   CALL_abs               $A41C (load_terrain_bank246) {bytecode}
  $A482  AC BE A3                   CALL_abs               $A3BE (load_terrain_scenario) {bytecode}
  $A485  AC 3B A3                   CALL_abs               $A33B (load_zone_grid) {bytecode}
  $A488  CF                         RETURN

; ============================================================
; sub $A489   (frame_off=-5, body @ $A48E)
; ============================================================
  $A48E  A4 68 7A                   LOADL_abs              $7A68 (side0_officer)
  $A491  72                         ADD_qimm   ; inline operand = 2
  $A492  D3                         BYTE_DEREF
  $A493  5D                         LOADR_qimm   ; inline operand = 13
  $A494  B8                         UDIV
  $A495  73                         ADD_qimm   ; inline operand = 3
  $A496  A2 FB FF                   BYTE_STORE_far         $FFFB
  $A499  8A ED 77                   LOADL_imm2             $77ED
  $A49C  D6 BD A4                   JUMP_abs               $A4BD
 >$A49F  0B                         LOADL_quick   ; inline operand = 11
  $A4A0  73                         ADD_qimm   ; inline operand = 3
  $A4A1  B3                         PUSHL
  $A4A2  61                         PUSH_qimm   ; inline operand = 1
  $A4A3  3A                         PUSH_quick   ; inline operand = 10
  $A4A4  E9 16 8A 04                CALL_abs_imm1          $8A16 (officer_stat) {native}, $04
  $A4A8  8B 3C                      BYTE_LOADR_imm1        +60
  $A4AA  C9                         UCMPGE
  $A4AB  D8 B4 A4                   JUMPF_abs              $A4B4
  $A4AE  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $A4B1  D6 B5 A4                   JUMP_abs               $A4B5
 >$A4B4  40                         LOADL_qimm   ; inline operand = 0
 >$A4B5  D4                         BYTE_POPSTORE
  $A4B6  0B                         LOADL_quick   ; inline operand = 11
  $A4B7  74                         ADD_qimm   ; inline operand = 4
  $A4B8  B3                         PUSHL
  $A4B9  40                         LOADL_qimm   ; inline operand = 0
  $A4BA  D4                         BYTE_POPSTORE
  $A4BB  0B                         LOADL_quick   ; inline operand = 11
  $A4BC  77                         ADD_qimm   ; inline operand = 7
 >$A4BD  2B                         STORE_quick   ; inline operand = 11
  $A4BE  0B                         LOADL_quick   ; inline operand = 11
  $A4BF  B0                         DEREF
  $A4C0  2A                         STORE_quick   ; inline operand = 10
  $A4C1  D7 9F A4                   JUMPT_abs              $A49F
  $A4C4  A4 6A 7A                   LOADL_abs              $7A6A (side1_officer)
  $A4C7  72                         ADD_qimm   ; inline operand = 2
  $A4C8  D3                         BYTE_DEREF
  $A4C9  5C                         LOADR_qimm   ; inline operand = 12
  $A4CA  B8                         UDIV
  $A4CB  72                         ADD_qimm   ; inline operand = 2
  $A4CC  A2 FB FF                   BYTE_STORE_far         $FFFB
  $A4CF  D6 EE A4                   JUMP_abs               $A4EE
 >$A4D2  0B                         LOADL_quick   ; inline operand = 11
  $A4D3  73                         ADD_qimm   ; inline operand = 3
  $A4D4  B3                         PUSHL
  $A4D5  61                         PUSH_qimm   ; inline operand = 1
  $A4D6  3A                         PUSH_quick   ; inline operand = 10
  $A4D7  E9 16 8A 04                CALL_abs_imm1          $8A16 (officer_stat) {native}, $04
  $A4DB  8B 3C                      BYTE_LOADR_imm1        +60
  $A4DD  C9                         UCMPGE
  $A4DE  D8 E7 A4                   JUMPF_abs              $A4E7
  $A4E1  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $A4E4  D6 E8 A4                   JUMP_abs               $A4E8
 >$A4E7  40                         LOADL_qimm   ; inline operand = 0
 >$A4E8  D4                         BYTE_POPSTORE
  $A4E9  0B                         LOADL_quick   ; inline operand = 11
  $A4EA  74                         ADD_qimm   ; inline operand = 4
  $A4EB  B3                         PUSHL
  $A4EC  40                         LOADL_qimm   ; inline operand = 0
  $A4ED  D4                         BYTE_POPSTORE
 >$A4EE  0B                         LOADL_quick   ; inline operand = 11
  $A4EF  77                         ADD_qimm   ; inline operand = 7
  $A4F0  2B                         STORE_quick   ; inline operand = 11
  $A4F1  0B                         LOADL_quick   ; inline operand = 11
  $A4F2  B0                         DEREF
  $A4F3  2A                         STORE_quick   ; inline operand = 10
  $A4F4  D7 D2 A4                   JUMPT_abs              $A4D2
  $A4F7  CF                         RETURN

; ============================================================
; sub $A4F8   (frame_off=+0, body @ $A4FD)
; ============================================================
  $A4FD  A5 41 7A                   BYTE_LOADL_abs         $7A41 (msgbox_overlay_active)
  $A500  D8 1C A5                   JUMPF_abs              $A51C
  $A503  61                         PUSH_qimm   ; inline operand = 1
  $A504  60                         PUSH_qimm   ; inline operand = 0
  $A505  61                         PUSH_qimm   ; inline operand = 1
  $A506  E9 3F EE 06                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $06
  $A50A  40                         LOADL_qimm   ; inline operand = 0
  $A50B  A9 41 7A                   BYTE_STORE_abs         $7A41 (msgbox_overlay_active)
  $A50E  AA 42 7A                   PUSH_abs               $7A42 (saved_sprite_handle)
  $A511  8E 9B A7                   PUSH_imm2              $A79B
  $A514  8E F0 00                   PUSH_imm2              $00F0
  $A517  62                         PUSH_qimm   ; inline operand = 2
  $A518  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
 >$A51C  8E C0 00                   PUSH_imm2              $00C0
  $A51F  8E 7C A7                   PUSH_imm2              $A77C
  $A522  8E F0 00                   PUSH_imm2              $00F0
  $A525  62                         PUSH_qimm   ; inline operand = 2
  $A526  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $A52A  A8 78 7A                   STORE_abs              $7A78 (deploy_sprite_chr)
  $A52D  A4 78 7A                   LOADL_abs              $7A78 (deploy_sprite_chr)
  $A530  90 C0 00                   ADD_imm2               $00C0
  $A533  A8 2E 7F                   STORE_abs              $7F2E (battle_sprite_h0)
  $A536  A4 2E 7F                   LOADL_abs              $7F2E (battle_sprite_h0)
  $A539  90 C0 00                   ADD_imm2               $00C0
  $A53C  A8 30 7F                   STORE_abs              $7F30 (battle_sprite_h1)
  $A53F  A4 30 7F                   LOADL_abs              $7F30 (battle_sprite_h1)
  $A542  90 84 00                   ADD_imm2               $0084
  $A545  A8 32 7F                   STORE_abs              $7F32 (battle_sprite_h2)
  $A548  A4 32 7F                   LOADL_abs              $7F32 (battle_sprite_h2)
  $A54B  90 84 00                   ADD_imm2               $0084
  $A54E  A8 34 7F                   STORE_abs              $7F34 (battle_sprite_h3)
  $A551  A4 34 7F                   LOADL_abs              $7F34 (battle_sprite_h3)
  $A554  90 C0 00                   ADD_imm2               $00C0
  $A557  A8 36 7F                   STORE_abs              $7F36 (battle_sprite_h4)
  $A55A  40                         LOADL_qimm   ; inline operand = 0
  $A55B  A8 3A 7F                   STORE_abs              $7F3A (cursor_shown)
  $A55E  A8 38 7F                   STORE_abs              $7F38 (cmd_window_open)
  $A561  41                         LOADL_qimm   ; inline operand = 1
  $A562  A8 96 7A                   STORE_abs              $7A96 (msg_win_x)
  $A565  A8 2A 7F                   STORE_abs              $7F2A (deploy_win_x)
  $A568  42                         LOADL_qimm   ; inline operand = 2
  $A569  A8 2C 7F                   STORE_abs              $7F2C (deploy_win_y)
  $A56C  89 12                      BYTE_LOADL_imm1        +18
  $A56E  A8 94 7A                   STORE_abs              $7A94 (msg_win_y)
  $A571  CF                         RETURN

; ============================================================
; sub $A572   (frame_off=-2, body @ $A577)
; ============================================================
  $A577  AC 89 A4                   CALL_abs               $A489 (init_officer_battle) {bytecode}
  $A57A  AC 7A A4                   CALL_abs               $A47A (load_battle_map) {bytecode}
  $A57D  60                         PUSH_qimm   ; inline operand = 0
  $A57E  8E A8 00                   PUSH_imm2              $00A8
  $A581  8E 44 7B                   PUSH_imm2              $7B44 (cell_flags2)
  $A584  E9 5C DD 06                CALL_abs_imm1          $DD5C {native}, $06
  $A588  60                         PUSH_qimm   ; inline operand = 0
  $A589  8E A8 00                   PUSH_imm2              $00A8
  $A58C  8E EC 7B                   PUSH_imm2              $7BEC (cell_flags)
  $A58F  E9 5C DD 06                CALL_abs_imm1          $DD5C {native}, $06
  $A593  AC F8 A4                   CALL_abs               $A4F8 (alloc_battle_buffers) {bytecode}
  $A596  AC F2 D6                   CALL_abs               $D6F2 (fade_out) {bytecode}
  $A599  AC 29 D6                   CALL_abs               $D629 (clear_nametable) {bytecode}
  $A59C  AC 19 A3                   CALL_abs               $A319 (draw_battle_map) {bytecode}
  $A59F  8A FF 00                   LOADL_imm2             $00FF
  $A5A2  A9 DD 77                   BYTE_STORE_abs         $77DD (battle_result)
  $A5A5  8A FF 00                   LOADL_imm2             $00FF
  $A5A8  A9 DC 77                   BYTE_STORE_abs         $77DC (battle_winner)
  $A5AB  8A FF 00                   LOADL_imm2             $00FF
  $A5AE  A8 98 7A                   STORE_abs              $7A98 (ai_strategy)
  $A5B1  40                         LOADL_qimm   ; inline operand = 0
  $A5B2  A9 DE 77                   BYTE_STORE_abs         $77DE (battle_turn)
  $A5B5  45                         LOADL_qimm   ; inline operand = 5
  $A5B6  A8 20 7F                   STORE_abs              $7F20 (ai_action_cat)
  $A5B9  AC 61 8E                   CALL_abs               $8E61 (reroll_ai_action) {native}
  $A5BC  62                         PUSH_qimm   ; inline operand = 2
  $A5BD  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $A5C1  A8 1C 7F                   STORE_abs              $7F1C (fire_mode)
  $A5C4  40                         LOADL_qimm   ; inline operand = 0
  $A5C5  2B                         STORE_quick   ; inline operand = 11
 >$A5C6  0B                         LOADL_quick   ; inline operand = 11
  $A5C7  D2                         LSHIFT1
  $A5C8  8C FE 7E                   LOADR_imm2             $7EFE (dir_order)
  $A5CB  BB                         ADD
  $A5CC  B3                         PUSHL
  $A5CD  0B                         LOADL_quick   ; inline operand = 11
  $A5CE  D0                         INC
  $A5CF  B1                         POPSTORE
  $A5D0  0B                         LOADL_quick   ; inline operand = 11
  $A5D1  D0                         INC
  $A5D2  2B                         STORE_quick   ; inline operand = 11
  $A5D3  0B                         LOADL_quick   ; inline operand = 11
  $A5D4  56                         LOADR_qimm   ; inline operand = 6
  $A5D5  C6                         UCMPLT
  $A5D6  D7 C6 A5                   JUMPT_abs              $A5C6
  $A5D9  CF                         RETURN

; ============================================================
; sub $A5DA   (frame_off=-5, body @ $A5DF)
; ============================================================
  $A5DF  A4 76 7A                   LOADL_abs              $7A76 (reinforce_list)
  $A5E2  D6 1B A6                   JUMP_abs               $A61B
 >$A5E5  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $A5E8  8B 18                      BYTE_LOADR_imm1        +24
  $A5EA  B5                         MULT
  $A5EB  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $A5EE  BB                         ADD
  $A5EF  85 FB                      STORE_near             $FB
  $A5F1  81 FB                      LOADL_near             $FB
  $A5F3  8F 16                      BYTE_ADD_imm1          +22
  $A5F5  B0                         DEREF
  $A5F6  D8 19 A6                   JUMPF_abs              $A619
  $A5F9  AA 92 7A                   PUSH_abs               $7A92 (cur_roster_node)
  $A5FC  87 FB                      PUSH_near              $FB
  $A5FE  E9 4B 96 04                CALL_abs_imm1          $964B (can_reinforce) {native}, $04
  $A602  D8 19 A6                   JUMPF_abs              $A619
  $A605  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $A608  B3                         PUSHL
  $A609  AA 92 7A                   PUSH_abs               $7A92 (cur_roster_node)
  $A60C  8E 8F B1                   PUSH_imm2              $B18F
  $A60F  8E E2 00                   PUSH_imm2              $00E2
  $A612  62                         PUSH_qimm   ; inline operand = 2
  $A613  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
  $A617  41                         LOADL_qimm   ; inline operand = 1
  $A618  CF                         RETURN
 >$A619  0B                         LOADL_quick   ; inline operand = 11
  $A61A  D0                         INC
 >$A61B  2B                         STORE_quick   ; inline operand = 11
  $A61C  0B                         LOADL_quick   ; inline operand = 11
  $A61D  D3                         BYTE_DEREF
  $A61E  A2 FD FF                   BYTE_STORE_far         $FFFD
  $A621  8C FF 00                   LOADR_imm2             $00FF
  $A624  C1                         CMPNE
  $A625  D7 E5 A5                   JUMPT_abs              $A5E5
  $A628  A4 76 7A                   LOADL_abs              $7A76 (reinforce_list)
  $A62B  D6 52 A6                   JUMP_abs               $A652
 >$A62E  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $A631  8B 18                      BYTE_LOADR_imm1        +24
  $A633  B5                         MULT
  $A634  8C 50 73                   LOADR_imm2             $7350 (prefecture_alt)
  $A637  BB                         ADD
  $A638  B0                         DEREF
  $A639  D7 50 A6                   JUMPT_abs              $A650
  $A63C  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $A63F  B3                         PUSHL
  $A640  AA 92 7A                   PUSH_abs               $7A92 (cur_roster_node)
  $A643  8E 8F B1                   PUSH_imm2              $B18F
  $A646  8E E2 00                   PUSH_imm2              $00E2
  $A649  62                         PUSH_qimm   ; inline operand = 2
  $A64A  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
  $A64E  41                         LOADL_qimm   ; inline operand = 1
  $A64F  CF                         RETURN
 >$A650  0B                         LOADL_quick   ; inline operand = 11
  $A651  D0                         INC
 >$A652  2B                         STORE_quick   ; inline operand = 11
  $A653  0B                         LOADL_quick   ; inline operand = 11
  $A654  D3                         BYTE_DEREF
  $A655  A2 FD FF                   BYTE_STORE_far         $FFFD
  $A658  8C FF 00                   LOADR_imm2             $00FF
  $A65B  C1                         CMPNE
  $A65C  D7 2E A6                   JUMPT_abs              $A62E
  $A65F  40                         LOADL_qimm   ; inline operand = 0
  $A660  CF                         RETURN

; ============================================================
; sub $A661   (frame_off=-4, body @ $A666)
; ============================================================
  $A666  A5 8E 7A                   BYTE_LOADL_abs         $7A8E (work_cell_y)
  $A669  B3                         PUSHL
  $A66A  A5 8F 7A                   BYTE_LOADL_abs         $7A8F (work_cell_x)
  $A66D  B3                         PUSHL
  $A66E  E9 78 89 04                CALL_abs_imm1          $8978 (cell_terrain) {native}, $04
  $A672  58                         LOADR_qimm   ; inline operand = 8
  $A673  C1                         CMPNE
  $A674  D8 BA A6                   JUMPF_abs              $A6BA
  $A677  41                         LOADL_qimm   ; inline operand = 1
  $A678  2B                         STORE_quick   ; inline operand = 11
 >$A679  3B                         PUSH_quick   ; inline operand = 11
  $A67A  A5 8E 7A                   BYTE_LOADL_abs         $7A8E (work_cell_y)
  $A67D  B3                         PUSHL
  $A67E  A5 8F 7A                   BYTE_LOADL_abs         $7A8F (work_cell_x)
  $A681  B3                         PUSHL
  $A682  E9 D8 9B 06                CALL_abs_imm1          $9BD8 (move_cursor_dir) {native}, $06
  $A686  8C FF 00                   LOADR_imm2             $00FF
  $A689  C0                         CMPEQ
  $A68A  D7 B1 A6                   JUMPT_abs              $A6B1
  $A68D  AA 28 7F                   PUSH_abs               $7F28 (cur_cell_y)
  $A690  AA 26 7F                   PUSH_abs               $7F26 (cur_cell_x)
  $A693  E9 78 89 04                CALL_abs_imm1          $8978 (cell_terrain) {native}, $04
  $A697  58                         LOADR_qimm   ; inline operand = 8
  $A698  C1                         CMPNE
  $A699  D7 B1 A6                   JUMPT_abs              $A6B1
  $A69C  AA 28 7F                   PUSH_abs               $7F28 (cur_cell_y)
  $A69F  AA 26 7F                   PUSH_abs               $7F26 (cur_cell_x)
  $A6A2  E9 29 89 04                CALL_abs_imm1          $8929 (enemy_unit_at) {native}, $04
  $A6A6  2A                         STORE_quick   ; inline operand = 10
  $A6A7  D8 B1 A6                   JUMPF_abs              $A6B1
  $A6AA  3A                         PUSH_quick   ; inline operand = 10
  $A6AB  E9 9B B0 02                CALL_abs_imm1          $B09B (ai_melee) {bytecode}, $02
  $A6AF  41                         LOADL_qimm   ; inline operand = 1
  $A6B0  CF                         RETURN
 >$A6B1  0B                         LOADL_quick   ; inline operand = 11
  $A6B2  D0                         INC
  $A6B3  2B                         STORE_quick   ; inline operand = 11
  $A6B4  0B                         LOADL_quick   ; inline operand = 11
  $A6B5  56                         LOADR_qimm   ; inline operand = 6
  $A6B6  C7                         UCMPLE
  $A6B7  D7 79 A6                   JUMPT_abs              $A679
 >$A6BA  40                         LOADL_qimm   ; inline operand = 0
  $A6BB  CF                         RETURN

; ============================================================
; sub $A6BC   (frame_off=+0, body @ $A6C1)
; ============================================================
  $A6C1  0C                         LOADL_quick   ; inline operand = 12
  $A6C2  75                         ADD_qimm   ; inline operand = 5
  $A6C3  D3                         BYTE_DEREF
  $A6C4  A8 26 7F                   STORE_abs              $7F26 (cur_cell_x)
  $A6C7  0C                         LOADL_quick   ; inline operand = 12
  $A6C8  76                         ADD_qimm   ; inline operand = 6
  $A6C9  D3                         BYTE_DEREF
  $A6CA  A8 28 7F                   STORE_abs              $7F28 (cur_cell_y)
  $A6CD  AC 2E B6                   CALL_abs               $B62E (try_move_to_target) {bytecode}
  $A6D0  D8 D5 A6                   JUMPF_abs              $A6D5
  $A6D3  41                         LOADL_qimm   ; inline operand = 1
  $A6D4  CF                         RETURN
 >$A6D5  40                         LOADL_qimm   ; inline operand = 0
  $A6D6  CF                         RETURN

; ============================================================
; sub $A6D7   (frame_off=-2, body @ $A6DC)
; ============================================================
  $A6DC  41                         LOADL_qimm   ; inline operand = 1
  $A6DD  2B                         STORE_quick   ; inline operand = 11
 >$A6DE  3B                         PUSH_quick   ; inline operand = 11
  $A6DF  A5 8E 7A                   BYTE_LOADL_abs         $7A8E (work_cell_y)
  $A6E2  B3                         PUSHL
  $A6E3  A5 8F 7A                   BYTE_LOADL_abs         $7A8F (work_cell_x)
  $A6E6  B3                         PUSHL
  $A6E7  E9 46 89 06                CALL_abs_imm1          $8946 (enemy_in_dir) {native}, $06
  $A6EB  1C                         LOADR_quick   ; inline operand = 12
  $A6EC  C0                         CMPEQ
  $A6ED  D8 F7 A6                   JUMPF_abs              $A6F7
  $A6F0  3C                         PUSH_quick   ; inline operand = 12
  $A6F1  E9 9B B0 02                CALL_abs_imm1          $B09B (ai_melee) {bytecode}, $02
  $A6F5  41                         LOADL_qimm   ; inline operand = 1
  $A6F6  CF                         RETURN
 >$A6F7  0B                         LOADL_quick   ; inline operand = 11
  $A6F8  D0                         INC
  $A6F9  2B                         STORE_quick   ; inline operand = 11
  $A6FA  0B                         LOADL_quick   ; inline operand = 11
  $A6FB  56                         LOADR_qimm   ; inline operand = 6
  $A6FC  C7                         UCMPLE
  $A6FD  D7 DE A6                   JUMPT_abs              $A6DE
  $A700  40                         LOADL_qimm   ; inline operand = 0
  $A701  CF                         RETURN

; ============================================================
; sub $A702   (frame_off=-10, body @ $A707)
; ============================================================
  $A707  40                         LOADL_qimm   ; inline operand = 0
  $A708  2A                         STORE_quick   ; inline operand = 10
 >$A709  0A                         LOADL_quick   ; inline operand = 10
  $A70A  51                         LOADR_qimm   ; inline operand = 1
  $A70B  C0                         CMPEQ
  $A70C  D8 17 A7                   JUMPF_abs              $A717
  $A70F  AC EC AF                   CALL_abs               $AFEC (above_avg_troops) {bytecode}
  $A712  D7 17 A7                   JUMPT_abs              $A717
  $A715  40                         LOADL_qimm   ; inline operand = 0
  $A716  CF                         RETURN
 >$A717  AC E7 89                   CALL_abs               $89E7 (shuffle_dirs) {native}
  $A71A  40                         LOADL_qimm   ; inline operand = 0
  $A71B  29                         STORE_quick   ; inline operand = 9
 >$A71C  09                         LOADL_quick   ; inline operand = 9
  $A71D  D2                         LSHIFT1
  $A71E  8C FE 7E                   LOADR_imm2             $7EFE (dir_order)
  $A721  BB                         ADD
  $A722  B0                         DEREF
  $A723  B3                         PUSHL
  $A724  0C                         LOADL_quick   ; inline operand = 12
  $A725  76                         ADD_qimm   ; inline operand = 6
  $A726  D3                         BYTE_DEREF
  $A727  B3                         PUSHL
  $A728  0C                         LOADL_quick   ; inline operand = 12
  $A729  75                         ADD_qimm   ; inline operand = 5
  $A72A  D3                         BYTE_DEREF
  $A72B  B3                         PUSHL
  $A72C  E9 D8 9B 06                CALL_abs_imm1          $9BD8 (move_cursor_dir) {native}, $06
  $A730  8B 11                      BYTE_LOADR_imm1        +17
  $A732  C9                         UCMPGE
  $A733  D7 91 A7                   JUMPT_abs              $A791
  $A736  A4 28 7F                   LOADL_abs              $7F28 (cur_cell_y)
  $A739  27                         STORE_quick   ; inline operand = 7
  $A73A  B3                         PUSHL
  $A73B  A4 26 7F                   LOADL_abs              $7F26 (cur_cell_x)
  $A73E  28                         STORE_quick   ; inline operand = 8
  $A73F  B3                         PUSHL
  $A740  E9 29 89 04                CALL_abs_imm1          $8929 (enemy_unit_at) {native}, $04
  $A744  2B                         STORE_quick   ; inline operand = 11
  $A745  D8 57 A7                   JUMPF_abs              $A757
  $A748  3B                         PUSH_quick   ; inline operand = 11
  $A749  0A                         LOADL_quick   ; inline operand = 10
  $A74A  D2                         LSHIFT1
  $A74B  8C B4 BA                   LOADR_imm2             $BAB4 (dispatch_ai_pred)
  $A74E  BB                         ADD
  $A74F  B0                         DEREF
  $A750  EA 02                      CALLPTR_imm1           $02
  $A752  D8 57 A7                   JUMPF_abs              $A757
  $A755  41                         LOADL_qimm   ; inline operand = 1
  $A756  CF                         RETURN
 >$A757  09                         LOADL_quick   ; inline operand = 9
  $A758  D2                         LSHIFT1
  $A759  8C FE 7E                   LOADR_imm2             $7EFE (dir_order)
  $A75C  BB                         ADD
  $A75D  B0                         DEREF
  $A75E  B3                         PUSHL
  $A75F  37                         PUSH_quick   ; inline operand = 7
  $A760  38                         PUSH_quick   ; inline operand = 8
  $A761  E9 D8 9B 06                CALL_abs_imm1          $9BD8 (move_cursor_dir) {native}, $06
  $A765  8C FF 00                   LOADR_imm2             $00FF
  $A768  C0                         CMPEQ
  $A769  D7 91 A7                   JUMPT_abs              $A791
  $A76C  AA 28 7F                   PUSH_abs               $7F28 (cur_cell_y)
  $A76F  AA 26 7F                   PUSH_abs               $7F26 (cur_cell_x)
  $A772  E9 29 89 04                CALL_abs_imm1          $8929 (enemy_unit_at) {native}, $04
  $A776  2B                         STORE_quick   ; inline operand = 11
  $A777  D8 91 A7                   JUMPF_abs              $A791
  $A77A  0B                         LOADL_quick   ; inline operand = 11
  $A77B  73                         ADD_qimm   ; inline operand = 3
  $A77C  D3                         BYTE_DEREF
  $A77D  50                         LOADR_qimm   ; inline operand = 0
  $A77E  C8                         UCMPGT
  $A77F  D8 91 A7                   JUMPF_abs              $A791
  $A782  3B                         PUSH_quick   ; inline operand = 11
  $A783  0A                         LOADL_quick   ; inline operand = 10
  $A784  D2                         LSHIFT1
  $A785  8C B4 BA                   LOADR_imm2             $BAB4 (dispatch_ai_pred)
  $A788  BB                         ADD
  $A789  B0                         DEREF
  $A78A  EA 02                      CALLPTR_imm1           $02
  $A78C  D8 91 A7                   JUMPF_abs              $A791
  $A78F  41                         LOADL_qimm   ; inline operand = 1
  $A790  CF                         RETURN
 >$A791  09                         LOADL_quick   ; inline operand = 9
  $A792  D0                         INC
  $A793  29                         STORE_quick   ; inline operand = 9
  $A794  09                         LOADL_quick   ; inline operand = 9
  $A795  56                         LOADR_qimm   ; inline operand = 6
  $A796  C6                         UCMPLT
  $A797  D7 1C A7                   JUMPT_abs              $A71C
  $A79A  0A                         LOADL_quick   ; inline operand = 10
  $A79B  D0                         INC
  $A79C  2A                         STORE_quick   ; inline operand = 10
  $A79D  0A                         LOADL_quick   ; inline operand = 10
  $A79E  52                         LOADR_qimm   ; inline operand = 2
  $A79F  C6                         UCMPLT
  $A7A0  D7 09 A7                   JUMPT_abs              $A709
  $A7A3  40                         LOADL_qimm   ; inline operand = 0
  $A7A4  CF                         RETURN

; ============================================================
; sub $A7A5   (frame_off=-2, body @ $A7AA)
; ============================================================
  $A7AA  41                         LOADL_qimm   ; inline operand = 1
  $A7AB  2B                         STORE_quick   ; inline operand = 11
 >$A7AC  3B                         PUSH_quick   ; inline operand = 11
  $A7AD  A5 8E 7A                   BYTE_LOADL_abs         $7A8E (work_cell_y)
  $A7B0  B3                         PUSHL
  $A7B1  A5 8F 7A                   BYTE_LOADL_abs         $7A8F (work_cell_x)
  $A7B4  B3                         PUSHL
  $A7B5  E9 D8 9B 06                CALL_abs_imm1          $9BD8 (move_cursor_dir) {native}, $06
  $A7B9  58                         LOADR_qimm   ; inline operand = 8
  $A7BA  C0                         CMPEQ
  $A7BB  D8 C0 A7                   JUMPF_abs              $A7C0
  $A7BE  41                         LOADL_qimm   ; inline operand = 1
  $A7BF  CF                         RETURN
 >$A7C0  0B                         LOADL_quick   ; inline operand = 11
  $A7C1  D0                         INC
  $A7C2  2B                         STORE_quick   ; inline operand = 11
  $A7C3  0B                         LOADL_quick   ; inline operand = 11
  $A7C4  56                         LOADR_qimm   ; inline operand = 6
  $A7C5  C7                         UCMPLE
  $A7C6  D7 AC A7                   JUMPT_abs              $A7AC
  $A7C9  40                         LOADL_qimm   ; inline operand = 0
  $A7CA  CF                         RETURN

; ============================================================
; sub $A7CB   (frame_off=+0, body @ $A7D0)
; ============================================================
  $A7D0  0C                         LOADL_quick   ; inline operand = 12
  $A7D1  D8 17 A8                   JUMPF_abs              $A817
  $A7D4  0C                         LOADL_quick   ; inline operand = 12
  $A7D5  A6 92 7A                   LOADR_abs              $7A92 (cur_roster_node)
  $A7D8  C1                         CMPNE
  $A7D9  D8 17 A8                   JUMPF_abs              $A817
  $A7DC  AC EC AF                   CALL_abs               $AFEC (above_avg_troops) {bytecode}
  $A7DF  D7 F9 A7                   JUMPT_abs              $A7F9
  $A7E2  AC F7 B0                   CALL_abs               $B0F7 (ally_adjacent) {bytecode}
  $A7E5  D7 F9 A7                   JUMPT_abs              $A7F9
  $A7E8  60                         PUSH_qimm   ; inline operand = 0
  $A7E9  AA 92 7A                   PUSH_abs               $7A92 (cur_roster_node)
  $A7EC  3C                         PUSH_quick   ; inline operand = 12
  $A7ED  E9 4D 98 06                CALL_abs_imm1          $984D (find_best_adjacent) {native}, $06
  $A7F1  D7 F7 A7                   JUMPT_abs              $A7F7
  $A7F4  AC F2 B7                   CALL_abs               $B7F2 (pick_fallback_target) {bytecode}
 >$A7F7  40                         LOADL_qimm   ; inline operand = 0
  $A7F8  CF                         RETURN
 >$A7F9  3C                         PUSH_quick   ; inline operand = 12
  $A7FA  E9 02 A7 02                CALL_abs_imm1          $A702 (ai_attack_scan) {bytecode}, $02
  $A7FE  D8 03 A8                   JUMPF_abs              $A803
  $A801  41                         LOADL_qimm   ; inline operand = 1
  $A802  CF                         RETURN
 >$A803  AC F7 B0                   CALL_abs               $B0F7 (ally_adjacent) {bytecode}
  $A806  D7 17 A8                   JUMPT_abs              $A817
  $A809  60                         PUSH_qimm   ; inline operand = 0
  $A80A  AA 92 7A                   PUSH_abs               $7A92 (cur_roster_node)
  $A80D  3C                         PUSH_quick   ; inline operand = 12
  $A80E  E9 4D 98 06                CALL_abs_imm1          $984D (find_best_adjacent) {native}, $06
  $A812  D8 17 A8                   JUMPF_abs              $A817
  $A815  40                         LOADL_qimm   ; inline operand = 0
  $A816  CF                         RETURN
 >$A817  A5 8E 7A                   BYTE_LOADL_abs         $7A8E (work_cell_y)
  $A81A  B3                         PUSHL
  $A81B  A5 8F 7A                   BYTE_LOADL_abs         $7A8F (work_cell_x)
  $A81E  B3                         PUSHL
  $A81F  E9 78 89 04                CALL_abs_imm1          $8978 (cell_terrain) {native}, $04
  $A823  58                         LOADR_qimm   ; inline operand = 8
  $A824  C0                         CMPEQ
  $A825  D8 37 A8                   JUMPF_abs              $A837
  $A828  A5 8F 7A                   BYTE_LOADL_abs         $7A8F (work_cell_x)
  $A82B  A8 26 7F                   STORE_abs              $7F26 (cur_cell_x)
  $A82E  A5 8E 7A                   BYTE_LOADL_abs         $7A8E (work_cell_y)
  $A831  A8 28 7F                   STORE_abs              $7F28 (cur_cell_y)
  $A834  D6 40 A8                   JUMP_abs               $A840
 >$A837  AC A5 A7                   CALL_abs               $A7A5 (castle_adjacent) {bytecode}
  $A83A  D7 40 A8                   JUMPT_abs              $A840
  $A83D  AC F2 B7                   CALL_abs               $B7F2 (pick_fallback_target) {bytecode}
 >$A840  40                         LOADL_qimm   ; inline operand = 0
  $A841  CF                         RETURN

; ============================================================
; sub $A842   (frame_off=-2, body @ $A847)
; ============================================================
  $A847  A5 8E 7A                   BYTE_LOADL_abs         $7A8E (work_cell_y)
  $A84A  B3                         PUSHL
  $A84B  A5 8F 7A                   BYTE_LOADL_abs         $7A8F (work_cell_x)
  $A84E  B3                         PUSHL
  $A84F  E9 78 89 04                CALL_abs_imm1          $8978 (cell_terrain) {native}, $04
  $A853  58                         LOADR_qimm   ; inline operand = 8
  $A854  C0                         CMPEQ
  $A855  D8 5A A8                   JUMPF_abs              $A85A
  $A858  40                         LOADL_qimm   ; inline operand = 0
  $A859  CF                         RETURN
 >$A85A  8A D2 7E                   LOADL_imm2             $7ED2 (target_cells)
  $A85D  2B                         STORE_quick   ; inline operand = 11
  $A85E  60                         PUSH_qimm   ; inline operand = 0
  $A85F  60                         PUSH_qimm   ; inline operand = 0
  $A860  E9 5C B9 02                CALL_abs_imm1          $B95C (build_target_list) {native}, $02
  $A864  B3                         PUSHL
  $A865  E9 97 B6 04                CALL_abs_imm1          $B697 (sort_target_cells) {bytecode}, $04
  $A869  0B                         LOADL_quick   ; inline operand = 11
  $A86A  B0                         DEREF
  $A86B  8C FF 00                   LOADR_imm2             $00FF
  $A86E  C1                         CMPNE
  $A86F  D8 7F A8                   JUMPF_abs              $A87F
  $A872  0B                         LOADL_quick   ; inline operand = 11
  $A873  B0                         DEREF
  $A874  A8 26 7F                   STORE_abs              $7F26 (cur_cell_x)
  $A877  0B                         LOADL_quick   ; inline operand = 11
  $A878  72                         ADD_qimm   ; inline operand = 2
  $A879  B0                         DEREF
  $A87A  A8 28 7F                   STORE_abs              $7F28 (cur_cell_y)
  $A87D  41                         LOADL_qimm   ; inline operand = 1
  $A87E  CF                         RETURN
 >$A87F  40                         LOADL_qimm   ; inline operand = 0
  $A880  CF                         RETURN

; ============================================================
; sub $A881   (frame_off=-10, body @ $A886)
; ============================================================
  $A886  0C                         LOADL_quick   ; inline operand = 12
  $A887  53                         LOADR_qimm   ; inline operand = 3
  $A888  C0                         CMPEQ
  $A889  D8 90 A8                   JUMPF_abs              $A890
  $A88C  42                         LOADL_qimm   ; inline operand = 2
  $A88D  D6 91 A8                   JUMP_abs               $A891
 >$A890  0C                         LOADL_quick   ; inline operand = 12
 >$A891  B3                         PUSHL
  $A892  3C                         PUSH_quick   ; inline operand = 12
  $A893  E9 5C B9 02                CALL_abs_imm1          $B95C (build_target_list) {native}, $02
  $A897  B3                         PUSHL
  $A898  E9 97 B6 04                CALL_abs_imm1          $B697 (sort_target_cells) {bytecode}, $04
  $A89C  8A FF 00                   LOADL_imm2             $00FF
  $A89F  2B                         STORE_quick   ; inline operand = 11
  $A8A0  8A D2 7E                   LOADL_imm2             $7ED2 (target_cells)
  $A8A3  D6 C8 A8                   JUMP_abs               $A8C8
 >$A8A6  07                         LOADL_quick   ; inline operand = 7
  $A8A7  B0                         DEREF
  $A8A8  28                         STORE_quick   ; inline operand = 8
  $A8A9  07                         LOADL_quick   ; inline operand = 7
  $A8AA  72                         ADD_qimm   ; inline operand = 2
  $A8AB  B0                         DEREF
  $A8AC  29                         STORE_quick   ; inline operand = 9
  $A8AD  8D 50                      BYTE_PUSH_imm1         +80
  $A8AF  39                         PUSH_quick   ; inline operand = 9
  $A8B0  38                         PUSH_quick   ; inline operand = 8
  $A8B1  E9 29 89 04                CALL_abs_imm1          $8929 (enemy_unit_at) {native}, $04
  $A8B5  B3                         PUSHL
  $A8B6  E9 1D B0 04                CALL_abs_imm1          $B01D (worth_attacking) {bytecode}, $04
  $A8BA  D7 C4 A8                   JUMPT_abs              $A8C4
  $A8BD  08                         LOADL_quick   ; inline operand = 8
  $A8BE  2B                         STORE_quick   ; inline operand = 11
  $A8BF  09                         LOADL_quick   ; inline operand = 9
  $A8C0  2A                         STORE_quick   ; inline operand = 10
  $A8C1  D6 D2 A8                   JUMP_abs               $A8D2
 >$A8C4  44                         LOADL_qimm   ; inline operand = 4
  $A8C5  CD                         SWAP
  $A8C6  07                         LOADL_quick   ; inline operand = 7
  $A8C7  BB                         ADD
 >$A8C8  27                         STORE_quick   ; inline operand = 7
  $A8C9  07                         LOADL_quick   ; inline operand = 7
  $A8CA  B0                         DEREF
  $A8CB  8C FF 00                   LOADR_imm2             $00FF
  $A8CE  C1                         CMPNE
  $A8CF  D7 A6 A8                   JUMPT_abs              $A8A6
 >$A8D2  0B                         LOADL_quick   ; inline operand = 11
  $A8D3  8C FF 00                   LOADR_imm2             $00FF
  $A8D6  C1                         CMPNE
  $A8D7  D8 ED A8                   JUMPF_abs              $A8ED
  $A8DA  3A                         PUSH_quick   ; inline operand = 10
  $A8DB  3B                         PUSH_quick   ; inline operand = 11
  $A8DC  E9 62 B8 04                CALL_abs_imm1          $B862 (find_approach_cell) {bytecode}, $04
  $A8E0  D7 EB A8                   JUMPT_abs              $A8EB
  $A8E3  0B                         LOADL_quick   ; inline operand = 11
  $A8E4  A8 26 7F                   STORE_abs              $7F26 (cur_cell_x)
  $A8E7  0A                         LOADL_quick   ; inline operand = 10
  $A8E8  A8 28 7F                   STORE_abs              $7F28 (cur_cell_y)
 >$A8EB  41                         LOADL_qimm   ; inline operand = 1
  $A8EC  CF                         RETURN
 >$A8ED  40                         LOADL_qimm   ; inline operand = 0
  $A8EE  CF                         RETURN

; ============================================================
; sub $A8EF   (frame_off=-8, body @ $A8F4)
; ============================================================
  $A8F4  8A D2 7E                   LOADL_imm2             $7ED2 (target_cells)
  $A8F7  28                         STORE_quick   ; inline operand = 8
  $A8F8  61                         PUSH_qimm   ; inline operand = 1
  $A8F9  E9 2E 88 02                CALL_abs_imm1          $882E (find_side_free_officer) {native}, $02
  $A8FD  2B                         STORE_quick   ; inline operand = 11
  $A8FE  D8 5D A9                   JUMPF_abs              $A95D
  $A901  60                         PUSH_qimm   ; inline operand = 0
  $A902  60                         PUSH_qimm   ; inline operand = 0
  $A903  E9 5C B9 02                CALL_abs_imm1          $B95C (build_target_list) {native}, $02
  $A907  B3                         PUSHL
  $A908  E9 97 B6 04                CALL_abs_imm1          $B697 (sort_target_cells) {bytecode}, $04
  $A90C  AC EC AF                   CALL_abs               $AFEC (above_avg_troops) {bytecode}
  $A90F  D8 1C A9                   JUMPF_abs              $A91C
  $A912  0B                         LOADL_quick   ; inline operand = 11
  $A913  75                         ADD_qimm   ; inline operand = 5
  $A914  D3                         BYTE_DEREF
  $A915  2A                         STORE_quick   ; inline operand = 10
  $A916  0B                         LOADL_quick   ; inline operand = 11
  $A917  76                         ADD_qimm   ; inline operand = 6
  $A918  D3                         BYTE_DEREF
  $A919  D6 22 A9                   JUMP_abs               $A922
 >$A91C  08                         LOADL_quick   ; inline operand = 8
  $A91D  B0                         DEREF
  $A91E  2A                         STORE_quick   ; inline operand = 10
  $A91F  08                         LOADL_quick   ; inline operand = 8
  $A920  72                         ADD_qimm   ; inline operand = 2
  $A921  B0                         DEREF
 >$A922  29                         STORE_quick   ; inline operand = 9
  $A923  0A                         LOADL_quick   ; inline operand = 10
  $A924  8C FF 00                   LOADR_imm2             $00FF
  $A927  C1                         CMPNE
  $A928  D8 5D A9                   JUMPF_abs              $A95D
  $A92B  0A                         LOADL_quick   ; inline operand = 10
  $A92C  D2                         LSHIFT1
  $A92D  B3                         PUSHL
  $A92E  09                         LOADL_quick   ; inline operand = 9
  $A92F  8B 1C                      BYTE_LOADR_imm1        +28
  $A931  B5                         MULT
  $A932  B4                         POPR
  $A933  BB                         ADD
  $A934  8C 3C 7D                   LOADR_imm2             $7D3C (cell_data)
  $A937  BB                         ADD
  $A938  B0                         DEREF
  $A939  8C 75 75                   LOADR_imm2             $7575
  $A93C  C6                         UCMPLT
  $A93D  D8 5D A9                   JUMPF_abs              $A95D
  $A940  62                         PUSH_qimm   ; inline operand = 2
  $A941  39                         PUSH_quick   ; inline operand = 9
  $A942  3A                         PUSH_quick   ; inline operand = 10
  $A943  E9 3B 97 06                CALL_abs_imm1          $973B (cell_side_occupied) {native}, $06
  $A947  D8 54 A9                   JUMPF_abs              $A954
  $A94A  39                         PUSH_quick   ; inline operand = 9
  $A94B  3A                         PUSH_quick   ; inline operand = 10
  $A94C  E9 62 B8 04                CALL_abs_imm1          $B862 (find_approach_cell) {bytecode}, $04
  $A950  D8 54 A9                   JUMPF_abs              $A954
  $A953  CF                         RETURN
 >$A954  0A                         LOADL_quick   ; inline operand = 10
  $A955  A8 26 7F                   STORE_abs              $7F26 (cur_cell_x)
  $A958  09                         LOADL_quick   ; inline operand = 9
  $A959  A8 28 7F                   STORE_abs              $7F28 (cur_cell_y)
  $A95C  CF                         RETURN
 >$A95D  AC EC AF                   CALL_abs               $AFEC (above_avg_troops) {bytecode}
  $A960  D8 72 A9                   JUMPF_abs              $A972
  $A963  61                         PUSH_qimm   ; inline operand = 1
  $A964  E9 81 A8 02                CALL_abs_imm1          $A881 (target_zone_enemy) {bytecode}, $02
  $A968  D7 71 A9                   JUMPT_abs              $A971
  $A96B  AC 42 A8                   CALL_abs               $A842 (target_weakest_castle) {bytecode}
  $A96E  D8 81 A9                   JUMPF_abs              $A981
 >$A971  CF                         RETURN
 >$A972  AC 42 A8                   CALL_abs               $A842 (target_weakest_castle) {bytecode}
  $A975  D7 80 A9                   JUMPT_abs              $A980
  $A978  62                         PUSH_qimm   ; inline operand = 2
  $A979  E9 81 A8 02                CALL_abs_imm1          $A881 (target_zone_enemy) {bytecode}, $02
  $A97D  D8 81 A9                   JUMPF_abs              $A981
 >$A980  CF                         RETURN
 >$A981  AC F2 B7                   CALL_abs               $B7F2 (pick_fallback_target) {bytecode}
  $A984  CF                         RETURN

; ============================================================
; sub $A985   (frame_off=+0, body @ $A98A)
; ============================================================
  $A98A  AC 66 B6                   CALL_abs               $B666 (try_charge_castle) {bytecode}
  $A98D  D7 9C A9                   JUMPT_abs              $A99C
  $A990  AC BC B5                   CALL_abs               $B5BC (try_capture_move) {bytecode}
  $A993  D7 9C A9                   JUMPT_abs              $A99C
  $A996  AC CF B7                   CALL_abs               $B7CF (try_any_attack) {bytecode}
  $A999  D8 9D A9                   JUMPF_abs              $A99D
 >$A99C  CF                         RETURN
 >$A99D  AC C4 B1                   CALL_abs               $B1C4 (ai_ranged_or_replenish) {bytecode}
  $A9A0  CF                         RETURN

; ============================================================
; sub $A9A1   (frame_off=-2, body @ $A9A6)
; ============================================================
  $A9A6  61                         PUSH_qimm   ; inline operand = 1
  $A9A7  E9 2E 88 02                CALL_abs_imm1          $882E (find_side_free_officer) {native}, $02
  $A9AB  2B                         STORE_quick   ; inline operand = 11
  $A9AC  B3                         PUSHL
  $A9AD  E9 CB A7 02                CALL_abs_imm1          $A7CB (ai_move_and_attack) {bytecode}, $02
  $A9B1  D8 B5 A9                   JUMPF_abs              $A9B5
  $A9B4  CF                         RETURN
 >$A9B5  AC 2E B6                   CALL_abs               $B62E (try_move_to_target) {bytecode}
  $A9B8  D8 BC A9                   JUMPF_abs              $A9BC
  $A9BB  CF                         RETURN
 >$A9BC  AC BC B5                   CALL_abs               $B5BC (try_capture_move) {bytecode}
  $A9BF  D7 DC A9                   JUMPT_abs              $A9DC
  $A9C2  0B                         LOADL_quick   ; inline operand = 11
  $A9C3  A6 92 7A                   LOADR_abs              $7A92 (cur_roster_node)
  $A9C6  C1                         CMPNE
  $A9C7  D8 D0 A9                   JUMPF_abs              $A9D0
  $A9CA  AC 61 A6                   CALL_abs               $A661 (attack_adjacent_castle) {bytecode}
  $A9CD  D7 DC A9                   JUMPT_abs              $A9DC
 >$A9D0  AC CF B7                   CALL_abs               $B7CF (try_any_attack) {bytecode}
  $A9D3  D7 DC A9                   JUMPT_abs              $A9DC
  $A9D6  AC 72 B0                   CALL_abs               $B072 (ai_advance_attack) {bytecode}
  $A9D9  D8 DD A9                   JUMPF_abs              $A9DD
 >$A9DC  CF                         RETURN
 >$A9DD  AC C4 B1                   CALL_abs               $B1C4 (ai_ranged_or_replenish) {bytecode}
  $A9E0  CF                         RETURN

; ============================================================
; sub $A9E1   (frame_off=-2, body @ $A9E6)
; ============================================================
  $A9E6  AC AA B5                   CALL_abs               $B5AA (on_target_cell) {bytecode}
  $A9E9  D7 F9 A9                   JUMPT_abs              $A9F9
  $A9EC  AC CF B7                   CALL_abs               $B7CF (try_any_attack) {bytecode}
  $A9EF  D7 F8 A9                   JUMPT_abs              $A9F8
  $A9F2  AC 72 B0                   CALL_abs               $B072 (ai_advance_attack) {bytecode}
  $A9F5  D8 F9 A9                   JUMPF_abs              $A9F9
 >$A9F8  CF                         RETURN
 >$A9F9  AC 36 B1                   CALL_abs               $B136 (is_last_officer) {bytecode}
  $A9FC  D8 24 AA                   JUMPF_abs              $AA24
  $A9FF  60                         PUSH_qimm   ; inline operand = 0
  $AA00  E9 2E 88 02                CALL_abs_imm1          $882E (find_side_free_officer) {native}, $02
  $AA04  2B                         STORE_quick   ; inline operand = 11
  $AA05  D8 24 AA                   JUMPF_abs              $AA24
  $AA08  3B                         PUSH_quick   ; inline operand = 11
  $AA09  E9 02 A7 02                CALL_abs_imm1          $A702 (ai_attack_scan) {bytecode}, $02
  $AA0D  D8 11 AA                   JUMPF_abs              $AA11
  $AA10  CF                         RETURN
 >$AA11  0B                         LOADL_quick   ; inline operand = 11
  $AA12  75                         ADD_qimm   ; inline operand = 5
  $AA13  D3                         BYTE_DEREF
  $AA14  A8 26 7F                   STORE_abs              $7F26 (cur_cell_x)
  $AA17  0B                         LOADL_quick   ; inline operand = 11
  $AA18  76                         ADD_qimm   ; inline operand = 6
  $AA19  D3                         BYTE_DEREF
  $AA1A  A8 28 7F                   STORE_abs              $7F28 (cur_cell_y)
  $AA1D  AC 2E B6                   CALL_abs               $B62E (try_move_to_target) {bytecode}
  $AA20  D8 45 AA                   JUMPF_abs              $AA45
  $AA23  CF                         RETURN
 >$AA24  A5 8E 7A                   BYTE_LOADL_abs         $7A8E (work_cell_y)
  $AA27  B3                         PUSHL
  $AA28  A5 8F 7A                   BYTE_LOADL_abs         $7A8F (work_cell_x)
  $AA2B  B3                         PUSHL
  $AA2C  E9 78 89 04                CALL_abs_imm1          $8978 (cell_terrain) {native}, $04
  $AA30  58                         LOADR_qimm   ; inline operand = 8
  $AA31  C1                         CMPNE
  $AA32  D7 3B AA                   JUMPT_abs              $AA3B
  $AA35  AC EC AF                   CALL_abs               $AFEC (above_avg_troops) {bytecode}
  $AA38  D8 45 AA                   JUMPF_abs              $AA45
 >$AA3B  AC EF A8                   CALL_abs               $A8EF (pick_ai_target) {bytecode}
  $AA3E  AC 2E B6                   CALL_abs               $B62E (try_move_to_target) {bytecode}
  $AA41  D8 45 AA                   JUMPF_abs              $AA45
  $AA44  CF                         RETURN
 >$AA45  AC BC B5                   CALL_abs               $B5BC (try_capture_move) {bytecode}
  $AA48  D8 4C AA                   JUMPF_abs              $AA4C
  $AA4B  CF                         RETURN
 >$AA4C  AC C4 B1                   CALL_abs               $B1C4 (ai_ranged_or_replenish) {bytecode}
  $AA4F  CF                         RETURN

; ============================================================
; sub $AA50   (frame_off=-2, body @ $AA55)
; ============================================================
  $AA55  AC AA B5                   CALL_abs               $B5AA (on_target_cell) {bytecode}
  $AA58  D7 62 AA                   JUMPT_abs              $AA62
  $AA5B  AC CF B7                   CALL_abs               $B7CF (try_any_attack) {bytecode}
  $AA5E  D8 62 AA                   JUMPF_abs              $AA62
  $AA61  CF                         RETURN
 >$AA62  AA 66 7A                   PUSH_abs               $7A66 (player_side)
  $AA65  E9 2E 88 02                CALL_abs_imm1          $882E (find_side_free_officer) {native}, $02
  $AA69  2B                         STORE_quick   ; inline operand = 11
  $AA6A  0B                         LOADL_quick   ; inline operand = 11
  $AA6B  D8 76 AA                   JUMPF_abs              $AA76
  $AA6E  A4 92 7A                   LOADL_abs              $7A92 (cur_roster_node)
  $AA71  1B                         LOADR_quick   ; inline operand = 11
  $AA72  C0                         CMPEQ
  $AA73  D8 7D AA                   JUMPF_abs              $AA7D
 >$AA76  AC 66 B6                   CALL_abs               $B666 (try_charge_castle) {bytecode}
  $AA79  D8 94 AA                   JUMPF_abs              $AA94
  $AA7C  CF                         RETURN
 >$AA7D  0B                         LOADL_quick   ; inline operand = 11
  $AA7E  D8 94 AA                   JUMPF_abs              $AA94
  $AA81  0B                         LOADL_quick   ; inline operand = 11
  $AA82  75                         ADD_qimm   ; inline operand = 5
  $AA83  D3                         BYTE_DEREF
  $AA84  A8 26 7F                   STORE_abs              $7F26 (cur_cell_x)
  $AA87  0B                         LOADL_quick   ; inline operand = 11
  $AA88  76                         ADD_qimm   ; inline operand = 6
  $AA89  D3                         BYTE_DEREF
  $AA8A  A8 28 7F                   STORE_abs              $7F28 (cur_cell_y)
  $AA8D  AC 2E B6                   CALL_abs               $B62E (try_move_to_target) {bytecode}
  $AA90  D8 94 AA                   JUMPF_abs              $AA94
  $AA93  CF                         RETURN
 >$AA94  AC BC B5                   CALL_abs               $B5BC (try_capture_move) {bytecode}
  $AA97  D7 9D AA                   JUMPT_abs              $AA9D
  $AA9A  AC C4 B1                   CALL_abs               $B1C4 (ai_ranged_or_replenish) {bytecode}
 >$AA9D  CF                         RETURN

; ============================================================
; sub $AA9E   (frame_off=+0, body @ $AAA3)
; ============================================================
  $AAA3  AC AA B5                   CALL_abs               $B5AA (on_target_cell) {bytecode}
  $AAA6  D7 B8 AA                   JUMPT_abs              $AAB8
  $AAA9  62                         PUSH_qimm   ; inline operand = 2
  $AAAA  E9 2E B4 02                CALL_abs_imm1          $B42E (try_ai_action) {bytecode}, $02
  $AAAE  D7 B7 AA                   JUMPT_abs              $AAB7
  $AAB1  AC 72 B0                   CALL_abs               $B072 (ai_advance_attack) {bytecode}
  $AAB4  D8 B8 AA                   JUMPF_abs              $AAB8
 >$AAB7  CF                         RETURN
 >$AAB8  A4 98 7A                   LOADL_abs              $7A98 (ai_strategy)
  $AABB  56                         LOADR_qimm   ; inline operand = 6
  $AABC  C0                         CMPEQ
  $AABD  D8 CC AA                   JUMPF_abs              $AACC
  $AAC0  AC 36 B1                   CALL_abs               $B136 (is_last_officer) {bytecode}
  $AAC3  D8 CC AA                   JUMPF_abs              $AACC
  $AAC6  AC F2 B7                   CALL_abs               $B7F2 (pick_fallback_target) {bytecode}
  $AAC9  D6 E8 AA                   JUMP_abs               $AAE8
 >$AACC  AC EC AF                   CALL_abs               $AFEC (above_avg_troops) {bytecode}
  $AACF  D8 D6 AA                   JUMPF_abs              $AAD6
  $AAD2  41                         LOADL_qimm   ; inline operand = 1
  $AAD3  D6 D7 AA                   JUMP_abs               $AAD7
 >$AAD6  40                         LOADL_qimm   ; inline operand = 0
 >$AAD7  B3                         PUSHL
  $AAD8  E9 7E B7 02                CALL_abs_imm1          $B77E (build_enemy_cell_list) {bytecode}, $02
  $AADC  A4 D2 7E                   LOADL_abs              $7ED2 (target_cells)
  $AADF  A8 26 7F                   STORE_abs              $7F26 (cur_cell_x)
  $AAE2  A4 D4 7E                   LOADL_abs              $7ED4 (saved_cell_y)
  $AAE5  A8 28 7F                   STORE_abs              $7F28 (cur_cell_y)
 >$AAE8  AC 2E B6                   CALL_abs               $B62E (try_move_to_target) {bytecode}
  $AAEB  D7 FA AA                   JUMPT_abs              $AAFA
  $AAEE  AC BC B5                   CALL_abs               $B5BC (try_capture_move) {bytecode}
  $AAF1  D7 FA AA                   JUMPT_abs              $AAFA
  $AAF4  AC CF B7                   CALL_abs               $B7CF (try_any_attack) {bytecode}
  $AAF7  D8 FB AA                   JUMPF_abs              $AAFB
 >$AAFA  CF                         RETURN
 >$AAFB  AC C4 B1                   CALL_abs               $B1C4 (ai_ranged_or_replenish) {bytecode}
  $AAFE  CF                         RETURN

; ============================================================
; sub $AAFF   (frame_off=-2, body @ $AB04)
; ============================================================
  $AB04  AC AA B5                   CALL_abs               $B5AA (on_target_cell) {bytecode}
  $AB07  D7 11 AB                   JUMPT_abs              $AB11
  $AB0A  AC CF B7                   CALL_abs               $B7CF (try_any_attack) {bytecode}
  $AB0D  D8 11 AB                   JUMPF_abs              $AB11
  $AB10  CF                         RETURN
 >$AB11  60                         PUSH_qimm   ; inline operand = 0
  $AB12  60                         PUSH_qimm   ; inline operand = 0
  $AB13  A5 8E 7A                   BYTE_LOADL_abs         $7A8E (work_cell_y)
  $AB16  B3                         PUSHL
  $AB17  A5 8F 7A                   BYTE_LOADL_abs         $7A8F (work_cell_x)
  $AB1A  B3                         PUSHL
  $AB1B  8E 2C B5                   PUSH_imm2              $B52C
  $AB1E  8E F4 00                   PUSH_imm2              $00F4
  $AB21  62                         PUSH_qimm   ; inline operand = 2
  $AB22  E9 18 C1 0E                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0E
  $AB26  A4 66 7A                   LOADL_abs              $7A66 (player_side)
  $AB29  51                         LOADR_qimm   ; inline operand = 1
  $AB2A  DC                         XOR
  $AB2B  B3                         PUSHL
  $AB2C  E9 2E 88 02                CALL_abs_imm1          $882E (find_side_free_officer) {native}, $02
  $AB30  2B                         STORE_quick   ; inline operand = 11
  $AB31  0B                         LOADL_quick   ; inline operand = 11
  $AB32  76                         ADD_qimm   ; inline operand = 6
  $AB33  D3                         BYTE_DEREF
  $AB34  B3                         PUSHL
  $AB35  0B                         LOADL_quick   ; inline operand = 11
  $AB36  75                         ADD_qimm   ; inline operand = 5
  $AB37  D3                         BYTE_DEREF
  $AB38  B3                         PUSHL
  $AB39  E9 62 B8 04                CALL_abs_imm1          $B862 (find_approach_cell) {bytecode}, $04
  $AB3D  D7 4C AB                   JUMPT_abs              $AB4C
  $AB40  0B                         LOADL_quick   ; inline operand = 11
  $AB41  75                         ADD_qimm   ; inline operand = 5
  $AB42  D3                         BYTE_DEREF
  $AB43  A8 26 7F                   STORE_abs              $7F26 (cur_cell_x)
  $AB46  0B                         LOADL_quick   ; inline operand = 11
  $AB47  76                         ADD_qimm   ; inline operand = 6
  $AB48  D3                         BYTE_DEREF
  $AB49  A8 28 7F                   STORE_abs              $7F28 (cur_cell_y)
 >$AB4C  AC 2E B6                   CALL_abs               $B62E (try_move_to_target) {bytecode}
  $AB4F  D7 64 AB                   JUMPT_abs              $AB64
  $AB52  AC BC B5                   CALL_abs               $B5BC (try_capture_move) {bytecode}
  $AB55  D7 64 AB                   JUMPT_abs              $AB64
  $AB58  AC 72 B0                   CALL_abs               $B072 (ai_advance_attack) {bytecode}
  $AB5B  D7 64 AB                   JUMPT_abs              $AB64
  $AB5E  AC CF B7                   CALL_abs               $B7CF (try_any_attack) {bytecode}
  $AB61  D8 65 AB                   JUMPF_abs              $AB65
 >$AB64  CF                         RETURN
 >$AB65  AC C4 B1                   CALL_abs               $B1C4 (ai_ranged_or_replenish) {bytecode}
  $AB68  CF                         RETURN

; ============================================================
; sub $AB69   (frame_off=+0, body @ $AB6E)
; ============================================================
  $AB6E  AC DA A5                   CALL_abs               $A5DA (ai_reinforce) {bytecode}
  $AB71  D7 80 AB                   JUMPT_abs              $AB80
  $AB74  AC 66 B6                   CALL_abs               $B666 (try_charge_castle) {bytecode}
  $AB77  D7 80 AB                   JUMPT_abs              $AB80
  $AB7A  AC BC B5                   CALL_abs               $B5BC (try_capture_move) {bytecode}
  $AB7D  D8 81 AB                   JUMPF_abs              $AB81
 >$AB80  CF                         RETURN
 >$AB81  AC C4 B1                   CALL_abs               $B1C4 (ai_ranged_or_replenish) {bytecode}
  $AB84  CF                         RETURN

; ============================================================
; sub $AB85   (frame_off=-6, body @ $AB8A)
; ============================================================
  $AB8A  A5 8E 7A                   BYTE_LOADL_abs         $7A8E (work_cell_y)
  $AB8D  B3                         PUSHL
  $AB8E  A5 8F 7A                   BYTE_LOADL_abs         $7A8F (work_cell_x)
  $AB91  B3                         PUSHL
  $AB92  E9 78 89 04                CALL_abs_imm1          $8978 (cell_terrain) {native}, $04
  $AB96  58                         LOADR_qimm   ; inline operand = 8
  $AB97  C1                         CMPNE
  $AB98  D8 E9 AB                   JUMPF_abs              $ABE9
  $AB9B  60                         PUSH_qimm   ; inline operand = 0
  $AB9C  60                         PUSH_qimm   ; inline operand = 0
  $AB9D  E9 5C B9 02                CALL_abs_imm1          $B95C (build_target_list) {native}, $02
  $ABA1  B3                         PUSHL
  $ABA2  E9 97 B6 04                CALL_abs_imm1          $B697 (sort_target_cells) {bytecode}, $04
  $ABA6  8A D2 7E                   LOADL_imm2             $7ED2 (target_cells)
  $ABA9  D6 DF AB                   JUMP_abs               $ABDF
 >$ABAC  09                         LOADL_quick   ; inline operand = 9
  $ABAD  B0                         DEREF
  $ABAE  2B                         STORE_quick   ; inline operand = 11
  $ABAF  09                         LOADL_quick   ; inline operand = 9
  $ABB0  72                         ADD_qimm   ; inline operand = 2
  $ABB1  B0                         DEREF
  $ABB2  2A                         STORE_quick   ; inline operand = 10
  $ABB3  62                         PUSH_qimm   ; inline operand = 2
  $ABB4  3A                         PUSH_quick   ; inline operand = 10
  $ABB5  3B                         PUSH_quick   ; inline operand = 11
  $ABB6  E9 3B 97 06                CALL_abs_imm1          $973B (cell_side_occupied) {native}, $06
  $ABBA  D7 DB AB                   JUMPT_abs              $ABDB
  $ABBD  A4 90 7A                   LOADL_abs              $7A90 (cur_officer)
  $ABC0  8F 10                      BYTE_ADD_imm1          +16
  $ABC2  D3                         BYTE_DEREF
  $ABC3  51                         LOADR_qimm   ; inline operand = 1
  $ABC4  BE                         URSHIFT
  $ABC5  B3                         PUSHL
  $ABC6  3A                         PUSH_quick   ; inline operand = 10
  $ABC7  3B                         PUSH_quick   ; inline operand = 11
  $ABC8  E9 E0 88 04                CALL_abs_imm1          $88E0 (sum_adjacent_enemies) {native}, $04
  $ABCC  B4                         POPR
  $ABCD  C6                         UCMPLT
  $ABCE  D8 DB AB                   JUMPF_abs              $ABDB
  $ABD1  0B                         LOADL_quick   ; inline operand = 11
  $ABD2  A8 26 7F                   STORE_abs              $7F26 (cur_cell_x)
  $ABD5  0A                         LOADL_quick   ; inline operand = 10
  $ABD6  A8 28 7F                   STORE_abs              $7F28 (cur_cell_y)
  $ABD9  41                         LOADL_qimm   ; inline operand = 1
  $ABDA  CF                         RETURN
 >$ABDB  44                         LOADL_qimm   ; inline operand = 4
  $ABDC  CD                         SWAP
  $ABDD  09                         LOADL_quick   ; inline operand = 9
  $ABDE  BB                         ADD
 >$ABDF  29                         STORE_quick   ; inline operand = 9
  $ABE0  09                         LOADL_quick   ; inline operand = 9
  $ABE1  B0                         DEREF
  $ABE2  8C FF 00                   LOADR_imm2             $00FF
  $ABE5  C1                         CMPNE
  $ABE6  D7 AC AB                   JUMPT_abs              $ABAC
 >$ABE9  40                         LOADL_qimm   ; inline operand = 0
  $ABEA  CF                         RETURN

; ============================================================
; sub $ABEB   (frame_off=+0, body @ $ABF0)
; ============================================================
  $ABF0  AC BC B5                   CALL_abs               $B5BC (try_capture_move) {bytecode}
  $ABF3  D8 F8 AB                   JUMPF_abs              $ABF8
  $ABF6  41                         LOADL_qimm   ; inline operand = 1
  $ABF7  CF                         RETURN
 >$ABF8  A4 98 7A                   LOADL_abs              $7A98 (ai_strategy)
  $ABFB  52                         LOADR_qimm   ; inline operand = 2
  $ABFC  C0                         CMPEQ
  $ABFD  D8 0B AC                   JUMPF_abs              $AC0B
  $AC00  AC F2 B7                   CALL_abs               $B7F2 (pick_fallback_target) {bytecode}
  $AC03  AC 2E B6                   CALL_abs               $B62E (try_move_to_target) {bytecode}
  $AC06  D8 0B AC                   JUMPF_abs              $AC0B
  $AC09  41                         LOADL_qimm   ; inline operand = 1
  $AC0A  CF                         RETURN
 >$AC0B  61                         PUSH_qimm   ; inline operand = 1
  $AC0C  AA 66 7A                   PUSH_abs               $7A66 (player_side)
  $AC0F  8E 4A AC                   PUSH_imm2              $AC4A
  $AC12  8E F0 00                   PUSH_imm2              $00F0
  $AC15  62                         PUSH_qimm   ; inline operand = 2
  $AC16  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
  $AC1A  51                         LOADR_qimm   ; inline operand = 1
  $AC1B  C4                         SCMPGT
  $AC1C  D8 92 AC                   JUMPF_abs              $AC92
  $AC1F  61                         PUSH_qimm   ; inline operand = 1
  $AC20  A4 66 7A                   LOADL_abs              $7A66 (player_side)
  $AC23  51                         LOADR_qimm   ; inline operand = 1
  $AC24  DC                         XOR
  $AC25  B3                         PUSHL
  $AC26  8E 95 AC                   PUSH_imm2              $AC95
  $AC29  8E F0 00                   PUSH_imm2              $00F0
  $AC2C  62                         PUSH_qimm   ; inline operand = 2
  $AC2D  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
  $AC31  B3                         PUSHL
  $AC32  A4 90 7A                   LOADL_abs              $7A90 (cur_officer)
  $AC35  8F 10                      BYTE_ADD_imm1          +16
  $AC37  D3                         BYTE_DEREF
  $AC38  B3                         PUSHL
  $AC39  61                         PUSH_qimm   ; inline operand = 1
  $AC3A  AA 66 7A                   PUSH_abs               $7A66 (player_side)
  $AC3D  8E 95 AC                   PUSH_imm2              $AC95
  $AC40  8E F0 00                   PUSH_imm2              $00F0
  $AC43  62                         PUSH_qimm   ; inline operand = 2
  $AC44  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
  $AC48  B4                         POPR
  $AC49  BC                         SUB
  $AC4A  B4                         POPR
  $AC4B  C8                         UCMPGT
  $AC4C  D8 92 AC                   JUMPF_abs              $AC92
  $AC4F  62                         PUSH_qimm   ; inline operand = 2
  $AC50  8A 8C 01                   LOADL_imm2             $018C
  $AC53  A6 90 7A                   LOADR_abs              $7A90 (cur_officer)
  $AC56  BC                         SUB
  $AC57  B3                         PUSHL
  $AC58  E9 5E D1 04                CALL_abs_imm1          $D15E (get_char_stat) {bytecode}, $04
  $AC5C  5F                         LOADR_qimm   ; inline operand = 15
  $AC5D  B8                         UDIV
  $AC5E  B3                         PUSHL
  $AC5F  A5 DE 77                   BYTE_LOADL_abs         $77DE (battle_turn)
  $AC62  B4                         POPR
  $AC63  C6                         UCMPLT
  $AC64  D8 92 AC                   JUMPF_abs              $AC92
  $AC67  AC CF B7                   CALL_abs               $B7CF (try_any_attack) {bytecode}
  $AC6A  D8 6F AC                   JUMPF_abs              $AC6F
  $AC6D  41                         LOADL_qimm   ; inline operand = 1
  $AC6E  CF                         RETURN
 >$AC6F  A5 DE 77                   BYTE_LOADL_abs         $77DE (battle_turn)
  $AC72  57                         LOADR_qimm   ; inline operand = 7
  $AC73  C8                         UCMPGT
  $AC74  D8 8D AC                   JUMPF_abs              $AC8D
  $AC77  AC 85 AB                   CALL_abs               $AB85 (ai_find_safe_cell) {bytecode}
  $AC7A  D8 83 AC                   JUMPF_abs              $AC83
  $AC7D  AC 2E B6                   CALL_abs               $B62E (try_move_to_target) {bytecode}
  $AC80  D7 8B AC                   JUMPT_abs              $AC8B
 >$AC83  60                         PUSH_qimm   ; inline operand = 0
  $AC84  E9 2E B4 02                CALL_abs_imm1          $B42E (try_ai_action) {bytecode}, $02
  $AC88  D8 8D AC                   JUMPF_abs              $AC8D
 >$AC8B  41                         LOADL_qimm   ; inline operand = 1
  $AC8C  CF                         RETURN
 >$AC8D  AC C4 B1                   CALL_abs               $B1C4 (ai_ranged_or_replenish) {bytecode}
  $AC90  41                         LOADL_qimm   ; inline operand = 1
  $AC91  CF                         RETURN
 >$AC92  40                         LOADL_qimm   ; inline operand = 0
  $AC93  CF                         RETURN

; ============================================================
; sub $AC94   (frame_off=+0, body @ $AC99)
; ============================================================
  $AC99  3C                         PUSH_quick   ; inline operand = 12
  $AC9A  8E D6 AC                   PUSH_imm2              $ACD6
  $AC9D  8E F0 00                   PUSH_imm2              $00F0
  $ACA0  62                         PUSH_qimm   ; inline operand = 2
  $ACA1  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $ACA5  74                         ADD_qimm   ; inline operand = 4
  $ACA6  D3                         BYTE_DEREF
  $ACA7  8C F0 00                   LOADR_imm2             $00F0
  $ACAA  DA                         AND
  $ACAB  D7 BA AC                   JUMPT_abs              $ACBA
  $ACAE  3C                         PUSH_quick   ; inline operand = 12
  $ACAF  E9 D1 B0 02                CALL_abs_imm1          $B0D1 (officer_can_advance) {bytecode}, $02
  $ACB3  D7 BA AC                   JUMPT_abs              $ACBA
  $ACB6  40                         LOADL_qimm   ; inline operand = 0
  $ACB7  D6 BB AC                   JUMP_abs               $ACBB
 >$ACBA  41                         LOADL_qimm   ; inline operand = 1
 >$ACBB  CF                         RETURN

; ============================================================
; sub $ACBC   (frame_off=-16, body @ $ACC1)
; ============================================================
  $ACC1  A4 66 7A                   LOADL_abs              $7A66 (player_side)
  $ACC4  D8 CF AC                   JUMPF_abs              $ACCF
  $ACC7  A5 DE 77                   BYTE_LOADL_abs         $77DE (battle_turn)
  $ACCA  55                         LOADR_qimm   ; inline operand = 5
  $ACCB  C6                         UCMPLT
  $ACCC  D8 D1 AC                   JUMPF_abs              $ACD1
 >$ACCF  40                         LOADL_qimm   ; inline operand = 0
  $ACD0  CF                         RETURN
 >$ACD1  8D 64                      BYTE_PUSH_imm1         +100
  $ACD3  8D 50                      BYTE_PUSH_imm1         +80
  $ACD5  61                         PUSH_qimm   ; inline operand = 1
  $ACD6  60                         PUSH_qimm   ; inline operand = 0
  $ACD7  8E 95 AC                   PUSH_imm2              $AC95
  $ACDA  8E F0 00                   PUSH_imm2              $00F0
  $ACDD  62                         PUSH_qimm   ; inline operand = 2
  $ACDE  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
  $ACE2  B3                         PUSHL
  $ACE3  E9 3F E1 06                CALL_abs_imm1          $E13F (muldiv) {bytecode}, $06
  $ACE7  26                         STORE_quick   ; inline operand = 6
  $ACE8  61                         PUSH_qimm   ; inline operand = 1
  $ACE9  61                         PUSH_qimm   ; inline operand = 1
  $ACEA  8E 95 AC                   PUSH_imm2              $AC95
  $ACED  8E F0 00                   PUSH_imm2              $00F0
  $ACF0  62                         PUSH_qimm   ; inline operand = 2
  $ACF1  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
  $ACF5  25                         STORE_quick   ; inline operand = 5
  $ACF6  61                         PUSH_qimm   ; inline operand = 1
  $ACF7  E9 6A 88 02                CALL_abs_imm1          $886A (roster_leader) {native}, $02
  $ACFB  29                         STORE_quick   ; inline operand = 9
  $ACFC  61                         PUSH_qimm   ; inline operand = 1
  $ACFD  61                         PUSH_qimm   ; inline operand = 1
  $ACFE  8E 4A AC                   PUSH_imm2              $AC4A
  $AD01  8E F0 00                   PUSH_imm2              $00F0
  $AD04  62                         PUSH_qimm   ; inline operand = 2
  $AD05  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
  $AD09  28                         STORE_quick   ; inline operand = 8
  $AD0A  08                         LOADL_quick   ; inline operand = 8
  $AD0B  5A                         LOADR_qimm   ; inline operand = 10
  $AD0C  C9                         UCMPGE
  $AD0D  D7 3E AD                   JUMPT_abs              $AD3E
  $AD10  05                         LOADL_quick   ; inline operand = 5
  $AD11  16                         LOADR_quick   ; inline operand = 6
  $AD12  C8                         UCMPGT
  $AD13  D7 3E AD                   JUMPT_abs              $AD3E
  $AD16  A5 DE 77                   BYTE_LOADL_abs         $77DE (battle_turn)
  $AD19  B3                         PUSHL
  $AD1A  89 1F                      BYTE_LOADL_imm1        +31
  $AD1C  B4                         POPR
  $AD1D  BC                         SUB
  $AD1E  B3                         PUSHL
  $AD1F  35                         PUSH_quick   ; inline operand = 5
  $AD20  E9 26 87 02                CALL_abs_imm1          $8726 (troops_to_units) {native}, $02
  $AD24  B4                         POPR
  $AD25  B5                         MULT
  $AD26  B3                         PUSHL
  $AD27  A4 6A 7A                   LOADL_abs              $7A6A (side1_officer)
  $AD2A  75                         ADD_qimm   ; inline operand = 5
  $AD2B  B0                         DEREF
  $AD2C  B4                         POPR
  $AD2D  C6                         UCMPLT
  $AD2E  D7 3E AD                   JUMPT_abs              $AD3E
  $AD31  60                         PUSH_qimm   ; inline operand = 0
  $AD32  A4 6A 7A                   LOADL_abs              $7A6A (side1_officer)
  $AD35  D3                         BYTE_DEREF
  $AD36  B3                         PUSHL
  $AD37  E9 9A 89 04                CALL_abs_imm1          $899A (count_zone_cells) {native}, $04
  $AD3B  D7 40 AD                   JUMPT_abs              $AD40
 >$AD3E  40                         LOADL_qimm   ; inline operand = 0
  $AD3F  CF                         RETURN
 >$AD40  60                         PUSH_qimm   ; inline operand = 0
  $AD41  61                         PUSH_qimm   ; inline operand = 1
  $AD42  8E 4A AC                   PUSH_imm2              $AC4A
  $AD45  8E F0 00                   PUSH_imm2              $00F0
  $AD48  62                         PUSH_qimm   ; inline operand = 2
  $AD49  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
  $AD4D  27                         STORE_quick   ; inline operand = 7
  $AD4E  B3                         PUSHL
  $AD4F  8E A9 AB                   PUSH_imm2              $ABA9
  $AD52  8E F0 00                   PUSH_imm2              $00F0
  $AD55  62                         PUSH_qimm   ; inline operand = 2
  $AD56  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $AD5A  61                         PUSH_qimm   ; inline operand = 1
  $AD5B  39                         PUSH_quick   ; inline operand = 9
  $AD5C  37                         PUSH_quick   ; inline operand = 7
  $AD5D  8E 54 AB                   PUSH_imm2              $AB54
  $AD60  8E F0 00                   PUSH_imm2              $00F0
  $AD63  62                         PUSH_qimm   ; inline operand = 2
  $AD64  E9 18 C1 0C                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0C
  $AD68  41                         LOADL_qimm   ; inline operand = 1
  $AD69  CD                         SWAP
  $AD6A  06                         LOADL_quick   ; inline operand = 6
  $AD6B  BE                         URSHIFT
  $AD6C  26                         STORE_quick   ; inline operand = 6
  $AD6D  8A 47 79                   LOADL_imm2             $7947 (officer_list_buf)
  $AD70  D6 B4 AD                   JUMP_abs               $ADB4
 >$AD73  3A                         PUSH_quick   ; inline operand = 10
  $AD74  E9 94 AC 02                CALL_abs_imm1          $AC94 (is_deployed_or_stuck) {bytecode}, $02
  $AD78  D7 B2 AD                   JUMPT_abs              $ADB2
  $AD7B  0A                         LOADL_quick   ; inline operand = 10
  $AD7C  19                         LOADR_quick   ; inline operand = 9
  $AD7D  C0                         CMPEQ
  $AD7E  D8 BD AD                   JUMPF_abs              $ADBD
  $AD81  61                         PUSH_qimm   ; inline operand = 1
  $AD82  A4 6A 7A                   LOADL_abs              $7A6A (side1_officer)
  $AD85  D3                         BYTE_DEREF
  $AD86  B3                         PUSHL
  $AD87  E9 9A 89 04                CALL_abs_imm1          $899A (count_zone_cells) {native}, $04
  $AD8B  D7 94 AD                   JUMPT_abs              $AD94
  $AD8E  08                         LOADL_quick   ; inline operand = 8
  $AD8F  51                         LOADR_qimm   ; inline operand = 1
  $AD90  C8                         UCMPGT
  $AD91  D7 B2 AD                   JUMPT_abs              $ADB2
 >$AD94  AA 92 7A                   PUSH_abs               $7A92 (cur_roster_node)
  $AD97  E9 C5 96 02                CALL_abs_imm1          $96C5 (find_reinforcements) {native}, $02
  $AD9B  D8 A7 AD                   JUMPF_abs              $ADA7
  $AD9E  0A                         LOADL_quick   ; inline operand = 10
  $AD9F  8F 10                      BYTE_ADD_imm1          +16
  $ADA1  D3                         BYTE_DEREF
  $ADA2  16                         LOADR_quick   ; inline operand = 6
  $ADA3  C6                         UCMPLT
  $ADA4  D7 B2 AD                   JUMPT_abs              $ADB2
 >$ADA7  08                         LOADL_quick   ; inline operand = 8
  $ADA8  8B 14                      BYTE_LOADR_imm1        +20
  $ADAA  B5                         MULT
  $ADAB  B3                         PUSHL
  $ADAC  05                         LOADL_quick   ; inline operand = 5
  $ADAD  B4                         POPR
  $ADAE  C8                         UCMPGT
  $ADAF  D8 CE AD                   JUMPF_abs              $ADCE
 >$ADB2  0B                         LOADL_quick   ; inline operand = 11
  $ADB3  72                         ADD_qimm   ; inline operand = 2
 >$ADB4  2B                         STORE_quick   ; inline operand = 11
  $ADB5  0B                         LOADL_quick   ; inline operand = 11
  $ADB6  B0                         DEREF
  $ADB7  2A                         STORE_quick   ; inline operand = 10
  $ADB8  D7 73 AD                   JUMPT_abs              $AD73
  $ADBB  40                         LOADL_qimm   ; inline operand = 0
  $ADBC  CF                         RETURN
 >$ADBD  8D 1E                      BYTE_PUSH_imm1         +30
  $ADBF  3A                         PUSH_quick   ; inline operand = 10
  $ADC0  8E 2F AC                   PUSH_imm2              $AC2F
  $ADC3  8E F0 00                   PUSH_imm2              $00F0
  $ADC6  62                         PUSH_qimm   ; inline operand = 2
  $ADC7  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
  $ADCB  D8 B2 AD                   JUMPF_abs              $ADB2
 >$ADCE  8D 30                      BYTE_PUSH_imm1         +48
  $ADD0  3A                         PUSH_quick   ; inline operand = 10
  $ADD1  8E D6 AC                   PUSH_imm2              $ACD6
  $ADD4  8E F0 00                   PUSH_imm2              $00F0
  $ADD7  62                         PUSH_qimm   ; inline operand = 2
  $ADD8  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $ADDC  72                         ADD_qimm   ; inline operand = 2
  $ADDD  B4                         POPR
  $ADDE  B3                         PUSHL
  $ADDF  D3                         BYTE_DEREF
  $ADE0  DB                         OR
  $ADE1  D4                         BYTE_POPSTORE
  $ADE2  3A                         PUSH_quick   ; inline operand = 10
  $ADE3  8E D6 AC                   PUSH_imm2              $ACD6
  $ADE6  8E F0 00                   PUSH_imm2              $00F0
  $ADE9  62                         PUSH_qimm   ; inline operand = 2
  $ADEA  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $ADEE  24                         STORE_quick   ; inline operand = 4
  $ADEF  34                         PUSH_quick   ; inline operand = 4
  $ADF0  E9 CF A1 02                CALL_abs_imm1          $A1CF (ai_deploy_and_announce) {bytecode}, $02
  $ADF4  AC 53 93                   CALL_abs               $9353 (draw_battle_status) {native}
  $ADF7  41                         LOADL_qimm   ; inline operand = 1
  $ADF8  CF                         RETURN

; ============================================================
; sub $ADF9   (frame_off=-1, body @ $ADFE)
; ============================================================
  $ADFE  61                         PUSH_qimm   ; inline operand = 1
  $ADFF  AA 90 7A                   PUSH_abs               $7A90 (cur_officer)
  $AE02  E9 16 8A 04                CALL_abs_imm1          $8A16 (officer_stat) {native}, $04
  $AE06  A2 FF FF                   BYTE_STORE_far         $FFFF
  $AE09  A5 8E 7A                   BYTE_LOADL_abs         $7A8E (work_cell_y)
  $AE0C  B3                         PUSHL
  $AE0D  A5 8F 7A                   BYTE_LOADL_abs         $7A8F (work_cell_x)
  $AE10  B3                         PUSHL
  $AE11  E9 28 97 04                CALL_abs_imm1          $9728 (cell_targeted) {native}, $04
  $AE15  D8 3C AE                   JUMPF_abs              $AE3C
  $AE18  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $AE1B  8B 28                      BYTE_LOADR_imm1        +40
  $AE1D  C9                         UCMPGE
  $AE1E  D8 3C AE                   JUMPF_abs              $AE3C
  $AE21  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $AE24  B3                         PUSHL
  $AE25  E9 97 DC 02                CALL_abs_imm1          $DC97 (roll_percent) {bytecode}, $02
  $AE29  D8 3C AE                   JUMPF_abs              $AE3C
  $AE2C  AA 92 7A                   PUSH_abs               $7A92 (cur_roster_node)
  $AE2F  8E 4F B0                   PUSH_imm2              $B04F
  $AE32  8E E2 00                   PUSH_imm2              $00E2
  $AE35  62                         PUSH_qimm   ; inline operand = 2
  $AE36  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $AE3A  41                         LOADL_qimm   ; inline operand = 1
  $AE3B  CF                         RETURN
 >$AE3C  40                         LOADL_qimm   ; inline operand = 0
  $AE3D  CF                         RETURN

; ============================================================
; sub $AE3E   (frame_off=+0, body @ $AE43)
; ============================================================
  $AE43  AA 66 7A                   PUSH_abs               $7A66 (player_side)
  $AE46  E9 6A 88 02                CALL_abs_imm1          $886A (roster_leader) {native}, $02
  $AE4A  A6 90 7A                   LOADR_abs              $7A90 (cur_officer)
  $AE4D  C0                         CMPEQ
  $AE4E  D8 77 AE                   JUMPF_abs              $AE77
  $AE51  A4 90 7A                   LOADL_abs              $7A90 (cur_officer)
  $AE54  8F 10                      BYTE_ADD_imm1          +16
  $AE56  D3                         BYTE_DEREF
  $AE57  B3                         PUSHL
  $AE58  A5 8E 7A                   BYTE_LOADL_abs         $7A8E (work_cell_y)
  $AE5B  B3                         PUSHL
  $AE5C  A5 8F 7A                   BYTE_LOADL_abs         $7A8F (work_cell_x)
  $AE5F  B3                         PUSHL
  $AE60  E9 E0 88 04                CALL_abs_imm1          $88E0 (sum_adjacent_enemies) {native}, $04
  $AE64  51                         LOADR_qimm   ; inline operand = 1
  $AE65  BE                         URSHIFT
  $AE66  B4                         POPR
  $AE67  C8                         UCMPGT
  $AE68  D8 71 AE                   JUMPF_abs              $AE71
  $AE6B  AC EC AF                   CALL_abs               $AFEC (above_avg_troops) {bytecode}
  $AE6E  D8 75 AE                   JUMPF_abs              $AE75
 >$AE71  40                         LOADL_qimm   ; inline operand = 0
  $AE72  D6 76 AE                   JUMP_abs               $AE76
 >$AE75  41                         LOADL_qimm   ; inline operand = 1
 >$AE76  CF                         RETURN
 >$AE77  AA 90 7A                   PUSH_abs               $7A90 (cur_officer)
  $AE7A  E9 D1 B0 02                CALL_abs_imm1          $B0D1 (officer_can_advance) {bytecode}, $02
  $AE7E  D8 89 AE                   JUMPF_abs              $AE89
  $AE81  A4 98 7A                   LOADL_abs              $7A98 (ai_strategy)
  $AE84  54                         LOADR_qimm   ; inline operand = 4
  $AE85  C1                         CMPNE
  $AE86  D7 8D AE                   JUMPT_abs              $AE8D
 >$AE89  40                         LOADL_qimm   ; inline operand = 0
  $AE8A  D6 8E AE                   JUMP_abs               $AE8E
 >$AE8D  41                         LOADL_qimm   ; inline operand = 1
 >$AE8E  CF                         RETURN

; ============================================================
; sub $AE8F   (frame_off=+0, body @ $AE94)
; ============================================================
  $AE94  AA 6C 7A                   PUSH_abs               $7A6C (battle_prefecture)
  $AE97  8E 03 A0                   PUSH_imm2              $A003 (battle_ui_dispatch2)
  $AE9A  8E F0 00                   PUSH_imm2              $00F0
  $AE9D  62                         PUSH_qimm   ; inline operand = 2
  $AE9E  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $AEA2  B3                         PUSHL
  $AEA3  61                         PUSH_qimm   ; inline operand = 1
  $AEA4  60                         PUSH_qimm   ; inline operand = 0
  $AEA5  8E 4A AC                   PUSH_imm2              $AC4A
  $AEA8  8E F0 00                   PUSH_imm2              $00F0
  $AEAB  62                         PUSH_qimm   ; inline operand = 2
  $AEAC  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
  $AEB0  B4                         POPR
  $AEB1  C2                         SCMPLT
  $AEB2  D8 BD AE                   JUMPF_abs              $AEBD
  $AEB5  AC 66 B6                   CALL_abs               $B666 (try_charge_castle) {bytecode}
  $AEB8  D8 BD AE                   JUMPF_abs              $AEBD
  $AEBB  41                         LOADL_qimm   ; inline operand = 1
  $AEBC  CF                         RETURN
 >$AEBD  40                         LOADL_qimm   ; inline operand = 0
  $AEBE  CF                         RETURN

; ============================================================
; sub $AEBF   (frame_off=+0, body @ $AEC4)
; ============================================================
  $AEC4  A4 66 7A                   LOADL_abs              $7A66 (player_side)
  $AEC7  D7 F6 AE                   JUMPT_abs              $AEF6
  $AECA  60                         PUSH_qimm   ; inline operand = 0
  $AECB  E9 6A 88 02                CALL_abs_imm1          $886A (roster_leader) {native}, $02
  $AECF  A6 90 7A                   LOADR_abs              $7A90 (cur_officer)
  $AED2  C0                         CMPEQ
  $AED3  D8 DE AE                   JUMPF_abs              $AEDE
  $AED6  AC 66 B6                   CALL_abs               $B666 (try_charge_castle) {bytecode}
  $AED9  D8 F1 AE                   JUMPF_abs              $AEF1
  $AEDC  41                         LOADL_qimm   ; inline operand = 1
  $AEDD  CF                         RETURN
 >$AEDE  A5 8E 7A                   BYTE_LOADL_abs         $7A8E (work_cell_y)
  $AEE1  B3                         PUSHL
  $AEE2  A5 8F 7A                   BYTE_LOADL_abs         $7A8F (work_cell_x)
  $AEE5  B3                         PUSHL
  $AEE6  E9 78 89 04                CALL_abs_imm1          $8978 (cell_terrain) {native}, $04
  $AEEA  58                         LOADR_qimm   ; inline operand = 8
  $AEEB  C0                         CMPEQ
  $AEEC  D8 F1 AE                   JUMPF_abs              $AEF1
  $AEEF  40                         LOADL_qimm   ; inline operand = 0
  $AEF0  CF                         RETURN
 >$AEF1  AC DA A5                   CALL_abs               $A5DA (ai_reinforce) {bytecode}
  $AEF4  41                         LOADL_qimm   ; inline operand = 1
  $AEF5  CF                         RETURN
 >$AEF6  61                         PUSH_qimm   ; inline operand = 1
  $AEF7  E9 6A 88 02                CALL_abs_imm1          $886A (roster_leader) {native}, $02
  $AEFB  A6 90 7A                   LOADR_abs              $7A90 (cur_officer)
  $AEFE  C0                         CMPEQ
  $AEFF  D8 2D AF                   JUMPF_abs              $AF2D
  $AF02  61                         PUSH_qimm   ; inline operand = 1
  $AF03  61                         PUSH_qimm   ; inline operand = 1
  $AF04  8E 4A AC                   PUSH_imm2              $AC4A
  $AF07  8E F0 00                   PUSH_imm2              $00F0
  $AF0A  62                         PUSH_qimm   ; inline operand = 2
  $AF0B  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
  $AF0F  51                         LOADR_qimm   ; inline operand = 1
  $AF10  C4                         SCMPGT
  $AF11  D8 29 AF                   JUMPF_abs              $AF29
  $AF14  A4 6A 7A                   LOADL_abs              $7A6A (side1_officer)
  $AF17  D3                         BYTE_DEREF
  $AF18  B3                         PUSHL
  $AF19  AA 92 7A                   PUSH_abs               $7A92 (cur_roster_node)
  $AF1C  8E 8F B1                   PUSH_imm2              $B18F
  $AF1F  8E E2 00                   PUSH_imm2              $00E2
  $AF22  62                         PUSH_qimm   ; inline operand = 2
  $AF23  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
  $AF27  41                         LOADL_qimm   ; inline operand = 1
  $AF28  CF                         RETURN
 >$AF29  AC 8F AE                   CALL_abs               $AE8F (ai_retreat_if_crowded) {bytecode}
  $AF2C  CF                         RETURN
 >$AF2D  61                         PUSH_qimm   ; inline operand = 1
  $AF2E  61                         PUSH_qimm   ; inline operand = 1
  $AF2F  8E 4A AC                   PUSH_imm2              $AC4A
  $AF32  8E F0 00                   PUSH_imm2              $00F0
  $AF35  62                         PUSH_qimm   ; inline operand = 2
  $AF36  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
  $AF3A  51                         LOADR_qimm   ; inline operand = 1
  $AF3B  C4                         SCMPGT
  $AF3C  D8 5A AF                   JUMPF_abs              $AF5A
  $AF3F  AC DA A5                   CALL_abs               $A5DA (ai_reinforce) {bytecode}
  $AF42  D7 58 AF                   JUMPT_abs              $AF58
  $AF45  A4 6A 7A                   LOADL_abs              $7A6A (side1_officer)
  $AF48  D3                         BYTE_DEREF
  $AF49  B3                         PUSHL
  $AF4A  AA 92 7A                   PUSH_abs               $7A92 (cur_roster_node)
  $AF4D  8E 8F B1                   PUSH_imm2              $B18F
  $AF50  8E E2 00                   PUSH_imm2              $00E2
  $AF53  62                         PUSH_qimm   ; inline operand = 2
  $AF54  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
 >$AF58  41                         LOADL_qimm   ; inline operand = 1
  $AF59  CF                         RETURN
 >$AF5A  AC 8F AE                   CALL_abs               $AE8F (ai_retreat_if_crowded) {bytecode}
  $AF5D  CF                         RETURN

; ============================================================
; sub $AF5E   (frame_off=+0, body @ $AF63)
; ============================================================
  $AF63  A4 98 7A                   LOADL_abs              $7A98 (ai_strategy)
  $AF66  D7 6B AF                   JUMPT_abs              $AF6B
  $AF69  40                         LOADL_qimm   ; inline operand = 0
  $AF6A  CF                         RETURN
 >$AF6B  AC 3E AE                   CALL_abs               $AE3E (ai_should_hold) {bytecode}
  $AF6E  D8 79 AF                   JUMPF_abs              $AF79
  $AF71  AC BF AE                   CALL_abs               $AEBF (ai_leader_action) {bytecode}
  $AF74  D8 79 AF                   JUMPF_abs              $AF79
  $AF77  41                         LOADL_qimm   ; inline operand = 1
  $AF78  CF                         RETURN
 >$AF79  AC F9 AD                   CALL_abs               $ADF9 (ai_try_ranged) {bytecode}
  $AF7C  D7 99 AF                   JUMPT_abs              $AF99
  $AF7F  AC BC AC                   CALL_abs               $ACBC (ai_dispatch_reinforcement) {bytecode}
  $AF82  D7 99 AF                   JUMPT_abs              $AF99
  $AF85  AA 66 7A                   PUSH_abs               $7A66 (player_side)
  $AF88  E9 6A 88 02                CALL_abs_imm1          $886A (roster_leader) {native}, $02
  $AF8C  A6 90 7A                   LOADR_abs              $7A90 (cur_officer)
  $AF8F  C0                         CMPEQ
  $AF90  D8 9B AF                   JUMPF_abs              $AF9B
  $AF93  AC EB AB                   CALL_abs               $ABEB (ai_maybe_flee) {bytecode}
  $AF96  D8 9B AF                   JUMPF_abs              $AF9B
 >$AF99  41                         LOADL_qimm   ; inline operand = 1
  $AF9A  CF                         RETURN
 >$AF9B  40                         LOADL_qimm   ; inline operand = 0
  $AF9C  CF                         RETURN

; ============================================================
; sub $AF9D   (frame_off=+0, body @ $AFA2)
; ============================================================
  $AFA2  AC 24 90                   CALL_abs               $9024 (draw_action_prompt) {native}
  $AFA5  A4 92 7A                   LOADL_abs              $7A92 (cur_roster_node)
  $AFA8  76                         ADD_qimm   ; inline operand = 6
  $AFA9  D3                         BYTE_DEREF
  $AFAA  B3                         PUSHL
  $AFAB  A4 92 7A                   LOADL_abs              $7A92 (cur_roster_node)
  $AFAE  75                         ADD_qimm   ; inline operand = 5
  $AFAF  D3                         BYTE_DEREF
  $AFB0  B3                         PUSHL
  $AFB1  E9 F0 8F 04                CALL_abs_imm1          $8FF0 (set_unit_screen_pos) {native}, $04
  $AFB5  61                         PUSH_qimm   ; inline operand = 1
  $AFB6  E9 3D 8F 02                CALL_abs_imm1          $8F3D (toggle_cursor_sprite) {native}, $02
  $AFBA  AC 24 90                   CALL_abs               $9024 (draw_action_prompt) {native}
  $AFBD  60                         PUSH_qimm   ; inline operand = 0
  $AFBE  E9 3D 8F 02                CALL_abs_imm1          $8F3D (toggle_cursor_sprite) {native}, $02
  $AFC2  AA 90 7A                   PUSH_abs               $7A90 (cur_officer)
  $AFC5  60                         PUSH_qimm   ; inline operand = 0
  $AFC6  A4 94 7A                   LOADL_abs              $7A94 (msg_win_y)
  $AFC9  D0                         INC
  $AFCA  B3                         PUSHL
  $AFCB  A4 96 7A                   LOADL_abs              $7A96 (msg_win_x)
  $AFCE  D0                         INC
  $AFCF  B3                         PUSHL
  $AFD0  E9 0A D5 08                CALL_abs_imm1          $D50A (draw_char_tiles) {bytecode}, $08
  $AFD4  8E C8 BA                   PUSH_imm2              $BAC8 (msg_tactics)
  $AFD7  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
  $AFDB  AC 5E AF                   CALL_abs               $AF5E (ai_decide_action) {bytecode}
  $AFDE  D7 EB AF                   JUMPT_abs              $AFEB
  $AFE1  A4 98 7A                   LOADL_abs              $7A98 (ai_strategy)
  $AFE4  D2                         LSHIFT1
  $AFE5  8C B8 BA                   LOADR_imm2             $BAB8 (dispatch_ai_planner)
  $AFE8  BB                         ADD
  $AFE9  B0                         DEREF
  $AFEA  DD                         CALLPTR
 >$AFEB  CF                         RETURN

; ============================================================
; sub $AFEC   (frame_off=+0, body @ $AFF1)
; ============================================================
  $AFF1  61                         PUSH_qimm   ; inline operand = 1
  $AFF2  AA 66 7A                   PUSH_abs               $7A66 (player_side)
  $AFF5  8E 4A AC                   PUSH_imm2              $AC4A
  $AFF8  8E F0 00                   PUSH_imm2              $00F0
  $AFFB  62                         PUSH_qimm   ; inline operand = 2
  $AFFC  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
  $B000  D2                         LSHIFT1
  $B001  B3                         PUSHL
  $B002  61                         PUSH_qimm   ; inline operand = 1
  $B003  AA 66 7A                   PUSH_abs               $7A66 (player_side)
  $B006  8E 95 AC                   PUSH_imm2              $AC95
  $B009  8E F0 00                   PUSH_imm2              $00F0
  $B00C  62                         PUSH_qimm   ; inline operand = 2
  $B00D  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
  $B011  B4                         POPR
  $B012  B8                         UDIV
  $B013  B3                         PUSHL
  $B014  A4 90 7A                   LOADL_abs              $7A90 (cur_officer)
  $B017  8F 10                      BYTE_ADD_imm1          +16
  $B019  D3                         BYTE_DEREF
  $B01A  B4                         POPR
  $B01B  C9                         UCMPGE
  $B01C  CF                         RETURN

; ============================================================
; sub $B01D   (frame_off=-4, body @ $B022)
; ============================================================
  $B022  A4 66 7A                   LOADL_abs              $7A66 (player_side)
  $B025  2B                         STORE_quick   ; inline operand = 11
  $B026  41                         LOADL_qimm   ; inline operand = 1
  $B027  CD                         SWAP
  $B028  A4 66 7A                   LOADL_abs              $7A66 (player_side)
  $B02B  DC                         XOR
  $B02C  A8 66 7A                   STORE_abs              $7A66 (player_side)
  $B02F  3D                         PUSH_quick   ; inline operand = 13
  $B030  3C                         PUSH_quick   ; inline operand = 12
  $B031  E9 61 B1 04                CALL_abs_imm1          $B161 (threat_at) {bytecode}, $04
  $B035  51                         LOADR_qimm   ; inline operand = 1
  $B036  BE                         URSHIFT
  $B037  2A                         STORE_quick   ; inline operand = 10
  $B038  0B                         LOADL_quick   ; inline operand = 11
  $B039  A8 66 7A                   STORE_abs              $7A66 (player_side)
  $B03C  A5 8E 7A                   BYTE_LOADL_abs         $7A8E (work_cell_y)
  $B03F  B3                         PUSHL
  $B040  A5 8F 7A                   BYTE_LOADL_abs         $7A8F (work_cell_x)
  $B043  B3                         PUSHL
  $B044  E9 14 97 04                CALL_abs_imm1          $9714 (cell_reachable) {native}, $04
  $B048  D8 5F B0                   JUMPF_abs              $B05F
  $B04B  AA 90 7A                   PUSH_abs               $7A90 (cur_officer)
  $B04E  8E F4 AA                   PUSH_imm2              $AAF4
  $B051  8E F0 00                   PUSH_imm2              $00F0
  $B054  62                         PUSH_qimm   ; inline operand = 2
  $B055  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $B059  51                         LOADR_qimm   ; inline operand = 1
  $B05A  BF                         SRSHIFT
  $B05B  CD                         SWAP
  $B05C  0A                         LOADL_quick   ; inline operand = 10
  $B05D  BC                         SUB
  $B05E  2A                         STORE_quick   ; inline operand = 10
 >$B05F  0C                         LOADL_quick   ; inline operand = 12
  $B060  B0                         DEREF
  $B061  B3                         PUSHL
  $B062  8E F4 AA                   PUSH_imm2              $AAF4
  $B065  8E F0 00                   PUSH_imm2              $00F0
  $B068  62                         PUSH_qimm   ; inline operand = 2
  $B069  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $B06D  B3                         PUSHL
  $B06E  0A                         LOADL_quick   ; inline operand = 10
  $B06F  B4                         POPR
  $B070  C8                         UCMPGT
  $B071  CF                         RETURN

; ============================================================
; sub $B072   (frame_off=+0, body @ $B077)
; ============================================================
  $B077  AA 66 7A                   PUSH_abs               $7A66 (player_side)
  $B07A  E9 2E 88 02                CALL_abs_imm1          $882E (find_side_free_officer) {native}, $02
  $B07E  A6 92 7A                   LOADR_abs              $7A92 (cur_roster_node)
  $B081  C1                         CMPNE
  $B082  D8 8D B0                   JUMPF_abs              $B08D
  $B085  63                         PUSH_qimm   ; inline operand = 3
  $B086  E9 2E B4 02                CALL_abs_imm1          $B42E (try_ai_action) {bytecode}, $02
  $B08A  D7 99 B0                   JUMPT_abs              $B099
 >$B08D  60                         PUSH_qimm   ; inline operand = 0
  $B08E  E9 2E B4 02                CALL_abs_imm1          $B42E (try_ai_action) {bytecode}, $02
  $B092  D7 99 B0                   JUMPT_abs              $B099
  $B095  40                         LOADL_qimm   ; inline operand = 0
  $B096  D6 9A B0                   JUMP_abs               $B09A
 >$B099  41                         LOADL_qimm   ; inline operand = 1
 >$B09A  CF                         RETURN

; ============================================================
; sub $B09B   (frame_off=+0, body @ $B0A0)
; ============================================================
  $B0A0  62                         PUSH_qimm   ; inline operand = 2
  $B0A1  E9 99 B2 02                CALL_abs_imm1          $B299 (action_precondition) {bytecode}, $02
  $B0A5  D8 AD B0                   JUMPF_abs              $B0AD
  $B0A8  3C                         PUSH_quick   ; inline operand = 12
  $B0A9  62                         PUSH_qimm   ; inline operand = 2
  $B0AA  D6 CC B0                   JUMP_abs               $B0CC
 >$B0AD  64                         PUSH_qimm   ; inline operand = 4
  $B0AE  E9 99 B2 02                CALL_abs_imm1          $B299 (action_precondition) {bytecode}, $02
  $B0B2  D8 CA B0                   JUMPF_abs              $B0CA
  $B0B5  62                         PUSH_qimm   ; inline operand = 2
  $B0B6  AA 90 7A                   PUSH_abs               $7A90 (cur_officer)
  $B0B9  E9 16 8A 04                CALL_abs_imm1          $8A16 (officer_stat) {native}, $04
  $B0BD  B3                         PUSHL
  $B0BE  E9 97 DC 02                CALL_abs_imm1          $DC97 (roll_percent) {bytecode}, $02
  $B0C2  D8 CA B0                   JUMPF_abs              $B0CA
  $B0C5  3C                         PUSH_quick   ; inline operand = 12
  $B0C6  64                         PUSH_qimm   ; inline operand = 4
  $B0C7  D6 CC B0                   JUMP_abs               $B0CC
 >$B0CA  3C                         PUSH_quick   ; inline operand = 12
  $B0CB  60                         PUSH_qimm   ; inline operand = 0
 >$B0CC  E9 FB B1 04                CALL_abs_imm1          $B1FB (execute_attack) {bytecode}, $04
  $B0D0  CF                         RETURN

; ============================================================
; sub $B0D1   (frame_off=+0, body @ $B0D6)
; ============================================================
  $B0D6  0C                         LOADL_quick   ; inline operand = 12
  $B0D7  8F 10                      BYTE_ADD_imm1          +16
  $B0D9  D3                         BYTE_DEREF
  $B0DA  D7 F1 B0                   JUMPT_abs              $B0F1
  $B0DD  60                         PUSH_qimm   ; inline operand = 0
  $B0DE  3C                         PUSH_quick   ; inline operand = 12
  $B0DF  E9 16 8A 04                CALL_abs_imm1          $8A16 (officer_stat) {native}, $04
  $B0E3  B3                         PUSHL
  $B0E4  89 6E                      BYTE_LOADL_imm1        +110
  $B0E6  B4                         POPR
  $B0E7  BC                         SUB
  $B0E8  B3                         PUSHL
  $B0E9  0C                         LOADL_quick   ; inline operand = 12
  $B0EA  75                         ADD_qimm   ; inline operand = 5
  $B0EB  D3                         BYTE_DEREF
  $B0EC  B4                         POPR
  $B0ED  C6                         UCMPLT
  $B0EE  D7 F5 B0                   JUMPT_abs              $B0F5
 >$B0F1  40                         LOADL_qimm   ; inline operand = 0
  $B0F2  D6 F6 B0                   JUMP_abs               $B0F6
 >$B0F5  41                         LOADL_qimm   ; inline operand = 1
 >$B0F6  CF                         RETURN

; ============================================================
; sub $B0F7   (frame_off=-4, body @ $B0FC)
; ============================================================
  $B0FC  AA 66 7A                   PUSH_abs               $7A66 (player_side)
  $B0FF  E9 2E 88 02                CALL_abs_imm1          $882E (find_side_free_officer) {native}, $02
  $B103  2B                         STORE_quick   ; inline operand = 11
  $B104  D7 09 B1                   JUMPT_abs              $B109
  $B107  40                         LOADL_qimm   ; inline operand = 0
  $B108  CF                         RETURN
 >$B109  41                         LOADL_qimm   ; inline operand = 1
  $B10A  2A                         STORE_quick   ; inline operand = 10
 >$B10B  3A                         PUSH_quick   ; inline operand = 10
  $B10C  0B                         LOADL_quick   ; inline operand = 11
  $B10D  76                         ADD_qimm   ; inline operand = 6
  $B10E  D3                         BYTE_DEREF
  $B10F  B3                         PUSHL
  $B110  0B                         LOADL_quick   ; inline operand = 11
  $B111  75                         ADD_qimm   ; inline operand = 5
  $B112  D3                         BYTE_DEREF
  $B113  B3                         PUSHL
  $B114  E9 D8 9B 06                CALL_abs_imm1          $9BD8 (move_cursor_dir) {native}, $06
  $B118  AA 28 7F                   PUSH_abs               $7F28 (cur_cell_y)
  $B11B  AA 26 7F                   PUSH_abs               $7F26 (cur_cell_x)
  $B11E  E9 B7 88 04                CALL_abs_imm1          $88B7 (unit_at_cell) {native}, $04
  $B122  A6 92 7A                   LOADR_abs              $7A92 (cur_roster_node)
  $B125  C0                         CMPEQ
  $B126  D8 2B B1                   JUMPF_abs              $B12B
  $B129  41                         LOADL_qimm   ; inline operand = 1
  $B12A  CF                         RETURN
 >$B12B  0A                         LOADL_quick   ; inline operand = 10
  $B12C  D0                         INC
  $B12D  2A                         STORE_quick   ; inline operand = 10
  $B12E  0A                         LOADL_quick   ; inline operand = 10
  $B12F  56                         LOADR_qimm   ; inline operand = 6
  $B130  C7                         UCMPLE
  $B131  D7 0B B1                   JUMPT_abs              $B10B
  $B134  40                         LOADL_qimm   ; inline operand = 0
  $B135  CF                         RETURN

; ============================================================
; sub $B136   (frame_off=-2, body @ $B13B)
; ============================================================
  $B13B  61                         PUSH_qimm   ; inline operand = 1
  $B13C  AA 66 7A                   PUSH_abs               $7A66 (player_side)
  $B13F  8E 4A AC                   PUSH_imm2              $AC4A
  $B142  8E F0 00                   PUSH_imm2              $00F0
  $B145  62                         PUSH_qimm   ; inline operand = 2
  $B146  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
  $B14A  8A 47 79                   LOADL_imm2             $7947 (officer_list_buf)
  $B14D  D6 52 B1                   JUMP_abs               $B152
 >$B150  0B                         LOADL_quick   ; inline operand = 11
  $B151  72                         ADD_qimm   ; inline operand = 2
 >$B152  2B                         STORE_quick   ; inline operand = 11
  $B153  0B                         LOADL_quick   ; inline operand = 11
  $B154  B0                         DEREF
  $B155  D7 50 B1                   JUMPT_abs              $B150
  $B158  0B                         LOADL_quick   ; inline operand = 11
  $B159  8F FE                      BYTE_ADD_imm1          -2
  $B15B  B0                         DEREF
  $B15C  A6 90 7A                   LOADR_abs              $7A90 (cur_officer)
  $B15F  C0                         CMPEQ
  $B160  CF                         RETURN

; ============================================================
; sub $B161   (frame_off=+0, body @ $B166)
; ============================================================
  $B166  3D                         PUSH_quick   ; inline operand = 13
  $B167  3C                         PUSH_quick   ; inline operand = 12
  $B168  8E 21 B7                   PUSH_imm2              $B721
  $B16B  8E E2 00                   PUSH_imm2              $00E2
  $B16E  62                         PUSH_qimm   ; inline operand = 2
  $B16F  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
  $B173  8E C2 B6                   PUSH_imm2              $B6C2
  $B176  8E E2 00                   PUSH_imm2              $00E2
  $B179  62                         PUSH_qimm   ; inline operand = 2
  $B17A  E9 18 C1 06                CALL_abs_imm1          $C118 (call_in_bank) {native}, $06
  $B17E  CF                         RETURN

; ============================================================
; sub $B17F   (frame_off=-2, body @ $B184)
; ============================================================
  $B184  41                         LOADL_qimm   ; inline operand = 1
  $B185  2B                         STORE_quick   ; inline operand = 11
 >$B186  3B                         PUSH_quick   ; inline operand = 11
  $B187  A5 8E 7A                   BYTE_LOADL_abs         $7A8E (work_cell_y)
  $B18A  B3                         PUSHL
  $B18B  A5 8F 7A                   BYTE_LOADL_abs         $7A8F (work_cell_x)
  $B18E  B3                         PUSHL
  $B18F  E9 D8 9B 06                CALL_abs_imm1          $9BD8 (move_cursor_dir) {native}, $06
  $B193  8C FF 00                   LOADR_imm2             $00FF
  $B196  C1                         CMPNE
  $B197  D8 B9 B1                   JUMPF_abs              $B1B9
  $B19A  AA 66 7A                   PUSH_abs               $7A66 (player_side)
  $B19D  AA 28 7F                   PUSH_abs               $7F28 (cur_cell_y)
  $B1A0  AA 26 7F                   PUSH_abs               $7F26 (cur_cell_x)
  $B1A3  E9 3B 97 06                CALL_abs_imm1          $973B (cell_side_occupied) {native}, $06
  $B1A7  D8 B9 B1                   JUMPF_abs              $B1B9
  $B1AA  AA 28 7F                   PUSH_abs               $7F28 (cur_cell_y)
  $B1AD  AA 26 7F                   PUSH_abs               $7F26 (cur_cell_x)
  $B1B0  E9 28 97 04                CALL_abs_imm1          $9728 (cell_targeted) {native}, $04
  $B1B4  D8 B9 B1                   JUMPF_abs              $B1B9
  $B1B7  41                         LOADL_qimm   ; inline operand = 1
  $B1B8  CF                         RETURN
 >$B1B9  0B                         LOADL_quick   ; inline operand = 11
  $B1BA  D0                         INC
  $B1BB  2B                         STORE_quick   ; inline operand = 11
  $B1BC  0B                         LOADL_quick   ; inline operand = 11
  $B1BD  56                         LOADR_qimm   ; inline operand = 6
  $B1BE  C7                         UCMPLE
  $B1BF  D7 86 B1                   JUMPT_abs              $B186
  $B1C2  40                         LOADL_qimm   ; inline operand = 0
  $B1C3  CF                         RETURN

; ============================================================
; sub $B1C4   (frame_off=+0, body @ $B1C9)
; ============================================================
  $B1C9  AC 7F B1                   CALL_abs               $B17F (enemy_adjacent_untargeted) {bytecode}
  $B1CC  D8 EC B1                   JUMPF_abs              $B1EC
  $B1CF  61                         PUSH_qimm   ; inline operand = 1
  $B1D0  AA 90 7A                   PUSH_abs               $7A90 (cur_officer)
  $B1D3  E9 16 8A 04                CALL_abs_imm1          $8A16 (officer_stat) {native}, $04
  $B1D7  8B 27                      BYTE_LOADR_imm1        +39
  $B1D9  C8                         UCMPGT
  $B1DA  D8 EC B1                   JUMPF_abs              $B1EC
  $B1DD  AA 92 7A                   PUSH_abs               $7A92 (cur_roster_node)
  $B1E0  8E 4F B0                   PUSH_imm2              $B04F
  $B1E3  8E E2 00                   PUSH_imm2              $00E2
  $B1E6  62                         PUSH_qimm   ; inline operand = 2
  $B1E7  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $B1EB  CF                         RETURN
 >$B1EC  AA 92 7A                   PUSH_abs               $7A92 (cur_roster_node)
  $B1EF  8E 2F B0                   PUSH_imm2              $B02F
  $B1F2  8E E2 00                   PUSH_imm2              $00E2
  $B1F5  62                         PUSH_qimm   ; inline operand = 2
  $B1F6  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $B1FA  CF                         RETURN

; ============================================================
; sub $B1FB   (frame_off=+0, body @ $B200)
; ============================================================
  $B200  0C                         LOADL_quick   ; inline operand = 12
  $B201  D5 00 00 05 00 3E B2 12 B2 3F B2 50 ... SWITCH_contig          limit=5   ; .table 5 word targets (contiguous); SWITCH 0=>$B212 1=>$B23F 2=>$B250 3=>$B259 4=>$B266 default=>$B23E
 >$B212  60                         PUSH_qimm   ; inline operand = 0
  $B213  AA 92 7A                   PUSH_abs               $7A92 (cur_roster_node)
  $B216  E9 CD 86 04                CALL_abs_imm1          $86CD (stat_tier) {native}, $04
  $B21A  B3                         PUSHL
  $B21B  0D                         LOADL_quick   ; inline operand = 13
  $B21C  76                         ADD_qimm   ; inline operand = 6
  $B21D  D3                         BYTE_DEREF
  $B21E  B3                         PUSHL
  $B21F  0D                         LOADL_quick   ; inline operand = 13
  $B220  75                         ADD_qimm   ; inline operand = 5
  $B221  D3                         BYTE_DEREF
  $B222  B3                         PUSHL
  $B223  A5 8E 7A                   BYTE_LOADL_abs         $7A8E (work_cell_y)
  $B226  B3                         PUSHL
  $B227  A5 8F 7A                   BYTE_LOADL_abs         $7A8F (work_cell_x)
  $B22A  B3                         PUSHL
  $B22B  E9 A5 8F 0A                CALL_abs_imm1          $8FA5 (animate_clash) {native}, $0A
  $B22F  3D                         PUSH_quick   ; inline operand = 13
  $B230  AA 92 7A                   PUSH_abs               $7A92 (cur_roster_node)
  $B233  8E 31 BB                   PUSH_imm2              $BB31
 >$B236  8E E2 00                   PUSH_imm2              $00E2
  $B239  62                         PUSH_qimm   ; inline operand = 2
  $B23A  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
 >$B23E  CF                         RETURN
 >$B23F  AA 92 7A                   PUSH_abs               $7A92 (cur_roster_node)
  $B242  8E A0 B9                   PUSH_imm2              $B9A0
 >$B245  8E E2 00                   PUSH_imm2              $00E2
  $B248  62                         PUSH_qimm   ; inline operand = 2
  $B249  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $B24D  D6 3E B2                   JUMP_abs               $B23E
 >$B250  AA 92 7A                   PUSH_abs               $7A92 (cur_roster_node)
  $B253  8E C4 B7                   PUSH_imm2              $B7C4
  $B256  D6 45 B2                   JUMP_abs               $B245
 >$B259  AC 24 90                   CALL_abs               $9024 (draw_action_prompt) {native}
  $B25C  3D                         PUSH_quick   ; inline operand = 13
  $B25D  AA 92 7A                   PUSH_abs               $7A92 (cur_roster_node)
  $B260  8E B1 B5                   PUSH_imm2              $B5B1
  $B263  D6 36 B2                   JUMP_abs               $B236
 >$B266  AA 90 7A                   PUSH_abs               $7A90 (cur_officer)
  $B269  8E AB B2                   PUSH_imm2              $B2AB
  $B26C  8E E2 00                   PUSH_imm2              $00E2
  $B26F  62                         PUSH_qimm   ; inline operand = 2
  $B270  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $B274  AA 28 7F                   PUSH_abs               $7F28 (cur_cell_y)
  $B277  AA 26 7F                   PUSH_abs               $7F26 (cur_cell_x)
  $B27A  62                         PUSH_qimm   ; inline operand = 2
  $B27B  AA 90 7A                   PUSH_abs               $7A90 (cur_officer)
  $B27E  E9 16 8A 04                CALL_abs_imm1          $8A16 (officer_stat) {native}, $04
  $B282  B3                         PUSHL
  $B283  8E ED B0                   PUSH_imm2              $B0ED
  $B286  8E E2 00                   PUSH_imm2              $00E2
  $B289  62                         PUSH_qimm   ; inline operand = 2
  $B28A  E9 18 C1 0C                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0C
  $B28E  60                         PUSH_qimm   ; inline operand = 0
  $B28F  AA 92 7A                   PUSH_abs               $7A92 (cur_roster_node)
  $B292  E9 07 92 04                CALL_abs_imm1          $9207 (draw_unit) {native}, $04
  $B296  D6 3E B2                   JUMP_abs               $B23E

; ============================================================
; sub $B299   (frame_off=-1, body @ $B29E)
; ============================================================
  $B29E  62                         PUSH_qimm   ; inline operand = 2
  $B29F  AA 90 7A                   PUSH_abs               $7A90 (cur_officer)
  $B2A2  E9 16 8A 04                CALL_abs_imm1          $8A16 (officer_stat) {native}, $04
  $B2A6  A2 FF FF                   BYTE_STORE_far         $FFFF
  $B2A9  0C                         LOADL_quick   ; inline operand = 12
  $B2AA  D5 00 00 05 00 6B B3 BB B2 CC B2 EF ... SWITCH_contig          limit=5   ; .table 5 word targets (contiguous); SWITCH 0=>$B2BB 1=>$B2CC 2=>$B2EF 3=>$B2BB 4=>$B33F default=>$B36B
 >$B2BB  A5 8E 7A                   BYTE_LOADL_abs         $7A8E (work_cell_y)
  $B2BE  B3                         PUSHL
  $B2BF  A5 8F 7A                   BYTE_LOADL_abs         $7A8F (work_cell_x)
  $B2C2  B3                         PUSHL
  $B2C3  E9 01 98 04                CALL_abs_imm1          $9801 (has_enemy_adjacent) {native}, $04
  $B2C7  D7 6B B3                   JUMPT_abs              $B36B
  $B2CA  40                         LOADL_qimm   ; inline operand = 0
  $B2CB  CF                         RETURN
 >$B2CC  A4 92 7A                   LOADL_abs              $7A92 (cur_roster_node)
  $B2CF  73                         ADD_qimm   ; inline operand = 3
  $B2D0  D3                         BYTE_DEREF
  $B2D1  D8 ED B2                   JUMPF_abs              $B2ED
  $B2D4  A5 DE 77                   BYTE_LOADL_abs         $77DE (battle_turn)
  $B2D7  8B 12                      BYTE_LOADR_imm1        +18
  $B2D9  C8                         UCMPGT
  $B2DA  D7 ED B2                   JUMPT_abs              $B2ED
  $B2DD  A4 98 7A                   LOADL_abs              $7A98 (ai_strategy)
  $B2E0  55                         LOADR_qimm   ; inline operand = 5
  $B2E1  C0                         CMPEQ
  $B2E2  D7 ED B2                   JUMPT_abs              $B2ED
  $B2E5  A4 98 7A                   LOADL_abs              $7A98 (ai_strategy)
  $B2E8  56                         LOADR_qimm   ; inline operand = 6
  $B2E9  C0                         CMPEQ
  $B2EA  D8 6B B3                   JUMPF_abs              $B36B
 >$B2ED  40                         LOADL_qimm   ; inline operand = 0
  $B2EE  CF                         RETURN
 >$B2EF  A4 1C 7F                   LOADL_abs              $7F1C (fire_mode)
  $B2F2  51                         LOADR_qimm   ; inline operand = 1
  $B2F3  C1                         CMPNE
  $B2F4  D7 0B B3                   JUMPT_abs              $B30B
  $B2F7  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B2FA  8B 50                      BYTE_LOADR_imm1        +80
  $B2FC  C6                         UCMPLT
  $B2FD  D7 0B B3                   JUMPT_abs              $B30B
  $B300  A4 90 7A                   LOADL_abs              $7A90 (cur_officer)
  $B303  75                         ADD_qimm   ; inline operand = 5
  $B304  D3                         BYTE_DEREF
  $B305  8B 32                      BYTE_LOADR_imm1        +50
  $B307  C6                         UCMPLT
  $B308  D8 0D B3                   JUMPF_abs              $B30D
 >$B30B  40                         LOADL_qimm   ; inline operand = 0
  $B30C  CF                         RETURN
 >$B30D  8D 64                      BYTE_PUSH_imm1         +100
  $B30F  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B312  8F C4                      BYTE_ADD_imm1          -60
  $B314  B3                         PUSHL
  $B315  63                         PUSH_qimm   ; inline operand = 3
  $B316  A4 66 7A                   LOADL_abs              $7A66 (player_side)
  $B319  51                         LOADR_qimm   ; inline operand = 1
  $B31A  DC                         XOR
  $B31B  B3                         PUSHL
  $B31C  8E 95 AC                   PUSH_imm2              $AC95
  $B31F  8E F0 00                   PUSH_imm2              $00F0
  $B322  62                         PUSH_qimm   ; inline operand = 2
  $B323  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
  $B327  B3                         PUSHL
  $B328  E9 3F E1 06                CALL_abs_imm1          $E13F (muldiv) {bytecode}, $06
  $B32C  B3                         PUSHL
  $B32D  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B330  B3                         PUSHL
  $B331  AA 92 7A                   PUSH_abs               $7A92 (cur_roster_node)
  $B334  E9 61 B1 04                CALL_abs_imm1          $B161 (threat_at) {bytecode}, $04
  $B338  B4                         POPR
  $B339  C6                         UCMPLT
  $B33A  D8 6B B3                   JUMPF_abs              $B36B
  $B33D  40                         LOADL_qimm   ; inline operand = 0
  $B33E  CF                         RETURN
 >$B33F  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $B342  8B 3C                      BYTE_LOADR_imm1        +60
  $B344  C6                         UCMPLT
  $B345  D7 69 B3                   JUMPT_abs              $B369
  $B348  A4 1C 7F                   LOADL_abs              $7F1C (fire_mode)
  $B34B  51                         LOADR_qimm   ; inline operand = 1
  $B34C  C8                         UCMPGT
  $B34D  D7 69 B3                   JUMPT_abs              $B369
  $B350  A5 DE 77                   BYTE_LOADL_abs         $77DE (battle_turn)
  $B353  8B 14                      BYTE_LOADR_imm1        +20
  $B355  C8                         UCMPGT
  $B356  D7 69 B3                   JUMPT_abs              $B369
  $B359  A4 98 7A                   LOADL_abs              $7A98 (ai_strategy)
  $B35C  55                         LOADR_qimm   ; inline operand = 5
  $B35D  C0                         CMPEQ
  $B35E  D7 69 B3                   JUMPT_abs              $B369
  $B361  A4 98 7A                   LOADL_abs              $7A98 (ai_strategy)
  $B364  56                         LOADR_qimm   ; inline operand = 6
  $B365  C0                         CMPEQ
  $B366  D8 6B B3                   JUMPF_abs              $B36B
 >$B369  40                         LOADL_qimm   ; inline operand = 0
  $B36A  CF                         RETURN
 >$B36B  41                         LOADL_qimm   ; inline operand = 1
  $B36C  CF                         RETURN

; ============================================================
; sub $B36D   (frame_off=-10, body @ $B372)
; ============================================================
  $B372  A4 90 7A                   LOADL_abs              $7A90 (cur_officer)
  $B375  8F 10                      BYTE_ADD_imm1          +16
  $B377  D3                         BYTE_DEREF
  $B378  A2 FB FF                   BYTE_STORE_far         $FFFB
  $B37B  AA 66 7A                   PUSH_abs               $7A66 (player_side)
  $B37E  E9 6A 88 02                CALL_abs_imm1          $886A (roster_leader) {native}, $02
  $B382  A6 90 7A                   LOADR_abs              $7A90 (cur_officer)
  $B385  C0                         CMPEQ
  $B386  27                         STORE_quick   ; inline operand = 7
  $B387  D8 93 B3                   JUMPF_abs              $B393
  $B38A  41                         LOADL_qimm   ; inline operand = 1
  $B38B  CD                         SWAP
  $B38C  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $B38F  BE                         URSHIFT
  $B390  A2 FB FF                   BYTE_STORE_far         $FFFB
 >$B393  0C                         LOADL_quick   ; inline operand = 12
  $B394  B0                         DEREF
  $B395  2B                         STORE_quick   ; inline operand = 11
  $B396  8F 10                      BYTE_ADD_imm1          +16
  $B398  D3                         BYTE_DEREF
  $B399  A2 FA FF                   BYTE_STORE_far         $FFFA
  $B39C  A4 66 7A                   LOADL_abs              $7A66 (player_side)
  $B39F  51                         LOADR_qimm   ; inline operand = 1
  $B3A0  DC                         XOR
  $B3A1  B3                         PUSHL
  $B3A2  E9 6A 88 02                CALL_abs_imm1          $886A (roster_leader) {native}, $02
  $B3A6  2A                         STORE_quick   ; inline operand = 10
  $B3A7  0C                         LOADL_quick   ; inline operand = 12
  $B3A8  76                         ADD_qimm   ; inline operand = 6
  $B3A9  D3                         BYTE_DEREF
  $B3AA  B3                         PUSHL
  $B3AB  0C                         LOADL_quick   ; inline operand = 12
  $B3AC  75                         ADD_qimm   ; inline operand = 5
  $B3AD  D3                         BYTE_DEREF
  $B3AE  B3                         PUSHL
  $B3AF  E9 78 89 04                CALL_abs_imm1          $8978 (cell_terrain) {native}, $04
  $B3B3  28                         STORE_quick   ; inline operand = 8
  $B3B4  A4 98 7A                   LOADL_abs              $7A98 (ai_strategy)
  $B3B7  D5 FF FF 06 00 2C B4 04 B4 CA B3 E4 ... SWITCH_contig          limit=6   ; .table 6 word targets (contiguous); SWITCH 1=>$B404 2=>$B3CA 3=>$B3E4 4=>$B3CA 5=>$B404 6=>$B404 default=>$B42C
 >$B3CA  0B                         LOADL_quick   ; inline operand = 11
  $B3CB  1A                         LOADR_quick   ; inline operand = 10
  $B3CC  C0                         CMPEQ
  $B3CD  D7 E2 B3                   JUMPT_abs              $B3E2
  $B3D0  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $B3D3  B3                         PUSHL
  $B3D4  A0 FA FF                   BYTE_LOADL_far         $FFFA
  $B3D7  B4                         POPR
  $B3D8  C6                         UCMPLT
  $B3D9  D7 E2 B3                   JUMPT_abs              $B3E2
  $B3DC  08                         LOADL_quick   ; inline operand = 8
  $B3DD  58                         LOADR_qimm   ; inline operand = 8
  $B3DE  C0                         CMPEQ
  $B3DF  D8 2C B4                   JUMPF_abs              $B42C
 >$B3E2  41                         LOADL_qimm   ; inline operand = 1
  $B3E3  CF                         RETURN
 >$B3E4  08                         LOADL_quick   ; inline operand = 8
  $B3E5  58                         LOADR_qimm   ; inline operand = 8
  $B3E6  C1                         CMPNE
  $B3E7  D8 04 B4                   JUMPF_abs              $B404
  $B3EA  0B                         LOADL_quick   ; inline operand = 11
  $B3EB  1A                         LOADR_quick   ; inline operand = 10
  $B3EC  C1                         CMPNE
  $B3ED  D8 04 B4                   JUMPF_abs              $B404
  $B3F0  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $B3F3  B3                         PUSHL
  $B3F4  A0 FA FF                   BYTE_LOADL_far         $FFFA
  $B3F7  51                         LOADR_qimm   ; inline operand = 1
  $B3F8  BE                         URSHIFT
  $B3F9  B4                         POPR
  $B3FA  C8                         UCMPGT
  $B3FB  D8 04 B4                   JUMPF_abs              $B404
  $B3FE  AC F7 B0                   CALL_abs               $B0F7 (ally_adjacent) {bytecode}
  $B401  D8 2C B4                   JUMPF_abs              $B42C
 >$B404  07                         LOADL_quick   ; inline operand = 7
  $B405  D8 2A B4                   JUMPF_abs              $B42A
  $B408  A0 FA FF                   BYTE_LOADL_far         $FFFA
  $B40B  52                         LOADR_qimm   ; inline operand = 2
  $B40C  BE                         URSHIFT
  $B40D  B3                         PUSHL
  $B40E  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $B411  B4                         POPR
  $B412  C6                         UCMPLT
  $B413  D8 2A B4                   JUMPF_abs              $B42A
  $B416  61                         PUSH_qimm   ; inline operand = 1
  $B417  AA 66 7A                   PUSH_abs               $7A66 (player_side)
  $B41A  8E 4A AC                   PUSH_imm2              $AC4A
  $B41D  8E F0 00                   PUSH_imm2              $00F0
  $B420  62                         PUSH_qimm   ; inline operand = 2
  $B421  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
  $B425  51                         LOADR_qimm   ; inline operand = 1
  $B426  C4                         SCMPGT
  $B427  D7 2C B4                   JUMPT_abs              $B42C
 >$B42A  41                         LOADL_qimm   ; inline operand = 1
  $B42B  CF                         RETURN
 >$B42C  40                         LOADL_qimm   ; inline operand = 0
  $B42D  CF                         RETURN

; ============================================================
; sub $B42E   (frame_off=-15, body @ $B433)
; ============================================================
  $B433  3C                         PUSH_quick   ; inline operand = 12
  $B434  E9 99 B2 02                CALL_abs_imm1          $B299 (action_precondition) {bytecode}, $02
  $B438  D7 3D B4                   JUMPT_abs              $B43D
  $B43B  40                         LOADL_qimm   ; inline operand = 0
  $B43C  CF                         RETURN
 >$B43D  40                         LOADL_qimm   ; inline operand = 0
  $B43E  85 F5                      STORE_near             $F5
  $B440  0C                         LOADL_quick   ; inline operand = 12
  $B441  52                         LOADR_qimm   ; inline operand = 2
  $B442  C0                         CMPEQ
  $B443  D8 4F B4                   JUMPF_abs              $B44F
  $B446  87 F5                      PUSH_near              $F5
  $B448  62                         PUSH_qimm   ; inline operand = 2
  $B449  E9 FB B1 04                CALL_abs_imm1          $B1FB (execute_attack) {bytecode}, $04
  $B44D  41                         LOADL_qimm   ; inline operand = 1
  $B44E  CF                         RETURN
 >$B44F  A4 66 7A                   LOADL_abs              $7A66 (player_side)
  $B452  51                         LOADR_qimm   ; inline operand = 1
  $B453  DC                         XOR
  $B454  B3                         PUSHL
  $B455  E9 2E 88 02                CALL_abs_imm1          $882E (find_side_free_officer) {native}, $02
  $B459  85 F3                      STORE_near             $F3
  $B45B  40                         LOADL_qimm   ; inline operand = 0
  $B45C  2B                         STORE_quick   ; inline operand = 11
 >$B45D  AC E7 89                   CALL_abs               $89E7 (shuffle_dirs) {native}
  $B460  40                         LOADL_qimm   ; inline operand = 0
  $B461  2A                         STORE_quick   ; inline operand = 10
 >$B462  0A                         LOADL_quick   ; inline operand = 10
  $B463  D2                         LSHIFT1
  $B464  8C FE 7E                   LOADR_imm2             $7EFE (dir_order)
  $B467  BB                         ADD
  $B468  B0                         DEREF
  $B469  28                         STORE_quick   ; inline operand = 8
  $B46A  38                         PUSH_quick   ; inline operand = 8
  $B46B  A5 8E 7A                   BYTE_LOADL_abs         $7A8E (work_cell_y)
  $B46E  B3                         PUSHL
  $B46F  A5 8F 7A                   BYTE_LOADL_abs         $7A8F (work_cell_x)
  $B472  B3                         PUSHL
  $B473  E9 D8 9B 06                CALL_abs_imm1          $9BD8 (move_cursor_dir) {native}, $06
  $B477  29                         STORE_quick   ; inline operand = 9
  $B478  8C FF 00                   LOADR_imm2             $00FF
  $B47B  C0                         CMPEQ
  $B47C  D7 43 B5                   JUMPT_abs              $B543
  $B47F  0C                         LOADL_quick   ; inline operand = 12
  $B480  D5 00 00 05 00 93 B5 91 B4 AC B4 93 ... SWITCH_contig          limit=5   ; .table 5 word targets (contiguous); SWITCH 0=>$B491 1=>$B4AC 2=>$B593 3=>$B4ED 4=>$B557 default=>$B593
 >$B491  38                         PUSH_quick   ; inline operand = 8
  $B492  A5 8E 7A                   BYTE_LOADL_abs         $7A8E (work_cell_y)
  $B495  B3                         PUSHL
  $B496  A5 8F 7A                   BYTE_LOADL_abs         $7A8F (work_cell_x)
  $B499  B3                         PUSHL
  $B49A  E9 46 89 06                CALL_abs_imm1          $8946 (enemy_in_dir) {native}, $06
  $B49E  85 F5                      STORE_near             $F5
  $B4A0  D8 43 B5                   JUMPF_abs              $B543
  $B4A3  87 F5                      PUSH_near              $F5
  $B4A5  E9 6D B3 02                CALL_abs_imm1          $B36D (should_engage_target) {bytecode}, $02
  $B4A9  D6 90 B5                   JUMP_abs               $B590
 >$B4AC  09                         LOADL_quick   ; inline operand = 9
  $B4AD  8B 11                      BYTE_LOADR_imm1        +17
  $B4AF  C9                         UCMPGE
  $B4B0  D7 43 B5                   JUMPT_abs              $B543
  $B4B3  38                         PUSH_quick   ; inline operand = 8
  $B4B4  AA 28 7F                   PUSH_abs               $7F28 (cur_cell_y)
  $B4B7  AA 26 7F                   PUSH_abs               $7F26 (cur_cell_x)
  $B4BA  E9 D8 9B 06                CALL_abs_imm1          $9BD8 (move_cursor_dir) {native}, $06
  $B4BE  8C FF 00                   LOADR_imm2             $00FF
  $B4C1  C0                         CMPEQ
  $B4C2  D7 43 B5                   JUMPT_abs              $B543
  $B4C5  AA 28 7F                   PUSH_abs               $7F28 (cur_cell_y)
  $B4C8  AA 26 7F                   PUSH_abs               $7F26 (cur_cell_x)
  $B4CB  E9 29 89 04                CALL_abs_imm1          $8929 (enemy_unit_at) {native}, $04
  $B4CF  85 F5                      STORE_near             $F5
  $B4D1  D8 43 B5                   JUMPF_abs              $B543
  $B4D4  A4 98 7A                   LOADL_abs              $7A98 (ai_strategy)
  $B4D7  51                         LOADR_qimm   ; inline operand = 1
  $B4D8  C0                         CMPEQ
  $B4D9  D8 E4 B4                   JUMPF_abs              $B4E4
  $B4DC  81 F5                      LOADL_near             $F5
  $B4DE  83 F3                      LOADR_near             $F3
  $B4E0  C1                         CMPNE
  $B4E1  D7 43 B5                   JUMPT_abs              $B543
 >$B4E4  81 F5                      LOADL_near             $F5
  $B4E6  B0                         DEREF
  $B4E7  8F 10                      BYTE_ADD_imm1          +16
  $B4E9  D3                         BYTE_DEREF
  $B4EA  D6 90 B5                   JUMP_abs               $B590
 >$B4ED  38                         PUSH_quick   ; inline operand = 8
  $B4EE  A5 8E 7A                   BYTE_LOADL_abs         $7A8E (work_cell_y)
  $B4F1  B3                         PUSHL
  $B4F2  A5 8F 7A                   BYTE_LOADL_abs         $7A8F (work_cell_x)
  $B4F5  B3                         PUSHL
  $B4F6  E9 46 89 06                CALL_abs_imm1          $8946 (enemy_in_dir) {native}, $06
  $B4FA  85 F5                      STORE_near             $F5
  $B4FC  D8 43 B5                   JUMPF_abs              $B543
  $B4FF  81 F5                      LOADL_near             $F5
  $B501  B0                         DEREF
  $B502  85 F1                      STORE_near             $F1
  $B504  8F 10                      BYTE_ADD_imm1          +16
  $B506  D3                         BYTE_DEREF
  $B507  51                         LOADR_qimm   ; inline operand = 1
  $B508  BE                         URSHIFT
  $B509  A2 F7 FF                   BYTE_STORE_far         $FFF7
  $B50C  81 F5                      LOADL_near             $F5
  $B50E  76                         ADD_qimm   ; inline operand = 6
  $B50F  D3                         BYTE_DEREF
  $B510  B3                         PUSHL
  $B511  81 F5                      LOADL_near             $F5
  $B513  75                         ADD_qimm   ; inline operand = 5
  $B514  D3                         BYTE_DEREF
  $B515  B3                         PUSHL
  $B516  E9 78 89 04                CALL_abs_imm1          $8978 (cell_terrain) {native}, $04
  $B51A  58                         LOADR_qimm   ; inline operand = 8
  $B51B  C0                         CMPEQ
  $B51C  D7 43 B5                   JUMPT_abs              $B543
  $B51F  A0 F7 FF                   BYTE_LOADL_far         $FFF7
  $B522  B3                         PUSHL
  $B523  A4 90 7A                   LOADL_abs              $7A90 (cur_officer)
  $B526  8F 10                      BYTE_ADD_imm1          +16
  $B528  D3                         BYTE_DEREF
  $B529  B4                         POPR
  $B52A  C8                         UCMPGT
  $B52B  D7 43 B5                   JUMPT_abs              $B543
  $B52E  A0 F7 FF                   BYTE_LOADL_far         $FFF7
  $B531  B3                         PUSHL
  $B532  81 F1                      LOADL_near             $F1
  $B534  75                         ADD_qimm   ; inline operand = 5
  $B535  D3                         BYTE_DEREF
  $B536  B4                         POPR
  $B537  BB                         ADD
  $B538  B3                         PUSHL
  $B539  A4 90 7A                   LOADL_abs              $7A90 (cur_officer)
  $B53C  75                         ADD_qimm   ; inline operand = 5
  $B53D  D3                         BYTE_DEREF
  $B53E  B4                         POPR
  $B53F  C6                         UCMPLT
  $B540  D8 93 B5                   JUMPF_abs              $B593
 >$B543  0A                         LOADL_quick   ; inline operand = 10
  $B544  D0                         INC
  $B545  2A                         STORE_quick   ; inline operand = 10
  $B546  0A                         LOADL_quick   ; inline operand = 10
  $B547  56                         LOADR_qimm   ; inline operand = 6
  $B548  C6                         UCMPLT
  $B549  D7 62 B4                   JUMPT_abs              $B462
  $B54C  0B                         LOADL_quick   ; inline operand = 11
  $B54D  D0                         INC
  $B54E  2B                         STORE_quick   ; inline operand = 11
  $B54F  0B                         LOADL_quick   ; inline operand = 11
  $B550  52                         LOADR_qimm   ; inline operand = 2
  $B551  C6                         UCMPLT
  $B552  D7 5D B4                   JUMPT_abs              $B45D
  $B555  40                         LOADL_qimm   ; inline operand = 0
  $B556  CF                         RETURN
 >$B557  AA 28 7F                   PUSH_abs               $7F28 (cur_cell_y)
  $B55A  AA 26 7F                   PUSH_abs               $7F26 (cur_cell_x)
  $B55D  E9 29 89 04                CALL_abs_imm1          $8929 (enemy_unit_at) {native}, $04
  $B561  85 F5                      STORE_near             $F5
  $B563  D8 43 B5                   JUMPF_abs              $B543
  $B566  A4 90 7A                   LOADL_abs              $7A90 (cur_officer)
  $B569  8F 10                      BYTE_ADD_imm1          +16
  $B56B  D3                         BYTE_DEREF
  $B56C  51                         LOADR_qimm   ; inline operand = 1
  $B56D  BE                         URSHIFT
  $B56E  B3                         PUSHL
  $B56F  81 F5                      LOADL_near             $F5
  $B571  B0                         DEREF
  $B572  8F 10                      BYTE_ADD_imm1          +16
  $B574  D3                         BYTE_DEREF
  $B575  B4                         POPR
  $B576  C6                         UCMPLT
  $B577  D7 43 B5                   JUMPT_abs              $B543
  $B57A  87 F5                      PUSH_near              $F5
  $B57C  E9 A3 95 02                CALL_abs_imm1          $95A3 (officer_health) {native}, $02
  $B580  D7 93 B5                   JUMPT_abs              $B593
  $B583  61                         PUSH_qimm   ; inline operand = 1
  $B584  AA 90 7A                   PUSH_abs               $7A90 (cur_officer)
  $B587  E9 16 8A 04                CALL_abs_imm1          $8A16 (officer_stat) {native}, $04
  $B58B  B3                         PUSHL
  $B58C  E9 97 DC 02                CALL_abs_imm1          $DC97 (roll_percent) {bytecode}, $02
 >$B590  D8 43 B5                   JUMPF_abs              $B543
 >$B593  0B                         LOADL_quick   ; inline operand = 11
  $B594  51                         LOADR_qimm   ; inline operand = 1
  $B595  C0                         CMPEQ
  $B596  D7 A1 B5                   JUMPT_abs              $B5A1
  $B599  81 F5                      LOADL_near             $F5
  $B59B  83 F3                      LOADR_near             $F3
  $B59D  C0                         CMPEQ
  $B59E  D8 43 B5                   JUMPF_abs              $B543
 >$B5A1  87 F5                      PUSH_near              $F5
  $B5A3  3C                         PUSH_quick   ; inline operand = 12
  $B5A4  E9 FB B1 04                CALL_abs_imm1          $B1FB (execute_attack) {bytecode}, $04
  $B5A8  41                         LOADL_qimm   ; inline operand = 1
  $B5A9  CF                         RETURN

; ============================================================
; sub $B5AA   (frame_off=+0, body @ $B5AF)
; ============================================================
  $B5AF  A5 8E 7A                   BYTE_LOADL_abs         $7A8E (work_cell_y)
  $B5B2  B3                         PUSHL
  $B5B3  A5 8F 7A                   BYTE_LOADL_abs         $7A8F (work_cell_x)
  $B5B6  B3                         PUSHL
  $B5B7  E9 28 97 04                CALL_abs_imm1          $9728 (cell_targeted) {native}, $04
  $B5BB  CF                         RETURN

; ============================================================
; sub $B5BC   (frame_off=-2, body @ $B5C1)
; ============================================================
  $B5C1  AC AA B5                   CALL_abs               $B5AA (on_target_cell) {bytecode}
  $B5C4  D8 2C B6                   JUMPF_abs              $B62C
  $B5C7  61                         PUSH_qimm   ; inline operand = 1
  $B5C8  AA 92 7A                   PUSH_abs               $7A92 (cur_roster_node)
  $B5CB  AA 92 7A                   PUSH_abs               $7A92 (cur_roster_node)
  $B5CE  E9 4D 98 06                CALL_abs_imm1          $984D (find_best_adjacent) {native}, $06
  $B5D2  D8 FD B5                   JUMPF_abs              $B5FD
  $B5D5  AA 92 7A                   PUSH_abs               $7A92 (cur_roster_node)
  $B5D8  E9 98 86 02                CALL_abs_imm1          $8698 (move_unit_cursor) {native}, $02
  $B5DC  A5 8E 7A                   BYTE_LOADL_abs         $7A8E (work_cell_y)
  $B5DF  B3                         PUSHL
  $B5E0  A5 8F 7A                   BYTE_LOADL_abs         $7A8F (work_cell_x)
  $B5E3  B3                         PUSHL
  $B5E4  E9 78 89 04                CALL_abs_imm1          $8978 (cell_terrain) {native}, $04
  $B5E8  2B                         STORE_quick   ; inline operand = 11
  $B5E9  0B                         LOADL_quick   ; inline operand = 11
  $B5EA  8B 10                      BYTE_LOADR_imm1        +16
  $B5EC  C1                         CMPNE
  $B5ED  D8 FB B5                   JUMPF_abs              $B5FB
  $B5F0  0B                         LOADL_quick   ; inline operand = 11
  $B5F1  59                         LOADR_qimm   ; inline operand = 9
  $B5F2  C1                         CMPNE
  $B5F3  D8 FB B5                   JUMPF_abs              $B5FB
  $B5F6  60                         PUSH_qimm   ; inline operand = 0
  $B5F7  E9 2E B4 02                CALL_abs_imm1          $B42E (try_ai_action) {bytecode}, $02
 >$B5FB  41                         LOADL_qimm   ; inline operand = 1
  $B5FC  CF                         RETURN
 >$B5FD  A4 66 7A                   LOADL_abs              $7A66 (player_side)
  $B600  51                         LOADR_qimm   ; inline operand = 1
  $B601  C0                         CMPEQ
  $B602  D8 2C B6                   JUMPF_abs              $B62C
  $B605  61                         PUSH_qimm   ; inline operand = 1
  $B606  61                         PUSH_qimm   ; inline operand = 1
  $B607  8E 4A AC                   PUSH_imm2              $AC4A
  $B60A  8E F0 00                   PUSH_imm2              $00F0
  $B60D  62                         PUSH_qimm   ; inline operand = 2
  $B60E  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
  $B612  51                         LOADR_qimm   ; inline operand = 1
  $B613  C4                         SCMPGT
  $B614  D8 2C B6                   JUMPF_abs              $B62C
  $B617  A4 6A 7A                   LOADL_abs              $7A6A (side1_officer)
  $B61A  D3                         BYTE_DEREF
  $B61B  B3                         PUSHL
  $B61C  AA 92 7A                   PUSH_abs               $7A92 (cur_roster_node)
  $B61F  8E 8F B1                   PUSH_imm2              $B18F
  $B622  8E E2 00                   PUSH_imm2              $00E2
  $B625  62                         PUSH_qimm   ; inline operand = 2
  $B626  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
  $B62A  41                         LOADL_qimm   ; inline operand = 1
  $B62B  CF                         RETURN
 >$B62C  40                         LOADL_qimm   ; inline operand = 0
  $B62D  CF                         RETURN

; ============================================================
; sub $B62E   (frame_off=+0, body @ $B633)
; ============================================================
  $B633  A5 8F 7A                   BYTE_LOADL_abs         $7A8F (work_cell_x)
  $B636  A6 26 7F                   LOADR_abs              $7F26 (cur_cell_x)
  $B639  C0                         CMPEQ
  $B63A  D8 49 B6                   JUMPF_abs              $B649
  $B63D  A5 8E 7A                   BYTE_LOADL_abs         $7A8E (work_cell_y)
  $B640  A6 28 7F                   LOADR_abs              $7F28 (cur_cell_y)
  $B643  C0                         CMPEQ
  $B644  D8 49 B6                   JUMPF_abs              $B649
  $B647  40                         LOADL_qimm   ; inline operand = 0
  $B648  CF                         RETURN
 >$B649  8E ED B0                   PUSH_imm2              $B0ED
  $B64C  8E F4 00                   PUSH_imm2              $00F4
  $B64F  62                         PUSH_qimm   ; inline operand = 2
  $B650  E9 18 C1 06                CALL_abs_imm1          $C118 (call_in_bank) {native}, $06
  $B654  D8 64 B6                   JUMPF_abs              $B664
  $B657  A4 8C 7E                   LOADL_abs              $7E8C (battle_multi_flag)
  $B65A  D8 62 B6                   JUMPF_abs              $B662
  $B65D  60                         PUSH_qimm   ; inline operand = 0
  $B65E  E9 2E B4 02                CALL_abs_imm1          $B42E (try_ai_action) {bytecode}, $02
 >$B662  41                         LOADL_qimm   ; inline operand = 1
  $B663  CF                         RETURN
 >$B664  40                         LOADL_qimm   ; inline operand = 0
  $B665  CF                         RETURN

; ============================================================
; sub $B666   (frame_off=+0, body @ $B66B)
; ============================================================
  $B66B  8D 5A                      BYTE_PUSH_imm1         +90
  $B66D  AA 92 7A                   PUSH_abs               $7A92 (cur_roster_node)
  $B670  E9 61 B1 04                CALL_abs_imm1          $B161 (threat_at) {bytecode}, $04
  $B674  D7 89 B6                   JUMPT_abs              $B689
  $B677  A5 8E 7A                   BYTE_LOADL_abs         $7A8E (work_cell_y)
  $B67A  B3                         PUSHL
  $B67B  A5 8F 7A                   BYTE_LOADL_abs         $7A8F (work_cell_x)
  $B67E  B3                         PUSHL
  $B67F  E9 78 89 04                CALL_abs_imm1          $8978 (cell_terrain) {native}, $04
  $B683  8B 10                      BYTE_LOADR_imm1        +16
  $B685  C0                         CMPEQ
  $B686  D8 95 B6                   JUMPF_abs              $B695
 >$B689  8E C2 B0                   PUSH_imm2              $B0C2
  $B68C  8E F4 00                   PUSH_imm2              $00F4
  $B68F  62                         PUSH_qimm   ; inline operand = 2
  $B690  E9 18 C1 06                CALL_abs_imm1          $C118 (call_in_bank) {native}, $06
  $B694  CF                         RETURN
 >$B695  40                         LOADL_qimm   ; inline operand = 0
  $B696  CF                         RETURN

; ============================================================
; sub $B697   (frame_off=-24, body @ $B69C)
; ============================================================
  $B69C  60                         PUSH_qimm   ; inline operand = 0
  $B69D  60                         PUSH_qimm   ; inline operand = 0
  $B69E  A5 8E 7A                   BYTE_LOADL_abs         $7A8E (work_cell_y)
  $B6A1  B3                         PUSHL
  $B6A2  A5 8F 7A                   BYTE_LOADL_abs         $7A8F (work_cell_x)
  $B6A5  B3                         PUSHL
  $B6A6  8E 2C B5                   PUSH_imm2              $B52C
  $B6A9  8E F4 00                   PUSH_imm2              $00F4
  $B6AC  62                         PUSH_qimm   ; inline operand = 2
  $B6AD  E9 18 C1 0E                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0E
  $B6B1  0C                         LOADL_quick   ; inline operand = 12
  $B6B2  52                         LOADR_qimm   ; inline operand = 2
  $B6B3  C6                         UCMPLT
  $B6B4  D8 B8 B6                   JUMPF_abs              $B6B8
  $B6B7  CF                         RETURN
 >$B6B8  8A D2 7E                   LOADL_imm2             $7ED2 (target_cells)
  $B6BB  29                         STORE_quick   ; inline operand = 9
  $B6BC  40                         LOADL_qimm   ; inline operand = 0
  $B6BD  2B                         STORE_quick   ; inline operand = 11
  $B6BE  D6 74 B7                   JUMP_abs               $B774
 >$B6C1  09                         LOADL_quick   ; inline operand = 9
  $B6C2  B0                         DEREF
  $B6C3  27                         STORE_quick   ; inline operand = 7
  $B6C4  09                         LOADL_quick   ; inline operand = 9
  $B6C5  72                         ADD_qimm   ; inline operand = 2
  $B6C6  B0                         DEREF
  $B6C7  26                         STORE_quick   ; inline operand = 6
  $B6C8  07                         LOADL_quick   ; inline operand = 7
  $B6C9  D2                         LSHIFT1
  $B6CA  B3                         PUSHL
  $B6CB  06                         LOADL_quick   ; inline operand = 6
  $B6CC  8B 1C                      BYTE_LOADR_imm1        +28
  $B6CE  B5                         MULT
  $B6CF  B4                         POPR
  $B6D0  BB                         ADD
  $B6D1  8C 3C 7D                   LOADR_imm2             $7D3C (cell_data)
  $B6D4  BB                         ADD
  $B6D5  B0                         DEREF
  $B6D6  21                         STORE_quick   ; inline operand = 1
  $B6D7  09                         LOADL_quick   ; inline operand = 9
  $B6D8  74                         ADD_qimm   ; inline operand = 4
  $B6D9  28                         STORE_quick   ; inline operand = 8
  $B6DA  0B                         LOADL_quick   ; inline operand = 11
  $B6DB  D0                         INC
  $B6DC  2A                         STORE_quick   ; inline operand = 10
  $B6DD  D6 65 B7                   JUMP_abs               $B765
 >$B6E0  08                         LOADL_quick   ; inline operand = 8
  $B6E1  B0                         DEREF
  $B6E2  25                         STORE_quick   ; inline operand = 5
  $B6E3  08                         LOADL_quick   ; inline operand = 8
  $B6E4  72                         ADD_qimm   ; inline operand = 2
  $B6E5  B0                         DEREF
  $B6E6  24                         STORE_quick   ; inline operand = 4
  $B6E7  05                         LOADL_quick   ; inline operand = 5
  $B6E8  D2                         LSHIFT1
  $B6E9  B3                         PUSHL
  $B6EA  04                         LOADL_quick   ; inline operand = 4
  $B6EB  8B 1C                      BYTE_LOADR_imm1        +28
  $B6ED  B5                         MULT
  $B6EE  B4                         POPR
  $B6EF  BB                         ADD
  $B6F0  8C 3C 7D                   LOADR_imm2             $7D3C (cell_data)
  $B6F3  BB                         ADD
  $B6F4  B0                         DEREF
  $B6F5  20                         STORE_quick   ; inline operand = 0
  $B6F6  0D                         LOADL_quick   ; inline operand = 13
  $B6F7  D7 03 B7                   JUMPT_abs              $B703
  $B6FA  00                         LOADL_quick   ; inline operand = 0
  $B6FB  11                         LOADR_quick   ; inline operand = 1
  $B6FC  C9                         UCMPGE
  $B6FD  D8 4C B7                   JUMPF_abs              $B74C
  $B700  D6 5C B7                   JUMP_abs               $B75C
 >$B703  36                         PUSH_quick   ; inline operand = 6
  $B704  37                         PUSH_quick   ; inline operand = 7
  $B705  E9 B7 88 04                CALL_abs_imm1          $88B7 (unit_at_cell) {native}, $04
  $B709  B0                         DEREF
  $B70A  B3                         PUSHL
  $B70B  8E F4 AA                   PUSH_imm2              $AAF4
  $B70E  8E F0 00                   PUSH_imm2              $00F0
  $B711  62                         PUSH_qimm   ; inline operand = 2
  $B712  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $B716  23                         STORE_quick   ; inline operand = 3
  $B717  34                         PUSH_quick   ; inline operand = 4
  $B718  35                         PUSH_quick   ; inline operand = 5
  $B719  E9 B7 88 04                CALL_abs_imm1          $88B7 (unit_at_cell) {native}, $04
  $B71D  B0                         DEREF
  $B71E  B3                         PUSHL
  $B71F  8E F4 AA                   PUSH_imm2              $AAF4
  $B722  8E F0 00                   PUSH_imm2              $00F0
  $B725  62                         PUSH_qimm   ; inline operand = 2
  $B726  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $B72A  22                         STORE_quick   ; inline operand = 2
  $B72B  0D                         LOADL_quick   ; inline operand = 13
  $B72C  51                         LOADR_qimm   ; inline operand = 1
  $B72D  C0                         CMPEQ
  $B72E  D8 3A B7                   JUMPF_abs              $B73A
  $B731  02                         LOADL_quick   ; inline operand = 2
  $B732  13                         LOADR_quick   ; inline operand = 3
  $B733  C6                         UCMPLT
  $B734  D8 40 B7                   JUMPF_abs              $B740
  $B737  D6 5C B7                   JUMP_abs               $B75C
 >$B73A  02                         LOADL_quick   ; inline operand = 2
  $B73B  13                         LOADR_quick   ; inline operand = 3
  $B73C  C8                         UCMPGT
  $B73D  D7 5C B7                   JUMPT_abs              $B75C
 >$B740  03                         LOADL_quick   ; inline operand = 3
  $B741  12                         LOADR_quick   ; inline operand = 2
  $B742  C0                         CMPEQ
  $B743  D8 4C B7                   JUMPF_abs              $B74C
  $B746  00                         LOADL_quick   ; inline operand = 0
  $B747  11                         LOADR_quick   ; inline operand = 1
  $B748  C9                         UCMPGE
  $B749  D7 5C B7                   JUMPT_abs              $B75C
 >$B74C  38                         PUSH_quick   ; inline operand = 8
  $B74D  39                         PUSH_quick   ; inline operand = 9
  $B74E  E9 97 E3 04                CALL_abs_imm1          $E397 (swap_bytes) {bytecode}, $04
  $B752  08                         LOADL_quick   ; inline operand = 8
  $B753  72                         ADD_qimm   ; inline operand = 2
  $B754  B3                         PUSHL
  $B755  09                         LOADL_quick   ; inline operand = 9
  $B756  72                         ADD_qimm   ; inline operand = 2
  $B757  B3                         PUSHL
  $B758  E9 97 E3 04                CALL_abs_imm1          $E397 (swap_bytes) {bytecode}, $04
 >$B75C  0A                         LOADL_quick   ; inline operand = 10
  $B75D  D0                         INC
  $B75E  2A                         STORE_quick   ; inline operand = 10
  $B75F  D1                         DEC
  $B760  44                         LOADL_qimm   ; inline operand = 4
  $B761  CD                         SWAP
  $B762  08                         LOADL_quick   ; inline operand = 8
  $B763  BB                         ADD
  $B764  28                         STORE_quick   ; inline operand = 8
 >$B765  0A                         LOADL_quick   ; inline operand = 10
  $B766  1C                         LOADR_quick   ; inline operand = 12
  $B767  C6                         UCMPLT
  $B768  D7 E0 B6                   JUMPT_abs              $B6E0
  $B76B  0B                         LOADL_quick   ; inline operand = 11
  $B76C  D0                         INC
  $B76D  2B                         STORE_quick   ; inline operand = 11
  $B76E  D1                         DEC
  $B76F  44                         LOADL_qimm   ; inline operand = 4
  $B770  CD                         SWAP
  $B771  09                         LOADL_quick   ; inline operand = 9
  $B772  BB                         ADD
  $B773  29                         STORE_quick   ; inline operand = 9
 >$B774  0C                         LOADL_quick   ; inline operand = 12
  $B775  D1                         DEC
  $B776  B3                         PUSHL
  $B777  0B                         LOADL_quick   ; inline operand = 11
  $B778  B4                         POPR
  $B779  C6                         UCMPLT
  $B77A  D7 C1 B6                   JUMPT_abs              $B6C1
  $B77D  CF                         RETURN

; ============================================================
; sub $B77E   (frame_off=-8, body @ $B783)
; ============================================================
  $B783  8A D2 7E                   LOADL_imm2             $7ED2 (target_cells)
  $B786  2A                         STORE_quick   ; inline operand = 10
  $B787  40                         LOADL_qimm   ; inline operand = 0
  $B788  2B                         STORE_quick   ; inline operand = 11
  $B789  40                         LOADL_qimm   ; inline operand = 0
  $B78A  D6 BC B7                   JUMP_abs               $B7BC
 >$B78D  40                         LOADL_qimm   ; inline operand = 0
  $B78E  29                         STORE_quick   ; inline operand = 9
 >$B78F  A4 66 7A                   LOADL_abs              $7A66 (player_side)
  $B792  51                         LOADR_qimm   ; inline operand = 1
  $B793  DC                         XOR
  $B794  B3                         PUSHL
  $B795  38                         PUSH_quick   ; inline operand = 8
  $B796  39                         PUSH_quick   ; inline operand = 9
  $B797  E9 3B 97 06                CALL_abs_imm1          $973B (cell_side_occupied) {native}, $06
  $B79B  D8 B1 B7                   JUMPF_abs              $B7B1
  $B79E  0A                         LOADL_quick   ; inline operand = 10
  $B79F  72                         ADD_qimm   ; inline operand = 2
  $B7A0  2A                         STORE_quick   ; inline operand = 10
  $B7A1  8F FE                      BYTE_ADD_imm1          -2
  $B7A3  B3                         PUSHL
  $B7A4  09                         LOADL_quick   ; inline operand = 9
  $B7A5  B1                         POPSTORE
  $B7A6  0A                         LOADL_quick   ; inline operand = 10
  $B7A7  72                         ADD_qimm   ; inline operand = 2
  $B7A8  2A                         STORE_quick   ; inline operand = 10
  $B7A9  8F FE                      BYTE_ADD_imm1          -2
  $B7AB  B3                         PUSHL
  $B7AC  08                         LOADL_quick   ; inline operand = 8
  $B7AD  B1                         POPSTORE
  $B7AE  0B                         LOADL_quick   ; inline operand = 11
  $B7AF  D0                         INC
  $B7B0  2B                         STORE_quick   ; inline operand = 11
 >$B7B1  09                         LOADL_quick   ; inline operand = 9
  $B7B2  D0                         INC
  $B7B3  29                         STORE_quick   ; inline operand = 9
  $B7B4  09                         LOADL_quick   ; inline operand = 9
  $B7B5  5E                         LOADR_qimm   ; inline operand = 14
  $B7B6  C6                         UCMPLT
  $B7B7  D7 8F B7                   JUMPT_abs              $B78F
  $B7BA  08                         LOADL_quick   ; inline operand = 8
  $B7BB  D0                         INC
 >$B7BC  28                         STORE_quick   ; inline operand = 8
  $B7BD  08                         LOADL_quick   ; inline operand = 8
  $B7BE  5C                         LOADR_qimm   ; inline operand = 12
  $B7BF  C6                         UCMPLT
  $B7C0  D7 8D B7                   JUMPT_abs              $B78D
  $B7C3  3A                         PUSH_quick   ; inline operand = 10
  $B7C4  8A FF 00                   LOADL_imm2             $00FF
  $B7C7  B1                         POPSTORE
  $B7C8  3C                         PUSH_quick   ; inline operand = 12
  $B7C9  3B                         PUSH_quick   ; inline operand = 11
  $B7CA  E9 97 B6 04                CALL_abs_imm1          $B697 (sort_target_cells) {bytecode}, $04
  $B7CE  CF                         RETURN

; ============================================================
; sub $B7CF   (frame_off=+0, body @ $B7D4)
; ============================================================
  $B7D4  62                         PUSH_qimm   ; inline operand = 2
  $B7D5  E9 2E B4 02                CALL_abs_imm1          $B42E (try_ai_action) {bytecode}, $02
  $B7D9  D7 F0 B7                   JUMPT_abs              $B7F0
  $B7DC  64                         PUSH_qimm   ; inline operand = 4
  $B7DD  E9 2E B4 02                CALL_abs_imm1          $B42E (try_ai_action) {bytecode}, $02
  $B7E1  D7 F0 B7                   JUMPT_abs              $B7F0
  $B7E4  61                         PUSH_qimm   ; inline operand = 1
  $B7E5  E9 2E B4 02                CALL_abs_imm1          $B42E (try_ai_action) {bytecode}, $02
  $B7E9  D7 F0 B7                   JUMPT_abs              $B7F0
  $B7EC  40                         LOADL_qimm   ; inline operand = 0
  $B7ED  D6 F1 B7                   JUMP_abs               $B7F1
 >$B7F0  41                         LOADL_qimm   ; inline operand = 1
 >$B7F1  CF                         RETURN

; ============================================================
; sub $B7F2   (frame_off=-4, body @ $B7F7)
; ============================================================
  $B7F7  8A D2 7E                   LOADL_imm2             $7ED2 (target_cells)
  $B7FA  2B                         STORE_quick   ; inline operand = 11
  $B7FB  A5 8E 7A                   BYTE_LOADL_abs         $7A8E (work_cell_y)
  $B7FE  B3                         PUSHL
  $B7FF  A5 8F 7A                   BYTE_LOADL_abs         $7A8F (work_cell_x)
  $B802  B3                         PUSHL
  $B803  E9 78 89 04                CALL_abs_imm1          $8978 (cell_terrain) {native}, $04
  $B807  58                         LOADR_qimm   ; inline operand = 8
  $B808  C1                         CMPNE
  $B809  D8 55 B8                   JUMPF_abs              $B855
  $B80C  40                         LOADL_qimm   ; inline operand = 0
  $B80D  2A                         STORE_quick   ; inline operand = 10
 >$B80E  0A                         LOADL_quick   ; inline operand = 10
  $B80F  D2                         LSHIFT1
  $B810  8C D2 BA                   LOADR_imm2             $BAD2
  $B813  BB                         ADD
  $B814  B0                         DEREF
  $B815  53                         LOADR_qimm   ; inline operand = 3
  $B816  C0                         CMPEQ
  $B817  D8 1E B8                   JUMPF_abs              $B81E
  $B81A  42                         LOADL_qimm   ; inline operand = 2
  $B81B  D6 25 B8                   JUMP_abs               $B825
 >$B81E  0A                         LOADL_quick   ; inline operand = 10
  $B81F  D2                         LSHIFT1
  $B820  8C D2 BA                   LOADR_imm2             $BAD2
  $B823  BB                         ADD
  $B824  B0                         DEREF
 >$B825  B3                         PUSHL
  $B826  0A                         LOADL_quick   ; inline operand = 10
  $B827  D2                         LSHIFT1
  $B828  8C D2 BA                   LOADR_imm2             $BAD2
  $B82B  BB                         ADD
  $B82C  B0                         DEREF
  $B82D  B3                         PUSHL
  $B82E  E9 5C B9 02                CALL_abs_imm1          $B95C (build_target_list) {native}, $02
  $B832  B3                         PUSHL
  $B833  E9 97 B6 04                CALL_abs_imm1          $B697 (sort_target_cells) {bytecode}, $04
  $B837  0B                         LOADL_quick   ; inline operand = 11
  $B838  B0                         DEREF
  $B839  8C FF 00                   LOADR_imm2             $00FF
  $B83C  C1                         CMPNE
  $B83D  D8 4C B8                   JUMPF_abs              $B84C
  $B840  0B                         LOADL_quick   ; inline operand = 11
  $B841  B0                         DEREF
  $B842  A8 26 7F                   STORE_abs              $7F26 (cur_cell_x)
  $B845  0B                         LOADL_quick   ; inline operand = 11
  $B846  72                         ADD_qimm   ; inline operand = 2
  $B847  B0                         DEREF
  $B848  A8 28 7F                   STORE_abs              $7F28 (cur_cell_y)
  $B84B  CF                         RETURN
 >$B84C  0A                         LOADL_quick   ; inline operand = 10
  $B84D  D0                         INC
  $B84E  2A                         STORE_quick   ; inline operand = 10
  $B84F  0A                         LOADL_quick   ; inline operand = 10
  $B850  53                         LOADR_qimm   ; inline operand = 3
  $B851  C6                         UCMPLT
  $B852  D7 0E B8                   JUMPT_abs              $B80E
 >$B855  A5 8F 7A                   BYTE_LOADL_abs         $7A8F (work_cell_x)
  $B858  A8 26 7F                   STORE_abs              $7F26 (cur_cell_x)
  $B85B  A5 8E 7A                   BYTE_LOADL_abs         $7A8E (work_cell_y)
  $B85E  A8 28 7F                   STORE_abs              $7F28 (cur_cell_y)
  $B861  CF                         RETURN

; ============================================================
; sub $B862   (frame_off=-15, body @ $B867)
; ============================================================
  $B867  3D                         PUSH_quick   ; inline operand = 13
  $B868  3C                         PUSH_quick   ; inline operand = 12
  $B869  E9 B7 88 04                CALL_abs_imm1          $88B7 (unit_at_cell) {native}, $04
  $B86D  85 F1                      STORE_near             $F1
  $B86F  B0                         DEREF
  $B870  2A                         STORE_quick   ; inline operand = 10
  $B871  0A                         LOADL_quick   ; inline operand = 10
  $B872  8F 10                      BYTE_ADD_imm1          +16
  $B874  D3                         BYTE_DEREF
  $B875  51                         LOADR_qimm   ; inline operand = 1
  $B876  BE                         URSHIFT
  $B877  A2 F5 FF                   BYTE_STORE_far         $FFF5
  $B87A  A4 92 7A                   LOADL_abs              $7A92 (cur_roster_node)
  $B87D  73                         ADD_qimm   ; inline operand = 3
  $B87E  D3                         BYTE_DEREF
  $B87F  D8 AC B8                   JUMPF_abs              $B8AC
  $B882  A0 F5 FF                   BYTE_LOADL_far         $FFF5
  $B885  D8 AC B8                   JUMPF_abs              $B8AC
  $B888  A5 DE 77                   BYTE_LOADL_abs         $77DE (battle_turn)
  $B88B  8B 12                      BYTE_LOADR_imm1        +18
  $B88D  C8                         UCMPGT
  $B88E  D7 AC B8                   JUMPT_abs              $B8AC
  $B891  61                         PUSH_qimm   ; inline operand = 1
  $B892  3A                         PUSH_quick   ; inline operand = 10
  $B893  E9 16 8A 04                CALL_abs_imm1          $8A16 (officer_stat) {native}, $04
  $B897  8B 3C                      BYTE_LOADR_imm1        +60
  $B899  C9                         UCMPGE
  $B89A  D8 AE B8                   JUMPF_abs              $B8AE
  $B89D  A4 90 7A                   LOADL_abs              $7A90 (cur_officer)
  $B8A0  8F 10                      BYTE_ADD_imm1          +16
  $B8A2  D3                         BYTE_DEREF
  $B8A3  B3                         PUSHL
  $B8A4  A0 F5 FF                   BYTE_LOADL_far         $FFF5
  $B8A7  B4                         POPR
  $B8A8  C8                         UCMPGT
  $B8A9  D8 AE B8                   JUMPF_abs              $B8AE
 >$B8AC  40                         LOADL_qimm   ; inline operand = 0
  $B8AD  CF                         RETURN
 >$B8AE  8A 75 75                   LOADL_imm2             $7575
  $B8B1  85 F3                      STORE_near             $F3
  $B8B3  41                         LOADL_qimm   ; inline operand = 1
  $B8B4  2B                         STORE_quick   ; inline operand = 11
 >$B8B5  3B                         PUSH_quick   ; inline operand = 11
  $B8B6  81 F1                      LOADL_near             $F1
  $B8B8  76                         ADD_qimm   ; inline operand = 6
  $B8B9  D3                         BYTE_DEREF
  $B8BA  B3                         PUSHL
  $B8BB  81 F1                      LOADL_near             $F1
  $B8BD  75                         ADD_qimm   ; inline operand = 5
  $B8BE  D3                         BYTE_DEREF
  $B8BF  B3                         PUSHL
  $B8C0  E9 D8 9B 06                CALL_abs_imm1          $9BD8 (move_cursor_dir) {native}, $06
  $B8C4  8B 11                      BYTE_LOADR_imm1        +17
  $B8C6  C9                         UCMPGE
  $B8C7  D7 3E B9                   JUMPT_abs              $B93E
  $B8CA  3B                         PUSH_quick   ; inline operand = 11
  $B8CB  AA 28 7F                   PUSH_abs               $7F28 (cur_cell_y)
  $B8CE  AA 26 7F                   PUSH_abs               $7F26 (cur_cell_x)
  $B8D1  E9 D8 9B 06                CALL_abs_imm1          $9BD8 (move_cursor_dir) {native}, $06
  $B8D5  29                         STORE_quick   ; inline operand = 9
  $B8D6  8C FF 00                   LOADR_imm2             $00FF
  $B8D9  C0                         CMPEQ
  $B8DA  D7 3E B9                   JUMPT_abs              $B93E
  $B8DD  AA 28 7F                   PUSH_abs               $7F28 (cur_cell_y)
  $B8E0  AA 26 7F                   PUSH_abs               $7F26 (cur_cell_x)
  $B8E3  E9 2F 98 04                CALL_abs_imm1          $982F (cell_free) {native}, $04
  $B8E7  D8 3E B9                   JUMPF_abs              $B93E
  $B8EA  09                         LOADL_quick   ; inline operand = 9
  $B8EB  D9 04 00 09 00 00 B9 10 00 3E B9 11 ... SWITCH_noncontig       count=4   ; .table 4 (key,target) + default (noncontiguous); SWITCH 9=>$B900 16=>$B93E 17=>$B93E 18=>$B93E default=>$B90A
 >$B900  AA 92 7A                   PUSH_abs               $7A92 (cur_roster_node)
  $B903  E9 B9 95 02                CALL_abs_imm1          $95B9 (officer_captured) {native}, $02
  $B907  D8 3E B9                   JUMPF_abs              $B93E
 >$B90A  A4 26 7F                   LOADL_abs              $7F26 (cur_cell_x)
  $B90D  D2                         LSHIFT1
  $B90E  B3                         PUSHL
  $B90F  A4 28 7F                   LOADL_abs              $7F28 (cur_cell_y)
  $B912  8B 1C                      BYTE_LOADR_imm1        +28
  $B914  B5                         MULT
  $B915  B4                         POPR
  $B916  BB                         ADD
  $B917  8C 3C 7D                   LOADR_imm2             $7D3C (cell_data)
  $B91A  BB                         ADD
  $B91B  B0                         DEREF
  $B91C  83 F3                      LOADR_near             $F3
  $B91E  C6                         UCMPLT
  $B91F  D8 3E B9                   JUMPF_abs              $B93E
  $B922  A4 26 7F                   LOADL_abs              $7F26 (cur_cell_x)
  $B925  D2                         LSHIFT1
  $B926  B3                         PUSHL
  $B927  A4 28 7F                   LOADL_abs              $7F28 (cur_cell_y)
  $B92A  8B 1C                      BYTE_LOADR_imm1        +28
  $B92C  B5                         MULT
  $B92D  B4                         POPR
  $B92E  BB                         ADD
  $B92F  8C 3C 7D                   LOADR_imm2             $7D3C (cell_data)
  $B932  BB                         ADD
  $B933  B0                         DEREF
  $B934  85 F3                      STORE_near             $F3
  $B936  A4 26 7F                   LOADL_abs              $7F26 (cur_cell_x)
  $B939  28                         STORE_quick   ; inline operand = 8
  $B93A  A4 28 7F                   LOADL_abs              $7F28 (cur_cell_y)
  $B93D  27                         STORE_quick   ; inline operand = 7
 >$B93E  0B                         LOADL_quick   ; inline operand = 11
  $B93F  D0                         INC
  $B940  2B                         STORE_quick   ; inline operand = 11
  $B941  0B                         LOADL_quick   ; inline operand = 11
  $B942  56                         LOADR_qimm   ; inline operand = 6
  $B943  C7                         UCMPLE
  $B944  D7 B5 B8                   JUMPT_abs              $B8B5
  $B947  81 F3                      LOADL_near             $F3
  $B949  8C 75 75                   LOADR_imm2             $7575
  $B94C  C6                         UCMPLT
  $B94D  D8 5A B9                   JUMPF_abs              $B95A
  $B950  08                         LOADL_quick   ; inline operand = 8
  $B951  A8 26 7F                   STORE_abs              $7F26 (cur_cell_x)
  $B954  07                         LOADL_quick   ; inline operand = 7
  $B955  A8 28 7F                   STORE_abs              $7F28 (cur_cell_y)
  $B958  41                         LOADL_qimm   ; inline operand = 1
  $B959  CF                         RETURN
 >$B95A  40                         LOADL_qimm   ; inline operand = 0
  $B95B  CF                         RETURN

