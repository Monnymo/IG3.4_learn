---
title: VS 生命体征（Vital Signs）
tags:
  - SDTM
  - SDTMIG34
  - 发现类
  - VS
category: 发现类域
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
related:
  - "[[00_SDTM教程总索引]]"
  - "[[DM_人口学]]"
  - "[[PE_体格检查]]"
  - "[[LB_实验室检查]]"
  - "[[EG_心电图检查]]"
  - "[[SUPP_补充限定]]"
created: 2026-12-06
---

# VS 生命体征（Vital Signs）

> 一句话：VS 装的是“**每次访视量出来的那些基本生理数字**”——血压、脉搏、体温、呼吸、身高、体重、BMI、体表面积；一行一个测量项、一个时点。它最典型的特征是**收缩压和舒张压是两行**，绝不能写成“120/80”一行。
>
> 读者定位：零基础。读完能看懂 VS 的 spec、能正确拆血压、能区分 `VSORRES`/`VSSTRESC`/`VSSTRESN` 三个结果变量、知道单位怎么换算、知道体位和左右臂写在哪，并会用 v3.4 新增的 `VSTOX`/`VSTOXGR`/`VSCLSIG`。
> 版本：SDTMIG v3.4；v3.3 对照见第 8 节。

分类：发现类域 ｜ 总索引：[[00_SDTM教程总索引]] ｜ 相关：[[DM_人口学]]、[[PE_体格检查]]、[[LB_实验室检查]]、[[EG_心电图检查]]、[[SUPP_补充限定]]

---

## 1. 用途与适用场景

VS 是 **Findings（发现类）** 域。IG 的定义是：包含血压、体温、呼吸、体表面积、体质指数、身高、体重等测量在内的发现类数据。原文的“one record per”写得很清楚：**每个受试者、每次访视、每个时点、每个生命体征测量项一行**。

一条 VS 记录要回答五件事：

1. **量了什么**：`VSTESTCD`/`VSTEST`（如 `SYSBP` / `Systolic Blood Pressure`）；
2. **量出来多少**：`VSORRES`（原始值）+ `VSORRESU`（原始单位），再标准化到 `VSSTRESC`/`VSSTRESN`/`VSSTRESU`；
3. **什么状态下量的**：`VSPOS`（卧位/坐位/立位）、`VSLOC`（手臂）、`VSLAT`（左/右）；
4. **什么时候量的**：`VSDTC`/`VSDY`，多次测量还要 `VSTPT`/`VSTPTNUM`；
5. **有没有做、有没有异常**：`VSSTAT`/`VSREASND`；v3.4 还可用 `VSTOX`/`VSTOXGR` 记录毒性及分级、用 `VSCLSIG` 记录临床意义。

**什么时候用 VS**：

- 方案规定在每个访视测量的血压、脉搏、体温、呼吸频率。
- 身高、体重（包括筛选期和每次随访），以及据此计算的 BMI、BSA。
- 体位性血压（卧立位血压）：同一时点分别记录 `SUPINE` 与 `STANDING` 两套收缩压/舒张压。
- 多次重复测量（如连续测三次取均值）：用 `VSTPT`/`VSTPTNUM` 区分第 1/2/3 次，或用 `--REPNUM`（按 Findings 通用变量扩展）区分重复。
- 生命体征异常且研究者判断有临床意义：v3.4 直接用 `VSCLSIG` 记录；若按 CTCAE 分级，用 `VSTOX` + `VSTOXGR`。

**什么时候不用 VS**：

| 数据 | 应该去 | 原因 |
|---|---|---|
| 年龄、性别、种族、身高体重的“受试者属性”式记录 | [[DM_人口学]] | DM 只有 `AGE`/`AGEU`/`SEX`/`RACE` 等，**没有** `WEIGHT`/`HEIGHT`；体重身高按访视变化，天然属于 VS |
| 血常规、生化、心肌酶、血糖 | [[LB_实验室检查]] | 来自样本分析，不是床旁测量 |
| 12 导联心电图的波形、PR/QRS/QTc 间期 | [[EG_心电图检查]] | 电生理检查有专用域 |
| 医生体检发现的杂音、水肿、肝脾肿大 | [[PE_体格检查]] | 系统性体格检查描述 |
| 吸烟史、饮酒史、生育史 | [[SC_受试者特征]] | 受试者特征，不是每次测量 |
| 生命体征的“临床意义”评价 | VS 的 `VSCLSIG` | v3.4 起是 VS 标准变量，不再放 SUPPVS |
| 血压均值、BMI 变化率、较基线的差值 | ADaM（ADVS） | 派生分析量 |

