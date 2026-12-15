---
title: TR 肿瘤结果（Tumor/Lesion Results）
tags:
  - SDTM
  - SDTMIG34
  - 发现类
  - TR
category: 发现类域
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
related:
  - "[[00_SDTM教程总索引]]"
  - "[[TU_肿瘤识别]]"
  - "[[RS_疾病反应与临床分类]]"
  - "[[LB_实验室检查]]"
  - "[[RELREC_记录关系]]"
created: 2026-12-06
---

# TR 肿瘤结果（Tumor/Lesion Results）

> 一句话：TR 只装“**某个已经在 TU 里登记过的病灶，这次量出来多大 / 现在什么状态**”——一行一个病灶、一次评估、一个评价者；它**不装位置**（在 TU）、**不装 CR/PR/SD/PD**（在 RS）。
>
> 读者定位：零基础。读完能看懂 TR 的 spec，能写出 RECIST 1.1 的靶病灶直径记录与非靶病灶状态记录，能用 `TRLNKID`/`TRLNKGRP` 把 TR–TU–RS 串起来，并知道为什么 TR 里不该出现 `TRLOC`。
> 版本：SDTMIG v3.4（对应 SDTM v2.0）；与 v3.3 的差异见第 8 节。

分类：发现类域 ｜ 总索引：[[00_SDTM教程总索引]] ｜ 相关：[[TU_肿瘤识别]]、[[RS_疾病反应与临床分类]]、[[LB_实验室检查]]、[[RELREC_记录关系]]、[[SUPP_补充限定]]

---

## 1. 用途与适用场景

TR 是 **Findings（发现类）** 域，原文定义：承载对 [[TU_肿瘤识别]] 中已识别肿瘤/病灶的**定量测量**和/或**定性评估**。典型的一条 TR 记录包含五类信息：

1. **是哪个病灶**：`TRLNKID`（对应 TU 的 `TULNKID`）；
2. **测了什么、结果多少**：`TRTESTCD`/`TRTEST` + `TRORRES`/`TRSTRESC`/`TRSTRESN`；
3. **用什么方法测的**：`TRMETHOD`（`MRI`、`CT SCAN`、`CORONARY ANGIOGRAPHY`）；
4. **谁评的**：`TREVAL`/`TREVALID`；
5. **什么时候测的**：`TRDTC`/`TRDY`/`VISITNUM`。

**什么时候用 TR**：

- RECIST 1.1 / iRECIST 的**靶病灶**：每个病灶每次评估记录长径（`DIAMETER`，单位 `mm`）。
- RECIST 1.1 / iRECIST 的**非靶病灶**：每个病灶每次评估记录状态（`TUMSTATE`，如 `PRESENT`/`ABSENT`）。
- Lugano（淋巴瘤）的病灶测量、RANO（脑肿瘤）的双径/面积测量、介入研究中的“病灶成功指标/血运重建指标”（`LESSCIND`/`LESRVIND`）。
- 需要提交**独立评审（IRC）**的逐病灶测量，与研究者测量并存。

**什么时候不用 TR**：

| 数据 | 应该去 | 原因 |
|---|---|---|
| 病灶的位置、数量、是靶还是非靶、是新病灶还是既有病灶 | [[TU_肿瘤识别]] | TR **不重复**存放识别与位置信息 |
| 靶/非靶/总体应答（CR/PR/SD/PD/NE） | [[RS_疾病反应与临床分类]] | 应答是“综合判断”，不是测量 |
| 直径之和（SLD）、体积、变化率 | ADaM（ADTR） | 派生量，不是单病灶原始测量 |
| 实验室指标（如 M 蛋白、淋巴细胞计数） | [[LB_实验室检查]] | 不是影像病灶测量 |
| 生存状态 | [[SS_受试者状态]] | 受试者状态 |
| 影像报告原文、读片意见 | [[CO_评论]] 或 SUPPTR | 非结构化说明 |

