---
title: NV 神经系统发现（Nervous System Findings）
tags:
  - SDTM
  - SDTMIG34
  - 发现类
  - NV
category: 发现类域
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
related:
  - "[[00_SDTM教程总索引]]"
  - "[[DM_人口学]]"
  - "[[PR_操作与程序]]"
  - "[[AE_不良事件]]"
  - "[[MH_病史]]"
  - "[[MO_形态学]]"
  - "[[SUPP_补充限定]]"
  - "[[RELREC_记录关系]]"
created: 2026-12-06
---

# NV 神经系统发现（Nervous System Findings）

> 一句话：NV 装的是**神经系统“查出来的结果”**——神经传导速度、诱发电位潜伏期、脑电图/肌电图判读、脑部影像的定量测量等；一个“检查项目 × 部位 × 时间点”一行，不是症状、不是病史、也不是检查操作本身。
>
> 读者定位：零基础。读完能看懂 NV 的 spec、知道 42 个标准变量各装什么、能判断一条神经数据该进 NV 还是 AE/MH/PR，并能独立写出一份可提交的 NV 数据集。
>
> 版本：SDTMIG v3.4（对应 SDTM v2.0）；与 v3.3 的差异见第 8 节。

分类：发现类域 ｜ 总索引：[[00_SDTM教程总索引]] ｜ 相关：[[DM_人口学]]、[[PR_操作与程序]]、[[AE_不良事件]]、[[MH_病史]]、[[MO_形态学]]、[[SUPP_补充限定]]、[[RELREC_记录关系]]

---

## 1. 用途与适用场景

NV 属于 **Findings（发现类）**。原文定义是：承载与神经系统相关的**生理与形态学发现**，包括脑、脊髓、脑神经与脊神经、自主神经节和神经丛。注意两个关键词：

1. **发现（finding）**：是检查/测量/判读得到的结果，不是“受试者主诉”或“诊断事件”。
2. **神经系统**：解剖上属于神经系统的部位。眼科检查里的视神经诱发电位虽然从眼睛刺激，但结果反映的是视觉通路，通常仍放 NV；眼球结构本身（角膜、晶体、视网膜）则放 OE。

**典型进 NV 的内容**：

- 神经传导检查（nerve conduction study）：运动/感觉神经传导速度、波幅、潜伏期；
- 诱发电位：视觉诱发电位（VEP）的 N75/P100/N145 潜伏期与波幅、脑干听觉诱发电位（BAEP）、体感诱发电位（SSEP）；
- 脑电图（EEG）、肌电图（EMG）的判读结果与定量指标；
- 神经查体的量化结果（如反射分级、肌力分级，若方案把它作为“检查结果”收集）；
- 脑部 PET/PET-CT 的定量结果，如标准摄取值比（SUVR）、各脑区代谢值；
- 神经影像的形态学测量（v3.4 中 MO 已退役，这类结果归 NV，见第 8 节）。

**典型不进 NV 的内容**：

| 数据 | 应去的域 | 原因 |
|---|---|---|
| 头痛、癫痫发作、周围神经病变加重 | [[AE_不良事件]] | 是“发生的事件”，有起止、严重程度、转归 |
| 既往卒中、帕金森病史、偏头痛史 | [[MH_病史]] | 是“既往病史”，不是本次检查结果 |
| EEG/PET/肌电图检查的**操作过程**（预约、准备、扫描参数、是否完成） | [[PR_操作与程序]] | NV 只记录操作产生的结果 |
| 脑脊液常规、生化、病原学 | [[LB_实验室检查]] | 标本检测属于实验室域 |
| 认知量表、抑郁量表、神经功能评分 | [[QS_问卷]] | 标准化量表/问卷的作答结果 |
| 心电图、心率变异性 | [[EG_心电图检查]] | 心脏电活动，不是神经系统 |
| 神经相关器械本身 | DI/DU（器械标识/器械使用） | 设备信息单独成域 |
| 眼睛结构（角膜、晶体、视网膜）检查 | [[OE_眼科检查]] | 器官属于眼，不属于神经 |

