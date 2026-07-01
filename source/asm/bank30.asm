VM bytecode disassembly
  ROM:          Bandit Kings of Ancient China (USA).nes
  mode:         bulk dump of bank 30
  opcode spec:  vm-opcodes-v2.toml via nobunaga_vm.OPCODE_INFO (execution-validated lengths)
  labels:       0 CPU addresses named

  bank 30: found 122 bytecode-subroutine stubs

; ============================================================
; sub $C190   (frame_off=+0, body @ $C195)
; ============================================================
  $C195  60                         PUSH_qimm   ; inline operand = 0
  $C196  6F                         PUSH_qimm   ; inline operand = 15
  $C197  E9 3F EE 04                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $04
  $C19B  50                         LOADR_qimm   ; inline operand = 0
  $C19C  C1                         CMPNE
  $C19D  CF                         RETURN

; ============================================================
; sub $C19E   (frame_off=+0, body @ $C1A3)
; ============================================================
  $C1A3  60                         PUSH_qimm   ; inline operand = 0
  $C1A4  6F                         PUSH_qimm   ; inline operand = 15
  $C1A5  E9 3F EE 04                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $04
  $C1A9  CF                         RETURN

; ============================================================
; sub $C1AA   (frame_off=+0, body @ $C1AF)
; ============================================================
  $C1AF  0C                         LOADL_quick   ; inline operand = 12
  $C1B0  D3                         BYTE_DEREF
  $C1B1  D9 08 00 2A 00 0D C2 43 00 D6 C1 45 ... SWITCH_noncontig       count=8   ; .table 8 (key,target) + default (noncontiguous); SWITCH 42=>$C20D 67=>$C1D6 69=>$C1F9 72=>$C21F 75=>$C218 77=>$C1ED 82=>$C1E1 87=>$C205 default=>$C1DF
 >$C1D6  0C                         LOADL_quick   ; inline operand = 12
  $C1D7  D0                         INC
  $C1D8  2C                         STORE_quick   ; inline operand = 12
  $C1D9  D3                         BYTE_DEREF
  $C1DA  8F D0                      BYTE_ADD_imm1          -48
  $C1DC  A9 A7 79                   BYTE_STORE_abs         $79A7 (text_color)
 >$C1DF  0C                         LOADL_quick   ; inline operand = 12
  $C1E0  CF                         RETURN
 >$C1E1  0C                         LOADL_quick   ; inline operand = 12
  $C1E2  D0                         INC
  $C1E3  2C                         STORE_quick   ; inline operand = 12
  $C1E4  D3                         BYTE_DEREF
  $C1E5  8F E0                      BYTE_ADD_imm1          -32
  $C1E7  A8 A2 79                   STORE_abs              $79A2 (margin_left)
  $C1EA  D6 DF C1                   JUMP_abs               $C1DF
 >$C1ED  0C                         LOADL_quick   ; inline operand = 12
  $C1EE  D0                         INC
  $C1EF  2C                         STORE_quick   ; inline operand = 12
  $C1F0  D3                         BYTE_DEREF
  $C1F1  8F D0                      BYTE_ADD_imm1          -48
  $C1F3  A9 A6 79                   BYTE_STORE_abs         $79A6 (text_ctrl_m)
  $C1F6  D6 DF C1                   JUMP_abs               $C1DF
 >$C1F9  0C                         LOADL_quick   ; inline operand = 12
  $C1FA  D0                         INC
  $C1FB  2C                         STORE_quick   ; inline operand = 12
  $C1FC  D3                         BYTE_DEREF
  $C1FD  8F E0                      BYTE_ADD_imm1          -32
  $C1FF  A8 A4 79                   STORE_abs              $79A4 (margin_right)
  $C202  D6 DF C1                   JUMP_abs               $C1DF
 >$C205  61                         PUSH_qimm   ; inline operand = 1
  $C206  E9 5A D6 02                CALL_abs_imm1          $D65A (delay_abortable) {bytecode}, $02
  $C20A  D6 DF C1                   JUMP_abs               $C1DF
 >$C20D  60                         PUSH_qimm   ; inline operand = 0
  $C20E  60                         PUSH_qimm   ; inline operand = 0
  $C20F  60                         PUSH_qimm   ; inline operand = 0
  $C210  66                         PUSH_qimm   ; inline operand = 6
  $C211  E9 3F EE 08                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $08
  $C215  D6 DF C1                   JUMP_abs               $C1DF
 >$C218  41                         LOADL_qimm   ; inline operand = 1
 >$C219  A8 C8 79                   STORE_abs              $79C8 (text_wide_flag)
  $C21C  D6 DF C1                   JUMP_abs               $C1DF
 >$C21F  40                         LOADL_qimm   ; inline operand = 0
  $C220  D6 19 C2                   JUMP_abs               $C219

; ============================================================
; sub $C223   (frame_off=-73, body @ $C228)
; ============================================================
  $C228  40                         LOADL_qimm   ; inline operand = 0
  $C229  A8 C8 79                   STORE_abs              $79C8 (text_wide_flag)
  $C22C  DE E0 FF                   LEAL_far               $FFE0
  $C22F  85 BE                      STORE_near             $BE
  $C231  DE C0 FF                   LEAL_far               $FFC0
  $C234  85 BC                      STORE_near             $BC
  $C236  40                         LOADL_qimm   ; inline operand = 0
  $C237  85 B7                      STORE_near             $B7
  $C239  A4 9E 79                   LOADL_abs              $799E (cursor_x)
  $C23C  85 B9                      STORE_near             $B9
 >$C23E  0C                         LOADL_quick   ; inline operand = 12
  $C23F  D3                         BYTE_DEREF
  $C240  A2 BB FF                   BYTE_STORE_far         $FFBB
  $C243  D8 1C C4                   JUMPF_abs              $C41C
  $C246  A0 BB FF                   BYTE_LOADL_far         $FFBB
  $C249  8B 20                      BYTE_LOADR_imm1        +32
  $C24B  C9                         UCMPGE
  $C24C  D8 7E C2                   JUMPF_abs              $C27E
  $C24F  A0 BB FF                   BYTE_LOADL_far         $FFBB
  $C252  8B 7F                      BYTE_LOADR_imm1        +127
  $C254  C7                         UCMPLE
  $C255  D8 7E C2                   JUMPF_abs              $C27E
  $C258  81 BE                      LOADL_near             $BE
  $C25A  D0                         INC
  $C25B  85 BE                      STORE_near             $BE
  $C25D  D1                         DEC
  $C25E  B3                         PUSHL
  $C25F  A0 BB FF                   BYTE_LOADL_far         $FFBB
  $C262  8F E0                      BYTE_ADD_imm1          -32
  $C264  D4                         BYTE_POPSTORE
  $C265  81 BC                      LOADL_near             $BC
  $C267  D0                         INC
  $C268  85 BC                      STORE_near             $BC
  $C26A  D1                         DEC
  $C26B  B3                         PUSHL
  $C26C  A5 A7 79                   BYTE_LOADL_abs         $79A7 (text_color)
  $C26F  56                         LOADR_qimm   ; inline operand = 6
  $C270  BD                         LSHIFT
  $C271  D4                         BYTE_POPSTORE
  $C272  A4 9E 79                   LOADL_abs              $799E (cursor_x)
  $C275  D0                         INC
  $C276  A8 9E 79                   STORE_abs              $799E (cursor_x)
  $C279  81 B7                      LOADL_near             $B7
  $C27B  D0                         INC
  $C27C  85 B7                      STORE_near             $B7
 >$C27E  A0 BB FF                   BYTE_LOADL_far         $FFBB
  $C281  8C A0 00                   LOADR_imm2             $00A0
  $C284  C9                         UCMPGE
  $C285  D8 44 C3                   JUMPF_abs              $C344
  $C288  A0 BB FF                   BYTE_LOADL_far         $FFBB
  $C28B  8C DF 00                   LOADR_imm2             $00DF
  $C28E  C7                         UCMPLE
  $C28F  D8 44 C3                   JUMPF_abs              $C344
  $C292  87 BE                      PUSH_near              $BE
  $C294  A4 C8 79                   LOADL_abs              $79C8 (text_wide_flag)
  $C297  D8 A2 C2                   JUMPF_abs              $C2A2
  $C29A  A0 BB FF                   BYTE_LOADL_far         $FFBB
  $C29D  8F C0                      BYTE_ADD_imm1          -64
  $C29F  D6 A5 C2                   JUMP_abs               $C2A5
 >$C2A2  A0 BB FF                   BYTE_LOADL_far         $FFBB
 >$C2A5  D4                         BYTE_POPSTORE
  $C2A6  87 BC                      PUSH_near              $BC
  $C2A8  A5 A7 79                   BYTE_LOADL_abs         $79A7 (text_color)
  $C2AB  56                         LOADR_qimm   ; inline operand = 6
  $C2AC  BD                         LSHIFT
  $C2AD  D4                         BYTE_POPSTORE
  $C2AE  0C                         LOADL_quick   ; inline operand = 12
  $C2AF  D0                         INC
  $C2B0  D3                         BYTE_DEREF
  $C2B1  8C DE 00                   LOADR_imm2             $00DE
  $C2B4  C0                         CMPEQ
  $C2B5  D8 03 C3                   JUMPF_abs              $C303
  $C2B8  81 BE                      LOADL_near             $BE
  $C2BA  D3                         BYTE_DEREF
  $C2BB  8C 8A 00                   LOADR_imm2             $008A
  $C2BE  C6                         UCMPLT
  $C2BF  D8 CC C2                   JUMPF_abs              $C2CC
  $C2C2  87 BE                      PUSH_near              $BE
  $C2C4  81 BE                      LOADL_near             $BE
  $C2C6  D3                         BYTE_DEREF
  $C2C7  8F 8A                      BYTE_ADD_imm1          -118
  $C2C9  D6 23 C3                   JUMP_abs               $C323
 >$C2CC  81 BE                      LOADL_near             $BE
  $C2CE  D3                         BYTE_DEREF
  $C2CF  8C 8F 00                   LOADR_imm2             $008F
  $C2D2  C6                         UCMPLT
  $C2D3  D8 E0 C2                   JUMPF_abs              $C2E0
  $C2D6  87 BE                      PUSH_near              $BE
  $C2D8  81 BE                      LOADL_near             $BE
  $C2DA  D3                         BYTE_DEREF
  $C2DB  8F 85                      BYTE_ADD_imm1          -123
  $C2DD  D6 23 C3                   JUMP_abs               $C323
 >$C2E0  81 BE                      LOADL_near             $BE
  $C2E2  D3                         BYTE_DEREF
  $C2E3  8C CA 00                   LOADR_imm2             $00CA
  $C2E6  C6                         UCMPLT
  $C2E7  D8 F5 C2                   JUMPF_abs              $C2F5
  $C2EA  87 BE                      PUSH_near              $BE
  $C2EC  81 BE                      LOADL_near             $BE
  $C2EE  D3                         BYTE_DEREF
  $C2EF  90 63 FF                   ADD_imm2               $FF63
  $C2F2  D6 23 C3                   JUMP_abs               $C323
 >$C2F5  87 BE                      PUSH_near              $BE
  $C2F7  81 BE                      LOADL_near             $BE
  $C2F9  D3                         BYTE_DEREF
  $C2FA  90 5E FF                   ADD_imm2               $FF5E
  $C2FD  D6 23 C3                   JUMP_abs               $C323
  $C300  D6 24 C3                   JUMP_abs               $C324
 >$C303  0C                         LOADL_quick   ; inline operand = 12
  $C304  D0                         INC
  $C305  D3                         BYTE_DEREF
  $C306  8C DF 00                   LOADR_imm2             $00DF
  $C309  C0                         CMPEQ
  $C30A  D8 2E C3                   JUMPF_abs              $C32E
  $C30D  87 BE                      PUSH_near              $BE
  $C30F  A4 C8 79                   LOADL_abs              $79C8 (text_wide_flag)
  $C312  D8 1A C3                   JUMPF_abs              $C31A
  $C315  89 76                      BYTE_LOADL_imm1        +118
  $C317  D6 1D C3                   JUMP_abs               $C31D
 >$C31A  8A 9D 00                   LOADL_imm2             $009D
 >$C31D  B3                         PUSHL
  $C31E  81 BE                      LOADL_near             $BE
  $C320  D3                         BYTE_DEREF
  $C321  B4                         POPR
  $C322  BC                         SUB
 >$C323  D4                         BYTE_POPSTORE
 >$C324  87 BC                      PUSH_near              $BC
  $C326  81 BC                      LOADL_near             $BC
  $C328  D3                         BYTE_DEREF
  $C329  D0                         INC
  $C32A  D4                         BYTE_POPSTORE
  $C32B  0C                         LOADL_quick   ; inline operand = 12
  $C32C  D0                         INC
  $C32D  2C                         STORE_quick   ; inline operand = 12
 >$C32E  81 BE                      LOADL_near             $BE
  $C330  D0                         INC
  $C331  85 BE                      STORE_near             $BE
  $C333  81 BC                      LOADL_near             $BC
  $C335  D0                         INC
  $C336  85 BC                      STORE_near             $BC
  $C338  A4 9E 79                   LOADL_abs              $799E (cursor_x)
  $C33B  D0                         INC
  $C33C  A8 9E 79                   STORE_abs              $799E (cursor_x)
  $C33F  81 B7                      LOADL_near             $B7
  $C341  D0                         INC
  $C342  85 B7                      STORE_near             $B7
 >$C344  A0 BB FF                   BYTE_LOADL_far         $FFBB
  $C347  5A                         LOADR_qimm   ; inline operand = 10
  $C348  C0                         CMPEQ
  $C349  D7 5E C3                   JUMPT_abs              $C35E
  $C34C  81 B7                      LOADL_near             $B7
  $C34E  8B 1F                      BYTE_LOADR_imm1        +31
  $C350  C4                         SCMPGT
  $C351  D7 5E C3                   JUMPT_abs              $C35E
  $C354  A4 9E 79                   LOADL_abs              $799E (cursor_x)
  $C357  A6 A4 79                   LOADR_abs              $79A4 (margin_right)
  $C35A  C8                         UCMPGT
  $C35B  D8 97 C3                   JUMPF_abs              $C397
 >$C35E  81 B7                      LOADL_near             $B7
  $C360  D8 7B C3                   JUMPF_abs              $C37B
  $C363  8E FF 00                   PUSH_imm2              $00FF
  $C366  DE C0 FF                   LEAL_far               $FFC0
  $C369  B3                         PUSHL
  $C36A  DE E0 FF                   LEAL_far               $FFE0
  $C36D  B3                         PUSHL
  $C36E  61                         PUSH_qimm   ; inline operand = 1
  $C36F  87 B7                      PUSH_near              $B7
  $C371  AA A0 79                   PUSH_abs               $79A0 (cursor_y)
  $C374  87 B9                      PUSH_near              $B9
  $C376  68                         PUSH_qimm   ; inline operand = 8
  $C377  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
 >$C37B  A4 A2 79                   LOADL_abs              $79A2 (margin_left)
  $C37E  A8 9E 79                   STORE_abs              $799E (cursor_x)
  $C381  85 B9                      STORE_near             $B9
  $C383  A4 A0 79                   LOADL_abs              $79A0 (cursor_y)
  $C386  D0                         INC
  $C387  A8 A0 79                   STORE_abs              $79A0 (cursor_y)
  $C38A  DE E0 FF                   LEAL_far               $FFE0
  $C38D  85 BE                      STORE_near             $BE
  $C38F  DE C0 FF                   LEAL_far               $FFC0
  $C392  85 BC                      STORE_near             $BC
  $C394  40                         LOADL_qimm   ; inline operand = 0
  $C395  85 B7                      STORE_near             $B7
 >$C397  A0 BB FF                   BYTE_LOADL_far         $FFBB
  $C39A  8B 1B                      BYTE_LOADR_imm1        +27
  $C39C  C0                         CMPEQ
  $C39D  D8 F5 C3                   JUMPF_abs              $C3F5
  $C3A0  81 B7                      LOADL_near             $B7
  $C3A2  D8 CF C3                   JUMPF_abs              $C3CF
  $C3A5  8E FF 00                   PUSH_imm2              $00FF
  $C3A8  DE C0 FF                   LEAL_far               $FFC0
  $C3AB  B3                         PUSHL
  $C3AC  DE E0 FF                   LEAL_far               $FFE0
  $C3AF  B3                         PUSHL
  $C3B0  61                         PUSH_qimm   ; inline operand = 1
  $C3B1  87 B7                      PUSH_near              $B7
  $C3B3  AA A0 79                   PUSH_abs               $79A0 (cursor_y)
  $C3B6  87 B9                      PUSH_near              $B9
  $C3B8  68                         PUSH_qimm   ; inline operand = 8
  $C3B9  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $C3BD  A4 9E 79                   LOADL_abs              $799E (cursor_x)
  $C3C0  85 B9                      STORE_near             $B9
  $C3C2  DE E0 FF                   LEAL_far               $FFE0
  $C3C5  85 BE                      STORE_near             $BE
  $C3C7  DE C0 FF                   LEAL_far               $FFC0
  $C3CA  85 BC                      STORE_near             $BC
  $C3CC  40                         LOADL_qimm   ; inline operand = 0
  $C3CD  85 B7                      STORE_near             $B7
 >$C3CF  0C                         LOADL_quick   ; inline operand = 12
  $C3D0  D0                         INC
  $C3D1  2C                         STORE_quick   ; inline operand = 12
  $C3D2  0C                         LOADL_quick   ; inline operand = 12
  $C3D3  D3                         BYTE_DEREF
  $C3D4  D9 02 00 3D 00 E1 C3 54 00 FB C3 13 ... SWITCH_noncontig       count=2   ; .table 2 (key,target) + default (noncontiguous); SWITCH 61=>$C3E1 84=>$C3FB default=>$C413
 >$C3E1  0C                         LOADL_quick   ; inline operand = 12
  $C3E2  D0                         INC
  $C3E3  2C                         STORE_quick   ; inline operand = 12
  $C3E4  D3                         BYTE_DEREF
  $C3E5  8F E0                      BYTE_ADD_imm1          -32
  $C3E7  A8 A0 79                   STORE_abs              $79A0 (cursor_y)
  $C3EA  0C                         LOADL_quick   ; inline operand = 12
  $C3EB  D0                         INC
  $C3EC  2C                         STORE_quick   ; inline operand = 12
  $C3ED  D3                         BYTE_DEREF
  $C3EE  8F E0                      BYTE_ADD_imm1          -32
  $C3F0  A8 9E 79                   STORE_abs              $799E (cursor_x)
  $C3F3  85 B9                      STORE_near             $B9
 >$C3F5  0C                         LOADL_quick   ; inline operand = 12
  $C3F6  D0                         INC
  $C3F7  2C                         STORE_quick   ; inline operand = 12
  $C3F8  D6 3E C2                   JUMP_abs               $C23E
 >$C3FB  60                         PUSH_qimm   ; inline operand = 0
  $C3FC  60                         PUSH_qimm   ; inline operand = 0
  $C3FD  61                         PUSH_qimm   ; inline operand = 1
  $C3FE  89 1E                      BYTE_LOADL_imm1        +30
  $C400  A6 9E 79                   LOADR_abs              $799E (cursor_x)
  $C403  BC                         SUB
  $C404  B3                         PUSHL
  $C405  AA A0 79                   PUSH_abs               $79A0 (cursor_y)
  $C408  AA 9E 79                   PUSH_abs               $799E (cursor_x)
  $C40B  67                         PUSH_qimm   ; inline operand = 7
  $C40C  E9 3F EE 0E                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0E
  $C410  D6 F5 C3                   JUMP_abs               $C3F5
 >$C413  3C                         PUSH_quick   ; inline operand = 12
  $C414  E9 AA C1 02                CALL_abs_imm1          $C1AA (parse_text_ctrl) {bytecode}, $02
  $C418  2C                         STORE_quick   ; inline operand = 12
  $C419  D6 F5 C3                   JUMP_abs               $C3F5
 >$C41C  81 B7                      LOADL_near             $B7
  $C41E  D8 39 C4                   JUMPF_abs              $C439
  $C421  8E FF 00                   PUSH_imm2              $00FF
  $C424  DE C0 FF                   LEAL_far               $FFC0
  $C427  B3                         PUSHL
  $C428  DE E0 FF                   LEAL_far               $FFE0
  $C42B  B3                         PUSHL
  $C42C  61                         PUSH_qimm   ; inline operand = 1
  $C42D  87 B7                      PUSH_near              $B7
  $C42F  AA A0 79                   PUSH_abs               $79A0 (cursor_y)
  $C432  87 B9                      PUSH_near              $B9
  $C434  68                         PUSH_qimm   ; inline operand = 8
  $C435  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
 >$C439  CF                         RETURN

; ============================================================
; sub $C43A   (frame_off=+0, body @ $C43F)
; ============================================================
  $C43F  0C                         LOADL_quick   ; inline operand = 12
  $C440  A8 9E 79                   STORE_abs              $799E (cursor_x)
  $C443  0D                         LOADL_quick   ; inline operand = 13
  $C444  A8 A0 79                   STORE_abs              $79A0 (cursor_y)
  $C447  CF                         RETURN

; ============================================================
; sub $C448   (frame_off=-2, body @ $C44D)
; ============================================================
  $C44D  A0 0B 00                   BYTE_LOADL_far         $000B
  $C450  A2 FE FF                   BYTE_STORE_far         $FFFE
  $C453  40                         LOADL_qimm   ; inline operand = 0
  $C454  A2 FF FF                   BYTE_STORE_far         $FFFF
  $C457  DE FE FF                   LEAL_far               $FFFE
  $C45A  B3                         PUSHL
  $C45B  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
  $C45F  A0 0B 00                   BYTE_LOADL_far         $000B
  $C462  CF                         RETURN

; ============================================================
; sub $C463   (frame_off=-4, body @ $C468)
; ============================================================
  $C468  40                         LOADL_qimm   ; inline operand = 0
  $C469  2B                         STORE_quick   ; inline operand = 11
  $C46A  D6 78 C4                   JUMP_abs               $C478
 >$C46D  0B                         LOADL_quick   ; inline operand = 11
  $C46E  5A                         LOADR_qimm   ; inline operand = 10
  $C46F  B5                         MULT
  $C470  1A                         LOADR_quick   ; inline operand = 10
  $C471  BB                         ADD
  $C472  2B                         STORE_quick   ; inline operand = 11
  $C473  0C                         LOADL_quick   ; inline operand = 12
  $C474  B3                         PUSHL
  $C475  B0                         DEREF
  $C476  D0                         INC
  $C477  B1                         POPSTORE
 >$C478  0C                         LOADL_quick   ; inline operand = 12
  $C479  B0                         DEREF
  $C47A  D3                         BYTE_DEREF
  $C47B  8F D0                      BYTE_ADD_imm1          -48
  $C47D  2A                         STORE_quick   ; inline operand = 10
  $C47E  5A                         LOADR_qimm   ; inline operand = 10
  $C47F  C6                         UCMPLT
  $C480  D7 6D C4                   JUMPT_abs              $C46D
  $C483  0B                         LOADL_quick   ; inline operand = 11
  $C484  CF                         RETURN

; ============================================================
; sub $C485   (frame_off=-2, body @ $C48A)
; ============================================================
  $C48A  B7 0C                      LONG                   $0C
  $C48C  0D                         LOADL_quick   ; inline operand = 13
  $C48D  00                         LOADL_quick   ; inline operand = 0
  $C48E  B7 19 0A 00 00 00          LONG                   $19 $0A $00 $00 $00
  $C494  B7 08                      LONG                   $08
  $C496  D8 B1 C4                   JUMPF_abs              $C4B1
  $C499  0C                         LOADL_quick   ; inline operand = 12
  $C49A  B3                         PUSHL
  $C49B  B0                         DEREF
  $C49C  D0                         INC
  $C49D  B1                         POPSTORE
  $C49E  D1                         DEC
  $C49F  B3                         PUSHL
  $C4A0  B7 0C                      LONG                   $0C
  $C4A2  0D                         LOADL_quick   ; inline operand = 13
  $C4A3  00                         LOADL_quick   ; inline operand = 0
  $C4A4  B7 19 30 00 00 00          LONG                   $19 $30 $00 $00 $00
  $C4AA  B7 03                      LONG                   $03
  $C4AC  B7 27                      LONG                   $27
  $C4AE  D4                         BYTE_POPSTORE
  $C4AF  41                         LOADL_qimm   ; inline operand = 1
  $C4B0  CF                         RETURN
 >$C4B1  B7 0C                      LONG                   $0C
  $C4B3  0D                         LOADL_quick   ; inline operand = 13
  $C4B4  00                         LOADL_quick   ; inline operand = 0
  $C4B5  B7 19 0A 00 00 00          LONG                   $19 $0A $00 $00 $00
  $C4BB  B7 02                      LONG                   $02
  $C4BD  B7 14                      LONG                   $14
  $C4BF  3C                         PUSH_quick   ; inline operand = 12
  $C4C0  E9 85 C4 06                CALL_abs_imm1          $C485 (format_uint32) {bytecode}, $06
  $C4C4  2B                         STORE_quick   ; inline operand = 11
  $C4C5  B7 0C                      LONG                   $0C
  $C4C7  0D                         LOADL_quick   ; inline operand = 13
  $C4C8  00                         LOADL_quick   ; inline operand = 0
  $C4C9  B7 19 0A 00 00 00          LONG                   $19 $0A $00 $00 $00
  $C4CF  B7 1E                      LONG                   $1E
  $C4D1  B7 14                      LONG                   $14
  $C4D3  3C                         PUSH_quick   ; inline operand = 12
  $C4D4  E9 85 C4 06                CALL_abs_imm1          $C485 (format_uint32) {bytecode}, $06
  $C4D8  0B                         LOADL_quick   ; inline operand = 11
  $C4D9  D0                         INC
  $C4DA  CF                         RETURN

