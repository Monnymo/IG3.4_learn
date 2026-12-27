---
title: TA 试验臂（Trial Arms）
tags:
  - SDTM
  - SDTMIG34
  - 试验设计域
  - TA
  - Spec参考
category: 试验设计域
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
related:
  - "[[00_SDTM教程总索引]]"
  - "[[TE_试验元素]]"
  - "[[TS_试验汇总]]"
  - "[[TV_试验访视]]"
  - "[[TI_入排标准]]"
  - "[[DM_人口学]]"
  - "[[SE_受试者元素]]"
  - "[[CT_通用_基础受控术语]]"
created: 2026-12-06
updated: 2026-12-20
---

# TA 试验臂（Trial Arms）

> [!summary] 定位：写 TA Spec 的单点参考手册（无需再翻 IG 3.4）
> - TA 是试验设计模型（Trial Design Model）的核心骨架数据集，按 **“每条计划臂 × 路径上每次出现的元素”** 展开，定义方案原本打算怎么分组、每组依次经历哪些 `EPOCH` 与 `ELEMENT`。
> - 本文档完整收录 **SDTMIG v3.4 Section 7.1–7.2.1（PDF 第 382–402 页）** 及 **Appendix E（PDF p.453, 458）** 的全部概念定义、**10 个标准变量逐字规范**、`(EPOCH)` 受控术语约束、**12 条 Assumptions**、**7.2.1.1 全部 4 大议题（Issues）**、**7 个官方 Trial Design Examples 精编**、跨表勾稽矩阵、Spec/SAS 实战及 P21/cSDRG 话术。
> - 配套受控术语总表见 [[CT_通用_基础受控术语]]（`EPOCH` C99079）；元素字典见 [[TE_试验元素]]。
> - Excel 可直接复制粘贴的 Spec 模板：[TA_Variables_IG34.csv](../11_Spec模板库/TA_Variables_IG34.csv)（UTF-8 with BOM，10 个标准变量）。

分类：试验设计域 ｜ 总索引：[[00_SDTM教程总索引]] ｜ 姊妹域：[[TE_试验元素]] ｜ 相关：[[TV_试验访视]]、[[TS_试验汇总]]、[[DM_人口学]]、[[SE_受试者元素]]、[[CT_通用_基础受控术语]]

---

## 1. TA 定位、核心概念与边界（放什么 / 不放什么）

> [!note] 试验设计域没有 `USUBJID`
> `TA`、`TE`、`TV`、`TD`、`TM`、`TI`、`TS` 描述的是**方案计划（Trial-level Plan）**，不是受试者数据。审评员通过试验设计域可在不翻阅方案全文的情况下：快速理解试验设计、跨研究对比设计特征、检索特定设计类型、并核对受试者的计划与实际治疗/访视（IG 3.4 §7.1.1，对标 ICH E3 Section 9.1 / Annex IIIa–IIIb）。

### 1.1 Trial Design 五大核心概念（IG 3.4 §7.1.2）

| 概念 | 英文 | 定义与层级关系 | 在 TA 中如何体现 |
|---|---|---|---|
| **试验阶段** | `Epoch` | 贯穿整个试验的高层级时间段，服务于研究主要目的（如筛查、导入、治疗、随访） | `EPOCH` 列；跨臂可比较，**不可复用同名** |
| **试验臂** | `Arm` | 贯穿整个试验的一条**完整计划路径**（通俗称“治疗组”） | `ARMCD` / `ARM`；完整路径数 = 臂数 |
| **研究单元格** | `Study Cell` | 一条臂在某个 `Epoch` 上的切片（`Arm × Epoch` 组合），承载该阶段的治疗策略 | **无独立数据集**，由相同的 `ARMCD + EPOCH` 一组记录隐式构成 |
| **试验元素** | `Element` | 最小可复用积木，代表有明确目的、起点和终点的一段干预或非干预时间 | `ETCD` / `ELEMENT`；一个 Study Cell 可含 1 个或多个 Element |
| **分支点** | `Branch` | 受试者被分配到不同臂的分叉时刻（可为随机化、疗效评估或受试者选择） | `TABRANCH`；记在分叉发生前那个元素的末尾行 |

> [!tip] “Treatment”一词在三层粒度上的区别（IG §7.1.2）
> - **Epoch 层**：跨臂中性，不区分具体臂或剂量（如 3 周期交叉的三个治疗期都只是药物 X 治疗期，命名为 `TREATMENT 1`/`2`/`3`）。
> - **Study Cell 层**：对应具体臂的高层治疗策略（如 `Placebo` vs `Drug X`，通常不含剂型/频次细节；但 BE 试验比较静脉与口服时，给药途径属于 Study Cell 差异）。
> - **Element 层**：可写具体给药细节（如化疗单周期连续 5 天每日 100 mg）。

### 1.2 放什么 / 不放什么

| ✅ 放 TA | ❌ 不放 TA（应放哪里） |
|---|---|
| 方案中所有**完整**臂路径（含单臂研究的 1 条臂） | 受试者实际经过的元素与日期 → [[SE_受试者元素]] |
| 所有阶段元素：Screen、Run-in、Treatment、Rest、Washout、Follow-up 等 | 筛选失败、未分组、多阶段截短臂代码 → [[DM_人口学]] 的 `ARMNRS` / `ARMCD` |
| 交叉试验中按治疗顺序区分的每条序列臂（如 `P-5-10`、`5-P-10`） | 元素的起止规则与计划时长（`TESTRL`/`TEENRL`/`TEDUR`）→ [[TE_试验元素]] |
| 同一元素在不同臂、不同 Epoch 或同一臂内重复出现的**每一次** | 访视名称与计划访视窗口 → [[TV_试验访视]] |
| 臂间分叉规则 `TABRANCH` 与臂内跳转规则 `TATRANS` | 实际入组人数、剂量、盲法汇总 → [[TS_试验汇总]] / [[EX_暴露]] |

---

## 2. 数据集级元数据与物理结构（Datasets Spec 直接抄）

