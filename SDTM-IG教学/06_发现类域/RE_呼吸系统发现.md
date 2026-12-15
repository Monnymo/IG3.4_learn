---
title: RE 呼吸系统发现（Respiratory System Findings）
tags:
  - SDTM
  - SDTMIG34
  - 发现类
  - RE
category: 发现类域
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
related:
  - "[[00_SDTM教程总索引]]"
  - "[[DM_人口学]]"
  - "[[PR_操作与程序]]"
  - "[[VS_生命体征]]"
  - "[[LB_实验室检查]]"
  - "[[MO_形态学]]"
  - "[[SUPP_补充限定]]"
  - "[[RELREC_记录关系]]"
created: 2026-12-06
---

# RE 呼吸系统发现（Respiratory System Findings）

> 一句话：RE 装的是**呼吸系统的检查/测量结果**——肺功能（FEV1、FVC、PEF）、支气管激发、弥散功能、呼吸肌力等；一个“检查项目 × 时间点”一行。呼吸频率、血氧饱和度不在这里，它们在 VS。
>
> 读者定位：零基础。读完能看懂 RE 的 spec、知道 47 个标准变量各装什么、能区分“预测值”和“正常范围”、能判断肺功能数据该进 RE、VS、LB 还是 PR。
>
> 版本：SDTMIG v3.4（对应 SDTM v2.0）；与 v3.3 的差异见第 8 节。

分类：发现类域 ｜ 总索引：[[00_SDTM教程总索引]] ｜ 相关：[[DM_人口学]]、[[PR_操作与程序]]、[[VS_生命体征]]、[[LB_实验室检查]]、[[MO_形态学]]、[[SUPP_补充限定]]、[[RELREC_记录关系]]

---

## 1. 用途与适用场景

RE 属于 **Findings（发现类）**，原文定义是：承载与呼吸系统相关的**生理与形态学发现**，包括鼻、咽、喉、气管、支气管和肺等参与呼吸的器官。

**典型进 RE 的内容**：

- **肺量计检查（spirometry）**：FEV1（一秒用力呼气量）、FVC（用力肺活量）、FEV1/FVC 比值、PEF（呼气峰流速）；
- **预计值百分比**：`FEV1PP`（Percent Predicted FEV1）、`FVCPP`；
- **支气管舒张试验**：给药前后 FEV1 变化、可逆性；
- **弥散功能**：DLCO；
- **肺容积**：TLC、RV；
- **呼吸肌力**：MIP、MEP；
- **气道阻力、呼出一氧化氮（FeNO）**；
- **呼吸系统影像的形态学测量**（v3.4 中 MO 已退役，这类结果归 RE，见第 8 节）；
- 呼吸系统检查的总体判读（正常/异常）。

**典型不进 RE 的内容**：

| 数据 | 应去的域 | 原因 |
|---|---|---|
| 呼吸频率（RR）、血氧饱和度（SpO2）、体温 | [[VS_生命体征]] | 生命体征是常规随访测量，不是呼吸功能检查 |
| 动脉血气（PaO2、PaCO2、pH） | [[LB_实验室检查]] | 血液标本检测属实验室域 |
| 痰液微生物培养、药敏 | [[MB_微生物学样本]] / [[MS_微生物药敏]] | 微生物学专门域 |
| 哮喘急性发作、慢阻肺加重、呼吸困难 | [[AE_不良事件]] | 是“发生的事件”，有起止、严重程度、转归 |
| 哮喘/慢阻肺既往史 | [[MH_病史]] | 既往病史 |
| 肺功能检查的**操作过程**（设备准备、是否完成、用力次数） | [[PR_操作与程序]] | RE 只放结果；操作进 PR |
| 肺功能仪型号、序列号、定标设置 | DI/DU | 设备信息单独成域 |
| 咳嗽、咳痰症状问卷（CAT、mMRC） | [[QS_问卷]] | 标准化问卷 |
| 肺部肿瘤病灶识别/测量 | [[TU_肿瘤识别]] / [[TR_肿瘤结果]] | 肿瘤追踪专门域 |

> **零基础提示：为什么血氧饱和度不在 RE？**
> 因为 SDTM 按“**谁测的、怎么测的、测的是什么类别**”分域，而不是按“哪个器官”分域。SpO2 是生命体征（VS）里的常规项目，呼吸频率也是 VS；而 RE 专用于**呼吸功能的诊断性检查**（肺量计、弥散、激发试验等）。同样是“肺”的数据，来源和用途不同，域就不同。判断时先问：“这是常规生命体征，还是一项呼吸功能检查？”

