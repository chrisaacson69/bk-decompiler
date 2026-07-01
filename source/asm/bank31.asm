VM bytecode disassembly
  ROM:          Bandit Kings of Ancient China (USA).nes
  mode:         bulk dump of bank 31
  opcode spec:  vm-opcodes-v2.toml via nobunaga_vm.OPCODE_INFO (execution-validated lengths)
  labels:       0 CPU addresses named

  bank 31: found 25 bytecode-subroutine stubs

; ============================================================
; sub $E003   (frame_off=-4, body @ $E008)
; ============================================================
  $E008  61                         PUSH_qimm   ; inline operand = 1
  $E009  64                         PUSH_qimm   ; inline operand = 4
  $E00A  61                         PUSH_qimm   ; inline operand = 1
  $E00B  E9 3F EE 06                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $06
  $E00F  40                         LOADL_qimm   ; inline operand = 0
  $E010  2B                         STORE_quick   ; inline operand = 11
 >$E011  6F                         PUSH_qimm   ; inline operand = 15
  $E012  3B                         PUSH_quick   ; inline operand = 11
  $E013  6A                         PUSH_qimm   ; inline operand = 10
  $E014  E9 3F EE 06                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $06
  $E018  0B                         LOADL_quick   ; inline operand = 11
  $E019  D0                         INC
  $E01A  2B                         STORE_quick   ; inline operand = 11
  $E01B  0B                         LOADL_quick   ; inline operand = 11
  $E01C  8B 20                      BYTE_LOADR_imm1        +32
  $E01E  C6                         UCMPLT
  $E01F  D7 11 E0                   JUMPT_abs              $E011
  $E022  8A C6 79                   LOADL_imm2             $79C6
  $E025  8C 04 60                   LOADR_imm2             $6004
  $E028  BC                         SUB
  $E029  72                         ADD_qimm   ; inline operand = 2
  $E02A  2A                         STORE_quick   ; inline operand = 10
  $E02B  3A                         PUSH_quick   ; inline operand = 10
  $E02C  8E 04 60                   PUSH_imm2              $6004
  $E02F  8E 04 A0                   PUSH_imm2              $A004
  $E032  8E F7 00                   PUSH_imm2              $00F7
  $E035  62                         PUSH_qimm   ; inline operand = 2
  $E036  E9 DC F2 0A                CALL_abs_imm1          $F2DC (memcpy_banked) {native}, $0A
  $E03A  CF                         RETURN

; ============================================================
; sub $E03B   (frame_off=+0, body @ $E040)
; ============================================================
  $E040  0C                         LOADL_quick   ; inline operand = 12
  $E041  A8 9C 79                   STORE_abs              $799C (os_mode)
  $E044  0C                         LOADL_quick   ; inline operand = 12
  $E045  D5 00 00 07 00 63 E0 5A E0 64 E0 6A ... SWITCH_contig          limit=7   ; .table 7 word targets (contiguous); SWITCH 0=>$E05A 1=>$E064 2=>$E06A 3=>$E070 4=>$E070 5=>$E07C 6=>$E076 default=>$E063
 >$E05A  8E E1 00                   PUSH_imm2              $00E1
 >$E05D  61                         PUSH_qimm   ; inline operand = 1
  $E05E  62                         PUSH_qimm   ; inline operand = 2
  $E05F  E9 3F EE 06                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $06
 >$E063  CF                         RETURN
 >$E064  8E EE 00                   PUSH_imm2              $00EE
  $E067  D6 5D E0                   JUMP_abs               $E05D
 >$E06A  8E E9 00                   PUSH_imm2              $00E9
  $E06D  D6 5D E0                   JUMP_abs               $E05D
 >$E070  8E E0 00                   PUSH_imm2              $00E0
  $E073  D6 5D E0                   JUMP_abs               $E05D
 >$E076  8E FA 00                   PUSH_imm2              $00FA
  $E079  D6 5D E0                   JUMP_abs               $E05D
 >$E07C  8E EC 00                   PUSH_imm2              $00EC
  $E07F  D6 5D E0                   JUMP_abs               $E05D

