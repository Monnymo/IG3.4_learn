---
title: CE 临床事件（Clinical Events）
tags:
  - SDTM
  - SDTMIG34
  - 事件类
  - CE
category: 事件类域
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
related:
  - "[[00_SDTM教程总索引]]"
  - "[[AE_不良事件]]"
  - "[[DS_处置]]"
  - "[[MH_病史]]"
  - "[[SUPP_补充限定]]"
  - "[[RELREC_记录关系]]"
created: 2026-12-06
---

# CE 临床事件（Clinical Events）

> 一句话：CE 记录“有临床意义、但按方案不算不良事件”的事件，比如疾病本身的症状、方案规定的疗效终点事件、疫苗接种后的特定征集性事件；它和 AE 长得很像，但边界必须分清。
>
> 读者定位：零基础。读完能判断一个事件该进 AE 还是 CE，能看懂 CE 的 pre-specified/occurrence 逻辑，能写出不跟 AE 打架的 CE 记录。

分类：事件类域 ｜ 总索引：[[00_SDTM教程总索引]] ｜ 相关：[[AE_不良事件]]、[[DS_处置]]、[[MH_病史]]、[[SUPP_补充限定]]、[[RELREC_记录关系]]

---

## 1. 用途与适用场景

CE（Clinical Events，临床事件）是 Events 类别中的“非 AE 事件”域。它装的是**研究者/申办方认为有临床意义、但不作为不良事件报告**的医学事件。

典型场景：

- **疾病本身的症状**：偏头痛试验中，偏头痛发作按方案不算 AE，但研究者仍想记录发作次数、起止时间、严重程度，就进 CE。
- **疗效终点事件**：缺血性卒中预防试验中，TIA、卒中、死亡等作为终点事件被收集和判定，可进 CE；但导致死亡的事件本身还应在 AE 中报告，死亡作为退出原因还应在 DS 中记录。
- **疫苗试验的特定事件**：某些 SAE 被方案定义为“体征/症状”，按临床事件收集；此时 CE 需要补充严重性变量（`--SER` 及 `--SCAN`、`--SCONG`、`--SDTH`、`--SHOSP`、`--SDISAB`、`--SLIFE`、`--SOD`、`--SMIE`）。
- **预先列出的临床体征**：如皮疹、喘鸣、水肿、结膜炎等，按 CRF 清单逐项询问“是否发生、何时开始”。

**什么时候不用 CE**：

- **所有应报告的不良事件必须在 AE**。CE 不能用来“分流”本该进 AE 的事件；这会导致 AE 发生率表失真。
- 入组前的既往病史进 [[MH_病史]]。
- 研究流程状态（知情、随机、完成、退出、失访、死亡）进 [[DS_处置]]。
- 住院、门诊、急诊等医疗接触本身进 [[HO_医疗接触]]。
- 方案偏离进 [[DV_方案偏离]]。
- 实验室、生命体征、心电图等原始测量进相应的 Findings 域。

**AE 与 CE 的边界对照**

| 判断维度 | 进 AE | 进 CE |
|---|---|---|
| 方案定义 | 应报告的不良事件 | 明确“不作为 AE 报告”的临床事件 |
| 典型例子 | 皮疹、恶心、肝损伤、过敏反应 | 偏头痛发作、卒中/TIA 终点事件、征集性体征 |
| 是否影响安全性汇总 | 是，进入 AE 发生率表 | 否，通常进入疗效/终点分析 |
| 严重性变量 | 标准表自带 `AESER` 及严重性类别 | 标准表没有 `CESER`，需要时按 Events 类增加 |
| 编码 | `AEDECOD` 为 Req | `CEDECOD` 为 Perm |
| 是否可“没发生也建记录” | 不可以，只放实际发生的事件 | 预先列出的清单项可以，用 `CEOCCUR = N` 表示没发生 |

这张表的核心意思是：**AE 与 CE 的分流发生在数据收集设计阶段，不是编程阶段**。一旦方案确定某类事件不算 AE，就必须在 CRF 和 spec 中明确它进 CE；不能等数据到了才按“轻重”临时分配。若同一个事件既想作为安全性事件又想作为疗效终点，通常需要在 AE 和 CE 各有一条记录，并用 RELREC 关联，且要在 cSDRG 中说明，避免审阅者认为重复。

