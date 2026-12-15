---
title: DS 处置（Disposition）
tags:
  - SDTM
  - SDTMIG34
  - 事件类
  - DS
category: 事件类域
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
related:
  - "[[00_SDTM教程总索引]]"
  - "[[DM_人口学]]"
  - "[[AE_不良事件]]"
  - "[[DV_方案偏离]]"
  - "[[SUPP_补充限定]]"
  - "[[RELREC_记录关系]]"
created: 2026-12-06
---

# DS 处置（Disposition）

> 一句话：DS 是受试者的“研究流水账”——知情、筛选、随机、完成/退出每个阶段、失访、死亡，都各占一行；它解释“这个人最后怎么样了”，并给 DM 的参考日期提供依据。
>
> 读者定位：零基础。读完能看懂 DS 的 spec，能区分 disposition event、protocol milestone 和 other event，能把知情/随机/完成/退出/死亡写成合规的记录，并和 DM 对齐。

分类：事件类域 ｜ 总索引：[[00_SDTM教程总索引]] ｜ 相关：[[DM_人口学]]、[[AE_不良事件]]、[[DV_方案偏离]]、[[SUPP_补充限定]]、[[RELREC_记录关系]]

---

## 1. 用途与适用场景

DS（Disposition，处置）回答两个层面的问题：

1. **研究参与层面**：受试者是否完成了研究？如果没有，为什么没完成？是在筛选期、治疗期还是随访期退出的？
2. **研究流程层面**：受试者什么时候签知情、什么时候随机、什么时候完成每个 Epoch、什么时候死亡？

DS 的记录类型由 `DSCAT` 分成三类：

| `DSCAT` | 含义 | 典型 `DSDECOD` |
|---|---|---|
| `DISPOSITION EVENT` | 受试者研究参与或某个研究治疗的处置结果 | `COMPLETED`、`ADVERSE EVENT`、`LOST TO FOLLOW-UP`、`DEATH`、`WITHDREW CONSENT` 等 |
| `PROTOCOL MILESTONE` | 方案规定的“时间点”事件 | `INFORMED CONSENT OBTAINED`、`RANDOMIZED` 等 |
| `OTHER EVENT` | 不属于方案要求、也不属于其他 Events/Interventions 域的重要事件 | `TREATMENT UNBLINDED` 等 |

**常见里程碑与处置术语速查**

| 场景 | 常见 `DSCAT` | 常见 `DSDECOD` | 说明 |
|---|---|---|---|
| 签署知情同意 | `PROTOCOL MILESTONE` | `INFORMED CONSENT OBTAINED` | 多次知情可多条，`DSTERM` 写清是哪一次 |
| 随机 | `PROTOCOL MILESTONE` | `RANDOMIZED` | 通常 `EPOCH = SCREENING` |
| 首次给药 | 一般不在 DS | — | 首次给药日期由 EX 记录，`RFXSTDTC` 取自 EX；若方案把它作为里程碑，可按项目定义记录 |
| 完成筛选期 | `DISPOSITION EVENT` | `COMPLETED` | `DSSCAT = STUDY PARTICIPATION`，`EPOCH = SCREENING` |
| 完成治疗期 | `DISPOSITION EVENT` | `COMPLETED` | `DSSCAT = STUDY PARTICIPATION` 或具体药名 |
| 完成随访 | `DISPOSITION EVENT` | `COMPLETED` | 最终参与结束日通常取这条 |
| 因 AE 退出/停药 | `DISPOSITION EVENT` | `ADVERSE EVENT` | `DSTERM` 可写具体事件原文 |
| 失访 | `DISPOSITION EVENT` | `LOST TO FOLLOW-UP` | `DSTERM` 可是 `SUBJECT MOVED` 等原文 |
| 撤回知情 | `DISPOSITION EVENT` | `WITHDREW CONSENT` | 与 `LOST TO FOLLOW-UP` 区分 |
| 死亡 | `DISPOSITION EVENT` | `DEATH` | 与 DM `DTHDTC`、AE `AESDTH` 对齐 |
| 揭盲 | `OTHER EVENT` | `TREATMENT UNBLINDED` | 不是方案里程碑；原因可放 `DSTERM` |

这张表只用于帮助判断，具体术语必须来自项目锁定的 CT 版本和方案；不同研究对“完成”“退出”的统计定义可能不同，不能照搬别的项目。

**什么时候用 DS**：

- 每个进入研究的受试者都应有 DS 记录，包括筛选失败者。筛选失败本身也要有“筛选期未完成”的处置记录。
- 多阶段研究（筛选、治疗 1、洗脱、治疗 2、随访）应按 Epoch 分别记录完成/未完成。
- 多药研究可以同时记录“研究参与”的处置和“每个研究治疗”的处置，用 `DSSCAT` 区分。
- 知情同意、随机、揭盲等方案里程碑应记录。
- 死亡作为研究参与的终止原因，必须有一条 `DSDECOD = DEATH` 的处置记录（死亡详情另见 [[DD_死亡详情]]）。