> **零基础提示：为什么血压要拆成两行？**
> 因为 SDTM 是“**竖表**”：一行只能装一个测试项、一个结果。`VSTESTCD` 是“测试名”列，一行只能填一个名字。收缩压（`SYSBP`）和舒张压（`DIABP`）是两个不同的测试，因此必须是两条记录。
> 把 `120/80` 写进 `VSORRES`、或者把收缩压放 `VSORRES`、舒张压放 `VSORRESU`，都是结构性错误——CT 校验会直接失败，ADaM 也无法按测试项取值。正确做法是：两条记录，除 `VSTESTCD`/`VSTEST`/结果不同外，`USUBJID`、`VSDTC`、`VSPOS`、`VSLOC`、`VSLAT`、`VSTPT` 完全一致，用这些列把一对血压“配对”。

---

## 2. 数据集结构

| 项目 | 内容 |
|---|---|
| 所属类别 | Findings（发现类） |
| 数据集文件 | `vs.xpt` |
| 数据集 Label | Vital Signs（Version 3.4） |
| 结构（one record per …） | **One record per vital sign measurement per time point per visit per subject**（每个受试者、每次访视、每个时点、每个测量项一行） |
| Key 变量 | `STUDYID, USUBJID, VSTESTCD, VISITNUM, VSTPTREF, VSTPTNUM` |
| 是否有 `--SEQ` | **有**，`VSSEQ` 为 Req，受试者内唯一 |
| 典型记录量级 | 受试者数 × 访视数（约 8～15 次）× 每次 7～12 项（血压 2 + 脉搏 + 体温 + 呼吸 + 身高 + 体重 ± BMI/BSA）；一项 500 人的 II 期研究通常几万行 |
| 排序 | 通常按 `USUBJID`、`VISITNUM`、`VSTPTNUM`、`VSSEQ` 排序 |
| 变量前缀 | `VS` |

**关于“per time point”**：一次访视里如果只量一次血压，`VSTPT` 可以空；如果先坐 5 分钟量一次、再站起量一次，或者连续量三次，就必须用 `VSTPT`/`VSTPTNUM`（必要时加 `VSELTM`/`VSTPTREF`/`VSRFTDTC`）把时点说清楚，否则同一个 `VSTESTCD` 在同一访视出现多行却无法区分先后。

**一句话判断**：这条数据是“**床旁量出来的一个生理数字**”，进 VS；来自化验样本进 LB；来自心电图机进 EG；来自医生查体描述进 PE。

---

## 3. 变量逐个说明

按 v3.4 规范表顺序，共 **38 个变量**：标识 6 个、主题/分组 4 个、结果与体位 6 个、未做与部位 4 个、标志与毒性 6 个、时间 12 个。**全部列出，`Perm` 变量一个不省。**

### 3.1 标识类（Identifier）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| STUDYID | Study Identifier | Char | Identifier | Req | 研究编号，如 `ABC-001` | 全研究统一 |
| DOMAIN | Domain Abbreviation | Char | Identifier | Req | 固定值 `VS` | 每行都填 `VS` |
| USUBJID | Unique Subject Identifier | Char | Identifier | Req | 全研究唯一 | 必须与 [[DM_人口学]] 一致 |
| VSSEQ | Sequence Number | Num | Identifier | Req | 任意有效数字 | 受试者内唯一，保证唯一性与排序 |
| VSGRPID | Group ID | Char | Identifier | Perm | 自由文本 | 把一个受试者内一组相关记录串起来，例如“同一时点的收缩压+舒张压+脉搏”一组 |
| VSSPID | Sponsor-Defined Identifier | Char | Identifier | Perm | 自由文本 | 申办方自定义编号，常放 CRF 预印行号 |

> `VSGRPID` 不是配对血压的**必需**手段。血压配对首先靠“同一 `VSDTC` + 同一 `VSTPT` + 同一 `VSPOS` + 同一 `VSLOC`/`VSLAT`”这组自然键；`VSGRPID` 只是额外的显式分组。

### 3.2 主题与分组（Topic / Synonym / Grouping Qualifier）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| VSTESTCD | Vital Signs Test Short Name | Char | Topic | Req | C66741（VSTESTCD）：`SYSBP`、`DIABP`、`PULSE`、`TEMP`、`WEIGHT`、`HEIGHT`、`BMI` 等 | 测量项短名；≤8 字符，只能字母/数字/下划线，不能以数字开头 |
| VSTEST | Vital Signs Test Name | Char | Synonym Qualifier | Req | C67153（VSTEST）：`Systolic Blood Pressure`、`Diastolic Blood Pressure`、`Body Mass Index` 等 | `VSTESTCD` 的全名，≤40 字符，必须成对匹配 |
| VSCAT | Category for Vital Signs | Char | Grouping Qualifier | Perm | 受 CT 约束（`*`） | 类别。多数项目留空；若要把“血压”类项目归在一起，可填统一类别 |
| VSSCAT | Subcategory for Vital Signs | Char | Grouping Qualifier | Perm | 受 CT 约束（`*`） | 类别的进一步细分，比 `VSCAT` 更少用 |

> `VSTESTCD` 是 VS 的 **Topic**——它决定“这一行是什么”。同一受试者同一访视出现多个 `VSTESTCD`，是完全正常的；真正不允许的是同一“测试 + 时点 + 体位 + 部位”重复出现而无任何区分变量。

