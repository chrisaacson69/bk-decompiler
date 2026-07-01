; Bandit Kings of Ancient China -- bank 28 NATIVE 6502 (music sequencer)
; NOT bytecode. Driver code $8000-$8360 is byte-identical to the NA2 twin (shared engine);
; song/instrument DATA $8360-$9FFF is BK-specific (not disassembled). See docs/08-sound.md.
; Enumerated by reachability from $8000/$8450 (native_floor discipline).


sound_engine_tick:   ; per-frame music update: process 4 channels (2 passes $8074/$8141) + song-start check
  $8000: A2 0C    ldx $0C
  $8002: 20 74 80 jsr sound_read_note
  $8005: CA       dex
  $8006: CA       dex
  $8007: CA       dex
  $8008: CA       dex
  $8009: 10 F7    bpl $F7
  $800B: A2 0C    ldx $0C
  $800D: 20 41 81 jsr sound_tick_duration
  $8010: CA       dex
  $8011: CA       dex
  $8012: CA       dex
  $8013: CA       dex
  $8014: 10 F7    bpl $F7
  $8016: AD 30 07 lda $0730
  $8019: F0 08    beq $08
  $801B: 20 24 80 jsr sound_start_song
  $801E: A9 00    lda $00
  $8020: 8D 30 07 sta $0730
  $8023: 60       rts

sound_start_song:   ; init all 4 channels state from the song pointer ($0781/$0782) when idle
  $8024: AD 63 07 lda $0763
  $8027: 0D 67 07 ora $0767
  $802A: 0D 6B 07 ora $076B
  $802D: 0D 6F 07 ora $076F
  $8030: D0 41    bne $41
  $8032: A2 0C    ldx $0C
  $8034: BD 81 07 lda $0781
  $8037: 9D 61 07 sta $0761
  $803A: 9D 91 07 sta $0791
  $803D: 9D A1 07 sta $07A1
  $8040: BD 82 07 lda $0782
  $8043: 9D 62 07 sta $0762
  $8046: 9D 92 07 sta $0792
  $8049: 9D A2 07 sta $07A2
  $804C: A9 1E    lda $1E
  $804E: 8D 2F 07 sta $072F
  $8051: A9 01    lda $01
  $8053: 9D 63 07 sta $0763
  $8056: A9 00    lda $00
  $8058: 9D 94 07 sta $0794
  $805B: 9D 84 07 sta $0784
  $805E: 9D 44 07 sta $0744
  $8061: 9D 72 07 sta $0772
  $8064: 9D A3 07 sta $07A3
  $8067: 9D 71 07 sta $0771
  $806A: 20 39 83 jsr sound_set_frequency
  $806D: CA       dex
  $806E: CA       dex
  $806F: CA       dex
  $8070: CA       dex
  $8071: 10 C1    bpl $C1
  $8073: 60       rts

sound_read_note:   ; fetch next note/event for a channel from its song-data ptr ($0751/$0752 -> $92/$93)
  $8074: BD 51 07 lda $0751
  $8077: 85 92    sta $92
  $8079: BD 52 07 lda $0752
  $807C: 85 93    sta $93
  $807E: BD 31 07 lda $0731
  $8081: F0 14    beq $14
  $8083: BC 32 07 ldy $0732
  $8086: B1 92    lda $92
  $8088: 29 0F    and $0F
  $808A: 18       clc
  $808B: 7D 44 07 adc $0744
  $808E: 10 02    bpl $02
  $8090: A9 00    lda $00
  $8092: 9D 43 07 sta $0743
  $8095: 10 38    bpl $38
  $8097: BD 43 07 lda $0743
  $809A: F0 67    beq $67
  $809C: BC 34 07 ldy $0734
  $809F: D0 24    bne $24
  $80A1: DE 33 07 dec $0733
  $80A4: D0 5D    bne $5D
  $80A6: E0 08    cpx $08
  $80A8: F0 20    beq $20
  $80AA: BD 54 07 lda $0754
  $80AD: 9D 33 07 sta $0733
  $80B0: BD 43 07 lda $0743
  $80B3: 38       sec
  $80B4: FD 53 07 sbc $0753
  $80B7: 30 02    bmi $02
  $80B9: D0 11    bne $11
  $80BB: AD 2F 07 lda $072F
  $80BE: 9D 34 07 sta $0734
  $80C1: A9 01    lda $01
  $80C3: D0 07    bne $07
  $80C5: DE 34 07 dec $0734
  $80C8: D0 05    bne $05
  $80CA: A9 00    lda $00
  $80CC: 9D 43 07 sta $0743
  $80CF: 20 04 81 jsr sound_decode_event
  $80D2: C8       iny
  $80D3: 98       tya
  $80D4: A0 03    ldy $03
  $80D6: D1 92    cmp $92
  $80D8: 90 04    bcc $04
  $80DA: A0 02    ldy $02
  $80DC: B1 92    lda $92
  $80DE: 9D 32 07 sta $0732
  $80E1: BD 43 07 lda $0743
  $80E4: E0 08    cpx $08
  $80E6: D0 07    bne $07
  $80E8: A8       tay
  $80E9: F0 08    beq $08
  $80EB: A9 FF    lda $FF
  $80ED: D0 04    bne $04
  $80EF: A0 00    ldy $00
  $80F1: 11 92    ora $92
  $80F3: 9D 00 40 sta $4000
  $80F6: BD 41 07 lda $0741
  $80F9: 30 08    bmi $08
  $80FB: 9D 03 40 sta $4003
  $80FE: A9 FF    lda $FF
  $8100: 9D 41 07 sta $0741
  $8103: 60       rts

