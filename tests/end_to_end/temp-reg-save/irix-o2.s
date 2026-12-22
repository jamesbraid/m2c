.set noat
.set noreorder

glabel test
addiu $sp, $sp, -32
sw    $t0, 16($sp)
sw    $at, 20($sp)
lui   $t0, 0xbf31
lw    $at, 0($t0)
andi  $at, $at, 0xf0
sw    $at, 0($a0)
lw    $at, 20($sp)
lw    $t0, 16($sp)
jr    $ra
 addiu $sp, $sp, 32
