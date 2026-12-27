---
title: MH 病史（Medical History）
tags:
  - SDTM
  - SDTMIG34
  - 事件类
  - MH
  - Spec参考
category: 事件类域
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
related:
  - "[[00_SDTM教程总索引]]"
  - "[[AE_不良事件]]"
  - "[[CM_合并用药]]"
  - "[[PR_操作与程序]]"
  - "[[SC_受试者特征]]"
  - "[[DM_人口学]]"
  - "[[DS_处置]]"
  - "[[FA_发现类About总论]]"
  - "[[SUPP_补充限定]]"
  - "[[RELREC_记录关系]]"
  - "[[09_DefineXML与Pinnacle21]]"
  - "[[10_版本差异_v3.3与v3.4]]"
created: 2026-12-06
updated: 2026-12-20
---

# MH 病史（Medical History）

> [!summary] 定位：写 MH Spec 的单点参考手册（无需再翻 IG 3.4）
> - MH 记录受试者在**进入研究之前**的疾病、症状、过敏、主要诊断与预指定危险因素，**一个病史事件一行**；入组后新发或加重的事件归 **[[AE_不良事件]]**，不在 MH 重复。
> - 本文档完整收录 **SDTMIG v3.4 Section 6.2.6（PDF 第 171–178 页）** 及 **Section 4.4.7（p.44）**、**Appendix E（p.456）** 的全部元数据、**27 个标准变量逐字规范**、**完整 MedDRA 12 个层级成对变量追加规范**、**7 条 Assumptions**（含官方勘误提示）、**全部 5 个官方 Examples（突出 v3.4 新增 Example 5 预指定病史分组 + `-P6M` 评估区间）**、**`MHENRF` vs `MHENRTPT`/`MHENTPT` 辨析、Spec/SAS 实战与 P21/cSDRG 对照**。
> - Excel 可直接复制粘贴的 Spec 模板：[MH_Variables_IG34.csv](../11_Spec模板库/MH_Variables_IG34.csv)（27 标准变量 + 10 MedDRA 全层级变量 + `MHREASOC` + `MHEVLINT`）。

分类：事件类域 ｜ 总索引：[[00_SDTM教程总索引]] ｜ 相关：[[AE_不良事件]]、[[CM_合并用药]]、[[PR_操作与程序]]、[[SC_受试者特征]]、[[DM_人口学]]、[[SUPP_补充限定]]、[[RELREC_记录关系]]

---

## 1. MH 定位与边界（放什么 / 不放什么）

MH（Medical History，病史）是 Events 类中描述受试者**研究开始前健康背景**的核心域，回答五个核心问题：
1. **过去/基线有什么病**：`MHTERM`（原文/预印术语）、`MHMODIFY`、`MHDECOD`（MedDRA PT）及 `MHBODSYS`（分析用 SOC）。
2. **属于哪类 CRF 模块/器官系统**：`MHCAT`、`MHSCAT`。
3. **是预指定询问还是自发报告**：`MHPRESP`、`MHOCCUR`、`MHSTAT`、`MHREASND`（以及 v3.4 晋升可选变量 `MHREASOC`）。
4. **采集的日期属于哪种侧面**：`MHEVDTYP`（如症状开始 `SYMPTOMS`/`SYMPTOM ONSET` vs 确诊 `DIAGNOSIS`）。
5. **何时开始/结束、入组时是否持续**：`MHSTDTC`、`MHENDTC`、`MHENRF`、`MHENRTPT`/`MHENTPT`（及借用区间 `MHEVLINT`）。

| ✅ 放 MH | ❌ 不放 MH（应放哪里） |
|---|---|
| 知情同意/首次给药前已存在的疾病、症状、过敏史、肿瘤原发诊断 | 入组后新发生或基线后加重的医学事件 → [[AE_不良事件]] |
| 筛选期按 CRF 清单逐项询问的预指定病史/危险因素（`MHPRESP='Y'`） | 既往与合并用药（如长期降压药） → [[CM_合并用药]] |
| 研究开始时仍活动/持续的慢性病（`MHENRF='DURING/AFTER'` 或 `MHENRTPT='ONGOING'`） | 既往手术/诊断操作（若按“操作”收集） → [[PR_操作与程序]] |
| 方案明确作为“手术史事件”收集且不进 PR 的历史记录（二选一不重复） | 吸烟量、饮酒量、学历等非疾病受试者特征 → [[SC_受试者特征]] |
| 同一疾病的不同日期侧面（如症状开始日 + 确诊日各占一行，`MHEVDTYP` 区分） | 知情、随机、退出、筛败等研究状态 → [[DS_处置]]；方案偏离 → [[DV_方案偏离]] |
| *(v3.4 FA 例示)* 若把 RA 症状发生/严重度作病史采集，可放 MH（晨僵时长放 `SUPPMH`） | 自发报告场景下的“无病史”占位记录 → **不建记录**（Assumption 4e） |

**`MH` vs `AE` 核心边界判断表**

| 临床场景 | 归属域 | 判定规则 |
|---|---|---|
| 入组前确诊的高血压，入组时平稳持续 | **`MH`** | 保留基线记录；`MHENDTC` 空、`MHENRF = DURING/AFTER`（或 `MHENRTPT = ONGOING`） |
| 入组后新发的高血压 | **`AE`** | 属入组后不良事件 |
| 入组前就有高血压，入组后**急性加重**且方案定义为 AE | **`MH` + `AE`** | `MH` 保留基线背景，`AE` 记录加重事件；可用 [[RELREC_记录关系]] 关联，**切勿重复计为两条 AE** |
| 入组前的阑尾切除术 | **`PR` 或 `MH`** | 按操作收集进 `PR`，按病史事件收集进 `MH`；**同一事实只在一个域做主记录** |
| 入组前长期服用的氨氯地平 | **`CM`** | 药物进 `CM`，原发疾病进 `MH` |

---

## 2. 数据集级元数据与物理结构（Datasets Spec 直接抄）

### 2.1 `Datasets` 表标准元数据

| 元数据属性 | 标准取值 | 备注 |
|---|---|---|
| Dataset Name | `MH` | 域缩写大写 |
| Filename | `mh.xpt` | SAS Transport V5 文件名小写 |
| Dataset Label | `Medical History` | ≤40 字符 |
| Class | `EVENTS` | 事件类域 |
| Structure | `One record per medical history event per subject` | 每个受试者的每个病史事件一行 |
| Purpose | `Tabulation` | 制表数据集 |
| Repeating | `Yes` | 同一受试者通常多条 |
| IsReferenceData | `No` | 受试者级数据 |
| Primary Keys | `STUDYID`, `USUBJID`, `MHDECOD` | 取自 IG 3.4 `ALL_Datasets` 结构 Key（PDF 总表）；注意见下方警告！ |
| 排序建议 | `USUBJID`, `MHSEQ`（或 `USUBJID`, `MHCAT`, `MHSEQ`） | |
| 配套数据集 | `SUPPMH`（`suppmh.xpt`） | 如 `MHTERM` 超 200 字符拆 `MHTERM1`/`MHTERM2`、晨僵平均时长等 |
| 标准变量总数 | **27 个** | **Req 5 / Exp 0 / Perm 22**；**Char 24 / Num 3**（`MHSEQ`/`TAETORD`/`MHDY` 为 Num） |

