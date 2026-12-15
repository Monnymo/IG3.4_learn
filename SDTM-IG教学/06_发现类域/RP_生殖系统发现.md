---
title: RP 生殖系统发现（Reproductive System Findings）
tags:
  - SDTM
  - SDTMIG34
  - 发现类
  - RP
category: 发现类域
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
related:
  - "[[00_SDTM教程总索引]]"
  - "[[DM_人口学]]"
  - "[[LB_实验室检查]]"
  - "[[UR_泌尿系统发现]]"
  - "[[PR_操作与程序]]"
  - "[[AE_不良事件]]"
  - "[[SUPP_补充限定]]"
  - "[[RELREC_记录关系]]"
created: 2026-12-06
---

# RP 生殖系统发现（Reproductive System Findings）

> 一句话：RP 装的是“**与男性和女性生殖系统有关的检查、评估与发现**”——有没有生育潜能、用什么避孕方法、初潮/绝经年龄、是否妊娠、孕产次、Tanner 青春期分期、生殖器官检查所见等；它**不装**妊娠试验（HCG）等血/尿化验（去 [[LB_实验室检查]]）、不装生殖系统手术或检查的操作过程（去 [[PR_操作与程序]]）、不装生殖系统不良事件（去 [[AE_不良事件]]）。
>
> 读者定位：零基础。读完能看懂 RP 的 spec、能判断一条生殖相关数据该进 RP 还是 LB/PR/AE/UR/PE，能把 RPTESTCD/RPTEST 与 RPCAT/RPSCAT 用对，并知道 v3.4 的 36 个标准变量里到底有什么、没有什么。
> 版本：SDTMIG v3.4（对应 SDTM v2.0）；与 v3.3 的差异见第 8 节。

分类：发现类域 ｜ 总索引：[[00_SDTM教程总索引]] ｜ 相关：[[DM_人口学]]、[[LB_实验室检查]]、[[UR_泌尿系统发现]]、[[PR_操作与程序]]、[[AE_不良事件]]、[[SUPP_补充限定]]、[[RELREC_记录关系]]

---

## 1. 用途与适用场景

RP 是 **Findings（发现类）** 域。IG 的定义是：包含与**男性和女性生殖系统**相关的生理学与形态学发现。数据集标签为 **Reproductive System Findings**，数据集文件为 `rp.xpt`，结构是“每个受试者、每次访视、每个时间点、每个发现/结果一行”。

RP 与 CV、MK、NV、OE、RE、UR 等域同属“按身体系统划分的发现域”。它的边界不是“生殖系统的一切数据”，而是“**对生殖系统做检查/问诊/评估后得到的发现**”。一条 RP 记录通常回答五个问题：

1. **查了什么**：`RPTESTCD` / `RPTEST`，如 `CHILDPOT` / `Childbearing Potential`、`BCMETHOD` / `Birth Control Method`、`MENARAGE` / `Menarche Age`；
2. **结果是什么**：`RPORRES` → `RPSTRESC`（`Y`/`N`、`YES`/`NO`、`REGULAR`、`12`、`PREGNANT`），数值结果再进 `RPSTRESN`/`RPSTRESU`；
3. **归在哪一类**：`RPCAT` / `RPSCAT`，如生殖状态、生殖史、避孕、青春期发育；
4. **什么时候做的**：`RPDTC`/`RPDY`/`VISITNUM`；
5. **这条结果可不可信/是否缺失**：`RPSTAT`、`RPREASND`、`RPBLFL`、`RPLOBXFL` 等。

**什么时候用 RP**：

- **生育潜能/生殖状态**：`CHILDPOT`（Childbearing Potential）、`PREGIND`（Pregnant Indicator）、`MENOSTAT`（Menopause Status）、`MENOAGE`（Menopause Age）。
- **生殖史**：`MENARAGE`（初潮年龄）、`PREGNN`（妊娠次数）、`BRTHLVN`（活产数）、`BRTHN`（分娩次数）、`ABORTN`（流产次数）、`SPABORTN`（自然流产次数）、`INABORTN`（人工流产次数）、`ECTOPREGN`（异位妊娠次数）。
- **避孕**：`BCMETHOD`（Birth Control Method）。
- **青春期发育**：`TANFBS`/`TANFPHS`（女性乳房/阴毛 Tanner 分期）、`TANMGS`/`TANMPHS`（男性生殖器/阴毛 Tanner 分期）。
- **生殖器官检查发现**：妇科检查、男科检查中记录的外阴/阴道/宫颈/子宫/附件/睾丸/附睾/前列腺等异常指示或测量值。
- **生殖相关时间信息**：`LMPSTDTC`（末次月经开始日期）、`EDLVRDTC`（预产期）、`EDCDTC`（估计受孕日）、`PRGENDTC`（妊娠结束日期）等——这类“日期型结果”仍放在 `RPORRES`/`RPSTRESC`，不是放 `RPDTC`。

**什么时候不用 RP**：

| 数据 | 应该去 | 原因 |
|---|---|---|
| 血/尿 HCG 妊娠试验、FSH/LH/雌二醇/睾酮、精液常规 | [[LB_实验室检查]] | 样本在实验室分析，属于实验室检查结果 |
| 妇科检查、阴道镜、宫腔镜、超声、睾丸体积测量的“操作过程”（设备、体位、操作者、麻醉） | [[PR_操作与程序]] | 过程信息进 PR；RP 只放检查得到的发现 |
| 阴道出血、睾丸疼痛、盆腔感染等“发生的事” | [[AE_不良事件]] | 是事件，不是检查发现 |
| 卵巢癌、宫颈癌、前列腺癌等肿瘤的识别与测量 | [[TU_肿瘤识别]] / [[TR_肿瘤结果]] | 肿瘤有专用域，RP 不做病灶追踪 |
| 尿常规、尿路感染、膀胱/输尿管/尿道发现 | [[UR_泌尿系统发现]] | 泌尿系统与生殖系统分属两个身体系统域 |
| 一般体格检查中的“发育正常/营养良好”等 | [[PE_体格检查]] | 常规 PE；只有结构化的生殖系统专项检查才进 RP |
| 生殖系统手术史、既往病史 | [[MH_病史]] | 历史诊断/事件，不是本次检查发现 |
| 生殖系统器械（宫内节育器、起搏器等）的身份信息 | [[DI_器械标识]] | 器械身份信息另有域 |
| 妊娠期不良事件或妊娠结局事件 | [[AE_不良事件]] / [[CE_临床事件]] / [[MH_病史]] | 事件归事件域；RP 只记录“是否妊娠、孕产次”等发现 |

