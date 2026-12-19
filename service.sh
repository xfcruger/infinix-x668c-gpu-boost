#!/system/bin/sh

until [ "$(getprop sys.boot_completed)" = "1" ]; do
  sleep 5
done

resetprop -n ro.vendor.gpu.boost 1
