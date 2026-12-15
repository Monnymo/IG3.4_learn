---
title: DA 药物计数（Drug Accountability）
tags:
  - SDTM
  - SDTMIG34
  - 发现类
  - DA
category: 发现类域
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
related:
  - "[[00_SDTM教程总索引]]"
  - "[[EX_暴露]]"
  - "[[CM_合并用药]]"
  - "[[DM_人口学]]"
  - "[[SUPP_补充限定]]"
created: 2026-12-06
---

# DA 药物计数（Drug Accountability）

> 一句话：DA 是研究药物的“收发账本”——收到了多少、发给受试者多少、退回来多少、包装/容器对不对得上；它回答的是“药去哪了”，而不是“受试者实际吃进去多少”。
>
> 读者定位：零基础。读完能看懂 DA 的 spec，知道一条记录代表“某次对某种药的某项计数”，能区分 DA 与 EX、能判断哪些信息该进 DA、哪些该进 SUPPDA。
>
> 版本：SDTMIG v3.4（对应 SDTM v2.0）为基准；v3.3 仅作对照，差异见第 8 节。

分类：发现类域 ｜ 总索引：[[00_SDTM教程总索引]] ｜ 相关：[[EX_暴露]]、[[CM_合并用药]]、[[DM_人口学]]、[[SUPP_补充限定]]、[[DV_方案偏离]]

---

## 1. 用途与适用场景

DA（Drug Accountability）属于 **Findings（发现类）** 域，原文对它的定义很直白：记录研究药物的计数情况，包括 **receipt（接收）、dispensing（发放）、return（回收）、packaging（包装）** 等信息。也就是说，凡是“药从库房到受试者、再从受试者回到库房”这条链上的数量核对，都归 DA。

DA 通常回答下面几类问题：

1. **发放了多少**：某次访视发给受试者几片、几瓶、几支、几个容器。
2. **回收了多少**：受试者把未用的药带回来多少，空包装退回多少。
3. **收到/库存多少**：中心药房收到多少、批号/标签号是什么（很多项目把这部分放在中心层面，不一定按受试者提交）。
4. **包装/容器是否一致**：有的研究不数药片，只核对“发出去的容器编号是否与随机分配一致”，这时 DA 记录的是容器数而不是药片数。
5. **依从性的原始依据**：依从性（compliance）本身通常在 ADaM 里计算，但计算所需的“发放量、回收量”原始数据在 DA。

**什么时候用 DA：**

- 研究药物、救援药物（rescue medication）、导入期药物（run-in medication）需要做发放/回收登记时；
- 口服药按片计数、注射剂按支计数、吸入剂按装置计数、外用制剂按管计数；
- 只核对容器/包装数量、不核对内容物时（原文第二个 Example 就是这种场景）；
- 需要记录标签号、容器号、药盒号等追溯信息时（用 `DAREFID`、`DASPID`）。

**什么时候不用 DA：**

- **受试者实际接受了多少药、什么时间接受** → 进 [[EX_暴露]]。DA 是“账”，EX 是“实际给药事件”，两者不能互相替代。
- **合并用药/既往用药的名称、剂量、起止时间** → 进 [[CM_合并用药]]。救援药如果既做了计数又被作为合并用药记录，计数进 DA、用药事实进 CM/EC，两者用同一套药名口径对齐。
- **方案偏离**（比如受试者漏服、依从性低于阈值） → 进 [[DV_方案偏离]]，不要在 DA 里写一段“依从性差”的评论。
- **药物浓度、药代参数** → 分别进 [[PC_药代动力学浓度]]、[[PP_药代动力学参数]]，与 DA 无关。
- **非标准的补充说明**（比如“药片受潮”“包装破损但数量正确”） → 优先考虑 [[SUPP_补充限定]]（SUPPDA），而不是擅自加列。

> **零基础提示：DA 的“D”不是 Date，是 Drug。**
> 初学者常把 DA 当成“日期域”。其实 DA = **Drug Accountability**，主题是“药物计数”。它的核心变量是 `DATESTCD`/`DATEST`（计数的项目，如发放量、回收量）和 `DAORRES`（计数值），而不是日期。日期只是 `DADTC`，是 Timing 变量。

