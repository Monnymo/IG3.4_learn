---
title: DV 方案偏离（Protocol Deviations）
tags:
  - SDTM
  - SDTMIG34
  - 事件类
  - DV
  - Spec参考
category: 事件类域
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
related:
  - "[[00_SDTM教程总索引]]"
  - "[[DS_处置]]"
  - "[[IE_未满足入排标准]]"
  - "[[AE_不良事件]]"
  - "[[CM_合并用药]]"
  - "[[EX_暴露]]"
  - "[[HO_医疗接触]]"
  - "[[DM_人口学]]"
  - "[[TA_试验臂]]"
  - "[[SUPP_补充限定]]"
  - "[[RELREC_记录关系]]"
  - "[[09_DefineXML与Pinnacle21]]"
  - "[[10_版本差异_v3.3与v3.4]]"
created: 2026-12-06
updated: 2026-12-20
---

# DV 方案偏离（Protocol Deviations）

> [!summary] 定位：写 DV Spec 的单点参考手册（无需再翻 IG 3.4）
> - DV 专门记录研究过程中**实际收集到的**方案偏离/违背（Protocol Deviations & Violations），**一条偏离一行**；它**不是**分析阶段从数据推导出来的偏离，也**不是**筛选期入排失败记录。
> - 本文档完整收录 **SDTMIG v3.4 Section 6.2.7（PDF 第 178–179 页）** 及 **Appendix E（p.456）** 的全部元数据、**16 个标准变量逐字规范**（突出 **v3.4 修正 `DVENDY` Label 为 `Study Day of End of Deviation Event`**）、**3 条 Assumptions**（修正引用 **Events qualifiers**）、**官方 Example 1**、**`DVTERM` vs `DVDECOD` 实务映射、Spec/SAS 实战与 P21/cSDRG 对照**。
> - Excel 可直接复制粘贴的 Spec 模板：[DV_Variables_IG34.csv](../11_Spec模板库/DV_Variables_IG34.csv)（16 标准变量 + 2 常见借用 Timing 变量 `DVDTC`/`DVDY`）。

分类：事件类域 ｜ 总索引：[[00_SDTM教程总索引]] ｜ 相关：[[DS_处置]]、[[IE_未满足入排标准]]、[[AE_不良事件]]、[[CM_合并用药]]、[[EX_暴露]]、[[SUPP_补充限定]]、[[RELREC_记录关系]]

---

## 1. DV 定位与边界（放什么 / 不放什么）

DV（Protocol Deviations，方案偏离）对应 ICH E3 Section 10.2 对临床研究报告中方案偏离的记录要求，回答四个核心问题：
1. **偏离了什么**：`DVTERM`（报告原文）、`DVDECOD`（标准化编码术语）。
2. **属于哪一类**：`DVCAT`（大类）、`DVSCAT`（子类）。
3. **什么时候发生/持续多久**：`DVSTDTC`（开始/发生日期时间）、`DVENDTC`（结束日期时间，持续偏离时填）、`DVSTDY`/`DVENDY`。
4. **发生在哪个研究阶段**：`EPOCH`、`TAETORD`。

| ✅ 放 DV | ❌ 不放 DV（应放哪里） |
|---|---|
| 随机/首次给药后，CRF、监查报告或偏离日志**实际收集到**的方案偏离/违背 | 筛选期未满足入排标准（Entry Criteria Not Met） → [[IE_未满足入排标准]] |
| 执行层面偏离：IVRS 未呼叫、访视漏做/超窗（已收集确认）、给药剂量错误 | 因重大偏离导致退出研究或停药的**处置状态** → [[DS_处置]]（`DSDECOD = PROTOCOL VIOLATION`） |
| 用药层面偏离：使用了方案禁用合并用药 | 偏离导致的医学不良事件/严重程度 → [[AE_不良事件]] |
| 方案明确规定“首次给药后违反入排标准属于方案违背”的事件（Assumption 2） | 未经临床/监查确认、仅在统计编程阶段**推导出来**的疑似偏离 → 分析层（ADaM/Listing），不进 DV |
| 经临床/监查确认并录入偏离管理系统的重大/轻微偏离 | 住院、急诊等医疗接触本身 → [[HO_医疗接触]]；既往病史 → [[MH_病史]] |

**DV、IE、DS 三者核心边界对照**

| 维度 | `DV`（方案偏离） | `IE`（未满足入排标准） | `DS`（处置） |
|---|---|---|---|
| **记录什么** | 研究过程中实际收集的方案偏离/违背 | 筛选期未满足的入选/排除标准 | 受试者的研究状态/里程碑 |
| **典型例子** | 访视 3 剂量 <15 mg、服用阿司匹林（禁用药） | 不符合入选标准第 3 条（`TI` 对应） | 随机、完成、因偏离退出、失访、死亡 |
| **发生时间** | 通常在随机/首次给药后 | 筛选期（入组前） | 全研究期 |
| **是否含 `--SEV`/`--SER`** | **否**（Assumption 3 明确一般不使用） | 否 | 否 |
| **关联方式** | 可用 [[RELREC_记录关系]] 关联 `DS`/`AE`/`CM`/`EX` | 与 `DM.ARMNRS = SCREEN FAILURE` 核对 | 可用 `RELREC` 关联 `DV`/`AE` |

