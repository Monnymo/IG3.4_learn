---
title: LB 实验室检查（Laboratory Test Results）
tags:
  - SDTM
  - SDTMIG34
  - 发现类
  - LB
category: 发现类域
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
related:
  - "[[00_SDTM教程总索引]]"
  - "[[DM_人口学]]"
  - "[[VS_生命体征]]"
  - "[[EG_心电图检查]]"
  - "[[SUPP_补充限定]]"
  - "[[GF_基因组学发现]]"
  - "[[BS_生物样本发现]]"
  - "[[BE_生物样本事件]]"
  - "[[CP_细胞表型发现]]"
created: 2026-12-06
---

# LB 实验室检查（Laboratory Test Results）

> 一句话：LB 是实验室检查的“主仓库”——血常规、生化、尿常规这些常规化验，一个检验项目、一个时间点、一个受试者一行；它也是所有发现类域“原值 / 标准值 / 数值结果”三件套的标准范本。
>
> 读者定位：零基础。读完能看懂 LB 的 spec，彻底搞清楚 `LBORRES`/`LBSTRESC`/`LBSTRESN`、原单位/标准单位、原参考范围/标准参考范围、`LBNRIND` 与临床意义的区别，并能处理按 `LBCAT` 拆分数据集。
>
> 版本：**SDTMIG v3.4**（对应 SDTM v2.0），本域共 62 个变量；与 v3.3（50 个变量）的差异见第 8 节，3.3 仅作对照。

分类：发现类域 ｜ 总索引：[[00_SDTM教程总索引]] ｜ 相关：[[DM_人口学]]、[[VS_生命体征]]、[[EG_心电图检查]]、[[SUPP_补充限定]]、[[RELREC_记录关系]]、[[GF_基因组学发现]]、[[BS_生物样本发现]]、[[BE_生物样本事件]]、[[CP_细胞表型发现]]

---

## 1. 用途与适用场景

LB（Laboratory Test Results）属于 **Findings（发现类）** 域，原文定义是：包含实验室检查数据，如 **hematology（血液学）**、**clinical chemistry（临床化学/生化）** 和 **urinalysis（尿液分析）**。原文同时明确：**这个域不包括微生物学（microbiology）和药代动力学（pharmacokinetic）数据**，它们有各自独立的域。

LB 回答的问题非常广：

1. **这个受试者的某项化验值是多少**：白细胞、血红蛋白、ALT、肌酐、血糖、尿蛋白……
2. **和参考范围比是高还是低**：`LBNRIND = HIGH`/`LOW`/`NORMAL`。
3. **原始单位和标准单位分别是什么**：`g/L` 与 `g/dL`、`IU/L` 与 `U/L`。
4. **这个结果是 collected 还是 derived**：`LBDRVFL`。
5. **这个样本是什么类型、用什么方法测的**：`LBSPEC`、`LBMETHOD`、`LBANMETH`。
6. **这个化验做没做、样本能不能用、为什么没做**：`LBSTAT`、`LBSPCUFL`、`LBREASND`。
7. **结果属于什么量表/类型、最低检出限多少**：`LBRESSCL`、`LBRESTYP`、`LBLLOD`。
8. **研究者认为有没有临床意义**：v3.4 起可直接用 `LBCLSIG` 收集。
9. **毒性分级是多少**：`LBTOX`/`LBTOXGR`（如 CTCAE 分级）。

**什么时候用 LB：**

- 中心实验室或本地实验室返回的血常规、生化、尿常规、凝血、电解质等；
- 方案要求按访视采集的实验室检查；
- 需要提交参考范围、异常标志、临床意义（v3.4 用 `LBCLSIG`，3.3 及更早通常放 SUPPLB）时；
- 需要按 `LBCAT` 拆分成多个物理数据集（如 `lbchem.xpt`、`lbhema.xpt`、`lburin.xpt`）时。

**什么时候不用 LB：**

- **微生物培养、鉴定、药敏** → 分别进 [[MB_微生物学样本]]、[[MS_微生物药敏]]。
- **血药浓度、药代参数** → 进 [[PC_药代动力学浓度]]、[[PP_药代动力学参数]]。
- **生命体征**（血压、心率、体温、呼吸） → 进 [[VS_生命体征]]。
- **心电图** → 进 [[EG_心电图检查]]。
- **免疫原性检测**（抗体、ADA） → 进 [[IS_免疫原性样本评估]]。
- **病理/显微镜形态学** → 按 [[MI_显微镜发现]] 等相应域处理，不要塞进 LB。
- **样本采集、处理、储存、运输、销毁等生命周期事件** → v3.4 用 [[BE_生物样本事件]]；样本本身的检查/表征 → [[BS_生物样本发现]]；基因/细胞层面的发现 → [[GF_基因组学发现]]、[[CP_细胞表型发现]]。不要把样本管理信息当化验结果。

> **零基础提示：LB 的“三件套”到底是什么？**
> 任何一个实验室结果，CDISC 都希望你从三个层次表达：
> 1. **原值**：`LBORRES`（字符）+ `LBORRESU`（原单位）——实验室/CRF 上原样是什么；
> 2. **标准字符值**：`LBSTRESC`（字符）+ `LBSTRESU`（标准单位）——换算/标准化后的值，用字符存；
> 3. **标准数值**：`LBSTRESN`（Num）——当标准结果是数值时，用数值存，便于统计。
> 举例：白蛋白原值 `30 g/L`，标准单位用 `g/dL`，则 `LBORRES = 30`、`LBORRESU = g/L`、`LBSTRESC = 3.0`、`LBSTRESN = 3.0`、`LBSTRESU = g/dL`。**原值不能丢，标准值不能空**，这是 LB 最核心的规矩。

> **零基础提示：`LBNRIND` 和“临床意义”是一回事吗？**
> 不是。`LBNRIND` 是“**参考范围指示**”——这个值相对于参考范围是高、低还是正常（`HIGH`/`LOW`/`NORMAL`/`ABNORMAL` 等）。它**不是**“临床意义”。v3.4 把临床意义（clinically significant，是/否）做成了 LB 的标准变量 `LBCLSIG`，可直接收集；v3.3 及更早没有这个变量，通常放在 SUPPLB 里（`QNAM = LBCLSIG`）。无论哪个版本，都不要把临床意义塞进 `LBNRIND`。

---

## 2. 数据集结构

| 项目 | 内容 |
|---|---|
| 所属类别 | Findings（发现类） |
| 数据集文件 | `lb.xpt`，或按 `LBCAT` 拆成多个（如 `lbchem.xpt`、`lbhema.xpt`、`lburin.xpt`） |
| 数据集 Label | Laboratory Test Results |
| 结构（one record per …） | One record per lab test per time point per visit per subject（每个受试者每个访视每个时间点每个检验项目一行） |
| Key | `STUDYID, USUBJID, LBTESTCD, LBSPEC, VISITNUM, LBTPTREF, LBTPTNUM` |
| 是否有 `--SEQ` | **有**，即 `LBSEQ`，Req |
| 数据集版本声明 | `SDTMIGVER = 3.4`、`SDTMVER = 2.0`（define 中声明） |
| 典型记录量级 | 很大：一个受试者一次访视的生化 + 血常规 + 尿常规可达几十到上百行；全研究常达数十万行 |
| 排序 | 常按 `USUBJID, LBDTC, LBCAT, LBSCAT, LBSEQ` |
| 变量前缀 | `LB` |

