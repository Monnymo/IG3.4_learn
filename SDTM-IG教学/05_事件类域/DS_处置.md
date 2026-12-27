---
title: DS 处置（Disposition）
tags:
  - SDTM
  - SDTMIG34
  - 事件类
  - DS
  - Spec参考
category: 事件类域
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
related:
  - "[[00_SDTM教程总索引]]"
  - "[[CT_事件类_AE与DS受控术语]]"
  - "[[DM_人口学]]"
  - "[[AE_不良事件]]"
  - "[[DD_死亡详情]]"
  - "[[SS_受试者状态]]"
  - "[[SE_受试者元素]]"
  - "[[SV_受试者访视]]"
  - "[[TA_试验臂]]"
  - "[[EX_暴露]]"
  - "[[DV_方案偏离]]"
  - "[[IE_未满足入排标准]]"
  - "[[SUPP_补充限定]]"
  - "[[RELREC_记录关系]]"
created: 2026-12-06
updated: 2026-12-20
---

# DS 处置（Disposition）

> [!summary] 定位：写 DS Spec 的单点参考手册（无需再翻 IG 3.4）
> - DS 是受试者的“研究状态流水账”——知情同意、随机化、各阶段/各药物完成或退出、失访、死亡、揭盲，各占一行；它是 **[[DM_人口学]] 参考日期（`RFICDTC`/`RFPENDTC`/`DTHDTC`/`DTHFL`）的直接源头**。
> - 本文档完整收录 **SDTMIG v3.4 Section 6.2.4（PDF 第 155–167 页）** 及 **Appendix E（p.455–456）** 的全部元数据、**16 个标准变量逐字规范**（突出 **v3.4 Core 修正：`DSDY` 改为 `Perm`、`DSSTDY` 改为 `Exp`**）、**`DS Codetable` 联动机制**、**6 条 Assumptions**（重点：**Assumption 5 多重退出原因是 Section 4.2.8.1 多值拆行的例外！**）、**11 个官方 Examples**、**Spec/SAS 实战与全链路勾稽矩阵**。
> - 完整官方受控术语表见配套文档：[[CT_事件类_AE与DS受控术语]]（含 `DSCAT` `C74558`、`NCOMPLT` `C66727`、`PROTMLST` `C114118`、`OTHEVENT` `C150811`）。
> - Excel 可直接复制粘贴的 Spec 模板：[DS_Variables_IG34.csv](../11_Spec模板库/DS_Variables_IG34.csv)（16 标准变量 + 1 示例借用变量 `TAETORD`）｜ [AE_DS_CodeLists_IG34.csv](../11_Spec模板库/AE_DS_CodeLists_IG34.csv)。

分类：事件类域 ｜ 总索引：[[00_SDTM教程总索引]] ｜ 配套码表：[[CT_事件类_AE与DS受控术语]] ｜ 相关：[[DM_人口学]]、[[AE_不良事件]]、[[DD_死亡详情]]、[[SS_受试者状态]]、[[SE_受试者元素]]、[[SUPP_补充限定]]、[[RELREC_记录关系]]

---

## 1. DS 定位与边界（放什么 / 不放什么）

DS（Disposition，处置）通过 **`DSCAT`** 将受试者的时间点事件分为三大类：

| `DSCAT` | 中文含义 | 典型 `DSDECOD` | 对应官方代码表 |
|---|---|---|---|
| `DISPOSITION EVENT` | 处置事件（研究参与或治疗完成/退出） | `COMPLETED`、`ADVERSE EVENT`、`DEATH`、`LOST TO FOLLOW-UP`、`WITHDRAWAL BY SUBJECT`、`PROGRESSIVE DISEASE` | `NCOMPLT`（`C66727`） |
| `PROTOCOL MILESTONE` | 方案规定的时间点里程碑 | `INFORMED CONSENT OBTAINED`、`RANDOMIZED`、`ENROLLED` | `PROTMLST`（`C114118`） |
| `OTHER EVENT` | 非方案要求且不在其他域的重要事件 | `TREATMENT UNBLINDED` | `OTHEVENT`（`C150811`）/ 申办方术语 |

| ✅ 放 DS | ❌ 不放 DS（应放哪里） |
|---|---|
| 所有进入研究受试者（含筛败者）的知情同意、随机里程碑 | 不良事件本身 → [[AE_不良事件]]（DS 只记“因 AE 退出/停药”） |
| 每个 Epoch 或整项研究的参与处置（`DSSCAT = STUDY PARTICIPATION`） | 方案偏离本身 → [[DV_方案偏离]]（DS 只记“因偏离终止”） |
| 单药或多药研究中每个治疗的完成/停止（`STUDY TREATMENT` / 药名） | 未满足的具体入排标准 → [[IE_未满足入排标准]] |
| 死亡这一处置终止事件（`DSDECOD = DEATH`） | 死亡原因、地点、尸检等详情 → [[DD_死亡详情]] |
| 治疗揭盲（`DSCAT = OTHER EVENT`） | 长期存活随访中的“存活/失联状态评估” → [[SS_受试者状态]] |
| | 每日给药与剂量区间 → [[EX_暴露]] |
| | 维持盲态（无状态变化，不是事件） → **不建记录** |

> [!note] DS 没有 `DSENDTC`，也不是“一人一行”
> - **粒度**：每个处置状态或方案里程碑一行（一个受试者通常 2–10 条以上）。
> - **时间点语义**：DS 全部记录都是**时间点事件**，所以**只有 `DSSTDTC`（发生日）和 `DSDTC`（收集日），没有 `DSENDTC`**。

---

