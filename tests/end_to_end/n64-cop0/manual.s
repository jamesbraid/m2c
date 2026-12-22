.set noat
.set noreorder

glabel test
    mfc0 $v0, Config
    dmfc0 $v1, EPC
    ori $v0, $v0, 7
    mtc0 $v0, Config
    dmtc0 $v1, EPC
    jr $ra
     nop
endlabel test

glabel test2
    mtc0 $zero, TagLo
    cache 0x14, 0($a0)
    cache 0x1c, 0x20($a0)
    tlbwi
    jr $ra
     nop
endlabel test2

glabel test3
    mfc0 $k0, EPC
    sd $k0, 0($a0)
    eret
endlabel test3
