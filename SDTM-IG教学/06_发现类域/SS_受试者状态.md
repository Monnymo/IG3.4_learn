---
title: SS 受试者状态（Subject Status）
tags:
  - SDTM
  - SDTMIG34
  - 发现类
  - SS
  - Spec参考
category: 发现类域
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
related:
  - "[[00_SDTM教程总索引]]"
  - "[[DM_人口学]]"
  - "[[DS_处置]]"
  - "[[DD_死亡详情]]"
  - "[[SC_受试者特征]]"
  - "[[AE_不良事件]]"
  - "[[CM_合并用药]]"
  - "[[SV_受试者访视]]"
  - "[[TV_试验访视]]"
  - "[[TA_试验臂]]"
  - "[[TE_试验元素]]"
  - "[[SE_受试者元素]]"
  - "[[SUPP_补充限定]]"
  - "[[RELREC_记录关系]]"
created: 2026-12-06
updated: 2026-12-20
---

# SS 受试者状态（Subject Status）

> [!summary] 定位：写 SS Spec 的单点参考手册（无需再翻 IG 3.4）
> - SS 是 **Findings（发现类）** 域，专门存放“**为判断是否发生变化而周期性评估的受试者一般状态**”（最典型即肿瘤/长期随访研究的**生存状态 `SURVSTAT`**：`ALIVE` / `DEAD` / `UNKNOWN`）。
> - **核心铁律（Assumption 1 & §4.5.8 长期随访）**：SS **只存“状态问题 + 状态回答 + 评估日期”**，**严禁塞入细节**！一旦评估结果为 `DEAD`，死亡日期/标志必须同步落入 [[DM_人口学]]（`DTHDTC`/`DTHFL`），研究退出/终末处置必须落入 [[DS_处置]]，死因细节落入 [[DD_死亡详情]]，需要跨表显式联动时使用 [[RELREC_记录关系]]。
> - 本文档完整收录 **SDTMIG v3.4 Section 6.3.11（PDF 第 342–344 页）** 与 **Section 4.5.8（PDF 第 58–59 页，Accounting for Long-term Follow-up）** 的全部元数据、**22 个标准变量逐字规范**、CT 摘要、**4 条 Assumptions**、**官方生存随访案例**、**Spec/SAS 实战与 P21/cSDRG 对照**。
> - Excel 可直接复制粘贴的 Spec 模板：[SS_Variables_IG34.csv](../11_Spec模板库/SS_Variables_IG34.csv)（22 个标准变量，UTF-8 with BOM）。

分类：发现类域 ｜ 总索引：[[00_SDTM教程总索引]] ｜ 相关：[[DM_人口学]]、[[DS_处置]]、[[DD_死亡详情]]、[[SC_受试者特征]]、[[SV_受试者访视]]、[[RELREC_记录关系]]

---

## 1. SS 定位与边界（放什么 / 不放什么）

**核心定义（IG 3.4 §6.3.11）**：*"A findings domain that contains the subject's status that is evaluated periodically to determine if it has changed."*

**典型适用场景**：
1. **生存状态（`SURVSTAT` / `Survival Status`）**：IG 3.4 官方示例及肿瘤/危重症/长期随访（LTFU）研究最高频用例，如治疗结束后每月电话随访评估 `ALIVE` / `DEAD` / `UNKNOWN`。
2. **其他需周期性监测变化的状态项**：如特定方案在长期随访或访视期间周期性追踪的其他一般状态问题（**注意**：任何非 `SURVSTAT` 项均须先核查项目锁定日期 CT 的 `(SSTESTCD)`/`(SSTEST)` 与 `SS Codetable`，切勿凭空自造代码，例如长期随访相关的自定义缩写如 `SSFUP` 或 `LTFU` 并非 IG 3.4 内置标准值）。

| ✅ 放 SS | ❌ 不放 SS（应放哪里） | 边界说明 |
|---|---|---|
| 周期性评估的生存状态（`SURVSTAT`：`ALIVE`/`DEAD`/`UNKNOWN`） | 死亡日期、死亡标志（`DTHDTC`、`DTHFL`） → [[DM_人口学]] | **DM 是死亡事实的权威来源**；`SSDTC` 是评估日，≠ 死亡日！ |
| 评估当日的评估日期（`SSDTC`）及代答/裁定评价者角色（`SSEVAL`） | 死亡原因、死亡地点、是否尸检等细节 → [[DD_死亡详情]] | Assumption 1 严禁在 SS 存状态情形细节 |
| 失访/拒答导致未完成评估的显式记录（`SSSTAT="NOT DONE"` + `SSREASND`） | 研究完成、退出、失访或死亡的**处置事件**（`DSDECOD="DEATH"` / `"LOST TO FOLLOW-UP"`） → [[DS_处置]] | DS 记处置里程碑与阶段/全研究终止；SS 记每次评估的状态 |
| 按 `(SSTESTCD)` 收录的周期性一般状态评估 | 导致死亡的不良事件（`AESDTH="Y"`、`AEOUT="FATAL"`） → [[AE_不良事件]] | 事件归 AE |
| | 婚姻状况、教育程度、国籍来源、学生身份等社会经济/个人特征（即使多年重采） → [[SC_受试者特征]] | **v3.4 中 SC 也支持跨时间重复收集**；两者主要按内容本质与 CT 归属区分 |
| | 生命体征、检验值、体格检查、疾病疗效反应（CR/PR/SD/PD） → [[VS_生命体征]]、[[LB_实验室检查]]、[[PE_体格检查]]、[[RS_疾病反应与临床分类]] | 各有专属测量/分类域 |

