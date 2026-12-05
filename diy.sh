#!/bin/bash

# 1. 修改默认后台 IP 为 192.168.10.1（避免与光猫冲突，不需要可删除下面这行）
sed -i 's/192.168.1.1/192.168.20.1/g' package/base-files/files/bin/config_generate

# 2. 添加第三方插件源示例（如不需要可保持注释状态）
# echo "src-git kenzo https://github.com" >> feeds.conf.default
# echo "src-git small https://github.com" >> feeds.conf.default

grep -A 20 "define Device/mobipromo_cm520-79f" target/linux/ipq40xx/image/generic.mk