> **零基础提示：RP 不是“生殖系统垃圾桶”**
> 初学者最容易把“和生殖有关的一切”都塞进 RP。正确的判断顺序是：先问“这是**化验**吗？”是 → LB；再问“这是**操作过程**吗？”是 → PR；再问“这是**发生的事件**吗？”是 → AE/CE；再问“这是**肿瘤**吗？”是 → TU/TR；最后才问“这是**对生殖系统做检查/问诊得到的发现**吗？”是 → RP。一个受试者可以同时有 RP、LB、PR、AE 的记录，这是正常的，因为它们描述的是不同侧面的信息，**不要为了“一张表看全”而重复放置**。

---

## 2. 数据集结构

| 项目 | 内容 |
|---|---|
| 所属类别 | Findings（发现类） |
| 数据集文件 | `rp.xpt` |
| 数据集 Label | Reproductive System Findings |
| 结构（one record per …） | **One record per finding or result per time point per visit per subject**（每个受试者、每次访视、每个时间点、每个发现/结果一行） |
| Key 变量 | `STUDYID, USUBJID, RPTESTCD, VISITNUM, RPDTC`（v3.4 `structures.txt`） |
| 是否有 `--SEQ` | **有**，`RPSEQ` 为 Req；IG 允许任意有效数字（可含小数），不必从 1 开始 |
| 典型记录量级 | 每个受试者通常几条到几十条（生殖史、避孕、青春期发育、妇科/男科检查各若干条）；妇科专项研究可上百条 |
| 排序 | 通常按 `USUBJID`、`RPDTC`、`RPCAT`、`RPTESTCD`、`RPSEQ` 排序 |
| 变量前缀 | `RP` |

**关于结构，必须记住三点**：

1. **一个“发现/结果”一行**。`CHILDPOT = Y` 是一行，`MENARAGE = 12` 是另一行，`BCMETHOD = ORAL CONTRACEPTIVE` 又是另一行；不能把三个结果塞进同一行的三个自造列。
2. **`RPTESTCD` 是业务主键的一部分**。没有 `RPTESTCD`，`RPORRES` 的 `Y`、`12`、`REGULAR` 就无法解释；P21 也会直接报缺失。
3. **解剖部位/侧别/方法要提前设计好落点**。v3.4 IG 的 RP 表只有 36 个变量，**不含 `RPLOC`、`RPLAT`、`RPMETHOD`、`RPSPEC`**（详见 3.6）。如果同一检查项会在多个部位/侧别/方法下产生结果，必须在 `RPTESTCD` 命名、`RPCAT`/`RPSCAT` 分组或 SUPPRP 中提前设计，不能到提交前才临时加列。

**一句话判断**：这条数据是“**对生殖系统做检查/问诊/评估后得到的发现**”，进 RP；是“抽血/留尿测出来的指标”，进 LB；是“检查/手术怎么做的”，进 PR；是“发生了不良事件”，进 AE。

---

## 3. 变量逐个说明

按 `v34_RP.txt` 的 IG 表顺序，共 **36 个变量**：标识类 9 个、主题与分组类 4 个、结果类 5 个、记录限定类 5 个、时间类 13 个。**全部列出，顺序、Type、Role、Core 与源表逐行一致，`Perm` 变量一个不省。**

### 3.1 标识类（Identifier，9 个）

| 变量 | Label | Type | Role | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| STUDYID | Study Identifier | Char | Identifier | Req | 研究编号，如 `ABC-001` | 全研究统一，必须与 DM 及其他所有域一致 |
| DOMAIN | Domain Abbreviation | Char | Identifier | Req | 固定值 `RP` | 每行都填 `RP`，不能空、不能写 `RPT` |
| USUBJID | Unique Subject Identifier | Char | Identifier | Req | 全研究唯一，如 `ABC-001-001` | 与 [[DM_人口学]] 完全一致，是跨域拼接的主键 |
| RPSEQ | Sequence Number | Num | Identifier | Req | 任意有效数字（可含小数，不必从 1 开始） | 受试者内唯一，用于保证记录唯一性与稳定排序 |
| RPGRPID | Group ID | Char | Identifier | Perm | 自由文本 | **域内**分组：把同一次评估/同一组相关发现串起来（如一次妇科检查的多条所见），不跨数据集 |
| RPREFID | Reference ID | Char | Identifier | Perm | 自由文本 | 内部/外部引用号，如检查报告号、影像号、标本号；可用于回查原始记录 |
| RPSPID | Sponsor-Defined Identifier | Char | Identifier | Perm | 自由文本 | 申办方自定义编号，常放 CRF 预印行号或 EDC 行标识 |
| RPLNKID | Link ID | Char | Identifier | Perm | 自由文本 | **跨域**一对一/一对多关联键，如把某条 RP 发现挂到 PR 的某次操作记录 |
| RPLNKGRP | Link Group ID | Char | Identifier | Perm | 自由文本 | **跨域**多对一关联键，把一组 RP 记录挂到同一条外部记录（如一次检查） |

> `RPGRPID` 与 `RPLNKID`/`RPLNKGRP` 的区别要分清：前者只在 RP 内部使用，不跨数据集；后者用于跨域链接，通常与 [[RELREC_记录关系]] 配合。若只是“这次妇科检查的几条发现属于同一组”，用 `RPGRPID` 就够了，不要滥用 `RPLNKID`。

### 3.2 主题与分组类（Topic / Synonym / Grouping Qualifier，4 个）

| 变量 | Label | Type | Role | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| RPTESTCD | Short Name of Reproductive Test | Char | Topic | Req | C106479（RPTESTCD，可扩展）；如 `CHILDPOT`、`BCMETHOD`、`MENARAGE` | **本域最重要的主题变量**：生殖检查/评估的短名，≤8 字符，只能字母/数字/下划线，不能以数字开头。它决定 `RPORRES` 的语义，也是业务主键的一部分 |
| RPTEST | Name of Reproductive Test | Char | Synonym Qualifier | Req | C106478（RPTEST，可扩展）；如 `Childbearing Potential`、`Birth Control Method`、`Menarche Age` | `RPTESTCD` 的全名，≤40 字符；必须与 `RPTESTCD` 成对，不能只改一个 |
| RPCAT | Category for Reproductive Test | Char | Grouping Qualifier | Perm | 项目自定义；如 `REPRODUCTIVE STATUS`、`REPRODUCTIVE HISTORY`、`CONTRACEPTION`、`PUBERTAL DEVELOPMENT` | 检查类别：把同类的生殖检查项归组，便于审阅和检索；不承载结果，也不替代 `RPTESTCD` |
| RPSCAT | Subcategory for Reproductive Test | Char | Grouping Qualifier | Perm | 项目自定义；如 `FEMALE`、`MALE`、`SCREENING` | `RPCAT` 的进一步细分，常用于区分性别或访视阶段；同样不承载结果 |

