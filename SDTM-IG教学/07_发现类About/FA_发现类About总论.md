---
title: FA 发现类 About 总论（Findings About Events or Interventions）
tags:
  - SDTM
  - SDTMIG34
  - 发现类About
  - FA
  - Findings About
category: 发现类About
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
related:
  - "[[00_SDTM教程总索引]]"
  - "[[08_关系结构总览_SUPP_RELREC_POOLDEF]]"
  - "[[AE_不良事件]]"
  - "[[CE_临床事件]]"
  - "[[EX_暴露]]"
  - "[[SUPP_补充限定]]"
  - "[[RELREC_记录关系]]"
  - "[[SR_皮肤反应]]"
created: 2026-12-06
---

# FA 发现类 About 总论（Findings About Events or Interventions）

> 一句话：FA 不是“又一个 Findings 域”，而是**挂在某个事件或干预身上的“附加测量”**——一行记录回答的是“在某个父对象（AE、CE、MH、EX、CM、PR……）上，测了它的哪一个属性，测出来的值是多少”。
>
> 读者定位：零基础。读完能判断一份 CRF 上的数据该进 FA、该进父域、还是该进 SUPP；能写对 `FAOBJ` 与 `FATESTCD` 这一对“对象 + 测什么”；能用 `FASPID`/`FAGRPID` 加 RELREC 把 FA 正确挂回父记录。

分类：发现类About ｜ 总索引：[[00_SDTM教程总索引]] ｜ 相关：[[08_关系结构总览_SUPP_RELREC_POOLDEF]]、[[AE_不良事件]]、[[CE_临床事件]]、[[EX_暴露]]、[[SUPP_补充限定]]、[[RELREC_记录关系]]

---

## 1. 用途与适用场景

### 1.1 FA 到底在解决什么问题

在 SDTM 里，事件类域（AE、CE、MH、DS……）和干预类域（EX、CM、PR……）的每一条记录，描述的是“**这件事/这次干预作为一个整体**”。比如一条 AE 记录里有 `AESEV`（严重程度）、`AESER`（是否严重）、`AESTDTC`/`AEENDTC`（起止时间）——这些都是**整个事件**的属性，只有一份，跟着事件从开始到结束。

但真实CRF上经常出现这样的情况：某一个属性并不是“整体一份”，而是**随访视、随时间点反复测**。典型例子：

- 一个不良事件持续了三周，CRF 要求**每次访视都记一次当时的不良事件严重程度**。这时严重程度不是“整个 AE 的严重程度”，而是“第 3 次访视那天这个 AE 的严重程度”“第 4 次访视那天的严重程度”。它有自己的一套时间轴。
- 一个注射部位皮疹，CRF 要求**每次访视量一次直径**，单位可能是 cm 也可能是 in。直径有数值、有单位、有测量方法，这些是 Findings 类变量才装得下的东西。
- 一个偏头痛事件，CRF 要求在给药前 5 分钟、给药后 30 分钟、给药后 90 分钟各问一次“是否畏光、是否畏声、是否恶心”。这些是“关于这个偏头痛事件的伴随症状”，每个时间点一组。

这些数据有三个共同点：**（1）它们描述的不是父事件/干预的整体，而是某个侧面或某个时间点的快照；（2）它们各有自己的时间、单位、方法、评估者；（3）它们天然是“一次测量一行”的形状。**

把这类数据塞进父域会撑破父域（AE 只有一行，装不下 5 次访视的严重程度）；塞进 SUPP 又会丢掉数值、单位、时点和统计能力（SUPP 的 `QVAL` 只是一段文本）。于是 IG 定义了 **Findings About（简称 FA）**：结构上完全沿用 Findings 通用观测类（和 LB、VS 一样是“一次测量一行”），只额外加了一个变量 `FAOBJ`，用来指“这条测量说的是谁”。

### 1.2 源文件给出的五类典型场景

SDTMIG v3.4 原文 6.4.1 列了五种“该用 FA”的情形，逐条翻译并配上例子：

| # | 原文场景 | 白话解释 | 例子 |
|---|---|---|---|
| 1 | 与父事件/干预**整体时点不同**的数据 | 父事件只有起止，FA 是过程里的“快照” | AE 期间每次访视记录严重程度 |
| 2 | 带有**自己的 Qualifier**（单位、方法等）的数据 | 这些限定词只有在 Findings 结构里才能和结果放在同一行 | 皮疹直径 2.5 cm，`FAORRESU = cm` |
| 3 | **父域根本没有建记录**的数据 | 事件本身没有进 AE/CE/MH，但它的细节要报 | 类风湿关节炎是入组前提，未作为 MH 收集，但其关节症状严重程度要报 |
| 4 | 指示**相关症状或治疗是否发生**的数据 | 症状本身不构成可报 AE，但方案要求问 | 偏头痛伴随的畏光、畏声、恶心 |
| 5 | 指示**预设 AE 是否发生**的数据 | AE 域只允许放“真的发生了”的事件，回答了“没有/不知道/未做”的不能进 AE | 每次访视问“是否头痛/呼吸道感染/恶心”，答 N 或无 |

第 5 条尤其重要，它是 FA 存在感最强的地方。**AE 域里不允许出现 `AEOCCUR = N` 这种记录**——AE 域一行就代表一个真实发生的事件。所以“预设不良事件清单”式的问询，阴性答案必须落在 FA；阳性答案再在 AE 建一条完整记录，两者靠 RELREC（或 `--SPID`）相连。

### 1.3 什么时候用 FA、什么时候不用

**用 FA：**

1. 同一个父对象被**反复测量**，每次测量有自己的日期/访视/时间点。
2. 测量结果**需要单位、方法、评估者**这些 Findings 限定词。
3. 数据是“关于某个事件/干预”的，但父域里**没有对应记录**（前提疾病、既往骨折、筛选期症状等）。
4. 需要记录**预设 AE 的阴性/未做答案**。
5. 需要记录“相关症状/相关治疗是否发生”，且申办方与监管约定不把这些当作独立 AE/CM。

**不用 FA：**