**一句话判断“什么进 LB、什么不进”**：只要是**临床实验室对体液/组织样本做出的化验结果**（血、尿、生化、凝血等），就进 LB；微生物、药代、生命体征、心电图、免疫原性、基因组/细胞表型各有专属域。

**关于按 `LBCAT` 拆分数据集**：LB 数据量通常很大，很多项目会按类别拆成多个物理文件（如生化、血液学、尿常规各一个 XPT）。拆分时要注意：

- 每个拆分文件仍是 `DOMAIN = LB`，变量集完全相同，只是记录按 `LBCAT` 分开；
- 文件名可以不同（如 `lbchem.xpt`），但 define 中要说明拆分逻辑和每个文件的 Label；
- `LBSEQ` 在拆分文件内仍需唯一；如果拆分后重新编号，要在 define 中说明；
- 拆分不改变“一行一个检验项目”的结构，也不改变任何变量的含义；
- 审阅者可能把拆分文件“拼起来”看，所以 `USUBJID`、`LBTESTCD`、`LBDTC` 等键必须跨文件一致。

---

## 3. 变量逐个说明

下面按 v3.4 规范表顺序列出 **全部 62 个变量**（v3.3 的 50 个 + 新增 13 个 − 移除 `LBSTREFC`）。`Perm` 变量一个不省。为便于阅读分成六组，组内顺序与源表一致。

### 3.1 标识类（Identifier）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| STUDYID | Study Identifier | Char | Identifier | Req | 研究编号 | 全研究统一的研究标识 |
| DOMAIN | Domain Abbreviation | Char | Identifier | Req | 固定值 `LB` | 本域缩写；拆分文件也仍是 `LB` |
| USUBJID | Unique Subject Identifier | Char | Identifier | Req | 全研究唯一 | 必须是 DM 中存在的受试者 |
| LBSEQ | Sequence Number | Num | Identifier | Req | 任意有效整数 | 域内序号，保证同一受试者记录唯一 |
| LBGRPID | Group ID | Char | Identifier | Perm | 自由文本/编号 | 把同一组相关记录串起来，如一次采血的多项化验 |
| LBREFID | Specimen ID | Char | Identifier | Perm | 内部/外部样本标识 | 样本 ID；用于回溯中心实验室样本 |
| LBSPID | Sponsor-Defined Identifier | Char | Identifier | Perm | 申办方自定义 | CRF 行号或实验室内部编号 |

### 3.2 主题、同义与检测属性（Topic / Synonym / Test Attribute）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| LBTESTCD | Lab Test or Examination Short Name | Char | Topic | Req | C65047（LBTESTCD） | 检验项目短名，≤8 字符；如 `ALT`、`ALB`、`WBC`、`PH` |
| LBTEST | Lab Test or Examination Name | Char | Synonym Qualifier | Req | C67154（LBTEST） | 项目可读名称，≤40 字符；如 `Alanine Aminotransferase`、`Albumin` |
| LBTSTCND | Test Condition | Char | Variable Qualifier | Perm | C181175（TESTCOND） | **检测条件**：本次检测在什么条件下进行，如 `FASTING`（空腹）、`NONFASTING`（非空腹）、`POSTDOSE`（给药后）、`INDUCED`（诱导后）。同一项目在不同条件下结果解释不同时必填，用于区分记录、避免把不同条件的结果混在一起 |
| LBBDAGNT | Binding Agent | Char | Variable Qualifier | Perm | 自由文本/受控词 | **结合剂**：检测中所用的结合/识别试剂名称或标识，如抗体、抗原、探针、适配体；常与 `LBTESTCD`、`LBTSTCND` 一起说明免疫类/分子类检测的特异性来源 |
| LBTSTOPO | Test Operational Objective | Char | Variable Qualifier | Perm | C181170（TSTOPOBJ） | **检测操作目的**：这次检测在操作层面要达到什么目标，如筛查（`SCREEN`）、确认（`CONFIRM`）、定量（`QUANTIFY`）、定性（`QUALIFY`）、监测（`MONITOR`）；用于区分同一检验项目在不同流程环节的用途 |

### 3.3 分组类（Grouping）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| LBCAT | Category for Lab Test | Char | Grouping Qualifier | Exp | `*`，常用 `HEMATOLOGY`、`CHEMISTRY`、`URINALYSIS` | 检验大类；拆分数据集的主要依据 |
| LBSCAT | Subcategory for Lab Test | Char | Grouping Qualifier | Perm | `*`，如 `DIFFERENTIAL`、`COAGULATION`、`LIVER FUNCTION`、`ELECTROLYTES` | 大类下的细分 |

### 3.4 结果类（Result / Variable Qualifier）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| LBORRES | Result or Finding in Original Units | Char | Result Qualifier | Exp | 原始结果，字符型 | 原样收集的结果，如 `30`、`MODERATE`、`-` |
| LBORRESU | Original Units | Char | Variable Qualifier | Exp | C71620（UNIT） | `LBORRES` 的单位，如 `g/L`、`IU/L`、`%` |
| LBRESSCL | Result Scale | Char | Record Qualifier | Perm | C177910（RSLSCLRS） | **结果量表**：说明结果属于哪种测量量表，如定量（`QUANTITATIVE`）、半定量（`SEMIQUANTITATIVE`）、定性/有序（`QUALITATIVE`、`ORDINAL`）。它帮助审阅者判断 `LBORRES`/`LBSTRESC` 该按数值还是按类别理解 |
| LBRESTYP | Result Type | Char | Record Qualifier | Perm | C179588（RESTYPRS） | **结果类型**：描述结果的表达类型，如数值型（`NUMERIC`）、字符型（`TEXT`）、分类（`CATEGORICAL`）、滴度（`TITER`）；与 `LBRESSCL` 配合，说明结果为何种形态 |
| LBCOLSRT | Collected Summary Result Type | Char | Record Qualifier | Perm | C177908（COLSTYP） | **收集的汇总结果类型**：当采集到的值本身是汇总值时使用，如均值（`MEAN`）、最大值（`MAXIMUM`）、最小值（`MINIMUM`）、中位数（`MEDIAN`）、合计（`SUM`）。用于区分“逐次原始结果”和“已汇总结果”，避免把汇总值误当单次观测 |
| LBORNRLO | Reference Range Lower Limit in Orig Unit | Char | Variable Qualifier | Exp | 字符型 | 原单位下的参考范围下限；只对连续型结果填 |
| LBORNRHI | Reference Range Upper Limit in Orig Unit | Char | Variable Qualifier | Exp | 字符型 | 原单位下的参考范围上限；可含 `<` 等符号（如 `<200`） |
| LBLLOD | Lower Limit of Detection | Char | Variable Qualifier | Perm | 字符型（数值+单位或与结果单位一致） | **最低检出限**：本检测方法能可靠检出的最低浓度/量值。结果报为 `<LLOD`、`BLQ`（低于定量限）或“未检出”时，用它说明该方法的检出下限，使审阅者知道“未检出”不是零。单位应与 `LBORRESU`/`LBSTRESU` 一致，定义口径写在 define |
| LBSTRESC | Character Result/Finding in Std Format | Char | Result Qualifier | Exp | C102580（LBSTRESC） | 标准化后的字符结果；如 `3.0`、`NEGATIVE` |
| LBSTRESN | Numeric Result/Finding in Standard Units | Num | Result Qualifier | Exp | 数值 | 标准结果是数值时，从 `LBSTRESC` 转成数值 |
| LBSTRESU | Standard Units | Char | Variable Qualifier | Exp | C71620（UNIT） | `LBSTRESC`/`LBSTRESN` 的标准单位 |
| LBSTNRLO | Reference Range Lower Limit-Std Units | Num | Variable Qualifier | Exp | 数值 | 标准单位下的参考范围下限；只对连续型结果填 |
| LBSTNRHI | Reference Range Upper Limit-Std Units | Num | Variable Qualifier | Exp | 数值 | 标准单位下的参考范围上限；只对连续型结果填 |
| LBSTNRC | Reference Range for Char Rslt-Std Units | Char | Variable Qualifier | Perm | 字符型 | 字符型/等级型结果的参考范围，如 `NEGATIVE to TRACE`、`YELLOW` |

