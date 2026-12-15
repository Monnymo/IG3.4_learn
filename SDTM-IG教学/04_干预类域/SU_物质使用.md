---
title: SU 物质使用（Substance Use）
tags:
  - SDTM
  - SDTMIG34
  - 干预类
  - SU
category: 干预类域
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
related:
  - "[[00_SDTM教程总索引]]"
  - "[[DM_人口学]]"
  - "[[CM_合并用药]]"
  - "[[ML_餐食]]"
  - "[[EX_暴露]]"
  - "[[SUPP_补充限定]]"
created: 2026-12-06
---

# SU 物质使用（Substance Use）

> 一句话：SU 记录受试者对**烟、酒、咖啡因**等物质的日常使用情况（种类、量、频次、起止/相对时间），常用于评估那些“针对慢性物质使用不良影响”的疗法。
>
> 读者定位：零基础。读完能看懂 SU 的 spec、知道烟酒咖啡为什么单独成域、能用相对时点变量表达“一直吸/已戒”、能处理“从未使用”和“没收集到”的区别。
> 版本：SDTMIG v3.4（对应 SDTM v2.0）。

分类：干预类域 ｜ 总索引：[[00_SDTM教程总索引]] ｜ 相关：[[CM_合并用药]]、[[ML_餐食]]、[[EX_暴露]]、[[DM_人口学]]

---

## 1. 用途与适用场景

SU（Substance Use）属于 **Interventions（干预类）** 域。它装的是“受试者主动摄入的、非治疗目的的物质”，最典型的是：

- **烟草**：香烟（cigarettes）、雪茄（cigars）、烟斗、嚼烟等。
- **酒精**：啤酒（beer）、葡萄酒（wine）、烈酒等。
- **咖啡因**：咖啡（coffee）、茶（tea）、含咖啡因饮料等。

IG 说明这个域的信息可能**独立于计划的研究评估**，也可能是研究的**关键结局**（例如评估某种戒烟/戒酒疗法的疗效）。在很多研究里，SU 只需要回答一个简单问题，如“你有没有吸过烟？”，此时大量限定变量根本用不上。

**什么时候用 SU：**

- 研究需要收集受试者吸烟/饮酒/咖啡因使用史（现在用、过去用、从不用）。
- 某疗法的目标是“减轻慢性物质使用的影响”，需要基线/随访的物质使用量。
- 方案要求按预指定清单询问“是否使用某类物质”。

**什么时候不用 SU：**

- 作为**药物**使用的物质（如尼古丁贴片作为戒烟药、酒精作为消毒剂）→ 按用途进 [[CM_合并用药]] 或 [[AG_操作剂]]。
- **餐食、营养品、普通饮料**（不含咖啡因的）→ [[ML_餐食]]。
- **咖啡因饮料作为 PK 研究中的餐食/饮品**，若研究关注的是“随餐摄入”而非“物质使用”，可能进 ML；若关注的是咖啡因摄入本身，进 SU（见第 5 节边界）。
- 试验药本身 → [[EX_暴露]]。

> **零基础提示：SU 和 CM 都记“吃了什么”，怎么分？**
> 看**目的**。为治病、缓解症状而摄入 → CM；为习惯/嗜好/社交而摄入（烟、酒、咖啡）→ SU。同一个“酒”，如果是方案给受试者喝的“试验用酒精饮料”，那是 EX；如果是受试者自己日常喝的，那是 SU。**物质使用关注的是生活习惯，不是治疗。**

### 1.1 典型问卷怎么落成 SU

**吸烟史问卷。** 问“现在吸 / 过去吸 / 从不吸”“每天几包”“戒烟年份”。现在吸：用 `SUSTTPT`/`SUSTRTPT`/`SUENTPT`/`SUENRTPT` 表达“评估日之前开始、评估日仍在继续”；过去吸：`SUENDTC` 填戒烟年份（可只到年）；从不吸：可以不建记录，也可以建 `SUOCCUR = N` 的记录。