> [!warning] 主键唯一性提醒：`MHDECOD` 并不能保证唯一！
> IG 3.4 `ALL_Datasets` 将 `MH` 的结构 Key 写为 `STUDYID, USUBJID, MHDECOD`，但在实际提交中：① `MHDECOD` 为 **`Perm`**（可能为空）；② 同一疾病因 `MHEVDTYP`（症状开始 vs 确诊）或多次发作会产生多行相同 `MHDECOD`。因此行级唯一性必须依靠 **`MHSEQ`** 保证，并建议在 `cSDRG` 说明重复 `MHDECOD` 的业务原因。

### 2.2 允许追加的常见变量（MedDRA 全层级 + v3.4 `MHREASOC` + Ex5 `MHEVLINT`）

#### (A) 完整 MedDRA 层级成对变量（监管申报常用，与 `AE` 命名完全对称）

MH 27 个标准变量表只包含 **`MHDECOD`**（PT 文本）和 **`MHBODSYS`**（分析用 SOC 文本）。当项目需要提供完整 MedDRA 词典层级时，按 Events 类规则成对追加以下 **10 个** Additional 变量（与 `AE` 对应变量定义一致）：

| 词典层级 | 文本变量（Char） | 官方 Label（参照 AE） | 代码变量（Num） | 官方 Label（参照 AE） | 说明 |
|---|---|---|---|---|---|
| **LLT** | `MHLLT` | `Lowest Level Term` | `MHLLTCD` | `Lowest Level Term Code` | 最低层级术语（置于 `MHMODIFY` 与 `MHDECOD` 之间） |
| **PT** | `MHDECOD` *(标准)* | `Dictionary-Derived Term` | `MHPTCD` | `Preferred Term Code` | 首选术语（`MHDECOD` 为标准表变量；`MHPTCD` 在 `MHEVDTYP` 后，Order 11.1，随后是 HLT 与 HLGT 层级） |
| **HLT** | `MHHLT` | `High Level Term` | `MHHLTCD` | `High Level Term Code` | 主 SOC 下的高级术语 |
| **HLGT** | `MHHLGT` | `High Level Group Term` | `MHHLGTCD` | `High Level Group Term Code` | 主 SOC 下的高级组术语 |
| **SOC（分析用）** | `MHBODSYS` *(标准)* | `Body System or Organ Class` | `MHBDSYCD` | `Body System or Organ Class Code` | 分析/汇总表采用的 SOC（多轴词典下可能 ≠ 主 SOC） |
| **SOC（主 SOC）** | `MHSOC` | `Primary System Organ Class` | `MHSOCCD` | `Primary System Organ Class Code` | 主 SOC（与 `MHBODSYS` 相同时可保留并说明） |

#### (B) 其他常见追加变量（SDTM v2.0 / IG v3.4 Example 5）

| 变量名 | 官方 Variable Label | Type | Role | 来源依据 | 用途与摆放位置 |
|---|---|---|---|---|---|
| **`MHREASOC`** | `Reason for Occur Value` | Char | Record Qualifier | SDTM v2.0 / IG v3.4 Appendix E（`--REASOC` 晋升为标准概念） | 记录预指定病史 `--OCCUR`（`"Y"` 或 `"N"`，常见为未发生 `"N"`）的原因；置于 `MHOCCUR` 与 `MHSTAT` 之间（Order 15.1） |
| **`MHEVLINT`** | `Evaluation Interval` | Char | Timing | IG 3.4 **Example 5**（p.178）借用 | 病史回溯评估区间（ISO 8601 Duration，如 **`-P6M`** 表示过去 6 个月） |
| `MHSTRF` | `Start Relative to Reference Period` | Char | Timing | Assumption 5b 明确允许 | 如确需表达病史开始相对 `RFSTDTC`~`RFENDTC` 的位置时追加 |

---

## 3. 27 个标准变量全量规范表（Variables Spec 直接抄）

### 3.1 功能分组速记导航（3 组共 27 个）

| 分组 | 回答的问题 | 包含变量 | 数量 |
|---|---|---|---|
| ① 标识类（Identifier） | 哪个研究、哪位受试者、第几条、是否同组？ | `STUDYID`、`DOMAIN`、`USUBJID`、`MHSEQ`、`MHGRPID`、`MHREFID`、`MHSPID` | 7 |
| ② 主题、编码与预指定限定词 | 什么病、怎么编码、日期侧面、分类、预指定状态？ | `MHTERM`、`MHMODIFY`、`MHDECOD`、`MHEVDTYP`、`MHCAT`、`MHSCAT`、`MHPRESP`、`MHOCCUR`、`MHSTAT`、`MHREASND`、`MHBODSYS` | 11 |
| ③ 时间类（Timing） | 何时收集/起止、研究日、相对研究期/参考点状态？ | `TAETORD`、`EPOCH`、`MHDTC`、`MHSTDTC`、`MHENDTC`、`MHDY`、`MHENRF`、`MHENRTPT`、`MHENTPT` | 9 |

### 3.2 官方物理顺序 27 变量逐字规范表

> 写 Excel Spec 想整列复制粘贴？直接打开：[MH_Variables_IG34.csv](../11_Spec模板库/MH_Variables_IG34.csv)（UTF-8 with BOM，Windows Excel 双击不乱码）。

> 表中 Origin 为可能的数据来源或处理方式。按实际采集与派生流程选择。Define-XML 2.1 分开记录 Type 和适用的 Source，例如供应商采集的数据用 `Type="Collected"`、`Source="Vendor"`，不直接照抄含斜杠的简写。