> **零基础提示：CE 和 AE 的分界不是“轻 vs 重”，而是“方案怎么定义”。**
> 一个偏头痛发作可以很重，但如果方案明确“本研究的偏头痛发作不作为 AE 收集”，它就进 CE；一个轻度皮疹，只要方案要求作为 AE 收集，就必须进 AE。判断依据是方案和监管沟通，不是医学严重程度。

---

## 2. 数据集结构

| 项目 | 内容 |
|---|---|
| 所属类别 | Events（事件类域） |
| 数据集文件 | `ce.xpt` |
| 数据集 Label | Clinical Events |
| 数据集版本 | SDTMIG 3.4（对应 SDTM 2.0） |
| 结构（one record per …） | **One record per event per subject**（每个受试者的每个临床事件一行） |
| Key 变量 | `STUDYID, USUBJID, CETERM, CESTDTC`（取自 v3.4 structures.txt） |
| 是否有 `--SEQ` | **有**，`CESEQ` 为 Req，受试者内唯一 |
| 典型记录量级 | 取决于方案：终点事件研究可能几十到几百条；一般安全性研究可能很少甚至不提交 |
| 排序 | 通常按 `USUBJID, CESEQ` |
| 变量前缀 | `CE` |

**什么进 CE、什么不进**：

- 进：方案明确规定“不作为 AE 报告”的临床事件、疗效终点事件、征集性体征/症状、研究者主动记录的疾病相关事件。
- 不进：应报告的不良事件（进 AE）、既往病史（进 MH）、研究状态（进 DS）、医疗接触（进 HO）。

**CE 可以没有记录**。如果一个研究没有“非 AE 的临床事件”，可以不提交 CE 数据集；它不是每个研究必交的域。是否提交、收集哪些事件，应在方案和 cSDRG 中说明。

> CE 基于 Events 一般观测类，因此可以使用 Events 类的变量，包括 AE 规范表里的很多限定变量；但 CE 自己的 v3.4 规范表只列了 32 个变量，其余变量如确有必要可按 Events 类规则增加，并在 define 中声明。

---

## 3. 变量逐个说明

以下按 v3.4 规范表顺序列出 **全部 32 个变量**，包括全部 `Perm` 变量。

### 3.1 标识类（Identifier）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| STUDYID | Study Identifier | Char | Identifier | Req | 研究编号 | 全研究统一 |
| DOMAIN | Domain Abbreviation | Char | Identifier | Req | 固定 `CE` | 本域缩写 |
| USUBJID | Unique Subject Identifier | Char | Identifier | Req | 全研究唯一 | 与 DM 一致 |
| CESEQ | Sequence Number | Num | Identifier | Req | 任意有效数字 | 受试者内唯一 |
| CEGRPID | Group ID | Char | Identifier | Perm | 自由文本/数字 | 把相关记录串成一组 |
| CEREFID | Reference ID | Char | Identifier | Perm | 自由文本 | 内部/外部参考号，如标本 ID、影像 UUID |
| CESPID | Sponsor-Defined Identifier | Char | Identifier | Perm | 自由文本 | 申办方自定义标识 |

### 3.2 主题、编码与分组类

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| CETERM | Reported Term for the Clinical Event | Char | Topic | Req | 自由文本/预印术语 | 临床事件的报告术语，CE 的 Topic，必须有值 |
| CEDECOD | Dictionary-Derived Term | Char | Synonym Qualifier | Perm | `*` | 词典编码后的术语；编码时才填 |
| CECAT | Category for the Clinical Event | Char | Grouping Qualifier | Perm | `*` | 事件大类 |
| CESCAT | Subcategory for the Clinical Event | Char | Grouping Qualifier | Perm | `*` | 事件子类 |
| CEPRESP | Clinical Event Pre-specified | Char | Variable Qualifier | Perm | `(NY)`：`Y` 或空 | `Y` 表示该术语在 CRF 上预先列出 |
| CEOCCUR | Clinical Event Occurrence | Char | Record Qualifier | Perm | `(NY)`：`Y` / `N` 或空 | 预先列出的事件是否发生；自发报告为空 |
| CESTAT | Completion Status | Char | Record Qualifier | Perm | `(ND)`：`NOT DONE` | 预先列出的问题未回答时使用 |
| CEREASND | Reason Clinical Event Not Collected | Char | Record Qualifier | Perm | 自由文本 | `CESTAT = NOT DONE` 时的原因 |
| CEBODSYS | Body System or Organ Class | Char | Record Qualifier | Perm | `*` | 词典派生的 SOC；多轴词典下是分析用 SOC |
| CESEV | Severity/Intensity | Char | Record Qualifier | Perm | C165643 | 严重程度/强度，示例 `MILD`、`MODERATE`、`SEVERE` |
| CETOXGR | Standard Toxicity Grade | Char | Record Qualifier | Perm | 按项目毒性分级 CT（如 CTCAE 等级） | 标准毒性分级：当方案/CRF 用 CTCAE 等标准化毒性体系评估事件时填等级（如 `1`–`5` 或 `GRADE 1`–`GRADE 5`，以项目 define 为准）；与 `CESEV` 并存不替代——`CESEV` 是严重程度词，`CETOXGR` 是标准毒性等级；v3.4 新增，一般只用于可做毒性分级的事件 |

