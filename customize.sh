#!/system/bin/sh

SKIPUNZIP=1
MIN_MAGISK=26400

if [ -z "$MAGISK_VER_CODE" ] || [ "$MAGISK_VER_CODE" -lt "$MIN_MAGISK" ]; then
  abort "! Requires Magisk 26.4+ (current: ${MAGISK_VER:-unknown})"
fi

DEVICE=$(getprop ro.product.vendor.device)
[ -z "$DEVICE" ] && DEVICE=$(getprop ro.product.device)
case "$DEVICE" in
  *X668C*|*x668c*|*Infinix-X668C*) ;;
  *) ui_print "! Warning: Target device is X668C (detected: ${DEVICE:-unknown})" ;;
esac

ui_print "- Infinix Hot 12 Pro (X668C) GPU boost"
ui_print "- Setting prop: ro.vendor.gpu.boost=1"
ui_print "- Magisk: ${MAGISK_VER} (${MAGISK_VER_CODE})"

ui_print "- Extracting module files"
unzip -oq "$ZIPFILE" -x 'META-INF/*' -d "$MODPATH"

ui_print "- Setting permissions"
set_perm_recursive "$MODPATH" 0 0 0755 0644