> [!note] 为什么“死亡”要拆成 DM / DS / DD / AE / SS？
> - **SS**（每次随访问）：“第 2 个月电话随访时，状态评估结果是什么？”→ `SURVSTAT = DEAD`，`SSDTC = 随访日`
> - **DM**（受试者级）：“这人死了没？哪天死的？”→ `DTHFL = Y`，`DTHDTC = 实际死亡日`
> - **DS**（处置事件）：“研究/随访阶段怎么结束的？”→ `DSDECOD = DEATH`
> - **DD**（死亡详情）：“主要/次要死因、死亡地点是什么？”→ `PRCDTH` / `SECDTH` / `LOCDTH`
> - **AE**（致死事件）：“哪个不良事件致死？”→ `AESDTH = Y`、`AEOUT = FATAL`

---

## 2. 数据集级元数据与物理结构（Datasets Spec 直接抄）

| 元数据属性 | 标准取值 | 备注 |
|---|---|---|
| Dataset Name | `SS` | 域缩写大写 |
| Filename | `ss.xpt` | SAS Transport V5 文件名小写 |
| Dataset Label | `Subject Status` | ≤40 字符 |
| Class | `FINDINGS` | 发现类 |
| Structure | `One record per status per visit per subject` | 每个受试者、每次访视、每个状态一行（**注意是 `per status`，不是 `per finding`**） |
| Purpose | `Tabulation` | 制表数据集 |
| Repeating | `Yes` | 多访视/多状态评估重复 |
| IsReferenceData | `No` | 受试者级数据 |
| Primary Keys（IG 3.4 §3.2.1） | `STUDYID`, `USUBJID`, `SSTESTCD`, `VISITNUM` | `VISITNUM` 为 **Exp** |
| 是否有 `--SEQ` | **有**，`SSSEQ`（`Num`, `Req`） | 受试者内唯一 |
| 配套数据集 | `SUPPSS`（`suppss.xpt`） | 仅在有补充非标限定词（如随访方式）时生成 |
| 标准变量总数 | **22 个** | **Req 6 / Exp 4 / Perm 12**；**Char 17 / Num 5**（`SSSEQ`, `VISITNUM`, `VISITDY`, `TAETORD`, `SSDY` 为 Num） |
| 变量前缀 | `SS` | 除 `STUDYID`/`DOMAIN`/`USUBJID`/`VISITNUM`/`VISIT`/`VISITDY`/`TAETORD`/`EPOCH` 外 |

> [!tip] SS 为什么**没有** `SSSTRESN`、`SSORRESU`、`SSSTRESU`？
> SS 收集的状态回答是**分类/文本结果**（如 `ALIVE`、`DEAD`、`UNKNOWN`），不涉及数值转换、单位或正常范围。Assumption 4 明确将其列为一般不使用的变量，因此 SS 结构极其精简。

---

## 3. 22 个标准变量全量规范表（Variables Spec 直接抄）

### 3.1 功能分组速记导航（4 组共 22 个标准变量）

| 分组 | 包含变量 | 数量 |
|---|---|---:|
| ① 标识类（Identifier） | `STUDYID`、`DOMAIN`、`USUBJID`、`SSSEQ`、`SSGRPID`、`SSSPID` | 6 |
| ② 主题与分类（Topic / Synonym / Grouping） | `SSTESTCD`、`SSTEST`、`SSCAT`、`SSSCAT` | 4 |
| ③ 结果、状态与评价者（Result / Record Qualifier） | `SSORRES`、`SSSTRESC`、`SSSTAT`、`SSREASND`、`SSEVAL` | 5 |
| ④ 访视与时间（Timing） | `VISITNUM`、`VISIT`、`VISITDY`、`TAETORD`、`EPOCH`、`SSDTC`、`SSDY` | 7 |

### 3.2 官方物理顺序 22 变量逐字规范表（IG v3.4 §6.3.11，PDF p.342–343）

