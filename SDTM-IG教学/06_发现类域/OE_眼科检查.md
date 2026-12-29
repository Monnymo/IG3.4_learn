---
title: OE 眼科检查（Ophthalmic Examinations）
tags:
  - SDTM
  - SDTMIG34
  - 发现类
  - 身体系统域
  - OE
  - Spec参考
category: 发现类域
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
related:
  - "[[00_SDTM教程总索引]]"
  - "[[MO_形态学]]"
  - "[[DM_人口学]]"
  - "[[PR_操作与程序]]"
  - "[[AE_不良事件]]"
  - "[[NV_神经系统发现]]"
  - "[[SC_受试者特征]]"
  - "[[LB_实验室检查]]"
  - "[[QS_问卷]]"
  - "[[DI_器械标识]]"
  - "[[SUPP_补充限定]]"
  - "[[RELREC_记录关系]]"
created: 2026-12-06
updated: 2026-12-20
---

# OE 眼科检查（Ophthalmic Examinations）

> 域规范表 [IG 第 299 页](../../SDTMIG_v3.4.pdf#page=299) 至 [IG 第 301 页](../../SDTMIG_v3.4.pdf#page=301) · [来源索引](../../SDTMIG_v3.4_来源索引.md) · [变量与数据集出处](../../SDTMIG_v3.4_来源文件/变量逐行出处.md) · [规则及行号](../../SDTMIG_v3.4_来源文件/校验规则出处.md)
> 页码对应 IG 原表。中文释义、来源候选项、长度和项目示例包含教学补充。

> [!summary] 定位：写 OE Spec 的单点参考手册（无需再翻 IG 3.4）
> - `OE` 是 **SDTMIG v3.4 Section 6.3.7.5（PDF p.298–305）** 定义的身体系统发现域，承载测量**眼部健康与视觉状态**的检查与发现（视力、眼压、裂隙灯、眼底、OCT、角膜/晶状体/虹膜/黄斑检查、眼部舒适度等）。
> - **v3.4 关键变化**：① `MO`（Morphology）域在 SDTMIG v3.4 正式退役（Section 6.3.6, p.285），**眼部形态学 + 生理学发现统一归入 `OE`**；② **`--CLSIG` 已晋升为 Findings 通用标准变量**（Section 4.5.5, Appendix E p.454/456），因此 **`OECLSIG` 直接放在 `oe.xpt` 主表**（IG Ex1–Ex3），不再误放 `SUPPOE`；③ 移除各域独立 `Domain Version` 编号（Appendix E, p.453）。
> - 本文完整收录 Section 6.3.7.1 通用规范对照、**52 个标准变量逐字规范（Req 6 / Exp 12 / Perm 34；Char 42 / Num 10）+ 1 个常用主表追加变量 `OECLSIG`**、CT 摘要、3 条 Assumptions、**4 个官方案例全量数据（含 `suppoe`/`pr`/`di`/`relrec`/`ae` 联表与原文笔误提示）**、Spec 要点、跨表勾稽、P21/cSDRG 模板、v3.4 vs v3.3 差异、页码速查与 7 道自测题。
> - Excel 可直接复制粘贴的 Spec 模板：[OE_Variables_IG34.csv](../11_Spec模板库/OE_Variables_IG34.csv)（52 标准变量 + 1 追加 `OECLSIG`，UTF-8 BOM）。

分类：发现类域（身体系统形态/生理组 Section 6.3.7） ｜ 总索引：[[00_SDTM教程总索引]] ｜ 姊妹域：[[CV_心血管系统发现]]、[[MK_肌肉骨骼系统发现]]、[[NV_神经系统发现]]、[[RE_呼吸系统发现]]、[[RP_生殖系统发现]]、[[UR_泌尿系统发现]]

---

## 1. OE 定位与边界（放什么 / 不放什么）

**IG 3.4 官方定义**（p.298）：
> *A findings domain that contains tests that measure a person's ocular health and visual status, to detect abnormalities in the components of the visual system, and to determine how well the person can see.*

**核心判准**：问自己三个问题——① 这是**眼球结构或视觉功能**的检查结果（而非操作过程/设备参数）吗？② 它**不是**视神经/视觉通路神经电生理（如 VEP）吗？③ 若涉及虹膜颜色，药物**可能改变**且需随访吗？都回答“是”，就放 `OE`。

| ✅ 放 OE（眼部健康与视觉状态） | ❌ 不放 OE（应放哪里） |
|---|---|
| 视力检查（ETDRS 字母数 `NUMLCOR`、Snellen、logMAR、对比敏感度） | 视觉诱发电位 **VEP**（`N75LAT`/`P100LAT`/`N145LAT`/`P100AMP`/`INTP`） → [[NV_神经系统发现]]（`NVMETHOD="EEG"`） |
| 眼压（IOP, `mmHg`）、杯盘比（`CUPDISC`, `RATIO`） | **不预期随药物改变**的固有虹膜颜色 → [[SC_受试者特征]]（IG Ex2 p.302 明文边界） |
| 裂隙灯 / 眼底检查：晶状体状态（`LENSSTAT`）、结膜充血（`HYPERMIA`）、黄斑水肿（`EDEMA`）、总体判读（`INTP`） | 眼痛、结膜炎、干眼加重等不良事件 → [[AE_不良事件]]（可同步填 **`FOCID`**=`OD`/`OS`/`OU`） |
| 光学相干断层扫描（OCT）测量结果：视网膜/黄斑厚度（`THICK`, `um`）、角膜厚度等形态学结果（原 `MO` 内容） | OCT / 眼底照相 / 视野检查的**操作过程**（操作时间、是否完成、未做原因、设备编号） → [[PR_操作与程序]] |
| 药物**可能改变**、需随访监测的虹膜颜色（`COLOR`, `OELOC="IRIS"`，IG Ex2） | OCT 仪、裂隙灯、眼压计型号/制造商/序列号 → [[DI_器械标识]]（以及变化属性 `DO`/`DU`） |
| 方案作为检查结果收集的滴眼液舒适度 VAS 评分（`EYDCOMGR`, `OECAT="OCULAR COMFORT"`，IG Ex4） | 泪液、房水标本实验室检测 → [[LB_实验室检查]] |
| 视野、色觉、角膜内皮细胞计数 | 视觉相关生活质量标准化问卷（如 NEI VFQ-25） → [[QS_问卷]] |
| | 眼部肿瘤病灶识别与追踪测量 → [[TU_肿瘤识别]] / [[TR_肿瘤结果]] |

> [!tip] 零基础速记：`FOCID` vs `OELAT` 到底有什么区别？
> - **`FOCID`（研究关注点）**：不可扩展 codelist **`(OEFOCUS)`**，仅允许 **`OD`**（右眼）、**`OS`**（左眼）、**`OU`**（双眼）。在眼科研究中它不仅放在 `OE`，还应同步放入 **`AE`、`PR` 等所有眼相关域**（Assumption 2, p.301）。
> - **`OELAT`（解剖侧别）**：codelist `(LAT)`，取 **`RIGHT` / `LEFT` / `BILATERAL`**。**即使已经填了 `FOCID`，也必须同时填写 `OELOC` 和 `OELAT`**（Assumption 2 原话：*"Whether or not FOCID is used in a study, --LOC and --LAT should be populated in records related to the eyes."*）。
> - **绝对禁止**：在 `OELAT` 填 `OD`/`OS`/`OU`，或在 `FOCID` 填 `RIGHT`/`LEFT`/`BOTH`！

---

## 2. 数据集级元数据与物理结构（Datasets Spec 直接抄）

### 2.1 `Datasets` 表标准元数据（Section 3.2.1 p.19 & Section 6.3.7.5 p.298–299）

| 元数据属性 | 标准取值 | 备注 |
|---|---|---|
| Dataset Name | `OE` | 域缩写大写 |
| Filename | `oe.xpt` | SAS Transport V5 小写 |
| Dataset Label | `Ophthalmic Examinations` | 23 字符（≤40） |
| Class | `FINDINGS` | 发现类（Section 6.3.7 形态/生理组） |
| Structure | `One record per ophthalmic finding per method per location, per time point per visit per subject` | 每个受试者、每次访视、每个时点、每个部位、每种方法、每项眼科发现一行（注意原文 `location,` 后带逗号） |
| Purpose | `Tabulation` | 制表数据集 |
| Repeating | `Yes` | 受试者内多行 |
| IsReferenceData | `No` | 受试者级数据 |
| Primary Keys | `STUDYID`, `USUBJID`, `FOCID`, `OETESTCD`, `OETSTDTL`, `OEMETHOD`, `OELOC`, `OELAT`, `OEDIR`, `VISITNUM`, `OEDTC`, `OETPTREF`, `OETPTNUM`, `OEREPNUM` | **共 14 个字段**（Section 3.2.1 官方表 p.19，注意旧版教程严重漏写！） |
| 配套数据集 | `SUPPOE`（`suppoe.xpt`）、`RELREC`（`relrec.xpt`） | 多方位 `OEDIR1/2`、散瞳状态 `OEEDILST`、读片日期 `OEEVLDTC`、量表标准 `OERESCRT` 等放 `SUPPOE` |
| 标准变量总数 | **52 个**（另附 1 个主表常用 `OECLSIG`） | **Req 6 / Exp 12 / Perm 34**；**Char 42 / Num 10** |

### 2.2 `OE` 与通用表（6.3.7.1）及姊妹域（`CV`/`RE`/`RP`）的核心差异

| 对比项 | Section 6.3.7.1 通用表（p.286） | `OE` 专表（p.299–301） | `RE` 专表（p.308–310） | `RP` 专表（p.305–306） |
|---|---|---|---|---|
| **总标准变量数** | 12 个骨架 | **52 个**（全组最多！） | **47 个** | **36 个**（全组最少！） |
| **`FOCID` / `SPDEVID`** | 未单列 | 有 **`FOCID`** `(OEFOCUS)`，无 `SPDEVID` | 有 **`SPDEVID`**，无 `FOCID` | 两者皆无 |
| **`--TESTDTL` / `--XFN` / `--ACPTFL` / `--PORTOT`** | 未单列 | **全部具备**（`OETSTDTL`, `OEXFN`, `OEACPTFL`, `OEPORTOT`） | 均无 | 均无 |
| **正常范围 vs 参考值** | 未单列 | 有 **正常范围 7 列**（`ORNRLO/HI`, `STNRLO/HI`, `STNRC`, `NRIND`, `RESCAT`），**无** `ORREF`/`STREF*` | 有 **预计值 3 列**（`ORREF`, `STREFC`, `STREFN`），**无** `ORNRLO/HI` | 两者皆无 |
| **结果与单位 Core** | `--ORRES`/`--STRESC` 为 `Exp` | **`OEORRESU`、`OESTRESN`、`OESTRESU` 均为 `Exp`!** | 均为 `Perm` | 均为 `Perm` |
| **部位/侧别/方法 Core** | 未单列 | **`OELOC`、`OELAT`、`OEMETHOD` 均为 `Exp`!** | 均为 `Perm` | **无此 3 列** |
| **`--LOBXFL` / `--DY` Core** | 均为 `Exp` | **均为 `Exp`!**（与通用表一致） | `RELOBXFL=Exp`, `REDY=Perm` | **均为 `Perm`!** |
| **`--LNKGRP` Label** | 未单列 | `Link Group`（无 ID） | `Link Group`（无 ID） | `Link Group ID`（带 ID） |

> [!warning] OE 的 Core 要求是身体系统域里最严格的
> 在 52 个标准变量里，**多达 12 个是 `Exp`**：除常规 5 个外，额外把 **`OEORRESU`、`OESTRESN`、`OESTRESU`、`OELOC`、`OELAT`、`OEMETHOD`、`OEDY`** 全部定为 `Exp`！做 Spec 时切忌直接照抄 `CV`/`RE` 的 `Perm`。

---

## 3. 52 个标准变量全量规范表（Variables Spec 直接抄）

按 **SDTMIG v3.4 PDF p.299–301** 官方物理顺序逐字核对，**Req 6 / Exp 12 / Perm 34**，**Num 10**（`OESEQ`、`OESTRESN`、`OESTNRLO`、`OESTNRHI`、`OEREPNUM`、`VISITNUM`、`VISITDY`、`TAETORD`、`OEDY`、`OETPTNUM`）、**Char 42**。另在 3.4 末尾以斜体 `*39.1*` 标出 v3.4 晋升并在 Examples 1–3 主表出现的 **`OECLSIG`**。

> 整列复制粘贴直接打开：[OE_Variables_IG34.csv](../11_Spec模板库/OE_Variables_IG34.csv)（UTF-8 with BOM）。

### 3.1 标识类（Identifier，8 个）

| # | Variable Name | Variable Label | Type | Controlled Terms / Format | Role | Core | 说明与 Spec 要点 |
|---:|---|---|---|---|---|---|---|
| 1 | `STUDYID` | Study Identifier | Char | | Identifier | **Req** | 研究唯一编号，全库一致 [IG 第 299 页](../../SDTMIG_v3.4.pdf#page=299) |
| 2 | `DOMAIN` | Domain Abbreviation | Char | `OE` | Identifier | **Req** | 固定填 `OE` [IG 第 299 页](../../SDTMIG_v3.4.pdf#page=299) |
| 3 | `USUBJID` | Unique Subject Identifier | Char | | Identifier | **Req** | 全局唯一受试者号，须存在于 [[DM_人口学]] [IG 第 299 页](../../SDTMIG_v3.4.pdf#page=299) |
| 4 | `FOCID` | Focus of Study-Specific Interest | Char | `(OEFOCUS)` | Identifier | Perm | 不可扩展：`OD` / `OS` / `OU`；眼科研究强烈建议填并同步至关联 `AE`/`PR`（已入官方 Keys） [IG 第 299 页](../../SDTMIG_v3.4.pdf#page=299) |
| 5 | `OESEQ` | Sequence Number | **Num** | | Identifier | **Req** | 受试者内唯一正数（原文：May be any valid number） [IG 第 299 页](../../SDTMIG_v3.4.pdf#page=299) |
| 6 | `OEGRPID` | Group ID | Char | | Identifier | Perm | 域内编组 [IG 第 299 页](../../SDTMIG_v3.4.pdf#page=299) |
| 7 | `OELNKID` | Link ID | Char | | Identifier | Perm | 跨域单条记录链接标识。第 304 页原例在 MANY 端使用 `OELNKID`。新建一对多关系时，按第 1.5 节勘误评估 `OELNKGRP`。 [IG 第 299 页](../../SDTMIG_v3.4.pdf#page=299) |
| 8 | `OELNKGRP` | Link Group | Char | | Identifier | Perm | 跨域多对一关联键（注意 Label 无 `ID` 后缀） [IG 第 299 页](../../SDTMIG_v3.4.pdf#page=299) |

### 3.2 主题与分组类（Topic / Synonym / Variable / Grouping Qualifier，5 个）

| # | Variable Name | Variable Label | Type | Controlled Terms / Format | Role | Core | 说明与 Spec 要点 |
|---:|---|---|---|---|---|---|---|
| 9 | `OETESTCD` | Short Name of Ophthalmic Test or Exam | Char | `(OETESTCD)` | Topic | **Req** | ≤8 字符，仅字母/数字/下划线，不以数字开头（如 `NUMLCOR`、`INTP`、`CUPDISC`、`THICK`） [IG 第 299 页](../../SDTMIG_v3.4.pdf#page=299) |
| 10 | `OETEST` | Name of Ophthalmic Test or Exam | Char | `(OETEST)` | Synonym Qualifier | **Req** | ≤40 字符，与 `OETESTCD` 一一对应 [IG 第 299 页](../../SDTMIG_v3.4.pdf#page=299) |
| 11 | `OETSTDTL` | Ophthalmic Test or Exam Detail | Char | `*` | Variable Qualifier | Perm | 对 `OETESTCD`/`OETEST` 的进一步细节描述（已入官方 Keys） [IG 第 299 页](../../SDTMIG_v3.4.pdf#page=299) |
| 12 | `OECAT` | Category for Ophthalmic Test or Exam | Char | `*` | Grouping Qualifier | Perm | 检查大类（如 `VISUAL ACUITY`、`CONTRAST SENSITIVITY`、`OCULAR COMFORT`） [IG 第 299 页](../../SDTMIG_v3.4.pdf#page=299) |
| 13 | `OESCAT` | Subcategory for Ophthalmic Test or Exam | Char | `*` | Grouping Qualifier | Perm | 细分小类（如 `HIGH CONTRAST`、`LOW CONTRAST`） [IG 第 299 页](../../SDTMIG_v3.4.pdf#page=299) |

### 3.3 结果与正常范围类（Result / Variable Qualifier，12 个）

| # | Variable Name | Variable Label | Type | Controlled Terms / Format | Role | Core | 说明与 Spec 要点 |
|---:|---|---|---|---|---|---|---|
| 14 | `OEORRES` | Result or Finding in Original Units | Char | | Result Qualifier | **Exp** | 原始采集结果（如 `120`、`NORMAL`、`RED SPOT VISIBLE`） [IG 第 299 页](../../SDTMIG_v3.4.pdf#page=299) |
| 15 | `OEORRESU` | Original Units | Char | `(UNIT)` | Variable Qualifier | **Exp** | 原始单位（如 `mm`、`um`、`mmHg`、`RATIO`）；★ `Exp` [IG 第 299 页](../../SDTMIG_v3.4.pdf#page=299) |
| 16 | `OEORNRLO` | Normal Range Lower Limit-Original Units | Char | | Variable Qualifier | Perm | 原始单位下正常范围下限（Char） [IG 第 299 页](../../SDTMIG_v3.4.pdf#page=299) |
| 17 | `OEORNRHI` | Normal Range Upper Limit-Original Units | Char | | Variable Qualifier | Perm | 原始单位下正常范围上限（Char） [IG 第 299 页](../../SDTMIG_v3.4.pdf#page=299) |
| 18 | `OESTRESC` | Character Result/Finding in Std Format | Char | | Result Qualifier | **Exp** | 标准化字符结果；所有有效结果必填 [IG 第 299 页](../../SDTMIG_v3.4.pdf#page=299) |
| 19 | `OESTRESN` | Numeric Result/Finding in Standard Units | **Num** | | Result Qualifier | **Exp** | 标准化数值结果；★ `Exp`（定性结果留空，但列须存在） [IG 第 299 页](../../SDTMIG_v3.4.pdf#page=299) |
| 20 | `OESTRESU` | Standard Units | Char | `(UNIT)` | Variable Qualifier | **Exp** | 标准化单位；★ `Exp` [IG 第 299 页](../../SDTMIG_v3.4.pdf#page=299) |
| 21 | `OESTNRLO` | Normal Range Lower Limit-Standard Units | **Num** | | Variable Qualifier | Perm | 标准单位下正常范围下限（Num） [IG 第 299 页](../../SDTMIG_v3.4.pdf#page=299) |
| 22 | `OESTNRHI` | Normal Range Upper Limit-Standard Units | **Num** | | Variable Qualifier | Perm | 标准单位下正常范围上限（Num） [IG 第 300 页](../../SDTMIG_v3.4.pdf#page=300) |
| 23 | `OESTNRC` | Normal Range for Character Results | Char | | Variable Qualifier | Perm | 字符/等级结果的正常范围（如 `Negative to Trace`） [IG 第 300 页](../../SDTMIG_v3.4.pdf#page=300) |
| 24 | `OENRIND` | Normal/Reference Range Indicator | Char | `(NRIND)` | Variable Qualifier | Perm | 超范围指示（如 `Y`/`N`、`HIGH`/`LOW`、`NORMAL`/`ABNORMAL`） [IG 第 300 页](../../SDTMIG_v3.4.pdf#page=300) |
| 25 | `OERESCAT` | Result Category | Char | | Variable Qualifier | Perm | 结果分类（如 `POSITIVE`/`NEGATIVE`）；有正常范围时**不替代** `OENRIND` [IG 第 300 页](../../SDTMIG_v3.4.pdf#page=300) |

### 3.4 记录限定、部位、方法与评估者类（Record / Variable Qualifier，15 个 + 追加 `OECLSIG`）

| # | Variable Name | Variable Label | Type | Controlled Terms / Format | Role | Core | 说明与 Spec 要点 |
|---:|---|---|---|---|---|---|---|
| 26 | `OESTAT` | Completion Status | Char | `(ND)` | Record Qualifier | Perm | `NOT DONE` 或空；有结果时必须为空 [IG 第 300 页](../../SDTMIG_v3.4.pdf#page=300) |
| 27 | `OEREASND` | Reason Not Done | Char | | Record Qualifier | Perm | 未做原因，与 `OESTAT="NOT DONE"` 配套 [IG 第 300 页](../../SDTMIG_v3.4.pdf#page=300) |
| 28 | `OEXFN` | External File Path | Char | | Record Qualifier | Perm | 外部文件路径（如视网膜 OCT 图像文件），**不是**检查流水号 [IG 第 300 页](../../SDTMIG_v3.4.pdf#page=300) |
| 29 | `OELOC` | Location Used for the Measurement | Char | `(LOC)` | Record Qualifier | **Exp** | 解剖部位（如 `EYE`、`RETINA`、`CORNEA`、`LENS`、`CONJUNCTIVA`、`IRIS`、`MACULA`、`OPTIC DISC`）；★ `Exp` + Keys [IG 第 300 页](../../SDTMIG_v3.4.pdf#page=300) |
| 30 | `OELAT` | Laterality | Char | `(LAT)` | Variable Qualifier | **Exp** | 侧别（`RIGHT`、`LEFT`、`BILATERAL`）；★ `Exp` + Keys [IG 第 300 页](../../SDTMIG_v3.4.pdf#page=300) |
| 31 | `OEDIR` | Directionality | Char | `(DIR)` | Variable Qualifier | Perm | 方位（`ANTERIOR`、`LOWER`、`PROXIMAL`、`MULTIPLE`）；已入官方 Keys；多方位见 Ex1 `SUPPOE` [IG 第 300 页](../../SDTMIG_v3.4.pdf#page=300) |
| 32 | `OEPORTOT` | Portion or Totality | Char | `(PORTOT)` | Variable Qualifier | Perm | 整体/部分分布（`ENTIRE`、`SINGLE`、`SEGMENT`、`MANY`） [IG 第 300 页](../../SDTMIG_v3.4.pdf#page=300) |
| 33 | `OEMETHOD` | Method of Test or Examination | Char | `(METHOD)` | Record Qualifier | **Exp** | 检查方法（如 `ETDRS EYE CHART`、`SLIT LAMP`、`OPHTHALMOSCOPY`、`OPTICAL COHERENCE TOMOGRAPHY`）；★ `Exp` + Keys [IG 第 300 页](../../SDTMIG_v3.4.pdf#page=300) |
| 34 | `OELOBXFL` | Last Observation Before Exposure Flag | Char | `(NY)` | Record Qualifier | **Exp** | `DM.RFXSTDTC` 前最后一次非缺失观测填 `Y`，否则空 [IG 第 300 页](../../SDTMIG_v3.4.pdf#page=300) |
| 35 | `OEBLFL` | Baseline Flag | Char | `(NY)` | Record Qualifier | Perm | 向后兼容基线标志；权威分析基线在 ADaM [IG 第 300 页](../../SDTMIG_v3.4.pdf#page=300) |
| 36 | `OEDRVFL` | Derived Flag | Char | `(NY)` | Record Qualifier | Perm | 派生记录标志（如均值），填 `Y` 或空 [IG 第 300 页](../../SDTMIG_v3.4.pdf#page=300) |
| 37 | `OEEVAL` | Evaluator | Char | `(EVAL)` | Record Qualifier | Perm | 主观判读评价者角色（`INDEPENDENT ASSESSOR`、`INVESTIGATOR`、`STUDY SUBJECT`） [IG 第 300 页](../../SDTMIG_v3.4.pdf#page=300) |
| 38 | `OEEVALID` | Evaluator Identifier | Char | `(MEDEVAL)` | Variable Qualifier | Perm | 区分同角色多评估者（`RADIOLOGIST1`、`RADIOLOGIST2`） [IG 第 300 页](../../SDTMIG_v3.4.pdf#page=300) |
| 39 | `OEACPTFL` | Accepted Record Flag | Char | `(NY)` | Record Qualifier | Perm | 多评估者时标记被独立评估者接受的记录（`Y` 或空） [IG 第 300 页](../../SDTMIG_v3.4.pdf#page=300) |
| *39.1* | *`OECLSIG`* | *Clinically Significant, Collected* | *Char* | *`(NY)`* | *Record Qualifier* | *Perm* | *Additional（v3.4 Section 4.5.5 晋升 + Ex1–Ex3 主表直接收录）：直接放在 `oe.xpt` 主表，勿误放 `SUPPOE`* |
| 40 | `OEREPNUM` | Repetition Number | **Num** | | Record Qualifier | Perm | 同一时间窗内重复测量序号（如连续测 3 次眼压）；已入官方 Keys [IG 第 300 页](../../SDTMIG_v3.4.pdf#page=300) |

### 3.5 时间类（Timing，12 个）

| # | Variable Name | Variable Label | Type | Controlled Terms / Format | Role | Core | 说明与 Spec 要点 |
|---:|---|---|---|---|---|---|---|
| 41 | `VISITNUM` | Visit Number | **Num** | | Timing | **Exp** | 访视编号（排序用） [IG 第 300 页](../../SDTMIG_v3.4.pdf#page=300) |
| 42 | `VISIT` | Visit Name | Char | | Timing | Perm | 方案定义访视名称 [IG 第 300 页](../../SDTMIG_v3.4.pdf#page=300) |
| 43 | `VISITDY` | Planned Study Day of Visit | **Num** | | Timing | Perm | 计划访视日（相对 `DM.RFSTDTC`） [IG 第 300 页](../../SDTMIG_v3.4.pdf#page=300) |
| 44 | `TAETORD` | Planned Order of Element within Arm | **Num** | | Timing | Perm | 评估所属元素在臂内的计划顺序 [IG 第 301 页](../../SDTMIG_v3.4.pdf#page=301) |
| 45 | `EPOCH` | Epoch | Char | `(EPOCH)` | Timing | Perm | 评估所属试验阶段 [IG 第 301 页](../../SDTMIG_v3.4.pdf#page=301) |
| 46 | `OEDTC` | Date/Time of Collection | Char | `ISO 8601 datetime or interval` | Timing | **Exp** | 检查/采集日期时间（Ex3 中独立读片行填 OCT 图像采集日，读片日期放 `SUPPOE.OEEVLDTC`）；已入官方 Keys [IG 第 301 页](../../SDTMIG_v3.4.pdf#page=301) |
| 47 | `OEDY` | Study Day of Visit/Collection/Exam | **Num** | | Timing | **Exp** | 相对 `DM.RFSTDTC` 整数研究日，无 0；★ `Exp`（不同于 `CV`/`MK`/`NV`/`RE`/`RP`） [IG 第 301 页](../../SDTMIG_v3.4.pdf#page=301) |
| 48 | `OETPT` | Planned Time Point Name | Char | | Timing | Perm | 计划时点名称（如 `UPON INSTILLATION`、`1 MINUTE POST-INSTILLATION`） [IG 第 301 页](../../SDTMIG_v3.4.pdf#page=301) |
| 49 | `OETPTNUM` | Planned Time Point Number | **Num** | | Timing | Perm | 计划时点编号（排序用）；已入官方 Keys [IG 第 301 页](../../SDTMIG_v3.4.pdf#page=301) |
| 50 | `OEELTM` | Planned Elapsed Time from Time Point Ref | Char | `ISO 8601 duration` | Timing | Perm | 相对参考点的计划经过时长（ISO 8601 duration，非钟表时刻） [IG 第 301 页](../../SDTMIG_v3.4.pdf#page=301) |
| 51 | `OETPTREF` | Time Point Reference | Char | | Timing | Perm | 固定参考点描述；已入官方 Keys [IG 第 301 页](../../SDTMIG_v3.4.pdf#page=301) |
| 52 | `OERFTDTC` | Date/Time of Reference Time Point | Char | `ISO 8601 datetime or interval` | Timing | Perm | 参考点的实际日期时间 [IG 第 301 页](../../SDTMIG_v3.4.pdf#page=301) |

> [!note] 明确通常不使用的 Findings 通用限定变量（Assumption 3, p.301）
> `--MODIFY`, `--NSPCES`, `--POS`, `--BODSYS`, `--ORREF`, `--STREFC`, `--STREFN`, `--CHRON`, `--DISTR`, `--ANTREG`, `--LEAD`, `--FAST`, `--TOX`, `--TOXGR`, `--LLOQ`, `--ULOQ`（注意 `OE` 用正常范围变量，**不使用** `--ORREF`/`--STREFC`/`--STREFN`）。

---

## 4. 受控术语（CT）摘要与常用 `SUPPOE` 清单

### 4.1 绑定代码表摘要

| 变量 | Codelist | 可扩展性 | 高频标准值示例（IG 3.4 正文与 Examples） |
|---|---|---|---|
| `DOMAIN` | 固定值 | 非可扩展 | `OE` |
| `FOCID` | **`(OEFOCUS)`** | **非可扩展** | **`OD`**（右眼）、**`OS`**（左眼）、**`OU`**（双眼）——仅此 3 值 |
| `OETESTCD` / `OETEST` | `(OETESTCD)` / `(OETEST)` | 可扩展（核对最新 CT） | `NUMLCOR` / `Number of Letters Correct`、`INTP` / `Interpretation`、`OEEXAM` / `Ophthalmic Examination`、`COLOR` / `Color`、`LENSSTAT` / `Lens Status`、`HYPERMIA` / `Hyperemia`、`CUPDISC` / `Cup to Disc Ratio`、`EDEMA` / `Edema`、`THICK` / `Thickness`、`EYDCOMGR` / `Eye Drop Comfort Grade` |
| `OECAT` / `OESCAT` | `*` | 申办方/CT | `VISUAL ACUITY`、`CONTRAST SENSITIVITY`、`OCULAR COMFORT`；`HIGH CONTRAST` / `LOW CONTRAST` |
| `OEORRESU` / `OESTRESU` | `(UNIT)` | 可扩展 | `mm`、`um`、`mmHg`、`RATIO` |
| `OENRIND` | `(NRIND)` | 可扩展 | `NORMAL`、`ABNORMAL`、`HIGH`、`LOW` |
| `OELOC` | `(LOC)` | 可扩展 | `EYE`、`RETINA`、`CORNEA`、`LENS`、`CONJUNCTIVA`、`IRIS`、`MACULA`、`OPTIC DISC` |
| `OELAT` | `(LAT)` | 可扩展 | `RIGHT`、`LEFT`、`BILATERAL` |
| `OEDIR` | `(DIR)` | 可扩展 | `ANTERIOR`、`LOWER`、`PROXIMAL`、`SUPERIOR`、`TEMPORAL`、`MULTIPLE` |
| `OEPORTOT` | `(PORTOT)` | 可扩展 | `ENTIRE`、`SINGLE`、`SEGMENT`、`MANY` |
| `OEMETHOD` | `(METHOD)` | 可扩展 | `ETDRS EYE CHART`、`SLIT LAMP`、`SLIT LAMP BIOMICROSCOPY`、`OPHTHALMOSCOPY`、`OPTICAL COHERENCE TOMOGRAPHY`、`VISUAL ANALOG SCALE` |
| `OEEVAL` / `OEEVALID` | `(EVAL)` / `(MEDEVAL)` | 可扩展 | `INVESTIGATOR`、`INDEPENDENT ASSESSOR`、`STUDY SUBJECT`；`RADIOLOGIST1` |
| `OESTAT` | `(ND)` | 非可扩展 | `NOT DONE` 或空 |
| `OELOBXFL` / `OEBLFL` / `OEDRVFL` / `OEACPTFL` | `(NY)` | 非可扩展（此处限 `Y` 或空） | `Y` 或空 |
| `OECLSIG` | `(NY)` | 非可扩展 | 允许 `Y`、`N` 或空（参见 Section 4.5.5 p.57） |

常用通用代码表见 [[CT_通用_基础受控术语]]。

### 4.2 官方 Examples 中的 `SUPPOE` 标准非标限定词（NSV）

| `QNAM`（带 `OE` 前缀） | `QLABEL` | `IDVAR` | `QVAL` 示例 | 来源与用途 |
|---|---|---|---|---|
| `OEDIR1`, `OEDIR2`… | `Directionality 1`, `Directionality 2`… | `OESEQ` | `SUPERIOR`, `TEMPORAL` | Ex1（p.302）：当 `OEDIR="MULTIPLE"` 时展开多个解剖方位 |
| `OEEDILST` | `Eye Dilation Status` | `OESEQ` | `DILATED` | Ex2（p.303）：杯盘比等检查的散瞳状态测试条件 |
| `OEEVLDTC` | `Evaluation Date` | `OELNKID` | `2012-04-30` | Ex3（p.303）：独立评估者实际读片日期（主表 `OEDTC` 填图像采集日） |
| `OERESCRT` | `Result Criteria` | `OECAT` | `10-point VAS (1=Best, 10=Worst)` | Ex4（p.305）：舒适度量表评分标准描述（按 `OECAT` 批量关联） |

---

## 5. IG 3.4 官方 Assumptions 精讲（PDF p.301）

1. **Assumption 1（`FOCID` 与 `(OEFOCUS)`）**：在眼科研究中，眼睛通常是治疗/观察部位，适合用 **`FOCID`** 标识，推荐使用不可扩展码表 **`(OEFOCUS)`** 中的 **`OD`**（右眼）、**`OS`**（左眼）、**`OU`**（双眼）。
2. **Assumption 2（跨域 `FOCID` 与必填 `--LOC`/`--LAT`）**：
   - 任何使用 `FOCID` 的研究，都应在**所有受试者级眼相关域**（Findings、Interventions、Events，如 `AE`、`PR`）中纳入 `FOCID`。
   - **无论是否使用 `FOCID`**，眼相关记录都必须填充 **`--LOC`** 与 **`--LAT`**；`OELOC` 可填 `EYE`（整眼）或具体子结构（如 `RETINA`、`CORNEA`、`LENS`、`MACULA`）。
3. **Assumption 3（可扩展与通常不用的变量）**：允许追加任意 Identifiers、Timing 或 Findings 通用限定变量（如 v3.4 晋升的 **`OECLSIG`**），但通常不使用：`--MODIFY`、`--NSPCES`、`--POS`、`--BODSYS`、`--ORREF`、`--STREFC`、`--STREFN`、`--CHRON`、`--DISTR`、`--ANTREG`、`--LEAD`、`--FAST`、`--TOX`、`--TOXGR`、`--LLOQ`、`--ULOQ`。

---

## 6. IG 3.4 官方 4 个 Examples 全量精编（PDF p.301–305）

### Example 1：眼前段裂隙灯检查与多方位 `SUPPOE`（p.301–302）

演示单次访视双眼总体判读（`INTP`）+ 右眼结膜多方位红斑（`OEDIR="MULTIPLE"` + `OECLSIG="Y"`）。

**`oe.xpt`**

| Row | STUDYID | DOMAIN | USUBJID | FOCID | OESEQ | OETESTCD | OETEST | OEORRES | OESTRESC | OELOC | OELAT | OEDIR | OEMETHOD | OEEVAL | OECLSIG | VISITNUM | VISIT | OEDTC |
|---:|---|---|---|---|---:|---|---|---|---|---|---|---|---|---|---|---:|---|---|
| 1 | XXX | OE | XXX-450-110 | OS | 1 | INTP | Interpretation | NORMAL | NORMAL | LENS | LEFT | | SLIT LAMP | INVESTIGATOR | | 1 | SCREENING | 2012-03-20 |
| 2 | XXX | OE | XXX-450-110 | OD | 2 | INTP | Interpretation | ABNORMAL | ABNORMAL | LENS | RIGHT | | SLIT LAMP | INVESTIGATOR | | 1 | SCREENING | 2012-03-20 |
| 3 | XXX | OE | XXX-450-110 | OD | 3 | OEEXAM | Ophthalmic Examination | RED SPOT VISIBLE | RED SPOT VISIBLE | CONJUNCTIVA | RIGHT | MULTIPLE | SLIT LAMP | INVESTIGATOR | Y | 1 | SCREENING | 2012-03-20 |

**`suppoe.xpt`**

| Row | STUDYID | RDOMAIN | USUBJID | IDVAR | IDVARVAL | QNAM | QLABEL | QVAL |
|---:|---|---|---|---|---|---|---|---|
| 1 | XXX | OE | XXX-450-110 | OESEQ | 3 | OEDIR1 | Directionality 1 | SUPERIOR |
| 2 | XXX | OE | XXX-450-110 | OESEQ | 3 | OEDIR2 | Directionality 2 | TEMPORAL |

### Example 2：从前段到后段评估 + 虹膜颜色边界 + 散瞳 `OEEDILST`（p.302–303）

> **IG 重要规则**：本例把虹膜颜色（`COLOR`）放进 `OE`，是因为**该研究药物可能改变虹膜颜色**；否则必须放 **[[SC_受试者特征]]**！

**`oe.xpt`**（`STUDYID="XXX"`, `DOMAIN="OE"`, `USUBJID="XXX-450-120"`, `VISITNUM=1`, `VISIT="SCREENING"`, `OEDTC="2012-04-20"`）

| Row | FOCID | OESEQ | OETESTCD | OETEST | OEORRES | OEORRESU | OESTRESC | OESTRESN | OESTRESU | OELOC | OELAT | OEMETHOD | OEEVAL | OECLSIG |
|---:|---|---:|---|---|---|---|---|---:|---|---|---|---|---|---|
| 1 | OD | 1 | COLOR | Color | BLUE | | BLUE | | | IRIS | RIGHT | SLIT LAMP BIOMICROSCOPY | INVESTIGATOR | |
| 2 | OS | 2 | COLOR | Color | BLUE | | BLUE | | | IRIS | LEFT | SLIT LAMP BIOMICROSCOPY | INVESTIGATOR | |
| 3 | OD | 3 | LENSSTAT | Lens Status | PHAKIC | | PHAKIC | | | LENS | RIGHT | SLIT LAMP BIOMICROSCOPY | INVESTIGATOR | |
| 4 | OS | 4 | LENSSTAT | Lens Status | PSEUDOPHAKIC | | PSEUDOPHAKIC | | | LENS | LEFT | SLIT LAMP BIOMICROSCOPY | INVESTIGATOR | |
| 5 | OD | 5 | HYPERMIA | Hyperemia | PRESENT | | PRESENT | | | CONJUNCTIVA | RIGHT | OPHTHALMOSCOPY | INVESTIGATOR | Y |
| 6 | OS | 6 | HYPERMIA | Hyperemia | ABSENT | | ABSENT | | | CONJUNCTIVA | LEFT | OPHTHALMOSCOPY | INVESTIGATOR | |
| 7 | OD | 7 | CUPDISC | Cup-to-Disc Ratio | 0.5 | RATIO | 0.5 | 0.5 | RATIO | OPTIC DISC | RIGHT | OPHTHALMOSCOPY | INVESTIGATOR | |
| 8 | OS | 8 | CUPDISC | Cup-to-Disc Ratio | 0.6 | RATIO | 0.6 | 0.6 | RATIO | OPTIC DISC | LEFT | OPHTHALMOSCOPY | INVESTIGATOR | |

> **检项名称映射**　第 7、8 行保留原例的 `Cup-to-Disc Ratio`。按 SDTM CT 2024-09-27 和 2026-03-27，`OETESTCD=CUPDISC` 对应 `OETEST=Cup to Disc Ratio`（C120714）。

**`suppoe.xpt`**

| Row | STUDYID | RDOMAIN | USUBJID | IDVAR | IDVARVAL | QNAM | QLABEL | QVAL |
|---:|---|---|---|---|---|---|---|---|
| 1 | XXX | OE | XXX-450-120 | OESEQ | 7 | OEEDILST | Eye Dilation Status | DILATED |
| 2 | XXX | OE | XXX-450-120 | OESEQ | 8 | OEEDILST | Eye Dilation Status | DILATED |

### Example 3：黄斑 OCT 多评估者 + `PR` + `DI` + `RELREC` 联表（p.303–304）

演示研究者检眼镜检查 vs 独立评估者 OCT 读片；**独立读片行的 `OEDTC` 填 OCT 图像采集日（`2012-04-25`），实际读片日（`2012-04-30`）放 `SUPPOE.OEEVLDTC`（原例用 `IDVAR="OELNKID"`）**。

**`oe.xpt`**（`STUDYID="XYZ"`, `DOMAIN="OE"`, `USUBJID="XYZ-100-001"`, `VISITNUM=1`, `VISIT="SCREENING"`, `OEDTC="2012-04-25"`）

| Row | FOCID | OESEQ | OELNKID | OETESTCD | OETEST | OEORRES | OEORRESU | OESTRESC | OESTRESN | OESTRESU | OELOC | OELAT | OEMETHOD | OEEVAL | OECLSIG |
|---:|---|---:|---|---|---|---|---|---:|---|---|---|---|---|---|---|
| 1 | OS | 1 | | EDEMA | Edema | PRESENT | | PRESENT | | | MACULA | LEFT | OPHTHALMOSCOPY | INVESTIGATOR | Y |
| 2 | OD | 2 | | EDEMA | Edema | ABSENT | | ABSENT | | | MACULA | RIGHT | OPHTHALMOSCOPY | INVESTIGATOR | N |
| 3 | OS | 3 | 1 | EDEMA | Edema | PRESENT | | PRESENT | | | MACULA | LEFT | OPTICAL COHERENCE TOMOGRAPHY | INDEPENDENT ASSESSOR | |
| 4 | OD | 4 | 2 | EDEMA | Edema | ABSENT | | ABSENT | | | MACULA | RIGHT | OPTICAL COHERENCE TOMOGRAPHY | INDEPENDENT ASSESSOR | |
| 5 | OS | 5 | 1 | THICK | Thickness | 1030 | um | 1030 | 1030 | um | MACULA | LEFT | OPTICAL COHERENCE TOMOGRAPHY | INDEPENDENT ASSESSOR | |
| 6 | OD | 6 | 2 | THICK | Thickness | 1005 | um | 1005 | 1005 | um | MACULA | RIGHT | OPTICAL COHERENCE TOMOGRAPHY | INDEPENDENT ASSESSOR | |

**`suppoe.xpt`**

| Row | STUDYID | RDOMAIN | USUBJID | IDVAR | IDVARVAL | QNAM | QLABEL | QVAL |
|---:|---|---|---|---|---|---|---|---|
| 1 | XYZ | OE | XYZ-100-001 | OELNKID | 1 | OEEVLDTC | Evaluation Date | 2012-04-30 |
| 2 | XYZ | OE | XYZ-100-001 | OELNKID | 2 | OEEVLDTC | Evaluation Date | 2012-04-30 |

**`pr.xpt`**（行 5 展示未做 OCT 使用 `PROCCUR="N"` + `PRREASOC`）

| Row | STUDYID | DOMAIN | USUBJID | FOCID | SPDEVID | PRSEQ | PRLNKID | PRTRT | PRPRESP | PROCCUR | PRREASOC | PRLOC | PRLAT | PRSTDTC | VISITNUM | VISIT |
|---:|---|---|---|---|---|---:|---|---|---|---|---|---|---|---|---:|---|
| 1 | XYZ | PR | XYZ-100-001 | OS | 100 | 1 | 1 | OCT | Y | Y | | EYE | LEFT | 2012-04-25T09:30:00 | 1 | SCREENING |
| 2 | XYZ | PR | XYZ-100-001 | OD | 100 | 2 | 2 | OCT | Y | Y | | EYE | RIGHT | 2012-04-25T10:10:00 | 1 | SCREENING |
| 3 | XYZ | PR | XYZ-100-001 | OS | 100 | 3 | 3 | OCT | Y | Y | | EYE | LEFT | 2012-05-25T08:00:00 | 2 | VISIT 1 |
| 4 | XYZ | PR | XYZ-100-001 | OD | 100 | 4 | 4 | OCT | Y | Y | | EYE | RIGHT | 2012-05-25T08:30:00 | 2 | VISIT 1 |
| 5 | XYZ | PR | XYZ-100-001 | OU | | 5 | | OCT | Y | N | PATIENT WAS SICK FOR SEVERAL WEEKS | | | | 3 | VISIT 2 |

**`di.xpt`**（`SPDEVID="100"`）

| Row | STUDYID | DOMAIN | SPDEVID | DISEQ | DIPARMCD | DIPARM | DIVAL |
|---:|---|---|---|---:|---|---|---|
| 1 | XYZ | DI | 100 | 1 | TYPE | Device Type | OCT |
| 2 | XYZ | DI | 100 | 2 | MANUF | Manufacturer | ZEISS |
| 3 | XYZ | DI | 100 | 3 | MODEL | Model | CIRRUS |
| 4 | XYZ | DI | 100 | 4 | SERIAL | Serial Number | yyyyyy |

**`relrec.xpt`**（注：IG 原文表头笔误写作 `IDVARAL`，正确变量名必为 **`IDVARVAL`**）

| Row | STUDYID | RDOMAIN | USUBJID | IDVAR | IDVARVAL | RELTYPE | RELID |
|---:|---|---|---|---|---|---|---|
| 1 | XYZ | PR | | PRLNKID | | ONE | 13 |
| 2 | XYZ | OE | | OELNKID | | MANY | 13 |

> **原例与新建关系**　上表保留第 304 页的 `OELNKID`。新建一对多关系可用 `PRLNKID` 对 `OELNKGRP`。若同时改变 OE 的关联列，还要复核 `SUPPOE` 挂接的记录范围。 使用 `--LNKID` 和 `--LNKGRP` 时，按[CDISC 第 1.5 节勘误](https://www.cdisc.org/standards/foundational/sdtmig/sdtmig-v3-4)区分单条记录（`ONE`）和记录组（`MANY`）。同步核对两端实际列、键值、`RELREC.IDVAR`、`RELTYPE` 及 Define 元数据。

### Example 4：滴眼液舒适度 VAS + 眼部 `AE` 带 `FOCID`（p.304–305）

> **IG 原文疑点核对提示**：① Ex4 `oe.xpt` 原文把 `OECAT` 拼错为 `"OCCULAR COMFORT"`（多一个 `C`），规范表 p.299 正确拼写为 **`"OCULAR COMFORT"`**；② 原文 Row 3–4 的 `OESEQ` 从 1 重新起编且日期为 `2011-05-01`（与 `OD` 冲突），实际项目必须保证**受试者内 `OESEQ` 全局唯一**（本表按原貌标注供对照）。

**`oe.xpt`**（`STUDYID="XYZ"`, `DOMAIN="OE"`, `USUBJID="XYZ-100-0001"`, `VISITNUM=1`, `VISIT="VISIT 1"`）

| Row | FOCID | OESEQ | OETESTCD | OETEST | OECAT | OEORRES | OESTRESC | OESTRESN | OELOC | OELAT | OEMETHOD | OEEVAL | OEDTC | OETPT | OETPTNUM |
|---:|---|---:|---|---|---|---|---|---:|---|---|---|---|---|---|---:|
| 1 | OD | 1 | EYDCOMGR | Eye Drop Comfort Grade | OCULAR COMFORT | 1 | 1 | 1 | EYE | RIGHT | VISUAL ANALOG SCALE | STUDY SUBJECT | 2011-02-11T09:00 | UPON INSTILLATION | 1 |
| 2 | OD | 2 | EYDCOMGR | Eye Drop Comfort Grade | OCULAR COMFORT | 10 | 10 | 10 | EYE | RIGHT | VISUAL ANALOG SCALE | STUDY SUBJECT | 2011-02-11T09:01 | 1 MINUTE POST-INSTILLATION | 2 |
| 3 | OS | 1* | EYDCOMGR | Eye Drop Comfort Grade | OCULAR COMFORT | 1 | 1 | 1 | EYE | LEFT | VISUAL ANALOG SCALE | STUDY SUBJECT | 2011-05-01T09:00 | UPON INSTILLATION | 1 |
| 4 | OS | 2* | EYDCOMGR | Eye Drop Comfort Grade | OCULAR COMFORT | 10 | 10 | 10 | EYE | LEFT | VISUAL ANALOG SCALE | STUDY SUBJECT | 2011-05-01T09:01 | 1 MINUTE POST-INSTILLATION | 2 |

（注：`*` 原文笔误导致 `OESEQ` 重复，实际提交必须改编为 3、4！）

**`suppoe.xpt`**

| Row | STUDYID | RDOMAIN | USUBJID | IDVAR | IDVARVAL | QNAM | QLABEL | QVAL |
|---:|---|---|---|---|---|---|---|---|
| 1 | XYZ | OE | XYZ-100-0001 | OECAT | OCULAR COMFORT | OERESCRT | Result Criteria | 10-point VAS (1=Best, 10=Worst) |

**`ae.xpt`**（演示眼部 AE 必须填 `FOCID`，非眼部 AE `FOCID` 留空）

| Row | FOCID | AESEQ | AESPID | AETERM | AEDECOD | AEBODSYS | AELOC | AELAT | AESEV | AESER | AEACN | AEREL | AEOUT | AESTDTC | AEENDTC |
|---|---|---:|---|---|---|---|---|---|---|---|---|---|---|---|---|
| 1 | | 5 | 1 | Headaches | Headache | Nervous system disorders | | | MILD | N | DOSE NOT CHANGED | NOT RELATED | RECOVERED/RESOLVED | 2011-05-02 | 2011-05-06 |
| 2 | OD | 6 | 2 | Worsening Dry Eyes | Dry eye | Eye disorders | EYE | RIGHT | MODERATE | N | DOSE NOT CHANGED | NOT RELATED | RECOVERED/RESOLVED | 2011-05-03 | 2011-05-05 |
| 3 | OS | 7 | 2 | Worsening Dry Eyes | Dry eye | Eye disorders | EYE | LEFT | MODERATE | N | DOSE NOT CHANGED | NOT RELATED | RECOVERED/RESOLVED | 2011-05-03 | 2011-05-04 |

---

## 7. Spec 撰写要点

### 7.1 编写 OE Spec 必检清单

- **Datasets 表**：Primary Keys 按 Section 3.2.1 写全 14 项（含 `FOCID, OETSTDTL, OEMETHOD, OELOC, OELAT, OEDIR, OEREPNUM`）；
- **Variables 表**：严格复制 [OE_Variables_IG34.csv](../11_Spec模板库/OE_Variables_IG34.csv)，核对 12 个 `Exp` 变量（尤其是 `OEORRESU`、`OESTRESN`、`OESTRESU`、`OELOC`、`OELAT`、`OEMETHOD`、`OEDY`）与主表 `OECLSIG`；
- **CodeLists 表**：`(OEFOCUS)` 设为封闭（仅 `OD`/`OS`/`OU`），逐字核对 `(OETESTCD)`/`(OETEST)`、`(LOC)`、`(LAT)`、`(DIR)`、`(METHOD)`、`(UNIT)`；
- **VLM 设计**：按 `OETESTCD` 区分定量（如 `NUMLCOR`/`IOP`/`THICK`/`CUPDISC`，必填 `OESTRESN`/`OESTRESU`）与定性（如 `LENSSTAT`/`EDEMA`/`INTP`，`OESTRESN` 留空）。

---

## 8. 与其他域的跨表一致性勾稽矩阵

| 关联域 | 关键勾稽规则（QC 必查） |
|---|---|
| [[DM_人口学]] | `OE.USUBJID ⊆ DM.USUBJID`；`OEDY` 基于 `DM.RFSTDTC`（无 0）；`OELOBXFL` 基于 `DM.RFXSTDTC`。 |
| [[PR_操作与程序]] | 操作放 PR，结果放 OE。按需要记录 `FOCID`、`SPDEVID`。一条操作关联多条结果时可用 `PRLNKID` 对 `OELNKGRP`，逐组检查孤立记录。 |
| [[DI_器械标识]] | OCT/裂隙灯/眼压计属性在 `DI`，`OE` 不硬加 `SPDEVID`，经 `PR.SPDEVID` 间接关联 `DI`。 |
| [[AE_不良事件]] | 眼相关 AE 同步填 `FOCID`（`OD`/`OS`/`OU`）与 `AELOC`/`AELAT`，与 `OE` 语义一致；非眼部 AE `FOCID` 留空。 |
| [[NV_神经系统发现]] | 视觉诱发电位 VEP（`N75LAT`/`P100LAT` 等）归 `NV`（`NVMETHOD="EEG"`），不进 `OE`。 |
| [[SC_受试者特征]] | 固有不变的虹膜颜色归 `SC`；预期随药物变化的虹膜颜色归 `OE`（两域不同时重复）。 |
| [[LB_实验室检查]] | 泪液/房水实验室标本检测归 `LB`。 |
| [[SUPP_补充限定]] | `SUPPOE` 的 `RDOMAIN="OE"`；`IDVAR` 可为 `OESEQ`/`OELNKID`/`OECAT`，对应 `IDVARVAL` 必匹配主表；`OECLSIG` 放主表不放 `SUPPOE`。 |
| [[RELREC_记录关系]] | 按勘误设计 `PRLNKID`（ONE）与 `OELNKGRP`（MANY）时，两行共用 `RELID`。`IDVAR` 填各自的实际列名，数据集级关系的 `USUBJID` 和 `IDVARVAL` 留空。 |

---

## 9. 常见错误清单、Pinnacle 21 提示与 cSDRG 模板

| 检查点（编号与级别以目标 P21 规则库为准） | 典型原因 | 解决方式 / cSDRG 解释话术 |
|---|---|---|
| `CT2001`（非可扩展码表术语检查：`FOCID` 非法值；具体规则号与级别以目标 P21 规则库为准） | `FOCID` 填了 `RIGHT`、`LEFT`、`RE`、`LE`、`BOTH` | `(OEFOCUS)` 为**封闭码表**，仅允许 `OD`/`OS`/`OU`。 |
| 填了 `FOCID` 却漏填 `OELOC` / `OELAT` | 误以为 `FOCID` 可替代解剖部位与侧别 | Assumption 2 明确：**不论是否有 `FOCID`，`OELOC`、`OELAT` 均须填**（且为 `Exp`）。 |
| 主键重复 / `OESEQ` 重复 | 重复测眼压漏填 `OEREPNUM`，或按眼分别从 1 起编 `OESEQ`（如原文 Ex4 笔误） | 受试者内 `OESEQ` 全局唯一；同窗重复测量填 `OEREPNUM=1,2,3`。 |
| 把 `OECLSIG` 放 `SUPPOE` 或错写 `IDVARAL` | 沿用旧版 v3.3 习惯或照抄 IG Ex3 原文笔误 | v3.4 **`OECLSIG` 直接放 `oe.xpt` 主表**；`RELREC` 变量名必为 `IDVARVAL`。 |
| 把 VEP 放进 `OE` 或固定虹膜色双域重复 | 按“器官=眼”粗暴分域 | VEP → `NV`；固定虹膜颜色 → `SC`。 |
| `OESTAT="NOT DONE"` 但有结果 | 核对检查是否实际完成 | 有结果时 `OESTAT` 留空。明确未做时结果留空，只有明确采集原因时才填 `OEREASND`（§4.5.1.2）。 |
| 定性结果误填 `OESTRESN` / 漏填 `OESTRESC` | 把 `PHAKIC`/`NORMAL` 转数值，或忘写标准列 | `OESTRESC` 必有值；`OESTRESN` 列必须存在（`Exp`），定性行留空。 |
| `OEDY` 缺列或出现 `0` / `OEXFN` 填流水号 | 误将 `OEDY` 当 `Perm` 或混淆 `OEXFN` 与 `OEREFID` | `OEDY` 在 `OE` 为 **`Exp`**，公式须加 `(_oedt >= _rfdt)`；`OEXFN` 只放外部图像文件路径。 |

> **cSDRG 常用说明模板**：
> *"Per SDTMIG v3.4 Section 6.3.6 and 6.3.7.5, ophthalmic morphological and physiological findings (including OCT retinal thickness and anterior/posterior segment exams) are submitted in `OE`. In accordance with Assumption 1 and 2, `FOCID` uses the non-extensible `(OEFOCUS)` codelist (`OD`/`OS`/`OU`), and `OELOC`, `OELAT`, and `OEMETHOD` are populated on all records. Consistent with Section 4.5.5, `OECLSIG` is included directly in `oe.xpt` rather than `SUPPOE`."*

---

## 10. SDTMIG v3.4 vs v3.3 差异清单

| 变更项 | SDTMIG v3.3 | SDTMIG v3.4 | Spec 升级动作 |
|---|---|---|---|
| **MO 域退役整合** | `MO` 与 `OE` 并存 | **`MO` 正式退役**（Section 6.3.6, p.285）；眼部形态学与生理学发现统一归 `OE` | 将视网膜/角膜厚度等形态学结果迁入 `OE`，不提交 `mo.xpt`。 |
| **`--CLSIG` 晋升主表变量** | 多在 `SUPPOE` 或 Appendix C2 中 | **晋升为 Findings 标准变量**（Section 4.5.5, Appendix E p.454/456）；Ex1–Ex3 直接放 `oe.xpt` 主表 | 临床显著性统一映射为 `oe.xpt` 主表列 `OECLSIG`。 |
| **域独立版本号与格式粒度** | 规范表含域版本号；笼统写 `ISO 8601` | **移除域独立版本号**；细化为 `ISO 8601 datetime or interval` / `ISO 8601 duration` | 同步清理版本号声明并更新 Format 列。 |
| **SUPP `QNAM` 前缀规范** | 部分示例省略前缀（如 `EVLDTC`） | 统一加 2 字符域前缀（如 `OEDIR1/2`, `OEEDILST`, `OEEVLDTC`, `OERESCRT`） | 检查 `SUPPOE` 全部 `QNAM` 均以 `OE` 开头。 |
| **标准变量数与 Core** | 52 个 | **52 个延续**（12 个 `Exp` 含 `OEORRESU`/`OESTRESN`/`OESTRESU`/`OELOC`/`OELAT`/`OEMETHOD`/`OEDY`） | 逐项核对 12 个 `Exp` 与 14 字段官方 Keys。 |

---

## 11. 原文页码速查（`SDTMIG_v3.4.pdf`）

| 内容 | PDF 页码 |
|---|---|
| Section 3.2.1 Dataset-level Metadata（`OE` 14 字段官方 Keys） | 19 |
| Section 4.5.5 Clinical Significance for Findings（`--CLSIG`） | 57 |
| Section 6.3.6 Morphology (`MO`) Decommissioning Update | 285 |
| Section 6.3.7.5 `OE` Description & 52-Variable Specification | 298–301 |
| `OE` Assumptions 1–3 | 301 |
| `OE` Example 1（裂隙灯 + `OEDIR="MULTIPLE"` + `SUPPOE`） | 301–302 |
| `OE` Example 2（虹膜颜色边界 + 晶状体/结膜/杯盘比 + `OEEDILST`） | 302–303 |
| `OE` Example 3（黄斑 OCT + `OEEVLDTC` + `PR` + `DI` + `RELREC`） | 303–304 |
| `OE` Example 4（滴眼液舒适度 VAS + `OERESCRT` + 眼部 `AE.FOCID`） | 304–305 |
| Appendix E Revision History（`--CLSIG` 晋升 / 域前缀 / `MO` 退役） | 452–456 |

---

## 12. 进阶自测题（7 题，点击展开答案）

> [!question]- 题 1：在眼科研究中已经填了 `FOCID="OD"`，还需要填 `OELAT="RIGHT"` 和 `OELOC` 吗？
> **需要！** IG 3.4 `OE` Assumption 2（p.301）明确规定：无论是否使用 `FOCID`，眼相关记录都必须填充 `--LOC` 和 `--LAT`；而且在 `OE` 专表中 `OELOC`、`OELAT`、`OEMETHOD` 全都是 **`Exp`**。

> [!question]- 题 2：`FOCID` 绑定的 `(OEFOCUS)` 代码表允许哪些值？可以写 `RIGHT` 或 `RE` 吗？
> **`(OEFOCUS)` 是不可扩展（封闭）代码表**，只允许 **`OD`**（右眼）、**`OS`**（左眼）、**`OU`**（双眼）三个值，严禁写 `RIGHT`/`LEFT`/`RE`/`LE`/`BOTH`。

> [!question]- 题 3：虹膜颜色（Iris Color）和视觉诱发电位（VEP）分别应该放哪个域？
> - **虹膜颜色**：研究药物**不预期改变**时放 **[[SC_受试者特征]]**；药物**可能改变、需动态随访**时放 **`OE`**（`OETESTCD="COLOR"`, `OELOC="IRIS"`）。
> - **VEP**：无论是否刺激眼睛，VEP 反映视神经→视觉皮层电生理通路，按 IG Ex2 放 **[[NV_神经系统发现]]**（`NVMETHOD="EEG"`）。

> [!question]- 题 4：相比 `CV`/`RE`/`RP`，`OE` 的 Core 属性有哪些特殊加严的地方？
> `OE` 有 **12 个 `Exp` 变量**，额外把 **`OEORRESU`、`OESTRESN`、`OESTRESU`、`OELOC`、`OELAT`、`OEMETHOD`、`OEDY`** 全部设为 **`Exp`**（这些在 `CV`/`RE` 中多为 `Perm`）。

> [!question]- 题 5：在 SDTMIG v3.4 中，眼科检查的临床显著性 `OECLSIG` 应该放 `SUPPOE` 还是 `oe.xpt` 主表？
> 应该**直接放 `oe.xpt` 主表**。v3.4 已将 `--CLSIG` 晋升为 Findings 类通用标准变量（Section 4.5.5 / Appendix E p.454, p.456），`OE` Example 1–3 全部直接将其列于 `oe.xpt`。

> [!question]- 题 6：独立评估者读取 OCT 图像（图像采集日 `2012-04-25`，实际读片日 `2012-04-30`），这两个日期分别放哪里？
> `OEDTC` 放 **OCT 图像采集日 `2012-04-25`**；独立评估者的**读片日期 `2012-04-30`** 放 **`SUPPOE`（`QNAM="OEEVLDTC"`, `IDVAR="OELNKID"`）**（见 Example 3 p.303）。

> [!question]- 题 7：裂隙灯发现右眼结膜上方和颞侧同时有异常，`OEDIR` 怎么表达？
> 主表 `oe.xpt` 的 `OEDIR` 填 **`"MULTIPLE"`**，然后在 `suppoe.xpt` 用 `IDVAR="OESEQ"` 拆分记录 **`OEDIR1 = "SUPERIOR"`**、**`OEDIR2 = "TEMPORAL"`**（见 Example 1 p.302）。

---

## 相关笔记

- [[00_SDTM教程总索引]]
- [[MO_形态学]]（v3.4 已退役）
- [[CV_心血管系统发现]] ｜ [[MK_肌肉骨骼系统发现]] ｜ [[NV_神经系统发现]] ｜ [[RE_呼吸系统发现]] ｜ [[RP_生殖系统发现]] ｜ [[UR_泌尿系统发现]]
- [[DM_人口学]] ｜ [[PR_操作与程序]] ｜ [[AE_不良事件]] ｜ [[SC_受试者特征]] ｜ [[LB_实验室检查]] ｜ [[QS_问卷]] ｜ [[DI_器械标识]]
- [[SUPP_补充限定]] ｜ [[RELREC_记录关系]]
- [[CT_通用_基础受控术语]] ｜ [[09_DefineXML与Pinnacle21]] ｜ [[10_版本差异_v3.3与v3.4]]
