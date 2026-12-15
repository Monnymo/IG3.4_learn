---
title: PR 操作与程序（Procedures）
tags:
  - SDTM
  - SDTMIG34
  - 干预类
  - PR
category: 干预类域
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
related:
  - "[[00_SDTM教程总索引]]"
  - "[[DM_人口学]]"
  - "[[EX_暴露]]"
  - "[[CM_合并用药]]"
  - "[[AG_操作剂]]"
  - "[[SUPP_补充限定]]"
  - "[[RELREC_记录关系]]"
created: 2026-12-06
---

# PR 操作与程序（Procedures）

> 一句话：PR 记录**对受试者实施的、具有诊断/预防/治疗/姑息目的的医疗操作或程序**——手术、内镜、活检、放疗、影像检查等“做了什么”，而不是“查出什么结果”。
>
> 读者定位：零基础。读完能看懂 PR 的 spec、知道手术/操作为什么和检查结果分域、能判断一条记录该进 PR 还是发现类域、能处理放疗剂量与部位、能理解 PR 与 AG 的配合。
> 版本：SDTMIG v3.4（对应 SDTM v2.0）。

分类：干预类域 ｜ 总索引：[[00_SDTM教程总索引]] ｜ 相关：[[AG_操作剂]]、[[EX_暴露]]、[[CM_合并用药]]、[[RELREC_记录关系]]

---

## 1. 用途与适用场景

PR（Procedures）属于 **Interventions（干预类）** 域，定义是“**interventional activity intended to have diagnostic, preventive, therapeutic, or palliative effects**”——为诊断、预防、治疗或姑息目的而实施的干预性活动。翻成大白话：**医生对受试者“做的事”**。

IG 给了几类典型程序：

- **疾病筛查**：乳腺钼靶（mammogram）、宫颈涂片（pap smear）。
- **内镜检查**：关节镜、诊断性/治疗性结肠镜、诊断性/治疗性腹腔镜。
- **诊断性检查**：羊膜穿刺、活检、导管插入、皮肤血氧测定、指尖采血、荧光光度测定、影像技术（DXA、CT、MRI）、静脉采血、肺功能检查、皮肤试验、负荷试验、鼓室压测定。
- **治疗性操作**：消融治疗、导管插入、冷冻治疗、机械通气、光疗、放疗、热疗。
- **外科手术**：根治性/诊断性/姑息性/治疗性/预防性手术、切除、支架置入、子宫切除、输卵管结扎、植入。

**什么时候用 PR：**

- 受试者接受了手术、内镜、活检、放疗、影像检查等**操作本身**。
- 需要记录操作的**起止时间、部位、剂量（如放疗 Gy）、途径**。
- 需要表达“某次操作是否发生”（`PROCCUR`，`Y`/`N`）。

**什么时候不用 PR：**

- **操作/检查得到的结果**（血压、心率、化验值、影像所见）不进 PR，进各自的 Findings 域（[[VS_生命体征]]、[[LB_实验室检查]]、[[EG_心电图检查]]、[[RE_呼吸系统发现]] 等）。
- **操作中使用的药物/制剂**（造影剂、麻醉剂、支气管扩张剂）不进 PR，进 [[AG_操作剂]]。
- 手术等操作作为**不良事件**记录时进 [[AE_不良事件]]；作为**病史**（入组前做过）可进 [[MH_病史]]（是否进 PR 取决于方案是否把“既往操作”作为研究数据收集）。
- 操作导致受试者**住院/就诊**，进 [[HO_医疗接触]]。
- 试验用药给药本身不是“操作”，进 [[EX_暴露]]（除非方案把“给药”定义为一次 procedure，这属于少见情形）。

> **零基础提示：PR 和 Findings 到底怎么分？**
> PR 记“**做了什么事**”，Findings 记“**查出了什么**”。
> 例：受试者做了 24 小时动态心电图（Holter）。**Holter 监测这件事**（起止时间）进 PR；**Holter 测出的最小心率/最大心率/平均心率**进 EG（心电图发现）。两者可通过 `PRLNKID`/`EGLNKID` 在 RELREC 中关联。
> 同理，活检（biopsy）是 PR，活检组织的病理所见进 MI（显微镜发现）。

