---
title: HO 医疗接触（Healthcare Encounters）
tags:
  - SDTM
  - SDTMIG34
  - 事件类
  - HO
  - Spec参考
category: 事件类域
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
related:
  - "[[00_SDTM教程总索引]]"
  - "[[AE_不良事件]]"
  - "[[DS_处置]]"
  - "[[MH_病史]]"
  - "[[PR_操作与程序]]"
  - "[[CM_合并用药]]"
  - "[[DM_人口学]]"
  - "[[SUPP_补充限定]]"
  - "[[RELREC_记录关系]]"
  - "[[09_DefineXML与Pinnacle21]]"
  - "[[10_版本差异_v3.3与v3.4]]"
created: 2026-12-06
updated: 2026-12-20
---

# HO 医疗接触（Healthcare Encounters）

> [!summary] 定位：写 HO Spec 的单点参考手册（无需再翻 IG 3.4）
> - HO 记录受试者的**住院与门诊医疗接触本身**（医院、ICU、护理院、康复机构、门诊手术、急诊、心导管室等），**一次接触一行**；`HOTERM` 通常写**地点/场所**（如 `HOSPITAL`），原因放 **`SUPPHO`**（`HOINDC`/`HOREAS`）或 `AE`/`MH`。
> - 本文档完整收录 **SDTMIG v3.4 Section 6.2.5（PDF 第 167–171 页）** 及 **Appendix E（p.456）** 的全部元数据、**28 个标准变量逐字规范**、**5 条 Assumptions**（突出 **v3.4 修正引用 Events qualifiers 而非 Findings qualifiers**）、**2 个官方 Examples（含完整 `SUPPHO` 表）**、**与 `AE`（`AESHOSP='Y'`）的 `RELREC` 关联实战及 P21/cSDRG 对照**。
> - Excel 可直接复制粘贴的 Spec 模板：[HO_Variables_IG34.csv](../11_Spec模板库/HO_Variables_IG34.csv)（28 标准变量 + 1 Notes 引用变量 `HOMODIFY`）。

分类：事件类域 ｜ 总索引：[[00_SDTM教程总索引]] ｜ 相关：[[AE_不良事件]]、[[DS_处置]]、[[MH_病史]]、[[PR_操作与程序]]、[[CM_合并用药]]、[[SUPP_补充限定]]、[[RELREC_记录关系]]

---

## 1. HO 定位与边界（放什么 / 不放什么）

HO（Healthcare Encounters，医疗接触）是 Events 类中专门支持住院统计与医疗资源使用（HCRU）分析的域，回答四个问题：
1. **接触了什么医疗场所**：`HOTERM`（如 `HOSPITAL`、`ICU`、`NURSING HOME`、`REHABILITATION FACILITY`）。
2. **属于哪类接触**：`HOCAT` / `HOSCAT`（如 `INITIAL HOSPITALIZATION`、`REPEAT HOSPITALIZATION`、`FOLLOW-UP CARE`）。
3. **何时入院/出院、持续多久**：`HOSTDTC`、`HOENDTC`、`HODUR`、`HOENRTPT`/`HOENTPT`。
4. **是否预先列出询问**：`HOPRESP`、`HOOCCUR`、`HOSTAT`、`HOREASND`。

| ✅ 放 HO | ❌ 不放 HO（应放哪里） |
|---|---|
| 住院（普通病房/ICU）、再次住院、转院/转科接触 | 导致住院的**医学原因/不良事件** → [[AE_不良事件]]（`AESHOSP = 'Y'`）或 [[MH_病史]] |
| 护理院、康复机构、专业护理机构（SNF）入住 | 接触的医学指征/非医学原因/机构名称 → **`SUPPHO`**（`HOINDC`/`HOREAS`/`HONAM`） |
| 急诊就诊、日间/门诊手术、门诊物理治疗、心导管室 | 住院期间进行的手术/操作 → [[PR_操作与程序]] |
| 医疗资源使用（HCRU）收集的计划外医疗接触 | 住院期间使用的药物 → [[CM_合并用药]] |
| 预指定清单询问“是否住过院”（`HOPRESP = 'Y'`） | 研究退出/完成/死亡等处置状态 → [[DS_处置]]；方案偏离 → [[DV_方案偏离]] |

**一次住院相关的全部信息分别放哪里？**

| 信息类型 | 归属位置 | 示例 |
|---|---|---|
| 接触地点/场所 | `HO.HOTERM` | `HOSPITAL`、`ICU`、`NURSING HOME`、`CARDIAC CATHETERIZATION LABORATORY` |
| 医学指征/原因 | **`SUPPHO`（`QNAM = HOINDC`）** | `CONGESTIVE HEART FAILURE`、`ATRIAL FIBRILLATION`、`STROKE` |
| 非医学原因（如体检/康复） | **`SUPPHO`（`QNAM = HOREAS`）** | `REHABILITATION`、`ANNUAL CHECKUP` |
| 医疗机构/提供者名称 | **`SUPPHO`（`QNAM = HONAM`）** | `GENERAL HOSPITAL`、`EMERSON HOSPITAL`、`ROOSEVELT HOSPITAL` |
| 入院 / 出院日期时间 | `HO.HOSTDTC` / `HO.HOENDTC` | `2024-03-10` / `2024-03-16`（ICU 可精确到时分） |
| 住院期间做的操作/用的药 | `PR` / `CM` | 冠脉造影、利尿剂 |
| 导致住院的 AE | `AE`（标记 `AESHOSP = 'Y'`） | 急性心衰、肺炎（与 `HO` 用 `RELREC` 关联） |

> [!tip] 零基础口诀：**HO 记“去了哪里”，不是“为什么去”**
> Assumption 2 明确规定：`HOTERM` 通常写地点/场所（如 **`HOSPITAL`**），而不要写 `"HOSPITALIZATION"`（住院动作）或 `"PNEUMONIA"`（疾病原因）。原因之所以不直接建列在 `HO`，是因为 `--INDC` 属于 **Interventions** 类变量、`--NAM` 属于 **Findings** 类变量，均不是 Events 域标准变量，必须通过 `SUPPHO` 表达（Assumption 3 & 4）。

---

## 2. 数据集级元数据与物理结构（Datasets Spec 直接抄）

