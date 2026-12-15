---
title: SE 受试者元素（Subject Elements）
tags:
  - SDTM
  - SDTMIG34
  - 特殊用途域
  - SE
category: 特殊用途域
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
related:
  - "[[00_SDTM教程总索引]]"
  - "[[DM_人口学]]"
  - "[[TA_试验臂]]"
  - "[[TE_试验元素]]"
  - "[[SV_受试者访视]]"
  - "[[SUPP_补充限定]]"
created: 2026-12-06
---

# SE 受试者元素（Subject Elements）

> 一句话：SE 按时间顺序记录**这个受试者实际走过了哪些 Element**、每个 Element 从什么时候开始到什么时候结束；它把 TA/TE 定义的“计划路径”落到每个受试者身上，是判断“某条观测发生在哪个治疗阶段”的时间骨架。v3.4 另加 `SESTDY`/`SEENDY`，把 Element 起止直接换算到统一的研究日轴上。
>
> 读者定位：零基础。读完能分清 Element / Epoch / Arm / Visit，能看懂 SE 的 13 个变量，能由 SE 推出 DM 的 `ACTARMCD`，能处理 `UNPLAN` 元素，并会计算 `SESTDY`/`SEENDY`。

分类：特殊用途域 ｜ 总索引：[[00_SDTM教程总索引]] ｜ 相关：[[DM_人口学]]、[[TA_试验臂]]、[[TE_试验元素]]、[[SV_受试者访视]]

---

## 1. 用途与适用场景

SE 是 **Special Purpose** 域，回答的问题是：**“这个受试者实际是按什么顺序走过试验的各个阶段？”**

在 SDTM 的试验设计模型里：

- [[TE_试验元素]] 定义研究里所有“Element”（元素）——Screen、Run-in、Placebo、Drug A、Washout、Follow-up 等，每个 Element 有 `ETCD`、`ELEMENT` 以及开始/结束规则 `TESTRL`/`TEENRL`/`TEDUR`。
- [[TA_试验臂]] 定义每个 Arm（试验臂）由哪些 Element 按什么顺序组成，用 `TAETORD` 表示计划顺序，用 `EPOCH` 表示所属的试验阶段。
- **SE 则记录每个受试者实际经过的 Element 序列和起止时间**。

**什么时候用 SE：**

- 几乎所有研究都建议提交 SE。IG 的原话是“Submission of the Subject Elements dataset is strongly recommended”，因为它让审阅者能把每一条观测放回受试者的试验进程里。
- 尤其适合**多治疗期研究**，例如交叉试验（crossover）、多阶段给药、诱导期+维持期、blinded treatment + open-label treatment 等。
- 当需要判断“某条 AE/LB/VS 发生在 Screen、Treatment 1 还是 Follow-up”时，用 SE 的 `SESTDTC`/`SEENDTC` 与观测的 `--DTC` 比较即可。
- 需要推算“Day within Element”“Day within Epoch”时，以 SE 的 Element 起点为锚点；v3.4 可直接用 `SESTDY`/`SEENDY`（相对 `RFSTDTC` 的研究日）。

**什么时候不用 SE / 不能用 SE 表达：**

- **访视**：受试者某天来医院做检查，是 Visit，进 [[SV_受试者访视]]，不是 Element。
- **处置事件**：筛选、随机、首次给药、完成、退出、失访是 disposition，进 [[DS_处置]]。SE 的 Element 可能与这些事件有重叠（例如 Screen 从知情同意开始），但 SE 记录的是“时间段”，DS 记录的是“事件点”。
- **每次给药/每次暴露**：进 [[EX_暴露]] 或 [[EC_按收集方式记录的暴露]]；SE 只把一段治疗期概括成一个 Element。
- **计划路径本身**：计划进 TA/TE，SE 只记录实际发生的路径。