## 2. 数据集级元数据与物理结构（Datasets Spec 直接抄）

### 2.1 `Datasets` 表标准元数据

| 元数据属性 | 标准取值 | 备注 |
|---|---|---|
| Dataset Name | `DS` | 域缩写大写 |
| Filename | `ds.xpt` | SAS Transport V5 文件名小写 |
| Dataset Label | `Disposition` | ≤40 字符 |
| Class | `EVENTS` | 事件类域 |
| Structure | `One record per disposition status or protocol milestone per subject` | 每个受试者的每个处置状态或方案里程碑一行 |
| Purpose | `Tabulation` | 制表数据集 |
| Repeating | `Yes` | 同一受试者通常多条 |
| IsReferenceData | `No` | 受试者级数据 |
| Primary Keys | `STUDYID`, `USUBJID`, `DSDECOD`, `DSSTDTC` | 取自 IG 3.4 `ALL_Datasets` 结构 Key；行唯一性另由 `DSSEQ` 保证 |
| 排序建议 | `USUBJID`, `DSSEQ`（或 `USUBJID`, `DSSTDTC`） | |
| 配套数据集 | `SUPPDS`（`suppds.xpt`） | 如次要退出原因 `DSTERM1`/`DSDECOD1` |
| 标准变量总数 | **16 个** | **Req 6 / Exp 3 / Perm 7**；**Char 13 / Num 3** |

### 2.2 允许追加的常见变量（Assumption 6 & Example 11）

| 变量名 | 官方 Variable Label | Type | Role | 来源依据 | 精确插入位置 |
|---|---|---|---|---|---|
| `TAETORD` | `Planned Order of Element within Arm` | Num | Timing | IG 3.4 **Example 11**（p.167）借用 | `DSSCAT` 之后、`EPOCH` 之前 |

> Assumption 6 说明：可按需添加任意 Identifier、Timing 变量或适用 Events 限定词，但明确列出了 24 个**通常不应使用**的限定词（见第 5 节）。

---

## 3. 16 个标准变量全量规范表（Variables Spec 直接抄）

### 3.1 功能分组速记导航（3 组共 16 个）

| 分组 | 包含变量 | 数量 |
|---|---|---:|
| ① 标识类（Identifier） | `STUDYID`、`DOMAIN`、`USUBJID`、`DSSEQ`、`DSGRPID`、`DSREFID`、`DSSPID` | 7 |
| ② 主题、编码与分组类 | `DSTERM`、`DSDECOD`、`DSCAT`、`DSSCAT` | 4 |
| ③ 时间类（Timing） | `EPOCH`、`DSDTC`、`DSSTDTC`、**`DSDY`★**、**`DSSTDY`★** | 5 |

> [!danger] SDTMIG v3.4 核心变更：Core 属性对调（标 ★）
> - **`DSDY`**（基于 `DSDTC`）：由 v3.3 的 `Exp` **修正为 `Perm`**（与 `DSDTC = Perm` 保持一致）！
> - **`DSSTDY`**（基于 `DSSTDTC`）：由 v3.3 的 `Perm` **修正为 `Exp`**（与 `DSSTDTC = Exp` 保持一致）！
> 写 v3.4 Spec 时**绝不可**沿用 v3.3 的 Core！

### 3.2 官方物理顺序 16 变量逐字规范表

> 写 Excel Spec 想整列复制粘贴？直接打开：[DS_Variables_IG34.csv](../11_Spec模板库/DS_Variables_IG34.csv)（UTF-8 with BOM，Windows Excel 双击不乱码）。

| # | Variable Name | 官方 Variable Label | Type | CT / Codelist / Format¹ | Role | Core | 中文释义与 CDISC Notes 精要 |
|---:|---|---|---|---|---|---|---|
| 1 | `STUDYID` | Study Identifier | Char | — | Identifier | **Req** | 研究唯一编号；全库一致。 |
| 2 | `DOMAIN` | Domain Abbreviation | Char | `DS` | Identifier | **Req** | 固定填 `"DS"`。 |
| 3 | `USUBJID` | Unique Subject Identifier | Char | — | Identifier | **Req** | 全局唯一受试者编号；须存在于 `DM.USUBJID`。 |
| 4 | `DSSEQ` | Sequence Number | **Num** | — | Identifier | **Req** | 受试者内唯一记录序号，可为任意有效数字。 |
| 5 | `DSGRPID` | Group ID | Char | — | Identifier | Perm | 串联同一受试者下相关的 DS 记录。 |
| 6 | `DSREFID` | Reference ID | Char | — | Identifier | Perm | 内部/外部参考编号。 |
| 7 | `DSSPID` | Sponsor-Defined Identifier | Char | — | Identifier | Perm | 申办方自定义标识，如 Disposition CRF 行号。 |
| 8 | `DSTERM` | Reported Term for the Disposition Event | Char | — | **Topic** | **Req** | 处置/里程碑报告原文（Topic）；完成填 `COMPLETED`，未完成填原文（如 `Subject moved`）。 |
| 9 | `DSDECOD` | Standardized Disposition Term | Char | `(NCOMPLT)` `(PROTMLST)` `(OTHEVENT)` | Synonym Qualifier | **Req** | 标准化术语；**用哪个代码表取决于 `DSCAT`**（v3.4 规范表显式列出全部 3 个代码表！）。 |
| 10 | `DSCAT` | Category for Disposition Event | Char | `(DSCAT)` | Grouping Qualifier | **Exp** | 区分 `DISPOSITION EVENT`、`PROTOCOL MILESTONE`、`OTHER EVENT`（`C74558`）。 |
| 11 | `DSSCAT` | Subcategory for Disposition Event | Char | `(DSSCAT)` | Grouping Qualifier | Perm | 进一步细分 `DSCAT`（如 `STUDY PARTICIPATION`、`STUDY TREATMENT` 或具体药名）。 |
| 12 | `EPOCH` | Epoch | Char | `(EPOCH)` | Timing | Perm | 事件发生所属试验阶段（按 `DSSTDTC`，取值源自 `TA.EPOCH` 与 `C99079`）。 |
| 13 | `DSDTC` | Date/Time of Collection | Char | `ISO 8601 datetime or interval` | Timing | Perm | 处置观测信息的**收集日期时间**（可晚于 `DSSTDTC`，如死后获知）。 |
| 14 | `DSSTDTC` | Start Date/Time of Disposition Event | Char | `ISO 8601 datetime or interval` | Timing | **Exp** | 处置事件/里程碑**发生日期时间**。DS 无结束日期。 |
| 15 | **`DSDY`★** | Study Day of Collection | **Num** | — | Timing | **Perm** | **v3.4 由 Exp 改为 Perm**。收集日相对 `DM.RFSTDTC` 的研究日（无第 0 天）。 |
| 16 | **`DSSTDY`★** | Study Day of Start of Disposition Event | **Num** | — | Timing | **Exp** | **v3.4 由 Perm 改为 Exp**。发生日相对 `DM.RFSTDTC` 的研究日（无第 0 天）。 |