|   # | Variable Name | 官方 Variable Label                       | Type    | CT / Codelist / Format¹         | Role               | Core    | Spec 常用 Origin | 中文释义与 CDISC Notes 完整细则                                                                                        |
| --: | ------------- | --------------------------------------- | ------- | ------------------------------- | ------------------ | ------- | -------------- | ------------------------------------------------------------------------------------------------------------- |
|   1 | `STUDYID`     | Study Identifier                        | Char    | —                               | Identifier         | **Req** | Protocol       | 研究唯一编号；全库一致。                                                                                                  |
|   2 | `DOMAIN`      | Domain Abbreviation                     | Char    | `MH`                            | Identifier         | **Req** | Assigned       | 域两字符缩写，固定填 `"MH"`。                                                                                            |
|   3 | `USUBJID`     | Unique Subject Identifier               | Char    | —                               | Identifier         | **Req** | Derived        | 全局唯一受试者编号；须存在于 `DM.USUBJID`。                                                                                  |
|   4 | `MHSEQ`       | Sequence Number                         | **Num** | —                               | Identifier         | **Req** | Derived        | 受试者内唯一记录序号，可为任意有效数字；常用于 `SUPPMH`/`RELREC`。                                                               |
|   5 | `MHGRPID`     | Group ID                                | Char    | —                               | Identifier         | Perm    | Derived / Assigned | 受试者内将多条相关病史串联成一组（如同一疾病的症状开始与确诊行，Ex1 用 `"CHF"`）。不可替代 `MHCAT`/`MHSCAT`。                                         |
|   6 | `MHREFID`     | Reference ID                            | Char    | —                               | Identifier         | Perm    | CRF / Assigned | 内部或外部病史标识。                                                                                                    |
|   7 | `MHSPID`      | Sponsor-Defined Identifier              | Char    | —                               | Identifier         | Perm    | CRF            | 申办方自定义标识（如 Medical History CRF 行号），也可用于关联同一疾病的多种日期记录。                                                         |
|   8 | `MHTERM`      | Reported Term for the Medical History   | Char    | —                               | **Topic**          | **Req** | CRF            | 病史事件报告原文或 CRF 预印术语。预指定分组问题时可与 `MHCAT` 相同（v3.4 Ex5）。                                                            |
|   9 | `MHMODIFY`    | Modified Reported Term                  | Char    | —                               | Synonym Qualifier  | Perm    | Derived / Assigned | 若 SOP 允许为编码而修改 `MHTERM`，存放修改后文本；可为空。                                                                          |
|  10 | `MHDECOD`     | Dictionary-Derived Term                 | Char    | `*`                             | Synonym Qualifier  | Perm    | Derived        | 词典派生标准术语（MedDRA PT）。须在 Define-XML `ExternalCodeList` 声明词典名与版本。                                              |
|  11 | `MHEVDTYP`    | Medical History Event Date Type         | Char    | `(MHEDTTYP)`                    | Variable Qualifier | Perm    | CRF / Assigned | 指明 `MHSTDTC`/`MHENDTC` 对应的疾病日期侧面（`C124301`）。例：`"DIAGNOSIS"`、`"SYMPTOMS"`、`"RELAPSE"`、`"INFECTION"`。          |
|  12 | `MHCAT`       | Category for Medical History            | Char    | `*`                             | Grouping Qualifier | Perm    | CRF / Assigned | 预定义病史大类（如 `"CARDIAC"`、`"GENERAL MEDICAL HISTORY"`、`"RISK FACTORS"`）。不可全表填同一泛值 `"MEDICAL HISTORY"`。         |
|  13 | `MHSCAT`      | Subcategory for Medical History         | Char    | `*`                             | Grouping Qualifier | Perm    | CRF / Assigned | 进一步细分（常放 CRF 预印器官系统如 `RESPIRATORY`、`CNS`）。不同于词典 `MHBODSYS`。                                                  |
|  14 | `MHPRESP`     | Medical History Event Pre-Specified     | Char    | `(NY)`                          | Variable Qualifier | Perm    | Assigned / CRF | `"Y"` 表示该病史在 CRF 预先列出；自发自由文本报告时为空。                                                                            |
|  15 | `MHOCCUR`     | Medical History Occurrence              | Char    | `(NY)`                          | Record Qualifier   | Perm    | CRF            | 预指定病史是否曾经发生（`"Y"`/`"N"`）；自发报告为空。                                                                              |
|  16 | `MHSTAT`      | Completion Status                       | Char    | `(ND)`                          | Record Qualifier   | Perm    | CRF            | `"NOT DONE"` 表示预指定问题未问/未答（此时 `MHOCCUR` 必空）。                                                                    |
|  17 | `MHREASND`    | Reason Medical History Not Collected    | Char    | —                               | Record Qualifier   | Perm    | CRF            | `MHSTAT = "NOT DONE"` 时记录未收集原因。                                                                               |
|  18 | `MHBODSYS`    | Body System or Organ Class              | Char    | `*`                             | Record Qualifier   | Perm    | Derived        | 词典派生的分析用 SOC（MedDRA 多轴词典下可能不同于主 SOC）。                                                                         |
|  19 | `TAETORD`     | Planned Order of Element within Arm     | **Num** | —                               | **Timing**         | Perm    | Derived        | 评估所在元素在试验臂内的计划顺序号。                                                                                            |
|  20 | `EPOCH`       | Epoch                                   | Char    | `(EPOCH)`                       | **Timing**         | Perm    | Derived        | IG Notes：与病史事件开始时间关联的试验阶段（筛选期收集常填 `SCREENING`，须在 Spec 统一声明口径）。                                                 |
|  21 | `MHDTC`       | Date/Time of History Collection         | Char    | `ISO 8601 datetime or interval` | **Timing**         | Perm    | CRF            | 病史观察信息的收集日期时间（ISO 8601）。                                                                                      |
|  22 | `MHSTDTC`     | Start Date/Time of Medical History Event| Char    | `ISO 8601 datetime or interval` | **Timing**         | Perm    | CRF            | 病史事件开始日期时间（ISO 8601，允许部分日期）。                                                                                 |
|  23 | `MHENDTC`     | End Date/Time of Medical History Event  | Char    | `ISO 8601 datetime or interval` | **Timing**         | Perm    | CRF            | 病史事件结束日期时间（ISO 8601）；持续中可为空。                                                                                  |
|  24 | `MHDY`        | Study Day of History Collection         | **Num** | —                               | **Timing**         | Perm    | Derived        | 病史收集日相对 `DM.RFSTDTC` 的整数研究日，无第 0 天。                                                                           |
|  25 | `MHENRF`      | End Relative to Reference Period        | Char    | `(STENRF)`                      | **Timing**         | Perm    | CRF / Derived  | 病史结束相对研究参考期（`DM.RFSTDTC`~`RFENDTC`）的位置：`BEFORE`/`DURING`/`DURING/AFTER`/`AFTER`/`UNKNOWN`（**禁填 `ONGOING`**）。 |
|  26 | `MHENRTPT`    | End Relative to Reference Time Point    | Char    | `(STENRF)`                      | **Timing**         | Perm    | CRF            | 病史结束相对特定参考点 `MHENTPT` 的位置：`BEFORE`/`COINCIDENT`/`AFTER`/`ONGOING`/`UNKNOWN`（**禁填 `DURING`/`DURING/AFTER`**）。   |
|  27 | `MHENTPT`     | End Reference Time Point                | Char    | —                               | **Timing**         | Perm    | CRF / Assigned | `MHENRTPT` 指向的参考时间点描述或 ISO 8601 日期时间。例：`"2004-09-18"`、`"VISIT 2"`。                                            |

> **IG 原文表注说明**：¹ `*` 表示外部词典（MedDRA）或申办方自定义词表；圆括号为 CDISC/NCI 官方代码表。

---

## 4. 受控术语（CT）与 `MHPRESP` / `MHOCCUR` / `MHSTAT` 真值表

### 4.1 官方代码表

