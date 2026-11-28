# Bundle Houdini as ARM on x86 native bridge
WITH_NATIVE_BRIDGE := true

PRODUCT_PROPERTY_OVERRIDES += \
    ro.dalvik.vm.isa.arm64=x86_64 \
    ro.enable.native.bridge.exec64=1 \
    ro.dalvik.vm.native.bridge=libhoudini.so

PRODUCT_PACKAGES += \
            libhoudini \
            libtcb \
            houdini64 \
            houdini_guest_libc

include vendor/intel/proprietary/houdini/guest-libs.mk

PRODUCT_COPY_FILES += \
    vendor/intel/proprietary/houdini/etc/init/init.houdini.rc:system/etc/init/init.houdini.rc \
    vendor/intel/proprietary/houdini/etc/houdini/binfmt_misc/arm64_exe:system/etc/houdini/binfmt_misc/arm64_exe \
    vendor/intel/proprietary/houdini/etc/houdini/binfmt_misc/arm64_dyn:system/etc/houdini/binfmt_misc/arm64_dyn \
    vendor/intel/proprietary/houdini/etc/houdini/cpuinfo.arm64.txt:system/etc/houdini/cpuinfo.arm64.txt

