---
title: HO 医疗接触（Healthcare Encounters）
tags:
  - SDTM
  - SDTMIG34
  - 事件类
  - HO
category: 事件类域
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
related:
  - "[[00_SDTM教程总索引]]"
  - "[[AE_不良事件]]"
  - "[[DS_处置]]"
  - "[[PR_操作与程序]]"
  - "[[SUPP_补充限定]]"
  - "[[RELREC_记录关系]]"
created: 2026-12-06
---

# HO 医疗接触（Healthcare Encounters）

> 一句话：HO 记录受试者“接触医疗系统”这件事本身——住院、住护理院、康复机构、门诊手术、急诊等，一次接触一行；它不记录接触的原因（原因在 AE/MH 等域），也不记录治疗过程（过程在 PR/CM 等域）。
>
> 读者定位：零基础。读完能判断一次住院该不该进 HO、`HOTERM` 该写“地点”还是“原因”、入院/出院日期怎么填、原因和机构名放哪里。

分类：事件类域 ｜ 总索引：[[00_SDTM教程总索引]] ｜ 相关：[[AE_不良事件]]、[[DS_处置]]、[[PR_操作与程序]]、[[SUPP_补充限定]]、[[RELREC_记录关系]]

---

## 1. 用途与适用场景

HO（Healthcare Encounters，医疗接触）是 Events 类中记录“住院和门诊医疗接触”的域。它回答：

- 受试者接触了什么类型的医疗机构/场所（`HOTERM`）；
- 什么时候入院/开始、什么时候出院/结束（`HOSTDTC`、`HOENDTC`）；
- 这次接触属于初次住院、再次住院还是随访期照护（`HOCAT`/`HOSCAT`）；
- 接触持续多久（`HODUR`，若直接收集）。

典型场景：

- 住院、住护理院、康复机构、临终关怀机构；
- 门诊手术、日间手术；
- 急诊就诊、心导管室检查；
- 因转院、转科产生的多次接触；
- 随访期的物理治疗、家庭护理等。

**什么时候用 HO**：

- 方案要求收集医疗资源使用（healthcare resource utilization）时。
- 需要单独分析“住院次数/住院天数”时。
- AE 导致住院，需要把“住院”这一接触与 AE 分开记录时。

**什么时候不用 HO**：

- **接触的原因**（如肺炎、心衰、卒中）不进 HO 的 `HOTERM`；原因若是 AE，进 [[AE_不良事件]]；若是既往病史，进 [[MH_病史]]。HO 可通过 SUPPHO 的 `HOINDC` 关联“本次接触的医学指征”。
- **接触期间做的操作/手术**进 [[PR_操作与程序]]；用的药进 [[CM_合并用药]]。
- **研究状态/退出**进 [[DS_处置]]。
- 不良事件本身进 [[AE_不良事件]]；HO 只记录“住过院”这个接触。
- 方案偏离进 [[DV_方案偏离]]。

**接触信息分别放哪里**

| 想记录的信息 | 放哪里 | 示例 |
|---|---|---|
| 接触地点/场所 | HO 的 `HOTERM` | `HOSPITAL`、`NURSING HOME`、`ICU` |
| 医学指征/原因 | SUPPHO 的 `HOINDC` | `CONGESTIVE HEART FAILURE`、`STROKE` |
| 非医学原因 | SUPPHO 的 `HOREAS` | `ANNUAL CHECKUP`、`REHABILITATION` |
| 机构/提供者名称 | SUPPHO 的 `HONAM` | `ROOSEVELT HOSPITAL` |
| 入院/出院日期 | `HOSTDTC` / `HOENDTC` | `2024-03-10` / `2024-03-16` |
| 住院期间的操作 | PR | 冠脉造影、气管插管 |
| 住院期间用的药 | CM | 抗生素、利尿剂 |
| 导致住院的 AE | AE | 肺炎、心衰加重 |

这张表的用途是防止“一个信息找不到家”时随手塞进 `HOTERM`。只要先问“这是地点、原因、机构、日期还是操作”，大多数 HO 记录都能一次写对。

> **零基础提示：HO 记“去了哪里”，不是“为什么去”。**
> 源表 Assumption 明确说，`HOTERM` 通常描述医疗接触的**地点/场所**，例如写 `HOSPITAL`（医院），而不是 `HOSPITALIZATION`（住院这件事）。为什么住院（如 `CONGESTIVE HEART FAILURE`）应放 SUPPHO 的 `HOINDC`，或放 AE/MH。把原因写进 `HOTERM` 会让“住院次数”统计混入疾病名称。

