---
title: OE 眼科检查（Ophthalmic Examinations）
tags:
  - SDTM
  - SDTMIG34
  - 发现类
  - OE
category: 发现类域
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
related:
  - "[[00_SDTM教程总索引]]"
  - "[[DM_人口学]]"
  - "[[PR_操作与程序]]"
  - "[[AE_不良事件]]"
  - "[[NV_神经系统发现]]"
  - "[[MO_形态学]]"
  - "[[SUPP_补充限定]]"
  - "[[RELREC_记录关系]]"
created: 2026-12-06
---

# OE 眼科检查（Ophthalmic Examinations）

> 一句话：OE 装的是**眼睛和视觉功能的检查结果**——视力、眼压、裂隙灯、眼底、OCT、视野等；一个“检查项目 × 方法 × 部位 × 时间点”一行，左右眼靠 `OELAT` 区分，研究关注眼靠 `FOCID` 标识。
>
> 读者定位：零基础。读完能看懂 OE 的 spec、知道 52 个标准变量各装什么、能正确处理 OD/OS/OU 与 `OELAT`、能判断眼-related 数据该进 OE、AE、PR 还是 SC。
>
> 版本：SDTMIG v3.4（对应 SDTM v2.0）；与 v3.3 的差异见第 8 节。

分类：发现类域 ｜ 总索引：[[00_SDTM教程总索引]] ｜ 相关：[[DM_人口学]]、[[PR_操作与程序]]、[[AE_不良事件]]、[[NV_神经系统发现]]、[[MO_形态学]]、[[SUPP_补充限定]]、[[RELREC_记录关系]]

---

## 1. 用途与适用场景

OE 属于 **Findings（发现类）**，原文定义是：承载测量**眼部健康与视觉状态**的检查，用于发现视觉系统各组成部分的异常，并判断受试者“看得有多好”。它覆盖从眼前段到眼后段、从结构到功能的各类眼科检查。

**典型进 OE 的内容**：

- **视力（visual acuity）**：ETDRS 字母数、Snellen 小数/分数、logMAR；
- **眼压（intraocular pressure, IOP）**：mmHg；
- **裂隙灯检查（slit lamp）**：结膜、角膜、前房、虹膜、晶体的异常与判读；
- **眼底/检眼镜检查（ophthalmoscopy）**：视盘、黄斑、视网膜；
- **光学相干断层扫描（OCT）**：视网膜厚度、黄斑水肿等；
- **视野（visual field）**、对比敏感度（contrast sensitivity）、色觉；
- **角膜内皮细胞计数、角膜厚度**等眼前段测量；
- **眼科总体判读**：正常/异常（`INTP`）；
- **滴眼液舒适度**等以量表形式收集的眼部主观评价（方案把它作为“检查结果”时）。

**典型不进 OE 的内容**：

| 数据 | 应去的域 | 原因 |
|---|---|---|
| 眼痛、结膜炎、干眼加重、视物模糊等不良事件 | [[AE_不良事件]] | 是“发生的事件”，有起止、严重程度、转归；眼相关 AE 可填 `FOCID` |
| OCT/眼底照相/视野检查的**操作过程**（设备、是否完成、扫描参数） | [[PR_操作与程序]] | OE 记录操作产生的结果；操作本身进 PR |
| 眼科设备型号、序列号、使用设置 | DI/DU | 设备标识/器械使用单独成域 |
| 虹膜颜色等**不随研究变化的固有特征** | [[SC_受试者特征]] | 固定特征放 SC；只有“药物可能改变、需随访”时才放 OE |
| 视觉诱发电位（VEP）等视觉通路神经电生理 | [[NV_神经系统发现]] | 结果反映视神经/视觉通路，属神经系统 |
|  tear 或房水的实验室检测 | [[LB_实验室检查]] | 标本检测属实验室域 |
| 视觉相关生活质量量表 | [[QS_问卷]] | 标准化问卷放 QS |
| 眼科肿瘤的识别与测量 | [[TU_肿瘤识别]] / [[TR_肿瘤结果]] | 肿瘤追踪有专门域 |

