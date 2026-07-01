VM bytecode disassembly
  ROM:          Bandit Kings of Ancient China (USA).nes
  mode:         bulk dump of bank 15
  opcode spec:  vm-opcodes-v2.toml via nobunaga_vm.OPCODE_INFO (execution-validated lengths)
  labels:       0 CPU addresses named

  bank 15: found 30 bytecode-subroutine stubs

; ============================================================
; sub $A0C4   (frame_off=+0, body @ $A0C9)
; ============================================================
  $A0C9  A4 F4 71                   LOADL_abs              $71F4 (turn_counter)
  $A0CC  8C 5B 04                   LOADR_imm2             $045B
  $A0CF  C6                         UCMPLT
  $A0D0  D8 D4 A0                   JUMPF_abs              $A0D4
  $A0D3  CF                         RETURN
 >$A0D4  0C                         LOADL_quick   ; inline operand = 12
  $A0D5  8F 11                      BYTE_ADD_imm1          +17
  $A0D7  D3                         BYTE_DEREF
  $A0D8  8B 3F                      BYTE_LOADR_imm1        +63
  $A0DA  DA                         AND
  $A0DB  8B 21                      BYTE_LOADR_imm1        +33
  $A0DD  C0                         CMPEQ
  $A0DE  D8 E2 A0                   JUMPF_abs              $A0E2
  $A0E1  CF                         RETURN
 >$A0E2  0C                         LOADL_quick   ; inline operand = 12
  $A0E3  8F 11                      BYTE_ADD_imm1          +17
  $A0E5  D3                         BYTE_DEREF
  $A0E6  8C A0 00                   LOADR_imm2             $00A0
  $A0E9  DA                         AND
  $A0EA  8C A0 00                   LOADR_imm2             $00A0
  $A0ED  C0                         CMPEQ
  $A0EE  D8 0C A1                   JUMPF_abs              $A10C
  $A0F1  3C                         PUSH_quick   ; inline operand = 12
  $A0F2  E9 8C D1 02                CALL_abs_imm1          $D18C (get_char_field23) {bytecode}, $02
  $A0F6  B3                         PUSHL
  $A0F7  0D                         LOADL_quick   ; inline operand = 13
  $A0F8  B4                         POPR
  $A0F9  C8                         UCMPGT
  $A0FA  D8 0C A1                   JUMPF_abs              $A10C
  $A0FD  65                         PUSH_qimm   ; inline operand = 5
  $A0FE  E9 97 DC 02                CALL_abs_imm1          $DC97 (roll_percent) {bytecode}, $02
  $A102  D8 0C A1                   JUMPF_abs              $A10C
  $A105  8D 37                      BYTE_PUSH_imm1         +55
  $A107  3C                         PUSH_quick   ; inline operand = 12
  $A108  E9 18 D2 04                CALL_abs_imm1          $D218 (set_officer_type) {bytecode}, $04
 >$A10C  CF                         RETURN

; ============================================================
; sub $A10D   (frame_off=-4, body @ $A112)
; ============================================================
  $A112  0C                         LOADL_quick   ; inline operand = 12
  $A113  74                         ADD_qimm   ; inline operand = 4
  $A114  D3                         BYTE_DEREF
  $A115  2B                         STORE_quick   ; inline operand = 11
  $A116  0B                         LOADL_quick   ; inline operand = 11
  $A117  8B 18                      BYTE_LOADR_imm1        +24
  $A119  B5                         MULT
  $A11A  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $A11D  BB                         ADD
  $A11E  2A                         STORE_quick   ; inline operand = 10
  $A11F  0C                         LOADL_quick   ; inline operand = 12
  $A120  8F 11                      BYTE_ADD_imm1          +17
  $A122  D3                         BYTE_DEREF
  $A123  8B 3F                      BYTE_LOADR_imm1        +63
  $A125  DA                         AND
  $A126  8B 21                      BYTE_LOADR_imm1        +33
  $A128  C0                         CMPEQ
  $A129  D8 3C A1                   JUMPF_abs              $A13C
  $A12C  0A                         LOADL_quick   ; inline operand = 10
  $A12D  8F 16                      BYTE_ADD_imm1          +22
  $A12F  B0                         DEREF
  $A130  D8 3C A1                   JUMPF_abs              $A13C
  $A133  8D 5A                      BYTE_PUSH_imm1         +90
  $A135  E9 97 DC 02                CALL_abs_imm1          $DC97 (roll_percent) {bytecode}, $02
  $A139  D8 3D A1                   JUMPF_abs              $A13D
 >$A13C  CF                         RETURN
 >$A13D  0A                         LOADL_quick   ; inline operand = 10
  $A13E  8F 16                      BYTE_ADD_imm1          +22
  $A140  B0                         DEREF
  $A141  73                         ADD_qimm   ; inline operand = 3
  $A142  D3                         BYTE_DEREF
  $A143  8B 12                      BYTE_LOADR_imm1        +18
  $A145  B5                         MULT
  $A146  8C 16 60                   LOADR_imm2             $6016
  $A149  BB                         ADD
  $A14A  D3                         BYTE_DEREF
  $A14B  8B 3F                      BYTE_LOADR_imm1        +63
  $A14D  DA                         AND
  $A14E  D8 52 A1                   JUMPF_abs              $A152
  $A151  CF                         RETURN
 >$A152  8D 31                      BYTE_PUSH_imm1         +49
  $A154  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $A158  2B                         STORE_quick   ; inline operand = 11
  $A159  0B                         LOADL_quick   ; inline operand = 11
  $A15A  8B 18                      BYTE_LOADR_imm1        +24
  $A15C  B5                         MULT
  $A15D  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $A160  BB                         ADD
  $A161  2A                         STORE_quick   ; inline operand = 10
  $A162  0A                         LOADL_quick   ; inline operand = 10
  $A163  8F 16                      BYTE_ADD_imm1          +22
  $A165  B0                         DEREF
  $A166  D8 87 A1                   JUMPF_abs              $A187
  $A169  0A                         LOADL_quick   ; inline operand = 10
  $A16A  8F 12                      BYTE_ADD_imm1          +18
  $A16C  D3                         BYTE_DEREF
  $A16D  8B 28                      BYTE_LOADR_imm1        +40
  $A16F  C9                         UCMPGE
  $A170  D8 87 A1                   JUMPF_abs              $A187
  $A173  0A                         LOADL_quick   ; inline operand = 10
  $A174  8F 16                      BYTE_ADD_imm1          +22
  $A176  B0                         DEREF
  $A177  73                         ADD_qimm   ; inline operand = 3
  $A178  D3                         BYTE_DEREF
  $A179  8B 12                      BYTE_LOADR_imm1        +18
  $A17B  B5                         MULT
  $A17C  8C 16 60                   LOADR_imm2             $6016
  $A17F  BB                         ADD
  $A180  D3                         BYTE_DEREF
  $A181  8B 3F                      BYTE_LOADR_imm1        +63
  $A183  DA                         AND
  $A184  D8 52 A1                   JUMPF_abs              $A152
 >$A187  3A                         PUSH_quick   ; inline operand = 10
  $A188  E9 B0 D0 02                CALL_abs_imm1          $D0B0 (count_list_next2) {bytecode}, $02
  $A18C  8B 23                      BYTE_LOADR_imm1        +35
  $A18E  C9                         UCMPGE
  $A18F  D8 93 A1                   JUMPF_abs              $A193
  $A192  CF                         RETURN
 >$A193  3B                         PUSH_quick   ; inline operand = 11
  $A194  0C                         LOADL_quick   ; inline operand = 12
  $A195  74                         ADD_qimm   ; inline operand = 4
  $A196  D3                         BYTE_DEREF
  $A197  B3                         PUSHL
  $A198  3C                         PUSH_quick   ; inline operand = 12
  $A199  E9 57 87 06                CALL_abs_imm1          $8757 (migrate_wanderer) {native}, $06
  $A19D  0C                         LOADL_quick   ; inline operand = 12
  $A19E  75                         ADD_qimm   ; inline operand = 5
  $A19F  B3                         PUSHL
  $A1A0  65                         PUSH_qimm   ; inline operand = 5
  $A1A1  63                         PUSH_qimm   ; inline operand = 3
  $A1A2  0C                         LOADL_quick   ; inline operand = 12
  $A1A3  75                         ADD_qimm   ; inline operand = 5
  $A1A4  D3                         BYTE_DEREF
  $A1A5  B3                         PUSHL
  $A1A6  E9 3F E1 06                CALL_abs_imm1          $E13F (muldiv) {bytecode}, $06
  $A1AA  D4                         BYTE_POPSTORE
  $A1AB  CF                         RETURN

; ============================================================
; sub $A1AC   (frame_off=+0, body @ $A1B1)
; ============================================================
  $A1B1  3D                         PUSH_quick   ; inline operand = 13
  $A1B2  3C                         PUSH_quick   ; inline operand = 12
  $A1B3  E9 C4 A0 04                CALL_abs_imm1          $A0C4 (check_officer_aging) {bytecode}, $04
  $A1B7  3C                         PUSH_quick   ; inline operand = 12
  $A1B8  E9 0D A1 02                CALL_abs_imm1          $A10D (captured_officer_flee) {bytecode}, $02
  $A1BC  CF                         RETURN

; ============================================================
; sub $A1BD   (frame_off=+0, body @ $A1C2)
; ============================================================
  $A1C2  8E F3 00                   PUSH_imm2              $00F3
  $A1C5  8E E0 A1                   PUSH_imm2              $A1E0
  $A1C8  8E 04 A0                   PUSH_imm2              $A004
  $A1CB  8D 11                      BYTE_PUSH_imm1         +17
  $A1CD  8D 1C                      BYTE_PUSH_imm1         +28
  $A1CF  63                         PUSH_qimm   ; inline operand = 3
  $A1D0  62                         PUSH_qimm   ; inline operand = 2
  $A1D1  68                         PUSH_qimm   ; inline operand = 8
  $A1D2  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $A1D6  60                         PUSH_qimm   ; inline operand = 0
  $A1D7  8E 20 AD                   PUSH_imm2              $AD20
  $A1DA  8E F0 00                   PUSH_imm2              $00F0
  $A1DD  62                         PUSH_qimm   ; inline operand = 2
  $A1DE  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $A1E2  CF                         RETURN

; ============================================================
; sub $A1E3   (frame_off=-4, body @ $A1E8)
; ============================================================
  $A1E8  0C                         LOADL_quick   ; inline operand = 12
  $A1E9  8B 1B                      BYTE_LOADR_imm1        +27
  $A1EB  B5                         MULT
  $A1EC  8C EC 97                   LOADR_imm2             $97EC
  $A1EF  BB                         ADD
  $A1F0  2B                         STORE_quick   ; inline operand = 11
  $A1F1  62                         PUSH_qimm   ; inline operand = 2
  $A1F2  DE FC FF                   LEAL_far               $FFFC
  $A1F5  B3                         PUSHL
  $A1F6  0B                         LOADL_quick   ; inline operand = 11
  $A1F7  7C                         ADD_qimm   ; inline operand = 12
  $A1F8  B3                         PUSHL
  $A1F9  8E FB 00                   PUSH_imm2              $00FB
  $A1FC  61                         PUSH_qimm   ; inline operand = 1
  $A1FD  E9 DC F2 0A                CALL_abs_imm1          $F2DC (memcpy_banked) {native}, $0A
  $A201  0D                         LOADL_quick   ; inline operand = 13
  $A202  8C 9D BA                   LOADR_imm2             $BA9D
  $A205  BB                         ADD
  $A206  D3                         BYTE_DEREF
  $A207  B3                         PUSHL
  $A208  0D                         LOADL_quick   ; inline operand = 13
  $A209  8C 99 BA                   LOADR_imm2             $BA99
  $A20C  BB                         ADD
  $A20D  D3                         BYTE_DEREF
  $A20E  B3                         PUSHL
  $A20F  61                         PUSH_qimm   ; inline operand = 1
  $A210  61                         PUSH_qimm   ; inline operand = 1
  $A211  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $A214  B3                         PUSHL
  $A215  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $A218  B3                         PUSHL
  $A219  67                         PUSH_qimm   ; inline operand = 7
  $A21A  E9 3F EE 0E                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0E
  $A21E  CF                         RETURN

; ============================================================
; sub $A21F   (frame_off=+0, body @ $A224)
; ============================================================
  $A224  65                         PUSH_qimm   ; inline operand = 5
  $A225  E9 97 DC 02                CALL_abs_imm1          $DC97 (roll_percent) {bytecode}, $02
  $A229  CF                         RETURN

; ============================================================
; sub $A22A   (frame_off=-2, body @ $A22F)
; ============================================================
  $A22F  0C                         LOADL_quick   ; inline operand = 12
  $A230  8B 18                      BYTE_LOADR_imm1        +24
  $A232  B5                         MULT
  $A233  8C 49 73                   LOADR_imm2             $7349
  $A236  BB                         ADD
  $A237  2B                         STORE_quick   ; inline operand = 11
  $A238  0B                         LOADL_quick   ; inline operand = 11
  $A239  D3                         BYTE_DEREF
  $A23A  B3                         PUSHL
  $A23B  89 64                      BYTE_LOADL_imm1        +100
  $A23D  B4                         POPR
  $A23E  BC                         SUB
  $A23F  B3                         PUSHL
  $A240  E9 97 DC 02                CALL_abs_imm1          $DC97 (roll_percent) {bytecode}, $02
  $A244  CF                         RETURN

; ============================================================
; sub $A245   (frame_off=+0, body @ $A24A)
; ============================================================
  $A24A  0C                         LOADL_quick   ; inline operand = 12
  $A24B  8B 18                      BYTE_LOADR_imm1        +24
  $A24D  B5                         MULT
  $A24E  8C 50 73                   LOADR_imm2             $7350 (prefecture_alt)
  $A251  BB                         ADD
  $A252  B0                         DEREF
  $A253  D7 5A A2                   JUMPT_abs              $A25A
  $A256  40                         LOADL_qimm   ; inline operand = 0
  $A257  D6 5B A2                   JUMP_abs               $A25B
 >$A25A  41                         LOADL_qimm   ; inline operand = 1
 >$A25B  CF                         RETURN

; ============================================================
; sub $A25C   (frame_off=-2, body @ $A261)
; ============================================================
  $A261  62                         PUSH_qimm   ; inline operand = 2
  $A262  63                         PUSH_qimm   ; inline operand = 3
  $A263  A4 F4 71                   LOADL_abs              $71F4 (turn_counter)
  $A266  56                         LOADR_qimm   ; inline operand = 6
  $A267  BA                         UMOD
  $A268  B3                         PUSHL
  $A269  E9 3F E1 06                CALL_abs_imm1          $E13F (muldiv) {bytecode}, $06
  $A26D  2B                         STORE_quick   ; inline operand = 11
  $A26E  A5 F9 71                   BYTE_LOADL_abs         $71F9 (difficulty)
  $A271  B3                         PUSHL
  $A272  66                         PUSH_qimm   ; inline operand = 6
  $A273  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $A277  B4                         POPR
  $A278  BB                         ADD
  $A279  1B                         LOADR_quick   ; inline operand = 11
  $A27A  BB                         ADD
  $A27B  B3                         PUSHL
  $A27C  E9 97 DC 02                CALL_abs_imm1          $DC97 (roll_percent) {bytecode}, $02
  $A280  CF                         RETURN

; ============================================================
; sub $A281   (frame_off=-8, body @ $A286)
; ============================================================
  $A286  8A 64 7A                   LOADL_imm2             $7A64 (battle_ui_arg)
  $A289  2A                         STORE_quick   ; inline operand = 10
  $A28A  40                         LOADL_qimm   ; inline operand = 0
  $A28B  29                         STORE_quick   ; inline operand = 9
  $A28C  40                         LOADL_qimm   ; inline operand = 0
  $A28D  2B                         STORE_quick   ; inline operand = 11
 >$A28E  AC 1F A2                   CALL_abs               $A21F (roll_5pct) {bytecode}
  $A291  D8 C9 A2                   JUMPF_abs              $A2C9
  $A294  0B                         LOADL_quick   ; inline operand = 11
  $A295  8B 18                      BYTE_LOADR_imm1        +24
  $A297  B5                         MULT
  $A298  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $A29B  BB                         ADD
  $A29C  B3                         PUSHL
  $A29D  E9 81 D0 02                CALL_abs_imm1          $D081 (sub_matches_player) {bytecode}, $02
  $A2A1  D8 A8 A2                   JUMPF_abs              $A2A8
  $A2A4  41                         LOADL_qimm   ; inline operand = 1
  $A2A5  D6 B7 A2                   JUMP_abs               $A2B7
 >$A2A8  A5 F9 71                   BYTE_LOADL_abs         $71F9 (difficulty)
  $A2AB  5A                         LOADR_qimm   ; inline operand = 10
  $A2AC  B5                         MULT
  $A2AD  B3                         PUSHL
  $A2AE  89 64                      BYTE_LOADL_imm1        +100
  $A2B0  B4                         POPR
  $A2B1  BC                         SUB
  $A2B2  B3                         PUSHL
  $A2B3  E9 97 DC 02                CALL_abs_imm1          $DC97 (roll_percent) {bytecode}, $02
 >$A2B7  D8 C9 A2                   JUMPF_abs              $A2C9
  $A2BA  0C                         LOADL_quick   ; inline operand = 12
  $A2BB  D8 C5 A2                   JUMPF_abs              $A2C5
  $A2BE  3B                         PUSH_quick   ; inline operand = 11
  $A2BF  0C                         LOADL_quick   ; inline operand = 12
  $A2C0  EA 02                      CALLPTR_imm1           $02
  $A2C2  D6 C6 A2                   JUMP_abs               $A2C6
 >$A2C5  41                         LOADL_qimm   ; inline operand = 1
 >$A2C6  D7 CD A2                   JUMPT_abs              $A2CD
 >$A2C9  40                         LOADL_qimm   ; inline operand = 0
  $A2CA  D6 CE A2                   JUMP_abs               $A2CE
 >$A2CD  41                         LOADL_qimm   ; inline operand = 1
 >$A2CE  28                         STORE_quick   ; inline operand = 8
  $A2CF  08                         LOADL_quick   ; inline operand = 8
  $A2D0  D8 D7 A2                   JUMPF_abs              $A2D7
  $A2D3  08                         LOADL_quick   ; inline operand = 8
  $A2D4  D6 D8 A2                   JUMP_abs               $A2D8
 >$A2D7  09                         LOADL_quick   ; inline operand = 9
 >$A2D8  29                         STORE_quick   ; inline operand = 9
  $A2D9  0A                         LOADL_quick   ; inline operand = 10
  $A2DA  72                         ADD_qimm   ; inline operand = 2
  $A2DB  2A                         STORE_quick   ; inline operand = 10
  $A2DC  8F FE                      BYTE_ADD_imm1          -2
  $A2DE  B3                         PUSHL
  $A2DF  08                         LOADL_quick   ; inline operand = 8
  $A2E0  B1                         POPSTORE
  $A2E1  0B                         LOADL_quick   ; inline operand = 11
  $A2E2  D0                         INC
  $A2E3  2B                         STORE_quick   ; inline operand = 11
  $A2E4  0B                         LOADL_quick   ; inline operand = 11
  $A2E5  8B 31                      BYTE_LOADR_imm1        +49
  $A2E7  C6                         UCMPLT
  $A2E8  D7 8E A2                   JUMPT_abs              $A28E
  $A2EB  09                         LOADL_quick   ; inline operand = 9
  $A2EC  CF                         RETURN