### 2.1 `Datasets` 表标准元数据

| 元数据属性 | 标准取值 | 备注 |
|---|---|---|
| Dataset Name | `HO` | 域缩写大写 |
| Filename | `ho.xpt` | SAS Transport V5 文件名小写 |
| Dataset Label | `Healthcare Encounters` | ≤40 字符 |
| Class | `EVENTS` | 事件类域 |
| Structure | `One record per healthcare encounter per subject` | 每个受试者的每次医疗接触一行 |
| Purpose | `Tabulation` | 制表数据集 |
| Repeating | `Yes` | 同一受试者可有多条（如转科、再次住院） |
| IsReferenceData | `No` | 受试者级数据 |
| Primary Keys | `STUDYID`, `USUBJID`, `HOTERM`, `HOSTDTC` | 取自 IG 3.4 `ALL_Datasets` 结构 Key；行唯一性另由 `HOSEQ` 保证 |
| 排序建议 | `USUBJID`, `HOSEQ`（或 `USUBJID`, `HOSTDTC`, `HOSEQ`） | |
| 配套数据集 | `SUPPHO`（`suppho.xpt`） | 存放 `HOINDC`、`HOREAS`、`HONAM` 等标准推荐补充限定词 |
| 标准变量总数 | **28 个** | **Req 5 / Exp 1 / Perm 22**；**Char 23 / Num 5**（`HOSEQ`/`TAETORD`/`HODY`/`HOSTDY`/`HOENDY` 为 Num） |

> [!note] HO 只有 1 个 `Exp` 变量：`HOSTDTC`！
> 除 5 个 `Req`（`STUDYID`/`DOMAIN`/`USUBJID`/`HOSEQ`/`HOTERM`）外，只有入院/开始时间 **`HOSTDTC`** 是 `Exp`；`HOENDTC`、`HODECOD`、`HODUR` 等均为 `Perm`。

### 2.2 允许追加的常见变量（`HODECOD` Notes & Assumption 5）

| 变量名 | 官方 Variable Label | Type | Role | 来源依据 | 精确插入位置 |
|---|---|---|---|---|---|
| `HOMODIFY` | `Modified Reported Term` | Char | Synonym Qualifier | `HODECOD` 的 CDISC Notes 直接提及（`HOTERM or HOMODIFY`） | `HOTERM` 之后、`HODECOD` 之前 |

> [!danger] HO 通常**不使用**的 20 个 Events 类限定词（Assumption 5，v3.4 勘误）
> `--SER`, `--ACN`, `--ACNOTH`, `--REL`, `--RELNST`, `--SCAN`, `--SCONG`, `--SDISAB`, `--SDTH`, `--SHOSP`, `--SLIFE`, `--SOD`, `--SMIE`, `--BODSYS`, `--LOC`, `--SEV`, `--TOX`, `--TOXGR`, `--PATT`, `--CONTRT`（注：原文 p.169 列出 20 个词干，严禁给 HO 加 `HOSER`、`HOSEV`、`HOBODSYS`、`HOLOC` 等变量）。

---

## 3. 28 个标准变量全量规范表（Variables Spec 直接抄）

### 3.1 功能分组速记导航（3 组共 28 个）

| 分组 | 回答的问题 | 包含变量 | 数量 |
|---|---|---|---|
| ① 标识类（Identifier） | 哪项研究、谁、第几次、同组转科吗？ | `STUDYID`、`DOMAIN`、`USUBJID`、`HOSEQ`、`HOGRPID`、`HOREFID`、`HOSPID` | 7 |
| ② 主题与限定词（Topic & Qualifiers） | 什么场所、编码、类别、预指定/发生状态？ | `HOTERM`、`HODECOD`、`HOCAT`、`HOSCAT`、`HOPRESP`、`HOOCCUR`、`HOSTAT`、`HOREASND` | 8 |
| ③ 时间类（Timing） | 何时收集/入出院、研究日、持续多久、相对时间？ | `TAETORD`、`EPOCH`、`HODTC`、`HOSTDTC`、`HOENDTC`、`HODY`、`HOSTDY`、`HOENDY`、`HODUR`、`HOSTRTPT`、`HOSTTPT`、`HOENRTPT`、`HOENTPT` | 13 |

### 3.2 官方物理顺序 28 变量逐字规范表

> 写 Excel Spec 想整列复制粘贴？直接打开：[HO_Variables_IG34.csv](../11_Spec模板库/HO_Variables_IG34.csv)（UTF-8 with BOM，Windows Excel 双击不乱码）。

> 表中 Origin 为可能的数据来源或处理方式。按实际采集与派生流程选择。Define-XML 2.1 分开记录 Type 和适用的 Source，例如供应商采集的数据用 `Type="Collected"`、`Source="Vendor"`，不直接照抄含斜杠的简写。