DA 的“一行”到底代表什么？原文的结构描述是：**One record per drug accountability finding per subject**——每个受试者的每一条“计数发现”一行。落到操作上，通常可以理解为“**某受试者 × 某种药物 × 某个容器/包装 × 某个计数项目 × 某个时间点**”一行。同一盒药在访视 1 记“发放量”、访视 2 记“回收量”，就是两行。

---

## 2. 数据集结构

| 项目 | 内容 |
|---|---|
| 所属类别 | Findings（发现类） |
| 数据集文件 | `da.xpt` |
| 数据集 Label | Drug Accountability |
| 结构（one record per …） | One record per drug accountability finding per subject（每个受试者的每条药物计数发现一行） |
| Key | `STUDYID, USUBJID, DATESTCD, DADTC`（v3.4 `structures.txt`）；业务上常按 `USUBJID + DACAT + DASCAT + DATESTCD + DADTC` 理解唯一性 |
| 是否有 `--SEQ` | **有**，即 `DASEQ`，Req |
| 典型记录量级 | 每个受试者、每种药、每个访视约 1–3 行；一个 300 人、5 个访视、2 种药的研究，常见量级在几千行 |
| 排序 | 常按 `USUBJID, DADTC, DASEQ`，或按 `USUBJID, VISITNUM, DASEQ` |
| 变量前缀 | `DA` |

**一句话判断“什么进 DA、什么不进”**：只要是**对药物/包装数量的核对结果**（发了多少、退了多少、收到多少、容器对不对），就进 DA；只要是**药进入人体的实际事件**（剂量、给药途径、给药时间），就进 EX；只要是**用药的医学事实**（为什么吃、吃了什么合并药），就进 CM。

DA 虽然是发现类，但它和 LB 那种“每个实验室指标一行”的密集数据不同：DA 的记录量取决于“药物种类 × 容器数量 × 计数项目 × 访视次数”，项目设计差异很大。原文特别说明，`DAREFID` 和 `DASPID` 都可以用来装标签信息，说明 DA 很强调“可追溯”。

---

## 3. 变量逐个说明

下面按 v3.4 规范表顺序列出 **全部 27 个变量**，`Perm` 变量一个不省。分组只是为了便于阅读，变量顺序与源表一致。v3.4 相对 v3.3 新增 `DALNKID`、`DALNKGRP` 两个链接变量。

### 3.1 标识类（Identifier）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| STUDYID | Study Identifier | Char | Identifier | Req | 研究编号 | 全研究统一的研究标识，所有域必须一致 |
| DOMAIN | Domain Abbreviation | Char | Identifier | Req | 固定值 `DA` | 本域缩写 |
| USUBJID | Unique Subject Identifier | Char | Identifier | Req | 全研究唯一 | 跨研究/申请唯一标识受试者；必须能在 DM 中找到 |
| DASEQ | Sequence Number | Num | Identifier | Req | 任意有效整数 | 域内序号，保证同一受试者记录唯一；通常按时间/访视顺序编号 |
| DAGRPID | Group ID | Char | Identifier | Perm | 自由文本/编号 | 把同一受试者的一组相关记录绑在一起，比如“同一盒药的一次发放+回收” |
| DAREFID | Reference ID | Char | Identifier | Perm | 内部或外部标识 | 标签号、药盒号等可追溯标识；原文说明它和 `DASPID` 都可承载标签信息 |
| DASPID | Sponsor-Defined Identifier | Char | Identifier | Perm | 申办方自定义 | CRF 行号、容器识别号、药盒编号等；原文 Example 2 用它记录“发放的容器编号” |
| DALNKID | Link ID | Char | Identifier | Perm | 自由文本/编号 | **跨域记录级链接 ID**：把本条 DA 记录与对应的 [[EX_暴露]] 或 [[EC_按收集方式记录的暴露]] 记录串起来；关联双方的 `--LNKID` 取值必须相同 |
| DALNKGRP | Link Group ID | Char | Identifier | Perm | 自由文本/编号 | **跨域链接组 ID**：用于“一组 DA 记录 ↔ 一组 EX/EC 记录”的多对多关系（如一次发放对应一个给药区间）；组内共享同一值 |

