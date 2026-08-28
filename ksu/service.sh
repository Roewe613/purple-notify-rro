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
  echo "overlay list:"
  cmd overlay list --user 0 2>&1 | grep -A2 -B2 "$PKG" || true
  echo "overlay dump:"
  cmd overlay dump "$PKG" 2>&1 || true
  echo "resource lookup notification_bg:"
  cmd overlay lookup --verbose com.android.systemui com.android.systemui:drawable/notification_bg 2>&1 || true
  echo "resource lookup notification_material_bg:"
  cmd overlay lookup --verbose com.android.systemui com.android.systemui:drawable/notification_material_bg 2>&1 || true
  echo "idmap paths:"
  find /data/resource-cache /data/overlay -iname "*purplenotify*" -o -iname "*purple*" 2>/dev/null || true
  echo "idmap dumps:"
  for f in /data/resource-cache/*PurpleNotify*idmap /data/resource-cache/*purplenotify*idmap; do
    [ -f "$f" ] && { echo "--- $f ---"; idmap2 dump --idmap-path "$f" 2>&1 || idmap2 dump "$f" 2>&1 || true; }
  done
  echo "system overlay dirs:"
  ls -la /system/product/overlay /product/overlay /system_ext/overlay 2>&1 || true
  echo "=== end ==="
} > "$LOG"
