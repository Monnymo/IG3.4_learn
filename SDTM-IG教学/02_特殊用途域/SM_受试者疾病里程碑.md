---
title: SM 受试者疾病里程碑（Subject Disease Milestones）
tags:
  - SDTM
  - SDTMIG34
  - 特殊用途域
  - SM
  - Spec参考
category: 特殊用途域
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
related:
  - "[[00_SDTM教程总索引]]"
  - "[[TM_试验疾病里程碑]]"
  - "[[MH_病史]]"
  - "[[CE_临床事件]]"
  - "[[DS_处置]]"
  - "[[AE_不良事件]]"
  - "[[FA_发现类About总论]]"
  - "[[DM_人口学]]"
  - "[[SV_受试者访视]]"
  - "[[CO_评论]]"
created: 2026-12-06
updated: 2026-12-20
---

# SM 受试者疾病里程碑（Subject Disease Milestones）

> [!summary] 定位：写 SM Spec 的单点参考手册（无需再翻 IG 3.4）
> - SM 是**受试者级“疾病大事记时间线”**（Special Purpose）：仅记录在 [[TM_试验疾病里程碑]] 中预先定义过的**疾病里程碑实例及其起止时间**，不重复存储病史/事件的全部详情。
> - 本文档完整收录 **SDTMIG v3.4 Section 5.4（PDF 第 84–86 页）** 及联动章节（3.2.1 / 4.4 p.49–50 / 7.3.3 `TM` p.415 / Appendix E p.455）的全部元数据、**10 个标准变量逐字规范**、**受控与命名规则**、**3 条官方 Assumptions（含 2a/2b、3a–3d）**、**官方 Example 1（`SM + TM + MH + CE` 四表联动 + 原文排版勘误）**、**Spec/SAS 实战与 P21 核查对照**。
> - Excel 可直接复制粘贴的 Spec 模板：[SM_Variables_IG34.csv](../11_Spec模板库/SM_Variables_IG34.csv)（10 个标准变量，UTF-8 with BOM）。

分类：特殊用途域 ｜ 总索引：[[00_SDTM教程总索引]] ｜ 试验层面定义域：[[TM_试验疾病里程碑]] ｜ 相关：[[MH_病史]]、[[CE_临床事件]]、[[DS_处置]]、[[DM_人口学]]

---

## 1. SM 定位与边界（放什么 / 不放什么）

**核心判准**：SM 只回答一个问题——**“这个受试者的疾病在病程时间轴上，经历了哪些方案预先定义（已写入 `TM`）的关键节点？”** 它是从 `MH`、`CE`（或特定干预/发现域）提炼出的**时间线索引**，**不是**原始观测域的副本。

| ✅ 放 SM | ❌ 不放 SM（应放哪里） |
|---|---|
| 已在 `TM` 中定义的**首次疾病诊断**（如糖尿病首次确诊 `DIAG`）的时间线摘要 | **研究流程/处置里程碑**（知情同意、随机、首次给药、完成、退出、失访、死亡）→ [[DS_处置]] |
| 已在 `TM` 中定义的**疾病关键事件**（如试验期间的低血糖发作 `HYPO1`、`HYPO2`）的起止时间 | 完整的病史记录（`MHTERM`、`MHDECOD`、`MHPRESP` 等）→ [[MH_病史]] |
| 已在 `TM` 中定义的**疾病相关干预/发现**时间节点（如有） | 完整的临床事件记录（`CETERM`、`CEDECOD`、`CECAT` 等）→ [[CE_临床事件]] |
| | 普通不良事件（除非方案明确定义为疾病里程碑并写入 `TM`）→ [[AE_不良事件]] |
| | 针对疾病里程碑做的测量/评估（如低血糖发生时血糖值）→ [[FA_发现类About总论]] / 对应 Findings 域（用 `RELMIDS` 关联） |
| | `TM` 里**不存在**的“自创里程碑” → **严禁**（必须先有 `TM`，再有 `SM`） |

> [!note] 并非每个研究都需要 SM
> 只有方案明确定义了会触发数据收集的“疾病里程碑”，并且提交了 [[TM_试验疾病里程碑]]（`tm.xpt`）时，才需要生成 `sm.xpt`。常规无此类设计的试验不提交 SM 是完全正常的。

**DS、MH、CE、SM 四域易混边界速查表**：

| 维度 | [[DS_处置]] | [[MH_病史]] | [[CE_临床事件]] | `SM` 疾病里程碑 |
|---|---|---|---|---|
| 记录对象 | 研究流程处置事件 | 入组前病史/既往情况 | 非 AE 的临床事件 | 疾病病程关键节点的**时间线索引** |
| Topic 变量 | `DSTERM` | `MHTERM` | `CETERM` | **`MIDS`** |
| 典型例子 | 知情、随机、完成、退出 | 2 型糖尿病、高血压 | 低血糖事件、骨折事件 | `DIAG`、`HYPO1`、`HYPO2` |
| 与 SM 关系 | **无关**（勿把随机当疾病里程碑） | 诊断类里程碑常见来源 | 病程事件类里程碑常见来源 | 从 MH/CE 等提炼，靠 `MIDS` 对应 |

---

## 2. 数据集级元数据与物理结构（Datasets Spec 直接抄）

