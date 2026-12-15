---
title: CV 心血管系统发现（Cardiovascular System Findings）
tags:
  - SDTM
  - SDTMIG34
  - 发现类
  - CV
category: 发现类域
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
related:
  - "[[00_SDTM教程总索引]]"
  - "[[EG_心电图检查]]"
  - "[[VS_生命体征]]"
  - "[[LB_实验室检查]]"
  - "[[PR_操作与程序]]"
  - "[[SUPP_补充限定]]"
created: 2026-12-06
---

# CV 心血管系统发现（Cardiovascular System Findings）

> 一句话：CV 装的是“**心脏、血管、淋巴管在形态和功能上被看到/测到的发现**”——主动脉有没有动脉瘤、瓣膜结构如何、血管直径多少、射血分数多少；它**不装**心电图波形（[[EG_心电图检查]]）、不装血压脉搏（[[VS_生命体征]]）、不装肌钙蛋白（[[LB_实验室检查]]）。
>
> 读者定位：零基础。读完能看懂 CV 的 spec、能用 `CVLOC` 把“胸主动脉/肾上/肾下”分清楚、能判断一条心血管数据该进 CV 还是 EG/VS/LB/PR。
> 版本：SDTMIG v3.4（对应 SDTM v2.0）；与 v3.3 的差异见第 8 节。

分类：发现类域 ｜ 总索引：[[00_SDTM教程总索引]] ｜ 相关：[[EG_心电图检查]]、[[VS_生命体征]]、[[LB_实验室检查]]、[[PR_操作与程序]]、[[SUPP_补充限定]]

---

## 1. 用途与适用场景

CV 是 **Findings（发现类）** 域。IG 的定义是：包含与**心血管系统**（心脏、血管和淋巴管）相关的**生理学与形态学发现**。数据集标签为 Cardiovascular System Findings，规范表标注 Version 1.0，结构是“每个受试者、每次访视、每个时点、每个发现/结果一行”。

IG 的 Assumption 特别强调了一句：**CV 用来表示心血管诊断性检查的结果与发现；检查“怎么做的”这类操作过程信息，如果采集了，应提交到 Procedure 域（PR）**。这句话是 CV 与 PR 分工的核心。

一条 CV 记录通常回答：

1. **发现了什么**：`CVTESTCD`/`CVTEST`（如 `ANEURIND` / `Aneurysm Indicator`）；
2. **结果是什么**：`CVORRES` → `CVSTRESC`（`Y`/`N`、`CLASS A`、`REDUCED`、`2.18`）；
3. **在哪个解剖位置**：`CVLOC`（`THORACIC AORTA`、`AORTIC VALVE ANNULUS`），必要时 `CVLAT`/`CVDIR`；
4. **用什么方法看到的**：`CVMETHOD`（`TRANSTHORACIC ECHOCARDIOGRAPHY`、`MRI`、`CT SCAN`）；
5. **什么时候看到的**：`CVDTC`/`CVDY`/`VISITNUM`。

**什么时候用 CV**：

- 超声心动图的结构与功能判读：主动脉瘤/夹层指示、瓣膜结构（`NCVALTYP`）、瓣环径线（`MNDIAEVS`/`MJDIAEVS` 等）、心腔大小、收缩功能。
- 血管影像（CTA/MRA/血管超声）的发现：动脉瘤、狭窄、扩张、血栓。
- 心导管/造影的判读结果（如“罪犯血管狭窄程度”）。
- 心脏 MRI 的形态学/功能参数。
- 体检中听到的心脏杂音、颈动脉杂音，若按项目约定作为心血管系统发现记录（多数项目仍放 [[PE_体格检查]]，需在 spec 中统一）。
- 多项相关发现同属一个结构/一次检查时，用 `CVGRPID` 分组。

**什么时候不用 CV**：

