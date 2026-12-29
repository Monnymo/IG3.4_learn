---
title: NV 神经系统发现（Nervous System Findings）
tags:
  - SDTM
  - SDTMIG34
  - 发现类
  - 身体系统域
  - NV
  - Spec参考
category: 发现类域
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
related:
  - "[[00_SDTM教程总索引]]"
  - "[[MO_形态学]]"
  - "[[DM_人口学]]"
  - "[[PR_操作与程序]]"
  - "[[AG_操作剂]]"
  - "[[EG_心电图检查]]"
  - "[[OE_眼科检查]]"
  - "[[QS_问卷]]"
  - "[[PE_体格检查]]"
  - "[[LB_实验室检查]]"
  - "[[SUPP_补充限定]]"
  - "[[RELREC_记录关系]]"
created: 2026-12-06
updated: 2026-12-20
---

# NV 神经系统发现（Nervous System Findings）

> 域规范表 [IG 第 294 页](../../SDTMIG_v3.4.pdf#page=294) 至 [IG 第 296 页](../../SDTMIG_v3.4.pdf#page=296) · [来源索引](../../SDTMIG_v3.4_来源索引.md) · [变量与数据集出处](../../SDTMIG_v3.4_来源文件/变量逐行出处.md) · [规则及行号](../../SDTMIG_v3.4_来源文件/校验规则出处.md)
> 页码对应 IG 原表。中文释义、来源候选项、长度和项目示例包含教学补充。

> [!summary] 定位：写 NV Spec 的单点参考手册（无需再翻 IG 3.4）
> - `NV` 是 **SDTMIG v3.4 Section 6.3.7.4（PDF p.294–298）** 定义的身体系统发现域，承载**神经系统（脑、脊髓、脑神经与脊神经、自主神经节及神经丛）**的**生理学与形态学发现**（如神经传导、EEG、EMG、VEP 诱发电位、脑部 PET/PET-CT 的 SUVR、脑部 MRI 形态学体积/厚度测量）。
> - **v3.4 关键要点**：① `MO` 域正式退役（p.285），**脑/脊髓形态学测量 + 神经生理学发现全部统一归入 `NV`**；② **三大“专有细节”**——有 **`FOCID`** 而**无 `NVPOS`**；**`NVLOBXFL` 是 `Perm`**（`CV`/`MK` 为 `Exp`！）；**`NVLOC` 与 `NVTPTNUM` 纳入官方 Keys**！
> - 本文完整收录 **42 个标准变量逐字规范（Req 6 / Exp 4 / Perm 32；Char 35 / Num 7）+ 4 个官方案例借用变量（`SPDEVID`、`NVORNRLO`、`NVORNRHI`、`NVNRIND`）**、CT 摘要、2 条 Assumptions、**2 个官方案例全量数据（含 `SUPPNV` + `RELREC` 联动！）**、Spec 要点、跨表勾稽、P21/cSDRG、v3.4 vs v3.3 差异、页码速查与 7 道自测题。
> - Excel 可直接复制粘贴的 Spec 模板：[NV_Variables_IG34.csv](../11_Spec模板库/NV_Variables_IG34.csv)（42 标准 + 4 `Additional (Ex1/Ex2)`，UTF-8 BOM）。

分类：发现类域（身体系统形态/生理组 Section 6.3.7） ｜ 总索引：[[00_SDTM教程总索引]] ｜ 姊妹域：[[CV_心血管系统发现]]、[[MK_肌肉骨骼系统发现]]、[[OE_眼科检查]]、[[RE_呼吸系统发现]]、[[RP_生殖系统发现]]、[[UR_泌尿系统发现]]

---

## 1. NV 定位与边界（放什么 / 不放什么）

**IG 3.4 官方定义**（p.294）：
> *A findings domain that contains physiological and morphological findings related to the nervous system, including the brain, spinal cord, the cranial and spinal nerves, autonomic ganglia and plexuses.*

| ✅ 放 NV（生理学 + 形态学） | ❌ 不放 NV（应放哪里） |
|---|---|
| 神经传导检查（NCS）：运动/感觉传导速度、波幅、潜伏期 | **认知/神经功能标准化量表**（MMSE、MoCA、ADAS-Cog、EDSS 问卷/量表） → [[QS_问卷]] |
| **EEG（脑电图）**、EMG（肌电图）定量指标与判读 | **ECG（心电图）**（心脏电活动） → [[EG_心电图检查]]（**EEG ≠ ECG！**） |
| 诱发电位：视觉诱发电位 VEP（`N75LAT`/`P100LAT`/`N145LAT`/`P100AMP`/`INTP`）、BAEP、SSEP | 眼球本身解剖结构与视力检查（角膜、晶体、眼底、眼压、视力表） → [[OE_眼科检查]] |
| **脑部 PET / PET-CT** 定量指标（如 `SUVR` 标准摄取值比、各脑区代谢值） | 一般性神经系统体格检查（如笼统记录“神经查体正常”） → [[PE_体格检查]] |
| **脑部/脊髓 MRI 形态学**发现（海马体积、皮层厚度、白质高信号定量；v3.4 原 `MO` 迁移内容） | EEG/PET/MRI 检查的**操作过程**（扫描时长、准备、设备操作） → [[PR_操作与程序]] |
| 专项神经电生理或影像的总体判读（`INTP`） | PET 放射性**示踪剂给药**记录 → [[AG_操作剂]] |
| | 脑脊液常规/生化、血清神经丝轻链（NfL）等标本检测 → [[LB_实验室检查]] |
| | 头痛、癫痫发作、周围神经病变加重等事件 → [[AE_不良事件]]；既往卒中/帕金森病史 → [[MH_病史]] |
| | 扫描仪/VEP 刺激器硬件标识与参数 → [[DI_器械标识]] / `DO` / `DU`（SDTMIG-MD） |

> [!tip] 零基础速记：“EEG vs ECG”、“VEP vs OE”、“NV vs QS/PE”
> - **EEG（脑电图）→ `NV`**；**ECG（心电图）→ [[EG_心电图检查]]**（只差一个字母，千万别放错！）。
> - **VEP（视觉诱发电位）→ `NV`**（反映视神经→枕叶皮层传导通路，且 IG Ex2 明确要求 **`NVMETHOD = "EEG"`**）；眼球结构/视力 → [[OE_眼科检查]]。
> - **认知量表（MMSE/MoCA）→ [[QS_问卷]]**；常规神经系统查体概述 → [[PE_体格检查]]（专项定量神经生理/影像才进 `NV`）。

---

## 2. 数据集级元数据与物理结构（Datasets Spec 直接抄）

### 2.1 `Datasets` 表标准元数据（Section 3.2.1 p.19 & Section 6.3.7.4 p.294）

| 元数据属性 | 标准取值 | 备注 |
|---|---|---|
| Dataset Name | `NV` | 域缩写大写 |
| Filename | `nv.xpt` | SAS Transport V5 小写 |
| Dataset Label | `Nervous System Findings` | 23 字符（≤40） |
| Class | `FINDINGS` | 发现类（Section 6.3.7 形态/生理组） |
| Structure | `One record per finding per location per time point per visit per subject` | 比 `CV`/`MK` 多了 `per location` |
| Purpose | `Tabulation` | 制表数据集 |
| Repeating | `Yes` | 受试者内多行 |
| IsReferenceData | `No` | 受试者级数据 |
| Primary Keys | `STUDYID`, `USUBJID`, `VISITNUM`, `NVTPTNUM`, `NVLOC`, `NVTESTCD` | ★ Section 3.2.1 官方表（p.19） |
| 扩展 Natural Key（项目实践） | `STUDYID, USUBJID, VISITNUM, NVTPTNUM, NVLOC, NVLAT, NVDIR, NVTESTCD, NVMETHOD, NVREFID` | 成对器官/左右脑/前后扣带回或多次扫描时需补全 `NVLAT`/`NVDIR`/`NVREFID` |
| 配套数据集 | `SUPPNV`（`suppnv.xpt`）、`RELREC`（`relrec.xpt`） | Ex1 示范 `SUPPNV.REFREG` 与 `PR`/`AG`/`DU` 联动 |
| 标准变量总数 | **42 个**（+4 官方案例借用变量） | **Req 6 / Exp 4 / Perm 32**；**Char 35 / Num 7** |

### 2.2 与 `CV`/`MK` 的 4 项“独有差异”速记

| 对比项 | `CV` | `MK` | `NV` |
|---|---|---|---|
| `FOCID` vs `--POS` | 有 `CVPOS`，无 `FOCID` | 有 `MKPOS`，无 `FOCID` | **有 `FOCID`，无 `NVPOS`** |
| `--LOBXFL` Core | `Exp` | `Exp` | **`Perm`**（★ 全组唯一 Perm） |
| `--CAT` / `--SCAT` / `--STRESC` CT 列 | `*` / `*` / `*` | `*` / `*` / 空 | **空 / 空 / 空** |
| 官方 Keys（Section 3.2.1） | `...VISITNUM, CVTESTCD, CVTPTREF, CVTPTNUM` | `...VISITNUM, MKTESTCD, MKLOC, MKLAT` | **`...VISITNUM, NVTPTNUM, NVLOC, NVTESTCD`** |

---

## 3. 42 个标准变量全量规范表（Variables Spec 直接抄）

按 **SDTMIG v3.4 PDF p.294–296** 官方物理顺序逐字核对，**Req 6 / Exp 4 / Perm 32**，**Num 7**（`NVSEQ`、`NVSTRESN`、`VISITNUM`、`VISITDY`、`TAETORD`、`NVDY`、`NVTPTNUM`）、**Char 35**。另用斜体标出 IG 3.4 Example 1 & 2 实际使用的 **4 个通用借用变量**。

### 3.1 标识类（Identifier，10 个标准 + 1 个 Ex1/Ex2 借用）

| # | Variable Name | Variable Label | Type | Controlled Terms / Format | Role | Core | 说明与 Spec 要点 |
|---|---|---|---|---|---|---|---|
| 1 | `STUDYID` | Study Identifier | Char | | Identifier | **Req** | 研究唯一编号，全库一致 [IG 第 294 页](../../SDTMIG_v3.4.pdf#page=294) |
| 2 | `DOMAIN` | Domain Abbreviation | Char | `NV` | Identifier | **Req** | 固定填 `NV` [IG 第 294 页](../../SDTMIG_v3.4.pdf#page=294) |
| 3 | `USUBJID` | Unique Subject Identifier | Char | | Identifier | **Req** | 全局唯一受试者号，须存在于 [[DM_人口学]] [IG 第 294 页](../../SDTMIG_v3.4.pdf#page=294) |
| *3.1* | *`SPDEVID`* | *Sponsor Device Identifier* | *Char* | | *Identifier* | *Perm* | *Additional（Ex1/Ex2 使用）：标识 PET/CT 扫描仪或 VEP 检查设备* |
| 4 | `FOCID` | Focus of Study-Specific Interest | Char | | Identifier | Perm | ★ `NV` 专有（无 `NVPOS`）。研究关注点（如 `OD`、`OS`、`Injection site 1`），须具固有语义 [IG 第 294 页](../../SDTMIG_v3.4.pdf#page=294) |
| 5 | `NVSEQ` | Sequence Number | Num | | Identifier | **Req** | 受试者内唯一；任意有效数值 [IG 第 294 页](../../SDTMIG_v3.4.pdf#page=294) |
| 6 | `NVGRPID` | Group ID | Char | | Identifier | Perm | 域内编组（如 Ex2 同侧眼 VEP 各成分 + `INTP`） [IG 第 294 页](../../SDTMIG_v3.4.pdf#page=294) |
| 7 | `NVREFID` | Reference ID | Char | | Identifier | Perm | 内部/外部检查流水号（如 Ex1 PET 扫描号） [IG 第 294 页](../../SDTMIG_v3.4.pdf#page=294) |
| 8 | `NVSPID` | Sponsor-Defined Identifier | Char | | Identifier | Perm | 申办方自定义编号（如 CRF 行号） [IG 第 294 页](../../SDTMIG_v3.4.pdf#page=294) |
| 9 | `NVLNKID` | Link ID | Char | | Identifier | Perm | 标识跨域关联中的单条记录。第 297 页原例多条结果沿用 `NVLNKID`，新设计按第 1.5 节勘误核对 `NVLNKGRP`。 [IG 第 294 页](../../SDTMIG_v3.4.pdf#page=294) |
| 10 | `NVLNKGRP` | Link Group | Char | | Identifier | Perm | 跨域多对一链接组（Label 无 `ID` 后缀） [IG 第 294 页](../../SDTMIG_v3.4.pdf#page=294) |

### 3.2 主题与分组类（Topic / Synonym / Grouping Qualifier，4 个）

| # | Variable Name | Variable Label | Type | Controlled Terms / Format | Role | Core | 说明与 Spec 要点 |
|---|---|---|---|---|---|---|---|
| 11 | `NVTESTCD` | Short Name of Nervous System Test | Char | `(NVTESTCD)` | Topic | **Req** | ≤8 字符，字母/数字/下划线，不以数字开头；如 `SUVR`、`N75LAT`、`P100LAT`、`N145LAT`、`P100AMP`、`INTP` [IG 第 294 页](../../SDTMIG_v3.4.pdf#page=294) |
| 12 | `NVTEST` | Name of Nervous System Test | Char | `(NVTEST)` | Synonym Qualifier | **Req** | ≤40 字符，与 `NVTESTCD` 一一对应 [IG 第 295 页](../../SDTMIG_v3.4.pdf#page=295) |
| 13 | `NVCAT` | Category for Nervous System Test | Char | | Grouping Qualifier | Perm | 检查大类（如 `VISUAL EVOKED POTENTIAL`）；规范表 CT 列为空 [IG 第 295 页](../../SDTMIG_v3.4.pdf#page=295) |
| 14 | `NVSCAT` | Subcategory for Nervous System Test | Char | | Grouping Qualifier | Perm | 细分大类；规范表 CT 列为空 [IG 第 295 页](../../SDTMIG_v3.4.pdf#page=295) |

### 3.3 结果与限定类（Result / Record / Variable Qualifier，11 个标准 + 3 个 Ex2 借用）

| # | Variable Name | Variable Label | Type | Controlled Terms / Format | Role | Core | 说明与 Spec 要点 |
|---|---|---|---|---|---|---|---|
| 15 | `NVORRES` | Result or Finding in Original Units | Char | | Result Qualifier | **Exp** | 原始结果（字符型） [IG 第 295 页](../../SDTMIG_v3.4.pdf#page=295) |
| 16 | `NVORRESU` | Original Units | Char | `(UNIT)` | Variable Qualifier | Perm | 原始单位（如 `ms`、`uV`、`RATIO`） [IG 第 295 页](../../SDTMIG_v3.4.pdf#page=295) |
| 17 | `NVSTRESC` | Character Result/Finding in Std Format | Char | | Result Qualifier | **Exp** | 标准化字符结果；规范表 CT 列为空 [IG 第 295 页](../../SDTMIG_v3.4.pdf#page=295) |
| 18 | `NVSTRESN` | Numeric Result/Finding in Standard Units | Num | | Result Qualifier | Perm | 标准化数值；定性结果（如 `INTP=ABNORMAL`）留空 [IG 第 295 页](../../SDTMIG_v3.4.pdf#page=295) |
| 19 | `NVSTRESU` | Standard Units | Char | `(UNIT)` | Variable Qualifier | Perm | 标准单位 [IG 第 295 页](../../SDTMIG_v3.4.pdf#page=295) |
| *19.1* | *`NVORNRLO`* | *Reference Range Lower Limit in Orig Unit* | *Char* | | *Variable Qualifier* | *Perm* | *Additional（Ex2 p.298 VEP 使用）：健康对照正常下限* |
| *19.2* | *`NVORNRHI`* | *Reference Range Upper Limit in Orig Unit* | *Char* | | *Variable Qualifier* | *Perm* | *Additional（Ex2 p.298 VEP 使用）：健康对照正常上限* |
| *19.3* | *`NVNRIND`* | *Reference Range Indicator* | *Char* | *`(NRIND)`* | *Variable Qualifier* | *Perm* | *Additional（Ex2 p.298 VEP 使用）：相对参考范围判读（`NORMAL`/`ABNORMAL`）* |
| 20 | `NVSTAT` | Completion Status | Char | `(ND)` | Record Qualifier | Perm | `NOT DONE` 或空；有结果时必为空 [IG 第 295 页](../../SDTMIG_v3.4.pdf#page=295) |
| 21 | `NVREASND` | Reason Not Done | Char | | Record Qualifier | Perm | 未做原因（`BROKEN EQUIPMENT`、`SUBJECT REFUSED`） [IG 第 295 页](../../SDTMIG_v3.4.pdf#page=295) |
| 22 | `NVLOC` | Location Used for the Measurement | Char | `(LOC)` | Record Qualifier | Perm | 解剖位置（`BRAIN`、`EYE`、`PRECUNEUS`、`CINGULATE CORTEX`）；★ **纳入官方 Keys** [IG 第 295 页](../../SDTMIG_v3.4.pdf#page=295) |
| 23 | `NVLAT` | Laterality | Char | `(LAT)` | Variable Qualifier | Perm | 侧别（`RIGHT`、`LEFT`、`BILATERAL`） [IG 第 295 页](../../SDTMIG_v3.4.pdf#page=295) |
| 24 | `NVDIR` | Directionality | Char | `(DIR)` | Variable Qualifier | Perm | 方向（`ANTERIOR`、`LOWER`、`PROXIMAL`、`POSTERIOR`） [IG 第 295 页](../../SDTMIG_v3.4.pdf#page=295) |
| 25 | `NVMETHOD` | Method of Test or Examination | Char | `(METHOD)` | Record Qualifier | Perm | 方法（`EEG`、`PET/CT SCAN`、`FDGPET`） [IG 第 295 页](../../SDTMIG_v3.4.pdf#page=295) |

### 3.4 标志与评估者类（Record / Variable Qualifier，5 个）

| # | Variable Name | Variable Label | Type | Controlled Terms / Format | Role | Core | 说明与 Spec 要点 |
|---|---|---|---|---|---|---|---|
| 26 | `NVLOBXFL` | Last Observation Before Exposure Flag | Char | `(NY)` | Record Qualifier | Perm | ★ `NV` 为 **`Perm`**（`CV`/`MK` 为 `Exp`）；`RFXSTDTC` 前最后非缺失标 `Y` [IG 第 295 页](../../SDTMIG_v3.4.pdf#page=295) |
| 27 | `NVBLFL` | Baseline Flag | Char | `(NY)` | Record Qualifier | Perm | 向后兼容基线标志；权威分析基线在 ADaM [IG 第 295 页](../../SDTMIG_v3.4.pdf#page=295) |
| 28 | `NVDRVFL` | Derived Flag | Char | `(NY)` | Record Qualifier | Perm | 派生记录标志，`Y` 或空 [IG 第 295 页](../../SDTMIG_v3.4.pdf#page=295) |
| 29 | `NVEVAL` | Evaluator | Char | `(EVAL)` | Record Qualifier | Perm | 主观判读角色（`ADJUDICATION COMMITTEE`、`INDEPENDENT ASSESSOR`、`RADIOLOGIST`） [IG 第 295 页](../../SDTMIG_v3.4.pdf#page=295) |
| 30 | `NVEVALID` | Evaluator Identifier | Char | `(MEDEVAL)` | Variable Qualifier | Perm | 多读片人区分（`RADIOLOGIST 1`、`RADIOLOGIST 2`）；填则必有 `NVEVAL` [IG 第 295 页](../../SDTMIG_v3.4.pdf#page=295) |

### 3.5 时间类（Timing，12 个）

| # | Variable Name | Variable Label | Type | Controlled Terms / Format | Role | Core | 说明与 Spec 要点 |
|---|---|---|---|---|---|---|---|
| 31 | `VISITNUM` | Visit Number | Num | | Timing | **Exp** | 访视编号 [IG 第 295 页](../../SDTMIG_v3.4.pdf#page=295) |
| 32 | `VISIT` | Visit Name | Char | | Timing | Perm | 访视名称 [IG 第 295 页](../../SDTMIG_v3.4.pdf#page=295) |
| 33 | `VISITDY` | Planned Study Day of Visit | Num | | Timing | Perm | 计划访视日（整数） [IG 第 295 页](../../SDTMIG_v3.4.pdf#page=295) |
| 34 | `TAETORD` | Planned Order of Element within Arm | Num | | Timing | Perm | 元素在臂内计划顺序 [IG 第 295 页](../../SDTMIG_v3.4.pdf#page=295) |
| 35 | `EPOCH` | Epoch | Char | `(EPOCH)` | Timing | Perm | 试验阶段 [IG 第 295 页](../../SDTMIG_v3.4.pdf#page=295) |
| 36 | `NVDTC` | Date/Time of Collection | Char | `ISO 8601 datetime or interval` | Timing | **Exp** | 操作/检查实际日期时间 [IG 第 295 页](../../SDTMIG_v3.4.pdf#page=295) |
| 37 | `NVDY` | Study Day of Visit/Collection/Exam | Num | | Timing | Perm | 相对 `DM.RFSTDTC` 整数研究日，无 0（★ 专表为 Perm） [IG 第 295 页](../../SDTMIG_v3.4.pdf#page=295) |
| 38 | `NVTPT` | Planned Time Point Name | Char | | Timing | Perm | 计划时点名称（`START`、`5 MIN POST`） [IG 第 295 页](../../SDTMIG_v3.4.pdf#page=295) |
| 39 | `NVTPTNUM` | Planned Time Point Number | Num | | Timing | Perm | 计划时点编号；★ **纳入官方 Keys** [IG 第 296 页](../../SDTMIG_v3.4.pdf#page=296) |
| 40 | `NVELTM` | Planned Elapsed Time from Time Point Ref | Char | `ISO 8601 duration` | Timing | Perm | 相对参考点计划经过时长（`-PT15M`、`PT8H`） [IG 第 296 页](../../SDTMIG_v3.4.pdf#page=296) |
| 41 | `NVTPTREF` | Time Point Reference | Char | | Timing | Perm | 固定参考点描述（`PREVIOUS DOSE`、`PREVIOUS MEAL`） [IG 第 296 页](../../SDTMIG_v3.4.pdf#page=296) |
| 42 | `NVRFTDTC` | Date/Time of Reference Time Point | Char | `ISO 8601 datetime or interval` | Timing | Perm | 参考点实际日期时间 [IG 第 296 页](../../SDTMIG_v3.4.pdf#page=296) |

---

## 4. 受控术语（CT）与代码表摘要

| 变量 | Codelist | 高频标准取值示例（来源于 IG 3.4 正文与示例） |
|---|---|---|
| `DOMAIN` | 固定值 | `NV` |
| `NVTESTCD` / `NVTEST` | `(NVTESTCD)` / `(NVTEST)` | `SUVR` / `Standard Uptake Value Ratio`、`N75LAT` / `N75 Latency`、`P100LAT` / `P100 Latency`、`N145LAT` / `N145 Latency`、`P100AMP` / `P100 Amplitude`、`INTP` / `Interpretation` |
| `NVCAT` | 自由文本（无绑定 CT） | `VISUAL EVOKED POTENTIAL` |
| `NVORRESU` / `NVSTRESU` | `(UNIT)` | `RATIO`、`ms`、`uV` |
| `NVLOC` | `(LOC)` | `BRAIN`、`EYE`、`PRECUNEUS`、`CINGULATE CORTEX` |
| `NVLAT` | `(LAT)` | `RIGHT`、`LEFT`、`BILATERAL` |
| `NVDIR` | `(DIR)` | `ANTERIOR`、`LOWER`、`PROXIMAL`、`POSTERIOR` |
| `NVMETHOD` | `(METHOD)` | `EEG`、`PET/CT SCAN`、`FDGPET`、`MRI` |
| `NVSTAT` | `(ND)` | `NOT DONE` 或空 |
| `NVEVAL` / `NVEVALID` | `(EVAL)` / `(MEDEVAL)` | `RADIOLOGIST` / `RADIOLOGIST 1`、`INDEPENDENT ASSESSOR` |
| `NVNRIND`（Ex2 借用） | `(NRIND)` | `NORMAL`、`ABNORMAL` |

---

## 5. IG 3.4 官方 Assumptions 精讲（PDF p.296）

1. **Assumption 1（典型检查方法）**：神经系统发现的评估方法可包括**神经传导研究（nerve conduction studies）、脑电图（EEG）、肌电图（EMG）以及影像学检查（imaging）**（v3.4 中同时涵盖形态学与生理学结果）。
2. **Assumption 2（可扩展与通常不用的变量）**：允许增加任意 Identifiers、Timing 或 Findings 通用限定变量（如官方案例使用的 `SPDEVID`、`NVORNRLO`、`NVORNRHI`、`NVNRIND`），但**通常不使用**：`--MODIFY`、`--BODSYS`、`--LOINC`、`--TOX`、`--TOXGR`。

---

## 6. IG 3.4 官方 Examples 全量精编（PDF p.296–298）

### Example 1：脑部 PET / PET-CT 的 SUVR（`NV` + `SUPPNV` + `RELREC` 三表联动）

受试者分别接受 3 次 PET/PET-CT 扫描（`STUDYID="ABC123"`, `DOMAIN="NV"`, `VISITNUM=1`, `NVDTC="2012-05-22"`），第 297 页原例用 `NVLNKID` 关联 `PR.PRLNKID`（扫描操作）与 `AG.AGLNKID`（放射性示踪剂）。

**`nv.xpt`**（6 行全量）：

| Row | USUBJID | SPDEVID | NVSEQ | NVREFID | NVLNKID | NVTESTCD | NVTEST | NVORRES | NVORRESU | NVSTRESC | NVSTRESN | NVSTRESU | NVLOC | NVDIR | NVMETHOD |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| 1 | AD01-101 | 22 | 1 | 1236 | 03 | SUVR | Standard Uptake Value Ratio | .95 | RATIO | .95 | .95 | RATIO | PRECUNEUS | | PET/CT SCAN |
| 2 | AD01-101 | 22 | 2 | 1236 | 03 | SUVR | Standard Uptake Value Ratio | 1.17 | RATIO | 1.17 | *(原文漏印，实作填 1.17)* | RATIO | CINGULATE CORTEX | POSTERIOR | PET/CT SCAN |
| 3 | AD01-102 | 22 | 1 | 1237 | 04 | SUVR | Standard Uptake Value Ratio | 1.21 | RATIO | 1.21 | 1.21 | RATIO | PRECUNEUS | | PET/CT SCAN |
| 4 | AD01-102 | 22 | 2 | 1237 | 04 | SUVR | Standard Uptake Value Ratio | 1.78 | RATIO | 1.78 | 1.78 | RATIO | CINGULATE CORTEX | POSTERIOR | PET/CT SCAN |
| 5 | AD01-103 | 44 | 1 | 1238 | 05 | SUVR | Standard Uptake Value Ratio | 1.52 | RATIO | 1.52 | 1.52 | RATIO | PRECUNEUS | | FDGPET |
| 6 | AD01-103 | 44 | 2 | 1238 | 05 | SUVR | Standard Uptake Value Ratio | 1.63 | RATIO | 1.63 | 1.63 | RATIO | CINGULATE CORTEX | POSTERIOR | FDGPET |

> [!warning] 原文疑点核对提示（PDF p.296–297）
> 1. `nv.xpt` 第 2 行 `NVSTRESN` 在 PDF 原文中漏印为空，**实际生产必须填 `1.17`**。
> 2. `RELREC` 说明文字提及使用 `--REFID` 关联 `NV` 与 `DU`，但 `relrec.xpt` 表格第 7–8 行实际写成 `NVLNKID` ↔ `DULNKID`；实务中请保持 `RELREC.IDVAR` 与物理数据集中的实际关联列完全一致！

**`suppnv.xpt`**（参考脑区 `REFREG`，6 行全量）：

| Row | STUDYID | RDOMAIN | USUBJID | IDVAR | IDVARVAL | QNAM | QLABEL | QVAL |
|---|---|---|---|---|---|---|---|---|
| 1 | ABC123 | NV | AD01-101 | NVSEQ | 1 | REFREG | Reference Region | CEREBELLUM |
| 2 | ABC123 | NV | AD01-101 | NVSEQ | 2 | REFREG | Reference Region | CEREBELLUM |
| 3 | ABC123 | NV | AD01-102 | NVSEQ | 1 | REFREG | Reference Region | CEREBELLUM |
| 4 | ABC123 | NV | AD01-102 | NVSEQ | 2 | REFREG | Reference Region | CEREBELLUM |
| 5 | ABC123 | NV | AD01-103 | NVSEQ | 1 | REFREG | Reference Region | PONS |
| 6 | ABC123 | NV | AD01-103 | NVSEQ | 2 | REFREG | Reference Region | PONS |

**`relrec.xpt`**（数据集级关联，8 行全量）：

| Row | STUDYID | RDOMAIN | USUBJID | IDVAR | IDVARVAL | RELTYPE | RELID | 关联含义 |
|---|---|---|---|---|---|---|---|---|
| 1 | ABC123 | PR | | PRLNKID | | ONE | 6 | 1 次扫描 ↔ 1 次示踪剂注射 |
| 2 | ABC123 | AG | | AGLNKID | | ONE | 6 | （同上） |
| 3 | ABC123 | PR | | PRLNKID | | ONE | 7 | 1 次扫描 ↔ 多条 `NV` SUVR 结果 |
| 4 | ABC123 | NV | | NVLNKID | | MANY | 7 | （同上） |
| 5 | ABC123 | AG | | AGLNKID | | ONE | 8 | 1 次示踪剂注射 ↔ 多条 `NV` 结果 |
| 6 | ABC123 | NV | | NVLNKID | | MANY | 8 | （同上） |
| 7 | ABC123 | NV | | NVLNKID | | MANY | 9 | 多条 `NV` 结果 ↔ 多条 `DU` 设备设置 |
| 8 | ABC123 | DU | | DULNKID | | MANY | 9 | （同上） |

> **原例与新建关系**　第 297 页历史表在 MANY 端仍用 `NVLNKID` 等。新建第 7、8 组关系时，单次扫描或注射可分别用 `PRLNKID`、`AGLNKID`，多条 NV 结果用 `NVLNKGRP`。第 9 组涉及两侧记录组，须另核实实际分组及设备端字段。 使用 `--LNKID` 和 `--LNKGRP` 时，按[CDISC 第 1.5 节勘误](https://www.cdisc.org/standards/foundational/sdtmig/sdtmig-v3-4)区分单条记录（`ONE`）和记录组（`MANY`）。同步核对两端实际列、键值、`RELREC.IDVAR`、`RELTYPE` 及 Define 元数据。

### Example 2：视觉诱发电位 VEP（10 行全量，含参考范围与总体判读，PDF p.297–298）

视神经炎受试者 `MS01-01`（`STUDYID="MS123"`, `DOMAIN="NV"`, `SPDEVID="123"`, `NVCAT="VISUAL EVOKED POTENTIAL"`, `NVLOC="EYE"`, `NVMETHOD="EEG"`, `VISITNUM=1`, `NVDTC="2013-02-08"`）。判定标准为超出健康对照均值 ±3SD（存入借用列 `NVORNRLO`/`NVORNRHI`/`NVNRIND`）。

| Row | FOCID | NVSEQ | NVGRPID | NVTESTCD | NVTEST | NVORRES | NVORRESU | NVSTRESC | NVSTRESN | NVSTRESU | NVORNRLO | NVORNRHI | NVNRIND | NVLAT |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| 1 | OD | 1 | 1 | N75LAT | N75 Latency | 79.8 | msec | 79.8 | 79.8 | msec | 54.68 | 94 | NORMAL | RIGHT |
| 2 | OD | 2 | 1 | P100LAT | P100 Latency | 129 | msec | 129 | 129 | msec | 76.75 | 113.71 | ABNORMAL | RIGHT |
| 3 | OD | 3 | 1 | N145LAT | N145 Latency | 181 | msec | 181 | 181 | msec | 114.27 | 156.03 | ABNORMAL | RIGHT |
| 4 | OD | 4 | 1 | P100AMP | P100 Amplitude | 5.02 | uV | 5.02 | 5.02 | uV | 5.26 | 12.64 | ABNORMAL | RIGHT |
| 5 | OD | 5 | 1 | INTP | Interpretation | ABNORMAL | | ABNORMAL | | | | | | RIGHT |
| 6 | OS | 6 | 2 | N75LAT | N75 Latency | 83.8 | msec | 83.8 | 83.8 | msec | 54.42 | 95.1 | NORMAL | LEFT |
| 7 | OS | 7 | 2 | P100LAT | P100 Latency | 126 | msec | 126 | 126 | msec | 76.9 | 115.78 | ABNORMAL | LEFT |
| 8 | OS | 8 | 2 | N145LAT | N145 Latency | 160 | msec | 160 | 160 | msec | 115.65 | 157.65 | ABNORMAL | LEFT |
| 9 | OS | 9 | 2 | P100AMP | P100 Amplitude | 4.37 | uV | 4.37 | 4.37 | uV | 4.78 | 12.7 | ABNORMAL | LEFT |
| 10 | OS | 10 | 2 | INTP | Interpretation | ABNORMAL | | ABNORMAL | | | | | | LEFT |

> **单位映射**　原例潜伏期的 `msec` 在 SDTM CT 2024-09-27 和 2026-03-27 的 `UNIT` 中对应 `ms`（C41140）。第 1–3、6–8 行的 `NVORRESU` 和 `NVSTRESU` 用 `ms`，数值保持不变。

> **关键看点**：① VEP 尽管刺激眼睛，但记录在 `NV` 且 `NVMETHOD="EEG"`；② `FOCID="OD"/"OS"` 与 `NVLAT="RIGHT"/"LEFT"` 配合区分左右眼；③ 各成分与总体判读 `INTP` 用 `NVGRPID=1/2` 串联；④ `INTP` 行 `NVSTRESN` 与参考范围列全部为空。

---

## 7. Spec 撰写要点

### 7.1 编写 NV Spec 必检清单

- **Datasets 表**：确认 Structure（多含 `per location`）与官方 Keys（`STUDYID, USUBJID, VISITNUM, NVTPTNUM, NVLOC, NVTESTCD`），有左右侧/前后方位或多次扫描时在 Define 中补充 `NVLAT`/`NVDIR`/`NVREFID` 作为 Natural Key；
- **Variables 表**：复制 [NV_Variables_IG34.csv](../11_Spec模板库/NV_Variables_IG34.csv)，按需保留 `SPDEVID` 及 VEP 类参考范围 3 列（`NVORNRLO`/`NVORNRHI`/`NVNRIND`），核对 **`NVLOBXFL=Perm`**、**`NVDY=Perm`**、无 `NVPOS`；
- **RELREC 设计**　核对扫描、示踪剂注射和检查结果的实际关联粒度，逐组验证键值与两端记录数。不要只替换 `RELREC` 中的列名。

> IG 原例的 `INTP` / `Interpretation` 在本次验证的 SDTM CT 2026-03-27 中未列入 NVTESTCD / NVTEST。使用该历史示例会触发 CT2002，项目中应核对适用版本及可扩展性，并记录采用该配对的理由。

---

## 8. 与其他域的跨表一致性勾稽矩阵

| 关联域 | 关键勾稽规则（QC 必查） |
|---|---|
| [[DM_人口学]] | `NV.USUBJID ⊆ DM.USUBJID`；`NVDY` 基于 `DM.RFSTDTC`；`NVLOBXFL` 基于 `DM.RFXSTDTC`。 |
| [[PR_操作与程序]] | 扫描操作在 PR，结果在 NV。一条操作对应多条结果时可用 `PRLNKID` 对 `NVLNKGRP`，并核实采集日期。 |
| [[AG_操作剂]] | PET 示踪剂注射在 AG。一条注射记录关联多条 NV 结果时可用 `AGLNKID` 对 `NVLNKGRP`，核对示踪剂和靶点。 |
| [[DI_器械标识]] / `DO` / `DU` | 扫描仪/VEP 刺激器属性放器械域，`NV` 用 `SPDEVID` 指向 `DI`，必要时 `RELREC` 关联 `DU`。 |
| [[EG_心电图检查]] | 严禁把 EEG 放 `EG` 或把 ECG 放 `NV`。 |
| [[OE_眼科检查]] | 眼球解剖结构与视力放 `OE`；视神经电生理（VEP）放 `NV`。 |
| [[QS_问卷]] | 认知量表（MMSE、MoCA 等）放 `QS`。 |
| [[LB_实验室检查]] | 脑脊液常规/生化、血液神经标志物放 `LB`。 |
| [[AE_不良事件]] / [[MH_病史]] | 症状/事件（头痛、癫痫）放 `AE`，既往史放 `MH`。 |
| [[SUPP_补充限定]] | `SUPPNV` 的 `RDOMAIN='NV'`、`IDVAR='NVSEQ'`（如参考脑区 `REFREG`）。 |

---

## 9. 常见错误清单、Pinnacle 21 提示与 cSDRG 模板

| 检查点（编号与级别以目标 P21 规则库为准） | 典型原因 | 解决方式 / cSDRG 说明 |
|---|---|---|
| 主键重复 | 成对器官（左右眼）或前后扣带回缺 `NVLAT`/`NVDIR`，与官方 Keys 冲突 | 补齐 `NVLAT`/`NVDIR` 并在 Define 声明细化 Natural Key。 |
| EEG 与 ECG 放混域 | 把 EEG 放进 `EG` 或把 ECG 放进 `NV` | 脑电 → `NV`；心电 → `EG`。 |
| 把 `VEP` 放进 `OE` 或未填 `NVMETHOD="EEG"` | 只看部位 `EYE` 忽略视觉通路电生理本质 | 按 IG Ex2 放 `NV` 且 `NVMETHOD="EEG"`、`NVCAT="VISUAL EVOKED POTENTIAL"`。 |
| 把 `NVPOS` 放进 `NV` / 漏写 `FOCID` 语义 | 直接套用 `CV`/`MK` 变量表或给 `FOCID` 填 `1`/`2` | `NV` 无标准 `NVPOS`；`FOCID` 须填 `OD`/`OS` 等有语义值。 |
| `NVSTRESN` 漏填（如模仿 IG Ex1 第 2 行勘误） | 直接复制 PDF 印刷漏印行 | 数值型 `NVORRES` 必须同步填 `NVSTRESN`；定性 `INTP` 留空。 |
| `RELREC` 断链 / `IDVAR` 与正文不一致 | `NVLNKID` 在 `PR`/`AG` 找不到匹配项 | 全库脚本验证引用完整性，确保 `RELREC.IDVAR` 与数据集实际键一致。 |
| `NVSTAT="NOT DONE"` 却有结果 / 漏填 `NVSTRESC` | 未做记录未清结果，或 `NVSTRESC`（Exp）留空 | 严格互斥；所有有结果行必有 `NVSTRESC`。 |

> **cSDRG 常用说明模板（MO 退役 + 借用变量 + RELREC）**：
> *"Per SDTMIG v3.4 Section 6.3.6 and 6.3.7.4, nervous system morphological and physiological findings (including MRI volumetry, EEG/VEP, and PET SUVR) are submitted in NV. Reference range variables (`NVORNRLO`, `NVORNRHI`, `NVNRIND`) and `SPDEVID` are included as permitted Findings/Identifier variables (mirroring IG Examples 1 and 2). Relationships between NV, PR, AG, and DU are defined in RELREC via `--LNKID`."*

---

## 10. SDTMIG v3.4 vs v3.3 差异清单

| 变更项 | SDTMIG v3.3 | SDTMIG v3.4 | Spec 升级动作 |
|---|---|---|---|
| **MO 域退役整合** | `MO` 与 `NV` 并存 | **`MO` 正式退役**（p.285），脑/脊髓形态学测量归 `NV` | 将原 `MO` 神经影像形态学结果迁入 `NV`，不再提交 `mo.xpt`。 |
| **域独立版本号** | 规范表含版本号 | **移除域独立版本号**（Appendix E, p.453） | 删除 Spec 中的旧域版本号声明。 |
| **ISO 8601 格式粒度** | 笼统写 `ISO 8601` | 细化为 `ISO 8601 datetime or interval` / `ISO 8601 duration` | 更新 Variables 表 Format 列与 Define-XML。 |
| **标准变量数与 Core** | 42 个 | **42 个延续**（含 `FOCID`，无 `NVPOS`，`NVLOBXFL=Perm`） | 核对 Spec 是否误把 `NVLOBXFL` 标 `Exp` 或误加 `NVPOS`。 |
| **TS 版本声明** | `SDTIGVER=3.3`、`SDTMVER=1.7` | `SDTIGVER=3.4`、`SDTMVER=2.0` | 升级 `TS` 与 CT 包。 |

---

## 11. 原文页码速查（`SDTMIG_v3.4.pdf`）

| 内容 | PDF 页码 |
|---|---|
| Section 3.2.1 Dataset-level Metadata（`NV` 官方 Keys） | 19 |
| Section 6.3.6 Morphology (`MO`) Decommissioning Update | 285 |
| Section 6.3.7.1 Generic Morphology/Physiology Specification | 285–286 |
| Section 6.3.7.4 `NV` Description & 42-Variable Specification | 294–296 |
| `NV` Assumptions 1–2 | 296 |
| `NV` Example 1（PET/PET-CT `SUVR` + `SUPPNV.REFREG` + `RELREC`） | 296–297 |
| `NV` Example 2（VEP 10 行 + `NVORNRLO`/`NVORNRHI`/`NVNRIND`） | 297–298 |
| Appendix E Revision History（`MO` 退役 / 移除域版本号） | 452–453 |

---

## 12. 进阶自测题（7 题，点击展开答案）

> [!question]- 题 1：视觉诱发电位（VEP）检查的是“眼睛受光刺激后的反应”，它应该放 `OE` 还是 `NV`？`NVMETHOD` 填什么？
> 放 **`NV`**（反射视觉神经通路的电生理传导功能），且 IG Example 2 明确要求 **`NVMETHOD = "EEG"`**、`NVCAT = "VISUAL EVOKED POTENTIAL"`。眼球结构/视力才放 [[OE_眼科检查]]。

> [!question]- 题 2：`NV` 的标准变量和 `CV`/`MK` 都是 42 个，请问具体差在哪两个字段和哪一个 Core 属性上？
> `NV` **多了 `FOCID`**、**少了 `NVPOS`**；而且 `NV` 的 **`NVLOBXFL` 是 `Perm`**（`CV`/`MK` 均为 `Exp`）。

> [!question]- 题 3：脑电图（EEG）、心电图（ECG）、认知量表（MMSE/MoCA）、脑脊液生化分别进哪个域？
> EEG → **`NV`**；ECG → **[[EG_心电图检查]]**；MMSE/MoCA → **[[QS_问卷]]**；脑脊液生化 → **[[LB_实验室检查]]**。

> [!question]- 题 4：IG 3.4 `NV` Example 1 中，`SUVR` 的参考脑区（如 `CEREBELLUM`、`PONS`）和 PET 示踪剂给药信息分别放在哪里？
> 参考脑区放 **`SUPPNV`**（`QNAM = "REFREG"`, `QLABEL = "Reference Region"`）；放射性示踪剂给药放 **[[AG_操作剂]]**；第 297 页原例通过 `RELREC` 用 `NVLNKID` ↔ `PRLNKID` ↔ `AGLNKID` 关联。新建一对多关系时见第 1.5 节勘误，NV 组侧用 `NVLNKGRP`。

> [!question]- 题 5：IG 3.4 `NV` Example 1（PDF p.296）`nv.xpt` 的第 2 行藏着一个印刷瑕疵，生产中应该怎么避免？
> 第 2 行 `AD01-101` 的 `CINGULATE CORTEX POSTERIOR` 记录中，`NVORRES = 1.17`、`NVSTRESC = 1.17`，原文 **`NVSTRESN` 漏印为空**。实际生产必须填写 `NVSTRESN = 1.17`，并用自动化 QC 检查“数值型 `NVSTRESC` 必须同步有 `NVSTRESN`”。

> [!question]- 题 6：`SPDEVID`、`NVORNRLO`、`NVORNRHI`、`NVNRIND` 在 `NV` 的 42 变量核心规范表里吗？能不能用？
> **不在**核心规范表中，但在 **IG Example 1 & 2 中明文使用**（依据 Assumption 2 允许添加任意 Identifiers 与 Findings 通用限定变量），只需在 Define-XML 中规范声明即可。

> [!question]- 题 7：脑部 MRI 测量的“海马体积”和“皮层厚度”在 SDTMIG v3.4 中应该放 `MO` 还是 `NV`？
> 放 **`NV`**！`MO` 在 v3.4 已正式退役（Section 6.3.6），`NV` 同时承担神经系统的形态学与生理学发现。

---

## 相关笔记

- [[00_SDTM教程总索引]]
- [[MO_形态学]]（v3.4 已退役）
- [[CV_心血管系统发现]] ｜ [[MK_肌肉骨骼系统发现]]
- [[PR_操作与程序]] ｜ [[AG_操作剂]] ｜ [[DI_器械标识]]
- [[EG_心电图检查]] ｜ [[OE_眼科检查]] ｜ [[QS_问卷]] ｜ [[PE_体格检查]] ｜ [[LB_实验室检查]]
- [[AE_不良事件]] ｜ [[MH_病史]] ｜ [[DM_人口学]]
- [[SUPP_补充限定]] ｜ [[RELREC_记录关系]]
- [[09_DefineXML与Pinnacle21]] ｜ [[10_版本差异_v3.3与v3.4]]