> **零基础提示：`FOCID` 和 `OELAT` 到底有什么区别？**
> `FOCID` 是“**研究关注点**”（Focus of Study-Specific Interest），回答“这个研究特别关注哪个治疗/观察对象”，眼科研究里通常用 `OD`（右眼）、`OS`（左眼）、`OU`（双眼）。`OELAT` 是“**解剖侧别**”（Laterality），回答“这个结果来自哪一侧”，取 `RIGHT`/`LEFT`/`BILATERAL`。两者可以同时填，但语义不同：`FOCID=OD` 表示“这是右眼这个研究关注点”，`OELAT=RIGHT` 表示“测量部位在右侧”。**只填 `FOCID` 不填 `OELAT`，在非眼科研究里也许能过，但在眼科研究里会被审阅者质疑。**

---

## 2. 数据集结构

| 项目 | 内容 |
|---|---|
| 所属类别 | Findings（发现类） |
| 数据集文件 | `oe.xpt` |
| 数据集 Label | Ophthalmic Examinations |
| 结构（one record per …） | **One record per ophthalmic finding per method per location, per time point per visit per subject**（每个受试者、每次访视、每个时间点、每种方法、每个部位、每项眼科发现一行） |
| Key | `STUDYID, USUBJID, OETESTCD, OELOC, VISITNUM, OETPTREF, OETPTNUM` |
| 业务识别键 | `USUBJID + OETESTCD + OELOC + OELAT + OEMETHOD + OEDTC + OETPT`（重复测量再加 `OEREPNUM`） |
| 是否有 `--SEQ` | **有**，`OESEQ`，Num、Identifier、Req |
| 典型记录量级 | 眼科研究可达数百到数千条（每只眼、每项检查、每次访视都有一行）；一般研究几十到几百条 |
| 排序 | 通常 `USUBJID, OEDTC, VISITNUM, OETESTCD, OELAT, OESEQ` |
| 变量前缀 | `OE` |
| 数据集版本声明 | `SDTMIGVER = 3.4`、`SDTMVER = 2.0`（define 中声明） |

**一句话判断**：“这条数据是不是眼睛/视觉某项检查的结果？”是，就进 OE；是“眼睛出了什么事”进 AE，“检查怎么做/用了什么设备”进 PR/DI/DU，“眼睛长什么样且不变”可能进 SC。

结构上有五个要点：

1. **每只眼、每项检查各一行**：右眼视力和左眼视力是两行，不是“一行两个结果列”。
2. **方法参与定义一行**：同一只眼的视力用 ETDRS 和 Snellen 两种方法测，应各成一行，用 `OEMETHOD` 区分。
3. **部位要写清**：`OELOC` 可以是 `EYE`（整眼）、`RETINA`、`CORNEA`、`LENS`、`MACULA`、`OPTIC DISC` 等；不能只写“眼”。
4. **侧别是 Exp**：`OELAT` 在 OE 中是 Exp，眼科记录应尽量填；`FOCID` 是 Perm，但眼科研究常用。
5. **总体判读单独一行**：`OETESTCD=INTP`，与具体测量记录靠 `OEGRPID` 或同一访视/部位关联。

---

## 3. 变量逐个说明

按原文规范表顺序分组列出，**52 个变量全部出现，`Perm` 变量不省略**。

### 3.1 标识类（Identifier）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| STUDYID | Study Identifier | Char | Identifier | Req | 研究编号 | 全研究统一 |
| DOMAIN | Domain Abbreviation | Char | Identifier | Req | 固定值 `OE` | 本域缩写 |
| USUBJID | Unique Subject Identifier | Char | Identifier | Req | 全研究唯一 | 与 DM 一致 |
| FOCID | Focus of Study-Specific Interest | Char | Identifier | Perm | `(OEFOCUS)`：`OD` / `OS` / `OU` | 研究关注点；眼科研究推荐用 OD（右眼）、OS（左眼）、OU（双眼） |
| OESEQ | Sequence Number | Num | Identifier | Req | 正整数 | 受试者内唯一 |
| OEGRPID | Group ID | Char | Identifier | Perm | 自由文本 | 域内编组，如把同一次检查的多条记录编在一起 |
| OELNKID | Link ID | Char | Identifier | Perm | 自由文本 | 跨域关联，如把 OE 结果接到 PR 的 OCT 操作 |
| OELNKGRP | Link Group | Char | Identifier | Perm | 自由文本 | 多对一链接组 |

> `FOCID` 的 `(OEFOCUS)` 是**不可扩展** codelist，只有 `OD`/`OS`/`OU` 三个 Submission Value（分别对应 Oculus Dexter/右眼、Oculus Sinister/左眼、Oculus Uterque/双眼）。不要写 `RIGHT EYE`、`R`、`RE`。

