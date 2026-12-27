---
title: FA 发现类 About 总论（Findings About Events or Interventions）
updated: 2026-12-20
tags:
  - SDTM
  - SDTMIG34
  - 发现类About
  - FA
  - Findings About
  - Spec参考
category: 发现类About
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
related:
  - "[[00_SDTM教程总索引]]"
  - "[[SR_皮肤反应]]"
  - "[[08_关系结构总览_SUPP_RELREC_POOLDEF]]"
  - "[[AE_不良事件]]"
  - "[[CE_临床事件]]"
  - "[[MH_病史]]"
  - "[[EX_暴露]]"
  - "[[CM_合并用药]]"
  - "[[PR_操作与程序]]"
  - "[[SUPP_补充限定]]"
  - "[[RELREC_记录关系]]"
  - "[[DM_人口学]]"
created: 2026-12-06
---

# FA 发现类 About 总论（Findings About Events or Interventions）

> [!summary] 定位：写 FA（及自定义 Findings About 域）Spec 的单点参考手册（无需再翻 IG 3.4）
> - FA 是 Findings 通用观察类的特化结构——在标准 Findings 变量基础上**额外增加标志性变量 `--OBJ`**，用于存储无法放进事件/干预域主表或 `SUPP--` 的“关于某个事件或干预的附加发现”。
> - 本文档完整收录 **SDTMIG v3.4 Section 6.4.1–6.4.4（PDF 第 361–375 页）** 及引用章节（4.1.7 拆分规则 / 4.2.7.4 `--OBJ` 决策树 / 8.6.3 域辨析 / Appendix E p.457–458）的全部规范：**30 个标准变量 + 10 个常用追加变量**、**v3.4 关键修正 `FADTC` Core = `Exp`**、**6.4.1 三大准入标准（删除旧第 3/4 条）与 Points to Consider**、**6.4.2 拆分命名规则**、**6.4.3 独有变量**、**6 个官方案例（含 Ex2 病变计数新建模、Ex3 迁 MH、旧 Ex4 骨折迁 CE）**、**Spec/SAS 实战与 P21/cSDRG 对照**。
> - Excel 可直接复制粘贴的 Spec 模板：[FA_Variables_IG34.csv](../11_Spec模板库/FA_Variables_IG34.csv)（30 标准变量 + 10 允许追加通用变量）。

分类：发现类About ｜ 总索引：[[00_SDTM教程总索引]] ｜ 相关：[[SR_皮肤反应]]、[[AE_不良事件]]、[[CE_临床事件]]、[[MH_病史]]、[[SUPP_补充限定]]、[[RELREC_记录关系]]、[[08_关系结构总览_SUPP_RELREC_POOLDEF]]

---

## 1. FA 定位、三大准入准则与精准边界（6.4.1 & 8.6.3）

### 1.1 一句话理解 FA

事件类域（AE、CE、MH、DS……）和干预类域（EX、CM、PR……）的一行记录描述的是**“整个事件/整个干预作为一个整体”**。当数据描述的是**某个时间点/时间片上的快照或切片**、**需要多个 Findings 变量（如单位/方法）联合表达**、或需要保存**预设 AE 问询的阴性/未做答案**时，父域和 `SUPP--` 都装不下，就要使用 FA。

### 1.2 v3.4 三大准入准则（Section 6.4.1，p.361–363）

> [!important] v3.4 重大修订：6.4.1 从旧版 5 条准则精简为 3 条！
> SDTMIG v3.4 正式**删除了旧版第 3 条**（“父域无记录的数据”）和**旧版第 4 条**（“相关症状或治疗是否发生”）。“没有父记录”本身不再是进 FA 的理由，而“是否进 FA”必须严格用以下 3 条重新评估：

| 准则 | SDTMIG v3.4 原文要点 | 典型场景 | 案例对应 |
|---|---|---|---|
| **Criterion 1** | **与父事件/干预整体时点不同的数据**（different timing from event/intervention as a whole） | ① **Snapshot（快照）**：某个时间点的评估（用 `FADTC` + 时点，不用 `FAEVLINT`/`FAEVINTX`）；<br>② **Slice（切片）**：某段时间区间内的评估（用 `FADTC` + `FAEVLINT`/`FAEVINTX`）；<br>③ 多次发生的汇总（如过去 24h 呕吐次数 `NUMEPISD`）。 | Ex1（偏头痛 3 时点快照）、Ex5（GERD 24h 切片）、Ex6（AE 每访视最大严重程度） |
| **Criterion 2** | **需要超过 1 个变量表达的观测**（尤指需要 Findings 类变量如单位、方法） | 单个 `SUPP--` 记录只能挂在父记录上存一个 `QVAL` 文本；若必须同时保留“值 + 单位”或同类指标成组评估（如皮疹最长径 + `cm`/`IN` 及各类皮疹数量分级），需用 FA 一行表达。 | Ex2（注射部位皮疹直径与皮损计数区间） |
| **Criterion 3** | **预设不良事件（Pre-specified AE）的发生指示** | **AE 域只允许存放真实发生的事件**（不得存 `AEOCCUR = "N"` 或 `"NOT DONE"`）。所有预设 AE 问询的 `"Y"`、`"N"`、`"NOT DONE"` 答案均可存入 `FAAE`，支持直接计算发生率；每个 `"Y"` 在 AE 域均应有对应记录（`AEPRESP = "Y"`）。 | Ex4（预设头痛/呼吸道感染/恶心问询） |

> [!note] 被删除的两条旧准则该如何处理？（p.362–363）
> 1. **原“无父记录”准则已删除**：即使数据稀疏（例如入组标准里只收集了疾病诊断日期），只要符合事件/干预域标准变量，就应直接放入 `MH`（配合 `MHEVDTYP = "DIAGNOSIS"`）等父域；体检异常按 CDASH 最佳实践记入 MH 或 AE。**但反之，满足 Criterion 1–3 的 FA 记录本身允许没有父记录**（如 Ex5）。
> 2. **原“相关症状/治疗”准则已删除**：相关症状或治疗首先按它们自身属性评估——若满足 Criterion 1–3 则进 FA（`FAOBJ` 填症状名，用 `FACAT`/`FASCAT` 表达与主疾病的关系，如 Ex5）；否则直接进对应事件域（CE/AE/MH）或干预域（CM/PR）。

### 1.3 `FA` vs `SUPP--` 决策四问（Points to Consider，p.363）

当在 `SUPP--` 与 `FA` 之间拿不准时，按 IG v3.4 新增的 4 个问题逐项判断：

1. **是否有独立于父事件/干预的时间轴？** 若表示事件期间或之后的某项评估/动作，通常满足 Criterion 1 → **FA**；若事件是疾病里程碑（Disease Milestone）且需要 `RELMIDS` 关联（父记录不含 `RELMIDS`），只能放 **FA** 而不能放 `SUPP--`。
2. **是否有多个相关数据项需要成组阅读？** 若是，**FA** 可用 `FAGRPID`、`FACAT` 或 `FASCAT` 分组呈现。
3. **当前研究虽仅单项，但其他研究常采集其配套字段？** 例如“是否再激发（rechallenge）”，单项可放 `SUPP--`，但若后续还采集“何时、结果如何”，优先用 **FA** 保证跨研究结构统一。
4. **是否存在多个评估者（Multiple Evaluators）？** 若同一属性有多方评估意见，**FA** 更清晰且允许使用 `FAEVALID` 区分。