| 元数据属性 | 标准取值 | 备注 |
|---|---|---|
| Dataset Name | `TA` | 域缩写大写 |
| Filename | `ta.xpt` | SAS Transport V5 文件名小写 |
| Dataset Label | `Trial Arms` | ≤40 字符 |
| Class | `TRIAL DESIGN` | 试验设计类（IG 表中写 `Trial Design`） |
| Structure | `One record per planned Element per Arm` | 每条臂的每个计划元素一次一行 |
| Purpose | `Tabulation` | 制表数据集 |
| Repeating | `Yes` | 同一研究多行 |
| IsReferenceData | `Yes` | 试验级参考数据（不含 `USUBJID`） |
| Primary Keys | `STUDYID`, `ARMCD`, `TAETORD` | 唯一主键 |
| 是否有 `--SEQ` | **无** | 不设 `TASEQ`；顺序由 `TAETORD` 表达 |
| 允许追加变量 | 无 | 试验设计表不在 §8.4 `SUPP--` 父域范围内；额外说明保留在方案或适用元数据文档（cSDRG/Define-XML） |
| 标准变量总数 | **10 个** | **Req 7 / Exp 2 / Perm 1**；**Char 9 / Num 1**（仅 `TAETORD` 为 Num） |

> [!warning] 当前 Trial Design 模型的固有局限（IG 3.4 §7.1.3，PDF p.384）
> IG 明确指出模型在以下“**不确定数量（indefinite）**”场景存在局限：
> 1. 无限重复的元素（如化疗直到疾病进展）→ 提交时按**试验实际发生的最大周期数**展开（见 Example 4）；
> 2. 不确定数量的随访访视（如生存随访）；
> 3. 不确定数量的 Epoch（持续加量队列）；
> 4. 不确定数量的 Arm（逐剂量新开队列的剂量递增研究）。

---

## 3. 10 个标准变量逐字规范表（Variables Spec 直接抄）

> Excel 直接复制粘贴：[TA_Variables_IG34.csv](../11_Spec模板库/TA_Variables_IG34.csv)（UTF-8 with BOM）。

| # | Variable Name | 官方 Variable Label | Type | CT / Codelist / Format¹ | Role | Core | Spec 常用 Origin | CDISC Notes 完整细则与中文说明 |
|---:|---|---|---|---|---|---|---|---|
| 1 | `STUDYID` | Study Identifier | Char | — | Identifier | **Req** | Protocol | `Unique identifier for a study.` 全研究唯一标识，必须与 DM、TE、TS、SE 等所有域完全一致。 |
| 2 | `DOMAIN` | Domain Abbreviation | Char | `TA` | Identifier | **Req** | Assigned | `Two-character abbreviation for the domain.` 固定填 `"TA"`。 |
| 3 | `ARMCD` | Planned Arm Code | Char | `*` | **Topic** | **Req** | Assigned / Protocol | **限长 20 字符**，无特殊字符限制。较一般短代码更宽，以便容纳交叉试验拼接码（如 7 周期双字母+连字符恰好 20 字符 `AB-CD-EF-GH-IJ-KL-MN`）。TA 中为 **Topic**，与 `ARM` 严格 1:1。 |
| 4 | `ARM` | Description of Planned Arm | Char | `*` | Synonym Qualifier | **Req** | Assigned / Protocol | `Name given to an arm or treatment group.` 计划臂名称，可读描述；必须与 `ARMCD` 1:1 对应并被 DM 逐字引用。 |
| 5 | `TAETORD` | Planned Order of Element within Arm | **Num** | — | **Timing** | **Req** | Assigned | `Number that gives the order of the element within the arm.` 整数，通常从 1 递增；允许跳号（见 Ex6），但同一臂内不可重复且大小必须反映顺序。 |
| 6 | `ETCD` | Element Code | Char | `*` | **Record Qualifier** | **Req** | Assigned | **限长 8 字符**，无特殊字符限制。编程用短代码，不要求符合变量名规则。⚠️ **在 TA 中是 `Record Qualifier`，在 TE/SE 中才是 `Topic`**！必须来自 `TE.ETCD`。 |
| 7 | `ELEMENT` | Description of Element | Char | `*` | Synonym Qualifier | Perm | Assigned | `The name of the element. The same element may occur more than once within an arm.` 同一元素可在臂内重复出现。虽为 Perm，但项目实践通常同步填充并与 `TE.ELEMENT` 逐字一致。 |
| 8 | `TABRANCH` | Branch | Char | — | **Rule** | Exp | Protocol | **臂间分支规则**：元素结束处存在分叉点时，受试者进入本臂所满足的结果条件（如 `"Randomization to DRUG X"`）。**无 `if` 语句**；v3.4 Role 为 **`Rule`**。 |
| 9 | `TATRANS` | Transition Rule | Char | — | **Rule** | Exp | Protocol | **臂内跳转规则**：若允许不按下一 `TAETORD` 顺序行进，写明跳转条件与目标元素/Epoch（如 `"Responders go to washout"`）；为空表示默认去下一元素。v3.4 Role 为 **`Rule`**。 |
| 10 | `EPOCH` | Epoch | Char | `(EPOCH)` | **Timing** | **Req** | Assigned / Protocol | `Name of the trial epoch with which this element of the arm is associated.` 绑定 **`(EPOCH)`（`C99079`）**；同一 `ARMCD + EPOCH` 构成一个 Study Cell。 |

> **IG 原文表注¹**：`*` 表示可能受控术语约束（申办方定义值或跨域引用）；`(EPOCH)` 表示绑定 CDISC/NCI 官方代码表 `C99079`。

---

## 4. 受控术语 `(EPOCH)` 与核心辨析

### 4.1 `EPOCH`（`C99079`，Extensible = Yes）常用值与命名策略

完整参考见 [[CT_通用_基础受控术语]]。在 `TA` 中常用标准词：