**什么时候不用 DS**：

- 不良事件本身进 [[AE_不良事件]]；DS 只记录“因 AE 退出/停药”这个处置结果。
- 方案偏离本身进 [[DV_方案偏离]]；DS 只记录偏离导致的处置（如 `PROTOCOL VIOLATION` 作为退出原因）。
- 入排标准未满足进 [[IE_未满足入排标准]]；不要把每条入排失败都写成 DS。
- 住院、门诊等医疗接触进 [[HO_医疗接触]]。
- 既往病史进 [[MH_病史]]。
- 给药暴露进 [[EX_暴露]]；DS 不记录每日给药。

> **零基础提示：DS 不是“一人一行”，而是“一个状态/里程碑一行”。**
> DM 才是一人一行。一个受试者可以有多条 DS：知情一条、随机一条、筛选完成一条、治疗完成一条、随访完成一条。不要因为“DM 一人一行”就误以为 DS 也只能有一条。

---

## 2. 数据集结构

| 项目 | 内容 |
|---|---|
| 所属类别 | Events（事件类域） |
| 数据集文件 | `ds.xpt` |
| 数据集 Label | Disposition |
| 数据集版本 | SDTMIG 3.4（对应 SDTM 2.0） |
| 结构（one record per …） | **One record per disposition status or protocol milestone per subject**（每个受试者的每个处置状态或方案里程碑一行） |
| Key 变量 | `STUDYID, USUBJID, DSDECOD, DSSTDTC`（取自 v3.4 structures.txt） |
| 是否有 `--SEQ` | **有**，`DSSEQ` 为 Req，受试者内唯一 |
| 典型记录量级 | 每个受试者 2–10 条左右；多阶段、多药研究可达十几条 |
| 排序 | 通常按 `USUBJID, DSSEQ`，也有按 `USUBJID, DSSTDTC` |
| 变量前缀 | `DS` |

**什么进 DS、什么不进**：

- 进：研究参与状态（完成/退出/失访/死亡）、每个 Epoch 的完成情况、每个研究治疗的完成/停止、方案里程碑（知情、随机、揭盲等）。
- 不进：AE 本身、方案偏离本身、入排失败本身、医疗接触、给药记录、既往病史。

**DS 没有 `DSENDTC`**。处置事件和里程碑都是“时间点”，不是区间，所以只有 `DSSTDTC`（发生日期）和 `DSDTC`（收集日期），没有结束日期。若有人给 DS 加 `DSENDTC`，通常是误解了模型。

---

## 3. 变量逐个说明

以下按 v3.4 规范表顺序列出 **全部 16 个变量**，包括全部 `Perm` 变量。

### 3.1 标识类（Identifier）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| STUDYID | Study Identifier | Char | Identifier | Req | 研究编号 | 全研究统一 |
| DOMAIN | Domain Abbreviation | Char | Identifier | Req | 固定 `DS` | 本域缩写 |
| USUBJID | Unique Subject Identifier | Char | Identifier | Req | 全研究唯一 | 与 DM 一致 |
| DSSEQ | Sequence Number | Num | Identifier | Req | 任意有效数字 | 受试者内唯一 |
| DSGRPID | Group ID | Char | Identifier | Perm | 自由文本/数字 | 把相关记录串成一组 |
| DSREFID | Reference ID | Char | Identifier | Perm | 自由文本 | 内部/外部参考号 |
| DSSPID | Sponsor-Defined Identifier | Char | Identifier | Perm | 自由文本 | 申办方自定义标识，如 CRF 行号 |

### 3.2 主题、编码与分组类

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| DSTERM | Reported Term for the Disposition Event | Char | Topic | Req | 自由文本/标准术语 | 处置事件或里程碑的报告术语，DS 的 Topic，必须有值 |
| DSDECOD | Standardized Disposition Term | Char | Synonym Qualifier | Req | `(NCOMPLT)` / `(PROTMLST)` | 标准化的处置术语；用哪个 codelist 取决于 `DSCAT` |
| DSCAT | Category for Disposition Event | Char | Grouping Qualifier | Exp | `(DSCAT)`：`DISPOSITION EVENT` / `PROTOCOL MILESTONE` / `OTHER EVENT` | 区分三类记录 |
| DSSCAT | Subcategory for Disposition Event | Char | Grouping Qualifier | Perm | `*` | 进一步区分“研究参与”与“研究治疗”，或具体药物名 |

### 3.3 时间类（Timing）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| EPOCH | Epoch | Char | Timing | Perm | `(EPOCH)` | 事件发生所属试验阶段，按 `DSSTDTC` 判断 |
| DSDTC | Date/Time of Collection | Char | Timing | Perm | ISO 8601 | 处置信息的收集日期/时间 |
| DSSTDTC | Start Date/Time of Disposition Event | Char | Timing | Exp | ISO 8601 | 处置事件/里程碑发生的日期/时间 |
| DSDY | Study Day of Collection | Num | Timing | Perm | 整数，无 0 | 收集日相对 `RFSTDTC` 的研究日 |
| DSSTDY | Study Day of Start of Disposition Event | Num | Timing | Exp | 整数，无 0 | 处置事件发生日相对 `RFSTDTC` 的研究日 |

