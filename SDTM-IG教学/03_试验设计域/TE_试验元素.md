---
title: TE 试验元素（Trial Elements）
tags:
  - SDTM
  - SDTMIG34
  - 试验设计域
  - TE
category: 试验设计域
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
related:
  - "[[00_SDTM教程总索引]]"
  - "[[TA_试验臂]]"
  - "[[SE_受试者元素]]"
  - "[[TS_试验汇总]]"
  - "[[TV_试验访视]]"
created: 2026-12-06
---

# TE 试验元素（Trial Elements）

> 一句话：TE 是试验设计的"元素字典"，每个元素只定义一次，写清它叫什么、从什么事件开始、在什么条件或固定时长后结束；TA 则反复引用这本字典来拼出各条臂。
>
> 读者定位：零基础。读完能判断"什么算一个元素"、能写出合格的 `TESTRL`/`TEENRL`、能解释为什么 TE 里没有 `EPOCH`、能说清 TE 与 SE 的边界。

分类：试验设计域 ｜ 总索引：[[00_SDTM教程总索引]] ｜ 相关：[[TA_试验臂]]、[[SE_受试者元素]]、[[TS_试验汇总]]、[[TV_试验访视]]、[[DM_人口学]]

> **零基础提示：TE 也不含受试者数据。**
> TE 描述的是"研究计划中有哪些元素、每个元素怎么开始和结束"，没有 `USUBJID`、没有实际日期。某位受试者实际在 2024-03-01 进入 Drug A 元素，这条事实属于 [[SE_受试者元素]]；TE 只规定"Drug A 元素从治疗期首剂开始、12 周后结束"。把"定义"和"发生"分开，是理解 TE 的关键。

## 1. 用途与适用场景

TE（Trial Elements）数据集包含 TA（Trial Arms）中出现的所有元素的定义。一个元素可能在 TA 中出现很多次——出现在多条臂、在同一条臂里重复、或两者兼有——但在 TE 中**只出现一次**。可以把它想成 CRF 的"模板页"：一本 CRF 有 87 页，但只有 23 种不同的模板页；TA 像 87 页，TE 像 23 种模板。

元素（Element）是"一段有目的的时间区间，并伴随与受试者相关的活动"。它有四个要点：

1. **有目的**：治疗、筛查、清洗、随访、休息、等待疾病发作，都可以是元素。
2. **有名字**：名字要描述这段时间在做什么，不能只写日历区间。"第 2 周到第 4 周"不是元素。
3. **有起点规则**：什么事件标志受试者进入这个元素，写在 `TESTRL`。
4. **有终点规则**：什么条件或固定时长标志离开，写在 `TEENRL` 或 `TEDUR`。

TE 的用途主要有三：

- **给 TA 提供元素定义**：TA 只写 `ETCD`/`ELEMENT`，真正的开始、结束规则在 TE。
- **给 SE 提供转换依据**：SE 的 `SESTDTC`/`SEENDTC` 就是按 TE 的 `TESTRL`/`TEENRL` 所描述的事件日期填的。
- **让审阅者理解"元素"粒度**：为什么化疗要拆成 Treatment 和 Rest，为什么随访是独立元素，都能从 TE 看出来。

**什么时候必须有 TE**：只要提交 TA，就应同时提交 TE；SE 也强烈建议提交，三者是一套。**什么时候不用**：TE 不放受试者实际经历的元素（去 SE）、不放访视安排（去 [[TV_试验访视]]）、不放 Epoch 与臂的对应（去 TA）。单臂研究同样需要 TE。

**一条判断标准**：如果一句话描述的是"所有走这条路的受试者都会经历的某个阶段，以及这个阶段怎么开始、怎么结束"，它属于 TE；如果描述的是"某位受试者在某天实际进入了这个阶段"，它属于 SE。

### 1.1 元素粒度是判断，不是公式

把试验时间切成几段，没有唯一正确答案，要看研究目的和将来怎么分析。以剂量滴定为例，至少有三种建法：

- 把每个固定剂量各建一个元素（如 1 周 5 mg、1 周 10 mg），再用一个可变长度的元素表示"达到目标剂量后的维持治疗"。适合需要逐剂量比较安全性或实验室指标的研究。
- 建一个"滴定元素"（长度可变）加一个"维持元素"（长度可变）。适合只关心"多久完成滴定"的研究。
- 只建一个元素，剂量由滴定决定。适合滴定过程很常规、分析上不关心的研究。