---

## 2. 数据集结构

| 项目 | 内容 |
|---|---|
| 所属类别 | Findings（发现类） |
| 数据集文件 | `re.xpt` |
| 数据集 Label | Respiratory System Findings |
| 结构（one record per …） | **One record per finding or result per time point per visit per subject**（每个受试者、每次访视、每个时间点、每项发现/结果一行） |
| Key | `STUDYID, USUBJID, RETESTCD, VISITNUM, RETPTREF, RETPTNUM` |
| 业务识别键 | `USUBJID + RETESTCD + REDTC + RETPT + REREPNUM`（有部位时再加 `RELOC`/`RELAT`） |
| 是否有 `--SEQ` | **有**，`RESEQ`，Num、Identifier、Req；可为小数、不必从 1 开始 |
| 典型记录量级 | 肺功能研究几十到几百条；每次访视每个 test 一行，多次用力时更多 |
| 排序 | 通常 `USUBJID, REDTC, VISITNUM, RETESTCD, REREPNUM, RESEQ` |
| 变量前缀 | `RE` |
| 数据集版本声明 | `SDTMIGVER = 3.4`、`SDTMVER = 2.0`（define 中声明） |

**一句话判断**：“这条数据是不是呼吸系统某项**功能/诊断检查**的结果？”是，就进 RE；是常规生命体征进 VS，是血液/痰液检测进 LB/MB，是“发作了什么”进 AE，是“怎么做检查”进 PR。

结构上有四个要点：

1. **一项检查一个结果**：FEV1、FVC、PEF 是三个 `RETESTCD`，三行；预计值百分比也是独立 test（`FEV1PP`），不是 FEV1 的附加列。
2. **预测值不是正常范围**：肺功能常与“预计值（predicted value）”比较，用 `REORREF`/`RESTREFN` 承载，不要硬塞进 `REORNRLO/HI`（RE 表本身也没有这两个变量）。
3. **多次用力**：同一 test 多次尝试时，用 `REREPNUM` 区分；只交“最佳结果”时也要在 SUPPRE 里说明哪条是最佳。
4. **设备很重要**：`SPDEVID` 是 Perm，但肺功能研究几乎都应填，用于区分肺量计与峰流速仪。

---

## 3. 变量逐个说明

按原文规范表顺序分组列出，**47 个变量全部出现，`Perm` 变量不省略**。

### 3.1 标识类（Identifier）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| STUDYID | Study Identifier | Char | Identifier | Req | 研究编号 | 全研究统一 |
| DOMAIN | Domain Abbreviation | Char | Identifier | Req | 固定值 `RE` | 本域缩写 |
| USUBJID | Unique Subject Identifier | Char | Identifier | Req | 全研究唯一 | 与 DM 一致 |
| SPDEVID | Sponsor Device Identifier | Char | Identifier | Perm | 申办方设备编号 | 肺功能仪/峰流速仪的标识，指向 DI/DU；原文示例用它区分不同设备 |
| RESEQ | Sequence Number | Num | Identifier | Req | 数值（可小数） | 受试者内唯一，不必从 1 开始 |
| REGRPID | Group ID | Char | Identifier | Perm | 自由文本 | 域内编组，如把同一次肺功能的多个 test 编在一起 |
| REREFID | Reference ID | Char | Identifier | Perm | 自由文本 | 内部/外部操作编号 |
| RESPID | Sponsor-Defined Identifier | Char | Identifier | Perm | 自由文本 | CRF 行号/系统行标识 |
| RELNKID | Link ID | Char | Identifier | Perm | 自由文本 | 跨域关联，如把结果接到 PR 的肺功能操作 |
| RELNKGRP | Link Group | Char | Identifier | Perm | 自由文本 | 多对一链接组 |

> `SPDEVID` 在 RE 的规范表里是显式列出的（NV/OE/UR 表没有），因为肺功能高度依赖设备。设备型号/序列号放 DI，使用设置放 DU，`SPDEVID` 是连接键。