|   # | Variable Name | 官方 Variable Label                       | Type    | CT / Codelist / Format¹         | Role               | Core    | Spec 常用 Origin | 中文释义与 CDISC Notes 完整细则                                                                                                            |
| --: | ------------- | --------------------------------------- | ------- | ------------------------------- | ------------------ | ------- | -------------- | -------------------------------------------------------------------------------------------------------------------------------- |
|   1 | `STUDYID`     | Study Identifier                        | Char    | —                               | Identifier         | **Req** | Protocol       | 研究唯一编号；全库一致。                                                                                                                     |
|   2 | `DOMAIN`      | Domain Abbreviation                     | Char    | `HO`                            | Identifier         | **Req** | Assigned       | 域两字符缩写，固定填 `"HO"`。                                                                                                               |
|   3 | `USUBJID`     | Unique Subject Identifier               | Char    | —                               | Identifier         | **Req** | Derived        | 全局唯一受试者编号；须存在于 `DM.USUBJID`。                                                                                                     |
|   4 | `HOSEQ`       | Sequence Number                         | **Num** | —                               | Identifier         | **Req** | Derived        | 受试者内唯一记录序号，可为任意有效数字；常用于 `SUPPHO`/`RELREC`。                                                                                  |
|   5 | `HOGRPID`     | Group ID                                | Char    | —                               | Identifier         | Perm    | Derived / Assigned | 将同一受试者下相关接触记录串联成一组（如同次住院转科）。                                                                                                     |
|   6 | `HOREFID`     | Reference ID                            | Char    | —                               | Identifier         | Perm    | CRF / External | 内部或外部医疗接触标识（如住院病历号）。                                                                                                             |
|   7 | `HOSPID`      | Sponsor-Defined Identifier              | Char    | —                               | Identifier         | Perm    | CRF            | 申办方自定义标识（如 Healthcare Encounters CRF 页面行号）。                                                                                      |
|   8 | `HOTERM`      | Healthcare Encounter Term               | Char    | —                               | **Topic**          | **Req** | CRF            | 医疗接触原文或预印术语。Assumption 2：通常描述地点/场所（如 `"HOSPITAL"` 而非 `"HOSPITALIZATION"`）。                                                    |
|   9 | `HODECOD`     | Dictionary-Derived Term                 | Char    | `(HODECOD)`                     | Synonym Qualifier  | Perm    | Derived        | 词典或申办方派生的 `HOTERM`（或借用 `HOMODIFY`）文本描述。IG 3.4 规范表标注 `(HODECOD)`（对应 CDISC CT `C171444`，按项目锁库版本核对）。                            |
|  10 | `HOCAT`       | Category for Healthcare Encounter       | Char    | `*`                             | Grouping Qualifier | Perm    | CRF / Assigned | 接触大类。例：`INITIAL HOSPITALIZATION`、`REPEAT HOSPITALIZATION`、`FOLLOW-UP CARE`。                                                    |
|  11 | `HOSCAT`      | Subcategory for Healthcare Encounter    | Char    | `*`                             | Grouping Qualifier | Perm    | CRF / Assigned | `HOCAT` 的进一步细分。                                                                                                                  |
|  12 | `HOPRESP`     | Pre-Specified Healthcare Encounter      | Char    | `(NY)`                          | Variable Qualifier | Perm    | Assigned / CRF | `"Y"` 表示该接触在 CRF 上预先列出；自发自由文本报告时为空。                                                                                              |
|  13 | `HOOCCUR`     | Healthcare Encounter Occurrence         | Char    | `(NY)`                          | Record Qualifier   | Perm    | CRF            | 征集/预指定接触是否发生（`"Y"`/`"N"`）；自发报告为空。                                                                                                 |
|  14 | `HOSTAT`      | Completion Status                       | Char    | `(ND)`                          | Record Qualifier   | Perm    | CRF            | `"NOT DONE"` 表示预指定问题未回答（此时 `HOOCCUR` 必空）。                                                                                        |
|  15 | `HOREASND`    | Reason Healthcare Encounter Not Done    | Char    | —                               | Record Qualifier   | Perm    | CRF            | `HOSTAT = "NOT DONE"` 时记录未收集原因。                                                                                                  |
|  16 | `TAETORD`     | Planned Order of Element within Arm     | **Num** | —                               | **Timing**         | Perm    | Derived        | 接触开始时所在元素在试验臂内的计划顺序号。                                                                                                            |
|  17 | `EPOCH`       | Epoch                                   | Char    | `(EPOCH)`                       | **Timing**         | Perm    | Derived        | 接触开始日期时间所属试验阶段。例：`"SCREENING"`、`"TREATMENT"`、`"FOLLOW-UP"`。                                                                    |
|  18 | `HODTC`       | Date/Time of Event Collection           | Char    | `ISO 8601 datetime or interval` | **Timing**         | Perm    | CRF            | 医疗接触信息的收集日期时间（不同于入院日 `HOSTDTC`）。                                                                                                  |
|  19 | `HOSTDTC`     | Start Date/Time of Healthcare Encounter | Char    | `ISO 8601 datetime or interval` | **Timing**         | **Exp** | CRF            | 接触开始日期时间（如入院日期/时间）。**唯一 Exp 变量**。                                                                                                |
|  20 | `HOENDTC`     | End Date/Time of Healthcare Encounter   | Char    | `ISO 8601 datetime or interval` | **Timing**         | Perm    | CRF            | 接触结束日期时间（如出院日期/时间）；仍在持续可留空。                                                                                                      |
|  21 | `HODY`        | Study Day of Event Collection           | **Num** | —                               | **Timing**         | Perm    | Derived        | 收集日相对 `DM.RFSTDTC` 的整数研究日，无第 0 天。                                                                                                |
|  22 | `HOSTDY`      | Study Day of Start of Encounter         | **Num** | —                               | **Timing**         | Perm    | Derived        | 开始日相对 `DM.RFSTDTC` 的整数研究日，无第 0 天。                                                                                                |
|  23 | `HOENDY`      | Study Day of End of Healthcare Encounter | **Num** | —                               | **Timing**         | Perm    | Derived        | 结束日相对 `DM.RFSTDTC` 的整数研究日，无第 0 天。                                                                                                |
|  24 | `HODUR`       | Duration of Healthcare Encounter        | Char    | `ISO 8601 duration`             | **Timing**         | Perm    | CRF            | 仅在 CRF 直接收集持续时间、且不由起止日期推导时使用。例：`"P1DT2H"`（1 天 2 小时）、`"P6D"`。                                                                |
|  25 | `HOSTRTPT`    | Start Relative to Reference Time Point  | Char    | `(STENRF)`                      | **Timing**         | Perm    | CRF            | 开始相对 `HOSTTPT` 的位置（仅允许点时间合法值，见 Section 4.4.7）。                                                                                   |
|  26 | `HOSTTPT`     | Start Reference Time Point              | Char    | —                               | **Timing**         | Perm    | CRF / Assigned | `HOSTRTPT` 指向的参考时间点描述或 ISO 8601 日期时间。例：`"2003-12-15"`、`"VISIT 1"`。                                                             |
|  27 | `HOENRTPT`    | End Relative to Reference Time Point    | Char    | `(STENRF)`                      | **Timing**         | Perm    | CRF            | 结束相对 `HOENTPT` 的位置（如 `"ONGOING"`、`"BEFORE"`；禁填 `"DURING"`/`"DURING/AFTER"`）。                                                        |
|  28 | `HOENTPT`     | End Reference Time Point                | Char    | —                               | **Timing**         | Perm    | CRF / Assigned | `HOENRTPT` 指向的参考时间点描述或 ISO 8601 日期时间。例：`"2003-12-25"`、`"VISIT 2"`、`"END OF STUDY"`。                                               |

