---
title: UR 泌尿系统发现（Urinary System Findings）
tags:
  - SDTM
  - SDTMIG34
  - 发现类
  - UR
category: 发现类域
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
related:
  - "[[00_SDTM教程总索引]]"
  - "[[DM_人口学]]"
  - "[[PR_操作与程序]]"
  - "[[LB_实验室检查]]"
  - "[[MO_形态学]]"
  - "[[RE_呼吸系统发现]]"
  - "[[SUPP_补充限定]]"
  - "[[RELREC_记录关系]]"
created: 2026-12-06
---

# UR 泌尿系统发现（Urinary System Findings）

> 一句话：这个域装的是**泌尿系统“查出来的结构和功能结果”**——肾脏大小/体积、肾动脉/肾静脉数量、肾血流、结石、肾积水、膀胱残余尿等；一个“检查项目 × 部位 × 访视”一行。
>
> 读者定位：零基础。读完能看懂本域的 spec、知道 43 个标准变量各装什么、能判断泌尿数据该进本域、LB、PR 还是 AE，并能处理左右肾与单位换算。
>
> 版本：SDTMIG v3.4（域版本 3.4）；与 v3.3 的差异见第 8 节。

> **命名说明**
> 该 Findings 域的官方缩写是 **UR**：数据集 `ur.xpt`、`DOMAIN=UR`、变量前缀 `UR--`（`URTESTCD`/`URTEST`/`URCAT`/`URSCAT`/`URORRES`/`URSTRESC`/`URLOC`/`URMETHOD` 等）。
> 提交数据时一律使用 UR；`UITESTCD` 之类不是 v3.4 的合法变量名。

分类：发现类域 ｜ 总索引：[[00_SDTM教程总索引]] ｜ 相关：[[DM_人口学]]、[[PR_操作与程序]]、[[LB_实验室检查]]、[[MO_形态学]]、[[RE_呼吸系统发现]]、[[SUPP_补充限定]]、[[RELREC_记录关系]]

---

## 1. 用途与适用场景

本域（官方 UR）属于 **Findings（发现类）**，原文定义是：承载与**泌尿道**相关的生理与形态学发现，包括参与尿液生成与排泄的器官——肾、输尿管、膀胱、尿道。

**典型进本域的内容**：

- **肾脏形态测量**：长、宽、厚、体积（`LENGTH`、`WIDTH`、`VOLUME`）；
- **肾血管**：肾动脉数量、肾静脉数量（`COUNT`）；
- **肾脏异常标志**：血肿（`HEMAIND`）、手术损伤（`SGDMGIND`）、结石、积水；
- **肾血流（renal blood flow）**：如对氨基马尿酸清除率（PAH clearance）测得的 `RBLDFLW`；
- **膀胱**：残余尿量、膀胱容量；
- **尿动力学/尿流率**：最大尿流率、排尿量（若方案作为检查结果收集）；
- **泌尿系统影像的形态学测量**（v3.4 中 [[MO_形态学]] 已退役，此类结果归本域，见第 8 节）；
- 泌尿系统检查的总体判读。

**典型不进本域的内容**：

| 数据 | 应去的域 | 原因 |
|---|---|---|
| 尿常规、尿蛋白、尿糖、尿沉渣 | [[LB_实验室检查]] | 尿液/血液标本检测属实验室域 |
| 血肌酐、eGFR、尿素氮 | [[LB_实验室检查]] | 血液生化指标 |
| 尿培养、尿路感染病原学 | [[MB_微生物学样本]] | 微生物学专门域 |
| 肾结石绞痛、尿路感染、血尿加重 | [[AE_不良事件]] | 是“发生的事件”，有起止、严重程度、转归 |
| 肾结石/慢性肾病既往史 | [[MH_病史]] | 既往病史 |
| CT/超声/膀胱镜/导尿的**操作过程** | [[PR_操作与程序]] | 本域只放结果，操作进 PR |
| 超声/CT/尿流计等设备信息 | DI/DU | 设备标识/器械使用 |
| 肾脏肿瘤病灶的识别与测量 | [[TU_肿瘤识别]] / [[TR_肿瘤结果]] | 肿瘤追踪专门域 |
| 前列腺症状评分（IPSS）、膀胱过度活动问卷 | [[QS_问卷]] | 标准化问卷 |
| 血压、体重等常规测量 | [[VS_生命体征]] | 生命体征 |

