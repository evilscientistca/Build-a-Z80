 PIOAD:     .equ    %00000000
 PIOAC:     .equ    %00000001
 PIOBD:     .equ    %00000010
 PIOBC:     .equ    %00000011

 PIOMODE0:  .equ    %00001111 ;output only
 PIOMODE1:  .equ    %01001111 ;input only
 PIOMODE2:  .equ    %10001111 ; bidirectional (port a only)
 PIOMODE3:  .equ    %11001111 ; "control" bit direction programmable
 
 PIODINT:   .equ    %00000011   ;disables PIO interrupts


stack:  .equ    $fff0
ramstart: .equ  $8000

        .org    $0000

        di              ;disable interrupts
        ld  sp,stack    ;set up stack pointer
        ;set up PIO
        ld  c,PIOAC     ;port a control channel
        ld  a,PIOMODE0  ;mode 0
        out (c),a       ;send it
        ld  a,PIODINT   ;disable interrupts
        out (c),a



        ld  b,$0a       ;load b with 10
loop1:
        ld a,$55        ;load a with 01010101 binary
        ld c,PIOAD        ;load a port into c
        out (c),a        
        call    delay   ;go to delay
        ld  a,$aa       ;load a with 10101010 binary
        out (c),a
        call    delay
        djnz    loop1

        ld    hl, ramstart    ; load memory location
        xor     a               ;clear a register
memloop1:
        ld      (hl),a          ;store a in memory
        inc     hl              ;next memory location
        inc     a               ;increment a
        jr      nz,memloop1     ;go again if not zero

        ld      b,$00           ;load our loop counter
        ld      hl,ramstart     ;get memory location
memloop2:
        ld      a,(hl)          ;get data from memory
        out     (c),a           ;send to port
        inc     hl              ;next memory location
        call    delay           ;wait a bit
        djnz    memloop2        ;go again if not done

        halt                    ;halt cpu


delay:
        push    af          ;save registers
        push    de
        ld      de,$4000    ;load delay
delay_loop:
        dec     de          ;decrement delay counter
        ld      a,d         ;check if zero
        or      a,e
        jr      nz, delay_loop

        pop     de          ;restore registers
        pop     af
        ret                 ;return from subroutine