> **零基础提示：发现类域的“三件套”是什么？**
> 任何 Findings 域都围绕三件事：**测什么**（`--TESTCD`/`--TEST`）、**测出什么**（`--ORRES`/`--STRESC`/`--STRESN`）、**在哪测/怎么测/什么时候测**（`--LOC`、`--METHOD`、`--DTC` 等）。NV 只是把前缀换成 `NV`，骨架与 LB、VS、EG 完全一样。先学会这一套，再看任何发现类域都不会迷路。

---

## 2. 数据集结构

| 项目 | 内容 |
|---|---|
| 所属类别 | Findings（发现类） |
| 数据集文件 | `nv.xpt` |
| 数据集 Label | Nervous System Findings |
| 结构（one record per …） | **One record per finding per location per time point per visit per subject**（每个受试者、每次访视、每个时间点、每个部位、每项发现一行） |
| Key | `STUDYID, USUBJID, NVTESTCD, NVLOC, VISITNUM, NVTPTREF, NVTPTNUM` |
| 业务识别键 | `USUBJID + NVTESTCD + NVLOC + NVLAT + NVDTC + NVTPT`（有重复测量时再加 `NVDIR`、`NVLNKID` 等） |
| 是否有 `--SEQ` | **有**，`NVSEQ`，Num、Identifier、Req |
| 典型记录量级 | 普通研究几十到几百条；VEP/神经传导研究可上千条（每只眼、每个成分、每个时间点一行） |
| 排序 | 通常 `USUBJID, NVDTC, VISITNUM, NVTESTCD, NVLOC, NVLAT, NVSEQ` |
| 变量前缀 | `NV` |
| 数据集版本声明 | `SDTMIGVER = 3.4`、`SDTMVER = 2.0`（define 中声明） |

**一句话判断**：“这条数据是不是某项神经系统检查/测量的结果？”是，就进 NV；如果是“受试者发生了什么”进 AE，“以前得过什么”进 MH，“检查怎么做”进 PR。

结构上有四个要点：

1. **一项检查一个结果列**：同一只眼睛的 N75、P100、N145 是三个 `NVTESTCD`，就是三行，不是三列。
2. **部位与侧别必须能区分**：`NVLOC` 写“哪里”（`BRAIN`、`EYE`、`PRECUNEUS`），`NVLAT` 写“哪一侧”（`RIGHT`/`LEFT`/`BILATERAL`）。成对结构缺 `NVLAT`，两条记录就无法解释。
3. **总体判读是单独一行**：例如“右眼 VEP 总体异常”用 `NVTESTCD=INTP` 单独一行，再用 `NVGRPID` 把各成分与总体判读编到一组。
4. **`NVSEQ` 只保证受试者内唯一**，不要求从 1 连续；但同一受试者内不能重复。

---

## 3. 变量逐个说明

按原文规范表顺序分组列出，**42 个变量全部出现，`Perm` 变量不省略**。

### 3.1 标识类（Identifier）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| STUDYID | Study Identifier | Char | Identifier | Req | 研究编号 | 全研究统一，所有域必须一致 |
| DOMAIN | Domain Abbreviation | Char | Identifier | Req | 固定值 `NV` | 本域缩写，每行都填 `NV` |
| USUBJID | Unique Subject Identifier | Char | Identifier | Req | 全研究唯一 | 必须与 DM 的 `USUBJID` 完全一致 |
| FOCID | Focus of Study-Specific Interest | Char | Identifier | Perm | 自由文本，需有语义 | 研究特定关注点，如注射部位、`OD`/`OS`；v3.4 的 NV 表未绑定 CT，值要能自解释 |
| NVSEQ | Sequence Number | Num | Identifier | Req | 正整数 | 受试者内唯一；常按 1..n 编排 |
| NVGRPID | Group ID | Char | Identifier | Perm | 自由文本/编号 | 把同一次检查的多条记录（各成分 + 总体判读）编成一组 |
| NVREFID | Reference ID | Char | Identifier | Perm | 自由文本 | 内部或外部操作/影像编号，如 PET 检查号 |
| NVSPID | Sponsor-Defined Identifier | Char | Identifier | Perm | 自由文本 | 申办方自定义编号，如 CRF 行号 |
| NVLNKID | Link ID | Char | Identifier | Perm | 自由文本 | 把本结果与产生它的操作（PR）、示踪剂（AG）关联起来 |
| NVLNKGRP | Link Group | Char | Identifier | Perm | 自由文本 | 跨域关联的“链接组”，通常是多对一 |