### 1.4 `FA` vs `SUPP--` vs `CE` vs `AE` vs `QRS` 边界总表（含 Section 8.6.3）

| 目标域 | 适用情形 | 关键判别特征（Sec 8.6.3，p.436–437） | 典型例子 |
|---|---|---|---|
| **`FA`** | 满足 Criterion 1–3 的“关于事件/干预的发现” | 有独立评估日期（`FADTC`）、需单位/方法/评估者、或为预设 AE 的 `Y/N/NOT DONE`；含 `FAOBJ` | 每访视 AE 严重程度、皮疹直径及皮损范围、预设 AE 清单阴性答案、GERD 24h 症状切片 |
| **`SUPP--`** | 依附于父记录的**单一非标属性**，与父记录同时点 | 无独立时间、无单位/标准值转换、仅给父记录补一段文本/代码说明（`QVAL`） | 骨折原因 `CECAUSE`/`MHCAUSE`、并发症标志 `CECPLIND`、晨僵日均持续时间 `MHAVDDUR` |
| **`AE`** | 真实发生、可报告的不良事件（作为整体） | 日志表（Log form）、有起止日期、verbatim 编码至 MedDRA；**绝不放 `N`/`NOT DONE`** | 头痛、注射部位皮疹本身、疫苗接种后反应原性事件 |
| **`CE`** | 不归类为 AE 的临床事件（作为整体） | 描述整个事件（含发生与否、起止日期、位置/侧别、是否需治疗）；可存 `CEOCCUR = "N"` | 偏头痛事件主记录、**研究期骨折事件**（IG v3.4 从 FA 迁至 CE Ex3） |
| **`MH`** | 入组前/基线既往病史（作为整体） | 基线收集，描述入组前整体情况；可用 `MHEVDTYP` 标诊断日 | 既往骨折、类风湿关节炎病史及基线症状（IG v3.4 Ex3 已迁至 MH） |
| **`QS`/`FT`/`RS`** | 符合 CDISC QRS 标准的量表/问卷/功能测试 | 即使内容问的是“症状”，只要属标准量表/评分工具，优先归 **QRS** 域而非 FA | 标准疼痛/抑郁量表（仅用 VAS 格式本身不自动归 QRS，需核对 CDISC QRS 清单） |
| **`LB`/`VS`/`EG` 等** | 独立的标准 Findings 检查 | **严禁向标准 Findings 域添加 `--OBJ`**！一个域要么是 Findings，要么是 Findings About | 体温 38.9℃ 进 `VS`（用 `RELREC` 关联发热 `AE`），不放 `FA` |

---

## 2. 数据集级元数据、官方 Keys 与拆分命名规则（6.4.2）

### 2.1 `Datasets` 表标准元数据

| 元数据属性 | 标准取值 | 备注 |
|---|---|---|
| Dataset Name | `FA`（或拆分名如 `FACE`/`FAMH`/`FAAE`/`FACM`） | ≤4 字符（预留 `SUPP` + 4 字符 = 8 字符上限） |
| Filename | `fa.xpt`（或 `face.xpt`/`faae.xpt` 等） | SAS Transport V5 小写 |
| Dataset Label | `Findings About Events or Interventions` | ≤40 字符（IG p.365） |
| Class | `FINDINGS ABOUT` | Findings 通用类特化 |
| Structure | `One record per finding, per object, per time point, per visit per subject` | 每受试者、每对象、每时点、每访视、每项发现一行 |
| Purpose | `Tabulation` | 制表数据集 |
| Repeating | `Yes` | 同一受试者多行 |
| IsReferenceData | `No` | 受试者级数据 |
| **官方 Keys（p.19）** | `STUDYID, USUBJID, FATESTCD, FAOBJ, VISITNUM, FATPTREF, FATPTNUM` | 自然键（若无时点则实际按 `FASEQ` 区分唯一） |
| 配套数据集 | `SUPPFA`（拆分时为 `SUPPFACE`/`SUPPFAAE` 等） | 拆分时 `RDOMAIN` **仍填 `"FA"`** |
| 标准变量总数 | **30 个** | **Req 7 / Exp 4 / Perm 19**；**Char 24 / Num 6**（`FASEQ`、`FASTRESN`、`VISITNUM`、`VISITDY`、`TAETORD`、`FADY` 为 Num） |

### 2.2 Findings About 的三种组织与拆分命名规则（Section 6.4.2 & 4.1.7）

| 方式 | 物理数据集名 | `DOMAIN` 值 | 变量前缀 | `FASEQ` 规则 | `SUPP--` 与 `RELREC` 规则 |
|---|---|---|---|---|---|
| **方式 1：单一 FA 域** | `fa.xpt` | `"FA"` | `FA` | `USUBJID` 内唯一 | `suppfa.xpt`（`RDOMAIN = "FA"`）；可用 `FACAT`/`FASCAT` 区分主题 |
| **方式 2：按父域拆分（Split FA）** | `FA` + 父域 2 字符（如 `face.xpt`、`famh.xpt`、`faae.xpt`、`facm.xpt`）；即使全研究只有 1 个有父域的 FA 表也可采用 | **仍为 `"FA"`** | **仍为 `FA`** | **必须在 `USUBJID` 内跨所有拆分文件全局唯一**（绝不可各自从 1 重编） | 拆分 `suppface.xpt`、`suppfamh.xpt`，其 `RDOMAIN` **仍写 `"FA"`**；但数据集级 **`RELREC.RDOMAIN` 允许写到 4 字符**（如 `"FACE"`、`"CE"`）以区分目标拆分表 |
| **方式 3：独立自定义 2 字符域代码** | 如 `sr.xpt`（或自定义代码，不以 `FA` 开头） | 自定义代码（如 `"SR"`） | 对应 2 字符代码（如 `SR`） | `USUBJID` 内唯一 | 完整遵守全部 FA 规则：**不可向标准 Findings 域加 `--OBJ`**；一旦含 `--OBJ` 即为 Findings About 域且每条必填 |

> [!tip] 拆分 `FA` 的 `Perm` 变量规则（Section 4.1.7 #5）
> 某个拆分表（如 `faae.xpt`）使用的 `Perm` 变量（如 `FAEVINTX`、`FACOLSRT`），**不需要**在另一个拆分表（如 `face.xpt`）中强行保留。

---

## 3. 30 个标准变量全量规范表 + 允许追加变量（Variables Spec 直接抄）

### 3.1 30 个标准变量（SDTMIG v3.4 p.365–366 逐字核对）

