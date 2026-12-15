---
title: MK 肌肉骨骼系统发现（Musculoskeletal System Findings）
tags:
  - SDTM
  - SDTMIG34
  - 发现类
  - MK
category: 发现类域
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
related:
  - "[[00_SDTM教程总索引]]"
  - "[[PE_体格检查]]"
  - "[[FT_功能测试]]"
  - "[[QS_问卷]]"
  - "[[TU_肿瘤识别]]"
  - "[[SUPP_补充限定]]"
created: 2026-12-06
---

# MK 肌肉骨骼系统发现（Musculoskeletal System Findings）

> 一句话：MK 装的是“**肌肉、肌腱、韧带、骨、关节及相关组织**”的生理与形态学发现——最典型的就是“**逐个关节**记录压痛/肿胀”，再加影像学的关节间隙狭窄评分、握力、关节活动度；**一行一个关节（或一个部位）、一个体征**。
>
> 读者定位：零基础。读完能看懂 MK 的 spec、能理解为什么 68 关节计数会产生上百行、能分清 MK 与 QS/FT/PE/RS/TU 的边界、会用 `MKSTAT`/`MKREASND` 表达“这个关节没评估”。
> 版本：SDTMIG v3.4（对应 SDTM v2.0）；与 v3.3 的差异见第 8 节。

分类：发现类域 ｜ 总索引：[[00_SDTM教程总索引]] ｜ 相关：[[PE_体格检查]]、[[FT_功能测试]]、[[QS_问卷]]、[[TU_肿瘤识别]]、[[SUPP_补充限定]]

---

## 1. 用途与适用场景

MK 是 **Findings（发现类）** 域。IG 的定义是：包含与**肌肉、肌腱、韧带、骨、关节及相关组织**系统相关的**生理学与形态学发现**。结构是“每个受试者、每次访视、每个评估一行”。

IG 的 Assumption 给出两类典型内容：

1. **形态/生理观察**：肿胀/压痛关节计数（swollen/tender joint count）、肢体活动、力量/握力测量（strength/grip measurements）。
2. 影像学评分：如手/足 X 线的关节间隙狭窄评分（Sharp/Genant、Sharp/van der Heijde）。

同时，IG 用一句非常强硬的话划出了禁区：**MK 不应用于肿瘤学中与肌肉骨骼系统相关的数据（例如骨病灶）**，这类数据应放到肿瘤域 [[TU_肿瘤识别]]、[[TR_肿瘤结果]] 和/或 [[RS_疾病反应与临床分类]]。

一条 MK 记录通常回答：

1. **查的是哪个体征/评分**：`MKTESTCD`/`MKTEST`（`TNDRIND` 压痛指示、`SWLLIND` 肿胀指示、`SGJSNSCR` Sharp/Genant 关节间隙狭窄评分）；
2. **在哪个关节**：`MKLOC`（`TEMPOROMANDIBULAR JOINT`、`SHOULDER JOINT`、`INTERPHALANGEAL JOINT 1`），配合 `MKLAT`；
3. **结果**：`MKORRES` → `MKSTRESC`/`MKSTRESN`；
4. **谁评的、用什么方法**：`MKEVAL`/`MKEVALID`、`MKMETHOD`（`PHYSICAL EXAMINATION`、`X-RAY`）；
5. **什么时候、有没有评估**：`MKDTC`/`MKDY`、`MKSTAT`/`MKREASND`。

**什么时候用 MK**：

- 类风湿关节炎（RA）的 68 关节压痛计数、66 关节肿胀计数——一个关节一条。
- 影像学关节间隙狭窄评分（Sharp/Genant、Sharp/van der Heijde），一个关节一条，`MKMETHOD = X-RAY`。
- 握力（grip strength）、徒手肌力测试（MMT）分级、关节活动度（ROM）测量。
- 肌肉骨骼专项体检发现：关节压痛、肿胀、畸形、骨擦音。
- 骨密度（DXA）等骨骼测量项目——v3.4 仍无专用域，项目通常放 MK，用 `MKTESTCD` 区分（**这是项目常见做法，不是 IG 明文规定**，需在 define 中说明）。
- 多读片人（`MKEVALID`）各自评分。

**什么时候不用 MK**：