> `NVGRPID` 是**域内**编组（同一次 VEP 的 5 条记录）；`NVLNKID`/`NVLNKGRP` 是**跨域**关联（NV 结果 ↔ PR 操作 ↔ AG 给药）。两者不要混用。

### 3.2 主题与分组类（Topic / Synonym / Grouping Qualifier）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| NVTESTCD | Short Name of Nervous System Test | Char | Topic | Req | `(NVTESTCD)`，≤8 字符 | 检查短名，如 `SUVR`、`N75LAT`、`P100LAT`、`N145LAT`、`INTP`；不能以数字开头，只能字母/数字/下划线 |
| NVTEST | Name of Nervous System Test | Char | Synonym Qualifier | Req | `(NVTEST)`，≤40 字符 | 对应全名，如 `Standard Uptake Value Ratio`、`P100 Latency` |
| NVCAT | Category for Nervous System Test | Char | Grouping Qualifier | Perm | 自由文本 | 大类，如 `VISUAL EVOKED POTENTIAL`；用于跨受试者汇总 |
| NVSCAT | Subcategory for Nervous System Test | Char | Grouping Qualifier | Perm | 自由文本 | 对 `NVCAT` 的再细分 |

> `NVTESTCD` 与 `NVTEST` 必须成对、一一对应。CDISC CT 里已有大量神经检查代码；项目自定义代码要满足长度/字符规则，并在 define 中声明。

### 3.3 结果类（Result Qualifier / Variable Qualifier）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| NVORRES | Result or Finding in Original Units | Char | Result Qualifier | Exp | 原始文本/数值 | 原始结果，按收集到的样子保存，如 `79.8`、`ABNORMAL` |
| NVORRESU | Original Units | Char | Variable Qualifier | Perm | `(UNIT)` | `NVORRES` 的原始单位，如 `msec`、`uV`、`RATIO` |
| NVSTRESC | Character Result/Finding in Std Format | Char | Result Qualifier | Exp | 标准化文本 | 由 `NVORRES` 复制或换算得到的标准字符结果；所有结果都要有 |
| NVSTRESN | Numeric Result/Finding in Standard Units | Num | Result Qualifier | Perm | 数值 | 连续/数值结果的标准数值，从 `NVSTRESC` 复制；定性结果留空 |
| NVSTRESU | Standard Units | Char | Variable Qualifier | Perm | `(UNIT)` | `NVSTRESC`/`NVSTRESN` 的标准单位 |

> 结果三件套的关系：`NVORRES`（原始）→ `NVSTRESC`（标准字符）→ `NVSTRESN`（标准数值）。定性结果（`NORMAL`/`ABNORMAL`）只走到 `NVSTRESC`，`NVSTRESN` 必须空；数值结果三者都要有（若原始单位已等于标准单位）。

### 3.4 记录限定与评估者类（Record / Variable Qualifier）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| NVSTAT | Completion Status | Char | Record Qualifier | Perm | `(ND)`：`NOT DONE` 或空 | 检查未做/未测量时填 `NOT DONE`；有结果时必须为空 |
| NVREASND | Reason Not Done | Char | Record Qualifier | Perm | 自由文本 | 未做原因，如 `BROKEN EQUIPMENT`、`SUBJECT REFUSED`；与 `NVSTAT=NOT DONE` 配套 |
| NVLOC | Location Used for the Measurement | Char | Record Qualifier | Perm | `(LOC)` | 解剖部位，如 `BRAIN`、`EYE`、`PRECUNEUS`、`CINGULATE CORTEX` |
| NVLAT | Laterality | Char | Variable Qualifier | Perm | `(LAT)` | 侧别，如 `RIGHT`、`LEFT`、`BILATERAL` |
| NVDIR | Directionality | Char | Variable Qualifier | Perm | `(DIR)` | 方向/方位，如 `ANTERIOR`、`LOWER`、`PROXIMAL`、`POSTERIOR` |
| NVMETHOD | Method of Test or Examination | Char | Record Qualifier | Perm | `(METHOD)` | 检查方法，如 `EEG`、`PET/CT SCAN`、`FDGPET` |
| NVLOBXFL | Last Observation Before Exposure Flag | Char | Record Qualifier | Perm | `(NY)`：`Y` 或空 | 暴露（`RFXSTDTC`）前最后一次非缺失观测的标志 |
| NVBLFL | Baseline Flag | Char | Record Qualifier | Perm | `(NY)`：`Y` 或空 | 基线标志；为向后兼容保留，统计基线以 ADaM 为准 |
| NVDRVFL | Derived Flag | Char | Record Qualifier | Perm | `(NY)`：`Y` 或空 | 派生记录标志，如由其他记录计算出的平均值 |
| NVEVAL | Evaluator | Char | Record Qualifier | Perm | `(EVAL)` | 评估者角色，如 `INVESTIGATOR`、`INDEPENDENT ASSESSOR`、`RADIOLOGIST`；仅用于主观判读 |
| NVEVALID | Evaluator Identifier | Char | Variable Qualifier | Perm | `(MEDEVAL)` | 区分同一角色下的不同评估者，如 `RADIOLOGIST 1` |

