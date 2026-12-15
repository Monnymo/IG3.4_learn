---
title: MO 形态学（Morphology，v3.4 已退役）
tags:
  - SDTM
  - SDTMIG34
  - 发现类
  - MO
  - 已退役
category: 发现类域
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
related:
  - "[[00_SDTM教程总索引]]"
  - "[[PR_操作与程序]]"
  - "[[CV_心血管系统发现]]"
  - "[[MK_肌肉骨骼系统发现]]"
  - "[[RP_生殖系统发现]]"
  - "[[OE_眼科检查]]"
  - "[[RELREC_记录关系]]"
created: 2026-12-06
---

# MO 形态学（Morphology，v3.4 已退役）

> 一句话：**MO 在 SDTMIG v3.4 已退役（decommission），v3.4 项目不得提交；本笔记只用于读取旧数据、理解旧 spec 和做迁移。** MO 曾用于记录“肉眼或影像/内镜能看到的形态”——器官大小、体积、宽度、质量、解释结论等；v3.4 起这些发现应放入按身体系统划分的 Findings 域（CV/MK/NV/OE/RE/UR/RP 等）。
>
> 读者定位：零基础。读完能看懂 v3.3 历史 MO 的 spec、知道它为什么在 v3.4 退役、能判断一个形态学结果在旧数据里为什么进了 MO，以及在 v3.4 迁移时该归到哪个身体系统域。

分类：发现类域（v3.4 已退役） ｜ 总索引：[[00_SDTM教程总索引]] ｜ 相关：[[PR_操作与程序]]、[[CV_心血管系统发现]]、[[MK_肌肉骨骼系统发现]]、[[RP_生殖系统发现]]、[[OE_眼科检查]]、[[RELREC_记录关系]]、[[SUPP_补充限定]]

---

## 1. 用途与适用场景

> **版本定位**：本章描述的是 **v3.3 及更早版本**的 MO 用途。**v3.4 项目一律不得使用 MO**；如果当前项目是 v3.4，请直接跳到第 8 节看迁移去向，不要按本章建域。

MO（Morphology）属于 **Findings（发现类）**，原文定义为“关于生物体或其各部分形态与结构的科学”，具体承载：

- **肉眼可见**的形态结果：大小、形状、颜色、异常；
- 通过**影像模态**（MRI、CT、超声）、**内镜**或其他技术观察到的宏观结果；
- 器官/部位的测量：体积（Volume）、面积（Area）、宽度（Width）、长度（Length）、深度（Depth）、质量（Mass）；
- 影像的总体解释：正常/异常（Interpretation）；
- 其他形态学描述：病灶数量、血管数量等。

**什么时候曾用 MO（v3.3 及更早，仅历史）**：

- 研究按 SDTMIG v3.3 或更早版本提交（历史项目），且形态学结果不属于某个专门的身体系统域；
- 结果是“看到的结构/尺寸/形态”，不是“功能指标”（如射血分数、肺功能）；
- 不是以病灶/肿瘤为主要研究对象、需要长期追踪的场景。

**什么时候不用 MO（v3.4 一律不用；旧项目也应按下列边界分流）**：

- **肿瘤/病灶是研究主要兴趣**，需要识别和追踪 → [[TU_肿瘤识别]] / [[TR_肿瘤结果]]。原文明确：MO 不用于“lesions or tumors are of primary interest and are identified and tracked throughout the study”。
- **操作本身**（内镜、活检、影像检查过程）→ [[PR_操作与程序]]；MO 只记录操作看到的形态结果。
- **功能检查**（心电图、超声多普勒血流、肺功能）→ 对应的身体系统/功能域，如 [[CV_心血管系统发现]]、[[RE_呼吸系统发现]]。
- **受试者固有特征**（眼色、胎记等）在旧版本曾放 [[SC_受试者特征]]；v3.3 过渡期可按 MO 的形态学检查处理；**v3.4 应归入相应身体系统域，或按项目定义保留在 SC**，不要再新建 MO。
- **临床前数据**：SENDIG 有独立的 MA（Macroscopic Findings）和 OM（Organ Measurements），不要用临床 MO 去套。
- **v3.4 项目**：MO 已退役，不能用；改用 CV/MK/NV/OE/RE/UR/RP 等身体系统域。

