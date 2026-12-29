---
title: AE 不良事件（Adverse Events）
tags:
  - SDTM
  - SDTMIG34
  - 事件类
  - AE
  - Spec参考
category: 事件类域
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
created: 2026-12-06
updated: 2026-12-20
related:
  - "[[00_SDTM教程总索引]]"
  - "[[CT_事件类_AE与DS受控术语]]"
  - "[[DS_处置]]"
  - "[[DM_人口学]]"
  - "[[DD_死亡详情]]"
  - "[[MH_病史]]"
  - "[[CE_临床事件]]"
  - "[[HO_医疗接触]]"
  - "[[DV_方案偏离]]"
  - "[[CM_合并用药]]"
  - "[[EX_暴露]]"
  - "[[PR_操作与程序]]"
  - "[[LB_实验室检查]]"
  - "[[DI_器械标识]]"
  - "[[FA_发现类About总论]]"
  - "[[SUPP_补充限定]]"
  - "[[RELREC_记录关系]]"
---

# AE 不良事件（Adverse Events）

> 域规范表 [IG 第 134 页](../../SDTMIG_v3.4.pdf#page=134) 至 [IG 第 137 页](../../SDTMIG_v3.4.pdf#page=137) · [来源索引](../../SDTMIG_v3.4_来源索引.md) · [变量与数据集出处](../../SDTMIG_v3.4_来源文件/变量逐行出处.md) · [规则及行号](../../SDTMIG_v3.4_来源文件/校验规则出处.md)
> 页码对应 IG 原表。中文释义、来源候选项、长度和项目示例包含教学补充。

> [!summary] 定位：写 AE Spec 的单点参考手册（无需再翻 IG 3.4）
> - AE 记录“受试者接受药物/器械后发生的、不一定是治疗引起的任何不良医学事件”，是安全性分析地基，也是监管审阅者最先打开的域。
> - 本文档完整收录 **SDTMIG v3.4 Section 6.2.1（PDF 第 133–142 页）** 及 **Appendix E（p.455）** 的全部元数据、**60 个标准变量逐字规范**（含完整 MedDRA 12 个层级成对变量 + **v3.4 新增 7 个器械/干预变量**）、**12 条 Assumptions**（删除旧 2e、新增 Assumption 6）、**6 个官方 Examples**（含新增 Ex5–6）、**Spec 要点与 P21 核查对照**。
> - 完整官方受控术语表见配套文档：[[CT_事件类_AE与DS受控术语]]（含 `AESEV` `C66769`、`OUT` `C66768`、`ACN` `C66767`、`DEACNDEV` `C111110`、`NY` `C66742` 子集等）。
> - Excel 可直接复制粘贴的 Spec 模板：[AE_Variables_IG34.csv](../11_Spec模板库/AE_Variables_IG34.csv)（60 标准变量 + 3 常见借用/额外变量）｜ [AE_DS_CodeLists_IG34.csv](../11_Spec模板库/AE_DS_CodeLists_IG34.csv)。

分类：事件类域 ｜ 总索引：[[00_SDTM教程总索引]] ｜ 配套码表：[[CT_事件类_AE与DS受控术语]] ｜ 相关：[[DS_处置]]、[[DM_人口学]]、[[MH_病史]]、[[CE_临床事件]]、[[DI_器械标识]]、[[SUPP_补充限定]]、[[RELREC_记录关系]]

---

## 1. AE 定位与边界（放什么 / 不放什么）

AE（Adverse Events，不良事件）回答四个核心临床安全问题：
1. **发生了什么**：`AETERM`（报告原文）、`AEDECOD`（MedDRA PT）及完整 MedDRA 词典层级。
2. **有多重**：`AESEV`（轻/中/重度）或 `AETOXGR`（如 CTCAE 毒性分级）。
3. **是否为 SAE**　分开记录 AESER 和具体严重性判定依据。AEUNANT 表示非预期器械不良效应，不能当作 ICH E2A 六项严重性判定标志之一。见 [IG 第 136 页](../../SDTMIG_v3.4.pdf#page=136)。
4. **因果关系、处理措施与结局**：`AEREL` / `AERLDEV` / `AERLPRC` / `AERLPRT`、`AEACN` / `AEACNDEV` / `AEACNOTH`、`AEOUT`、`AESTDTC` / `AEENDTC`。

| ✅ 放 AE | ❌ 不放 AE（应放哪里） |
|---|---|
| 签署知情后发生的新发不良医学事件或既往疾病加重（按方案要求收集） | 入组前已存在且未加重的既往病史 → [[MH_病史]] |
| 方案要求收集并经监管沟通确认的“治疗前事件”（Pre-treatment AE） | 知情、随机、完成、退出、失访、死亡等研究流程处置 → [[DS_处置]] |
| 疫苗/临床试验中征集性（预先列出）且**实际发生**的 AE（`AEPRESP = Y`） | 方案偏离本身（如超窗、错发药） → [[DV_方案偏离]] |
| 器械相关不良事件（v3.4 配合 `SPDEVID` 等 7 变量表达） | 住院、急诊、门诊这类医疗接触本身 → [[HO_医疗接触]] |
| 研究者判定具有临床意义且构成 AE 的化验/生命体征异常（另建事件记录） | 方案规定不作为 AE 报告的疾病症状/疗效终点事件 → [[CE_临床事件]] |
| | 实验室检查原始数值 → [[LB_实验室检查]] |
| | 预先列出但**未发生**的事件（或“无 AE”占位） → [[FA_发现类About总论]]（**AE 严禁提交未发生记录**） |
| | 死亡原因、尸检等死亡详情 → [[DD_死亡详情]] |

> [!danger] AE 禁止使用 `--OCCUR`、`--STAT`、`--REASND`（Assumption 10）
> 在 SDTM Events 类通用观察模型的所有限定词中，**只有 `--OCCUR`、`--STAT`、`--REASND` 三个变量被明确禁止用于 AE 域**！
> 原因是：AE 数据集**只包含实际发生的不良事件**。如果受试者报告“无不良事件”，绝不能在 AE 中建一条 `AETERM = "NONE"` 的记录；征集性事件“未发生/未做”的回答必须放到 [[FA_发现类About总论]]（`FA`）中。

**关于 TEAE（Treatment-Emergent Adverse Event）与 `AETRTEM`**：
- `TEAE`（治疗中出现的不良事件）是**分析阶段概念**，**不是 SDTM 标准变量**，严禁在 AE 主表中自造 `AETEAE` 或 `AETRTEM` 列。
> [!example] 项目演练 · 以下数值与处理条件仅用于本例
> 在 ADaM 中按分析计划派生 `ADAE.TRTEMFL`。FDA 2508.1 还会对缺少 SUPPAE 的提交提示 SD1321。示例按预定窗口把首次给药至参与结束期间新发的事件标为 `AETRTEM=Y`，用 `IDVAR=AESEQ` 和对应序号关联 AE，`QORIG=Derived`。本例没有给药前事件恶化或部分日期。真实项目需另行规定这些情形，核对接收方要求，并在 Define 和 cSDRG 交代与分析标志的关系。

---

## 2. 数据集级元数据与物理结构（Datasets Spec 直接抄）

### 2.1 `Datasets` 表标准元数据

| 元数据属性 | 标准取值 | 备注 |
|---|---|---|
| Dataset Name | `AE` | 域缩写大写 |
| Filename | `ae.xpt` | SAS Transport V5 文件名小写 |
| Dataset Label | `Adverse Events` | ≤40 字符 |
| Class | `EVENTS` | 事件类域 |
| Structure | `One record per adverse event per subject` | 每个受试者的每个不良事件一行（“事件边界”由申办方定义） |
| Purpose | `Tabulation` | 制表数据集 |
| Repeating | `Yes` | 同一受试者可有多条 |
| IsReferenceData | `No` | 受试者级数据 |
| Primary Keys | `STUDYID`, `USUBJID`, `AEDECOD`, `AESTDTC` | 取自 IG 3.4 `ALL_Datasets` 结构 Key；行唯一性另由 `AESEQ` 保证 |
| 排序建议 | `USUBJID`, `AESEQ` | |
| 配套数据集 | `SUPPAE`（`suppae.xpt`） | 如 `AESOSP` 等补充信息；有则交、无则不交 |
| 标准变量总数 | **60 个** | **Req 6 / Exp 16 / Perm 38**；**Char 50 / Num 10** |

> [!important] 勘误提醒：`AESER` 的 Core 是 `Exp`，不是 `Req`！
> AE 只有 **6 个 `Req` 变量**：`STUDYID`、`DOMAIN`、`USUBJID`、`AESEQ`、`AETERM`、`AEDECOD`。`AESER` 虽然极其关键，但在 IG 3.4 规范表中 Core 为 **`Exp`**（见 PDF p.135）。

### 2.2 允许追加的常见变量（来自 IG 示例与 Assumption 5b / 9）

除 60 个标准变量外，IG 3.4 在 Assumption 与官方 Examples 中示范了以下常见追加变量（均标 `Additional`）：

| 变量名 | 官方 Variable Label | Type | Role | 来源依据 | 精确插入位置 |
|---|---|---|---|---|---|
| `AELAT` | `Laterality` | Char | Variable Qualifier | IG 3.4 **Example 5**（p.142）借用模型侧向性限定词（如 `LEFT`/`RIGHT`） | `AELOC` 之后、`AESEV` 之前 |
| `AEDTC` | `Date/Time of Collection` | Char | Timing | **Assumption 5b** & **Example 3**（p.138, 141） | `EPOCH` 之后、`AESTDTC` 之前 |
| `AEDY` | `Study Day of Collection` | Num | Timing | **Example 3**（p.141） | `AEENDTC` 之后、`AESTDY` 之前 |

> 另外，Assumption 9 允许按需添加任意额外 Identifier 变量（如其他跨表关联 ID）。所有非标变量严禁直接加进 `ae.xpt`，一律放 `SUPPAE`。

---

## 3. 60 个标准变量全量规范表（Variables Spec 直接抄）

### 3.1 功能分组速记导航（5 组共 60 个）

| 分组 | 包含变量 | 数量 |
|---|---|---:|
| ① 标识类（Identifier） | `STUDYID`、`DOMAIN`、`USUBJID`、**`SPDEVID`★**、`AESEQ`、`AEGRPID`、`AEREFID`、`AESPID` | 8 |
| ② 主题与 MedDRA 编码（Topic / Coding） | `AETERM`、`AEMODIFY`、`AELLT`、`AELLTCD`、`AEDECOD`、`AEPTCD`、`AEHLT`、`AEHLTCD`、`AEHLGT`、`AEHLGTCD` | 10 |
| ③ 分组与征集（Grouping / Prespecified） | `AECAT`、`AESCAT`、`AEPRESP` | 3 |
| ④ 记录限定与 SOC（Record Qualifier） | `AEBODSYS`、`AEBDSYCD`、`AESOC`、`AESOCCD`、`AELOC`、`AESEV`、`AESER`、`AEACN`、`AEACNOTH`、**`AEACNDEV`★**、`AEREL`、**`AERLDEV`★**、`AERELNST`、`AEPATT`、`AEOUT`、`AESCAN`、`AESCONG`、`AESDISAB`、`AESDTH`、`AESHOSP`、`AESLIFE`、`AESOD`、`AESMIE`、**`AESINTV`★**、**`AEUNANT`★**、**`AERLPRT`★**、**`AERLPRC`★**、`AECONTRT`、`AETOXGR` | 29 |
| ⑤ 时间类（Timing） | `TAETORD`、`EPOCH`、`AESTDTC`、`AEENDTC`、`AESTDY`、`AEENDY`、`AEDUR`、`AEENRF`、`AEENRTPT`、`AEENTPT` | 10 |

> 标 **★** 者为 **SDTMIG v3.4 新增的 7 个器械/干预相关变量**（全部为 `Perm`）。

### 3.2 官方物理顺序 60 变量逐字规范表

> 写 Excel Spec 想整列复制粘贴？直接打开：[AE_Variables_IG34.csv](../11_Spec模板库/AE_Variables_IG34.csv)（UTF-8 with BOM，Windows Excel 双击不乱码）。

| # | Variable Name | 官方 Variable Label | Type | CT / Codelist / Format¹ | Role | Core | 中文释义与 CDISC Notes 精要 |
|---:|---|---|---|---|---|---|---|
| 1 | `STUDYID` | Study Identifier | Char | — | Identifier | **Req** | 研究唯一编号；全库一致。 [IG 第 134 页](../../SDTMIG_v3.4.pdf#page=134) |
| 2 | `DOMAIN` | Domain Abbreviation | Char | `AE` | Identifier | **Req** | 固定填 `"AE"`。 [IG 第 134 页](../../SDTMIG_v3.4.pdf#page=134) |
| 3 | `USUBJID` | Unique Subject Identifier | Char | — | Identifier | **Req** | 全局唯一受试者编号；须存在于 `DM.USUBJID`。 [IG 第 134 页](../../SDTMIG_v3.4.pdf#page=134) |
| 4 | **`SPDEVID`★** | Sponsor Device Identifier | Char | — | Identifier | Perm | **v3.4 新增**。申办方器械标识，关联 [[DI_器械标识]] 中定义的器械；非器械研究可空或省略。 [IG 第 134 页](../../SDTMIG_v3.4.pdf#page=134) |
| 5 | `AESEQ` | Sequence Number | **Num** | — | Identifier | **Req** | 受试者内唯一记录序号，可为任意有效数字。 [IG 第 134 页](../../SDTMIG_v3.4.pdf#page=134) |
| 6 | `AEGRPID` | Group ID | Char | — | Identifier | Perm | 将同一受试者下相关联的多条 AE 记录串为一组（如拆分记录）。 [IG 第 134 页](../../SDTMIG_v3.4.pdf#page=134) |
| 7 | `AEREFID` | Reference ID | Char | — | Identifier | Perm | 内部/外部参考号，如 SAE 报告表序列号。 [IG 第 134 页](../../SDTMIG_v3.4.pdf#page=134) |
| 8 | `AESPID` | Sponsor-Defined Identifier | Char | — | Identifier | Perm | 申办方自定义标识，如 AE CRF 行号。 [IG 第 134 页](../../SDTMIG_v3.4.pdf#page=134) |
| 9 | `AETERM` | Reported Term for the Adverse Event | Char | — | **Topic** | **Req** | 报告术语原文（Verbatim），AE 域 Topic 变量，必填。 [IG 第 134 页](../../SDTMIG_v3.4.pdf#page=134) |
| 10 | `AEMODIFY` | Modified Reported Term | Char | — | Synonym Qualifier | Perm | 如 SOP 允许为便于编码而修改原文，则在此存放修改后文本（非 PT）。 [IG 第 134 页](../../SDTMIG_v3.4.pdf#page=134) |
| 11 | `AELLT` | Lowest Level Term | Char | `MedDRA` | Variable Qualifier | Exp | MedDRA 最低层级术语（LLT）文本；仅限 MedDRA 编码提交。 [IG 第 134 页](../../SDTMIG_v3.4.pdf#page=134) |
| 12 | `AELLTCD` | Lowest Level Term Code | **Num** | `MedDRA` | Variable Qualifier | Exp | LLT 数字代码；仅限 MedDRA 编码提交。 [IG 第 134 页](../../SDTMIG_v3.4.pdf#page=134) |
| 13 | `AEDECOD` | Dictionary-Derived Term | Char | `MedDRA` | Synonym Qualifier | **Req** | 词典编码后的首选术语（PT），必填；Define-XML external codelist 声明词典名称与版本。 [IG 第 134 页](../../SDTMIG_v3.4.pdf#page=134) |
| 14 | `AEPTCD` | Preferred Term Code | **Num** | `MedDRA` | Variable Qualifier | Exp | PT 数字代码；仅限 MedDRA 编码提交。 [IG 第 134 页](../../SDTMIG_v3.4.pdf#page=134) |
| 15 | `AEHLT` | High Level Term | Char | `MedDRA` | Variable Qualifier | Exp | **主 SOC** 下的高位术语（HLT）文本；仅限 MedDRA 编码提交。 [IG 第 134 页](../../SDTMIG_v3.4.pdf#page=134) |
| 16 | `AEHLTCD` | High Level Term Code | **Num** | `MedDRA` | Variable Qualifier | Exp | 主 SOC 下的 HLT 数字代码。 [IG 第 134 页](../../SDTMIG_v3.4.pdf#page=134) |
| 17 | `AEHLGT` | High Level Group Term | Char | `MedDRA` | Variable Qualifier | Exp | **主 SOC** 下的高位组术语（HLGT）文本。 [IG 第 134 页](../../SDTMIG_v3.4.pdf#page=134) |
| 18 | `AEHLGTCD` | High Level Group Term Code | **Num** | `MedDRA` | Variable Qualifier | Exp | 主 SOC 下的 HLGT 数字代码。 [IG 第 134 页](../../SDTMIG_v3.4.pdf#page=134) |
| 19 | `AECAT` | Category for Adverse Event | Char | `*` | Grouping Qualifier | Perm | 预先定义的分类（如 `BLEEDING`、`NEUROPSYCHIATRIC`），勿与词典层级重复。 [IG 第 134 页](../../SDTMIG_v3.4.pdf#page=134) |
| 20 | `AESCAT` | Subcategory for Adverse Event | Char | `*` | Grouping Qualifier | Perm | `AECAT` 的进一步细分（如 `NEUROLOGIC`）。 [IG 第 134 页](../../SDTMIG_v3.4.pdf#page=134) |
| 21 | `AEPRESP` | Pre-Specified Adverse Event | Char | `(NY)` | Variable Qualifier | Perm | 仅取 `"Y"` 或空；`"Y"` 表示 CRF 预先列出（征集性事件）。 [IG 第 134 页](../../SDTMIG_v3.4.pdf#page=134) |
| 22 | `AEBODSYS` | Body System or Organ Class | Char | `*` | Record Qualifier | Exp | 申办方分析/汇总用 SOC（可不同于主 SOC）。注：IG 3.4 规范表 CT 列标 `*`。 [IG 第 134 页](../../SDTMIG_v3.4.pdf#page=134) |
| 23 | `AEBDSYCD` | Body System or Organ Class Code | **Num** | `MedDRA` | Variable Qualifier | Exp | `AEBODSYS` 对应的 SOC 数字代码。 [IG 第 135 页](../../SDTMIG_v3.4.pdf#page=135) |
| 24 | `AESOC` | Primary System Organ Class | Char | `MedDRA` | Variable Qualifier | Exp | MedDRA **主 SOC** 文本；若分析用主 SOC，则与 `AEBODSYS` 相同。 [IG 第 135 页](../../SDTMIG_v3.4.pdf#page=135) |
| 25 | `AESOCCD` | Primary System Organ Class Code | **Num** | `MedDRA` | Variable Qualifier | Exp | MedDRA 主 SOC 数字代码；若分析用主 SOC，则与 `AEBDSYCD` 相同。 [IG 第 135 页](../../SDTMIG_v3.4.pdf#page=135) |
| 26 | `AELOC` | Location of Event | Char | `(LOC)` | Record Qualifier | Perm | 解剖部位（如 `ARM`），关联 `(LOC)` `C74456`。 [IG 第 135 页](../../SDTMIG_v3.4.pdf#page=135) |
| 27 | `AESEV` | Severity/Intensity | Char | `(AESEV)` | Record Qualifier | Perm | 严重程度/强度（`MILD`/`MODERATE`/`SEVERE`，`C66769`）。 [IG 第 135 页](../../SDTMIG_v3.4.pdf#page=135) |
| 28 | `AESER` | Serious Event | Char | `(NY)` | Record Qualifier | Exp | 是否为 SAE，有效值 `Y`/`N`（**Core 为 Exp，非 Req**）。 [IG 第 135 页](../../SDTMIG_v3.4.pdf#page=135) |
| 29 | `AEACN` | Action Taken with Study Treatment | Char | `(ACN)` | Record Qualifier | Exp | 仅记录对**试验治疗**的行动（`C66767`）。 [IG 第 135 页](../../SDTMIG_v3.4.pdf#page=135) |
| 30 | `AEACNOTH` | Other Action Taken | Char | — | Record Qualifier | Perm | 与试验药剂量调整和器械**无关**的其他处理，通常自由文本。 [IG 第 135 页](../../SDTMIG_v3.4.pdf#page=135) |
| 31 | **`AEACNDEV`★** | Action Taken with Device | Char | `(DEACNDEV)` | Record Qualifier | Perm | **v3.4 新增**。对器械（试验用或辅助）采取的行动，关联 `(DEACNDEV)` `C111110`。 [IG 第 135 页](../../SDTMIG_v3.4.pdf#page=135) |
| 32 | `AEREL` | Causality | Char | `*` | Record Qualifier | Exp | 事件与试验治疗因果关系；ICH 无强制 CT，须在 Define-XML 声明词表。 [IG 第 135 页](../../SDTMIG_v3.4.pdf#page=135) |
| 33 | **`AERLDEV`★** | Relationship of Event to Device | Char | `*` | Record Qualifier | Perm | **v3.4 新增**。事件与 `SPDEVID` 器械因果关系（EU 循 MEDDEV 2.7/3；US 无强制 CT）。 [IG 第 135 页](../../SDTMIG_v3.4.pdf#page=135) |
| 34 | `AERELNST` | Relationship to Non-Study Treatment | Char | — | Record Qualifier | Perm | 是否更可能由非试验治疗导致（自由文本）。 [IG 第 135 页](../../SDTMIG_v3.4.pdf#page=135) |
| 35 | `AEPATT` | Pattern of Adverse Event | Char | `*` | Record Qualifier | Perm | 时间模式，如 `INTERMITTENT`、`CONTINUOUS`、`SINGLE EVENT`。 [IG 第 135 页](../../SDTMIG_v3.4.pdf#page=135) |
| 36 | `AEOUT` | Outcome of Adverse Event | Char | `(OUT)` | Record Qualifier | Perm | 事件结局（封闭 `C66768`）。 [IG 第 135 页](../../SDTMIG_v3.4.pdf#page=135) |
| 37 | `AESCAN` | Involves Cancer | Char | `(NY)` | Record Qualifier | Perm | Legacy SAE 标准（非 ICH E2A/E2B）：是否涉及癌症，`Y`/`N`。 [IG 第 135 页](../../SDTMIG_v3.4.pdf#page=135) |
| 38 | `AESCONG` | Congenital Anomaly or Birth Defect | Char | `(NY)` | Record Qualifier | Perm | ICH E2A：先天畸形/出生缺陷，`Y`/`N`。 [IG 第 135 页](../../SDTMIG_v3.4.pdf#page=135) |
| 39 | `AESDISAB` | Persist or Signif Disability/Incapacity | Char | `(NY)` | Record Qualifier | Perm | ICH E2A：持续或显著残疾/功能丧失，`Y`/`N`。 [IG 第 135 页](../../SDTMIG_v3.4.pdf#page=135) |
| 40 | `AESDTH` | Results in Death | Char | `(NY)` | Record Qualifier | Perm | ICH E2A：导致死亡，`Y`/`N`。 [IG 第 135 页](../../SDTMIG_v3.4.pdf#page=135) |
| 41 | `AESHOSP` | Requires or Prolongs Hospitalization | Char | `(NY)` | Record Qualifier | Perm | ICH E2A：需住院或延长住院，`Y`/`N`。 [IG 第 136 页](../../SDTMIG_v3.4.pdf#page=136) |
| 42 | `AESLIFE` | Is Life Threatening | Char | `(NY)` | Record Qualifier | Perm | ICH E2A：危及生命，`Y`/`N`。 [IG 第 136 页](../../SDTMIG_v3.4.pdf#page=136) |
| 43 | `AESOD` | Occurred with Overdose | Char | `(NY)` | Record Qualifier | Perm | Legacy SAE 标准（非 ICH E2A/E2B）：是否伴过量用药，`Y`/`N`。 [IG 第 136 页](../../SDTMIG_v3.4.pdf#page=136) |
| 44 | `AESMIE` | Other Medically Important Serious Event | Char | `(NY)` | Record Qualifier | Perm | ICH E2A：其他医学重要严重事件，`Y`/`N`；详情放 `SUPPAE.AESOSP`。 [IG 第 136 页](../../SDTMIG_v3.4.pdf#page=136) |
| 45 | **`AESINTV`★** | Needs Intervention to Prevent Impairment | Char | `(NY)` | Record Qualifier | Perm | **v3.4 新增**。是否需医学/手术干预以防止永久损害（21 CFR 803.3(w)(3)），`Y`/`N`。 [IG 第 136 页](../../SDTMIG_v3.4.pdf#page=136) |
| 46 | **`AEUNANT`★** | Unanticipated Adverse Device Effect | Char | `(NY)` | Record Qualifier | Perm | **v3.4 新增**。非预期严重器械不良反应 UADE（21 CFR 812.3(s)），**仅限 SAE 且存收集值**。 [IG 第 136 页](../../SDTMIG_v3.4.pdf#page=136) |
| 47 | **`AERLPRT`★** | Rel of AE to Non-Dev-Rel Study Activity | Char | `*` | Record Qualifier | Perm | **v3.4 新增**。事件与**非器械相关**的方案规定研究活动/操作的关系。 [IG 第 136 页](../../SDTMIG_v3.4.pdf#page=136) |
| 48 | **`AERLPRC`★** | Rel of AE to Device-Related Procedure | Char | `*` | Record Qualifier | Perm | **v3.4 新增**。事件与**器械相关操作**（如植入/调整/取出）的关系。 [IG 第 136 页](../../SDTMIG_v3.4.pdf#page=136) |
| 49 | `AECONTRT` | Concomitant or Additional Trtmnt Given | Char | `(NY)` | Record Qualifier | Perm | 是否因该事件给予合并或其他治疗，`Y`/`N`。 [IG 第 136 页](../../SDTMIG_v3.4.pdf#page=136) |
| 50 | `AETOXGR` | Standard Toxicity Grade | Char | `*` | Record Qualifier | Perm | CTCAE 等毒性量表分级；数字量表只存数字（如 `"2"`，非 `"Grade 2"`）。 [IG 第 136 页](../../SDTMIG_v3.4.pdf#page=136) |
| 51 | `TAETORD` | Planned Order of Element within Arm | **Num** | — | Timing | Perm | 事件开始时所在元素在臂内的计划顺序（按 `AESTDTC`）。 [IG 第 136 页](../../SDTMIG_v3.4.pdf#page=136) |
| 52 | `EPOCH` | Epoch | Char | `(EPOCH)` | Timing | Perm | 事件开始所属试验阶段（**按 `AESTDTC`**，关联 `C99079`）。 [IG 第 136 页](../../SDTMIG_v3.4.pdf#page=136) |
| 53 | `AESTDTC` | Start Date/Time of Adverse Event | Char | `ISO 8601 datetime or interval` | Timing | Exp | 开始日期时间（允许部分日期，严禁补全）。 [IG 第 137 页](../../SDTMIG_v3.4.pdf#page=137) |
| 54 | `AEENDTC` | End Date/Time of Adverse Event | Char | `ISO 8601 datetime or interval` | Timing | Exp | 结束日期时间。尚未结束时留空，按实际采集的参照期或参照点记录相对时间。 [IG 第 137 页](../../SDTMIG_v3.4.pdf#page=137) |
| 55 | `AESTDY` | Study Day of Start of Adverse Event | **Num** | — | Timing | Perm | 开始研究日（相对 `DM.RFSTDTC`，无第 0 天）。 [IG 第 137 页](../../SDTMIG_v3.4.pdf#page=137) |
| 56 | `AEENDY` | Study Day of End of Adverse Event | **Num** | — | Timing | Perm | 结束研究日（相对 `DM.RFSTDTC`，无第 0 天）。 [IG 第 137 页](../../SDTMIG_v3.4.pdf#page=137) |
| 57 | `AEDUR` | Duration of Adverse Event | Char | `ISO 8601 duration` | Timing | Perm | 仅在 CRF 直接收集持续时间且非派生时使用（如 `"P1DT2H"`）。 [IG 第 137 页](../../SDTMIG_v3.4.pdf#page=137) |
| 58 | `AEENRF` | End Relative to Reference Period | Char | `(STENRF)` | Timing | Perm | 相对整个研究参考期。已知在参考期前和期间均未结束，才可用 `AFTER`。 [IG 第 137 页](../../SDTMIG_v3.4.pdf#page=137) |
| 59 | `AEENRTPT` | End Relative to Reference Time Point | Char | `(STENRF)` | Timing | Perm | 结束相对 `AEENTPT` 位置（如 `ONGOING`）。 [IG 第 137 页](../../SDTMIG_v3.4.pdf#page=137) |
| 60 | `AEENTPT` | End Reference Time Point | Char | — | Timing | Perm | `AEENRTPT` 所指参考时间点（如 `"2003-12-25"`、`"VISIT 2"`）。 [IG 第 137 页](../../SDTMIG_v3.4.pdf#page=137) |

> ¹ 表中 `*` 表示受控术语/申办方词表；圆括号 `(CODELIST)` 表示直接绑定 CDISC/NCI 官方代码表；`MedDRA` 表示外部医学词典（须在 Define-XML `external codelist` 声明名称与版本）。

---

## 4. 受控术语（CT）与 `SUPPAE` 常用 `QNAM`

### 4.1 绑定代码表摘要（完整官方值见配套文档）

完整提交值、NCI Code 与变量级约束请直接查阅：**[[CT_事件类_AE与DS受控术语]]** 或 CSV [AE_DS_CodeLists_IG34.csv](../11_Spec模板库/AE_DS_CodeLists_IG34.csv)。

| 代码表 | NCI Code | Extensible | 绑定变量 | 高频避坑点 |
|---|---|---|---|---|
| `AESEV` | `C66769` | **No** | `AESEV` | 仅 `MILD`/`MODERATE`/`SEVERE`；勿塞 CTCAE 或误当 SAE |
| `OUT` | `C66768` | **No** | `AEOUT` | `RECOVERED/RESOLVED WITH SEQUELAE` 末词单 `L`；`FATAL` 必对齐 `AESDTH`/`DS`/`DM` |
| `ACN` | `C66767` | **No** | `AEACN` | 含 `DOSE RATE REDUCED`、`DRUG INTERRUPTED`、`DRUG WITHDRAWN`（勿写 `DRUG STOPPED`） |
| `DEACNDEV` | `C111110` | **Yes** | `AEACNDEV` | v3.4 新增；基线项 `CALIBRATION`/`REMOVAL`/`REPROGRAMMING`，扩展须标注 |
| `NY` | `C66742` | **No** | `AESER`、`AES*`、`AEUNANT`、`AECONTRT`、`AEPRESP` | `AEPRESP` 仅限 `Y`/空；其余通常 `Y`/`N`（条件留空） |
| `EPOCH` / `LOC` / `STENRF` | `C99079` / `C74456` / `C66728` | Yes / Yes / No | `EPOCH` / `AELOC` / `AEENRF`, `AEENRTPT` | `AEENRTPT=ONGOING` 需指明 `AEENTPT`。仅知访视时仍持续，不能据此填 `AEENRF=AFTER`。 |

### 4.2 `SUPPAE` 常用 `QNAM` / `QLABEL` 清单

`SUPPAE` 关联键：`RDOMAIN = "AE"`、`USUBJID`、`IDVAR = "AESEQ"`、`IDVARVAL` 取 `AESEQ` 的字符表示。

> 配合 Define-XML 2.1 时，直接采集的数据用 `QORIG=Collected`。CRF 页码或外部数据来源另记。推导和指派的值按实际来源区分。

| `QNAM`（≤8 字符） | `QLABEL`（≤40 字符） | `QVAL` 取值 / 说明 | `QORIG` | 依据与提示 |
|---|---|---|---|---|
| `AESOSP` | `Other Medically Important SAE` | 自由文本（`AESMIE = Y` 的具体说明） | Collected | **IG 3.4 官方标准 `QNAM`**（Assumption 7c & Appendix C1） |
| `AETRTEM` | `Treatment Emergent Flag` | `Y`/`N`（按适用的接收方和项目规则） | Derived / Collected | **非 IG 标准变量**：推荐优先放 ADaM `ADAE.TRTEMFL`；若放 `SUPPAE` 须在 cSDRG 说明 |
| `AEREAS` / 自定义 | 按项目 Define-XML 命名 | 如多段词典补充属性 | Collected / Derived | 严禁自造超过 8 字符的 `QNAM` |

---

## 5. IG 3.4 官方 12 条 Assumptions 逐条精讲（PDF p.137–140）

| 编号 | 主题 | 核心规则与 Spec 落地要求 |
|---|---|---|
| **1** | AE 收录范围（ICH E2A） | 定义沿用 ICH E2A“接受药品后任何不良医学事件，不必有因果关系”。与监管沟通后可扩展/缩小范围（如收集治疗前事件、排除作为疗效终点的事件），须与方案一致；可自由文本或预列术语。 |
| **2a–d** | 术语与编码（**旧 2e 已删**） | • **2a**：`AETERM` 为 Topic、Req 必填原文。<br>• **2b**：`AEMODIFY` Perm，SOP 允许修改原文便于编码时填。<br>• **2c**：`AEDECOD` 为 Req（PT），须在 Define-XML `external codelist` 声明词典名称与版本。<br>• **2d**：`AEBODSYS` 为分析用 SOC，可不同于主 SOC，预期填充。<br>• **⚠️ v3.4 已删除旧 2e**：旧版说明已被 MedDRA 编码变量（`AELLT` 等）正式纳入所取代。 |
| **3a–b** | `AECAT`/`AESCAT` 与 `AEGRPID` | • **3a**：`AECAT`/`AESCAT` 用于**预先定义**分类（如 AESI 专用页），勿与 `AEDECOD`/`AEBODSYS` 重复，不可用于事后标签（如“临床显著”）。<br>• **3b**：`AEGRPID` 将同一受试者下多条相关 AE 串为一组（遵循 §4.2.6）。 |
| **4a–d** | 预列术语与“无 AE” | • **4a**：CRF 预列事件标 `AEPRESP = Y`（征集会影响发生率解释）。<br>• **4b**：需提交预列事件“未发生/未做”时，**放 [[FA_发现类About总论]]**（每个预列术语一行）；实际发生者在 AE 中同时建行且 `AEPRESP = Y`。<br>• **4c**：混合采集时预列标 `Y`、自发留空；全自发可省略 `AEPRESP`。<br>• **4d**：报告“无不良事件”时，**严禁在 AE 中建记录**。 |
| **5a–b** | 相对时间与额外时间变量 | **5a**　`AEENRF` 以 `RFSTDTC` 至 `RFENDTC` 为参照。若只知第 8 日仍持续，而参考期至第 29 日，填 `AEENRTPT=ONGOING` 并以 `AEENTPT` 指明第 8 日的评估时点。若是否仍持续未知，不能推定为持续。<br>**5b**　可按需增加其他 Timing 变量（如 `AEDTC`）。 |
| **6a–b** | **★ v3.4 新增：Actions Taken** | • **6a**：`AECONTRT` 仅为 `Y`/`N`；具体合并/非研究治疗放 [[CM_合并用药]] 或 [[PR_操作与程序]]，并用 [[RELREC_记录关系]] 关联 AE。<br>• **6b**：其他动作三分流：**`AEACN`**（仅对试验治疗）、**`AEACNDEV`**（对器械）、**`AEACNOTH`**（不涉及试验治疗和器械）。 |
| **7a–e** | 其他限定词与事件粒度 | • **7a**：先问 `AESER` 再勾分项 → `AESER = N` 时分项可全空，`AESER = Y` 至少一项为 `Y`；若逐项单独询问 → 分项全填，`AESER` 可派生。<br>• **7b**：`AESCAN`/`AESOD` 属 Legacy 标准，非 ICH E2A/E2B。<br>• **7c**：“其他医学重要严重事件”文本描述放 **`SUPPAE.AESOSP`**。<br>• **7d**：用 CTCAE 等标准量表时填 `AETOXGR`（多数项目二选一），Define-XML 声明量表与版本。<br>• **7e**：**事件粒度由申办方定义**——① 合并式（起止一行取最高级别/最终结局）；② 拆分式（严重度/因果性/严重性变化建新行，或用 FA 表达变化）；须在 Dataset 元数据写清。 |
| **8** | `EPOCH` 与 `TAETORD` | 必须按事件**开始日 `AESTDTC`**（非 `AEENDTC`）判断；若同日切换精度不足以判定，须在 Define-XML 计算方法中写明假设。 |
| **9** | 额外 Identifier | 允许按需添加额外 Identifier 变量。 |
| **10** | 禁用限定词 | **`--OCCUR`、`--STAT`、`--REASND`** 禁止用于 AE（仅收录实际发生的事件）。 |
| **11** | 变量顺序 | 严格遵循 §4.1.4 物理排序规则。 |
| **12** | MedDRA 10 个附加变量 | `AELLT`/`AELLTCD`/`AEPTCD`/`AEHLT`/`AEHLTCD`/`AEHLGT`/`AEHLGTCD`/`AEBDSYCD`/`AESOC`/`AESOCCD` **仅适用于 MedDRA 编码提交**；非 MedDRA 编码不预期提供。 |

---

## 6. 核心难点深度剖析

### 6.1 严重性（`AESER`）vs 严重程度（`AESEV`）vs CTCAE（`AETOXGR`）

| 维度 | 变量 | 取值示例 | 常见误区避坑 |
|---|---|---|---|
| **严重性（Seriousness）** | `AESER` + `AES*` | `Y` / `N` | 决定是否 SAE（法定报告概念）。一个轻度但导致住院的事件**可以是 SAE**。 |
| **严重程度（Severity）** | `AESEV` | `MILD`/`MODERATE`/`SEVERE` | 描述症状强度。一个重度头痛**可以不是 SAE**。 |
| **毒性分级（Toxicity Grade）** | `AETOXGR` | `"1"`–`"5"`（数字量表只存数字） | 肿瘤等常用 CTCAE；**ECOG 是体能状态评分**，绝对不是 `AESEV` 或 `AETOXGR`！ |

### 6.2 MedDRA 层级成对变量与多轴 SOC

MedDRA 编码提交涉及 **6 对共 12 个变量**（文本 + 数字代码）：
- LLT：`AELLT` / `AELLTCD`
- PT：`AEDECOD`（**Req**）/ `AEPTCD`
- HLT（主 SOC 下）：`AEHLT` / `AEHLTCD`
- HLGT（主 SOC 下）：`AEHLGT` / `AEHLGTCD`
- 分析 SOC：`AEBODSYS` / `AEBDSYCD`
- 主 SOC（Primary SOC）：`AESOC` / `AESOCCD`

> [!tip] 多轴 SOC 区别
> MedDRA 一个 PT 可归属多个 SOC。`AESOC`/`AESOCCD` 固定存 **Primary SOC**；`AEBODSYS`/`AEBDSYCD` 存**申办方用于分析汇总的 SOC**。两者仅在项目选用 Primary SOC 分析时相等；若改用 Secondary SOC，必须同时写清并保持 `AEHLT`/`AEHLGT` 仍挂在 **Primary SOC** 下。

### 6.3 v3.4 新增 7 个器械/干预变量分工

| 变量 | Core | 回答的问题 | 关联域/依据 |
|---|---|---|---|
| `SPDEVID` | Perm | 与哪个器械有关？ | 须存在于 [[DI_器械标识]] |
| `AEACNDEV` | Perm | 对器械做了什么？（`DEACNDEV`） | 区别于 `AEACN`（试验药）、`AEACNOTH`（其他） |
| `AERLDEV` | Perm | 事件是否由**器械本身**导致？ | EU MEDDEV 2.7/3 / ISO 14155 |
| `AERLPRC` | Perm | 事件是否由**器械相关操作**（植入/调整/取出）导致？ | 具体操作见 [[PR_操作与程序]] |
| `AERLPRT` | Perm | 事件是否由**非器械相关的研究活动/操作**导致？ | 具体操作/检查见 [[PR_操作与程序]] |
| `AESINTV` | Perm | 是否需医学/手术干预以防止永久性损害？ | FDA 21 CFR 803.3(w)(3) |
| `AEUNANT` | Perm | 是否为非预期严重器械不良反应（UADE）？ | FDA 21 CFR 812.3(s)，仅限 SAE 收集值 |

> ⚠️ 注意：`AERLDEV` / `AERLPRC` / `AERLPRT` 表达的是事件与**器械或操作**的因果关系，**不是** AE 与另一条 AE 的父子关系（后者用 `AEGRPID` 或 [[RELREC_记录关系]]）。

---

## 7. IG 3.4 官方 6 个 Examples 精编（PDF p.140–142）

> [!warning] IG 3.4 原文 示例排印与一致性核查（写 Spec / 做校验别照抄！）
> 1. **Example 5 Row 1（p.142）**：结束日误印为 `2014-04-26`，结合 `AESTDTC = 2018-04-21` 与 `AESTDY=5, AEENDY=10` 应为 **`2018-04-26`**。
> 2. **Example 5 Row 2（p.142）**：原文 `AEOUT` 的末词误印为 `SEQUELLAE`（双 L），正确官方 `(OUT)` 值是 **`RECOVERED/RESOLVED WITH SEQUELAE`**（末词单 L）。
> 3. **Example 6 Row 2** 的结束日期印作 `2014-11-27`，早于开始日期。若年份应为 2018，则从 10 月 24 日到 11 月 27 日相差 34 天，按 `AESTDY=78` 推得 `AEENDY=112`，与原印 113 不一致。仅凭示例无法确定真实结束日期。
> 4. **Example 5 Row 2** 从 2018-05-01 到 05-10 相差 9 天，按 `AESTDY=15` 推得 `AEENDY=24`，原印为 25。
> 5. **Example 5 Row 1** 同时出现 `AESER=N` 和 `AEUNANT=Y`，与 p.136 仅适用于严重 AE 的说明冲突。应核查来源。

### Example 1：常规自由文本 AE + `AEMODIFY` + SAE + 持续中 `AEENRF`〔p.140–141〕

| AESEQ | AETERM | AEMODIFY | AEDECOD | AESEV | AESER | AEACN | AEREL | AEOUT | AESHOSP | AESLIFE | EPOCH | AESTDTC | AEENDTC | AESTDY | AEENDY | AEENRF |
|---:|---|---|---|---|---|---|---|---|---|---|---|---|---|---:|---:|---|
| 1 | POUNDING HEADACHE | HEADACHE | Headache | SEVERE | N | NOT APPLICABLE | DEFINITELY NOT RELATED | RECOVERED/RESOLVED | | | SCREENING | 2005-10-12 | 2005-10-12 | -1 | -1 | |
| 2 | BACK PAIN FOR 6 HOURS | BACK PAIN | Back pain | MODERATE | N | DOSE REDUCED | PROBABLY RELATED | RECOVERED/RESOLVED | | | TREATMENT | 2005-10-13T13:05 | 2005-10-13T19:00 | 1 | 1 | |
| 3 | PULMONARY EMBOLISM | | Pulmonary embolism | MODERATE | **Y** | DOSE REDUCED | PROBABLY NOT RELATED | RECOVERING/RESOLVING | **Y** | **Y** | TREATMENT | 2005-10-21 | | 9 | | **AFTER** |

要点：Row 1 虽 `SEVERE` 但 `AESER=N`（严重度≠严重性）；Row 2 带精确时间，`AESTDY=1`；Row 3 `AESER=Y` 且 `AESHOSP=Y`、`AESLIFE=Y`，本例已知事件在参考期结束时仍持续，故用 `AEENRF=AFTER`。

### Example 2 & 3：征集性（`AEPRESP=Y`）与稀疏收集（`AEDTC`/`AEDY`）〔p.141〕

- **Example 2**：CRF 多次询问恶心/呕吐/腹泻（回答放 **FA**）；受试者发生恶心与呕吐（AE 建 2 行且 `AEPRESP=Y`），**未发生腹泻则 AE 无记录**；自发报告头痛 `AEPRESP` 为空。
- **Example 3**：仅收集发生与收集日 `AEDTC`（无起止日和严重度等），演示 Assumption 5b 允许借用 `AEDTC`/`AEDY`，`AESTDTC`/`AEENDTC`、`AESER`/`AEACN`/`AEREL` 均留空。

### Example 4：拆分式记录 + `AEGRPID` 串联〔p.141–142〕

研究者按每次严重程度变化建新行：`AESEQ=2–4` 为同一 `VOMITING`（轻→重→轻），共享 `AEGRPID="1"`；`AESEQ=5–6` 为同一 `DIARRHEA`（重→中），共享 `AEGRPID="2"`。

### Example 5 & 6（★ v3.4 新增）：器械相关 AE 7 变量实战〔p.142〕

- **Example 5（人工髋关节置换研究）**：受试者 `002`，`SPDEVID = "HipX22"`，额外借用 `AELAT`：
  - Row 1：`Twisted left ankle`（`SPRAIN`，`AELOC=ANKLE JOINT`，`AELAT=LEFT`），`AESER=N`，`AEACNDEV=NONE`，`AERLDEV=NOT RELATED`，`AEUNANT=Y`（原例冲突，见上方第 5 条），**`AERLPRC=N`、`AERLPRT=Y`**（归因到方案鼓励术后步行这一非器械活动）。
  - Row 2：`Osteomyelitis right hip`（`OSTEOMYELITIS`，`AELOC=HIP`，`AELAT=RIGHT`），`AESER=Y`，`AESHOSP=Y`，`AESDISAB=Y`，**`AESINTV=Y`、`AEUNANT=Y`**，`AEACNDEV=REMOVED`，`AERLDEV=PROBABLE`，`AEOUT=RECOVERED/RESOLVED WITH SEQUELAE`（已勘误原文双 L）。
- **Example 6（心脏起搏器与皮肤传感器研究）**：`SPDEVID = "Sensor123"`，选用 ISO 14155 术语：
  - Row 1：`Skin redness`（`ERYTHEMA`），`AEACNDEV=SENSOR REPOSITIONED`，`AERLDEV=CAUSAL`，`AESINTV=N`。
  - Row 2：`Infection at sensor site`（`INFECTION`），`AESER=Y`，`AESHOSP=Y`，**`AESINTV=Y`**（需静脉抗生素干预防止进展至危及生命/致死），`AEACNDEV=SENSOR REPLACED AND REPOSITIONED`，`AERLDEV=PROBABLE`。

---

## 8. Spec 撰写要点

### 8.1 编写 AE Spec 的 5 张表必检清单

| Spec 工作表 | 必检项 |
|---|---|
| **`Datasets`** | Dataset=`AE`、Label=`Adverse Events`、Class=`EVENTS`、Structure 写清合并式还是拆分式、Keys=`STUDYID, USUBJID, AEDECOD, AESTDTC`。 |
| **`Variables`** | 60 个标准变量物理顺序准确（`SPDEVID` 在第 4 位、`AETERM` 在第 9 位、`AESER` Core=`Exp`）；10 个 Num 变量类型无误；非 MedDRA 研究剔除 10 个 MedDRA 扩展变量。 |
| **`Methods`** | 写明**事件合并/拆分口径**、**MedDRA 名称与版本**、**`AEBODSYS` 是否取 Primary SOC**、**`AESER` 与各 `AES*` 派生关系**、**`EPOCH`/`TAETORD` 按开始日规则与同日假设**、**`AESTDY`/`AEENDY` 算法**。 |
| **`CodeLists`** | 绑定 `(AESEV)`、`OUT`、`ACN`、`(DEACNDEV)`（如用器械）、`(NY)`、`(LOC)`、`(EPOCH)`、`(STENRF)` 及 external codelist（MedDRA、CTCAE）；明确 **`AEREL` 词表**。 |
| **`ValueLevel`（`SUPPAE`）** | 如有 `AESOSP` 等补充限定词，逐项定义 `QNAM`、`QLABEL`、`QORIG` 及 `IDVAR = AESEQ`。 |

---

## 9. 与其他域的跨表一致性勾稽矩阵

| 关联域 | 关键勾稽规则（QC 必查） |
|---|---|
| [[DM_人口学]] | `AE.USUBJID ⊆ DM.USUBJID`；`AESTDY`/`AEENDY` 基准为 `DM.RFSTDTC`；`AEOUT='FATAL'`/`AESDTH='Y'` 时 `DM.DTHFL='Y'` 且 `DM.DTHDTC` 与死亡日期对齐。 |
| [[DS_处置]] | 因 AE 退出/停药 → `DS` 有 `DSDECOD='ADVERSE EVENT'`（`DSSTDTC` 为决定退出日，可与 `AESTDTC`/`AEENDTC` 不同）；死亡 → `DS.DSDECOD='DEATH'` 与 `AE` 一致；精确关联用 [[RELREC_记录关系]]。 |
| [[DD_死亡详情]] | 致死 AE 只记录 `AESDTH='Y'`/`AEOUT='FATAL'`；死亡原因/尸检细节放 DD。 |
| [[MH_病史]] | 入组前已存在且未加重 → MH；入组后新发或加重 → AE（避免重复录入无说明）。 |
| [[CE_临床事件]] | 方案排除在 AE 外的临床事件/疗效终点事件进 CE；同一主记录不可双域并存。 |
| [[HO_医疗接触]] | `AESHOSP='Y'` 对应 HO 中的住院接触记录；住院**次数**统计以 HO 为准。 |
| [[CM_合并用药]] / [[EX_暴露]] | `AECONTRT='Y'` 呼应 CM/PR（用 `RELREC` 串联）；`AEACN` 的减量/停药应能在 EX 剂量变动中验证。 |
| [[LB_实验室检查]] | 异常化验原始值在 LB，仅临床显著且研究者判定构成 AE 时另建 AE 记录。 |
| [[DI_器械标识]] | 器械相关 AE 的 `SPDEVID` 必须存在于 `DI.SPDEVID`。 |
| [[PR_操作与程序]] | `AERLPRC`/`AERLPRT` 指向相关操作，具体记录放 PR 并按需用 `RELREC` 关联。 |
| [[FA_发现类About总论]] | 征集性 AE 是否发生/未发生放 FA；AE 仅收录实际发生且 `AEPRESP='Y'` 的事件，可用 `RELREC` 关联。 |
| [[SUPP_补充限定]]（`SUPPAE`） | `RDOMAIN='AE'`、`IDVAR='AESEQ'`、`IDVARVAL` 精确匹配 `AE.AESEQ`（如 `AESOSP`）。 |

---

## 10. 常见错误清单 + Pinnacle 21 核查对照与 cSDRG 解释模板

> **SD1449、SD1461**　只填 PT 或系统器官分类名称不足以验证 MedDRA 编码。按项目授权版本的编码结果核对名称、编码和层级的一致性，区分主 SOC 与分析使用的分类。SD1321 另查治疗期间出现标志的项目要求和定义，不可把严重程度或因果关系当作该标志。

### 10.1 高频错误快速自查表

| 类别 | 典型错误 | 正确做法 |
|---|---|---|
| **完整性** | 误把 `AESER` 当成唯一核心而漏填 `AEDECOD`/`AETERM` | `AETERM`、`AEDECOD` 为 Req。`AESER` 为 Exp，须保留列。个别记录可为空，严重性缺失应回查，不能默认填 `N`。研究未收集时保留空列并在 Define-XML 说明。 |
| **禁忌** | 提交 `AETERM="NONE"`、或在 AE 放入 `AEOCCUR`/`AESTAT`/`AEREASND` | AE 仅存实际发生事件；未发生回答放 FA |
| **严重性** | `AESER='Y'` 但所有 `AES*` 分项全空；或把 `AESEV='SEVERE'` 当 SAE | 两者概念独立；`AESER='Y'` 必至少一项分项为 `'Y'` |
| **分级** | 把 CTCAE `"Grade 3"` 写进 `AESEV` 或 `AETOXGR`；把 ECOG 当分级 | `AETOXGR` 数字量表只存 `"3"`；ECOG 放临床量表域 |
| **日期** | 部分日期强行补 `01`；`AESTDY` 出现 `0`；持续中强填数据截止日 | 保留部分日期，无第 0 天。仍持续时 `AEENDTC` 留空。只知某次评估仍持续，用 `AEENRTPT=ONGOING` 和 `AEENTPT`。确认参考期内及之前均未结束才用 `AEENRF=AFTER`。 |
| **CT** | `AEACN='DRUG STOPPED'`；`AEOUT='RECOVERED/RESOLVED WITH SEQUELLAE'`；`AEREL` 中英混用 | 改用 `DRUG WITHDRAWN`、`RECOVERED/RESOLVED WITH SEQUELAE`（末词单 L）、全研究统一 `AEREL` |
| **动作分工** | 把器械操作或揭盲塞进 `AEACN`；或自造 `AEACT` | 试验药→`AEACN`；器械→`AEACNDEV`；其他→`AEACNOTH` |
| **死亡** | `AEOUT='FATAL'` 但 `AESDTH ≠ 'Y'`，或死亡日期与 DS/DM 矛盾 | 三域对齐，并在 cSDRG 说明信息收集日 vs 发生日差异 |
| **MedDRA** | 混同 `AEBODSYS` 与 `AESOC`；Define 漏写或写错 MedDRA 版本 | 核对主 SOC 与分析 SOC；external codelist 版本与数据一致 |
| **器械** | 器械研究漏 `SPDEVID` 或 `DI` 中找不到对应值 | 两处 `SPDEVID` 严格一致 |

### 10.2 高频 Pinnacle 21（SDTMIG 3.4）核查提示与 cSDRG 说明模板

| 检查点（编号与级别以目标 P21 规则库为准） | 常见触发原因 | 是真错吗？ / 处理与 cSDRG 话术 |
|---|---|---|
| 必填项缺失检查点（如 `Req` 变量为空；具体规则号以目标 P21 规则库为准） | `AETERM` 或 `AEDECOD` 缺失 | **真错，必改**。补齐原文与编码。 |
| `CT2001`（不可扩展）/ `CT2002`（可扩展）术语不合法（具体规则号与级别以目标 P21 规则库为准） | `AESEV`/`AEOUT`/`AEACN` 拼写错误或自造值 | **真错，必改**。核对 [[CT_事件类_AE与DS受控术语]]；`AESEV`、`OUT`、`ACN` 为封闭表。`DEACNDEV`、`LOC`、`EPOCH` 等可扩展表如需扩展，须核实锁定版本并在 Define-XML 中标注。 |
| 日期/研究日错误 | `AEENDTC < AESTDTC` 或 `--DY` 出现 `0`/差一天 | **真错，必改**。核查原始录入与无第 0 天公式。 |
| `AESER` 与严重性分项双向核查 | `AESER='Y'` 但无任何 `AES*='Y'`，或 `AESER='N'` 却有 `'Y'` | **真错，必改**。回查原始 SAE 报告表核实。 |
| `AEOUT='FATAL'` 与 `AESDTH`/`DM` 不一致 | 结局死亡但未勾选 `AESDTH='Y'` 或死亡日不同 | **真错或需澄清**。如确系不同来源日期口径差异，在 cSDRG 逐例说明。 |
| 变量元数据检查点（变量顺序/Label 与 IG 3.4 / Define-XML 不一致；具体规则号以目标 P21 规则库为准） | `SPDEVID` 等列顺序或 Label 与 IG 3.4 不符 | **真错，必改**。对照本文第 3.2 节修正。 |
| `MedDRA` 字典版本或层级不一致 | `external codelist` 缺失/版本不匹配或 `AEHLT` 未取主 SOC | **真错，必改**。在 Define-XML 中明确申办方 MedDRA 版本。 |

---

## 11. SDTMIG v3.4 vs v3.3 完整差异清单（Appendix E p.455）

| 变更项 | SDTMIG v3.3 | SDTMIG v3.4 | Spec 升级动作 |
|---|---|---|---|
| **新增 7 个器械/干预变量** | 53 个标准变量 | 新增 **`SPDEVID`**、**`AEACNDEV`**、**`AEUNANT`**、**`AERLPRC`**、**`AERLPRT`**、**`AERLDEV`**、**`AESINTV`**（均 `Perm`），共 **60 个** | 器械/组合产品研究按官方顺序补入并关联 `DI`/`PR`；纯药物研究可省略或留空。 |
| **删除 Assumption 2e** | 保留旧 2e | **删除旧 Assumption 2e**（已被 MedDRA 编码变量取代） | 更新 Spec Notes 引用编号。 |
| **新增 Assumption 6** | 无专章 | 新增 **Assumption 6（Actions taken）**，明确 `AECONTRT` + `AEACN`/`AEACNDEV`/`AEACNOTH` 三分流 | 在 Spec Methods 写清各类动作落点与 `RELREC`。 |
| **新增官方 Examples** | Ex 1–4 | **新增 Example 5（人工髋关节）与 Example 6（心脏起搏器/传感器）** | 参考示例建模器械归因（留意修正原文 `SEQUELLAE`/年份笔误）。 |
| **ISO 8601 格式描述** | 笼统 `ISO 8601` | 细化为 **`ISO 8601 datetime or interval`** / **`ISO 8601 duration`** | 同步更新 Variables Spec 格式列与 Define-XML。 |
| **数据结构与 Key** | 事件一行 | 不变；TS 中更新 `SDTIGVER=3.4`、`SDTMVER=2.0` | 复核 `DEACNDEV`（`C111110`）及 `(NY)`/`(ACN)`/`(OUT)`/`(AESEV)`。 |

项目级全库版本差异见 [[10_版本差异_v3.3与v3.4]]。

---

## 12. 原文页码速查与进阶自测题

### 12.1 原文页码速查（`SDTMIG_v3.4.pdf`）

| 内容 | PDF 页码 |
|---|---|
| AE 描述与 60 变量规范表（Specification） | 133–137 |
| AE Assumptions 1–6（范围、编码、分组、预列、时间、Actions taken） | 137–139 |
| AE Assumptions 7–12（SAE/CTCAE/粒度、EPOCH、禁用限定词、MedDRA） | 139–140 |
| Example 1（自由文本 + `AEMODIFY` + SAE + `AEENRF`） | 140–141 |
| Example 2（征集性 `AEPRESP=Y` 与 FA 配合） | 141 |
| Example 3（稀疏收集 `AEDTC`/`AEDY`） | 141 |
| Example 4（拆分记录与 `AEGRPID`） | 141–142 |
| **Example 5（人工髋关节：器械 7 变量 + `AELAT`）** | 142 |
| **Example 6（起搏器与皮肤传感器：ISO 14155 + `AESINTV`）** | 142 |
| Appendix E（v3.4 相对 v3.3 AE 修订历史） | 455 |

### 12.2 进阶自测题（8 题，点击展开答案）

> [!question]- 题 1：`AESER` 在 SDTMIG v3.4 中的 Core 是 `Req` 还是 `Exp`？AE 域共有几个 `Req` 变量？
> `AESER` 的 Core 是 **`Exp`**（非 `Req`）。AE 域共有 **6 个 `Req` 变量**：`STUDYID`、`DOMAIN`、`USUBJID`、`AESEQ`、`AETERM`、`AEDECOD`。

> [!question]- 题 2：SDTMIG v3.4 为 AE 域新增了哪 7 个变量？它们的 Core 是什么？
> 均为 `Perm`：`SPDEVID`（Identifier 区域，第 4 位）、`AEACNDEV`、`AERLDEV`、`AESINTV`、`AEUNANT`、`AERLPRT`、`AERLPRC`（Record Qualifier 区域）。

> [!question]- 题 3：某受试者 CRF 勾了“无不良事件”，或预列清单中的“腹泻”回答“No”。这两条记录该放进 AE 域吗？
> **都不放进 AE。** AE 只记录实际发生的不良事件（Assumption 4d & 10），严禁在 AE 中放 `AEOCCUR`/`AESTAT`/`AEREASND` 或 `AETERM="NONE"`。预列事件的“No/未发生”应放 **[[FA_发现类About总论]]**。

> [!question]- 题 4：受试者因皮疹暂停试验药，并调整了穿戴式传感器位置，同时通知了全科医生、开了抗组胺药。这四个动作分别落在哪里？
> 依据 v3.4 **Assumption 6**：暂停试验药 → `AE.AEACN = "DRUG INTERRUPTED"`；调整传感器 → `AE.AEACNDEV`（`(DEACNDEV)`）；通知全科医生 → `AE.AEACNOTH`（自由文本）；开抗组胺药 → `AE.AECONTRT = "Y"`，具体药名进 [[CM_合并用药]] 并用 [[RELREC_记录关系]] 关联。

> [!question]- 题 5：某肿瘤项目用 CTCAE v5.0 分级（Grade 3）评估中性粒细胞减少，且未导致住院等严重性标准。`AESEV`、`AETOXGR`、`AESER` 怎么填？
> `AETOXGR = "3"`（数字量表只存数字，勿写 `"Grade 3"`），`AESEV` 通常留空（一般与 `AETOXGR` 二选一），`AESER = "N"`（分级高≠SAE）。须在 Define-XML `external codelist` 声明 CTCAE v5.0。

> [!question]- 题 6：为什么 `AEOUT = "RECOVERED/RESOLVED WITH SEQUELAE"` 里不能照抄 IG 3.4 Example 5？另外 `AEBODSYS` 与 `AESOC` 一定相等吗？
> IG 3.4 Example 5（p.142）存在拼写笔误 `SEQUELLAE`（双 L），正确官方 `(OUT)` 提交值是 **`RECOVERED/RESOLVED WITH SEQUELAE`**（末词单 L）。`AEBODSYS`（分析 SOC）与 `AESOC`（Primary SOC）**不一定相等**，仅在项目选用 Primary SOC 汇总时相同。

> [!question]- 题 7：受试者发生感染性休克，`AESTDTC = 2024-04-20`，`AEENDTC = 2024-04-22`，结局死亡。AE、DS、DM 之间必须对齐哪些字段？
> AE：`AEOUT = "FATAL"`、`AESDTH = "Y"`、`AEENDTC = "2024-04-22"`；DS：`DSDECOD = "DEATH"`、`DSSTDTC = "2024-04-22"`（`DSDTC` 可晚几天）；DM：`DTHFL = "Y"`、`DTHDTC = "2024-04-22"`（死亡详情另进 [[DD_死亡详情]]）。

> [!question]- 题 8：`AETRTEM`（治疗中出现标志 TEAE）是 SDTM 标准变量吗？应该放哪里？
> **不是 SDTM 标准变量。** 推荐在 **ADaM `ADAE`** 中派生 `TRTEMFL`；若确需在 SDTM 层保留，只能放 **`SUPPAE`**（如 `QNAM = "AETRTEM"`）并在 cSDRG 说明定义与 `ADAE` 的关系。

---

## 相关笔记

- [[CT_事件类_AE与DS受控术语]]（配套受控术语全量表）
- [[00_SDTM教程总索引]]
- [[05_变量命名与派生规则]]
- [[06_日期时间与ISO8601]]
- [[07_受控术语与编码]]
- [[DS_处置]]
- [[DM_人口学]]
- [[DD_死亡详情]]
- [[MH_病史]]
- [[CE_临床事件]]
- [[HO_医疗接触]]
- [[DV_方案偏离]]
- [[CM_合并用药]]
- [[EX_暴露]]
- [[PR_操作与程序]]
- [[LB_实验室检查]]
- [[DI_器械标识]]
- [[FA_发现类About总论]]
- [[SUPP_补充限定]]
- [[RELREC_记录关系]]
- [[09_DefineXML与Pinnacle21]]
- [[10_版本差异_v3.3与v3.4]]