### 1.1 四个典型场景

**场景一：门诊小手术。** 如拔智齿、骨折复位。PR 记 `PRTRT`、`PRSTDTC`/`PRENDTC`，若同日完成则起止相同；`PRCAT = SURGERY`，`PRINDC` 写医学指征。

**场景二：放疗。** `PRTRT = External beam radiation therapy`，`PRDOSE = 70`、`PRDOSU = Gy`、`PRLOC = BREAST`、`PRLAT = RIGHT`，起止跨多日。不同部位、不同剂量要分行。

**场景三：诊断性检查/监测。** 如 24 小时 Holter、内镜、影像。PR 只记“做了这个检查、什么时候做的”；测出的心率、影像所见进 EG/RE 等 Findings 域，用 `PRLNKID` 关联。

**场景四：预指定操作清单。** 方案问“是否做过结肠镜”。`PRPRESP = Y`、`PROCCUR = Y/N`；没做也要建 `PROCCUR = N` 的记录，保留阴性结果。

四个场景的共同点：**PR 回答“医生对受试者做了什么操作”**，不回答“查出什么”。一旦把结果写进 PR，就会与 Findings 域重复，且失去标准化的结果三件套（`--ORRES`/`--STRESC`/`--STRESN`）。

---

## 2. 数据集结构

| 项目 | 内容 |
|---|---|
| 所属类别 | Interventions（干预类域） |
| 标准版本 | SDTMIG v3.4（对应 SDTM v2.0） |
| 数据集文件 | `pr.xpt` |
| 数据集 Label | Procedures |
| 结构（one record per …） | **One record per recorded procedure per occurrence per subject**（每个受试者、每次记录的操作/发生一行） |
| Key 变量 | `STUDYID, USUBJID, PRTRT, PRSTDTC`；跨域关联常用 `PRLNKID`/`PRLNKGRP` |
| 是否有 `--SEQ` | **有**，即 `PRSEQ`，Req；建议按时间顺序赋值 |
| 典型记录量级 | 每受试者数条到数十条；手术/肿瘤研究可更多 |
| 排序 | 按 `USUBJID, PRSEQ`，`PRSEQ` 按时间递增 |
| 变量前缀 | `PR` |

**“one record per procedure per occurrence” 怎么理解**：

- 同一种操作做了两次（如两次活检），建**两条** PR，`PRSEQ` 不同、`PRSTDTC` 不同。
- 一次操作涉及多个部位/多野放疗，可按收集粒度拆行，或用 `PRLOC`/`PRLAT` 表达。
- 若操作是“预指定清单 + 是否发生”，用 `PRPRESP`/`PROCCUR` 表达“问了、做没做”。

**什么进什么不进（一句话判断）**：

- 进：手术、内镜、活检、放疗、影像检查等“操作/程序”本身及其时间、部位、剂量。
- 不进：操作的结果（→Findings）、操作中用的制剂（→AG）、操作对应的 AE（→AE）、发放/回收（→DA）。

---

## 3. 变量逐个说明

按源表顺序列出**全部 45 个变量**，`Perm` 一个不省。本域 v3.4 无新增变量；`PRDOSFRQ`/`PRDOSRGM` 的角色调整见第 8 节。

### 3.1 标识类（Identifier）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| STUDYID | Study Identifier | Char | Identifier | Req | 研究编号 | 全研究统一 |
| DOMAIN | Domain Abbreviation | Char | Identifier | Req | 固定值 `PR` | 本域缩写 |
| USUBJID | Unique Subject Identifier | Char | Identifier | Req | 全研究唯一 | 与 DM 一致 |
| PRSEQ | Sequence Number | Num | Identifier | Req | 任意有效数字 | 受试者内唯一序号，建议按时间递增 |
| PRGRPID | Group ID | Char | Identifier | Perm | 自由文本 | 把一组相关记录绑在一起 |
| PRSPID | Sponsor-Defined Identifier | Char | Identifier | Perm | 自由文本 | 申办方自定义引用号，如 CRF 行号 |
| PRLNKID | Link ID | Char | Identifier | Perm | 自由文本 | 跨域一对一关联键 |
| PRLNKGRP | Link Group ID | Char | Identifier | Perm | 自由文本 | 跨域多对一关联键 |

