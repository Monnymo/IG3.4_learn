---
title: FT 功能测试（Functional Tests）
tags:
  - SDTM
  - SDTMIG34
  - 发现类
  - FT
category: 发现类域
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
related:
  - "[[00_SDTM教程总索引]]"
  - "[[QS_问卷]]"
  - "[[PE_体格检查]]"
  - "[[MK_肌肉骨骼系统发现]]"
  - "[[SUPP_补充限定]]"
created: 2026-12-06
---

# FT 功能测试（Functional Tests）

> 一句话：FT 装的是“**让受试者当场做一套标准化任务，然后量他做得怎么样**”——走 25 英尺要几秒、9 孔 peg 插得多快、认知测试答对几题。它测的是**客观表现**，不是“你觉得自己走路有没有困难”这种主观问卷（那在 [[QS_问卷]]）。
>
> 读者定位：零基础。读完能看懂 FT 的 spec、能分清 `FTCAT` 与 `FTTESTCD`、会用 `FTREPNUM` 记录重复试验、知道测试条件为什么放 SUPPFT。
> 版本：SDTMIG v3.4（对应 SDTM v2.0）；与 v3.3 的差异见第 8 节。

分类：发现类域 ｜ 总索引：[[00_SDTM教程总索引]] ｜ 相关：[[QS_问卷]]、[[PE_体格检查]]、[[MK_肌肉骨骼系统发现]]、[[SUPP_补充限定]]、[[NV_神经系统发现]]

---

## 1. 用途与适用场景

FT 是 **Findings（发现类）** 域。IG 的定义非常明确：包含**有名称的、独立的、基于任务的评估**（named, stand-alone, task-based evaluations），用于评价**活动能力（mobility）、灵活性/精细操作（dexterity）或认知能力（cognitive ability）**。

IG 的 Assumption 进一步划清了边界：功能测试**不是**对受试者“平时做某件事做得怎么样”的主观评价，而是**在某个具体场合下，受试者完成任务表现的客观测量**。功能测试有书面的实施与分析方法，要求受试者执行特定活动，由评价者记录结果；多数情况下是**直接的定量测量**。原文举的例子包括 Timed 25-Foot Walk（计时 25 英尺步行）、9-Hole Peg Test（9 孔 peg 测试）、Hauser Ambulation Index（Hauser 步行指数）。

一条 FT 记录要回答：

1. **做的是哪套测试**：`FTCAT`（测试/量表名称，**Req**）；
2. **其中的哪个条目**：`FTTESTCD`/`FTTEST`；
3. **结果多少**：`FTORRES`/`FTORRESU` → `FTSTRESC`/`FTSTRESN`/`FTSTRESU`；
4. **第几次做**：`FTREPNUM`（同一任务重复多次时）；
5. **什么时候、在什么条件下做**：`FTDTC`/`FTDY`/`VISITNUM`，测试条件与影响因素在 SUPPFT。

**什么时候用 FT**：

- 计时步行类：Timed 25-Foot Walk、10 米步行、Timed Up and Go。
- 手部精细操作类：9-Hole Peg Test、Purdue Pegboard。
- 综合活动能力/失能评分：Hauser Ambulation Index、EDSS 中的功能系统评分（按项目约定）。
- 认知任务类：符号数字模态测验（SDMT）、PASAT 等**由受试者当场完成任务并计分**的测评。
- 同一任务重复多次（如步行测 2 次取最快/平均），用 `FTREPNUM` 区分。
- 使用辅助器具（拐杖、助行器）条件下的测试——条件本身放 SUPPFT。

**什么时候不用 FT**：

| 数据 | 应该去 | 原因 |
|---|---|---|
| “过去一周走路是否困难”这类受试者自评 | [[QS_问卷]] | 主观问卷，不是当场任务表现 |
| 医生查体时的肌力分级、反射、病理征 | [[NV_神经系统发现]] / [[PE_体格检查]] | 体格检查/神经系统检查，不是标准化任务 |
| 握力计测得的握力、关节活动度 | [[MK_肌肉骨骼系统发现]] | IG 在 MK 中明确把 strength/grip measurements 列为 MK 的典型内容 |
| 实验室指标（如肌酸激酶） | [[LB_实验室检查]] | 样本分析 |
| 6 分钟步行试验中的血压、心率 | [[VS_生命体征]] | 生命体征测量 |
| 步行试验中的血氧饱和度 | 项目约定（常见 VS 的 `SPO2` 或 LB 血气） | 不是任务本身的成绩 |
| 量表总分、Z 评分、较基线变化 | ADaM | 派生分析量 |