> **零基础提示：MO 为什么会被“退役”？**
> 最初设计时想把“形态（morphology）”和“生理/功能（physiology）”拆成两套域：形态进 MO，功能进各身体系统域。后来发现二者在真实数据里很难分开（比如心脏“壁厚”是形态，“射血分数”是功能，但常在同一次超声里产生），拆开既费劲又没什么额外价值。于是 CDISC 决定把身体系统域扩展成“形态 + 功能”都能装，并逐步废弃 MO。v3.3 是“MO 与身体系统域并存”的过渡版本，所以同一个形态结果可能有两种合法放法；v3.4 只剩身体系统域。

---

## 2. 数据集结构

> **历史表说明**：本章结构与变量描述的是 **v3.3 的 MO**。v3.4 已没有 MO 域，`mo.xpt` 不得出现在 v3.4 提交中；本章只用于读取旧数据或设计迁移方案。

| 项目 | 内容 |
|---|---|
| 所属类别 | Findings（发现类） |
| 数据集文件 | `mo.xpt` |
| 数据集 Label | Morphology — Findings |
| 结构（one record per …） | **One record per Morphology finding per location per time point per visit per subject**（每个受试者、每次访视、每个时间点、每个部位、每项形态学发现一行） |
| Key | `STUDYID, USUBJID, MOSEQ`；业务上常用 `USUBJID + MOTESTCD + MOLOC + MOLAT + MODTC` 识别 |
| 是否有 `--SEQ` | **有**，`MOSEQ`，Req |
| 典型记录量级 | 影像研究可较多（一次 MRI 十几条测量），一般研究几条到几十条 |
| 排序 | 通常按 `USUBJID, MODTC, MOLOC, MOTESTCD, MOSEQ` |
| 变量前缀 | `MO` |

**一句话判断“什么进、什么不进”**：v3.3 中，主题是“肉眼/影像/内镜看到的形态或尺寸”，且不属于肿瘤追踪、不是操作过程本身，就进 MO；v3.4 中则按身体系统归入 CV/MK/NV/OE/RE/UR 等域。

**结构上的关键点**：

1. 一个部位可以有多项测量（体积、宽度、长度），每项一行，用 `MOTESTCD` 区分。
2. 成对器官（左/右肾、左/右心房）必须用 `MOLAT` 区分，否则同 `MOTESTCD` 的记录无法解释。
3. 影像文件本身不进 MO；`MOXFN` 只放外部文件路径，或用 `MOREFID` 与 DI/DU 关联。

---

## 3. 变量逐个说明

> **这是 v3.3 的历史变量表，v3.4 不可用。** 下列 44 个变量只对应旧的 MO 域规范，**不是 v3.4 的标准域**；v3.4 项目不能建 `mo.xpt`、也不能照搬这套变量。保留本表的目的，是让读者在读旧数据/旧 define 时能对上变量，并为迁移做映射。

按 v3.3 原文规范表顺序，全部 44 个变量逐一列出，`Perm` 变量不省略。

### 3.1 标识类（Identifier）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| STUDYID | Study Identifier | Char | Identifier | Req | 研究编号 | 全研究统一 |
| DOMAIN | Domain Abbreviation | Char | Identifier | Req | 固定值 `MO` | 本域缩写 |
| USUBJID | Unique Subject Identifier | Char | Identifier | Req | 全研究唯一 | 与 DM 一致 |
| MOSEQ | Sequence Number | Num | Identifier | Req | 正整数 | 受试者内唯一 |
| MOGRPID | Group ID | Char | Identifier | Perm | 自由文本 | 同一部位/同一次检查的多条记录编组 |
| MOREFID | Reference ID | Char | Identifier | Perm | 影像/操作编号 | 内部或外部操作标识；示例中用于与 DU 的 `DUGRPID` 做 RELREC |
| MOSPID | Sponsor-Defined Identifier | Char | Identifier | Perm | 申办方编号 | CRF 行号或系统行标识 |
| MOLNKID | Link ID | Char | Identifier | Perm | 自由文本 | 把结果与产生它的操作（PR）关联 |