### 3.2 主题与名称类（Topic / Synonym Qualifier）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| PRTRT | Reported Name of Procedure | Char | Topic | Req | 自由文本 | **CRF 原样的操作名称**，如 `Endoscopy`、`External beam radiation therapy` |
| PRDECOD | Standardized Procedure Name | Char | Synonym Qualifier | Perm | 词典/`*` | 词典标准名；须在 define 声明词典名与版本；无对应值时留空 |

### 3.3 分类与预指定类（Grouping / Variable / Record Qualifier）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| PRCAT | Category | Char | Grouping Qualifier | Perm | 自由文本/`*` | 操作大类，如 `SURGERY`、`RADIOTHERAPY` |
| PRSCAT | Subcategory | Char | Grouping Qualifier | Perm | 自由文本/`*` | 大类下的细分 |
| PRPRESP | Pre-specified | Char | Variable Qualifier | Perm | `(NY)`：`Y` 或空 | 该操作是否预指定 |
| PROCCUR | Occurrence | Char | Record Qualifier | Perm | `(NY)`：`Y`/`N` | 预指定操作**是否真的做了** |
| PRINDC | Indication | Char | Record Qualifier | Perm | 自由文本 | 操作的**医学指征**（为什么做） |

### 3.4 剂量与部位类（Record / Variable Qualifier）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| PRDOSE | Dose | Num | Record Qualifier | Perm | 数值 | 操作给予的剂量（如放疗 Gy）；与 `PRDOSTXT` 互斥 |
| PRDOSTXT | Dose Description | Char | Record Qualifier | Perm | 自由文本，如 `<1`、`200-400` | 非数值/范围剂量；与 `PRDOSE` 互斥 |
| PRDOSU | Dose Units | Char | Variable Qualifier | Perm | `(UNIT)`，如 `Gy`、`cGy` | `PRDOSE`/`PRDOSTOT`/`PRDOSTXT` 的单位 |
| PRDOSFRM | Dose Form | Char | Variable Qualifier | Perm | `(FRM)` | 剂型（操作中给药时可能用到） |
| PRDOSFRQ | Dosing Frequency per Interval | Char | Record Qualifier | Perm | `(FREQ)` | 操作给药频次 |
| PRDOSRGM | Intended Dose Regimen | Char | Record Qualifier | Perm | 自由文本 | 计划方案描述 |
| PRROUTE | Route of Administration | Char | Record Qualifier | Perm | `(ROUTE)` | 操作给药途径 |
| PRLOC | Location of Procedure | Char | Record Qualifier | Perm | `(LOC)`，如 `BREAST`、`PROSTATE`、`BONE` | 操作部位 |
| PRLAT | Laterality | Char | Variable Qualifier | Perm | `(LAT)`，如 `LEFT`、`RIGHT` | 偏侧性 |
| PRDIR | Directionality | Char | Variable Qualifier | Perm | `(DIR)`，如 `ANTERIOR`、`LOWER` | 方向性 |
| PRPORTOT | Portion or Totality | Char | Variable Qualifier | Perm | `(PORTOT)`，如 `ENTIRE`、`SINGLE`、`SEGMENT` | 分布/范围 |