; ============================================================
; sub $C4DB   (frame_off=-177, body @ $C4E0)
; ============================================================
  $C4E0  DE 4F FF                   LEAL_far               $FF4F
  $C4E3  85 E5                      STORE_near             $E5
  $C4E5  0C                         LOADL_quick   ; inline operand = 12
  $C4E6  85 FD                      STORE_near             $FD
  $C4E8  D6 F6 C4                   JUMP_abs               $C4F6
 >$C4EB  81 E5                      LOADL_near             $E5
  $C4ED  D0                         INC
  $C4EE  85 E5                      STORE_near             $E5
  $C4F0  D1                         DEC
  $C4F1  B3                         PUSHL
  $C4F2  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $C4F5  D4                         BYTE_POPSTORE
 >$C4F6  81 FD                      LOADL_near             $FD
  $C4F8  D0                         INC
  $C4F9  85 FD                      STORE_near             $FD
  $C4FB  D1                         DEC
  $C4FC  D3                         BYTE_DEREF
  $C4FD  A2 FF FF                   BYTE_STORE_far         $FFFF
  $C500  D8 7B C6                   JUMPF_abs              $C67B
  $C503  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $C506  8B 25                      BYTE_LOADR_imm1        +37
  $C508  C0                         CMPEQ
  $C509  D8 EB C4                   JUMPF_abs              $C4EB
  $C50C  DE F3 FF                   LEAL_far               $FFF3
  $C50F  85 F1                      STORE_near             $F1
  $C511  46                         LOADL_qimm   ; inline operand = 6
  $C512  85 E7                      STORE_near             $E7
  $C514  40                         LOADL_qimm   ; inline operand = 0
  $C515  85 EB                      STORE_near             $EB
  $C517  85 EF                      STORE_near             $EF
  $C519  85 ED                      STORE_near             $ED
  $C51B  81 FD                      LOADL_near             $FD
  $C51D  D3                         BYTE_DEREF
  $C51E  8B 2D                      BYTE_LOADR_imm1        +45
  $C520  C0                         CMPEQ
  $C521  D8 2C C5                   JUMPF_abs              $C52C
  $C524  81 FD                      LOADL_near             $FD
  $C526  D0                         INC
  $C527  85 FD                      STORE_near             $FD
  $C529  41                         LOADL_qimm   ; inline operand = 1
  $C52A  85 EB                      STORE_near             $EB
 >$C52C  81 FD                      LOADL_near             $FD
  $C52E  D3                         BYTE_DEREF
  $C52F  A2 FF FF                   BYTE_STORE_far         $FFFF
  $C532  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $C535  B3                         PUSHL
  $C536  89 30                      BYTE_LOADL_imm1        +48
  $C538  B4                         POPR
  $C539  C3                         SCMPLE
  $C53A  D8 51 C5                   JUMPF_abs              $C551
  $C53D  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $C540  8B 39                      BYTE_LOADR_imm1        +57
  $C542  C3                         SCMPLE
  $C543  D8 51 C5                   JUMPF_abs              $C551
  $C546  DE FD FF                   LEAL_far               $FFFD
  $C549  B3                         PUSHL
  $C54A  E9 63 C4 02                CALL_abs_imm1          $C463 (parse_uint) {bytecode}, $02
  $C54E  D6 52 C5                   JUMP_abs               $C552
 >$C551  40                         LOADL_qimm   ; inline operand = 0
 >$C552  85 E9                      STORE_near             $E9
  $C554  81 FD                      LOADL_near             $FD
  $C556  D0                         INC
  $C557  85 FD                      STORE_near             $FD
  $C559  D1                         DEC
  $C55A  D3                         BYTE_DEREF
  $C55B  A2 FF FF                   BYTE_STORE_far         $FFFF
  $C55E  8B 2E                      BYTE_LOADR_imm1        +46
  $C560  C0                         CMPEQ
  $C561  D8 7B C5                   JUMPF_abs              $C57B
  $C564  DE FD FF                   LEAL_far               $FFFD
  $C567  B3                         PUSHL
  $C568  E9 63 C4 02                CALL_abs_imm1          $C463 (parse_uint) {bytecode}, $02
  $C56C  85 E7                      STORE_near             $E7
  $C56E  41                         LOADL_qimm   ; inline operand = 1
  $C56F  85 EF                      STORE_near             $EF
  $C571  81 FD                      LOADL_near             $FD
  $C573  D0                         INC
  $C574  85 FD                      STORE_near             $FD
  $C576  D1                         DEC
  $C577  D3                         BYTE_DEREF
  $C578  A2 FF FF                   BYTE_STORE_far         $FFFF
 >$C57B  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $C57E  B3                         PUSHL
  $C57F  E9 FD DD 02                CALL_abs_imm1          $DDFD {native}, $02
  $C583  8B 4C                      BYTE_LOADR_imm1        +76
  $C585  C0                         CMPEQ
  $C586  D8 96 C5                   JUMPF_abs              $C596
  $C589  41                         LOADL_qimm   ; inline operand = 1
  $C58A  85 ED                      STORE_near             $ED
  $C58C  81 FD                      LOADL_near             $FD
  $C58E  D0                         INC
  $C58F  85 FD                      STORE_near             $FD
  $C591  D1                         DEC
  $C592  D3                         BYTE_DEREF
  $C593  A2 FF FF                   BYTE_STORE_far         $FFFF
 >$C596  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $C599  B3                         PUSHL
  $C59A  E9 FD DD 02                CALL_abs_imm1          $DDFD {native}, $02
  $C59E  D9 04 00 00 00 7A C6 43 00 F4 C5 44 ... SWITCH_noncontig       count=4   ; .table 4 (key,target) + default (noncontiguous); SWITCH 0=>$C67A 67=>$C5F4 68=>$C5B3 83=>$C5DD default=>$C4EB
 >$C5B3  81 ED                      LOADL_near             $ED
  $C5B5  D8 D2 C5                   JUMPF_abs              $C5D2
  $C5B8  0D                         LOADL_quick   ; inline operand = 13
  $C5B9  72                         ADD_qimm   ; inline operand = 2
  $C5BA  2D                         STORE_quick   ; inline operand = 13
  $C5BB  8F FE                      BYTE_ADD_imm1          -2
  $C5BD  B7 16                      LONG                   $16
 >$C5BF  B7 14                      LONG                   $14
  $C5C1  DE F1 FF                   LEAL_far               $FFF1
  $C5C4  B3                         PUSHL
  $C5C5  E9 85 C4 06                CALL_abs_imm1          $C485 (format_uint32) {bytecode}, $06
  $C5C9  CD                         SWAP
  $C5CA  81 E9                      LOADL_near             $E9
  $C5CC  BC                         SUB
  $C5CD  85 E9                      STORE_near             $E9
  $C5CF  D6 07 C6                   JUMP_abs               $C607
 >$C5D2  0D                         LOADL_quick   ; inline operand = 13
  $C5D3  72                         ADD_qimm   ; inline operand = 2
  $C5D4  2D                         STORE_quick   ; inline operand = 13
  $C5D5  8F FE                      BYTE_ADD_imm1          -2
  $C5D7  B0                         DEREF
  $C5D8  B7 25                      LONG                   $25
  $C5DA  D6 BF C5                   JUMP_abs               $C5BF
 >$C5DD  0D                         LOADL_quick   ; inline operand = 13
  $C5DE  72                         ADD_qimm   ; inline operand = 2
  $C5DF  2D                         STORE_quick   ; inline operand = 13
  $C5E0  8F FE                      BYTE_ADD_imm1          -2
  $C5E2  B0                         DEREF
  $C5E3  85 F1                      STORE_near             $F1
  $C5E5  87 F1                      PUSH_near              $F1
  $C5E7  E9 DA DD 02                CALL_abs_imm1          $DDDA {native}, $02
  $C5EB  CD                         SWAP
  $C5EC  81 E9                      LOADL_near             $E9
  $C5EE  BC                         SUB
  $C5EF  85 E9                      STORE_near             $E9
  $C5F1  D6 13 C6                   JUMP_abs               $C613
 >$C5F4  81 E9                      LOADL_near             $E9
  $C5F6  D1                         DEC
  $C5F7  85 E9                      STORE_near             $E9
  $C5F9  81 F1                      LOADL_near             $F1
  $C5FB  D0                         INC
  $C5FC  85 F1                      STORE_near             $F1
  $C5FE  D1                         DEC
  $C5FF  B3                         PUSHL
  $C600  0D                         LOADL_quick   ; inline operand = 13
  $C601  72                         ADD_qimm   ; inline operand = 2
  $C602  2D                         STORE_quick   ; inline operand = 13
  $C603  8F FE                      BYTE_ADD_imm1          -2
  $C605  B0                         DEREF
  $C606  D4                         BYTE_POPSTORE
 >$C607  87 F1                      PUSH_near              $F1
  $C609  40                         LOADL_qimm   ; inline operand = 0
  $C60A  D4                         BYTE_POPSTORE
  $C60B  DE F3 FF                   LEAL_far               $FFF3
  $C60E  85 F1                      STORE_near             $F1
  $C610  40                         LOADL_qimm   ; inline operand = 0
  $C611  85 EF                      STORE_near             $EF
 >$C613  81 EB                      LOADL_near             $EB
  $C615  D7 30 C6                   JUMPT_abs              $C630
 >$C618  81 E9                      LOADL_near             $E9
  $C61A  D1                         DEC
  $C61B  85 E9                      STORE_near             $E9
  $C61D  D0                         INC
  $C61E  50                         LOADR_qimm   ; inline operand = 0
  $C61F  C4                         SCMPGT
  $C620  D8 30 C6                   JUMPF_abs              $C630
  $C623  81 E5                      LOADL_near             $E5
  $C625  D0                         INC
  $C626  85 E5                      STORE_near             $E5
  $C628  D1                         DEC
  $C629  B3                         PUSHL
  $C62A  89 20                      BYTE_LOADL_imm1        +32
  $C62C  D4                         BYTE_POPSTORE
  $C62D  D6 18 C6                   JUMP_abs               $C618
 >$C630  81 F1                      LOADL_near             $F1
  $C632  D3                         BYTE_DEREF
  $C633  D8 5A C6                   JUMPF_abs              $C65A
  $C636  81 EF                      LOADL_near             $EF
  $C638  D8 42 C6                   JUMPF_abs              $C642
  $C63B  81 E7                      LOADL_near             $E7
  $C63D  50                         LOADR_qimm   ; inline operand = 0
  $C63E  C4                         SCMPGT
  $C63F  D8 52 C6                   JUMPF_abs              $C652
 >$C642  81 E5                      LOADL_near             $E5
  $C644  D0                         INC
  $C645  85 E5                      STORE_near             $E5
  $C647  D1                         DEC
  $C648  B3                         PUSHL
  $C649  81 F1                      LOADL_near             $F1
  $C64B  D3                         BYTE_DEREF
  $C64C  D4                         BYTE_POPSTORE
  $C64D  81 E7                      LOADL_near             $E7
  $C64F  D1                         DEC
  $C650  85 E7                      STORE_near             $E7
 >$C652  81 F1                      LOADL_near             $F1
  $C654  D0                         INC
  $C655  85 F1                      STORE_near             $F1
  $C657  D6 30 C6                   JUMP_abs               $C630
 >$C65A  81 EB                      LOADL_near             $EB
  $C65C  D8 F6 C4                   JUMPF_abs              $C4F6
 >$C65F  81 E9                      LOADL_near             $E9
  $C661  D1                         DEC
  $C662  85 E9                      STORE_near             $E9
  $C664  D0                         INC
  $C665  50                         LOADR_qimm   ; inline operand = 0
  $C666  C4                         SCMPGT
  $C667  D8 F6 C4                   JUMPF_abs              $C4F6
  $C66A  81 E5                      LOADL_near             $E5
  $C66C  D0                         INC
  $C66D  85 E5                      STORE_near             $E5
  $C66F  D1                         DEC
  $C670  B3                         PUSHL
  $C671  89 20                      BYTE_LOADL_imm1        +32
  $C673  D4                         BYTE_POPSTORE
  $C674  D6 5F C6                   JUMP_abs               $C65F
  $C677  D6 F6 C4                   JUMP_abs               $C4F6
 >$C67A  CF                         RETURN
 >$C67B  87 E5                      PUSH_near              $E5
  $C67D  40                         LOADL_qimm   ; inline operand = 0
  $C67E  D4                         BYTE_POPSTORE
  $C67F  DE 4F FF                   LEAL_far               $FF4F
  $C682  B3                         PUSHL
  $C683  0E                         LOADL_quick   ; inline operand = 14
  $C684  EA 02                      CALLPTR_imm1           $02
  $C686  CF                         RETURN

; ============================================================
; sub $C687   (frame_off=-2, body @ $C68C)
; ============================================================
  $C68C  DE 0D 00                   LEAL_far               $000D
  $C68F  2B                         STORE_quick   ; inline operand = 11
  $C690  8E 23 C2                   PUSH_imm2              $C223 (render_text)
  $C693  3B                         PUSH_quick   ; inline operand = 11
  $C694  3C                         PUSH_quick   ; inline operand = 12
  $C695  E9 DB C4 06                CALL_abs_imm1          $C4DB (format_string) {bytecode}, $06
  $C699  CF                         RETURN

; ============================================================
; sub $C69A   (frame_off=+0, body @ $C69F)
; ============================================================
  $C69F  8E 14 DE                   PUSH_imm2              $DE14
  $C6A2  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
  $C6A6  CF                         RETURN

; ============================================================
; sub $C6A7   (frame_off=+0, body @ $C6AC)
; ============================================================
  $C6AC  3C                         PUSH_quick   ; inline operand = 12
  $C6AD  8E 18 DE                   PUSH_imm2              $DE18
  $C6B0  E9 87 C6 04                CALL_abs_imm1          $C687 (draw_format) {bytecode}, $04
  $C6B4  CF                         RETURN

; ============================================================
; sub $C6B5   (frame_off=+0, body @ $C6BA)
; ============================================================
  $C6BA  A4 9E 79                   LOADL_abs              $799E (cursor_x)
  $C6BD  50                         LOADR_qimm   ; inline operand = 0
  $C6BE  C2                         SCMPLT
  $C6BF  D8 C6 C6                   JUMPF_abs              $C6C6
  $C6C2  40                         LOADL_qimm   ; inline operand = 0
  $C6C3  D6 D7 C6                   JUMP_abs               $C6D7
 >$C6C6  A4 9E 79                   LOADL_abs              $799E (cursor_x)
  $C6C9  8B 3F                      BYTE_LOADR_imm1        +63
  $C6CB  C4                         SCMPGT
  $C6CC  D8 D4 C6                   JUMPF_abs              $C6D4
  $C6CF  89 3F                      BYTE_LOADL_imm1        +63
  $C6D1  D6 D7 C6                   JUMP_abs               $C6D7
 >$C6D4  A4 9E 79                   LOADL_abs              $799E (cursor_x)
 >$C6D7  A8 9E 79                   STORE_abs              $799E (cursor_x)
  $C6DA  A4 A0 79                   LOADL_abs              $79A0 (cursor_y)
  $C6DD  50                         LOADR_qimm   ; inline operand = 0
  $C6DE  C2                         SCMPLT
  $C6DF  D8 E6 C6                   JUMPF_abs              $C6E6
  $C6E2  40                         LOADL_qimm   ; inline operand = 0
  $C6E3  D6 F7 C6                   JUMP_abs               $C6F7
 >$C6E6  A4 A0 79                   LOADL_abs              $79A0 (cursor_y)
  $C6E9  8B 1D                      BYTE_LOADR_imm1        +29
  $C6EB  C4                         SCMPGT
  $C6EC  D8 F4 C6                   JUMPF_abs              $C6F4
  $C6EF  89 1D                      BYTE_LOADL_imm1        +29
  $C6F1  D6 F7 C6                   JUMP_abs               $C6F7
 >$C6F4  A4 A0 79                   LOADL_abs              $79A0 (cursor_y)
 >$C6F7  A8 A0 79                   STORE_abs              $79A0 (cursor_y)
  $C6FA  CF                         RETURN

; ============================================================
; sub $C6FB   (frame_off=+0, body @ $C700)
; ============================================================
  $C700  0C                         LOADL_quick   ; inline operand = 12
  $C701  50                         LOADR_qimm   ; inline operand = 0
  $C702  C5                         SCMPGE
  $C703  D8 0A C7                   JUMPF_abs              $C70A
  $C706  0C                         LOADL_quick   ; inline operand = 12
  $C707  A8 9E 79                   STORE_abs              $799E (cursor_x)
 >$C70A  0D                         LOADL_quick   ; inline operand = 13
  $C70B  50                         LOADR_qimm   ; inline operand = 0
  $C70C  C5                         SCMPGE
  $C70D  D8 14 C7                   JUMPF_abs              $C714
  $C710  0D                         LOADL_quick   ; inline operand = 13
  $C711  A8 A0 79                   STORE_abs              $79A0 (cursor_y)
 >$C714  AC B5 C6                   CALL_abs               $C6B5 (clamp_cursor) {bytecode}
  $C717  CF                         RETURN

; ============================================================
; sub $C718   (frame_off=+0, body @ $C71D)
; ============================================================
  $C71D  0C                         LOADL_quick   ; inline operand = 12
  $C71E  A8 9E 79                   STORE_abs              $799E (cursor_x)
  $C721  AC B5 C6                   CALL_abs               $C6B5 (clamp_cursor) {bytecode}
  $C724  CF                         RETURN

; ============================================================
; sub $C725   (frame_off=+0, body @ $C72A)
; ============================================================
  $C72A  0C                         LOADL_quick   ; inline operand = 12
  $C72B  D2                         LSHIFT1
  $C72C  A8 A0 79                   STORE_abs              $79A0 (cursor_y)
  $C72F  AC B5 C6                   CALL_abs               $C6B5 (clamp_cursor) {bytecode}
  $C732  CF                         RETURN

; ============================================================
; sub $C733   (frame_off=+0, body @ $C738)
; ============================================================
  $C738  0C                         LOADL_quick   ; inline operand = 12
  $C739  53                         LOADR_qimm   ; inline operand = 3
  $C73A  C7                         UCMPLE
  $C73B  D8 42 C7                   JUMPF_abs              $C742
  $C73E  0C                         LOADL_quick   ; inline operand = 12
  $C73F  A9 A7 79                   BYTE_STORE_abs         $79A7 (text_color)
 >$C742  CF                         RETURN

; ============================================================
; sub $C743   (frame_off=+0, body @ $C748)
; ============================================================
  $C748  A4 9E 79                   LOADL_abs              $799E (cursor_x)
  $C74B  CF                         RETURN

; ============================================================
; sub $C74C   (frame_off=+0, body @ $C751)
; ============================================================
  $C751  A4 A0 79                   LOADL_abs              $79A0 (cursor_y)
  $C754  CF                         RETURN

; ============================================================
; sub $C755   (frame_off=+0, body @ $C75A)
; ============================================================
  $C75A  A4 A2 79                   LOADL_abs              $79A2 (margin_left)
  $C75D  A8 9E 79                   STORE_abs              $799E (cursor_x)
  $C760  A4 A0 79                   LOADL_abs              $79A0 (cursor_y)
  $C763  72                         ADD_qimm   ; inline operand = 2
  $C764  8B 1D                      BYTE_LOADR_imm1        +29
  $C766  C3                         SCMPLE
  $C767  D8 73 C7                   JUMPF_abs              $C773
  $C76A  42                         LOADL_qimm   ; inline operand = 2
  $C76B  CD                         SWAP
  $C76C  A4 A0 79                   LOADL_abs              $79A0 (cursor_y)
  $C76F  BB                         ADD
  $C770  A8 A0 79                   STORE_abs              $79A0 (cursor_y)
 >$C773  CF                         RETURN

; ============================================================
; sub $C774   (frame_off=+0, body @ $C779)
; ============================================================
  $C779  A0 0B 00                   BYTE_LOADL_far         $000B
  $C77C  D5 F9 FF 07 00 94 C7 AD C7 9E C7 94 ... SWITCH_contig          limit=7   ; .table 7 word targets (contiguous); SWITCH 7=>$C7AD 8=>$C79E 9=>$C794 10=>$C791 11=>$C794 12=>$C794 13=>$C795 default=>$C794
 >$C791  AC 55 C7                   CALL_abs               $C755 (text_newline) {bytecode}
 >$C794  CF                         RETURN
 >$C795  A4 A2 79                   LOADL_abs              $79A2 (margin_left)
 >$C798  A8 9E 79                   STORE_abs              $799E (cursor_x)
  $C79B  D6 94 C7                   JUMP_abs               $C794
 >$C79E  A4 9E 79                   LOADL_abs              $799E (cursor_x)
  $C7A1  51                         LOADR_qimm   ; inline operand = 1
  $C7A2  C5                         SCMPGE
  $C7A3  D8 94 C7                   JUMPF_abs              $C794
  $C7A6  A4 9E 79                   LOADL_abs              $799E (cursor_x)
  $C7A9  D1                         DEC
  $C7AA  D6 98 C7                   JUMP_abs               $C798
 >$C7AD  66                         PUSH_qimm   ; inline operand = 6
  $C7AE  E9 79 E2 02                CALL_abs_imm1          $E279 (drive_sound_f4ba) {bytecode}, $02
  $C7B2  D6 94 C7                   JUMP_abs               $C794