| 变量 | Codelist | NCI Code | Extensible | 合法取值与避坑提示 |
|---|---|---|---|---|
| `DOMAIN` | `DOMAIN` | `C66734` | Yes | 固定 `MH` |
| `MHEVDTYP` | `MHEDTTYP` | `C124301` | Yes | `DIAGNOSIS`、`SYMPTOMS` / `SYMPTOM ONSET`、`RELAPSE`、`INFECTION` 等（核对锁库版 `C124301` Submission Value） |
| `MHPRESP` / `MHOCCUR` | `NY` | `C66742` | **No** | `MHPRESP` 填 `Y` 或空；`MHOCCUR` 填 `Y`/`N` 或空 |
| `MHSTAT` | `ND` | `C66789` | **No** | 仅允许 `NOT DONE` 或空 |
| `EPOCH` | `EPOCH` | `C99079` | Yes | `SCREENING`、`TREATMENT`、`FOLLOW-UP` 等 |
| `MHENRF` | `STENRF` | `C66728` | **No** | **区间参考期合法值**：`BEFORE`、`DURING`、`DURING/AFTER`、`AFTER`、`UNKNOWN`（❌ 禁填 `ONGOING`/`COINCIDENT`） |
| `MHENRTPT` | `STENRF` | `C66728` | **No** | **点参考时间合法值**：`BEFORE`、`COINCIDENT`、`AFTER`、`ONGOING`、`UNKNOWN`（❌ 禁填 `DURING`/`DURING/AFTER`） |

### 4.2 预指定 vs 自发报告状态真值表（Assumption 4，PDF p.174）

| 业务场景 | `MHPRESP` | `MHOCCUR` | `MHSTAT` | `MHREASND` / `MHREASOC` |
|---|---|---|---|---|
| 自发自由文本报告发生了某病史 | *(空)* | *(空)* | *(空)* | *(空)* |
| 预指定病史问题，回答“发生/有” | `Y` | `Y` | *(空)* | *(空)* |
| 预指定病史问题，回答“未发生/无” | `Y` | `N` | *(空)* | 若收集未发生原因 → 追加 `MHREASOC` |
| 预指定病史问题，未问/未答 | `Y` | *(空)* | `NOT DONE` | `MHREASND` 填原因（如 `FORGOT TO ASK`） |
| 自发报告场景勾选“无病史” | **不建记录** | — | — | Assumption 4e 严禁提交“无病史”占位行 |

---

## 5. IG 3.4 官方 7 条 Assumptions 逐条精讲（PDF p.172–174）

| 编号 | 主题 | 官方规则核心内容与 Spec 落地要求 |
|---|---|---|
| **1** | 既往治疗归属 | 既往治疗（含既往用药与操作）应放入对应的 Interventions 类域（如 [[CM_合并用药]] 或 [[PR_操作与程序]]）。 |
| **2** | 描述与编码（2a–2e） | • **2a**：`MHTERM`（Req）记录原文或预印术语。<br>• **2b**：`MHMODIFY`（Perm）仅在 SOP 允许修改原文便于编码时填。<br>• **2c**：编码后 `MHDECOD` 填 PT，须在 Define-XML `ExternalCodeList` 声明词典名和版本。<br>• **2d**：`MHBODSYS` 填分析用 SOC（可能 ≠ 主 SOC）。<br>• **2e**：CRF 按预印系统收集且同时用词典编码时，**词典 SOC 放 `MHBODSYS`，CRF 预印系统放 `MHCAT`/`MHSCAT`**。 |
| **3** | 分类与分组（3a–3b） | • **3a**：`MHCAT`/`MHSCAT` 不得全表只填同一个泛值（如 `"MEDICAL HISTORY"`）；若包含 `"General Medical History"`，同表应存在其他 `MHCAT` 值（如 `"Allergy Medical History"`、`"Reproductive Medical History"`）。<br>• **3b**：`MHGRPID` 用于受试者内关联一组记录，**不可替代**跨受试者分组变量 `MHCAT`/`MHSCAT`。 |
| **4** | 预指定与无病史（4a–4e） | 详见第 4.2 节真值表。若全表都是自发报告，可省略 `MHPRESP`/`MHOCCUR`/`MHSTAT`/`MHREASND`。**4e**：自发报告勾选“无病史”时**不建记录**。 |
| **5** | 相对时间变量（5a–5b） | • **5a**：相对于 **DM 研究参考期（`RFSTDTC`~`RFENDTC`）** 的持续状态用 **`MHENRF`**（如 `DURING/AFTER`）；相对于**特定日期点**（如筛选访视日）的持续状态用 **`MHENRTPT` + `MHENTPT`**（如 `ONGOING` + `2004-09-18`）。<br>• **5b**：按需可追加额外 Timing 变量（如 `MHSTRF`）。 |
| **6** | 日期类型 `MHEVDTYP`（6a–6b） | • **6a**：仅当 CRF 明确指明日期代表哪一侧面（确诊/症状开始/复发等）时填 `MHEVDTYP`；笼统问“开始日期”则留空或省略该列。<br>• **6b**：同一事件若收集了 **2 个不同日期**（如症状开始日和确诊日），必须**拆成 2 条 MH 记录**，分别赋值 `MHEVDTYP`，并用相同 `MHSPID` 或 `MHGRPID` 串联。 |
| **7** | 通常不使用的限定词 | 可按需追加 Identifier/Timing/Events 限定词，但以下 14 个通常不用：`--SER`, `--ACN`, `--ACNOTH`, `--REL`, `--RELNST`, `--OUT`, `--SCAN`, `--SCONG`, `--SDISAB`, `--SDTH`, `--SHOSP`, `--SLIFE`, `--SOD`, `--SMIE`。 |

> [!warning] IG 3.4 原文 4 处复制粘贴/印刷笔误（看原文别被带偏！）
> 1. **Assumption 2d（p.173）**：误写 `"associated with the adverse event"`（应为 *medical history event*）。
> 2. **Assumption 4d（p.173）**：误写 `"if all medications were collected as free text"`（应为 *medical history events*）。
> 3. **Assumption 6b（p.174）**：误写 **`MHENDTYP = "DIAGNOSIS"`**（正确变量名是 **`MHEVDTYP`**）。
> 4. **Example 5 Row 1（p.178）**：误印 **`MHDTC = "2019-011-02"`**（多了一个 `0`，合法 ISO 8601 应为 **`2019-11-02`**）。

---

## 6. 核心难点剖析：`MHENRF` vs `MHENRTPT`/`MHENTPT`（Section 4.4.7）

很多初学者混淆这两组“持续中（Ongoing）”表达方式，记住 **“区间 vs 时间点”** 即可零出错：

| 对比维度 | `MHENRF`（End Relative to Reference **Period**） | `MHENRTPT` + `MHENTPT`（End Relative to Reference **Time Point**） |
|---|---|---|
| **锚定参照物** | **`DM.RFSTDTC` ~ `DM.RFENDTC`**（整个研究参考期**区间**） | 任意特定**时间点**（如筛选访视日、知情日、病史收集日 `MHDTC`） |
| **常见 CRF 问法** | `"Ongoing at Study Start?"`（研究开始时是否仍持续？） | `"Active / Ongoing at Screening Visit?"`（访视当天是否仍活动？） |
| **“持续中”取值** | **`DURING/AFTER`**（或 `DURING`） | **`ONGOING`**（`MHENTPT` 填参考点如 `2004-09-18` 或 `VISIT 1`） |
| **“已结束”取值** | **`BEFORE`** | **`BEFORE`**（`MHENTPT` 填参考点） |
| **绝对禁忌值** | ❌ **严禁填 `ONGOING` / `COINCIDENT`** | ❌ **严禁填 `DURING` / `DURING/AFTER`** |
| **官方案例出处** | Example 2（p.176） | Example 1（p.175）、Example 5（p.178）、Section 4.4.7 Ex1（p.44） |