; ============================================================
; sub $E082   (frame_off=-4, body @ $E087)
; ============================================================
  $E087  8A 31 72                   LOADL_imm2             $7231 (player_slots)
  $E08A  2A                         STORE_quick   ; inline operand = 10
  $E08B  47                         LOADL_qimm   ; inline operand = 7
  $E08C  2B                         STORE_quick   ; inline operand = 11
 >$E08D  0A                         LOADL_quick   ; inline operand = 10
  $E08E  D3                         BYTE_DEREF
  $E08F  8C FF 00                   LOADR_imm2             $00FF
  $E092  C1                         CMPNE
  $E093  D8 98 E0                   JUMPF_abs              $E098
  $E096  41                         LOADL_qimm   ; inline operand = 1
  $E097  CF                         RETURN
 >$E098  0A                         LOADL_quick   ; inline operand = 10
  $E099  D0                         INC
  $E09A  2A                         STORE_quick   ; inline operand = 10
  $E09B  0B                         LOADL_quick   ; inline operand = 11
  $E09C  D1                         DEC
  $E09D  2B                         STORE_quick   ; inline operand = 11
  $E09E  0B                         LOADL_quick   ; inline operand = 11
  $E09F  D7 8D E0                   JUMPT_abs              $E08D
  $E0A2  40                         LOADL_qimm   ; inline operand = 0
  $E0A3  CF                         RETURN

; ============================================================
; sub $E0A4   (frame_off=+0, body @ $E0A9)
; ============================================================
  $E0A9  AC 82 E0                   CALL_abs               $E082 (slots7231_any_active) {bytecode}
  $E0AC  D8 B3 E0                   JUMPF_abs              $E0B3
  $E0AF  40                         LOADL_qimm   ; inline operand = 0
  $E0B0  D6 B4 E0                   JUMP_abs               $E0B4
 >$E0B3  41                         LOADL_qimm   ; inline operand = 1
 >$E0B4  CF                         RETURN

; ============================================================
; sub $E0B5   (frame_off=-1, body @ $E0BA)
; ============================================================
  $E0BA  A5 F6 71                   BYTE_LOADL_abs         $71F6 (scenario)
  $E0BD  53                         LOADR_qimm   ; inline operand = 3
  $E0BE  C6                         UCMPLT
  $E0BF  D8 C9 E0                   JUMPF_abs              $E0C9
  $E0C2  A5 F6 71                   BYTE_LOADL_abs         $71F6 (scenario)
  $E0C5  7C                         ADD_qimm   ; inline operand = 12
  $E0C6  D6 CC E0                   JUMP_abs               $E0CC
 >$E0C9  A5 F6 71                   BYTE_LOADL_abs         $71F6 (scenario)
 >$E0CC  8F FD                      BYTE_ADD_imm1          -3
  $E0CE  A2 FF FF                   BYTE_STORE_far         $FFFF
  $E0D1  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $E0D4  53                         LOADR_qimm   ; inline operand = 3
  $E0D5  B8                         UDIV
  $E0D6  73                         ADD_qimm   ; inline operand = 3
  $E0D7  B3                         PUSHL
  $E0D8  8D 1A                      BYTE_PUSH_imm1         +26
  $E0DA  E9 3F EE 04                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $04
  $E0DE  61                         PUSH_qimm   ; inline operand = 1
  $E0DF  8D 1B                      BYTE_PUSH_imm1         +27
  $E0E1  E9 3F EE 04                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $04
  $E0E5  CF                         RETURN

