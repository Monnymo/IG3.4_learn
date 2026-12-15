---
title: TM 试验疾病里程碑（Trial Disease Milestones）
tags:
  - SDTM
  - SDTMIG34
  - 试验设计域
  - TM
category: 试验设计域
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
related:
  - "[[00_SDTM教程总索引]]"
  - "[[SM_受试者疾病里程碑]]"
  - "[[TV_试验访视]]"
  - "[[TD_试验疾病评估]]"
  - "[[TA_试验臂]]"
  - "[[TE_试验元素]]"
  - "[[TS_试验汇总]]"
  - "[[SUPP_补充限定]]"
created: 2026-12-06
---

# TM 试验疾病里程碑（Trial Disease Milestones）

> 一句话：TM 是“疾病里程碑词典”——**每一种会触发数据收集的疾病里程碑一行**，写清它叫什么、怎么定义、在一个受试者身上只能发生一次还是可以反复发生；至于某个受试者到底发生没发生、哪天发生、持续到什么时候，那是 [[SM_受试者疾病里程碑]] 的事。
>
> 读者定位：零基础。读完能看懂 `tm.xpt` 的 spec，能区分 TM 与 SM，能判断一个事件该不该定义为疾病里程碑，能说清 `TMRPT` 为什么是设计表里最关键的变量。

分类：试验设计域 ｜ 总索引：[[00_SDTM教程总索引]] ｜ 相关：[[SM_受试者疾病里程碑]]、[[TV_试验访视]]、[[TD_试验疾病评估]]、[[TA_试验臂]]、[[TE_试验元素]]、[[TS_试验汇总]]

---

## 1. 用途与适用场景

TM 属于 **Trial Design（试验设计）** 类。它描述的是**疾病本身在病程中预期会发生的“里程碑”**：这些里程碑一旦发生，就会触发某些数据收集、额外访视或评估节律的改变。

原文对疾病里程碑的定义是：**observations or activities anticipated to occur in the course of the disease under study, and which trigger the collection of data**——即“在研究疾病病程中预期会发生的、会触发数据收集的观察或活动”。

典型的疾病里程碑：

- 糖尿病研究：糖尿病的**初次诊断**、研究期间的**低血糖事件**。
- 多发性硬化：**复发（relapse）**。
- 镰状细胞病：**血管闭塞危象（vaso-occlusive crisis）**。
- 肿瘤研究：**疾病进展（disease progression）**、**开始后续抗肿瘤治疗**。
- 某些慢病：**首次启动胰岛素**、**首次住院**。

**什么时候必须用 TM**：

- 方案把某个疾病相关事件定义为“里程碑”，并围绕它安排了数据收集（例如“每次低血糖事件都要记录发作时间、血糖值、处理”）。
- 这个里程碑会触发一次额外访视（contingent visit），或触发一套额外的评估/问卷。
- 你需要区分“同一个里程碑类型在不同受试者身上可以发生多次还是一次”，并用这个规则去校验 SM 的记录数。

**什么时候不用 TM，或者不能把数据放进 TM**：

- 受试者实际发生的里程碑记录 → 进 [[SM_受试者疾病里程碑]]，不进 TM。
- 普通的疗效/安全性事件：不良事件进 [[AE_不良事件]]，临床事件进 [[CE_临床事件]]，病史进 [[MH_病史]]。只有“被方案定义为疾病里程碑、且触发数据收集”的事件才进 TM/SM。
- 访视安排 → 进 [[TV_试验访视]]；疾病评估节律 → 进 [[TD_试验疾病评估]]。
- 试验元素/epoch → 进 [[TE_试验元素]] / [[TA_试验臂]]。
- 研究级摘要（如“本研究关注低血糖事件”）→ 可进 [[TS_试验汇总]]，但里程碑的**定义**应放 TM。

> **零基础提示：TM 和 SM 的关系，像“字典”和“日记”。**
> TM 是字典：每个词条一行，解释“低血糖事件是什么、会不会重复”。SM 是日记：张三在 2024-03-05 发生了一次低血糖（`MIDS = HYPO1`，`SMSTDTC = 2024-03-05`），3 月 6 日缓解（`SMENDTC = 2024-03-06`）。字典里不会写“张三”，日记里不会重新定义“低血糖是什么”。所以 TM 没有 `USUBJID`、没有日期；SM 才有。

