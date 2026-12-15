---
title: SR 皮肤反应（Skin Response）
tags:
  - SDTM
  - SDTMIG34
  - 发现类About
  - SR
  - Skin Response
category: 发现类About
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
related:
  - "[[00_SDTM教程总索引]]"
  - "[[FA_发现类About总论]]"
  - "[[08_关系结构总览_SUPP_RELREC_POOLDEF]]"
  - "[[EX_暴露]]"
  - "[[AG_操作剂]]"
  - "[[AE_不良事件]]"
  - "[[SUPP_补充限定]]"
  - "[[RELREC_记录关系]]"
created: 2026-12-06
---

# SR 皮肤反应（Skin Response）

> 一句话：SR 是 **FA 的一个“独立命名的具体应用”**——专门记录“把某种抗原打进皮肤后，皮肤起了多大反应”这类发现；它有自己的一套 `SRTESTCD`/`SROBJ`，但骨子里完全遵守 Findings About 的规则。
>
> 读者定位：零基础。读完能分清 SR 与 FA、SR 与 AE 的边界，能说清 `SROBJ` 为什么每条都必须填，能读懂一次过敏原皮肤试验为什么会被拆成“直径 + 水疱 + 判读”三行。

分类：发现类About ｜ 总索引：[[00_SDTM教程总索引]] ｜ 相关：[[FA_发现类About总论]]、[[08_关系结构总览_SUPP_RELREC_POOLDEF]]、[[EX_暴露]]、[[AG_操作剂]]、[[AE_不良事件]]、[[RELREC_记录关系]]

---

## 1. 用途与适用场景

### 1.1 SR 是什么

SDTMIG v3.4 原文对 SR 的定义只有一句：**“A findings about domain for submitting dermal responses to antigens.”**——用于提交**皮肤对 antigen（抗原）的反应**的 Findings About 域。

拆开看三个关键词：

- **dermal responses（皮肤反应）**：观察对象是皮肤上的表现——风团（wheal）、红晕（flare）、硬结（induration）、水疱（blistering）、红斑、浸润、丘疹、反应分级等。
- **antigens（抗原）**：被打进皮肤、用来“挑衅”免疫系统的东西——组胺对照、花粉提取物、尘螨、狗上皮、结核菌素 PPD 等。
- **findings about**：它是“关于某次干预（把抗原打进皮肤）的发现”，不是干预本身，也不是独立的事件。

所以 SR 的完整语义是：**“某年某月某日，在某人皮肤的某个部位，用某种方法打进了某种抗原（某个浓度/剂量），随后在某个时间点读出了什么反应。”**

### 1.2 为什么它不叫 FA

这是零基础读者最该先想明白的一点。

`FA` 是一个“通用容器”：`FATESTCD` 的受控术语散落在多个治疗领域 codelist 里，`FACAT`/`FASCAT` 靠申办方自定义。当某一类 Findings About 数据量大、检测项目固定、需要一套**专属 CT**（`SRTESTCD`/`SRTEST`）时，IG 允许给它一个**独立的两位域代码**——SR 就是 IG 亲自给出的示范。

但“独立域名”不等于“脱离 FA 规则”。原文 Assumption 的第一条就是：**SR 用于表达“关于某次干预的发现”，但它用自己的域代码 SR，而不是 FA。** 接着“All published Findings About guidance applies”一条条继承下来：

| FA 的规矩 | SR 里的对应 |
|---|---|
| `--OBJ` 是 Findings About 的标志，**每条记录必须填** | `SROBJ` 每条必填，Req |
| `--OBJ` 不能加到标准 Findings 域上 | SR 不是标准 Findings 域，是独立的 Findings About 域 |
| `--TESTCD` 是 Topic，`--TEST` 是 Synonym | `SRTESTCD`（`(SRTESTCD)` CT）/ `SRTEST`（`(SRTEST)` CT） |
| 结果三件套 + 单位 | `SRORRES`/`SRSTRESC`/`SRSTRESN` + `SRORRESU`/`SRSTRESU` |
| 未做用 `--STAT = NOT DONE` | `SRSTAT` / `SRREASND` |
| 与父记录靠 RELREC | SR 与 EX/AG 的记录级 RELREC |

> **零基础提示：把 SR 当成“穿了马甲的 FA”**
> 读 SR 的 spec 时，可以在脑子里做替换：`SROBJ → FAOBJ`、`SRTESTCD → FATESTCD`、`SRTEST → FATEST`、`SRCAT → FACAT`、`SRDTC → FADTC`、`SRDY → FADY`。替换完你会发现，除了多了 `SRREFID`/`SRSPEC`/`SRMETHOD` 这些皮肤试验特有的变量，其余逻辑与 [[FA_发现类About总论]] 完全一样。
> 反过来也要记住：**FA 的 spec 里没有 `SRTESTCD`，SR 的 spec 里也没有 `FATESTCD`**，两套前缀不能混用；`DOMAIN = SR` 的记录不能写进 `fa.xpt`。

### 1.3 什么时候用 SR

1. **过敏原皮肤试验**：皮肤点刺（skin-prick）、划痕（skin-scratch）、皮内注射（intradermal）后，测量风团直径、红晕直径、硬结直径，或记录反应分级。
2. **剂量-反应探索**：同一抗原按递增浓度（0.05、0.10、0.15、0.20 BAU/mL）分别打，每个浓度一条记录，`SROBJ` 里写清浓度。
3. **阳/阴性对照**：组胺对照（阳性对照）、生理盐水（阴性对照）也是“抗原/测试物”，同样进 SR，`SROBJ` 写 `Histamine Control 10 mg/mL` 之类。
4. **需要判读结论的试验**：如结核菌素试验，除了硬结直径、水疱，还要给出 `POSITIVE`/`NEGATIVE` 的判读——判读单独一行，用 `SRGRPID` 与直径、水疱绑成一组。
5. **疫苗/变态反应研究中的皮肤试验子研究**：只要目的是“测免疫反应”，且测试物是“用来诱发反应的物质”，就属于 SR。

