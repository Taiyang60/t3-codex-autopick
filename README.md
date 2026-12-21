# Codex AutoPick for T3 Code

每次正常发送消息前，优先使用 **Session 额度最早刷新** 的可用 Codex 账号，保留当前模型与推理选项。

例如两个账号都能使用当前模型，一个还有 20 分钟刷新，另一个还有 2 小时。AutoPick 会先用前者。如果前者的周额度已经耗尽，就跳过它。

**适用范围** 为 Windows x64 的特定 T3 Code 0.1.17 构建。此非官方增量补丁会更换应用的 `resources/server.asar`。安装器会校验原版、补丁与输出文件，版本号相同但文件不匹配也会停止。

新版 1.1 自动统计当前环境中启用的直连 Codex 实例，设置中显示各账号会话余量。对话页可见时每 15 秒检查本地额度时间，仅在数据缺失、不可用或已到期时请求刷新，同一账号重试间隔两分钟。旧版用户请先用旧版卸载程序还原原版。

## 安装

1. 下载 [Releases](https://github.com/Taiyang60/t3-codex-autopick/releases/latest) 中的 **Codex-AutoPick.zip**，完整解压。先阅读 [安装脚本](setup.ps1)，预留 1 GB 空间。
2. 等正在运行的任务结束，完全退出 T3 Code。双击 `Install.cmd`，粘贴 `T3 Code (Beta).exe` 的路径或所在目录。
3. 重新启动，在设置中搜索 **Codex 自动选号** 并开启。至少配置两个有权使用的直连 Codex 实例，分别登录，使用独立登录目录并允许查询用量。
4. 在用量面板刷新额度，选择具体模型，发送普通消息并核对实际使用的账号。

> **账号隔离提醒**　切换账号可能将对话上下文交给另一账号。只在允许共享这些内容的账号之间启用。请遵守服务条款和工作区规则。

## 选号规则

- 候选账号必须在当前环境、项目中可用，已登录且明确支持所选模型。代理内部账号和未指定具体模型的选择不参与。
- 跳过已耗尽、额度不可读或缺少有效 Session 刷新时间的候选。刷新时间相同时优先剩余额度更多的账号，再优先当前账号。
- 当前打开且观察到额度失败的任务，符合恢复条件时尝试换号继续一次。不会在后台扫描旧任务。若任务涉及对外操作，请先核对已有执行结果。
- 使用 T3 Code 最近读到的额度，实际可用性以服务返回为准。

## 卸载与更新

关闭开关，完全退出，运行 `Uninstall.cmd`。安装器会核对并还原同目录的 `server.asar.before-autopick`。建议先卸载再更新官方客户端。不要把旧备份覆盖到新版。

原版 server.asar 的 SHA-256 校验值为
```
0E80EF3AA000B12C590302031052BEC4CEBF37B5CA3E835B38D498786A148B3C
```

[源码改动与测试](source/features.patch) 基于 [T3 Code 92faad22](https://github.com/pingdotgg/t3code/tree/92faad22716934ea668dd6c25853b84255fce3f3)。在对应源码根目录执行 `git apply --check <补丁路径>` 检查兼容性。上游许可见 [source/LICENSE](source/LICENSE)。

## English

Version 1.1 detects enabled direct Codex instances and refreshes expired quotas in visible chats. Uninstall the previous patch before upgrading.

AutoPick prefers the eligible direct Codex instance with the earliest upcoming session reset, keeping the selected model and options. This community patch targets one **Windows x64 T3 Code 0.1.17** build only. It checks the original archive hash above and refuses unknown builds.

Download **Codex-AutoPick.zip** from [Releases](https://github.com/Taiyang60/t3-codex-autopick/releases/latest). Extract it, quit T3 Code, run `Install.cmd`, select the executable directory and enable **Codex 自动选号** in settings. Use separate sign-ins with usage access. Account handoff may transfer conversation context. Only enable it across accounts approved for the same data. Quit and run `Uninstall.cmd` before updating.

Independent community project. No affiliation with T3 Tools or OpenAI.