| Submission Value | Decode | 适用场景 | 避坑提醒 |
|---|---|---|---|
| `SCREENING` | Screening | 筛选期 | 首阶段最常用 |
| `RUN-IN` | Run-in | 导入期 | 含连字符 |
| `TREATMENT` | Treatment | 单一治疗期 | 多个类似治疗期**不可都叫 `TREATMENT`** |
| `TREATMENT 1`, `TREATMENT 2`… | Treatment 1, 2… | 交叉/多阶段同类治疗期 | IG 推荐“**CT 词 + 空格 + 序号**”，勿强行塞进标准词表 |
| `WASHOUT 1`, `WASHOUT 2`… | Washout 1, 2… | 多周期洗脱期 | 以锁定 CT 是否含 `WASHOUT` 为准；无则按扩展声明 |
| `BLINDED TREATMENT` | Blinded Treatment | 盲态治疗期 | 优于笼统的 `TREATMENT 1`（Assumption 10b） |
| `OPEN LABEL TREATMENT` | Open Label Treatment | 开放标签治疗期 | 中间是**空格**，无连字符 |
| `INDUCTION TREATMENT` / `CONTINUATION TREATMENT` | — | 诱导/巩固治疗期 | 见 Example 7（核对锁定 CT，必要时标记 ExtendedValue） |
| `FOLLOW-UP` | Follow-up | 随访期 | 中间有**连字符** |

### 4.2 极易混淆的 4 组概念/变量

1. **`TABRANCH` vs `TATRANS`（都是 `Rule` 角色，语义完全不同）**：
   - `TABRANCH` = **臂与臂之间分叉**（决定受试者属于哪条臂）：同一个分叉点分散写在多条臂的对应行上，每行**只陈述进入本臂的事实，绝不写 `if`**（如 `"Randomized to Drug A"`）。
   - `TATRANS` = **同一条臂内部跳转**（跳过后续元素，仍是同一条臂）：**必须带 `if` 条件和目标**（如 `"If disease progression, go to Follow-up Epoch"`）。
2. **`ETCD` 在 TA vs TE 中的 Role 差异**：
   - `TA` 的 Topic 是 `ARMCD`，因此 `ETCD` 在 `TA` 中是 **`Record Qualifier`**。
   - `TE`（及 `SE`）的 Topic 是 `ETCD`。写 Spec 和 Define-XML 时**切勿整列复制混淆**！
3. **`TAETORD` vs `ETCD`**：
   - `TAETORD` 回答“本臂第几步”，`ETCD` 回答“这一步是什么积木”。同一 `ETCD` 可在同一臂重复出现（如 `TRTA → REST → TRTA → REST`），必须给不同 `TAETORD`（如 2, 3, 4, 5）。
4. **`EPOCH` vs `ELEMENT`**：
   - `EPOCH` 不可跨阶段复用（不同治疗期必须叫 `TREATMENT 1`/`2`/`3`）；`ELEMENT` 可跨臂、跨 Epoch、臂内反复复用（如 `REST` 同时出现在 `WASHOUT 1` 与 `WASHOUT 2`）。

---

## 5. IG 3.4 官方 12 条 Assumptions 与 7.2.1.1 Issues 全量精讲

### 5.1 TA Assumptions 1–12（PDF p.385–386）

| # | 核心主题 | 官方规则与 Spec 落地要求 |
|---:|---|---|
| **1** | `TAETORD` 取值 | 整数，通常从 1 递增；允许跳号（如 Ex6 为了跨臂对齐把某臂 Follow-up 编为 10），但**大小顺序必须严格等于元素在臂内的实际顺序**。 |
| **2** | 跨臂对齐与复用 | 不同臂中相同的 `TAETORD` 未必处于同一时间点（视设计而定）。同一元素可在一条臂内出现多次。 |
| **3** | `TABRANCH` 挂靠位置 | 描述分支决策点对本臂的结果。分支发生在 Epoch 之间，**记在该分支点前结束的那个元素记录上**（如筛选结束时随机化 → 记在 `SCRN` 行）。 |
| **4** | 非随机化分支 | 分支决策未必是随机化，也可能是疗效评估（Response evaluation）、受试者选择（Subject choice）等。 |
| **5** | 随机到首剂的小间隔 | 若随机化与开始治疗之间间隔很短且受试者极少在此期间退出，**无需**单独为这段等待建一个元素。 |
| **6** | 最长完整路径原则 | 若干高度相关、属于同一臂的短路径与长路径，**TA 只列最长、最完整的路径**；短路径通过 `TATRANS` 说明。 |
| **7** | `TATRANS` 格式 | 若某元素末尾不存在臂内缩短路径的决策，`TATRANS` 留空；若存在，推荐句式：`"If condition X is true, then go to epoch Y"` 或 `"If condition X is true, then go to element with TAETORD = 'Z'"`。 |
| **8** | `EPOCH` 与盲态视角 | `EPOCH` 是跨臂比较的概念基础，也是**盲态下唯一不暴露组别的时间段标签**（盲态参与者不知 `ARM`/`ETCD`，但清楚 `EPOCH`）。 |
| **9** | `EPOCH` 可比性 | 不同臂中具有相同 `EPOCH` 值的元素必须在某种意义上“可比较”（相似程度随试验设计而变）。 |
| **10a** | 同类多 Epoch 命名 | 多个目的相同的阶段（如多期治疗/洗脱），推荐用**受控术语 + 数字序号**（如 `TREATMENT 1`、`TREATMENT 2`），利用可扩展性避免向标准 CT 词表堆砌带编号术语。 |
| **10b** | 优先用更具体 CT 词 | 若存在除顺序外还能区分性质的标准词（如 `BLINDED TREATMENT`、`OPEN LABEL TREATMENT`），**优先使用更具体词**，不要笼统写 `TREATMENT 1`/`2`。 |
| **11** | Study Cell 隐式定义 | TA 不显式设 `STUDYCELL` 变量；**同一 `ARMCD + EPOCH`** 的记录集合（含其内部 `TATRANS`）共同构成一个 Study Cell。 |
| **12** | 跨表 `EPOCH` 唯一性 | `EPOCH` 可作为 `EX`、`DS` 等受试者级域的 Timing 变量，因此**不同 Epoch 必须有不同名称**（3 周期交叉绝不能全部叫 `TREATMENT`）。 |

