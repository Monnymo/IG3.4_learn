---
title: TS 试验汇总（Trial Summary）
tags:
  - SDTM
  - SDTMIG34
  - 试验设计域
  - TS
category: 试验设计域
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
related:
  - "[[00_SDTM教程总索引]]"
  - "[[TA_试验臂]]"
  - "[[TE_试验元素]]"
  - "[[TI_入排标准]]"
  - "[[DM_人口学]]"
created: 2026-12-06
---

# TS 试验汇总（Trial Summary）

> 一句话：TS 是研究的"结构化简历"，用"参数—值"的方式一条条写明研究标题、期别、设计、盲态、臂数、药物、剂量、样本量、终点等；它描述的是整个研究，不是任何一位受试者。
>
> 读者定位：零基础。读完能看懂 `TSPARMCD`/`TSPARM`/`TSVAL` 三件套，能正确使用 `TSVALNF` 表示"空值的原因"，能写出版本声明，能避开 `TSVALCD`/`TSVCDREF`/`TSVCDVER` 的常见坑。

分类：试验设计域 ｜ 总索引：[[00_SDTM教程总索引]] ｜ 相关：[[TA_试验臂]]、[[TE_试验元素]]、[[TI_入排标准]]、[[DM_人口学]]、[[EX_暴露]]

> **零基础提示：TS 不是受试者数据，也没有 `USUBJID`。**
> TS 一行是"研究的一个特征"，例如"研究标题是什么""计划入组多少人""是否随机""是否双盲"。它不记录某位受试者的身高、用药或结局。受试者级的信息在 [[DM_人口学]]、[[EX_暴露]]、[[AE_不良事件]] 等域。TS 的 `TSSEQ` 也不是受试者内序号，而是"参数记录序号"，用来区分同一个参数的多次取值。

## 1. 用途与适用场景

TS（Trial Summary）让申办方以结构化方式提交研究的概要信息。它把方案、研究报告和注册信息中的关键事实压缩成"参数名—参数值"的清单，审阅者不用翻方案就能知道：

- 这项研究叫什么、什么期别、研究什么适应证；
- 是随机还是非随机、单盲/双盲/开放、平行还是交叉；
- 计划几条臂、计划多少受试者、实际多少受试者；
- 试验药是什么、剂量和给药频率是多少、对照是什么；
- 主要/次要/探索性目的是什么，对应的终点是什么；
- 研究起止日期、计划国家、申办方、注册号；
- 数据 cutoff 日期、适应性设计、分层因素等。

TS 还承担一个容易被忽视但很关键的职责：**声明本次提交遵循的版本**。SDTMIG v3.4 要求用 `TSPARMCD = SDTMIGVER` 声明 `TSVAL = 3.4`，用 `SDTMVER` 声明对应的 SDTM 版本 `2.0`，并用受控术语版本参数声明本次使用的 CT 版本。没有这些声明，审阅者无法判断数据集是按哪一版规范生成的。

**什么时候必须有 TS**：所有提交 SDTM 的研究都应提交 TS；它是研究层面的"元数据总表"。**什么时候不用**：TS 不放受试者级结果（去各受试者域）、不放研究设计矩阵（去 [[TA_试验臂]]）、不放入排标准全文（去 [[TI_入排标准]]）、不放实际给药记录（去 [[EX_暴露]]）。

**TS 与 TA/TE/TI 的分工**：

- TS：研究的"概要参数"，一条一个特征。
- TA：研究的"臂 × 元素"路径。
- TE：元素的"字典"。
- TI：入排标准全集。

四者都是设计域，都不含受试者数据，但粒度和用途不同。

### 1.1 参数大致分四类

TS 的参数看似杂乱，按用途可以分成四类，写作时逐类检查不容易漏：

1. **标识与版本类**：`TITLE`、`SPONSOR`、`REGID`、`TSPHASE`、`STYPE`、`SDTMIGVER`、`SDTMVER`、CT 版本。这类参数回答"这是什么研究、按什么规范提交"。
2. **设计与分组类**：`NARMS`、`RANDOM`、`TBLIND`、`TCNTRL`、`INTMODEL`、`ADDON`、`ADAPT`、`STRATFCT`、`RANDQT`。这类参数必须与 TA 的臂结构相互印证。
3. **药物与剂量类**：`TRT`、`CURTRT`、`DOSE`、`DOSFREQ`、`PCLAS`、`INTTYPE`。这类参数描述"给什么、给多少、多久给一次"，可用 `TSGRPID` 配对。
4. **人群与时间类**：`PLANSUB`、`ACTSUB`、`AGEMIN`、`AGEMAX`、`SEXPOP`、`HLTSUBJI`、`INDIC`、`TINDTP`、`LENGTH`、`SSTDTC`、`SENDTC`、`FCNTRY`。这类参数要与 TI、DM、SV 对得上。

