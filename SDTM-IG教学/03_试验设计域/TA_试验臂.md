---
title: TA 试验臂（Trial Arms）
tags:
  - SDTM
  - SDTMIG34
  - 试验设计域
  - TA
category: 试验设计域
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
related:
  - "[[00_SDTM教程总索引]]"
  - "[[TE_试验元素]]"
  - "[[TS_试验汇总]]"
  - "[[DM_人口学]]"
  - "[[SE_受试者元素]]"
created: 2026-12-06
---

# TA 试验臂（Trial Arms）

> 一句话：TA 把方案里"受试者可能走的路"拆成一条条"臂 × 元素"的记录，回答的是**研究本来打算怎么分组、每组按什么顺序经历哪些阶段**，而不是某个受试者实际经历了什么。
>
> 读者定位：零基础。读完能看懂 ta.xpt 的 10 个变量，能从一个方案的流程图搭出 Trial Design Matrix 并落到 TA，能说清 ARMCD 与 DM、ETCD 与 SE 的对应关系。

分类：试验设计域 ｜ 总索引：[[00_SDTM教程总索引]] ｜ 相关：[[TE_试验元素]]、[[TS_试验汇总]]、[[DM_人口学]]、[[SE_受试者元素]]、[[TV_试验访视]]

> **零基础提示：试验设计域不是"受试者数据"。**
> TA、TE、TI、TS、TV、TD、TM 描述的都是"这个研究的设计"，与具体受试者无关。TA 里没有 `USUBJID`，也不应该有；它回答"计划中有几条臂、每条臂依次经过哪些元素"。受试者实际走了哪条路，记在 [[SE_受试者元素]]；受试者被分到哪条臂，记在 [[DM_人口学]] 的 `ARMCD`/`ARM`。把这三层分清，是学 TA 的第一关。

## 1. 用途与适用场景

TA（Trial Arms）是试验设计模型的核心数据集。它把方案中的研究流程图翻译成结构化表格：**每一条臂（Arm）的路径上，每出现一次元素（Element），就产生一行记录**。这里的"臂"是计划中的治疗分组，"元素"是路径上一个有明确目的、有起点和终点的阶段，例如 Screen、Run-in、Drug A、Placebo、Rest、Follow-up。

TA 至少承担四个作用：

1. **为受试者级数据提供"标准答案"**。DM 的 `ARMCD`/`ARM` 必须来自 TA；SE 的 `ETCD`、`TAETORD`、`EPOCH` 也要能在 TA 中找到对应的计划值。审阅者拿到 DM 的一个臂代码，可以回到 TA 看这条臂计划经历哪些阶段。
2. **定义 Epoch 与 Study Cell**。同一 `ARMCD` 加同一 `EPOCH` 的一组记录，构成一个 Study Cell（研究单元格）；多个 Study Cell 串起来就是一条臂。EPOCH 还可以作为时序变量出现在 EX、DS 等受试者级数据中。
3. **表达分支与臂内跳转**。`TABRANCH` 记录"在某个元素结束时的分叉点，受试者为什么会进入本条臂"；`TATRANS` 记录"在本臂内部，满足什么条件可以跳过后续元素"。
4. **支撑 define.xml 与审阅**。审阅者不需要读方案，就能从 TA 重建研究设计矩阵，理解随机化发生在哪、随访怎么安排。

**什么时候必须有 TA**：所有干预性临床试验，包括单臂研究。单臂研究也要有一条 `ARMCD`，同样要列出 Screen、Treatment、Follow-up 等元素。**什么时候不用**：TA 不记录受试者的实际治疗、实际访视、实际不良事件；这些分别去 [[EX_暴露]]、[[SV_受试者访视]]、[[AE_不良事件]]。观察性研究是否提交试验设计域，按项目与法规要求判断，不能把"没有随机化"当成"不需要 TA"的理由。

**一条实用判断**：如果一条信息用"方案规定所有走这条路的受试者都会……"来描述，它属于 TA；如果用"某位受试者实际……"来描述，它不属于 TA。