> **零基础提示：Element、Epoch、Arm、Visit 到底怎么分？**
> - **Arm（试验臂）**：受试者被分配到的治疗组，例如“Drug A”“Placebo”“IV-ORAL”。它是“组”的概念。
> - **Element（元素）**：构成试验的、可重复使用的时间块，例如 Screen、Placebo、Drug A、Washout、Follow-up。它回答“这段时间在做什么”。
> - **Epoch（阶段）**：从整个试验角度看的时间阶段，例如 Screening、Treatment 1、Treatment 2、Follow-up。一个 Arm 里的 Element 会映射到 Epoch；同一个 Element 可能出现在不同 Epoch。
> - **Visit（访视）**：一次临床接触，例如 Screening、Day 1、Week 4。访视是“点/短窗口”，Element 是“连续时间段”。
> - **Study Cell**：Arm × Epoch 的组合，是试验设计矩阵里的一个格子。
> - **Subject Element（SE 的一行）**：某个受试者实际经过的一个 Element，带自己的起止日期时间。
>
> 最容易混的是 **Element 与 Epoch**：交叉试验里，“Treatment effect”来自 Element（Placebo / 5 mg / 10 mg），“Period effect”来自 Epoch（第 1 / 第 2 个治疗期）。SE 同时有 `ETCD`（Element）和 `EPOCH`（Epoch），就是让你能区分这两层。

---

## 2. 数据集结构

| 项目 | 内容 |
|---|---|
| 所属类别 | Special Purpose（特殊用途域） |
| 数据集文件 | `se.xpt` |
| 数据集 Label | Subject Elements — Special Purpose, Version 3.4 |
| 结构（one record per …） | **One record per actual Element per subject**（每个受试者实际经过的每个 Element 一行） |
| Key | `STUDYID, USUBJID, ETCD, SESTDTC` |
| 是否有 `--SEQ` | **有**，`SESEQ` 为 Req，且必须与时间顺序一致 |
| 典型记录量级 | 平行设计通常每人 2～5 条（Screen、Treatment、Follow-up）；交叉/多阶段研究每人 6～20 条 |
| 排序 | 按 `USUBJID, SESEQ`（也就是按实际时间顺序）排序 |
| 变量前缀 | `SE` |

**一句话判断“什么进 SE、什么不进”**：**受试者实际经过的、有明确起止时间的一段“试验阶段”，进 SE；一次访视、一次给药、一个处置事件，都不直接进 SE。** SE 是“时间段”，不是“事件点”，也不是“观测值”。

SE 不是可选的“锦上添花”数据集。只要提交了 TA/TE，审阅者就会期待 SE，用来看实际执行与计划的差异；没有 SE，TA/TE 只是“计划”，无法回答“这个受试者实际怎么走的”。

---

## 3. 变量逐个说明

按 v3.4 规范表顺序列出全部 **13 个变量**。

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| STUDYID | Study Identifier | Char | Identifier | Req | 研究编号 | 全研究统一的研究标识 |
| DOMAIN | Domain Abbreviation | Char | Identifier | Req | 固定值 `SE` | 本域缩写 |
| USUBJID | Unique Subject Identifier | Char | Identifier | Req | 全研究唯一 | 受试者唯一标识，必须与 DM 一致 |
| SESEQ | Sequence Number | Num | Identifier | Req | 正整数 | 同一受试者内唯一；**必须与实际时间顺序一致**，比一般域的 `--SEQ` 要求更严 |
| ETCD | Element Code | Char | Topic | Req | 短代码，≤8 字符；计划外元素用 `UNPLAN` | Element 的短代码，必须与 TE/TA 中的 `ETCD` 对应 |
| ELEMENT | Description of Element | Char | Synonym Qualifier | Perm | 如 `Screen`、`Drug A`、`Follow-up` | Element 的名称；`ETCD = UNPLAN` 时应为空 |
| TAETORD | Planned Order of Element within Arm | Num | Timing | Perm | 整数 | 该 Element 在受试者**所属 Arm 的计划序列**中的顺序号；不是实际顺序 |
| EPOCH | Epoch | Char | Timing | Perm | C99079（EPOCH） | 该 Element 所属的试验阶段，如 `SCREENING`、`TREATMENT 1`、`FOLLOW-UP` |
| SESTDTC | Start Date/Time of Element | Char | Timing | Req | ISO 8601 datetime or interval | Element 开始日期时间；**不能为空**，但可以是部分日期 |
| SEENDTC | End Date/Time of Element | Char | Timing | Exp | ISO 8601 datetime or interval | Element 结束日期时间；与下一个 Element 的 `SESTDTC` 相同 |
| SESTDY | Study Day of Start of Element | Num | Timing | Perm | 整数，无 0 | **元素开始研究日**：由 `SESTDTC` 相对 DM 的 `RFSTDTC` 计算（参考日当天为 1，之前为负，无 0） |
| SEENDY | Study Day of End of Element | Num | Timing | Perm | 整数，无 0 | **元素结束研究日**：由 `SEENDTC` 相对 `RFSTDTC` 计算；`SEENDTC` 为空或部分日期时留空 |
| SEUPDES | Description of Unplanned Element | Char | Synonym Qualifier | Perm | 自由文本 | 仅当 `ETCD = UNPLAN` 时填写，描述发生了什么计划外情况 |

