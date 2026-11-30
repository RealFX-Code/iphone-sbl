/*
 *  SPDX-License-Identifier: GPL-3.0-or-later
 *  SPDX-FileCopyrightText: 2026 Leah <leah@realfx.rocks>
 *
 *  Entirely written by a clanker!
 */

.syntax unified
.arm
.global jump_to_linux
.type jump_to_linux, %function

jump_to_linux:
    cpsid   if

    /* Step A: Disable MMU (bit 0) and D-Cache (bit 2) FIRST after cleaning D-Cache */
    /* Clean & invalidate D-Cache by set/way */
    push    {r0-r11}
    mrc     p15, 1, r0, c0, c0, 1
    ands    r3, r0, #0x7000000
    mov     r3, r3, lsr #23
    beq     finished_cache
    mov     r10, #0
loop_level:
    add     r2, r10, r10, lsr #1
    mov     r1, r0, lsr r2
    and     r1, r1, #7
    cmp     r1, #2
    blt     skip_level
    mcr     p15, 2, r10, c0, c0, 0
    isb
    mrc     p15, 1, r1, c0, c0, 0
    and     r2, r1, #7
    add     r2, r2, #4
    ldr     r4, =0x3FF
    ands    r4, r4, r1, lsr #3
    clz     r5, r4
    ldr     r7, =0x7FFF
    ands    r7, r7, r1, lsr #13
loop_way:
    mov     r9, r4
loop_set:
    orr     r11, r10, r9, lsl r5
    orr     r11, r11, r7, lsl r2
    mcr     p15, 0, r11, c7, c14, 2
    subs    r9, r9, #1
    bge     loop_set
    subs    r7, r7, #1
    bge     loop_way
skip_level:
    add     r10, r10, #2
    cmp     r3, r10
    bgt     loop_level
finished_cache:
    mov     r10, #0
    mcr     p15, 2, r10, c0, c0, 0
    dsb
    isb
    pop     {r0-r11}

    /* Disable MMU + D-Cache */
    mrc     p15, 0, r4, c1, c0, 0
    bic     r4, r4, #(1 << 0)       /* M = 0 */
    bic     r4, r4, #(1 << 2)       /* C = 0 */
    mcr     p15, 0, r4, c1, c0, 0
    mov     r4, #0
    mcr     p15, 0, r4, c7, c5, 0   /* ICIALLU */
    mcr     p15, 0, r4, c7, c5, 6   /* BPIALL */
    dsb
    isb

    /* 3. Cleanly reset SCTLR flags left by iBoot (M, A, C, I, V, TRE, AFE) */
    mrc     p15, 0, r4, c1, c0, 0
    bic     r4, r4, #(1 << 0)       /* M = 0 (MMU off) */
    bic     r4, r4, #(1 << 1)       /* A = 0 (Strict alignment off) */
    bic     r4, r4, #(1 << 2)       /* C = 0 (D-Cache off) */
    bic     r4, r4, #(1 << 12)      /* I = 0 (I-Cache off) */
    bic     r4, r4, #(1 << 13)      /* V = 0 (Low vectors 0x00000000) */
    bic     r4, r4, #(1 << 28)      /* TRE = 0 (Disable TEX remap!) */
    bic     r4, r4, #(1 << 29)      /* AFE = 0 (Disable Access Flag!) */
    mcr     p15, 0, r4, c1, c0, 0

    mov     r0, #0
    ldr     r1, =0xFFFFFFFF
    bic     r3, r3, #1
    bx      r3