; ============================================================
; sub $E0E6   (frame_off=+0, body @ $E0EB)
; ============================================================
 >$E0EB  AC 03 E0                   CALL_abs               $E003 (init_display) {bytecode}
  $E0EE  66                         PUSH_qimm   ; inline operand = 6
  $E0EF  E9 3B E0 02                CALL_abs_imm1          $E03B (os_run_mode) {bytecode}, $02
  $E0F3  64                         PUSH_qimm   ; inline operand = 4
  $E0F4  E9 3B E0 02                CALL_abs_imm1          $E03B (os_run_mode) {bytecode}, $02
  $E0F8  AC B5 E0                   CALL_abs               $E0B5 (play_music_for_71F6) {bytecode}
 >$E0FB  A4 FD 71                   LOADL_abs              $71FD (resume_flag)
  $E0FE  D7 06 E1                   JUMPT_abs              $E106
  $E101  61                         PUSH_qimm   ; inline operand = 1
  $E102  E9 3B E0 02                CALL_abs_imm1          $E03B (os_run_mode) {bytecode}, $02
 >$E106  A5 FA 71                   BYTE_LOADL_abs         $71FA (pending_event)
  $E109  53                         LOADR_qimm   ; inline operand = 3
  $E10A  C1                         CMPNE
  $E10B  D8 13 E1                   JUMPF_abs              $E113
  $E10E  60                         PUSH_qimm   ; inline operand = 0
  $E10F  E9 3B E0 02                CALL_abs_imm1          $E03B (os_run_mode) {bytecode}, $02
 >$E113  A5 FA 71                   BYTE_LOADL_abs         $71FA (pending_event)
  $E116  53                         LOADR_qimm   ; inline operand = 3
  $E117  C0                         CMPEQ
  $E118  D8 2D E1                   JUMPF_abs              $E12D
  $E11B  AC A4 E0                   CALL_abs               $E0A4 (slots7231_all_empty) {bytecode}
  $E11E  D8 28 E1                   JUMPF_abs              $E128
 >$E121  40                         LOADL_qimm   ; inline operand = 0
  $E122  A9 FA 71                   BYTE_STORE_abs         $71FA (pending_event)
  $E125  D6 EB E0                   JUMP_abs               $E0EB
 >$E128  63                         PUSH_qimm   ; inline operand = 3
  $E129  E9 3B E0 02                CALL_abs_imm1          $E03B (os_run_mode) {bytecode}, $02
 >$E12D  A5 FA 71                   BYTE_LOADL_abs         $71FA (pending_event)
  $E130  55                         LOADR_qimm   ; inline operand = 5
  $E131  C0                         CMPEQ
  $E132  D8 FB E0                   JUMPF_abs              $E0FB
  $E135  D6 21 E1                   JUMP_abs               $E121

; ============================================================
; sub $E13F   (frame_off=+0, body @ $E144)
; ============================================================
  $E144  0E                         LOADL_quick   ; inline operand = 14
  $E145  D7 4B E1                   JUMPT_abs              $E14B
  $E148  89 FF                      BYTE_LOADL_imm1        -1
  $E14A  CF                         RETURN
 >$E14B  0E                         LOADL_quick   ; inline operand = 14
  $E14C  B7 26                      LONG                   $26
  $E14E  B7 14                      LONG                   $14
  $E150  0D                         LOADL_quick   ; inline operand = 13
  $E151  B7 26                      LONG                   $26
  $E153  B7 14                      LONG                   $14
  $E155  0C                         LOADL_quick   ; inline operand = 12
  $E156  B7 26                      LONG                   $26
  $E158  B7 15                      LONG                   $15
  $E15A  B7 01                      LONG                   $01
  $E15C  B7 15                      LONG                   $15
  $E15E  B7 02                      LONG                   $02
  $E160  B7 27                      LONG                   $27
  $E162  CF                         RETURN

; ============================================================
; sub $E163   (frame_off=+0, body @ $E168)
; ============================================================
  $E168  3C                         PUSH_quick   ; inline operand = 12
  $E169  3E                         PUSH_quick   ; inline operand = 14
  $E16A  0C                         LOADL_quick   ; inline operand = 12
  $E16B  B0                         DEREF
  $E16C  1D                         LOADR_quick   ; inline operand = 13
  $E16D  BB                         ADD
  $E16E  B3                         PUSHL
  $E16F  E9 A5 F2 04                CALL_abs_imm1          $F2A5 (min16) {native}, $04
  $E173  B1                         POPSTORE
  $E174  CF                         RETURN

; ============================================================
; sub $E175   (frame_off=+0, body @ $E17A)
; ============================================================
  $E17A  3D                         PUSH_quick   ; inline operand = 13
  $E17B  0C                         LOADL_quick   ; inline operand = 12
  $E17C  B0                         DEREF
  $E17D  B3                         PUSHL
  $E17E  E9 A5 F2 04                CALL_abs_imm1          $F2A5 (min16) {native}, $04
  $E182  B3                         PUSHL
  $E183  0C                         LOADL_quick   ; inline operand = 12
  $E184  B4                         POPR
  $E185  B3                         PUSHL
  $E186  B0                         DEREF
  $E187  BC                         SUB
  $E188  B1                         POPSTORE
  $E189  CF                         RETURN

