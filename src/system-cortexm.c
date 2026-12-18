/*
 * This file is part of the µOS++ distribution.
 *   (https://github.com/micro-os-plus/)
 * Copyright (c) 2022-2026 Liviu Ionescu. All rights reserved.
 *
 * Permission to use, copy, modify, and/or distribute this software for any
 * purpose is hereby granted, under the terms of the MIT license.
 *
 * If a copy of the license was not distributed with this file, it can be
 * obtained from https://opensource.org/licenses/mit.
 */

// ----------------------------------------------------------------------------

#if defined(OS_USE_OS_APP_CONFIG_H)
#include <cmsis-plus/os-app-config.h>
#endif

#include "cmsis_device.h"

// ----------------------------------------------------------------------------

#define SYSTEM_CLOCK (16000000UL)
uint32_t SystemCoreClock = SYSTEM_CLOCK;

// ----------------------------------------------------------------------------

void
SystemInit (void)
{
  // FPU settings
  // - __FPU_PRESENT comes from the CMSIS configuration (cmsis_device.h), and
  //   tells that the device has an FPU;
  // - __ARM_FP and __ARM_FEATURE_MVE are predefined by the compiler, according
  //   to -mcpu, -mfpu, and -mfloat-abi, and tell that the generated code may
  //   use the FPU, or the vector extension (MVE), which uses the FPU registers,
  //   even without an FPU.
#if (__FPU_PRESENT == 1) && (defined(__ARM_FP) || defined(__ARM_FEATURE_MVE))
  // set CP10 and CP11 Full Access
  SCB->CPACR |= ((3UL << 10 * 2) | (3UL << 11 * 2));
#endif
}

void
SystemCoreClockUpdate (void)
{
  SystemCoreClock = SYSTEM_CLOCK;
}

// ----------------------------------------------------------------------------