> **本域 v3.4 新增变量**：`SESTDY`、`SEENDY`。二者把 Element 的实际起止日期换算成相对 `RFSTDTC` 的研究日，便于与其他域的 `--DY` 直接比较，也便于判断“某条观测落在 Element 的第几天”。它们都是派生变量（Perm），不影响 SE 原有的“时间段”结构。

### 易混变量补充

- **`ETCD` 与 `ELEMENT`**：`ETCD` 是短代码（≤8 字符），用于程序匹配；`ELEMENT` 是完整名称。**千万不要把 `ELEMENT` 当代码用**。TE 里 `ELEMENT` 是 Req，但在 SE 里 `ELEMENT` 是 Perm——因为 `ETCD = UNPLAN` 时它必须为空，用 `SEUPDES` 描述。
- **`SESEQ` 与 `TAETORD`**：`SESEQ` 是**实际顺序**（1、2、3…，按 `SESTDTC` 排）；`TAETORD` 是**计划顺序**（来自 TA）。受试者按计划走时两者通常一致；一旦顺序偏离，两者就会不同。
- **`ETCD = UNPLAN` 的三条硬规则**：`ELEMENT` 必须为空；`SEUPDES` 应填写；`TAETORD` 必须为空。
- **`EPOCH` 与 `ELEMENT`**：`EPOCH` 是阶段（Screening、Treatment 1），`ELEMENT` 是元素（Screen、Drug A）。一个 Epoch 可以包含多个 Element，一个 Element 也可能出现在多个 Epoch。不要用 `EPOCH` 代替 `ETCD`。
- **`SESTDTC` 与 `SEENDTC`**：`SESTDTC` 是 **Req**，这是 SE 的特殊之处——既然知道受试者经过了这个 Element，就一定知道（哪怕是粗略地知道）它什么时候开始。允许只有年、或只有年月，但**不能为空**。
- **`SESTDY`/`SEENDY` 与 `--DY` 规则**：以 `RFSTDTC` 为第 1 天，之前为负数，没有 0；日期只有年或年月时不计算。
- **`SEUPDES` 与 `--TERM`**：`SEUPDES` 不是 Element 的名称，而是“计划外元素发生了什么”的描述；不要用它装 Element 名称，也不要在计划内 Element 上填它。

**允许增加的变量**：IG 允许向 SE 增加 `--GRPID`、`--REFID`、`--SPID` 等 Identifier 变量。增加 Timing 变量要谨慎：`--DTC`/`--DY` 在事件类和干预类域里表示“数据收集日期/研究日”，而 SE 的起止日期是从别处推导出来的“二次使用”；`--DUR` 只有在 Element 持续时间是**直接收集**时才能加；`--TPT` 系列不适合 SE，因为 SE 的主题是 Element。

---

## 4. 关键派生规则