### 1.4 什么时候**不**用 SR（这条最容易错）

原文 Assumption 明确划了一条红线：

> **SR 不用于其他注射部位反应（other injection site reactions），包括疫苗接种后可能出现的 reactogenicity events（反应原性事件）。**

也就是说：

- 打完疫苗后注射部位红、肿、痛 → **不是 SR**，应按不良事件进 [[AE_不良事件]]（必要时用 FA 记录分时点的严重程度/直径）。
- 药物皮下注射后的局部刺激 → **不是 SR**，进 AE 或用 FA。
- 输液反应、过敏反应（anaphylaxis）→ **不是 SR**，进 AE。
- 变应原免疫治疗（脱敏治疗）过程中的全身反应 → 进 AE。

区分标准不是“皮肤上有没有反应”，而是**“这次操作的目的”**：**为了“测免疫反应”而故意把抗原打进皮肤 → SR；为了“治疗/预防”而给药后出现的不良反应 → AE。**

另外两类也不进 SR：

- **干预本身**（打了多少剂量、什么途径、什么时间）→ 进 [[EX_暴露]] 或 [[AG_操作剂]]。SR 只用 `SROBJ` 描述“哪个测试物/浓度”，完整给药信息仍在 EX/AG。
- **实验室检测的抗体滴度**（如血清特异性 IgE）→ 进 [[LB_实验室检查]]（或 [[IS_免疫原性样本评估]]），不进 SR。

### 1.5 SR 与 FA 怎么选

| 情形 | 选择 |
|---|---|
| 过敏原皮肤试验（点刺/划痕/皮内），有专属检测项目 | **SR** |
| 注射部位反应、疫苗反应原性、AE 的分时点测量 | **FA**（父域 AE） |
| 一般的事件/干预附加测量（不属于皮肤试验） | **FA** |
| 皮肤试验但项目想统一用 FA 容器管理（不推荐但允许） | FA + `FACAT` 区分；**同一项目内不要 SR/FA 混着来** |

一旦决定用 SR，就**全项目统一**：不能有的受试者进 SR、有的进 FA，否则同一类数据被拆到两个域，统计和审阅都会崩。

---

## 2. 数据集结构

| 项目 | 内容 |
|---|---|
| 所属类别 | Findings About（独立域代码 SR） |
| 数据集文件 | `sr.xpt` |
| 数据集 Label | Skin Response |
| 结构（one record per …） | **One record per finding, per object, per time point, per visit per subject**（每受试者、每对象、每时间点/访视、每项测量一行） |
| Key | `STUDYID, USUBJID, SRSEQ`；按内容看是 `USUBJID + SROBJ + SRTESTCD + SRTPT/SRDTC` |
| 是否有 `--SEQ` | **有**，`SRSEQ`，Req。受试者内唯一 |
| 典型记录量级 | 中等。一次皮肤试验通常 4–12 个测试物 × 2–3 项测量（风团、红晕、分级），即每人每次访视 10–30 行；多访视、多浓度时更多 |
| 变量前缀 | `SR` |
| 排序 | 常按 `USUBJID, SROBJ, SRTESTCD, SRTPT, SRSEQ` |

**一句话判断**：**“这次操作是不是为了测皮肤对某个抗原的免疫反应？”** 是 → SR；否 → AE（或 FA）。

> **零基础提示：为什么一次皮肤试验会变成好几行？**
> 因为 SR 是 Findings 结构，“一次测量一行”。同一次皮肤试验，量了风团直径是一行、量了红晕直径是另一行、判读阳性阴性又是第三行。它们描述的是**同一个测试物**（`SROBJ` 相同）、**同一个时间点**（`SRTPT`/`SRDTC` 相同），只是 `SRTESTCD` 不同。为了让人看出“这三行是同一件事”，用 `SRGRPID` 把它们绑成一组。这就是“一组记录 + 一个组号”的典型用法。

### 2.1 命名与拆分

SR 本身就是一个独立域，不涉及 FA 那种“拆 FACE/FAMH”的问题。但要注意：

- 数据集名固定 `sr.xpt`，`DOMAIN = SR`，所有带前缀的变量用 `SR`。
- 补充信息进 `suppsr.xpt`，`RDOMAIN = SR`，`IDVAR = SRSEQ`（或 `SRGRPID`，视粒度而定）。
- 与父域（EX/AG）的关系用记录级 [[RELREC_记录关系]] 表达；`RDOMAIN` 写 `SR`/`EX`/`AG`。

---

## 3. 变量逐个说明

SR 规范表共 **39 个变量**，下面按原文顺序全部列出，`Perm` 变量一个不省。

### 3.1 标识类（Identifier）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| STUDYID | Study Identifier | Char | Identifier | Req | 研究编号 | 全研究统一标识，与其他域一致 |
| DOMAIN | Domain Abbreviation | Char | Identifier | Req | 固定值 `SR` | 本域缩写。注意不是 `FA` |
| USUBJID | Unique Subject Identifier | Char | Identifier | Req | 全研究唯一 | 跨研究/申请唯一标识，必须能在 [[DM_人口学]] 找到 |
| SRSEQ | Sequence Number | Num | Identifier | Req | 任意有效数字 | 受试者内唯一序号，用于排序和 SUPP/RELREC 定位 |
| SRGRPID | Group ID | Char | Identifier | Perm | 自由文本/编号 | **把同一次试验产生的一组结果绑在一起**（如“直径 + 水疱 + 判读”），也是 RELREC 定位整组的抓手 |
| SRREFID | Reference ID | Char | Identifier | Perm | 自由文本 | 内部或外部的**样本标识**（Specimen ID）。皮肤试验通常不用；用于“同一个样本多次读数”时 |
| SRSPID | Sponsor-Defined Identifier | Char | Identifier | Perm | 申办方自定义 | CRF 行号/系统 ID。**与 EXSPID/AGSEQ 对齐做 RELREC 时最有用** |