### 1.1 从方案到 TA 的三步

第一步，把方案的研究流程图改画成"试验设计矩阵"（Trial Design Matrix）：行是臂，列是 Epoch，单元格是 Study Cell，格子里填元素。第二步，把每个 Study Cell 里的元素按时间顺序排好，数出每条臂的元素个数。第三步，按"每条臂 × 每个元素出现"逐格展开成行，填 `ARMCD`、`ARM`、`TAETORD`、`ETCD`、`ELEMENT`、`EPOCH`，最后回到流程图补 `TABRANCH` 和 `TATRANS`。

这三步的顺序很重要。很多初学者一上来就写数据集，结果把"臂"和"元素"混在一起，或者漏掉两条臂共享的 Screen 元素。先画矩阵能强迫自己回答三个问题：一共有几条完整路径？每条路径分几个阶段？每个阶段属于哪个 Epoch？矩阵画对了，TA 基本就只是"抄表"。

还要注意"前瞻视角"和"回顾视角"的区别。前瞻视角是受试者看到的流程：所有人从同一个池子出发，在随机化处分流；回顾视角是分析者看到的矩阵：每条臂一行，按 Epoch 排列。TA 更接近回顾视角，但 `TABRANCH` 保留了前瞻视角中的分叉信息。盲态试验还要再画一张"盲态视角"图：盲态下所有人看到的治疗元素可能长得一样，只有 Epoch 是清楚的，这正是 `EPOCH` 存在的意义。

## 2. 数据集结构

| 项目 | 内容 |
|---|---|
| 所属类别 | Trial Design（试验设计域） |
| 数据集文件 | `ta.xpt` |
| 数据集 Label | Trial Arms |
| 结构（one record per …） | One record per planned Element per Arm（每条臂的每个计划元素一次一行） |
| Key | `STUDYID, ARMCD, TAETORD` |
| 是否有 `--SEQ` | **没有**。设计域不设 `TASEQ` |
| 典型记录量级 | 臂数 × 每臂元素数，常见十几行到上百行；7 周期交叉试验也可能只有几十行 |
| 排序 | 通常按 `ARMCD`、`TAETORD` 排序，便于人工核对 |
| 数据集版本 | 源表写 `Trial Arms — Trial Design, Version 3.4` |

**什么进 TA**：

- 方案中所有**完整的**臂路径，包括 Screen、Run-in、Washout、Treatment、Rest、Follow-up 等元素。
- 交叉试验中按治疗顺序区分的臂，例如 `P-5-10`、`5-P-10`。
- 同一元素在不同臂、不同 Epoch、同一臂内重复出现时，每一次出现都要单独一行。

**什么不进 TA**：

- 受试者实际走过的路径（进 [[SE_受试者元素]]）。
- 筛选失败、未随机、未分配等特殊臂代码（这些是 DM 的 `ARMCD` 特殊值，TA 只描述完整臂）。
- 访视安排（进 [[TV_试验访视]]）。
- 实际入组人数、实际给药剂量（进 TS 的 `ACTSUB`、[[EX_暴露]]）。

> **零基础提示：为什么 TA 没有 `--SEQ`？**
> `--SEQ` 是"受试者内记录序号"，前提是每条记录属于某个受试者。TA 是设计数据，一行代表"某条臂的第几个元素"，没有受试者，自然没有 `--SEQ`；它用 `TAETORD` 表达元素在臂内的顺序。TS 是例外，它有 `TSSEQ`，但那是"参数记录序号"，不是受试者内序号。

## 3. 变量逐个说明