> **`RPTESTCD` 的 CT 是可扩展的**。C106479 已收录大量生殖系统检查短名，例如 `CHILDPOT`（Childbearing Potential）、`BCMETHOD`（Birth Control Method）、`MENARAGE`（Menarche Age）、`MENOAGE`（Menopause Age）、`MENOSTAT`（Menopause Status）、`PREGIND`（Pregnant Indicator）、`PREGNN`（Number of Pregnancies）、`BRTHLVN`（Number of Live Births）、`TANFBS`/`TANFPHS`/`TANMGS`/`TANMPHS`（Tanner 分期）等。项目确有 C106479 未覆盖的检查项时，可按 CDISC 的扩展规则新增，并在 define 中声明来源和定义；**不要自造一个语义含糊的短名**（如 `REPRO`、`GENITAL`）。

### 3.3 结果类（Result Qualifier / Variable Qualifier，5 个）

| 变量 | Label | Type | Role | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| RPORRES | Result or Finding in Original Units | Char | Result Qualifier | Exp | 原始文本/数值，如 `Y`、`N`、`YES`、`POS`、`REGULAR`、`12`、`2024-01-15` | **原始结果**：按 CRF 原样记录，不在此列做单位换算或统一大小写；日期型结果（如末次月经日期）也以 ISO 8601 字符串放这里 |
| RPORRESU | Original Units | Char | Variable Qualifier | Perm | C71620（UNIT）；如 `YEARS`、`mL`、`cm`、`%` | `RPORRES` 的采集单位；定性结果（`Y`/`N`/`REGULAR`）留空 |
| RPSTRESC | Character Result/Finding in Std Format | Char | Result Qualifier | Exp | 标准化字符结果；如 `Y`、`N`、`NEGATIVE`、`REGULAR`、`PREGNANT` | **标准化字符结果**：把 `YES`/`Y`/`有` 统一成 `Y`，把 `NO`/`N`/`无` 统一成 `N`，把 `NEG`/`NEGATIVE` 统一成 `NEGATIVE`；数值结果也在这里存一份字符形式；是结果层必须填的变量 |
| RPSTRESN | Numeric Result/Finding in Standard Units | Num | Result Qualifier | Perm | 数值，如 `12`、`6.5` | **标准化数值结果**：仅用于真正的数值结果，从 `RPSTRESC` 复制；定性/日期型结果必须留空 |
| RPSTRESU | Standard Units | Char | Variable Qualifier | Perm | C71620（UNIT）；如 `YEARS`、`mL`、`cm`、`%` | 标准单位；只对数值结果有意义，必须与 `RPSTRESN` 配套出现 |

> **结果三件套的强制顺序**：先有 `RPORRES`（原始），再有 `RPSTRESC`（标准化字符，所有结果都要有），最后才是 `RPSTRESN`/`RPSTRESU`（仅数值结果）。定性结果只走到 `RPSTRESC`；不要为了“看起来整齐”给 `Y`/`N` 也填一个 `1`/`0` 的 `RPSTRESN`。

### 3.4 记录限定类（Record Qualifier，5 个）

| 变量 | Label | Type | Role | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| RPSTAT | Completion Status | Char | Record Qualifier | Perm | C66789（ND）：`NOT DONE` 或空 | 完成状态：检查/问诊未做、或尝试了但没产生结果时填 `NOT DONE`；有结果时必须为空 |
| RPREASND | Reason Not Done | Char | Record Qualifier | Perm | 自由文本，如 `SUBJECT REFUSED`、`NOT APPLICABLE` | 未做原因；必须与 `RPSTAT = NOT DONE` 配套，不能单独出现 |
| RPLOBXFL | Last Observation Before Exposure Flag | Char | Record Qualifier | Perm | C66742（NY）：`Y` 或空 | 首次暴露（`RFXSTDTC`）前最后一次非缺失观测标志，由程序派生 |
| RPBLFL | Baseline Flag | Char | Record Qualifier | Perm | C66742（NY）：`Y` 或空 | 申办方定义的基线标志；仅为向后兼容保留，权威基线在 ADaM |
| RPDRVFL | Derived Flag | Char | Record Qualifier | Perm | C66742（NY）：`Y` 或空 | 派生记录标志：记录不是直接来自 CRF，而是由其他记录计算/汇总得到时标 `Y`；派生时 `RPORRES` 可空，`RPSTRESC`/`RPSTRESN` 放派生值 |

> 这 5 个变量都是 `Perm`，但实际项目里 `RPLOBXFL` 通常由程序统一派生，`RPSTAT`/`RPREASND` 用于“没做成”的记录。**不要把 `RPSTAT` 当成“正常/异常”的结果字段**——它只表达“做了/没做”，不表达“结果好不好”。

### 3.5 时间类（Timing，13 个）

| 变量 | Label | Type | Role | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| VISITNUM | Visit Number | Num | Timing | Exp | 数值 | 访视编号，用于排序；必须与 TV/SE 中的访视定义一致 |
| VISIT | Visit Name | Char | Timing | Perm | 方案定义，如 `SCREENING`、`BASELINE`、`WEEK 4` | 访视名称；与 `VISITNUM` 成对使用 |
| VISITDY | Planned Study Day of Visit | Num | Timing | Perm | 整数 | 计划访视日，以 `RFSTDTC` 为基准；不是实际检查日 |
| TAETORD | Planned Order of Element within Arm | Num | Timing | Perm | 整数 | 该评估所属元素在臂内的计划顺序，用于把发现归到正确的试验阶段 |
| EPOCH | Epoch | Char | Timing | Perm | C99079（EPOCH） | 评估所属试验阶段（如 `SCREENING`、`TREATMENT`、`FOLLOW-UP`）；通常由日期与 SE 派生 |
| RPDTC | Date/Time of Collection | Char | Timing | Exp | ISO 8601 datetime or interval | **检查/评估实际发生的日期时间**；不是报告出具日，也不是数据录入日 |
| RPDY | Study Day of Visit/Collection/Exam | Num | Timing | Perm | 整数，无 0 | 以 `RFSTDTC` 为基准的研究日：当天及之后 `+1`，之前不加，**没有第 0 天** |
| RPDUR | Duration | Char | Timing | Perm | ISO 8601 duration，如 `P3D`、`PT2H` | 采集到的持续时间（如症状/发现持续多久）；只用于 CRF 直接采集，不由日期差反推 |
| RPTPT | Planned Time Point Name | Char | Timing | Perm | 自由文本，如 `BEFORE BREAKFAST`、`DAY 1 MORNING` | 计划时间点名称；同一次访视多次评估时用于区分 |
| RPTPTNUM | Planned Time Point Number | Num | Timing | Perm | 数值 | `RPTPT` 的数值版，用于排序 |
| RPELTM | Planned Elapsed Time from Time Point Ref | Char | Timing | Perm | ISO 8601 duration，如 `PT2H` | 相对参考时点的**计划经过时长**，不是时刻、不是日期 |
| RPTPTREF | Time Point Reference | Char | Timing | Perm | 自由文本，如 `PREVIOUS DOSE`、`PREVIOUS MEAL` | 上述计划时点/经过时长的参考点名称 |
| RPRFTDTC | Date/Time of Reference Time Point | Char | Timing | Perm | ISO 8601 datetime or interval | 参考点的实际日期时间，用于把相对时间落到绝对时间轴 |