; ============================================================
; sub $C7B5   (frame_off=-156, body @ $C7BA)
; ============================================================
  $C7BA  40                         LOADL_qimm   ; inline operand = 0
  $C7BB  A8 C8 79                   STORE_abs              $79C8 (text_wide_flag)
  $C7BE  DE C0 FF                   LEAL_far               $FFC0
  $C7C1  86 76 FF                   STORE_far              $FF76
  $C7C4  DE 80 FF                   LEAL_far               $FF80
  $C7C7  86 72 FF                   STORE_far              $FF72
  $C7CA  DE E0 FF                   LEAL_far               $FFE0
  $C7CD  86 74 FF                   STORE_far              $FF74
  $C7D0  DE A0 FF                   LEAL_far               $FFA0
  $C7D3  86 70 FF                   STORE_far              $FF70
  $C7D6  40                         LOADL_qimm   ; inline operand = 0
  $C7D7  86 6A FF                   STORE_far              $FF6A
  $C7DA  A4 9E 79                   LOADL_abs              $799E (cursor_x)
  $C7DD  86 6C FF                   STORE_far              $FF6C
  $C7E0  A5 A7 79                   BYTE_LOADL_abs         $79A7 (text_color)
  $C7E3  56                         LOADR_qimm   ; inline operand = 6
  $C7E4  BD                         LSHIFT
  $C7E5  A2 6E FF                   BYTE_STORE_far         $FF6E
 >$C7E8  0C                         LOADL_quick   ; inline operand = 12
  $C7E9  D3                         BYTE_DEREF
  $C7EA  A2 6F FF                   BYTE_STORE_far         $FF6F
  $C7ED  D8 45 CB                   JUMPF_abs              $CB45
  $C7F0  A0 6F FF                   BYTE_LOADL_far         $FF6F
  $C7F3  8C 80 00                   LOADR_imm2             $0080
  $C7F6  C9                         UCMPGE
  $C7F7  D8 04 C8                   JUMPF_abs              $C804
  $C7FA  A0 6F FF                   BYTE_LOADL_far         $FF6F
  $C7FD  8C 9F 00                   LOADR_imm2             $009F
  $C800  C7                         UCMPLE
  $C801  D7 18 C8                   JUMPT_abs              $C818
 >$C804  A0 6F FF                   BYTE_LOADL_far         $FF6F
  $C807  8C E0 00                   LOADR_imm2             $00E0
  $C80A  C9                         UCMPGE
  $C80B  D8 E0 C8                   JUMPF_abs              $C8E0
  $C80E  A0 6F FF                   BYTE_LOADL_far         $FF6F
  $C811  8C FC 00                   LOADR_imm2             $00FC
  $C814  C7                         UCMPLE
  $C815  D8 E0 C8                   JUMPF_abs              $C8E0
 >$C818  0C                         LOADL_quick   ; inline operand = 12
  $C819  D0                         INC
  $C81A  2C                         STORE_quick   ; inline operand = 12
  $C81B  0C                         LOADL_quick   ; inline operand = 12
  $C81C  D3                         BYTE_DEREF
  $C81D  B3                         PUSHL
  $C81E  A0 6F FF                   BYTE_LOADL_far         $FF6F
  $C821  58                         LOADR_qimm   ; inline operand = 8
  $C822  BD                         LSHIFT
  $C823  B4                         POPR
  $C824  BB                         ADD
  $C825  86 68 FF                   STORE_far              $FF68
  $C828  62                         PUSH_qimm   ; inline operand = 2
  $C829  64                         PUSH_qimm   ; inline operand = 4
  $C82A  E9 3F EE 04                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $04
  $C82E  86 64 FF                   STORE_far              $FF64
  $C831  8E F1 00                   PUSH_imm2              $00F1
  $C834  62                         PUSH_qimm   ; inline operand = 2
  $C835  63                         PUSH_qimm   ; inline operand = 3
  $C836  E9 3F EE 06                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $06
  $C83A  DE 78 FF                   LEAL_far               $FF78
  $C83D  B3                         PUSHL
  $C83E  88 68 FF                   PUSH_far               $FF68
  $C841  E9 03 C0 04                CALL_abs_imm1          $C003 {native}, $04
  $C845  88 64 FF                   PUSH_far               $FF64
  $C848  62                         PUSH_qimm   ; inline operand = 2
  $C849  63                         PUSH_qimm   ; inline operand = 3
  $C84A  E9 3F EE 06                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $06
  $C84E  82 76 FF                   LOADL_far              $FF76
  $C851  D0                         INC
  $C852  86 76 FF                   STORE_far              $FF76
  $C855  D1                         DEC
  $C856  B3                         PUSHL
  $C857  A0 78 FF                   BYTE_LOADL_far         $FF78
  $C85A  D4                         BYTE_POPSTORE
  $C85B  82 76 FF                   LOADL_far              $FF76
  $C85E  D0                         INC
  $C85F  86 76 FF                   STORE_far              $FF76
  $C862  D1                         DEC
  $C863  B3                         PUSHL
  $C864  A0 7A FF                   BYTE_LOADL_far         $FF7A (nmi_read_vram_block)
  $C867  D4                         BYTE_POPSTORE
  $C868  82 74 FF                   LOADL_far              $FF74
  $C86B  D0                         INC
  $C86C  86 74 FF                   STORE_far              $FF74
  $C86F  D1                         DEC
  $C870  B3                         PUSHL
  $C871  A0 7C FF                   BYTE_LOADL_far         $FF7C
  $C874  D4                         BYTE_POPSTORE
  $C875  82 74 FF                   LOADL_far              $FF74
  $C878  D0                         INC
  $C879  86 74 FF                   STORE_far              $FF74
  $C87C  D1                         DEC
  $C87D  B3                         PUSHL
  $C87E  A0 7E FF                   BYTE_LOADL_far         $FF7E
  $C881  D4                         BYTE_POPSTORE
  $C882  82 72 FF                   LOADL_far              $FF72
  $C885  D0                         INC
  $C886  86 72 FF                   STORE_far              $FF72
  $C889  D1                         DEC
  $C88A  B3                         PUSHL
  $C88B  A0 6E FF                   BYTE_LOADL_far         $FF6E
  $C88E  B3                         PUSHL
  $C88F  A0 79 FF                   BYTE_LOADL_far         $FF79
  $C892  B4                         POPR
  $C893  BB                         ADD
  $C894  D4                         BYTE_POPSTORE
  $C895  82 72 FF                   LOADL_far              $FF72
  $C898  D0                         INC
  $C899  86 72 FF                   STORE_far              $FF72
  $C89C  D1                         DEC
  $C89D  B3                         PUSHL
  $C89E  A0 6E FF                   BYTE_LOADL_far         $FF6E
  $C8A1  B3                         PUSHL
  $C8A2  A0 7B FF                   BYTE_LOADL_far         $FF7B
  $C8A5  B4                         POPR
  $C8A6  BB                         ADD
  $C8A7  D4                         BYTE_POPSTORE
  $C8A8  82 70 FF                   LOADL_far              $FF70
  $C8AB  D0                         INC
  $C8AC  86 70 FF                   STORE_far              $FF70
  $C8AF  D1                         DEC
  $C8B0  B3                         PUSHL
  $C8B1  A0 6E FF                   BYTE_LOADL_far         $FF6E
  $C8B4  B3                         PUSHL
  $C8B5  A0 7D FF                   BYTE_LOADL_far         $FF7D
  $C8B8  B4                         POPR
  $C8B9  BB                         ADD
  $C8BA  D4                         BYTE_POPSTORE
  $C8BB  82 70 FF                   LOADL_far              $FF70
  $C8BE  D0                         INC
  $C8BF  86 70 FF                   STORE_far              $FF70
  $C8C2  D1                         DEC
  $C8C3  B3                         PUSHL
  $C8C4  A0 6E FF                   BYTE_LOADL_far         $FF6E
  $C8C7  B3                         PUSHL
  $C8C8  A0 7F FF                   BYTE_LOADL_far         $FF7F
  $C8CB  B4                         POPR
  $C8CC  BB                         ADD
  $C8CD  D4                         BYTE_POPSTORE
  $C8CE  42                         LOADL_qimm   ; inline operand = 2
  $C8CF  CD                         SWAP
  $C8D0  A4 9E 79                   LOADL_abs              $799E (cursor_x)
  $C8D3  BB                         ADD
  $C8D4  A8 9E 79                   STORE_abs              $799E (cursor_x)
  $C8D7  42                         LOADL_qimm   ; inline operand = 2
  $C8D8  CD                         SWAP
  $C8D9  82 6A FF                   LOADL_far              $FF6A
  $C8DC  BB                         ADD
  $C8DD  86 6A FF                   STORE_far              $FF6A
 >$C8E0  A0 6F FF                   BYTE_LOADL_far         $FF6F
  $C8E3  8B 20                      BYTE_LOADR_imm1        +32
  $C8E5  C9                         UCMPGE
  $C8E6  D8 32 C9                   JUMPF_abs              $C932
  $C8E9  A0 6F FF                   BYTE_LOADL_far         $FF6F
  $C8EC  8B 7F                      BYTE_LOADR_imm1        +127
  $C8EE  C7                         UCMPLE
  $C8EF  D8 32 C9                   JUMPF_abs              $C932
  $C8F2  82 74 FF                   LOADL_far              $FF74
  $C8F5  D0                         INC
  $C8F6  86 74 FF                   STORE_far              $FF74
  $C8F9  D1                         DEC
  $C8FA  B3                         PUSHL
  $C8FB  A0 6F FF                   BYTE_LOADL_far         $FF6F
  $C8FE  8F E0                      BYTE_ADD_imm1          -32
  $C900  D4                         BYTE_POPSTORE
  $C901  82 70 FF                   LOADL_far              $FF70
  $C904  D0                         INC
  $C905  86 70 FF                   STORE_far              $FF70
  $C908  D1                         DEC
  $C909  B3                         PUSHL
  $C90A  A0 6E FF                   BYTE_LOADL_far         $FF6E
  $C90D  D4                         BYTE_POPSTORE
  $C90E  82 76 FF                   LOADL_far              $FF76
  $C911  D0                         INC
  $C912  86 76 FF                   STORE_far              $FF76
  $C915  D1                         DEC
  $C916  B3                         PUSHL
  $C917  40                         LOADL_qimm   ; inline operand = 0
  $C918  D4                         BYTE_POPSTORE
  $C919  82 72 FF                   LOADL_far              $FF72
  $C91C  D0                         INC
  $C91D  86 72 FF                   STORE_far              $FF72
  $C920  D1                         DEC
  $C921  B3                         PUSHL
  $C922  40                         LOADL_qimm   ; inline operand = 0
  $C923  D4                         BYTE_POPSTORE
  $C924  A4 9E 79                   LOADL_abs              $799E (cursor_x)
  $C927  D0                         INC
  $C928  A8 9E 79                   STORE_abs              $799E (cursor_x)
  $C92B  82 6A FF                   LOADL_far              $FF6A
  $C92E  D0                         INC
  $C92F  86 6A FF                   STORE_far              $FF6A
 >$C932  A0 6F FF                   BYTE_LOADL_far         $FF6F
  $C935  8C A0 00                   LOADR_imm2             $00A0
  $C938  C9                         UCMPGE
  $C939  D8 F4 C9                   JUMPF_abs              $C9F4
  $C93C  A0 6F FF                   BYTE_LOADL_far         $FF6F
  $C93F  8C DF 00                   LOADR_imm2             $00DF
  $C942  C7                         UCMPLE
  $C943  D8 F4 C9                   JUMPF_abs              $C9F4
  $C946  A0 6F FF                   BYTE_LOADL_far         $FF6F
  $C949  8C DE 00                   LOADR_imm2             $00DE
  $C94C  C0                         CMPEQ
  $C94D  D7 5A C9                   JUMPT_abs              $C95A
  $C950  A0 6F FF                   BYTE_LOADL_far         $FF6F
  $C953  8C DF 00                   LOADR_imm2             $00DF
  $C956  C0                         CMPEQ
  $C957  D8 6F C9                   JUMPF_abs              $C96F
 >$C95A  82 76 FF                   LOADL_far              $FF76
  $C95D  D1                         DEC
  $C95E  B3                         PUSHL
  $C95F  A0 6F FF                   BYTE_LOADL_far         $FF6F
  $C962  D4                         BYTE_POPSTORE
  $C963  82 72 FF                   LOADL_far              $FF72
  $C966  D1                         DEC
  $C967  B3                         PUSHL
  $C968  A0 6E FF                   BYTE_LOADL_far         $FF6E
  $C96B  D4                         BYTE_POPSTORE
  $C96C  D6 F4 C9                   JUMP_abs               $C9F4
 >$C96F  A0 6F FF                   BYTE_LOADL_far         $FF6F
  $C972  8C A2 00                   LOADR_imm2             $00A2
  $C975  C0                         CMPEQ
  $C976  D8 A8 C9                   JUMPF_abs              $C9A8
  $C979  82 76 FF                   LOADL_far              $FF76
  $C97C  D0                         INC
  $C97D  86 76 FF                   STORE_far              $FF76
  $C980  D1                         DEC
  $C981  B3                         PUSHL
  $C982  A0 6F FF                   BYTE_LOADL_far         $FF6F
  $C985  D4                         BYTE_POPSTORE
  $C986  82 72 FF                   LOADL_far              $FF72
  $C989  D0                         INC
  $C98A  86 72 FF                   STORE_far              $FF72
  $C98D  D1                         DEC
  $C98E  B3                         PUSHL
  $C98F  A0 6E FF                   BYTE_LOADL_far         $FF6E
  $C992  D4                         BYTE_POPSTORE
  $C993  82 74 FF                   LOADL_far              $FF74
  $C996  D0                         INC
  $C997  86 74 FF                   STORE_far              $FF74
  $C99A  D1                         DEC
  $C99B  B3                         PUSHL
  $C99C  40                         LOADL_qimm   ; inline operand = 0
  $C99D  D4                         BYTE_POPSTORE
  $C99E  82 70 FF                   LOADL_far              $FF70
  $C9A1  D0                         INC
  $C9A2  86 70 FF                   STORE_far              $FF70
  $C9A5  D6 E2 C9                   JUMP_abs               $C9E2
 >$C9A8  82 74 FF                   LOADL_far              $FF74
  $C9AB  D0                         INC
  $C9AC  86 74 FF                   STORE_far              $FF74
  $C9AF  D1                         DEC
  $C9B0  B3                         PUSHL
  $C9B1  A4 C8 79                   LOADL_abs              $79C8 (text_wide_flag)
  $C9B4  D8 BF C9                   JUMPF_abs              $C9BF
  $C9B7  A0 6F FF                   BYTE_LOADL_far         $FF6F
  $C9BA  8F C0                      BYTE_ADD_imm1          -64
  $C9BC  D6 C2 C9                   JUMP_abs               $C9C2
 >$C9BF  A0 6F FF                   BYTE_LOADL_far         $FF6F
 >$C9C2  D4                         BYTE_POPSTORE
  $C9C3  82 70 FF                   LOADL_far              $FF70
  $C9C6  D0                         INC
  $C9C7  86 70 FF                   STORE_far              $FF70
  $C9CA  D1                         DEC
  $C9CB  B3                         PUSHL
  $C9CC  A0 6E FF                   BYTE_LOADL_far         $FF6E
  $C9CF  D4                         BYTE_POPSTORE
  $C9D0  82 76 FF                   LOADL_far              $FF76
  $C9D3  D0                         INC
  $C9D4  86 76 FF                   STORE_far              $FF76
  $C9D7  D1                         DEC
  $C9D8  B3                         PUSHL
  $C9D9  40                         LOADL_qimm   ; inline operand = 0
  $C9DA  D4                         BYTE_POPSTORE
  $C9DB  82 72 FF                   LOADL_far              $FF72
  $C9DE  D0                         INC
  $C9DF  86 72 FF                   STORE_far              $FF72
 >$C9E2  D1                         DEC
  $C9E3  B3                         PUSHL
  $C9E4  40                         LOADL_qimm   ; inline operand = 0
  $C9E5  D4                         BYTE_POPSTORE
  $C9E6  A4 9E 79                   LOADL_abs              $799E (cursor_x)
  $C9E9  D0                         INC
  $C9EA  A8 9E 79                   STORE_abs              $799E (cursor_x)
  $C9ED  82 6A FF                   LOADL_far              $FF6A
  $C9F0  D0                         INC
  $C9F1  86 6A FF                   STORE_far              $FF6A
 >$C9F4  A0 6F FF                   BYTE_LOADL_far         $FF6F
  $C9F7  5A                         LOADR_qimm   ; inline operand = 10
  $C9F8  C0                         CMPEQ
  $C9F9  D7 0F CA                   JUMPT_abs              $CA0F
  $C9FC  82 6A FF                   LOADL_far              $FF6A
  $C9FF  8B 20                      BYTE_LOADR_imm1        +32
  $CA01  C8                         UCMPGT
  $CA02  D7 0F CA                   JUMPT_abs              $CA0F
  $CA05  A4 9E 79                   LOADL_abs              $799E (cursor_x)
  $CA08  A6 A4 79                   LOADR_abs              $79A4 (margin_right)
  $CA0B  C8                         UCMPGT
  $CA0C  D8 88 CA                   JUMPF_abs              $CA88
 >$CA0F  82 6A FF                   LOADL_far              $FF6A
  $CA12  D8 4B CA                   JUMPF_abs              $CA4B
  $CA15  88 6A FF                   PUSH_far               $FF6A
  $CA18  88 76 FF                   PUSH_far               $FF76
  $CA1B  DE E0 FF                   LEAL_far               $FFE0
  $CA1E  B3                         PUSHL
  $CA1F  E9 CD E2 06                CALL_abs_imm1          $E2CD (memmove) {bytecode}, $06
  $CA23  88 6A FF                   PUSH_far               $FF6A
  $CA26  88 72 FF                   PUSH_far               $FF72
  $CA29  DE A0 FF                   LEAL_far               $FFA0
  $CA2C  B3                         PUSHL
  $CA2D  E9 CD E2 06                CALL_abs_imm1          $E2CD (memmove) {bytecode}, $06
  $CA31  8E FF 00                   PUSH_imm2              $00FF
  $CA34  DE 80 FF                   LEAL_far               $FF80
  $CA37  B3                         PUSHL
  $CA38  DE C0 FF                   LEAL_far               $FFC0
  $CA3B  B3                         PUSHL
  $CA3C  62                         PUSH_qimm   ; inline operand = 2
  $CA3D  88 6A FF                   PUSH_far               $FF6A
  $CA40  AA A0 79                   PUSH_abs               $79A0 (cursor_y)
  $CA43  88 6C FF                   PUSH_far               $FF6C
  $CA46  68                         PUSH_qimm   ; inline operand = 8
  $CA47  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
 >$CA4B  A4 A2 79                   LOADL_abs              $79A2 (margin_left)
  $CA4E  A8 9E 79                   STORE_abs              $799E (cursor_x)
  $CA51  86 6C FF                   STORE_far              $FF6C
  $CA54  A0 6F FF                   BYTE_LOADL_far         $FF6F
  $CA57  5A                         LOADR_qimm   ; inline operand = 10
  $CA58  C0                         CMPEQ
  $CA59  D8 63 CA                   JUMPF_abs              $CA63
  $CA5C  A4 A0 79                   LOADL_abs              $79A0 (cursor_y)
  $CA5F  D0                         INC
  $CA60  D6 69 CA                   JUMP_abs               $CA69
 >$CA63  42                         LOADL_qimm   ; inline operand = 2
  $CA64  CD                         SWAP
  $CA65  A4 A0 79                   LOADL_abs              $79A0 (cursor_y)
  $CA68  BB                         ADD
 >$CA69  A8 A0 79                   STORE_abs              $79A0 (cursor_y)
  $CA6C  DE C0 FF                   LEAL_far               $FFC0
  $CA6F  86 76 FF                   STORE_far              $FF76
  $CA72  DE 80 FF                   LEAL_far               $FF80
  $CA75  86 72 FF                   STORE_far              $FF72
  $CA78  DE E0 FF                   LEAL_far               $FFE0
  $CA7B  86 74 FF                   STORE_far              $FF74
  $CA7E  DE A0 FF                   LEAL_far               $FFA0
  $CA81  86 70 FF                   STORE_far              $FF70
  $CA84  40                         LOADL_qimm   ; inline operand = 0
  $CA85  86 6A FF                   STORE_far              $FF6A
 >$CA88  A0 6F FF                   BYTE_LOADL_far         $FF6F
  $CA8B  8B 1B                      BYTE_LOADR_imm1        +27
  $CA8D  C0                         CMPEQ
  $CA8E  D8 16 CB                   JUMPF_abs              $CB16
  $CA91  82 6A FF                   LOADL_far              $FF6A
  $CA94  D8 EF CA                   JUMPF_abs              $CAEF
  $CA97  88 6A FF                   PUSH_far               $FF6A
  $CA9A  88 76 FF                   PUSH_far               $FF76
  $CA9D  DE E0 FF                   LEAL_far               $FFE0
  $CAA0  B3                         PUSHL
  $CAA1  E9 CD E2 06                CALL_abs_imm1          $E2CD (memmove) {bytecode}, $06
  $CAA5  88 6A FF                   PUSH_far               $FF6A
  $CAA8  88 72 FF                   PUSH_far               $FF72
  $CAAB  DE A0 FF                   LEAL_far               $FFA0
  $CAAE  B3                         PUSHL
  $CAAF  E9 CD E2 06                CALL_abs_imm1          $E2CD (memmove) {bytecode}, $06
  $CAB3  8E FF 00                   PUSH_imm2              $00FF
  $CAB6  DE 80 FF                   LEAL_far               $FF80
  $CAB9  B3                         PUSHL
  $CABA  DE C0 FF                   LEAL_far               $FFC0
  $CABD  B3                         PUSHL
  $CABE  62                         PUSH_qimm   ; inline operand = 2
  $CABF  88 6A FF                   PUSH_far               $FF6A
  $CAC2  AA A0 79                   PUSH_abs               $79A0 (cursor_y)
  $CAC5  88 6C FF                   PUSH_far               $FF6C
  $CAC8  68                         PUSH_qimm   ; inline operand = 8
  $CAC9  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $CACD  A4 9E 79                   LOADL_abs              $799E (cursor_x)
  $CAD0  86 6C FF                   STORE_far              $FF6C
  $CAD3  DE C0 FF                   LEAL_far               $FFC0
  $CAD6  86 76 FF                   STORE_far              $FF76
  $CAD9  DE 80 FF                   LEAL_far               $FF80
  $CADC  86 72 FF                   STORE_far              $FF72
  $CADF  DE E0 FF                   LEAL_far               $FFE0
  $CAE2  86 74 FF                   STORE_far              $FF74
  $CAE5  DE A0 FF                   LEAL_far               $FFA0
  $CAE8  86 70 FF                   STORE_far              $FF70
  $CAEB  40                         LOADL_qimm   ; inline operand = 0
  $CAEC  86 6A FF                   STORE_far              $FF6A
 >$CAEF  0C                         LOADL_quick   ; inline operand = 12
  $CAF0  D0                         INC
  $CAF1  2C                         STORE_quick   ; inline operand = 12
  $CAF2  0C                         LOADL_quick   ; inline operand = 12
  $CAF3  D3                         BYTE_DEREF
  $CAF4  D9 02 00 3D 00 01 CB 54 00 1C CB 34 ... SWITCH_noncontig       count=2   ; .table 2 (key,target) + default (noncontiguous); SWITCH 61=>$CB01 84=>$CB1C default=>$CB34
 >$CB01  0C                         LOADL_quick   ; inline operand = 12
  $CB02  D0                         INC
  $CB03  2C                         STORE_quick   ; inline operand = 12
  $CB04  D3                         BYTE_DEREF
  $CB05  8F E0                      BYTE_ADD_imm1          -32
  $CB07  A8 A0 79                   STORE_abs              $79A0 (cursor_y)
  $CB0A  0C                         LOADL_quick   ; inline operand = 12
  $CB0B  D0                         INC
  $CB0C  2C                         STORE_quick   ; inline operand = 12
  $CB0D  D3                         BYTE_DEREF
  $CB0E  8F E0                      BYTE_ADD_imm1          -32
  $CB10  A8 9E 79                   STORE_abs              $799E (cursor_x)
  $CB13  86 6C FF                   STORE_far              $FF6C
 >$CB16  0C                         LOADL_quick   ; inline operand = 12
  $CB17  D0                         INC
  $CB18  2C                         STORE_quick   ; inline operand = 12
  $CB19  D6 E8 C7                   JUMP_abs               $C7E8
 >$CB1C  60                         PUSH_qimm   ; inline operand = 0
  $CB1D  60                         PUSH_qimm   ; inline operand = 0
  $CB1E  62                         PUSH_qimm   ; inline operand = 2
  $CB1F  89 1E                      BYTE_LOADL_imm1        +30
  $CB21  A6 9E 79                   LOADR_abs              $799E (cursor_x)
  $CB24  BC                         SUB
  $CB25  B3                         PUSHL
  $CB26  AA A0 79                   PUSH_abs               $79A0 (cursor_y)
  $CB29  AA 9E 79                   PUSH_abs               $799E (cursor_x)
  $CB2C  67                         PUSH_qimm   ; inline operand = 7
  $CB2D  E9 3F EE 0E                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0E
  $CB31  D6 16 CB                   JUMP_abs               $CB16
 >$CB34  3C                         PUSH_quick   ; inline operand = 12
  $CB35  E9 AA C1 02                CALL_abs_imm1          $C1AA (parse_text_ctrl) {bytecode}, $02
  $CB39  2C                         STORE_quick   ; inline operand = 12
  $CB3A  A5 A7 79                   BYTE_LOADL_abs         $79A7 (text_color)
  $CB3D  56                         LOADR_qimm   ; inline operand = 6
  $CB3E  BD                         LSHIFT
  $CB3F  A2 6E FF                   BYTE_STORE_far         $FF6E
  $CB42  D6 16 CB                   JUMP_abs               $CB16
 >$CB45  82 6A FF                   LOADL_far              $FF6A
  $CB48  D8 81 CB                   JUMPF_abs              $CB81
  $CB4B  88 6A FF                   PUSH_far               $FF6A
  $CB4E  88 76 FF                   PUSH_far               $FF76
  $CB51  DE E0 FF                   LEAL_far               $FFE0
  $CB54  B3                         PUSHL
  $CB55  E9 CD E2 06                CALL_abs_imm1          $E2CD (memmove) {bytecode}, $06
  $CB59  88 6A FF                   PUSH_far               $FF6A
  $CB5C  88 72 FF                   PUSH_far               $FF72
  $CB5F  DE A0 FF                   LEAL_far               $FFA0
  $CB62  B3                         PUSHL
  $CB63  E9 CD E2 06                CALL_abs_imm1          $E2CD (memmove) {bytecode}, $06
  $CB67  8E FF 00                   PUSH_imm2              $00FF
  $CB6A  DE 80 FF                   LEAL_far               $FF80
  $CB6D  B3                         PUSHL
  $CB6E  DE C0 FF                   LEAL_far               $FFC0
  $CB71  B3                         PUSHL
  $CB72  62                         PUSH_qimm   ; inline operand = 2
  $CB73  88 6A FF                   PUSH_far               $FF6A
  $CB76  AA A0 79                   PUSH_abs               $79A0 (cursor_y)
  $CB79  88 6C FF                   PUSH_far               $FF6C
  $CB7C  68                         PUSH_qimm   ; inline operand = 8
  $CB7D  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
 >$CB81  CF                         RETURN

; ============================================================
; sub $CB82   (frame_off=-2, body @ $CB87)
; ============================================================
  $CB87  DE 0D 00                   LEAL_far               $000D
  $CB8A  2B                         STORE_quick   ; inline operand = 11
  $CB8B  8E B5 C7                   PUSH_imm2              $C7B5 (render_text_2x)
  $CB8E  3B                         PUSH_quick   ; inline operand = 11
  $CB8F  3C                         PUSH_quick   ; inline operand = 12
  $CB90  E9 DB C4 06                CALL_abs_imm1          $C4DB (format_string) {bytecode}, $06
  $CB94  CF                         RETURN

; ============================================================
; sub $CB95   (frame_off=+0, body @ $CB9A)
; ============================================================
  $CB9A  8E 1F DE                   PUSH_imm2              $DE1F
  $CB9D  E9 B5 C7 02                CALL_abs_imm1          $C7B5 (render_text_2x) {bytecode}, $02
  $CBA1  CF                         RETURN

; ============================================================
; sub $CBA2   (frame_off=+0, body @ $CBA7)
; ============================================================
  $CBA7  CF                         RETURN

; ============================================================
; sub $CBA8   (frame_off=+0, body @ $CBAD)
; ============================================================
  $CBAD  A4 CA 79                   LOADL_abs              $79CA (map_focus)
  $CBB0  D8 B3 CB                   JUMPF_abs              $CBB3
 >$CBB3  CF                         RETURN

; ============================================================
; sub $CBB4   (frame_off=+0, body @ $CBB9)
; ============================================================
 >$CBB9  0C                         LOADL_quick   ; inline operand = 12
  $CBBA  D1                         DEC
  $CBBB  2C                         STORE_quick   ; inline operand = 12
  $CBBC  D0                         INC
  $CBBD  D8 C8 CB                   JUMPF_abs              $CBC8
  $CBC0  AC 90 C1                   CALL_abs               $C190 (input_pending) {bytecode}
  $CBC3  D8 B9 CB                   JUMPF_abs              $CBB9
  $CBC6  41                         LOADL_qimm   ; inline operand = 1
  $CBC7  CF                         RETURN
 >$CBC8  40                         LOADL_qimm   ; inline operand = 0
  $CBC9  CF                         RETURN

; ============================================================
; sub $CBCA   (frame_off=+0, body @ $CBCF)
; ============================================================
 >$CBCF  AC A8 CB                   CALL_abs               $CBA8 (get_flag_79ca) {bytecode}
  $CBD2  AC A2 CB                   CALL_abs               $CBA2 (poll_hook_stub) {bytecode}
  $CBD5  A4 CC 79                   LOADL_abs              $79CC (blink_callback)
  $CBD8  D8 DF CB                   JUMPF_abs              $CBDF
  $CBDB  A4 CC 79                   LOADL_abs              $79CC (blink_callback)
  $CBDE  DD                         CALLPTR
 >$CBDF  8E C8 00                   PUSH_imm2              $00C8
  $CBE2  E9 B4 CB 02                CALL_abs_imm1          $CBB4 (wait_input_timeout) {bytecode}, $02
  $CBE6  AC A8 CB                   CALL_abs               $CBA8 (get_flag_79ca) {bytecode}
  $CBE9  AC A2 CB                   CALL_abs               $CBA2 (poll_hook_stub) {bytecode}
  $CBEC  A4 CC 79                   LOADL_abs              $79CC (blink_callback)
  $CBEF  D8 F6 CB                   JUMPF_abs              $CBF6
  $CBF2  A4 CC 79                   LOADL_abs              $79CC (blink_callback)
  $CBF5  DD                         CALLPTR
 >$CBF6  8E C8 00                   PUSH_imm2              $00C8
  $CBF9  E9 B4 CB 02                CALL_abs_imm1          $CBB4 (wait_input_timeout) {bytecode}, $02
  $CBFD  D8 CF CB                   JUMPF_abs              $CBCF
  $CC00  AC 9E C1                   CALL_abs               $C19E (read_input) {bytecode}
  $CC03  CF                         RETURN

; ============================================================
; sub $CC07   (frame_off=+0, body @ $CC0C)
; ============================================================
  $CC0C  CF                         RETURN

; ============================================================
; sub $CC0D   (frame_off=+0, body @ $CC12)
; ============================================================
  $CC12  A4 CE 79                   LOADL_abs              $79CE (input_repeat_mode)
  $CC15  51                         LOADR_qimm   ; inline operand = 1
  $CC16  C0                         CMPEQ
  $CC17  D8 3A CC                   JUMPF_abs              $CC3A
  $CC1A  A4 D0 79                   LOADL_abs              $79D0 (input_repeat_active)
  $CC1D  D7 3A CC                   JUMPT_abs              $CC3A
 >$CC20  0C                         LOADL_quick   ; inline operand = 12
  $CC21  D1                         DEC
  $CC22  2C                         STORE_quick   ; inline operand = 12
  $CC23  D0                         INC
  $CC24  D8 3A CC                   JUMPF_abs              $CC3A
  $CC27  60                         PUSH_qimm   ; inline operand = 0
  $CC28  6F                         PUSH_qimm   ; inline operand = 15
  $CC29  E9 3F EE 04                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $04
  $CC2D  1D                         LOADR_quick   ; inline operand = 13
  $CC2E  C1                         CMPNE
  $CC2F  D7 3A CC                   JUMPT_abs              $CC3A
  $CC32  6E                         PUSH_qimm   ; inline operand = 14
  $CC33  E9 3F EE 02                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $02
  $CC37  D6 20 CC                   JUMP_abs               $CC20
 >$CC3A  A4 CE 79                   LOADL_abs              $79CE (input_repeat_mode)
  $CC3D  51                         LOADR_qimm   ; inline operand = 1
  $CC3E  C0                         CMPEQ
  $CC3F  D8 46 CC                   JUMPF_abs              $CC46
  $CC42  41                         LOADL_qimm   ; inline operand = 1
  $CC43  A8 D0 79                   STORE_abs              $79D0 (input_repeat_active)
 >$CC46  60                         PUSH_qimm   ; inline operand = 0
  $CC47  6F                         PUSH_qimm   ; inline operand = 15
  $CC48  E9 3F EE 04                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $04
  $CC4C  CF                         RETURN

; ============================================================
; sub $CC4D   (frame_off=-4, body @ $CC52)
; ============================================================
  $CC52  41                         LOADL_qimm   ; inline operand = 1
  $CC53  2A                         STORE_quick   ; inline operand = 10
  $CC54  41                         LOADL_qimm   ; inline operand = 1
  $CC55  D6 5F CC                   JUMP_abs               $CC5F
 >$CC58  4A                         LOADL_qimm   ; inline operand = 10
  $CC59  CD                         SWAP
  $CC5A  0A                         LOADL_quick   ; inline operand = 10
  $CC5B  B5                         MULT
  $CC5C  2A                         STORE_quick   ; inline operand = 10
  $CC5D  0B                         LOADL_quick   ; inline operand = 11
  $CC5E  D0                         INC
 >$CC5F  2B                         STORE_quick   ; inline operand = 11
  $CC60  0B                         LOADL_quick   ; inline operand = 11
  $CC61  1E                         LOADR_quick   ; inline operand = 14
  $CC62  C6                         UCMPLT
  $CC63  D7 58 CC                   JUMPT_abs              $CC58
  $CC66  40                         LOADL_qimm   ; inline operand = 0
  $CC67  D6 81 CC                   JUMP_abs               $CC81
 >$CC6A  0C                         LOADL_quick   ; inline operand = 12
  $CC6B  D0                         INC
  $CC6C  2C                         STORE_quick   ; inline operand = 12
  $CC6D  D1                         DEC
  $CC6E  B3                         PUSHL
  $CC6F  0D                         LOADL_quick   ; inline operand = 13
  $CC70  1A                         LOADR_quick   ; inline operand = 10
  $CC71  B8                         UDIV
  $CC72  8F 30                      BYTE_ADD_imm1          +48
  $CC74  D4                         BYTE_POPSTORE
  $CC75  0A                         LOADL_quick   ; inline operand = 10
  $CC76  CD                         SWAP
  $CC77  0D                         LOADL_quick   ; inline operand = 13
  $CC78  BA                         UMOD
  $CC79  2D                         STORE_quick   ; inline operand = 13
  $CC7A  4A                         LOADL_qimm   ; inline operand = 10
  $CC7B  CD                         SWAP
  $CC7C  0A                         LOADL_quick   ; inline operand = 10
  $CC7D  B8                         UDIV
  $CC7E  2A                         STORE_quick   ; inline operand = 10
  $CC7F  0B                         LOADL_quick   ; inline operand = 11
  $CC80  D0                         INC
 >$CC81  2B                         STORE_quick   ; inline operand = 11
  $CC82  0B                         LOADL_quick   ; inline operand = 11
  $CC83  1E                         LOADR_quick   ; inline operand = 14
  $CC84  C6                         UCMPLT
  $CC85  D7 6A CC                   JUMPT_abs              $CC6A
  $CC88  CF                         RETURN