| # | Variable | Variable Label | Type | Controlled Terms / Format | Role | Core | CDISC Notes 与说明 |
|---|---|---|---|---|---|---|---|
| 1 | `STUDYID` | Study Identifier | Char | | Identifier | Req | Unique identifier for a study. 全库一致。 |
| 2 | `DOMAIN` | Domain Abbreviation | Char | `FA` | Identifier | Req | 固定 `"FA"`；**拆分数据集时仍写 `"FA"`**。 |
| 3 | `USUBJID` | Unique Subject Identifier | Char | | Identifier | Req | 跨研究全局唯一，必须存在于 [[DM_人口学]]。 |
| 4 | `FASEQ` | Sequence Number | Num | | Identifier | Req | 受试者内唯一；**拆分 FA 时须跨文件唯一**。 |
| 5 | `FAGRPID` | Group ID | Char | | Identifier | Perm | 绑定同一受试者、同域内的一组相关记录。 |
| 6 | `FASPID` | Sponsor-Defined Identifier | Char | | Identifier | Perm | 申办方自定义编号（如 CRF 行号/系统 ID）；常抄父域 `--SPID` 配合 RELREC。 |
| 7 | `FATESTCD` | Findings About Test Short Name | Char | `(FATESTCD)` | Topic | Req | ≤8 字符（字母/数字/下划线，不以数字开头）；通用及多治疗领域 CT。若对应父域 Qualifier，沿用该变量名（`SEV`/`OCCUR`/`TOXGR`）。 |
| 8 | `FATEST` | Findings About Test Name | Char | `(FATEST)` | Synonym Qualifier | Req | ≤40 字符；如 `Severity/Intensity`、`Occurrence`、`Occurrence Indicator`。 |
| 9 | `FAOBJ` | Object of the Observation | Char | | Record Qualifier | Req | **FA 独有标志变量，每条必填**。描述被测事件/干预对象（如 `Acne`、`VOMIT`、`Injection Site Rash`）。 |
| 10 | `FACAT` | Category for Findings About | Char | `*` | Grouping Qualifier | Perm | 相关记录分类，如 `GERD`、`PRE-SPECIFIED AE`、`MIGRAINE SYMPTOMS`。 |
| 11 | `FASCAT` | Subcategory for Findings About | Char | `*` | Grouping Qualifier | Perm | `FACAT` 的进一步细分。 |
| 12 | `FAORRES` | Result or Finding in Original Units | Char | | Result Qualifier | Exp | 原始采集结果（字符型）。 |
| 13 | `FAORRESU` | Original Units | Char | `(UNIT)` | Variable Qualifier | Perm | 原始单位。**注意：FA 为 Perm，SR 为 Exp**。 |
| 14 | `FASTRESC` | Character Result/Finding in Std Format | Char | | Result Qualifier | Exp | 标准化字符结果（如 `NONE`/`NEG` 统一为 `NEGATIVE`）；数值结果亦须同步写入 `FASTRESN`。 |
| 15 | `FASTRESN` | Numeric Result/Finding in Standard Units | Num | | Result Qualifier | Perm | 标准化数值结果。**FA 为 Perm，SR 为 Exp**；区间值如 `>10` 留空。 |
| 16 | `FASTRESU` | Standard Units | Char | `(UNIT)` | Variable Qualifier | Perm | 标准单位。**FA 为 Perm，SR 为 Exp**。 |
| 17 | `FASTAT` | Completion Status | Char | `(ND)` | Record Qualifier | Perm | 仅填 `NOT DONE` 或空；`FAORRES` 非空时必须为空。 |
| 18 | `FAREASND` | Reason Not Performed | Char | | Record Qualifier | Perm | 未执行原因（如 `Subject refused`），配合 `FASTAT = "NOT DONE"` 使用。 |
| 19 | `FALOC` | Location of the Finding About | Char | `(LOC)` | Record Qualifier | Perm | 临床评估解剖部位，如 `ARM`。 |
| 20 | `FALAT` | Laterality | Char | `(LAT)` | Variable Qualifier | Perm | 侧别：`RIGHT`、`LEFT`、`BILATERAL`。 |
| 21 | `FALOBXFL` | Last Observation Before Exposure Flag | Char | `(NY)` | Record Qualifier | Perm | `RFXSTDTC` 之前最后一条非缺失观测标志；仅限 `"Y"` 或空。 |
| 22 | `FABLFL` | Baseline Flag | Char | `(NY)` | Record Qualifier | Perm | 仅向后兼容；权威分析基线标志在 ADaM；仅限 `"Y"` 或空。 |
| 23 | `FAEVAL` | Evaluator | Char | `(EVAL)` | Record Qualifier | Perm | 主观评估者角色（`INVESTIGATOR`、`ADJUDICATION COMMITTEE`、`VENDOR`）；客观/派生数据应为空。 |
| 24 | `VISITNUM` | Visit Number | Num | | Timing | Exp | 临床访视编号（排序用；已入官方 Keys）。 |
| 25 | `VISIT` | Visit Name | Char | | Timing | Perm | 方案定义访视名称。 |
| 26 | `VISITDY` | Planned Study Day of Visit | Num | | Timing | Perm | 计划访视研究日（相对 `DM.RFSTDTC`）。 |
| 27 | `TAETORD` | Planned Order of Element within Arm | Num | | Timing | Perm | 臂内元素计划顺序。 |
| 28 | `EPOCH` | Epoch | Char | `(EPOCH)` | Timing | Perm | 阶段：`SCREENING`、`TREATMENT`、`FOLLOW-UP`。 |
| 29 | **`FADTC`** | Date/Time of Collection | Char | `ISO 8601 datetime or interval` | Timing | **`Exp` ★** | **v3.4 关键修正**：Core 由 `Perm` 升为 **`Exp`**（与 Findings 类其他域保持一致，Appendix E p.457）。 |
| 30 | `FADY` | Study Day of Collection | Num | | Timing | Perm | 采集实际研究日（相对 `DM.RFSTDTC`，无第 0 天）。 |

### 3.2 允许追加的常用通用变量（Assumption 6 & 官方案例示范）

IG Assumption 6 明确允许向 FA 追加任意 Identifier、Timing 或 Findings 通用限定词（**但明确排除 `--BODSYS`、`--MODIFY`、`--SEV`、`--TOXGR`**）。下表列出 FA 规范表未内置、但在 SDTM v2.0 与 IG 官方案例中高频使用的 10 个追加变量：