> 时间类变量里只有 `VISITNUM` 和 `RPDTC` 是 `Exp`，其余都是 `Perm`。但 `RPDTC` 是 RP 最重要的时间锚点：没有它，`RPDY`、`RPLOBXFL`、`EPOCH` 都无法可靠派生，P21 也会报“关键日期缺失”。

### 3.6 重点变量核对与“未收录变量”说明

这一节把任务里点名的几个变量逐一核对，并说明一个**必须知道的版本事实**。

**(1) `RPTESTCD` / `RPTEST`**：这是 RP 的主题与同义词对，Core 都是 `Req`。`RPTESTCD` 来自 C106479（可扩展），`RPTEST` 来自 C106478（可扩展）。常用的标准短名包括 `CHILDPOT`、`BCMETHOD`、`MENARAGE`、`MENOAGE`、`MENOSTAT`、`PREGIND`、`PREGNN`、`BRTHLVN`、`BRTHN`、`ABORTN`、`SPABORTN`、`INABORTN`、`ECTOPREGN`、`TANFBS`、`TANFPHS`、`TANMGS`、`TANMPHS` 等。**判断一个短名能不能用，标准是“C106479 或其扩展中是否有明确定义”，不是“看起来像不像”**。

**(2) `RPCAT` / `RPSCAT`**：都是分组限定、`Perm`。它们的作用是让审阅者快速定位“这批记录属于生殖状态、生殖史、避孕还是青春期发育”，以及“是女性还是男性”。它们**不参与主题定义**：不能把 `CHILDPOT` 塞进 `RPCAT` 来代替 `RPTESTCD`，也不能用 `RPSCAT = ABNORMAL` 来表达结果。

**(3) `RPORRES` / `RPSTRESC` / `RPSTRESN`**：三者是“原始 → 标准字符 → 标准数值”的递进关系。`RPORRES` 和 `RPSTRESC` 都是 `Exp`，`RPSTRESN` 是 `Perm`。定性结果只到 `RPSTRESC`；数值结果三列都要有（`RPORRES` 可为 `"12"` 字符串，`RPSTRESC = "12"`，`RPSTRESN = 12`）。

**(4) `RPSPEC` / `RPMETHOD` / `RPLOC` / `RPLAT` —— 重要核对结论**：

- 按任务指定的权威源 `v34_RP.txt`，v3.4 IG 的 RP 表**只有 36 个变量，其中并不包含 `RPSPEC`、`RPMETHOD`、`RPLOC`、`RPLAT`**。本教程严格按该表列变量，因此**不会把这四个变量写进标准变量表**。
- 这四个变量在 CDISC 的**模型超集、旧版示例或项目扩展**中可能出现（例如 CDISC 知识库的睾丸体积示例用到了 `RPLOC = TESTIS`、`RPLAT = RIGHT/LEFT`、`RPMETHOD = ORCHIDOMETERY`），但这不等于它们属于 v3.4 IG 的 36 变量表。**v3.4 项目不得因为“见过示例”就把它们当标准列硬加**，否则 define/P21 会报“变量不在该 IG 域表中”。
- 如果项目确实需要表达“部位/侧别/方法/标本类型”，推荐的处理顺序是：① 把语义压进 `RPTESTCD`/`RPTEST`（例如把“右侧睾丸体积”设计成可区分的检查项，或在 define 中说明扩展）；② 用 `RPCAT`/`RPSCAT` 做分组；③ 用 `RPREFID` 回查原报告；④ 仍不够时，用 **SUPPRP** 承载（`RDOMAIN = RP`、`IDVAR = RPSEQ`），并在 define 中声明；⑤ 若数据本质是“标本本身的检查”，应优先考虑 [[LB_实验室检查]] 或 BS（生物样本发现），而不是硬塞 RP。
- 同理，`RPSPEC` 不是 RP 的标准变量；标本类型相关信息应回到 LB/BS 的 `--SPEC` 体系，或在 SUPPRP 中说明，**不要自造 `RPSPEC` 列**。

**(5) 本域 v3.4 新增变量**：**无**。v3.4 的 RP 变量集与 v3.3 的 36 变量骨架一致（见第 8 节）；本域的变化主要在 CT 版本、define 版本声明，以及“MO 退役后生殖系统形态学发现向 RP 迁移”的边界调整。

### 3.7 易混变量对照

| 容易混的一对 | 区别 |
|---|---|
| `RPTESTCD` vs `RPTEST` | 短名（≤8 字符）与全名（≤40 字符），必须成对；`RPTESTCD` 是列名式短值，`RPTEST` 是可读全名 |
| `RPCAT` vs `RPSCAT` | 大类与小类；都不能替代 `RPTESTCD`，也不承载结果 |
| `RPORRES` vs `RPSTRESC` vs `RPSTRESN` | 原始值 → 标准化字符 → 标准化数值；定性结果只到第二层 |
| `RPORRESU` vs `RPSTRESU` | 采集单位 vs 标准单位；定性结果两者都空 |
| `RPSTAT` vs `RPREASND` | 完成状态（只能是 `NOT DONE` 或空）vs 未做原因（自由文本），必须配套 |
| `RPLOBXFL` vs `RPBLFL` vs `RPDRVFL` | 暴露前最后一次 / 申办方基线 / 派生记录；三者语义完全不同，不能互相替代 |
| `RPGRPID` vs `RPLNKID`/`RPLNKGRP` | 域内分组 vs 跨域链接；前者不跨数据集 |
| `RPDTC` vs `RPDY` vs `RPDUR` | 实际日期时间 / 研究日 / 持续时间；`RPDUR` 是时长不是日期 |
| `RPTPT` vs `RPTPTREF` | 计划时点名称 vs 该时点的参考点名称；`RPELTM` 是相对参考点的时长 |