| 数据 | 应该去 | 原因 |
|---|---|---|
| 肿瘤研究中的骨病灶（识别、测量、缓解） | [[TU_肿瘤识别]] / [[TR_肿瘤结果]] / [[RS_疾病反应与临床分类]] | IG 明文禁止把肿瘤骨病灶放 MK |
| “过去一周关节疼痛评分”“HAQ-DI”“WOMAC”等受试者自评 | [[QS_问卷]] | 主观问卷，不是检查发现 |
| ACR20/50/70、DAS28 应答、疾病活动度分级 | [[RS_疾病反应与临床分类]] | 综合判断/分类，不是单项测量 |
| 类风湿因子、抗 CCP 抗体、CRP、ESR、尿酸 | [[LB_实验室检查]] | 实验室指标 |
| 计时步行、9 孔 peg 等标准化任务成绩 | [[FT_功能测试]] | 任务表现，不是关节体征 |
| 一般体格检查（外观、心肺、腹部） | [[PE_体格检查]] | 非肌肉骨骼专项 |
| 骨折、骨质疏松等诊断/事件 | [[MH_病史]] / [[AE_不良事件]] / [[CE_临床事件]] | 诊断与事件 |
| 关节置换手术 | [[PR_操作与程序]] | 操作/手术 |

> **零基础提示：为什么“68 关节计数”会有上百行？**
> 因为 SDTM 是竖表，而关节计数是**逐关节**采集的：左肩、右肩、左肘、右肘……每个关节的“压痛 Y/N”和“肿胀 Y/N”都要单独成行。
> 一套 68 关节计数，每个关节一条记录、含左右侧（`MKLOC` + `MKLAT`），压痛和肿胀两项就是 68 × 2 = 136 条；一次访视一套，10 次访视、100 个受试者，就是十几万行。这不是数据冗余，而是**刻意保持“一行一个最细粒度观察”**，这样每个关节都能独立追溯、独立统计。
> 也正因如此，**总分不在 MK 里**。IG 的示例明确说：肿胀关节总数、压痛关节总数是在 ADaM 里派生的，CRF 上并没有采集“总分”这个字段。谁在 MK 里写一条 `MKTESTCD = TOTAL`，谁就破坏了“一行一个关节”的结构。

---

## 2. 数据集结构

| 项目 | 内容 |
|---|---|
| 所属类别 | Findings（发现类） |
| 数据集文件 | `mk.xpt` |
| 数据集 Label | Musculoskeletal System Findings |
| 结构（one record per …） | **One record per assessment per visit per subject**（每个受试者、每次访视、每个评估一行；规范表标注 Version 1.0） |
| Key 变量 | `STUDYID, USUBJID, MKTESTCD, MKLOC, VISITNUM, MKTPTREF, MKTPTNUM` |
| 是否有 `--SEQ` | **有**，`MKSEQ` 为 Req；IG 允许小数、不必从 1 开始 |
| 典型记录量级 | 受试者数 × 访视数 × 关节数 × 体征数。68 关节压痛 + 肿胀一次访视约 136 条；RA 研究很容易到十万行量级 |
| 排序 | 通常按 `USUBJID`、`VISITNUM`、`MKTESTCD`、`MKLOC`、`MKLAT`、`MKSEQ` 排序 |
| 变量前缀 | `MK` |
| 数据集版本声明 | `SDTMIGVER = 3.4`、`SDTMVER = 2.0`（define 中声明） |

**“per assessment”的含义**：这里的 assessment 是“**一个部位 + 一个体征/评分项**”的组合。左膝压痛是一条，左膝肿胀是另一条；右膝压痛是第三条。不要理解成“一次访视一条”。

**一句话判断**：这条数据是“**某个具体关节/部位的某个具体体征或影像评分**”，进 MK；是“受试者自己说疼得怎么样”，进 QS；是“根据所有关节算出的应答”，进 RS；是“肿瘤骨病灶”，进 TU/TR/RS。

---

## 3. 变量逐个说明

按原文规范表顺序，共 **42 个变量**：标识 9 个、主题与分组 4 个、结果与限定 12 个、标志 5 个、时间 12 个。**全部列出，`Perm` 变量一个不省。**