> 写 Excel Spec 想整列复制粘贴？直接打开：[SS_Variables_IG34.csv](../11_Spec模板库/SS_Variables_IG34.csv)（UTF-8 with BOM，Windows Excel 双击不乱码）。

| # | Variable Name | 官方 Variable Label | Type | CT / Codelist / Format¹ | Role | Core | Spec 常用 Origin | 中文释义与 CDISC Notes 细则 |
|--:|---|---|---|---|---|---|---|---|
| 1 | `STUDYID` | Study Identifier | Char | — | Identifier | **Req** | Protocol | 研究唯一编号；全库所有域完全一致。 |
| 2 | `DOMAIN` | Domain Abbreviation | Char | `SS` | Identifier | **Req** | Assigned | 两字符域缩写，固定填 `"SS"`。 |
| 3 | `USUBJID` | Unique Subject Identifier | Char | — | Identifier | **Req** | Derived | 跨该产品所有研究及申报的全局唯一受试者编号；须存在于 `DM`。 |
| 4 | `SSSEQ` | Sequence Number | **Num** | — | Identifier | **Req** | Derived | 域内受试者级唯一序号，可为任意有效数字。 |
| 5 | `SSGRPID` | Group ID | Char | — | Identifier | Perm | Derived / Assigned | 将同一受试者内一组相关状态记录串联（如同一次随访多个状态问题）。 |
| 6 | `SSSPID` | Sponsor-Defined Identifier | Char | — | Identifier | Perm | Assigned / CRF | 申办方参考编号（IG 示例：操作或检查页行号）。 |
| 7 | `SSTESTCD` | Status Short Name | Char | `(SSTESTCD)` | **Topic** | **Req** | Assigned / CRF | 状态评估短名，≤8 字符、不能以数字开头、仅含字母/数字/下划线。IG 示例：`"SURVSTAT"`。 |
| 8 | `SSTEST` | Status Name | Char | `(SSTEST)` | **Synonym Qualifier** | **Req** | Assigned / CRF | 状态评估全名，≤40 字符，与 `SSTESTCD` 一一对应。IG 示例：`"Survival Status"`。 |
| 9 | `SSCAT` | Category for Assessment | Char | `*` | Grouping Qualifier | Perm | Assigned / CRF | 跨受试者对观察记录分类。 |
| 10 | `SSSCAT` | Subcategory for Assessment | Char | `*` | Grouping Qualifier | Perm | Assigned / CRF | `SSCAT` 的进一步细分。 |
| 11 | `SSORRES` | Result or Finding Original Result | Char | — | Result Qualifier | **Exp** | CRF | 原始收集的状态评估结果（注意 Label 中无 `in`）。例：`"ALIVE"`、`"DEAD"`。 |
| 12 | `SSSTRESC` | Character Result/Finding in Std Format | Char | `(SSTATRS)` | Result Qualifier | **Exp** | Derived / CRF | 从 `SSORRES` 复制或标准化的字符结果；绑定 `(SSTATRS)` 代码表。 |
| 13 | `SSSTAT` | Completion Status | Char | `(ND)` | Record Qualifier | Perm | CRF | 指示该状态评估未执行（`"NOT DONE"`）；`SSORRES` 有值时必须为空。 |
| 14 | `SSREASND` | Reason Assessment Not Performed | Char | — | Record Qualifier | Perm | CRF | 未评估原因（如 `"Subject refused"`），与 `SSSTAT="NOT DONE"` 配套。 |
| 15 | `SSEVAL` | Evaluator | Char | `(EVAL)` | Record Qualifier | Perm | CRF / Assigned | 提供主观评价的人员/机构角色；采集/派生客观记录应为空。IG 示例：`"CAREGIVER"`、`"ADJUDICATION COMMITTEE"`、`"FRIEND"`。 |
| 16 | `VISITNUM` | Visit Number | **Num** | — | **Timing** | **Exp** | Assigned / CRF | 临床接触/访视编号（含电话随访编号），数值型用于排序。 |
| 17 | `VISIT` | Visit Name | Char | — | **Timing** | Perm | Assigned / CRF | 方案定义的访视名称（如 `"MONTH 1"`）。 |
| 18 | `VISITDY` | Planned Study Day of Visit | **Num** | — | **Timing** | Perm | Assigned / Derived | 基于 `DM.RFSTDTC` 的计划访视研究日。 |
| 19 | `TAETORD` | Planned Order of Element within Arm | **Num** | — | **Timing** | Perm | Derived | 所属 Element 在试验臂内的计划顺序号。 |
| 20 | `EPOCH` | Epoch | Char | `(EPOCH)` | **Timing** | Perm | Derived | 评估开始日期所属试验阶段（如 `"FOLLOW-UP"`）。 |
| 21 | `SSDTC` | Date/Time of Assessment | Char | `ISO 8601 datetime or interval` | **Timing** | **Exp** | CRF | 状态评估日期时间（ISO 8601，v3.4 细化标注）；如电话随访日。 |
| 22 | `SSDY` | Study Day of Assessment | **Num** | — | **Timing** | Perm | Derived | 评估日相对 `DM.RFSTDTC` 的研究日（整数，无第 0 天；部分日期不计算）。 |

