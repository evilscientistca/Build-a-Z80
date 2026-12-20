        .org    $0000

stack:  .equ    $fff0
ramstart: .equ  $8000

        ld  sp,stack    ;set up stack pointer

        ld  b,$0a       ;load b with 10
loop1:
        ld a,$55        ;load a with 01010101 binary
        ld c,$ff        ;load a port into c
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

        ld      b,$ff           ;load our loop counter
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