### 3.2 主题与分组类（Topic / Synonym / Grouping Qualifier）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| RETESTCD | Short Name of Respiratory Test | Char | Topic | Req | `(RETESTCD)`，≤8 字符 | 检查短名，如 `FEV1`、`FVC`、`PEF`、`FEV1PP`、`FVCPP` |
| RETEST | Name of Respiratory Test | Char | Synonym Qualifier | Req | `(RETEST)`，≤40 字符 | 对应全名，如 `Forced Expiratory Volume in 1 Second` |
| RECAT | Category for Respiratory Test | Char | Grouping Qualifier | Perm | 自由文本 | 大类，如 `SPIROMETRY`、`LUNG VOLUMES`、`DIFFUSION` |
| RESCAT | Subcategory for Respiratory Test | Char | Grouping Qualifier | Perm | 自由文本 | 对 `RECAT` 的再细分 |

> `RETESTCD`/`RETEST` 必须成对；百分比预计值建议用独立代码（`FEV1PP`/`FVCPP`），不要用 `RETESTCD=FEV1` + `RETSTDTL`（RE 没有 `RETSTDTL` 变量）来表达。

### 3.3 结果与参考值类（Result / Variable Qualifier）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| REPOS | Position of Subject During Observation | Char | Record Qualifier | Perm | `(POSITION)` | 检查时体位，如 `SITTING`、`STANDING`、`SUPINE`；肺功能常为坐位 |
| REORRES | Result or Finding in Original Units | Char | Result Qualifier | Exp | 原始文本/数值 | 原始结果，如 `2.73`、`81` |
| REORRESU | Original Units | Char | Variable Qualifier | Perm | `(UNIT)` | `REORRES` 的原始单位，如 `L`、`%`、`L/s` |
| REORREF | Reference Result in Original Units | Char | Variable Qualifier | Perm | 原始单位数值 | 连续测量的参考值（肺功能常为预计值 predicted value） |
| RESTRESC | Character Result/Finding in Std Format | Char | Result Qualifier | Exp | 标准化文本 | 由 `REORRES` 复制/换算的标准字符结果 |
| RESTRESN | Numeric Result/Finding in Standard Units | Num | Result Qualifier | Perm | 数值 | 标准数值结果 |
| RESTRESU | Standard Units | Char | Variable Qualifier | Perm | `(UNIT)` | `RESTRESC`/`RESTRESN` 的标准单位 |
| RESTREFC | Character Reference Result | Char | Variable Qualifier | Perm | 标准化文本 | 由 `REORREF` 复制/换算的字符参考值 |
| RESTREFN | Numeric Reference Result in Std Units | Num | Variable Qualifier | Perm | 数值 | 标准单位下的参考值（预计值） |

> 肺功能的核心是“**实测值 vs 预计值**”：`REORRES` 是实测，`REORREF` 是预计值；`RESTRESN`/`RESTREFN` 是标准化后的数值。百分比预计值（`FEV1PP`）是设备直接输出的**独立结果**，不是用 `REORRES/REORREF` 算出来的（原文示例明确）。

### 3.4 记录限定与评估者类（Record / Variable Qualifier）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| RESTAT | Completion Status | Char | Record Qualifier | Perm | `(ND)`：`NOT DONE` 或空 | 检查未做/未测量时填 `NOT DONE`；有结果时必须空 |
| REREASND | Reason Not Done | Char | Record Qualifier | Perm | 自由文本 | 未做原因，如 `BROKEN EQUIPMENT`、`SUBJECT REFUSED` |
| RELOC | Location Used for the Measurement | Char | Record Qualifier | Perm | `(LOC)` | 解剖部位，如 `LUNG`、`BRONCHUS` |
| RELAT | Laterality | Char | Variable Qualifier | Perm | `(LAT)` | 侧别，如 `RIGHT`、`LEFT`、`BILATERAL` |
| REDIR | Directionality | Char | Variable Qualifier | Perm | `(DIR)` | 方位，如 `ANTERIOR`、`LOWER`、`PROXIMAL` |
| REMETHOD | Method of Test or Examination | Char | Record Qualifier | Perm | `(METHOD)` | 检查方法，如 `SPIROMETRY`、`PLETHYSMOGRAPHY` |
| RELOBXFL | Last Observation Before Exposure Flag | Char | Record Qualifier | Exp | `(NY)`：`Y` 或空 | 暴露前最后一次非缺失观测 |
| REBLFL | Baseline Flag | Char | Record Qualifier | Perm | `(NY)`：`Y` 或空 | 基线标志；为向后兼容保留，统计基线以 ADaM 为准 |
| REDRVFL | Derived Flag | Char | Record Qualifier | Perm | `(NY)`：`Y` 或空 | 派生记录标志；派生时 `REORRES` 可空，`RESTRESC`/`RESTRESN` 放派生值 |
| REEVAL | Evaluator | Char | Record Qualifier | Perm | `(EVAL)` | 评估者角色，如 `INVESTIGATOR`、`TECHNICIAN` |
| REEVALID | Evaluator Identifier | Char | Variable Qualifier | Perm | `(MEDEVAL)` | 区分同一角色下的不同评估者 |
| REREPNUM | Repetition Number | Num | Record Qualifier | Perm | 整数 | 同一时间窗内重复测量的序号，如第 1/2/3 次用力 |