; ============================================================
; sub $CC89   (frame_off=-18, body @ $CC8E)
; ============================================================
  $CC8E  0D                         LOADL_quick   ; inline operand = 13
  $CC8F  1C                         LOADR_quick   ; inline operand = 12
  $CC90  C6                         UCMPLT
  $CC91  D8 96 CC                   JUMPF_abs              $CC96
  $CC94  40                         LOADL_qimm   ; inline operand = 0
  $CC95  CF                         RETURN
 >$CC96  AC 99 CE                   CALL_abs               $CE99 (save_cursor_swap) {bytecode}
  $CC99  A4 9E 79                   LOADL_abs              $799E (cursor_x)
  $CC9C  29                         STORE_quick   ; inline operand = 9
  $CC9D  0D                         LOADL_quick   ; inline operand = 13
  $CC9E  2B                         STORE_quick   ; inline operand = 11
  $CC9F  40                         LOADL_qimm   ; inline operand = 0
  $CCA0  2A                         STORE_quick   ; inline operand = 10
 >$CCA1  0A                         LOADL_quick   ; inline operand = 10
  $CCA2  D0                         INC
  $CCA3  2A                         STORE_quick   ; inline operand = 10
  $CCA4  4A                         LOADL_qimm   ; inline operand = 10
  $CCA5  CD                         SWAP
  $CCA6  0B                         LOADL_quick   ; inline operand = 11
  $CCA7  B8                         UDIV
  $CCA8  2B                         STORE_quick   ; inline operand = 11
  $CCA9  D7 A1 CC                   JUMPT_abs              $CCA1
  $CCAC  40                         LOADL_qimm   ; inline operand = 0
  $CCAD  28                         STORE_quick   ; inline operand = 8
  $CCAE  2B                         STORE_quick   ; inline operand = 11
 >$CCAF  8D 30                      BYTE_PUSH_imm1         +48
  $CCB1  66                         PUSH_qimm   ; inline operand = 6
  $CCB2  DE F2 FF                   LEAL_far               $FFF2
  $CCB5  B3                         PUSHL
  $CCB6  E9 5C DD 06                CALL_abs_imm1          $DD5C {native}, $06
  $CCBA  DE F2 FF                   LEAL_far               $FFF2
  $CCBD  B3                         PUSHL
  $CCBE  0A                         LOADL_quick   ; inline operand = 10
  $CCBF  B4                         POPR
  $CCC0  BB                         ADD
  $CCC1  B3                         PUSHL
  $CCC2  40                         LOADL_qimm   ; inline operand = 0
  $CCC3  D4                         BYTE_POPSTORE
  $CCC4  AA A0 79                   PUSH_abs               $79A0 (cursor_y)
  $CCC7  39                         PUSH_quick   ; inline operand = 9
  $CCC8  E9 3A C4 04                CALL_abs_imm1          $C43A (set_cursor_xy) {bytecode}, $04
  $CCCC  DE F2 FF                   LEAL_far               $FFF2
  $CCCF  B3                         PUSHL
  $CCD0  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
  $CCD4  40                         LOADL_qimm   ; inline operand = 0
  $CCD5  A8 D0 79                   STORE_abs              $79D0 (input_repeat_active)
  $CCD8  A8 CE 79                   STORE_abs              $79CE (input_repeat_mode)
  $CCDB  24                         STORE_quick   ; inline operand = 4
 >$CCDC  8E E2 00                   PUSH_imm2              $00E2
  $CCDF  60                         PUSH_qimm   ; inline operand = 0
  $CCE0  A4 A0 79                   LOADL_abs              $79A0 (cursor_y)
  $CCE3  D0                         INC
  $CCE4  53                         LOADR_qimm   ; inline operand = 3
  $CCE5  BD                         LSHIFT
  $CCE6  D1                         DEC
  $CCE7  B3                         PUSHL
  $CCE8  09                         LOADL_quick   ; inline operand = 9
  $CCE9  18                         LOADR_quick   ; inline operand = 8
  $CCEA  BB                         ADD
  $CCEB  53                         LOADR_qimm   ; inline operand = 3
  $CCEC  BD                         LSHIFT
  $CCED  B3                         PUSHL
  $CCEE  60                         PUSH_qimm   ; inline operand = 0
  $CCEF  69                         PUSH_qimm   ; inline operand = 9
  $CCF0  E9 3F EE 0C                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0C
  $CCF4  63                         PUSH_qimm   ; inline operand = 3
  $CCF5  E9 37 D6 02                CALL_abs_imm1          $D637 (wait_frames) {bytecode}, $02
  $CCF9  34                         PUSH_quick   ; inline operand = 4
  $CCFA  6A                         PUSH_qimm   ; inline operand = 10
  $CCFB  E9 0D CC 04                CALL_abs_imm1          $CC0D (read_input_repeat) {bytecode}, $04
  $CCFF  24                         STORE_quick   ; inline operand = 4
  $CD00  D9 07 00 00 00 21 CD 01 00 2B CD 02 ... SWITCH_noncontig       count=7   ; .table 7 (key,target) + default (noncontiguous); SWITCH 0=>$CD21 1=>$CD2B 2=>$CD51 16=>$CD57 32=>$CD94 64=>$CDC0 128=>$CDDD default=>$CCDC
 >$CD21  40                         LOADL_qimm   ; inline operand = 0
  $CD22  A8 D0 79                   STORE_abs              $79D0 (input_repeat_active)
  $CD25  A8 CE 79                   STORE_abs              $79CE (input_repeat_mode)
  $CD28  D6 DC CC                   JUMP_abs               $CCDC
 >$CD2B  DE F2 FF                   LEAL_far               $FFF2
  $CD2E  B3                         PUSHL
  $CD2F  E9 31 E3 02                CALL_abs_imm1          $E331 (atoi) {bytecode}, $02
  $CD33  2B                         STORE_quick   ; inline operand = 11
  $CD34  0B                         LOADL_quick   ; inline operand = 11
  $CD35  1C                         LOADR_quick   ; inline operand = 12
  $CD36  C6                         UCMPLT
  $CD37  D7 AF CC                   JUMPT_abs              $CCAF
  $CD3A  0B                         LOADL_quick   ; inline operand = 11
  $CD3B  1D                         LOADR_quick   ; inline operand = 13
  $CD3C  C8                         UCMPGT
  $CD3D  D7 AF CC                   JUMPT_abs              $CCAF
 >$CD40  60                         PUSH_qimm   ; inline operand = 0
  $CD41  60                         PUSH_qimm   ; inline operand = 0
  $CD42  8E F8 00                   PUSH_imm2              $00F8
  $CD45  60                         PUSH_qimm   ; inline operand = 0
  $CD46  60                         PUSH_qimm   ; inline operand = 0
  $CD47  69                         PUSH_qimm   ; inline operand = 9
  $CD48  E9 3F EE 0C                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0C
  $CD4C  AC B7 CE                   CALL_abs               $CEB7 (restore_cursor_swap) {bytecode}
  $CD4F  0B                         LOADL_quick   ; inline operand = 11
  $CD50  CF                         RETURN
 >$CD51  89 FF                      BYTE_LOADL_imm1        -1
  $CD53  2B                         STORE_quick   ; inline operand = 11
  $CD54  D6 40 CD                   JUMP_abs               $CD40
 >$CD57  41                         LOADL_qimm   ; inline operand = 1
  $CD58  A8 CE 79                   STORE_abs              $79CE (input_repeat_mode)
  $CD5B  DE F2 FF                   LEAL_far               $FFF2
  $CD5E  B3                         PUSHL
  $CD5F  08                         LOADL_quick   ; inline operand = 8
  $CD60  B4                         POPR
  $CD61  BB                         ADD
  $CD62  D3                         BYTE_DEREF
  $CD63  8B 39                      BYTE_LOADR_imm1        +57
  $CD65  C0                         CMPEQ
  $CD66  D8 76 CD                   JUMPF_abs              $CD76
  $CD69  DE F2 FF                   LEAL_far               $FFF2
  $CD6C  B3                         PUSHL
  $CD6D  08                         LOADL_quick   ; inline operand = 8
  $CD6E  B4                         POPR
  $CD6F  BB                         ADD
  $CD70  B3                         PUSHL
  $CD71  89 30                      BYTE_LOADL_imm1        +48
  $CD73  D6 80 CD                   JUMP_abs               $CD80
 >$CD76  DE F2 FF                   LEAL_far               $FFF2
  $CD79  B3                         PUSHL
  $CD7A  08                         LOADL_quick   ; inline operand = 8
  $CD7B  B4                         POPR
  $CD7C  BB                         ADD
  $CD7D  B3                         PUSHL
  $CD7E  D3                         BYTE_DEREF
  $CD7F  D0                         INC
 >$CD80  D4                         BYTE_POPSTORE
 >$CD81  AA A0 79                   PUSH_abs               $79A0 (cursor_y)
  $CD84  39                         PUSH_quick   ; inline operand = 9
  $CD85  E9 3A C4 04                CALL_abs_imm1          $C43A (set_cursor_xy) {bytecode}, $04
  $CD89  DE F2 FF                   LEAL_far               $FFF2
  $CD8C  B3                         PUSHL
  $CD8D  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
  $CD91  D6 DC CC                   JUMP_abs               $CCDC
 >$CD94  41                         LOADL_qimm   ; inline operand = 1
  $CD95  A8 CE 79                   STORE_abs              $79CE (input_repeat_mode)
  $CD98  DE F2 FF                   LEAL_far               $FFF2
  $CD9B  B3                         PUSHL
  $CD9C  08                         LOADL_quick   ; inline operand = 8
  $CD9D  B4                         POPR
  $CD9E  BB                         ADD
  $CD9F  D3                         BYTE_DEREF
  $CDA0  8B 30                      BYTE_LOADR_imm1        +48
  $CDA2  C0                         CMPEQ
  $CDA3  D8 B3 CD                   JUMPF_abs              $CDB3
  $CDA6  DE F2 FF                   LEAL_far               $FFF2
  $CDA9  B3                         PUSHL
  $CDAA  08                         LOADL_quick   ; inline operand = 8
  $CDAB  B4                         POPR
  $CDAC  BB                         ADD
  $CDAD  B3                         PUSHL
  $CDAE  89 39                      BYTE_LOADL_imm1        +57
  $CDB0  D6 80 CD                   JUMP_abs               $CD80
 >$CDB3  DE F2 FF                   LEAL_far               $FFF2
  $CDB6  B3                         PUSHL
  $CDB7  08                         LOADL_quick   ; inline operand = 8
  $CDB8  B4                         POPR
  $CDB9  BB                         ADD
  $CDBA  B3                         PUSHL
  $CDBB  D3                         BYTE_DEREF
  $CDBC  D1                         DEC
  $CDBD  D6 80 CD                   JUMP_abs               $CD80
 >$CDC0  41                         LOADL_qimm   ; inline operand = 1
  $CDC1  A8 CE 79                   STORE_abs              $79CE (input_repeat_mode)
  $CDC4  08                         LOADL_quick   ; inline operand = 8
  $CDC5  50                         LOADR_qimm   ; inline operand = 0
  $CDC6  C8                         UCMPGT
  $CDC7  D8 D0 CD                   JUMPF_abs              $CDD0
  $CDCA  08                         LOADL_quick   ; inline operand = 8
  $CDCB  D1                         DEC
 >$CDCC  28                         STORE_quick   ; inline operand = 8
  $CDCD  D6 DC CC                   JUMP_abs               $CCDC
 >$CDD0  3A                         PUSH_quick   ; inline operand = 10
  $CDD1  3D                         PUSH_quick   ; inline operand = 13
 >$CDD2  DE F2 FF                   LEAL_far               $FFF2
  $CDD5  B3                         PUSHL
  $CDD6  E9 4D CC 06                CALL_abs_imm1          $CC4D (format_num_padded) {bytecode}, $06
  $CDDA  D6 81 CD                   JUMP_abs               $CD81
 >$CDDD  41                         LOADL_qimm   ; inline operand = 1
  $CDDE  A8 CE 79                   STORE_abs              $79CE (input_repeat_mode)
  $CDE1  0A                         LOADL_quick   ; inline operand = 10
  $CDE2  D1                         DEC
  $CDE3  B3                         PUSHL
  $CDE4  08                         LOADL_quick   ; inline operand = 8
  $CDE5  B4                         POPR
  $CDE6  C6                         UCMPLT
  $CDE7  D8 EF CD                   JUMPF_abs              $CDEF
  $CDEA  08                         LOADL_quick   ; inline operand = 8
  $CDEB  D0                         INC
  $CDEC  D6 CC CD                   JUMP_abs               $CDCC
 >$CDEF  3A                         PUSH_quick   ; inline operand = 10
  $CDF0  3C                         PUSH_quick   ; inline operand = 12
  $CDF1  D6 D2 CD                   JUMP_abs               $CDD2

; ============================================================
; sub $CDF4   (frame_off=+0, body @ $CDF9)
; ============================================================
  $CDF9  3E                         PUSH_quick   ; inline operand = 14
  $CDFA  3D                         PUSH_quick   ; inline operand = 13
  $CDFB  3C                         PUSH_quick   ; inline operand = 12
  $CDFC  8E 24 DE                   PUSH_imm2              $DE24
  $CDFF  E9 35 CF 08                CALL_abs_imm1          $CF35 (draw_titled_de64) {bytecode}, $08
  $CE03  3E                         PUSH_quick   ; inline operand = 14
  $CE04  3D                         PUSH_quick   ; inline operand = 13
  $CE05  E9 89 CC 04                CALL_abs_imm1          $CC89 (input_number) {bytecode}, $04
  $CE09  CF                         RETURN

; ============================================================
; sub $CE0A   (frame_off=+0, body @ $CE0F)
; ============================================================
  $CE0F  3D                         PUSH_quick   ; inline operand = 13
  $CE10  61                         PUSH_qimm   ; inline operand = 1
  $CE11  3C                         PUSH_quick   ; inline operand = 12
  $CE12  E9 F4 CD 06                CALL_abs_imm1          $CDF4 (prompt_number) {bytecode}, $06
  $CE16  CF                         RETURN

; ============================================================
; sub $CE17   (frame_off=-2, body @ $CE1C)
; ============================================================
  $CE1C  60                         PUSH_qimm   ; inline operand = 0
  $CE1D  60                         PUSH_qimm   ; inline operand = 0
  $CE1E  8E E0 00                   PUSH_imm2              $00E0
  $CE21  A4 9E 79                   LOADL_abs              $799E (cursor_x)
  $CE24  53                         LOADR_qimm   ; inline operand = 3
  $CE25  BD                         LSHIFT
  $CE26  B3                         PUSHL
  $CE27  A4 A0 79                   LOADL_abs              $79A0 (cursor_y)
  $CE2A  53                         LOADR_qimm   ; inline operand = 3
  $CE2B  BD                         LSHIFT
  $CE2C  D1                         DEC
  $CE2D  58                         LOADR_qimm   ; inline operand = 8
  $CE2E  BD                         LSHIFT
  $CE2F  B4                         POPR
  $CE30  BB                         ADD
  $CE31  B3                         PUSHL
  $CE32  61                         PUSH_qimm   ; inline operand = 1
  $CE33  8D 19                      BYTE_PUSH_imm1         +25
  $CE35  E9 3F EE 0C                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0C
 >$CE39  60                         PUSH_qimm   ; inline operand = 0
  $CE3A  6F                         PUSH_qimm   ; inline operand = 15
  $CE3B  E9 3F EE 04                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $04
  $CE3F  D9 02 00 40 00 56 CE 80 00 52 CE 39 ... SWITCH_noncontig       count=2   ; .table 2 (key,target) + default (noncontiguous); SWITCH 64=>$CE56 128=>$CE52 default=>$CE39
 >$CE4C  8A 2F DE                   LOADL_imm2             $DE2F
  $CE4F  D6 5F CE                   JUMP_abs               $CE5F
 >$CE52  40                         LOADL_qimm   ; inline operand = 0
  $CE53  D6 57 CE                   JUMP_abs               $CE57
 >$CE56  41                         LOADL_qimm   ; inline operand = 1
 >$CE57  2B                         STORE_quick   ; inline operand = 11
  $CE58  0B                         LOADL_quick   ; inline operand = 11
  $CE59  D7 4C CE                   JUMPT_abs              $CE4C
  $CE5C  8A 31 DE                   LOADL_imm2             $DE31
 >$CE5F  B3                         PUSHL
  $CE60  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
  $CE64  60                         PUSH_qimm   ; inline operand = 0
  $CE65  60                         PUSH_qimm   ; inline operand = 0
  $CE66  60                         PUSH_qimm   ; inline operand = 0
  $CE67  60                         PUSH_qimm   ; inline operand = 0
  $CE68  60                         PUSH_qimm   ; inline operand = 0
  $CE69  8D 19                      BYTE_PUSH_imm1         +25
  $CE6B  E9 3F EE 0C                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0C
  $CE6F  0B                         LOADL_quick   ; inline operand = 11
  $CE70  CF                         RETURN

; ============================================================
; sub $CE71   (frame_off=-2, body @ $CE76)
; ============================================================
  $CE76  8E 33 DE                   PUSH_imm2              $DE33
  $CE79  E9 8B CF 02                CALL_abs_imm1          $CF8B (draw_label_de6c) {bytecode}, $02
  $CE7D  AC 99 CE                   CALL_abs               $CE99 (save_cursor_swap) {bytecode}
  $CE80  AC 17 CE                   CALL_abs               $CE17 (yes_no_input) {bytecode}
  $CE83  2B                         STORE_quick   ; inline operand = 11
  $CE84  AC B7 CE                   CALL_abs               $CEB7 (restore_cursor_swap) {bytecode}
  $CE87  0B                         LOADL_quick   ; inline operand = 11
  $CE88  CF                         RETURN

; ============================================================
; sub $CE89   (frame_off=+0, body @ $CE8E)
; ============================================================
  $CE8E  8E 3A DE                   PUSH_imm2              $DE3A (msg_is_this_all_right)
  $CE91  E9 8B CF 02                CALL_abs_imm1          $CF8B (draw_label_de6c) {bytecode}, $02
  $CE95  AC 71 CE                   CALL_abs               $CE71 (confirm_dialog) {bytecode}
  $CE98  CF                         RETURN

; ============================================================
; sub $CE99   (frame_off=+0, body @ $CE9E)
; ============================================================
  $CE9E  A4 9E 79                   LOADL_abs              $799E (cursor_x)
  $CEA1  A8 D2 79                   STORE_abs              $79D2 (temp_cursor_x)
  $CEA4  A4 A0 79                   LOADL_abs              $79A0 (cursor_y)
  $CEA7  A8 D4 79                   STORE_abs              $79D4 (temp_cursor_y)
  $CEAA  A4 C0 79                   LOADL_abs              $79C0 (saved_cursor_x)
  $CEAD  A8 9E 79                   STORE_abs              $799E (cursor_x)
  $CEB0  A4 C2 79                   LOADL_abs              $79C2 (saved_cursor_y)
  $CEB3  A8 A0 79                   STORE_abs              $79A0 (cursor_y)
  $CEB6  CF                         RETURN

; ============================================================
; sub $CEB7   (frame_off=+0, body @ $CEBC)
; ============================================================
  $CEBC  A4 9E 79                   LOADL_abs              $799E (cursor_x)
  $CEBF  A8 C0 79                   STORE_abs              $79C0 (saved_cursor_x)
  $CEC2  A4 A0 79                   LOADL_abs              $79A0 (cursor_y)
  $CEC5  A8 C2 79                   STORE_abs              $79C2 (saved_cursor_y)
  $CEC8  A4 D2 79                   LOADL_abs              $79D2 (temp_cursor_x)
  $CECB  A8 9E 79                   STORE_abs              $799E (cursor_x)
  $CECE  A4 D4 79                   LOADL_abs              $79D4 (temp_cursor_y)
  $CED1  A8 A0 79                   STORE_abs              $79A0 (cursor_y)
  $CED4  CF                         RETURN

; ============================================================
; sub $CED5   (frame_off=+0, body @ $CEDA)
; ============================================================
  $CEDA  AC 99 CE                   CALL_abs               $CE99 (save_cursor_swap) {bytecode}
  $CEDD  60                         PUSH_qimm   ; inline operand = 0
  $CEDE  60                         PUSH_qimm   ; inline operand = 0
  $CEDF  62                         PUSH_qimm   ; inline operand = 2
  $CEE0  8D 1C                      BYTE_PUSH_imm1         +28
  $CEE2  8D 15                      BYTE_PUSH_imm1         +21
  $CEE4  62                         PUSH_qimm   ; inline operand = 2
  $CEE5  67                         PUSH_qimm   ; inline operand = 7
  $CEE6  E9 3F EE 0E                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0E
  $CEEA  8E 4C DE                   PUSH_imm2              $DE4C
  $CEED  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
  $CEF1  AC B7 CE                   CALL_abs               $CEB7 (restore_cursor_swap) {bytecode}
  $CEF4  CF                         RETURN

; ============================================================
; sub $CEF5   (frame_off=+0, body @ $CEFA)
; ============================================================
  $CEFA  AC 99 CE                   CALL_abs               $CE99 (save_cursor_swap) {bytecode}
  $CEFD  60                         PUSH_qimm   ; inline operand = 0
  $CEFE  60                         PUSH_qimm   ; inline operand = 0
  $CEFF  64                         PUSH_qimm   ; inline operand = 4
  $CF00  8D 1C                      BYTE_PUSH_imm1         +28
  $CF02  8D 17                      BYTE_PUSH_imm1         +23
  $CF04  62                         PUSH_qimm   ; inline operand = 2
  $CF05  67                         PUSH_qimm   ; inline operand = 7
  $CF06  E9 3F EE 0E                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0E
  $CF0A  8E 54 DE                   PUSH_imm2              $DE54
  $CF0D  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
  $CF11  AC B7 CE                   CALL_abs               $CEB7 (restore_cursor_swap) {bytecode}
  $CF14  CF                         RETURN

; ============================================================
; sub $CF15   (frame_off=+0, body @ $CF1A)
; ============================================================
  $CF1A  AC 99 CE                   CALL_abs               $CE99 (save_cursor_swap) {bytecode}
  $CF1D  60                         PUSH_qimm   ; inline operand = 0
  $CF1E  60                         PUSH_qimm   ; inline operand = 0
  $CF1F  66                         PUSH_qimm   ; inline operand = 6
  $CF20  8D 1C                      BYTE_PUSH_imm1         +28
  $CF22  8D 15                      BYTE_PUSH_imm1         +21
  $CF24  62                         PUSH_qimm   ; inline operand = 2
  $CF25  67                         PUSH_qimm   ; inline operand = 7
  $CF26  E9 3F EE 0E                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0E
  $CF2A  8E 5C DE                   PUSH_imm2              $DE5C
  $CF2D  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
  $CF31  AC B7 CE                   CALL_abs               $CEB7 (restore_cursor_swap) {bytecode}
  $CF34  CF                         RETURN

; ============================================================
; sub $CF35   (frame_off=-2, body @ $CF3A)
; ============================================================
  $CF3A  AC 99 CE                   CALL_abs               $CE99 (save_cursor_swap) {bytecode}
  $CF3D  8E 64 DE                   PUSH_imm2              $DE64
  $CF40  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
  $CF44  DE 0D 00                   LEAL_far               $000D
  $CF47  2B                         STORE_quick   ; inline operand = 11
  $CF48  8E 23 C2                   PUSH_imm2              $C223 (render_text)
  $CF4B  3B                         PUSH_quick   ; inline operand = 11
  $CF4C  3C                         PUSH_quick   ; inline operand = 12
  $CF4D  E9 DB C4 06                CALL_abs_imm1          $C4DB (format_string) {bytecode}, $06
  $CF51  AC B7 CE                   CALL_abs               $CEB7 (restore_cursor_swap) {bytecode}
  $CF54  CF                         RETURN

; ============================================================
; sub $CF55   (frame_off=-2, body @ $CF5A)
; ============================================================
  $CF5A  AC 99 CE                   CALL_abs               $CE99 (save_cursor_swap) {bytecode}
  $CF5D  8E 68 DE                   PUSH_imm2              $DE68
  $CF60  E9 23 C2 02                CALL_abs_imm1          $C223 (render_text) {bytecode}, $02
  $CF64  DE 0D 00                   LEAL_far               $000D
  $CF67  2B                         STORE_quick   ; inline operand = 11
  $CF68  8E 23 C2                   PUSH_imm2              $C223 (render_text)
  $CF6B  3B                         PUSH_quick   ; inline operand = 11
  $CF6C  3C                         PUSH_quick   ; inline operand = 12
  $CF6D  E9 DB C4 06                CALL_abs_imm1          $C4DB (format_string) {bytecode}, $06
  $CF71  AC B7 CE                   CALL_abs               $CEB7 (restore_cursor_swap) {bytecode}
  $CF74  CF                         RETURN

; ============================================================
; sub $CF75   (frame_off=+0, body @ $CF7A)
; ============================================================
  $CF7A  AC 99 CE                   CALL_abs               $CE99 (save_cursor_swap) {bytecode}
  $CF7D  8E 6C DE                   PUSH_imm2              $DE6C
  $CF80  0D                         LOADL_quick   ; inline operand = 13
  $CF81  EA 02                      CALLPTR_imm1           $02
  $CF83  3C                         PUSH_quick   ; inline operand = 12
  $CF84  0D                         LOADL_quick   ; inline operand = 13
  $CF85  EA 02                      CALLPTR_imm1           $02
  $CF87  AC B7 CE                   CALL_abs               $CEB7 (restore_cursor_swap) {bytecode}
  $CF8A  CF                         RETURN

; ============================================================
; sub $CF8B   (frame_off=+0, body @ $CF90)
; ============================================================
  $CF90  8E 23 C2                   PUSH_imm2              $C223 (render_text)
  $CF93  3C                         PUSH_quick   ; inline operand = 12
  $CF94  E9 75 CF 04                CALL_abs_imm1          $CF75 (draw_labeled_de6c) {bytecode}, $04
  $CF98  CF                         RETURN

; ============================================================
; sub $CF99   (frame_off=+0, body @ $CF9E)
; ============================================================
  $CF9E  8E 23 C2                   PUSH_imm2              $C223 (render_text)
  $CFA1  3C                         PUSH_quick   ; inline operand = 12
  $CFA2  E9 75 CF 04                CALL_abs_imm1          $CF75 (draw_labeled_de6c) {bytecode}, $04
  $CFA6  CF                         RETURN

; ============================================================
; sub $CFA7   (frame_off=+0, body @ $CFAC)
; ============================================================
  $CFAC  AC 99 CE                   CALL_abs               $CE99 (save_cursor_swap) {bytecode}
  $CFAF  3D                         PUSH_quick   ; inline operand = 13
  $CFB0  3C                         PUSH_quick   ; inline operand = 12
  $CFB1  E9 3A C4 04                CALL_abs_imm1          $C43A (set_cursor_xy) {bytecode}, $04
  $CFB5  AC B7 CE                   CALL_abs               $CEB7 (restore_cursor_swap) {bytecode}
  $CFB8  CF                         RETURN

; ============================================================
; sub $CFB9   (frame_off=+0, body @ $CFBE)
; ============================================================
  $CFBE  60                         PUSH_qimm   ; inline operand = 0
  $CFBF  60                         PUSH_qimm   ; inline operand = 0
  $CFC0  8D 11                      BYTE_PUSH_imm1         +17
  $CFC2  8D 1C                      BYTE_PUSH_imm1         +28
  $CFC4  63                         PUSH_qimm   ; inline operand = 3
  $CFC5  62                         PUSH_qimm   ; inline operand = 2
  $CFC6  67                         PUSH_qimm   ; inline operand = 7
  $CFC7  E9 3F EE 0E                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $0E
  $CFCB  CF                         RETURN

; ============================================================
; sub $CFCC   (frame_off=+0, body @ $CFD1)
; ============================================================
  $CFD1  AC 7F DD                   CALL_abs               $DD7F {native}
  $CFD4  AC A6 DD                   CALL_abs               $DDA6 {native}
  $CFD7  CF                         RETURN

; ============================================================
; sub $CFD8   (frame_off=+0, body @ $CFDD)
; ============================================================
  $CFDD  6B                         PUSH_qimm   ; inline operand = 11
  $CFDE  8E 8F 79                   PUSH_imm2              $798F
  $CFE1  0C                         LOADL_quick   ; inline operand = 12
  $CFE2  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $CFE5  BC                         SUB
  $CFE6  8B 18                      BYTE_LOADR_imm1        +24
  $CFE8  B8                         UDIV
  $CFE9  8B 1B                      BYTE_LOADR_imm1        +27
  $CFEB  B5                         MULT
  $CFEC  8C EC 97                   LOADR_imm2             $97EC
  $CFEF  BB                         ADD
  $CFF0  B3                         PUSHL
  $CFF1  8E FB 00                   PUSH_imm2              $00FB
  $CFF4  61                         PUSH_qimm   ; inline operand = 1
  $CFF5  E9 DC F2 0A                CALL_abs_imm1          $F2DC (memcpy_banked) {native}, $0A
  $CFF9  8A 8F 79                   LOADL_imm2             $798F
  $CFFC  CF                         RETURN

; ============================================================
; sub $CFFD   (frame_off=+0, body @ $D002)
; ============================================================
  $D002  0C                         LOADL_quick   ; inline operand = 12
  $D003  8F 16                      BYTE_ADD_imm1          +22
  $D005  B0                         DEREF
  $D006  D8 10 D0                   JUMPF_abs              $D010
  $D009  0C                         LOADL_quick   ; inline operand = 12
  $D00A  8F 16                      BYTE_ADD_imm1          +22
  $D00C  B0                         DEREF
  $D00D  73                         ADD_qimm   ; inline operand = 3
  $D00E  D3                         BYTE_DEREF
  $D00F  CF                         RETURN
 >$D010  8A FF 00                   LOADL_imm2             $00FF
  $D013  CF                         RETURN

; ============================================================
; sub $D014   (frame_off=-3, body @ $D019)
; ============================================================
  $D019  0C                         LOADL_quick   ; inline operand = 12
  $D01A  B0                         DEREF
  $D01B  2B                         STORE_quick   ; inline operand = 11
  $D01C  40                         LOADL_qimm   ; inline operand = 0
  $D01D  A2 FD FF                   BYTE_STORE_far         $FFFD
  $D020  D6 2D D0                   JUMP_abs               $D02D
 >$D023  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $D026  D0                         INC
  $D027  A2 FD FF                   BYTE_STORE_far         $FFFD
  $D02A  0B                         LOADL_quick   ; inline operand = 11
  $D02B  B0                         DEREF
  $D02C  2B                         STORE_quick   ; inline operand = 11
 >$D02D  0B                         LOADL_quick   ; inline operand = 11
  $D02E  D7 23 D0                   JUMPT_abs              $D023
  $D031  A0 FD FF                   BYTE_LOADL_far         $FFFD
  $D034  CF                         RETURN

; ============================================================
; sub $D035   (frame_off=-4, body @ $D03A)
; ============================================================
  $D03A  0C                         LOADL_quick   ; inline operand = 12
  $D03B  B0                         DEREF
  $D03C  2B                         STORE_quick   ; inline operand = 11
  $D03D  40                         LOADL_qimm   ; inline operand = 0
  $D03E  2A                         STORE_quick   ; inline operand = 10
  $D03F  D6 4D D0                   JUMP_abs               $D04D
 >$D042  0B                         LOADL_quick   ; inline operand = 11
  $D043  8F 10                      BYTE_ADD_imm1          +16
  $D045  D3                         BYTE_DEREF
  $D046  CD                         SWAP
  $D047  0A                         LOADL_quick   ; inline operand = 10
  $D048  BB                         ADD
  $D049  2A                         STORE_quick   ; inline operand = 10
  $D04A  0B                         LOADL_quick   ; inline operand = 11
  $D04B  B0                         DEREF
  $D04C  2B                         STORE_quick   ; inline operand = 11
 >$D04D  0B                         LOADL_quick   ; inline operand = 11
  $D04E  D7 42 D0                   JUMPT_abs              $D042
  $D051  0A                         LOADL_quick   ; inline operand = 10
  $D052  CF                         RETURN

; ============================================================
; sub $D053   (frame_off=+0, body @ $D058)
; ============================================================
  $D058  3D                         PUSH_quick   ; inline operand = 13
  $D059  E9 FD CF 02                CALL_abs_imm1          $CFFD (subordinate_field3) {bytecode}, $02
  $D05D  B3                         PUSHL
  $D05E  3C                         PUSH_quick   ; inline operand = 12
  $D05F  E9 FD CF 02                CALL_abs_imm1          $CFFD (subordinate_field3) {bytecode}, $02
  $D063  B4                         POPR
  $D064  C0                         CMPEQ
  $D065  CF                         RETURN

; ============================================================
; sub $D066   (frame_off=+0, body @ $D06B)
; ============================================================
  $D06B  0C                         LOADL_quick   ; inline operand = 12
  $D06C  8F 16                      BYTE_ADD_imm1          +22
  $D06E  B0                         DEREF
  $D06F  D7 74 D0                   JUMPT_abs              $D074
  $D072  40                         LOADL_qimm   ; inline operand = 0
  $D073  CF                         RETURN
 >$D074  0C                         LOADL_quick   ; inline operand = 12
  $D075  8F 16                      BYTE_ADD_imm1          +22
  $D077  B0                         DEREF
  $D078  8F 11                      BYTE_ADD_imm1          +17
  $D07A  D3                         BYTE_DEREF
  $D07B  8B 3F                      BYTE_LOADR_imm1        +63
  $D07D  DA                         AND
  $D07E  53                         LOADR_qimm   ; inline operand = 3
  $D07F  C0                         CMPEQ
  $D080  CF                         RETURN