按这四类逐项过一遍，再补目标/终点类（`OBJPRIM`、`OBJSEC`、`OUTMSPRI`、`OUTMSSEC`、`OUTMSEXP`）和 cutoff 类（`DCUTDTC`、`DCUTDESC`），基本就不会漏掉关键参数。

## 2. 数据集结构

| 项目 | 内容 |
|---|---|
| 所属类别 | Trial Design（试验设计域） |
| 数据集文件 | `ts.xpt` |
| 数据集 Label | Trial Summary Information |
| 结构（one record per …） | One record per trial summary parameter value（每个试验汇总参数值一行） |
| Key | `STUDYID, TSPARMCD, TSSEQ`；业务上还需 `TSGRPID` 辅助定位同参数的多个取值 |
| 是否有 `--SEQ` | **有 `TSSEQ`**，且为 Req。它不是受试者内序号，而是参数记录序号 |
| 典型记录量级 | 20–80 行；参数多、多国家、多终点时可上百行 |
| 排序 | **没有顺序要求**；示例中的顺序只是习惯，不能当成规范 |
| 数据集版本 | 源表写 `Trial Summary Information — Trial Design, Version 3.4` |

**什么进 TS**：

- 研究层面的计划与实际特征：标题、期别、适应证、研究类型、设计、盲态、对照、臂数、样本量、药物、剂量、频率、终点、国家、申办方、注册号、起止日期、数据 cutoff 等。
- 同一参数的多个值：例如两个 `TTYPE`（EFFICACY、SAFETY）、三个 `FCNTRY`（USA、CAN、MEX）、两个 `OBJSEC`。
- 版本声明：`SDTMIGVER`、`SDTMVER`、CT 版本参数。

**什么不进 TS**：

- 受试者级数据：`USUBJID`、人口学、给药、AE、实验室检查。
- 逐条入排标准（去 TI）。
- 臂与元素的逐行设计（去 TA/TE）。
- 非标参数：参数集合可扩展（源表说明 `TSPARM` 的受控术语可扩展），但新增参数的含义必须在 TS 元数据中解释，不能随意造词。

> **零基础提示：TS 的 `TSSEQ` 和 AE 的 `AESEQ` 不是一回事。**
> `AESEQ` 是"某位受试者第几条 AE"，在受试者内唯一；`TSSEQ` 是"TS 数据集第几条参数记录"，在整个数据集内唯一。因为 TS 没有受试者，同一个参数可以出现多次（例如 `TTYPE` 两条），每次给不同 `TSSEQ`。不要把 `TSSEQ` 理解成"第几个受试者"。

## 3. 变量逐个说明

