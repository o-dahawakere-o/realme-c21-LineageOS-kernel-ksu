ifeq ($(CONFIG_OPPO_ARCH_FILE),y)
obj-y += $(subst ",,$(CONFIG_MTK_PLATFORM))/
else
ifneq (,$(findstring 3gear,$(PROJECT_DTB_NAMES)))
obj-y += mt6893/
else
ifeq ($(CONFIG_MACH_MT6893),y)
obj-y += mt6893/
else
obj-y += $(subst ",,$(CONFIG_MTK_PLATFORM))/
endif
endif
endif