### 3.3 结果与体位（Result / Variable Qualifier）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| VSPOS | Vital Signs Position of Subject | Char | Record Qualifier | Perm | C71148（POSITION）：`SUPINE`、`SITTING`、`STANDING` | 测量时受试者的体位。体位性血压必须靠它区分 |
| VSORRES | Result or Finding in Original Units | Char | Result Qualifier | Exp | 原始数值字符，如 `154`、`98.2` | 按 CRF/原始数据原样记录的结果，**保留原始精度和原始单位体系** |
| VSORRESU | Original Units | Char | Variable Qualifier | Exp | C66770（VSRESU）：`mmHg`、`beats/min`、`C`、`F`、`kg`、`cm`、`in`、`LB` | `VSORRES` 的单位。**是 Exp**：只要结果有单位语义，这一列就必须存在 |
| VSSTRESC | Character Result/Finding in Std Format | Char | Result Qualifier | Exp | 标准化后的字符结果，如 `36.8`、`NEGATIVE` | 把 `VSORRES` 转成标准单位/标准写法后的字符版；定性结果也放这里 |
| VSSTRESN | Numeric Result/Finding in Standard Units | Num | Result Qualifier | Exp | 数值 | `VSSTRESC` 的数值版，供统计分析；只有数值型结果才填 |
| VSSTRESU | Standard Units | Char | Variable Qualifier | Exp | C66770（VSRESU）：`mmHg`、`beats/min`、`C`、`kg`、`cm` | `VSSTRESC`/`VSSTRESN` 对应的标准单位 |

> **结果“四件套”全是 Exp**：`VSORRES`、`VSORRESU`、`VSSTRESC`、`VSSTRESN`、`VSSTRESU` 这五个里，除 `VSORRES` 外的四个都是 Exp。这意味着：**不能只填原始值**。原始单位、标准结果、标准数值、标准单位必须齐全（定性结果可不填 `VSSTRESN`，但列必须存在）。这是 VS 与某些“只有 `--ORRES` 必填”的域最大的不同。

**单位换算的典型例子**（同一行内完成）：

| 项目 | `VSORRES` | `VSORRESU` | `VSSTRESC` | `VSSTRESN` | `VSSTRESU` |
|---|---|---|---|---|---|
| 体温 | `98.2` | `F` | `36.8` | `36.8` | `C` |
| 体重 | `199` | `LB` | `90.3` | `90.3` | `kg` |
| 身高 | `62` | `in` | `157.5` | `157.5` | `cm` |
| 收缩压 | `154` | `mmHg` | `154` | `154` | `mmHg` |

### 3.4 未做与部位（Record Qualifier）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| VSSTAT | Completion Status | Char | Record Qualifier | Perm | C66789（ND）：`NOT DONE` | 表示“这次没量”。**有结果时必须为空**；填了 `NOT DONE` 就不能有 `VSORRES` |
| VSREASND | Reason Not Performed | Char | Record Qualifier | Perm | 自由文本，如 `SUBJECT REFUSED`、`BROKEN EQUIPMENT` | 未做的原因，与 `VSSTAT = NOT DONE` 配套 |
| VSLOC | Location of Vital Signs Measurement | Char | Record Qualifier | Perm | C74456（LOC）：`ARM`、`FINGER` 等 | 测量部位。血压必须写清是哪只手臂（配合 `VSLAT`） |
| VSLAT | Laterality | Char | Result Qualifier | Perm | C99073（LAT）：`LEFT`、`RIGHT`、`BILATERAL` | 偏侧性。注意：VS 里 `VSLAT` 的角色是 **Result Qualifier**（不是 Variable Qualifier），照源表写即可 |

> `VSSTAT` 与“结果为 0”完全是两回事：体温 0 ℃ 是结果，`VSSTAT = NOT DONE` 是“没测”。P21 常报的一类问题是“`VSORRES` 有值却同时 `VSSTAT = NOT DONE`”，或反过来“`NOT DONE` 但 `VSREASND` 空且没有说明”。

### 3.5 标志与毒性（Record / Variable Qualifier）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| VSLOBXFL | Last Observation Before Exposure Flag | Char | Record Qualifier | Exp | C66742（NY）：`Y` 或空 | 首次暴露（`RFXSTDTC`）之前**最后一条非缺失**记录标 `Y`；由程序派生。**是 Exp**，列必须有 |
| VSBLFL | Baseline Flag | Char | Record Qualifier | Perm | C66742（NY）：`Y` 或空 | 申办方定义的基线标志；仅为向后兼容保留，**权威基线在 ADaM** |
| VSDRVFL | Derived Flag | Char | Record Qualifier | Perm | C66742（NY）：`Y` 或空 | 标记“派生记录”，如三次测量的均值、由身高体重算出的 BMI/BSA。派生记录的 `VSORRES` 可以为空，值放在 `VSSTRESC`/`VSSTRESN` |
| VSTOX | Toxicity | Char | Variable Qualifier | Perm | 自由文本，如 `HYPERTENSION`、`HYPOTENSION` | **毒性**：与该次生命体征测量相关的毒性/不良反应名称或类别，通常与 `VSTOXGR` 配套；无毒性时留空 |
| VSTOXGR | Standard Toxicity Grade | Char | Record Qualifier | Perm | 按 CTCAE 等标准的等级，如 `1`、`2`、`3`、`4` | **标准毒性分级**：对 `VSTOX` 所述毒性按方案采用的标准（如 CTCAE）分级；字符型，与 `VSTOX` 成对使用 |
| VSCLSIG | Clinically Significant, Collected | Char | Record Qualifier | Perm | C66742（NY） | **临床意义**：标识该测量结果是否被研究者判定为有临床意义（`Y`/`N`）。v3.4 起为 VS 标准变量，不再放 SUPPVS |

