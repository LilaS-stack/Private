---
name: video-editing-craft
description: >-
  High-aesthetic video editing and post-production skill synthesizing mainstream
  viral styles — cinematic travel micro-films, premium talking-head/knowledge
  edits, healing lifestyle/ASMR aesthetics, and high-energy commercial/montage
  cuts. Guides narrative structure, paper edits, cut pacing, restrained
  transitions, bilingual/editorial typography, color grading, sound design, and
  execution via `capcut-edit` / `jianying` MCP. Use when the user asks to edit
  a video, design an editing plan / paper edit, improve video aesthetics, style
  subtitles/audio/color, or dissect a reference video's editing techniques
  (剪辑手法、审美剪辑、拉片分析剪辑、分镜剪辑表、字幕排版、节奏卡点、调色混音).
---

# 热门视频剪辑与视听审美技能（`video-editing-craft`）

本技能融合了主流高审美视频的后期剪辑方法论，用于在**拉片拆解、纸面精剪（Paper Edit）、视觉与声音审美把关**以及联动 `capcut-edit` / 官方 `jianying` MCP 落盘草稿时，确保成片具备专业电影与头部创作者质感。

## 一、风格路由（按需求按需读取 `references/`）

先明确目标视频风格（或混合比例），再按需读取对应规范，**不要一次全读**：

| 风格大类 | 核心气质与代表形态 | 参考手册 |
| :--- | :--- | :--- |
| **1. 电影感旅行微电影 / 氛围散文 Vlog** | 2.39:1 宽幅、2–5s+ 慢呼吸、冷青暖橙、中白+英暖金双语字幕、黑底职员表（如 Zyuee《喀纳斯vlog02》） | [styles-cinematic-vlog.md](./references/styles-cinematic-vlog.md) |
| **2. 高级口播 / 知识干货 / 纪录片叙事** | 黄金 3 秒钩子、自然气口、3–5s 视觉刷新（微缩放/B-roll）、J-Cut/L-Cut、清晰信息层级 | [styles-talking-head.md](./references/styles-talking-head.md) |
| **3. 治愈系生活美学 / 美食 / 日常 ASMR** | 真实 Foley 原声为主、动作中点连贯切镜、清透/胶片低饱和色调、极简留白 | [styles-lifestyle-aesthetics.md](./references/styles-lifestyle-aesthetics.md) |
| **4. 高燃踩点 / 产品商业片 / 节奏快剪** | 铺垫-Build-up-Drop 三段能量曲线、波形对齐、Speed Ramping、Match Cut、多层音效 | [styles-commercial-montage.md](./references/styles-commercial-montage.md) |
| **5. 影视剧风电影预告片** | 预告片导演思维、冷开场钩子、体感压缩、心理加速闪切、Boom/Riser/静音断崖、字卡重锤与片名后彩蛋（影视飓风×大波浪范式） | [styles-movie-trailer.md](./references/styles-movie-trailer.md) |
| **通用声音设计、调色与字幕硬指标** | `-14 LUFS` 响度、BGM 闪避、4 层音效架构、配色组合、字幕安全区与断句铁律 | [audio-color-typography.md](./references/audio-color-typography.md) |

## 二、高审美红线（绝不触碰的“反面清单”）

做任何风格剪辑前，必须遵守以下底线：
1. **绝不堆砌廉价转场**：常规叙事中 **85%–90% 必须是干净硬切（Hard Cut）**；禁止每个切点加闪白、震动、旋转、万花筒等炫技转场。
2. **绝不盲剪**：动手剪辑前，必须先通过看片/抽帧理解画面内容，结合 Whisper 逐字稿或音频能量定位情绪与语义切点。
3. **绝不用土味花字与压脸排版**：禁用默认高饱和黄字粗黑边、五颜六色弹跳花字；字幕严禁压住人物眼睛/嘴唇或平台右下角 UI 遮挡区。
4. **绝不把停顿切死成“机关枪”**：去水词/去卡壳时，为自然语句保留 `0.15–0.3s` 呼吸气口，保留人味与情绪停顿。
5. **绝不让 BGM 盖过人声**：人声永远优先；有对白/旁白时 BGM 必须自动闪避至人声下方 `18–24 dB`。
6. **绝不破坏原素材**：始终输出分轨清晰、可二次精修的多轨草稿（主视频 / B-roll / 字幕 / BGM / 音效）。

## 三、标准三段式高审美剪辑工作流

### 第 1 步：定调与素材诊断
- 明确：**目标风格 + 平台画幅 + 目标时长 + 情绪曲线**。
- 若用户给了参考视频或旧草稿：先拉片量化其平均镜头时长（ASL）、字幕样式、转场克制度、调色基调；若是本地参考草稿，可直接用 `capcut make-preset` 提取样式预设。

### 第 2 步：纸面精剪（Paper Edit）—— 先赢下 70% 的叙事
在落盘剪映草稿之前，先输出一份带时间戳的**剪辑结构表**：
- **0–3s 钩子设计**（情绪钩子 / 视觉奇观 / 痛点悬念）
- **逐段画面与文案对位**（A-roll 主线、B-roll 切入点、J-Cut / L-Cut 声音提前或延后标注）
- **BGM 情绪节点与音效位**（进歌点、情绪爬升点、留白停顿点、收尾淡出点）

### 第 3 步：多轨落盘 + 视觉闭环自检
- 联动工具落地：
  - **新建明文草稿 / 字幕 / 切片 / 批量处理**：优先调用 `capcut-edit`（`capcut-cli`，加 `--jianying` 命名空间，写入前 `--dry-run` / `--check`，写入后 `capcut lint`）。
  - **操作本机剪映 11.x 已加密现有工程 / 原生预览导出**：调用官方 `jianying` MCP。
- **视觉自检**：检查字幕断句是否劈词、安全区是否被平台 UI 遮挡、黑边/比例是否统一、响度是否达标。
- **反哺进化**：当用户在剪映里手动精修完成后，可对修改前后的草稿做 `diff` 分析，把用户的隐性审美偏好沉淀回对应 `references/` 文档。

## 四、实时更新与持续进化协议（边用边学）

本技能是**活知识库**，在以下两种触发场景下自动/实时增量更新对应 `references/*.md` 并记录于 `references/learning-log.md`：
1. **实时触发（对话中学习）**：每当用户发来新参考视频要求拉片，或用户手动精修完剪映草稿并做 `diff` 复盘时，立即按下方 7 维拆解，将新提炼的节奏指标、字幕排版、调色公式、转场或混音技法**增量合并**进对应 `references/` 分册（保持精炼去重、不破坏反面红线），并登记到 `learning-log.md`。
2. **定时触发（每日热门视频学习自动化）**：按固定日程检索主流平台当下高赞电影感/爆款剪辑手法与最新视觉趋势（新字幕排版、新调色流派、新叙事结构、热门 BGM 节奏范式），去重提炼后增量更新对应分册，并记录学习日志。

### 7 维拉片拆解标准
1. **视频定位与情绪结构**（时长、起承转合时间节点）
2. **平均镜头时长（ASL）与节奏曲线**（快慢分布、钩子时长）
3. **剪辑衔接手法**（硬切比例、Match Cut、J/L-Cut、变速曲线）
4. **转场与动效克制度**（出现位置、频率与作用）
5. **字幕与标题排版系统**（字体、字号、配色、位置、断句字数、动画）
6. **调色基调与冷暖锚点**（阴影/高光色偏、饱和度、对比度）
7. **音乐与声音设计**（BGM 选曲气质、留白/停顿、Foley/SFX 层级、片尾收束方式）