### 3.2 主题与同义限定（Topic / Synonym Qualifier）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| DATESTCD | Short Name of Accountability Assessment | Char | Topic | Req | `(DATESTCD)` | 计数项目的短名，≤8 字符、不能以数字开头；如 `DISPAMT`（发放量）、`RETAMT`（回收量） |
| DATEST | Name of Accountability Assessment | Char | Synonym Qualifier | Req | `(DATEST)` | 计数项目的可读名称，≤40 字符；如 `Dispensed Amount`、`Returned Amount`，须与 `DATESTCD` 一一对应 |

### 3.3 分组限定（Grouping Qualifier）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| DACAT | Category | Char | Grouping Qualifier | Perm | `*`，可受 CT 约束 | 区分药物类型；原文例子 `STUDY MEDICATION`、`RESCUE MEDICATION`，也可用于 `RUN-IN MEDICATION` |
| DASCAT | Subcategory | Char | Grouping Qualifier | Perm | `*` | 在 `DACAT` 下再细分，如 `Bottle A`、`Bottle B`、`Drug A`、`Drug B` |

### 3.4 结果类（Result Qualifier / Variable Qualifier）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| DAORRES | Result or Finding in Original Units | Char | Result Qualifier | Exp | 原始结果，字符型 | 按收集到的原样记录计数值，如 `30`、`5`、`0`；即使看起来是数字也要存成字符 |
| DAORRESU | Original Units | Char | Variable Qualifier | Perm | `(UNIT)` | `DAORRES` 的单位，如 `TABLET`、`CONTAINER` |
| DASTRESC | Result or Finding in Standard Format | Char | Result Qualifier | Exp | 标准格式字符结果 | 由 `DAORRES` 复制或换算来的标准结果；字符型统一存放 |
| DASTRESN | Numeric Result/Finding in Standard Units | Num | Result Qualifier | Perm | 数值 | 当标准结果是数值时，从 `DASTRESC` 转成数值存放；无数值结果时为空 |
| DASTRESU | Standard Units | Char | Variable Qualifier | Perm | `(UNIT)` | `DASTRESC`/`DASTRESN` 的标准单位 |

### 3.5 记录限定（Record Qualifier）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| DASTAT | Completion Status | Char | Record Qualifier | Perm | `(ND)`：`NOT DONE` 或空 | 表示“这次计数没做”；有结果时必须为空 |
| DAREASND | Reason Not Done | Char | Record Qualifier | Perm | 自由文本 | 与 `DASTAT = NOT DONE` 配套，说明为什么没做（如 `SUBJECT DID NOT RETURN DRUG`） |

### 3.6 时间类（Timing）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| VISITNUM | Visit Number | Num | Timing | Exp | 访视编号 | 临床访视的数值编号，用于排序 |
| VISIT | Visit Name | Char | Timing | Perm | 访视名称 | 方案定义的访视名，如 `WEEK 4` |
| VISITDY | Planned Study Day of Visit | Num | Timing | Perm | 计划研究日 | 以 DM 的 `RFSTDTC` 为基准的计划访视日 |
| TAETORD | Planned Order of Element within Arm | Num | Timing | Perm | 整数 | 该评估所在元素在臂内的计划顺序 |
| EPOCH | Epoch | Char | Timing | Perm | `(EPOCH)` | 观察所属的研究阶段，如 `TREATMENT`、`FOLLOW-UP` |
| DADTC | Date/Time of Collection | Char | Timing | Exp | ISO 8601 | 药物计数评估的日期/时间 |
| DADY | Study Day of Visit/Collection/Exam | Num | Timing | Perm | 整数，无 0 | 相对 `RFSTDTC` 的研究日 |

### 3.7 易混变量补充说明

