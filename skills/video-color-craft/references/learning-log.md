# 调色手法持续学习日志（`video-color-craft`）

记录每次对话拉片、实片调色复盘与每日云端自动学习的增量更新（保留精炼摘要，避免知识库膨胀）。

| 日期 | 学习样本 / 主题 | 涉及模块 | 新增/沉淀核心调色技法 | 更新文件 |
| :--- | :--- | :--- | :--- | :--- |
| 2026-12-29 | 初始空白框架建立 | 全模块 | 初始化 `video-color-craft` 技能框架并接入每日 9:00 云端自动学习流水线，待首次巡检填充 | `SKILL.md` 及初始 `references/*.md` |
| 2026-12-30（基线构建） | Cullen Kelly / Darren Mostyn 达芬奇工业级管线 + 剪映专业版实操调色配方 | 全模块（色彩管理 / 肤色塑光 / 胶片 Look / 软件落地） | RCM 与手动双 CST（DWG/Intermediate）防双重转换铁律、9 节点固定节点树与示波器定量基线；矢量示波器 10:30 肤色线与 ColorSlice 无损肤色密度（-15%~-20%）、逆光/混合光源救片；减色饱和度与 Kodak 2383（Cineon Log 输入 + D60 白点）及 Halation（15°–25°）管线；Sony S-Log3/Apple Log/HLG 还原速查与剪映 4 套可复刻参数配方 | 全部 4 份 `references/*.md` |
| 2026-12-31（每日自动巡检） | Cullen Kelly 线性节点校准、Juan Melara 色域压缩与 Resolve `Film Look Creator`/赛博霓虹夜景实战 | 全模块（线性校准 / 肤色回调 / 赛博 Look / 达芬奇与剪映配方） | `Linear Gamma + Gain` 物理白平衡与 `Contrast/Pivot` 替代 LGG 铁律；`Gamut Mapping → Saturation Compression`（`Knee 0.80–0.90`）防霓虹溢色；赛博/王家卫夜街“窄色盘限制”与半程 `50%–65%` 肤色追踪回调；`Film Look Creator`（`Clean Slate` vs `Default No Effects`、Split Tone 23°/63°、3D LUT 兼容导出、防睫毛发糊）；Resolve 7 节点夜景 SOP 与剪映夜街霓虹/RGB 曲线参数配方 | 全部 4 份 `references/*.md` |
| 2027-01-01（每日自动巡检） | Mac Gamma Shift (`1-1-1` vs `1-2-1`) 跨端交付、Qualifier 零闪烁抠像 & Portra 400/Fuji Pro 400H/单色琥珀 Look | 全模块（色彩管理 / 抠像塑光 / 胶片 Look / 剪映进阶） | Mac QuickTime `1-1-1` vs `1-2-1` NCLC 避坑（不强行烘焙 `Rec.709-A`、用 `Rec.709/Rec.709` 标签+手机网页双端验收）；Qualifier `Highlight` 视图 + `Shift` 多笔 + `Matte Finesse`（`Denoise → Clean Black/White → Blur 2-4px → In/Out Ratio`）+ Power Window 框区与 Key Output 共享；Kodak Portra 400 vs Fuji Pro 400H 与《沙丘》单色琥珀调 Look；剪映富士 Pro 400H 参数、双层高羽化蒙版局部塑光及调节层关键帧渐变调色 | 全部 4 份 `references/*.md` |