; ============================================================
; sub $A2ED   (frame_off=+0, body @ $A2F2)
; ============================================================
  $A2F2  A5 F9 71                   BYTE_LOADL_abs         $71F9 (difficulty)
  $A2F5  D2                         LSHIFT1
  $A2F6  B3                         PUSHL
  $A2F7  66                         PUSH_qimm   ; inline operand = 6
  $A2F8  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $A2FC  B4                         POPR
  $A2FD  BB                         ADD
  $A2FE  7A                         ADD_qimm   ; inline operand = 10
  $A2FF  CF                         RETURN

; ============================================================
; sub $A300   (frame_off=+0, body @ $A305)
; ============================================================
  $A305  A5 F9 71                   BYTE_LOADL_abs         $71F9 (difficulty)
  $A308  D2                         LSHIFT1
  $A309  B3                         PUSHL
  $A30A  6B                         PUSH_qimm   ; inline operand = 11
  $A30B  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $A30F  B4                         POPR
  $A310  BB                         ADD
  $A311  7A                         ADD_qimm   ; inline operand = 10
  $A312  CF                         RETURN

; ============================================================
; sub $A313   (frame_off=+0, body @ $A318)
; ============================================================
  $A318  A5 F9 71                   BYTE_LOADL_abs         $71F9 (difficulty)
  $A31B  D2                         LSHIFT1
  $A31C  B3                         PUSHL
  $A31D  6B                         PUSH_qimm   ; inline operand = 11
  $A31E  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $A322  B4                         POPR
  $A323  BB                         ADD
  $A324  8F 19                      BYTE_ADD_imm1          +25
  $A326  CF                         RETURN

; ============================================================
; sub $A327   (frame_off=-14, body @ $A32C)
; ============================================================
  $A32C  8D 5A                      BYTE_PUSH_imm1         +90
  $A32E  E9 97 DC 02                CALL_abs_imm1          $DC97 (roll_percent) {bytecode}, $02
  $A332  D8 36 A3                   JUMPF_abs              $A336
  $A335  CF                         RETURN
 >$A336  8E 45 A2                   PUSH_imm2              $A245 (prefecture_occupied)
  $A339  E9 81 A2 02                CALL_abs_imm1          $A281 (select_affected_prefectures) {bytecode}, $02
  $A33D  D7 41 A3                   JUMPT_abs              $A341
  $A340  CF                         RETURN
 >$A341  AC 15 CF                   CALL_abs               $CF15 (msgbox_de5c) {bytecode}
  $A344  8E A1 BA                   PUSH_imm2              $BAA1 (msg_the_citizens_have_starteda_festival)
  $A347  E9 8B CF 02                CALL_abs_imm1          $CF8B (draw_label_de6c) {bytecode}, $02
  $A34B  61                         PUSH_qimm   ; inline operand = 1
  $A34C  61                         PUSH_qimm   ; inline operand = 1
  $A34D  68                         PUSH_qimm   ; inline operand = 8
  $A34E  6B                         PUSH_qimm   ; inline operand = 11
  $A34F  62                         PUSH_qimm   ; inline operand = 2
  $A350  8E A5 A7                   PUSH_imm2              $A7A5
  $A353  8E F0 00                   PUSH_imm2              $00F0
  $A356  62                         PUSH_qimm   ; inline operand = 2
  $A357  E9 18 C1 10                CALL_abs_imm1          $C118 (call_in_bank) {native}, $10
  $A35B  8E 3A B0                   PUSH_imm2              $B03A
  $A35E  E9 02 D6 02                CALL_abs_imm1          $D602 (load_palette) {bytecode}, $02
  $A362  60                         PUSH_qimm   ; inline operand = 0
  $A363  60                         PUSH_qimm   ; inline operand = 0
  $A364  69                         PUSH_qimm   ; inline operand = 9
  $A365  6A                         PUSH_qimm   ; inline operand = 10
  $A366  68                         PUSH_qimm   ; inline operand = 8
  $A367  6B                         PUSH_qimm   ; inline operand = 11
  $A368  67                         PUSH_qimm   ; inline operand = 7
  $A369  E9 3F EE 0E                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0E
  $A36D  8E F3 00                   PUSH_imm2              $00F3
  $A370  8E 18 A8                   PUSH_imm2              $A818
  $A373  8E E0 A7                   PUSH_imm2              $A7E0
  $A376  67                         PUSH_qimm   ; inline operand = 7
  $A377  68                         PUSH_qimm   ; inline operand = 8
  $A378  69                         PUSH_qimm   ; inline operand = 9
  $A379  6C                         PUSH_qimm   ; inline operand = 12
  $A37A  68                         PUSH_qimm   ; inline operand = 8
  $A37B  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $A37F  8E DC BA                   PUSH_imm2              $BADC
  $A382  E9 B5 C7 02                CALL_abs_imm1          $C7B5 (render_text_2x) {bytecode}, $02
  $A386  8E 42 A8                   PUSH_imm2              $A842
  $A389  8E F0 00                   PUSH_imm2              $00F0
  $A38C  62                         PUSH_qimm   ; inline operand = 2
  $A38D  E9 18 C1 06                CALL_abs_imm1          $C118 (call_in_bank) {native}, $06
  $A391  41                         LOADL_qimm   ; inline operand = 1
  $A392  A8 8A 7C                   STORE_abs              $7C8A (event_shown)
  $A395  AC BD A1                   CALL_abs               $A1BD (draw_event_banner) {bytecode}
  $A398  8A 64 7A                   LOADL_imm2             $7A64 (battle_ui_arg)
  $A39B  26                         STORE_quick   ; inline operand = 6
  $A39C  40                         LOADL_qimm   ; inline operand = 0
  $A39D  2B                         STORE_quick   ; inline operand = 11
 >$A39E  0B                         LOADL_quick   ; inline operand = 11
  $A39F  8B 18                      BYTE_LOADR_imm1        +24
  $A3A1  B5                         MULT
  $A3A2  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $A3A5  BB                         ADD
  $A3A6  28                         STORE_quick   ; inline operand = 8
  $A3A7  06                         LOADL_quick   ; inline operand = 6
  $A3A8  72                         ADD_qimm   ; inline operand = 2
  $A3A9  26                         STORE_quick   ; inline operand = 6
  $A3AA  8F FE                      BYTE_ADD_imm1          -2
  $A3AC  B0                         DEREF
  $A3AD  D8 54 A4                   JUMPF_abs              $A454
  $A3B0  08                         LOADL_quick   ; inline operand = 8
  $A3B1  8F 16                      BYTE_ADD_imm1          +22
  $A3B3  B0                         DEREF
  $A3B4  D8 C1 A3                   JUMPF_abs              $A3C1
  $A3B7  08                         LOADL_quick   ; inline operand = 8
  $A3B8  8F 12                      BYTE_ADD_imm1          +18
  $A3BA  D3                         BYTE_DEREF
  $A3BB  8B 28                      BYTE_LOADR_imm1        +40
  $A3BD  C9                         UCMPGE
  $A3BE  D7 C5 A3                   JUMPT_abs              $A3C5
 >$A3C1  40                         LOADL_qimm   ; inline operand = 0
  $A3C2  D6 C6 A3                   JUMP_abs               $A3C6
 >$A3C5  41                         LOADL_qimm   ; inline operand = 1
 >$A3C6  25                         STORE_quick   ; inline operand = 5
  $A3C7  60                         PUSH_qimm   ; inline operand = 0
  $A3C8  3B                         PUSH_quick   ; inline operand = 11
  $A3C9  E9 E3 A1 04                CALL_abs_imm1          $A1E3 (mark_prefecture_event) {bytecode}, $04
  $A3CD  8D 64                      BYTE_PUSH_imm1         +100
  $A3CF  A5 F9 71                   BYTE_LOADL_abs         $71F9 (difficulty)
  $A3D2  B3                         PUSHL
  $A3D3  66                         PUSH_qimm   ; inline operand = 6
  $A3D4  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $A3D8  7F                         ADD_qimm   ; inline operand = 15
  $A3D9  B4                         POPR
  $A3DA  BC                         SUB
  $A3DB  B3                         PUSHL
  $A3DC  08                         LOADL_quick   ; inline operand = 8
  $A3DD  8F 12                      BYTE_ADD_imm1          +18
  $A3DF  B3                         PUSHL
  $A3E0  E9 29 E2 06                CALL_abs_imm1          $E229 (add_byte_clamped) {bytecode}, $06
  $A3E4  6B                         PUSH_qimm   ; inline operand = 11
  $A3E5  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $A3E9  75                         ADD_qimm   ; inline operand = 5
  $A3EA  B3                         PUSHL
  $A3EB  08                         LOADL_quick   ; inline operand = 8
  $A3EC  7E                         ADD_qimm   ; inline operand = 14
  $A3ED  B3                         PUSHL
  $A3EE  E9 42 E2 04                CALL_abs_imm1          $E242 (sub_byte_saturating) {bytecode}, $04
  $A3F2  8E FC D2                   PUSH_imm2              $D2FC (deref_word)
  $A3F5  8E 47 79                   PUSH_imm2              $7947 (officer_list_buf)
  $A3F8  38                         PUSH_quick   ; inline operand = 8
  $A3F9  E9 5B D4 06                CALL_abs_imm1          $D45B (build_officer_list) {bytecode}, $06
  $A3FD  29                         STORE_quick   ; inline operand = 9
  $A3FE  8A 47 79                   LOADL_imm2             $7947 (officer_list_buf)
  $A401  27                         STORE_quick   ; inline operand = 7
  $A402  05                         LOADL_quick   ; inline operand = 5
  $A403  D7 2D A4                   JUMPT_abs              $A42D
  $A406  08                         LOADL_quick   ; inline operand = 8
  $A407  8F 16                      BYTE_ADD_imm1          +22
  $A409  B0                         DEREF
  $A40A  D8 2D A4                   JUMPF_abs              $A42D
  $A40D  08                         LOADL_quick   ; inline operand = 8
  $A40E  8F 12                      BYTE_ADD_imm1          +18
  $A410  D3                         BYTE_DEREF
  $A411  8B 28                      BYTE_LOADR_imm1        +40
  $A413  C9                         UCMPGE
  $A414  D8 2D A4                   JUMPF_abs              $A42D
  $A417  8E E7 03                   PUSH_imm2              $03E7
  $A41A  6C                         PUSH_qimm   ; inline operand = 12
  $A41B  08                         LOADL_quick   ; inline operand = 8
  $A41C  8F 16                      BYTE_ADD_imm1          +22
  $A41E  B0                         DEREF
  $A41F  73                         ADD_qimm   ; inline operand = 3
  $A420  D3                         BYTE_DEREF
  $A421  8B 12                      BYTE_LOADR_imm1        +18
  $A423  B5                         MULT
  $A424  8C 13 60                   LOADR_imm2             $6013 (char0_popularity)
  $A427  BB                         ADD
  $A428  B3                         PUSHL
  $A429  E9 63 E1 06                CALL_abs_imm1          $E163 (add_word_clamped) {bytecode}, $06
 >$A42D  40                         LOADL_qimm   ; inline operand = 0
  $A42E  D6 4D A4                   JUMP_abs               $A44D
 >$A431  8D 64                      BYTE_PUSH_imm1         +100
  $A433  A5 F9 71                   BYTE_LOADL_abs         $71F9 (difficulty)
  $A436  B3                         PUSHL
  $A437  66                         PUSH_qimm   ; inline operand = 6
  $A438  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $A43C  7A                         ADD_qimm   ; inline operand = 10
  $A43D  B4                         POPR
  $A43E  BC                         SUB
  $A43F  B3                         PUSHL
  $A440  07                         LOADL_quick   ; inline operand = 7
  $A441  B0                         DEREF
  $A442  7D                         ADD_qimm   ; inline operand = 13
  $A443  B3                         PUSHL
  $A444  E9 29 E2 06                CALL_abs_imm1          $E229 (add_byte_clamped) {bytecode}, $06
  $A448  07                         LOADL_quick   ; inline operand = 7
  $A449  72                         ADD_qimm   ; inline operand = 2
  $A44A  27                         STORE_quick   ; inline operand = 7
  $A44B  0A                         LOADL_quick   ; inline operand = 10
  $A44C  D0                         INC
 >$A44D  2A                         STORE_quick   ; inline operand = 10
  $A44E  0A                         LOADL_quick   ; inline operand = 10
  $A44F  19                         LOADR_quick   ; inline operand = 9
  $A450  C6                         UCMPLT
  $A451  D7 31 A4                   JUMPT_abs              $A431
 >$A454  0B                         LOADL_quick   ; inline operand = 11
  $A455  D0                         INC
  $A456  2B                         STORE_quick   ; inline operand = 11
  $A457  0B                         LOADL_quick   ; inline operand = 11
  $A458  8B 31                      BYTE_LOADR_imm1        +49
  $A45A  C6                         UCMPLT
  $A45B  D7 9E A3                   JUMPT_abs              $A39E
  $A45E  CF                         RETURN