; ============================================================
; sub $D081   (frame_off=-2, body @ $D086)
; ============================================================
  $D086  0C                         LOADL_quick   ; inline operand = 12
  $D087  8F 16                      BYTE_ADD_imm1          +22
  $D089  B0                         DEREF
  $D08A  D7 8F D0                   JUMPT_abs              $D08F
  $D08D  40                         LOADL_qimm   ; inline operand = 0
  $D08E  CF                         RETURN
 >$D08F  40                         LOADL_qimm   ; inline operand = 0
  $D090  2B                         STORE_quick   ; inline operand = 11
 >$D091  0C                         LOADL_quick   ; inline operand = 12
  $D092  8F 16                      BYTE_ADD_imm1          +22
  $D094  B0                         DEREF
  $D095  73                         ADD_qimm   ; inline operand = 3
  $D096  D3                         BYTE_DEREF
  $D097  B3                         PUSHL
  $D098  0B                         LOADL_quick   ; inline operand = 11
  $D099  8C 31 72                   LOADR_imm2             $7231 (player_slots)
  $D09C  BB                         ADD
  $D09D  D3                         BYTE_DEREF
  $D09E  B4                         POPR
  $D09F  C0                         CMPEQ
  $D0A0  D8 A5 D0                   JUMPF_abs              $D0A5
  $D0A3  41                         LOADL_qimm   ; inline operand = 1
  $D0A4  CF                         RETURN
 >$D0A5  0B                         LOADL_quick   ; inline operand = 11
  $D0A6  D0                         INC
  $D0A7  2B                         STORE_quick   ; inline operand = 11
  $D0A8  0B                         LOADL_quick   ; inline operand = 11
  $D0A9  57                         LOADR_qimm   ; inline operand = 7
  $D0AA  C6                         UCMPLT
  $D0AB  D7 91 D0                   JUMPT_abs              $D091
  $D0AE  40                         LOADL_qimm   ; inline operand = 0
  $D0AF  CF                         RETURN

; ============================================================
; sub $D0B0   (frame_off=-4, body @ $D0B5)
; ============================================================
  $D0B5  40                         LOADL_qimm   ; inline operand = 0
  $D0B6  2A                         STORE_quick   ; inline operand = 10
  $D0B7  0C                         LOADL_quick   ; inline operand = 12
  $D0B8  72                         ADD_qimm   ; inline operand = 2
 >$D0B9  B0                         DEREF
  $D0BA  2B                         STORE_quick   ; inline operand = 11
  $D0BB  0B                         LOADL_quick   ; inline operand = 11
  $D0BC  D7 C1 D0                   JUMPT_abs              $D0C1
  $D0BF  0A                         LOADL_quick   ; inline operand = 10
  $D0C0  CF                         RETURN
 >$D0C1  0A                         LOADL_quick   ; inline operand = 10
  $D0C2  D0                         INC
  $D0C3  2A                         STORE_quick   ; inline operand = 10
  $D0C4  0B                         LOADL_quick   ; inline operand = 11
  $D0C5  D6 B9 D0                   JUMP_abs               $D0B9

; ============================================================
; sub $D0C8   (frame_off=-10, body @ $D0CD)
; ============================================================
  $D0CD  68                         PUSH_qimm   ; inline operand = 8
  $D0CE  DE F6 FF                   LEAL_far               $FFF6
  $D0D1  B3                         PUSHL
  $D0D2  0C                         LOADL_quick   ; inline operand = 12
  $D0D3  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $D0D6  BC                         SUB
  $D0D7  8B 18                      BYTE_LOADR_imm1        +24
  $D0D9  B8                         UDIV
  $D0DA  8B 1B                      BYTE_LOADR_imm1        +27
  $D0DC  B5                         MULT
  $D0DD  8C FE 97                   LOADR_imm2             $97FE
  $D0E0  BB                         ADD
  $D0E1  B3                         PUSHL
  $D0E2  8E FB 00                   PUSH_imm2              $00FB
  $D0E5  61                         PUSH_qimm   ; inline operand = 1
  $D0E6  E9 DC F2 0A                CALL_abs_imm1          $F2DC (memcpy_banked) {native}, $0A
  $D0EA  DE F6 FF                   LEAL_far               $FFF6
 >$D0ED  2B                         STORE_quick   ; inline operand = 11
  $D0EE  0B                         LOADL_quick   ; inline operand = 11
  $D0EF  D3                         BYTE_DEREF
  $D0F0  8C FF 00                   LOADR_imm2             $00FF
  $D0F3  C1                         CMPNE
  $D0F4  D7 F9 D0                   JUMPT_abs              $D0F9
  $D0F7  40                         LOADL_qimm   ; inline operand = 0
  $D0F8  CF                         RETURN
 >$D0F9  0D                         LOADL_quick   ; inline operand = 13
  $D0FA  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $D0FD  BC                         SUB
  $D0FE  8B 18                      BYTE_LOADR_imm1        +24
  $D100  B8                         UDIV
  $D101  B3                         PUSHL
  $D102  0B                         LOADL_quick   ; inline operand = 11
  $D103  D3                         BYTE_DEREF
  $D104  B4                         POPR
  $D105  C0                         CMPEQ
  $D106  D8 0B D1                   JUMPF_abs              $D10B
  $D109  41                         LOADL_qimm   ; inline operand = 1
  $D10A  CF                         RETURN
 >$D10B  0B                         LOADL_quick   ; inline operand = 11
  $D10C  D0                         INC
  $D10D  D6 ED D0                   JUMP_abs               $D0ED

; ============================================================
; sub $D110   (frame_off=+0, body @ $D115)
; ============================================================
  $D115  A5 F6 71                   BYTE_LOADL_abs         $71F6 (scenario)
  $D118  53                         LOADR_qimm   ; inline operand = 3
  $D119  B8                         UDIV
  $D11A  D9 03 00 01 00 2B D1 02 00 2D D1 03 ... SWITCH_noncontig       count=3   ; .table 3 (key,target) + default (noncontiguous); SWITCH 1=>$D12B 2=>$D12D 3=>$D12F default=>$D131
 >$D12B  40                         LOADL_qimm   ; inline operand = 0
  $D12C  CF                         RETURN
 >$D12D  41                         LOADL_qimm   ; inline operand = 1
  $D12E  CF                         RETURN
 >$D12F  42                         LOADL_qimm   ; inline operand = 2
  $D130  CF                         RETURN
 >$D131  43                         LOADL_qimm   ; inline operand = 3
  $D132  CF                         RETURN

; ============================================================
; sub $D134   (frame_off=+0, body @ $D139)
; ============================================================
  $D139  8E F8 00                   PUSH_imm2              $00F8
  $D13C  0E                         LOADL_quick   ; inline operand = 14
  $D13D  8B 14                      BYTE_LOADR_imm1        +20
  $D13F  B5                         MULT
  $D140  8C 04 A0                   LOADR_imm2             $A004
  $D143  BB                         ADD
  $D144  B3                         PUSHL
  $D145  0F                         LOADL_quick   ; inline operand = 15
  $D146  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $D149  BC                         SUB
  $D14A  8B 18                      BYTE_LOADR_imm1        +24
  $D14C  B8                         UDIV
  $D14D  5A                         LOADR_qimm   ; inline operand = 10
  $D14E  B5                         MULT
  $D14F  8C E8 A2                   LOADR_imm2             $A2E8
  $D152  BB                         ADD
  $D153  B3                         PUSHL
  $D154  62                         PUSH_qimm   ; inline operand = 2
  $D155  65                         PUSH_qimm   ; inline operand = 5
  $D156  3D                         PUSH_quick   ; inline operand = 13
  $D157  3C                         PUSH_quick   ; inline operand = 12
  $D158  68                         PUSH_qimm   ; inline operand = 8
  $D159  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $D15D  CF                         RETURN

; ============================================================
; sub $D15E   (frame_off=-3, body @ $D163)
; ============================================================
  $D163  0C                         LOADL_quick   ; inline operand = 12
  $D164  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $D167  BC                         SUB
  $D168  8B 12                      BYTE_LOADR_imm1        +18
  $D16A  B8                         UDIV
  $D16B  8B 18                      BYTE_LOADR_imm1        +24
  $D16D  B5                         MULT
  $D16E  8C 04 80                   LOADR_imm2             $8004
  $D171  BB                         ADD
  $D172  85 FD                      STORE_near             $FD
  $D174  61                         PUSH_qimm   ; inline operand = 1
  $D175  DE FF FF                   LEAL_far               $FFFF
  $D178  B3                         PUSHL
  $D179  81 FD                      LOADL_near             $FD
  $D17B  1D                         LOADR_quick   ; inline operand = 13
  $D17C  BB                         ADD
  $D17D  8F 14                      BYTE_ADD_imm1          +20
  $D17F  B3                         PUSHL
  $D180  8E FB 00                   PUSH_imm2              $00FB
  $D183  61                         PUSH_qimm   ; inline operand = 1
  $D184  E9 DC F2 0A                CALL_abs_imm1          $F2DC (memcpy_banked) {native}, $0A
  $D188  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $D18B  CF                         RETURN

; ============================================================
; sub $D18C   (frame_off=-3, body @ $D191)
; ============================================================
  $D191  0C                         LOADL_quick   ; inline operand = 12
  $D192  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $D195  BC                         SUB
  $D196  8B 12                      BYTE_LOADR_imm1        +18
  $D198  B8                         UDIV
  $D199  8B 18                      BYTE_LOADR_imm1        +24
  $D19B  B5                         MULT
  $D19C  8C 04 80                   LOADR_imm2             $8004
  $D19F  BB                         ADD
  $D1A0  85 FD                      STORE_near             $FD
  $D1A2  61                         PUSH_qimm   ; inline operand = 1
  $D1A3  DE FF FF                   LEAL_far               $FFFF
  $D1A6  B3                         PUSHL
  $D1A7  81 FD                      LOADL_near             $FD
  $D1A9  8F 17                      BYTE_ADD_imm1          +23
  $D1AB  B3                         PUSHL
  $D1AC  8E FB 00                   PUSH_imm2              $00FB
  $D1AF  61                         PUSH_qimm   ; inline operand = 1
  $D1B0  E9 DC F2 0A                CALL_abs_imm1          $F2DC (memcpy_banked) {native}, $0A
  $D1B4  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $D1B7  CF                         RETURN

; ============================================================
; sub $D1B8   (frame_off=+0, body @ $D1BD)
; ============================================================
  $D1BD  8D 10                      BYTE_PUSH_imm1         +16
  $D1BF  8E D6 79                   PUSH_imm2              $79D6
  $D1C2  0C                         LOADL_quick   ; inline operand = 12
  $D1C3  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $D1C6  BC                         SUB
  $D1C7  8B 12                      BYTE_LOADR_imm1        +18
  $D1C9  B8                         UDIV
  $D1CA  8B 18                      BYTE_LOADR_imm1        +24
  $D1CC  B5                         MULT
  $D1CD  8C 04 80                   LOADR_imm2             $8004
  $D1D0  BB                         ADD
  $D1D1  B3                         PUSHL
  $D1D2  8E FB 00                   PUSH_imm2              $00FB
  $D1D5  61                         PUSH_qimm   ; inline operand = 1
  $D1D6  E9 DC F2 0A                CALL_abs_imm1          $F2DC (memcpy_banked) {native}, $0A
  $D1DA  8A D6 79                   LOADL_imm2             $79D6
  $D1DD  CF                         RETURN

; ============================================================
; sub $D1DE   (frame_off=-2, body @ $D1E3)
; ============================================================
  $D1E3  0C                         LOADL_quick   ; inline operand = 12
  $D1E4  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $D1E7  BC                         SUB
  $D1E8  8B 12                      BYTE_LOADR_imm1        +18
  $D1EA  B8                         UDIV
  $D1EB  8B 18                      BYTE_LOADR_imm1        +24
  $D1ED  B5                         MULT
  $D1EE  8C 04 80                   LOADR_imm2             $8004
  $D1F1  BB                         ADD
  $D1F2  2B                         STORE_quick   ; inline operand = 11
  $D1F3  0B                         LOADL_quick   ; inline operand = 11
  $D1F4  8F 14                      BYTE_ADD_imm1          +20
  $D1F6  CF                         RETURN

; ============================================================
; sub $D1F7   (frame_off=-2, body @ $D1FC)
; ============================================================
  $D1FC  A0 0B 00                   BYTE_LOADL_far         $000B
  $D1FF  D7 06 D2                   JUMPT_abs              $D206
  $D202  8A ED 77                   LOADL_imm2             $77ED
  $D205  CF                         RETURN
 >$D206  8A ED 77                   LOADL_imm2             $77ED
  $D209  D6 0E D2                   JUMP_abs               $D20E
 >$D20C  0B                         LOADL_quick   ; inline operand = 11
  $D20D  77                         ADD_qimm   ; inline operand = 7
 >$D20E  2B                         STORE_quick   ; inline operand = 11
  $D20F  0B                         LOADL_quick   ; inline operand = 11
  $D210  B0                         DEREF
  $D211  D7 0C D2                   JUMPT_abs              $D20C
  $D214  0B                         LOADL_quick   ; inline operand = 11
  $D215  77                         ADD_qimm   ; inline operand = 7
  $D216  2B                         STORE_quick   ; inline operand = 11
  $D217  CF                         RETURN

; ============================================================
; sub $D218   (frame_off=+0, body @ $D21D)
; ============================================================
  $D21D  8E C0 00                   PUSH_imm2              $00C0
  $D220  0C                         LOADL_quick   ; inline operand = 12
  $D221  8F 11                      BYTE_ADD_imm1          +17
  $D223  B4                         POPR
  $D224  B3                         PUSHL
  $D225  D3                         BYTE_DEREF
  $D226  DA                         AND
  $D227  D4                         BYTE_POPSTORE
  $D228  A3 0D 00                   BYTE_PUSH_far          $000D
  $D22B  0C                         LOADL_quick   ; inline operand = 12
  $D22C  8F 11                      BYTE_ADD_imm1          +17
  $D22E  B4                         POPR
  $D22F  B3                         PUSHL
  $D230  D3                         BYTE_DEREF
  $D231  DB                         OR
  $D232  D4                         BYTE_POPSTORE
  $D233  CF                         RETURN

; ============================================================
; sub $D234   (frame_off=-8, body @ $D239)
; ============================================================
  $D239  63                         PUSH_qimm   ; inline operand = 3
  $D23A  DE F8 FF                   LEAL_far               $FFF8
  $D23D  B3                         PUSHL
  $D23E  0C                         LOADL_quick   ; inline operand = 12
  $D23F  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $D242  BC                         SUB
  $D243  8B 12                      BYTE_LOADR_imm1        +18
  $D245  B8                         UDIV
  $D246  8B 18                      BYTE_LOADR_imm1        +24
  $D248  B5                         MULT
  $D249  8C 18 80                   LOADR_imm2             $8018
  $D24C  BB                         ADD
  $D24D  B3                         PUSHL
  $D24E  8E FB 00                   PUSH_imm2              $00FB
  $D251  61                         PUSH_qimm   ; inline operand = 1
  $D252  E9 DC F2 0A                CALL_abs_imm1          $F2DC (memcpy_banked) {native}, $0A
  $D256  DE F8 FF                   LEAL_far               $FFF8
  $D259  2A                         STORE_quick   ; inline operand = 10
  $D25A  0A                         LOADL_quick   ; inline operand = 10
  $D25B  D3                         BYTE_DEREF
  $D25C  A2 FB FF                   BYTE_STORE_far         $FFFB
  $D25F  43                         LOADL_qimm   ; inline operand = 3
  $D260  2B                         STORE_quick   ; inline operand = 11
 >$D261  0A                         LOADL_quick   ; inline operand = 10
  $D262  D3                         BYTE_DEREF
  $D263  B3                         PUSHL
  $D264  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $D267  B4                         POPR
  $D268  C6                         UCMPLT
  $D269  D8 71 D2                   JUMPF_abs              $D271
  $D26C  0A                         LOADL_quick   ; inline operand = 10
  $D26D  D3                         BYTE_DEREF
  $D26E  A2 FB FF                   BYTE_STORE_far         $FFFB
 >$D271  0A                         LOADL_quick   ; inline operand = 10
  $D272  D0                         INC
  $D273  2A                         STORE_quick   ; inline operand = 10
  $D274  0B                         LOADL_quick   ; inline operand = 11
  $D275  D1                         DEC
  $D276  2B                         STORE_quick   ; inline operand = 11
  $D277  0B                         LOADL_quick   ; inline operand = 11
  $D278  D7 61 D2                   JUMPT_abs              $D261
  $D27B  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $D27E  CF                         RETURN

; ============================================================
; sub $D27F   (frame_off=-4, body @ $D284)
; ============================================================
  $D284  8A 31 72                   LOADL_imm2             $7231 (player_slots)
  $D287  2B                         STORE_quick   ; inline operand = 11
  $D288  47                         LOADL_qimm   ; inline operand = 7
  $D289  2A                         STORE_quick   ; inline operand = 10
 >$D28A  0C                         LOADL_quick   ; inline operand = 12
  $D28B  73                         ADD_qimm   ; inline operand = 3
  $D28C  D3                         BYTE_DEREF
  $D28D  B3                         PUSHL
  $D28E  0B                         LOADL_quick   ; inline operand = 11
  $D28F  D0                         INC
  $D290  2B                         STORE_quick   ; inline operand = 11
  $D291  D1                         DEC
  $D292  D3                         BYTE_DEREF
  $D293  B4                         POPR
  $D294  C0                         CMPEQ
  $D295  D8 9A D2                   JUMPF_abs              $D29A
  $D298  41                         LOADL_qimm   ; inline operand = 1
  $D299  CF                         RETURN
 >$D29A  0A                         LOADL_quick   ; inline operand = 10
  $D29B  D1                         DEC
  $D29C  2A                         STORE_quick   ; inline operand = 10
  $D29D  0A                         LOADL_quick   ; inline operand = 10
  $D29E  D7 8A D2                   JUMPT_abs              $D28A
  $D2A1  40                         LOADL_qimm   ; inline operand = 0
  $D2A2  CF                         RETURN

; ============================================================
; sub $D2A3   (frame_off=-6, body @ $D2A8)
; ============================================================
  $D2A8  0C                         LOADL_quick   ; inline operand = 12
  $D2A9  8F 11                      BYTE_ADD_imm1          +17
  $D2AB  D3                         BYTE_DEREF
  $D2AC  8B 3F                      BYTE_LOADR_imm1        +63
  $D2AE  DA                         AND
  $D2AF  53                         LOADR_qimm   ; inline operand = 3
  $D2B0  C0                         CMPEQ
  $D2B1  D7 B6 D2                   JUMPT_abs              $D2B6
  $D2B4  40                         LOADL_qimm   ; inline operand = 0
  $D2B5  CF                         RETURN
 >$D2B6  8A 3A 73                   LOADL_imm2             $733A (prefecture_array)
  $D2B9  2B                         STORE_quick   ; inline operand = 11
  $D2BA  40                         LOADL_qimm   ; inline operand = 0
  $D2BB  29                         STORE_quick   ; inline operand = 9
  $D2BC  89 31                      BYTE_LOADL_imm1        +49
  $D2BE  2A                         STORE_quick   ; inline operand = 10
 >$D2BF  0B                         LOADL_quick   ; inline operand = 11
  $D2C0  8F 16                      BYTE_ADD_imm1          +22
  $D2C2  B0                         DEREF
  $D2C3  D8 DD D2                   JUMPF_abs              $D2DD
  $D2C6  0C                         LOADL_quick   ; inline operand = 12
  $D2C7  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $D2CA  BC                         SUB
  $D2CB  8B 12                      BYTE_LOADR_imm1        +18
  $D2CD  B8                         UDIV
  $D2CE  B3                         PUSHL
  $D2CF  0B                         LOADL_quick   ; inline operand = 11
  $D2D0  8F 16                      BYTE_ADD_imm1          +22
  $D2D2  B0                         DEREF
  $D2D3  73                         ADD_qimm   ; inline operand = 3
  $D2D4  D3                         BYTE_DEREF
  $D2D5  B4                         POPR
  $D2D6  C0                         CMPEQ
  $D2D7  D8 DD D2                   JUMPF_abs              $D2DD
  $D2DA  09                         LOADL_quick   ; inline operand = 9
  $D2DB  D0                         INC
  $D2DC  29                         STORE_quick   ; inline operand = 9
 >$D2DD  0B                         LOADL_quick   ; inline operand = 11
  $D2DE  8F 18                      BYTE_ADD_imm1          +24
  $D2E0  2B                         STORE_quick   ; inline operand = 11
  $D2E1  0A                         LOADL_quick   ; inline operand = 10
  $D2E2  D1                         DEC
  $D2E3  2A                         STORE_quick   ; inline operand = 10
  $D2E4  0A                         LOADL_quick   ; inline operand = 10
  $D2E5  D7 BF D2                   JUMPT_abs              $D2BF
  $D2E8  09                         LOADL_quick   ; inline operand = 9
  $D2E9  CF                         RETURN

; ============================================================
; sub $D2EA   (frame_off=+0, body @ $D2EF)
; ============================================================
  $D2EF  0C                         LOADL_quick   ; inline operand = 12
  $D2F0  74                         ADD_qimm   ; inline operand = 4
  $D2F1  B0                         DEREF
  $D2F2  CF                         RETURN

; ============================================================
; sub $D2F3   (frame_off=+0, body @ $D2F8)
; ============================================================
  $D2F8  0C                         LOADL_quick   ; inline operand = 12
  $D2F9  72                         ADD_qimm   ; inline operand = 2
  $D2FA  B0                         DEREF
  $D2FB  CF                         RETURN

; ============================================================
; sub $D2FC   (frame_off=+0, body @ $D301)
; ============================================================
  $D301  0C                         LOADL_quick   ; inline operand = 12
  $D302  B0                         DEREF
  $D303  CF                         RETURN

; ============================================================
; sub $D304   (frame_off=+0, body @ $D309)
; ============================================================
  $D309  0C                         LOADL_quick   ; inline operand = 12
  $D30A  D7 0F D3                   JUMPT_abs              $D30F
  $D30D  40                         LOADL_qimm   ; inline operand = 0
  $D30E  CF                         RETURN
 >$D30F  0C                         LOADL_quick   ; inline operand = 12
  $D310  8F 11                      BYTE_ADD_imm1          +17
  $D312  D3                         BYTE_DEREF
  $D313  8B 3F                      BYTE_LOADR_imm1        +63
  $D315  DA                         AND
  $D316  53                         LOADR_qimm   ; inline operand = 3
  $D317  C0                         CMPEQ
  $D318  D7 29 D3                   JUMPT_abs              $D329
  $D31B  0C                         LOADL_quick   ; inline operand = 12
  $D31C  8F 11                      BYTE_ADD_imm1          +17
  $D31E  D3                         BYTE_DEREF
  $D31F  8B 3F                      BYTE_LOADR_imm1        +63
  $D321  DA                         AND
  $D322  D8 29 D3                   JUMPF_abs              $D329
  $D325  40                         LOADL_qimm   ; inline operand = 0
  $D326  D6 2A D3                   JUMP_abs               $D32A
 >$D329  41                         LOADL_qimm   ; inline operand = 1
 >$D32A  CF                         RETURN

; ============================================================
; sub $D32B   (frame_off=-7, body @ $D330)
; ============================================================
  $D330  0C                         LOADL_quick   ; inline operand = 12
  $D331  D7 36 D3                   JUMPT_abs              $D336
  $D334  40                         LOADL_qimm   ; inline operand = 0
  $D335  CF                         RETURN
 >$D336  40                         LOADL_qimm   ; inline operand = 0
  $D337  2A                         STORE_quick   ; inline operand = 10
  $D338  63                         PUSH_qimm   ; inline operand = 3
  $D339  DE F9 FF                   LEAL_far               $FFF9
  $D33C  B3                         PUSHL
  $D33D  0C                         LOADL_quick   ; inline operand = 12
  $D33E  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $D341  BC                         SUB
  $D342  8B 12                      BYTE_LOADR_imm1        +18
  $D344  B8                         UDIV
  $D345  8B 18                      BYTE_LOADR_imm1        +24
  $D347  B5                         MULT
  $D348  8C 18 80                   LOADR_imm2             $8018
  $D34B  BB                         ADD
  $D34C  B3                         PUSHL
  $D34D  8E FB 00                   PUSH_imm2              $00FB
  $D350  61                         PUSH_qimm   ; inline operand = 1
  $D351  E9 DC F2 0A                CALL_abs_imm1          $F2DC (memcpy_banked) {native}, $0A
  $D355  40                         LOADL_qimm   ; inline operand = 0
  $D356  2B                         STORE_quick   ; inline operand = 11
 >$D357  DE F9 FF                   LEAL_far               $FFF9
  $D35A  B3                         PUSHL
  $D35B  0B                         LOADL_quick   ; inline operand = 11
  $D35C  B4                         POPR
  $D35D  BB                         ADD
  $D35E  D3                         BYTE_DEREF
  $D35F  CD                         SWAP
  $D360  0A                         LOADL_quick   ; inline operand = 10
  $D361  BB                         ADD
  $D362  2A                         STORE_quick   ; inline operand = 10
  $D363  0B                         LOADL_quick   ; inline operand = 11
  $D364  D0                         INC
  $D365  2B                         STORE_quick   ; inline operand = 11
  $D366  0B                         LOADL_quick   ; inline operand = 11
  $D367  53                         LOADR_qimm   ; inline operand = 3
  $D368  C6                         UCMPLT
  $D369  D7 57 D3                   JUMPT_abs              $D357
  $D36C  0A                         LOADL_quick   ; inline operand = 10
  $D36D  CF                         RETURN