| 追加变量 | Variable Label | Type | Format / CT | Role | 来源与用途说明 |
|---|---|---|---|---|---|
| `FALNKID` | Link ID | Char | | Identifier | SDTM 通用 Identifier（类似 `DA`/`OE` 的 `--LNKID`）；**FA 30 列规范表未内置**，若项目用 `--LNKID` 替代/补充 `FASPID` 做 `RELREC` 关联，可按 Assumption 6 追加。 |
| `FALNKGRP` | Link Group | Char | | Identifier | SDTM 通用 Identifier；配合 `RELREC` 做多对一分组关联。 |
| `FACOLSRT` | Collected Summary Result Type | Char | `(COLSTYP)` | **Variable Qualifier** | **Ex6（p.375）直接使用**，取值如 `"MAXIMUM"`，说明采集值为评估区间内的汇总类型（按 SDTM v2.0 根变量 `--COLSRT` 为 `Variable Qualifier`；若同时启用建议置于 `FAORRESU` 之后、`FASTRESC` 之前）。 |
| `FAEVALID` | Evaluator Identifier | Char | `*` | Variable Qualifier | **Sec 6.4.1（p.363）提及**，多评估者时区分具体评估者身份。 |
| `FATPT` | Planned Time Point Name | Char | | Timing | **Ex1（p.368–369）使用**，如 `"5M PRE-DOSE"`、`"30M POST-DOSE"`。 |
| `FATPTNUM` | Planned Time Point Number | Num | | Timing | **官方 Keys（p.19）包含**；`FATPT` 的数值排序键。 |
| `FAELTM` | Planned Elapsed Time from Time Point Ref | Char | `ISO 8601 duration` | Timing | **Ex1 使用**，如 `"-PT5M"`、`"PT30M"`、`"PT90M"`。 |
| `FATPTREF` | Time Point Reference | Char | | Timing | **官方 Keys（p.19）包含**；如 `"DOSING"`。 |
| `FAEVLINT` | Evaluation Interval | Char | `ISO 8601 duration` | Timing | **Ex5（p.373–374）使用**，如 `"-PT24H"`（Slice 评估）。 |
| `FAEVINTX` | Evaluation Interval Text | Char | | Timing | **Ex4 & Ex6（p.372, 375）使用**，如 `"SINCE LAST VISIT"`。 |

---

## 4. 受控术语（CT）与代码表摘要

| 变量 | Codelist / 格式 | 代表性值 / 约束规则 |
|---|---|---|
| `FATESTCD` / `FATEST` | `(FATESTCD)` / `(FATEST)` | v3.4 新增通用 codelist，并与多治疗领域 CT 并存（p.365 & App E p.457）。沿用父域 Qualifier：`OCCUR`（`Occurrence Indicator`）、`SEV`（`Severity/Intensity`）、`TOXGR`（`Toxicity Grade`）；常见测量项：`LDIAM`、`VOL`、`NUMEPISD`、`MACRNG`、`PAPRNG`、`VESRNG`、`PUSRNG`、`SCBRNG`、`SCRRNG`。 |
| `FAORRESU` / `FASTRESU` | `(UNIT)` | 如 `cm`、`IN`、`mm`、`mL`。无单位项目留空。 |
| `FASTAT` | `(ND)` | 封闭代码表：仅 `NOT DONE` 或空。 |
| `FALOC` / `FALAT` | `(LOC)` / `(LAT)` | `ARM`、`FOREARM` 等；侧别 `RIGHT`、`LEFT`、`BILATERAL`。 |
| `FALOBXFL` / `FABLFL` | `(NY)` | 仅限 `"Y"` 或空（**严禁填 `"N"`**）。 |
| `FAEVAL` | `(EVAL)` | `INVESTIGATOR`、`ADJUDICATION COMMITTEE`、`VENDOR`。 |
| `EPOCH` | `(EPOCH)` | `SCREENING`、`TREATMENT`、`FOLLOW-UP`（与 `SE`/`TA` 一致）。 |
| `FADTC` | `ISO 8601 datetime or interval` | 如 `2024-03-12`、`2024-03-12T09:30`。 |

---

## 5. 官方 Assumptions（1–6）与独有变量（4.2.7.4 & 6.4.3）

### 5.1 FA 独有变量与 `4.2.7.4` `--OBJ` 决策树（p.34 & p.364）

- **唯一标志**：`--OBJ` 是 Findings About 区别于标准 Findings 域的唯一标志变量，与 `FATESTCD` 共同构成观测语义（`FATESTCD` = 测什么属性，`FAOBJ` = 在哪个事件/干预对象上测），两者均为 `Req`。
- **沿用父域 Qualifier 名**：当收集的数据正好对应父域某个 Qualifier 变量（如 `--OCCUR`、`--SEV`、`--TOXGR`）但因时点不同而进入 FA 时，`FATESTCD` 应直接取该变量去掉前缀后的名称（`OCCUR`、`SEV`、`TOXGR`），`FATEST` 取对应 Label（`Occurrence Indicator`、`Severity/Intensity`、`Toxicity Grade`）。注意：**这绝不代表所有 `SEV`/`OCCUR` 都进 FA**——整体属性仍留在父域。
- **v3.4 新增 Section 4.2.7.4（p.34）`--OBJ` 赋值决策树**（针对事件/干预名称为 `"Other, specify"` 自由文本收集时的场景，精确还原官方 Figure）：

```mermaid
flowchart TD
    A["Findings About 数据：事件或干预名称以自由文本/Other, specify 收集"] --> B{"Parent record exists?<br/>（存在父记录吗？）"}
    B -->|Yes| C{"Topic variable coded?<br/>（父域 Topic 变量已编码吗？）"}
    B -->|No| D{"Name of event or intervention coded?<br/>（事件或干预名称已编码吗？）"}
    C -->|Yes| E["Populate --OBJ with --DECOD<br/>（填父域 --DECOD，如 AEDECOD = Nausea）"]
    C -->|No| F["Populate --OBJ with topic variable value<br/>（填父域 --TERM 或 --TRT 原文）"]
    D -->|Yes| G["Populate --OBJ with coded value<br/>（填字典编码后的值）"]
    D -->|No| H["Populate --OBJ with verbatim value<br/>（填自由文本原文）"]
```

> [!note] 关联提醒（`--OBJ` 不能替代 `RELREC`）
> IG Assumption 5a 强调：**仅靠 `FAOBJ` 不足以建立父子记录关系**，因为父域中同一受试者可能存在多条相同 `--TERM`/`--DECOD`/`--TRT` 的记录。

### 5.2 FA – Assumptions 1–6（p.366–367）

| # | 核心规则要点 |
|---|---|
| **1** | FA 遵循 Findings 通用观察类的全部性质与惯例。 |
| **2** | 域选型参考 Section 6.4.1（FA 三大准则）及 Section 8.6.3（干预/事件/发现/发现 About 辨析表）。 |
| **3** | 拆分命名参考 Section 6.4.2（单一 FA / 拆分 `FAxx` / 自定义 2 字符域）。 |
| **4** | 当 FA 表示事件/干预部分时点的属性（如 `OCCUR`、`SEV`、`TOXGR`）时，`FATESTCD`/`FATEST` 应与父域对应变量名和 Label 一致（见 6.4.3）；**4a（v3.4 新增）**：部分心血管事件/干预 Findings About 与其应答代码表关系参见官方 **CV Codetable**。 |
| **5** | 若数据采集建立了 FA 与事件/干预记录的关系，应在 **`RELREC`** 中表达；**5a**：单靠 `FAOBJ` 不足以建立关联（父域可能有同名多条）。 |
| **6** | 允许按需添加任意 Identifier、Timing 或 Findings 通用限定词，但**一般不应使用：`--BODSYS`、`--MODIFY`、`--SEV`、`--TOXGR`**（严重程度/毒性分级必须作为观测值放入 `FATESTCD`，严禁建列 `FASEV`/`FATOXGR`）。 |