; ============================================================
; sub $A45F   (frame_off=-8, body @ $A464)
; ============================================================
  $A464  A5 F9 71                   BYTE_LOADL_abs         $71F9 (difficulty)
  $A467  B3                         PUSHL
  $A468  89 41                      BYTE_LOADL_imm1        +65
  $A46A  B4                         POPR
  $A46B  BC                         SUB
  $A46C  B3                         PUSHL
  $A46D  E9 97 DC 02                CALL_abs_imm1          $DC97 (roll_percent) {bytecode}, $02
  $A471  D8 75 A4                   JUMPF_abs              $A475
  $A474  CF                         RETURN
 >$A475  60                         PUSH_qimm   ; inline operand = 0
  $A476  E9 81 A2 02                CALL_abs_imm1          $A281 (select_affected_prefectures) {bytecode}, $02
  $A47A  D7 7E A4                   JUMPT_abs              $A47E
  $A47D  CF                         RETURN
 >$A47E  AC 15 CF                   CALL_abs               $CF15 (msgbox_de5c) {bytecode}
  $A481  8E DF BA                   PUSH_imm2              $BADF (msg_this_year_s_heavy_snowfallhas)
  $A484  E9 8B CF 02                CALL_abs_imm1          $CF8B (draw_label_de6c) {bytecode}, $02
  $A488  61                         PUSH_qimm   ; inline operand = 1
  $A489  61                         PUSH_qimm   ; inline operand = 1
  $A48A  68                         PUSH_qimm   ; inline operand = 8
  $A48B  6B                         PUSH_qimm   ; inline operand = 11
  $A48C  62                         PUSH_qimm   ; inline operand = 2
  $A48D  8E A5 A7                   PUSH_imm2              $A7A5
  $A490  8E F0 00                   PUSH_imm2              $00F0
  $A493  62                         PUSH_qimm   ; inline operand = 2
  $A494  E9 18 C1 10                CALL_abs_imm1          $C118 (call_in_bank) {native}, $10
  $A498  8E 3A B0                   PUSH_imm2              $B03A
  $A49B  E9 02 D6 02                CALL_abs_imm1          $D602 (load_palette) {bytecode}, $02
  $A49F  60                         PUSH_qimm   ; inline operand = 0
  $A4A0  60                         PUSH_qimm   ; inline operand = 0
  $A4A1  69                         PUSH_qimm   ; inline operand = 9
  $A4A2  6A                         PUSH_qimm   ; inline operand = 10
  $A4A3  68                         PUSH_qimm   ; inline operand = 8
  $A4A4  6B                         PUSH_qimm   ; inline operand = 11
  $A4A5  67                         PUSH_qimm   ; inline operand = 7
  $A4A6  E9 3F EE 0E                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0E
  $A4AA  8E F3 00                   PUSH_imm2              $00F3
  $A4AD  8E 38 A7                   PUSH_imm2              $A738
  $A4B0  8E 00 A7                   PUSH_imm2              $A700
  $A4B3  67                         PUSH_qimm   ; inline operand = 7
  $A4B4  68                         PUSH_qimm   ; inline operand = 8
  $A4B5  69                         PUSH_qimm   ; inline operand = 9
  $A4B6  6C                         PUSH_qimm   ; inline operand = 12
  $A4B7  68                         PUSH_qimm   ; inline operand = 8
  $A4B8  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $A4BC  8E 11 BB                   PUSH_imm2              $BB11
  $A4BF  E9 B5 C7 02                CALL_abs_imm1          $C7B5 (render_text_2x) {bytecode}, $02
  $A4C3  8E 42 A8                   PUSH_imm2              $A842
  $A4C6  8E F0 00                   PUSH_imm2              $00F0
  $A4C9  62                         PUSH_qimm   ; inline operand = 2
  $A4CA  E9 18 C1 06                CALL_abs_imm1          $C118 (call_in_bank) {native}, $06
  $A4CE  8A 64 7A                   LOADL_imm2             $7A64 (battle_ui_arg)
  $A4D1  28                         STORE_quick   ; inline operand = 8
  $A4D2  41                         LOADL_qimm   ; inline operand = 1
  $A4D3  A8 8A 7C                   STORE_abs              $7C8A (event_shown)
  $A4D6  AC BD A1                   CALL_abs               $A1BD (draw_event_banner) {bytecode}
  $A4D9  40                         LOADL_qimm   ; inline operand = 0
  $A4DA  2B                         STORE_quick   ; inline operand = 11
 >$A4DB  0B                         LOADL_quick   ; inline operand = 11
  $A4DC  8B 18                      BYTE_LOADR_imm1        +24
  $A4DE  B5                         MULT
  $A4DF  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $A4E2  BB                         ADD
  $A4E3  2A                         STORE_quick   ; inline operand = 10
  $A4E4  08                         LOADL_quick   ; inline operand = 8
  $A4E5  72                         ADD_qimm   ; inline operand = 2
  $A4E6  28                         STORE_quick   ; inline operand = 8
  $A4E7  8F FE                      BYTE_ADD_imm1          -2
  $A4E9  B0                         DEREF
  $A4EA  D8 81 A5                   JUMPF_abs              $A581
  $A4ED  61                         PUSH_qimm   ; inline operand = 1
  $A4EE  3B                         PUSH_quick   ; inline operand = 11
  $A4EF  E9 E3 A1 04                CALL_abs_imm1          $A1E3 (mark_prefecture_event) {bytecode}, $04
  $A4F3  0A                         LOADL_quick   ; inline operand = 10
  $A4F4  8F 16                      BYTE_ADD_imm1          +22
  $A4F6  B0                         DEREF
  $A4F7  D8 04 A5                   JUMPF_abs              $A504
  $A4FA  0A                         LOADL_quick   ; inline operand = 10
  $A4FB  8F 12                      BYTE_ADD_imm1          +18
  $A4FD  D3                         BYTE_DEREF
  $A4FE  8B 28                      BYTE_LOADR_imm1        +40
  $A500  C9                         UCMPGE
  $A501  D7 08 A5                   JUMPT_abs              $A508
 >$A504  40                         LOADL_qimm   ; inline operand = 0
  $A505  D6 09 A5                   JUMP_abs               $A509
 >$A508  41                         LOADL_qimm   ; inline operand = 1
 >$A509  29                         STORE_quick   ; inline operand = 9
  $A50A  AC ED A2                   CALL_abs               $A2ED (random_damage_small) {bytecode}
  $A50D  B3                         PUSHL
  $A50E  0A                         LOADL_quick   ; inline operand = 10
  $A50F  8F 12                      BYTE_ADD_imm1          +18
  $A511  B3                         PUSHL
  $A512  E9 5A E2 04                CALL_abs_imm1          $E25A (subtract_pct_byte) {bytecode}, $04
  $A516  65                         PUSH_qimm   ; inline operand = 5
  $A517  0A                         LOADL_quick   ; inline operand = 10
  $A518  8F 10                      BYTE_ADD_imm1          +16
  $A51A  B3                         PUSHL
  $A51B  E9 5A E2 04                CALL_abs_imm1          $E25A (subtract_pct_byte) {bytecode}, $04
  $A51F  62                         PUSH_qimm   ; inline operand = 2
  $A520  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $A524  B3                         PUSHL
  $A525  3A                         PUSH_quick   ; inline operand = 10
  $A526  E9 81 D0 02                CALL_abs_imm1          $D081 (sub_matches_player) {bytecode}, $02
  $A52A  D8 33 A5                   JUMPF_abs              $A533
  $A52D  A5 F9 71                   BYTE_LOADL_abs         $71F9 (difficulty)
  $A530  D6 34 A5                   JUMP_abs               $A534
 >$A533  40                         LOADL_qimm   ; inline operand = 0
 >$A534  B4                         POPR
  $A535  BB                         ADD
  $A536  B3                         PUSHL
  $A537  0A                         LOADL_quick   ; inline operand = 10
  $A538  8F 10                      BYTE_ADD_imm1          +16
  $A53A  B3                         PUSHL
  $A53B  E9 42 E2 04                CALL_abs_imm1          $E242 (sub_byte_saturating) {bytecode}, $04
  $A53F  8D 64                      BYTE_PUSH_imm1         +100
  $A541  66                         PUSH_qimm   ; inline operand = 6
  $A542  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $A546  75                         ADD_qimm   ; inline operand = 5
  $A547  B3                         PUSHL
  $A548  0A                         LOADL_quick   ; inline operand = 10
  $A549  7E                         ADD_qimm   ; inline operand = 14
  $A54A  B3                         PUSHL
  $A54B  E9 29 E2 06                CALL_abs_imm1          $E229 (add_byte_clamped) {bytecode}, $06
  $A54F  09                         LOADL_quick   ; inline operand = 9
  $A550  D8 77 A5                   JUMPF_abs              $A577
  $A553  0A                         LOADL_quick   ; inline operand = 10
  $A554  8F 16                      BYTE_ADD_imm1          +22
  $A556  B0                         DEREF
  $A557  D8 64 A5                   JUMPF_abs              $A564
  $A55A  0A                         LOADL_quick   ; inline operand = 10
  $A55B  8F 12                      BYTE_ADD_imm1          +18
  $A55D  D3                         BYTE_DEREF
  $A55E  8B 28                      BYTE_LOADR_imm1        +40
  $A560  C9                         UCMPGE
  $A561  D7 77 A5                   JUMPT_abs              $A577
 >$A564  6C                         PUSH_qimm   ; inline operand = 12
  $A565  0A                         LOADL_quick   ; inline operand = 10
  $A566  8F 16                      BYTE_ADD_imm1          +22
  $A568  B0                         DEREF
  $A569  73                         ADD_qimm   ; inline operand = 3
  $A56A  D3                         BYTE_DEREF
  $A56B  8B 12                      BYTE_LOADR_imm1        +18
  $A56D  B5                         MULT
  $A56E  8C 13 60                   LOADR_imm2             $6013 (char0_popularity)
  $A571  BB                         ADD
  $A572  B3                         PUSHL
  $A573  E9 75 E1 04                CALL_abs_imm1          $E175 (sub_word_saturating) {bytecode}, $04
 >$A577  8D 40                      BYTE_PUSH_imm1         +64
  $A579  0A                         LOADL_quick   ; inline operand = 10
  $A57A  8F 15                      BYTE_ADD_imm1          +21
  $A57C  B4                         POPR
  $A57D  B3                         PUSHL
  $A57E  D3                         BYTE_DEREF
  $A57F  DB                         OR
  $A580  D4                         BYTE_POPSTORE
 >$A581  0B                         LOADL_quick   ; inline operand = 11
  $A582  D0                         INC
  $A583  2B                         STORE_quick   ; inline operand = 11
  $A584  0B                         LOADL_quick   ; inline operand = 11
  $A585  8B 31                      BYTE_LOADR_imm1        +49
  $A587  C6                         UCMPLT
  $A588  D7 DB A4                   JUMPT_abs              $A4DB
  $A58B  CF                         RETURN

; ============================================================
; sub $A58C   (frame_off=-10, body @ $A591)
; ============================================================
  $A591  A5 F9 71                   BYTE_LOADL_abs         $71F9 (difficulty)
  $A594  B3                         PUSHL
  $A595  89 3C                      BYTE_LOADL_imm1        +60
  $A597  B4                         POPR
  $A598  BC                         SUB
  $A599  B3                         PUSHL
  $A59A  E9 97 DC 02                CALL_abs_imm1          $DC97 (roll_percent) {bytecode}, $02
  $A59E  D8 A2 A5                   JUMPF_abs              $A5A2
  $A5A1  CF                         RETURN
 >$A5A2  8E 2A A2                   PUSH_imm2              $A22A (roll_disaster_terrain)
  $A5A5  E9 81 A2 02                CALL_abs_imm1          $A281 (select_affected_prefectures) {bytecode}, $02
  $A5A9  D7 AD A5                   JUMPT_abs              $A5AD
  $A5AC  CF                         RETURN
 >$A5AD  AC 15 CF                   CALL_abs               $CF15 (msgbox_de5c) {bytecode}
  $A5B0  8E 14 BB                   PUSH_imm2              $BB14 (msg_summer_has_brought_typhoons_the)
  $A5B3  E9 8B CF 02                CALL_abs_imm1          $CF8B (draw_label_de6c) {bytecode}, $02
  $A5B7  61                         PUSH_qimm   ; inline operand = 1
  $A5B8  61                         PUSH_qimm   ; inline operand = 1
  $A5B9  68                         PUSH_qimm   ; inline operand = 8
  $A5BA  6B                         PUSH_qimm   ; inline operand = 11
  $A5BB  62                         PUSH_qimm   ; inline operand = 2
  $A5BC  8E A5 A7                   PUSH_imm2              $A7A5
  $A5BF  8E F0 00                   PUSH_imm2              $00F0
  $A5C2  62                         PUSH_qimm   ; inline operand = 2
  $A5C3  E9 18 C1 10                CALL_abs_imm1          $C118 (call_in_bank) {native}, $10
  $A5C7  8E 3A B0                   PUSH_imm2              $B03A
  $A5CA  E9 02 D6 02                CALL_abs_imm1          $D602 (load_palette) {bytecode}, $02
  $A5CE  60                         PUSH_qimm   ; inline operand = 0
  $A5CF  60                         PUSH_qimm   ; inline operand = 0
  $A5D0  69                         PUSH_qimm   ; inline operand = 9
  $A5D1  6A                         PUSH_qimm   ; inline operand = 10
  $A5D2  68                         PUSH_qimm   ; inline operand = 8
  $A5D3  6B                         PUSH_qimm   ; inline operand = 11
  $A5D4  67                         PUSH_qimm   ; inline operand = 7
  $A5D5  E9 3F EE 0E                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0E
  $A5D9  8E F3 00                   PUSH_imm2              $00F3
  $A5DC  8E A8 A7                   PUSH_imm2              $A7A8
  $A5DF  8E 70 A7                   PUSH_imm2              $A770
  $A5E2  67                         PUSH_qimm   ; inline operand = 7
  $A5E3  68                         PUSH_qimm   ; inline operand = 8
  $A5E4  69                         PUSH_qimm   ; inline operand = 9
  $A5E5  6C                         PUSH_qimm   ; inline operand = 12
  $A5E6  68                         PUSH_qimm   ; inline operand = 8
  $A5E7  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $A5EB  8E 4E BB                   PUSH_imm2              $BB4E
  $A5EE  E9 B5 C7 02                CALL_abs_imm1          $C7B5 (render_text_2x) {bytecode}, $02
  $A5F2  8E 42 A8                   PUSH_imm2              $A842
  $A5F5  8E F0 00                   PUSH_imm2              $00F0
  $A5F8  62                         PUSH_qimm   ; inline operand = 2
  $A5F9  E9 18 C1 06                CALL_abs_imm1          $C118 (call_in_bank) {native}, $06
  $A5FD  8A 64 7A                   LOADL_imm2             $7A64 (battle_ui_arg)
  $A600  27                         STORE_quick   ; inline operand = 7
  $A601  41                         LOADL_qimm   ; inline operand = 1
  $A602  A8 8A 7C                   STORE_abs              $7C8A (event_shown)
  $A605  AC BD A1                   CALL_abs               $A1BD (draw_event_banner) {bytecode}
  $A608  40                         LOADL_qimm   ; inline operand = 0
  $A609  2B                         STORE_quick   ; inline operand = 11
 >$A60A  0B                         LOADL_quick   ; inline operand = 11
  $A60B  8B 18                      BYTE_LOADR_imm1        +24
  $A60D  B5                         MULT
  $A60E  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $A611  BB                         ADD
  $A612  29                         STORE_quick   ; inline operand = 9
  $A613  09                         LOADL_quick   ; inline operand = 9
  $A614  7F                         ADD_qimm   ; inline operand = 15
  $A615  2A                         STORE_quick   ; inline operand = 10
  $A616  07                         LOADL_quick   ; inline operand = 7
  $A617  72                         ADD_qimm   ; inline operand = 2
  $A618  27                         STORE_quick   ; inline operand = 7
  $A619  8F FE                      BYTE_ADD_imm1          -2
  $A61B  B0                         DEREF
  $A61C  D8 A1 A6                   JUMPF_abs              $A6A1
  $A61F  62                         PUSH_qimm   ; inline operand = 2
  $A620  3B                         PUSH_quick   ; inline operand = 11
  $A621  E9 E3 A1 04                CALL_abs_imm1          $A1E3 (mark_prefecture_event) {bytecode}, $04
  $A625  09                         LOADL_quick   ; inline operand = 9
  $A626  8F 16                      BYTE_ADD_imm1          +22
  $A628  B0                         DEREF
  $A629  D8 36 A6                   JUMPF_abs              $A636
  $A62C  09                         LOADL_quick   ; inline operand = 9
  $A62D  8F 12                      BYTE_ADD_imm1          +18
  $A62F  D3                         BYTE_DEREF
  $A630  8B 28                      BYTE_LOADR_imm1        +40
  $A632  C9                         UCMPGE
  $A633  D7 3A A6                   JUMPT_abs              $A63A
 >$A636  40                         LOADL_qimm   ; inline operand = 0
  $A637  D6 3B A6                   JUMP_abs               $A63B
 >$A63A  41                         LOADL_qimm   ; inline operand = 1
 >$A63B  28                         STORE_quick   ; inline operand = 8
  $A63C  AC 13 A3                   CALL_abs               $A313 (random_damage_large) {bytecode}
  $A63F  B3                         PUSHL
  $A640  3A                         PUSH_quick   ; inline operand = 10
  $A641  E9 5A E2 04                CALL_abs_imm1          $E25A (subtract_pct_byte) {bytecode}, $04
  $A645  0A                         LOADL_quick   ; inline operand = 10
  $A646  D0                         INC
  $A647  2A                         STORE_quick   ; inline operand = 10
  $A648  AC ED A2                   CALL_abs               $A2ED (random_damage_small) {bytecode}
  $A64B  B3                         PUSHL
  $A64C  3A                         PUSH_quick   ; inline operand = 10
  $A64D  E9 5A E2 04                CALL_abs_imm1          $E25A (subtract_pct_byte) {bytecode}, $04
  $A651  0A                         LOADL_quick   ; inline operand = 10
  $A652  D0                         INC
  $A653  2A                         STORE_quick   ; inline operand = 10
  $A654  AC ED A2                   CALL_abs               $A2ED (random_damage_small) {bytecode}
  $A657  B3                         PUSHL
  $A658  3A                         PUSH_quick   ; inline operand = 10
  $A659  E9 5A E2 04                CALL_abs_imm1          $E25A (subtract_pct_byte) {bytecode}, $04
  $A65D  0A                         LOADL_quick   ; inline operand = 10
  $A65E  D0                         INC
  $A65F  2A                         STORE_quick   ; inline operand = 10
  $A660  AC 13 A3                   CALL_abs               $A313 (random_damage_large) {bytecode}
  $A663  B3                         PUSHL
  $A664  3A                         PUSH_quick   ; inline operand = 10
  $A665  E9 5A E2 04                CALL_abs_imm1          $E25A (subtract_pct_byte) {bytecode}, $04
  $A669  08                         LOADL_quick   ; inline operand = 8
  $A66A  D8 91 A6                   JUMPF_abs              $A691
  $A66D  09                         LOADL_quick   ; inline operand = 9
  $A66E  8F 16                      BYTE_ADD_imm1          +22
  $A670  B0                         DEREF
  $A671  D8 7E A6                   JUMPF_abs              $A67E
  $A674  09                         LOADL_quick   ; inline operand = 9
  $A675  8F 12                      BYTE_ADD_imm1          +18
  $A677  D3                         BYTE_DEREF
  $A678  8B 28                      BYTE_LOADR_imm1        +40
  $A67A  C9                         UCMPGE
  $A67B  D7 91 A6                   JUMPT_abs              $A691
 >$A67E  6C                         PUSH_qimm   ; inline operand = 12
  $A67F  09                         LOADL_quick   ; inline operand = 9
  $A680  8F 16                      BYTE_ADD_imm1          +22
  $A682  B0                         DEREF
  $A683  73                         ADD_qimm   ; inline operand = 3
  $A684  D3                         BYTE_DEREF
  $A685  8B 12                      BYTE_LOADR_imm1        +18
  $A687  B5                         MULT
  $A688  8C 13 60                   LOADR_imm2             $6013 (char0_popularity)
  $A68B  BB                         ADD
  $A68C  B3                         PUSHL
  $A68D  E9 75 E1 04                CALL_abs_imm1          $E175 (sub_word_saturating) {bytecode}, $04
 >$A691  8D 64                      BYTE_PUSH_imm1         +100
  $A693  66                         PUSH_qimm   ; inline operand = 6
  $A694  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $A698  7F                         ADD_qimm   ; inline operand = 15
  $A699  B3                         PUSHL
  $A69A  09                         LOADL_quick   ; inline operand = 9
  $A69B  7E                         ADD_qimm   ; inline operand = 14
  $A69C  B3                         PUSHL
  $A69D  E9 29 E2 06                CALL_abs_imm1          $E229 (add_byte_clamped) {bytecode}, $06
 >$A6A1  0B                         LOADL_quick   ; inline operand = 11
  $A6A2  D0                         INC
  $A6A3  2B                         STORE_quick   ; inline operand = 11
  $A6A4  0B                         LOADL_quick   ; inline operand = 11
  $A6A5  8B 31                      BYTE_LOADR_imm1        +49
  $A6A7  C6                         UCMPLT
  $A6A8  D7 0A A6                   JUMPT_abs              $A60A
  $A6AB  CF                         RETURN