### 3.2 主题与分组类（Topic / Synonym / Grouping Qualifier）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| MOTESTCD | Test or Examination Short Name | Char | Topic | Req | `*` | 形态学检查短名，≤8 字符，如 `VOLUME`、`AREA`、`WIDTH`、`LENGTH`、`DEPTH`、`MASS`、`INTP`、`NUMDVSL` |
| MOTEST | Test or Examination Name | Char | Synonym Qualifier | Req | `*` | 对应全名，≤40 字符，如 `Volume`、`Interpretation`、`Number of Diseased Vessels` |
| MOCAT | Category for Test | Char | Grouping Qualifier | Perm | `*` | 跨受试者的记录大类 |
| MOSCAT | Subcategory for Test | Char | Grouping Qualifier | Perm | `*` | 对 `MOCAT` 的再细分 |

> **重要**：原文 Assumptions 明确，`MOTESTCD` 和 `MOTEST` 的 CDISC 受控术语 codelist 已经**被移除**（因为 MO 要退役）。在 v3.3 历史项目中，这两个变量曾可用申办方自定义值，但同一研究内必须一致、可解释；不要期待能在最新 CT 包里查到 `VOLUME` 等代码。

### 3.3 结果类（Result Qualifier）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| MOORRES | Result or Finding in Original Units | Char | Result Qualifier | Exp | 原始文本/数值 | 原始结果，如 `20`、`NORMAL`、`2` |
| MOORRESU | Original Units | Char | Variable Qualifier | Perm | `(UNIT)` | `MOORRES` 的原始单位，如 `cm2`、`ml`、`mm`、`g` |
| MOSTRESC | Character Result/Finding in Std Format | Char | Result Qualifier | Exp | 标准化文本 | 标准化后的字符结果 |
| MOSTRESN | Numeric Result/Finding in Standard Units | Num | Result Qualifier | Perm | 数值 | 数值结果从 `MOSTRESC` 复制；定性结果留空 |
| MOSTRESU | Standard Units | Char | Variable Qualifier | Perm | `(UNIT)` | `MOSTRESC`/`MOSTRESN` 的标准单位 |
| MOSTAT | Completion Status | Char | Record Qualifier | Perm | `(ND)`：`NOT DONE` 或空 | 检查未做/未测量时填 `NOT DONE` |
| MOREASND | Reason Test Not Performed | Char | Record Qualifier | Perm | 自由文本 | 如 `BROKEN EQUIPMENT`、`SUBJECT REFUSED` |
| MOXFN | External File Path | Char | Record Qualifier | Perm | 文件路径 | 指向影像/原始报告等外部文件 |
| MONAM | Vendor Name | Char | Record Qualifier | Perm | 自由文本 | 提供结果的实验室/影像中心/供应商 |

### 3.4 部位与方法类（Record / Variable Qualifier）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| MOPOS | Position of Subject | Char | Record Qualifier | Perm | `(POSITION)` | 测量/检查时受试者的体位，如 `SUPINE`、`STANDING`、`SITTING`；结果受体位影响时填 |
| MOLOC | Location Used for Measurement | Char | Record Qualifier | Perm | `(LOC)` | 测量部位，如 `BRAIN`、`KIDNEY`、`LIVER`、`HEART, ATRIUM` |
| MOLAT | Specimen Laterality within Subject | Char | Variable Qualifier | Perm | `(LAT)` | 左右侧，如 `LEFT`、`RIGHT`、`BILATERAL` |
| MODIR | Specimen Directionality within Subject | Char | Variable Qualifier | Perm | `(DIR)` | 方向，如 `DORSAL`、`PROXIMAL` |
| MOPORTOT | Portion or Totality | Char | Variable Qualifier | Perm | `(PORTOT)` | 整体/部分，如 `ENTIRE`、`PARTIAL` |
| MOMETHOD | Method of Procedure Test | Char | Record Qualifier | Perm | `(METHOD)` | 检查方法，如 `MRI`、`CT SCAN`、`ULTRASOUND` |
| MOANMETH | Analysis Method | Char | Record Qualifier | Perm | `*` | 得到汇总结果的分析方法，如 `STEREOLOGY` |