按源表顺序列出全部 10 个变量。注意 `ETCD` 在 TA 中的角色是 **Record Qualifier**，而在 TE 中是 Topic，这是同一个变量在不同域里的角色差异，不是笔误。

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| STUDYID | Study Identifier | Char | Identifier | Req | 研究编号 | 全研究统一的研究标识，必须与 DM、TE、TS 等所有域一致 |
| DOMAIN | Domain Abbreviation | Char | Identifier | Req | 固定值 `TA` | 本域缩写，每行都填 `TA` |
| ARMCD | Planned Arm Code | Char | Topic | Req | `*`，≤20 字符 | **计划臂代码**，是 TA 的 Topic；长度上限比一般"短变量"宽，是为了容纳交叉试验的长臂名；源表说明它没有特殊字符限制，但项目内应统一大写、无空格 |
| ARM | Description of Planned Arm | Char | Synonym Qualifier | Req | `*` | 计划臂名称，给人读的完整描述；必须与 `ARMCD` 一一对应，并原样被 DM 引用 |
| TAETORD | Planned Order of Element within Arm | Num | Timing | Req | 整数 | **元素在臂内的计划顺序号**；通常从 1 开始递增，允许跳号，但大小顺序必须正确 |
| ETCD | Element Code | Char | Record Qualifier | Req | `*`，≤8 字符 | **元素代码**，必须来自 [[TE_试验元素]] 的 `ETCD`；同一元素可在同一臂内重复出现 |
| ELEMENT | Description of Element | Char | Synonym Qualifier | Perm | `*` | 元素名称，通常与 TE 的 `ELEMENT` 一致；虽然 Core 是 Perm，但只要 `ETCD` 有值，项目中一般都会填，便于审阅 |
| TABRANCH | Branch | Char | Rule | Exp | 自由文本 | **分支规则**：在本元素结束的分叉点，受试者因为什么条件进入"本条臂"；同一条分支会出现在多个臂的记录里，但每行只写"进入本臂"的那一句，不含 if |
| TATRANS | Transition Rule | Char | Rule | Exp | 自由文本 | **臂内跳转规则**：如果允许受试者不按 `TAETORD` 的下一个元素走，在这里写"满足条件 X 则去 Epoch Y / 去 TAETORD=Z"；为空表示默认去下一个元素 |
| EPOCH | Epoch | Char | Timing | Req | `(EPOCH)` | 本元素所属的试验阶段；同一 `ARMCD + EPOCH` 构成一个 Study Cell；不同 Epoch 必须能区分，不能都叫 `TREATMENT` |

### 3.1 容易混淆的变量

**`ARMCD` 与 `ARM`**：前者是代码，进数据集、做程序、连 DM；后者是描述，给人看。两者是 1:1，不能出现同一个 `ARMCD` 对应两个 `ARM`，也不能反过来。`ARMCD` 最长 20 字符，是为了让 `P-5-10` 这类交叉试验臂名放得下。

**`ETCD` 与 `ELEMENT`**：`ETCD` 是短代码（≤8 字符），`ELEMENT` 是名称。TA 里 `ETCD` 是 Req、`ELEMENT` 是 Perm；TE 里两者都是 Req。项目实践中通常两者都填，且同一 `ETCD` 在所有域（TE、TA、SE）对应同一个 `ELEMENT`。

**`TAETORD` 与 `ETCD`**：`TAETORD` 是"第几步"，`ETCD` 是"这一步是什么"。同一元素可以在一条臂里出现多次（例如化疗的 Trt A → Rest → Trt A → Rest），此时 `ETCD` 相同，但 `TAETORD` 必须不同。不能把重复元素合并成一行。

**`TABRANCH` 与 `TATRANS`**：两者都是 Rule 角色、都是文本，但语义相反。`TABRANCH` 是**臂与臂之间的分叉**，描述"为什么这个受试者会在这条臂"，同一分支点的规则会分散写在多个臂的记录上；`TATRANS` 是**同一臂内部的跳转**，描述"什么情况下不按顺序走"，通常带 `if`。`TABRANCH` 里不应出现选择语句，`TATRANS` 里必须出现条件。