sound_decode_event:   ; decode a channel note/command byte (nibble dispatch)
  $8104: BC 32 07 ldy $0732
  $8107: B1 92    lda $92
  $8109: E0 0C    cpx $0C
  $810B: F0 29    beq $29
  $810D: 29 F0    and $F0
  $810F: F0 1E    beq $1E
  $8111: 30 0D    bmi $0D
  $8113: 4A       lsr
  $8114: 4A       lsr
  $8115: 4A       lsr
  $8116: 4A       lsr
  $8117: 7D 42 07 adc $0742
  $811A: 90 16    bcc $16
  $811C: A9 FF    lda $FF
  $811E: D0 12    bne $12
  $8120: 4A       lsr
  $8121: 4A       lsr
  $8122: 4A       lsr
  $8123: 4A       lsr
  $8124: 09 F8    ora $F8
  $8126: 7D 42 07 adc $0742
  $8129: B0 07    bcs $07
  $812B: A9 00    lda $00
  $812D: F0 03    beq $03
  $812F: BD 42 07 lda $0742
  $8132: 9D 02 40 sta $4002
  $8135: 60       rts
  $8136: 4A       lsr
  $8137: 4A       lsr
  $8138: 4A       lsr
  $8139: 4A       lsr
  $813A: 18       clc
  $813B: 69 07    adc $07
  $813D: 9D 02 40 sta $4002
  $8140: 60       rts

sound_tick_duration:   ; decrement a channel note-duration counters ($0763/$0764); note-off at 0
  $8141: BD 63 07 lda $0763
  $8144: F0 17    beq $17
  $8146: DE 63 07 dec $0763
  $8149: F0 13    beq $13
  $814B: DE 64 07 dec $0764
  $814E: D0 0D    bne $0D