### 3.2 主题与分组类（Topic / Synonym / Grouping Qualifier）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| OETESTCD | Short Name of Ophthalmic Test or Exam | Char | Topic | Req | `(OETESTCD)`，≤8 字符 | 检查短名，如 `NUMLCOR`、`IOP`、`LENSSTAT`、`CUPDISC`、`INTP` |
| OETEST | Name of Ophthalmic Test or Exam | Char | Synonym Qualifier | Req | `(OETEST)`，≤40 字符 | 对应全名，如 `Number of Letters Correct`、`Intraocular Pressure` |
| OETSTDTL | Ophthalmic Test or Exam Detail | Char | Variable Qualifier | Perm | `*` | 对 `OETESTCD`/`OETEST` 的进一步说明，如具体分级/条件 |
| OECAT | Category for Ophthalmic Test or Exam | Char | Grouping Qualifier | Perm | `*` | 大类，如 `VISUAL ACUITY`、`CONTRAST SENSITIVITY`、`OCULAR COMFORT` |
| OESCAT | Subcategory for Ophthalmic Test or Exam | Char | Grouping Qualifier | Perm | `*` | 对 `OECAT` 的再细分，如 `HIGH CONTRAST`/`LOW CONTRAST` |

> `OETESTCD` 与 `OETEST` 必须一一对应；`OETSTDTL` 是可选的“细节层”，不要用它替代 `OETESTCD`。

### 3.3 结果类（Result / Variable Qualifier）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| OEORRES | Result or Finding in Original Units | Char | Result Qualifier | Exp | 原始文本/数值 | 原始结果，如 `85`、`16`、`PHAKIC`、`RED SPOT VISIBLE` |
| OEORRESU | Original Units | Char | Variable Qualifier | Exp | `(UNIT)` | `OEORRES` 的原始单位，如 `mmHg`、`um`、`mm` |
| OEORNRLO | Normal Range Lower Limit-Original Units | Char | Variable Qualifier | Perm | 原始单位数值 | 原始单位下的正常范围下限 |
| OEORNRHI | Normal Range Upper Limit-Original Units | Char | Variable Qualifier | Perm | 原始单位数值 | 原始单位下的正常范围上限 |
| OESTRESC | Character Result/Finding in Std Format | Char | Result Qualifier | Exp | 标准化文本 | 由 `OEORRES` 复制/换算的标准字符结果；所有结果都要有 |
| OESTRESN | Numeric Result/Finding in Standard Units | Num | Result Qualifier | Exp | 数值 | 连续/数值结果的标准数值；定性结果留空 |
| OESTRESU | Standard Units | Char | Variable Qualifier | Exp | `(UNIT)` | `OESTRESC`/`OESTRESN` 的标准单位 |
| OESTNRLO | Normal Range Lower Limit-Standard Units | Num | Variable Qualifier | Perm | 数值 | 标准单位下的正常范围下限 |
| OESTNRHI | Normal Range Upper Limit-Standard Units | Num | Variable Qualifier | Perm | 数值 | 标准单位下的正常范围上限 |
| OESTNRC | Normal Range for Character Results | Char | Variable Qualifier | Perm | 文本 | 字符/等级结果的正常范围，如 `Negative to Trace` |
| OENRIND | Normal/Reference Range Indicator | Char | Variable Qualifier | Perm | `(NRIND)` | 是否超出正常范围，如 `NORMAL`、`ABNORMAL`、`HIGH`、`LOW` |
| OERESCAT | Result Category | Char | Variable Qualifier | Perm | 自由文本 | 结果分类，如 `POSITIVE`、`NEGATIVE`；不替代 `OENRIND` |

> OE 与其他发现域的一个显著区别：**`OEORRESU`、`OESTRESC`、`OESTRESN`、`OESTRESU` 都是 Exp**，不是 Perm。也就是说，眼科结果通常要求同时提供原始值、标准字符值、标准数值和标准单位（定性结果 `OESTRESN` 可空，但列必须存在）。