### 3.5 时间类（Timing）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| VISITNUM | Visit Number | Num | Timing | Perm | 访视编号 | 操作发生的访视编号 |
| VISIT | Visit Name | Char | Timing | Perm | 访视名 | 访视名称 |
| VISITDY | Planned Study Day of Visit | Num | Timing | Perm | 整数 | 计划访视日 |
| TAETORD | Planned Order of Element within Arm | Num | Timing | Perm | 整数 | 操作开始所在元素的计划顺序 |
| EPOCH | Epoch | Char | Timing | Perm | `(EPOCH)` | 操作所处试验阶段 |
| PRSTDTC | Start Date/Time of Procedure | Char | Timing | Exp | ISO 8601 | 操作开始日期时间 |
| PRENDTC | End Date/Time of Procedure | Char | Timing | Perm | ISO 8601 | 操作结束日期时间 |
| PRSTDY | Study Day of Start of Procedure | Num | Timing | Perm | 整数，无 0 | 相对 `RFSTDTC` |
| PRENDY | Study Day of End of Procedure | Num | Timing | Perm | 整数，无 0 | 相对 `RFSTDTC` |
| PRDUR | Duration of Procedure | Char | Timing | Perm | ISO 8601 duration | CRF 直接收集的持续时间 |
| PRTPT | Planned Time Point Name | Char | Timing | Perm | 自由文本 | 计划时间点名称 |
| PRTPTNUM | Planned Time Point Number | Num | Timing | Perm | 数值 | `PRTPT` 的数值版 |
| PRELTM | Planned Elapsed Time from Time Point Ref | Char | Timing | Perm | ISO 8601 duration | 相对参照点的计划经过时间 |
| PRTPTREF | Time Point Reference | Char | Timing | Perm | 自由文本 | 参照点 |
| PRRFTDTC | Date/Time of Reference Time Point | Char | Timing | Perm | ISO 8601 | 参照点具体日期时间 |
| PRSTRTPT | Start Relative to Reference Time Point | Char | Timing | Perm | `(STENRF)` | 开始相对参照时点（由 `PRSTTPT` 定义）的前后 |
| PRSTTPT | Start Reference Time Point | Char | Timing | Perm | ISO 8601 或文字 | 上述参照时点 |
| PRENRTPT | End Relative to Reference Time Point | Char | Timing | Perm | `(STENRF)` | 结束相对参照时点（由 `PRENTPT` 定义）的前后 |
| PRENTPT | End Reference Time Point | Char | Timing | Perm | ISO 8601 或文字 | 上述参照时点 |

### 3.6 补充：最易混的几组

- **`PRTRT` vs `PRDECOD`**：`PRTRT` 是 CRF 原样，`PRDECOD` 是词典标准名；二者不是“重复”，来源不同。
- **`PRDOSE` vs `PRDOSTXT`**：数值 vs 文本/范围，互斥。
- **`PRLOC`/`PRLAT`/`PRDIR`/`PRPORTOT`**：部位、偏侧、方向、范围，四个维度，不要混成一个“部位”字段。
- **`PRINDC` vs 补充限定 `PRREAS`**：`PRINDC` 只装**医学指征**（让治疗变得可取的医学状况）；若原因是“非医学指征”（如为了排查骨折而拍 X 光），应放 SUPPPR 的 `PRREAS`，不要硬塞 `PRINDC`。
- **`PRSTDTC` vs `PRENDTC`**：`PRSTDTC` 是 Exp（必须有列且有值），`PRENDTC` 是 Perm（可空）。时点操作可两者相同或 `PRENDTC` 空（与 EX 的“复制”规则不同，PR 没有强制复制要求，但项目常同填）。

---

## 4. 关键派生规则

1. **记录何时创建**：凡收集到“受试者接受了某个操作/程序”，就建一条 PR。**所有收集到的操作都进 PR**，不论生理效应是肉眼可见还是显微镜级。
2. **`PRTRT` 只写操作名**：不要把部位、剂量写进 `PRTRT`；部位进 `PRLOC`，剂量进 `PRDOSE`/`PRDOSU`。
3. **PR 与 `--METHOD` 的边界**（IG 重要规则）：
   - 若收集了**时间（起止/时长）**，或收集了 `PROCCUR` 这类“是否发生/未做”的指示 → **应建 PR 记录**。
   - 若**只收集了某操作的结果** → Findings 域的 `--METHOD`（如 `EGMETHOD`）可能已足够，关联的 PR 可选。
   - 是否同时用 `--METHOD` 和 PR 表达同一操作，由申办方决定。
