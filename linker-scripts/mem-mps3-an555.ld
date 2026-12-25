/*
 * This file is part of the µOS++ project (https://micro-os-plus.github.io/).
 * Copyright (c) 2026 Liviu Ionescu. All rights reserved.
 *
 * Permission to use, copy, modify, and/or distribute this software for any
 * purpose is hereby granted, under the terms of the MIT license.
 *
 * If a copy of the license was not distributed with this file, it can be
 * obtained from https://opensource.org/licenses/mit.
 */

/*
 * Memory Spaces Definitions for the QEMU generic boards.
 *
 *   VECTORS.ORIGIN: starting address of the vector table
 *   VECTORS.LENGTH: length of the memory of the vector table
 *   FLASH.ORIGIN: starting address of flash
 *   FLASH.LENGTH: length of flash
 *   RAM.ORIGIN: starting address of RAM bank 0
 *   RAM.LENGTH: length of RAM bank 0
 *
 * The values below can be addressed in further linker scripts
 * using functions like 'ORIGIN(RAM)' or 'LENGTH(RAM)'.
 *
 * Also see the Arm application note AN555, for the MPS3 board.
 *
 * QEMU 11.2 and later model the mps3-an555 board (hw/arm/mps2-tz.c) with
 * the Cortex-M85 CPU booting in the Secure state, with the Secure
 * vector table offset register (VTOR) set to 0x00000000 at reset,
 * the address of the instruction tightly coupled memory (ITCM, 512 KB).
 * The vectors and the startup code are linked at its Secure alias,
 * 0x10000000; the same memory is visible at both addresses, so the reset
 * finds the vector table, and the reset handler then sets VTOR to the
 * Secure alias.
 *
 * The ITCM is too small for the debug builds of the large programs, so
 * the rest of the code, the constants, and the initial values of the
 * data are in the 2 MB SRAM, at its Secure alias, 0x11000000.
 *
 * The RAM is the 4 MB SRAM, at its Secure alias, 0x31000000 (the
 * Non-secure one is at 0x21000000). The data tightly coupled memory
 * (DTCM, 512 KB, at 0x30000000) is not used.
 *
 * The memories are the same as those of the mps3-an547 board.
 */

MEMORY
{
  VECTORS (rx) : ORIGIN = 0x10000000, LENGTH = 512K
  FLASH (rx) : ORIGIN = 0x11000000, LENGTH = 2M
  RAM (xrw) : ORIGIN = 0x31000000, LENGTH = 4M
}