### 3.5 标志与评估者类（Record Qualifier）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| MOLOBXFL | Last Observation Before Exposure Flag | Char | Record Qualifier | Perm | `(NY)`：`Y` 或空 | 暴露前最后一次非缺失观测 |
| MOBLFL | Baseline Flag | Char | Record Qualifier | **Exp** | `(NY)`：`Y` 或空 | 基线标志；为向后兼容保留，统计基线以 ADaM 为准 |
| MODRVFL | Derived Flag | Char | Record Qualifier | Perm | `(NY)`：`Y` 或空 | 派生记录标志；派生时 `MOORRES` 可为空，`MOSTRESN` 放派生值 |
| MOEVAL | Evaluator | Char | Record Qualifier | Perm | `(EVAL)` | 评估者角色，如 `INVESTIGATOR`、`ADJUDICATION COMMITTEE`、`VENDOR` |

### 3.6 时间类（Timing）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| VISITNUM | Visit Number | Num | Timing | Exp | 数值 | 访视编号 |
| VISIT | Visit Name | Char | Timing | Perm | 方案访视名 | 访视名称 |
| VISITDY | Planned Study Day of Visit | Num | Timing | Perm | 整数 | 计划研究日 |
| TAETORD | Planned Order of Element within Arm | Num | Timing | Perm | 整数 | 该评估所处元素在臂内的计划顺序 |
| EPOCH | Epoch | Char | Timing | Perm | `(EPOCH)` | 观察所属试验阶段 |
| MODTC | Date/Time of Test | Char | Timing | Exp | ISO 8601 | 检查日期时间 |
| MODY | Study Day of Test | Num | Timing | Perm | 整数，无 0 | 相对 `RFSTDTC` 的研究日 |
| MOTPT | Planned Time Point Name | Char | Timing | Perm | 自由文本 | 计划时间点名称，如 `Start`、`5 min post` |
| MOTPTNUM | Planned Time Point Number | Num | Timing | Perm | 数值 | 时间点排序用 |
| MOELTM | Planned Elapsed Time from Time Point Ref | Char | Timing | Perm | ISO 8601 duration | 相对参考点的计划经过时间 |
| MOTPTREF | Time Point Reference | Char | Timing | Perm | 自由文本 | 时间点参考，如 `PREVIOUS DOSE`、`PREVIOUS MEAL` |
| MORFTDTC | Date/Time of Reference Time Point | Char | Timing | Perm | ISO 8601 | 参考时间点的实际日期时间 |

### 3.7 易混变量补充

- **`MOORRES`/`MOSTRESC`/`MOSTRESN`**：原始值 → 标准文本 → 标准数值。`NORMAL` 只到 `MOSTRESC`；体积/面积等数值才进 `MOSTRESN`。
- **`MOLOC` vs `MOLAT` vs `MOPORTOT`**：`MOLOC` 是“哪个器官/部位”，`MOLAT` 是“左还是右”，`MOPORTOT` 是“整个还是部分”。三者可以同时有值，例如 `HEART, LEFT VENTRICLE` + `LEFT` + `ENTIRE`。
- **`MOMETHOD` vs `MOANMETH`**：前者是“怎么做的检查”（MRI、CT），后者是“怎么从原始数据算出汇总值”（STEREOLOGY）。不是所有记录都有 `MOANMETH`。
- **`MOREFID` vs `MOLNKID`**：`MOREFID` 是影像/操作的参考号（示例中与 DU 的 `DUGRPID` 做 RELREC）；`MOLNKID` 是把形态结果与 PR 操作关联的链接 ID。
- **`MOXFN` vs `MOREFID`**：`MOXFN` 是外部文件路径；`MOREFID` 是业务标识。不要把影像文件路径塞进 `MOREFID`。
- **`MOTESTCD`/`MOTEST` 无 CT**：v3.3 的这两个 codelist 已从 CDISC CT 移除，值由申办方定义；define 中要说明自定义 codelist。

---

## 4. 关键派生规则（历史规则与迁移提示）

> 以下规则描述的是 **v3.3 历史 MO 的派生逻辑**，用于读懂旧数据；**不是让你在 v3.4 新建 MO**。v3.4 项目请按第 8 节迁移到身体系统域。