> `NVSTAT` 与 `NVORRES` 是互斥的：填了 `NOT DONE` 就不能有结果；有结果就不能填 `NOT DONE`。`NVBLFL` 只表示“被选为基线”，不表示“正常”。

### 3.5 时间类（Timing）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| VISITNUM | Visit Number | Num | Timing | Exp | 数值 | 访视编号，用于排序；方案访视必须有 |
| VISIT | Visit Name | Char | Timing | Perm | 方案访视名 | 如 `SCREENING`、`VISIT 1` |
| VISITDY | Planned Study Day of Visit | Num | Timing | Perm | 整数 | 计划访视日，以 DM 的 `RFSTDTC` 为基准 |
| TAETORD | Planned Order of Element within Arm | Num | Timing | Perm | 整数 | 该评估所属元素在臂内的计划顺序 |
| EPOCH | Epoch | Char | Timing | Perm | `(EPOCH)` | 观察所属试验阶段，如 `SCREENING`、`TREATMENT` |
| NVDTC | Date/Time of Collection | Char | Timing | Exp | ISO 8601 | 检查/测量日期时间；部分日期按 ISO 8601 保留精度 |
| NVDY | Study Day of Visit/Collection/Exam | Num | Timing | Perm | 整数，无 0 | 相对 `RFSTDTC` 的研究日 |
| NVTPT | Planned Time Point Name | Char | Timing | Perm | 自由文本 | 计划时间点名称，如 `Start`、`5 min post` |
| NVTPTNUM | Planned Time Point Number | Num | Timing | Perm | 数值 | `NVTPT` 的数值版本，用于排序 |
| NVELTM | Planned Elapsed Time from Time Point Ref | Char | Timing | Perm | ISO 8601 duration | 相对参考点的计划经过时间，如 `-PT15M`、`PT8H` |
| NVTPTREF | Time Point Reference | Char | Timing | Perm | 自由文本 | 时间点参考，如 `PREVIOUS DOSE`、`PREVIOUS MEAL` |
| NVRFTDTC | Date/Time of Reference Time Point | Char | Timing | Perm | ISO 8601 | `NVTPTREF` 所指参考点的实际日期时间 |

### 3.6 易混变量补充