> **零基础提示：为什么“尿常规”不在泌尿系统域？**
> 因为 SDTM 分域看的是“**数据是什么类型、怎么产生的**”，不是“属于哪个器官”。尿常规是**标本检测**，和血常规、血生化一样走 LB；而本域（UR）装的是**影像/功能检查**得到的结构和生理结果，比如“左肾长 126 mm”“左肾有 2 条肾动脉”。同样是“肾/尿”的数据，尿液检测进 LB，影像测量进 UR。

---

## 2. 数据集结构

| 项目 | 内容 |
|---|---|
| 所属类别 | Findings（发现类） |
| 数据集文件 | `ur.xpt` |
| 数据集 Label | Urinary System Findings |
| 结构（one record per …） | **One record per finding per location per visit per subject**（v3.4 结构定义：每个受试者、每次访视、每个部位、每项发现一行） |
| Key 变量 | `STUDYID, USUBJID, URTESTCD, URLOC, VISITNUM, URTPTREF, URTPTNUM`（v3.4 结构定义）；`URSEQ` 为保证记录唯一的技术序号 |
| 业务识别键 | `USUBJID + URTESTCD + URLOC + URLAT + URDIR + URDTC`（重复测量再加 `URTPT`，并配合结构 Key 中的 `URTPTREF`/`URTPTNUM`） |
| 是否有 `--SEQ` | **有**，`URSEQ`，Num、Identifier、Req；可为小数、不必从 1 开始 |
| 典型记录量级 | 影像/肾血流研究几十到几百条；一般研究几条到几十条 |
| 排序 | 通常 `USUBJID, URDTC, VISITNUM, URTESTCD, URLOC, URLAT, URSEQ` |
| 变量前缀 | `UR`（不是 `UI`） |
| 域版本 | Version 3.4 |

**一句话判断**：“这条数据是不是泌尿系统某项**检查/测量**的结果？”是，就进本域；是尿液/血液标本检测进 LB，是“发作了什么”进 AE，是“检查怎么做/用了什么设备”进 PR/DI/DU。

结构上有五个要点：

1. **一项测量一行**：肾长、肾宽、肾体积是三个 `URTESTCD`，三行；不是一条记录多个结果列。
2. **部位必须写清**：`URLOC` 写“哪个器官/结构”（`KIDNEY`、`RENAL ARTERY`、`RENAL VEIN`、`BLADDER`、`URETER`），必要时用 `URLAT` 区分左右、`URDIR` 区分上下/前后。
3. **成对器官必须分侧**：左肾、右肾各一行，`URLAT` 不能空；否则同 `URTESTCD` + 同 `URLOC` 的两条记录无法解释。
4. **单位与部位信息靠标准变量表达**：原始/标准单位用 `URORRESU`/`URSTRESU`，部位与侧别用 `URLOC`/`URLAT`/`URDIR`；v3.4 的 UR 变量表**没有 `URSPEC`/`URSPCUFL`**，不要按 3.3 旧表补回，标本类型如需说明可放 SUPPUR 并写清来源。
5. **`URSEQ` 只保证受试者内唯一**，不要求连续。

---

## 3. 变量逐个说明

按 v3.4 规范表顺序分组列出，**43 个变量全部出现，`Perm` 变量不省略**。v3.4 相比 v3.3 删除了 `URSPEC`、`URSPCUFL` 两个标本相关变量。

