---
title: FT 功能测试（Functional Tests）
tags:
  - SDTM
  - SDTMIG34
  - 发现类
  - FT
  - Spec参考
  - QRS
category: 发现类域
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
related:
  - "[[00_SDTM教程总索引]]"
  - "[[QS_问卷]]"
  - "[[RS_疾病反应与临床分类]]"
  - "[[PE_体格检查]]"
  - "[[MK_肌肉骨骼系统发现]]"
  - "[[NV_神经系统发现]]"
  - "[[SUPP_补充限定]]"
created: 2026-12-06
updated: 2026-12-20
---

# FT 功能测试（Functional Tests）

> [!summary] 定位：写 FT Spec 的单点参考手册（无需再翻 IG 3.4）
> - FT 装的是“**让受试者当场执行一套有名称、独立、基于任务的标准化测试，并客观测量其表现**”——覆盖**活动能力（mobility）、精细操作/灵活性（dexterity）或认知能力（cognitive ability）**（如 6 分钟步行试验、Timed 25-Foot Walk、9-Hole Peg Test、TUG、Hauser Ambulation Index、SDMT/MoCA 等任务型测评）。
> - 它归属 **QRS（Questionnaires, Ratings, and Scales，Section 6.3.9）** 家族，与 [[QS_问卷]]（主观/问卷）和 [[RS_疾病反应与临床分类]]（疾病反应/临床分类）共同遵守 **10 条通用 QRS Assumptions**（尤其 **v3.4 移除 `FTEVAL`、禁用 `--EVAL`/`--EVALID`**）以及 **Section 4.5.1.2 两条 QRS 监管例外**（保留 CRF 全部条目 + 逻辑跳题填 `FTREASND`）。
> - 本文档完整收录 **SDTMIG v3.4 Section 6.3.9 & 6.3.9.1（PDF 第 318–324 页）** 及引用章节（3.2.1 / 4.1.8.2 / 4.5.1.2 / Appendix E）的全部元数据、**38 个标准变量逐字规范**（`FTMETHOD` 绑定 `(QRSMTHOD)` `C158113`）、**CT 摘要**、**FT 专属与 QRS 共享 Assumptions**、**官方案例（6 分钟步行试验 + `SUPPFT`）**、**Spec/SAS 实战与 P21/cSDRG 指南**。
> - Excel 可直接复制粘贴的 Spec 模板：[FT_Variables_IG34.csv](../11_Spec模板库/FT_Variables_IG34.csv)（38 标准变量，UTF-8 with BOM）。

分类：发现类域 ｜ 总索引：[[00_SDTM教程总索引]] ｜ 相关：[[QS_问卷]]、[[RS_疾病反应与临床分类]]、[[PE_体格检查]]、[[MK_肌肉骨骼系统发现]]、[[NV_神经系统发现]]、[[SUPP_补充限定]]

---

## 1. FT 定位与边界（放什么 / 不放什么）

**核心判准**（IG Section 6.3.9.1）：FT 是 **Findings（发现类）** 域，包含**有名称的、独立的、基于任务的评估**（named, stand-alone, task-based evaluations），用于评价**活动能力、灵活性/精细操作或认知能力**。它**不是**受试者对“平时做某事做得怎么样”的主观评价，而是**在某一特定场合下完成任务表现的客观测量**（多数为直接定量测量）。

| ✅ 放 FT | ❌ 不放 FT（应放哪里） | 边界判据 |
|---|---|---|
| **6 分钟步行试验（6MWT）**各分钟步行距离、总距离 | “过去 7 天走路有多困难”这类受试者自评条目 → [[QS_问卷]] | **客观任务成绩**进 FT；**主观自评/问卷回答**进 QS |
| **Timed 25-Foot Walk（T25FW）**、10 米步行、**Timed Up and Go（TUG）** | 疾病疗效评估（CR/PR/SD/PD）、临床分类（ECOG、Child-Pugh、GCS）→ [[RS_疾病反应与临床分类]] | **动作表现测量**进 FT；**分级/分类/反应标准**进 RS |
| **9-Hole Peg Test**、Purdue Pegboard 等精细操作计时 | 医生查体中的肌力分级、反射、病理征、“步态正常” → [[NV_神经系统发现]] / [[PE_体格检查]] | **标准化独立任务**进 FT；**常规查体发现**进 NV/PE |
| **Hauser Ambulation Index**、认知任务（如 SDMT、PASAT、**MoCA** 中按标准化任务计分的测评） | 常规独立握力计测得的**握力**、关节活动度（ROM）→ [[MK_肌肉骨骼系统发现]] | IG 将独立 strength/grip 归入 MK；但若**握力属于有 QRS CT 的标准化功能测试组合**，按 QRS supplement 进 FT |
| 同一任务重复多次（用 `FTREPNUM` 区分第 1/2/3 次） | 6 分钟步行试验期间伴随测得的血压、心率、血氧饱和度 → [[VS_生命体征]]（或 LB 血气） | 生命体征不属于任务本身的成绩 |
| 评估辅助器具、测试条件、受影响情况 → `SUPPFT` | 实验室指标（如肌酸激酶）→ [[LB_实验室检查]]；分析用 Z 分数/变化值 → ADaM | 非标测试条件放 `SUPPFT`；派生分析量放 ADaM |

> [!tip] 零基础口诀：QRS 三域怎么秒分？ + `FTCAT` vs `FTTESTCD`
> - **QRS 三域分工**：让受试者**回答问题/自评** → [[QS_问卷]]；让受试者**当场做动作/完成任务并量表现** → **FT**；按已发表标准**给疾病状态做反应判定或临床分类** → [[RS_疾病反应与临床分类]]。
> - **`FTCAT` vs `FTTESTCD`**：**`FTCAT`（Req）是“这套测试叫什么”**（如 `25 FOOT WALK`、`SIX MINUTE WALK`），**`FTTESTCD`/`FTTEST`（Req）是“这套测试里的哪一项”**（如 `W250101` / `W2501-25 Foot Walk Time`）。不同 `FTCAT` 下 `FTTESTCD` 可重名，必须在 `FTCAT` 内唯一。

> [!note] 实操提示：关于 MoCA / 认知量表的归域
> 认知评估工具在 FT 与 QS 之间有时容易混淆，**不要凭中文名称“测试/量表”主观判断**——建模前必须先查 CDISC 官方 QRS 网页（https://www.cdisc.org/standards/foundational/qrs）与受控术语表：看该工具的 `--CAT` 发布在 **`(FTCAT)`**、` (QSCAT)` 还是 **`(CCCAT)`** 下，**严格跟随官方 QRS supplement 归域**（例如部分操作型认知任务在 FT，而部分访谈/问卷式量表如 MMSE、ADAS-Cog 在 QS）。