> [!important] 为什么“首次给药后违反入排标准”可以进 DV？
> Assumption 2 明确区分了两种情况：
> - **筛选期**发现不符合入排标准 → 只进 [[IE_未满足入排标准]]，**不进 DV**。
> - **入组/首次给药后**才发现违反某条入排标准，且方案将其界定为方案违背（Protocol Violation） → 该违背事件进 **DV**（`DVDECOD` 常用 `"SELECTION CRITERIA NOT MET"`）；是否同时保留 `IE` 筛选记录按项目数据管理规则统一并在 cSDRG 说明。

---

## 2. 数据集级元数据与物理结构（Datasets Spec 直接抄）

### 2.1 `Datasets` 表标准元数据

| 元数据属性 | 标准取值 | 备注 |
|---|---|---|
| Dataset Name | `DV` | 域缩写大写 |
| Filename | `dv.xpt` | SAS Transport V5 文件名小写 |
| Dataset Label | `Protocol Deviations` | ≤40 字符 |
| Class | `EVENTS` | 事件类域 |
| Structure | `One record per protocol deviation per subject` | 每个受试者的每条方案偏离一行 |
| Purpose | `Tabulation` | 制表数据集 |
| Repeating | `Yes` | 同一受试者可有多条 |
| IsReferenceData | `No` | 受试者级数据 |
| Primary Keys | `STUDYID`, `USUBJID`, `DVTERM`, `DVSTDTC` | 取自 IG 3.4 `ALL_Datasets` 结构 Key（PDF p.18/结构表）；行唯一性另由 `DVSEQ` 保证 |
| 排序建议 | `USUBJID`, `DVSEQ`（或 `USUBJID`, `DVSTDTC`, `DVSEQ`） | |
| 配套数据集 | `SUPPDV`（`suppdv.xpt`） | 存放重大/轻微标志、纠正措施、发现日期等补充信息；有则交、无则不交 |
| 标准变量总数 | **16 个** | **Req 5 / Exp 0 / Perm 11**；**Char 12 / Num 4**（`DVSEQ`/`TAETORD`/`DVSTDY`/`DVENDY` 为 Num） |

> [!note] DV 没有 `Exp` 变量！
> 16 个标准变量中除了 5 个 `Req`（`STUDYID`/`DOMAIN`/`USUBJID`/`DVSEQ`/`DVTERM`），其余 11 个（含 `DVDECOD`/`DVSTDTC`/`DVENDTC`/`DVSTDY`/`DVENDY`）在 IG 3.4 规范表中全部为 **`Perm`**。实际临床提交中强烈建议收集并填充 `DVSTDTC` 与 `DVSTDY`。

### 2.2 允许追加的常见变量（Assumption 3）

DV 规范表不含收集/发现日期，但 Assumption 3 允许按需添加任何 Identifier、Timing 变量或适用 Events 类限定词。项目中最常借用的两个 Timing 变量如下：

| 变量名 | 官方 Variable Label | Type | Role | 用途说明 |
|---|---|---|---|---|
| `DVDTC` | `Date/Time of Collection` | Char | Timing | 方案偏离信息的收集/发现日期时间（ISO 8601），**不可替代 `DVSTDTC`** |
| `DVDY` | `Study Day of Collection` | Num | Timing | 收集/发现日相对 `DM.RFSTDTC` 的研究日（无第 0 天） |

> [!danger] DV 通常**不使用**的 24 个 Events 类限定词（Assumption 3，v3.4 勘误）
> `--PRESP`, `--OCCUR`, `--STAT`, `--REASND`, `--BODSYS`, `--LOC`, `--SEV`, `--SER`, `--ACN`, `--ACNOTH`, `--REL`, `--RELNST`, `--PATT`, `--OUT`, `--SCAN`, `--SCONG`, `--SDISAB`, `--SDTH`, `--SHOSP`, `--SLIFE`, `--SOD`, `--SMIE`, `--CONTRT`, `--TOXGR`。（注：原文 `p.179` 列出以上 24 个词干，严禁给 DV 自造 `DVSEV`、`DVSER`、`DVACN`、`DVREL`、`DVOCCUR`。）

---

## 3. 16 个标准变量全量规范表（Variables Spec 直接抄）

### 3.1 功能分组速记导航（3 组共 16 个）

| 分组 | 回答的问题 | 包含变量 | 数量 |
|---|---|---|---|
| ① 标识类（Identifier） | 哪个研究、哪位受试者、第几条偏离？ | `STUDYID`、`DOMAIN`、`USUBJID`、`DVSEQ`、`DVREFID`、`DVSPID` | 6 |
| ② 主题与分类（Topic & Qualifiers） | 偏离原文是什么、标准编码、属于哪类？ | `DVTERM`、`DVDECOD`、`DVCAT`、`DVSCAT` | 4 |
| ③ 时间类（Timing） | 何时发生/结束、研究第几天、哪个阶段？ | `TAETORD`、`EPOCH`、`DVSTDTC`、`DVENDTC`、`DVSTDY`、`DVENDY` | 6 |

### 3.2 官方物理顺序 16 变量逐字规范表

> 写 Excel Spec 想整列复制粘贴？直接打开：[DV_Variables_IG34.csv](../11_Spec模板库/DV_Variables_IG34.csv)（UTF-8 with BOM，Windows Excel 双击不乱码）。

> 表中 Origin 为可能的数据来源或处理方式。按实际采集与派生流程选择。Define-XML 2.1 分开记录 Type 和适用的 Source，例如供应商采集的数据用 `Type="Collected"`、`Source="Vendor"`，不直接照抄含斜杠的简写。