### 3.1 标识类（Identifier）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| STUDYID | Study Identifier | Char | Identifier | Req | 研究编号，如 `ABC-001` | 全研究统一 |
| DOMAIN | Domain Abbreviation | Char | Identifier | Req | 固定值 `MK` | 每行都填 `MK` |
| USUBJID | Unique Subject Identifier | Char | Identifier | Req | 全研究唯一 | 必须与 [[DM_人口学]] 一致 |
| MKSEQ | Sequence Number | Num | Identifier | Req | 任意有效数字（可含小数） | 受试者内唯一，保证唯一性与排序；关节多时序号会很长 |
| MKGRPID | Group ID | Char | Identifier | Perm | 自由文本 | 把一组相关记录串起来，如“同一次 68 关节评估”或“同一关节的压痛+肿胀” |
| MKREFID | Reference ID | Char | Identifier | Perm | 自由文本 | 内部/外部引用号，如影像号、检查单号 |
| MKSPID | Sponsor-Defined Identifier | Char | Identifier | Perm | 自由文本 | 申办方自定义编号，如 CRF 预印行号 |
| MKLNKID | Link ID | Char | Identifier | Perm | 自由文本 | 与其他域记录做一对一/一对多关联的标识 |
| MKLNKGRP | Link Group ID | Char | Identifier | Perm | 自由文本 | 与其他域记录做多对一关联的组标识 |

### 3.2 主题与分组（Topic / Synonym / Grouping Qualifier）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| MKTESTCD | Short Name of Musculoskeletal Test | Char | Topic | Req | `(MUSCTSCD)`：`TNDRIND`、`SWLLIND`、`SGJSNSCR` 等 | 体征/评分短名；≤8 字符，只能字母/数字/下划线，不能以数字开头 |
| MKTEST | Name of Musculoskeletal Test | Char | Synonym Qualifier | Req | `(MUSCTS)`：`Tenderness Indicator`、`Swollen Indicator`、`Sharp/Genant JSN Score` | `MKTESTCD` 的全名，≤40 字符，必须成对 |
| MKCAT | Category for Musculoskeletal Test | Char | Grouping Qualifier | Perm | 受 CT 约束（`*`）；如 `SWOLLEN/TENDER JOINT ASSESSMENT` | 类别，用于把同一类评估归组 |
| MKSCAT | Subcategory for Musculoskeletal Test | Char | Grouping Qualifier | Perm | 受 CT 约束（`*`） | `MKCAT` 的进一步细分 |

> 注意 `MKCAT` 是 **Perm**（与 FT 的 `FTCAT` 是 Req 不同）。MK 不强制填类别，因为 `MKTESTCD` 本身已经能说明“压痛/肿胀/评分”；`MKCAT` 主要是在一个数据集里混有多种评估体系时帮助分组。

### 3.3 结果与限定（Record Qualifier / Variable Qualifier）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| MKPOS | Position of Subject | Char | Record Qualifier | Perm | `(POSITION)`：`SUPINE`、`STANDING`、`SITTING` | 检查时体位；关节活动度/肌力测试常用 |
| MKORRES | Result or Finding in Original Units | Char | Result Qualifier | Exp | 自由文本/数值，如 `Y`、`N`、`MODERATE; 51-75% LOSS OF JOINT SPACE` | 原始结果；定性描述照抄 CRF/读片表 |
| MKORRESU | Original Units | Char | Variable Qualifier | Perm | `(UNIT)`：`kg`、`cm`、`degrees` 等 | `MKORRES` 的采集单位；定性结果可空 |
| MKSTRESC | Character Result/Finding in Std Format | Char | Result Qualifier | Exp | 标准化字符结果，如 `Y`、`N`、`2`、`2.5` | `MKORRES` 的标准化版本；文字评分映射到数值字符 |
| MKSTRESN | Numeric Result/Finding in Standard Units | Num | Result Qualifier | Perm | 数值 | `MKSTRESC` 的数值版；**Perm**，`Y`/`N` 等定性结果不填 |
| MKSTRESU | Standard Units | Char | Variable Qualifier | Perm | `(UNIT)`：`kg`、`cm`、`degrees` | 标准单位，只对数值结果有意义 |
| MKSTAT | Completion Status | Char | Record Qualifier | Perm | `(ND)`：`NOT DONE` 或空 | 该关节/该测试未评估。有结果时必须为空 |
| MKREASND | Reason Not Done | Char | Record Qualifier | Perm | 自由文本，如 `JOINT NOT EVALUABLE` | 未评估的原因；IG 示例中该列可以合法地为空（方案未要求采集原因时） |
| MKLOC | Location Used for the Measurement | Char | Record Qualifier | Exp | `(LOC)`：`SHOULDER JOINT`、`INTERPHALANGEAL JOINT 1`、`TEMPOROMANDIBULAR JOINT` | 具体关节/部位。**是 Exp**：没有位置，关节计数就没有意义 |
| MKLAT | Laterality | Char | Variable Qualifier | Perm | `(LAT)`：`RIGHT`、`LEFT`、`BILATERAL` | 偏侧性；同一关节左右各一条，靠它区分 |
| MKDIR | Directionality | Char | Variable Qualifier | Perm | `(DIR)`：`ANTERIOR`、`LOWER`、`PROXIMAL` | 方向性，如近端/远端 |
| MKMETHOD | Method of Test or Examination | Char | Record Qualifier | Perm | `(METHOD)`：`PHYSICAL EXAMINATION`、`X-RAY`、`MRI`、`CT SCAN` | 评估方法。体检与影像评分必须能区分，否则同一关节的“压痛”和“X 线评分”会混在一起 |