---

## 2. 数据集结构

| 项目 | 内容 |
|---|---|
| 所属类别 | Events（事件类域） |
| 数据集文件 | `ho.xpt` |
| 数据集 Label | Healthcare Encounters |
| 数据集版本 | SDTMIG 3.4（对应 SDTM 2.0） |
| 结构（one record per …） | **One record per healthcare encounter per subject**（每个受试者的每次医疗接触一行） |
| Key 变量 | `STUDYID, USUBJID, HOTERM, HOSTDTC`（取自 v3.4 structures.txt） |
| 是否有 `--SEQ` | **有**，`HOSEQ` 为 Req，受试者内唯一 |
| 典型记录量级 | 取决于研究；医疗资源使用研究可达几十条/受试者，普通研究可能很少 |
| 排序 | 通常按 `USUBJID, HOSEQ` 或 `USUBJID, HOSTDTC` |
| 变量前缀 | `HO` |

**什么进 HO、什么不进**：

- 进：住院、护理院、康复机构、门诊手术、急诊、心导管室等“接触”本身，以及入院/出院日期、接触类别。
- 不进：接触原因（AE/MH/SUPPHO）、操作过程（PR）、用药（CM）、研究处置（DS）、方案偏离（DV）。

**同一受试者可以有多次同类型接触**。例如两次住院、两次门诊手术，各建一条记录，用 `HOSEQ` 区分；不要合并成一条“住院 2 次”。若需要表达“同一次住院内的转科/转院”，按项目定义拆成多条接触记录，并用 `HOGRPID` 或时间衔接说明关系。

---

## 3. 变量逐个说明

以下按 v3.4 规范表顺序列出 **全部 28 个变量**，包括全部 `Perm` 变量。

### 3.1 标识类（Identifier）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| STUDYID | Study Identifier | Char | Identifier | Req | 研究编号 | 全研究统一 |
| DOMAIN | Domain Abbreviation | Char | Identifier | Req | 固定 `HO` | 本域缩写 |
| USUBJID | Unique Subject Identifier | Char | Identifier | Req | 全研究唯一 | 与 DM 一致 |
| HOSEQ | Sequence Number | Num | Identifier | Req | 任意有效数字 | 受试者内唯一 |
| HOGRPID | Group ID | Char | Identifier | Perm | 自由文本/数字 | 把相关接触记录串成一组 |
| HOREFID | Reference ID | Char | Identifier | Perm | 自由文本 | 内部/外部医疗接触标识 |
| HOSPID | Sponsor-Defined Identifier | Char | Identifier | Perm | 自由文本 | 申办方自定义标识，如 CRF 行号 |

### 3.2 主题、编码与分组类

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| HOTERM | Healthcare Encounter Term | Char | Topic | Req | 自由文本/预印术语 | 医疗接触的术语，通常是地点/场所，HO 的 Topic，必须有值 |
| HODECOD | Dictionary-Derived Term | Char | Synonym Qualifier | Perm | C171444 | 词典或申办方派生的描述 |
| HOCAT | Category for Healthcare Encounter | Char | Grouping Qualifier | Perm | `*` | 接触大类，如 `INITIAL HOSPITALIZATION`、`FOLLOW-UP CARE` |
| HOSCAT | Subcategory for Healthcare Encounter | Char | Grouping Qualifier | Perm | `*` | `HOCAT` 的进一步细分 |
| HOPRESP | Pre-Specified Healthcare Encounter | Char | Variable Qualifier | Perm | `(NY)`：`Y` 或空 | `Y` 表示该接触在 CRF 上预先列出 |
| HOOCCUR | Healthcare Encounter Occurrence | Char | Record Qualifier | Perm | `(NY)`：`Y` / `N` 或空 | 预先列出的接触是否发生；自发报告为空 |
| HOSTAT | Completion Status | Char | Record Qualifier | Perm | `(ND)`：`NOT DONE` | 预先列出的问题未回答时使用 |
| HOREASND | Reason Healthcare Encounter Not Done | Char | Record Qualifier | Perm | 自由文本 | `HOSTAT = NOT DONE` 时的原因 |