4. **操作结果进 Findings**：活检 → PR，病理所见 → MI；Holter → PR，心率 → EG；影像 → PR，影像所见 → 相应 Findings 域。不要把它们混进 PR。
5. **`PRINDC` 只放医学指征**：如“疑似骨折”拍 X 光，这属于“原因”而非“医学指征”，应放 SUPPPR 的 `PRREAS`；`PRINDC` 留给“让治疗变得可取的医学状况”。
6. **放疗剂量与部位**：用 `PRDOSE` + `PRDOSU`（如 `70 Gy`、`300 cGy`）+ `PRLOC`/`PRLAT` 表达；不同部位/不同剂量要分行。
7. **预指定清单**：`PRPRESP = Y` 表示该操作在清单中；`PROCCUR = Y/N` 表示做/没做。非预指定操作的 `PROCCUR` 应为空。问题没答时 `PROCCUR` 留空，原因放 SUPPPR 或数据管理说明。
8. **日期与部分日期**：`PRSTDTC`/`PRENDTC` 用 ISO 8601；部分日期不补全。
9. **研究日**：`PRSTDY`/`PRENDY` 按 `PRSTDTC`/`PRENDTC - RFSTDTC` 计算，无 0；日期不完整不计算。
10. **`PRDUR` 只在 CRF 直接收集时填**：能用起止日期算的，不填。
11. **与 AG 的配合**：操作中给了制剂，PR 记操作、AG 记制剂；两者可用 `--LNKID`/`--LNKGRP` 或 RELREC 关联（如可逆性试验：AG 记沙丁胺醇，RE 记肺功能，PR 记可选的“支气管扩张试验”）。
12. **多值处理**：一次操作涉及多部位、多野，按 IG 4.2.8.3 拆行或用 SUPP，不要在一格里堆多个部位。

### 4.1 放疗等“剂量型操作”的特殊考虑

多数操作没有“剂量”，但放疗是例外。放疗的 `PRDOSE` 通常指**总剂量**（如 70 Gy），`PRDOSU` 用 `(UNIT)` 的 `Gy`/`cGy`，`PRLOC`/`PRLAT`/`PRPORTOT` 描述照射部位与范围。若一个疗程分多次照射，可以按“整个疗程一条”记总剂量，也可以按“每次一条”记分次剂量，取决于分析需求；无论哪种，都要在 define 说明 `PRDOSE` 是总量还是单次量。不同靶区、不同剂量必须分行，不能把“乳腺 70 Gy + 骨 30 Gy”塞进一条。放疗过程中若发生剂量调整，应像 EX 一样按变化切开，并在新记录上说明原因（可用 SUPPPR 补充说明）。

同理，内镜、手术等操作若有“术中给药”“术中输血”等信息，也不要塞进 PR 的剂量变量；应进 AG（给药）或相应的干预/发现域。PR 的剂量变量只为“操作本身带剂量”的场景（放疗、局部给药操作）保留。若同一疗程既有总剂量又有分次剂量，建议只保留一种口径，避免同一事实两种表达。

---

## 5. 与其他域的关系

- **与 [[AG_操作剂]]**：**最紧密的一对**。PR 记操作本身，AG 记操作/检查中使用的制剂（造影剂、麻醉剂、支气管扩张剂、过敏原）。二者常成对出现，用 `--LNKID`/`--LNKGRP` 或 RELREC 关联。
- **与 [[DM_人口学]]**：`USUBJID` 一致；`PRSTDY`/`PRENDY` 以 `DM.RFSTDTC` 为基准。
- **与 [[EX_暴露]]**：试验药给药进 EX；操作进 PR。若某操作本身就是“给药操作”，按方案定义分域，避免重复。
- **与 [[CM_合并用药]]**：操作中用治疗性药物进 CM（如检查前的短效支气管扩张剂，若为治疗目的）；操作本身仍在 PR。
- **与 Findings 各域**：操作的结果进 LB/EG/RE/MI/VS 等；PR 与这些域的记录关系用 `--LNKID`/RELREC 描述（如 PR↔EG、PR↔MI）。
- **与 [[AE_不良事件]]**：操作本身若作为 AE 记录（如“手术并发症”），进 AE；操作导致的 AE 与 PR 可通过 RELREC 关联。
- **与 [[MH_病史]]**：入组前做过的操作，若方案作为病史收集，进 MH；若作为研究期操作收集，进 PR。
- **与 [[HO_医疗接触]]**：操作导致的住院/就诊进 HO。
- **与 [[SUPP_补充限定]]（SUPPPR）**：非医学指征的操作原因（`PRREAS`）等非标信息放 SUPPPR。
- **与 [[RELREC_记录关系]]**：PR↔EG、PR↔MI、PR↔AG 等记录级关系用 RELREC。