> `RELOBXFL` 是 Exp，`REBLFL`/`REDRVFL` 是 Perm；三者用途不同。`REREPNUM` 是业务重复序号，不是 `RESEQ` 的替代。

### 3.5 时间类（Timing）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| VISITNUM | Visit Number | Num | Timing | Exp | 数值 | 访视编号 |
| VISIT | Visit Name | Char | Timing | Perm | 方案访视名 | 如 `VISIT 2` |
| VISITDY | Planned Study Day of Visit | Num | Timing | Perm | 整数 | 计划访视日 |
| TAETORD | Planned Order of Element within Arm | Num | Timing | Perm | 整数 | 该评估所属元素的计划顺序 |
| EPOCH | Epoch | Char | Timing | Perm | `(EPOCH)` | 试验阶段 |
| REDTC | Date/Time of Collection | Char | Timing | Exp | ISO 8601 | 检查日期时间 |
| REDY | Study Day of Visit/Collection/Exam | Num | Timing | Perm | 整数，无 0 | 相对 `RFSTDTC` 的研究日 |
| RETPT | Planned Time Point Name | Char | Timing | Perm | 自由文本 | 计划时间点名称，如 `Start`、`5 minutes post` |
| RETPTNUM | Planned Time Point Number | Num | Timing | Perm | 数值 | 时间点排序用 |
| REELTM | Planned Elapsed Time from Time Point Ref | Char | Timing | Perm | ISO 8601 duration | 相对参考点的计划经过时间，如 `-PT15M`、`PT8H` |
| RETPTREF | Time Point Reference | Char | Timing | Perm | 自由文本 | 时间点参考，如 `PREVIOUS DOSE` |
| RERFTDTC | Date/Time of Reference Time Point | Char | Timing | Perm | ISO 8601 | 参考点的实际日期时间 |

### 3.6 易混变量补充

- **`REORRES` / `RESTRESC` / `RESTRESN`**：原始值 → 标准字符 → 标准数值。原文示例中原始与标准单位相同，所以 `RESTRESC`/`RESTRESN`/`RESTRESU` 省略展示，但实际数据集仍应填。
- **`REORREF` / `RESTREFC` / `RESTREFN`**：参考值（预计值）三件套；只为连续测量填，定性结果不填。肺功能的预计值不是“正常范围上下限”。
- **`REORRESU` vs `RESTRESU`**：原始/标准单位；单位相同也要分别填，不能只填一列。
- **`REPOS`**：体位影响肺功能，坐位/站位要记录；它不是 `RELOC`（部位）。
- **`RELOC` vs `RELAT` vs `REDIR`**：部位 → 侧别 → 方位；肺功能通常是 `LUNG` + `BILATERAL`，单侧支气管检查才用 `LEFT`/`RIGHT`。
- **`RESTAT` vs `REREASND`**：状态与原因配套；有结果时 `RESTAT` 必须空。
- **`RELOBXFL` vs `REBLFL` vs `REDRVFL`**：暴露前最后一条 / 方案基线 / 派生记录；三者可同时为空，但语义不同。
- **`REREPNUM` vs `RESEQ`**：前者是“第几次用力”，后者是数据集唯一序号；不要用 `REREPNUM` 代替 `RESEQ`，也不要用 `RESEQ` 表达“第几次”。
- **`SPDEVID` vs `REGRPID`**：前者是设备，后者是记录组；同一次检查的多条记录用 `REGRPID` 编组，设备用 `SPDEVID`。
- **`RETESTCD` 与 `RECAT`**：`RETESTCD` 是具体 test（FEV1），`RECAT` 是检查大类（SPIROMETRY）；不要用 `RECAT` 代替 test。

