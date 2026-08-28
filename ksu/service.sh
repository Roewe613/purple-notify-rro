#!/system/bin/sh
# KernelSU Next RRO diagnostics: wait for boot, then record actual overlay state.
MODDIR=${0%/*}
LOG="$MODDIR/overlay_status.log"
PKG=com.minis.purplenotifyrro
{
  echo "=== PurpleNotifyRRO diagnostics $(date) ==="
  echo "module=$MODDIR"
  echo "apk paths:"
  find "$MODDIR" -name '*.apk' -ls 2>&1
  echo "mounted paths:"
  mount | grep -Ei 'purple|overlay' || true
  sleep 25
  echo "cmd overlay enable:"
  cmd overlay enable --user 0 "$PKG" 2>&1; echo "rc=$?"
  echo "overlay lookup:"
  cmd overlay list --user 0 2>&1 | grep -A2 -B2 "$PKG" || true
  echo "idmap paths:"
  find /data/resource-cache /data/overlay -iname "*purplenotify*" -o -iname "*purple*" 2>/dev/null || true
  echo "system overlay dirs:"
  ls -la /system/product/overlay /product/overlay /system_ext/overlay 2>&1 || true
  echo "=== end ==="
} > "$LOG"
