<!-- source-language: zh-CN -->
[English](README.en.md) · [机型配置](../README.md)

# M811 · Wi-Fi 客户端试验

**实验源码，请勿刷写。** 一台 LT7423 V1 在短测中完成扫描、连接 2.4 GHz 热点和网页访问。系统仍提示无法访问互联网。热点共享、长期稳定性和其他硬件批次未测。

## 扫描为什么失败？

系统会给命令加上 `IFNAME=wlan0` 前缀。最初控制套接字直接连到单接口，扫描命令被拒绝。[启动规则](init.m811-wifi.rc)改用 `-g@android:wpa_wlan0` 接收全局命令，另用 `-O/data/misc/wifi/sockets` 指定接口套接字目录。实测扫描由失败转为成功，设置页能列出热点。

## 复核试验配套

以下片段未被默认构建引入。OpenAI Codex 整理，寒辰实测。

| 部分 | 样机条件 |
|---|---|
| 驱动 | Prima 的 PRONTO 外部模块放在 `/system/lib/modules/wlan.ko`，模块名为 `wlan`。需按目标内核重编并核对 vermagic 和版本化符号。 |
| 系统 | [编译参数](BoardConfigWifi.mk)选择 qcwcn、nl80211 和旧内核的模块加载接口。需配套编译 libhardware_legacy、libwpa_client 和 wpa_supplicant，使用[空白连接模板](wpa_supplicant.conf)。 |
| 引导 | 样机在 `/odm/etc/permissions` 使用平台的 android.hardware.wifi.xml，并合入启动规则和[设备节点权限](ueventd.m811-wifi.rc)。[wcnss_service](wcnss_service.c)核对本批文件大小后打开并关闭激活节点。两项服务的可执行文件标签分别为 `wcnss_service_exec` 和 `wpa_exec`。 |
| 原厂资源 | modem 和 persist 只读挂载。在 `/system/etc/firmware/wlan/prima` 使用本机原厂 WCNSS_cfg.dat。WCNSS_qcom_cfg.ini 和 WCNSS_qcom_wlan_nv.bin 链接至 `/m811-radio/nv` 下的同名文件，WCNSS_qcom_wlan_nv_boot.bin 也指向后者。 |

请勿复制其他设备的校准文件。原厂文件、无线模块二进制和网络凭据均不随仓库提供。
