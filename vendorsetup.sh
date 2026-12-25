# Assemble MiuiCamera.apk from its split parts if missing or empty
MIUI_CAM_DIR="vendor/xiaomi/camera/proprietary/system/priv-app/MiuiCamera"
if [ -d "${MIUI_CAM_DIR}" ] && [ ! -s "${MIUI_CAM_DIR}/MiuiCamera.apk" ]; then
    cat "${MIUI_CAM_DIR}"/MiuiCamera.apk.part* > "${MIUI_CAM_DIR}/MiuiCamera.apk"
fi