; ============================================================
; sub $A6AC   (frame_off=-16, body @ $A6B1)
; ============================================================
  $A6B1  A5 F9 71                   BYTE_LOADL_abs         $71F9 (difficulty)
  $A6B4  B3                         PUSHL
  $A6B5  89 55                      BYTE_LOADL_imm1        +85
  $A6B7  B4                         POPR
  $A6B8  BC                         SUB
  $A6B9  B3                         PUSHL
  $A6BA  E9 97 DC 02                CALL_abs_imm1          $DC97 (roll_percent) {bytecode}, $02
  $A6BE  D8 C2 A6                   JUMPF_abs              $A6C2
  $A6C1  CF                         RETURN
 >$A6C2  8E 5C A2                   PUSH_imm2              $A25C (roll_scaled_event)
  $A6C5  E9 81 A2 02                CALL_abs_imm1          $A281 (select_affected_prefectures) {bytecode}, $02
  $A6C9  D7 CD A6                   JUMPT_abs              $A6CD
  $A6CC  CF                         RETURN
 >$A6CD  AC 15 CF                   CALL_abs               $CF15 (msgbox_de5c) {bytecode}
  $A6D0  8E 51 BB                   PUSH_imm2              $BB51 (msg_a_mysterious_epidemicis_spreading_the)
  $A6D3  E9 8B CF 02                CALL_abs_imm1          $CF8B (draw_label_de6c) {bytecode}, $02
  $A6D7  61                         PUSH_qimm   ; inline operand = 1
  $A6D8  61                         PUSH_qimm   ; inline operand = 1
  $A6D9  68                         PUSH_qimm   ; inline operand = 8
  $A6DA  6B                         PUSH_qimm   ; inline operand = 11
  $A6DB  62                         PUSH_qimm   ; inline operand = 2
  $A6DC  8E A5 A7                   PUSH_imm2              $A7A5
  $A6DF  8E F0 00                   PUSH_imm2              $00F0
  $A6E2  62                         PUSH_qimm   ; inline operand = 2
  $A6E3  E9 18 C1 10                CALL_abs_imm1          $C118 (call_in_bank) {native}, $10
  $A6E7  8E 3A B0                   PUSH_imm2              $B03A
  $A6EA  E9 02 D6 02                CALL_abs_imm1          $D602 (load_palette) {bytecode}, $02
  $A6EE  60                         PUSH_qimm   ; inline operand = 0
  $A6EF  60                         PUSH_qimm   ; inline operand = 0
  $A6F0  69                         PUSH_qimm   ; inline operand = 9
  $A6F1  6A                         PUSH_qimm   ; inline operand = 10
  $A6F2  68                         PUSH_qimm   ; inline operand = 8
  $A6F3  6B                         PUSH_qimm   ; inline operand = 11
  $A6F4  67                         PUSH_qimm   ; inline operand = 7
  $A6F5  E9 3F EE 0E                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0E
  $A6F9  8E F3 00                   PUSH_imm2              $00F3
  $A6FC  8E C8 A6                   PUSH_imm2              $A6C8
  $A6FF  8E 90 A6                   PUSH_imm2              $A690
  $A702  67                         PUSH_qimm   ; inline operand = 7
  $A703  68                         PUSH_qimm   ; inline operand = 8
  $A704  69                         PUSH_qimm   ; inline operand = 9
  $A705  6C                         PUSH_qimm   ; inline operand = 12
  $A706  68                         PUSH_qimm   ; inline operand = 8
  $A707  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $A70B  8E 8B BB                   PUSH_imm2              $BB8B
  $A70E  E9 B5 C7 02                CALL_abs_imm1          $C7B5 (render_text_2x) {bytecode}, $02
  $A712  8E 42 A8                   PUSH_imm2              $A842
  $A715  8E F0 00                   PUSH_imm2              $00F0
  $A718  62                         PUSH_qimm   ; inline operand = 2
  $A719  E9 18 C1 06                CALL_abs_imm1          $C118 (call_in_bank) {native}, $06
  $A71D  A4 8A 7C                   LOADL_abs              $7C8A (event_shown)
  $A720  D7 2A A7                   JUMPT_abs              $A72A
  $A723  AC BD A1                   CALL_abs               $A1BD (draw_event_banner) {bytecode}
  $A726  41                         LOADL_qimm   ; inline operand = 1
  $A727  A8 8A 7C                   STORE_abs              $7C8A (event_shown)
 >$A72A  8A 64 7A                   LOADL_imm2             $7A64 (battle_ui_arg)
  $A72D  24                         STORE_quick   ; inline operand = 4
  $A72E  40                         LOADL_qimm   ; inline operand = 0
  $A72F  2B                         STORE_quick   ; inline operand = 11
 >$A730  0B                         LOADL_quick   ; inline operand = 11
  $A731  8B 18                      BYTE_LOADR_imm1        +24
  $A733  B5                         MULT
  $A734  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $A737  BB                         ADD
  $A738  27                         STORE_quick   ; inline operand = 7
  $A739  07                         LOADL_quick   ; inline operand = 7
  $A73A  7F                         ADD_qimm   ; inline operand = 15
  $A73B  28                         STORE_quick   ; inline operand = 8
  $A73C  04                         LOADL_quick   ; inline operand = 4
  $A73D  72                         ADD_qimm   ; inline operand = 2
  $A73E  24                         STORE_quick   ; inline operand = 4
  $A73F  8F FE                      BYTE_ADD_imm1          -2
  $A741  B0                         DEREF
  $A742  D8 FA A7                   JUMPF_abs              $A7FA
  $A745  63                         PUSH_qimm   ; inline operand = 3
  $A746  3B                         PUSH_quick   ; inline operand = 11
  $A747  E9 E3 A1 04                CALL_abs_imm1          $A1E3 (mark_prefecture_event) {bytecode}, $04
  $A74B  07                         LOADL_quick   ; inline operand = 7
  $A74C  8F 16                      BYTE_ADD_imm1          +22
  $A74E  B0                         DEREF
  $A74F  D8 5C A7                   JUMPF_abs              $A75C
  $A752  07                         LOADL_quick   ; inline operand = 7
  $A753  8F 12                      BYTE_ADD_imm1          +18
  $A755  D3                         BYTE_DEREF
  $A756  8B 28                      BYTE_LOADR_imm1        +40
  $A758  C9                         UCMPGE
  $A759  D7 60 A7                   JUMPT_abs              $A760
 >$A75C  40                         LOADL_qimm   ; inline operand = 0
  $A75D  D6 61 A7                   JUMP_abs               $A761
 >$A760  41                         LOADL_qimm   ; inline operand = 1
 >$A761  25                         STORE_quick   ; inline operand = 5
  $A762  07                         LOADL_quick   ; inline operand = 7
  $A763  8F 11                      BYTE_ADD_imm1          +17
  $A765  28                         STORE_quick   ; inline operand = 8
  $A766  65                         PUSH_qimm   ; inline operand = 5
  $A767  38                         PUSH_quick   ; inline operand = 8
  $A768  E9 5A E2 04                CALL_abs_imm1          $E25A (subtract_pct_byte) {bytecode}, $04
  $A76C  A5 F9 71                   BYTE_LOADL_abs         $71F9 (difficulty)
  $A76F  B3                         PUSHL
  $A770  62                         PUSH_qimm   ; inline operand = 2
  $A771  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $A775  B4                         POPR
  $A776  BB                         ADD
  $A777  B3                         PUSHL
  $A778  38                         PUSH_quick   ; inline operand = 8
  $A779  E9 42 E2 04                CALL_abs_imm1          $E242 (sub_byte_saturating) {bytecode}, $04
  $A77D  08                         LOADL_quick   ; inline operand = 8
  $A77E  D0                         INC
  $A77F  28                         STORE_quick   ; inline operand = 8
  $A780  AC ED A2                   CALL_abs               $A2ED (random_damage_small) {bytecode}
  $A783  B3                         PUSHL
  $A784  38                         PUSH_quick   ; inline operand = 8
  $A785  E9 5A E2 04                CALL_abs_imm1          $E25A (subtract_pct_byte) {bytecode}, $04
  $A789  8D 64                      BYTE_PUSH_imm1         +100
  $A78B  66                         PUSH_qimm   ; inline operand = 6
  $A78C  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $A790  75                         ADD_qimm   ; inline operand = 5
  $A791  B3                         PUSHL
  $A792  07                         LOADL_quick   ; inline operand = 7
  $A793  7E                         ADD_qimm   ; inline operand = 14
  $A794  B3                         PUSHL
  $A795  E9 29 E2 06                CALL_abs_imm1          $E229 (add_byte_clamped) {bytecode}, $06
  $A799  05                         LOADL_quick   ; inline operand = 5
  $A79A  D8 C1 A7                   JUMPF_abs              $A7C1
  $A79D  07                         LOADL_quick   ; inline operand = 7
  $A79E  8F 16                      BYTE_ADD_imm1          +22
  $A7A0  B0                         DEREF
  $A7A1  D8 AE A7                   JUMPF_abs              $A7AE
  $A7A4  07                         LOADL_quick   ; inline operand = 7
  $A7A5  8F 12                      BYTE_ADD_imm1          +18
  $A7A7  D3                         BYTE_DEREF
  $A7A8  8B 28                      BYTE_LOADR_imm1        +40
  $A7AA  C9                         UCMPGE
  $A7AB  D7 C1 A7                   JUMPT_abs              $A7C1
 >$A7AE  6C                         PUSH_qimm   ; inline operand = 12
  $A7AF  07                         LOADL_quick   ; inline operand = 7
  $A7B0  8F 16                      BYTE_ADD_imm1          +22
  $A7B2  B0                         DEREF
  $A7B3  73                         ADD_qimm   ; inline operand = 3
  $A7B4  D3                         BYTE_DEREF
  $A7B5  8B 12                      BYTE_LOADR_imm1        +18
  $A7B7  B5                         MULT
  $A7B8  8C 13 60                   LOADR_imm2             $6013 (char0_popularity)
  $A7BB  BB                         ADD
  $A7BC  B3                         PUSHL
  $A7BD  E9 75 E1 04                CALL_abs_imm1          $E175 (sub_word_saturating) {bytecode}, $04
 >$A7C1  8E FC D2                   PUSH_imm2              $D2FC (deref_word)
  $A7C4  8E 47 79                   PUSH_imm2              $7947 (officer_list_buf)
  $A7C7  37                         PUSH_quick   ; inline operand = 7
  $A7C8  E9 5B D4 06                CALL_abs_imm1          $D45B (build_officer_list) {bytecode}, $06
  $A7CC  29                         STORE_quick   ; inline operand = 9
  $A7CD  8A 47 79                   LOADL_imm2             $7947 (officer_list_buf)
  $A7D0  26                         STORE_quick   ; inline operand = 6
  $A7D1  40                         LOADL_qimm   ; inline operand = 0
  $A7D2  D6 F3 A7                   JUMP_abs               $A7F3
 >$A7D5  AC 00 A3                   CALL_abs               $A300 (random_damage_med) {bytecode}
  $A7D8  B3                         PUSHL
  $A7D9  06                         LOADL_quick   ; inline operand = 6
  $A7DA  B0                         DEREF
  $A7DB  75                         ADD_qimm   ; inline operand = 5
  $A7DC  B3                         PUSHL
  $A7DD  E9 5A E2 04                CALL_abs_imm1          $E25A (subtract_pct_byte) {bytecode}, $04
  $A7E1  AC 00 A3                   CALL_abs               $A300 (random_damage_med) {bytecode}
  $A7E4  B3                         PUSHL
  $A7E5  06                         LOADL_quick   ; inline operand = 6
  $A7E6  B0                         DEREF
  $A7E7  8F 10                      BYTE_ADD_imm1          +16
  $A7E9  B3                         PUSHL
  $A7EA  E9 5A E2 04                CALL_abs_imm1          $E25A (subtract_pct_byte) {bytecode}, $04
  $A7EE  06                         LOADL_quick   ; inline operand = 6
  $A7EF  72                         ADD_qimm   ; inline operand = 2
  $A7F0  26                         STORE_quick   ; inline operand = 6
  $A7F1  0A                         LOADL_quick   ; inline operand = 10
  $A7F2  D0                         INC
 >$A7F3  2A                         STORE_quick   ; inline operand = 10
  $A7F4  0A                         LOADL_quick   ; inline operand = 10
  $A7F5  19                         LOADR_quick   ; inline operand = 9
  $A7F6  C6                         UCMPLT
  $A7F7  D7 D5 A7                   JUMPT_abs              $A7D5
 >$A7FA  0B                         LOADL_quick   ; inline operand = 11
  $A7FB  D0                         INC
  $A7FC  2B                         STORE_quick   ; inline operand = 11
  $A7FD  0B                         LOADL_quick   ; inline operand = 11
  $A7FE  8B 31                      BYTE_LOADR_imm1        +49
  $A800  C6                         UCMPLT
  $A801  D7 30 A7                   JUMPT_abs              $A730
  $A804  CF                         RETURN

; ============================================================
; sub $A805   (frame_off=-10, body @ $A80A)
; ============================================================
  $A80A  0C                         LOADL_quick   ; inline operand = 12
  $A80B  73                         ADD_qimm   ; inline operand = 3
  $A80C  D3                         BYTE_DEREF
  $A80D  8B 12                      BYTE_LOADR_imm1        +18
  $A80F  B5                         MULT
  $A810  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $A813  BB                         ADD
  $A814  27                         STORE_quick   ; inline operand = 7
  $A815  07                         LOADL_quick   ; inline operand = 7
  $A816  74                         ADD_qimm   ; inline operand = 4
  $A817  D3                         BYTE_DEREF
  $A818  8B 18                      BYTE_LOADR_imm1        +24
  $A81A  B5                         MULT
  $A81B  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $A81E  BB                         ADD
  $A81F  28                         STORE_quick   ; inline operand = 8
  $A820  8A 3A 73                   LOADL_imm2             $733A (prefecture_array)
  $A823  29                         STORE_quick   ; inline operand = 9
  $A824  40                         LOADL_qimm   ; inline operand = 0
  $A825  2B                         STORE_quick   ; inline operand = 11
  $A826  2A                         STORE_quick   ; inline operand = 10
  $A827  D6 55 A8                   JUMP_abs               $A855
 >$A82A  09                         LOADL_quick   ; inline operand = 9
  $A82B  8F 16                      BYTE_ADD_imm1          +22
  $A82D  B0                         DEREF
  $A82E  D8 4E A8                   JUMPF_abs              $A84E
  $A831  39                         PUSH_quick   ; inline operand = 9
  $A832  38                         PUSH_quick   ; inline operand = 8
  $A833  E9 53 D0 04                CALL_abs_imm1          $D053 (officers_same_sub3) {bytecode}, $04
  $A837  D8 4E A8                   JUMPF_abs              $A84E
  $A83A  09                         LOADL_quick   ; inline operand = 9
  $A83B  8F 16                      BYTE_ADD_imm1          +22
  $A83D  B0                         DEREF
  $A83E  D8 4E A8                   JUMPF_abs              $A84E
  $A841  09                         LOADL_quick   ; inline operand = 9
  $A842  8F 12                      BYTE_ADD_imm1          +18
  $A844  D3                         BYTE_DEREF
  $A845  8B 28                      BYTE_LOADR_imm1        +40
  $A847  C9                         UCMPGE
  $A848  D8 4E A8                   JUMPF_abs              $A84E
  $A84B  0A                         LOADL_quick   ; inline operand = 10
  $A84C  D0                         INC
  $A84D  2A                         STORE_quick   ; inline operand = 10
 >$A84E  09                         LOADL_quick   ; inline operand = 9
  $A84F  8F 18                      BYTE_ADD_imm1          +24
  $A851  29                         STORE_quick   ; inline operand = 9
  $A852  0B                         LOADL_quick   ; inline operand = 11
  $A853  D0                         INC
  $A854  2B                         STORE_quick   ; inline operand = 11
 >$A855  0B                         LOADL_quick   ; inline operand = 11
  $A856  8B 31                      BYTE_LOADR_imm1        +49
  $A858  C6                         UCMPLT
  $A859  D7 2A A8                   JUMPT_abs              $A82A
  $A85C  0A                         LOADL_quick   ; inline operand = 10
  $A85D  CF                         RETURN

