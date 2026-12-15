---
title: TV 试验访视（Trial Visits）
tags:
  - SDTM
  - SDTMIG34
  - 试验设计域
  - TV
category: 试验设计域
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
related:
  - "[[00_SDTM教程总索引]]"
  - "[[TA_试验臂]]"
  - "[[TE_试验元素]]"
  - "[[SV_受试者访视]]"
  - "[[SE_受试者元素]]"
  - "[[TD_试验疾病评估]]"
  - "[[TM_试验疾病里程碑]]"
  - "[[TS_试验汇总]]"
created: 2026-12-06
---

# TV 试验访视（Trial Visits）

> 一句话：TV 是“方案打算在什么时候见受试者”的计划表——**一个计划访视（在某条臂下）一行**；它不含任何受试者数据，也没有日期，只写清访视编号、名称、计划研究日和起止规则。
>
> 读者定位：零基础。读完能独立写 `tv.xpt` 的 spec，能判断 `ARMCD` 该不该填，能解释 TV 与 SV 为什么必须对齐，能说清 `TVSTRL` / `TVENRL` 这类“规则变量”到底怎么写。

分类：试验设计域 ｜ 总索引：[[00_SDTM教程总索引]] ｜ 相关：[[TA_试验臂]]、[[TE_试验元素]]、[[SV_受试者访视]]、[[SE_受试者元素]]、[[TD_试验疾病评估]]、[[TM_试验疾病里程碑]]

---

## 1. 用途与适用场景

TV 属于 **Trial Design（试验设计）** 类。这一类域的共同特点是：**描述“研究本来打算怎么做”，不描述“某个受试者实际做了什么”**。所以 TV 里没有 `USUBJID`，没有 `--SEQ`，也没有任何 `--DTC`。它回答的是：

1. 这个研究一共安排了哪些访视？
2. 每个访视编号是多少、叫什么名字？
3. 每个访视计划在研究的第几天发生？
4. 每个访视从什么时点开始、到什么时点结束？
5. 这些安排是否因治疗臂不同而不同？

**什么时候必须用 TV**：

- 方案里有“访视”这个概念（Screening、Baseline、Week 4、End of Treatment、Follow-up 等），无论研究是平行设计、交叉设计还是单臂。
- 你需要把“实际访视”与“计划访视”做依从性比较。没有 TV，[[SV_受试者访视]] 里的 `VISITNUM` 就没有“计划侧”的参照，审阅者无法判断某次访视是提前、延后、漏做还是计划外。
- 方案用“访视”来组织评估与操作（例如“第 4 周访视做肿瘤评估、抽血、填问卷”），即使评估本身另有安排，访视框架仍要进 TV。

**什么时候不用 TV，或者不能把数据放进 TV**：

- 受试者实际到院日期、是否完成、谁做的访视 → 进 [[SV_受试者访视]]，不进 TV。
- 计划外的访视（unscheduled visit）→ 不进 TV，在 SV 中用 TV 里不存在的 `VISITNUM` 表示。
- 试验元素（ screening、run-in、treatment、follow-up 等区间）→ 进 [[TE_试验元素]] 与 [[TA_试验臂]]，TV 只在规则文本里引用它们。
- 某次访视做的具体检查结果（血压、化验、心电图）→ 进各自的 Findings 域，TV 不装结果。
- 疾病评估的节律（每 8 周一次肿瘤评估）如果与访视解耦 → 进 [[TD_试验疾病评估]]，不要硬塞进 TV。
- 由疾病里程碑触发的数据收集 → 里程碑定义进 [[TM_试验疾病里程碑]]；若还伴随一次额外到院，可在 TV 里建一条“ contingent visit（条件访视）”，并在 `TVSTRL` 写清触发条件。

> **零基础提示：Trial Design 域为什么都没有 USUBJID？**
> 因为设计域描述的是“研究层面的计划”，不是“某个人的观测”。TV 的一行代表“第 2 访视在 A 臂的计划”，而不是“张三的第 2 访视”。张三实际来没来、哪天来，是 SV 的事。把 TV 想成“列车时刻表”，SV 想成“每个乘客的实际乘车记录”，就很容易分清。

