---
title: VS 生命体征（Vital Signs）
tags:
  - SDTM
  - SDTMIG34
  - 发现类
  - VS
  - Spec参考
category: 发现类域
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
related:
  - "[[00_SDTM教程总索引]]"
  - "[[CT_VS_EG_PE_体征心电体格]]"
  - "[[DM_人口学]]"
  - "[[EG_心电图检查]]"
  - "[[PE_体格检查]]"
  - "[[LB_实验室检查]]"
  - "[[SV_受试者访视]]"
  - "[[EX_暴露]]"
  - "[[SUPP_补充限定]]"
created: 2026-12-06
updated: 2026-12-20
---

# VS 生命体征（Vital Signs）

> 域规范表 [IG 第 358 页](../../SDTMIG_v3.4.pdf#page=358) 至 [IG 第 360 页](../../SDTMIG_v3.4.pdf#page=360) · [来源索引](../../SDTMIG_v3.4_来源索引.md) · [变量与数据集出处](../../SDTMIG_v3.4_来源文件/变量逐行出处.md) · [规则及行号](../../SDTMIG_v3.4_来源文件/校验规则出处.md)
> 页码对应 IG 原表。中文释义、来源候选项、长度和项目示例包含教学补充。

> [!summary] 定位：写 VS Spec 的单点参考手册（无需再翻 IG 3.4）
> - VS 装的是**每次访视床旁量出的基本生理数字**（血压、脉搏、心率、体温、呼吸、血氧、身高、体重、BMI、BSA 等）：**纵向竖表，收缩压与舒张压必须拆成两行**，绝不能写成 `120/80`。
> - 本文档完整收录 **SDTMIG v3.4 Section 6.3.13（PDF 第 358–361 页）** 全部元数据、**38 个标准变量逐字规范**（含 `VSTOX`/`VSTOXGR`/`VSCLSIG` 与 4 个允许追加变量）、**4 条 Assumptions**、**官方案例 Example 1（全 13 行）**、**Spec 要点与 P21/cSDRG 核查对照**。
> - 配套受控术语库：[[CT_VS_EG_PE_体征心电体格]]（`VSTESTCD`/`VSTEST`/`VSRESU`/`POSITION`/`LOC`/`LAT`）。
> - Excel 可直接导入的 Spec 模板：[VS_Variables_IG34.csv](../11_Spec模板库/VS_Variables_IG34.csv)（38 标准变量 + 4 允许追加）｜ [VS_EG_PE_CodeLists_IG34.csv](../11_Spec模板库/VS_EG_PE_CodeLists_IG34.csv)。

分类：发现类域 ｜ 总索引：[[00_SDTM教程总索引]] ｜ 配套码表：[[CT_VS_EG_PE_体征心电体格]] ｜ 相关：[[DM_人口学]]、[[EG_心电图检查]]、[[PE_体格检查]]、[[LB_实验室检查]]、[[SUPP_补充限定]]

---

## 1. 用途与域边界（放什么 / 不放什么）

VS 属于 **Findings（发现类）** 域，定义：*包含血压、体温、呼吸、体表面积、体质指数、身高、体重等测量在内的发现类数据*。

| ✅ 放 VS | ❌ 不放 VS（应放哪里） |
|---|---|
| 收缩压（`SYSBP`）、舒张压（`DIABP`）、平均动脉压（`MAP`）、脉压差（`PULSEPR`） | 年龄、性别、种族、族裔 → [[DM_人口学]]（DM 无身高/体重列） |
| 脉搏（`PULSE`）、床旁心率（`HR`）、呼吸频率（`RESP`）、体温（`TEMP`） | 12 导联心电图自动测得的心率（`EGHRMN`）与间期 → [[EG_心电图检查]] |
| 血氧饱和度（`OXYSAT`）、氧流量（`O2FLOW`） | 血常规、生化、血糖、心肌标志物等样本化验 → [[LB_实验室检查]] |
| 身高（`HEIGHT`）、身长（`BODLNGTH`）、体重（`WEIGHT`）、BMI（`BMI`）、BSA（`BSA`）、腰/臀/头围 | 医生查体的系统性宏观正常/异常发现 → [[PE_体格检查]] |
| 卧/坐/立位体位性血压（用 `VSPOS` 区分） | 吸烟史、饮酒史等物质使用记录 → [[SU_物质使用]]（婚姻状况、教育程度等特征 → [[SC_受试者特征]]） |
| 生命体征毒性与分级（`VSTOX`/`VSTOXGR`）、临床意义（`VSCLSIG`） | 基线变化值、均值汇总等分析派生量 → ADaM `ADVS` |

> [!tip] 为什么绝不能把 `120/80` 写进一行？
> SDTM 是**竖表**：`VSTESTCD` 每行只能放一个测试项。收缩压（`SYSBP`）和舒张压（`DIABP`）是两项独立测量，必须拆为两条记录，靠相同的 `USUBJID + VSDTC + VSTPT/VSTPTNUM + VSPOS + VSLOC + VSLAT`（可选加 `VSGRPID`）配成一对。

---

## 2. 数据集级元数据与物理结构（Datasets Spec 直接抄）

| 元数据属性 | 标准取值 | 备注 |
|---|---|---|
| Dataset Name | `VS` | 域缩写大写 |
| Filename | `vs.xpt` | SAS Transport V5 小写 |
| Dataset Label | `Vital Signs` | ≤40 字符 |
| Class | `FINDINGS` | 发现类 |
| Structure | `One record per vital sign measurement per time point per visit per subject` | 每受试者 × 每访视 × 每时点 × 每测量项一行 |
| Purpose | `Tabulation` | 制表数据集 |
| Repeating | `Yes` | 同一受试者多行 |
| IsReferenceData | `No` | 受试者级数据 |
| Primary Keys | `STUDYID, USUBJID, VSTESTCD, VISITNUM, VSTPTREF, VSTPTNUM` | 如有不同体位/部位/重复，实践排序须再加 `VSPOS`/`VSLOC`/`VSLAT`/`VSDTC`/`VSSEQ` |
| 配套数据集 | `SUPPVS`（`suppvs.xpt`） | 有非标补充字段时生成 |
| 标准变量总数 | **38 个** | **Req 6 / Exp 8 / Perm 24**；**Char 31 / Num 7**（`VSSEQ, VSSTRESN, VISITNUM, VISITDY, TAETORD, VSDY, VSTPTNUM`） |

> [!important] `VSALL` 是 `VSTESTCD` 的取值，不要在 `vs.xpt` 新建同名列
> 若明确记录某次访视的生命体征全部未测，可逐项建未做记录，也可提交一行 `VSTESTCD="VSALL"`、`VSTEST="Vital Signs"`、`VSSTAT="NOT DONE"`，结果留空。仅在采到原因时填 `VSREASND`。普通空白不能据此补行。见 §4.5.1.2 第 52 页和 §4.5.1.3 Example 3 第 7 行（第 54 页）。

---

## 3. 38 个标准变量全量规范表（Variables Spec 直接抄）

> Excel 直接复制粘贴：[VS_Variables_IG34.csv](../11_Spec模板库/VS_Variables_IG34.csv)（UTF-8 with BOM，含 38 标准变量 + 4 允许追加变量）。

### 3.1 官方物理顺序 38 标准变量逐字规范表

| # | Variable Name | 官方 Variable Label | Type | CT / Codelist / Format¹ | Role | Core | Spec 常用 Origin | 中文释义与 CDISC Notes 核实细则 |
|---:|---|---|---|---|---|---|---|---|
| 1 | `STUDYID` | Study Identifier | Char | — | Identifier | **Req** | Protocol | 研究唯一编号；全库一致。 [IG 第 358 页](../../SDTMIG_v3.4.pdf#page=358) |
| 2 | `DOMAIN` | Domain Abbreviation | Char | `VS` | Identifier | **Req** | Assigned | 固定填 `"VS"`。 [IG 第 358 页](../../SDTMIG_v3.4.pdf#page=358) |
| 3 | `USUBJID` | Unique Subject Identifier | Char | — | Identifier | **Req** | Derived | 全局唯一受试者编号；须与 [[DM_人口学]] 一致。 [IG 第 358 页](../../SDTMIG_v3.4.pdf#page=358) |
| 4 | `VSSEQ` | Sequence Number | **Num** | — | Identifier | **Req** | Derived | 受试者内唯一序号，任意有效数字。 [IG 第 358 页](../../SDTMIG_v3.4.pdf#page=358) |
| 5 | `VSGRPID` | Group ID | Char | — | Identifier | Perm | Derived / Assigned | 将同一受试者内相关记录串成一组（如同时点血压+脉搏）。 [IG 第 358 页](../../SDTMIG_v3.4.pdf#page=358) |
| 6 | `VSSPID` | Sponsor-Defined Identifier | Char | — | Identifier | Perm | CRF / Assigned | 申办方自定义参考号，如 CRF 行号。 [IG 第 358 页](../../SDTMIG_v3.4.pdf#page=358) |
| 7 | `VSTESTCD` | Vital Signs Test Short Name | Char | `(VSTESTCD)` | **Topic** | **Req** | Assigned / CRF | 短名（≤8 字符，不可数字开头，仅字母/数字/下划线）；`C66741`。 [IG 第 358 页](../../SDTMIG_v3.4.pdf#page=358) |
| 8 | `VSTEST` | Vital Signs Test Name | Char | `(VSTEST)` | Synonym Qualifier | **Req** | Assigned / CRF | 全名（≤40 字符），与 `VSTESTCD` 一一对应；`C67153`。 [IG 第 358 页](../../SDTMIG_v3.4.pdf#page=358) |
| 9 | `VSCAT` | Category for Vital Signs | Char | `*` | Grouping Qualifier | Perm | Assigned / CRF | 生命体征记录大类。 [IG 第 358 页](../../SDTMIG_v3.4.pdf#page=358) |
| 10 | `VSSCAT` | Subcategory for Vital Signs | Char | `*` | Grouping Qualifier | Perm | Assigned / CRF | 对 `VSCAT` 的进一步细分。 [IG 第 359 页](../../SDTMIG_v3.4.pdf#page=359) |
| 11 | `VSPOS` | Vital Signs Position of Subject | Char | `(POSITION)` | Record Qualifier | Perm | CRF | 体位（`C71148`）：`SUPINE`/`STANDING`/`SITTING` 等。 [IG 第 359 页](../../SDTMIG_v3.4.pdf#page=359) |
| 12 | `VSORRES` | Result or Finding in Original Units | Char | — | Result Qualifier | Exp | CRF | 原始采集结果（字符型），保留原始精度与单位。 [IG 第 359 页](../../SDTMIG_v3.4.pdf#page=359) |
| 13 | `VSORRESU` | Original Units | Char | `(VSRESU)` | Variable Qualifier | Exp | CRF | 原始单位（`C66770`）；如 `in`、`LB`、`beats/min`、`F`。 [IG 第 359 页](../../SDTMIG_v3.4.pdf#page=359) |
| 14 | `VSSTRESC` | Character Result/Finding in Std Format | Char | — | Result Qualifier | Exp | Derived / CRF | 标准格式/单位的字符结果（所有发现均存此列；定性词统一如 `NEGATIVE`）。 [IG 第 359 页](../../SDTMIG_v3.4.pdf#page=359) |
| 15 | `VSSTRESN` | Numeric Result/Finding in Standard Units | **Num** | — | Result Qualifier | Exp | Derived | 数值型结果的标准单位数值版（从 `VSSTRESC` 转换）。 [IG 第 359 页](../../SDTMIG_v3.4.pdf#page=359) |
| 16 | `VSSTRESU` | Standard Units | Char | `(VSRESU)` | Variable Qualifier | Exp | Derived / Assigned | 标准单位（`C66770`）；供 `VSSTRESC`/`VSSTRESN` 共用。 [IG 第 359 页](../../SDTMIG_v3.4.pdf#page=359) |
| 17 | `VSSTAT` | Completion Status | Char | `(ND)` | Record Qualifier | Perm | CRF | 仅填 `NOT DONE` 或空。`VSORRES` 非空时必空。 [IG 第 359 页](../../SDTMIG_v3.4.pdf#page=359) |
| 18 | `VSREASND` | Reason Not Performed | Char | — | Record Qualifier | Perm | CRF | 未测量原因，与 `VSSTAT = NOT DONE` 配套。 [IG 第 359 页](../../SDTMIG_v3.4.pdf#page=359) |
| 19 | `VSLOC` | Location of Vital Signs Measurement | Char | `(LOC)` | Record Qualifier | Perm | CRF | 测量部位（`C74456`）；如血压填 `ARM`、舌下体温 `SUBLINGUAL REGION`。 [IG 第 359 页](../../SDTMIG_v3.4.pdf#page=359) |
| 20 | `VSLAT` | Laterality | Char | `(LAT)` | **Record Qualifier** | Perm | CRF | 偏侧性（`C99073`）：`RIGHT`/`LEFT`/`BILATERAL`。*注：PDF p.359 原印 `Result Qualifier`，已按 CDISC 官方 Errata 更正为 `Record Qualifier`（与 `PE.PELAT` 仍为 `Variable Qualifier` 不同）。* [IG 第 359 页](../../SDTMIG_v3.4.pdf#page=359) [勘误阅读版第 2 页](../../SDTMIG_v3.4_官方勘误.pdf#page=2) |
| 21 | `VSLOBXFL` | Last Observation Before Exposure Flag | Char | `(NY)` | Record Qualifier | Exp | Derived | `RFXSTDTC` 前最后一条非缺失结果标 `Y`，其余空。 [IG 第 359 页](../../SDTMIG_v3.4.pdf#page=359) |
| 22 | `VSBLFL` | Baseline Flag | Char | `(NY)` | Record Qualifier | Perm | Derived | 向后兼容保留（`Y`/空）；权威分析基线在 ADaM。 [IG 第 359 页](../../SDTMIG_v3.4.pdf#page=359) |
| 23 | `VSDRVFL` | Derived Flag | Char | `(NY)` | Record Qualifier | Perm | Derived | 派生记录标 `Y`（均值、BMI/BSA 等）；此时 `VSORRES` 可空，派生值放 `VSSTRESC`/`VSSTRESN`。 [IG 第 359 页](../../SDTMIG_v3.4.pdf#page=359) |
| 24 | `VSTOX` | Toxicity | Char | `*` | **Variable Qualifier** | Perm | CRF / Assigned | 由 `VSTOXGR` 量化的毒性描述。须在 Define-XML 用 external codelist 声明量表名称与版本。 [IG 第 359 页](../../SDTMIG_v3.4.pdf#page=359) |
| 25 | `VSTOXGR` | Standard Toxicity Grade | Char | `*` | Record Qualifier | Perm | CRF / Derived | 标准毒性分级（如 NCI CTCAE）。**数值量表只填数字（如 `"2"`，勿填 `"Grade 2"`）**；须在 Define-XML 声明量表与版本。 [IG 第 359 页](../../SDTMIG_v3.4.pdf#page=359) |
| 26 | `VSCLSIG` | Clinically Significant, Collected | Char | `(NY)` | Record Qualifier | Perm | CRF | 采集到的临床意义判断（`Y`/`N`/空），详见 **Section 4.5.5**；区分于正常范围异常与毒性分级。 [IG 第 359 页](../../SDTMIG_v3.4.pdf#page=359) |
| 27 | `VISITNUM` | Visit Number | **Num** | — | Timing | Exp | Assigned / CRF | 访视数值编号，用于排序，计划访视与 [[TV_试验访视]] 对齐，非计划访视按研究约定编号并与 [[SV_受试者访视]] 核对。见 [IG 3.4 第 42 页](../../SDTMIG_v3.4_来源文件/CDISC_登录下载/SDTMIG_v3.4-FINAL_2022-07-21.pdf#page=42)、[IG 3.4 第 87 页](../../SDTMIG_v3.4_来源文件/CDISC_登录下载/SDTMIG_v3.4-FINAL_2022-07-21.pdf#page=87)。 [IG 第 359 页](../../SDTMIG_v3.4.pdf#page=359) |
| 28 | `VISIT` | Visit Name | Char | — | Timing | Perm | Assigned / CRF | 方案定义的访视名称。 [IG 第 359 页](../../SDTMIG_v3.4.pdf#page=359) |
| 29 | `VISITDY` | Planned Study Day of Visit | **Num** | — | Timing | Perm | Assigned | 基于 `DM.RFSTDTC` 的计划访视日（整数）。 [IG 第 359 页](../../SDTMIG_v3.4.pdf#page=359) |
| 30 | `TAETORD` | Planned Order of Element within Arm | **Num** | — | Timing | Perm | Derived | 测量所属元素在臂内的计划顺序。 [IG 第 359 页](../../SDTMIG_v3.4.pdf#page=359) |
| 31 | `EPOCH` | Epoch | Char | `(EPOCH)` | Timing | Perm | Derived | 试验阶段（`C99079`）：`SCREENING`/`TREATMENT`/`FOLLOW-UP` 等。 [IG 第 359 页](../../SDTMIG_v3.4.pdf#page=359) |
| 32 | `VSDTC` | Date/Time of Measurements | Char | `ISO 8601 datetime or interval` | Timing | Exp | CRF | 实际测量日期时间（ISO 8601）；仅有日期时不补 `T00:00`。 [IG 第 359 页](../../SDTMIG_v3.4.pdf#page=359) |
| 33 | `VSDY` | Study Day of Vital Signs | **Num** | — | Timing | Perm | Derived | 研究日（整数，无第 0 天，基于 `DM.RFSTDTC`）。 [IG 第 359 页](../../SDTMIG_v3.4.pdf#page=359) |
| 34 | `VSTPT` | Planned Time Point Name | Char | — | Timing | Perm | Assigned / CRF | 计划时点名，如 `START`、`5 MIN POST`。 [IG 第 359 页](../../SDTMIG_v3.4.pdf#page=359) |
| 35 | `VSTPTNUM` | Planned Time Point Number | **Num** | — | Timing | Perm | Assigned | `VSTPT` 的数值排序版。 [IG 第 360 页](../../SDTMIG_v3.4.pdf#page=360) |
| 36 | `VSELTM` | Planned Elapsed Time from Time Point Ref | Char | `ISO 8601 duration` | Timing | Perm | Assigned | 相对 `VSTPTREF` 的计划经过**时长**（如 `-PT15M`、`PT8H`），不是钟表时刻。 [IG 第 360 页](../../SDTMIG_v3.4.pdf#page=360) |
| 37 | `VSTPTREF` | Time Point Reference | Char | — | Timing | Perm | Assigned | 参考点名称，如 `PREVIOUS DOSE`、`PREVIOUS MEAL`。 [IG 第 360 页](../../SDTMIG_v3.4.pdf#page=360) |
| 38 | `VSRFTDTC` | Date/Time of Reference Time Point | Char | `ISO 8601 datetime or interval` | Timing | Perm | CRF / Derived | `VSTPTREF` 的实际日期时间（ISO 8601）。 [IG 第 360 页](../../SDTMIG_v3.4.pdf#page=360) |

> ¹ 表注：`*` 表示可能受控术语约束；括号 `(CODELIST)` 表示直接绑定 CDISC/NCI 代码表。注意：**VS 结果五件套 `VSORRES`/`VSORRESU`/`VSSTRESC`/`VSSTRESN`/`VSSTRESU` 全都是 `Exp`**（不像 EG 只有 `EGORRES`/`EGSTRESC` 是 `Exp`）。

### 3.2 允许追加的 4 个非核心变量（Assumptions 1–2）

| 允许追加变量 | Label | Type | Role | 插入位置与说明 |
|---|---|---|---|---|
| `VSORNRLO` | Reference Range Lower Limit in Orig Unit | Char | Variable Qualifier | **`VSORRESU` 之后、`VSORNRHI`/`VSSTRESC` 之前**；原始单位正常下限 |
| `VSORNRHI` | Reference Range Upper Limit in Orig Unit | Char | Variable Qualifier | **`VSORNRLO` 之后、`VSSTRESC` 之前**；原始单位正常上限 |
| `VSNRIND` | Reference Range Indicator | Char | Variable Qualifier | `VSSTRESU` 之后（若与 `VSLOINC` 同用，置于 `VSLOINC` 之前）；`(NRIND)` 如 `HIGH`/`LOW`/`NORMAL` |
| `VSLOINC` | LOINC Code | Char | **Record Qualifier** | **`VSREASND` 之后、`VSLOC` 之前**（依 SDTM v2.0 根变量 `--LOINC`）；Define-XML 须声明词典名与版本 |

---

## 4. 受控术语（CT）要点与速查链接

VS 涉及的核心代码表已汇总至 [[CT_VS_EG_PE_体征心电体格]] 及 [VS_EG_PE_CodeLists_IG34.csv](../11_Spec模板库/VS_EG_PE_CodeLists_IG34.csv)：

- **`(VSTESTCD)` `C66741` / `(VSTEST)` `C67153`**（Extensible = Yes）：`SYSBP`、`DIABP`、`MAP`、`PULSEPR`、`PULSE`、`HR`、`RESP`、`TEMP`、`OXYSAT`、`O2FLOW`、`HEIGHT`、`BODLNGTH`、`WEIGHT`、`BMI`、`BSA`、`HDCIRC`、`WSTCIR`、`HIPCIR`、`WAISTHIP`、`CHESTCIR`、`MUARMCIR`、`FRMSIZE`。
- **`(VSRESU)` `C66770`**（Extensible = Yes）：`mmHg`、`beats/min`、`breaths/min`、`C`、`F`、`kg`、`g`、`LB`（⚠️ 大写）、`cm`、`m`、`mm`、`in`、`kg/m2`、`m2`、`%`、`L/min`。
- **`(POSITION)` `C71148`**（Extensible = Yes）：`SUPINE`、`SITTING`、`STANDING`、`PRONE`、`SEMI-RECUMBENT`、`LEFT LATERAL DECUBITUS`。
- **`(LOC)` `C74456` / `(LAT)` `C99073` / `(ND)` `C66789` / `(NY)` `C66742` / `(EPOCH)` `C99079`**。

---

## 5. IG 3.4 官方 4 条 Assumptions 精讲（PDF p.360）

| 编号 | 核心规则与 Spec 落地要求 |
|---|---|
| **1** | **`VSLOINC`**：若使用 LOINC 字典映射生命体征检查项，可添加 Perm 变量 `VSLOINC`，并在 Define-XML 的 `ExternalCodeList` 中声明词典名称与版本。 |
| **2** | **参考范围、毒性与临床意义**：若有参考范围，可添加 `VSORNRLO`、`VSORNRHI`、`VSNRIND`；若有毒性分级，填 `VSTOX` 与 `VSTOXGR`；临床意义填 `VSCLSIG`（遵循 **Section 4.5.5**，强调记录的是**采集到的**临床意义判断，与正常范围异常指示 `VSNRIND` 独立）。 |
| **3** | **VS Codetable**：部分生命体征测试项与限定词代码表（体位、部位、单位）的推荐关联见 CDISC 官方 **VS codetable**（`https://www.cdisc.org/standards/terminology/controlled-terminology`）。 |
| **4** | **通用扩展与禁用建议**：可按需添加其他 Identifiers、Timing 或 Findings 通用限定词，但**一般不使用**：`--BODSYS`、`--XFN`、`--SPEC`、`--SPCCND`、`--FAST`。 |

> [!note] Section 4.5.5 关键提醒（`VSCLSIG` vs `VSNRIND`）
> **正常/异常（或超出参考范围 `HIGH`/`LOW`）** 与 **是否有临床意义（`VSCLSIG = Y/N`）** 是两个独立维度。例如收缩压 142 mmHg 可能 `VSNRIND = HIGH`，但研究者判断 `VSCLSIG = N`。

---

## 6. IG 3.4 官方案例 Example 1 全 13 行（PDF p.360–361）

演示 1 名受试者（`ABC-001-001`）在 `Baseline`（重复 2 次测量）和 `Visit 2`（含华氏→摄氏换算与未测记录）的完整数据。

| Row | VSSEQ | VSTESTCD | VSTEST | VSPOS | VSORRES | VSORRESU | VSSTRESC | VSSTRESN | VSSTRESU | VSSTAT | VSREASND | VSLOC | VSLAT | VSLOBXFL | VISITNUM | VISIT | VISITDY | VSDTC | VSDY | VSTPT | VSTPTNUM |
|---:|---:|---|---|---|---|---|---|---:|---|---|---|---|---|---|---:|---|---:|---|---:|---|---:|
| 1 | 1 | SYSBP | Systolic Blood Pressure | SITTING | 154 | mmHg | 154 | 154 | mmHg | | | ARM | LEFT | | 1 | Baseline | 1 | 1999-06-19T08:45 | 1 | BASELINE 1 | 1 |
| 2 | 2 | SYSBP | Systolic Blood Pressure | SITTING | 152 | mmHg | 152 | 152 | mmHg | | | ARM | LEFT | **Y** | 1 | Baseline | 1 | 1999-06-19T09:00 | 1 | BASELINE 2 | 2 |
| 3 | 3 | DIABP | Diastolic Blood Pressure | SITTING | 44 | mmHg | 44 | 44 | mmHg | | | ARM | LEFT | | 1 | Baseline | 1 | 1999-06-19T08:45 | 1 | BASELINE 1 | 1 |
| 4 | 4 | DIABP | Diastolic Blood Pressure | SITTING | 48 | mmHg | 48 | 48 | mmHg | | | ARM | LEFT | **Y** | 1 | Baseline | 1 | 1999-06-19T09:00 | 1 | BASELINE 2 | 2 |
| 5 | 5 | PULSE | Pulse Rate | SITTING | 72 | beats/min | 72 | 72 | beats/min | | | ARM | LEFT | **Y** | 1 | Baseline | 1 | 1999-06-19 | 1 | | |
| 6 | 6 | TEMP | Temperature | | 34.7 | C | 34.7 | 34.7 | C | | | SUBLINGUAL REGION | | | 1 | Baseline | 1 | 1999-06-19T08:45 | 1 | BASELINE 1 | 1 |
| 7 | 7 | TEMP | Temperature | | 36.2 | C | 36.2 | 36.2 | C | | | SUBLINGUAL REGION | | **Y** | 1 | Baseline | 1 | 1999-06-19T09:00 | 1 | BASELINE 2 | 2 |
| 8 | 8 | WEIGHT | Weight | STANDING | 90.5 | kg | 90.5 | 90.5 | kg | | | | | **Y** | 1 | Baseline | 1 | 1999-06-19 | 1 | | |
| 9 | 9 | HEIGHT | Height | STANDING | 157 | cm | 157 | 157 | cm | | | | | **Y** | 1 | Baseline | 1 | 1999-06-19 | 1 | | |
| 10 | 10 | SYSBP | Systolic Blood Pressure | SITTING | 95 | mmHg | 95 | 95 | mmHg | | | ARM | LEFT | | 2 | Visit 2 | 35 | 1999-07-21 | 33 | | |
| 11 | 11 | DIABP | Diastolic Blood Pressure | SITTING | 44 | mmHg | 44 | 44 | mmHg | | | ARM | LEFT | | 2 | Visit 2 | 35 | 1999-07-21 | 33 | | |
| 12 | 12 | TEMP | Temperature | | **97.16** | **F** | **36.2** | **36.2** | **C** | | | SUBLINGUAL REGION | | | 2 | Visit 2 | 35 | 1999-07-21 | 33 | | |
| 13 | 13 | WEIGHT | Weight | | | | | | | **NOT DONE** | **SUBJECT REFUSED** | | | | 2 | Visit 2 | 35 | 1999-07-21 | 33 | | |

**官方案例核心要点**：
- 行 1–4、6–7：同一访视测量 2 次时，用 `VSTPT`/`VSTPTNUM` 区分，**仅最后一条非缺失（行 2、4、7）标 `VSLOBXFL = Y`**。
- 行 12：体温原始采集 `97.16 F`，标准化为 `36.2 C`（`VSORRESU = F`、`VSSTRESU = C`）。
- 行 13：`WEIGHT` 未做，`VSSTAT = NOT DONE`、`VSREASND = SUBJECT REFUSED`，结果五件套全空且保留该行。

---

## 7. Spec 撰写要点

### 7.1 `VSLOBXFL` vs `VSBLFL` 对比

| 维度 | `VSLOBXFL` | `VSBLFL` |
|---|---|---|
| Core 属性 | **Exp**（VS 中必须存在列） | **Perm**（向后兼容保留） |
| 判定规则 | 严格机械规则：`VSDTC < RFXSTDTC`（或按项目时间比较至分钟）的**最后一条非缺失**记录标 `Y` | 申办方按方案自定义（可与 `VSLOBXFL` 不同） |
| 权威分析基线？ | 否（仅作操作性暴露前定位） | **否**（权威统计基线在 **ADaM `ADVS.ABLFL`**） |
| 分组粒度 | 至少按 `USUBJID + VSTESTCD`（卧立位血压须明确是否再按 `VSPOS` 区分并写入 Methods） | 必须与方案/SAP 保持一致 |

> [!tip] 毒性分级与临床意义填写规范
> - **`VSTOXGR`**：按 NCI CTCAE 等标准只填纯数字字符（如 `"1"`、`"2"`、`"3"`），**勿填 `"Grade 2"`**；并在 Define-XML 的 `ValueLevel` / `ExternalCodeList` 声明 CTCAE 版本。
> - **`VSCLSIG`**：仅取 `Y`、`N` 或空；仅表示采集到的临床意义判断，不代替 `VSNRIND`。

---

## 8. 跨表一致性勾稽矩阵

| 关联域 | 关键勾稽规则（QC 必查） |
|---|---|
| [[DM_人口学]] | `VS.USUBJID ⊆ DM.USUBJID`；`VSDY` 依赖 `DM.RFSTDTC`；`VSLOBXFL` 依赖 `DM.RFXSTDTC`。 |
| [[SV_受试者访视]] / [[TV_试验访视]] | `VISITNUM`/`VISIT` 与访视体系一致；非计划访视按项目规则编码。 |
| [[EX_暴露]] | `VSLOBXFL = Y` 的测量时间须严格早于最早 `EXSTDTC`（同日有时间时比较到分钟）。 |
| [[EG_心电图检查]] | `VS.PULSE`/`HR` 来自床旁生命体征，`EG.EGHRMN` 来自心电图设备，两者来源不同，**严禁互相复制填充**。 |
| [[PE_体格检查]] | 身高/体重/血压/体温/脉搏均在 VS，不应出现在 PE 的 `PETESTCD`。 |
| [[SUPP_补充限定]]（`SUPPVS`） | 临床意义 `VSCLSIG` 与毒性 `VSTOX`/`VSTOXGR` 已是 VS 标准变量，**不再放 `SUPPVS`**；其他非标备注（如测量设备型号）放 `SUPPVS`（`IDVAR = VSSEQ`）。 |
| ADaM `ADVS` | 统计用基线 `ABLFL`、较基线变化 `CHG`/`PCHG`、均值分析行均在 `ADVS` 派生。 |

---

## 9. 常见错误、Pinnacle 21 核查对照与 cSDRG 模板

| 检查点（编号与级别以目标 P21 规则库为准） | 触发原因 | 修复方式 / cSDRG 话术 |
|---|---|---|
| 血压写成 `154/84` 一行 | 违背竖表结构 | 必须拆为 `SYSBP` 与 `DIABP` 两行 |
| Exp 缺列或未按适用条件填值（`SD0057` 仅检查 Exp 缺列，行值另查） | 漏掉 `VSORRESU`/`VSSTRESC`/`VSSTRESN`/`VSSTRESU`/`VSLOBXFL` | VS 结果五件套与 `VSLOBXFL` 全为 `Exp`，列须存在且按规填值 |
| `CT2002`（可扩展码表单位检查；具体规则号与级别以目标 P21 规则库为准） | 体重磅写成 `lb`、脉率写 `bpm`、温度写 `°C` | 严格用 `C66770`：`LB`、`beats/min`、`C`、`F` |
| `VSSTAT = NOT DONE` 仍有结果 | 未做与结果互斥 | 确认未做时结果和单位留空。只有明确采到原因才填 `VSREASND`，没有采到时留空。 |
| `VSTOXGR` 填 `"Grade 2"` | 不符合 IG Notes | 数值分级仅填 `"2"`，Define-XML 声明外部量表及版本 |
| `VSLOBXFL` 出现多条 `Y` | 卧立位血压未按 `VSPOS` 明确分组 | 核对 Methods 分组键；每组暴露前仅最后一条标 `Y` |
| `VSDY` 出现 `0` 或部分日期强算 | 日期公式错 | 补 `(dt >= rfdt)`；部分日期留空 |
| `VSCLSIG` 仍放 `SUPPVS` | 沿用旧版做法 | 迁移至标准列 `VS.VSCLSIG`（仅允许 `Y`/`N`/空） |

**cSDRG 常见说明模板（多体位 `VSLOBXFL`）**：
> *"In VS, VSLOBXFL was derived as the last non-missing observation prior to DM.RFXSTDTC within each USUBJID, VSTESTCD, and VSPOS (for blood pressure and pulse measurements where multiple positions were collected)."*

---

## 10. SDTMIG v3.4 vs v3.3 差异清单

| 变更项 | SDTMIG v3.3 | SDTMIG v3.4 | Spec 升级动作 |
|---|---|---|---|
| `VSTOX` / `VSTOXGR` / `VSCLSIG` | 原先本笔记旧版提示视为 v3.4 新增；实际上 v3.4 强调 **`--CLSIG` 为采集到的临床意义**（Appendix E Section 6.3 通用说明） | **38 个标准变量**含 `VSTOX`（Variable Qualifier）、`VSTOXGR`（Record Qualifier）、`VSCLSIG`（Record Qualifier，`(NY)`） | 确认 Spec 含此 3 列；`VSCLSIG` 从 `SUPPVS` 迁回标准列 |
| `VSLAT` Role | — | **`Record Qualifier`**（已按 SDTMIG v3.4 官方勘误由原表 `Result Qualifier` 更正；注意仍与 PE 的 `Variable Qualifier` 区分） | 按官方勘误更新 `Variables` 表 Role 列 |
| `VS Codetable` | — | Assumption 3 明确引用官方 **VS codetable** | 核对项目 CT 版本与 VS codetable |
| `ISO 8601` 描述 | `ISO 8601` | 细化为 **`ISO 8601 datetime or interval`** | 同步更新 Spec 格式列与 Define-XML |

项目级全库版本差异见 [[10_版本差异_v3.3与v3.4]]。

---

## 11. 原文页码速查（`SDTMIG_v3.4.pdf`）

| 内容 | PDF 页码 |
|---|---|
| `6.3.13 Vital Signs (VS)` 变量规范表（38 变量） | 358–360 |
| VS Assumptions 1–4（`VSLOINC`、参考范围/毒性/临床意义、VS codetable、禁用限定词） | 360 |
| VS Example 1（全 13 行：重复基线、`F→C` 换算、`NOT DONE`） | 360–361 |
| Section 4.5.5（Findings 临床意义 `--CLSIG` 通用规范） | 57 |
| Appendix E（Section 6.3 `--CLSIG` 升级说明） | 456 |

---

## 12. 进阶自测题（8 题，点击展开答案）

> [!question]- 题 1：在 VS 中，`VSORRES`、`VSORRESU`、`VSSTRESC`、`VSSTRESN`、`VSSTRESU` 的 Core 属性分别是什么？
> **全部是 `Exp`！** 这与 EG（只有 `EGORRES`、`EGSTRESC` 为 `Exp`，其余 3 个为 `Perm`）不同。

> [!question]- 题 2：在 IG 3.4 的 VS 中，`VSLAT` 的 Role 是什么？它和 PE 中的 `PELAT` 一样吗？
> **不一样。** VS 的 `VSLAT` 已按 SDTMIG v3.4 官方勘误由原表 `Result Qualifier` 更正为 **`Record Qualifier`**，而 PE 的 `PELAT` 保留为 **`Variable Qualifier`**。写 Spec/Define-XML 时必须按域逐字核对。

> [!question]- 题 3：某受试者收缩压按 NCI CTCAE v5.0 评定为 2 级高血压，`VSTOX` 和 `VSTOXGR` 怎么填？
> `VSTOX = "HYPERTENSION"`（按外部量表术语），`VSTOXGR = "2"`（**只填纯数字字符，严禁写 `"Grade 2"`**），同时在 Define-XML 中声明所用外部量表名称与版本。

> [!question]- 题 4：`VSCLSIG` 与 `VSNRIND` 有什么区别？可以互相推导吗？
> **不可以。** `VSNRIND` 表示数值相对参考范围的高低（如 `HIGH`/`LOW`），`VSCLSIG` 表示研究者**采集到的**临床意义判断（`Y`/`N`/空），二者语义完全独立。

> [!question]- 题 5：体重原始单位为磅（199 磅），`VSORRESU` 应填 `lb` 还是 `LB`？标准结果怎么填？
> 必须填**大写 `LB`**（`C66770` 官方提交值）。标准化为 `VSSTRESN = 90.3`、`VSSTRESC = "90.3"`、`VSSTRESU = "kg"`。

> [!question]- 题 6：为什么不能把收缩压 154、舒张压 84 合并写成 `VSORRES = "154/84"`？
> 因为 SDTM 是竖表，`VSTESTCD` 一行只能装一个测量项。必须拆成 `SYSBP` 与 `DIABP` 两行，靠相同的 `USUBJID`、`VSDTC`、`VSPOS`、`VSLOC`、`VSLAT`、`VSTPT`/`VSTPTNUM` 配对。

> [!question]- 题 7：由身高和体重公式计算得到的 `BMI` 写入 VS 时，`VSDRVFL` 和 `VSORRES` 怎么处理？
> `VSDRVFL = "Y"`；`VSORRES` **可以为空**，计算值写入 `VSSTRESC` 与 `VSSTRESN`，单位 `kg/m2`，并在 Define-XML 中注明计算公式。

> [!question]- 题 8：某访视受试者拒绝测量体重，应该直接删除这行，还是保留？
> 若明确记录受试者拒测体重，保留该行，结果与单位留空，填 `VSSTAT="NOT DONE"` 和 `VSREASND="SUBJECT REFUSED"`。若只确认未测，未收集原因，则 `VSREASND` 留空。

---

## 相关笔记

- [[CT_VS_EG_PE_体征心电体格]]（配套码表）
- [[00_SDTM教程总索引]]
- [[DM_人口学]]
- [[EG_心电图检查]]
- [[PE_体格检查]]
- [[LB_实验室检查]]
- [[SV_受试者访视]]
- [[EX_暴露]]
- [[SUPP_补充限定]]
- [[09_DefineXML与Pinnacle21]]
- [[10_版本差异_v3.3与v3.4]]