---

## 2. 数据集级元数据与物理结构（Datasets Spec 直接抄）

| 元数据属性 | 标准取值 | 备注 |
|---|---|---|
| Dataset Name | `FT` | 域缩写大写 |
| Filename | `ft.xpt` | SAS Transport V5 文件名小写 |
| Dataset Label | `Functional Tests` | ≤40 字符 |
| Class | `FINDINGS` | 发现类（QRS 家族） |
| Structure | `One record per Functional Test finding per time point per visit per subject` | 每个受试者、每次访视、每个时点、每个功能测试条目一行 |
| Purpose | `Tabulation` | 制表数据集 |
| Repeating | `Yes` | 同一受试者有多条记录 |
| IsReferenceData | `No` | 受试者级数据 |
| Primary Keys（IG 3.2.1） | `STUDYID`, `USUBJID`, `FTTESTCD`, `VISITNUM`, `FTTPTREF`, `FTTPTNUM` | ⚠️ **原文勘误**：IG 3.4 Section 3.2.1（p.18）漏印前缀写作 `TESTCD`，实际为 **`FTTESTCD`**；实务中存在多测试/重复试验时须叠加 **`FTCAT`** 与 **`FTREPNUM`** |
| 配套数据集 | `SUPPFT`（`suppft.xpt`） | 辅助器具、测试条件、影响因素等放这里（无则不交） |
| 标准变量总数 | **38 个**（v3.3 为 39 个，**移除 `FTEVAL`**） | **Req 7 / Exp 5 / Perm 26**；**Char 30 / Num 8**（`FTSEQ`, `FTSTRESN`, `FTREPNUM`, `VISITNUM`, `VISITDY`, `TAETORD`, `FTDY`, `FTTPTNUM` 为 Num） |
| 版本声明 | `SDTIGVER = 3.4`、`SDTMVER = 2.0` | Define-XML 头声明（v3.4 已取消域级版本号） |

**关于 `FTTPT`（时点）与 `FTREPNUM`（重复号）**：同一访视内可能有多个测试时点（如给药前、给药后 2 小时），用 `FTTPT`/`FTTPTNUM` 区分；同一时点内同一任务重复做多遍（如步行测 2 次取最快值），用 `FTREPNUM = 1, 2, ...` 区分。**时点回答“什么时候做”，重复号回答“同一时点做第几遍”。**

---

## 3. 38 个标准变量全量规范表（Variables Spec 直接抄）

### 3.1 功能分组速记导航（5 组共 38 个）

| 分组 | 包含变量 | 数量 |
|---|---|---:|
| ① 标识类（Identifier） | `STUDYID`、`DOMAIN`、`USUBJID`、`FTSEQ`、`FTGRPID`、`FTREFID`、`FTSPID` | 7 |
| ② 主题与分类（Topic / Synonym / Grouping） | `FTTESTCD`、`FTTEST`、`FTCAT`、`FTSCAT` | 4 |
| ③ 结果、状态与方法（Result / Variable / Record Qualifier） | `FTPOS`、`FTORRES`、`FTORRESU`、`FTSTRESC`、`FTSTRESN`、`FTSTRESU`、`FTSTAT`、`FTREASND`、`FTXFN`、`FTNAM`、`FTMETHOD` | 11 |
| ④ 标志与重复（Record Qualifier） | `FTLOBXFL`、`FTBLFL`、`FTDRVFL`、`FTREPNUM` | 4 |
| ⑤ 访视与时间（Timing） | `VISITNUM`、`VISIT`、`VISITDY`、`TAETORD`、`EPOCH`、`FTDTC`、`FTDY`、`FTTPT`、`FTTPTNUM`、`FTELTM`、`FTTPTREF`、`FTRFTDTC` | 12 |

### 3.2 官方物理顺序 38 变量逐字规范表（IG v3.4 Section 6.3.9.1，PDF p.319–320）

> 写 Excel Spec 想整列复制粘贴？直接打开：[FT_Variables_IG34.csv](../11_Spec模板库/FT_Variables_IG34.csv)（UTF-8 with BOM，Excel 双击不乱码）。