> **IG 原文表注说明**：¹ `*` 表示可能受控术语约束；`(CODELIST)` 表示绑定 CDISC/NCI 官方代码表；`ISO 8601 datetime or interval` 为 v3.4 细化格式标注。

---

## 4. 受控术语（CT）与 `SS Codetable` 摘要

| # | Codelist Name | NCI Code | 对应 SS 变量 | 典型/官方 Submission Value 示例 | 硬约束与避坑 |
|--:|---|---|---|---|---|
| 1 | `DOMAIN` | `C66734` | `DOMAIN` | `SS` | 本域固定值 `SS` |
| 2 | `SSTESTCD` | 核对当期 CT | `SSTESTCD` | IG 原文：`SURVSTAT` | 须核对项目锁定 CT 与 `SS Codetable`，勿自造未经核实的缩写 |
| 3 | `SSTEST` | 核对当期 CT | `SSTEST` | IG 原文：`Survival Status` | 与 `SSTESTCD` 一一对应，≤40 字符 |
| 4 | `SSTATRS` | `C124304` | `SSSTRESC` | `ALIVE`、`DEAD`、`UNKNOWN`（具体取值以锁定 CT 为准） | **注意区分**：`UNKNOWN` = **评估了但结果未知**；失访/未联系上应填 `SSSTAT="NOT DONE"` |
| 5 | `ND` | `C66789` | `SSSTAT` | `NOT DONE` | 非可扩展；有结果时必空 |
| 6 | `EVAL` | `C78735` | `SSEVAL` | `CAREGIVER`、`ADJUDICATION COMMITTEE`、`FRIEND` | 仅主观/他人评估时填；常规采集/派生应为空 |
| 7 | `EPOCH` | `C99079` | `EPOCH` | `TREATMENT`、`FOLLOW-UP` | 详见 [[CT_通用_基础受控术语]] |