**咖啡因当日摄入。** 问“今天喝了几杯什么”。每种饮料一条，`SUDOSE` 填杯数、`SUDOSU = CUP`、`SUDOSFRQ = PER DAY`、`SUSTDTC = SUENDTC = 评估日`。

**酒精使用。** 问“每周喝几次、每次多少”。`SUDOSE` 填每次量、`SUDOSU` 填单位（如 `BOTTLE`）、`SUDOSFRQ` 填频次（如 `PER WEEK`）。

**预指定清单。** 问“是否使用过某类物质”。`SUPRESP = Y`、`SUOCCUR = Y/N`；即使“没用”，也建一条 `SUOCCUR = N` 的记录，保留阴性结果。

同一个受试者可能同时有吸烟、饮酒、咖啡因多类记录，靠 `SUCAT` 分组；同一物质在不同访视重复询问时，加 `VISITNUM` 区分时点。

---

## 2. 数据集结构

| 项目 | 内容 |
|---|---|
| 所属类别 | Interventions（干预类域） |
| 标准版本 | SDTMIG v3.4（对应 SDTM v2.0） |
| 数据集文件 | `su.xpt` |
| 数据集 Label | Substance Use |
| 结构（one record per …） | **One record per substance type per reported occurrence per subject**（每个受试者、每种物质、每次报告的使用一行） |
| Key 变量 | `STUDYID, USUBJID, SUTRT, SUSTDTC` |
| 是否有 `--SEQ` | **有**，即 `SUSEQ`，Req |
| 典型记录量级 | 每受试者数条（烟、酒、咖啡各一条很常见）；详细问卷可更多 |
| 排序 | 按 `USUBJID, SUSEQ` |
| 变量前缀 | `SU` |

**“one record per substance type per reported occurrence” 怎么理解**：

- 同一种物质（如香烟）在不同时点报告了两次（基线、随访），可建两条，用 `VISITNUM` 区分。
- 同一时点报告了多种物质（香烟 + 咖啡 + 啤酒），各建一条。
- “从未吸烟”的受试者可以**不建**烟草记录；也可以建一条 `SUOCCUR = N` 的记录表达“问过、没用”。两种做法 IG 都认可，取决于方案是否要求记录阴性结果。

**什么进什么不进（一句话判断）**：

- 进：烟、酒、咖啡因等习惯性摄入的种类、量、频次、起止/相对时间。
- 不进：治疗用药（→CM）、餐食营养（→ML）、试验药（→EX）。

---

## 3. 变量逐个说明

按源表顺序列出**全部 37 个变量**，`Perm` 一个不省。本域 v3.4 无新增变量，变量集与结构同上一版。

### 3.1 标识类（Identifier）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| STUDYID | Study Identifier | Char | Identifier | Req | 研究编号 | 全研究统一 |
| DOMAIN | Domain Abbreviation | Char | Identifier | Req | 固定值 `SU` | 本域缩写 |
| USUBJID | Unique Subject Identifier | Char | Identifier | Req | 全研究唯一 | 与 DM 一致 |
| SUSEQ | Sequence Number | Num | Identifier | Req | 任意有效数字 | 受试者内唯一序号 |
| SUGRPID | Group ID | Char | Identifier | Perm | 自由文本 | 把相关记录绑在一起；**不要用它替代 `SUCAT`/`SUSCAT`** |
| SUSPID | Sponsor-Defined Identifier | Char | Identifier | Perm | 自由文本 | 申办方自定义引用号，如 CRF 行号 |

### 3.2 主题与名称类（Topic / Synonym Qualifier）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| SUTRT | Reported Name of Substance | Char | Topic | Req | 自由文本 | 物质名称，如 `Cigarettes`、`Coffee`、`Beer` |
| SUMODIFY | Modified Substance Name | Char | Synonym Qualifier | Perm | 自由文本 | 为编码而改写后的名称 |
| SUDECOD | Standardized Substance Name | Char | Synonym Qualifier | Perm | 词典/`*` | 词典标准名；是否编码由申办方决定 |