> **零基础提示：TR 里为什么没有 `TRLOC`？**
> 这是很多人第一次写肿瘤 spec 时会问的问题——直觉上“测量一个病灶当然要写它在哪”。但 SDTMIG v3.4 的 TR 规范表里**确实没有** `TRLOC`（也没有任何 `--LOC`）。原因是**多域模型刻意去重**：同一个病灶在整个研究里只有一个身份和位置，这些已经在 [[TU_肿瘤识别]] 的 `TULOC`/`TULAT`/`TULNKID` 里定义；如果每次测量都在 TR 重复一遍位置，一旦两次录入不一致，就无法判断“这次量的到底是不是上次那个病灶”。
> 所以：**位置在 TU，尺寸在 TR，判断在 RS**。如果你在项目 spec 里看到 `TRLOC`，要么是笔误，要么是把 TU 的变量错搬过来了——应改成在 TU 中维护 `TULOC`。

---

## 2. 数据集结构

| 项目 | 内容 |
|---|---|
| 所属类别 | Findings（发现类） |
| 数据集文件 | `tr.xpt` |
| 数据集 Label | Tumor/Lesion Results |
| 结构（one record per …） | **One record per tumor measurement/assessment per visit per subject per assessor**（每个受试者、每次访视、每个病灶、每个测量项、每个评价者一行） |
| Key 变量 | `STUDYID, USUBJID, TRTESTCD, TRLNKID, TREVAL, VISITNUM` |
| 是否有 `--SEQ` | **有**，`TRSEQ` 为 Req，受试者内唯一 |
| 典型记录量级 | 受试者数 × 评估时点（每 6～8 周）× 病灶数（靶 1～5 个 + 非靶若干）× 评价者（1～2 套）；肿瘤研究常见几万行 |
| 排序 | 通常按 `USUBJID`、`TRLNKID`、`TRDTC`/`VISITNUM`、`TRSEQ` 排序 |
| 变量前缀 | `TR` |
| 数据集版本声明 | `SDTMIGVER = 3.4`、`SDTMVER = 2.0`（define 中声明） |

**关于“per assessor”**：同一个时点，研究者量一套、IRC 量一套，甚至 IRC 内部两位放射科医生各量一套。每套都是**独立记录**，靠 `TREVAL`（角色）+ `TREVALID`（具体评价人）区分，用 `TRACPTFL` 标出被接受的那套。

**一句话判断**：这条数据是“**某个已识别病灶的测量值/状态**”，就进 TR；是“病灶身份/位置”进 TU；是“综合应答”进 RS。

---

## 3. 变量逐个说明

按原文规范表顺序，共 **32 个变量**（含全部 `Perm` 变量）。

### 3.1 标识类（Identifier）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| STUDYID | Study Identifier | Char | Identifier | Req | 研究编号 | 全研究统一 |
| DOMAIN | Domain Abbreviation | Char | Identifier | Req | 固定值 `TR` | 每行都填 `TR` |
| USUBJID | Unique Subject Identifier | Char | Identifier | Req | 全研究唯一 | 与 [[DM_人口学]] 一致 |
| TRSEQ | Sequence Number | Num | Identifier | Req | 正整数 | 受试者内唯一，保证唯一性并用于排序 |
| TRGRPID | Group ID | Char | Identifier | Perm | 自由文本 | 把一个受试者内一组相关记录串起来（如同一时点的全部病灶测量） |
| TRREFID | Reference ID | Char | Identifier | Perm | 自由文本 | 内部或外部引用标识（如影像系统 ID、读片工单号） |
| TRSPID | Sponsor-Defined Identifier | Char | Identifier | Perm | 自由文本 | 申办方自定义编号 |
| TRLNKID | Link ID | Char | Identifier | Exp | 自由文本 | **链接到 TU 中单个病灶识别记录**的标识，取值对应 TU 的 `TULNKID`。RECIST 要求“同一 ID 全程代表同一病灶”，所以它必须稳定 |
| TRLNKGRP | Link Group | Char | Identifier | Perm | 自由文本 | 把参与**同一份应答评估**的一组测量记录分组，取值对应 RS 的 `RSLNKGRP`（如 `A2`） |

> `TRLNKID` 是 TR 存在的“锚”：没有它，审阅者不知道这条 30 mm 量的是肝右叶那个靶病灶，还是肺上叶那个非靶病灶。因此它是 **Exp**（列必须有、值必须有），而 `TRLNKGRP` 是 Perm（只有需要与 RS 建立组级关联时才填）。