1. **记录何时创建**：受试者实际经过一个 Element，就建一条 SE。第一个 Element 通常从知情同意（Screen）开始；最后一个 Element 通常是 Follow-up、提前终止后的随访，或死亡前的最后阶段。筛选失败者通常也有一条 `SCRN` 记录。
2. **起止日期来自“转换事件”**：SE 的日期不是随便填的，而是 TE 中 `TESTRL`（Element 开始规则）所描述的事件实际发生的日期。例如 `TESTRL = "First dose of study drug"`，那么该治疗 Element 的 `SESTDTC` 就是首次给药日期时间；上一个 Element 的 `SEENDTC` 也是这个时刻。
3. **第一个 `SESTDTC`**：按方案定义，通常是知情同意日期（Screen 开始），也可能是随机日期或首次给药日期。与 DM 的 `RFICDTC`、`RFSTDTC`、`RFXSTDTC` 要对得上。
4. **最后一个 `SEENDTC`**：通常是完成/退出/失访/死亡等最后接触时间，应与 DM 的 `RFENDTC`/`RFPENDTC`、DS 的完成/退出记录一致。
5. **无缝隙规则（最关键）**：Element 之间没有 gap，所以**前一个 Element 的 `SEENDTC` 必须等于后一个 Element 的 `SESTDTC`**。不能出现“上一个 3 月 1 日结束、下一个 3 月 3 日开始”这种空档；如果确实有一段时间不属于任何计划 Element，应把它表示为一个 `UNPLAN` Element。
6. **`SESEQ` 按时间顺序编号**：从 1 开始，严格按 `SESTDTC` 的先后排列。IG 特别强调，这个要求比一般域“只要唯一”更严格。
7. **`ETCD` 的映射**：SE 的 `ETCD` 必须来自 TE/TA 中已定义的 Element 代码，通常直接复制；`ELEMENT` 也应与 TE 中同一 `ETCD` 的 `ELEMENT` 一致。不要在 SE 里发明一个新的 `ETCD`，除非它是 `UNPLAN`。
8. **计划外 Element 的处理**：如果某段时间无法用任何计划 Element 表示，就建一个 `ETCD = "UNPLAN"` 的记录：`ELEMENT` 留空，`SEUPDES` 写清楚发生了什么，`TAETORD` 留空。`EPOCH` 由申办方决定填什么，并在 define 的 EPOCH 行说明决策方法。
9. **`TAETORD` 的填法**：只有当这个 Element 确实属于受试者**被分配 Arm 的计划序列**、且位置正确时才填。以下情况必须为空：`ETCD = UNPLAN`；受试者实际经过了某个 Element 但该 Element 不在其所属 Arm 的计划里；Element 虽在 TE 中有定义但在该 Arm 的顺序中被“放错位置”。
10. **`EPOCH` 的填法**：按计划走时，SE 的 `EPOCH` 应与 TA 中同一 Arm、同一 `TAETORD` 的 `EPOCH` 一致。计划外或偏离计划时，申办方要决定填什么，并把方法写在 define 中 SE 的 `EPOCH` 行。值应来自 `(EPOCH)` codelist。
11. **`SESTDY`/`SEENDY` 的派生（v3.4 新增）**：
    - `SESTDY = SESTDTC - RFSTDTC`，`SEENDY = SEENDTC - RFSTDTC`；
    - 参考日当天为第 1 天，之前为负，**没有 0**；
    - 若 `RFSTDTC` 缺失，或 `SESTDTC`/`SEENDTC` 只有年/年月，则不计算，留空；
    - 这两个值必须由日期计算得出，**不要手工填**，以免与 `SESTDTC`/`SEENDTC` 不一致。
12. **部分日期处理**：`SESTDTC` 不能为空，但可以只有年（`2024`）或年月（`2024-03`）。**不要为了“看起来完整”而擅自补日**；若起止日期精度不同，仍要保证逻辑上首尾相接。
13. **不要加“收集日期”类变量**：SE 的起止时间是推导出来的二次使用，不是 CRF 上直接收集的“某次访视日期”。因此通常不加 `--DTC`/`--DY` 来表示“这些 Element 日期是什么时候记录的”；也不加 `--TPT` 系列。

### 4.1 SE 如何决定 DM 的 `ACTARMCD`（写透）

DM 的 `ARMCD`/`ARM` 是**计划臂**，来自 TA，不随实际执行改变；`ACTARMCD`/`ACTARM` 是**实际臂**，要由 SE（以及 EX 等）推出的实际 Element 序列决定。常见情形有五类：

| 情形 | SE 表现 | DM 的 `ACTARMCD`/`ACTARM` | DM 的 `ARMNRS`/`ACTARMUD` |
|---|---|---|---|
| A. 完全按计划走 | Element 序列 = 所属 Arm 的计划序列 | 等于 `ARMCD`/`ARM` | 空 |
| B. 实际走的是另一个已定义 Arm 的序列 | 例如计划 `ORAL-IV`（OI），实际先 IV 后 ORAL（IO） | 填实际序列对应的 Arm，如 `IO`/`IV-ORAL` | 空（两对臂变量都有值） |
| C. 只完成了所属 Arm 的前几个 Element | 例如计划 IV-ORAL，只完成 IV 就退出 | **仍填所属 Arm**（`ARMCD`/`ARM`） | 空 |
| D. 接受了无法匹配任何计划 Arm 的计划外治疗 | 出现 `UNPLAN`，或治疗组合不在任何 Arm 中 | `ACTARMCD`/`ACTARM` **为空** | `ARMNRS = UNPLANNED TREATMENT`，`ACTARMUD` 描述实际情况 |
| E. 筛败/未治疗 | 可能只有 `SCRN`，没有治疗 Element | 空 | `SCREEN FAILURE` / `ASSIGNED, NOT TREATED` 等 |