| 元数据属性 | 标准取值 | 备注 |
|---|---|---|
| Dataset Name | `SM` | 域缩写大写 |
| Filename | `sm.xpt` | SAS Transport V5 文件名小写 |
| Dataset Label | `Subject Disease Milestones` | IG 章节标题：`Subject Disease Milestones — Special Purpose` |
| Class | `SPECIAL PURPOSE` | 特殊用途类 |
| Structure | `One record per Disease Milestone per subject` | 每个受试者的每个疾病里程碑实例一行 |
| Purpose | `Tabulation` | 制表数据集 |
| Repeating | `Yes` | 同一受试者可有多个里程碑实例 |
| IsReferenceData | `No` | 受试者级数据 |
| **Official Keys（IG 3.2.1）** | `STUDYID, USUBJID, MIDS` | PDF p.17 官方 Dataset-level Metadata 表定义 |
| 物理排序建议 | `STUDYID, USUBJID, SMSEQ`（按时间先后） | `SMSEQ` 为 Req，IG 规定 *should be assigned to be consistent chronological order* |
| 配套定义域 | `TM`（`tm.xpt`） | **成对使用**：`SM.MIDSTYPE` 必须精确匹配 `TM.MIDSTYPE` |
| 首次引入版本 | SDTMIG **v3.2** | v3.4 沿用 |
| 标准变量总数 | **10 个** | **Req 6 / Exp 4 / Perm 0**；**Char 7 / Num 3**（仅 `SMSEQ`、`SMSTDY`、`SMENDY` 为 Num） |

> [!tip] SM 没有 `--PRESP` / `--OCCUR`
> SM 是“**发生才建行**”的时间线汇总域：如果某受试者没发生低血糖事件，就**没有**低血糖的 SM 行（如官方 Example 1 中的受试者 `002`）。**切勿自创 `SMOCCUR`、`SMPRESP`**！

---

## 3. 10 个标准变量全量规范表（Variables Spec 直接抄）

> 写 Excel Spec 想整列复制粘贴？直接打开：[SM_Variables_IG34.csv](../11_Spec模板库/SM_Variables_IG34.csv)（UTF-8 with BOM，Windows Excel 双击不乱码）。

| # | Variable Name | 官方 Variable Label | Type | CT / Codelist / Format¹ | Role | Core | Spec 常用 Origin | 官方 CDISC Notes 原文要点与中文细则 |
| --: | --- | --- | --- | --- | --- | --- | --- | --- |
| 1 | `STUDYID` | Study Identifier | Char | — | Identifier | **Req** | Protocol | Unique identifier for a study. 研究唯一编号，全库一致。 |
| 2 | `DOMAIN` | Domain Abbreviation | Char | `SM` | Identifier | **Req** | Assigned | Two-character abbreviation for the domain. 本域两字符缩写，固定填 `"SM"`。 |
| 3 | `USUBJID` | Unique Subject Identifier | Char | — | Identifier | **Req** | Derived | Identifier used to uniquely identify a subject across all studies for all applications or submissions involving the product. 必须存在于 `DM.USUBJID`。 |
| 4 | `SMSEQ` | Sequence Number | **Num** | — | Identifier | **Req** | Derived | Sequence number to ensure uniqueness of subject records. Should be assigned to be consistent chronological order. 同一受试者内唯一正整数序号，建议按时间先后从 1 递增。 |
| 5 | `MIDS` | Disease Milestone Instance Name | Char | `*` | **Topic** | **Req** | Derived / Assigned | Name of the specific disease milestone. For types of disease milestones that can occur multiple times, the name will end with a sequence number. Example: `"HYPO1"`. 受试者内唯一，与父域 `MIDS` 精确一致。 |
| 6 | `MIDSTYPE` | Disease Milestone Type | Char | `*` | Record Qualifier | **Req** | Assigned / Derived | The type of disease milestone. Example: `"HYPOGLYCEMIC EVENT"`. 必须精确等于 `TM.MIDSTYPE`。 |
| 7 | `SMSTDTC` | Start Date/Time of Milestone | Char | `ISO 8601 datetime or interval` | **Timing** | Exp | Derived | Start date/time of milestone instance (if milestone is an intervention or event) or date of milestone (if Milestone is a finding). *注：Assumption 3a 明确要求为关键时间、必须填写。* |
| 8 | `SMENDTC` | End Date/Time of Milestone | Char | `ISO 8601 datetime or interval` | **Timing** | Exp | Derived | End date/time of disease milestone instance. Finding 无结束时间或事件尚未结束/未收集时留空。 |
| 9 | `SMSTDY` | Study Day of Start of Milestone | **Num** | — | **Timing** | Exp | Derived | Study day of start of disease milestone instance, relative to the sponsor-defined `RFSTDTC`. 无第 0 天；部分日期不计算。 |
| 10 | `SMENDY` | Study Day of End of Milestone | **Num** | — | **Timing** | Exp | Derived | Study day of end of disease milestone instance, relative to the sponsor-defined `RFSTDTC`. 无第 0 天；为空或部分日期不计算。 |

> ¹ **`*` 号**表示取值受申办方/研究级定义约束（`MIDSTYPE` 绑定 `TM.MIDSTYPE`；`MIDS` 遵循 `TM.TMRPT` 命名规范）。

---

## 4. 受控术语与疾病里程碑命名规范（Section 4.4 & 7.3.3）

SM 本身**没有**绑定封闭的 CDISC/NCI 内容代码表（仅 `DOMAIN` 绑定 `C66734` 固定取 `"SM"`），但**必须与 `TM` 保持严格的研究级术语一致**：

