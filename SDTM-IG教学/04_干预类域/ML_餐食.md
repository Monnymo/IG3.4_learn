---
title: ML 餐食（Meal Data）
tags:
  - SDTM
  - SDTMIG34
  - 干预类
  - ML
  - Spec参考
category: 干预类域
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
related:
  - "[[00_SDTM教程总索引]]"
  - "[[DM_人口学]]"
  - "[[SU_物质使用]]"
  - "[[CM_合并用药]]"
  - "[[AG_操作剂]]"
  - "[[EX_暴露]]"
  - "[[PC_药代动力学浓度]]"
  - "[[SM_受试者疾病里程碑]]"
  - "[[TM_试验疾病里程碑]]"
  - "[[FA_发现类About总论]]"
  - "[[SUPP_补充限定]]"
  - "[[RELREC_记录关系]]"
created: 2026-12-06
updated: 2026-12-20
---

# ML 餐食（Meal Data）

> 域规范表 [IG 第 121 页](../../SDTMIG_v3.4.pdf#page=121) 至 [IG 第 122 页](../../SDTMIG_v3.4.pdf#page=122) · [来源索引](../../SDTMIG_v3.4_来源索引.md) · [变量与数据集出处](../../SDTMIG_v3.4_来源文件/变量逐行出处.md) · [规则及行号](../../SDTMIG_v3.4_来源文件/校验规则出处.md)
> 页码对应 IG 原表。中文释义、来源候选项、长度和项目示例包含教学补充。

> [!summary] 定位：写 ML Spec 的单点参考手册（无需再翻 IG 3.4）
> - ML 是干预类（Interventions）中的餐食**“兜底域”**，记录受试者**吃了什么食物/营养品、吃了多少、什么时候吃的**——既用于临床事件的诱因回溯（如低血糖前一餐、疑似 DILI 前一周食物排查），也用于**食物效应/PK 餐食设计**（与 `EX`/`PC` 时间对齐）。
> - 本文档完整收录 **SDTMIG v3.4 Section 6.1.4（PDF 第 121–124 页）** 及联动章节（`DM` / `EX.EXFAST` / `TM` / `SM` / `FA` / Appendix E 6.1）的全部元数据、**37 个标准变量逐字规范**、**5 个常用可借用变量**、**核心 CT 摘要与 `SUPPML`/`FA` 营养补充建模**、**3 条官方 Assumptions**、**2 个官方案例**、**Spec 要点与 P21/cSDRG 对照**。
> - **关键避坑**：① **仅收集到开始时间时严禁将 `MLSTDTC` 复制到 `MLENDTC`**（Assumption 2b）；② **含咖啡因饮料进 [[SU_物质使用]]、治疗低血糖食物进 [[CM_合并用药]]、糖耐量葡萄糖进 [[AG_操作剂]]**；③ 标准表不含 `MLDOSFRQ`/`MLDOSRGM`，按需借用时 Role 须为 **`Record Qualifier`**（Appendix E 6.1）。
> - 大体积给药途径/频次/剂型码表见配套 [[CT_干预类_给药途径频次剂型]]。
> - Excel 可直接复制粘贴的 Spec 模板：[ML_Variables_IG34.csv](../11_Spec模板库/ML_Variables_IG34.csv)（UTF-8 with BOM，37 标准变量 + 5 常用可借用变量）。

分类：干预类域 ｜ 总索引：[[00_SDTM教程总索引]] ｜ 相关：[[DM_人口学]]、[[SU_物质使用]]、[[CM_合并用药]]、[[AG_操作剂]]、[[EX_暴露]]、[[PC_药代动力学浓度]]、[[SM_受试者疾病里程碑]]、[[FA_发现类About总论]]

---

## 1. ML 定位与边界（放什么 / 不放什么）

ML（Meal Data）定义：*An interventions domain that contains information describing a subject's food product consumption.* 它是“不属于 EC/EX、CM、AG、SU 的任何食物或营养项”的**兜底域**。

| ✅ 放 ML（普通食物/餐食/营养摄入） | ❌ 不放 ML（应放哪里） |
|---|---|
| PK/食物效应研究中的标准餐、高脂餐、低脂餐、快餐等 | **研究性营养产品**（作为试验治疗本身）→ [[EX_暴露]] / [[EC_按收集方式记录的暴露]] |
| 低血糖事件前的“最后一餐”（诱因回溯） | **用于治疗低血糖事件的食物/饮料**（如含糖饮料/糖块）→ [[CM_合并用药]] |
| 疑似药物性肝损伤（DILI）前一周的预指定食物排查（野蘑菇、腰果等） | **糖耐量试验（OGTT）给的葡萄糖** → [[AG_操作剂]] |
| 营养摄入/饮食行为干预研究（如食堂菜单选择数据） | **含咖啡因饮料**（咖啡、茶、可乐等）及烟酒 → [[SU_物质使用]] |
| 非治疗目的的普通零食、营养饮品及摄入量/形态 | 餐食/营养素的**属性测量值**（如脂肪含量、总热量、蛋白质克数）→ **`SUPPML`** 或 [[FA_发现类About总论]]（`FA`） |
| | 食物频率问卷（FFQ）的**原始题项作答** → [[QS_问卷]] |
| | 给药是否处于空腹状态的**二元标志** → `EX.EXFAST`（`Y`/`N`） |

> [!important] 一句话判准：先排除四域，再决定进 ML
> 拿到一条食物/饮品记录，按顺序问 4 个问题：
> 1. 是**试验治疗产品**吗？→ **[[EX_暴露]] / [[EC_按收集方式记录的暴露]]**
> 2. 是为了**治疗低血糖等症状**吗？→ **[[CM_合并用药]]**
> 3. 是为了完成**检查/操作**（如 OGTT 葡萄糖）吗？→ **[[AG_操作剂]]**
> 4. 是**含咖啡因饮料**（或烟酒）吗？→ **[[SU_物质使用]]**
> - 以上四个答案全是“否” → **放 `ML`**！

### 1.1 四个常见实战场景

1. **食物效应（Food-Effect）与 PK 餐食设计**：Ⅰ期/生物等效性试验常设空腹臂（Fasting）与餐后臂（Fed），要求给药前 30 分钟内吃完标准高脂高热量早餐（如 800–1000 kcal，脂肪供能约 50%），并在给药前后多时点采血。`ML` 记进餐名称、起止时间（`MLSTDTC`/`MLENDTC`）、是否按规定吃完；`EX` 用 `EXFAST = "N"`/`"Y"` 标记空腹状态；`PC` 记血药浓度；**脂肪/热量/碳水等餐食成分**放 `SUPPML` 或 `FA`。
2. **低血糖事件诱因回溯**：每次低血糖事件发生后回溯“上一餐吃了什么”。`MLCAT = "HYPOGLYCEMIA EVALUATION"`，并通过疾病里程碑三件套 `MIDS`/`RELMIDS`/`MIDSDTC` 关联到具体低血糖实例（见官方 Example 1）。
3. **疑似 DILI 的食物排查**：方案预指定“野蘑菇、阿开木果（Ackee fruit）、苏铁籽（Cycad seeds）”，问“过去一周是否吃过”。用 `MLPRESP = "Y"`、`MLOCCUR = "Y"/"N"` 保留阴性结果，并借用 `MLEVLINT = "-P1W"` 记录评估窗。
4. **学校食堂/饮食行为干预**：追踪受试者每周在食堂实际选择和摄入的每项食品，每项食品一行（见官方 Example 2）。

---

## 2. 数据集级元数据与物理结构（Datasets Spec 直接抄）

### 2.1 `Datasets` 表标准元数据

| 元数据属性 | 标准取值 | 备注 |
|---|---|---|
| Dataset Name | `ML` | 域缩写大写 |
| Filename | `ml.xpt` | SAS Transport V5 文件名小写 |
| Dataset Label | `Meal Data` | ≤40 字符 |
| Class | `INTERVENTIONS` | 干预类 |
| Structure | `One record per food product occurrence or constant intake interval per subject` | 每个受试者、每种食物产品、每次摄入或每个恒定摄入区间一行 |
| Purpose | `Tabulation` | 制表数据集 |
| Repeating | `Yes` | 同一受试者可有多条记录 |
| IsReferenceData | `No` | 受试者级数据 |
| Primary Keys | `STUDYID`, `USUBJID`, `MLTRT`, `MLSTDTC` | 来自 `ALL_Datasets_IG34.csv` / IG 3.2.1 |
| 排序建议 | `STUDYID`, `USUBJID`, `MLSEQ` | 建议按 `MLSTDTC`/`MLDTC`/`MLGRPID` 升序编排 `MLSEQ` |
| 配套数据集 | `SUPPML`（`suppml.xpt`）、`FA`、`RELREC` | 餐食营养成分/完成百分比等可存 `SUPPML` 或 `FA` |
| 标准变量总数 | **37 个** | **Req 5 / Exp 0 / Perm 32**；**Char 28 / Num 9**（`MLSEQ`、`MLDOSE`、`VISITNUM`、`VISITDY`、`TAETORD`、`MLDY`、`MLSTDY`、`MLENDY`、`MLTPTNUM` 为 Num） |

> [!note] 为什么 ML 没有任何 `Exp` 变量？
> ML 的 Core 非常“轻”——只有 `STUDYID`、`DOMAIN`、`USUBJID`、`MLSEQ`、`MLTRT` 5 个 `Req`，其余 **32 个全为 `Perm`**。甚至 `MLSTDTC`/`MLENDTC` 也是 `Perm`（因为预指定阴性记录 `MLOCCUR = "N"` 没有进餐日期）。但只要实际收集了进餐日期时间或 PK 时间对齐信息，项目中务必保留并填充 `MLSTDTC`（及 `MLENDTC`）。

### 2.2 常用按需借用的 5 个通用变量（Assumption 2a / 3 + Example 1）

除 37 个标准变量外，IG 允许向 ML 借用通用 Identifier / Timing / 观察类 Qualifier（但一般不使用 `--MOOD`、`--LOT`、`--LOC`、`--LAT`、`--DIR`、`--PORTOT`）。实战最常借用以下 5 个：

| 借用变量 | 官方 Variable Label | Type | CT / Format | Role | Core | 借用依据与用途 |
|---|---|---|---|---|---|---|
| `MLREASOC` | Reason for Occur Value | Char | — | Record Qualifier | Perm | v3.4 晋升标准变量（IG §4.5.6）：预指定餐食 `MLOCCUR` 为 `Y`/`N` 的原因 |
| `MLDOSFRQ` | Dosing Frequency per Interval | Char | `(FREQ)` | **Record Qualifier** | Perm | 按需借自 Interventions；按 Appendix E 6.1 Role 须为 **`Record Qualifier`** |
| `MLDOSRGM` | Intended Dose Regimen | Char | — | **Record Qualifier** | Perm | 按需借自 Interventions；按 Appendix E 6.1 Role 须为 **`Record Qualifier`** |
| `MLDOSTOT` | Total Daily Dose | Num | — | Record Qualifier | Perm | `MLDOSU` 的 CDISC Notes 已直接提及该变量，单位同 `MLDOSU` |
| `MLEVLINT` | Evaluation Interval | Char | `ISO 8601 duration` | Timing | Perm | **官方 Example 1 实际使用**（如 `"-P1W"` 表示过去一周评估窗） |

---

## 3. 37 个标准变量全量规范表（Variables Spec 直接抄）

> Excel 直接复制粘贴模板：[ML_Variables_IG34.csv](../11_Spec模板库/ML_Variables_IG34.csv)（UTF-8 with BOM，另附上述 5 个常用可借用变量）。

### 3.1 功能分组速记导航（5 组共 37 个）

| 分组 | 回答的问题 | 包含变量 | 数量 |
|---|---|---|---|
| ① 标识类 | 谁、第几条、哪一顿饭？ | `STUDYID`、`DOMAIN`、`USUBJID`、`MLSEQ`、`MLGRPID`、`MLSPID` | 6 |
| ② 主题与分类 | 吃了什么、属于什么评估？ | `MLTRT`、`MLCAT`、`MLSCAT` | 3 |
| ③ 预指定与发生 | 问没问、吃没吃、没答原因？ | `MLPRESP`、`MLOCCUR`、`MLSTAT`、`MLREASND` | 4 |
| ④ 剂量与形态 | 吃了多少、什么单位/形态？ | `MLDOSE`、`MLDOSTXT`、`MLDOSU`、`MLDOSFRM` | 4 |
| ⑤ 时间与里程碑 | 什么时候收集/吃的、相对哪次事件？ | `VISITNUM`、`VISIT`、`VISITDY`、`TAETORD`、`EPOCH`、`MLDTC`、`MLSTDTC`、`MLENDTC`、`MLDY`、`MLSTDY`、`MLENDY`、`MLDUR`、`MLTPT`、`MLTPTNUM`、`MLELTM`、`MLTPTREF`、`MLRFTDTC`、`MIDS`、`RELMIDS`、`MIDSDTC` | 20 |

### 3.2 官方物理顺序 37 变量逐字规范表

| # | Variable Name | 官方 Variable Label | Type | CT / Codelist / Format¹ | Role | Core | Spec 常用 Origin | 中文释义与 CDISC Notes 完整细则 |
|---:|---|---|---|---|---|---|---|---|
| 1 | `STUDYID` | Study Identifier | Char | — | Identifier | **Req** | Protocol | 研究唯一编号；全库一致。 [IG 第 121 页](../../SDTMIG_v3.4.pdf#page=121) |
| 2 | `DOMAIN` | Domain Abbreviation | Char | `ML` | Identifier | **Req** | Assigned | 域两字符缩写，固定填 `"ML"`。 [IG 第 121 页](../../SDTMIG_v3.4.pdf#page=121) |
| 3 | `USUBJID` | Unique Subject Identifier | Char | — | Identifier | **Req** | Derived | 全局唯一受试者编号，与 `DM.USUBJID` 一致。 [IG 第 121 页](../../SDTMIG_v3.4.pdf#page=121) |
| 4 | `MLSEQ` | Sequence Number | **Num** | — | Identifier | **Req** | Derived | 域内受试者级唯一序号，可为任意有效数字。 [IG 第 121 页](../../SDTMIG_v3.4.pdf#page=121) |
| 5 | `MLGRPID` | Group ID | Char | — | Identifier | Perm | Assigned / CRF | 将同一受试者 ML 域内相关记录绑成一组（如同一顿餐的多种食物）。 [IG 第 121 页](../../SDTMIG_v3.4.pdf#page=121) |
| 6 | `MLSPID` | Sponsor-Defined Identifier | Char | — | Identifier | Perm | CRF / Assigned | 申办方自定义引用号（如 CRF 预印行号、数据库记录号）。 [IG 第 121 页](../../SDTMIG_v3.4.pdf#page=121) |
| 7 | `MLTRT` | Name of Meal | Char | `*` | **Topic** | **Req** | CRF | CRF 预印或收集的食物产品原始名称（仅写食物名，不含份量/单位）。 [IG 第 121 页](../../SDTMIG_v3.4.pdf#page=121) |
| 8 | `MLCAT` | Category for Meal | Char | `*` | Grouping Qualifier | Perm | Assigned / CRF | 餐食大类，用于定义 `MLTRT` 分组。 [IG 第 121 页](../../SDTMIG_v3.4.pdf#page=121) |
| 9 | `MLSCAT` | Subcategory for Meal | Char | `*` | Grouping Qualifier | Perm | Assigned / CRF | `MLCAT` 的进一步细分。 [IG 第 121 页](../../SDTMIG_v3.4.pdf#page=121) |
| 10 | `MLPRESP` | ML Pre-specified | Char | `(NY)` | Variable Qualifier | Perm | Assigned / CRF | 特定餐食是否在 CRF 上预指定。仅取 `"Y"` 或空。 [IG 第 121 页](../../SDTMIG_v3.4.pdf#page=121) |
| 11 | `MLOCCUR` | ML Occurrence | Char | `(NY)` | Record Qualifier | Perm | CRF | 当主动询问某预指定餐食是否发生时，记录 `"Y"`/`"N"`。 [IG 第 121 页](../../SDTMIG_v3.4.pdf#page=121) |
| 12 | `MLSTAT` | Completion Status | Char | `(ND)` | Record Qualifier | Perm | CRF | 预指定餐食问题未作答时填 `"NOT DONE"`，否则留空。 [IG 第 121 页](../../SDTMIG_v3.4.pdf#page=121) |
| 13 | `MLREASND` | Reason Meal Not Collected | Char | — | Record Qualifier | Perm | CRF | 未收集餐食发生回答的原因，与 `MLSTAT="NOT DONE"` 配套。 [IG 第 121 页](../../SDTMIG_v3.4.pdf#page=121) |
| 14 | `MLDOSE` | Dose | **Num** | — | Record Qualifier | Perm | CRF | 摄入 `MLTRT` 的数量（数值型）。`MLDOSTXT` 有值时不填。 [IG 第 121 页](../../SDTMIG_v3.4.pdf#page=121) |
| 15 | `MLDOSTXT` | Dose Description | Char | — | Record Qualifier | Perm | CRF | 文本/范围形式摄入量（如 `"<1 per day"`、`"200-400"`）。`MLDOSE` 有值时不填。 [IG 第 121 页](../../SDTMIG_v3.4.pdf#page=121) |
| 16 | `MLDOSU` | Dose Units | Char | `(UNIT)` | Variable Qualifier | Perm | CRF | `MLDOSE`、`MLDOSTOT`（若借用）或 `MLDOSTXT` 的单位。 [IG 第 121 页](../../SDTMIG_v3.4.pdf#page=121) |
| 17 | `MLDOSFRM` | Dose Form | Char | `(FRM)` | Variable Qualifier | Perm | CRF | 食物形态/剂型（如 `"BAR, CHEWABLE"`）。 [IG 第 121 页](../../SDTMIG_v3.4.pdf#page=121) |
| 18 | `VISITNUM` | Visit Number | **Num** | — | Timing | Perm | CRF / Assigned | 临床访视编号（用于排序）。 [IG 第 121 页](../../SDTMIG_v3.4.pdf#page=121) |
| 19 | `VISIT` | Visit Name | Char | — | Timing | Perm | CRF / Assigned | 方案定义的访视名称。 [IG 第 121 页](../../SDTMIG_v3.4.pdf#page=121) |
| 20 | `VISITDY` | Planned Study Day of Visit | **Num** | — | Timing | Perm | Derived / Assigned | 计划访视研究日（整数）。 [IG 第 121 页](../../SDTMIG_v3.4.pdf#page=121) |
| 21 | `TAETORD` | Planned Order of Element within Arm | **Num** | — | Timing | Perm | Derived | 进餐开始所在试验元素在 Arm 中的计划顺序号。 [IG 第 121 页](../../SDTMIG_v3.4.pdf#page=121) |
| 22 | `EPOCH` | Epoch | Char | `(EPOCH)` | Timing | Perm | Derived | 与进餐开始日期时间相关的试验阶段。 [IG 第 121 页](../../SDTMIG_v3.4.pdf#page=121) |
| 23 | `MLDTC` | Date/Time of Collection | Char | `ISO 8601 datetime or interval` | Timing | Perm | CRF | 餐食信息**收集**日期时间（ISO 8601），**≠ 进餐时间**。 [IG 第 121 页](../../SDTMIG_v3.4.pdf#page=121) |
| 24 | `MLSTDTC` | Start Date/Time of Meal | Char | `ISO 8601 datetime or interval` | Timing | Perm | CRF | 进餐开始日期时间（ISO 8601）。 [IG 第 122 页](../../SDTMIG_v3.4.pdf#page=122) |
| 25 | `MLENDTC` | End Date/Time of Meal | Char | `ISO 8601 datetime or interval` | Timing | Perm | CRF | 进餐结束日期时间（ISO 8601）。**仅收集开始时间时留空，不得复制**。 [IG 第 122 页](../../SDTMIG_v3.4.pdf#page=122) |
| 26 | `MLDY` | Study Day of Visit/Collection/Exam | **Num** | — | Timing | Perm | Derived | `MLDTC` 相对 `DM.RFSTDTC` 的实际研究日（整数，无第 0 天）。 [IG 第 122 页](../../SDTMIG_v3.4.pdf#page=122) |
| 27 | `MLSTDY` | Study Day of Start of Meal | **Num** | — | Timing | Perm | Derived | `MLSTDTC` 相对 `DM.RFSTDTC` 的实际研究日（整数，无第 0 天）。 [IG 第 122 页](../../SDTMIG_v3.4.pdf#page=122) |
| 28 | `MLENDY` | Study Day of End of Meal | **Num** | — | Timing | Perm | Derived | `MLENDTC` 相对 `DM.RFSTDTC` 的实际研究日（整数，无第 0 天）。 [IG 第 122 页](../../SDTMIG_v3.4.pdf#page=122) |
| 29 | `MLDUR` | Duration of Meal | Char | `ISO 8601 duration` | Timing | Perm | CRF | CRF 直接收集的进餐时长；不得由起止日期推算。 [IG 第 122 页](../../SDTMIG_v3.4.pdf#page=122) |
| 30 | `MLTPT` | Planned Time Point Name | Char | — | Timing | Perm | Assigned / CRF | 方案定义的计划时间点描述（配合 `MLTPTNUM`/`MLTPTREF`）。 [IG 第 122 页](../../SDTMIG_v3.4.pdf#page=122) |
| 31 | `MLTPTNUM` | Planned Time Point Number | **Num** | — | Timing | Perm | Assigned / CRF | `MLTPT` 的数值版本，用于排序。 [IG 第 122 页](../../SDTMIG_v3.4.pdf#page=122) |
| 32 | `MLELTM` | Planned Elapsed Time from Time Point Ref | Char | `ISO 8601 duration` | Timing | Perm | Assigned / CRF | 相对参照点（`MLTPTREF`）的计划经过时间（非钟点时间）。 [IG 第 122 页](../../SDTMIG_v3.4.pdf#page=122) |
| 33 | `MLTPTREF` | Time Point Reference | Char | — | Timing | Perm | Assigned / CRF | `MLELTM`/`MLTPTNUM`/`MLTPT` 参照的固定时间点描述。 [IG 第 122 页](../../SDTMIG_v3.4.pdf#page=122) |
| 34 | `MLRFTDTC` | Date/Time of Reference Time Point | Char | `ISO 8601 datetime or interval` | Timing | Perm | CRF / Derived | `MLTPTREF` 对应的具体日期时间（ISO 8601）。 [IG 第 122 页](../../SDTMIG_v3.4.pdf#page=122) |
| 35 | `MIDS` | Disease Milestone Instance Name | Char | — | Timing | Perm | CRF / Assigned | 疾病里程碑实例名（须对应 `TM.MIDSTYPE`，受试者内唯一），仅与 `RELMIDS`、`MIDSDTC` 联用。 [IG 第 122 页](../../SDTMIG_v3.4.pdf#page=122) |
| 36 | `RELMIDS` | Temporal Relation to Milestone Instance | Char | — | Timing | Perm | CRF / Assigned | 餐食相对 `MIDS` 的时间关系（如 `"IMMEDIATELY BEFORE"`、`"LAST MEAL PRIOR TO"`、`"AT TIME OF"`、`"AFTER"`）。 [IG 第 122 页](../../SDTMIG_v3.4.pdf#page=122) |
| 37 | `MIDSDTC` | Disease Milestone Instance Date/Time | Char | `ISO 8601 datetime or interval` | Timing | Perm | CRF / Derived | `MIDS` 对应里程碑实例的开始日期时间（ISO 8601）。 [IG 第 122 页](../../SDTMIG_v3.4.pdf#page=122) |

> **IG 原文表注说明**：¹ `*` 表示可能受控术语约束（如申办方自定义分类或食物词表）；圆括号 `(CODELIST)` 表示绑定 CDISC/NCI 官方代码表；`ML` 为固定字面量。

### 3.3 最易混淆的 5 组变量

- **`MLDTC` vs `MLSTDTC`**：`MLDTC` 是“**收集/询问**这条记录的日期”（如 `2015-12-27` 回访）；`MLSTDTC` 是“**实际进餐开始**的日期”（如 `2015-12-24` 吃野蘑菇）。回顾问卷中两者常差几天。
- **`MLSTDTC` vs `MLENDTC`**：进餐是时间区间，但**只收集到开始时间时，`MLENDTC` 留空不复制**（与 `EX` 相反）。
- **`MLDOSE` vs `MLDOSTXT`**：数值 vs 文本/范围，互斥。
- **`MLDOSU` vs `MLDOSFRM`**：单位（`oz`、`g`、`mL`）vs 食物形态（`BAR, CHEWABLE`、`LIQUID`）。
- **`MIDS`/`RELMIDS`/`MIDSDTC`**：疾病里程碑三件套，必须**成组出现**，且 `MIDS` 须与 [[TM_试验疾病里程碑]]/[[SM_受试者疾病里程碑]] 对齐。

---

## 4. 固定受控术语（CT）摘要与 `SUPPML` / `FA` 补充清单

### 4.1 `ML` 绑定的主要 CDISC 官方代码表

通用 `(NY)`/`(ND)`/`(EPOCH)` 详见 [[CT_通用_基础受控术语]]；大体积 `(UNIT)`/`(FRM)` 见配套 [[CT_干预类_给药途径频次剂型]]。

| 代码表 | 变量 | Extensible | ML 常用取值示例 | 避坑提示 |
|---|---|---|---|---|
| `DOMAIN` (`C66734`) | `DOMAIN` | Yes | `ML` | 固定 `"ML"` |
| `NY` (`C66742`) | `MLPRESP`、`MLOCCUR` | **No** | `MLPRESP`: `"Y"`/空；`MLOCCUR`: `"Y"`/`"N"` | `MLPRESP` **严禁填 `"N"`**；非预指定 `MLOCCUR` 必空 |
| `ND` | `MLSTAT` | **No** | `"NOT DONE"` 或空 | 预指定问题未答时 `MLOCCUR` 留空，只有采到未答原因时才填 `MLREASND`。 |
| `UNIT` (`C71620`) | `MLDOSU` | Yes | `oz`、`g`、`mL`、`kcal` | 区分大小写（`oz` 不是 `OZ`），须与 CT 一致 |
| `FRM` (`C66726`) | `MLDOSFRM` | Yes | `BAR, CHEWABLE`、`LIQUID`、`SOLID` | 别把 `LIQUID` 放进 `MLDOSU` |
| `EPOCH` (`C99079`) | `EPOCH` | Yes | `SCREENING`、`TREATMENT`、`FOLLOW-UP` | 须与 `SE`/`TA` 定义一致 |

### 4.2 脂肪/热量/完食比例等餐食属性：`SUPPML` 还是 `FA`？

PK 食物效应研究经常收集标准高脂早餐的**总热量、脂肪含量、蛋白质、碳水化合物、完成百分比**等字段。标准 `ML` 表没有这些列，工程上有两种合规建模方案：

| 方案 | 适用情形 | 示例写法 |
|---|---|---|
| **方案 A：`SUPPML`**（最轻量常用） | 属性是**整顿餐食的简单静态标签/少量限定词**，无需独立访视/重复评估结构 | `IDVAR="MLSEQ"`；`QNAM="MLFAT"`（`Fat Content` = `"55 g"`）、`QNAM="MLCAL"`（`Total Calories` = `"920 kcal"`）、`QNAM="MLCMPLP"`（`Percent of Meal Consumed` = `"100"`）、`QNAM="MLPREP"`（`Preparation Method`） |
| **方案 B：`FA`（`Findings About`）** | 属性本身需要**标准化数值结果 + 单位 + 方法/重复测量**（如营养学定量分析、按食材逐项测热量/宏量营养素） | `FAOBJ = ML.MLTRT`（如 `"HIGH-FAT BREAKFAST"`）；`FATESTCD`/`FATEST` = `"CALORIES"` / `"FAT"` / `"PROTN"` / `"CARB"`（或项目扩展码）+ `FAORRES`/`FAORRESU`/`FASTRESN`/`FASTRESU`，并通过 `RELREC` 与 `ML` 关联 |

> [!tip] 选型口诀
> 字段少、仅作单次餐食说明（如“是否吃完 100%”、“是否高脂餐”、“总热量”）→ **`SUPPML`** 更简洁；若需要跨受试者统计宏量营养素数值结果（需 `ORRES`/`STRESN`/`STRESU` 三件套）或多次测量 → **[[FA_发现类About总论]]（`FA`）** + `RELREC`。

---

## 5. IG 3.4 官方 3 条 Assumptions 逐条精讲（PDF p.122–123）

| 编号 | 主题 | 官方规则核心内容与 Spec 落地要求 |
|---|---|---|
| **1** | 域边界与“兜底”定位 | ML 表示**未被 EC/EX、CM、AG、SU 涵盖的任何食物或营养项**：<br>• 1a. 研究性营养产品 → `EC`/`EX`<br>• 1b. 治疗低血糖的食物/饮料 → `CM`<br>• 1c. 糖耐量试验（GTT）葡萄糖 → `AG`<br>• 1d. 含咖啡因饮料 → `SU`<br>收集目的可是前瞻性方案规定、回顾性事件诱因排查或饮食摄入描述。 |
| **2a** | 可追加时间变量 | 可向 ML 添加任意通用 Timing 变量（如官方 Example 1 实际借用了 `MLEVLINT`）。 |
| **2b** | 进餐是区间且**严禁复制** | 食物摄入被视为发生在一个**时间区间**（而非时点）。若同时收集了开始和结束日期时间，分别放 `MLSTDTC` 和 `MLENDTC`；**若只收集到开始日期时间，严禁将其复制到 `MLENDTC`！**（留空按时点事件处理。） |
| **3** | 可借用变量与不常用变量 | 可添加任意 Identifier、Timing 或 Findings/通用观察类 Qualifier，但通常**不使用**：`--MOOD`、`--LOT`、`--LOC`、`--LAT`、`--DIR`、`--PORTOT`。 |

> [!warning] IG 3.4 原文小笔误（写 Spec 别照抄！）
> 1. **Example 1（p.123）**：正文有重复词 `"occurrence of of prespecified foods"`。
> 2. **Example 2 Row 2（p.124）**：`MLTRT` 原文误拼为 `"WHTE MILK"`（正确英文为 `"WHITE MILK"`，第 8 行已拼对）。
> 3. **Example 1 表格（p.123–124）**：示范表中使用了 `MLEVLINT`，但 `ML` 的 37 个标准规范表未列此列（属 Assumption 2a 合法借用 Timing 变量，写 Spec 须标明借用）。

---

## 6. 核心难点深度剖析：PK 食物效应研究 `ML + EX + PC` 时间对齐

在食物效应（Food-Effect）或生物等效性（BE）餐后试验中，监管审阅员最关心的是**“受试者是否在规定窗口内吃完标准高脂餐，并在规定间隔后给药与采血”**。

```text
   07:30          08:00                 08:30          09:00    09:30    10:30
     │              │                     │              │        │        │
─────●──────────────●─────────────────────●──────────────●────────●────────●────▶ 时间
  MLSTDTC        MLENDTC               EXSTDTC        PCDTC    PCDTC    PCDTC
 (开始进餐)      (吃完标准餐)          (给药;EXFAST=N) (0.5h)   (1.0h)   (2.0h)
     └─ ML 进餐 30min ─┘└─ 餐后30min给药 ─┘
     SUPPML: MLFAT/MLCAL/MLCMPLP           EX.EXSTDTC = PC.PCRFTDTC
```

**三域精确对齐 checklist**：
1. **`ML` 记完整区间**：PK 研究务必设计采集 `MLSTDTC` 与 `MLENDTC`（精确到分钟 `YYYY-MM-DDThh:mm`），否则只能退化为时点事件，无法核查“30 分钟内吃完”。
2. **`MLTPT`/`MLELTM`/`MLTPTREF`/`MLRFTDTC`**：若方案规定“给药前 30 分钟开始进餐”，可设 `MLTPTREF = "FIRST DOSE"`、`MLELTM = "-PT30M"`、`MLRFTDTC = EX.EXSTDTC`。
3. **`EX.EXFAST` 标志**：空腹周期填 `"Y"`、餐后周期填 `"N"`，与 `ML` 有无标准餐记录严格吻合。
4. **`PC` 时间基准**：`PC.PCRFTDTC` 对齐 `EX.EXSTDTC`，分析时可基于 `EXSTDTC - MLENDTC` 与 `EXSTDTC - MLSTDTC` 核查方案偏离（如进餐超时或未吃完 → 联动 `DV`）。
5. **非标准餐食描述**：标准餐的脂肪克数/百分比、总热量（kcal）、完食比例等放 `SUPPML`（或 `FA`）。

---

## 7. IG 3.4 官方 2 个 Examples 完整精编

### Example 1：低血糖前一餐 + 疑似 DILI 预指定食物排查〔IG p.123–124〕

背景：受试者 `XYZ-001-001` 有两类餐食数据：① 3 次低血糖事件（`HYPO1`–`HYPO3`）前的最后一餐；② 疑似 DILI 回访问“过去一周是否吃过野蘑菇、阿开木果、苏铁籽”。所有记录均未收集结束时间，因此 **`MLENDTC` 全部留空**。

**`ml.xpt`**

| Row | STUDYID | DOMAIN | USUBJID | MLSEQ | MLTRT | MLCAT | MLPRESP | MLOCCUR | MLDOSE | MLDOSU | MLDTC | MLSTDTC | MLENDTC | MLEVLINT | RELMIDS | MIDS | MIDSDTC |
|---:|---|---|---|---:|---|---|---|---|---:|---|---|---|---|---|---|---|---|
| 1 | XYZ | ML | XYZ-001-001 | 1 | SNACK | HYPOGLYCEMIA EVALUATION | Y | Y | | | | 2015-06-03T14:15 | | | LAST MEAL PRIOR TO | HYPO1 | 2015-06-03T19:20 |
| 2 | XYZ | ML | XYZ-001-001 | 2 | NUTRITIONAL DRINK | HYPOGLYCEMIA EVALUATION | Y | Y | 8 | oz | | 2015-09-03T08:30 | | | LAST MEAL PRIOR TO | HYPO2 | 2015-09-03T17:00 |
| 3 | XYZ | ML | XYZ-001-001 | 3 | MEAL | HYPOGLYCEMIA EVALUATION | Y | Y | | | | 2015-12-31T19:00 | | | LAST MEAL PRIOR TO | HYPO3 | 2016-01-01T10:30 |
| 4 | XYZ | ML | XYZ-001-001 | 4 | WILD MUSHROOMS | DILI EVALUATION | Y | Y | | | 2015-12-27 | 2015-12-24 | | -P1W | | | |
| 5 | XYZ | ML | XYZ-001-001 | 5 | ACKEE FRUIT | DILI EVALUATION | Y | N | | | 2015-12-27 | | | -P1W | | | |
| 6 | XYZ | ML | XYZ-001-001 | 6 | CYCAD SEEDS | DILI EVALUATION | Y | N | | | 2015-12-27 | | | -P1W | | | |

**要点解读**：
- 行 1–3：用 `MIDS`/`RELMIDS`/`MIDSDTC` 把餐食挂到低血糖里程碑实例上，无 `MLENDTC` 且**未从 `MLSTDTC` 复制**。
- 行 4：`MLDTC = 2015-12-27`（回访收集日）≠ `MLSTDTC = 2015-12-24`（吃野蘑菇日）；借用 `MLEVLINT = -P1W` 表达评估窗。
- 行 5–6：预指定但未吃（`MLOCCUR = "N"`），`MLSTDTC` 留空，保留阴性结果。

### Example 2：学校食堂环境干预研究（食品卡数据）〔IG p.124〕

背景：连续 3 周、每周 1 天追踪受试者 `ABC123-001` 在食堂摄入的每项食品。**每种食物一行**，同一天多条记录共享相同 `MLSTDTC` 与 `VISITNUM`。（注：原文 Row 2 拼写为 `WHTE MILK`，下表保留原貌并加注。）

**`ml.xpt`**

| Row | STUDYID | DOMAIN | USUBJID | MLSEQ | MLTRT | VISITNUM | VISIT | MLSTDTC |
|---:|---|---|---|---:|---|---:|---|---|
| 1 | ABC123 | ML | ABC123-001 | 1 | FRUIT ROLLUP | 1 | WEEK 1 | 2015-09-09 |
| 2 | ABC123 | ML | ABC123-001 | 2 | WHITE MILK *(原文误印 WHTE MILK)* | 1 | WEEK 1 | 2015-09-09 |
| 3 | ABC123 | ML | ABC123-001 | 3 | PEANUT BUTTER SANDWICH | 1 | WEEK 1 | 2015-09-09 |
| 4 | ABC123 | ML | ABC123-001 | 4 | BANANA | 2 | WEEK 2 | 2015-09-17 |
| 5 | ABC123 | ML | ABC123-001 | 5 | CHOCOLATE MILK | 2 | WEEK 2 | 2015-09-17 |
| 6 | ABC123 | ML | ABC123-001 | 6 | PIZZA | 2 | WEEK 2 | 2015-09-17 |
| 7 | ABC123 | ML | ABC123-001 | 7 | APPLE | 3 | WEEK 3 | 2015-09-22 |
| 8 | ABC123 | ML | ABC123-001 | 8 | WHITE MILK | 3 | WEEK 3 | 2015-09-22 |
| 9 | ABC123 | ML | ABC123-001 | 9 | SALAD | 3 | WEEK 3 | 2015-09-22 |

---

## 8. Spec 撰写要点

### 8.1 编写 ML Spec 的必检清单

| Spec 工作表 | 必检项 |
|---|---|
| **`Datasets`** | Dataset=`ML`、Label=`Meal Data`、Class=`INTERVENTIONS`、Keys=`STUDYID, USUBJID, MLTRT, MLSTDTC`、Repeating=`Yes`。 |
| **`Variables`** | 按 37 个官方物理顺序排列；区分 9 个 `Num` 与 28 个 `Char`；若借用 `MLEVLINT`/`MLDOSFRQ`/`MLDOSRGM`/`MLDOSTOT`/`MLREASOC`，在 Spec 中备注来源并确保 **`MLDOSFRQ`/`MLDOSRGM` Role = `Record Qualifier`**。 |
| **`Methods`** | 写明 **ML vs EC/EX/CM/AG/SU 分域规则**、**`MLSTDTC` 不复制到 `MLENDTC` 规则**、`MLDTC` 与 `MLSTDTC` 区分、预指定四件套逻辑、`MLDY`/`MLSTDY`/`MLENDY` 计算、与 `EX`/`PC` 时间对齐及 `MIDS` 匹配规则。 |
| **`CodeLists`** | 绑定 `(NY)`/`(ND)`/`(UNIT)`/`(FRM)`/`(EPOCH)`；若有脂肪/热量等补充属性，定义 `SUPPML`（或 `FA`）元数据。 |

---

## 9. 与其他域的跨表一致性勾稽矩阵

| 关联域 | 关键勾稽规则（QC 必查） |
|---|---|
| [[DM_人口学]] | `ML.USUBJID ⊆ DM.USUBJID`；`MLDY`/`MLSTDY`/`MLENDY` 与 `DM.RFSTDTC` 严格对齐（无第 0 天）。 |
| [[SU_物质使用]] | 含咖啡因饮料必须在 **SU** 而非 ML；核查茶、咖啡、可乐、能量饮料是否误入 ML。 |
| [[CM_合并用药]] | 治疗低血糖事件的食物/葡萄糖片必须在 **CM** 而非 ML。 |
| [[AG_操作剂]] | 糖耐量试验（GTT）给的葡萄糖必须在 **AG** 而非 ML。 |
| [[EX_暴露]] / [[EC_按收集方式记录的暴露]] | 研究性营养产品进 EX/EC；食物效应研究中 `EX.EXFAST="N"` 的周期应有对应餐食 `ML` 记录，且 `MLENDTC ≤ EXSTDTC`（按方案窗核查）。 |
| [[PC_药代动力学浓度]] | `MLRFTDTC` / `PC.PCRFTDTC` 对齐给药时间 `EX.EXSTDTC`；核查餐食起止与采血时点无逻辑倒置。 |
| [[TM_试验疾病里程碑]] / [[SM_受试者疾病里程碑]] | `ML.MIDS` 必须能在 `SM.MIDS` 中找到，且 `MIDSDTC` 与对应里程碑日期一致；`MIDS`/`RELMIDS`/`MIDSDTC` 须成组出现。 |
| [[SUPP_补充限定]] / [[FA_发现类About总论]] | `SUPPML` 的 `RDOMAIN='ML'`、`IDVAR='MLSEQ'`、`IDVARVAL` 存在于 `ML`；用 `FA` 记录热量/脂肪时核查 `RELREC` 完整性。 |
| [[SV_受试者访视]] / [[SE_受试者元素]] | `VISITNUM`/`VISIT` 与 `SV`/`TV` 一致；`EPOCH`/`TAETORD` 落入 `SE` 对应区间。 |

---

## 10. 常见错误清单 + Pinnacle 21 核查对照与 cSDRG 模板

### 10.1 高频错误快速自查表

| 类别 | 典型错误 | 正确做法 |
|---|---|---|
| **分域** | 把咖啡/茶、治疗低血糖糖水、OGTT 葡萄糖写进 ML | 分别归入 [[SU_物质使用]]、[[CM_合并用药]]、[[AG_操作剂]] |
| **时间语义** | 只收集到开始时间，却把 `MLSTDTC` 复制到 `MLENDTC` | **Assumption 2b 禁止复制**，`MLENDTC` 留空 |
| **时间语义** | 把回顾问卷收集日 `MLDTC` 填进 `MLSTDTC` | `MLDTC`=收集时间，`MLSTDTC`=实际进餐开始时间 |
| **主题/量** | `MLTRT="NUTRITIONAL DRINK 8 oz"` | 拆为 `MLTRT="NUTRITIONAL DRINK"`、`MLDOSE=8`、`MLDOSU="oz"` |
| **互斥** | `MLDOSE` 与 `MLDOSTXT` 同时有值 | 二选一，不得同时填充 |
| **CT** | 把 `LIQUID` 写进 `MLDOSU`、`oz` 写进 `MLDOSFRM` | 单位进 `MLDOSU` (`UNIT`)，形态进 `MLDOSFRM` (`FRM`) |
| **预指定** | 非预指定餐食填了 `MLOCCUR`；`MLOCCUR="N"` 填了日期/份量 | 非预指定 `MLOCCUR` 必空；未吃记录 `MLSTDTC`/`MLDOSE` 留空 |
| **里程碑** | 填了 `RELMIDS` 但 `MIDS` 或 `MIDSDTC` 为空，或 `MIDS` 不在 `SM` 中 | 三件套成对出现，且与 `TM`/`SM` 精确一致 |

### 10.2 高频 Pinnacle 21（SDTMIG 3.4）核查提示与 cSDRG 说明模板

| 检查点（编号与级别以目标 P21 规则库为准） | 常见触发原因 | 是真错吗？ / 处理与 cSDRG 话术 |
|---|---|---|
| 缺少 Req `MLTRT` | `MLTRT` 为空 | **真错，必改**。 |
| `MLENDTC` 早于 `MLSTDTC` | 录入错误或跨午夜日期错误 | **真错，必改**。核查源数据。 |
| `CT2002`（可扩展码表术语检查：`MLDOSU`/`MLDOSFRM` 非 CT；具体规则号与级别以目标 P21 规则库为准） | 自由文本未映射标准术语 | **真错，必改**；确需扩展（`Extensible=Yes`）须在 Define-XML 声明。 |
| 状态与结果互斥检查点（`MLSTAT="NOT DONE"` 逻辑冲突；具体规则号以目标 P21 规则库为准） | 同时填 `MLOCCUR` 或明确未做且已采原因却缺 `MLREASND` | **真错，必改**。未答时 `MLOCCUR` 必空；有明确原因时补 `MLREASND`。 |
| `MLDOSE` 与 `MLDOSTXT` 同时有值 | 数值与文本描述冲突 | **真错，必改**。 |
| 变量元数据检查点（借用 `MLDOSFRQ`/`MLDOSRGM` Role 与 IG 3.4 勘误不符；具体规则号以目标 P21 规则库为准） | Role 误标为 `Variable Qualifier` | **真错，必改**。按 Appendix E 6.1 标为 **`Record Qualifier`**。 |
| 受试者引用完整性检查点（`USUBJID` 不在 `DM`；具体规则号以目标 P21 规则库为准） | 孤儿受试者 | **真错，必改**。 |

---

## 11. SDTMIG v3.4 vs v3.3 完整差异清单（含 Appendix E p.455）

| 变更项 | SDTMIG v3.3 | SDTMIG v3.4 | Spec 升级动作 |
|---|---|---|---|
| **标准变量集** | 37 个 | 37 个（无增删） | 维持 37 列结构 |
| **ISO 8601 格式说明** | 笼统写 `ISO 8601` | 细化为 `ISO 8601 datetime or interval` / `ISO 8601 duration` | 更新 Variables Spec Format 列 |
| **借用 `--DOSFRQ` / `--DOSRGM` Role** | `Variable Qualifier` | 若按需借用 `MLDOSFRQ`/`MLDOSRGM`，按 Appendix E 6.1 均为 **`Record Qualifier`** | 仅借用时核对 Role |
| **通用变量 `--REASOC`** | 仅作补充限定词 | 晋升为 SDTM v2.0 标准变量（可按需借用 `MLREASOC`） | 预指定未吃有原因时优先用 `MLREASOC` |
| **结构 / Key / 示例** | 相同 | 不变（`Example 1`、`Example 2` 延续） | `TS` 升级 `SDTIGVER=3.4`、`SDTMVER=2.0` |

---

## 12. 原文页码速查与进阶自测题

### 12.1 原文页码速查（`SDTMIG_v3.4.pdf`）

| 内容 | PDF 页码 |
|---|---|
| 6.1.4 ML Description / Specification（37 标准变量） | 121–122 |
| ML Assumptions 1–3（四域边界、不复制 `MLENDTC`、不常用变量） | 122–123 |
| ML Example 1（低血糖里程碑三件套 + DILI 预指定排查 & `MLEVLINT`） | 123–124 |
| ML Example 2（学校食堂干预食品卡数据） | 124 |
| 联动参考：`EX.EXFAST` / Appendix E 6.1 (`--DOSFRQ`/`--DOSRGM`) | 105 / 455 |

### 12.2 进阶自测题（7 题，点击展开答案）

> [!question]- 题 1：低血糖发作时护士给受试者喝了一杯橙汁升糖，同时受试者回顾了发作前 3 小时吃的三明治。这两条记录分别放哪个域？
> 用于**治疗低血糖**的橙汁 → **[[CM_合并用药]]**；发作前的普通餐食三明治 → **ML**（可用 `MIDS`/`RELMIDS`/`MIDSDTC` 挂到该次低血糖事件）。

> [!question]- 题 2：在 `ML` 域中，如果 CRF 只收集到了进餐开始时间 `2024-05-01T08:00`，没有收集结束时间，能把 `MLSTDTC` 复制到 `MLENDTC` 吗？
> **严禁复制！** Assumption 2b 明确规定：若仅收集到开始日期时间，**不得**复制到 `MLENDTC`，应留空按时点事件处理（这与 `EX` 的规则相反）。

> [!question]- 题 3：Ⅰ期食物效应试验中，标准高脂早餐的脂肪克数（55 g）、总热量（920 kcal）和完食比例（100%）应该放哪里？
> 标准 `ML` 表无这些列。推荐两种合规方案：简单静态属性放 **`SUPPML`**（如 `MLFAT`/`MLCAL`/`MLCMPLP`）；若需定量结果三件套（`ORRES`/`STRESN`/`STRESU`）或多次测量，则放 **[[FA_发现类About总论]]（`FA`）** 并用 `RELREC` 关联 `ML`。

> [!question]- 题 4：`ML` 的 37 个标准变量里有多少个 `Exp` 变量？`MLSTDTC` 是什么 Core？
> **0 个 `Exp` 变量**（Req 5 / Exp 0 / Perm 32）。`MLSTDTC` 和 `MLENDTC` 都是 **`Perm`**。

> [!question]- 题 5：标准 `ML` 规范表有 `MLDOSFRQ` 和 `MLDOSRGM` 吗？如果某项目按需借用它们，v3.4 中它们的 Role 应该是什么？
> 标准 37 个变量表中**没有**这两个变量；但可从 Interventions 通用观察类按需借用，按 **Appendix E 6.1**（与 SDTM v2.0 对齐），二者的 Role 必须标为 **`Record Qualifier`**。

> [!question]- 题 6：受试者在 2024-04-02 随访时回答“2024-03-28 吃过野蘑菇”。`2024-04-02` 和 `2024-03-28` 分别填哪个变量？
> `2024-04-02`（收集/询问日期）→ **`MLDTC`**；`2024-03-28`（实际进食开始日期）→ **`MLSTDTC`**。

> [!question]- 题 7：食物效应研究中，空腹周期给药与餐后周期给药，如何与 `EX`、`PC` 进行时间对齐与交叉核查？
> ① `EX` 用 `EXFAST = "Y"/"N"` 区分空腹/餐后周期；② 餐后周期 `ML` 记完整起止时间 `MLSTDTC`/`MLENDTC`，核查 `MLENDTC ≤ EXSTDTC` 及方案规定餐给间隔；③ `PC.PCRFTDTC` 对齐 `EX.EXSTDTC`，`ML` 如使用相对计划时间点，也应以给药时间作 `MLTPTREF`/`MLRFTDTC`。

---

## 相关笔记

- [[00_SDTM教程总索引]]
- [[03_域的分类与数据集结构]]
- [[04_变量角色与Core属性]]
- [[05_变量命名与派生规则]]
- [[06_日期时间与ISO8601]]
- [[07_受控术语与编码]]
- [[CT_通用_基础受控术语]]
- [[DM_人口学]]
- [[SU_物质使用]]
- [[CM_合并用药]]
- [[AG_操作剂]]
- [[EX_暴露]]
- [[EC_按收集方式记录的暴露]]
- [[PC_药代动力学浓度]]
- [[SM_受试者疾病里程碑]]
- [[TM_试验疾病里程碑]]
- [[FA_发现类About总论]]
- [[QS_问卷]]
- [[SUPP_补充限定]]
- [[RELREC_记录关系]]
- [[09_DefineXML与Pinnacle21]]
- [[10_版本差异_v3.3与v3.4]]