; ============================================================
; sub $E18A   (frame_off=-2, body @ $E18F)
; ============================================================
  $E18F  8D 64                      BYTE_PUSH_imm1         +100
  $E191  3D                         PUSH_quick   ; inline operand = 13
  $E192  0C                         LOADL_quick   ; inline operand = 12
  $E193  B0                         DEREF
  $E194  B3                         PUSHL
  $E195  E9 3F E1 06                CALL_abs_imm1          $E13F (muldiv) {bytecode}, $06
  $E199  2B                         STORE_quick   ; inline operand = 11
  $E19A  3B                         PUSH_quick   ; inline operand = 11
  $E19B  0C                         LOADL_quick   ; inline operand = 12
  $E19C  B4                         POPR
  $E19D  B3                         PUSHL
  $E19E  B0                         DEREF
  $E19F  BC                         SUB
  $E1A0  B1                         POPSTORE
  $E1A1  0B                         LOADL_quick   ; inline operand = 11
  $E1A2  CF                         RETURN

; ============================================================
; sub $E1A3   (frame_off=+0, body @ $E1A8)
; ============================================================
  $E1A8  0C                         LOADL_quick   ; inline operand = 12
  $E1A9  D7 B3 E1                   JUMPT_abs              $E1B3
  $E1AC  0D                         LOADL_quick   ; inline operand = 13
  $E1AD  D7 B3 E1                   JUMPT_abs              $E1B3
  $E1B0  89 32                      BYTE_LOADL_imm1        +50
  $E1B2  CF                         RETURN
 >$E1B3  8D 63                      BYTE_PUSH_imm1         +99
  $E1B5  61                         PUSH_qimm   ; inline operand = 1
  $E1B6  0C                         LOADL_quick   ; inline operand = 12
  $E1B7  1D                         LOADR_quick   ; inline operand = 13
  $E1B8  BB                         ADD
  $E1B9  B3                         PUSHL
  $E1BA  8D 64                      BYTE_PUSH_imm1         +100
  $E1BC  3C                         PUSH_quick   ; inline operand = 12
  $E1BD  E9 3F E1 06                CALL_abs_imm1          $E13F (muldiv) {bytecode}, $06
  $E1C1  B3                         PUSHL
  $E1C2  E9 A9 F2 04                CALL_abs_imm1          $F2A9 (max16) {native}, $04
  $E1C6  B3                         PUSHL
  $E1C7  E9 A5 F2 04                CALL_abs_imm1          $F2A5 (min16) {native}, $04
  $E1CB  CF                         RETURN

; ============================================================
; sub $E1CC   (frame_off=-2, body @ $E1D1)
; ============================================================
  $E1D1  0D                         LOADL_quick   ; inline operand = 13
  $E1D2  D7 DB E1                   JUMPT_abs              $E1DB
  $E1D5  0F                         LOADL_quick   ; inline operand = 15
  $E1D6  D7 DB E1                   JUMPT_abs              $E1DB
  $E1D9  40                         LOADL_qimm   ; inline operand = 0
  $E1DA  CF                         RETURN
 >$E1DB  0F                         LOADL_quick   ; inline operand = 15
  $E1DC  B7 26                      LONG                   $26
  $E1DE  B7 14                      LONG                   $14
  $E1E0  0D                         LOADL_quick   ; inline operand = 13
  $E1E1  B7 26                      LONG                   $26
  $E1E3  B7 15                      LONG                   $15
  $E1E5  B7 03                      LONG                   $03
  $E1E7  B7 14                      LONG                   $14
  $E1E9  0F                         LOADL_quick   ; inline operand = 15
  $E1EA  B7 26                      LONG                   $26
  $E1EC  B7 14                      LONG                   $14
  $E1EE  0E                         LOADL_quick   ; inline operand = 14
  $E1EF  B7 26                      LONG                   $26
  $E1F1  B7 15                      LONG                   $15
  $E1F3  B7 01                      LONG                   $01
  $E1F5  B7 14                      LONG                   $14
  $E1F7  0D                         LOADL_quick   ; inline operand = 13
  $E1F8  B7 26                      LONG                   $26
  $E1FA  B7 14                      LONG                   $14
  $E1FC  0C                         LOADL_quick   ; inline operand = 12
  $E1FD  B7 26                      LONG                   $26
  $E1FF  B7 15                      LONG                   $15
  $E201  B7 01                      LONG                   $01
  $E203  B7 15                      LONG                   $15
  $E205  B7 03                      LONG                   $03
  $E207  B7 15                      LONG                   $15
  $E209  B7 02                      LONG                   $02
  $E20B  B7 27                      LONG                   $27
  $E20D  2B                         STORE_quick   ; inline operand = 11
  $E20E  8D 64                      BYTE_PUSH_imm1         +100
  $E210  3B                         PUSH_quick   ; inline operand = 11
  $E211  E9 A5 F2 04                CALL_abs_imm1          $F2A5 (min16) {native}, $04
  $E215  CF                         RETURN