sound_note_off:   ; silence a channel: clear $0731/$0734, set rest flag $0733
  $8150: A9 00    lda $00
  $8152: 9D 31 07 sta $0731
  $8155: 9D 34 07 sta $0734
  $8158: A9 01    lda $01
  $815A: 9D 33 07 sta $0733
  $815D: 60       rts
  $815E: BC 61 07 ldy $0761
  $8161: A9 00    lda $00
  $8163: 85 94    sta $94
  $8165: BD 62 07 lda $0762
  $8168: 85 95    sta $95
  $816A: B1 94    lda $94
  $816C: C9 D5    cmp $D5
  $816E: B0 0B    bcs $0B
  $8170: E0 0C    cpx $0C
  $8172: D0 04    bne $04
  $8174: C9 40    cmp $40
  $8176: 90 25    bcc $25
  $8178: 4C 5D 82 jmp $825D
  $817B: C8       iny
  $817C: D0 02    bne $02
  $817E: E6 95    inc $95
  $8180: C9 FE    cmp $FE
  $8182: 90 09    bcc $09
  $8184: D0 CA    bne $CA
  $8186: BD 94 07 lda $0794
  $8189: F0 DF    beq $DF
  $818B: D0 C3    bne $C3
  $818D: C9 E5    cmp $E5
  $818F: B0 08    bcs $08
  $8191: E9 E3    sbc $E3
  $8193: 9D 44 07 sta $0744
  $8196: 4C 6A 81 jmp $816A
  $8199: D0 10    bne $10
  $819B: B1 94    lda $94
  $819D: 84 96    sty $96
  $819F: 20 39 83 jsr sound_set_frequency
  $81A2: A4 96    ldy $96
  $81A4: C8       iny
  $81A5: D0 C3    bne $C3
  $81A7: E6 95    inc $95
  $81A9: D0 BF    bne $BF
  $81AB: C9 E7    cmp $E7
  $81AD: B0 09    bcs $09
  $81AF: B1 94    lda $94
  $81B1: F0 F1    beq $F1
  $81B3: 8D 2F 07 sta $072F
  $81B6: D0 EC    bne $EC
  $81B8: D0 0B    bne $0B
  $81BA: 98       tya
  $81BB: 9D A1 07 sta $07A1
  $81BE: A5 95    lda $95
  $81C0: 9D A2 07 sta $07A2
  $81C3: B0 A5    bcs $A5
  $81C5: C9 E9    cmp $E9
  $81C7: B0 0D    bcs $0D
  $81C9: 20 F6 82 jsr sound_store_pitch2
  $81CC: BC A1 07 ldy $07A1
  $81CF: BD A2 07 lda $07A2
  $81D2: 85 95    sta $95
  $81D4: 90 2F    bcc $2F
  $81D6: D0 0D    bne $0D
  $81D8: 20 F6 82 jsr sound_store_pitch2
  $81DB: BC 81 07 ldy $0781
  $81DE: BD 82 07 lda $0782
  $81E1: 85 95    sta $95
  $81E3: B0 20    bcs $20
  $81E5: C9 EB    cmp $EB
  $81E7: F0 81    beq $81
  $81E9: B0 0D    bcs $0D
  $81EB: BD 94 07 lda $0794
  $81EE: F0 6A    beq $6A
  $81F0: 85 95    sta $95
  $81F2: BC 93 07 ldy $0793
  $81F5: 4C 6A 81 jmp $816A
  $81F8: C9 ED    cmp $ED
  $81FA: B0 14    bcs $14
  $81FC: 98       tya
  $81FD: 9D 91 07 sta $0791
  $8200: A5 95    lda $95
  $8202: 9D 92 07 sta $0792
  $8205: A9 00    lda $00
  $8207: 9D 72 07 sta $0772
  $820A: 9D A3 07 sta $07A3
  $820D: 4C 6A 81 jmp $816A
  $8210: F0 0E    beq $0E
  $8212: C9 F5    cmp $F5
  $8214: B0 20    bcs $20
  $8216: E9 ED    sbc $ED
  $8218: DD 72 07 cmp $0772
  $821B: 90 3D    bcc $3D
  $821D: FE 72 07 inc $0772
  $8220: FE A3 07 inc $07A3
  $8223: BD 84 07 lda $0784
  $8226: D0 03    bne $03
  $8228: 20 00 83 jsr sound_store_pitch
  $822B: BC 91 07 ldy $0791
  $822E: BD 92 07 lda $0792
  $8231: 85 95    sta $95
  $8233: 4C 6A 81 jmp $816A
  $8236: C9 F9    cmp $F9
  $8238: B0 20    bcs $20
  $823A: E9 F4    sbc $F4
  $823C: FD A3 07 sbc $07A3
  $823F: 90 09    bcc $09
  $8241: C9 01    cmp $01
  $8243: D0 15    bne $15
  $8245: 20 00 83 jsr sound_store_pitch
  $8248: D0 10    bne $10
  $824A: BC 83 07 ldy $0783
  $824D: BD 84 07 lda $0784
  $8250: 85 95    sta $95
  $8252: A9 00    lda $00
  $8254: 9D 72 07 sta $0772
  $8257: 9D 84 07 sta $0784
  $825A: 4C 6A 81 jmp $816A
  $825D: 84 94    sty $94
  $825F: C9 60    cmp $60
  $8261: 90 0B    bcc $0B
  $8263: A8       tay
  $8264: 30 08    bmi $08
  $8266: 20 0A 83 jsr sound_apply_volume
  $8269: 20 50 81 jsr sound_note_off
  $826C: D0 79    bne $79
  $826E: E0 0C    cpx $0C
  $8270: D0 10    bne $10
  $8272: 20 0A 83 jsr sound_apply_volume
  $8275: A9 04    lda $04
  $8277: 9D 41 07 sta $0741
  $827A: 9D 31 07 sta $0731
  $827D: 9D 32 07 sta $0732
  $8280: D0 65    bne $65
  $8282: 48       pha
  $8283: BC 71 07 ldy $0771
  $8286: F0 07    beq $07
  $8288: A9 00    lda $00
  $828A: 9D 71 07 sta $0771
  $828D: F0 03    beq $03
  $828F: 20 56 83 jsr sound_load_track
  $8292: 68       pla
  $8293: 30 10    bmi $10
  $8295: BD 73 07 lda $0773
  $8298: 9D 63 07 sta $0763
  $829B: BD 74 07 lda $0774
  $829E: 9D 64 07 sta $0764
  $82A1: A0 00    ldy $00
  $82A3: F0 42    beq $42
  $82A5: E6 94    inc $94
  $82A7: D0 02    bne $02
  $82A9: E6 95    inc $95
  $82AB: A0 00    ldy $00
  $82AD: B1 94    lda $94
  $82AF: 48       pha
  $82B0: 20 0A 83 jsr sound_apply_volume
  $82B3: 68       pla
  $82B4: 4A       lsr
  $82B5: 4A       lsr
  $82B6: 4A       lsr
  $82B7: 4A       lsr
  $82B8: 4A       lsr
  $82B9: C9 06    cmp $06
  $82BB: F0 07    beq $07
  $82BD: 90 11    bcc $11
  $82BF: 9D 71 07 sta $0771
  $82C2: D0 23    bne $23
  $82C4: BD 63 07 lda $0763
  $82C7: 9D 73 07 sta $0773
  $82CA: 69 02    adc $02
  $82CC: 6A       ror
  $82CD: 4A       lsr
  $82CE: D0 11    bne $11
  $82D0: 85 96    sta $96
  $82D2: BD 63 07 lda $0763
  $82D5: 9D 73 07 sta $0773
  $82D8: E5 96    sbc $96
  $82DA: B0 03    bcs $03
  $82DC: A9 00    lda $00
  $82DE: 38       sec
  $82DF: 69 00    adc $00
  $82E1: 9D 64 07 sta $0764
  $82E4: 9D 74 07 sta $0774
  $82E7: 98       tya
  $82E8: 38       sec
  $82E9: 65 94    adc $94
  $82EB: 9D 61 07 sta $0761
  $82EE: A5 95    lda $95
  $82F0: 69 00    adc $00
  $82F2: 9D 62 07 sta $0762
  $82F5: 60       rts