> `SRGRPID` 与 `SRSPID` 的区别：`SRGRPID` 是“**这几条结果属于同一次判读**”，`SRSPID` 是“**这条记录来自 CRF 哪一行/哪个系统编号**”。前者解决“分组”，后者解决“溯源与关联”。

### 3.2 主题与对象（Topic / Synonym / Record Qualifier / Grouping）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| SRTESTCD | Skin Response Test or Exam Short Name | Char | Topic | Req | `(SRTESTCD)`，≤8 字符，字母/数字/下划线，不能数字开头 | **测的是哪项**。如 `FLRMDIAM`（Flare Mean Diameter）、`INDURDIA`（Induration Diameter）、`RCTGRDE`（Reaction Grade）、`BLISTER`、`INTP`（Interpretation） |
| SRTEST | Skin Response Test or Examination Name | Char | Synonym Qualifier | Req | `(SRTEST)`，≤40 字符 | `SRTESTCD` 的完整名称，如 `Flare Mean Diameter`、`Wheal Diameter`。必须与 CT 的 decode 一致 |
| SROBJ | Object of the Observation | Char | Record Qualifier | Req | 自由文本 | **这条反应是对哪个测试物/哪个部位的**。如 `Histamine Control 10 mg/mL`、`Johnson Grass 0.15 BAU/mL`、`Tuberculin PPD-S`、`Dog Epi 1 mg`。**每条必填**，这是 SR 之所以是 Findings About 的标志 |
| SRCAT | Category for Test | Char | Grouping Qualifier | Perm | 自由文本（本表未给 codelist） | 跨受试者给 `SRTESTCD` 值分类，如 `ALLERGY SKIN TEST`、`TUBERCULIN TEST` |
| SRSCAT | Subcategory for Test | Char | Grouping Qualifier | Perm | 自由文本 | `SRCAT` 的进一步细分 |

### 3.3 结果类（Result Qualifier / Variable Qualifier / Record Qualifier）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| SRORRES | Results or Findings in Original Units | Char | Result Qualifier | Exp | 自由文本 | 原始结果。`5`、`NEGATIVE`、`ERYTHEMA, INFILTRATION, PAPULES` 都能放 |
| SRORRESU | Original Units | Char | Variable Qualifier | Exp | `(UNIT)` | `SRORRES` 的单位，如 `mm`、`cm`。无单位结果（分级、是否）留空 |
| SRSTRESC | Character Result/Finding in Std Format | Char | Result Qualifier | Exp | 自由文本 | 标准化后的字符结果。反应描述 → 分级（`1+`/`2+`/`3+`）就落在这里 |
| SRSTRESN | Numeric Results/Findings in Std. Units | Num | Result Qualifier | Exp | 数值 | 标准化后的数值结果。**注意：SR 里它是 Exp**（FA 里是 Perm），因为皮肤试验的直径类结果通常都是数值 |
| SRSTRESU | Standard Units | Char | Variable Qualifier | Exp | `(UNIT)` | `SRSTRESC`/`SRSTRESN` 的单位，如 `mm` |
| SRSTAT | Completion Status | Char | Record Qualifier | Perm | `(ND)`：`NOT DONE` | 标记“这次没测”。有结果时必须为空 |
| SRREASND | Reason Not Done | Char | Record Qualifier | Perm | 自由文本 | 没测的原因，如 `SUBJECT REFUSED`。配合 `SRSTAT = NOT DONE` 使用 |
| SRNAM | Vendor Name | Char | Record Qualifier | Perm | 自由文本 | 提供结果的实验室/供应商名称。中心实验室读数时填 |
| SRSPEC | Specimen Type | Char | Record Qualifier | Perm | `(SPECTYPE)` | 标本类型，如 `SKIN`。皮肤试验多为 `SKIN`；用不用取决于项目约定 |

### 3.4 位置、方法与评估者（Record Qualifier / Variable Qualifier）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| SRLOC | Location Used for Measurement | Char | Record Qualifier | Perm | `(LOC)` | 测量部位，如 `BACK`、`FOREARM`、`ARM` |
| SRLAT | Laterality | Char | Variable Qualifier | Perm | `(LAT)`：`RIGHT`/`LEFT`/`BILATERAL` | 侧别，细化解剖部位 |
| SRMETHOD | Method of Test or Examination | Char | Record Qualifier | Perm | `(METHOD)` | 测量/试验方法，如 `RULER`（量尺）、`ELISA`、`EIA`、`MICRONEUTRALIZATION ASSAY`、`PRNT` |
| SRLOBXFL | Last Observation Before Exposure Flag | Char | Record Qualifier | Perm | `(NY)`：`Y` 或空 | 暴露前最后一个非缺失值标志，纯操作派生 |
| SRBLFL | Baseline Flag | Char | Record Qualifier | Perm | `(NY)`：`Y` 或空 | 基线标志。IG 说明保留它只为向后兼容，分析用基线以 ADaM 为准 |
| SREVAL | Evaluator | Char | Record Qualifier | Perm | `(EVAL)` | 谁做的评估，如 `INVESTIGATOR`、`VENDOR`。只用于主观评估，客观/派生值应为空 |

