---
title: EG 心电图检查（ECG Test Results）
tags:
  - SDTM
  - SDTMIG34
  - 发现类
  - EG
category: 发现类域
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
related:
  - "[[00_SDTM教程总索引]]"
  - "[[VS_生命体征]]"
  - "[[LB_实验室检查]]"
  - "[[DM_人口学]]"
  - "[[SUPP_补充限定]]"
created: 2026-12-06
---

# EG 心电图检查（ECG Test Results）

> 一句话：EG 装的是心电图的“测量值 + 解释结论”——心率、PR/QRS/QT/QTc 间期、各种心电图异常发现、以及整份心电图是正常还是异常；一条记录是“某次心电图上的某一个项目”。
>
> 读者定位：零基础。读完能看懂 EG 的 spec，理解 12 导联、QTc、心电图解释各自怎么落变量，能处理“同一份心电图多个项目”“同一项目多次重复”“逐搏记录”这些结构问题。
>
> 版本：SDTMIG v3.4；与 v3.3 的差异见第 8 节。

分类：发现类域 ｜ 总索引：[[00_SDTM教程总索引]] ｜ 相关：[[VS_生命体征]]、[[LB_实验室检查]]、[[DM_人口学]]、[[SUPP_补充限定]]、[[RELREC_记录关系]]

---

## 1. 用途与适用场景

EG（ECG Test Results）属于 **Findings（发现类）** 域，原文定义是：包含心电图数据，包括受试者的**体位（position）**、**评估方法（method）**、**所有周期测量（all cycle measurements）** 以及**心电图的所有发现（all findings）**，其中也包括收集或派生得到的**整体解释（overall interpretation）**。

EG 要回答的问题可以分成三层：

1. **测量层（MEASUREMENT/INTERVAL）**：心率多少、PR 间期多长、QRS 多宽、QT 多长、RR 多长、QTcB/QTcF 是多少。
2. **发现层（FINDING）**：有没有房颤、房扑、室性早搏、ST-T 改变、左室肥厚、传导阻滞等异常。
3. **结论层（Interpretation）**：整份心电图是 `NORMAL` 还是 `ABNORMAL`，是研究者还是心脏病学家判读的。

**什么时候用 EG：**

- 方案要求做 12 导联心电图（常规 10 秒心电图）；
- 需要提交中心实验室/心电图核心实验室（central ECG lab）的结构化结果；
- 需要提交 Holter（动态心电图）的逐搏或聚合结果；
- 需要把“心电图异常”作为安全性终点或不良事件的支持证据；
- 需要记录 QTc 间期（尤其是 QTcF、QTcB）用于心脏安全性分析。

**什么时候不用 EG：**

- **生命体征里的心率、血压、呼吸、体温** → 进 [[VS_生命体征]]。注意：常规访视用听诊/监护仪测的“心率”属于 VS；心电图机器自动测的“ECG Mean Heart Rate”属于 EG。两者可能数值接近，但来源和用途不同。
- **心肌酶、肌钙蛋白等实验室指标** → 进 [[LB_实验室检查]]。
- **与心脏相关的临床事件/不良事件**（如心肌梗死、晕厥） → 进 [[AE_不良事件]] / [[CE_临床事件]]，EG 只提供检查结果。
- **心脏影像（超声心动图、MRI）** → 不是 EG；按相应发现类域或 [[PR_操作与程序]] 处理。
- **QT 校正模型数据**：如果研究使用了专门的“ECG QT Correction Model Data（QT）域”，模型参数放 QT；EG 仍放每个校正方法对应的 QTc 结果。两者通过研究层面的 `EGTESTCD`/`EGTEST` 约定对应。

> **零基础提示：什么叫“12 导联”？它在 EG 里怎么体现？**
> 12 导联就是同时记录 12 个不同角度的心电信号（I、II、III、aVR、aVL、aVF、V1–V6）。在 EG 里，**“用了什么方法”**放 `EGMETHOD`（如 `12 LEAD STANDARD`），**“这个测量取自哪个导联”**放 `EGLEAD`（如 `LEAD II`、`LEAD V1`）。一份 12 导联心电图会拆成很多条 EG 记录：心率一条、PR 一条、QRS 一条、QT 一条、每个异常发现各一条、整体解释一条。**不是“一份心电图一行”**，而是“一个项目一行”。

> **零基础提示：为什么同一份心电图会有很多行？**
> 因为 EG 是 Findings 域，遵循“一个检验项目一行”的纵向结构。假设一份心电图测了心率、PR、QRS、QT、QTcF，又判读为“房颤 + 左室肥厚 + 异常”，那么这一份心电图至少会产生 8 条记录。每条记录用相同的 `EGREFID`（心电图追踪号）和 `EGDTC`（检查时间）关联起来，`EGSEQ` 保证唯一。审阅者靠 `EGREFID` + `EGDTC` + `VISITNUM` 就能把同一份心电图的记录“拼”回去。

EG 的数据形式比“常规 12 导联”更丰富。原文把结构描述为“per replicate per time point”或“per beat per visit”，对应三种常见场景：