1. **先判断版本与域的选择（最重要）**：v3.3 及更早的历史项目曾可用 MO，也可按当时的身体系统域表示形态结果；**v3.4 项目不能用 MO**，必须用 CV/MK/NV/OE/RE/UR/RP 等身体系统域。旧项目同一研究内要保持一致，不能一半进 MO、一半进身体系统域（除非方案/define 明确说明）。新项目不要因为本笔记存在就继续用 MO。
2. **记录何时创建**：每项形态学发现、每个部位、每个时间点建一条。一次 MRI 测了 7 个部位，就是 7 条（或按 `MOTESTCD` 更多）。
3. **`MOTESTCD`/`MOTEST` 映射**：使用项目自定义但语义清晰的短名/全名（`VOLUME`/`Volume`、`AREA`/`Area`、`WIDTH`/`Width`、`LENGTH`/`Length`、`MASS`/`Mass`、`INTP`/`Interpretation`）。`MOTESTCD` ≤8 字符且不能以数字开头。
4. **结果三件套**：`MOORRES` 保留原始值；`MOSTRESC` 标准化；数值结果才进 `MOSTRESN`。定性结果（`NORMAL`/`ABNORMAL`）只到 `MOSTRESC`。
5. **单位换算**：`cm2`、`ml`、`mm`、`g` 等原始单位映射到 `MOSTRESU`；换算因子在 define 中可追溯。`MOSTRESN` 必须与 `MOSTRESU` 配套。
6. **部位与侧别**：`MOLOC` 必尽量填；成对器官必须用 `MOLAT`。同一 `MOTESTCD` + `MOLOC` 出现多条时，`MOLAT`/`MODIR`/`MOPORTOT` 是区分键。
7. **`MOPOS` 体位**：当测量结果受体位影响（如心脏、肾脏）时填 `SUPINE`/`STANDING`/`SITTING`，否则可空。
8. **`MOSTAT`/`MOREASND`**：检查未做、设备故障、受试者拒绝时，建记录并填 `NOT DONE` + 原因；结果变量全空。
9. **派生记录**：如体积由立体学（STEREOLOGY）估算，`MODRVFL=Y`、`MOORRES` 可空、`MOSTRESN` 放派生值，`MOANMETH=STEREOLOGY`。
10. **基线标志**：`MOLOBXFL` 按 `USUBJID + MOTESTCD + MOLOC + MOLAT` 分组，取 `MODTC < RFXSTDTC` 的最后非缺失值置 `Y`；`MOBLFL` 按 SAP 基线定义置 `Y`，同组一般只有一条。
11. **日期与 `MODY`**：`MODTC` 是检查日期；`MODY = MODTC - RFSTDTC`，无 0，日期不完整不计算。
12. **与操作关联**：若同时收集了 PR（如内镜、影像操作），用 `MOLNKID` 或 [[RELREC_记录关系]] 关联；若没收集 PR，只交 MO 即可，不必硬造 PR。
13. **与设备关联**：使用 DI/DU 记录影像设备时，`MOREFID` 与 `DUGRPID` 做 RELREC（原文示例），把形态结果绑到具体设备参数。
14. **不要用 MO 做肿瘤追踪**：病灶识别/测量走 TU/TR；MO 只做“顺带发现的形态”。
15. **旧数据迁移**：以前放 SC 的“Eye Color”等形态特征，v3.3 起应映射为 MO 的 test；迁移时注意 `MOTESTCD` 自定义 codelist 的一致性。

---

## 5. 与其他域的关系

