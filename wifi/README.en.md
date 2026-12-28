<!-- source-language: zh-CN -->
[简体中文](README.md) · [Device configuration](../README.en.md)

# M811 · Wi-Fi station experiment

**Experimental sources. Do not flash.** One LT7423 V1 unit scanned, joined a 2.4 GHz access point and loaded web pages in a short trial. Android still reported no internet access. Tethering, sustained use and other revisions remain untested.

## Why did scanning fail?

Android prefixed commands with `IFNAME=wlan0`. The control socket initially targeted a single interface and rejected the scan. The [startup rules](init.m811-wifi.rc) use `-g@android:wpa_wlan0` for global commands and `-O/data/misc/wifi/sockets` for interface sockets. Scans then succeeded and access points appeared in Settings.

## Trial dependencies

The default build omits these fragments. OpenAI Codex documented the setup. HanChen tested the device.

| Part | Trial setup |
|---|---|
| Driver | External Prima PRONTO module named `wlan` at `/system/lib/modules/wlan.ko`. Rebuild against the target kernel and check vermagic and versioned symbols. |
| System | The [build flags](BoardConfigWifi.mk) select qcwcn, nl80211 and legacy module loading. Build matching libhardware_legacy, libwpa_client and wpa_supplicant with the [empty network template](wpa_supplicant.conf). |
| Boot | The trial used the platform android.hardware.wifi.xml in `/odm/etc/permissions`, the startup rules and [device node permissions](ueventd.m811-wifi.rc). [wcnss_service](wcnss_service.c) checks file sizes for this revision before opening and closing the activation node. Executable labels were `wcnss_service_exec` and `wpa_exec` respectively. |
| Stock resources | Both modem and persist were read-only. The unit used its own stock WCNSS_cfg.dat in `/system/etc/firmware/wlan/prima`. WCNSS_qcom_cfg.ini and WCNSS_qcom_wlan_nv.bin linked to matching files under `/m811-radio/nv`. WCNSS_qcom_wlan_nv_boot.bin also linked to the latter. |

Never copy calibration files from another unit. This repository omits stock assets, wireless module binaries and network credentials.