TV 与 SV 的关系是这套设计里最容易被忽视、也最容易被 P21 抓到的点：**TV 是计划访视的定义，SV 在 v3.4 同时包含实际访视与计划访视（计划行用 `SVPRESP`/`SVOCCUR` 表达）；两者通过 `VISITNUM`（以及 `VISIT`）对齐，但不能互相生成**。用 SV 去重来“倒推”TV，会把“计划了但没人做”的访视丢掉，也会把“计划外访视”误当成计划访视，直接破坏依从性分析。

---

## 2. 数据集结构

| 项目 | 内容 |
|---|---|
| 所属类别 | Trial Design（试验设计域） |
| 数据集文件 | `tv.xpt` |
| 数据集 Label | Trial Visits |
| 结构（one record per …） | **One record per planned Visit per Arm**（每个臂下的每个计划访视一行） |
| Key | `STUDYID, VISITNUM, ARMCD`；当 `ARMCD` 全空时，实际唯一键为 `STUDYID, VISITNUM` |
| 是否有 `--SEQ` | **没有**。TV 不是受试者级观测，不需要 `TVSEQ` |
| 典型记录量级 | 每个臂 5～30 行；整个数据集通常几十行，很少超过 100 行 |
| 排序 | 一般按 `ARMCD`、`VISITNUM` 数值排序 |
| 变量前缀 | 有，统一 `TV`（`TVSTRL`、`TVENRL`）；但 `VISITNUM`、`VISIT`、`VISITDY`、`ARMCD`、`ARM` 是不带前缀的标准变量 |
| 数据集版本 | Trial Design, Version 3.4（按 SDTMIG v3.4 / SDTM v2.0 提交） |

**“什么进、什么不进”一句话判断**：

- 进：方案/SoA（Schedule of Assessments）里写明的计划访视，包括“计划了但整个研究一次都没执行”的访视；包括由里程碑触发、可能额外到院的条件访视。
- 不进：任何实际日期、实际完成状态、受试者标识、评估结果、计划外访视、元素/ epoch 的起止日期。

关于“one record per planned Visit per Arm”，原文有一个很重要的补充：**很多研究（尤其盲态平行研究）所有臂的访视安排完全一样，这时 TV 实际退化成“one record per planned Visit”，`ARMCD` 应全部留空**。只有各臂访视安排不同（例如交叉试验、不同给药周期导致访视时点不同）时，才需要按臂复制记录、填 `ARMCD`/`ARM`。如果“一部分访视相同、一部分不同”，原文要求**所有记录都填 `ARMCD` 和 `ARM`**，即使这意味着相同访视要产生几条几乎重复的记录——宁可有近重复，也不要在同一列里一半有值一半为空，让读者猜。

> **零基础提示：`ARMCD` 为空不是“漏填”，而是一种明确的设计声明。**
> `ARMCD` 全空 = “本研究的访视时刻表与受试者分到哪条臂无关”。一旦某条臂的访视时点不同，就必须所有行都填 `ARMCD`，否则读者无法判断那些空值到底是“全研究统一”还是“忘了填”。

---

## 3. 变量逐个说明