### 3.4 易混变量补充

- **`DSTERM` vs `DSDECOD`**：`DSTERM` 是报告原文或方案术语；`DSDECOD` 是标准术语。两者可以相同（如 `COMPLETED`），也可以不同（`DSTERM = SUBJECT MOVED` → `DSDECOD = LOST TO FOLLOW-UP`）。
- **`DSCAT` vs `DSSCAT`**：`DSCAT` 决定记录大类（处置事件/里程碑/其他）；`DSSCAT` 在 `DSCAT = DISPOSITION EVENT` 时区分“研究参与”和“研究治疗”。`DSSCAT = STUDY PARTICIPATION` 表示研究参与层面的处置；`DSSCAT = STUDY TREATMENT` 或具体药名表示治疗层面的处置。
- **`DSDTC` vs `DSSTDTC`**：`DSDTC` 是“什么时候收集到这条信息”，`DSSTDTC` 是“处置事件什么时候发生”。死亡案例里两者可以差几天：受试者 4 月 22 日死亡，家属 4 月 25 日才告知研究团队，则 `DSSTDTC = 2024-04-22`、`DSDTC = 2024-04-25`。
- **`DSDY` vs `DSSTDY`**：`DSDY` 基于 `DSDTC`，`DSSTDY` 基于 `DSSTDTC`。不要把两者混用；源表里 `DSDY` 的 CDISC Note 文字有复制错误，实际含义仍是“收集日的研究日”。
- **`DSDECOD` 的双 codelist**：`DSCAT = DISPOSITION EVENT` 用 `NCOMPLT`（Completion/Reason for Non-Completion）；`DSCAT = PROTOCOL MILESTONE` 用 `PROTMLST`（Protocol Milestone）。不能拿 `COMPLETED` 去填里程碑，也不能拿 `RANDOMIZED` 去填处置事件。

---

## 4. 关键派生规则

1. **记录粒度**：一个受试者的每个处置状态或里程碑各一行；同一 Epoch 的“研究参与完成”与“研究治疗完成”是两条不同记录（靠 `DSSCAT` 区分）。
2. **受试者进入研究就应能追踪**：至少要有知情同意里程碑；筛选失败者也应有“筛选期未完成”的处置记录，并在 DM 里 `ARMNRS = SCREEN FAILURE`。这样审阅者能把“入组人数”对平。
3. **`DSCAT` 先定**：先判断这条记录是处置事件、方案里程碑还是其他事件，再决定 `DSDECOD` 用哪个 codelist。`DSCAT` 是 Exp，不能空着让审阅者猜。
4. **`DSDECOD` 与 `DSTERM` 的映射**：
   - `DSCAT = DISPOSITION EVENT` 且受试者完成 → `DSTERM = COMPLETED`、`DSDECOD = COMPLETED`。
   - 未完成 → `DSTERM` 放具体原因原文（如 `SUBJECT MOVED`），`DSDECOD` 用 `NCOMPLT` 的标准术语（如 `LOST TO FOLLOW-UP`）。
   - `DSCAT = PROTOCOL MILESTONE` → `DSDECOD` 用 `PROTMLST`，如 `INFORMED CONSENT OBTAINED`、`RANDOMIZED`。
   - `DSCAT = OTHER EVENT` → `DSDECOD` 用申办方术语；如果收集了原因，原因放 `DSTERM`，`DSDECOD` 放事件名（如 `DSTERM = INVESTIGATOR ERROR`、`DSDECOD = TREATMENT UNBLINDED`）。