### 3.5 记录限定与补充（Record Qualifier / Variable Qualifier）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| LBNRIND | Reference Range Indicator | Char | Variable Qualifier | Exp | C78736（NRIND）：`NORMAL`、`HIGH`、`LOW`、`ABNORMAL` 等 | 结果相对于参考范围的位置；**不是临床意义**（临床意义用 `LBCLSIG`） |
| LBSTAT | Completion Status | Char | Record Qualifier | Perm | C66789（ND）：`NOT DONE` 或空 | 表示化验没做；有结果时必须为空 |
| LBREASND | Reason Test Not Done | Char | Record Qualifier | Perm | 自由文本 | 与 `LBSTAT = NOT DONE` 配套，如 `SPECIMEN LOST`、`SUBJECT REFUSED` |
| LBNAM | Vendor Name | Char | Record Qualifier | Perm | 实验室名称/标识 | 执行检测的实验室 |
| LBLOINC | LOINC Code | Char | Synonym Qualifier | Perm | LOINC 代码 | 检验项目的 LOINC 编码；词典名/版本在 define 的外部 codelist 中声明 |
| LBSPEC | Specimen Type | Char | Record Qualifier | Perm | C78734（SPECTYPE） | 样本类型，如 `SERUM`、`PLASMA`、`URINE`、`DNA`、`RNA` |
| LBSPCCND | Specimen Condition | Char | Record Qualifier | Perm | C78733（SPECCOND） | 样本状况，如 `HEMOLYZED`、`ICTERIC`、`LIPEMIC` |
| LBSPCUFL | Specimen Usability for the Test | Char | Record Qualifier | Perm | C66742（NY） | **样本对本检测的可用性**：用 `Y`/`N` 标识该样本是否满足本项检测要求。样本量不足、严重溶血、污染、容器错误等导致“样本在但不能用”时，用 `N` 并配合 `LBSTAT = NOT DONE`/`LBREASND` 说明；`Y` 表示可用 |
| LBMETHOD | Method of Test or Examination | Char | Record Qualifier | Perm | C85492（METHOD） | 检测方法（实验操作层面），如 `EIA`、`ELECTROPHORESIS`、`DIPSTICK` |
| LBANMETH | Analysis Method | Char | Record Qualifier | Perm | C160922（LBANMET） | **分析方法**：结果测定/数据分析所用的技术方法，如免疫分析、比色法、色谱法、PCR 等。与 `LBMETHOD` 区分：后者偏“怎么处理样本/做什么实验”，前者偏“用什么分析技术读出结果” |
| LBTMTHSN | Test Method Sensitivity | Char | Record Qualifier | Perm | C179589（TSTMTHSN） | **检测方法灵敏度**：描述该检测方法的灵敏度水平/敏感性分类，用于说明对低浓度分析物的检出能力；与 `LBLLOD` 一起支撑“未检出”的解释 |
| LBLOBXFL | Last Observation Before Exposure Flag | Char | Record Qualifier | Exp | C66742（NY）：`Y` 或空 | 标识 `RFXSTDTC` 之前最后一个非缺失值 |
| LBBLFL | Baseline Flag | Char | Record Qualifier | Perm | C66742（NY）：`Y` 或空 | 标识基线值；保留是为向后兼容，正式基线在 ADaM |
| LBFAST | Fasting Status | Char | Record Qualifier | Perm | C66742（NY）：`Y`/`N`/`U` 或空 | 空腹状态；`U` 表示未知 |
| LBDRVFL | Derived Flag | Char | Record Qualifier | Perm | C66742（NY）：`Y` 或空 | 标识派生记录；`Y` 时 `LBORRES` 可为空，派生值在 `LBSTRESC`/`LBSTRESN` |
| LBTOX | Toxicity | Char | Variable Qualifier | Perm | `*` | 毒性描述；引用外部毒性量表（如 CTCAE）的名称/版本需在 define 声明 |
| LBTOXGR | Standard Toxicity Grade | Char | Record Qualifier | Perm | `*` | 毒性分级；数值量表只写数字（如 `2`，不写 `Grade 2`） |
| LBCLSIG | Clinically Significant, Collected | Char | Record Qualifier | Perm | C66742（NY）：`Y`/`N` 或空 | **临床意义（直接收集）**：研究者对本次结果是否有临床意义的判断，`Y` = 有临床意义、`N` = 无。v3.4 新增的标准变量，替代 3.3 时代把 `LBCLSIG` 放进 SUPPLB 的做法；它表达“研究者判断”，与 `LBNRIND`（相对参考范围的位置）不是一回事 |

### 3.6 时间类（Timing）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| VISITNUM | Visit Number | Num | Timing | Exp | 访视编号 | 临床访视数值编号 |
| VISIT | Visit Name | Char | Timing | Perm | 访视名称 | 方案定义的访视名 |
| VISITDY | Planned Study Day of Visit | Num | Timing | Perm | 计划研究日 | 以 `RFSTDTC` 为基准的计划访视日 |
| TAETORD | Planned Order of Element within Arm | Num | Timing | Perm | 整数 | 该评估所在元素在臂内的计划顺序 |
| EPOCH | Epoch | Char | Timing | Perm | C99079（EPOCH） | 评估所属研究阶段 |
| LBDTC | Date/Time of Specimen Collection | Char | Timing | Exp | ISO 8601 datetime or interval | 样本采集日期/时间 |
| LBENDTC | End Date/Time of Specimen Collection | Char | Timing | Perm | ISO 8601 datetime or interval | 样本采集结束日期/时间；用于 24 小时尿等跨时段采集 |
| LBDY | Study Day of Specimen Collection | Num | Timing | Perm | 整数，无 0 | 相对 `RFSTDTC` 的研究日 |
| LBENDY | Study Day of End of Observation | Num | Timing | Perm | 整数，无 0 | 采集结束日的研究日 |
| LBTPT | Planned Time Point Name | Char | Timing | Perm | 文本 | 计划时间点名称，如 `Start`、`5 min post` |
| LBTPTNUM | Planned Time Point Number | Num | Timing | Perm | 整数 | `LBTPT` 的数值版本，用于排序 |
| LBELTM | Planned Elapsed Time from Time Point Ref | Char | Timing | Perm | ISO 8601 duration | 相对固定参考点的计划经过时间，如 `-PT15M`、`PT8H` |
| LBTPTREF | Time Point Reference | Char | Timing | Perm | 文本 | 固定参考点名称，如 `PREVIOUS DOSE`、`PREVIOUS MEAL` |
| LBRFTDTC | Date/Time of Reference Time Point | Char | Timing | Perm | ISO 8601 datetime or interval | `LBTPTREF` 指定参考点的日期/时间 |
| LBPTFL | Point in Time Flag | Char | Timing | Perm | C66742（NY）：`Y` 或空 | **时点标志**：用 `Y` 标识该记录是某个特定时间点（point in time）的单次观测，而不是一段时间内的汇总/多次结果；常与 `LBTPT`/`LBTPTNUM` 配合，便于分析时筛出“某一时点的值” |
| LBPDUR | Planned Duration | Char | Timing | Perm | ISO 8601 duration | **计划时长**：计划采集/观察持续多久，如 24 小时尿 `PT24H`、动态监测 `PT8H`。它描述“计划”，与 `LBENDTC` 记录的“实际结束时间”不同；用于需要持续采集的样本 |