- **与 [[DM_人口学]]**：`USUBJID`、`STUDYID` 一致；`MODY`、`VISITDY`、`EPOCH` 以 `RFSTDTC` 为基准；`MOLOBXFL` 以 `RFXSTDTC` 为界。
- **与 [[PR_操作与程序]]**：形态结果常来自某项操作（内镜、影像、穿刺）。操作信息放 PR，形态结果放 MO；两者用 `MOLNKID` 或 [[RELREC_记录关系]] 关联。若只收集了形态结果、没收集操作，PR 可以不建。
- **与 [[CV_心血管系统发现]] / [[MK_肌肉骨骼系统发现]] / [[NV_神经系统发现]] / [[OE_眼科检查]] / [[RE_呼吸系统发现]] / [[UR_泌尿系统发现]] / [[RP_生殖系统发现]]**：这些是按身体系统划分的 Findings 域，v3.4 起承接原 MO 的形态学结果（RP 承接生殖系统形态学发现）。v3.3 中它们与 MO 并存；**v3.4 中 MO 已退役，只剩这些身体系统域**，迁移时按解剖部位/系统归入对应域。
- **与 [[TU_肿瘤识别]] / [[TR_肿瘤结果]]**：肿瘤病灶的识别与测量走 TU/TR，不用 MO。
- **与 [[SC_受试者特征]]**：受试者固有形态特征（如眼色）在旧版本放 SC，v3.3 起按 MO 处理；迁移时不要重复放两处。
- **与 DI/DU（器械标识/器械使用）**：影像设备参数放 DI/DU，形态测量放 MO，二者用 `MOREFID`↔`DUGRPID` 做 RELREC。
- **与 [[SUPP_补充限定]]**：MO 没有标准变量承载的细节（如影像序列号、读片软件、额外方法学）放 SUPP--。
- **与 [[RELREC_记录关系]]**：MO 与 PR、DU、TU 等需要精确配对时使用；能靠 `MOREFID`/`MOLNKID` 唯一对应时可不建。

---

## 6. 完整示例记录（v3.3 历史示例）

> **注意**：下表是 **v3.3 的 MO 历史示例**，只用于帮助理解旧数据长什么样；v3.4 项目不能按此提交 `mo.xpt`。迁移时应把脑部形态学结果改放到 [[NV_神经系统发现]] 等对应身体系统域。

下面演示一名受试者（`ABC-001-001`）在筛查期做脑部 MRI 的 5 条形态学记录：总体解释、全脑体积、左/右海马体积、脑室体积。

| STUDYID | DOMAIN | USUBJID | MOSEQ | MOREFID | MOTESTCD | MOTEST | MOORRES | MOORRESU | MOSTRESC | MOSTRESN | MOSTRESU | MOLOC | MOLAT | MOMETHOD | MOEVAL | VISITNUM | VISIT | MODTC | MODY |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| ABC-001 | MO | ABC-001-001 | 1 | IMG-0001 | INTP | Interpretation | NORMAL | | NORMAL | | | BRAIN | | MRI | INVESTIGATOR | 1 | SCREENING | 2024-02-25 | -5 |
| ABC-001 | MO | ABC-001-001 | 2 | IMG-0001 | VOLUME | Volume | 1200 | mL | 1200 | 1200 | mL | BRAIN | | MRI | | 1 | SCREENING | 2024-02-25 | -5 |
| ABC-001 | MO | ABC-001-001 | 3 | IMG-0001 | VOLUME | Volume | 2725 | mL | 2725 | 2725 | mL | HIPPOCAMPUS | LEFT | MRI | | 1 | SCREENING | 2024-02-25 | -5 |
| ABC-001 | MO | ABC-001-001 | 4 | IMG-0001 | VOLUME | Volume | 2685 | mL | 2685 | 2685 | mL | HIPPOCAMPUS | RIGHT | MRI | | 1 | SCREENING | 2024-02-25 | -5 |
| ABC-001 | MO | ABC-001-001 | 5 | IMG-0001 | VOLUME | Volume | 7505 | mL | 7505 | 7505 | mL | BRAIN VENTRICLE | | MRI | | 1 | SCREENING | 2024-02-25 | -5 |

**这个例子在演示什么**：

- 行 1：总体解释 `NORMAL` 是定性结果，只到 `MOSTRESC`，`MOSTRESN` 为空；`MOEVAL=INVESTIGATOR` 因为这是主观判读。
- 行 2–5：同一影像（`MOREFID=IMG-0001`）的多个部位体积，用 `MOLOC` 区分；海马是成对结构，用 `MOLAT` 区分左右。
- 数值体积同时有 `MOORRES`、`MOSTRESC`、`MOSTRESN`，单位 `mL`。
- `MODTC=2024-02-25`、`RFSTDTC=2024-03-01`，故 `MODY=-5`（给药前）。
- 注意：本表 `MOTESTCD`/`MOTEST` 是项目自定义值，因为 v3.3 的 MO CT 已被移除。

