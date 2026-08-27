#!/system/bin/sh
# KernelSU Next: RRO 安装到 system/product/overlay 后，开机启用给主用户。
MODDIR=${0%/*}
PKG=com.minis.purplenotifyrro
# 等系统启动完成，避免过早调用cmd overlay。
sleep 20
cmd overlay enable --user 0 "$PKG" >/dev/null 2>&1