**`EPOCH` 与 `ELEMENT`**：Epoch 是"整个试验层面的时间段"（如 SCREENING、TREATMENT、FOLLOW-UP），可被多个臂共享；Element 是"某条臂内的一个可复用积木"。一个 Epoch 可以包含多个 Element（例如 TREATMENT 里有 Trt A 和 Rest 交替），一个 Element 也可以跨多个 Epoch 出现（例如 Rest 出现在 TREATMENT 1 和 TREATMENT 2）。不要把两者当成一一对应。

**`DOMAIN` 与文件名**：`DOMAIN` 固定 `TA`，文件名为 `ta.xpt`，两者不要写成 `Trial Arms` 或 `TA `（带空格）。

## 4. 关键派生规则

1. **记录何时创建**：先画方案流程图或 Trial Design Matrix，再按"每条臂 × 每个元素出现"展开。只有方案中**完整**的臂路径才进 TA；受试者中途退出形成的短路径不改变 TA。
2. **`ARMCD` 的确定**：按方案的治疗分组命名。平行试验常用 `A`、`B`、`P`；交叉试验按治疗顺序命名，例如 `P-5-10`、`5-P-10`。代码 ≤20 字符，项目内统一大小写与分隔符。
3. **`ARM` 的确定**：给人读的名称，例如 `Placebo`、`Drug A`、`Placebo-5mg-10mg`。必须与 `ARMCD` 一一对应；DM 里的 `ARM` 必须逐字一致，不能一个写 `Drug A`、一个写 `Drug A 100 mg`。
4. **`TAETORD` 的赋值**：每条臂从 1 开始，按路径顺序递增。允许跳号（例如为了与另一条更长的臂对齐，把 Follow-up 都编成 10），但同一臂内不能重复，且数值顺序必须等于实际路径顺序。重复出现的同一元素每次都要给新的 `TAETORD`。
5. **`ETCD`/`ELEMENT` 的来源**：必须先在 [[TE_试验元素]] 中定义元素，再在 TA 中引用。TA 的 `ETCD` 不能是 TE 里没有的代码；同一 `ETCD` 的 `ELEMENT` 在 TA 与 TE 中必须一致。
6. **`EPOCH` 的赋值**：取自 `(EPOCH)` 受控术语。多个用途相同的 Epoch 建议用 `TREATMENT 1`、`TREATMENT 2` 这种"CT 词 + 序号"的写法；如果 CT 里有更具体的 `BLINDED TREATMENT`、`OPEN LABEL TREATMENT`，优先用更具体的词。不同 Epoch 不能同名，交叉试验的三个治疗期不能都叫 `TREATMENT`。
7. **Study Cell 的生成**：`ARMCD + EPOCH` 相同的一组记录就是一个 Study Cell。`TABRANCH`/`TATRANS` 也属于这个 Study Cell 的描述。TA 不单独建 Study Cell 数据集。
8. **`TABRANCH` 的写法**：只在"本元素结束处存在分叉"时填。写法是"进入本臂的事实"，例如 `Randomized to Drug A`、`Assigned to Open Drug A on basis of response evaluation`。同一分叉点在 Arm A 的记录写"进入 A"，在 Arm B 的记录写"进入 B"，每行都不含 if。
9. **`TATRANS` 的写法**：只在"本臂内可以跳过后续元素"时填，必须带条件，例如 `If disease progression, go to Follow-up Epoch`。为空表示默认进入本臂的下一个 `TAETORD`。不要把臂间分叉写进 `TATRANS`。
10. **多分支试验的臂数**：臂数等于流程图从左到右的**完整路径数**，不是终点治疗种类的数量。两个分支点各分两路，就是 4 条臂，即使终点只有两种治疗。
11. **重复元素与最长路径**：如果一条臂内有多个相近的短路径，TA 记录**最长、最完整**的那条；短路径用 `TATRANS` 描述。周期性化疗按试验中实际发生的最大周期数展开。
12. **不写受试者信息**：TA 不建 `USUBJID`、不建 `SUBJID`、不建实际日期。筛败者的特殊 `ARMCD` 也不进 TA。