---

## 6. 完整示例记录

下面演示受试者 `ABC-001-001` 的 6 条 PR，覆盖：门诊小手术、放疗（带剂量/部位/偏侧）、Holter 监测、活检、预指定操作“做了”、预指定操作“没做”。

| STUDYID | DOMAIN | USUBJID | PRSEQ | PRTRT | PRCAT | PRPRESP | PROCCUR | PRINDC | PRDOSE | PRDOSU | PRLOC | PRLAT | VISITNUM | PRSTDTC | PRENDTC | PRSTDY | PRENDY |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| ABC-001 | PR | ABC-001-001 | 1 | Wisdom Teeth Extraction | SURGERY | | | TOOTH IMPACTION | | | MOUTH | | 1 | 2024-03-02 | 2024-03-02 | 2 | 2 |
| ABC-001 | PR | ABC-001-001 | 2 | External beam radiation therapy | RADIOTHERAPY | | | BREAST CANCER | 70 | Gy | BREAST | RIGHT | 3 | 2024-03-15 | 2024-04-08 | 15 | 39 |
| ABC-001 | PR | ABC-001-001 | 3 | 24-HOUR HOLTER MONITOR | CARDIAC MONITORING | | | PALPITATIONS | | | CHEST | | 4 | 2024-03-20T08:00 | 2024-03-21T09:45 | 20 | 21 |
| ABC-001 | PR | ABC-001-001 | 4 | Liver Biopsy | DIAGNOSTIC PROCEDURE | | | ABNORMAL LIVER FUNCTION | | | LIVER | | 5 | 2024-04-02 | 2024-04-02 | 33 | 33 |
| ABC-001 | PR | ABC-001-001 | 5 | Endoscopy | DIAGNOSTIC PROCEDURE | Y | Y | GASTRIC ULCER | | | STOMACH | | 6 | 2024-04-10 | 2024-04-10 | 41 | 41 |
| ABC-001 | PR | ABC-001-001 | 6 | Colonoscopy | DIAGNOSTIC PROCEDURE | Y | N | | | | COLON | | 6 | | | | |

**这个例子在演示什么：**

- 行 1：门诊小手术，起止同日，`PRCAT = SURGERY`，`PRINDC` 写医学指征。
- 行 2：放疗，`PRDOSE = 70`、`PRDOSU = Gy`、`PRLOC = BREAST`、`PRLAT = RIGHT`，跨多日。
- 行 3：Holter 监测，只记操作本身（起止 8:00~次日 9:45）；测得的心率结果应在 EG 域，用 `PRLNKID` 关联。
- 行 4：肝活检，操作本身进 PR；病理所见进 MI。
- 行 5：预指定操作“胃镜”，做了（`PROCCUR = Y`）。
- 行 6：预指定操作“结肠镜”，没做（`PROCCUR = N`），所以 `PRSTDTC` 为空。

配套的 RELREC（PR 与 EG 的 Holter 关联）：

| RDOMAIN | USUBJID | IDVAR | IDVARVAL | RELTYPE | RELID |
|---|---|---|---|---|---|
| PR | ABC-001-001 | PRSEQ | 3 | ONE | 1 |
| EG | ABC-001-001 | EGSEQ | 1 | MANY | 1 |

---

## 7. 常见错误与 Pinnacle 21 常报问题

PR 的错误多为“边界错”和“结构错”两类。边界错是把结果、制剂、AE 写进 PR；结构错是缺少 Req 变量、日期不完整、`PROCCUR` 与执行数据矛盾。前者靠理解 PR 的定义解决，后者靠 P21 加人工核对解决。