> `VSLOBXFL` 是 **Exp**，说明“给药前最后一次”在 VS 里被当作必须能回答的问题——它是计算基线变化、判断给药前异常的基础。`VSBLFL` 只是历史兼容，真正的基线选择在 ADaM 的 `ABLFL`。
>
> `VSTOX`/`VSTOXGR`/`VSCLSIG` 是 v3.4 新增的“异常评价”三件套：`VSCLSIG` 回答“有没有临床意义”，`VSTOX`/`VSTOXGR` 回答“是什么毒性、几级”。如果项目只做临床意义判断，用 `VSCLSIG` 即可；如果方案要求按 CTCAE 记录毒性等级，则 `VSTOX` 与 `VSTOXGR` 一起用。

### 3.6 时间类（Timing）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| VISITNUM | Visit Number | Num | Timing | Exp | 数值 | 访视编号，用于排序 |
| VISIT | Visit Name | Char | Timing | Perm | 方案定义，如 `SCREEN`、`BASELINE`、`WEEK 2` | 访视名称 |
| VISITDY | Planned Study Day of Visit | Num | Timing | Perm | 整数 | 计划访视日，以 `RFSTDTC` 为基准 |
| TAETORD | Planned Order of Element within Arm | Num | Timing | Perm | 整数 | 该测量所属元素在臂内的计划顺序 |
| EPOCH | Epoch | Char | Timing | Perm | C99079（EPOCH）：`SCREENING`、`TREATMENT`、`FOLLOW-UP` | 测量所属试验阶段 |
| VSDTC | Date/Time of Measurements | Char | Timing | Exp | ISO 8601 datetime or interval | 生命体征测量的实际日期时间。有具体时刻就写 `2024-02-28T08:45` |
| VSDY | Study Day of Vital Signs | Num | Timing | Perm | 整数，无 0 | 以 `RFSTDTC` 为基准的研究日 |
| VSTPT | Planned Time Point Name | Char | Timing | Perm | 自由文本，如 `START`、`5 MIN POST` | 计划时点名称；多次测量时用来区分“第几次/给药后多久” |
| VSTPTNUM | Planned Time Point Number | Num | Timing | Perm | 数值 | `VSTPT` 的数值版，用于排序 |
| VSELTM | Planned Elapsed Time from Time Point Ref | Char | Timing | Perm | ISO 8601 duration，如 `-PT15M`、`PT8H` | 相对参考时点的**计划经过时间**，是“时长”不是“时刻” |
| VSTPTREF | Time Point Reference | Char | Timing | Perm | 自由文本，如 `PREVIOUS DOSE`、`PREVIOUS MEAL` | `VSELTM`/`VSTPTNUM`/`VSTPT` 所指的固定参考点 |
| VSRFTDTC | Date/Time of Reference Time Point | Char | Timing | Perm | ISO 8601 datetime or interval | 上述参考点的实际日期时间 |

> **本域 v3.4 新增变量**：`VSTOX`、`VSTOXGR`、`VSCLSIG`。前两个用于记录生命体征相关毒性及其标准分级（如 CTCAE 1～4 级），第三个用标准的 Y/N 标志记录“研究者是否判定有临床意义”。它们使 VS 不再需要借 SUPPVS 表达临床意义。

### 3.7 易混变量对照

| 容易混的一对 | 区别 |
|---|---|
| `VSORRES` vs `VSSTRESC` vs `VSSTRESN` | 原始字符值 → 标准化字符值 → 标准化数值。三者可以数值相同（如 154 mmHg），但体温 `98.2 F` → `36.8` 时必须不同 |
| `VSORRESU` vs `VSSTRESU` | 前者是采集单位（`F`、`LB`、`in`），后者是标准单位（`C`、`kg`、`cm`）；不能因为“已经换算过”就把两列填成一样 |
| `VSPOS` vs `VSLOC` | 前者是身体姿势（卧位/坐位/立位），后者是测量部位（手臂） |
| `VSSTAT` vs `VSREASND` | 前者只能 `NOT DONE`，后者是原因；只有 `NOT DONE` 时才写原因 |
| `VSLOBXFL` vs `VSBLFL` vs `VSDRVFL` | “暴露前最后一次” / “申办方基线” / “派生记录”，三个标志含义完全不同，不能互相替代 |
| `VSTOX` vs `VSTOXGR` | 前者是“什么毒性”，后者是“几级”；两者应成对出现，但 `VSTOXGR` 不能脱离 `VSTOX` 单独解释 |
| `VSCLSIG` vs `VSTOXGR` | 前者是“有没有临床意义”的 Y/N，后者是“毒性分级”；临床意义不等于毒性分级，不能互填 |
| `VSTPT` vs `VSELTM` vs `VSRFTDTC` | 时点名称 / 相对参考点的计划时长 / 参考点的实际时刻 |
| `VSCAT`/`VSSCAT` vs `VSTESTCD` | 前两个是“分组”，后一个是“测试项”；分组不能替代测试项 |