---

## 4. 受控术语（CT）、`DS Codetable` 与 `SUPPDS`

### 4.1 `DSCAT` → `DSDECOD` 双/三代码表与官方 `DS Codetable`

完整官方提交值与 NCI Concept Code 见配套文档：**[[CT_事件类_AE与DS受控术语]]**（CSV：[AE_DS_CodeLists_IG34.csv](../11_Spec模板库/AE_DS_CodeLists_IG34.csv)）。

| `DSCAT`（`C74558`） | `DSDECOD` 绑定代码表 | NCI Code | Extensible | 典型值与 `DSTERM` 填法 |
|---|---|---|---|---|
| `DISPOSITION EVENT` | **`NCOMPLT`** | `C66727` | Yes | 完成：`DSTERM = DSDECOD = "COMPLETED"`<br>未完成：`DSTERM` 原文 → `DSDECOD` 标准原因（如 `LOST TO FOLLOW-UP`、`ADVERSE EVENT`、`DEATH`、`WITHDRAWAL BY SUBJECT`、`SCREEN FAILURE`） |
| `PROTOCOL MILESTONE` | **`PROTMLST`** | `C114118` | Yes | `INFORMED CONSENT OBTAINED`、`RANDOMIZED`、`ENROLLED`（`DSTERM` 可存具体哪次知情） |
| `OTHER EVENT` | **`OTHEVENT`** | `C150811` | Yes | `TREATMENT UNBLINDED`（若收集了原因，**原因放 `DSTERM`**；未收集原因则 `DSTERM = DSDECOD`） |

> [!tip] 官方 `DS Codetable`（SDTMIG v3.4 Assumption 2f 新增引用）
> CDISC 官方发布 **`DS Codetable`**（`https://www.cdisc.org/standards/terminology/controlled-terminology`），定义了 **`DSCAT`、`DSSCAT` 与 `DSDECOD` 所属代码表之间的合法联动组合**。编写 Define-XML 的 Value-Level Metadata（VLM）时，应按 `DSCAT` 拆分并分别挂接 `(NCOMPLT)` / `(PROTMLST)` / `(OTHEVENT)`！

### 4.2 `SUPPDS` 常用 `QNAM` / `QLABEL` 清单（多重退出原因）

`SUPPDS` 关联键：`RDOMAIN = "DS"`、`USUBJID`、`IDVAR = "DSSEQ"`、`IDVARVAL = strip(put(DSSEQ, best.))`。

| `QNAM`（≤8 字符） | `QLABEL`（≤40 字符） | `QVAL` 示例（IG 3.4 Assumption 5） | `QORIG` |
|---|---|---|---|
| `DSTERM1` | `Reported Term for Disposition Event 1` | `SUBJECT REFUSED FURTHER TREATMENT` | CRF |
| `DSDECOD1` | `Standardized Disposition Term 1` | `WITHDREW CONSENT`（现代 CT 核对 `WITHDRAWAL BY SUBJECT`） | CRF / Derived |

---

## 5. IG 3.4 官方 6 条 Assumptions 逐条精讲（PDF p.156–158）