按源表顺序列出全部 11 个变量，`Perm` 变量也列出。

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| STUDYID | Study Identifier | Char | Identifier | Req | 研究编号 | 全研究统一的研究标识，与 TA、TE、TI、DM 一致 |
| DOMAIN | Domain Abbreviation | Char | Identifier | Req | 固定值 `TS` | 本域缩写，每行都填 `TS` |
| TSSEQ | Sequence Number | Num | Identifier | Req | 整数 | **参数记录序号**，保证数据集内唯一；同一 `TSPARMCD` 有多条记录时，每条给不同 `TSSEQ` |
| TSGRPID | Group ID | Char | Identifier | Perm | 自由文本 | **组标识**：把若干相关参数绑成一组，例如把 `DOSE=50` 与 `DOSFREQ=BID` 绑为一组；TS 没有受试者，组内记录不受"同一受试者"限制 |
| TSPARMCD | Trial Summary Parameter Short Name | Char | Topic | Req | `(TSPARMCD)`；≤8 字符 | **参数短名**，TS 的 Topic；如 `TITLE`、`NARMS`、`RANDOM`、`TBLIND`、`TRT`、`DOSE`；参数集合可扩展，新增项要在元数据解释 |
| TSPARM | Trial Summary Parameter | Char | Synonym Qualifier | Req | `(TSPARM)`；≤40 字符 | **参数全名**，如 `Trial Title`、`Planned Number of Arms`；必须与 `TSPARMCD` 一一对应 |
| TSVAL | Parameter Value | Char | Result Qualifier | Exp | `*` | **参数值**，如标题文本、`3.4`、`Y`、`DOUBLE BLIND`、`Gabapentin`；只有 `TSVALNF` 有值时才可为空；超过 200 字符要拆到 `TSVAL1`–`TSVALn` |
| TSVALNF | Parameter Value Null Flavor | Char | Result Qualifier | Perm | ISO 21090 NullFlavor，如 `PINF`、`NA`、`UNK` | **空值原因**：仅当 `TSVAL` 为空时填；`TSVAL` 有值时必须为空。`PINF` 表示正无穷（如年龄无上限），`NA` 表示不适用 |
| TSVALCD | Parameter Value Code | Char | Result Qualifier | Exp | `*` | **参数值的代码**：当 `TSVAL` 有受控术语或外部术语时填，如 `C49488`（Y 的 CDISC 代码）、`6CW7F3G59X`（Gabapentin 的 UNII）；长度可超过 8；无 CT 时为空 |
| TSVCDREF | Name of the Reference Terminology | Char | Result Qualifier | Exp | 自由文本 | **代码系统名称**：`CDISC`、`SNOMED`、`UNII`、`ISO 8601`、`ISO 3166`、`DUNS`、`MED-RT`、`ClinicalTrials.GOV` 等 |
| TSVCDVER | Version of the Reference Terminology | Char | Result Qualifier | Exp | 自由文本 | **代码系统版本**：如 CDISC CT 的 `2011-06-10`；没有版本号时可空 |

### 3.1 容易混淆的变量

**`TSPARMCD` 与 `TSPARM`**：前者是 ≤8 字符的短代码，是 Topic，用于程序连接与 CT；后者是 ≤40 字符的全名，给人读。两者是 1:1：同一个 `TSPARMCD` 不能对应两个不同 `TSPARM`。最常见的错误是 `TSPARMCD = TBLIND` 却把 `TSPARM` 写成 `Trial Blind`（应为 `Trial Blinding Schema`）。

**`TSVAL` 与 `TSVALNF`**：两者是"互斥"的。`TSVAL` 有值 → `TSVALNF` 必须空；`TSVAL` 为空 → `TSVALNF` 必须有值。`TSVAL` 不能"无缘无故"为空。`TSVALNF` 不是"缺失值标记"，而是"缺失的原因"，例如 `PINF`（年龄无上限）、`NA`（该参数不适用）、`UNK`（未知）。

**`TSVALCD`、`TSVCDREF`、`TSVCDVER` 三件套**：`TSVALCD` 是代码，`TSVCDREF` 是代码系统名，`TSVCDVER` 是代码系统版本。只有 `TSVAL` 有受控术语/外部术语时才需要 `TSVALCD`；例如 `TSPARMCD = TITLE`、`PLANSUB` 时，`TSVALCD` 应为空。`TSVALCD` 有值时，通常应同时有 `TSVCDREF`；`TSVCDVER` 有版本就填，没有可空。

**`TSSEQ` 与 `TSGRPID`**：`TSSEQ` 保证每条记录唯一；`TSGRPID` 把语义相关的多条记录绑在一起。两者不是替代关系：同一组内的记录仍有各自不同的 `TSSEQ`。

**`TSPARMCD` 的 `BLIND` 与 `TBLIND`**：TS 的盲态参数短名是 `TBLIND`（Trial Blinding Schema），不是 `BLIND`。写作时以 `(TSPARMCD)` codelist 为准，不要凭中文直译造代码。

**`TSPARM` 与 `TSVAL` 的"谁描述谁"**：`TSPARM` 是"问的是什么"，`TSVAL` 是"答的是什么"。例如 `TSPARM = Planned Number of Arms`，`TSVAL = 3`。不要把标题写进 `TSPARM`，也不要把参数名写进 `TSVAL`。

**关于 `TSLOC`**：SDTMIG v3.4 的 TS 只有 11 个变量，**没有 `TSLOC`**。不要因为看到其他材料提到 `TSLOC` 就自行加列；若项目或后续版本确实使用该变量，应先以对应版本的规范与 define 核实其 Label、Role、Core 和含义，再决定是否纳入。对 v3.4 数据集而言，加了 `TSLOC` 反而会造成 define 与标准不一致。