---

## 4. 关键派生规则

1. **什么时候建记录**：每完成一次生殖系统检查/问诊、每产生一个独立的发现/结果，就建一条。一次妇科检查报告了“外阴正常、阴道正常、宫颈糜烂样改变、子宫前位、双附件未及异常”，这是 5 条（或按项目颗粒度拆得更细），而不是一条大记录。**阴性发现也要建记录**——`CHILDPOT = N`、`PREGIND = N` 本身就是重要发现，不能因为“没有异常”就省略。
2. **`RPTESTCD`/`RPTEST` 必须成对且来自 CT**：优先使用 C106479/C106478 的标准值（`CHILDPOT`/`Childbearing Potential`、`BCMETHOD`/`Birth Control Method`、`MENARAGE`/`Menarche Age` 等）。`RPTESTCD` ≤8 字符、不能以数字开头、不能含空格；`RPTEST` ≤40 字符。新增扩展值要在 define 中写清定义、来源和与标准值的关系。
3. **`RPCAT`/`RPSCAT` 只做分组**：把 `CHILDPOT`、`PREGIND`、`MENOSTAT` 归到 `REPRODUCTIVE STATUS`；把 `MENARAGE`、`PREGNN`、`BRTHLVN` 归到 `REPRODUCTIVE HISTORY`；把 `BCMETHOD` 归到 `CONTRACEPTION`；把 Tanner 分期归到 `PUBERTAL DEVELOPMENT`。`RPSCAT` 可放 `FEMALE`/`MALE` 或访视阶段。**不要把结果值写进分类变量**。
4. **定性结果的标准化**：`RPORRES` 照抄 CRF（`YES`、`Y`、`有`、`是`），`RPSTRESC` 统一为 CT 标准值（`Y`/`N`/`NEGATIVE`/`POSITIVE`/`REGULAR`/`IRREGULAR`/`PREGNANT`/`NOT PREGNANT` 等）。大小写统一、去首尾空格；**不要改变语义**（不能把 `NOT PREGNANT` 标准化成 `N` 而不保留“妊娠”这个主题）。
5. **数值结果的单位与精度**：`RPORRESU` 保留采集单位（`YEARS`、`mL`、`cm`、`%`），`RPSTRESU` 写项目规定的标准单位；换算因子在 define 中可追溯。`RPSTRESN` 从 `RPSTRESC` 复制，保留项目规定的小数位；例如初潮年龄 `12` 岁 → `RPORRES = "12"`、`RPORRESU = "YEARS"`、`RPSTRESC = "12"`、`RPSTRESN = 12`、`RPSTRESU = "YEARS"`。
6. **日期型结果不进 `RPDTC`**：`LMPSTDTC`（末次月经开始日期）、`EDLVRDTC`（预产期）、`EDCDTC`（估计受孕日）、`PRGENDTC`（妊娠结束日期）这些“结果本身是日期”的检查项，应把 ISO 8601 日期字符串放进 `RPORRES`/`RPSTRESC`，`RPDTC` 仍然放“这次问诊/评估实际发生的日期”。不要把两个日期混为一谈。
7. **`RPSTAT = NOT DONE` 的用法**：检查/问诊没做成（受试者拒绝、不适用、无法评估）时，建一条记录，`RPSTAT = NOT DONE`、`RPREASND` 写原因，所有结果变量留空。**有结果时 `RPSTAT` 必须为空**；不能既填结果又填 `NOT DONE`。
8. **`RPLOBXFL` 的派生**：按 `USUBJID + RPTESTCD`（必要时加 `RPCAT`/`RPSCAT`）分组，取 `RPDTC < RFXSTDTC` 且结果非缺失的最后一条标 `Y`，其余为空；`RFXSTDTC` 缺失时不标。`RPBLFL` 按 SAP 的基线定义标 `Y`，同组一般只有一条；**权威基线以 ADaM 为准**，SDTM 的 `RPBLFL` 只为向后兼容。
9. **`RPDRVFL` 的派生**：由其他记录计算/汇总得到的记录（如按 Tanner 分期换算出的发育评分、由多次测量汇总的均值）标 `Y`，并在 define 中写明算法；派生记录的 `RPORRES` 可以为空，`RPSTRESC`/`RPSTRESN` 放派生值。**原始记录不能标 `RPDRVFL`**。
10. **`RPDTC`/`RPDY` 的派生**：`RPDY = RPDTC - RFSTDTC`，当天及之后 `+1`，之前不加，**无第 0 天**；日期不完整（如只有 `2024-02`）时不硬算 `RPDY`。`RPDTC` 必须是 ISO 8601，不能写 `2024/02/20` 或 `20-FEB-2024`。
11. **`RPDUR` 只放采集到的持续时间**：如“阴道出血持续 3 天”写作 `P3D`。`RPDUR` 不是由 `RPENDTC - RPSTDTC` 反推的派生值；如果项目只有起止日期、没有采集持续时间，就不填 `RPDUR`。
12. **时间点五件套要一致**：`RPTPT`/`RPTPTNUM`/`RPELTM`/`RPTPTREF`/`RPRFTDTC` 是一个整体。`RPELTM` 是“相对 `RPTPTREF` 的计划经过时长”（ISO 8601 duration），不是时刻；`RPRFTDTC` 是该参考点的实际日期时间。不要只填 `RPELTM` 不填 `RPTPTREF`，也不要把它写成 `08:00` 这样的钟表时间。
13. **`RPGRPID` 与跨域链接分开用**：同一次评估的多条发现用 `RPGRPID`；需要与 PR 的操作记录、LB 的化验记录、BS 的标本记录精确配对时，用 `RPLNKID`/`RPLNKGRP` 或 [[RELREC_记录关系]]。链接键一旦使用，必须能唯一回指，不能只是一个好看的序号。
14. **“部位/侧别/方法/标本”按 3.6 处理**：v3.4 IG 的 RP 表没有 `RPLOC`/`RPLAT`/`RPMETHOD`/`RPSPEC`，不要硬加。先把语义压进 `RPTESTCD`/`RPTEST` 与 `RPCAT`/`RPSCAT`，必要时用 `RPREFID` 回查、用 SUPPRP 承载，或把本质属于标本检查的数据分流到 LB/BS。
15. **妊娠相关数据要分流**：`PREGIND`（是否妊娠）、`PREGNN`（妊娠次数）、`BRTHLVN`（活产数）在 RP；血/尿 HCG 妊娠试验在 [[LB_实验室检查]]；妊娠本身作为不良事件或病史时在 [[AE_不良事件]]/[[MH_病史]]；妊娠结局（流产、分娩）作为事件在 AE/CE。**同一事实不要在 RP 和 AE 各写一遍**，除非分别表达“发现”和“事件”两个不同层面。