> **零基础提示：`FTCAT` 和 `FTTESTCD` 到底谁是谁？**
> 第一次看 FT 的人最容易把这两个搞反。记住一句话：**`FTCAT` 是“这套测试叫什么”，`FTTESTCD` 是“这套测试里的哪一项”**。
> 以 25 英尺步行为例：`FTCAT = 25 FOOT WALK`（这是整套测试的名字），`FTTESTCD = W250101`、`FTTEST = W2501-25 Foot Walk Time`（这是其中的“步行时间”条目）。同一套测试里的条目可以有很多个，例如“用时”“是否用了辅助器具”“是否超过两次尝试”。IG 明确说：**`FTTESTCD`/`FTTEST` 的取值在 `FTCAT` 内唯一**，不同 `FTCAT` 下可以出现同名条目。
> 也正因如此，`FTCAT` 是 **Req**——没有它，你只知道“测了时间”，不知道是哪套测试的时间。

---

## 2. 数据集结构

| 项目 | 内容 |
|---|---|
| 所属类别 | Findings（发现类） |
| 数据集文件 | `ft.xpt` |
| 数据集 Label | Functional Tests |
| 结构（one record per …） | **One record per Functional Test finding per time point per visit per subject**（每个受试者、每次访视、每个时点、每个功能测试条目一行） |
| Key 变量 | `STUDYID, USUBJID, FTCAT, FTTESTCD, VISITNUM, FTTPTREF, FTTPTNUM` |
| 是否有 `--SEQ` | **有**，`FTSEQ` 为 Req，受试者内唯一 |
| 典型记录量级 | 受试者数 × 访视数 × 条目数。一套 9-Hole Peg Test（双手 × 2 次）就是 4 条；一个认知 battery 可能 10～30 条；一项 300 人的研究通常几千到几万行 |
| 排序 | 通常按 `USUBJID`、`FTCAT`、`FTTESTCD`、`VISITNUM`、`FTREPNUM`、`FTSEQ` 排序 |
| 变量前缀 | `FT` |
| 数据集版本声明 | `SDTMIGVER = 3.4`、`SDTMVER = 2.0`（define 中声明） |

**关于“per time point”**：FT 的一次访视里经常有多个时点（如给药前、给药后 2 小时做认知测试），用 `FTTPT`/`FTTPTNUM` 区分；同一时点内同一任务重复多次，用 `FTREPNUM` 区分。这两个维度不要混：**时点是“什么时候做”，重复号是“同一时点做第几遍”**。

**一句话判断**：这条数据是“**受试者当场完成某个标准化任务得到的一个成绩**”，进 FT；是“受试者自己报告的感受”，进 QS；是“医生查体发现”，进 PE/NV/MK。

---

## 3. 变量逐个说明

按 v3.4 规范表顺序，共 **38 个变量**：标识 7 个、主题与分组 4 个、结果与限定 11 个、标志与重复 4 个、时间 12 个。**全部列出，`Perm` 变量一个不省。**

### 3.1 标识类（Identifier）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| STUDYID | Study Identifier | Char | Identifier | Req | 研究编号，如 `ABC-001` | 全研究统一 |
| DOMAIN | Domain Abbreviation | Char | Identifier | Req | 固定值 `FT` | 每行都填 `FT` |
| USUBJID | Unique Subject Identifier | Char | Identifier | Req | 全研究唯一 | 必须与 [[DM_人口学]] 一致 |
| FTSEQ | Sequence Number | Num | Identifier | Req | 任意有效数字 | 受试者内唯一，保证唯一性与排序 |
| FTGRPID | Group ID | Char | Identifier | Perm | 自由文本 | 把一个受试者内一组相关记录串起来，如同一套测试的全部条目、同一次重复试验 |
| FTREFID | Reference ID | Char | Identifier | Perm | 自由文本 | 内部或外部引用号，如测试记录表编号、设备记录号 |
| FTSPID | Sponsor-Defined Identifier | Char | Identifier | Perm | 自由文本 | 申办方自定义编号，常放 CRF 预印行号/测试页行号 |