### 3.5 时间类（Timing）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| VISITNUM | Visit Number | Num | Timing | Exp | 数值 | 访视编号，数值版，用于排序 |
| VISIT | Visit Name | Char | Timing | Perm | 方案定义 | 访视名称，如 `VISIT 2`、`WEEK 1` |
| VISITDY | Planned Study Day of Visit | Num | Timing | Perm | 整数 | 计划访视日，以 `RFSTDTC` 为基准 |
| TAETORD | Planned Order of Element within Arm | Num | Timing | Perm | 整数 | 该访视在臂内元素序列中的计划顺序 |
| EPOCH | Epoch | Char | Timing | Perm | `(EPOCH)` | 观测所属阶段：`SCREENING`/`TREATMENT`/`FOLLOW-UP` |
| SRDTC | Date/Time of Collection | Char | Timing | Exp | ISO 8601 | **实际读数/采样**的日期时间。与 `SRRFTDTC` 一比就能算出“实际比计划晚了多久” |
| SRDY | Study Day of Visit/Collection/Exam | Num | Timing | Perm | 整数，无 0 | 以 `RFSTDTC` 为基准的研究日 |
| SRTPT | Planned Time Point Name | Char | Timing | Perm | 自由文本 | **计划时点名称**，如 `48 H`、`5 min post`、`Start` |
| SRTPTNUM | Planned Time Point Number | Num | Timing | Perm | 数值 | `SRTPT` 的数值版，便于排序 |
| SRELTM | Planned Elapsed Time from Time Point Ref | Char | Timing | Perm | ISO 8601 duration | **相对参考点的计划经过时间**，如 `PT48H`、`-PT15M`。注意是 duration，不是时刻 |
| SRTPTREF | Time Point Reference | Char | Timing | Perm | 自由文本 | `SRELTM`/`SRTPT`/`SRTPTNUM` 参照的固定时间点，如 `MANTOUX ADMINISTRATION`、`INTRADERMAL INJECTION` |
| SRRFTDTC | Date/Time of Reference Time Point | Char | Timing | Perm | ISO 8601 | 上述参考点的**实际日期时间**（如实际注射时间）。用于核对实际读数时间与计划时点的偏差 |

### 3.6 易混变量补充说明

**（1）`SRTESTCD`/`SRTEST` 与 `SROBJ`：一个问“测什么”，一个问“对谁测”。** 这三者构成 SR 的核心语义：
- `SRTESTCD = INDURDIA`、`SRTEST = Induration Diameter` → 测的是“硬结直径”这个**指标**；
- `SROBJ = Tuberculin PPD-S` → 测的对象是“结核菌素 PPD-S”这个**测试物**。
同一测试物可以有多项指标（直径、水疱、判读），同一指标也可以测多个测试物（不同浓度）。**任何一行都必须两者齐全**；只有 `SRTESTCD` 没有 `SROBJ`，在 SR 里是非法记录（`SROBJ` 是 Req）。

**（2）`SROBJ` 里要不要写浓度/剂量？** 要——当同一抗原按多个浓度测试时，`SROBJ` 必须写到能区分浓度，如 `Johnson Grass 0.05 BAU/mL` 与 `Johnson Grass 0.10 BAU/mL`。因为 Findings 结构的每一行只能有一个“对象”，浓度不同就是不同对象。**但完整的给药信息（剂量、途径、部位、时间）仍然在 EX/AG**，`SROBJ` 只是“标签级”描述，不能替代 EX。

**（3）`SRORRESU`/`SRSTRESU`/`SRSTRESN` 在 SR 里都是 Exp。** 这是 SR 与 FA 的一个实质差异：FA 里 `FAORRESU`/`FASTRESU`/`FASTRESN` 都是 Perm，SR 里都是 Exp。原因是皮肤试验的核心结果（直径）天然带单位、天然是数值。**`SRSTRESN` 为空而 `SRSTRESC` 是数值，是明显缺陷。**

**（4）`SRGRPID` 与 `SRSPID`。** 前者是“组”，后者是“来源标识”。判读类试验（如 PPD）必须用 `SRGRPID` 把“直径 + 水疱 + 判读”绑在一起，否则审阅者不知道这条 `POSITIVE` 是针对哪次测量的判读。需要与 EX/AG 做记录级关联时，用 `SRSPID` 与 `EXSPID`/`AGSEQ` 配对。

**（5）`SRSPEC` / `SRLOC` / `SRLAT` 三层定位。** `SRSPEC = SKIN` 是标本类型（最粗），`SRLOC = FOREARM` 是部位，`SRLAT = LEFT` 是侧别。**再细的亚部位（如背部四个象限）没有标准变量**，要进 `SUPPSR`（IG 示例里就是 `SRSUBLOC = QUADRANT1`）。

**（6）`SRMETHOD` 与 `SRNAM`。** `SRMETHOD` 是“方法”（`RULER`、`ELISA`），`SRNAM` 是“谁做的”（供应商/实验室名）。一个描述过程，一个描述主体，别混。

**（7）`SRTPT` / `SRTPTNUM` / `SRELTM` / `SRTPTREF` / `SRRFTDTC` 这一组。** 这是 SR（以及所有 Findings）里最绕的一组：
- `SRTPTREF = MANTOUX ADMINISTRATION` 是参考点（皮内注射那一刻）；
- `SRTPT = 48 H`、`SRELTM = PT48H` 表示“计划在参考点后 48 小时读数”；
- `SRRFTDTC = 2024-03-12T08:30:00` 是参考点的实际时间；
- `SRDTC = 2024-03-14T10:26:00` 是实际读数时间。
四者合起来才能回答“计划 48 小时读，实际读了多久”。**`SRELTM` 是 ISO 8601 duration（`PT48H`），不是时刻，也不是日期。**