### 3.1 标识类（Identifier）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| STUDYID | Study Identifier | Char | Identifier | Req | 研究编号 | 全研究统一 |
| DOMAIN | Domain Abbreviation | Char | Identifier | Req | 固定值 `UR` | 本域缩写；不要写 `UI` |
| USUBJID | Unique Subject Identifier | Char | Identifier | Req | 全研究唯一 | 与 DM 一致 |
| URSEQ | Sequence Number | Num | Identifier | Req | 数值（可小数） | 受试者内唯一，不必从 1 开始 |
| URGRPID | Group ID | Char | Identifier | Perm | 自由文本 | 域内编组，如把同一次影像的多个测量编在一起 |
| URREFID | Reference ID | Char | Identifier | Perm | 自由文本 | 内部/外部标识，如实验室标本 ID、影像 UUID |
| URSPID | Sponsor-Defined Identifier | Char | Identifier | Perm | 自由文本 | 申办方自定义编号，如 CRF 行号 |
| URLNKID | Link ID | Char | Identifier | Perm | 自由文本 | 跨域关联，如把结果接到 PR 的影像/导尿操作 |
| URLNKGRP | Link Group ID | Char | Identifier | Perm | 自由文本 | 多对一链接组 |

> `URREFID` 可以放影像 UUID 或标本 ID，但**不是外部文件路径**；文件路径应通过项目扩展或 SUPP 处理，不要硬塞进 `URREFID`。

### 3.2 主题与分组类（Topic / Synonym / Grouping Qualifier）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| URTESTCD | Short Name of Urinary Test | Char | Topic | Req | `(URNSTSCD)`，≤8 字符 | 检查短名，如 `LENGTH`、`COUNT`、`RBLDFLW`、`HEMAIND` |
| URTEST | Name of Urinary Test | Char | Synonym Qualifier | Req | `(URNSTS)`，≤40 字符 | 对应全名，如 `Length`、`Count`、`Renal Blood Flow` |
| URTSTDTL | Urinary Test Detail | Char | Variable Qualifier | Perm | `*` | 对 `URTESTCD`/`URTEST` 的进一步说明 |
| URCAT | Category for Urinary Test | Char | Grouping Qualifier | Perm | `*` | 大类，如 `IMAGING`、`URODYNAMICS` |
| URSCAT | Subcategory for Urinary Test | Char | Grouping Qualifier | Perm | `*` | 对 `URCAT` 的再细分 |

> `URTESTCD` 的 codelist 名在 v3.3 原文中是 `(URNSTSCD)`、`URTEST` 是 `(URNSTS)`（不是 `URTESTCD`/`URTEST`），这是历史命名，写 define 时照原文即可。

### 3.3 结果类（Result / Variable Qualifier）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| URORRES | Result or Finding in Original Units | Char | Result Qualifier | Exp | 原始文本/数值 | 原始结果，如 `12.6`、`2`、`ABSENT`、`PRESENT` |
| URORRESU | Original Units | Char | Variable Qualifier | Perm | `(UNIT)` | `URORRES` 的原始单位，如 `cm`、`mL/min` |
| URSTRESC | Character Result/Finding in Std Format | Char | Result Qualifier | Exp | 标准化文本 | 由 `URORRES` 复制/换算的标准字符结果；所有结果都要有 |
| URSTRESN | Numeric Result/Finding in Standard Units | Num | Result Qualifier | Perm | 数值 | 标准数值结果；定性结果留空 |
| URSTRESU | Standard Units | Char | Variable Qualifier | Perm | `(UNIT)` | `URSTRESC`/`URSTRESN` 的标准单位 |
| URRESCAT | Result Category | Char | Variable Qualifier | Perm | 自由文本 | 结果分类，如 `POSITIVE`、`NEGATIVE`、`ABNORMAL` |

> 本域的变量表**没有 `URNORLO`/`URNRHI`/`URNRIND`**，原文 Assumptions 还明确说 `--ORNRLO`、`--ORNRHI`、`--STNRLO`、`--STNRHI`、`--NRIND` 一般不在 UR 中使用。需要表达“正常/异常”时用 `URRESCAT`，不要幻想有正常范围变量。