> **`MKLOC` 在 MK 里是 Exp，这是本域最重要的一条硬规则**。CV 的 `CVLOC` 是 Perm，但 MK 的 `MKLOC` 必须是列且必须有值——因为 MK 的整个语义就是“哪个关节怎么样”。同理，`MKORRES`、`MKSTRESC` 也是 Exp。

### 3.4 标志类（Record Qualifier / Variable Qualifier）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| MKLOBXFL | Last Observation Before Exposure Flag | Char | Record Qualifier | Exp | `(NY)`：`Y` 或空 | 首次暴露（`RFXSTDTC`）前最后一条非缺失记录标 `Y`；程序派生 |
| MKBLFL | Baseline Flag | Char | Record Qualifier | Perm | `(NY)`：`Y` 或空 | 申办方定义的基线；仅为向后兼容，权威基线在 ADaM |
| MKDRVFL | Derived Flag | Char | Record Qualifier | Perm | `(NY)`：`Y` 或空 | 标记派生记录，如计算出的均值/指数 |
| MKEVAL | Evaluator | Char | Record Qualifier | Perm | `(EVAL)`：`ADJUDICATION COMMITTEE`、`INDEPENDENT ASSESSOR`、`RADIOLOGIST` | 评价者角色；影像评分/主观分级必须填 |
| MKEVALID | Evaluator Identifier | Char | Variable Qualifier | Perm | `(MEDEVAL)`：`READER 1`、`READER 2` | 区分同一角色下的多个读片人；填了它必须同时有 `MKEVAL` |

> `MKLOBXFL` 是 **Exp**；`MKBLFL` 只作兼容。`MKEVAL`/`MKEVALID` 在影像评分场景几乎必填——IG 的 Sharp/Genant 示例就写了 `MKEVAL = INDEPENDENT ASSESSOR`、`MKEVALID = READER 1`。

### 3.5 时间类（Timing）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| VISITNUM | Visit Number | Num | Timing | Exp | 数值 | 访视编号，用于排序 |
| VISIT | Visit Name | Char | Timing | Perm | 方案定义，如 `WEEK 4`、`WEEK 12` | 访视名称 |
| VISITDY | Planned Study Day of Visit | Num | Timing | Perm | 整数 | 计划访视日，以 `RFSTDTC` 为基准 |
| TAETORD | Planned Order of Element within Arm | Num | Timing | Perm | 整数 | 评估所属元素在臂内的计划顺序 |
| EPOCH | Epoch | Char | Timing | Perm | `(EPOCH)` | 评估所属试验阶段 |
| MKDTC | Date/Time of Collection | Char | Timing | Exp | ISO 8601 | 评估/检查的实际日期时间 |
| MKDY | Study Day of Visit/Collection/Exam | Num | Timing | Perm | 整数，无 0 | 以 `RFSTDTC` 为基准的研究日 |
| MKTPT | Planned Time Point Name | Char | Timing | Perm | 自由文本 | 计划时点名称；同一次访视多次评估时区分 |
| MKTPTNUM | Planned Time Point Number | Num | Timing | Perm | 数值 | `MKTPT` 的数值版，用于排序 |
| MKELTM | Planned Elapsed Time from Time Point Ref | Char | Timing | Perm | ISO 8601 Duration | 相对参考时点的计划经过时长，不是时刻 |
| MKTPTREF | Time Point Reference | Char | Timing | Perm | 自由文本 | 上述参考点名称 |
| MKRFTDTC | Date/Time of Reference Time Point | Char | Timing | Perm | ISO 8601 | 参考点的实际日期时间 |

### 3.6 易混变量对照