> [!important] `SS Codetable`（Assumption 3 & 3a）
> IG 3.4 Assumption 3 明确规定：SS 的测试项（`SSTESTCD`/`SSTEST`）与响应结果（如 `(SSTATRS)`）各自使用独立的 codelist，两者之间的精确配对关系发布在官方 **`SS Codetable`** 中（[CDISC Controlled Terminology](https://www.cdisc.org/standards/terminology/controlled-terminology)）。

---

## 5. IG 3.4 官方 4 条 Assumptions 与 Section 4.5.8 长期随访规范

### 5.1 官方 4 条 Assumptions 逐条精讲（PDF p.343–344）

1. **Assumption 1（不存细节）**：即使某项后续数据收集是由 SS 的回答触发的，关于受试者状态的**情形细节也必须存入各自专属域**。例如生存状态为 `"DEAD"` 时，**死亡日期必须存入 `DM`**，**终末处置记录必须存入 `DS`**。SS 中**仅**保存：状态评估日期（`SSDTC`）、状态问题（`SSTESTCD`/`SSTEST`）、状态回答（`SSORRES`/`SSSTRESC`）。
2. **Assumption 2（`RELREC` 关联）**：可用 [[RELREC_记录关系]] 将 SS 中的评估记录与由此状态结果触发收集的其他域记录关联起来。
3. **Assumption 3 / 3a（独立 CT 与 `SS Codetable`）**：测试项与响应值有独立 codelist；映射关系见官方 `SS Codetable`。
4. **Assumption 4（一般不使用的 Findings 限定词，共 26 个）**：可追加任意 Identifier、Timing 或 Findings 限定词，但以下变量**一般不使用**：
   - `--MODIFY`、`--POS`、`--BODSYS`、`--ORRESU`、`--ORNRLO`、`--ORNRHI`、`--STRESN`、`--STRESU`、`--STNRLO`、`--STNRHI`、`--STNRC`、`--NRIND`、`--RESCAT`、`--XFN`、`--NAM`、`--LOINC`、`--SPEC`、`--SPCCND`、`--LOC`、`--METHOD`、`--BLFL`、`--FAST`、`--DRVFL`、`--TOX`、`--TOXGR`、`--SEV`。

### 5.2 Section 4.5.8 长期随访（Long-term Follow-up）6 域联动规范（PDF p.58–59）

当肿瘤等研究在临床治疗期后开展**长期电话随访（LTFU）**直至死亡时，无论接触方式是门诊还是电话，IG 3.4 要求数据按主题分散存储到 **6 处**：

| 序号 | 随访收集内容 | 对应 SDTM 域 | 核心规则 |
|--:|---|---|---|
| 1 | 随访期间报告的合并用药 | [[CM_合并用药]] | 按话题归域，不放 SS |
| 2 | 生存状态评估（如 `SURVSTAT`） | **`SS`** | 记录 `ALIVE`/`DEAD`/`UNKNOWN` 及评估日 `SSDTC` |
| 3 | 阶段终止与全研究终止处置 | [[DS_处置]] | **全研究终止（Overall study conclusion）发生在所有联系停止时！** 若分“治疗期 + 长期随访期”两个 Epoch，受试者死亡时在 DS 可有 **3 条处置记录**：①治疗期 Epoch 终止；②随访期 Epoch 终止；③全研究 Overall Study Conclusion 终止 |
| 4 | 确认死亡（`SURVSTAT = DEAD`） | [[DM_人口学]] | **必须**同步赋值 `DM.DTHDTC`（实际死亡日）与 `DM.DTHFL = "Y"` |
| 5 | 长期随访阶段与计划访视定义 | [[TA_试验臂]]、[[TE_试验元素]]、[[TV_试验访视]] | 在试验设计域中把 LTFU 表示为独立的 Element/Epoch 及计划电话随访 |
| 6 | 实际电话接触与阶段轨迹 | [[SV_受试者访视]]、[[SE_受试者元素]] | 与 TV/TE 定义保持一致（v3.4 中 `SV` 还新增 `SVCNTMOD` 标明电话等接触方式） |

---

## 6. 核心难点深度剖析

### 6.1 `SSORRES="UNKNOWN"` 与 `SSSTAT="NOT DONE"` 的本质区别
- **`SSORRES="UNKNOWN"` / `SSSTRESC="UNKNOWN"`**：**确实执行了联系/评估**，但由于客观原因无法确认受试者当前存活与否（如第三方不确定），仍填 `SSDTC`、`VISITNUM`。
- **`SSSTAT="NOT DONE"` + `SSREASND="LOST TO FOLLOW-UP"`（或 `"SUBJECT REFUSED"`）**：**未完成该次状态评估**，`SSORRES`/`SSSTRESC` 必须为空！切勿把“失访没做成”伪装成 `UNKNOWN`，否则会扭曲随访完成率与删失（Censoring）判定。

### 6.2 `SSDTC` ≠ `DM.DTHDTC`
电话随访常在受试者去世数天或数周后才联系到家属获知死讯：
- `SS.SSDTC` = **电话随访/确认获知的评估日期**（如 `2010-09-06`）；
- `DM.DTHDTC` = **实际死亡日期**（可能早于 `SSDTC`，如 `2010-08-29`）；
- 在 ADaM 生存分析（`ADTTE` OS）中，死亡事件日期锚点取 **`DM.DTHDTC`**，而不是 `SS.SSDTC`！

---

## 7. IG 3.4 官方 Example 全量精编（PDF p.344）

**Example 1**：受试者完成 10 周治疗方案后，每月电话随访一次共 3 个月以评估生存状态。若结果为 `"DEAD"`，额外收集死亡信息用于填写 `DS` 终末处置与 `DM` 死亡日期（本表不展示 DM/DS）。

| Row | STUDYID | DOMAIN | USUBJID | SSSEQ | SSTESTCD | SSTEST | SSORRES | SSSTRESC | VISITNUM | VISIT | SSDTC |
|--:|---|---|---|--:|---|---|---|---|--:|---|---|
| 1 | XYZ | SS | XYZ-333-009 | 1 | SURVSTAT | Survival Status | ALIVE | ALIVE | 10 | MONTH 1 | 2010-04-15 |
| 2 | XYZ | SS | XYZ-333-009 | 2 | SURVSTAT | Survival Status | ALIVE | ALIVE | 20 | MONTH 2 | 2010-05-12 |
| 3 | XYZ | SS | XYZ-333-009 | 3 | SURVSTAT | Survival Status | ALIVE | ALIVE | 30 | MONTH 3 | 2010-06-15 |
| 4 | XYZ | SS | XYZ-428-021 | 1 | SURVSTAT | Survival Status | ALIVE | ALIVE | 10 | MONTH 1 | 2010-08-03 |
| 5 | XYZ | SS | XYZ-428-021 | 2 | SURVSTAT | Survival Status | DEAD | DEAD | 20 | MONTH 2 | 2010-09-06 |

> **关键观察**：
> - `XYZ-428-021` 在 `MONTH 2`（`VISITNUM=20`）评估为 `DEAD` 后，**不再有** `MONTH 3` 记录；
> - `SS` 只留评估日期 `2010-09-06` 和状态 `DEAD`——实际死亡日期去 `DM.DTHDTC`，终止原因去 `DS`，死因细节去 `DD`；
> - 电话随访的 `VISITNUM`（`10`/`20`/`30`）应在 `TV`/`SV` 中统一对齐定义（并在 `SV` 可通过 v3.4 新变量 `SVCNTMOD` 标明电话方式）。

---

## 8. Spec 撰写与 SAS 编程派生实战手册

### 8.1 SAS 构造 `SS` 并执行 `DM`/`DS` 死亡一致性自检

```sas
/* 1. 生成 SS 数据集 */
data ss_base;
    length STUDYID $20 DOMAIN $2 USUBJID $40
           SSTESTCD $8 SSTEST $40 SSCAT $40
           SSORRES SSSTRESC $40 SSSTAT $8 SSREASND $200
           SSEVAL $40 VISIT $40 EPOCH $40 SSDTC $20;
    merge raw_ss(in=a) dm(keep=USUBJID RFSTDTC);
    by USUBJID;
    if a;

    DOMAIN   = "SS";
    SSTESTCD = "SURVSTAT";
    SSTEST   = "Survival Status";
    EPOCH    = "FOLLOW-UP"; /* 实务中应按 SSDTC 与 SE 区间匹配动态派生 */

    /* 状态与结果互斥处理 */
    if upcase(SSSTAT) = "NOT DONE" then do;
        call missing(SSORRES, SSSTRESC);
    end;
    else do;
        call missing(SSSTAT, SSREASND);
        select (upcase(strip(SSORRES)));
            when ("ALIVE", "LIVING") SSSTRESC = "ALIVE";
            when ("DEAD", "DECEASED") SSSTRESC = "DEAD";
            when ("UNKNOWN") SSSTRESC = "UNKNOWN";
            otherwise SSSTRESC = upcase(strip(SSORRES));
        end;
    end;

    /* SSDY 计算：完整日期且 RFSTDTC 存在时派生，无第 0 天 */
    if length(strip(SSDTC)) >= 10 and length(strip(RFSTDTC)) >= 10 then do;
        _ssdt = input(substr(strip(SSDTC), 1, 10), ?? yymmdd10.);
        _rfdt = input(substr(strip(RFSTDTC), 1, 10), ?? yymmdd10.);
        if n(_ssdt, _rfdt) = 2 then SSDY = _ssdt - _rfdt + (_ssdt >= _rfdt);
    end;
    drop _ssdt _rfdt RFSTDTC;
run;

proc sort data=ss_base;
    by STUDYID USUBJID SSTESTCD VISITNUM SSDTC;
run;

data sdtm.ss(label="Subject Status");
    retain STUDYID DOMAIN USUBJID SSSEQ SSTESTCD SSTEST SSCAT
           SSORRES SSSTRESC SSSTAT SSREASND SSEVAL
           VISITNUM VISIT VISITDY EPOCH SSDTC SSDY;
    set ss_base;
    by STUDYID USUBJID;
    if first.USUBJID then SSSEQ = 0;
    SSSEQ + 1;
run;

/* 2. 跨表死亡一致性自检：SS=DEAD 的受试者必须在 DM 标记 DTHFL='Y' */
proc sql;
    create table qc_ss_dm_death as
    select a.USUBJID, a.SSDTC, b.DTHFL, b.DTHDTC
    from sdtm.ss(where=(SSTESTCD="SURVSTAT" and SSSTRESC="DEAD")) as a
    left join sdtm.dm as b
      on a.USUBJID = b.USUBJID
    where b.DTHFL ne "Y" or (lengthn(strip(a.SSDTC)) >= 10 and lengthn(strip(b.DTHDTC)) >= 10 and substr(strip(a.SSDTC), 1, 10) < substr(strip(b.DTHDTC), 1, 10));
quit;
```

---

## 9. 与其他域的跨表一致性勾稽矩阵

| 关联域 | 勾稽规则 | 常见冲突 |
|---|---|---|
| [[DM_人口学]] | `SS.USUBJID` 全部在 `DM` 中；任一条 `SSSTRESC="DEAD"` 必有 `DM.DTHFL="Y"`（且正常情况 `SS.SSDTC >= DM.DTHDTC`） | SS 标死亡但 DM `DTHFL` 为空；评估日早于死亡日 |
| [[DS_处置]] | `DEAD` 应对应 `DS` 中 `DSDECOD="DEATH"` 处置记录；分阶段长期随访需按 §4.5.8 记录各 Epoch 与 Overall Study Conclusion | 治疗期终止误标为全研究终止 |
| [[DD_死亡详情]] | 死因/死亡地点等细节存 `DD`；SS 不得出现死因文本 | 把死因写进 `SSORRES` |
| [[AE_不良事件]] | 存在 `AESDTH="Y"` 时，应与 SS `DEAD` 及 `DM.DTHDTC` 时间线相容 | 致死 AE 晚于 `DEAD` 评估或无对应 DM 死亡记录 |
| [[SV_受试者访视]] / [[TV_试验访视]] | `VISITNUM`/`VISIT` 与访视定义对齐；电话随访在 SV/TV 中体现 | 电话随访号在 TV/SV 缺失且 cSDRG 未说明 |
| [[TA_试验臂]] / [[TE_试验元素]] / [[SE_受试者元素]] | 长期随访期应建独立 Epoch/Element（§4.5.8） | `EPOCH="FOLLOW-UP"` 却不在 TA/SE 中 |
| [[RELREC_记录关系]] | 可关联触发的 DS/DD/AE 记录（Assumption 2） | — |

---

## 10. 常见错误清单 + Pinnacle 21 核查对照与 cSDRG 解释模板

| # | 常见错误 / P21 触发场景 | 核查方向 | 修正动作 |
|--:|---|---|---|
| 1 | `SSSTRESC="DEAD"` 但 `DM.DTHFL` 为空或 `DM.DTHDTC` 缺失 | 跨表死亡一致性 | 核查源数据，同步补齐 DM 死亡字段 |
| 2 | 把 `DM.DTHDTC` 直接赋成 `SS.SSDTC` | 语义错误 | 区分“实际死亡日期”与“随访获知评估日” |
| 3 | 把死因、住院经过塞进 `SS` | 违反 Assumption 1 | 移入 [[DD_死亡详情]] / [[HO_医疗接触]] / [[AE_不良事件]] |
| 4 | 用 `SSORRES="UNKNOWN"` 代替失访未联系 | 删失/分析偏差 | 改为 `SSSTAT="NOT DONE"` + `SSREASND` |
| 5 | `SSSTAT="NOT DONE"` 且 `SSORRES` 非空 | 逻辑冲突 | 置空结果变量 |
| 6 | 忽略 `SSSTRESC`、`VISITNUM` 或 `SSDTC`（均为 `Exp`） | 缺失预期变量 | 核实并在 Spec 与 ETL 补齐 |
| 7 | `SSTESTCD`/`SSSTRESC` 不在 CT 或硬编码未经核实的缩写 | CT 校验报错 | 查对锁定版 CT 与 `SS Codetable` |
| 8 | 电话随访 `VISITNUM` 在 `TV`/`SV` 无记录且未解释 | 访视一致性 | 补齐 SV/TV 并在 cSDRG 说明 |
| 9 | 死亡后仍出现后续访视的 `ALIVE` 记录 | 时间线矛盾 | 核查 DM/EDC 数据质疑（Query） |

**cSDRG 解释模板**：
> *"Subject Status (`SS`) captures periodic survival status assessments (`SSTESTCD = SURVSTAT`) conducted during the long-term follow-up phase in accordance with SDTMIG v3.4 Sections 4.5.8 and 6.3.11. Telephone follow-up contacts are mapped to `TV`/`SV` using dedicated `VISITNUM` values. When survival status is `DEAD`, the actual date of death is recorded in `DM.DTHDTC` (with `DM.DTHFL = "Y"`), study conclusion in `DS`, and cause of death details in `DD`; `SS.SSDTC` reflects the assessment/contact date only."*

---

## 11. SDTMIG v3.4 vs v3.3 完整差异清单

| 变更维度 | SDTMIG v3.3 | SDTMIG v3.4 | 说明 |
|---|---|---|---|
| 变量数与结构 | 22 个，`One record per status per visit per subject` | 同左 | **无结构或增删变量变化** |
| Primary Keys | `STUDYID, USUBJID, SSTESTCD, VISITNUM` | 同左 | 无变化 |
| `SSDTC` Format 列 | `ISO 8601` | `ISO 8601 datetime or interval` | 与 SDTM v2.0 粒度对齐（Appendix E §5/通用说明） |
| 域级版本号 | 曾标域版本号 | **取消域级版本号**（Appendix E §2.5） | Define-XML 按整体 IG 3.4 / SDTM 2.0 声明 |
| CT 更新 | 旧版 CT 周期 | 随项目锁定 v3.4 适用 CT 更新 | 复核 `(SSTESTCD)`/`(SSTEST)`/`(SSTATRS)` 与 `SS Codetable` |
| Appendix E 记录 | — | 未单列 §6.3.11 专属变更 | 核心建模原则仍同步遵守 §4.5.8（p.58–59） |

---

## 12. 原文页码速查与进阶自测题

### 12.1 IG v3.4 原文页码速查

| 章节内容 | PDF 页码 |
|---|---|
| §4.5.8 Accounting for Long-term Follow-up（6 域联动规范） | p.58–59 |
| §6.3.11 SS Description / Overview | p.342 |
| §6.3.11 SS Specification（22 标准变量） | p.342–343 |
| §6.3.11 SS Assumptions（4 条 + 26 个禁用限定词） | p.343–344 |
| §6.3.11 SS Example 1（`SURVSTAT` 月度电话随访） | p.344 |

### 12.2 进阶自测题（点击展开核对答案）

> [!question]- Q1：SS 的结构描述（Structure）与 Primary Keys 是什么？共有多少个标准变量？Req / Exp / Perm 及 Char / Num 分布如何？
> **答案**：Structure 为 `One record per status per visit per subject`；Keys 为 `STUDYID, USUBJID, SSTESTCD, VISITNUM`；共 **22 个标准变量**：**Req 6** / **Exp 4**（`SSORRES`, `SSSTRESC`, `VISITNUM`, `SSDTC`）/ **Perm 12**；**Char 17 / Num 5**（`SSSEQ`, `VISITNUM`, `VISITDY`, `TAETORD`, `SSDY`）。

> [!question]- Q2：为什么 SS 中没有 `SSSTRESN`、`SSORRESU` 和 `SSSTRESU`？
> **答案**：SS 评估的是一般分类状态（如 `ALIVE`/`DEAD`/`UNKNOWN`），不涉及数值化结果与单位；IG Assumption 4 将这些变量列为一般不使用。

> [!question]- Q3：当受试者在随访中被确认为 `DEAD` 时，SS 应该存哪些信息？不能存哪些信息？
> **答案**：SS **只存**：状态问题（`SURVSTAT`/`Survival Status`）、回答（`DEAD`）与评估/获知日期（`SSDTC`）。**不能存**死亡日期本身（去 `DM.DTHDTC` + `DTHFL="Y"`）、终末处置（去 `DS`）以及死因/尸检细节（去 `DD`/`PR`/`MI`）。

> [!question]- Q4：`SS.SSDTC` 和 `DM.DTHDTC` 一定相等吗？生存分析 OS 应以哪个日期为事件锚点？
> **答案**：**不一定相等！** `SSDTC` 是电话随访或获知死讯的评估日期，`DTHDTC` 是受试者实际死亡日期（常早于 `SSDTC`）。OS 生存分析事件锚点应取 **`DM.DTHDTC`**。

> [!question]- Q5：长期随访电话联系不上受试者（失访），应该写 `SSORRES="UNKNOWN"` 还是 `SSSTAT="NOT DONE"`？
> **答案**：**写 `SSSTAT="NOT DONE"`** 并填写 `SSREASND`（如 `"LOST TO FOLLOW-UP"`），且结果列置空。`UNKNOWN` 仅用于“确实执行了评估但状态结果不明”。

> [!question]- Q6：按 IG 3.4 §4.5.8，一个“2 个月治疗期 + 月度电话生存随访直至死亡”的肿瘤研究中，死亡受试者在 `DS` 最多可以有几条处置记录？分别代表什么？
> **答案**：**3 条**：①治疗期 Epoch 终止处置；②长期随访期 Epoch 终止处置；③全研究 Overall Study Conclusion 终止处置（后两条可在最后一次电话随访时采集）。

> [!question]- Q7：SS 中 `SSEVAL` 什么情况下填写？受试者本人电话确认存活时是否应填？
> **答案**：`SSEVAL` 仅用于主观判断或他人/机构代为评价（如 `CAREGIVER`、`FRIEND`、`ADJUDICATION COMMITTEE`）。常规采集或派生记录（以及无需指定主观评估者角色的客观记录）**应留空**。

---

## 相关笔记

- [[00_SDTM教程总索引]]
- [[03_域的分类与数据集结构]]
- [[04_变量角色与Core属性]]
- [[05_变量命名与派生规则]]
- [[06_日期时间与ISO8601]]
- [[07_受控术语与编码]]
- [[DM_人口学]]
- [[DS_处置]]
- [[DD_死亡详情]]
- [[SC_受试者特征]]
- [[AE_不良事件]]
- [[CM_合并用药]]
- [[VS_生命体征]]
- [[LB_实验室检查]]
- [[PE_体格检查]]
- [[RS_疾病反应与临床分类]]
- [[SV_受试者访视]]
- [[TV_试验访视]]
- [[TA_试验臂]]
- [[TE_试验元素]]
- [[SE_受试者元素]]
- [[SUPP_补充限定]]
- [[RELREC_记录关系]]
- [[09_DefineXML与Pinnacle21]]
- [[10_版本差异_v3.3与v3.4]]
- [[CT_通用_基础受控术语]]