### 3.2 主题与分组（Topic / Synonym / Grouping Qualifier）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| FTTESTCD | Short Name of Test | Char | Topic | Req | QRS 测试 CT（按各测试/量表独立发布，无固定单表）；原文举例 `W250101`、`W25F0102` | 条目短名；≤8 字符，只能字母/数字/下划线，不能以数字开头 |
| FTTEST | Name of Test | Char | Synonym Qualifier | Req | QRS 测试 CT（按各测试/量表独立发布）；原文举例 `W2501-25 Foot Walk Time`、`W25F-More Than Two Attempts` | 条目全名，≤40 字符，与 `FTTESTCD` 成对 |
| FTCAT | Category | Char | Grouping Qualifier | Req | `C115304（FTCAT）`，如 `25 FOOT WALK` | **这套功能测试的名称**；`FTTESTCD`/`FTTEST` 在 `FTCAT` 内唯一。Req，不能空 |
| FTSCAT | Subcategory | Char | Grouping Qualifier | Perm | 自由文本/项目 CT | `FTCAT` 的进一步细分，如按“上肢/下肢”“计时/计数”再分类 |

> `FTCAT` 是 **Req**，这是 FT 与 QS 很不一样的一点：QS 的 `QSCAT` 是 Perm，而 FT 要求你必须说清“这是哪套测试”。命名规则（FTCAT、FTTEST、FTTESTCD 怎么起）由 CDISC QRS 团队发布，CT 也按各测试分别维护，不是一张大表。

### 3.3 结果与限定（Record Qualifier / Variable Qualifier）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| FTPOS | Position of Subject During Observation | Char | Record Qualifier | Perm | `(POSITION)`：`SUPINE`、`STANDING`、`SITTING` | 测试时受试者的体位；平衡/步态测试尤其需要 |
| FTORRES | Result or Finding in Original Units | Char | Result Qualifier | Exp | 自由文本/数值，如 `5.2`、`Y`、`N` | 按原样记录的结果；单位随 `FTORRESU` |
| FTORRESU | Original Units | Char | Variable Qualifier | Perm | `(UNIT)`：`sec`、`m`、`count` 等 | `FTORRES` 的采集单位。**是 Perm**（定性结果可空），这与 VS 的 `VSORRESU`（Exp）不同 |
| FTSTRESC | Result or Finding in Standard Format | Char | Result Qualifier | Exp | 标准化后的字符结果 | `FTORRES` 的标准化版本（统一单位、统一写法） |
| FTSTRESN | Numeric Result/Finding in Standard Units | Num | Result Qualifier | Perm | 数值 | `FTSTRESC` 的数值版；**Perm**，定性条目不需要 |
| FTSTRESU | Standard Units | Char | Variable Qualifier | Perm | `(UNIT)`：`sec`、`m`、`count` | 标准单位；只在数值结果有意义时填 |
| FTSTAT | Completion Status | Char | Record Qualifier | Perm | `(ND)`：`NOT DONE` 或空 | 表示“未做”或“尝试了但没产生结果”。IG 的措辞是“should be null or `NOT DONE`” |
| FTREASND | Reason Not Done | Char | Record Qualifier | Perm | 自由文本，如 `SUBJECT REFUSED`、`UNABLE TO PERFORM` | 未做/未产生结果的原因，与 `FTSTAT = NOT DONE` 配套 |
| FTXFN | External File Path | Char | Record Qualifier | Perm | 文件路径 | 指向外部文件（如测试原始记录、视频、扫描件） |
| FTNAM | Vendor Name | Char | Record Qualifier | Perm | 自由文本 | 提供测试结果的供应商/实验室/评分中心名称 |
| FTMETHOD | Method of Test or Examination | Char | Record Qualifier | Perm | `C158113（FTMETHOD）` | 测试方法；如电子化 vs 纸笔、器械型号对应的标准方法 |

