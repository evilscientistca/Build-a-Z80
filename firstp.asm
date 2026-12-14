        .org    $0000

start:
        ld  a,$55   ;01010101 in binary
        ld  c,$ff   ;outport
        out (c),a   ;send number to port

        ld  de,$4000    ;delay loop length
delay1:
        dec de          ;decrement delay loop
        ld  a,d         ;check if zero
        or  e
        jr  nz,delay1   ;not zero, go again

        ld  a,$aa   ;10101010 in binary
        out (c),a   ;send to port

        ld  de,$4000    ;delay loop length
delay2:
        dec de          ;decrement delay loop
        ld  a,d         ;check if zero
        or  e            
        jr  nz,delay2   ;not zero go again

        jr  start       ;loop to start for next round
        

        