; ============================================================
; sub $E216   (frame_off=+0, body @ $E21B)
; ============================================================
  $E21B  0C                         LOADL_quick   ; inline operand = 12
  $E21C  D7 21 E2                   JUMPT_abs              $E221
  $E21F  40                         LOADL_qimm   ; inline operand = 0
  $E220  CF                         RETURN
 >$E221  6C                         PUSH_qimm   ; inline operand = 12
  $E222  E9 3F EE 02                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $02
  $E226  1C                         LOADR_quick   ; inline operand = 12
  $E227  BA                         UMOD
  $E228  CF                         RETURN

; ============================================================
; sub $E229   (frame_off=+0, body @ $E22E)
; ============================================================
  $E22E  3C                         PUSH_quick   ; inline operand = 12
  $E22F  A0 0F 00                   BYTE_LOADL_far         $000F
  $E232  B3                         PUSHL
  $E233  A0 0D 00                   BYTE_LOADL_far         $000D
  $E236  B3                         PUSHL
  $E237  0C                         LOADL_quick   ; inline operand = 12
  $E238  D3                         BYTE_DEREF
  $E239  B4                         POPR
  $E23A  BB                         ADD
  $E23B  B3                         PUSHL
  $E23C  E9 A5 F2 04                CALL_abs_imm1          $F2A5 (min16) {native}, $04
  $E240  D4                         BYTE_POPSTORE
  $E241  CF                         RETURN

; ============================================================
; sub $E242   (frame_off=+0, body @ $E247)
; ============================================================
  $E247  A0 0D 00                   BYTE_LOADL_far         $000D
  $E24A  B3                         PUSHL
  $E24B  0C                         LOADL_quick   ; inline operand = 12
  $E24C  D3                         BYTE_DEREF
  $E24D  B3                         PUSHL
  $E24E  E9 A5 F2 04                CALL_abs_imm1          $F2A5 (min16) {native}, $04
  $E252  B3                         PUSHL
  $E253  0C                         LOADL_quick   ; inline operand = 12
  $E254  B4                         POPR
  $E255  B3                         PUSHL
  $E256  D3                         BYTE_DEREF
  $E257  BC                         SUB
  $E258  D4                         BYTE_POPSTORE
  $E259  CF                         RETURN

; ============================================================
; sub $E25A   (frame_off=-1, body @ $E25F)
; ============================================================
  $E25F  8D 64                      BYTE_PUSH_imm1         +100
  $E261  3D                         PUSH_quick   ; inline operand = 13
  $E262  0C                         LOADL_quick   ; inline operand = 12
  $E263  D3                         BYTE_DEREF
  $E264  B3                         PUSHL
  $E265  E9 3F E1 06                CALL_abs_imm1          $E13F (muldiv) {bytecode}, $06
  $E269  A2 FF FF                   BYTE_STORE_far         $FFFF
  $E26C  A3 FF FF                   BYTE_PUSH_far          $FFFF
  $E26F  0C                         LOADL_quick   ; inline operand = 12
  $E270  B4                         POPR
  $E271  B3                         PUSHL
  $E272  D3                         BYTE_DEREF
  $E273  BC                         SUB
  $E274  D4                         BYTE_POPSTORE
  $E275  A0 FF FF                   BYTE_LOADL_far         $FFFF
  $E278  CF                         RETURN

