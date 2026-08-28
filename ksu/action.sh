#!/system/bin/sh
MODDIR=${0%/*}
LOG="$MODDIR/overlay_status.log"
if [ -f "$LOG" ]; then
  cat "$LOG"
else
  echo "诊断日志尚未生成。请先重启手机，等待30秒后再点此操作。"
fi