> FT 的结果“四件套”比 VS 宽松：`FTORRES` 和 `FTSTRESC` 是 **Exp**，`FTORRESU`/`FTSTRESN`/`FTSTRESU` 是 **Perm**。原因是功能测试里大量条目是**定性/计数/是否**（如“是否用了辅助器具”“是否超过两次尝试”），不必然有数值和单位。但只要有数值结果，`FTSTRESN`/`FTSTRESU` 就应该填。

### 3.4 标志与重复（Record Qualifier）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| FTLOBXFL | Last Observation Before Exposure Flag | Char | Record Qualifier | Exp | `(NY)`：`Y` 或空 | 首次暴露（`RFXSTDTC`）之前**最后一条非缺失**记录标 `Y`；程序派生。**是 Exp** |
| FTBLFL | Baseline Flag | Char | Record Qualifier | Perm | `(NY)`：`Y` 或空 | 申办方定义的基线（可与 `FTLOBXFL` 不同）；仅为向后兼容，权威基线在 ADaM |
| FTDRVFL | Derived Flag | Char | Record Qualifier | Perm | `(NY)`：`Y` 或空 | 标记派生记录（如多次试验的平均、计算出的基线） |
| FTREPNUM | Repetition Number | Num | Record Qualifier | Perm | 整数，1、2、3… | 同一任务在一段时间内重复的次数。IG 明确：与第一次试验相关的记录填 `1`，第二次填 `2`，依此类推 |

> `FTREPNUM` 是 FT 最具本域特色的变量。步行测 3 次、peg 测试每只手测 2 次，都靠它区分。**不要**用 `FTSEQ` 代替 `FTREPNUM`：`FTSEQ` 只是行号，`FTREPNUM` 才是业务上的“第几次试验”，分析时要按它取最快值/均值。

### 3.5 时间类（Timing）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| VISITNUM | Visit Number | Num | Timing | Exp | 数值 | 访视编号，用于排序 |
| VISIT | Visit Name | Char | Timing | Perm | 方案定义，如 `BASELINE`、`WEEK 24` | 访视名称 |
| VISITDY | Planned Study Day of Visit | Num | Timing | Perm | 整数 | 计划访视日，以 `RFSTDTC` 为基准 |
| TAETORD | Planned Order of Element within Arm | Num | Timing | Perm | 整数 | 该评估所属元素在臂内的计划顺序 |
| EPOCH | Epoch | Char | Timing | Perm | `(EPOCH)` | 评估所属试验阶段 |
| FTDTC | Date/Time of Test | Char | Timing | Exp | ISO 8601 | 功能测试的实际日期时间 |
| FTDY | Study Day of Test | Num | Timing | Perm | 整数，无 0 | 以 `RFSTDTC` 为基准的研究日 |
| FTTPT | Planned Time Point Name | Char | Timing | Perm | 自由文本，如 `PRE-DOSE`、`2 HOURS POST` | 计划时点名称；同一访视多次测试时区分 |
| FTTPTNUM | Planned Time Point Number | Num | Timing | Perm | 数值 | `FTTPT` 的数值版，用于排序 |
| FTELTM | Planned Elapsed Time from Time Point Ref | Char | Timing | Perm | ISO 8601 Duration，如 `PT2H` | 相对参考时点的计划经过时长，不是时刻 |
| FTTPTREF | Time Point Reference | Char | Timing | Perm | 自由文本，如 `PREVIOUS DOSE` | `FTELTM`/`FTTPTNUM`/`FTTPT` 所指的固定参考点 |
| FTRFTDTC | Date/Time of Reference Time Point | Char | Timing | Perm | ISO 8601 | 上述参考点的实际日期时间 |

### 3.6 易混变量对照

