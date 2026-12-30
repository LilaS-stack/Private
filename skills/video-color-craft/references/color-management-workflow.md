# 色彩管理与基础调色工作流

> 涵盖 DaVinci Resolve 色彩管理（RCM / 双 CST）、标准固定节点树（Fixed Node Tree）与示波器定量读图基线（融合 Cullen Kelly、Darren Mostyn 与影视飓风工作流）。

## 一、色彩管理两条工业标准路线（二选一，严禁混用）

### 路线 A：DaVinci YRGB Color Managed（RCM，多机位/混剪首选）
1. **项目设置（Project Settings → Color Management）**：
   - `Color Science`：`DaVinci YRGB Color Managed`
   - 关闭 `Automatic color management`，`Color processing mode` 选 **`Custom`**，并勾选 **`Use Separate Color Space and Gamma`**。
   - `Timeline color space`：**`DaVinci Wide Gamut / DaVinci Intermediate`**（极大工作色域，防止高饱和灯牌与高光提前裁切）。
   - `Output color space`：**`Rec.709 / Gamma 2.4`**（SDR 标准暗房交付，或按平台需求选 Gamma 2.2）。
   - `Input DRT`：`None`；`Output DRT`：**`DaVinci`** 或 **`Luminance Mapping`**（提供平滑高光滚降）。
2. **Media Pool 机位指定**：选中同机位素材右键设定精确 `Input Color Space` 与 `Input Gamma`（如 Sony 区分 `S-Gamut3.Cine / S-Log3` 与 `S-Gamut3 / S-Log3`；iPhone 选 `Rec.2020 / Apple Log`）。

### 路线 B：手动双 CST 节点链（Cullen Kelly 工作流，节点透明可控）
- 项目保持 `DaVinci YRGB`（非托管），用两个 `Color Space Transform (CST)` 包裹全部调色工作区：
  `NR（降噪） → CST In (相机色域/Log → DaVinci Wide Gamut / DaVinci Intermediate) → [所有核心调色节点] → CST Out (DWG / DaVinci Intermediate → Rec.709 / Gamma 2.4)`
- **曝光与白平衡放置铁律**：在双 CST 链路中，主曝光（Offset / HDR Global）与白平衡统一放在**两枚 CST 之间（DWG 工作空间）**；若只用单枚 CST 直转 Rec.709，CST 前调整的是相机 Log 信号，CST 后仅做小幅显示端微调（Display Trim）。
- **绝对避坑（防双重转换 Double Transform）**：RCM 托管模式下严禁再加转换到 Rec.709 的 CST；且任何“相机 Log → Rec.709”技术还原 LUT 都不得叠在已启用 RCM 或完整 CST 链的工程上，否则画面会瞬间过曝死黑、色彩断层。

---

## 二、标准固定节点树（Fixed Node Tree，9 节点工业骨架）

使用固定节点树能让跨镜头复制调色（Copy Grade）与局部修改井井有条：
1. **`01 NR`**：时域/空域降噪（放在还原前或单独开启缓存，避免锐化与拉反差放大噪点）。
2. **`02 CST IN`**：输入色彩空间转换至 `DWG / Intermediate`（RCM 模式可省略）。
3. **`03 EXP`**：主曝光定调（优先用 `Offset` 或 `HDR Global` 整体平移曝光，定好画面中间灰重心）。
4. **`04 BAL`**：白平衡校准（在节点 Gamma 设为 `Linear` 下用 Gain 微调，或用色温/色调拉平中性灰）。
5. **`05 CON`**：反差与影调塑形（固定 S 曲线或 Lift/Gamma/Gain，保护高光滚降并托住暗部纹理）。
6. **`06 SAT / DENSITY`**：减色饱和度与色彩密度（用 `ColorSlice` 或 `HSV` 色彩空间仅调通道 2 饱和度，避免数码加法饱和度刺眼）。
7. **`07–08 LOOK / WIN`（并行节点组）**：局部塑光 Power Windows、暗角、色偏分离与肤色微调。
8. **`09 FILM FX`**：Halation 光晕、Bloom、颗粒（Film Grain）。
9. **`10 CST OUT / PRINT`**：输出转换至 `Rec.709 / Gamma 2.4`（若接 `Kodak 2383` Print LUT，此节点前输出需设为 `Rec.709 / Cineon Film Log`）。

---

## 三、示波器定量读图基线（Scopes Never Lie）

人眼会受环境光与屏幕适应性欺骗，调色全程必须以示波器客观信号为准（快捷键 `Ctrl/Cmd + Shift + W`）：

| 示波器 | 测量维度 | 健康读数基线与排查动作 |
| :--- | :--- | :--- |
| **Waveform（波形图）** | 从左到右对应画面的亮度分布（10-bit `0–1023` / `0–100 IRE`） | **暗部**：落在 `30–100`（`3–10 IRE`），压平触 `0` 即死黑丢细节；**亮部**：落在 `850–1000`（`85–95 IRE`），顶到 `1023` 平线即死白裁切。未还原 Log 波形缩在中间 1/3 属正常，先做空间转换再判曝光 |
| **RGB Parade（分量图）** | R / G / B 三通道独立亮度波形 | 找画面中灰/白色物体（灰墙、白衬衫、灰卡），调整至三通道波形等高；若仅暗部偏绿或亮部偏蓝，用 `Lift` 或 `Gain` 分区校正而非动全局色温 |
| **Vectorscope（矢量示波器）** | 圆心为无色灰，半径为饱和度，角度为色相 | 开启 **`Show Skin Tone Indicator`**（约 10:30 方向）；日常写实画面整体迹线应舒适落在中心至 50% 半径内，外圈贴框通常意味着过饱和溢出 |
| **Histogram（直方图）** | 全局像素亮度统计分布 | 适合快速对比多镜头曝光密度是否一致，以及判断高光裁切的面积占比 |