> **IG 原文表注与微勘误**：
> - ¹ `*` 表示申办方自定义/待控术语；圆括号为 CDISC/NCI 代码表。
> - **原文微勘误（p.168）**：`HOSTRTPT` 的 Notes 写了 `--STTPT`（实际应为 `HOSTTPT`）；`HOSTTPT` 的 Notes 写了 `STRTPT`（实际应为 `HOSTRTPT`）；`HODECOD` 提及了 `HOMODIFY` 但未列入 28 标准变量表（可按 Events 类规则追加）。

---

## 4. 受控术语（CT）与 `SUPPHO` 标准推荐限定词

### 4.1 涉及的官方代码表

| 变量 | Codelist | NCI Code | Extensible | 合法取值与说明 |
|---|---|---|---|---|
| `DOMAIN` | `DOMAIN` | `C66734` | Yes | 固定 `HO` |
| `HODECOD` | `HODECOD` | `C171444`（核对锁定 CT） | — | 见 IG 3.4 规范表 `(HODECOD)`；按项目 CT Excel 核对具体 Submission Value |
| `HOPRESP` / `HOOCCUR` | `NY` | `C66742` | **No** | `HOPRESP` 填 `Y` 或空；`HOOCCUR` 填 `Y`/`N` 或空 |
| `HOSTAT` | `ND` | `C66789` | **No** | 仅允许 `NOT DONE` 或空 |
| `EPOCH` | `EPOCH` | `C99079` | Yes | `SCREENING`、`TREATMENT`、`FOLLOW-UP` 等，须与 `TA.EPOCH` 一致 |
| `HOSTRTPT` / `HOENRTPT` | `STENRF` | `C66728` | **No** | 仅允许相对**时间点**的取值：`BEFORE`、`COINCIDENT`、`AFTER`、`ONGOING`（仅 `--ENRTPT`）、`UNKNOWN`；**严禁填 `DURING` 或 `DURING/AFTER`** |

### 4.2 `SUPPHO` 官方推荐 3 个 `QNAM`（Assumption 3 & 4，`IDVAR = HOSEQ`）

| `QNAM` | `QLABEL` | 来源依据 | 含义与示例 `QVAL` | `QORIG` |
|---|---|---|---|---|
| **`HOINDC`** | `Indication` | Assumption 3a | 接触的**医学指征/疾病原因**（如 `CONGESTIVE HEART FAILURE`、`ATRIAL FIBRILLATION`、`STROKE`）。不能加为 `HO` 主表列（`--INDC` 属 Interventions 类） | `CRF` |
| **`HOREAS`** | `Reason` | Assumption 3b | **非医学原因**（如 `REHABILITATION`、`ANNUAL CHECKUP`） | `CRF` |
| **`HONAM`** | `Provider Name` | Assumption 4 | **医疗机构/提供者名称**（如 `GENERAL HOSPITAL`、`EMERSON HOSPITAL`、`ROOSEVELT HOSPITAL`）。不能加为 `HO` 主表列（`--NAM` 属 Findings 类） | `CRF` |

---

## 5. IG 3.4 官方 5 条 Assumptions 逐条精讲（PDF p.169）

| 编号 | 主题 | 官方规则核心内容与 Spec 落地要求 |
|---|---|---|
| **1** | 涵盖范围 | `HO` 包含住院与门诊医疗事件（如住院、护理院入住、康复机构入住、日间/门诊手术）。 |
| **2** | 地点与日期语义 | `HOTERM` 通常描述医疗接触的**地点/场所**（例如 `"HOSPITAL"` 而非 `"HOSPITALIZATION"`）。`HOSTDTC` 应表示开始或入院日期，`HOENDTC` 表示结束或出院日期。 |
| **3** | 原因进 `SUPPHO` | 收集到接触原因时使用以下补充限定词：<br>• **3a**：`QNAM = "HOINDC"` 表示医学指征/疾病原因（如卒中）；`--INDC` 属 Interventions 类，不是 `HO` 标准变量。<br>• **3b**：`QNAM = "HOREAS"` 表示非医学原因（如年度体检、康复）。 |
| **4** | 机构名称进 `SUPPHO` | 收集到医疗机构或提供者名称时，使用 `QNAM = "HONAM"`。`--NAM` 属 Findings 类，不是 `HO` 标准变量。 |
| **5** | 禁用限定词（v3.4 勘误） | 可按需添加任意 Identifier、Timing 或 **Events** 类限定词，但以下限定词通常不应使用：`--SER`, `--ACN`, `--ACNOTH`, `--REL`, `--RELNST`, `--SCAN`, `--SCONG`, `--SDISAB`, `--SDTH`, `--SHOSP`, `--SLIFE`, `--SOD`, `--SMIE`, `--BODSYS`, `--LOC`, `--SEV`, `--TOX`, `--TOXGR`, `--PATT`, `--CONTRT`。 |

---

## 6. 核心难点剖析：转科拆分与 `HO` ↔ `AE`（`AESHOSP = 'Y'`）关联

### 6.1 同一次住院内的转科/转院怎么拆？

按 IG Example 1 & 2 的官方示范：
- **住院总记录 + ICU 子接触**：允许保留 1 条 `HOTERM = HOSPITAL` 表达整次住院区间（如 `06-08` ~ `06-12`），同时单独建记录表达其中的 `ICU` 接触（精确到时分：`06-08T11:00` ~ `06-09T14:30`）；两者可用相同的 **`HOCAT = INITIAL HOSPITALIZATION`** 或 **`HOGRPID`** 串联。**编程统计总住院天数时务必注意去重（防止 `HOSPITAL` 与 `ICU` 天数双计）！**
- **分段转科/转院**（如 `GENERAL WARD` → `INTENSIVE CARE` → `REHABILITATION FACILITY`）：各自独立建行，前一条 `HOENDTC` 与后一条 `HOSTDTC` 首尾衔接，用 `HOSEQ` 排序。
- **门诊/急诊转住院**：拆为 2 条记录（急诊一条、住院一条），切勿合并成一条混合记录。

### 6.2 `AE`（`AESHOSP = 'Y'`）与 `HO` 的 `RELREC` 关联写法

