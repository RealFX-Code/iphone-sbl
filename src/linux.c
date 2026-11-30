/*
 *  SPDX-License-Identifier: GPL-3.0-or-later
 *  SPDX-FileCopyrightText: 2026 Leah <leah@realfx.rocks>
 */

#include <lib/framebuffer.h>
#include <lib/mem.h>
#include <stdint.h>

extern const uint8_t zimage_start[], zimage_end[];
extern const uint8_t dtb_start[], dtb_end[];
extern const uint8_t rd_start[], rd_end[];

extern void jump_to_linux(unsigned int r0, unsigned int r1,
                                 void* dt, void* zimage);

void boot_linux(void) {
    size_t zimage_size = (size_t)(zimage_end - zimage_start);
    size_t dtb_size    = (size_t)(dtb_end - dtb_start);
    size_t rd_size    = (size_t)(rd_end - rd_start);

    fb_printf("zimage_size: 0x%x\n", zimage_size);
    fb_printf("dtb_size   : 0x%x\n", dtb_size);
    fb_printf("rd_size    : 0x%x\n", rd_size);

    fb_printf("Copying zimage...");
    memcpy((void *)0x40800000, zimage_start, zimage_size);
    fb_printf("Done!\n");

    fb_printf("Copying dtb...");
    memcpy((void *)0x41800000, dtb_start, dtb_size);
    fb_printf("Done!\n");

    fb_printf("Copying ramdisk...");
    memcpy((void *)0x42000000, rd_start, rd_size);
    fb_printf("Done!\n");

    fb_printf("Entering jump_to_linux...\n");
    jump_to_linux(0, 0, (void *)0x41800000, (void *)0x40800000);

}