---

## 5. 与其他域的关系

- **与 [[DM_人口学]]**：`STUDYID`、`USUBJID` 必须完全一致；`RPDY`、`VISITDY`、`EPOCH` 依赖 DM 的 `RFSTDTC`；`RPLOBXFL` 依赖 `RFXSTDTC`。RP 的很多检查项（如 `CHILDPOT`、`MENARAGE`、`MENOSTAT`、Tanner 分期）与 DM 的 `SEX`、`AGE` 强相关，分析时要一起看：男性不应有 `MENARAGE`，女性不应有 `TANMGS`（男性生殖器 Tanner 分期），P21/数据审阅会抓这类性别与检查项不匹配的问题。
- **与 [[LB_实验室检查]]（最需要划界）**：HCG 妊娠试验、FSH/LH/雌二醇/睾酮、精液常规等**样本分析结果**在 LB；RP 只放“问诊/检查得到的生殖状态与发现”。同一次访视既有“尿 HCG 阴性”（LB）又有“受试者自述未妊娠”（RP `PREGIND = N`）是正常的，因为来源不同；但不要在 RP 里重复一份 HCG 数值。
- **与 [[UR_泌尿系统发现]]**：UR 装泌尿系统（肾、输尿管、膀胱、尿道）的发现，RP 装生殖系统（卵巢、子宫、宫颈、阴道、外阴、睾丸、附睾、前列腺等）的发现。盆腔检查同时涉及两个系统时，按“器官归属”拆分：膀胱在 UR，子宫/附件在 RP；不要因为“都在盆腔”就混在一个域。
- **与 [[PR_操作与程序]]**：妇科检查、阴道镜、宫腔镜、超声、睾丸体积测量等**操作过程**（设备、体位、操作者、麻醉、并发症）在 PR；RP 只放操作看到的发现/测量结果。两者用 [[RELREC_记录关系]] 或 `RPLNKID`/`RPLNKGRP` 关联；如果只收集了发现、没收集操作，PR 可以不建，不必硬造。
- **与 [[AE_不良事件]]**：阴道出血、睾丸疼痛、盆腔感染、妊娠期并发症等“发生的事件”在 AE；RP 记录的是“检查/问诊发现”（如 `PREGIND = Y`、`BLEEDIND = Y`）。若妊娠本身按方案作为 AE 收集，AE 里应有一条妊娠事件，RP 里仍可有 `PREGIND`/`PREGNN` 的发现记录，但要在 define 中说明两者关系，避免审阅者认为是重复。
- **与 [[SUPP_补充限定]]（SUPPRP）**：RP 没有标准变量承载的细节（如具体避孕药名称、Tanner 分期的照片编号、检查备注、扩展的解剖部位/方法说明）放 SUPPRP，`RDOMAIN = RP`、`IDVAR = RPSEQ`、`IDVARVAL = RPSEQ` 的值。**不要把 SUPPRP 当成“想加什么列就加什么列”的借口**；能压进标准变量的，优先用标准变量。
- **与 [[RELREC_记录关系]]**：RP 与 PR（操作）、LB（化验）、BS（标本）、AE（事件）需要精确配对时使用 RELREC；能靠 `RPLNKID`/`RPLNKGRP` 唯一对应时可以不建 RELREC。RELRE 的 `RDOMAIN`/`IDVAR`/`IDVARVAL` 必须与实际数据集一致。
- **与 [[MH_病史]]**：既往妇科手术、绝经、不孕症、既往妊娠史等“历史”在 MH；RP 记录本次评估时点的状态/发现。比如“20 年前子宫切除”在 MH，“本次检查阴道残端愈合良好”在 RP，两者不冲突。
- **与 [[PE_体格检查]]**：一般体格检查中的发育、营养、外观在 PE；结构化的生殖系统专项检查（妇科/男科）在 RP。项目要在 spec 中明确“哪些体检项进 PE、哪些进 RP”，同一发现不能两边都放。
- **与 [[TU_肿瘤识别]] / [[TR_肿瘤结果]]**：卵巢癌、宫颈癌、前列腺癌等肿瘤病灶的识别与测量走 TU/TR；RP 不做肿瘤追踪。若生殖系统检查“顺便发现一个肿块”，应按方案判断：作为肿瘤相关发现则进 TU/TR，作为非肿瘤性形态发现才考虑 RP/其他身体系统域。
- **与 BS/BE（生物样本发现/生物样本事件）**：如果数据本质是“对精液、阴道分泌物、子宫内膜组织等标本本身的检查”，应优先用 BS 承载标本发现、BE 承载采集/处理事件；RP 只放“受试者身上的检查/问诊发现”。
- **与 MO（形态学，v3.4 已退役）**：v3.4 不再有 MO，原本可能放 MO 的生殖系统形态学发现（如子宫大小、卵巢体积、睾丸体积等宏观测量）应迁移到 RP（或按解剖部位归入相应身体系统域）。但迁移时要遵守 3.6：v3.4 IG 的 RP 表没有 `RPLOC`/`RPLAT`/`RPMETHOD`，不能把 MO 的列原样搬过来；要先做变量映射和 CT 核对。
- **与 [[SC_受试者特征]]**：受试者固有特征（如眼色、胎记）在 SC；生殖相关的“状态/史”优先 RP。迁移旧数据时注意不要既留 SC 又进 RP。

---

## 6. 完整示例记录

下面演示一名女性受试者（`ABC-001-001`）在筛查期（`VISITNUM = 1`、`VISIT = SCREENING`、`RPDTC = 2024-02-20`、`RPDY = -10`）完成生殖系统问诊与青春期发育评估的 6 条记录。设 `RFSTDTC = 2024-03-01`。