| 数据 | 应该去 | 原因 |
|---|---|---|
| 12 导联心电图的波形、心率、PR/QRS/QT/QTc 间期、整体判读 | [[EG_心电图检查]] | 电生理检查有专用域，CV 不重复 |
| 血压、脉搏、体温、体重 | [[VS_生命体征]] | 常规生命体征 |
| 肌钙蛋白、BNP/NT-proBNP、CK-MB、血脂 | [[LB_实验室检查]] | 样本分析结果 |
| 超声/造影这个“操作”本身（探头、造影剂、设备、操作者） | [[PR_操作与程序]] | 过程信息进 PR，用 RELREC 关联结果 |
| 心肌梗死、心力衰竭、房颤等诊断 | [[MH_病史]] / [[AE_不良事件]] / [[CE_临床事件]] | 诊断/事件，不是检查发现 |
| 心血管器械（支架、起搏器、瓣膜）的标识 | [[DI_器械标识]] | 器械身份信息 |
| 肿瘤治疗的疗效判读（如心脏超声用于心脏毒性监测的“EF 下降分级”） | CV 原始值 + [[RS_疾病反应与临床分类]]/ADaM | 原始测量在 CV，分级判断在 RS 或 ADaM |
| 射血分数较基线的变化、Z 评分 | ADaM | 派生分析量 |

> **零基础提示：CV 不是“心电图域”，也不是“血压域”**
> 很多人看到“Cardiovascular”就以为心电图、血压都该进来，这是最常见的误解。SDTM 把心血管相关数据拆得很细：**电**（心电图）在 EG，**床旁基本数字**（血压/脉搏）在 VS，**血液里的标志物**在 LB，**影像/形态/功能判读**才在 CV，**操作过程**在 PR。
> 判断方法很简单：问自己“这个结果是从哪种检查来的”。12 导联心电图机打印的间期 → EG；超声医生对主动脉瓣的判读 → CV；护士量的血压 → VS；化验室出的肌钙蛋白 → LB。一个受试者可以同时在 CV、EG、VS、LB 里都有记录，这是正常的，因为它们描述的是不同检查。

---

## 2. 数据集结构

| 项目 | 内容 |
|---|---|
| 所属类别 | Findings（发现类） |
| 数据集文件 | `cv.xpt` |
| 数据集 Label | Cardiovascular System Findings |
| 结构（one record per …） | **One record per finding or result per time point per visit per subject**（每个受试者、每次访视、每个时点、每个发现/结果一行；规范表标注 Version 1.0） |
| Key 变量 | `STUDYID, USUBJID, CVTESTCD, VISITNUM, CVTPTREF, CVTPTNUM` |
| 是否有 `--SEQ` | **有**，`CVSEQ` 为 Req；IG 明确允许小数、且不必从 1 开始 |
| 典型记录量级 | 受试者数 × 检查次数 × 每次检查的发现条数。一次完整的超声心动图可能产生十几到几十条（每个结构/参数一条）；心血管结局研究常达几万行 |
| 排序 | 通常按 `USUBJID`、`VISITNUM`、`CVGRPID`、`CVSEQ` 排序 |
| 变量前缀 | `CV` |
| 数据集版本声明 | `SDTMIGVER = 3.4`、`SDTMVER = 2.0`（define 中声明） |

**关于 `CVGRPID`**：IG 的示例专门演示了“胸主动脉的动脉瘤、夹层、Stanford 分型三条记录同属一次评估”，用同一个 `CVGRPID` 串起来。它的作用是让审阅者知道“这几条说的是同一件事”，但**不能替代 `CVLOC`**——位置仍要逐条写清。

**一句话判断**：这条数据是“**通过影像/超声/造影等检查看到的心血管形态或功能结果**”，进 CV；是“电生理波形/间期”进 EG；是“血压脉搏”进 VS；是“抽血测的指标”进 LB。

---

## 3. 变量逐个说明

按原文规范表顺序，共 **42 个变量**：标识 9 个、主题与分组 4 个、结果与限定 12 个、标志 5 个、时间 12 个。**全部列出，`Perm` 变量一个不省。**