TM 的另一个特征：**里程碑可以发生在研究之前**。原文明确说，疾病里程碑既可能是“研究开始前就预期会发生的”（如糖尿病初次诊断），也可能是“研究期间预期会发生的”（如低血糖事件）。所以 TM 的定义不能假设“所有里程碑都发生在知情同意之后”。

> **零基础提示：不要把 `MIDS`、`MILOC`、`MISTRESC`、`MISEV` 当成 TM 变量。**
> v3.4 的 TM 规范表只有 5 个变量（`STUDYID`、`DOMAIN`、`MIDSTYPE`、`TMDEF`、`TMRPT`）。`MIDS` 是 **SM** 的 `Disease Milestone Instance Name`（如 `DIAG`、`HYPO1`），不是 TM 的变量；`MILOC`、`MISTRESC`、`MISEV` 在 v3.4 的 TM 和 SM 规范表里都没有。常见资料把它们并列，是把不同域、不同版本的变量混在一起了。写 spec 时以源表为准，不要因为“看起来像里程碑属性”就加列。

---

## 2. 数据集结构

| 项目 | 内容 |
|---|---|
| 所属类别 | Trial Design（试验设计域） |
| 数据集文件 | `tm.xpt` |
| 数据集 Label | Trial Disease Milestones |
| 结构（one record per …） | **One record per Disease Milestone type**（每种疾病里程碑类型一行） |
| Key | `STUDYID, MIDSTYPE` |
| 是否有 `--SEQ` | **没有**。TM 不是受试者级观测，不需要 `TMSEQ` |
| 典型记录量级 | 1～10 行；多数研究只有 1～4 种里程碑 |
| 排序 | 按 `MIDSTYPE` 或方案中的定义顺序排序 |
| 是否有 `USUBJID` | **没有** |
| 是否有日期/结果变量 | **没有**。日期在 SM 的 `SMSTDTC`/`SMENDTC`；SM 本身也没有 `MILOC`/`MISTRESC`/`MISEV` 这类变量 |
| 数据集版本 | Trial Design, Version 3.4（按 SDTMIG v3.4 / SDTM v2.0 提交；TM 自 v3.2 引入，域模型起始版本为 1.0） |

**“什么进、什么不进”一句话判断**：

- 进：方案中定义的、会触发数据收集的疾病里程碑**类型**；包括研究前可能发生的类型（如初次诊断）和研究期间可能反复发生的类型（如低血糖事件）。
- 不进：任何受试者的实际发生记录；任何日期、解剖位置、结果、严重程度；任何“某个人发生了几次”的计数。

> **零基础提示：为什么 TM 只有 5 个变量？**
> 因为它只做一件事：给“疾病里程碑类型”下定义。类型的名字、定义、是否可重复，就是全部设计信息。至于“怎么记录一次发生”，那是 SM 的结构问题。TM 越简单，越说明它和 SM 的分工清晰。

---

## 3. 变量逐个说明

TM 的规范表只有 **5 个变量，而且全部是 `Req`**。顺序严格按原文：`STUDYID` → `DOMAIN` → `MIDSTYPE` → `TMDEF` → `TMRPT`。

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| STUDYID | Study Identifier | Char | Identifier | Req | 研究编号，如 `ABC-001` | 全研究统一的研究标识；TM 每行都相同 |
| DOMAIN | Domain Abbreviation | Char | Identifier | Req | 固定值 `TM` | 本域缩写，原文明确“must be TM”；每行都为 `TM` |
| MIDSTYPE | Disease Milestone Type | Char | Topic | Req | 无标准 CT，由申办方定义；示例 `DIAGNOSIS`、`HYPOGLYCEMIC EVENT` | 疾病里程碑类型名，是 TM 的 Topic，也是与 SM 连接的关键键；建议用简短、稳定、全大写的概念名 |
| TMDEF | Disease Milestone Definition | Char | Variable Qualifier | Req | 自由文本 | 该里程碑的完整定义；必须把判定条件写清（如血糖阈值），不能只写“见方案” |
| TMRPT | Disease Milestone Repetition Indicator | Char | Record Qualifier | Req | `(NY)`：`Y` 或 `N` | 该类型里程碑在一个受试者身上是否可重复：`N` = 只能发生一次；`Y` = 可以发生多次 |

