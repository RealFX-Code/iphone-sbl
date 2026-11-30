# iphone-sbl

- [iphone-sbl](#iphone-sbl)
  - [Building](#building)
  - [Booting](#booting)
    - [Option 1: Pwned DFU with Alloc8](#option-1-pwned-dfu-with-alloc8)
    - [Option 2: Pwned DFU with PrimePWN](#option-2-pwned-dfu-with-primepwn)
  - [Booting: Continued!](#booting-continued)
  - [Current status](#current-status)

A small, wip secondary bootloader for older iphones.

My only device that I can test / develop for is the iPhone 3GS

## Building

First you need an ARM toolchain, Archlinux's `arm-none-eabi-gcc` is what I use.
Make sure to also have `arm-none-eabi-newlib`! Gentoo's crossdev should install it automatically.

Then select your platform. E.G. `3gs`.

Make it:

```
$ make CROSS_COMPILE=arm-none-eabi- PLAT=3gs FONT=8x8 all
```

NOTE: You can technically omit `FONT=8x8`, or replace it with either `calstone` or `comicfans`.

That will make you `iphone-sbl.elf`, `iphone-sbl.bin`, and `iphone-sbl.img3` . The img3 is the one you want to send to the device.

## Booting

A lot of the programs used in these sections such as irecovery, iboot32patcher, xpwntool, primepwn, etc. can be found in [Legacy-iOS-Kit](https://github.com/LukeZGD/Legacy-iOS-Kit)

### Option 1: Pwned DFU with Alloc8

Prerequisites:
 - Alloc8 installed
   - This can be done by installing iOS 4.3.5 through Legacy-iOS-Kit

First, enter recovery mode:

```

$ idevice_id
xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx (USB)

$ ideviceenterrecovery xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx

# The device now boots into recovery mode

```

Now we enter the Alloc8 patched DFU mode:

```

$ irecovery -c "reboot"
# Now we start holding the DFU mode combo.
# Hold POWER and HOME until you see the phone enumerate in DFU mode.

```

### Option 2: Pwned DFU with PrimePWN

First, enter recovery mode:

```

$ idevice_id
xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx (USB)

$ ideviceenterrecovery xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx

# The device now boots into recovery mode

```

Now enter DFU mode:
 1. Hold POWER and HOME
 2. When the screen goes off, wait 3 seconds
 3. When the display has been off for 3 seconds, release POWER but keep holding HOME until the DFU mode device appears

```
$ primepwn
*** primepwn by LukeZGD ***
Acquiring device handle.
*** based on limera1n exploit (heap overflow) by geohot ***
Sending 0x570 bytes of data to device.
Sending fake data.
Executing exploit.
Performing USB port reset.
Releasing device handle.
Acquiring device handle.
Requesting image validation.
Performing USB port reset.
Releasing device handle.
Acquiring device handle.
Releasing device handle.
Device is now in pwned DFU mode.
```

## Booting: Continued!

Now we can boot a patched recovery mode to boot our custom binaries.

You can use any version of these you want, it doesn't matter what iOS version is installed on the device. I use the latest 6.1.6 for my testing, so those *will* work.

Download the full IPSW for your device and unzip it. You want to use the iBSS and iBEC files. They won't be in the root of your zip.

To patch them, use these decryption keys from TheAppleWiki to decrypt the firmware to get the raw iBSS and iBEC files: https://theapplewiki.com/wiki/Keys:BrightonMaps_10B500_(iPhone2,1)

You can then use iboot32patcher to patch them, and then use xpwntool to repackage them as img3 images, which is what i'm sending to the device.

```

$ irecovery -f iBSS.n88ap.pwned.dfu
[==================================================] 100.0%

$ irecovery -f iBEC.n88ap.pwned.dfu
[==================================================] 100.0%

```

You should now see a powered LCD, but black.
You're now ready to load the iphone-sbl binary.

```
$ irecovery -f iphone-sbl.img3
[==================================================] 100.0%

$ irecovery -c "go"

# You should now see the device disconnect from USB and show the i-sbl splash.

```

## Current status

- [x] Booting on device
- [x] Drawing to framebuffer
- [x] A text console on the framebuffer
- [ ] Hand off execution to Linux


```
SPDX-License-Identifier: GPL-3.0-or-later
Copyright (C) 2026 Leah
```