; ============================================================
; sub $A85E   (frame_off=-4, body @ $A863)
; ============================================================
  $A863  0C                         LOADL_quick   ; inline operand = 12
  $A864  8F 15                      BYTE_ADD_imm1          +21
  $A866  D3                         BYTE_DEREF
  $A867  57                         LOADR_qimm   ; inline operand = 7
  $A868  DA                         AND
  $A869  D8 B4 A8                   JUMPF_abs              $A8B4
  $A86C  0C                         LOADL_quick   ; inline operand = 12
  $A86D  8F 16                      BYTE_ADD_imm1          +22
  $A86F  B0                         DEREF
  $A870  D8 B4 A8                   JUMPF_abs              $A8B4
  $A873  0C                         LOADL_quick   ; inline operand = 12
  $A874  8F 16                      BYTE_ADD_imm1          +22
  $A876  B0                         DEREF
  $A877  73                         ADD_qimm   ; inline operand = 3
  $A878  D3                         BYTE_DEREF
  $A879  8B 12                      BYTE_LOADR_imm1        +18
  $A87B  B5                         MULT
  $A87C  8C 13 60                   LOADR_imm2             $6013 (char0_popularity)
  $A87F  BB                         ADD
  $A880  2B                         STORE_quick   ; inline operand = 11
  $A881  3C                         PUSH_quick   ; inline operand = 12
  $A882  E9 81 D0 02                CALL_abs_imm1          $D081 (sub_matches_player) {bytecode}, $02
  $A886  D8 C0 A8                   JUMPF_abs              $A8C0
 >$A889  0C                         LOADL_quick   ; inline operand = 12
  $A88A  8F 16                      BYTE_ADD_imm1          +22
  $A88C  B0                         DEREF
  $A88D  73                         ADD_qimm   ; inline operand = 3
  $A88E  D3                         BYTE_DEREF
  $A88F  8B 12                      BYTE_LOADR_imm1        +18
  $A891  B5                         MULT
  $A892  8C 13 60                   LOADR_imm2             $6013 (char0_popularity)
  $A895  BB                         ADD
  $A896  B0                         DEREF
  $A897  B3                         PUSHL
  $A898  0C                         LOADL_quick   ; inline operand = 12
  $A899  8F 16                      BYTE_ADD_imm1          +22
  $A89B  B0                         DEREF
  $A89C  B3                         PUSHL
  $A89D  E9 05 A8 02                CALL_abs_imm1          $A805 (count_supporting_prefectures) {bytecode}, $02
  $A8A1  5C                         LOADR_qimm   ; inline operand = 12
  $A8A2  B5                         MULT
  $A8A3  B4                         POPR
  $A8A4  C8                         UCMPGT
  $A8A5  D8 B4 A8                   JUMPF_abs              $A8B4
  $A8A8  62                         PUSH_qimm   ; inline operand = 2
  $A8A9  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $A8AD  72                         ADD_qimm   ; inline operand = 2
  $A8AE  B3                         PUSHL
  $A8AF  3B                         PUSH_quick   ; inline operand = 11
  $A8B0  E9 75 E1 04                CALL_abs_imm1          $E175 (sub_word_saturating) {bytecode}, $04
 >$A8B4  8E F8 00                   PUSH_imm2              $00F8
  $A8B7  0C                         LOADL_quick   ; inline operand = 12
  $A8B8  8F 15                      BYTE_ADD_imm1          +21
  $A8BA  B4                         POPR
  $A8BB  B3                         PUSHL
  $A8BC  D3                         BYTE_DEREF
  $A8BD  DA                         AND
  $A8BE  D4                         BYTE_POPSTORE
  $A8BF  CF                         RETURN
 >$A8C0  8D 65                      BYTE_PUSH_imm1         +101
  $A8C2  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $A8C6  2A                         STORE_quick   ; inline operand = 10
  $A8C7  0A                         LOADL_quick   ; inline operand = 10
  $A8C8  8B 3C                      BYTE_LOADR_imm1        +60
  $A8CA  C6                         UCMPLT
  $A8CB  D8 D9 A8                   JUMPF_abs              $A8D9
  $A8CE  8D 64                      BYTE_PUSH_imm1         +100
  $A8D0  65                         PUSH_qimm   ; inline operand = 5
 >$A8D1  3B                         PUSH_quick   ; inline operand = 11
  $A8D2  E9 63 E1 06                CALL_abs_imm1          $E163 (add_word_clamped) {bytecode}, $06
  $A8D6  D6 B4 A8                   JUMP_abs               $A8B4
 >$A8D9  0A                         LOADL_quick   ; inline operand = 10
  $A8DA  8B 55                      BYTE_LOADR_imm1        +85
  $A8DC  C6                         UCMPLT
  $A8DD  D8 89 A8                   JUMPF_abs              $A889
  $A8E0  8D 64                      BYTE_PUSH_imm1         +100
  $A8E2  63                         PUSH_qimm   ; inline operand = 3
  $A8E3  D6 D1 A8                   JUMP_abs               $A8D1

; ============================================================
; sub $A8E6   (frame_off=-6, body @ $A8EB)
; ============================================================
  $A8EB  45                         LOADL_qimm   ; inline operand = 5
  $A8EC  29                         STORE_quick   ; inline operand = 9
  $A8ED  3C                         PUSH_quick   ; inline operand = 12
  $A8EE  E9 81 D0 02                CALL_abs_imm1          $D081 (sub_matches_player) {bytecode}, $02
  $A8F2  D8 FA A8                   JUMPF_abs              $A8FA
  $A8F5  4A                         LOADL_qimm   ; inline operand = 10
  $A8F6  CD                         SWAP
  $A8F7  09                         LOADL_quick   ; inline operand = 9
  $A8F8  BB                         ADD
  $A8F9  29                         STORE_quick   ; inline operand = 9
 >$A8FA  3C                         PUSH_quick   ; inline operand = 12
  $A8FB  E9 66 D0 02                CALL_abs_imm1          $D066 (sub_is_type3) {bytecode}, $02
  $A8FF  D8 37 AA                   JUMPF_abs              $AA37
  $A902  39                         PUSH_quick   ; inline operand = 9
  $A903  E9 97 DC 02                CALL_abs_imm1          $DC97 (roll_percent) {bytecode}, $02
  $A907  D8 37 AA                   JUMPF_abs              $AA37
  $A90A  8D 32                      BYTE_PUSH_imm1         +50
  $A90C  E9 97 DC 02                CALL_abs_imm1          $DC97 (roll_percent) {bytecode}, $02
  $A910  D8 2C A9                   JUMPF_abs              $A92C
  $A913  8D 1E                      BYTE_PUSH_imm1         +30
  $A915  E9 97 DC 02                CALL_abs_imm1          $DC97 (roll_percent) {bytecode}, $02
  $A919  D8 24 A9                   JUMPF_abs              $A924
  $A91C  40                         LOADL_qimm   ; inline operand = 0
  $A91D  A2 FD FF                   BYTE_STORE_far         $FFFD
  $A920  40                         LOADL_qimm   ; inline operand = 0
  $A921  D6 44 A9                   JUMP_abs               $A944
 >$A924  48                         LOADL_qimm   ; inline operand = 8
  $A925  A2 FD FF                   BYTE_STORE_far         $FFFD
  $A928  41                         LOADL_qimm   ; inline operand = 1
  $A929  D6 44 A9                   JUMP_abs               $A944
 >$A92C  8D 32                      BYTE_PUSH_imm1         +50
  $A92E  E9 97 DC 02                CALL_abs_imm1          $DC97 (roll_percent) {bytecode}, $02
  $A932  D8 3E A9                   JUMPF_abs              $A93E
  $A935  89 10                      BYTE_LOADL_imm1        +16
  $A937  A2 FD FF                   BYTE_STORE_far         $FFFD
  $A93A  42                         LOADL_qimm   ; inline operand = 2
  $A93B  D6 44 A9                   JUMP_abs               $A944
 >$A93E  89 18                      BYTE_LOADL_imm1        +24
  $A940  A2 FD FF                   BYTE_STORE_far         $FFFD
  $A943  43                         LOADL_qimm   ; inline operand = 3
 >$A944  A2 FC FF                   BYTE_STORE_far         $FFFC
  $A947  63                         PUSH_qimm   ; inline operand = 3
  $A948  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $A94C  D0                         INC
  $A94D  2B                         STORE_quick   ; inline operand = 11
  $A94E  0C                         LOADL_quick   ; inline operand = 12
  $A94F  8F 16                      BYTE_ADD_imm1          +22
  $A951  B0                         DEREF
  $A952  D8 6B A9                   JUMPF_abs              $A96B
  $A955  0C                         LOADL_quick   ; inline operand = 12
  $A956  8F 16                      BYTE_ADD_imm1          +22
  $A958  B0                         DEREF
  $A959  73                         ADD_qimm   ; inline operand = 3
  $A95A  D3                         BYTE_DEREF
  $A95B  8B 12                      BYTE_LOADR_imm1        +18
  $A95D  B5                         MULT
  $A95E  8C 13 60                   LOADR_imm2             $6013 (char0_popularity)
  $A961  BB                         ADD
  $A962  B0                         DEREF
  $A963  8C 4A 01                   LOADR_imm2             $014A
  $A966  B8                         UDIV
  $A967  CD                         SWAP
  $A968  0B                         LOADL_quick   ; inline operand = 11
  $A969  BB                         ADD
  $A96A  2B                         STORE_quick   ; inline operand = 11
 >$A96B  47                         LOADL_qimm   ; inline operand = 7
  $A96C  CD                         SWAP
  $A96D  0B                         LOADL_quick   ; inline operand = 11
  $A96E  DA                         AND
  $A96F  2B                         STORE_quick   ; inline operand = 11
  $A970  8E E0 00                   PUSH_imm2              $00E0
  $A973  0C                         LOADL_quick   ; inline operand = 12
  $A974  8F 15                      BYTE_ADD_imm1          +21
  $A976  B4                         POPR
  $A977  B3                         PUSHL
  $A978  D3                         BYTE_DEREF
  $A979  DA                         AND
  $A97A  D4                         BYTE_POPSTORE
  $A97B  A3 FD FF                   BYTE_PUSH_far          $FFFD
  $A97E  0C                         LOADL_quick   ; inline operand = 12
  $A97F  8F 15                      BYTE_ADD_imm1          +21
  $A981  B4                         POPR
  $A982  B3                         PUSHL
  $A983  D3                         BYTE_DEREF
  $A984  DB                         OR
  $A985  D4                         BYTE_POPSTORE
  $A986  0B                         LOADL_quick   ; inline operand = 11
  $A987  B3                         PUSHL
  $A988  0C                         LOADL_quick   ; inline operand = 12
  $A989  8F 15                      BYTE_ADD_imm1          +21
  $A98B  B4                         POPR
  $A98C  B3                         PUSHL
  $A98D  D3                         BYTE_DEREF
  $A98E  DB                         OR
  $A98F  D4                         BYTE_POPSTORE
  $A990  3C                         PUSH_quick   ; inline operand = 12
  $A991  E9 81 D0 02                CALL_abs_imm1          $D081 (sub_matches_player) {bytecode}, $02
  $A995  D8 37 AA                   JUMPF_abs              $AA37
  $A998  3C                         PUSH_quick   ; inline operand = 12
  $A999  E9 66 D0 02                CALL_abs_imm1          $D066 (sub_is_type3) {bytecode}, $02
  $A99D  D8 37 AA                   JUMPF_abs              $AA37
  $A9A0  AC 15 CF                   CALL_abs               $CF15 (msgbox_de5c) {bytecode}
  $A9A3  0B                         LOADL_quick   ; inline operand = 11
  $A9A4  51                         LOADR_qimm   ; inline operand = 1
  $A9A5  C0                         CMPEQ
  $A9A6  D8 C7 A9                   JUMPF_abs              $A9C7
  $A9A9  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $A9AC  D2                         LSHIFT1
  $A9AD  8C 99 F4                   LOADR_imm2             $F499 (tbl_beast_name)
  $A9B0  BB                         ADD
  $A9B1  B0                         DEREF
  $A9B2  B3                         PUSHL
  $A9B3  0C                         LOADL_quick   ; inline operand = 12
  $A9B4  8F 16                      BYTE_ADD_imm1          +22
  $A9B6  B0                         DEREF
  $A9B7  B3                         PUSHL
  $A9B8  E9 B8 D1 02                CALL_abs_imm1          $D1B8 (load_char_record) {bytecode}, $02
  $A9BC  B3                         PUSHL
  $A9BD  8E 8E BB                   PUSH_imm2              $BB8E (msg_brother_a_isterrorizing_the_townspeople)
  $A9C0  E9 35 CF 06                CALL_abs_imm1          $CF35 (draw_titled_de64) {bytecode}, $06
  $A9C4  D6 F1 A9                   JUMP_abs               $A9F1
 >$A9C7  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $A9CA  51                         LOADR_qimm   ; inline operand = 1
  $A9CB  C0                         CMPEQ
  $A9CC  D8 D5 A9                   JUMPF_abs              $A9D5
  $A9CF  8A 23 BC                   LOADL_imm2             $BC23 (msg_wolve)
  $A9D2  D6 DE A9                   JUMP_abs               $A9DE
 >$A9D5  A0 FC FF                   BYTE_LOADL_far         $FFFC
  $A9D8  D2                         LSHIFT1
  $A9D9  8C 99 F4                   LOADR_imm2             $F499 (tbl_beast_name)
  $A9DC  BB                         ADD
  $A9DD  B0                         DEREF
 >$A9DE  B3                         PUSHL
  $A9DF  3B                         PUSH_quick   ; inline operand = 11
  $A9E0  0C                         LOADL_quick   ; inline operand = 12
  $A9E1  8F 16                      BYTE_ADD_imm1          +22
  $A9E3  B0                         DEREF
  $A9E4  B3                         PUSHL
  $A9E5  E9 B8 D1 02                CALL_abs_imm1          $D1B8 (load_char_record) {bytecode}, $02
  $A9E9  B3                         PUSHL
  $A9EA  8E D7 BB                   PUSH_imm2              $BBD7 (msg_brother_s_areterrorizing_the_townspeople)
  $A9ED  E9 35 CF 08                CALL_abs_imm1          $CF35 (draw_titled_de64) {bytecode}, $08
 >$A9F1  61                         PUSH_qimm   ; inline operand = 1
  $A9F2  61                         PUSH_qimm   ; inline operand = 1
  $A9F3  68                         PUSH_qimm   ; inline operand = 8
  $A9F4  6B                         PUSH_qimm   ; inline operand = 11
  $A9F5  62                         PUSH_qimm   ; inline operand = 2
  $A9F6  8E A5 A7                   PUSH_imm2              $A7A5
  $A9F9  8E F0 00                   PUSH_imm2              $00F0
  $A9FC  62                         PUSH_qimm   ; inline operand = 2
  $A9FD  E9 18 C1 10                CALL_abs_imm1          $C118 (call_in_bank) {native}, $10
  $AA01  8E 3A B0                   PUSH_imm2              $B03A
  $AA04  E9 02 D6 02                CALL_abs_imm1          $D602 (load_palette) {bytecode}, $02
  $AA08  60                         PUSH_qimm   ; inline operand = 0
  $AA09  60                         PUSH_qimm   ; inline operand = 0
  $AA0A  69                         PUSH_qimm   ; inline operand = 9
  $AA0B  6A                         PUSH_qimm   ; inline operand = 10
  $AA0C  68                         PUSH_qimm   ; inline operand = 8
  $AA0D  6B                         PUSH_qimm   ; inline operand = 11
  $AA0E  67                         PUSH_qimm   ; inline operand = 7
  $AA0F  E9 3F EE 0E                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0E
  $AA13  8E F3 00                   PUSH_imm2              $00F3
  $AA16  8E 88 A8                   PUSH_imm2              $A888
  $AA19  8E 50 A8                   PUSH_imm2              $A850
  $AA1C  67                         PUSH_qimm   ; inline operand = 7
  $AA1D  68                         PUSH_qimm   ; inline operand = 8
  $AA1E  69                         PUSH_qimm   ; inline operand = 9
  $AA1F  6C                         PUSH_qimm   ; inline operand = 12
  $AA20  68                         PUSH_qimm   ; inline operand = 8
  $AA21  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $AA25  8E 29 BC                   PUSH_imm2              $BC29
  $AA28  E9 B5 C7 02                CALL_abs_imm1          $C7B5 (render_text_2x) {bytecode}, $02
  $AA2C  8E 42 A8                   PUSH_imm2              $A842
  $AA2F  8E F0 00                   PUSH_imm2              $00F0
  $AA32  62                         PUSH_qimm   ; inline operand = 2
  $AA33  E9 18 C1 06                CALL_abs_imm1          $C118 (call_in_bank) {native}, $06
 >$AA37  CF                         RETURN

; ============================================================
; sub $AA38   (frame_off=-6, body @ $AA3D)
; ============================================================
  $AA3D  8A 47 79                   LOADL_imm2             $7947 (officer_list_buf)
  $AA40  29                         STORE_quick   ; inline operand = 9
  $AA41  8E FC D2                   PUSH_imm2              $D2FC (deref_word)
  $AA44  39                         PUSH_quick   ; inline operand = 9
  $AA45  3C                         PUSH_quick   ; inline operand = 12
  $AA46  E9 5B D4 06                CALL_abs_imm1          $D45B (build_officer_list) {bytecode}, $06
  $AA4A  2A                         STORE_quick   ; inline operand = 10
  $AA4B  40                         LOADL_qimm   ; inline operand = 0
  $AA4C  D6 70 AA                   JUMP_abs               $AA70
 >$AA4F  09                         LOADL_quick   ; inline operand = 9
  $AA50  B0                         DEREF
  $AA51  8F 11                      BYTE_ADD_imm1          +17
  $AA53  D3                         BYTE_DEREF
  $AA54  8B 3F                      BYTE_LOADR_imm1        +63
  $AA56  DA                         AND
  $AA57  55                         LOADR_qimm   ; inline operand = 5
  $AA58  C0                         CMPEQ
  $AA59  D8 6B AA                   JUMPF_abs              $AA6B
  $AA5C  66                         PUSH_qimm   ; inline operand = 6
  $AA5D  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $AA61  7A                         ADD_qimm   ; inline operand = 10
  $AA62  B3                         PUSHL
  $AA63  09                         LOADL_quick   ; inline operand = 9
  $AA64  B0                         DEREF
  $AA65  7D                         ADD_qimm   ; inline operand = 13
  $AA66  B3                         PUSHL
  $AA67  E9 5A E2 04                CALL_abs_imm1          $E25A (subtract_pct_byte) {bytecode}, $04
 >$AA6B  09                         LOADL_quick   ; inline operand = 9
  $AA6C  72                         ADD_qimm   ; inline operand = 2
  $AA6D  29                         STORE_quick   ; inline operand = 9
  $AA6E  0B                         LOADL_quick   ; inline operand = 11
  $AA6F  D0                         INC
 >$AA70  2B                         STORE_quick   ; inline operand = 11
  $AA71  0C                         LOADL_quick   ; inline operand = 12
  $AA72  76                         ADD_qimm   ; inline operand = 6
  $AA73  B0                         DEREF
  $AA74  B3                         PUSHL
  $AA75  0A                         LOADL_quick   ; inline operand = 10
  $AA76  D2                         LSHIFT1
  $AA77  B4                         POPR
  $AA78  BC                         SUB
  $AA79  51                         LOADR_qimm   ; inline operand = 1
  $AA7A  BE                         URSHIFT
  $AA7B  B3                         PUSHL
  $AA7C  0B                         LOADL_quick   ; inline operand = 11
  $AA7D  B4                         POPR
  $AA7E  C6                         UCMPLT
  $AA7F  D7 4F AA                   JUMPT_abs              $AA4F
  $AA82  0C                         LOADL_quick   ; inline operand = 12
  $AA83  76                         ADD_qimm   ; inline operand = 6
  $AA84  B3                         PUSHL
  $AA85  40                         LOADL_qimm   ; inline operand = 0
  $AA86  B1                         POPSTORE
  $AA87  CF                         RETURN

