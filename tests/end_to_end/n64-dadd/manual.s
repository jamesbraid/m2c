.set noat
.set noreorder

glabel test
    dadd $v0, $a0, $a1
    dsub $v1, $v0, $a2
    dsll $v1, $v1, 2
    jr $ra
     dadd $v0, $v0, $v1
endlabel test