---

## 7. 常见错误与 Pinnacle 21 常报问题

1. **v3.4 项目仍提交 MO**：v3.4 已退役 MO，P21 会报“domain 不在该 IG 版本”。应改用 CV/MK/NV/OE/RE/UR/RP 等身体系统域。
2. **同一研究混用 MO 与身体系统域**：同一类形态结果一半在 MO、一半在 CV/RE，审阅者无法汇总。项目开始前就要定好边界。
3. **把肿瘤病灶放进 MO**：原文明确 MO 不用于主要兴趣的病灶/肿瘤追踪，应走 TU/TR。
4. **`MOTESTCD` 超过 8 字符或含非法字符**：如 `LEFT_VENTRICLE_VOLUME`。
5. **`MOTEST` 超过 40 字符**。
6. **`MOTESTCD`/`MOTEST` 在 define 中没有自定义 codelist**：因为 CDISC 已移除 MO 的 CT，项目必须自己声明，否则 P21/审阅者无法验证。
7. **成对器官缺 `MOLAT`**：左/右肾、左/右海马出现两条同 `MOTESTCD`/同 `MOLOC` 的记录却无法区分。
8. **定性结果塞进 `MOSTRESN`**：`NORMAL`、`ABNORMAL` 进入数值变量。
9. **`MOSTAT=NOT DONE` 但 `MOORRES` 有值**：状态与结果矛盾。
10. **派生体积没标 `MODRVFL=Y`**：审阅者无法区分实测与立体学估算。
11. **`MODY` 出现 0 或日期不完整硬算**：`MODTC=RFSTDTC` 应为 1。
12. **`MOXFN` 填了业务编号**：`MOXFN` 是文件路径，业务编号应放 `MOREFID`。
13. **`MOREFID` 与 DU 的 RELREC 关联键错**：原文示例用 `MOREFID=DUGRPID`，不是随意拼接。
14. **把功能指标放进 MO**：如射血分数、肺活量；这些应进对应身体系统/功能域。
15. **旧 SC 数据迁移重复**：眼色等特征既留在 SC 又进了 MO。
16. **`MOPOS` 滥填**：与测量无关时填体位，反而造成噪音。

---

## 8. v3.4 与 v3.3 差异（对照）

**v3.4 基线**：SDTMIG v3.4 的 Findings 域清单中**没有 MO**。`mo.xpt` 不是 v3.4 的标准数据集，v3.4 项目不得提交；本笔记第 2–6 节的 MO 结构、44 个变量和示例，全部是 **v3.3 的历史表**，只用于读旧数据/做迁移。

| 变化 | v3.3 | v3.4 | 影响 |
|---|---|---|---|
| 域是否存在 | 存在，可作为形态学发现域 | **已退役（decommission），不存在** | v3.4 项目不得建 `mo.xpt`；P21 会报“域不在该 IG 版本” |
| 引入/退役时间 | v3.2 引入，v3.3 沿用 | v3.4 正式退役 | 旧数据仍可读；新项目必须迁移 |
| 形态学发现去向 | MO 与身体系统域并存，可二选一 | 按解剖部位/系统迁入 **CV、MK、NV、OE、RE、UR、RP** 等身体系统域 | 迁移的核心工作：按器官/系统确定目标域 |
| `MOTESTCD`/`MOTEST` CT | 因退役决定，CDISC CT 已移除，需申办方自定义 | 不再有 MO 的 CT | 迁移时把自定义 test 映射到目标域的 `--TESTCD`/`--TEST` |
| 变量表 | 44 个变量（本笔记第 3 节） | 不可用 | 保留本表只为读旧 define；不能照搬到新域 |

