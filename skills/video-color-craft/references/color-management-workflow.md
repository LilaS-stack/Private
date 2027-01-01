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

---

## 四、节点级物理光学校准与反差工具避坑（Cullen Kelly 进阶法则）

1. **`Linear Gamma` 节点内用 `Gain` 做物理白平衡**：
   - 右键 `04 BAL` 节点选择 **`Gamma → Linear`**（并将 `Luma Mix` 归零），再用 **`Gain` 色轮**调整偏色——数学上等同于真实相机传感器/物理光照的乘法倍率，既均匀贯穿亮暗部又**不污染纯黑底噪**；搭配 `HDR Global` 曝光可按 Stops 档位精度直观推拉（Gain `2.0 = +1 stop`，`0.5 = -1 stop`）。
   - **单一职责铁律（One Idea, One Node）**：每枚节点只做一件事（`Prime` 曝光 / `Balance` 白平衡 / `Contrast` 反差 / `Sat` 密度），方便按 `Option/Alt + D` 随时单步开关复核。
2. **为什么优先用 `Contrast + Pivot` 而非反复拉 `Lift/Gamma/Gain`**：
   - `Lift / Gamma / Gain` 三轮的作用亮度区间高度重叠，反复微调会互相打架；且把 `Lift` 往负值拉会产生 `Sub-zero` 负信号，直接破坏下游 `HSV` 饱和度计算。
   - **更可控的反差做法**：优先使用 `Contrast / Pivot`（以 `Pivot` 锚定中间灰支点，仅改变斜率而不拉偏移位），或配合自定义曲线加双锚点锁定不受影响区。

---

## 五、高饱和霓虹与超色域溢色救片（Gamut Mapping 饱和度压缩）

- **痛点**：拍摄霓虹灯牌、车尾灯、舞台 LED 或高饱和红/蓝服饰时，即使波形图未过曝，映射到 `Rec.709` 窄色域时仍会被挤成失去纹理的死红/死蓝塑料色块（Out-of-Gamut Clipping）。
- **严禁直接全局降饱和度硬压**（会把正常灰墙与肤色一起洗灰），也不建议在 Camera Raw 层暴力开启全局压缩（会永久丢掉可被胶片 LUT 还原的色域信息）。
- **标准解法（在最终 `Output CST` 内或输出前加 `Gamut Mapping` OFX）**：
  - 若使用独立 `Gamut Mapping` 节点：`Tone Mapping Method` 设为 `None`。
  - `Gamut Mapping Method` 选择 **`Saturation Compression（饱和度压缩）`**。
  - **`Saturation Knee` 设为 `0.80–0.90`**（仅针对最后 10%–20% 即将溢出的高饱和边缘启动压缩，保留正常区域色彩厚度）；**`Saturation Max` 保持 `1.0`**，并在矢量示波器确认外圈迹线退回安全靶框内而不至于变成惨白。
  - 必要时在自定义曲线打开 **`Soft Clip`**，让溢色单通道边缘平滑滚降而非生硬断层。

---

## 六、跨端交付与 Mac QuickTime Gamma Shift（`1-1-1` vs `1-2-1`）避坑指南

- **为什么 Mac 上导出的片子发灰、不饱和（Gamma Shift 本质）**：
  - 达芬奇以广电标准 `Rec.709 / Gamma 2.4` 导出时，文件写入的 NCLC 元数据标签为 **`1-2-1`**（色域=1, 传输函数=2 即 2.4, 矩阵=1）。
  - macOS 的 QuickTime / ColorSync 针对桌面网络视频普遍期望 **`1-1-1`**（`Rec.709 Scene`）标签并以接近 `~1.961` 伽马显示，遇到 `1-2-1` 或按不同伽马解释时，画面在 Mac 播放器里就会显得对比度偏低、发灰发平；但上传至 YouTube/B站或用 VLC 播放时（网页端通常统一重标为 `1-1-1` 或按标准解码），又显得对比度变高。
- **跨端一致性实操规范（绝不破坏节点树色彩准确性）**：
  1. **严禁为了迎合 QuickTime 而把整个托管工程输出强行改成 `Rec.709-A`**：在 RCM 或专业交付中把像素烘焙成 `1.961` 伽马，会导致 Windows 电脑、电视和安卓手机看片时暗部死黑、对比过重。
  2. **Mac 调色师正确预览姿势**：在 DaVinci Resolve 偏好设置开启 **`Use Mac Display Color Profiles`**，若工程主要面向苹果生态/网络分发且使用新版本 `Rec.709 (Scene)` 预设，可勾选 **`Viewers match QuickTime player`** 让监视器与系统播放器对齐。
  3. **交付页面（Deliver）标签校准**：面向 B站/YouTube/抖音等全网交付时，保持内部管线在 `DWG → Rec.709 Gamma 2.4`（暗房）或 `Gamma 2.2`（明亮网页桌面端）完成调色；若客户用 QuickTime 审片，可在 Deliver 面板高级设置将 `Color Space Tag / Gamma Tag` 手动设为 **`Rec.709 / Rec.709`**（写入 **`1-1-1`** 标签），并最终以 **手机原生屏 + 网页端** 抽检作为验收标准。

