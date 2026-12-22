.set noat
.set noreorder

glabel test
    daddiu $sp, $sp, -0x10
    sd $ra, 8($sp)
    jalr $a0
     addiu $a0, $zero, 8
    ld $ra, 8($sp)
    jr $ra
     daddiu $sp, $sp, 0x10
endlabel test