### 3.2 主题（Topic / Synonym Qualifier）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| TRTESTCD | Tumor/Lesion Assessment Short Name | Char | Topic | Req | `(TRTESTCD)`，如 `TUMSTATE`、`DIAMETER`、`LESSCIND`、`LESRVIND` | 测量/评估项短名，≤8 字符、只能字母/数字/下划线 |
| TRTEST | Tumor/Lesion Assessment Test Name | Char | Synonym Qualifier | Req | `(TRTEST)`，如 `Tumor State`、`Diameter`、`Volume`、`Lesion Success Indicator`、`Lesion Revascularization Indicator` | 测量/评估项全名，≤40 字符 |

> `TRTESTCD` 的取值必须来自 `(TRTESTCD)` codelist，不能自创。RECIST 场景最常见的两项是 `DIAMETER`（靶病灶长径，mm）与 `TUMSTATE`（非靶病灶状态）。`SELECTED` 之类的自造词会让 CT 校验直接失败。

### 3.3 结果类（Result Qualifier / Variable Qualifier）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| TRORRES | Result or Finding in Original Units | Char | Result Qualifier | Exp | 自由文本/数值，如 `30`、`PRESENT` | 原始测量/评估结果，按采集值记录 |
| TRORRESU | Original Units | Char | Variable Qualifier | Exp | `(UNIT)`，如 `mm` | `TRORRES` 的单位；**`Exp` 表示列必须有**，定性结果（`TUMSTATE`）可留空 |
| TRSTRESC | Character Result/Finding in Std Format | Char | Result Qualifier | Exp | `(TRPROPRS)` 或数值字符 | 标准化结果：数值统一到标准单位（mm），定性结果统一到 CT 值 |
| TRSTRESN | Numeric Result/Finding in Standard Units | Num | Result Qualifier | Exp | 数值 | `TRSTRESC` 的数值版；`DIAMETER` 等定量项必须有 |
| TRSTRESU | Standard Units | Char | Variable Qualifier | Exp | `(UNIT)`，如 `mm` | `TRSTRESN` 的标准单位 |
| TRSTAT | Completion Status | Char | Record Qualifier | Perm | `(ND)`：`NOT DONE` | 扫描/影像/体检未做，或该病灶未测量；有结果时必须为空 |
| TRREASND | Reason Not Done | Char | Record Qualifier | Perm | 自由文本，如 `SCAN NOT PERFORMED`、`NOT ASSESSABLE: IMAGE OBSCURED TUMOR` | 未测量/未做的原因，与 `TRSTAT = NOT DONE` 配套 |

> **注意 TR 的结果变量“四件套”里有三个是 Exp**：`TRORRES`、`TRORRESU`、`TRSTRESC`、`TRSTRESN`、`TRSTRESU` 中除 `TRORRES` 外，`TRORRESU`/`TRSTRESC`/`TRSTRESN`/`TRSTRESU` 都是 Exp。这意味着：**定量测量必须把原始单位、标准结果、标准数值、标准单位都填全**。只在 `TRORRES` 写 `3.0` 而不写单位，是最常见的错误之一。