TV 的规范表只有 **9 个变量**，全部列出，包括 `Perm` 变量。顺序严格按原文：`STUDYID` → `DOMAIN` → `VISITNUM` → `VISIT` → `VISITDY` → `ARMCD` → `ARM` → `TVSTRL` → `TVENRL`。

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| STUDYID | Study Identifier | Char | Identifier | Req | 研究编号，如 `ABC-001` | 全研究统一的研究标识；TV 里每一行都相同，且必须与其他所有域一致 |
| DOMAIN | Domain Abbreviation | Char | Identifier | Req | 固定值 `TV` | 本域缩写；TV 的每一行都必须是 `TV`，不是 `TVISIT`、不是数据集名 |
| VISITNUM | Visit Number | Num | Topic | Req | 数值，通常为整数 | 临床访视编号，是 `VISIT` 的数值版本，用于排序；**TV 的 Topic 变量是它**，因为一行计划访视的“主题”就是第几号访视 |
| VISIT | Visit Name | Char | Synonym Qualifier | Req | 方案原文名称，如 `Screening`、`Baseline`、`Week 4` | 访视的文字描述；可与 `VISITNUM`、`VISITDY` 配合使用；同一个 `VISITNUM` 在 SV 中出现时，名称必须与 TV 一致 |
| VISITDY | Planned Study Day of Visit | Num | Timing | Perm | 整数，可为负；**没有 0** | 计划研究日，以 `RFSTDTC` 为 Day 1 计算；因为本质上是顺序量，也用于排序 |
| ARMCD | Planned Arm Code | Char | Record Qualifier | Exp | `*`，≤20 字符，须来自 [[TA_试验臂]] 的 `ARMCD` | 计划臂代码；访视时刻表与臂无关时**必须为空**；与臂有关时所有行都要填 |
| ARM | Description of Planned Arm | Char | Synonym Qualifier | Perm | `*`，与 `ARMCD` 一一对应 | 计划臂名称，取自 TA 的 `ARM`；`ARMCD` 空时它也应为空 |
| TVSTRL | Visit Start Rule | Char | Rule | Req | 自由文本规则 | 描述访视**何时开始**，相对于元素/ epoch 序列；应尽量反映方案原文措辞 |
| TVENRL | Visit End Rule | Char | Rule | Perm | 自由文本规则 | 描述访视**何时结束**；**留空表示访视在开始当天结束** |

### 3.1 标识与主题：`STUDYID`、`DOMAIN`、`VISITNUM`

- `STUDYID` 与 `DOMAIN` 是“钉子”，每行都一样。`DOMAIN` 固定 `TV`，不要因为数据集叫 `tv.xpt` 就把 `DOMAIN` 写成 `TVISIT` 或小写 `tv`。
- `VISITNUM` 是 **Num**，不是 Char。它必须是数值，因为要按数值排序（否则 `10` 会排在 `2` 前面）。它同时是 TV 的 **Topic**：TV 没有 `--TERM`、没有 `--TESTCD`，一行记录的“主题”就是“第几号访视”。
- `VISITNUM` 的取值必须是**计划访视的有效值集合**。原文明确：受试者级数据集里出现的、但 TV 里没有的 `VISITNUM`，一律视为**非计划访视**。这条规则直接决定了 SV 的处理方式。

### 3.2 访视名称与计划日：`VISIT`、`VISITDY`

- `VISIT` 是方案给访视起的名字。原文说它可以“与 `VISITNUM` 和/或 `VISITDY` 配合”作为文字描述。它不是 CT 变量，但项目内部必须统一：`Screening` 不要一会儿写 `Screen`、一会儿写 `SCREENING`。
- `VISITDY` 是**计划**研究日，不是实际研究日。实际研究日在 SV 的 `SVSTDY` 或各受试者级域的 `--DY` 里。`VISITDY` 以 `RFSTDTC` 为 Day 1：
  - `VISITDY = 1` 表示 `RFSTDTC` 当天；
  - `VISITDY = 29` 表示 `RFSTDTC` 之后第 28 天（即第 4 周）；
  - 筛选期可以是负数，如 `-14`；
  - **没有 Day 0**（详见 [[06_日期时间与ISO8601]]）。
- 只有当访视时点确实能表达为“相对 `RFSTDTC` 的固定天数”时，才填 `VISITDY`。如果方案写的是“第 3 次访视后 2 周”“末次给药后 30 天”，访视时点依赖前一个访视或元素，无法事先折算成固定研究日，`VISITDY` 可以留空，由 `TVSTRL` 承载规则。原文特别提醒：`VISITDY` 本质上是 `TVSTRL` 的一个“特例表示”，两者不能互相矛盾。