### 3.4 记录限定与评估者类（Record / Variable Qualifier）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| URSTAT | Completion Status | Char | Record Qualifier | Perm | `(ND)`：`NOT DONE` 或空 | 检查未做/未生成结果时填 `NOT DONE`；有结果时必须空 |
| URREASND | Reason Not Done | Char | Record Qualifier | Perm | 自由文本 | 未做原因，如 `SUBJECT REFUSED`、`EQUIPMENT FAILURE` |
| URLOC | Location Used for the Measurement | Char | Record Qualifier | Perm | `(LOC)` | 解剖部位，如 `KIDNEY`、`RENAL ARTERY`、`RENAL VEIN`、`BLADDER` |
| URLAT | Laterality | Char | Variable Qualifier | Perm | `(LAT)` | 侧别：`RIGHT`、`LEFT`、`BILATERAL` |
| URDIR | Directionality | Char | Variable Qualifier | Perm | `(DIR)` | 方位，如 `ANTERIOR`、`SUPERIOR`、`LOWER`、`PROXIMAL` |
| URMETHOD | Method of Test or Examination | Char | Record Qualifier | Perm | `(METHOD)` | 检查方法，如 `CT SCAN`、`ULTRASOUND`、`PARA-AMINO HIPPURIC ACID CLEARANCE` |
| URLOBXFL | Last Observation Before Exposure Flag | Char | Record Qualifier | Exp | `(NY)`：`Y` 或空 | 暴露前最后一次非缺失观测 |
| URBLFL | Baseline Flag | Char | Record Qualifier | Perm | `(NY)`：`Y` 或空 | 基线标志；为向后兼容保留，统计基线以 ADaM 为准 |
| URDRVFL | Derived Flag | Char | Record Qualifier | Perm | `(NY)`：`Y` 或空 | 派生记录标志，如计算出的平均值 |
| UREVAL | Evaluator | Char | Record Qualifier | Perm | `(EVAL)` | 评估者角色，如 `INVESTIGATOR`、`RADIOLOGIST` |
| UREVALID | Evaluator Identifier | Char | Variable Qualifier | Perm | `(MEDEVAL)` | 区分同一角色下的不同评估者 |

> `URLOC`/`URLAT`/`URDIR` 在 UR 中都是 Perm，但影像/肾血流研究应尽量填，否则结果无法解释。v3.4 已移除 `URSPEC`/`URSPCUFL`，不要再从 3.3 旧表把它们加回。

### 3.5 时间类（Timing）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| VISITNUM | Visit Number | Num | Timing | Exp | 数值 | 访视编号 |
| VISIT | Visit Name | Char | Timing | Perm | 方案访视名 | 如 `VISIT 1` |
| VISITDY | Planned Study Day of Visit | Num | Timing | Perm | 整数 | 计划访视日 |
| TAETORD | Planned Order of Element within Arm | Num | Timing | Perm | 整数 | 该观察所属元素的计划顺序 |
| EPOCH | Epoch | Char | Timing | Perm | `(EPOCH)` | 试验阶段 |
| URDTC | Date/Time of Collection | Char | Timing | Exp | ISO 8601 | 检查日期时间 |
| URDY | Study Day of Visit/Collection/Exam | Num | Timing | Perm | 整数，无 0 | 相对 `RFSTDTC` 的研究日 |
| URTPT | Planned Time Point Name | Char | Timing | Perm | 自由文本 | 计划时间点名称，如 `Start`、`5 min post` |
| URTPTNUM | Planned Time Point Number | Num | Timing | Perm | 数值 | 时间点排序用 |
| URELTM | Planned Elapsed Time from Time Point Ref | Char | Timing | Perm | ISO 8601 duration | 相对参考点的计划经过时间 |
| URTPTREF | Time Point Reference | Char | Timing | Perm | 自由文本 | 时间点参考，如 `PREVIOUS DOSE` |
| URRFTDTC | Date/Time of Reference Time Point | Char | Timing | Perm | ISO 8601 | 参考点的实际日期时间 |

### 3.6 易混变量补充