### 3.3 时间类（Timing）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| TAETORD | Planned Order of Element within Arm | Num | Timing | Perm | 整数 | 接触开始时所在元素的计划顺序 |
| EPOCH | Epoch | Char | Timing | Perm | `(EPOCH)` | 接触开始所属试验阶段 |
| HODTC | Date/Time of Event Collection | Char | Timing | Perm | ISO 8601 | 接触信息的收集日期/时间 |
| HOSTDTC | Start Date/Time of Healthcare Encounter | Char | Timing | Exp | ISO 8601 | 接触开始日期/时间，如入院日；**Exp** |
| HOENDTC | End Date/Time of Healthcare Encounter | Char | Timing | Perm | ISO 8601 | 接触结束日期/时间，如出院日 |
| HODY | Study Day of Event Collection | Num | Timing | Perm | 整数，无 0 | 收集日相对 `RFSTDTC` 的研究日 |
| HOSTDY | Study Day of Start of Encounter | Num | Timing | Perm | 整数，无 0 | 开始日相对 `RFSTDTC` 的研究日 |
| HOENDY | Study Day of End of Healthcare Encounter | Num | Timing | Perm | 整数，无 0 | 结束日相对 `RFSTDTC` 的研究日 |
| HODUR | Duration of Healthcare Encounter | Char | Timing | Perm | ISO 8601 duration | 仅在 CRF 直接收集持续时间、且不由起止日期推导时使用 |
| HOSTRTPT | Start Relative to Reference Time Point | Char | Timing | Perm | `(STENRF)` | 开始相对特定参考时间点的位置 |
| HOSTTPT | Start Reference Time Point | Char | Timing | Perm | 日期或文本 | `HOSTRTPT` 指向的参考点 |
| HOENRTPT | End Relative to Reference Time Point | Char | Timing | Perm | `(STENRF)` | 结束相对特定参考时间点的位置 |
| HOENTPT | End Reference Time Point | Char | Timing | Perm | 日期或文本 | `HOENRTPT` 指向的参考点 |

### 3.4 易混变量补充

- **`HOTERM` vs 接触原因**：`HOTERM` 是接触地点/场所（`HOSPITAL`、`NURSING HOME`、`REHABILITATION FACILITY`、`CARDIAC CATHETERIZATION LABORATORY`）；原因不是标准变量，进 SUPPHO 的 `HOINDC`（医学指征）或 `HOREAS`（非医学原因，如年度体检）。
- **`HOSTDTC` vs `HOENDTC`**：`HOSTDTC` 是入院/开始，Core 为 **Exp**；`HOENDTC` 是出院/结束，Core 为 **Perm**。所以开始日期必须有，结束日期可以空（仍在住院/持续照护）。
- **`HODTC` vs `HOSTDTC`**：`HODTC` 是“这条接触信息何时被收集”，`HOSTDTC` 是“接触何时开始”。不要把收集日当入院日。
- **`HOCAT` vs `HOSCAT`**：`HOCAT` 是接触大类（初次住院、再次住院、随访照护），`HOSCAT` 是子类。分类不能与 `HOTERM` 完全重复。
- **`HODUR` vs 起止日期**：`HODUR` 只在 CRF 直接收集“持续了几天/几小时”且不由起止日期推导时使用；如果能从 `HOSTDTC`/`HOENDTC` 算出，就不要重复填。
- **HO 没有 `--SEV`/`--SER`/`--BODSYS`/`--LOC`**：Assumptions 明确列出这些 Qualifier 不用于 HO。接触的医学严重性在 AE 中表达，不要给 HO 加 `HOSEV`、`HOSER`。

---

## 4. 关键派生规则