## 4. 关键派生规则

1. **一条参数值一行**：先列参数清单，再逐个填值。同一参数有多个值时（如两个 `TTYPE`、三个 `FCNTRY`），每个值一行，`TSSEQ` 不同。
2. **参数取自 CT 与附录**：`TSPARMCD`/`TSPARM` 优先用 `(TSPARMCD)`/`(TSPARM)` 受控术语中的标准项；纳入/排除哪些参数按 IG 附录的 Trial Summary Codes 执行。源表说明 `TSPARM` 的受控术语可扩展，新增参数必须在 TS 元数据中说明含义。
3. **`TSPARMCD` 长度与写法**：≤8 字符，短、稳定、大写；`TSPARM` ≤40 字符，使用 CT 的标准全名。两者一一对应。
4. **`TSSEQ` 唯一**：整个 TS 数据集内不能重复；同一 `TSPARMCD` 的多条记录必须给不同 `TSSEQ`。TS 不要求参数按任何顺序排列。
5. **`TSGRPID` 绑定相关参数**：当同一参数有多个值、且这些值需要与其他参数配对时，用 `TSGRPID` 分组。例如 50 mg BID 与 100 mg Q24H 两个剂量方案，可把 `DOSE=50` + `DOSFREQ=BID` 设为一组，`DOSE=100` + `DOSFREQ=Q24H` 设为另一组。
6. **`TSVAL` 超过 200 字符**：按 IG 的长文本规则拆成 `TSVAL`、`TSVAL1`、`TSVAL2`……；`TSVAL` 放第一段，后续列依次放。define 中要声明这些附加列。
7. **`TSVAL` 与 `TSVALNF` 互斥**：`TSVAL` 为空时 `TSVALNF` 必须填；`TSVAL` 有值时 `TSVALNF` 必须空。`TSVALNF` 用 ISO 21090 NullFlavor 的枚举值，不要自造 `NONE`、`MISSING`。
8. **`TSVALCD` 只在有代码系统时填**：`TITLE`、`PLANSUB` 这类自由文本/数字参数，`TSVALCD` 为空；`TSVAL` 有 CT 或外部术语时（如 `Y`、`DOUBLE BLIND`、`Gabapentin`、`USA`），填对应代码并配 `TSVCDREF`/`TSVCDVER`。
9. **版本声明必须写全**：`TSPARMCD = SDTMIGVER`，`TSVAL = 3.4`；`TSPARMCD = SDTMVER`，`TSVAL = 2.0`；CT 版本用对应参数（CT 中 `SDTMCTVER`）声明，`TSVAL` 填项目实际 CT 包的版本标识。三者的 `TSVALCD` 通常为空，`TSVCDREF` 可填 `CDISC`。
10. **年龄参数用 ISO 8601 时长**：`AGEMIN`/`AGEMAX` 的 `TSVAL` 写成 `P18Y`、`P70Y` 这种时长；没有上限时 `TSVAL` 空、`TSVALNF = PINF`；没有下限时可用 `NINF`。
11. **`NARMS` 与 TA 对齐**：`NARMS` 是计划臂数，应等于 [[TA_试验臂]] 中不同 `ARMCD` 的个数；`PLANSUB` 是计划样本量，`ACTSUB` 是实际样本量，三者不要混。
12. **目标与终点成对**：没有区分主/次要目标时，所有目标都放 `OBJPRIM`；非主要目标（Secondary、Tertiary、Exploratory）都放 `OBJSEC`。主要目标对应的终点放 `OUTMSPRI`，次要目标对应的终点放 `OUTMSSEC`，其余放 `OUTMSEXP`。同一终点可对应多个目标，允许多条记录。
13. **适应证的空值处理**：以治疗/诊断/预防疾病为目的的研究，`INDIC` 填适应证；纯健康志愿者、仅采集 PK 的临床药理研究没有适应证，`TSVAL` 空、`TSVALNF = NA`。
14. **TS 不做受试者级派生**：TS 的值来自方案、统计报告、注册信息，不是从 DM/EX 逐人汇总出来的；`ACTSUB` 等实际值可以来自数据库计数，但 TS 本身仍是研究级。