| 变量 / 规则项 | 约束来源 | 官方示例 / 标准规则 | 避坑提示 |
| --- | --- | --- | --- |
| `DOMAIN` | `DOMAIN` (`C66734`, Yes) | 固定 `"SM"` | 不可写其他值 |
| `MIDSTYPE` | **`TM.MIDSTYPE`**（一对多引用） | `"DIAGNOSIS"`、`"HYPOGLYCEMIC EVENT"` | 必须**逐字符匹配** `TM`（含大小写与空格） |
| `MIDS`（`TM.TMRPT = "N"`） | 非重复类型（只发生 1 次） | 直接用 `MIDSTYPE` 或其固定缩写，如 `"DIAG"` | 同一受试者仅能有 1 条该类型记录 |
| `MIDS`（`TM.TMRPT = "Y"`） | 可重复类型（可发生多次） | `MIDSTYPE` 缩写 + **按时间排序的序号**（从 1 开始），如 `"HYPO1"`, `"HYPO2"` 或 `"EPISODE01"`, `"EPISODE02"` | 全研究保持统一格式（统一补零或不补零，别混用 `HYPO1` 与 `HYPO02`） |
| `SMSTDTC` / `SMENDTC` | `ISO 8601 datetime or interval` | `"2005-10"`、`"2010-05-15"`、`"2013-09-01T11:00"` | 小时/分钟**必须两位补零**（如 `T08:48`） |

### 配套三个“疾病里程碑时间变量”在**其他父域/关联域**的用法（Section 4.4, PDF p.49–50）

| 其他域记录的角色 | 填 `MIDS`？ | 填 `RELMIDS`？ | 填 `MIDSDTC`？ | 典型例子 |
| --- | --- | --- | --- | --- |
| **记录本身就是疾病里程碑**（如诊断那条 `MH`、低血糖那条 `CE`） | **✅ 必填**（如 `"DIAG"`, `"HYPO1"`） | **❌ 禁止/不需要** | **❌ 禁止/不需要** | 官方 Example 1 的 `mh.xpt` 与 `ce.xpt`（其时间就在自身的 `--STDTC`/`--DTC`） |
| **记录不是里程碑，但由里程碑触发/与之有时间关系**（如低血糖时的血糖检测 `LB`/`FA`、急救用药 `CM`） | **✅ 填锚点**（如 `"HYPO1"`） | **✅ 填文字关系**（如 `"IMMEDIATELY BEFORE"`, `"DURING"`, `"AT START OF"`, `"AFTER"`, `"ENTIRE EVENT"`） | **✅ 填里程碑开始时间**（等于 `SM.SMSTDTC`） | 当该关联观测自身无独立日期时，`MIDSDTC` 提供参考日期；**切勿**把 `MIDSDTC` 强行填成该观测自身的 `--DTC`！ |

> [!note] 研究前里程碑与 `EPOCH` / `TAETORD`
> 根据 IG Section 4.4（PDF p.50）：**研究前（pre-study）**疾病里程碑（发生在签署知情同意前，如多年前确诊糖尿病）**没有**关联的 `EPOCH` 或 `TAETORD`；而**研究期间（on-study）**触发但未发生在计划访视的发现，可按计划外访视（unscheduled visit）规则赋值 `VISITNUM`。

---

## 5. IG 3.4 全部 3 条官方 Assumptions 逐条精讲

### Assumption 1：疾病里程碑的定义与 SM 的目的
- 疾病里程碑是研究病程中受试者所关注时间点的观察或活动（observations or activities）。
- **类型在试验层面统一定义在 `TM` 数据集中**（`MIDSTYPE`、`TMDEF`、`TMRPT`）。
- **`SM` 的唯一目的是提供每个受试者里程碑的摘要时间线（summary timeline）**，而不是复制父域。

### Assumption 2：`MIDS` 实例命名规则（2a / 2b）
- **2a（不可重复，`TMRPT = "N"`）**：`MIDS` 可以直接等于 `MIDSTYPE`，也可以采用其缩写（如 `"DIAGNOSIS"` → `"DIAG"`）。同一研究内应固定一致。
- **2b（可重复，`TMRPT = "Y"`）**：`MIDS` 通常为 `MIDSTYPE` 的缩写，且**必须以序号结尾**（always end with a sequence number）。序号**从 1 开始**，并反映该受试者同类里程碑发生的**时间先后顺序**（chronological order）。

### Assumption 3：起止时间与研究日规则（3a / 3b / 3c / 3d）
- **3a（`SMSTDTC` 是关键时间，必须有值）**：虽然 Variables 规范表中 `SMSTDTC` 的 Core 是 `Exp`，但 Assumption 3a 明确写着 ***“must be populated”***！若里程碑是事件（event），可能需在 `TM.TMDEF` 或 Spec 中明确“开始日期”的含义（如症状发作时间 vs 确诊时间 vs 测得异常值时间）。
- **3b（`SMSTDY` 与部分日期）**：若 `SMSTDTC` 仅包含**年**（如 `2005`）或**年月**（如 `2005-10`），**不得计算 `SMSTDY`**（留空）。
- **3c（`SMENDTC` 次要，可空）**：若里程碑是 Finding 且无结束时间，或是事件/干预但尚未结束或未收集结束时间，`SMENDTC` 留空。
- **3d（`SMENDY` 与部分日期）**：若 `SMENDTC` 仅包含**年**或**年月**（或为空），**不得计算 `SMENDY`**（留空）。

---

## 6. 核心难点决策树

### 6.1 一条“里程碑事件”到底进 `SM` 还是进 `DS`？

```mermaid
flowchart TD
    A["看到方案里写的某个 Milestone"] --> B{"它属于研究流程节点还是疾病本身病程节点?"}
    B -- "研究流程: 知情/随机/给药/完成/退出/失访/死亡" --> C["放入 DS (Disposition)<br/>绝对不要放进 SM"]
    B -- "疾病病程: 首次诊断/复发/低血糖发作/疾病进展" --> D{"是否在 TM (Trial Disease Milestones) 中定义了 MIDSTYPE?"}
    D -- "否" --> E["先确认方案是否真要跟踪触发收集的疾病里程碑;<br/>若无TM定义, 仅放父域 MH/CE/AE"]
    D -- "是" --> F["① 完整记录放父域 (MH/CE 等) 并打上 MIDS<br/>② 提炼时间线放 SM (复制 --STDTC/--DTC 到 SMSTDTC)"]
```

