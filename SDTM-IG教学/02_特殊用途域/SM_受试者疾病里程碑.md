---
title: SM 受试者疾病里程碑（Subject Disease Milestones）
tags:
  - SDTM
  - SDTMIG34
  - 特殊用途域
  - SM
category: 特殊用途域
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
related:
  - "[[00_SDTM教程总索引]]"
  - "[[TM_试验疾病里程碑]]"
  - "[[MH_病史]]"
  - "[[CE_临床事件]]"
  - "[[DS_处置]]"
  - "[[DM_人口学]]"
created: 2026-12-06
---

# SM 受试者疾病里程碑（Subject Disease Milestones）

> 一句话：SM 把“疾病病程中的关键节点”（如首次诊断、第一次低血糖事件）按时间排成一条受试者级的时间线；每个节点的类型由 [[TM_试验疾病里程碑]] 在试验层面定义，具体发生情况则来自 MH、CE 等父域记录。
>
> 读者定位：零基础。读完能分清疾病里程碑与“研究处置里程碑”，能看懂 `MIDS`/`MIDSTYPE`，能判断一条记录该进 SM、MH、CE 还是 DS。

分类：特殊用途域 ｜ 总索引：[[00_SDTM教程总索引]] ｜ 相关：[[TM_试验疾病里程碑]]、[[MH_病史]]、[[CE_临床事件]]、[[DS_处置]]、[[DM_人口学]]

---

## 1. 用途与适用场景

SM 是 **Special Purpose** 域，回答的问题是：**“这个受试者的疾病，在时间轴上经历了哪些关键节点？”**

先要理解“Disease Milestone（疾病里程碑）”是什么。它不是“研究流程上的里程碑”（如知情、随机、首次给药），而是**疾病本身发展过程中的、方案关心的观测或活动**，例如：

- 糖尿病的**首次诊断**（Initial diagnosis of diabetes）；
- 试验期间发生的**低血糖事件**（Hypoglycemic event）；
- 肿瘤研究中方案定义的**疾病进展**、**首次缓解**等（是否作为里程碑取决于方案）；
- 某个疾病相关的操作或干预（如果方案把它定义为里程碑）。

这些“类型”由 [[TM_试验疾病里程碑]] 在**试验层面**统一定义：`MIDSTYPE`（类型名）、`TMDEF`（定义）、`TMRPT`（是否可重复）。SM 则记录**每个受试者**实际发生了哪些里程碑、什么时候发生。一个定义在 TM，一个实例在 SM。

**什么时候用 SM：**

- 方案明确列出了“疾病里程碑”，并用 [[TM_试验疾病里程碑]] 定义了类型。
- 需要给审阅者一条简洁的“疾病时间线”，而不是让他在 MH/CE 的几十条记录里自己找。
- 里程碑会触发后续数据收集（例如发生低血糖事件后要填一份事件表），SM 提供时间锚点。
- 研究关注“诊断时间”“事件发生时间”与用药、访视、结局的关系。

**什么时候不用 SM / 不能用 SM 表达：**

- **研究处置里程碑**：知情同意、随机、首次给药、完成、退出、失访、死亡——这些进 [[DS_处置]]，不是疾病里程碑。
- **完整的病史记录**：进 [[MH_病史]]；SM 只是从 MH 中挑出“里程碑”并概括时间，不替代 MH 的 `MHTERM`、`MHDECOD`、`MHEVDTYP` 等细节。
- **完整的临床事件记录**：进 [[CE_临床事件]]；SM 只记录被定义为里程碑的那些事件的时间，不记录事件的全部属性。
- **不良事件**：进 [[AE_不良事件]]；除非方案明确把某个 AE 定义为疾病里程碑，否则不要为了“时间线好看”把 AE 塞进 SM。
- **对事件的测量/评估**：进 [[FA_发现类About总论]]；SM 不做“关于事件的发现”。
- **没有 TM 的“自创里程碑”**：SM 的 `MIDSTYPE` 必须来自 TM；不能只在 SM 里写一个 TM 没有的类型。