- **数据描述父事件整体、且与父事件同时点** → 直接放父域的 Qualifier。AE 的整体严重程度放 `AESEV`，不要另开 FA 行；整体是否严重放 `AESER`。
- **只是给父记录补一个非标字段，没有自己的时间/结果/单位** → 放 [[SUPP_补充限定]]（如 AE 的“原始录入术语”“是否与注射相关”之类非标信息）。
- **是独立的实验室检查、生命体征、心电图** → 进 [[LB_实验室检查]]、[[VS_生命体征]]、[[EG_心电图检查]] 等标准 Findings 域。**不能把 `--OBJ` 加到标准 Findings 域上**：一个域要么是 Findings 域，要么是 Findings About 域，不能“看情况”。
- **是独立的不良事件** → 进 [[AE_不良事件]]；FA 只放“关于这个 AE 的附加测量”。
- **是干预本身（给了什么药、什么操作）** → 进 [[EX_暴露]]、[[CM_合并用药]]、[[PR_操作与程序]]。

> **零基础提示：FA 与 SUPP 的分水岭**
> 这是新手最容易混的一对。问自己一句话：**“这条信息是‘又测了一次’，还是‘给原来那条记录补个说明’？”**
> - 又测了一次（有新日期、新结果、可能有单位） → **FA**，新起一行。
> - 只是补充说明（没有独立时点，值是一段文本/代码） → **SUPP**，挂到父记录上。
>
> 更细的对照见下表。

### 1.4 FA 与 SUPP 的对照表（务必记住）

| 判断维度 | 放 FA（Findings About） | 放 SUPP（Supplemental Qualifiers） |
|---|---|---|
| 是否新增观测 | **是**。每条是一个独立观测，有自己的 `FASEQ` | **否**。只是父记录的一个附加属性 |
| 有没有自己的时间 | **有**。`FADTC`/`VISITNUM`/时间点变量，可与父事件不同 | **没有**。时间跟着父记录走 |
| 结果形态 | 数值 + 单位 + 标准值（`FAORRES`/`FAORRESU`/`FASTRESC`/`FASTRESN`/`FASTRESU`） | `QVAL` 一段字符，无单位、无标准值 |
| 能否做纵向分析 | **能**。可进 ADaM 做重复测量、时间曲线 | 通常只做展示、追溯、列表 |
| 一条父记录对应几条 | 可以很多条（每次访视一条） | 通常一条属性一条 |
| 典型例子 | 每次访视的 AE 严重程度、皮疹直径、预设 AE 的阴性答案 | AE 的原始录入词、非标的分级说明、`RACE1/RACE2` |
| 关联方式 | `FASPID`/`FAGRPID` + [[RELREC_记录关系]]（v3.4 的 FA 规范表同样无 `FALNKID`） | `RDOMAIN` + `IDVAR` + `IDVARVAL` |
| 数据集的“身份” | 自己的域（FA 或 SR 这类独立代码） | 依附于某个域（`SUPPAE`、`SUPPFA`） |

一条经验法则：**如果删掉这条信息，父记录仍然完整可读，那多半是 SUPP；如果删掉它，你就丢掉了一次测量，那多半是 FA。**

---

## 2. 数据集结构

| 项目 | 内容 |
|---|---|
| 所属类别 | Findings About（Findings 通用观测类的特化） |
| 数据集文件 | `fa.xpt` |
| 数据集 Label | Findings About Events or Interventions |
| 结构（one record per …） | **One record per finding, per object, per time point, per visit per subject**（每个受试者、每个对象、每个时间点/访视、每项测量一行） |
| Key | `STUDYID, USUBJID, FASEQ`；按内容看是 `USUBJID + FAOBJ + FATESTCD + 时间点` |
| 是否有 `--SEQ` | **有**，`FASEQ`，Req。拆分 FA 时还必须**跨拆分文件在 USUBJID 内唯一** |
| 典型记录量级 | 中等偏大。一个受试者若有 3 个 AE、每个 AE 访视 5 次、每次测 2 项，就是 30 行；预设 AE 清单类研究可到每人几十行 |
| 变量前缀 | `FA`（独立编码的 Findings About 域则用自己的两位代码，如 SR） |
| 排序 | 常按 `USUBJID, FAOBJ, FATESTCD, FADTC, FASEQ` |

**“什么进、什么不进”一句话判断**：**这条数据是不是“关于某个事件/干预的一次测量”，并且不能作为父记录的一个 Qualifier、也不适合作为 SUPP？** 是 → FA；否 → 父域或 SUPP。

### 2.1 三种组织方式（原文 6.4.2）

IG 允许申办方按研究规模选择三种组织方式，**同一个项目内部要统一**：

**方式一：单一 FA 数据集。** 所有“关于事件/干预的发现”都放 `fa.xpt`，用 `FACAT`/`FASCAT` 区分主题（如 `FACAT = MIGRAINE SYMPTOMS`、`FACAT = PRE-SPECIFIED AE`）。这是最常见、最省事的做法，适合 FA 数据量不大的研究。

**方式二：拆分 FA 数据集（split）。** 按父域拆成 `face.xpt`（关于 CE 的）、`famh.xpt`（关于 MH 的）等。规则很硬：

- `DOMAIN` 仍然是 `FA`，所有带前缀的变量仍然是 `FA` 前缀（不是 `FACE` 前缀）。
- 数据集名 = 域代码 + 最多两个字符表示父域（`FACE`、`FAMH`）。
- **`FASEQ` 必须在 `USUBJID` 内跨所有拆分文件唯一**——这是最容易踩的坑，`face.xpt` 里 `FASEQ = 1` 和 `famh.xpt` 里 `FASEQ = 1` 是冲突的。
- SUPP 也要跟着拆（`suppface.xpt`、`suppfamh.xpt`），其中 `RDOMAIN` 仍写 `FA`。
- 如果定义数据集级 RELREC（如 CE 与 FACE 之间），`RDOMAIN` 允许写到 4 个字符，以便描述“CE 父记录 ↔ FACE 子记录”。

**方式三：给 Findings About 一个独立的域代码。** 不叫 FA，而是像 SR 那样自定一个两位代码（`DOMAIN = SR`，变量前缀 `SR`）。前提是仍然遵守 FA 的全部规矩——**`--OBJ` 必须每条都填**，且不能把 `--OBJ` 加到标准 Findings 域上。什么时候值得单开一个域？当这类数据量大、有自己一套 CT（如 `SRTESTCD`/`SRTEST`）、统计上要单独处理时。[[SR_皮肤反应]] 就是 IG 亲自示范的样板。