; ============================================================
; sub $AA88   (frame_off=-10, body @ $AA8D)
; ============================================================
  $AA8D  8A 47 79                   LOADL_imm2             $7947 (officer_list_buf)
  $AA90  27                         STORE_quick   ; inline operand = 7
  $AA91  8E FC D2                   PUSH_imm2              $D2FC (deref_word)
  $AA94  8E 47 79                   PUSH_imm2              $7947 (officer_list_buf)
  $AA97  3C                         PUSH_quick   ; inline operand = 12
  $AA98  E9 5B D4 06                CALL_abs_imm1          $D45B (build_officer_list) {bytecode}, $06
  $AA9C  28                         STORE_quick   ; inline operand = 8
  $AA9D  0C                         LOADL_quick   ; inline operand = 12
  $AA9E  78                         ADD_qimm   ; inline operand = 8
  $AA9F  B0                         DEREF
  $AAA0  B3                         PUSHL
  $AAA1  3C                         PUSH_quick   ; inline operand = 12
  $AAA2  E9 BA 86 02                CALL_abs_imm1          $86BA (prefecture_population) {native}, $02
  $AAA6  55                         LOADR_qimm   ; inline operand = 5
  $AAA7  B8                         UDIV
  $AAA8  B4                         POPR
  $AAA9  BC                         SUB
  $AAAA  2B                         STORE_quick   ; inline operand = 11
  $AAAB  08                         LOADL_quick   ; inline operand = 8
  $AAAC  D1                         DEC
  $AAAD  D2                         LSHIFT1
  $AAAE  CD                         SWAP
  $AAAF  07                         LOADL_quick   ; inline operand = 7
  $AAB0  BB                         ADD
  $AAB1  27                         STORE_quick   ; inline operand = 7
  $AAB2  0B                         LOADL_quick   ; inline operand = 11
  $AAB3  18                         LOADR_quick   ; inline operand = 8
  $AAB4  B8                         UDIV
  $AAB5  2A                         STORE_quick   ; inline operand = 10
  $AAB6  51                         LOADR_qimm   ; inline operand = 1
  $AAB7  C9                         UCMPGE
  $AAB8  D8 D9 AA                   JUMPF_abs              $AAD9
  $AABB  40                         LOADL_qimm   ; inline operand = 0
  $AABC  D6 CF AA                   JUMP_abs               $AACF
 >$AABF  3A                         PUSH_quick   ; inline operand = 10
  $AAC0  07                         LOADL_quick   ; inline operand = 7
  $AAC1  B0                         DEREF
  $AAC2  8F 10                      BYTE_ADD_imm1          +16
  $AAC4  B3                         PUSHL
  $AAC5  E9 42 E2 04                CALL_abs_imm1          $E242 (sub_byte_saturating) {bytecode}, $04
  $AAC9  07                         LOADL_quick   ; inline operand = 7
  $AACA  8F FE                      BYTE_ADD_imm1          -2
  $AACC  27                         STORE_quick   ; inline operand = 7
  $AACD  09                         LOADL_quick   ; inline operand = 9
  $AACE  D0                         INC
 >$AACF  29                         STORE_quick   ; inline operand = 9
  $AAD0  09                         LOADL_quick   ; inline operand = 9
  $AAD1  18                         LOADR_quick   ; inline operand = 8
  $AAD2  C6                         UCMPLT
  $AAD3  D7 BF AA                   JUMPT_abs              $AABF
  $AAD6  D6 FD AA                   JUMP_abs               $AAFD
 >$AAD9  40                         LOADL_qimm   ; inline operand = 0
  $AADA  D6 F2 AA                   JUMP_abs               $AAF2
 >$AADD  61                         PUSH_qimm   ; inline operand = 1
  $AADE  38                         PUSH_quick   ; inline operand = 8
  $AADF  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $AAE3  D2                         LSHIFT1
  $AAE4  8C 47 79                   LOADR_imm2             $7947 (officer_list_buf)
  $AAE7  BB                         ADD
  $AAE8  B0                         DEREF
  $AAE9  8F 10                      BYTE_ADD_imm1          +16
  $AAEB  B3                         PUSHL
  $AAEC  E9 42 E2 04                CALL_abs_imm1          $E242 (sub_byte_saturating) {bytecode}, $04
  $AAF0  09                         LOADL_quick   ; inline operand = 9
  $AAF1  D0                         INC
 >$AAF2  29                         STORE_quick   ; inline operand = 9
  $AAF3  0B                         LOADL_quick   ; inline operand = 11
  $AAF4  18                         LOADR_quick   ; inline operand = 8
  $AAF5  BA                         UMOD
  $AAF6  B3                         PUSHL
  $AAF7  09                         LOADL_quick   ; inline operand = 9
  $AAF8  B4                         POPR
  $AAF9  C6                         UCMPLT
  $AAFA  D7 DD AA                   JUMPT_abs              $AADD
 >$AAFD  0C                         LOADL_quick   ; inline operand = 12
  $AAFE  78                         ADD_qimm   ; inline operand = 8
  $AAFF  B3                         PUSHL
  $AB00  40                         LOADL_qimm   ; inline operand = 0
  $AB01  B1                         POPSTORE
  $AB02  CF                         RETURN

; ============================================================
; sub $AB03   (frame_off=-4, body @ $AB08)
; ============================================================
  $AB08  40                         LOADL_qimm   ; inline operand = 0
  $AB09  2A                         STORE_quick   ; inline operand = 10
  $AB0A  40                         LOADL_qimm   ; inline operand = 0
  $AB0B  2B                         STORE_quick   ; inline operand = 11
 >$AB0C  0B                         LOADL_quick   ; inline operand = 11
  $AB0D  8C 38 72                   LOADR_imm2             $7238
  $AB10  BB                         ADD
  $AB11  D3                         BYTE_DEREF
  $AB12  8C FF 00                   LOADR_imm2             $00FF
  $AB15  C1                         CMPNE
  $AB16  D8 2B AB                   JUMPF_abs              $AB2B
  $AB19  0B                         LOADL_quick   ; inline operand = 11
  $AB1A  8C 38 72                   LOADR_imm2             $7238
  $AB1D  BB                         ADD
  $AB1E  D3                         BYTE_DEREF
  $AB1F  8B 12                      BYTE_LOADR_imm1        +18
  $AB21  B5                         MULT
  $AB22  8C 13 60                   LOADR_imm2             $6013 (char0_popularity)
  $AB25  BB                         ADD
  $AB26  B0                         DEREF
  $AB27  CD                         SWAP
  $AB28  0A                         LOADL_quick   ; inline operand = 10
  $AB29  BB                         ADD
  $AB2A  2A                         STORE_quick   ; inline operand = 10
 >$AB2B  0B                         LOADL_quick   ; inline operand = 11
  $AB2C  D0                         INC
  $AB2D  2B                         STORE_quick   ; inline operand = 11
  $AB2E  0B                         LOADL_quick   ; inline operand = 11
  $AB2F  5B                         LOADR_qimm   ; inline operand = 11
  $AB30  C6                         UCMPLT
  $AB31  D7 0C AB                   JUMPT_abs              $AB0C
  $AB34  AC 3D 83                   CALL_abs               $833D (count_active_lords) {native}
  $AB37  CD                         SWAP
  $AB38  0A                         LOADL_quick   ; inline operand = 10
  $AB39  B8                         UDIV
  $AB3A  2A                         STORE_quick   ; inline operand = 10
  $AB3B  A5 F9 71                   BYTE_LOADL_abs         $71F9 (difficulty)
  $AB3E  5A                         LOADR_qimm   ; inline operand = 10
  $AB3F  B5                         MULT
  $AB40  1A                         LOADR_quick   ; inline operand = 10
  $AB41  BB                         ADD
  $AB42  A8 13 60                   STORE_abs              $6013 (char0_popularity)
  $AB45  CF                         RETURN

; ============================================================
; sub $AB46   (frame_off=+0, body @ $AB4B)
; ============================================================
  $AB4B  0C                         LOADL_quick   ; inline operand = 12
  $AB4C  8F 11                      BYTE_ADD_imm1          +17
  $AB4E  D3                         BYTE_DEREF
  $AB4F  8B 3F                      BYTE_LOADR_imm1        +63
  $AB51  DA                         AND
  $AB52  8B 10                      BYTE_LOADR_imm1        +16
  $AB54  DA                         AND
  $AB55  8B 10                      BYTE_LOADR_imm1        +16
  $AB57  C0                         CMPEQ
  $AB58  CF                         RETURN

; ============================================================
; sub $AB59   (frame_off=-10, body @ $AB5E)
; ============================================================
  $AB5E  0D                         LOADL_quick   ; inline operand = 13
  $AB5F  8F 16                      BYTE_ADD_imm1          +22
  $AB61  B0                         DEREF
  $AB62  D7 67 AB                   JUMPT_abs              $AB67
  $AB65  40                         LOADL_qimm   ; inline operand = 0
  $AB66  CF                         RETURN
 >$AB67  0D                         LOADL_quick   ; inline operand = 13
  $AB68  8F 16                      BYTE_ADD_imm1          +22
  $AB6A  B0                         DEREF
  $AB6B  73                         ADD_qimm   ; inline operand = 3
  $AB6C  D3                         BYTE_DEREF
  $AB6D  8B 12                      BYTE_LOADR_imm1        +18
  $AB6F  B5                         MULT
  $AB70  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $AB73  BB                         ADD
  $AB74  2B                         STORE_quick   ; inline operand = 11
  $AB75  3C                         PUSH_quick   ; inline operand = 12
  $AB76  E9 9F D4 02                CALL_abs_imm1          $D49F (best_stat_index) {bytecode}, $02
  $AB7A  2A                         STORE_quick   ; inline operand = 10
  $AB7B  3A                         PUSH_quick   ; inline operand = 10
  $AB7C  3B                         PUSH_quick   ; inline operand = 11
  $AB7D  E9 5E D1 04                CALL_abs_imm1          $D15E (get_char_stat) {bytecode}, $04
  $AB81  29                         STORE_quick   ; inline operand = 9
  $AB82  3C                         PUSH_quick   ; inline operand = 12
  $AB83  E9 8C D1 02                CALL_abs_imm1          $D18C (get_char_field23) {bytecode}, $02
  $AB87  28                         STORE_quick   ; inline operand = 8
  $AB88  0B                         LOADL_quick   ; inline operand = 11
  $AB89  7E                         ADD_qimm   ; inline operand = 14
  $AB8A  B0                         DEREF
  $AB8B  27                         STORE_quick   ; inline operand = 7
  $AB8C  08                         LOADL_quick   ; inline operand = 8
  $AB8D  56                         LOADR_qimm   ; inline operand = 6
  $AB8E  B5                         MULT
  $AB8F  B3                         PUSHL
  $AB90  07                         LOADL_quick   ; inline operand = 7
  $AB91  B4                         POPR
  $AB92  C6                         UCMPLT
  $AB93  D8 98 AB                   JUMPF_abs              $AB98
  $AB96  40                         LOADL_qimm   ; inline operand = 0
  $AB97  CF                         RETURN
 >$AB98  08                         LOADL_quick   ; inline operand = 8
  $AB99  5A                         LOADR_qimm   ; inline operand = 10
  $AB9A  B5                         MULT
  $AB9B  90 2C 01                   ADD_imm2               $012C
  $AB9E  B3                         PUSHL
  $AB9F  E9 BF E3 02                CALL_abs_imm1          $E3BF {native}, $02
  $ABA3  B3                         PUSHL
  $ABA4  07                         LOADL_quick   ; inline operand = 7
  $ABA5  90 2C 01                   ADD_imm2               $012C
  $ABA8  B3                         PUSHL
  $ABA9  E9 BF E3 02                CALL_abs_imm1          $E3BF {native}, $02
  $ABAD  B3                         PUSHL
  $ABAE  39                         PUSH_quick   ; inline operand = 9
  $ABAF  E9 3F E1 06                CALL_abs_imm1          $E13F (muldiv) {bytecode}, $06
  $ABB3  73                         ADD_qimm   ; inline operand = 3
  $ABB4  29                         STORE_quick   ; inline operand = 9
  $ABB5  3C                         PUSH_quick   ; inline operand = 12
  $ABB6  E9 34 D2 02                CALL_abs_imm1          $D234 (max_char_stat3) {bytecode}, $02
  $ABBA  B3                         PUSHL
  $ABBB  67                         PUSH_qimm   ; inline operand = 7
  $ABBC  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $ABC0  B4                         POPR
  $ABC1  BB                         ADD
  $ABC2  19                         LOADR_quick   ; inline operand = 9
  $ABC3  C7                         UCMPLE
  $ABC4  CF                         RETURN

