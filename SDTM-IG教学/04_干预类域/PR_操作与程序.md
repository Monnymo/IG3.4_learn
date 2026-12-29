---
title: PR 操作与程序（Procedures）
tags:
  - SDTM
  - SDTMIG34
  - 干预类
  - PR
  - Spec参考
category: 干预类域
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
related:
  - "[[00_SDTM教程总索引]]"
  - "[[DM_人口学]]"
  - "[[AG_操作剂]]"
  - "[[EX_暴露]]"
  - "[[CM_合并用药]]"
  - "[[AE_不良事件]]"
  - "[[MH_病史]]"
  - "[[HO_医疗接触]]"
  - "[[EG_心电图检查]]"
  - "[[MI_显微镜发现]]"
  - "[[SUPP_补充限定]]"
  - "[[RELREC_记录关系]]"
created: 2026-12-06
updated: 2026-12-20
---

# PR 操作与程序（Procedures）

> 域规范表 [IG 第 125 页](../../SDTMIG_v3.4.pdf#page=125) 至 [IG 第 126 页](../../SDTMIG_v3.4.pdf#page=126) · [来源索引](../../SDTMIG_v3.4_来源索引.md) · [变量与数据集出处](../../SDTMIG_v3.4_来源文件/变量逐行出处.md) · [规则及行号](../../SDTMIG_v3.4_来源文件/校验规则出处.md)
> 页码对应 IG 原表。中文释义、来源候选项、长度和项目示例包含教学补充。

> [!summary] 定位：写 PR Spec 的单点参考手册（无需再翻 IG 3.4）
> - PR 记录**对受试者实施的、具有诊断/预防/治疗/姑息目的的医疗操作或程序**（手术、内镜、活检、放疗、影像、Holter 监测等）——回答“医生对受试者**做了什么**”，而不是“查出什么结果”。
> - 本文档完整收录 **SDTMIG v3.4 Section 6.1.5（PDF 第 125–128 页）** 及联动章节（Section 4.2.4 / 4.5.3.2 Ex3 / Appendix E 6.1.5）的全部元数据、**45 个标准变量逐字规范**、**5 个常用可借用变量**、**核心 CT 摘要与 `SUPPPR.PRREAS` 说明**、**4 条官方 Assumptions**、**3 个官方案例（含 `PR + EG + RELREC` 联表）**、**Spec 要点与 P21/cSDRG 对照**。
> - **v3.4 重大更新（Appendix E 6.1.5）**：① **`PRDECOD` 新增绑定 `(PROCEDUR)` 官方代码表**；② **`PRDOSFRQ`、`PRDOSRGM` Role 变更为 `Record Qualifier`**；③ **`PRSEQ` Notes 更新**为“确保受试者记录唯一，可为任意有效数字”；④ 明确 **`PRTRT` 视为长文本时可保留混合大小写**（Ex1 & Ex3）。
> - 大体积给药途径/频次/剂型码表见配套 [[CT_干预类_给药途径频次剂型]]。
> - Excel 可直接复制粘贴的 Spec 模板：[PR_Variables_IG34.csv](../11_Spec模板库/PR_Variables_IG34.csv)（UTF-8 with BOM，45 标准变量 + 5 常用可借用变量）。

分类：干预类域 ｜ 总索引：[[00_SDTM教程总索引]] ｜ 相关：[[DM_人口学]]、[[AG_操作剂]]、[[EX_暴露]]、[[CM_合并用药]]、[[AE_不良事件]]、[[MH_病史]]、[[EG_心电图检查]]、[[RELREC_记录关系]]

---

## 1. PR 定位与边界（放什么 / 不放什么）

PR（Procedures）定义：*An interventions domain that contains interventional activity intended to have diagnostic, preventive, therapeutic, or palliative effects.*

IG 给出的五大典型程序类别（Assumption 1a–e）：
- **疾病筛查**：乳腺钼靶（mammogram）、宫颈涂片（pap smear）。
- **内镜检查**：关节镜、诊断性/治疗性结肠镜、诊断性/治疗性腹腔镜。
- **诊断性检查**：羊膜穿刺、活检、导管插入、经皮血氧测定、指尖采血、荧光光度测定、影像检查（DXA、CT、MRI）、静脉采血、肺功能检查、皮肤试验、负荷试验、鼓室压测定。
- **治疗性操作**：消融治疗、导管插入、冷冻治疗、机械通气、光疗、放疗（radiotherapy）、热疗。
- **外科手术**：根治/诊断/姑息/治疗/预防性手术、切除、支架置入、子宫切除、输卵管结扎、植入。

| ✅ 放 PR（做了什么操作/程序） | ❌ 不放 PR（应放哪里） |
|---|---|
| 手术、内镜、活检、放疗、影像、Holter 监测等操作本身 | **操作/检查得到的测量结果**（血压、心率、化验值、病理所见）→ [[VS_生命体征]] / [[LB_实验室检查]] / [[EG_心电图检查]] / [[MI_显微镜发现]] / [[RE_呼吸系统发现]] |
| 操作的起止时间、部位/侧别/方向/范围、放疗剂量 | **操作中施用的药物/制剂**（造影剂、麻醉剂、支气管扩张剂、过敏原）→ [[AG_操作剂]] |
| 预指定操作是否发生（`PRPRESP` / `PROCCUR`） | **试验治疗给药**（非操作定义下）→ [[EX_暴露]] / [[EC_按收集方式记录的暴露]] |
| | **不良事件**（如作为 AE 收集的手术并发症）→ [[AE_不良事件]] |
| | **既往病史**（若方案按病史页收集的既往手术史，详见下文边界）→ [[MH_病史]] |
| | **非医学指征原因**（如“拍 X 光排查是否骨折”）→ **`SUPPPR.PRREAS`**（Assumption 3） |
| | 操作导致的**住院/急诊就诊接触** → [[HO_医疗接触]] |

> [!important] 三个高频边界判断口诀
> 1. **`PR` vs `AG`（操作中用药）**：`PR` 记“动作”（如 CT 检查、支气管镜、支气管激发测试）；**`AG`** 记“动作中施用的物质”（造影剂、镇静剂、沙丁胺醇、激发剂）。术后止痛药因属治疗目的进 **`CM`**。
> 2. **`PR` vs `MH` / `AE`**：**入组前**既往手术——若在病史页（MH CRF）收集则进 **`MH`**；若方案设专门的既往/合并操作页（Procedures Log）收集则进 **`PR`**（确保不重复录入两域）。**研究期手术作为 AE**（或 AE 导致了手术）：症状/疾病本身进 **`AE`**，为治疗该 AE 做的手术操作进 **`PR`**（可用 `RELREC` 关联）。
> 3. **`PR` vs Findings `--METHOD`**：见 Assumption 2——收集了操作时间或 `PROCCUR`/`PRSTAT`/`PRREASND` → **应建 `PR`**；只收集了检查结果 → Findings 的 `--METHOD` 可能已足够，关联 `PR` 可选。

---

## 2. 数据集级元数据与物理结构（Datasets Spec 直接抄）

### 2.1 `Datasets` 表标准元数据

| 元数据属性 | 标准取值 | 备注 |
|---|---|---|
| Dataset Name | `PR` | 域缩写大写 |
| Filename | `pr.xpt` | SAS Transport V5 文件名小写 |
| Dataset Label | `Procedures` | ≤40 字符 |
| Class | `INTERVENTIONS` | 干预类 |
| Structure | `One record per recorded procedure per occurrence per subject` | 每个受试者、每次记录的操作发生一行 |
| Purpose | `Tabulation` | 制表数据集 |
| Repeating | `Yes` | 同一受试者可有多条记录 |
| IsReferenceData | `No` | 受试者级数据 |
| Primary Keys | `STUDYID`, `USUBJID`, `PRTRT`, `PRSTDTC` | 来自 `ALL_Datasets_IG34.csv` / IG 3.2.1 |
| 排序建议 | `STUDYID`, `USUBJID`, `PRSEQ` | `PRSEQ` 按时间递增更便于审阅 |
| 配套数据集 | `SUPPPR`（`supppr.xpt`）、`RELREC` | 如 `PRREAS`、与 `EG`/`MI`/`AG` 关联 |
| 标准变量总数 | **45 个** | **Req 5 / Exp 1 / Perm 39**；**Char 37 / Num 8**（`PRSEQ`、`PRDOSE`、`VISITNUM`、`VISITDY`、`TAETORD`、`PRSTDY`、`PRENDY`、`PRTPTNUM` 为 Num） |

> [!note] PR 的唯一 `Exp` 变量：`PRSTDTC`
> 不同于 `ML`/`SU`（0 个 Exp）和 `AG`（`VISITNUM` 是 Exp），**`PR` 中唯一的 `Exp` 变量是 `PRSTDTC`**。所有提交 `PR` 的项目都必须包含 `PRSTDTC` 列（预指定未发生 `PROCCUR="N"` 时该行取值可空）。

### 2.2 常用按需借用的 5 个通用变量（Assumption 2 & 4 + Notes）

除 45 个标准变量外，IG 允许添加任意 Identifier、Timing 或 Interventions 通用观察类 Qualifier（一般不用 `--MOOD`、`--LOT`）。最常借用的 5 个变量：

| 借用变量 | 官方 Variable Label | Type | CT / Format | Role | Core | 借用依据与用途 |
|---|---|---|---|---|---|---|
| `PRSTAT` | Completion Status | Char | `(ND)` | Record Qualifier | Perm | **Assumption 2 原文提及**；标准 45 表未列，可借用以表达预指定操作问题未作答（`"NOT DONE"`） |
| `PRREASND` | Reason Procedure Not Collected | Char | — | Record Qualifier | Perm | **Assumption 2 原文提及**；与 `PRSTAT="NOT DONE"` 配套使用 |
| `PRREASOC` | Reason for Occur Value | Char | — | Record Qualifier | Perm | v3.4 晋升标准变量（IG §4.5.6）：预指定操作 `PROCCUR=Y/N` 时的原因 |
| `PRDOSTOT` | Total Daily Dose | Num | — | Record Qualifier | Perm | `PRDOSU` CDISC Notes 已直接提及，单位同 `PRDOSU` |
| `PRDTC` | Date/Time of Collection | Char | `ISO 8601 datetime or interval` | Timing | Perm | 借自 Interventions 通用类：操作记录收集日期时间 |

---

## 3. 45 个标准变量全量规范表（Variables Spec 直接抄）

> Excel 直接复制粘贴模板：[PR_Variables_IG34.csv](../11_Spec模板库/PR_Variables_IG34.csv)（UTF-8 with BOM，另附上述 5 个常用可借用变量）。

### 3.1 功能分组速记导航（5 组共 45 个）

| 分组 | 回答的问题 | 包含变量 | 数量 |
|---|---|---|---|
| ① 标识与关联 | 谁、第几条、和哪条检查/制剂有关？ | `STUDYID`、`DOMAIN`、`USUBJID`、`PRSEQ`、`PRGRPID`、`PRSPID`、`PRLNKID`、`PRLNKGRP` | 8 |
| ② 主题与标准名 | 做了什么操作？ | `PRTRT`、`PRDECOD` | 2 |
| ③ 分类、预指定与指征 | 什么大类、问没问/做没做、为什么做？ | `PRCAT`、`PRSCAT`、`PRPRESP`、`PROCCUR`、`PRINDC` | 5 |
| ④ 剂量与解剖部位 | 放疗多少剂量、哪个部位/侧别/方向？ | `PRDOSE`、`PRDOSTXT`、`PRDOSU`、`PRDOSFRM`、`PRDOSFRQ`、`PRDOSRGM`、`PRROUTE`、`PRLOC`、`PRLAT`、`PRDIR`、`PRPORTOT` | 11 |
| ⑤ 时间与相对时点 | 什么时候做、哪次访视、相对参照时点？ | `VISITNUM`、`VISIT`、`VISITDY`、`TAETORD`、`EPOCH`、`PRSTDTC`、`PRENDTC`、`PRSTDY`、`PRENDY`、`PRDUR`、`PRTPT`、`PRTPTNUM`、`PRELTM`、`PRTPTREF`、`PRRFTDTC`、`PRSTRTPT`、`PRSTTPT`、`PRENRTPT`、`PRENTPT` | 19 |

### 3.2 官方物理顺序 45 变量逐字规范表

| # | Variable Name | 官方 Variable Label | Type | CT / Codelist / Format¹ | Role | Core | Spec 常用 Origin | 中文释义与 CDISC Notes 完整细则 |
|---:|---|---|---|---|---|---|---|---|
| 1 | `STUDYID` | Study Identifier | Char | — | Identifier | **Req** | Protocol | 研究唯一编号；全库一致。 [IG 第 125 页](../../SDTMIG_v3.4.pdf#page=125) |
| 2 | `DOMAIN` | Domain Abbreviation | Char | `PR` | Identifier | **Req** | Assigned | 域两字符缩写，固定填 `"PR"`。 [IG 第 125 页](../../SDTMIG_v3.4.pdf#page=125) |
| 3 | `USUBJID` | Unique Subject Identifier | Char | — | Identifier | **Req** | Derived | 全局唯一受试者编号，与 `DM.USUBJID` 一致。 [IG 第 125 页](../../SDTMIG_v3.4.pdf#page=125) |
| 4 | `PRSEQ` | Sequence Number | **Num** | — | Identifier | **Req** | Derived | **v3.4 Notes 更新**：确保域内受试者记录唯一，可为任意有效数字。 [IG 第 125 页](../../SDTMIG_v3.4.pdf#page=125) |
| 5 | `PRGRPID` | Group ID | Char | — | Identifier | Perm | Assigned / CRF | 将同一受试者 PR 域内相关记录绑成一组。 [IG 第 125 页](../../SDTMIG_v3.4.pdf#page=125) |
| 6 | `PRSPID` | Sponsor-Defined Identifier | Char | — | Identifier | Perm | CRF / Assigned | 申办方自定义引用号（如 CRF 预印行号）。 [IG 第 125 页](../../SDTMIG_v3.4.pdf#page=125) |
| 7 | `PRLNKID` | Link ID | Char | — | Identifier | Perm | Assigned / CRF | 跨域单条记录链接标识。例如一次 PR 操作关联多条 EG 结果时，按第 1.5 节勘误用 `PRLNKID` 对 `EGLNKGRP`。 [IG 第 125 页](../../SDTMIG_v3.4.pdf#page=125) |
| 8 | `PRLNKGRP` | Link Group ID | Char | — | Identifier | Perm | Assigned / CRF | 跨域关联组键（多对一）。 [IG 第 125 页](../../SDTMIG_v3.4.pdf#page=125) |
| 9 | `PRTRT` | Reported Name of Procedure | Char | — | **Topic** | **Req** | CRF | CRF 预印或收集的操作名称；**长文本可保留混合大小写**（IG §4.2.4）。 [IG 第 125 页](../../SDTMIG_v3.4.pdf#page=125) |
| 10 | `PRDECOD` | Standardized Procedure Name | Char | **`(PROCEDUR)`** | **Synonym Qualifier** | Perm | Assigned / Derived | **v3.4 新增绑定 `(PROCEDUR)`**！若不使用 `PROCEDUR` 而用外部词典，须在 Define-XML `ExternalCodeList` 声明词典名与版本；无对应值留空。 [IG 第 125 页](../../SDTMIG_v3.4.pdf#page=125) |
| 11 | `PRCAT` | Category | Char | `*` | Grouping Qualifier | Perm | Assigned / CRF | 操作大类（如 `"SURGERY"`、`"RADIOTHERAPY"`）。 [IG 第 125 页](../../SDTMIG_v3.4.pdf#page=125) |
| 12 | `PRSCAT` | Subcategory | Char | `*` | Grouping Qualifier | Perm | Assigned / CRF | `PRCAT` 下的进一步细分。 [IG 第 125 页](../../SDTMIG_v3.4.pdf#page=125) |
| 13 | `PRPRESP` | Pre-specified | Char | `(NY)` | Variable Qualifier | Perm | Assigned / CRF | 是否在 CRF 上预指定。仅取 `"Y"` 或空。 [IG 第 125 页](../../SDTMIG_v3.4.pdf#page=125) |
| 14 | `PROCCUR` | Occurrence | Char | `(NY)` | Record Qualifier | Perm | CRF | 预指定操作是否实际发生（`"Y"`/`"N"`）。 [IG 第 125 页](../../SDTMIG_v3.4.pdf#page=125) |
| 15 | `PRINDC` | Indication | Char | — | Record Qualifier | Perm | CRF | 操作的**医学指征**（非医学原因放 `SUPPPR.PRREAS`）。 [IG 第 125 页](../../SDTMIG_v3.4.pdf#page=125) |
| 16 | `PRDOSE` | Dose | **Num** | — | Record Qualifier | Perm | CRF | 操作给予剂量（如放疗 Gy）。与 `PRDOSTXT` 互斥。 [IG 第 125 页](../../SDTMIG_v3.4.pdf#page=125) |
| 17 | `PRDOSTXT` | Dose Description | Char | — | Record Qualifier | Perm | CRF | 文本/范围形式剂量（如 `"<1"`、`"200-400"`）。与 `PRDOSE` 互斥。 [IG 第 125 页](../../SDTMIG_v3.4.pdf#page=125) |
| 18 | `PRDOSU` | Dose Units | Char | `(UNIT)` | Variable Qualifier | Perm | CRF | `PRDOSE`、`PRDOSTOT`（若借用）或 `PRDOSTXT` 的单位（如 `Gy`、`cGy`）。 [IG 第 125 页](../../SDTMIG_v3.4.pdf#page=125) |
| 19 | `PRDOSFRM` | Dose Form | Char | `(FRM)` | Variable Qualifier | Perm | CRF | 剂型。 [IG 第 125 页](../../SDTMIG_v3.4.pdf#page=125) |
| 20 | `PRDOSFRQ` | Dosing Frequency per Interval | Char | `(FREQ)` | **Record Qualifier** | Perm | CRF | **v3.4 变更为 `Record Qualifier`**（原 `Variable Qualifier`）。 [IG 第 125 页](../../SDTMIG_v3.4.pdf#page=125) |
| 21 | `PRDOSRGM` | Intended Dose Regimen | Char | — | **Record Qualifier** | Perm | CRF | **v3.4 变更为 `Record Qualifier`**（原 `Variable Qualifier`）。 [IG 第 125 页](../../SDTMIG_v3.4.pdf#page=125) |
| 22 | `PRROUTE` | Route of Administration | Char | `(ROUTE)` | **Record Qualifier** | Perm | CRF | 给药途径。*注：PDF p.125 原印 `Variable Qualifier`，已按 CDISC 官方 Errata 更正为 `Record Qualifier`。* [IG 第 125 页](../../SDTMIG_v3.4.pdf#page=125) [勘误阅读版第 2 页](../../SDTMIG_v3.4_官方勘误.pdf#page=2) |
| 23 | `PRLOC` | Location of Procedure | Char | `(LOC)` | Record Qualifier | Perm | CRF | 操作的解剖部位（如 `BREAST`、`PROSTATE`、`BONE`）。 [IG 第 126 页](../../SDTMIG_v3.4.pdf#page=126) |
| 24 | `PRLAT` | Laterality | Char | `(LAT)` | Variable Qualifier | Perm | CRF | 偏侧性（如 `LEFT`、`RIGHT`）。 [IG 第 126 页](../../SDTMIG_v3.4.pdf#page=126) |
| 25 | `PRDIR` | Directionality | Char | `(DIR)` | Variable Qualifier | Perm | CRF | 方向性（如 `ANTERIOR`、`LOWER`）。 [IG 第 126 页](../../SDTMIG_v3.4.pdf#page=126) |
| 26 | `PRPORTOT` | Portion or Totality | Char | `(PORTOT)` | Variable Qualifier | Perm | CRF | 分布/范围（如 `ENTIRE`、`SEGMENT`）。 [IG 第 126 页](../../SDTMIG_v3.4.pdf#page=126) |
| 27 | `VISITNUM` | Visit Number | **Num** | — | Timing | Perm | CRF / Assigned | 临床访视编号（用于排序）。 [IG 第 126 页](../../SDTMIG_v3.4.pdf#page=126) |
| 28 | `VISIT` | Visit Name | Char | — | Timing | Perm | CRF / Assigned | 方案定义的访视名称。 [IG 第 126 页](../../SDTMIG_v3.4.pdf#page=126) |
| 29 | `VISITDY` | Planned Study Day of Visit | **Num** | — | Timing | Perm | Derived / Assigned | 计划访视研究日（整数）。 [IG 第 126 页](../../SDTMIG_v3.4.pdf#page=126) |
| 30 | `TAETORD` | Planned Order of Element within Arm | **Num** | — | Timing | Perm | Derived | 操作所在试验元素在 Arm 中的计划顺序号。 [IG 第 126 页](../../SDTMIG_v3.4.pdf#page=126) |
| 31 | `EPOCH` | Epoch | Char | `(EPOCH)` | Timing | Perm | Derived | 操作开始日期时间所属试验阶段。 [IG 第 126 页](../../SDTMIG_v3.4.pdf#page=126) |
| 32 | `PRSTDTC` | Start Date/Time of Procedure | Char | `ISO 8601 datetime or interval` | Timing | **Exp** | CRF | 操作开始日期时间（ISO 8601）。**本域唯一 `Exp` 变量**。 [IG 第 126 页](../../SDTMIG_v3.4.pdf#page=126) |
| 33 | `PRENDTC` | End Date/Time of Procedure | Char | `ISO 8601 datetime or interval` | Timing | Perm | CRF | 操作结束日期时间（ISO 8601）。 [IG 第 126 页](../../SDTMIG_v3.4.pdf#page=126) |
| 34 | `PRSTDY` | Study Day of Start of Procedure | **Num** | — | Timing | Perm | Derived | `PRSTDTC` 相对 `DM.RFSTDTC` 的研究日（整数，无第 0 天）。 [IG 第 126 页](../../SDTMIG_v3.4.pdf#page=126) |
| 35 | `PRENDY` | Study Day of End of Procedure | **Num** | — | Timing | Perm | Derived | `PRENDTC` 相对 `DM.RFSTDTC` 的研究日（整数，无第 0 天）。 [IG 第 126 页](../../SDTMIG_v3.4.pdf#page=126) |
| 36 | `PRDUR` | Duration of Procedure | Char | `ISO 8601 duration` | Timing | Perm | CRF | CRF 直接收集的持续时间；不得由起止日期推算。 [IG 第 126 页](../../SDTMIG_v3.4.pdf#page=126) |
| 37 | `PRTPT` | Planned Time Point Name | Char | — | Timing | Perm | Assigned / CRF | 计划时间点描述。 [IG 第 126 页](../../SDTMIG_v3.4.pdf#page=126) |
| 38 | `PRTPTNUM` | Planned Time Point Number | **Num** | — | Timing | Perm | Assigned / CRF | `PRTPT` 数值版本，用于排序。 [IG 第 126 页](../../SDTMIG_v3.4.pdf#page=126) |
| 39 | `PRELTM` | Planned Elapsed Time from Time Point Ref | Char | `ISO 8601 duration` | Timing | Perm | Assigned / CRF | 相对参照点（`PRTPTREF`）的计划经过时间。 [IG 第 126 页](../../SDTMIG_v3.4.pdf#page=126) |
| 40 | `PRTPTREF` | Time Point Reference | Char | — | Timing | Perm | Assigned / CRF | 参照点描述。 [IG 第 126 页](../../SDTMIG_v3.4.pdf#page=126) |
| 41 | `PRRFTDTC` | Date/Time of Reference Time Point | Char | `ISO 8601 datetime or interval` | Timing | Perm | CRF / Derived | `PRTPTREF` 的具体日期时间（*注：PDF p.126 原文误印 `PRTRTREF`*）。 [IG 第 126 页](../../SDTMIG_v3.4.pdf#page=126) |
| 42 | `PRSTRTPT` | Start Relative to Reference Time Point | Char | `(STENRF)` | Timing | Perm | CRF / Derived | 开始相对 `PRSTTPT` 的前后关系；见 §4.4.7。 [IG 第 126 页](../../SDTMIG_v3.4.pdf#page=126) |
| 43 | `PRSTTPT` | Start Reference Time Point | Char | — | Timing | Perm | CRF / Assigned | `PRSTRTPT` 指向的参照时点或 ISO 日期。 [IG 第 126 页](../../SDTMIG_v3.4.pdf#page=126) |
| 44 | `PRENRTPT` | End Relative to Reference Time Point | Char | `(STENRF)` | Timing | Perm | CRF / Derived | 结束相对 `PRENTPT` 的前后关系；见 §4.4.7。 [IG 第 126 页](../../SDTMIG_v3.4.pdf#page=126) |
| 45 | `PRENTPT` | End Reference Time Point | Char | — | Timing | Perm | CRF / Assigned | `PRENRTPT` 指向的参照时点或 ISO 日期。 [IG 第 126 页](../../SDTMIG_v3.4.pdf#page=126) |

> **IG 原文表注说明**：¹ `(PROCEDUR)` 为 v3.4 新增绑定的操作标准代码表；`*` 表示可能受控术语约束。

---

## 4. 固定受控术语（CT）摘要与 `SUPPPR` 常用 `QNAM`

### 4.1 `PR` 核心代码表速查

通用 `(NY)`/`(ND)`/`(EPOCH)`/`(STENRF)` 见 [[CT_通用_基础受控术语]]；大体积 `(UNIT)`/`(FRM)`/`(FREQ)`/`(ROUTE)` 见配套 [[CT_干预类_给药途径频次剂型]]。

| 代码表 | 对应变量 | 要点与避坑提示 |
|---|---|---|
| `PROCEDUR` | `PRDECOD` | **v3.4 新增绑定**（Appendix E 6.1.5）！通常为 `Extensible=Yes` 或可改用外部词典（如 SNOMED/CPT/ICD-10-PCS/MedDRA 手术项）；若用外部词典必须在 Define-XML `ExternalCodeList` 声明词典名与版本。 |
| `UNIT` (`C71620`) | `PRDOSU` | 放疗常用 `Gy`、`cGy`（注意区分大小写）。 |
| `LOC` / `LAT` / `DIR` / `PORTOT` | `PRLOC` / `PRLAT` / `PRDIR` / `PRPORTOT` | 四维解剖部位描述（如 `BREAST` + `RIGHT`；`BONE`、`PROSTATE`），严禁单格塞多个部位。 |
| `NY` (`C66742`) | `PRPRESP`、`PROCCUR` | `PRPRESP` 仅 `"Y"`/空；`PROCCUR` 仅 `"Y"`/`"N"`/空。 |

### 4.2 `SUPPPR` 标准 `QNAM`：`PRREAS`（含 >200 字符拆分示例）

IG Assumption 3 明确：**非医学指征的操作原因**（如“拍 X 光以确认是否存在骨折”）不得填 `PRINDC`，应放 `SUPPPR.PRREAS`（见 Appendix C1）。IG Section 4.5.3.2 Example 3（PDF p.56）还演示了 `PRREAS` 超过 200 字符时的标准拆分方式：

> 下例保留旧写法 `QORIG=CRF`。配合 Define-XML 2.1 时，这些直接采集的值用 `Collected`。

| RDOMAIN | USUBJID | IDVAR | IDVARVAL | QNAM | QLABEL | QVAL | QORIG |
|---|---|---|---|---|---|---|---|
| PR | 99-123 | PRSEQ | 4 | `PRREAS` | Reason | 前 ~200 字符（在词边界断开） | CRF |
| PR | 99-123 | PRSEQ | 4 | `PRREAS1` | Reason | 剩余字符 | CRF |

> **v3.4 勘误提醒**（Appendix E p.454）：v3.3 中该 `supppr.xpt` 示例的 `IDVARVAL` 曾印错，v3.4 已修正对齐 `PRSEQ = 4`。

---

## 5. IG 3.4 官方 4 条 Assumptions 逐条精讲（PDF p.127）

| 编号 | 主题 | 官方规则核心内容与 Spec 落地要求 |
|---|---|---|
| **1** | 范围与结果分域 | 列举 5 大类程序（筛查/内镜/诊断检查/治疗操作/手术）。无论生理效应肉眼可见还是显微镜级，所有收集到的操作都进 PR。**操作得到的测量结果进相应 Findings 域**（如活检进 PR、病理发现进 MI），是否建 `RELREC` 取决于是否显式或隐式收集了关系。 |
| **2** | **`PR` 与 Findings `--METHOD` 的边界** | 当检查方法（超声、MRI、X 光）与 PR 重叠时：<br>• 若收集了**时间（起止/时长）**或 **`PROCCUR`、`PRSTAT`、`PRREASND`** → **应建 `PR` 记录**；<br>• 若**只收集了检查结果** → Findings 的 `--METHOD` 可能已足够，关联 `PR` 可选；<br>• 是否同时表达二者由申办方决定。 |
| **3** | **`PRINDC` vs `SUPPPR.PRREAS`** | `PRINDC` 只装**医学指征**（让治疗/操作变得可取的医学状况）。非医学指征原因（如排查骨折而拍 X 光）应存入 **`SUPPPR.PRREAS`**（Appendix C1）。 |
| **4** | 可借用与不常用变量 | 可添加任意 Identifier、Timing 或 Interventions 通用观察类 Qualifier，一般**不使用**：`--MOOD`、`--LOT`。 |

> [!warning] IG 3.4 原文 2 处细节/勘误提醒
> 1. **`PRRFTDTC` CDISC Notes（p.126）**：原文误印 `"defined by PRTRTREF"`，正确变量名是 **`PRTPTREF`**。
> 2. **`PRDOSU` Notes（p.125）**：原文提到 `PRDOSE, PRDOSTOT, or PRDOSTXT`，但标准 45 变量表未列 `PRDOSTOT`（如需每日总剂量可按 Assumption 4 借用）。

---

## 6. 核心难点深度剖析

### 6.1 `PRTRT` 为什么在官方案例里是混合大小写（Mixed Case）？

v3.4 Appendix E 6.1.5 特别强调：*“More explanations were provided in examples to explain why values in PRTRT are in mixed case.”*

在 IG Section 4.2.4（Text Case in Submitted Data）下：
- 短编码/受控术语一般要求全大写（`UPPERCASE`）。
- 但在 **Example 1**（`Wisdom Teeth Extraction`、`Reset Broken Arm`）和 **Example 3**（`External beam radiation therapy`、`Brachytherapy`、`Radiotherapy`）中，申办方选择**将 CRF 原始逐字文本 `PRTRT` 视为长文本（long text）而保留混合大小写**。
- **工程建议**：同一研究内保持一致策略！若项目规则要求全大写，则全表统一大写；若保留源数据混合大小写，必须在 **cSDRG / Define-XML** 中引用 Section 4.2.4 说明。

### 6.2 放疗等“剂量型操作”的建模口径

大多数操作不填剂量，放疗是典型例外（`PRDOSE = 70`、`PRDOSU = "Gy"`、`PRLOC = "BREAST"`、`PRLAT = "RIGHT"`）：
- **整疗程一行**（总剂量）：如 Example 3 Row 1（`2011-06-01` ~ `2011-06-25`，`70 Gy`）。
- **分次一行**（单次剂量）：若 CRF 按每次放疗收集且有剂量调整，可按次分行。
- 必须在 **Define-XML** 中明确 `PRDOSE` 是总剂量还是分次剂量；**不同靶区/部位必须分行**，严禁把 `"BREAST 70 Gy; BONE 30 Gy"` 塞进一行。

---

## 7. IG 3.4 官方 3 个 Examples 完整精编

### Example 1：操作日志 CRF（混合大小写长文本）〔IG p.127–128〕

背景：受试者 `XYZ789-002` 有 5 条操作记录；申办方将 `PRTRT` 视为长文本保留混合大小写（见 IG §4.2.4）。

**`pr.xpt`**

| Row | STUDYID | DOMAIN | USUBJID | PRSEQ | PRTRT | PRSTDTC | PRENDTC |
|---:|---|---|---|---:|---|---|---|
| 1 | XYZ | PR | XYZ789-002 | 1 | Wisdom Teeth Extraction | 2010-06-08 | 2010-06-08 |
| 2 | XYZ | PR | XYZ789-002 | 2 | Reset Broken Arm | 2010-08-06 | 2010-08-06 |
| 3 | XYZ | PR | XYZ789-002 | 3 | Prostate Examination | 2010-12-12 | 2010-12-12 |
| 4 | XYZ | PR | XYZ789-002 | 4 | Endoscopy | 2010-12-12 | 2010-12-12 |
| 5 | XYZ | PR | XYZ789-002 | 5 | Heart Transplant | 2011-08-29 | 2011-08-29 |

### Example 2：24 小时动态心电图 `PR + EG + RELREC` 三表联表〔IG p.128〕

背景：Holter 监测**操作本身**放 `PR`；测出的最小/最大/平均心率放 `EG`；第 128 页原例中两者通过 `--LNKID` 在 `RELREC` 建立**数据集级一对多关系**（`USUBJID` 与 `IDVARVAL` 留空！）。

**`pr.xpt`**

| Row | STUDYID | DOMAIN | USUBJID | PRSEQ | PRLNKID | PRTRT | PRDECOD | PRPRESP | PROCCUR | PRSTDTC | PRENDTC |
|---:|---|---|---|---:|---|---|---|---|---|---|---|
| 1 | ABC123 | PR | ABC123-001 | 1 | 20110101_20110102 | 24-HOUR HOLTER MONITOR | HOLTER CONTINUOUS ECG RECORDING | Y | Y | 2011-01-01T08:00 | 2011-01-02T09:45 |

**`eg.xpt`**

| Row | STUDYID | DOMAIN | USUBJID | EGSEQ | EGLNKID | EGTESTCD | EGTEST | EGORRES | EGORRESU | EGMETHOD | EGDTC | EGENDTC |
|---:|---|---|---|---:|---|---|---|---|---|---|---|---|
| 1 | ABC123 | EG | ABC123-001 | 1 | 20110101_20110102 | EGHRMIN | ECG Minimum Heart Rate | 70 | beats/min | HOLTER CONTINUOUS ECG RECORDING | 2011-01-01T08:00 | 2011-01-02T09:45 |
| 2 | ABC123 | EG | ABC123-001 | 2 | 20110101_20110102 | EGHRMAX | ECG Maximum Heart Rate | 100 | beats/min | HOLTER CONTINUOUS ECG RECORDING | 2011-01-01T08:00 | 2011-01-02T09:45 |
| 3 | ABC123 | EG | ABC123-001 | 3 | 20110101_20110102 | EGHRMEAN | ECG Mean Heart Rate | 75 | beats/min | HOLTER CONTINUOUS ECG RECORDING | 2011-01-01T08:00 | 2011-01-02T09:45 |

**`relrec.xpt`**（数据集级 ONE-to-MANY 关联）

| Row | STUDYID | RDOMAIN | USUBJID | IDVAR | IDVARVAL | RELTYPE | RELID |
|---:|---|---|---|---|---|---|---|
| 1 | ABC123 | PR | | PRLNKID | | ONE | 1 |
| 2 | ABC123 | EG | | EGLNKID | | MANY | 1 |

> **原例与新建关系**　上表保留原例的 `EGLNKID`。若一次操作对应多条 EG，新建关系可用 `PRLNKID`（ONE）与 `EGLNKGRP`（MANY）。 使用 `--LNKID` 和 `--LNKGRP` 时，按[CDISC 第 1.5 节勘误](https://www.cdisc.org/standards/foundational/sdtmig/sdtmig-v3-4)区分单条记录（`ONE`）和记录组（`MANY`）。同步核对两端实际列、键值、`RELREC.IDVAR`、`RELTYPE` 及 Define 元数据。

### Example 3：研究期放疗（剂量、单位、部位与偏侧性）〔IG p.128〕

**`pr.xpt`**（同 Ex1，`PRTRT` 保留混合大小写）

| Row | STUDYID | DOMAIN | USUBJID | PRSEQ | PRTRT | PRDOSE | PRDOSU | PRLOC | PRLAT | PRSTDTC | PRENDTC |
|---:|---|---|---|---:|---|---:|---|---|---|---|---|
| 1 | ABC123 | PR | ABC123-1001 | 1 | External beam radiation therapy | 70 | Gy | BREAST | RIGHT | 2011-06-01 | 2011-06-25 |
| 2 | ABC123 | PR | ABC123-2002 | 1 | Brachytherapy | 25 | Gy | PROSTATE | | 2011-07-15 | 2011-07-15 |
| 3 | ABC123 | PR | ABC123-3003 | 1 | Radiotherapy | 300 | cGy | BONE | | 2011-08-19 | 2011-08-22 |

---

## 8. Spec 撰写要点

### 8.1 编写 PR Spec 的必检清单

| Spec 工作表 | 必检项 |
|---|---|
| **`Datasets`** | Dataset=`PR`、Label=`Procedures`、Class=`INTERVENTIONS`、Keys=`STUDYID, USUBJID, PRTRT, PRSTDTC`、Repeating=`Yes`。 |
| **`Variables`** | 严格按 45 列官方物理顺序排列；**确认包含 `PRSTDTC`（唯一 Exp）**；**`PRDOSFRQ`/`PRDOSRGM`/`PRROUTE` Role 均为 `Record Qualifier`**（`PRROUTE` 已按 SDTMIG v3.4 官方勘误由原表 `Variable Qualifier` 更正，仍建议跑锁定 P21 核实）；**`PRDECOD` 绑定 `(PROCEDUR)` 或配置外部词典**。 |
| **`Methods`** | 写明 **PR vs AG/MH/AE/Findings `--METHOD` 分域规则**、**`PRTRT` 大小写策略**（全大写或长文本混合）、**`PRINDC` vs `SUPPPR.PRREAS` 分工**、放疗总剂量 vs 分次剂量口径、`PRSTDY`/`PRENDY` 计算、`PRLNKID` 生成逻辑。 |
| **`CodeLists`** | 绑定 **`(PROCEDUR)`**、`(NY)`、`(UNIT)`、`(FRM)`、`(FREQ)`、`(ROUTE)`、`(LOC)`、`(LAT)`、`(DIR)`、`(PORTOT)`、`(EPOCH)`、`(STENRF)`。 |

---

## 9. 与其他域的跨表一致性勾稽矩阵

| 关联域 | 关键勾稽规则（QC 必查） |
|---|---|
| [[DM_人口学]] | `PR.USUBJID ⊆ DM.USUBJID`；`PRSTDY`/`PRENDY` 与 `DM.RFSTDTC` 对齐（无第 0 天）。 |
| [[AG_操作剂]] | 检查中施用的制剂（造影剂/麻醉剂/支扩剂）在 **AG**，操作本身在 **PR**；核查双方 `--LNKID`/`RELREC` 及时间戳吻合。 |
| [[EG_心电图检查]] / [[MI_显微镜发现]] / Findings | 按实际基数核查操作与结果。一条 PR 关联多条 EG 时可用 `PRLNKID` 对 `EGLNKGRP`。每组结果应能找到对应操作，并核查是否存在孤立记录。 |
| [[AE_不良事件]] | 因 AE 实施的治疗性手术/操作，核查 `PR` 与 `AE` 起止时间合理性（必要时用 `RELREC` 关联）。 |
| [[MH_病史]] | 核查入组前既往手术是否同时重复录入 `MH` 和 `PR`（须全研究口径统一）。 |
| [[HO_医疗接触]] | 手术引起的住院/接触事件进 `HO`，避免把“住院”写成 `PR`。 |
| [[SUPP_补充限定]] / [[RELREC_记录关系]] | `SUPPPR` 的 `RDOMAIN='PR'`、`IDVAR='PRSEQ'`；非医学原因存 `PRREAS`（超 200 字符按 `PRREAS`/`PRREAS1` 拆分）。 |

---

## 10. 常见错误清单 + Pinnacle 21 核查对照与 cSDRG 模板

### 10.1 高频错误快速自查表

| 类别 | 典型错误 | 正确做法 |
|---|---|---|
| **分域** | 把心率/病理所见写进 PR；把造影剂/麻醉剂写进 PR | 结果进 Findings（`EG`/`MI`），制剂进 [[AG_操作剂]] |
| **主题/部位** | `PRTRT="RIGHT BREAST RADIOTHERAPY 70 GY"` | 拆分：`PRTRT="Radiotherapy"`、`PRDOSE=70`、`PRDOSU="Gy"`、`PRLOC="BREAST"`、`PRLAT="RIGHT"` |
| **指征** | 把非医学原因“排查是否骨折”放 `PRINDC` | 放 `SUPPPR.PRREAS`（Assumption 3） |
| **多部位** | `PRLOC="LIVER; LUNG"` | 单值拆行，不要在一格堆砌 |
| **编码** | v3.4 未关注 `PRDECOD` 绑定的 `(PROCEDUR)` 或用外部词典漏配 Define | 使用 `(PROCEDUR)` 或在 Define-XML `ExternalCodeList` 声明词典及版本 |
| **角色** | v3.3 习惯将 `PRDOSFRQ`/`PRDOSRGM` 标为 `Variable Qualifier` | v3.4 必须标为 **`Record Qualifier`** |
| **时间** | 漏建 `PRSTDTC`（唯一 Exp）；`PRENDTC < PRSTDTC` | 保留 `PRSTDTC` 列并确保起止逻辑正确 |
| **关联** | `RELREC` 写数据集级关系却填了具体 `USUBJID`/`IDVARVAL` | 见 Ex2：数据集级关系 `USUBJID` 与 `IDVARVAL` 均留空 |

### 10.2 高频 Pinnacle 21（SDTMIG 3.4）核查提示与 cSDRG 说明模板

| 检查点（编号与级别以目标 P21 规则库为准） | 常见触发原因 | 是真错吗？ / 处理与 cSDRG 话术 |
|---|---|---|
| 缺少 Req `PRTRT` 或 Exp `PRSTDTC` | 必填为空或未建 `PRSTDTC` 列 | **真错，必改**。 |
| `CT2002`（可扩展码表术语检查：`PRDECOD` 不在 `(PROCEDUR)` 中；具体规则号与级别以目标 P21 规则库为准） | 改用外部词典但未在 Define 正确挂接 `ExternalCodeList` | 若用 `(PROCEDUR)` 拼错：**真错，必改**。若用外部词典：在 Define-XML 声明词典名与版本，并在 cSDRG 说明。 |
| 变量元数据检查点（`PRDOSFRQ`/`PRDOSRGM` Role 与 IG 3.4 不符；具体规则号以目标 P21 规则库为准） | 误标 `Variable Qualifier` | **真错，必改**。v3.4 为 **`Record Qualifier`**。 |
| `PRENDTC` 早于 `PRSTDTC` | 录入错误 | **真错，必改**。 |
| `PRDOSE` 与 `PRDOSTXT` 同时非空 | 互斥冲突 | **真错，必改**。 |
| `PRTRT` 大小写不一致提醒 | 长文本保留混合大小写 | 若刻意按 §4.2.4 保留原始长文本大小写：**可解释提示**，在 cSDRG 注明依据 Section 4.2.4。 |

---

## 11. SDTMIG v3.4 vs v3.3 完整差异清单（含 Appendix E 6.1.5 p.455）

| 变更项 | SDTMIG v3.3 | SDTMIG v3.4 | Spec 升级动作 |
|---|---|---|---|
| **变量总数** | 45 个 | 45 个（无增删） | 维持 45 列结构 |
| **`PRDECOD` 代码表绑定** | 仅标 `*` / 外部词典 | **新增绑定 `(PROCEDUR)` 代码表**（Appendix E 6.1.5） | Define-XML 绑 `(PROCEDUR)`，或声明外部词典 |
| **`PRSEQ` CDISC Notes** | 旧版排序表述 | 更新为“确保域内受试者记录唯一，**可为任意有效数字**” | 更新 Spec 注释 |
| **`PRDOSFRQ` / `PRDOSRGM` Role** | `Variable Qualifier` | **`Record Qualifier`**（Appendix E 6.1） | 更新 Variables Spec 与 Define-XML |
| **`PRROUTE` Role** | `Variable Qualifier` | **已按 SDTMIG v3.4 官方勘误由原表 `Variable Qualifier` 更正为 `Record Qualifier`** | 同步 Spec/Define-XML 为 `Record Qualifier`（跑锁定 P21 核实） |
| **`PRTRT` 混合大小写说明** | 说明较简略 | Examples 1 & 3 补充说明长文本混合大小写依据（§4.2.4） | 统一项目大小写策略并在 cSDRG 说明 |
| **ISO 8601 格式描述** | 笼统 `ISO 8601` | 细化为 `ISO 8601 datetime or interval` / `ISO 8601 duration` | 更新 Spec Format 列 |
| **通用勘误** | §4.5.3.2 Ex3 `supppr.xpt` `IDVARVAL` 印错 | 已修正（Appendix E p.454） | 无影响，按正确 `PRSEQ=4` 关联 |

---

## 12. 原文页码速查与进阶自测题

### 12.1 原文页码速查（`SDTMIG_v3.4.pdf`）

| 内容 | PDF 页码 |
|---|---|
| 6.1.5 PR Description / Specification（45 标准变量） | 125–126 |
| PR Assumptions 1–4（程序分类、`--METHOD`、`PRREAS`、不常用变量） | 127 |
| PR Example 1（操作日志混合大小写） | 127–128 |
| PR Example 2（24h Holter `PR + EG + RELREC` 三表联表） | 128 |
| PR Example 3（放疗剂量/单位/部位/偏侧性） | 128 |
| 联动参考：4.2.4 大小写 / 4.5.3.2 Ex3 `SUPPPR.PRREAS` / Appendix E 6.1.5 | 27 / 56 / 455 |

### 12.2 进阶自测题（7 题，点击展开答案）

> [!question]- 题 1：SDTMIG v3.4 给 `PRDECOD` 新增绑定了哪个官方代码表？如果申办方改用外部词典编码该如何合规申报？
> 新增绑定 **`(PROCEDUR)`** 代码表（Appendix E 6.1.5）。若不使用 `(PROCEDUR)` 而改用外部词典，必须在 **Define-XML 的 `ExternalCodeList`** 元素中提供词典名称与版本号。

> [!question]- 题 2：受试者做 CT 增强扫描时注射了碘造影剂，扫描报告提示“右肺上叶结节”。这三条信息分别放哪个域？
> ① **CT 增强扫描操作本身** → **`PR`**；② **碘造影剂** → **[[AG_操作剂]]**；③ **“右肺上叶结节”检查结果** → 相应 Findings 域（如 [[RE_呼吸系统发现]] 或肿瘤域）。

> [!question]- 题 3：为“排查是否存在骨折”而拍摄 X 光，“排查骨折”应该填在 `PRINDC` 还是 `SUPPPR.PRREAS`？为什么？
> **填在 `SUPPPR.PRREAS`**。Assumption 3 规定 `PRINDC` 只装**医学指征**（让治疗/操作变得可取的医学状况）；排查性/非医学指征原因放 `SUPPPR.PRREAS`（超 200 字符按 `PRREAS`/`PRREAS1` 拆分）。

> [!question]- 题 4：`PR` 标准 45 个变量中唯一一个 `Exp` 变量是谁？
> **`PRSTDTC`**（`Start Date/Time of Procedure`）。

> [!question]- 题 5：`PRSTAT` 和 `PRREASND` 在 `PR` 标准规范表里吗？能不能使用？
> 标准 45 变量表里**没有**这两个变量；但 **PR Assumption 2** 原文明确提及它们，因此需要表达“预指定操作问题未作答（`NOT DONE`）”及其原因时，**允许从 Interventions 通用类按需借用**。

> [!question]- 题 6：为什么在 IG v3.4 的 `PR` Example 1 和 Example 3 中，`PRTRT` 是混合大小写（如 `Wisdom Teeth Extraction`、`External beam radiation therapy`）？
> 申办方将 CRF 的原始逐字操作文本视作**长文本（long text）**，依据 **Section 4.2.4**（Text Case in Submitted Data）保留了混合大小写。实际项目中应保持全表策略一致并在 cSDRG 说明。

> [!question]- 题 7：一次 Holter 监测操作对应多条 EG 结果。建立数据集级关系时，`USUBJID`、`IDVARVAL` 和两端的 `IDVAR` 应如何填？
> `USUBJID`、`IDVARVAL` 均留空，两行共用 `RELID`。按第 1.5 节勘误，PR 行用 `PRLNKID` 和 `ONE`，EG 行用 `EGLNKGRP` 和 `MANY`。第 128 页原例 EG 行仍写 `EGLNKID`。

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
- [[AG_操作剂]]
- [[EX_暴露]]
- [[CM_合并用药]]
- [[AE_不良事件]]
- [[MH_病史]]
- [[HO_医疗接触]]
- [[EG_心电图检查]]
- [[MI_显微镜发现]]
- [[RE_呼吸系统发现]]
- [[SUPP_补充限定]]
- [[RELREC_记录关系]]
- [[09_DefineXML与Pinnacle21]]
- [[10_版本差异_v3.3与v3.4]]