> **零基础提示：SM 是“索引/时间线”，不是原始数据**
> SM 的信息通常**来自其他域**：诊断来自 MH，低血糖事件来自 CE。SM 自己不重复记录 `MHTERM`、`CETERM` 这些细节，只记录“实例名（`MIDS`）+ 类型（`MIDSTYPE`）+ 起止时间”。
> 可以把它想成一份“疾病大事记”：大事记本身不是病历，但它让你一眼看到“哪年诊断、哪几次事件、相隔多久”。真正的病历细节仍在 MH/CE 里。

---

## 2. 数据集结构

| 项目 | 内容 |
|---|---|
| 所属类别 | Special Purpose（特殊用途域） |
| 数据集文件 | `sm.xpt` |
| 数据集 Label | Subject Disease Milestones — Special Purpose, Version 3.4 |
| 结构（one record per …） | **One record per Disease Milestone per subject**（每个受试者的每个疾病里程碑实例一行） |
| Key | `STUDYID, USUBJID, SMSEQ` |
| 是否有 `--SEQ` | **有**，`SMSEQ` 为 Req，且建议与时间顺序一致 |
| 典型记录量级 | 很少；每人通常 1～几条，最多几十条（取决于 TM 定义了多少种、可重复多少次） |
| 排序 | 按 `USUBJID, SMSEQ` 排序 |
| 变量前缀 | `SM` |
| 首次出现版本 | SDTMIG **v3.2** 起新增（与 TM 一同引入）；v3.4 沿用 |

**一句话判断“什么进 SM、什么不进”**：**只有 TM 中定义过的疾病里程碑，才在 SM 中为受试者建行；SM 记录的是“实例 + 时间”，不是“疾病的所有细节”。** 一条 SM 记录通常对应父域（MH/CE 等）中的一条“里程碑记录”，二者通过 `MIDS` 关联。

SM 不是每个研究都必须有。只有方案定义了疾病里程碑、并提交了 TM 时，才需要 SM；如果研究没有这类需求，不提交 SM 也是正常的。

---

## 3. 变量逐个说明

按原文规范表顺序列出全部 **10 个变量**。

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| STUDYID | Study Identifier | Char | Identifier | Req | 研究编号 | 全研究统一的研究标识 |
| DOMAIN | Domain Abbreviation | Char | Identifier | Req | 固定值 `SM` | 本域缩写，每行都填 `SM`；v3.4 源表 Label 为 Domain Abbreviation |
| USUBJID | Unique Subject Identifier | Char | Identifier | Req | 全研究唯一 | 受试者唯一标识，必须与 DM 一致 |
| SMSEQ | Sequence Number | Num | Identifier | Req | 正整数 | 同一受试者内唯一的里程碑序号，建议按时间顺序 |
| MIDS | Disease Milestone Instance Name | Char | Topic | Req | 如 `DIAG`、`HYPO1`、`HYPO2` | **里程碑实例名**；同一受试者内唯一；可重复类型通常以序号结尾 |
| MIDSTYPE | Disease Milestone Type | Char | Record Qualifier | Req | 如 `DIAGNOSIS`、`HYPOGLYCEMIC EVENT` | **里程碑类型**，必须与 TM 中的 `MIDSTYPE` 一致 |
| SMSTDTC | Start Date/Time of Milestone | Char | Timing | Exp | ISO 8601 | 里程碑开始日期时间；如果是 finding，则表示该里程碑的日期 |
| SMENDTC | End Date/Time of Milestone | Char | Timing | Exp | ISO 8601 | 里程碑结束日期时间；没有结束或未收集时为空 |
| SMSTDY | Study Day of Start of Milestone | Num | Timing | Exp | 整数，无 0 | 里程碑开始的研究日，按 `SMSTDTC - RFSTDTC` 计算 |
| SMENDY | Study Day of End of Milestone | Num | Timing | Exp | 整数，无 0 | 里程碑结束的研究日，按 `SMENDTC - RFSTDTC` 计算 |