1. **常规 10 秒 12 导联**：一份心电图产生心率、PR、QRS、QT、QTc、若干异常发现、整体解释等多条记录，用 `(EGTESTCD)`/`(EGTEST)` 的常规 codelist。
2. **从连续记录中提取多个 10 秒片段（replicate）**：同一时间点可能提取 3 个片段，每个片段都测 PR/RR/QRS/QT，用 `EGREPNUM` 区分片段；原文第三个 Example 就是这种场景，`EGDTC` 是每个片段第一个心搏的时间。
3. **Holter 逐搏（beat-to-beat）**：24 小时动态心电图可能产生数万到十几万个心搏的测量，用 `EGBEATNO` 标识第几个心搏，用 `(HETESTCD)`/`(HETEST)` 的 Holter codelist；原文提到 24 小时可能有 101,000 个复合波。

因此，读 EG 的 spec 时不要以为“一份心电图只有一行”。先判断研究收集的是“常规 12 导联”“重复片段”还是“逐搏”，再决定用哪套 codelist、是否需要 `EGREPNUM`/`EGBEATNO`，这是 EG 设计的第一步。

---

## 2. 数据集结构

| 项目 | 内容 |
|---|---|
| 所属类别 | Findings（发现类） |
| 数据集文件 | `eg.xpt` |
| 数据集 Label | ECG Test Results |
| 结构（one record per …） | One record per ECG observation per replicate per time point，或 one record per ECG observation per beat per visit per subject（每个心电图观察 × 每个重复 × 每个时间点一行；逐搏数据则是每个心搏 × 每个观察一行） |
| Key | `STUDYID, USUBJID, EGTESTCD, VISITNUM, EGTPTREF, EGTPTNUM`（v3.4 结构定义）；业务唯一性还需 `EGREFID + EGDTC + EGREPNUM/EGBEATNO` |
| 是否有 `--SEQ` | **有**，即 `EGSEQ`，Req |
| 典型记录量级 | 常规 12 导联：每人每访视约 10–30 行；Holter 逐搏：可达数万行/人（原文提到 24 小时可能有 101,000 个复合波） |
| 排序 | 常按 `USUBJID, EGDTC, EGSEQ`，同一份心电图内按 `EGCAT`/`EGTESTCD` 排序 |
| 变量前缀 | `EG` |

**一句话判断“什么进 EG、什么不进”**：只要是“心电图设备/判读产生的一个测量、一个异常发现、或一个整体解释”，就进 EG；生命体征、实验室、临床事件都不要塞进 EG。

EG 的结构比 DA、DD 复杂得多，原因有三个：

1. **一份心电图有多个项目** → 纵向拆行（`EGTESTCD` 区分）。
2. **同一项目可能重复多次**（同一时间点做多次、同一份记录提取多个 10 秒片段） → 用 `EGREPNUM` 区分重复。
3. **Holter 可能逐搏** → 用 `EGBEATNO` 区分心搏，一条记录是“某个心搏的某个测量”。

原文对结构的描述用了“per replicate per time point”和“per beat per visit per subject”两种说法，正是为了覆盖上述三种粒度。

---

## 3. 变量逐个说明

下面按 v3.4 规范表顺序列出 **全部 44 个变量**，`Perm` 变量一个不省；v3.4 相比 v3.3 新增 `EGCLSIG`，并把 `EGBEATNO` 的角色改为 Identifier。为便于阅读分成四组，但组内顺序与源表一致。

### 3.1 标识类（Identifier）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| STUDYID | Study Identifier | Char | Identifier | Req | 研究编号 | 全研究统一的研究标识 |
| DOMAIN | Domain Abbreviation | Char | Identifier | Req | 固定值 `EG` | 本域缩写 |
| USUBJID | Unique Subject Identifier | Char | Identifier | Req | 全研究唯一 | 必须是 DM 中存在的受试者 |
| SPDEVID | Sponsor Device Identifier | Char | Identifier | Perm | 申办方设备标识 | 如果心电图由特定设备采集，可记录设备标识；一般心电图项目可不填 |
| EGSEQ | Sequence Number | Num | Identifier | Req | 任意有效整数 | 域内序号，保证同一受试者记录唯一 |
| EGGRPID | Group ID | Char | Identifier | Perm | 自由文本/编号 | 把同一份心电图/同一组相关记录串起来；原文 Example 2 用它把研究者与心脏病学家对同一份心电图的判读分组 |
| EGREFID | ECG Reference ID | Char | Identifier | Perm | 内部/外部心电标识，如 `UUID` | 心电图追踪号；用于把提交数据与心电图仓库中的实际波形对应起来 |
| EGSPID | Sponsor-Defined Identifier | Char | Identifier | Perm | 申办方自定义 | CRF 行号、心电图页面行标识等 |
| EGBEATNO | ECG Beat Number | Num | Identifier | Perm | 整数 | 逐搏记录时标识第几个心搏；v3.4 角色为 **Identifier**（记录定位键），单条/聚合记录不用 |

### 3.2 主题与分组（Topic / Synonym / Grouping）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| EGTESTCD | ECG Test or Examination Short Name | Char | Topic | Req | `(EGTESTCD)`（常规 10 秒）或 `(HETESTCD)`（Holter） | 心电图项目短名，≤8 字符；如 `EGHRMN`、`PRAG`、`QRSAG`、`QTAG`、`QTCFAG`、`INTP` |
| EGTEST | ECG Test or Examination Name | Char | Synonym Qualifier | Req | `(EGTEST)` 或 `(HETEST)` | 项目可读名称，≤40 字符；如 `PR Interval, Aggregate`、`QTcF Interval, Aggregate` |
| EGCAT | Category for ECG | Char | Grouping Qualifier | Perm | `*`，常用 `MEASUREMENT`、`FINDING`、`INTERVAL` | 把心电图项目分组：测量、发现、间期 |
| EGSCAT | Subcategory for ECG | Char | Grouping Qualifier | Perm | `*` | 在 `EGCAT` 下进一步细分，如按异常类型分组 |