### 3.4 记录限定与评估者类（Record / Variable Qualifier）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| OESTAT | Completion Status | Char | Record Qualifier | Perm | `(ND)`：`NOT DONE` 或空 | 检查未做/未生成结果时填 `NOT DONE`；有结果时必须空 |
| OEREASND | Reason Not Done | Char | Record Qualifier | Perm | 自由文本 | 未做原因，如 `SUBJECT REFUSED`、`EQUIPMENT FAILURE` |
| OEXFN | External File Path | Char | Record Qualifier | Perm | 文件路径 | 指向外部文件，如视网膜 OCT 图像 |
| OELOC | Location Used for the Measurement | Char | Record Qualifier | Exp | `(LOC)` | 解剖部位，如 `EYE`、`RETINA`、`CORNEA`、`LENS`、`MACULA`、`OPTIC DISC` |
| OELAT | Laterality | Char | Variable Qualifier | Exp | `(LAT)` | 侧别：`RIGHT`、`LEFT`、`BILATERAL` |
| OEDIR | Directionality | Char | Variable Qualifier | Perm | `(DIR)` | 方位，如 `ANTERIOR`、`SUPERIOR`、`TEMPORAL`、`MULTIPLE` |
| OEPORTOT | Portion or Totality | Char | Variable Qualifier | Perm | `(PORTOT)` | 整体/部分，如 `ENTIRE`、`SINGLE`、`SEGMENT`、`MANY` |
| OEMETHOD | Method of Test or Examination | Char | Record Qualifier | Exp | `(METHOD)` | 检查方法，如 `ETDRS EYE CHART`、`SLIT LAMP`、`OPTICAL COHERENCE TOMOGRAPHY` |
| OELOBXFL | Last Observation Before Exposure Flag | Char | Record Qualifier | Exp | `(NY)`：`Y` 或空 | 暴露前最后一次非缺失观测 |
| OEBLFL | Baseline Flag | Char | Record Qualifier | Perm | `(NY)`：`Y` 或空 | 基线标志；为向后兼容保留，统计基线以 ADaM 为准 |
| OEDRVFL | Derived Flag | Char | Record Qualifier | Perm | `(NY)`：`Y` 或空 | 派生记录标志 |
| OEEVAL | Evaluator | Char | Record Qualifier | Perm | `(EVAL)` | 评估者角色，如 `INVESTIGATOR`、`INDEPENDENT ASSESSOR` |
| OEEVALID | Evaluator Identifier | Char | Variable Qualifier | Perm | `(MEDEVAL)` | 区分同一角色下的不同评估者 |
| OEACPTFL | Accepted Record Flag | Char | Record Qualifier | Perm | `(NY)`：`Y` 或空 | 多评估者时，标记被独立评估者“接受”的那条记录 |
| OEREPNUM | Repetition Number | Num | Record Qualifier | Perm | 整数 | 同一时间窗内重复测量的序号，如连续测 3 次眼压 |

> `OELOC` 和 `OEMETHOD` 在 OE 中都是 **Exp**，这与 NV/RE/UR 不同；眼科检查必须能说清“测的是哪个部位、用什么方法测的”。`OELAT` 也是 Exp，左右眼不能靠 `FOCID` 代替。

### 3.5 时间类（Timing）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| VISITNUM | Visit Number | Num | Timing | Exp | 数值 | 访视编号 |
| VISIT | Visit Name | Char | Timing | Perm | 方案访视名 | 如 `SCREENING`、`VISIT 1` |
| VISITDY | Planned Study Day of Visit | Num | Timing | Perm | 整数 | 计划访视日 |
| TAETORD | Planned Order of Element within Arm | Num | Timing | Perm | 整数 | 该评估所属元素的计划顺序 |
| EPOCH | Epoch | Char | Timing | Perm | `(EPOCH)` | 试验阶段 |
| OEDTC | Date/Time of Collection | Char | Timing | Exp | ISO 8601 | 检查日期时间 |
| OEDY | Study Day of Visit/Collection/Exam | Num | Timing | Exp | 整数，无 0 | 相对 `RFSTDTC` 的研究日；OE 中是 Exp |
| OETPT | Planned Time Point Name | Char | Timing | Perm | 自由文本 | 计划时间点名称，如 `UPON INSTILLATION`、`1 MINUTE POST-INSTILLATION` |
| OETPTNUM | Planned Time Point Number | Num | Timing | Perm | 数值 | 时间点排序用 |
| OEELTM | Planned Elapsed Time from Time Point Ref | Char | Timing | Perm | ISO 8601 duration | 相对参考点的计划经过时间 |
| OETPTREF | Time Point Reference | Char | Timing | Perm | 自由文本 | 时间点参考，如 `PREVIOUS DOSE` |
| OERFTDTC | Date/Time of Reference Time Point | Char | Timing | Perm | ISO 8601 | 参考点的实际日期时间 |