### 易混变量补充

- **`MIDS` 与 `MIDSTYPE`**：`MIDSTYPE` 是“哪一种病”，`MIDS` 是“这一次具体的哪一个”。例如 `MIDSTYPE = HYPOGLYCEMIC EVENT` 可以对应 `MIDS = HYPO1`、`HYPO2`；`MIDSTYPE = DIAGNOSIS` 只发生一次，`MIDS` 可以就叫 `DIAG`。
- **`MIDS` 的命名规则**：可重复类型（TM 中 `TMRPT = "Y"`）的 `MIDS` 通常是 `MIDSTYPE` 的缩写 + 从 1 开始的序号，序号反映发生的时间顺序，如 `HYPO1`、`HYPO2`。只发生一次的类型（`TMRPT = "N"`）可以直接用 `MIDSTYPE`，也可以用缩写。`MIDS` 必须在同一受试者内唯一。
- **`SMSTDTC` 与 `SMENDTC`**：`SMSTDTC` 是“关键时间”，Assumption 明确说 must be populated；`SMENDTC` 次要，finding 没有结束时间、事件尚未结束或未收集时可以为空。
- **`SMSTDY` 与 `SMENDY`**：分别由 `SMSTDTC`、`SMENDTC` 减去 DM 的 `RFSTDTC` 得到；研究日没有 0，参考日当天为 1。**如果日期只有年或只有年月，研究日不计算**（不是算成 1 月 1 日）。
- **SM 没有 `--OCCUR`/`--PRESP`**：SM 中有一条记录，本身就表示该里程碑发生了；没有“是否发生”的标志变量。不要自创 `SMOCCUR`。
- **`SMSEQ` 与 `MIDS`**：`SMSEQ` 是记录序号（1、2、3…），`MIDS` 是实例名（`DIAG`、`HYPO1`…）。二者都唯一，但用途不同；不要用 `SMSEQ` 代替 `MIDS`，也不要用 `MIDS` 排序代替 `SMSEQ`。

**关于父域中的 `MIDS`、`RELMIDS`、`MIDSDTC`**：这三个是“疾病里程碑时间”相关变量，可以出现在其他域中，但含义不同：

- 父域记录**本身就是里程碑**时，在父域记录上填 `MIDS`（如 MH 的诊断记录填 `MIDS = "DIAG"`，CE 的低血糖事件填 `MIDS = "HYPO1"`），**不填** `RELMIDS`/`MIDSDTC`。
- 父域记录**不是里程碑、只是与某个里程碑有时间关系**时，才用 `RELMIDS`（如 `IMMEDIATELY BEFORE`、`DURING`、`AFTER`）和 `MIDSDTC`（里程碑的发生日期时间）来描述这个关系。
- SM 的 `SMSTDTC` 应等于父域里程碑记录的 `--STDTC`（事件/干预）或 `--DTC`（finding），也等于父域 `MIDSDTC` 的值（当父域用 `MIDSDTC` 表示时）。

---

## 4. 关键派生规则

1. **先有 TM，后有 SM**：SM 的每个 `MIDSTYPE` 必须先在 [[TM_试验疾病里程碑]] 中定义。TM 用 `TMRPT` 说明该类型是否可重复（`N` 只一次，`Y` 可多次），这直接决定 `MIDS` 是否要带序号。
2. **`MIDS` 的分配**：
   - 只发生一次（`TMRPT = "N"`）：`MIDS` 可以等于 `MIDSTYPE`，也可以是缩写；同一研究内建议固定一种写法。
   - 可重复（`TMRPT = "Y"`）：`MIDS` 用缩写 + 序号，序号从 1 开始，按发生时间先后递增；例如 `HYPO1` 是第一次，`HYPO2` 是第二次。
   - `MIDS` 在同一受试者内必须唯一；不同受试者可以有相同的 `MIDS`（每个受试者都有自己的 `HYPO1`）。
