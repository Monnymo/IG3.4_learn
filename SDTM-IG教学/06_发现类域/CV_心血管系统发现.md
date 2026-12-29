---
title: CV 心血管系统发现（Cardiovascular System Findings）
tags:
  - SDTM
  - SDTMIG34
  - 发现类
  - 身体系统域
  - CV
  - Spec参考
category: 发现类域
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
related:
  - "[[00_SDTM教程总索引]]"
  - "[[MO_形态学]]"
  - "[[EG_心电图检查]]"
  - "[[VS_生命体征]]"
  - "[[LB_实验室检查]]"
  - "[[PR_操作与程序]]"
  - "[[PE_体格检查]]"
  - "[[MI_显微镜发现]]"
  - "[[DI_器械标识]]"
  - "[[SUPP_补充限定]]"
  - "[[RELREC_记录关系]]"
created: 2026-12-06
updated: 2026-12-20
---

# CV 心血管系统发现（Cardiovascular System Findings）

> 域规范表 [IG 第 286 页](../../SDTMIG_v3.4.pdf#page=286) 至 [IG 第 288 页](../../SDTMIG_v3.4.pdf#page=288) · [来源索引](../../SDTMIG_v3.4_来源索引.md) · [变量与数据集出处](../../SDTMIG_v3.4_来源文件/变量逐行出处.md) · [规则及行号](../../SDTMIG_v3.4_来源文件/校验规则出处.md)
> 页码对应 IG 原表。中文释义、来源候选项、长度和项目示例包含教学补充。

> [!summary] 定位：写 CV Spec 的单点参考手册（无需再翻 IG 3.4）
> - `CV` 是 **SDTMIG v3.4 Section 6.3.7.2（PDF p.286–289）** 定义的身体系统发现域，承载**心血管系统（心脏、血管与淋巴管）**的**生理学与形态学发现**。
> - **v3.4 关键变化**：由于 `MO`（Morphology）域在 SDTMIG v3.4 正式退役（Section 6.3.6, p.285），**心血管形态学 + 生理学发现全部统一归入 `CV`**；且 v3.4 已取消各域独立的 `Domain Version` 编号（Appendix E, p.453）。
> - 本文完整收录 Section 6.3.7.1 通用规范摘要、**42 个标准变量逐字规范（Req 6 / Exp 5 / Perm 31；Char 35 / Num 7）**、CT 摘要、2 条 Assumptions、**2 个官方案例全量数据**、Spec 要点、跨表勾稽、P21/cSDRG 模板、v3.4 vs v3.3 差异、页码速查与 7 道自测题。
> - Excel 可直接复制粘贴的 Spec 模板：[CV_Variables_IG34.csv](../11_Spec模板库/CV_Variables_IG34.csv)（42 个标准变量，UTF-8 BOM）。

分类：发现类域（身体系统形态/生理组 Section 6.3.7） ｜ 总索引：[[00_SDTM教程总索引]] ｜ 姊妹域：[[MK_肌肉骨骼系统发现]]、[[NV_神经系统发现]]、[[OE_眼科检查]]、[[RE_呼吸系统发现]]、[[RP_生殖系统发现]]、[[UR_泌尿系统发现]]

---

## 1. CV 定位与边界（放什么 / 不放什么）

**IG 3.4 官方定义**（p.286）：
> *A findings domain that contains physiological and morphological findings related to the cardiovascular system, including the heart, blood vessels and lymphatic vessels.*

**核心判准**：问自己两个问题——① 这是**心血管系统诊断性检查产生的结果/发现**（而非操作过程）吗？② 它**不属于**专用域（`EG` 电生理、`VS` 生命体征、`LB` 血生化标志物、`MI` 组织镜检）吗？两题都是“是”，就放 `CV`。

| ✅ 放 CV（生理学 + 形态学） | ❌ 不放 CV（应放哪里） |
|---|---|
| 超声心动图（TTE/TEE）：主动脉瘤/夹层指示、Stanford 分型、**LVEF（左室射血分数）**、室壁厚度、心腔内径、瓣膜结构与瓣环径线 | 12 导联心电图波形、心率、PR/QRS/QT/QTc 间期、心律失常判读 → [[EG_心电图检查]] |
| 血管影像（CTA/MRA/血管超声）：动脉瘤、狭窄、扩张、血栓、内膜中层厚度 | 常规血压、脉搏、心率（听诊/袖带）、体温、体重 → [[VS_生命体征]] |
| 心脏 MRI / 核素心室造影的形态学与心功能参数（如 EDV、ESV、SV、EF） | 肌钙蛋白、BNP/NT-proBNP、CK-MB、D-二聚体、血脂 → [[LB_实验室检查]] |
| 心导管/冠脉造影的病变定量与判读（如血管狭窄百分比、血流分级） | 超声/造影/导管检查的**操作过程**（探头、造影剂、设备、执行时间、是否完成） → [[PR_操作与程序]] |
| 心脏组织以外的淋巴管/血管形态学发现（v3.4 原 `MO` 域迁移内容） | 心肌/血管活检标本的**显微镜下组织病理发现** → [[MI_显微镜发现]] |
| 专项心血管体检结构化指标（若方案约定不放 PE） | 常规系统体格检查（听诊杂音、一般外观） → [[PE_体格检查]] |
| | 心肌梗死、心力衰竭、房颤等临床诊断/事件 → [[MH_病史]] / [[AE_不良事件]] / [[CE_临床事件]] |
| | 支架、起搏器、人工瓣膜等器械身份信息 → [[DI_器械标识]] |
| | 肿瘤心脏毒性分级（如 LVEF 下降的综合分级判断） → 原始值在 `CV`，分级在 [[RS_疾病反应与临床分类]] 或 ADaM |
| | 射血分数较基线变化、均值汇总、Z 评分 → **ADaM** |

> [!tip] 零基础速记：“电/床/血/影/操”五分法
> - **电**（心电图波形与间期）→ [[EG_心电图检查]]
> - **床**（床旁血压/脉搏/体温）→ [[VS_生命体征]]
> - **血**（血液/体液标志物）→ [[LB_实验室检查]]
> - **影**（超声心动图 LVEF/室壁厚度/瓣膜/血管形态与功能）→ **`CV`**
> - **操**（检查怎么做、造影剂、导管操作）→ [[PR_操作与程序]]
>
> **关于 LVEF 与室壁厚度**：左室射血分数（LVEF）、室间隔厚度、左室后壁厚度均由超声心动图或心脏 MRI 测得，既不是电生理（`EG`）也不是床旁体征（`VS`），是 `CV` 最典型的生理+形态学指标。

---

## 2. 数据集级元数据与物理结构（Datasets Spec 直接抄）

### 2.1 `Datasets` 表标准元数据（Section 3.2.1 p.18 & Section 6.3.7.2 p.286）

| 元数据属性 | 标准取值 | 备注 |
|---|---|---|
| Dataset Name | `CV` | 域缩写大写 |
| Filename | `cv.xpt` | SAS Transport V5 小写 |
| Dataset Label | `Cardiovascular System Findings` | 30 字符（≤40） |
| Class | `FINDINGS` | 发现类（Section 6.3.7 形态/生理组） |
| Structure | `One record per finding or result per time point per visit per subject` | 每个受试者、每次访视、每个时点、每项发现/结果一行 |
| Purpose | `Tabulation` | 制表数据集 |
| Repeating | `Yes` | 受试者内多行 |
| IsReferenceData | `No` | 受试者级数据 |
| Primary Keys | `STUDYID`, `USUBJID`, `VISITNUM`, `CVTESTCD`, `CVTPTREF`, `CVTPTNUM` | Section 3.2.1 官方表（p.18） |
| 典型 Natural Key（项目实践） | `STUDYID, USUBJID, VISITNUM, CVTESTCD, CVLOC, CVLAT, CVMETHOD, CVTPTREF, CVTPTNUM` | 同访视多解剖部位/多检查方法时强烈建议在 Define 中细化 Natural Key |
| 配套数据集 | `SUPPCV`（`suppcv.xpt`） | 有非标准补充信息时提交 |
| 标准变量总数 | **42 个** | **Req 6 / Exp 5 / Perm 31**；**Char 35 / Num 7** |

### 2.2 Section 6.3.7.1 通用规范（Generic Morphology/Physiology）与 CV 的 3 点差异

SDTMIG v3.4 新增了 Section 6.3.7.1（PDF p.285–286）通用形态学/生理学规范表（12 个 Req/Exp 变量），所有身体系统域（`CV`/`MK`/`NV`/`OE`/`RE`/`RP`/`UR`）共用其骨架，但在落地到具体域时存在差异：

| 对比项 | Section 6.3.7.1 通用表（p.286） | `CV` 专表（p.286–288） | `MK` 专表（p.290–291） | `NV` 专表（p.294–296） |
|---|---|---|---|---|
| **总标准变量数** | 仅列 12 个 Req/Exp 骨架 | **42 个** | **42 个** | **42 个** |
| **`FOCID` vs `--POS`** | 未单列 | 有 **`CVPOS`**，无 `FOCID` | 有 **`MKPOS`**，无 `FOCID` | 有 **`FOCID`**，无 `--POS` |
| **`--LOC` Core** | 未单列 | `Perm`（实践几乎必填） | **`Exp`**（纳入官方 Keys） | `Perm`（纳入官方 Keys） |
| **`--LOBXFL` Core** | `Exp` | **`Exp`** | **`Exp`** | **`Perm`**（★ 特例） |
| **`--DY` Core** | `Exp` | **`Perm`**（★ 特例） | **`Perm`**（★ 特例） | **`Perm`**（★ 特例） |
| **`--DTC` Label** | `Date/Time of Collection` | **`Date/Time of Test`** | `Date/Time of Collection` | `Date/Time of Collection` |
| **`--LNKGRP` Label** | 未单列 | **`Link Group`** | **`Link Group ID`** | **`Link Group`** |
| **Test Code CT** | 域专属 CT | `(CVTESTCD)` / `(CVTEST)` | **`(MUSCTSCD)` / `(MUSCTS)`** | `(NVTESTCD)` / `(NVTEST)` |
| **官方 Keys（p.18–19）** | 无时间点骨架 | `STUDYID, USUBJID, VISITNUM, CVTESTCD, CVTPTREF, CVTPTNUM` | `STUDYID, USUBJID, VISITNUM, MKTESTCD, MKLOC, MKLAT` | `STUDYID, USUBJID, VISITNUM, NVTPTNUM, NVLOC, NVTESTCD` |

> [!warning] 常见坑：勿直接照抄通用表的 `--DY = Exp` 或把 3 域变量名全套复制
> 通用表 `6.3.7.1` 标的是 `--DY = Exp`（历史表格标题甚至残留 `Version 3.3`），但在 `CV`/`MK`/`NV` 三个专表中 **`CVDY`/`MKDY`/`NVDY` 的 Core 全是 `Perm`**；且 `CV`/`MK` 有 `--POS` 没 `FOCID`，`NV` 有 `FOCID` 没 `--POS`。写 Spec 必须以各域专表为准。

---

## 3. 42 个标准变量全量规范表（Variables Spec 直接抄）

按 **SDTMIG v3.4 PDF p.286–288** 官方物理顺序逐字核对，**Req 6 / Exp 5 / Perm 31**，**Num 7**（`CVSEQ`、`CVSTRESN`、`VISITNUM`、`VISITDY`、`TAETORD`、`CVDY`、`CVTPTNUM`）、**Char 35**。

### 3.1 标识类（Identifier，9 个）

| # | Variable Name | Variable Label | Type | Controlled Terms / Format | Role | Core | 说明与 Spec 要点 |
|---|---|---|---|---|---|---|---|
| 1 | `STUDYID` | Study Identifier | Char | | Identifier | **Req** | 研究唯一编号，全库一致 [IG 第 286 页](../../SDTMIG_v3.4.pdf#page=286) |
| 2 | `DOMAIN` | Domain Abbreviation | Char | `CV` | Identifier | **Req** | 固定填 `CV` [IG 第 287 页](../../SDTMIG_v3.4.pdf#page=287) |
| 3 | `USUBJID` | Unique Subject Identifier | Char | | Identifier | **Req** | 全局唯一受试者号，须存在于 [[DM_人口学]] [IG 第 287 页](../../SDTMIG_v3.4.pdf#page=287) |
| 4 | `CVSEQ` | Sequence Number | Num | | Identifier | **Req** | 受试者内唯一；允许小数且不必从 1 开始 [IG 第 287 页](../../SDTMIG_v3.4.pdf#page=287) |
| 5 | `CVGRPID` | Group ID | Char | | Identifier | Perm | 域内编组（如 Ex1 将胸主动脉 3 条评估标为 `2`） [IG 第 287 页](../../SDTMIG_v3.4.pdf#page=287) |
| 6 | `CVREFID` | Reference ID | Char | | Identifier | Perm | 内部/外部标识，如影像报告号、超声检查单号 [IG 第 287 页](../../SDTMIG_v3.4.pdf#page=287) |
| 7 | `CVSPID` | Sponsor-Defined Identifier | Char | | Identifier | Perm | 申办方自定义编号，如 CRF 预印行号 [IG 第 287 页](../../SDTMIG_v3.4.pdf#page=287) |
| 8 | `CVLNKID` | Link ID | Char | | Identifier | Perm | 跨域 1:1 或 1:N 链接键（常对接 `PR.PRLNKID`） [IG 第 287 页](../../SDTMIG_v3.4.pdf#page=287) |
| 9 | `CVLNKGRP` | Link Group | Char | | Identifier | Perm | 跨域多对一链接组（注意 Label 无 `ID` 后缀） [IG 第 287 页](../../SDTMIG_v3.4.pdf#page=287) |

### 3.2 主题与分组类（Topic / Synonym / Grouping Qualifier，4 个）

| # | Variable Name | Variable Label | Type | Controlled Terms / Format | Role | Core | 说明与 Spec 要点 |
|---|---|---|---|---|---|---|---|
| 10 | `CVTESTCD` | Short Name of Cardiovascular Test | Char | `(CVTESTCD)` | Topic | **Req** | ≤8 字符，仅字母/数字/下划线，不能数字开头；如 `ANEURIND`、`DISECIND`、`STANFADC`、`MNDIAEVS` [IG 第 287 页](../../SDTMIG_v3.4.pdf#page=287) |
| 11 | `CVTEST` | Name of Cardiovascular Test | Char | `(CVTEST)` | Synonym Qualifier | **Req** | ≤40 字符，与 `CVTESTCD` 一一对应 [IG 第 287 页](../../SDTMIG_v3.4.pdf#page=287) |
| 12 | `CVCAT` | Category for Cardiovascular Test | Char | `*` | Grouping Qualifier | Perm | 大类；如 `VALVULAR STRUCTURE, COMMON` [IG 第 287 页](../../SDTMIG_v3.4.pdf#page=287) |
| 13 | `CVSCAT` | Subcategory for Cardiovascular Test | Char | `*` | Grouping Qualifier | Perm | 对 `CVCAT` 的进一步细分 [IG 第 287 页](../../SDTMIG_v3.4.pdf#page=287) |

### 3.3 结果与限定类（Result / Record / Variable Qualifier，12 个）

| # | Variable Name | Variable Label | Type | Controlled Terms / Format | Role | Core | 说明与 Spec 要点 |
|---|---|---|---|---|---|---|---|
| 14 | `CVPOS` | Position of Subject During Observation | Char | `(POSITION)` | Record Qualifier | Perm | 检查体位，如 `SUPINE`、`STANDING`、`SITTING` [IG 第 287 页](../../SDTMIG_v3.4.pdf#page=287) |
| 15 | `CVORRES` | Result or Finding in Original Units | Char | | Result Qualifier | **Exp** | 原始采集结果（字符型） [IG 第 287 页](../../SDTMIG_v3.4.pdf#page=287) |
| 16 | `CVORRESU` | Original Units | Char | `(UNIT)` | Variable Qualifier | Perm | `CVORRES` 原始单位；定性结果留空 [IG 第 287 页](../../SDTMIG_v3.4.pdf#page=287) |
| 17 | `CVSTRESC` | Character Result/Finding in Std Format | Char | `*` | Result Qualifier | **Exp** | 标准化字符结果（如 `NONE`/`NEG`/`NEGATIVE` 统一为 `NEGATIVE`）；规范表 CT 列标 `*` [IG 第 287 页](../../SDTMIG_v3.4.pdf#page=287) |
| 18 | `CVSTRESN` | Numeric Result/Finding in Standard Units | Num | | Result Qualifier | Perm | 连续/数值结果的数值版；定性结果必须留空 [IG 第 287 页](../../SDTMIG_v3.4.pdf#page=287) |
| 19 | `CVSTRESU` | Standard Units | Char | `(UNIT)` | Variable Qualifier | Perm | `CVSTRESC`/`CVSTRESN` 标准单位；定性结果留空 [IG 第 287 页](../../SDTMIG_v3.4.pdf#page=287) |
| 20 | `CVSTAT` | Completion Status | Char | `(ND)` | Record Qualifier | Perm | `NOT DONE` 或空；有结果时必须为空 [IG 第 287 页](../../SDTMIG_v3.4.pdf#page=287) |
| 21 | `CVREASND` | Reason Not Done | Char | | Record Qualifier | Perm | 未完成原因（如 `BROKEN EQUIPMENT`、`SUBJECT REFUSED`），与 `CVSTAT="NOT DONE"` 配套 [IG 第 287 页](../../SDTMIG_v3.4.pdf#page=287) |
| 22 | `CVLOC` | Location Used for the Measurement | Char | `(LOC)` | Record Qualifier | Perm | 解剖位置（如 `HEART`、`LEFT VENTRICLE`、`THORACIC AORTA`、`AORTIC VALVE ANNULUS`）；虽为 Perm 但实践极关键 [IG 第 287 页](../../SDTMIG_v3.4.pdf#page=287) |
| 23 | `CVLAT` | Laterality | Char | `(LAT)` | Variable Qualifier | Perm | 偏侧性（`RIGHT`、`LEFT`、`BILATERAL`、`UNILATERAL`） [IG 第 287 页](../../SDTMIG_v3.4.pdf#page=287) |
| 24 | `CVDIR` | Directionality | Char | `(DIR)` | Variable Qualifier | Perm | 方向性（`ANTERIOR`、`LOWER`、`PROXIMAL`） [IG 第 287 页](../../SDTMIG_v3.4.pdf#page=287) |
| 25 | `CVMETHOD` | Method of Test or Examination | Char | `(METHOD)` | Record Qualifier | Perm | 检查方法（如 `TRANSTHORACIC ECHOCARDIOGRAPHY`、`MRI`、`CT SCAN`） [IG 第 287 页](../../SDTMIG_v3.4.pdf#page=287) |

### 3.4 标志与评估者类（Record / Variable Qualifier，5 个）

| # | Variable Name | Variable Label | Type | Controlled Terms / Format | Role | Core | 说明与 Spec 要点 |
|---|---|---|---|---|---|---|---|
| 26 | `CVLOBXFL` | Last Observation Before Exposure Flag | Char | `(NY)` | Record Qualifier | **Exp** | `DM.RFXSTDTC` 前最后一次非缺失观测填 `Y`，否则空 [IG 第 288 页](../../SDTMIG_v3.4.pdf#page=288) |
| 27 | `CVBLFL` | Baseline Flag | Char | `(NY)` | Record Qualifier | Perm | 向后兼容基线标志；权威分析基线在 ADaM [IG 第 288 页](../../SDTMIG_v3.4.pdf#page=288) |
| 28 | `CVDRVFL` | Derived Flag | Char | `(NY)` | Record Qualifier | Perm | 派生记录标志（如均值记录），填 `Y` 或空 [IG 第 288 页](../../SDTMIG_v3.4.pdf#page=288) |
| 29 | `CVEVAL` | Evaluator | Char | `(EVAL)` | Record Qualifier | Perm | 主观判读评价者角色（`ADJUDICATION COMMITTEE`、`INDEPENDENT ASSESSOR`、`RADIOLOGIST`） [IG 第 288 页](../../SDTMIG_v3.4.pdf#page=288) |
| 30 | `CVEVALID` | Evaluator Identifier | Char | `(MEDEVAL)` | Variable Qualifier | Perm | 同角色多读片人区分（`RADIOLOGIST1`、`RADIOLOGIST2`）；填则必有 `CVEVAL` [IG 第 288 页](../../SDTMIG_v3.4.pdf#page=288) |

### 3.5 时间类（Timing，12 个）

| # | Variable Name | Variable Label | Type | Controlled Terms / Format | Role | Core | 说明与 Spec 要点 |
|---|---|---|---|---|---|---|---|
| 31 | `VISITNUM` | Visit Number | Num | | Timing | **Exp** | 访视编号（排序用） [IG 第 288 页](../../SDTMIG_v3.4.pdf#page=288) |
| 32 | `VISIT` | Visit Name | Char | | Timing | Perm | 方案定义访视名称 [IG 第 288 页](../../SDTMIG_v3.4.pdf#page=288) |
| 33 | `VISITDY` | Planned Study Day of Visit | Num | | Timing | Perm | 计划访视日（整数） [IG 第 288 页](../../SDTMIG_v3.4.pdf#page=288) |
| 34 | `TAETORD` | Planned Order of Element within Arm | Num | | Timing | Perm | 评估所属元素在臂内的计划顺序 [IG 第 288 页](../../SDTMIG_v3.4.pdf#page=288) |
| 35 | `EPOCH` | Epoch | Char | `(EPOCH)` | Timing | Perm | 评估所属试验阶段 [IG 第 288 页](../../SDTMIG_v3.4.pdf#page=288) |
| 36 | `CVDTC` | Date/Time of Test | Char | `ISO 8601 datetime or interval` | Timing | **Exp** | 检查/测量实际日期时间（★ Label 为 `of Test`） [IG 第 288 页](../../SDTMIG_v3.4.pdf#page=288) |
| 37 | `CVDY` | Study Day of Visit/Collection/Exam | Num | | Timing | Perm | 相对 `DM.RFSTDTC` 整数研究日，无 0（★ 专表为 Perm） [IG 第 288 页](../../SDTMIG_v3.4.pdf#page=288) |
| 38 | `CVTPT` | Planned Time Point Name | Char | | Timing | Perm | 计划时点名称 [IG 第 288 页](../../SDTMIG_v3.4.pdf#page=288) |
| 39 | `CVTPTNUM` | Planned Time Point Number | Num | | Timing | Perm | 计划时点编号（排序用） [IG 第 288 页](../../SDTMIG_v3.4.pdf#page=288) |
| 40 | `CVELTM` | Planned Elapsed Time from Time Point Ref | Char | `ISO 8601 duration` | Timing | Perm | 相对参考点的计划经过时长（如 `PT2H`，非时刻） [IG 第 288 页](../../SDTMIG_v3.4.pdf#page=288) |
| 41 | `CVTPTREF` | Time Point Reference | Char | | Timing | Perm | 固定参考点描述（如 `PREVIOUS DOSE`、`PREVIOUS MEAL`） [IG 第 288 页](../../SDTMIG_v3.4.pdf#page=288) |
| 42 | `CVRFTDTC` | Date/Time of Reference Time Point | Char | `ISO 8601 datetime or interval` | Timing | Perm | 参考点的实际 ISO 8601 日期时间 [IG 第 288 页](../../SDTMIG_v3.4.pdf#page=288) |

> [!note] 允许追加的通用 Findings 变量与明确不建议使用的变量（Assumption 2）
> IG 明确指出可按需增加其他 Identifiers、Timing 或 Findings 通用限定变量（如设备标识 `SPDEVID`、临床显著性 `CVCLSIG`），但**通常不使用**：`--MODIFY`、`--BODSYS`、`--FAST`、`--ORNRLO`、`--ORNRHI`、`--TNRLO`（**IG 原文对 `--STNRLO` 的拼写笔误**）、`--STNRHI`、`--LOINC`。

---

## 4. 受控术语（CT）与代码表摘要

| 变量 | Codelist | 可扩展性说明 | 高频标准取值示例（来源于 IG 3.4 正文与示例） |
|---|---|---|---|
| `DOMAIN` | DOMAIN（C66734） | 码表可扩展，本域固定为 CV | `CV` |
| `CVTESTCD` / `CVTEST` | `(CVTESTCD)` / `(CVTEST)` | 可扩展（优先查最新 CDISC CT） | `ANEURIND` / `Aneurysm Indicator`、`DISECIND` / `Dissection Indicator`、`STANFADC` / `Stanford AoD Classification`、`NCVALTYP` / `Native Cardiac Valve Intervention Type`、`SIZE` / `Size`、`MNDIAEVS` / `Minor Axis Cross-sec Diameter, EVS`、`MJDIAEVS` / `Major Axis Cross-sec Diameter, EVS`、`MNDIAEVD` / `Minor Axis Cross-sec Diameter, EVD`、`MJDIAEVD` / `Major Axis Cross-sec Diameter, EVD`、`MNDIAMVS` / `Minor Axis Cross-sec. Diameter, MVS`、`MJDIAMVS` / `Major Axis Cross-sec. Diameter, MVS` |
| `CVPOS` | `(POSITION)` | 可扩展 | `SUPINE`、`SITTING`、`STANDING` |
| `CVORRESU` / `CVSTRESU` | `(UNIT)` | 可扩展 | `cm`、`mm`、`%`、`mL` |
| `CVSTAT` | `(ND)` | 非可扩展 | `NOT DONE` 或空 |
| `CVLOC` | `(LOC)` | 可扩展 | `HEART`、`LEFT VENTRICLE`、`THORACIC AORTA`、`SUPRARENAL AORTA`、`INFRARENAL AORTA`、`AORTIC VALVE`、`AORTIC VALVE ANNULUS` |
| `CVLAT` | `(LAT)` | 可扩展 | `RIGHT`、`LEFT`、`BILATERAL`、`UNILATERAL` |
| `CVDIR` | `(DIR)` | 可扩展 | `ANTERIOR`、`LOWER`、`PROXIMAL` |
| `CVMETHOD` | `(METHOD)` | 可扩展 | `TRANSTHORACIC ECHOCARDIOGRAPHY`、`MRI`、`CT SCAN` |
| `CVLOBXFL` / `CVBLFL` / `CVDRVFL` | `(NY)` | 非可扩展（此处仅允许 `Y` 或空） | `Y` 或空 |
| `CVEVAL` | `(EVAL)` | 可扩展 | `ADJUDICATION COMMITTEE`、`INDEPENDENT ASSESSOR`、`RADIOLOGIST` |
| `CVEVALID` | `(MEDEVAL)` | 可扩展 | `RADIOLOGIST1`、`RADIOLOGIST2` |
| `EPOCH` | `(EPOCH)` | 可扩展 | `SCREENING`、`TREATMENT`、`FOLLOW-UP` |

常用通用代码表见 [[CT_通用_基础受控术语]]；与 `EG`/`VS`/`PE` 的术语边界见 [[CT_VS_EG_PE_体征心电体格]]。

---

## 5. IG 3.4 官方 Assumptions 精讲（PDF p.288）

1. **Assumption 1（CV 与 PR 的职责分界）**：
   - `CV` 用于表示**心血管诊断性检查的结果与发现**（results and findings of cardiovascular diagnostic procedures）。
   - 如果采集了检查**执行过程**信息（如操作时长、造影剂剂量、入路、是否使用镇静、操作并发症），应提交到 **Procedures (`PR`)** 域。
2. **Assumption 2（可扩展与通常不用的变量）**：
   - 允许补充任意 Identifiers、Timing 或 Findings 通用观察类限定变量（如中心影像多设备场景补充 `SPDEVID`、v3.4 提升为标准 Findings 变量的 `CVCLSIG`）。
   - 但以下限定变量**通常不使用**：`--MODIFY`、`--BODSYS`、`--FAST`、`--ORNRLO`、`--ORNRHI`、`--TNRLO`（注：原文拼写笔误，实指 `--STNRLO`）、`--STNRHI`、`--LOINC`。
   - **实务提示**：若超声心动图项目确实由中心实验室出具了定量正常参考范围（如 LVEF 正常下限 50%），在 Define-XML 与 cSDRG 中说明后，是否引入 `CVORNRLO`/`CVORNRHI` 需与审阅标准及 P21 核查口径一致。

---

## 6. IG 3.4 官方 Examples 全量精编（PDF p.289）

### Example 1：主动脉瘤与主动脉夹层评估（`CVLOC` + `CVGRPID` 示范）

某受试者在基线经胸超声心动图检查了胸主动脉、肾上主动脉、肾下主动脉三个部位。第 1–3 行均为胸主动脉动脉瘤相关评估，使用 **`CVGRPID = "2"`** 串联；第 4–5 行记录肾上/肾下阴性发现（`ANEURIND = "N"`）。

| Row | STUDYID | DOMAIN | USUBJID | CVSEQ | CVGRPID | CVTESTCD | CVTEST | CVORRES | CVSTRESC | CVLOC | CVMETHOD | VISITNUM | VISIT | CVDTC |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| 1 | ABC123 | CV | 002-2004 | 1 | 2 | ANEURIND | Aneurysm Indicator | Y | Y | THORACIC AORTA | TRANSTHORACIC ECHOCARDIOGRAPHY | 2 | BASELINE | 2015-06-09T14:20 |
| 2 | ABC123 | CV | 002-2004 | 2 | 2 | DISECIND | Dissection Indicator | Y | Y | THORACIC AORTA | TRANSTHORACIC ECHOCARDIOGRAPHY | 2 | BASELINE | 2015-06-09T14:20 |
| 3 | ABC123 | CV | 002-2004 | 3 | 2 | STANFADC | Stanford AoD Classification | CLASS A | CLASS A | THORACIC AORTA | TRANSTHORACIC ECHOCARDIOGRAPHY | 2 | BASELINE | 2015-06-09T14:20 |
| 4 | ABC123 | CV | 002-2004 | 4 | | ANEURIND | Aneurysm Indicator | N | N | SUPRARENAL AORTA | TRANSTHORACIC ECHOCARDIOGRAPHY | 2 | BASELINE | 2015-06-09T14:20 |
| 5 | ABC123 | CV | 002-2004 | 5 | | ANEURIND | Aneurysm Indicator | N | N | INFRARENAL AORTA | TRANSTHORACIC ECHOCARDIOGRAPHY | 2 | BASELINE | 2015-06-09T14:20 |

> **关键看点**：① 同一 `CVTESTCD = ANEURIND` 靠 `CVLOC` 区分三个主动脉节段，阴性发现（行 4–5）**不可省略**；② `CVGRPID = "2"` 只表达域内关联，**不能替代 `CVLOC`**；③ 定性结果 `CVSTRESN`/`CVSTRESU` 留空。

### Example 2：主动脉瓣结构与瓣环多径线测量（`CVCAT` + 定性/定量混排）

受试者 `1001` 在第 5 访视（`MONTH 2`）行经胸超声心动图评估主动脉瓣结构（`CVCAT = "VALVULAR STRUCTURE, COMMON"`），包含 2 条定性结果（行 1–2）与 6 条瓣环径线定量结果（行 3–8）。

| Row | CVSEQ | CVTESTCD | CVTEST | CVCAT | CVORRES | CVORRESU | CVSTRESC | CVSTRESN | CVSTRESU | CVLOC | CVMETHOD | VISITNUM | VISIT | CVDTC |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| 1 | 1 | NCVALTYP | Native Cardiac Valve Intervention Type | VALVULAR STRUCTURE, COMMON | NATIVE, WITHOUT INTERVENTION | | NATIVE, WITHOUT INTERVENTION | | | AORTIC VALVE | TRANSTHORACIC ECHOCARDIOGRAPHY | 5 | MONTH 2 | 2015-08-05T11:15 |
| 2 | 2 | SIZE | Size | VALVULAR STRUCTURE, COMMON | REDUCED | | REDUCED | | | AORTIC VALVE ANNULUS | TRANSTHORACIC ECHOCARDIOGRAPHY | 5 | MONTH 2 | 2015-08-05T11:15 |
| 3 | 3 | MNDIAEVS | Minor Axis Cross-sec Diameter, EVS | VALVULAR STRUCTURE, COMMON | 2.18 | cm | 2.18 | 2.18 | cm | AORTIC VALVE ANNULUS | TRANSTHORACIC ECHOCARDIOGRAPHY | 5 | MONTH 2 | 2015-08-05T11:15 |
| 4 | 4 | MJDIAEVS | Major Axis Cross-sec Diameter, EVS | VALVULAR STRUCTURE, COMMON | 2.48 | cm | 2.48 | 2.48 | cm | AORTIC VALVE ANNULUS | TRANSTHORACIC ECHOCARDIOGRAPHY | 5 | MONTH 2 | 2015-08-05T11:15 |
| 5 | 5 | MNDIAEVD | Minor Axis Cross-sec Diameter, EVD | VALVULAR STRUCTURE, COMMON | 1.92 | cm | 1.92 | 1.92 | cm | AORTIC VALVE ANNULUS | TRANSTHORACIC ECHOCARDIOGRAPHY | 5 | MONTH 2 | 2015-08-05T11:15 |
| 6 | 6 | MJDIAEVD | Major Axis Cross-sec Diameter, EVD | VALVULAR STRUCTURE, COMMON | 2.58 | cm | 2.58 | 2.58 | cm | AORTIC VALVE ANNULUS | TRANSTHORACIC ECHOCARDIOGRAPHY | 5 | MONTH 2 | 2015-08-05T11:15 |
| 7 | 7 | MNDIAMVS | Minor Axis Cross-sec. Diameter, MVS | VALVULAR STRUCTURE, COMMON | 2.11 | cm | 2.11 | 2.11 | cm | AORTIC VALVE ANNULUS | TRANSTHORACIC ECHOCARDIOGRAPHY | 5 | MONTH 2 | 2015-08-05T11:15 |
| 8 | 8 | MJDIAMVS | Major Axis Cross-sec. Diameter, MVS | VALVULAR STRUCTURE, COMMON | 2.39 | cm | 2.39 | 2.39 | cm | AORTIC VALVE ANNULUS | TRANSTHORACIC ECHOCARDIOGRAPHY | 5 | MONTH 2 | 2015-08-05T11:15 |

（注：上表 `STUDYID="ABC123"`、`DOMAIN="CV"`、`USUBJID="1001"`。）

> **关键看点**：行 7–8 的 `CVTEST` 在 IG 原文及 CT 中带有缩写句点 `Cross-sec. Diameter`，而行 3–6 没有句点 `Cross-sec Diameter`！**编程映射时必须逐字对齐官方 CT `(CVTEST)`，严禁凭肉眼自行“统一去掉或加上句点”。**

---

## 7. Spec 撰写要点

### 7.1 编写 CV Spec 必检清单

- **Datasets 表**：确认 Structure、Primary Keys（`STUDYID, USUBJID, VISITNUM, CVTESTCD, CVTPTREF, CVTPTNUM`），若含多 `CVLOC`/`CVMETHOD` 在 Define 中给出细化 Natural Key；
- **Variables 表**：严格复制 [CV_Variables_IG34.csv](../11_Spec模板库/CV_Variables_IG34.csv)，核对 `CVLOBXFL = Exp`、`CVDY = Perm`、`CVLOC = Perm`（但项目上建议保留）；
- **Value-Level Metadata（VLM）**：按 `CVTESTCD` 拆分定量（`CVSTRESN` + `CVSTRESU` 必填）与定性（仅 `CVSTRESC`）校验规则；
- **CodeLists 表**：逐字对齐 `(CVTESTCD)`/`(CVTEST)`、`(LOC)`、`(METHOD)`、`(UNIT)`，特别核对大小写与标点（如 `Cross-sec.`）；
- **SUPPCV 设计**：读片备注、图像质量受限细节、未入 CT 的设备参数放 `SUPPCV`（`RDOMAIN="CV"`, `IDVAR="CVSEQ"`）。

---

## 8. 与其他域的跨表一致性勾稽矩阵

| 关联域 | 关键勾稽规则（QC 必查） |
|---|---|
| [[DM_人口学]] | `CV.USUBJID ⊆ DM.USUBJID`；`CVDY` 基于 `DM.RFSTDTC`（无 0）；`CVLOBXFL` 基于 `DM.RFXSTDTC`。 |
| [[EG_心电图检查]] | 无 ECG 间期/心律数据（`QT`/`PR`/`QRS`/`HR` 等）误入 `CV`；若两域同日检查可交叉核对访视一致性。 |
| [[VS_生命体征]] | 血压/脉搏/体温均在 `VS`，`CV` 不重复存储。 |
| [[LB_实验室检查]] | 肌钙蛋白、BNP/NT-proBNP 等实验室指标仅在 `LB`。 |
| [[PR_操作与程序]] | 超声/造影/导管操作过程在 `PR`，结果在 `CV`；通过 `CVLNKID = PRLNKID` 或 [[RELREC_记录关系]] 关联，且检查日期/方法一致。 |
| [[MI_显微镜发现]] | 心脏/血管组织切片镜检发现归 `MI`，影像/功能发现归 `CV`。 |
| [[DI_器械标识]] | 支架/瓣膜/起搏器型号或超声仪标识在 `DI`，如需关联可追加 `SPDEVID`。 |
| [[SUPP_补充限定]] | `SUPPCV` 的 `RDOMAIN='CV'`、`IDVAR='CVSEQ'`、`IDVARVAL` 必须精确匹配 `CV.CVSEQ`。 |
| [[SV_受试者访视]] / [[TV_试验访视]] | `VISITNUM`/`VISIT` 应与 `SV`/`TV` 一致（计划外访视按规则编号）。 |

---

## 9. 常见错误清单、Pinnacle 21 提示与 cSDRG 模板

| P21 检查（FDA 2508.1）与项目核查 | 典型原因 | 解决方式 / cSDRG 解释话术 |
|---|---|---|
| 主键唯一性与受试者引用检查点（主键重复 / 孤儿受试者；具体规则号以目标 P21 规则库为准） | ① 同一 `USUBJID+VISITNUM+CVTESTCD` 下有多个 `CVLOC` 却未填 `CVLOC` 或误判重复；② 漏交筛败者 `DM` | ① 补全 `CVLOC`/`CVLAT` 并说明 Natural Key 含 `CVLOC`；② 补齐 `DM`。 |
| `CT2002`（可扩展码表术语检查：`CVTESTCD`/`CVTEST` 不在 CT；具体规则号与级别以目标 P21 规则库为准） | 自造 `EF`、`VALVE` 或擅自增删句点（如 `Cross-sec Diameter` vs `Cross-sec. Diameter`） | 逐字对齐 `(CVTESTCD)`/`(CVTEST)`；确属可扩展码表新增项则在 Define 与 cSDRG 声明。 |
| 把 `EG`/`VS`/`LB` 指标放进 `CV` | 把心电图左室肥厚、血压、BNP 塞入 `CV` | 按“电/床/血/影/操”五分法迁移至对应域。 |
| `CVSTAT="NOT DONE"` 但结果非空 | 状态与结果未互斥，或图像质量不合格直接删行 | 未做时清空 `CVORRES`/`CVSTRESC`/`CVSTRESN`，填 `CVSTAT="NOT DONE"`，仅在明确采到原因时填 `CVREASND`。 |
| 定性结果误填 `CVSTRESN` / 漏填 `CVSTRESC` | 把 `Y`/`N` 留空标准列，或产生数值转换警告 | 所有有效结果必有 `CVSTRESC`；仅纯数值结果填 `CVSTRESN`/`CVSTRESU`。 |
| 对照 IG 规范表人工复核变量标签，列顺序另查 | 沿用通用表 Label（如把 `CVDTC` 写成 `Date/Time of Collection` 或把 `CVLNKGRP` 写成 `Link Group ID`） | 严格对照第 3 节与 CSV 修正为 `Date/Time of Test`、`Link Group`。 |
| `CVEVALID` 有值但 `CVEVAL` 空 | 仅填 `RADIOLOGIST1` 未填角色 `RADIOLOGIST` | `CVEVAL` 与 `CVEVALID` 必须成对出现。 |
| `CVDY` 出现 `0` / 日期非 ISO 8601 | 公式漏加 `(_cvdt >= _rfdt)`，或将日期写成 `2024/02/20` | 按 ISO 8601 格式化；无第 0 天。 |

> **cSDRG 常用说明模板（MO 退役与 Natural Key）**：
> *"Per SDTMIG v3.4 Section 6.3.6, the Morphology (MO) domain has been decommissioned; all cardiovascular morphological and physiological findings are represented in the CV domain. Because multiple anatomical locations are evaluated per visit, the natural key for CV is defined as `STUDYID, USUBJID, VISITNUM, CVTESTCD, CVLOC, CVLAT, CVMETHOD, CVTPTREF, CVTPTNUM`."*

> 此例包含同访视多时点。项目自然键按实际记录粒度验证唯一性，并与 Define-XML 一致。

---

## 10. SDTMIG v3.4 vs v3.3 差异清单

| 变更项 | SDTMIG v3.3 | SDTMIG v3.4 | Spec 升级动作 |
|---|---|---|---|
| **MO 域退役整合** | `MO` 与 `CV` 并存，形态学可放 `MO` 或 `CV` | **`MO` 正式退役**（Section 6.3.6, p.285）；心血管形态学与生理学发现统一归 `CV` | 将原 `MO` 心血管形态学记录迁入 `CV`，不再提交 `mo.xpt`。 |
| **域独立版本号** | 规范表标题标注 `Version 1.0` | **移除域独立版本号**（Appendix E, p.453） | 删除 Spec / 文档中过时的 `Domain Version 1.0` 声明。 |
| **ISO 8601 格式粒度** | 笼统写 `ISO 8601` | 细化为 `ISO 8601 datetime or interval` / `ISO 8601 duration` | 同步更新 Variables 表 Format 列与 Define-XML。 |
| **标准变量数与 Core** | 42 个 | **42 个延续**（`CVLOBXFL=Exp`、`CVDY=Perm`、`CVLOC=Perm`） | 复核 `CVLOBXFL` 必填、`CVDY` 可选口径。 |
| **TS 版本声明** | `SDTIGVER=3.3`、`SDTMVER=1.7` | `SDTIGVER=3.4`、`SDTMVER=2.0` | 同步升级 `TS` 与 CT 版本包。 |

---

## 11. 原文页码速查（`SDTMIG_v3.4.pdf`）

| 内容 | PDF 页码 |
|---|---|
| Section 3.2.1 Dataset-level Metadata（`CV` 官方 Keys） | 18 |
| Section 6.3.6 Morphology (`MO`) Decommissioning Update | 285 |
| Section 6.3.7.1 Generic Morphology/Physiology Specification | 285–286 |
| Section 6.3.7.2 `CV` Description & 42-Variable Specification | 286–288 |
| `CV` Assumptions 1–2 | 288 |
| `CV` Example 1（主动脉瘤/夹层/Stanford 分型） & Example 2（主动脉瓣结构与径线） | 289 |
| Appendix E Revision History（通用变更 / 移除域版本号 / `MO` 退役） | 452–453 |

---

## 12. 进阶自测题（7 题，点击展开答案）

> [!question]- 题 1：超声心动图测得的左室射血分数（LVEF）和室间隔厚度、12 导联心电图的 QTc 间期、袖带血压分别进哪个域？
> LVEF 与室间隔厚度进 **`CV`**（影像形态/生理发现）；QTc 间期进 **[[EG_心电图检查]]**（电生理）；袖带血压进 **[[VS_生命体征]]**（床旁生命体征）。

> [!question]- 题 2：在 SDTMIG v3.4 中，如果主动脉瘤的形态学影像结果原本放在 `MO` 域，现在应该怎么提交？
> **`MO` 在 SDTMIG v3.4 已正式退役（Section 6.3.6）**，不可再提交 `mo.xpt`。所有心血管形态学与生理学发现统一归入 **`CV`**。

> [!question]- 题 3：`CV` 专表中 `CVDY` 和 `CVLOBXFL` 的 Core 属性分别是什么？和 Section 6.3.7.1 通用表一样吗？
> **`CVDY` 是 `Perm`**（与通用表标注的 `--DY = Exp` 不同！），**`CVLOBXFL` 是 `Exp`**（与通用表一致；但注意 `NV` 域的 `NVLOBXFL` 是 `Perm`）。

> [!question]- 题 4：`CV` 专表中的 `CVLOC` Core 是 `Perm` 还是 `Exp`？如果同一访视评估了胸主动脉、肾上、肾下主动脉的 `ANEURIND`，能省略阴性行或只填 `AORTA` 吗？
> `CVLOC` 的 Core 是 **`Perm`**（注意 `MKLOC` 才是 `Exp`）。**不能省略阴性行，也不能笼统填 `AORTA`**——`ANEURIND="N"` 代表“已评估且无动脉瘤”，必须按 `THORACIC AORTA`、`SUPRARENAL AORTA`、`INFRARENAL AORTA` 逐条记录。

> [!question]- 题 5：心血管诊断性造影操作中记录的“造影剂用量”和“手术持续时间”应该放在 `CV` 里吗？
> **不应该**（Assumption 1）。`CV` 只装检查的结果/发现；操作执行过程（造影剂、时长、设备、并发症）应放 **[[PR_操作与程序]]**，用 `CVLNKID`/`PRLNKID` 或 [[RELREC_记录关系]] 关联。

> [!question]- 题 6：`CV` 有 `CVPOS` 还是 `FOCID`？`CVDTC` 和 `CVLNKGRP` 的官方英文 Variable Label 分别是什么？
> `CV` 有 **`CVPOS`**（无 `FOCID`；`NV` 恰恰相反）。`CVDTC` 的 Label 是 **`Date/Time of Test`**（不是 `Collection`）；`CVLNKGRP` 的 Label 是 **`Link Group`**（无 `ID` 后缀）。

> [!question]- 题 7：`CV` Example 2 中 `MNDIAMVS` 的 `CVTEST` 为什么和 `MNDIAEVS` 的写法略有不同？制定映射规则时要注意什么？
> IG 原文及官方 CT 中，`MNDIAEVS` 的 `CVTEST` 是 `Minor Axis Cross-sec Diameter, EVS`（**无句点**），而 `MNDIAMVS` 是 `Minor Axis Cross-sec. Diameter, MVS`（**`Cross-sec.` 带句点**）。映射时必须逐字以官方 CT 包为准，不可手工“统一格式”。

---

## 相关笔记

- [[00_SDTM教程总索引]]
- [[MO_形态学]]（v3.4 已退役）
- [[MK_肌肉骨骼系统发现]] ｜ [[NV_神经系统发现]]
- [[EG_心电图检查]] ｜ [[VS_生命体征]] ｜ [[LB_实验室检查]] ｜ [[MI_显微镜发现]]
- [[PR_操作与程序]] ｜ [[PE_体格检查]] ｜ [[DI_器械标识]]
- [[DM_人口学]] ｜ [[SV_受试者访视]] ｜ [[TV_试验访视]]
- [[SUPP_补充限定]] ｜ [[RELREC_记录关系]]
- [[CT_VS_EG_PE_体征心电体格]] ｜ [[CT_通用_基础受控术语]]
- [[09_DefineXML与Pinnacle21]] ｜ [[10_版本差异_v3.3与v3.4]]