### 3.3 结果与记录限定（Result / Record / Variable Qualifier）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| EGPOS | ECG Position of Subject | Char | Record Qualifier | Perm | `(POSITION)` | 检查时受试者体位，如 `SUPINE`、`SITTING`、`STANDING` |
| EGORRES | Result or Finding in Original Units | Char | Result Qualifier | Exp | 原始结果，字符型 | 原样收集的结果；数值如 `62`、`0.151`，文字如 `ATRIAL FIBRILLATION` |
| EGORRESU | Original Units | Char | Variable Qualifier | Perm | `(UNIT)` | `EGORRES` 的单位，如 `sec`、`msec`、`beats/min` |
| EGSTRESC | Character Result/Finding in Std Format | Char | Result Qualifier | Exp | `(EGSTRESC)` 或 `(HESTRESC)` | 标准化后的字符结果；如 `NONE`/`NEG`/`NEGATIVE` 统一为 `NEGATIVE`，秒换算为毫秒 |
| EGSTRESN | Numeric Result/Finding in Standard Units | Num | Result Qualifier | Perm | 数值 | 当标准结果是数值时，从 `EGSTRESC` 转成数值 |
| EGSTRESU | Standard Units | Char | Variable Qualifier | Perm | `(UNIT)` | `EGSTRESC`/`EGSTRESN` 的标准单位，常为 `msec`、`beats/min` |
| EGSTAT | Completion Status | Char | Record Qualifier | Perm | `(ND)`：`NOT DONE` 或空 | 表示心电图没做/某项测量没取到；有结果时必须为空 |
| EGREASND | Reason ECG Not Done | Char | Record Qualifier | Perm | 自由文本 | 与 `EGSTAT = NOT DONE` 配套，如 `BROKEN EQUIPMENT`、`SUBJECT REFUSED` |
| EGXFN | ECG External File Path | Char | Record Qualifier | Perm | 文件路径 | 心电波形外部文件的文件名与路径；与 `EGREFID` 配合使用 |
| EGNAM | Vendor Name | Char | Record Qualifier | Perm | 实验室/供应商名称 | 提供心电图结果的中心实验室或厂商 |
| EGMETHOD | Method of Test or Examination | Char | Record Qualifier | Perm | `(EGMETHOD)` | 检查方法，如 `12 LEAD STANDARD` |
| EGLEAD | Lead Location Used for Measurement | Char | Record Qualifier | Perm | `(EGLEAD)` | 测量所用导联，如 `LEAD II`、`LEAD V1` |
| EGLOBXFL | Last Observation Before Exposure Flag | Char | Record Qualifier | Exp | `(NY)`：`Y` 或空 | 标识 `RFXSTDTC` 之前最后一个非缺失值 |
| EGBLFL | Baseline Flag | Char | Record Qualifier | Perm | `(NY)`：`Y` 或空 | 标识基线值；原文说明它保留是为向后兼容，正式基线分析在 ADaM |
| EGDRVFL | Derived Flag | Char | Record Qualifier | Perm | `(NY)`：`Y` 或空 | 标识派生记录；`Y` 时 `EGORRES` 可为空，派生值在 `EGSTRESC`/`EGSTRESN` |
| EGEVAL | Evaluator | Char | Record Qualifier | Perm | `(EVAL)` | 评估者角色，如 `INVESTIGATOR`、`ADJUDICATION COMMITTEE`、`VENDOR`；仅用于主观结果 |
| EGEVALID | Evaluator Identifier | Char | Variable Qualifier | Perm | `(MEDEVAL)` | 区分同一角色下的多个评估者，如 `RADIOLOGIST 1`、`RADIOLOGIST 2`；心电场景可用于区分不同判读医生 |
| EGCLSIG | Clinically Significant, Collected | Char | Record Qualifier | Perm | C66742（NY）：`Y` / `N` / 空 | **v3.4 新增**。该心电图发现/解释**采集到的**临床意义判断：`Y` 表示判读者认为有临床意义，`N` 表示无，未采集则空。它是采集值，不是申办方派生；与 `EGEVAL`/`EGEVALID` 配套说明“谁判的” |
| EGREPNUM | Repetition Number | Num | Record Qualifier | Perm | 整数 | 同一时间窗内同一项目重复测量的次数编号；原文示例用它区分同一时间点提取的多个 10 秒片段 |