| # | Variable Name | 官方 Variable Label | Type | CT / Codelist / Format¹ | Role | Core | Spec 常用 Origin | 中文释义与 CDISC Notes 要点 |
|--:|---|---|---|---|---|---|---|---|
| 1 | `STUDYID` | Study Identifier | Char | — | Identifier | **Req** | Protocol | 研究唯一标识符；全库所有域一致。 |
| 2 | `DOMAIN` | Domain Abbreviation | Char | `FT` | Identifier | **Req** | Assigned | 域两字符缩写，固定填 `FT`。 |
| 3 | `USUBJID` | Unique Subject Identifier | Char | — | Identifier | **Req** | Derived | 跨该产品所有研究及申报全局唯一的受试者编号；须与 [[DM_人口学]] 一致。 |
| 4 | `FTSEQ` | Sequence Number | **Num** | — | Identifier | **Req** | Derived | 受试者内确保记录唯一的序号，可为任意有效数字。 |
| 5 | `FTGRPID` | Group ID | Char | — | Identifier | Perm | Assigned / Derived | 可选组标识，串联同受试者内一组相关记录（如 6MWT 的全部 6 分钟记录，用于关联 `SUPPFT`）。 |
| 6 | `FTREFID` | Reference ID | Char | — | Identifier | Perm | CRF / eDT | 可选内部或外部引用号（如设备流水号、测试表编号）。 |
| 7 | `FTSPID` | Sponsor-Defined Identifier | Char | — | Identifier | Perm | CRF / eDT | 申办方自定义标识符，如 CRF 测试页预印行号。 |
| 8 | `FTTESTCD` | Short Name of Test | Char | `*` | **Topic** | **Req** | CRF / eDT | 测试条目短名（≤8 字符，只能含字母/数字/下划线，不能以数字开头）；CT 按各测试独立发布。原文举例：`W250101`、`W25F0102`。 |
| 9 | `FTTEST` | Name of Test | Char | `*` | **Synonym Qualifier** | **Req** | CRF / eDT | 测试条目全名（≤40 字符，超长截短并将全文写入 study metadata）；CT 按各测试独立发布。原文举例：`W2501-25 Foot Walk Time`、`W25F-More Than Two Attempts`。 |
| 10 | `FTCAT` | Category | Char | `(FTCAT)` | Grouping Qualifier | **Req** | CRF / Assigned | 指定本条目所属的功能测试名称（`C115304`）；如 `25 FOOT WALK`、`SIX MINUTE WALK`。**Req，严禁为空**。 |
| 11 | `FTSCAT` | Subcategory | Char | — | Grouping Qualifier | Perm | CRF / Assigned | 对 `FTCAT` 的进一步细分（不由 CDISC CT 体系管控，按 QRS supplement 约定）。 |
| 12 | `FTPOS` | Position of Subject During Observation | Char | `(POSITION)` | Record Qualifier | Perm | CRF / eDT | 测试时受试者体位（如 `SUPINE`/`STANDING`/`SITTING`）。⚠️ 通用 QRS Assump 10 列出 `--POS` 一般不使用，仅在专属 supplement 明确要求时启用。 |
| 13 | `FTORRES` | Result or Finding in Original Units | Char | — | Result Qualifier | **Exp** | CRF / eDT | 原始接收或收集的测试结果。 |
| 14 | `FTORRESU` | Original Units | Char | `(UNIT)` | **Variable Qualifier** | Perm | CRF / eDT | 原始采集单位（`FTORRES` 的单位）；定性结果可空，故为 Perm。 |
| 15 | `FTSTRESC` | Result or Finding in Standard Format | Char | — | Result Qualifier | **Exp** | Derived / CRF | 标准格式或标准单位下的字符型结果（来自 `FTORRES`）；若为数值型结果，须同步填入 `FTSTRESN`。 |
| 16 | `FTSTRESN` | Numeric Result/Finding in Standard Units | **Num** | — | Result Qualifier | Perm | Derived | 标准格式下的数值型结果，从 `FTSTRESC` 转为数值；定性条目留空。 |
| 17 | `FTSTRESU` | Standard Units | Char | `(UNIT)` | **Variable Qualifier** | Perm | Derived / Assigned | `FTSTRESC` 与 `FTSTRESN` 使用的标准单位。 |
| 18 | `FTSTAT` | Completion Status | Char | `(ND)` | Record Qualifier | Perm | CRF / Assigned | 测试未做或**尝试了但未产生结果**；仅允许为空或 `"NOT DONE"`。 |
| 19 | `FTREASND` | Reason Not Done | Char | — | Record Qualifier | Perm | CRF / Assigned | 未做/未产生结果的原因，与 `FTSTAT = "NOT DONE"` 配合；**QRS 逻辑跳题亦须填本列**（4.5.1.2 例外）。 |
| 20 | `FTXFN` | External File Path | Char | — | Record Qualifier | Perm | Assigned / eDT | 外部文件路径（如原始记录/视频）。⚠️ 通用 QRS Assump 10 列出 `--XFN` 一般不使用，启用前核对 supplement。 |
| 21 | `FTNAM` | Vendor Name | Char | — | Record Qualifier | Perm | Assigned / eDT | 提供测试结果的供应商或实验室名称/标识。 |
| 22 | `FTMETHOD` | Method of Test or Examination | Char | **`(QRSMTHOD)`** | Record Qualifier | Perm | CRF / eDT | 测试或检查方法，绑定可扩展代码表 `(QRSMTHOD)`（`C158113`）。 |
| 23 | `FTLOBXFL` | Last Observation Before Exposure Flag | Char | `(NY)` | Record Qualifier | **Exp** | Derived | 操作性派生标志：标记 `RFXSTDTC` 之前最后一个非缺失结果（`"Y"` 或空）。 |
| 24 | `FTBLFL` | Baseline Flag | Char | `(NY)` | Record Qualifier | Perm | Derived | 申办方定义基线标志（`"Y"` 或空）；仅为向后兼容保留，权威基线在 ADaM。 |
| 25 | `FTDRVFL` | Derived Flag | Char | `(NY)` | Record Qualifier | Perm | Derived | 派生记录标志（`"Y"` 或空），用于申办方操作性派生的记录（如均值、操作派生小计/总分）。 |
| 26 | `FTREPNUM` | Repetition Number | **Num** | — | Record Qualifier | Perm | CRF / Derived | 同一测试在指定时间窗内的重复次数编号；第一次为 `1`，第二次为 `2`，依此类推。 |
| 27 | `VISITNUM` | Visit Number | **Num** | — | **Timing** | **Exp** | Protocol / Assigned | 临床访视编号（数值版），用于排序。 |
| 28 | `VISIT` | Visit Name | Char | — | **Timing** | Perm | Protocol / Assigned | 方案定义的临床访视名称。 |
| 29 | `VISITDY` | Planned Study Day of Visit | **Num** | — | **Timing** | Perm | Protocol / Derived | 基于 `DM.RFSTDTC` 的计划访视研究日（整数）。 |
| 30 | `TAETORD` | Planned Order of Element within Arm | **Num** | — | **Timing** | Perm | Protocol / Derived | 评估所属 Element 在 Arm 中的计划顺序。 |
| 31 | `EPOCH` | Epoch | Char | `(EPOCH)` | **Timing** | Perm | Derived | 评估日期时间所属的试验阶段。 |
| 32 | `FTDTC` | Date/Time of Test | Char | `ISO 8601 datetime or interval` | **Timing** | **Exp** | CRF / eDT | 功能测试的采集日期与时间。 |
| 33 | `FTDY` | Study Day of Test | **Num** | — | **Timing** | Perm | Derived | 相对 `DM.RFSTDTC` 的实际测试研究日（整数，无第 0 天）。 |
| 34 | `FTTPT` | Planned Time Point Name | Char | — | **Timing** | Perm | Protocol / CRF | 方案定义的计划时间点文字描述（如相对末次给药）。 |
| 35 | `FTTPTNUM` | Planned Time Point Number | **Num** | — | **Timing** | Perm | Protocol / Assigned | 计划时间点数值版，用于排序。 |
| 36 | `FTELTM` | Planned Elapsed Time from Time Point Ref | Char | `ISO 8601 duration` | **Timing** | Perm | Protocol / Assigned | 相对 `FTTPTREF` 的计划经过时长（ISO 8601 duration，如 `PT2H`，非时刻）。 |
| 37 | `FTTPTREF` | Time Point Reference | Char | — | **Timing** | Perm | Protocol / Assigned | `FTELTM`/`FTTPTNUM`/`FTTPT` 参照的固定时间点（如 `PREVIOUS DOSE`、`PREVIOUS MEAL`）。 |
| 38 | `FTRFTDTC` | Date/Time of Reference Time Point | Char | `ISO 8601 datetime or interval` | **Timing** | Perm | CRF / Derived | 固定参照点 `FTTPTREF` 的实际日期时间。 |

> **IG 原文表注说明**：¹ `*` 号表示变量可能受受控术语约束（按各功能测试独立维护 codelist）；圆括号 `(CODELIST)` 表示绑定 CDISC/NCI 官方代码表；**v3.4 规范表中已无 `FTEVAL` 与 `FTEVALID`**。