### 3.1 标识类（Identifier）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| STUDYID | Study Identifier | Char | Identifier | Req | 研究编号，如 `ABC-001` | 全研究统一 |
| DOMAIN | Domain Abbreviation | Char | Identifier | Req | 固定值 `CV` | 每行都填 `CV` |
| USUBJID | Unique Subject Identifier | Char | Identifier | Req | 全研究唯一 | 必须与 [[DM_人口学]] 一致 |
| CVSEQ | Sequence Number | Num | Identifier | Req | 任意有效数字（可含小数，不必从 1 开始） | 受试者内唯一，保证唯一性与排序 |
| CVGRPID | Group ID | Char | Identifier | Perm | 自由文本 | 把同一结构/同一次评估的一组发现串起来（如胸主动脉的三条记录） |
| CVREFID | Reference ID | Char | Identifier | Perm | 自由文本 | 内部/外部引用号，如影像检查号、超声报告号 |
| CVSPID | Sponsor-Defined Identifier | Char | Identifier | Perm | 自由文本 | 申办方自定义编号，常放 CRF 预印行号 |
| CVLNKID | Link ID | Char | Identifier | Perm | 自由文本 | 与其他域记录做一对一/一对多关联的标识 |
| CVLNKGRP | Link Group | Char | Identifier | Perm | 自由文本 | 与其他域记录做多对一关联的组标识 |

> CV 的 `CVLNKID`/`CVLNKGRP` 都是 **Perm**，与 TU 的 `TULNKID`（Exp）不同。CV 的常规使用不依赖跨域链接键，只有需要把“某个发现”挂到其他域记录时才填。

### 3.2 主题与分组（Topic / Synonym / Grouping Qualifier）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| CVTESTCD | Short Name of Cardiovascular Test | Char | Topic | Req | `(CVTESTCD)`；如 `ANEURIND`、`DISECIND`、`STANFADC`、`SIZE` | 检查项短名；≤8 字符，只能字母/数字/下划线，不能以数字开头 |
| CVTEST | Name of Cardiovascular Test | Char | Synonym Qualifier | Req | `(CVTEST)`；如 `Aneurysm Indicator`、`Dissection Indicator`、`Stanford AoD Classification` | `CVTESTCD` 的全名，≤40 字符，必须成对 |
| CVCAT | Category for Cardiovascular Test | Char | Grouping Qualifier | Perm | 自由文本（无固定 CT）；如 `VALVULAR STRUCTURE, COMMON` | 类别，用于把同类的检查项归组 |
| CVSCAT | Subcategory for Cardiovascular Test | Char | Grouping Qualifier | Perm | 自由文本（无固定 CT） | `CVCAT` 的进一步细分 |

> `CVTESTCD` 的 CT 是一个“大表”，既包含定性指示（`ANEURIND` 动脉瘤指示、`DISECIND` 夹层指示），也包含分型（`STANFADC` Stanford 分型）和定量径线（`MNDIAEVS`、`MJDIAEVS`）。**同一个域里定性、定量混排是正常的**，靠 `CVORRES`/`CVSTRESC` 的写法区分。

### 3.3 结果与限定（Record Qualifier / Variable Qualifier）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| CVPOS | Position of Subject During Observation | Char | Record Qualifier | Perm | `(POSITION)`：`SUPINE`、`SITTING`、`STANDING` | 检查时受试者体位；超声/心导管常用 `SUPINE` |
| CVORRES | Result or Finding in Original Units | Char | Result Qualifier | Exp | 自由文本/数值，如 `Y`、`N`、`CLASS A`、`2.18` | 原始结果，按采集值记录 |
| CVORRESU | Original Units | Char | Variable Qualifier | Perm | `(UNIT)`：`cm`、`mm`、`%` 等 | `CVORRES` 的采集单位；定性结果可空 |
| CVSTRESC | Character Result/Finding in Std Format | Char | Result Qualifier | Exp | 标准化字符结果；受 CT 约束（`*`） | `CVORRES` 的标准化版本；`NONE`/`NEG`/`NEGATIVE` 统一成 `NEGATIVE`，`Y`/`YES` 统一成 `Y` |
| CVSTRESN | Numeric Result/Finding in Standard Units | Num | Result Qualifier | Perm | 数值 | `CVSTRESC` 的数值版；**Perm**，定性结果不需要 |
| CVSTRESU | Standard Units | Char | Variable Qualifier | Perm | `(UNIT)`：`cm`、`mm`、`%` | 标准单位，只对数值结果有意义 |
| CVSTAT | Completion Status | Char | Record Qualifier | Perm | `(ND)`：`NOT DONE` 或空 | 检查未做/尝试了但没产生结果；有结果时必须为空 |
| CVREASND | Reason Not Done | Char | Record Qualifier | Perm | 自由文本，如 `SUBJECT REFUSED`、`INADEQUATE IMAGE QUALITY` | 未做原因，与 `CVSTAT = NOT DONE` 配套 |
| CVLOC | Location Used for the Measurement | Char | Record Qualifier | Perm | `(LOC)`：`HEART`、`LEFT VENTRICLE`、`THORACIC AORTA`、`SUPRARENAL AORTA` | 解剖位置。**CV 最关键的限定变量**：同一个 `ANEURIND`，位置不同结论可能完全不同 |
| CVLAT | Laterality | Char | Variable Qualifier | Perm | `(LAT)`：`RIGHT`、`LEFT`、`BILATERAL`、`UNILATERAL` | 偏侧性，细化 `CVLOC` |
| CVDIR | Directionality | Char | Variable Qualifier | Perm | `(DIR)`：`ANTERIOR`、`LOWER`、`PROXIMAL` | 方向性，如近端/远端、前/后 |
| CVMETHOD | Method of Test or Examination | Char | Record Qualifier | Perm | `(METHOD)`：`TRANSTHORACIC ECHOCARDIOGRAPHY`、`MRI`、`CT SCAN` | 产生该结果的方法。影像类项目通常必须填，否则无法解释结果 |