当某不良事件导致受试者住院时：
1. **`AE`** 中保留该医学事件并设置 `AESER = "Y"`、**`AESHOSP = "Y"`**（假设 `AESEQ = 3`）；
2. **`HO`** 中记录住院接触（`HOTERM = "HOSPITAL"`，填入入院/出院日，假设 `HOSEQ = 1`），`SUPPHO` 可同步记录 `HOINDC`；
3. **`RELREC`** 建立两条**记录级双向关联**（相同的 `RELID`）：

| STUDYID | RDOMAIN | USUBJID | IDVAR | IDVARVAL | RELTYPE | RELID |
|---|---|---|---|---|---|---|
| ABC | AE | ABC123101 | AESEQ | 3 | | 1 |
| ABC | HO | ABC123101 | HOSEQ | 1 | | 1 |

---

## 7. IG 3.4 官方 2 个 Examples 完整精编（含 `SUPPHO`）

### Example 1：自由文本医疗接触、转科、`HODUR` 与 `SUPPHO`〔IG p.169–170〕

**`ho.xpt`**（注：Row 5 原文笔误 `REHABILIATION` 已更正为 `REHABILITATION`）

| Row | STUDYID | DOMAIN | USUBJID | HOSEQ | HOTERM | EPOCH | HOSTDTC | HOENDTC | HODUR |
|---:|---|---|---|---:|---|---|---|---|---|
| 1 | ABC | HO | ABC123101 | 1 | HOSPITAL | TREATMENT | 2011-06-08 | 2011-06-13 | |
| 2 | ABC | HO | ABC123101 | 2 | NURSING HOME | TREATMENT | | | P6D |
| 3 | ABC | HO | ABC123102 | 1 | GENERAL WARD | TREATMENT | 2011-08-06 | 2011-08-08 | |
| 4 | ABC | HO | ABC123102 | 2 | INTENSIVE CARE | TREATMENT | 2011-08-08 | 2011-08-15 | |
| 5 | ABC | HO | ABC123102 | 3 | REHABILITATION FACILITY | TREATMENT | 2011-08-15 | 2011-08-20 | |
| 6 | ABC | HO | ABC123103 | 1 | HOSPITAL | TREATMENT | 2011-09-09 | 2011-09-11 | |
| 7 | ABC | HO | ABC123103 | 2 | HOSPITAL | TREATMENT | 2011-09-11 | 2011-09-15 | |
| 8 | ABC | HO | ABC123104 | 1 | CARDIAC CATHETERIZATION LABORATORY | TREATMENT | 2011-10-10 | 2011-10-10 | |
| 9 | ABC | HO | ABC123105 | 1 | CARDIAC CATHETERIZATION LABORATORY | TREATMENT | 2011-10-11 | 2011-10-11 | |
| 10 | ABC | HO | ABC123105 | 2 | HOSPITAL | TREATMENT | 2011-10-11 | 2011-10-15 | |
| 11 | ABC | HO | ABC123106 | 1 | CARDIAC CATHETERIZATION LABORATORY | FOLLOW-UP | 2011-11-07 | 2011-11-07 | |
| 12 | ABC | HO | ABC123106 | 2 | HOSPITAL | FOLLOW-UP | 2011-11-07 | 2011-11-09 | |

**`suppho.xpt`**

| Row | STUDYID | RDOMAIN | USUBJID | IDVAR | IDVARVAL | QNAM | QLABEL | QVAL | QORIG | QEVAL |
|---:|---|---|---|---|---|---|---|---|---|---|
| 1 | ABC | HO | ABC123101 | HOSEQ | 1 | HOINDC | Indication | CONGESTIVE HEART FAILURE | CRF | |
| 2 | ABC | HO | ABC123101 | HOSEQ | 2 | HOREAS | Reason | REHABILITATION | CRF | |
| 3 | ABC | HO | ABC123103 | HOSEQ | 1 | HONAM | Provider Name | GENERAL HOSPITAL | CRF | |
| 4 | ABC | HO | ABC123103 | HOSEQ | 2 | HONAM | Provider Name | EMERSON HOSPITAL | CRF | |
| 5 | ABC | HO | ABC123105 | HOSEQ | 1 | HOINDC | Indication | ATRIAL FIBRILLATION | CRF | |
| 6 | ABC | HO | ABC123105 | HOSEQ | 2 | HONAM | Provider Name | ROOSEVELT HOSPITAL | CRF | |

**要点解读**：
- Row 2（`NURSING HOME`）：CRF 未采集起止日期、仅直接采集持续 6 天，因此 **`HOSTDTC`/`HOENDTC` 空、`HODUR = "P6D"`**（注意：因 `HOSTDTC` 为 `Exp`，此类缺失可能触发 P21 Warning，须在 cSDRG 解释）。
- `suppho.xpt` 完整示范了官方 3 大补充限定词：**`HOINDC`**（医学指征）、**`HOREAS`**（非医学原因）、**`HONAM`**（医院名称）。

### Example 2：初次住院、ICU 时分精度、随访照护、再入院与 `ONGOING`〔IG p.170–171〕

**`ho.xpt`**

| Row | STUDYID | DOMAIN | USUBJID | HOSEQ | HOTERM | HOCAT | HOSTDTC | HOENDTC | HOENRTPT | HOENTPT |
|---:|---|---|---|---:|---|---|---|---|---|---|
| 1 | ABC | HO | ABC123101 | 1 | HOSPITAL | INITIAL HOSPITALIZATION | 2011-06-08 | 2011-06-12 | | |
| 2 | ABC | HO | ABC123101 | 2 | ICU | INITIAL HOSPITALIZATION | 2011-06-08T11:00 | 2011-06-09T14:30 | | |
| 3 | ABC | HO | ABC123101 | 3 | REHABILITATION FACILITY | FOLLOW-UP CARE | 2011-06-12 | 2011-06-22 | | |
| 4 | ABC | HO | ABC123101 | 4 | CARDIOLOGY UNIT | FOLLOW-UP CARE | 2011-06-25 | 2011-06-25 | | |
| 5 | ABC | HO | ABC123101 | 5 | OUTPATIENT PHYSICAL THERAPY | FOLLOW-UP CARE | 2011-06-27 | 2011-06-27 | | |
| 6 | ABC | HO | ABC123101 | 6 | OUTPATIENT PHYSICAL THERAPY | FOLLOW-UP CARE | 2011-07-12 | 2011-07-12 | | |
| 7 | ABC | HO | ABC123101 | 7 | HOSPITAL | REPEAT HOSPITALIZATION | 2011-07-23 | 2011-07-24 | | |
| 8 | ABC | HO | ABC123102 | 1 | HOSPITAL | INITIAL HOSPITALIZATION | 2011-06-19 | 2011-07-02 | | |
| 9 | ABC | HO | ABC123102 | 2 | ICU | INITIAL HOSPITALIZATION | 2011-06-19T22:00 | 2011-06-23T09:30 | | |
| 10 | ABC | HO | ABC123102 | 3 | ICU | INITIAL HOSPITALIZATION | 2011-06-25T10:00 | 2011-06-29T19:30 | | |
| 11 | ABC | HO | ABC123102 | 4 | SKILLED NURSING FACILITY | FOLLOW-UP CARE | 2011-07-02 | | ONGOING | END OF STUDY |