> **零基础提示：为什么 SR 不叫 FA？**
> 因为 `FA` 是“通用容器”，`FATESTCD` 的 CT 分散在多个治疗领域 codelist 里，很难统一管理。当某一类“关于干预的发现”足够成体系（皮肤反应就是典型），IG 就给它一个独立代码，配一套专属 CT。**结构上它仍然是 Findings About**：`SROBJ` 就是 SR 版的 `--OBJ`，`SRTESTCD` 就是 SR 版的 `FATESTCD`。理解了 FA，SR 只是换了个前缀。

---

## 3. 变量逐个说明

FA 规范表共 **30 个变量**，下面按原文顺序全部列出（`Perm` 变量一个不省）。分组只是为了阅读方便，顺序与原文一致：标识 → 主题/对象 → 分组 → 结果 → 位置与评估 → 时间。

> 表头里的 `*` 表示该变量可能受 CT 约束；括号里的名字是 CDISC/NCI codelist 名。

### 3.1 标识类（Identifier）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| STUDYID | Study Identifier | Char | Identifier | Req | 研究编号 | 全研究统一的研究标识，与 DM 及其他所有域一致 |
| DOMAIN | Domain Abbreviation | Char | Identifier | Req | 固定值 `FA` | 本域缩写。**拆分数据集时仍写 `FA`**，不写 `FACE` |
| USUBJID | Unique Subject Identifier | Char | Identifier | Req | 全研究唯一 | 跨研究/申请唯一标识受试者，必须能在 [[DM_人口学]] 找到 |
| FASEQ | Sequence Number | Num | Identifier | Req | 任意有效数字 | 受试者内唯一序号。**拆分 FA 时必须跨文件唯一**；不要与父域的 `--SEQ` 混用 |
| FAGRPID | Group ID | Char | Identifier | Perm | 自由文本/编号 | 把同一受试者、同一域内“一组相关记录”串起来。适合“同一次评估产生的多条结果” |
| FASPID | Sponsor-Defined Identifier | Char | Identifier | Perm | 申办方自定义 | CRF 上的行号、系统生成的表单 ID。**回指父记录最常用的抓手**，常直接抄父域的 `--SPID` |

### 3.2 主题与对象（Topic / Synonym / Record Qualifier / Grouping）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| FATESTCD | Findings About Test Short Name | Char | Topic | Req | `*`，多个治疗领域 CT；≤8 字符，字母/数字/下划线，不能以数字开头 | **“测的是哪个属性”**的短名。常直接沿用父域 Qualifier 的变量名：`SEV`、`OCCUR`、`TOXGR`；也可自定如 `DIAM`、`COUNT`、`DUR` |
| FATEST | Findings About Test Name | Char | Synonym Qualifier | Req | `*`，与 `FATESTCD` 对应；≤40 字符 | `FATESTCD` 的完整名称，如 `Severity/Intensity`、`Occurrence`。应与 CT 的 decode 一致 |
| FAOBJ | Object of the Observation | Char | Record Qualifier | Req | 自由文本 | **这条测量在说谁**。填父域的 `--TERM` 或 `--TRT`；父域做了字典编码时填 `--DECOD`。这是 FA 区别于所有其他 Findings 域的唯一标志变量 |
| FACAT | Category for Findings About | Char | Grouping Qualifier | Perm | `*` | 主题层面的大类，如 `MIGRAINE SYMPTOMS`、`PRE-SPECIFIED AE`、`GERD`。常用来区分不同的 CRF 模块 |
| FASCAT | Subcategory for Findings About | Char | Grouping Qualifier | Perm | `*` | `FACAT` 的进一步细分 |

### 3.3 结果类（Result Qualifier / Variable Qualifier / Record Qualifier）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| FAORRES | Result or Finding in Original Units | Char | Result Qualifier | Exp | 自由文本/数值字符 | 原始收集到的结果。即使收集的是数值，也按字符存（`2.5`、`>10`、`MILD` 都能放） |
| FAORRESU | Original Units | Char | Variable Qualifier | Perm | `(UNIT)` | `FAORRES` 的单位，如 `cm`、`IN`、`mL`。无单位结果（如严重程度）留空 |
| FASTRESC | Character Result/Finding in Std Format | Char | Result Qualifier | Exp | 自由文本 | 标准化后的字符结果。把 `NONE`/`NEG`/`NEGATIVE` 统一成 `NEGATIVE`；把 `2.5 cm` 统一成 `25`（若标准单位是 mm） |
| FASTRESN | Numeric Result/Finding in Standard Units | Num | Result Qualifier | Perm | 数值 | 标准化后的**数值**结果。`FASTRESC` 是数值型内容时，这里必须同步有值 |
| FASTRESU | Standard Units | Char | Variable Qualifier | Perm | `(UNIT)` | `FASTRESC`/`FASTRESN` 的单位，如 `mm` |
| FASTAT | Completion Status | Char | Record Qualifier | Perm | `(ND)`：`NOT DONE` | 标记“这次测量没做”。**有结果就必须为空** |
| FAREASND | Reason Not Performed | Char | Record Qualifier | Perm | 自由文本 | 为什么没做，如 `Subject refused`。仅在 `FASTAT = NOT DONE` 时使用 |

### 3.4 位置、标志与评估者（Record Qualifier / Variable Qualifier）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| FALOC | Location of the Finding About | Char | Record Qualifier | Perm | `(LOC)` | 评估部位，如 `ARM`、`FOREARM`、`BACK` |
| FALAT | Laterality | Char | Variable Qualifier | Perm | `(LAT)`：`RIGHT`/`LEFT`/`BILATERAL` | 侧别，细化解剖部位 |
| FALOBXFL | Last Observation Before Exposure Flag | Char | Record Qualifier | Perm | `(NY)`：`Y` 或空 | 操作型派生标志：`RFXSTDTC` 之前**最后一个非缺失值**。只能是 `Y` 或空 |
| FABLFL | Baseline Flag | Char | Record Qualifier | Perm | `(NY)`：`Y` 或空 | 基线标志。IG 特别说明：**保留它只为向后兼容**，统计分析用的权威基线标志在 ADaM |
| FAEVAL | Evaluator | Char | Record Qualifier | Perm | `(EVAL)` | 谁做的评估，如 `INVESTIGATOR`、`ADJUDICATION COMMITTEE`、`VENDOR`。**只用于主观评估**；客观采集/派生数据应为空 |