关键点：

- **`ARMCD` 永远不变**。即使受试者实际吃错药，DM 的 `ARMCD`/`ARM` 仍是计划值。
- **情形 B 不是“计划外治疗”**。只要实际序列能在 TA 中找到对应的 Arm，就填那个 Arm 的 `ACTARMCD`，不要填 `ARMNRS`。
- **情形 C 仍是“按分配治疗”**。IG 示例只完成了 IV 就退出，`ACTARMCD` 仍填所属 Arm，不是空，也不是 `UNPLANNED TREATMENT`。
- **情形 D 才是真正的计划外**。实际治疗组合不匹配任何计划 Arm，于是 `ACTARMCD`/`ACTARM` 为空，`ARMNRS = UNPLANNED TREATMENT`，`ACTARMUD` 描述实际情况。
- **情形 D 的 SE 写法**：把吃错药的那段时间单独建成 `ETCD = UNPLAN` 的记录，`SEUPDES` 描述，`TAETORD` 留空；这样 SE 与 DM 的 `ARMNRS = UNPLANNED TREATMENT` 才能互相印证。
- 因此，做 DM 的 `ACTARMCD` 时，不能只看随机号，必须回看 SE 的实际 Element 序列；反过来说，SE 是 `ACTARMCD` 的“证据链”。

### 4.2 SE 与 TA/TE 的 `ETCD`/`ELEMENT` 关系（写透）

- **TE 是“Element 字典”**：每个唯一 Element 在 TE 中只出现一次，包含 `ETCD`、`ELEMENT`、`TESTRL`、`TEENRL`/`TEDUR`。SE 的 `ETCD` 必须能在这个字典里找到（`UNPLAN` 除外）。
- **TA 是“Arm 的 Element 序列”**：同一 Element 可以在多个 Arm、同一 Arm 的多个位置重复出现，所以 TA 中同一个 `ETCD` 可能出现多行。TA 用 `TAETORD` 区分“在这个 Arm 里是第几步”，用 `EPOCH` 说明这一步属于哪个阶段。
- **SE 是“受试者实际选中的 TA 路径”**：SE 的每条记录相当于从 TA 中“走”了一步。计划内 Element 的 `ETCD`、`ELEMENT`、`TAETORD`、`EPOCH` 应与 TA 对应行一致。
- **`ETCD` 是连接键，`ELEMENT` 是描述**：连接 SE 与 TE/TA 时用 `ETCD`，不要用 `ELEMENT` 做程序匹配。
- **同一 `ETCD` 在 Arm 中出现多次**：例如“Drug A → Rest → Drug A”，两个 Drug A 的 `TAETORD` 不同（如 2 和 4）。SE 中两次 Drug A 的 `TAETORD` 也要分别填 2 和 4。
- **`UNPLAN` 不在 TE 字典里**：它是 SE 专用的特殊值，表示“计划外元素”；此时 `ELEMENT` 必须为空，`TAETORD` 必须为空，用 `SEUPDES` 描述。

---

## 5. 与其他域的关系

- **与 [[DM_人口学]]**：
  - `USUBJID` 必须一致，SE 的每个受试者都要在 DM 有记录。
  - `ARMCD`/`ARM` 是计划臂，来自 TA；`ACTARMCD`/`ACTARM` 由 SE 的实际 Element 序列推出（见 4.1）。
  - `RFXSTDTC`（首次研究治疗）通常等于第一个治疗 Element 的 `SESTDTC`；`RFXENDTC`（末次研究治疗）通常等于最后一个治疗 Element 的 `SEENDTC`。
  - `RFSTDTC` 是研究参考期起点，`SESTDY`/`SEENDY` 以它为基准计算。
  - `RFENDTC`/`RFPENDTC` 应与最后一个 Element 的 `SEENDTC` 对齐。
  - 筛败者 DM 的 `ARMNRS = SCREEN FAILURE`，SE 通常只有 `SCRN` 一条。