### 3.3 臂：`ARMCD`、`ARM`

- `ARMCD` 是 `Exp`，不是 `Req`：**列必须存在，但值可以为空**。空值的含义是“访视时刻表与臂无关”，不是“这个研究没有臂”。
- `ARMCD` 最长 20 字符，且没有特殊字符限制——这是为了容纳交叉试验的臂代码，例如 `A-B-A-B`、`TRT-PBO-TRT` 这种用连字符拼出来的 20 字符值。不要把它当成“短变量”截断。
- `ARMCD` 的取值必须能在 [[TA_试验臂]] 找到；`ARM` 必须与 `ARMCD` 保持一一对应，大小写、空格、全半角都要一致。
- 三种典型情形：
  1. 所有臂访视相同 → `ARMCD`/`ARM` 全空，TV 退化为“每访视一行”。
  2. 所有臂访视都不同（如交叉试验各期访视） → 所有行都填 `ARMCD`/`ARM`。
  3. 部分相同、部分不同 → **所有行都填**，相同访视按臂复制成近重复记录。

### 3.4 规则变量：`TVSTRL`、`TVENRL`

这是 TV 最特殊、也最难写的两个变量，角色都是 **Rule**，不是 Timing。

- `TVSTRL`（Visit Start Rule）是 **Req**，必须有值。它描述“访视从什么时候开始”，通常相对于某个 Element 或 Epoch 的开始/结束，例如：
  - `Start of Screen Epoch`
  - `On the same day as, but before, the start of the Treatment Epoch`
  - `4 weeks after the start of the Treatment Epoch`
  - `30 minutes before end of the Run-in Epoch`
- `TVENRL`（Visit End Rule）是 **Perm**。**留空有明确语义：访视在开始当天结束**。很多方案不给访视结束时间，因为默认当天来、当天走；这种情况下留空是正确的，不要为了“填满”而编一个时间。反过来，如果筛选访视实际会跨好几天收集数据，就不应该留空，要写清结束规则（例如 `At completion of all Screening assessments`）。
- 原文还提醒一个细微但重要的区别：
  - “第 3 次访视在第 1 天（`RFSTDTC`）后 2 周；第 4 次访视在第 1 天后 4 周”——第 3 次延迟不影响第 4 次。
  - “第 3 次访视在第 1 天后 2 周；第 4 次访视在第 3 次后 2 周”——第 3 次延迟会把第 4 次一起推迟。
  两种写法都必须让读者一眼看出参照点，不能只写“第 4 周”，否则读者不知道它是相对 `RFSTDTC` 还是相对上一次访视。

### 3.5 易混变量补充

| 容易混的点 | 正确理解 |
|---|---|
| `VISITNUM` vs `VISIT` vs `VISITDY` | `VISITNUM` 是数值编号（排序、对齐键）；`VISIT` 是文字名称；`VISITDY` 是相对 `RFSTDTC` 的计划天数。三者可以只填一部分，但同一 `VISITNUM` 的语义必须稳定 |
| `VISITDY` vs `--DY` | `VISITDY` 是**计划**日，只出现在设计域；`--DY` 是**实际**研究日，出现在受试者级域。二者不能互相替代 |
| `TVSTRL` vs `TVENRL` | 前者是开始规则（Req），后者是结束规则（Perm）；`TVENRL` 空 = 当日结束 |
| `ARMCD` vs TA 的 `ARMCD` | TV 的 `ARMCD` 必须来自 TA；TA 定义“臂由哪些元素按什么顺序组成”，TV 只定义“这条臂的访视时刻表” |
| TV 里的 `VISITNUM` vs SV 里的 `VISITNUM` | 同一个编号在两侧必须指向同一个计划访视；SV 中 TV 没有的编号 = 非计划访视 |
| `DOMAIN` vs 数据集名 | `DOMAIN` 固定 `TV`；数据集文件名是 `tv.xpt`，两者概念不同 |
| TV 有没有 `TVSEQ`、`TVDTC`、`EPOCH` | **都没有**。TV 只有 9 个变量；不要凭“其他域都有”就加列 |