- **`URTESTCD` vs `URTEST`**：代码（≤8 字符）与全名（≤40 字符）一一对应；`COUNT` 在不同部位（肾动脉/肾静脉）可以复用，靠 `URLOC` 区分。
- **`URORRES` / `URSTRESC` / `URSTRESN`**：原始值 → 标准字符 → 标准数值。`ABSENT`/`PRESENT` 只到 `URSTRESC`；`12.6 cm` 换算成 `126 mm` 时，`URORRES=12.6`、`URORRESU=cm`、`URSTRESC=126`、`URSTRESN=126`、`URSTRESU=mm`。
- **`URORRESU` vs `URSTRESU`**：原始/标准单位；单位相同也要分别填。
- **`URLOC` vs `URLAT` vs `URDIR`**：部位 → 侧别 → 方位。`KIDNEY` + `LEFT` + 空；`KIDNEY, CORTEX` + `LEFT` + `SUPERIOR`。
- **`URSTAT` vs `URREASND`**：状态与原因配套；有结果时 `URSTAT` 必须空。
- **`URRESCAT` vs 正常范围**：本域没有 `URNRIND`，不要硬造；用 `URRESCAT` 表达分类（`POSITIVE`/`NEGATIVE`/`ABNORMAL`）。
- **`URLOBXFL` vs `URBLFL` vs `URDRVFL`**：暴露前最后一条 / 方案基线 / 派生记录；三者语义不同。
- **`URLNKID` vs `URGRPID`**：前者跨域，后者域内；不要混用。
- **`URREFID` vs `URSPID`**：前者是操作/标本/影像标识，后者是申办方行号。

---

## 4. 关键派生规则

1. **记录何时创建**：每完成一项泌尿系统检查/测量、每个部位、每次访视建一行。一次 CT 测了左肾长、左肾动脉数、左肾静脉数、血肿、手术损伤，就是 5 行。
2. **`URTESTCD`/`URTEST` 映射**：优先用 CDISC CT（`LENGTH`、`COUNT`、`RBLDFLW`、`HEMAIND`、`SGDMGIND`）；自定义代码 ≤8 字符、不以数字开头、只含字母/数字/下划线，并在 define 声明。
3. **结果三件套**：`URORRES` 原样保留；`URSTRESC` 做格式/单位标准化；数值结果复制到 `URSTRESN`。定性结果（`ABSENT`/`PRESENT`）只到 `URSTRESC`。
4. **单位换算**：`12.6 cm` → `126 mm` 时，原始与标准单位分别落列；换算因子可追溯。`URSTRESN` 必须与 `URSTRESU` 配套。
5. **部位与侧别**：成对器官（左/右肾、左/右输尿管）必须用 `URLAT`；同一 `URTESTCD` + `URLOC` + `URDTC` 出现多条时，`URLAT`/`URDIR` 就是区分键。
6. **方位**：当结果在器官内部有具体方位（如“肾皮质上部”），用 `URDIR=SUPERIOR`；`URLOC` 可写 `KIDNEY, CORTEX`。原文明确：SDTM 无法严格区分 `--LOC` 是“test 的限定”还是“结果的限定”，按语义写清即可。
7. **方法**：`URMETHOD` 记录 `CT SCAN`、`ULTRASOUND`、`PARA-AMINO HIPPURIC ACID CLEARANCE` 等；方法不同、结果不可比时不能合并。
8. **单位与结果类型**：`URORRESU`/`URSTRESU` 必须取 `(UNIT)` 标准值；定性结果（`ABSENT`/`PRESENT`）只到 `URSTRESC`，不要为了“看起来完整”硬填单位。基于尿标本的检查若需说明标本来源，用 SUPPUR 补充，不要自造 `URSPEC`。
9. **未做处理**：检查未做/受试者拒绝/设备故障时，建记录并填 `URSTAT=NOT DONE`、`URREASND`；结果变量全空。
10. **日期与 `URDY`**：`URDTC` 用 ISO 8601；`URDY = URDTC - RFSTDTC`，无 0，日期不完整不计算。
11. **基线标志**：`URLOBXFL` 按“暴露前最后一次非缺失”机械派生；`URBLFL` 按 SAP 基线定义置 `Y`。
12. **派生记录**：由多次测量算出的平均值、总体判读等，`URDRVFL=Y`；`URORRES` 可为空，`URSTRESC`/`URSTRESN` 放派生值。
13. **与操作/设备关联**：CT/超声/导尿等操作放 PR，设备放 DI/DU；本域用 `URLNKID` ↔ `PRLNKID` 或 RELREC 关联。本域表没有 `SPDEVID`，不要硬加。
14. **肿瘤边界**：肾脏肿块若为研究主要兴趣、需长期追踪，走 [[TU_肿瘤识别]]/[[TR_肿瘤结果]]；本域只做“顺带的形态/功能测量”。
15. **形态学结果的归属**：v3.4 中 [[MO_形态学]] 已退役，肾脏体积、长度、膀胱壁厚度等非肿瘤追踪的形态学结果统一由本域（UR）承接；v3.3 中这类结果曾在 UR/MO 之间二选一，升级时应把原 MO 的泌尿形态学数据迁入 UR，并避免重复提交。