### 3.4 时间类（Timing）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| VISITNUM | Visit Number | Num | Timing | Exp | 访视编号 | 临床访视数值编号 |
| VISIT | Visit Name | Char | Timing | Perm | 访视名称 | 方案定义的访视名，如 `SCREEN I`、`DAY 10` |
| VISITDY | Planned Study Day of Visit | Num | Timing | Perm | 计划研究日 | 以 `RFSTDTC` 为基准的计划访视日 |
| TAETORD | Planned Order of Element within Arm | Num | Timing | Perm | 整数 | 该评估所在元素在臂内的计划顺序 |
| EPOCH | Epoch | Char | Timing | Perm | `(EPOCH)` | 评估所属研究阶段 |
| EGDTC | Date/Time of ECG | Char | Timing | Exp | ISO 8601 | 心电图检查的日期/时间 |
| EGDY | Study Day of ECG | Num | Timing | Perm | 整数，无 0 | 心电图检查的研究日 |
| EGTPT | Planned Time Point Name | Char | Timing | Perm | 文本 | 计划时间点名称，如 `Start`、`5 min post` |
| EGTPTNUM | Planned Time Point Number | Num | Timing | Perm | 整数 | `EGTPT` 的数值版本，用于排序 |
| EGELTM | Planned Elapsed Time from Time Point Ref | Char | Timing | Perm | ISO 8601 duration | 相对固定参考点的计划经过时间，如 `-PT15M`、`PT8H` |
| EGTPTREF | Time Point Reference | Char | Timing | Perm | 文本 | 固定参考点名称，如 `PREVIOUS DOSE`、`PREVIOUS MEAL` |
| EGRFTDTC | Date/Time of Reference Time Point | Char | Timing | Perm | ISO 8601 | `EGTPTREF` 所指定参考点的日期/时间 |

### 3.5 易混变量补充说明

- **`EGTESTCD` vs `EGTEST`**：短名/长名一对。注意心电图有**两套 CT**：常规 10 秒心电图用 `(EGTESTCD)`/`(EGTEST)`，Holter 用 `(HETESTCD)`/`(HETEST)`。不能把 Holter 的代码塞进常规心电图的 codelist，反之亦然。
- **`EGORRES` vs `EGSTRESC` vs `EGSTRESN`**：原值/标准字符/标准数值三件套。原文示例中 PR 间期收集为 `0.15 sec`，标准化为 `150 msec`：`EGORRES = 0.15`、`EGORRESU = sec`、`EGSTRESC = 150`、`EGSTRESN = 150`、`EGSTRESU = msec`。**单位换算必须在这三件套里体现**，不能只改 `EGORRESU` 不改值。
- **`EGORRESU` vs `EGSTRESU`**：原单位 vs 标准单位。心电图间期常见原单位是 `sec`，标准单位是 `msec`；心率常用 `beats/min`，两边通常一致。
- **`EGCAT` 的取值**：原文示例用 `MEASUREMENT`（如心率）、`INTERVAL`（如 PR/QRS/QT/QTc）、`FINDING`（如房颤、左室肥厚）。它不是必填，但强烈建议填，便于按层分析。
- **`EGPOS`**：体位是 Record Qualifier，不是 Timing；`SUPINE`（仰卧）最常见。体位变化会影响心率/间期，必须记录。
- **`EGBEATNO` vs `EGREPNUM`**：`EGBEATNO` 是“第几个心搏”，用于逐搏数据；`EGREPNUM` 是“同一项目的第几次重复”，用于同一时间窗内的重复测量/多个 10 秒片段。两者用途不同，不要混用。v3.4 把 `EGBEATNO` 的角色由 Variable Qualifier 调整为 **Identifier**（它是逐搏记录的身份/定位键），define 里要按新角色写。
- **`EGCLSIG` vs SUPPEG**：v3.4 新增标准变量 `EGCLSIG`（Clinically Significant, Collected），用来承载判读者**采集到的**“是否有临床意义”判断（`Y`/`N`/空），与 `EGEVAL` 配套。它回答“这份心电图/这个发现临床上重不重要”，不是派生字段；申办方自行推导的显著性仍应放 ADaM 或 SUPPEG 并说明来源。不要再用“临床意义只能进 SUPPEG”的 3.3 旧做法。
- **`EGREFID` vs `EGXFN`**：原文明确：`EGREFID` 存心电图的标识（如 UUID），`EGXFN` 存心电波形文件的文件名与路径。前者是“身份证号”，后者是“文件在哪”。
- **`EGMETHOD` vs `EGLEAD`**：`EGMETHOD` 是“用什么方法”（如 `12 LEAD STANDARD`），`EGLEAD` 是“这个测量取自哪个导联”（如 `LEAD II`）。一份 12 导联心电图可以所有记录共用同一个 `EGMETHOD`，但不同测量的 `EGLEAD` 可能不同。
- **`EGEVAL` vs `EGEVALID`**：`EGEVAL` 是角色（研究者/委员会/厂商），`EGEVALID` 是在同一角色下区分具体评估者（如判读医生 1、判读医生 2）。
- **`EGLOBXFL` vs `EGBLFL`**：`EGLOBXFL` 是“给药前最后一次观测”，是 Exp；`EGBLFL` 是“基线标志”，是 Perm，且原文说明它保留是为向后兼容，正式基线在 ADaM。
- **`EGDRVFL`**：派生记录标 `Y`。原文特别说明：如果 QTcF/QTcB 是申办方自己算的，`EGDRVFL = Y` 且 `EGORRES` 为空；如果是从中心实验室/厂商直接收到的，值放 `EGORRES`，`EGDRVFL` 为空。