### 3.3 时间类（Timing）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| TAETORD | Planned Order of Element within Arm | Num | Timing | Perm | 整数 | 事件开始时所在元素的计划顺序 |
| EPOCH | Epoch | Char | Timing | Perm | `(EPOCH)` | 事件开始所属试验阶段 |
| CEDTC | Date/Time of Event Collection | Char | Timing | Perm | ISO 8601 | 事件信息的收集日期/时间 |
| CESTDTC | Start Date/Time of Clinical Event | Char | Timing | Perm | ISO 8601 | 事件开始日期/时间，允许部分日期 |
| CEENDTC | End Date/Time of Clinical Event | Char | Timing | Perm | ISO 8601 | 事件结束日期/时间 |
| CEDY | Study Day of Event Collection | Num | Timing | Perm | 整数，无 0 | 收集日相对 `RFSTDTC` 的研究日 |
| CESTDY | Study Day of Start of Event | Num | Timing | Perm | 整数，无 0 | 开始日相对 `RFSTDTC` 的研究日 |
| CEENDY | Study Day of End of Event | Num | Timing | Perm | 整数，无 0 | 结束日相对 `RFSTDTC` 的研究日 |
| CESTRF | Start Relative to Reference Period | Char | Timing | Perm | `(STENRF)` | 开始相对研究参考期（`RFSTDTC`/`RFENDTC`）的位置 |
| CEENRF | End Relative to Reference Period | Char | Timing | Perm | `(STENRF)` | 结束相对研究参考期的位置 |
| CESTRTPT | Start Relative to Reference Time Point | Char | Timing | Perm | `(STENRF)` | 开始相对特定参考时间点的位置 |
| CESTTPT | Start Reference Time Point | Char | Timing | Perm | 日期或文本 | `CESTRTPT` 指向的参考点 |
| CEENRTPT | End Relative to Reference Time Point | Char | Timing | Perm | `(STENRF)` | 结束相对特定参考时间点的位置 |
| CEENTPT | End Reference Time Point | Char | Timing | Perm | 日期或文本 | `CEENRTPT` 指向的参考点 |

### 3.4 易混变量补充

- **`CETERM` vs `CEDECOD`**：`CETERM` 是报告原文，必填；`CEDECOD` 是词典编码结果，Perm。AE 的 `AEDECOD` 是 Req，CE 的 `CEDECOD` 不是——这是两个域的重要差别。
- **`CEPRESP` vs `CEOCCUR`**：`CEPRESP = Y` 只表示“这个问题/术语是预先列出的”；`CEOCCUR` 才表示“到底发没发生”。两者要成对理解。
- **`CEOCCUR` vs `CESTAT`**：有明确“是/否”时填 `CEOCCUR`；问题没问或没回答时，`CEOCCUR` 空、`CESTAT = NOT DONE`，原因放 `CEREASND`。
- **`CESEV` vs `AESEV`**：都是严重程度，但 CE 不自动带 SAE 逻辑；CE 没有 `CESER` 标准变量，若方案要求判定严重性，需按 Events 类规则增加 `--SER` 等变量并在 define 声明。
- **`CETOXGR` vs `CESEV`**：v3.4 新增的 `CETOXGR` 装标准毒性等级（CTCAE 等），`CESEV` 装严重程度词；两者不是一回事，有 CTCAE 分级时填 `CETOXGR`，不要再用 `CESEV` 承担毒性分级。
- **`CEDTC` vs `CESTDTC`**：`CEDTC` 是“这条信息什么时候被收集/录入”，`CESTDTC` 是“事件什么时候开始”。两者可以相差很远。
- **`CESTRF`/`CEENRF` vs `CESTRTPT`/`CEENRTPT`**：前者相对整个研究参考期，后者相对某个具体时间点（如某次访视）。