; ============================================================
; sub $E279   (frame_off=+0, body @ $E27E)
; ============================================================
  $E27E  8E BD F4                   PUSH_imm2              $F4BD
  $E281  8E BD F4                   PUSH_imm2              $F4BD
  $E284  8E BA F4                   PUSH_imm2              $F4BA
  $E287  8D 1E                      BYTE_PUSH_imm1         +30
  $E289  E9 3F EE 08                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $08
  $E28D  CF                         RETURN

; ============================================================
; sub $E28E   (frame_off=+0, body @ $E293)
; ============================================================
  $E293  A5 FB 71                   BYTE_LOADL_abs         $71FB (sys_flags)
  $E296  54                         LOADR_qimm   ; inline operand = 4
  $E297  DA                         AND
  $E298  D8 A7 E2                   JUMPF_abs              $E2A7
  $E29B  60                         PUSH_qimm   ; inline operand = 0
  $E29C  E9 A8 E2 02                CALL_abs_imm1          $E2A8 (set_sound_param) {bytecode}, $02
  $E2A0  3C                         PUSH_quick   ; inline operand = 12
  $E2A1  8D 1A                      BYTE_PUSH_imm1         +26
  $E2A3  E9 3F EE 04                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $04
 >$E2A7  CF                         RETURN

; ============================================================
; sub $E2A8   (frame_off=+0, body @ $E2AD)
; ============================================================
  $E2AD  3C                         PUSH_quick   ; inline operand = 12
  $E2AE  8D 1B                      BYTE_PUSH_imm1         +27
  $E2B0  E9 3F EE 04                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $04
  $E2B4  CF                         RETURN

; ============================================================
; sub $E2B5   (frame_off=+0, body @ $E2BA)
; ============================================================
  $E2BA  8D 1C                      BYTE_PUSH_imm1         +28
  $E2BC  E9 3F EE 02                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $02
  $E2C0  CF                         RETURN

; ============================================================
; sub $E2C1   (frame_off=+0, body @ $E2C6)
; ============================================================
  $E2C6  8D 1D                      BYTE_PUSH_imm1         +29
  $E2C8  E9 3F EE 02                CALL_abs_imm1          $EE3F (syscall_invoke_struct) {native}, $02
  $E2CC  CF                         RETURN

; ============================================================
; sub $E2CD   (frame_off=+0, body @ $E2D2)
; ============================================================
  $E2D2  0C                         LOADL_quick   ; inline operand = 12
  $E2D3  1D                         LOADR_quick   ; inline operand = 13
  $E2D4  C8                         UCMPGT
  $E2D5  D8 F0 E2                   JUMPF_abs              $E2F0
  $E2D8  D6 E9 E2                   JUMP_abs               $E2E9
 >$E2DB  0D                         LOADL_quick   ; inline operand = 13
  $E2DC  D0                         INC
  $E2DD  2D                         STORE_quick   ; inline operand = 13
  $E2DE  D1                         DEC
  $E2DF  B3                         PUSHL
  $E2E0  0C                         LOADL_quick   ; inline operand = 12
  $E2E1  D0                         INC
  $E2E2  2C                         STORE_quick   ; inline operand = 12
  $E2E3  D1                         DEC
  $E2E4  D3                         BYTE_DEREF
  $E2E5  D4                         BYTE_POPSTORE
  $E2E6  0E                         LOADL_quick   ; inline operand = 14
  $E2E7  D1                         DEC
  $E2E8  2E                         STORE_quick   ; inline operand = 14
 >$E2E9  0E                         LOADL_quick   ; inline operand = 14
  $E2EA  D7 DB E2                   JUMPT_abs              $E2DB
  $E2ED  D6 0D E3                   JUMP_abs               $E30D
 >$E2F0  0E                         LOADL_quick   ; inline operand = 14
  $E2F1  CD                         SWAP
  $E2F2  0D                         LOADL_quick   ; inline operand = 13
  $E2F3  BB                         ADD
  $E2F4  2D                         STORE_quick   ; inline operand = 13
  $E2F5  0E                         LOADL_quick   ; inline operand = 14
  $E2F6  CD                         SWAP
  $E2F7  0C                         LOADL_quick   ; inline operand = 12
  $E2F8  BB                         ADD
  $E2F9  2C                         STORE_quick   ; inline operand = 12
  $E2FA  D6 09 E3                   JUMP_abs               $E309
 >$E2FD  0D                         LOADL_quick   ; inline operand = 13
  $E2FE  D1                         DEC
  $E2FF  2D                         STORE_quick   ; inline operand = 13
  $E300  B3                         PUSHL
  $E301  0C                         LOADL_quick   ; inline operand = 12
  $E302  D1                         DEC
  $E303  2C                         STORE_quick   ; inline operand = 12
  $E304  D3                         BYTE_DEREF
  $E305  D4                         BYTE_POPSTORE
  $E306  0E                         LOADL_quick   ; inline operand = 14
  $E307  D1                         DEC
  $E308  2E                         STORE_quick   ; inline operand = 14
 >$E309  0E                         LOADL_quick   ; inline operand = 14
  $E30A  D7 FD E2                   JUMPT_abs              $E2FD
 >$E30D  CF                         RETURN

