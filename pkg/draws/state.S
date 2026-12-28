/* State every thread shares, and the atomic steps on it that Blood has no operation for. */
    .bss
    .balign 64
    .globl draws_state
    .hidden draws_state
draws_state:
    .zero 4096
    .globl draws_heads
    .hidden draws_heads
draws_heads:
    .zero 524288

    .text
    .globl draws_publish, draws_add, draws_find
    .hidden draws_publish, draws_add, draws_find
    .type draws_publish, %function
    .type draws_add, %function
    .type draws_find, %function
/* draws_find(handle, tag, the bits of the tag that count): walks the chain that `bucket` in store.blood picks.
   A record has its handle at 8, its tag at 16 and the next record at 24. */
#if defined(__x86_64__)
draws_publish:
    movq %rsi, (%rdi)
    ret
draws_add:
    movq %rsi, %rax
    lock xaddq %rax, (%rdi)
    ret
draws_find:
    movabsq $0xD6E8FEB86659FD93, %rax
    movzbl %sil, %ecx
    imulq %rcx, %rax
    xorq %rdi, %rax
    movabsq $0x9E3779B97F4A7C15, %rcx
    imulq %rcx, %rax
    shrq $48, %rax
    leaq 1(%rax,%rax), %r8
    leaq draws_heads(%rip), %rcx
    leaq (%rcx,%rax,8), %r9
1:  movq (%r9), %rax
2:  testq %rax, %rax
    je 4f
    testb $1, %al
    jne 3f
    cmpq %rdi, 8(%rax)
    jne 5f
    movq 16(%rax), %rcx
    andq %rdx, %rcx
    cmpq %rsi, %rcx
    je 4f
5:  movq 24(%rax), %rax
    jmp 2b
3:  cmpq %r8, %rax
    jne 1b
    xorl %eax, %eax
4:  ret
#elif defined(__aarch64__)
draws_publish:
    stlr x1, [x0]
    ret
draws_add:
    ldaxr x2, [x0]
    add x3, x2, x1
    stlxr w4, x3, [x0]
    cbnz w4, draws_add
    mov x0, x2
    ret
draws_find:
    ldr x8, =0xD6E8FEB86659FD93
    and x9, x1, #0xff
    mul x8, x8, x9
    eor x8, x8, x0
    ldr x9, =0x9E3779B97F4A7C15
    mul x8, x8, x9
    lsr x8, x8, #48
    lsl x10, x8, #1
    add x10, x10, #1
    adrp x9, draws_heads
    add x9, x9, :lo12:draws_heads
    add x9, x9, x8, lsl #3
1:  ldar x3, [x9]
2:  cbz x3, 4f
    tbnz x3, #0, 3f
    add x4, x3, #8
    ldar x5, [x4]
    ldr x6, [x3, #16]
    add x4, x3, #24
    ldar x7, [x4]
    and x6, x6, x2
    cmp x5, x0
    ccmp x6, x1, #0, eq
    beq 4f
    mov x3, x7
    b 2b
3:  cmp x3, x10
    bne 1b
    mov x3, #0
4:  mov x0, x3
    ret
    .ltorg
#endif
    .section .note.GNU-stack, "", %progbits