---

## 4. 关键派生规则

1. **先定边界，再建记录**：与监管方/方案确认哪些事件“不作为 AE 报告”。所有应报告 AE 必须留在 AE；CE 只放明确排除在 AE 之外的临床事件。
2. **`CETERM` 必填**：用 CRF 上的报告术语或预先列出的术语原文，不要用编码后的 PT 代替。
3. **预先列出的事件要建记录**：如果 CRF 用清单逐项询问“是否发生”，每个清单术语都应有一条 CE 记录；发生了填 `CEPRESP = Y`、`CEOCCUR = Y`，没发生填 `CEPRESP = Y`、`CEOCCUR = N`。
4. **没回答的预先列出事件**：`CEPRESP = Y`、`CEOCCUR` 空、`CESTAT = NOT DONE`，必要时 `CEREASND` 说明原因。这样审阅者能区分“没发生”和“没问/没答”。
5. **自发报告的事件**：`CEPRESP` 和 `CEOCCUR` 都为空；只有确实发生了才建记录，没有发生就不建。
6. **编码**：如使用 MedDRA 等词典，`CEDECOD` 填 PT，`CEBODSYS` 填 SOC；词典名称和版本写进 Define-XML。CE 不强制编码，不编码时 `CEDECOD` 可空。
7. **严重程度与毒性分级**：按方案/CRF 的等级填 `CESEV`（严重程度词，如 `MILD`/`MODERATE`/`SEVERE`）；若方案用 CTCAE 等标准毒性体系，则把等级填进 v3.4 新增的 `CETOXGR`，并在 define 声明所用毒性分级版本。两者可以并存，但不要用 ECOG 评分冒充 `CESEV`，也不要把 CTCAE 级别塞进 `CESEV`。
8. **日期用 ISO 8601，部分日期不补全**：`CESTDTC = 2024-03` 就保持月精度；不知道日不要补 `01`。
9. **研究日**：`CESTDY`、`CEENDY`、`CEDY` 都以 DM 的 `RFSTDTC` 为第 1 天，`RFSTDTC` 当天为 1，前一天为 -1，没有 0；日期不完整不计算。
10. **持续中/未发生的时间处理**：事件未结束可空 `CEENDTC`，用 `CEENRF = AFTER` 表示相对参考期仍在持续，或用 `CEENRTPT` + `CEENTPT` 指向具体时间点；`CEOCCUR = N` 的事件不应有起止日期。
11. **`EPOCH`/`TAETORD` 按 `CESTDTC`**：事件开始属于哪个 Epoch，就填哪个；不要按收集日期或结束日期判断。
12. **与 AE 去重**：同一个事件不能既作为 AE 主记录又在 CE 作为主记录重复提交。若 CE 事件后来被判定为 AE，应移到 AE（或按项目规则保留 CE 并在 AE 记录，需有明确说明和 RELREC）。

---

## 5. 与其他域的关系

- **与 [[AE_不良事件]]**：最重要的边界。AE 放所有应报告的不良事件；CE 放方案明确不作为 AE 的临床事件。CE 中的事件如果导致死亡，死亡本身还应在 AE/DS 中体现。
- **与 [[MH_病史]]**：入组前已存在的疾病进 MH；入组后作为疗效终点或方案规定临床事件观察的进 CE；入组后新发生/加重且应报告的不良事件进 AE。
- **与 [[DS_处置]]**：CE 事件导致退出研究时，DS 记录退出原因（如 `DSDECOD = ADVERSE EVENT` 或其他适当术语）；死亡事件在 DS 中有 `DEATH` 记录。
- **与 [[HO_医疗接触]]**：CE 事件导致住院时，HO 记录住院接触；CE 记录事件本身。
- **与 [[SUPP_补充限定]]（SUPPCE）**：CE 规范表没有的细节（如严重性类别、额外编码层级）可放 SUPPCE；关联键为 `RDOMAIN = CE`、`IDVAR = CESEQ`。
- **与 [[RELREC_记录关系]]**：CE 与 AE、CE 与 DS、CE 与 HO 之间需要精确对应时使用 RELREC。
- **与 [[FA_发现类About总论]]**：预先列出事件的“发生/未发生”如果放在 FA，CE 记录实际发生的事件，两者可用 RELREC 关联。
- **与 [[LB_实验室检查]]**：实验室异常本身在 LB；只有被判定为临床事件时才进 CE。