> **零基础提示：QTc 是什么？为什么有 QTcB 和 QTcF 两个？**
> QT 间期是心室“放电到复极完成”的时间，会随心率的快慢而变化。为了让不同心率下的 QT 可比，需要按心率做校正，得到 **QTc（corrected QT）**。常见两种校正公式：
> - **Bazett 公式（QTcB）**：`QTcB = QT / √RR`，对应 `EGTESTCD = QTCBAG`、`EGTEST = QTcB Interval, Aggregate`；
> - **Fridericia 公式（QTcF）**：`QTcF = QT / ∛RR`，对应 `EGTESTCD = QTCFAG`、`EGTEST = QTcF Interval, Aggregate`。
> 原文明确：QT 校正方法通过检验名称的受控术语表达，不能只写一个 `QTC` 了事。不同公式结果不同，必须用不同的 `EGTESTCD` 区分。

---

## 4. 关键派生规则

1. **记录何时创建**：每做一次心电图、每产生一个可报告的项目，就建一条记录。没有结果的项目不要建“空行”，除非是要表达“没做”（`EGSTAT = NOT DONE`）。原文逐搏示例明确说：“If there is no result to be reported, then the row would not be included.”
2. **`EGTESTCD`/`EGTEST` 的选择**：常规 10 秒心电图用 `(EGTESTCD)`/`(EGTEST)`，Holter 用 `(HETESTCD)`/`(HETEST)`。聚合结果用 `...AG`（如 `PRAG`、`QRSAG`、`QTAG`、`QTCFAG`），逐搏结果用 `...SB`/`...SM`（如 `PRSB`、`QRSSB`、`RRSM`）。代码必须来自对应 codelist，且短名/长名一一对应。
3. **`EGORRES` 的填写**：按设备/中心实验室返回的原样填写。数值结果保留原始精度与单位（如 `0.151` sec）；文字结果保留原始表述（如 `ATRIAL FIBRILLATION`）。不要在这里做单位换算。
4. **`EGSTRESC`/`EGSTRESN` 的标准化**：把 `EGORRES` 转成标准单位/标准表述。间期通常统一到 `msec`：`0.15 sec → 150 msec`；文字同义词统一（`NONE`/`NEG`/`NEGATIVE` → `NEGATIVE`）。若标准结果是数值，写入 `EGSTRESN`；文字结果只写 `EGSTRESC`。
5. **`EGORRESU`/`EGSTRESU` 的统一**：单位必须来自 `(UNIT)`。同一项目在全库内应使用一致的标准单位（如所有间期用 `msec`），否则跨受试者汇总会出错。
6. **`EGCAT` 的分层**：测量类用 `MEASUREMENT`，间期类用 `INTERVAL`，异常发现类用 `FINDING`。整体解释 `INTP` 可放 `FINDING` 或不填 `EGCAT`，按项目约定统一即可，但不要一份研究里两种做法混用。
7. **`EGPOS` 的记录**：体位必须记录（常见 `SUPINE`）。如果同一访视先仰卧后站立做了两次心电图，要分别记录，并用 `EGTPT`/`EGREPNUM` 或时间区分。
8. **`EGMETHOD`/`EGLEAD` 的记录**：`EGMETHOD` 写方法（如 `12 LEAD STANDARD`），`EGLEAD` 写测量导联（如 `LEAD II`）。不要把所有导联信息都塞进 `EGMETHOD`，也不要把方法写进 `EGLEAD`。
9. **`EGREFID` 的使用**：对于非逐搏的聚合结果，原文要求为每一份唯一心电图填 `EGREFID`，以便把 SDTM 数据与心电图仓库中的实际波形匹配。逐搏结果通常没有仓库标识，可不填。
10. **`EGXFN` 的使用**：当提交心电波形文件时，`EGXFN` 填文件名与路径；不提交波形文件时留空。它和 `EGREFID` 是“标识 + 文件位置”的搭配。
11. **QTc 的派生**：`QTCBAG`/`QTCFAG` 若由申办方根据 `QTAG` 和 `RRAG` 计算，则 `EGDRVFL = Y`、`EGORRES` 留空，派生值写 `EGSTRESC`/`EGSTRESN`；若由中心实验室直接返回，则值写 `EGORRES`，`EGDRVFL` 留空。原文对此有明确说明，不能两种做法混着来。
12. **`EGREPNUM` 的使用**：同一时间点/同一访视内，同一项目重复测量多次（如从连续记录中提取多个 10 秒片段）时，用 `EGREPNUM` 编号。它只解决“重复”的唯一性，不表示时间顺序。
13. **`EGBEATNO` 的使用**：逐搏数据用 `EGBEATNO` 标识心搏序号。原文示例中第一个心搏没有 RR 测量，因为前面没有可用于计算 RR 的 R 波；这种情况就不建 RR 行，而不是建空行。
14. **`EGSTAT = NOT DONE` 的处理**：计划做但没做（设备故障、受试者拒绝）时，建一条 `EGSTAT = NOT DONE` 的记录，`EGREASND` 写原因，结果类变量留空。有结果时 `EGSTAT` 必须为空。
15. **`EGDTC`/`EGDY`**：`EGDTC` 是检查时间，ISO 8601；`EGDY` 是相对 `RFSTDTC` 的研究日，规则同其他域（无 0）。逐搏数据的 `EGDTC` 可以是该心搏的时间（原文示例精确到 0.1 秒）。
16. **时间点变量**：`EGTPT`/`EGTPTNUM`/`EGELTM`/`EGTPTREF`/`EGRFTDTC` 用于描述“相对某个参考点的计划时间”。例如“末次给药后 1 小时”：`EGTPT = 1 HR`、`EGTPTNUM = 1`、`EGELTM = PT1H`、`EGTPTREF = PREVIOUS DOSE`、`EGRFTDTC` = 给药时间。
17. **`EGEVAL`/`EGEVALID` 的使用**：研究者判读填 `EGEVAL = INVESTIGATOR`；心脏病学家复核填 `EGEVAL = CARDIOLOGIST` 或使用 `EGEVALID` 区分具体医生；中心实验室自动判读可填 `VENDOR`。只有主观判读才需要，机器测量值不需要。
18. **`EGLOBXFL` 的派生**：在 `RFXSTDTC` 之前、同一 `EGTESTCD` 的最后一条非缺失记录标 `Y`。它是操作性派生指标，不是“基线”本身；基线用 `EGBLFL` 或 ADaM。
19. **整体解释的处理**：`EGTESTCD = INTP`/`EGTEST = Interpretation` 记录“整份心电图是正常还是异常”的结论，`EGORRES`/`EGSTRESC` 用 `NORMAL`/`ABNORMAL` 等文字。解释通常由研究者或心脏病学家做出，用 `EGEVAL` 说明角色；同一份心电图有两位判读者时，用 `EGGRPID` 分组、用 `EGEVAL`/`EGEVALID` 区分，不要合并成一条。
20. **临床意义的处理（v3.4）**：v3.4 起 `EGCLSIG` 是 EG 的标准 Record Qualifier，用于记录**采集到的**临床意义（`Y`/`N`/空），通常与 `EGEVAL`/`EGEVALID` 配套。若显著性不是采集值而是申办方按规则推导的，应放 ADaM 或 SUPPEG 并在 define 说明；不要把两种来源混在 `EGCLSIG` 里。`EGCLSIG` 也不应替代 `EGORRES`/`EGSTRESC`——它只回答“是否有临床意义”，不回答“结果是什么”。
21. **`EGCLSIG` 的取值**：用 `(NY)` 的 `Y`/`N`，未采集留空；不要写 `YES`/`NO`/`CLINICALLY SIGNIFICANT`。同一发现若有两位判读者各自判断临床意义，应按评价者分记录（`EGEVAL`/`EGEVALID` 区分），而不是把两个结论塞进一行。