| 编号 | 主题 | 核心规则与 Spec 落地要求 |
|---|---|---|
| **1** | 适用范围（ICH E3 §10.1） | 为所有进入研究的受试者提供交代（含筛选期及随访期里程碑与完成/退出原因）；申办方选择提交哪些里程碑/事件，建议参考 ICH E3 Section 10.1。 |
| **2a–f** | 分类体系与 **`DS Codetable`** | • **2a**：`DSCAT` 区分三类（`DISPOSITION EVENT` / `PROTOCOL MILESTONE` / `OTHER EVENT`）。<br>• **2b**：`DISPOSITION EVENT` 用 `DSSCAT` 区分：`STUDY PARTICIPATION`（研究参与）；`STUDY TREATMENT`（单药治疗）；**多药研究须写具体药物名**。<br>• **2c–d**：`PROTOCOL MILESTONE`（时间点事件）与 `OTHER EVENT`（非方案驱动且不在其他域）亦可使用 `DSSCAT`（受额外 CT 约束）。<br>• **2f（★ v3.4 新增）**：`DSCAT` 与 `DSDECOD` 代码表关联关系见官方 **`DS Codetable`**。 |
| **3a–d** | `DSTERM` 与 `DSDECOD` 映射 | • **3a**：`DSDECOD` 的代码表取决于 `DSCAT`。<br>• **3b**：`DISPOSITION EVENT` 完成时双填 `COMPLETED`；未完成时 `DSTERM` 填原文、`DSDECOD` 填 `NCOMPLT`。<br>• **3c**：`PROTOCOL MILESTONE` 的 `DSTERM` 填原文或标准词，`DSDECOD` 填 `PROTMLST`。<br>• **3d**：`OTHER EVENT` 若收集了原因，**原因进 `DSTERM`**、事件名进 `DSDECOD`；无原因则两者同值。 |
| **4a–c** | 时间变量规则 | • **4a**：`DSSTDTC` 为 `Exp`，**DS 无结束日期（时间点事件）**。<br>• **4b**：非完成事件的 `DSSTDTC` 是“Epoch 完成/退出决定日”，**不一定等于导致退出的 AE 起止日**（例：6月1日眩晕起、6月6日决定停药 `DSSTDTC`、6月8日眩晕愈）。<br>• **4c**：`EPOCH` 按 **`DSSTDTC`** 判断，取值源自 `TA.EPOCH`。 |
| **5** | **★ 多重退出原因（Section 4.2.8.1 例外！）** | **常规规则**：SDTMIG Section 4.2.8.1 要求事件/干预 Topic 多值应**拆分为多行**（如 `"Headache and nausea"` 拆 2 行 AE）。<br>**`DS` 是明确例外！** 依据 ICH E3 §10.1“按主要原因汇总”原则，**每个处置事件只能有 1 个标准化 `DSDECOD` 主行**：选出**主要原因**填入 `DS` 的 `DSTERM`/`DSDECOD`，**其余次要原因必须放入 `SUPPDS`**（如 `DSTERM1`/`DSDECOD1`）。严禁拆成两行冲突处置，也严禁在 `DSTERM` 里用分号堆砌！ |
| **6** | 一般不使用的限定词 | 可按需加 Identifier/Timing/Events 限定词，但以下 **24 个**一般不用：`--PRESP`、`--OCCUR`、`--STAT`、`--REASND`、`--BODSYS`、`--LOC`、`--SEV`、`--SER`、`--ACN`、`--ACNOTH`、`--REL`、`--RELNST`、`--PATT`、`--OUT`、`--SCAN`、`--SCONG`、`--SDISAB`、`--SDTH`、`--SHOSP`、`--SLIFE`、`--SOD`、`--SMIE`、`--CONTRT`、`--TOXGR`（另：虽然原文未列 `--ENRF` 等，但 DS 为时间点同样不用）。 |

---

## 6. 核心难点深度剖析

### 6.1 退出原因“主要 vs 次要”判定与 4.2.8.1 例外对比

| 场景 | 适用规则 | 正确建模方式 |
|---|---|---|
| AE 报 `"Headache and nausea"` | §4.2.8.1 多值拆行 | 在 `AE` 拆为 **2 行**（分别 `AESEQ=1`、`AESEQ=2`） |
| CM 报 `"Tylenol and Benadryl"` | §4.2.8.1 多值拆行 | 在 `CM` 拆为 **2 行** |
| **DS 退出原因既有“严重恶心”又有“拒绝继续治疗”** | **DS Assumption 5（例外）** | **`DS` 保留 1 行**（如主要原因 `DSTERM="SEVERE NAUSEA"`, `DSDECOD="ADVERSE EVENT"`），次要原因进 **`SUPPDS`**（`DSTERM1`/`DSDECOD1`） |

### 6.2 `DS` 与 `DM` 关键日期映射清单

| `DM` 变量 | 与 `DS` 的关系 | 常见避坑 |
|---|---|---|
| `RFICDTC` | = `DS` 中 `DSDECOD = "INFORMED CONSENT OBTAINED"` 的**最早** `DSSTDTC` | 多次知情（重签/子研究）仅取第一次；筛败者也有 |
| `RFPENDTC` | 通常 = `DS` 最后一条最终处置记录的 `DSSTDTC`（与全库最晚参与接触核对） | 勿误取“治疗停止日”（若后续仍完成了随访） |
| `DTHDTC` | = `DS` 中 `DSDECOD = "DEATH"` 的 `DSSTDTC` | `DSDTC` 可能晚几天（获知日），勿混用 |
| `DTHFL` | 若 `DS` 存在 `DSDECOD = "DEATH"` → `"Y"` | 即使 `DSSTDTC` 缺失，`DTHFL` 仍必为 `"Y"` |
| `ARMNRS` | 筛败者 `DS` 有筛选未完成记录，对应 `DM.ARMNRS = "SCREEN FAILURE"` | 筛败者不可填 `DSDECOD = "COMPLETED"` |

---

## 7. IG 3.4 官方 Examples 1–11 精编（PDF p.158–167）

> [!warning] IG 3.4 原文 4 处已知笔误勘误（阅读 PDF 时留意）
> 1. **Example 4 正文（p.160）**：末尾误印 `(DSDTDTC)`，正确变量名为 **`DSSTDTC`**；且配套 `ae.xpt` 把 `AEDECOD` 印成全大写 `HEART FAILURE`（MedDRA PT 通常首字母大写）。
> 2. **Example 5 正文（p.161）**：拼写笔误 `epocch`（应为 `epoch`）。
> 3. **Example 10 `se.xpt`（p.165）**：表头误印 `SDSEQ`，正确变量名为 **`SESEQ`**；且 `ds.xpt` Row 1–2 日期 `2016-02-13` 与 `se.xpt` 的 `2016-02-14` 相差 1 天（原文备注了表在治疗前填妥但筛选 Epoch 至治疗开始才结束）。
> 4. **Example 11（p.167）**：`ds.xpt` 借用了 `TAETORD`（不在 16 个标准表内，属 Assumption 6 允许借用的 Timing 变量）。