> **`CVLOC` 在 CV 里几乎是“第二个主题变量”**：主动脉瘤的“有/无”必须结合位置才有意义——胸主动脉有、肾上/肾下没有，是完全不同的临床图景。IG 的示例正是用 `CVLOC` 区分 `THORACIC AORTA`、`SUPRARENAL AORTA`、`INFRARENAL AORTA`。因此 `CVLOC` 即使 Core 是 Perm，实际项目几乎都会填。

### 3.4 标志类（Record Qualifier / Variable Qualifier）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| CVLOBXFL | Last Observation Before Exposure Flag | Char | Record Qualifier | Exp | `(NY)`：`Y` 或空 | 首次暴露（`RFXSTDTC`）前最后一条非缺失记录标 `Y`；程序派生 |
| CVBLFL | Baseline Flag | Char | Record Qualifier | Perm | `(NY)`：`Y` 或空 | 申办方定义的基线；仅为向后兼容，权威基线在 ADaM |
| CVDRVFL | Derived Flag | Char | Record Qualifier | Perm | `(NY)`：`Y` 或空 | 标记派生记录，如机器算出并回填的均值、计算得到的指数 |
| CVEVAL | Evaluator | Char | Record Qualifier | Perm | `(EVAL)`：`ADJUDICATION COMMITTEE`、`INDEPENDENT ASSESSOR`、`RADIOLOGIST` | 评价者角色；只用于主观判读（如影像读片）的条目 |
| CVEVALID | Evaluator Identifier | Char | Variable Qualifier | Perm | `(MEDEVAL)`：`RADIOLOGIST1`、`RADIOLOGIST2` | 区分同一角色下的多个读片人；填了它必须同时有 `CVEVAL` |

> `CVLOBXFL` 是 **Exp**，与 VS/FT/MK 一致；`CVBLFL`/`CVDRVFL` 是 Perm。`CVEVALID` 与 TU/TR 的写法一致：多读片人场景才需要，且必须与 `CVEVAL` 成对。

### 3.5 时间类（Timing）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| VISITNUM | Visit Number | Num | Timing | Exp | 数值 | 访视编号，用于排序 |
| VISIT | Visit Name | Char | Timing | Perm | 方案定义，如 `BASELINE`、`MONTH 2` | 访视名称 |
| VISITDY | Planned Study Day of Visit | Num | Timing | Perm | 整数 | 计划访视日，以 `RFSTDTC` 为基准 |
| TAETORD | Planned Order of Element within Arm | Num | Timing | Perm | 整数 | 评估所属元素在臂内的计划顺序 |
| EPOCH | Epoch | Char | Timing | Perm | `(EPOCH)` | 评估所属试验阶段 |
| CVDTC | Date/Time of Test | Char | Timing | Exp | ISO 8601 | 检查/测量的实际日期时间 |
| CVDY | Study Day of Visit/Collection/Exam | Num | Timing | Perm | 整数，无 0 | 以 `RFSTDTC` 为基准的研究日 |
| CVTPT | Planned Time Point Name | Char | Timing | Perm | 自由文本 | 计划时点名称；同一次访视多次测量时区分 |
| CVTPTNUM | Planned Time Point Number | Num | Timing | Perm | 数值 | `CVTPT` 的数值版，用于排序 |
| CVELTM | Planned Elapsed Time from Time Point Ref | Char | Timing | Perm | ISO 8601 Duration，如 `PT2H` | 相对参考时点的计划经过时长，不是时刻 |
| CVTPTREF | Time Point Reference | Char | Timing | Perm | 自由文本，如 `PREVIOUS DOSE` | 上述参考点名称 |
| CVRFTDTC | Date/Time of Reference Time Point | Char | Timing | Perm | ISO 8601 | 参考点的实际日期时间 |