**`suppho.xpt`**

| Row | STUDYID | RDOMAIN | USUBJID | IDVAR | IDVARVAL | QNAM | QLABEL | QVAL | QORIG | QEVAL |
|---:|---|---|---|---|---|---|---|---|---|---|
| 1 | ABC | HO | ABC123101 | HOSEQ | 7 | HOINDC | Indication | STROKE | CRF | |

**要点解读**：
- `ABC123101` 的 Row 1–2 与 `ABC123102` 的 Row 8–10 演示了“整次住院记录 + 内部多次 ICU 时分精度记录”并存的经典模式。
- Row 11 演示了研究结束时仍住在专业护理机构：`HOENDTC` 留空，配合 **`HOENRTPT = "ONGOING"`** 与 **`HOENTPT = "END OF STUDY"`**。

---

## 8. Spec 撰写与 SAS 编程派生实战手册

### 8.1 编写 HO Spec 的 5 张表必检清单

| Spec 工作表 | 必检项 |
|---|---|
| **`Datasets`** | Dataset=`HO`、Label=`Healthcare Encounters`、Class=`EVENTS`、Structure=`One record per healthcare encounter per subject`、Keys=`STUDYID, USUBJID, HOTERM, HOSTDTC`、Repeating=`Yes`。 |
| **`Variables`** | 28 列物理顺序逐字对齐；`HOSTDTC` 为唯一 **`Exp`**；`HOSEQ`/`TAETORD`/`HODY`/`HOSTDY`/`HOENDY` 为 `Num`，其余全 `Char`。 |
| **`Methods`** | 明确 `HOTERM` 仅写地点/场所、转科拆分规则（是否保留总住院行）、`HODUR` 仅在直接收集时填充、`HOSTDY`/`HOENDY`/`HODY` 公式、与 `AE.AESHOSP='Y'` 的关联口径。 |
| **`CodeLists`** | 绑定 `(HODECOD)`（按项目 CT 版本核对）、`(NY)`、`(ND)`、`(EPOCH)`、`(STENRF)`（并注明 `--RTPT` 禁填 `DURING`/`DURING/AFTER`）。 |
| **`ValueLevel`（`SUPPHO`）** | 逐一定义 `HOINDC`、`HOREAS`、`HONAM`（`IDVAR = HOSEQ`、Define-XML 2.1 下 `QORIG = Collected`，历史示例保留 `CRF`）。 |

### 8.2 SAS 派生与 `SUPPHO` 联动模板

> **实跑核查**　先编译 [[06_日期时间与ISO8601]] §13.2 的 `%calc_sdtm_dy`。输入按研究和受试者合入 DM.RFSTDTC。仅采集持续时长时，允许起点和研究日为空。SD0022、SD1149 须结合原始记录判读，不能反推日期。

```sas
/* 1. 主表 HO：注意区分接触发生日 HOSTDTC 与收集日 HODTC */
data ho_pre;
    length hoenrtpt $20 hoentpt $40 hodur $40;
    set raw.hosp;
    hoterm = upcase(strip(place_term)); /* 如 HOSPITAL / ICU / NURSING HOME */
    hocat  = upcase(strip(enc_cat));    /* 如 INITIAL HOSPITALIZATION */
    /* HOSTDTC / HOENDTC / HODTC 转为 ISO 8601；HODUR 仅在无起止日期且直接收集时赋值 */
    /* 本例 raw_days 为直接采集的整数天数。小数天需按实际精度另作转换。 */
    call missing(hodur);
    if missing(hostdtc) and missing(hoendtc) and not missing(raw_days) then do;
        if raw_days>=0 and raw_days=int(raw_days) then hodur=cats('P',put(raw_days,32.),'D');
        else put 'WARNING: 接触天数异常或含小数。' usubjid= raw_days=;
    end;
    /* 持续中 */
    if missing(hoendtc) and upcase(ongoing_fl) = 'Y' then do;
        hoenrtpt = 'ONGOING';
        hoentpt  = 'END OF STUDY';
    end;
    %calc_sdtm_dy(dtc=hostdtc,outdy=hostdy)
    %calc_sdtm_dy(dtc=hoendtc,outdy=hoendy)
    drop rfstdtc;
run;

/* 2. 排序生成中间集 ho_seq（含 hoseq 与 raw_*），供 suppho 读取 */
proc sort data=ho_pre;
    by studyid usubjid hostdtc hoendtc hoterm;
run;
data ho_seq;
    set ho_pre;
    by studyid usubjid;
    if first.usubjid then hoseq = 0;
    hoseq + 1;
run;

/* 正式父域 ho：严禁残留非标准 raw_* 变量列 */
data ho;
    set ho_seq;
    drop raw_:;
run;

/* 3. 生成 SUPPHO（HOINDC / HOREAS / HONAM） */
data suppho;
    length studyid $20 rdomain $2 usubjid $40 idvar $8 idvarval $20
           qnam $8 qlabel $40 qval $200 qorig $20 qeval $40;
    set ho_seq;
    rdomain  = 'HO';
    idvar    = 'HOSEQ';
    idvarval = strip(put(hoseq, best.));
    qorig    = 'Collected'; /* 此例为 CRF 采集，按 Define-XML 2.1 映射 */
    qeval    = '';
    if not missing(raw_indc) then do;
        qnam = 'HOINDC'; qlabel = 'Indication'; qval = upcase(strip(raw_indc)); output;
    end;
    if not missing(raw_reas) then do;
        qnam = 'HOREAS'; qlabel = 'Reason'; qval = upcase(strip(raw_reas)); output;
    end;
    if not missing(raw_hospnam) then do;
        qnam = 'HONAM'; qlabel = 'Provider Name'; qval = upcase(strip(raw_hospnam)); output;
    end;
    keep studyid rdomain usubjid idvar idvarval qnam qlabel qval qorig qeval;
run;
```

