# GitHub 十大免费开源 AI 神器 · 索引仓库

> 来源视频：[盘点2026年GitHub十大免费开源AI神器！压轴近50万星](https://www.bilibili.com/video/BV11tCazxEpf)（UP：薛定谔船长，2026-12-09）
>
> 本仓库只做**索引**，不含源码。源码都在下面的官方仓库里，需要时用脚本一键克隆，不再占本地磁盘。

## 清单

| 排名 | 工具 | 一句话作用 | 官方仓库 | Star（2026-12-20） | 克隆后的目录名 |
|---|---|---|---|---|---|
| No.1 | OpenClaw | 本地 AI 个人助手，能操控电脑、浏览器、定时任务 | https://github.com/openclaw/openclaw | 39.6 万 | `01-OpenClaw` |
| No.2 | REA | 给 AI Agent 用的逆向工程工具 | https://github.com/morluto/rea | 50.5 万 | `02-REA` |
| No.3 | PhotoCraft | Rust 写的开源 Photoshop 替代品 | https://github.com/storytold/photocraft | 8.5 万 | `03-PhotoCraft` |
| No.4 | UI/UX Pro Max | AI 编程工具的 UI/UX 设计技能包 | https://github.com/nextlevelbuilder/ui-ux-pro-max-skill | 16.6 万 | `04-UI-UX-Pro-Max` |
| No.5 | ACE-Step 1.5 | 本地 AI 音乐生成 | https://github.com/ACE-Music/ACE-Step-1.5 | 1.6 万 | `05-ACE-Step-1.5` |
| No.6 | Z-Image | 通义 6B 图像生成与编辑模型 | https://github.com/Tongyi-MAI/Z-Image | 1.2 万 | `06-Z-Image` |
| No.7 | HyperFrames | HeyGen 开源 AI 视频编辑器 | https://github.com/heygen-com/hyperframes | 11.1 万 | `07-HyperFrames` |
| No.8 | MiniMax H3 | 开放权重视频生成模型 | https://github.com/MiniMax-AI/MiniMax-H3 | 1.3 万 | `08-MiniMax-H3` |
| 附赠 | WanGP | 视频模型低显存启动器（视频推荐搭配 MiniMax H3） | https://github.com/deepbeepmeep/WanGP | 1.3 万 | `08b-WanGP` |
| No.9 | VoiceStudio | 本地声音克隆与多语种配音 | https://github.com/debpalash/VoiceStudio | 13.0 万 | `09-VoiceStudio` |
| No.10 | PPT Master | 把文档/主题生成原生可编辑 PPT | https://github.com/hugohe3/ppt-master | 8.6 万 | `10-PPT-Master` |

> Star 数是 2026-12-20 的记录，会变；以 GitHub 页面为准。

## 一键重新下载（浅克隆，只拉最新版）

Windows（PowerShell 5.1 或 7 均可）：

```powershell
powershell -ExecutionPolicy Bypass -File .\clone-all.ps1
```

默认克隆到 `D:\GitHub十大开源AI神器`。可指定目标目录或只下其中几个：

```powershell
.\clone-all.ps1 -Target D:\ai-tools
.\clone-all.ps1 -Only 01,03,10
.\clone-all.ps1 -Direct        # 不走 gh-proxy，直接连 github.com
```

macOS / Linux：

```bash
bash clone-all.sh ~/ai-tools        # 目录可自选
bash clone-all.sh ~/ai-tools 01 03  # 只下 01 和 03
```

- 每个项目都是 `git clone --depth 1`，保留 `.git`，之后可在目录内 `git pull` 更新。
- 脚本会先走 `https://gh-proxy.com/` 镜像，失败再回退到 github.com 直连（`-Direct` 可跳过镜像）。
- 全部下载约 **3.7 GB**，下之前先看磁盘空间。

## 注意

- 本仓库是源码索引，**不含模型权重和 Windows 安装包**。
- 要直接用的软件（如 PhotoCraft、OpenClaw）优先去各项目 GitHub **Releases** 下载 Windows 安装包。
- ACE-Step、Z-Image、MiniMax H3 的模型权重需另外下载，不在源码仓库里。
- 许可证各不相同，使用/二发前先看各仓库的 LICENSE（VoiceStudio 为 AGPL-3.0，MiniMax-H3 仓库未声明许可证）。