> **零基础提示：为什么 TV 没有 `--SEQ`？**
> `--SEQ` 的作用是给“同一受试者、同一类观测”排序（例如某人的第 1、2、3 条 AE）。TV 连受试者都没有，一行就是一个计划访视，`VISITNUM` 本身就是顺序号，所以不需要 `TVSEQ`。

---

## 4. 关键派生规则

1. **记录何时创建**：方案（或 SoA）每定义一个计划访视，就建一行；如果访视安排按臂不同，则每个“臂 × 访视”建一行。TV 不从任何受试者数据派生，**绝不能通过去重 SV 生成**。
2. **先判断要不要按臂拆**：所有臂访视时刻表一致 → `ARMCD`/`ARM` 全空，一行一个访视；只要有一个访视因臂而异 → 所有行都填 `ARMCD`/`ARM`，相同访视按臂复制。
3. **`VISITNUM` 分配**：按方案顺序给数值（1、2、3……），保证同一臂内唯一、可数值排序。条件访视也必须给 `VISITNUM`，但它的编号**不一定按时间顺序**（因为发生时间不确定），这是原文允许的。
4. **`VISIT` 命名**：优先照抄方案原文；同一研究内保持拼写、大小写、单复数一致；与 SV 中同一 `VISITNUM` 的名称必须逐字一致。
5. **`VISITDY` 计算**：以 `RFSTDTC` 为 Day 1，`VISITDY = 计划日期 − RFSTDTC + 1`；反推计划日期 = `RFSTDTC + (VISITDY − 1)` 天。筛选期用负数，**不允许 0**。
6. **`VISITDY` 留空的判断**：访视时点若相对前一次访视、相对某元素结束、或相对“末次给药”等动态时点，无法折算成固定研究日，就留空，把规则写进 `TVSTRL`；不要为了填列而估算一个假天数。
7. **`TVSTRL` 写法**：用“相对哪个 Element/Epoch 的 start/end + 偏移”表达，例如 `2 weeks after the start of the Treatment Epoch`；如果臂内有重复元素，单靠元素名不够，要同时写 `TAETORD`（如 `after the end of the 2nd Treatment Element`）。规则要能唯一确定时点，不能只写 `Week 4`。
8. **`TVENRL` 写法**：默认留空（当日结束）；跨多日、或在某个 epoch 转换点结束、或“至研究退出”才结束时，写清规则。筛选访视最容易跨日，务必逐条确认。
9. **访视可以跨元素/跨 epoch**：一次访视可能从 Screen Epoch 开始、在 Treatment Epoch 结束（例如访视中执行首剂给药）。这不矛盾，`TVSTRL` 和 `TVENRL` 分别引用不同的 epoch 即可；不要为了“一个访视只能属于一个 epoch”而强行拆访视。
10. **条件访视（contingent visit）**：由疾病里程碑触发的额外到院，可以在 TV 建行，`TVSTRL` 写清触发条件（如 `Upon confirmation of disease progression`）。若不在 TV 建行，则该次到院在 SV 中按非计划访视处理。
11. **与 SV 的对齐检查**：SV 中每个 `VISITNUM`，若在 TV 存在，则 `VISIT` 必须与 TV 一致；若不在 TV，则视为非计划访视。反过来，TV 中计划了但 SV 中从没出现的访视是允许的（没人执行），不能用“SV 没有”为理由删掉 TV 行。
12. **排序与提交**：按 `ARMCD`、`VISITNUM` 排序；`DOMAIN` 全部为 `TV`；不添加 `USUBJID`、`--DTC`、`EPOCH`、`VISITMINDAY` 等自造变量。
13. **TV 与 TA 的键一致性**：TV 的 `ARMCD` 必须在 TA 中存在；TV 规则文本中引用的元素名、epoch 名也应在 TA/TE 中有定义，避免“规则引用了一个不存在的元素”。