### 6.2 父域记录上的 `MIDS` / `RELMIDS` / `MIDSDTC` 怎么填？

```mermaid
flowchart TD
    A["父域或关联域的一条记录"] --> B{"这条记录本身就是 SM 里对应的里程碑吗?"}
    B -- "是 (如首次糖尿病诊断的 MH 或低血糖 CE)" --> C["只填 MIDS (如 DIAG / HYPO1)<br/>RELMIDS 与 MIDSDTC 留空"]
    B -- "否: 它是由里程碑触发或与之有时间关系的记录" --> D["同时填 MIDS (锚点) + RELMIDS (如 DURING/BEFORE/AFTER)<br/>+ MIDSDTC (= 对应 SM.SMSTDTC)"]
```

---

## 7. 官方 Example 1 四表联动精编与逐行解读（PDF p.85–86 & p.415）

IG 3.4 的 `SM` 只有 **Example 1**，演示一项糖尿病研究：关注两类疾病里程碑——**首次糖尿病诊断**（不可重复，来源 `MH`）与**低血糖事件**（可重复，来源 `CE`）。

### 7.1 `tm.xpt`（试验疾病里程碑定义，PDF p.415）

| Row | STUDYID | DOMAIN | MIDSTYPE | TMDEF | TMRPT |
| --: | --- | --- | --- | --- | --- |
| 1 | XYZ | TM | `DIAGNOSIS` | Initial diagnosis of diabetes, the first time a physician told the subject they had diabetes | `N` |
| 2 | XYZ | TM | `HYPOGLYCEMIC EVENT` | Hypoglycemic Event, the occurrence of a glucose level below (threshold level) | `Y` |

### 7.2 `sm.xpt`（受试者疾病里程碑时间线，PDF p.85）

| Row | STUDYID | DOMAIN | USUBJID | SMSEQ | MIDS | MIDSTYPE | SMSTDTC | SMENDTC | SMSTDY | SMENDY |
| --: | --- | --- | --- | --: | --- | --- | --- | --- | --: | --: |
| 1 | XYZ | SM | 001 | 1 | `DIAG` | `DIAGNOSIS` | `2005-10` | | | |
| 2 | XYZ | SM | 001 | 2 | `HYPO1` | `HYPOGLYCEMIC EVENT` | `2013-09-01T11:00` | | `25` | |
| 3 | XYZ | SM | 001 | 3 | `HYPO2` | `HYPOGLYCEMIC EVENT` | `2013-09-24T8:48` ¹ | | `50` | |
| 4 | XYZ | SM | 002 | 1 | `DIAG` | `DIAGNOSIS` | `2010-05-15` | | `-1046` | |

### 7.3 `mh.xpt`（来源父域：诊断记录打上 `MIDS`，PDF p.85）

| Row | STUDYID | DOMAIN | USUBJID | MHSEQ | MHTERM | MHDECOD | MHEVDTYP | MHPRESP | MHOCCUR | MHDTC | MHSTDTC | MHENDTC | MHDY | MIDS |
| --: | --- | --- | --- | --: | --- | --- | --- | --- | --- | --- | --- | --- | --: | --- |
| 1 | XYZ | MH | 001 | 1 | TYPE 2 DIABETES | Type 2 diabetes mellitus | DIAGNOSIS | Y | Y | 2013-08-06 | `2005-10` | | 1 | **`DIAG`** |
| 2 | XYZ | MH | 002 | 1 | TYPE 2 DIABETES | Type 2 diabetes mellitus | DIAGNOSIS | Y | Y | 2013-08-06 | `2010-05-15` | | 1 | **`DIAG`** |

### 7.4 `ce.xpt`（来源父域：低血糖事件打上 `MIDS`，PDF p.86）

| Row | STUDYID | DOMAIN | USUBJID | CESEQ | CETERM | CEDECOD | CECAT | CEPRESP | CEOCCUR | CESTDTC | CEENDTC | MIDS |
| --: | --- | --- | --- | --: | --- | --- | --- | --- | --- | --- | --- | --- |
| 1 | XYZ | CE | 001 | 1 | HYPOGLYCEMIC EVENT | Hypoglycaemia | HYPOGLYCEMIC EVENT | Y | Y | `2013-09-01T11:00` | `2013-09-01T2:30` ¹ | **`HYPO1`** |
| 2 | XYZ | CE | 001 | 1 ¹ | HYPOGLYCEMIC EVENT | Hypoglycaemia | HYPOGLYCEMIC EVENT | Y | Y | `2013-09-24T8:48` ¹ | `2013-09-24T10:00` | **`HYPO2`** |