### 3.3 分类与预指定类（Grouping / Variable / Record Qualifier）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| SUCAT | Category for Substance Use | Char | Grouping Qualifier | Perm | 自由文本/`*`，如 `TOBACCO`、`ALCOHOL`、`CAFFEINE` | 物质大类 |
| SUSCAT | Subcategory for Substance Use | Char | Grouping Qualifier | Perm | 自由文本/`*`，如 `CIGARS`、`CIGARETTES`、`BEER`、`WINE` | 大类下的细分 |
| SUPRESP | SU Pre-Specified | Char | Variable Qualifier | Perm | `(NY)`：`Y` 或空 | 该物质是否预指定 |
| SUOCCUR | SU Occurrence | Char | Record Qualifier | Perm | `(NY)`：`Y`/`N` | 预指定物质**是否使用** |
| SUSTAT | Completion Status | Char | Record Qualifier | Perm | `(ND)`：`NOT DONE` 或空 | 问题**没回答**，或整体未评估 |
| SUREASND | Reason Substance Use Not Collected | Char | Record Qualifier | Perm | 自由文本 | 与 `SUSTAT=NOT DONE` 配套 |
| SUCLAS | Substance Use Class | Char | Variable Qualifier | Perm | 自由文本/`*` | 编码得到的物质类别；多类别按 IG 4.2.8.3 或留空 |
| SUCLASCD | Substance Use Class Code | Char | Variable Qualifier | Perm | 编码 | `SUCLAS` 对应代码 |

### 3.4 剂量类（Record / Variable Qualifier）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| SUDOSE | Substance Use Consumption | Num | Record Qualifier | Perm | 数值 | 每次/每区间摄入量；与 `SUDOSTXT` 互斥 |
| SUDOSTXT | Substance Use Consumption Text | Char | Record Qualifier | Perm | 自由文本 | 非数值/范围摄入量；与 `SUDOSE` 互斥 |
| SUDOSU | Consumption Units | Char | Variable Qualifier | Perm | `(UNIT)`，如 `CIGARETTE EQUIVALENTS`、`OUNCES`、`GRAMS` | 摄入单位 |
| SUDOSFRM | Dose Form | Char | Variable Qualifier | Perm | `*`，如 `INJECTABLE`、`LIQUID`、`POWDER` | 物质形态 |
| SUDOSFRQ | Use Frequency Per Interval | Char | Variable Qualifier | Perm | `(FREQ)`，如 `Q24H`、`PER DAY` | 使用频次 |
| SUDOSTOT | Total Daily Consumption | Num | Record Qualifier | Perm | 数值 | 按每日总量收集时用；单位同 `SUDOSU`；跨其他周期的总量可进 SUPP |
| SUROUTE | Route of Administration | Char | Record Qualifier | Perm | `(ROUTE)`，如 `ORAL`、`INTRAVENOUS` | 摄入途径 |

### 3.5 时间类（Timing）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| TAETORD | Planned Order of Element within Arm | Num | Timing | Perm | 整数 | 物质使用开始所在元素的计划顺序；入组前开始为空 |
| EPOCH | Epoch | Char | Timing | Perm | `(EPOCH)` | 物质使用开始所属试验阶段；入组前开始为空 |
| SUSTDTC | Start Date/Time of Substance Use | Char | Timing | Perm | ISO 8601 | 使用开始日期时间 |
| SUENDTC | End Date/Time of Substance Use | Char | Timing | Perm | ISO 8601 | 使用结束日期时间 |
| SUSTDY | Study Day of Start of Substance Use | Num | Timing | Perm | 整数，无 0 | 相对 `RFSTDTC` |
| SUENDY | Study Day of End of Substance Use | Num | Timing | Perm | 整数，无 0 | 相对 `RFSTDTC` |
| SUDUR | Duration of Substance Use | Char | Timing | Perm | ISO 8601 duration | CRF 直接收集的持续时间 |
| SUSTRF | Start Relative to Reference Period | Char | Timing | Perm | `(STENRF)` | 开始相对研究参考期（`RFSTDTC`~`RFENDTC`）的前后 |
| SUENRF | End Relative to Reference Period | Char | Timing | Perm | `(STENRF)` | 结束相对研究参考期的前后，如 `ONGOING` |
| SUSTRTPT | Start Relative to Reference Time Point | Char | Timing | Perm | `(STENRF)` | 开始相对某参照时点（由 `SUSTTPT` 定义）的前后 |
| SUSTTPT | Start Reference Time Point | Char | Timing | Perm | ISO 8601 或文字 | 上述参照时点 |
| SUENRTPT | End Relative to Reference Time Point | Char | Timing | Perm | `(STENRF)` | 结束相对某参照时点（由 `SUENTPT` 定义）的前后 |
| SUENTPT | End Reference Time Point | Char | Timing | Perm | ISO 8601 或文字 | 上述参照时点 |