> 计算示例：`RFSTDTC=2024-03-01`，`URDTC=2024-02-25` → `URDY=-5`；`URDTC=2024-03-01` → `URDY=1`。

---

## 5. 与其他域的关系

- **与 [[DM_人口学]]**：`USUBJID`、`STUDYID` 一致；`URDY`/`VISITDY` 以 `RFSTDTC` 为基准；`URLOBXFL` 以 `RFXSTDTC` 为界。
- **与 [[LB_实验室检查]]**：尿常规、尿蛋白、血肌酐、eGFR 放 LB；本域放影像/功能检查结果。两者都涉及肾/尿，但数据类型不同。
- **与 [[PR_操作与程序]]**：CT、超声、膀胱镜、导尿的操作过程放 PR；本域放结果。两者用 `URLNKID` ↔ `PRLNKID` 或 RELREC 关联。
- **与 DI/DU（器械标识/器械使用）**：CT/超声/尿流计等设备信息放 DI/DU；本域表没有 `SPDEVID`，通过 PR 间接关联。
- **与 [[MO_形态学]]**：v3.4 已退役 MO，肾脏/膀胱的形态学测量统一归本域；v3.3 曾允许在 UR/MO 间选择，升级时把原 MO 数据迁入 UR，同一研究不要重复提交。
- **与 [[TU_肿瘤识别]] / [[TR_肿瘤结果]]**：肾脏肿瘤的识别与测量走 TU/TR；本域不做肿瘤追踪。
- **与 [[AE_不良事件]]**：尿路感染、肾绞痛、血尿加重放 AE；本域放检查结果。两者可并存，必要时用 RELREC 关联。
- **与 [[MH_病史]]**：肾结石史、慢性肾病史放 MH；本域放本次检查结果。
- **与 [[QS_问卷]]**：IPSS、OAB-q 等泌尿症状问卷放 QS；只有方案把某项泌尿检查作为“结果”收集时才放本域。
- **与 [[MB_微生物学样本]]**：尿培养、尿路感染病原学放 MB；本域不放微生物结果。
- **与 [[RE_呼吸系统发现]]**：两者都是身体系统 Findings 域，结构相似（`--TESTCD`/`--ORRES`/`--LOC`/`--METHOD`），可对照学习；但解剖系统不同，不能混放。
- **与 [[SUPP_补充限定]]（SUPPUR）**：本域没有标准变量承载的细节（如影像序列号、测量软件、单位换算说明）放 SUPPUR，用 `URSEQ` 作为 `IDVAR`。
- **与 [[RELREC_记录关系]]**：本域与 PR/DU 的关联、多次测量与设备的关系用 RELREC；能用 `URLNKID` 唯一对应时可不建。

---

## 6. 完整示例记录

下面演示受试者 `ABC-001-001` 在筛查期做的一次**腹部 CT**：左肾长度、左肾动脉数、左肾静脉数、血肿标志、手术损伤标志。`RFSTDTC=2024-03-01`，`URDTC=2024-02-25` 对应 `URDY=-5`。