### 3.5 时间类（Timing）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| VISITNUM | Visit Number | Num | Timing | Exp | 数值 | 临床访视编号，`VISIT` 的数值版，用于排序 |
| VISIT | Visit Name | Char | Timing | Perm | 方案定义 | 访视名称，如 `VISIT 3`、`WEEK 4`。可与 `VISITNUM`/`VISITDY` 并用 |
| VISITDY | Planned Study Day of Visit | Num | Timing | Perm | 整数 | 计划访视日，以 DM 的 `RFSTDTC` 为基准 |
| TAETORD | Planned Order of Element within Arm | Num | Timing | Perm | 整数 | 该访视在臂内元素序列中的计划顺序，来自 [[TA_试验臂]] |
| EPOCH | Epoch | Char | Timing | Perm | `(EPOCH)`：`SCREENING`/`TREATMENT`/`FOLLOW-UP` | 观测日期时间所属的阶段 |
| FADTC | Date/Time of Collection | Char | Timing | Exp | ISO 8601 | 本次测量/评估的日期时间。**FA 与父事件时间不同的证据就在这里** |
| FADY | Study Day of Collection | Num | Timing | Perm | 整数，无 0 | 以 `RFSTDTC` 为基准的研究日 |

### 3.6 易混变量补充说明

**（1）`FATESTCD` 与 `FATEST`。** 一对 Synonym。`FATESTCD` 是 Topic（决定这一行“是什么观测”），≤8 字符、不能数字开头；`FATEST` 是它的长名，≤40 字符。两者必须成对出现、一一对应。**CT 校验看 `FATESTCD`**，`FATEST` 要与 CT 的 decode 一致，不能写成中文。

**（2）`FAOBJ` 和 `FAORRES` 是两件完全不同的事。** `FAOBJ` 回答“**在谁身上测**”（Injection Site Rash、Migraine、Macules），`FAORRES` 回答“**测出来多少**”（2.5、SEVERE、Y）。新手常把症状名写进 `FAORRES`，把结果写进 `FAOBJ`，整张表就反了。记住：**`FAOBJ` 一定是一个“名词性对象”，不是测量值。**

**（3）`FAOBJ` 该抄父域的哪个变量。** IG 的原话大意是：`FAOBJ` 应与父域的 `--TERM` 或 `--TRT` 一致；**如果父域做了字典编码或受 CT 约束，则应填 `--DECOD`**。所以：
- AE 未编码 → 抄 `AETERM`；AE 已编码 → 抄 `AEDECOD`（示例里 `FAOBJ = NAUSEA`，就是 `AEDECOD` 的值）。
- CM → 抄 `CMTRT` 或 `CMDECOD`。
- EX → 抄 `EXTRT`。
- CE/MH → 抄 `CETERM`/`MHTERM` 或对应 `--DECOD`。
- 没有父记录时（前提疾病），`FAOBJ` 就填那个疾病/症状的标准名称。

**（4）`FAORRES` / `FASTRESC` / `FASTRESN` 三件套。** `FAORRES` 是原始值（字符），`FASTRESC` 是标准化后的字符值，`FASTRESN` 是标准化后的数值。**`FASTRESC` 是 Exp，必须有；`FASTRESN` 是 Perm，只在结果是数值时填。** 三者要能对上：`FAORRES = 2.5`（cm）、`FASTRESC = 25`、`FASTRESN = 25`、`FASTRESU = mm`。

**（5）`FASTAT` 与 `FAREASND`。** `FASTAT = NOT DONE` 表示这次测量**做了“未做”这个动作**（受试者拒做、设备故障、样本不足），此时结果三件套应全空；`FAREASND` 解释原因。反过来，只要有 `FAORRES`，`FASTAT` 必须为空。**“结果为 0”不是 NOT DONE**，0 是有效结果。

**（6）`FABLFL` 与 `FALOBXFL`。** 两个都是 `(NY)`、都只能是 `Y` 或空，但含义不同：`FALOBXFL` 是“首次暴露前最后一个非缺失值”（纯操作派生），`FABLFL` 是“基线值”。一个受试者可以有多条 `FALOBXFL = Y`（每个对象各一条），但同一对象通常只有一条 `FABLFL = Y`。

**（7）`FASEQ` / `FAGRPID` / `FASPID` 三者分工。** `FASEQ` 管唯一性；`FAGRPID` 管“把同一次评估拆出来的多条结果绑成一组”（例如一次皮肤试验判读产生的多条记录）；`FASPID` 管“这条记录来自哪张 CRF/哪一行”，也是回指父记录最常用的键。**不要把父域的 `AESEQ` 直接抄进 `FASEQ`**——两者编号体系独立。

**（8）关于 `FALNKID` / `FALNKGRP`。** 本教程以 **SDTMIG v3.4** 为基准，**v3.4 的 FA 规范表中没有这两个变量**。v3.4 里 FA 回指父记录的标准做法是：`FASPID` 抄父域的 `--SPID`，再用 [[RELREC_记录关系]] 建立记录级关系；或 `FAGRPID` 做组内绑定。`--LNKID`/`--LNKGRP` 这类直接关联变量出现在 GF、CP 等其他域，**不要因为别的域有，就给 FA 自行加 `FALNKID` 列**，否则会被当成非标变量。若项目确实需要，按 [[08_关系结构总览_SUPP_RELREC_POOLDEF]] 的约定处理，并在 define 中说明。

**（9）示例里出现、但规范表中没有的时间点变量。** v3.4 的 FA 示例用了 `FATPT`、`FAELTM`、`FATPTREF`（时点名称、相对时间、参考点），还有 `FAEVLINT`（评估区间）。这些不在 30 个标准变量里，属于 Assumption 允许的“**可添加任何 Timing 变量**”。也就是说：**FA 的规范表是“最小标准集”，不是“只准这些列”**。但添加的必须是标准 Timing 变量，且要在 define 里申报。

---

## 4. 关键派生规则