| 容易混的一对 | 区别 |
|---|---|
| `FTCAT` vs `FTTESTCD` | `FTCAT` 是整套测试名（Req），`FTTESTCD` 是其中的条目；前者不能空，后者在 `FTCAT` 内唯一 |
| `FTTESTCD` vs `FTTEST` | 短名（≤8 字符，当列名/筛选条件）与全名（≤40 字符）；必须按同一套 QRS CT 成对 |
| `FTORRES` vs `FTSTRESC` vs `FTSTRESN` | 原始值 → 标准化字符值 → 标准化数值；`FTSTRESN` 只在数值型条目上填 |
| `FTORRESU` vs `FTSTRESU` | 采集单位 vs 标准单位；FT 里两者都是 Perm，但不等于可以随意留空 |
| `FTSTAT` vs `FTREASND` | “未做”状态与原因；只有 `NOT DONE` 时才写原因 |
| `FTREPNUM` vs `FTSEQ` | 第几次试验 vs 行号；分析取“最快一次”必须用 `FTREPNUM` |
| `FTTPT` vs `FTREPNUM` | 什么时候做（时点）vs 同一时点做第几遍（重复号） |
| `FTLOBXFL` vs `FTBLFL` vs `FTDRVFL` | 暴露前最后一次 / 申办方基线 / 派生记录 |

---

## 4. 关键派生规则

1. **什么时候建记录**：受试者完成一个功能测试条目、产生一个结果，就建一条。一套 9-Hole Peg Test 测双手各 2 次，就是 4 条（左手第 1 次、左手第 2 次、右手第 1 次、右手第 2 次）。
2. **`FTCAT` 必须先定**：按方案/CRF 的测试名称映射到 `(FTCAT)`（如 `25 FOOT WALK`）。同一套测试在整个研究里只能有一个 `FTCAT` 写法，不能在 A 中心写 `25 FOOT WALK`、B 中心写 `25-FOOT WALK`。
3. **`FTTESTCD`/`FTTEST` 取 QRS CT**：CDISC 为 FT 发布的 CT 是**按测试/量表分别维护**的 codelist，不是一张总表。选码前先确认该测试是否有 QRS supplement 与 CT；没有 CT 的自建测试，按 QRS 命名规则自定义并在 define 中说明（属项目做法，不是 IG 规定）。
4. **`FTORRES` → `FTSTRESC`**：保留原始值与原始单位，再统一到标准单位和标准写法。计时类统一到 `sec`（或项目规定的标准单位），距离类统一到 `m`，计数类统一到 `count`。换算规则写进 define 的 Value-Level Metadata。
5. **数值与非数值分开**：数值型结果填 `FTSTRESN`；定性结果（`Y`/`N`、`NORMAL`/`ABNORMAL`）只填 `FTSTRESC`，`FTSTRESN` 留空。
6. **`FTSTAT = NOT DONE`**：结果变量留空，`FTSTAT` 填 `NOT DONE`，`FTREASND` 说明原因（`SUBJECT REFUSED`、`UNABLE TO PERFORM`、`ASSISTIVE DEVICE NOT AVAILABLE`）。IG 特别说明，FT 的 `NOT DONE` 也覆盖“**尝试了但没产生结果**”的情况。
7. **`FTREPNUM` 的编号**：同一任务第一次试验填 `1`、第二次填 `2`。IG 明确要求从 1 开始连续编号，不能 0 起、不能跳号。不同任务各自从 1 开始（左手与右手的第 1 次都是 1，靠 `FTTESTCD` 区分——所以左右手应有各自的条目编码，而不是共用一条再靠别的列区分）。
8. **`FTLOBXFL` 的派生**：按 `USUBJID + FTCAT + FTTESTCD`（必要时加 `FTREPNUM`/`FTPOS`）分组，取 `FTDTC < RFXSTDTC` 且结果非缺失的最后一条标 `Y`；`RFXSTDTC` 为空时不标。每个测试条目最多一个 `Y`。
9. **`FTDTC`/`FTDY`**：`FTDTC` 用 ISO 8601，只有日期就写日期；`FTDY = FTDTC - RFSTDTC`，当天及之后 `+1`，之前不加，**无第 0 天**。
10. **测试条件进 SUPPFT**：辅助器具（拐杖、助行器、矫形器）、是否有人协助、环境影响等“测试条件（testing conditions）”与“受影响的情况（Circumstance Affected）”，IG 要求放 SUPPFT，而不是在 FT 里加列。`RDOMAIN = FT`、`IDVAR = FTSEQ`。
11. **派生记录标 `FTDRVFL`**：多次试验的均值/最快值、计算出的基线等派生记录，`FTDRVFL = Y`，`FTORRES` 可为空。但要注意：**量表总分通常应在 ADaM 派生**，除非方案明确要求提交到 SDTM。
12. **不要重复收集**：同一结果不要既放 FT 又放 QS。受试者自评的“走路困难程度”在 QS，实际步行时间在 FT，两者可以并存但语义不同，`FTTEST` 里不要出现“self-reported”之类字样。