---

## 5. 与其他域的关系

- **与 [[DM_人口学]]**：`USUBJID` 必须存在于 DM；`EGDY` 依赖 `RFSTDTC`；`EGLOBXFL` 依赖 `RFXSTDTC`。DM 的 `ARMCD`/`ACTARMCD` 可用于分层分析。
- **与 [[VS_生命体征]]**：这是最容易混的邻居。VS 的 `VSHR`（心率）来自生命体征测量；EG 的 `EGHRMN`（ECG Mean Heart Rate）来自心电图设备。两者可以在同一访视都有值，但来源不同、用途不同。**不要因为数值接近就把二者合并**，也不要只交一个。
- **与 [[LB_实验室检查]]**：心肌损伤标志物（肌钙蛋白、CK-MB）在 LB；心电图改变在 EG。两者常一起支持心脏安全性分析，但域边界清晰。
- **与 [[AE_不良事件]]**：心电图异常若被判定为不良事件（如“房颤”“QT 间期延长”），AE 记录事件本身（`AETERM`、`AESTDTC`、`AESEV`、`AESER`），EG 记录检查结果（`EGTESTCD`、`EGORRES`）。两者可以用 [[RELREC_记录关系]] 关联，但不要互相复制。
- **与 [[CE_临床事件]]**：心血管临床事件（心肌梗死、卒中）进 CE；EG 只提供心电图证据。
- **与 [[SUPP_补充限定]]（SUPPEG）**：v3.4 起“临床意义”由标准变量 `EGCLSIG` 承载，不再默认放 SUPPEG。只有 `EGCLSIG` 装不下的判读备注、设备型号等非标信息才进 SUPPEG；若某项目仍沿用 3.3 的 SUPPEG（`QNAM = EGCLSIG`），升级时应迁回标准变量并清理重复。
- **与 [[RELREC_记录关系]]**：当需要把某条 EG 异常记录与某条 AE、某条临床事件关联时，用 RELREC。原文示例用 `EGGRPID` 做组内关联，但跨域关联仍应使用 RELREC。
- **与 QT 域**：若研究使用 ECG QT Correction Model Data（QT）域，EG 的 `QTCIAG1`/`QTCIAG2` 等自定义校正代码要与 QT 域的模型参数对应，且在研究层面统一约定含义。原文要求申办方清楚记录每个 `EGTESTCD` 代表什么。
- **与参考范围/额外变量**：EG 变量表没有 `EGORNRLO`/`EGORNRHI`/`EGNRIND`；若项目收集了心电图的参考范围，可按原文 Assumption 增加这些变量，并用 `EGNRIND` 表示 `HIGH`/`LOW`。原文同时说明，EG 一般不用 `--MODIFY`、`--BODSYS`、`--SPEC`、`--SPCCND`、`--FAST`、`--SEV`，且**不建议使用 `--LOINC`**。
- **与 [[CO_评论]]**：对心电图的自由文本评论放 CO，不要塞进 `EGORRES`。