| 容易混的一对 | 区别 |
|---|---|
| `MKTESTCD` vs `MKTEST` | 短名（≤8 字符）与全名（≤40 字符）；必须按 `(MUSCTSCD)`/`(MUSCTS)` 成对 |
| `MKLOC` vs `MKLAT` | 关节/部位 vs 左右侧；同一个 `MKLOC` 配 `RIGHT`/`LEFT` 才是完整定位 |
| `MKLOC` vs `MKCAT` | 具体关节（肩关节）vs 评估类别（肿胀/压痛关节评估）；不能互相替代 |
| `MKORRES` vs `MKSTRESC` vs `MKSTRESN` | 原始描述 → 标准化字符（如评分 `2`）→ 标准化数值（`2`）；`Y`/`N` 不填 `MKSTRESN` |
| `MKSTAT` vs `MKREASND` | 未评估状态 vs 原因；原因允许为空（方案未要求时），状态不能与结果并存 |
| `MKMETHOD` vs `MKEVAL` | 用什么方法（体检/X 线）vs 谁来评（独立评审/读片人） |
| `MKEVAL` vs `MKEVALID` | 角色 vs 具体读片人 |
| `MKLOBXFL` vs `MKBLFL` vs `MKDRVFL` | 暴露前最后一次 / 申办方基线 / 派生记录 |

---

## 4. 关键派生规则

1. **什么时候建记录**：每评估一个部位的一个体征/评分项，就建一条。68 关节压痛计数 = 68 条；再加肿胀计数 = 再加 68 条。**不是一次访视一条，也不是一个受试者一条。**
2. **`MKTESTCD`/`MKTEST` 取自 CT**：压痛指示用 `TNDRIND`/`Tenderness Indicator`，肿胀指示用 `SWLLIND`/`Swollen Indicator`，Sharp/Genant 关节间隙狭窄评分用 `SGJSNSCR`/`Sharp/Genant JSN Score`。不得自造 `TENDER`、`SWELLING`、`JSN`。
3. **`MKLOC` + `MKLAT` 定位**：`MKLOC` 必须写具体关节（`SHOULDER JOINT`、`INTERPHALANGEAL JOINT 1`），`MKLAT` 写 `RIGHT`/`LEFT`。IG 示例中同一关节左右各一条，靠 `MKLAT` 区分；若项目把左右合并评估（如“双膝”），用 `BILATERAL`，但要在 spec 中明确。
4. **`MKORRES` → `MKSTRESC`**：`Y`/`N` 直接标准化；文字评分（如 `MODERATE; 51-75% LOSS OF JOINT SPACE`）映射到数值字符（`2`），`MKSTRESN` 填同一数值。映射表（文字 → 分值）必须完整写进 define 的 Value-Level Metadata，不能只给部分映射。
5. **`MKSTRESN` 只给数值评分**：关节压痛/肿胀的 `Y`/`N`、影像评分的数值（`0`、`0.5`、`1`、`1.5`、`2`、`2.5`、`3`、`3.5`）中，只有后者填 `MKSTRESN`。`0` 是有效结果（`NORMAL`），不是缺失。
6. **`MKSTAT = NOT DONE` 的两种情形**：① 评估者漏查了该关节——`MKSTAT = NOT DONE`，`MKREASND` 可空；② 该关节不可评估（感染、严重水肿、融合、截肢/关节置换）——`MKSTAT = NOT DONE`，`MKREASND = JOINT NOT EVALUABLE`。IG 的示例把这两类都演示了。**未评估的关节必须建记录**，否则“漏查”会被误当成“阴性”。
7. **总分在 ADaM**：肿胀关节总数、压痛关节总数、Sharp 总分（TSS）都由逐关节记录汇总，**不在 MK 里建 `TOTAL` 记录**。IG 示例明确说这些总分是在 ADaM 派生的。
8. **`MKMETHOD` 区分体检与影像**：`PHYSICAL EXAMINATION` 的压痛/肿胀与 `X-RAY` 的关节间隙狭窄评分是两套不同评估，`MKMETHOD` 必须能区分；否则同一 `MKTESTCD`（若 CT 允许）+ 同一 `MKLOC` 会出现无法解释的重复。
9. **`MKEVAL`/`MKEVALID` 用于读片**：影像评分由独立评审完成时，`MKEVAL = INDEPENDENT ASSESSOR`；两位读片人各自评分时，`MKEVALID = READER 1`/`READER 2`。填 `MKEVALID` 必须同时填 `MKEVAL`。
10. **`MKLOBXFL` 的派生**：按 `USUBJID + MKTESTCD + MKLOC + MKLAT`（必要时加 `MKMETHOD`）分组，取 `MKDTC < RFXSTDTC` 且结果非缺失的最后一条标 `Y`；每个组合最多一个 `Y`。注意 68 关节场景下要按“关节 × 侧别 × 测试项”分组，不能只按测试项。
11. **`MKDTC`/`MKDY`**：`MKDTC` 是评估实际日期，不是数据录入日；`MKDY = MKDTC - RFSTDTC`，当天及之后 `+1`，之前不加，**无第 0 天**。
12. **肿瘤骨病灶不进 MK**：IG 明文禁止。骨转移病灶的识别在 TU、测量在 TR、缓解在 RS；MK 只放非肿瘤性的肌肉骨骼发现。
13. **单位统一**：握力统一到 `kg`，活动度统一到 `degrees`，长度统一到 `cm`；`MKORRESU` 保留采集单位，`MKSTRESU` 写标准单位。
14. **不要重复收集**：同一关节的“医生判断肿胀”在 MK，“受试者自评关节疼痛”在 QS；两者可以并存但不能合并成一条。