3. **识别父域中的“里程碑记录”**：不是 MH/CE 的每一条记录都是里程碑。只有那些对应 TM 中某个 `MIDSTYPE` 的记录才是。例如 MH 中 `MHEVDTYP = "DIAGNOSIS"` 的糖尿病诊断记录，才对应 `MIDSTYPE = "DIAGNOSIS"`；CE 中 `CECAT = "HYPOGLYCEMIC EVENT"` 的记录，才对应 `MIDSTYPE = "HYPOGLYCEMIC EVENT"`。
4. **在父域记录上打 `MIDS`**：确定了哪条父域记录是里程碑后，把该实例的 `MIDS` 填到父域记录上（MH 的 `MIDS`、CE 的 `MIDS` 等）。这样 SM 与父域就能通过 `MIDS` 一一对应。**如果父域记录本身就是里程碑，不要再填 `RELMIDS`/`MIDSDTC`**；这两个变量是给“与里程碑有时间关系的其他观测”用的。
5. **SM 的时间从父域复制**：`SMSTDTC` 取父域里程碑记录的开始日期时间（事件/干预用 `--STDTC`，finding 用 `--DTC`）；`SMENDTC` 取父域的结束日期时间（如有）。SM 不重新解释时间，也不另造一套日期。
6. **`SMSTDTC` 必须有值**：虽然 Core 标的是 `Exp`，但 Assumption 明确说“The start date/time of the Disease Milestone is the critical date/time, and must be populated”。只要这个里程碑确实发生了，就应填开始日期；只有年或年月也可以，但不能为空。
7. **`SMENDTC` 可以为空**：如果里程碑是 finding 且没有结束时间、是事件/干预但尚未结束、或结束时间未收集，就留空。不要为了“填满”而编一个结束日期。
8. **`SMSTDY`/`SMENDY` 的计算**：以 DM 的 `RFSTDTC` 为第 1 天，`SMSTDY = SMSTDTC - RFSTDTC`，`SMENDY = SMENDTC - RFSTDTC`；参考日之前为负数，参考日当天为 1，没有 0。若 `SMSTDTC`/`SMENDTC` 只有年或年月，对应的研究日**不计算**。
9. **`SMSEQ` 按时间顺序**：同一受试者从 1 开始编号，建议与 `SMSTDTC` 的先后一致；`SMSEQ` 必须唯一。IG 对 SM 的要求是“should be assigned to be consistent chronological order”，虽然措辞是 should，但按时间排最便于审阅。
10. **只建“里程碑”行，不为每条 MH/CE 建 SM**：SM 是摘要时间线，不是父域的副本。MH 里可能有 20 条既往病史，但只有“糖尿病首次诊断”是里程碑，SM 就只有 1 条 `DIAG`。把每条 MH 都搬进 SM 会让 SM 失去“里程碑”的意义。
11. **一致性维护**：如果父域的里程碑日期改了，SM 的 `SMSTDTC`/`SMENDTC`/研究日必须同步改；如果父域的 `MIDS` 改了，SM 的 `MIDS` 也要改。SM 与父域不能各说各话。
12. **事件类里程碑的“开始”定义**：如果里程碑是一个 event（如低血糖事件），“开始日期”可能有多种理解（症状出现、测到低血糖值、接受处理）。方案/TM 的 `TMDEF` 应明确；SM 按该定义填 `SMSTDTC`，不要不同受试者用不同定义。
13. **不要用 SM 代替 DS**：知情、随机、首次给药、完成、退出是研究处置，不是疾病里程碑。即使方案把它们叫作“study milestones”，也应进 DS，不进 SM。

---

## 5. 与其他域的关系