### 3.4 检查限定（Record Qualifier / Variable Qualifier）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| TRNAM | Laboratory/Vendor Name | Char | Record Qualifier | Perm | 自由文本 | 执行测量/评估的影像中心或供应商名称；研究者自己完成全部数据时可为空 |
| TRMETHOD | Method Used to Identify the Tumor/Lesion | Char | Record Qualifier | Exp | `(METHOD)`，如 `MRI`、`CT SCAN`、`CORONARY ANGIOGRAPHY` | 测量方法；**是 Exp**，定量测量必须有 |
| TRLOBXFL | Last Observation Before Exposure Flag | Char | Record Qualifier | Exp | `(NY)`：`Y` 或空 | `RFXSTDTC` 之前**最后一条非缺失**记录标 `Y`；**是 Exp** |
| TRBLFL | Baseline Flag | Char | Record Qualifier | Perm | `(NY)`：`Y` 或空 | 申办方定义的基线；仅为向后兼容保留，权威基线在 ADaM |
| TREVAL | Evaluator | Char | Record Qualifier | Exp | `(EVAL)`，如 `INVESTIGATOR`、`INDEPENDENT ASSESSOR`、`ADJUDICATION COMMITTEE` | 给出测量/评估的人的角色；**是 Exp**，肿瘤研究必须区分研究者与独立评审 |
| TREVALID | Evaluator Identifier | Char | Variable Qualifier | Perm | `(MEDEVAL)`，如 `RADIOLOGIST1`、`RADIOLOGIST2` | 区分同一角色下的多个评价人 |
| TRACPTFL | Accepted Record Flag | Char | Record Qualifier | Perm | `(NY)`：`Y` 或空 | 多评价者时标出“被接受”的记录；由独立评审给出，**不得由申办方派生** |

> `TRMETHOD`、`TREVAL`、`TRLOBXFL` 三个都是 **Exp**，这在发现类域里比较少见——说明肿瘤测量**必须**能回答“用什么方法测的”“谁测的”“是不是给药前最后一次”。如果 spec 里把这三列删了，P21 会直接报缺 Exp 变量。

### 3.5 访视与时间（Timing）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| VISITNUM | Visit Number | Num | Timing | Exp | 数值 | 访视编号，与 [[SV_受试者访视]] 对齐 |
| VISIT | Visit Name | Char | Timing | Perm | 自由文本，如 `WEEK 6` | 方案定义的访视名 |
| VISITDY | Planned Study Day of Visit | Num | Timing | Perm | 整数 | 计划访视日 |
| TAETORD | Planned Order of Element within Arm | Num | Timing | Perm | 整数 | 该评估所属元素在臂内的计划顺序（原文此行的 Note 被误写成 EPOCH 的描述，按 TAETORD 本义使用） |
| EPOCH | Epoch | Char | Timing | Perm | `(EPOCH)` | 观察日期所属试验阶段（原文此行 Note 被误写成“元素顺序”，按 EPOCH 本义使用） |
| TRDTC | Date/Time of Tumor/Lesion Measurement | Char | Timing | Exp | ISO 8601 | **扫描/影像/体检的日期**；不是读片日，也不是访视日 |
| TRDY | Study Day of Tumor/Lesion Measurement | Num | Timing | Perm | 整数，无 0 | `TRDTC` 相对 `RFSTDTC` 的研究日 |

> **易混补充**：
> - `TRLNKID` / `TRLNKGRP`：指向**单个病灶** vs 指向**一组测量**；前者必须对应 TU，后者必须对应 RS 的 `RSLNKGRP`。
> - `TRTESTCD` / `TRTEST`：短名/全名，来自 `(TRTESTCD)`/`(TRTEST)` CT。
> - `TRORRES` / `TRSTRESC` / `TRSTRESN`：原始值 → 标准文本 → 标准数值；`TUMSTATE` 只到 `TRSTRESC`。
> - `TRORRESU` / `TRSTRESU`：原始单位/标准单位，都要填 `mm`。
> - `TRSTAT` / `TRREASND`：未测量状态 vs 原因。
> - `TREVAL` / `TREVALID` / `TRACPTFL`：角色 / 具体评价人 / 被接受记录。
> - `TRDTC` / `TRDY`：扫描日与研究日；`TRDTC` 不是读片日。
> - **TR 没有** `TRLOC`/`TRLAT`、没有 `TRCAT`/`TRSCAT`、没有 `TRPOS`：位置与分类在 TU，不要在 TR 自建。

---

## 4. 关键派生规则

