---
title: RP 生殖系统发现（Reproductive System Findings）
tags:
  - SDTM
  - SDTMIG34
  - 发现类
  - 身体系统域
  - RP
  - Spec参考
category: 发现类域
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
related:
  - "[[00_SDTM教程总索引]]"
  - "[[MO_形态学]]"
  - "[[DM_人口学]]"
  - "[[CM_合并用药]]"
  - "[[LB_实验室检查]]"
  - "[[UR_泌尿系统发现]]"
  - "[[PR_操作与程序]]"
  - "[[PE_体格检查]]"
  - "[[AE_不良事件]]"
  - "[[MH_病史]]"
  - "[[SUPP_补充限定]]"
  - "[[RELREC_记录关系]]"
created: 2026-12-06
updated: 2026-12-20
---

# RP 生殖系统发现（Reproductive System Findings）

> 域规范表 [IG 第 305 页](../../SDTMIG_v3.4.pdf#page=305) 至 [IG 第 306 页](../../SDTMIG_v3.4.pdf#page=306) · [来源索引](../../SDTMIG_v3.4_来源索引.md) · [变量与数据集出处](../../SDTMIG_v3.4_来源文件/变量逐行出处.md) · [规则及行号](../../SDTMIG_v3.4_来源文件/校验规则出处.md)
> 页码对应 IG 原表。中文释义、来源候选项、长度和项目示例包含教学补充。

> [!summary] 定位：写 RP Spec 的单点参考手册（无需再翻 IG 3.4）
> - `RP` 是 **SDTMIG v3.4 Section 6.3.7.6（PDF p.305–307）** 定义的身体系统发现域，承载**男性与女性生殖系统**的**生理学与形态学发现**（生育潜能 `CHILDPOT`、研究期间是否妊娠 `PREGST`、孕产次/流产次、绝经状态/年龄、初潮年龄、避孕方式 `BCMETHOD`、Tanner 分期、末次月经日期 `LMPSTDTC` 等）。
> - **v3.4 关键特点**：① `MO`（Morphology）正式退役（Section 6.3.6, p.285），生殖系统形态学与生理学发现统一归 `RP`；② `RP` 仅 **36 个标准变量**（身体系统域中最精简！），**不含 `RPLOC`/`RPLAT`/`RPMETHOD`/`RPSPEC`**，但**独有 `RPDUR`**（如 `BCMETHOD` 持续时长 `P3Y`）；③ **`RPLOBXFL` 与 `RPDY` 在专表中均为 `Perm`**（不同于通用表 6.3.7.1！）；④ **Assumption 2 明文划界**：避孕药与促排卵等生殖相关药物进 **`CM`**，血/尿 HCG 妊娠试验进 **`LB`**！
> - 本文完整收录 Section 6.3.7.1 对比、**36 个标准变量逐字规范（Req 6 / Exp 4 / Perm 26；Char 29 / Num 7）**、CT 与 `RP Codetable` 摘要、4 条 Assumptions、**官方 Example 1 全量 21 行数据 + 勘误提示**、专项难点（`PGTEST` vs `LB` / `LMPSTDTC` 放结果列 / `WOCBP` / Tanner 分期）、Spec 要点、跨表勾稽、P21/cSDRG 模板、v3.4 vs v3.3 差异、页码速查与 7 道自测题。
> - Excel 可直接复制粘贴的 Spec 模板：[RP_Variables_IG34.csv](../11_Spec模板库/RP_Variables_IG34.csv)（36 标准变量，UTF-8 BOM）。

分类：发现类域（身体系统形态/生理组 Section 6.3.7） ｜ 总索引：[[00_SDTM教程总索引]] ｜ 姊妹域：[[CV_心血管系统发现]]、[[MK_肌肉骨骼系统发现]]、[[NV_神经系统发现]]、[[OE_眼科检查]]、[[RE_呼吸系统发现]]、[[UR_泌尿系统发现]]

---

## 1. RP 定位与边界（放什么 / 不放什么）

**IG 3.4 官方定义**（p.305）：
> *A findings domain that contains physiological and morphological findings related to the male and female reproductive systems.*

**核心判准**：先排“化验/用药/操作/事件/肿瘤”，最后确认是“**生殖系统问诊、状态评估或检查发现**”再进 `RP`。

| ✅ 放 RP（生殖能力、历史与检查发现） | ❌ 不放 RP（应放哪里） |
|---|---|
| 生育潜能 / 育龄女性状态：`CHILDPOT`（Childbearing Potential / WOCBP 判断） | **血/尿 HCG 妊娠试验**（`PGTEST` / `HCG`）、FSH/LH/雌二醇/睾酮、精液化验 → [[LB_实验室检查]] |
| 研究期间是否妊娠：`PREGST`（Pregnant During the Study，IG Ex1） | **避孕药、激素替代、促排卵/生育治疗药物**（口服避孕药、黄体酮等） → [[CM_合并用药]]（Assumption 2, p.306） |
| 生殖史：`PREGNN`、`BRTHLVN`、`SPABORTN`、`INABORTN`、`MENARAGE`、`MENOSTAT`、`MENOAGE` | 妇科检查、阴道镜、宫腔镜、超声的**操作过程** → [[PR_操作与程序]] |
| 非药物避孕方式及持续时长：`BCMETHOD` + `RPDUR`（如 `DIAPHRAGM`、`FOAM OR OTHER SPERMICIDES`，`P3Y`） | 妊娠期并发症、阴道出血、睾丸疼痛、盆腔感染等事件 → [[AE_不良事件]] / [[CE_临床事件]] |
| **日期型生殖结果**：末次月经日期（`LMPSTDTC`）、预产期等 → 作为结果放 **`RPORRES`/`RPSTRESC`** | 卵巢癌、宫颈癌、前列腺癌等肿瘤病灶识别与测量 → [[TU_肿瘤识别]] / [[TR_肿瘤结果]] |
| 青春期 Tanner 分期（女性乳房/阴毛、男性生殖器/阴毛分期） | 泌尿系统（肾、输尿管、膀胱、尿道）发现 → [[UR_泌尿系统发现]] |
| 生殖系统形态学测量/检查发现（原 `MO` 迁移内容） | 一般体格检查常规项 → [[PE_体格检查]]；既往手术/不孕病史 → [[MH_病史]] |

> [!tip] 3 个最容易搞混的 RP 专项场景
> 1. **妊娠试验（`PGTEST` / `HCG`） vs `RP.PREGST`**：抽血或留尿做的**β-HCG 定性/定量检测**必须进 **[[LB_实验室检查]]**（`LBCAT="PREGNANCY"` / `LBTESTCD="HCG"`，`LBSPEC="URINE"` 或 `"SERUM"`）。`RP.PREGST`（`Pregnant During the Study`）记录的是**受试者层面综合评估/问诊得到的“研究期间是否妊娠”**（`Y`/`N`），两者来源和语义不同，**绝不要把 HCG 化验搬进 RP**！
> 2. **末次月经日期（`LMPSTDTC`）放哪一列？**：这类“结果本身就是日期”的项，**ISO 8601 日期字符串放 `RPORRES` 与 `RPSTRESC`**（`RPSTRESN` 留空！），而 **`RPDTC`** 依然放“**本次询问/评估发生的日期**”。
> 3. **育龄女性（`WOCBP`）与避孕药**：生育潜能判断（`CHILDPOT="Y"/"N"`）与非药物避孕方式（`BCMETHOD="DIAPHRAGM"` 等）放 **`RP`**；但具体服用了哪种**口服避孕药/生育治疗药**，按 Assumption 2（p.306）必须放 **[[CM_合并用药]]**！

---

## 2. 数据集级元数据与物理结构（Datasets Spec 直接抄）

### 2.1 `Datasets` 表标准元数据（Section 3.2.1 p.19 & Section 6.3.7.6 p.305）

| 元数据属性 | 标准取值 | 备注 |
|---|---|---|
| Dataset Name | `RP` | 域缩写大写 |
| Filename | `rp.xpt` | SAS Transport V5 小写 |
| Dataset Label | `Reproductive System Findings` | 28 字符（≤40） |
| Class | `FINDINGS` | 发现类（Section 6.3.7 形态/生理组） |
| Structure | `One record per finding or result per time point per visit per subject` | 每个受试者、每次访视、每个时点、每项发现/结果一行 |
| Purpose | `Tabulation` | 制表数据集 |
| Repeating | `Yes` | 受试者内多行 |
| IsReferenceData | `No` | 受试者级数据 |
| Primary Keys | `STUDYID`, `DOMAIN`, `USUBJID`, `RPTESTCD`, `VISITNUM` | **共 5 个字段**（Section 3.2.1 p.19，★ **官方显式包含 `DOMAIN`!**） |
| 配套数据集 | `SUPPRP`（`supprp.xpt`）、`RELREC` | 非标准限定信息（如无对应列时的解剖部位/方法说明）放 `SUPPRP` |
| 标准变量总数 | **36 个** | **Req 6 / Exp 4 / Perm 26**；**Char 29 / Num 7** |

### 2.2 `RP` 与通用表（6.3.7.1）及姊妹域核心差异

| 对比项 | Section 6.3.7.1 通用表（p.286） | `RP` 专表（p.305–306） | `OE` 专表（p.299–301） | `RE` 专表（p.308–310） |
|---|---|---|---|---|
| **总标准变量数** | 12 个骨架 | **36 个**（最精简！） | **52 个** | **47 个** |
| **`--LOC`/`--LAT`/`--METHOD`/`--SPEC`** | 未单列 | **全部不含!** | 有 `LOC`/`LAT`/`METHOD`（且 `Exp`） | 有 `LOC`/`LAT`/`METHOD`（`Perm`） |
| **`RPDUR`（Duration）** | 未单列 | **★ 独有 `RPDUR`**（Ex1=`P3Y`） | 无 | 无 |
| **`--LOBXFL` / `--DY` Core** | 均为 `Exp` | **均为 `Perm`!** | 均为 `Exp` | `RELOBXFL=Exp`, `REDY=Perm` |
| **`--LNKGRP` Label** | 未单列 | **`Link Group ID`**（带 `ID`） | `Link Group`（无 `ID`） | `Link Group`（无 `ID`） |
| **官方 Keys（p.19）** | 无时间点骨架 | `STUDYID, DOMAIN, USUBJID, RPTESTCD, VISITNUM` | 14 个字段 | 6 个字段 |

> [!warning] 重要核对：`RPLOC` / `RPLAT` / `RPMETHOD` / `RPSPEC` 不在 v3.4 专表内
> 按第 306 页 RP 假设 4，先确定观测属于 RP，再判断是否需追加 `RPLOC`、`RPLAT`、`RPMETHOD` 或 `RPSPEC`。部位、侧别和方法已有适用的通用限定词时，不拼入检项名。血液或尿液妊娠检验按假设 2 归入 LB。

---

## 3. 36 个标准变量全量规范表（Variables Spec 直接抄）

按 **SDTMIG v3.4 PDF p.305–306** 官方物理顺序逐字核对，**Req 6 / Exp 4 / Perm 26**，**Num 7**（`RPSEQ`、`RPSTRESN`、`VISITNUM`、`VISITDY`、`TAETORD`、`RPDY`、`RPTPTNUM`）、**Char 29**。

> 整列复制粘贴直接打开：[RP_Variables_IG34.csv](../11_Spec模板库/RP_Variables_IG34.csv)（UTF-8 with BOM）。

### 3.1 标识类（Identifier，9 个）

| # | Variable Name | Variable Label | Type | Controlled Terms / Format | Role | Core | 说明与 Spec 要点 |
|---:|---|---|---|---|---|---|---|
| 1 | `STUDYID` | Study Identifier | Char | | Identifier | **Req** | 研究唯一编号，全库一致 [IG 第 305 页](../../SDTMIG_v3.4.pdf#page=305) |
| 2 | `DOMAIN` | Domain Abbreviation | Char | `RP` | Identifier | **Req** | 固定填 `RP`（★ 已入官方 Keys） [IG 第 305 页](../../SDTMIG_v3.4.pdf#page=305) |
| 3 | `USUBJID` | Unique Subject Identifier | Char | | Identifier | **Req** | 全局唯一受试者号，须存在于 [[DM_人口学]] [IG 第 305 页](../../SDTMIG_v3.4.pdf#page=305) |
| 4 | `RPSEQ` | Sequence Number | **Num** | | Identifier | **Req** | 受试者内唯一数值（可含小数、不必从 1 开始） [IG 第 305 页](../../SDTMIG_v3.4.pdf#page=305) |
| 5 | `RPGRPID` | Group ID | Char | | Identifier | Perm | 域内编组 [IG 第 305 页](../../SDTMIG_v3.4.pdf#page=305) |
| 6 | `RPREFID` | Reference ID | Char | | Identifier | Perm | 内部/外部编号（如标本号、影像 UUID） [IG 第 305 页](../../SDTMIG_v3.4.pdf#page=305) |
| 7 | `RPSPID` | Sponsor-Defined Identifier | Char | | Identifier | Perm | 申办方自定义编号（如 CRF 预印行号） [IG 第 305 页](../../SDTMIG_v3.4.pdf#page=305) |
| 8 | `RPLNKID` | Link ID | Char | | Identifier | Perm | 跨域 1:1 或 1:N 关联键 [IG 第 305 页](../../SDTMIG_v3.4.pdf#page=305) |
| 9 | `RPLNKGRP` | Link Group ID | Char | | Identifier | Perm | 跨域多对一关联键（★ Label 含 `ID` 后缀） [IG 第 305 页](../../SDTMIG_v3.4.pdf#page=305) |

### 3.2 主题与分组类（Topic / Synonym / Grouping Qualifier，4 个）

| # | Variable Name | Variable Label | Type | Controlled Terms / Format | Role | Core | 说明与 Spec 要点 |
|---:|---|---|---|---|---|---|---|
| 10 | `RPTESTCD` | Short Name of Reproductive Test | Char | `(RPTESTCD)` | Topic | **Req** | ≤8 字符；如 `CHILDPOT`、`BCMETHOD`、`MENARAGE`、`PREGST`、`LMPSTDTC`（须查 RP Codetable） [IG 第 305 页](../../SDTMIG_v3.4.pdf#page=305) |
| 11 | `RPTEST` | Name of Reproductive Test | Char | `(RPTEST)` | Synonym Qualifier | **Req** | ≤40 字符，与 `RPTESTCD` 一一对应 [IG 第 305 页](../../SDTMIG_v3.4.pdf#page=305) |
| 12 | `RPCAT` | Category for Reproductive Test | Char | | Grouping Qualifier | Perm | 规范表 CT 列为空（Notes 写暂无既往典型用例，项目可按生殖状态/历史/避孕/青春期自定义分组） [IG 第 305 页](../../SDTMIG_v3.4.pdf#page=305) |
| 13 | `RPSCAT` | Subcategory for Reproductive Test | Char | | Grouping Qualifier | Perm | 进一步细分（如 `FEMALE`/`MALE`） [IG 第 305 页](../../SDTMIG_v3.4.pdf#page=305) |

### 3.3 结果类（Result / Variable Qualifier，5 个）

| # | Variable Name | Variable Label | Type | Controlled Terms / Format | Role | Core | 说明与 Spec 要点 |
|---:|---|---|---|---|---|---|---|
| 14 | `RPORRES` | Result or Finding in Original Units | Char | | Result Qualifier | **Exp** | 原始采集结果（`120`、`<1`、`POS`、`Y`、`N`）；日期型结果（如末次月经）也以 ISO 8601 放此列 [IG 第 305 页](../../SDTMIG_v3.4.pdf#page=305) |
| 15 | `RPORRESU` | Original Units | Char | `(UNIT)` | Variable Qualifier | Perm | `RPORRES` 单位（如 `YEARS`、`in`、`LB`、`kg/L`）；定性/计数/分期留空 [IG 第 305 页](../../SDTMIG_v3.4.pdf#page=305) |
| 16 | `RPSTRESC` | Character Result/Finding in Std Format | Char | | Result Qualifier | **Exp** | 标准化字符结果（如 `NONE`/`NEG`/`NEGATIVE` 统一为 `NEGATIVE`）；数值结果同步写 `RPSTRESN` [IG 第 306 页](../../SDTMIG_v3.4.pdf#page=306) |
| 17 | `RPSTRESN` | Numeric Result/Finding in Standard Units | **Num** | | Result Qualifier | Perm | 标准化数值结果（定性/日期型结果留空） [IG 第 306 页](../../SDTMIG_v3.4.pdf#page=306) |
| 18 | `RPSTRESU` | Standard Units | Char | `(UNIT)` | Variable Qualifier | Perm | 标准化单位（如 `YEARS`、`mol/L`） [IG 第 306 页](../../SDTMIG_v3.4.pdf#page=306) |

### 3.4 记录限定类（Record Qualifier，5 个）

| # | Variable Name | Variable Label | Type | Controlled Terms / Format | Role | Core | 说明与 Spec 要点 |
|---:|---|---|---|---|---|---|---|
| 19 | `RPSTAT` | Completion Status | Char | `(ND)` | Record Qualifier | Perm | `NOT DONE` 或空；有结果时必须为空 [IG 第 306 页](../../SDTMIG_v3.4.pdf#page=306) |
| 20 | `RPREASND` | Reason Not Done | Char | | Record Qualifier | Perm | 未做原因，与 `RPSTAT="NOT DONE"` 配套 [IG 第 306 页](../../SDTMIG_v3.4.pdf#page=306) |
| 21 | `RPLOBXFL` | Last Observation Before Exposure Flag | Char | `(NY)` | Record Qualifier | Perm | `DM.RFXSTDTC` 前最后一次非缺失观测填 `Y`，否则空（★ 专表为 `Perm`） [IG 第 306 页](../../SDTMIG_v3.4.pdf#page=306) |
| 22 | `RPBLFL` | Baseline Flag | Char | `(NY)` | Record Qualifier | Perm | 向后兼容基线标志；权威分析基线在 ADaM [IG 第 306 页](../../SDTMIG_v3.4.pdf#page=306) |
| 23 | `RPDRVFL` | Derived Flag | Char | `(NY)` | Record Qualifier | Perm | 派生记录标志；为 `Y` 时 `RPORRES` 可空 [IG 第 306 页](../../SDTMIG_v3.4.pdf#page=306) |

### 3.5 时间类（Timing，13 个）

| # | Variable Name | Variable Label | Type | Controlled Terms / Format | Role | Core | 说明与 Spec 要点 |
|---:|---|---|---|---|---|---|---|
| 24 | `VISITNUM` | Visit Number | **Num** | | Timing | **Exp** | 访视编号（排序用；已入官方 Keys） [IG 第 306 页](../../SDTMIG_v3.4.pdf#page=306) |
| 25 | `VISIT` | Visit Name | Char | | Timing | Perm | 方案定义访视名称 [IG 第 306 页](../../SDTMIG_v3.4.pdf#page=306) |
| 26 | `VISITDY` | Planned Study Day of Visit | **Num** | | Timing | Perm | 计划访视日（整数） [IG 第 306 页](../../SDTMIG_v3.4.pdf#page=306) |
| 27 | `TAETORD` | Planned Order of Element within Arm | **Num** | | Timing | Perm | 评估所属元素在臂内的计划顺序 [IG 第 306 页](../../SDTMIG_v3.4.pdf#page=306) |
| 28 | `EPOCH` | Epoch | Char | `(EPOCH)` | Timing | Perm | 评估所属试验阶段 [IG 第 306 页](../../SDTMIG_v3.4.pdf#page=306) |
| 29 | `RPDTC` | Date/Time of Collection | Char | `ISO 8601 datetime or interval` | Timing | **Exp** | 本次评估/问诊的实际日期时间（**勿放末次月经日期**） [IG 第 306 页](../../SDTMIG_v3.4.pdf#page=306) |
| 30 | `RPDY` | Study Day of Visit/Collection/Exam | **Num** | | Timing | Perm | 相对 `DM.RFSTDTC` 整数研究日，无 0（★ 专表为 `Perm`） [IG 第 306 页](../../SDTMIG_v3.4.pdf#page=306) |
| 31 | `RPDUR` | Duration | Char | `ISO 8601 duration` | Timing | Perm | ★ 仅用于 CRF 直接采集的持续时长（**不可由日期差反推**）；Ex1 用于 `BCMETHOD` 持续 `P3Y` [IG 第 306 页](../../SDTMIG_v3.4.pdf#page=306) |
| 32 | `RPTPT` | Planned Time Point Name | Char | | Timing | Perm | 计划时点名称 [IG 第 306 页](../../SDTMIG_v3.4.pdf#page=306) |
| 33 | `RPTPTNUM` | Planned Time Point Number | **Num** | | Timing | Perm | 计划时点编号（排序用） [IG 第 306 页](../../SDTMIG_v3.4.pdf#page=306) |
| 34 | `RPELTM` | Planned Elapsed Time from Time Point Ref | Char | `ISO 8601 duration` | Timing | Perm | 相对 `RPTPTREF` 的计划经过时长（非时刻） [IG 第 306 页](../../SDTMIG_v3.4.pdf#page=306) |
| 35 | `RPTPTREF` | Time Point Reference | Char | | Timing | Perm | 固定参考点描述（如 `PREVIOUS DOSE`、`PREVIOUS MEAL`） [IG 第 306 页](../../SDTMIG_v3.4.pdf#page=306) |
| 36 | `RPRFTDTC` | Date/Time of Reference Time Point | Char | `ISO 8601 datetime or interval` | Timing | Perm | 参考点的实际日期时间 [IG 第 306 页](../../SDTMIG_v3.4.pdf#page=306) |

> [!note] 明确通常不使用的 Findings 通用限定变量（Assumption 4, p.307）
> `--MODIFY`、`--BODSYS`、`--LOINC`、`--SPCCND`、`--FAST`、`--TOX`、`--TOXGR`、`--SEV`。

---

## 4. 受控术语（CT）与 `RP Codetable` 摘要

> **IG Assumption 3（p.306–307）**：`RP` 的检查项（tests）、结果值（responses）与单位（units）**各有独立 codelist**，且 `RPTESTCD` 与对应结果 codelist 的精确配对关系由官方 **RP Codetable** 维护（可在 CDISC CT 官网获取）。

| 变量 / 主题 | Codelist / 常见标准值（IG 3.4 & RP Codetable） | 备注 |
|---|---|---|
| `DOMAIN` | 固定值 `RP` | 非可扩展 |
| **`(RPTESTCD)` / `(RPTEST)`** | `CHILDPOT` / `Childbearing Potential`<br>`PREGST` / `Pregnant During the Study`<br>`BCMETHOD` / `Birth Control Method`<br>`MENOSTAT` / `Menopause Status`<br>`MENARAGE` / `Menarche Age`、`MENOAGE` / `Menopause Age`<br>`PREGNN` / `Number of Pregnancies`<br>`BRTHLVN` / `Number of Live Births`<br>`SPABORTN` / `Number of Spontaneous Abortions`<br>`INABORTN` / `Number of Induced Abortions`<br>`LMPSTDTC` / `Last Menstrual Period Start Date`（SDTM CT 2026-03-27）<br>Tanner 分期（女性乳房/阴毛、男性生殖器/阴毛，查锁定版 CT） | 可扩展；编程映射必查项目锁定 CT Excel，严禁凭记忆缩写 |
| `RPORRESU` / `RPSTRESU` | `(UNIT)`：`YEARS`、`in`、`LB`、`kg/L`、`mol/L` | 计数项（`PREGNN`/`BRTHLVN`）及 Tanner 分期单位留空 |
| `RPSTAT` | `(ND)`：`NOT DONE` 或空 | 非可扩展 |
| `RPLOBXFL` / `RPBLFL` / `RPDRVFL` | `(NY)`：`Y` 或空 | 非可扩展（此处限 `Y` 或空） |
| `EPOCH` | `(EPOCH)`：`SCREENING`、`TREATMENT`、`FOLLOW-UP` | 与 `TA`/`SE` 一致 |

常用通用代码表见 [[CT_通用_基础受控术语]]。

---

## 5. IG 3.4 官方 Assumptions 精讲（PDF p.306–307）

1. **Assumption 1（域内容范围）**：`RP` 包含与受试者**生育能力与生殖史**相关的信息（如既往妊娠次数、分娩数、研究期间是否妊娠等）。
2. **Assumption 2（生殖相关药物去 `CM`）**：与生殖相关的药物（如**避孕药、生育治疗药**）必须放在 **[[CM_合并用药]]（`CM`）** 域（Section 6.1.2），不要放 `RP`！
3. **Assumption 3 & 3a（独立 CT 与 RP Codetable）**：`RP` 的 tests、responses 和 units 拥有独立的受控术语代码表；`RPTEST` 与其允许的响应代码表之间的对应关系详见 CDISC 官网 **RP Codetable**。
4. **Assumption 4（可扩展与通常不用的变量）**：允许追加任意 Identifiers、Timing 或 Findings 通用限定变量，但通常不使用：`--MODIFY`、`--BODSYS`、`--LOINC`、`--SPCCND`、`--FAST`、`--TOX`、`--TOXGR`、`--SEV`。

---

## 6. IG 3.4 官方 Example 1 全量 21 行精编（PDF p.307）

演示两名女性受试者（`2324-P0001` 育龄前绝经，`2324-P0002` 绝经后）在筛查期、Day 1、Day 29 的完整记录。

> **IG 原文提示**：`Row 4`（`2324-P0001`）的 `MENOSTAT` 写作混合大小写 `Pre-Menopause`，而 `Row 15`（`2324-P0002`）写作全大写 `MENOPAUSE`——实际项目应统一对齐锁定版 CDISC CT 的标准大小写！此外 `Row 6/18` 的 `RPDUR="P3Y"` 展示的是 CRF 直接采集的避孕持续时长。

**`rp.xpt`**（`STUDYID="STUDYX"`, `DOMAIN="RP"`）

| Row | USUBJID | RPSEQ | RPTESTCD | RPTEST | RPORRES | RPORRESU | RPSTRESC | RPSTRESN | RPSTRESU | RPDUR | RPBLFL | VISITNUM | VISIT | VISITDY | RPDTC | RPDY |
|---:|---|---:|---|---|---|---|---|---:|---|---|---|---:|---|---:|---|---:|
| 1 | 2324-P0001 | 1 | SPABORTN | Number of Spontaneous Abortions | 1 | | 1 | 1 | | | Y | 1 | SCREENING | 1 | 2008-03-09 | -10 |
| 2 | 2324-P0001 | 2 | BRTHLVN | Number of Live Births | 2 | | 2 | 2 | | | Y | 1 | SCREENING | 1 | 2008-03-09 | -10 |
| 3 | 2324-P0001 | 3 | PREGNN | Number of Pregnancies | 3 | | 3 | 3 | | | Y | 1 | SCREENING | 1 | 2008-03-09 | -10 |
| 4 | 2324-P0001 | 4 | MENOSTAT | Menopause Status | Pre-Menopause | | Pre-Menopause | | | | Y | 1 | SCREENING | 1 | 2008-03-09 | -10 |
| 5 | 2324-P0001 | 5 | MENARAGE | Menarche Age | 10 | YEARS | 10 | 10 | YEARS | | Y | 1 | SCREENING | 1 | 2008-03-09 | -10 |
| 6 | 2324-P0001 | 6 | BCMETHOD | Birth Control Method | FOAM OR OTHER SPERMICIDES | | FOAM OR OTHER SPERMICIDES | | | P3Y | Y | 1 | SCREENING | 1 | 2008-03-09 | -10 |
| 7 | 2324-P0001 | 7 | CHILDPOT | Childbearing Potential | Y | | Y | | | | Y | 1 | SCREENING | 1 | 2008-03-09 | -10 |
| 8 | 2324-P0001 | 8 | CHILDPOT | Childbearing Potential | Y | | Y | | | | | 2 | Day 1 | 1 | 2008-03-19 | 1 |
| 9 | 2324-P0001 | 9 | PREGST | Pregnant During the Study | N | | N | | | | | 2 | Day 1 | 1 | 2008-03-19 | 1 |
| 10 | 2324-P0001 | 10 | CHILDPOT | Childbearing Potential | Y | | Y | | | | | 3 | Day 29 | 29 | 2008-04-16 | 29 |
| 11 | 2324-P0001 | 11 | PREGST | Pregnant During the Study | N | | N | | | | | 3 | Day 29 | 29 | 2008-04-16 | 29 |
| 12 | 2324-P0002 | 1 | INABORTN | Number of Induced Abortions | 0 | | 0 | 0 | | | Y | 1 | SCREENING | 1 | 2009-03-09 | -10 |
| 13 | 2324-P0002 | 2 | BRTHLVN | Number of Live Births | 1 | | 1 | 1 | | | Y | 1 | SCREENING | 1 | 2009-03-09 | -10 |
| 14 | 2324-P0002 | 3 | PREGNN | Number of Pregnancies | 1 | | 1 | 1 | | | Y | 1 | SCREENING | 1 | 2009-03-09 | -10 |
| 15 | 2324-P0002 | 4 | MENOSTAT | Menopause Status | MENOPAUSE | | MENOPAUSE | | | | Y | 1 | SCREENING | 1 | 2009-03-09 | -10 |
| 16 | 2324-P0002 | 5 | MENOAGE | Menopause Age | 55 | YEARS | 55 | 55 | YEARS | | Y | 1 | SCREENING | 1 | 2009-03-09 | -10 |
| 17 | 2324-P0002 | 6 | MENARAGE | Menarche Age | 11 | YEARS | 11 | 11 | YEARS | | Y | 1 | SCREENING | 1 | 2009-03-09 | -10 |
| 18 | 2324-P0002 | 7 | BCMETHOD | Birth Control Method | DIAPHRAGM | | DIAPHRAGM | | | P3Y | Y | 1 | SCREENING | 1 | 2009-03-09 | -10 |
| 19 | 2324-P0002 | 8 | CHILDPOT | Childbearing Potential | N | | N | | | | Y | 1 | SCREENING | 1 | 2009-03-09 | -10 |
| 20 | 2324-P0002 | 9 | CHILDPOT | Childbearing Potential | N | | N | | | | | 2 | Day 1 | 1 | 2009-03-19 | 1 |
| 21 | 2324-P0002 | 10 | CHILDPOT | Childbearing Potential | N | | N | | | | | 3 | Day 29 | 29 | 2009-04-16 | 29 |

---

## 7. Spec 撰写要点

### 7.1 编写 RP Spec 必检清单

- **Datasets 表**：Primary Keys 写全 **5 项（含 `DOMAIN`）**：`STUDYID, DOMAIN, USUBJID, RPTESTCD, VISITNUM`；
- **Variables 表**　以 [RP_Variables_IG34.csv](../11_Spec模板库/RP_Variables_IG34.csv) 为起点。核对 `RPLOBXFL`、`RPDY` 均为 Perm，`RPLNKGRP` 的标签带 ID。按假设 4 判断是否需要追加限定词。
- **CodeLists 表**：逐一核对项目锁定的 **RP Codetable**，确保每个 `RPTESTCD` 对应正确的响应码表与单位；
- **性别逻辑约束**：在 Spec/QC 文档中明确哪些 `RPTESTCD` 仅适用于 `DM.SEX="F"`（如 `MENARAGE`/`MENOSTAT`/`MENOAGE`/`CHILDPOT`），哪些仅适用于 `M`（如男性生殖器 Tanner 分期）。

---

## 8. 与其他域的跨表一致性勾稽矩阵

| 关联域 | 关键勾稽规则（QC 必查） |
|---|---|
| [[DM_人口学]] | `RP.USUBJID ⊆ DM.USUBJID`；**性别勾稽**：`DM.SEX="M"` 不得有 `MENARAGE`/`MENOSTAT`/`PREGNN`；`DM.SEX="F"` 不得有男性 Tanner 分期。 |
| [[LB_实验室检查]] | 血/尿 HCG 妊娠试验（`PGTEST`）及性激素化验仅放 `LB`；核对 `RP.PREGST="Y"` 时 `LB` 妊娠试验或 `AE`/妊娠报告是否逻辑一致。 |
| [[CM_合并用药]] | 避孕药、生育治疗药仅放 `CM`（Assumption 2）；若 `RP.BCMETHOD` 为口服避孕药，交叉核对 `CM` 是否有对应避孕药记录。 |
| [[UR_泌尿系统发现]] | 肾/输尿管/膀胱/尿道归 `UR`，子宫/卵巢/睾丸/前列腺等生殖器官归 `RP`。 |
| [[PR_操作与程序]] | 妇科/男科检查与超声操作过程归 `PR`，发现归 `RP`。 |
| [[AE_不良事件]] / [[MH_病史]] | 既往妇科手术/不孕史归 `MH`；研究期间妊娠并发症/阴道出血归 `AE`。 |
| [[SUPP_补充限定]] | `SUPPRP` 的 `RDOMAIN="RP"`、`IDVAR="RPSEQ"`，`QNAM` 统一加 `RP` 前缀。 |

---

## 9. 常见错误清单、Pinnacle 21 提示与 cSDRG 模板

| 高频错误 / P21 提示方向 | 典型原因 | 解决方式 / cSDRG 解释话术 |
|---|---|---|
| 把 HCG 妊娠试验（`PGTEST`）放进 `RP` | 混淆“实验室化验”与“问诊发现” | 血/尿 β-HCG 检测迁回 [[LB_实验室检查]]；`RP` 只放 `PREGST`/`CHILDPOT` 等发现。 |
| 把避孕药/促排卵药放进 `RP` | 忽略 Assumption 2 | 药物本身必须迁回 [[CM_合并用药]]；`RP.BCMETHOD` 只记避孕方法分类。 |
| 把末次月经日期放进 `RPDTC` | 混淆“结果日期”与“评估日期” | 末次月经日期放 **`RPORRES`/`RPSTRESC`**（ISO 8601）；`RPDTC` 放本次问诊日。 |
| 仅凭专表缺列决定转域或改检项名 | 未区分观测对象和限定信息 | 先选域。属于 RP 的记录可按需采用 `RPLOC`、`RPLAT`、`RPMETHOD`、`RPSPEC`。 |
| `CT2002`（可扩展码表术语检查：`RPTESTCD`/响应不在 CT；具体规则号与级别以目标 P21 规则库为准） | 大小写不统一或未核对 RP Codetable | 逐字对齐项目锁定版 RP Codetable（修正 `Pre-Menopause` 等混写问题）。 |
| 男性出现 `MENARAGE` / 女性出现男性 Tanner 分期 | 映射脚本未按 `DM.SEX` 过滤 | 增加 `DM.SEX` 跨表 QC 核查。 |
| 把 `INABORTN=0` 当缺失跳过 | 没有区分零次与未知次数 | 已确认次数为零时填写 `RPSTRESN=0`。 |
| `RPDUR` 用日期差反推 | 违反 `RPDUR` 仅限 CRF 直接采集规则 | 仅在 CRF 直接采集持续时长时填写 `RPDUR`（ISO 8601 duration）。 |

> **cSDRG 常用说明模板**：
> *"Per SDTMIG v3.4 Section 6.3.6 and 6.3.7.6, reproductive physiological and morphological findings are submitted in `RP` (36 standard variables). In accordance with Assumption 2, contraception and fertility medications are submitted in `CM`. Laboratory pregnancy tests (serum/urine HCG) are submitted in `LB`, whereas protocol-level reproductive status findings (`CHILDPOT`, `PREGST`, `MENOSTAT`, `BCMETHOD`) are represented in `RP`. Date-valued findings (e.g., last menstrual period date) are stored in `RPORRES`/`RPSTRESC` in ISO 8601 format while `RPDTC` captures the collection date."*

---

## 10. SDTMIG v3.4 vs v3.3 差异清单

| 变更项 | SDTMIG v3.3 | SDTMIG v3.4 | Spec 升级动作 |
|---|---|---|---|
| **MO 域退役整合** | `MO` 与 `RP` 并存 | **`MO` 正式退役**（Section 6.3.6, p.285）；生殖系统形态学与生理学发现统一归 `RP` | 原 `MO` 生殖形态学发现迁入 `RP`，注意映射（勿照搬 `MOLOC` 等列）。 |
| **域独立版本号与格式粒度** | 含域版本号；笼统写 `ISO 8601` | **移除域独立版本号**；细化为 `ISO 8601 datetime or interval` / `ISO 8601 duration` | 更新 Variables 表 Format 列与文档声明。 |
| **标准变量数与 Core** | 36 个 | **36 个延续**（`RPLOBXFL=Perm`、`RPDY=Perm`、独有 `RPDUR`） | 核对 5 字段官方 Keys（含 `DOMAIN`）。 |
| **CT 与版本声明** | `SDTIGVER=3.3`、`SDTMVER=1.7` | `SDTIGVER=3.4`、`SDTMVER=2.0` + 更新 RP Codetable | 同步升级 CT 包并核对 `RPTESTCD` 与响应码表配对。 |

---

## 11. 原文页码速查（`SDTMIG_v3.4.pdf`）

| 内容 | PDF 页码 |
|---|---|
| Section 3.2.1 Dataset-level Metadata（`RP` 5 字段官方 Keys，含 `DOMAIN`） | 19 |
| Section 6.3.6 Morphology (`MO`) Decommissioning Update | 285 |
| Section 6.3.7.6 `RP` Description & 36-Variable Specification | 305–306 |
| `RP` Assumptions 1–4（含避孕药去 `CM` 与 RP Codetable） | 306–307 |
| `RP` Example 1（2 名女性受试者全量 21 行，含 `PREGST` 与 `RPDUR="P3Y"`） | 307 |
| Appendix E Revision History | 452–453 |

---

## 12. 进阶自测题（7 题，点击展开答案）

> [!question]- 题 1：尿/血 β-HCG 妊娠试验（`PGTEST`）和受试者“研究期间是否妊娠”（`PREGST`）分别放哪个域？
> 尿/血 β-HCG 检测属于生物标本实验室化验，必须放 **[[LB_实验室检查]]**；受试者层面评估/问诊得到的 `PREGST`（`Pregnant During the Study`）放 **`RP`**（见官方 Ex1）。

> [!question]- 题 2：受试者使用口服避孕药避孕，药物记录应该放 `RP` 还是 `CM`？
> 按 `RP` Assumption 2（p.306），**避孕药、生育治疗药等药物记录必须放 [[CM_合并用药]]（`CM`）**；`RP.BCMETHOD` 只记录避孕方式分类。

> [!question]- 题 3：末次月经日期（LMP）收集于 2024-03-10 的筛查访视，值为 2024-02-20，两个日期分别放哪一列？
> **问诊日期 `2024-03-10` 放 `RPDTC`**；**末次月经日期 `2024-02-20` 是“结果本身”**，应以 ISO 8601 字符串放 **`RPORRES` 与 `RPSTRESC`**（`RPSTRESN` 留空）。

> [!question]- 题 4：`RP` 专表包含 `RPLOC`、`RPLAT`、`RPMETHOD`、`RPSPEC` 这 4 个变量吗？
> 这四项未列入 RP 的 36 个规范表变量。第 306 页假设 4 允许按实际需要追加适用的 Findings 限定词。

> [!question]- 题 5：`RP` 专表相比其他身体系统域（`CV`/`MK`/`NV`/`OE`/`RE`）独有的一个时间变量是什么？
> **`RPDUR`**（Duration，ISO 8601 duration，Perm）。官方 Ex1 用它记录 CRF 直接采集的避孕方式持续时长（如 `P3Y`），注意不可由起止日期差反推。

> [!question]- 题 6：`RP` 专表中 `RPLOBXFL`、`RPDY` 的 Core 属性是什么？官方 Primary Keys 包含哪 5 个变量？
> **`RPLOBXFL` 与 `RPDY` 在 `RP` 专表均为 `Perm`**（不同于 Section 6.3.7.1 通用表的 `Exp`）。Section 3.2.1（p.19）官方 Keys 为 **`STUDYID, DOMAIN, USUBJID, RPTESTCD, VISITNUM`**（罕见地显式包含 `DOMAIN`）。

> [!question]- 题 7：`INABORTN`（人工流产次数）值为 `0` 时，`RPSTRESC` 和 `RPSTRESN` 应填什么？
> `0` 是**有效结果，不是缺失值**（见 Ex1 Row 12）：`RPORRES="0"`、`RPSTRESC="0"`、**`RPSTRESN=0`**、`RPSTRESU` 留空。

---

## 相关笔记

- [[00_SDTM教程总索引]]
- [[MO_形态学]]（v3.4 已退役）
- [[CV_心血管系统发现]] ｜ [[MK_肌肉骨骼系统发现]] ｜ [[NV_神经系统发现]] ｜ [[OE_眼科检查]] ｜ [[RE_呼吸系统发现]] ｜ [[UR_泌尿系统发现]]
- [[DM_人口学]] ｜ [[CM_合并用药]] ｜ [[LB_实验室检查]] ｜ [[UR_泌尿系统发现]] ｜ [[PR_操作与程序]] ｜ [[PE_体格检查]] ｜ [[AE_不良事件]] ｜ [[MH_病史]]
- [[SUPP_补充限定]] ｜ [[RELREC_记录关系]]
- [[CT_通用_基础受控术语]] ｜ [[09_DefineXML与Pinnacle21]] ｜ [[10_版本差异_v3.3与v3.4]]