### 3.1 标识：`STUDYID`、`DOMAIN`

- `STUDYID` 是全研究统一的编号；TM 里每一行都一样。
- `DOMAIN` 固定 `TM`。原文在 Notes 里特意写“which must be TM”，不要写成 `TMILE`、`MILESTONE` 或小写。
- TM 没有 `USUBJID`、没有 `--SEQ`：它不是受试者级数据，行的唯一性由 `STUDYID + MIDSTYPE` 保证。

### 3.2 类型：`MIDSTYPE`

- `MIDSTYPE` 是 **Topic**，也是 TM 的“主键”之一。它的值就是里程碑类型的名字，例如 `DIAGNOSIS`、`HYPOGLYCEMIC EVENT`。
- 原文没有给 `MIDSTYPE` 的标准 CT（规范表的 Controlled Terms 列是空的）。也就是说，**类型名由申办方自定义**，但必须满足两个条件：
  1. 在 TM 内唯一（同一类型不能建两行）；
  2. 与 [[SM_受试者疾病里程碑]] 中的 `MIDSTYPE` **逐字一致**（大小写、空格、连字符、全半角都要一致）。
- 建议的命名风格：全大写、用空格分隔单词、语义单一。例如 `HYPOGLYCEMIC EVENT`，不要一会儿写 `Hypoglycemic Event`、一会儿写 `HYPO`、一会儿写 `低血糖事件`。
- 因为 `MIDSTYPE` 没有标准 CT，define-XML 里要说明它是申办方自定义值，并把完整取值列出来；否则审阅者无法判断 `HYPO` 和 `HYPOGLYCEMIC EVENT` 是不是同一种东西。

### 3.3 定义：`TMDEF`

- `TMDEF` 是 **Variable Qualifier** 角色，装的是“这个里程碑到底是什么”的完整定义。
- 定义必须**可判定**。原文在示例里特意提醒：真实的 `TMDEF` 应该包含具体的阈值，而不是只写 “threshold level”。例如：
  - `Hypoglycemic event, defined as a documented glucose level below 3.9 mmol/L (70 mg/dL), with or without symptoms`
  - 而不是 `低血糖事件，见方案`。
- 定义还应说明**时间边界**：是“研究期间发生”还是“包括研究前”？是“首次发生”还是“每次发生”？这些信息决定 SM 该收几条。
- `TMDEF` 不要求与 CRF 问题逐字相同，但必须能让统计师/审阅者从数据判断“这条 SM 记录算不算这个里程碑”。

### 3.4 重复性：`TMRPT`

- `TMRPT` 是 **Record Qualifier**，取值来自 `(NY)` codelist：`Y` / `N`。
- `N` = 该类型里程碑在一个受试者身上**只能发生一次**。典型例子：糖尿病初次诊断（`DIAGNOSIS`），一个人一辈子只会有一次“初次诊断”。
- `Y` = 该类型里程碑在一个受试者身上**可以发生多次**。典型例子：低血糖事件，一个受试者研究期间可以发生很多次。
- `TMRPT` 是设计表里最有“校验力”的变量：
  - 若 `TMRPT = N`，SM 中同一 `USUBJID` + `MIDSTYPE` 最多只能有 1 条记录；
  - 若 `TMRPT = Y`，SM 中同一 `USUBJID` + `MIDSTYPE` 可以有多条，需要用 `MIDS` 区分。
- 它不影响 TM 的行数：无论可重复与否，TM 都只有一行。

### 3.5 易混变量补充