再如化疗的"治疗 + 休息"：既可以拆成 Treatment 和 Rest 两个元素，也可以合成一个元素。拆开能看清骨髓抑制恢复的过程，合并则更简洁。选择哪种，取决于审阅者是否需要逐周期看数据。无论怎么切，都要满足两条硬约束：元素之间没有空隙；开始或结束规则不同的两段，不能共用同一个 `ETCD`。

## 2. 数据集结构

| 项目 | 内容 |
|---|---|
| 所属类别 | Trial Design（试验设计域） |
| 数据集文件 | `te.xpt` |
| 数据集 Label | Trial Elements |
| 结构（one record per …） | One record per planned Element（每个计划元素一行） |
| Key | `STUDYID, ETCD` |
| 是否有 `--SEQ` | **没有**。设计域不设 `TESEQ` |
| 典型记录量级 | 3–20 行；简单平行试验 4–6 行，复杂交叉或滴定试验可到十几行 |
| 排序 | 通常按 `ETCD` 排序，或按首次出现的顺序 |
| 数据集版本 | 源表写 `Trial Elements — Trial Design, Version 3.4` |

**什么进 TE**：

- 所有在 TA 中被引用的元素，且每个 `ETCD` 只出现一次。
- 治疗元素（Drug A、Placebo、5 mg、10 mg）和非治疗元素（Screen、Run-in、Washout、Rest、Follow-up、Wait）。
- 开始/结束规则不同的"同名治疗"要拆成不同元素，例如"固定 14 天清洗"与"7 天或 14 天视检测结果而定的清洗"。

**什么不进 TE**：

- 某位受试者实际经过的元素与日期（进 [[SE_受试者元素]]）。
- 元素属于哪个 Epoch、在臂里排第几（进 [[TA_试验臂]]）。
- 访视名称、访视窗口（进 [[TV_试验访视]]）。
- 实际给药剂量、实际给药日期（进 [[EX_暴露]]）。

> **零基础提示：为什么 TE 没有 `EPOCH`？**
> 很多人以为"元素一定有 Epoch"，于是想在 TE 里加 `EPOCH`。源表的 TE 只有 7 个变量，确实没有 `EPOCH`。原因是：同一个元素可以被多个 Epoch 复用（例如 Rest 同时出现在 `TREATMENT 1` 和 `TREATMENT 2`），元素本身不带 Epoch；"这个元素在这次使用中属于哪个 Epoch"由 [[TA_试验臂]] 的 `EPOCH` 决定，SE 再从 TA 继承。把 Epoch 放进 TE 会让复用元素无法表达。

## 3. 变量逐个说明

按源表顺序列出全部 7 个变量，`Perm` 变量也列出。

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| STUDYID | Study Identifier | Char | Identifier | Req | 研究编号 | 全研究统一的研究标识，与 TA、DM、TS 一致 |
| DOMAIN | Domain Abbreviation | Char | Identifier | Req | 固定值 `TE` | 本域缩写，每行都填 `TE` |
| ETCD | Element Code | Char | Topic | Req | `*`，≤8 字符 | **元素代码**，TE 的 Topic；短、稳定、无特殊字符限制，项目内统一大写；同一代码在 TE、TA、SE 中必须指同一个元素 |
| ELEMENT | Description of Element | Char | Synonym Qualifier | Req | `*` | 元素名称，描述这段时间的目的；不能引用具体臂或 Epoch |
| TESTRL | Rule for Start of Element | Char | Rule | Req | 自由文本 | **开始规则**：什么事件标志进入本元素；治疗元素通常是"首剂"，非治疗元素可能是"末剂后 48 小时""随机化"等 |
| TEENRL | Rule for End of Element | Char | Rule | Perm | 自由文本 | **结束规则**：满足什么条件应当离开本元素；只写"何时离开"，不写"下一步去哪" |
| TEDUR | Planned Duration of Element | Char | Timing | Perm | ISO 8601 时长，如 `P12W` | **计划时长**：固定时长元素的结束规则；`P12W` 等价于"开始后 12 周结束"。与 `TEENRL` 至少填一个，可同时填 |