1. **记录何时创建**：每个已识别病灶、每次评估、每个评价者建一条记录；靶病灶按“每病灶一条 `DIAMETER`”，非靶病灶按“每病灶一条 `TUMSTATE`”。**不要**把多个病灶的直径合并成一条（那是 SLD，属于派生）。
2. **`TRLNKID` 与 TU 对齐**：取值必须等于 TU 中对应病灶的 `TULNKID`；同一病灶在整个研究期间**ID 不变**。这是 RECIST “同一病灶全程可比”的前提，也是所有时间序列分析的基础。
3. **靶病灶 `DIAMETER`**：记录每个靶病灶的**最长径**，单位统一为 `mm`。`TRORRES` 为采集值（若 CRF 用 cm，则 `TRORRES = 3.0`、`TRORRESU = cm`），`TRSTRESC`/`TRSTRESN`/`TRSTRESU` 换算成 `30`/`30`/`mm`。
4. **非靶病灶 `TUMSTATE`**：只记录定性状态（如 `PRESENT`/`ABSENT`，以 `(TRTESTCD)`/`(TRPROPRS)` 的 CT 为准），**不测直径**。非靶病灶的“明确进展”由评价者判断并体现在 RS，不在 TR 里塞一个数值。
5. **SLD 不进 TR**：靶病灶直径之和（Sum of Longest Diameters）是**派生量**，放 ADaM（ADTR）；不要在 TR 里加一条 `TRTESTCD = SLD` 的记录。同理，变化率、相对基线百分比都不进 TR。
6. **单位转换**：所有定量结果统一到 `mm`。`TRORRESU`/`TRSTRESU` 用 `(UNIT)` 的 Submission Value，不要写 `millimeters`、`毫米`、`CM`。
7. **结果三件套完整性**：`TRORRES` 有值 → `TRSTRESC` 必须有；数值型 → `TRSTRESN` 必须有；`TRORRESU`/`TRSTRESU` 对定量项必须有。`TRORRES` 为空（未测量）→ `TRSTRESC`/`TRSTRESN` 必须为空，并令 `TRSTAT = NOT DONE`。
8. **`TRMETHOD`**：填实际使用的影像方法（`MRI`、`CT SCAN`、`CORONARY ANGIOGRAPHY`），使用 `(METHOD)` 的 Submission Value；同一病灶不同时点换方法，要在数据中如实反映，不能统一写成 CT。
9. **`TRLNKGRP` 与 RS**：同一评价者、同一时点、参与同一次总体应答判定的全部 TR 记录，共用一个 `TRLNKGRP`（如 `A2`）；RS 中对应的 `OVRLRESP` 记录 `RSLNKGRP = A2`。**同时必须在 [[RELREC_记录关系]] 中登记 TR–RS 关系**，只写链接值不算完成。
10. **`TRSTAT` / `TRREASND`**：扫描未做、影像不可评估、病灶被遮挡时用 `NOT DONE` + 原因（`SCAN NOT PERFORMED`、`NOT ASSESSABLE: IMAGE OBSCURED TUMOR`）。**注意**：`TRSTAT = NOT DONE` 时该病灶通常仍需保留记录（尤其是靶病灶），否则无法与基线配对。
11. **`TREVAL` / `TREVALID` / `TRACPTFL`**：研究者测量写 `TREVAL = INVESTIGATOR`；IRC 写 `INDEPENDENT ASSESSOR` 并用 `TREVALID` 区分 `RADIOLOGIST1`/`RADIOLOGIST2`。`TRACPTFL = Y` 只能由独立评审给出，**申办方不得自行挑选**。
12. **`TRDTC` / `TRDY`**：`TRDTC` 是**影像检查/扫描日期**，不是读片日期，也不是访视日期；`TRDY = TRDTC − RFSTDTC`，无 0，日期不完整不计算。一个访视内多次扫描时，`TRDTC` 各按实际日期填。
13. **`TRLOBXFL` / `TRBLFL`**：按 `USUBJID + TRLNKID + TRTESTCD` 分组，标出 `RFXSTDTC` 前最后一条非缺失记录（`TRLOBXFL = Y`）与方案基线（`TRBLFL = Y`）。基线影像通常在筛选期，注意 `TRDTC` 要早于 `RFXSTDTC`。
14. **新病灶**：新出现的病灶是**新的 TU 记录**（新的 `TULNKID`）；RECIST 中“新病灶出现 = PD”的判断在 [[RS_疾病反应与临床分类]]（`NEWLPROG`），**不在 TR 里测一个新病灶的尺寸来暗示进展**。
15. **同一病灶的连续性**：如果随访中某病灶“消失”，靶病灶仍应保留记录（`DIAMETER = 0`，按项目/RECIST 约定），以便计算 SLD 与判定 CR；不要直接删记录造成前后无法配对。