### 3.6 补充：最易混的几组

- **`SUTRT` vs `SUDECOD`**：CRF 原样 vs 词典标准名；预指定清单物质可不编码。
- **`SUCAT` vs `SUSCAT` vs `SUDECOD`**：`SUCAT`/`SUSCAT` 是申办方自定分类（`TOBACCO`/`CIGARETTES`），`SUDECOD` 是词典分类。三者不要互相替代。
- **`SUDOSE` vs `SUDOSTXT` vs `SUDOSTOT`**：每次量（数值）、文字/范围量、每日总量；前两者互斥。
- **`SUPRESP`/`SUOCCUR`/`SUSTAT`/`SUREASND`**：预指定四件套，逻辑同 CM。
- **`SUSTRTPT`/`SUSTTPT` vs `SUENRTPT`/`SUENTPT` vs `SUSTRF`/`SUENRF`**：相对“任意时点” vs 相对“研究参考期”。IG 示例中“当前吸烟”用 `SUSTTPT = 评估日期`、`SUSTRTPT = BEFORE`、`SUENTPT = 评估日期`、`SUENRTPT = ONGOING`，正是“从评估日之前开始、到评估日仍在继续”。

---

## 4. 关键派生规则

1. **记录何时创建**：凡收集到某种物质的使用信息，就建一条 SU。多种物质各一条；同一物质不同时点可多条（加 `VISITNUM`）。
2. **“从未使用”的处理**：可以**不建**记录（IG 示例中“从不吸烟者没有烟草记录”）；也可以建一条 `SUOCCUR = N` 的记录，剂量与时间留空。两种解释一致，按方案是否要求阴性结果选择。
3. **“没收集到”的处理**：若问了但没答，或整体未评估，用 `SUSTAT = NOT DONE` + `SUREASND`，**不要**用 `SUOCCUR = N`（那是“确定没用”，不是“没问到”）。
4. **`SUTRT` 只写物质名**：`Cigarettes`、`Coffee`；量、单位、频次拆到 `SUDOSE`/`SUDOSU`/`SUDOSFRQ`。
5. **分类不要冗余**：`SUCAT`/`SUSCAT` 不应与 `SUDECOD` 的词典分类或 `SUTRT` 重复，应提供**另一种**划分视角；`SUGRPID` 只用于绑记录，不替代分类。
6. **用相对时点表达“长期/持续”**：如“2 包/天的当前吸烟者”，可写 `SUDOSE = 2`、`SUDOSU = PACK`、`SUDOSFRQ = PER DAY`，并 `SUSTTPT = 评估日期`、`SUSTRTPT = BEFORE`、`SUENTPT = 评估日期`、`SUENRTPT = ONGOING`。
7. **用绝对日期表达已知起止**：已知戒烟年份用 `SUENDTC`（如 `2003`，允许部分日期），此时不必再填 `SUENRTPT`/`SUENTPT`。
8. **频次与单位取 CT**：`SUDOSFRQ` 用 `(FREQ)`（如 `PER DAY`、`Q24H`），`SUDOSU` 用 `(UNIT)`（如 `PACK`、`CUP`、`CIGARETTE EQUIVALENTS`）。IG 示例用 `PACK`、`CUP`。
9. **日期与部分日期**：`SUSTDTC`/`SUENDTC` 用 ISO 8601；只知道年份写 `2003`，不补成 `2003-01-01`。
10. **研究日**：`SUSTDY`/`SUENDY` 按 `SUSTDTC`/`SUENDTC - RFSTDTC` 计算，无 0；日期不完整不计算。
11. **`SUDUR` 只在 CRF 直接收集时填**：能用起止日期算的不填。
12. **访视重复收集**：若物质使用在多个访视各问一次，加 `VISITNUM`，并让 `VISITDY`/`VISIT` 作为可选的 Timing 变量。
13. **非标信息进 SUPP**：IG 未定义的限定（如“吸烟包年数”的额外计算方式）放 SUPP，不要自造变量。