> 计算示例：`RFSTDTC = 2024-03-01`，`VISITDY = -14` → 计划日期 `2024-02-16`；`VISITDY = 1` → `2024-03-01`；`VISITDY = 29` → `2024-03-29`；`VISITDY = 43` → `2024-04-12`。

---

## 5. 与其他域的关系

- **与 [[TA_试验臂]]（双向）**：TA 定义“每条臂由哪些元素按什么顺序组成”，TV 定义“每条臂的访视时刻表”。TV 的 `ARMCD`/`ARM` 取自 TA；TV 的 `TVSTRL`/`TVENRL` 引用的 Element、Epoch、`TAETORD` 也来自 TA/TE。TA 里没有的臂，TV 不能凭空造。
- **与 [[TE_试验元素]]（双向）**：TV 的规则文本用元素名做参照（如 `end of the Run-in Epoch`）；TE 负责元素本身的定义。访视可以跨元素，元素边界不等于访视边界。
- **与 [[SV_受试者访视]]（双向，最重要）**：TV 是计划访视，SV 在 v3.4 同时含实际访视与计划访视（计划行用 `SVPRESP`/`SVOCCUR`/`SVREASOC`）。SV 的 `VISITNUM`/`VISIT` 必须与 TV 对齐；TV 中没有的 `VISITNUM` 在 SV 中就是非计划访视。做依从性分析时，比较 TV 的 `VISITDY` 与 SV 的 `SVSTDY`，而不是比较两个实际日期。
- **与 [[SE_受试者元素]]（双向）**：SE 记录受试者实际经过的元素区间；TV 的规则引用元素，但 TV 不记录实际元素起止。一个访视跨 epoch 时，SE 能看到元素转换，TV 只描述计划。
- **与 [[DM_人口学]]（单向引用）**：TV 没有 `USUBJID`，但 `VISITDY` 的 Day 1 基准来自 DM 的 `RFSTDTC`；如果 DM 的 `RFSTDTC` 定义改变，所有 `VISITDY` 的日历含义都会变。
- **与 [[TD_试验疾病评估]]（双向）**：TV 管“人到不到医院”，TD 管“疾病评估按什么节律做”。肿瘤研究中二者常常解耦：访视可以很密，但肿瘤评估每 8 周一次；这时评估节律应进 TD，不要在每个访视行里重复描述。
- **与 [[TM_试验疾病里程碑]]（双向）**：TM 定义触发事件的类型；若里程碑触发一次额外到院，TV 用条件访视承接，`TVSTRL` 写触发条件；里程碑本身的实际发生记录在 [[SM_受试者疾病里程碑]]。
- **与 [[TS_试验汇总]]（单向）**：TS 放研究级摘要（设计类型、盲态、计划样本量、版本声明等）；TV 不放这些，TV 只放访视计划。
- **与 [[SUPP_补充限定]]（按需）**：TV 只有 9 个标准变量。若确有额外的设计信息（例如访视窗口的数值上下限）需要随 TV 提交，应先确认是否属于标准范围；确需补充时可考虑 SUPPTV，但多数情况下窗口属于方案/分析计划，不必强行进 SDTM。
- **与 [[RELREC_记录关系]]（一般不用）**：TV 是设计域，通常不需要 RELREC 关联受试者记录；若要把条件访视与某个里程碑做非标准关联，优先用标准键（`MIDSTYPE`/`VISITNUM`）而不是 RELREC。

---

## 6. 完整示例记录

下面演示一个**两臂、访视安排部分因臂而异**的平行研究。Arm A 在第 4 周有一次访视，Arm B 因为给药周期不同，对应访视安排在第 6 周。按原文规则，既然有一个访视因臂而异，**所有行都要填 `ARMCD`/`ARM`**，因此 Screening 和 Baseline 在两条臂下各有一条近重复记录。