---

## 5. 与其他域的关系

- **与 [[TU_肿瘤识别]]（核心，双向）**：TU 定义病灶身份（`TULNKID`）、位置（`TULOC`/`TULAT`）、靶/非靶属性；TR 用 `TRLNKID` 指向它。**TU 说“有哪些、在哪里”，TR 说“多大、什么状态”**。TU 新增一个病灶，TR 才有对应的测量对象；反之，TR 里出现 TU 没有的 `TRLNKID`，就是孤儿记录。
- **与 [[RS_疾病反应与临床分类]]（核心，双向）**：TR 的测量是 RS 判定的输入；`TRLNKGRP` 与 `RSLNKGRP` 取同值建立组级关联，点对点溯源用 `TRLNKID` ↔ `RSLNKID`。RS 里出 CR/PR/SD/PD，TR 里出毫米数；两者不能互相越界。
- **与 [[DM_人口学]]**：`USUBJID` 一致；`TRDY` 依赖 `DM.RFSTDTC`；肿瘤类型、分期等受试者级信息在 DM 或 [[TU_肿瘤识别]]/[[MH_病史]]，不在 TR 重复。
- **与 [[SV_受试者访视]] / [[TV_试验访视]]**：`VISITNUM`/`VISIT`/`VISITDY` 来自访视体系；肿瘤影像访视常与常规访视错开，需要在 TV/SV 中定义清楚。
- **与 [[TD_试验疾病评估]] / [[TM_试验疾病里程碑]]**：TD 定义计划评估区间，TM 定义里程碑（进展/死亡）；TR 的评估时点应与 TD 对齐，是否按时由 SV 反映。
- **与 [[LB_实验室检查]]**：某些标准（骨髓瘤、CLL）用实验室指标判定应答；这些值留在 LB，RS 综合判断，TR 不承载实验室值。
- **与 [[PR_操作与程序]] / [[CM_合并用药]]**：局部治疗（放疗、手术）或后续抗肿瘤治疗会影响病灶测量，需在分析时考虑；RS 通过 `RSLNKGRP` ↔ `PRLNKGRP`/`CMLNKGRP` 关联，TR 本身不记录治疗。
- **与 [[SUPP_补充限定]]（SUPPTR）**：读片软件版本、影像序列号、非标测量说明等放 SUPPTR，`RDOMAIN = TR`、`IDVAR = TRSEQ`。
- **与 [[CO_评论]]**：影像报告原文、读片意见放 CO，不新增列。
- **与 [[RELREC_记录关系]]**：TR–TU、TR–RS 的关系必须登记；`TRLNKID`/`TRLNKGRP` 只是“链接值”，RELREC 才是“关系声明”。
- **与 ADaM（ADTR）**：SLD、相对基线变化、最佳百分比变化等派生量在 ADaM；**不要反填 TR**。

---

## 6. 完整示例记录

这个例子演示一位受试者两个靶病灶（T01 肝、T02 肺）和一个非靶病灶（N01 骨）在基线（2024-02-27）与第 6 周（2024-04-10）的测量：靶病灶直径缩小，非靶病灶仍存在。`RFSTDTC = 2024-03-01`，故基线 `TRDY = -3`、第 6 周 `TRDY = 41`。基线记录 `TRLOBXFL = Y`，两组分别用 `TRLNKGRP = A1`/`A2`。