### 3.3 易混变量速查对照

| 易混对 | 核心区别 |
|---|---|
| `FTCAT` vs `FTTESTCD` | 整套测试名称（Req）vs 测试内具体条目（Req，`FTCAT` 内唯一） |
| `FTORRES` / `FTSTRESC` / `FTSTRESN` | 原始值 → 标准化字符值 → 标准化数值（定性条目 `FTSTRESN` 留空） |
| `FTORRESU` vs `FTSTRESU` | 原始单位 vs 标准单位（本域均为 Perm） |
| `FTSTAT` vs `FTREASND` | 完成状态（仅 `NOT DONE` 或空）vs 原因（含 QRS 逻辑跳题原因） |
| `FTREPNUM` vs `FTSEQ` | 业务上的“第几次试验”（1, 2…）vs 受试者内行序号 |
| `FTTPT` vs `FTREPNUM` | 什么时候测（计划时点）vs 同一时点测第几遍（重复号） |
| `FTLOBXFL` vs `FTBLFL` vs `FTDRVFL` | 暴露前最后非缺失（Exp）/ 申办方基线（Perm）/ 派生记录（Perm） |

---

## 4. 受控术语（CT）摘要与命名规则

| 变量 | Codelist Name | NCI Code | Extensible | 代表性提交值与使用要点 |
|---|---|---|---|---|
| `DOMAIN` | `DOMAIN` | `C66734` | Yes | 固定填 `FT` |
| `FTCAT` | `FTCAT`（Category of Functional Test） | `C115304` | Yes | 历史例见 `25 FOOT WALK`、`SIX MINUTE WALK`、`4 STAIR ASCEND`，实作见 §6.3；全研究写法必须唯一 |
| `FTTESTCD` / `FTTEST` | 按测试**独立发布**的 codelist | — | — | 见 CDISC CT 网页；遵循 QRS Naming Rules（如 `W250101`/`W2501-25 Foot Walk Time`、`SIXMW101`/`SIXMW1-Distance at 1 Minute`） |
| `FTMETHOD` | `QRSMTHOD`（QRS Method） | `C158113` | Yes | 可扩展，**切勿写成旧称 `(FTMETHOD)`**；提交值须对齐锁定版 CDISC CT（参见 [[CT_肿瘤与疗效_TU_TR_RS]] 中同表说明） |
| `FTPOS` | `POSITION` | `C71148` | Yes | `SUPINE`、`STANDING`、`SITTING`（默认一般不用，见 Assump 10） |
| `FTORRESU` / `FTSTRESU` | `UNIT` | `C71620` | Yes | 如 `m`、`sec`、`count`（见 [[CT_通用_基础受控术语]]） |
| `FTSTAT` | `ND` | `C66789` | No | 仅 `NOT DONE` 或空 |
| `FTLOBXFL` / `FTBLFL` / `FTDRVFL` | `NY` | `C66742` | No | **变量级约束**：仅允许 `Y` 或空（严禁填 `N`） |
| `EPOCH` | `EPOCH` | `C99079` | Yes | `SCREENING`、`RUN-IN`、`TREATMENT`、`FOLLOW-UP` |

> [!note] 版本号与 `FTCAT`
> QRS Shared Assumption 6：工具版本号通常由 QRS Terminology Team 体现在 `FTCAT` 值中；若某工具存在多版本且 `FTCAT` 未体现版本，应通知 QRS Terminology Team，**暂用 `FTGRPID` 标识**，并在 Define-XML Comments（VLM on `FTCAT`）中说明版本号与评分规则。

---

## 5. 核心 Assumptions 与官方 Examples 精讲

### 5.1 FT 专属 Assumptions（Section 6.3.9.1，PDF p.321）

1. **客观任务表现（非主观自评）**：功能测试**不是**受试者对平时完成任务能力的主观评价，而是**在特定场合下受试者执行任务表现的客观测量**。
2. **有书面方法、多为定量测量**：功能测试有明确的实施与分析文档，要求受试者完成特定活动并记录结果；多数为直接定量测量。原文典型示例：*Timed 25-Foot Walk*、*9-Hole Peg Test*、*Hauser Ambulation Index*。

### 5.2 QRS 共享 10 条 Assumptions（FT / QS / 临床分类 RS 通用，PDF p.321–323）

| # | 核心主题 | 官方规则与 Spec 落地要求 |
|---:|---|---|
| 1 | `--CAT` 与 `--TESTCD` | `--CAT` 存工具名（短名或全称均可，如 `4 STAIR ASCEND`）；参照 `(FTCAT)`/`(QSCAT)`/`(CCCAT)` 与 QRS Naming Rules；`--TESTCD`/`--TEST` 按各工具独立 codelist 发布。 |
| 2 | `--SCAT` 管控 | `--SCAT` **不在** CDISC Controlled Terminology 体系内，按各工具 QRS supplement 规定维护。 |
| 3 | 数值型标准响应 | 若 CRF 未印出文字选项对应的数字分值，仅当 CRF 说明、用户手册、工具专属网站或其他参考文档明确记录时，才在 SDTM 中填入数值标准化结果。 |
| 4 | 派生与总分/小计（`--DRVFL`） | ① **CRF 上列出**、**手册/文献中有**或 **eData 中已含**的小计/总分均视为**采集数据**并纳入工具 CT（eData 特例视为可扩展 CT，应申请增补；对数值响应做转换/插补后生成的总分一律放 **ADaM**）。<br>② **研究者手填**或**中心供应商/vendor 回传**的总分放 `--ORRES` 且 **`--DRVFL` 为空**；仅当由**申办方操作性后台派生**时，**`--DRVFL = "Y"`**（配合 Section 4.1.8.2 做 VLM 混合 `Origin`）。 |
| 5 | `--REPNUM` 编号 | 同一问题/任务重复多次时填写：第 1 次试验填 `1`，第 2 次填 `2`，依此类推。 |
| 6 | 版本号与元数据 | 优先由 QRS Terminology Team 将版本写入 `--CAT`；否则联系该团队，暂用 `--GRPID` 标注，并在 Define-XML Comments（VLM for `--CAT`）写明**工具版本**与**评分规则**。 |
| 7 | 超长文本处理 | `--TEST` >40 字符或 `--ORRES` >200 字符时，填入有意义的截短文本，全文写入 study metadata（及 aCRF 参照）。 |
| 8 | **禁用 `--EVAL`/`--EVALID`** | **`--EVAL` 与 `--EVALID` 严禁用于 SDTM QRS 数据建模！**（历史 CRF 含义混杂妨碍解读与合并分析）。确需评价者信息时改用 `SUPPFT`。 |
| 9 | 建模前必查 supplement | 所有标准 QRS supplement 由 CDISC SDS QRS Subteam 统筹发布（https://www.cdisc.org/standards/foundational/qrs），建模任何工具前必须先行核查。 |
| 10 | 一般不使用的限定词 | 一般**不使用**以下 17 个 Findings 限定词：`--POS`、`--BODSYS`、`--ORNRLO`、`--ORNRHI`、`--STNRLO`、`--STNRHI`、`--STNRC`（p.323 原印 `--STRNC`）、`--NRIND`、`--XFN`、`--LOINC`、`--SPEC`、`--SPCCND`、`--LOC`、`--FAST`、`--TOX`、`--TOXGR`、`--SEV`。（注：`FT` 规范表仍列 `FTPOS`/`FTXFN`，启用前须以专属 supplement 为准。） |