### 核心示例精选总表

| Example | 试验设计 / 核心教学点 | 关键建模示范 |
|---|---|---|
| **Ex 1**（p.158–159） | 常规三阶段（筛选/治疗/随访）按 Epoch 记录 + 里程碑 | 含知情/随机（`EPOCH=SCREENING`）、筛败（`PROTOCOL VIOLATION`）、失访、死亡（`DSDTC=2003-10-31` ≠ `DSSTDTC=2003-10-29`）、因 AE 停治疗但完成随访 |
| **Ex 2**（p.159–160） | 极简设计：每人仅 1 条最终处置 | 省略 `DSSCAT`；完成者 `EPOCH=FOLLOW-UP` |
| **Ex 3**（p.160） | 无筛选处置 + 治疗揭盲（`OTHER EVENT`） | `DSTERM="SUBJECT HAD SEVERE RASH"`, `DSDECOD="TREATMENT UNBLINDED"`, `DSCAT="OTHER EVENT"`；维持盲态不建记录 |
| **Ex 4**（p.160–161） | 死亡事件 **`DS + AE + RELREC`** 三表联动 | `RELREC` 用 `DSSEQ=1` ↔ `AESEQ=1`（`RELID=1`）精准关联死亡处置与致死心衰 AE |
| **Ex 5–6**（p.161–162） | 多药 MDR-TB（异烟肼 + 左氧氟沙星） | `DSSCAT` 分别填 **`LEVOFLOXACIN`**、**`ISONIAZID`**、**`STUDY PARTICIPATION`**；Ex5 按每 Epoch 记录，Ex6 仅记最终处置 |
| **Ex 7**（p.162） | 单药试验（通用 `DSSCAT`） | 单药可填 `DSSCAT="STUDY TREATMENT"`，与 `STUDY PARTICIPATION` 配对 |
| **Ex 8**（p.162） | 盲态双药试验 | `DSSCAT` 填 `BLINDED DRUG A` / `BLINDED DRUG B` / `STUDY PARTICIPATION` |
| **Ex 9**（p.163，**v3.4 更新**） | 多次知情同意（入组、修正案、PGx、PK 子研究） | 多条 `DSDECOD="INFORMED CONSENT OBTAINED"`，`DSTERM` 写明各自具体知情名称；`DM.RFICDTC` 仅取最早一条（`2016-02-22`） |
| **Ex 10**（p.163–165） | `TE + TA + DM + EX + SE + DS` 全链路联表 | 清晰展示双治疗期下 `DRUG1`/`DG1INDG` 与 `STUDY PARTICIPATION` 的结束日区别（治疗后 1 天评估） |
| **Ex 11**（p.165–167） | 肿瘤 4 周期 + 借用 `TAETORD` | `Drug C` 因毒性第 2 周期停用（`2015-03-06`），`DRUGS A & B` 第 3 周期末次给药（`2015-04-14`），治疗 Epoch 结束于进入随访日（`2015-04-26`），随访期死亡（`2015-09-19`） |

### Example 4 `DS + AE + RELREC` 死亡联动精简示范

| 数据集 | 关键行内容 |
|---|---|
| `ds.xpt` | `USUBJID=123102`, `DSSEQ=1`, `DSTERM=Heart Failure`, `DSDECOD=DEATH`, `DSCAT=DISPOSITION EVENT`, `DSSTDTC=2003-09-29`, `DSDTC=2003-09-29` |
| `ae.xpt` | `USUBJID=123102`, `AESEQ=1`, `AETERM=Heart Failure`, `AESER=Y`, `AESDTH=Y`, `AEOUT=FATAL`, `AEENDTC=2003-09-29` |
| `relrec.xpt` | Row 1: `RDOMAIN=DS, IDVAR=DSSEQ, IDVARVAL=1, RELID=1`；Row 2: `RDOMAIN=AE, IDVAR=AESEQ, IDVARVAL=1, RELID=1` |

---

## 8. Spec 撰写与 SAS 编程派生实战手册

### 8.1 编写 DS Spec 的 5 张表必检清单

| Spec 工作表 | 必检项 |
|---|---|
| **`Datasets`** | Dataset=`DS`、Label=`Disposition`、Class=`EVENTS`、Structure=`One record per disposition status or protocol milestone per subject`、Keys=`STUDYID, USUBJID, DSDECOD, DSSTDTC`。 |
| **`Variables`** | 16 列顺序准确；**确认 v3.4 Core：`DSDY = Perm`、`DSSTDY = Exp`**；`DSDECOD` 声明 3 个 codelist；`DSSEQ`/`DSDY`/`DSSTDY` 为 `Num`。 |
| **`Methods`** | 写明**哪些里程碑纳入提交**、**`DSSCAT` 单药/多药命名规则**、**多重退出原因的主次判定与 `SUPPDS` 规则**、**`EPOCH` 按 `DSSTDTC` 规则**、**`DSSTDY`/`DSDY` 公式**。 |
| **`CodeLists`** | 绑定 `(DSCAT)`、`(NCOMPLT)`、`(PROTMLST)`、`(OTHEVENT)`、`(DSSCAT)`、`(EPOCH)`；对照官方 `DS Codetable`。 |
| **`ValueLevel`（VLM）** | 对 `DSDECOD` 按 `DSCAT` 建 3 条 VLM 分别绑定 `(NCOMPLT)`/`(PROTMLST)`/`(OTHEVENT)`；如有 `SUPPDS`，定义 `DSTERM1`/`DSDECOD1`。 |