|   # | Variable Name | 官方 Variable Label                       | Type    | CT / Codelist / Format¹         | Role               | Core    | Spec 常用 Origin      | 中文释义与 CDISC Notes 完整细则                                                                                                                                            |
| --: | ------------- | --------------------------------------- | ------- | ------------------------------- | ------------------ | ------- | ------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------- |
|   1 | `STUDYID`     | Study Identifier                        | Char    | —                               | Identifier         | **Req** | Protocol            | 研究唯一编号；全库一致。                                                                                                                                                      |
|   2 | `DOMAIN`      | Domain Abbreviation                     | Char    | `DV`                            | Identifier         | **Req** | Assigned            | 域两字符缩写，固定填 `"DV"`。                                                                                                                                                |
|   3 | `USUBJID`     | Unique Subject Identifier               | Char    | —                               | Identifier         | **Req** | Derived             | 跨该产品所有研究及申报的全局唯一受试者编号；须存在于 `DM.USUBJID`。                                                                                                                          |
|   4 | `DVSEQ`       | Sequence Number                         | **Num** | —                               | Identifier         | **Req** | Derived             | 受试者内唯一序号，可为任意有效数字；常用于 `SUPPDV`/`RELREC` 的 `IDVAR`。                                                                                                                  |
|   5 | `DVREFID`     | Reference ID                            | Char    | —                               | Identifier         | Perm    | CRF / Assigned | 内部或外部参考编号（如监查报告或偏离管理系统编号）。                                                                                                                                        |
|   6 | `DVSPID`      | Sponsor-Defined Identifier              | Char    | —                               | Identifier         | Perm    | CRF                 | 申办方自定义标识，如 CRF 页面预印行号或运营数据库编号。                                                                                                                                   |
|   7 | `DVTERM`      | Protocol Deviation Term                 | Char    | —                               | **Topic**          | **Req** | CRF / External      | 方案偏离标准的报告原文（Verbatim）。例：`"IVRS PROCESS DEVIATION - NO DOSE CALL PERFORMED"`。`DVTERM` 值映射到 `DVDECOD` 受控术语。                                                         |
|   8 | `DVDECOD`     | Protocol Deviation Coded Term           | Char    | `*`                             | Synonym Qualifier  | Perm    | Derived / CRF       | 方案偏离名称的受控术语。IG 示例：`"SUBJECT NOT WITHDRAWN AS PER PROTOCOL"`、`"SELECTION CRITERIA NOT MET"`、`"EXCLUDED CONCOMITANT MEDICATION"`、`"TREATMENT DEVIATION"`。             |
|   9 | `DVCAT`       | Category for Protocol Deviation         | Char    | `*`                             | Grouping Qualifier | Perm    | CRF / Assigned      | 方案偏离大类（如 `TREATMENT`、`VISIT`、`CONSENT`、`SAFETY` 或申办方定义的重大/轻微分类）。                                                                                                    |
|  10 | `DVSCAT`      | Subcategory for Protocol Deviation      | Char    | `*`                             | Grouping Qualifier | Perm    | CRF / Assigned      | 方案偏离的进一步细分子类（如 `DOSE`、`MISSED VISIT`、`CONCOMITANT MEDICATION`）。                                                                                                    |
|  11 | `TAETORD`     | Planned Order of Element within Arm     | **Num** | —                               | **Timing**         | Perm    | Derived             | 偏离发生时所在元素在试验臂内的计划顺序号（匹配 `TA.TAETORD`）。                                                                                                                            |
|  12 | `EPOCH`       | Epoch                                   | Char    | `(EPOCH)`                       | **Timing**         | Perm    | Derived             | 偏离**开始日期时间**所属试验阶段。例：`"TREATMENT"`、`"SCREENING"`、`"FOLLOW-UP"`。                                                                                                     |
|  13 | `DVSTDTC`     | Start Date/Time of Deviation            | Char    | `ISO 8601 datetime or interval` | **Timing**         | Perm    | CRF / External      | 偏离开始日期时间（ISO 8601 字符格式）。**v3.4 细化格式说明**。                                                                                                                          |
|  14 | `DVENDTC`     | End Date/Time of Deviation              | Char    | `ISO 8601 datetime or interval` | **Timing**         | Perm    | CRF / External      | 偏离结束日期时间（ISO 8601 字符格式）。**v3.4 细化格式说明**。                                                                                                                          |
|  15 | `DVSTDY`      | Study Day of Start of Deviation Event   | **Num** | —                               | **Timing**         | Perm    | Derived             | 偏离开始日相对申办方定义的 `DM.RFSTDTC` 的整数研究日，无第 0 天。                                                                                                                          |
|  16 | `DVENDY`      | **Study Day of End of Deviation Event** | **Num** | —                               | **Timing**         | Perm    | Derived             | **v3.4 Label 修正**（原 v3.3 为 `Study Day of End of Observation`，现统一与 `DVSTDY` 对应为 **`Study Day of End of Deviation Event`**）。偏离结束日相对 `DM.RFSTDTC` 的整数研究日，无第 0 天。 |

> **IG 原文表注说明**：¹ `*` 表示可能受控术语约束（通常为申办方自定义词表，须在 Define-XML 中声明为 `User-Defined Codelist`）；圆括号 `(EPOCH)` 为 CDISC/NCI 官方代码表 `C99079`；纯文本 `DV` 为固定字面量。

---

## 4. 受控术语（CT）与 `SUPPDV` 常用补充限定词

### 4.1 涉及的官方代码表与自定义词表

