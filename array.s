@ THIS CODE WAS MY OWN WORK, IT WAS WRITTEN WITHOUT CONSULTING ANY SOURCES OUTSIDE OF THOSE APPROVED BY THE INSTRUCTOR. Lola_Feurer    

    .global main

main:
    movw r0, #:lower16:i
    movt r0, #:upper16:i

    movw r1, #:lower16:len
    movt r1, #:upper16:len

    movw r2, #:lower16:sum
    movt r2, #:upper16:sum

    ldr r3, [r0]    @ load value of i into r3
    ldr r4, [r1]    @ load value of len into r4
    ldr r5, [r2]    @ load value of sum into r5

    movw r7, #:lower16:arr
    movt r7, #:upper16:arr

loop:
    cmp r3, r4
    bge End

    mov r6, #4
    mul r6, r3, r6 @ i * 4 to find location in memory

    ldr r6, [r7, r6]
    add r5, r5, r6
    str r5, [r2]    @ store sum in its address

    add r3, #1
    str r3, [r0]    @ i++

    b loop



End:
    nop
    nop


    .data
arr:
    .word 1,2,3,4,5
len:
    .word 5
i: 
    .word 0
sum:
    .word 0