| STUDYID | DOMAIN | USUBJID | RPSEQ | RPTESTCD | RPTEST | RPCAT | RPSCAT | RPORRES | RPORRESU | RPSTRESC | RPSTRESN | RPSTRESU | RPSTAT | VISITNUM | VISIT | RPDTC | RPDY |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| ABC-001 | RP | ABC-001-001 | 1 | CHILDPOT | Childbearing Potential | REPRODUCTIVE STATUS | FEMALE | Y | | Y | | | | 1 | SCREENING | 2024-02-20 | -10 |
| ABC-001 | RP | ABC-001-001 | 2 | PREGIND | Pregnant Indicator | REPRODUCTIVE STATUS | FEMALE | N | | N | | | | 1 | SCREENING | 2024-02-20 | -10 |
| ABC-001 | RP | ABC-001-001 | 3 | MENARAGE | Menarche Age | REPRODUCTIVE HISTORY | FEMALE | 12 | YEARS | 12 | 12 | YEARS | | 1 | SCREENING | 2024-02-20 | -10 |
| ABC-001 | RP | ABC-001-001 | 4 | MENOSTAT | Menopause Status | REPRODUCTIVE STATUS | FEMALE | PREMENOPAUSAL | | PREMENOPAUSAL | | | | 1 | SCREENING | 2024-02-20 | -10 |
| ABC-001 | RP | ABC-001-001 | 5 | BCMETHOD | Birth Control Method | CONTRACEPTION | FEMALE | ORAL CONTRACEPTIVE | | ORAL CONTRACEPTIVE | | | | 1 | SCREENING | 2024-02-20 | -10 |
| ABC-001 | RP | ABC-001-001 | 6 | TANFBS | Tanner Scale for Females, Breast Stage | PUBERTAL DEVELOPMENT | FEMALE | 4 | | 4 | 4 | | | 1 | SCREENING | 2024-02-20 | -10 |

**这个例子在演示什么**：

- 行 1：`CHILDPOT = Y` 表示有生育潜能；定性结果只到 `RPSTRESC`，`RPSTRESN`/`RPSTRESU` 为空。
- 行 2：`PREGIND = N` 表示未妊娠。注意这不是 HCG 化验值（HCG 应在 LB），而是问诊/评估得到的妊娠指示。
- 行 3：`MENARAGE = 12` 是数值结果，`RPORRESU = YEARS`、`RPSTRESN = 12`、`RPSTRESU = YEARS` 三件套齐全；`RPTEST` 是 CT 全名 `Menarche Age`。
- 行 4：`MENOSTAT = PREMENOPAUSAL` 是定性分类结果，只到 `RPSTRESC`；不要把它写成 `MENOAGE` 的数值。
- 行 5：`BCMETHOD = ORAL CONTRACEPTIVE` 是定性结果；如果项目需要记录具体药物名称，放 SUPPRP 或按方案处理，不要自造 `RPDRUG` 列。
- 行 6：Tanner 乳房分期 `TANFBS = 4` 是等级数值，`RPSTRESN = 4`；`RPSTRESU` 为空（分期没有单位）。男性受试者对应的是 `TANMGS`/`TANMPHS`，不能混用。
- 全部记录的 `RPDTC` 相同、`RPDY = -10`：检查发生在 `RFSTDTC = 2024-03-01` 之前 10 天，按规则 `RPDY` 为负、无第 0 天。
- 全部记录的 `RPSTAT` 为空：因为这些检查都做了并产生了结果；若某项没做，应另建一条 `RPSTAT = NOT DONE`、`RPREASND` 写原因、结果全空的记录。

---

## 7. 常见错误与 Pinnacle 21 常报问题

1. **`RPTESTCD` 超过 8 字符或含非法字符**：如 `MENARCHEAGE`、`CHILDBEARING_POTENTIAL`、`12AGE`。`RPTESTCD` 必须 ≤8 字符、只能字母/数字/下划线、不能以数字开头。
2. **`RPTESTCD`/`RPTEST` 不成对或不在 CT**：只填短名不填全名；或全名与短名语义不一致（`CHILDPOT` 配 `Menopause Status`）；或用了 C106479 中不存在的自造值且 define 未声明扩展。
3. **`DOMAIN` 不等于 `RP`**：写成 `RP `（带空格）、`RPT`、`REPRO`，或直接空着。P21 会报域缩写不一致。
4. **`RPSEQ` 缺失/重复/为 0**：`RPSEQ` 是 Req，受试者内必须唯一；允许小数和不必从 1 开始，但不能空、不能重复。
5. **有结果却同时 `RPSTAT = NOT DONE`**：状态与结果矛盾；或检查没做却填了 `RPORRES = NORMAL`。`RPSTAT = NOT DONE` 时结果必须全空，且 `RPREASND` 应有值。
6. **定性结果填了 `RPSTRESN`**：`Y`/`N`/`REGULAR`/`PREGNANT` 同时写数值列，导致类型冲突；`RPSTRESN` 只用于真正的数值结果。
7. **`RPSTRESU` 有值但 `RPSTRESN` 为空**：单位失去了依附对象；或数值结果有 `RPSTRESN` 却没有 `RPSTRESU`，审阅者无法解释量纲。
8. **`RPORRES` 与 `RPSTRESC` 语义不一致**：`RPORRES = YES`、`RPSTRESC = N` 是录入错误；`RPORRES = NOT PREGNANT`、`RPSTRESC = N` 虽然简短，但必须保证主题仍是 `PREGIND`，不能把“未妊娠”误解成“否”。
9. **`RPDTC` 不是 ISO 8601**：`2024/02/20`、`20-FEB-2024`、`20240220`；或把只有日期的记录补成 `T00:00` 冒充时间。
10. **`RPDY` 算错或出现 0**：`RPDTC = RFSTDTC` 时应为 `1`；日期不完整时硬算；或没有 `RFDTC` 就填 `RPDY`。
11. **成对/性别相关检查项缺失关键限定**：女性出现 `TANMGS`、男性出现 `MENARAGE`，或同一 `RPTESTCD` 在同一次评估下出现多条却没有任何区分信息（`RPCAT`/`RPSCAT`/`RPREFID` 都没用）。
12. **`RPGRPID` 跨访视复用**：把不同访视/不同评估的记录填了同一个 `RPGRPID`，导致分组失去意义；分组应限于同一时点/同一次评估。
13. **`RPLOBXFL`/`RPBLFL` 同组多个 `Y`**：同一 `USUBJID + RPTESTCD` 下出现两条以上暴露前/基线标志；或 `RFXSTDTC` 缺失却硬标 `RPLOBXFL = Y`。
14. **把化验值塞进 RP**：`RPTESTCD = HCG`、`FSH`、`TESTOSTERONE` 并填数值——这些应在 [[LB_实验室检查]]；RP 只放生殖状态/发现，不放样本分析结果。
15. **把操作过程塞进 RP**：检查设备型号、操作者姓名、麻醉方式、探头类型出现在 RP 列里；这些应进 [[PR_操作与程序]]。RP 记录的是“看到了什么”，不是“怎么做的”。
16. **把 v3.4 已退役的 MO 变量搬进 RP**：把 `MOLOC`/`MOLAT`/`MOMETHOD` 改名成 `RPLOC`/`RPLAT`/`RPMETHOD` 硬加进 RP。v3.4 IG 的 RP 表没有这些变量（见 3.6），迁移时必须做变量映射，而不是改前缀。
17. **`RPDUR` 用日期差反推**：没有采集持续时间却填了 `P10D`；或把 `RPDUR` 写成 `10`（缺 ISO 8601 的 `P`/`T` 标记）。
18. **SUPPRP 的 `IDVAR`/`IDVARVAL` 写错**：`RDOMAIN` 不是 `RP`，或 `IDVAR` 不是 `RPSEQ`，导致补充限定无法回指主记录。