| 变量 | Codelist / 约束 | NCI Code | Extensible | 典型取值示例 | 避坑提示 |
|---|---|---|---|---|---|
| `DOMAIN` | `DOMAIN` | `C66734` | Yes | `DV` | 固定填 `DV` |
| `EPOCH` | `EPOCH` | `C99079` | Yes | `SCREENING`、`TREATMENT`、`FOLLOW-UP` | 须与 `TA.EPOCH` 一致；见 [[CT_通用_基础受控术语]] |
| `DVDECOD` | `*`（申办方定义） | — | Yes | `TREATMENT DEVIATION`、`EXCLUDED CONCOMITANT MEDICATION`、`PROHIBITED MEDS`、`SELECTION CRITERIA NOT MET`、`SUBJECT NOT WITHDRAWN AS PER PROTOCOL` | 若声明了 codelist，所有值必须大小写完全匹配 |
| `DVCAT` / `DVSCAT` | `*`（申办方定义） | — | Yes | 大类：`TREATMENT`/`VISIT`/`CONSENT`/`SAFETY`；子类：`DOSE`/`MISSED VISIT` | 不可与 `DVDECOD` 完全重复；若只用单一泛值 `PROTOCOL DEVIATION` 则无分组意义 |

### 4.2 `SUPPDV` 常用 `QNAM` 清单（`IDVAR = DVSEQ`）

ICH E3 要求在 CSR 中区分“重大方案偏离（Important / Major Protocol Deviations）”，但 SDTM 规范表没有 `DVMAJOR` 变量。常见做法是在 `SUPPDV` 中表达（或用 `DVCAT`/`DVSCAT` 区分，全研究统一即可）：

| `QNAM`（≤8 字符） | `QLABEL`（≤40 字符） | 典型 `QVAL` | `QORIG` | 适用场景 |
|---|---|---|---|---|
| `DVIMPFL` / `DVMAJFL` | `Important Deviation Flag` / `Major` | `Y` / `N`（或 `Y`/空） | `Collected` 或 `Assigned` | 临床/监查/统计共同裁定的是否重大/重要偏离标志 |
| `DVACTN` | `Corrective Action Taken` | 自由文本 | `Collected` | 针对该偏离采取的纠正或预防措施（CAPA） |
| `DVDET` | `Deviation Details` | 自由文本 | `Collected` | `DVTERM` 超过 200 字符的溢出文本或补充说明（也可按 `DVTERM1` 拆分，见 IG Section 4.1.5） |
| `DVSRCDTC` / `DVDSCDTC` | `Date Deviation Discovered` | ISO 8601 | `Collected` | 若未借用 `DVDTC` 时保留监查发现日期 |

> 按 CDISC 的 QORIG 已知问题说明，使用与 Define-XML Origin Type 一致的值。此例假设发现日期由外部系统直接采集，具体来源另记。人工裁定的标志可为 `Assigned`。

> [!warning] “重大偏离”不是医学严重程度！
> 不要将 Major/Important 理解成 AE 的 Severe/Serious。一个受试者漏签重签知情同意书构成重大偏离，但完全没有不良事件；反之，发生严重不良事件（SAE）也不一定存在方案偏离。是否重大应由临床/监查/统计团队裁定，**编程不应自行推导**。

---

## 5. IG 3.4 官方 3 条 Assumptions 逐条精讲（PDF p.179）

| 编号 | 主题 | 官方规则核心内容与 Spec 落地要求 |
|---|---|---|
| **1** | 收集域而非推导域 | `DV` 是针对**收集到的**方案偏离的 Events 模型，**不用于**更偏分析层面的推导偏离。Events 域记录发生了什么（`--TERM`）以及何时发生（起止日期）。本域旨在捕获研究过程中（见 ICH E3 Section 10.2）发生的偏离，通常发生在受试者随机化或首次给药之后。 |
| **2** | 与 `IE` 的边界 | 本域**不应用来**收集入排标准评估信息。违反入排标准记录在 [[IE_未满足入排标准]] 中；`DV` 用于更广泛的偏离数据。**例外**：若方案明确规定“研究过程中（首次给药后）违反某条入排标准属于方案违背”，则该信息放入 **`DV`**。 |
| **3** | 允许追加与禁用限定词 | 可按需添加任何 Identifier、Timing 变量或 Events 通用观察类限定词，但以下限定词**通常不应使用**（**v3.4 修正为 Events qualifiers 而非 Findings qualifiers**）：`--PRESP`, `--OCCUR`, `--STAT`, `--REASND`, `--BODSYS`, `--LOC`, `--SEV`, `--SER`, `--ACN`, `--ACNOTH`, `--REL`, `--RELNST`, `--PATT`, `--OUT`, `--SCAN`, `--SCONG`, `--SDISAB`, `--SDTH`, `--SHOSP`, `--SLIFE`, `--SOD`, `--SMIE`, `--CONTRT`, `--TOXGR`。 |

---

## 6. 核心难点剖析：`DVTERM` vs `DVDECOD` 与多渠道去重

### 6.1 `DVTERM` vs `DVDECOD` 辨析

| 维度 | `DVTERM`（Topic，**Req**） | `DVDECOD`（Synonym Qualifier，**Perm**） |
|---|---|---|
| **内容定位** | 偏离标准的**原始自由文本描述**（“违反了哪条要求、具体表现”） | 标准化后的**受控术语编码**（用于汇总分类统计） |
| **官方示例** | `IVRS PROCESS DEVIATION - NO DOSE CALL PERFORMED.` | `TREATMENT DEVIATION` |
| **官方示例** | `DRUG XXX ADMINISTERED DURING STUDY TREATMENT PERIOD` | `EXCLUDED CONCOMITANT MEDICATION` |
| **官方示例** | `VISIT 3 DOSE <15 MG` | `TREATMENT DEVIATION` |
| **官方示例** | `TOOK ASPIRIN` | `PROHIBITED MEDS` |
| **常见错误** | 只写 `DEVIATION` 或直接复制 `DVDECOD` | 填了未在 Define-XML 声明的词表值，或为空导致无法按标准类汇总 |