| 容易混的点 | 正确理解 |
|---|---|
| `MIDSTYPE` vs `MIDS` | `MIDSTYPE` 是“类型名”（TM 和 SM 都有，用来连接）；`MIDS` 是 SM 的 **Disease Milestone Instance Name**（实例名，如 `DIAG`、`HYPO1`），只存在于 SM，不在 TM |
| `TMDEF` vs SM 的日期变量 | `TMDEF` 是类型定义（设计）；`SMSTDTC`/`SMENDTC`/`SMSTDY`/`SMENDY` 是某一次实际发生的起止时间与研究日，属于 SM |
| `MILOC`/`MISTRESC`/`MISEV` | v3.4 的 TM 和 SM 规范表里都**没有**这三个变量；不要因为常见资料提到就加列。若项目确实要记录部位/结果/严重程度，应先核对对应版本原文，通常走父域（CE/MH/FA）或 SUPP |
| `TMRPT` vs SM 的记录条数 | `TMRPT` 是“允许不允许重复”的设计声明；SM 的条数是实际发生次数。`TMRPT = N` 时 SM 不能多于 1 条，但 `TMRPT = Y` 不代表一定发生多次 |
| TM vs SM | TM 是计划/词典（每种类型一行）；SM 是实际/日记（每个受试者每次发生一行） |
| TM vs AE | AE 是安全性不良事件；TM 是疾病里程碑。一个事件可能既是 AE 又是里程碑，但两者目的不同，是否双录要在方案/数据管理计划中约定，避免分析时重复计数 |
| TM vs TD | TM 定义“什么事件会触发数据收集”；TD 定义“疾病评估按什么节律做”。里程碑可能触发 TD 模式切换，但两者不是同一张表 |
| `DOMAIN` | 固定 `TM`；数据集文件名是 `tm.xpt`，两者概念不同 |

> **零基础提示：`MIDS` 和 `SMSTDTC` 为什么不在 TM 里？**
> 因为它们是“某一次实际发生”的标识和时间：
> - `MIDS` 是里程碑实例名（如 `DIAG`、`HYPO1`、`HYPO2`），用来区分同一受试者同类型的多次发生；
> - `SMSTDTC`/`SMENDTC` 是这次发生的开始/结束日期时间，`SMSTDY`/`SMENDY` 是对应的研究日；
> - `SMSEQ` 是这条 SM 记录的序号。
> 这些都必须挂在具体受试者上，所以它们在 **SM**。TM 只回答“这类里程碑是什么、可不可以重复”，不回答“这一次什么时候发生”。具体变量的 Core/Role/Type 以 SM 规范表为准；v3.4 的 SM 共 10 个变量。

---

## 4. 关键派生规则

1. **先判断该不该建 TM**：只有当某个疾病相关事件被方案定义为“里程碑”，并且它的发生会触发数据收集（额外访视、额外评估、额外记录）时，才在 TM 建一行。普通 AE、病史、合并事件不要为了“看起来完整”而硬塞进 TM。
2. **一行一个类型**：同一 `MIDSTYPE` 只能有一行。不要为“张三的低血糖”和“李四的低血糖”各建一行——那是 SM 的事；也不要把“轻度低血糖”“重度低血糖”混在同一个 `MIDSTYPE` 下而不说明。
3. **`MIDSTYPE` 命名**：用简短、稳定、全大写的概念名（如 `DIAGNOSIS`、`HYPOGLYCEMIC EVENT`、`RELAPSE`）；一旦确定，TM、SM、define、CRF 注释全部使用同一字符串。
4. **`TMDEF` 写可判定定义**：包含阈值、时间范围、判定方式。例如“血糖 < 3.9 mmol/L，无论有无症状”；不要写“低血糖，见方案”。
5. **`TMRPT` 按“一个受试者”判断**：问“同一个受试者一生/整个研究期间能否发生多次？”能 → `Y`；不能 → `N`。不要按“全研究能否发生多次”判断，否则几乎所有类型都会变成 `Y`。
6. **`TMRPT = N` 的校验**：SM 中同一 `USUBJID` + `MIDSTYPE` 最多 1 条；若出现 2 条，要么 TM 的 `TMRPT` 判错，要么 SM 把不同类型混成了同一个 `MIDSTYPE`。
7. **`TMRPT = Y` 的校验**：SM 中同一 `USUBJID` + `MIDSTYPE` 可以多条，但每条要有可区分的 `MIDS`（以及 `SMSTDTC`）；不能出现两条完全相同的记录。
8. **里程碑触发访视时，TV 要配合**：若某个里程碑发生时会安排一次额外到院，应在 [[TV_试验访视]] 建一条条件访视，`TVSTRL` 写清触发条件（如 `Upon confirmation of disease progression`）。否则该次到院在 SV 中只能算非计划访视。
9. **里程碑触发评估节律变化时，TD 要配合**：若里程碑（如进展）导致疾病评估模式切换，[[TD_试验疾病评估]] 用新的 `TDORDER` 行表达切换后的节律；TM 只定义里程碑，不定义节律。
10. **与 SM 的键对齐**：SM 的 `MIDSTYPE` 必须能在 TM 找到；TM 中定义的每个类型，理论上都应能在 SM 中找到实际发生（找不到是允许的，表示没人发生），但 SM 中出现的类型绝不能在 TM 缺失。
11. **不要从 SM 反推 TM**：TM 来自方案，不是“把 SM 的 `MIDSTYPE` 去重”。用 SM 反推会漏掉“方案定义了但没人发生”的里程碑，也会把拼写错误固化进设计表。
12. **排序与提交**：按 `MIDSTYPE` 或方案定义顺序排序；5 个变量全部有值；不添加 `USUBJID`、`MIDS`、`SMSEQ`、`SMSTDTC` 等 SM 变量。

