.set noat
.set noreorder

.section .rodata
dlabel jtbl_test
.dword .L_case0
.dword .L_case1
.dword .L_case2

.text
glabel test
    sltiu $t0, $a0, 3
    beqz $t0, .L_default
     dsll $a1, $a0, 3
    ld $a2, %got(jtbl_test)($gp)
    daddu $a2, $a2, $a1
    ld $t0, 0($a2)
    jr $t0
     nop
.L_case0:
    jr $ra
     li $v0, 10
.L_case1:
    jr $ra
     li $v0, 20
.L_case2:
    jr $ra
     li $v0, 30
.L_default:
    jr $ra
     move $v0, $zero
endlabel test