**逐行要点解读**：
- **`sm.xpt` Row 1（受试者 `001` 诊断）**：来自 `mh.xpt` Row 1（`MHEVDTYP="DIAGNOSIS"`）。因 `TM.TMRPT="N"`，只发生一次，`MIDS="DIAG"`；`SMSTDTC="2005-10"` 属部分日期，故 `SMSTDY` **留空**（Assumption 3b）；无结束时间，`SMENDTC`/`SMENDY` 留空。
- **`sm.xpt` Rows 2–3（受试者 `001` 两次低血糖）**：来自 `ce.xpt` Rows 1–2（`CECAT="HYPOGLYCEMIC EVENT"`）。因 `TM.TMRPT="Y"`，可重复发生，按时间顺序列为 `HYPO1`、`HYPO2`；此例 `SM` 只取了开始时间，`SMENDTC` 未填（印证 Assumption 3c 允许为空），原表 `SMSTDY` 为 25、50，按 2013-08-06 为第 1 天复算为 **27、50**。（**注**：实际编程中若 `ce.xpt` 已收集 `CEENDTC`，推荐同步复制到 `SM.SMENDTC` 并计算 `SMENDY`。）
- **`sm.xpt` Row 4（受试者 `002` 诊断）**：诊断发生在入组前，`2010-05-15` 为完整日期，原表 `SMSTDY = -1046`，按该受试者的第 1 天复算为 **−1179**。该受试者无低血糖事件，故 `SM` 中无低血糖行。
- **父域特点**：`mh.xpt` 与 `ce.xpt` 均**只填了 `MIDS`**，未填 `RELMIDS`/`MIDSDTC`（因为这些记录本身就是里程碑）。

> [!warning] ¹ IG 3.4 原文 PDF（p.85–86）的 5 项排印及复算提示（切勿照抄进真实项目！）
> 1. **文字说明**：PDF p.85 Row 1 解释文字写 `"SMDY is not populated"`，实际变量名是 **`SMSTDY`**。
> 2. **时间前导零缺失**：`sm.xpt` Row 3 与 `ce.xpt` Row 2 写 `2013-09-24T8:48`，标准 ISO 8601 必须两位小时补零：**`2013-09-24T08:48`**。
> 3. **`ce.xpt` 结束时间异常**：Row 1 `CEENDTC` 印为 `2013-09-01T2:30`（缺前导零且早于开始时间 `11:00`，疑似 `12:30` 或 `14:30` 漏印十位 `1`）。
> 4. **`ce.xpt` 序号重复**：Row 1 与 Row 2 的 `CESEQ` 都印成了 `1`，真实数据同一受试者 `CESEQ` 必须唯一（应为 **`1` 和 `2`**）。
> 5. **研究日 `SMSTDY` 算术不一致**：由 `mh.xpt`（`MHDTC=2013-08-06`, `MHDY=1`）反推 `RFSTDTC=2013-08-06`，按无第 0 天公式计算，Row 2（`2013-09-01`）应为 `27`（原文印 `25`）、Row 3（`2013-09-24`）应为 `50`（若按另一基准日推算则与 Row 2 存在偏差）、Row 4（`2010-05-15`）应为 `-1179`（原文印 `-1046`），属 IG 原文示例算术误差。

---

## 8. Spec 撰写与 SAS 编程派生实战手册

### 8.1 编写 SM Spec 的 5 张表必检清单

| Spec 工作表 | 必检项 |
| --- | --- |
| **`Datasets`** | Dataset=`SM`、Label=`Subject Disease Milestones`、Class=`SPECIAL PURPOSE`、Structure=`One record per Disease Milestone per subject`、Keys=`STUDYID, USUBJID, MIDS`、Repeating=`Yes`。 |
| **`Variables`** | 10 列物理顺序严丝合缝；`SMSEQ`/`SMSTDY`/`SMENDY` 为 `Num` 其余 7 列全 `Char`；**Core：Req 6 / Exp 4 / Perm 0**。 |
| **`Methods`** | 逐类写明每种 `MIDSTYPE` 的来源域及筛选条件（如 `MH` 的 `MHEVDTYP='DIAGNOSIS'`、`CE` 的 `CECAT='HYPOGLYCEMIC EVENT'`）、`MIDS` 缩写与序号规则、`SMSTDTC`“开始”口径、`SMSTDY`/`SMENDY` 部分日期不计算规则、`SMSEQ` 按时间排序逻辑。 |
| **`CodeLists`** | `DOMAIN`（`C66734`，固定 `SM`）；`MIDSTYPE` 引用 `TM.MIDSTYPE`（注明不可自造）；`MIDS` 注明命名规则；`SMSTDTC`/`SMENDTC` 为 `ISO 8601 datetime or interval`。 |
| **`ValueLevel` / 父域同步** | 在对应父域（`MH`/`CE` 等）的 Spec 中补加 `MIDS`（及关联发现域中的 `MIDS`/`RELMIDS`/`MIDSDTC`），确保两端口径统一。 |

### 8.2 SAS 从 `TM` + `MH` + `CE` 派生 `SM` 实战模板

> **实跑核查**　从 MH 和 CE 带入按里程碑起点核实的 EPOCH，未匹配或研究前事件保留空值。若适用，须按模型允许的附加列在导出及 Define 中同步声明。