- **与 [[TA_试验臂]]**：TA 提供 `ARMCD`、`TAETORD`、`ETCD`、`ELEMENT`、`EPOCH` 的计划值；SE 的 `TAETORD`、`EPOCH` 对计划内 Element 应与 TA 一致。
- **与 [[TE_试验元素]]**：TE 定义 `ETCD`/`ELEMENT` 以及 `TESTRL`/`TEENRL`/`TEDUR`；SE 的起止日期就是 `TESTRL` 描述的转换事件实际发生的日期。TE 与 TA 应同时提交。
- **与 [[SV_受试者访视]]**：访视与 Element 不是一一对应。一次访视可以跨 Element（例如 Day 1 访视从 Screen 跨到 Treatment），一个 Element 也可以包含多次访视。SV 记录“临床接触”的起止，SE 记录“试验阶段”的起止。
- **与 [[EX_暴露]]**：治疗 Element 的识别和起止日期通常来自 EX（首次/末次给药）。SE 把零散的给药记录概括成“治疗期”，DM 的 `RFXSTDTC`/`RFXENDTC` 再由 EX/SE 聚合。
- **与 [[EC_按收集方式记录的暴露]] / [[PR_操作与程序]]**：非研究药物的暴露、操作程序也可能标记 Element 的转换；具体哪个域提供转换日期，取决于 TE 的 `TESTRL` 定义。
- **与 [[DS_处置]]**：DS 记录筛选、随机、首次给药、完成、退出、失访、死亡等事件点；SE 的最后一条 `SEENDTC` 应与 DS 的完成/退出/死亡日期一致。DS 是“点”，SE 是“段”。
- **与 [[AE_不良事件]]**：用 AE 的 `AESTDTC` 与 SE 的 `SESTDTC`/`SEENDTC` 比较，可判断 AE 发生在哪个 Element/Epoch；SE 本身不记录 AE。
- **与 [[CO_评论]]**：对某个 Element 的补充说明可以放 CO，用 `RDOMAIN = "SE"`、`IDVAR = "SESEQ"` 挂到具体 SE 记录。
- **与 [[SUPP_补充限定]]**：SE 的非标准补充信息可放 SUPPSE，用 `IDVAR = "SESEQ"` 关联。
- **与 [[RELREC_记录关系]]**：通常不需要，因为 SE 与 TA/TE 通过 `ETCD`/`TAETORD` 就能关联。

---

## 6. 完整示例记录

下面演示两个受试者：`ABC-001-001` 按计划完成 Screen → Drug A → Follow-up；`ABC-001-007` 是交叉研究受试者，计划先 Drug A 后 Placebo，实际先 Placebo 后 Drug A。设 `RFSTDTC = 2024-03-01`，因此 `SESTDY`/`SEENDY` 以它为第 1 天。

| STUDYID | DOMAIN | USUBJID | SESEQ | ETCD | ELEMENT | TAETORD | EPOCH | SESTDTC | SEENDTC | SESTDY | SEENDY | SEUPDES |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| ABC-001 | SE | ABC-001-001 | 1 | SCRN | Screen | 1 | SCREENING | 2024-02-20 | 2024-03-01 | -10 | 1 | |
| ABC-001 | SE | ABC-001-001 | 2 | TRTA | Drug A | 2 | TREATMENT | 2024-03-01 | 2024-05-01 | 1 | 62 | |
| ABC-001 | SE | ABC-001-001 | 3 | FU | Follow-up | 3 | FOLLOW-UP | 2024-05-01 | 2024-05-15 | 62 | 76 | |
| ABC-001 | SE | ABC-001-007 | 1 | SCRN | Screen | 1 | SCREENING | 2024-02-25 | 2024-03-04 | -5 | 4 | |
| ABC-001 | SE | ABC-001-007 | 2 | PBO | Placebo | 3 | TREATMENT 1 | 2024-03-04 | 2024-03-11 | 4 | 11 | |
| ABC-001 | SE | ABC-001-007 | 3 | TRTA | Drug A | 2 | TREATMENT 2 | 2024-03-11 | 2024-03-18 | 11 | 18 | |

