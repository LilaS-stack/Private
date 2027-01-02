# 调色手法持续学习日志（`video-color-craft`）

记录每次对话拉片、实片调色复盘与每日云端自动学习的增量更新（保留精炼摘要，避免知识库膨胀）。

| 日期 | 学习样本 / 主题 | 涉及模块 | 新增/沉淀核心调色技法 | 更新文件 |
| :--- | :--- | :--- | :--- | :--- |
| 2026-12-29 | 初始空白框架建立 | 全模块 | 初始化 `video-color-craft` 技能框架并接入每日 9:00 云端自动学习流水线，待首次巡检填充 | `SKILL.md` 及初始 `references/*.md` |
| 2026-12-30（基线构建） | Cullen Kelly / Darren Mostyn 达芬奇工业级管线 + 剪映专业版实操调色配方 | 全模块（色彩管理 / 肤色塑光 / 胶片 Look / 软件落地） | RCM 与手动双 CST（DWG/Intermediate）防双重转换铁律、9 节点固定节点树与示波器定量基线；矢量示波器 10:30 肤色线与 ColorSlice 无损肤色密度（-15%~-20%）、逆光/混合光源救片；减色饱和度与 Kodak 2383（Cineon Log 输入 + D60 白点）及 Halation（15°–25°）管线；Sony S-Log3/Apple Log/HLG 还原速查与剪映 4 套可复刻参数配方 | 全部 4 份 `references/*.md` |
| 2026-12-31（每日自动巡检） | Cullen Kelly 线性节点校准、Juan Melara 色域压缩与 Resolve `Film Look Creator`/赛博霓虹夜景实战 | 全模块（线性校准 / 肤色回调 / 赛博 Look / 达芬奇与剪映配方） | `Linear Gamma + Gain` 物理白平衡与 `Contrast/Pivot` 替代 LGG 铁律；`Gamut Mapping → Saturation Compression`（`Knee 0.80–0.90`）防霓虹溢色；赛博/王家卫夜街“窄色盘限制”与半程 `50%–65%` 肤色追踪回调；`Film Look Creator`（`Clean Slate` vs `Default No Effects`、Split Tone 23°/63°、3D LUT 兼容导出、防睫毛发糊）；Resolve 7 节点夜景 SOP 与剪映夜街霓虹/RGB 曲线参数配方 | 全部 4 份 `references/*.md` |
| 2027-01-02（每日自动巡检） | Darren Mostyn False Color/Color Warper、Cullen Kelly 跨设备 Gamma Shift & 富士 F-Log2 C / Classic Chrome 模拟 | 全模块（曝光与交付 / 肤色与分色 / 胶片 Look / 软件落地） | False Color 面部曝光区间（主体 `35–50 IRE`、高光 `55–65 IRE`）与 Bottom 15% 暗部示波器对齐；Mac `1.961` vs `2.4`/`2.2` 伽马漂移与 `1-1-1` (`Rec.709/Rec.709`) NCLC 导出标签防灰准则；矢量示波器肤色“一致性大于死压线”及 `Hue vs Hue` / `Color Warper`（先 Pin 再拉、Chroma-Luma 分亮调）选型矩阵；富士 `F-Log2`/`F-Log2 C` (`F-Gamut C`) 避坑与 `Classic Chrome`（阴影增浓+高光去饱+Chrome Blue 压天蓝）达芬奇/剪映可复刻配方 | 全部 4 份 `references/*.md` |


