.set noat
.set noreorder

glabel test
    sll $a0, $a0, 0
    sll $a1, $a1, 4
    daddu $v0, $a0, $a1
    jr $ra
     sll $v0, $v0, 0
endlabel test
