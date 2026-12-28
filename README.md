<!-- source-language: zh-CN -->
[English](README.en.md) · [Project-CMCC-M811](https://github.com/Project-CMCC-M811) · [14.1 状态](https://github.com/Project-CMCC-M811/LineageOS/blob/main/versions/14.1/README.md) · [构建说明](https://github.com/Project-CMCC-M811/LineageOS/blob/main/versions/14.1/BUILD.md)

# CMCC M811 · 机型配置

**非官方实验源码。LT7423 V1 样机严重发热，暂停实机测试，请勿刷写。**

LineageOS 14.1（Android 7.1.2）将本仓检出到 `device/cmcc/m811`。构建目标为 `lineage_m811-userdebug`。请按产品页的固定清单配齐内核和 Vendor 仓，再在平台目录外准备原厂输入。

| 要查的内容 | 从这里开始 |
|---|---|
| 机型、系统与产品配置 | [lineage.mk](lineage.mk) · [device.mk](device.mk) |
| 启动参数与镜像容量 | [BoardConfig.mk](BoardConfig.mk) 限制 Boot 为 16 MiB、展开后的 System 为 800 MiB。命令行含 `selinux=0`，实际安全状态待核查。 |
| 挂载和启动行为 | [fstab.qcom](rootdir/fstab.qcom) · [init.qcom.rc](rootdir/init.qcom.rc)。启动早期请求四核共享 600 MHz 上限，启动完成后设置一次背光值 102。 |
| 内核编译 | [兼容规则](build/tasks/kernel_compat.mk)引入本地温度表。试编还需 `TARGET_KERNEL_ADDITIONAL_CONFIG=m811_p1d.config`。 |

## 短测改动如何参与构建？

- **默认包含**　[device.mk](device.mk) 声明 USB 附件以启动 USB 服务，并通过 [media_codecs.xml](media_codecs.xml) 注册平台软件编解码器。限频可能影响响应速度，不能保证温度安全。
- **手动应用**　[显示补丁](patches/legacy-stride.patch)让旧版 Adreno 接口保留 RGB 宽度预对齐，修正弹窗、列表和锁屏切换畸变。补丁带有上游许可，应用方法见构建说明。
- **尚未接入默认构建**　[Wi-Fi 客户端试验](wifi/README.md)记录了驱动配套、启动服务和扫描修复。需要与内核匹配的模块和本机原厂资源。

寒辰参与决策和实机验证。OpenAI Codex 与 DeepSeek Flash 参与适配。原创配置采用 [Apache-2.0](LICENSE)。
