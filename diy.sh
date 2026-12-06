##!/bin/bash
#
## 1. 克隆 OpenClash 仓库到 package 目录
#git clone --depth 1 -b master https://github.com package/luci-app-openclash
#
## 2. 预置 Clash Meta (Mihomo) 内核（CM520-79F 为 IPQ4019 处理器，对应 armv7 架构）
#mkdir -p files/etc/openclash/core
#CLASH_META_URL=$(curl -sL https://github.com | grep "browser_download_url" | grep "mihomo-linux-armv7-" | grep -v "compatible" | grep ".gz\"" | head -n 1 | cut -d '"' -f 4)
#
#if [ -n "$CLASH_META_URL" ]; then
#    echo "正在下载 Clash Meta 内核: $CLASH_META_URL"
#    wget -qO- "$CLASH_META_URL" | gunzip -c > files/etc/openclash/core/clash_meta
#    chmod +x files/etc/openclash/core/clash_meta
#    echo "Clash Meta 内核下载成功"
#else
#    echo "警告：Clash Meta 内核下载失败，刷机后需手动上传"
#fi
#
# 3. 预设首次开机默认界面为简体中文
mkdir -p files/etc/uci-defaults
cat << 'EOF' > files/etc/uci-defaults/99-default-chinese
uci set luci.main.lang='zh_cn'
uci commit luci
exit 0
EOF

# 4. 修改默认后台 IP 为 192.168.123.1（避免与光猫冲突）
sed -i 's/192.168.1.1/192.168.123.1/g' package/base-files/files/bin/config_generate

# 5. 在日志中打印 CM520-79F 的官方设备定义供核对
grep -A 20 "define Device/mobipromo_cm520-79f" target/linux/ipq40xx/image/generic.mk