- **`NVTESTCD` vs `NVTEST`**：前者是“代码”，≤8 字符、给程序用；后者是“全名”，≤40 字符、给人看。二者必须一一对应，不能一个研究里同一代码对应两个不同全名。
- **`NVORRES` / `NVSTRESC` / `NVSTRESN`**：原始值不一定能直接算，标准化后才可分析。比如原始 `79.8 msec`，标准单位仍是 `msec`，则 `NVSTRESC=79.8`、`NVSTRESN=79.8`；若原始是 `0.0798 sec`，标准单位 `msec`，则 `NVSTRESN=79.8`。
- **`NVORRESU` vs `NVSTRESU`**：前者是收集时的单位，后者是标准化后的单位；两者可以相同，但不能混填。
- **`NVLOC` vs `NVLAT` vs `NVDIR`**：`NVLOC` 是“哪个解剖部位”，`NVLAT` 是“左/右/双侧”，`NVDIR` 是“前/后/上/下/近端”等方位。三者可以同时有值，例如 `BRAIN` + `LEFT` + `POSTERIOR`。
- **`NVSTAT` vs `NVREASND`**：`NVSTAT=NOT DONE` 是状态，`NVREASND` 是原因；没有 `NOT DONE` 就不应填原因。
- **`NVLOBXFL` vs `NVBLFL`**：前者按“暴露前最后一次非缺失”机械派生，后者按方案/SAP 的基线定义选；两者可能指向同一条，也可能不同。
- **`NVEVAL` vs `NVEVALID`**：前者是角色（放射科医生），后者是具体哪位（放射科医生 1/2）。多评估者研究必须能区分。
- **`FOCID` vs `NVLAT`**：`FOCID` 是“研究关注点”（如 `OD` 右眼），`NVLAT` 是解剖侧别（`RIGHT`）。眼科类研究常两者都填，但语义不同。
- **`NVGRPID` vs `NVLNKID`**：前者域内编组，后者跨域链接。
- **`SPDEVID` 不在本表**：v3.4 的 NV 规范表没有 `SPDEVID`，但原文示例在 PET 记录中使用了它，并说明设备信息按器械域提交。若项目需要用设备标识，可作为额外 Identifier 加入并在 define 声明；不要以为表里没有就不能用。
- **`NVORNRLO`/`NVORNRHI`/`NVNRIND` 不在本表**：原文 VEP 示例用了这三个变量（正常范围下限/上限/判读），它们属于 Findings 通用限定变量，可按需增加；v3.4 的 NV 核心变量表本身只列到 `NVRFTDTC`。

---

## 4. 关键派生规则

1. **记录何时创建**：每完成一项神经检查/测量，就为“每个部位、每个时间点、每次访视”建一行。一次 VEP 测了右眼 4 个成分 + 1 个总体判读，就是 5 行；左眼再来 5 行。不能把多个成分塞进一条记录的多个结果列。
2. **`NVTESTCD`/`NVTEST` 映射**：优先用 CDISC CT 中的标准代码（如 `SUVR`、`N75LAT`、`P100LAT`、`INTP`）；没有合适代码时自定义，但必须 ≤8 字符、不以数字开头、只含字母/数字/下划线，并在 define 中声明 codelist。
3. **结果三件套**：`NVORRES` 原样保留；`NVSTRESC` 做格式/单位标准化；数值结果再复制到 `NVSTRESN`。定性结果只到 `NVSTRESC`，不要硬转成数字。
4. **单位换算**：`NVORRESU` 与 `NVSTRESU` 分别记录原始/标准单位；换算因子要在 define 或 SDRG 中可追溯。`NVSTRESN` 必须与 `NVSTRESU` 配套，不能出现“数值是 msec、单位写 sec”。
5. **部位与侧别**：`NVLOC` 尽量填到能解释结果的粒度（`EYE`、`BRAIN`、`PRECUNEUS`）；成对器官/眼睛必须用 `NVLAT`。同一 `NVTESTCD` + `NVLOC` + `NVDTC` 出现多条时，`NVLAT`/`NVDIR`/`NVTPT` 就是区分键。
6. **检查方法**：`NVMETHOD` 记录“怎么测的”，如 VEP 必须是 `EEG`（原文明确），PET 用 `PET/CT SCAN` 或 `FDGPET`。方法不同、结果含义可能不同，不能省略。
7. **未做处理**：检查未做、设备故障、受试者拒绝时，仍建一条记录，`NVSTAT=NOT DONE`、`NVREASND` 填原因，所有结果变量为空。不要因为“没结果”就不建记录。
8. **日期与 `NVDY`**：`NVDTC` 用 ISO 8601；`NVDY = NVDTC - RFSTDTC`，给药前为负、给药后为正、**没有 0**（`NVDTC=RFSTDTC` 时为 1）。`NVDTC` 或 `RFSTDTC` 不完整时不计算 `NVDY`。
9. **`NVLOBXFL`**：按 `USUBJID + NVTESTCD + NVLOC + NVLAT` 分组，取 `NVDTC < RFXSTDTC` 的最后一条非缺失记录置 `Y`，其余空。
10. **`NVBLFL`**：按 SAP 的基线定义（常为首次给药前最后一次）置 `Y`；同组一般只有一条。它不表示“结果正常”。
11. **总体判读**：各成分（N75/P100/N145/波幅）与总体判读（`INTP`）用同一个 `NVGRPID` 编组；总体判读单独一行，`NVORRES` 填 `NORMAL`/`ABNORMAL`，`NVSTRESN` 空。
12. **与操作/设备关联**：同时收集了 PR（EEG、PET 操作）或 AG（示踪剂）时，用 `NVLNKID` 关联（示例中 `NVLNKID` 对应 `PRLNKID`/`AGLNKID`）；设备用 `SPDEVID` 指向 DI/DU。若没收集操作，只交 NV 即可，不必硬造 PR。
13. **形态学结果的归属**：v3.4 中 MO 已退役，脑部影像的“大小/体积/厚度”等形态学结果统一放 NV；不要再建 [[MO_形态学]] 数据集或把同类结果拆到别处（见第 8 节）。
14. **派生记录**：由其他记录计算出的均值、比值、总体判读等，`NVDRVFL=Y`；此时 `NVORRES` 可为空，`NVSTRESC`/`NVSTRESN` 放派生值。