---

## 5. 与其他域的关系

- **与 [[SM_受试者疾病里程碑]]（双向，最重要）**：TM 定义类型，SM 记录实际发生。连接键是 `MIDSTYPE`，且必须逐字一致。SM 中的 `MIDS`、`SMSTDTC`、`SMENDTC`、`SMSTDY`、`SMENDY`、`SMSEQ` 描述“这一次发生”，TM 不重复这些信息。`TMRPT` 决定 SM 同一受试者同类型能有多少条记录，也影响 `MIDS` 是否要带序号。
- **与 [[TV_试验访视]]（双向）**：里程碑触发额外到院时，TV 用条件访视承接，`TVSTRL` 写触发条件；里程碑本身不记录访视日期。
- **与 [[TD_试验疾病评估]]（双向）**：里程碑可能触发评估模式切换（如疾病进展后改为每 12 周评估），TD 用新的评估模式行表达；TM 不写评估间隔。
- **与 [[TA_试验臂]] / [[TE_试验元素]]（双向）**：里程碑可能标志 epoch/element 的转换（如“进展”触发进入 Follow-up）。TA/TE 定义 epoch/element 的顺序，TM 只定义里程碑本身；不要把 epoch 名当成 `MIDSTYPE`。
- **与 [[AE_不良事件]]（边界）**：低血糖事件、复发等可能同时被收集为 AE。AE 关注“不良事件的安全性描述”（严重程度、因果关系、是否严重）；SM 只记录“该事件作为疾病里程碑的发生与起止时间”，不重复 AE 的严重程度/因果判断。一个事件是否两边都录，要在方案/数据管理计划中约定；分析时要避免把同一事件重复计数。不要因为“AE 已经有了”就删掉 TM/SM，也不要因为“TM 有了”就不报 AE。
- **与 [[CE_临床事件]] / [[MH_病史]]（边界）**：非 AE 的临床事件进 CE，入组前病史进 MH；只有被定义为疾病里程碑的事件才进 TM/SM。`DIAGNOSIS` 这种“研究前已发生”的里程碑，其“初次诊断”事实可能在 MH 也有记录，但 TM 的定义和 SM 的里程碑记录仍有独立价值。
- **与 [[DM_人口学]]（单向引用）**：TM 没有 `USUBJID`；SM 的受试者标识来自 DM。DM 的 `RFSTDTC` 等参考时间可以帮助判断里程碑是“研究前”还是“研究期间”，但 TM 本身不引用 DM 变量。
- **与 [[TS_试验汇总]]（单向）**：TS 可以有“本研究关注低血糖事件”这类摘要，但里程碑的可判定定义应放 TM，不要在 TS 里写一套、TM 里写另一套。
- **与 [[SUPP_补充限定]]（按需）**：TM 只有 5 个变量。若里程碑还有额外的设计属性（如“是否严重”“是否导致住院”）需要随数据提交，应先确认这些属性属于 AE/CE 等父域；不要为了放它们给 TM 加列，也不要把它们塞进 SM（v3.4 的 SM 没有这些变量）。
- **与 [[RELREC_记录关系]]（一般不用）**：TM 与 SM 通过 `MIDSTYPE` 直接关联，不需要 RELREC。只有要把里程碑与其他域的记录做非标准关联时，才考虑 RELREC。