| STUDYID | DOMAIN | USUBJID | URSEQ | URTESTCD | URTEST | URORRES | URORRESU | URSTRESC | URSTRESN | URSTRESU | URLOC | URLAT | URDIR | URMETHOD | VISITNUM | VISIT | URDTC | URDY |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| ABC-001 | UR | ABC-001-001 | 1 | LENGTH | Length | 12.6 | cm | 126 | 126 | mm | KIDNEY | LEFT | | CT SCAN | 1 | SCREENING | 2024-02-25 | -5 |
| ABC-001 | UR | ABC-001-001 | 2 | COUNT | Count | 2 | | 2 | 2 | | RENAL ARTERY | LEFT | | CT SCAN | 1 | SCREENING | 2024-02-25 | -5 |
| ABC-001 | UR | ABC-001-001 | 3 | COUNT | Count | 1 | | 1 | 1 | | RENAL VEIN | LEFT | | CT SCAN | 1 | SCREENING | 2024-02-25 | -5 |
| ABC-001 | UR | ABC-001-001 | 4 | HEMAIND | Hematoma Indicator | ABSENT | | ABSENT | | | KIDNEY | | | CT SCAN | 1 | SCREENING | 2024-02-25 | -5 |
| ABC-001 | UR | ABC-001-001 | 5 | SGDMGIND | Surgical Damage Indicator | PRESENT | | PRESENT | | | KIDNEY, CORTEX | LEFT | SUPERIOR | CT SCAN | 1 | SCREENING | 2024-02-25 | -5 |

**这个例子在演示什么**：

- 行 1：左肾长度原始 `12.6 cm`，标准化为 `126 mm`；`URORRESU=cm`、`URSTRESU=mm`，这是单位换算的典型写法。
- 行 2–3：同样 `URTESTCD=COUNT`，靠 `URLOC` 区分“肾动脉”和“肾静脉”，靠 `URLAT=LEFT` 指明左侧。
- 行 4：血肿标志 `ABSENT` 是定性结果，只到 `URSTRESC`，`URSTRESN` 空；没有血肿时 `URLOC=KIDNEY` 即可，不需要 `URDIR`。
- 行 5：手术损伤在“左肾皮质上部”，用 `URLOC=KIDNEY, CORTEX` + `URLAT=LEFT` + `URDIR=SUPERIOR` 三层定位；原文示例正是这种写法。
- 所有行都填了 `URMETHOD=CT SCAN`；若方法不同（如超声），必须另起记录并改 `URMETHOD`。
- 若某次 CT 未做，应保留一行、`URSTAT=NOT DONE`、`URREASND=SUBJECT REFUSED`，而不是整条删除。

---

## 7. 常见错误与 Pinnacle 21 常报问题

1. **把域缩写写成 `UI`**：`DOMAIN` 必须是 `UR`，变量必须是 `UR--`；`UITESTCD` 等不是 v3.3 合法变量，P21 会报“变量不在域中”。
2. **`URTESTCD` 超过 8 字符或含非法字符**：如 `RENAL_BLOOD_FLOW`；应使用 `RBLDFLW`。
3. **`URTESTCD` 与 `URTEST` 不匹配**：同一代码对应不同全名，或全名为空。
4. **`URSEQ` 重复或为空**：同一受试者内序号不唯一；Req 变量缺失。
5. **`USUBJID` 在 DM 中找不到**：筛败者漏交或测试数据。
6. **`URSTRESC` 为空**：只填了 `URORRES`；`URSTRESC` 是 Exp。
7. **定性结果塞进 `URSTRESN`**：`ABSENT`、`PRESENT` 进入数值变量。
8. **成对肾脏缺 `URLAT`**：左/右肾出现两条同 `URTESTCD`/同 `URLOC` 的记录却无法区分；本域 `URLAT` 虽为 Perm，但成对器官必须填。
9. **单位换算错**：`12.6 cm` 标准化成 `12.6 mm`；或 `URSTRESN` 与 `URSTRESU` 不配套。
10. **`URDY` 出现 0 或日期不完整硬算**：`URDTC=RFSTDTC` 应为 1。
11. **`URDTC` 非 ISO 8601**：如 `2024/02/25`；部分日期被强行补全。
12. **`URSTAT=NOT DONE` 但有结果**：状态与结果矛盾；或未做却没有 `URREASND`。
13. **（v3.4）仍提交 `URSPEC`/`URSPCUFL`**：v3.4 的 UR 变量表已删除这两个变量，提交会被 P21 报“变量不在标准中”；如确需标本来源说明，放 SUPPUR 并写清 `QORIG`。
14. **（v3.4）仍按 3.3 的 45 变量表建 spec**：变量数与变量集都不对，define 会多出已删除变量，审阅者一看版本就对不上。
15. **硬造 `URNRIND`/`URORNRLO`**：本域 v3.4 表没有这些变量，原文 Assumptions 也说不常用；需要分类用 `URRESCAT`。
16. **`URREFID` 填了文件路径**：`URREFID` 是业务标识，不是文件路径。
17. **把肾脏肿瘤测量放进本域**：应走 TU/TR；本域只做非肿瘤追踪的形态/功能测量。
18. **`URLNKID` 与 PR 断链**：本域的链接 ID 在 PR 中找不到对应 `PRLNKID`，RELREC 关系不成立。
19. **（v3.4）MO 退役后仍交 MO 数据集**：v3.4 不再提供 [[MO_形态学]]，泌尿形态学结果应并入 UR；继续交 MO 会与 UR 重复且不符合域清单。
20. **（v3.4）MO 迁入时没有 test 映射**：把原 MO 的形态学测量直接改域名塞进 UR，却没有定义对应的 `URTESTCD`/`URTEST` 与 `URLOC`，导致历史数据与新建数据不可比。

