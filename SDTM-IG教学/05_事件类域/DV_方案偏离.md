---
title: DV 方案偏离（Protocol Deviations）
tags:
  - SDTM
  - SDTMIG34
  - 事件类
  - DV
category: 事件类域
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
related:
  - "[[00_SDTM教程总索引]]"
  - "[[DS_处置]]"
  - "[[IE_未满足入排标准]]"
  - "[[AE_不良事件]]"
  - "[[SUPP_补充限定]]"
  - "[[RELREC_记录关系]]"
created: 2026-12-06
---

# DV 方案偏离（Protocol Deviations）

> 一句话：DV 收集“研究过程中实际发生的方案偏离/违背”，一条偏离一行；它只放**收集到的**偏离，不放分析阶段推导出来的偏离，也不放入排筛选失败。
>
> 读者定位：零基础。读完能判断一条偏离该进 DV 还是 IE/DS，能看懂 DV 的变量表，能写出日期、类别、编码都合规的记录。

分类：事件类域 ｜ 总索引：[[00_SDTM教程总索引]] ｜ 相关：[[DS_处置]]、[[IE_未满足入排标准]]、[[AE_不良事件]]、[[SUPP_补充限定]]、[[RELREC_记录关系]]

---

## 1. 用途与适用场景

DV（Protocol Deviations，方案偏离）是 Events 类中专门记录**方案违背/偏离**的域。它回答：

- 偏离了什么（`DVTERM`、`DVDECOD`）；
- 属于哪一类（`DVCAT`、`DVSCAT`）；
- 什么时候发生（`DVSTDTC`，必要时 `DVENDTC`）；
- 发生在哪个 Epoch（`EPOCH`）。

**什么时候用 DV**：

- 受试者随机后或首次给药后，实际发生的、由研究者/监查员收集并记录的方案偏离。
- 例如：IVRS 未做剂量呼叫、访视 3 剂量低于方案规定、使用了禁用的合并用药、服用了方案禁止的药物、未按方案做某项检查。
- 方案规定“首次给药后违反入排标准属于方案违背”时，这类事件也进 DV。

**什么时候不用 DV**：

- **入排标准未满足**：筛选期“不符合某条入排标准”进 [[IE_未满足入排标准]]。IE 记录的是“未满足标准”这一发现，DV 记录的是“研究过程中发生的偏离”。
- **研究处置结果**：因重大偏离退出研究，退出本身进 [[DS_处置]]（如 `DSDECOD = PROTOCOL VIOLATION`）；偏离本身仍在 DV。
- **不良事件**：偏离导致 AE，AE 进 [[AE_不良事件]]；DV 只记录偏离。
- **分析阶段推导的偏离**：例如统计师根据数据发现的“访视窗超窗”，如果方案/监查流程没有把它作为“收集的偏离”记录，就不应凭空造 DV 记录。DV 是**收集**域，不是**推导**域。
- 医疗接触进 [[HO_医疗接触]]，既往病史进 [[MH_病史]]。

**DV、IE、DS 三者对照**

| 维度 | DV | IE | DS |
|---|---|---|---|
| 记录什么 | 研究过程中实际发生的方案偏离 | 筛选期未满足的入排标准 | 受试者的研究状态/里程碑 |
| 典型例子 | 访视 3 剂量低于方案、使用禁用合并药 | 不符合入选标准第 3 条 | 随机、完成、退出、失访、死亡 |
| 时间范围 | 通常随机/首剂后 | 筛选期 | 全研究期 |
| 与“方案”的关系 | 违反方案执行要求 | 未达到入组条件 | 按方案定义的流程状态 |
| 是否可放严重程度 | 不建议，规范表无 `--SEV` | 通常不需要 | 不需要 |
| 关联方式 | 可 RELREC 关联 DS/AE/CM | 可与 DM 的筛败标志配合 | 可 RELREC 关联 DV/AE |

实际项目中最常见的错误是把三者混成一个“方案问题”大域：筛败写进 DV、退出写进 DV、AE 后果也写进 DV。正确做法是先问“这是入组条件、执行偏离，还是研究状态”，再决定进 IE、DV 还是 DS。三者的记录可以互相关联，但不能互相替代。

> **零基础提示：DV 与 IE 的分工，看“什么时候、什么问题”。**
> 筛选期“这个人不符合入选标准第 3 条”，进 IE；入组后“这个人第 5 次访视没按方案做”，进 DV。两者的共同点是“没按方案来”，但 IE 针对入排条件，DV 针对研究执行过程。方案若规定“给药后违反入排也算偏离”，才把该事件放 DV。