### 5.2 Section 7.2.1.1 Trial Arms Issues 四大议题（PDF p.402）

1. **区分 Branch（分支）与 Transition（跳转）**
   - `Branch` 产生新臂，无 `if` 从句，同一分支点在每条分叉臂上各写一行；`Transition` 是同臂内选择，带 `if` 从句。
   - 建模时某个决策点究竟算“分出新臂”还是“同臂内变异”，**取决于试验主要比较目标**（如 Example 7 的 RTOG 93-09）。
   - **警惕 `Cohort`（队列）一词**：方案里常把按时间先后入组的人群叫 `cohort`，其含义因方案而异，**不等同于 `Arm`**。
2. **未分配完整臂的受试者（Subjects Not Assigned to an Arm）**
   - 未到达首个分支点（筛败/未随机）或仅通过首个分支点未完成最终分支点的受试者，其特殊值/截短代码**只在 `DM` 中表示，绝不进入 `TA`**；`TA` 只收录**完整臂路径**（参见 [[DM_人口学]] Assumption 4a/4b）。
3. **如何定义 Epoch（Defining Epochs）**
   - 盲态试验较容易：直接看**盲态视角（Blinded View）**即可确定 Epoch。
   - 开放标签试验：依据**跨臂比较目标**划分；若同臂内有大量变异路径，通常定义更宽泛的 Epoch（如 `INDUCTION TREATMENT`、`CONTINUATION TREATMENT`）。
4. **`Rule` 角色变量（Rule Variables）**
   - `TABRANCH` 与 `TATRANS`（以及 `TE` 的 `TESTRL`/`TEENRL`、`TV` 的规则变量）的 Role 为 **`Rule`**，当前以**人类可读文本**填写；v3.4 明确移除旧版“可执行代码”表述，说明未来预计提供机器可读规则机制。

---

## 6. IG 3.4 官方 7 个 Trial Design Examples 精编（PDF p.387–402）

建模标准五件套：**Study Schema → Prospective View → Retrospective View →（盲态时）Blinded View → Trial Design Matrix → `ta.xpt`**。先画矩阵（行=臂，列=Epoch，格=元素），再展开成表并补写 `TABRANCH`/`TATRANS`。

### Example 1：3 臂平行设计（含导入期，完整展开）〔PDF p.387–389〕

**Trial Design Matrix**：

| Arm | `SCREENING` | `RUN-IN` | `TREATMENT` |
|---|---|---|---|
| Placebo | Screen | Run-in | Placebo |
| A | Screen | Run-in | Drug A |
| B | Screen | Run-in | Drug B |

**`ta.xpt`**（9 行，对应 TE 的 5 个唯一元素）：

| STUDYID | DOMAIN | ARMCD | ARM | TAETORD | ETCD | ELEMENT | TABRANCH | TATRANS | EPOCH |
|---|---|---|---|---:|---|---|---|---|---|
| EX1 | TA | P | Placebo | 1 | SCRN | Screen | | | SCREENING |
| EX1 | TA | P | Placebo | 2 | RI | Run-In | Randomized to Placebo | | RUN-IN |
| EX1 | TA | P | Placebo | 3 | P | Placebo | | | TREATMENT |
| EX1 | TA | A | A | 1 | SCRN | Screen | | | SCREENING |
| EX1 | TA | A | A | 2 | RI | Run-In | Randomized to Drug A | | RUN-IN |
| EX1 | TA | A | A | 3 | A | Drug A | | | TREATMENT |
| EX1 | TA | B | B | 1 | SCRN | Screen | | | SCREENING |
| EX1 | TA | B | B | 2 | RI | Run-In | Randomized to Drug B | | RUN-IN |
| EX1 | TA | B | B | 3 | B | Drug B | | | TREATMENT |

> 要点：随机化发生在 `RUN-IN` 末尾，因此 `TABRANCH` 填在 `TAETORD=2`；3 臂共享 `SCRN`/`RI`，仍须每条臂各占一行。

### Example 2：3 周期交叉设计（`P-5-10` / `5-P-10` / `5-10-P`，完整展开）〔PDF p.389–392〕

**Trial Design Matrix**：3 条序列臂 × 7 个 Epoch（`SCREENING`, `TREATMENT 1`, `WASHOUT 1`, `TREATMENT 2`, `WASHOUT 2`, `TREATMENT 3`, `FOLLOW-UP`）= **21 行**。以下完整展示前 2 条臂 + 第 3 条臂（精简 `STUDYID`/`DOMAIN` 均为 `EX2`/`TA`）：

| ARMCD | ARM | TAETORD | ETCD | ELEMENT | TABRANCH | EPOCH |
|---|---|---:|---|---|---|---|
| P-5-10 | Placebo-5mg-10mg | 1 | SCRN | Screen | Randomized to Placebo - 5 mg - 10 mg | SCREENING |
| P-5-10 | Placebo-5mg-10mg | 2 | P | Placebo | | TREATMENT 1 |
| P-5-10 | Placebo-5mg-10mg | 3 | REST | Rest | | WASHOUT 1 |
| P-5-10 | Placebo-5mg-10mg | 4 | 5 | 5 mg | | TREATMENT 2 |
| P-5-10 | Placebo-5mg-10mg | 5 | REST | Rest | | WASHOUT 2 |
| P-5-10 | Placebo-5mg-10mg | 6 | 10 | 10 mg | | TREATMENT 3 |
| P-5-10 | Placebo-5mg-10mg | 7 | FU | Follow-up | | FOLLOW-UP |
| 5-P-10 | 5mg-Placebo-10mg | 1 | SCRN | Screen | Randomized to 5 mg - Placebo - 10 mg | SCREENING |
| 5-P-10 | 5mg-Placebo-10mg | 2 | 5 | 5 mg | | TREATMENT 1 |
| 5-P-10 | 5mg-Placebo-10mg | 3 | REST | Rest | | WASHOUT 1 |
| 5-P-10 | 5mg-Placebo-10mg | 4 | P | Placebo | | TREATMENT 2 |
| 5-P-10 | 5mg-Placebo-10mg | 5 | REST | Rest | | WASHOUT 2 |
| 5-P-10 | 5mg-Placebo-10mg | 6 | 10 | 10 mg | | TREATMENT 3 |
| 5-P-10 | 5mg-Placebo-10mg | 7 | FU | Follow-up | | FOLLOW-UP |
| 5-10-P | 5mg-10mg-Placebo | 1 | SCRN | Screen | Randomized to 5 mg - 10 mg – Placebo | SCREENING |
| 5-10-P | 5mg-10mg-Placebo | 2 | 5 | 5 mg | | TREATMENT 1 |
| 5-10-P | 5mg-10mg-Placebo | 3 | REST | Rest | | WASHOUT 1 |
| 5-10-P | 5mg-10mg-Placebo | 4 | 10 | 10 mg | | TREATMENT 2 |
| 5-10-P | 5mg-10mg-Placebo | 5 | REST | Rest | | WASHOUT 2 |
| 5-10-P | 5mg-10mg-Placebo | 6 | P | Placebo | | TREATMENT 3 |
| 5-10-P | 5mg-10mg-Placebo | 7 | FU | Follow-up | | FOLLOW-UP |