**（8）`SRSTAT` 与结果互斥。** 与 FA 一样：有 `SRORRES` 就不能有 `SRSTAT = NOT DONE`；反之 `NOT DONE` 时结果全空、`SRREASND` 写原因。**结果为 `NEGATIVE` 或 `0` 都不是 NOT DONE。**

**（9）SR 没有 `FATESTCD`/`FAOBJ`。** 不要把 FA 的变量名硬套到 SR 上，也不要把 SR 的记录塞进 `fa.xpt`。两套 spec 独立，`DOMAIN` 是判别依据。

**（10）是 `SROBJ` 不是 `SROBJECT`；分类变量是 `SRCAT`/`SRSCAT` 不是 `SRRESCAT`。** SR 规范表把 Object 变量缩写为 `SROBJ`（与 `FAOBJ` 同源），没有 `SROBJECT` 这个变量。分类用的是 `SRCAT`（Category）与 `SRSCAT`（Subcategory）；`--RESCAT` 属于“一般不在 SR 使用”的 Qualifier（见 Assumption 排除清单），**不要为“结果分类”新建 `SRRESCAT`**——需要结果层面的分组时，用 `SRCAT`/`SRSCAT` 或在 `SUPPSR` 中补充。

---

## 4. 关键派生规则

1. **记录何时创建。** 每一次“对某个测试物的某项皮肤反应测量/判读”建一条 SR。一次皮肤试验通常产生多条：每个测试物 × 每项指标 × 每个读数时点。**不要为了“省行”把多个测试物塞进一条记录**——`SROBJ` 只能装一个对象。

2. **`SROBJ` 必须逐条填写，且写到能区分对象。** 同一抗原多浓度 → 每个浓度一个 `SROBJ`；有阳性/阴性对照 → 对照也各占 `SROBJ`。`SROBJ` 为空是 Req 违规，也是 SR 最常见的结构性错误。

3. **`SRTESTCD` 取 `(SRTESTCD)` CT，`SRTEST` 取 `(SRTEST)` 对应 decode。** 常用值：`FLRMDIAM`（Flare Mean Diameter）、`INDURDIA`（Induration Diameter）、`RCTGRDE`（Reaction Grade）、`BLISTER`（Blistering）、`INTP`（Interpretation）。项目若需新增，走 CT 扩展流程，不要自造一个不在 codelist 里的短名却申报为标准 CT。

4. **`SRORRES` → `SRSTRESC` → `SRSTRESN` 的标准化。** 原始描述性结果（`ERYTHEMA, INFILTRATION, POSSIBLY DISCRETE PAPULES`）保留在 `SRORRES`，其对应的分级（`1+`）写进 `SRSTRESC`；数值型指标（直径）在 `SRSTRESC` 写数值字符、`SRSTRESN` 写数值。**描述与分级必须一一对应**，不能出现同一描述在不同行对应不同分级。

5. **单位统一。** `SRORRESU` 收原始单位，`SRSTRESU` 收标准单位（通常 `mm`）。若 CRF 允许 `cm`/`in`，换算只发生在标准值上。`SRSTRESN` 有值就必须有 `SRSTRESU`。

6. **一次判读的多条结果用 `SRGRPID` 绑定。** 例如 PPD：`INDURDIA`、`BLISTER`、`INTP` 三行同 `SRGRPID`。这样“判读结论”与“支持它的测量”在数据里是一组。**`SRGRPID` 不是 `SRSEQ`**，不要用序号充当组号。

7. **`SRSTAT = NOT DONE` 的记录要保留。** 计划读数但受试者未返院、拒绝、失访 → 建一条 `SRSTAT = NOT DONE` + `SRREASND` 的记录（每个应测的 `SROBJ`/`SRTESTCD` 组合各一条，或按项目约定的粒度）。**结果全空、状态必填。**

8. **时间点变量成套填写。** 有“计划读数时点”就要填 `SRTPT`/`SRELTM`/`SRTPTREF`，并尽量填 `SRRFTDTC`（参考点实际时间）。`SRTPTNUM` 用于排序。**`SRELTM` 用 ISO 8601 duration**（`PT48H`、`-PT15M`），不要写 `48` 或 `48 hours`。

9. **`SRDTC` 用 ISO 8601，`SRDY` 相对 `RFSTDTC`。** `SRDY` 没有 0：当天 = 1，之前为负，之后为正；`SRDTC` 或 `RFSTDTC` 不完整时不计算（见 [[06_日期时间与ISO8601]]）。

10. **`SREVAL` 只给主观评估。** 研究者肉眼判读 → `INVESTIGATOR`；供应商仪器读数 → `VENDOR`（或用 `SRNAM` 记供应商名）。**由仪器直接输出、再由程序换算的数值不应填评估者。**

11. **与给药的关联用 RELREC，不靠 `SROBJ` 猜。** SR 的 `SROBJ` 只是文字标签（如 `Dog Epi 1 mg`），父记录在 EX/AG。记录级 RELREC 用 `SRSPID` ↔ `EXSPID`（或 `SRGRPID` ↔ `AGSEQ`）建立对应。**同一剂量多次读数时，`SROBJ` 无法区分是哪一次给药**，必须靠 RELREC。

12. **不该用在 SR 的 Qualifier。** Assumption 列了一串：`--POS`、`--BODSYS`、`--ORNRLO`、`--ORNRHI`、`--STNRLO`、`--STNRHI`、`--STRNC`、`--NRIND`、`--RESCAT`、`--XFN`、`--LOINC`、`--SPCCND`、`--FAST`、`--TOX`、`--TOXGR`、`--SEV`。**这些列不要加进 `sr.xpt`**；反应分级用 `SRTESTCD = RCTGRDE` 表达，不要另开 `SRSEV`。