> 示例：`TSPARMCD = AGEMAX`，若方案规定"无年龄上限"，不能写 `TSVAL = NONE`，而应 `TSVAL` 空、`TSVALNF = PINF`；若某参数不适用，用 `TSVALNF = NA`；若未知，用 `UNK`。

### 4.1 Null Flavor 的层级与选值

ISO 21090 的 NullFlavor 不是随便挑一个"缺失"词，而是有层级的。最上层是 `NI`（No information），只说明"值缺失"；往下才是 `NA`（不适用）、`MSK`（因隐私被遮蔽）、`UNK`（未知）、`INV`（值不合法）等；再往下才是 `PINF`/`NINF`（正/负无穷）、`ASKU`（问过但不知道）、`NASK`（没问）等更具体的原因。选值原则是"能说多具体就说多具体"：

- 方案明确不设上限 → `PINF`，不要用 `NI`。
- 该参数在本研究不适用（健康志愿者 PK 研究的适应证）→ `NA`。
- 确实不知道 → `UNK`；问过受试者但对方不知道 → `ASKU`。
- 因为隐私不能提供 → `MSK`。

`TSVALNF` 只用于 `TSVAL` 为空的情况；如果值存在，哪怕不完整，也先填 `TSVAL`，不要用 NullFlavor 代替真实值。

### 4.2 `TSGRPID` 的典型用法

`TSGRPID` 解决"参数配对"问题。最典型的是剂量与频率：研究比较 50 mg BID 和 100 mg Q24H 两个方案，如果只写两条 `DOSE` 和两条 `DOSFREQ`，审阅者无法知道哪个剂量配哪个频率。用 `TSGRPID` 把 `DOSE=50` + `DOSFREQ=BID` 绑成一组，把 `DOSE=100` + `DOSFREQ=Q24H` 绑成另一组，关系就清楚了。多国家、多终点、多注册号也可以用同样方法分组。注意 `TSGRPID` 不是 `TSSEQ` 的替代品：同组内每条记录仍有唯一 `TSSEQ`。

## 5. 与其他域的关系

- **与 [[TA_试验臂]]（强关联）**：`NARMS` 应等于 TA 中不同 `ARMCD` 的数量；`TRT`、`DOSE`、`TBLIND`、`RANDOM` 等参数应与 TA 的臂结构一致。TS 说"2 臂、随机、双盲"，TA 就应有 2 个 `ARMCD` 和对应的 `TABRANCH`。
- **与 [[TE_试验元素]]**：`TRT` 对应治疗元素中的药物，`DOSE`/`DOSFREQ` 对应治疗元素的给药方案，`LENGTH` 应能覆盖各元素计划时长之和。TS 与 TE 对不上，往往说明方案摘要或元素定义有一处写错。
- **与 [[TI_入排标准]]**：`AGEMIN`/`AGEMAX`、`SEXPOP`、`PLANSUB` 等参数应与 TI 的年龄、性别、样本量标准相互印证。
- **与 [[DM_人口学]]**：TS 是研究级，DM 是受试者级；`ACTSUB` 应等于 DM 中受试者数（按项目对"实际入组"的定义），但 TS 不记录具体 `USUBJID`。DM 的 `ARMCD` 应能在 TA 找到，而 TA 的臂数与 TS 的 `NARMS` 一致。
- **与 [[EX_暴露]]**：TS 的 `TRT`、`DOSE`、`DOSFREQ`、`TCNTRL` 是计划层面的摘要；EX 是实际给药记录。两者不一致时，应能解释为方案调整或实际偏离，而不是直接改 TS。
- **与 [[SV_受试者访视]]**：`LENGTH`、`SSTDTC`、`SENDTC` 与访视安排、研究周期应对得上。
- **与 [[TI_入排标准]]、[[IE_未满足入排标准]]**：TS 的 `INDIC`、`TITLE` 帮助理解 TI 的疾病背景；IE 记录个体未满足的标准，与 TS 无直接记录级关联。
- **与 [[SUPP_补充限定]]**：`TSPARMCD` 可扩展，但扩展参数的含义应写在 TS 元数据/define 中；若只是补充说明而非新参数，不要滥用 SUPPTS。
- **与 [[RELREC_记录关系]]**：TS 一般不需要 RELREC；参数之间的配对用 `TSGRPID` 表达，不用 RELREC。

## 6. 完整示例记录

