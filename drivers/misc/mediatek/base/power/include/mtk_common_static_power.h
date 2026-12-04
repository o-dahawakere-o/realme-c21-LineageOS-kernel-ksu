#ifdef CONFIG_OPPO_ARCH_FILE
/* SPDX-License-Identifier: GPL-2.0 */
/*
 * Copyright (c) 2017 MediaTek Inc.
 */

#ifndef _COMMON_MTK_STATIC_POWER_H
#define _COMMON_MTK_STATIC_POWER_H

#if defined(CONFIG_MTK_STATIC_POWER)
#include "leakage_table_v2/mtk_static_power.h"
#endif

#endif /* _COMMON_MTK_STATIC_POWER_H */
#else /* CONFIG_OPPO_ARCH_FILE */
/* SPDX-License-Identifier: GPL-2.0 */
/*
 * Copyright (c) 2017 MediaTek Inc.
 */

#ifndef _COMMON_MTK_STATIC_POWER_H
#define _COMMON_MTK_STATIC_POWER_H

#if defined(CONFIG_MTK_STATIC_POWER) || defined(CONFIG_MACH_MT6833) \
	|| defined(CONFIG_MACH_MT6853) || defined(CONFIG_MACH_MT6893) \
	|| defined(CONFIG_MACH_MT6785) || defined(CONFIG_MACH_MT6885)
#include "leakage_table_v2/mtk_static_power.h"
#endif

#endif /* _COMMON_MTK_STATIC_POWER_H */
#endif /* CONFIG_OPPO_ARCH_FILE */