| STUDYID | DOMAIN | VISITNUM | VISIT | VISITDY | ARMCD | ARM | TVSTRL | TVENRL |
|---|---|---|---|---|---|---|---|---|
| ABC-001 | TV | 1 | Screening | -14 | A | Drug A 100 mg QD | Start of Screen Epoch | At completion of all Screening assessments |
| ABC-001 | TV | 2 | Baseline | 1 | A | Drug A 100 mg QD | On the same day as, but before, the start of the Treatment Epoch | |
| ABC-001 | TV | 3 | Week 4 | 29 | A | Drug A 100 mg QD | 4 weeks after the start of the Treatment Epoch | |
| ABC-001 | TV | 1 | Screening | -14 | B | Placebo | Start of Screen Epoch | At completion of all Screening assessments |
| ABC-001 | TV | 2 | Baseline | 1 | B | Placebo | On the same day as, but before, the start of the Treatment Epoch | |
| ABC-001 | TV | 3 | Week 6 | 43 | B | Placebo | 6 weeks after the start of the Treatment Epoch | |

**这个例子在演示什么**：

- 行 1–3 是 Arm A 的完整计划，行 4–6 是 Arm B 的完整计划；Screening 与 Baseline 在两条臂下内容相同，属于原文允许的“近重复记录”，目的是让 `ARMCD` 列没有半空半满的歧义。
- `VISITDY = -14` 表示筛选访视计划在 `RFSTDTC` 前 14 天；`VISITDY = 1` 表示基线当天就是 `RFSTDTC`；`VISITDY = 29` / `43` 分别是第 4 周 / 第 6 周（Day 1 + 28 / 42 天）。
- 行 2、3、5、6 的 `TVENRL` 留空，表示“访视在开始当天结束”；行 1、4 的筛选访视可能跨日，所以写了结束规则。
- `VISITNUM = 3` 在 Arm A 是 `Week 4`、在 Arm B 是 `Week 6`。这在本例中成立，因为每条臂有自己独立的访视序列；但跨臂比较时**不能只看 `VISITNUM`**，必须同时看 `ARMCD`。如果项目规定 `VISITNUM` 必须全研究统一语义，则应给 Arm B 的第 6 周访视单独编号（例如 4），不要复用 3。
- 对应到 SV：假设受试者 `ABC-001-001`（Arm A，`RFSTDTC = 2024-03-01`）实际在 `2024-02-16` 完成筛选、`2024-03-01` 完成基线、`2024-03-30` 完成第 4 周访视，则 SV 中会有 `VISITNUM = 1/2/3`、`VISIT = Screening/Baseline/Week 4`，`SVSTDTC` 分别为这三个日期；`SVSTDY` 为 `-14/1/30`。第 4 周实际晚了 1 天，但 `VISIT`/`VISITNUM` 仍与 TV 对齐——这正是 TV 与 SV 分工的意义。

---

## 7. 常见错误与 Pinnacle 21 常报问题