下面演示 ABC-001 的核心汇总参数，包含版本声明、标题、臂数、随机与盲态。所有记录都属于研究层面，没有 `USUBJID`。

| STUDYID | DOMAIN | TSSEQ | TSGRPID | TSPARMCD | TSPARM | TSVAL | TSVALNF | TSVALCD | TSVCDREF | TSVCDVER |
|---|---|---|---|---|---|---|---|---|---|---|
| ABC-001 | TS | 1 | | SDTMIGVER | SDTMIG Version | 3.4 | | | CDISC | |
| ABC-001 | TS | 2 | | SDTMVER | SDTM Version | 2.0 | | | CDISC | |
| ABC-001 | TS | 3 | | TITLE | Trial Title | A 12-Week, Randomized, Double-Blind, Placebo-Controlled Study of Drug A in Adults with Disease X | | | | |
| ABC-001 | TS | 4 | | NARMS | Planned Number of Arms | 2 | | | | |
| ABC-001 | TS | 5 | | RANDOM | Trial is Randomized | Y | | C49488 | CDISC | 2011-06-10 |
| ABC-001 | TS | 6 | | TBLIND | Trial Blinding Schema | DOUBLE BLIND | | C15228 | CDISC | 2011-06-10 |

**这个例子在演示什么**：

- 每行一个参数值；`TSSEQ` 从 1 到 6 唯一，`TSGRPID` 为空表示这些参数不需要分组。
- 前两行是**版本声明**：`SDTMIGVER = 3.4`、`SDTMVER = 2.0`。实际项目还应再加一条 CT 版本声明（CT 中 `SDTMCTVER`），`TSVAL` 填项目所用 CT 包的版本。
- `TITLE` 是长文本，`TSVALCD` 为空，因为没有代码系统；`TSVCDREF`/`TSVCDVER` 也空。
- `RANDOM = Y` 和 `TBLIND = DOUBLE BLIND` 有 CDISC CT 代码，因此 `TSVALCD` 分别为 `C49488`、`C15228`，并配 `TSVCDREF = CDISC`、`TSVCDVER = 2011-06-10`。
- `NARMS = 2` 与 TA 的两条臂（`A`、`B`）一致。

### 6.1 常用 TS 参数速查

下表不是一组记录，而是写 TS 时的参数清单。实际项目按 IG 附录与方案取舍，`TSVAL` 只是典型写法。