> [!tip] 实战建议
> 当 `MHENDTC` **已知**时，优先保留 `MHENDTC`；是否同时派生 `MHENRF` 须在 Spec 明确并保持全表逻辑无矛盾（例如 `MHENDTC < DM.RFSTDTC` 必对应 `MHENRF = "BEFORE"`，绝不能填 `"DURING/AFTER"`）。

---

## 7. IG 3.4 官方全部 5 个 Examples 完整精编（含 v3.4 新增 Ex5）

### Example 1：一般病史（`MHENRTPT`/`MHENTPT`）+ 心脏病史双日期拆分（`MHEVDTYP`）〔IG p.175〕

**`mh.xpt`**

| Row | USUBJID | MHSEQ | MHGRPID | MHTERM | MHDECOD | MHEVDTYP | MHCAT | MHSCAT | MHBODSYS | MHSTDTC | MHENRTPT | MHENTPT |
|---:|---|---:|---|---|---|---|---|---|---|---|---|---|
| 1 | 123101 | 1 | | ASTHMA | Asthma | | GENERAL MEDICAL HISTORY | RESPIRATORY | Respiratory system disorders | | ONGOING | 2004-09-18 |
| 2 | 123101 | 2 | | FREQUENT HEADACHES | Headache | | GENERAL MEDICAL HISTORY | CNS | Central and peripheral nervous system disorders | | ONGOING | 2004-09-18 |
| 3 | 123101 | 3 | | BROKEN LEG | Bone fracture | | GENERAL MEDICAL HISTORY | OTHER | Musculoskeletal system disorders | | BEFORE | 2004-09-18 |
| 4 | 123101 | 4 | **CHF** | CONGESTIVE HEART FAILURE | Cardiac failure congestive | **SYMPTOM ONSET** | CARDIAC MEDICAL HISTORY | | Cardiac disorders | 2004-09-17 | | |
| 5 | 123101 | 5 | **CHF** | CONGESTIVE HEART FAILURE | Cardiac failure congestive | **DIAGNOSIS** | CARDIAC MEDICAL HISTORY | | Cardiac disorders | 2004-09-19 | | |

**要点解读**：Row 4–5 是同一个疾病（`CHF`）同时采集了症状开始日与确诊日 → 必须拆成 **2 行**，用 `MHEVDTYP` 区分日期侧面、用相同 **`MHGRPID = "CHF"`** 关联。

### Example 2：多模块病史 + `MHENRF` + 预指定危险因素〔IG p.175–176〕

**`mh.xpt`**

| Row | USUBJID | MHSEQ | MHTERM | MHDECOD | MHCAT | MHSCAT | MHPRESP | MHOCCUR | MHBODSYS | MHSTDTC | MHENRF |
|---:|---|---:|---|---|---|---|---|---|---|---|---|
| 1 | 123101 | 1 | ASTHMA | Asthma | GENERAL MEDICAL HISTORY | RESPIRATORY | | | Respiratory system disorders | | **DURING/AFTER** |
| 2 | 123101 | 2 | FREQUENT HEADACHES | Headache | GENERAL MEDICAL HISTORY | CNS | | | Central and peripheral nervous system disorders | | **DURING/AFTER** |
| 3 | 123101 | 3 | BROKEN LEG | Bone fracture | GENERAL MEDICAL HISTORY | OTHER | | | Musculoskeletal system disorders | | **BEFORE** |
| 4 | 123101 | 4 | ISCHEMIC STROKE | Ischaemic Stroke | STROKE HISTORY | | | | | 2004-09-17T07:30 | |
| 5 | 123101 | 5 | DIABETES | Diabetes mellitus | RISK FACTORS | | **Y** | **Y** | | | |
| 6 | 123101 | 6 | HYPERCHOLESTEROLEMIA | Hypercholesterolemia | RISK FACTORS | | **Y** | **Y** | | | |
| 7 | 123101 | 7 | HYPERTENSION | Hypertension | RISK FACTORS | | **Y** | **Y** | | | |
| 8 | 123101 | 8 | TIA | Transient ischaemic attack | RISK FACTORS | | **Y** | **N** | | | |

### Example 3：预指定病史清单 + 未回答（`NOT DONE`）〔IG p.176–177〕

节选展示 `101003`（`101002` 同结构，全部有 `Y`/`N` 回答）：

| Row | USUBJID | MHSEQ | MHTERM | MHDECOD | MHPRESP | MHOCCUR | MHSTAT | MHREASND | VISITNUM | VISIT | MHDTC | MHDY |
|---:|---|---:|---|---|---|---|---|---|---:|---|---|---:|
| 6 | 101003 | 1 | HISTORY OF EARLY CORONARY ARTERY DISEASE (<55 YEARS OF AGE) | Coronary Artery Disease | Y | Y | | | 1 | SCREEN | 2006-05-03 | -3 |
| 7 | 101003 | 2 | CONGESTIVE HEART FAILURE | Congestive Heart Failure | Y | N | | | 1 | SCREEN | 2006-05-03 | -3 |
| 8 | 101003 | 3 | PERIPHERAL VASCULAR DISEASE | Peripheral Vascular Disease | Y | Y | | | 1 | SCREEN | 2006-05-03 | -3 |
| 9 | 101003 | 4 | TRANSIENT ISCHEMIC ATTACK | Transient Ischemic Attack | Y | N | | | 1 | SCREEN | 2006-05-03 | -3 |
| 10 | 101003 | 5 | ASTHMA | Asthma | Y | *(空)* | **NOT DONE** | **FORGOT TO ASK** | 1 | SCREEN | 2006-05-03 | -3 |

### Example 4：糖尿病分型（预指定 `Y`/`N` + 条件性 `MHEVDTYP`）〔IG p.177〕

| Row | USUBJID | MHSEQ | MHTERM | MHDECOD | MHEVDTYP | MHCAT | MHPRESP | MHOCCUR | MHDTC | MHSTDTC |
|---:|---|---:|---|---|---|---|---|---|---|---|
| 1 | XYZ-001-001 | 1 | TYPE 1 DIABETES MELLITUS | Type 1 diabetes mellitus | **DIAGNOSIS** | DIABETES | Y | Y | 2010-09-26 | 2010-03-25 |
| 2 | XYZ-001-001 | 2 | TYPE 2 DIABETES MELLITUS | Type 2 diabetes mellitus | *(空)* | DIABETES | Y | N | 2010-09-26 | |
| 3 | XYZ-001-002 | 1 | TYPE 1 DIABETES MELLITUS | Type 1 diabetes mellitus | *(空)* | DIABETES | Y | N | 2010-10-26 | |
| 4 | XYZ-001-002 | 2 | TYPE 2 DIABETES MELLITUS | Type 2 diabetes mellitus | **DIAGNOSIS** | DIABETES | Y | Y | 2010-10-26 | 2010-04-25 |

**要点解读**：回答为 `N` 的行没有发生日期，因此 **`MHEVDTYP` 必须留空**！