; ============================================================
; sub $D36E   (frame_off=-86, body @ $D373)
; ============================================================
  $D373  40                         LOADL_qimm   ; inline operand = 0
  $D374  25                         STORE_quick   ; inline operand = 5
  $D375  0C                         LOADL_quick   ; inline operand = 12
  $D376  2B                         STORE_quick   ; inline operand = 11
  $D377  2A                         STORE_quick   ; inline operand = 10
  $D378  0D                         LOADL_quick   ; inline operand = 13
  $D379  D7 7D D3                   JUMPT_abs              $D37D
  $D37C  CF                         RETURN
 >$D37D  40                         LOADL_qimm   ; inline operand = 0
  $D37E  D6 9F D3                   JUMP_abs               $D39F
 >$D381  0A                         LOADL_quick   ; inline operand = 10
  $D382  B0                         DEREF
  $D383  B3                         PUSHL
  $D384  E9 04 D3 02                CALL_abs_imm1          $D304 (is_officer_free) {bytecode}, $02
  $D388  D8 9A D3                   JUMPF_abs              $D39A
  $D38B  41                         LOADL_qimm   ; inline operand = 1
  $D38C  25                         STORE_quick   ; inline operand = 5
  $D38D  0B                         LOADL_quick   ; inline operand = 11
  $D38E  B0                         DEREF
  $D38F  29                         STORE_quick   ; inline operand = 9
  $D390  3B                         PUSH_quick   ; inline operand = 11
  $D391  0A                         LOADL_quick   ; inline operand = 10
  $D392  B0                         DEREF
  $D393  B1                         POPSTORE
  $D394  3A                         PUSH_quick   ; inline operand = 10
  $D395  09                         LOADL_quick   ; inline operand = 9
  $D396  B1                         POPSTORE
  $D397  0B                         LOADL_quick   ; inline operand = 11
  $D398  72                         ADD_qimm   ; inline operand = 2
  $D399  2B                         STORE_quick   ; inline operand = 11
 >$D39A  0A                         LOADL_quick   ; inline operand = 10
  $D39B  72                         ADD_qimm   ; inline operand = 2
  $D39C  2A                         STORE_quick   ; inline operand = 10
  $D39D  08                         LOADL_quick   ; inline operand = 8
  $D39E  D0                         INC
 >$D39F  28                         STORE_quick   ; inline operand = 8
  $D3A0  08                         LOADL_quick   ; inline operand = 8
  $D3A1  1D                         LOADR_quick   ; inline operand = 13
  $D3A2  C6                         UCMPLT
  $D3A3  D7 81 D3                   JUMPT_abs              $D381
  $D3A6  05                         LOADL_quick   ; inline operand = 5
  $D3A7  D8 BD D3                   JUMPF_abs              $D3BD
 >$D3AA  0C                         LOADL_quick   ; inline operand = 12
  $D3AB  B0                         DEREF
  $D3AC  B3                         PUSHL
  $D3AD  E9 04 D3 02                CALL_abs_imm1          $D304 (is_officer_free) {bytecode}, $02
  $D3B1  D8 BD D3                   JUMPF_abs              $D3BD
  $D3B4  0C                         LOADL_quick   ; inline operand = 12
  $D3B5  72                         ADD_qimm   ; inline operand = 2
  $D3B6  2C                         STORE_quick   ; inline operand = 12
  $D3B7  0D                         LOADL_quick   ; inline operand = 13
  $D3B8  D1                         DEC
  $D3B9  2D                         STORE_quick   ; inline operand = 13
  $D3BA  D6 AA D3                   JUMP_abs               $D3AA
 >$D3BD  40                         LOADL_qimm   ; inline operand = 0
  $D3BE  28                         STORE_quick   ; inline operand = 8
  $D3BF  0C                         LOADL_quick   ; inline operand = 12
  $D3C0  2B                         STORE_quick   ; inline operand = 11
  $D3C1  D6 DB D3                   JUMP_abs               $D3DB
 >$D3C4  DE AC FF                   LEAL_far               $FFAC
  $D3C7  B3                         PUSHL
  $D3C8  08                         LOADL_quick   ; inline operand = 8
  $D3C9  D2                         LSHIFT1
  $D3CA  B4                         POPR
  $D3CB  BB                         ADD
  $D3CC  B3                         PUSHL
  $D3CD  0B                         LOADL_quick   ; inline operand = 11
  $D3CE  B0                         DEREF
  $D3CF  B3                         PUSHL
  $D3D0  E9 2B D3 02                CALL_abs_imm1          $D32B (sum_char_stat3) {bytecode}, $02
  $D3D4  B1                         POPSTORE
  $D3D5  0B                         LOADL_quick   ; inline operand = 11
  $D3D6  72                         ADD_qimm   ; inline operand = 2
  $D3D7  2B                         STORE_quick   ; inline operand = 11
  $D3D8  08                         LOADL_quick   ; inline operand = 8
  $D3D9  D0                         INC
  $D3DA  28                         STORE_quick   ; inline operand = 8
 >$D3DB  08                         LOADL_quick   ; inline operand = 8
  $D3DC  1D                         LOADR_quick   ; inline operand = 13
  $D3DD  C6                         UCMPLT
  $D3DE  D7 C4 D3                   JUMPT_abs              $D3C4
  $D3E1  40                         LOADL_qimm   ; inline operand = 0
  $D3E2  D6 53 D4                   JUMP_abs               $D453
 >$D3E5  0C                         LOADL_quick   ; inline operand = 12
  $D3E6  2B                         STORE_quick   ; inline operand = 11
  $D3E7  2A                         STORE_quick   ; inline operand = 10
  $D3E8  0A                         LOADL_quick   ; inline operand = 10
  $D3E9  72                         ADD_qimm   ; inline operand = 2
  $D3EA  2A                         STORE_quick   ; inline operand = 10
  $D3EB  0D                         LOADL_quick   ; inline operand = 13
  $D3EC  18                         LOADR_quick   ; inline operand = 8
  $D3ED  BC                         SUB
  $D3EE  27                         STORE_quick   ; inline operand = 7
  $D3EF  40                         LOADL_qimm   ; inline operand = 0
  $D3F0  26                         STORE_quick   ; inline operand = 6
  $D3F1  D6 4D D4                   JUMP_abs               $D44D
 >$D3F4  0A                         LOADL_quick   ; inline operand = 10
  $D3F5  B0                         DEREF
  $D3F6  D8 51 D4                   JUMPF_abs              $D451
  $D3F9  DE AC FF                   LEAL_far               $FFAC
  $D3FC  B3                         PUSHL
  $D3FD  06                         LOADL_quick   ; inline operand = 6
  $D3FE  D0                         INC
  $D3FF  D2                         LSHIFT1
  $D400  B4                         POPR
  $D401  BB                         ADD
  $D402  B0                         DEREF
  $D403  B3                         PUSHL
  $D404  DE AC FF                   LEAL_far               $FFAC
  $D407  B3                         PUSHL
  $D408  06                         LOADL_quick   ; inline operand = 6
  $D409  D2                         LSHIFT1
  $D40A  B4                         POPR
  $D40B  BB                         ADD
  $D40C  B0                         DEREF
  $D40D  85 AA                      STORE_near             $AA
  $D40F  B4                         POPR
  $D410  C6                         UCMPLT
  $D411  D8 3F D4                   JUMPF_abs              $D43F
  $D414  DE AC FF                   LEAL_far               $FFAC
  $D417  B3                         PUSHL
  $D418  06                         LOADL_quick   ; inline operand = 6
  $D419  D2                         LSHIFT1
  $D41A  B4                         POPR
  $D41B  BB                         ADD
  $D41C  B3                         PUSHL
  $D41D  DE AC FF                   LEAL_far               $FFAC
  $D420  B3                         PUSHL
  $D421  06                         LOADL_quick   ; inline operand = 6
  $D422  D0                         INC
  $D423  D2                         LSHIFT1
  $D424  B4                         POPR
  $D425  BB                         ADD
  $D426  B0                         DEREF
  $D427  B1                         POPSTORE
  $D428  DE AC FF                   LEAL_far               $FFAC
  $D42B  B3                         PUSHL
  $D42C  06                         LOADL_quick   ; inline operand = 6
  $D42D  D0                         INC
  $D42E  D2                         LSHIFT1
  $D42F  B4                         POPR
  $D430  BB                         ADD
  $D431  B3                         PUSHL
  $D432  81 AA                      LOADL_near             $AA
  $D434  B1                         POPSTORE
  $D435  0A                         LOADL_quick   ; inline operand = 10
  $D436  B0                         DEREF
  $D437  29                         STORE_quick   ; inline operand = 9
  $D438  3A                         PUSH_quick   ; inline operand = 10
  $D439  0B                         LOADL_quick   ; inline operand = 11
  $D43A  B0                         DEREF
  $D43B  B1                         POPSTORE
  $D43C  3B                         PUSH_quick   ; inline operand = 11
  $D43D  09                         LOADL_quick   ; inline operand = 9
  $D43E  B1                         POPSTORE
 >$D43F  0B                         LOADL_quick   ; inline operand = 11
  $D440  72                         ADD_qimm   ; inline operand = 2
  $D441  2B                         STORE_quick   ; inline operand = 11
  $D442  0A                         LOADL_quick   ; inline operand = 10
  $D443  72                         ADD_qimm   ; inline operand = 2
  $D444  2A                         STORE_quick   ; inline operand = 10
  $D445  07                         LOADL_quick   ; inline operand = 7
  $D446  D1                         DEC
  $D447  27                         STORE_quick   ; inline operand = 7
  $D448  D0                         INC
  $D449  06                         LOADL_quick   ; inline operand = 6
  $D44A  D0                         INC
  $D44B  26                         STORE_quick   ; inline operand = 6
  $D44C  D1                         DEC
 >$D44D  07                         LOADL_quick   ; inline operand = 7
  $D44E  D7 F4 D3                   JUMPT_abs              $D3F4
 >$D451  08                         LOADL_quick   ; inline operand = 8
  $D452  D0                         INC
 >$D453  28                         STORE_quick   ; inline operand = 8
  $D454  08                         LOADL_quick   ; inline operand = 8
  $D455  1D                         LOADR_quick   ; inline operand = 13
  $D456  C6                         UCMPLT
  $D457  D7 E5 D3                   JUMPT_abs              $D3E5
  $D45A  CF                         RETURN

; ============================================================
; sub $D45B   (frame_off=-6, body @ $D460)
; ============================================================
  $D460  40                         LOADL_qimm   ; inline operand = 0
  $D461  2A                         STORE_quick   ; inline operand = 10
  $D462  0D                         LOADL_quick   ; inline operand = 13
  $D463  29                         STORE_quick   ; inline operand = 9
  $D464  3C                         PUSH_quick   ; inline operand = 12
  $D465  0E                         LOADL_quick   ; inline operand = 14
  $D466  EA 02                      CALLPTR_imm1           $02
  $D468  D6 86 D4                   JUMP_abs               $D486
 >$D46B  3D                         PUSH_quick   ; inline operand = 13
  $D46C  40                         LOADL_qimm   ; inline operand = 0
  $D46D  B1                         POPSTORE
  $D46E  3A                         PUSH_quick   ; inline operand = 10
  $D46F  39                         PUSH_quick   ; inline operand = 9
  $D470  E9 6E D3 04                CALL_abs_imm1          $D36E (sort_officers) {bytecode}, $04
  $D474  0A                         LOADL_quick   ; inline operand = 10
  $D475  CF                         RETURN
 >$D476  AC 62 D7                   CALL_abs               $D762 (flag_recruit) {bytecode}
  $D479  D8 93 D4                   JUMPF_abs              $D493
  $D47C  3B                         PUSH_quick   ; inline operand = 11
  $D47D  E9 6D D7 02                CALL_abs_imm1          $D76D (is_recruitable) {bytecode}, $02
  $D481  D7 93 D4                   JUMPT_abs              $D493
 >$D484  0B                         LOADL_quick   ; inline operand = 11
  $D485  B0                         DEREF
 >$D486  2B                         STORE_quick   ; inline operand = 11
  $D487  0B                         LOADL_quick   ; inline operand = 11
  $D488  D8 6B D4                   JUMPF_abs              $D46B
  $D48B  0E                         LOADL_quick   ; inline operand = 14
  $D48C  8C EA D2                   LOADR_imm2             $D2EA (officer_next4)
  $D48F  C0                         CMPEQ
  $D490  D7 76 D4                   JUMPT_abs              $D476
 >$D493  3D                         PUSH_quick   ; inline operand = 13
  $D494  0B                         LOADL_quick   ; inline operand = 11
  $D495  B1                         POPSTORE
  $D496  0A                         LOADL_quick   ; inline operand = 10
  $D497  D0                         INC
  $D498  2A                         STORE_quick   ; inline operand = 10
  $D499  0D                         LOADL_quick   ; inline operand = 13
  $D49A  72                         ADD_qimm   ; inline operand = 2
  $D49B  2D                         STORE_quick   ; inline operand = 13
  $D49C  D6 84 D4                   JUMP_abs               $D484

; ============================================================
; sub $D49F   (frame_off=-8, body @ $D4A4)
; ============================================================
  $D4A4  3C                         PUSH_quick   ; inline operand = 12
  $D4A5  E9 34 D2 02                CALL_abs_imm1          $D234 (max_char_stat3) {bytecode}, $02
  $D4A9  A2 FB FF                   BYTE_STORE_far         $FFFB
  $D4AC  63                         PUSH_qimm   ; inline operand = 3
  $D4AD  DE F8 FF                   LEAL_far               $FFF8
  $D4B0  B3                         PUSHL
  $D4B1  0C                         LOADL_quick   ; inline operand = 12
  $D4B2  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $D4B5  BC                         SUB
  $D4B6  8B 12                      BYTE_LOADR_imm1        +18
  $D4B8  B8                         UDIV
  $D4B9  8B 18                      BYTE_LOADR_imm1        +24
  $D4BB  B5                         MULT
  $D4BC  8C 18 80                   LOADR_imm2             $8018
  $D4BF  BB                         ADD
  $D4C0  B3                         PUSHL
  $D4C1  8E FB 00                   PUSH_imm2              $00FB
  $D4C4  61                         PUSH_qimm   ; inline operand = 1
  $D4C5  E9 DC F2 0A                CALL_abs_imm1          $F2DC (memcpy_banked) {native}, $0A
  $D4C9  DE F8 FF                   LEAL_far               $FFF8
  $D4CC  2B                         STORE_quick   ; inline operand = 11
  $D4CD  40                         LOADL_qimm   ; inline operand = 0
  $D4CE  D6 D6 D4                   JUMP_abs               $D4D6
 >$D4D1  0B                         LOADL_quick   ; inline operand = 11
  $D4D2  D0                         INC
  $D4D3  2B                         STORE_quick   ; inline operand = 11
  $D4D4  0A                         LOADL_quick   ; inline operand = 10
  $D4D5  D0                         INC
 >$D4D6  2A                         STORE_quick   ; inline operand = 10
  $D4D7  0B                         LOADL_quick   ; inline operand = 11
  $D4D8  D3                         BYTE_DEREF
  $D4D9  B3                         PUSHL
  $D4DA  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $D4DD  B4                         POPR
  $D4DE  C1                         CMPNE
  $D4DF  D7 D1 D4                   JUMPT_abs              $D4D1
  $D4E2  0A                         LOADL_quick   ; inline operand = 10
  $D4E3  CF                         RETURN

; ============================================================
; sub $D4E4   (frame_off=-1, body @ $D4E9)
; ============================================================
  $D4E9  61                         PUSH_qimm   ; inline operand = 1
  $D4EA  DE FF FF                   LEAL_far               $FFFF
  $D4ED  B3                         PUSHL
  $D4EE  0C                         LOADL_quick   ; inline operand = 12
  $D4EF  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $D4F2  BC                         SUB
  $D4F3  8B 12                      BYTE_LOADR_imm1        +18
  $D4F5  B8                         UDIV
  $D4F6  8B 18                      BYTE_LOADR_imm1        +24
  $D4F8  B5                         MULT
  $D4F9  8C 16 80                   LOADR_imm2             $8016
  $D4FC  BB                         ADD
  $D4FD  B3                         PUSHL
  $D4FE  8E FB 00                   PUSH_imm2              $00FB
  $D501  61                         PUSH_qimm   ; inline operand = 1
  $D502  E9 DC F2 0A                CALL_abs_imm1          $F2DC (memcpy_banked) {native}, $0A
  $D506  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $D509  CF                         RETURN

; ============================================================
; sub $D50A   (frame_off=+0, body @ $D50F)
; ============================================================
  $D50F  8E F8 00                   PUSH_imm2              $00F8
  $D512  0E                         LOADL_quick   ; inline operand = 14
  $D513  8B 14                      BYTE_LOADR_imm1        +20
  $D515  B5                         MULT
  $D516  8C 04 A0                   LOADR_imm2             $A004
  $D519  BB                         ADD
  $D51A  B3                         PUSHL
  $D51B  0F                         LOADL_quick   ; inline operand = 15
  $D51C  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $D51F  BC                         SUB
  $D520  8B 12                      BYTE_LOADR_imm1        +18
  $D522  B8                         UDIV
  $D523  8B 12                      BYTE_LOADR_imm1        +18
  $D525  B5                         MULT
  $D526  8C D2 A4                   LOADR_imm2             $A4D2
  $D529  BB                         ADD
  $D52A  B3                         PUSHL
  $D52B  62                         PUSH_qimm   ; inline operand = 2
  $D52C  69                         PUSH_qimm   ; inline operand = 9
  $D52D  3D                         PUSH_quick   ; inline operand = 13
  $D52E  3C                         PUSH_quick   ; inline operand = 12
  $D52F  68                         PUSH_qimm   ; inline operand = 8
  $D530  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $D534  CF                         RETURN

; ============================================================
; sub $D535   (frame_off=-4, body @ $D53A)
; ============================================================
  $D53A  0F                         LOADL_quick   ; inline operand = 15
  $D53B  8F 11                      BYTE_ADD_imm1          +17
  $D53D  D3                         BYTE_DEREF
  $D53E  8B 3F                      BYTE_LOADR_imm1        +63
  $D540  DA                         AND
  $D541  A2 FF FF                   BYTE_STORE_far         $FFFF
  $D544  0F                         LOADL_quick   ; inline operand = 15
  $D545  74                         ADD_qimm   ; inline operand = 4
  $D546  D3                         BYTE_DEREF
  $D547  8B 18                      BYTE_LOADR_imm1        +24
  $D549  B5                         MULT
  $D54A  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $D54D  BB                         ADD
  $D54E  2A                         STORE_quick   ; inline operand = 10
  $D54F  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $D552  8B 21                      BYTE_LOADR_imm1        +33
  $D554  C0                         CMPEQ
  $D555  D8 7C D5                   JUMPF_abs              $D57C
  $D558  0A                         LOADL_quick   ; inline operand = 10
  $D559  8F 16                      BYTE_ADD_imm1          +22
  $D55B  B0                         DEREF
  $D55C  D8 73 D5                   JUMPF_abs              $D573
  $D55F  0A                         LOADL_quick   ; inline operand = 10
  $D560  8F 16                      BYTE_ADD_imm1          +22
  $D562  B0                         DEREF
  $D563  73                         ADD_qimm   ; inline operand = 3
  $D564  D3                         BYTE_DEREF
  $D565  8B 12                      BYTE_LOADR_imm1        +18
  $D567  B5                         MULT
  $D568  8C 16 60                   LOADR_imm2             $6016
  $D56B  BB                         ADD
  $D56C  D3                         BYTE_DEREF
  $D56D  8B 3F                      BYTE_LOADR_imm1        +63
  $D56F  DA                         AND
  $D570  D8 7C D5                   JUMPF_abs              $D57C
 >$D573  40                         LOADL_qimm   ; inline operand = 0
  $D574  A2 FF FF                   BYTE_STORE_far         $FFFF
  $D577  89 20                      BYTE_LOADL_imm1        +32
  $D579  D6 D8 D5                   JUMP_abs               $D5D8
 >$D57C  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $D57F  8B 10                      BYTE_LOADR_imm1        +16
  $D581  DA                         AND
  $D582  D8 A2 D5                   JUMPF_abs              $D5A2
  $D585  89 16                      BYTE_LOADL_imm1        +22
  $D587  A2 FE FF                   BYTE_STORE_far         $FFFE
  $D58A  8A CF 00                   LOADL_imm2             $00CF
  $D58D  D6 97 D5                   JUMP_abs               $D597
 >$D590  48                         LOADL_qimm   ; inline operand = 8
  $D591  A2 FE FF                   BYTE_STORE_far         $FFFE
  $D594  8A DF 00                   LOADL_imm2             $00DF
 >$D597  CD                         SWAP
  $D598  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $D59B  DA                         AND
  $D59C  A2 FF FF                   BYTE_STORE_far         $FFFF
  $D59F  D6 DB D5                   JUMP_abs               $D5DB
 >$D5A2  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $D5A5  8B 20                      BYTE_LOADR_imm1        +32
  $D5A7  DA                         AND
  $D5A8  D7 90 D5                   JUMPT_abs              $D590
  $D5AB  40                         LOADL_qimm   ; inline operand = 0
  $D5AC  A2 FE FF                   BYTE_STORE_far         $FFFE
  $D5AF  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $D5B2  56                         LOADR_qimm   ; inline operand = 6
  $D5B3  C0                         CMPEQ
  $D5B4  D7 BF D5                   JUMPT_abs              $D5BF
  $D5B7  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $D5BA  57                         LOADR_qimm   ; inline operand = 7
  $D5BB  C0                         CMPEQ
  $D5BC  D8 DB D5                   JUMPF_abs              $D5DB
 >$D5BF  0F                         LOADL_quick   ; inline operand = 15
  $D5C0  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $D5C3  BC                         SUB
  $D5C4  8B 12                      BYTE_LOADR_imm1        +18
  $D5C6  B8                         UDIV
  $D5C7  8B 18                      BYTE_LOADR_imm1        +24
  $D5C9  B5                         MULT
  $D5CA  8C 17 80                   LOADR_imm2             $8017
  $D5CD  BB                         ADD
  $D5CE  D3                         BYTE_DEREF
  $D5CF  8C 80 00                   LOADR_imm2             $0080
  $D5D2  DA                         AND
  $D5D3  D7 DB D5                   JUMPT_abs              $D5DB
  $D5D6  89 18                      BYTE_LOADL_imm1        +24
 >$D5D8  A2 FE FF                   BYTE_STORE_far         $FFFE
 >$D5DB  8E F8 00                   PUSH_imm2              $00F8
  $D5DE  0E                         LOADL_quick   ; inline operand = 14
  $D5DF  8B 14                      BYTE_LOADR_imm1        +20
  $D5E1  B5                         MULT
  $D5E2  8C 04 A0                   LOADR_imm2             $A004
  $D5E5  BB                         ADD
  $D5E6  B3                         PUSHL
  $D5E7  A0 FE FF                   BYTE_LOADL_far         $FFFE
  $D5EA  B3                         PUSHL
  $D5EB  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $D5EE  B4                         POPR
  $D5EF  BB                         ADD
  $D5F0  8B 14                      BYTE_LOADR_imm1        +20
  $D5F2  B5                         MULT
  $D5F3  8C 54 A0                   LOADR_imm2             $A054
  $D5F6  BB                         ADD
  $D5F7  B3                         PUSHL
  $D5F8  62                         PUSH_qimm   ; inline operand = 2
  $D5F9  6A                         PUSH_qimm   ; inline operand = 10
  $D5FA  3D                         PUSH_quick   ; inline operand = 13
  $D5FB  3C                         PUSH_quick   ; inline operand = 12
  $D5FC  68                         PUSH_qimm   ; inline operand = 8
  $D5FD  E9 3F EE 10                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $10
  $D601  CF                         RETURN

; ============================================================
; sub $D602   (frame_off=-2, body @ $D607)
; ============================================================
  $D607  40                         LOADL_qimm   ; inline operand = 0
  $D608  2B                         STORE_quick   ; inline operand = 11
 >$D609  0B                         LOADL_quick   ; inline operand = 11
  $D60A  8C E6 79                   LOADR_imm2             $79E6 (palette_buf)
  $D60D  BB                         ADD
  $D60E  B3                         PUSHL
  $D60F  0C                         LOADL_quick   ; inline operand = 12
  $D610  D3                         BYTE_DEREF
  $D611  D4                         BYTE_POPSTORE
  $D612  0C                         LOADL_quick   ; inline operand = 12
  $D613  D0                         INC
  $D614  2C                         STORE_quick   ; inline operand = 12
  $D615  D1                         DEC
  $D616  D3                         BYTE_DEREF
  $D617  B3                         PUSHL
  $D618  3B                         PUSH_quick   ; inline operand = 11
  $D619  6A                         PUSH_qimm   ; inline operand = 10
  $D61A  E9 3F EE 06                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $06
  $D61E  0B                         LOADL_quick   ; inline operand = 11
  $D61F  D0                         INC
  $D620  2B                         STORE_quick   ; inline operand = 11
  $D621  0B                         LOADL_quick   ; inline operand = 11
  $D622  8B 20                      BYTE_LOADR_imm1        +32
  $D624  C2                         SCMPLT
  $D625  D7 09 D6                   JUMPT_abs              $D609
  $D628  CF                         RETURN

; ============================================================
; sub $D629   (frame_off=+0, body @ $D62E)
; ============================================================
  $D62E  60                         PUSH_qimm   ; inline operand = 0
  $D62F  60                         PUSH_qimm   ; inline operand = 0
  $D630  60                         PUSH_qimm   ; inline operand = 0
  $D631  66                         PUSH_qimm   ; inline operand = 6
  $D632  E9 3F EE 08                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $08
  $D636  CF                         RETURN

; ============================================================
; sub $D637   (frame_off=+0, body @ $D63C)
; ============================================================
  $D63C  D6 44 D6                   JUMP_abs               $D644
 >$D63F  6E                         PUSH_qimm   ; inline operand = 14
  $D640  E9 3F EE 02                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $02
 >$D644  0C                         LOADL_quick   ; inline operand = 12
  $D645  D1                         DEC
  $D646  2C                         STORE_quick   ; inline operand = 12
  $D647  D0                         INC
  $D648  D7 3F D6                   JUMPT_abs              $D63F
  $D64B  CF                         RETURN

; ============================================================
; sub $D64C   (frame_off=+0, body @ $D651)
; ============================================================
  $D651  0C                         LOADL_quick   ; inline operand = 12
  $D652  59                         LOADR_qimm   ; inline operand = 9
  $D653  B5                         MULT
  $D654  B3                         PUSHL
  $D655  E9 37 D6 02                CALL_abs_imm1          $D637 (wait_frames) {bytecode}, $02
  $D659  CF                         RETURN

; ============================================================
; sub $D65A   (frame_off=-2, body @ $D65F)
; ============================================================
  $D65F  A5 FC 71                   BYTE_LOADL_abs         $71FC (delay_unit)
  $D662  1C                         LOADR_quick   ; inline operand = 12
  $D663  B5                         MULT
  $D664  D6 74 D6                   JUMP_abs               $D674
 >$D667  AC 90 C1                   CALL_abs               $C190 (input_pending) {bytecode}
  $D66A  D7 7B D6                   JUMPT_abs              $D67B
  $D66D  62                         PUSH_qimm   ; inline operand = 2
  $D66E  E9 4C D6 02                CALL_abs_imm1          $D64C (wait_frames_x9) {bytecode}, $02
  $D672  0B                         LOADL_quick   ; inline operand = 11
  $D673  D1                         DEC
 >$D674  2B                         STORE_quick   ; inline operand = 11
  $D675  0B                         LOADL_quick   ; inline operand = 11
  $D676  50                         LOADR_qimm   ; inline operand = 0
  $D677  C8                         UCMPGT
  $D678  D7 67 D6                   JUMPT_abs              $D667
 >$D67B  CF                         RETURN

; ============================================================
; sub $D67C   (frame_off=-2, body @ $D681)
; ============================================================
  $D681  40                         LOADL_qimm   ; inline operand = 0
  $D682  2B                         STORE_quick   ; inline operand = 11
 >$D683  0B                         LOADL_quick   ; inline operand = 11
  $D684  8C E6 79                   LOADR_imm2             $79E6 (palette_buf)
  $D687  BB                         ADD
  $D688  D3                         BYTE_DEREF
  $D689  5F                         LOADR_qimm   ; inline operand = 15
  $D68A  DA                         AND
  $D68B  B3                         PUSHL
  $D68C  3B                         PUSH_quick   ; inline operand = 11
  $D68D  6A                         PUSH_qimm   ; inline operand = 10
  $D68E  E9 3F EE 06                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $06
  $D692  0B                         LOADL_quick   ; inline operand = 11
  $D693  D0                         INC
  $D694  2B                         STORE_quick   ; inline operand = 11
  $D695  0B                         LOADL_quick   ; inline operand = 11
  $D696  8B 20                      BYTE_LOADR_imm1        +32
  $D698  C2                         SCMPLT
  $D699  D7 83 D6                   JUMPT_abs              $D683
  $D69C  40                         LOADL_qimm   ; inline operand = 0
  $D69D  2B                         STORE_quick   ; inline operand = 11
 >$D69E  0B                         LOADL_quick   ; inline operand = 11
  $D69F  8C E6 79                   LOADR_imm2             $79E6 (palette_buf)
  $D6A2  BB                         ADD
  $D6A3  D3                         BYTE_DEREF
  $D6A4  8B 1F                      BYTE_LOADR_imm1        +31
  $D6A6  DA                         AND
  $D6A7  B3                         PUSHL
  $D6A8  3B                         PUSH_quick   ; inline operand = 11
  $D6A9  6A                         PUSH_qimm   ; inline operand = 10
  $D6AA  E9 3F EE 06                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $06
  $D6AE  0B                         LOADL_quick   ; inline operand = 11
  $D6AF  D0                         INC
  $D6B0  2B                         STORE_quick   ; inline operand = 11
  $D6B1  0B                         LOADL_quick   ; inline operand = 11
  $D6B2  8B 20                      BYTE_LOADR_imm1        +32
  $D6B4  C2                         SCMPLT
  $D6B5  D7 9E D6                   JUMPT_abs              $D69E
  $D6B8  40                         LOADL_qimm   ; inline operand = 0
  $D6B9  2B                         STORE_quick   ; inline operand = 11
 >$D6BA  0B                         LOADL_quick   ; inline operand = 11
  $D6BB  8C E6 79                   LOADR_imm2             $79E6 (palette_buf)
  $D6BE  BB                         ADD
  $D6BF  D3                         BYTE_DEREF
  $D6C0  8B 2F                      BYTE_LOADR_imm1        +47
  $D6C2  DA                         AND
  $D6C3  B3                         PUSHL
  $D6C4  3B                         PUSH_quick   ; inline operand = 11
  $D6C5  6A                         PUSH_qimm   ; inline operand = 10
  $D6C6  E9 3F EE 06                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $06
  $D6CA  0B                         LOADL_quick   ; inline operand = 11
  $D6CB  D0                         INC
  $D6CC  2B                         STORE_quick   ; inline operand = 11
  $D6CD  0B                         LOADL_quick   ; inline operand = 11
  $D6CE  8B 20                      BYTE_LOADR_imm1        +32
  $D6D0  C2                         SCMPLT
  $D6D1  D7 BA D6                   JUMPT_abs              $D6BA
  $D6D4  40                         LOADL_qimm   ; inline operand = 0
  $D6D5  2B                         STORE_quick   ; inline operand = 11
 >$D6D6  0B                         LOADL_quick   ; inline operand = 11
  $D6D7  8C E6 79                   LOADR_imm2             $79E6 (palette_buf)
  $D6DA  BB                         ADD
  $D6DB  D3                         BYTE_DEREF
  $D6DC  B3                         PUSHL
  $D6DD  3B                         PUSH_quick   ; inline operand = 11
  $D6DE  6A                         PUSH_qimm   ; inline operand = 10
  $D6DF  E9 3F EE 06                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $06
  $D6E3  0B                         LOADL_quick   ; inline operand = 11
  $D6E4  D0                         INC
  $D6E5  2B                         STORE_quick   ; inline operand = 11
  $D6E6  0B                         LOADL_quick   ; inline operand = 11
  $D6E7  8B 20                      BYTE_LOADR_imm1        +32
  $D6E9  C2                         SCMPLT
  $D6EA  D7 D6 D6                   JUMPT_abs              $D6D6
  $D6ED  41                         LOADL_qimm   ; inline operand = 1
  $D6EE  A8 06 7A                   STORE_abs              $7A06 (palette_loaded)
  $D6F1  CF                         RETURN