### 3.7 易混变量补充说明

- **`LBTESTCD` vs `LBTEST`**：短名/长名一对，必须来自 C65047/C67154 且一一对应。`LBTESTCD` ≤8 字符；`LBTEST` ≤40 字符。注意同一项目在不同实验室可能有不同写法，必须映射到同一套 CT。
- **`LBTSTCND` / `LBBDAGNT` / `LBTSTOPO`（v3.4 新增）**：三者都在“检测属性”层，但含义不同——`LBTSTCND` 是检测条件（空腹/给药后等），`LBTSTOPO` 是操作目的（筛查/确认/定量等），`LBBDAGNT` 是所用的结合剂。它们回答“这次检测是在什么条件、为了什么、用什么识别试剂做的”，不是结果本身。
- **`LBCAT` vs `LBSCAT`**：`LBCAT` 是大类（`HEMATOLOGY`/`CHEMISTRY`/`URINALYSIS`），`LBSCAT` 是大类下的细分（如血液学里的 `DIFFERENTIAL`、生化里的 `LIVER FUNCTION`）。拆分数据集按 `LBCAT`，不是按 `LBSCAT`。
- **`LBORRES` vs `LBSTRESC` vs `LBSTRESN`**：三者是“原值 / 标准字符 / 标准数值”。`LBORRES` 一定按原样（含单位外的符号，如 `-`、`<2.5`）；`LBSTRESC` 是标准化后的字符；`LBSTRESN` 只在标准结果是纯数值时填。**不能只填 `LBORRES` 而空着 `LBSTRESC`**（后者是 Exp）。
- **`LBRESSCL` / `LBRESTYP`（v3.4 新增）**：`LBRESSCL` 说“结果按什么量表表达”（定量/半定量/定性），`LBRESTYP` 说“结果的形态是什么”（数值/字符/分类/滴度）。二者用于让审阅者不打开原始数据也能判断结果该怎么读，不是重复信息。
- **`LBCOLSRT`（v3.4 新增）**：只在“采集到的值本身是汇总值”时填（均值、最大值、总计等）；普通逐次检测结果留空。不要把它与 `LBDRVFL` 混用——`LBDRVFL` 说“这条是申办方派生的”，`LBCOLSRT` 说“这条是实验室给的汇总值”。
- **`LBORRESU` vs `LBSTRESU`**：原单位 vs 标准单位。原文示例中白蛋白 `30 g/L` 换算为 `3.0 g/dL`，所以 `LBORRESU = g/L`、`LBSTRESU = g/dL`，两边数值不同。单位必须来自 C71620（UNIT）的 Submission Value；若单位不在 CT，先找数学等价单位（原文举例 `g/L` 与 `mg/mL` 等价，但 CT 只收 `g/L`），仍没有才申请新术语。
- **`LBORNRLO`/`LBORNRHI` vs `LBSTNRLO`/`LBSTNRHI`**：原单位参考范围（Char）vs 标准单位参考范围（Num）。前者可以带符号（如 `LBORNRHI = "<200"`），后者必须是纯数值（如 `LBSTNRHI = 199`）。原文示例胆固醇就是 `LBORNRHI = "<200"`、`LBSTNRHI = 199`。**只对连续型结果填**；等级型/字符型结果留空。
- **`LBLLOD`（v3.4 新增）vs `LBORRES`**：当结果是“未检出/低于检出限”时，`LBORRES`/`LBSTRESC` 写 `<0.1` 这类表达，`LBLLOD` 写方法的检出下限 `0.1`；`LBLLOD` 不是结果，也不要写进 `LBSTRESN`。
- **`LBSTNRC`**：字符型/等级型结果的参考范围，如尿蛋白 `NEGATIVE to TRACE`、尿色 `YELLOW`。当使用 `LBSTNRC` 时，`LBORNRLO`、`LBORNRHI`、`LBSTNRLO`、`LBSTNRHI` 应为空（原文 Assumption 明确）。
- **`LBNRIND` vs `LBCLSIG`**：`LBNRIND` 是参考范围指示（`HIGH`/`LOW`/`NORMAL`/`ABNORMAL`）；`LBCLSIG` 是研究者判断的“有无临床意义”（`Y`/`N`）。原文 Assumption 明确 `LBNRIND` “should not be used to indicate clinical significance”。v3.4 用 `LBCLSIG` 表达临床意义（3.3 时代放 SUPPLB）。
- **`LBSTAT` vs `LBREASND` vs `LBSPCUFL`**：`LBSTAT` 只能 `NOT DONE` 或空；`LBREASND` 只在 `NOT DONE` 时填；“样本在但不可用”（如溶血、量不足）应先由 `LBSPCUFL = N` 表达，再按情况给出 `LBSTAT`/`LBREASND`。
- **`LBMETHOD` vs `LBANMETH`（v3.4 新增）**：`LBMETHOD` 是检测/实验方法（`DIPSTICK`、`EIA`），`LBANMETH` 是结果分析技术（色谱、PCR、比色等）；不要用 `LBANMETH` 覆盖或替代 `LBMETHOD`。
- **`LBTMTHSN`（v3.4 新增）**：描述方法灵敏度/敏感性级别，不是“结果是否敏感”；不要填成 `Y`/`N`。
- **`LBLOBXFL` vs `LBBLFL`**：`LBLOBXFL` 是“给药前最后一次观测”，Exp；`LBBLFL` 是“基线标志”，Perm，且原文说明它保留是为向后兼容，正式基线在 ADaM。
- **`LBFAST`**：空腹状态，`Y`/`N`/`U` 或空。不是所有化验都需要空腹信息；但血脂、血糖等项目常需要。
- **`LBTOX`/`LBTOXGR`**：毒性描述与分级，引用外部量表（如 NCI CTCAE）。`LBTOXGR` 若来自数值量表，只写数字（如 `2`），不要写 `Grade 2`。量表名称/版本在 define 的外部 codelist 中声明。
- **`LBDTC` vs `LBENDTC`**：`LBDTC` 是采集开始/时点，`LBENDTC` 是采集结束；24 小时尿这类跨时段采集两者都要填，普通瞬时采血通常只填 `LBDTC`。
- **`LBTPT`/`LBTPTNUM`/`LBELTM`/`LBTPTREF`/`LBRFTDTC`**：描述“相对参考点的计划时间”。例如“给药前 15 分钟”：`LBTPT = Pre-dose`、`LBTPTNUM = 1`、`LBELTM = -PT15M`、`LBTPTREF = Dosing`、`LBRFTDTC` = 给药时间。
- **`LBPTFL` / `LBPDUR`（v3.4 新增）**：`LBPTFL` 标“这一条是某时点单次观测”，`LBPDUR` 是“计划持续多久”。不要把每个结果都标 `LBPTFL = Y`，也不要把实际采集时长写进 `LBPDUR`（实际结束用 `LBENDTC`）。

