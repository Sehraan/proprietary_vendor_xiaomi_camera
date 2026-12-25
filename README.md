# proprietary_vendor_xiaomi_camera (spes / Android 17 adapted)

Prebuilt MIUI Camera (Leica mod) to include in custom ROM builds.

### Supported devices
* SM6115/SM6225 (bengal/khaje) devices — adapted for `spes`/`spesn` (`vendor/xiaomi/spes` Lineage 24.0 / Android 17)

### Changes made for Android 17 / `spes`
* Removed 12 duplicate `vendor/etc/camera/102_*.png`–`113_*.png` filter files (already provided by `vendor/xiaomi/spes`)
* Removed duplicate `android.hidl.memory.block@1.0.vendor` (already in `device/xiaomi/spes/device.mk`)
* Removed duplicate `vendor.camera.aux.packagelist` (kept in `device/xiaomi/spes/properties/system.prop`; kept `persist.vendor.camera.privapp.list` here so 0.6x ultrawide works)
* Switched `ro.miui.build.region` to `global` to match `spes_global` (change to `in` for India variant)
* Removed self-referencing `soong_namespace` import and unused `shared_libs` on `libcamera_mianode_jni.xiaomi`
* Replaced legacy `Android.mk` symlinks with Soong `install_symlink` modules (`libcamera_algoup_jni.xiaomi_symlink`, `libcamera_mianode_jni.xiaomi_symlink`)
* Removed missing `libmisys_jni.xiaomi.so` from `configs/public.libraries-xiaomi.txt`
* Made `vendorsetup.sh` idempotent (only concatenates `MiuiCamera.apk.part*` if `MiuiCamera.apk` is missing or empty)

### How to use?

1. Extract/place this repo at `vendor/xiaomi/camera`

2. Inherit it from `device.mk` in device tree (already done in the companion adapted device tree):

```makefile
# Camera
$(call inherit-product-if-exists, vendor/xiaomi/camera/miuicamera.mk)
```

3. Run `source build/envsetup.sh` (or assemble `MiuiCamera.apk` manually if your build system skips `vendorsetup.sh`):

```bash
cat vendor/xiaomi/camera/proprietary/system/priv-app/MiuiCamera/MiuiCamera.apk.part* > vendor/xiaomi/camera/proprietary/system/priv-app/MiuiCamera/MiuiCamera.apk
```
