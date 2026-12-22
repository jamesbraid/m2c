.set noat
.set noreorder

glabel test
    daddiu $sp, $sp, -0x20
    sd $ra, 0x18($sp)
    sd $a1, 0($sp)
    jal bar
     move $a1, $zero
    ld $a0, 0($sp)
    jal bar
     move $a1, $a0
    ld $ra, 0x18($sp)
    jr $ra
     daddiu $sp, $sp, 0x20
endlabel test