### 6.2 多渠道收集与“发生日 vs 发现日”

实际项目中 DV 可能来自 CRF 偏离页、CRA 监查报告（CTMS/DV Log）、中心自查或中央医学审阅。提交原则：
- **合并去重**：同一受试者同一次偏离若被多渠道重复记录，确认后在 DV 中**只保留 1 条主记录**。
- **时间语义**：`DVSTDTC` 必须填偏离**实际发生/开始日期**（例如访视 3 少服药发生在访视 3 当天），**绝不能填两周后的监查发现日或数据录入日**；发现日可放 `DVDTC`（借用）或 `SUPPDV`。
- **单点 vs 区间**：一次性事件（漏做检查、未呼叫 IVRS）只填 `DVSTDTC`；持续多日的偏离（如连续 7 天服用禁用药）同时填 `DVSTDTC` 与 `DVENDTC`。

---

## 7. IG 3.4 官方 Example 1 与实战扩展示例

### Example 1：方案偏离 CRF 收集记录〔IG p.179，逐字收录〕

**`dv.xpt`**（注：`DVSTDTC` 已展示，原示例未列 `DVENDTC`/`DVSTDY`）

| Row | STUDYID | DOMAIN | USUBJID | DVSEQ | DVTERM | DVDECOD | EPOCH | DVSTDTC |
|---:|---|---|---|---:|---|---|---|---|
| 1 | ABC123 | DV | 123101 | 1 | IVRS PROCESS DEVIATION - NO DOSE CALL PERFORMED. | TREATMENT DEVIATION | TREATMENT | 2003-09-21 |
| 2 | ABC123 | DV | 123103 | 1 | DRUG XXX ADMINISTERED DURING STUDY TREATMENT PERIOD | EXCLUDED CONCOMITANT MEDICATION | TREATMENT | 2003-10-30 |
| 3 | ABC123 | DV | 123103 | 2 | VISIT 3 DOSE <15 MG | TREATMENT DEVIATION | TREATMENT | 2003-10-30 |
| 4 | ABC123 | DV | 123104 | 1 | TOOK ASPIRIN | PROHIBITED MEDS | TREATMENT | 2003-11-30 |

**要点解读**：
- Row 1、Row 3：均属给药/随机系统执行偏离，`DVDECOD` 统一归类到 `"TREATMENT DEVIATION"`，而 `DVTERM` 保留各自具体原文。
- Row 2、Row 4：使用禁用合并用药场景（注意 `DVDECOD` 示范了申办方不同粒度术语 `EXCLUDED CONCOMITANT MEDICATION` vs `PROHIBITED MEDS`——**实际单一项目中务必统一用词表，不要混用同义词！**）。

### 补充实战示例：含 `DVCAT`/`DVSCAT`/`DVENDTC`/`DVSTDY`/`DVENDY` 及 `SUPPDV`

假设 `RFSTDTC = 2024-03-01`：

| USUBJID | DVSEQ | DVTERM | DVDECOD | DVCAT | DVSCAT | EPOCH | DVSTDTC | DVENDTC | DVSTDY | DVENDY |
|---|---:|---|---|---|---|---|---|---|---:|---:|
| ABC-001-001 | 1 | MISSED SCHEDULED VISIT 4 BLOOD DRAW | PROCEDURE DEVIATION | VISIT | MISSED ASSESSMENT | TREATMENT | 2024-04-01 | | 32 | |
| ABC-001-001 | 2 | TOOK IBUPROFEN FOR 5 DAYS | PROHIBITED MEDS | TREATMENT | CONCOMITANT MEDICATION | TREATMENT | 2024-03-20 | 2024-03-24 | 20 | 24 |
| ABC-001-001 | 3 | SUBJECT MET EXCLUSION #4 AFTER FIRST DOSE | SELECTION CRITERIA NOT MET | ELIGIBILITY | POST-DOSE VIOLATION | TREATMENT | 2024-03-05 | | 5 | |

配套 `suppdv.xpt`：

| RDOMAIN | USUBJID | IDVAR | IDVARVAL | QNAM | QLABEL | QVAL | QORIG |
|---|---|---|---|---|---|---|---|
| DV | ABC-001-001 | DVSEQ | 2 | DVIMPFL | Important Deviation Flag | Y | Assigned |
| DV | ABC-001-001 | DVSEQ | 3 | DVIMPFL | Important Deviation Flag | Y | Assigned |
| DV | ABC-001-001 | DVSEQ | 3 | DVACTN | Corrective Action Taken | SUBJECT DISCONTINUED PER PROTOCOL | CRF |

---

## 8. Spec 撰写与 SAS 编程派生实战手册

### 8.1 编写 DV Spec 的 5 张表必检清单