### 3.6 易混变量对照

| 容易混的一对 | 区别 |
|---|---|
| `CVTESTCD` vs `CVTEST` | 短名（≤8 字符）与全名（≤40 字符），必须按 `(CVTESTCD)`/`(CVTEST)` 成对 |
| `CVORRES` vs `CVSTRESC` vs `CVSTRESN` | 原始值 → 标准化字符值 → 标准化数值；定性结果只有前两个 |
| `CVLOC` vs `CVCAT` | 解剖位置（胸主动脉）vs 检查类别（瓣膜结构）；位置不能塞进 `CVCAT` |
| `CVMETHOD` vs `CVCAT` | 方法（超声）vs 类别（瓣膜结构）；同一种方法可以产生多个类别 |
| `CVGRPID` vs `CVLNKGRP` | 域内分组 vs 跨域组链接；前者不跨数据集 |
| `CVEVAL` vs `CVEVALID` | 角色 vs 具体读片人 |
| `CVLOBXFL` vs `CVBLFL` vs `CVDRVFL` | 暴露前最后一次 / 申办方基线 / 派生记录 |

---

## 4. 关键派生规则

1. **什么时候建记录**：每完成一次心血管检查、每产生一个独立发现/结果，就建一条。一次超声心动图报告中“胸主动脉瘤 Y”“夹层 N”“Stanford 分型 A”“肾上主动脉瘤 N”“肾下主动脉瘤 N”是 5 条，而不是一条大记录。
2. **`CVTESTCD`/`CVTEST` 取自 CT**：定性指示（`ANEURIND`/`Aneurysm Indicator`）、分型（`STANFADC`/`Stanford AoD Classification`）、定量径线（`MNDIAEVS` 等）都必须来自 `(CVTESTCD)`/`(CVTEST)`。不得自造 `AORTIC`、`VALVE` 这类测试名。
3. **定性结果的标准化**：`CVORRES` 照抄 CRF（`Y`、`YES`、`有` → 统一为 `Y`；`N`、`NO`、`无` → `N`）。`CVSTRESC` 写 CT 的标准值；定性结果**不填** `CVSTRESN`/`CVSTRESU`。
4. **定量结果的单位**：径线统一到 `cm` 或 `mm` 中项目规定的一种，`CVORRESU` 保留采集单位，`CVSTRESU` 写标准单位；`CVSTRESN` 与 `CVSTRESC` 数值一致。例如 `2.18 cm` → `CVSTRESN = 2.18`、`CVSTRESU = cm`。
5. **`CVLOC` 必须写到能定位的层级**：`THORACIC AORTA`、`SUPRARENAL AORTA`、`INFRARENAL AORTA` 是三个不同位置，不能统一写成 `AORTA`。若位置被拆成“部位 + 左/右 + 近端/远端”，分别落 `CVLOC`/`CVLAT`/`CVDIR`，不要把拼接串塞进 `CVLOC`。
6. **`CVMETHOD` 与 PR 保持一致**：CV 的 `CVMETHOD` 写产生结果的方法（`TRANSTHORACIC ECHOCARDIOGRAPHY`），PR 里记录该操作的执行细节。两边的检查名称/日期要对得上，否则审阅者会怀疑结果与操作不是同一次。
7. **`CVGRPID` 分组**：同一结构、同一次评估的多条相关发现填同一个 `CVGRPID`（IG 示例中胸主动脉的三条为 `2`）。分组不改变“一条一个发现”的结构，只是加了一层可读性。
8. **`CVLOBXFL` 的派生**：按 `USUBJID + CVTESTCD + CVLOC`（必要时加 `CVMETHOD`）分组，取 `CVDTC < RFXSTDTC` 且结果非缺失的最后一条标 `Y`，其余为空；`RFXSTDTC` 缺失时不标。
9. **`CVDTC`/`CVDY`**：`CVDTC` 是检查实际日期时间，不是报告出具日；`CVDY = CVDTC - RFSTDTC`，当天及之后 `+1`，之前不加，**无第 0 天**。
10. **`CVSTAT = NOT DONE`**：检查没做成（如受试者拒绝、图像质量不合格无法判读），结果留空，`CVSTAT = NOT DONE`、`CVREASND` 写原因。若检查做了但某个结构“未评估”，也应在对应结构上建 `NOT DONE` 记录，而不是整条省略。
11. **派生量标 `CVDRVFL`**：由原始径线计算出的指数（如相对体表面积的 Z 评分）、机器自动回填的均值等，`CVDRVFL = Y`，并在 define 中说明算法。**射血分数较基线的变化、应答分级**应在 ADaM 完成，不塞回 CV。
12. **读片人多套数据**：独立评审与研究者各有一套时，用 `CVEVAL`/`CVEVALID` 区分；不要用 `CVSPID` 兼职表达评价者。