- **与 [[TM_试验疾病里程碑]]**：TM 是“类型字典”，定义 `MIDSTYPE`、`TMDEF`、`TMRPT`；SM 是“受试者实例”。SM 的 `MIDSTYPE` 必须能在 TM 找到，`MIDS` 的命名要遵守 `TMRPT` 的规则。TM 与 SM 通常成对提交：没有 TM，SM 的类型没有定义；没有 SM，TM 只有计划没有实际。
- **与 [[MH_病史]]**：疾病诊断类里程碑通常来自 MH。MH 记录 `MHTERM`、`MHDECOD`、`MHEVDTYP`、`MHSTDTC` 等细节，并在“这条记录就是里程碑”时填 `MIDS`。SM 的 `DIAG` 行就是从这条 MH 记录提炼出来的时间线。**MH 是病历，SM 是大事记。**
- **与 [[CE_临床事件]]**：试验期间发生的疾病事件（如低血糖事件）通常来自 CE。CE 记录 `CETERM`、`CEDECOD`、`CECAT`、`CESTDTC`、`CEENDTC` 等，并在里程碑记录上填 `MIDS = "HYPO1"`。SM 的 `HYPO1` 行复制其时间。
- **与 [[DS_处置]]**：DS 记录**研究处置**里程碑：知情同意、随机、首次给药、完成、退出、失访、死亡等。SM 记录**疾病**里程碑：诊断、疾病事件、疾病相关干预。两者都可能叫“milestone”，但含义完全不同：
  - `DS` 的 `DSTERM = "RANDOMIZATION"` 是研究流程；
  - `SM` 的 `MIDSTYPE = "DIAGNOSIS"` 是疾病病程。
  不要把随机日期放进 SM，也不要把糖尿病诊断放进 DS。
- **与 [[AE_不良事件]]**：AE 是“不良事件”，SM 是“疾病里程碑”。只有方案明确把某个 AE 定义为疾病里程碑时，才可能在 AE 记录上填 `MIDS` 并在 SM 建行；否则 AE 进 AE，SM 不重复。
- **与 [[FA_发现类About总论]]**：对疾病里程碑的测量/评估（如“事件发生时血糖值”）应进 FA，用 `FAOBJ` 指向事件，用 `RELMIDS` 描述与里程碑的时间关系；SM 只记录里程碑本身的时间，不装这些发现。
- **与 [[DM_人口学]]**：`USUBJID` 必须一致；`SMSTDY`/`SMENDY` 以 DM 的 `RFSTDTC` 为基准。若 `RFSTDTC` 为空（如筛败、未治疗），研究日无法计算，SM 的研究日应为空。
- **与 [[SV_受试者访视]]**：疾病里程碑可能发生在两次访视之间，不一定与某次访视对齐；不要用 SV 的访视日期代替 `SMSTDTC`。如果里程碑恰好是在某次访视中发现的，可以在父域（CE/MH）记录访视信息，但 SM 仍以疾病发生时间为准。
- **与 [[RELREC_记录关系]]**：通常不需要 RELREC，因为 SM 与父域通过 `MIDS` 就能关联；只有需要把 SM 与其他记录做非标准关联时才用。
- **与 [[SUPP_补充限定]]**：SM 的非标准补充信息可放 SUPP--（如具体定义细节、判定依据），用 `IDVAR = "SMSEQ"` 关联；不要擅自给 SM 加列。
- **与 [[CO_评论]]**：对某个里程碑的补充说明可放 CO，`RDOMAIN = "SM"`、`IDVAR = "SMSEQ"`、`IDVARVAL` 为该里程碑的 `SMSEQ`。

**DS、MH、SM 三者对比（最容易混）**：