### 3.1 容易混淆的变量

**`ETCD` 与 `ELEMENT`**：`ETCD` 是程序用的短代码，`ELEMENT` 是人读的名称。两者都是 Req。`ETCD` ≤8 字符，`ELEMENT` 没有这个限制。最容易犯的错是同一 `ETCD` 在不同域对应不同 `ELEMENT`，或者 `ELEMENT` 里写了臂名（如 `Drug A Arm`），导致元素无法复用。

**`TESTRL` 与 `TEENRL`**：一个管"怎么进来"，一个管"什么时候该走"。`TESTRL` 描述的事件必须是 CRF 能采集到日期/时间的，因为 SE 要用它填 `SESTDTC`。`TEENRL` 只描述离开条件，不描述离开后去哪；"去哪"由 TA 的 `TABRANCH`/`TATRANS`/`TAETORD` 决定。

**`TEENRL` 与 `TEDUR`**：两者至少填一个，也可以都填。固定时长用 `TEDUR` 最简洁；结束条件依赖检查结果或不良事件时用 `TEENRL`；如果既固定又需要说明提前终止条件，可以两个都填。全空是硬错误。

**`TEDUR` 的格式**：必须是 ISO 8601 时长，`P12W`、`P4W`、`P14D`、`P6M`。不能写 `12 weeks`、`12周`、`84 days`（天数本身可以写成 `P84D`，但项目内应统一用周或天）。`P12W` 与 `P84D` 在语义上等价，选一种并全库统一。

**`ELEMENT` 与 `EPOCH`**：Epoch 是"整个试验的时间段"（SCREENING、TREATMENT、FOLLOW-UP），Element 是"臂内的一个积木"。一个 Epoch 可以包含多个 Element；一个 Element 也可以出现在多个 Epoch。TE 没有 `EPOCH`，不要把两者混为一谈。

**TE 与 SE 的同名变量**：两者都有 `ETCD`/`ELEMENT`。TE 是"字典定义"，SE 是"实际发生"。SE 里 `ETCD` 必须能在 TE 找到（除非计划外元素 `UNPLAN`）；但 TE 里没有日期，SE 里才有 `SESTDTC`/`SEENDTC`。

## 4. 关键派生规则

1. **每个唯一元素只建一行**：先在 TA 中列出所有臂路径，再把出现过的 `ETCD` 去重，形成 TE。TA 中出现 N 次，TE 中仍只有 1 次。
2. **`ETCD` 的命名**：≤8 字符，短、稳定、可读，如 `SCRN`、`TRTA`、`PBO`、`REST`、`FU`。项目内统一大小写；一旦定下，TE、TA、SE 三处逐字一致。
3. **`ELEMENT` 的命名**：描述目的，不描述日历区间，不引用臂或 Epoch。例如 `Drug A`、`Placebo`、`Rest`、`Follow-up`。如果同一元素会在多个臂/多个 Epoch 出现，名称必须保持中性。
4. **元素的判定**：只要开始规则或结束规则不同，就是不同元素，必须给不同 `ETCD`/`ELEMENT`。同样的药、不同疗程（12 周 vs 24 周）是两个元素；固定 14 天清洗与"7 天或 14 天视检测结果"的清洗也是两个元素。
5. **无缝隙原则**：元素之间没有时间空隙。一个元素结束的瞬间，下一个元素开始；受试者不会"悬在两个元素之间"。因此 SE 中前一条的 `SEENDTC` 应等于后一条的 `SESTDTC`。
6. **`TESTRL` 的写法**：写"进入本元素的事件"，并且该事件日期必须能从 CRF 或已有数据取得。首元素（通常是 Screen）可以用"签署知情同意"作为试验进入点；后续元素用首剂、末剂后若干小时、随机化等。
7. **`TESTRL` 不得引用臂或 Epoch**：因为同一元素会在多个臂、多个 Epoch 复用。盲态试验要写成"治疗期首剂，其中研究药物为 X"这种"盲态可见 + 揭盲后才明确"的措辞。
8. **`TEENRL` 的写法**：写"应当离开的条件"，不写去向。可以是"开始后 12 周""筛查评估完成，最晚开始后 14 天""至少 16 天且 WBC 恢复"。不要写"转到 Follow-up"。
9. **`TEDUR` 的写法**：固定时长用 ISO 8601，例如 12 周写 `P12W`。`TEDUR = P12W` 与 `TEENRL = 12 weeks after start of Element` 等价；两者可同时存在。
10. **至少一个结束规则**：`TEENRL` 与 `TEDUR` 不能同时为空。P21 常见提示大意是"either TEENRL or TEDUR must be present"。
11. **Epoch 不在 TE 中赋值**：TE 只定义元素本身；每个元素在某条臂中属于哪个 Epoch，由 TA 的 `EPOCH` 决定；受试者实际的 Epoch 由 SE 按 TA 继承。
12. **转换三步的职责划分**：是否离开当前元素看 `TEENRL`；下一个元素是谁看 TA 的 `TABRANCH`（分叉）或 `TATRANS`（臂内跳转）或 `TAETORD`（默认顺序）；如何进入下一个元素看 `TESTRL`。三份信息合起来才能完成一次转换。
13. **计划外元素不进 TE**：受试者实际经历了方案没有的元素，在 SE 用 `ETCD = UNPLAN`、`SEUPDES` 描述，不要为了它往 TE 里加一行。