### Example 5（**SDTMIG v3.4 新增！**）：预指定病史分组 + `-P6M` 回溯区间〔IG p.177–178〕

场景：询问受试者**过去 6 个月内**是否发生过**呼吸道感染**（组问题）；若有（`MHOCCUR='Y'`），再逐项收集具体感染事件。
*(注：Row 1 原文笔误 `2019-011-02` 已更正为合法 ISO 8601 `2019-11-02`)*

**`mh.xpt`**

| Row | STUDYID | DOMAIN | USUBJID | MHSEQ | MHTERM | MHCAT | MHPRESP | MHOCCUR | MHDTC | MHENDTC | MHDY | **MHEVLINT** | MHENRTPT | MHENTPT |
|---:|---|---|---|---:|---|---|---|---|---|---|---:|---|---|---|
| 1 | XYZ234 | MH | 203 | 1 | RESPIRATORY INFECTIONS | RESPIRATORY INFECTIONS | **Y** | **N** | 2019-11-02 | | -2 | **-P6M** | | |
| 2 | XYZ234 | MH | 204 | 1 | RESPIRATORY INFECTIONS | RESPIRATORY INFECTIONS | **Y** | **Y** | 2019-12-08 | | -1 | **-P6M** | | |
| 3 | XYZ234 | MH | 204 | 2 | COMMON COLD | RESPIRATORY INFECTIONS | | | 2019-12-08 | | -1 | **-P6M** | BEFORE | 2019-12-08 |
| 4 | XYZ234 | MH | 204 | 3 | BRONCHITIS | RESPIRATORY INFECTIONS | | | 2019-12-08 | 2019-10-20 | -1 | **-P6M** | | |

**要点解读（v3.4 核心示范）**：
- **组问题表示法**：`MHTERM` 与 `MHCAT` 取相同值 `"RESPIRATORY INFECTIONS"`（配合 `MHPRESP = "Y"`、`MHOCCUR = "N"/"Y"`），表示这是一个**预先指定的病史分组问题**（Section 4.5 规则）。
- **子事件表示法**：Row 3–4 是触发 `MHOCCUR = "Y"` 后展开收集的具体自发报告感染（`MHPRESP`/`MHOCCUR` 留空），归属同一 `MHCAT = "RESPIRATORY INFECTIONS"`。
- **回溯区间借用变量**：`MHEVLINT = "-P6M"`（负号代表收集日 `MHDTC` 往前 6 个月）。
- **补充 `MHREASOC` 说明**：IG 原文 Example 5 未直接列 `MHREASOC`，但若 CRF 额外收集了预指定病史未发生（如 Row 1 `MHOCCUR = "N"`）的原因，在 v3.4 中可追加 SDTM v2.0 晋升的 **`MHREASOC`**（`--REASOC`）表达。

---

## 8. Spec 撰写与 SAS 编程派生实战手册

### 8.1 编写 MH Spec 的 5 张表必检清单

| Spec 工作表 | 必检项 |
|---|---|
| **`Datasets`** | Dataset=`MH`、Label=`Medical History`、Class=`EVENTS`、Structure=`One record per medical history event per subject`、Repeating=`Yes`；说明 `MHSEQ` 保证行唯一性。 |
| **`Variables`** | 27 个标准变量物理顺序逐字对齐；如追加完整 MedDRA 10 个层级变量或 `MHEVLINT`/`MHREASOC`，须标注 `Additional` 并保持与 `.xpt` 物理列顺序一致；`MHSEQ`/`TAETORD`/`MHDY`（及 MedDRA `*CD`）为 `Num`。 |
| **`Methods`** | 写明 `MH` vs `AE` 时间截断边界、`MHEVDTYP` 拆行规则、`MHENRF` 与 `MHENRTPT`/`MHENTPT` 选择口径、`MHDY` 无第 0 天公式、部分日期处理原则。 |
| **`CodeLists`** | 绑定 `(MHEDTTYP)` `C124301`、`(NY)`、`(ND)`、`(EPOCH)`、`(STENRF)`；若使用 MedDRA，必须在 **ExternalCodeList** 中声明字典名与版本号。 |
| **`ValueLevel`（`SUPPMH`）** | 若存在 `MHTERM` 超 200 字符或额外限定词（如 `MHTERM1`/`MHTERM2`），在 `SUPPMH` 定义（`IDVAR = MHSEQ`）。 |

### 8.2 SAS 派生与逻辑自检模板

```sas
/* 1. 清洗与预指定逻辑处理 */
data mh_pre;
    length mhoccur $1 mhstat $8 mhreasnd $200 mhenrf $20; /* 首次赋值前显式声明长度，防止空字面量导致 'NOT DONE' 被截成 'N' */
    set raw.mh;
    mhterm = compbl(tranwrd(tranwrd(mhterm_raw, '0D'x, ' '), '0A'x, ' '));
    /* 自发报告场景排除 "NO MEDICAL HISTORY" 占位行（Assumption 4e） */
    if missing(mhpresp) and upcase(strip(mhterm)) in ('NO MEDICAL HISTORY', 'NONE') then delete;

    /* 预指定三态校验 */
    /* raw_asked 是源表的明确询问标志，N 表示确认未问。空白、未知及非法回答另核。 */
    if upcase(strip(mhpresp))='Y' then do;
        call missing(mhoccur,mhstat);
        if upcase(raw_asked)='N' and missing(mhoccur_raw) then mhstat='NOT DONE';
        else if upcase(raw_asked) ne 'N' and upcase(strip(mhoccur_raw)) in ('Y','N') then do;
            mhoccur=upcase(strip(mhoccur_raw));
            call missing(mhreasnd);
        end;
        else do;
            call missing(mhreasnd);
            put 'WARNING: 询问状态或病史回答待核。' usubjid= raw_asked= mhoccur_raw=;
        end;
    end;

    /* 持续中相对参考期（示例：研究开始时是否持续） */
    if missing(mhendtc) then do;
        if upcase(strip(ongoing_at_start)) = 'Y' then mhenrf = 'DURING/AFTER';
        else if upcase(strip(ongoing_at_start)) = 'N' then mhenrf = 'BEFORE';
    end;

    /* MHDY 计算（相对 DM.RFSTDTC，无第 0 天，部分日期不计算） */
    if prxmatch('/^\d{4}-\d{2}-\d{2}(T([01]\d|2[0-3])(:[0-5]\d(:[0-5]\d(\.\d{1,6})?)?)?(Z|[+-]((0\d|1[0-3]):[0-5]\d|14:00))?)?$/', strip(mhdtc)) and prxmatch('/^\d{4}-\d{2}-\d{2}(T([01]\d|2[0-3])(:[0-5]\d(:[0-5]\d(\.\d{1,6})?)?)?(Z|[+-]((0\d|1[0-3]):[0-5]\d|14:00))?)?$/', strip(rfstdtc)) then do;
        _dt = input(substr(strip(mhdtc), 1, 10), ?? yymmdd10.);
        _rf = input(substr(strip(rfstdtc), 1, 10), ?? yymmdd10.);
        if not missing(_dt) and not missing(_rf) then
            mhdy = _dt - _rf + (_dt >= _rf);
    end;
run;

/* 2. 排序生成唯一 MHSEQ */
proc sort data=mh_pre;
    by studyid usubjid mhcat mhterm mhstdtc mhevdtyp;
run;
data mh;
    set mh_pre;
    by studyid usubjid;
    if first.usubjid then mhseq = 0;
    mhseq + 1;
run;
```