---

## 5. 与其他域的关系

- **与 [[QS_问卷]]（最常混）**：QS 是受试者自评（HAQ-DI、WOMAC、BASDAI、患者总体评分），MK 是医生/评估者的客观检查（关节压痛、肿胀、影像评分）。**同一个“关节”概念，主观感受在 QS、客观体征在 MK**。不要把“关节疼痛 VAS 评分”放进 MK。
- **与 [[FT_功能测试]]**：FT 是标准化任务表现（计时步行、9 孔 peg），MK 是部位体征/肌力/活动度。IG 在 MK 中把 strength/grip measurements 列为典型内容，所以**握力一般进 MK**；若某个握力测试是有 QRS CT 的独立功能测试组合的一部分，则按该测试规范进 FT。判断标准是“有没有独立的命名规则与 CT”，不是“测的是不是手”。
- **与 [[PE_体格检查]]**：PE 是一般性系统查体（外观、头颈、心肺、腹部、皮肤、四肢），MK 是肌肉骨骼专项的结构化评估。若 PE 里只写“关节无红肿”，通常留在 PE；若要逐关节计数，进 MK。两域不要重复记录同一发现。
- **与 [[RS_疾病反应与临床分类]]**：ACR20/50/70、DAS28 缓解/低疾病活动度、EULAR 应答等，是由 MK（关节计数）+ LB（CRP/ESR）+ QS（患者评分）综合得出的**分类/应答**，放 RS。MK 只提供原始关节数据。
- **与 [[LB_实验室检查]]**：RF、抗 CCP、CRP、ESR、尿酸、肌酸激酶都在 LB；MK 不含实验室指标。
- **与 [[TU_肿瘤识别]] / [[TR_肿瘤结果]]**：肿瘤骨病灶严禁进 MK（IG 明文），必须走肿瘤三域。这是肿瘤项目最容易被 P21/审阅者挑出的边界错误。
- **与 [[PR_操作与程序]]**：关节穿刺、关节置换、影像检查的操作过程在 PR；MK 只放评估结果。
- **与 [[MH_病史]] / [[AE_不良事件]]**：骨折、骨质疏松、关节炎诊断等事件/病史不进 MK；MK 记录的是“检查时看到的体征/评分”。
- **与 [[DM_人口学]]**：`USUBJID` 一致；`MKDY` 依赖 `RFSTDTC`，`MKLOBXFL` 依赖 `RFXSTDTC`。
- **与 [[SUPP_补充限定]]（SUPPMK）**：评估条件（如固定体位、辅助装置）、未列入 CT 的评分说明、读片备注放 SUPPMK，`RDOMAIN = MK`、`IDVAR = MKSEQ`。
- **与 [[RELREC_记录关系]]**：当同一次关节评估的多个记录需要与影像/操作记录做显式关联时使用；多数情况靠 `USUBJID + VISITNUM + MKDTC + MKLOC` 已能对齐。

---

## 6. 完整示例记录

下面演示一名受试者在第 4 周（`VISITNUM = 2`，`MKDTC = 2024-03-28`，`MKDY = 28`）做 68 关节压痛/肿胀评估的一个片段，以及第 12 周（`VISITNUM = 4`，`MKDTC = 2024-05-24`，`MKDY = 85`）的一张手部 X 线关节间隙狭窄评分。设 `RFSTDTC = 2024-03-01`。为便于阅读只列部分关节。