---

## 8. v3.4 与 v3.3 差异（对照）

**v3.4 基线**：RP 是 Findings 类的身体系统发现域，数据集 `rp.xpt`，Label 为 Reproductive System Findings，结构为 **one record per finding or result per time point per visit per subject**，Key 为 `STUDYID, USUBJID, RPTESTCD, VISITNUM, RPDTC`，共 **36 个标准变量**（标识 9、主题与分组 4、结果 5、记录限定 5、时间 13）。变量集、Role、Core 与 `v34_RP.txt` 逐行一致。

**一个必须说明的历史事实**：RP 并不是 v3.4 才出现的新域，它在 **SDTMIG v3.3 中已经存在**，而且 v3.3 的 36 变量骨架与 v3.4 基本一致；只是**旧版教程漏收了 RP**，导致学员以为它是新域。本笔记是按 v3.4 权威表补写的完整域笔记，不是“v3.4 新增域”。

| 变化 | v3.3 | v3.4 | 影响 |
|---|---|---|---|
| 域是否存在 | 已存在（旧教程漏收） | 继续保留，列入 Findings 域清单（36 变量） | v3.4 项目必须按本笔记补交 RP；不能因为旧教程没有就省略 |
| 变量集 | 36 个标准变量 | 36 个标准变量，骨架一致 | 基本无需改 spec；新增项目直接按 v3.4 表建库 |
| 结构/Key | one record per finding or result per time point per visit per subject；Key 同上 | 相同 | 不需要改结构 |
| `RPTESTCD`/`RPTEST` CT | C106479/C106478（可扩展） | 同一对 codelist，**CT 版本随 v3.4 更新** | 升级时复核新增/修订的生殖检查短名，避免用旧包中已弃用的值 |
| 其他 CT | C71620（UNIT）、C66789（ND）、C66742（NY）、C99079（EPOCH） | 同一组 codelist，版本更新 | 升级时统一 CT 包版本，define 中声明 CT 版本 |
| `RPSPEC`/`RPMETHOD`/`RPLOC`/`RPLAT` | 不在 v3.3 IG 的 36 变量表中（示例/超集中可见） | 同样不在 v3.4 IG 的 36 变量表中 | **不要因为示例中出现就硬加**；按 3.6 用 `RPTESTCD`/`RPCAT`/`RPSCAT`/SUPPRP 或分流到 LB/BS 处理 |
| MO 的关系 | MO 与身体系统域并存，生殖系统形态学可放 MO 或 RP | **MO 已退役**，生殖系统形态学发现应迁入 RP 或其他身体系统域 | 迁移项目要做 MO→RP 的变量映射；注意 RP 没有 `RPLOC` 等列，不能原样搬 |
| 版本声明 | SDTMIG v3.3 / SDTM v1.7 | SDTMIG v3.4 / SDTM v2.0 | define 中 `SDTMIGVER = 3.4`、`SDTMVER = 2.0` |

**从 3.3 升级到 3.4 的动作**：

1. **补域**：如果旧教程/旧 spec 漏了 RP，先按本笔记的 36 变量表建域，确认 `RPTESTCD`/`RPTEST`、`RPCAT`/`RPSCAT`、结果三件套、`RPSTAT`/`RPREASND`、时间变量都齐全。
2. **核 CT**：用 v3.4 对应的 CDISC CT 包核对 C106479/C106478/C71620/C66789/C66742/C99079，清理已弃用值，补齐新增值；扩展值在 define 中写明。
3. **核结构**：确认数据集是一行一个发现/结果，Key 为 `STUDYID, USUBJID, RPTESTCD, VISITNUM, RPDTC`；`RPSEQ` 受试者内唯一。
4. **核边界**：把误放在 RP 的化验值迁到 LB、操作过程迁到 PR、事件迁到 AE、肿瘤迁到 TU/TR、泌尿发现迁到 UR；把 v3.4 已退役 MO 中的生殖系统形态学发现按映射规则迁入 RP，但**不要照搬 MO 的 `MOLOC`/`MOLAT`/`MOMETHOD` 列**。
5. **核 define**：更新 `SDTMIGVER = 3.4`、`SDTMVER = 2.0`，声明 CT 版本、扩展 codelist、SUPPRP 的 `IDVAR = RPSEQ`，并检查 `RPLOBXFL`/`RPBLFL`/`RPDRVFL` 的派生说明。
6. **跑 P21**：重点看 `RPTESTCD` 长度/CT、`RPTESTCD`/`RPTEST` 成对、`DOMAIN`、`RPSEQ`、结果与 `RPSTAT` 矛盾、`RPDTC` ISO 8601、`RPDY` 一致性、`RPSTRESN`/`RPSTRESU` 配套、SUPPRP 回指等规则。

---

## 相关笔记

- [[00_SDTM教程总索引]]
- [[03_域的分类与数据集结构]]
- [[04_变量角色与Core属性]]
- [[05_变量命名与派生规则]]
- [[06_日期时间与ISO8601]]
- [[07_受控术语与编码]]
- [[DM_人口学]]
- [[LB_实验室检查]]
- [[UR_泌尿系统发现]]
- [[PR_操作与程序]]
- [[AE_不良事件]]
- [[PE_体格检查]]
- [[MH_病史]]
- [[TU_肿瘤识别]]
- [[TR_肿瘤结果]]
- [[SUPP_补充限定]]
- [[RELREC_记录关系]]
- [[MO_形态学]]
- [[09_DefineXML与Pinnacle21]]
- [[10_版本差异_v3.3与v3.4]]