---

## 9. 与其他域的跨表一致性勾稽矩阵

| 关联域 | 关键勾稽规则（QC 必查） |
|---|---|
| [[DM_人口学]] | `MH.USUBJID ⊆ DM.USUBJID`；`MHDY` 以 `DM.RFSTDTC` 为 Day 1 基准；`MHSTDTC` 通常早于 `DM.RFSTDTC`（按方案时间边界）。 |
| [[AE_不良事件]] | 核查 `MH` 与 `AE` 是否存在完全相同术语且日期重叠的重复记录；若属“基线存在、入组后加重”，`MH` 留基线、`AE` 记加重，必要时 `RELREC` 关联。 |
| [[CM_合并用药]] | 既往用药（如因高血压服药）在 `CM`，对应疾病在 `MH`；`CM.CMINDC` 可与 `MH.MHTERM`/`MHDECOD` 呼应。 |
| [[PR_操作与程序]] | 既往手术核查是否与 `MH` 双重作为主记录提交（同一手术应二选一或通过 `RELREC` 说明）。 |
| [[SC_受试者特征]] | 吸烟、饮酒等个人特征若放在 `SC`，核查未在 `MH` 重复建行。 |
| [[SUPP_补充限定]] | `SUPPMH` 的 `RDOMAIN='MH'`、`IDVAR='MHSEQ'`、`IDVARVAL` 精确匹配 `MH.MHSEQ`。 |
| [[RELREC_记录关系]] | `MH` 与 `AE`（基线/加重）、`MH` 与 `CM`（适应症）可用 `RELREC` 关联。 |

---

## 10. 常见错误清单 + Pinnacle 21 核查对照与 cSDRG 解释模板

### 10.1 高频错误快速自查表

| 类别 | 典型错误 | 正确做法 |
|---|---|---|
| **定位** | 把入组后新发 AE 误放入 `MH`；或把既往药/手术混塞进 `MH` | 入组后新发/加重进 `AE`；药物进 `CM`；操作按规则进 `PR` |
| **占位行** | 自发报告场景写入 `MHTERM = "NO MEDICAL HISTORY"` | 严格删除（Assumption 4e）；只有预指定清单项才填 `MHOCCUR = "N"` |
| **分类** | `MHCAT` 全表只填 `"MEDICAL HISTORY"`；或把词典 SOC 抄进 `MHCAT` | `MHCAT` 体现不同 CRF 模块；`MHBODSYS` 放词典 SOC（Assumption 2e & 3a） |
| **日期类型** | 同一疾病有症状开始与确诊两日期却只留一个 | 拆成 **2 行**，`MHEVDTYP` 区分，`MHGRPID`/`MHSPID` 关联 |
| **日期类型** | `MHOCCUR = "N"` 的行却填了 `MHEVDTYP = "DIAGNOSIS"` | 无事件日期时 `MHEVDTYP` 必空（Example 4） |
| **相对时间** | `MHENRF` 填 `ONGOING`；或 `MHENRTPT` 填 `DURING/AFTER` | 区间用 `DURING/AFTER`（`MHENRF`）；点时间用 `ONGOING`（`MHENRTPT`） |
| **相对时间** | 持续中病史被强行填锁库日作为 `MHENDTC` | 保持 `MHENDTC` 空，用 `MHENRF`/`MHENRTPT` 表达 |
| **日期** | 部分日期补成 `01`；`MHENDTC < MHSTDTC`；`MHDY = 0` | 保留原精度、严查起止顺序、无第 0 天 |
| **预指定** | `MHPRESP = "Y"` 但 `MHOCCUR` 和 `MHSTAT` 双空；或 `NOT DONE` 同时有 `MHOCCUR` | 严格遵循第 4.2 节真值表 |
| **变量** | 误用不存在的标准变量 `MHSTTPT`/`MHSTRTPT`/`MHENDTYP` | `MH` 仅标准含 `MHEN*`；日期类型是 **`MHEVDTYP`** |

### 10.2 高频 Pinnacle 21（SDTMIG 3.4）核查提示与 cSDRG 说明模板

| 检查点（编号与级别以目标 P21 规则库为准） | 常见触发原因 | 是真错吗？ / 标准处理与 cSDRG 话术 |
|---|---|---|
| `MHTERM` 为空 | 仅填 `MHDECOD` 漏填 `MHTERM` | **真错，必改**。`MHTERM` 为 Req 必填。 |
| `CT2001`（非可扩展码表术语检查：`MHENRF`/`MHENRTPT` 违规；具体规则号与级别以目标 P21 规则库为准） | 混用 `ONGOING` 与 `DURING/AFTER` | **真错，必改**。严格对照第 6 节区间 vs 时间点规则。 |
| `MHENDTC < MHSTDTC` | 结束日期早于开始日期 | **真错，必改**。回溯 EDC 修正或发 Query。 |
| 受试者引用完整性检查点（`USUBJID` 不在 `DM` 中；具体规则号以目标 P21 规则库为准） | 孤儿受试者 | **真错，必改**。补齐 `DM` 或修正过滤条件。 |
| 重复 Key 提示（相同 `USUBJID`+`MHDECOD`） | ① 同一疾病双日期拆行（`MHEVDTYP` 不同）；② 不同原文映射到同一 PT；③ 真重复 | ①② 属**合法情形**，在 cSDRG 说明重复 `MHDECOD` 的临床原因并注明由 `MHSEQ` 保证唯一；③ 真重复必去重。 |
| MedDRA ExternalCodeList 缺失 | 填了 `MHDECOD`/`MHLLT`/`MHBODSYS` 却未在 Define 声明 MedDRA 版本 | **真错，必改**。在 Define-XML `ExternalCodeList` 补齐字典名与版本号。 |
| `MHDY` 不一致 | 出现 `0` 或跨日算错 | **真错，必改**。复核研究日公式。 |

---

## 11. SDTMIG v3.4 vs v3.3 完整差异清单（含 Appendix E p.456）