---

## 6. 完整示例记录

下面演示受试者 `ABC-001-001` 在访视 1（基线）做的一份 12 导联心电图：心率、PR、QRS、QT、派生的 QTcF，以及整体解释。假设 `RFSTDTC = 2024-03-01`，心电图时间为 2024-03-01 09:00，因此 `EGDY = 1`。

| STUDYID | DOMAIN | USUBJID | EGSEQ | EGREFID | EGTESTCD | EGTEST | EGCAT | EGPOS | EGORRES | EGORRESU | EGSTRESC | EGSTRESN | EGSTRESU | EGMETHOD | EGLEAD | EGDRVFL | EGEVAL | EGCLSIG | VISITNUM | VISIT | EGDTC | EGDY |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| ABC-001 | EG | ABC-001-001 | 1 | ECG-0001 | EGHRMN | ECG Mean Heart Rate | MEASUREMENT | SUPINE | 62 | beats/min | 62 | 62 | beats/min | 12 LEAD STANDARD | LEAD II | | | | 1 | BASELINE | 2024-03-01T09:00 | 1 |
| ABC-001 | EG | ABC-001-001 | 2 | ECG-0001 | PRAG | PR Interval, Aggregate | INTERVAL | SUPINE | 0.16 | sec | 160 | 160 | msec | 12 LEAD STANDARD | LEAD II | | | | 1 | BASELINE | 2024-03-01T09:00 | 1 |
| ABC-001 | EG | ABC-001-001 | 3 | ECG-0001 | QRSAG | QRS Duration, Aggregate | INTERVAL | SUPINE | 0.10 | sec | 100 | 100 | msec | 12 LEAD STANDARD | LEAD II | | | | 1 | BASELINE | 2024-03-01T09:00 | 1 |
| ABC-001 | EG | ABC-001-001 | 4 | ECG-0001 | QTAG | QT Interval, Aggregate | INTERVAL | SUPINE | 0.40 | sec | 400 | 400 | msec | 12 LEAD STANDARD | LEAD II | | | | 1 | BASELINE | 2024-03-01T09:00 | 1 |
| ABC-001 | EG | ABC-001-001 | 5 | ECG-0001 | QTCFAG | QTcF Interval, Aggregate | INTERVAL | SUPINE | | | 430 | 430 | msec | 12 LEAD STANDARD | LEAD II | Y | | | 1 | BASELINE | 2024-03-01T09:00 | 1 |
| ABC-001 | EG | ABC-001-001 | 6 | ECG-0001 | INTP | Interpretation | FINDING | SUPINE | NORMAL | | NORMAL | | | 12 LEAD STANDARD | | | PRINCIPAL INVESTIGATOR | N | 1 | BASELINE | 2024-03-01T09:00 | 1 |

**这个例子在演示什么**：

- 行 1：心率是测量值，`EGCAT = MEASUREMENT`，单位 `beats/min`，原值与标准值一致。
- 行 2–4：PR、QRS、QT 三个间期原始收集单位是 `sec`，标准单位统一为 `msec`，所以 `EGSTRESC`/`EGSTRESN` 分别是 160、100、400，体现“原值→标准值”的单位换算。
- 行 5：QTcF 是申办方根据 QT 和 RR 派生出来的，因此 `EGORRES` 为空、`EGDRVFL = Y`，派生值 430 写在 `EGSTRESC`/`EGSTRESN`。这正是原文强调的处理方式。
- 行 6：整体解释 `INTP`，结果是 `NORMAL`，`EGEVAL = PRINCIPAL INVESTIGATOR` 表示由主要研究者判读；`EGCLSIG = N` 表示该判读被采集为“无临床意义”（v3.4 标准变量）。若本行是“房颤”等异常发现且判读者认为有临床意义，则应填 `EGCLSIG = Y`，并在该发现行上同样标 `EGEVAL`。
- 六条记录共用 `EGREFID = ECG-0001` 和 `EGDTC`，审阅者可以据此判断它们来自同一份心电图；`EGSEQ` 保证唯一。

---

## 7. 常见错误与 Pinnacle 21 常报问题