5. **`DSSCAT` 的使用**：`DSCAT = DISPOSITION EVENT` 时，研究参与层面的记录用 `DSSCAT = STUDY PARTICIPATION`；治疗层面用 `STUDY TREATMENT`（单药研究）或具体药名（多药研究）。这样“研究完成”和“某药完成/停止”不会混在一起。
6. **`DSSTDTC` 是事件发生日，不是收集日**：随机日期填随机当天，完成日期填完成当天，死亡日期填死亡当天。`DSDTC` 只在需要说明“信息何时收集”时填，且不能替代 `DSSTDTC`。
7. **`DSSTDTC` 与 AE 日期可以不同**：因 AE 退出时，`DSSTDTC` 是“决定退出/停止治疗”的日期，不等于 `AESTDTC`（事件开始）或 `AEENDTC`（事件结束）。三者应能讲清时间线，但不要强行相等。
8. **`EPOCH` 按 `DSSTDTC`**：随机发生在治疗开始前，所以随机里程碑的 `EPOCH` 通常是 `SCREENING`；治疗完成是 `TREATMENT`；随访完成是 `FOLLOW-UP`。
9. **研究日计算**：`DSSTDY = DSSTDTC - RFSTDTC`，`DSDY = DSDTC - RFSTDTC`；`RFSTDTC` 当天为 1，前一天为 -1，没有 0；日期不完整不计算。筛败者 `RFSTDTC` 可能为空，此时研究日为空。
10. **与 DM 的知情日期对齐**：DM 的 `RFICDTC` 取第一次知情同意日期，应与 DS 中 `DSDECOD = INFORMED CONSENT OBTAINED` 的最早 `DSSTDTC` 一致。多次知情（方案 amendment、PK 子研究、药物基因组子研究）可以有多条 DS 记录，但 `RFICDTC` 只取第一次。
11. **与 DM 的参与结束日期对齐**：DM 的 `RFPENDTC` 通常取最终处置记录的 `DSSTDTC`（完成、退出、失访、死亡中最后发生的那个）。如果研究有多个 Epoch，取最后一个 Epoch 的最终处置日期，而不是中间某次治疗停止日期。
12. **死亡的对齐**：DS 中 `DSDECOD = DEATH` 的记录，`DSSTDTC` 应等于 DM 的 `DTHDTC`，并令 `DTHFL = Y`；导致死亡的事件在 AE 中应有 `AESDTH = Y`/`AEOUT = FATAL`。死亡详情（原因、尸检等）进 [[DD_死亡详情]]。三者日期不一致是最常见的 P21/审阅问题之一。
13. **筛选失败**：DS 记录筛选期未完成的原因（`DSTERM` 原文 + `DSDECOD` 标准术语，如 `PROTOCOL VIOLATION`、`LOST TO FOLLOW-UP`、`WITHDREW CONSENT`）；DM 里两对臂变量为空、`ARMNRS = SCREEN FAILURE`。不要把筛败者的 `DSDECOD` 写成 `COMPLETED`。
14. **多个退出原因**：ICH E3 要求每个处置事件一个标准化术语。若有多个原因，选**主要 reason** 填 `DSTERM`/`DSDECOD`，其余原因放 SUPPDS（如 `DSTERM1`、`DSDECOD1`）。不要在一行里用分号堆多个原因。
15. **`OTHER EVENT` 的使用**：揭盲、紧急揭盲等不属于方案里程碑、也不属于其他域的事件，用 `DSCAT = OTHER EVENT`。注意“维持盲态”本身不是事件，因为没有状态变化；只有真正揭盲才记录。
16. **不需要 `DSENDTC`**：处置是时间点，不是区间。若方案确实需要“某状态持续多久”，应通过不同里程碑的 `DSSTDTC` 推算，或在其他域记录，不要自造结束日期。

**DS 与 DM 关键日期映射**

| DM 变量 | 应从 DS 取什么 | 注意事项 |
|---|---|---|
| `RFICDTC` | 最早一条 `DSDECOD = INFORMED CONSENT OBTAINED` 的 `DSSTDTC` | 多次知情只取第一次；筛选失败者也要有 |
| `RFSTDTC` | 通常不直接取 DS，而取首次给药（EX） | 但 DS 的随机/治疗开始时间线应与之相容 |
| `RFXSTDTC` | 由 EX 的最早 `EXSTDTC` 推导 | DS 的“首次给药”里程碑若存在，应一致 |
| `RFXENDTC` | 由 EX 的最晚 `EXENDTC` 推导 | 与 DS 的治疗完成/停止日期可能相差一个随访窗 |
| `RFENDTC` | 通常取最后一条处置/研究期结束的 `DSSTDTC` | 随机受试者必填；与 `RFPENDTC` 区分：前者是参考期终点，后者是参与结束 |
| `RFPENDTC` | 最后一条最终处置记录的 `DSSTDTC` | 取完成、退出、失访、死亡中最后发生者 |
| `DTHDTC` | `DSDECOD = DEATH` 的 `DSSTDTC` | 同时 `DTHFL = Y`，并与 AE 死亡记录一致 |
| `DTHFL` | 存在 `DSDECOD = DEATH` 记录则为 `Y` | 死亡日期未知也要填 `Y`，并与 DD、AE 致死事件对齐 |

这张表是项目中最常用的对齐检查清单。很多 P21 的“DM 与 DS 日期不一致”提示，根源不是 DS 写错，而是 DM 的参考日期定义没有和 DS 的处置记录统一。建议在 define 中写清每个 DM 参考日期的计算来源和取数规则。

