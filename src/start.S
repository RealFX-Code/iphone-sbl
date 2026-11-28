/*
 *  SPDX-License-Identifier: GPL-3.0-or-later
 *  SPDX-FileCopyrightText: 2026 Leah <leah@realfx.rocks>
 */

.arm
.global _start
.section .text.boot
_start:
    ldr     r0, =__stack_end
    mov     sp, r0

    // This disables all interrups, except for aborts. We want those.
    // Also sets the CPU into Supervisor mode.
    cpsid   if, #0b10011

    // Zero BSS
    ldr     r0, =_bss_start
    ldr     r1, =_bss_end
    sub     r2, r1, r0
    mov     r1, #0
    bl     memset

    // Jump 2 main
    bl      main

    // Should never reach here.
    adr     r0, panic_str
    bl      panic
    
_hang: wfi
    b       _hang

panic_str:
    .asciz "main() returned."
    .align 2