1. **先判断“是不是一次接触”**：住院、门诊手术、急诊、护理院入住等是接触；接触期间的具体操作是 PR，药物是 CM，原因是 AE/MH。不要把一次肺炎住院写成一条 `HOTERM = PNEUMONIA` 的 HO 记录。
2. **每次接触一行**：同一受试者两次住院就是两条；同一类型（如两次 `HOSPITAL`）也要分开，用 `HOSEQ` 区分。不要用一条记录加“次数=2”。
3. **`HOTERM` 写地点/场所**：优先使用 CRF 预印术语或标准化的地点名，如 `HOSPITAL`、`ICU`、`GENERAL WARD`、`NURSING HOME`、`REHABILITATION FACILITY`、`OUTPATIENT PHYSICAL THERAPY`。不要写“因心衰住院”这种原因+事件混合表述。
4. **入院/出院日期**：`HOSTDTC` 填入院/开始日期，`HOENDTC` 填出院/结束日期；仍在使用护理院、康复机构等未结束时，`HOENDTC` 可空。
5. **时间精度**：入院/出院通常到日即可；若收集到时间（如 ICU 转入转出），用 `2024-03-10T14:30`。部分日期不要补全。
6. **`HODTC` 单独填**：如果方案区分“接触发生日”和“信息收集日”，分别填 `HOSTDTC` 与 `HODTC`；`HODTC` 不能替代 `HOSTDTC`。
7. **`HODUR` 仅在直接收集时填**：CRF 问“住了几天”且没有起止日期时用 `HODUR`；有起止日期时由日期计算，不重复填。ISO 8601 duration 如 `P6D`、`P1DT2H`。
8. **研究日**：`HOSTDY`、`HOENDY`、`HODY` 都以 DM 的 `RFSTDTC` 为第 1 天，`RFSTDTC` 当天为 1，前一天为 -1，没有 0；日期不完整不计算。
9. **`EPOCH`/`TAETORD` 按 `HOSTDTC`**：接触开始属于哪个 Epoch，就填哪个；不要按出院日或收集日判断。
10. **接触原因放 SUPPHO**：医学指征用 `QNAM = HOINDC`（如 `CONGESTIVE HEART FAILURE`、`STROKE`）；非医学原因用 `QNAM = HOREAS`（如 `ANNUAL CHECKUP`、`REHABILITATION`）；机构/提供者名用 `QNAM = HONAM`。这些都不是 HO 标准变量，不能直接加列。
11. **转科/转院**：同一次住院内从普通病房转 ICU、再转康复机构，按项目定义拆成多条接触记录，用时间衔接（前一条 `HOENDTC` = 后一条 `HOSTDTC`）或 `HOGRPID` 关联；不要用一条记录描述整条路径。
12. **预先列出的接触**：若 CRF 用清单询问“是否住过院/是否去过急诊”，每个清单项建记录：发生填 `HOPRESP = Y`、`HOOCCUR = Y`；未发生填 `HOPRESP = Y`、`HOOCCUR = N`；未回答填 `HOSTAT = NOT DONE` 并用 `HOREASND` 说明。自发报告的接触 `HOPRESP`/`HOOCCUR` 为空。
13. **持续中的接触**：`HOENDTC` 空时，可用 `HOENRTPT = ONGOING` + `HOENTPT = END OF STUDY`（或具体日期）表示相对参考时间点仍在持续。
14. **与 AE 的关联**：AE 导致住院时，AE 的 `AESHOSP = Y`，HO 记录住院接触；需要精确对应时用 RELREC（`AESEQ` ↔ `HOSEQ`）。不要因为 AE 有 `AESHOSP = Y` 就不再建 HO 记录，也不要只建 HO 而不更新 AE 的严重性。

**医疗资源使用（HCRU）分析的写法**：如果研究的主要目的之一是医疗资源使用，HO 就需要覆盖所有计划外接触，而不仅是住院。常见做法是按 `HOCAT` 区分 `INITIAL HOSPITALIZATION`、`REPEAT HOSPITALIZATION`、`FOLLOW-UP CARE`、`EMERGENCY ROOM`、`OUTPATIENT SURGERY`，并把每次接触的入院/出院日期填全，以便计算住院天数、ICU 天数、再入院率。分析时通常按 `USUBJID` 汇总 `HOSTDTC` 到 `HOENDTC` 的天数；若 `HOENDTC` 缺失，说明接触仍在持续，不能按 0 天处理。注意 HO 只提供“接触”本身，住院期间的费用、操作、用药分别来自其他域或外部数据，不要试图用一个 HO 域装下所有 HCRU 信息。

---

## 5. 与其他域的关系

- **与 [[AE_不良事件]]**：AE 记录导致住院的事件并标记 `AESHOSP = Y`；HO 记录住院接触（入院/出院日期、机构）。两者是“原因”和“接触”的关系，可用 [[RELREC_记录关系]] 关联。
- **与 [[MH_病史]]**：入组前的住院/手术史如果作为病史收集，进 MH；如果方案要求单独记录医疗资源使用，入组前的接触也可进 HO（按方案）。入组后的接触进 HO。
- **与 [[DS_处置]]**：住院导致退出研究时，DS 记录退出处置；HO 记录住院接触。
- **与 [[PR_操作与程序]]**：住院期间做的手术/操作进 PR；HO 只记录“住院”这一接触。
- **与 [[CM_合并用药]]**：住院期间用的药进 CM；HO 不记录用药。
- **与 [[SUPP_补充限定]]（SUPPHO）**：`HOINDC`（医学指征）、`HOREAS`（非医学原因）、`HONAM`（机构/提供者名）放 SUPPHO；关联键为 `RDOMAIN = HO`、`IDVAR = HOSEQ`、`IDVARVAL = HOSEQ 值`。
- **与 [[RELREC_记录关系]]**：HO 与 AE、HO 与 PR、HO 与 DS 的对应关系可用 RELREC。
- **与 [[CO_评论]]**：接触的自由文本说明放 CO，不要加非标注释列。