- **`DATESTCD` vs `DATEST`**：这是“短名/长名”一对，必须来自受控术语 `(DATESTCD)` / `(DATEST)`，并且一一对应。`DATESTCD` 是给程序做列名/筛选用的，`DATEST` 是给人读的。不能自己造一个 `DATESTCD` 却配一个对不上的 `DATEST`。
- **`DAORRES` vs `DASTRESC` vs `DASTRESN`**：`DAORRES` 是“原样收集”，`DASTRESC` 是“标准格式的字符结果”，`DASTRESN` 是“标准格式的数值结果”。对 DA 这种计数值，三者往往数值相同（如 30/30/30），但职责不同：不能只填 `DAORRES` 而空着 `DASTRESC`（`DASTRESC` 是 Exp）；也不能把字符结果硬塞进 `DASTRESN`。
- **`DAORRESU` vs `DASTRESU`**：原单位 vs 标准单位。DA 通常不需要换算（片就是片），但一旦换算，必须两边都写清楚。
- **`DACAT` vs `DASCAT`**：`DACAT` 是“哪一类药”（研究药/救援药/导入药），`DASCAT` 是“这一类里的哪个具体包装/药物”（Bottle A/Bottle B）。原文 Assumption 明确说，区分研究药、救援药、导入药的方式之一就是用 `DACAT`。
- **`DAREFID` vs `DASPID`**：两者都可用于标签/识别信息，原文特意说明二者都保留。项目里常见约定是：`DAREFID` 放标签号/外部参考号，`DASPID` 放 CRF 行号或容器号；关键是**全项目口径统一**，不要一会儿放这、一会儿放那。
- **`DALNKID` vs `DALNKGRP` vs `DAGRPID`**：`DALNKID`/`DALNKGRP` 是**跨域**链接（DA ↔ EX/EC），取值在关联双方必须一致；`DAGRPID` 只在 DA 内部编组（如把同一盒药的发放与回收串起来），不能当跨域链接用。
- **`DALNKID` 与 `DALNKGRP` 怎么选**：一条 DA 记录只对应一条给药记录时用 `DALNKID`（一对一）；一次发放对应多条给药记录、或一组 DA 与一组 EX/EC 相互对应时用 `DALNKGRP`（组对组）。
- **`DAGRPID`**：不是“分组随机号”，而是“把一组相关记录串起来”的组 ID。比如同一盒药的发放与回收可以共用一个 `DAGRPID`，便于审阅者看出它们是一对。
- **`DASTAT` vs `DAREASND`**：`DASTAT` 只能是 `NOT DONE` 或空；`DAREASND` 只在 `NOT DONE` 时填。二者不能反过来。
- **`DADTC` vs `DADY`**：`DADTC` 是真实日期，`DADY` 是相对研究参考起点的研究日；`DADY` 依赖 DM 的 `RFSTDTC`，`RFSTDTC` 缺失时无法计算。

> **零基础提示：为什么 DA 的结果也要分“原值/标准值/数值”三件套？**
> 这是所有 Findings 域的统一套路。哪怕 DA 的“30 片”看起来简单，CDISC 仍要求：`DAORRES` 存原始收集值（字符），`DASTRESC` 存标准格式（字符），`DASTRESN` 存数值（Num）。这样跨研究、跨单位、跨语言的汇总才不会乱。LB 是这套“三件套”的最典型范本，可对照 [[LB_实验室检查]] 一起看。

---

## 4. 关键派生规则