**MO 的来龙去脉**：MO 在 **SDTMIG v3.2 引入**。SDS 团队最初想把“形态（morphology）”与“生理/功能（physiology）”拆成两套域：形态进 MO，功能进各身体系统域。后来发现真实数据里二者很难分开（例如心脏“壁厚”是形态，“射血分数”是功能，却常在同一次超声里产生），拆开既费劲又没什么额外价值。于是 CDISC 决定**扩展身体系统域，使其同时覆盖形态与生理**，并废弃 MO。v3.3 是“MO 与身体系统域并存”的过渡版本；**v3.4 完成退役，只剩身体系统域**。

**迁移去向（按解剖部位/系统，不按检查方法）**：

- 心血管形态/测量 → [[CV_心血管系统发现]]；
- 肌肉骨骼形态/测量 → [[MK_肌肉骨骼系统发现]]；
- 神经/脑形态/测量 → [[NV_神经系统发现]]；
- 眼科形态/测量 → [[OE_眼科检查]]；
- 呼吸系统形态/测量 → [[RE_呼吸系统发现]]；
- 泌尿系统形态/测量 → [[UR_泌尿系统发现]]；
- **生殖系统形态/测量 → [[RP_生殖系统发现]]**（本教程新增的 RP 域）；
- 肿瘤/病灶的识别与测量仍走 [[TU_肿瘤识别]] / [[TR_肿瘤结果]]，不要因为 MO 退役就塞进身体系统域；
- 如果 v3.4 的 IG 没有覆盖某解剖部位的身体系统域，允许使用**自定义身体系统域**（custom body system-based domain），命名和变量集遵循 Findings 一般规则并在 define 中说明；**不要因为“没有现成域”就退回 MO**，v3.4 已不提供 MO。

**从 3.3 升级到 3.4 的动作**：

1. **盘点旧 MO 数据**：列出所有 `MOTESTCD`、`MOLOC`、`MOLAT`、`MOMETHOD`、`MOORRES` 等，按解剖部位/系统分组。
2. **确定目标域**：按上表把每条形态学发现映射到 CV/MK/NV/OE/RE/UR/RP 或自定义身体系统域；肿瘤相关转 TU/TR。
3. **重命名变量**：`MOTESTCD`→目标域 `--TESTCD`、`MOTEST`→`--TEST`、`MOORRES`→`--ORRES`、`MOSTRESC`→`--STRESC`、`MOSTRESN`→`--STRESN`、`MOSTRESU`→`--STRESU`、`MODTC`→`--DTC`、`MODY`→`--DY`；`MOLOC`/`MOLAT`/`MOMETHOD` 是否能在目标域保留，要用目标域 v3.4 IG 表核对（例如 RP 的 36 变量表就没有 `RPLOC`/`RPLAT`/`RPMETHOD`，不能原样改名）。
4. **重做 CT**：把 MO 的自定义 `MOTESTCD` 映射到目标域的标准 CT；无法映射的扩展值在 define 中声明。
5. **更新 define 与 P21**：删除 MO 数据集定义，`SDTMIGVER = 3.4`、`SDTMVER = 2.0`，按目标域重跑 P21；确认不再出现 `mo.xpt` 和 `MO*` 变量。
6. **保留可追溯性**：迁移前后用 RELREC 或映射表记录“旧 MO 记录 → 新域记录”的对应关系，便于审阅和回溯。

全项目级差异见 [[10_版本差异_v3.3与v3.4]]；升级时 MO 是必须做迁移方案的重点域之一。

---

## 相关笔记

- [[00_SDTM教程总索引]]
- [[03_域的分类与数据集结构]]
- [[04_变量角色与Core属性]]
- [[05_变量命名与派生规则]]
- [[06_日期时间与ISO8601]]
- [[07_受控术语与编码]]
- [[10_版本差异_v3.3与v3.4]]
- [[PR_操作与程序]]
- [[CV_心血管系统发现]]
- [[MK_肌肉骨骼系统发现]]
- [[NV_神经系统发现]]
- [[OE_眼科检查]]
- [[RE_呼吸系统发现]]
- [[UR_泌尿系统发现]]
- [[RP_生殖系统发现]]
- [[TU_肿瘤识别]]
- [[TR_肿瘤结果]]
- [[SC_受试者特征]]
- [[DM_人口学]]
- [[SUPP_补充限定]]
- [[RELREC_记录关系]]
- [[09_DefineXML与Pinnacle21]]