---

## 6. 官方 Examples 1–6 精读（p.367–375）

| Example | 数据集与主题 | 核心建模演示点（必看 v3.4 变更！） |
|---|---|---|
| **Example 1**（p.367–369） | `ce.xpt` + `ex.xpt` + `face.xpt` + `relrec.xpt`<br>偏头痛症状日记 | 给药前 5 分钟（`-PT5M`）、给药后 30/90 分钟（`PT30M`/`PT90M`）3 个 **Snapshot** 时点。`FAOBJ = "Migraine"` 记 `SEV`；各伴随症状（`Sensitivity To Light`/`Sound`/`Nausea`/`Aura`）作 `FAOBJ` 记 `OCCUR`；`FACAT = "MIGRAINE SYMPTOMS"`；`RELREC` 为数据集级 `CE.CESPID (ONE) ↔ FA.FASPID (MANY)`。 |
| **Example 2**（p.369–370） | `ae.xpt` + `faae.xpt` + `relrec.xpt`<br>注射部位皮疹评估 | ★ **v3.4 重大建模变更**：不再将组件病变（Macules/Papules）当作 `FAOBJ`！所有指标均以 **`FAOBJ = "Injection Site Rash"`** 为对象，`LDIAM`（最长径，`FAORRESU = "IN"`）与 6 项皮损分类计数区间 **`MACRNG`/`PAPRNG`/`VESRNG`/`PUSRNG`/`SCBRNG`/`SCRRNG`**（如 `"26 to 100"`，无 `FASTRESN`）全部作 `FATESTCD`！`RELREC` 用 `AE.AESPID (ONE) ↔ FA.FASPID (MANY)`。 |
| **Example 3**（p.371–372） | `mh.xpt` + `suppmh.xpt`<br>类风湿关节炎病史 | ★ **v3.4 迁出 FA 示例**：因仅在基线收集且针对过去 6 个月整体（`MHEVLINT = "-P6M"`），症状发生与严重程度**不再放 FA，改放 `MH`**（`MHEVDTYP = "DIAGNOSIS"`）；晨僵日均持续时间无法用 `MHDUR`（整体持续时间）表示，改放 **`SUPPMH`**（`QNAM = "MHAVDDUR"`, `QVAL = "PT1H30M"`）。 |
| **Example 4**（p.372–373） | `faae.xpt` + `ae.xpt`<br>预设关注 AE（Headache/RI/Nausea） | **Criterion 3 样板**：每次访视均记录 `"Y"`/`"N"`/`FASTAT="NOT DONE"`，`FAEVINTX = "SINCE LAST VISIT"`。阳性结果在 `AE` 有完整记录（`AEPRESP = "Y"`）。因 CRF 未收集具体关联号，**本例未生成 `RELREC`**。 |
| **Example 5**（p.373–374） | `face.xpt`<br>GERD 每日症状测量 | **Slice（24h 时间片）样板**：无父 CE 记录；`FAEVLINT = "-PT24H"`；`NUMEPISD = ">10"` 保留在 `FASTRESC` 而 **`FASTRESN` 留空**；若某天呕吐 `OCCUR = "N"`，则不建 `VOL`/`NUMEPISD`/`SEV` 行；未评估则建 `OCCUR` + `FASTAT = "NOT DONE"`。 |
| **Example 6**（p.374–375） | `ae.xpt` + `faae.xpt` + `relrec.xpt`<br>AE 每访视最大严重程度 | **AE 与 FA 协同典范**：`AE.AESEV` 由各访视最大值汇总派生（如 `Nausea` 全程最大 `MODERATE`）；`FAAE` 记各访视结果（`FAOBJ = "Nausea"` 取自 `AEDECOD`、`FACOLSRT = "MAXIMUM"`、`FAEVINTX = "SINCE LAST VISIT"`）。`RELREC` 用 `AE.AESPID (ONE) ↔ FA.FASPID (MANY)`。 |

> [!important] 旧版 Example 4（骨折事件）去哪了？
> SDTMIG v3.3 中的 FA Example 4（骨折事件）已在 **v3.4 彻底从 FA 移除**，修订后迁入 **Section 6.2.3 Clinical Events（CE）Example 3（PDF p.152–155）**：研究前骨折进 `MH`、研究期骨折及并发症进 `CE`（`CEGRPID` 串联）、骨折原因/并发症指示进 `SUPPMH`/`SUPPCE`（`MHCAUSE`/`CECAUSE`/`MHCPLIND`/`CECPLIND`）、治疗措施进 `PR` 并通过 `RELREC` 关联！

---

## 7. 易混概念与实战辨析

1. **`FAOBJ` vs `FATESTCD` vs `FAORRES`**：
   - `FAOBJ` = **在谁身上测**（名词性对象，如 `Injection Site Rash`、`Nausea`）；
   - `FATESTCD` = **测什么属性**（如 `LDIAM`、`MACRNG`、`SEV`、`OCCUR`）；
   - `FAORRES` = **测出什么值**（如 `2.5`、`26 to 100`、`MODERATE`、`Y`）。
2. **Snapshot（快照）vs Slice（切片）**：
   - Snapshot：用 `FADTC` + `FATPT`/`FATPTNUM`/`FAELTM`/`FATPTREF`（**不用** `FAEVLINT`/`FAEVINTX`）；
   - Slice：用 `FADTC` + `FAEVLINT`（ISO duration，如 `"-PT24H"`）或 `FAEVINTX`（文本，如 `"SINCE LAST VISIT"`）。
3. **关联键选型：`FASPID` vs `FALNKID`/`FALNKGRP`**：
   - FA 30 列标准规范表含 **`FASPID` + `FAGRPID`**，**不含 `FALNKID`/`FALNKGRP`**。
   - 若直接遵循 IG FA 官方案例（Ex1/2/6），推荐用 **`FASPID` ↔ 父域 `--SPID` + `RELREC`**；若全研究统一采用 `LNKID` 关联体系，则按 Assumption 6 追加 `FALNKID`/`FALNKGRP` 并在 Define-XML 中说明。
4. **“成分属性”优先归入 `FATESTCD`**：参照 v3.4 Ex2 新思维——皮疹的“红斑/斑疹数量区间”是皮疹本身的属性，优先设为 `FAOBJ = "Injection Site Rash"` + `FATESTCD = "MACRNG"`；不要把同一事件无故拆成一堆 `FAOBJ`（如旧版的 `Macules`/`Papules`）。

---

## 8. Spec 撰写与 SAS 编程派生实战手册

### 8.1 编写 FA Spec 的 5 张表必检清单