1. **记录何时创建**：只要发生了“接收、发放、回收、包装核对”中的任一计数动作，就应建 DA 记录。一次发放动作如果涉及两种药或两个容器，应拆成多行；不要把所有药塞进一行。原文的结构是“每条计数发现一行”，不是“每次访视一行”。
2. **`DATESTCD`/`DATEST` 的确定**：必须取自 `(DATESTCD)`/`(DATEST)` 受控术语。常见取值是 `DISPAMT`/`Dispensed Amount`（发放量）与 `RETAMT`/`Returned Amount`（回收量）。原文 Notes 举例用的正是 `DISPAMT`、`RETAMT`；要注意原文第一个 Example 里出现了 `DISAMT`，而第二个 Example 用的是 `DISPAMT`——这属于示例中的不一致，实际项目应**以当前 CT 的 Submission Value 为准**，并在 define 中统一。
3. **`DAORRES` 的填写**：按 CRF/药房记录原样填写，保留字符型。计数为 0 时也要写 `0`，不能空着——`0` 是有效结果（例如“回收 0 片”），空值代表“没收集/没做”，两者含义完全不同。
4. **`DASTRESC`/`DASTRESN` 的派生**：`DASTRESC` 通常直接复制 `DAORRES`（DA 很少有单位换算）；当且仅当结果是纯数值时，才把同一个值写进 `DASTRESN`。若结果是文字（如 `NOT RETURNED`），只填 `DASTRESC`，`DASTRESN` 留空。
5. **`DAORRESU`/`DASTRESU` 的选择**：单位必须来自 `(UNIT)` 受控术语，常用 `TABLET`（片）、`CONTAINER`（容器）、`CAPSULE`（胶囊）、`VIAL`（瓶）等。大小写和单复数要统一，不能一会儿 `tablet`、一会儿 `TABLETS`。原文 Example 2 用 `CONTAINER` 表示“按容器计数”。
6. **`DACAT`/`DASCAT` 的分层**：用 `DACAT` 区分研究药、救援药、导入药；用 `DASCAT` 区分具体包装或具体药物（如 `Bottle A`、`Drug B`）。原文 Assumption 明确把 `DACAT` 列为区分不同用药类型的推荐手段。
7. **`DAREFID`/`DASPID` 的追溯**：标签号、药盒号、容器号等要能回溯到药房记录。原文 Example 1 用 `DAREFID`（如 `XBYCC-E990A`）和 `DASPID`（如 `A375827`）分别记录标签与包装识别号；Example 2 用 `DASPID` 记录发放容器的识别号。项目应事先约定两列各自装什么。
8. **`DAGRPID` 的使用**：当需要把“同一盒药的发放记录”和“回收记录”显式关联时，给它们相同的 `DAGRPID`。它不是必填，但一旦使用，就要保证组内记录确实相关。
9. **`DASTAT = NOT DONE` 的处理**：如果计划做计数但实际没做（受试者没把药带回来、药房未盘点），建一条 `DASTAT = NOT DONE` 的记录，`DAREASND` 写原因，`DAORRES`/`DASTRESC`/`DASTRESN` 留空。不要“因为没数据就不建记录”，否则审阅者无法区分“没做”和“数据丢失”。
10. **`DADTC` 的格式**：必须 ISO 8601（`2024-03-01` 或 `2024-03-01T09:30`）。部分日期（只知道年月）按 ISO 8601 规则提交（如 `2024-03`），不要补成当月 1 日。
11. **`DADY` 的计算**：`DADY = DADTC - RFSTDTC`，规则是“给药前为负、给药当天及之后为正、**没有 0**”。例如 `RFSTDTC = 2024-03-01`，`DADTC = 2024-03-01` → `DADY = 1`；`DADTC = 2024-02-28` → `DADY = -2`。`DADTC` 或 `RFSTDTC` 不完整时不计算。
12. **`VISITNUM`/`VISIT`/`VISITDY` 的来源**：应与 [[SV_受试者访视]] / [[TV_试验访视]] 的计划访视一致，不要自造访视名。`VISITDY` 是计划日，`DADY` 是实际日，两者不要混。
13. **与 EX 的勾稽**：DA 的“发放量 - 回收量”是依从性计算的原料，但 **DA 不直接存依从性百分比**；若要把依从性作为分析结果，放到 ADaM。若项目确实要在 SDTM 里提交派生计数，应使用合适的 `DATESTCD` 并在 define 中说明派生逻辑，不能随便造值。
14. **`DASEQ` 的唯一性**：同一 `USUBJID` 内 `DASEQ` 不得重复。编号顺序建议与 `DADTC`、`VISITNUM`、`DATESTCD` 的阅读顺序一致，便于审阅。
15. **`DALNKID`/`DALNKGRP` 的跨域链接**：当需要把某条 DA 记录（如一次发放）与某条 EX/EC 记录显式对应时，用 `DALNKID`；一组对一组时用 `DALNKGRP`。关联双方的取值必须一致、同一受试者内不得复用，并在 define 中说明链接语义；能靠 `USUBJID + 时间 + 药物` 唯一对应时可不填。
16. **`DALNKID`/`DALNKGRP` 不要与 `DAREFID` 混用**：`DAREFID` 是标签/包装的可追溯号，`DALNKID`/`DALNKGRP` 是记录间链接键；把容器号写进 `DALNKID` 会破坏与 EX/EC 的对应关系。