---

## 5. 与其他域的关系

- **与 [[EG_心电图检查]]（最需要划界）**：EG 装 12 导联心电图的波形判读与间期（`EGTESTCD = QT`、`PR`、`QRS`、`HR` 等），CV 装超声/影像/造影的形态与功能发现。**同一份“心脏检查”报告，如果来源是心电图机，进 EG；如果来源是超声，进 CV。** 不要把 ECG 的“左室肥厚”判读放进 CV，也不要把超声的“瓣膜反流”放进 EG。
- **与 [[VS_生命体征]]**：血压、脉搏、体温、体重在 VS；CV 不放这些床旁数字。若心血管研究需要“血压”作为结局，也在 VS，分析时在 ADaM 合并。
- **与 [[LB_实验室检查]]**：肌钙蛋白、BNP/NT-proBNP、CK-MB、血脂、血糖都在 LB。CV 不含任何来自血液样本的指标。
- **与 [[PR_操作与程序]]**：超声/造影/心导管的**操作过程**（设备、造影剂、入路、操作者、并发症）在 PR；CV 只放判读结果。两者用 [[RELREC_记录关系]] 关联，或靠 `USUBJID + VISITNUM + CVDTC` 自然对齐。
- **与 [[PE_体格检查]]**：心脏听诊杂音、颈动脉杂音、下肢水肿这类体检发现通常在 PE；若项目把“心血管系统专项体检”作为结构化发现，也可按 CV 记录（需在 spec 中统一，不能两处都放）。
- **与 [[MH_病史]] / [[AE_不良事件]] / [[CE_临床事件]]**：心肌梗死、房颤、心衰等诊断/事件不进 CV；CV 只描述检查看到的形态/功能状态。
- **与 [[DI_器械标识]]**：支架、起搏器、人工瓣膜等器械的身份信息在 DI；CV 可以记录“瓣膜结构为人工瓣”这类发现，但器械型号不放 CV。
- **与 [[DM_人口学]]**：`USUBJID` 一致；`CVDY` 依赖 `RFSTDTC`，`CVLOBXFL` 依赖 `RFXSTDTC`。
- **与 [[SUPP_补充限定]]（SUPPCV）**：读片备注、图像质量说明、未列入 CT 的参数等放 SUPPCV，`RDOMAIN = CV`、`IDVAR = CVSEQ`。
- **与 [[RS_疾病反应与临床分类]]**：肿瘤研究中的心脏毒性分级（如 EF 下降的 CTCAE 分级）属于“分级判断”，原始 EF 在 CV，分级可在 RS 或 ADaM；不要在 CV 里加一列 `GRADE`。

---

## 6. 完整示例记录

下面演示一名受试者在基线（`VISITNUM = 1`，`CVDTC = 2024-02-20`，`CVDY = -10`）做经胸超声心动图，评估胸主动脉（动脉瘤、夹层、Stanford 分型三条，用 `CVGRPID = 1` 分组）、肾上与肾下主动脉，以及主动脉瓣环的一条径线。设 `RFSTDTC = 2024-03-01`。