; ============================================================
; sub $ABC5   (frame_off=-25, body @ $ABCA)
; ============================================================
  $ABCA  0C                         LOADL_quick   ; inline operand = 12
  $ABCB  74                         ADD_qimm   ; inline operand = 4
  $ABCC  D3                         BYTE_DEREF
  $ABCD  8B 18                      BYTE_LOADR_imm1        +24
  $ABCF  B5                         MULT
  $ABD0  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $ABD3  BB                         ADD
  $ABD4  85 F1                      STORE_near             $F1
  $ABD6  0C                         LOADL_quick   ; inline operand = 12
  $ABD7  8F 11                      BYTE_ADD_imm1          +17
  $ABD9  D3                         BYTE_DEREF
  $ABDA  8C A0 00                   LOADR_imm2             $00A0
  $ABDD  DA                         AND
  $ABDE  8C A0 00                   LOADR_imm2             $00A0
  $ABE1  C0                         CMPEQ
  $ABE2  D8 F2 AB                   JUMPF_abs              $ABF2
  $ABE5  0C                         LOADL_quick   ; inline operand = 12
  $ABE6  8F 11                      BYTE_ADD_imm1          +17
  $ABE8  D3                         BYTE_DEREF
  $ABE9  8B 3F                      BYTE_LOADR_imm1        +63
  $ABEB  DA                         AND
  $ABEC  8B 21                      BYTE_LOADR_imm1        +33
  $ABEE  C0                         CMPEQ
  $ABEF  D8 F3 AB                   JUMPF_abs              $ABF3
 >$ABF2  CF                         RETURN
 >$ABF3  40                         LOADL_qimm   ; inline operand = 0
  $ABF4  85 EF                      STORE_near             $EF
  $ABF6  3C                         PUSH_quick   ; inline operand = 12
  $ABF7  E9 46 AB 02                CALL_abs_imm1          $AB46 (officer_has_flag16) {bytecode}, $02
  $ABFB  D8 69 AC                   JUMPF_abs              $AC69
  $ABFE  81 F1                      LOADL_near             $F1
  $AC00  8F 16                      BYTE_ADD_imm1          +22
  $AC02  B0                         DEREF
  $AC03  D7 0B AC                   JUMPT_abs              $AC0B
  $AC06  89 3C                      BYTE_LOADL_imm1        +60
  $AC08  D6 87 AC                   JUMP_abs               $AC87
 >$AC0B  81 F1                      LOADL_near             $F1
  $AC0D  8F 16                      BYTE_ADD_imm1          +22
  $AC0F  B0                         DEREF
  $AC10  73                         ADD_qimm   ; inline operand = 3
  $AC11  D3                         BYTE_DEREF
  $AC12  8B 12                      BYTE_LOADR_imm1        +18
  $AC14  B5                         MULT
  $AC15  8C 16 60                   LOADR_imm2             $6016
  $AC18  BB                         ADD
  $AC19  D3                         BYTE_DEREF
  $AC1A  8B 3F                      BYTE_LOADR_imm1        +63
  $AC1C  DA                         AND
  $AC1D  D7 4F AC                   JUMPT_abs              $AC4F
  $AC20  0C                         LOADL_quick   ; inline operand = 12
  $AC21  8F 11                      BYTE_ADD_imm1          +17
  $AC23  D3                         BYTE_DEREF
  $AC24  8B 3F                      BYTE_LOADR_imm1        +63
  $AC26  DA                         AND
  $AC27  8B 37                      BYTE_LOADR_imm1        +55
  $AC29  C0                         CMPEQ
  $AC2A  D8 4A AC                   JUMPF_abs              $AC4A
  $AC2D  81 F1                      LOADL_near             $F1
  $AC2F  8F 16                      BYTE_ADD_imm1          +22
  $AC31  B0                         DEREF
  $AC32  D8 45 AC                   JUMPF_abs              $AC45
  $AC35  81 F1                      LOADL_near             $F1
  $AC37  8F 12                      BYTE_ADD_imm1          +18
  $AC39  D3                         BYTE_DEREF
  $AC3A  8B 28                      BYTE_LOADR_imm1        +40
  $AC3C  C9                         UCMPGE
  $AC3D  D8 45 AC                   JUMPF_abs              $AC45
  $AC40  89 64                      BYTE_LOADL_imm1        +100
  $AC42  D6 87 AC                   JUMP_abs               $AC87
 >$AC45  89 46                      BYTE_LOADL_imm1        +70
  $AC47  D6 87 AC                   JUMP_abs               $AC87
 >$AC4A  89 32                      BYTE_LOADL_imm1        +50
  $AC4C  D6 87 AC                   JUMP_abs               $AC87
 >$AC4F  87 F1                      PUSH_near              $F1
  $AC51  E9 81 D0 02                CALL_abs_imm1          $D081 (sub_matches_player) {bytecode}, $02
  $AC55  D8 61 AC                   JUMPF_abs              $AC61
  $AC58  A5 F9 71                   BYTE_LOADL_abs         $71F9 (difficulty)
  $AC5B  D2                         LSHIFT1
  $AC5C  8F 14                      BYTE_ADD_imm1          +20
  $AC5E  D6 87 AC                   JUMP_abs               $AC87
 >$AC61  89 1E                      BYTE_LOADL_imm1        +30
  $AC63  D6 87 AC                   JUMP_abs               $AC87
  $AC66  D6 89 AC                   JUMP_abs               $AC89
 >$AC69  81 F1                      LOADL_near             $F1
  $AC6B  8F 16                      BYTE_ADD_imm1          +22
  $AC6D  B0                         DEREF
  $AC6E  D8 89 AC                   JUMPF_abs              $AC89
  $AC71  81 F1                      LOADL_near             $F1
  $AC73  8F 16                      BYTE_ADD_imm1          +22
  $AC75  B0                         DEREF
  $AC76  73                         ADD_qimm   ; inline operand = 3
  $AC77  D3                         BYTE_DEREF
  $AC78  8B 12                      BYTE_LOADR_imm1        +18
  $AC7A  B5                         MULT
  $AC7B  8C 16 60                   LOADR_imm2             $6016
  $AC7E  BB                         ADD
  $AC7F  D3                         BYTE_DEREF
  $AC80  8B 3F                      BYTE_LOADR_imm1        +63
  $AC82  DA                         AND
  $AC83  D7 89 AC                   JUMPT_abs              $AC89
  $AC86  4A                         LOADL_qimm   ; inline operand = 10
 >$AC87  85 EF                      STORE_near             $EF
 >$AC89  87 EF                      PUSH_near              $EF
  $AC8B  E9 97 DC 02                CALL_abs_imm1          $DC97 (roll_percent) {bytecode}, $02
  $AC8F  D8 1B AD                   JUMPF_abs              $AD1B
  $AC92  DE E7 FF                   LEAL_far               $FFE7
  $AC95  B3                         PUSHL
  $AC96  0C                         LOADL_quick   ; inline operand = 12
  $AC97  74                         ADD_qimm   ; inline operand = 4
  $AC98  D3                         BYTE_DEREF
  $AC99  8B 18                      BYTE_LOADR_imm1        +24
  $AC9B  B5                         MULT
  $AC9C  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $AC9F  BB                         ADD
  $ACA0  B3                         PUSHL
  $ACA1  8E 4F A0                   PUSH_imm2              $A04F
  $ACA4  8E F0 00                   PUSH_imm2              $00F0
  $ACA7  62                         PUSH_qimm   ; inline operand = 2
  $ACA8  E9 18 C1 0A                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0A
  $ACAC  DE E7 FF                   LEAL_far               $FFE7
  $ACAF  2B                         STORE_quick   ; inline operand = 11
  $ACB0  40                         LOADL_qimm   ; inline operand = 0
  $ACB1  85 F5                      STORE_near             $F5
  $ACB3  8A FF 00                   LOADL_imm2             $00FF
  $ACB6  A2 F7 FF                   BYTE_STORE_far         $FFF7
  $ACB9  D6 E1 AC                   JUMP_abs               $ACE1
 >$ACBC  0B                         LOADL_quick   ; inline operand = 11
  $ACBD  D3                         BYTE_DEREF
  $ACBE  8B 18                      BYTE_LOADR_imm1        +24
  $ACC0  B5                         MULT
  $ACC1  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $ACC4  BB                         ADD
  $ACC5  B3                         PUSHL
  $ACC6  E9 61 83 02                CALL_abs_imm1          $8361 (prefecture_wanderer_room) {native}, $02
  $ACCA  D8 DE AC                   JUMPF_abs              $ACDE
  $ACCD  DE F7 FF                   LEAL_far               $FFF7
  $ACD0  B3                         PUSHL
  $ACD1  81 F5                      LOADL_near             $F5
  $ACD3  B4                         POPR
  $ACD4  BB                         ADD
  $ACD5  B3                         PUSHL
  $ACD6  0B                         LOADL_quick   ; inline operand = 11
  $ACD7  D3                         BYTE_DEREF
  $ACD8  D4                         BYTE_POPSTORE
  $ACD9  81 F5                      LOADL_near             $F5
  $ACDB  D0                         INC
  $ACDC  85 F5                      STORE_near             $F5
 >$ACDE  0B                         LOADL_quick   ; inline operand = 11
  $ACDF  D0                         INC
  $ACE0  2B                         STORE_quick   ; inline operand = 11
 >$ACE1  0B                         LOADL_quick   ; inline operand = 11
  $ACE2  D3                         BYTE_DEREF
  $ACE3  8C FF 00                   LOADR_imm2             $00FF
  $ACE6  C1                         CMPNE
  $ACE7  D7 BC AC                   JUMPT_abs              $ACBC
  $ACEA  81 F5                      LOADL_near             $F5
  $ACEC  D7 F0 AC                   JUMPT_abs              $ACF0
  $ACEF  CF                         RETURN
 >$ACF0  87 F5                      PUSH_near              $F5
  $ACF2  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $ACF6  85 F3                      STORE_near             $F3
  $ACF8  DE F7 FF                   LEAL_far               $FFF7
  $ACFB  B3                         PUSHL
  $ACFC  81 F3                      LOADL_near             $F3
  $ACFE  B4                         POPR
  $ACFF  BB                         ADD
  $AD00  D3                         BYTE_DEREF
  $AD01  8C FF 00                   LOADR_imm2             $00FF
  $AD04  C1                         CMPNE
  $AD05  D8 1B AD                   JUMPF_abs              $AD1B
  $AD08  DE F7 FF                   LEAL_far               $FFF7
  $AD0B  B3                         PUSHL
  $AD0C  81 F3                      LOADL_near             $F3
  $AD0E  B4                         POPR
  $AD0F  BB                         ADD
  $AD10  D3                         BYTE_DEREF
  $AD11  B3                         PUSHL
  $AD12  0C                         LOADL_quick   ; inline operand = 12
  $AD13  74                         ADD_qimm   ; inline operand = 4
  $AD14  D3                         BYTE_DEREF
  $AD15  B3                         PUSHL
  $AD16  3C                         PUSH_quick   ; inline operand = 12
  $AD17  E9 57 87 06                CALL_abs_imm1          $8757 (migrate_wanderer) {native}, $06
 >$AD1B  CF                         RETURN

; ============================================================
; sub $AD1C   (frame_off=-17, body @ $AD21)
; ============================================================
  $AD21  61                         PUSH_qimm   ; inline operand = 1
  $AD22  61                         PUSH_qimm   ; inline operand = 1
  $AD23  6C                         PUSH_qimm   ; inline operand = 12
  $AD24  62                         PUSH_qimm   ; inline operand = 2
  $AD25  60                         PUSH_qimm   ; inline operand = 0
  $AD26  8E A5 A7                   PUSH_imm2              $A7A5
  $AD29  8E F0 00                   PUSH_imm2              $00F0
  $AD2C  62                         PUSH_qimm   ; inline operand = 2
  $AD2D  E9 18 C1 10                CALL_abs_imm1          $C118 (call_in_bank) {native}, $10
  $AD31  8E F3 00                   PUSH_imm2              $00F3
  $AD34  8E 24 BA                   PUSH_imm2              $BA24
  $AD37  8E D8 B7                   PUSH_imm2              $B7D8 (msg_ave_waitedlong_enough_prepare_for)
  $AD3A  68                         PUSH_qimm   ; inline operand = 8
  $AD3B  8D 1C                      BYTE_PUSH_imm1         +28
  $AD3D  6C                         PUSH_qimm   ; inline operand = 12
  $AD3E  62                         PUSH_qimm   ; inline operand = 2
  $AD3F  68                         PUSH_qimm   ; inline operand = 8
  $AD40  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $AD44  3C                         PUSH_quick   ; inline operand = 12
  $AD45  6D                         PUSH_qimm   ; inline operand = 13
  $AD46  63                         PUSH_qimm   ; inline operand = 3
  $AD47  8E E1 B3                   PUSH_imm2              $B3E1
  $AD4A  8E F0 00                   PUSH_imm2              $00F0
  $AD4D  62                         PUSH_qimm   ; inline operand = 2
  $AD4E  E9 18 C1 0C                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0C
  $AD52  8E F3 00                   PUSH_imm2              $00F3
  $AD55  60                         PUSH_qimm   ; inline operand = 0
  $AD56  8E B8 B8                   PUSH_imm2              $B8B8 (msg_s_lost)
  $AD59  66                         PUSH_qimm   ; inline operand = 6
  $AD5A  8D 15                      BYTE_PUSH_imm1         +21
  $AD5C  6D                         PUSH_qimm   ; inline operand = 13
  $AD5D  68                         PUSH_qimm   ; inline operand = 8
  $AD5E  68                         PUSH_qimm   ; inline operand = 8
  $AD5F  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $AD63  6E                         PUSH_qimm   ; inline operand = 14
  $AD64  69                         PUSH_qimm   ; inline operand = 9
  $AD65  E9 3A C4 04                CALL_abs_imm1          $C43A (set_cursor_xy) {bytecode}, $04
  $AD69  8E 69 BC                   PUSH_imm2              $BC69 (msg_please_recruit_me)
  $AD6C  8E B6 BC                   PUSH_imm2              $BCB6
  $AD6F  E9 87 C6 04                CALL_abs_imm1          $C687 (draw_format) {bytecode}, $04
  $AD73  0D                         LOADL_quick   ; inline operand = 13
  $AD74  A8 CA 79                   STORE_abs              $79CA (map_focus)
  $AD77  3C                         PUSH_quick   ; inline operand = 12
  $AD78  E9 B8 D1 02                CALL_abs_imm1          $D1B8 (load_char_record) {bytecode}, $02
  $AD7C  B3                         PUSHL
  $AD7D  DE F0 FF                   LEAL_far               $FFF0
  $AD80  B3                         PUSHL
  $AD81  E9 7F DD 04                CALL_abs_imm1          $DD7F {native}, $04
  $AD85  AC 15 CF                   CALL_abs               $CF15 (msgbox_de5c) {bytecode}
  $AD88  0C                         LOADL_quick   ; inline operand = 12
  $AD89  74                         ADD_qimm   ; inline operand = 4
  $AD8A  D3                         BYTE_DEREF
  $AD8B  D0                         INC
  $AD8C  B3                         PUSHL
  $AD8D  DE F0 FF                   LEAL_far               $FFF0
  $AD90  B3                         PUSHL
  $AD91  0D                         LOADL_quick   ; inline operand = 13
  $AD92  8F 16                      BYTE_ADD_imm1          +22
  $AD94  B0                         DEREF
  $AD95  73                         ADD_qimm   ; inline operand = 3
  $AD96  D3                         BYTE_DEREF
  $AD97  8B 12                      BYTE_LOADR_imm1        +18
  $AD99  B5                         MULT
  $AD9A  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $AD9D  BB                         ADD
  $AD9E  B3                         PUSHL
  $AD9F  E9 B8 D1 02                CALL_abs_imm1          $D1B8 (load_char_record) {bytecode}, $02
  $ADA3  B3                         PUSHL
  $ADA4  8E 2C BC                   PUSH_imm2              $BC2C (msg_brother_ofprefecture_wantsto_serve_you)
  $ADA7  E9 35 CF 08                CALL_abs_imm1          $CF35 (draw_titled_de64) {bytecode}, $08
  $ADAB  AC 71 CE                   CALL_abs               $CE71 (confirm_dialog) {bytecode}
  $ADAE  D8 EC AD                   JUMPF_abs              $ADEC
  $ADB1  AC 15 CF                   CALL_abs               $CF15 (msgbox_de5c) {bytecode}
  $ADB4  DE F0 FF                   LEAL_far               $FFF0
  $ADB7  B3                         PUSHL
  $ADB8  8E C3 BC                   PUSH_imm2              $BCC3 (msg_s_hasjoined_your_band)
  $ADBB  E9 35 CF 04                CALL_abs_imm1          $CF35 (draw_titled_de64) {bytecode}, $04
  $ADBF  60                         PUSH_qimm   ; inline operand = 0
  $ADC0  60                         PUSH_qimm   ; inline operand = 0
  $ADC1  64                         PUSH_qimm   ; inline operand = 4
  $ADC2  8D 13                      BYTE_PUSH_imm1         +19
  $ADC4  6E                         PUSH_qimm   ; inline operand = 14
  $ADC5  69                         PUSH_qimm   ; inline operand = 9
  $ADC6  67                         PUSH_qimm   ; inline operand = 7
  $ADC7  E9 3F EE 0E                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0E
  $ADCB  6E                         PUSH_qimm   ; inline operand = 14
  $ADCC  69                         PUSH_qimm   ; inline operand = 9
  $ADCD  E9 3A C4 04                CALL_abs_imm1          $C43A (set_cursor_xy) {bytecode}, $04
  $ADD1  8E 7E BC                   PUSH_imm2              $BC7E (msg_you_won_t_regretthis_w)
  $ADD4  8E E0 BC                   PUSH_imm2              $BCE0
  $ADD7  E9 87 C6 04                CALL_abs_imm1          $C687 (draw_format) {bytecode}, $04
  $ADDB  40                         LOADL_qimm   ; inline operand = 0
  $ADDC  A8 CA 79                   STORE_abs              $79CA (map_focus)
  $ADDF  8E 42 A8                   PUSH_imm2              $A842
  $ADE2  8E F0 00                   PUSH_imm2              $00F0
  $ADE5  62                         PUSH_qimm   ; inline operand = 2
  $ADE6  E9 18 C1 06                CALL_abs_imm1          $C118 (call_in_bank) {native}, $06
  $ADEA  41                         LOADL_qimm   ; inline operand = 1
  $ADEB  CF                         RETURN
 >$ADEC  AC 15 CF                   CALL_abs               $CF15 (msgbox_de5c) {bytecode}
  $ADEF  DE F0 FF                   LEAL_far               $FFF0
  $ADF2  B3                         PUSHL
  $ADF3  8E ED BC                   PUSH_imm2              $BCED (msg_s_returnedhome_in_shame)
  $ADF6  E9 35 CF 04                CALL_abs_imm1          $CF35 (draw_titled_de64) {bytecode}, $04
  $ADFA  60                         PUSH_qimm   ; inline operand = 0
  $ADFB  60                         PUSH_qimm   ; inline operand = 0
  $ADFC  64                         PUSH_qimm   ; inline operand = 4
  $ADFD  8D 13                      BYTE_PUSH_imm1         +19
  $ADFF  6E                         PUSH_qimm   ; inline operand = 14
  $AE00  69                         PUSH_qimm   ; inline operand = 9
  $AE01  67                         PUSH_qimm   ; inline operand = 7
  $AE02  E9 3F EE 0E                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0E
  $AE06  6E                         PUSH_qimm   ; inline operand = 14
  $AE07  69                         PUSH_qimm   ; inline operand = 9
  $AE08  E9 3A C4 04                CALL_abs_imm1          $C43A (set_cursor_xy) {bytecode}, $04
  $AE0C  8E 99 BC                   PUSH_imm2              $BC99 (msg_i_see_that_s_too)
  $AE0F  8E 0C BD                   PUSH_imm2              $BD0C
  $AE12  E9 87 C6 04                CALL_abs_imm1          $C687 (draw_format) {bytecode}, $04
  $AE16  40                         LOADL_qimm   ; inline operand = 0
  $AE17  A8 CA 79                   STORE_abs              $79CA (map_focus)
  $AE1A  8E 42 A8                   PUSH_imm2              $A842
  $AE1D  8E F0 00                   PUSH_imm2              $00F0
  $AE20  62                         PUSH_qimm   ; inline operand = 2
  $AE21  E9 18 C1 06                CALL_abs_imm1          $C118 (call_in_bank) {native}, $06
  $AE25  40                         LOADL_qimm   ; inline operand = 0
  $AE26  CF                         RETURN

; ============================================================
; sub $AE27   (frame_off=+0, body @ $AE2C)
; ============================================================
  $AE2C  A5 F9 71                   BYTE_LOADL_abs         $71F9 (difficulty)
  $AE2F  5A                         LOADR_qimm   ; inline operand = 10
  $AE30  B5                         MULT
  $AE31  8F 14                      BYTE_ADD_imm1          +20
  $AE33  B3                         PUSHL
  $AE34  E9 97 DC 02                CALL_abs_imm1          $DC97 (roll_percent) {bytecode}, $02
  $AE38  CF                         RETURN

