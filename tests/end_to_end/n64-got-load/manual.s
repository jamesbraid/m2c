.set noat
.set noreorder

.section .rodata
dlabel D_greeting
.asciz "hello"

.text
glabel test
    daddiu $sp, $sp, -0x10
    sd $ra, 8($sp)
    ld $a0, %got(D_greeting)($gp)
    jal puts
     nop
    ld $ra, 8($sp)
    jr $ra
     daddiu $sp, $sp, 0x10
endlabel test