---

## 5. 与其他域的关系

- **与 [[QS_问卷]]（最需要划清边界）**：QS 是**受试者报告/问卷**（“过去 7 天你走路有多困难”），FT 是**当场任务表现**（“走 25 英尺用了 5.2 秒”）。同一个概念（如步行能力）可能两边都有，但一个是主观感受、一个是客观成绩，不能合并成一条记录。IG 的定义把这条线画得很清楚：FT 是 objective measurement of the performance of the task。
- **与 [[PE_体格检查]]**：PE 是医生按系统做的查体（外观、心肺、腹部、四肢），记录的是“发现”；FT 是让受试者执行标准化任务并测量成绩。查体里的“步态正常”是 PE 的描述，25 英尺步行时间是 FT 的成绩。
- **与 [[MK_肌肉骨骼系统发现]]**：MK 的 Assumption 明确把 strength/grip measurements（力量/握力测量）列为 MK 的典型内容；如果项目把握力作为独立的肌肉骨骼评估，进 MK。若握力是某个**有 QRS CT 的标准化功能测试组合**的一部分（如某些神经肌肉疾病量表），则按该测试的 QRS 规范进 FT。判断标准不是“测的是不是手”，而是“这是不是一个有命名规则和 CT 的独立功能测试”。
- **与 [[NV_神经系统发现]]**：神经系统查体（颅神经、反射、肌张力、病理征）进 NV；认知任务的成绩（如 SDMT 正确数）进 FT。两者可能同属神经科评估，但一个是查体、一个是任务表现。
- **与 [[DM_人口学]]**：`USUBJID` 一致；`FTDY` 依赖 DM 的 `RFSTDTC`，`FTLOBXFL` 依赖 `RFXSTDTC`。
- **与 [[SV_受试者访视]]**：`VISITNUM`/`VISIT` 应能在 SV 找到；`FTDTC` 是测试实际日期。
- **与 [[LB_实验室检查]]**：功能测试本身不产生实验室值；若同时采血测生物标志物，各自独立成域，可在 ADaM 关联。
- **与 [[SUPP_补充限定]]（SUPPFT）**：辅助器具、测试条件、受影响情况、评分备注等非标信息放这里；IG 明确把 testing conditions 与 Circumstance Affected 指到 SUPPFT。
- **与 [[FA_发现类About总论]]**：若要对某次功能测试做“是否达到某阈值”的发现类 About，用 FA 关联到 FT 记录，不在 FT 里加结论列。
- **与 [[RELREC_记录关系]]**：当同一次测试的成绩被拆到 FT 与器械/影像域，或需要声明“这套测试的多个条目同属一次评估”时可用 RELREC；但多数情况 `FTGRPID`/`FTCAT` 已够用。

---

## 6. 完整示例记录

下面演示一名受试者在基线（`VISITNUM = 1`，`FTDTC = 2024-02-28`，`FTDY = -2`）完成 25 英尺步行的两次计时与一个“是否超过两次尝试”的条目，以及第 24 周（`2024-08-16`，`FTDY = 169`）的复测。设 `RFSTDTC = 2024-03-01`。测试条目编码沿用原文举例（`W250101`、`W25F0102`），`FTCAT` 统一为 `25 FOOT WALK`。