---

## 9. 与其他域的跨表一致性勾稽矩阵

| 关联域 | 关键勾稽规则（QC 必查） |
|---|---|
| [[AE_不良事件]] | 存在 `AE.AESHOSP = 'Y'` 时，**原则上应在 `HO` 中存在对应住院记录**（时间重叠）；通过 `RELREC` 关联 `AESEQ` ↔ `HOSEQ`。 |
| [[DM_人口学]] | `HO.USUBJID ⊆ DM.USUBJID`；`HOSTDY`/`HOENDY`/`HODY` 以 `DM.RFSTDTC` 为 Day 1 基准。 |
| [[MH_病史]] | 入组前既往住院若仅作为病史收集放 `MH`；若按 HCRU 方案收集入组前接触则放 `HO`（避免双表重复主记录）。 |
| [[PR_操作与程序]] | 住院期间进行的手术/诊断操作在 `PR`（日期落入 `HO` 起止区间内）。 |
| [[CM_合并用药]] | 住院期间用药在 `CM`。 |
| [[DS_处置]] | 因病情住院随后退出研究时，`DS` 记退出处置，`HO` 记接触本身。 |
| [[SUPP_补充限定]] | `SUPPHO` 的 `RDOMAIN='HO'`、`IDVAR='HOSEQ'`、`IDVARVAL` 精确匹配 `HO.HOSEQ`。 |
| [[RELREC_记录关系]] | `HO` 与 `AE`/`PR`/`DS` 的精确记录关系在 `RELREC` 表达。 |

---

## 10. 常见错误清单 + Pinnacle 21 核查对照与 cSDRG 解释模板

### 10.1 高频错误快速自查表

| 类别 | 典型错误 | 正确做法 |
|---|---|---|
| **Topic** | `HOTERM` 写成疾病原因（`PNEUMONIA`）或动作（`HOSPITALIZATION`） | `HOTERM` 写地点/场所（`HOSPITAL`、`ICU`）；原因进 `SUPPHO.HOINDC` |
| **结构** | 在 `HO` 主表直接添加 `HOINDC`、`HOREAS`、`HONAM`、`HOSEV`、`HOSER` | `HOINDC`/`HOREAS`/`HONAM` 必须放 **`SUPPHO`**；`HOSEV`/`HOSER` 禁用 |
| **粒度** | 多次住院合并一行，或转科未拆分 | 每次接触各占一行，用 `HOSEQ` 区分（必要时 `HOGRPID` 串联） |
| **日期** | `HOSTDTC` 为空（`Exp` 变量）或误将收集日 `HODTC` 当入院日 | `HOSTDTC` 填入院日；`HODTC` 填收集日 |
| **时长** | 已有起止日期却重复填 `HODUR`，或 `HODUR` 与起止天数冲突 | `HODUR` 仅在 CRF 直接收集且无法由起止日期推导时使用 |
| **相对时间** | `HOENRTPT` 填了 `DURING` 或 `DURING/AFTER` | `--RTPT` 相对时间点仅允许 `BEFORE`/`COINCIDENT`/`AFTER`/`ONGOING`/`UNKNOWN` |
| **跨表** | `AE.AESHOSP = 'Y'` 但 `HO` 无住院记录 | 核查 HCRU/SAE 收集范围；若有漏收在 cSDRG 声明原因 |
| **预指定** | `HOPRESP = 'Y'` 但 `HOOCCUR` 与 `HOSTAT` 同时为空；或 `HOSTAT = 'NOT DONE'` 却有 `HOOCCUR` | 严格三选一：发生(`Y`/`Y`)、未发生(`Y`/`N`)、未答(`Y`/空/`NOT DONE`) |

### 10.2 高频 Pinnacle 21（SDTMIG 3.4）核查提示与 cSDRG 说明模板

| 检查点（编号与级别以目标 P21 规则库为准） | 常见触发原因 | 是真错吗？ / 标准处理与 cSDRG 话术 |
|---|---|---|
| 出现非标变量如 `HOINDC`/`HONAM` | 直接在 `HO` 加了 `--INDC`/`--NAM` | **真错，必改**。移至 `SUPPHO`（Assumption 3 & 4）。 |
| `Exp` 变量 `HOSTDTC` 为空 | 仅收集了 `HODUR`（类似 IG Example 1 Row 2）或缺失入院日 | 确系 CRF 未收集起止日仅收集持续时间时为**合法例外**，在 cSDRG 引用 Section 6.2.5 Example 1 Row 2 说明。 |
| `HOENDTC < HOSTDTC` | 出院日早于入院日或时分颠倒 | **真错，必改**。回溯源数据核实。 |
| `CT2001`（非可扩展码表术语检查：`HOENRTPT` 值违规；具体规则号与级别以目标 P21 规则库为准） | 填了 `DURING/AFTER` 或拼写错误 | **真错，必改**。改为 `ONGOING` + `HOENTPT`。 |
| `HOSTDY`/`HOENDY` 不一致 | 出现 `0` 或跨月/闰年算错 | **真错，必改**。复核研究日公式。 |
| `AE.AESHOSP='Y'` 但无对应 `HO` | 方案仅对部分中心或特定时期收集 `HO`，或漏做映射 | 核查数据完整性；若因设计未收集须在 cSDRG 明确解释。 |

---

## 11. SDTMIG v3.4 vs v3.3 完整差异清单（含 Appendix E p.456）

