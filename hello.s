.text
.global _main
.p2align 2

_main:
    // 保存帧指针和返回地址，保持栈按 16 字节对齐。
    stp x29, x30, [sp, #-16]!
    mov x29, sp

    // 将字符串地址放入第一个参数寄存器 x0。
    adrp x0, Lhello@PAGE
    add x0, x0, Lhello@PAGEOFF
    bl _puts

    // main 返回 0，表示程序正常结束。
    mov w0, #0
    ldp x29, x30, [sp], #16
    ret

.section __TEXT,__cstring
Lhello:
    .asciz "Hello, world!"