---

## 4. 关键派生规则

1. **记录何时创建**：每完成一项呼吸检查、每个时间点建一行。一次肺功能测了 FEV1、FVC、PEF 和两个百分比，就是 5 行；多次用力时按 `REREPNUM` 增加行。
2. **`RETESTCD`/`RETEST` 映射**：优先用 CDISC CT（`FEV1`、`FVC`、`PEF`、`FEV1PP`、`FVCPP`）；自定义代码 ≤8 字符、不以数字开头、只含字母/数字/下划线，并在 define 声明。
3. **实测与预计值**：`REORRES` 放实测，`REORREF` 放预计值；`RESTRESN`/`RESTREFN` 放标准化数值。预计值不是正常范围，不要用 `REORNRLO/HI`（RE 表也没有这两个变量）。
4. **百分比预计值**：`FEV1PP`/`FVCPP` 是设备输出或独立计算的**独立 test**，`REORREF` 为空；不要用 FEV1 的 `REORRES/REORREF` 现场算一个百分比塞进同一行。
5. **结果三件套**：`REORRES` 原样保留；`RESTRESC` 标准化；数值结果复制到 `RESTRESN`。定性结果（如 `NORMAL`/`ABNORMAL`）只到 `RESTRESC`。
6. **单位**：容量 `L`、流量 `L/s`、百分比 `%`、弥散 `mL/min/mmHg`；原始与标准单位分别落列，换算因子可追溯。
7. **方法**：`REMETHOD` 记录 `SPIROMETRY`、`PLETHYSMOGRAPHY`、`DLCO` 等；方法不同、结果不可比时不能合并。
8. **未做处理**：检查未做/设备故障/受试者拒绝时，建记录并填 `RESTAT=NOT DONE`、`REREASND`；结果变量全空。
9. **日期与 `REDY`**：`REDTC` 用 ISO 8601；`REDY = REDTC - RFSTDTC`，无 0，日期不完整不计算。
10. **基线标志**：`RELOBXFL` 按“暴露前最后一次非缺失”机械派生；`REBLFL` 按 SAP 基线定义置 `Y`。
11. **多次用力的处理**：若收集所有尝试，用 `REREPNUM` 编号；若只交最佳结果，保留最佳那条，并在 SUPPRE 用 `BRESFL=Y` 说明；不达标的结果可用 `IRESFL=Y` + 原因（原文示例）。
12. **派生记录**：由多次测量算出的平均值、最佳值等，`REDRVFL=Y`；`REORRES` 可为空，`RESTRESN` 放派生值。
13. **设备关联**：`SPDEVID` 指向 DI（设备类型/型号）；DU 记录使用设置（如参考方程 `SPIREFEQ`）。同一设备跨受试者使用时，DU 的 `USUBJID` 可空。
14. **与操作关联**：若收集了 PR（肺功能操作过程），用 `RELNKID` ↔ `PRLNKID` 或 RELREC 关联；没收集操作时只交 RE 即可。
15. **形态学结果的归属**：v3.4 中 MO 已退役，肺部影像的形态学测量统一放 RE；不要再建 [[MO_形态学]] 数据集（见第 8 节）。

> 计算示例：`RFSTDTC=2024-03-01`，`REDTC=2024-03-15` → `REDY=15`；`REDTC=2024-04-02` → `REDY=33`。

---

## 5. 与其他域的关系

