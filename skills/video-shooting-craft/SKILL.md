---
name: video-shooting-craft
description: >-
  Director and cinematography skill synthesizing mainstream viral and
  high-aesthetic video shooting techniques across cinematic travel micro-films,
  premium talking-head/knowledge videos, healing lifestyle/ASMR aesthetics, and
  high-energy commercial/montage pieces. Use when the user asks how to shoot a
  video, requests a shot list / storyboard / camera movement / lighting /
  framing plan, or sends a reference video to dissect its shooting and
  directing techniques (拍摄手法、分镜脚本、机位、运镜、布光、构图、拉片分析拍摄).
---

# 热门视频拍摄与导演手法技能（`video-shooting-craft`）

本技能融合了当下主流高审美视频（电影感旅行微电影、高级口播/知识博主、治愈系生活美学、高燃商业混剪）的拍摄与导演方法论，用于在**前期策划、现场拍摄清单（Shot List）设计与参考片拉片拆解**中提供专业级指导。

## 一、风格路由（按需求按需读取 `references/`）

先判断用户要拍的视频类型（或参考视频风格），再读取对应参考手册，**不要一次全读**：

| 风格大类 | 代表调性 / 常见平台 | 参考手册 |
| :--- | :--- | :--- |
| **1. 电影感旅行微电影 / 氛围散文 Vlog** | 2.39:1 宽银幕、冷暖锚点、大留白、慢镜情绪（如 Zyuee/影视飓风旅拍风） | [styles-cinematic-vlog.md](./references/styles-cinematic-vlog.md) |
| **2. 高级口播 / 知识干货 / 人物访谈** | 双机位景深、实用光层次、克制演示 B-roll（如高质量知识/科技博主风） | [styles-talking-head.md](./references/styles-talking-head.md) |
| **3. 治愈系生活美学 / 美食 / 日常 ASMR** | 自然侧逆光、微距材质、三镜头动作衔接、极简留白（小红书/B站高赞风） | [styles-lifestyle-aesthetics.md](./references/styles-lifestyle-aesthetics.md) |
| **4. 高燃踩点 / 产品商业片 / 视觉转场** | 预拍遮挡/匹配转场、升格慢动作、低机位速度感、轮廓高反差光 | [styles-commercial-montage.md](./references/styles-commercial-montage.md) |
| **通用镜头语言与实拍参数速查** | 景别情绪表、8 大运镜语法、自然光时段、帧率/180°快门基线 | [camera-lighting-cheatsheet.md](./references/camera-lighting-cheatsheet.md) |

## 二、跨风格通用的“高审美拍摄 6 条铁律”

无论哪种热门风格，好片子在开机前就决定了 70% 的上限：

1. **先定画幅与视觉锚点，再开机**：拍摄前确定最终成片画幅（`2.39:1` 电影感 / `16:9` 横屏叙事 / `9:16` 竖屏沉浸），构图时留出**标题与字幕安全区**；给画面设定清晰的主色调 + 1 个视觉对比锚点（如服装/灯光/道具）。
2. **景别成组拍，拒绝单一机位拍到底**：每个场景至少覆盖 **EWS/WS（交代环境）+ MS（交代行为）+ CU/ECU（捕捉情绪与质感）** 三种景别，给后期剪辑留足节奏和情绪反差。
3. **镜头有“起幅—过程—落幅”**：运镜前后各稳住 **1.5–2 秒**，避免一开机就晃动、动作刚结束就按停，否则后期没法下刀。
4. **为后期转场与声音留余量（拍给剪辑看）**：
   - 想做流畅剪辑，现场就要拍好**动作衔接点**（进出画、开关门、转身、视线引导）和 **Match Cut 同构图镜头**。
   - 每个场景额外录 **5–10 秒纯环境底噪（Room Tone）**，让后期 J-Cut/L-Cut 声画衔接丝滑不跳音。
5. **光线优先于设备**：优先用**侧逆光 / 窗光 / 蓝调时刻 / 黄金时刻**制造明暗立体感，坚决避开正午顶光和惨白平光；室内善用**实用光（Practical Lights：台灯、篝火、灯串、屏幕光）**拉开前景与背景层次。
6. **克制运镜**：**“固定机位把构图做绝”永远胜过“毫无目的的乱晃”**。只有当镜头运动能服务情绪推进、揭示空间或跟随主体动作时，才使用推/拉/摇/移/跟。

## 三、标准输出物：可执行拍摄脚本（Shot List）

当用户让策划拍摄方案时，必须输出可直接拿去现场执行的表格，包含：
- **镜号 & 所属段落**（钩子 / 铺垫 / 展开 / 高潮 / 收尾）
- **景别 & 机位构图**（如：右侧三分线中近景、左侧大留白；低机位对称超远景）
- **运镜与时长建议**（如：三脚架固定 5s / 极缓前推 4s / 60fps 升格）
- **光线与色调锚点**（如：蓝调时刻冷青环境 + 前景暖橘篝火）
- **主体动作 / 台词提示**
- **必补 B-roll & 同期环境音清单**

## 四、实时更新与持续进化协议（边用边学）

本技能是**活知识库**，在以下两种触发场景下自动/实时增量更新对应 `references/*.md` 并记录于 `references/learning-log.md`：
1. **实时触发（对话中学习）**：每当用户发来新参考视频链接/本地样片，或完成一次实拍复盘时，按下方 6 维拆解，将新发现的可复用构图、运镜、布光或设备参数技法**直接提炼写入**对应的风格手册（去重、不堆流水账、不破坏已有核心铁律），并在 `learning-log.md` 留痕。
2. **定时触发（每日热门视频学习自动化）**：按固定日程检索当下热门高审美视频与拍摄拉片分析，提炼当季最新流行构图/机位/光影趋势，增量更新至 `references/` 并记录日期、来源与新增技法摘要。

### 6 维拉片拆解标准
1. **画幅与构图法则**（留白比例、前景遮挡、人景尺度比）
2. **景别组合规律**（近/中/远景的切换比例与情绪对应）
3. **机位高度与运镜语法**（固定 vs 手持 vs 稳定器，运动方向）
4. **用光与色彩设计**（光源方向、色温冷暖对比、视觉锚点设计）
5. **预埋剪辑设计**（是否有预拍的 Match Cut、遮挡转场、视线衔接）
6. **实拍可执行复刻要点**（普通设备/手机如何低成本还原 80% 以上质感）