1. **记录何时创建。** 每当 CRF 上对某个父对象（或某个“本应有父对象”的对象）产生**一次独立测量**，就建一条 FA。判断标准不是“有没有父记录”，而是“**这条数据是不是父对象整体之外的又一次观测**”。父对象整体属性仍然写在父域，不要重复搬进 FA。

2. **`FATESTCD` 怎么定。** 如果测的就是父域的某个 Qualifier（严重程度、是否发生、毒性分级），IG 要求 **`FATEST`/`FATESTCD` 与父域对应变量的 Label/变量名保持一致**：`AESEV` → `FATESTCD = SEV`、`FATEST = Severity/Intensity`；`AEOCCUR` 类 → `OCCUR`/`Occurrence`；`AETOXGR` → `TOXGR`/`Toxicity Grade`。不是父域 Qualifier 的（直径、计数、持续时间），用治疗领域 CT 或自定短名（`DIAM`、`COUNT`、`DUR`、`VOL`、`NUMEPISD`）。

3. **`FATEST` 必须与 `FATESTCD` 成对且取自 CT。** 不允许出现 `FATESTCD = SEV` 而 `FATEST = 严重程度` 这种混搭；也不允许同一 `FATESTCD` 在不同行对应不同的 `FATEST`。

4. **`FAOBJ` 的取值来源要固定。** 原则：**父域有 `--TERM` 就抄 `--TERM`；父域被字典编码/受 CT 约束就抄 `--DECOD`。** 同一个父对象在 FA 里必须用**完全相同的字符串**（大小写、空格都一致），否则审阅者按 `FAOBJ` 汇总时会把它拆成两个对象。项目内建议统一用大写或统一按字典词条原样。

5. **回指父记录（v3.4 的标准做法）。** 三步：
   - CRF 设计上给父记录一个可见编号（AE 的 `AESPID`、CE 的 `CESPID`、EX 的 `EXSPID`），FA 把它抄进 `FASPID`；
   - 在 [[RELREC_记录关系]] 里建记录级关系：父域 `RELTYPE = ONE`、FA `RELTYPE = MANY`，用同一个 `RELID` 串起来；
   - 如果一次评估产生多条 FA（如一次判读产生直径 + 水疱 + 判读结论），用 `FAGRPID` 把它们绑成一组，再整体挂到父记录。
   **只写 `FAOBJ` 不足以建立关系**——IG 明确说：父域可能有多条同主题记录（同一个 `--TERM`/`--DECOD`），光靠对象名分不清是哪一条。

6. **结果三件套的派生。** `FAORRES` 原样保留 CRF 值（含 `>10`、`26 to 100` 这类区间文本）；`FASTRESC` 做标准化（统一 `NEG`/`NEGATIVE`/`NONE` → `NEGATIVE`；单位换算后写数值字符）；`FASTRESN` 在 `FASTRESC` 可解析为数值时填入数值。**区间值只进 `FAORRES`/`FASTRESC`，`FASTRESN` 留空**，不要取中点。

7. **单位换算。** `FAORRESU` 记原始单位（`cm`、`IN`），`FASTRESU` 记标准单位（项目内统一，如 `mm`）。换算只在 `FASTRESC`/`FASTRESN` 发生，`FAORRES` 永远不动。**`FASTRESU` 有值而 `FASTRESN` 为空是不合法的组合**（除非结果是纯文本）。

8. **`FASTAT = NOT DONE` 的处理。** 每次访视都应有一条记录，即使没测。没测时：`FAORRES`/`FAORRESU`/`FASTRESC`/`FASTRESN`/`FASTRESU` 全空，`FASTAT = NOT DONE`，`FAREASND` 写原因（如 `SUBJECT REFUSED`、`NOT ASSESSED`）。**`FASTAT` 与结果互斥**，P21 会直接查这一条。

9. **日期与 `FADY`。** `FADTC` 必须是 ISO 8601（`2024-03-12` 或 `2024-03-12T09:30`）。`FADY = FADTC - RFSTDTC`，**没有 0**：当天为 1，之前为负，之后为正；`FADTC` 或 `RFSTDTC` 不完整时不计算。算法详见 [[06_日期时间与ISO8601]]。

10. **`EPOCH` 的派生。** 按 `FADTC` 落在哪个元素/阶段区间，取 `SCREENING`/`TREATMENT`/`FOLLOW-UP`。不要凭 CRF 页码猜；要与 [[SE_受试者元素]]/[[TA_试验臂]] 的元素区间对齐。

11. **`FAEVAL` 只在主观评估时填。** 研究者按量表打分 → `INVESTIGATOR`；独立评审委员会判定 → `ADJUDICATION COMMITTEE`；中心实验室/供应商读数 → `VENDOR`。**客观采集或程序派生的值（如按单位换算出的数字）不应填评估者。**

12. **哪些 Qualifier 不该在 FA 里当变量用。** Assumption 明确：`--BODSYS`、`--MODIFY`、`--SEV`、`--TOXGR` 一般**不作为 FA 的变量列**出现；严重程度、毒性分级这类信息要作为 **`FATESTCD` 的一条观测**（`SEV`、`TOXGR`）来表达，而不是再加一列 `FASEV`。同理 `--BODSYS` 属于父 AE 的系统器官分类，不搬进 FA。

13. **拆分数据集时 `FASEQ` 跨文件唯一。** 若拆 `face.xpt`/`famh.xpt`，`FASEQ` 要在 `USUBJID` 内全局唯一，不能各文件从 1 开始重编。这是 P21 常报的点。

14. **父域已经有的整体属性不要重复。** AE 的 `AESEV` 记“事件全程最大严重程度”，FA 的 `SEV` 记“某次访视当时的严重程度”，两者可以并存且不矛盾（前者是后者的汇总）。但**不要**把 FA 每次访视的严重程度再回头覆盖 `AESEV`，也不要为“最大值”单开一条 FA。

> 计算示例：`RFSTDTC = 2024-03-01`，某次评估 `FADTC = 2024-03-12` → `FADY = 12`；`FADTC = 2024-02-28` → `FADY = -2`；`FADTC = 2024-03-01` → `FADY = 1`（不是 0）。

---

## 5. 与其他域的关系

FA 是“关系型”域，几乎每条记录都在指向别处。下面按父域逐个说清，并给出双向链接。