### 4.1 相对时点变量怎么读

以 IG 示例“2 包/天的当前吸烟者”为例：`SUSTTPT = 2006-01-01`、`SUSTRTPT = BEFORE`、`SUENTPT = 2006-01-01`、`SUENRTPT = ONGOING`。四个变量连起来读是：“开始于 2006-01-01 **之前**，到 2006-01-01 时**仍在继续**”。其中 `SUSTTPT`/`SUENTPT` 是**参照时点**（这里都是评估日），`SUSTRTPT`/`SUENRTPT` 是**相对关系**（之前/之后/持续）。

再看“已戒烟”的例子：`SUENDTC = 2003`（或某具体日期），此时**不再填** `SUENTPT`/`SUENRTPT`，因为结束时间是已知的绝对日期，不需要用相对关系表达。只有当“结束时间未知、但知道到某时点仍在用或已停”时，才用 `SUENRTPT`。

原则：**能用绝对日期就用绝对日期；不知道绝对日期时才用相对时点兜底**。两组变量同时填、互相矛盾，是最常见的可读性问题。

### 4.2 分类的三个层级怎么用

SU 有三套分类：`SUCAT`/`SUSCAT`（申办方自定义）、`SUCLAS`/`SUCLASCD`（编码词典给的类别）、`SUDECOD`（词典标准名）。三者的关系是：`SUTRT` 是原样，`SUDECOD` 是“这个物质在词典里叫什么”，`SUCLAS` 是“词典把它归到哪一类”，`SUCAT`/`SUSCAT` 是“本研究想怎么分组”。例如 `SUTRT = CIGARETTES`，`SUDECOD = CIGARETTES`，`SUCLAS = TOBACCO`，`SUCAT = TOBACCO`、`SUSCAT = CIGARETTES`。

IG 特别提醒，`SUCAT`/`SUSCAT` 不应与 `SUDECOD` 或 `SUTRT` 冗余，应提供**另一种**划分视角；如果研究只关心“烟/酒/咖啡”三分，直接 `SUCAT = TOBACCO/ALCOHOL/CAFFEINE` 即可，不必强行编码。反过来，如果研究需要按药物/化学类别分析（如“中枢兴奋剂”“致幻剂”），则应依赖 `SUCLAS`，而不是把类别硬塞进 `SUCAT`。选哪套，取决于分析计划，而不是“越多越好”。

---

## 5. 与其他域的关系

- **与 [[DM_人口学]]**：`USUBJID` 一致；`SUSTDY`/`SUENDY` 以 `DM.RFSTDTC` 为基准。
- **与 [[CM_合并用药]]**：**核心边界**。治疗目的用药 → CM；习惯性摄入（烟酒咖啡）→ SU。戒烟药（如尼古丁替代）是治疗 → CM；受试者自己抽的烟 → SU。
- **与 [[ML_餐食]]**：**核心边界**。IG 明确：咖啡因饮料归 SU；普通餐食/营养品归 ML。若某饮品既含咖啡因又是“研究规定的标准餐”，按研究关注点判断（关注物质摄入 → SU；关注随餐 PK → ML）。
- **与 [[EX_暴露]]**：试验药 → EX；SU 不记录试验药。
- **与 [[AG_操作剂]]**：操作中给的制剂 → AG；SU 不记录。
- **与 [[SUPP_补充限定]]（SUPPSU）**：非标信息（如包年数、戒断症状细节）放 SUPPSU。
- **与 [[RELREC_记录关系]]**：SU 一般不需要 RELREC；若要把它与某次评估/问卷关联，可用 `--LNKID`。