```sas
/* 1. 从各父域抽取已确认的疾病里程碑记录（前提：父域已打好唯一一致的 MIDS 或在此同步生成） */
data sm_raw;
    length studyid $20 domain $2 usubjid $40 mids midtype_src $40 smstdtc smendtc $40;
    set
        mh(where=(mhevdtyp = 'DIAGNOSIS' and not missing(mids))
           in=in_mh
           keep=studyid usubjid epoch mids mhevdtyp mhstdtc mhendtc)
        ce(where=(cecat = 'HYPOGLYCEMIC EVENT' and not missing(mids))
           in=in_ce
           keep=studyid usubjid epoch mids cecat cestdtc ceendtc)
    ;
    domain = 'SM';
    if in_mh then do;
        midtype_src = 'DIAGNOSIS';
        smstdtc = strip(mhstdtc);
        smendtc = strip(mhendtc);
    end;
    else if in_ce then do;
        midtype_src = 'HYPOGLYCEMIC EVENT';
        smstdtc = strip(cestdtc);
        smendtc = strip(ceendtc);
    end;
    keep studyid domain usubjid mids midtype_src smstdtc smendtc epoch;
run;

/* 2. 与 TM 校验 MIDSTYPE 合法性 + 关联 DM.RFSTDTC 计算研究日 */
proc sql;
    create table sm_joined as
    select a.studyid, a.domain, a.usubjid, a.mids,
           b.midstype, b.tmrpt,
           a.smstdtc, a.smendtc, a.epoch,
           d.rfstdtc
    from sm_raw as a
    left join tm as b
        on a.studyid = b.studyid and a.midtype_src = b.midstype
    left join dm as d
        on a.studyid = d.studyid and a.usubjid = d.usubjid
    order by a.studyid, a.usubjid, a.smstdtc, a.mids;
quit;

/* 3. 按时间先后分配 SMSEQ，并严格处理部分日期研究日 */
data sm_final;
    retain studyid domain usubjid smseq mids midstype epoch smstdtc smendtc smstdy smendy;
    set sm_joined;
    by studyid usubjid;
    call missing(smstdy, smendy); /* 防止 retain 列在部分日期/空结束日期行上继承上一行研究日 */

    /* 校验 MIDSTYPE 必须存在于 TM */
    if missing(midstype) then
        put "ERR" "OR: MIDSTYPE 不存在于 TM 中 USUBJID=" usubjid " MIDS=" mids;

    if first.usubjid then smseq = 0;
    smseq + 1;

    /* 计算 SMSTDY / SMENDY：仅当起止日期与 RFSTDTC 均为完整 YYYY-MM-DD（长度>=10）时计算，无第 0 天 */
    if index(strip(smstdtc), '/') = 0 and prxmatch('/^\d{4}-\d{2}-\d{2}(T\d{2}(:\d{2}(:\d{2}(\.\d+)?)?)?(Z|[+-]\d{2}:\d{2})?)?$/', strip(smstdtc)) and index(strip(rfstdtc), '/') = 0 and prxmatch('/^\d{4}-\d{2}-\d{2}(T\d{2}(:\d{2}(:\d{2}(\.\d+)?)?)?(Z|[+-]\d{2}:\d{2})?)?$/', strip(rfstdtc)) then do;
        _sdt = input(substr(strip(smstdtc), 1, 10), ?? yymmdd10.);
        _rfd = input(substr(strip(rfstdtc), 1, 10), ?? yymmdd10.);
        if not missing(_sdt) and not missing(_rfd) then
            smstdy = _sdt - _rfd + (_sdt >= _rfd);
    end;
    if index(strip(smendtc), '/') = 0 and prxmatch('/^\d{4}-\d{2}-\d{2}(T\d{2}(:\d{2}(:\d{2}(\.\d+)?)?)?(Z|[+-]\d{2}:\d{2})?)?$/', strip(smendtc)) and index(strip(rfstdtc), '/') = 0 and prxmatch('/^\d{4}-\d{2}-\d{2}(T\d{2}(:\d{2}(:\d{2}(\.\d+)?)?)?(Z|[+-]\d{2}:\d{2})?)?$/', strip(rfstdtc)) then do;
        _edt = input(substr(strip(smendtc), 1, 10), ?? yymmdd10.);
        _rfd = input(substr(strip(rfstdtc), 1, 10), ?? yymmdd10.);
        if not missing(_edt) and not missing(_rfd) then
            smendy = _edt - _rfd + (_edt >= _rfd);
    end;

    /* 提醒：部分日期 SMSTDTC 允许存在但不可强行补全；SMSTDTC 为空须告警 */
    if missing(smstdtc) then
        put "WAR" "NING: SMSTDTC 缺失（违反 Assumption 3a）USUBJID=" usubjid " MIDS=" mids;

    label
        studyid  = "Study Identifier"
        domain   = "Domain Abbreviation"
        usubjid  = "Unique Subject Identifier"
        smseq    = "Sequence Number"
        mids     = "Disease Milestone Instance Name"
        midstype = "Disease Milestone Type"
        smstdtc  = "Start Date/Time of Milestone"
        smendtc  = "End Date/Time of Milestone"
        smstdy   = "Study Day of Start of Milestone"
        smendy   = "Study Day of End of Milestone"
    ;
    keep studyid domain usubjid smseq mids midstype epoch smstdtc smendtc smstdy smendy;
run;
```

---

## 9. 与其他域的跨表一致性勾稽矩阵

| 关联域 | 关键勾稽规则（QC 必查） |
| --- | --- |
| [[TM_试验疾病里程碑]] | **成对提交**：有 `SM` 必须有 `TM`；`SM.MIDSTYPE` 集合 ⊆ `TM.MIDSTYPE`；`TM.TMRPT = "N"` 时同一受试者下该类型至多 1 条记录；`TM.TMRPT = "Y"` 时 `MIDS` 须以递增序号结尾。 |
| [[DM_人口学]] | `SM.USUBJID` ⊆ `DM.USUBJID`；`SMSTDY`/`SMENDY` 与 `DM.RFSTDTC` 差值精确对齐（无 0，部分日期为空）。 |
| [[MH_病史]] / [[CE_临床事件]]（父域） | 通过 `(USUBJID, MIDS)` 与父域里程碑记录一一对应；`SM.SMSTDTC` = 父域 `--STDTC`（或 Findings 的 `--DTC`）；`SM.SMENDTC` = 父域 `--ENDTC`（如有）；父域里程碑本身不得填 `RELMIDS`/`MIDSDTC`。 |
| 关联域（`FA`/`LB`/`CM` 等） | 若其他域填了 `MIDS`、`RELMIDS`、`MIDSDTC`，则 `(USUBJID, MIDS)` 必须在 `SM` 中存在，且 `MIDSDTC = SM.SMSTDTC`。 |
| [[DS_处置]] | 无包含/替代关系；检查 `SM` 中未误混入随机/知情/完成/退出等研究处置节点。 |
| [[CO_评论]] | 如对里程碑有自由文本备注，在 `CO` 中以 `RDOMAIN="SM"`、`IDVAR="SMSEQ"`、`IDVARVAL=strip(put(SMSEQ,best.))` 挂接。 |