| Spec 工作表 | 必检项 |
|---|---|
| **`Datasets`** | 明确单表 `FA` 还是拆分（`FAAE`/`FACE`/`FAMH` 等）；拆分时 `DOMAIN` 仍为 `"FA"`，Label 统一 `Findings About Events or Interventions`，Keys 参照官方 `STUDYID, USUBJID, FATESTCD, FAOBJ, VISITNUM, FATPTREF, FATPTNUM`。 |
| **`Variables`** | 30 个标准变量顺序严格对齐；**确认 `FADTC` Core = `Exp`（v3.4！）**；按需追加 `FATPT*`/`FAELTM`/`FAEVLINT`/`FAEVINTX`/`FACOLSRT`/`FAEVALID`/`FALNKID`；严禁出现 `FASEV`/`FATOXGR`/`FABODSYS`。 |
| **`Methods`** | 写清 `FAOBJ` 抄父域 `--DECOD` 还是 `--TERM`/`--TRT`（引用 Sec 4.2.7.4）、`FASEQ` 跨拆分文件全局唯一算法、`FASTRESC`/`FASTRESN` 单位换算与区间留空规则、`FALOBXFL`/`FADY`/`EPOCH` 派生逻辑。 |
| **`CodeLists`** | 绑定 `(FATESTCD)`/`(FATEST)`（注明所属通用/治疗领域 CT）、`(UNIT)`、`(ND)`、`(LOC)`、`(LAT)`、`(NY)`、`(EVAL)`、`(EPOCH)`。 |
| **`ValueLevel`** | 对不同 `FATESTCD` 定义精确的值级元数据（如 `SEV` 的 CT 范围、`LDIAM` 单位及长度、`OCCUR` 仅 `Y`/`N`）。 |

### 8.2 SAS 核心派生模板（含拆分 FA 全局 `FASEQ` 与单位/区间安全处理）

```sas
/* 1. FASTRESC / FASTRESN 安全转换：区间或含比较符（如 ">10", "26 to 100"）绝不硬塞 FASTRESN */
data fa_base;
    length fastresc $200 fastresu $40;
    set raw_fa;
    fastresc = upcase(strip(faorres));

    /* 阴性结果标准化示例 */
    if fastresc in ('NEG', 'NONE', 'NEGATIVE') then fastresc = 'NEGATIVE';

    /* 仅当为纯数字且无比较符/区间时转换为 FASTRESN */
    if prxmatch('/^[+-]?\d+(\.\d+)?$/', strip(fastresc)) then do;
        fastresn = input(strip(fastresc), best32.);
        /* 示例：长度单位从 cm / IN 统一换算为 mm */
        if upcase(strip(faorresu)) = 'CM' then do;
            fastresn = round(fastresn * 10, 0.001);
            fastresc = strip(put(fastresn, best32.));
            fastresu = 'mm';
        end;
        else if upcase(strip(faorresu)) in ('IN', 'INCH') then do;
            fastresn = round(fastresn * 25.4, 0.001);
            fastresc = strip(put(fastresn, best32.));
            fastresu = 'mm';
        end;
        else if not missing(faorresu) then fastresu = faorresu;
    end;
    else do;
        call missing(fastresn);
        if missing(faorres) and missing(fastat) then call missing(fastresu);
    end;

    /* 2. FASTAT = NOT DONE 互斥保护 */
    if fastat = 'NOT DONE' then call missing(faorres, faorresu, fastresc, fastresn, fastresu);

    /* 3. FADY 计算（无第 0 天） */
    if index(strip(fadtc), '/') = 0 and prxmatch('/^\d{4}-\d{2}-\d{2}(T\d{2}(:\d{2}(:\d{2}(\.\d+)?)?)?(Z|[+-]\d{2}:\d{2})?)?$/', strip(fadtc)) and index(strip(rfstdtc), '/') = 0 and prxmatch('/^\d{4}-\d{2}-\d{2}(T\d{2}(:\d{2}(:\d{2}(\.\d+)?)?)?(Z|[+-]\d{2}:\d{2})?)?$/', strip(rfstdtc)) then do;
        _fadt = input(substr(strip(fadtc), 1, 10), ?? yymmdd10.);
        _rfdt = input(substr(strip(rfstdtc), 1, 10), ?? yymmdd10.);
        if not missing(_fadt) and not missing(_rfdt) then
            fady = _fadt - _rfdt + (_fadt >= _rfdt);
    end;
run;

/* 4. 拆分 FA 时跨文件生成 USUBJID 内全局唯一 FASEQ */
/* raw_fa 已用 _src 标记来源。若分别处理多个来源，在此 SET 中并列列出
   各标准化表，统一编号后按 _src 拆回物理数据集。 */
data fa_all;
    set fa_base;
run;
proc sort data=fa_all;
    by studyid usubjid _src faobj fatestcd visitnum fadtc;
run;

data fa_seq;
    set fa_all;
    by studyid usubjid;
    if first.usubjid then faseq = 1;
    else faseq + 1;
run;
```

---

## 9. 与其他域的跨表一致性勾稽矩阵

| 关联域 | 关键勾稽规则（QC 必查） |
|---|---|
| [[DM_人口学]] | `FA.USUBJID ⊆ DM.USUBJID`；`FADY` 与 `DM.RFSTDTC` 对齐；`FALOBXFL = "Y"` 为 `DM.RFXSTDTC` 前最后非缺失值。 |
| [[AE_不良事件]] | 预设 AE 在 `FAAE` 中 **`FAORRES = "Y"`** 的记录应在 `AE` 中有对应发生记录（`AEPRESP = "Y"`）；`FAOBJ` 与 `AEDECOD`（已编码）或 `AETERM`（未编码）逐字一致；分时点 `SEV` 的最大值与 `AE.AESEV` 口径一致（Ex6）。 |
| [[CE_临床事件]] / [[MH_病史]] | 若存在父记录，`FAOBJ` 与 `--DECOD`/`--TERM` 一致；父子关联通过 `FASPID ↔ --SPID`（或 `FASEQ ↔ --SEQ`）+ `RELREC` 显式建立。 |
| [[EX_暴露]] / [[CM_合并用药]] / [[PR_操作与程序]] | 给药剂量/途径/起止时间只存干预域，不在 FA 重复；`FAOBJ` 对应 `--DECOD` 或 `--TRT`；疫苗反应原性事件不进 [[SR_皮肤反应]]，按 AE/FAAE 处理。 |
| [[SUPP_补充限定]] | 拆分 FA 的补充表命名 `SUPPFACE`/`SUPPFAAE`，其 **`RDOMAIN` 仍为 `"FA"`**；父域单一非标属性留在父域 `SUPP--` 而非强塞进 FA。 |
| [[RELREC_记录关系]] | 数据集级关系可写 4 字符 `RDOMAIN`（如 `"FACE"`、`"FAAE"`），记录级关系 `RDOMAIN = "FA"` 并提供 `USUBJID` 与 `IDVARVAL`；拆分 FA 用 `--SPID` 关联时须确保跨拆分文件唯一。 |
| [[SR_皮肤反应]] | SR 是独立域代码版的 Findings About（`DOMAIN = "SR"`、`SROBJ`、`SRTESTCD`），过敏原皮肤激发试验进 SR，一般注射部位反应/AE 分时点评估进 `FAAE`。 |
| [[LB_实验室检查]] / [[VS_生命体征]] / [[EG_心电图检查]] | 独立客观检查进标准 Findings 域，**严禁给 LB/VS/EG 加 `--OBJ`**；关联事件时用 `RELREC`。 |
| [[BE_生物样本事件]] / [[BS_生物样本发现]] / [[GF_基因组学发现]] / [[CP_细胞表型发现]] | 生物样本与组学/细胞表型数据走对应专域并用 `--REFID`/`RELSPEC` 关联，不把 `FAOBJ` 当作样本 ID。 |
| [[QS_问卷]] / [[FT_功能测试]] / [[RS_疾病反应与临床分类]] | 标准量表/功能测试/疗效分类进 QRS 域，不进 FA。 |