另外，SU 常与 [[QS_问卷]] 配合：问卷问“过去 30 天吸烟情况”，SU 存结构化的“每天几包”；问卷存原始作答，SU 存标准化摄入量。两者不是重复，而是“原始问卷”与“结构化物质使用”的分工。若研究只做问卷、不做结构化提取，可以只交 QS；一旦要在分析中按“包/天”分层，就必须有 SU。

---

## 6. 完整示例记录

下面演示受试者 `ABC-001-001` 的 6 条 SU：当前吸烟、当前咖啡、已戒烟的既往吸烟、饮酒、未收集到（NOT DONE）、以及“问过但没用”的阴性记录。

| STUDYID | DOMAIN | USUBJID | SUSEQ | SUTRT | SUCAT | SUPRESP | SUOCCUR | SUSTAT | SUREASND | SUDOSE | SUDOSU | SUDOSFRQ | SUSTDTC | SUENDTC | SUSTTPT | SUSTRTPT | SUENTPT | SUENRTPT |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| ABC-001 | SU | ABC-001-001 | 1 | CIGARETTES | TOBACCO | | | | | 2 | PACK | PER DAY | | | 2024-03-01 | BEFORE | 2024-03-01 | ONGOING |
| ABC-001 | SU | ABC-001-001 | 2 | COFFEE | CAFFEINE | | | | | 3 | CUP | PER DAY | 2024-03-01 | 2024-03-01 | | | | |
| ABC-001 | SU | ABC-001-001 | 3 | CIGARS | TOBACCO | | | | | 1 | CIGAR | PER DAY | | 2020 | 2024-03-01 | BEFORE | | |
| ABC-001 | SU | ABC-001-001 | 4 | BEER | ALCOHOL | | | | | 2 | BOTTLE | PER WEEK | 2024-03-01 | 2024-03-01 | | | | |
| ABC-001 | SU | ABC-001-001 | 5 | CIGARETTES | TOBACCO | | | NOT DONE | Subject left before assessment | | | | | | | | | |
| ABC-001 | SU | ABC-001-001 | 6 | WINE | ALCOHOL | Y | N | | | | | | | | | | | |

**这个例子在演示什么：**

- 行 1：当前吸烟者，2 包/天，用 `SUSTTPT`/`SUSTRTPT`/`SUENTPT`/`SUENRTPT` 表达“评估日之前开始、评估日仍在继续”。
- 行 2：当天喝了 3 杯咖啡，`SUSTDTC = SUENDTC = 评估日`。
- 行 3：已戒的雪茄，`SUENDTC = 2020`（部分日期，不补全），因此不再填 `SUENTPT`/`SUENRTPT`。
- 行 4：饮酒，2 瓶/周。
- 行 5：问卷没收集到，`SUSTAT = NOT DONE`、`SUREASND` 写原因。
- 行 6：预指定清单中的葡萄酒，问过（`SUPRESP = Y`），受试者说没用（`SUOCCUR = N`），剂量与时间留空。

---

## 7. 常见错误与 Pinnacle 21 常报问题

SU 的错误集中在两类：**边界错**（把治疗用药或普通餐食写进来）和**语义错**（把“没问到”记成“没用”、相对时点不成对）。前者需要回到“物质使用是生活习惯”这一定位；后者需要成组检查 `SUPRESP`/`SUOCCUR`/`SUSTAT`/`SUREASND` 与 `SUSTRTPT`/`SUSTTPT`/`SUENRTPT`/`SUENTPT` 的逻辑。P21 能抓结构，但“这个阴性记录到底该不该有”只能靠方案与数据管理约定。