---

## 2. 数据集结构

| 项目 | 内容 |
|---|---|
| 所属类别 | Events（事件类域） |
| 数据集文件 | `dv.xpt` |
| 数据集 Label | Protocol Deviations |
| 数据集版本 | SDTMIG 3.4（对应 SDTM 2.0） |
| 结构（one record per …） | **One record per protocol deviation per subject**（每个受试者的每条方案偏离一行） |
| Key 变量 | `STUDYID, USUBJID, DVTERM, DVSTDTC`（取自 v3.4 structures.txt） |
| 是否有 `--SEQ` | **有**，`DVSEQ` 为 Req，受试者内唯一 |
| 典型记录量级 | 取决于研究复杂度；一般几条到几十条/受试者，简单研究可能很少 |
| 排序 | 通常按 `USUBJID, DVSEQ` 或 `USUBJID, DVSTDTC` |
| 变量前缀 | `DV` |

**什么进 DV、什么不进**：

- 进：随机/首剂后收集到的方案偏离、方案违背、禁用合并用药、给药/访视/检查未按方案执行。
- 不进：筛选期入排未满足（IE）、退出处置（DS）、AE 本身、分析阶段推导的偏离、医疗接触（HO）。

DV 不是每个研究都必须有记录，但一旦有偏离，就应该用标准结构提交；是否收集、收集到什么粒度，由方案和监查计划决定。

---

## 3. 变量逐个说明

以下按 v3.4 规范表顺序列出 **全部 16 个变量**，包括全部 `Perm` 变量。

### 3.1 标识类（Identifier）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| STUDYID | Study Identifier | Char | Identifier | Req | 研究编号 | 全研究统一 |
| DOMAIN | Domain Abbreviation | Char | Identifier | Req | 固定 `DV` | 本域缩写 |
| USUBJID | Unique Subject Identifier | Char | Identifier | Req | 全研究唯一 | 与 DM 一致 |
| DVSEQ | Sequence Number | Num | Identifier | Req | 任意有效数字 | 受试者内唯一 |
| DVREFID | Reference ID | Char | Identifier | Perm | 自由文本 | 内部/外部参考号 |
| DVSPID | Sponsor-Defined Identifier | Char | Identifier | Perm | 自由文本 | 申办方自定义标识，如 CRF 行号 |

### 3.2 主题、编码与分组类

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| DVTERM | Protocol Deviation Term | Char | Topic | Req | 自由文本 | 偏离标准的原文描述，DV 的 Topic，必须有值 |
| DVDECOD | Protocol Deviation Coded Term | Char | Synonym Qualifier | Perm | `*` | 偏离的标准编码术语 |
| DVCAT | Category for Protocol Deviation | Char | Grouping Qualifier | Perm | `*` | 偏离大类 |
| DVSCAT | Subcategory for Protocol Deviation | Char | Grouping Qualifier | Perm | `*` | 偏离子类 |

### 3.3 时间类（Timing）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| TAETORD | Planned Order of Element within Arm | Num | Timing | Perm | 整数 | 偏离发生时所在元素的计划顺序 |
| EPOCH | Epoch | Char | Timing | Perm | `(EPOCH)` | 偏离发生所属试验阶段 |
| DVSTDTC | Start Date/Time of Deviation | Char | Timing | Perm | ISO 8601 | 偏离开始日期/时间 |
| DVENDTC | End Date/Time of Deviation | Char | Timing | Perm | ISO 8601 | 偏离结束日期/时间 |
| DVSTDY | Study Day of Start of Deviation Event | Num | Timing | Perm | 整数，无 0 | 偏离开始日相对 `RFSTDTC` 的研究日 |
| DVENDY | Study Day of End of Deviation Event | Num | Timing | Perm | 整数，无 0 | 偏离结束日相对 `RFSTDTC` 的研究日 |

### 3.4 易混变量补充