> **零基础提示：为什么参考范围要存两套？**
> 因为原单位和标准单位可能不同。例如白蛋白原值 30 g/L，参考范围 35–50 g/L；换算成 g/dL 后，参考范围变成 3.5–5.0 g/dL。如果只存一套，审阅者就无法判断“这个 3.0 是高了还是低了”。所以：
> - `LBORNRLO`/`LBORNRHI` 存**原单位**下的 35/50；
> - `LBSTNRLO`/`LBSTNRHI` 存**标准单位**下的 3.5/5.0；
> - `LBNRIND` 存最终判断 `LOW`。
> 三者配合，才能既复现原始报告，又支持统一分析。

---

## 4. 关键派生规则

1. **记录何时创建**：每采一次样本、每出一个可报告的检验项目，就建一条记录。一次采血测了 20 个项目，就是 20 行；不同访视再各建一组。没有结果的项目不要随便建空行，除非要表达“没做”（`LBSTAT = NOT DONE`）。
2. **`LBTESTCD`/`LBTEST` 的映射**：把实验室原始项目名映射到 C65047/C67154。同一项目在全研究内必须用同一个代码；不同实验室的不同写法要统一。例如 `Alanine Aminotransferase` 统一为 `ALT`，不要一半 `ALT`、一半 `SGPT`。
3. **`LBCAT`/`LBSCAT` 的分层**：`LBCAT` 选 `HEMATOLOGY`/`CHEMISTRY`/`URINALYSIS` 等大类，`LBSCAT` 做细分（如 `DIFFERENTIAL`、`LIVER FUNCTION`）。`LBCAT` 是 Exp，建议必填；拆分数据集时它就是分区键。
4. **`LBORRES` 的填写**：按实验室报告原样填写，字符型。数值保留原始精度；定性结果保留原文（`NEGATIVE`、`+`、`TRACE`、`MODERATE`）；低于定量下限可写 `<2.5`。不要在这一步做单位换算。
5. **`LBORRESU` 的填写**：原单位必须来自 C71620（UNIT）。单位写法要统一（`g/L` 不是 `g/l`，`10^9/L` 不是 `10*9/L`）。若实验室单位不在 CT，先找数学等价单位，仍没有才按 CDISC 新术语流程申请。
6. **`LBSTRESC` 的派生**：把 `LBORRES` 转成标准格式。数值结果按标准单位换算（如 `30 g/L → 3.0 g/dL`），定性结果统一同义词（`NEG`/`NEGATIVE`/`NONE` → `NEGATIVE`）。`LBSTRESC` 是 Exp，**必须有值**。
7. **`LBSTRESN` 的派生**：当 `LBSTRESC` 是纯数值时，把它转成 Num 写入 `LBSTRESN`；文字结果（如 `NEGATIVE`、`MODERATE`）不写 `LBSTRESN`。低于检出限的 `<0.1` 也不是纯数值，不写 `LBSTRESN`。
8. **`LBSTRESU` 的确定**：标准单位必须来自 C71620（UNIT），且与 `LBSTRESC`/`LBSTRESN` 匹配。全研究同类项目应使用一致的标准单位（如所有白蛋白用 `g/dL`），否则跨受试者汇总会出错。
9. **`LBORNRLO`/`LBORNRHI` 的填写**：只对连续型结果填，按原单位。允许字符（如 `"<200"`、`">5"`）。等级型/字符型结果留空，改用 `LBSTNRC`。
10. **`LBSTNRLO`/`LBSTNRHI` 的派生**：把原单位参考范围换算到标准单位，必须是数值。原文示例胆固醇 `LBORNRHI = "<200"` 被处理为 `LBSTNRHI = 199`（申办方选择的上限值）；另一个申办方可能选别的值，但要在 define 中说明。**只对连续型结果填。**
11. **`LBSTNRC` 的使用**：字符型/等级型结果的参考范围，如 `NEGATIVE to TRACE`、`YELLOW`。使用它时，四个数值型参考范围变量应为空（原文 Assumption 明确）。
12. **`LBNRIND` 的派生**：根据结果与参考范围比较，填 `NORMAL`/`HIGH`/`LOW`/`ABNORMAL` 等 NRIND 值。它参照的是原单位或标准单位的参考范围，具体用哪套要在 define 的 Comments 中说明（原文 Assumption 要求）。**不要用它表达临床意义**，临床意义用 `LBCLSIG`。
13. **`LBSTAT = NOT DONE` 的处理**：样本不足、样本丢失、受试者拒绝、项目未做时，建一条 `LBSTAT = NOT DONE` 的记录，`LBREASND` 写原因，结果类变量留空。有结果时 `LBSTAT` 必须为空。原文示例“受试者为男性所以不做妊娠试验”就是这种记录。
14. **`LBDRVFL` 的派生**：如果一条记录是派生出来的（如两次 ALP 的平均值），`LBDRVFL = Y`，`LBORRES` 可以为空，派生值写 `LBSTRESC`/`LBSTRESN`。原文示例第 4 行就是 ALP 两次结果的平均值，标 `LBDRVFL = Y`。注意：**中心实验室按自己的流程计算出的值，在 SDTM 中视为 collected 而不是 derived**，不要因为“是算出来的”就标 `LBDRVFL = Y`；只有申办方在提交数据时额外派生的记录才标 `Y`。
15. **`LBLOBXFL` 的派生**：在 `RFXSTDTC` 之前、同一 `LBTESTCD` 的最后一条非缺失记录标 `Y`。它是操作性指标，不是基线本身。
16. **`LBFAST` 的记录**：按 CRF 收集空腹状态，`Y`/`N`/`U` 或空。血脂、血糖等项目应尽量填；不适用时留空。
17. **`LBTOX`/`LBTOXGR` 的派生**：按项目采用的毒性量表（如 CTCAE）把结果映射为毒性描述和分级。`LBTOXGR` 若来自数值量表，只写数字（如 `2`）。量表名称/版本在 define 的外部 codelist 中声明。
18. **`LBDTC`/`LBDY`**：`LBDTC` 是样本采集时间，ISO 8601；`LBDY` 是相对 `RFSTDTC` 的研究日，规则同其他域（无 0）。跨时段采集（24 小时尿）时，`LBDTC` 是开始、`LBENDTC` 是结束，`LBDY`/`LBENDY` 分别计算。
19. **时间点变量**：`LBTPT`/`LBTPTNUM`/`LBELTM`/`LBTPTREF`/`LBRFTDTC` 用于“相对参考点的计划时间”。例如给药前 15 分钟尿样：`LBTPT = Pre-dose`、`LBTPTNUM = 1`、`LBELTM = -PT15M`、`LBTPTREF = Dosing`、`LBRFTDTC` = 给药时间。
20. **拆分数据集的键一致性**：按 `LBCAT` 拆分后，每个文件仍是 `DOMAIN = LB`，变量集相同；`USUBJID`、`LBTESTCD`、`LBSPEC`、`LBDTC`、`LBSEQ` 的规则不变。define 要说明拆分逻辑；不要因为拆文件就改变变量含义或删列。
21. **`LBTSTCND` 的映射（v3.4）**：把“空腹/非空腹、给药前/后、诱导/未诱导”等检测条件映射到 C181175；同一 `LBTESTCD` 在同一访视出现不同条件时必须分别建记录并用 `LBTSTCND` 区分，否则统计会把不同条件混算。
22. **`LBTSTOPO` 的映射（v3.4）**：按流程环节把检测归入筛查/确认/定量/定性/监测等 C181170 值；它是“为什么做这次检测”，不是检测结果。
23. **`LBBDAGNT` 的填写（v3.4）**：免疫/分子类检测要记录所用的抗体、探针等结合剂名称或代码；无结合剂的化学显色法留空。
24. **`LBRESSCL`/`LBRESTYP` 的填写（v3.4）**：定量连续值用 `QUANTITATIVE`/`NUMERIC`；等级型（`+`、`MODERATE`）用 `QUALITATIVE`/`ORDINAL` + `CATEGORICAL`；滴度用 `TITER`。这两个变量是说明性元数据，不替代 `LBSTRESC`。
25. **`LBCOLSRT` 的填写（v3.4）**：只有采集值本身是均值/最大值/最小值/中位数/合计时才填 C177908 对应值；逐次检测值留空。
26. **`LBLLOD` 的填写（v3.4）**：按方法学写最低检出限（含单位口径），结果表达为 `<LLOD`/`BLQ`/未检出时必须有值；它是方法属性，不是每个正常结果的必填项。
27. **`LBSPCUFL` 的填写（v3.4）**：样本满足本检测要求填 `Y`；因溶血、脂血、量不足、污染等不可用填 `N`，并按需建 `LBSTAT = NOT DONE` 记录说明原因。
28. **`LBANMETH`/`LBTMTHSN` 的填写（v3.4）**：`LBANMETH` 填分析技术（C160922），`LBTMTHSN` 填方法灵敏度级别（C179589）；二者与 `LBMETHOD` 并存，不要互相替代。
29. **`LBCLSIG` 的收集（v3.4）**：按研究者判断填 `Y`/`N`，未收集留空；不要再把临床意义只写进 SUPPLB（v3.3 的做法仅用于历史数据）。
30. **`LBPTFL`/`LBPDUR` 的填写（v3.4）**：`LBPTFL = Y` 只标“时点单次观测”；`LBPDUR` 只写计划时长（ISO 8601 duration，如 `PT24H`），实际结束时间仍用 `LBENDTC`。