| 变更项 | SDTMIG v3.3 | SDTMIG v3.4 | Spec 升级动作 |
|---|---|---|---|
| **Assumption 5（及 Appendix E 注记 Example 5）勘误** | 误写引用 Findings qualifiers | **修正为引用 Events general observation-class qualifiers**（注：Appendix E p.456 同时提及 *Example 5 and Assumption 5*；现行 IG v3.4 PDF `HO` 章节正文实际共包含 Example 1–2） | 更新 Spec/文档参考依据。 |
| **ISO 8601 格式说明** | 笼统写 `ISO 8601` | 细化为 **`ISO 8601 datetime or interval`** 与 **`ISO 8601 duration`**（`HODUR`） | 同步更新 Variables Spec 格式列与 Define-XML。 |
| **`HODECOD` CT 标注** | 需对照项目 CT | 规范表标注 `(HODECOD)`（复核 `C171444`） | 核对锁库版 CDISC CT。 |
| **数据集结构 / 变量数量 / Key** | 28 变量、Req 5 / Exp 1 / Perm 22、`STUDYID, USUBJID, HOTERM, HOSTDTC` | 不变 | 无需改动结构；TS 中更新 `SDTIGVER=3.4`、`SDTMVER=2.0`。 |

项目级全库版本差异见 [[10_版本差异_v3.3与v3.4]]。

---

## 12. 原文页码速查与进阶自测题

### 12.1 原文页码速查（`SDTMIG_v3.4.pdf`）

| 内容 | PDF 页码 |
|---|---|
| HO 变量规范表（Specification，28 变量） | 167–169 |
| HO Assumptions 1–5（`HOINDC`/`HOREAS`/`HONAM` 与 Events 禁用限定词） | 169 |
| Example 1（自由文本接触、`HODUR`、`suppho.xpt`） | 169–170 |
| Example 2（初/再住院、ICU 时分精度、`ONGOING`、`suppho.xpt`） | 170–171 |
| 相对时间点规则（Section 4.4.7 `--STRTPT`/`--ENRTPT`） | 43–45 |
| Appendix E（v3.4 相对 v3.3 HO 修订历史） | 456 |

### 12.2 进阶自测题（7 题，点击展开答案）

> [!question]- 题 1：受试者因充血性心力衰竭（CHF）住进 Roosevelt 医院，`HOTERM`、`HOINDC`、`HONAM` 分别放哪里？
> - **`HO.HOTERM`** = `"HOSPITAL"`（地点/场所，不要写 CHF 或 HOSPITALIZATION）；
> - **`SUPPHO`**（`QNAM = "HOINDC"`）= `"CONGESTIVE HEART FAILURE"`（医学指征）；
> - **`SUPPHO`**（`QNAM = "HONAM"`）= `"ROOSEVELT HOSPITAL"`（机构名称）。
> 不可把 `HOINDC`/`HONAM` 直接加为 `HO` 主表列（Assumption 3 & 4）。

> [!question]- 题 2：如果一次护理院入住是出于“康复训练”而非急性疾病治疗，原因放 `SUPPHO` 的哪个 `QNAM`？
> 放 **`QNAM = "HOREAS"`**（`QLABEL = "Reason"`，`QVAL = "REHABILITATION"`）。`HOINDC` 用于医学指征/疾病，`HOREAS` 用于非医学原因（Assumption 3b，Example 1 Row 2）。

> [!question]- 题 3：SDTMIG v3.4 对 `HO` 域的 Appendix E 勘误核心内容是什么？
> 修正 **Assumption 5**（Appendix E p.456 亦写明 *Example 5 and Assumption 5*）为引用 **Events general observation-class qualifiers**，而非错误的 Findings qualifiers。

> [!question]- 题 4：`HO` 域中唯一 `Core = Exp` 的变量是哪个？若 CRF 只收集了“住了 6 天”而没收集入院/出院日期怎么处理？
> 唯一 `Exp` 变量是 **`HOSTDTC`**。若确实未收集起止日期、仅直接收集了持续天数，可参考 IG Example 1 Row 2：`HOSTDTC`/`HOENDTC` 留空、**`HODUR = "P6D"`**，并在 cSDRG 中解释原因。

> [!question]- 题 5：受试者因严重不良事件“肺炎”住院，`AE`、`HO`、`RELREC` 三表如何协同？
> `AE` 记录“肺炎”并设 `AESER = "Y"`、**`AESHOSP = "Y"`**（假设 `AESEQ = 3`）；`HO` 记录 `HOTERM = "HOSPITAL"` 及入出院日期（假设 `HOSEQ = 1`），`SUPPHO.HOINDC` 可记 `PNEUMONIA`；**`RELREC`** 通过相同 `RELID` 双向关联 `AE.AESEQ = 3` 与 `HO.HOSEQ = 1`。

> [!question]- 题 6：研究结束时受试者仍在专业护理机构（SNF）居住，没有出院日期。`HOENDTC`、`HOENRTPT`、`HOENTPT` 怎么填？能填 `HOENRTPT = "DURING/AFTER"` 吗？
> `HOENDTC` 留空，**`HOENRTPT = "ONGOING"`**、**`HOENTPT = "END OF STUDY"`**（见 Example 2 Row 11）。**不能填 `DURING/AFTER`**，因为 `HOENRTPT` 相对的是**时间点**而非时间区间（Section 4.4.7）。

> [!question]- 题 7：受试者同一次住院（`06-08`~`06-12`）中两次转入 ICU，按 IG Example 2 拆成 1 条 `HOSPITAL` + 2 条 `ICU` 记录后，分析“总住院天数”时要注意什么？
> 注意**不能直接把 3 条记录的间隔天数简单相加**，否则 ICU 天数会被重复计算！分析时须按 `HOTERM = "HOSPITAL"` 汇总总住院天数，按 `HOTERM = "ICU"` 单独统计 ICU 天数（或先做区间合并）。

---

## 相关笔记

- [[00_SDTM教程总索引]]
- [[03_域的分类与数据集结构]]
- [[04_变量角色与Core属性]]
- [[05_变量命名与派生规则]]
- [[06_日期时间与ISO8601]]
- [[07_受控术语与编码]]
- [[AE_不良事件]]
- [[MH_病史]]
- [[DS_处置]]
- [[PR_操作与程序]]
- [[CM_合并用药]]
- [[SUPP_补充限定]]
- [[RELREC_记录关系]]
- [[09_DefineXML与Pinnacle21]]
- [[10_版本差异_v3.3与v3.4]]