### 3.6 易混变量补充

- **`FOCID` vs `OELAT`**：`FOCID` 是研究关注点（`OD`/`OS`/`OU`），`OELAT` 是解剖侧别（`RIGHT`/`LEFT`/`BILATERAL`）。眼科研究两者都填；`FOCID=OU` 时 `OELAT` 可以是 `BILATERAL`，但不要用 `OELAT=OU`。
- **`OEORRES` / `OESTRESC` / `OESTRESN`**：原始视力 `20/20` 要标准化为字符结果（如 `0.0 logMAR` 或 `85 letters`），数值结果才进 `OESTRESN`。不要把 `20/20` 直接塞进数值变量。
- **`OEORRESU` vs `OESTRESU`**：原始/标准单位。眼压原始 `mmHg` 与标准 `mmHg` 相同也要两列都填；OCT 厚度原始 `um`、标准 `um` 同理。
- **`OEORNRLO`/`OEORNRHI` vs `OESTNRLO`/`OESTNRHI`**：前两个是原始单位下的范围（Char），后两个是标准单位下的范围（Num）。不要只填一半。
- **`OENRIND` vs `OERESCAT`**：`OENRIND` 表示“是否超出正常范围”（`NORMAL`/`ABNORMAL`/`HIGH`/`LOW`）；`OERESCAT` 是“结果分类”（`POSITIVE`/`NEGATIVE`）。有正常范围时优先用 `OENRIND`，不要用 `OERESCAT` 代替。
- **`OELOC` vs `OELAT` vs `OEDIR` vs `OEPORTOT`**：部位 → 侧别 → 方位 → 整体/部分。例如 `LENS` + `LEFT` + 空 + `ENTIRE`；或 `KIDNEY`（若在 OE 里不会出现）式的组合逻辑同样适用。
- **`OETESTCD` vs `OETSTDTL`**：前者决定“测什么”，后者补充“哪个细节/分级”；不要用 `OETSTDTL` 装另一个 test。
- **`OEEVAL` vs `OEEVALID` vs `OEACPTFL`**：角色 → 具体评估者 → 多评估者时哪条被接受。三者解决的是不同层次的问题。
- **`OEREPNUM` vs `OESEQ`**：`OESEQ` 是数据集内唯一序号；`OEREPNUM` 是业务上的“第几次重复测量”，同一次访视测 3 次眼压就是 1/2/3。
- **`OEXFN` vs `OELNKID`**：`OEXFN` 是外部文件路径；`OELNKID` 是跨域业务链接。OCT 图像路径放 `OEXFN`，OCT 操作关系放 `OELNKID`。

---

## 4. 关键派生规则