---

## 6. 完整示例记录

下面演示一个糖尿病研究：方案把“糖尿病初次诊断”和“低血糖事件”定义为疾病里程碑；另外把“研究期间首次启动胰岛素”也定义为一个可重复的里程碑（例如 different insulin products / restarts）。三行都以 `STUDYID = ABC-001` 提交。

| STUDYID | DOMAIN | MIDSTYPE | TMDEF | TMRPT |
|---|---|---|---|---|
| ABC-001 | TM | DIAGNOSIS | Initial diagnosis of type 2 diabetes mellitus, defined as the first time a physician informed the subject of the diagnosis | N |
| ABC-001 | TM | HYPOGLYCEMIC EVENT | Hypoglycemic event, defined as a documented glucose level below 3.9 mmol/L (70 mg/dL), with or without symptoms | Y |
| ABC-001 | TM | INSULIN INITIATION | Initiation of insulin therapy after study enrollment, defined as the first dose of any insulin product | Y |

**这个例子在演示什么**：

- 行 1：`DIAGNOSIS` 是“初次诊断”，一个受试者只可能有一次，所以 `TMRPT = N`。这个里程碑可以发生在研究之前，`TMDEF` 用“医生第一次告知诊断”把时点说清。
- 行 2：`HYPOGLYCEMIC EVENT` 可以反复发生，所以 `TMRPT = Y`；`TMDEF` 给出了具体阈值（3.9 mmol/L / 70 mg/dL），而不是只写“低血糖”。
- 行 3：`INSULIN INITIATION` 定义为“研究入组后首次使用任何胰岛素产品”，可以因不同产品/重启治疗而多次发生，所以 `TMRPT = Y`。
- 对应的 SM 可能长这样（仅示意，不在 TM 中）：受试者 `ABC-001-001` 有 1 条 `DIAGNOSIS`（`MIDS = DIAG`，`SMSTDTC = 2019-05-10`，研究前）、3 条 `HYPOGLYCEMIC EVENT`（`MIDS = HYPO1/2/3`，`SMSTDTC` 分别为 2024-04-02、2024-04-18、2024-05-06，`SMENDTC` 与开始同日或为空）、1 条 `INSULIN INITIATION`（`MIDS = INS1`）。TM 只负责解释这些 `MIDSTYPE` 是什么意思、能出现几次；具体发生时间、结束时间和研究日在 SM 的 `SMSTDTC`/`SMENDTC`/`SMSTDY`/`SMENDY` 里。
- 如果方案还规定“发生低血糖事件时需要额外到院”，则 [[TV_试验访视]] 应有一条条件访视，`TVSTRL` 写 `Upon a hypoglycemic event`；TM 不写访视安排。

---

## 7. 常见错误与 Pinnacle 21 常报问题