> 计算/判断示例：某平行试验有 Screen、Treatment、Follow-up 三个元素、两条臂，则 TA 共 2 × 3 = 6 行；`TAETORD` 分别为 1、2、3。若 Treatment 内是"Trt A → Rest → Trt A → Rest"，则 `TAETORD` 为 2、3、4、5，`ETCD` 依次为 `TRTA`、`REST`、`TRTA`、`REST`。

### 4.1 为什么建议先想 Study Cell

TA 的记录粒度是"元素"，但设计的最小比较单位往往是"Study Cell"（`ARMCD + EPOCH`）。先想清楚每个 Study Cell 里放哪些元素、这些元素是否在所有臂中相同，再展开成行，可以避免两类典型错误：一是把"所有臂都一样的 Screen"误以为只写一行；二是把"同一 Epoch 内多个元素"误当成多个 Epoch。

Study Cell 还有助于处理交叉试验。交叉试验的每条臂治疗顺序不同，但治疗元素集合相同；`ARMCD` 表达"顺序"，`EPOCH` 表达"第几个治疗期"，`ETCD` 表达"用了什么治疗"。三者分开后，同一个 `ETCD` 可以在多条臂、多个 Epoch 复用，而 `TAETORD` 负责把它们串成一条完整路径。若把顺序写进 `ETCD`（例如 `DRUGA_FIRST`），元素就失去复用性，后续 SE 也会被迫造出大量一次性代码。

## 5. 与其他域的关系

- **与 [[TE_试验元素]]（强关联）**：TE 是元素的"字典"，TA 是元素的"用法"。TA 的每个 `ETCD` 必须在 TE 存在；TE 定义 `TESTRL`/`TEENRL`/`TEDUR`，TA 定义"这个元素出现在哪条臂、第几步、属于哪个 Epoch"。TE 只有一份元素定义，TA 可以重复引用。
- **与 [[DM_人口学]]（强关联）**：DM 的 `ARMCD`/`ARM` 是受试者的**计划臂**，正常情况必须能在 TA 找到；`ACTARMCD`/`ACTARM` 是实际臂，也通常取自 TA 的 `ARMCD`/`ARM`。TA 里只有一个臂代码，DM 里一个受试者只能对应一个计划臂。
- **与 [[SE_受试者元素]]（强关联）**：SE 记录受试者实际经过的元素，`ETCD` 来自 TE/TA，`TAETORD` 和 `EPOCH` 取自 TA 中该受试者计划臂的对应元素。受试者走了计划外元素时，SE 用 `ETCD = UNPLAN`，此时 `TAETORD` 为空。
- **与 [[TS_试验汇总]]**：TS 的 `NARMS`（计划臂数）应等于 TA 中不同 `ARMCD` 的个数；`TITLE`、`TRT`、`TBLIND` 等参数应与 TA 描述的设计一致。
- **与 [[TV_试验访视]]**：TV 按"每条臂 × 每个 Epoch"安排访视，`ARMCD`、`EPOCH` 的口径要与 TA 一致；TA 说有几个 Epoch，TV 就应覆盖这些 Epoch。
- **与 [[EX_暴露]]、[[DS_处置]]**：这两个域可以使用 `EPOCH` 作为时序变量，其取值必须来自 TA 定义的 Epoch；`EPOCH` 不是受试者自己填的，而是按日期与 TA 推导。
- **与 [[TI_入排标准]]、[[IE_未满足入排标准]]**：TI 是研究层面的全部入排标准，IE 是受试者层面未满足的标准；TA 描述入组后怎么走，三者共同勾勒"谁进来、进来后怎么走"。
- **与 [[SUPP_补充限定]]**：TA 没有非标信息需要放 SUPP 的典型场景；如果项目想记录方案章节号等，应走 SUPPTA，而不是在 TA 擅自加列。
- **与 [[RELREC_记录关系]]**：TA/TE 之间靠 `ETCD` 自然关联，一般不需要 RELREC；只有要把设计记录与外部文件做非标准关联时才考虑。

## 6. 完整示例记录