| TSPARMCD | TSPARM | 典型 TSVAL | 说明 |
|---|---|---|---|
| TITLE | Trial Title | 研究标题全文 | 必填；可超过 200 字符，需拆 `TSVAL1`–`TSVALn` |
| NARMS | Planned Number of Arms | `2` | 计划臂数，应与 TA 的 `ARMCD` 数一致 |
| RANDOM | Trial is Randomized | `Y` / `N` | 是否随机；CT 代码如 `C49488`/`C49487` |
| TBLIND | Trial Blinding Schema | `DOUBLE BLIND` / `SINGLE BLIND` / `OPEN LABEL` | 盲态；不要写成 `BLIND` |
| TCNTRL | Control Type | `PLACEBO` / `ACTIVE` / `NONE` | 对照类型 |
| TRT | Investigational Therapy or Treatment | `Drug A` | 试验药；常配 UNII 代码 |
| DOSE | Dose per Administration | `50` | 单次剂量；常与 `DOSEU`、`DOSFREQ` 配合 |
| DOSFREQ | Dosing Frequency | `BID` / `Q24H` | 给药频率；用 `TSGRPID` 与 `DOSE` 配对 |
| TPHASE | Trial Phase Classification | `Phase II Trial` | 期别；如不适用可用 `TSVALNF = NA` |
| TTYPE | Trial Type | `EFFICACY` / `SAFETY` | 可多条，`TSSEQ` 不同 |
| INDIC | Trial Disease/Condition Indication | `Influenza` / 疾病名 | 纯健康志愿者 PK 研究可空，`TSVALNF = NA` |
| TINDTP | Trial Intent Type | `TREATMENT` / `PREVENTION` / `DIAGNOSIS` | 研究意图 |
| PLANSUB | Planned Number of Subjects | `300` | 计划样本量，无代码系统 |
| ACTSUB | Actual Number of Subjects | `304` | 实际样本量 |
| LENGTH | Trial Length | `P12M` | 研究总时长，ISO 8601 |
| AGEMIN | Planned Minimum Age of Subjects | `P18Y` | 计划最小年龄，ISO 8601 时长 |
| AGEMAX | Planned Maximum Age of Subjects | `P70Y` 或空 + `TSVALNF=PINF` | 无上限用 `PINF` |
| SEXPOP | Sex of Participants | `BOTH` / `M` / `F` | 性别范围 |
| STYPE | Study Type | `INTERVENTIONAL` | 研究类型 |
| INTMODEL | Intervention Model | `PARALLEL` / `CROSSOVER` | 干预模型，应与 TA 设计一致 |
| ADDON | Added on to Existing Treatments | `Y` / `N` | 是否叠加治疗 |
| ADAPT | Adaptive Design | `Y` / `N` | 是否适应性设计 |
| HLTSUBJI | Healthy Subject Indicator | `Y` / `N` | 是否健康受试者 |
| STRATFCT | Stratification Factor | `SEX` | 分层因素，可多条 |
| RANDQT | Randomization Quotient | `0.67` | 随机比例 |
| FCNTRY | Planned Country of Investigational Sites | `USA` / `CAN` | 计划国家，ISO 3166 代码，可多条 |
| SPONSOR | Clinical Study Sponsor | 申办方名称 | 常配 DUNS 代码 |
| REGID | Registry Identifier | `NCT123456789` | 注册号，可多条 |
| OBJPRIM | Trial Primary Objective | 主要目的文本 | 无法区分主次时全部放这里 |
| OBJSEC | Trial Secondary Objective | 次要目的文本 | 可多条 |
| OUTMSPRI | Primary Outcome Measure | 主要终点 | 与主要目的对应 |
| OUTMSSEC | Secondary Outcome Measure | 次要终点 | 可多条 |
| OUTMSEXP | Exploratory Outcome Measure | 探索性终点 | 可多条 |
| SDMDUR | Stable Disease Minimum Duration | `P3W` | 肿瘤研究常用 |
| CRMDUR | Confirmed Response Minimum Duration | `P28D` | 肿瘤研究常用 |
| DCUTDTC | Data Cutoff Date | `2024-06-30` | 数据截止日，常与 `DCUTDESC` 用 `TSGRPID` 配对 |
| DCUTDESC | Data Cutoff Description | `DATABASE LOCK` | 截止类型 |

> **注意：TS 没有 `USUBJID`。** 若要看受试者级数据如何与 TS 呼应，可看 DM 中 `ABC-001-001` 的记录：其 `STUDYID = ABC-001`、`ARMCD = A`、`ARM = Drug A`。TS 的 `NARMS = 2` 说明研究计划有两条臂，DM 的 `ARMCD` 必须是其中之一，TA 则给出该臂的完整路径。TS 本身不出现这位受试者的任何标识。

| USUBJID | STUDYID | ARMCD | ARM | ACTARMCD | ACTARM |
|---|---|---|---|---|---|
| ABC-001-001 | ABC-001 | A | Drug A | A | Drug A |

## 7. 常见错误与 Pinnacle 21 常报问题