> 示例：`TEDUR = P12W`，某受试者 `SESTDTC = 2024-03-01`，若按计划完成，则 `SEENDTC` 应为 `2024-05-24`。如果实际提前停药，SE 的 `SEENDTC` 按实际转换事件填，TE 的 `TEDUR` 仍是计划值。

### 4.1 一次转换要同时看 TE 和 TA

判断"受试者下一步去哪"，不能只看 TE。完整的转换分三步：

1. **该不该离开当前元素**：看 TE 的 `TEENRL`（或 `TEDUR`）。
2. **下一个元素是谁**：先看 TA 的 `TABRANCH` 是否有分叉；没有分叉再看 `TATRANS` 是否有臂内跳转；两者都为空，就按 `TAETORD` 去本臂的下一个元素。
3. **怎么进入下一个元素**：看下一个元素在 TE 中的 `TESTRL`，用那个事件的发生日期填 SE 的下一条 `SESTDTC`。

这也解释了为什么 TE 的结束规则不能写"转到 Follow-up"：去向属于 TA，TE 只负责"什么时候该走"。同理，TA 本身没有 `TESTRL` 这个变量，因为"怎么进来"属于 TE。把职责分开，元素才能被多条臂、多个 Epoch 复用而不产生歧义。

## 5. 与其他域的关系

- **与 [[TA_试验臂]]（最强关联）**：TE 是元素定义，TA 是元素使用。TA 的 `ETCD` 必须来自 TE；TA 的 `ELEMENT` 通常与 TE 一致；TA 的 `EPOCH` 给元素这次使用赋予阶段。TA 的每一行只引用元素，不携带 `TESTRL`/`TEENRL`/`TEDUR`；理解转换时要回到 TE 查同一 `ETCD` 的规则。
- **与 [[SE_受试者元素]]（强关联）**：SE 是 TE 的"实际执行版"。SE 的 `ETCD` 来自 TE；`SESTDTC` 按 `TESTRL` 描述的事件日期；`SEENDTC` 按 `TEENRL`/`TEDUR` 判断。计划外元素用 `UNPLAN`，不在 TE 中。
- **与 [[DM_人口学]]**：DM 的 `ARMCD`/`ARM` 来自 TA，而 TA 由 TE 拼成；`RFXSTDTC` 通常等于第一个治疗元素的 `SESTDTC`，`RFXENDTC` 通常等于最后一个治疗元素的 `SEENDTC`，间接依赖 TE 的规则。
- **与 [[TV_试验访视]]**：访视窗口常以元素开始为锚点（如"治疗第 4 周 ± 3 天"）。TV 的 `VISITDY` 与 TE 的 `TEDUR`/`TESTRL` 要对得上，否则会出现"元素已结束、访视还在元素内"的矛盾。
- **与 [[EX_暴露]]**：治疗元素的 `TESTRL` 通常就是首次给药的日期时间，`TEENRL`/`TEDUR` 对应末次给药或计划疗程；EX 的实际给药区间应与 SE 的治疗元素区间一致。
- **与 [[DS_处置]]**：完成、退出、失访等处置事件往往标志元素转换；DS 的日期应与 SE 的转换日期一致。
- **与 [[TS_试验汇总]]**：TS 的 `TITLE`、`LENGTH`、`TRT`、`DOSE`、`NARMS` 等参数应与 TE/TA 描述的设计一致，例如 `LENGTH` 应能覆盖各元素计划时长之和。
- **与 [[TI_入排标准]]、[[IE_未满足入排标准]]**：TI/IE 管"谁可以进入研究"，TE 管"进入研究后经历哪些阶段"，两者不重叠。
- **与 [[SUPP_补充限定]]**：TE 没有典型的非标信息；若项目要记录元素对应的方案章节，应走 SUPPTE，不要擅自加列。