---

## 5. 与其他域的关系

- **与 [[DM_人口学]]**：`USUBJID` 必须存在于 DM；`LBDY`/`LBENDY` 依赖 `RFSTDTC`；`LBLOBXFL` 依赖 `RFXSTDTC`。DM 的 `ARMCD`/`ACTARMCD`、`SEX`、`AGE` 常用于实验室数据的亚组分析。
- **与 [[EX_暴露]]**：`LBLOBXFL`（给药前最后一次观测）和基线的判定依赖 EX 的最早给药时间；做“给药前后”比较时，用 `USUBJID` + `LBDTC` 与 EX 对齐。
- **与 [[VS_生命体征]]**：VS 是床旁测量的生命体征，LB 是实验室化验。两者都可能有“正常范围”，但变量体系和用途不同，不要混。
- **与 [[EG_心电图检查]]**：心电图结果在 EG，心肌酶/电解质在 LB；心脏安全性分析常同时用到两者，但域边界清晰。
- **与 [[MB_微生物学样本]] / [[MS_微生物药敏]]**：微生物培养、鉴定、药敏不在 LB。原文明确 LB 不包括 microbiology。
- **与 [[PC_药代动力学浓度]] / [[PP_药代动力学参数]]**：血药浓度和药代参数不在 LB。原文明确 LB 不包括 pharmacokinetic data。
- **与 [[IS_免疫原性样本评估]]**：免疫原性抗体/ADA 在 IS，常规化验在 LB。两者结构相似但主题不同。
- **与 [[AE_不良事件]]**：实验室异常若构成不良事件（如“ALT 升高”），AE 记录事件，LB 记录化验值；两者可用 [[RELREC_记录关系]] 关联。不要把 AE 的严重程度塞进 LB。
- **与 [[SUPP_补充限定]]（SUPPLB）**：v3.4 起临床意义用标准变量 `LBCLSIG`；实验室备注、额外参考信息仍可放 SUPPLB。v3.3 及更早没有 `LBCLSIG`，才把临床意义作为 SUPPLB 记录（`QNAM = LBCLSIG`）。`LBNRIND` 只表示参考范围位置。
- **与 [[BS_生物样本发现]]**：BS 描述样本本身的检查/表征结果；LB 是对样本做出的临床化验结果。同一份样本可同时有 BS 与 LB 记录，用 `LBREFID`/`BSREFID` 与 [[RELSPEC_相关样本_v3.4]] 关联。
- **与 [[BE_生物样本事件]]**：采集、处理、储存、运输、销毁等生命周期事件在 BE，不在 LB；BE 的 `BEREFID` 可通过 [[RELSPEC_相关样本_v3.4]] 与 LB 的 `LBREFID` 对应。
- **与 [[GF_基因组学发现]] / [[CP_细胞表型发现]]**：基因组变异/编辑、细胞表型与谱系等发现分别进 GF/CP，不塞进 LB；若同一份样本既有基因组结果又有常规化验，通过 `SPEC`/`REFID` 及 RELSPEC 建立关联。
- **与 [[RELREC_记录关系]]**：当需要把某条 LB 记录与某条 AE、某条临床事件、某条样本记录关联时，用 RELREC。
- **与拆分数据集**：如果按 `LBCAT` 拆成 `lbchem.xpt`/`lbhema.xpt`/`lburin.xpt`，它们逻辑上仍是一个 LB 域；跨文件分析时要先合并，键是 `USUBJID` + `LBTESTCD` + `LBSPEC` + `LBDTC`。

---

## 6. 完整示例记录

下面演示受试者 `ABC-001-001` 在访视 1（Week 1，`RFSTDTC = 2024-03-01`）的 7 条实验室记录：白蛋白（原单位换算）、碱性磷酸酶、白细胞、淋巴细胞（分类）、尿 pH、尿蛋白（等级型）、C 反应蛋白（低于检出限）。全部 `LBDTC = 2024-03-01`、`LBDY = 1`。

