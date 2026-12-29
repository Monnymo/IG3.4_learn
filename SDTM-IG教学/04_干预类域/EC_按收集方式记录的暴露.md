---
title: EC 按收集方式记录的暴露（Exposure as Collected）
tags:
  - SDTM
  - SDTMIG34
  - 干预类
  - EC
  - Spec参考
category: 干预类域
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
related:
  - "[[00_SDTM教程总索引]]"
  - "[[DM_人口学]]"
  - "[[EX_暴露]]"
  - "[[CM_合并用药]]"
  - "[[PR_操作与程序]]"
  - "[[AG_操作剂]]"
  - "[[DA_药物计数]]"
  - "[[VS_生命体征]]"
  - "[[FA_发现类About总论]]"
  - "[[SUPP_补充限定]]"
  - "[[RELREC_记录关系]]"
  - "[[CT_干预类_给药途径频次剂型]]"
  - "[[CT_通用_基础受控术语]]"
created: 2026-12-06
updated: 2026-12-20
---

# EC 按收集方式记录的暴露（Exposure as Collected）

> 域规范表 [IG 第 107 页](../../SDTMIG_v3.4.pdf#page=107) 至 [IG 第 109 页](../../SDTMIG_v3.4.pdf#page=109) · [来源索引](../../SDTMIG_v3.4_来源索引.md) · [变量与数据集出处](../../SDTMIG_v3.4_来源文件/变量逐行出处.md) · [规则及行号](../../SDTMIG_v3.4_来源文件/校验规则出处.md)
> 页码对应 IG 原表。中文释义、来源候选项、长度和项目示例包含教学补充。

> [!summary] 定位：写 EC Spec 的单点参考手册（无需再翻 IG 3.4）
> - EC 是**方案规定试验治疗**的“原始收集收据”：CRF 上怎么记（片数、粒数、`mL`、浓度、盲态瓶号、`SCHEDULED` 计划 vs `PERFORMED` 实际、漏服原因），EC 就按原样怎么存，**不负责换算成方案单位**。
> - 本文档完整收录 **SDTMIG v3.4 Section 6.1.3.2（PDF 第 107–110 页）**、**§6.1.3.3 全部联动 Examples 1–8（第 111–120 页）** 与 **Appendix E（第 455 页）** 的全部元数据、**45 个标准变量逐字规范**、**Assumptions 1–7**、**EC→EX 经典转换实战与 P21/cSDRG 对照**。
> - **v3.4 核心变更**：① **新增晋升标准变量 `ECREASOC`**（`Reason for Occur Value`，Record Qualifier，Perm），专门解释 `ECOCCUR = "N"`（未服/漏服/未给）的原因，不再放 `SUPPEC`；② **`ECDOSFRQ`、`ECDOSRGM`** Role 变更为 **`Record Qualifier`**（**`ECROUTE`** 按官方勘误同为 **`Record Qualifier`**）；③ Key 含 **`ECMOOD`**（`STUDYID, USUBJID, ECTRT, ECSTDTC, ECMOOD`）。
> - 配套受控术语库：[[CT_干预类_给药途径频次剂型]]（`BRDGMOOD`/`ROUTE`/`FREQ`/`FRM`/`UNIT`/`ECADJ`）｜ 共享基础 CT：[[CT_通用_基础受控术语]]。
> - Excel 可直接复制粘贴的 Spec 模板：[EC_Variables_IG34.csv](../11_Spec模板库/EC_Variables_IG34.csv)（45 标准变量 + 5 官方案例/Assumption 允许追加变量）｜ [EX_CM_CodeLists_IG34.csv](../11_Spec模板库/EX_CM_CodeLists_IG34.csv)（UTF-8 with BOM）。

分类：干预类域 ｜ 总索引：[[00_SDTM教程总索引]] ｜ 孪生域：[[EX_暴露]] ｜ 配套码表：[[CT_干预类_给药途径频次剂型]] ｜ 相关：[[DM_人口学]]、[[VS_生命体征]]、[[DA_药物计数]]、[[RELREC_记录关系]]

---

## 1. EC 定位与边界（何时必建 / 何时可省）

EC（Exposure as Collected）属于 **Interventions（干预类）** 域，与 [[EX_暴露]] 构成“**原始收集 vs 统一换算**”的孪生组合。

| ✅ 必须建 EC | ⚪ 可省略 EC / ❌ 不放 EC |
|---|---|
| 收集到的单位不能/不应直接放 EX（如按片数/`mL` 收集，而方案单位为 `mg`/`mg/kg`） | 整个 EC 数据集与 EX **逐行完全重复**（如开放标签直接按 `mg` 收集）→ **可省 EC**（见 EX Ex4） |
| **盲态研究**：CRF 只知道 `BOTTLE A` / `TABLET A` / `MASKED`，需保留原始给药记录 | 药物发放、回收、清点数量（发了几盒、退回几片）→ [[DA_药物计数]] |
| 需要区分**计划给药（`SCHEDULED`）与实际给药（`PERFORMED`）** | 试验药以外的合并/既往用药 → [[CM_合并用药]] |
| 需要记录**漏服、未给药、错过**（`ECOCCUR = "N"` + **`ECREASOC`**） | 检查/操作中施用的制剂（造影剂、麻醉剂）→ [[AG_操作剂]] |
| 需保留多瓶组合、多部位注射（左/中/右）、浓度的原始证据供审阅者复算 | 手术/操作本身 → [[PR_操作与程序]]；餐食 → [[ML_餐食]] |

> [!tip] 盲态命名规则（Assumption 2）
> - **开放标签**：`ECTRT` 填真实药名。
> - **盲态（有代号）**：`ECTRT` 填受试者/给药者所见代号（如 `"BOTTLE A"`、`"TABLET A"`）。
> - **盲态（无代号且需跨方交换）**：`ECTRT = "MASKED"`。

---

## 2. 数据集级元数据与物理结构（Datasets Spec 直接抄）

### 2.1 `Datasets` 表标准元数据

| 元数据属性 | 标准取值 | 备注 |
|---|---|---|
| Dataset Name | `EC` | 域缩写大写 |
| Filename | `ec.xpt` | SAS Transport V5 文件名小写 |
| Dataset Label | `Exposure as Collected` | ≤40 字符 |
| Class | `INTERVENTIONS` | 干预类 |
| Structure | `One record per protocol-specified study treatment, collected-dosing interval, per subject, per mood` | 每受试者、每治疗、每收集区间、每 mood 一行 |
| Purpose | `Tabulation` | 制表数据集 |
| Repeating | `Yes` | 同一受试者可有多条记录 |
| IsReferenceData | `No` | 受试者级数据 |
| Primary Keys | `STUDYID`, `USUBJID`, `ECTRT`, `ECSTDTC`, `ECMOOD` | 来自 `ALL_Datasets_IG34.csv` / IG §3.2.1 |
| 排序建议 | `STUDYID`, `USUBJID`, `ECSEQ` | `ECSEQ` 建议按时间递增 |
| 配套数据集 | `EX`（`ex.xpt`）、`SUPPEC`（`suppec.xpt`）、`RELREC` | 与 EX 及 VS/FA 等跨域关联时生成 |
| 标准变量总数 | **45 个** | **Req 5 / Exp 5 / Perm 35**；**Char 37 / Num 8**（`ECSEQ`、`ECDOSE`、`ECDOSTOT`、`ECPSTRG`、`TAETORD`、`ECSTDY`、`ECENDY`、`ECTPTNUM` 为 Num） |

### 2.2 允许追加变量与慎用/禁用变量

| 类别 | 变量 | 说明 |
|---|---|---|
| **官方示例常用追加** | `VISITNUM`、`VISIT`、`VISITDY` | 院内/门诊给药（见 Ex2、Ex7），插入 `ECADJ` 后、`EPOCH` 前 |
| **EX Assumption 6c 提及** | `ECVAMT`、`ECVAMTU` | 若需记录溶媒/赋形剂收集量，可在 EC 使用（而不在 EX 使用 `EXVAMT`/`EXVAMTU`） |
| **拟弃用（Assumption 7a）** | `ECDOSTOT` | IG 评估弃用中，建议改用 `ECDOSE`/`ECDOSTXT` + `ECDOSFRQ` + 时间变量 |
| **一般不使用（Assumption 7b）** | `--STAT`、`--REASND` | 因 EC 关注收集到的给药发生情况（漏服/未给直接用 `ECOCCUR="N"` + `ECREASOC`） |

> [!important] `ECMOOD` 的启用规则（Assumption 3）
> `ECMOOD` 为 `Perm`，取值来自 `(BRDGMOOD)`（`C125923`）：`"SCHEDULED"` / `"PERFORMED"`。**一旦决定在数据集实现 `ECMOOD`，全表每一行都必须有值**，绝不能一半填一半空！且属于数据集 Key 变量。

---

## 3. 45 个标准变量全量规范表（Variables Spec 直接抄）

> Excel 直接复制粘贴模板：[EC_Variables_IG34.csv](../11_Spec模板库/EC_Variables_IG34.csv)（UTF-8 with BOM，45 标准变量 + 5 官方案例/Assumption 允许追加变量）。

### 3.1 功能分组速记导航（5 组共 45 个）

| 分组 | 回答的问题 | 包含变量 | 数量 |
|---|---|---|---|
| ① 标识 | 谁、第几条、与哪条 EX/VS 关联？ | `STUDYID`、`DOMAIN`、`USUBJID`、`ECSEQ`、`ECGRPID`、`ECREFID`、`ECSPID`、`ECLNKID`、`ECLNKGRP` | 9 |
| ② 主题、状态与分类 | 什么药、计划还是实际、属什么类？ | `ECTRT`、`ECMOOD`、`ECCAT`、`ECSCAT` | 4 |
| ③ 预指定与发生 | 预指定了吗、给了吗、**没给为啥**？ | `ECPRESP`、`ECOCCUR`、**`ECREASOC`** *(v3.4 新增)* | 3 |
| ④ 剂量、强度与方式 | 多少（收集单位）、多浓、怎么给、为何调？ | `ECDOSE`、`ECDOSTXT`、`ECDOSU`、`ECDOSFRM`、`ECDOSFRQ`、`ECDOSTOT`、`ECDOSRGM`、`ECROUTE`、`ECLOT`、`ECLOC`、`ECLAT`、`ECDIR`、`ECPORTOT`、`ECFAST`、`ECPSTRG`、`ECPSTRGU`、`ECADJ` | 17 |
| ⑤ 时间与时点 | 何时开始/结束、第几天、哪个时点？ | `TAETORD`、`EPOCH`、`ECSTDTC`、`ECENDTC`、`ECSTDY`、`ECENDY`、`ECDUR`、`ECTPT`、`ECTPTNUM`、`ECELTM`、`ECTPTREF`、`ECRFTDTC` | 12 |

### 3.2 官方物理顺序 45 变量逐字规范表（核对 PDF p.107–109）

| # | Variable Name | 官方 Variable Label | Type | CT / Codelist / Format¹ | Role | Core | Spec 常用 Origin | 中文释义与 CDISC Notes 细则 |
|---:|---|---|---|---|---|---|---|---|
| 1 | `STUDYID` | Study Identifier | Char | — | Identifier | **Req** | Protocol | 研究唯一编号；全库一致。 [IG 第 107 页](../../SDTMIG_v3.4.pdf#page=107) |
| 2 | `DOMAIN` | Domain Abbreviation | Char | `EC` | Identifier | **Req** | Assigned | 域两字符缩写，固定填 `"EC"`。 [IG 第 107 页](../../SDTMIG_v3.4.pdf#page=107) |
| 3 | `USUBJID` | Unique Subject Identifier | Char | — | Identifier | **Req** | Derived | 全局唯一受试者编号，须与 `DM.USUBJID` 一致。 [IG 第 107 页](../../SDTMIG_v3.4.pdf#page=107) |
| 4 | `ECSEQ` | Sequence Number | **Num** | — | Identifier | **Req** | Derived | 受试者内唯一序号，可为任意有效数字。 [IG 第 107 页](../../SDTMIG_v3.4.pdf#page=107) |
| 5 | `ECGRPID` | Group ID | Char | — | Identifier | Perm | Assigned / CRF | 将同一受试者的一组相关记录绑定。 [IG 第 107 页](../../SDTMIG_v3.4.pdf#page=107) |
| 6 | `ECREFID` | Reference ID | Char | — | Identifier | Perm | CRF / Assigned | 药盒号（kit number）、瓶签、药瓶 ID 等。 [IG 第 107 页](../../SDTMIG_v3.4.pdf#page=107) |
| 7 | `ECSPID` | Sponsor-Defined Identifier | Char | — | Identifier | Perm | CRF / Assigned | 申办方自定义引用号（如 CRF 行号、`"INJ1"`）。 [IG 第 107 页](../../SDTMIG_v3.4.pdf#page=107) |
| 8 | `ECLNKID` | Link ID | Char | — | Identifier | Perm | Assigned / Derived | 跨域关联中的单条 EC 记录标识。多条 EC 对应一条 EX 时，按第 1.5 节勘误用 `ECLNKGRP` 对 `EXLNKID`。 [IG 第 107 页](../../SDTMIG_v3.4.pdf#page=107) |
| 9 | `ECLNKGRP` | Link Group ID | Char | — | Identifier | Perm | Assigned / Derived | 跨域分组关联键（如同一访视 `SCHEDULED`+`PERFORMED` ↔ 1 条 EX）。 [IG 第 107 页](../../SDTMIG_v3.4.pdf#page=107) |
| 10 | `ECTRT` | Name of Treatment | Char | `*` | **Topic** | **Req** | CRF | 受试者/给药者所知的治疗名；盲态下填 `"BOTTLE A"`/`"MASKED"`。 [IG 第 107 页](../../SDTMIG_v3.4.pdf#page=107) |
| 11 | `ECMOOD` | Mood | Char | `(BRDGMOOD)` | Record Qualifier | Perm | Assigned / CRF | `"SCHEDULED"` 或 `"PERFORMED"`；一旦启用则全表必填。 [IG 第 107 页](../../SDTMIG_v3.4.pdf#page=107) |
| 12 | `ECCAT` | Category of Treatment | Char | `*` | Grouping Qualifier | Perm | Assigned / CRF | 收集记录大类（如 Ex8 `"EXCEPTION DOSE"`）。 [IG 第 108 页](../../SDTMIG_v3.4.pdf#page=108) |
| 13 | `ECSCAT` | Subcategory of Treatment | Char | `*` | Grouping Qualifier | Perm | Assigned / CRF | `ECCAT` 下的进一步细分。 [IG 第 108 页](../../SDTMIG_v3.4.pdf#page=108) |
| 14 | `ECPRESP` | Pre-Specified | Char | `(NY)` | **Variable Qualifier** | Perm | Assigned / CRF | 是否预指定；仅填 `"Y"` 或空（禁填 `"N"`）。 [IG 第 108 页](../../SDTMIG_v3.4.pdf#page=108) |
| 15 | `ECOCCUR` | Occurrence | Char | `(NY)` | Record Qualifier | Perm | CRF | 是否实际给药。未服/漏服/错过填 **`"N"`**；`SCHEDULED` 一般不用。 [IG 第 108 页](../../SDTMIG_v3.4.pdf#page=108) |
| 16 | **`ECREASOC`** | **Reason for Occur Value** | Char | — | **Record Qualifier** | Perm | CRF | **v3.4 新增晋升标准变量！** 解释 `ECOCCUR` 的原因（如 `ECOCCUR="N"` 时填 `"PATIENT MISTAKE"`、`"PERSONAL REASON"`）。无官方绑定 CT。 [IG 第 108 页](../../SDTMIG_v3.4.pdf#page=108) |
| 17 | `ECDOSE` | Dose | **Num** | — | Record Qualifier | **Exp** | CRF | 收集单位数值剂量；与 `ECDOSTXT` 互斥。**`ECOCCUR="N"` 时严禁填 `0`**（留空或按需填应给正数）。 [IG 第 108 页](../../SDTMIG_v3.4.pdf#page=108) |
| 18 | `ECDOSTXT` | Dose Description | Char | — | Record Qualifier | Perm | CRF | 非数值/范围剂量（如 `"200-400"`）；与 `ECDOSE` 互斥。 [IG 第 108 页](../../SDTMIG_v3.4.pdf#page=108) |
| 19 | `ECDOSU` | Dose Units | Char | `(UNIT)` | **Variable Qualifier** | **Exp** | CRF | 收集单位（如 `"TABLET"`、`"CAPSULE"`、`"mL"`、`"mg/kg"`）。 [IG 第 108 页](../../SDTMIG_v3.4.pdf#page=108) |
| 20 | `ECDOSFRM` | Dose Form | Char | `(FRM)` | **Variable Qualifier** | **Exp** | CRF / Protocol | 剂型（如 `"TABLET"`、`"LOTION"`、`"TABLET, COATED"`）。 [IG 第 108 页](../../SDTMIG_v3.4.pdf#page=108) |
| 21 | `ECDOSFRQ` | Dosing Frequency per Interval | Char | `(FREQ)` | **Record Qualifier** | Perm | CRF / Protocol | 给药频次（如 `"Q2H"`、`"QD"`、`"BID"`）。**v3.4 改为 Record Qualifier**。 [IG 第 108 页](../../SDTMIG_v3.4.pdf#page=108) |
| 22 | `ECDOSTOT` | Total Daily Dose | **Num** | — | Record Qualifier | Perm | CRF | 每日总量（单位同 `ECDOSU`）；IG 提示拟弃用。 [IG 第 108 页](../../SDTMIG_v3.4.pdf#page=108) |
| 23 | `ECDOSRGM` | Intended Dose Regimen | Char | — | **Record Qualifier** | Perm | Protocol / CRF | 计划方案描述（如 `"TWO WEEKS ON"`, `"TWO WEEKS OFF"`）。**v3.4 改为 Record Qualifier**。 [IG 第 108 页](../../SDTMIG_v3.4.pdf#page=108) |
| 24 | `ECROUTE` | Route of Administration | Char | `(ROUTE)` | **Record Qualifier** | Perm | CRF / Protocol | 给药途径（如 `"ORAL"`、`"INTRAVENOUS"`）。*注：PDF p.108 原印 `Variable Qualifier`，已按 CDISC 官方 Errata 更正为 `Record Qualifier`。* [IG 第 108 页](../../SDTMIG_v3.4.pdf#page=108) [勘误阅读版第 2 页](../../SDTMIG_v3.4_官方勘误.pdf#page=2) |
| 25 | `ECLOT` | Lot Number | Char | — | Record Qualifier | Perm | CRF / Assigned | 产品批号。 [IG 第 108 页](../../SDTMIG_v3.4.pdf#page=108) |
| 26 | `ECLOC` | Location of Dose Administration | Char | `(LOC)` | Record Qualifier | Perm | CRF | 给药解剖部位（如 `"ARM"`、`"LIP"`）。 [IG 第 108 页](../../SDTMIG_v3.4.pdf#page=108) |
| 27 | `ECLAT` | Laterality | Char | `(LAT)` | Variable Qualifier | Perm | CRF | 侧别（如 `"LEFT"`、`"RIGHT"`）。 [IG 第 108 页](../../SDTMIG_v3.4.pdf#page=108) |
| 28 | `ECDIR` | Directionality | Char | `(DIR)` | Variable Qualifier | Perm | CRF | 方向（如 `"ANTERIOR"`、`"LOWER"`、`"PROXIMAL"`、`"UPPER"`）。 [IG 第 108 页](../../SDTMIG_v3.4.pdf#page=108) |
| 29 | `ECPORTOT` | Portion or Totality | Char | `(PORTOT)` | Variable Qualifier | Perm | CRF | 解剖分布范围（如 `"ENTIRE"`、`"SINGLE"`、`"SEGMENT"`）。 [IG 第 108 页](../../SDTMIG_v3.4.pdf#page=108) |
| 30 | `ECFAST` | Fasting Status | Char | `(NY)` | Record Qualifier | Perm | CRF | 是否空腹给药（`"Y"`/`"N"`）。 [IG 第 108 页](../../SDTMIG_v3.4.pdf#page=108) |
| 31 | `ECPSTRG` | Pharmaceutical Strength | **Num** | — | Record Qualifier | Perm | CRF / Protocol | 制剂强度/浓度数值（如 `5.5`、`4.12`）。 [IG 第 108 页](../../SDTMIG_v3.4.pdf#page=108) |
| 32 | `ECPSTRGU` | Pharmaceutical Strength Units | Char | `(UNIT)` | Variable Qualifier | Perm | CRF / Protocol | 制剂强度或浓度单位，如 `g/L`。第 108 页所举 `mg/TABLET` 在 2026-03-27 版 UNIT 中可查，2024-09-27 版未收录。 [IG 第 108 页](../../SDTMIG_v3.4.pdf#page=108) |
| 33 | `ECADJ` | Reason for Dose Adjustment | Char | — | Record Qualifier | Perm | CRF | 剂量调整原因（注意 PDF p.108 原表 CT 列为空，而 `EXADJ` 标 `*`）。勿与 `ECREASOC` 混淆。 [IG 第 108 页](../../SDTMIG_v3.4.pdf#page=108) |
| 34 | `TAETORD` | Planned Order of Element within Arm | **Num** | — | Timing | Perm | Derived | 给药开始所在 Element 在 Arm 中的计划顺序。 [IG 第 108 页](../../SDTMIG_v3.4.pdf#page=108) |
| 35 | `EPOCH` | Epoch | Char | `(EPOCH)` | Timing | Perm | Derived | 试验阶段（如 `"RUN-IN"`、`"TREATMENT"`）。 [IG 第 108 页](../../SDTMIG_v3.4.pdf#page=108) |
| 36 | `ECSTDTC` | Start Date/Time of Treatment | Char | `ISO 8601 datetime or interval` | Timing | **Exp** | CRF | 开始日期时间。 [IG 第 108 页](../../SDTMIG_v3.4.pdf#page=108) |
| 37 | `ECENDTC` | End Date/Time of Treatment | Char | `ISO 8601 datetime or interval` | Timing | **Exp** | CRF | 结束日期时间；时点给药**复制 `ECSTDTC`**。 [IG 第 109 页](../../SDTMIG_v3.4.pdf#page=109) |
| 38 | `ECSTDY` | Study Day of Start of Treatment | **Num** | — | Timing | Perm | Derived | 开始研究日（相对 `DM.RFSTDTC`，无第 0 天）。 [IG 第 109 页](../../SDTMIG_v3.4.pdf#page=109) |
| 39 | `ECENDY` | Study Day of End of Treatment | **Num** | — | Timing | Perm | Derived | 结束研究日（相对 `DM.RFSTDTC`，无第 0 天）。 [IG 第 109 页](../../SDTMIG_v3.4.pdf#page=109) |
| 40 | `ECDUR` | Duration of Treatment | Char | `ISO 8601 duration` | Timing | Perm | CRF | 仅 CRF 直接收集持续时间时填；不推算。 [IG 第 109 页](../../SDTMIG_v3.4.pdf#page=109) |
| 41 | `ECTPT` | Planned Time Point Name | Char | — | Timing | Perm | Protocol / CRF | 计划时间点名称（如 `"AM"`、`"PM"`、`"30 MINUTES PRIOR"`）。 [IG 第 109 页](../../SDTMIG_v3.4.pdf#page=109) |
| 42 | `ECTPTNUM` | Planned Time Point Number | **Num** | — | Timing | Perm | Assigned / Protocol | `ECTPT` 数值版排序键。 [IG 第 109 页](../../SDTMIG_v3.4.pdf#page=109) |
| 43 | `ECELTM` | Planned Elapsed Time from Time Point Ref | Char | `ISO 8601 duration` | Timing | Perm | Protocol | 相对 `ECTPTREF` 的计划经过时间（如 `"-PT30M"`）。 [IG 第 109 页](../../SDTMIG_v3.4.pdf#page=109) |
| 44 | `ECTPTREF` | Time Point Reference | Char | — | Timing | Perm | Protocol | 参照时点名称（如 `"PREVIOUS DOSE"`、`"STD BREAKFAST"`）。 [IG 第 109 页](../../SDTMIG_v3.4.pdf#page=109) |
| 45 | `ECRFTDTC` | Date/Time of Reference Time Point | Char | `ISO 8601 datetime or interval` | Timing | Perm | CRF / Derived | `ECTPTREF` 对应的具体日期时间。 [IG 第 109 页](../../SDTMIG_v3.4.pdf#page=109) |

> ¹ `*` 表示可能受控术语；括号 `(CODELIST)` 对应官方代码表，详见 [[CT_干预类_给药途径频次剂型]] 与 [[CT_通用_基础受控术语]]。

---

## 4. 官方 Assumptions 精要（IG §6.1.3.2，p.109–110）

| 编号 | 核心规则 |
|---|---|
| **1a–c** | 收集粒度无法或不应直接放 EX 时必建 EC（片数→`mg`、`mL`→`mg/kg`）；若 EC 与 EX 完全重复则 EC 可选。发放/回收进 [[DA_药物计数]]。 |
| **2** | `ECTRT` 反映收集时所知名称：开放标签用真实药名，盲态有代号用 `"TABLET A"`/`"BOTTLE A"`，无代号跨方交换用 `"MASKED"`。 |
| **3a–e** | `ECMOOD` 为 Perm，一旦启用必须全表每行必填（`SCHEDULED` / `PERFORMED`）；两侧限定词尽量等粒度；`SCHEDULED` 一般不用 `ECOCCUR`；若多次重排期均收集则可保留多条 `SCHEDULED`。 |
| **4a–c** | **未服/漏服/错过**：标准写法是 **`ECOCCUR = "N"`**，**严禁把 `ECDOSE`/`ECDOSTXT` 置为 `0`**！若确需记录“应给多少但没给”，可填正数应给量；**未发生原因直接存入 `ECREASOC`**（v3.4 新增）。 |
| **5a–b** | 时间反映收集区间粒度；时点给药（口服片、预充注射器）仅收集一个时间时，将 `ECSTDTC` **复制至 `ECENDTC`**。 |
| **6** | **EC→EX 聚合程度由申办方定义**；关系可描述时写入 `RELREC`；EX 派生规则必须写入 Define-XML。 |
| **7a–b** | `ECDOSTOT` 拟弃用；一般不使用 `--STAT`、`--REASND`。 |

---

## 5. `ECOCCUR = "N"` vs `ECDOSE = 0` vs `ECREASOC` vs `ECADJ` 辨析

| 场景 | 正确变量组合 | 错误做法 |
|---|---|---|
| 漏服（CRF 写 0 片 / 0 mL） | `ECOCCUR = "N"`、`ECDOSE = ""`、`ECREASOC = "PATIENT MISTAKE"` | `ECDOSE = 0`（IG 禁止！）或把原因塞 `SUPPEC` |
| 输注计划 7.5 mg/kg，因不良事件提前终止（实际只输 35 mL） | `ECMOOD = "PERFORMED"`、`ECOCCUR = "Y"`、`ECDOSE = 35`、`ECDOSU = "mL"`；**原因放 `ECADJ`**（或 EX 侧 `EXADJ`） | 把部分给药误写成 `ECOCCUR = "N"` |
| 计划减量（DLT 导致 V2 计划从 10 降到 7.5 mg/kg） | `ECMOOD = "SCHEDULED"`、`ECDOSE = 7.5`、`ECDOSU = "mg/kg"`、**`ECADJ = "Dose limiting toxicity"`**、`ECOCCUR = ""` | 把 `ECADJ` 写进 `ECREASOC` |
| 计划给药 `SCHEDULED` | `ECMOOD = "SCHEDULED"`、`ECDOSE = 10`、`ECDOSU = "mg/kg"`、`ECOCCUR = ""` | 在 `SCHEDULED` 行填 `ECOCCUR = "Y"` |

---

## 6. 官方联动 Examples 全览（IG §6.1.3.3，p.111–120）

### 6.1 Example 1：双盲片剂 + 漏服 + `ECREASOC` + 1:1 `RELREC`〔p.111–112〕

双盲研究：Drug X ER（2×500 mg）vs Drug Z（2×250 mg）。`ABC2001` 在 `2011-01-24` 漏服（CRF 写 `0` 片，原因 `Patient mistake`）。

**`ec.xpt`（节选核心列）**

| USUBJID | ECSEQ | ECLNKID | ECTRT | ECPRESP | ECOCCUR | ECREASOC | ECDOSE | ECDOSU | ECDOSFRQ | ECSTDTC | ECENDTC |
|---|---:|---|---|---|---|---|---:|---|---|---|---|
| ABC1001 | 1 | A2-20110114 | BOTTLE A | Y | Y | | 2 | TABLET | QD | 2011-01-14 | 2011-01-28 |
| ABC2001 | 1 | A2-20110114 | BOTTLE A | Y | Y | | 2 | TABLET | QD | 2011-01-14 | 2011-01-23 |
| ABC2001 | 2 | A0-20110124 | BOTTLE A | Y | **`N`** | **`PATIENT MISTAKE`** | *(空)* | TABLET | QD | 2011-01-24 | 2011-01-24 |
| ABC2001 | 3 | A2-20110125 | BOTTLE A | Y | Y | | 2 | TABLET | QD | 2011-01-25 | 2011-01-28 |

**转换后的 `ex.xpt`**：`ABC1001` → 1 行 `DRUG X 1000 mg TABLET, EXTENDED RELEASE`；`ABC2001` → **2 行** `DRUG Z 500 mg TABLET`（`01-14~01-23`、`01-25~01-28`），**漏服体现为日期缺口**！
**`relrec.xpt`**：`EC.ECLNKID` (`ONE`) ↔ `EX.EXLNKID` (`ONE`)，`RELID = 1`。

### 6.2 Example 2：开放标签 3 部位皮下注射 + MANY:1 `RELREC`〔p.112–113〕

`ABC3001`（体重 100 kg）于 Visit 3 单次注射 Drug X 溶液（20 mg/mL），分左/中/右腹部 3 针，各 5 mL（共 15 mL = 300 mg = **3 mg/kg**）。

**`ec.xpt`（3 行）**

| ECSEQ | ECSPID | ECLNKID | ECTRT | ECDOSE | ECDOSU | ECDOSFRM | ECDOSFRQ | ECROUTE | ECLOC | ECLAT | VISITNUM | ECSTDTC |
|---:|---|---|---|---:|---|---|---|---|---|---|---:|---|
| 1 | INJ1 | V3 | DRUG X | 5 | mL | INJECTION | ONCE | SUBCUTANEOUS | ABDOMINAL CAVITY | LEFT | 3 | 2009-05-10 |
| 2 | INJ2 | V3 | DRUG X | 5 | mL | INJECTION | ONCE | SUBCUTANEOUS | ABDOMINAL CAVITY | CENTER | 3 | 2009-05-10 |
| 3 | INJ3 | V3 | DRUG X | 5 | mL | INJECTION | ONCE | SUBCUTANEOUS | ABDOMINAL CAVITY | RIGHT | 3 | 2009-05-10 |

**转换后的 `ex.xpt`（1 行）**：`EXLNKID="V3"`、`EXDOSE=3`、`EXDOSU="mg/kg"`、`EXLOC="ABDOMEN"`（舍弃各异的 `EXLAT`）。（注：原文 EC 填 `ABDOMINAL CAVITY`、EX 填 `ABDOMEN`，实操建议统一有效 `(LOC)` 值。）
**`relrec.xpt`**：`EC.ECLNKID` (**`MANY`**) ↔ `EX.EXLNKID` (**`ONE`**)，`RELID = 1`。

> **原例与新建关系**　第 113 页原例的 3 条 EC 在 MANY 端沿用 `ECLNKID`。按勘误新建时，可为这 3 条记录分配同一个 `ECLNKGRP`，对应一条 EX 的 `EXLNKID`。 使用 `--LNKID` 和 `--LNKGRP` 时，按[CDISC 第 1.5 节勘误](https://www.cdisc.org/standards/foundational/sdtmig/sdtmig-v3-4)区分单条记录（`ONE`）和记录组（`MANY`）。同步核对两端实际列、键值、`RELREC.IDVAR`、`RELTYPE` 及 Define 元数据。

### 6.3 Example 3：双盲三瓶复合组合 + 某日少服/加服〔p.113〕

`ABC4001` 每日同时吃 A/B/C 三瓶各 1 片；`01-21` 漏吃 B 瓶，`01-22` 补吃/误吃 B 瓶 2 片。揭盲：A=10 mg、B=10 mg、C=安慰剂 0 mg。

| 数据集 | 关键行示范 |
|---|---|
| **`ec.xpt`（6 行）** | Bottle A（`01-14~28`, 1 片）+ Bottle C（`01-14~28`, 1 片）+ Bottle B 分 4 行：`01-14~20`（1 片）、`01-21`（**`ECOCCUR="N"`**, `ECDOSE` 空）、`01-22`（2 片）、`01-23~28`（1 片）。 |
| **`ex.xpt`（4 行）** | 按日合计活性成分切开：`01-14~20`（**20 mg**）→ `01-21`（**10 mg**）→ `01-22`（**30 mg**）→ `01-23~28`（**20 mg**）。 |

### 6.4 Example 5：早晚分服（`ECTPT`/`ECTPTNUM`）+ 安慰剂〔p.114–115〕

双盲研究每日 AM（Bottle A）、PM（Bottle B）各 1 片；`ABC5001`（20 mg 组）揭盲后 AM/PM 各 10 mg `DRUG X`；`ABC5002`（10 mg 组）AM 为 10 mg `DRUG X`、PM 为 **`PLACEBO 0 mg`**；`ABC5003`（安慰剂组）AM/PM 均为 `PLACEBO 0 mg`。EC 与 EX 均保留 `TPT="AM"/"PM"`、`TPTNUM=1/2` 并以 `--LNKID` 一对一关联。

### 6.5 Example 6：双模拟单交叉试验 + 相对餐食时间点〔p.115–117〕

对比 Drug A 20 mg 胶囊与 Drug B 30 mg 包衣片（均餐前 30 分钟，`ECTPT="30 MINUTES PRIOR"`、`ECELTM="-PT30M"`、`ECTPTREF="STD BREAKFAST"`）。`ec.xpt` 每人每日 2 行（`BOTTLE 1` 1 `CAPSULE` + `BOTTLE 2` 1 `TABLET, COATED`）；揭盲后 `ex.xpt` 对应 1 行活性药 + 1 行 `PLACEBO 0 mg`。

### 6.6 Example 7：`ECMOOD`（`SCHEDULED`/`PERFORMED`）+ 浓度换算 + `VS` 体重 + `RELREC`〔p.117–119〕

**最具综合代表性的官方示例！** 受试者 `ABC123-0201`（体重 **55 kg**），每周静脉输注 Drug Z 10 mg/kg（DLT 可降至 7.5 mg/kg）：
- **V1**：计划 10 mg/kg；实际输 99 mL × 5.5 mg/mL = 544.5 mg → **9.9 mg/kg**。
- **V2**：因 DLT 计划降至 7.5 mg/kg；因注射部位反应中断，实际 35 mL × 4.12 mg/mL → **2.6 mg/kg**。
- **V3**：计划 7.5 mg/kg；因个人原因**未给药**（`ECOCCUR="N"`、`ECREASOC="PERSONAL REASON"`、`ECDOSE` 空）。

**`ec.xpt`（6 行，节选核心列）**

| ECSEQ | ECLNKID | ECLNKGRP | ECMOOD | ECOCCUR | ECREASOC | ECDOSE | ECDOSU | ECPSTRG | ECPSTRGU | ECADJ | VISITNUM | ECSTDTC | ECENDTC |
|---:|---|---|---|---|---|---:|---|---:|---|---|---:|---|---|
| 1 | | V1 | **`SCHEDULED`** | | | 10 | `mg/kg` | | | | 1 | 2009-02-13 | 2009-02-13 |
| 2 | `20090213T1000` | V1 | **`PERFORMED`** | Y | | 99 | `mL` | 5.5 | `mg/mL` | | 1 | 2009-02-13T10:00 | 2009-02-13T10:45 |
| 3 | | V2 | **`SCHEDULED`** | | | 7.5 | `mg/kg` | | | `Dose limiting toxicity` | 2 | 2009-02-20 | 2009-02-20 |
| 4 | `20090220T1100` | V2 | **`PERFORMED`** | Y | | 35 | `mL` | 4.12 | `mg/mL` | | 2 | 2009-02-20T11:00 | 2009-02-20T11:20 |
| 5 | | V3 | **`SCHEDULED`** | | | 7.5 | `mg/kg` | | | | 3 | 2009-02-27 | 2009-02-27 |
| 6 | `20090227` | V3 | **`PERFORMED`** | **`N`** | **`PERSONAL REASON`** | *(空)* | `mL` | 4.12 | `mg/mL` | | 3 | 2009-02-27 | 2009-02-27 |

> **单位映射**　表中 `mg/mL` 保留第 118 页原例写法。按 SDTM CT 2024-09-27 和 2026-03-27 的 `UNIT`（C71620），`ECPSTRGU` 用 `g/L`（C42576）。1 mg/mL = 1 g/L，因此 5.5 和 4.12 均保持不变。

- **`ex.xpt`**：仅 **2 行**（V1 `9.9 mg/kg`；V2 `2.6 mg/kg` + `EXADJ="Injection site reaction"`；**V3 无行**）。
- **`vs.xpt`**：2 行体重（V1/V2 均 `55 kg`），含 `VSLNKID` 与 `VSLNKGRP`。
- **`relrec.xpt`**：
  - `RELID = 1`：`EC.ECLNKID (ONE)` ↔ `EX.EXLNKID (ONE)` ↔ `VS.VSLNKID (ONE)`（关联实际执行记录与体重）；
  - `RELID = 2`：`EC.ECLNKGRP (MANY)` ↔ `EX.EXLNKGRP (ONE)` ↔ `VS.VSLNKGRP (ONE)`（关联计划+实际全部 EC 记录与 EX/VS）。

> **第 119 页原例说明**　`RELID=2` 中两处 ONE 端沿用 `--LNKGRP`。若重新设计，EC 组用 `ECLNKGRP`，单条 EX、VS 分别评估 `EXLNKID` 和 `VSLNKID`。同时检查 `RELID=1` 的键值能否兼容，不能只改列名。

> [!warning] 原文疑点核对提示（Ex 7, p.118–119）
> ① p.118 说明误印 *"Scheduled dose is represented in mg/mL"*，实际表内为 `mg/kg`；② p.119 `ex.xpt` 中 `EXENDTC` 误印为开始时间 `10:00`/`11:00`（应保留真实结束 `10:45`/`11:20`）；③ p.119 `relrec.xpt` 的 `Row` 号乱序打印为 `1,2,6,3,4,6`。

### 6.7 Example 8：整段起止 + 例外偏差日拆段〔p.119–120〕

`ABC7001` 首末次服药 `01-13 ~ 01-20`（默认每日 1 片 100 mg），但 `01-15` 漏服（`0` 片）、`01-16` 双倍（`2` 片）。`ec.xpt` 保留 3 行（`ECCAT="FIRST TO LAST DOSE INTERVAL"` 1 行 + `"EXCEPTION DOSE"` 2 行，其中 `01-15` 为 `ECOCCUR="N"`）；`ex.xpt` 拆成**互不重叠的 3 段**：`100 mg` (`01-13~14`)、`200 mg` (`01-16`)、`100 mg` (`01-17~20`)。（IG 注明此收集方式不符合现代 CDASH 推荐。）

---

## 7. Spec 撰写要点

### 7.1 编写 EC Spec 的 5 表必检清单

| Spec 工作表 | 必检项 |
|---|---|
| **`Datasets`** | `EC` / `Exposure as Collected` / `INTERVENTIONS` / Keys: **`STUDYID, USUBJID, ECTRT, ECSTDTC, ECMOOD`**。 |
| **`Variables`** | 45 列物理顺序对齐 PDF p.107–109；含 v3.4 **`ECREASOC`**；`ECDOSFRQ`/`ECDOSRGM` Role=`Record Qualifier`，**`ECROUTE` Role=`Record Qualifier`**；启用 `ECMOOD` 则全表非空。 |
| **`Methods`** | 明确 `ECOCCUR="N"` 的转换逻辑（绝不置 0）、`ECREASOC` 映射、盲态 `ECTRT` 策略、时点给药 `ECENDTC=ECSTDTC` 复制、与 EX 的聚合边界。 |
| **`CodeLists`** | 绑定 `(BRDGMOOD)`、` (UNIT)`、`(FRM)`、`(FREQ)`（⚠️ `EVERY WEEK` / `EVERY 2/3/4 WEEKS`，`QW`/`QS` 均非 Submission Value）、`(ROUTE)`、`(EPOCH)`、`(NY)`、`(LOC)`/`(LAT)`/`(DIR)`/`(PORTOT)`；`ECREASOC`/`ECADJ` 无官方绑定 CT。 |
| **`RELREC` / `SUPPEC`** | `ECREASOC` 放主表；仅超出标准变量的补充说明放 `SUPPEC`；`EC↔EX`/`VS` 关系写入 `RELREC`。 |

---

## 8. 与其他域的跨表一致性勾稽矩阵

| 关联域 | 关键勾稽规则（QC 必查） |
|---|---|
| [[EX_暴露]] | 每条 EX 必须可由 `EC`（限 `PERFORMED` 且 `ECOCCUR≠"N"`）结合规格/浓度/体重/随机化表精确复算；漏服在 EC 有行、在 EX 为缺口。 |
| [[DM_人口学]] | `USUBJID ⊆ DM.USUBJID`；`ECSTDY`/`ECENDY` 相对 `DM.RFSTDTC` 计算；不得让 `ECOCCUR="N"` 记录污染 `DM.RFXSTDTC`。 |
| [[VS_生命体征]] | 按体重/BSA 给药时，`EC`+`VS` 经 `ECLNKID`/`ECLNKGRP` 关联支撑 `EX` 换算（如 Ex7）。 |
| [[DA_药物计数]] | 药物发放/回收在 DA；可交叉核查服药记录与发药/退药窗口逻辑。 |
| [[RELREC_记录关系]] | 声明 EC↔EX（1:1 或 MANY:1）、EC↔VS、EC↔FA 的关联键与 `RELTYPE`。 |
| [[SUPP_补充限定]] | v3.4 起漏服原因放 `EC.ECREASOC`，不再重复堆入 `SUPPEC`。 |

---

## 9. 常见错误、Pinnacle 21 核查对照与 cSDRG 模板

| 检查点（编号与级别以目标 P21 规则库为准） | 常见触发原因 | 处理与 cSDRG 说明模板 |
|---|---|---|
| 语义违规：`ECDOSE = 0` | 把 CRF 上的 `0` 片/`0` mL 直接写入 `ECDOSE` | **真错，必改**。改为 `ECOCCUR="N"`、`ECDOSE` 留空、原因写入 `ECREASOC`。 |
| 语义违规：`ECMOOD` 部分为空 | 只给 `SCHEDULED` 填了 `ECMOOD`，`PERFORMED` 行留空 | **真错，必改**。启用 `ECMOOD` 后全表每一行都必须赋值。 |
| `ECDOSE` 与 `ECDOSTXT` 冲突 / 单位缺失 | 数值与文本同时有值，或剂量有值但 `ECDOSU` 空 | **真错，必改**。两者互斥，`ECDOSU` 必填。 |
| `CT2002`（可扩展码表术语检查：`ECDOSFRQ`/`ECROUTE`/`ECDOSU` 非 CT 值；具体规则号与级别以目标 P21 规则库为准） | `ECDOSFRQ` 填 `QW`/`Q2W`/`Q3W`/`Q4W`；`ECDOSU` 写 `MG`/`ml`/`mcg` | **真错，必改**。核对 [[CT_干预类_给药途径频次剂型]] 与锁定 CT 包。 |
| `ECENDTC < ECSTDTC` 或时点空 | 日期倒挂；时点给药未复制 `ECSTDTC` | **真错，必改**。核实源数据并执行 Assumption 5b。 |
| v3.4 升级遗漏：漏掉 `ECREASOC` 或仍存 `SUPPEC` | 沿用 v3.3 的 44 变量模板 | **真错，必改**。主表加入 `ECREASOC`（位于 `ECOCCUR` 后、`ECDOSE` 前）。 |
| v3.4 升级遗漏：`ECDOSFRQ`/`ECDOSRGM` Role 写错 | Define 仍写 `Variable Qualifier` | **真错，必改**。改为 `Record Qualifier`（`ECROUTE` 按勘误同样处理）。 |
| 语义错误：EC 与 EX 完全重复且无说明 | 开放标签直接按 `mg` 收集仍硬交一份一模一样的 EC | 若完全重复可直接省略 EC，或在 cSDRG 注明保留 EC 的理由。 |

---

## 10. SDTMIG v3.4 vs v3.3 差异清单（含 Appendix E p.455）

| 变更项 | SDTMIG v3.3 | SDTMIG v3.4 | 升级动作 |
|---|---|---|---|
| **新增标准变量** | 44 个标准变量 | 新增晋升 **`ECREASOC`**（`Reason for Occur Value`，Record Qualifier，Perm），共 **45 个** | 从 `SUPPEC` 迁移漏服/未给药原因至 `EC.ECREASOC`。 |
| **Role 变更：`ECDOSFRQ`/`ECDOSRGM`** | Variable Qualifier | **Record Qualifier** | 同步更新 Variables Spec 与 Define-XML。 |
| **Examples 更新** | 未体现 `ECREASOC` | Ex 1、Ex 7 更新为用 `ECREASOC` 表达 `ECOCCUR="N"` 的原因 | 对齐新版示例模板。 |
| **ISO 8601 格式细化** | `ISO 8601` | `ISO 8601 datetime or interval` / `ISO 8601 duration` | 更新 Spec 与 Define-XML。 |
| **数据结构与 Key** | 不变 | 不变；Key = `STUDYID, USUBJID, ECTRT, ECSTDTC, ECMOOD` | TS 中更新 `SDTIGVER=3.4`、`SDTMVER=2.0`。 |

---

## 11. 原文页码速查与进阶自测题

### 11.1 原文页码速查（`SDTMIG_v3.4.pdf`）

| 内容 | PDF 页码 |
|---|---|
| §6.1.3 Exposure Domains 总述 | 103 |
| EC Specification（45 标准变量表） | 107–109 |
| EC Assumptions 1–7 | 109–110 |
| §6.1.3.3 Examples 1–8（EX 与 EC 联动全集） | 111–120 |
| Appendix E（v3.4 修订历史，§6.1 / §6.1.3） | 455 |

### 11.2 进阶自测题（8 题，点击展开答案）

> [!question]- 题 1：SDTMIG v3.4 中，EC 比 v3.3 多了哪一个标准变量？它替代了过去哪种写法？
> 新增晋升标准变量 **`ECREASOC`**（`Reason for Occur Value`，Record Qualifier，Perm，位于 `ECOCCUR` 后、`ECDOSE` 前），用来说明 `ECOCCUR = "N"`（未服/漏服/未给）的原因；过去通常需放在 **`SUPPEC`** 中。

> [!question]- 题 2：CRF 收集某次访视输注量为 `0 mL`，原因写 `Personal reason`，EC 怎么填？EX 呢？
> **EC**：`ECOCCUR = "N"`、**`ECDOSE` 留空**（严禁填 `0`！）、`ECREASOC = "PERSONAL REASON"`。**EX**：不生成记录（体现为时间缺口）。

> [!question]- 题 3：如果决定在 EC 中使用 `ECMOOD`，可以只给 `SCHEDULED` 记录填 `ECMOOD="SCHEDULED"`，把实际给药行留空吗？
> **不可以。** Assumption 3 明确规定：**一旦实现 `ECMOOD`，全表所有记录都必须赋值**（`SCHEDULED` 或 `PERFORMED`），且 `ECMOOD` 属于 Key 变量。

> [!question]- 题 4：`ECADJ` 和 `ECREASOC` 有什么区别？在 Example 7 中各用于什么情形？
> **`ECADJ`** 记**剂量调整原因**（如 V2 计划因 DLT 从 10 降至 7.5 mg/kg，记在 `SCHEDULED` 行的 `ECADJ="Dose limiting toxicity"`）；**`ECREASOC`** 记 **`ECOCCUR` 的原因**（如 V3 因个人原因根本没给药，记在 `PERFORMED` 行的 `ECREASOC="PERSONAL REASON"`）。

> [!question]- 题 5：EC 的官方 Primary Keys 是哪 5 个变量？
> **`STUDYID, USUBJID, ECTRT, ECSTDTC, ECMOOD`**（来源 SDTMIG v3.4 §3.2.1 / `ALL_Datasets_IG34.csv`）。

> [!question]- 题 6：盲态双模拟试验里，CRF 写受试者每天吃 `BOTTLE 1` 1 粒、`BOTTLE 2` 1 片，EC 的 `ECTRT` 和 `ECDOSU` 怎么填？
> 保留收集态：`ECTRT = "BOTTLE 1"`/`"BOTTLE 2"`（若无代号需跨方交换则写 `"MASKED"`），`ECDOSU = "CAPSULE"`/`"TABLET, COATED"`。揭盲后再在 **EX** 转换为真实药名（或 `PLACEBO` + `0 mg`）与方案单位 `mg`。

> [!question]- 题 7：静脉输注 99 mL、浓度 5.5 mg/mL，在 EC 里应该用哪 4 个变量记录体积和浓度？
> 来源浓度为 5.5 mg/mL。按本例 `UNIT` 填 `ECDOSE=99`、`ECDOSU=mL`、`ECPSTRG=5.5`、`ECPSTRGU=g/L`。

> [!question]- 题 8：在什么情况下可以完全不提交 EC 数据集？
> 当整个 EC 数据集与 EX **逐行完全重复**时（例如开放标签研究直接按方案单位 `mg` 收集，无漏服/计划实际双轨需求），EC 是可选的（Assumption 1b，见 Example 4）。

---

## 相关笔记

- [[EX_暴露]]（孪生域与分析口径暴露）
- [[CT_干预类_给药途径频次剂型]]（配套码表：`ROUTE`/`FREQ`/`FRM`/`UNIT`/`BRDGMOOD`）
- [[CT_通用_基础受控术语]]
- [[DM_人口学]]
- [[VS_生命体征]]
- [[CM_合并用药]]
- [[AG_操作剂]]
- [[DA_药物计数]]
- [[FA_发现类About总论]]
- [[SUPP_补充限定]]
- [[RELREC_记录关系]]
- [[09_DefineXML与Pinnacle21]]
- [[10_版本差异_v3.3与v3.4]]
- [[00_SDTM教程总索引]]