> 计算示例：`RFSTDTC=2024-03-01`，`NVDTC=2024-02-25` → `NVDY=-5`；`NVDTC=2024-03-01` → `NVDY=1`；`NVDTC=2024-03-10` → `NVDY=10`。

---

## 5. 与其他域的关系

- **与 [[DM_人口学]]**：`USUBJID`、`STUDYID` 必须一致；`NVDY`/`VISITDY` 以 DM 的 `RFSTDTC` 为基准；`NVLOBXFL` 以 `RFXSTDTC` 为界。DM 缺 `RFSTDTC` 时，NV 的研究日只能为空。
- **与 [[AE_不良事件]]**：AE 记录“发生了神经不良事件”（如癫痫、周围神经病变），NV 记录“神经检查测到了什么”。同一受试者可以既有 AE 又有 NV，但**不能把 AE 的术语直接复制成 NV 的 test 结果**；若两者确有因果/时间关联，用 [[RELREC_记录关系]] 关联。
- **与 [[MH_病史]]**：MH 记录“以前得过/一直有”的神经疾病（既往卒中、偏头痛史）；NV 记录本次访视的检查发现。既往病史不是本次结果，不要混入 NV。
- **与 [[PR_操作与程序]]**：EEG、EMG、PET/CT 的“操作过程”（是否完成、扫描参数、示踪剂注射）放 PR；NV 只放结果。两者用 `NVLNKID` ↔ `PRLNKID` 或 RELREC 关联。
- **与 AG（操作剂）**：PET 示踪剂的给药记录放 AG，用 `AGLNKID` 与 `NVLNKID` 关联；`AGLNKID` 用来判断“测的是哪种示踪剂的摄取”。
- **与 DI/DU（器械标识/器械使用）**：PET 扫描仪、EEG 设备的型号/序列号放 DI，使用中的设置放 DU；NV 通过 `SPDEVID` 关联。设备参数不是 NV 的结果变量。
- **与 [[LB_实验室检查]]**：脑脊液、血清神经标志物（如 NfL）属于实验室检测，放 LB；NV 只放神经功能/影像检查结果。
- **与 [[EG_心电图检查]]**：EEG 与 ECG 只差一个字母，但 EEG 是脑电（NV），ECG 是心电（EG）。不要因为都是“电”就放错域。
- **与 [[QS_问卷]]**：MMSE、MoCA、抑郁量表等标准化量表放 QS；只有方案明确把某个神经查体项作为“检查结果”收集时才放 NV。
- **与 [[MO_形态学]]**：v3.4 中 MO 已退役，脑部形态学测量归入 NV 等身体系统域；不要再两边重复提交。
- **与 [[SC_受试者特征]]**：受试者固有的、不随访视变化的特征（如眼色）放 SC；NV 放随访视重复的检查结果。
- **与 [[SUPP_补充限定]]（SUPPNV）**：NV 没有标准变量承载的细节（如参考脑区、扫描序列、判读标准版本）放 SUPPNV，用 `NVSEQ` 作为 `IDVAR`/`IDVARVAL`。
- **与 [[RELREC_记录关系]]**：NV 与 PR/AG/DU 的多对多、多对一关系（原文示例）用 RELREC；能用 `NVLNKID` 唯一对应时可不建。

