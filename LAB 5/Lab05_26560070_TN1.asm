# Name: Phung Gia Vinh
# Student ID: 26560070
# Purpose: Add a 5-point bonus to element 0 of classA, store it back, and check pass/fail.

        .data
classA: .word 72, 55, 90, 48, 63, 85, 39, 77, 60, 94
mFail:  .asciiz "failed\n"
mPass:  .asciiz "passed\n"

        .text
        .globl main
main:
    la   $s0, classA        # $s0 = address of class A
    addi $s1, $zero, 5      # $s1 = bonus
    addi $s2, $zero, 55     # $s2 = pass mark (M = 55)
    lw   $t1, 0($s0)        # old score (offset K = 0)
    add  $t2, $t1, $s1      # new score = old score + bonus
    sw   $t2, 0($s0)        # store it back (offset K = 0)
    slt  $t3, $t2, $s2      # $t3 = 1 if new score < M
    beq  $t3, $zero, passed
    la   $a0, mFail
    j    print
passed:
    la   $a0, mPass
print:
    li   $v0, 4
    syscall
    li   $v0, 10
    syscall
