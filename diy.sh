#!/bin/bash

# 1. 克隆 OpenClash 仓库到 package 目录
git clone --depth 1 -b master https://github.com package/luci-app-openclash

# 2. 预置 Clash Meta (Mihomo) 内核（免去刷机后手动上传）
mkdir -p files/etc/openclash/core
CLASH_META_URL=$(curl -sL https://github.com | grep "browser_download_url" | grep "mihomo-linux-armv7-" | grep -v "compatible" | grep ".gz\"" | head -n 1 | cut -d '"' -f 4)

if [ -n "$CLASH_META_URL" ]; then
    wget -qO- "$CLASH_META_URL" | gunzip -c > files/etc/openclash/core/clash_meta
    chmod +x files/etc/openclash/core/clash_meta
    echo "Clash Meta 内核下载成功"
else
    echo "警告：Clash Meta 内核下载失败，刷机后需手动上传"
fi


# 3. 修改默认后台 IP 为 192.168.123.1（避免与光猫冲突，不需要可删除下面这行）
sed -i 's/192.168.1.1/192.168.123.1/g' package/base-files/files/bin/config_generate

# 4. 添加第三方插件源示例（如不需要可保持注释状态）
# echo "src-git kenzo https://github.com" >> feeds.conf.default
# echo "src-git small https://github.com" >> feeds.conf.default

grep -A 20 "define Device/mobipromo_cm520-79f" target/linux/ipq40xx/image/generic.mk