### 5.1 为什么 TE 是 SE 的"验收标准"

SE 的每一条记录都可以用 TE 来验收：`ETCD` 是否在 TE 存在、`SESTDTC` 是否对应 `TESTRL` 描述的事件、`SEENDTC` 是否符合 `TEENRL`/`TEDUR`、相邻元素是否无缝。若 SE 的某个转换日期在 CRF 中找不到对应事件，通常说明 TE 的 `TESTRL` 写得不可采集，或者 SE 的日期是硬凑的。把 TE 当成"计划合同"、SE 当成"实际履约"，两者的差异就是需要解释的偏离。这也是为什么 TE 的规则必须写得具体到能落到某个日期变量，而不能停留在"完成评估""研究者判断"这类无法复核的表述。

## 6. 完整示例记录

沿用 ABC-001 的 2 臂平行试验：Screen → Drug A 或 Placebo（12 周）→ Follow-up（4 周）。TE 只定义 4 个唯一元素，不重复 TA 中的 6 次出现。

| STUDYID | DOMAIN | ETCD | ELEMENT | TESTRL | TEENRL | TEDUR |
|---|---|---|---|---|---|---|
| ABC-001 | TE | SCRN | Screen | Informed consent obtained | All screening assessments complete, up to 14 days after start of Element | |
| ABC-001 | TE | TRTA | Drug A | First dose of study drug in Treatment Epoch, where study drug is Drug A | 12 weeks after start of Element | P12W |
| ABC-001 | TE | PBO | Placebo | First dose of study drug in Treatment Epoch, where study drug is Placebo | 12 weeks after start of Element | P12W |
| ABC-001 | TE | FU | Follow-up | Last dose of study drug in Treatment Epoch | 4 weeks after start of Element | P4W |

**这个例子在演示什么**：

- 4 个元素对应 TA 中的 6 次出现：`SCRN` 和 `FU` 各被两条臂引用一次，`TRTA`、`PBO` 各一次；TE 不因 TA 重复而重复。
- `SCRN` 没有 `TEDUR`，因为筛查可能提前结束，用 `TEENRL` 描述"评估完成，最晚 14 天"。
- `TRTA`/`PBO` 同时有 `TEENRL` 和 `TEDUR`，两者语义一致（12 周）；这是允许的，便于同时表达"计划 12 周"和"12 周后结束"。
- `FU` 的开始规则是"治疗期末剂"，结束规则是"开始后 4 周"，`TEDUR = P4W`。
- 所有 `TESTRL` 都不引用具体臂，因此 `TRTA`/`PBO` 的措辞可以在不同臂复用。

> **注意：TE 同样没有 `USUBJID`。** 下面用受试者 `ABC-001-001` 的 SE 片段说明 TE 定义如何被实际执行：

| USUBJID | SESEQ | ETCD | ELEMENT | SESTDTC | SEENDTC | TAETORD | EPOCH |
|---|---|---|---|---|---|---|---|
| ABC-001-001 | 1 | SCRN | Screen | 2024-02-20 | 2024-03-01 | 1 | SCREENING |
| ABC-001-001 | 2 | TRTA | Drug A | 2024-03-01 | 2024-05-24 | 2 | TREATMENT |
| ABC-001-001 | 3 | FU | Follow-up | 2024-05-24 | 2024-06-21 | 3 | FOLLOW-UP |