| USUBJID | FTSEQ | FTCAT | FTTESTCD | FTTEST | FTORRES | FTORRESU | FTSTRESC | FTSTRESN | FTSTRESU | FTSTAT | FTREASND | FTREPNUM | FTLOBXFL | VISITNUM | VISIT | FTDTC | FTDY |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| ABC-001-001 | 1 | 25 FOOT WALK | W250101 | W2501-25 Foot Walk Time | 5.2 | sec | 5.2 | 5.2 | sec | | | 1 | Y | 1 | BASELINE | 2024-02-28 | -2 |
| ABC-001-001 | 2 | 25 FOOT WALK | W250101 | W2501-25 Foot Walk Time | 5.0 | sec | 5.0 | 5.0 | sec | | | 2 | Y | 1 | BASELINE | 2024-02-28 | -2 |
| ABC-001-001 | 3 | 25 FOOT WALK | W25F0102 | W25F-More Than Two Attempts | N | | N | | | | | | Y | 1 | BASELINE | 2024-02-28 | -2 |
| ABC-001-001 | 4 | 25 FOOT WALK | W250101 | W2501-25 Foot Walk Time | 4.8 | sec | 4.8 | 4.8 | sec | | | 1 | | 5 | WEEK 24 | 2024-08-16 | 169 |
| ABC-001-001 | 5 | 25 FOOT WALK | W250101 | W2501-25 Foot Walk Time | | | | | | NOT DONE | SUBJECT REFUSED | 2 | | 5 | WEEK 24 | 2024-08-16 | 169 |
| ABC-001-001 | 6 | 25 FOOT WALK | W25F0102 | W25F-More Than Two Attempts | Y | | Y | | | | | | | 5 | WEEK 24 | 2024-08-16 | 169 |

**这个例子在演示什么**：

- 行 1–2：同一访视、同一测试条目重复两次，靠 `FTREPNUM = 1/2` 区分；`FTORRES` 与 `FTSTRESC` 相同（本来就以秒采集、以秒标准化），但两列都填，保持结构完整。
- 行 3：“是否超过两次尝试”是定性条目，`FTORRES`/`FTSTRESC` 为 `N`，`FTSTRESN`/`FTSTRESU` 留空——演示 Perm 变量的正确用法。
- 行 4：第 24 周复测一次，`FTREPNUM = 1` 重新从 1 开始；`FTLOBXFL` 为空，因为已在暴露之后。
- 行 5：第 24 周第二次测试受试者拒绝，`FTSTAT = NOT DONE` + `FTREASND = SUBJECT REFUSED`，结果全空；这一行保留，才能说明“第 2 次没做成”而不是“没安排第 2 次”。
- 行 6：第 24 周该受试者需要超过两次尝试，`FTORRES = Y`，与行 3 的 `N` 形成前后对比。
- 基线三行的 `FTLOBXFL = Y`：因为 `2024-02-28 < RFXSTDTC = 2024-03-01`，且是该条目暴露前最后的非缺失值。

---

## 7. 常见错误与 Pinnacle 21 常报问题