| STUDYID | DOMAIN | USUBJID | TRSEQ | TRLNKID | TRLNKGRP | TRTESTCD | TRTEST | TRORRES | TRORRESU | TRSTRESC | TRSTRESN | TRSTRESU | TRMETHOD | TREVAL | TRLOBXFL | VISITNUM | VISIT | TRDTC | TRDY |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| ABC-001 | TR | ABC-001-001 | 1 | T01 | A1 | DIAMETER | Diameter | 30 | mm | 30 | 30 | mm | MRI | INVESTIGATOR | Y | 1 | SCREENING | 2024-02-27 | -3 |
| ABC-001 | TR | ABC-001-001 | 2 | T02 | A1 | DIAMETER | Diameter | 18 | mm | 18 | 18 | mm | MRI | INVESTIGATOR | Y | 1 | SCREENING | 2024-02-27 | -3 |
| ABC-001 | TR | ABC-001-001 | 3 | N01 | A1 | TUMSTATE | Tumor State | PRESENT | | PRESENT | | | MRI | INVESTIGATOR | Y | 1 | SCREENING | 2024-02-27 | -3 |
| ABC-001 | TR | ABC-001-001 | 4 | T01 | A2 | DIAMETER | Diameter | 20 | mm | 20 | 20 | mm | MRI | INVESTIGATOR | | 40 | WEEK 6 | 2024-04-10 | 41 |
| ABC-001 | TR | ABC-001-001 | 5 | T02 | A2 | DIAMETER | Diameter | 12 | mm | 12 | 12 | mm | MRI | INVESTIGATOR | | 40 | WEEK 6 | 2024-04-10 | 41 |
| ABC-001 | TR | ABC-001-001 | 6 | N01 | A2 | TUMSTATE | Tumor State | PRESENT | | PRESENT | | | MRI | INVESTIGATOR | | 40 | WEEK 6 | 2024-04-10 | 41 |

**这个例子在演示什么**：

- 一行一个病灶：同一时点 3 个病灶 = 3 行，不是 1 行。
- `TRLNKID = T01/T02/N01` 对应 TU 中的三个病灶；同一 ID 在两个时点保持一致，这是“同一病灶全程可比”的体现。
- 靶病灶走 `DIAMETER`：`TRORRES`/`TRORRESU`/`TRSTRESC`/`TRSTRESN`/`TRSTRESU` 全部填齐，单位 `mm`。
- 非靶病灶走 `TUMSTATE`：只有定性结果，`TRORRESU`/`TRSTRESN`/`TRSTRESU` 留空（它们是 Exp 列，但定性结果不适用）。
- `TRLNKGRP = A1`/`A2` 把两个时点的测量分组；第 6 周这组 `A2` 应与 RS 中 `RSLNKGRP = A2` 的 `OVRLRESP = PR` 对应（见 [[RS_疾病反应与临床分类]] 的示例）。
- `TRLOBXFL = Y` 只在基线三行；第 6 周为空。
- **没有 `TRLOC`**：T01 在肝、T02 在肺、N01 在骨，这些位置信息在 TU 的 `TULOC` 里，TR 不重复。

---

## 7. 常见错误与 Pinnacle 21 常报问题