下面演示一个 2 臂平行试验：ABC-001，试验药 Drug A 对 Placebo，各 12 周，之后 4 周随访。方案规定所有受试者先筛查，随机后进入治疗，再进入随访。TA 只记录计划路径，因此 6 行。

| STUDYID | DOMAIN | ARMCD | ARM | TAETORD | ETCD | ELEMENT | TABRANCH | TATRANS | EPOCH |
|---|---|---|---|---|---|---|---|---|---|
| ABC-001 | TA | A | Drug A | 1 | SCRN | Screen |  |  | SCREENING |
| ABC-001 | TA | A | Drug A | 2 | TRTA | Drug A | Randomized to Drug A |  | TREATMENT |
| ABC-001 | TA | A | Drug A | 3 | FU | Follow-up |  |  | FOLLOW-UP |
| ABC-001 | TA | B | Placebo | 1 | SCRN | Screen |  |  | SCREENING |
| ABC-001 | TA | B | Placebo | 2 | PBO | Placebo | Randomized to Placebo |  | TREATMENT |
| ABC-001 | TA | B | Placebo | 3 | FU | Follow-up |  |  | FOLLOW-UP |

**这个例子在演示什么**：

- 每条臂 3 个元素，`TAETORD` 都是 1、2、3；两条臂共享 `SCRN` 和 `FU` 两个元素，但各自单独成行，因为"每条臂的每个元素出现"都要有一行。
- `TABRANCH` 只出现在筛查元素结束处的随机化分叉：Arm A 写"随机到 Drug A"，Arm B 写"随机到 Placebo"；两行都不含 if。
- `TATRANS` 全空，表示每条臂都按 `TAETORD` 顺序走，没有臂内跳转。
- `EPOCH` 只有 SCREENING、TREATMENT、FOLLOW-UP 三个值，两条臂共用；`ARMCD + EPOCH` 形成 6 个 Study Cell。

> **注意：TA 没有 `USUBJID`。** 试验设计域记录的是"研究计划"，不是"某个人"。为了看清设计与受试者的连接，下面给出同一研究的受试者级片段（DM 与 SE），受试者 `ABC-001-001` 计划臂为 A，实际也走 A：

| 数据集 | USUBJID | 关键变量 | 值 |
|---|---|---|---|
| DM | ABC-001-001 | SUBJID / ARMCD / ARM / ACTARMCD / ACTARM | 001 / A / Drug A / A / Drug A |
| SE | ABC-001-001 | SESEQ=1，ETCD=SCRN，TAETORD=1，EPOCH=SCREENING | SESTDTC=2024-02-20，SEENDTC=2024-03-01 |
| SE | ABC-001-001 | SESEQ=2，ETCD=TRTA，TAETORD=2，EPOCH=TREATMENT | SESTDTC=2024-03-01，SEENDTC=2024-05-24 |
| SE | ABC-001-001 | SESEQ=3，ETCD=FU，TAETORD=3，EPOCH=FOLLOW-UP | SESTDTC=2024-05-24，SEENDTC=2024-06-21 |

这张对照表说明：TA 给出 `ARMCD=A` 的计划路径（SCRN→TRTA→FU，TAETORD 1→2→3），DM 用 `ARMCD=A` 认领这条路径，SE 用同一组 `ETCD`/`TAETORD`/`EPOCH` 记录实际发生的时间。三处必须一致。

## 7. 常见错误与 Pinnacle 21 常报问题

