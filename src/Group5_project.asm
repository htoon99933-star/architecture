# CNE 401 - Computer Architecture & Organization
# Project - Group #5
#
# Reads three integers x, y, z, then prints:
#   f = (z^2 - x^2) / (16y^2 + 9)      (integer division)
#   W = (x | z) ^ (y & 15)
#
# Registers: $s0 = x, $s1 = y, $s2 = z, $s3 = f, $s4 = W
# Valid input range (no overflow): x, z in [-46340, 46340]
#                                  y    in [-11585, 11585]

.data
promptX: .asciiz "Enter x: "
promptY: .asciiz "Enter y: "
promptZ: .asciiz "Enter z: "
msgF:    .asciiz "f = "
msgW:    .asciiz "\nW = "

.text
.globl main

main:
    # ---------- Read x ----------
    li   $v0, 4              # print string
    la   $a0, promptX
    syscall
    li   $v0, 5              # read integer
    syscall
    move $s0, $v0            # $s0 = x

    # ---------- Read y ----------
    li   $v0, 4
    la   $a0, promptY
    syscall
    li   $v0, 5
    syscall
    move $s1, $v0            # $s1 = y

    # ---------- Read z ----------
    li   $v0, 4
    la   $a0, promptZ
    syscall
    li   $v0, 5
    syscall
    move $s2, $v0            # $s2 = z

    # ---------- Calculate f ----------
    mulu $t0, $s2, $s2       # $t0 = z^2
    mulu $t1, $s0, $s0       # $t1 = x^2
    sub  $t0, $t0, $t1       # $t0 = numerator = z^2 - x^2

    mulu $t2, $s1, $s1       # $t2 = y^2
    sll  $t2, $t2, 4         # $t2 = 16 * y^2
    addi $t2, $t2, 9         # $t2 = denominator (always >= 9, never zero)

    # divu is unsigned, so a negative numerator needs special handling
    slt  $t3, $t0, $zero     # $t3 = 1 if numerator < 0
    beq  $t3, $zero, positive
    sub  $t0, $zero, $t0     # numerator = |numerator|
    divu $s3, $t0, $t2
    sub  $s3, $zero, $s3     # put the negative sign back
    j    print_f

positive:
    divu $s3, $t0, $t2

    # ---------- Print f ----------
print_f:
    li   $v0, 4
    la   $a0, msgF
    syscall
    li   $v0, 1              # print integer
    move $a0, $s3
    syscall

    # ---------- Calculate W ----------
    or   $t4, $s0, $s2       # $t4 = x | z
    andi $t5, $s1, 15        # $t5 = y & 15
    xor  $s4, $t4, $t5       # W = $t4 ^ $t5

    # ---------- Print W ----------
    li   $v0, 4
    la   $a0, msgW
    syscall
    li   $v0, 1
    move $a0, $s4
    syscall

    # ---------- Exit ----------
    li   $v0, 10
    syscall