### 5.3 v3.4 新增：Section 4.5.1.2 两条 QRS 监管例外（PDF p.52，Appendix E p.454）

> [!warning] 写 FT Spec 最容易漏掉的两条监管例外！
> 1. **保留 CRF 全部条目记录**：一般发现类域若 CRF 缺失且未显式采集 `Yes/No` 或 `Done/Not Done`，**不建**缺失记录；但 **QRS 数据集（`FT`、`QS`、临床分类 `RS`）为例外**——监管机构可能要求保留 CRF 上的**全部条目记录**（未做/未完成项填 `FTSTAT = "NOT DONE"`）。
> 2. **逻辑跳题须填 `FTREASND`**：一般发现类域仅在 CRF 显式收集原因时才填 `--REASND`；但 **QRS 的逻辑跳题（logically skipped items）为例外**——必须填充 `FTREASND`（如 `LOGICALLY SKIPPED` 或按项目/监管约定说明跳过依据）。

### 5.4 官方 Example 1：6 分钟步行试验（`SIX MINUTE WALK`）+ `SUPPFT`〔IG p.323–324〕

演示受试者 `MS01-01` 在第 1 次访视完成 6 分钟步行试验，记录第 1～6 分钟累计步行距离（米），并在 `SUPPFT` 中通过 **`FTGRPID = 1`** 一次性关联“使用手杖（`CANE`）”这一测试条件：

**`ft.xpt`**

| STUDYID | DOMAIN | USUBJID | FTSEQ | FTGRPID | FTTESTCD | FTTEST | FTCAT | FTORRES | FTORRESU | FTSTRESC | FTSTRESN | FTSTRESU | FTBLFL | VISITNUM | FTDTC |
|---|---|---|---:|---|---|---|---|---|---|---|---|---|---|---:|---|
| STUDYX | FT | MS01-01 | 1 | 1 | SIXMW101 | SIXMW1-Distance at 1 Minute | SIX MINUTE WALK | 101 | m | 101 | 101 | m | Y | 1 | 2014-03-10 |
| STUDYX | FT | MS01-01 | 2 | 1 | SIXMW102 | SIXMW1-Distance at 2 Minutes | SIX MINUTE WALK | 201 | m | 201 | 201 | m | Y | 1 | 2014-03-10 |
| STUDYX | FT | MS01-01 | 3 | 1 | SIXMW103 | SIXMW1-Distance at 3 Minutes | SIX MINUTE WALK | 299 | m | 299 | 299 | m | Y | 1 | 2014-03-10 |
| STUDYX | FT | MS01-01 | 4 | 1 | SIXMW104 | SIXMW1-Distance at 4 Minutes | SIX MINUTE WALK | 396 | m | 396 | 396 | m | Y | 1 | 2014-03-10 |
| STUDYX | FT | MS01-01 | 5 | 1 | SIXMW105 | SIXMW1-Distance at 5 Minutes | SIX MINUTE WALK | 493 | m | 493 | 493 | m | Y | 1 | 2014-03-10 |
| STUDYX | FT | MS01-01 | 6 | 1 | SIXMW106 | SIXMW1-Distance at 6 Minutes | SIX MINUTE WALK | 597 | m | 597 | 597 | m | Y | 1 | 2014-03-10 |

**`suppft.xpt`**

| STUDYID | RDOMAIN | USUBJID | IDVAR | IDVARVAL | QNAM | QLABEL | QVAL | QORIG | QEVAL |
|---|---|---|---|---|---|---|---|---|---|
| STUDYX | FT | MS01-01 | FTGRPID | 1 | FTASSTDV | Assistance Device | CANE | CRF | INVESTIGATOR |

> [!tip] 为什么用 `IDVAR = FTGRPID` 而不是连写 6 条 `FTSEQ`？
> “使用手杖”是整次 6 分钟步行试验的**共同测试条件**。给同次测试的 6 条记录赋同一个 `FTGRPID = 1`，在 `SUPPFT` 只需写 **1 行**即可精确挂接全部 6 条记录（`SUPPFT` 中的 `QEVAL` 可记录评价者，因为主域已禁用 `FTEVAL`）。

---

## 6. Spec 撰写与 SAS 编程派生实战

### 6.1 编写 FT Spec 的 5 张表必检清单

| Spec 工作表 | 必检项 |
|---|---|
| **`Datasets`** | Dataset=`FT`、Label=`Functional Tests`、Class=`FINDINGS`、Structure=`One record per Functional Test finding per time point per visit per subject`、Keys 明确包含 `FTCAT`/`FTTESTCD`/`VISITNUM`/`FTTPTREF`/`FTTPTNUM`（及必要时的 `FTREPNUM`）。 |
| **`Variables`** | 按 38 列规范表参考（`Req` 必有非空、`Exp` 必有、`Perm` 依研究是否包含该项决定，勿误解为固定 38 列），**绝不包含 `FTEVAL`/`FTEVALID`**；`FTCAT`/`FTTESTCD`/`FTTEST` 为 Req，`FTORRES`/`FTSTRESC`/`FTLOBXFL`/`VISITNUM`/`FTDTC` 为 Exp；8 个 Num 变量类型正确。 |
| **`Methods`** | 写明 `FTCAT` 映射、`FTREPNUM` 编号规则、`FTORRES`→`FTSTRESC`/`FTSTRESN` 换算、`FTSTAT='NOT DONE'` 与逻辑跳题 `FTREASND` 填充策略、`FTLOBXFL`/`FTDY` 算法、以及 `SUPPFT` 中测试条件/辅助器具/评价者处理规则。 |
| **`CodeLists`** | 绑定 `(FTCAT)` `C115304`、`(QRSMTHOD)` `C158113`、`(UNIT)`、`(ND)`、`(NY)`、`(EPOCH)` 以及各测试专属 `FTTESTCD`/`FTTEST` codelist（锁定 CT 版本）。 |
| **`ValueLevel`** | 对 `FTCAT`（Comments 填测试版本与评分规则）、单位/类型混合的 `FTORRES`/`FTSTRESC`/`FTSTRESN`，以及**兼有采集项与派生总分时的 `Origin`**（Section 4.1.8.2）逐项定义 VLM。 |