---

## 8. v3.4 与 v3.3 差异（对照）

**v3.4 基线**：UR 在 SDTMIG v3.4（对应 SDTM v2.0）中仍是 Findings 域，`ur.xpt`，结构为“每受试者、每次访视、每个部位、每项发现一行”，Key 为 `STUDYID, USUBJID, URTESTCD, URLOC, VISITNUM, URTPTREF, URTPTNUM`，共 **43 个变量**（v3.3 为 45 个）。v3.4 的 UR 变量表**没有** `URSPEC`、`URSPCUFL`，不要按 3.3 旧表补回。

| 变化 | v3.3 | v3.4 | 影响 |
|---|---|---|---|
| 新增变量 | — | 无 | — |
| 删除变量 | `URSPEC`（标本类型）、`URSPCUFL`（标本可用性） | — | spec/define 必须删掉两列；标本来源等补充信息改放 SUPPUR |
| 角色/Core | 其余变量角色同左 | 不变 | 无需调整 |
| 结构/CT | 45 变量；结构同左 | 43 变量；结构不变；`(URNSTSCD)`/`(URNSTS)`/`(UNIT)`/`(LOC)` 随 CT 版本更新 | 按 v3.4 CT 复核 test、单位、部位取值 |
| 域生态 | MO 可用，泌尿形态学可在 UR/MO 间选择 | MO 退役，泌尿形态学结果统一迁入 UR | 需把原 MO 数据映射为 UR 的 `URTESTCD`/`URLOC`，并停止提交 MO |

**从 3.3 升级到 3.4 的动作**：①删除 `URSPEC`、`URSPCUFL` 两列及正文/define 引用，若确需标本来源说明改放 SUPPUR；②把原 [[MO_形态学]] 中的泌尿系统形态学结果迁入 UR，定义对应的 `URTESTCD`/`URTEST`、`URLOC`/`URLAT`/`URDIR`，并做新旧数据一致性核对；③按 v3.4 CT 复核 `URTESTCD`/`URTEST`、`(UNIT)`、`(LOC)`；④更新 define 的 `SDTMIGVER = 3.4`、`SDTMVER = 2.0`，并从域清单中移除 MO。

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
- [[LB_实验室检查]]
- [[MB_微生物学样本]]
- [[MO_形态学]]
- [[TU_肿瘤识别]]
- [[TR_肿瘤结果]]
- [[RE_呼吸系统发现]]
- [[AE_不良事件]]
- [[MH_病史]]
- [[QS_问卷]]
- [[SUPP_补充限定]]
- [[RELREC_记录关系]]
- [[09_DefineXML与Pinnacle21]]
