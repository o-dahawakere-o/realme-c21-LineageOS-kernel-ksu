ifeq ($(CONFIG_OPPO_ARCH_FILE),y)
ifeq ($(CONFIG_MTK_PLATFORM),"mt6761")
MTK_PLATFORM := mt6765
else
MTK_PLATFORM := $(subst ",,$(CONFIG_MTK_PLATFORM))
endif

obj-y += oplus_display_private_api.o
obj-y += oplus_display_onscreenfingerprint.o
obj-y += oplus_display_alwaysondisplay.o
obj-y += oplus_display_common.o
obj-y += oplus_display_dc.o
obj-y += display_panel/

subdir-ccflags-y += -I$(srctree)/include/linux/
subdir-ccflags-y += -I$(srctree)/include/uapi/
subdir-ccflags-y += -I$(srctree)/drivers/misc/mediatek/video/include/
subdir-ccflags-y += -I$(srctree)/drivers/misc/mediatek/video/mt6779/videox/
subdir-ccflags-y += -I$(srctree)/drivers/misc/mediatek/video/mt6779/dispsys/
subdir-ccflags-y += -I$(srctree)/drivers/misc/oplus/
subdir-ccflags-y += -I$(srctree)/drivers/misc/mediatek/mmp/
subdir-ccflags-y += -I$(srctree)/drivers/misc/mediatek/lcm/inc/
subdir-ccflags-y += -I$(srctree)/drivers/misc/mediatek/ext_disp \
	     -I$(srctree)/drivers/misc/mediatek/ext_disp/v2 \
	     -I$(srctree)/drivers/misc/mediatek/ext_disp/$(MTK_PLATFORM)
subdir-ccflags-y += -I$(srctree)/drivers/misc/mediatek/video/include/		\
             -I$(srctree)/drivers/misc/mediatek/video/common/		\
             -I$(srctree)/drivers/misc/mediatek/video/common/rdma20/	\
             -I$(srctree)/drivers/misc/mediatek/video/common/wdma20/	\
             -I$(srctree)/drivers/misc/mediatek/video/common/layering_rule_base/v1.2/ \
             -I$(srctree)/drivers/misc/mediatek/video/$(MTK_PLATFORM)/dispsys/	\
             -I$(srctree)/drivers/misc/mediatek/video/$(MTK_PLATFORM)/videox/	\
             -I$(srctree)/drivers/misc/mediatek/sync/			\
             -I$(srctree)/drivers/misc/mediatek/mach/$(MTK_PLATFORM)/include/mach/ \
             -I$(srctree)/drivers/misc/mediatek/base/power/$(MTK_PLATFORM) \
             -I$(srctree)/drivers/misc/mediatek/base/power/include	\
             -I$(srctree)/drivers/misc/mediatek/base/power/include/spm_v2 \
             -I$(srctree)/drivers/misc/mediatek/smi/			\
             -I$(srctree)/drivers/misc/mediatek/dramc/$(MTK_PLATFORM)	\
             -I$(srctree)/drivers/misc/mediatek/gpu/ged/include/	\
             -I$(srctree)/drivers/devfreq/
subdir-ccflags-y += -I$(srctree)/drivers/misc/mediatek/cmdq/v3/ \
             -I$(srctree)/drivers/misc/mediatek/cmdq/v3/$(MTK_PLATFORM)/
subdir-ccflags-y += -I$(srctree)/drivers/iommu/ \
             -I$(srctree)/drivers/misc/mediatek/smi/variant/ \
             -I$(srctree)/drivers/misc/mediatek/include/
subdir-ccflags-y += -I$(srctree)/drivers/misc/mediatek/include/mt-plat \
             -I$(srctree)/drivers/misc/mediatek/include/mt-plat/$(MTK_PLATFORM)/include \
             -I$(srctree)/drivers/misc/mediatek/m4u/$(MTK_PLATFORM) \
             -I$(srctree)/drivers/misc/mediatek/m4u/2.0 \
             -I$(srctree)/drivers/misc/mediatek/leds/ \
             -I$(srctree)/drivers/misc/mediatek/leds/$(MTK_PLATFORM) \
             -I$(srctree)/include/linux/soc/mediatek
ifeq ($(CONFIG_MTK_ION),y)
subdir-ccflags-y += -I$(srctree)/drivers/staging/android/mtk_ion \
             -I$(srctree)/drivers/staging/android/mtk_ion/mtk
subdir-ccflags-y += -I$(srctree)/drivers/staging/android/aosp_ion \
             -I$(srctree)/drivers/staging/android/aosp_ion/mtk
endif
endif