1. **`FTCAT` 为空**：`FTCAT` 是 Req，缺失会让审阅者无法判断这是哪套测试；P21 常见提示大意是“缺少必需变量值”。
2. **`FTCAT` 写法不统一**：同一套测试在不同受试者/中心写成 `25 FOOT WALK`、`25-FOOT WALK`、`25FT WALK`，导致看起来是多套测试。应先定映射表，再统一入库。
3. **把 `FTCAT` 当条目用**：`FTCAT = 5.2` 或把结果写进 `FTCAT`。`FTCAT` 只装测试名称，结果在 `FTORRES`。
4. **`FTTESTCD` 自创且超长/含非法字符**：超过 8 字符、以数字开头、含空格或连字符（如 `25FT-WALK`）。允许的字符只有字母、数字、下划线。
5. **`FTTESTCD` 与 `FTTEST` 不成对**：短名用了某套 CT，全名却写成另一套测试的名称；或两者在 `FTCAT` 内不唯一。
6. **重复试验没用 `FTREPNUM`**：同一 `FTTESTCD` 在同一访视出现多行，`FTREPNUM` 全空，无法区分第几次，也无法取最快值。P21 常见提示大意是“同一键值记录重复”。
7. **`FTREPNUM` 从 0 开始或跳号**：IG 要求第一次为 1、第二次为 2，连续编号。
8. **`FTSTAT = NOT DONE` 却有结果**：`FTORRES` 有值同时 `FTSTAT = NOT DONE`；或 `NOT DONE` 没有 `FTREASND`。
9. **未做的记录被删除**：受试者拒绝测试就整行不建，导致“拒绝”与“未安排”无法区分。
10. **把总分写进 FT**：量表总分/均值直接写成一条 `FTTESTCD = TOTAL` 的记录，而未在方案/define 中定义。总分通常应在 ADaM 派生；确需提交时必须有明确的 CT 或项目定义。
11. **测试条件硬加列**：在 FT 里自建“辅助器具”列。IG 要求测试条件放 SUPPFT。
12. **`FTLOBXFL` 多个 `Y`**：同一受试者同一 `FTCAT + FTTESTCD` 出现两个 `Y`（常因没按 `FTREPNUM` 区分）。
13. **`FTDY` 算错或出现 0**：`FTDTC = RFSTDTC` 时应为 1；日期不完整时不应硬算。
14. **`FTDTC` 非 ISO 8601**：`2024/02/28`、`28-FEB-2024`，或把只有日期的记录补成 `T00:00`。
15. **与 QS 混用**：把受试者自评的问卷条目放进 FT，或把客观计时成绩放进 QS，破坏了两个域的语义边界。

---

## 8. v3.4 与 v3.3 差异（对照）

**v3.4 基线**：FT 在 SDTMIG v3.4（对应 SDTM v2.0）中仍是 Findings 域，数据集 `ft.xpt`，结构为 one record per Functional Test finding per time point per visit per subject，Key 为 `STUDYID, USUBJID, FTCAT, FTTESTCD, VISITNUM, FTTPTREF, FTTPTNUM`，共 **38 个变量**；`FTCAT` 仍为 Req，`FTREPNUM` 仍是重复试验的标准表达。

| 变化 | v3.3 | v3.4 | 影响 |
|---|---|---|---|
| 变量集 | 39 个（含 `FTEVAL`） | 38 个（**无 `FTEVAL`**） | 必须删除 `FTEVAL` 列及正文引用 |
| 结构/Key | one record per Functional Test finding per time point per visit per subject | 同左 | 无结构变化 |
| 角色/Core | `FTLOBXFL` Exp；`FTREPNUM` Perm | 同左 | 无需调整 |
| CT | `FTCAT` 用旧版 codelist | `FTCAT` 用 C115304；`FTMETHOD` 用 C158113 | define 需更新 CT 声明 |
| 版本声明 | `SDTMIGVER = 3.3`、`SDTMVER = 1.7` | `SDTMIGVER = 3.4`、`SDTMVER = 2.0` | define 头必须改 |

**从 3.3 升级到 3.4 的动作**：从 spec 与数据集中删除 `FTEVAL`（评价者信息确有需要时改用 SUPPFT）；把变量数改为 38；复核 `(FTCAT)`、`(FTMETHOD)` 与 QRS 测试 CT 版本；更新 define 版本声明后重跑 P21，重点检查 `FTCAT` 非空、`FTREPNUM` 连续编号、`FTDTC` 为 ISO 8601。

---

## 相关笔记

- [[00_SDTM教程总索引]]
- [[03_域的分类与数据集结构]]
- [[04_变量角色与Core属性]]
- [[05_变量命名与派生规则]]
- [[06_日期时间与ISO8601]]
- [[07_受控术语与编码]]
- [[QS_问卷]]
- [[PE_体格检查]]
- [[MK_肌肉骨骼系统发现]]
- [[NV_神经系统发现]]
- [[DM_人口学]]
- [[SV_受试者访视]]
- [[LB_实验室检查]]
- [[FA_发现类About总论]]
- [[SUPP_补充限定]]
- [[RELREC_记录关系]]
- [[09_DefineXML与Pinnacle21]]
- [[10_版本差异_v3.3与v3.4]]