| 维度 | DS 处置 | MH 病史 | SM 疾病里程碑 |
|---|---|---|---|
| 记录什么 | 研究流程事件 | 病史/既往情况 | 疾病病程关键节点的时间线 |
| 主题变量 | `DSTERM` | `MHTERM` | `MIDS` |
| 典型例子 | 知情、随机、首次给药、完成、退出 | 2 型糖尿病、高血压 | 首次诊断、第 1 次低血糖事件 |
| 时间变量 | `DSSTDTC` | `MHSTDTC` | `SMSTDTC`/`SMENDTC` |
| 与 SM 的关系 | 无关（研究处置） | 诊断类里程碑的来源 | 由 MH/CE 等提炼 |

---

## 6. 完整示例记录

下面演示两个受试者：`ABC-001-001` 有糖尿病首次诊断和两次低血糖事件；`ABC-001-002` 只有一次诊断，且诊断日期只有年月（部分日期）。

| STUDYID | DOMAIN | USUBJID | SMSEQ | MIDS | MIDSTYPE | SMSTDTC | SMENDTC | SMSTDY | SMENDY |
|---|---|---|---|---|---|---|---|---|---|
| ABC-001 | SM | ABC-001-001 | 1 | DIAG | DIAGNOSIS | 2023-01-10 | | -416 | |
| ABC-001 | SM | ABC-001-001 | 2 | HYPO1 | HYPOGLYCEMIC EVENT | 2024-03-05T08:30 | 2024-03-05T09:45 | 5 | 5 |
| ABC-001 | SM | ABC-001-001 | 3 | HYPO2 | HYPOGLYCEMIC EVENT | 2024-04-02T14:10 | | 33 | |
| ABC-001 | SM | ABC-001-002 | 1 | DIAG | DIAGNOSIS | 1988-06 | | | |

**这个例子在演示什么**：

- 行 1：`DIAG` 是只发生一次的类型（TM 中 `TMRPT = "N"`），`MIDS` 直接用缩写；诊断发生在研究参考日（2024-03-01）之前，所以 `SMSTDY = -416`，是负数。
- 行 2～3：`HYPO1`、`HYPO2` 是可重复类型（`TMRPT = "Y"`），`MIDS` 用“缩写 + 序号”，序号按发生时间顺序；`HYPO1` 有明确结束时间，`HYPO2` 没有结束时间，所以 `SMENDTC`/`SMENDY` 为空。
- 行 4：诊断日期只有年月（`1988-06`），属于部分日期；因此 `SMSTDY` 不计算，留空。**不要**把它补成 `1988-06-01` 再算研究日。
- 配套的父域记录应带 `MIDS`：MH 的诊断记录 `MIDS = "DIAG"`，CE 的两条低血糖事件记录分别 `MIDS = "HYPO1"`、`MIDS = "HYPO2"`。SM 的 `SMSTDTC` 与这些父域记录的开始时间一致。
- 配套的 TM 应有两条：`MIDSTYPE = "DIAGNOSIS"`、`TMRPT = "N"`；`MIDSTYPE = "HYPOGLYCEMIC EVENT"`、`TMRPT = "Y"`。没有 TM，SM 的 `MIDSTYPE` 就没有定义。

---

## 7. 常见错误与 Pinnacle 21 常报问题