| STUDYID | DOMAIN | USUBJID | LBSEQ | LBTESTCD | LBTEST | LBCAT | LBSCAT | LBTSTCND | LBORRES | LBORRESU | LBLLOD | LBSTRESC | LBSTRESN | LBSTRESU | LBSTNRLO | LBSTNRHI | LBSTNRC | LBNRIND | LBCLSIG | LBSPCUFL | LBSTAT | LBREASND | LBSPEC | LBMETHOD | LBBLFL | LBFAST | LBDTC | LBDY |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| ABC-001 | LB | ABC-001-001 | 1 | ALB | Albumin | CHEMISTRY | | FASTING | 30 | g/L | | 3.0 | 3.0 | g/dL | 3.5 | 5 | | LOW | Y | Y | | | SERUM | | Y | Y | 2024-03-01 | 1 |
| ABC-001 | LB | ABC-001-001 | 2 | ALP | Alkaline Phosphatase | CHEMISTRY | | FASTING | 398 | IU/L | | 398 | 398 | IU/L | 40 | 160 | | HIGH | Y | Y | | | SERUM | | Y | Y | 2024-03-01 | 1 |
| ABC-001 | LB | ABC-001-001 | 3 | WBC | Leukocytes | HEMATOLOGY | | | 5.9 | 10^9/L | | 5.9 | 5.9 | 10^9/L | 4 | 11 | | NORMAL | N | Y | | | BLOOD | | | | 2024-03-01 | 1 |
| ABC-001 | LB | ABC-001-001 | 4 | LYMLE | Lymphocytes | HEMATOLOGY | DIFFERENTIAL | | 6.7 | % | | 6.7 | 6.7 | % | 25 | 40 | | LOW | N | Y | | | BLOOD | | | | 2024-03-01 | 1 |
| ABC-001 | LB | ABC-001-001 | 5 | PH | pH | URINALYSIS | | | 7.5 | | | 7.5 | | | 5.00 | 9.00 | | NORMAL | N | Y | | | URINE | | | | 2024-03-01 | 1 |
| ABC-001 | LB | ABC-001-001 | 6 | PROT | Protein | URINALYSIS | | | MODERATE | | | MODERATE | | | | | NEGATIVE to TRACE | ABNORMAL | N | Y | | | URINE | DIPSTICK | | | 2024-03-01 | 1 |
| ABC-001 | LB | ABC-001-001 | 7 | CRP | C-Reactive Protein | CHEMISTRY | | | <0.1 | mg/L | 0.1 | <0.1 | | | | | | | N | Y | | | SERUM | | | | 2024-03-01 | 1 |

**这个例子在演示什么**：

- 行 1：白蛋白原值 `30 g/L`，标准单位 `g/dL`，所以 `LBSTRESC`/`LBSTRESN = 3.0`；原参考范围 35–50 g/L 换算为标准范围 3.5–5 g/dL；`LBNRIND = LOW`；`LBCLSIG = Y` 表示研究者认为该低白蛋白有临床意义；`LBTSTCND = FASTING` 说明是空腹样本。
- 行 2：碱性磷酸酶原单位与标准单位相同（`IU/L`），`LBORRES` 与 `LBSTRESC`/`LBSTRESN` 一致；值 398 高于上限 160，`LBNRIND = HIGH`；`LBCLSIG = Y`。
- 行 3：白细胞计数，`LBCAT = HEMATOLOGY`，参考范围内，`LBNRIND = NORMAL`；`LBSPEC = BLOOD`；`LBCLSIG = N`。
- 行 4：淋巴细胞，`LBSCAT = DIFFERENTIAL` 展示分类细项；值 6.7% 低于 25–40%，`LBNRIND = LOW`。
- 行 5：尿 pH，`LBCAT = URINALYSIS`。注意 `LBSTRESC = 7.5` 但 `LBSTRESN` 为空、`LBSTRESU` 为空，与原文示例一致；参考范围为数值型 5.00–9.00。
- 行 6：尿蛋白是等级型结果（`MODERATE`），没有数值参考范围，改用 `LBSTNRC = NEGATIVE to TRACE`；`LBNRIND = ABNORMAL`；`LBMETHOD = DIPSTICK`。
- 行 7（v3.4 新增变量示例）：CRP 结果报为 `<0.1 mg/L`（低于检出限），`LBLLOD = 0.1` 说明方法的最低检出限；`LBSTRESC = <0.1` 保留“低于检出限”的语义，`LBSTRESN` 留空（不是纯数值）；`LBCLSIG = N`。
- 六行的 `LBBLFL = Y` 表示均为基线；`LBFAST` 只在白蛋白、ALP、CRP 这类受空腹影响的项目上填 `Y`，其他留空；所有行的 `LBSPCUFL = Y` 表示样本可用于对应检测。

如果再补一条“没做”的记录，可以写成：`LBTESTCD = ALB`、`LBSPCUFL = N`（样本溶血不可用）、`LBSTAT = NOT DONE`、`LBREASND = SPECIMEN HEMOLYZED`、`LBORRES`/`LBSTRESC`/`LBSTRESN` 全空。这样审阅者能区分“样本不可用/没做”与“数据丢失”。

---

## 7. 常见错误与 Pinnacle 21 常报问题

1. **`LBTESTCD` 不在 C65047（LBTESTCD）**：自造 `SGPT`、`ALT1`。P21 常见提示大意是“值不在 codelist LBTESTCD 中”。应映射到标准代码（ALT）。
2. **`LBTESTCD` 与 `LBTEST` 不匹配**：如 `ALT` 配 `Aspartate Aminotransferase`。两者必须一一对应。
3. **只填 `LBORRES` 不填 `LBSTRESC`**：`LBSTRESC` 是 Exp，必须有值；常见于只做了“原样搬运”。
4. **单位换算只改单位不改值**：`LBORRES = 30 g/L`，`LBSTRESC` 也写 `30` 但 `LBSTRESU = g/dL`。标准值应换算为 3.0。
5. **`LBSTRESN` 填了文字结果**：把 `NEGATIVE`、`MODERATE`、`<0.1` 塞进数值变量。文字/低于检出限的结果只放 `LBSTRESC`。
6. **单位不在 C71620（UNIT）或大小写混乱**：`g/l`、`10*9/L`、`IU/ml`。应使用 CT Submission Value。
7. **参考范围只填一套**：只填 `LBORNRLO`/`LBORNRHI`，不填 `LBSTNRLO`/`LBSTNRHI`（或反之）。连续型结果应两套都填。
8. **把带符号的参考范围硬塞进数值变量**：`LBSTNRHI = "<200"`。`LBSTNRHI` 是 Num，只能是数值；`LBORNRHI` 才可以带 `<`。
9. **等级型结果误填数值参考范围**：尿蛋白 `MODERATE` 却填了 `LBORNRLO/HI`。应改用 `LBSTNRC`（如 `NEGATIVE to TRACE`），四个数值参考范围留空。
10. **`LBNRIND` 当临床意义用**：把 `LBNRIND = ABNORMAL` 当作“有临床意义”。v3.4 用 `LBCLSIG`；v3.3 时代放 SUPPLB 的 `LBCLSIG`。
11. **`LBSTAT = NOT DONE` 却有结果**：两者互斥；有结果时 `LBSTAT` 必须为空。
12. **`LBREASND` 单独出现**：没有 `NOT DONE` 却填原因。
13. **`LBDRVFL = Y` 但 `LBORRES` 有值且未说明**：派生记录应把派生值放 `LBSTRESC`/`LBSTRESN`，`LBORRES` 可为空；若同时有原值和派生值，应确认是否应拆成两条记录。
14. **`LBDTC` 非 ISO 8601**：写成 `2024/03/01`、`01-MAR-2024`，或把只有年月的日期补成具体日。
15. **`LBDY` 算成 0 或差一天**：`LBDTC = RFSTDTC` 时应为 1。P21 常见提示大意是“--DY 不应为 0”或“--DY 计算不一致”。
16. **`LBSEQ` 重复**：同一 `USUBJID` 内两条记录 `LBSEQ` 相同。P21 常见提示大意是“--SEQ 在受试者内不唯一”。
17. **`USUBJID` 不在 DM 中**：P21 常见提示大意是“USUBJID 不在 DM 中”。
18. **拆分数据集后键不一致**：`lbchem.xpt` 与 `lbhema.xpt` 的 `USUBJID` 格式不同，或 `LBSEQ` 在不同文件重复但未说明。拆分不改变键规则。
19. **把微生物/药代数据放进 LB**：违反原文“LB 不包括 microbiology / pharmacokinetic”的边界。
20. **仍用 v3.3 的 50 变量旧表（v3.4 特有错误）**：缺 `LBTSTCND`、`LBBDAGNT`、`LBTSTOPO`、`LBRESSCL`、`LBRESTYP`、`LBCOLSRT`、`LBLLOD`、`LBSPCUFL`、`LBANMETH`、`LBTMTHSN`、`LBCLSIG`、`LBPTFL`、`LBPDUR` 这 13 个 v3.4 变量，或在 define 中仍声明 50 个变量。应按 v3.4 的 62 个变量建库。
21. **提交已被 v3.4 移除的 `LBSTREFC`（v3.4 特有错误）**：v3.4 已删除该变量，变量表和 define 中都不要再出现；历史 3.3 数据迁移时也要把它清掉或按项目映射处理。
22. **临床意义只放 SUPPLB、不填 `LBCLSIG`（v3.4 特有错误）**：v3.4 已有标准变量 `LBCLSIG`，仍把临床意义全部留在 SUPPLB，会导致标准变量缺失、审阅者看不到判断。
23. **`LBLLOD` 口径错误（v3.4 特有错误）**：把未知的检出限硬填成 `0`，或单位与 `LBORRESU`/`LBSTRESU` 不一致；应写方法实际检出限并统一单位。
24. **`LBTSTCND`/`LBTSTOPO` 自造值（v3.4 特有错误）**：不用 C181175/C181170，自己写 `空腹`、`筛查` 等中文或非标准值；应映射到受控术语 Submission Value。
25. **`LBSPCUFL` 用了 Y/N 以外的值（v3.4 特有错误）**：如写 `USABLE`、`NA`；该变量用 C66742（NY），只能 `Y`/`N`。
26. **`LBANMETH` 与 `LBMETHOD` 颠倒（v3.4 特有错误）**：把色谱/比色等分析技术填进 `LBMETHOD`，把 `DIPSTICK` 填进 `LBANMETH`；两者语义不同，应按定义分列。
27. **`LBPTFL`/`LBPDUR` 误用（v3.4 特有错误）**：把每个结果都标 `LBPTFL = Y`，或把实际采集时长（应从 `LBDTC`/`LBENDTC` 得出）写进 `LBPDUR`。`LBPDUR` 只表示计划时长。
28. **给 LB 擅自加列**：如 `LBREF`、`LBCLSIG` 在 3.3 时代私加（v3.4 的 `LBCLSIG` 是标准变量，不算私加）。非标信息应进 SUPPLB；LB 的 Assumption 只把 `--BODSYS`、`--SEV` 列为“一般不用”，但也不代表可以随意加列。