> 计算示例：`RFSTDTC = 2024-03-01`，`SRDTC = 2024-03-14` → `SRDY = 14`；`SRDTC = 2024-02-28` → `SRDY = -2`；`SRDTC = 2024-03-01` → `SRDY = 1`（不是 0）。

---

## 5. 与其他域的关系

- **与 [[FA_发现类About总论]]**：SR 是 FA 的具体应用与“独立命名”范例。所有 Findings About 的通用规则（`--OBJ` 必填、结果三件套、`--STAT` 互斥、RELREC 关联、不得给标准 Findings 域加 `--OBJ`）在 SR 全部适用。读懂 FA 再看 SR，只需关注差异变量。
- **与 [[EX_暴露]]**：当皮肤试验的“测试物”其实是研究产品（如递增剂量的 Dog Epi IgG 提取物）时，给药记录在 EX（`EXTRT`/`EXDOSE`/`EXDOSEU`/`EXROUTE`/`EXLOC`），SR 只记反应。二者用记录级 RELREC 关联（IG 示例：`SRSPID` ↔ `EXSPID`，每个剂量组一个 `RELID`）。**SR 不重复 EX 的剂量/途径。**
- **与 [[AG_操作剂]]**：当测试物属于“操作剂”（如结核菌素 PPD-S、稀释液、麻醉剂）时，给药记录在 AG（`AGTRT`/`AGDOSE`/`AGDOSU`/`AGVAMT`/`AGVAMTU`/`AGSTDTC`）。IG 的 PPD 示例正是 `SR` ↔ `AG`，用 `SRGRPID = 1` ↔ `AGSEQ = 1` 关联。**判断进 EX 还是 AG：是研究产品/治疗方案 → EX；是为了完成某项操作而给的辅助物质 → AG。**
- **与 [[AE_不良事件]]**：边界必须清楚。**过敏原皮肤试验的预期反应 → SR；疫苗接种后的注射部位反应/反应原性事件 → AE（不是 SR）**。若皮肤试验中出现了非预期的不良事件（如全身过敏反应、严重局部坏死），该事件进 AE，SR 仍记录皮肤试验本身的读数，两者不冲突。
- **与 [[SUPP_补充限定]]**：SR 的标准变量装不下的细节进 `SUPPSR`。典型例子：背部四个象限的位置（`SRSUBLOC = QUADRANT1`）、测试物的批号、读数者姓名缩写。**注意亚部位不是 `SRLOC` 的合法扩展值，只能进 SUPP。**
- **与 [[RELREC_记录关系]]**：SR 与 EX/AG 的关系**必须**用 RELREC 表达；`SROBJ` 的文字不足以定位父记录。写法：`RDOMAIN = SR` + `IDVAR = SRSPID`（或 `SRGRPID`）、`RDOMAIN = EX` + `IDVAR = EXSPID`，同一 `RELID`。
- **与 [[DM_人口学]]**：`USUBJID` 一致；`SRDY` 用 `RFSTDTC`；`SRLOBXFL` 用 `RFXSTDTC`。DM 缺参考时间时这些派生都做不了。
- **与 [[LB_实验室检查]] / [[IS_免疫原性样本评估]]**：血清特异性 IgE、抗体滴度等**体外检测**不进 SR；SR 只装“打进皮肤后在皮肤上看到的反应”。
- **与 BE/BS/GF/CP 等生物样本域**：[[BE_生物样本事件]] 记录样本的采集/处理/储存/运输事件，[[BS_生物样本发现]] 记录样本本身的表征结果，[[GF_基因组学发现]]、[[CP_细胞表型发现]] 分别记录基因组与细胞表型结果。SR 的 `SRREFID` 可以标识样本；同一皮肤试验样本若还产生 BS/GF/CP 结果，用各自的 `--REFID` 与 `SRREFID` 对接，样本谱系用 RELSPEC 表达。这些域不能替代 SR 的皮肤反应读数。
- **与 [[08_关系结构总览_SUPP_RELREC_POOLDEF]]**：SR 是“一个域必须靠 `--OBJ` + RELREC 才能读懂”的典型，三者（SUPP/RELREC/POOLDEF）的分工见该总览。

---

## 6. 完整示例记录

**这个例子在演示什么**：受试者 `ABC-001-001` 在第 1 次访视接受结核菌素 PPD-S 皮内注射（Mantoux 法，左前臂），第 2 次访视（计划注射后 48 小时）读数：硬结直径 16 mm、有水疱、判读阳性；同一访视还对另一种抗原 `Candida 1:100` 做了皮内试验，硬结 5 mm、判读阴性。演示点：①`SROBJ` 区分不同测试物；②`SRGRPID` 把“直径 + 水疱 + 判读”绑成一组；③`SRTPT`/`SRELTM`/`SRTPTREF`/`SRRFTDTC` 描述“计划 48 小时、实际读数时间”；④判读单独成行。

**SR 记录（`sr.xpt`）：**