1. **把操作结果写进 PR**：如把“心率 75 次/分”写进 PR，应进 EG；PR 只记操作本身。
2. **把造影剂/麻醉剂写进 PR**：应进 AG；PR 只记操作。
3. **`PRTRT` 为空**：`PRTRT` 是 Req，P21 常见提示大意是“Required variable PRTRT is missing”。
4. **`PRTRT` 里塞了部位/剂量**：应拆到 `PRLOC`/`PRDOSE`/`PRDOSU`。
5. **`PRDOSE` 与 `PRDOSTXT` 同时有值**：互斥，P21 常见提示大意是“PRDOSE and PRDOSTXT should not both be populated”。
6. **`PRSTDTC` 为空**：`PRSTDTC` 是 Exp，缺失会导致 `PRSTDY` 无法计算、审阅者无法定位操作时间。
7. **`PRENDTC` 早于 `PRSTDTC`**：逻辑错误，P21 常见提示大意是“PRENDTC is before PRSTDTC”。
8. **日期非 ISO 8601 或强行补全**：`2024/03/02`、`02-MAR-2024`，或把 `2024-03` 补成 `2024-03-01`。
9. **`PRSTDY`/`PRENDY` 出现 0 或算错**：操作当天应为 1。
10. **`PRSEQ` 重复**：同一受试者内不唯一。
11. **`PROCCUR = N` 却填了日期/剂量**：没做的事不应有执行时间与剂量（除非收集了“计划时间”，那应走 `PRTPT` 等）。
12. **非预指定操作填了 `PROCCUR`**：非预指定操作的 `PROCCUR` 应为空。
13. **`PRINDC` 装了“非医学原因”**：如“为排查骨折”，应放 SUPPPR 的 `PRREAS`。
14. **多部位硬塞一格**：`PRLOC = "LIVER; LUNG"`，不符合单值要求。
15. **`PRDECOD` 有值但 define 没声明词典**：编码不可追溯。

---

## 8. v3.4 与 v3.3 差异（对照）

**v3.4 基线**：PR 在 SDTMIG v3.4（对应 SDTM v2.0）中仍属 Interventions 域，结构为 one record per recorded procedure per occurrence per subject，共 45 个变量；Key 为 `STUDYID, USUBJID, PRTRT, PRSTDTC`。

| 变化 | v3.3 | v3.4 | 影响 |
|---|---|---|---|
| 变量集 | 45 | 45 | 无增删 |
| 角色 | `PRDOSFRQ`、`PRDOSRGM` 为 Variable Qualifier | 均为 Record Qualifier | 角色分类修正，变量含义不变 |
| ROUTE 角色 | 元数据曾标为 Variable Qualifier | 按 v3.4 勘误为 Record Qualifier | 以 Record Qualifier 提交 |
| 旧教程误列 | 曾出现 `PRSTAT`/`PRREASND` | 标准变量表无此二者 | 未做/未答统一用 `PROCCUR` 表达 |
| 结构/CT | 同一结构 | 结构、Key 不变；CT 版本随 IG 升级 | 需按 3.4 CT 与 define 声明 |

**从 3.3 升级到 3.4 的动作**：define 声明 `SDTMIGVER = 3.4`、`SDTMVER = 2.0`；将 `PRDOSFRQ`、`PRDOSRGM`、`PRROUTE` 的 Role 改为 Record Qualifier；删除 `PRSTAT`/`PRREASND` 相关写法，改用 `PROCCUR`；复核 `(LOC)`/`(LAT)`/`(DIR)`/`(PORTOT)` 的 CT 版本与 `PRDECOD` 词典声明。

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
- [[CM_合并用药]]
- [[AG_操作剂]]
- [[AE_不良事件]]
- [[MH_病史]]
- [[HO_医疗接触]]
- [[SUPP_补充限定]]
- [[RELREC_记录关系]]
- [[09_DefineXML与Pinnacle21]]
- [[10_版本差异_v3.3与v3.4]]