---

## 6. 完整示例记录

下面演示受试者 `ABC-001-001` 在筛查期做的一次**视觉诱发电位（VEP）**：右眼 3 个成分 + 总体判读，左眼 1 个成分 + 总体判读。`RFSTDTC=2024-03-01`，故 `NVDTC=2024-02-25` 对应 `NVDY=-5`。

| STUDYID | DOMAIN | USUBJID | FOCID | NVSEQ | NVGRPID | NVTESTCD | NVTEST | NVCAT | NVORRES | NVORRESU | NVSTRESC | NVSTRESN | NVSTRESU | NVLOC | NVLAT | NVMETHOD | VISITNUM | VISIT | NVDTC | NVDY |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| ABC-001 | NV | ABC-001-001 | OD | 1 | 1 | N75LAT | N75 Latency | VISUAL EVOKED POTENTIAL | 79.8 | msec | 79.8 | 79.8 | msec | EYE | RIGHT | EEG | 1 | SCREENING | 2024-02-25 | -5 |
| ABC-001 | NV | ABC-001-001 | OD | 2 | 1 | P100LAT | P100 Latency | VISUAL EVOKED POTENTIAL | 129 | msec | 129 | 129 | msec | EYE | RIGHT | EEG | 1 | SCREENING | 2024-02-25 | -5 |
| ABC-001 | NV | ABC-001-001 | OD | 3 | 1 | P100AMP | P100 Amplitude | VISUAL EVOKED POTENTIAL | 5.02 | uV | 5.02 | 5.02 | uV | EYE | RIGHT | EEG | 1 | SCREENING | 2024-02-25 | -5 |
| ABC-001 | NV | ABC-001-001 | OS | 4 | 2 | P100LAT | P100 Latency | VISUAL EVOKED POTENTIAL | 126 | msec | 126 | 126 | msec | EYE | LEFT | EEG | 1 | SCREENING | 2024-02-25 | -5 |
| ABC-001 | NV | ABC-001-001 | OS | 5 | 2 | INTP | Interpretation | VISUAL EVOKED POTENTIAL | ABNORMAL | | ABNORMAL | | | EYE | LEFT | EEG | 1 | SCREENING | 2024-02-25 | -5 |

**这个例子在演示什么**：

- 行 1–3：右眼的 N75 潜伏期、P100 潜伏期、P100 波幅，都是数值结果，`NVSTRESN` 有值，单位 `msec`/`uV`。
- 行 4：左眼 P100 潜伏期，用 `NVLAT=LEFT`、`FOCID=OS` 区分侧别。
- 行 5：总体判读 `INTP`，结果是定性 `ABNORMAL`，`NVSTRESN` 与单位列都空；这是正确做法。
- `NVGRPID=1` 把右眼 3 个成分编组，`NVGRPID=2` 把左眼成分与总体判读编组；如需表达“右眼总体异常”，应在组 1 再加一条 `INTP` 记录。
- `NVMETHOD=EEG` 是 VEP 的固定方法；`NVCAT=VISUAL EVOKED POTENTIAL` 让审阅者能按检查大类汇总。
- 同一受试者、同一访视、同一时间的多条记录靠 `NVSEQ` 唯一标识。

---

## 7. 常见错误与 Pinnacle 21 常报问题