**关于血压配对的三种写法**：第一种是“自然键配对”，即不填 `VSGRPID`，仅靠 `USUBJID + VSDTC + VSTPT/VSTPTNUM + VSPOS + VSLOC + VSLAT` 这组列把收缩压和舒张压认成一对——最常见、最省事。第二种是“显式分组”，额外把这一对（连同脉搏）的 `VSGRPID` 填成同一个值，审阅者一眼可见，但要注意同组内不能混入不同时点的记录。第三种是“派生汇总”，即用 `VSDRVFL = Y` 另建一条“平均动脉压/脉压差”记录，这只适合方案明确要求提交派生指标的情形。三种写法可以共存，但同一项目内必须统一。

---

## 4. 关键派生规则

1. **什么时候建记录**：每完成一次测量就建一条。一次访视量了血压（收缩+舒张）、脉搏、体温、体重，就是 5 条记录。**不能把一次访视合并成一条宽表行**。
2. **`VSTESTCD`/`VSTEST` 必须成对且来自 CT**：常规项包括 `SYSBP`/`Systolic Blood Pressure`、`DIABP`/`Diastolic Blood Pressure`、`PULSE`/`Pulse Rate`、`TEMP`/`Temperature`、`WEIGHT`/`Weight`、`HEIGHT`/`Height`、`BMI`/`Body Mass Index`、`BSA`/`Body Surface Area`（具体以 `(VSTESTCD)`/`(VSTEST)` 为准）。不得自造 `BP`、`T`、`WT` 这类缩写。
3. **血压成对记录**：收缩压、舒张压各一行，`VSDTC`、`VSPOS`、`VSLOC`、`VSLAT`、`VSTPT`/`VSTPTNUM` 必须完全一致；建议 `VSGRPID` 相同。**平均动脉压（MAP）不在 VS 原始记录里现算**；若要提交，按派生记录处理（`VSDRVFL = Y`），并在 define 里说明公式。
4. **原始/标准单位双轨**：`VSORRES` 保留采集单位下的原始值，`VSSTRESC`/`VSSTRESN` 转到标准单位，`VSSTRESU` 写标准单位。常见标准：血压 `mmHg`、脉搏 `beats/min`、体温 `C`、体重 `kg`、身高 `cm`。转换要写进 define 的 Value-Level Metadata，保留换算精度规则。
5. **`VSSTRESC` 与 `VSSTRESN` 的分工**：`VSSTRESC` 永远填（字符），`VSSTRESN` 只在结果是数值时填。定性结果只进 `VSSTRESC`，`VSSTRESN` 留空。
6. **`VSSTAT = NOT DONE` 的写法**：结果三件套全部留空，`VSSTAT` 填 `NOT DONE`，`VSREASND` 填原因。**有结果就不能有 `NOT DONE`**；没有原因时至少保留 `VSSTAT`，不要整行删掉。
7. **体位与部位**：`VSPOS` 记录测量时的姿势；卧立位血压要分别建 `SUPINE` 和 `STANDING` 两套记录。血压的 `VSLOC = ARM` 且 `VSLAT` 写 `LEFT`/`RIGHT`。
8. **`VSDTC` 与 `VSDY`**：`VSDTC` 用 ISO 8601，有具体时刻就写到分钟；只有日期就写 `2024-02-28`，**不要补 `T00:00`**。`VSDY = VSDTC - RFSTDTC`，当天及之后 `+1`，之前不加，**无第 0 天**。
9. **多次测量的时点**：同一访视内重复测量，用 `VSTPT` + `VSTPTNUM` 排序；相对给药/进餐的时点用 `VSELTM` + `VSTPTREF` + `VSRFTDTC`。
10. **`VSLOBXFL` 的派生**：按 `USUBJID + VSTESTCD`（必要时加 `VSPOS`/`VSLOC`）分组，取 `VSDTC < RFXSTDTC` 且结果非缺失的最后一条标 `Y`，其余为空。**每个测试项最多一个 `Y`**。
11. **`VSBLFL` 的派生**：按方案定义的基线时点标 `Y`；它不要求与 `VSLOBXFL` 一致，权威基线在 ADaM。
12. **`VSDRVFL = Y` 的派生记录**：BMI、BSA、多次测量均值、较基线的变化值等由程序算出的记录。派生记录允许 `VSORRES` 为空，值放 `VSSTRESC`/`VSSTRESN`；BMI 公式为体重(kg)/身高(m)²，BSA 常用 Du Bois 或 Mosteller 公式，**必须在 define 中注明所用公式**。
13. **`VSCLSIG` 的填写（v3.4）**：由研究者/CRF 的“临床意义”判断直接采集，取值 `Y`/`N`（C66742）；它表示“这条结果有没有临床意义”，不是“是否异常”的程序判断。未收集时留空。
14. **`VSTOX`/`VSTOXGR` 的填写（v3.4）**：当方案要求记录生命体征相关毒性时，`VSTOX` 写毒性名称/类别，`VSTOXGR` 按项目采用的标准（如 CTCAE）填等级；两者应成对。没有毒性评价时留空。**不要在 `VSTOXGR` 里填自由文本或非标准等级**。
15. **与 DM 不重复**：`AGE`/`SEX`/`RACE` 只在 DM；`WEIGHT`/`HEIGHT` 只在 VS。DM 没有体重身高变量，不要为了“方便”在 DM 里加 `WEIGHT`。
16. **缺失与部分日期**：`VSDTC` 只有年月（`2024-02`）时照实写，`VSDY` 留空；不要用月初/月末补全。

