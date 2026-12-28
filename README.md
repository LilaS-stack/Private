# video-craft-skills

由 Antigravity 云端自动化（Cloud Automation）每日增量维护的视频拍摄与剪辑审美技能库：

- `skills/video-shooting-craft/` — 导演与摄影拍摄技法（画幅构图、景别、运镜、布光色调、预埋剪辑、实拍复刻）
- `skills/video-editing-craft/` — 高审美后期剪辑技法（结构、ASL 节奏、衔接、转场克制、字幕排版、调色、声音设计）

## 本地同步方式（Windows）

在电脑开机后运行同步脚本，即可把云端最新提交拉取并同步到本机 `~/.gemini/config/skills/`：

```powershell
powershell -ExecutionPolicy Bypass -File .\sync-to-local.ps1
```