**门诊、急诊与住院怎么分**：住院通常有入院和出院两个日期，`HOSTDTC` 到 `HOENDTC` 形成一个区间；门诊/急诊往往是当天来当天走，`HOSTDTC` 与 `HOENDTC` 相同或 `HOENDTC` 为空。日间手术、门诊手术按“接触”记录，`HOCAT` 可用 `OUTPATIENT SURGERY` 或项目定义的值；急诊可用 `EMERGENCY ROOM`。如果一次急诊后来转为住院，建议拆成两条接触（急诊、住院），用时间衔接或 `HOGRPID` 关联，而不是用一条记录同时表示急诊和住院，否则住院天数无法准确计算。门诊与急诊的区分也应在 CRF 和 define 中统一，避免同一类接触在不同中心被写成不同术语。

---

## 6. 完整示例记录

下面演示受试者 `ABC-001-001` 的 5 次医疗接触。假设 `RFSTDTC = 2024-03-01`。

| STUDYID | DOMAIN | USUBJID | HOSEQ | HOTERM | HOCAT | EPOCH | HODTC | HOSTDTC | HOENDTC | HODUR | HOSTDY | HOENDY |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| ABC-001 | HO | ABC-001-001 | 1 | HOSPITAL | INITIAL HOSPITALIZATION | TREATMENT | 2024-03-12 | 2024-03-10 | 2024-03-16 |  | 10 | 16 |
| ABC-001 | HO | ABC-001-001 | 2 | INTENSIVE CARE | INITIAL HOSPITALIZATION | TREATMENT | 2024-03-12 | 2024-03-10T18:00 | 2024-03-12T09:00 |  | 10 | 12 |
| ABC-001 | HO | ABC-001-001 | 3 | REHABILITATION FACILITY | FOLLOW-UP CARE | TREATMENT | 2024-03-20 | 2024-03-16 | 2024-04-02 |  | 16 | 33 |
| ABC-001 | HO | ABC-001-001 | 4 | OUTPATIENT PHYSICAL THERAPY | FOLLOW-UP CARE | FOLLOW-UP | 2024-04-10 | 2024-04-08 | 2024-04-08 |  | 39 | 39 |
| ABC-001 | HO | ABC-001-001 | 5 | HOSPITAL | REPEAT HOSPITALIZATION | FOLLOW-UP | 2024-05-02 | 2024-05-01 | 2024-05-05 |  | 62 | 66 |

配套 SUPPHO 说明第 1 次住院的指征和第 5 次住院的机构名：

| RDOMAIN | USUBJID | IDVAR | IDVARVAL | QNAM | QLABEL | QVAL | QORIG |
|---|---|---|---|---|---|---|---|
| HO | ABC-001-001 | HOSEQ | 1 | HOINDC | Indication | CONGESTIVE HEART FAILURE | CRF |
| HO | ABC-001-001 | HOSEQ | 5 | HONAM | Provider Name | ROOSEVELT HOSPITAL | CRF |

**这个例子在演示什么**：

- 行 1：首次住院，`HOTERM = HOSPITAL` 是地点，不是“心衰”；原因放在 SUPPHO 的 `HOINDC`。
- 行 2：同一次住院中的 ICU 接触，单独一条；`HOSTDTC` 带时间，说明转入 ICU 的具体时点，`HOENDTC` 是转出 ICU 的时间。
- 行 3：出院后转康复机构，`HOCAT = FOLLOW-UP CARE`；康复结束日期明确。
- 行 4：门诊物理治疗，当天开始当天结束，`HOSTDY = HOENDY = 39`。
- 行 5：再次住院，`HOCAT = REPEAT HOSPITALIZATION`；机构名放 SUPPHO 的 `HONAM`。
- 如果行 1 的住院由某个 AE 导致，AE 记录应有 `AESHOSP = Y`，并可用 RELREC 把 `AESEQ` 与 `HOSEQ = 1` 关联。

---

## 7. 常见错误与 Pinnacle 21 常报问题

