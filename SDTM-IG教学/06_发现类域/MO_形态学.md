---
title: MO 形态学（Morphology，v3.4 正式退役）
tags:
  - SDTM
  - SDTMIG34
  - 发现类
  - MO
  - 已退役
  - 迁移指南
category: 发现类域
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
created: 2026-12-06
updated: 2026-12-20
related:
  - "[[00_SDTM教程总索引]]"
  - "[[CV_心血管系统发现]]"
  - "[[MK_肌肉骨骼系统发现]]"
  - "[[NV_神经系统发现]]"
  - "[[OE_眼科检查]]"
  - "[[RE_呼吸系统发现]]"
  - "[[RP_生殖系统发现]]"
  - "[[UR_泌尿系统发现]]"
  - "[[TU_肿瘤识别]]"
  - "[[TR_肿瘤结果]]"
  - "[[PR_操作与程序]]"
  - "[[SC_受试者特征]]"
  - "[[SUPP_补充限定]]"
  - "[[RELREC_记录关系]]"
  - "[[09_DefineXML与Pinnacle21]]"
  - "[[10_版本差异_v3.3与v3.4]]"
---

# MO 形态学（Morphology，v3.4 正式退役）

> IG 对照　[IG 第 285 页](../../SDTMIG_v3.4.pdf#page=285)、[IG 第 452 页](../../SDTMIG_v3.4.pdf#page=452) · [来源索引](../../SDTMIG_v3.4_来源索引.md)

> [!CAUTION] Decommissioned — SDTMIG v3.4 严禁提交 `mo.xpt`！
> - `MO`（Morphology）已在 **SDTMIG v3.4 Section 6.3.6（PDF p.285）与 Appendix E（PDF p.452）** 中**正式退役（decommissioned）**，**不在 v3.4 合法数据集清单中**。
> - **没有 `MO_Variables_IG34.csv`**：为防止误建退役域，本教程 Spec 模板库**故意不提供** `MO` 的 v3.4 变量 CSV。新项目必须直接采用对应的身体系统发现域（`CV` / `MK` / `NV` / `OE` / `RE` / `RP` / `UR`）或自定义身体系统域。
> - 本篇唯一用途：**① 说明官方退役理由与过渡期兼容规则；② 提供“MO → 7 大身体系统域”完整迁移映射表（含目标域变量坑点）；③ 辅助读懂 v3.2/v3.3 历史数据与撰写 cSDRG 迁移说明。**

分类：发现类域（**v3.4 已退役**） ｜ 总索引：[[00_SDTM教程总索引]] ｜ 承接域：[[CV_心血管系统发现]]、[[MK_肌肉骨骼系统发现]]、[[NV_神经系统发现]]、[[OE_眼科检查]]、[[RE_呼吸系统发现]]、[[RP_生殖系统发现]]、[[UR_泌尿系统发现]]

---

## 1. 生命周期与官方退役理由（PDF p.285 & p.452）

### 1.1 版本演进时间轴

| SDTMIG 版本 | `MO` 状态 | 允许的建模策略 |
|---|---|---|
| v3.2 | **引入** | 曾计划将“形态学（`MO`）”与“生理学（身体系统域）”分域存储 |
| v3.3 | **过渡共存** | `MO` 与身体系统域同时存在，形态学结果**可二选一**；`MOTESTCD`/`MOTEST` 官方 CT 已移除 |
| **v3.4** | **正式退役（Decommissioned）** | **严禁提交 `mo.xpt`！** 全部非肿瘤形态学结果必须迁入对应的身体系统发现域（`CV`/`MK`/`NV`/`OE`/`RE`/`RP`/`UR`）或自定义身体系统域 |

### 1.2 官方退役理由（逐义翻译自 Appendix E p.452 / Section 6.3.6 p.285）

> *When the Morphology domain was introduced in SDTMIG v3.2, the SDS Team planned to represent morphology and physiology findings in separate domains: morphology findings in the MO domain and physiology findings in separate domains by body systems. Since then, the team found that separating morphology and physiology findings was more difficult than anticipated and provided little added value. This led to the decision to expand the body system-based domains to cover both morphology and physiology findings and to deprecate MO in SDTMIG v3.4.*

用大白话讲，核心原因只有两条：
1. **“形态”和“生理/功能”在真实临床数据中很难切干净**：例如心脏超声一次检查同时产出血流射血分数（生理）和室壁厚度（形态），硬拆到两个域既增加建模与审阅成本，又割裂上下文。
2. **拆分几乎没有额外价值**：把各身体系统域扩展成“同时装生理 + 形态”更加自然直观，也能让审阅者在同一器官域内一次看全该系统的结构与功能信息。

### 1.3 过渡期兼容规则（v3.2 / v3.3 旧项目）

- 对于**采用同时包含 `MO` 和身体系统域的旧版 SDTMIG（如 v3.2 / v3.3）**准备的数据：形态学发现可以放在 `MO`，**也可以**放在对应的身体系统生理/形态域（同一研究内建议保持一致，避免一半放 `MO`、一半放身体系统域）。
- 如果旧项目或 v3.4 项目需要表示**标准 IG 尚未收录的解剖系统**（如消化系统、内分泌系统、肝脏等），**允许使用自定义身体系统域（custom body system-based domain）**，而不是退回 `MO`。

---

## 2. 核心：MO → 7 大身体系统域完整迁移映射表

**迁移铁律：按“解剖部位 / 身体系统”决定去向，绝不按“检查方法（CT/MRI/超声）”决定去向！**

| 原 `MO` 典型内容 / 解剖部位 | v3.4 目标域 | 数据集文件 | 官方变量数 & 关键差异提示（防直接改前缀踩坑！） |
|---|---|---|---|
| 心脏瓣膜/腔室尺寸、室壁厚度、血管内径、斑块形态、病变血管数（`NUMDVSL`） | [[CV_心血管系统发现]] | `cv.xpt` | **42 变量**（含 `CVLOC`/`CVLAT`/`CVDIR`/`CVMETHOD` 与 `CVPOS`；无 `FOCID`；`CVLOBXFL`=`Exp`） |
| 骨骼密度/几何尺寸、关节间隙宽度、软骨厚度、骨折形态学定量 | [[MK_肌肉骨骼系统发现]] | `mk.xpt` | **42 变量**（含 `MKLOC`/`MKLAT`/`MKDIR`/`MKMETHOD` 与 `MKPOS`；官方 Keys 含 `MKLOC`/`MKLAT`；`MKLOBXFL`=`Exp`） |
| 全脑体积、左右海马体积、脑室体积、皮层厚度、白质病变体积、脑 MRI 判读 | [[NV_神经系统发现]] | `nv.xpt` | **42 变量**（★ 有 `FOCID`，**无 `NVPOS`**；**`NVLOBXFL` 为 `Perm`**；官方 Keys 含 `NVTPTNUM`/`NVLOC`） |
| 视网膜厚度（OCT）、视盘形态、角膜地形/厚度、眼轴长度、眼底影像判读 | [[OE_眼科检查]] | `oe.xpt` | **52 变量**（专有眼科结构，注意 `OD`/`OS`/`OU` 与 `OELAT` 及 `FOCID` 配合） |
| 肺结节外形态测量（非肿瘤追踪）、气管/支气管内径、胸腔/肺容积影像测量 | [[RE_呼吸系统发现]] | `re.xpt` | **47 变量**（显式含 `SPDEVID` 等肺功能与影像相关列；按 `RETESTCD` 对齐） |
| 子宫大小、子宫内膜厚度、卵巢体积、睾丸体积等生殖器官形态学测量 | [[RP_生殖系统发现]] | `rp.xpt` | **36 变量**（★ 高危坑点：**不含 `RPLOC`、`RPLAT`、`RPMETHOD`、`RPSPEC`**！不得直接把 `MOLOC`/`MOLAT`/`MOMETHOD` 改前缀搬入） |
| 肾脏长/宽/体积、肾动脉/静脉数量、肾血肿/手术损伤标志、膀胱壁厚度 | [[UR_泌尿系统发现]] | `ur.xpt` | **43 变量**（含 `URLOC`/`URLAT`/`URDIR`/`URMETHOD`；**不含 `URSPEC`/`URSPCUFL`**；官方 Keys 含 `URLOC`/`URLAT`/`URDIR`） |
| **其他未覆盖系统**（如肝脏、脾脏、胰腺、胃肠道、甲状腺等非肿瘤形态测量） | **自定义身体系统域** | 所选两字符域码的小写文件名，扩展名 `.xpt` | 先查适用标准与 TAUG。自定义域按 §2.6 选取 DOMAIN 码表未占用的两字符代码，排除 AD、AX、AP、SQ、SA。X、Y、Z 开头仅是部分团队的惯例。按 §6.3.7.1 建模并记录在 Define-XML 与 cSDRG。 |
| **主要研究对象为肿瘤/病灶**（需识别并在随访中追踪大小变化） | [[TU_肿瘤识别]] / [[TR_肿瘤结果]] | `tu.xpt` / `tr.xpt` | **绝对禁止**因 `MO` 退役把靶/非靶肿瘤病灶塞进身体系统域 |
| 检查操作本身（CT/MRI/超声/内镜执行时间与状态） | [[PR_操作与程序]] | `pr.xpt` | 与目标身体系统域通过 `--LNKID` ↔ `PRLNKID` 或 `RELREC` 关联 |
| 受试者固有特征（如眼色、先天标记等旧版遗留） | [[SC_受试者特征]]（或对应系统域） | `sc.xpt` | 保持全研究唯一落点，**不要在两处重复提交** |

> [!tip] 零基础口诀：迁移 3 步检查法
> 1. **先问是不是肿瘤追踪**：是 → `TU`/`TR`；否 → 第 2 步。
> 2. **再看是哪个器官/系统**：对照上表进 `CV`/`MK`/`NV`/`OE`/`RE`/`RP`/`UR`；IG 3.4 没覆盖 → 建合规自定义身体系统域。
> 3. **最后核对目标域变量表**：绝对不能做简单的 `MO* → XX*` 批量改名（尤其 `RP` 无 `--LOC`/`--LAT`/`--METHOD`，`NV` 无 `--POS`）。

---

## 3. 历史 MO 变量映射对照骨架（仅供旧项目迁出参考）

> [!note] 仅用于读取 v3.3 历史数据
> 以下为 v3.3 历史 `MO` 常用变量向 v3.4 目标身体系统域迁移时的**通用对照规则**（完整历史 44 变量仅在旧版 IG v3.3 中定义，本文不再充当 v3.4 规范表）。

| 旧版 `MO` 变量（v3.3） | 迁移后目标变量（`--` 替换为目标域缩写） | 迁移注意事项 |
|---|---|---|
| `STUDYID`, `USUBJID` | `STUDYID`, `USUBJID` | 原样保留，确保存在于 `DM` |
| `DOMAIN` (`"MO"`) | `DOMAIN` (`"CV"`/`"MK"`/`"NV"`/`"OE"`/`"RE"`/`"RP"`/`"UR"` 等) | 拆域后必须按目标域重写 |
| `MOSEQ` | `--SEQ` | 按目标域重新受试者内排序编号，保证唯一 |
| `MOGRPID`, `MOREFID`, `MOSPID`, `MOLNKID` | `--GRPID`, `--REFID`, `--SPID`, `--LNKID` | 核对目标域是否包含对应变量；关联 `PR`/`DU` 的 `RELREC` 须同步更新 `RDOMAIN`/`IDVAR` |
| `MOTESTCD`, `MOTEST` | `--TESTCD`, `--TEST` | ★ **重做 CT 映射！** 旧 `MO` 无官方 CT，迁移时须优先对齐目标域专属 CT（如 `UR` 的 `(URNSTSCD)`/`(URNSTS)`），自定义扩展词在 Define-XML 声明 |
| `MOCAT`, `MOSCAT` | `--CAT`, `--SCAT` | 核对目标域规范表 CT 标注 |
| `MOORRES`, `MOORRESU`, `MOSTRESC`, `MOSTRESN`, `MOSTRESU` | `--ORRES`, `--ORRESU`, `--STRESC`, `--STRESN`, `--STRESU` | 数值型同时入 `--STRESN`；定性判读（如 `NORMAL`）仅到 `--STRESC` |
| `MOSTAT`, `MOREASND` | `--STAT`, `--REASND` | 未做记录保留 `NOT DONE` + 原因 |
| `MOLOC`, `MOLAT`, `MODIR`, `MOMETHOD` | `--LOC`, `--LAT`, `--DIR`, `--METHOD` | ★ **先查目标域表！** `CV`/`MK`/`NV`/`UR` 支持；**`RP`（36 列）不含 `--LOC`/`--LAT`/`--METHOD`**，须压入 `RPTESTCD`/`RPCAT` 或存 `SUPPRP` |
| `MOPOS` | `--POS` | `CV`/`MK` 支持；`NV`/`UR`/`RP` 无 `--POS`（需评估是否改放 `SUPP--`） |
| `MOPORTOT`, `MOANMETH`, `MOXFN`, `MONAM` | 核对目标域规范表 / `SUPP--` | 多数身体系统域标准表不直接列出这 4 列，若非必需或属扩展信息须放入 `SUPP--`（`MOXFN` 文件路径切勿塞进 `--REFID`！） |
| `MOLOBXFL`, `MOBLFL`, `MODRVFL`, `MOEVAL` | `--LOBXFL`, `--BLFL`, `--DRVFL`, `--EVAL` | 注意 `NV.NVLOBXFL` 与 `RP.RPLOBXFL` 为 `Perm`（`CV`/`MK`/`OE`/`RE`/`UR` 为 `Exp`）；`MOEVAL` 可按需配合目标域 `--EVALID` |
| `VISITNUM`, `VISIT`, `VISITDY`, `TAETORD`, `EPOCH`, `MODTC`, `MODY`, `MOTPT*`, `MOELTM`, `MORFTDTC` | 同名或 `--DTC`, `--DY`, `--TPT*`, `--ELTM`, `--RFTDTC` | 按目标域时间列规范核对，重新校验 `--DY` 无第 0 天 |

### 3.1 历史示例怎么迁？（脑部 MRI 形态测量：v3.3 `MO` → v3.4 `NV`）

旧版 v3.3 常见把脑部 MRI 的 `INTP`（Interpretation）及 `VOLUME`（全脑、左/右海马、脑室体积）放在 `MO`（5 行）。迁至 v3.4 后应**全部移入 [[NV_神经系统发现]]（`nv.xpt`）**：

| 迁移前（v3.3 `MO`，严禁在 v3.4 提交） | 迁移后（v3.4 `NV` 对应写法） |
|---|---|
| `DOMAIN="MO"`, `MOREFID="IMG-0001"` | `DOMAIN="NV"`, `NVREFID="IMG-0001"` |
| `MOTESTCD="VOLUME"`, `MOORRES="2725"`, `MOORRESU="mL"` | `NVTESTCD="VOLUME"`（按当期 `NVTESTCD` CT 核对）, `NVORRES="2725"`, `NVORRESU="mL"`, `NVSTRESC="2725"`, `NVSTRESN=2725`, `NVSTRESU="mL"` |
| `MOLOC="HIPPOCAMPUS"`, `MOLAT="LEFT"` | `NVLOC="HIPPOCAMPUS"`（纳入 `NV` 官方 Keys！）, `NVLAT="LEFT"` |
| `MOMETHOD="MRI"`, `MODTC="2024-02-25"`, `MODY=-5` | `NVMETHOD="MRI"`, `NVDTC="2024-02-25"`, `NVDY=-5` |
| `MOSEQ=3` | 按 `NV` 官方 Keys 重排生成唯一 `NVSEQ` |

---

## 4. cSDRG 退役说明 / 迁移映射模板

若项目从旧版 v3.3 升级至 v3.4，或监管/申办方历史方案 CRF 仍标有 `MO` 注释（aCRF 沿用旧模板），建议在 **cSDRG** 中写入如下说明（按实际涉及域删改）：

> **Decommissioning of Morphology (`MO`) Domain in SDTMIG v3.4**
> 1. **Regulatory Basis**: Per SDTMIG v3.4 Section 6.3.6 and Appendix E, the `MO` (Morphology) domain has been formally decommissioned and is not submitted (`mo.xpt` is excluded from this submission package and Define-XML).
> 2. **Target Domain Mapping**: Non-oncology morphology findings collected in this study have been mapped to the corresponding body system-based physiology/morphology findings domains based on anatomical location (and to `TU`/`TR` where lesions/tumors were tracked for response evaluation), as summarized below:
>    - Brain/spinal cord MRI morphometry → `NV` (`nv.xpt`)
>    - Renal/urinary tract imaging dimensions and vessel counts → `UR` (`ur.xpt`)
>    - [Cardiovascular / Musculoskeletal / Ophthalmic / Respiratory / Reproductive findings → `CV` / `MK` / `OE` / `RE` / `RP`]
>    - [Organ/system not covered by standard SDTMIG v3.4 domains → Custom domain `XX` (`xx.xpt`), structured per Section 6.3.7.1]
> 3. **Legacy Consistency & Traceability**: Controlled terminology, domain keys, and variable names were updated to match each target domain's SDTMIG v3.4 specification (e.g., `MO*` variables were not mechanically renamed where target domains differ, such as `RP`). Related `RELREC` and `SUPP--` entries were updated accordingly.

---

## 5. Pinnacle 21 核查防踩坑清单

| # | 风险点 / 常见错误 | Pinnacle 21（SDTMIG v3.4）后果 | 防避措施 |
|---|---|---|---|
| 1 | 仍生成并提交 `mo.xpt` 或在 `define.xml` 保留 `MO` | **Error / Reject 级风险**：Domain `MO` 不在 SDTMIG v3.4 标准域清单中 | 删除 `mo.xpt` 及 Define-XML 中的 `MO` 定义，全部迁入身体系统域 |
| 2 | 误把 `MO` 拆迁后仍遗留重复数据 | 同一检查在两个域同时出现，触发交叉核查与审阅质疑 | 核对迁移盘点表，确保“一源一去向”，旧程序/旧数据集隔离归档 |
| 3 | 对 `RP` 直接改前缀产生 `RPLOC`/`RPLAT`/`RPMETHOD` | Unexpected variable in `RP` | 迁入目标域前**必须逐列核对目标域 v3.4 变量表** |
| 4 | 直接把自定义 `MOTESTCD` 塞入目标域却未对 CT | CT / Codelist 校验报错 | 先映射目标域官方 CT；确无标准词再按可扩展原则在 Define-XML 声明 |
| 5 | 遇 IG 未覆盖器官（如肝脏）强行退回 `MO` | 非法域报错 | 按 IG 3.4 Section 2.6 创建合规自定义身体系统域（并查 CDISC 缩写表），不得退回 `MO` |
| 6 | 把 `MOXFN`（文件路径）机械映射进目标域 `--REFID` | 语义错误 / 审阅质询 | `--REFID` 仅存 UUID 或业务标识；文件路径如确需保留请走 `SUPP--` 或按审阅指南处理 |
| 7 | 忘记更新 `RELREC` 与 `SUPP--` 的 `RDOMAIN` / `IDVAR` | 孤链 / 无法关联父记录 | 迁移后同步重生成 `RELREC`（`RDOMAIN`/`IDVAR`/`IDVARVAL`）与 `SUPP--` |
| 8 | 将主要兴趣的肿瘤病灶测量塞入 `CV`/`UR`/`RE` 等域 | 建模错误 / 无法对接 ADaM 疗效分析 | 肿瘤识别与追踪必须走 [[TU_肿瘤识别]] / [[TR_肿瘤结果]] |

---

## 6. 原文页码速查（`SDTMIG_v3.4.pdf`）

| 内容模块 | PDF 页码 | 章节 |
|---|---|---|
| `MO` 正式退役声明与原因（Domain Decommissioning Update） | p.285 | Section 6.3.6 |
| 身体系统形态/生理域整合总说明 | p.285 | Section 6.3.7 |
| 身体系统域通用模板（自定义域可参照） | p.285–286 | Section 6.3.7.1 |
| 7 大标准身体系统域规范 | p.286–315 | Section 6.3.7.2–6.3.7.8（`CV`/`MK`/`NV`/`OE`/`RP`/`RE`/`UR`） |
| `MO` 从 `Section 3.2.1` 移除说明与退役附录全文 | p.452–453 | Appendix E |

---

## 7. 进阶自测题（6 题，点击展开答案）

<details>
<summary><b>Q1.</b> SDTMIG v3.4 项目中是否允许提交 `mo.xpt`？本教程为什么不提供 `MO_Variables_IG34.csv`？</summary>

**严禁提交 `mo.xpt`。** `MO` 在 SDTMIG v3.4（PDF p.285, p.452）已正式退役（decommissioned）。模板库故意不生成 `MO_Variables_IG34.csv`，就是为了防止误建已退役数据集。
</details>

<details>
<summary><b>Q2.</b> 根据 Appendix E（p.452），CDISC 决定退役 `MO` 的核心原因是什么？</summary>

v3.2 引入时本想将“形态（`MO`）”和“生理（身体系统域）”分域存储，但实践发现二者**难以稳定拆分且拆分几乎没有额外价值**；因此 CDISC 扩展身体系统域以同时覆盖形态与生理发现，并在 v3.4 退役 `MO`。
</details>

<details>
<summary><b>Q3.</b> 旧项目使用 SDTMIG v3.3，里面有心脏壁厚、海马体积、卵巢体积和左肾长度 4 类 `MO` 记录，迁至 v3.4 应分别去哪些域？</summary>

- 心脏壁厚 → [[CV_心血管系统发现]]（`cv.xpt`）；
- 海马体积 → [[NV_神经系统发现]]（`nv.xpt`）；
- 卵巢体积 → [[RP_生殖系统发现]]（`rp.xpt`）；
- 左肾长度 → [[UR_泌尿系统发现]]（`ur.xpt`）。
</details>

<details>
<summary><b>Q4.</b> 把 `MO` 的生殖系统测量迁入 `RP` 时，直接把 `MOLOC`/`MOLAT`/`MOMETHOD` 改名为 `RPLOC`/`RPLAT`/`RPMETHOD` 合法吗？为什么？</summary>

**不合法。** `RP` 在 SDTMIG v3.4 的官方规范表只有 **36 个变量**，不包含 `RPLOC`、`RPLAT`、`RPMETHOD`、`RPSPEC`。强行改前缀加列会被 P21 报“变量不在域中”，必须按 `RP` 规则通过 `RPTESTCD`/`RPCAT`/`RPSCAT` 或 `SUPPRP` 重新建模。
</details>

<details>
<summary><b>Q5.</b> 如果某个 v3.4 项目收集了非肿瘤目的的“肝脏超声体积”或“甲状腺结节体积”，但 IG 3.4 没有对应的标准身体系统域，应该退回 `MO` 吗？</summary>

**不能退回 `MO`。** IG 3.4 已无 `MO`。应按照 Section 2.6 与 6.3.7.1 规则构建**自定义身体系统域**（先查阅 CDISC 域缩写受控术语与相应治疗领域指南 TAUG 是否已有预留缩写），并在 Define-XML / cSDRG 中完整说明。若属肿瘤追踪病灶，则直接走 `TU`/`TR`。
</details>

<details>
<summary><b>Q6.</b> 从 v3.3 把 `MO` 数据迁到 `NV`/`UR` 后，除了更新数据集本身和 Define-XML，还有哪两个关联数据集必须同步核查？</summary>

**`SUPP--` 和 `RELREC`。** 原先指向 `RDOMAIN="MO"` 与 `IDVAR="MOSEQ"` 的补充限定和跨表关系（如关联 `PR` 检查操作或 `DU` 器械使用）必须同步拆改并重写 `RDOMAIN`、`IDVAR` 与重排后的 `IDVARVAL`，否则会产生孤链错误。
</details>

---

## 相关笔记

- [[00_SDTM教程总索引]]
- [[03_域的分类与数据集结构]]
- [[07_受控术语与编码]]
- [[09_DefineXML与Pinnacle21]]
- [[10_版本差异_v3.3与v3.4]]
- [[CV_心血管系统发现]]
- [[MK_肌肉骨骼系统发现]]
- [[NV_神经系统发现]]
- [[OE_眼科检查]]
- [[RE_呼吸系统发现]]
- [[RP_生殖系统发现]]
- [[UR_泌尿系统发现]]
- [[TU_肿瘤识别]]
- [[TR_肿瘤结果]]
- [[PR_操作与程序]]
- [[SC_受试者特征]]
- [[SUPP_补充限定]]
- [[RELREC_记录关系]]