- **与 [[DM_人口学]]**：`USUBJID`、`STUDYID` 一致；`REDY`/`VISITDY` 以 `RFSTDTC` 为基准；`RELOBXFL` 以 `RFXSTDTC` 为界。
- **与 [[VS_生命体征]]**：呼吸频率、SpO2、体温、血压放 VS；肺功能检查结果放 RE。两者都测“呼吸”，但数据来源和用途不同。
- **与 [[LB_实验室检查]]**：动脉血气、血常规、痰液常规放 LB；RE 不放标本检测。
- **与 [[PR_操作与程序]]**：肺功能检查的操作过程（设备准备、体位、是否完成）放 PR；RE 放结果。两者用 `RELNKID` ↔ `PRLNKID` 或 RELREC 关联。
- **与 DI/DU（器械标识/器械使用）**：肺量计、峰流速仪、弥散仪的型号/序列号放 DI，使用设置放 DU；RE 用 `SPDEVID` 关联。原文示例用 DU 的 `SPIREFEQ` 记录参考方程。
- **与 [[MO_形态学]]**：v3.4 中 MO 已退役，肺部形态学（如肺体积、气道壁厚度）归 RE；不要再两边重复提交。
- **与 [[AE_不良事件]]**：哮喘发作、慢阻肺加重、呼吸困难放 AE；RE 记录肺功能结果。两者可并存，必要时用 RELREC 关联。
- **与 [[MH_病史]]**：哮喘、慢阻肺、吸烟史等既往史放 MH；RE 放本次检查结果。
- **与 [[QS_问卷]]**：CAT、mMRC、圣乔治呼吸问卷放 QS；只有方案把某项呼吸检查作为“结果”收集时才放 RE。
- **与 [[MB_微生物学样本]] / [[MS_微生物药敏]]**：痰培养、药敏放 MB/MS；RE 不放微生物结果。
- **与 [[SUPP_补充限定]]（SUPPRE）**：最佳结果标志（`BRESFL`）、不达标标志与原因（`IRESFL`、`IRREA1`/`IRREA2`）、参考方程等非标信息放 SUPPRE，用 `RESEQ` 作为 `IDVAR`。
- **与 [[RELREC_记录关系]]**：RE 与 PR/DU 的关联、多次测量与设备的关系用 RELREC；能用 `RELNKID` 唯一对应时可不建。

---

## 6. 完整示例记录

下面演示受试者 `ABC-001-001` 在 `VISIT 2` 的肺功能：FEV1、FVC、FEV1 占预计值百分比、FVC 占预计值百分比，以及 `VISIT 4` 的 PEF。`RFSTDTC=2024-03-01`，故 `REDTC=2024-03-15` → `REDY=15`，`REDTC=2024-04-02` → `REDY=33`。

| STUDYID | DOMAIN | USUBJID | SPDEVID | RESEQ | RETESTCD | RETEST | REORRES | REORRESU | REORREF | RESTRESC | RESTRESN | RESTRESU | VISITNUM | VISIT | REDTC | REDY |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| ABC-001 | RE | ABC-001-001 | SPI-001 | 1 | FEV1 | Forced Expiratory Volume in 1 Second | 2.73 | L | 3.37 | 2.73 | 2.73 | L | 2 | VISIT 2 | 2024-03-15 | 15 |
| ABC-001 | RE | ABC-001-001 | SPI-001 | 2 | FVC | Forced Vital Capacity | 3.91 | L | 3.86 | 3.91 | 3.91 | L | 2 | VISIT 2 | 2024-03-15 | 15 |
| ABC-001 | RE | ABC-001-001 | SPI-001 | 3 | FEV1PP | Percent Predicted FEV1 | 81 | % | | 81 | 81 | % | 2 | VISIT 2 | 2024-03-15 | 15 |
| ABC-001 | RE | ABC-001-001 | SPI-001 | 4 | FVCPP | Percent Predicted Forced Vital Capacity | 101.3 | % | | 101.3 | 101.3 | % | 2 | VISIT 2 | 2024-03-15 | 15 |
| ABC-001 | RE | ABC-001-001 | PFM-002 | 5 | PEF | Peak Expiratory Flow | 6.11 | L/s | 7.33 | 6.11 | 6.11 | L/s | 4 | VISIT 4 | 2024-04-02 | 33 |

**这个例子在演示什么**：

- 行 1–2：FEV1 与 FVC 的实测值（`REORRES`）和预计值（`REORREF`）同时给出；`RESTRESN` 是标准化数值。
- 行 3–4：`FEV1PP`/`FVCPP` 是**独立的百分比预计值 test**，`REORREF` 为空（没有“预计值的预计值”），这是原文强调的做法。
- 行 5：PEF 用另一台峰流速仪（`SPDEVID=PFM-002`），设备不同不能合并到肺量计记录里；`REORREF` 仍可填预计值。
- 所有行都填了 `SPDEVID`，因为肺功能结果高度依赖设备；设备详情在 DI/DU。
- 若同一 test 做了 3 次用力，应保留 3 行并用 `REREPNUM=1/2/3`；只交最佳结果时用 SUPPRE 的 `BRESFL=Y` 说明。