1. **`EGTESTCD` 不在对应 codelist**：把 Holter 代码写进常规心电图，或自造 `QT`、`HR` 之类。P21 常见提示大意是“值不在 codelist EGTESTCD/HETESTCD 中”。必须按数据类型选对 codelist。
2. **`EGTESTCD` 与 `EGTEST` 不匹配**：如 `QTCFAG` 配 `QTcB Interval, Aggregate`。短名/长名必须一一对应，QTcB 与 QTcF 不能混。
3. **单位换算只改单位不改数值**：`EGORRES = 0.16 sec`，却把 `EGSTRESC` 也写成 `0.16`、`EGSTRESU = msec`。标准值应换算为 160。
4. **`EGSTRESC` 为空但 `EGORRES` 有值**：`EGSTRESC` 是 Exp，必须填；常见于只映射原值。
5. **`EGSTRESN` 填了文字结果**：如把 `ATRIAL FIBRILLATION` 塞进数值变量。文字结果只放 `EGSTRESC`。
6. **`EGSTAT = NOT DONE` 却有结果**：两者互斥；有结果时 `EGSTAT` 必须为空。
7. **`EGREASND` 单独出现**：没有 `NOT DONE` 却填原因。
8. **派生 QTc 的处理不一致**：申办方自己算的 QTcF 却填了 `EGORRES` 且 `EGDRVFL` 为空；或中心实验室返回的值却标 `EGDRVFL = Y`。原文对两种来源有明确区分。
9. **`EGDRVFL = Y` 但 `EGORRES` 有值**：原文说派生记录的 `EGORRES` 可以为空；若同时有原值和派生值，需确认是否应拆成两条记录，不能含混。
10. **`EGDTC` 非 ISO 8601**：写成 `2024/03/01 09:00`、`01-MAR-2024`。逐搏时间也要符合 ISO 8601（可带小数秒）。
11. **`EGDY` 算成 0 或差一天**：`EGDTC = RFSTDTC` 时应为 1。
12. **`EGSEQ` 重复**：同一 `USUBJID` 内两条记录 `EGSEQ` 相同。P21 常见提示大意是“--SEQ 在受试者内不唯一”。
13. **`USUBJID` 不在 DM 中**：P21 常见提示大意是“USUBJID 不在 DM 中”。
14. **（v3.4）临床意义仍写进 SUPPEG**：`EGCLSIG` 在 v3.4 已是 EG 标准变量，直接放 EG 行（`Y`/`N`/空）即可；把采集到的临床意义继续塞 SUPPEG，会造成同一信息两处表达、分析困难。
15. **`EGLEAD`/`EGMETHOD` 混用**：把 `12 LEAD STANDARD` 写进 `EGLEAD`，或把 `LEAD II` 写进 `EGMETHOD`。
16. **`EGEVAL` 填了姓名/日期**：它是 `(EVAL)` 角色代码，不是人名也不是日期。
17. **逐搏数据缺 `EGBEATNO`**：同一份记录里多个心搏无法区分，导致 `EGSEQ` 之外没有业务唯一性。
18. **重复测量缺 `EGREPNUM`**：同一时间点多个 10 秒片段无法区分，审阅者会误以为是重复录入。
19. **（v3.4）仍按 3.3 的 43 变量表建 spec**：漏掉 `EGCLSIG`，临床意义没有标准落点；define 与数据集都要补这一列。
20. **（v3.4）`EGCLSIG` 取值不规范**：写成 `YES`/`NO`、`CLINICALLY SIGNIFICANT` 或把文字结论塞进去；应为 `(NY)` 的 `Y`/`N` 或空。
21. **（v3.4）`EGBEATNO` 的角色仍写成 Variable Qualifier**：v3.4 已改为 Identifier，define 的 Role 属性必须同步；否则元数据与 IG 不一致。

---

## 8. v3.4 与 v3.3 差异（对照）

**v3.4 基线**：EG 在 SDTMIG v3.4（对应 SDTM v2.0）中仍是 Findings 域，`eg.xpt`，结构为“每心电图观察 × 每重复 × 每时间点一行，或每观察 × 每心搏 × 每访视一行”，Key 为 `STUDYID, USUBJID, EGTESTCD, VISITNUM, EGTPTREF, EGTPTNUM`，共 **44 个变量**（v3.3 为 43 个）。

| 变化 | v3.3 | v3.4 | 影响 |
|---|---|---|---|
| 新增变量 | — | `EGCLSIG`（Clinically Significant, Collected，Record Qualifier，Perm，C66742/NY） | 采集到的临床意义成为标准字段，替代“临床意义只能进 SUPPEG”的旧做法 |
| 删除变量 | — | 无 | — |
| 角色 | `EGBEATNO` 为 Variable Qualifier | `EGBEATNO` 改为 Identifier | 它是逐搏记录的定位键；define 的 Role 需同步 |
| 结构/CT | 43 变量；结构同左 | 44 变量；结构不变；`(EGTESTCD)`/`(EGTEST)`、`(HETESTCD)`/`(HETEST)`、`(EGSTRESC)` 随 CT 版本更新 | 按 v3.4 CT 复核常规与 Holter 两套代码、QTc 相关代码 |

**从 3.3 升级到 3.4 的动作**：①新增 `EGCLSIG`，把采集到的临床意义从 SUPPEG 迁回标准变量，并保留 `EGEVAL`/`EGEVALID` 说明判读者；②把 `EGBEATNO` 的 Role 改为 Identifier；③按 v3.4 CT 复核 `EGTESTCD`/`EGTEST`、`HETESTCD`/`HETEST` 与 QTc 代码；④更新 define 的 `SDTMIGVER = 3.4`、`SDTMVER = 2.0`，并确认 `EGXFN`/`EGREFID` 与波形文件的对应关系不变。

---

## 相关笔记

- [[00_SDTM教程总索引]]
- [[03_域的分类与数据集结构]]
- [[04_变量角色与Core属性]]
- [[05_变量命名与派生规则]]
- [[06_日期时间与ISO8601]]
- [[07_受控术语与编码]]
- [[VS_生命体征]]
- [[LB_实验室检查]]
- [[AE_不良事件]]
- [[CE_临床事件]]
- [[DM_人口学]]
- [[SUPP_补充限定]]
- [[RELREC_记录关系]]
- [[09_DefineXML与Pinnacle21]]
- [[10_版本差异_v3.3与v3.4]]
