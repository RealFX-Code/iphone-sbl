/*
 *  SPDX-License-Identifier: GPL-3.0-or-later
 *  SPDX-FileCopyrightText: 2026 Leah <leah@realfx.rocks>
 */

#ifndef __IPHONE_SBL_H
#define __IPHONE_SBL_H

#include <stdarg.h>

void hang(void);
void panic(const char *msg);

#endif /* __IPHONE_SBL_H */
