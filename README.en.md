<!-- source-language: zh-CN -->
[简体中文](README.md) · [Project-CMCC-M811](https://github.com/Project-CMCC-M811) · [14.1 status](https://github.com/Project-CMCC-M811/LineageOS/blob/main/versions/14.1/README.en.md) · [Build notes](https://github.com/Project-CMCC-M811/LineageOS/blob/main/versions/14.1/BUILD.en.md)

# CMCC M811 · Device configuration

**Unofficial experimental sources. Severe heat on an LT7423 V1 unit has halted device testing. Do not flash.**

LineageOS 14.1 (Android 7.1.2) uses this checkout at `device/cmcc/m811` with target `lineage_m811-userdebug`. Use the product’s pinned manifests for the matching kernel and vendor repositories. Prepare stock inputs outside the platform tree.

| Topic | Starting points |
|---|---|
| Device and product configuration | [lineage.mk](lineage.mk) · [device.mk](device.mk) |
| Boot parameters and image sizes | [BoardConfig.mk](BoardConfig.mk) limits Boot to 16 MiB and expanded System to 800 MiB. The command line includes `selinux=0`. The effective security state is unverified. |
| Mounts and startup | [fstab.qcom](rootdir/fstab.qcom) · [init.qcom.rc](rootdir/init.qcom.rc). Boot completion sets the backlight to 102 once. |
| Kernel build | [Compatibility rules](build/tasks/kernel_compat.mk) include the local thermistor table. The trial build also requires `TARGET_KERNEL_ADDITIONAL_CONFIG=m811_p1d.config`. |

HanChen helped make decisions and tested the device. OpenAI Codex and DeepSeek Flash contributed to the port. Original configuration is under [Apache-2.0](LICENSE).