1. **在 TR 中自建 `TRLOC`/`TRLAT`**：v3.4 的 TR 规范表没有这两个变量，位置应在 [[TU_肿瘤识别]] 的 `TULOC`/`TULAT`。自建列会被 P21 报“变量不在标准中”。
2. **把 SLD 提交为 TR 记录**：`TRTESTCD = SLD` 或把多病灶直径相加写成一行；SLD 是派生量，应放 ADaM。
3. **`TRLNKID` 与 TU 对不上**：TR 里出现 TU 没有的病灶 ID，或同一病灶两次评估用了不同 ID。P21/审阅常见提示大意是“TRLNKID not found in TU”。
4. **`TRLNKID` 为空**：它是 Exp，缺了就失去与 TU 的链接，审阅者无法知道量的是哪个病灶。
5. **单位混乱**：`TRORRES = 3.0`、`TRORRESU = cm`，但 `TRSTRESN = 3.0`、`TRSTRESU = mm`（漏了 ×10 换算）；或 `TRORRESU` 写 `millimeters`/`毫米`/`CM`。
6. **`TRORRESU`/`TRSTRESU` 缺失**：两者都是 Exp，定量测量必须有单位；只在 `TRORRES` 写数字是最常见错误。
7. **`TRSTRESN` 有值但 `TRSTRESC` 为空**：顺序颠倒，标准化字符结果必须先有。
8. **`TRSTAT = NOT DONE` 却有结果**：状态与结果互斥；P21 常见提示大意是“Result present when --STAT = NOT DONE”。
9. **未测量的靶病灶直接删记录**：导致与基线无法配对、SLD 计算断裂；应保留记录并标 `NOT DONE` + 原因。
10. **`TRDTC` 用了读片日**：影像日期与读片日期可能相差数周；用错会让 `TRDY` 整体偏移，影响 TTP/PFS 分析。
11. **`TRDY` 出现 0 或算错**：`TRDTC = RFSTDTC` 时应为 1。
12. **`TRMETHOD` 为空或不在 CT**：`TRMETHOD` 是 Exp；写 `CT`（应为 `CT SCAN`）、`X-ray`（大小写/术语不符）都会被报。
13. **`TREVAL` 为空但数据含 IRC**：`TREVAL` 是 Exp；混有独立评审时研究者行也必须写 `INVESTIGATOR`。
14. **`TRACPTFL` 由申办方派生**：与 RS 的 `RSACPTFL` 同理，必须由独立评审给出。
15. **非靶病灶也测直径**：`TUMSTATE` 记录里塞数值，或给非靶病灶建 `DIAMETER` 记录；RECIST 的非靶病灶只做定性评估。
16. **`TRSEQ` 重复**：合并研究者与 IRC 两套测量、或合并多病灶多时点时最常见。
17. **`TRLOBXFL` 多条 `Y`**：同一病灶同一测量项只能有一条“给药前最后非缺失”记录。
18. **新病灶当成 TR 测量**：RECIST 的新病灶是新的 TU 记录 + RS 的 `NEWLPROG = PD`，不是在 TR 里量一个新尺寸来暗示进展。

---

## 8. v3.4 与 v3.3 差异（对照）

**v3.4 基线**：TR 在 SDTMIG v3.4（对应 SDTM v2.0）中仍是肿瘤 Findings 域，数据集 `tr.xpt`，结构为 one record per tumor measurement/assessment per visit per subject per assessor，Key 为 `STUDYID, USUBJID, TRTESTCD, TRLNKID, TREVAL, VISITNUM`，共 **32 个变量**；`TRSEQ` 为 Req，`TRLNKID` 为 Exp，TR 仍**不含**位置变量。

| 变化 | v3.3 | v3.4 | 影响 |
|---|---|---|---|
| 变量集/结构 | 32 个变量，一测量一行 | 同左 | 无结构变化 |
| 角色/Core | `TRLNKID`、`TRMETHOD`、`TREVAL`、`TRLOBXFL` 为 Exp | 同左 | 无需调整 |
| CT | `(TRTESTCD)`/`(TRTEST)`/`(TRPROPRS)`/`(METHOD)`/`(MEDEVAL)` 旧版 | 更新到 v3.4 周期版本 | define 需更新 CT 声明 |
| 版本声明 | `SDTMIGVER = 3.3`、`SDTMVER = 1.7` | `SDTMIGVER = 3.4`、`SDTMVER = 2.0` | define 头必须改 |

**从 3.3 升级到 3.4 的动作**：更新 define 版本声明为 3.4/2.0；核对肿瘤 CT 版本；确认 `TRLNKID`/`TRLNKGRP` 与 TU/RS 的链接仍完整，RELREC 覆盖 TR–TU 与 TR–RS；建模原则不变——位置在 TU、测量在 TR、判断在 RS。

---

## 相关笔记

- [[00_SDTM教程总索引]]
- [[03_域的分类与数据集结构]]
- [[04_变量角色与Core属性]]
- [[05_变量命名与派生规则]]
- [[06_日期时间与ISO8601]]
- [[07_受控术语与编码]]
- [[DM_人口学]]
- [[TU_肿瘤识别]]
- [[RS_疾病反应与临床分类]]
- [[LB_实验室检查]]
- [[SV_受试者访视]]
- [[TV_试验访视]]
- [[TD_试验疾病评估]]
- [[TM_试验疾病里程碑]]
- [[PR_操作与程序]]
- [[CM_合并用药]]
- [[SUPP_补充限定]]
- [[RELREC_记录关系]]
- [[09_DefineXML与Pinnacle21]]
- [[10_版本差异_v3.3与v3.4]]
