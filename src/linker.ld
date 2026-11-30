/*
 *  SPDX-License-Identifier: GPL-3.0-or-later
 *  SPDX-FileCopyrightText: 2026 Leah <leah@realfx.rocks>
 */

/* linker.ld */
ENTRY(_start)

SECTIONS
{
    /* +20 to compensate for the img3 header */
    . = 0x40000020;

    .text : {
        *(.text.boot)
        *(.text*)
    }

    .rodata : ALIGN(4) {
        *(.rodata*)
    }

    .data : ALIGN(4) {
        *(.data*)
    }

    .bss : ALIGN(4) {
        _bss_start = .;
        *(.bss*)
        *(COMMON)
        . = ALIGN(4);
        _bss_end = .;
    }

    . = ALIGN(16);
    __stack_start = .;
    .stack (NOLOAD) : ALIGN(8) {
        . = . + 0x10000;  /* 64KB */
    }
    __stack_end = .;

}
