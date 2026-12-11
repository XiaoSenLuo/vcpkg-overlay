/*
 * Minimal GIC device header used ONLY to build irq_ctrl_gic.c inside this
 * port (CMSIS needs a CMSIS_device_header to compile the source at all).
 * Consumers do NOT see this file: a real project provides its own device
 * header — defining __FPU_PRESENT, __DSP_PRESENT, __GIC_PRESENT, IRQn_Type,
 * __NVIC_PRIO_BITS and the GIC register bases — and points CMSIS_device_header
 * at it instead.
 */

#pragma once

#include <stdint.h>

/* gcc's armv7-a baseline claims DSP capability (__ARM_FEATURE_DSP);
 * declare the DSP extension present so the armv7a.h validation passes (the
 * library contains no actual DSP instructions). */
#define __DSP_PRESENT    1
/* __GIC_PRESENT comes from the build command line (1 for A/R-profile cores,
 * 0 for M-profile where irq_ctrl_gic.c compiles to an empty object); the
 * #ifndef only covers builds that bypass that define. */
#ifndef __GIC_PRESENT
#define __GIC_PRESENT    1
#endif

/* irq_ctrl_gic.c treats interrupt numbers as plain line numbers */
typedef int32_t IRQn_Type;

/* M-profile: core_cmXX.h errors out when the compiler emits FPU instructions
 * (hard/softfp float ABI defines __ARM_FP) while the device header claims no
 * FPU. This wrapper is not a real device header; mirror the toolchain's
 * capability so the validation passes. */
#ifndef __FPU_PRESENT
#if defined(__ARM_FP) && (__ARM_FP != 0)
#define __FPU_PRESENT    1
#else
#define __FPU_PRESENT    0
#endif
#endif

/* compile-time fallback so the core_cmXX.h headers parse without a real
 * device header; the chip's true value belongs in the device header */
#ifndef __NVIC_PRIO_BITS
#define __NVIC_PRIO_BITS    3
#endif

/* GIC-400 register base addresses; only needed by code that actually
 * accesses the controller. */
#ifndef GIC_DISTRIBUTOR_BASE
#define GIC_DISTRIBUTOR_BASE   0x08000000UL
#endif
#ifndef GIC_INTERFACE_BASE
#define GIC_INTERFACE_BASE     0x08010000UL
#endif

/* armv7a.h (A-profile) / armv7r.h (R-profile) provide the register access
 * macros and pull in gicv2.h themselves; core_cmXX.h (M-profile) leaves
 * __GIC_PRESENT at 0 above, so irq_ctrl_gic.c compiles to an empty object */
#include CMSIS_ARCH_HEADER