---

## 10. 常见错误清单 + Pinnacle 21 核查对照与 cSDRG 解释模板

| 检查点（编号与级别以目标 P21 规则库为准） | 原因说明 | 正确做法 / cSDRG 处理 |
|---|---|---|
| `SD0056`（缺 `FAOBJ` 列）或 `SD0002`（该列某行为空） | `FAOBJ` 为 `Req`，漏填或误把结果填进 `FAOBJ` | 每条必填被测事件/干预名词对象，严格按 `4.2.7.4` 决策树取值。 |
| `FADTC` 缺列或日期未填（`SD0057` 仅检查 Exp 缺列，行值另查） | 仍按 v3.3 当作 `Perm` 未导出或留空 | **v3.4 中 `FADTC` 已升为 `Exp`**！必须保留列并尽量填充实际采集日期。 |
| 序号唯一性检查点（`FASEQ` 重复；具体规则号以目标 P21 规则库为准） | 拆分 `face.xpt`/`faae.xpt` 各自从 1 开始编号 | **真错，必改**。必须在 `USUBJID` 内跨所有拆分文件全局唯一编号。 |
| `DOMAIN` 误写 `"FACE"`/`"FAAE"` | 将物理数据集名误写入 `DOMAIN` 或 `SUPPFA.RDOMAIN` | **真错，必改**。`DOMAIN` 及 `SUPP--.RDOMAIN` 必须写 `"FA"`（仅数据集级 `RELREC.RDOMAIN` 允许 4 字符）。 |
| `FASTAT = "NOT DONE"` 却有结果 | 互斥逻辑违反 | `FASTAT = "NOT DONE"` 时结果及单位列全空；有结果时 `FASTAT` 必空。 |
| `FASTRESN` 塞入区间中点 | 把 `">10"` 或 `"26 to 100"` 强行转数值 | **真错，必改**。保留在 `FAORRES`/`FASTRESC`，`FASTRESN` 留空。 |
| 新增 `FASEV`/`FATOXGR`/`FABODSYS` | 把父域 Qualifier 错当 FA 列 | 删除自定义列；严重程度/毒性分级用 `FATESTCD = "SEV"`/`"TOXGR"` 行表达。 |
| `CT2002`（`FATESTCD` 不在通用 CT） | 使用了研究特定或治疗领域 CT 中尚未收录的短名 | **核查是否已在治疗领域 CT**；若属合法申办方扩展，需在 Define-XML 中标注并在 cSDRG 说明扩展依据。 |
| `FALOBXFL`/`FABLFL` 填 `"N"` | 误用 `(NY)` 双值 | 仅允许 `"Y"` 或空。 |
| 仅凭 `FAOBJ` 未建 `RELREC` | 以为对象名相同即完成关联 | 同名事件可能多条，必须配合 `FASPID`（或 `FASEQ`）在 `RELREC` 中显式声明关联。 |

---

## 11. SDTMIG v3.4 vs v3.3 完整差异清单（Appendix E p.457–458）

| 变更项 | SDTMIG v3.3 | SDTMIG v3.4 | Spec 升级动作 |
|---|---|---|---|
| **章节与域标题** | Findings About | 增加 **"Events or Interventions"** 全称 | 更新 `Datasets` 表与 Define-XML 描述。 |
| **`FADTC` Core** | **`Perm`** | **`Exp` ★**（与 Findings 其他域对齐） | **必改**：Spec 中将 `FADTC` Core 升为 `Exp` 并确保导出。 |
| **6.4.1 准入准则** | 5 条准则 | **删除旧第 3 条（无父记录）与第 4 条（相关症状/治疗）**；保留 3 条并补充详细示例与 **`Points to Consider` 4 问** | 重审项目数据落域（如既往病史诊断日改放 `MH` + `MHEVDTYP`）。 |
| **4.2.7.4 `--OBJ` 决策树** | 无此小节 | **新增 4.2.7.4 `"Specify" Values for --OBJ` 决策树图** | 在 Methods 中写明 `"Other, specify"` 时 `--OBJ` 的 4 分支取值逻辑。 |
| **6.4.3 说明补充** | 容易误解每条 FA 必须有父记录 | 明确说明 **FA 记录不一定有父记录**；`--OBJ` 匹配规则仅适用于存在父记录时 | 澄清无父记录场景的映射规范。 |
| **6.4.4 `FATESTCD`/`FATEST` Notes** | 仅指向治疗领域 CT | 增加指向 **FATEST/FATESTCD 通用代码表**（2021-11 发布） | 复核 CT 版本与 Define-XML codelist 绑定。 |
| **Assumption 4a** | 无 | **新增 4a**：指向心血管 **CV Codetable** | 心血管研究参考官方 CV Codetable。 |
| **官方案例大改** | 旧 Ex4 骨折在 FA；Ex2 以病变作 `FAOBJ`；Ex3 RA 在 FA；两个相似 GERD 例 | ① **骨折迁至 `CE` Ex3**；② **Ex2 改为 `FAOBJ="Injection Site Rash"` + `MACRNG/PAPRNG...` 计数区间**；③ **Ex3 RA 迁至 `MH` + `SUPPMH`（`MHAVDDUR`）**；④ 删除冗余 GERD 例，增加模拟 eCRF、`AESPID`、`FACOLSRT`、`FAEVINTX`、`RELREC` | 按新版 Ex1–6 更新皮疹、病史及 AE 严重程度映射设计。 |
| **Section 8.6.3** | 标题无 Interventions；无 QRS 辨析行 | 标题补充 **"Interventions"**；新增 **`QRS` vs `FA`** 辨析行及 log form 说明 | 按新版 8.6.3 区分问卷量表与 FA。 |

全库级版本变更见 [[10_版本差异_v3.3与v3.4]]。

---

## 12. 原文页码速查与进阶自测题

### 12.1 原文页码速查（`SDTMIG_v3.4.pdf`）

