/*
 *  SPDX-License-Identifier: GPL-3.0-or-later
 *  SPDX-FileCopyrightText: 2026 Leah <leah@realfx.rocks>
 */

.section .rodata
.align 4

.global zimage_start
.global zimage_end
zimage_start:
    .incbin "zImage"
zimage_end:

.align 4
.global dtb_start
.global dtb_end
dtb_start:
    .incbin "s5l8920-n88ap.dtb"
dtb_end:

.align 4
.global rd_start
.global rd_end
rd_start:
    .incbin "initramfs.bin"
rd_end:
