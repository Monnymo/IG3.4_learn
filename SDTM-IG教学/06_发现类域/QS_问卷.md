---
title: QS 问卷（Questionnaires）
tags:
  - SDTM
  - SDTMIG34
  - 发现类
  - QS
category: 发现类域
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
related:
  - "[[00_SDTM教程总索引]]"
  - "[[LB_实验室检查]]"
  - "[[RS_疾病反应与临床分类]]"
  - "[[FT_功能测试]]"
  - "[[SUPP_补充限定]]"
created: 2026-12-06
---

# QS 问卷（Questionnaires）

> 一句话：QS 装的是“**有名字、有固定结构、有评分规则**”的量表/问卷——每一道题（或每一个子分数）一行，原始回答与世界统一的标准分数分开存放。
>
> 读者定位：零基础。读完能看懂 QS 的 spec，能判断一道题该不该单独成行、`QSORRES` 与 `QSSTRESC` 的分工、量表总分怎么标“派生”、以及 QS 与 RS、FT 的边界。
> 版本：SDTMIG v3.4（对应 SDTM v2.0）为基准；v3.3 仅作对照，差异见第 8 节。

分类：发现类域 ｜ 总索引：[[00_SDTM教程总索引]] ｜ 相关：[[RS_疾病反应与临床分类]]、[[FT_功能测试]]、[[LB_实验室检查]]、[[SUPP_补充限定]]、[[RELREC_记录关系]]

---

## 1. 用途与适用场景

QS 是 **Findings（发现类）** 域，专门承载 **QRS（Questionnaires, Ratings and Scales，问卷、量表与评分）** 中“问卷”这一类工具的数据。原文对它的定义有三个关键词：

1. **named（有名字）**：工具有确定名称，如 `ADAS-COG`、`MDS-UPDRS`、`EQ-5D-5L`、`SF-36`、`HAMD`。
2. **stand-alone（独立成套）**：不是零散问几个问题，而是一份完整、可重复施测的工具。
3. **defined standard structure, format, and content（结构/格式/内容标准化）**：题目、选项、计分方法都有公开或方案规定的标准，不同中心、不同时间可以比较。

QS 的每一行 = **某个受试者、某次访视/时间点、某一份问卷、某一道题（或某个子分数）** 的结果。它和 [[LB_实验室检查]] 在结构上高度相似：都有 `--TESTCD`/`--TEST`、`--ORRES`/`--STRESC`/`--STRESN`、`--STAT`、`--BLFL`、`--DTC`/`--DY`，只是“检项”变成了“题目”。

**什么时候用 QS**：

- 方案要求施测一份或多份标准量表：抑郁（HAMD、MADRS）、认知（ADAS-Cog、MMSE）、生活质量（EQ-5D、SF-36）、症状日记（PRO）、疼痛评分（NRS/VAS）等。
- 量表有**条目级（item-level）**数据需要提交：每道题的原始回答、以及按评分手册换算出的分数。
- 需要提交**子分数/总分**（如 SF-36 的 8 个维度分、HAMD 总分），只要它是由评价者记录或由采集工具（eCRF/ePRO）算出的，就仍属于 QS 数据（可能需 `QSDRVFL = Y`）。

**什么时候不用 QS**：

| 数据 | 应该去 | 原因 |
|---|---|---|
| 单个实验室指标（如 HbA1c） | [[LB_实验室检查]] | 不是成套量表 |
| 步态、握力、6 分钟步行、认知功能测试（如 TMT、SDMT 的操作型测试） | [[FT_功能测试]] | QRS 中“功能测试”类，按测试方式建模 |
| 疾病反应评价（RECIST 的 CR/PR/SD/PD）、临床分类（Child-Pugh 分级） | [[RS_疾病反应与临床分类]] | QRS 中“临床分类/反应标准”类 |
| 生命体征、体检结论 | [[VS_生命体征]]、[[PE_体格检查]] | 不是量表 |
| 单个不良事件相关的症状严重程度 | [[AE_不良事件]]（或 [[FA_发现类About总论]]） | 属于事件本身的属性 |
| 申办方自己算出来、评价者没有给出的“最佳应答” | ADaM | 派生分析结果不进 SDTM |
| 量表版本号、施测语言、计分规则说明 | define 的 Comments / value-level metadata，或 [[SUPP_补充限定]]（SUPPQS） | 不是逐条观测值 |

**常见量表在 QS 里的建模要点**（结构决定了要建多少行、哪些行算派生）：

| 量表 | 典型结构 | 建模注意点 |
|---|---|---|
| EQ-5D-5L | 5 个维度题 + 1 个 EQ VAS | 每题一行；维度回答是 5 级文字，`QSSTRESC` 为 1～5；VAS 是 0～100 的数值，`QSSTRESN` 必须有值；若还提交效用指数（index value），由工具算出时标 `QSDRVFL = Y` |
| SF-36 | 36 个条目 → 8 个维度分 → 2 个总结分 | 条目、维度分、总结分是**三层记录**；维度/总结分若由评分工具计算，标 `QSDRVFL = Y`；`QSSCAT` 用来标维度（如 `PHYSICAL FUNCTIONING`） |
| HAMD-17 / HAMD-21 | 17 或 21 个条目，部分 0～4 分、部分 0～2 分 | 版本不同题数不同，必须用 `QSCAT` 或 SUPPQS 区分；`QSSTRESC` 严格按手册，不能一律 0～4；总分由工具算时标派生 |
| ADAS-Cog | 多个认知子测验（单词回忆、定向、命令等） | `QSTESTCD` 按子测验编号；子分数与总分可能都有记录；注意不同版本（如 ADAS-Cog 11/14）的题号差异 |
| MDS-UPDRS | Part I～IV 四大部分 | 用 `QSSCAT` 区分部分；Part III 由医生检查评定，患者问卷部分由受试者自评；v3.4 的 QS 无评价者变量，确需区分评价者时放 SUPPQS |

> **零基础提示：为什么“一道题一行”而不是“一份问卷一行”？**
> 因为不同题的答案类型不同（有的 0–4 分，有的是“是/否”，有的是可视化刻度），合在一行就没法用统一的数值列表达。SDTM 用“**竖直结构（vertical structure）**”：一行一个检项。这样 `QSTESTCD` 就像 `LBTESTCD` 一样，可以把数据“转置”成宽表做分析。代价是记录数变多——一份 36 题的 SF-36、5 次访视、300 个受试者，就是 54000 行。

---

## 2. 数据集结构

| 项目 | 内容 |
|---|---|
| 所属类别 | Findings（发现类） |
| 数据集文件 | `qs.xpt` |
| 数据集 Label | Questionnaires |
| 结构（one record per …） | **One record per questionnaire per question per time point per visit per subject**（每个受试者、每次访视、每个时间点、每份问卷、每道题一行） |
| Key 变量 | `STUDYID, USUBJID, QSCAT, QSTESTCD, VISITNUM, QSTPTREF, QSTPTNUM`（v3.4 `structures.txt`） |
| 是否有 `--SEQ` | **有**，`QSSEQ` 为 Req，受试者内唯一；它是序号变量，不在 Key 中 |
| 典型记录量级 | 受试者数 × 访视数 × 题目数；一份 30～50 题的量表、5 次访视、数百例受试者，通常是**几万到几十万行**，是发现类里记录量最大的域之一 |
| 排序 | 通常按 `USUBJID`、`QSCAT`、`VISITNUM`、`QSTPTNUM`、`QSSEQ` 排序 |
| 变量前缀 | `QS` |

**关于“问卷拆分数据集”**：当一项研究同时施测多份量表（例如 ADAS-Cog + ADCS-ADL + NPI + EQ-5D）时，一个 `qs.xpt` 会非常庞大且难以审阅。项目上的常见做法是**按量表或按类别把 QS 拆成多个物理数据集**（例如 `qsadas.xpt`、`qseq5d.xpt`，或 `qs1.xpt`/`qs2.xpt`），但要注意：

- 拆分后 **`DOMAIN` 仍然是 `QS`**，变量名仍然是 `QS` 前缀，`QSSEQ` 仍在**该物理数据集内**唯一（跨拆分数据集的唯一性由 `USUBJID + QSCAT + QSTESTCD + 时间点` 保证）。
- 拆分依据写进 define 与 cSDRG；不要因为拆了文件就改 `DOMAIN` 值，也不要造 `QSADAS` 这种“域缩写”。
- 如果只是量表多、记录量不大，保留单一 `qs.xpt` 更省事，审阅者也更容易做跨量表一致性检查。
- 拆分方案属于项目约定，IG 允许按类别拆分数据集，但**不规定必须拆**；以 define 与项目 spec 为准。

**一句话判断**：数据来自一份**有名字、有标准结构、逐题作答**的量表，就进 QS；是单项检查/测量就去 LB/VS/FT，是“对疾病状态的分类判断”就去 RS。

---

## 3. 变量逐个说明

按 v3.4 规范表顺序，共 **35 个变量**（含全部 `Perm` 变量）。注意 `QSCAT` 在本域是 **Req**，这是 QS 区别于其他发现类域的一个显著特点。本域 v3.4 新增 `QSMETHOD`、`QSEVINTX`，并移除了 v3.3 的 `QSEVAL`。

### 3.1 标识类（Identifier）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| STUDYID | Study Identifier | Char | Identifier | Req | 研究编号 | 全研究统一 |
| DOMAIN | Domain Abbreviation | Char | Identifier | Req | 固定值 `QS` | 每行都填 `QS`，拆分数据集也不变 |
| USUBJID | Unique Subject Identifier | Char | Identifier | Req | 全研究唯一 | 与 [[DM_人口学]] 一致 |
| QSSEQ | Sequence Number | Num | Identifier | Req | 正整数 | 受试者内唯一；**拆分数据集时在本数据集内唯一** |
| QSGRPID | Group ID | Char | Identifier | Perm | 自由文本 | 把同一组记录串起来，例如同一次施测的全部题目、或同一维度的题目 |
| QSSPID | Sponsor-Defined Identifier | Char | Identifier | Perm | 自由文本 | 申办方编号，IG 举例为**问卷上的题号**；多版本或多语言时也可用来区分 |

### 3.2 主题与分类（Topic / Grouping）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| QSTESTCD | Question Short Name | Char | Topic | Req | `*`；每个问卷一套专属 codelist | 题目短名，≤8 字符、不能以数字开头、只能字母/数字/下划线；IG 举例 `ADCCMD01`、`BPR0103`。**编码规则见 CDISC QRS Naming Rules** |
| QSTEST | Question Name | Char | Synonym Qualifier | Req | `*`；每个问卷一套专属 codelist | 题目全名，≤40 字符；IG 举例 `BPR01 - Emotional Withdrawal`。超过 40 字符时用有意义的缩写，全文写进 study metadata |
| QSCAT | Category of Question | Char | Grouping Qualifier | Req | `(QSCAT)`，如 `ADAS-COG`、`MDS-UPDRS`、`EQ-5D-5L` | **量表名称**；QS 里它必须填，用来回答“这道题属于哪份问卷”。命名遵循 QRS Naming Rules 与 CDISC CT |
| QSSCAT | Subcategory for Question | Char | Grouping Qualifier | Perm | `*`，如 `MENTAL HEALTH`、`DEPRESSION`、`WORD RECALL` | 量表内部的维度/子量表；用于把题目分组（如 SF-36 的 8 个维度） |

> `QSCAT` 是 Req，这一点非常关键：QS 的数据字典是“按问卷切分”的，`QSTESTCD` 只有放在某个 `QSCAT` 下才有唯一含义。同一个短名在不同量表里可能重复，靠 `QSCAT` 消歧。

### 3.3 结果类（Result Qualifier / Variable Qualifier）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| QSORRES | Finding in Original Units | Char | Result Qualifier | Exp | 自由文本，如 `RARELY`、`SOMETIMES`、`Strongly Agree` | **原始回答**：按 CRF/ePRO 上受试者看到并勾选的文字（decode）记录，大小写随采集介质；不要在这里直接放标准分 |
| QSORRESU | Original Units | Char | Variable Qualifier | Perm | `(UNIT)` | `QSORRES` 的单位，如 VAS 的 `mm`、时间的 `MIN`/`SEC` |
| QSSTRESC | Character Result/Finding in Std Format | Char | Result Qualifier | Exp | 标准分数/标准化文本，如 `0`、`1`、`4` | **标准化结果**：把 `QSORRES` 按评分规则转成统一格式；如果该题有分值，这里就是分值 |
| QSSTRESN | Numeric Finding in Standard Units | Num | Result Qualifier | Perm | 数值 | `QSSTRESC` 的数值版；凡是数值型分数都应填 |
| QSSTRESU | Standard Units | Char | Variable Qualifier | Perm | `(UNIT)` | `QSSTRESC`/`QSSTRESN` 的单位 |
| QSSTAT | Completion Status | Char | Record Qualifier | Perm | `(ND)`：`NOT DONE` | 题目未做/未答；只要 `QSORRES` 有值就必须为空 |
| QSREASND | Reason Not Performed | Char | Record Qualifier | Perm | 自由文本，如 `SUBJECT REFUSED` | 不做的原因，与 `QSSTAT = NOT DONE` 配套 |

> **最重要的一组区分**：`QSORRES` 存“**受试者/评价者看到的那个词**”，`QSSTRESC`/`QSSTRESN` 存“**评分手册换算出的分**”。例如 5 级 Likert 题，`QSORRES = "Strongly Agree"`，`QSSTRESC = "4"`，`QSSTRESN = 4`。如果直接把 4 写进 `QSORRES`，就丢失了原始回答，审阅者无法核对转录是否正确。

### 3.4 方法、标志（Record Qualifier）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| QSMETHOD | Method of Test or Examination | Char | Record Qualifier | Perm | C158113，如 `PAPER`、`ELECTRONIC`、`INTERVIEW` | 量表的**施测方式**：纸笔、电子（ePRO/eCOA）、电话/面访等；用于说明同一题在不同采集方式下的可比性，不是“评分方法” |
| QSLOBXFL | Last Observation Before Exposure Flag | Char | Record Qualifier | Exp | `(NY)`：`Y` 或空 | `RFXSTDTC` 之前**最后一条非缺失**记录标 `Y`（操作性派生）。v3.4 起 Core 为 **Exp**，列必须有明确的取值逻辑 |
| QSBLFL | Baseline Flag | Char | Record Qualifier | Perm | `(NY)`：`Y` 或空 | 申办方定义的基线标志；仅为向后兼容保留，**权威基线在 ADaM** |
| QSDRVFL | Derived Flag | Char | Record Qualifier | Perm | `(NY)`：`Y` 或空 | 标记**派生记录**：如总分、维度分、平均值；`QSDRVFL = Y` 时 `QSORRES` 可以为空，`QSSTRESC`/`QSSTRESN` 放派生值 |

> `QSDRVFL` 是 QS 的高频变量。IG 的口径是：**总分/子分数如果由评价者记录，算“采集数据”；如果由 eCRF/ePRO 等采集工具在后台算出，则算派生，标 `QSDRVFL = Y`**。这条规则直接决定审阅者是否接受“多出来的那些行”。

### 3.5 访视与时间（Timing）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| VISITNUM | Visit Number | Num | Timing | Exp | 数值 | 访视编号，与 [[SV_受试者访视]] 对齐 |
| VISIT | Visit Name | Char | Timing | Perm | 自由文本 | 方案定义的访视名 |
| VISITDY | Planned Study Day of Visit | Num | Timing | Perm | 整数 | 计划访视日 |
| TAETORD | Planned Order of Element within Arm | Num | Timing | Perm | 整数 | 该评估所属元素在臂内的计划顺序 |
| EPOCH | Epoch | Char | Timing | Perm | `(EPOCH)` | 观察日期所属试验阶段（原文 Note 误写为“physical exam finding”，按 EPOCH 本义使用即可） |
| QSDTC | Date/Time of Finding | Char | Timing | Exp | ISO 8601 | 问卷**填写/完成**日期；只收集日期就写日期，不补时间 |
| QSDY | Study Day of Finding | Num | Timing | Perm | 整数，无 0 | `QSDTC` 相对 `RFSTDTC` 的研究日 |

### 3.6 时间点与区间（Timing）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| QSTPT | Planned Time Point Name | Char | Timing | Perm | 自由文本，如 `PRE-DOSE` | 计划时间点的文字描述（可相对于末次给药等固定参照） |
| QSTPTNUM | Planned Time Point Number | Num | Timing | Perm | 数值 | `QSTPT` 的数值版，用于排序 |
| QSELTM | Planned Elapsed Time from Time Point Ref | Char | Timing | Perm | ISO 8601 duration，如 `-PT15M`、`PT8H` | 相对参照点的**计划经过时间**；不是时刻，也不是日期时间 |
| QSTPTREF | Time Point Reference | Char | Timing | Perm | 自由文本，如 `PREVIOUS DOSE`、`PREVIOUS MEAL` | `QSELTM`/`QSTPTNUM`/`QSTPT` 所参照的固定时间点 |
| QSRFTDTC | Date/Time of Reference Time Point | Char | Timing | Perm | ISO 8601 | 上述参照点的实际日期时间 |
| QSEVLINT | Evaluation Interval | Char | Timing | Perm | ISO 8601 duration，如 `-P2Y` | 题目所问的**回顾区间**；“过去 2 年内是否……”这种题干就用它表达 |
| QSEVINTX | Evaluation Interval Text | Char | Timing | Perm | 自由文本，如 `PAST 7 DAYS`、`LIFETIME` | 回顾区间的**文字表述**：区间无法用 ISO 8601 duration 表示时填；同一区间若两者都能表达，优先 `QSEVLINT`，`QSEVINTX` 不得编造与题干不符的文字 |

> **易混补充**：
> - `QSCAT` / `QSSCAT`：问卷名 vs 问卷内维度；`QSCAT` 是 Req。
> - `QSTESTCD` / `QSTEST`：题号短名 vs 题干；二者都来自该量表**专属**的 CT codelist。
> - `QSORRES` / `QSSTRESC` / `QSSTRESN`：原始回答文本 → 标准分（字符）→ 标准分（数值）。三件套的顺序不能颠倒。
> - `QSORRESU` / `QSSTRESU`：原始单位 vs 标准单位；VAS 用 `mm`，多数问卷为空。
> - `QSSTAT` / `QSREASND`：未答状态 vs 未答原因。
> - `QSLOBXFL` / `QSBLFL`：机械规则 vs 统计定义；两者可不同。
> - `QSDRVFL`：只在“派生记录”上标 `Y`，不是“所有计算过的记录”。
> - `QSELTM` / `QSEVLINT`：前者是“相对于参照点的时间偏移”（如给药前 15 分钟），后者是“题目回顾的时间窗”（如过去 2 年），语义完全不同。
> - `QSTPT` / `VISIT`：同一访视内可有多个时间点（如给药前、给药后 1h），所以 `VISIT` 不能替代 `QSTPT`。

---

## 4. 关键派生规则

1. **记录何时创建**：受试者完成一份问卷后，**每道题（或每个记录在案的子分数）建一条记录**；同一访视内有多个时间点（如给药前/后），用 `QSTPT`/`QSTPTNUM` 区分，仍各占记录。
2. **`QSCAT` 必填**：填写量表的标准名称，遵循 CDISC QRS Naming Rules（通常大写、用连字符），如 `ADAS-COG`、`MDS-UPDRS`、`EQ-5D-5L`、`SF-36`、`HAMD`。**同一个量表在研究内只能有一种写法**，不能一半 `EQ5D` 一半 `EQ-5D-5L`。
3. **`QSTESTCD` / `QSTEST` 映射**：从 CDISC CT 中**该量表专属的 codelist** 取 Submission Value。一般形态是“量表前缀 + 两位题号 + 两位子题号”，如 `BPR0103` = BPR01 量表第 3 题；`QSTEST` 形如 `BPR01 - Emotional Withdrawal`。**不要自创缩写**；确实没有标准 codelist 的量表，走项目自建 CT 并在 define 中说明。
4. **题目顺序与编号**：`QSTESTCD` 的编号应保持量表原始题号，不要按 CRF 页面顺序重排；维度信息放 `QSSCAT`，不要塞进 `QSTESTCD`。
5. **`QSORRES` 原样保留**：按受试者/评价者看到并选择的**文字**记录（如 `Not at all`、`Somewhat`、`Very much`），大小写与采集介质一致；数字型量表（如 VAS 0–100 mm）可直接记数值，但要放到 `QSSTRESN` 并保留 `QSORRES` 的一致性。
6. **`QSSTRESC` / `QSSTRESN` 派生**：按量表评分手册把原始回答转成标准分：
   - 有序分类 → 整数分（`0`～`4`）；
   - **反向计分题（reverse-scored item）** 在这里翻转（例如原始 1 分对应标准 5 分），务必逐题核对评分手册；
   - 数值型 → `QSSTRESC` 写数值的字符形式，`QSSTRESN` 写数值；
   - `QSSTRESC` 必须始终填，`QSSTRESN` 只在数值型时填。
7. **总分/维度分**：如果评价者直接记录（纸质评分）→ 作为采集数据，正常填 `QSORRES`/`QSSTRESC`/`QSSTRESN`，`QSDRVFL` 为空；如果由 eCRF/ePRO 后台算出 → `QSDRVFL = Y`，`QSORRES` 可空，`QSSTRESC`/`QSSTRESN` 放结果，`QSTESTCD` 用该量表的 Total/Domain Score 条目。
8. **`QSSTAT` / `QSREASND`**：整份问卷未做、或某题未答，都可建一条 `QSSTAT = NOT DONE` 的记录并给 `QSREASND`。未答**不要用 0 分代替**——0 分是“最低分”，语义完全不同。
9. **`QSBLFL` / `QSLOBXFL`**：按 `QSCAT + QSTESTCD` 分组，各自标基线；同一题同一访视只能有一条 `QSBLFL = Y`。基线定义以方案/SAP 为准，`QSLOBXFL` 只做机械的“给药前最后一条”。
10. **`QSDTC` / `QSDY`**：`QSDTC` 用问卷实际完成日期；`QSDY = QSDTC − RFSTDTC`，无 0，日期不完整则不计算。
11. **时间点派生**：重复测量（如“给药前 15 分钟”“给药后 8 小时”）用 `QSTPTREF = PREVIOUS DOSE` + `QSELTM = -PT15M` / `PT8H`，并给 `QSRFTDTC`；排序用 `QSTPTNUM`。
12. **回顾区间**：题干含“过去 2 年”“过去 7 天”时，用 `QSEVLINT = -P2Y` / `-P7D` 表达，不要写进 `QSTEST`。
13. **缺失与不可评分**：量表有“不适用（N/A）”选项时，按该量表 supplement 的约定处理（通常是 `QSORRES = NOT APPLICABLE` 或 `QSSTAT = NOT DONE`），不要一律当缺失。
14. **版本管理**：量表版本（如 HAMD-17 vs HAMD-21、EQ-5D-3L vs EQ-5D-5L）应能在数据中区分——优先用不同的 `QSCAT`；同一 `QSCAT` 下多版本并存时，把版本作为 SUPPQS 的 `QNAM` 逐条记录，并在 define 的 Comments / value-level metadata 中说明。
15. **拆分数据集时**：`DOMAIN` 仍为 `QS`，变量前缀不变，`QSSEQ` 在物理数据集内唯一；拆分依据写入 define 与 cSDRG。
16. **`QSMETHOD`**：记录施测方式（`PAPER`、`ELECTRONIC`、`INTERVIEW` 等）。同一量表在研究内更换采集方式（如从纸笔改为 ePRO）时，必须能靠它区分，否则同一题的数据来源不清。
17. **`QSEVINTX`**：题干用文字描述回顾区间（如 `PAST 7 DAYS`、`LIFETIME`）且不适合转成 ISO 8601 duration 时填；能转成 `QSEVLINT` 的优先用 `QSEVLINT`，不要两者写互相矛盾的内容。
18. **三层结构要分清**：条目（item）→ 维度/子量表（domain/subscale）→ 总分（total）。三层都可以有记录，但必须靠 `QSTESTCD`（条目/分数条目）与 `QSSCAT`（维度）区分；不要把维度分写成某个条目的分数，也不要把总分复制到每个条目上。
19. **CT 版本锁定**：`QSTESTCD`/`QSTEST` 的取值随 CDISC CT 版本变化（新增条目、修订措辞）。项目应在 define 中声明所用 CT 版本，并在 cSDRG 记录量表的版本、语言与计分规则来源；否则同一 `QSTESTCD` 在不同 CT 版本下可能含义不同。
20. **同一受试者同一量表同一时点只能有一套答案**：如果 CRF 允许重复填写（如补填），要按方案规则取一次有效记录，不能把两次填写的题都提交，否则 `QSCAT + QSTESTCD + VISITNUM` 会重复。

---

## 5. 与其他域的关系

- **与 [[DM_人口学]]**：`USUBJID` 必须一致；`QSDY` 依赖 `DM.RFSTDTC`；年龄/性别可用于判断某些量表（如老年抑郁量表）的适用性，但不进 QS。
- **与 [[SV_受试者访视]] / [[TV_试验访视]]**：`VISITNUM`/`VISIT`/`VISITDY` 来自访视体系；同一访视内的多个施测时点靠 `QSTPT` 区分。
- **与 [[RS_疾病反应与临床分类]]**：两者都属于 QRS。**QS 是“问卷/量表”，RS 是“疾病反应标准与临床分类”**。像 Child-Pugh 分级、RECIST 应答这类“对疾病状态做分级/分类判断”的工具进 RS；像 HAMD、SF-36 这类“逐题作答、按手册计分”的工具进 QS。判据不是“有没有分数”，而是**工具的性质**：成套问卷 → QS；分类/反应判定 → RS。
- **与 [[FT_功能测试]]**：三者合起来构成 QRS。步态、握力、6 分钟步行、TMT 等“让受试者做动作、由测试者记录表现”的工具进 FT；问卷式自评/他评进 QS。判断口诀是：**问题问出来、对方回答 → QS；让对方做动作、测试者打分 → FT；按标准把疾病状态归到某一类 → RS**。
- **与 [[LB_实验室检查]]**：结构同构（`--TESTCD` + 结果三件套 + `--STAT` + `--BLFL`），是学习 QS 的最佳参照物；区别是 QS 的“检项”来自量表 CT，且 `QSCAT` 为 Req。
- **与 [[AE_不良事件]] / [[CO_评论]]**：问卷中报告的不良事件应另行进入 AE；问卷记录本身留在 QS。需要说明“这条 AE 是由哪份问卷的哪道题引出的”，用 [[RELREC_记录关系]] 关联。
- **与 [[SUPP_补充限定]]（SUPPQS）**：量表版本、施测语言、计分规则来源、题目原文（>40 字符时）等非标信息放 SUPPQS，`RDOMAIN = QS`、`IDVAR = QSSEQ`。v3.4 的 QS 没有评价者变量，确需区分自评/他评时也放 SUPPQS。**不要为了放版本号而在 QS 里新增列。**
- **与 [[RELREC_记录关系]]**：QS 记录与 AE、CM、PR 等“由问卷结果触发的后续数据”之间需要显式关联时使用；同一受试者多份量表之间的对应关系一般不需要 RELREC。
- **与 ADaM（ADQS）**：QS 是 ADQS 的源数据；基线、变化值、应答分析都在 ADaM 完成，**不要把分析派生值反填回 QS**。

---

## 6. 完整示例记录

下面演示一位受试者在第 2 次访视完成 **EQ-5D-5L** 的 5 个维度题 + 1 个 EQ VAS 题。`RFSTDTC = 2024-03-01`，问卷日 `2024-03-05`，故 `QSDY = 5`；通过电子问卷采集，故 `QSMETHOD = ELECTRONIC`。

> 说明：`QSTESTCD` 的具体编码此处仅用于示意 QRS 命名规则（量表前缀 + 题号），实际提交请以 CDISC CT 中该量表**专属 codelist** 的 Submission Value 为准，不要照抄本文示例编码。

| STUDYID | DOMAIN | USUBJID | QSSEQ | QSTESTCD | QSTEST | QSCAT | QSSCAT | QSORRES | QSSTRESC | QSSTRESN | QSMETHOD | QSEVINTX | QSBLFL | VISITNUM | VISIT | QSDTC | QSDY |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| ABC-001 | QS | ABC-001-001 | 1 | EQ5D0101 | EQ5D01-Mobility | EQ-5D-5L | MOBILITY | No problems | 1 | 1 | ELECTRONIC | | | 2 | WEEK 2 | 2024-03-05 | 5 |
| ABC-001 | QS | ABC-001-001 | 2 | EQ5D0102 | EQ5D01-Self-care | EQ-5D-5L | SELF-CARE | Slight problems | 2 | 2 | ELECTRONIC | | | 2 | WEEK 2 | 2024-03-05 | 5 |
| ABC-001 | QS | ABC-001-001 | 3 | EQ5D0103 | EQ5D01-Usual activities | EQ-5D-5L | USUAL ACTIVITIES | Moderate problems | 3 | 3 | ELECTRONIC | | | 2 | WEEK 2 | 2024-03-05 | 5 |
| ABC-001 | QS | ABC-001-001 | 4 | EQ5D0104 | EQ5D01-Pain/discomfort | EQ-5D-5L | PAIN/DISCOMFORT | Severe problems | 4 | 4 | ELECTRONIC | | | 2 | WEEK 2 | 2024-03-05 | 5 |
| ABC-001 | QS | ABC-001-001 | 5 | EQ5D0105 | EQ5D01-Anxiety/depression | EQ-5D-5L | ANXIETY/DEPRESSION | No problems | 1 | 1 | ELECTRONIC | | | 2 | WEEK 2 | 2024-03-05 | 5 |
| ABC-001 | QS | ABC-001-001 | 6 | EQ5D0106 | EQ5D01-EQ VAS | EQ-5D-5L | GLOBAL HEALTH | 75 | 75 | 75 | ELECTRONIC | | | 2 | WEEK 2 | 2024-03-05 | 5 |

**这个例子在演示什么**：

- 一行一题：5 个维度题 + 1 个 VAS 题，共 6 行；`QSCAT` 全部为 `EQ-5D-5L`（Req），`QSSCAT` 标出维度。
- `QSORRES` 保留受试者看到的原始文字（`Slight problems`），`QSSTRESC`/`QSSTRESN` 是标准分（`2`）。**分级题不是把 2 直接写进 `QSORRES`**。
- VAS 行是数值型：`QSORRES = 75`、`QSSTRESC = "75"`、`QSSTRESN = 75`，三者一致。
- `QSMETHOD = ELECTRONIC` 表示电子采集（ePRO）；若同一研究改用纸笔，应填 `PAPER`，不能省略。
- `QSEVINTX` 为空：EQ-5D-5L 问的是“今天”的状态，没有回顾区间；若题目改为“过去 7 天”，可填 `QSEVLINT = -P7D` 或 `QSEVINTX = PAST 7 DAYS`。
- `QSBLFL` 留空是因为第 2 次访视不是基线；基线访视（如 SCREENING）的同一题目才标 `Y`。

如果该量表还有一个“总分”行，且是 eCRF 自动算出的，则应写成：`QSTESTCD` = 总分条目、`QSORRES` 为空、`QSSTRESC`/`QSSTRESN` = 总分、`QSDRVFL = Y`。

---

## 7. 常见错误与 Pinnacle 21 常报问题

1. **`QSCAT` 为空**：这是 Req 变量，缺了就无法知道题目属于哪份量表。P21 常见提示大意是“Required variable is null”。
2. **`QSCAT` 写法不统一**：同一量表出现 `EQ5D`、`EQ-5D`、`EQ-5D-5L` 三种写法，或大小写混用；应按 QRS Naming Rules 与 CT 统一。
3. **`QSTESTCD` 不在 CT**：用了自创缩写（如把 `BPR0103` 写成 `BPR_03`），或把量表前缀省掉，导致 CT 校验失败、也无法与其他研究比较。
4. **`QSTESTCD` 超 8 字符 / 含空格 / 小写 / 以数字开头**：都是硬性格式错误。
5. **`QSTEST` 超 40 字符**：把整段题干塞进去；应缩写，全文写进 study metadata（define 的 Comments）。
6. **`QSORRES` 里直接放分数**：原始回答文本丢失，审阅者无法核对“Strongly Agree → 4”的转换是否正确。
7. **`QSSTRESC` 整列为空**：它是 `Exp`，列必须存在；有结果时必须有值。
8. **`QSSTRESN` 有值但 `QSSTRESC` 为空**：数值必须能由字符结果得到，顺序不能颠倒。
9. **`QSSTAT = NOT DONE` 却有 `QSORRES`**：状态与结果互斥；P21 常见提示大意是“Result present when --STAT = NOT DONE”。
10. **未答的题被填成 0 分**：0 分是量表的最低等级，不是“缺失”；会导致总分与维度分系统性偏低。
11. **派生总分没标 `QSDRVFL`**：eCRF 自动算出的总分当成采集数据提交，`QSORRES` 却为空，审阅者无法判断来源。P21 常见提示大意是“Derived record not flagged”。
12. **`QSBLFL` 同一题多条 `Y`**：同一受试者、同一 `QSCAT + QSTESTCD` 只能有一条基线。
13. **`QSDTC` 非 ISO 8601 或被补全**：`2024/03/05`、`05-MAR-2024`，或只有年月却补成 `2024-03-01`。
14. **`QSDY` 算成 0**：`QSDTC = RFSTDTC` 时应为 1。
15. **`QSSEQ` 重复**：拆分数据集后跨文件重复，或在合并多份 CRF 模块时重复。
16. **拆分数据集时把 `DOMAIN` 改成 `QSADAS`**：`DOMAIN` 必须仍是 `QS`；改域名会让 P21 认为出现了未知域。
17. **版本信息丢失**：同一研究混用 EQ-5D-3L 与 5L、HAMD-17 与 21，却没有 `QSCAT` 区分或 SUPPQS 记录版本，分析时无法解释分数差异。
18. **仍按 v3.3 的 34 变量旧表提交**：保留了 `QSEVAL` 列（v3.4 已无该变量），或漏建 `QSMETHOD`/`QSEVINTX`；define 的变量清单会与 IG 对不上。
19. **`QSLOBXFL` 的 Core 仍写成 Perm**：v3.4 起该变量为 **Exp**；define 中 Core 未更新、或该列无取值逻辑，都会被审阅者指出。
20. **维度分/总分与条目混为一谈**：把 SF-36 的 `PHYSICAL FUNCTIONING` 维度分写成第 1 题的分数，或把总分重复写进每一条条目记录，导致分析时重复计算。
21. **同一时点重复作答未去重**：补填、重复录入导致同一 `QSCAT + QSTESTCD + VISITNUM` 出现两套答案，P21 常见提示大意是“duplicate records”。
22. **量表语言未记录**：多语言研究（如中文版 SF-36 与英文版并存）没有在 SUPPQS 或 define 中标明语言，分数无法解释。

---

## 8. v3.4 与 v3.3 差异（对照）

**v3.4 基线**：本域在 SDTMIG v3.4（对应 SDTM v2.0）中为 Findings 域，结构为 “One record per questionnaire per question per time point per visit per subject”，共 **35 个变量**；`QSCAT` 仍为 Req，结果三件套与 `QSDRVFL` 的用法不变。

| 变化 | v3.3 | v3.4 | 影响 |
|---|---|---|---|
| 新增变量 | — | `QSMETHOD`（Record Qualifier，Perm，C158113） | 可区分纸笔/电子/访谈等施测方式 |
| 新增变量 | — | `QSEVINTX`（Timing，Perm） | 回顾区间可用文字表达，补充 `QSEVLINT` |
| 删除变量 | `QSEVAL` | — | 变量表与 define 中删除该列，正文不再引用 |
| Core 变化 | `QSLOBXFL` Perm | `QSLOBXFL` Exp | define 中 Core 必须改为 Exp |
| 变量数 | 34 | 35 | 变量表 +2/−1 |
| CT | QRS codelists 旧版 | 随 CT 版本更新 | 核对各量表 supplement 与 `(QSCAT)` 术语版本 |

**从 v3.3 升级到 v3.4 的动作**：删 `QSEVAL` 列并清理 define/注释；补 `QSMETHOD`、`QSEVINTX` 两列；把 `QSLOBXFL` 的 Core 改为 Exp；按 `structures.txt` 复核 Key（含 `QSTPTREF`）；核对各量表 `QSTESTCD`/`QSTEST` 的 CT 版本与 `QSCAT` 的 value-level metadata。

---

## 相关笔记

- [[00_SDTM教程总索引]]
- [[03_域的分类与数据集结构]]
- [[04_变量角色与Core属性]]
- [[05_变量命名与派生规则]]
- [[06_日期时间与ISO8601]]
- [[07_受控术语与编码]]
- [[DM_人口学]]
- [[SV_受试者访视]]
- [[TV_试验访视]]
- [[LB_实验室检查]]
- [[RS_疾病反应与临床分类]]
- [[FT_功能测试]]
- [[AE_不良事件]]
- [[SUPP_补充限定]]
- [[RELREC_记录关系]]
- [[09_DefineXML与Pinnacle21]]
- [[10_版本差异_v3.3与v3.4]]