**终点事件裁定的写法**：在卒中、心衰、肿瘤等研究中，CE 常承担“终点事件”角色。此时 `CETERM` 是研究者报告的原始事件，`CEDECOD` 是裁定后的标准术语，`CECAT` 可用于区分“主要终点”“次要终点”或“裁定结果”。如果研究设有独立的临床事件裁定委员会（CEC），裁定前后的术语可能不同：CRF 原文放 `CETERM`，裁定结论放 `CEDECOD` 或 SUPPCE，并在 cSDRG 中说明裁定流程。不要让裁定结论覆盖原始报告术语，否则审阅者无法还原“研究者当初报了什么”。

---

## 6. 完整示例记录

下面演示受试者 `ABC-001-001` 在一个偏头痛预防研究中的 CE。假设 `RFSTDTC = 2024-03-01`。方案规定：偏头痛发作本身不作为 AE，但作为临床事件收集；同时 CRF 预先列出了恶心、眩晕两个征集性症状。

| STUDYID | DOMAIN | USUBJID | CESEQ | CETERM | CEDECOD | CEPRESP | CEOCCUR | CESTAT | CEREASND | CESEV | CETOXGR | EPOCH | CESTDTC | CEENDTC | CESTDY | CEENDY |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| ABC-001 | CE | ABC-001-001 | 1 | MIGRAINE | Migraine | Y | Y |  |  | SEVERE |  | SCREENING | 2024-02-25 | 2024-02-26 | -5 | -4 |
| ABC-001 | CE | ABC-001-001 | 2 | MIGRAINE | Migraine | Y | Y |  |  | MODERATE |  | TREATMENT | 2024-03-08 | 2024-03-09 | 8 | 9 |
| ABC-001 | CE | ABC-001-001 | 3 | NAUSEA | Nausea | Y | N |  |  |  |  |  |  |  |  |  |
| ABC-001 | CE | ABC-001-001 | 4 | RASH | Rash |  |  |  |  | MILD | 2 | TREATMENT | 2024-03-12 | 2024-03-15 | 12 | 15 |
| ABC-001 | CE | ABC-001-001 | 5 | DIZZINESS | Dizziness | Y |  | NOT DONE | SUBJECT UNABLE TO ANSWER |  |  | TREATMENT |  |  |  |  |

**这个例子在演示什么**：

- 行 1–2：偏头痛是预先列出的临床事件，两次发作各一条记录；`CEPRESP = Y`、`CEOCCUR = Y`，并记录起止日期和严重程度。行 1 发生在给药前，`CESTDY = -5`。
- 行 3：恶心是预先列出的，但受试者没有发生，`CEOCCUR = N`，没有日期。注意：**没发生也保留记录**，这样能证明“问过了且没发生”。
- 行 4：皮疹是研究者自发记录的，不在预先清单里，所以 `CEPRESP`、`CEOCCUR` 都为空；它在本研究按方案作为临床事件收集，而不是 AE。严重程度为 `MILD`，同时按 CTCAE 填 `CETOXGR = 2`——`CETOXGR` 是 v3.4 新增的标准毒性分级变量，与 `CESEV` 并存。
- 行 5：眩晕是预先列出的，但问题没有回答，`CEOCCUR` 空、`CESTAT = NOT DONE`，原因写在 `CEREASND`。

---

## 7. 常见错误与 Pinnacle 21 常报问题

