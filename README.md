# Codex AutoPick · T3 Code 自动选号

Choose a Codex account by session reset time while keeping your model and reasoning settings. [English](#english)

[下载 AutoPick v1.2.0](https://github.com/Taiyang60/t3-codex-autopick/releases/latest/download/Codex-AutoPick.zip) · [自动选号 + 对话夹合并包](https://github.com/Taiyang60/t3-codex-autopick/releases/latest/download/AutoPick-Thread-Folders.zip) · [更新记录与校验值](https://github.com/Taiyang60/t3-codex-autopick/releases/latest)

在多个已登录的直连 Codex 账号之间，优先选会话额度最早刷新的可用账号。**默认关闭**，保留你选定的模型和推理选项。

### 一条消息会用哪个账号？

假设三个账号都支持当前模型，下表使用示例数据。

| 账号 | Session 刷新 | 周额度 | 结果 |
| --- | --- | --- | --- |
| A | 5 分钟后 | 已耗尽 | 跳过 |
| B | 20 分钟后 | 可用 | **本次选中** |
| C | 2 小时后 | 可用 | 保留备用 |

同一时间刷新时优先选剩余额度更多的账号，再优先当前账号。选号只考虑当前环境和项目允许的实例，跳过不可用或缺少有效刷新时间的候选。未指定具体模型时不自动选号。

## v1.2.0 有什么变化

- 设置中显示识别到的直连账号数量、剩余会话额度和不可用状态。
- 对话页可见时，每个环境每分钟最多主动刷新一次额度。普通发送读取缓存，无需等待新查询。缓存可能滞后，以服务返回为准。
- 手动恢复额度受限的任务时重新选号。正在观察的任务因额度不足而失败时，符合条件可换号继续。打开旧失败记录不会触发自动发送。

## 安装与验证

1. 阅读 [安装脚本](setup.ps1)，按下方兼容性说明准备。双击 `Install.cmd`，粘贴程序目录或 `T3 Code (Beta).exe` 完整路径。
2. 配置至少两个获授权的直连 Codex 实例，使用独立登录目录，分别登录并允许查询用量。
3. 重启后在设置中搜索 **Codex 自动选号**，选择具体环境并打开开关。刷新用量后选定模型，发一条测试消息，核对使用的账号和模型。
4. 卸载前关闭开关，退出应用，运行 `Uninstall.cmd`。[查看源码和测试](source/features.patch)

> 切换账号可能向另一账号传递对话上下文。仅在允许共享相同数据的账号间使用。恢复涉及外部操作的任务前，请核对已执行的步骤。

## 兼容性与升级

桌面补丁仅支持 **T3 Code 0.1.17 · Windows x64** 的指定构建。安装前先核对 Release 的 SHA256SUMS，完整解压，预留 1 GB，等任务结束后完全退出 T3 Code。脚本会备份并替换 `resources/server.asar`。同版本号的其他构建也可能不匹配，校验失败请保留备份，勿强制覆盖。

**三个桌面补丁只选一个。** 切换版本或更新 T3 Code 前，先用原安装包的卸载脚本还原。独立的整理技能可以与任一补丁共用。

原版 `server.asar` SHA-256 为 `0E80EF3AA000B12C590302031052BEC4CEBF37B5CA3E835B38D498786A148B3C`。

## English

[Download AutoPick](https://github.com/Taiyang60/t3-codex-autopick/releases/latest/download/Codex-AutoPick.zip) and run `Install.cmd`. Sign in to at least two authorized direct Codex instances with separate homes and usage access. Enable **Codex 自动选号** in Settings. Pick an explicit model and check which account handles a test message.

AutoPick uses cached quota data and prioritizes the earliest eligible session reset. It can continue a quota-limited run on another account. Only enable it for accounts allowed to share conversation data. Turn off the switch and run `Uninstall.cmd` after quitting the app to restore the original.

All desktop patches require the exact **Windows x64 T3 Code 0.1.17** archive identified above. Verify the ZIP against SHA256SUMS, extract it and quit T3 Code. Supply the folder containing `T3 Code (Beta).exe` when prompted. Uninstall the previous patch with its own uninstaller before upgrading or switching editions. Never stack desktop patches.

[Both features in one ZIP](https://github.com/Taiyang60/t3-codex-autopick/releases/latest/download/AutoPick-Thread-Folders.zip) · [Upstream source](https://github.com/pingdotgg/t3code/tree/92faad22716934ea668dd6c25853b84255fce3f3) · [License](source/LICENSE)

Independent community project. No affiliation with T3 Tools or OpenAI.
