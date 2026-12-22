.set noat
.set noreorder

glabel test
    move $s0, $ra
    jal bar
     nop
    beqz $v0, .L20
     nop
    jal bar
     nop
.L20:
    jr $s0
     nop
endlabel test