| USUBJID | MKSEQ | MKTESTCD | MKTEST | MKCAT | MKORRES | MKSTRESC | MKSTRESN | MKSTAT | MKREASND | MKLOC | MKLAT | MKMETHOD | MKEVAL | MKEVALID | VISITNUM | VISIT | MKDTC | MKDY |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| ABC-001-001 | 1 | TNDRIND | Tenderness Indicator | SWOLLEN/TENDER JOINT ASSESSMENT | Y | Y | | | | TEMPOROMANDIBULAR JOINT | RIGHT | PHYSICAL EXAMINATION | | | 2 | WEEK 4 | 2024-03-28 | 28 |
| ABC-001-001 | 2 | SWLLIND | Swollen Indicator | SWOLLEN/TENDER JOINT ASSESSMENT | N | N | | | | TEMPOROMANDIBULAR JOINT | RIGHT | PHYSICAL EXAMINATION | | | 2 | WEEK 4 | 2024-03-28 | 28 |
| ABC-001-001 | 3 | TNDRIND | Tenderness Indicator | SWOLLEN/TENDER JOINT ASSESSMENT | N | N | | | | TEMPOROMANDIBULAR JOINT | LEFT | PHYSICAL EXAMINATION | | | 2 | WEEK 4 | 2024-03-28 | 28 |
| ABC-001-001 | 4 | TNDRIND | Tenderness Indicator | SWOLLEN/TENDER JOINT ASSESSMENT | | | | NOT DONE | | ACROMIOCLAVICULAR JOINT | RIGHT | PHYSICAL EXAMINATION | | | 2 | WEEK 4 | 2024-03-28 | 28 |
| ABC-001-001 | 5 | TNDRIND | Tenderness Indicator | SWOLLEN/TENDER JOINT ASSESSMENT | | | | NOT DONE | JOINT NOT EVALUABLE | SHOULDER JOINT | RIGHT | PHYSICAL EXAMINATION | | | 2 | WEEK 4 | 2024-03-28 | 28 |
| ABC-001-001 | 6 | SGJSNSCR | Sharp/Genant JSN Score | | MODERATE; 51-75% LOSS OF JOINT SPACE | 2 | 2 | | | INTERPHALANGEAL JOINT 1 | RIGHT | X-RAY | INDEPENDENT ASSESSOR | READER 1 | 4 | WEEK 12 | 2024-05-24 | 85 |

**这个例子在演示什么**：

- 行 1–3：同一个关节（颞下颌关节）的压痛与肿胀、右侧与左侧分别成行。行 1 右颞下颌压痛 `Y`、行 2 同位置肿胀 `N`，说明“压痛阳性但肿胀阴性”是完全正常的数据形态——每个体征独立判断。
- 行 4：评估者漏查了右肩锁关节，`MKSTAT = NOT DONE`、`MKREASND` 空（方案未要求采集原因）。这一行必须存在，否则无法区分“漏查”和“阴性”。
- 行 5：右肩关节因不可评估（如严重水肿、融合、术后）而 `NOT DONE`，原因 `JOINT NOT EVALUABLE`。
- 行 6：第 12 周的 X 线评分，文字描述放在 `MKORRES`，`MKSTRESC`/`MKSTRESN` 都是 `2`；`MKMETHOD = X-RAY`、`MKEVAL = INDEPENDENT ASSESSOR`、`MKEVALID = READER 1`，与体检数据形成清晰对比。
- 所有行的 `MKLOC`/`MKLAT` 都完整：这是 MK 的“定位键”，缺了就不知道在说哪个关节。
- 注意没有“总分”行：压痛总分、肿胀总分应在 ADaM 由这些逐关节记录汇总。

---

## 7. 常见错误与 Pinnacle 21 常报问题