1. **`NVSEQ` 重复或为空**：同一 `USUBJID` 内出现两个相同 `NVSEQ`；或 Req 变量整列为空。P21 常见提示大意是“sequence number 不唯一/缺失”。
2. **`USUBJID` 在 DM 中找不到**：NV 用了 DM 没有的受试者号（常见于测试数据、筛败者漏交）。P21 常见提示大意是“USUBJID 不在 DM 中”。
3. **`NVTESTCD` 超过 8 字符或含非法字符**：如 `P100_LATENCY`（下划线可以，但过长）、`1TEST`（数字开头）。P21 会按变量长度/格式规则提示。
4. **`NVTESTCD` 与 `NVTEST` 不匹配**：同一代码在不同记录对应不同全名，或代码有值全名为空。
5. **定性结果塞进 `NVSTRESN`**：`NORMAL`、`ABNORMAL` 进入数值变量，导致类型错误；应只放 `NVSTRESC`。
6. **`NVSTAT=NOT DONE` 但有结果**：状态与结果矛盾；或未做却没有 `NVREASND`。
7. **有结果但 `NVSTRESC` 为空**：只填了 `NVORRES`，忘了标准化结果；`NVSTRESC` 是 Exp，不能空。
8. **成对结构缺 `NVLAT`**：左/右眼、左/右脑区出现两条同 `NVTESTCD`/同 `NVLOC` 的记录却无法区分。
9. **`NVDY` 出现 0 或算错**：`NVDTC=RFSTDTC` 时应为 1；日期不完整时硬算导致错误。
10. **`NVDTC` 非 ISO 8601**：如 `2024/02/25`、`25-FEB-2024`；部分日期被强行补全（如只知道 2024-02 却写成 2024-02-01）。
11. **`NVMETHOD` 缺失或与方法不符**：VEP 没写 `EEG`，或把 `EEG` 写成 `ECG`。
12. **把 AE/MH 数据放进 NV**：把“头痛”“既往卒中”当作 `NVTESTCD` 的结果；应分别进 AE/MH。
13. **`NVGRPID` 编组错误**：同一次检查的各成分用了不同 `NVGRPID`，或不同检查共用一个组号。
14. **派生记录未标 `NVDRVFL=Y`**：审阅者无法区分实测与计算值。
15. **`NVLNKID` 与 PR 的关联键不一致**：NV 的 `NVLNKID` 在 PR 中找不到对应 `PRLNKID`，RELREC 断链。
16. **`FOCID` 值无语义**：填 `1`、`2` 之类，审阅者无法知道代表哪只眼/哪个部位。

---

## 8. v3.4 与 v3.3 差异（对照）

**v3.4 基线**：NV 在 SDTMIG v3.4（对应 SDTM v2.0）中仍是系统特异性 Findings 域，数据集 `nv.xpt`，结构为 one record per finding per location per time point per visit per subject，Key 为 `STUDYID, USUBJID, NVTESTCD, NVLOC, VISITNUM, NVTPTREF, NVTPTNUM`，共 **42 个变量**；`NVORRES`/`NVSTRESC` 为 Exp，`NVLOBXFL` 为 Perm，`NVSEQ` 为 Req。

| 变化 | v3.3 | v3.4 | 影响 |
|---|---|---|---|
| 变量集 | 42 个 | 42 个（延续） | v3.4 延续 3.3 的变量集 |
| 结构/Key | one record per finding per location per time point per visit per subject | 同左 | 无结构变化 |
| 形态学承接 | MO 与身体系统域并存 | MO 退役，神经形态学结果归 NV | v3.4 中 NV 承接更多形态学结果，按 `NVTESTCD` + `NVLOC` 映射 |
| CT/版本 | `SDTMIGVER = 3.3`、`SDTMVER = 1.7` | `SDTMIGVER = 3.4`、`SDTMVER = 2.0` | define 版本声明与 CT 包需同步升级 |

**从 3.3 升级到 3.4 的动作**：把 define 版本声明改为 3.4/2.0；复核 `(NVTESTCD)`/`(NVTEST)`、`(LOC)`、`(METHOD)` 等 CT 版本；将原 MO 的神经形态学结果按 `NVTESTCD` + `NVLOC` 迁入 NV，不再提交 MO；需要设备标识时仍按额外 Identifier 在 define 中声明 `SPDEVID`，不要据 3.3 表误删。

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
- [[MH_病史]]
- [[LB_实验室检查]]
- [[EG_心电图检查]]
- [[QS_问卷]]
- [[OE_眼科检查]]
- [[MO_形态学]]
- [[SC_受试者特征]]
- [[SUPP_补充限定]]
- [[RELREC_记录关系]]
- [[09_DefineXML与Pinnacle21]]