| 内容 | PDF 页码 |
|---|---|
| FA 官方 Keys（`STUDYID, USUBJID, FATESTCD, FAOBJ, VISITNUM, FATPTREF, FATPTNUM`） | 19 |
| Splitting Domains 拆分规则（Section 4.1.7） | 23–24 |
| `"Specify" Values for --OBJ` 决策树图（Section 4.2.7.4） | 34 |
| 6.4.1 何时使用 FA（三大准则 + 删除说明 + Points to Consider） | 361–363 |
| 6.4.2 命名与拆分 FA（`FACE`/`FAMH`/`FAAE`/自定义域） | 363–364 |
| 6.4.3 FA 独有变量（`--OBJ`、`OCCUR`/`SEV`/`TOXGR`） | 364 |
| 6.4.4 FA 变量规范表（30 个标准变量） | 365–366 |
| FA Assumptions 1–6 | 366–367 |
| FA Examples 1–6（偏头痛、皮疹新建模、RA 迁 MH、预设 AE、GERD 切片、AE 每访视最大严重程度） | 367–375 |
| 迁移参考：骨折事件新示例（CE Section 6.2.3 Example 3） | 152–155 |
| 域辨析表（Section 8.6.3，含 QRS vs FA） | 436–437 |
| Appendix E（v3.4 相对 v3.3 修订历史，6.4 段落） | 457–458 |

### 12.2 进阶自测题（8 题，点击展开答案）

> [!question]- 题 1：SDTMIG v3.4 中，FA 的 `FADTC` 变量 Core 属性是什么？相对 v3.3 有什么变化？
> **v3.4 中为 `Exp`（Expected）**；v3.3 中曾为 `Perm`。调整是为了与 Findings 类其他域保持一致（Appendix E p.457）。

> [!question]- 题 2：把 FA 按父域拆成 `face.xpt` 和 `faae.xpt` 时，`DOMAIN`、`SUPPFACE.RDOMAIN`、`RELREC.RDOMAIN`、`FASEQ` 分别要遵守什么硬规则？
> - `face.xpt` 与 `faae.xpt` 的 `DOMAIN` **仍填 `"FA"`**，变量前缀仍为 `FA`；
> - `suppface.xpt`/`suppfaae.xpt` 的 `RDOMAIN` **仍填 `"FA"`**；
> - 数据集级 `RELREC.RDOMAIN` **允许写到 4 字符**（如 `"FACE"`、`"FAAE"`）以精确指明关系两端；
> - **`FASEQ` 必须在 `USUBJID` 内跨所有拆分文件全局唯一**，严禁各文件从 1 重编。

> [!question]- 题 3：SDTMIG v3.4 为什么删除了 6.4.1 中原来的第 3 条（“父域无记录”）和第 4 条（“相关症状/治疗”）？
> 因为数据稀疏或没有父记录本身不应决定数据是否进 FA（只要符合事件/干预域标准变量，如疾病诊断日，就应放进 `MH` 并填 `MHEVDTYP`）；相关症状/治疗也应先按其自身特征对照 Criterion 1–3 评估。

> [!question]- 题 4：按 v3.4 Section 4.2.7.4 决策树，如果 CRF 的 `"Other, specify"` 字段收集了某个事件名称并生成了 FA 记录，什么时候 `FAOBJ` 填 `--DECOD`？什么时候填原文？
> - **有父记录且父域 Topic 已编码/受 CT 约束** → 填父域 **`--DECOD`**；
> - **有父记录但未编码** → 填父域 **`--TERM` 或 `--TRT`**；
> - **无父记录但该名称已编码** → 填**编码值**；
> - **无父记录且未编码** → 填 **verbatim 原文**。

> [!question]- 题 5：按 v3.4 FA Example 2 新建模思路，注射部位皮疹每次访视收集最长直径（`2.5 IN`）和斑疹数量区间（`26 to 100`），`FAOBJ` 和 `FATESTCD` 怎么填？`FASTRESN` 填什么？
> 两条记录的 `FAOBJ` **统一填 `"Injection Site Rash"`**（不再把 `Macules` 当 `FAOBJ`）。`FATESTCD` 分别为 `LDIAM`（`FAORRES = "2.5"`, `FAORRESU = "IN"`, `FASTRESC = "2.5"`, `FASTRESU = "IN"`）和 `MACRNG`（`FAORRES = "26 to 100"`, `FASTRESC = "26 to 100"`）。**区间值 `"26 to 100"` 的 `FASTRESN` 必须留空**。

> [!question]- 题 6：SDTMIG v3.3 中放在 FA 的“骨折事件（Example 4）”在 v3.4 放哪里了？
> 已从 FA 移除并迁至 **Section 6.2.3 Clinical Events（CE）Example 3（p.152–155）**：既往骨折放 `MH`、研究期骨折及并发症放 `CE`（`CEGRPID` 分组）、骨折原因与并发症指示放 `SUPPMH`/`SUPPCE`、治疗操作放 `PR` 并用 `RELREC` 关联。

> [!question]- 题 7：可以在 `lb.xpt` 里新增一列 `LBOBJ` 来说明某次血常规是“针对发热 AE 做的”吗？
> **严禁！** IG 6.4.2 明确规定：**`--OBJ` 不能添加到标准 Findings 域**。一个域要么是 Findings 域，要么是 Findings About 域；`LB` 记录与 `AE` 的关系必须通过 **`RELREC`** 表达。

> [!question]- 题 8：FA 30 列标准规范表里有 `FALNKID`/`FALNKGRP` 吗？如果研究需要用 `RELREC` 关联父域怎么处理？
> **标准 30 列规范表中不含 `FALNKID`/`FALNKGRP`**。标准做法是用 **`FASPID` 抄父域 `--SPID`**（或用 `FASEQ`），在 `RELREC` 中声明关系（如 `AE.AESPID (ONE) ↔ FA.FASPID (MANY)`）。如项目确需统一使用 `LNKID` 体系，可按 Assumption 6 追加通用 Identifier 变量 `FALNKID`/`FALNKGRP` 并在 Define-XML 中申报。

---

## 相关笔记

- [[00_SDTM教程总索引]]
- [[03_域的分类与数据集结构]]
- [[04_变量角色与Core属性]]
- [[05_变量命名与派生规则]]
- [[06_日期时间与ISO8601]]
- [[07_受控术语与编码]]
- [[08_关系结构总览_SUPP_RELREC_POOLDEF]]
- [[SR_皮肤反应]]
- [[AE_不良事件]]
- [[CE_临床事件]]
- [[MH_病史]]
- [[EX_暴露]]
- [[CM_合并用药]]
- [[PR_操作与程序]]
- [[SUPP_补充限定]]
- [[RELREC_记录关系]]
- [[DM_人口学]]
- [[LB_实验室检查]]
- [[VS_生命体征]]
- [[EG_心电图检查]]
- [[QS_问卷]]
- [[FT_功能测试]]
- [[RS_疾病反应与临床分类]]
- [[BE_生物样本事件]]
- [[BS_生物样本发现]]
- [[GF_基因组学发现]]
- [[CP_细胞表型发现]]
- [[09_DefineXML与Pinnacle21]]
- [[10_版本差异_v3.3与v3.4]]