1. **把应报告 AE 放进 CE**：为了“减少 AE 数”把事件放 CE。所有应报告 AE 必须在 AE；这是最严重的逻辑错误。
2. **`CETERM` 为空**：Topic 缺失，P21 常见提示大意是“Req 变量缺失”。
3. **`CEPRESP = Y` 但 `CEOCCUR` 空且 `CESTAT` 也空**：审阅者无法判断是没发生、没问还是漏填；应明确 `N` 或 `NOT DONE`。
4. **`CESTAT = NOT DONE` 却有 `CEOCCUR = Y/N`**：逻辑冲突，二者只能取其一。
5. **`CEOCCUR = N` 却填了 `CESTDTC`/`CEENDTC`**：没发生的事件不应有起止日期。
6. **日期补全**：只收集到月份却填 `2024-03-01`，导致研究日和事件时间线失真。
7. **`CESTDY` 出现 0 或算错**：`CESTDTC = RFSTDTC` 应为 1；P21 常见提示大意是“--DY 与日期不一致”。
8. **`CEENDTC` 早于 `CESTDTC`**：日期顺序错误。
9. **`CEDECOD` 用了未声明的词典/版本**：define 中没有 external codelist，或数据与声明的 MedDRA 版本不一致。
10. **`CESEV` 用了 CTCAE 级别或 ECOG**：如 `GRADE 3`、`ECOG 2`。`CESEV` 应是严重程度词，不是毒性分级或体力状态。
11. **`EPOCH` 按收集日期或结束日期判断**：CE 的 `EPOCH` 应跟 `CESTDTC` 走。
12. **CE 与 AE 重复记录同一事件**：同一事件既在 AE 又在 CE，导致安全性汇总和疗效汇总都算一遍。必须有明确的边界规则和去重。
13. **该补严重性变量时没补**：疫苗试验中某些 CE 被当作 SAE 收集，却只有 `CESEV`，没有 `--SER`/`--SHOSP` 等，无法支持严重性分析。
14. **CE 记录没有 `CESEQ` 或 `CESEQ` 重复**：Key 不唯一，P21 常见提示大意是“记录不唯一”。
15. **`CESTRTPT`/`CEENRTPT` 与对应 `--TPT` 不匹配**：相对时间点为空或指向不存在的访视。
16. **把“无临床事件”写成一条记录**：自发报告场景下没有发生就不建记录；只有预先列出的清单项才用 `CEOCCUR = N` 表示“问过、没发生”。
17. **仍按 3.3 的 31 变量表提交、漏掉 `CETOXGR`**：v3.4 已新增 `CETOXGR`，有 CTCAE 等毒性分级时不提交它，只能把等级硬塞进 `CESEV`，导致严重程度与毒性分级混为一谈。
18. **有 CTCAE 分级却填 `CESEV = GRADE 3`**：v3.4 应把等级放 `CETOXGR`，`CESEV` 只放 `MILD`/`MODERATE`/`SEVERE` 这类严重程度词。

---

## 8. v3.4 与 v3.3 差异（对照）

**v3.4 基线**：CE 在 SDTMIG v3.4（对应 SDTM v2.0）中仍是 Events 类，结构为“One record per event per subject”，Key 为 `STUDYID, USUBJID, CETERM, CESTDTC`，共 **32 个变量**；`CETERM` 为 Topic，`CEPRESP`/`CEOCCUR`/`CESTAT` 逻辑不变。

| 变化 | v3.3 | v3.4 | 影响 |
|---|---|---|---|
| 新增变量 | — | `CETOXGR` | 标准毒性分级（Record Qualifier，`Perm`）；有 CTCAE 等分级时使用 |
| 删除变量 | — | — | 无 |
| 角色/Core | 31 个变量 | 32 个变量 | 仅新增 `CETOXGR`，其余不变 |
| 结构/CT | 事件一行 | 事件一行 | 结构不变；CT 版本随 v3.4 更新 |

**从 3.3 升级到 3.4 的动作**：在 CE 变量表中按 v3.4 顺序补 `CETOXGR`（位于 `CESEV` 之后）；把 CTCAE 等标准毒性分级从 `CESEV` 或 SUPPCE 迁到 `CETOXGR`，并在 define 声明毒性分级版本；define 声明 SDTMIG 3.4 / SDTM 2.0，复核 `(NY)`、`(ND)`、`C165643`、`(STENRF)`、`(EPOCH)` 等 codelist 的 Submission Value。全项目级差异见 [[10_版本差异_v3.3与v3.4]]。

---

## 相关笔记

- [[00_SDTM教程总索引]]
- [[03_域的分类与数据集结构]]
- [[04_变量角色与Core属性]]
- [[05_变量命名与派生规则]]
- [[06_日期时间与ISO8601]]
- [[07_受控术语与编码]]
- [[AE_不良事件]]
- [[DS_处置]]
- [[MH_病史]]
- [[HO_医疗接触]]
- [[FA_发现类About总论]]
- [[SUPP_补充限定]]
- [[RELREC_记录关系]]
- [[09_DefineXML与Pinnacle21]]
- [[10_版本差异_v3.3与v3.4]]