1. **把肿瘤骨病灶放进 MK**：IG 明文禁止。骨转移的识别/测量/缓解应在 [[TU_肿瘤识别]] / [[TR_肿瘤结果]] / [[RS_疾病反应与临床分类]]。
2. **建了一条“总分”记录**：`MKTESTCD = TOTAL` 或把“压痛关节数 12”写成一条。总分应在 ADaM 派生。
3. **`MKLOC` 为空或过粗**：Exp 变量缺失，或只写 `JOINT`、`KNEE` 而不写具体关节编号（`INTERPHALANGEAL JOINT 1`），导致无法定位。
4. **`MKLAT` 缺失**：同一关节左右两条记录无法区分，看起来像“重复记录”。
5. **`MKTESTCD` 自创**：用 `TENDER`、`SWELLING`、`JSN` 而不是 `TNDRIND`/`SWLLIND`/`SGJSNSCR`；或 `MKTEST` 与 `MKTESTCD` 不成对。
6. **`MKSTRESN` 填了 `Y`/`N`**：定性结果不该有数值；反之，评分 `2` 只填 `MKORRES` 不填 `MKSTRESN`，也属结果不完整。
7. **文字评分未映射**：`MKORRES = MODERATE; 51-75% LOSS OF JOINT SPACE` 而 `MKSTRESC` 空，或只映射了部分关节。映射表必须完整。
8. **`0` 被当成缺失**：影像评分 `NORMAL` 对应 `0`，被误删或留空。`0` 是有效结果。
9. **未评估的关节被整行删除**：漏查或不可评估时不建记录，导致“阴性”与“没查”混淆；也没有 `MKSTAT`/`MKREASND`。
10. **`MKSTAT = NOT DONE` 却有结果**：`MKORRES` 有值同时 `MKSTAT = NOT DONE`。
11. **`MKMETHOD` 为空**：体检的压痛/肿胀与 X 线评分混在一起，无法区分数据来源。
12. **`MKEVALID` 有值但 `MKEVAL` 空**：两者必须成对，`MKEVALID` 还必须在 `(MEDEVAL)` 中。
13. **`MKLOBXFL` 多个 `Y`**：68 关节场景下只按 `MKTESTCD` 分组，没按 `MKLOC + MKLAT` 分组，导致每个测试项出现几十个 `Y`。
14. **`MKDY` 算错或出现 0**：`MKDTC = RFSTDTC` 时应为 1；日期不完整时不应硬算。
15. **`MKDTC` 非 ISO 8601**：`2024/03/28`、`28-MAR-2024`，或把只有日期的记录补成 `T00:00`。
16. **与 QS 混用**：把受试者自评的关节疼痛 VAS 放进 MK，或把医生关节计数放进 QS。

---

## 8. v3.4 与 v3.3 差异（对照）

**v3.4 基线**：MK 在 SDTMIG v3.4（对应 SDTM v2.0）中仍是系统特异性 Findings 域，数据集 `mk.xpt`，结构为 one record per assessment per visit per subject，Key 为 `STUDYID, USUBJID, MKTESTCD, MKLOC, VISITNUM, MKTPTREF, MKTPTNUM`，共 **42 个变量**；`MKLOC` 仍为 Exp，肿瘤骨病灶仍明确排除在外。

| 变化 | v3.3 | v3.4 | 影响 |
|---|---|---|---|
| 变量集 | 42 个 | 42 个（延续） | v3.4 延续 3.3 的变量集 |
| 结构/Key | one record per assessment per visit per subject | 同左 | 无结构变化 |
| 形态学承接 | MO 可承载部分肌肉骨骼形态学结果 | MO 退役，形态学结果归 MK 等身体系统域 | v3.4 中 MK 承接更多形态学结果，复用现有 `MKTESTCD`/`MKLOC` 映射 |
| CT/版本 | `SDTMIGVER = 3.3`、`SDTMVER = 1.7` | `SDTMIGVER = 3.4`、`SDTMVER = 2.0` | define 版本声明与 CT 包需同步升级 |

**从 3.3 升级到 3.4 的动作**：更新 define 版本声明为 3.4/2.0；复核 `(MUSCTSCD)`/`(MUSCTS)`、`(LOC)`、`(METHOD)` 等 CT 版本；把原 MO 中的肌肉骨骼形态学结果按 `MKTESTCD` + `MKLOC` + `MKLAT` 迁入 MK，不再提交 MO；回归校验 `MKLOC` 非空、`MKSEQ` 唯一。

---

## 相关笔记

- [[00_SDTM教程总索引]]
- [[03_域的分类与数据集结构]]
- [[04_变量角色与Core属性]]
- [[05_变量命名与派生规则]]
- [[06_日期时间与ISO8601]]
- [[07_受控术语与编码]]
- [[PE_体格检查]]
- [[FT_功能测试]]
- [[QS_问卷]]
- [[RS_疾病反应与临床分类]]
- [[TU_肿瘤识别]]
- [[TR_肿瘤结果]]
- [[LB_实验室检查]]
- [[PR_操作与程序]]
- [[MH_病史]]
- [[SUPP_补充限定]]
- [[RELREC_记录关系]]
- [[09_DefineXML与Pinnacle21]]
- [[10_版本差异_v3.3与v3.4]]