> **与 DM v3.4 参考期变量的口径**：DM 在 v3.4 中有一组参考期/记录限定变量，包括 `RFSTDTC`/`RFENDTC`、`RFXSTDTC`/`RFXENDTC`、`RFCSTDTC`/`RFCENDTC`（挑战剂，`Perm`）、`RFICDTC`/`RFPENDTC` 以及 `DTHDTC`/`DTHFL`。其中直接由 DS 派生的是 `RFICDTC`（最早知情里程碑）、`RFPENDTC`（最终处置）和死亡的 `DTHDTC`/`DTHFL`；`RFSTDTC`/`RFXSTDTC`/`RFXENDTC` 来自 EX，`RFCSTDTC`/`RFCENDTC` 来自挑战剂给药（通常 EC），`RFENDTC` 由方案定义。DS 只需保证这几组日期与 DM 的 v3.4 参考期变量逐一对得上。

17. **`DSSEQ` 的顺序**：`DSSEQ` 只保证唯一性，不强制按时间排序；但多数项目会按 `DSSTDTC` 或流程顺序编号，便于人工核对。补录一条早期事件时，不要重排已提交的 `DSSEQ`，否则外部引用（如 RELREC 的 `IDVARVAL`）会断。
18. **筛选失败的写法**：至少一条筛选期未完成记录，`DSCAT = DISPOSITION EVENT`、`DSSCAT = STUDY PARTICIPATION`、`DSTERM` 写筛败的具体原因原文、`DSDECOD` 用 `NCOMPLT` 的标准术语（如 `PROTOCOL VIOLATION`、`WITHDREW CONSENT`、`LOST TO FOLLOW-UP`），`DSSTDTC` 写筛败决定日。DM 同时 `ARMNRS = SCREEN FAILURE`，具体未满足的入排条件在 IE。这三处要能互相对上。
19. **失访与撤回知情的区分**：`LOST TO FOLLOW-UP` 是“联系不上/受试者不再出现”，`WITHDREW CONSENT` 是“受试者明确撤回同意”。两者在 DS 中是不同的 `DSDECOD`，不能混用；如果受试者先撤回知情再失访，按实际发生的最终状态记录，必要时在 SUPPDS 说明过程。
20. **最终处置与中间处置**：一个受试者可以先完成治疗、后退出随访，也可以治疗期就退出。DS 应保留每个 Epoch 的处置记录，最后一条才是最终处置。DM 的 `RFPENDTC` 取最终处置，不要取“治疗完成日”；如果研究在治疗结束后还有长期随访，最终处置日可能是随访结束日或死亡日。
21. **DS 与 SV/SE 的时间对齐**：SE 记录实际元素区间，SV 记录实际访视。若 DS 的“筛选完成”日期与 SE 的筛选元素结束日、SV 的基线访视日不一致，先检查定义：筛选 Epoch 通常在治疗开始时才结束，而不是在筛选访视完成时结束。源表示例也特别提示：筛选期的处置表可能在治疗前填写，但筛选 Epoch 直到治疗开始才结束。

---

## 5. 与其他域的关系

- **与 [[DM_人口学]]**：DS 是 DM 参考日期的主要来源。`RFICDTC` ← 最早知情里程碑；`RFPENDTC` ← 最终处置；`DTHDTC`/`DTHFL` ← 死亡处置；`RFSTDTC` 通常来自首次给药（EX），但应与 DS 中治疗开始/随机的时间线一致。
- **与 [[AE_不良事件]]**：因 AE 退出/停药时，DS 记录处置结果（`DSDECOD = ADVERSE EVENT`），AE 记录事件本身。需要精确对应时用 [[RELREC_记录关系]]，关联键通常是 `DSSEQ` 与 `AESEQ`。AE 导致死亡时，DS 的 `DEATH` 与 AE 的 `AESDTH = Y` 必须一致。
- **与 [[DV_方案偏离]]**：方案偏离本身进 DV；DS 只记录偏离导致的处置（如因重大偏离退出，`DSDECOD = PROTOCOL VIOLATION`）。不要把 DV 的记录复制进 DS。
- **与 [[IE_未满足入排标准]]**：筛选失败者的具体入排失败项在 IE；DS 记录“筛选期未完成”及标准原因；DM 记录 `ARMNRS = SCREEN FAILURE`。三者配合才能解释筛败。
- **与 [[EX_暴露]]**：DS 的“治疗完成/停止”是处置，EX 的 `EXSTDTC`/`EXENDTC` 是实际给药区间。治疗完成日期通常接近末次给药日期，但统计定义可以不同（如末次给药后 28 天为治疗期结束），要在 define 中说明。
- **与 [[SE_受试者元素]]**：SE 记录受试者实际经过的元素区间；DS 的 Epoch 处置日期应与 SE 的元素起止对齐（例如随访 Epoch 的完成日 = 最后一个元素结束日）。如果 DS 的“治疗完成”日早于末次给药日，或晚于随访开始日，需要检查是不是把“停药日”“治疗期结束日”“研究结束日”混用了。多 Epoch 研究中，DS 的 `DSSCAT` 与 SE 的 `ETCD`/`ELEMENT` 不能一一对应也没关系，但时间线必须能讲通。
- **与 [[SV_受试者访视]]**：SV 记录实际访视日期；DS 的知情、随机、完成等里程碑日期通常与某次访视同日或相邻。若 DS 的里程碑日期在 SV 中找不到对应访视，不一定是错误（里程碑可以在访视外发生），但应在 cSDRG 中说明数据来源。
- **与 [[TA_试验臂]]**：DS 的 `EPOCH` 取值应来自 TA 中定义的 Epoch 集合，不能自造阶段名。
- **与 [[SUPP_补充限定]]（SUPPDS）**：多个退出原因、非标处置细节放 SUPPDS；关联键为 `RDOMAIN = DS`、`IDVAR = DSSEQ`。
- **与 [[DD_死亡详情]]**：DS 只记录“死亡”这个处置事件；死亡原因、死亡地点、尸检等细节进 DD。
- **与 [[CO_评论]]**：对处置的自由文本说明放 CO，不要在 DS 里加注释列。