1. **`MIDSTYPE` 与 SM 不一致**：TM 写 `HYPOGLYCEMIC EVENT`，SM 写 `Hypoglycemic Event`、`HYPO` 或 `低血糖事件`。大小写、空格、连字符、全半角任一不同，都会被当成两个不同的类型；P21 常见提示大意是“SM 的 `MIDSTYPE` 未在 TM 中定义”。
2. **一个类型建了多行**：同一个 `MIDSTYPE` 在 TM 出现两次（可能定义略有不同），导致 Key 冲突，也让 SM 不知道该按哪条校验。
3. **按“发生次数”建行**：把“张三的低血糖”“李四的低血糖”写进 TM。TM 是类型表，不是事件表；实际发生进 SM。
4. **`TMRPT = N` 但 SM 同一受试者有多条**：初次诊断写了 2 条，或把不同亚型混成同一个 `MIDSTYPE`。要么改 `TMRPT`，要么拆类型/改 SM。
5. **`TMRPT` 取值不合法**：写成 `YES`/`NO`、`1`/`0`、`TRUE`/`FALSE`；CT 是 `(NY)`，只接受 `Y`/`N`。
6. **`TMDEF` 空泛**：只写“见方案”“低血糖”“按研究者判断”。定义不可判定，SM 的纳入就没有标准；P21 可能提示“定义缺失/过短”，但更严重的是审阅者无法复核。
7. **把实际发生信息塞进 TM**：加了 `USUBJID`、`MIDS`、`SMSEQ`、`SMSTDTC`、`SMENDTC`。这些都属于 SM；`MILOC`/`MISTRESC`/`MISEV` 在 v3.4 的 TM/SM 里都不存在，更不能加。
8. **`DOMAIN` 写错**：写成 `MILESTONE`、`TMILE`、`tm`。原文明确必须为 `TM`。
9. **SM 用了 TM 没有的类型**：数据管理在 SM 里加了一个新 `MIDSTYPE`，却忘了回 TM 补定义；这是设计表与执行表脱节的典型。
10. **同一概念用了多个同义词**：`RELAPSE`、`MS RELAPSE`、`EXACERBATION` 混用，导致 SM 的类型分散，分析时无法合并。
11. **里程碑触发的访视没在 TV 定义**：方案说“进展时加做一次访视”，TM/SM 都有记录，但 TV 没有条件访视，SV 只能把它当非计划访视，依从性分析失真。
12. **把 AE 直接当里程碑**：所有低血糖 AE 都自动进 SM，但方案并没有把“低血糖”定义为里程碑，或定义的阈值与 AE 的收集口径不一致；这会造成重复计数和口径混乱。
13. **研究前发生的里程碑被漏掉**：认为“TM/SM 只收研究期间的数据”，把入组前的初次诊断排除；原文明确里程碑可以发生在研究之前，是否收集应在方案中写清。

---

## 8. v3.4 与 v3.3 差异（对照）

**v3.4 基线**：TM 在 SDTMIG v3.4（对应 SDTM v2.0）中仍是 Trial Design 域，结构为 one record per Disease Milestone type，Key 为 `STUDYID, MIDSTYPE`，共 **5 个变量**（`STUDYID`、`DOMAIN`、`MIDSTYPE`、`TMDEF`、`TMRPT`），没有 `USUBJID`、`--SEQ` 和日期变量；`TMDEF` 的角色为 Variable Qualifier，`TMRPT` 用 `(NY)`。

| 变化 | v3.3 | v3.4 | 影响 |
|---|---|---|---|
| 变量集/结构 | 5 个变量 | 5 个变量，结构同左 | 变量集/结构一致 |
| 角色 | `TMDEF` = Rule（部分 3.3 材料） | `TMDEF` = Variable Qualifier | define 中 Role 按 v3.4 表更新 |
| CT | `(NY)` | `(NY)`（C66742） | 复核 CT 版本 |
| 数据集版本 | Trial Design, Version 1.0（域模型） | Version 3.4 | define 中版本声明改为 3.4 |

**从 3.3 升级到 3.4 的动作**：按 v3.4 表更新 `TMDEF` 的角色与 define 版本声明；保持 `MIDSTYPE` 与 SM 逐字一致、`TMRPT` 校验规则不变；不新增变量。变量集/结构一致，差异在 CT 版本与 define 版本声明。

全项目级变化（SV 扩展、GF/CP/BE/BS/RELSPEC 新增、MO 退役、IS 调整）见 [[10_版本差异_v3.3与v3.4]]；TM 与这些域无直接关系。

---

## 相关笔记

- [[00_SDTM教程总索引]]
- [[03_域的分类与数据集结构]]
- [[04_变量角色与Core属性]]
- [[05_变量命名与派生规则]]
- [[SM_受试者疾病里程碑]]
- [[TV_试验访视]]
- [[TD_试验疾病评估]]
- [[TA_试验臂]]
- [[TE_试验元素]]
- [[TS_试验汇总]]
- [[AE_不良事件]]
- [[CE_临床事件]]
- [[MH_病史]]
- [[DM_人口学]]
- [[SUPP_补充限定]]
- [[09_DefineXML与Pinnacle21]]
- [[10_版本差异_v3.3与v3.4]]