; ============================================================
; sub $AE39   (frame_off=-2, body @ $AE3E)
; ============================================================
  $AE3E  0C                         LOADL_quick   ; inline operand = 12
  $AE3F  74                         ADD_qimm   ; inline operand = 4
  $AE40  D3                         BYTE_DEREF
  $AE41  8B 18                      BYTE_LOADR_imm1        +24
  $AE43  B5                         MULT
  $AE44  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $AE47  BB                         ADD
  $AE48  2B                         STORE_quick   ; inline operand = 11
  $AE49  0B                         LOADL_quick   ; inline operand = 11
  $AE4A  8F 16                      BYTE_ADD_imm1          +22
  $AE4C  B0                         DEREF
  $AE4D  D7 52 AE                   JUMPT_abs              $AE52
  $AE50  40                         LOADL_qimm   ; inline operand = 0
  $AE51  CF                         RETURN
 >$AE52  0C                         LOADL_quick   ; inline operand = 12
  $AE53  8F 11                      BYTE_ADD_imm1          +17
  $AE55  D3                         BYTE_DEREF
  $AE56  8B 3F                      BYTE_LOADR_imm1        +63
  $AE58  DA                         AND
  $AE59  8B 37                      BYTE_LOADR_imm1        +55
  $AE5B  C0                         CMPEQ
  $AE5C  D8 84 AE                   JUMPF_abs              $AE84
  $AE5F  0B                         LOADL_quick   ; inline operand = 11
  $AE60  8F 16                      BYTE_ADD_imm1          +22
  $AE62  B0                         DEREF
  $AE63  D8 84 AE                   JUMPF_abs              $AE84
  $AE66  0B                         LOADL_quick   ; inline operand = 11
  $AE67  8F 12                      BYTE_ADD_imm1          +18
  $AE69  D3                         BYTE_DEREF
  $AE6A  8B 28                      BYTE_LOADR_imm1        +40
  $AE6C  C9                         UCMPGE
  $AE6D  D8 84 AE                   JUMPF_abs              $AE84
  $AE70  0B                         LOADL_quick   ; inline operand = 11
  $AE71  8F 16                      BYTE_ADD_imm1          +22
  $AE73  B0                         DEREF
  $AE74  73                         ADD_qimm   ; inline operand = 3
  $AE75  D3                         BYTE_DEREF
  $AE76  8B 12                      BYTE_LOADR_imm1        +18
  $AE78  B5                         MULT
  $AE79  8C 16 60                   LOADR_imm2             $6016
  $AE7C  BB                         ADD
  $AE7D  D3                         BYTE_DEREF
  $AE7E  8B 3F                      BYTE_LOADR_imm1        +63
  $AE80  DA                         AND
  $AE81  D7 86 AE                   JUMPT_abs              $AE86
 >$AE84  40                         LOADL_qimm   ; inline operand = 0
  $AE85  CF                         RETURN
 >$AE86  3B                         PUSH_quick   ; inline operand = 11
  $AE87  8E 03 A0                   PUSH_imm2              $A003
  $AE8A  8E F0 00                   PUSH_imm2              $00F0
  $AE8D  62                         PUSH_qimm   ; inline operand = 2
  $AE8E  E9 18 C1 08                CALL_abs_imm1          $C118 (call_in_bank) {native}, $08
  $AE92  55                         LOADR_qimm   ; inline operand = 5
  $AE93  B5                         MULT
  $AE94  B3                         PUSHL
  $AE95  3B                         PUSH_quick   ; inline operand = 11
  $AE96  E9 CE 86 02                CALL_abs_imm1          $86CE (prefecture_officer_count) {native}, $02
  $AE9A  B4                         POPR
  $AE9B  C9                         UCMPGE
  $AE9C  D8 A1 AE                   JUMPF_abs              $AEA1
  $AE9F  40                         LOADL_qimm   ; inline operand = 0
  $AEA0  CF                         RETURN
 >$AEA1  3B                         PUSH_quick   ; inline operand = 11
  $AEA2  3C                         PUSH_quick   ; inline operand = 12
  $AEA3  E9 59 AB 04                CALL_abs_imm1          $AB59 (check_wanderer_recruit) {bytecode}, $04
  $AEA7  D8 2E AF                   JUMPF_abs              $AF2E
  $AEAA  8D 28                      BYTE_PUSH_imm1         +40
  $AEAC  E9 97 DC 02                CALL_abs_imm1          $DC97 (roll_percent) {bytecode}, $02
  $AEB0  D8 2E AF                   JUMPF_abs              $AF2E
  $AEB3  3B                         PUSH_quick   ; inline operand = 11
  $AEB4  E9 81 D0 02                CALL_abs_imm1          $D081 (sub_matches_player) {bytecode}, $02
  $AEB8  D8 C6 AE                   JUMPF_abs              $AEC6
  $AEBB  3B                         PUSH_quick   ; inline operand = 11
  $AEBC  3C                         PUSH_quick   ; inline operand = 12
  $AEBD  E9 1C AD 04                CALL_abs_imm1          $AD1C (prompt_officer_join) {bytecode}, $04
  $AEC1  D7 CE AE                   JUMPT_abs              $AECE
  $AEC4  40                         LOADL_qimm   ; inline operand = 0
  $AEC5  CF                         RETURN
 >$AEC6  AC 27 AE                   CALL_abs               $AE27 (roll_join) {bytecode}
  $AEC9  D7 CE AE                   JUMPT_abs              $AECE
  $AECC  40                         LOADL_qimm   ; inline operand = 0
  $AECD  CF                         RETURN
 >$AECE  3C                         PUSH_quick   ; inline operand = 12
  $AECF  3B                         PUSH_quick   ; inline operand = 11
  $AED0  3B                         PUSH_quick   ; inline operand = 11
  $AED1  E9 7F DA 06                CALL_abs_imm1          $DA7F (list_relink_u2_i0) {bytecode}, $06
  $AED5  0C                         LOADL_quick   ; inline operand = 12
  $AED6  73                         ADD_qimm   ; inline operand = 3
  $AED7  B3                         PUSHL
  $AED8  0B                         LOADL_quick   ; inline operand = 11
  $AED9  8F 16                      BYTE_ADD_imm1          +22
  $AEDB  B0                         DEREF
  $AEDC  73                         ADD_qimm   ; inline operand = 3
  $AEDD  D3                         BYTE_DEREF
  $AEDE  D4                         BYTE_POPSTORE
  $AEDF  65                         PUSH_qimm   ; inline operand = 5
  $AEE0  3C                         PUSH_quick   ; inline operand = 12
  $AEE1  E9 18 D2 04                CALL_abs_imm1          $D218 (set_officer_type) {bytecode}, $04
  $AEE5  0C                         LOADL_quick   ; inline operand = 12
  $AEE6  7D                         ADD_qimm   ; inline operand = 13
  $AEE7  B3                         PUSHL
  $AEE8  6B                         PUSH_qimm   ; inline operand = 11
  $AEE9  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $AEED  8F 1E                      BYTE_ADD_imm1          +30
  $AEEF  D4                         BYTE_POPSTORE
  $AEF0  0C                         LOADL_quick   ; inline operand = 12
  $AEF1  74                         ADD_qimm   ; inline operand = 4
  $AEF2  D3                         BYTE_DEREF
  $AEF3  8C C6 7A                   LOADR_imm2             $7AC6
  $AEF6  BB                         ADD
  $AEF7  B3                         PUSHL
  $AEF8  D3                         BYTE_DEREF
  $AEF9  D0                         INC
  $AEFA  D4                         BYTE_POPSTORE
  $AEFB  0C                         LOADL_quick   ; inline operand = 12
  $AEFC  74                         ADD_qimm   ; inline operand = 4
  $AEFD  D3                         BYTE_DEREF
  $AEFE  8C F7 7A                   LOADR_imm2             $7AF7
  $AF01  BB                         ADD
  $AF02  B3                         PUSHL
  $AF03  D3                         BYTE_DEREF
  $AF04  D1                         DEC
  $AF05  D4                         BYTE_POPSTORE
  $AF06  3B                         PUSH_quick   ; inline operand = 11
  $AF07  E9 35 D0 02                CALL_abs_imm1          $D035 (list_sum_field16) {bytecode}, $02
  $AF0B  D8 2C AF                   JUMPF_abs              $AF2C
  $AF0E  0B                         LOADL_quick   ; inline operand = 11
  $AF0F  8F 13                      BYTE_ADD_imm1          +19
  $AF11  D3                         BYTE_DEREF
  $AF12  5F                         LOADR_qimm   ; inline operand = 15
  $AF13  C6                         UCMPLT
  $AF14  D8 1D AF                   JUMPF_abs              $AF1D
  $AF17  0B                         LOADL_quick   ; inline operand = 11
  $AF18  8F 13                      BYTE_ADD_imm1          +19
  $AF1A  B3                         PUSHL
  $AF1B  4F                         LOADL_qimm   ; inline operand = 15
  $AF1C  D4                         BYTE_POPSTORE
 >$AF1D  0B                         LOADL_quick   ; inline operand = 11
  $AF1E  8F 14                      BYTE_ADD_imm1          +20
  $AF20  D3                         BYTE_DEREF
  $AF21  5F                         LOADR_qimm   ; inline operand = 15
  $AF22  C6                         UCMPLT
  $AF23  D8 2C AF                   JUMPF_abs              $AF2C
  $AF26  0B                         LOADL_quick   ; inline operand = 11
  $AF27  8F 14                      BYTE_ADD_imm1          +20
  $AF29  B3                         PUSHL
  $AF2A  4F                         LOADL_qimm   ; inline operand = 15
  $AF2B  D4                         BYTE_POPSTORE
 >$AF2C  41                         LOADL_qimm   ; inline operand = 1
  $AF2D  CF                         RETURN
 >$AF2E  40                         LOADL_qimm   ; inline operand = 0
  $AF2F  CF                         RETURN

; ============================================================
; sub $AF30   (frame_off=-6, body @ $AF35)
; ============================================================
  $AF35  0C                         LOADL_quick   ; inline operand = 12
  $AF36  74                         ADD_qimm   ; inline operand = 4
  $AF37  D3                         BYTE_DEREF
  $AF38  8B 18                      BYTE_LOADR_imm1        +24
  $AF3A  B5                         MULT
  $AF3B  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $AF3E  BB                         ADD
  $AF3F  2B                         STORE_quick   ; inline operand = 11
  $AF40  0B                         LOADL_quick   ; inline operand = 11
  $AF41  8F 16                      BYTE_ADD_imm1          +22
  $AF43  B0                         DEREF
  $AF44  D8 6C AF                   JUMPF_abs              $AF6C
  $AF47  0B                         LOADL_quick   ; inline operand = 11
  $AF48  8F 16                      BYTE_ADD_imm1          +22
  $AF4A  B0                         DEREF
  $AF4B  D8 6C AF                   JUMPF_abs              $AF6C
  $AF4E  0B                         LOADL_quick   ; inline operand = 11
  $AF4F  8F 12                      BYTE_ADD_imm1          +18
  $AF51  D3                         BYTE_DEREF
  $AF52  8B 28                      BYTE_LOADR_imm1        +40
  $AF54  C9                         UCMPGE
  $AF55  D8 6C AF                   JUMPF_abs              $AF6C
  $AF58  0B                         LOADL_quick   ; inline operand = 11
  $AF59  8F 16                      BYTE_ADD_imm1          +22
  $AF5B  B0                         DEREF
  $AF5C  73                         ADD_qimm   ; inline operand = 3
  $AF5D  D3                         BYTE_DEREF
  $AF5E  8B 12                      BYTE_LOADR_imm1        +18
  $AF60  B5                         MULT
  $AF61  8C 16 60                   LOADR_imm2             $6016
  $AF64  BB                         ADD
  $AF65  D3                         BYTE_DEREF
  $AF66  8B 3F                      BYTE_LOADR_imm1        +63
  $AF68  DA                         AND
  $AF69  D8 6D AF                   JUMPF_abs              $AF6D
 >$AF6C  CF                         RETURN
 >$AF6D  3B                         PUSH_quick   ; inline operand = 11
  $AF6E  E9 E1 86 02                CALL_abs_imm1          $86E1 (prefecture_wanderer_count) {native}, $02
  $AF72  8B 23                      BYTE_LOADR_imm1        +35
  $AF74  C6                         UCMPLT
  $AF75  D8 38 B0                   JUMPF_abs              $B038
  $AF78  0C                         LOADL_quick   ; inline operand = 12
  $AF79  8F 11                      BYTE_ADD_imm1          +17
  $AF7B  D3                         BYTE_DEREF
  $AF7C  8B 3F                      BYTE_LOADR_imm1        +63
  $AF7E  DA                         AND
  $AF7F  8B 37                      BYTE_LOADR_imm1        +55
  $AF81  C0                         CMPEQ
  $AF82  D8 38 B0                   JUMPF_abs              $B038
  $AF85  65                         PUSH_qimm   ; inline operand = 5
  $AF86  E9 97 DC 02                CALL_abs_imm1          $DC97 (roll_percent) {bytecode}, $02
  $AF8A  D8 38 B0                   JUMPF_abs              $B038
  $AF8D  61                         PUSH_qimm   ; inline operand = 1
  $AF8E  DE FB FF                   LEAL_far               $FFFB
  $AF91  B3                         PUSHL
  $AF92  0C                         LOADL_quick   ; inline operand = 12
  $AF93  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $AF96  BC                         SUB
  $AF97  8B 12                      BYTE_LOADR_imm1        +18
  $AF99  B8                         UDIV
  $AF9A  8B 18                      BYTE_LOADR_imm1        +24
  $AF9C  B5                         MULT
  $AF9D  8C 17 80                   LOADR_imm2             $8017
  $AFA0  BB                         ADD
  $AFA1  B3                         PUSHL
  $AFA2  8E FB 00                   PUSH_imm2              $00FB
  $AFA5  61                         PUSH_qimm   ; inline operand = 1
  $AFA6  E9 DC F2 0A                CALL_abs_imm1          $F2DC (memcpy_banked) {native}, $0A
  $AFAA  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $AFAD  8C 80 00                   LOADR_imm2             $0080
  $AFB0  DA                         AND
  $AFB1  D8 B8 AF                   JUMPF_abs              $AFB8
  $AFB4  40                         LOADL_qimm   ; inline operand = 0
  $AFB5  D6 B9 AF                   JUMP_abs               $AFB9
 >$AFB8  41                         LOADL_qimm   ; inline operand = 1
 >$AFB9  2A                         STORE_quick   ; inline operand = 10
  $AFBA  AC 15 CF                   CALL_abs               $CF15 (msgbox_de5c) {bytecode}
  $AFBD  0C                         LOADL_quick   ; inline operand = 12
  $AFBE  74                         ADD_qimm   ; inline operand = 4
  $AFBF  D3                         BYTE_DEREF
  $AFC0  D0                         INC
  $AFC1  B3                         PUSHL
  $AFC2  3C                         PUSH_quick   ; inline operand = 12
  $AFC3  E9 B8 D1 02                CALL_abs_imm1          $D1B8 (load_char_record) {bytecode}, $02
  $AFC7  B3                         PUSHL
  $AFC8  8E 19 BD                   PUSH_imm2              $BD19 (msg_s_ofprefecture_has_beenapprehended_by)
  $AFCB  E9 35 CF 06                CALL_abs_imm1          $CF35 (draw_titled_de64) {bytecode}, $06
  $AFCF  8D 21                      BYTE_PUSH_imm1         +33
  $AFD1  3C                         PUSH_quick   ; inline operand = 12
  $AFD2  E9 18 D2 04                CALL_abs_imm1          $D218 (set_officer_type) {bytecode}, $04
  $AFD6  61                         PUSH_qimm   ; inline operand = 1
  $AFD7  61                         PUSH_qimm   ; inline operand = 1
  $AFD8  6C                         PUSH_qimm   ; inline operand = 12
  $AFD9  62                         PUSH_qimm   ; inline operand = 2
  $AFDA  60                         PUSH_qimm   ; inline operand = 0
  $AFDB  8E A5 A7                   PUSH_imm2              $A7A5
  $AFDE  8E F0 00                   PUSH_imm2              $00F0
  $AFE1  62                         PUSH_qimm   ; inline operand = 2
  $AFE2  E9 18 C1 10                CALL_abs_imm1          $C118 (call_in_bank) {native}, $10
  $AFE6  8E F3 00                   PUSH_imm2              $00F3
  $AFE9  8E 24 BA                   PUSH_imm2              $BA24
  $AFEC  8E D8 B7                   PUSH_imm2              $B7D8 (msg_ave_waitedlong_enough_prepare_for)
  $AFEF  68                         PUSH_qimm   ; inline operand = 8
  $AFF0  8D 1C                      BYTE_PUSH_imm1         +28
  $AFF2  6C                         PUSH_qimm   ; inline operand = 12
  $AFF3  62                         PUSH_qimm   ; inline operand = 2
  $AFF4  68                         PUSH_qimm   ; inline operand = 8
  $AFF5  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $AFF9  3C                         PUSH_quick   ; inline operand = 12
  $AFFA  6D                         PUSH_qimm   ; inline operand = 13
  $AFFB  63                         PUSH_qimm   ; inline operand = 3
  $AFFC  8E E1 B3                   PUSH_imm2              $B3E1
  $AFFF  8E F0 00                   PUSH_imm2              $00F0
  $B002  62                         PUSH_qimm   ; inline operand = 2
  $B003  E9 18 C1 0C                CALL_abs_imm1          $C118 (call_in_bank) {native}, $0C
  $B007  8E F3 00                   PUSH_imm2              $00F3
  $B00A  60                         PUSH_qimm   ; inline operand = 0
  $B00B  8E B8 B8                   PUSH_imm2              $B8B8 (msg_s_lost)
  $B00E  66                         PUSH_qimm   ; inline operand = 6
  $B00F  8D 15                      BYTE_PUSH_imm1         +21
  $B011  6D                         PUSH_qimm   ; inline operand = 13
  $B012  68                         PUSH_qimm   ; inline operand = 8
  $B013  68                         PUSH_qimm   ; inline operand = 8
  $B014  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $B018  6E                         PUSH_qimm   ; inline operand = 14
  $B019  69                         PUSH_qimm   ; inline operand = 9
  $B01A  E9 3A C4 04                CALL_abs_imm1          $C43A (set_cursor_xy) {bytecode}, $04
  $B01E  0A                         LOADL_quick   ; inline operand = 10
  $B01F  D2                         LSHIFT1
  $B020  8C 54 BD                   LOADR_imm2             $BD54 (msg_xyou_must_eradicateevil_gao_qiu)
  $B023  BB                         ADD
  $B024  B0                         DEREF
  $B025  B3                         PUSHL
  $B026  8E AB BD                   PUSH_imm2              $BDAB
  $B029  E9 87 C6 04                CALL_abs_imm1          $C687 (draw_format) {bytecode}, $04
  $B02D  8E 42 A8                   PUSH_imm2              $A842
  $B030  8E F0 00                   PUSH_imm2              $00F0
  $B033  62                         PUSH_qimm   ; inline operand = 2
  $B034  E9 18 C1 06                CALL_abs_imm1          $C118 (call_in_bank) {native}, $06
 >$B038  CF                         RETURN