---

## 6. 完整示例记录

下面演示受试者 `ABC-001-001` 在一个两阶段研究中的 DS。假设 `RFSTDTC = 2024-03-01`，受试者完成筛选、治疗和随访；研究期间因疗效评估需要发生过一次揭盲。

| STUDYID | DOMAIN | USUBJID | DSSEQ | DSTERM | DSDECOD | DSCAT | DSSCAT | EPOCH | DSDTC | DSSTDTC | DSDY | DSSTDY |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| ABC-001 | DS | ABC-001-001 | 1 | INFORMED CONSENT OBTAINED | INFORMED CONSENT OBTAINED | PROTOCOL MILESTONE |  | SCREENING | 2024-02-20 | 2024-02-20 | -9 | -9 |
| ABC-001 | DS | ABC-001-001 | 2 | RANDOMIZED | RANDOMIZED | PROTOCOL MILESTONE |  | SCREENING | 2024-03-01 | 2024-03-01 | 1 | 1 |
| ABC-001 | DS | ABC-001-001 | 3 | COMPLETED | COMPLETED | DISPOSITION EVENT | STUDY PARTICIPATION | SCREENING | 2024-03-01 | 2024-03-01 | 1 | 1 |
| ABC-001 | DS | ABC-001-001 | 4 | TREATMENT UNBLINDED | TREATMENT UNBLINDED | OTHER EVENT |  | TREATMENT | 2024-04-15 | 2024-04-15 | 46 | 46 |
| ABC-001 | DS | ABC-001-001 | 5 | COMPLETED | COMPLETED | DISPOSITION EVENT | STUDY PARTICIPATION | TREATMENT | 2024-05-30 | 2024-05-30 | 91 | 91 |
| ABC-001 | DS | ABC-001-001 | 6 | COMPLETED | COMPLETED | DISPOSITION EVENT | STUDY PARTICIPATION | FOLLOW-UP | 2024-06-10 | 2024-06-10 | 102 | 102 |

**这个例子在演示什么**：

- 行 1：知情同意里程碑，`DSSTDTC = 2024-02-20`。DM 的 `RFICDTC` 应取这个日期。
- 行 2：随机里程碑，虽然发生在治疗开始当天，但按 `DSSTDTC` 判断仍属于 `SCREENING` Epoch（随机发生在治疗元素开始之前）。
- 行 3：筛选 Epoch 完成，是 `DISPOSITION EVENT`，`DSSCAT = STUDY PARTICIPATION`，与“随机”这条里程碑不是同一类记录。
- 行 4：揭盲是 `OTHER EVENT`；`DSSCAT` 为空，因为它既不是研究参与处置，也不是某个研究治疗的处置。
- 行 5–6：治疗、随访分别完成，各自一条处置记录；DM 的 `RFPENDTC` 应取最后一条 `2024-06-10`。
- 本受试者没有死亡，所以没有 `DSDECOD = DEATH`；DM 的 `DTHDTC` 空、`DTHFL` 空。

如果同一个受试者因 AE 在治疗期退出，则治疗 Epoch 的记录会变成 `DSTERM = SEVERE NAUSEA`、`DSDECOD = ADVERSE EVENT`、`DSSTDTC = 退出决定日`，同时 AE 域有一条对应的恶心事件；两者可用 RELREC 关联。

**多 Epoch、多药研究怎么写**

假设一个研究有筛选、治疗 1、治疗 2、随访四个 Epoch，并且治疗 1 用 A 药、治疗 2 用 A+B 两药。一个完成全部阶段的受试者会有：

- 知情、随机两条里程碑；
- 筛选完成一条（`STUDY PARTICIPATION`）；
- 治疗 1 的 A 药完成一条、研究参与完成一条；
- 治疗 2 的 A 药完成一条、B 药完成一条、研究参与完成一条；
- 随访完成一条。

这样 `DSSCAT` 既区分了“研究参与”和“具体治疗”，也让每个 Epoch 的结束日期都能被找到。若研究只有一种药，可以用通用的 `DSSCAT = STUDY TREATMENT`，不必写药名；但一旦有两种以上研究药，就必须写具体药名，否则无法回答“哪个药停了、哪个药还在继续”。