---

## 10. 常见错误清单 + Pinnacle 21 核查对照与 cSDRG 解释模板

### 10.1 高频错误快速自查表

| 类别 | 典型错误 | 正确做法 |
| --- | --- | --- |
| **TM 对齐** | 提交 `SM` 却未提交 `TM`；或 `SM.MIDSTYPE` 拼写与 `TM.MIDSTYPE` 不同 | 同步提交 `TM`，并关联校验 `MIDSTYPE` 逐字符一致 |
| **命名** | 同一受试者 `MIDS` 重复；或 `TMRPT="Y"` 的 `MIDS` 没带序号/序号乱序/从 0 开始 | 受试者内 `MIDS` 唯一；可重复类型从 1 递增且按时间先后编号 |
| **命名** | `TMRPT="N"` 的类型却为同一受试者生成了多条 SM 记录 | 核对方案与 `TM.TMRPT` 定义 |
| **时间** | `SMSTDTC` 为空（误以为 Core=`Exp` 就可以不填） | Assumption 3a 要求关键时间 `SMSTDTC` 必须有值 |
| **时间** | 部分日期（`2005-10`）被强行补成 `2005-10-01` 并算出 `SMSTDY` | 保留原始部分日期，`SMSTDY`/`SMENDY` 留空 |
| **时间** | 研究日出现 `0`、诊断在参考日前却算出正数、`SMENDTC < SMSTDTC` | 无第 0 天；参考日前为负；核查 ISO 时间补零与顺序 |
| **父域联动** | 在本身就是里程碑的 `MH`/`CE` 记录上误填了 `RELMIDS`/`MIDSDTC` | 里程碑本体记录只填 `MIDS` |
| **边界** | 把每条 `MH`/`CE` 都搬进 `SM`；或把随机/知情/完成放进 `SM`；或自创 `SMOCCUR` | `SM` 只装 `TM` 定义的疾病里程碑；研究处置放 `DS` |

### 10.2 高频 Pinnacle 21（SDTMIG 3.4）核查提示与 cSDRG 说明模板

| 典型 P21 提示方向（参考 ID） | 常见触发原因 | 是真错吗？ / 标准处理与 cSDRG 话术 |
| --- | --- | --- |
| `SD1248` / `SD1249`（`MIDSTYPE` 不在 `TM` 中 / 缺 `TM`） | `SM` 与 `TM` 未配套提交或取值不一致 | **真错，必改**。补交 `TM` 或修正 `MIDSTYPE` 精确匹配。 |
| 受试者引用完整性检查点（`USUBJID` 不在 `DM` 中；具体规则号以目标 P21 规则库为准） | 受试者不在 `DM` | **真错，必改**。核查受试者集合一致性。 |
| `SD0061` / `SD1090`（`MIDS` 在受试者内重复） | 违反官方 Key `STUDYID, USUBJID, MIDS` | **真错，必改**。可重复类型须加递增序号区分。 |
| `SD1049` / `SD1050`（`SMSTDTC`/`SMENDTC` 为空或非 ISO 8601） | 漏填 `SMSTDTC` 或小时缺前导零（如 `T8:48`） | `SMSTDTC` 缺失或格式非法：**真错，必改**；`SMENDTC` 因未结束/Finding 无结束时间为空：**合法**，在 cSDRG 注明 *"SMENDTC is null for diagnosis findings and events without a recorded end date."* |
| `SD1214` / `SD1215`（部分日期存在 `SMSTDY`/`SMENDY` 或缺失预期） | 部分日期误算研究日，或完整日期漏算研究日 | **真错，必改**。严格按 Assumption 3b/3d 执行。 |
| 变量元数据检查点（变量顺序/Label 与 IG 3.4 / Define-XML 不符；具体规则号以目标 P21 规则库为准） | 与 IG 3.4 10 列物理顺序或官方 Label 不一致 | **真错，必改**。对照本文第 3 节逐字修正。 |

---

## 11. SDTMIG v3.4 vs v3.3 完整差异清单（含 Appendix E p.455）

| 变更项 | SDTMIG v3.3 | SDTMIG v3.4 | Spec 升级动作 |
| --- | --- | --- | --- |
| **`USUBJID` Notes** | 旧版描述 | 更新 `USUBJID` 的 CDISC Notes 描述以与全库其他域保持一致 | 同步更新 Variables Spec 说明列 |
| **日期格式列** | `ISO 8601` | `SMSTDTC`、`SMENDTC` 细化为 **`ISO 8601 datetime or interval`** | 更新 Variables Spec 格式列与 Define-XML |
| **域级版本号** | Domain Version 1.0 | **取消**域级版本号（统一随 SDTMIG v3.4） | 更新 TS `SDTIGVER=3.4`、`SDTMVER=2.0` |
| **配套 `TM` 域变更** | `TM.TMDEF` Role 为 `Rule` | **`TM.TMDEF` Role 改为 `Variable Qualifier`**（Variable Qualified: `MIDSTYPE`） | 升级 `TM` Spec 时务必同步修改 `TMDEF` 角色！ |
| **变量清单 / 数量 / Key** | 10 变量；`STUDYID, USUBJID, MIDS` | **完全不变** | 无需增删列 |