1. **把受试者塞进 TA**：出现 `USUBJID`、`SUBJID`、实际给药日期等列。TA 是设计域，出现受试者级变量通常意味着误把 SE 或 EX 的内容放进来。
2. **`TAETORD` 在同一臂内重复**：同一 `ARMCD` 下两个元素都写 2，导致无法排序。重复元素必须给不同序号。
3. **`TAETORD` 顺序与路径不符**：数值是 1、3、2，或跳号后顺序错乱。允许跳号，但不允许"号大反而在前"。
4. **`ETCD` 在 TE 中不存在**：TA 引用了未定义的元素代码。P21 常见提示大意是"value not found in controlled terminology / 未在 TE 中定义"。
5. **`ETCD` 与 `ELEMENT` 跨域不一致**：TA 写 `TRTA` 对应 `Drug A`，TE 却写 `Treatment A`；或 SE 又写第三种名称。
6. **`ARMCD` 与 DM 对不上**：DM 的 `ARMCD` 在 TA 找不到，或大小写/空格/全半角不同；`ARMCD` 超过 20 字符也会被提示。
7. **`ARMCD` 与 `ARM` 不是 1:1**：同一代码对应两个名称，或同一名称对应两个代码。
8. **`EPOCH` 不在 `(EPOCH)` CT 中**：用了 `TREATMENT PERIOD` 这类自造词；或不同 Epoch 同名，交叉试验三个治疗期都写 `TREATMENT`。
9. **`EPOCH` 缺失**：`EPOCH` 是 Req，不能整列为空；即使只有一个治疗期也要填。
10. **`TABRANCH` 写了 if**：例如 `If randomized to A`，这是把分支规则写成了选择句。正确写法是陈述"进入本臂"的事实。
11. **`TATRANS` 写成臂间分支**：把"随机到 B"写进 `TATRANS`；或 `TATRANS` 为空却实际存在跳转。
12. **只写治疗元素**：漏掉 Screen、Run-in、Washout、Follow-up，导致臂路径不完整、Study Cell 缺失。
13. **把筛败臂写进 TA**：TA 出现 `SCREEN FAILURE` 这类 DM 特殊值。TA 只描述完整臂。
14. **单臂研究不提交 TA**：认为"只有一条臂不用写"。单臂也要有 `ARMCD`、元素和 Epoch。
15. **define.xml 与 TA 不一致**：define 里 `ARMCD` 长度、`EPOCH` codelist、变量 Role/Core 与 ta.xpt 实际不符，P21 常报"Define-XML 与数据集不匹配"。

## 8. v3.4 与 v3.3 差异（对照）

**v3.4 基线**：TA 在 SDTMIG v3.4（对应 SDTM v2.0）中仍是 one record per planned Element per Arm，Key 为 `STUDYID, ARMCD, TAETORD`，共 **10 个变量**；`ARMCD` 为 Topic，`TAETORD`/`EPOCH` 为 Timing，`TABRANCH`/`TATRANS` 为 Rule。

| 变化 | v3.3 | v3.4 | 影响 |
|---|---|---|---|
| 变量集/结构 | 10 个变量 | 10 个变量，结构同左 | 变量集/结构一致 |
| CT | `(EPOCH)` | `(EPOCH)`（C99079） | 复核 CT 版本与 Epoch 词条 |
| 数据集版本 | Version 3.3 | Version 3.4 | define 中版本声明改为 3.4 |

**从 3.3 升级到 3.4 的动作**：更新 define 中 TA 的版本与 `(EPOCH)` CT 声明；复核 `ARMCD`/`ARM` 与 DM、`ETCD` 与 TE 的一致性；不新增变量。变量集/结构一致，差异在 CT 版本与 define 版本声明。

全项目级变化（SV 扩展、GF/CP/BE/BS/RELSPEC 新增、MO 退役、IS 调整）见 [[10_版本差异_v3.3与v3.4]]；TA 与这些域无直接结构关系。

## 相关笔记

- [[00_SDTM教程总索引]]
- [[03_域的分类与数据集结构]]
- [[04_变量角色与Core属性]]
- [[05_变量命名与派生规则]]
- [[TE_试验元素]]
- [[TS_试验汇总]]
- [[TV_试验访视]]
- [[DM_人口学]]
- [[SE_受试者元素]]
- [[SV_受试者访视]]
- [[TI_入排标准]]
- [[SUPP_补充限定]]
- [[RELREC_记录关系]]
- [[09_DefineXML与Pinnacle21]]
- [[10_版本差异_v3.3与v3.4]]