---

## 5. 与其他域的关系

- **与 [[DM_人口学]]**：`USUBJID` 必须在 DM 中存在；`DADY` 依赖 DM 的 `RFSTDTC`；`ARMCD`/`ACTARMCD` 可用于核对“发放的药是否与分配臂一致”。
- **与 [[EX_暴露]]**：这是 DA 最重要的邻居。DA 记录“发放/回收了多少”，EX 记录“实际接受了多少、什么时间、什么途径”。二者不能互相替代：只有 DA 没有 EX，说明不了暴露；只有 EX 没有 DA，说明不了药物去向。做依从性分析时，通常用 DA 的发放量与回收量对照 EX 的计划暴露量。需要精确到“哪次发药对应哪次给药”时，用 `DALNKID`（一对一）或 `DALNKGRP`（组对组）把两边串起来。
- **与 [[CM_合并用药]]**：救援药物既可能有 DA 计数，也可能作为合并用药记录在 CM。DA 记录“领了多少、退了多少”，CM 记录“因何使用、剂量、起止”。两者用药物名称/代码对齐，不要在一处写数量、另一处写医学描述却互不关联。
- **与 [[EC_按收集方式记录的暴露]]**：如果研究按“收集方式”记录实际给药（如受试者日记），实际给药事实进 EC；DA 仍只做计数。DA 与 EC 的一对多关系同样用 `DALNKGRP` 表达。
- **与 [[DV_方案偏离]]**：依从性不达标、药物未按要求返还等，若构成方案偏离，应在 DV 中记录偏离事实；DA 只提供数量证据，不承担“判定偏离”的职责。
- **与 [[PR_操作与程序]]**：药房盘点、销毁、包装等操作若作为程序记录，可在 PR；DA 侧重数量结果。两者边界按项目 SOP 约定。
- **与 [[SUPP_补充限定]]（SUPPDA）**：非标准信息（如包装破损描述、温度偏差说明、额外计数口径）放 SUPPDA，不要给 DA 擅自加列。DA 的 Assumption 明确列出了“一般不会使用”的限定变量，包括 `--METHOD`、`--BLFL`、`--FAST`、`--LOINC`、`--SPEC` 等。
- **与 [[RELREC_记录关系]]**：当 DA 与 EX、CM 之间是“多对多”或需要记录组级别的关系时，用 RELREC；简单的一对一/组对组对应优先用 `DALNKID`/`DALNKGRP`，不必再建 RELREC。

---

## 6. 完整示例记录

下面演示受试者 `ABC-001-001` 在一个研究药（两瓶）和一个救援药上的计数：访视 1 发放、访视 2 回收。假设 `RFSTDTC = 2024-03-01`，因此 3 月 1 日 `DADY = 1`，3 月 15 日 `DADY = 15`。