; ============================================================
; sub $D6F2   (frame_off=-2, body @ $D6F7)
; ============================================================
  $D6F7  40                         LOADL_qimm   ; inline operand = 0
  $D6F8  2B                         STORE_quick   ; inline operand = 11
 >$D6F9  0B                         LOADL_quick   ; inline operand = 11
  $D6FA  8C E6 79                   LOADR_imm2             $79E6 (palette_buf)
  $D6FD  BB                         ADD
  $D6FE  D3                         BYTE_DEREF
  $D6FF  8B 2F                      BYTE_LOADR_imm1        +47
  $D701  DA                         AND
  $D702  B3                         PUSHL
  $D703  3B                         PUSH_quick   ; inline operand = 11
  $D704  6A                         PUSH_qimm   ; inline operand = 10
  $D705  E9 3F EE 06                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $06
  $D709  0B                         LOADL_quick   ; inline operand = 11
  $D70A  D0                         INC
  $D70B  2B                         STORE_quick   ; inline operand = 11
  $D70C  0B                         LOADL_quick   ; inline operand = 11
  $D70D  8B 20                      BYTE_LOADR_imm1        +32
  $D70F  C2                         SCMPLT
  $D710  D7 F9 D6                   JUMPT_abs              $D6F9
  $D713  40                         LOADL_qimm   ; inline operand = 0
  $D714  2B                         STORE_quick   ; inline operand = 11
 >$D715  0B                         LOADL_quick   ; inline operand = 11
  $D716  8C E6 79                   LOADR_imm2             $79E6 (palette_buf)
  $D719  BB                         ADD
  $D71A  D3                         BYTE_DEREF
  $D71B  8B 1F                      BYTE_LOADR_imm1        +31
  $D71D  DA                         AND
  $D71E  B3                         PUSHL
  $D71F  3B                         PUSH_quick   ; inline operand = 11
  $D720  6A                         PUSH_qimm   ; inline operand = 10
  $D721  E9 3F EE 06                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $06
  $D725  0B                         LOADL_quick   ; inline operand = 11
  $D726  D0                         INC
  $D727  2B                         STORE_quick   ; inline operand = 11
  $D728  0B                         LOADL_quick   ; inline operand = 11
  $D729  8B 20                      BYTE_LOADR_imm1        +32
  $D72B  C2                         SCMPLT
  $D72C  D7 15 D7                   JUMPT_abs              $D715
  $D72F  40                         LOADL_qimm   ; inline operand = 0
  $D730  2B                         STORE_quick   ; inline operand = 11
 >$D731  0B                         LOADL_quick   ; inline operand = 11
  $D732  8C E6 79                   LOADR_imm2             $79E6 (palette_buf)
  $D735  BB                         ADD
  $D736  D3                         BYTE_DEREF
  $D737  5F                         LOADR_qimm   ; inline operand = 15
  $D738  DA                         AND
  $D739  B3                         PUSHL
  $D73A  3B                         PUSH_quick   ; inline operand = 11
  $D73B  6A                         PUSH_qimm   ; inline operand = 10
  $D73C  E9 3F EE 06                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $06
  $D740  0B                         LOADL_quick   ; inline operand = 11
  $D741  D0                         INC
  $D742  2B                         STORE_quick   ; inline operand = 11
  $D743  0B                         LOADL_quick   ; inline operand = 11
  $D744  8B 20                      BYTE_LOADR_imm1        +32
  $D746  C2                         SCMPLT
  $D747  D7 31 D7                   JUMPT_abs              $D731
  $D74A  40                         LOADL_qimm   ; inline operand = 0
  $D74B  2B                         STORE_quick   ; inline operand = 11
 >$D74C  6F                         PUSH_qimm   ; inline operand = 15
  $D74D  3B                         PUSH_quick   ; inline operand = 11
  $D74E  6A                         PUSH_qimm   ; inline operand = 10
  $D74F  E9 3F EE 06                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $06
  $D753  0B                         LOADL_quick   ; inline operand = 11
  $D754  D0                         INC
  $D755  2B                         STORE_quick   ; inline operand = 11
  $D756  0B                         LOADL_quick   ; inline operand = 11
  $D757  8B 20                      BYTE_LOADR_imm1        +32
  $D759  C2                         SCMPLT
  $D75A  D7 4C D7                   JUMPT_abs              $D74C
  $D75D  40                         LOADL_qimm   ; inline operand = 0
  $D75E  A8 06 7A                   STORE_abs              $7A06 (palette_loaded)
  $D761  CF                         RETURN

; ============================================================
; sub $D762   (frame_off=+0, body @ $D767)
; ============================================================
  $D767  A4 08 7A                   LOADL_abs              $7A08 (recruit_flag)
  $D76A  50                         LOADR_qimm   ; inline operand = 0
  $D76B  C1                         CMPNE
  $D76C  CF                         RETURN

; ============================================================
; sub $D76D   (frame_off=+0, body @ $D772)
; ============================================================
  $D772  0C                         LOADL_quick   ; inline operand = 12
  $D773  73                         ADD_qimm   ; inline operand = 3
  $D774  D3                         BYTE_DEREF
  $D775  8B 12                      BYTE_LOADR_imm1        +18
  $D777  B5                         MULT
  $D778  8C 16 60                   LOADR_imm2             $6016
  $D77B  BB                         ADD
  $D77C  D3                         BYTE_DEREF
  $D77D  8B 3F                      BYTE_LOADR_imm1        +63
  $D77F  DA                         AND
  $D780  D7 85 D7                   JUMPT_abs              $D785
  $D783  40                         LOADL_qimm   ; inline operand = 0
  $D784  CF                         RETURN
 >$D785  0C                         LOADL_quick   ; inline operand = 12
  $D786  8F 11                      BYTE_ADD_imm1          +17
  $D788  D3                         BYTE_DEREF
  $D789  8C 80 00                   LOADR_imm2             $0080
  $D78C  DA                         AND
  $D78D  D8 BE D7                   JUMPF_abs              $D7BE
  $D790  0C                         LOADL_quick   ; inline operand = 12
  $D791  73                         ADD_qimm   ; inline operand = 3
  $D792  D3                         BYTE_DEREF
  $D793  8B 12                      BYTE_LOADR_imm1        +18
  $D795  B5                         MULT
  $D796  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $D799  BB                         ADD
  $D79A  8C 05 60                   LOADR_imm2             $6005 (char_array)
  $D79D  BC                         SUB
  $D79E  8B 12                      BYTE_LOADR_imm1        +18
  $D7A0  B8                         UDIV
  $D7A1  B3                         PUSHL
  $D7A2  E9 69 C1 02                CALL_abs_imm1          $C169 {native}, $02
  $D7A6  D2                         LSHIFT1
  $D7A7  8C 43 72                   LOADR_imm2             $7243 (lord_turn_flag)
  $D7AA  BB                         ADD
  $D7AB  B0                         DEREF
  $D7AC  D8 BE D7                   JUMPF_abs              $D7BE
  $D7AF  0C                         LOADL_quick   ; inline operand = 12
  $D7B0  8F 11                      BYTE_ADD_imm1          +17
  $D7B2  D3                         BYTE_DEREF
  $D7B3  8C A0 00                   LOADR_imm2             $00A0
  $D7B6  DA                         AND
  $D7B7  8C A0 00                   LOADR_imm2             $00A0
  $D7BA  C0                         CMPEQ
  $D7BB  D8 C2 D7                   JUMPF_abs              $D7C2
 >$D7BE  40                         LOADL_qimm   ; inline operand = 0
  $D7BF  D6 C3 D7                   JUMP_abs               $D7C3
 >$D7C2  41                         LOADL_qimm   ; inline operand = 1
 >$D7C3  CF                         RETURN

; ============================================================
; sub $D7C4   (frame_off=-4, body @ $D7C9)
; ============================================================
  $D7C9  8A 3A 73                   LOADL_imm2             $733A (prefecture_array)
  $D7CC  2A                         STORE_quick   ; inline operand = 10
  $D7CD  40                         LOADL_qimm   ; inline operand = 0
  $D7CE  2B                         STORE_quick   ; inline operand = 11
 >$D7CF  3A                         PUSH_quick   ; inline operand = 10
  $D7D0  40                         LOADL_qimm   ; inline operand = 0
  $D7D1  B1                         POPSTORE
  $D7D2  0A                         LOADL_quick   ; inline operand = 10
  $D7D3  72                         ADD_qimm   ; inline operand = 2
  $D7D4  B3                         PUSHL
  $D7D5  40                         LOADL_qimm   ; inline operand = 0
  $D7D6  B1                         POPSTORE
  $D7D7  0A                         LOADL_quick   ; inline operand = 10
  $D7D8  74                         ADD_qimm   ; inline operand = 4
  $D7D9  B3                         PUSHL
  $D7DA  40                         LOADL_qimm   ; inline operand = 0
  $D7DB  B1                         POPSTORE
  $D7DC  0A                         LOADL_quick   ; inline operand = 10
  $D7DD  8F 18                      BYTE_ADD_imm1          +24
  $D7DF  2A                         STORE_quick   ; inline operand = 10
  $D7E0  0B                         LOADL_quick   ; inline operand = 11
  $D7E1  D0                         INC
  $D7E2  2B                         STORE_quick   ; inline operand = 11
  $D7E3  0B                         LOADL_quick   ; inline operand = 11
  $D7E4  8B 31                      BYTE_LOADR_imm1        +49
  $D7E6  C6                         UCMPLT
  $D7E7  D7 CF D7                   JUMPT_abs              $D7CF
  $D7EA  CF                         RETURN

; ============================================================
; sub $D7EB   (frame_off=-5, body @ $D7F0)
; ============================================================
  $D7F0  8A E1 71                   LOADL_imm2             $71E1 (char_flags_base)
  $D7F3  2A                         STORE_quick   ; inline operand = 10
  $D7F4  40                         LOADL_qimm   ; inline operand = 0
  $D7F5  2B                         STORE_quick   ; inline operand = 11
 >$D7F6  0A                         LOADL_quick   ; inline operand = 10
  $D7F7  8F 11                      BYTE_ADD_imm1          +17
  $D7F9  D3                         BYTE_DEREF
  $D7FA  8C 80 00                   LOADR_imm2             $0080
  $D7FD  DA                         AND
  $D7FE  D8 48 D8                   JUMPF_abs              $D848
  $D801  0A                         LOADL_quick   ; inline operand = 10
  $D802  8F 11                      BYTE_ADD_imm1          +17
  $D804  D3                         BYTE_DEREF
  $D805  8C A0 00                   LOADR_imm2             $00A0
  $D808  DA                         AND
  $D809  8C A0 00                   LOADR_imm2             $00A0
  $D80C  C0                         CMPEQ
  $D80D  D7 48 D8                   JUMPT_abs              $D848
  $D810  3A                         PUSH_quick   ; inline operand = 10
  $D811  E9 6D D7 02                CALL_abs_imm1          $D76D (is_recruitable) {bytecode}, $02
  $D815  D8 29 D8                   JUMPF_abs              $D829
  $D818  0A                         LOADL_quick   ; inline operand = 10
  $D819  73                         ADD_qimm   ; inline operand = 3
  $D81A  D3                         BYTE_DEREF
  $D81B  8B 12                      BYTE_LOADR_imm1        +18
  $D81D  B5                         MULT
  $D81E  8C 16 60                   LOADR_imm2             $6016
  $D821  BB                         ADD
  $D822  D3                         BYTE_DEREF
  $D823  8B 3F                      BYTE_LOADR_imm1        +63
  $D825  DA                         AND
  $D826  D7 48 D8                   JUMPT_abs              $D848
 >$D829  0A                         LOADL_quick   ; inline operand = 10
  $D82A  74                         ADD_qimm   ; inline operand = 4
  $D82B  D3                         BYTE_DEREF
  $D82C  A2 FB FF                   BYTE_STORE_far         $FFFB
  $D82F  3A                         PUSH_quick   ; inline operand = 10
  $D830  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $D833  8B 18                      BYTE_LOADR_imm1        +24
  $D835  B5                         MULT
  $D836  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $D839  BB                         ADD
  $D83A  B0                         DEREF
  $D83B  B1                         POPSTORE
  $D83C  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $D83F  8B 18                      BYTE_LOADR_imm1        +24
  $D841  B5                         MULT
  $D842  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $D845  D6 9A D8                   JUMP_abs               $D89A
 >$D848  0A                         LOADL_quick   ; inline operand = 10
  $D849  8F 11                      BYTE_ADD_imm1          +17
  $D84B  D3                         BYTE_DEREF
  $D84C  8C A0 00                   LOADR_imm2             $00A0
  $D84F  DA                         AND
  $D850  8C A0 00                   LOADR_imm2             $00A0
  $D853  C0                         CMPEQ
  $D854  D8 76 D8                   JUMPF_abs              $D876
  $D857  0A                         LOADL_quick   ; inline operand = 10
  $D858  74                         ADD_qimm   ; inline operand = 4
  $D859  D3                         BYTE_DEREF
  $D85A  A2 FB FF                   BYTE_STORE_far         $FFFB
  $D85D  3A                         PUSH_quick   ; inline operand = 10
  $D85E  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $D861  8B 18                      BYTE_LOADR_imm1        +24
  $D863  B5                         MULT
  $D864  8C 3C 73                   LOADR_imm2             $733C
  $D867  BB                         ADD
  $D868  B0                         DEREF
  $D869  B1                         POPSTORE
  $D86A  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $D86D  8B 18                      BYTE_LOADR_imm1        +24
  $D86F  B5                         MULT
  $D870  8C 3C 73                   LOADR_imm2             $733C
  $D873  D6 9A D8                   JUMP_abs               $D89A
 >$D876  3A                         PUSH_quick   ; inline operand = 10
  $D877  E9 6D D7 02                CALL_abs_imm1          $D76D (is_recruitable) {bytecode}, $02
  $D87B  D8 9E D8                   JUMPF_abs              $D89E
  $D87E  0A                         LOADL_quick   ; inline operand = 10
  $D87F  74                         ADD_qimm   ; inline operand = 4
  $D880  D3                         BYTE_DEREF
  $D881  A2 FB FF                   BYTE_STORE_far         $FFFB
  $D884  3A                         PUSH_quick   ; inline operand = 10
  $D885  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $D888  8B 18                      BYTE_LOADR_imm1        +24
  $D88A  B5                         MULT
  $D88B  8C 3E 73                   LOADR_imm2             $733E
  $D88E  BB                         ADD
  $D88F  B0                         DEREF
  $D890  B1                         POPSTORE
  $D891  A0 FB FF                   BYTE_LOADL_far         $FFFB
  $D894  8B 18                      BYTE_LOADR_imm1        +24
  $D896  B5                         MULT
  $D897  8C 3E 73                   LOADR_imm2             $733E
 >$D89A  BB                         ADD
  $D89B  B3                         PUSHL
  $D89C  0A                         LOADL_quick   ; inline operand = 10
  $D89D  B1                         POPSTORE
 >$D89E  0A                         LOADL_quick   ; inline operand = 10
  $D89F  8F EE                      BYTE_ADD_imm1          -18
  $D8A1  2A                         STORE_quick   ; inline operand = 10
  $D8A2  0B                         LOADL_quick   ; inline operand = 11
  $D8A3  D0                         INC
  $D8A4  2B                         STORE_quick   ; inline operand = 11
  $D8A5  0B                         LOADL_quick   ; inline operand = 11
  $D8A6  8C FF 00                   LOADR_imm2             $00FF
  $D8A9  C6                         UCMPLT
  $D8AA  D7 F6 D7                   JUMPT_abs              $D7F6
  $D8AD  CF                         RETURN

; ============================================================
; sub $D8AE   (frame_off=-2, body @ $D8B3)
; ============================================================
  $D8B3  0C                         LOADL_quick   ; inline operand = 12
 >$D8B4  2B                         STORE_quick   ; inline operand = 11
  $D8B5  0B                         LOADL_quick   ; inline operand = 11
  $D8B6  B0                         DEREF
  $D8B7  D7 BD D8                   JUMPT_abs              $D8BD
  $D8BA  89 FF                      BYTE_LOADL_imm1        -1
  $D8BC  CF                         RETURN
 >$D8BD  0B                         LOADL_quick   ; inline operand = 11
  $D8BE  B0                         DEREF
  $D8BF  1D                         LOADR_quick   ; inline operand = 13
  $D8C0  C0                         CMPEQ
  $D8C1  D8 D4 D8                   JUMPF_abs              $D8D4
  $D8C4  3B                         PUSH_quick   ; inline operand = 11
  $D8C5  0D                         LOADL_quick   ; inline operand = 13
  $D8C6  B0                         DEREF
  $D8C7  B1                         POPSTORE
  $D8C8  8D 7F                      BYTE_PUSH_imm1         +127
  $D8CA  0D                         LOADL_quick   ; inline operand = 13
  $D8CB  8F 11                      BYTE_ADD_imm1          +17
  $D8CD  B4                         POPR
  $D8CE  B3                         PUSHL
  $D8CF  D3                         BYTE_DEREF
  $D8D0  DA                         AND
  $D8D1  D4                         BYTE_POPSTORE
  $D8D2  40                         LOADL_qimm   ; inline operand = 0
  $D8D3  CF                         RETURN
 >$D8D4  0B                         LOADL_quick   ; inline operand = 11
  $D8D5  B0                         DEREF
  $D8D6  D6 B4 D8                   JUMP_abs               $D8B4

; ============================================================
; sub $D8DC   (frame_off=-2, body @ $D8E1)
; ============================================================
  $D8E1  0C                         LOADL_quick   ; inline operand = 12
  $D8E2  72                         ADD_qimm   ; inline operand = 2
 >$D8E3  2B                         STORE_quick   ; inline operand = 11
  $D8E4  0B                         LOADL_quick   ; inline operand = 11
  $D8E5  B0                         DEREF
  $D8E6  D7 EC D8                   JUMPT_abs              $D8EC
  $D8E9  89 FF                      BYTE_LOADL_imm1        -1
  $D8EB  CF                         RETURN
 >$D8EC  0B                         LOADL_quick   ; inline operand = 11
  $D8ED  B0                         DEREF
  $D8EE  1D                         LOADR_quick   ; inline operand = 13
  $D8EF  C0                         CMPEQ
  $D8F0  D8 03 D9                   JUMPF_abs              $D903
  $D8F3  3B                         PUSH_quick   ; inline operand = 11
  $D8F4  0D                         LOADL_quick   ; inline operand = 13
  $D8F5  B0                         DEREF
  $D8F6  B1                         POPSTORE
  $D8F7  8D 7F                      BYTE_PUSH_imm1         +127
  $D8F9  0D                         LOADL_quick   ; inline operand = 13
  $D8FA  8F 11                      BYTE_ADD_imm1          +17
  $D8FC  B4                         POPR
  $D8FD  B3                         PUSHL
  $D8FE  D3                         BYTE_DEREF
  $D8FF  DA                         AND
  $D900  D4                         BYTE_POPSTORE
  $D901  40                         LOADL_qimm   ; inline operand = 0
  $D902  CF                         RETURN
 >$D903  0B                         LOADL_quick   ; inline operand = 11
  $D904  B0                         DEREF
  $D905  D6 E3 D8                   JUMP_abs               $D8E3

; ============================================================
; sub $D90B   (frame_off=-2, body @ $D910)
; ============================================================
  $D910  0C                         LOADL_quick   ; inline operand = 12
  $D911  74                         ADD_qimm   ; inline operand = 4
 >$D912  2B                         STORE_quick   ; inline operand = 11
  $D913  0B                         LOADL_quick   ; inline operand = 11
  $D914  B0                         DEREF
  $D915  D7 1B D9                   JUMPT_abs              $D91B
  $D918  89 FF                      BYTE_LOADL_imm1        -1
  $D91A  CF                         RETURN
 >$D91B  0B                         LOADL_quick   ; inline operand = 11
  $D91C  B0                         DEREF
  $D91D  1D                         LOADR_quick   ; inline operand = 13
  $D91E  C0                         CMPEQ
  $D91F  D8 32 D9                   JUMPF_abs              $D932
  $D922  3B                         PUSH_quick   ; inline operand = 11
  $D923  0D                         LOADL_quick   ; inline operand = 13
  $D924  B0                         DEREF
  $D925  B1                         POPSTORE
  $D926  8D 7F                      BYTE_PUSH_imm1         +127
  $D928  0D                         LOADL_quick   ; inline operand = 13
  $D929  8F 11                      BYTE_ADD_imm1          +17
  $D92B  B4                         POPR
  $D92C  B3                         PUSHL
  $D92D  D3                         BYTE_DEREF
  $D92E  DA                         AND
  $D92F  D4                         BYTE_POPSTORE
  $D930  40                         LOADL_qimm   ; inline operand = 0
  $D931  CF                         RETURN
 >$D932  0B                         LOADL_quick   ; inline operand = 11
  $D933  B0                         DEREF
  $D934  D6 12 D9                   JUMP_abs               $D912

; ============================================================
; sub $D93A   (frame_off=+0, body @ $D93F)
; ============================================================
  $D93F  AC 15 CF                   CALL_abs               $CF15 (msgbox_de5c) {bytecode}
  $D942  0E                         LOADL_quick   ; inline operand = 14
  $D943  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $D946  BC                         SUB
  $D947  8B 18                      BYTE_LOADR_imm1        +24
  $D949  B8                         UDIV
  $D94A  D0                         INC
  $D94B  B3                         PUSHL
  $D94C  3D                         PUSH_quick   ; inline operand = 13
  $D94D  E9 B8 D1 02                CALL_abs_imm1          $D1B8 (load_char_record) {bytecode}, $02
  $D951  B3                         PUSHL
  $D952  3C                         PUSH_quick   ; inline operand = 12
  $D953  8E 70 DE                   PUSH_imm2              $DE70
  $D956  E9 35 CF 08                CALL_abs_imm1          $CF35 (draw_titled_de64) {bytecode}, $08
 >$D95A  60                         PUSH_qimm   ; inline operand = 0
  $D95B  6F                         PUSH_qimm   ; inline operand = 15
  $D95C  E9 3F EE 04                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $04
  $D960  D8 5A D9                   JUMPF_abs              $D95A
  $D963  CF                         RETURN

; ============================================================
; sub $D964   (frame_off=+0, body @ $D969)
; ============================================================
  $D969  3D                         PUSH_quick   ; inline operand = 13
  $D96A  3C                         PUSH_quick   ; inline operand = 12
  $D96B  E9 AE D8 04                CALL_abs_imm1          $D8AE (list_unlink_0) {bytecode}, $04
  $D96F  8B FF                      BYTE_LOADR_imm1        -1
  $D971  C0                         CMPEQ
  $D972  D8 78 D9                   JUMPF_abs              $D978
  $D975  89 FF                      BYTE_LOADL_imm1        -1
  $D977  CF                         RETURN
 >$D978  40                         LOADL_qimm   ; inline operand = 0
  $D979  CF                         RETURN

; ============================================================
; sub $D97A   (frame_off=+0, body @ $D97F)
; ============================================================
  $D97F  3D                         PUSH_quick   ; inline operand = 13
  $D980  3C                         PUSH_quick   ; inline operand = 12
  $D981  E9 DC D8 04                CALL_abs_imm1          $D8DC (list_unlink_2) {bytecode}, $04
  $D985  8B FF                      BYTE_LOADR_imm1        -1
  $D987  C0                         CMPEQ
  $D988  D8 8E D9                   JUMPF_abs              $D98E
  $D98B  89 FF                      BYTE_LOADL_imm1        -1
  $D98D  CF                         RETURN
 >$D98E  40                         LOADL_qimm   ; inline operand = 0
  $D98F  CF                         RETURN

; ============================================================
; sub $D990   (frame_off=+0, body @ $D995)
; ============================================================
  $D995  3D                         PUSH_quick   ; inline operand = 13
  $D996  3C                         PUSH_quick   ; inline operand = 12
  $D997  E9 0B D9 04                CALL_abs_imm1          $D90B (list_unlink_4) {bytecode}, $04
  $D99B  8B FF                      BYTE_LOADR_imm1        -1
  $D99D  C0                         CMPEQ
  $D99E  D8 A4 D9                   JUMPF_abs              $D9A4
  $D9A1  89 FF                      BYTE_LOADL_imm1        -1
  $D9A3  CF                         RETURN
 >$D9A4  40                         LOADL_qimm   ; inline operand = 0
  $D9A5  CF                         RETURN

; ============================================================
; sub $D9A6   (frame_off=+0, body @ $D9AB)
; ============================================================
  $D9AB  3E                         PUSH_quick   ; inline operand = 14
  $D9AC  3C                         PUSH_quick   ; inline operand = 12
  $D9AD  E9 AE D8 04                CALL_abs_imm1          $D8AE (list_unlink_0) {bytecode}, $04
  $D9B1  8B FF                      BYTE_LOADR_imm1        -1
  $D9B3  C0                         CMPEQ
  $D9B4  D8 BA D9                   JUMPF_abs              $D9BA
  $D9B7  89 FF                      BYTE_LOADL_imm1        -1
  $D9B9  CF                         RETURN
 >$D9BA  3E                         PUSH_quick   ; inline operand = 14
  $D9BB  0D                         LOADL_quick   ; inline operand = 13
  $D9BC  B0                         DEREF
  $D9BD  B1                         POPSTORE
  $D9BE  3D                         PUSH_quick   ; inline operand = 13
  $D9BF  0E                         LOADL_quick   ; inline operand = 14
  $D9C0  B1                         POPSTORE
  $D9C1  0E                         LOADL_quick   ; inline operand = 14
  $D9C2  74                         ADD_qimm   ; inline operand = 4
  $D9C3  B3                         PUSHL
  $D9C4  0D                         LOADL_quick   ; inline operand = 13
  $D9C5  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $D9C8  BC                         SUB
  $D9C9  8B 18                      BYTE_LOADR_imm1        +24
  $D9CB  B8                         UDIV
  $D9CC  D4                         BYTE_POPSTORE
  $D9CD  8E 80 00                   PUSH_imm2              $0080
  $D9D0  0E                         LOADL_quick   ; inline operand = 14
  $D9D1  8F 11                      BYTE_ADD_imm1          +17
  $D9D3  B4                         POPR
  $D9D4  B3                         PUSHL
  $D9D5  D3                         BYTE_DEREF
  $D9D6  DB                         OR
  $D9D7  D4                         BYTE_POPSTORE
  $D9D8  40                         LOADL_qimm   ; inline operand = 0
  $D9D9  CF                         RETURN

; ============================================================
; sub $D9DA   (frame_off=-2, body @ $D9DF)
; ============================================================
  $D9DF  3E                         PUSH_quick   ; inline operand = 14
  $D9E0  3C                         PUSH_quick   ; inline operand = 12
  $D9E1  E9 DC D8 04                CALL_abs_imm1          $D8DC (list_unlink_2) {bytecode}, $04
  $D9E5  8B FF                      BYTE_LOADR_imm1        -1
  $D9E7  C0                         CMPEQ
  $D9E8  D8 EE D9                   JUMPF_abs              $D9EE
  $D9EB  89 FF                      BYTE_LOADL_imm1        -1
  $D9ED  CF                         RETURN
 >$D9EE  3E                         PUSH_quick   ; inline operand = 14
  $D9EF  0D                         LOADL_quick   ; inline operand = 13
  $D9F0  72                         ADD_qimm   ; inline operand = 2
  $D9F1  B0                         DEREF
  $D9F2  B1                         POPSTORE
  $D9F3  0D                         LOADL_quick   ; inline operand = 13
  $D9F4  72                         ADD_qimm   ; inline operand = 2
  $D9F5  B3                         PUSHL
  $D9F6  0E                         LOADL_quick   ; inline operand = 14
  $D9F7  B1                         POPSTORE
  $D9F8  0E                         LOADL_quick   ; inline operand = 14
  $D9F9  74                         ADD_qimm   ; inline operand = 4
  $D9FA  B3                         PUSHL
  $D9FB  0D                         LOADL_quick   ; inline operand = 13
  $D9FC  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $D9FF  BC                         SUB
  $DA00  8B 18                      BYTE_LOADR_imm1        +24
  $DA02  B8                         UDIV
  $DA03  D4                         BYTE_POPSTORE
  $DA04  8E 80 00                   PUSH_imm2              $0080
  $DA07  0E                         LOADL_quick   ; inline operand = 14
  $DA08  8F 11                      BYTE_ADD_imm1          +17
  $DA0A  B4                         POPR
  $DA0B  B3                         PUSHL
  $DA0C  D3                         BYTE_DEREF
  $DA0D  DB                         OR
  $DA0E  D4                         BYTE_POPSTORE
  $DA0F  40                         LOADL_qimm   ; inline operand = 0
  $DA10  CF                         RETURN

; ============================================================
; sub $DA11   (frame_off=-2, body @ $DA16)
; ============================================================
  $DA16  3E                         PUSH_quick   ; inline operand = 14
  $DA17  3C                         PUSH_quick   ; inline operand = 12
  $DA18  E9 0B D9 04                CALL_abs_imm1          $D90B (list_unlink_4) {bytecode}, $04
  $DA1C  8B FF                      BYTE_LOADR_imm1        -1
  $DA1E  C0                         CMPEQ
  $DA1F  D8 25 DA                   JUMPF_abs              $DA25
  $DA22  89 FF                      BYTE_LOADL_imm1        -1
  $DA24  CF                         RETURN
 >$DA25  3E                         PUSH_quick   ; inline operand = 14
  $DA26  0D                         LOADL_quick   ; inline operand = 13
  $DA27  74                         ADD_qimm   ; inline operand = 4
  $DA28  B0                         DEREF
  $DA29  B1                         POPSTORE
  $DA2A  0D                         LOADL_quick   ; inline operand = 13
  $DA2B  74                         ADD_qimm   ; inline operand = 4
  $DA2C  B3                         PUSHL
  $DA2D  0E                         LOADL_quick   ; inline operand = 14
  $DA2E  B1                         POPSTORE
  $DA2F  0E                         LOADL_quick   ; inline operand = 14
  $DA30  74                         ADD_qimm   ; inline operand = 4
  $DA31  B3                         PUSHL
  $DA32  0D                         LOADL_quick   ; inline operand = 13
  $DA33  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $DA36  BC                         SUB
  $DA37  8B 18                      BYTE_LOADR_imm1        +24
  $DA39  B8                         UDIV
  $DA3A  D4                         BYTE_POPSTORE
  $DA3B  8E 80 00                   PUSH_imm2              $0080
  $DA3E  0E                         LOADL_quick   ; inline operand = 14
  $DA3F  8F 11                      BYTE_ADD_imm1          +17
  $DA41  B4                         POPR
  $DA42  B3                         PUSHL
  $DA43  D3                         BYTE_DEREF
  $DA44  DB                         OR
  $DA45  D4                         BYTE_POPSTORE
  $DA46  40                         LOADL_qimm   ; inline operand = 0
  $DA47  CF                         RETURN