> 计算示例：`RFSTDTC = 2024-03-01`，基线访视 `VSDTC = 2024-02-28` → `VSDY = -1`；第 2 周 `VSDTC = 2024-03-13` → `VSDY = 13`。计算方式见 [[06_日期时间与ISO8601]]。

---

## 5. 与其他域的关系

- **与 [[DM_人口学]]**：`USUBJID` 必须一致；`VSDY` 依赖 DM 的 `RFSTDTC`，`VSLOBXFL` 依赖 `RFXSTDTC`。DM 的 `AGE`/`SEX`/`RACE` 与 VS 的体重/身高互不重复。
- **与 [[PE_体格检查]]**：PE 记录医生查体的系统性发现，VS 记录可量化的生理数字。血压、脉搏、体温、身高、体重放 VS，不要放 PE。
- **与 [[LB_实验室检查]]**：血常规、生化、凝血、心肌标志物都在 LB；VS 不含任何来自血液/尿液样本的结果。
- **与 [[EG_心电图检查]]**：12 导联心电图的整体判读、心率（由 ECG 机报告）、PR/QRS/QT/QTc 间期在 EG。VS 的 `PULSE` 是床旁触诊/监护仪测得的脉搏，两者来源不同，不要互相复制。
- **与 [[SV_受试者访视]]**：`VISITNUM`/`VISIT` 应能在 SV 找到；`VSDTC` 与 `SVSTDTC` 可以不同（如访视日与测量时刻）。
- **与 [[EX_暴露]]**：`VSLOBXFL` 以 `RFXSTDTC`（最早暴露）为界；给药前后血压对比分析在 ADaM 完成。
- **与 [[SUPP_补充限定]]（SUPPVS）**：v3.4 起临床意义用标准变量 `VSCLSIG`，**不再放 SUPPVS**；其他非标信息（如设备型号、测量者、异常描述）仍放 SUPPVS，`RDOMAIN = VS`、`IDVAR = VSSEQ`。
- **与 [[SC_受试者特征]]**：吸烟、饮酒、咖啡因摄入等可能影响生命体征的特征放 SC，不放 VS。
- **与 [[FA_发现类About总论]]**：若要把“血压”作为一个整体做发现类 About（如血压是否达标），用 FA 挂到 VS 记录上，而不是在 VS 里加一列结论。
- **与 [[RELREC_记录关系]]**：VS 一般不需要 RELREC；只有当同一次测量的多个结果被拆到不同域、需要声明“它们来自同一次操作”时，才用 RELREC 做记录级关联。
- **与 ADaM（ADVS）**：SDTM 的 VS 是“原始测量层”，基线标志、变化值、异常判断、均值都在 ADVS 里派生。VS 中的 `VSBLFL` 只作兼容保留，真正用于统计的基线是 ADVS 的 `ABLFL`。

---

## 6. 完整示例记录

下面演示一名受试者在基线访视（`VISITNUM = 1`）的一次生命体征测量，以及第 2 周体重未测的情况。设 `RFSTDTC = 2024-03-01`，基线 `VSDTC = 2024-02-28`（`VSDY = -1`），第 2 周 `VSDTC = 2024-03-13`（`VSDY = 13`）。体温用华氏采集、摄氏标准化，演示单位换算；收缩压偏高，演示 `VSCLSIG`/`VSTOX`/`VSTOXGR`。