sound_store_pitch2:   ; store computed pitch into channel-group-2 state ($0793/$0794)
  $82F6: 98       tya
  $82F7: 9D 93 07 sta $0793
  $82FA: A5 95    lda $95
  $82FC: 9D 94 07 sta $0794
  $82FF: 60       rts

sound_store_pitch:   ; store computed pitch into channel state ($0783/$0784)
  $8300: 98       tya
  $8301: 9D 83 07 sta $0783
  $8304: A5 95    lda $95
  $8306: 9D 84 07 sta $0784
  $8309: 60       rts

sound_apply_volume:   ; apply volume/envelope via table tbl_volume_env ($83A2)
  $830A: 29 1F    and $1F
  $830C: F0 08    beq $08
  $830E: A8       tay
  $830F: B9 A2 83 lda tbl_volume_env
  $8312: A0 00    ldy $00
  $8314: F0 04    beq $04
  $8316: A0 01    ldy $01
  $8318: B1 94    lda $94
  $831A: 9D 63 07 sta $0763
  $831D: 9D 64 07 sta $0764
  $8320: 60       rts

sound_pitch_divide:   ; shift/rotate divide: pitch value -> APU timer
  $8321: 85 93    sta $93
  $8323: A9 00    lda $00
  $8325: 46 93    lsr $93
  $8327: 6A       ror
  $8328: 46 93    lsr $93
  $832A: 6A       ror
  $832B: 46 93    lsr $93
  $832D: 6A       ror
  $832E: 69 00    adc $00
  $8330: 85 92    sta $92
  $8332: A5 93    lda $93
  $8334: 69 A7    adc $A7
  $8336: 85 93    sta $93
  $8338: 60       rts

sound_set_frequency:   ; compute+store a channel frequency/timer ($0751-$0753) via tbl_note_freq ($8392)
  $8339: 20 21 83 jsr sound_pitch_divide
  $833C: 9D 52 07 sta $0752
  $833F: A5 92    lda $92
  $8341: 9D 51 07 sta $0751
  $8344: A0 01    ldy $01
  $8346: B1 92    lda $92
  $8348: A8       tay
  $8349: B9 92 83 lda tbl_note_freq
  $834C: 9D 53 07 sta $0753
  $834F: B9 9A 83 lda $839A
  $8352: 9D 54 07 sta $0754
  $8355: 60       rts

sound_load_track:   ; load a channel track pointer from tbl_track_ptr ($83B0) into $0741/$0742; $0731=$FF
  $8356: 0A       asl
  $8357: A8       tay
  $8358: B9 B1 83 lda $83B1
  $835B: 9D 41 07 sta $0741
  $835E: B9 B0 83 lda tbl_track_ptr

; --- $8360-$9FFF: song/instrument data (see tbl_note_freq/volume_env/track_ptr) ---
