.set noat
.set noreorder

glabel test
    lui $a0, 0x9200
    dsll $a0, $a0, 16
    ori $a0, $a0, 0x160
    dsll $a0, $a0, 16
    ld $v0, 0($a0)
    lui $a1, 0x9000
    dsll32 $a1, $a1, 0
    ori $a1, $a1, 0x90
    sd $v0, 0($a1)
    dsrl32 $v0, $v0, 8
    jr $ra
     andi $v0, $v0, 0xff
endlabel test