| USUBJID | VSSEQ | VSTESTCD | VSTEST | VSPOS | VSORRES | VSORRESU | VSSTRESC | VSSTRESN | VSSTRESU | VSSTAT | VSREASND | VSLOC | VSLAT | VSLOBXFL | VSTOX | VSTOXGR | VSCLSIG | VISITNUM | VISIT | VSDTC | VSDY | VSTPT | VSTPTNUM |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| ABC-001-001 | 1 | SYSBP | Systolic Blood Pressure | SITTING | 154 | mmHg | 154 | 154 | mmHg | | | ARM | LEFT | Y | HYPERTENSION | 2 | Y | 1 | BASELINE | 2024-02-28T08:45 | -1 | BASELINE 1 | 1 |
| ABC-001-001 | 2 | DIABP | Diastolic Blood Pressure | SITTING | 84 | mmHg | 84 | 84 | mmHg | | | ARM | LEFT | Y | | | N | 1 | BASELINE | 2024-02-28T08:45 | -1 | BASELINE 1 | 1 |
| ABC-001-001 | 3 | PULSE | Pulse Rate | SITTING | 72 | beats/min | 72 | 72 | beats/min | | | ARM | LEFT | Y | | | N | 1 | BASELINE | 2024-02-28T08:45 | -1 | BASELINE 1 | 1 |
| ABC-001-001 | 4 | TEMP | Temperature | | 98.2 | F | 36.8 | 36.8 | C | | | MOUTH | | Y | | | N | 1 | BASELINE | 2024-02-28T08:45 | -1 | BASELINE 1 | 1 |
| ABC-001-001 | 5 | WEIGHT | Weight | STANDING | 90.5 | kg | 90.5 | 90.5 | kg | | | | | Y | | | | 1 | BASELINE | 2024-02-28 | -1 | | |
| ABC-001-001 | 6 | WEIGHT | Weight | STANDING | | | | | | NOT DONE | SUBJECT REFUSED | | | | | | | 2 | WEEK 2 | 2024-03-13 | 13 | | |

**这个例子在演示什么**：

- 行 1–2：收缩压/舒张压成对记录。除 `VSTESTCD`/`VSTEST`/结果外，`VSDTC`、`VSPOS`、`VSLOC`、`VSLAT`、`VSTPT`/`VSTPTNUM` 完全一致，靠这组自然键配对；`VSORRES` 绝不能写 `154/84`。
- 行 1：基线收缩压 154 mmHg 偏高，研究者判定有临床意义，`VSCLSIG = Y`，并按 CTCAE 记录 `VSTOX = HYPERTENSION`、`VSTOXGR = 2`。
- 行 2–4：舒张压、脉搏、体温 `VSCLSIG = N`，无毒性评价，`VSTOX`/`VSTOXGR` 留空——体现“临床意义”与“毒性分级”是两个维度。
- 行 4：体温以华氏采集（`98.2 F`），标准结果转成摄氏（`36.8 C`）。`VSORRESU = F`、`VSSTRESU = C` 两者不同，才是正确的“双轨”写法。
- 行 5：体重只有日期没有时刻，`VSDTC` 写 `2024-02-28`，不补 `T00:00`；`VSPOS = STANDING`。
- 行 6：第 2 周体重未测——结果全部留空，`VSSTAT = NOT DONE`、`VSREASND = SUBJECT REFUSED`。这一行必须存在，否则审阅者无法区分“没安排”与“安排了但拒绝”。
- 行 1–5 的 `VSLOBXFL = Y`：因为基线在 `RFXSTDTC = 2024-03-01` 之前，且是该测试项暴露前最后的非缺失值。行 6 在暴露后，不标。

---

## 7. 常见错误与 Pinnacle 21 常报问题