---

## 7. 常见错误与 Pinnacle 21 常报问题

1. **把 SpO2/呼吸频率放进 RE**：这些是 VS 项目，P21 会提示“变量/域不匹配”或审阅者无法汇总生命体征。
2. **`RETESTCD` 超过 8 字符或含非法字符**：如 `PERCENT_PRED_FEV1`；应使用 `FEV1PP`。
3. **`RETESTCD` 与 `RETEST` 不匹配**：同一代码对应不同全名，或全名为空。
4. **`RESEQ` 重复或为空**：同一受试者内序号不唯一；Req 变量缺失。
5. **`USUBJID` 在 DM 中找不到**：筛败者漏交或测试数据。
6. **`RESTRESC` 为空**：只填了 `REORRES`，忘了标准化字符结果；`RESTRESC` 是 Exp。
7. **把预计值当正常范围**：把预计值填进 `REORNRLO/HI`（RE 没有这两个变量），或把“预计值百分比”当正常范围判读。
8. **百分比预计值重复计算**：`FEV1PP` 行又填 `REORREF`，或同一结果既做独立 test 又做派生列。
9. **`RESTAT=NOT DONE` 但有结果**：状态与结果矛盾；或未做却没有 `REREASND`。
10. **`REDY` 出现 0 或日期不完整硬算**：`REDTC=RFSTDTC` 应为 1。
11. **`REDTC` 非 ISO 8601**：如 `2024/03/15`；部分日期被强行补全。
12. **`REREPNUM` 缺失**：多次用力结果无法区分是第几次，分析时可能把全部尝试当独立观测。
13. **`SPDEVID` 与 DI 对不上**：RE 里的设备号在 DI 中找不到，设备溯源断链。
14. **不同设备的 PEF 与 FEV1 混在同一 `SPDEVID` 下**：设备类型不同、参考方程不同，结果不可比。
15. **`RELOBXFL` 与 `REBLFL` 混用**：把“暴露前最后一次”当成“方案基线”，或反过来。
16. **把 AE（哮喘发作）当 RE 结果**：事件应有起止、严重程度、转归，应进 AE。
17. **`RELNKID` 与 PR 断链**：RE 的链接 ID 在 PR 中找不到对应 `PRLNKID`。

---

## 8. v3.4 与 v3.3 差异（对照）

**v3.4 基线**：RE 在 SDTMIG v3.4（对应 SDTM v2.0）中仍是系统特异性 Findings 域，数据集 `re.xpt`，结构为 one record per finding or result per time point per visit per subject，Key 为 `STUDYID, USUBJID, RETESTCD, VISITNUM, RETPTREF, RETPTNUM`，共 **47 个变量**；`SPDEVID` 仍为 Perm，肺功能预计值仍用 `REORREF`/`RESTREFN` 表达。

| 变化 | v3.3 | v3.4 | 影响 |
|---|---|---|---|
| 变量集 | 47 个 | 47 个（延续） | v3.4 延续 3.3 的变量集 |
| 结构/Key | one record per finding or result per time point per visit per subject | 同左 | 无结构变化 |
| 形态学承接 | MO 可承载肺部形态学结果 | MO 退役，呼吸形态学结果归 RE | v3.4 中 RE 承接更多形态学结果，复用现有 `RETESTCD` |
| CT/版本 | `SDTMIGVER = 3.3`、`SDTMVER = 1.7` | `SDTMIGVER = 3.4`、`SDTMVER = 2.0` | define 版本声明与 CT 包需同步升级 |

**从 3.3 升级到 3.4 的动作**：更新 define 版本声明为 3.4/2.0；复核 `(RETESTCD)`/`(RETEST)`、`(METHOD)` 等 CT 版本；把原 MO 的呼吸形态学结果按 `RETESTCD` 迁入 RE；`REORNRLO`/`REORNRHI` 仍不加入，预计值继续用 `REORREF`/`RESTREFN`。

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
- [[VS_生命体征]]
- [[LB_实验室检查]]
- [[MB_微生物学样本]]
- [[MS_微生物药敏]]
- [[MO_形态学]]
- [[AE_不良事件]]
- [[MH_病史]]
- [[QS_问卷]]
- [[SUPP_补充限定]]
- [[RELREC_记录关系]]
- [[09_DefineXML与Pinnacle21]]