### 5.1 与 [[AE_不良事件]]

最典型的父域。三种用法：

- **每次访视的严重程度**：AE 记录里 `AESEV` 是全程最大值；FA 里 `FATESTCD = SEV`、`FAOBJ = AEDECOD 的值`、每个访视一行。AE 与 FA 用 RELREC 关联（`AESEQ` ↔ `FASEQ`）。
- **皮疹直径/病变计数**：`FATESTCD = DIAM`/`COUNT`，`FAOBJ = Injection Site Rash` 或具体病变类型（Macules、Papules……）。这类数据必须进 FA，因为需要 `FAORRESU`。
- **预设 AE 的阴性答案**：每次访视问“是否头痛/恶心/呼吸道感染”，答 `N` 或无。**AE 域不能放阴性记录**，所以阴性答案只在 FA；阳性答案在 AE 另建一条，两者可经 RELREC 关联（若采集了关联号）。注意：阳性答案**不要求**一定建 RELREC，取决于是否采集了关联标识。

### 5.2 与 [[CE_临床事件]]

偏头痛、GERD 这类“不作为可报 AE、但作为临床事件记录”的场景，父记录在 CE。FA 里 `FATESTCD = SEV`/`OCCUR`，`FAOBJ = Migraine` 或症状名（`Sensitivity To Light`、`Aura`），`FACAT = MIGRAINE SYMPTOMS`。CE 与 FA 通过 `CESPID`/`FASPID` + RELREC 关联（示例中就是 `CESPID` ↔ `FASPID`，`RELTYPE = ONE`/`MANY`）。

### 5.3 与 [[MH_病史]]

场景 3 的典型：某个疾病是入组前提（如骨质疏松试验里的类风湿关节炎），**没有作为 MH 收集**，但它的症状严重程度要报。此时**没有父记录**，FA 独立存在，`FACAT = RHEUMATOID ARTHRITIS HISTORY`，`FAOBJ` 填具体症状（`Joint Stiffness`、`Inflammation`、`Arthralgia`），`FATESTCD = SEV`/`DUR`。**不要为了“有个父记录”而硬造一条 MH**——IG 明确允许 FA 在没有父记录时独立存在。

### 5.4 与 [[EX_暴露]]、[[CM_合并用药]]、[[PR_操作与程序]]

当 FA 描述的是“对某次给药/某个操作的皮肤反应或局部反应”时，父域是 EX（给药）、PR（操作）或 CM。注意两条边界：

- **SR 域（皮肤反应）与本条最相关**：过敏原皮肤试验的反应进 [[SR_皮肤反应]]，并用 RELREC 关联到 EX/AG 记录；但**疫苗注射后的反应原性事件（reactogenicity）不属于 SR**，应按 AE 处理。
- 干预的剂量、途径、起止时间永远在 EX/PR/CM，不要在 FA 里重复；`FAOBJ` 里可以写“Dog Epi 1 mg”这样的描述以区分剂量组，但**完整的给药信息仍以 EX 为准**（IG 的 SR 示例就是这样：`SROBJ` 写剂量描述，`EX` 里有 `EXDOSE`/`EXDOSEU`/`EXROUTE`，两者用 RELREC 关联）。

### 5.5 与 [[SUPP_补充限定]]

两种关系，别搞反：

1. **FA 的补充信息** → `SUPPFA`。比如“这条 FA 是历史性还是研究内”（`FATYP = MOST RECENT`）、亚部位（`SRSUBLOC = QUADRANT1`）。这些是**属性**，不是新观测，所以进 SUPP 而不是再开 FA 行。
2. **本该进 SUPP 的东西被误放进 FA** → 典型错误：把父 AE 的一个非标文本字段做成一条 `FATESTCD = XXX` 的 FA 记录。判断标准回到 1.4 节：有没有独立时点、是不是一次测量。

### 5.6 与 [[RELREC_记录关系]]

FA 的“父子关系”在 v3.4 **主要靠 RELREC**（配合 `FASPID`/`FAGRPID`）。写法要点：

- 记录级 RELREC：父域一行 `RELTYPE = ONE`，FA 多行 `RELTYPE = MANY`，共用一个 `RELID`；`IDVAR` 写 `AESEQ`/`FASEQ`，`IDVARVAL` 写具体序号。
- `USUBJID` 必须填（记录级关系）；只有数据集级关系才留空。
- 关系可以“两级”：既表达“FA 属于哪个 AE”，又表达“多条 FA 彼此相关”。IG 的严重程度示例给了两种写法（2 个 RELID vs 6 个 RELID），差别就在于**是否声明 FA 记录之间也相关**。

### 5.7 与 [[DM_人口学]]

`USUBJID` 必须与 DM 一致；`FADY` 用 DM 的 `RFSTDTC` 计算；`FALOBXFL` 用 DM 的 `RFXSTDTC` 判定“暴露前最后一次观测”。DM 缺 `RFSTDTC` 时上述两个派生都做不了。

### 5.8 与 [[LB_实验室检查]]、BE/BS/GF/CP 等生物样本域

界限很清楚：**有 `--OBJ` 的才是 Findings About**。LB/VS/EG 这些域不加 `FAOBJ`/`--OBJ`。如果一份数据“既是实验室检查、又想说它关于某个事件”，要拆：检查结果进 LB，与事件的关联用 RELREC 表达，而不是把 LB 改造成 FA。

与生物样本相关的域也要分清：[[BE_生物样本事件]] 记录样本的采集/处理/储存/运输等事件，[[BS_生物样本发现]] 记录样本本身的表征结果，[[GF_基因组学发现]] 记录基因组发现，[[CP_细胞表型发现]] 记录细胞表型结果。它们各自通过 `--REFID` 指向样本；样本之间的谱系用 RELSPEC 表达。若 FA 的测量挂在上述某条记录上，仍用 `FASPID` + RELREC 关联，不要把 `FAOBJ` 当成样本标识或关系键。

### 5.9 与 [[SR_皮肤反应]]

SR 是 FA 的一个**独立编码特例**：`DOMAIN = SR`、前缀 `SR`、`SROBJ` 代替 `FAOBJ`、`SRTESTCD`/`SRTEST` 代替 `FATESTCD`/`FATEST`。除此之外的规矩（结果三件套、`--STAT`、RELREC 关联、`--OBJ` 每条必填）完全继承。详见 [[SR_皮肤反应]]。

