/*
 *  SPDX-License-Identifier: GPL-3.0-or-later
 *  SPDX-FileCopyrightText: 2026 Leah <leah@realfx.rocks>
 */

/*
 *	Platform specific code for iPhone 3GS
 */

#include <plat/3gs/3gs.h>
#include <lib/framebuffer.h>
#include <lib.h>
#include <stdint.h>

void plat_init(void) {

    fb_init(
        (uint32_t *)FRAMEBUFFER_ADDRESS,
        FRAMEBUFFER_X,
        FRAMEBUFFER_Y,
        4, 32
    );

    fb_clear(0x00000000);
    fb_printf("Framebuffer initialized.\n");

	return;
}

void plat_exit(void) {
	return;
}