| STUDYID | DOMAIN | USUBJID | SRSEQ | SRGRPID | SRSPID | SRTESTCD | SRTEST | SROBJ | SRORRES | SRORRESU | SRSTRESC | SRSTRESN | SRSTRESU | SRLOC | SRLAT | SRMETHOD | VISITNUM | VISIT | EPOCH | SRDTC | SRTPT | SRELTM | SRTPTREF | SRRFTDTC | SRDY |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| ABC-001 | SR | ABC-001-001 | 1 | 1 | 1 | INDURDIA | Induration Diameter | Tuberculin PPD-S | 16 | mm | 16 | 16 | mm | FOREARM | LEFT | RULER | 2 | VISIT 2 | TREATMENT | 2024-03-14T14:08 | 48 H | PT48H | MANTOUX ADMINISTRATION | 2024-03-12T08:30 | 14 |
| ABC-001 | SR | ABC-001-001 | 2 | 1 | 1 | BLISTER | Blistering | Tuberculin PPD-S | Y | | Y | | | FOREARM | LEFT | | 2 | VISIT 2 | TREATMENT | 2024-03-14T14:08 | 48 H | PT48H | MANTOUX ADMINISTRATION | 2024-03-12T08:30 | 14 |
| ABC-001 | SR | ABC-001-001 | 3 | 1 | 1 | INTP | Interpretation | Tuberculin PPD-S | POSITIVE | | POSITIVE | | | | | | 2 | VISIT 2 | TREATMENT | 2024-03-14T14:08 | 48 H | PT48H | MANTOUX ADMINISTRATION | 2024-03-12T08:30 | 14 |
| ABC-001 | SR | ABC-001-001 | 4 | 2 | 2 | INDURDIA | Induration Diameter | Candida 1:100 | 5 | mm | 5 | 5 | mm | FOREARM | LEFT | RULER | 2 | VISIT 2 | TREATMENT | 2024-03-14T14:10 | 48 H | PT48H | MANTOUX ADMINISTRATION | 2024-03-12T08:30 | 14 |
| ABC-001 | SR | ABC-001-001 | 5 | 2 | 2 | INTP | Interpretation | Candida 1:100 | NEGATIVE | | NEGATIVE | | | | | | 2 | VISIT 2 | TREATMENT | 2024-03-14T14:10 | 48 H | PT48H | MANTOUX ADMINISTRATION | 2024-03-12T08:30 | 14 |

**配套的给药记录（`ag.xpt`，节选）：**

| STUDYID | DOMAIN | USUBJID | AGSEQ | AGTRT | AGDOSE | AGDOSU | AGVAMT | AGVAMTU | VISITNUM | VISIT | EPOCH | AGSTDTC |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| ABC-001 | AG | ABC-001-001 | 1 | Tuberculin PPD-S | 5 | TU | 0.1 | mL | 1 | VISIT 1 | TREATMENT | 2024-03-12T08:30 |

**配套 RELREC（`relrec.xpt`）：**

| STUDYID | RDOMAIN | USUBJID | IDVAR | IDVARVAL | RELTYPE | RELID |
|---|---|---|---|---|---|---|
| ABC-001 | SR | ABC-001-001 | SRGRPID | 1 | | R1 |
| ABC-001 | AG | ABC-001-001 | AGSEQ | 1 | | R1 |

**读表要点：**

- 第 1–3 行 `SRGRPID = 1`：同一次 PPD 判读。第 3 行 `INTP = POSITIVE` 是“结论”，它之所以能成立，是因为同一组的第 1 行给出了 16 mm、第 2 行给出了水疱——**没有 `SRGRPID`，这个结论就成了孤证**。
- 第 4–5 行 `SRGRPID = 2`、`SROBJ = Candida 1:100`：另一个测试物，另一组结果。`SROBJ` 在这里是区分两个抗原的唯一变量，必须写清。
- 第 3、5 行 `SRLOC`/`SRLAT`/`SRMETHOD` 为空：判读是“结论”，不对应单一部位/方法。这不算缺失错误，而是“该变量对这行不适用”。
- 时间列：`SRTPT = 48 H`、`SRELTM = PT48H` 是计划；`SRTPTREF = MANTOUX ADMINISTRATION` 是参考点；`SRRFTDTC = 2024-03-12T08:30` 是实际注射；`SRDTC = 2024-03-14T14:08` 是实际读数。**14:08 − 08:30 ≈ 53.6 小时**，比计划的 48 小时晚了约 5.6 小时——这正是 IG 示例想说明的“计划与实际可核对”。
- `SRDY`：`RFSTDTC = 2024-03-01`，3-14 → 14。
- RELREC 只关联了 `SRGRPID = 1` 这一组与 AG；若 Candida 也由同一次操作给予，可把 `SRGRPID = 2` 一并挂到同一 `RELID`。

---

## 7. 常见错误与 Pinnacle 21 常报问题