### 5.10 与 [[08_关系结构总览_SUPP_RELREC_POOLDEF]]

FA 是“一个域靠关系变量才能读懂”的最佳教材。SUPP（属性补充）、RELREC（记录关系）、POOLDEF（池定义）三者的分工与选择，见该总览。

---

## 6. 完整示例记录

**这个例子在演示什么**：受试者 `ABC-001-001` 在首次给药后第 9 天发生“注射部位皮疹”（AE），研究要求每次访视测量皮疹直径并评估当时严重程度，同时记录是否出现红斑。演示点：①同一 AE 被多次测量，`FAOBJ` 保持不变、`FATESTCD` 区分测什么；②`cm` 原始值换算成 `mm` 标准值；③阳性症状 `Erythema` 作为独立 `FAOBJ`；④`FASPID` 抄 `AESPID`，RELREC 把 5 条 FA 挂到 1 条 AE。

先看父记录（`ae.xpt`，节选）：

| STUDYID | DOMAIN | USUBJID | AESEQ | AESPID | AETERM | AEDECOD | AESEV | AESER | AESTDTC | AEENDTC |
|---|---|---|---|---|---|---|---|---|---|---|
| ABC-001 | AE | ABC-001-001 | 3 | AE-RASH-01 | Injection site rash | Injection site rash | MODERATE | N | 2024-03-10 | 2024-03-25 |

再看 FA（`fa.xpt`）：

| STUDYID | DOMAIN | USUBJID | FASEQ | FASPID | FATESTCD | FATEST | FAOBJ | FACAT | FAORRES | FAORRESU | FASTRESC | FASTRESN | FASTRESU | FAEVAL | VISITNUM | VISIT | FADTC | FADY |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| ABC-001 | FA | ABC-001-001 | 1 | AE-RASH-01 | SEV | Severity/Intensity | Injection Site Rash | INJECTION SITE REACTIONS | MILD | | MILD | | | INVESTIGATOR | 3 | VISIT 3 | 2024-03-12 | 12 |
| ABC-001 | FA | ABC-001-001 | 2 | AE-RASH-01 | DIAM | Diameter | Injection Site Rash | INJECTION SITE REACTIONS | 2.5 | cm | 25 | 25 | mm | INVESTIGATOR | 3 | VISIT 3 | 2024-03-12 | 12 |
| ABC-001 | FA | ABC-001-001 | 3 | AE-RASH-01 | OCCUR | Occurrence | Erythema | INJECTION SITE REACTIONS | Y | | Y | | | INVESTIGATOR | 3 | VISIT 3 | 2024-03-12 | 12 |
| ABC-001 | FA | ABC-001-001 | 4 | AE-RASH-01 | SEV | Severity/Intensity | Injection Site Rash | INJECTION SITE REACTIONS | MODERATE | | MODERATE | | | INVESTIGATOR | 4 | VISIT 4 | 2024-03-19 | 19 |
| ABC-001 | FA | ABC-001-001 | 5 | AE-RASH-01 | DIAM | Diameter | Injection Site Rash | INJECTION SITE REACTIONS | 1.5 | cm | 15 | 15 | mm | INVESTIGATOR | 4 | VISIT 4 | 2024-03-19 | 19 |

配套 RELREC（记录级，`FASEQ` 1–5 全部挂在 `AESEQ = 3` 下）：

| STUDYID | RDOMAIN | USUBJID | IDVAR | IDVARVAL | RELTYPE | RELID |
|---|---|---|---|---|---|---|
| ABC-001 | AE | ABC-001-001 | AESEQ | 3 | ONE | 101 |
| ABC-001 | FA | ABC-001-001 | FASEQ | 1 | MANY | 101 |
| ABC-001 | FA | ABC-001-001 | FASEQ | 2 | MANY | 101 |
| ABC-001 | FA | ABC-001-001 | FASEQ | 3 | MANY | 101 |
| ABC-001 | FA | ABC-001-001 | FASEQ | 4 | MANY | 101 |
| ABC-001 | FA | ABC-001-001 | FASEQ | 5 | MANY | 101 |

**读表要点：**

- 第 1、4 行是同一对象（`Injection Site Rash`）的严重程度，`FATESTCD = SEV`，但 `FADTC`/`VISITNUM` 不同——这正是“快照式”测量，父域 `AESEV = MODERATE` 是全程最大值，与 FA 里“第 3 次访视 MILD、第 4 次访视 MODERATE”不矛盾。
- 第 2、5 行演示单位换算：CRF 收 `cm`，标准单位 `mm`，`FAORRES` 保留 `2.5`/`1.5`，`FASTRESN` 变成 `25`/`15`。
- 第 3 行演示 `FAOBJ` 换成另一个对象（`Erythema`）——同一次评估里“皮疹整体”和“红斑”是两个对象，各占一行。
- `FAEVAL = INVESTIGATOR`：严重程度与是否红斑都是研究者主观判断，所以填；直径虽是研究者量的，但属客观测量，项目若统一按“由人评估”处理也可填，**关键是同一项目内保持一致**。
- `FADY` 以 `RFSTDTC = 2024-03-01` 计算：3-12 → 12，3-19 → 19。

---

## 7. 常见错误与 Pinnacle 21 常报问题

1. **把父域整体属性重复做成 FA。** AE 已经有 `AESEV`，又为“这次 AE 的严重程度”建一条 FA 且只有一个时点——这是多此一举。P21 层面不一定报错，但会被审阅者质疑“为什么同一信息两处存”。只有当严重程度**分时点**时才进 FA。

2. **`FAOBJ` 空着或填错。** `FAOBJ` 是 Req，**每条 FA 都必须有值**。常见填错：填成结果（`SEVERE`）、填成测试名（`Severity`）、填成父域的 `--SEQ`。P21 常见提示大意是“FAOBJ 为空/不符合预期”。

3. **`FAOBJ` 与父域 `--TERM`/`--DECOD` 不一致。** 大小写不同（`Injection site rash` vs `INJECTION SITE RASH`）、单复数不同，都会导致关联断裂。项目内要定死一套写法（建议与父域完全一致，逐字符相同）。