| USUBJID | CVSEQ | CVGRPID | CVTESTCD | CVTEST | CVCAT | CVORRES | CVORRESU | CVSTRESC | CVSTRESN | CVSTRESU | CVLOC | CVMETHOD | CVLOBXFL | VISITNUM | VISIT | CVDTC | CVDY |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| ABC-001-001 | 1 | 1 | ANEURIND | Aneurysm Indicator | | Y | | Y | | | THORACIC AORTA | TRANSTHORACIC ECHOCARDIOGRAPHY | Y | 1 | BASELINE | 2024-02-20 | -10 |
| ABC-001-001 | 2 | 1 | DISECIND | Dissection Indicator | | Y | | Y | | | THORACIC AORTA | TRANSTHORACIC ECHOCARDIOGRAPHY | Y | 1 | BASELINE | 2024-02-20 | -10 |
| ABC-001-001 | 3 | 1 | STANFADC | Stanford AoD Classification | | CLASS A | | CLASS A | | | THORACIC AORTA | TRANSTHORACIC ECHOCARDIOGRAPHY | Y | 1 | BASELINE | 2024-02-20 | -10 |
| ABC-001-001 | 4 | | ANEURIND | Aneurysm Indicator | | N | | N | | | SUPRARENAL AORTA | TRANSTHORACIC ECHOCARDIOGRAPHY | Y | 1 | BASELINE | 2024-02-20 | -10 |
| ABC-001-001 | 5 | | ANEURIND | Aneurysm Indicator | | N | | N | | | INFRARENAL AORTA | TRANSTHORACIC ECHOCARDIOGRAPHY | Y | 1 | BASELINE | 2024-02-20 | -10 |
| ABC-001-001 | 6 | | MNDIAEVS | Minor Axis Cross-sec Diameter, EVS | VALVULAR STRUCTURE, COMMON | 2.18 | cm | 2.18 | 2.18 | cm | AORTIC VALVE ANNULUS | TRANSTHORACIC ECHOCARDIOGRAPHY | Y | 1 | BASELINE | 2024-02-20 | -10 |

**这个例子在演示什么**：

- 行 1–3：同一个位置（胸主动脉）的三个发现——有动脉瘤、有夹层、Stanford A 型。三条各自独立成行，用 `CVGRPID = 1` 说明它们同属一次评估；`CVLOC` 仍逐条重复写，因为它是判读的一部分。
- 行 4–5：同一个 `CVTESTCD = ANEURIND` 在肾上、肾下两个位置都是 `N`。**这两条不能省**——“没有动脉瘤”本身就是重要的阴性发现；如果没有这两行，审阅者无法判断是“评估了没有”还是“没评估”。
- 行 6：定量径线，`CVORRES` 与 `CVSTRESC` 都是 `2.18`，`CVSTRESN = 2.18`、`CVSTRESU = cm`；`CVCAT` 标为瓣膜结构类别。
- `CVMETHOD` 全部为 `TRANSTHORACIC ECHOCARDIOGRAPHY`：说明这些发现来自超声，不是 CT/MRI；对应 PR 里应有同一次超声操作的记录。
- `CVLOBXFL = Y`：基线检查在 `RFXSTDTC = 2024-03-01` 之前，且是各测试项暴露前最后的非缺失值。
- 定性结果（行 1–5）的 `CVSTRESN`/`CVSTRESU` 全空，是正确的；只有行 6 有数值。

---

## 7. 常见错误与 Pinnacle 21 常报问题