---

## 8. v3.4 与 v3.3 差异（对照）

**v3.4 基线**：本域在 SDTMIG v3.4（对应 SDTM v2.0）中仍是 Findings 域，结构为 “One record per lab test per time point per visit per subject”，Key 为 `STUDYID, USUBJID, LBTESTCD, LBSPEC, VISITNUM, LBTPTREF, LBTPTNUM`，共 **62 个变量**。数据仍是 `lb.xpt` 或按 `LBCAT` 拆分，主干结构与 v3.3 一致，差异集中在新增检测属性/结果描述变量和临床意义变量。

| 变化 | v3.3 | v3.4 | 影响 |
|---|---|---|---|
| 变量总数 | 50 | 62 | 建库/define 按 62 个变量，不能沿用 50 变量旧表 |
| 新增检测属性变量 | — | `LBTSTCND`、`LBBDAGNT`、`LBTSTOPO` | 可表达检测条件、结合剂、检测操作目的，支持免疫/分子类检测的精细描述 |
| 新增结果描述变量 | — | `LBRESSCL`、`LBRESTYP`、`LBCOLSRT`、`LBLLOD` | 明确结果量表/类型、汇总结果类型、最低检出限，提升“未检出/汇总值”的可解释性 |
| 新增方法/样本变量 | — | `LBSPCUFL`、`LBANMETH`、`LBTMTHSN` | 可表达样本可用性、分析方法、方法灵敏度，与 `LBMETHOD` 分工更清晰 |
| 新增临床意义变量 | 通常放 SUPPLB（`QNAM = LBCLSIG`） | `LBCLSIG`（LB 标准变量） | 临床意义可直接在 LB 收集，SUPPLB 不再是唯一途径 |
| 新增时点变量 | — | `LBPTFL`、`LBPDUR` | 可标“时点单次观测”和“计划时长”，便于时间点分析与持续采集描述 |
| 删除变量 | `LBSTREFC` | — | v3.4 变量表不再有该变量，迁移时删除其列及 define 声明 |
| 结构 / Key | 同 | 同 | 仍是每检验项目/时间点/访视/受试者一行，Key 不变 |
| Core / Role | — | 新增变量均为 Perm | 不强制填写，但一旦使用必须符合定义与 CT |
| CT / 外部编码 | 旧 CT 版本 | CT 版本更新 | `LBTESTCD`/`LBTEST`、`(UNIT)`、`(NRIND)`、`(SPECTYPE)`、`(SPECCOND)`、`(METHOD)`、LOINC、毒性量表版本需复核并在 define 声明 |

**从 3.3 升级到 3.4 的动作**：

1. 按 `v34_LB.txt` 重建变量表，补齐 13 个新增变量，删除 `LBSTREFC`；变量顺序、Type/Role/Core 与源表逐行一致。
2. define 版本声明改为 `SDTMIGVER = 3.4`、`SDTMVER = 2.0`；外部 codelist（LOINC、毒性量表）版本同步。
3. 已有数据评估是否可补 `LBTSTCND`、`LBLLOD`、`LBSPCUFL`、`LBCLSIG` 等；能补的补，补不了的留空（Perm）。
4. 把原先放 SUPPLB 的临床意义迁到 `LBCLSIG`，并清理 SUPPLB 中的重复 `QNAM = LBCLSIG`（按项目迁移策略保留历史记录）。
5. 复核拆分的 `lbchem.xpt`/`lbhema.xpt`/`lburin.xpt` 变量集是否都升级到 62 个变量，Key 与跨文件键保持一致。
6. 全项目级差异见 [[10_版本差异_v3.3与v3.4]]；3.3 只作对照，不再作为当前基准。

---

## 相关笔记

- [[00_SDTM教程总索引]]
- [[03_域的分类与数据集结构]]
- [[04_变量角色与Core属性]]
- [[05_变量命名与派生规则]]
- [[06_日期时间与ISO8601]]
- [[07_受控术语与编码]]
- [[DM_人口学]]
- [[EX_暴露]]
- [[VS_生命体征]]
- [[EG_心电图检查]]
- [[IS_免疫原性样本评估]]
- [[MB_微生物学样本]]
- [[MS_微生物药敏]]
- [[PC_药代动力学浓度]]
- [[AE_不良事件]]
- [[SUPP_补充限定]]
- [[RELREC_记录关系]]
- [[GF_基因组学发现]]
- [[BS_生物样本发现]]
- [[BE_生物样本事件]]
- [[CP_细胞表型发现]]
- [[09_DefineXML与Pinnacle21]]
- [[10_版本差异_v3.3与v3.4]]