1. **`SROBJ` 为空。** 最常见的 Req 缺失。SR 的每一条记录都必须说明“对谁测的”，空值会让整行失去意义。P21 常见提示大意是“SROBJ 为空（Req 变量）”。
2. **把 `SROBJ` 写成测试名或结果。** `SROBJ = Induration`（这是 `SRTEST`）、`SROBJ = POSITIVE`（这是结果）。`SROBJ` 必须是测试物/对象，如 `Tuberculin PPD-S`。
3. **多浓度不区分 `SROBJ`。** 同一抗原 5 个浓度全部写 `SROBJ = Johnson Grass`，导致 5 条记录无法区分剂量。应写到 `Johnson Grass 0.05 BAU/mL` 这一级。
4. **`SRTESTCD` 不在 `(SRTESTCD)` CT 里，或 `SRTEST` 与 `SRTESTCD` 不匹配。** 自造短名、大小写不一致、用 `SRTEST` 的 decode 反填 `SRTESTCD`，都会被 CT 校验拦下。
5. **`SRSTRESN` 为空但 `SRSTRESC` 是数值。** SR 里 `SRSTRESN` 是 Exp，数值结果必须落到数值变量。P21 常见提示大意是“标准字符结果是数值但标准数值结果缺失”。
6. **单位缺失或与数值不匹配。** `SRSTRESN = 16` 但 `SRSTRESU` 空；或 `SRORRESU = cm`、`SRSTRESN = 16` 却没做换算。`SRORRESU`/`SRSTRESU` 在 SR 里都是 Exp。
7. **`SRSTAT = NOT DONE` 却仍有结果。** 二者互斥；P21 会查“有结果却标记未做”“标记未做但结果非空”两种方向。
8. **一次判读的多条结果没有 `SRGRPID`。** 直径、水疱、判读散成互不相干的行，判读结论无法追溯到支撑数据。这是逻辑类问题，P21 不一定报，但审阅必然质疑。
9. **`SRGRPID` 与 `SRSEQ` 混用。** 用序号当组号，导致每条记录自成一组，失去分组意义。
10. **`SRELTM` 写成 `48` 或 `48 hours`。** 它是 ISO 8601 duration，必须写 `PT48H`；负值写 `-PT15M`。
11. **`SRDTC` 非 ISO 8601，或 `SRDY` 出现 0。** `2024/03/14`、`14-MAR-2024` 都不合法；`SRDTC = RFSTDTC` 时 `SRDY` 应为 1。
12. **把疫苗注射部位反应放进 SR。** 违反 Assumption 的适用范围，应在 AE（或 FA）里。P21 未必能识别语义，但这是典型的“域选错”。
13. **SR 里加了 `SRSEV`/`SRTOXGR`/`SRBODSYS` 等列。** Assumption 明确这些 Qualifier 一般不用；严重程度/毒性分级应通过 `SRTESTCD = RCTGRDE`/`TOXGR` 的观测表达。
14. **亚部位硬塞进 `SRLOC`。** `SRLOC = QUADRANT1` 不是 `(LOC)` 的合法值；应 `SRLOC = BACK`，亚部位进 `SUPPSR`（`SRSUBLOC`）。
15. **与 EX/AG 没有任何关联。** `SROBJ` 写了剂量但 RELREC 空着，审阅者无法确认“这条反应对应哪一次给药”。
16. **`USUBJID` 与 DM 不一致。** SR 里出现 DM 没有的受试者，或拼写不同。P21 常见提示大意是“USUBJID 不在 DM 中”。
17. **`SRLOBXFL`/`SRBLFL` 填了 `N`。** 只能是 `Y` 或空，填 `N` 属 CT 违规。

---

## 8. v3.4 与 v3.3 差异（对照）

**v3.4 基线**：SR 在 SDTMIG v3.4（对应 SDTM v2.0）中仍是**独立编码的 Findings About 域**，结构为“每受试者、每对象、每时间点/访视、每项测量一行”，规范表共 **39 个变量**；`DOMAIN = SR`、`SROBJ` 必填、`SRTESTCD`/`SRTEST` 走专属 CT，与 EX/AG 的关联仍用 `SRSPID`/`SRGRPID` + [[RELREC_记录关系]]。

| 变化 | v3.3 | v3.4 | 影响 |
|---|---|---|---|
| 变量集/结构 | 39 个变量，Findings About 结构 | 39 个变量，结构相同 | **无结构变化** |
| `DOMAIN`/`SROBJ` | `SR` / Req | `SR` / Req | 不变，`SROBJ` 每条必填 |
| 关联方式 | `SRSPID`/`SRGRPID` + RELREC | 同左 | 与 EX/AG 的关联不变 |
| CT | `(SRTESTCD)`/`(SRTEST)` 等 | CT 包版本更新 | 复核专属 CT 取值 |
| 版本声明 | — | `SDTMIGVER = 3.4`、`SDTMVER = 2.0` | define 需同步 |

- **SR 在 3.3 → 3.4 没有结构性变化**：仍是 `DOMAIN = SR`、`SROBJ` 必填、`SRTESTCD`/`SRTEST` 走专属 CT，39 个变量的集合与结构一致。
- **差异仅在 CT 版本与 define 的版本声明**：`(SRTESTCD)`/`(SRTEST)`、`(SPECTYPE)`/`(METHOD)`/`(LOC)`/`(LAT)` 的取值随 CT 包更新，define 的标准版本应写 v3.4。
- **适用范围未放宽**：v3.4 同样不把疫苗注射部位反应/反应原性事件纳入 SR。
- 全项目级差异（GF/CP/BE/BS/RELSPEC 新增、MO 退役、IS 调整等）见 [[10_版本差异_v3.3与v3.4]]，与 SR 无直接关系。
- 若项目从 3.3 升 3.4，SR 需要复核的是：`(SRTESTCD)`/`(SRTEST)` CT 版本、`(SPECTYPE)`/`(METHOD)`/`(LOC)`/`(LAT)` 的取值、以及 define 中的标准版本声明。

---

## 相关笔记

- [[00_SDTM教程总索引]]
- [[03_域的分类与数据集结构]]
- [[04_变量角色与Core属性]]
- [[05_变量命名与派生规则]]
- [[06_日期时间与ISO8601]]
- [[07_受控术语与编码]]
- [[08_关系结构总览_SUPP_RELREC_POOLDEF]]
- [[FA_发现类About总论]]
- [[EX_暴露]]
- [[AG_操作剂]]
- [[AE_不良事件]]
- [[SUPP_补充限定]]
- [[RELREC_记录关系]]
- [[DM_人口学]]
- [[LB_实验室检查]]
- [[IS_免疫原性样本评估]]
- [[BE_生物样本事件]]
- [[BS_生物样本发现]]
- [[GF_基因组学发现]]
- [[CP_细胞表型发现]]
- [[09_DefineXML与Pinnacle21]]
- [[10_版本差异_v3.3与v3.4]]