1. **把 ECG 结果放进 CV**：`CVTESTCD = QT`、`PR`、`QRS` 等间期出现在 CV。这些应在 [[EG_心电图检查]]。
2. **把血压放进 CV**：`CVTESTCD = SYSBP` 或 `DIABP`。血压属于 [[VS_生命体征]]。
3. **把肌钙蛋白/BNP 放进 CV**：实验室指标属于 [[LB_实验室检查]]，CV 不含样本分析结果。
4. **`CVLOC` 缺失或过粗**：主动脉瘤只写 `AORTA`，无法区分胸主动脉与肾上/肾下；或整列为空，导致同一测试项的多个结果无法区分。
5. **阴性发现被省略**：只记录“有动脉瘤”的位置，不记录“无动脉瘤”的位置。这样无法判断评估范围，也丢失了完整性信息。
6. **`CVTESTCD` 自创**：用 `AORTIC`、`VALVE`、`EF` 等非 CT 值；或 `CVTEST` 与 `CVTESTCD` 不成对。
7. **定性结果填了 `CVSTRESN`**：`Y`/`N`/`CLASS A` 同时写数值列，导致类型冲突；`CVSTRESN` 只用于真正的数值结果。
8. **`CVORRES` 与 `CVSTRESC` 不一致**：`CVORRES = YES`、`CVSTRESC = Y` 是正确映射；但 `CVORRES = Y`、`CVSTRESC = N` 就是录入错误。
9. **`CVSTAT = NOT DONE` 却有结果**：或图像质量不合格时直接删行，不写 `NOT DONE` + `CVREASND`。
10. **`CVMETHOD` 为空**：影像类发现无法说明来源方法；也无法与 PR 的操作记录对应。
11. **`CVGRPID` 跨时点复用**：把不同访视的记录填了同一个 `CVGRPID`，导致分组失去意义。分组应限于同一时点/同一次评估。
12. **`CVEVALID` 有值但 `CVEVAL` 空**：两者必须成对，且 `CVEVALID` 必须在 `(MEDEVAL)` 中。
13. **`CVDY` 算错或出现 0**：`CVDTC = RFSTDTC` 时应为 1；日期不完整时不应硬算。
14. **`CVDTC` 非 ISO 8601**：`2024/02/20`、`20-FEB-2024`，或把只有日期的记录补成 `T00:00`。
15. **把操作过程写进 CV**：造影剂用量、导管型号、操作者姓名出现在 CV 列里；这些应进 [[PR_操作与程序]]。

---

## 8. v3.4 与 v3.3 差异（对照）

**v3.4 基线**：CV 在 SDTMIG v3.4（对应 SDTM v2.0）中仍是系统特异性 Findings 域，数据集 `cv.xpt`，结构为 one record per finding or result per time point per visit per subject，Key 为 `STUDYID, USUBJID, CVTESTCD, VISITNUM, CVTPTREF, CVTPTNUM`，共 **42 个变量**；`CVLOC`、`CVMETHOD` 等核心限定变量的角色与 Core 保持不变。

| 变化 | v3.3 | v3.4 | 影响 |
|---|---|---|---|
| 变量集 | 42 个 | 42 个（延续） | v3.4 延续 3.3 的变量集 |
| 结构/Key | one record per finding or result per time point per visit per subject | 同左 | 无结构变化 |
| 形态学承接 | MO 可承载部分心血管形态学结果 | MO 退役，形态学结果归 CV 等身体系统域 | v3.4 中 CV 承接更多形态学结果，优先复用现有 `CVTESTCD`/`CVLOC` 映射 |
| CT/版本 | `SDTMIGVER = 3.3`、`SDTMVER = 1.7` | `SDTMIGVER = 3.4`、`SDTMVER = 2.0` | define 版本声明与 CT 包需同步升级 |

**从 3.3 升级到 3.4 的动作**：把 define 版本声明改为 3.4/2.0；复核 `(CVTESTCD)`/`(CVTEST)`、`(LOC)`、`(METHOD)` 等 CT 版本；将原 MO 中的心血管形态学结果按 `CVTESTCD` + `CVLOC` 迁入 CV，不再提交 MO；回归校验 `CVSEQ` 唯一性与 `CVDTC` 的 ISO 8601 格式。

---

## 相关笔记

- [[00_SDTM教程总索引]]
- [[03_域的分类与数据集结构]]
- [[04_变量角色与Core属性]]
- [[05_变量命名与派生规则]]
- [[06_日期时间与ISO8601]]
- [[07_受控术语与编码]]
- [[EG_心电图检查]]
- [[VS_生命体征]]
- [[LB_实验室检查]]
- [[PR_操作与程序]]
- [[PE_体格检查]]
- [[MH_病史]]
- [[AE_不良事件]]
- [[DI_器械标识]]
- [[SUPP_补充限定]]
- [[RELREC_记录关系]]
- [[09_DefineXML与Pinnacle21]]
- [[10_版本差异_v3.3与v3.4]]