> 要点：`TATRANS` 全空；`REST` 在每条臂内出现 2 次，对应不同的 `EPOCH`（`WASHOUT 1` / `WASHOUT 2`）与 `TAETORD`（3 / 5）；`ARMCD` 表达治疗顺序、`EPOCH` 表达周期效应、`ETCD` 表达具体治疗。

### Example 3：多阶段分支（2 次分配，4 条完整臂）〔PDF p.392–394〕

设计：双盲随机 `A`/`B`，随后按疗效评估分配开放期 `Open Drug A`/`Rescue` → **2 × 2 = 4 条完整路径（臂）**，即使终点只有 2 种治疗！联动 DM 截短例外见 [[DM_人口学]] Example 3。

| ARMCD | ARM | TAETORD | ETCD | ELEMENT | TABRANCH | EPOCH |
|---|---|---:|---|---|---|---|
| AA | A-Open A | 1 | SCRN | Screen | Randomized to Treatment A | SCREENING |
| AA | A-Open A | 2 | DBA | Treatment A | Assigned to Open Drug A on basis of response evaluation | BLINDED TREATMENT |
| AA | A-Open A | 3 | OA | Open Drug A | | OPEN LABEL TREATMENT |
| AR | A-Rescue | 1 | SCRN | Screen | Randomized to Treatment A | SCREENING |
| AR | A-Rescue | 2 | DBA | Treatment A | Assigned to Rescue on basis of response evaluation | BLINDED TREATMENT |
| AR | A-Rescue | 3 | RSC | Rescue | | OPEN LABEL TREATMENT |
| BA | B-Open A | 1 | SCRN | Screen | Randomized to Treatment B | SCREENING |
| BA | B-Open A | 2 | DBB | Treatment B | Assigned to Open Drug A on basis of response evaluation | BLINDED TREATMENT |
| BA | B-Open A | 3 | OA | Open Drug A | | OPEN LABEL TREATMENT |
| BR | B-Rescue | 1 | SCRN | Screen | Randomized to Treatment B | SCREENING |
| BR | B-Rescue | 2 | DBB | Treatment B | Assigned to Rescue on basis of response evaluation | BLINDED TREATMENT |
| BR | B-Rescue | 3 | RSC | Rescue | | OPEN LABEL TREATMENT |

> 要点：每条臂出现 **2 个 `TABRANCH`**；优先使用 **`BLINDED TREATMENT`** 与 **`OPEN LABEL TREATMENT`**（Assumption 10b）。

### Example 4：周期性化疗（重复元素 + `TATRANS` 跳过规则）〔PDF p.394–396〕

设计：无固定上限的化疗直至疾病进展；提交时按**实际发生的最大周期数（4 周期）**展开。核心仍在 `TREATMENT` 这一单个 Epoch 内（**1 个 Study Cell 含 8 个重复 Element**）。以下展示 Arm A（Arm B 同理将 `A`/`Trt A` 换为 `B`/`Trt B`，共 20 行）：

| ARMCD | TAETORD | ETCD | ELEMENT | TABRANCH | TATRANS | EPOCH |
|---|---:|---|---|---|---|---|
| A | 1 | SCRN | Screen | Randomized to A | | SCREENING |
| A | 2 | A | Trt A | | | TREATMENT |
| A | 3 | REST | Rest | | If disease progression, go to Follow-up Epoch | TREATMENT |
| A | 4 | A | Trt A | | | TREATMENT |
| A | 5 | REST | Rest | | If disease progression, go to Follow-up Epoch | TREATMENT |
| A | 6 | A | Trt A | | | TREATMENT |
| A | 7 | REST | Rest | | If disease progression, go to Follow-up Epoch | TREATMENT |
| A | 8 | A | Trt A | | | TREATMENT |
| A | 9 | REST | Rest | | | TREATMENT |
| A | 10 | FU | Follow-up | | | FOLLOW-UP |

> 要点：第 1–3 个 `REST` 末尾填 `TATRANS`；第 4 个（最后一个）`REST` 末尾 `TATRANS` 留空，因为默认下一步就是 `FU`！

### Example 5 & Example 6：不等时长周期与 `TAETORD` 跳号精编〔PDF p.397–399〕

- **Example 5（总周期等长、臂内给药/休息时长不同，最多 3 周期）**：因治疗 A 与 B 给药时长不同，两臂休息元素起止规则不同，故**不能共用 `REST`**，拆为 `RESTA`（Rest A）与 `RESTB`（Rest B）；每臂 8 行（共 16 行），`EPOCH` 仍统一为 `SCREENING` / `TREATMENT` / `FOLLOW-UP`。
- **Example 6（总周期不等长：A 为 3 周×最多 4 周期，B 为 4 周×最多 3 周期）**：Arm A 的 `FU` 为 **`TAETORD = 10`**，Arm B 的 `FU` 可为 **`TAETORD = 8`**（**也可跳号设为 10** 以与 A 臂视觉对齐——Assumption 1 允许跳号，只要同臂递增即可）。