1. **记录何时创建**：每只眼、每项检查、每种方法、每个时间点建一行。右眼视力和左眼视力是两行；同一次检查的“原始值 + 判读”通常也是不同 `OETESTCD` 的多行（如 `CUPDISC` 与 `INTP`）。
2. **`FOCID` 映射**：眼科研究统一用 `OD`/`OS`/`OU`，来自 `(OEFOCUS)` 不可扩展 codelist；不要写 `RIGHT`/`LEFT`/`BOTH`。非眼科研究若也用 `FOCID` 标识眼，同样遵循此规则。
3. **`OELAT` 映射**：`OD`→`RIGHT`、`OS`→`LEFT`、`OU`→`BILATERAL`；`OELAT` 是 Exp，不能整列空。
4. **`OETESTCD`/`OETEST` 映射**：优先用 CDISC CT（`NUMLCOR`、`IOP`、`LENSSTAT`、`CUPDISC`、`INTP`）；自定义代码 ≤8 字符、不以数字开头、只含字母/数字/下划线，并在 define 声明。
5. **结果三件套 + 正常范围**：`OEORRES` 原样保留；`OESTRESC` 标准化；数值结果复制到 `OESTRESN`；能用正常范围的填 `OEORNRLO/HI` 与 `OESTNRLO/HI`，并据判定 `OENRIND`。
6. **单位**：眼压 `mmHg`、OCT 厚度 `um`、角膜厚度 `um`、杯盘比 `RATIO`（无量纲）；原始与标准单位分别落列，换算因子可追溯。
7. **方法**：视力用 `ETDRS EYE CHART`，眼压用 `NON-CONTACT TONOMETER`/`GOLDMANN APPLANATION TONOMETER`，眼前段用 `SLIT LAMP`，眼底用 `OPHTHALMOSCOPY`，OCT 用 `OPTICAL COHERENCE TOMOGRAPHY`；方法不同不能合并成一行。
8. **未做处理**：检查未做/受试者拒绝/设备故障时，建记录并填 `OESTAT=NOT DONE`、`OEREASND`；结果变量全空。不要因为“没测”就删掉该访视。
9. **日期与 `OEDY`**：`OEDTC` 用 ISO 8601；`OEDY = OEDTC - RFSTDTC`，无 0，日期不完整不计算。`OEDY` 在 OE 是 Exp，不能整列空（除非 `RFSTDTC` 缺失且无法计算）。
10. **基线标志**：`OELOBXFL` 按“暴露前最后一次非缺失”机械派生；`OEBLFL` 按 SAP 基线定义置 `Y`。同组一般只有一条。
11. **多评估者**：同一结果有申办方读片与独立评估者读片时，用 `OEEVAL` 区分角色、`OEEVALID` 区分具体评估者；`OEACPTFL=Y` 标记被接受的那条。不要把两个评估者的结果合成一条。
12. **重复测量**：同一时间窗内多次测眼压/多次验光，用 `OEREPNUM` 编号；不要用多个 `OESEQ` 却没有任何“第几次”的信息。
13. **与操作/设备关联**：OCT、眼底照相、视野检查的操作放 PR（可含 `SPDEVID`），设备信息放 DI/DU；OE 用 `OELNKID` ↔ `PRLNKID`，或用 RELREC 表达一对多。`OEXFN` 只放图像文件路径。
14. **形态学结果的归属**：v3.4 中 MO 已退役，视网膜厚度、角膜厚度等形态学结果统一放 OE；不要再建 [[MO_形态学]] 数据集（见第 8 节）。
15. **眼科 AE 的 `FOCID`**：眼相关 AE 也建议填 `FOCID`（`OD`/`OS`/`OU`），以便与 OE 按眼汇总；AE 的 `AELOC`/`AELAT` 与 OE 的 `OELOC`/`OELAT` 语义一致，但不要互相替代。

> 计算示例：`RFSTDTC=2024-03-01`，`OEDTC=2024-02-25` → `OEDY=-5`；`OEDTC=2024-03-01` → `OEDY=1`。

---

## 5. 与其他域的关系

- **与 [[DM_人口学]]**：`USUBJID`、`STUDYID` 一致；`OEDY`/`VISITDY` 以 `RFSTDTC` 为基准；`OELOBXFL` 以 `RFXSTDTC` 为界。
- **与 [[PR_操作与程序]]**：OCT、眼底照相、视野、裂隙灯检查的“操作”放 PR；OE 只放结果。原文示例用 `OELNKID` ↔ `PRLNKID` 并在 RELREC 中表达 PR→OE 的一对多。
- **与 DI/DU（器械标识/器械使用）**：OCT 设备、验光仪、眼压计的型号/序列号放 DI，使用设置放 DU；PR 记录 `SPDEVID`，OE 通过 PR 间接关联。OE 表本身没有 `SPDEVID`，不要硬加。
- **与 [[AE_不良事件]]**：眼相关 AE 放 AE，可填 `FOCID` 与 `AELOC`/`AELAT`；OE 记录检查结果。两者不能互相替代，必要时用 RELREC 关联。
- **与 [[NV_神经系统发现]]**：VEP、视觉通路诱发电位属于神经系统，放 NV；眼球结构/视力/眼压放 OE。视神经检查的归属要看“测的是神经电生理还是眼部结构/功能”。
- **与 [[MO_形态学]]**：v3.4 中 MO 已退役，视网膜厚度、角膜厚度、晶状体形态等归 OE；不要再两边重复提交。
- **与 [[SC_受试者特征]]**：虹膜颜色等固定特征放 SC；只有“药物可能改变、需随访”时才放 OE（原文示例明确这一点）。
- **与 [[QS_问卷]]**：视觉相关生活质量、症状问卷放 QS；只有方案把眼部舒适度作为“检查结果”收集时才放 OE（`OECAT=OCULAR COMFORT`）。
- **与 [[LB_实验室检查]]**：泪液、房水的实验室检测放 LB；OE 不放标本检测。
- **与 [[SUPP_补充限定]]（SUPPOE）**：临床显著性（`OECLSIG`）、测试条件（`TSTCND=DILATED`）、量表标准（`RESCRT`）、评估日期（`EVLDTC`）等非标信息放 SUPPOE，用 `OESEQ` 或 `OELNKID` 作为 `IDVAR`。
- **与 [[RELREC_记录关系]]**：PR↔OE 一对多、多评估者/多设备关系用 RELREC；能用 `OELNKID` 唯一对应时可不建。