**这个例子在演示什么**：

- 行 1～3：`ABC-001-001` 按计划走，`SESEQ` 与 `TAETORD` 一致；相邻记录的 `SEENDTC` 与下一条 `SESTDTC` 完全相同（2024-03-01、2024-05-01），体现“Element 之间无缝隙”。
- `SESTDY`/`SEENDY` 由日期算出：筛选开始 `2024-02-20` 距 `RFSTDTC = 2024-03-01` 为 -10 天；治疗开始当天为 1；治疗结束 `2024-05-01` 为第 62 天。注意没有第 0 天。
- 行 4～6：`ABC-001-007` 的计划 Arm 是“Drug A → Placebo”（`TAETORD` 分别为 2、3），但实际先 Placebo 后 Drug A。于是 `SESEQ = 2` 的 Placebo 带 `TAETORD = 3`，`SESEQ = 3` 的 Drug A 带 `TAETORD = 2`，正好暴露“实际顺序 ≠ 计划顺序”。
- 行 5～6 的 `EPOCH` 按**实际顺序**填 `TREATMENT 1`、`TREATMENT 2`，因此 EPOCH 与 TA 中按计划顺序的 EPOCH 不完全对应；这种决策要写进 define。
- 这个受试者的 DM 应填：`ARMCD = AP`/`ARM = Drug A-Placebo`（计划），`ACTARMCD = PA`/`ACTARM = Placebo-Drug A`（实际），`ARMNRS` 为空。
- 如果受试者在双盲期吃错药、无法匹配任何 Arm，则应插入一条 `ETCD = UNPLAN`、`ELEMENT` 为空、`TAETORD` 为空、`SEUPDES` 有描述的记录；本表为控制行数未展示。

---

## 7. 常见错误与 Pinnacle 21 常报问题

1. **`SESTDTC` 为空**：SE 的 `SESTDTC` 是 Req，哪怕只知道年份也要填 `2024`；不能因为“日期没收集全”就留空。
2. **Element 之间有空档**：前一条 `SEENDTC = 2024-03-01`，后一条 `SESTDTC = 2024-03-03`。IG 明确说 Element 之间没有 gap，必须首尾相接；确实有空档就建 `UNPLAN`。
3. **`SESEQ` 不按时间顺序**：`SESEQ` 只是唯一，但顺序与 `SESTDTC` 不一致。SE 要求 `SESEQ` 与时间顺序一致。
4. **把 `TAETORD` 当实际顺序用**：受试者实际先 IV 后 ORAL，却把 `TAETORD` 也编成 1、2、3。`TAETORD` 是计划顺序，实际顺序由 `SESEQ` 和 `SESTDTC` 表达。
5. **给 `UNPLAN` 填了 `TAETORD`**：计划里没有这个 Element，`TAETORD` 必须为空。
6. **`ETCD = UNPLAN` 但 `ELEMENT` 不为空**：IG 要求此时 `ELEMENT` 为空。
7. **`ETCD = UNPLAN` 但没有 `SEUPDES`**：计划外元素必须说明发生了什么。
8. **`ETCD` 在 TE/TA 中找不到**：SE 用了 TE 没有的代码，或大小写不一致（`trta` vs `TRTA`）。
9. **`ELEMENT` 与 TE 不一致**：同一 `ETCD` 在 TE 里叫 `Drug A`，在 SE 里写成 `Drug A 50 mg`。
10. **`EPOCH` 值不在 CT 中**：如 `TREATMENT PERIOD 1`、`TREATMENT1`；应使用 `(EPOCH)` codelist 的 Submission Value。
11. **`ACTARMCD` 与 SE 矛盾**：SE 显示只接受了 Placebo，DM 的 `ACTARMCD` 却是 Drug A；或 SE 有 `UNPLAN` 治疗，DM 的 `ACTARMCD` 仍有值且 `ARMNRS` 为空。
12. **该空不空**：受试者筛败、根本没治疗，却给 `ACTARMCD` 填了值；或 `ACTARMCD` 为空但 `ARMNRS` 也为空。
13. **`SEENDTC` 早于 `SESTDTC`**：时间顺序错误，常见于日期时间格式混用。
14. **非 ISO 8601 日期**：`2024/03/01`、`01-MAR-2024`；必须是 `YYYY-MM-DD` 或带 `Thh:mm` 的 ISO 格式。
15. **擅自补全部分日期**：CRF 只收集到 `2024-03`，却在 SE 里写成 `2024-03-01`；这会造成虚假精度。
16. **给 SE 加了 `--DTC`/`--DY`/`--TPT` 等不合适的变量**：SE 的起止日期是推导的，不是“收集日期”；时间点支持变量也不适合 Element。
17. **治疗 Element 的首个 `SESTDTC` 与 EX 首次给药日期不一致**：会导致 `RFXSTDTC` 与 SE 对不上。
18. **有治疗记录但没有 SE**：SE 是 strongly recommended；如果受试者有 EX 却没有 SE，实际治疗期无法定位到 Element。
19. **（v3.4）`SESTDY`/`SEENDY` 缺失或未派生**：v3.4 起这两个变量应尽量填；若已填日期却整列为空，审阅者会认为派生未做。
20. **（v3.4）`SESTDY`/`SEENDY` 算错**：参考日当天写成 0（应为 1）、锚点不是 `RFSTDTC`、或改了日期却没重算研究日。
21. **（v3.4）`SEENDY` 早于 `SESTDY`**：与 `SEENDTC` 早于 `SESTDTC` 同源，多为跨日期格式或录入错误。
22. **（v3.4）部分日期仍硬算研究日**：`SESTDTC` 只有 `2024-03` 却给出 `SESTDY`，应留空。