**时间线案例：AE 导致停药但受试者继续随访**

受试者 6 月 1 日发生严重眩晕（`AESTDTC = 2024-06-01`），研究者 6 月 6 日决定停止研究治疗（DS 的 `DSSTDTC = 2024-06-06`、`DSDECOD = ADVERSE EVENT`、`DSSCAT = STUDY TREATMENT`），眩晕 6 月 8 日缓解（`AEENDTC = 2024-06-08`），受试者仍继续随访并在 7 月 1 日完成研究（最后一条 DS `DSSTDTC = 2024-07-01`、`DSDECOD = COMPLETED`）。这里三个日期各不相同且都合理：AE 开始日、停药决定日、AE 结束日。审阅者要能从 DS 看到“治疗停了但研究没退”，从 AE 看到事件时间线，从 DM 看到 `RFPENDTC = 2024-07-01` 而不是停药日。把停药日误当研究结束日，是 DS 与 DM 对不上的常见原因。

---

## 7. 常见错误与 Pinnacle 21 常报问题

1. **把 DS 做成一人一行**：只提交最终完成/退出状态，丢掉知情、随机、各 Epoch 的处置。DS 的粒度是“每个状态/里程碑一行”。
2. **`DSCAT` 为空**：Exp 变量缺失，审阅者无法判断 `DSDECOD` 该用哪个 codelist。P21 常见提示大意是“Exp 变量缺失”。
3. **`DSDECOD` 与 `DSCAT` 不匹配**：`DSCAT = PROTOCOL MILESTONE` 却填 `COMPLETED`，或 `DSCAT = DISPOSITION EVENT` 却填 `RANDOMIZED`。
4. **`DSSCAT` 缺失**：`DSCAT = DISPOSITION EVENT` 却没说明是研究参与还是研究治疗，导致“研究完成”与“某药完成”混在一起。
5. **`DSTERM` 为空**：Topic 缺失。即使 `DSDECOD` 有值，`DSTERM` 也必须填。
6. **`DSSTDTC` 为空或用了收集日期**：`DSSTDTC` 是 Exp，必须填事件发生日；把 `DSDTC` 复制成 `DSSTDTC` 会让时间线错位。
7. **`DSDY`/`DSSTDY` 出现 0 或差一天**：`DSSTDTC = RFSTDTC` 应为 1；P21 常见提示大意是“--DY 与日期不一致”。
8. **自造 `DSENDTC`**：DS 没有结束日期；处置是时间点。加了 `DSENDTC` 会被 P21 报“变量不在标准中”。
9. **死亡记录与 DM 不一致**：DS 有 `DEATH`，但 DM 的 `DTHFL` 不是 `Y` 或 `DTHDTC` 为空/日期不同；或 AE 的 `AESDTH` 不是 `Y`。
10. **知情日期与 DM 不一致**：DS 第一条知情是 `2024-02-20`，DM 的 `RFICDTC` 却是 `2024-02-21`。P21 常见提示大意是“日期与 DM 不一致”。
11. **最终处置与 `RFPENDTC` 不一致**：DS 最后一条完成/退出日期与 DM 的 `RFPENDTC` 不同。
12. **筛选失败没有 DS 记录**：只有 DM 的 `ARMNRS = SCREEN FAILURE`，却没有 DS 的筛选期未完成记录，无法解释筛败原因。
13. **多个退出原因塞进一行**：`DSTERM = SEVERE NAUSEA; SUBJECT REFUSED`。应选主要原因，其余放 SUPPDS。
14. **把方案偏离写进 DS**：`DSDECOD = PROTOCOL DEVIATION` 或把偏离描述当处置。偏离本身进 DV；DS 只记录偏离导致的退出/停药。
15. **把 AE 结局写进 DS**：`DSDECOD = RECOVERED` 之类。AE 的结局在 `AEOUT`，DS 不记录事件结局。
16. **`EPOCH` 用错**：随机记录填了 `TREATMENT`，或治疗完成填了 `SCREENING`。`EPOCH` 必须按 `DSSTDTC` 对应 TA 的定义。
17. **多药研究只用 `STUDY TREATMENT`**：有两种以上研究药时，`DSSCAT` 应写具体药名，否则无法区分哪个药停了。
18. **`OTHER EVENT` 滥用**：把 AE、方案偏离、医疗接触都塞进 `OTHER EVENT`。`OTHER EVENT` 只放不属于其他域、也非方案要求的重要事件（如揭盲）。
19. **按 3.3 的 Core 写 `DSDY`/`DSSTDY`**：v3.3 中 `DSDY` 是 Exp、`DSSTDY` 是 Perm，v3.4 已对调为 `DSDY = Perm`、`DSSTDY = Exp`；沿用 3.3 的 Core 会让校验与 define 和 IG v3.4 不一致。

**DS 自查清单**：