### 8.2 SAS 核心派生与跨表核对模板

```sas
data ds_qc;
    set ds_pre; /* 已按 STUDYID、USUBJID 合入唯一的 DM.RFSTDTC */
    call missing(dsstdy,dsdy);
/* 1. 计算 DSSTDY（v3.4 Exp）与 DSDY（v3.4 Perm），严格无第 0 天 */
if prxmatch('/^\d{4}-\d{2}-\d{2}(T([01]\d|2[0-3])(:[0-5]\d(:[0-5]\d(\.\d{1,6})?)?)?(Z|[+-]((0\d|1[0-3]):[0-5]\d|14:00))?)?$/', strip(dsstdtc)) and prxmatch('/^\d{4}-\d{2}-\d{2}(T([01]\d|2[0-3])(:[0-5]\d(:[0-5]\d(\.\d{1,6})?)?)?(Z|[+-]((0\d|1[0-3]):[0-5]\d|14:00))?)?$/', strip(rfstdtc)) then do;
    _sd = input(substr(strip(dsstdtc), 1, 10), ?? yymmdd10.);
    _rd = input(substr(strip(rfstdtc), 1, 10), ?? yymmdd10.);
    if not missing(_sd) and not missing(_rd) then dsstdy = _sd - _rd + (_sd >= _rd);
end;
if prxmatch('/^\d{4}-\d{2}-\d{2}(T([01]\d|2[0-3])(:[0-5]\d(:[0-5]\d(\.\d{1,6})?)?)?(Z|[+-]((0\d|1[0-3]):[0-5]\d|14:00))?)?$/', strip(dsdtc)) and prxmatch('/^\d{4}-\d{2}-\d{2}(T([01]\d|2[0-3])(:[0-5]\d(:[0-5]\d(\.\d{1,6})?)?)?(Z|[+-]((0\d|1[0-3]):[0-5]\d|14:00))?)?$/', strip(rfstdtc)) then do;
    _cd = input(substr(strip(dsdtc), 1, 10), ?? yymmdd10.);
    _rd = input(substr(strip(rfstdtc), 1, 10), ?? yymmdd10.);
    if not missing(_cd) and not missing(_rd) then dsdy = _cd - _rd + (_cd >= _rd);
end;

/* 2. DSCAT 与 DSDECOD 联动防错 */
if dscat = 'DISPOSITION EVENT' and missing(dsscat) then
    put "WARN" "ING: [DS检查] DISPOSITION EVENT 缺少 DSSCAT: " usubjid= dsseq=;
if dscat = 'PROTOCOL MILESTONE' and dsdecod = 'COMPLETED' then
    put "ERR" "OR: [DS检查] DSCAT 与 DSDECOD 不匹配: " usubjid= dsseq=;
if dscat = 'DISPOSITION EVENT' and dsdecod = 'RANDOMIZED' then
    put "ERR" "OR: [DS检查] DSCAT 与 DSDECOD 不匹配: " usubjid= dsseq=;
drop _sd _rd _cd;
run;
```

---

## 9. 与其他域的全链路一致性勾稽矩阵

| 关联域 | 关键勾稽规则（QC 必查） |
|---|---|
| [[DM_人口学]] | `DS.USUBJID ⊆ DM.USUBJID`；**`DM.RFICDTC`** = 最早 `INFORMED CONSENT OBTAINED` 的 `DSSTDTC`；**`DM.ARMNRS='SCREEN FAILURE'`** ↔ DS 有筛选期未完成记录；**`DM.DTHDTC`/`DTHFL='Y'`** ↔ `DSDECOD='DEATH'`；`DM.RFPENDTC` ≥ 最终处置 `DSSTDTC`。 |
| [[DD_死亡详情]] | `DSDECOD='DEATH'` 记录的 `DSSTDTC` 与 DD 中死亡确认信息协调一致；死亡原因/尸检等细节放 DD，不塞进 DS。 |
| [[SS_受试者状态]] | 长期存活随访中 `SS` 记录的 `SURVSTAT`（ALIVE/DEAD/UNKNOWN）不得与 `DS` 的 `DEATH` 记录在时间逻辑上矛盾（如死亡日之后仍评估为 `ALIVE`）。 |
| [[SE_受试者元素]] | SE 的实际元素起止区间应与 DS 的 Epoch 完成/退出日期对齐（筛选 Epoch 通常至首次给药开始才结束，而非筛选访视完成日）。 |
| [[SV_受试者访视]] | 里程碑/处置日期常与实际访视对齐；如发生在访视外（如电话获知退出/死亡），在 cSDRG 说明来源。 |
| [[EX_暴露]] | 治疗停止/完成日期与末次 `EXENDTC`/`EXSTDTC` 相容（统计定义可如末次给药后 28 天，须写进 Define-XML）。 |
| [[AE_不良事件]] | `DSDECOD='ADVERSE EVENT'` 时 `AE` 存在相应事件（`DSSTDTC` 可≠`AESTDTC`/`AEENDTC`）；`DEATH` 对应 `AESDTH='Y'`/`AEOUT='FATAL'`；精准关联用 [[RELREC_记录关系]]。 |
| [[DV_方案偏离]] / [[IE_未满足入排标准]] | 偏离本身放 DV、入排未满足放 IE；DS 只记其导致的终止处置。 |
| [[TA_试验臂]] | `DS.EPOCH ⊆ TA.EPOCH`。 |
| [[SUPP_补充限定]]（`SUPPDS`） | 多重退出原因次要项放 `SUPPDS`（`DSTERM1`/`DSDECOD1`），`IDVAR='DSSEQ'`。 |