- **`DVTERM` vs `DVDECOD`**：`DVTERM` 是原始描述，Req；`DVDECOD` 是标准化后的编码术语，Perm。源表示例中 `DVTERM` 是 `IVRS PROCESS DEVIATION - NO DOSE CALL PERFORMED.`，`DVDECOD` 是 `TREATMENT DEVIATION`。不能只填编码而丢掉原文。
- **`DVCAT` vs `DVSCAT`**：`DVCAT` 是偏离大类（如 `TREATMENT`、`SAFETY`、`CONSENT`），`DVSCAT` 是子类（如 `DOSE`、`VISIT`）。两者都用于分组，不用于替代 `DVDECOD`。
- **`DVSTDTC` vs `DVENDTC`**：偏离可以是一个时间点（一次漏做访视），也可以持续一段（连续多天使用禁用药物）。时间点只填 `DVSTDTC`；持续偏离才填 `DVENDTC`。**这两个变量在规范表里都是 `Perm`，不是 `Exp`**，所以没有“必须填开始日期”的硬性要求，但项目通常应尽量收集。
- **`DVSTDY` vs `DVENDY`**：分别基于 `DVSTDTC`、`DVENDTC` 计算，规则同其他 `--DY`。
- **DV 没有 `--SEV`、`--SER`**：规范表没有严重程度/严重性变量，Assumptions 也明确列出这些 Qualifier “generally not used in DV”。不要给 DV 加 `DVSEV`、`DVSER`；偏离的医学后果应放到 AE 或其他域。

---

## 4. 关键派生规则

1. **只记录“收集到的偏离”**：DV 的数据来源应是 CRF、监查报告、方案偏离日志等实际收集渠道，而不是统计编程阶段从数据中推导出来的“疑似偏离”。推导出的偏离若需要提交，应由临床/监查团队确认并补录。
2. **记录粒度**：一条偏离一条记录。若同一次访视同时发生“剂量错误”和“未做检查”，按项目定义拆成两条或合并为一条并在 `DVTERM` 描述；但编码和类别要能对应。
3. **`DVTERM` 必填**：写清“违反了哪条方案要求、具体表现是什么”，不要只写 `DEVIATION`。原文可以是英文或项目规定语言，但要可追溯。
4. **`DVDECOD` 映射**：按项目/申办方 CT 把 `DVTERM` 归到标准术语，如 `TREATMENT DEVIATION`、`SUBJECT NOT WITHDRAWN AS PER PROTOCOL`、`SELECTION CRITERIA NOT MET`、`EXCLUDED CONCOMITANT MEDICATION`、`PROHIBITED MEDS`。若没有合适标准术语，`DVDECOD` 可空，但不要编造未声明的 CT。
5. **`DVCAT`/`DVSCAT` 的分类**：按偏离性质分组，如治疗相关、访视/程序相关、知情相关、安全性相关。分类应事先定义，不能与 `DVDECOD` 完全重复。
6. **时间语义**：`DVSTDTC` 记录偏离实际发生/开始的时间，不是发现时间、也不是录入时间。例如“访视 3 剂量 <15 mg”发生在访视 3 当天，就填访视 3 的日期；即使监查员两周后才记录。
7. **日期格式与部分日期**：ISO 8601；只知道年月就写 `2024-03`，不知道日不要补 `01`。部分日期无法计算研究日。
8. **研究日**：`DVSTDY = DVSTDTC - RFSTDTC`，`DVENDY = DVENDTC - RFSTDTC`；`RFSTDTC` 当天为 1，前一天为 -1，没有 0；`RFSTDTC` 为空（筛败/未治疗）时不计算。
9. **`EPOCH`/`TAETORD` 按 `DVSTDTC`**：偏离开始属于哪个 Epoch，就填哪个；不要按发现日期或结束日期判断。
10. **与 DS 的分工**：偏离导致退出/停药时，DS 记录处置（`DSCAT = DISPOSITION EVENT`、`DSDECOD = PROTOCOL VIOLATION` 等），DV 记录偏离本身。两者可以时间不同：DV 发生在前，DS 的退出决定在后。
11. **与 IE 的分工**：筛选期未满足入排标准进 IE；若方案规定“首剂后违反入排标准属于偏离”，该事件进 DV，并可另在 IE 中保留原始筛选发现（按项目规则）。
12. **不要加严重程度/严重性**：DV 是“是否违反方案”的记录，不是“偏离有多严重”的医学评价。若偏离导致 AE，医学严重程度在 AE 中表达。
13. **补充信息进 SUPPDV**：偏离的详细描述、纠正措施、是否重大偏离等规范表没有的信息，放 SUPPDV；关联键为 `RDOMAIN = DV`、`IDVAR = DVSEQ`。
14. **是否“重大偏离”**：v3.4 DV 规范表没有专门变量；若项目需要区分 major/minor，应在 `DVCAT`/`DVSCAT` 或 SUPPDV 中表达，并在 define 中声明。

**关于“重大偏离”的实操建议**：ICH E3 要求描述“重大方案偏离”，但 SDTM 并不提供一个叫 `DVMAJOR` 的标准变量。项目常见做法有三种：一是把 major/minor 放进 `DVCAT`（如 `MAJOR PROTOCOL DEVIATION` / `MINOR PROTOCOL DEVIATION`）；二是用 `DVSCAT` 区分；三是放 SUPPDV 的 `QNAM`。无论选哪种，都要在 define 和 cSDRG 中写清定义，并且不能把“重大”当成医学严重程度——重大偏离可以没有 AE，AE 也不一定构成重大偏离。裁定“是否重大”通常由医学/监查/统计共同完成，编程不应自行推导。