### Example 7：开放标签 RTOG 93-09（多“选项”但仍建模为 2 臂）〔PDF p.399–402〕

设计：肺癌化放疗 ± 手术。方案文本看似画了 5 个“option”（看似 5 臂），但主要比较目标是**化放疗（`CR`）vs 化放疗+手术（`CRS`）**，因此建模为 **2 条臂 + 复杂 `TATRANS` 跳过规则**，并使用更宽泛的 `INDUCTION TREATMENT` 与 `CONTINUATION TREATMENT`：

| ARMCD | ARM | TAETORD | ETCD | ELEMENT | TABRANCH | TATRANS | EPOCH |
|---|---|---:|---|---|---|---|---|
| 1 | CR | 1 | SCRN | Screen | Randomized to CR | | SCREENING |
| 1 | CR | 2 | ICR | Initial Chemo + RT | | | INDUCTION TREATMENT |
| 1 | CR | 3 | CRNS | Chemo+RT (non-Surgery) | | If progression, skip to Follow-up. | INDUCTION TREATMENT |
| 1 | CR | 4–5 | C | Chemo (×2) | | | CONTINUATION TREATMENT |
| 1 | CR | 6 | FU | Off Treatment Follow-up | | | FOLLOW-UP |
| 2 | CRS | 1 | SCRN | Screen | Randomized to CRS | | SCREENING |
| 2 | CRS | 2 | ICR | Initial Chemo + RT | | | INDUCTION TREATMENT |
| 2 | CRS | 3 | CRS | Chemo+RT (Surgery) | | If progression, skip to Follow-up. If no progression, but subject is ineligible for or does not consent to surgery, skip to Chemo. | INDUCTION TREATMENT |
| 2 | CRS | 4–6 | R3 / SURG / R4 | 3-5 w rest / Surgery / 4-6 w rest | | | CONTINUATION TREATMENT |
| 2 | CRS | 7–8 | C | Chemo (×2) | | | CONTINUATION TREATMENT |
| 2 | CRS | 9 | FU | Off Treatment Follow-up | | | FOLLOW-UP |

> 关键启示：两条臂在 `CONTINUATION TREATMENT` 里的元素数量不同（2 个 vs 5 个），但因为 `EPOCH` 由研究比较目标决定，两者仍可对齐比较。

---

## 7. Spec 撰写与 SAS 编程派生实战手册

### 7.1 编写 TA Spec 必检清单

| Spec 工作表 | 必检项 |
|---|---|
| **`Datasets`** | `TA` / `ta.xpt` / `Trial Arms` / `TRIAL DESIGN` / `One record per planned Element per Arm` / Keys=`STUDYID, ARMCD, TAETORD` / `IsReferenceData=Yes`。 |
| **`Variables`** | 10 列顺序完全一致；仅 `TAETORD` 为 `Num`；`ARMCD` 长度 ≤20、`ETCD` 长度 ≤8；Role 核对：`ARMCD`=Topic、`ETCD`=Record Qualifier、`TABRANCH`/`TATRANS`=Rule、`TAETORD`/`EPOCH`=Timing。 |
| **`CodeLists`** | `EPOCH` 绑定 `(EPOCH)` (`C99079`, `Extensible=Yes`)；若扩展了 `WASHOUT 1`、`TREATMENT 1` 等词，在 Define-XML 中标 `def:ExtendedValue="Yes"`。 |
| **`Comments / Methods`** | 说明 `ARMCD`/`ARM` 来源（方案版本号）、重复元素最大周期数的确定依据、多分支路径拆解逻辑。 |

### 7.2 SAS 构建与全库自检参考模板

```sas
/* 从方案设计的 Trial Design Matrix 展开生成 TA，并与 TE 强校验 */
data ta;
    length STUDYID $20 DOMAIN $2 ARMCD $20 ARM $200 ETCD $8
           ELEMENT $200 TABRANCH $200 TATRANS $200 EPOCH $40;
    label
        STUDYID  = "Study Identifier"
        DOMAIN   = "Domain Abbreviation"
        ARMCD    = "Planned Arm Code"
        ARM      = "Description of Planned Arm"
        TAETORD  = "Planned Order of Element within Arm"
        ETCD     = "Element Code"
        ELEMENT  = "Description of Element"
        TABRANCH = "Branch"
        TATRANS  = "Transition Rule"
        EPOCH    = "Epoch"
    ;
    STUDYID = "ABC-001";
    DOMAIN  = "TA";

    /* 示例：2 臂平行试验（含 Screening、Treatment、Follow-up） */
    ARMCD="A"; ARM="Drug A";
    TAETORD=1; ETCD="SCRN"; ELEMENT="Screen";    TABRANCH="Randomized to Drug A"; TATRANS=""; EPOCH="SCREENING"; output;
    TAETORD=2; ETCD="TRTA"; ELEMENT="Drug A";    TABRANCH="";                     TATRANS=""; EPOCH="TREATMENT"; output;
    TAETORD=3; ETCD="FU";   ELEMENT="Follow-up"; TABRANCH="";                     TATRANS=""; EPOCH="FOLLOW-UP"; output;

    ARMCD="B"; ARM="Placebo";
    TAETORD=1; ETCD="SCRN"; ELEMENT="Screen";    TABRANCH="Randomized to Placebo"; TATRANS=""; EPOCH="SCREENING"; output;
    TAETORD=2; ETCD="PBO";  ELEMENT="Placebo";   TABRANCH="";                      TATRANS=""; EPOCH="TREATMENT"; output;
    TAETORD=3; ETCD="FU";   ELEMENT="Follow-up"; TABRANCH="";                      TATRANS=""; EPOCH="FOLLOW-UP"; output;
run;

/* 关键自检 1：主键唯一性 & 排序 */
proc sort data=ta nodupkey dupout=dup_ta;
    by STUDYID ARMCD TAETORD;
run;

/* 关键自检 2：ARMCD 与 ARM 严格 1:1 */
proc sql;
    select STUDYID, ARMCD, count(distinct ARM) as n_arm from ta group by STUDYID, ARMCD having calculated n_arm > 1;
    select STUDYID, ARM, count(distinct ARMCD) as n_armcd from ta group by STUDYID, ARM having calculated n_armcd > 1;
    /* 关键自检 3：TA 的 ETCD/ELEMENT 必须与 TE 完全一致 */
    create table qc_ta_te as
    select distinct a.STUDYID, a.ETCD, a.ELEMENT as TA_ELEM, b.ELEMENT as TE_ELEM
    from ta a left join te b on a.STUDYID = b.STUDYID and a.ETCD = b.ETCD
    where missing(b.ETCD) or a.ELEMENT ne b.ELEMENT;
quit;
```

