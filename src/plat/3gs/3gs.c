/*
 *  SPDX-License-Identifier: GPL-3.0-or-later
 *  SPDX-FileCopyrightText: 2026 Leah <leah@realfx.rocks>
 */

/*
 *	Platform specific code for iPhone 3GS
 */

#include <plat/3gs/3gs.h>
#include <plat/3gs/3gs_applelogo.h>
#include <lib/framebuffer.h>

void plat_init(void) {

    fb_init(
        (uint32_t *)FRAMEBUFFER_ADDRESS,
        FRAMEBUFFER_X,
        FRAMEBUFFER_Y,
        4, 32
    );

    fb_clear(FB_BLACK);

    fb_draw_bootsplash_apple(applelogo_w, applelogo_h, applelogo);

    fb_printf("Framebuffer initialized.\n");

	return;
}

void plat_exit(void) {
	return;
}