; ============================================================
; sub $DA48   (frame_off=-2, body @ $DA4D)
; ============================================================
  $DA4D  3E                         PUSH_quick   ; inline operand = 14
  $DA4E  3C                         PUSH_quick   ; inline operand = 12
  $DA4F  E9 AE D8 04                CALL_abs_imm1          $D8AE (list_unlink_0) {bytecode}, $04
  $DA53  8B FF                      BYTE_LOADR_imm1        -1
  $DA55  C0                         CMPEQ
  $DA56  D8 5C DA                   JUMPF_abs              $DA5C
  $DA59  89 FF                      BYTE_LOADL_imm1        -1
  $DA5B  CF                         RETURN
 >$DA5C  3E                         PUSH_quick   ; inline operand = 14
  $DA5D  0D                         LOADL_quick   ; inline operand = 13
  $DA5E  72                         ADD_qimm   ; inline operand = 2
  $DA5F  B0                         DEREF
  $DA60  B1                         POPSTORE
  $DA61  0D                         LOADL_quick   ; inline operand = 13
  $DA62  72                         ADD_qimm   ; inline operand = 2
  $DA63  B3                         PUSHL
  $DA64  0E                         LOADL_quick   ; inline operand = 14
  $DA65  B1                         POPSTORE
  $DA66  0E                         LOADL_quick   ; inline operand = 14
  $DA67  74                         ADD_qimm   ; inline operand = 4
  $DA68  B3                         PUSHL
  $DA69  0D                         LOADL_quick   ; inline operand = 13
  $DA6A  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $DA6D  BC                         SUB
  $DA6E  8B 18                      BYTE_LOADR_imm1        +24
  $DA70  B8                         UDIV
  $DA71  D4                         BYTE_POPSTORE
  $DA72  8E 80 00                   PUSH_imm2              $0080
  $DA75  0E                         LOADL_quick   ; inline operand = 14
  $DA76  8F 11                      BYTE_ADD_imm1          +17
  $DA78  B4                         POPR
  $DA79  B3                         PUSHL
  $DA7A  D3                         BYTE_DEREF
  $DA7B  DB                         OR
  $DA7C  D4                         BYTE_POPSTORE
  $DA7D  40                         LOADL_qimm   ; inline operand = 0
  $DA7E  CF                         RETURN

; ============================================================
; sub $DA7F   (frame_off=-2, body @ $DA84)
; ============================================================
  $DA84  3E                         PUSH_quick   ; inline operand = 14
  $DA85  3C                         PUSH_quick   ; inline operand = 12
  $DA86  E9 DC D8 04                CALL_abs_imm1          $D8DC (list_unlink_2) {bytecode}, $04
  $DA8A  8B FF                      BYTE_LOADR_imm1        -1
  $DA8C  C0                         CMPEQ
  $DA8D  D8 93 DA                   JUMPF_abs              $DA93
  $DA90  89 FF                      BYTE_LOADL_imm1        -1
  $DA92  CF                         RETURN
 >$DA93  3E                         PUSH_quick   ; inline operand = 14
  $DA94  0D                         LOADL_quick   ; inline operand = 13
  $DA95  B0                         DEREF
  $DA96  B1                         POPSTORE
  $DA97  3D                         PUSH_quick   ; inline operand = 13
  $DA98  0E                         LOADL_quick   ; inline operand = 14
  $DA99  B1                         POPSTORE
  $DA9A  0E                         LOADL_quick   ; inline operand = 14
  $DA9B  74                         ADD_qimm   ; inline operand = 4
  $DA9C  B3                         PUSHL
  $DA9D  0D                         LOADL_quick   ; inline operand = 13
  $DA9E  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $DAA1  BC                         SUB
  $DAA2  8B 18                      BYTE_LOADR_imm1        +24
  $DAA4  B8                         UDIV
  $DAA5  D4                         BYTE_POPSTORE
  $DAA6  8E 80 00                   PUSH_imm2              $0080
  $DAA9  0E                         LOADL_quick   ; inline operand = 14
  $DAAA  8F 11                      BYTE_ADD_imm1          +17
  $DAAC  B4                         POPR
  $DAAD  B3                         PUSHL
  $DAAE  D3                         BYTE_DEREF
  $DAAF  DB                         OR
  $DAB0  D4                         BYTE_POPSTORE
  $DAB1  40                         LOADL_qimm   ; inline operand = 0
  $DAB2  CF                         RETURN

; ============================================================
; sub $DAB3   (frame_off=-2, body @ $DAB8)
; ============================================================
  $DAB8  3E                         PUSH_quick   ; inline operand = 14
  $DAB9  3C                         PUSH_quick   ; inline operand = 12
  $DABA  E9 DC D8 04                CALL_abs_imm1          $D8DC (list_unlink_2) {bytecode}, $04
  $DABE  8B FF                      BYTE_LOADR_imm1        -1
  $DAC0  C0                         CMPEQ
  $DAC1  D8 C7 DA                   JUMPF_abs              $DAC7
  $DAC4  89 FF                      BYTE_LOADL_imm1        -1
  $DAC6  CF                         RETURN
 >$DAC7  3E                         PUSH_quick   ; inline operand = 14
  $DAC8  0D                         LOADL_quick   ; inline operand = 13
  $DAC9  74                         ADD_qimm   ; inline operand = 4
  $DACA  B0                         DEREF
  $DACB  B1                         POPSTORE
  $DACC  0D                         LOADL_quick   ; inline operand = 13
  $DACD  74                         ADD_qimm   ; inline operand = 4
  $DACE  B3                         PUSHL
  $DACF  0E                         LOADL_quick   ; inline operand = 14
  $DAD0  B1                         POPSTORE
  $DAD1  0E                         LOADL_quick   ; inline operand = 14
  $DAD2  74                         ADD_qimm   ; inline operand = 4
  $DAD3  B3                         PUSHL
  $DAD4  0D                         LOADL_quick   ; inline operand = 13
  $DAD5  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $DAD8  BC                         SUB
  $DAD9  8B 18                      BYTE_LOADR_imm1        +24
  $DADB  B8                         UDIV
  $DADC  D4                         BYTE_POPSTORE
  $DADD  8E 80 00                   PUSH_imm2              $0080
  $DAE0  0E                         LOADL_quick   ; inline operand = 14
  $DAE1  8F 11                      BYTE_ADD_imm1          +17
  $DAE3  B4                         POPR
  $DAE4  B3                         PUSHL
  $DAE5  D3                         BYTE_DEREF
  $DAE6  DB                         OR
  $DAE7  D4                         BYTE_POPSTORE
  $DAE8  40                         LOADL_qimm   ; inline operand = 0
  $DAE9  CF                         RETURN

; ============================================================
; sub $DAEA   (frame_off=-2, body @ $DAEF)
; ============================================================
  $DAEF  3E                         PUSH_quick   ; inline operand = 14
  $DAF0  3C                         PUSH_quick   ; inline operand = 12
  $DAF1  E9 AE D8 04                CALL_abs_imm1          $D8AE (list_unlink_0) {bytecode}, $04
  $DAF5  8B FF                      BYTE_LOADR_imm1        -1
  $DAF7  C0                         CMPEQ
  $DAF8  D8 FE DA                   JUMPF_abs              $DAFE
  $DAFB  89 FF                      BYTE_LOADL_imm1        -1
  $DAFD  CF                         RETURN
 >$DAFE  3E                         PUSH_quick   ; inline operand = 14
  $DAFF  0D                         LOADL_quick   ; inline operand = 13
  $DB00  74                         ADD_qimm   ; inline operand = 4
  $DB01  B0                         DEREF
  $DB02  B1                         POPSTORE
  $DB03  0D                         LOADL_quick   ; inline operand = 13
  $DB04  74                         ADD_qimm   ; inline operand = 4
  $DB05  B3                         PUSHL
  $DB06  0E                         LOADL_quick   ; inline operand = 14
  $DB07  B1                         POPSTORE
  $DB08  0E                         LOADL_quick   ; inline operand = 14
  $DB09  74                         ADD_qimm   ; inline operand = 4
  $DB0A  B3                         PUSHL
  $DB0B  0D                         LOADL_quick   ; inline operand = 13
  $DB0C  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $DB0F  BC                         SUB
  $DB10  8B 18                      BYTE_LOADR_imm1        +24
  $DB12  B8                         UDIV
  $DB13  D4                         BYTE_POPSTORE
  $DB14  8E 80 00                   PUSH_imm2              $0080
  $DB17  0E                         LOADL_quick   ; inline operand = 14
  $DB18  8F 11                      BYTE_ADD_imm1          +17
  $DB1A  B4                         POPR
  $DB1B  B3                         PUSHL
  $DB1C  D3                         BYTE_DEREF
  $DB1D  DB                         OR
  $DB1E  D4                         BYTE_POPSTORE
  $DB1F  40                         LOADL_qimm   ; inline operand = 0
  $DB20  CF                         RETURN

; ============================================================
; sub $DB21   (frame_off=-2, body @ $DB26)
; ============================================================
  $DB26  3E                         PUSH_quick   ; inline operand = 14
  $DB27  3C                         PUSH_quick   ; inline operand = 12
  $DB28  E9 0B D9 04                CALL_abs_imm1          $D90B (list_unlink_4) {bytecode}, $04
  $DB2C  8B FF                      BYTE_LOADR_imm1        -1
  $DB2E  C0                         CMPEQ
  $DB2F  D8 3E DB                   JUMPF_abs              $DB3E
  $DB32  3C                         PUSH_quick   ; inline operand = 12
  $DB33  3E                         PUSH_quick   ; inline operand = 14
  $DB34  8E 9D DE                   PUSH_imm2              $DE9D
  $DB37  E9 3A D9 06                CALL_abs_imm1          $D93A (show_notice_de70) {bytecode}, $06
  $DB3B  89 FF                      BYTE_LOADL_imm1        -1
  $DB3D  CF                         RETURN
 >$DB3E  3E                         PUSH_quick   ; inline operand = 14
  $DB3F  0D                         LOADL_quick   ; inline operand = 13
  $DB40  B0                         DEREF
  $DB41  B1                         POPSTORE
  $DB42  3D                         PUSH_quick   ; inline operand = 13
  $DB43  0E                         LOADL_quick   ; inline operand = 14
  $DB44  B1                         POPSTORE
  $DB45  0E                         LOADL_quick   ; inline operand = 14
  $DB46  74                         ADD_qimm   ; inline operand = 4
  $DB47  B3                         PUSHL
  $DB48  0D                         LOADL_quick   ; inline operand = 13
  $DB49  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $DB4C  BC                         SUB
  $DB4D  8B 18                      BYTE_LOADR_imm1        +24
  $DB4F  B8                         UDIV
  $DB50  D4                         BYTE_POPSTORE
  $DB51  8E 80 00                   PUSH_imm2              $0080
  $DB54  0E                         LOADL_quick   ; inline operand = 14
  $DB55  8F 11                      BYTE_ADD_imm1          +17
  $DB57  B4                         POPR
  $DB58  B3                         PUSHL
  $DB59  D3                         BYTE_DEREF
  $DB5A  DB                         OR
  $DB5B  D4                         BYTE_POPSTORE
  $DB5C  40                         LOADL_qimm   ; inline operand = 0
  $DB5D  CF                         RETURN

; ============================================================
; sub $DB5E   (frame_off=-2, body @ $DB63)
; ============================================================
  $DB63  3E                         PUSH_quick   ; inline operand = 14
  $DB64  3C                         PUSH_quick   ; inline operand = 12
  $DB65  E9 0B D9 04                CALL_abs_imm1          $D90B (list_unlink_4) {bytecode}, $04
  $DB69  8B FF                      BYTE_LOADR_imm1        -1
  $DB6B  C0                         CMPEQ
  $DB6C  D8 72 DB                   JUMPF_abs              $DB72
  $DB6F  89 FF                      BYTE_LOADL_imm1        -1
  $DB71  CF                         RETURN
 >$DB72  3E                         PUSH_quick   ; inline operand = 14
  $DB73  0D                         LOADL_quick   ; inline operand = 13
  $DB74  72                         ADD_qimm   ; inline operand = 2
  $DB75  B0                         DEREF
  $DB76  B1                         POPSTORE
  $DB77  0D                         LOADL_quick   ; inline operand = 13
  $DB78  72                         ADD_qimm   ; inline operand = 2
  $DB79  B3                         PUSHL
  $DB7A  0E                         LOADL_quick   ; inline operand = 14
  $DB7B  B1                         POPSTORE
  $DB7C  0E                         LOADL_quick   ; inline operand = 14
  $DB7D  74                         ADD_qimm   ; inline operand = 4
  $DB7E  B3                         PUSHL
  $DB7F  0D                         LOADL_quick   ; inline operand = 13
  $DB80  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $DB83  BC                         SUB
  $DB84  8B 18                      BYTE_LOADR_imm1        +24
  $DB86  B8                         UDIV
  $DB87  D4                         BYTE_POPSTORE
  $DB88  8E 80 00                   PUSH_imm2              $0080
  $DB8B  0E                         LOADL_quick   ; inline operand = 14
  $DB8C  8F 11                      BYTE_ADD_imm1          +17
  $DB8E  B4                         POPR
  $DB8F  B3                         PUSHL
  $DB90  D3                         BYTE_DEREF
  $DB91  DB                         OR
  $DB92  D4                         BYTE_POPSTORE
  $DB93  40                         LOADL_qimm   ; inline operand = 0
  $DB94  CF                         RETURN

; ============================================================
; sub $DB95   (frame_off=+0, body @ $DB9A)
; ============================================================
  $DB9A  3D                         PUSH_quick   ; inline operand = 13
  $DB9B  0C                         LOADL_quick   ; inline operand = 12
  $DB9C  B0                         DEREF
  $DB9D  B1                         POPSTORE
  $DB9E  3C                         PUSH_quick   ; inline operand = 12
  $DB9F  0D                         LOADL_quick   ; inline operand = 13
  $DBA0  B1                         POPSTORE
  $DBA1  0D                         LOADL_quick   ; inline operand = 13
  $DBA2  74                         ADD_qimm   ; inline operand = 4
  $DBA3  B3                         PUSHL
  $DBA4  0C                         LOADL_quick   ; inline operand = 12
  $DBA5  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $DBA8  BC                         SUB
  $DBA9  8B 18                      BYTE_LOADR_imm1        +24
  $DBAB  B8                         UDIV
  $DBAC  D4                         BYTE_POPSTORE
  $DBAD  8E 80 00                   PUSH_imm2              $0080
  $DBB0  0D                         LOADL_quick   ; inline operand = 13
  $DBB1  8F 11                      BYTE_ADD_imm1          +17
  $DBB3  B4                         POPR
  $DBB4  B3                         PUSHL
  $DBB5  D3                         BYTE_DEREF
  $DBB6  DB                         OR
  $DBB7  D4                         BYTE_POPSTORE
  $DBB8  CF                         RETURN

; ============================================================
; sub $DBB9   (frame_off=+0, body @ $DBBE)
; ============================================================
  $DBBE  3D                         PUSH_quick   ; inline operand = 13
  $DBBF  0C                         LOADL_quick   ; inline operand = 12
  $DBC0  72                         ADD_qimm   ; inline operand = 2
  $DBC1  B0                         DEREF
  $DBC2  B1                         POPSTORE
  $DBC3  0C                         LOADL_quick   ; inline operand = 12
  $DBC4  72                         ADD_qimm   ; inline operand = 2
  $DBC5  B3                         PUSHL
  $DBC6  0D                         LOADL_quick   ; inline operand = 13
  $DBC7  B1                         POPSTORE
  $DBC8  0D                         LOADL_quick   ; inline operand = 13
  $DBC9  74                         ADD_qimm   ; inline operand = 4
  $DBCA  B3                         PUSHL
  $DBCB  0C                         LOADL_quick   ; inline operand = 12
  $DBCC  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $DBCF  BC                         SUB
  $DBD0  8B 18                      BYTE_LOADR_imm1        +24
  $DBD2  B8                         UDIV
  $DBD3  D4                         BYTE_POPSTORE
  $DBD4  8E 80 00                   PUSH_imm2              $0080
  $DBD7  0D                         LOADL_quick   ; inline operand = 13
  $DBD8  8F 11                      BYTE_ADD_imm1          +17
  $DBDA  B4                         POPR
  $DBDB  B3                         PUSHL
  $DBDC  D3                         BYTE_DEREF
  $DBDD  DB                         OR
  $DBDE  D4                         BYTE_POPSTORE
  $DBDF  CF                         RETURN

; ============================================================
; sub $DBE0   (frame_off=+0, body @ $DBE5)
; ============================================================
  $DBE5  3D                         PUSH_quick   ; inline operand = 13
  $DBE6  0C                         LOADL_quick   ; inline operand = 12
  $DBE7  74                         ADD_qimm   ; inline operand = 4
  $DBE8  B0                         DEREF
  $DBE9  B1                         POPSTORE
  $DBEA  0C                         LOADL_quick   ; inline operand = 12
  $DBEB  74                         ADD_qimm   ; inline operand = 4
  $DBEC  B3                         PUSHL
  $DBED  0D                         LOADL_quick   ; inline operand = 13
  $DBEE  B1                         POPSTORE
  $DBEF  0D                         LOADL_quick   ; inline operand = 13
  $DBF0  74                         ADD_qimm   ; inline operand = 4
  $DBF1  B3                         PUSHL
  $DBF2  0C                         LOADL_quick   ; inline operand = 12
  $DBF3  8C 3A 73                   LOADR_imm2             $733A (prefecture_array)
  $DBF6  BC                         SUB
  $DBF7  8B 18                      BYTE_LOADR_imm1        +24
  $DBF9  B8                         UDIV
  $DBFA  D4                         BYTE_POPSTORE
  $DBFB  8E 80 00                   PUSH_imm2              $0080
  $DBFE  0D                         LOADL_quick   ; inline operand = 13
  $DBFF  8F 11                      BYTE_ADD_imm1          +17
  $DC01  B4                         POPR
  $DC02  B3                         PUSHL
  $DC03  D3                         BYTE_DEREF
  $DC04  DB                         OR
  $DC05  D4                         BYTE_POPSTORE
  $DC06  CF                         RETURN

; ============================================================
; sub $DC07   (frame_off=-2, body @ $DC0C)
; ============================================================
  $DC0C  3E                         PUSH_quick   ; inline operand = 14
  $DC0D  E9 DA DD 02                CALL_abs_imm1          $DDDA {native}, $02
  $DC11  2B                         STORE_quick   ; inline operand = 11
  $DC12  0B                         LOADL_quick   ; inline operand = 11
  $DC13  5C                         LOADR_qimm   ; inline operand = 12
  $DC14  C8                         UCMPGT
  $DC15  D8 1A DC                   JUMPF_abs              $DC1A
  $DC18  4C                         LOADL_qimm   ; inline operand = 12
  $DC19  2B                         STORE_quick   ; inline operand = 11
 >$DC1A  60                         PUSH_qimm   ; inline operand = 0
  $DC1B  E9 33 C7 02                CALL_abs_imm1          $C733 (set_text_mode) {bytecode}, $02
  $DC1F  3D                         PUSH_quick   ; inline operand = 13
  $DC20  3C                         PUSH_quick   ; inline operand = 12
  $DC21  E9 FB C6 04                CALL_abs_imm1          $C6FB (set_cursor_clamped) {bytecode}, $04
  $DC25  0C                         LOADL_quick   ; inline operand = 12
  $DC26  8F 20                      BYTE_ADD_imm1          +32
  $DC28  B3                         PUSHL
  $DC29  8E AA DE                   PUSH_imm2              $DEAA
  $DC2C  E9 82 CB 04                CALL_abs_imm1          $CB82 (draw_format_2x) {bytecode}, $04
  $DC30  3E                         PUSH_quick   ; inline operand = 14
  $DC31  E9 B5 C7 02                CALL_abs_imm1          $C7B5 (render_text_2x) {bytecode}, $02
  $DC35  60                         PUSH_qimm   ; inline operand = 0
  $DC36  E9 33 C7 02                CALL_abs_imm1          $C733 (set_text_mode) {bytecode}, $02
  $DC3A  8E AF DE                   PUSH_imm2              $DEAF
  $DC3D  E9 B5 C7 02                CALL_abs_imm1          $C7B5 (render_text_2x) {bytecode}, $02
  $DC41  CF                         RETURN

; ============================================================
; sub $DC42   (frame_off=-1, body @ $DC47)
; ============================================================
  $DC47  61                         PUSH_qimm   ; inline operand = 1
  $DC48  DE FF FF                   LEAL_far               $FFFF
  $DC4B  B3                         PUSHL
  $DC4C  A0 0D 00                   BYTE_LOADL_far         $000D
  $DC4F  8C 17 9D                   LOADR_imm2             $9D17
  $DC52  BB                         ADD
  $DC53  B3                         PUSHL
  $DC54  8E FB 00                   PUSH_imm2              $00FB
  $DC57  61                         PUSH_qimm   ; inline operand = 1
  $DC58  E9 DC F2 0A                CALL_abs_imm1          $F2DC (memcpy_banked) {native}, $0A
  $DC5C  0C                         LOADL_quick   ; inline operand = 12
  $DC5D  8F 11                      BYTE_ADD_imm1          +17
  $DC5F  D3                         BYTE_DEREF
  $DC60  8B 3F                      BYTE_LOADR_imm1        +63
  $DC62  DA                         AND
  $DC63  52                         LOADR_qimm   ; inline operand = 2
  $DC64  C0                         CMPEQ
  $DC65  D7 74 DC                   JUMPT_abs              $DC74
  $DC68  0C                         LOADL_quick   ; inline operand = 12
  $DC69  8F 11                      BYTE_ADD_imm1          +17
  $DC6B  D3                         BYTE_DEREF
  $DC6C  8B 3F                      BYTE_LOADR_imm1        +63
  $DC6E  DA                         AND
  $DC6F  55                         LOADR_qimm   ; inline operand = 5
  $DC70  C0                         CMPEQ
  $DC71  D8 81 DC                   JUMPF_abs              $DC81
 >$DC74  8D 64                      BYTE_PUSH_imm1         +100
  $DC76  8D 55                      BYTE_PUSH_imm1         +85
  $DC78  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $DC7B  B3                         PUSHL
  $DC7C  E9 3F E1 06                CALL_abs_imm1          $E13F (muldiv) {bytecode}, $06
  $DC80  CF                         RETURN
 >$DC81  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $DC84  B3                         PUSHL
  $DC85  3C                         PUSH_quick   ; inline operand = 12
  $DC86  E9 7F D2 02                CALL_abs_imm1          $D27F (sub_matches_player2) {bytecode}, $02
  $DC8A  D8 93 DC                   JUMPF_abs              $DC93
  $DC8D  A5 F9 71                   BYTE_LOADL_abs         $71F9 (difficulty)
  $DC90  D6 94 DC                   JUMP_abs               $DC94
 >$DC93  40                         LOADL_qimm   ; inline operand = 0
 >$DC94  B4                         POPR
  $DC95  BB                         ADD
  $DC96  CF                         RETURN

; ============================================================
; sub $DC97   (frame_off=+0, body @ $DC9C)
; ============================================================
  $DC9C  8D 64                      BYTE_PUSH_imm1         +100
  $DC9E  E9 16 E2 02                CALL_abs_imm1          $E216 (rand_mod) {bytecode}, $02
  $DCA2  1C                         LOADR_quick   ; inline operand = 12
  $DCA3  C6                         UCMPLT
  $DCA4  CF                         RETURN

; ============================================================
; sub $DCA5   (frame_off=+0, body @ $DCAA)
; ============================================================
  $DCAA  AC 10 D1                   CALL_abs               $D110 (get_scenario) {bytecode}
  $DCAD  8C B2 DE                   LOADR_imm2             $DEB2
  $DCB0  BB                         ADD
  $DCB1  D3                         BYTE_DEREF
  $DCB2  B3                         PUSHL
  $DCB3  E9 8E E2 02                CALL_abs_imm1          $E28E (play_music_if_enabled) {bytecode}, $02
  $DCB7  61                         PUSH_qimm   ; inline operand = 1
  $DCB8  E9 A8 E2 02                CALL_abs_imm1          $E2A8 (set_sound_param) {bytecode}, $02
  $DCBC  CF                         RETURN

; ============================================================
; sub $DCBD   (frame_off=+0, body @ $DCC2)
; ============================================================
  $DCC2  A5 F6 71                   BYTE_LOADL_abs         $71F6 (scenario)
  $DCC5  73                         ADD_qimm   ; inline operand = 3
  $DCC6  53                         LOADR_qimm   ; inline operand = 3
  $DCC7  BA                         UMOD
  $DCC8  D7 CE DC                   JUMPT_abs              $DCCE
  $DCCB  AC A5 DC                   CALL_abs               $DCA5 (play_scenario_music) {bytecode}
 >$DCCE  CF                         RETURN

; ============================================================
; sub $DCCF   (frame_off=+0, body @ $DCD4)
; ============================================================
  $DCD4  AC 10 D1                   CALL_abs               $D110 (get_scenario) {bytecode}
  $DCD7  8C B6 DE                   LOADR_imm2             $DEB6
  $DCDA  BB                         ADD
  $DCDB  D3                         BYTE_DEREF
  $DCDC  B3                         PUSHL
  $DCDD  E9 8E E2 02                CALL_abs_imm1          $E28E (play_music_if_enabled) {bytecode}, $02
  $DCE1  61                         PUSH_qimm   ; inline operand = 1
  $DCE2  E9 A8 E2 02                CALL_abs_imm1          $E2A8 (set_sound_param) {bytecode}, $02
  $DCE6  CF                         RETURN

; ============================================================
; sub $DCE7   (frame_off=+0, body @ $DCEC)
; ============================================================
  $DCEC  41                         LOADL_qimm   ; inline operand = 1
  $DCED  A9 0A 7A                   BYTE_STORE_abs         $7A0A (battle_active)
  $DCF0  65                         PUSH_qimm   ; inline operand = 5
  $DCF1  E9 3B E0 02                CALL_abs_imm1          $E03B (os_run_mode) {bytecode}, $02
  $DCF5  CF                         RETURN

; ============================================================
; sub $DCF6   (frame_off=-2, body @ $DCFB)
; ============================================================
  $DCFB  A4 9C 79                   LOADL_abs              $799C (os_mode)
  $DCFE  2B                         STORE_quick   ; inline operand = 11
  $DCFF  AC E7 DC                   CALL_abs               $DCE7 (enter_mode5) {bytecode}
  $DD02  CF                         RETURN

; ============================================================
; sub $DD03   (frame_off=-2, body @ $DD08)
; ============================================================
  $DD08  A4 9C 79                   LOADL_abs              $799C (os_mode)
  $DD0B  2B                         STORE_quick   ; inline operand = 11
  $DD0C  AC CF DC                   CALL_abs               $DCCF (play_scenario_music2) {bytecode}
  $DD0F  40                         LOADL_qimm   ; inline operand = 0
  $DD10  A8 DA 77                   STORE_abs              $77DA (status_active)
  $DD13  62                         PUSH_qimm   ; inline operand = 2
  $DD14  E9 3B E0 02                CALL_abs_imm1          $E03B (os_run_mode) {bytecode}, $02
  $DD18  AC E7 DC                   CALL_abs               $DCE7 (enter_mode5) {bytecode}
  $DD1B  CF                         RETURN

; ============================================================
; sub $DD1C   (frame_off=+0, body @ $DD21)
; ============================================================
  $DD21  40                         LOADL_qimm   ; inline operand = 0
  $DD22  A8 CC 79                   STORE_abs              $79CC (blink_callback)
  $DD25  40                         LOADL_qimm   ; inline operand = 0
  $DD26  A8 CA 79                   STORE_abs              $79CA (map_focus)
  $DD29  89 FF                      BYTE_LOADL_imm1        -1
  $DD2B  A8 0C 7A                   STORE_abs              $7A0C (sel_map_cell)
  $DD2E  8A FF 00                   LOADL_imm2             $00FF
  $DD31  A9 0A 7A                   BYTE_STORE_abs         $7A0A (battle_active)
  $DD34  40                         LOADL_qimm   ; inline operand = 0
  $DD35  A8 0E 7A                   STORE_abs              $7A0E (captured_officer)
  $DD38  40                         LOADL_qimm   ; inline operand = 0
  $DD39  A8 08 7A                   STORE_abs              $7A08 (recruit_flag)
  $DD3C  60                         PUSH_qimm   ; inline operand = 0
  $DD3D  8D 31                      BYTE_PUSH_imm1         +49
  $DD3F  8E 10 7A                   PUSH_imm2              $7A10
  $DD42  E9 5C DD 06                CALL_abs_imm1          $DD5C {native}, $06
  $DD46  40                         LOADL_qimm   ; inline operand = 0
  $DD47  A9 41 7A                   BYTE_STORE_abs         $7A41 (msgbox_overlay_active)
  $DD4A  40                         LOADL_qimm   ; inline operand = 0
  $DD4B  A8 42 7A                   STORE_abs              $7A42 (saved_sprite_handle)
  $DD4E  CF                         RETURN

; ============================================================
; sub $DD4F   (frame_off=+0, body @ $DD54)
; ============================================================
  $DD54  0C                         LOADL_quick   ; inline operand = 12
  $DD55  57                         LOADR_qimm   ; inline operand = 7
  $DD56  B5                         MULT
  $DD57  8C DF 77                   LOADR_imm2             $77DF (battle_roster)
  $DD5A  BB                         ADD
  $DD5B  CF                         RETURN

