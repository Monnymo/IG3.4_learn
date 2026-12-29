---
title: MK 肌肉骨骼系统发现（Musculoskeletal System Findings）
tags:
  - SDTM
  - SDTMIG34
  - 发现类
  - 身体系统域
  - MK
  - Spec参考
category: 发现类域
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
related:
  - "[[00_SDTM教程总索引]]"
  - "[[MO_形态学]]"
  - "[[PE_体格检查]]"
  - "[[FT_功能测试]]"
  - "[[QS_问卷]]"
  - "[[TU_肿瘤识别]]"
  - "[[TR_肿瘤结果]]"
  - "[[RS_疾病反应与临床分类]]"
  - "[[SUPP_补充限定]]"
  - "[[RELREC_记录关系]]"
created: 2026-12-06
updated: 2026-12-20
---

# MK 肌肉骨骼系统发现（Musculoskeletal System Findings）

> 域规范表 [IG 第 290 页](../../SDTMIG_v3.4.pdf#page=290) 至 [IG 第 291 页](../../SDTMIG_v3.4.pdf#page=291) · [来源索引](../../SDTMIG_v3.4_来源索引.md) · [变量与数据集出处](../../SDTMIG_v3.4_来源文件/变量逐行出处.md) · [规则及行号](../../SDTMIG_v3.4_来源文件/校验规则出处.md)
> 页码对应 IG 原表。中文释义、来源候选项、长度和项目示例包含教学补充。

> [!summary] 定位：写 MK Spec 的单点参考手册（无需再翻 IG 3.4）
> - `MK` 是 **SDTMIG v3.4 Section 6.3.7.3（PDF p.290–294）** 定义的身体系统发现域，承载**肌肉、肌腱、韧带、骨、关节及相关组织**的**生理学与形态学发现**（如 68/66 关节压痛肿胀计数、X 线 Sharp/Genant 关节间隙狭窄/骨侵蚀评分、握力、活动度、骨密度）。
> - **v3.4 两大要点**：① `MO` 域正式退役（p.285），非肿瘤性肌肉骨骼形态学 + 生理学发现统一归入 `MK`；② **Section 4.1.9（PDF p.26–28）** 专门用 `MK` 示范了 **Natural Key 演进与 `QNAM.MKHNDPOS` 补充限定词入键**的经典范式！
> - **硬红线**：`MKLOC` 在本域为 **`Exp`**（`CV`/`NV` 为 `Perm`），且 **`MKLAT` 纳入官方 Keys**；**严禁将肿瘤骨病灶放入 `MK`**（须走 `TU`/`TR`/`RS`）。
> - 本文完整收录 **42 个标准变量逐字规范（Req 6 / Exp 6 / Perm 30；Char 35 / Num 7）+ 1 个示例借用变量 `SPDEVID`**、CT 摘要、3 条 Assumptions、**2 个官方案例全量 32 行数据 + Sec 4.1.9 自然键案例**、Spec 要点、跨表勾稽、P21/cSDRG、v3.4 vs v3.3 差异、页码速查与 7 道自测题。
> - Excel 可直接复制粘贴的 Spec 模板：[MK_Variables_IG34.csv](../11_Spec模板库/MK_Variables_IG34.csv)（42 标准 + 1 `Additional (Sec 4.1.9)`，UTF-8 BOM）。

分类：发现类域（身体系统形态/生理组 Section 6.3.7） ｜ 总索引：[[00_SDTM教程总索引]] ｜ 姊妹域：[[CV_心血管系统发现]]、[[NV_神经系统发现]]、[[OE_眼科检查]]、[[RE_呼吸系统发现]]、[[RP_生殖系统发现]]、[[UR_泌尿系统发现]]

---

## 1. MK 定位与边界（放什么 / 不放什么）

**IG 3.4 官方定义**（p.290）：
> *A findings domain that contains physiological and morphological findings related to the system of muscles, tendons, ligaments, bones, joints, and associated tissues.*

**核心判准**：问自己三个问题——① 这是**肌肉/骨/关节/韧带/肌腱**的形态或生理评估吗？② 它**不是**肿瘤骨病灶吗？③ 它**不是**受试者主观问卷或综合应答分级吗？全部满足，进 `MK`。

| ✅ 放 MK（非肿瘤性形态 + 生理） | ❌ 不放 MK（应放哪里） |
|---|---|
| 类风湿关节炎（RA）68/66 关节**压痛/肿胀**逐关节评估（`TNDRIND`/`SWLLIND`） | **肿瘤骨病灶**（识别、测量、缓解评估） → [[TU_肿瘤识别]] / [[TR_肿瘤结果]] / [[RS_疾病反应与临床分类]]（**IG 明文禁止放 MK**） |
| 影像学关节间隙狭窄与骨侵蚀评分（Sharp/Genant、Sharp/van der Heijde，如 `SGJSNSCR`、`SGBESCR`） | “过去一周关节疼痛 VAS”“HAQ-DI”“WOMAC”“BASDAI”等受试者自评 → [[QS_问卷]] |
| 肢体活动度（ROM）、握力/肌力测量（strength/grip measurements） | 标准化计时任务表现（如 6 分钟步行、9 孔插棒） → [[FT_功能测试]] |
| 骨密度（DXA 等骨骼形态/定量测量；项目常见约定，须在 Define 说明） | ACR20/50/70、DAS28 活动度分类等综合应答 → [[RS_疾病反应与临床分类]] |
| 非肿瘤性的肌肉骨骼影像形态学发现（v3.4 原 `MO` 域迁移内容） | 一般性系统体格检查（如笼统记录“四肢正常”） → [[PE_体格检查]] |
| | 压痛/肿胀关节**总计数**、Sharp **总分（TSS）** → **ADaM**（`MK` 严禁塞 `TOTAL` 行） |
| | RF、抗 CCP、CRP、ESR、血尿酸、CK → [[LB_实验室检查]] |
| | 骨折、骨质疏松等临床事件/病史 → [[MH_病史]] / [[AE_不良事件]] / [[CE_临床事件]] |
| | 关节穿刺、置换手术等操作过程 → [[PR_操作与程序]] |

> [!danger] 零基础必背的两条 MK 铁律
> 1. **肿瘤骨病灶绝对禁入 `MK`**：Assumption 1 明文规定必须走 [[TU_肿瘤识别]]、[[TR_肿瘤结果]] 和/或 [[RS_疾病反应与临床分类]]。
> 2. **“逐关节建行，总分进 ADaM”**：68 关节压痛 + 66 关节肿胀一次访视就产生约 134–136 行。未评估/不可评估的关节也要建 `MKSTAT="NOT DONE"` 行；**不要**在 `MK` 里塞一条 `MKTESTCD="TOTAL"`。

---

## 2. 数据集级元数据与物理结构（Datasets Spec 直接抄）

### 2.1 `Datasets` 表标准元数据（Section 3.2.1 p.18 & Section 6.3.7.3 p.290）

| 元数据属性 | 标准取值 | 备注 |
|---|---|---|
| Dataset Name | `MK` | 域缩写大写 |
| Filename | `mk.xpt` | SAS Transport V5 小写 |
| Dataset Label | `Musculoskeletal System Findings` | 31 字符（≤40） |
| Class | `FINDINGS` | 发现类（Section 6.3.7 形态/生理组） |
| Structure | `One record per assessment per visit per subject` | 每个受试者、每次访视、每个评估一行 |
| Purpose | `Tabulation` | 制表数据集 |
| Repeating | `Yes` | 受试者内多行 |
| IsReferenceData | `No` | 受试者级数据 |
| Primary Keys | `STUDYID`, `USUBJID`, `VISITNUM`, `MKTESTCD`, `MKLOC`, `MKLAT` | ★ Section 3.2.1 官方表（p.18） |
| 扩展 Natural Key（Sec 4.1.9 示范） | `STUDYID, USUBJID, SPDEVID, VISITNUM, MKTESTCD, MKLOC, MKLAT, MKMETHOD, QNAM.MKHNDPOS` | 多设备/多方法/多手部体位时强烈推荐（见第 5.2 节） |
| 配套数据集 | `SUPPMK`（`suppmk.xpt`） | 如存放 `MKHNDPOS`（手部体位）等 |
| 标准变量总数 | **42 个**（+1 示例借用 `SPDEVID`） | **Req 6 / Exp 6 / Perm 30**；**Char 35 / Num 7** |

### 2.2 与 `CV`/`NV` 的核心差异速览

- **`MKLOC` 是 `Exp`**：`CV`、`NV` 都是 `Perm`，唯有 `MK` 是 `Exp`（且与 `MKLAT` 同在官方 Keys 中）。
- **CT 名称特殊**：不是 `MKTESTCD`/`MKTEST`，而是 **`(MUSCTSCD)` / `(MUSCTS)`**！
- **Label 细节差异**：`MKLNKGRP` 是 **`Link Group ID`**（`CV`/`NV` 为 `Link Group`）；`MKPOS` 是 **`Position of Subject`**（`CV` 多 `During Observation`）；`MKSTRESC` 的 CT 列为空（`CV` 为 `*`）。
- **`MKDY` 是 `Perm`**（与 `CV`/`NV` 一致，与通用表 6.3.7.1 的 `--DY=Exp` 不同）；**`MKLOBXFL` 是 `Exp`**（与 `CV` 一致，`NV` 为 `Perm`）。

---

## 3. 42 个标准变量全量规范表（Variables Spec 直接抄）

按 **SDTMIG v3.4 PDF p.290–291** 官方物理顺序逐字核对，**Req 6 / Exp 6 / Perm 30**，**Num 7**（`MKSEQ`、`MKSTRESN`、`VISITNUM`、`VISITDY`、`TAETORD`、`MKDY`、`MKTPTNUM`）、**Char 35**。

### 3.1 标识类（Identifier，9 个标准 + 1 个 Sec 4.1.9 示例借用）

| # | Variable Name | Variable Label | Type | Controlled Terms / Format | Role | Core | 说明与 Spec 要点 |
|---|---|---|---|---|---|---|---|
| 1 | `STUDYID` | Study Identifier | Char | | Identifier | **Req** | 研究唯一编号，全库一致 [IG 第 290 页](../../SDTMIG_v3.4.pdf#page=290) |
| 2 | `DOMAIN` | Domain Abbreviation | Char | `MK` | Identifier | **Req** | 固定填 `MK` [IG 第 290 页](../../SDTMIG_v3.4.pdf#page=290) |
| 3 | `USUBJID` | Unique Subject Identifier | Char | | Identifier | **Req** | 全局唯一受试者号，须存在于 [[DM_人口学]] [IG 第 290 页](../../SDTMIG_v3.4.pdf#page=290) |
| *3.1* | *`SPDEVID`* | *Sponsor Device Identifier* | *Char* | | *Identifier* | *Perm* | *Additional（Sec 4.1.9, p.27–28 自然键示例使用）：如 `ACME3000` 标识成像设备型号* |
| 4 | `MKSEQ` | Sequence Number | Num | | Identifier | **Req** | 受试者内唯一；允许小数且不必从 1 开始 [IG 第 290 页](../../SDTMIG_v3.4.pdf#page=290) |
| 5 | `MKGRPID` | Group ID | Char | | Identifier | Perm | 域内编组（如同一次评估的关节记录） [IG 第 290 页](../../SDTMIG_v3.4.pdf#page=290) |
| 6 | `MKREFID` | Reference ID | Char | | Identifier | Perm | 内部/外部标识，如医学影像号 [IG 第 290 页](../../SDTMIG_v3.4.pdf#page=290) |
| 7 | `MKSPID` | Sponsor-Defined Identifier | Char | | Identifier | Perm | 申办方自定义编号（如 CRF 行号） [IG 第 290 页](../../SDTMIG_v3.4.pdf#page=290) |
| 8 | `MKLNKID` | Link ID | Char | | Identifier | Perm | 跨域 1:1 或 1:N 链接键 [IG 第 290 页](../../SDTMIG_v3.4.pdf#page=290) |
| 9 | `MKLNKGRP` | Link Group ID | Char | | Identifier | Perm | 跨域多对一链接组（★ Label 含 `ID`） [IG 第 290 页](../../SDTMIG_v3.4.pdf#page=290) |

### 3.2 主题与分组类（Topic / Synonym / Grouping Qualifier，4 个）

| # | Variable Name | Variable Label | Type | Controlled Terms / Format | Role | Core | 说明与 Spec 要点 |
|---|---|---|---|---|---|---|---|
| 10 | `MKTESTCD` | Short Name of Musculoskeletal Test | Char | `(MUSCTSCD)` | Topic | **Req** | ≤8 字符，字母/数字/下划线，不以数字开头；如 `TNDRIND`、`SWLLIND`、`SGJSNSCR`、`SGBESCR` [IG 第 290 页](../../SDTMIG_v3.4.pdf#page=290) |
| 11 | `MKTEST` | Name of Musculoskeletal Test | Char | `(MUSCTS)` | Synonym Qualifier | **Req** | ≤40 字符，与 `MKTESTCD` 一一对应 [IG 第 290 页](../../SDTMIG_v3.4.pdf#page=290) |
| 12 | `MKCAT` | Category for Musculoskeletal Test | Char | `*` | Grouping Qualifier | Perm | 大类；如 `SWOLLEN/TENDER JOINT ASSESSMENT` [IG 第 290 页](../../SDTMIG_v3.4.pdf#page=290) |
| 13 | `MKSCAT` | Subcategory for Musculoskeletal Test | Char | `*` | Grouping Qualifier | Perm | 对 `MKCAT` 的进一步细分 [IG 第 290 页](../../SDTMIG_v3.4.pdf#page=290) |

### 3.3 结果与限定类（Result / Record / Variable Qualifier，12 个）

| # | Variable Name | Variable Label | Type | Controlled Terms / Format | Role | Core | 说明与 Spec 要点 |
|---|---|---|---|---|---|---|---|
| 14 | `MKPOS` | Position of Subject | Char | `(POSITION)` | Record Qualifier | Perm | 体位（`SUPINE`、`STANDING`、`SITTING`） [IG 第 290 页](../../SDTMIG_v3.4.pdf#page=290) |
| 15 | `MKORRES` | Result or Finding in Original Units | Char | | Result Qualifier | **Exp** | 原始结果（如 `Y`/`N` 或文字分级描述） [IG 第 290 页](../../SDTMIG_v3.4.pdf#page=290) |
| 16 | `MKORRESU` | Original Units | Char | `(UNIT)` | Variable Qualifier | Perm | `MKORRES` 原始单位；定性/评分无量纲时留空 [IG 第 290 页](../../SDTMIG_v3.4.pdf#page=290) |
| 17 | `MKSTRESC` | Character Result/Finding in Std Format | Char | | Result Qualifier | **Exp** | 标准化字符结果（如 `2`、`2.5`、`Y`）；规范表 CT 列为空 [IG 第 290 页](../../SDTMIG_v3.4.pdf#page=290) |
| 18 | `MKSTRESN` | Numeric Result/Finding in Standard Units | Num | | Result Qualifier | Perm | 数值版；**`0` 是有效分值（NORMAL）**，定性 `Y`/`N` 留空 [IG 第 290 页](../../SDTMIG_v3.4.pdf#page=290) |
| 19 | `MKSTRESU` | Standard Units | Char | `(UNIT)` | Variable Qualifier | Perm | 标准单位（如 `kg`、`degrees`） [IG 第 291 页](../../SDTMIG_v3.4.pdf#page=291) |
| 20 | `MKSTAT` | Completion Status | Char | `(ND)` | Record Qualifier | Perm | `NOT DONE` 或空；有结果时必须为空 [IG 第 291 页](../../SDTMIG_v3.4.pdf#page=291) |
| 21 | `MKREASND` | Reason Not Done | Char | | Record Qualifier | Perm | 未做原因（如 `JOINT NOT EVALUABLE`、`INADEQUATE IMAGE QUALITY`）；未采集时允许为空 [IG 第 291 页](../../SDTMIG_v3.4.pdf#page=291) |
| 22 | `MKLOC` | Location Used for the Measurement | Char | `(LOC)` | Record Qualifier | **Exp** | ★ 具体关节/部位（`INTERPHALANGEAL JOINT 1`、`SHOULDER JOINT`）；**Exp + 官方 Key** [IG 第 291 页](../../SDTMIG_v3.4.pdf#page=291) |
| 23 | `MKLAT` | Laterality | Char | `(LAT)` | Variable Qualifier | Perm | 偏侧性（`RIGHT`、`LEFT`、`BILATERAL`）；★ **纳入官方 Key** [IG 第 291 页](../../SDTMIG_v3.4.pdf#page=291) |
| 24 | `MKDIR` | Directionality | Char | `(DIR)` | Variable Qualifier | Perm | 方向性（`ANTERIOR`、`LOWER`、`PROXIMAL`） [IG 第 291 页](../../SDTMIG_v3.4.pdf#page=291) |
| 25 | `MKMETHOD` | Method of Test or Examination | Char | `(METHOD)` | Record Qualifier | Perm | 检查方法（`PHYSICAL EXAMINATION`、`X-RAY`、`MRI`、`CT SCAN`） [IG 第 291 页](../../SDTMIG_v3.4.pdf#page=291) |

### 3.4 标志与评估者类（Record / Variable Qualifier，5 个）

| # | Variable Name | Variable Label | Type | Controlled Terms / Format | Role | Core | 说明与 Spec 要点 |
|---|---|---|---|---|---|---|---|
| 26 | `MKLOBXFL` | Last Observation Before Exposure Flag | Char | `(NY)` | Record Qualifier | **Exp** | 暴露前最后非缺失观测标 `Y`（按关节+侧别分组！） [IG 第 291 页](../../SDTMIG_v3.4.pdf#page=291) |
| 27 | `MKBLFL` | Baseline Flag | Char | `(NY)` | Record Qualifier | Perm | 向后兼容；权威分析基线在 ADaM [IG 第 291 页](../../SDTMIG_v3.4.pdf#page=291) |
| 28 | `MKDRVFL` | Derived Flag | Char | `(NY)` | Record Qualifier | Perm | 派生记录标志，`Y` 或空 [IG 第 291 页](../../SDTMIG_v3.4.pdf#page=291) |
| 29 | `MKEVAL` | Evaluator | Char | `(EVAL)` | Record Qualifier | Perm | 主观评价者角色（`ADJUDICATION COMMITTEE`、`INDEPENDENT ASSESSOR`、`RADIOLOGIST`） [IG 第 291 页](../../SDTMIG_v3.4.pdf#page=291) |
| 30 | `MKEVALID` | Evaluator Identifier | Char | `(MEDEVAL)` | Variable Qualifier | Perm | 多读片人区分（`RADIOLOGIST1`、`READER 1`）；填则必有 `MKEVAL` [IG 第 291 页](../../SDTMIG_v3.4.pdf#page=291) |

### 3.5 时间类（Timing，12 个）

| # | Variable Name | Variable Label | Type | Controlled Terms / Format | Role | Core | 说明与 Spec 要点 |
|---|---|---|---|---|---|---|---|
| 31 | `VISITNUM` | Visit Number | Num | | Timing | **Exp** | 访视编号 [IG 第 291 页](../../SDTMIG_v3.4.pdf#page=291) |
| 32 | `VISIT` | Visit Name | Char | | Timing | Perm | 访视名称 [IG 第 291 页](../../SDTMIG_v3.4.pdf#page=291) |
| 33 | `VISITDY` | Planned Study Day of Visit | Num | | Timing | Perm | 计划访视日（整数） [IG 第 291 页](../../SDTMIG_v3.4.pdf#page=291) |
| 34 | `TAETORD` | Planned Order of Element within Arm | Num | | Timing | Perm | 评估所属元素在臂内计划顺序 [IG 第 291 页](../../SDTMIG_v3.4.pdf#page=291) |
| 35 | `EPOCH` | Epoch | Char | `(EPOCH)` | Timing | Perm | 试验阶段 [IG 第 291 页](../../SDTMIG_v3.4.pdf#page=291) |
| 36 | `MKDTC` | Date/Time of Collection | Char | `ISO 8601 datetime or interval` | Timing | **Exp** | 实际采集/检查日期时间 [IG 第 291 页](../../SDTMIG_v3.4.pdf#page=291) |
| 37 | `MKDY` | Study Day of Visit/Collection/Exam | Num | | Timing | Perm | 整数研究日，无 0（★ 专表为 Perm） [IG 第 291 页](../../SDTMIG_v3.4.pdf#page=291) |
| 38 | `MKTPT` | Planned Time Point Name | Char | | Timing | Perm | 计划时点名称 [IG 第 291 页](../../SDTMIG_v3.4.pdf#page=291) |
| 39 | `MKTPTNUM` | Planned Time Point Number | Num | | Timing | Perm | 计划时点编号 [IG 第 291 页](../../SDTMIG_v3.4.pdf#page=291) |
| 40 | `MKELTM` | Planned Elapsed Time from Time Point Ref | Char | `ISO 8601 duration` | Timing | Perm | 相对参考点计划经过时长（ISO duration） [IG 第 291 页](../../SDTMIG_v3.4.pdf#page=291) |
| 41 | `MKTPTREF` | Time Point Reference | Char | | Timing | Perm | 固定参考点描述（如 `PREVIOUS DOSE`） [IG 第 291 页](../../SDTMIG_v3.4.pdf#page=291) |
| 42 | `MKRFTDTC` | Date/Time of Reference Time Point | Char | `ISO 8601 datetime or interval` | Timing | Perm | 参考点实际日期时间 [IG 第 291 页](../../SDTMIG_v3.4.pdf#page=291) |

---

## 4. 受控术语（CT）与代码表摘要

| 变量 | Codelist | 高频标准取值示例（来源于 IG 3.4 正文与示例） |
|---|---|---|
| `DOMAIN` | 固定值 | `MK` |
| `MKTESTCD` / `MKTEST` | `(MUSCTSCD)` / `(MUSCTS)` | `TNDRIND` / `Tenderness Indicator`、`SWLLIND` / `Swollen Indicator`、`SGJSNSCR` / `Sharp/Genant JSN Score`、`SGBESCR` / `Sharp/Genant Bone Erosion Score` |
| `MKCAT` | `*` | `SWOLLEN/TENDER JOINT ASSESSMENT` |
| `MKLOC` | `(LOC)` | `TEMPOROMANDIBULAR JOINT`、`STERNOCLAVICULAR JOINT`、`ACROMIOCLAVICULAR JOINT`、`SHOULDER JOINT`、`INTERPHALANGEAL JOINT 1`、`PROXIMAL INTERPHALANGEAL JOINT 2 OF THE HAND`、`METACARPOPHALANGEAL JOINT 1`–`5` |
| `MKLAT` | `(LAT)` | `RIGHT`、`LEFT`、`BILATERAL` |
| `MKMETHOD` | `(METHOD)` | `PHYSICAL EXAMINATION`、`X-RAY`、`MRI`、`CT SCAN` |
| `MKSTAT` | `(ND)` | `NOT DONE` 或空 |
| `MKEVAL` / `MKEVALID` | `(EVAL)` / `(MEDEVAL)` | `INDEPENDENT ASSESSOR` / `READER 1`、`RADIOLOGIST` / `RADIOLOGIST1` |
| `MKPOS` | `(POSITION)` | `SUPINE`、`STANDING`、`SITTING` |
| `MKORRESU` / `MKSTRESU` | `(UNIT)` | `kg`、`cm`、`degrees`（BMD 如 `g/cm2` 依最新 CT） |

> [!tip] Sharp/Genant 关节间隙狭窄评分（`SGJSNSCR`）文字 → 数值映射速查（源自 IG Ex2 p.293–294）
> | `MKORRES`（原始文字分级） | `MKSTRESC` / `MKSTRESN` |
> |---|---|
> | `NORMAL` | `0`（有效值，非缺失！） |
> | `QUESTIONABLE` | `0.5` |
> | `MILD-MODERATE; 26–50% LOSS OF JOINT SPACE` | `1.5` |
> | `MODERATE; 51–75% LOSS OF JOINT SPACE` | `2` |
> | `MODERATE-SEVERE; 76–95% LOSS OF JOINT SPACE` | `2.5` |
> | `SEVERE; COMPLETE LOSS OF JOINT SPACE, DISLOCATION WITH EROSION` | `3` |
> | `SEVERE; PARTIAL OR EQUIVOCAL ANKYLOSIS` | `3.5` |

---

## 5. IG 3.4 官方 Assumptions 精讲与 Natural Key 经典案例

### 5.1 MK 专章 3 条 Assumptions（PDF p.292）

1. **Assumption 1（严禁肿瘤骨病灶）**：`MK` 不应用于肿瘤学中与肌肉骨骼系统相关的数据（例如骨转移病灶）；此类数据必须置于 [[TU_肿瘤识别]]、[[TR_肿瘤结果]] 和/或 [[RS_疾病反应与临床分类]]。
2. **Assumption 2（典型评估范围）**：典型示例包括形态学/生理学观察，如肿胀/压痛关节计数、肢体活动度、力量/握力测量等。
3. **Assumption 3（扩展与通常不用的变量）**：允许补充任意 Identifiers、Timing 或 Findings 通用限定变量（如 Section 4.1.9 中的 `SPDEVID`），但**通常不使用**：`--MODIFY`、`--BODSYS`、`--LOINC`、`--TOX`、`--TOXGR`、`--FAST`、`--ORNRLO`、`--ORNRHI`、`--STNRLO`、`--STNRHI`、`--ORREF`、`--STREFC`、`--STREFN`。

### 5.2 Section 4.1.9 官方 Natural Key 典范：`QNAM.MKHNDPOS`（PDF p.26–28）

IG 3.4 在通用规则第 4.1.9 节（《Assigning Natural Keys in the Metadata》）专门以 `MK` 为例，演示如何**避免把所有属性塞进 `MKTESTCD`**，并把 **`SUPPMK` 变量作为 Natural Key 的组成部分**：

1. **反模式（不推荐）**：为了区分左右手、掌指关节、X 线/MRI、手部朝向，造出大量无直观语义的 8 字符自定义 `MKTESTCD`；
2. **推荐范式（Generic `TESTCD` + 限定词 + `SUPPMK` 入键）**：保留简洁通用的 `MKTESTCD = "SGBESCR"`（`Sharp/Genant Bone Erosion Score`），其余维度拆分至标准列、设备列和 `SUPPMK`：

| SPDEVID | MKTESTCD | MKTEST | MKLOC | MKLAT | MKMETHOD | QNAM.MKHNDPOS（`SUPPMK`） |
|---|---|---|---|---|---|---|
| ACME3000 | SGBESCR | Sharp/Genant Bone Erosion Score | METACARPOPHALANGEAL JOINT 1 | LEFT | X-RAY | PALM UP |

- **逐层演进的 Natural Key**：
  - Sponsor A（最简）：`STUDYID, USUBJID, VISITNUM, MKTESTCD`
  - Sponsor B（含部位+方法）：`STUDYID, USUBJID, VISITNUM, MKTESTCD, MKLOC, MKLAT, MKMETHOD`
  - Sponsor B 终极版（含设备+手部体位 `SUPPMK`）：`STUDYID, USUBJID, SPDEVID, VISITNUM, MKTESTCD, MKLOC, MKLAT, MKMETHOD, QNAM.MKHNDPOS`
- **命名语法**：两段式 **`QNAM.<QNAM值>`** 表示将 `SUPPMK` 中 `QNAM = "MKHNDPOS"` 的记录横向连接后的逻辑列；**`QNAM` 同样受 ≤8 字符、字母/数字/下划线且不以数字开头的规则约束**（`MKHNDPOS` 恰好 8 字符！）。

---

## 6. IG 3.4 官方 Examples 全量精编（PDF p.292–294）

### Example 1：68 关节肿胀/压痛计数片段（16 行全量，PDF p.293）

受试者 `DEF-138`（`STUDYID="DEF"`, `DOMAIN="MK"`, `VISITNUM=2`, `VISIT="WEEK 4"`, `MKDTC="2012-09-30"`, `MKMETHOD="PHYSICAL EXAMINATION"`）。总计数不在 CRF 采集，在 ADaM 派生。

| Row | MKSEQ | MKTESTCD | MKTEST | MKORRES | MKSTRESC | MKSTAT | MKREASND | MKLOC | MKLAT |
|---|---|---|---|---|---|---|---|---|---|
| 1 | 1 | TNDRIND | Tenderness Indicator | Y | Y | | | TEMPOROMANDIBULAR JOINT | RIGHT |
| 2 | 2 | SWLLIND | Swollen Indicator | Y | Y | | | TEMPOROMANDIBULAR JOINT | RIGHT |
| 3 | 3 | TNDRIND | Tenderness Indicator | N | N | | | TEMPOROMANDIBULAR JOINT | LEFT |
| 4 | 4 | SWLLIND | Swollen Indicator | N | N | | | TEMPOROMANDIBULAR JOINT | LEFT |
| 5 | 5 | TNDRIND | Tenderness Indicator | Y | Y | | | STERNOCLAVICULAR JOINT | RIGHT |
| 6 | 6 | SWLLIND | Swollen Indicator | N | N | | | STERNOCLAVICULAR JOINT | RIGHT |
| 7 | 7 | TNDRIND | Tenderness Indicator | Y | Y | | | STERNOCLAVICULAR JOINT | LEFT |
| 8 | 8 | SWLLIND | Swollen Indicator | Y | Y | | | STERNOCLAVICULAR JOINT | LEFT |
| 9 | 9 | TNDRIND | Tenderness Indicator | | | NOT DONE | | ACROMIOCLAVICULAR JOINT | RIGHT |
| 10 | 10 | SWLLIND | Swollen Indicator | | | NOT DONE | | ACROMIOCLAVICULAR JOINT | RIGHT |
| 11 | 11 | TNDRIND | Tenderness Indicator | Y | Y | | | ACROMIOCLAVICULAR JOINT | LEFT |
| 12 | 12 | SWLLIND | Swollen Indicator | Y | Y | | | ACROMIOCLAVICULAR JOINT | LEFT |
| 13 | 13 | TNDRIND | Tenderness Indicator | | | NOT DONE | JOINT NOT EVALUABLE | SHOULDER JOINT | RIGHT |
| 14 | 14 | SWLLIND | Swollen Indicator | | | NOT DONE | JOINT NOT EVALUABLE | SHOULDER JOINT | RIGHT |
| 15 | 15 | TNDRIND | Tenderness Indicator | N | N | | | SHOULDER JOINT | LEFT |
| 16 | 16 | SWLLIND | Swollen Indicator | Y | Y | | | SHOULDER JOINT | LEFT |

> **两种 `NOT DONE` 细微差别**：行 9–10（漏查）`MKREASND` 合法留空（CRF 未采集漏查原因）；行 13–14（不可评估）填 `MKREASND = "JOINT NOT EVALUABLE"`（不要求再细拆感染/融合/水肿具体原因）。

### Example 2：手部 X 线 Sharp/Genant 关节间隙狭窄评分（16 行全量，PDF p.293–294）

受试者 `XYZ-002`（`STUDYID="XYZ"`, `DOMAIN="MK"`, `MKTESTCD="SGJSNSCR"`, `MKTEST="Sharp/Genant JSN Score"`, `MKMETHOD="X-RAY"`, `MKEVAL="INDEPENDENT ASSESSOR"`, `MKEVALID="READER 1"`, `VISITNUM=4`, `VISIT="WEEK 12"`, `MKDTC="2013-08-12"`）。

| Row | MKSEQ | MKORRES | MKSTRESC | MKSTRESN | MKSTAT | MKREASND | MKLOC | MKLAT |
|---|---|---|---|---|---|---|---|---|
| 1 | 1 | MODERATE; 51–75% LOSS OF JOINT SPACE | 2 | 2 | | | INTERPHALANGEAL JOINT 1 | RIGHT |
| 2 | 2 | MODERATE-SEVERE; 76–95% LOSS OF JOINT SPACE | 2.5 | 2.5 | | | INTERPHALANGEAL JOINT 1 | LEFT |
| 3 | 3 | | | | NOT DONE | AMPUTATION/MISSING ANATOMY/JOINT REPLACEMENT/SURGICAL ALTERATION | PROXIMAL INTERPHALANGEAL JOINT 2 OF THE HAND | RIGHT |
| 4 | 4 | SEVERE; PARTIAL OR EQUIVOCAL ANKYLOSIS | 3.5 | 3.5 | | | PROXIMAL INTERPHALANGEAL JOINT 2 OF THE HAND | LEFT |
| 5 | 5 | MODERATE; 51–75% LOSS OF JOINT SPACE | 2 | 2 | | | PROXIMAL INTERPHALANGEAL JOINT 3 OF THE HAND | RIGHT |
| 6 | 6 | | | | NOT DONE | INADEQUATE IMAGE QUALITY | PROXIMAL INTERPHALANGEAL JOINT 3 OF THE HAND | LEFT |
| 7 | 7 | MODERATE-SEVERE; 76–95% LOSS OF JOINT SPACE | 2.5 | 2.5 | | | METACARPOPHALANGEAL JOINT 1 | RIGHT |
| 8 | 8 | SEVERE; PARTIAL OR EQUIVOCAL ANKYLOSIS | 3.5 | 3.5 | | | METACARPOPHALANGEAL JOINT 1 | LEFT |
| 9 | 9 | | | | NOT DONE | INADEQUATE IMAGE QUALITY | METACARPOPHALANGEAL JOINT 2 | RIGHT |
| 10 | 10 | MILD-MODERATE; 26–50% LOSS OF JOINT SPACE | 1.5 | 1.5 | | | METACARPOPHALANGEAL JOINT 2 | LEFT |
| 11 | 11 | NORMAL | 0 | 0 | | | METACARPOPHALANGEAL JOINT 3 | RIGHT |
| 12 | 12 | | | | NOT DONE | AMPUTATION/MISSING ANATOMY/JOINT REPLACEMENT/SURGICAL ALTERATION | METACARPOPHALANGEAL JOINT 3 | LEFT |
| 13 | 13 | SEVERE; COMPLETE LOSS OF JOINT SPACE, DISLOCATION WITH EROSION | 3 | 3 | | | METACARPOPHALANGEAL JOINT 4 | RIGHT |
| 14 | 14 | SEVERE; PARTIAL OR EQUIVOCAL ANKYLOSIS | 3.5 | 3.5 | | | METACARPOPHALANGEAL JOINT 4 | LEFT |
| 15 | 15 | QUESTIONABLE | 0.5 | 0.5 | | | METACARPOPHALANGEAL JOINT 5 | RIGHT |
| 16 | 16 | NORMAL | 0 | 0 | | | METACARPOPHALANGEAL JOINT 5 | LEFT |

> **关键看点**：① `NORMAL` 映射为 `0`（行 11、16），是有效结果，不可留空或误标 `NOT DONE`；② 截肢/置换与图像质量差均用 `MKSTAT="NOT DONE"` + 具体 `MKREASND` 区分；③ 多读片人场景务必成对填写 `MKEVAL` + `MKEVALID`（且若同时提交两位读片人，Natural Key 还需纳入 `MKEVALID`！）。

---

## 7. Spec 撰写要点

### 7.1 编写 MK Spec 必检清单

- **Datasets 表**：主键 `STUDYID, USUBJID, VISITNUM, MKTESTCD, MKLOC, MKLAT`；若混有 `X-RAY`/`MRI` 或多读片人/多设备/多手部体位，在 Define Natural Key 中补齐 `MKMETHOD`/`MKEVALID`/`SPDEVID`/`QNAM.MKHNDPOS`；
- **Variables 表**：照搬 [MK_Variables_IG34.csv](../11_Spec模板库/MK_Variables_IG34.csv)，核对 `MKLOC = Exp`、`MKLOBXFL = Exp`、`MKDY = Perm`、`MKLNKGRP` Label 为 `Link Group ID`；
- **Value-Level Metadata（VLM）**：文字评分（如 `SGJSNSCR`）→ 数值分值的完整映射表写入 Define VLM/Computational Method。

---

## 8. 与其他域的跨表一致性勾稽矩阵

| 关联域 | 关键勾稽规则（QC 必查） |
|---|---|
| [[DM_人口学]] | `MK.USUBJID ⊆ DM.USUBJID`；`MKDY` 基于 `DM.RFSTDTC`；`MKLOBXFL` 基于 `DM.RFXSTDTC`。 |
| [[TU_肿瘤识别]] / [[TR_肿瘤结果]] / [[RS_疾病反应与临床分类]] | 肿瘤骨病灶**严禁**入 `MK`；RA 领域 `ACR20/50/70`、`DAS28` 分类结果进 `RS`，不回填 `MK`。 |
| [[QS_问卷]] | 受试者自评关节疼痛/僵硬问卷（HAQ-DI、WOMAC 等）进 `QS`，客观关节检查进 `MK`。 |
| [[FT_功能测试]] | 标准化定时任务表现（如 9 孔插棒）进 `FT`；常规握力/肌力与关节检查通常进 `MK`（依 CT 与方案约定）。 |
| [[PE_体格检查]] | 一般体格检查进 `PE`，专项逐关节评估进 `MK`，两者不重复记录。 |
| [[LB_实验室检查]] | RF、抗 CCP、CRP、ESR、血尿酸等仅在 `LB`。 |
| [[SUPP_补充限定]] | `SUPPMK` 的 `RDOMAIN='MK'`, `IDVAR='MKSEQ'`；若使用 `QNAM.MKHNDPOS`，须在 Define Natural Key 声明。 |
| [[PR_操作与程序]] | 关节穿刺、置换手术过程在 `PR`；若关节因此不可评估，`MK` 记 `NOT DONE` + `JOINT NOT EVALUABLE`/手术原因。 |

---

## 9. 常见错误清单、Pinnacle 21 提示与 cSDRG 模板

| 高频错误 / P21 提示方向 | 典型原因 | 解决方式 / cSDRG 说明 |
|---|---|---|
| 把肿瘤骨病灶放进 `MK` | 未遵循 Assumption 1 | 移至 `TU`/`TR`/`RS`。 |
| `MK` 里出现 `TOTAL` 汇总行 | 把肿胀/压痛关节总数或 Sharp 总分塞回 `MK` | 删除汇总行，移至 ADaM 派生。 |
| `MKLOC` 缺失或 `MKLAT` 缺失 | 忽略 `MKLOC=Exp` 或未填侧别导致 PK 冲突 | 补齐具体关节名与 `RIGHT`/`LEFT`/`BILATERAL`。 |
| `CT2002`（可扩展码表术语检查：`MKTESTCD` 不在 `(MUSCTSCD)`；具体规则号与级别以目标 P21 规则库为准） | 自造 `TENDER`/`SWELLING`/`JSN` 或误搜不存在的 `(MKTESTCD)` | 使用 `(MUSCTSCD)` 标准代码：`TNDRIND`/`SWLLIND`/`SGJSNSCR`/`SGBESCR`。 |
| `NORMAL` 的 `0` 被漏掉或当缺失 | 把数值零视为缺失 | 保留数值 `0`，该记录不计入 `NOT DONE`。 |
| `MKLOBXFL` 同一受试者同测项出现几十个 `Y` 或仅 1 个 `Y` | 按错粒度分组（漏 `MKLOC`/`MKLAT`） | 按 `USUBJID+MKTESTCD+MKLOC+MKLAT[+MKMETHOD+MKEVALID]` 分组。 |
| `MKSTAT="NOT DONE"` 却有结果 / 漏建未评估关节 | 直接删掉漏查关节行 | 保留行、清空结果列、填 `MKSTAT="NOT DONE"`（`MKREASND` 有采集则填）。 |
| `MKEVALID` 有值但 `MKEVAL` 空 | 多读片人漏填角色 | 两者成对出现；`MKEVALID` 参考 `(MEDEVAL)`。 |
| `MKDY` 出现 `0` / 非 ISO 8601 | 日期未按 ISO 8601 或漏 `+1` | 修正公式与格式。 |

> **cSDRG 常用说明模板（Natural Key + 总分归属 + MO 退役）**：
> *"Per SDTMIG v3.4 Section 6.3.6 and 6.3.7.3, non-oncology musculoskeletal morphological and physiological findings are represented in MK. Joint count totals and total radiographic scores are derived in ADaM and not stored in MK. Where imaging devices and hand positioning differentiate otherwise identical measurements (per Section 4.1.9), the natural key is defined as `STUDYID, USUBJID, SPDEVID, VISITNUM, MKTESTCD, MKLOC, MKLAT, MKMETHOD, QNAM.MKHNDPOS`."*

---

## 10. SDTMIG v3.4 vs v3.3 差异清单

| 变更项 | SDTMIG v3.3 | SDTMIG v3.4 | Spec 升级动作 |
|---|---|---|---|
| **MO 域退役整合** | `MO` 与 `MK` 并存 | **`MO` 正式退役**（p.285），非肿瘤性肌肉骨骼形态学统一归 `MK` | 迁移原 `MO` 肌肉骨骼记录至 `MK`，不再交 `mo.xpt`。 |
| **域独立版本号** | 规范表含版本号 | **移除域独立版本号**（Appendix E, p.453） | 删除 Spec 中的 `Domain Version 1.0` 字段。 |
| **ISO 8601 格式粒度** | 笼统写 `ISO 8601` | 细化为 `ISO 8601 datetime or interval` / `ISO 8601 duration` | 更新 Variables 表 Format 列与 Define-XML。 |
| **标准变量数与 Keys** | 42 个 | **42 个延续**；官方 Keys 为 `STUDYID, USUBJID, VISITNUM, MKTESTCD, MKLOC, MKLAT`（p.18） | 核对旧 Spec 是否误写了 `MKTPTREF`/`MKTPTNUM`。 |
| **TS 版本声明** | `SDTIGVER=3.3`、`SDTMVER=1.7` | `SDTIGVER=3.4`、`SDTMVER=2.0` | 升级 `TS` 与 CT 包。 |

---

## 11. 原文页码速查（`SDTMIG_v3.4.pdf`）

| 内容 | PDF 页码 |
|---|---|
| Section 3.2.1 Dataset-level Metadata（`MK` 官方 Keys） | 18 |
| Section 4.1.9 Assigning Natural Keys（`MK` + `SPDEVID` + `QNAM.MKHNDPOS` 范例） | 26–28 |
| Section 6.3.6 Morphology (`MO`) Decommissioning Update | 285 |
| Section 6.3.7.1 Generic Morphology/Physiology Specification | 285–286 |
| Section 6.3.7.3 `MK` Description & 42-Variable Specification | 290–291 |
| `MK` Assumptions 1–3 | 292 |
| `MK` Example 1（68 关节压痛/肿胀 16 行片段） | 292–293 |
| `MK` Example 2（Sharp/Genant JSN 评分 16 行全量） | 293–294 |
| Appendix E Revision History（`MO` 退役 / 移除域版本号） | 452–453 |

---

## 12. 进阶自测题（7 题，点击展开答案）

> [!question]- 题 1：肿瘤临床试验中，CT 发现患者股骨/腰椎有骨转移病灶，可以放进 `MK` 吗？
> **严禁！** `MK` Assumption 1 明文禁止存放肿瘤学肌肉骨骼数据（如骨病灶），必须使用 [[TU_肿瘤识别]]、[[TR_肿瘤结果]] 和/或 [[RS_疾病反应与临床分类]]。

> [!question]- 题 2：`MKTESTCD` 和 `MKTEST` 绑定的 CDISC CT 代码表名字是什么？是 `(MKTESTCD)` 吗？
> **不是**。在 `MK` 中，官方代码表名称是 **`(MUSCTSCD)`** 和 **`(MUSCTS)`**（这一点与 `CV`/`NV` 直接叫 `(CVTESTCD)`/`(NVTESTCD)` 不同）。

> [!question]- 题 3：在 IG 3.4 Section 3.2.1 官方元数据表中，`MK` 的 Primary Keys 是什么？`MKLOC` 的 Core 是 `Exp` 还是 `Perm`？
> 官方 Primary Keys 是 **`STUDYID, USUBJID, VISITNUM, MKTESTCD, MKLOC, MKLAT`**（不含 `MKTPTREF`/`MKTPTNUM`）；且 `MKLOC` 的 Core 是 **`Exp`**（`CV`/`NV` 中均为 `Perm`）。

> [!question]- 题 4：为什么 IG 3.4 Section 4.1.9 在 `MK` 案例里推荐使用 `QNAM.MKHNDPOS` 作为 Natural Key 的一部分？
> 因为使用通用 `MKTESTCD`（如 `SGBESCR`）可避免造出大量难以维护的 8 字符复合代码；把设备号放 `SPDEVID`、手部体位放 `SUPPMK`（`QNAM="MKHNDPOS"`），并在 Define 中以 **`QNAM.MKHNDPOS`** 声明入键，既保持受控术语简洁又完整保障记录唯一性。

> [!question]- 题 5：68 关节评估中，肿胀/压痛关节总数和 Sharp 总分（TSS）应该放在 `MK` 的哪一行？
> **不放 `MK` 里。** IG Ex1 和 Ex2 均明确指出：总计数与总分在 **ADaM** 派生，`MK` 严格保持“一个关节 + 一个体征/评分项一行”。

> [!question]- 题 6：X 线评估某个关节为 `NORMAL`（映射得分 `0`），另一个关节因“漏查”未评估，第三个关节因“截肢/关节置换”不可评估，分别怎么填？
> - `NORMAL`：`MKORRES="NORMAL"`、`MKSTRESC="0"`、`MKSTRESN=0`、`MKSTAT` 空（**`0` 是有效结果！**）。
> - 漏查：`MKORRES`/`MKSTRESC`/`MKSTRESN` 空、`MKSTAT="NOT DONE"`、`MKREASND` 空（方案未采集原因时允许空）。
> - 截肢/置换：结果列空、`MKSTAT="NOT DONE"`、`MKREASND="AMPUTATION/MISSING ANATOMY/JOINT REPLACEMENT/SURGICAL ALTERATION"`（或按方案 `JOINT NOT EVALUABLE`）。

> [!question]- 题 7：受试者自评的“过去一周关节疼痛评分（HAQ-DI）”、医生做的“左膝压痛”、ACR20 达标判定，分别进哪三个域？
> HAQ-DI 自评进 **[[QS_问卷]]**；医生左膝压痛进 **`MK`**；ACR20 综合应答判定进 **[[RS_疾病反应与临床分类]]**。

---

## 相关笔记

- [[00_SDTM教程总索引]]
- [[MO_形态学]]（v3.4 已退役）
- [[CV_心血管系统发现]] ｜ [[NV_神经系统发现]]
- [[PE_体格检查]] ｜ [[FT_功能测试]] ｜ [[QS_问卷]]
- [[TU_肿瘤识别]] ｜ [[TR_肿瘤结果]] ｜ [[RS_疾病反应与临床分类]]
- [[LB_实验室检查]] ｜ [[PR_操作与程序]] ｜ [[MH_病史]] ｜ [[AE_不良事件]]
- [[DM_人口学]] ｜ [[SUPP_补充限定]] ｜ [[RELREC_记录关系]]
- [[09_DefineXML与Pinnacle21]] ｜ [[10_版本差异_v3.3与v3.4]]