| STUDYID | DOMAIN | USUBJID | DASEQ | DAGRPID | DAREFID | DASPID | DALNKID | DALNKGRP | DATESTCD | DATEST | DACAT | DASCAT | DAORRES | DAORRESU | DASTRESC | DASTRESN | DASTRESU | DADTC | DADY | VISITNUM | VISIT |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| ABC-001 | DA | ABC-001-001 | 1 | GRP-A | LBL-2024-001 | A375827 | EX-0001 | PERIOD-1 | DISPAMT | Dispensed Amount | STUDY MEDICATION | Bottle A | 30 | TABLET | 30 | 30 | TABLET | 2024-03-01 | 1 | 1 | BASELINE |
| ABC-001 | DA | ABC-001-001 | 2 | GRP-A | LBL-2024-001 | A375827 | | PERIOD-1 | RETAMT | Returned Amount | STUDY MEDICATION | Bottle A | 5 | TABLET | 5 | 5 | TABLET | 2024-03-15 | 15 | 2 | WEEK 2 |
| ABC-001 | DA | ABC-001-001 | 3 | GRP-B | LBL-2024-002 | A227588 | EX-0002 | PERIOD-1 | DISPAMT | Dispensed Amount | STUDY MEDICATION | Bottle B | 15 | TABLET | 15 | 15 | TABLET | 2024-03-01 | 1 | 1 | BASELINE |
| ABC-001 | DA | ABC-001-001 | 4 | GRP-B | LBL-2024-002 | A227588 | | PERIOD-1 | RETAMT | Returned Amount | STUDY MEDICATION | Bottle B | 0 | TABLET | 0 | 0 | TABLET | 2024-03-15 | 15 | 2 | WEEK 2 |
| ABC-001 | DA | ABC-001-001 | 5 | GRP-C | | A990011 | EX-0003 | PERIOD-1 | DISPAMT | Dispensed Amount | RESCUE MEDICATION | Rescue Pack | 10 | TABLET | 10 | 10 | TABLET | 2024-03-01 | 1 | 1 | BASELINE |

**这个例子在演示什么**：

- 行 1–2：同一瓶药（Bottle A，共用 `DAGRPID = GRP-A`）在访视 1 发放 30 片、访视 2 回收 5 片，`DASEQ` 按时间递增。
- 行 3–4：第二瓶（Bottle B）发放 15 片、回收 0 片。注意 `DAORRES = 0` 是有效值，不能留空。
- 行 5：救援药物用 `DACAT = RESCUE MEDICATION` 与研究药区分；`DAREFID` 为空也可以，因为该包装没有标签号，但 `DASPID` 记录了容器识别号。
- `DALNKID` 把发放记录指向对应的 EX 给药记录（`EX-0001`/`EX-0002`/`EX-0003`）；回收记录没有单条 EX 对应，只填 `DALNKGRP = PERIOD-1`，用组的方式挂到同一给药期。
- `DALNKGRP = PERIOD-1` 不代表与 `DAGRPID` 等价：前者是跨域链接，后者只在 DA 内编组（GRP-A/B/C）。
- 全部记录的 `DASTRESC` 与 `DAORRES` 相同、`DASTRESN` 为数值副本，体现“结果三件套”的标准做法；单位统一用 `TABLET`。
- `DADY` 由 `DADTC` 相对 `RFSTDTC = 2024-03-01` 计算，3 月 1 日为第 1 天，3 月 15 日为第 15 天。

---

## 7. 常见错误与 Pinnacle 21 常报问题