对照可见：SE 的 `ETCD` 全部来自 TE；`TRTA` 的 `SESTDTC` 是首剂日期（对应 `TESTRL`），`SEENDTC` 恰好是 12 周后（对应 `TEDUR = P12W`）；`FU` 的开始等于治疗结束（无缝隙）。

## 7. 常见错误与 Pinnacle 21 常报问题

1. **`ETCD` 重复**：同一元素在 TE 出现两行，违反"one record per planned Element"。P21 常见提示大意是"duplicate records / key not unique"。
2. **`ETCD` 超过 8 字符**：如 `TREATMENTA`，超出长度限制，define 与数据集不一致。
3. **`ETCD` 与 TA/SE 不一致**：TE 写 `TRTA`，TA 写 `DRUGA`，SE 又写 `A`，三处对不上。
4. **`ELEMENT` 引用了臂或 Epoch**：如 `Drug A Arm`、`Treatment Epoch Drug A`，导致元素无法在多个臂/多个 Epoch 复用。
5. **`TESTRL` 为空或不可采集**：开始规则写成"研究者判断"却没有对应日期变量，SE 无法填 `SESTDTC`。
6. **`TESTRL` 引用了臂**：如"随机到 A 组后首剂"，这使得元素不能复用到 B 组。
7. **`TEENRL` 与 `TEDUR` 同时为空**：每个元素至少要有一种结束规则。
8. **`TEDUR` 不是 ISO 8601**：写 `12 weeks`、`84 days`、`12周`；应写 `P12W` 或 `P84D`。
9. **结束规则写成了去向**：`TEENRL` 写"转到 Follow-up"，把 TA 的职责混进 TE。
10. **同代码不同规则**：同一 `ETCD` 在两次使用中疗程不同，却没有拆成两个元素。开始/结束规则不同就必须不同元素。
11. **漏掉非治疗元素**：只定义 Drug A/Placebo，漏掉 Screen、Follow-up，导致 TA 引用不到、SE 无法表达完整路径。
12. **在 TE 擅自加 `EPOCH`**：源表没有该变量；Epoch 应放在 TA。加列会导致 define 不匹配。
13. **把受试者数据写进 TE**：出现 `USUBJID`、`SESTDTC`、实际剂量等列，混淆了 TE 与 SE/EX。
14. **计划外元素写进 TE**：受试者实际发生的计划外阶段应进 SE（`ETCD = UNPLAN`），不应污染 TE 字典。
15. **define.xml 中 `ETCD` 的长度、Role 与数据集不符**：P21 常报"Define-XML 与数据集元数据不一致"。

## 8. v3.4 与 v3.3 差异（对照）

**v3.4 基线**：TE 在 SDTMIG v3.4（对应 SDTM v2.0）中仍是 one record per planned Element，Key 为 `STUDYID, ETCD`，共 **7 个变量**；`ETCD` 为 Topic，`TESTRL` 为 Req，`TEENRL`/`TEDUR` 仍需至少填一个。

| 变化 | v3.3 | v3.4 | 影响 |
|---|---|---|---|
| 变量集/结构 | 7 个变量 | 7 个变量，结构同左 | 变量集/结构一致 |
| 数据集版本 | Version 3.2 | Version 3.4 | define 中版本声明改为 3.4 |

**从 3.3 升级到 3.4 的动作**：只更新 define 版本声明与 CT 包；不新增变量，`TEDUR` 仍用 ISO 8601 时长。变量集/结构一致，差异在 CT 版本与 define 版本声明。

全项目级变化见 [[10_版本差异_v3.3与v3.4]]；TE 与这些域无直接结构关系。

## 相关笔记

- [[00_SDTM教程总索引]]
- [[03_域的分类与数据集结构]]
- [[04_变量角色与Core属性]]
- [[05_变量命名与派生规则]]
- [[06_日期时间与ISO8601]]
- [[TA_试验臂]]
- [[SE_受试者元素]]
- [[TV_试验访视]]
- [[TS_试验汇总]]
- [[DM_人口学]]
- [[EX_暴露]]
- [[DS_处置]]
- [[SUPP_补充限定]]
- [[09_DefineXML与Pinnacle21]]
- [[10_版本差异_v3.3与v3.4]]