---

## 10. 常见错误清单 + Pinnacle 21 核查对照与 cSDRG 解释模板

### 10.1 高频错误快速自查表

| 类别 | 典型错误 | 正确做法 |
|---|---|---|
| **v3.4 Core** | 沿用 v3.3 把 `DSDY` 标为 `Exp`、`DSSTDY` 标为 `Perm` | **v3.4 必须：`DSDY = Perm`、`DSSTDY = Exp`** |
| **结构** | 把 DS 做成一人一行；或自造 `DSENDTC` | 每个状态/里程碑一行；时间点事件无结束日期 |
| **多值** | 多个退出原因用分号塞一行或拆成 2 行主记录 | **DS 是 §4.2.8.1 例外**：主原因留 `DS`，次要原因放 `SUPPDS` |
| **CT** | `DSCAT` 与 `DSDECOD` 错配；`WITHDREW CONSENT` 未核对锁定 CT | 按 `DS Codetable` 对齐（现代 CT 首选 `WITHDRAWAL BY SUBJECT`） |
| **粒度** | 多药研究只写 `DSSCAT="STUDY TREATMENT"` | 两种以上药必须写具体药物名 |
| **日期** | 把 `DSDTC` 误填入 `DSSTDTC`；研究日出现 `0` | 区分收集日与发生日；研究日无第 0 天 |
| **勾稽** | 筛败者无 DS 处置记录；死亡日期与 DM/DD/AE/SS 冲突 | 全链路对齐，如有来源差异在 cSDRG 逐例说明 |
| **域边界** | 把偏离本身、AE 结局（`RECOVERED`）、维持盲态写进 DS | 偏离→DV；AE 结局→`AE.AEOUT`；维持盲态不建记录 |

### 10.2 高频 Pinnacle 21（SDTMIG 3.4）核查提示与 cSDRG 说明模板

| 检查点（编号与级别以目标 P21 规则库为准） | 常见触发原因 | 是真错吗？ / 处理与 cSDRG 话术 |
|---|---|---|
| 必填/期望项缺失检查点（`Req`/`Exp` 缺失；具体规则号以目标 P21 规则库为准） | `DSTERM`/`DSDECOD` 或 `DSCAT`/`DSSTDTC`/`DSSTDY` 缺失 | **真错，必改**。注意筛败者 `RFSTDTC` 空导致 `DSSTDY` 空属合法，在 cSDRG 说明。 |
| `CT2002`（可扩展）术语不匹配（具体规则号与级别以目标 P21 规则库为准） | `DSDECOD` 用了错误 codelist 或拼写过时 | **真错，必改**。核对 [[CT_事件类_AE与DS受控术语]] 与 `DS Codetable`。 |
| `DS` 与 `DM` 日期不一致 | `RFICDTC` / `DTHDTC` / `RFPENDTC` 与 DS 对不上 | **真错或口径未说明**。先核对重签知情/死亡日/随访定义，再在 cSDRG 说明规则。 |
| `DSSTDY`/`DSDY` 错误 | 出现 `0` 或差 1 天，或部分日期强算 | **真错，必改**。修复无第 0 天公式。 |
| 变量元数据检查点（变量顺序/Core/Label 与 IG 3.4 / Define-XML 不一致；具体规则号以目标 P21 规则库为准） | `DSDY`/`DSSTDY` Core 仍沿用 v3.3 | **真错，必改**。对照本文第 3.2 节与 v3.4 Define 修正。 |
| `DS` `EPOCH` 不在 `TA` 中 | 自造阶段名或与 `TA.EPOCH` 拼写不一 | **真错，必改**。统一取自 `TA.EPOCH`。 |

---

## 11. SDTMIG v3.4 vs v3.3 完整差异清单（Appendix E p.455–456）

| 变更项 | SDTMIG v3.3 | SDTMIG v3.4 | Spec 升级动作 |
|---|---|---|---|
| **`DSDY` Core** | **`Exp`** | **`Perm`**（与 `DSDTC=Perm` 一致） | 更新 Variables Spec 与 Define-XML 的 `Mandatory` 标记。 |
| **`DSSTDY` Core** | **`Perm`** | **`Exp`**（与 `DSSTDTC=Exp` 一致） | 若数据集含 `DSSTDTC` 且 `RFSTDTC` 可用，务必生成并补齐 `DSSTDY`。 |
| **`DS Codetable` 引用** | 未显式引用 | **Assumption 2f 新增官方 `DS Codetable` 引用** | 按 `DSCAT` 核对 `DSDECOD` 与 `DSSCAT` 的官方搭配关系，并在 VLM 绑定 3 个代码表。 |
| **Example 9 更新** | 旧版 Ex9 | **更新 Example 9**（展示多次知情同意与 `EPOCH`） | 核对重签知情 `DSTERM` 与 `DM.RFICDTC` 取最早逻辑。 |
| **ISO 8601 格式描述** | 笼统 `ISO 8601` | 细化为 **`ISO 8601 datetime or interval`** | 同步更新 Variables Spec 与 Define-XML。 |
| **变量数与结构** | 16 个变量、状态/里程碑一行 | **无增删变量**，结构与 Key 不变 | TS 更新 `SDTIGVER=3.4`、`SDTMVER=2.0`。 |

项目级全库版本差异见 [[10_版本差异_v3.3与v3.4]]。

---

## 12. 原文页码速查与进阶自测题