| 变更项 | SDTMIG v3.3 | SDTMIG v3.4 | Spec 升级动作 |
|---|---|---|---|
| **新增 Example 5** | 仅 Example 1–4 | **新增 Example 5**（PDF p.177–178）：演示预指定病史分组（`MHTERM = MHCAT = "RESPIRATORY INFECTIONS"`、`MHPRESP`/`MHOCCUR`）+ **`MHEVLINT = "-P6M"`** + `MHENRTPT`/`MHENTPT` | 若存在“过去 N 个月是否发生过某类疾病”清单式收集，直接照搬 Example 5 模式建模。 |
| **`--REASOC` 晋升标准概念** | 仅作补充限定词 | SDTM v2.0 / IG v3.4 Appendix E（p.454–455）明确 `--REASOC` 晋升为**预指定 Events/Interventions 的 `--OCCUR` 原因标准变量** | 如 CRF 收集了 `MHOCCUR = "N"`（或 `"Y"`）的原因，可按需在 MH 追加 `MHREASOC` 并在 Define 声明（不在 27 标准表内）。 |
| **FA Example 3 迁移至 MH** | 症状发生与严重度放 `FA` | Appendix E p.457 说明：RA 症状发生与严重度改放 **`MH`**，晨僵平均时长改放 **`SUPPMH`** | 设计类风湿/慢性症状基线采集时参考新口径。 |
| **ISO 8601 格式说明** | 笼统写 `ISO 8601` | 细化为 **`ISO 8601 datetime or interval`** | 同步更新 Variables Spec 格式列与 Define-XML。 |
| **数据集结构 / 27 标准变量 / Key** | 27 变量、Req 5 / Perm 22、`STUDYID, USUBJID, MHDECOD` | 不变 | TS 中更新 `SDTIGVER=3.4`、`SDTMVER=2.0`。 |

项目级全库版本差异见 [[10_版本差异_v3.3与v3.4]]。

---

## 12. 原文页码速查与进阶自测题

### 12.1 原文页码速查（`SDTMIG_v3.4.pdf`）

| 内容 | PDF 页码 |
|---|---|
| MH 变量规范表（Specification，27 变量） | 171–172 |
| MH Assumptions 1–7（含真值表与 `MHEVDTYP` 规则） | 172–174 |
| Example 1（`MHENRTPT`/`MHENTPT` + 双日期 `CHF`） | 175 |
| Example 2（多模块 + `MHENRF` + 危险因素） | 175–176 |
| Example 3（预指定清单 + `MHSTAT = NOT DONE`） | 176–177 |
| Example 4（糖尿病分型 + 条件性 `MHEVDTYP`） | 177 |
| **Example 5（v3.4 新增：预指定分组 + `MHEVLINT = -P6M`）** | 177–178 |
| 相对时间点规则（Section 4.4.7 Example 1: Medical History） | 43–44 |
| Appendix E（v3.4 相对 v3.3 MH 修订历史 & `--REASOC`） | 454, 456, 457, 459 |

### 12.2 进阶自测题（8 题，点击展开答案）

> [!question]- 题 1：SDTMIG v3.4 给 `MH` 域新增的 Example 5 演示了什么场景？其中 `MHTERM` 和 `MHCAT` 有什么特殊之处？
> 演示了询问受试者**过去 6 个月内是否发生过某组病史**（`MHEVLINT = "-P6M"`）的预指定采集方式。其特殊之处在于 **`MHTERM` 与 `MHCAT` 取相同值 `"RESPIRATORY INFECTIONS"`**（配合 `MHPRESP = "Y"`、`MHOCCUR = "Y"/"N"`），表明提问对象是一组疾病而非单一病名；若回答 `Y`，具体感染（如 `COMMON COLD`）再作为独立子记录展开（`MHPRESP`/`MHOCCUR` 空）。

> [!question]- 题 2：受试者入组前就有高血压（2018 年确诊），入组治疗第 3 周高血压突然加重并被研究者判定为 AE。`MH` 和 `AE` 怎么记录？
> `MH` **保留** 2018 年高血压基线记录（`MHENDTC` 空，`MHENRF = "DURING/AFTER"` 或 `MHENRTPT = "ONGOING"`）；`AE` **新增**一条“高血压加重”不良事件记录。两者可用 `RELREC` 关联，不能互相替代或混入同一域。

> [!question]- 题 3：受试者 CRF 上对充血性心衰（CHF）同时采集了“症状开始日期”和“确诊日期”。在 `MH` 里应该建几行？用哪些变量关联与区分？
> 建 **2 行**（Assumption 6b）：一行 `MHEVDTYP = "SYMPTOM ONSET"`（填症状开始日），另一行 `MHEVDTYP = "DIAGNOSIS"`（填确诊日）；两行使用相同的 **`MHGRPID`**（如 `"CHF"`）或 **`MHSPID`** 串联。

> [!question]- 题 4：`MHENRF = "ONGOING"` 和 `MHENRTPT = "DURING/AFTER"` 哪个合规？为什么？
> **两个都违规！** `MHENRF` 相对的是 **研究参考期区间**（`RFSTDTC`~`RFENDTC`），持续中应填 **`DURING/AFTER`**（禁填 `ONGOING`）；`MHENRTPT` 相对的是 **特定时间点**（`MHENTPT`），持续中应填 **`ONGOING`**（禁填 `DURING`/`DURING/AFTER`）（Section 4.4.7）。

> [!question]- 题 5：CRF 在自由文本病史页有一个勾选框“无任何既往病史”，某受试者勾选了它。应该在 `mh.xpt` 中写一条 `MHTERM = "NO MEDICAL HISTORY"` 吗？
> **严禁！** Assumption 4e 明确规定：自由文本（自发报告）收集场景下，**不要为“无病史”创建 MH 记录**。只有预指定清单问题才使用 `MHPRESP = "Y"`、`MHOCCUR = "N"`。

> [!question]- 题 6：预指定病史清单中“哮喘”这一项漏问了（没有回答），`MHPRESP`、`MHOCCUR`、`MHSTAT`、`MHREASND` 分别填什么？
> `MHPRESP = "Y"`、**`MHOCCUR` 留空**、`MHSTAT = "NOT DONE"`、`MHREASND = "FORGOT TO ASK"`（见 Example 3 Row 10）。

> [!question]- 题 7：如果监管提交要求 `MH` 包含完整 MedDRA 词典层级编码，除标准表已有的 `MHDECOD` 和 `MHBODSYS` 外，还需要成对追加哪些变量？
> 需要按 Events 类规则追加 10 个变量：`MHLLT`/`MHLLTCD`、`MHPTCD`、`MHHLT`/`MHHLTCD`、`MHHLGT`/`MHHLGTCD`、`MHBDSYCD`、`MHSOC`/`MHSOCCD`（全部 `*CD` 为 `Num` 型），并在 Define-XML 的 `ExternalCodeList` 声明 MedDRA 词典名和版本。

> [!question]- 题 8：`MHCAT` 和 `MHBODSYS` 都可能出现“呼吸系统”字样，能不能互相复制？
> **不能。** `MHCAT`/`MHSCAT` 来自 **CRF 预定义的模块/器官系统**（研究者录入分类）；`MHBODSYS` 来自 **标准词典（如 MedDRA）编码派生的 SOC**（Assumption 2e & 3a）。二者来源不同且常常不一致，严禁混用。

---

## 相关笔记

- [[00_SDTM教程总索引]]
- [[03_域的分类与数据集结构]]
- [[04_变量角色与Core属性]]
- [[05_变量命名与派生规则]]
- [[06_日期时间与ISO8601]]
- [[07_受控术语与编码]]
- [[AE_不良事件]]
- [[CM_合并用药]]
- [[PR_操作与程序]]
- [[SC_受试者特征]]
- [[DM_人口学]]
- [[DS_处置]]
- [[SUPP_补充限定]]
- [[RELREC_记录关系]]
- [[09_DefineXML与Pinnacle21]]
- [[10_版本差异_v3.3与v3.4]]