| Spec 工作表 | 必检项 |
|---|---|
| **`Datasets`** | Dataset=`DV`、Label=`Protocol Deviations`、Class=`EVENTS`、Structure=`One record per protocol deviation per subject`、Keys=`STUDYID, USUBJID, DVTERM, DVSTDTC`、Repeating=`Yes`。 |
| **`Variables`** | 16 列物理顺序逐字对齐；**确认 `DVENDY` Label 为 `Study Day of End of Deviation Event`（v3.4 修正！）**；`DVSEQ`/`TAETORD`/`DVSTDY`/`DVENDY` 为 `Num`，其余全 `Char`；Req 5 / Perm 11。 |
| **`Methods`** | 写明数据来源渠道与去重逻辑、`DVSTDTC` 取“实际发生日”而非“发现日”、`DVDECOD`/`DVCAT`/`DVSCAT` 映射规则、`EPOCH`/`TAETORD` 关联 `SE` 口径、`DVSTDY`/`DVENDY` 公式、`DVSEQ` 排序规则。 |
| **`CodeLists`** | 绑定 `(EPOCH)` `C99079`；为项目使用的 `DVDECOD`/`DVCAT`/`DVSCAT` 声明自定义码表（User-Defined Codelist）。 |
| **`ValueLevel`（`SUPPDV`）** | 若生成 `SUPPDV`，逐一定义 `DVIMPFL`、`DVACTN` 等 `QNAM`/`QLABEL`（≤40 字符）/`QORIG`；`IDVAR = DVSEQ`。 |

### 8.2 SAS 派生与自检模板

```sas
/* 1. 清洗原文与去重（确保 DVTERM 必填、无换行/制表符） */
data dv_raw;
    set raw.pd_log;
    /* 保留实际发生的收集偏离，排除仅草稿/作废/未确认记录 */
    if upcase(strip(status)) ne 'CONFIRMED' then delete;

    dvterm=compbl(strip(translate(dvterm_raw,'   ','0D0A09'x)));
    dvdecod = upcase(strip(dvdecod_raw));
    dvcat   = upcase(strip(dvcat_raw));
    dvscat  = upcase(strip(dvscat_raw));
    /* DVSTDTC / DVENDTC 转为合法 ISO 8601（此处省略日期转换宏） */
run;

/* 2. 假设 DV 日期已标准化，EPOCH 已按 SE 匹配。DM 在研究、受试者层级唯一。 */
proc sql;
    create table dv_joined as
    select a.*,b.rfstdtc from dv_raw a left join dm b
    on a.studyid=b.studyid and a.usubjid=b.usubjid;
quit;
data dv_pre;
    set dv_joined;
    /* 3. 计算研究日 */
if prxmatch('/^\d{4}-\d{2}-\d{2}(T([01]\d|2[0-3])(:[0-5]\d(:[0-5]\d(\.\d{1,6})?)?)?(Z|[+-]((0\d|1[0-3]):[0-5]\d|14:00))?)?$/', strip(dvstdtc)) and prxmatch('/^\d{4}-\d{2}-\d{2}(T([01]\d|2[0-3])(:[0-5]\d(:[0-5]\d(\.\d{1,6})?)?)?(Z|[+-]((0\d|1[0-3]):[0-5]\d|14:00))?)?$/', strip(rfstdtc)) then do;
    _sdt = input(substr(strip(dvstdtc), 1, 10), ?? yymmdd10.);
    _rf  = input(substr(strip(rfstdtc), 1, 10), ?? yymmdd10.);
    if not missing(_sdt) and not missing(_rf) then
        dvstdy = _sdt - _rf + (_sdt >= _rf);
end;
if prxmatch('/^\d{4}-\d{2}-\d{2}(T([01]\d|2[0-3])(:[0-5]\d(:[0-5]\d(\.\d{1,6})?)?)?(Z|[+-]((0\d|1[0-3]):[0-5]\d|14:00))?)?$/', strip(dvendtc)) and prxmatch('/^\d{4}-\d{2}-\d{2}(T([01]\d|2[0-3])(:[0-5]\d(:[0-5]\d(\.\d{1,6})?)?)?(Z|[+-]((0\d|1[0-3]):[0-5]\d|14:00))?)?$/', strip(rfstdtc)) then do;
    _edt = input(substr(strip(dvendtc), 1, 10), ?? yymmdd10.);
    _rf  = input(substr(strip(rfstdtc), 1, 10), ?? yymmdd10.);
    if not missing(_edt) and not missing(_rf) then
        dvendy = _edt - _rf + (_edt >= _rf);
end;

    drop _sdt _edt _rf rfstdtc;
run;

/* 4. 稳定排序生成唯一 DVSEQ */
proc sort data=dv_pre;
    by studyid usubjid dvstdtc dvterm dvdecod;
run;

data dv;
    set dv_pre;
    by studyid usubjid;
    if first.usubjid then dvseq = 0;
    dvseq + 1;
run;
```

---

## 9. 与其他域的跨表一致性勾稽矩阵

| 关联域 | 关键勾稽规则（QC 必查） |
|---|---|
| [[DM_人口学]] | `DV.USUBJID ⊆ DM.USUBJID`；`DVSTDY`/`DVENDY` 以 `DM.RFSTDTC` 为 Day 1 基准。 |
| [[IE_未满足入排标准]] | 筛选期入排未满足在 `IE`；仅“首次给药后违反入排标准”在 `DV`，避免筛选失败重复写入 `DV`。 |
| [[DS_处置]] | 若 `DS.DSDECOD = 'PROTOCOL VIOLATION'`（因偏离退出/停药），`DV` 中原则上应存在对应的偏离记录且 `DVSTDTC ≤ DS.DSSTDTC`；可用 `RELREC` 关联。 |
| [[AE_不良事件]] | 偏离导致不良事件时，医学事件与严重性在 `AE`，偏离本身在 `DV`；必要时 `RELREC` 关联 `AESEQ` ↔ `DVSEQ`。 |
| [[EX_暴露]] | 给药剂量错误/漏服类 `DV` 应能在 `EX` 实际给药记录中得到印证（`EX` 记实给剂量，`DV` 记违规事实）。 |
| [[CM_合并用药]] | 禁用合并用药类 `DV`（如 `PROHIBITED MEDS`）应在 `CM` 中存在对应的用药记录及重叠起止日期。 |
| [[TA_试验臂]] / `SE` | `DV.EPOCH` 须存在于 `TA.EPOCH` 与 `(EPOCH)` 代码表，且 `DVSTDTC` 落入对应 `SE` 元素区间。 |
| [[SUPP_补充限定]] | `SUPPDV` 中 `RDOMAIN = 'DV'`、`IDVAR = 'DVSEQ'`、`IDVARVAL = strip(put(DVSEQ, best.))`。 |
| [[RELREC_记录关系]] | `DV` 与 `DS`/`AE`/`CM`/`EX` 的记录级关联通过 `RELREC` 表达。 |