---

## 8. 跨表一致性勾稽矩阵（`TA` × `TE` × `DM` × `SE` × `TV` × `TS`）

| 关联域 | 关键勾稽规则（QC 必查） |
|---|---|
| [[TE_试验元素]] | **强外键**：`distinct TA.ETCD ⊆ TE.ETCD`（且反向通常也应相等，避免 TE 有无用元素）；相同 `ETCD` 下 `TA.ELEMENT = TE.ELEMENT`。 |
| [[DM_人口学]] | 除 [[DM_人口学]] Assumption 4b（多阶段随机化早退截短代码）外，`DM.ARMCD`/`ARM` 与 `DM.ACTARMCD`/`ACTARM` 必须精确存在于 `TA` 且 1:1 对应；筛败/未分组等特殊原因只在 `DM.ARMNRS`，严禁写进 `TA`。 |
| [[SE_受试者元素]] | 计划内元素的 `SE.ETCD`、`TAETORD`、`EPOCH` 取自受试者计划臂对应的 `TA` 行；计划外元素用 `ETCD="UNPLAN"` 且 `TAETORD` 置空。 |
| [[TV_试验访视]] | `TV` 的 `ARMCD` 应与 `TA` 对应（跨臂通用访视 `TV.ARMCD` 可为空）；`TV` 访视覆盖的阶段应与 `TA.EPOCH` 口径一致。 |
| [[TS_试验汇总]] | `TS.NARMS`（计划臂数）必须等于 `count(distinct TA.ARMCD)`；`TS.TBLIND`、`TS.TRT` 等设计参数应与 `TA` 描述一致。 |
| [[EX_暴露]] / [[DS_处置]] | 若使用 `EPOCH` 列，取值集合必须是 `TA.EPOCH` 的子集，绝不可出现 `TA` 未定义的自造 Epoch。 |
| [[TI_入排标准]] | `TI` 管入组标准、`TA` 管入组后路径；两者均**不在** IG §8.4 `SUPP--` 父域范围内，不得虚构 `USUBJID` 强建 `SUPPTA`/`SUPPTI`。 |

---

## 9. 常见错误清单 + Pinnacle 21 核查对照与 cSDRG 话术

| 高频触发问题 / P21 提示方向 | 典型原因 | 是真错吗？ / 修复方案与 cSDRG 话术 |
|---|---|---|
| 主键重复 / `TAETORD` 乱序 | 同臂内重复元素共用相同 `TAETORD` 或顺序错位 | **真错，必改**。同臂内每次元素出现须分配严格递增的唯一整数。 |
| `ETCD` 在 `TE` 中不存在 / `ELEMENT` 不一致 | TA 拼写与 TE 不符，或漏写非治疗元素 | **真错，必改**。以 `TE` 为唯一字典，程序 `join` 校验或直接回填 `ELEMENT`。 |
| `DM` 中 `ARMCD`/`ARM` 在 `TA` 找不到 | 大小写/空格差异；或把筛败码写进 `TA` | 拼写错误/误填筛败：**真错，必改**。若为多阶段早退截短：**合法例外**，在 cSDRG 引用 *SDTMIG v3.4 §5.2 Assumption 4b & §7.2.1.1* 说明。 |
| `ARMCD` 超 20 字符 / 与 `ARM` 非 1:1 | 长交叉臂命名失控，或拼写微差 | **真错，必改**。缩短缩写至 ≤20 字符并强制 1:1 映射校验。 |
| `EPOCH` 不在 `(EPOCH)` CT 中 / 重复命名 | 自造词或 3 期交叉都写 `TREATMENT` | 重复命名：**真错，必改**。若使用了 `TREATMENT 1`/`WASHOUT 1` 等编号扩展词：**可解释 Info/Warning**，在 Define-XML 标记 `ExtendedValue="Yes"` 并在 cSDRG 说明遵循 *§7.2.1 Assumption 10a*。 |
| `TABRANCH` 写 `if` / `TATRANS` 缺 `if` | 混淆臂间分支与臂内跳转 | **真错，必改**。`TABRANCH` 改陈述句（如 `"Randomized to A"`），`TATRANS` 写 `"If ..., go to ..."`。 |
| 单臂研究漏交 `TA` | 误认为单臂无分组不需要 `TA` | **真错，必改**。单臂试验同样需要 1 条 `ARMCD` 列出全部阶段元素。 |
| `TA` 含 `USUBJID` / `STUDYID` 之外自建列 | 混淆 `TA` 与 `SE` | **真错，必改**。剔除受试者级列；`TA` 不得挂接 `SUPPTA`，额外设计说明保留在方案或 cSDRG/元数据文档。 |

---

## 10. SDTMIG v3.4 vs v3.3 完整差异清单（Appendix E p.453, p.458）

