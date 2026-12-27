<!-- source-language: zh-CN -->
[English](README.en.md) · [Project-CMCC-M811](https://github.com/Project-CMCC-M811)

# M811 机型配置

**非官方实验源码。LT7423 v1 样机曾异常发热，暂停实机测试，请勿刷写。**

LineageOS 14.1（Android 7.1.2）使用 `device/cmcc/m811` 和 `lineage_m811-userdebug`。需要同一版本清单中的 `vendor/cmcc/m811`、`kernel/cmcc/m811` 和平台树外的本地输入。System 展开上限为 800 MiB。

完整系统试编还要指定 `TARGET_KERNEL_ADDITIONAL_CONFIG=m811_p1d.config`。完成启动时仅同步一次背光至 102，未实现亮度调节。历史命令行含 `selinux=0`，实际安全状态待核验。早期拆分版本完成过离线试编，原始 System 未通过文件系统检查。当前提交未完成整套验证，启动安全性未知。

寒辰负责决策和实机验证。OpenAI Codex 与 DeepSeek Flash 参与适配。原创配置按 [Apache-2.0](LICENSE) 提供。

配套公开后的入口 · [14.1 状态](https://github.com/Project-CMCC-M811/LineageOS/blob/main/versions/14.1/README.md) · [构建说明](https://github.com/Project-CMCC-M811/LineageOS/blob/main/versions/14.1/BUILD.md)