1. **`MIDSTYPE` 不在 TM 中**：SM 写了一个 TM 没有的类型（如 `HYPOGLYCEMIA` 而 TM 是 `HYPOGLYCEMIC EVENT`）。P21/define 常见提示大意是“MIDSTYPE 不在 Trial Disease Milestones 中”。
2. **提交 SM 但没有提交 TM**：SM 的类型缺少试验层面的定义，审阅者无法知道每种里程碑的判定标准。
3. **`MIDS` 在同一受试者内重复**：两个不同里程碑都叫 `HYPO1`，无法区分。P21 常见提示大意是“MIDS 在受试者内不唯一”。
4. **可重复类型的 `MIDS` 没有序号**：两次低血糖事件都写 `MIDS = "HYPO"`，既不能唯一，也不能反映时间顺序。应按 `HYPO1`、`HYPO2` 命名。
5. **序号不从 1 开始或顺序错乱**：第一次事件写 `HYPO2`、第二次写 `HYPO1`；或从 0 开始。序号应从 1 开始，并按发生时间递增。
6. **`SMSTDTC` 为空**：里程碑明明发生了，却没有开始日期。Assumption 说开始时间是关键时间、必须填；P21 常见提示大意是“SMSTDTC 缺失”。
7. **部分日期被强行补全**：只有 `2023-01`，却写成 `2023-01-01`，再据此算出研究日。部分日期应原样保留，研究日留空。
8. **研究日算了部分日期**：`SMSTDTC = 1988-06` 却给出 `SMSTDY = -13000` 之类；只有年或年月时不应计算研究日。
9. **研究日符号错**：诊断在研究参考日之前，`SMSTDY` 应为负数，却写成正数；或参考日当天写成 0（应为 1）。
10. **`SMENDTC` 早于 `SMSTDTC`**：结束时间在开始之前，通常是日期时间格式混用或录入错误。
11. **`SMENDY` 与 `SMENDTC` 不匹配**：结束日期改了，研究日没重算；或 `SMENDTC` 为空但 `SMENDY` 有值。
12. **把每条 MH/CE 都搬进 SM**：SM 成了父域副本，失去“里程碑时间线”的意义；也容易出现同一条病史既有 MH 又有 SM 但日期不一致。
13. **父域 `MIDS` 与 SM 对不上**：SM 有 `HYPO1`，但 CE 记录没有 `MIDS`，或写成了 `HYPO01`；两边无法关联。
14. **在“本身就是里程碑”的父域记录上填了 `RELMIDS`/`MIDSDTC`**：这两个变量是给“与里程碑有时间关系的其他观测”用的；里程碑记录本身应填 `MIDS`，不填这两个。
15. **用 SM 记录研究处置里程碑**：把知情、随机、首次给药、完成、退出写进 SM。这些应进 [[DS_处置]]。
16. **`SMSEQ` 重复或缺失**：同一受试者两个 `SMSEQ = 1`；或 `SMSEQ` 为空（Req）。
17. **非 ISO 8601 日期**：`2024/03/05`、`05-MAR-2024`；应使用 `YYYY-MM-DD` 或带时间的 ISO 格式。
18. **`MIDS` 命名与 `TMRPT` 矛盾**：TM 说该类型只发生一次（`N`），SM 却出现 `HYPO1`、`HYPO2` 两条；或 TM 说可重复（`Y`），SM 却没有任何序号。

---

## 8. v3.4 与 v3.3 差异（对照）

**v3.4 基线**：SM 在 SDTMIG v3.4（对应 SDTM v2.0）中仍是 one record per Disease Milestone per subject，Key 为 `STUDYID, USUBJID, SMSEQ`，共 **10 个变量**；`MIDS` 为 Topic，`MIDSTYPE` 为 Req，`SMSTDTC`/`SMENDTC`/`SMSTDY`/`SMENDY` 四个时间变量不变。

| 变化 | v3.3 | v3.4 | 影响 |
|---|---|---|---|
| 变量集/结构 | 10 个变量 | 10 个变量，结构同左 | 变量集/结构一致 |
| 数据集版本 | Version 1.0（域模型版本） | Version 3.4 | define 中版本声明改为 3.4 |
| CT | `MIDSTYPE` 无标准 CT | 同左，由申办方自定义 | 复核 define 中的取值声明 |

**从 3.3 升级到 3.4 的动作**：更新 define 版本声明；复核 `MIDSTYPE` 是否仍与 TM 完全一致、`MIDS` 命名是否符合 TM 的 `TMRPT`、研究日是否仍以 `RFSTDTC` 为基准。变量集/结构一致，差异在 CT 版本与 define 版本声明。

全项目级变化（SV 扩展、GF/CP/BE/BS 新增、MO 退役、IS 调整等）见 [[10_版本差异_v3.3与v3.4]]；SM 与这些域无直接结构关系。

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
