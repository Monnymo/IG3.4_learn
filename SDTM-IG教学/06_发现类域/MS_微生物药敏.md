---
title: MS 微生物药敏（Microbiology Susceptibility）
tags:
  - SDTM
  - SDTMIG34
  - 发现类
  - MS
  - Spec参考
category: 发现类域
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
related:
  - "[[00_SDTM教程总索引]]"
  - "[[MB_微生物学样本]]"
  - "[[OI_非宿主生物标识]]"
  - "[[GF_基因组学发现]]"
  - "[[BE_生物样本事件]]"
  - "[[RELSPEC_相关样本_v3.4]]"
  - "[[DI_器械标识]]"
  - "[[MI_显微镜发现]]"
  - "[[LB_实验室检查]]"
  - "[[EX_暴露]]"
  - "[[SUPP_补充限定]]"
  - "[[RELREC_记录关系]]"
created: 2026-12-06
updated: 2026-12-20
---

# MS 微生物药敏（Microbiology Susceptibility）

> 域规范表 [IG 第 252 页](../../SDTMIG_v3.4.pdf#page=252) 至 [IG 第 255 页](../../SDTMIG_v3.4.pdf#page=255) · [来源索引](../../SDTMIG_v3.4_来源索引.md) · [变量与数据集出处](../../SDTMIG_v3.4_来源文件/变量逐行出处.md) · [规则及行号](../../SDTMIG_v3.4_来源文件/校验规则出处.md)
> 页码对应 IG 原表。中文释义、来源候选项、长度和项目示例包含教学补充。

> [!summary] 定位：写 MS Spec 的单点参考手册（无需再翻 IG 3.4）
> - MS 是 [[MB_微生物学样本]] 的域对子域（Domain Pair），**只承载药物敏感性试验结果**：回答“**MB 里查到的那个菌，对某种药是敏感（S）/中介（I）/耐药（R），MIC 或抑菌圈直径是多少**”。
> - 本文档完整收录 **SDTMIG v3.4 Section 6.3.5.7.2（PDF p.252–256）** 与 **3 个 MB/MS 联动官方案例（PDF p.256–263）**，逐字核对 **61 个标准变量 + 2 个官方案例追加变量**（另讨论旧模板的 10 个差异项及 `MSEVLINT`/`MSEVINTX`）。
> - Excel 可直接复制粘贴的 Spec 模板：[MS_Variables_IG34.csv](../11_Spec模板库/MS_Variables_IG34.csv)（UTF-8 with BOM，61 标准变量 + 2 案例追加变量）。

分类：发现类域 ｜ 总索引：[[00_SDTM教程总索引]] ｜ 域对搭档：[[MB_微生物学样本]] ｜ 关联域：[[OI_非宿主生物标识]]、[[GF_基因组学发现]]、[[BE_生物样本事件]]、[[DI_器械标识]]

---

## 1. MS 定位与边界（放什么 / 不放什么）

MS（Microbiology Susceptibility）属于 **Findings（发现类）→ Specimen-based Findings**，原文严格限定其范围：**仅承载药物敏感性试验结果（drug susceptibility testing results only）**，覆盖细菌、病毒、真菌、原虫和寄生虫的两类测试：
1. **表型药敏（Phenotypic）**：将药物直接加入培养介质，做定性判读（S/I/R）或定量测定（如 MIC、抑菌圈直径 `DIAZOINH`）；
2. **基因型药敏（Genotypic，仅输出 S/R）**：如仅报告敏感/耐药、不报告具体突变位点的核酸扩增试验（NAAT）。

| ✅ 放 MS | ❌ 不放 MS（应放哪里） |
|---|---|
| 定性表型药敏：预设药浓（`MSCONC`/`MSCONCU`）下的 `SUSCEPTIBLE`、`INTERMEDIATE`、`RESISTANT` | 菌种鉴定、培养、病毒载量、菌落形态、革兰染色 → [[MB_微生物学样本]] |
| 定量表型药敏：最低抑菌浓度 `MIC`、抑菌圈直径 `DIAZOINH` 及配套 `MICROSUS` 解释行 | **具体基因突变/核苷酸/密码子/氨基酸改变**（即便附带耐药结论，突变本身进 GF）→ [[GF_基因组学发现]]（与 MS 用 `RELREC` 关联） |
| 仅报告 S/R 的基因型药敏（如某些 NAAT，`MSCONC`/`MSCONCU` 留空） | 微生物分类学层级（Species/Type/Group/Subtype/Genotype）→ [[OI_非宿主生物标识]] |
| | 宿主免疫反应（抗体、中和抗体）→ [[IS_免疫原性样本评估]] |
| | 常规生化/血常规 → [[LB_实验室检查]]；体内给药暴露 → [[EX_暴露]] |

> [!tip] 零基础提示：为什么 MS 不把菌名塞进 `MSORRES`？
> `MSORRES` 回答的是“药敏结果是什么（S/I/R 或 MIC）”；“**测的哪个菌**”由标识变量 **`NHOID`**（Non-host Organism ID）回答，“**测的哪个药**”由 **`MSAGENT`** 回答。`NHOID` 必须代表试验前已知的身份（不可拿药敏结果反填），并可与 [[OI_非宿主生物标识]] 的分类学词典对接。

---

## 2. 数据集级元数据与物理结构（Datasets Spec 直接抄）

### 2.1 `Datasets` 表标准元数据（对齐 IG p.18 与 p.252）

| 元数据属性 | 标准取值 | 备注 |
|---|---|---|
| Dataset Name | `MS` | 域缩写大写 |
| Filename | `ms.xpt` | SAS Transport V5 文件名小写 |
| Dataset Label | `Microbiology Susceptibility` | IG p.18 Dataset-level Metadata；Domain 描述为 `Microbiology Susceptibility — Findings` |
| Class | `FINDINGS` | 发现类（Section 6.3.5.7.2） |
| Structure | `One record per microbiology susceptibility test (or other organism-related finding) per organism found in MB` | MB 中检出的每个生物、每项药敏试验一行 |
| Purpose | `Tabulation` | 制表数据集 |
| Repeating | `Yes` | 一个菌常测 10–20 种药，记录数通常远超 MB |
| IsReferenceData | `No` | 受试者级数据 |
| Primary Keys（IG p.18） | `STUDYID`, `USUBJID`, `MSTESTCD`, `VISITNUM`, `MSTPTREF`, `MSTPTNUM` | 业务区分通常还需 `NHOID`、`MSAGENT`、`MSMETHOD`、`MSNAM`、`MSREFID`、`MSDTC`（实际主键必含 `MSSEQ`） |
| 是否有 `--SEQ` | **有**，`MSSEQ`（Num，Req） | 受试者内唯一 |
| 配套数据集 | `SUPPMS`、`RELREC` | 与 [[MB_微生物学样本]]、[[BE_生物样本事件]]、[[GF_基因组学发现]]、[[DI_器械标识]]、[[OI_非宿主生物标识]] 联动 |
| 标准变量总数 | **61 个** | **Req 6 / Exp 4 / Perm 51**；**Char 50 / Num 11** |

### 2.2 域对关键属性提醒

- **`MSDTC` 是 `Perm`**（不同于 `MB.MBDTC` 的 `Exp`），但实战中**强烈建议填充**以对齐采集时间和 `MB`。
- **`MSMETHOD` 是 `Perm`**（不同于 `MB.MBMETHOD` 的 `Exp`）。
- **`MSAGENT` 是 `Exp`**（MS 特有核心限定词，标识被测药物）。
- **`MSGRPID` 与 `MSRESCAT` 均为 `Perm`**（v3.2 曾为 `Exp`，v3.3 起降级，原因见第 5 节与第 6 节）。

---

## 3. 61 个标准变量全量规范表（Variables Spec 直接抄）

### 3.1 功能分组速记导航（6 组共 61 个）

| 分组 | 数量 | 包含变量 |
|---|---|---|
| ① 标识类（Identifier） | 9 | `STUDYID`、`DOMAIN`、`USUBJID`、`NHOID`、`MSSEQ`、`MSGRPID`、`MSREFID`、`MSSPID`、`MSLNKID` |
| ② 主题、药物与分组（Topic / Agent / Grouping） | 8 | `MSTESTCD`、`MSTEST`、`MSAGENT`、`MSCONC`、`MSCONCU`、`MSTSTDTL`、`MSCAT`、`MSSCAT` |
| ③ 结果类（Result / Status / File / Vendor / Code） | 12 | `MSORRES`、`MSORRESU`、`MSSTRESC`、`MSSTRESN`、`MSSTRESU`、`MSNRIND`、`MSRESCAT`、`MSSTAT`、`MSREASND`、`MSXFN`、`MSNAM`、`MSLOINC` |
| ④ 样本与方法（Specimen / Location / Method） | 7 | `MSSPEC`、`MSSPCCND`、`MSLOC`、`MSLAT`、`MSDIR`、`MSMETHOD`、`MSANMETH` |
| ⑤ 标志、评估者与定量限（Flags / Evaluator / Limits / Rep） | 10 | `MSLOBXFL`、`MSBLFL`、`MSFAST`、`MSDRVFL`、`MSEVAL`、`MSEVALID`、`MSACPTFL`、`MSLLOQ`、`MSULOQ`、`MSREPNUM` |
| ⑥ 时间类（Timing） | 15 | `VISITNUM`、`VISIT`、`VISITDY`、`TAETORD`、`EPOCH`、`MSDTC`、`MSDY`、`MSDUR`、`MSTPT`、`MSTPTNUM`、`MSELTM`、`MSTPTREF`、`MSRFTDTC`、`MSEVLINT`、`MSEVINTX` |

### 3.2 官方物理顺序 61 变量逐字规范表（IG p.252–255）

> 写 Excel Spec 想整列复制粘贴？直接打开：[MS_Variables_IG34.csv](../11_Spec模板库/MS_Variables_IG34.csv)（UTF-8 with BOM，Windows Excel 双击不乱码）。

| # | Variable Name | 官方 Variable Label | Type | CT / Codelist / Format¹ | Role | Core | Spec 常用 Origin | 中文释义与 CDISC Notes 要点 |
| --: | --- | --- | --- | --- | --- | --- | --- | --- |
| 1 | `STUDYID` | Study Identifier | Char | — | Identifier | **Req** | Protocol | 研究唯一编号；全库一致。 [IG 第 252 页](../../SDTMIG_v3.4.pdf#page=252) |
| 2 | `DOMAIN` | Domain Abbreviation | Char | `MS` | Identifier | **Req** | Assigned | 固定填 `"MS"`。 [IG 第 252 页](../../SDTMIG_v3.4.pdf#page=252) |
| 3 | `USUBJID` | Unique Subject Identifier | Char | — | Identifier | **Req** | Derived | 全局唯一受试者编号，必须存在于 DM。 [IG 第 252 页](../../SDTMIG_v3.4.pdf#page=252) |
| 4 | `NHOID` | Non-host Organism ID | Char | — | Identifier | Perm | Assigned / Vendor | 申办方定义的非宿主生物标识；仅在生物是 TEST 对象时填（如 `A/California/7/2009 (H1N1)`、`ENTEROCOCCUS FAECALIS`）；不可作结果限定词；可关联 `OI.NHOID`。 [IG 第 252 页](../../SDTMIG_v3.4.pdf#page=252) |
| 5 | `MSSEQ` | Sequence Number | **Num** | — | Identifier | **Req** | Derived | 受试者内唯一序号（可含小数）。 [IG 第 252 页](../../SDTMIG_v3.4.pdf#page=252) |
| 6 | `MSGRPID` | Group ID | Char | — | Identifier | Perm | Assigned / Vendor | 域内编组（如 Ex1/Ex2 将定量 `MIC`/`DIAZOINH` 与定性 `MICROSUS` 解释绑成一组）。v3.2 为 `Exp`，v3.3 降为 `Perm`。 [IG 第 252 页](../../SDTMIG_v3.4.pdf#page=252) |
| 7 | `MSREFID` | Reference ID | Char | — | Identifier | Perm | Vendor / CRF | 培养物/分离株 ID；关联 `MB.MBREFID`/`BE.BEREFID`/`RELSPEC.REFID`。 [IG 第 252 页](../../SDTMIG_v3.4.pdf#page=252) |
| 8 | `MSSPID` | Sponsor-Defined Identifier | Char | — | Identifier | Perm | CRF / Vendor | 申办方参考编号（CRF 行号或数据库 ID）。 [IG 第 252 页](../../SDTMIG_v3.4.pdf#page=252) |
| 9 | `MSLNKID` | Link ID | Char | — | Identifier | Perm | Assigned | 跨域关联 ID（如 Ex3 连接 `BE.BELNKID`，或连接 `GF` 耐药突变记录）。 [IG 第 252 页](../../SDTMIG_v3.4.pdf#page=252) |
| 10 | `MSTESTCD` | Short Name of Assessment | Char | `(MSTESTCD)` | **Topic** | **Req** | Assigned / Vendor | ≤8 字符，字母/数字/下划线，不以数字开头。例：`MIC`、`MICROSUS`、`DIAZOINH`。 [IG 第 253 页](../../SDTMIG_v3.4.pdf#page=253) |
| 11 | `MSTEST` | Name of Assessment | Char | `(MSTEST)` | **Synonym Qualifier** | **Req** | Assigned / Vendor | ≤40 字符。例：`Minimum Inhibitory Concentration`、`Microbial Susceptibility`。 [IG 第 253 页](../../SDTMIG_v3.4.pdf#page=253) |
| 12 | `MSAGENT` | Agent Name | Char | — | **Record Qualifier** | **Exp** | Vendor / Protocol | 被测试药物名（表型或基因型）。例：`Penicillin`、研究药物名。（按 SDTMIG v3.4 官方勘误，Role 由原表 `Variable Qualifier` 更正为 **`Record Qualifier`**。） [IG 第 253 页](../../SDTMIG_v3.4.pdf#page=253) [勘误阅读版第 2 页](../../SDTMIG_v3.4_官方勘误.pdf#page=2) |
| 13 | `MSCONC` | Agent Concentration | **Num** | — | Variable Qualifier | Perm | Vendor / Protocol | `MSAGENT` 的预设数值浓度（**仅定性表型药敏填**；定量及基因型 NAAT 留空）。 [IG 第 253 页](../../SDTMIG_v3.4.pdf#page=253) |
| 14 | `MSCONCU` | Agent Concentration Units | Char | `(UNIT)` | Variable Qualifier | Perm | Vendor / Protocol | `MSCONC` 的单位（如 `mg/L`）。 [IG 第 253 页](../../SDTMIG_v3.4.pdf#page=253) |
| 15 | `MSTSTDTL` | Measurement, Test or Examination Detail | Char | — | Variable Qualifier | Perm | Assigned / Vendor | 对 `MSTESTCD`/`MSTEST` 的进一步说明。 [IG 第 253 页](../../SDTMIG_v3.4.pdf#page=253) |
| 16 | `MSCAT` | Category | Char | `*` | Grouping Qualifier | Perm | Assigned | `MSTEST` 记录大类。 [IG 第 253 页](../../SDTMIG_v3.4.pdf#page=253) |
| 17 | `MSSCAT` | Subcategory | Char | `*` | Grouping Qualifier | Perm | Assigned | 对 `MSCAT` 的再细分。 [IG 第 253 页](../../SDTMIG_v3.4.pdf#page=253) |
| 18 | `MSORRES` | Result or Finding in Original Units | Char | — | Result Qualifier | **Exp** | Vendor / CRF | 原始药敏结果（S/I/R 或 MIC/抑菌圈直径）。 [IG 第 253 页](../../SDTMIG_v3.4.pdf#page=253) |
| 19 | `MSORRESU` | Original Units | Char | `(UNIT)` | Variable Qualifier | Perm | Vendor / CRF | `MSORRES` 的单位（如 `mg/L`、`mm`）。 [IG 第 253 页](../../SDTMIG_v3.4.pdf#page=253) |
| 20 | `MSSTRESC` | Result or Finding in Standard Format | Char | — | Result Qualifier | **Exp** | Derived | 标准化格式字符结果（如 `NONE`/`NEG` → `NEGATIVE`）。数值同时存 `MSSTRESN`。 [IG 第 253 页](../../SDTMIG_v3.4.pdf#page=253) |
| 21 | `MSSTRESN` | Numeric Result/Finding in Standard Units | **Num** | — | Result Qualifier | Perm | Derived | 数值型标准结果（从 `MSSTRESC` 复制）。定性 S/I/R 或 `<=0.25` 留空。 [IG 第 253 页](../../SDTMIG_v3.4.pdf#page=253) |
| 22 | `MSSTRESU` | Standard Units | Char | `(UNIT)` | Variable Qualifier | Perm | Derived | `MSSTRESC`/`MSSTRESN` 标准单位（如 `mol/L`）。 [IG 第 253 页](../../SDTMIG_v3.4.pdf#page=253) |
| 23 | `MSNRIND` | Normal/Reference Range Indicator | Char | `(NRIND)` | Variable Qualifier | Perm | Derived / Vendor | 超参考范围指示（`Y`/`N`/`HIGH`/`LOW`/`NORMAL`/`ABNORMAL`）。⚠️ IG 3.4 原表绑定 **`(NRIND)`**。 [IG 第 253 页](../../SDTMIG_v3.4.pdf#page=253) |
| 24 | `MSRESCAT` | Result Category | Char | `(MSRESCAT)` | Variable Qualifier | Perm | Assigned / Vendor | v3.2 曾用于将数值 MIC 分类为 S/I/R；**v3.3 起明确不再用于此目的**，Core 由 `Exp` 改为 `Perm`。 [IG 第 253 页](../../SDTMIG_v3.4.pdf#page=253) |
| 25 | `MSSTAT` | Completion Status | Char | `(ND)` | Record Qualifier | Perm | Vendor / CRF | `"NOT DONE"` 或空。 [IG 第 253 页](../../SDTMIG_v3.4.pdf#page=253) |
| 26 | `MSREASND` | Reason Not Done | Char | — | Record Qualifier | Perm | Vendor / CRF | 与 `MSSTAT="NOT DONE"` 配套。 [IG 第 253 页](../../SDTMIG_v3.4.pdf#page=253) |
| 27 | `MSXFN` | External File Path | Char | — | Record Qualifier | Perm | Vendor / Assigned | 外部文件（如原始药敏报告）文件名/路径。 [IG 第 253 页](../../SDTMIG_v3.4.pdf#page=253) |
| 28 | `MSNAM` | Laboratory/Vendor Name | Char | — | Record Qualifier | Perm | Vendor / Assigned | 出结果的实验室/供应商名称或编号。 [IG 第 254 页](../../SDTMIG_v3.4.pdf#page=254) |
| 29 | `MSLOINC` | LOINC Code | Char | — | **Record Qualifier** | Perm | Assigned / Vendor | 主题变量的 LOINC 编码。（按 SDTMIG v3.4 官方勘误，Role 由原表 `Synonym Qualifier` 更正为 **`Record Qualifier`**。） [IG 第 254 页](../../SDTMIG_v3.4.pdf#page=254) [勘误阅读版第 2 页](../../SDTMIG_v3.4_官方勘误.pdf#page=2) |
| 30 | `MSSPEC` | Specimen Material Type | Char | `(SPECTYPE)` | Record Qualifier | Perm | CRF / Vendor | 样本类型（如 `SPUTUM`、`LAVAGE FLUID`）。 [IG 第 254 页](../../SDTMIG_v3.4.pdf#page=254) |
| 31 | `MSSPCCND` | Specimen Condition | Char | `(SPECCOND)` | Record Qualifier | Perm | Vendor / CRF | 样本状态（如 `CLOUDY`）。 [IG 第 254 页](../../SDTMIG_v3.4.pdf#page=254) |
| 32 | `MSLOC` | Location Used for the Measurement | Char | `(LOC)` | Record Qualifier | Perm | CRF / Vendor | 相关解剖部位（如 `STOMACH`）。 [IG 第 254 页](../../SDTMIG_v3.4.pdf#page=254) |
| 33 | `MSLAT` | Laterality | Char | `(LAT)` | Variable Qualifier | Perm | CRF / Vendor | 侧别（`RIGHT`/`LEFT`/`BILATERAL`）。 [IG 第 254 页](../../SDTMIG_v3.4.pdf#page=254) |
| 34 | `MSDIR` | Directionality | Char | `(DIR)` | Variable Qualifier | Perm | CRF / Vendor | 方向（`ANTERIOR`/`LOWER`/`PROXIMAL`）。 [IG 第 254 页](../../SDTMIG_v3.4.pdf#page=254) |
| 35 | `MSMETHOD` | Method of Test or Examination | Char | `(METHOD)` | Record Qualifier | Perm | Vendor / CRF | 试验方法（如 `EPSILOMETER`、`MACRO BROTH DILUTION`、`DISK DIFFUSION`、`ANTIBIOTIC AGAR SCREEN`、`NUCLEIC ACID AMPLIFICATION TEST`）。 [IG 第 254 页](../../SDTMIG_v3.4.pdf#page=254) |
| 36 | `MSANMETH` | Analysis Method | Char | — | Record Qualifier | Perm | Vendor / Assigned | 二次分析/汇总处理方法（不同于 `MSMETHOD`）。 [IG 第 254 页](../../SDTMIG_v3.4.pdf#page=254) |
| 37 | `MSLOBXFL` | Last Observation Before Exposure Flag | Char | `(NY)` | Record Qualifier | Perm | Derived | `DM.RFXSTDTC` 之前最后一次非缺失观测（`"Y"` 或空）。 [IG 第 254 页](../../SDTMIG_v3.4.pdf#page=254) |
| 38 | `MSBLFL` | Baseline Flag | Char | `(NY)` | Record Qualifier | Perm | Derived | 基线标志（`"Y"` 或空）；统计基线以 ADaM 为准。 [IG 第 254 页](../../SDTMIG_v3.4.pdf#page=254) |
| 39 | `MSFAST` | Fasting Status | Char | `(NY)` | Record Qualifier | Perm | CRF / Vendor | `"Y"`/`"N"`/`"U"` 或空。 [IG 第 254 页](../../SDTMIG_v3.4.pdf#page=254) |
| 40 | `MSDRVFL` | Derived Flag | Char | `(NY)` | Record Qualifier | Perm | Derived | 派生记录标志（`"Y"` 或空）。 [IG 第 254 页](../../SDTMIG_v3.4.pdf#page=254) |
| 41 | `MSEVAL` | Evaluator | Char | `(EVAL)` | Record Qualifier | Perm | CRF / Vendor | 主观评估者角色（如 `ADJUDICATION COMMITTEE`、`INDEPENDENT ASSESSOR`、`MICROSCOPIST`）。 [IG 第 254 页](../../SDTMIG_v3.4.pdf#page=254) |
| 42 | `MSEVALID` | Evaluator Identifier | Char | `(MEDEVAL)` | Variable Qualifier | Perm | CRF / Vendor | 区分同角色的多个评估者（如 `RADIOLOGIST1`、`RADIOLOGIST2`）。 [IG 第 254 页](../../SDTMIG_v3.4.pdf#page=254) |
| 43 | `MSACPTFL` | Accepted Record Flag | Char | `(NY)` | Record Qualifier | Perm | Derived / Assigned | 多评估者时标记被接受记录（`"Y"` 或空）。 [IG 第 254 页](../../SDTMIG_v3.4.pdf#page=254) |
| 44 | `MSLLOQ` | Lower Limit of Quantitation | **Num** | — | Variable Qualifier | Perm | Vendor | 定量下限（单位同 `MSSTRESU`）。 [IG 第 254 页](../../SDTMIG_v3.4.pdf#page=254) |
| 45 | `MSULOQ` | Upper Limit of Quantitation | **Num** | — | Variable Qualifier | Perm | Vendor | 定量上限（单位同 `MSSTRESU`）。 [IG 第 254 页](../../SDTMIG_v3.4.pdf#page=254) |
| 46 | `MSREPNUM` | Repetition Number | **Num** | — | Record Qualifier | Perm | Vendor / Derived | 同一时间窗内重复测定序号。 [IG 第 254 页](../../SDTMIG_v3.4.pdf#page=254) |
| 47 | `VISITNUM` | Visit Number | **Num** | — | **Timing** | **Exp** | CRF / Derived | 访视编号（数值型，排序用）。 [IG 第 254 页](../../SDTMIG_v3.4.pdf#page=254) |
| 48 | `VISIT` | Visit Name | Char | — | **Timing** | Perm | CRF / Derived | 方案访视名。 [IG 第 254 页](../../SDTMIG_v3.4.pdf#page=254) |
| 49 | `VISITDY` | Planned Study Day of Visit | **Num** | — | **Timing** | Perm | TV / Derived | 计划访视研究日。 [IG 第 254 页](../../SDTMIG_v3.4.pdf#page=254) |
| 50 | `TAETORD` | Planned Order of Element within Arm | **Num** | — | **Timing** | Perm | Derived | 样本采集所在元素在臂内的计划顺序。 [IG 第 254 页](../../SDTMIG_v3.4.pdf#page=254) |
| 51 | `EPOCH` | Epoch | Char | `(EPOCH)` | **Timing** | Perm | Derived | 样本采集所属试验阶段。 [IG 第 254 页](../../SDTMIG_v3.4.pdf#page=254) |
| 52 | `MSDTC` | Date/Time of Collection | Char | `ISO 8601 datetime or interval` | **Timing** | Perm | CRF / Vendor | 样本采集日期时间（⚠️ **MS 中为 Perm**，仍建议填）。 [IG 第 255 页](../../SDTMIG_v3.4.pdf#page=255) |
| 53 | `MSDY` | Study Day of Visit/Collection/Exam | **Num** | — | **Timing** | Perm | Derived | 相对 `DM.RFSTDTC` 的实际研究日（无 0）。 [IG 第 255 页](../../SDTMIG_v3.4.pdf#page=255) |
| 54 | `MSDUR` | Duration | Char | `ISO 8601 duration` | **Timing** | Perm | CRF | CRF 收集的持续时间（非派生）。 [IG 第 255 页](../../SDTMIG_v3.4.pdf#page=255) |
| 55 | `MSTPT` | Planned Time Point Name | Char | — | **Timing** | Perm | Protocol / CRF | 计划时间点名称。 [IG 第 255 页](../../SDTMIG_v3.4.pdf#page=255) |
| 56 | `MSTPTNUM` | Planned Time Point Number | **Num** | — | **Timing** | Perm | Protocol / Assigned | `MSTPT` 的数值排序版。 [IG 第 255 页](../../SDTMIG_v3.4.pdf#page=255) |
| 57 | `MSELTM` | Planned Elapsed Time from Time Point Ref | Char | `ISO 8601 duration` | **Timing** | Perm | Protocol | 相对 `MSTPTREF` 的计划经过时间。 [IG 第 255 页](../../SDTMIG_v3.4.pdf#page=255) |
| 58 | `MSTPTREF` | Time Point Reference | Char | — | **Timing** | Perm | Protocol | 固定参考时间点名（如 `PREVIOUS DOSE`）。 [IG 第 255 页](../../SDTMIG_v3.4.pdf#page=255) |
| 59 | `MSRFTDTC` | Date/Time of Reference Time Point | Char | `ISO 8601 datetime or interval` | **Timing** | Perm | CRF / Derived | `MSTPTREF` 对应的实际日期时间。 [IG 第 255 页](../../SDTMIG_v3.4.pdf#page=255) |
| 60 | `MSEVLINT` | Evaluation Interval | Char | `ISO 8601 duration or interval` | **Timing** | Perm | CRF / Protocol | 评估区间（ISO 8601 duration/interval，如 `-P2M` 表示过去 2 个月）。 [IG 第 255 页](../../SDTMIG_v3.4.pdf#page=255) |
| 61 | `MSEVINTX` | Evaluation Interval Text | Char | — | **Timing** | Perm | CRF | 无法用 ISO 8601 表达的评估区间文字（如 `LIFETIME`、`LAST NIGHT`、`RECENTLY`）。 [IG 第 255 页](../../SDTMIG_v3.4.pdf#page=255) |

### 3.3 官方案例 Ex1 & Ex3 实际使用、但未列入 61 变量规范表的追加变量

| Variable Name | 官方 Variable Label | Type | Role | Core | 出现案例与用途 |
| --- | --- | --- | --- | --- | --- |
| `SPDEVID` | Sponsor Device Identifier | Char | Identifier | Perm | **Ex3 Rows 3–4**：关联 [[DI_器械标识]] 域（`ABC765` = `HAIN GENOTYPE MTBDRplus`）。 |
| `MSLNKGRP` | Link Group ID | Char | Identifier | Perm | **Ex1 & `RELREC`**：将多条 MS 药敏记录（`MANY`）连回 `MB.MBLNKID`（`ONE`）。 |

> ¹ **重要提醒**：`MSNRIND` 原表 CDISC Notes 中残留了历史文字 *"May be defined by MSORNRLO and MSORNRHI"*，但 `MSORNRLO`/`MSORNRHI` 并未列入 MS 61 变量规范表（如需使用可按 Findings 通用观察类规则追加）。

---

## 4. 受控术语（CT）摘要与常用 `SUPPMS` 清单

### 4.1 `MS` 核心绑定的官方代码表

| Codelist | 绑定变量 | 典型 Submission Value / 用法 | 避坑提醒 |
| --- | --- | --- | --- |
| `(MSTESTCD)` / `(MSTEST)` | `MSTESTCD`、`MSTEST` | `MIC` / `Minimum Inhibitory Concentration`；`MICROSUS` / `Microbial Susceptibility`；`DIAZOINH` / `Diameter of the Zone of Inhibition` | 一个菌做定量药敏时常成对输出：`MIC`（数值）+ `MICROSUS`（S/I/R），用同 `MSGRPID` 编组 |
| `(MSRESCAT)` | `MSRESCAT` | 历史版本用于 S/I/R | **v3.3+ 禁止**再用 `MSRESCAT` 把 MIC 分成 S/I/R；改用单独 `MSTESTCD=MICROSUS` 行，结果放 `MSORRES`/`MSSTRESC` |
| `(UNIT)` | `MSCONCU`、`MSORRESU`、`MSSTRESU` | `mg/L`、`ug/dL`、`mol/L`、`mm` | `MSLLOQ`/`MSULOQ` 单位须跟 `MSSTRESU` 一致 |
| `(METHOD)` | `MSMETHOD` | `EPSILOMETER`、`MACRO BROTH DILUTION`、`DISK DIFFUSION`、`ANTIBIOTIC AGAR SCREEN`、`NUCLEIC ACID AMPLIFICATION TEST` | 勿填进 `MSANMETH` |
| `(SPECTYPE)` / `(SPECCOND)` | `MSSPEC`、`MSSPCCND` | `SPUTUM`、`LAVAGE FLUID`；`CLOUDY` | 与 `MB` 保持一致 |
| `(NRIND)` | `MSNRIND` | `HIGH`、`LOW`、`NORMAL`、`ABNORMAL`、`Y`、`N` | — |
| `(EVAL)` / `(MEDEVAL)` | `MSEVAL`、`MSEVALID` | `MICROSCOPIST`、`INDEPENDENT ASSESSOR`、`ADJUDICATION COMMITTEE` | 仅主观评估填写 |
| `(ND)` / `(NY)` / `(EPOCH)` | `MSSTAT`、标志列、`EPOCH` | `NOT DONE` / 空；`Y` / 空；`TREATMENT` 等 | — |

### 4.2 常用 `SUPPMS` 限定词

| `QNAM` | `QLABEL` | `IDVAR` | 示例 `QVAL` | 来源 / 说明 |
| --- | --- | --- | --- | --- |
| `MSMEDTYP` | `Medium Type` | `MSREFID` | `LOWENSTEIN-JENSEN` | IG Ex3 示范为 `MSMEDTYPE`（⚠️ **9 字符超限！** 实战必须截断为 ≤8 字符如 `MSMEDTYP`） |
| `MSBREAKP`（自定义） | `Susceptibility Breakpoint Standard` | `MSSEQ` / 空 | `CLSI M100 32nd Ed` / `EUCAST v12.0` | 说明 S/I/R 判读折点标准与版本（审阅必问） |

---

## 5. IG 3.4 官方 Assumptions 逐条全量精讲（PDF p.255–256）

| 编号 | 主题 | 官方规则核心内容与 Spec 落地要求 |
| --- | --- | --- |
| **1a-i** | 定性表型药敏 | 在预设药浓下测敏感/耐药时：**`MSAGENT`、`MSCONC`、`MSCONCU`** 必填预设药物、浓度与单位；结果（如 `"SUSCEPTIBLE"`/`"RESISTANT"`）放入 `MSORRES`/`MSSTRESC`。 |
| **1a-ii** | 定量表型药敏 | 测抑菌浓度（MIC）或抑菌圈直径（`DIAZOINH`）时：**`MSAGENT`** 填药物名；**`MSCONC` 与 `MSCONCU` 留空**；浓度/直径数值放入 `MSORRES`/`MSSTRESC`/`MSSTRESN`，单位放入 `MSORRESU`/`MSSTRESU`。 |
| **1b** | 基因型药敏（含 `GF` 边界） | 仅输出 S/R 的基因型检测（如 NAAT）放 MS。**若输出具体核苷酸/密码子/氨基酸突变，必须放 [[GF_基因组学发现]]（`GF` 域）**；同时有突变与药敏时，突变进 `GF`、药敏进 `MS`，用 [[RELREC_记录关系]] 关联。<br>• **1b-i**：基因型药敏中 `MSAGENT` 填受该基因标志物影响的药物名；因试验中未实际加药，**`MSCONC` 与 `MSCONCU` 留空**。 |
| **1c** | 官方 CT 规则 | 参考 CDISC 官方 *Controlled Terminology Rules for Microbiology (MB/MS)*（`cdisc.org`）。 |
| **2** | `MSDTC` 语义 | **`MSDTC` 表示样本采集日期**（不是培养/药敏检测完成或出报告日期）。 |
| **3** | 与 `BE` 关联培养起止日期 | 同 `MB`：培养接种与判读日期在 `BE.BESTDTC`/`BEENDTC`，通过 **`MSREFID` ↔ `BEREFID`** 连接；多对多时用 `--LNKID`（见 Ex3 `RELREC`）。 |
| **4** | **`NHOID` 严格约束** | 申办方定义的直观菌名，**只能填试验前已知的微生物身份**，绝不可用作结果限定词。 |
| **5** | 通常不用的限定词 | `--MODIFY`、`--BODSYS`、`--TOX`、`--TOXGR`、`--SEV` 通常不在 MS 中使用。 |

> [!warning] IG 3.4 原文 `MS` 案例 5 处已知笔误/勘误（写 Spec 勿照抄！）
> 1. **Ex1 `ms.xpt` Row 9（PDF p.257）**：`DIAZOINH` 的 `MSORRES="25"`、`MSSTRESC` 留空、`MSSTRESN=25`（正确应 `MSSTRESC="25"` 与 `MSSTRESN=25` 同步有值）。
> 2. **Ex1 `ms.xpt` 全部 `MSDTC`（PDF p.257）**：为 `2005-06-19`/`2005-06-26`，与父表 `mb.xpt` 的 `2005-07-21` 不一致。
> 3. **Ex3 说明文字（PDF p.262）**：仍残留旧名 *"Pharmacogenomics/Genetics Findings (PF) domain"*，而 MS Assumption 1b（PDF p.255）已正确更新为 **`Genomic Findings (GF) domain`**。
> 4. **Ex3 `suppms.xpt`（PDF p.262）**：`IDVAR` 误写为 **`MBREFID`**（正确应为 **`MSREFID`**）！
> 5. **Ex3 `suppms.xpt`（PDF p.262）**：`QNAM` 误写为 **`MSMEDTYPE`**（**9 字符，超 SAS/SDTM `QNAM` ≤8 字符硬限制！** 正确应截断为如 `MSMEDTYP`）。

---

## 6. 核心难点深度剖析

### 6.1 4 种药敏测试形态对照表（一张表杜绝填错 `MSCONC` 与 `MSRESCAT`）

| 药敏测试形态 | `MSTESTCD` | `MSAGENT` | `MSCONC` / `MSCONCU` | `MSORRES` / `MSSTRESC` | `MSSTRESN` | `MSRESCAT` |
| --- | --- | --- | --- | --- | --- | --- |
| **定量 MIC + 解释行**（如 E-test） | 第 1 行 `MIC`<br>第 2 行 `MICROSUS` | 填药名<br>填药名 | **空**<br>**空** | `0.25`<br>`SUSCEPTIBLE` | `0.25`<br>**空** | **空**<br>**空** |
| **抑菌圈直径 + 解释行**（Disk Diffusion） | 第 1 行 `DIAZOINH`<br>第 2 行 `MICROSUS` | 填药名<br>填药名 | **空**<br>**空** | `23`<br>`SUSCEPTIBLE` | `23`<br>**空** | **空**<br>**空** |
| **定性表型**（Macro Broth Dilution / Agar Screen） | `MICROSUS` | 填药名 | **必填预设浓度+单位** | `SUSCEPTIBLE` / `RESISTANT` | **空** | **空** |
| **基因型药敏**（NAAT，仅出 S/R） | `MICROSUS` | 受影响药物名 | **空**（未实际加药） | `SUSCEPTIBLE` / `RESISTANT` | **空** | **空** |

*注意*：当定量 MIC 与对应 `MICROSUS` 解释行成对输出时，用同一个 **`MSGRPID`** 绑在一起（参见 Ex1/Ex2）。

### 6.2 `NHOID` 与 [[OI_非宿主生物标识]] 的协同

- 简单细菌研究：`MS.NHOID` 直接填标准菌名（如 `ENTEROCOCCUS FAECALIS`、`MYCOBACTERIUM TUBERCULOSIS`），可不单独提交 `OI`。
- 病毒/亚型/参考株研究（如 HIV、HCV、流感）：在 **`oi.xpt`** 中为每个唯一分类组合分配唯一 `NHOID`（如 `HIV1MC`、`H77`），用 `OIPARMCD`/`OIPARM`/`OIVAL` 按层级描述 `SPECIES`→`TYPE`/`GENOTYPE`→`GROUP`→`SUBTYPE`；`MS.NHOID` 精确引用 `OI.NHOID`。

---

## 7. IG 3.4 官方 3 个 MB/MS 联动 Examples 全量精编（PDF p.256–263）

### Example 1：E-test + Macro Broth Dilution + Disk Diffusion 三种方法全展示〔p.256–257〕

同一份皮肤体液样本（`SPEC01`）检出 `ENTEROCOCCUS FAECALIS`，两家实验室用 3 种方法测 `Sponsor Drug` 与 `Amoxicillin`（`MSLNKGRP` 通过 `RELREC` 全部连回 `MB.MBLNKID=1/2`）：

| MSSEQ | MSGRPID | MSREFID | MSLNKGRP | MSTESTCD | MSAGENT | MSCONC | MSCONCU | MSORRES | MSORRESU | MSSTRESC | MSSTRESN | MSSTRESU | MSNAM | MSMETHOD |
| ---: | --- | --- | --- | --- | --- | ---: | --- | --- | --- | --- | ---: | --- | --- | --- |
| 1 | `1` | `SPEC01` | `1` | `MIC` | `Sponsor Drug` | | | `0.25` | `ug/dL` | `0.25` | 0.25 | `ug/dL` | `CENTRAL LAB ABC` | `EPSILOMETER` |
| 2 | `1` | `SPEC01` | `1` | `MICROSUS` | `Sponsor Drug` | | | `SUSCEPTIBLE` | | `SUSCEPTIBLE` | | | `CENTRAL LAB ABC` | `EPSILOMETER` |
| 3 | `2` | `SPEC01` | `1` | `MIC` | `Amoxicillin` | | | `1` | `ug/dL` | `1` | 1 | `ug/dL` | `CENTRAL LAB ABC` | `EPSILOMETER` |
| 4 | `2` | `SPEC01` | `1` | `MICROSUS` | `Amoxicillin` | | | `RESISTANT` | | `RESISTANT` | | | `CENTRAL LAB ABC` | `EPSILOMETER` |
| 5 | | `SPEC01` | `2` | `MICROSUS` | `Sponsor Drug` | 0.5 | `ug/dL` | `SUSCEPTIBLE` | | `SUSCEPTIBLE` | | | `LOCAL LAB XYZ` | `MACRO BROTH DILUTION` |
| 6 | | `SPEC01` | `2` | `MICROSUS` | `Amoxicillin` | 0.5 | `ug/dL` | `RESISTANT` | | `RESISTANT` | | | `LOCAL LAB XYZ` | `MACRO BROTH DILUTION` |
| 7 | `3` | `SPEC01` | `2` | `DIAZOINH` | `Sponsor Drug` | | | `23` | `mm` | `23` | 23 | `mm` | `LOCAL LAB XYZ` | `DISK DIFFUSION` |
| 8 | `3` | `SPEC01` | `2` | `MICROSUS` | `Sponsor Drug` | | | `SUSCEPTIBLE` | | `SUSCEPTIBLE` | | | `LOCAL LAB XYZ` | `DISK DIFFUSION` |
| 9 | `4` | `SPEC01` | `2` | `DIAZOINH` | `Amoxicillin` | | | `25` | `mm` | `25` | 25 | `mm` | `LOCAL LAB XYZ` | `DISK DIFFUSION` |
| 10 | `4` | `SPEC01` | `2` | `MICROSUS` | `Amoxicillin` | | | `RESISTANT` | | `RESISTANT` | | | `LOCAL LAB XYZ` | `DISK DIFFUSION` |

*(注：全行 `NHOID = "ENTEROCOCCUS FAECALIS"`；Row 9 已补正原文漏填的 `MSSTRESC="25"`。)*

### Example 2：痰培养多菌纵向药敏追踪（接 MB Ex2）〔p.259〕

演示 `SP01`（*S. pneumoniae*，2 药）、`SP02`（*K. pneumoniae*，2 药）、`SP03`（*K. pneumoniae*，Penicillin MIC 从 `0.023` 变 `0.026 mg/L` 仍 `INTERMEDIATE`），全部用 `EPSILOMETER`，每对 `MIC` + `MICROSUS` 共享同一个 `MSGRPID`（1–5）。

> **样本关联核查**　原例 pp.258–259 中，`SP03` 在 MB 培养为 `NO GROWTH`，MS 第 9–10 行却列有该样本的肺炎克雷伯菌药敏。保留原例供对照，实际建库须复核样本号和菌株来源。

| MSSEQ | NHOID | MSREFID | MSGRPID | MSTESTCD | MSAGENT | MSORRES | MSORRESU | MSSTRESN | MSSTRESU | MSDTC |
| ---: | --- | --- | --- | --- | --- | --- | --- | ---: | --- | --- |
| 1 | `STREPTOCOCCUS PNEUMONIAE` | `SP01` | `1` | `MIC` | `Sponsor Drug` | `0.004` | `mg/L` | 0.004 | `mg/L` | `2005-06-19T08:00` |
| 2 | `STREPTOCOCCUS PNEUMONIAE` | `SP01` | `1` | `MICROSUS` | `Sponsor Drug` | `SUSCEPTIBLE` | | | | `2005-06-19T08:00` |
| 3 | `STREPTOCOCCUS PNEUMONIAE` | `SP01` | `2` | `MIC` | `Penicillin` | `0.023` | `mg/L` | 0.023 | `mg/L` | `2005-06-19T08:00` |
| 4 | `STREPTOCOCCUS PNEUMONIAE` | `SP01` | `2` | `MICROSUS` | `Penicillin` | `RESISTANT` | | | | `2005-06-19T08:00` |
| 5–6 | `KLEBSIELLA PNEUMONIAE` | `SP02` | `3` | `MIC`/`MICROSUS` | `Sponsor Drug` | `0.125` / `SUSCEPTIBLE` | `mg/L` | 0.125 | `mg/L` | `2005-06-26T08:00` |
| 7–8 | `KLEBSIELLA PNEUMONIAE` | `SP02` | `4` | `MIC`/`MICROSUS` | `Penicillin` | `0.023` / `INTERMEDIATE` | `mg/L` | 0.023 | `mg/L` | `2005-06-26T08:00` |
| 9–10 | `KLEBSIELLA PNEUMONIAE` | `SP03` | `5` | `MIC`/`MICROSUS` | `Penicillin` | `0.026` / `INTERMEDIATE` | `mg/L` | 0.026 | `mg/L` | `2005-07-06T08:00` |

### Example 3：结核表型（有 `MSCONC`）vs 基因型 NAAT（无 `MSCONC` + `SPDEVID`）〔p.262–263〕

| MSSEQ | SPDEVID | NHOID | MSREFID | MSLNKID | MSTESTCD | MSAGENT | MSCONC | MSCONCU | MSORRES | MSSTRESC | MSSPEC | MSLOC | MSMETHOD |
| ---: | --- | --- | --- | --- | --- | --- | ---: | --- | --- | --- | --- | --- | --- |
| 1 | | `MYCOBACTERIUM TUBERCULOSIS` | `100.4` | `2` | `MICROSUS` | `Rifampicin` | 1 | `ug/mL` | `RESISTANT` | `RESISTANT` | `LAVAGE FLUID` | `STOMACH` | `ANTIBIOTIC AGAR SCREEN` |
| 2 | | `MYCOBACTERIUM TUBERCULOSIS` | `100.5` | `3` | `MICROSUS` | `Isoniazid` | 0.2 | `ug/mL` | `SUSCEPTIBLE` | `SUSCEPTIBLE` | `LAVAGE FLUID` | `STOMACH` | `ANTIBIOTIC AGAR SCREEN` |
| 3 | `ABC765` | `MYCOBACTERIUM TUBERCULOSIS` | `100.2` | | `MICROSUS` | `Rifampicin` | | | `RESISTANT` | `RESISTANT` | `LAVAGE FLUID` | `STOMACH` | `NUCLEIC ACID AMPLIFICATION TEST` |
| 4 | `ABC765` | `MYCOBACTERIUM TUBERCULOSIS` | `100.2` | | `MICROSUS` | `Isoniazid` | | | `SUSCEPTIBLE` | `SUSCEPTIBLE` | `LAVAGE FLUID` | `STOMACH` | `NUCLEIC ACID AMPLIFICATION TEST` |

> **单位映射**　上表保留原例 `ug/mL`。按 SDTM CT 2024-09-27 和 2026-03-27 的 `UNIT`，前两行 `MSCONCU` 用 `mg/L`（C64572），`MSCONC` 分别为 1 和 0.2。这里的单位对应药物浓度，定性药敏结论无需填写结果单位。

*(注：配套 `BE`/`BS`/`RELSPEC`/`DI`/`RELREC` 见 [[MB_微生物学样本]] Example 3；`SUPPMS` 的 `IDVAR` 应修正为 `MSREFID`、`QNAM` 截断为 `MSMEDTYP` ≤8 字符。)*

---

## 8. Spec 撰写要点

### 8.1 MS Spec 5 张表必检清单

| 工作表 | 必检项 |
| --- | --- |
| **`Datasets`** | `MS` / `Microbiology Susceptibility` / `FINDINGS` / `Tabulation` / 结构与 Key 对齐 Section 6.3.5.7.2。 |
| **`Variables`** | 以 61 个规范表变量为起点，按业务判断追加列；核对 `MSDTC`=`Perm`、`MSAGENT`=`Exp`、`MSGRPID`=`Perm`、`MSRESCAT`=`Perm`、`MSEVLINT`/`MSEVINTX` 位于末尾；按需追加 `SPDEVID`/`MSLNKGRP`。 |
| **`Methods`** | 写明 `NHOID` 构造/对齐规则（与 `OI` 一致）、定性/定量/基因型 `MSCONC` 清空规则、`MIC`+`MICROSUS` 成对 `MSGRPID` 规则、S/I/R 判读折点标准（CLSI/EUCAST 版本）、`MSLLOQ`/`MSULOQ` 处理。 |
| **`CodeLists`** | `(MSTESTCD)`、`(MSTEST)`、`(UNIT)`、`(NRIND)`、`(MSRESCAT)`、`(METHOD)`、`(SPECTYPE)`、`(EVAL)`、`(MEDEVAL)`。 |
| **`ValueLevel`** | 按 `MSTESTCD`（`MIC` vs `DIAZOINH` vs `MICROSUS`）区分数值/字符结果与单位。 |

---

## 9. 与其他域的跨表一致性勾稽矩阵

| 关联域 | 关键勾稽规则（QC 必查） |
| --- | --- |
| [[DM_人口学]] | `USUBJID` ∈ `DM.USUBJID`；`MSDY` 基于 `DM.RFSTDTC`（无 0）；`MSLOBXFL` 基于 `DM.RFXSTDTC`。 |
| [[MB_微生物学样本]] | `MS` 每条记录原则上须对应 `MB` 检出记录（同 `USUBJID`、样本 `MSREFID=MBREFID`、采集时间 `MSDTC=MBDTC`；若配 `RELREC`，核查 `MB.MBLNKID` ↔ `MS.MSLNKGRP`）。 |
| [[OI_非宿主生物标识]] | 若提交 `OI`，**所有 `MS.NHOID` 必须存在于 `OI.NHOID`** 且拼写一致。 |
| [[GF_基因组学发现]] | 基因型检测同时产出具体突变与 S/R 时，突变进 `GF`、药敏进 `MS`，须通过 `RELREC` 双向关联。 |
| [[BE_生物样本事件]] | `MS.MSREFID` ⊆ `BE.BEREFID`；培养起止时间通过 `RELREC`（`BE.BELNKID` ↔ `MS.MSLNKID`）关联（见 Ex3）。 |
| [[DI_器械标识]] | 若使用 `SPDEVID`（NAAT 仪），须存在于 `DI.SPDEVID`。 |
| [[EX_暴露]] | 警惕 `MSAGENT`（体外药敏药物）与 `EX.EXTRT`（体内给药）语义完全不同，勿混用或错关联。 |
| [[SUPP_补充限定]] | `SUPPMS` 中 `RDOMAIN='MS'`、`QNAM` ≤8 字符、`IDVAR` 必须是 `MS` 中真实存在的变量名（如 `MSREFID`/`MSSEQ`，切勿错写 `MBREFID`）。 |

---

## 10. 常见错误清单 + Pinnacle 21 核查对照与 cSDRG 说明模板

### 10.1 高频错误快速自查表

| 类别 | 典型错误 | 正确做法 |
| --- | --- | --- |
| **旧模板差异** | 照搬旧列或按列数批量删除 | 按第 255 页假设 5 逐项判断，结合实际采集核对 `MSENDTC`、`MSSTRF` 等变量。 |
| **角色/用途** | 把菌名写进 `MSORRES`；或把药敏后推断的菌名反填进 `NHOID` | 菌名进 `NHOID`（仅试验前已知）；`MSORRES` 放 S/I/R 或 MIC |
| **浓度列** | 定量 MIC 或基因型 NAAT 填了 `MSCONC`/`MSCONCU`；定性表型漏填 `MSCONC`/`MSCONCU` | 严格按第 6.1 节四形态表执行 |
| **旧分类习惯** | 仍把 S/I/R 放进 `MSRESCAT` | 改用独立 `MICROSUS` 行并写入 `MSORRES`/`MSSTRESC` |
| **超限数值** | `MIC <= 0.25` 却把 `MSSTRESN` 写成 `0.25` 或 `0` | 保留字符 `MSSTRESC`，`MSSTRESN` 留空，配合 `MSLLOQ`/`MSULOQ` |
| **属性** | 把 `MSDTC`、`MSGRPID`、`MSRESCAT` 误标为 `Exp` | 三者在 IG 3.4 规范表均为 **`Perm`** |
| **关联** | 用 `MSGRPID` 跨表连 `MB`；照抄原文 `suppms` 的 `MBREFID` / `MSMEDTYPE` | 改用 `NHOID`/`MSREFID`/`MSLNKGRP`；`SUPPMS` 严格 `MSREFID` 与 ≤8 字符 `QNAM` |

### 10.2 高频 Pinnacle 21 提示与 cSDRG 话术

| P21 检查（FDA 2508.1）与项目核查 | 常见原因 | 处理与 cSDRG 说明模板 |
| --- | --- | --- |
| 项目核查（追加变量） | 未区分通用变量与非标准字段 | 按假设 5 和通用规则核对用途。`MSMODIFY` 通常不用。`SPDEVID`、`MSLNKGRP` 可参考第 6.3.5.7.3 节示例。 |
| 对照 IG 规范表人工复核Core 和 CT | `MSDTC` 错写 `Exp`、`MSNRIND` 漏绑 `(NRIND)` | 对照第 3.2 节逐字修正 |
| `SD1123`（`MSSTAT=NOT DONE` 却有 `MSORRES`） | `NOT DONE` 但 `MSORRES` 非空 | 回查实际检测情况。确未做则清除误带的原始和标准结果，确已做则纠正状态。 |
| `CT2002`（可扩展码表术语检查，具体规则号与级别以目标 P21 规则库为准） | `MICROSUS` 结果未标准化为全拼（如留 `S`/`R`） | 标准化为 `SUSCEPTIBLE`/`INTERMEDIATE`/`RESISTANT` |
| `SD1022`（SUPPQUAL 的 `QNAM` 命名不合法，包括超过 8 字符） | 照抄原文 Ex3 的 `MSMEDTYPE`（9 字符） | 改为 `MSMEDTYP` |

---

## 11. SDTMIG v3.4 vs v3.3 差异清单（以 SDTMIG v3.4 Section 6.3.5.7.2 原表为准）

> **说明**：SDTMIG v3.4 Appendix E 未单独列出 Section 6.3.5.7.2 的专属变更条目；下表按旧模板（71 个候选项）与 **SDTMIG v3.4 Section 6.3.5.7.2 原表（p.252–255，61 变量）**逐列比对整理。

| 变更项 | 旧模板对照 | SDTMIG v3.4（以原表为准） | Spec 升级动作 |
| --- | --- | --- | --- |
| **变量总数** | 71 个候选项 | 规范表 61 个 | 实交列数取决于适用的 Perm 和追加变量。 |
| **需复核的 10 项** | `MSMODIFY`、`MSENDTC`、`MSENDY`、`MSSTRF`、`MSENRF`、`MSSTRTPT`、`MSSTTPT`、`MSENRTPT`、`MSENTPT`、`MSSPCUFL` | 未列入 61 个规范表变量 | 区分通常不用的 `MSMODIFY` 与其他时间或样本变量。按假设 5 和第 4.4.8 节核实需要后选列，在 Define 中说明。 |
| **末尾区间变量** | `MSEVLINT`、`MSEVINTX` | **保留在规范表第 60–61 位**（`MSEVLINT` 格式列明确为 **`ISO 8601 duration or interval`**，均为 `Perm`） | 按实际区间含义填写，另判断是否需记录采集结束时间。 |
| **基因型突变跨域引用** | 原引 PGx `PF` | Assumption 1b 更新为 **`GF`（Genomic Findings）** | 同时有突变与药敏时关联 `GF`（见 [[GF_基因组学发现]]） |
| **Core / Role / CT** | `MSDTC`/`MSGRPID`/`MSRESCAT` 为 Perm | 保持不变；`MSNRIND` 绑 **`(NRIND)`**；ISO 8601 格式细化 | 核对 `(MSTESTCD)`/`(MSTEST)`/`(MSRESCAT)`/`(METHOD)`/`(NRIND)` 的 v3.4 CT 版本 |

项目级全库版本差异见 [[10_版本差异_v3.3与v3.4]]。

---

## 12. 原文页码速查与进阶自测题

### 12.1 原文页码速查（`SDTMIG_v3.4.pdf`）

| 内容 | PDF 页码 |
| --- | --- |
| Dataset-level Metadata 总表（`MS` Structure & Keys） | 18 |
| 6.3.5.7.2 MS Description & Specification（61 变量） | 252–255 |
| MS Assumptions 1–5（定性/定量/基因型 `GF`/`MSDTC`/`BE`/`NHOID`） | 255–256 |
| Example 1（E-test / Macro Broth / Disk Diffusion + `RELREC`） | 256–257 |
| Example 2（痰培养多菌纵向 MIC/S·I·R 追踪） | 259 |
| Example 3（结核表型 vs NAAT 基因型药敏 + `BE`/`DI`/`RELREC`） | 262–263 |
| 9.2 OI 非宿主生物标识（`NHOID` 分类学字典） | 441–443 |
| Appendix E 修订历史（通用条款 & Section 6.3.5 新增） | 452, 456 |

### 12.2 进阶自测题（7 题，点击展开答案）

> [!question]- 题 1：定量 `MIC`、定性表型药敏（Macro Broth Dilution）和仅出 S/R 的 NAAT 基因型药敏，分别该不该填 `MSCONC`/`MSCONCU`？
> **仅定性表型药敏必填 `MSCONC`/`MSCONCU`**（预设药物浓度与单位）。**定量 `MIC`/`DIAZOINH`** 与 **基因型 NAAT 药敏**均**必须留空**（前者浓度本身就是结果；后者检测中未实际加药，见 Assumption 1a-ii 与 1b-i）。

> [!question]- 题 2：某结核基因型检测同时报告了 `rpoB S531L` 突变和“利福平耐药（RESISTANT）”，该如何拆分到 SDTM 域？
> 严格按 Assumption 1b：具体突变位点 `rpoB S531L` 放入 **[[GF_基因组学发现]]**（v3.4 替代原 `PF`）；利福平耐药结果放入 **MS**（`MSAGENT="Rifampicin"`、`MSCONC` 空、`MSORRES="RESISTANT"`），两者通过 **[[RELREC_记录关系]]** 关联。

> [!question]- 题 3：自 SDTMIG v3.3 起，为什么不该再用 `MSRESCAT` 把数值 MIC 分类成 `SUSCEPTIBLE`/`INTERMEDIATE`/`RESISTANT`？正确做法是什么？
> 因为有些药敏只报定性 S/I/R 而无数值 MIC，为保持结构一致，**S/I/R 应统一放入独立行 `MSTESTCD="MICROSUS"` 的 `MSORRES`/`MSSTRESC` 中**，并通过 `MSGRPID` 与同菌同药的 `MIC` 数值行编组；`MSRESCAT` 已降为 `Perm`。

> [!question]- 题 4：在 IG 3.4 `MS` 规范表中，`MSDTC`、`MSGRPID`、`MSAGENT` 的 Core 分别是什么？
> `MSDTC` = **`Perm`**（不同于 `MB.MBDTC` 的 `Exp`）；`MSGRPID` = **`Perm`**；`MSAGENT` = **`Exp`**。

> [!question]- 题 5：旧模板多出的 10 项应怎样处理？规范表末尾保留了哪些区间变量？
> 对照第 11 节的差异清单逐项评估。`MSMODIFY` 通常不用，其他时间或样本变量按实际用途核对。第 60–61 项为 `MSEVLINT` 和 `MSEVINTX`。

> [!question]- 题 6：如何用 `NHOID` 和 `OI` 域协同表示病毒亚型（如 HCV 1a 参考株 H77）？
> 在 [[OI_非宿主生物标识]]（`oi.xpt`）中以 `NHOID="H77"` 建立 3 行层级记录（`SPECIES=HCV`、`GENOTYPE=1`、`SUBTYPE=A`），然后在 `ms.xpt` 中所有针对该参考株的药敏记录均填写相同的 **`NHOID="H77"`**，且 `NHOID` 只能基于试验前已知身份赋值。

> [!question]- 题 7：直接照抄 IG 3.4 Example 3 的 `suppms.xpt` 会踩哪两个 P21 硬错误？
> ① `IDVAR` 误写为 **`MBREFID`**（正确应为 **`MSREFID`**）；② `QNAM` 误写为 **`MSMEDTYPE`**（9 字符，超 ≤8 字符硬限制，应缩短如 `MSMEDTYP`）。

---

## 相关笔记

- [[00_SDTM教程总索引]]
- [[MB_微生物学样本]]（域对父域）
- [[OI_非宿主生物标识]]（`NHOID` 分类学字典）
- [[GF_基因组学发现]]（耐药突变位点）
- [[BE_生物样本事件]] / [[RELSPEC_相关样本_v3.4]] / [[DI_器械标识]]
- [[MI_显微镜发现]] / [[LB_实验室检查]] / [[EX_暴露]]
- [[DM_人口学]] / [[SUPP_补充限定]] / [[RELREC_记录关系]]
- [[06_日期时间与ISO8601]] / [[07_受控术语与编码]] / [[09_DefineXML与Pinnacle21]] / [[10_版本差异_v3.3与v3.4]]
