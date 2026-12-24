.text
.p2align 2

#ifdef __APPLE__
.global _main
_main:
#else
.global main
main:
#endif
    mov w0, #0
    ret