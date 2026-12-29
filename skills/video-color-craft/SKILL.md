---
name: video-color-craft
description: >-
  High-aesthetic video color grading and look-development skill covering color
  management (Log/HLG/Rec.709), DaVinci Resolve node trees, JianYing/CapCut
  grading workflows, film emulation (Kodak 2383, halation, grain), skin-tone
  protection, shot matching, and viral color aesthetics. Use when the user asks
  about video color grading, LUTs, color palettes, skin tones, scopes, node
  trees, or dissecting a reference video's color look (视频调色、达芬奇调色、剪映调色、胶片感、肤色还原、色轮曲线、LUT、拉片分析调色).
---

# 热门视频调色与色彩审美技能（`video-color-craft`）

本技能用于沉淀与持续进化视频后期调色与风格化 Look 开发方法论（覆盖达芬奇 DaVinci Resolve、剪映专业版、Log/HLG 色彩管理、胶片模拟、肤色保护与跨镜头色彩匹配）。

> 本知识库由每日上午 9:00（`Asia/Tokyo`）云端自动化任务与日常实片复盘持续去重、增量迭代维护。

## 一、专题路由（按需读取 `references/`）

按当前调色任务需求读取对应分册，**不要一次全读**：

| 专题模块 | 覆盖内容 | 参考手册 |
| :--- | :--- | :--- |
| **1. 色彩管理与基础工作流** | CST 色彩空间转换、Log/HLG→Rec.709 还原、标准节点树顺序、示波器（Waveform/Parade/Vectorscope）判断标准 | [color-management-workflow.md](./references/color-management-workflow.md) |
| **2. 肤色保护与光影塑形** | 矢量示波器肤色线、逆光/夜景/混合光源救片、Power Window 局部塑光、跨机位白平衡与曝光统一 | [skin-tone-and-lighting.md](./references/skin-tone-and-lighting.md) |
| **3. 胶片模拟与风格 Look 配方** | 电影冷青暖橙、Kodak 2383/胶片密度、光晕（Halation）与颗粒（Grain）、日系/韩系/暗调/商业片流行配色 | [film-and-look-dev.md](./references/film-and-look-dev.md) |
| **4. 软件实操与参数落地** | DaVinci Resolve、剪映专业版（HSL/曲线/色轮/LUT）、FFmpeg/命令行批处理参数映射 | [software-recipes.md](./references/software-recipes.md) |
| **持续学习日志** | 每日云端自动学习与实片复盘的日期、来源、新增技法与更新记录 | [learning-log.md](./references/learning-log.md) |

## 二、6 维调色拉片与进化标准

每次每日自动学习或参考片拉片拆解，按以下 6 个维度提炼**可量化、可复刻**的调色技法，并去重写入对应 `references/*.md`：

1. **色彩空间与曝光影调**（动态范围分布、高光滚降 Roll-off、黑位托底与对比度曲线形态）
2. **主辅色盘与冷暖关系**（阴影/中间调/高光色偏、色彩和谐模型、主视觉锚点色）
3. **肤色策略**（肤色在复杂色偏环境下的隔离与还原方式，避免发青/发灰/蜡黄）
4. **质感与胶片特征**（饱和度-亮度联动密度、色彩分离、Halation 光晕、颗粒与柔光）
5. **跨镜头匹配与局部塑光**（如何统一不同机位/光线镜头，如何用暗角/窗口引导视线）
6. **软件可执行复刻步骤**（达芬奇节点顺序与剪映对应调节滑块/曲线落地方法）

## 三、实时更新与持续进化协议

- **每日定时训练**：每天上午 9:00（`Asia/Tokyo`）由云端自动化检索当下高赞影视/商业/Vlog 调色拆解、头部调色师方法论（如 Cullen Kelly、Darren Mostyn、影视飓风等）与流行色彩趋势，精选高价值增量写入对应 `references/*.md`，并在 `references/learning-log.md` 登记。
- **去重与精炼原则**：写入前先读目标文件与 `learning-log.md`，只沉淀具体可落地的公式、参数逻辑与避坑铁律，拒绝空泛形容词与重复水文。