1. **`DATESTCD` 不在受控术语里 / 超过 8 字符**：自己造了 `DISPENSED`、`RETURN` 之类。P21 常见提示大意是“值不在 codelist DATESTCD 中”。应使用 `DISPAMT`、`RETAMT` 等标准 Submission Value。
2. **同一项目里 `DISAMT` 与 `DISPAMT` 混用**：原文两个 Example 自身就出现了这种不一致。项目必须锁定一个 CT 值，否则同一含义出现两种代码，汇总时会被拆成两个“检验项目”。
3. **`DATESTCD` 与 `DATEST` 对不上**：例如 `DATESTCD = DISPAMT` 却配 `DATEST = Returned Amount`。这一对必须一一对应。
4. **`DAORRES` 存成数值型**：`DAORRES` 是 Char，即使内容是数字也要按字符提交；若直接把数值写进字符变量，长度/前导零可能丢失。反过来，把文字结果硬塞进 `DASTRESN` 也是错的。
5. **`DASTRESC` 为空但 `DAORRES` 有值**：`DASTRESC` 是 Exp，必须有值；常见于只映射了原值、忘了复制标准值。
6. **单位不在 `(UNIT)` 或大小写混乱**：`tablet`、`TABLETS`、`片` 混用。应统一为 CT 的 Submission Value（如 `TABLET`）。
7. **`DASTAT = NOT DONE` 却有 `DAORRES` 值**：两者互斥。有结果就不能标 `NOT DONE`；标了 `NOT DONE` 就必须把结果类变量清空。
8. **`DAREASND` 单独出现**：没有 `DASTAT = NOT DONE` 却填了原因。`DAREASND` 只能与 `NOT DONE` 配套。
9. **`DADY` 算成 0 或差一天**：`DADTC = RFSTDTC` 时应为 1。P21 常见提示大意是“--DY 不应为 0”或“--DY 计算不一致”。
10. **`DADTC` 非 ISO 8601**：写成 `2024/03/01`、`01-MAR-2024`，或把只有年月的日期补成 `2024-03-01`。
11. **`DASEQ` 重复**：同一 `USUBJID` 内两条记录用了同一个 `DASEQ`。P21 常见提示大意是“--SEQ 在受试者内不唯一”。
12. **`USUBJID` 不在 DM 中**：DA 出现 DM 没有的受试者（常见于测试数据或漏交筛败者）。P21 常见提示大意是“USUBJID 不在 DM 中”。
13. **混淆 DA 与 EX**：把“实际每次给药剂量”写进 DA，或把“发放/回收数量”写进 EX。两者主题不同，不能互相顶替。
14. **`DACAT`/`DASCAT` 用反**：把具体瓶号放进 `DACAT`，把“研究药/救援药”放进 `DASCAT`。层级要与原文示例一致。
15. **擅自增加变量**：给 DA 加了 `DAMETHOD`、`DASPEC` 等原文明确说“一般不用”的限定变量。非标信息应进 SUPPDA。
16. **仍按 v3.3 的 25 变量旧表提交**：漏建 v3.4 新增的 `DALNKID`/`DALNKGRP`，define 与 IG 变量清单不一致。
17. **用 `DAGRPID` 做跨域链接**：`DAGRPID` 只在本域内编组；要与 EX/EC 对应必须用 `DALNKID`/`DALNKGRP`。
18. **`DALNKID` 在关联双方不一致**：DA 填 `EX-0001`、EX 侧却填别的值（或为空），链接失效；两边的 `--LNKID` 必须逐字相同。

---

## 8. v3.4 与 v3.3 差异（对照）

**v3.4 基线**：本域在 SDTMIG v3.4（对应 SDTM v2.0）中为 Findings 域，结构为 “One record per drug accountability finding per subject”，共 **27 个变量**；Key 为 `STUDYID, USUBJID, DATESTCD, DADTC`。

| 变化 | v3.3 | v3.4 | 影响 |
|---|---|---|---|
| 新增变量 | — | `DALNKID`（Identifier，Perm） | 可与 EX/EC 做一对一记录级链接 |
| 新增变量 | — | `DALNKGRP`（Identifier，Perm） | 可与 EX/EC 做组对组链接 |
| 变量数 | 25 | 27 | 变量表 +2 |
| 结构/Key | 结构不变 | 结构不变；Key 按 v3.4 为 `STUDYID, USUBJID, DATESTCD, DADTC` | 第 2 节已对齐 |
| Core/Role | — | 无变化 | 原有变量 Core 不变 |
| CT | 旧版 | 更新 | `(DATESTCD)`/`(DATEST)`、`(UNIT)` 按 v3.4 CT 复核 |

**从 v3.3 升级到 v3.4 的动作**：在标识类补 `DALNKID`/`DALNKGRP` 两列，明确它们与 EX/EC 的链接语义并写入 define；Key 改为 `STUDYID, USUBJID, DATESTCD, DADTC`；复核 `DATESTCD`/`DATEST` 与 `(UNIT)` 的 CT 版本；其余结构不变。

---

## 相关笔记

- [[00_SDTM教程总索引]]
- [[03_域的分类与数据集结构]]
- [[04_变量角色与Core属性]]
- [[05_变量命名与派生规则]]
- [[06_日期时间与ISO8601]]
- [[07_受控术语与编码]]
- [[EX_暴露]]
- [[EC_按收集方式记录的暴露]]
- [[CM_合并用药]]
- [[PR_操作与程序]]
- [[DV_方案偏离]]
- [[DM_人口学]]
- [[SUPP_补充限定]]
- [[RELREC_记录关系]]
- [[09_DefineXML与Pinnacle21]]
- [[10_版本差异_v3.3与v3.4]]