4. **只靠 `FAOBJ` 就宣称“已关联父记录”。** 没有 RELREC、没有共用 `FASPID`，审阅者无法判断这条 FA 属于哪一条 AE（尤其当同一受试者有两条同名 AE 时）。**关系必须显式表达。**

5. **`FASPID` 抄错或用了另一套编号。** 把 `FASPID` 填成 `FASEQ`，或填了父域表单号但父域 `--SPID` 没填，导致 RELREC 两端对不上。

6. **`FASTAT = NOT DONE` 却仍有结果。** `FASTAT` 与 `FAORRES`/`FASTRESC`/`FASTRESN` 互斥。P21 会查“有结果但标记未做”和“标记未做但结果不为空”。

7. **`NOT DONE` 记录整条缺失。** 某次访视没测就不建行——这会让人误以为“没安排这次评估”。正确做法是建一条 `FASTAT = NOT DONE` 的记录（前提是方案要求该时点评估）。

8. **`FASTRESC` 为空但有 `FAORRES`。** `FASTRESC` 是 Exp，原则上只要有结果就应填入（哪怕原样复制）。仅有 `FAORRES` 而无 `FASTRESC` 是结构缺陷。

9. **单位换算只改了数值没改单位，或反之。** `FASTRESN = 25` 但 `FASTRESU = cm`（应是 `mm`）；或者 `FAORRES = 2.5`、`FAORRESU` 空着。P21 常见提示大意是“标准单位与标准值不匹配”。

10. **区间值被硬塞进 `FASTRESN`。** `FAORRES = 26 to 100` 时 `FASTRESN` 必须为空；有人取中点或上限填入，属于篡改数据。

11. **`FAEVAL` 滥用。** 给所有记录（包括设备读数、换算值）都填 `INVESTIGATOR`。IG 说 `FAEVAL` 只用于主观评估，客观/派生数据应为空。

12. **日期非 ISO 8601，`FADY` 算错。** `FADTC = 2024/03/12`、`12-MAR-2024`；或 `FADY` 出现 0（`FADTC = RFSTDTC` 时应为 1）。部分日期（`2024-03`）不得强行补日。

13. **拆分 FA 时 `FASEQ` 重复。** `face.xpt` 与 `famh.xpt` 各自从 1 开始编号，`USUBJID` 内出现重复。IG 要求跨拆分文件唯一。

14. **在 FA 里新增 `FASEV`、`FATOXGR`、`FABODSYS` 等列。** 这些属于父域 Qualifier 或系统分类，不该作为 FA 变量；严重程度/毒性分级应作为 `FATESTCD = SEV`/`TOXGR` 的观测。

15. **`--SEQ` 与父域序号混用。** `FASEQ` 被填成 `AESEQ` 的值，导致同一受试者内重复。两个序号体系独立。

16. **`USUBJID` 与其他域不一致。** FA 里出现 DM 没有的 `USUBJID`，或同一人在不同域拼法不同。P21 常见提示大意是“USUBJID 不在 DM 中”。

17. **`FALOBXFL`/`FABLFL` 填了 `N`。** 这两个变量只能是 `Y` 或空，填 `N` 属于 CT 违规。

---

## 8. v3.4 与 v3.3 差异（对照）

**v3.4 基线**：FA 在 SDTMIG v3.4（对应 SDTM v2.0）中仍是 Findings About 类域，结构为“每个受试者、每个对象、每个时间点/访视、每项测量一行”，规范表共 **30 个变量**；`FAOBJ` 仍是 Req，仍是 FA 区别于标准 Findings 域的标志变量。

| 变化 | v3.3 | v3.4 | 影响 |
|---|---|---|---|
| 变量集/结构 | 30 个变量，Findings About 结构 | 30 个变量，结构相同 | **无结构变化** |
| `FAOBJ` | Req | Req | 不变，每条必填 |
| 关联方式 | `FASPID`/`FAGRPID` + RELREC | 同左；FA 规范表无 `FALNKID`/`FALNKGRP` | 仍用 RELREC 回指父记录 |
| CT | 治疗领域 CT | CT 包版本更新 | 复核 `FATESTCD`/`FATEST` 所属 CT |
| 版本声明 | — | `SDTMIGVER = 3.4`、`SDTMVER = 2.0` | define 需同步 |

- **FA 在 3.3 → 3.4 没有结构性变化**：变量集仍为 30 个，`FAOBJ` 仍必填，仍不能把 `--OBJ` 加到标准 Findings 域上。
- **差异仅在 CT 版本与 define 的版本声明**：`FATESTCD`/`FATEST` 所属治疗领域 CT 可能随 CT 包更新，define 的标准版本应写 v3.4。
- **SR 仍是独立编码的 Findings About**，v3.4 未改变这一设计思路；具体变量与 CT 以 v3.4 原表为准。
- 全项目级差异（GF/CP/BE/BS/RELSPEC 新增、MO 退役、IS 调整等）见 [[10_版本差异_v3.3与v3.4]]，与 FA 本身无直接关系。
- 若项目从 3.3 升 3.4，FA 需要复核的是：`FATESTCD` 所属治疗领域 CT 的版本、拆分数据集的命名与 `FASEQ` 唯一性规则、以及 define 中的标准版本声明。

---

## 相关笔记

- [[00_SDTM教程总索引]]
- [[03_域的分类与数据集结构]]
- [[04_变量角色与Core属性]]
- [[05_变量命名与派生规则]]
- [[06_日期时间与ISO8601]]
- [[07_受控术语与编码]]
- [[08_关系结构总览_SUPP_RELREC_POOLDEF]]
- [[FA_发现类About总论]]（本篇）
- [[AE_不良事件]]
- [[CE_临床事件]]
- [[MH_病史]]
- [[EX_暴露]]
- [[CM_合并用药]]
- [[PR_操作与程序]]
- [[SUPP_补充限定]]
- [[RELREC_记录关系]]
- [[SR_皮肤反应]]
- [[DM_人口学]]
- [[LB_实验室检查]]
- [[BE_生物样本事件]]
- [[BS_生物样本发现]]
- [[GF_基因组学发现]]
- [[CP_细胞表型发现]]
- [[09_DefineXML与Pinnacle21]]
- [[10_版本差异_v3.3与v3.4]]