---

## 6. 完整示例记录

下面演示受试者 `ABC-001-001` 在筛查期的一次眼科检查：双眼 ETDRS 视力、双眼眼压、双眼晶状体状态。`RFSTDTC=2024-03-01`，`OEDTC=2024-02-25` 对应 `OEDY=-5`。

| STUDYID | DOMAIN | USUBJID | FOCID | OESEQ | OETESTCD | OETEST | OECAT | OEORRES | OEORRESU | OESTRESC | OESTRESN | OESTRESU | OELOC | OELAT | OEMETHOD | OEEVAL | VISITNUM | VISIT | OEDTC | OEDY |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| ABC-001 | OE | ABC-001-001 | OD | 1 | NUMLCOR | Number of Letters Correct | VISUAL ACUITY | 85 | | 85 | 85 | | EYE | RIGHT | ETDRS EYE CHART | INVESTIGATOR | 1 | SCREENING | 2024-02-25 | -5 |
| ABC-001 | OE | ABC-001-001 | OS | 2 | NUMLCOR | Number of Letters Correct | VISUAL ACUITY | 82 | | 82 | 82 | | EYE | LEFT | ETDRS EYE CHART | INVESTIGATOR | 1 | SCREENING | 2024-02-25 | -5 |
| ABC-001 | OE | ABC-001-001 | OD | 3 | IOP | Intraocular Pressure | INTRAOCULAR PRESSURE | 16 | mmHg | 16 | 16 | mmHg | EYE | RIGHT | NON-CONTACT TONOMETER | INVESTIGATOR | 1 | SCREENING | 2024-02-25 | -5 |
| ABC-001 | OE | ABC-001-001 | OS | 4 | IOP | Intraocular Pressure | INTRAOCULAR PRESSURE | 15 | mmHg | 15 | 15 | mmHg | EYE | LEFT | NON-CONTACT TONOMETER | INVESTIGATOR | 1 | SCREENING | 2024-02-25 | -5 |
| ABC-001 | OE | ABC-001-001 | OD | 5 | LENSSTAT | Lens Status | LENS | PHAKIC | | PHAKIC | | | LENS | RIGHT | SLIT LAMP | INVESTIGATOR | 1 | SCREENING | 2024-02-25 | -5 |
| ABC-001 | OE | ABC-001-001 | OS | 6 | LENSSTAT | Lens Status | LENS | PSEUDOPHAKIC | | PSEUDOPHAKIC | | | LENS | LEFT | SLIT LAMP | INVESTIGATOR | 1 | SCREENING | 2024-02-25 | -5 |

**这个例子在演示什么**：

- 行 1–2：视力用 ETDRS 字母数，数值结果同时进 `OESTRESC` 与 `OESTRESN`；左右眼用 `FOCID` + `OELAT` 双重区分。
- 行 3–4：眼压数值 `16`/`15`，原始与标准单位都是 `mmHg`，两列都填。
- 行 5–6：晶状体状态是定性结果（`PHAKIC` 有晶状体、`PSEUDOPHAKIC` 人工晶体），只到 `OESTRESC`，`OESTRESN` 空。
- 所有检查都填了 `OELOC`（`EYE`/`LENS`）与 `OEMETHOD`，因为二者在 OE 中是 Exp。
- `OEEVAL=INVESTIGATOR` 表示由研究者判读；若为独立读片中心，应改为 `INDEPENDENT ASSESSOR` 并用 `OEEVALID` 区分具体评估者。
- 若左眼视力实际未测，应保留一行、`OESTAT=NOT DONE`、`OEREASND=SUBJECT REFUSED`，而不是直接删行。

---

## 7. 常见错误与 Pinnacle 21 常报问题