---

## 10. 常见错误清单 + Pinnacle 21 核查对照与 cSDRG 解释模板

### 10.1 高频错误快速自查表

| 类别 | 典型错误 | 正确做法 |
|---|---|---|
| **定位** | 把筛选失败（入排未满足）塞进 `DV` | 筛选期进 `IE`；仅首次给药后违背入排且方案定为偏离时进 `DV` |
| **定位** | 未经监查/临床确认，编程自动推导超窗写入 `DV` | `DV` 仅放**收集到的**偏离；推导偏离放分析层 |
| **定位** | 因偏离退出仅写 `DV` 或 `DS` 重复计数 | `DS` 记退出处置状态，`DV` 记偏离事件本身 |
| **命名/Label** | **`DVENDY` 仍沿用 v3.3 旧 Label `Study Day of End of Observation`** | **改为 v3.4 标准 `Study Day of End of Deviation Event`** |
| **结构** | 在 `DV` 主表中添加 `DVSEV`/`DVSER`/`DVACN`/`DVREL` | 规范明确禁用（Assumption 3），医学后果放 `AE` |
| **日期** | `DVSTDTC` 填成了监查发现日期/录入日期 | 填偏离**实际发生日**；发现日放借用变量 `DVDTC` 或 `SUPPDV` |
| **日期** | `DVENDTC < DVSTDTC`；部分日期被强补 `01`；`DVSTDY = 0` | 严格校验起止顺序、保留部分日期精度、无第 0 天 |
| **编码** | `DVTERM` 为空或写成笼统的 `DEVIATION` | 写明具体违反条款与表现 |
| **编码** | 同一项目中混用 `EXCLUDED CONCOMITANT MEDICATION` 与 `PROHIBITED MEDS` | 统一申办方 `DVDECOD` 词表并在 Define 声明 |
| **分类** | 将 `DVIMPFL`（重大标志）当成严重程度或自行编程判定 | 由临床/监查/统计裁定后放 `SUPPDV` 或 `DVCAT` |

### 10.2 高频 Pinnacle 21（SDTMIG 3.4）核查提示与 cSDRG 说明模板

| 检查点（编号与级别以目标 P21 规则库为准） | 常见触发原因 | 是真错吗？ / 标准处理与 cSDRG 话术 |
|---|---|---|
| 变量元数据检查点（变量 Label 与 IG 3.4 / Define-XML 不一致；具体规则号以目标 P21 规则库为准） | `DVENDY` Label 误用 v3.3 的 `Study Day of End of Observation` | **真错，必改**。逐字改为 `Study Day of End of Deviation Event`。 |
| `DVTERM` 为空 | 只填了编码 `DVDECOD`，漏填原文 `DVTERM` | **真错，必改**。`DVTERM` 为 Req 必填。 |
| 受试者引用完整性检查点（`USUBJID` 不在 `DM` 中；具体规则号以目标 P21 规则库为准） | 包含未提交 `DM` 的受试者 | **真错，必改**。核查过滤条件与 `DM` 全集。 |
| `DVENDTC < DVSTDTC` | 持续偏离日期录入反转 | **真错，必改**。回溯 EDC/监查日志修正。 |
| `--DY` 计算不一致 | `DVSTDY`/`DVENDY` 出现 `0` 或与 `RFSTDTC` 计算差 1 天 | **真错，必改**。复核无第 0 天公式。 |
| 出现非标变量如 `DVSEV` | 自行在 `DV` 增加严重性/严重程度列 | **真错，必改**。移出 `DV`，重大标志放 `SUPPDV` 或 `DVCAT`。 |
| `CT2002`（可扩展）术语检查（`EPOCH` 须对齐 `C99079` 与 `TA.EPOCH`；具体规则号与级别以目标 P21 规则库为准） | `EPOCH` 拼写与 `C99079` 或 `TA.EPOCH` 不一致 | **真错，必改**。对齐 `TA.EPOCH`。 |
| 空数据集提醒 | 研究无任何方案偏离记录 | 若确无偏离，遵循 Define-XML v2.1 / MSG v2.0（`Has No Data` / 不提交空 xpt，并在 cSDRG 说明）。 |

---

## 11. SDTMIG v3.4 vs v3.3 完整差异清单（含 Appendix E p.456）