1. **血压写成一行 `154/84`**：违反“一行一个测试项”的竖表结构，`VSTESTCD` 只能填 `SYSBP` 或 `DIABP`。
2. **收缩压/舒张压用了同一个 `VSTESTCD`**：两条记录都写 `SYSBP`，导致 ADaM 取不到舒张压。必须一个 `SYSBP`、一个 `DIABP`。
3. **`VSORRESU` 为空**：Exp 变量整列缺失。血压没有 `mmHg`、体温没有 `C/F`，审阅者无法判断 98.2 是华氏还是摄氏。
4. **只填原始值，不填标准值**：`VSSTRESC`/`VSSTRESN`/`VSSTRESU` 空，或 `VSSTRESU` 与 `VSORRESU` 混用。四件套都是 Exp，必须齐全。
5. **单位换算错误**：`98.2 F` 换成 `37.9 C`（公式用错），或 `199 LB` 换成 `90.3 kg` 时精度处理不一致。
6. **`VSSTAT = NOT DONE` 却仍有结果**：`VSORRES` 有值同时 `VSSTAT = NOT DONE`；或 `NOT DONE` 但 `VSREASND` 为空。
7. **未测的记录被整行删除**：受试者拒绝测体重，就不建记录。这样“没做”和“没安排”无法区分。
8. **`VSLOBXFL` 标了多个 `Y`**：同一 `USUBJID + VSTESTCD` 出现两个 `Y`（常见于多体位血压未按 `VSPOS` 分组）。
9. **`VSDY` 出现 0 或正负号错**：`VSDTC = RFSTDTC` 时应为 1；基线在给药前应为负值且不加 1。
10. **日期非 ISO 8601**：`2024/02/28`、`28-FEB-2024`；或把只有日期的记录补成 `T00:00`。
11. **把 DM 的 `AGE`/`SEX` 复制进 VS**：VS 规范表没有这两个变量；同理 DM 也不放 `WEIGHT`/`HEIGHT`。
12. **体位/部位丢失**：同一访视有卧、立两套血压，却没有 `VSPOS` 区分；血压也没写 `VSLOC = ARM` 和 `VSLAT`。
13. **派生记录没标 `VSDRVFL`**：BMI、BSA、均值直接写进 `VSORRES` 且 `VSDRVFL` 空，审阅者会误认为是原始测量。
14. **`VSTPT` 用了非计划值**：把实际测量时刻（`08:45`）写进 `VSTPT`。`VSTPT` 是**计划**时点名，实际时刻在 `VSDTC`。
15. **（v3.4）`VSCLSIG` 仍放 SUPPVS**：v3.4 起 `VSCLSIG` 是 VS 标准变量，放在 SUPPVS 会造成重复且 define 不标准。
16. **（v3.4）`VSTOXGR` 脱离 `VSTOX` 单独填**：只写等级不写毒性，或只写毒性不分级；两者应成对。
17. **（v3.4）`VSTOXGR` 用非标准等级**：写成 `MILD`、`SEVERE`、`GRADE 2` 等自由文本，而不是项目采用标准（如 CTCAE）的数字等级。
18. **（v3.4）`VSCLSIG` 与 `VSTOXGR` 互填**：把“有临床意义”当成“毒性 2 级”，或反过来。二者语义不同。
19. **（v3.4）`VSCLSIG` 填了非 `Y`/`N`**：如 `YES`、`TRUE`、`1`；应使用 C66742 的 Submission Value。

---

## 8. v3.4 与 v3.3 差异（对照）

**v3.4 基线**：VS 在 SDTMIG v3.4（对应 SDTM v2.0）中仍是“一个测量项、一个时点一行”，结构为 one record per vital sign measurement per time point per visit per subject，Key 为 `STUDYID, USUBJID, VSTESTCD, VISITNUM, VSTPTREF, VSTPTNUM`，共 **38 个变量**。新增 `VSTOX`、`VSTOXGR`、`VSCLSIG`，把毒性及临床意义评价纳入标准变量。

| 变化 | v3.3 | v3.4 | 影响 |
|---|---|---|---|
| 新增变量 | — | `VSTOX`、`VSTOXGR`、`VSCLSIG` | 毒性/分级/临床意义用标准变量表达 |
| 变量数 | 35 | 38 | spec 需补三列 |
| 结构 | one record per vital sign measurement per time point per visit per subject | 同左 | 无变化 |
| 角色/Core | — | `VSTOX` Variable Qualifier / Perm；`VSTOXGR`、`VSCLSIG` Record Qualifier / Perm | 均可空 |
| CT | — | `VSCLSIG` 用 C66742（NY）；`VSTOX`/`VSTOXGR` 无固定 codelist | 需更新 CT 声明 |
| 数据集版本 | — | Version 3.4 | define 中版本声明改为 3.4 |

**从 3.3 升级到 3.4 的动作**：

1. 变量表补 `VSTOX`、`VSTOXGR`、`VSCLSIG`，放在 `VSDRVFL` 之后、`VISITNUM` 之前；
2. 把原先放在 SUPPVS 的 `VSCLSIG` 迁到标准变量，避免重复；
3. 若项目按 CTCAE 记录毒性，补 `VSTOX`/`VSTOXGR` 并明确所用标准与版本；
4. 复核 `(VSTESTCD)`/`(VSTEST)`、`(VSRESU)`、`(POSITION)`、`(ND)` 等 CT 版本，重新跑 CT 校验。

若项目使用 LOINC 映射生命体征测试项，v3.4 亦保留添加 `VSLOINC` 的做法；define 中要声明外部词典名称与版本。全项目级差异（SV 扩展、GF/CP/BE/BS/RELSPEC 新增、MO 退役、IS 调整）见 [[10_版本差异_v3.3与v3.4]]。

---

## 相关笔记

- [[00_SDTM教程总索引]]
- [[03_域的分类与数据集结构]]
- [[04_变量角色与Core属性]]
- [[05_变量命名与派生规则]]
- [[06_日期时间与ISO8601]]
- [[07_受控术语与编码]]
- [[DM_人口学]]
- [[PE_体格检查]]
- [[LB_实验室检查]]
- [[EG_心电图检查]]
- [[SC_受试者特征]]
- [[SV_受试者访视]]
- [[EX_暴露]]
- [[FA_发现类About总论]]
- [[SUPP_补充限定]]
- [[09_DefineXML与Pinnacle21]]
- [[10_版本差异_v3.3与v3.4]]
