---
title: EX 暴露（Exposure）
tags:
  - SDTM
  - SDTMIG34
  - 干预类
  - EX
  - Spec参考
category: 干预类域
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
related:
  - "[[00_SDTM教程总索引]]"
  - "[[DM_人口学]]"
  - "[[SE_受试者元素]]"
  - "[[EC_按收集方式记录的暴露]]"
  - "[[CM_合并用药]]"
  - "[[PR_操作与程序]]"
  - "[[AG_操作剂]]"
  - "[[DA_药物计数]]"
  - "[[FA_发现类About总论]]"
  - "[[SUPP_补充限定]]"
  - "[[RELREC_记录关系]]"
  - "[[CT_干预类_给药途径频次剂型]]"
  - "[[CT_通用_基础受控术语]]"
created: 2026-12-06
updated: 2026-12-20
---

# EX 暴露（Exposure）

> 域规范表 [IG 第 104 页](../../SDTMIG_v3.4.pdf#page=104) 至 [IG 第 105 页](../../SDTMIG_v3.4.pdf#page=105) · [来源索引](../../SDTMIG_v3.4_来源索引.md) · [变量与数据集出处](../../SDTMIG_v3.4_来源文件/变量逐行出处.md) · [规则及行号](../../SDTMIG_v3.4_来源文件/校验规则出处.md)
> 页码对应 IG 原表。中文释义、来源候选项、长度和项目示例包含教学补充。

> [!summary] 定位：写 EX Spec 的单点参考手册（无需再翻 IG 3.4）
> - EX 是**方案规定试验治疗（protocol-specified study treatment）**的“分析版暴露账本”：只记录**实际接受**的治疗、统一使用**方案规定单位**（如 `mg`、`mg/kg`、`mg/m2`）、按**恒定剂量区间**切分（一区间一行）。它是 `DM.RFXSTDTC`/`RFXENDTC` 的**唯一权威来源**。
> - 本文档完整收录 **SDTMIG v3.4 Section 6.1.3.1（PDF 第 103–107 页）** 及 **§6.1.3.3 联动 Examples（第 111–120 页）**、**Appendix E（第 455 页）** 的全部元数据、**37 个标准变量逐字规范**、**Assumptions 1–6**、**Spec 要点与 P21/cSDRG 对照**。
> - **v3.4 核心要点**：① EX **只含实际接受的方案治疗**，故一般不用 `EXMOOD`；② **`EXDOSFRQ`、`EXDOSRGM`** Role 正式变更为 **`Record Qualifier`**（注：**`EXROUTE`** 在 v3.4 Final PDF 规范表 p.104 原印 `Variable Qualifier`，官方勘误后同为 **`Record Qualifier`**）；③ **漏服/未给药不进 EX**（表现为区间缺口），`EXDOSE = 0` 仅用于 **安慰剂**。
> - 配套受控术语库：[[CT_干预类_给药途径频次剂型]]（`ROUTE`/`FREQ`/`FRM`/`UNIT` 高频子集/`EXADJ` 参考）｜ 共享基础 CT：[[CT_通用_基础受控术语]]。
> - Excel 可直接复制粘贴的 Spec 模板：[EX_Variables_IG34.csv](../11_Spec模板库/EX_Variables_IG34.csv)（37 标准变量 + 3 允许追加访视变量）｜ [EX_CM_CodeLists_IG34.csv](../11_Spec模板库/EX_CM_CodeLists_IG34.csv)（UTF-8 with BOM）。

分类：干预类域 ｜ 总索引：[[00_SDTM教程总索引]] ｜ 孪生域：[[EC_按收集方式记录的暴露]] ｜ 配套码表：[[CT_干预类_给药途径频次剂型]] ｜ 相关：[[DM_人口学]]、[[SE_受试者元素]]、[[CM_合并用药]]、[[AG_操作剂]]、[[RELREC_记录关系]]

---

## 1. EX 定位与边界（放什么 / 不放什么）

EX（Exposure）属于 **Interventions（干预类）** 域，专门记录受试者对**方案规定试验治疗**的**实际暴露**细节（含研究性药物、阳性对照药、安慰剂等）。凡包含方案规定试验治疗的研究，**必须**提交 EX。

| ✅ 放 EX | ❌ 不放 EX（应放哪里） |
|---|---|
| 方案规定试验药 / 阳性对照药 / 安慰剂（`EXTRT = "PLACEBO"`、`EXDOSE = 0`） | 非方案规定用药、自购药、治疗 AE 用药 → [[CM_合并用药]] |
| **实际接受**的治疗暴露（统一换算为方案单位 `mg`、`mg/kg`、`mg/m2`） | 原始收集量（片数、mL、浓度）、计划给药 `SCHEDULED`、漏服 `ECOCCUR="N"` → [[EC_按收集方式记录的暴露]] |
| 由片数×规格、体积×浓度÷体重等派生后的分析口径暴露 | 检查/操作过程中使用的制剂（造影剂、麻醉剂、激发剂）→ [[AG_操作剂]] |
| | 药物发放、回收、清点数量 → [[DA_药物计数]] |
| | 手术与非药物操作 → [[PR_操作与程序]]；普通餐食 → [[ML_餐食]]；烟酒咖啡 → [[SU_物质使用]] |
| | 仍处于**盲态**且无法用方案单位表达剂量时 → **EX 暂不填**（待揭盲后补齐；原始给药先留 EC） |

> [!tip] EX 与 EC 一句话分工
> **EC 面向溯源（原始收据：2 片、99 mL、5.5 mg/mL、漏服原因），EX 面向分析（统一账本：20 mg、9.9 mg/kg、缺口体现漏服）。**
> 若研究为开放标签且 CRF 直接按方案单位收集（EC 与 EX 逐行完全重复），则可**只交 EX、省略 EC**（见 §6 Example 4）。

**常见暴露判定来源（IG Assumption 1c，可信度由最直接到最间接）：**
1. 研究者**实际观察**到给药；
2. 自动发药设备记录的给药；
3. 受试者**回忆**；
4. 由**药物计数（DA）**数据推导；
5. 由**方案（Protocol）**推导。

来源越间接，越必须在 **Define-XML**（与 cSDRG）中写明派生方法与假设。

---

## 2. 数据集级元数据与物理结构（Datasets Spec 直接抄）

### 2.1 `Datasets` 表标准元数据

| 元数据属性 | 标准取值 | 备注 |
|---|---|---|
| Dataset Name | `EX` | 域缩写大写 |
| Filename | `ex.xpt` | SAS Transport V5 文件名小写 |
| Dataset Label | `Exposure` | ≤40 字符 |
| Class | `INTERVENTIONS` | 干预类 |
| Structure | `One record per protocol-specified study treatment, constant-dosing interval, per subject` | 每受试者、每方案规定治疗、每恒定剂量区间一行 |
| Purpose | `Tabulation` | 制表数据集 |
| Repeating | `Yes` | 同一受试者可有多条记录 |
| IsReferenceData | `No` | 受试者级数据 |
| Primary Keys | `STUDYID`, `USUBJID`, `EXTRT`, `EXSTDTC` | 来自 `ALL_Datasets_IG34.csv` / IG §3.2.1 |
| 排序建议 | `STUDYID`, `USUBJID`, `EXSEQ` | `EXSEQ` 建议按时间递增 |
| 配套数据集 | `EC`（`ec.xpt`）、`SUPPEX`（`suppex.xpt`）、`RELREC` | 有原始收集值、补充限定或跨域关联时生成 |
| 标准变量总数 | **37 个** | **Req 5 / Exp 5 / Perm 27**；**Char 31 / Num 6**（`EXSEQ`、`EXDOSE`、`TAETORD`、`EXSTDY`、`EXENDY`、`EXTPTNUM` 为 Num） |

### 2.2 允许追加变量与明确禁用/慎用变量（Assumption 4a & 6）

| 类别 | 变量 | 精确规则与摆放位置 |
|---|---|---|
| **允许追加（条件限制）** | `VISITNUM`、`VISIT`、`VISITDY` | 仅当恒定剂量区间内的实际暴露完全限于一次临床接触时，才考虑使用 VISITNUM、VISIT、VISITDY。列序在 EXADJ 后、EPOCH 前。发药访视不能代替实际暴露区间。见 [IG 3.4 第 106 页](../../SDTMIG_v3.4_来源文件/CDISC_登录下载/SDTMIG_v3.4-FINAL_2022-07-21.pdf#page=106)。 |
| **一般不使用（Assumption 6a/6d）** | `--MOOD`、`--PRESP`、`--OCCUR`、`--STAT`、`--REASND` | 因 EX **仅含实际接受的方案治疗**，一般不使用 `EXMOOD` 与上述 4 个限定词（漏服/未给药应放 EC 的 `ECOCCUR="N"` + `ECREASOC`）。 |
| **与 EC 并用时禁用（Assumption 6c）** | `EXVAMT`、`EXVAMTU` | 若同时实现 EC，溶媒/收集量应放 EC 的 `ECDOSE`/`ECDOSU`（或按需 `ECVAMT`/`ECVAMTU`），EX 中不再使用 `EXVAMT`/`EXVAMTU`。 |
| **拟弃用（Assumption 6b）** | `EXDOSTOT` | EX 标准规范表已未收录（但原表 `EXDOSU` Notes 残留提及）。建议改用 `EXDOSE` + `EXDOSFRQ` + 时间变量。 |

**“恒定剂量区间”切分原则**：区间内**治疗、剂量、频次、途径、剂型、EPOCH、输注速率**必须全部恒定；**任一变化即在变化当天切开**。例如“每周一次、连续 6 周”：若未收集每次给药细节，可建 **1 条**（覆盖 6 周）；若逐次监测，最多建 **6 条**（每周 1 条）。

---

## 3. 37 个标准变量全量规范表（Variables Spec 直接抄）

> Excel 直接复制粘贴模板：[EX_Variables_IG34.csv](../11_Spec模板库/EX_Variables_IG34.csv)（UTF-8 with BOM，37 标准变量 + 3 允许追加访视变量）。

### 3.1 功能分组速记导航（4 组共 37 个）

| 分组 | 回答的问题 | 包含变量 | 数量 |
|---|---|---|---|
| ① 标识 | 谁、第几条、与哪条 EC/VS 关联？ | `STUDYID`、`DOMAIN`、`USUBJID`、`EXSEQ`、`EXGRPID`、`EXREFID`、`EXSPID`、`EXLNKID`、`EXLNKGRP` | 9 |
| ② 主题与分类 | 什么试验药、属什么类别？ | `EXTRT`、`EXCAT`、`EXSCAT` | 3 |
| ③ 剂量、方式与调整 | 多少（方案单位）、怎么给、为何调？ | `EXDOSE`、`EXDOSTXT`、`EXDOSU`、`EXDOSFRM`、`EXDOSFRQ`、`EXDOSRGM`、`EXROUTE`、`EXLOT`、`EXLOC`、`EXLAT`、`EXDIR`、`EXFAST`、`EXADJ` | 13 |
| ④ 时间与时点 | 何时开始/结束、第几天、哪个时点？ | `TAETORD`、`EPOCH`、`EXSTDTC`、`EXENDTC`、`EXSTDY`、`EXENDY`、`EXDUR`、`EXTPT`、`EXTPTNUM`、`EXELTM`、`EXTPTREF`、`EXRFTDTC` | 12 |

### 3.2 官方物理顺序 37 变量逐字规范表（核对 PDF p.104–105）

| # | Variable Name | 官方 Variable Label | Type | CT / Codelist / Format¹ | Role | Core | Spec 常用 Origin | 中文释义与 CDISC Notes 细则 |
|---:|---|---|---|---|---|---|---|---|
| 1 | `STUDYID` | Study Identifier | Char | — | Identifier | **Req** | Protocol | 研究唯一编号；全库所有域一致。 [IG 第 104 页](../../SDTMIG_v3.4.pdf#page=104) |
| 2 | `DOMAIN` | Domain Abbreviation | Char | `EX` | Identifier | **Req** | Assigned | 域两字符缩写，固定填 `"EX"`。 [IG 第 104 页](../../SDTMIG_v3.4.pdf#page=104) |
| 3 | `USUBJID` | Unique Subject Identifier | Char | — | Identifier | **Req** | Derived | 全局唯一受试者编号，须与 `DM.USUBJID` 一致。 [IG 第 104 页](../../SDTMIG_v3.4.pdf#page=104) |
| 4 | `EXSEQ` | Sequence Number | **Num** | — | Identifier | **Req** | Derived | 受试者内唯一序号，可为任意有效数字；建议按时间递增。 [IG 第 104 页](../../SDTMIG_v3.4.pdf#page=104) |
| 5 | `EXGRPID` | Group ID | Char | — | Identifier | Perm | Assigned / CRF | 将同一受试者的一组相关记录绑定（如联合方案）。 [IG 第 104 页](../../SDTMIG_v3.4.pdf#page=104) |
| 6 | `EXREFID` | Reference ID | Char | — | Identifier | Perm | CRF / Assigned | 内部/外部标识，如药盒号（kit number）、瓶签、药瓶 ID。 [IG 第 104 页](../../SDTMIG_v3.4.pdf#page=104) |
| 7 | `EXSPID` | Sponsor-Defined Identifier | Char | — | Identifier | Perm | CRF / Assigned | 申办方自定义引用号（如 CRF 行号或数据库记录号）。 [IG 第 104 页](../../SDTMIG_v3.4.pdf#page=104) |
| 8 | `EXLNKID` | Link ID | Char | — | Identifier | Perm | Assigned / Derived | 跨域关联中的单条 EX 记录标识。多条 EC 对应一条 EX 时，可用 `ECLNKGRP` 对 `EXLNKID`。 [IG 第 104 页](../../SDTMIG_v3.4.pdf#page=104) |
| 9 | `EXLNKGRP` | Link Group ID | Char | — | Identifier | Perm | Assigned / Derived | 标识相关的一组 EX 记录。第 119 页原例在 ONE 端使用此列。新建关系按第 1.5 节勘误区分单条标识和组标识。 [IG 第 104 页](../../SDTMIG_v3.4.pdf#page=104) |
| 10 | `EXTRT` | Name of Treatment | Char | `*` | **Topic** | **Req** | Derived / CRF | 方案规定试验治疗名称。**只写药名，不含剂量/剂型**（如 `"ASPIRIN"`）；安慰剂填 `"PLACEBO"`（`EXDOSE=0`）。 [IG 第 104 页](../../SDTMIG_v3.4.pdf#page=104) |
| 11 | `EXCAT` | Category of Treatment | Char | `*` | Grouping Qualifier | Perm | Assigned / CRF | 治疗大类。官方示例：`"ACTIVE COMPARATOR"`。 [IG 第 104 页](../../SDTMIG_v3.4.pdf#page=104) |
| 12 | `EXSCAT` | Subcategory of Treatment | Char | `*` | Grouping Qualifier | Perm | Assigned / CRF | `EXCAT` 下的进一步细分。 [IG 第 104 页](../../SDTMIG_v3.4.pdf#page=104) |
| 13 | `EXDOSE` | Dose | **Num** | — | Record Qualifier | **Exp** | Derived / CRF | 数值型剂量（方案单位）。与 `EXDOSTXT` **严格互斥**；安慰剂填 `0`；漏服不进 EX。 [IG 第 104 页](../../SDTMIG_v3.4.pdf#page=104) |
| 14 | `EXDOSTXT` | Dose Description | Char | — | Record Qualifier | Perm | Derived / CRF | 非数值/范围剂量文本（如 `"200-400"`）。与 `EXDOSE` **严格互斥**。 [IG 第 104 页](../../SDTMIG_v3.4.pdf#page=104) |
| 15 | `EXDOSU` | Dose Units | Char | `(UNIT)` | **Variable Qualifier** | **Exp** | Protocol / Derived | **方案规定单位**（如 `"ng"`、`"mg"`、`"mg/kg"`、`"mg/m2"`）。注：原表 Notes 仍提 `EXDOSTOT`，但 EX 规范表无此列。 [IG 第 104 页](../../SDTMIG_v3.4.pdf#page=104) |
| 16 | `EXDOSFRM` | Dose Form | Char | `(FRM)` | **Variable Qualifier** | **Exp** | Protocol / CRF | 剂型（如 `"TABLET"`、`"LOTION"`）。 [IG 第 104 页](../../SDTMIG_v3.4.pdf#page=104) |
| 17 | `EXDOSFRQ` | Dosing Frequency per Interval | Char | `(FREQ)` | **Record Qualifier** | Perm | Protocol / CRF | 给药频次（如 `"Q2H"`、`"QD"`、`"BID"`）。**v3.4 角色由 Variable Qualifier 改为 Record Qualifier**。 [IG 第 104 页](../../SDTMIG_v3.4.pdf#page=104) |
| 18 | `EXDOSRGM` | Intended Dose Regimen | Char | — | **Record Qualifier** | Perm | Protocol / CRF | 计划方案文本（如 `"TWO WEEKS ON, TWO WEEKS OFF"`）。**v3.4 角色改为 Record Qualifier**。 [IG 第 104 页](../../SDTMIG_v3.4.pdf#page=104) |
| 19 | `EXROUTE` | Route of Administration | Char | `(ROUTE)` | **Record Qualifier** | Perm | Protocol / CRF | 给药途径（如 `"ORAL"`、`"INTRAVENOUS"`）。*注：SDTMIG v3.4 原排印版 PDF p.104 印为 `Variable Qualifier`，已按 CDISC 官方 Errata 更正为 `Record Qualifier`。* [IG 第 104 页](../../SDTMIG_v3.4.pdf#page=104) [勘误阅读版第 2 页](../../SDTMIG_v3.4_官方勘误.pdf#page=2) |
| 20 | `EXLOT` | Lot Number | Char | — | Record Qualifier | Perm | CRF / Assigned | 产品批号。 [IG 第 104 页](../../SDTMIG_v3.4.pdf#page=104) |
| 21 | `EXLOC` | Location of Dose Administration | Char | `(LOC)` | Record Qualifier | Perm | CRF | 给药部位（如 `"ARM"`、`"LIP"`、`"ABDOMEN"`）。 [IG 第 104 页](../../SDTMIG_v3.4.pdf#page=104) |
| 22 | `EXLAT` | Laterality | Char | `(LAT)` | Variable Qualifier | Perm | CRF | 解剖部位侧别（如 `"LEFT"`、`"RIGHT"`）。 [IG 第 104 页](../../SDTMIG_v3.4.pdf#page=104) |
| 23 | `EXDIR` | Directionality | Char | `(DIR)` | Variable Qualifier | Perm | CRF | 解剖部位方向（如 `"ANTERIOR"`、`"LOWER"`、`"PROXIMAL"`、`"UPPER"`）。 [IG 第 105 页](../../SDTMIG_v3.4.pdf#page=105) |
| 24 | `EXFAST` | Fasting Status | Char | `(NY)` | Record Qualifier | Perm | CRF | 是否空腹给药（`"Y"`/`"N"`）。 [IG 第 105 页](../../SDTMIG_v3.4.pdf#page=105) |
| 25 | `EXADJ` | Reason for Dose Adjustment | Char | `*` | Record Qualifier | Perm | CRF | 剂量调整原因（注意 `EXADJ` CT 列标 `*`，而 `ECADJ` 为空）。 [IG 第 105 页](../../SDTMIG_v3.4.pdf#page=105) |
| 26 | `TAETORD` | Planned Order of Element within Arm | **Num** | — | Timing | Perm | Derived | 暴露开始所在 Element 在 Arm 中的计划顺序。 [IG 第 105 页](../../SDTMIG_v3.4.pdf#page=105) |
| 27 | `EPOCH` | Epoch | Char | `(EPOCH)` | Timing | Perm | Derived | 试验阶段（如 `"RUN-IN"`、`"TREATMENT"`），须与 `TA`/`SE` 一致。 [IG 第 105 页](../../SDTMIG_v3.4.pdf#page=105) |
| 28 | `EXSTDTC` | Start Date/Time of Treatment | Char | `ISO 8601 datetime or interval` | Timing | **Exp** | Derived / CRF | 开始日期时间；`DM.RFXSTDTC = MIN(EXSTDTC)`。 [IG 第 105 页](../../SDTMIG_v3.4.pdf#page=105) |
| 29 | `EXENDTC` | End Date/Time of Treatment | Char | `ISO 8601 datetime or interval` | Timing | **Exp** | Derived / CRF | 结束日期时间。**时点给药**（口服片、预充注射器）仅收集一个时间时，**必须复制 `EXSTDTC`**。 [IG 第 105 页](../../SDTMIG_v3.4.pdf#page=105) |
| 30 | `EXSTDY` | Study Day of Start of Treatment | **Num** | — | Timing | Perm | Derived | 开始研究日（相对 `DM.RFSTDTC`，无第 0 天）。 [IG 第 105 页](../../SDTMIG_v3.4.pdf#page=105) |
| 31 | `EXENDY` | Study Day of End of Treatment | **Num** | — | Timing | Perm | Derived | 结束研究日（相对 `DM.RFSTDTC`，无第 0 天）。 [IG 第 105 页](../../SDTMIG_v3.4.pdf#page=105) |
| 32 | `EXDUR` | Duration of Treatment | Char | `ISO 8601 duration` | Timing | Perm | CRF | 仅 CRF 直接收集持续时间时填入；**不得由起止日期推算**。 [IG 第 105 页](../../SDTMIG_v3.4.pdf#page=105) |
| 33 | `EXTPT` | Planned Time Point Name | Char | — | Timing | Perm | Protocol / CRF | 计划给药时间点名称（如 `"AM"`、`"PM"`、`"30 MINUTES PRIOR"`）。 [IG 第 105 页](../../SDTMIG_v3.4.pdf#page=105) |
| 34 | `EXTPTNUM` | Planned Time Point Number | **Num** | — | Timing | Perm | Assigned / Protocol | `EXTPT` 数值版，用于排序。 [IG 第 105 页](../../SDTMIG_v3.4.pdf#page=105) |
| 35 | `EXELTM` | Planned Elapsed Time from Time Point Ref | Char | `ISO 8601 duration` | Timing | Perm | Protocol | 相对 `EXTPTREF` 的计划经过时间（非钟点时间，如 `"-PT30M"`）。 [IG 第 105 页](../../SDTMIG_v3.4.pdf#page=105) |
| 36 | `EXTPTREF` | Time Point Reference | Char | — | Timing | Perm | Protocol | 参照时点名称（如 `"PREVIOUS DOSE"`、`"PREVIOUS MEAL"`、`"STD BREAKFAST"`）。 [IG 第 105 页](../../SDTMIG_v3.4.pdf#page=105) |
| 37 | `EXRFTDTC` | Date/Time of Reference Time Point | Char | `ISO 8601 datetime or interval` | Timing | Perm | CRF / Derived | `EXTPTREF` 对应的具体日期时间。 [IG 第 105 页](../../SDTMIG_v3.4.pdf#page=105) |

> ¹ 列内 `*` 表示可能受控术语约束；括号 `(CODELIST)` 对应 CDISC/NCI 官方代码表，高频条目见 [[CT_干预类_给药途径频次剂型]] 与 [[CT_通用_基础受控术语]]。

---

## 4. 官方 Assumptions 精要（IG §6.1.3.1，p.105–107）

| 编号 | 核心要求 | Spec / 编程落地点 |
|---|---|---|
| **1a** | 包含安慰剂、阳性对照药、研究性产品；非方案用药进 [[CM_合并用药]] 或其他干预域。 | 严禁混入自购药或急救药。 |
| **1b** | EX 通常是**派生数据集**，`EXDOSU` 反映方案规定单位；结合原始收集（片数、mL）、随机化文件、浓度、规格、药物计数推导。 | Define-XML 写清输入源与换算公式。 |
| **1c** | 所有含方案治疗的研究**必备 EX**。5 种判定方法详见 §1；**盲态无法用方案单位表达剂量时，EX 暂不填**。 | 期中/盲态提交在 cSDRG 说明 EX 为何空或未提交。 |
| **1d** | 每受试者、每恒定剂量区间 1 行；切分粒度由申办方定义（如每周一次共 6 周可 1 行或 6 行）。 | 剂量/频次/途径/剂型/EPOCH 变化必须切开。 |
| **2a** | `EXTRT` **只写治疗名**，不含剂量/剂型。如 `"ASPIRIN 100MG TABLET"` 错误，应拆成 `EXTRT="ASPIRIN"`, `EXDOSE=100`, `EXDOSU="mg"`, `EXDOSFRM="TABLET"`。 | ETL 中对 `EXTRT` 做静态校验。 |
| **2b** | 安慰剂固定表达：`EXTRT = "PLACEBO"`、`EXDOSE = 0`（表示 0 mg 活性成分）。 | 漏服**不是** `EXDOSE=0`。 |
| **3a** | 可用 `EXCAT`/`EXSCAT` 对治疗分类（如 `"ACTIVE COMPARATOR"`）。 | Perm，按需使用。 |
| **4a** | 仅当恒定剂量区间内的实际暴露完全限于一次临床接触时，才考虑使用 VISITNUM、VISIT、VISITDY。远程接触也可能构成访视，见 [IG 3.4 第 88 页](../../SDTMIG_v3.4_来源文件/CDISC_登录下载/SDTMIG_v3.4-FINAL_2022-07-21.pdf#page=88)、[IG 3.4 第 106 页](../../SDTMIG_v3.4_来源文件/CDISC_登录下载/SDTMIG_v3.4-FINAL_2022-07-21.pdf#page=106)。 | 先核实整个暴露区间与一次临床接触的关系。不能仅凭给药地点或一次远程联系填值。 |
| **4b** | 时点给药只收集到一个日期时间时，**将 `EXSTDTC` 复制到 `EXENDTC`**。 | 避免 `EXENDTC` 留空。 |
| **5** | 原始收集点放 [[EC_按收集方式记录的暴露]]；EC↔EX 可描述时用 `RELREC` 声明，EX 派生必须写进 Define-XML。 | 注：p.107 原文印刷小标题误与 Assumption 5 末尾粘连。 |
| **6a–d** | 仅含实际接受治疗，一般不用 `--MOOD`/`--PRESP`/`--OCCUR`/`--STAT`/`--REASND`；`EXDOSTOT` 拟弃用；与 EC 并用时不用 `EXVAMT`/`EXVAMTU`。 | 保持 EX 精简纯粹。 |

---

## 5. 官方 Examples 精编（IG §6.1.3.3，EX 视角全览）

> 全部 8 个联动案例（含 `ec.xpt`、`relrec.xpt`、`vs.xpt` 完整明细）在 [[EC_按收集方式记录的暴露#6. 官方联动 Examples 全览（IG §6.1.3.3，p.111–120）|EC 第 6 节]] 与本节互补展示。这里重点呈现 **EX 最终长什么样**：

### 5.1 Example 4：纯 EX（开放标签按 mg 收集，省略 EC）〔IG p.114〕

CRF 直接按方案单位 `mg` 收集，若建 EC 则完全重复，故**只交 EX**。受试者 `37841002` 与 `37841003` 在剂量调整当天切开记录并填 `EXADJ`：

| USUBJID | EXSEQ | EXTRT | EXDOSE | EXDOSU | EXDOSFRM | EXDOSFRQ | EXROUTE | EXADJ | EPOCH | EXSTDTC | EXENDTC |
|---|---:|---|---:|---|---|---|---|---|---|---|---|
| 37841001 | 1 | DRUG A | 20 | mg | TABLET | QD | ORAL | | TREATMENT | 2002-07-01 | 2002-10-01 |
| 37841002 | 1 | DRUG A | 20 | mg | TABLET | QD | ORAL | | TREATMENT | 2002-04-02 | 2002-04-21 |
| 37841002 | 2 | DRUG A | 15 | mg | TABLET | QD | ORAL | `Reduced due to toxicity` | TREATMENT | 2002-04-22 | 2002-07-01 |
| 37841003 | 1 | DRUG A | 20 | mg | TABLET | QD | ORAL | | TREATMENT | 2002-05-09 | 2002-06-01 |
| 37841003 | 2 | DRUG A | 25 | mg | TABLET | QD | ORAL | `Increased due to suboptimal efficacy` | TREATMENT | 2002-06-02 | 2002-07-01 |
| 37841003 | 3 | DRUG A | 30 | mg | TABLET | QD | ORAL | `Increased due to suboptimal efficacy` | TREATMENT | 2002-07-02 | 2002-08-01 |

### 5.2 Example 1 / 2 / 3 / 5 / 6 / 7 / 8 汇总速查（从 EC 转换而来的 EX）

| 官方案例 | 试验场景 | `ex.xpt` 核心示范 | 与 `EC` 关系 |
|---|---|---|---|
| **Ex 1**（p.111–112） | 双盲 2 片口服（Drug X 500mg ER vs Drug Z 250mg），受试者漏服 1 天 | `ABC1001`: 1000 mg `TABLET, EXTENDED RELEASE`；`ABC2001`: 500 mg `TABLET` 拆两段（`01-14~01-23`、`01-25~01-28`），**漏服日表现为缺口** | 1:1（`EXLNKID`） |
| **Ex 2**（p.112–113） | 开放标签单次 3 部位皮下注射（共 15 mL × 20 mg/mL ÷ 100 kg = 3 mg/kg） | 3 条 EC 聚合成 **1 条 EX**：`3 mg/kg`、`ONCE`、`EXLOC="ABDOMEN"`（舍弃各部位不同的 `EXLAT`）；院内给药含 `VISITNUM=3` | 原例 `ECLNKID` 对 `EXLNKID`。按勘误新建多对一关系可用 `ECLNKGRP` 对 `EXLNKID`。 |
| **Ex 3**（p.113） | 双盲三瓶（A=10mg, B=10mg, C=0mg），某日 B 漏服、次日 B 吃 2 片 | 合计活性成分按天切 4 段：`20 mg` (`01-14~20`) → `10 mg` (`01-21`) → `30 mg` (`01-22`) → `20 mg` (`01-23~28`) | 多对一（Define 说明） |
| **Ex 5**（p.114–115） | 双盲早/晚分服（AM/PM），含安慰剂臂 | 保留 `EXTPT="AM"/"PM"`、`EXTPTNUM=1/2`；安慰剂行写 `EXTRT="PLACEBO"`、`EXDOSE=0` | 1:1（`EXLNKID`） |
| **Ex 6**（p.115–117） | 双模拟单交叉试验（Drug A 20mg 胶囊 vs Drug B 30mg 包衣片，餐前 30 分钟） | 每日双行（活性药 + `PLACEBO 0 mg`），含 `EXTPT="30 MINUTES PRIOR"`、`EXELTM="-PT30M"`、`EXTPTREF="STD BREAKFAST"`；**⚠️ 官方勘误**：p.117 表中 `EXENDTC` 漏填，实操须复制 `EXSTDTC`！ | 1:1 |
| **Ex 7**（p.117–119） | 静脉输注按 `mL` + 浓度收集、按 `mg/kg` 计算（体重 55 kg，V2 中断、V3 未给） | V1: `99×5.5÷55 = 9.9 mg/kg`；V2: `35×4.12÷55 = 2.6 mg/kg` + `EXADJ="Injection site reaction"`；V3 未发生**无 EX 行** | 原例的第 2 组关系在 ONE 端沿用 `EXLNKGRP`，新建时对照表后说明。 |
| **Ex 8**（p.119–120） | 整段起止 + 例外偏差日（漏服 1 天、双倍 1 天） | 拆成 3 条**互不重叠**恒定区间：`100 mg` (`01-13~14`)、`200 mg` (`01-16`)、`100 mg` (`01-17~20`)；`01-15` 缺口 | 拆段去重叠（Define 说明） |

> **原例与新建关系**　第 113、119 页是历史示例。若 EC 侧是一组记录，EX、VS 各有一条对应记录，可用 `ECLNKGRP` 对 `EXLNKID`、`VSLNKID`，同时核对与其他关系共用的标识。 使用 `--LNKID` 和 `--LNKGRP` 时，按[CDISC 第 1.5 节勘误](https://www.cdisc.org/standards/foundational/sdtmig/sdtmig-v3-4)区分单条记录（`ONE`）和记录组（`MANY`）。同步核对两端实际列、键值、`RELREC.IDVAR`、`RELTYPE` 及 Define 元数据。

> [!warning] SDTMIG v3.4 原文印刷勘误（读原文别被迷惑）
> 1. **p.104 `EXDOSU` CDISC Notes** 仍提到 `EXDOSTOT`，但 EX 规范表已无该变量。
> 2. **p.112 Example 2**：`ec.xpt` 写了 `ABDOMINAL CAVITY`，而 `ex.xpt` 写了 `ABDOMEN`（实操应统一使用有效 `(LOC)` 术语）。
> 3. **p.117 Example 6**：`ex.xpt` 的 `EXENDTC` 全部留空，与自身 **Assumption 4b**（时点给药应复制 `EXSTDTC` 至 `EXENDTC`）矛盾；实际项目**必须填 `EXENDTC`**。
> 4. **p.119 Example 7**：`ex.xpt` 中 `EXSTDTC` 和 `EXENDTC` 均填成 `10:00`（而 `ec.xpt` 记录输注结束为 `10:45`）；实际静脉输注应保留真实结束时间 `10:45`！同页 `relrec.xpt` 行号误印为 `1,2,6,3,4,6`。

---

## 6. Spec 撰写要点

### 6.1 编写 EX Spec 的 5 表必检清单

| Spec 工作表 | 必检项 |
|---|---|
| **`Datasets`** | `EX` / `Exposure` / `INTERVENTIONS` / `One record per protocol-specified study treatment, constant-dosing interval, per subject` / Keys: `STUDYID, USUBJID, EXTRT, EXSTDTC`。 |
| **`Variables`** | 37 列物理顺序对齐 PDF p.104–105；`EXDOSFRQ`/`EXDOSRGM` Role=`Record Qualifier`，**`EXROUTE` Role=`Record Qualifier`**；Core = Req 5 / Exp 5 / Perm 27；访视变量按暴露区间判断，见 [IG 3.4 第 106 页](../../SDTMIG_v3.4_来源文件/CDISC_登录下载/SDTMIG_v3.4-FINAL_2022-07-21.pdf#page=106) 假设 4a。 |
| **`Methods`** | 详细写明 **EC→EX 换算公式**（规格、浓度、体重/BSA 来源与取数窗口）、**漏服过滤规则**、**区间合并/切分键**、**盲态揭盲合并逻辑**、`EXENDTC` 复制规则、`EXSTDY`/`EXENDY` 算法。 |
| **`CodeLists`** | 绑定 `(UNIT)`、` (FRM)`、`(FREQ)`（⚠️ 注意 `EVERY WEEK`、`EVERY 2/3/4 WEEKS`！`QW`/`QS` 非官方 Submission Value）、`(ROUTE)`、`(EPOCH)`、`(LOC)`/`(LAT)`/`(DIR)`/`(NY)`；声明 `EXADJ` 词表（如项目受控）。 |
| **`RELREC` / `SUPPEX`** | 如 EC→EX 可追溯，在 `RELREC` 写明 `ONE-ONE` 或 `MANY-ONE` 关系（如 Ex1/Ex2/Ex7）。 |

> 合并给药区间后，须以合并后的起止日期重新计算研究日。

---

## 7. 与其他域的跨表一致性勾稽矩阵

| 关联域 | 关键勾稽规则（QC 必查） |
|---|---|
| [[DM_人口学]] | `DM.RFXSTDTC` 与 `DM.RFXENDTC` 分别对应首次实际给药开始和末次实际给药结束；`EXSTDY`/`EXENDY` 相对 `DM.RFSTDTC` 计算；若 EX 有给药记录，`DM.ACTARMCD` 或 `DM.ACTARMUD` 不得双空。 |
| [[SE_受试者元素]] | 首次/末次治疗元素 `SESTDTC`/`SEENDTC` 应与 EX 给药时间及 `EPOCH`、`TAETORD` 吻合。 |
| [[EC_按收集方式记录的暴露]] | 所有 EX 数值必须可由 EC 结合规格/浓度/体重/随机化表**精确复算**；EC 中 `ECOCCUR="N"` 记录在 EX 中不得出现（表现为缺口）。 |
| [[RELREC_记录关系]] | EC↔EX（一对一/多对一）及 EX↔VS（按体重计算剂量）关系应在 `RELREC` 中声明。 |
| [[CM_合并用药]] / [[AG_操作剂]] | EX 仅限方案试验治疗；其他用药进 CM、检查操作制剂进 AG，三者**不重叠**。 |
| [[DA_药物计数]] | 药物发放/回收/依从性在 DA，可作为 EX 派生输入或交叉核查（如发药日期 ≤ 首次服药日）。 |
| [[FA_发现类About总论]] | 需以第二种单位表达同一剂量（如已用 `mg/kg` 另需 `mg`）且无法放 SUPP 时，可放 FA（`DOSEALT`）。 |
| ADaM `ADEX` / `ADSL` | SDTM EX 只记录事实暴露区间；累计剂量、剂量强度、暴露时长、安全性人群标志（`SAFFL`）等均在 ADaM 层派生。 |

---

## 8. 常见错误、Pinnacle 21 核查对照与 cSDRG 模板

| 检查点（编号与级别以目标 P21 规则库为准） | 常见触发原因 | 处理与 cSDRG 说明模板 |
|---|---|---|
| 暴露极值一致性检查点（`DM.RFXSTDTC`/`RFXENDTC` 与 EX 不一致；具体规则号以目标 P21 规则库为准） | EX 漏过滤未给药记录、`EXENDTC` 空未回退 `EXSTDTC`、或部分日期比较出错 | **真错，必改**。按 `DM` 与 `EX` 统一口径重算。 |
| `EXDOSE` 与 `EXDOSTXT` 同时有值 / 无单位 | 数值与文本剂量互斥违背；`EXDOSE` 有值但 `EXDOSU` 为空 | **真错，必改**。互斥填写，`EXDOSE`/`EXDOSTXT` 有值则 `EXDOSU` 必填。 |
| `CT2002`（可扩展码表术语检查：`EXDOSFRQ`/`EXROUTE`/`EXDOSFRM`/`EXDOSU` 非 CT；具体规则号与级别以目标 P21 规则库为准） | **高频踩雷**：`EXDOSFRQ` 填了 `QW`/`Q2W`/`Q3W`/`Q4W` 或同义词 `QS`（应为 `EVERY WEEK`/`EVERY 2/3/4 WEEKS`）；`EXROUTE` 填了 `IV`/`INHALATION`；`EXDOSU` 写了 `MG`/`ml`/`mcg` | **真错，必改**。对照 [[CT_干预类_给药途径频次剂型]] 与锁定 CT 包修正。 |
| `EXENDTC < EXSTDTC` 或时点 `EXENDTC` 为空 | 录入错误；口服/单次注射未复制 `EXSTDTC` 至 `EXENDTC` | **真错，必改**。核实源数据并严格执行 Assumption 4b。 |
| 语义错误：`EXDOSE = 0` 表示漏服 | 把 `EC` 的 0 片漏服直接搬进 `EX` | **真错，必改**。漏服不生成 EX 行；`EXDOSE = 0` 专留安慰剂。 |
| 连续用药跨访视，却填了发药时的 `VISITNUM` | 把领药时间当成暴露区间 | 不用发药访视号标识这段暴露，检查相关 VISIT、VISITDY 是否误填。见 [IG 3.4 第 106 页](../../SDTMIG_v3.4_来源文件/CDISC_登录下载/SDTMIG_v3.4-FINAL_2022-07-21.pdf#page=106)。 |
| 语义错误：盲态泄露或未提交 EX 缺说明 | 盲态期间 `EXTRT` 写出了真实药名，或期中盲态未提交 EX 却未在 cSDRG 解释 | 盲态下不填真实药名；若期中盲态无法生成 EX，cSDRG 注明 *"Per SDTMIG v3.4 Section 6.1.3.1 Assumption 1c(v), EX was not populated as the study remains blinded."* |
| 语义错误：`EXTRT` 含剂量/剂型 / `EXDOSU` 用了 `TABLET` | `EXTRT="DRUG A 20MG TABLET"` 或将收集单位直接搬进 EX | **真错，必改**。拆分至 `EXDOSE`/`EXDOSU`/`EXDOSFRM` 并换算为方案单位。 |

---

## 9. SDTMIG v3.4 vs v3.3 差异清单（含 Appendix E p.455）

| 变更项 | SDTMIG v3.3 | SDTMIG v3.4 | 升级动作 |
|---|---|---|---|
| **Role 变更：`EXDOSFRQ`/`EXDOSRGM`** | Variable Qualifier | **Record Qualifier** | 同步更新 Variables Spec 与 Define-XML 中两变量的 Role。 |
| **`EXROUTE` Role** | `Variable Qualifier` | PDF p.104 原印 `Variable Qualifier`，CDISC Errata 更正为 **`Record Qualifier`** | Spec 按勘误填写 `Record Qualifier`。 |
| **`EXMOOD` 说明** | 未显式强调 | Assumption 6a 明确：因 EX **只含实际接受的治疗**，一般不用 `--MOOD` | EX Spec 中移除 `EXMOOD`（计划/实际对比放 EC）。 |
| **ISO 8601 格式细化** | `ISO 8601` | `ISO 8601 datetime or interval` / `ISO 8601 duration` | 更新 Spec 与 Define-XML 格式说明。 |
| **数据集变量数与拆分** | 37 个标准变量（与 EC 早已分表） | 仍为 **37 个标准变量**，`ex.xpt` 与 `ec.xpt` 独立 | 旧个人笔记曾误混入 39 个 EC 变量（共 76 列），现已彻底纠偏。 |

---

## 10. 原文页码速查与进阶自测题

### 10.1 原文页码速查（`SDTMIG_v3.4.pdf`）

| 内容 | PDF 页码 |
|---|---|
| §6.1.3 Exposure Domains 总述 | 103 |
| EX Specification（37 标准变量表） | 104–105 |
| EX Assumptions 1–6 | 105–107 |
| §6.1.3.3 Examples 1–8（EX 与 EC 联动全集） | 111–120 |
| Appendix E（v3.4 修订历史，§6.1 / §6.1.3） | 455 |

### 10.2 进阶自测题（8 题，点击展开答案）

> [!question]- 题 1：受试者 2024-03-08 漏服了方案规定的口服试验药，这一天在 EX 里应该怎么记录？
> **不生成任何 EX 记录。** 漏服表现为相邻两条 EX 记录之间的**时间缺口**，绝不能写成 `EXDOSE = 0`（`EXDOSE = 0` 专用于安慰剂 `EXTRT = "PLACEBO"`）。漏服事实与原因应记在 EC（`ECOCCUR = "N"` + `ECREASOC`）。

> [!question]- 题 2：在 SDTMIG v3.4 Final PDF 规范表中，`EXDOSFRQ`、`EXDOSRGM` 和 `EXROUTE` 各自的 Role 是什么？
> **`EXDOSFRQ` = `Record Qualifier`**、**`EXDOSRGM` = `Record Qualifier`**（v3.4 由 Variable Qualifier 正式变更）；**`EXROUTE` = `Variable Qualifier`**（v3.4 Final p.104 原表）。 以上为原印值。实施时按 CDISC 官方勘误，将 `EXROUTE` 填为 **`Record Qualifier`**。

> [!question]- 题 3：为什么 EX 通常不需要 `EXMOOD`？
> 根据 IG v3.4 Assumption 6a，**EX 只包含受试者实际接受的方案治疗**（不含计划/未给药记录），因此 `--MOOD` 一般不用于 EX；需要同时记录 `SCHEDULED` 与 `PERFORMED` 时应在 EC 实现 `ECMOOD`。

> [!question]- 题 4：门诊每 3 周静脉输注一次，可以在 EX 中填 `EXDOSFRQ = "Q3W"` 并添加 `VISITNUM` 吗？
> **`VISITNUM` 可以加**（因每次给药区间完全落在单次临床访视内，符合 Assumption 4a）；但 **`EXDOSFRQ` 填 `"Q3W"` 会踩 CT 雷！** 在 CDISC `(FREQ)`（`C71113`）中每 3 周一次的标准 Submission Value 是 **`"EVERY 3 WEEKS"`**（`C64535`）。

> [!question]- 题 5：受试者在家每日口服片剂，Visit 2 发药 30 片、Visit 3 回收核查。可以在 EX 中加入 `VISITNUM = 2` 表示“从第 2 次访视开始用药”吗？
> **严禁！** Assumption 4a 明确规定：若恒定剂量区间未局限于单次临床访视内，不得使用 `VISITNUM`。EX 记录的是**暴露时间**而非发药时间，SDTM 没有“开始访视/结束访视”概念。 见 [IG 3.4 第 106 页](../../SDTMIG_v3.4_来源文件/CDISC_登录下载/SDTMIG_v3.4-FINAL_2022-07-21.pdf#page=106)。

> [!question]- 题 6：某双盲研究尚未揭盲，且目前无法用方案单位（`mg`）表达剂量，EX 和 EC 怎么处理？
> **EX 暂不填充**（Assumption 1c(v)，须在 cSDRG 说明原因）；原始收集给药记录（如 `BOTTLE A`、`2 TABLET`）先保留在 **EC**，待揭盲后结合盲底转换并补齐 EX。

> [!question]- 题 7：口服片剂仅收集到一个给药日期 `2024-05-10`，`EXENDTC` 留空可以吗？
> **不可以。** 时点给药（oral tablet, pre-filled syringe injection）只收集到一个日期/时间时，必须将 `EXSTDTC` **复制至 `EXENDTC`**（`EXENDTC = "2024-05-10"`，Assumption 4b）。

> [!question]- 题 8：某肿瘤项目受试者在 `EX` 中有两段剂量：`2024-01-10 ~ 2024-02-01` 和 `2024-02-05 ~`（`EXENDTC` 缺失），`DM.RFXSTDTC` 和 `DM.RFXENDTC` 分别取什么？
> `DM.RFXSTDTC = "2024-01-10"`（最早 `EXSTDTC`）；`DM.RFXENDTC = "2024-02-05"`（因末条 `EXENDTC` 缺失，按 DM Assumption 10b 回退取 `EXSTDTC` 的最大值）。

---

## 相关笔记

- [[EC_按收集方式记录的暴露]]（孪生域与 §6.1.3.3 全量联动示例）
- [[CT_干预类_给药途径频次剂型]]（配套码表：`ROUTE`/`FREQ`/`FRM`/`UNIT`/`BRDGMOOD`）
- [[CT_通用_基础受控术语]]
- [[DM_人口学]]
- [[SE_受试者元素]]
- [[CM_合并用药]]
- [[AG_操作剂]]
- [[DA_药物计数]]
- [[FA_发现类About总论]]
- [[SUPP_补充限定]]
- [[RELREC_记录关系]]
- [[09_DefineXML与Pinnacle21]]
- [[10_版本差异_v3.3与v3.4]]
- [[00_SDTM教程总索引]]
