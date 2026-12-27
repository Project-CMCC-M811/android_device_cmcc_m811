<!-- source-language: zh-CN -->
[简体中文](README.md) · [Project-CMCC-M811](https://github.com/Project-CMCC-M811)

# M811 device configuration

**Unofficial experimental source. Testing stopped after excessive heat on the LT7423 v1 unit. Do not flash.**

LineageOS 14.1 (Android 7.1.2) uses `device/cmcc/m811` and `lineage_m811-userdebug`. Use matching revisions of `vendor/cmcc/m811` and `kernel/cmcc/m811` from the same manifest. Local inputs live outside the platform tree. The expanded System image must fit within 800 MiB.

The complete platform trial also uses `TARGET_KERNEL_ADDITIONAL_CONFIG=m811_p1d.config`. The boot completion hook sets the backlight to 102 once. Brightness control is unavailable. The inherited command line includes `selinux=0`. The effective security state is unverified. An earlier split revision built offline. Its original System failed a filesystem check. This revision has not undergone full validation. Boot safety is unknown.

HanChen directed the work and tested the device. OpenAI Codex and DeepSeek Flash contributed to the port. Original configuration is available under [Apache-2.0](LICENSE).

Planned links for the coordinated release · [14.1 status](https://github.com/Project-CMCC-M811/LineageOS/blob/main/versions/14.1/README.en.md) · [Build notes](https://github.com/Project-CMCC-M811/LineageOS/blob/main/versions/14.1/BUILD.en.md)