### 6.2 实战扩展案例（T25FW 重复试验 + `NOT DONE` + 逻辑跳题 `FTREASND`）

设 `RFSTDTC = RFXSTDTC = 2024-03-01`；`VISITNUM = 1` 基线（`FTDY = -2`），`VISITNUM = 5` 第 24 周（`FTDY = 169`）。

| USUBJID | FTSEQ | FTCAT | FTTESTCD | FTTEST | FTORRES | FTORRESU | FTSTRESC | FTSTRESN | FTSTRESU | FTSTAT | FTREASND | FTREPNUM | FTLOBXFL | VISITNUM | VISIT | FTDTC | FTDY |
|---|---:|---|---|---|---|---|---|---:|---|---|---|---:|---|---:|---|---|---:|
| ABC-001-001 | 1 | 25 FOOT WALK | W250101 | W2501-25 Foot Walk Time | 5.2 | sec | 5.2 | 5.2 | sec | | | 1 | Y | 1 | BASELINE | 2024-02-28 | -2 |
| ABC-001-001 | 2 | 25 FOOT WALK | W250101 | W2501-25 Foot Walk Time | 5.0 | sec | 5.0 | 5.0 | sec | | | 2 | Y | 1 | BASELINE | 2024-02-28 | -2 |
| ABC-001-001 | 3 | 25 FOOT WALK | W25F0102 | W25F-More Than Two Attempts | N | | N | | | | | | Y | 1 | BASELINE | 2024-02-28 | -2 |
| ABC-001-001 | 4 | 25 FOOT WALK | W250101 | W2501-25 Foot Walk Time | 4.8 | sec | 4.8 | 4.8 | sec | | | 1 | | 5 | WEEK 24 | 2024-08-16 | 169 |
| ABC-001-001 | 5 | 25 FOOT WALK | W250101 | W2501-25 Foot Walk Time | | | | | | NOT DONE | SUBJECT REFUSED | 2 | | 5 | WEEK 24 | 2024-08-16 | 169 |
| ABC-001-001 | 6 | 25 FOOT WALK | W25F0102 | W25F-More Than Two Attempts | | | | | | NOT DONE | LOGICALLY SKIPPED | | | 5 | WEEK 24 | 2024-08-16 | 169 |

> **要点解读**：行 1–2 演示同一时点重复试验用 `FTREPNUM = 1/2` 区分（`FTLOBXFL` 按重复维度分别标记）；行 3 是定性条目，`FTSTRESN`/`FTSTRESU` 为空；行 5 是受试者拒绝；行 6 演示 **Section 4.5.1.2 逻辑跳题例外**（当主条件未满足导致子题跳过时，保留记录填 `FTSTAT = "NOT DONE"` + `FTREASND = "LOGICALLY SKIPPED"`）。

### 6.3 SAS 核心映射代码骨架

> 上文 `25 FOOT WALK`、`W250101` 属于历史示例写法。在 SDTM CT 2026-03-27 下，若确认量表和题项为 Timed 25-Foot Walk 对应的计时项，先将 `raw_cat`、`raw_testcd`、`FTTEST` 分别映射为 `T25FW`、`T25FW101`、`T25FW1-Time to Complete 25-Foot Walk`（后两者均对应 C115817）。下方代码只统一大小写，不能代替量表版本核对。

> 运行前先编译 [[06_日期时间与ISO8601]] §13.2 的 `%ig_time` 和 `%ig_pre`。核对时间精度、时区与同刻记录的顺序后再汇总。

```sas
/* 目的：构建符合 SDTMIG v3.4 的 FT 数据集（严禁包含 FTEVAL/FTEVALID） */
/* raw_ft 已带研究号、访视、重复号和计划时点。DM 在研究和受试者内唯一。 */
proc sort data=raw_ft out=ft_sorted;
    by studyid usubjid;
run;
proc sort data=dm(keep=studyid usubjid rfstdtc rfxstdtc) out=ft_dm;
    by studyid usubjid;
run;
data work.ft_base;
    length STUDYID $20 DOMAIN $2 USUBJID $40 FTGRPID $40
           FTTESTCD $8 FTTEST $40 FTCAT $60 FTSCAT $40
           FTORRES FTSTRESC $200 FTORRESU FTSTRESU $20
           FTSTAT $8 FTREASND $200 FTMETHOD $40
           FTLOBXFL FTDRVFL $1 VISIT $40 FTDTC $40;
    merge ft_sorted(in=a) ft_dm;
    by studyid usubjid;
    if a;

    call missing(ftdy,ftstresu);
    DOMAIN  = "FT";
    FTCAT   = upcase(strip(raw_cat));      /* 映射至 (FTCAT) C115304 */
    FTTESTCD = upcase(strip(raw_testcd));  /* ≤8 字符，遵循 QRS CT */

    /* 1. 未做/逻辑跳题：仅在明确未答或跳题时填 NOT DONE；有值时清理旧状态；待传数据留空待核 */
    if not missing(raw_orres) then do;
        call missing(FTSTAT, FTREASND);
        FTORRES  = strip(raw_orres);
        FTORRESU = strip(raw_orresu);
        FTSTRESC = strip(raw_orres);
        /* 仅纯数值字符串转换 FTSTRESN（避免不等号/定性文本报错） */
        if prxmatch('/^-?\d+(\.\d+)?$/', strip(FTSTRESC)) then do;
            FTSTRESN = input(FTSTRESC, best32.);
            FTSTRESU = FTORRESU;
        end;
        else call missing(FTSTRESN);
    end;
    else if skip_flag = 1 or upcase(strip(raw_stat)) = "NOT DONE" then do;
        FTSTAT = "NOT DONE";
        if skip_flag = 1 and missing(raw_reasnd) then FTREASND = "LOGICALLY SKIPPED";
        else FTREASND = upcase(strip(raw_reasnd));
        call missing(FTORRES, FTORRESU, FTSTRESC, FTSTRESN, FTSTRESU);
    end;
    else do;
        call missing(FTORRES, FTORRESU, FTSTRESC, FTSTRESN, FTSTRESU, FTSTAT, FTREASND);
    end;

    /* 2. 研究日 FTDY（无第 0 天；部分日期留空） */
    if index(strip(FTDTC), '/') = 0 and prxmatch('/^\d{4}-\d{2}-\d{2}(T\d{2}(:\d{2}(:\d{2}(\.\d+)?)?)?(Z|[+-]\d{2}:\d{2})?)?$/', strip(FTDTC)) and index(strip(rfstdtc), '/') = 0 and prxmatch('/^\d{4}-\d{2}-\d{2}(T\d{2}(:\d{2}(:\d{2}(\.\d+)?)?)?(Z|[+-]\d{2}:\d{2})?)?$/', strip(rfstdtc)) then do;
        _ftdt = input(substr(strip(FTDTC), 1, 10), ?? yymmdd10.);
        _rfdt = input(substr(strip(rfstdtc), 1, 10), ?? yymmdd10.);
        if not missing(_ftdt) and not missing(_rfdt) then
            FTDY = _ftdt - _rfdt + (_ftdt >= _rfdt);
    end;

    /* 3. FTLOBXFL 仅在暴露前非缺失记录上按分组排序后打标（此处先做筛选） */
    call missing(ftlobxfl);
    %ig_pre(ftdtc,ftstresc,_pre_exp)
    _src_ord=_n_;
run;
proc sort data=work.ft_base;
    by studyid usubjid ftcat fttestcd ftrepnum _pre_exp _obs_dt visitnum fttptnum _src_ord;
run;
data work.ft_flag;
    set work.ft_base;
    by studyid usubjid ftcat fttestcd ftrepnum _pre_exp;
    if _pre_exp and last._pre_exp then ftlobxfl='Y';
    drop _pre_exp _obs_dt _src_ord _ftdt _rfdt;
run;
```