项目级全库版本差异见 [[10_版本差异_v3.3与v3.4]]。

---

## 12. 原文页码速查与进阶自测题

### 12.1 原文页码速查（`SDTMIG_v3.4.pdf`）

| 内容 | PDF 页码 |
| --- | --- |
| Dataset-level Metadata 表（`SM` 官方 Keys） | 17 |
| Section 4.4 Disease Milestone 命名、`MIDS`/`RELMIDS`/`MIDSDTC` 与 `EPOCH`/`VISITNUM` | 49–50 |
| `SM` 变量规范表（Specification，10 标准变量） | 84 |
| `SM` Assumptions 1–3（含 2a/2b、3a–3d） | 84–85 |
| `SM` Example 1（`sm.xpt`、`mh.xpt`、`ce.xpt`） | 85–86 |
| 配套 `TM`（Trial Disease Milestones）规范与 Example 1 | 415 |
| Appendix E（v3.4 相对 v3.3 `SM` 及 `TM` 修订历史） | 455, 458 |

### 12.2 进阶自测题（8 题，点击展开答案）

> [!question]- 题 1：`SM` 的 IG 3.2.1 官方 Primary Key 是什么？`SMSEQ` 的排序要求是什么？
> 官方 Keys 为 **`STUDYID, USUBJID, MIDS`**。`SMSEQ` 为必填 Identifier（Req），IG 规定应按**时间先后顺序**（chronological order）分配并确保受试者内唯一。

> [!question]- 题 2：受试者签署知情同意、随机化、完成试验属于“里程碑”，应该放进 `SM` 还是 `DS`？
> 全部放进 **[[DS_处置]]**。`SM` 只装疾病本身病程中、且在 `TM` 中定义过的疾病里程碑（如首次诊断、低血糖发作），不装研究流程处置事件。

> [!question]- 题 3：某糖尿病受试者在入组期间没有发生任何低血糖事件，需要在 `SM` 里建一行 `SMOCCUR = "N"` 的记录吗？
> **不需要，而且绝对不能自创 `SMOCCUR`。** `SM` 没有 `--PRESP`/`--OCCUR` 变量，发生才建行（见官方 Example 1 受试者 `002`）。

> [!question]- 题 4：`SM.SMSTDTC` 在规范表里标的是 `Exp`，那是不是可以经常留空？部分日期（如 `2005-10`）要怎么处理？
> **不能随便留空**。Assumption 3a 明确指出 `SMSTDTC` 是关键时间，**`must be populated`**。若只收集到年月（`2005-10`），必须原样保留（**不可**补成 `2005-10-01`），且对应的 **`SMSTDY` 必须留空**（Assumption 3b）。

> [!question]- 题 5：如果 `CE` 域中有一条低血糖记录“本身就是” `HYPO1` 里程碑，这条 `CE` 记录上要填 `RELMIDS` 和 `MIDSDTC` 吗？
> **不要填 `RELMIDS` 和 `MIDSDTC`，只填 `MIDS = "HYPO1"`。** `RELMIDS` 和 `MIDSDTC` 仅用于那些“不是里程碑本身、但由里程碑触发或与之有时间关系的其他观测记录”（如低血糖发作时采集的血糖测量 `LB`/`FA`）。

> [!question]- 题 6：在 `TM` 中，`DIAGNOSIS` 的 `TMRPT = "N"`，`HYPOGLYCEMIC EVENT` 的 `TMRPT = "Y"`。受试者发生了 2 次低血糖，它们的 `MIDS` 该怎么命名？
> `DIAGNOSIS` 可直接用 `DIAGNOSIS` 或固定缩写（如 `DIAG`）；可重复的 `HYPOGLYCEMIC EVENT` 必须以从 1 开始、体现时间先后顺序的序号结尾，如 **`HYPO1`** 和 **`HYPO2`**（全研究保持统一命名与补零规则）。

> [!question]- 题 7：伴随 `SM` 升级到 SDTMIG v3.4 时，配套的 `TM` 域哪一个变量的 Role 发生了变化？
> **`TM.TMDEF`** 的 Role 从旧版的 `Rule` 改为了 **`Variable Qualifier`**（Variable Qualified 为 `MIDSTYPE`），详见 Appendix E p.458。

> [!question]- 题 8：官方 Example 1 的 `sm.xpt` 和 `ce.xpt`（PDF p.85–86）中暗藏了哪些原文排版和研究日计算问题？
> ① 文字把 `SMSTDY` 误写为 `SMDY`；② `2013-09-24T8:48` 小时缺前导零（应为 `T08:48`）；③ `ce.xpt` Row 1 `CEENDTC` 印成 `2013-09-01T2:30`（缺前导零且早于开始时间）；④ `ce.xpt` 两行的 `CESEQ` 均印为 `1`（应为 `1` 和 `2`）。 ⑤ 按两名受试者各自的 `MHDY=1` 复算，SM 第 2、4 行分别为 27 和 −1179。

---

## 相关笔记

- [[00_SDTM教程总索引]]
- [[03_域的分类与数据集结构]]
- [[04_变量角色与Core属性]]
- [[05_变量命名与派生规则]]
- [[06_日期时间与ISO8601]]
- [[07_受控术语与编码]]
- [[TM_试验疾病里程碑]]
- [[MH_病史]]
- [[CE_临床事件]]
- [[DS_处置]]
- [[AE_不良事件]]
- [[FA_发现类About总论]]
- [[DM_人口学]]
- [[SV_受试者访视]]
- [[SUPP_补充限定]]
- [[RELREC_记录关系]]
- [[CO_评论]]
- [[09_DefineXML与Pinnacle21]]
- [[10_版本差异_v3.3与v3.4]]
