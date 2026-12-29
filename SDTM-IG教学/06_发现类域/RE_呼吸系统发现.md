---
title: RE 呼吸系统发现（Respiratory System Findings）
tags:
  - SDTM
  - SDTMIG34
  - 发现类
  - 身体系统域
  - RE
  - Spec参考
category: 发现类域
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
related:
  - "[[00_SDTM教程总索引]]"
  - "[[MO_形态学]]"
  - "[[DM_人口学]]"
  - "[[AG_操作剂]]"
  - "[[CM_合并用药]]"
  - "[[PR_操作与程序]]"
  - "[[VS_生命体征]]"
  - "[[LB_实验室检查]]"
  - "[[MB_微生物学样本]]"
  - "[[MS_微生物药敏]]"
  - "[[DI_器械标识]]"
  - "[[SUPP_补充限定]]"
  - "[[RELREC_记录关系]]"
created: 2026-12-06
updated: 2026-12-20
---

# RE 呼吸系统发现（Respiratory System Findings）

> 域规范表 [IG 第 308 页](../../SDTMIG_v3.4.pdf#page=308) 至 [IG 第 310 页](../../SDTMIG_v3.4.pdf#page=310) · [来源索引](../../SDTMIG_v3.4_来源索引.md) · [变量与数据集出处](../../SDTMIG_v3.4_来源文件/变量逐行出处.md)
> 页码对应 IG 原表。中文释义、来源候选项、长度和项目示例包含教学补充。

> [!summary] 定位：写 RE Spec 的单点参考手册（无需再翻 IG 3.4）
> - `RE` 是 **SDTMIG v3.4 Section 6.3.7.7（PDF p.308–312）** 定义的身体系统发现域，承载**呼吸系统（鼻、咽、喉、气管、支气管和肺）**的**生理学与形态学发现**（肺功能 FEV1/FVC/PEF/DLCO、预计值百分比 `FEV1PP`/`FVCPP`、支气管激发/舒张可逆性试验等）。
> - **v3.4 关键变化**：① `MO`（Morphology）域正式退役（Section 6.3.6, p.285），**呼吸系统形态学 + 生理学发现全部统一归入 `RE`**；② **`RE` 显式内置 `SPDEVID`**（关联 `DI`/`DU`）与**预计值三件套 `REORREF`/`RESTREFC`/`RESTREFN`**（无 `--ORNRLO`/`--ORNRHI`）；③ 支气管舒张可逆性试验与 **`AG` / `CM` / `DI` / `RELREC` 联动**（参见 IG §6.1.1 AG Ex2, p.96–97）。
> - 本文完整收录 Section 6.3.7.1 对比、**47 个标准变量逐字规范（Req 6 / Exp 5 / Perm 36；Char 38 / Num 9）**、CT 摘要、3 条 Assumptions、**2 个 RE 官方案例 + 1 个 AG/CM/RE/DI/RELREC 支气管舒张联表案例**、Spec 要点、跨表勾稽、P21/cSDRG 模板、v3.4 vs v3.3 差异、页码速查与 7 道自测题。
> - Excel 可直接复制粘贴的 Spec 模板：[RE_Variables_IG34.csv](../11_Spec模板库/RE_Variables_IG34.csv)（47 标准变量，UTF-8 BOM）。

分类：发现类域（身体系统形态/生理组 Section 6.3.7） ｜ 总索引：[[00_SDTM教程总索引]] ｜ 姊妹域：[[CV_心血管系统发现]]、[[MK_肌肉骨骼系统发现]]、[[NV_神经系统发现]]、[[OE_眼科检查]]、[[RP_生殖系统发现]]、[[UR_泌尿系统发现]]

---

## 1. RE 定位与边界（放什么 / 不放什么）

**IG 3.4 官方定义**（p.308）：
> *A findings domain that contains physiological and morphological findings related to the respiratory system, including the organs that are involved in breathing such as the nose, throat, larynx, trachea, bronchi and lungs.*

**核心判准**：SDTM 按“**测法与来源**”而非单纯“器官”分域——常规床旁生命体征去 `VS`，血液/痰液标本检测去 `LB`/`MB`，呼吸系统**诊断性功能/形态检查结果**（肺功能仪、体描仪、弥散、影像形态测量）才进 `RE`。

| ✅ 放 RE（生理学 + 形态学） | ❌ 不放 RE（应放哪里） |
|---|---|
| 肺量计检查（spirometry）：`FEV1`、`FVC`、`FEV1/FVC`、`PEF` | 呼吸频率（RR）、血氧饱和度（SpO2）、体温 → [[VS_生命体征]] |
| 预计值百分比：`FEV1PP`、`FVCPP`（独立 test，不填 `REORREF`） | 动脉血气（PaO2、PaCO2、pH） → [[LB_实验室检查]] |
| 支气管舒张可逆性试验 / 支气管激发试验结果（`FEV1`、可逆率 `PTCREV`） | 支气管激发/舒张试验中**吸入的过敏原或沙丁胺醇** → [[AG_操作剂]]（检查前治疗用短效支扩剂 → [[CM_合并用药]]） |
| 弥散功能（DLCO）、肺容积（TLC/RV）、呼吸肌力（MIP/MEP）、气道阻力、FeNO | 肺功能检查的**操作执行过程**（是否完成、操作时间、麻醉/准备） → [[PR_操作与程序]] |
| 呼吸系统影像的形态学测量（原 `MO` 域肺体积、气道壁厚度等） | 肺功能仪、峰流速仪型号/序列号与**参考方程设置**（如 NHANES III） → [[DI_器械标识]] / `DU` |
| 呼吸系统检查总体判读（正常/异常） | 痰液微生物培养与药敏 → [[MB_微生物学样本]] / [[MS_微生物药敏]] |
| | 哮喘急性发作、慢阻肺加重、呼吸困难等事件 → [[AE_不良事件]]；既往史 → [[MH_病史]] |
| | 咳嗽/呼吸困难症状问卷（CAT、mMRC、SGRQ） → [[QS_问卷]] |
| | 肺部肿瘤病灶识别与测量 → [[TU_肿瘤识别]] / [[TR_肿瘤结果]] |

> [!tip] 零基础速记：“预计值”不是“正常范围”
> 肺功能报告通常给出“实测值 2.73 L”和“按年龄/身高/性别算出的预计值（Predicted）3.37 L”，以及仪器直接输出的“占预计值百分比 81%”。
> - `FEV1` 行：`REORRES = "2.73"`、`REORREF = "3.37"`（预计值）；
> - `FEV1PP` 行：`REORRES = "81"`、`REORRESU = "%"`、**`REORREF` 留空**（没有“预计值的预计值”！）；
> - **`RE` 专表本身没有 `REORNRLO`/`REORNRHI`/`RESTNRLO`/`RESTNRHI`！** 切勿造列或把预计值塞进正常范围列。

---

## 2. 数据集级元数据与物理结构（Datasets Spec 直接抄）

### 2.1 `Datasets` 表标准元数据（Section 3.2.1 p.19 & Section 6.3.7.7 p.308）

| 元数据属性 | 标准取值 | 备注 |
|---|---|---|
| Dataset Name | `RE` | 域缩写大写 |
| Filename | `re.xpt` | SAS Transport V5 小写 |
| Dataset Label | `Respiratory System Findings` | 27 字符（≤40） |
| Class | `FINDINGS` | 发现类（Section 6.3.7 形态/生理组） |
| Structure | `One record per finding or result per time point per visit per subject` | 每个受试者、每次访视、每个时点、每项发现/结果一行 |
| Purpose | `Tabulation` | 制表数据集 |
| Repeating | `Yes` | 受试者内多行 |
| IsReferenceData | `No` | 受试者级数据 |
| Primary Keys | `STUDYID`, `USUBJID`, `VISITNUM`, `RETESTCD`, `RETPTNUM`, `REREPNUM` | **共 6 个字段**（Section 3.2.1 官方表 p.19） |
| 配套数据集 | `SUPPRE`（`suppre.xpt`）、`DI`/`DU`、`RELREC` | 最佳结果标志 `REBRESFL`、不达标原因 `REIRESFL`/`REIRREA1`/`REIRREA2` 放 `SUPPRE` |
| 标准变量总数 | **47 个** | **Req 6 / Exp 5 / Perm 36**；**Char 38 / Num 9** |

### 2.2 `RE` 与通用表（6.3.7.1）及姊妹域核心差异

| 对比项 | Section 6.3.7.1 通用表（p.286） | `RE` 专表（p.308–310） | `OE` 专表（p.299–301） | `RP` 专表（p.305–306） |
|---|---|---|---|---|
| **总标准变量数** | 12 个骨架 | **47 个** | **52 个** | **36 个** |
| **`SPDEVID`** | 未单列 | **显式收录**（Perm，Identifier） | 无 | 无 |
| **预计值 vs 正常范围** | 未单列 | **预计值 3 列**（`REORREF`/`RESTREFC`/`RESTREFN`） | 正常范围 7 列（无 `ORREF`） | 两者皆无 |
| **`REREPNUM` / `REPOS`** | 未单列 | **全部具备**（`REREPNUM` 入官方 Keys） | 有 `OEREPNUM`，无 `OEPOS` | 两者皆无 |
| **`--LOBXFL` / `--DY` Core** | 均为 `Exp` | `RELOBXFL=Exp`、**`REDY=Perm`** | 均为 `Exp` | 均为 `Perm` |
| **官方 Keys（p.19）** | 无时间点骨架 | `STUDYID, USUBJID, VISITNUM, RETESTCD, RETPTNUM, REREPNUM` | 14 个字段 | 5 个字段（含 `DOMAIN`） |

---

## 3. 47 个标准变量全量规范表（Variables Spec 直接抄）

按 **SDTMIG v3.4 PDF p.308–310** 官方物理顺序逐字核对，**Req 6 / Exp 5 / Perm 36**，**Num 9**（`RESEQ`、`RESTRESN`、`RESTREFN`、`REREPNUM`、`VISITNUM`、`VISITDY`、`TAETORD`、`REDY`、`RETPTNUM`）、**Char 38**。

> 整列复制粘贴直接打开：[RE_Variables_IG34.csv](../11_Spec模板库/RE_Variables_IG34.csv)（UTF-8 with BOM）。

### 3.1 标识类（Identifier，10 个）

| # | Variable Name | Variable Label | Type | Controlled Terms / Format | Role | Core | 说明与 Spec 要点 |
|---:|---|---|---|---|---|---|---|
| 1 | `STUDYID` | Study Identifier | Char | | Identifier | **Req** | 研究唯一编号，全库一致 [IG 第 308 页](../../SDTMIG_v3.4.pdf#page=308) |
| 2 | `DOMAIN` | Domain Abbreviation | Char | `RE` | Identifier | **Req** | 固定填 `RE` [IG 第 308 页](../../SDTMIG_v3.4.pdf#page=308) |
| 3 | `USUBJID` | Unique Subject Identifier | Char | | Identifier | **Req** | 全局唯一受试者号，须存在于 [[DM_人口学]] [IG 第 308 页](../../SDTMIG_v3.4.pdf#page=308) |
| 4 | `SPDEVID` | Sponsor Device Identifier | Char | | Identifier | Perm | ★ 显式收录：标识肺量计/峰流速仪，指向 `DI`/`DU`（Assumption 2） [IG 第 308 页](../../SDTMIG_v3.4.pdf#page=308) |
| 5 | `RESEQ` | Sequence Number | **Num** | | Identifier | **Req** | 受试者内唯一数值（可含小数、不必从 1 开始） [IG 第 308 页](../../SDTMIG_v3.4.pdf#page=308) |
| 6 | `REGRPID` | Group ID | Char | | Identifier | Perm | 域内编组（如 `AG` Ex2 中用 `RV1` 绑定 `RELREC`） [IG 第 308 页](../../SDTMIG_v3.4.pdf#page=308) |
| 7 | `REREFID` | Reference ID | Char | | Identifier | Perm | 内部/外部检查流水号 [IG 第 308 页](../../SDTMIG_v3.4.pdf#page=308) |
| 8 | `RESPID` | Sponsor-Defined Identifier | Char | | Identifier | Perm | CRF 预印行号或数据库行标识 [IG 第 308 页](../../SDTMIG_v3.4.pdf#page=308) |
| 9 | `RELNKID` | Link ID | Char | | Identifier | Perm | 跨域 1:1 或 1:N 关联键（常对接 `PR.PRLNKID`） [IG 第 308 页](../../SDTMIG_v3.4.pdf#page=308) |
| 10 | `RELNKGRP` | Link Group | Char | | Identifier | Perm | 跨域多对一关联键（注意 Label 无 `ID` 后缀） [IG 第 308 页](../../SDTMIG_v3.4.pdf#page=308) |

### 3.2 主题与分组类（Topic / Synonym / Grouping Qualifier，4 个）

| # | Variable Name | Variable Label | Type | Controlled Terms / Format | Role | Core | 说明与 Spec 要点 |
|---:|---|---|---|---|---|---|---|
| 11 | `RETESTCD` | Short Name of Respiratory Test | Char | `(RETESTCD)` | Topic | **Req** | ≤8 字符，仅字母/数字/下划线，不以数字开头（如 `FEV1`、`FVC`、`FEV1PP`、`FVCPP`、`PEF`、`PTCREV`） [IG 第 308 页](../../SDTMIG_v3.4.pdf#page=308) |
| 12 | `RETEST` | Name of Respiratory Test | Char | `(RETEST)` | Synonym Qualifier | **Req** | ≤40 字符，与 `RETESTCD` 一一对应 [IG 第 308 页](../../SDTMIG_v3.4.pdf#page=308) |
| 13 | `RECAT` | Category for Respiratory Test | Char | | Grouping Qualifier | Perm | 检查大类（规范表 CT 列为空；如 `SPIROMETRY`、`LUNG VOLUMES`、`DIFFUSION`） [IG 第 308 页](../../SDTMIG_v3.4.pdf#page=308) |
| 14 | `RESCAT` | Subcategory for Respiratory Test | Char | | Grouping Qualifier | Perm | 细分小类 [IG 第 308 页](../../SDTMIG_v3.4.pdf#page=308) |

### 3.3 结果、体位与参考（预计）值类（Record / Result / Variable Qualifier，9 个）

| # | Variable Name | Variable Label | Type | Controlled Terms / Format | Role | Core | 说明与 Spec 要点 |
|---:|---|---|---|---|---|---|---|
| 15 | `REPOS` | Position of Subject During Observation | Char | `(POSITION)` | Record Qualifier | Perm | 检查体位（`SUPINE`、`STANDING`、`SITTING`） [IG 第 308 页](../../SDTMIG_v3.4.pdf#page=308) |
| 16 | `REORRES` | Result or Finding in Original Units | Char | | Result Qualifier | **Exp** | 原始实测结果（字符型） [IG 第 308 页](../../SDTMIG_v3.4.pdf#page=308) |
| 17 | `REORRESU` | Original Units | Char | `(UNIT)` | Variable Qualifier | Perm | `REORRES` 和 `REORREF` 的原始单位（如 `L`、`L/s`、`%`） [IG 第 308 页](../../SDTMIG_v3.4.pdf#page=308) |
| 18 | `REORREF` | Reference Result in Original Units | Char | | Variable Qualifier | Perm | ★ 连续测量参考值/预计值（仅连续数值填；`FEV1PP` 等百分比项目留空） [IG 第 308 页](../../SDTMIG_v3.4.pdf#page=308) |
| 19 | `RESTRESC` | Character Result/Finding in Std Format | Char | | Result Qualifier | **Exp** | 标准化字符结果；数值结果同步写 `RESTRESN` [IG 第 308 页](../../SDTMIG_v3.4.pdf#page=308) |
| 20 | `RESTRESN` | Numeric Result/Finding in Standard Units | **Num** | | Result Qualifier | Perm | 标准化数值结果 [IG 第 308 页](../../SDTMIG_v3.4.pdf#page=308) |
| 21 | `RESTRESU` | Standard Units | Char | `(UNIT)` | Variable Qualifier | Perm | `RESTRESC`、`RESTRESN`、`RESTREFN` 的标准单位 [IG 第 309 页](../../SDTMIG_v3.4.pdf#page=309) |
| 22 | `RESTREFC` | Character Reference Result | Char | | Variable Qualifier | Perm | 由 `REORREF` 转换的字符型参考值（注：IG Notes 原文仍用泛型 `--ORREF`） [IG 第 309 页](../../SDTMIG_v3.4.pdf#page=309) |
| 23 | `RESTREFN` | Numeric Reference Result in Std Units | **Num** | | Variable Qualifier | Perm | 标准单位下的数值参考值/预计值（仅连续测量填） [IG 第 309 页](../../SDTMIG_v3.4.pdf#page=309) |

### 3.4 记录限定、部位、方法与评估者类（Record / Variable Qualifier，12 个）

| # | Variable Name | Variable Label | Type | Controlled Terms / Format | Role | Core | 说明与 Spec 要点 |
|---:|---|---|---|---|---|---|---|
| 24 | `RESTAT` | Completion Status | Char | `(ND)` | Record Qualifier | Perm | `NOT DONE` 或空；`REORRES` 非空时必须为空 [IG 第 309 页](../../SDTMIG_v3.4.pdf#page=309) |
| 25 | `REREASND` | Reason Not Done | Char | | Record Qualifier | Perm | 未做原因（如 `BROKEN EQUIPMENT`、`SUBJECT REFUSED`），与 `RESTAT="NOT DONE"` 配套 [IG 第 309 页](../../SDTMIG_v3.4.pdf#page=309) |
| 26 | `RELOC` | Location Used for the Measurement | Char | `(LOC)` | Record Qualifier | Perm | 解剖位置（如 `LUNG`、`BRONCHUS`） [IG 第 309 页](../../SDTMIG_v3.4.pdf#page=309) |
| 27 | `RELAT` | Laterality | Char | `(LAT)` | Variable Qualifier | Perm | 侧别（`RIGHT`、`LEFT`） [IG 第 309 页](../../SDTMIG_v3.4.pdf#page=309) |
| 28 | `REDIR` | Directionality | Char | `(DIR)` | Variable Qualifier | Perm | 方位（`ANTERIOR`、`LOWER`、`PROXIMAL`） [IG 第 309 页](../../SDTMIG_v3.4.pdf#page=309) |
| 29 | `REMETHOD` | Method of Test or Examination | Char | `(METHOD)` | Record Qualifier | Perm | 检查方法（如 `SPIROMETRY`、`PLETHYSMOGRAPHY`） [IG 第 309 页](../../SDTMIG_v3.4.pdf#page=309) |
| 30 | `RELOBXFL` | Last Observation Before Exposure Flag | Char | `(NY)` | Record Qualifier | **Exp** | `DM.RFXSTDTC` 前最后一次非缺失观测填 `Y`，否则空 [IG 第 309 页](../../SDTMIG_v3.4.pdf#page=309) |
| 31 | `REBLFL` | Baseline Flag | Char | `(NY)` | Record Qualifier | Perm | 向后兼容基线标志；权威分析基线在 ADaM [IG 第 309 页](../../SDTMIG_v3.4.pdf#page=309) |
| 32 | `REDRVFL` | Derived Flag | Char | `(NY)` | Record Qualifier | Perm | 派生记录标志；为 `Y` 时 `REORRES` 可空 [IG 第 309 页](../../SDTMIG_v3.4.pdf#page=309) |
| 33 | `REEVAL` | Evaluator | Char | `(EVAL)` | Record Qualifier | Perm | 主观判读评价者角色（`ADJUDICATION COMMITTEE`、`INDEPENDENT ASSESSOR`、`RADIOLOGIST`） [IG 第 309 页](../../SDTMIG_v3.4.pdf#page=309) |
| 34 | `REEVALID` | Evaluator Identifier | Char | `(MEDEVAL)` | Variable Qualifier | Perm | 同角色多评估者区分（`RADIOLOGIST1`、`RADIOLOGIST2`） [IG 第 309 页](../../SDTMIG_v3.4.pdf#page=309) |
| 35 | `REREPNUM` | Repetition Number | **Num** | | Record Qualifier | Perm | 同一时间窗内重复用力序号（如 Ex2 的 1–4）；已入官方 Keys [IG 第 309 页](../../SDTMIG_v3.4.pdf#page=309) |

### 3.5 时间类（Timing，12 个）

| # | Variable Name | Variable Label | Type | Controlled Terms / Format | Role | Core | 说明与 Spec 要点 |
|---:|---|---|---|---|---|---|---|
| 36 | `VISITNUM` | Visit Number | **Num** | | Timing | **Exp** | 访视编号（排序用） [IG 第 309 页](../../SDTMIG_v3.4.pdf#page=309) |
| 37 | `VISIT` | Visit Name | Char | | Timing | Perm | 方案定义访视名称 [IG 第 309 页](../../SDTMIG_v3.4.pdf#page=309) |
| 38 | `VISITDY` | Planned Study Day of Visit | **Num** | | Timing | Perm | 计划访视日（相对 `DM.RFSTDTC`） [IG 第 309 页](../../SDTMIG_v3.4.pdf#page=309) |
| 39 | `TAETORD` | Planned Order of Element within Arm | **Num** | | Timing | Perm | 评估所属元素在臂内的计划顺序 [IG 第 309 页](../../SDTMIG_v3.4.pdf#page=309) |
| 40 | `EPOCH` | Epoch | Char | `(EPOCH)` | Timing | Perm | 评估所属试验阶段 [IG 第 309 页](../../SDTMIG_v3.4.pdf#page=309) |
| 41 | `REDTC` | Date/Time of Collection | Char | `ISO 8601 datetime or interval` | Timing | **Exp** | 检查/测试实际日期时间（ISO 8601） [IG 第 309 页](../../SDTMIG_v3.4.pdf#page=309) |
| 42 | `REDY` | Study Day of Visit/Collection/Exam | **Num** | | Timing | Perm | 相对 `DM.RFSTDTC` 整数研究日，无 0（★ 专表为 `Perm`） [IG 第 309 页](../../SDTMIG_v3.4.pdf#page=309) |
| 43 | `RETPT` | Planned Time Point Name | Char | | Timing | Perm | 计划时点名称（如 `START`、`5 MINUTES POST`、`PRE-BRONCHODILATOR ADMINISTRATION`） [IG 第 309 页](../../SDTMIG_v3.4.pdf#page=309) |
| 44 | `RETPTNUM` | Planned Time Point Number | **Num** | | Timing | Perm | 计划时点编号（排序用）；已入官方 Keys [IG 第 310 页](../../SDTMIG_v3.4.pdf#page=310) |
| 45 | `REELTM` | Planned Elapsed Time from Time Point Ref | Char | `ISO 8601 duration` | Timing | Perm | 相对 `RETPTREF` 的计划经过时长（如 `-PT15M`、`PT8H`、`-PT5M`、`PT20M`） [IG 第 310 页](../../SDTMIG_v3.4.pdf#page=310) |
| 46 | `RETPTREF` | Time Point Reference | Char | | Timing | Perm | 固定参考点名称（如 `PREVIOUS DOSE`、`BRONCHODILATOR ADMINISTRATION`） [IG 第 310 页](../../SDTMIG_v3.4.pdf#page=310) |
| 47 | `RERFTDTC` | Date/Time of Reference Time Point | Char | `ISO 8601 datetime or interval` | Timing | Perm | 参考点的实际日期时间（舒张试验中精确对齐 `AG.AGSTDTC`） [IG 第 310 页](../../SDTMIG_v3.4.pdf#page=310) |

> [!note] 明确通常不使用的 Findings 通用限定变量（Assumption 3, p.310）
> `--MODIFY`、`--BODSYS`、`--FAST`（注：可按需追加 `RECLSIG` 等其他合法 Findings 通用限定变量）。

---

## 4. 受控术语（CT）摘要与常用 `SUPPRE` 清单

### 4.1 绑定代码表摘要

| 变量 | Codelist | 可扩展性 | 高频标准值示例（IG 3.4 正文与 Examples） |
|---|---|---|---|
| `DOMAIN` | 固定值 | 非可扩展 | `RE` |
| `RETESTCD` / `RETEST` | `(RETESTCD)` / `(RETEST)` | 可扩展（核对最新 CT） | `FEV1` / `Forced Expiratory Volume in 1 Second`、`FVC` / `Forced Vital Capacity`、`FEV1PP` / `Percent Predicted FEV1`、`FVCPP` / `Percent Predicted Forced Vital Capacity`、`PEF` / `Peak Expiratory Flow`、`PTCREV` / `Percentage Reversibility`（见 AG Ex2） |
| `REPOS` | `(POSITION)` | 可扩展 | `SITTING`、`STANDING`、`SUPINE` |
| `REORRESU` / `RESTRESU` | `(UNIT)` | 可扩展 | `L`、`L/s`、`%`、`mL/min/mmHg` |
| `RELOC` / `RELAT` / `REDIR` | `(LOC)` / `(LAT)` / `(DIR)` | 可扩展 | `LUNG`、`BRONCHUS`；`RIGHT`、`LEFT`；`ANTERIOR`、`LOWER`、`PROXIMAL` |
| `REMETHOD` | `(METHOD)` | 可扩展 | `SPIROMETRY`、`PLETHYSMOGRAPHY` |
| `RESTAT` | `(ND)` | 非可扩展 | `NOT DONE` 或空 |
| `RELOBXFL` / `REBLFL` / `REDRVFL` | `(NY)` | 非可扩展（此处限 `Y` 或空） | `Y` 或空 |
| `REEVAL` / `REEVALID` | `(EVAL)` / `(MEDEVAL)` | 可扩展 | `ADJUDICATION COMMITTEE`、`INDEPENDENT ASSESSOR`、`RADIOLOGIST`；`RADIOLOGIST1` |
| `DI.DIPARMCD` / `DU.DUTESTCD` | 器械域 CT | 可扩展 | `DEVTYPE` / `TYPE`（`SPIROMETER`, `PEAK FLOW METER`）、`SPIREFEQ`（`NHANES III` 参考方程） |

常用通用代码表见 [[CT_通用_基础受控术语]]。

### 4.2 官方 Example 2 的 `SUPPRE` 补充限定词（p.312）

| `QNAM`（已加 `RE` 前缀） | `QLABEL` | `IDVAR` | `QVAL` 示例 | 用途说明 |
|---|---|---|---|---|
| `REBRESFL` | `Best Result Flag` | `RESEQ` | `Y` | 标记多次用力中最佳的一次（Ex2 `RESEQ=1`） |
| `REIRESFL` | `Inadequate Results Flag` | `RESEQ` | `Y` | 标记不达标的吹气尝试（Ex2 `RESEQ=4`） |
| `REIRREA1` | `Inadequate Result Reason 1` | `RESEQ` | `COUGHING WAS DETECTED IN THE FIRST PART OF THE EXPIRATION` | 不达标原因 1 |
| `REIRREA2` | `Inadequate Result Reason 2` | `RESEQ` | `FEV1 REPEATABILITY IS UNACCEPTABLE` | 不达标原因 2 |

---

## 5. IG 3.4 官方 Assumptions 精讲（PDF p.310）

1. **Assumption 1（`RE` 与 `PR` 分界）**：`RE` 承载呼吸系统诊断性操作（如肺量计检查）的**结果/发现**；如果采集了操作**执行过程**信息，应提交至 **Procedures (`PR`)** 域。
2. **Assumption 2（`SPDEVID` 与器械域联动）**：许多呼吸系统评估依赖设备。只要收集了设备信息或使用设置，就应在记录中填 **`SPDEVID`**，并参考 **SDTMIG-MD**（医疗器械实施指南）提交 **`DI`/`DU`** 域。
3. **Assumption 3（可扩展与通常不用的变量）**：允许追加任意 Identifiers、Timing 或 Findings 通用限定变量，但通常不使用 **`--MODIFY`、`--BODSYS`、`--FAST`**。

---

## 6. IG 3.4 官方 Examples 全量精编（含 `AG` 支气管舒张联表）

### Example 1：仅提交最佳结果 + 预计值 `REORREF` + `DI`/`DU`（PDF p.310–311）

> 因原始与标准单位一致，IG 原文以 `...` 略去 `RESTRESC`/`RESTRESN`/`RESTRESU`/`RESTREFN` 展示；**真实提交数据集仍必须完整填充这 4 列**。

**`re.xpt`**

| Row | STUDYID | DOMAIN | USUBJID | SPDEVID | RESEQ | RETESTCD | RETEST | REORRES | REORRESU | REORREF | ... | VISITNUM | VISIT | REDTC |
|---:|---|---|---|---|---:|---|---|---|---|---|---|---:|---|---|
| 1 | XYZ | RE | XYZ-001-001 | ABC001 | 1 | FEV1 | Forced Expiratory Volume in 1 Second | 2.73 | L | 3.37 | ... | 2 | VISIT 2 | 2013-06-30 |
| 2 | XYZ | RE | XYZ-001-001 | ABC001 | 2 | FVC | Forced Vital Capacity | 3.91 | L | 3.86 | ... | 2 | VISIT 2 | 2013-06-30 |
| 3 | XYZ | RE | XYZ-001-001 | ABC001 | 3 | FEV1PP | Percent Predicted FEV1 | 81 | % | | ... | 2 | VISIT 2 | 2013-06-30 |
| 4 | XYZ | RE | XYZ-001-001 | ABC001 | 4 | FVCPP | Percent Predicted Forced Vital Capacity | 101.3 | % | | ... | 2 | VISIT 2 | 2013-06-30 |
| 5 | XYZ | RE | XYZ-001-001 | DEF999 | 5 | PEF | Peak Expiratory Flow | 6.11 | L/s | 7.33 | ... | 4 | VISIT 4 | 2013-07-17 |

**`di.xpt`**

| Row | STUDYID | DOMAIN | SPDEVID | DISEQ | DIPARMCD | DIPARM | DIVAL |
|---:|---|---|---|---:|---|---|---|
| 1 | XYZ | DI | ABC001 | 1 | DEVTYPE | Device Type | SPIROMETER |
| 2 | XYZ | DI | DEF999 | 1 | DEVTYPE | Device Type | PEAK FLOW METER |

**`du.xpt`**（全研究所有受试者共用同一参考方程，故 **`USUBJID` 留空**）

| Row | STUDYID | DOMAIN | USUBJID | SPDEVID | DUSEQ | DUTESTCD | DUTEST | DUORRES |
|---:|---|---|---|---|---:|---|---|---|
| 1 | XYZ | DU | | ABC001 | 1 | SPIREFEQ | Spirometric Reference Equation | NATIONAL HEALTH NUTRITION EXAMINATION SURVEY (NHANES) III |

### Example 2：4 次用力尝试 `REREPNUM` + 最佳/不达标 `SUPPRE`（PDF p.311–312）

> **IG 原文疑点核对提示**：正文（p.311）说明中写的是无前缀 `BRESFL`/`IRESFL`/`IRREA1`/`IREEA2`（且有拼写错 `IREEA2`），但 **`suppre.xpt` 表中已按 v3.4 规范统一加上 `RE` 前缀**（`REBRESFL`/`REIRESFL`/`REIRREA1`/`REIRREA2`）；另正文提到 "Rows 2-4" 有不达标标志，但表格仅列出了 `RESEQ=4`（Row 4）。写 Spec 以表格前缀规范为准！

**`re.xpt`**

| Row | STUDYID | DOMAIN | USUBJID | SPDEVID | RESEQ | RETESTCD | RETEST | REORRES | REORRESU | RESTRESN | RESTRESU | REREPNUM | VISITNUM | VISIT | REDTC |
|---:|---|---|---|---|---:|---|---|---|---|---:|---|---:|---:|---|---|
| 1 | XYZ | RE | XYZ-001-001 | ABC001 | 1 | FEV1 | Forced Expiratory Volume in 1 Second | 1.94 | L | 1.94 | L | 1 | 2 | VISIT 2 | 2013-04-23 |
| 2 | XYZ | RE | XYZ-001-001 | ABC001 | 2 | FEV1 | Forced Expiratory Volume in 1 Second | 1.88 | L | 1.88 | L | 2 | 2 | VISIT 2 | 2013-04-23 |
| 3 | XYZ | RE | XYZ-001-001 | ABC001 | 3 | FEV1 | Forced Expiratory Volume in 1 Second | 1.88 | L | 1.88 | L | 3 | 2 | VISIT 2 | 2013-04-23 |
| 4 | XYZ | RE | XYZ-001-001 | ABC001 | 4 | FEV1 | Forced Expiratory Volume in 1 Second | 1.57 | L | 1.57 | L | 4 | 2 | VISIT 2 | 2013-04-23 |

**`suppre.xpt`**

> 下例保留旧写法 `QORIG=CRF`。配合 Define-XML 2.1 时，这些直接采集的值用 `Collected`。

| Row | STUDYID | RDOMAIN | USUBJID | IDVAR | IDVARVAL | QNAM | QLABEL | QVAL | QORIG | QEVAL |
|---:|---|---|---|---|---|---|---|---|---|---|
| 1 | XYZ | RE | XYZ-001-001 | RESEQ | 1 | REBRESFL | Best Result Flag | Y | CRF | |
| 2 | XYZ | RE | XYZ-001-001 | RESEQ | 4 | REIRESFL | Inadequate Results Flag | Y | CRF | |
| 3 | XYZ | RE | XYZ-001-001 | RESEQ | 4 | REIRREA1 | Inadequate Result Reason 1 | COUGHING WAS DETECTED IN THE FIRST PART OF THE EXPIRATION | CRF | |
| 4 | XYZ | RE | XYZ-001-001 | RESEQ | 4 | REIRREA2 | Inadequate Result Reason 2 | FEV1 REPEATABILITY IS UNACCEPTABLE | CRF | |

### 跨章联表案例：支气管扩张可逆性 / 激发试验（`CM + AG + RE + DI + RELREC`，IG §6.1.1 p.96–97）

完整 `cm.xpt`/`ag.xpt`/`di.xpt` 详见 **[[AG_操作剂]] Example 2**。此处突出 `RE` 侧如何与 `AG`/`CM`/`RELREC` 精确联动：

- **`CM`（检查前 4 小时用药询问，治疗目的）**：`CMSPID="RV1"`, `CMTRT="SHORT-ACTING BRONCHODILATOR"`, `CMPRESP="Y"`, `CMOCCUR="N"`, `CMEVLINT="-PT4H"`
- **`AG`（检查中施用沙丁胺醇，操作剂目的）**：`AGSPID="RV1"`, `AGTRT="ALBUTEROL"`, `AGDOSE=2`, `AGDOSU="PUFF"`, `AGROUTE="RESPIRATORY (INHALATION)"`, **`AGSTDTC="2013-06-18T10:05"`**
- **`RE`（给药前后肺功能 + 可逆率）**：`REGRPID="RV1"`，**`RERFTDTC="2013-06-18T10:05"` 精确对齐 `AG.AGSTDTC`**！

| Row | RESEQ | REGRPID | SPDEVID | RETESTCD | RETEST | REORRES | REORRESU | RESTRESN | RESTRESU | REDTC | RETPT | RETPTNUM | REELTM | RETPTREF | RERFTDTC |
|---:|---|---|---|---|---|---|---|---:|---|---|---|---|---:|---|---|
| 1 | 1 | RV1 | ABC001 | FEV1 | Forced Expiratory Volume in 1 Second | 2.43 | L | 2.43 | L | 2013-06-18T10:00 | PRE-BRONCHODILATOR ADMINISTRATION | 1 | -PT5M | BRONCHODILATOR ADMINISTRATION | 2013-06-18T10:05 |
| 2 | 2 | RV1 | ABC001 | FEV1 | Forced Expiratory Volume in 1 Second | 2.77 | L | 2.77 | L | 2013-06-18T10:00（原例时间待核） | POST-BRONCHODILATOR ADMINISTRATION | 2 | PT20M | BRONCHODILATOR ADMINISTRATION | 2013-06-18T10:05 |
| 3 | 3 | RV1 | ABC001 | PTCREV | Percentage Reversibility | 13.99 | % | 13.99 | % | 2013-06-18T10:00 | | | | BRONCHODILATOR ADMINISTRATION | 2013-06-18T10:05 |

> p.97 第 2 行标为给药后，但实测时间 10:00 早于给药参考点 10:05。`PT20M` 为计划间隔，不可据此改写实测时间。

- **`relrec.xpt`**：通过 `RELID=1` 把 `AG.AGSPID="RV1"`、`RE.REGRPID="RV1"`、`CM.CMSPID="RV1"` 三域绑定！
- **支气管激发试验（BAC）同理**：递增过敏原剂量放 **[[AG_操作剂]]**（如生理盐水 → `GRASS 250/1000/2000 SQ-u/mL`，见 `AG` Ex1 p.95–96），各剂量后测得的 `FEV1`/下降百分比放 **`RE`**，并通过 `RELREC` 联动；若激发剂诱发疾病（如哮喘模型），`DM.RFCSTDTC`/`RFCENDTC` 从 `AG` 派生。

---

## 7. Spec 撰写要点

### 7.1 编写 RE Spec 必检清单

- **Datasets 表**：Primary Keys 写全 6 项（`STUDYID, USUBJID, VISITNUM, RETESTCD, RETPTNUM, REREPNUM`）；
- **Variables 表**：复制 [RE_Variables_IG34.csv](../11_Spec模板库/RE_Variables_IG34.csv)，确认包含 `SPDEVID`、预计值三件套（`REORREF`/`RESTREFC`/`RESTREFN`）、`RELOBXFL=Exp`、`REDY=Perm`；
- **器械域联动**：有 `SPDEVID` 时同步规划 `DI`（设备类型/型号）与 `DU`（如参考方程 `SPIREFEQ`）；
- **舒张/激发试验联动**：在 Methods 中明确 `RERFTDTC = AG.AGSTDTC` 与 `RELREC` 的 `RV1` 等绑定键规则。

---

## 8. 与其他域的跨表一致性勾稽矩阵

| 关联域 | 关键勾稽规则（QC 必查） |
|---|---|
| [[DM_人口学]] | `RE.USUBJID ⊆ DM.USUBJID`；`REDY` 基于 `DM.RFSTDTC`；`RELOBXFL` 基于 `DM.RFXSTDTC`。 |
| [[AG_操作剂]] / [[CM_合并用药]] | 支气管舒张/激发试验中，吸入药放 `AG`、前 4h 禁用药询问放 `CM`；`RE.RERFTDTC = AG.AGSTDTC`，三域通过 `RELREC` 关联。 |
| [[DI_器械标识]] / `DU` | `RE.SPDEVID` 必全部存在于 `DI.SPDEVID`；肺功能仪参考方程（如 NHANES III）放 `DU`。 |
| [[PR_操作与程序]] | 若收集了肺功能操作执行记录，通过 `RELNKID = PRLNKID` 或 `RELREC` 关联。 |
| [[VS_生命体征]] | `SpO2`、呼吸频率、体温均放 `VS`，不得误入 `RE`。 |
| [[LB_实验室检查]] / [[MB_微生物学样本]] | 动脉血气放 `LB`，痰培养/药敏放 `MB`/`MS`。 |
| [[AE_不良事件]] / [[MH_病史]] | 哮喘发作/COPD 加重放 `AE`；既往病史放 `MH`。 |
| [[SUPP_补充限定]] | `SUPPRE` 的 `RDOMAIN="RE"`、`IDVAR="RESEQ"`，且所有 `QNAM` 须以 `RE` 开头（如 `REBRESFL`/`REIRESFL`）。 |

---

## 9. 常见错误清单、Pinnacle 21 提示与 cSDRG 模板

| 检查点（编号与级别以目标 P21 规则库为准） | 典型原因 | 解决方式 / cSDRG 解释话术 |
|---|---|---|
| 把 `SpO2` / 呼吸频率放进 `RE` | 按“器官=肺”误归域 | 迁回 [[VS_生命体征]]；`RE` 仅装诊断性呼吸功能/形态检查。 |
| 主键重复 | 多次吹气尝试漏填 **`REREPNUM`**，或舒张前后漏填 **`RETPTNUM`** | 补全 `REREPNUM=1,2,3...` 与 `RETPTNUM`，对齐 6 字段官方 Keys。 |
| 自造 `REORNRLO` / `REORNRHI` 存预计值 | 混淆“正常范围”与“肺功能预计值” | 预计值必须用 **`REORREF` / `RESTREFC` / `RESTREFN`**。 |
| `FEV1PP` / `FVCPP` 行误填 `REORREF` | 逻辑混乱重复赋值 | 百分比预计值是独立 test，**`REORREF` 必须为空**。 |
| 单位换算时只改 `REORRES` 忘了改 `REORREF` | 实测 `L`、预计值 `mL` 导致量纲不匹配 | `REORRESU` 是 `REORRES` 与 `REORREF` 的**共同单位**，换算必同步。 |
| `SPDEVID` 在 `DI` 中找不到 | 孤儿设备号或漏交 `DI` | 提交 `di.xpt`（必要时附 `du.xpt`）并核对 ID 精确一致。 |
| `SUPPRE` 的 `QNAM` 缺 `RE` 前缀 | 照抄 IG Ex2 正文笔误（`BRESFL`/`IRESFL`/`IREEA2`） | 统一使用 `REBRESFL`/`REIRESFL`/`REIRREA1`/`REIRREA2`。 |
| `RESTAT="NOT DONE"` 但有结果 | 未做与结果未互斥 | 有结果时状态留空。确认未做时结果留空，只有明确采到原因才填 `REREASND`。 |

> **cSDRG 常用说明模板**：
> *"Per SDTMIG v3.4 Section 6.3.6 and 6.3.7.7, respiratory physiological and morphological findings are submitted in `RE` (the `MO` domain has been decommissioned). Predicted spirometry reference values are stored in `REORREF`/`RESTREFC`/`RESTREFN`, while percent predicted tests (`FEV1PP`, `FVCPP`) are submitted as standalone records with null `REORREF`. Spirometer and peak flow meter identifiers (`SPDEVID`) link to `DI` and `DU` (reference equations). Bronchodilator reversibility assessments link to `AG` and `CM` via `RELREC`."*

---

## 10. SDTMIG v3.4 vs v3.3 差异清单

| 变更项 | SDTMIG v3.3 | SDTMIG v3.4 | Spec 升级动作 |
|---|---|---|---|
| **MO 域退役整合** | `MO` 与 `RE` 并存 | **`MO` 正式退役**（Section 6.3.6, p.285）；呼吸形态学与生理学发现统一归 `RE` | 将肺体积、气道壁厚度等形态学发现迁入 `RE`，不交 `mo.xpt`。 |
| **域独立版本号与格式粒度** | 含域版本号；笼统写 `ISO 8601` | **移除域独立版本号**；细化为 `ISO 8601 datetime or interval` / `ISO 8601 duration` | 更新 Variables 表 Format 与文档声明。 |
| **SUPP `QNAM` 前缀规范** | 部分示例无前缀 | `suppre.xpt` 统一加 `RE` 前缀（`REBRESFL`/`REIRESFL`/`REIRREA1`/`REIRREA2`） | 核对 `SUPPRE` 命名合规。 |
| **标准变量数与 Core** | 47 个 | **47 个延续**（`RELOBXFL=Exp`、`REDY=Perm`、`SPDEVID=Perm`） | 确认 6 字段官方 Keys 含 `REREPNUM`。 |

---

## 11. 原文页码速查（`SDTMIG_v3.4.pdf`）

| 内容 | PDF 页码 |
|---|---|
| Section 3.2.1 Dataset-level Metadata（`RE` 6 字段官方 Keys） | 19 |
| Section 6.1.1 `AG` Ex1（支气管激发 BAC 过敏原递增） & Ex2（`CM+AG+RE+DI+RELREC` 可逆性联表） | 95–97 |
| Section 6.3.6 Morphology (`MO`) Decommissioning Update | 285 |
| Section 6.3.7.7 `RE` Description & 47-Variable Specification | 308–310 |
| `RE` Assumptions 1–3 | 310 |
| `RE` Example 1（肺量计/峰流速仪 + 预计值 + `DI`/`DU`） | 310–311 |
| `RE` Example 2（4 次用力 `REREPNUM` + `SUPPRE` + `DI`） | 311–312 |
| Appendix E Revision History | 452–453 |

---

## 12. 进阶自测题（7 题，点击展开答案）

> [!question]- 题 1：呼吸频率（RR）、血氧饱和度（SpO2）、动脉血气（PaO2）和 FEV1 分别进哪个域？
> RR 和 SpO2 → **[[VS_生命体征]]**；PaO2 → **[[LB_实验室检查]]**；FEV1 → **`RE`**。SDTM 按“来源与测法”而非“器官”分域。

> [!question]- 题 2：肺功能实测值 `2.73 L`、预计值 `3.37 L`、占预计值百分比 `81%`，在 `RE` 里怎么建模？
> 建两行：① `RETESTCD="FEV1"`，`REORRES="2.73"`，`REORRESU="L"`，**`REORREF="3.37"`**（预计值）；② `RETESTCD="FEV1PP"`，`REORRES="81"`，`REORRESU="%"`，**`REORREF` 留空**。`RE` 没有 `REORNRLO`/`REORNRHI`。

> [!question]- 题 3：支气管舒张可逆性试验中，检查前 4h 用药询问、检查中吸入的沙丁胺醇、给药前后 FEV1 与肺功能仪分别进什么域？怎么关联？
> 检查前 4h 询问 → **`CM`**（`CMSPID="RV1"`）；吸入沙丁胺醇 → **`AG`**（`AGSPID="RV1"`）；FEV1 与可逆率 `PTCREV` → **`RE`**（`REGRPID="RV1"`，且 **`RERFTDTC = AG.AGSTDTC`**）；肺功能仪 → **`DI`**（`SPDEVID`）。前三者通过 **`RELREC`**（`RELID=1`）绑定（IG p.96–97）。

> [!question]- 题 4：`RE` 专表为什么显式收录了 `SPDEVID`？肺功能仪的参考方程（如 NHANES III）应放在哪？
> 肺功能结果高度依赖测量设备与参考方程设置。`SPDEVID` 用于关联 **SDTMIG-MD** 的设备域：设备类型/型号放 **`DI`**，参考方程设置（`SPIREFEQ`）放 **`DU`**（若全研究统一设置，`DU.USUBJID` 留空）。

> [!question]- 题 5：同一受试者同一次访视做了 4 次 FEV1 吹气且第 4 次因咳嗽不达标，应该怎么存？
> `re.xpt` 保留全部 4 行，用 **`REREPNUM = 1, 2, 3, 4`** 区分；然后在 `suppre.xpt` 用 `IDVAR="RESEQ"` 标记第 1 行为 **`REBRESFL="Y"`**，第 4 行为 **`REIRESFL="Y"`** 并用 **`REIRREA1`/`REIRREA2`** 记录不达标原因（注意带 `RE` 前缀）。

> [!question]- 题 6：`RE` 专表中 `RELOBXFL` 和 `REDY` 的 Core 属性分别是什么？
> **`RELOBXFL` 是 `Exp`**，**`REDY` 是 `Perm`**（注意 Section 6.3.7.1 通用表将 `--DY` 标为 `Exp`，应以 `RE` 专表为准）。

> [!question]- 题 7：把肺功能单位从 `L` 标准化成 `mL` 时，`REORREF` / `RESTREFN` 需要注意什么？
> `REORRESU` 是 `REORRES` 与 `REORREF` 的**共同单位**，`RESTRESU` 是 `RESTRESC`/`RESTRESN`/`RESTREFN` 的**共同单位**。单位换算时实测值与预计值**必须同步按同一系数换算**。

---

## 相关笔记

- [[00_SDTM教程总索引]]
- [[MO_形态学]]（v3.4 已退役）
- [[CV_心血管系统发现]] ｜ [[MK_肌肉骨骼系统发现]] ｜ [[NV_神经系统发现]] ｜ [[OE_眼科检查]] ｜ [[RP_生殖系统发现]] ｜ [[UR_泌尿系统发现]]
- [[DM_人口学]] ｜ [[AG_操作剂]] ｜ [[CM_合并用药]] ｜ [[PR_操作与程序]] ｜ [[VS_生命体征]] ｜ [[LB_实验室检查]] ｜ [[MB_微生物学样本]] ｜ [[MS_微生物药敏]] ｜ [[DI_器械标识]]
- [[SUPP_补充限定]] ｜ [[RELREC_记录关系]]
- [[CT_通用_基础受控术语]] ｜ [[09_DefineXML与Pinnacle21]] ｜ [[10_版本差异_v3.3与v3.4]]