---

## 8. v3.4 与 v3.3 差异（对照）

**v3.4 基线**：SE 在 SDTMIG v3.4（对应 SDTM v2.0）中仍是 one record per actual Element per subject，Key 为 `STUDYID, USUBJID, ETCD, SESTDTC`，共 **13 个变量**。`ETCD` 为 Topic、`SESTDTC` 为 Req、`SEENDTC` 为 Exp，`UNPLAN` 表示计划外元素；新增 `SESTDY`、`SEENDY` 两个派生研究日变量。

| 变化 | v3.3 | v3.4 | 影响 |
|---|---|---|---|
| 新增变量 | — | `SESTDY`、`SEENDY` | 可直接用研究日比较 Element 起止，无需每次现算 |
| 变量数 | 11 | 13 | spec 需补两列 |
| 结构 | one record per actual Element per subject | 同左 | 无变化 |
| 角色/Core | — | 两新增变量均为 Timing / Perm | 派生、可空 |
| CT | `(EPOCH)` | `(EPOCH)`（C99079） | 复核 CT 版本 |
| 数据集版本 | Version 3.3 | Version 3.4 | define 中版本声明改为 3.4 |

**从 3.3 升级到 3.4 的动作**：

1. 变量表补 `SESTDY`、`SEENDY`，并放在 `SEENDTC` 之后、`SEUPDES` 之前；
2. 实现派生：`SESTDY = SESTDTC - RFSTDTC`、`SEENDY = SEENDTC - RFSTDTC`，无 0 天，部分日期留空；
3. 复核 `(EPOCH)` 受控术语版本与 define 声明；
4. 保持 `UNPLAN` 记录 `TAETORD` 为空、`ELEMENT` 为空、`SEUPDES` 有说明的规则不变。

全项目级变化（SV 扩展、GF/CP/BE/BS/RELSPEC 新增、MO 退役、IS 调整等）见 [[10_版本差异_v3.3与v3.4]]；SV 的结构变化见 [[SV_受试者访视]]。

---

## 相关笔记

- [[00_SDTM教程总索引]]
- [[03_域的分类与数据集结构]]
- [[04_变量角色与Core属性]]
- [[05_变量命名与派生规则]]
- [[06_日期时间与ISO8601]]
- [[07_受控术语与编码]]
- [[DM_人口学]]
- [[TA_试验臂]]
- [[TE_试验元素]]
- [[TV_试验访视]]
- [[SV_受试者访视]]
- [[EX_暴露]]
- [[DS_处置]]
- [[AE_不良事件]]
- [[CO_评论]]
- [[SUPP_补充限定]]
- [[RELREC_记录关系]]
- [[09_DefineXML与Pinnacle21]]
- [[10_版本差异_v3.3与v3.4]]