; ============================================================
; sub $E30E   (frame_off=+0, body @ $E313)
; ============================================================
  $E313  D6 2B E3                   JUMP_abs               $E32B
 >$E316  0D                         LOADL_quick   ; inline operand = 13
  $E317  D0                         INC
  $E318  2D                         STORE_quick   ; inline operand = 13
  $E319  D1                         DEC
  $E31A  D3                         BYTE_DEREF
  $E31B  B3                         PUSHL
  $E31C  0C                         LOADL_quick   ; inline operand = 12
  $E31D  D0                         INC
  $E31E  2C                         STORE_quick   ; inline operand = 12
  $E31F  D1                         DEC
  $E320  D3                         BYTE_DEREF
  $E321  B4                         POPR
  $E322  C1                         CMPNE
  $E323  D8 28 E3                   JUMPF_abs              $E328
  $E326  40                         LOADL_qimm   ; inline operand = 0
  $E327  CF                         RETURN
 >$E328  0E                         LOADL_quick   ; inline operand = 14
  $E329  D1                         DEC
  $E32A  2E                         STORE_quick   ; inline operand = 14
 >$E32B  0E                         LOADL_quick   ; inline operand = 14
  $E32C  D7 16 E3                   JUMPT_abs              $E316
  $E32F  41                         LOADL_qimm   ; inline operand = 1
  $E330  CF                         RETURN