1. **用 SV 去重“倒推”TV**：TV 里只剩下实际发生过的访视，计划了但全研究没人做的访视消失；更糟的是把非计划访视也塞进 TV。P21 常见提示大意是“TV 的 `VISITNUM` 与 SV 不一致”或“存在未定义的计划访视”。
2. **TV 里出现受试者级信息**：加了 `USUBJID`、`SVSTDTC`、`VISITDY` 之外的日期列。TV 是设计域，任何实际日期都不应出现在这里。
3. **同一臂内 `VISITNUM` 重复**：同一 `ARMCD` 下两条记录用同一个 `VISITNUM`，导致键冲突；交叉试验尤其容易在不同周期复用编号而出错。
4. **臂间计划不同却 `ARMCD` 全空**：访视时点明明因臂而异，TV 却只有一份“通用时刻表”，SV 无法判断某次访视属于哪条臂的计划。
5. **`ARMCD`/`ARM` 写法与 TA 不一致**：大小写、空格、连字符不同（`Drug A` vs `DRUG A`），或 `ARMCD` 在 TA 中根本不存在；P21 常见提示大意是“值不在 TA 的 `ARMCD` 列表中”。
6. **`ARMCD` 超过 20 字符或被截断**：交叉试验的臂代码本来就长，截断后与 TA 对不上。
7. **`VISITDY` 出现 0**：把基线写成 Day 0。SDTM 的研究日没有 0，`RFSTDTC` 当天是 Day 1。
8. **`VISITDY` 与 `TVSTRL` 矛盾**：`TVSTRL` 写“第 3 次访视后 2 周”，`VISITDY` 却按固定第 8 周填；两者必须能互相印证，不能各说各话。
9. **`TVSTRL` 为空或没有参照点**：`TVSTRL` 是 Req，不能空；写 `Week 4`、`Follow-up` 这种没有说明“相对什么”的文本，等于没写规则。
10. **`TVENRL` 该空不空 / 该填不填**：明明当天结束却编了一个具体时间；或筛选访视实际跨 3 天却留空，让读者以为当天完成。
11. **把非计划访视放进 TV**：受试者临时加的一次到院被写成一条 TV 记录，导致“计划”被实际数据污染；非计划访视只应出现在 SV。
12. **TV 与 SV 的 `VISIT` 名称不一致**：同一 `VISITNUM` 在 TV 叫 `Week 4`、在 SV 叫 `WEEK4` 或 `Visit 4`；P21 常见提示大意是“同一 `VISITNUM` 对应多个 `VISIT` 值”。
13. **擅自增加 `EPOCH`、`VISITMINDAY`、`VISITMAXDAY` 等列**：TV 的标准变量只有 9 个；需要额外信息应先考虑是否属于方案/分析计划，确需提交时走 SUPP 或与统计/标准团队确认。
14. **把条件访视当成非计划访视**：方案明明规定了“疾病进展时加做一次访视”，却不在 TV 建行，导致 SV 中该访视永远对不上计划。

---

## 8. v3.4 与 v3.3 差异（对照）

**v3.4 基线**：TV 在 SDTMIG v3.4（对应 SDTM v2.0）中仍是 one record per planned Visit per Arm，Key 为 `STUDYID, VISITNUM, ARMCD`，共 **9 个变量**；`VISITNUM` 为 Topic，`VISIT` 为 Req，`TVSTRL`/`TVENRL` 为 Rule，`ARMCD` 为 Exp。

| 变化 | v3.3 | v3.4 | 影响 |
|---|---|---|---|
| 变量集/结构 | 9 个变量 | 9 个变量，结构同左 | 变量集/结构一致 |
| 与 SV 的关系 | SV 只含实际访视 | SV 同时含实际与计划访视（`SVPRESP`/`SVOCCUR`/`SVREASOC`） | TV 仍是计划定义，SV 内可直接表达漏访 |
| 数据集版本 | Version 3.2 | Version 3.4 | define 中版本声明改为 3.4 |

**从 3.3 升级到 3.4 的动作**：更新 define 版本声明与 CT 包；TV 变量集不变，但需复核 SV 新增变量与 TV 的 `VISITNUM`/`VISIT` 对齐；`VISITDY` 仍以 `RFSTDTC` 为 Day 1。变量集/结构一致，差异在 CT 版本与 define 版本声明。

全项目级变化（SV 扩展、GF/CP/BE/BS/RELSPEC 新增、MO 退役、IS 调整）见 [[10_版本差异_v3.3与v3.4]]；SV 的结构变化见 [[SV_受试者访视]]。

---

## 相关笔记

- [[00_SDTM教程总索引]]
- [[03_域的分类与数据集结构]]
- [[04_变量角色与Core属性]]
- [[05_变量命名与派生规则]]
- [[06_日期时间与ISO8601]]
- [[TA_试验臂]]
- [[TE_试验元素]]
- [[SV_受试者访视]]
- [[SE_受试者元素]]
- [[TD_试验疾病评估]]
- [[TM_试验疾病里程碑]]
- [[TS_试验汇总]]
- [[DM_人口学]]
- [[SUPP_补充限定]]
- [[09_DefineXML与Pinnacle21]]
- [[10_版本差异_v3.3与v3.4]]