---

## 7. 跨表一致性勾稽矩阵

| 关联域 | 关键勾稽规则（QC 必查） |
|---|---|
| [[DM_人口学]] | `FT.USUBJID ⊆ DM.USUBJID`；`FTDY` 依赖 `DM.RFSTDTC`；`FTLOBXFL` 依赖 `DM.RFXSTDTC`。 |
| [[SV_受试者访视]] | `VISITNUM`/`VISIT`/`VISITDY` 须在访视体系对齐；`FTDTC` 与对应访视日期合理吻合。 |
| [[QS_问卷]] | 同一概念（如步行能力）**主观问卷进 QS、客观任务成绩进 FT**，严禁重复放入两域或混用。 |
| [[RS_疾病反应与临床分类]] | 功能测试成绩进 FT；若据此做临床分级/反应判定（且有独立分类工具），分类结果进 RS。 |
| [[MK_肌肉骨骼系统发现]] | 常规独立握力/关节活动度进 MK；标准化功能测试组合内的项目按 QRS supplement 进 FT。 |
| [[NV_神经系统发现]] / [[PE_体格检查]] | 医生常规查体发现（肌力分级、步态正常）进 NV/PE；标准化任务表现成绩进 FT。 |
| [[VS_生命体征]] / [[LB_实验室检查]] | 6MWT 伴随采集的血压、心率、SpO2 进 VS（或血气进 LB），不塞进 FT。 |
| [[SUPP_补充限定]] | `SUPPFT` 的 `RDOMAIN = "FT"`，`IDVAR` 常用 `FTSEQ` 或 `FTGRPID`（如 `FTASSTDV = CANE`、测试条件、受影响情况、必要时的评价者信息）。 |
| [[FA_发现类About总论]] / [[RELREC_记录关系]] | 若需对某次测试补充发现类属性可用 FA；跨设备/域关联时用 RELREC。 |
| ADaM `ADFT` | 多次试验最快值/均值、量表派生变化量、权威基线（`ABLFL`）在 ADaM 派生，不污染 FT。 |

---

## 8. 常见错误清单、Pinnacle 21 核查与 cSDRG 解释模板

1. **保留已移除的 `FTEVAL`/`FTEVALID`**：v3.4 规范表已移除 `FTEVAL`，QRS Assump 8 明确禁用 `--EVAL`/`--EVALID`；真错，须删列（评价者确需提交放 `SUPPFT`）。
2. **`FTCAT` 为空或写法不统一**：Req 缺失触发 Error；同测试混写 `25 FOOT WALK`/`25-FOOT WALK` 会拆散分析。
3. **`FTTESTCD`/`FTTEST` 不符合 QRS CT**：自创超 8 字符、以数字开头、含连字符/空格，或 `FTTEST` >40 字符未截短。
4. **`FTMETHOD` 绑定错代码表名**：仍写旧称 `(FTMETHOD)` 而非 `(QRSMTHOD)`（`C158113`）。
5. **重复试验漏填 `FTREPNUM` 或从 0 开始/跳号**：引发重复主键警告（如 P21 Duplicate records），且无法区分第 1/2 次。
6. **删除未做项或漏填逻辑跳题 `FTREASND`**：违反 Section 4.5.1.2 两条 QRS 监管例外。
7. **`FTSTAT = "NOT DONE"` 与结果共存**：互斥错误；未做时 `FTORRES`/`FTSTRESC`/`FTSTRESN` 必须全空。
8. **将测试条件硬加为自定义列**：辅助器具、协助情况、环境干扰须放 `SUPPFT`。
9. **`FTLOBXFL` 同组出现多个 `Y`**。核对分组粒度、末条选择、旧标志清空和回并键。按 `FTREPNUM` 分组时各组可各有一个 `Y`。
10. **`FTDY` 出现 `0` 或部分日期强算；`FTDTC` 非 ISO 8601**：严格遵循无第 0 天规则。
11. **与 `QS`/`MK` 混淆**：把自评问卷放 FT，或未核查 QRS supplement 盲目归域。
12. **cSDRG 必写要点**：说明每套功能测试的 `FTCAT` 名称与版本、是否采用 CDISC 官方 QRS supplement 及 CT 版本、CRF 全条目保留与逻辑跳题 `FTREASND` 规则、重复试验 `FTREPNUM` 约定、`SUPPFT` 中测试条件/辅助器具/评价者记录方式、以及 **Define-XML VLM 混合 `Origin`**（如存在采集项与操作派生总分并存）。

---

## 9. SDTMIG v3.4 vs v3.3 完整差异对照