1. **把治疗用药写进 SU**：如尼古丁贴片（戒烟药）应进 CM；SU 只放习惯性物质。
2. **把普通餐食写进 SU**：应进 ML；SU 只放烟酒咖啡等物质。
3. **`SUTRT` 为空**：`SUTRT` 是 Req，P21 常见提示大意是“Required variable SUTRT is missing”。
4. **`SUTRT` 里塞了量/单位**：应拆到 `SUDOSE`/`SUDOSU`。
5. **`SUDOSE` 与 `SUDOSTXT` 同时有值**：互斥，P21 常见提示大意是“SUDOSE and SUDOSTXT should not both be populated”。
6. **把“没收集到”记成 `SUOCCUR = N`**：应 `SUSTAT = NOT DONE`；`SUOCCUR = N` 表示“确定没用”。
7. **`SUSTAT = NOT DONE` 却没 `SUREASND`**：原因缺失。
8. **`SUCAT` 与 `SUDECOD` 冗余**：两者分类重复，未提供不同视角。
9. **用 `SUGRPID` 替代 `SUCAT`/`SUSCAT`**：语义错位。
10. **相对时点变量不成对**：填了 `SUSTRTPT` 却没有 `SUSTTPT`（或反之），审阅者无法确定参照点。
11. **日期非 ISO 8601 或强行补全**：把 `2020` 补成 `2020-01-01`。
12. **`SUENDTC` 早于 `SUSTDTC`**：逻辑错误。
13. **`SUSTDY`/`SUENDY` 出现 0 或算错**：使用当天应为 1。
14. **`SUSEQ` 重复**：同一受试者内不唯一。
15. **多时点未加 `VISITNUM`**：同一物质在多个访视重复收集，却无法区分时点。
16. **`SUDOSU` 与 `SUDOSFRQ` 混用**：把 `PER DAY` 写进 `SUDOSU`、把 `PACK` 写进 `SUDOSFRQ`，会导致单位/频次错位。
17. **预指定清单阴性项漏建**：方案明确问过的物质，若受试者没用，应建 `SUOCCUR = N` 记录，否则阴性结果丢失。

---

## 8. v3.4 与 v3.3 差异（对照）

**v3.4 基线**：SU 在 SDTMIG v3.4（对应 SDTM v2.0）中仍属 Interventions 域，结构为 one record per substance type per reported occurrence per subject，共 37 个变量；Key 为 `STUDYID, USUBJID, SUTRT, SUSTDTC`。

v3.4 与本域 v3.3 的变量集/结构一致，差异在 CT 与 define 版本声明；另按 v3.4 勘误将 `SUROUTE` 的角色标为 Record Qualifier。`SUPRESP`/`SUOCCUR`/`SUSTAT`/`SUREASND` 的预指定逻辑与 `SUSTRTPT`/`SUSTTPT`/`SUENRTPT`/`SUENTPT` 的相对时点用法均未改变。

**从 3.3 升级到 3.4 的动作**：define 声明 `SDTMIGVER = 3.4`、`SDTMVER = 2.0`；将 `SUROUTE` 的 Role 改为 Record Qualifier；复核 `(UNIT)`/`(FREQ)`/`(ROUTE)`/`(STENRF)` 的 CT 版本；无需改变量表或结构。

---

## 相关笔记

- [[00_SDTM教程总索引]]
- [[03_域的分类与数据集结构]]
- [[04_变量角色与Core属性]]
- [[05_变量命名与派生规则]]
- [[06_日期时间与ISO8601]]
- [[07_受控术语与编码]]
- [[DM_人口学]]
- [[CM_合并用药]]
- [[ML_餐食]]
- [[EX_暴露]]
- [[SUPP_补充限定]]
- [[09_DefineXML与Pinnacle21]]
- [[10_版本差异_v3.3与v3.4]]
