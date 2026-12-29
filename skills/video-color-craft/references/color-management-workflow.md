# 色彩管理与基础调色工作流

> 标杆方法论：Cullen Kelly（节点式色彩管理与固定节点树）、Darren Mostyn（示波器读图与 15% 阴影波形）、DaVinci Wide Gamut (DWG) 标准工作流。

## 一、工作空间选择：DaVinci Wide Gamut (DWG) 核心管线

不要直接在相机窄色域或未管理的 Rec.709 下暴力拉曲线，所有风格化调色尽量在宽色域 Log 空间 **DaVinci Wide Gamut / DaVinci Intermediate** 中完成（保留高达 10,000 nits 高光余量，色轮与曲线对不同相机素材响应一致）。

### 方案 A：节点式色彩管理（Cullen Kelly 推荐，可控性最强）
比项目级 RCM 更直观、便于排错，且允许在 Input 之前或 Output 之后插入节点：
1. **Project Settings**：Color Science 设为 `DaVinci YRGB`（非自动管理），Timeline Color Space 设为 `DaVinci Wide Gamut / Intermediate`，Output 设为 `Rec.709 Gamma 2.4`（Mac 网页端交付可按需用 `Rec.709-A`），LUT 插值设为 `Tetrahedral`（四面体插值，色彩过渡远胜三线性）。
2. **按相机分组（Groups）→ Group Pre-Clip `IN` CST**：
   - 将同机位/同 Log 曲线素材编为一组（如 `Sony_SLog3`、`ARRI_LogC3`、`RED_IPP2`）。
   - 在 **Group Pre-Clip** 放第 1 个节点命名 `IN`，拖入 Color Space Transform：`Input = 相机实际色域与 Log 曲线` → `Output = DaVinci Wide Gamut / DaVinci Intermediate`。
   - **关键设置**：输入转换通常将 `Tone Mapping` 与 `Gamut Mapping` 设为 **`None`**（不提前压缩动态范围）。
3. **Timeline 层 `->709` Output CST**：
   - 在 **Timeline** 级末尾放输出 CST 节点，设置：`Input = DaVinci Wide Gamut / Intermediate` → `Output = Rec.709 / Gamma 2.4`。
   - **关键设置（防高光断层与溢色）**：`Tone Mapping Method = Luminance Mapping`，`Custom Max Input = 10,000 nits`，`Custom Max Output = 100 nits`；`Gamut Mapping = Saturation Compression`；勾选 `Apply Forward OOTF`。

### 方案 B：项目级自动管理（DaVinci YRGB Color Managed / RCM）
适合快速交付且无需在 CST 外部挂插件的工程：`Color science = DaVinci YRGB Color Managed` → 取消勾选 Automatic → 模式选 `DaVinci Wide Gamut` → Output 选 `Rec.709 Gamma 2.4`，然后在媒体池右键素材逐一确认 `Input Color Space` 映射准确。

---

## 二、混剪素材与特殊格式避坑铁律

1. **严防二次转换（Double-Transform）**：如果时间线上混入了**已是 Rec.709 的素材**（如屏幕录屏、普通手机直出、已套官方还原 LUT 的素材），绝不能裸跑直接进 Timeline 的 `DWG -> 709` 节点，否则画面会高反差死黑、高光爆白过饱和。
   - **正确解法**：把这类素材单独编入 `Rec709_Group`，在 Group Pre-Clip 加反向 CST：`Input = Rec.709 / Gamma 2.4（或 2.2 / Rec.709-A）` → `Output = DaVinci Wide Gamut / Intermediate`；开启 `Luminance Mapping`，`Custom Max Output = 2000 nits`，微调 `Custom Max Input`（约 `100–120 nits`）温和拉回少许高光细节，再进入统一的创意 Look。
2. **RAW 素材（RED / BRAW）**：节点式管理下需先在 `Project Settings -> Camera Raw` 设定正确解码色域（如 RED 选 `IPP2 / REDWideGamutRGB / Log3G10` 并勾选 `Use Camera Metadata` 的 ISO 与 Color Temp），再在 Group Pre-Clip 用 CST 映射进 DWG（关闭 Tone Mapping 与 Inverse OOTF）。

---

## 三、专业标准固定节点树（Fixed Node Tree）

每条 Clip 保持固定结构，方便跨镜头批量复制与定位修改（信号从左到右流动）：

| 层级 | 节点序号与命名 | 核心职责与操作建议 |
| :--- | :--- | :--- |
| **Pre-Clip** | `IN` CST +（可选降噪 NR） | 降噪永远放在最前端（未调色前干净原片上）；随后做相机空间 → DWG 转换 |
| **Clip 层** | `01 Exposure`（曝光） | 优先用 **HDR Global Wheel** 或 **Offset** 整体校准曝光（在宽色域 Log 下比 Lift/Gamma/Gain 更线性自然） |
| **Clip 层** | `02 Contrast`（反差与灰点） | 用 Contrast + Pivot 定主体明暗反差，先拉开动态范围再调色 |
| **Clip 层** | `03 Balance`（白平衡） | 用 Offset / Temp & Tint 或 Printer Lights 对齐中性灰与白平衡 |
| **Clip 层** | `04 Density / Sat`（色彩密度） | 用 **ColorSlice** 或 **HSV 饱和度**做减色饱和，增强色彩厚度而不发飘 |
| **Clip 层** | `05 Secondaries / Windows` | 并行或串行放置 Power Window 局部塑光、天空压暗、HSL/Color Warper 分区微调 |
| **Timeline 层** | `06 Look / PFE` | 全片统一审美风格（冷暖分离曲线、Split Tone、DWG 风格 LUT），模拟统一洗印效果 |
| **Timeline 层** | `07 ->709` Output CST | DWG 映射回目标显示空间 `Rec.709 Gamma 2.4` |
| **Timeline 层** | `08 Grain & Trim` | **Film Grain 胶片颗粒放在输出 CST 之后**（避免高光/暗部颗粒被输出曲线压碎）；末节点留作微调与合法范围校验 |

---

## 四、示波器实战读图标准（Darren Mostyn 工作法）

不要盲目凭“疲劳的眼睛”和未校色屏幕调色，把示波器调暗至不抢画面视觉，重点盯以下 4 项读数：
1. **False Color（伪色定人像曝光）**：参考 Flanders 伪色标准，将人物**面部主体曝光稳定在 `35–50 IRE`** 区间，**肤色高光点控制在 `55–65 IRE`**（过 70 IRE 易油腻失真）。
2. **底部 15% 阴影 RGB 波形（Shadow Parade）**：将 RGB Parade 局部放大盯住最底部 `0–15%` 区域——校黑位时让 R/G/B 三条线底端齐平接触 `0` 线以上少许（不死黑裁切）；给阴影加冷青时，精准观察到 B/G 略高于 R 即可，避免暗部脏绿或死黑。
3. **Waveform 亮度分布**：检查高光是否顶穿 `100 IRE`（保留 90–95 IRE 柔顺滚降，雪地/天空尤其不能顶平一条直线）。
4. **Vectorscope 矢量示波器**：检查画面整体色偏方向与肤色线相对位置（见 `skin-tone-and-lighting.md`）；若使用双菱形图（TwinPeaks），纯白/中性灰应呈笔直垂直中轴线，偏移即代表白平衡倾斜。