1. **缺版本声明**：TS 没有 `SDTMIGVER`，或写错成 `3.3`；也没有 `SDTMVER` 和 CT 版本声明。审阅者无法确认数据集遵循的规范版本。
2. **`SDTMIGVER` 与项目实际不符**：数据集按 v3.4 生成，却声明 `3.3`，或反过来。声明值必须与 define、实际变量集一致。
3. **`TSPARMCD` 不在 CT**：拼写错误（如 `TITEL`）、大小写不一致、用了中文；P21 常见提示大意是"value not found in codelist"。
4. **`TSPARMCD` 与 `TSPARM` 不匹配**：代码是 `TBLIND`，全名却写 `Trial Blind` 或 `Blinding`；应使用 CT 规定的全名。
5. **`TSPARMCD` 超过 8 字符或 `TSPARM` 超过 40 字符**：变量长度超限，define 与数据集不一致。
6. **`TSSEQ` 重复或缺失**：`TSSEQ` 是 Req 且必须唯一；同一 `TSPARMCD` 多条记录却给同一个 `TSSEQ`。
7. **`TSVAL` 为空但没有 `TSVALNF`**：空值没有原因，违反"`TSVAL` 为空时 `TSVALNF` 必须填"。
8. **`TSVAL` 有值却填了 `TSVALNF`**：两者必须互斥。
9. **`TSVALNF` 用了自造值**：写 `NONE`、`MISSING`、`NOT APPLICABLE`；应使用 ISO 21090 NullFlavor 的枚举，如 `PINF`、`NA`、`UNK`。
10. **`TSVALCD` 该空不空 / 该填不填**：`TITLE`、`PLANSUB` 填了代码；或 `RANDOM = Y` 有 CT 却没填 `C49488` 和 `TSVCDREF`。
11. **`TSVCDREF`/`TSVCDVER` 缺失或错误**：有 `TSVALCD` 却没有代码系统名；或版本号写成 `V2011`。应写 `CDISC`、`SNOMED`、`UNII`、`ISO 8601` 等标准名称。
12. **年龄参数不是 ISO 8601**：`AGEMIN = 18`、`AGEMAX = 70 years`；应写 `P18Y`、`P70Y`。无上限写成 `NONE` 而不是 `PINF`。
13. **`NARMS` 与 TA 不一致**：TS 写 3 臂，TA 只有 2 个 `ARMCD`；或 TS 写 2 臂，TA 有 3 个。
14. **`PLANSUB` 与 `ACTSUB` 混用**：把实际入组数填进 `PLANSUB`，或反过来；两者语义不同。
15. **`TSGRPID` 使用不当**：把不相关的参数绑成一组，或同一 `DOSE`/`DOSFREQ` 配对却不用 `TSGRPID`，导致无法区分两个剂量方案。
16. **长文本未拆分**：`TITLE` 超过 200 字符仍全部塞在 `TSVAL`，没有 `TSVAL1`–`TSVALn`。
17. **把 TS 当受试者数据**：出现 `USUBJID`、`SUBJID`，或试图在 TS 里记录个体结果。
18. **盲目照抄示例顺序**：认为 TS 参数必须按示例顺序排列。IG 明确没有顺序要求，排序不是校验点。

## 8. v3.4 与 v3.3 差异（对照）

**v3.4 基线**：TS 在 SDTMIG v3.4（对应 SDTM v2.0）中仍是 one record per trial summary parameter value，Key 为 `STUDYID, TSPARMCD, TSSEQ`，共 **11 个变量**；版本声明为 `TSPARMCD = SDTMIGVER`、`TSVAL = 3.4`，`TSPARMCD = SDTMVER`、`TSVAL = 2.0`。

| 变化 | v3.3 | v3.4 | 影响 |
|---|---|---|---|
| 变量集/结构 | 11 个变量 | 11 个变量，结构同左 | 变量集/结构一致 |
| 版本声明 | `SDTMIGVER = 3.3`、`SDTMVER = 1.7` | `SDTMIGVER = 3.4`、`SDTMVER = 2.0` | 必须同步改写 `TSVAL` |
| CT | 旧 CT 包版本 | 随 v3.4 CT 包 | 复核 `TSPARMCD`/`TSPARM` 词条与 CT 版本 |
| 数据集版本 | Version 3.2 | Version 3.4 | define 中版本声明改为 3.4 |

**从 3.3 升级到 3.4 的动作**：把 `SDTMIGVER` 的 `TSVAL` 改为 `3.4`、`SDTMVER` 的 `TSVAL` 改为 `2.0`，CT 版本参数换成新包版本；复核新增/调整的 `TSPARMCD` 词条。变量集/结构一致，差异在 CT 版本与 define 版本声明（含 `SDTMIGVER`/`SDTMVER` 的取值）。

全项目级变化（SV 扩展、GF/CP/BE/BS/RELSPEC 新增、MO 退役、IS 调整）见 [[10_版本差异_v3.3与v3.4]]；TS 与这些域无直接结构关系。

## 相关笔记

- [[00_SDTM教程总索引]]
- [[03_域的分类与数据集结构]]
- [[04_变量角色与Core属性]]
- [[05_变量命名与派生规则]]
- [[07_受控术语与编码]]
- [[TA_试验臂]]
- [[TE_试验元素]]
- [[TI_入排标准]]
- [[TV_试验访视]]
- [[DM_人口学]]
- [[EX_暴露]]
- [[SV_受试者访视]]
- [[SUPP_补充限定]]
- [[09_DefineXML与Pinnacle21]]
- [[10_版本差异_v3.3与v3.4]]