| 变更项 | SDTMIG v3.3 | SDTMIG v3.4 | Spec 升级动作 |
|---|---|---|---|
| **`DVENDY` Variable Label** | `Study Day of End of Observation` | **`Study Day of End of Deviation Event`**（与 `DVSTDY` 保持一致） | **必改**：同步更新 `Variables` Spec、Define-XML 与 `dv.xpt` 标签。 |
| **Assumption 3 措辞勘误** | 误写引用 Findings qualifiers | **修正为引用 Events general observation-class qualifiers** | 更新 Spec/文档参考依据。 |
| **ISO 8601 格式说明** | 笼统写 `ISO 8601` | 细化为 **`ISO 8601 datetime or interval`** | 同步更新 Variables Spec 格式列与 Define-XML。 |
| **数据集结构 / 变量数量 / Key** | 16 变量、Req 5 / Perm 11、`STUDYID, USUBJID, DVTERM, DVSTDTC` | 不变 | 无需改动结构；TS 中更新 `SDTIGVER=3.4`、`SDTMVER=2.0`。 |

项目级全库版本差异见 [[10_版本差异_v3.3与v3.4]]。

---

## 12. 原文页码速查与进阶自测题

### 12.1 原文页码速查（`SDTMIG_v3.4.pdf`）

| 内容 | PDF 页码 |
|---|---|
| `ALL_Datasets` 元数据（DV Structure & Keys） | Section 3.2.1（见总表） |
| DV 变量规范表（Specification，16 变量） | 178–179 |
| DV Assumptions 1–3 与官方 Example 1 | 179 |
| References（ICH E3 Section 10.2） | 179 |
| Appendix E（v3.4 相对 v3.3 DV 修订历史） | 456 |

### 12.2 进阶自测题（7 题，点击展开答案）

> [!question]- 题 1：SDTMIG v3.4 对 `DVENDY` 做了哪项修订？为什么？
> 将 `DVENDY` 的 Variable Label 从 `Study Day of End of Observation` 修订为 **`Study Day of End of Deviation Event`**，以与 `DVSTDY` 的 Label（`Study Day of Start of Deviation Event`）保持一致（Appendix E p.456）。

> [!question]- 题 2：筛选期发现受试者不符合入选标准第 3 条，应该进 `DV` 还是 `IE`？那如果是首次给药后才发现违反了入排标准呢？
> 筛选期未满足入排标准进 **[[IE_未满足入排标准]]**（不进 DV）。若方案明确规定“首次给药后违反入排标准属于方案违背”，则该事件进 **`DV`**（Assumption 2，`DVDECOD` 常用 `SELECTION CRITERIA NOT MET`）。

> [!question]- 题 3：统计程序员写脚本查出 12 条“访视 4 超窗 ±3 天”，但 CRA 和中心从未把它们记录为方案偏离。能直接写入 `dv.xpt` 吗？
> **不能。** `DV` 是**收集域（collected deviations）**，不放分析推导出来的偏离（Assumption 1）。除非经临床/监查团队确认并补录至偏离收集源，否则推导结果应留在分析层面。

> [!question]- 题 4：`DV` 数据集里有 `Exp`（Expected）变量吗？`DVSTDTC` 和 `DVDECOD` 的 Core 分别是什么？
> **没有 `Exp` 变量。** DV 共 16 个标准变量，其中 **5 个 `Req`**（`STUDYID`/`DOMAIN`/`USUBJID`/`DVSEQ`/`DVTERM`），其余 **11 个全为 `Perm`**（包含 `DVSTDTC`、`DVENDTC`、`DVDECOD`）。

> [!question]- 题 5：受试者因重大方案偏离（连续 10 天服用禁用药）退出研究，`DV` 和 `DS` 怎么协同记录？
> **`DV`** 记录“服用禁用药”这一偏离事件本身（`DVSTDTC`/`DVENDTC` 填用药起止日）；**`DS`** 记录“因方案违背退出研究”这一处置状态（`DSCAT = DISPOSITION EVENT`、`DSDECOD = PROTOCOL VIOLATION`、`DSSTDTC` 填退出决定日）。两者可用 `RELREC` 关联，不可互相替代。

> [!question]- 题 6：申办方想在 `DV` 中直接增加 `DVSEV`（偏离严重程度）和 `DVMAJOR`（重大偏离标志）两列，合规吗？
> **不合规。** Assumption 3 明确一般不使用 `--SEV`、`--SER` 等限定词（医学严重程度归 `AE`）；“重大/重要偏离标志”并非标准变量，也不等于严重程度，应放入 **`SUPPDV`**（如 `DVIMPFL`）或在 `DVCAT`/`DVSCAT` 中表达并在 Define-XML 声明。

> [!question]- 题 7：受试者于 `2024-03-15`（访视 3）漏服规定剂量，监查员于 `2024-03-29` 监查发现并录入系统。`DVSTDTC` 应该填哪个日期？`2024-03-29` 放哪里？
> `DVSTDTC` 必须填偏离实际发生日 **`2024-03-15`**；发现/收集日期 `2024-03-29` 可放进借用的 Timing 变量 **`DVDTC`** 或 **`SUPPDV`**，严禁覆盖 `DVSTDTC`。

---

## 相关笔记

- [[00_SDTM教程总索引]]
- [[03_域的分类与数据集结构]]
- [[04_变量角色与Core属性]]
- [[05_变量命名与派生规则]]
- [[06_日期时间与ISO8601]]
- [[07_受控术语与编码]]
- [[DS_处置]]
- [[IE_未满足入排标准]]
- [[AE_不良事件]]
- [[CM_合并用药]]
- [[EX_暴露]]
- [[HO_医疗接触]]
- [[SUPP_补充限定]]
- [[RELREC_记录关系]]
- [[09_DefineXML与Pinnacle21]]
- [[10_版本差异_v3.3与v3.4]]