1. **`FOCID` 用了非标准值**：`RIGHT`、`LEFT`、`RE`、`LE`、`BOTH`；`(OEFOCUS)` 只接受 `OD`/`OS`/`OU`。
2. **`OELAT` 整列为空**：眼科记录无法区分左右眼；`OELAT` 是 Exp。
3. **`OELOC` 只写 `EYE` 且从不细化**：结果无法解释到具体结构；至少应区分 `EYE`/`RETINA`/`CORNEA`/`LENS` 等。
4. **`OEMETHOD` 为空**：视力、眼压、裂隙灯的方法不同，结果不可比；`OEMETHOD` 是 Exp。
5. **定性结果塞进 `OESTRESN`**：`PHAKIC`、`ABSENT`、`NORMAL` 进入数值变量。
6. **`OESTRESC` 为空**：只填了 `OEORRES`，忘了标准化字符结果；`OESTRESC` 是 Exp。
7. **`OESTAT=NOT DONE` 但有结果**：状态与结果矛盾；或未做却没有 `OEREASND`。
8. **`OESEQ` 重复**：同一受试者内两条记录同序号。
9. **`OEDY` 出现 0 或日期不完整硬算**：`OEDTC=RFSTDTC` 应为 1。
10. **`OEDTC` 非 ISO 8601**：如 `2024/02/25`；部分日期被强行补全。
11. **`USUBJID` 在 DM 中找不到**：常见于筛败者漏交或测试数据。
12. **`OETESTCD` 超过 8 字符/含非法字符**：如 `INTRAOCULAR_PRESSURE`。
13. **`OETESTCD` 与 `OETEST` 不匹配**：代码与全名一一对应关系被破坏。
14. **多评估者结果混在一起**：申办方读片与独立读片没有用 `OEEVAL`/`OEEVALID` 区分，也没有 `OEACPTFL`。
15. **`OEXFN` 填了业务编号**：`OEXFN` 是外部文件路径，不是检查号；检查号应放 `OELNKID`/`OEREFID`（若项目扩展）。
16. **`OELNKID` 与 PR 断链**：OE 的 `OELNKID` 在 PR 中找不到对应 `PRLNKID`，RELREC 关系不成立。
17. **把眼睛结构检查放进 NV 或把 VEP 放进 OE**：前者应 OE，后者应 NV。
18. **固定虹膜颜色既放 SC 又放 OE**：重复提交，审阅者无法判断哪个是分析用的。

---

## 8. v3.4 与 v3.3 差异（对照）

**v3.4 基线**：OE 在 SDTMIG v3.4（对应 SDTM v2.0）中仍是系统特异性 Findings 域，数据集 `oe.xpt`，结构为 one record per ophthalmic finding per method per location, per time point per visit per subject，Key 为 `STUDYID, USUBJID, OETESTCD, OELOC, VISITNUM, OETPTREF, OETPTNUM`，共 **52 个变量**；`OELOC`、`OELAT`、`OEMETHOD` 仍为 Exp。

| 变化 | v3.3 | v3.4 | 影响 |
|---|---|---|---|
| 变量集 | 52 个 | 52 个（延续） | v3.4 延续 3.3 的变量集 |
| 结构/Key | one record per ophthalmic finding per method per location, per time point per visit per subject | 同左 | 无结构变化 |
| 形态学承接 | MO 可承载视网膜/角膜等形态学结果 | MO 退役，眼科形态学结果归 OE | v3.4 中 OE 承接更多形态学结果，复用 `OETESTCD`/`OELOC` |
| CT/版本 | `SDTMIGVER = 3.3`、`SDTMVER = 1.7` | `SDTMIGVER = 3.4`、`SDTMVER = 2.0` | define 版本声明与 CT 包需同步升级 |

**从 3.3 升级到 3.4 的动作**：更新 define 版本声明为 3.4/2.0；复核 `(OETESTCD)`/`(OETEST)`、`(LOC)`、`(LAT)`、`(METHOD)` 等 CT 版本；把原 MO 的眼部形态学结果按 `OETESTCD` + `OELOC` 迁入 OE；设备信息继续通过 PR/DI/DU 关联，不硬加 `SPDEVID`。

---

## 相关笔记

- [[00_SDTM教程总索引]]
- [[03_域的分类与数据集结构]]
- [[04_变量角色与Core属性]]
- [[05_变量命名与派生规则]]
- [[06_日期时间与ISO8601]]
- [[07_受控术语与编码]]
- [[10_版本差异_v3.3与v3.4]]
- [[DM_人口学]]
- [[PR_操作与程序]]
- [[AE_不良事件]]
- [[NV_神经系统发现]]
- [[MO_形态学]]
- [[SC_受试者特征]]
- [[QS_问卷]]
- [[LB_实验室检查]]
- [[SUPP_补充限定]]
- [[RELREC_记录关系]]
- [[09_DefineXML与Pinnacle21]]