---

## 5. 与其他域的关系

- **与 [[DS_处置]]**：最容易被混淆的一对。DV 记录“违反方案的事件”，DS 记录“受试者的研究状态/处置”。因偏离退出研究时，两边都有记录，但含义不同；需要精确关联时用 [[RELREC_记录关系]]。
- **与 [[IE_未满足入排标准]]**：IE 记录筛选期未满足的入排条件；DV 记录研究过程中实际发生的偏离。两者不要互相替代。
- **与 [[AE_不良事件]]**：偏离导致 AE 时，AE 记录事件，DV 记录偏离；AE 的严重性/因果性不能塞进 DV。
- **与 [[EX_暴露]]**：剂量偏离/给药错误会在 EX 的给药记录和 DV 的偏离记录中同时体现；EX 是“实际给了多少”，DV 是“这违反了方案哪条”。
- **与 [[CM_合并用药]]**：使用禁用合并用药时，CM 记录药物，DV 记录“使用了方案禁止的药物”这一偏离。
- **与 [[HO_医疗接触]]**：偏离导致住院时，HO 记录医疗接触，DV 记录偏离本身。
- **与 [[SUPP_补充限定]]（SUPPDV）**：重大偏离标志、纠正措施、详细说明等放 SUPPDV。
- **与 [[RELREC_记录关系]]**：DV 与 DS、DV 与 AE、DV 与 CM 的对应关系可用 RELREC 表达。

**偏离的发现渠道要在 cSDRG 写清**：DV 的数据可能来自 CRF 的“方案偏离”页、监查报告、中心自查、中央统计核查等。不同渠道的“发现时间”和“发生时间”不同，甚至同一偏离会被多次记录后合并。提交时应保留一条主记录，`DVTERM` 描述最终确认的偏离，`DVSTDTC` 用发生日；若需要追踪发现/确认过程，把发现日、发现人、纠正措施放 SUPPDV，而不是再造一条 DV 记录。审阅者关心的是“偏离实际发生了什么、何时发生”，不是监查员何时填表。把发现日和发生日分开，能避免时间线被误读。

---

## 6. 完整示例记录

下面演示受试者 `ABC-001-001` 的 5 条方案偏离。假设 `RFSTDTC = 2024-03-01`。

| STUDYID | DOMAIN | USUBJID | DVSEQ | DVTERM | DVDECOD | DVCAT | DVSCAT | EPOCH | DVSTDTC | DVENDTC | DVSTDY | DVENDY |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| ABC-001 | DV | ABC-001-001 | 1 | IVRS PROCESS DEVIATION - NO DOSE CALL PERFORMED | TREATMENT DEVIATION | TREATMENT | DOSE | TREATMENT | 2024-03-08 |  | 8 |  |
| ABC-001 | DV | ABC-001-001 | 2 | VISIT 3 DOSE <15 MG | TREATMENT DEVIATION | TREATMENT | DOSE | TREATMENT | 2024-03-15 |  | 15 |  |
| ABC-001 | DV | ABC-001-001 | 3 | DRUG XXX ADMINISTERED DURING STUDY TREATMENT PERIOD | EXCLUDED CONCOMITANT MEDICATION | TREATMENT | CONCOMITANT MEDICATION | TREATMENT | 2024-03-20 | 2024-03-27 | 20 | 27 |
| ABC-001 | DV | ABC-001-001 | 4 | MISSED SCHEDULED VISIT 4 | VISIT DEVIATION | VISIT | MISSED VISIT | TREATMENT | 2024-04-01 |  | 32 |  |
| ABC-001 | DV | ABC-001-001 | 5 | TOOK ASPIRIN | PROHIBITED MEDS | TREATMENT | CONCOMITANT MEDICATION | FOLLOW-UP | 2024-06-05 |  | 97 |  |

**这个例子在演示什么**：