1. 每个受试者是否至少有一条知情里程碑？筛败者是否有筛选期未完成记录？
2. `DSCAT` 是否每条都有值？`DSDECOD` 是否与 `DSCAT` 使用的 codelist 匹配？
3. `DSCAT = DISPOSITION EVENT` 的记录是否都有 `DSSCAT`？研究参与和治疗处置是否区分？
4. `DSSTDTC` 是否每条都有值？是否误用了 `DSDTC`？
5. 是否有多条 `DEATH`、`COMPLETED` 逻辑冲突的记录？
6. 最终处置日期是否与 DM 的 `RFPENDTC` 一致？死亡日期是否与 DM、AE 一致？
7. 多药研究是否用具体药名而不是笼统的 `STUDY TREATMENT`？
8. 是否自造了 `DSENDTC`、`DSSEV` 等非标准变量？

这张清单建议在每次数据传输前跑一遍。它覆盖的不是所有 P21 规则，而是“审阅者打开 DS 最先看的东西”：这个人有没有知情、有没有随机、最后是完成还是退出、死亡日期对不对。先把这条主线走通，再去看细枝末节的 CT 和格式问题。

**DS 不是暴露记录**：受试者每天吃了多少药、从哪天吃到哪天，属于 [[EX_暴露]]；DS 只记录“治疗开始/完成/停止”这一状态变化。把每日给药写进 DS，或把 EX 的末次给药日直接当 DS 的治疗完成日，都会让两个域重复且难以对账。正确做法是：EX 提供实际给药区间，DS 提供处置结论，两者通过定义好的规则对齐；如果治疗期结束日按“末次给药后 28 天”定义，应在 define 中写清，不能直接从 EX 复制。

**里程碑收集到什么程度，要在方案里定**：IG 允许申办方选择提交哪些里程碑，但不是“想报就报、不想报就不报”。常见的必报项包括知情同意、随机、研究完成/退出、死亡；有的研究还报筛选完成、治疗完成、随访完成、揭盲。判断标准是：这个里程碑是否被监管审阅用来核对入组、暴露、随访或安全性。若某个里程碑在 CRF 上收集了却没有提交，cSDRG 应说明原因；若方案没有收集，却为了“好看”补一条 DS，则会造成数据来源无法追溯。最稳妥的做法是在方案和 CRF 设计阶段就把里程碑清单定下来，并让它与 DM 的参考日期、SE 的元素、SV 的访视一一对应。这样到了锁库阶段，DS 不需要靠“补记录”来对账，审阅者也能沿着同一条时间线读懂每个受试者的研究历程。

---

## 8. v3.4 与 v3.3 差异（对照）

**v3.4 基线**：DS 在 SDTMIG v3.4（对应 SDTM v2.0）中仍是“每个处置状态或方案里程碑一行”，结构为“One record per disposition status or protocol milestone per subject”，Key 为 `STUDYID, USUBJID, DSDECOD, DSSTDTC`，共 **16 个变量**；`DSCAT` 三分法、`DSDECOD` 的双 codelist、`DSSTDTC` 时间点语义不变。

| 变化 | v3.3 | v3.4 | 影响 |
|---|---|---|---|
| 新增变量 | — | — | 无 |
| 删除变量 | — | — | 无 |
| 角色/Core | `DSDY` = Exp；`DSSTDY` = Perm | `DSDY` = Perm；`DSSTDY` = Exp | Core 对调：收集日研究日降为 `Perm`，处置发生日研究日升为 `Exp` |
| 结构/CT | 状态/里程碑一行 | 状态/里程碑一行 | 结构不变；CT 版本随 v3.4 更新 |

**从 3.3 升级到 3.4 的动作**：按 v3.4 把 `DSDY` 的 Core 改为 `Perm`、`DSSTDY` 改为 `Exp`（若数据中 `DSSTDY` 有缺失，应补齐处置发生日）；define 声明 SDTMIG 3.4 / SDTM 2.0，复核 `(DSCAT)`、`(NCOMPLT)`、`(PROTMLST)`、`(EPOCH)` 的 Submission Value；死亡/知情里程碑继续与 DM 的 v3.4 参考期变量（`RFICDTC`、`RFPENDTC`、`DTHDTC`、`DTHFL`）对齐。全项目级差异见 [[10_版本差异_v3.3与v3.4]]。

---

## 相关笔记

- [[00_SDTM教程总索引]]
- [[03_域的分类与数据集结构]]
- [[04_变量角色与Core属性]]
- [[05_变量命名与派生规则]]
- [[06_日期时间与ISO8601]]
- [[07_受控术语与编码]]
- [[DM_人口学]]
- [[AE_不良事件]]
- [[DV_方案偏离]]
- [[IE_未满足入排标准]]
- [[SE_受试者元素]]
- [[EX_暴露]]
- [[DD_死亡详情]]
- [[SUPP_补充限定]]
- [[RELREC_记录关系]]
- [[09_DefineXML与Pinnacle21]]
- [[10_版本差异_v3.3与v3.4]]