1. **`HOTERM` 写成接触原因**：如 `PNEUMONIA`、`HEART FAILURE`。`HOTERM` 应是地点/场所；原因放 SUPPHO 的 `HOINDC` 或 AE/MH。
2. **`HOTERM` 写成 `HOSPITALIZATION`**：源表建议写 `HOSPITAL`（地点），不是“住院这件事”；两者混用会让地点统计不统一。
3. **`HOSTDTC` 为空**：`HOSTDTC` 是 Exp，必须有值（至少到日）。只有 `HOENDTC` 或只有 `HODUR` 不满足要求。
4. **把 `HODTC` 当入院日**：`HODTC` 是收集日；入院日应填 `HOSTDTC`。
5. **日期被补全或格式错误**：`2024/03/10`、`10-MAR-2024`，或只知道月份却补成 `2024-03-01`。
6. **`HOENDTC` 早于 `HOSTDTC`**：出院日不能早于入院日；P21 常见提示大意是“结束日期早于开始日期”。
7. **`HODUR` 与起止日期矛盾**：如 `HOSTDTC`/`HOENDTC` 相差 6 天，`HODUR` 却写 `P10D`；或已有起止日期又重复填 `HODUR`。
8. **多次接触合并成一条**：两次住院写成一条并在 `HOTERM` 里写“住院 2 次”，导致住院次数/天数无法统计。
9. **转科/转院没有拆分**：一次住院内从普通病房到 ICU 再到康复机构，只用一条 `HOSPITAL` 记录，丢失了 ICU 和康复接触。
10. **原因写成标准变量**：在 HO 里直接加 `HOINDC` 列，而不是放 SUPPHO。`--INDC` 是 Interventions 类变量，不是 HO 标准变量；P21 常见提示大意是“变量不在标准中”。
11. **`HOCAT` 过于笼统**：所有记录都填 `HOSPITALIZATION` 或 `MEDICAL CARE`，没有区分初次/再次/随访，分类失去意义。
12. **`HOPRESP = Y` 但 `HOOCCUR` 空且 `HOSTAT` 也空**：无法判断是没发生、没问还是漏填。
13. **`HOSTAT = NOT DONE` 却有 `HOOCCUR = Y/N`**：逻辑冲突。
14. **`HOSTDY`/`HOENDY` 出现 0 或算错**：`HOSTDTC = RFSTDTC` 应为 1；P21 常见提示大意是“--DY 与日期不一致”。
15. **`EPOCH` 与 `HOSTDTC` 不匹配**：随访期住院填了 `TREATMENT`，或筛选期接触填了 `FOLLOW-UP`。
16. **HO 与 AE 重复**：把 AE 的“肺炎”直接当 HO 的 `HOTERM`，又没有 AE 记录；或者 AE 有 `AESHOSP = Y` 但 HO 没有住院记录，导致住院次数对不上。
17. **`HOSEQ` 重复或缺失**：Key 不唯一；P21 常见提示大意是“记录不唯一”。

---

## 8. v3.4 与 v3.3 差异（对照）

**v3.4 基线**：HO 在 SDTMIG v3.4（对应 SDTM v2.0）中仍是“每个受试者的每次医疗接触一行”，结构为“One record per healthcare encounter per subject”，Key 为 `STUDYID, USUBJID, HOTERM, HOSTDTC`，共 **28 个变量**；`HOTERM` 为 Topic，`HOSTDTC` 为 Exp，`HOENDTC` 为 Perm，`HOINDC`/`HOREAS`/`HONAM` 仍通过 SUPPHO 表达。

v3.4 与本域 v3.3 的变量集/结构一致；差异仅在 CT 版本与 define 的版本声明（SDTMIG 3.4 / SDTM 2.0）。

**从 3.3 升级到 3.4 的动作**：无需改变量结构，复核 `(NY)`、`(ND)`、`(STENRF)`、`(EPOCH)`、`C171444` 等 codelist 的 Submission Value，define 声明 SDTMIG 3.4 / SDTM 2.0。全项目级差异见 [[10_版本差异_v3.3与v3.4]]。

---

## 相关笔记

- [[00_SDTM教程总索引]]
- [[03_域的分类与数据集结构]]
- [[04_变量角色与Core属性]]
- [[05_变量命名与派生规则]]
- [[06_日期时间与ISO8601]]
- [[07_受控术语与编码]]
- [[AE_不良事件]]
- [[MH_病史]]
- [[DS_处置]]
- [[PR_操作与程序]]
- [[CM_合并用药]]
- [[SUPP_补充限定]]
- [[RELREC_记录关系]]
- [[09_DefineXML与Pinnacle21]]
- [[10_版本差异_v3.3与v3.4]]