- 行 1–2：治疗相关偏离。`DVTERM` 保留原始描述，`DVDECOD` 归到 `TREATMENT DEVIATION`；两条都是时间点，只填 `DVSTDTC`。
- 行 3：使用禁用合并用药，持续了一周，所以 `DVENDTC` 有值，`DVENDY` 也随之计算。`DVSCAT` 把“合并用药”与“剂量”区分开。
- 行 4：漏访视，属于访视类偏离；`DVCAT`/`DVSCAT` 与行 1–3 不同，便于汇总。
- 行 5：随访期服用了方案禁止的阿司匹林，`EPOCH = FOLLOW-UP`，说明偏离不只发生在治疗期。
- 本例没有任何 `--SEV`/`--SER` 变量；如果这些偏离导致 AE，应在 AE 中单独记录，而不是塞进 DV。

---

## 7. 常见错误与 Pinnacle 21 常报问题

1. **把入排未满足写进 DV**：筛选期不符合入选标准应进 IE；DV 不是筛选失败的垃圾桶。
2. **把分析推导的偏离当收集数据**：统计编程从数据里“发现”的偏离直接写入 DV，但没有临床/监查确认。DV 应是收集域。
3. **`DVTERM` 为空**：Topic 缺失，只剩一个编码值，无法追溯到底违反了什么。
4. **`DVTERM` 写成 `DEVIATION` 或 `PROTOCOL VIOLATION`**：太笼统，无法判断具体问题；应写清“哪条方案要求、什么表现”。
5. **`DVDECOD` 不在声明的 CT 中**：自定义值未写进 define，或大小写/空格与 codelist 不一致。
6. **`DVSTDTC` 用了发现日期或录入日期**：偏离发生日与监查发现日不同；`DVSTDTC` 应填发生日。
7. **日期非 ISO 8601 或被补全**：`2024/03/08`、`08-MAR-2024`，或只知道月份却补成 `2024-03-01`。
8. **`DVENDTC` 早于 `DVSTDTC`**：持续偏离的结束日不能早于开始日。
9. **`DVSTDY` 出现 0 或算错**：`DVSTDTC = RFSTDTC` 应为 1；P21 常见提示大意是“--DY 与日期不一致”。
10. **`EPOCH` 与 `DVSTDTC` 不匹配**：偏离发生在随访期却填 `TREATMENT`，或随机前的事件填了 `TREATMENT`。
11. **给 DV 加 `DVSEV`/`DVSER`**：规范表没有这两个变量，Assumptions 也明确不用于 DV。P21 常见提示大意是“变量不在标准中”。
12. **DV 与 DS 重复**：同一件事既作为 DV 偏离又作为 DS 处置，且没有区分“事件”和“状态”，导致数量重复。
13. **`DVCAT`/`DVSCAT` 与 `DVDECOD` 完全重复**：分类没有提供额外信息，只是为了填而填。
14. **`DVSEQ` 重复或缺失**：Key 不唯一；P21 常见提示大意是“记录不唯一”。
15. **SUPPDV 关联键错**：`RDOMAIN = DV` 但 `IDVAR`/`IDVARVAL` 不是 `DVSEQ`，无法挂回父记录。
16. **把“重大偏离”硬编码进 `DVDECOD`**：v3.4 没有专门的 major/minor 变量；如需要，应在分类或 SUPPDV 中表达并声明。

---

## 8. v3.4 与 v3.3 差异（对照）

**v3.4 基线**：DV 在 SDTMIG v3.4（对应 SDTM v2.0）中仍是“每个受试者的每条方案偏离一行”，结构为“One record per protocol deviation per subject”，Key 为 `STUDYID, USUBJID, DVTERM, DVSTDTC`，共 **16 个变量**；`DVTERM` 为 Topic，`DVCAT`/`DVSCAT` 为分组，`DVSTDTC`/`DVENDTC` 为时间。

v3.4 与本域 v3.3 的变量集/结构一致；差异仅在 CT 版本与 define 的版本声明（SDTMIG 3.4 / SDTM 2.0）。

**从 3.3 升级到 3.4 的动作**：无需改变量结构，复核项目自定义的 `DVDECOD` 术语集与 `DVCAT`/`DVSCAT` 分类，define 声明 SDTMIG 3.4 / SDTM 2.0。全项目级差异见 [[10_版本差异_v3.3与v3.4]]。

---

## 相关笔记

- [[00_SDTM教程总索引]]
- [[03_域的分类与数据集结构]]
- [[04_变量角色与Core属性]]
- [[05_变量命名与派生规则]]
- [[06_日期时间与ISO8601]]
- [[07_受控术语与编码]]
- [[DS_处置]]
- [[IE_未满足入排标准]]
- [[AE_不良事件]]
- [[CM_合并用药]]
- [[EX_暴露]]
- [[SUPP_补充限定]]
- [[RELREC_记录关系]]
- [[09_DefineXML与Pinnacle21]]
- [[10_版本差异_v3.3与v3.4]]