| 变更项 | SDTMIG v3.3 | SDTMIG v3.4 | 升级动作 |
|---|---|---|---|
| **变量总数** | 39 个（含 `FTEVAL`） | **38 个**（**移除 `FTEVAL`**） | 删除 `FTEVAL` 列及正文引用；评价者确有需要改放 `SUPPFT` |
| **禁用评价者** | 部分实践误填 `FTEVAL` | **QRS Assump 8 明令禁用 `--EVAL`/`--EVALID`** | 全面排查并清理 `FTEVAL`/`FTEVALID` |
| **`FTMETHOD` CT** | 旧版表述 | 明确绑定可扩展 **`(QRSMTHOD)`（`C158113`）** | 更新 Define-XML codelist 引用与名称 |
| **4.5.1.2 QRS 监管例外** | 无此两条明文例外 | **新增**：监管可能要求保留 CRF 全条目；**逻辑跳题须填 `FTREASND`** | 调整 ETL 不丢弃跳过行并补填 `FTREASND` |
| **ISO 格式描述** | 笼统 `ISO 8601` | 细化为 `ISO 8601 datetime or interval` / `ISO 8601 duration` | 更新 Spec 与 Define-XML 格式说明 |
| **域级版本号** | 有 | **取消**（Appendix E p.453） | Define-XML 声明 `SDTIGVER = 3.4` / `SDTMVER = 2.0` |
| **Section 3.2.1 笔误提示** | — | Key 表中 `TESTCD` 漏写前缀 `FT` | Spec 仍按 `FTTESTCD`（并按需补充 `FTCAT`/`FTREPNUM`）填写 |

---

## 10. 原文页码速查（`SDTMIG_v3.4.pdf`）

| 章节 / 内容 | PDF 页码 |
|---|---|
| 3.2.1 Dataset-level Metadata（FT 行，注意 `TESTCD` 笔误） | p.18 |
| 4.1.8.2 Origin Metadata for Records（VLM 混合 `Origin`） | p.26 |
| 4.5.1.2 Tests Not Done（新增两条 QRS 监管例外） | p.52 |
| 6.3.9 QRS Domains 总述 | p.318 |
| 6.3.9.1 FT Description & Specification（38 变量，无 `FTEVAL`） | p.319–320 |
| FT Assumptions（1–2）与 QRS Shared Assumptions（1–10） | p.321–323 |
| FT Example 1：6 分钟步行试验（`ft.xpt` + `suppft.xpt`） | p.323–324 |
| Appendix E：修订历史（4.5.1.2 例外与全局变更） | p.452–454 |

---

## 11. 进阶自测题（8 道，点击展开核对答案）

> [!question]- 题 1：SDTMIG v3.4 相比 v3.3，FT 域移除了哪个变量？如果研究确实收集了评价者信息，该放哪里？
> 移除了 **`FTEVAL`**（变量数 39 → 38）。QRS Shared Assumption 8 明确规定 **`--EVAL` 和 `--EVALID` 严禁用于 SDTM QRS 数据建模**；如确需提交评价者信息，应放在 **`SUPPFT`** 中。

> [!question]- 题 2：受试者完成“6 分钟步行试验”并用了一根手杖，这根手杖信息应该怎么建？为什么要给 6 行填同一个 `FTGRPID`？
> 手杖作为测试条件放 **`SUPPFT`**（`QNAM = FTASSTDV`, `QLABEL = Assistance Device`, `QVAL = CANE`, `QORIG = CRF`）。给该次测试的 6 条距离记录赋同一个 `FTGRPID = 1`，`SUPPFT` 用 `IDVAR = FTGRPID`, `IDVARVAL = 1` 即可 **1 行关联全部 6 条**。

> [!question]- 题 3：SDTMIG v3.4 的 `FTMETHOD` 绑定哪个官方代码表？NCI Code 是多少？
> 绑定可扩展代码表 **`(QRSMTHOD)`**，NCI Code 为 **`C158113`**（注意不是旧笔记里误写的 `(FTMETHOD)`）。

> [!question]- 题 4：Section 4.5.1.2 在 v3.4 中新增了哪两条针对 QRS 的监管例外？
> ① 监管机构可能要求 QRS 数据集（`FT`、`QS`、临床分类 `RS`）保留 **CRF 上的全部条目记录**（即使未显式问 Done/Not Done）；② **QRS 逻辑跳题（logically skipped items）须填充 `FTREASND`**。

> [!question]- 题 5：独立握力计测得的握力和“9-Hole Peg Test”分别应该放在哪个域？
> 常规独立握力计测得的握力按 IG 放 **[[MK_肌肉骨骼系统发现]]**（除非该握力属于某个有 QRS CT 的标准化功能测试组合，按 QRS supplement 进 FT）；**9-Hole Peg Test** 是典型的标准化精细操作功能测试，放 **FT**。

> [!question]- 题 6：同一访视同一时点做了 2 次 Timed 25-Foot Walk，能只靠 `FTSEQ` 区分吗？应该用哪个变量？
> **不能。** `FTSEQ` 只是行号；应使用 **`FTREPNUM`**（第一次填 `1`，第二次填 `2`，从 1 开始连续编号），分析取最快值/均值及 `FTLOBXFL` 分组都依赖它。

> [!question]- 题 7：FT 规范表中包含 `FTPOS` 和 `FTXFN`，但为什么 QRS Shared Assumption 10 又说它们一般不使用？
> 这是规范表与通用 QRS 假设之间的提醒：SDTMIG 保留了部分 Findings 通用变量以维持模型兼容，但对于 QRS 绝大多数标准工具，这 17 个限定词（含 `--POS`、`--XFN`、`--LOC` 等）一般不使用；**是否启用须以该工具的 CDISC QRS supplement 为准**。

> [!question]- 题 8：IG 3.4 Section 3.2.1 汇总表中 `FT` 的 Primary Key 存在什么印刷笔误？实际建模中如何设置 Key？
> 原文 p.18 漏写前缀印成了 `TESTCD`，实际应为 **`FTTESTCD`**；实务中存在多套测试及重复试验时，应进一步包含 **`FTCAT`** 与 **`FTREPNUM`**（即 `STUDYID, USUBJID, FTCAT, FTTESTCD, VISITNUM, FTTPTREF, FTTPTNUM, FTREPNUM`）。

---

## 相关笔记

- [[00_SDTM教程总索引]]
- [[03_域的分类与数据集结构]]
- [[04_变量角色与Core属性]]
- [[05_变量命名与派生规则]]
- [[06_日期时间与ISO8601]]
- [[07_受控术语与编码]]
- [[CT_通用_基础受控术语]]
- [[CT_肿瘤与疗效_TU_TR_RS]]
- [[QS_问卷]]
- [[RS_疾病反应与临床分类]]
- [[PE_体格检查]]
- [[MK_肌肉骨骼系统发现]]
- [[NV_神经系统发现]]
- [[DM_人口学]]
- [[SV_受试者访视]]
- [[VS_生命体征]]
- [[LB_实验室检查]]
- [[FA_发现类About总论]]
- [[SUPP_补充限定]]
- [[RELREC_记录关系]]
- [[09_DefineXML与Pinnacle21]]
- [[10_版本差异_v3.3与v3.4]]