; ============================================================
; sub $E331   (frame_off=-4, body @ $E336)
; ============================================================
  $E336  40                         LOADL_qimm   ; inline operand = 0
  $E337  2B                         STORE_quick   ; inline operand = 11
  $E338  41                         LOADL_qimm   ; inline operand = 1
  $E339  2A                         STORE_quick   ; inline operand = 10
  $E33A  D6 40 E3                   JUMP_abs               $E340
 >$E33D  0C                         LOADL_quick   ; inline operand = 12
  $E33E  D0                         INC
  $E33F  2C                         STORE_quick   ; inline operand = 12
 >$E340  0C                         LOADL_quick   ; inline operand = 12
  $E341  D3                         BYTE_DEREF
  $E342  8B 20                      BYTE_LOADR_imm1        +32
  $E344  C0                         CMPEQ
  $E345  D7 3D E3                   JUMPT_abs              $E33D
  $E348  0C                         LOADL_quick   ; inline operand = 12
  $E349  D3                         BYTE_DEREF
  $E34A  59                         LOADR_qimm   ; inline operand = 9
  $E34B  C0                         CMPEQ
  $E34C  D7 3D E3                   JUMPT_abs              $E33D
  $E34F  0C                         LOADL_quick   ; inline operand = 12
  $E350  D3                         BYTE_DEREF
  $E351  D9 02 00 2D 00 5E E3 2B 00 61 E3 64 ... SWITCH_noncontig       count=2   ; .table 2 (key,target) + default (noncontiguous); SWITCH 45=>$E35E 43=>$E361 default=>$E364
 >$E35E  89 FF                      BYTE_LOADL_imm1        -1
  $E360  2A                         STORE_quick   ; inline operand = 10
 >$E361  0C                         LOADL_quick   ; inline operand = 12
  $E362  D0                         INC
  $E363  2C                         STORE_quick   ; inline operand = 12
 >$E364  0C                         LOADL_quick   ; inline operand = 12
  $E365  D3                         BYTE_DEREF
  $E366  B3                         PUSHL
  $E367  89 30                      BYTE_LOADL_imm1        +48
  $E369  B4                         POPR
  $E36A  C3                         SCMPLE
  $E36B  D8 82 E3                   JUMPF_abs              $E382
  $E36E  0C                         LOADL_quick   ; inline operand = 12
  $E36F  D3                         BYTE_DEREF
  $E370  8B 39                      BYTE_LOADR_imm1        +57
  $E372  C3                         SCMPLE
  $E373  D8 82 E3                   JUMPF_abs              $E382
  $E376  0B                         LOADL_quick   ; inline operand = 11
  $E377  8C CC 0C                   LOADR_imm2             $0CCC
  $E37A  C5                         SCMPGE
  $E37B  D8 86 E3                   JUMPF_abs              $E386
  $E37E  8A F8 7F                   LOADL_imm2             $7FF8
  $E381  2B                         STORE_quick   ; inline operand = 11
 >$E382  0B                         LOADL_quick   ; inline operand = 11
  $E383  1A                         LOADR_quick   ; inline operand = 10
  $E384  B5                         MULT
  $E385  CF                         RETURN
 >$E386  0B                         LOADL_quick   ; inline operand = 11
  $E387  5A                         LOADR_qimm   ; inline operand = 10
  $E388  B5                         MULT
  $E389  B3                         PUSHL
  $E38A  0C                         LOADL_quick   ; inline operand = 12
  $E38B  D0                         INC
  $E38C  2C                         STORE_quick   ; inline operand = 12
  $E38D  D1                         DEC
  $E38E  D3                         BYTE_DEREF
  $E38F  B4                         POPR
  $E390  BB                         ADD
  $E391  8F D0                      BYTE_ADD_imm1          -48
  $E393  2B                         STORE_quick   ; inline operand = 11
  $E394  D6 64 E3                   JUMP_abs               $E364

; ============================================================
; sub $E397   (frame_off=+0, body @ $E39C)
; ============================================================
  $E39C  0C                         LOADL_quick   ; inline operand = 12
  $E39D  1D                         LOADR_quick   ; inline operand = 13
  $E39E  C0                         CMPEQ
  $E39F  D8 A3 E3                   JUMPF_abs              $E3A3
  $E3A2  CF                         RETURN
 >$E3A3  0D                         LOADL_quick   ; inline operand = 13
  $E3A4  D3                         BYTE_DEREF
  $E3A5  B3                         PUSHL
  $E3A6  0C                         LOADL_quick   ; inline operand = 12
  $E3A7  B4                         POPR
  $E3A8  B3                         PUSHL
  $E3A9  D3                         BYTE_DEREF
  $E3AA  DC                         XOR
  $E3AB  D4                         BYTE_POPSTORE
  $E3AC  0C                         LOADL_quick   ; inline operand = 12
  $E3AD  D3                         BYTE_DEREF
  $E3AE  B3                         PUSHL
  $E3AF  0D                         LOADL_quick   ; inline operand = 13
  $E3B0  B4                         POPR
  $E3B1  B3                         PUSHL
  $E3B2  D3                         BYTE_DEREF
  $E3B3  DC                         XOR
  $E3B4  D4                         BYTE_POPSTORE
  $E3B5  0D                         LOADL_quick   ; inline operand = 13
  $E3B6  D3                         BYTE_DEREF
  $E3B7  B3                         PUSHL
  $E3B8  0C                         LOADL_quick   ; inline operand = 12
  $E3B9  B4                         POPR
  $E3BA  B3                         PUSHL
  $E3BB  D3                         BYTE_DEREF
  $E3BC  DC                         XOR
  $E3BD  D4                         BYTE_POPSTORE
  $E3BE  CF                         RETURN