### 12.1 原文页码速查（`SDTMIG_v3.4.pdf`）

| 内容 | PDF 页码 |
|---|---|
| DS 描述与 16 变量规范表（Specification） | 155–156 |
| DS Assumptions 1–6（范围、分类 & `DS Codetable`、映射、时间、多重原因、禁用限定词） | 156–158 |
| Examples 1–4（标准多阶段、极简、揭盲 `OTHER EVENT`、死亡 `RELREC`） | 158–161 |
| Examples 5–8（多药 MDR-TB、单药、双盲双药 `DSSCAT`） | 161–162 |
| **Example 9（多次知情同意，v3.4 更新）** | 163 |
| Example 10（`TE+TA+DM+EX+SE+DS` 全链路） | 163–165 |
| Example 11（肿瘤 4 周期 + `TAETORD`） | 165–167 |
| Appendix E（v3.4 相对 v3.3 DS 修订历史） | 455–456 |

### 12.2 进阶自测题（8 题，点击展开答案）

> [!question]- 题 1：SDTMIG v3.4 对 DS 域哪两个变量的 Core 做了修正？修正原因是什么？
> **`DSDY` 由 `Exp` 改为 `Perm`**（与 `DSDTC = Perm` 保持一致）；**`DSSTDY` 由 `Perm` 改为 `Exp`**（与 `DSSTDTC = Exp` 保持一致）。

> [!question]- 题 2：受试者退出试验同时存在两个原因：“严重恶心”和“受试者拒绝继续治疗”。能否像 AE 一样按 Section 4.2.8.1 拆成 2 条 DS 记录？为什么？
> **不可以！** `DS` 是 **Section 4.2.8.1 多值拆行的明确例外**。依据 Assumption 5（引用 ICH E3 §10.1），每个处置事件只能有 1 个标准化 `DSDECOD` 主行：主要原因放 `DS`（如 `ADVERSE EVENT`），次要原因放 **`SUPPDS`**（`DSTERM1` / `DSDECOD1`）。

> [!question]- 题 3：`DS.DSDECOD` 在 SDTMIG v3.4 规范表中绑定了哪三个受控术语代码表？分别对应哪个 `DSCAT`？
> `DISPOSITION EVENT` → **`(NCOMPLT)`**（`C66727`）；`PROTOCOL MILESTONE` → **`(PROTMLST)`**（`C114118`）；`OTHER EVENT` → **`(OTHEVENT)`**（`C150811`）。联动关系见官方 `DS Codetable`。

> [!question]- 题 4：受试者 4 月 22 日死亡，家属 4 月 25 日才告知中心。`DSSTDTC` 与 `DSDTC` 分别填什么？`DM.DTHDTC` 取哪一个？
> `DSSTDTC = "2024-04-22"`（发生日），`DSDTC = "2024-04-25"`（收集日）。**`DM.DTHDTC` 取 `"2024-04-22"`** 并令 `DTHFL = "Y"`。

> [!question]- 题 5：为什么 DS 域没有 `DSENDTC`？随机化里程碑的 `EPOCH` 一般填 `SCREENING` 还是 `TREATMENT`？
> 处置状态和方案里程碑都是**时间点事件**，不跨越时间区间，故无 `DSENDTC`。随机化通常发生在首次给药（治疗元素开始）之前，按 `DSSTDTC` 判断属于 **`SCREENING`**。

> [!question]- 题 6：受试者签署了 3 次知情（入组主知情 `2024-02-01`、修正案 `2024-04-10`、PK 子研究 `2024-05-01`）。`DS` 和 `DM.RFICDTC` 怎么填？
> `DS` 建 **3 条** `DSCAT="PROTOCOL MILESTONE"`、`DSDECOD="INFORMED CONSENT OBTAINED"` 的记录（`DSTERM` 写清各自知情名称）；**`DM.RFICDTC` 只取最早一条 `"2024-02-01"`**。

> [!question]- 题 7：受试者因 AE 在治疗期停用了研究药，但随后继续完成了安全性随访。`DSSCAT`、`DM.RFPENDTC` 怎么处理？
> `DS` 保留两层面处置：治疗期停药记录 `DSSCAT="STUDY TREATMENT"`、`DSDECOD="ADVERSE EVENT"`；随访期完成记录 `DSSCAT="STUDY PARTICIPATION"`、`DSDECOD="COMPLETED"`。**`DM.RFPENDTC` 取随访完成日**，而非停药日！

> [!question]- 题 8：多药联合试验中受试者先停了药 A、继续用药 B 直至完成。`DSSCAT` 可以两条都填 `"STUDY TREATMENT"` 吗？
> **不可以。** Assumption 2b-iii 明确要求多药研究必须在 `DSSCAT` 中写**具体药物名称**（如 `DRUG A`、`DRUG B`），研究参与层面填 `STUDY PARTICIPATION`。

---

## 相关笔记

- [[CT_事件类_AE与DS受控术语]]（配套受控术语全量表）
- [[00_SDTM教程总索引]]
- [[05_变量命名与派生规则]]
- [[06_日期时间与ISO8601]]
- [[07_受控术语与编码]]
- [[DM_人口学]]
- [[AE_不良事件]]
- [[DD_死亡详情]]
- [[SS_受试者状态]]
- [[SE_受试者元素]]
- [[SV_受试者访视]]
- [[TA_试验臂]]
- [[EX_暴露]]
- [[DV_方案偏离]]
- [[IE_未满足入排标准]]
- [[SUPP_补充限定]]
- [[RELREC_记录关系]]
- [[09_DefineXML与Pinnacle21]]
- [[10_版本差异_v3.3与v3.4]]