| 变更项 | SDTMIG v3.3 | SDTMIG v3.4 | Spec 升级动作 |
|---|---|---|---|
| **域级版本号** | 表头标注 `Version 3.3` | **移除域级版本号**（§2.5 废除 domain-specific versioning） | 勿在 Define-XML 单独标旧域版本号，统一跟 IG 3.4 |
| **`Rule` 变量定义** | 含旧版“可执行代码”措辞 | §2.1 修订 `Rule` 定义；§7.2.1.1 改为“**未来预计提供机器可读规则机制**”；对齐 TA 与 TE 的 CDISC Notes 措辞 | 保持 `TABRANCH`/`TATRANS` 为人类可读纯文本 |
| **受控术语** | 旧版 `(EPOCH)` | 更新指向当期 CDISC CT（`(EPOCH)` `C99079`） | 核对锁定版 CT 包及 `ExtendedValue` 声明 |
| **变量集与结构** | 10 变量、`STUDYID, ARMCD, TAETORD` | **完全一致** | 无需增删变量或改主键 |

项目级全库版本差异见 [[10_版本差异_v3.3与v3.4]]。

---

## 11. 原文页码速查（`SDTMIG_v3.4.pdf`）

| 内容 | PDF 页码 |
|---|---|
| §7.1 试验设计模型引言、5 大核心概念与模型局限 | 382–384 |
| §7.2.1 TA Specification（10 变量规范表） | 384–385 |
| §7.2.1 TA Assumptions 1–12 | 385–386 |
| Example 1（3 臂平行） / Example 2（3 周期交叉） | 387–392 |
| Example 3（多阶段分支） / Example 4（周期性化疗） | 392–396 |
| Example 5–6（不等时长/不等周期） / Example 7（RTOG 93-09） | 397–402 |
| §7.2.1.1 Trial Arms Issues（4 大议题） | 402 |
| Appendix E（v3.4 修订历史：移除域版本、7.2 Rule 对齐） | 453, 458 |

---

## 12. 进阶自测题（8 题，点击展开答案）

> [!question]- 题 1：`ETCD` 在 `TA` 中的 `Role` 是什么？和它在 `TE`、`SE` 中的 `Role` 一样吗？
> **不一样。** 在 `TA` 中 `Topic` 是 `ARMCD`，所以 `ETCD` 的 Role 是 **`Record Qualifier`**；而在 `TE` 和 `SE` 中，`ETCD` 才是 **`Topic`**。

> [!question]- 题 2：交叉试验 7 个治疗周期，如果 `ARMCD` 用双字符药物缩写加连字符拼接（如 `AB-CD-EF-GH-IJ-KL-MN`），长度刚好是多少？是否合规？
> **刚好 20 字符，完全合规。** `TA.ARMCD`（以及 `DM.ARMCD`/`ACTARMCD`）的长度上限是 **20 字符**，就是专门为多周期交叉试验设计的。

> [!question]- 题 3：同一条臂内“化疗 5 天 → 休息 16 天”循环 4 次（共 8 个元素）。`TA` 里该建几行？`EPOCH` 必须建 4 个吗？
> **8 个元素都要各自成行**（`TAETORD` 递增，`ETCD` 重复出现 `TRTA`/`REST`）。`EPOCH` **不必**建 4 个；如 Example 4，若无需逐周期做跨臂比较，这 8 行可全部放在同一个 `EPOCH = "TREATMENT"` 下（共同组成 1 个 Study Cell）。

> [!question]- 题 4：`TABRANCH` 与 `TATRANS` 的核心区别是什么？哪个必须含 `if`？
> `TABRANCH` 是**臂间分叉**（决定受试者进入哪条臂），**不含 `if`**，只陈述进入本臂的结果；`TATRANS` 是**臂内跳转**（决定同臂内是否跳过后续元素），**必须含 `if` 条件与跳转目标**。

> [!question]- 题 5：某肿瘤试验允许化疗无限循环直至疾病进展，提交 `ta.xpt` 时应该展开多少个周期？最后一轮的 `TATRANS` 怎么填？
> 按 **该试验中实际发生的最大周期数** 展开（如最多做了 4 周期就展 4 周期，Example 4）。**最后一轮**休息元素的 `TATRANS` 应**留空**，因为默认下一步就是 `FOLLOW-UP`。

> [!question]- 题 6：两阶段试验先随机 `A`/`B`，再按疗效分配 `Open Drug A`/`Rescue`，终点只有 2 种治疗。一共有几条臂？早退只完成第 1 阶段的受试者需要单独在 `TA` 里建 `A`/`B` 臂吗？
> **一共 4 条臂**（`AA`、`AR`、`BA`、`BR`，等于完整路径数）。早退受试者的截短代码 **`A`/`B` 绝不写进 `TA`**，仅在 `DM` 中按 Assumption 4b 使用并在 cSDRG 说明。

> [!question]- 题 7：盲态试验有先盲态治疗、后开放标签扩展两个阶段，这两个 `EPOCH` 推荐怎么命名？为什么？
> 推荐 **`BLINDED TREATMENT`** 与 **`OPEN LABEL TREATMENT`**，而不是 `TREATMENT 1`/`TREATMENT 2`。Assumption 10b 指出：当标准 CT 提供除顺序外更能描述性质的词时，优先使用更具体的词。

> [!question]- 题 8：某项目组在 `TA` 里为 Arm A 的随访写 `TAETORD = 10`，为 Arm B 的随访写 `TAETORD = 8`（因为 B 臂治疗元素少）。这合规吗？反过来把 B 臂也写成 10 呢？
> **两种都完全合规**（Assumption 1 & Example 6）。`TAETORD` 只需在同一臂内唯一且大小反映真实顺序，**允许跳号**。

---

## 相关笔记

- [[00_SDTM教程总索引]]
- [[03_域的分类与数据集结构]]
- [[04_变量角色与Core属性]]
- [[05_变量命名与派生规则]]
- [[CT_通用_基础受控术语]]
- [[TE_试验元素]]
- [[TV_试验访视]]
- [[TS_试验汇总]]
- [[TI_入排标准]]
- [[DM_人口学]]
- [[SE_受试者元素]]
- [[SV_受试者访视]]
- [[EX_暴露]]
- [[DS_处置]]
- [[SUPP_补充限定]]
- [[RELREC_记录关系]]
- [[09_DefineXML与Pinnacle21]]
- [[10_版本差异_v3.3与v3.4]]
