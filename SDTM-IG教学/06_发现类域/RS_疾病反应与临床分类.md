---
title: RS 疾病反应与临床分类（Disease Response and Clin Classification）
tags:
  - SDTM
  - SDTMIG34
  - 发现类
  - RS
category: 发现类域
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
related:
  - "[[00_SDTM教程总索引]]"
  - "[[TU_肿瘤识别]]"
  - "[[TR_肿瘤结果]]"
  - "[[LB_实验室检查]]"
  - "[[SUPP_补充限定]]"
created: 2026-12-06
---

# RS 疾病反应与临床分类（Disease Response and Clin Classification）

> 一句话：RS 装的是“**判断**”而不是“**测量**”——肿瘤治疗有没有效（CR/PR/SD/PD）、疾病属于哪一级（Child-Pugh A/B/C），都放在这里；支撑这个判断的病灶尺寸在 [[TR_肿瘤结果]]，病灶在哪里、有几个在 [[TU_肿瘤识别]]。
>
> 读者定位：零基础。读完能看懂 RS 的 spec，能分清 RS/TU/TR 三兄弟的分工，能写出 RECIST 1.1 的靶病灶/非靶病灶/总体应答记录，也知道“最佳应答”为什么不能由申办方算完塞进 RS。
> 版本：SDTMIG v3.4；与 v3.3 的差异见第 8 节。

分类：发现类域 ｜ 总索引：[[00_SDTM教程总索引]] ｜ 相关：[[TU_肿瘤识别]]、[[TR_肿瘤结果]]、[[LB_实验室检查]]、[[SUPP_补充限定]]、[[RELREC_记录关系]]

---

## 1. 用途与适用场景

RS 是 **Findings（发现类）** 域，原文定义只有一句：用于**疾病对治疗的反应评估（disease response to therapy）**，或**基于已发表标准的临床分类（clinical classification based on published criteria）**。它覆盖两大类看起来不同、建模却一致的数据：

1. **肿瘤疗效评价**：RECIST 1.1（实体瘤）、Lugano Classification（淋巴瘤）、Hallek / iwCLL（慢性淋巴细胞白血病）、RANO（脑肿瘤）、iRECIST（免疫治疗）等。输出是分类变量：`CR`、`PR`、`SD`、`PD`、`NE`。
2. **临床分类/分级工具**：Child-Pugh 分级、MELD 评分、NYHA 心功能分级、Killip 分级、GOLD 分级等。输出是等级或分值：`A/B/C`、`1/2/3/4`、分值 5～15。

两类数据的共同点是：**它们都是“把若干原始观察综合起来后给出的判断”**，而不是某一次测量的原始数值。这正是 RS 与 [[LB_实验室检查]]、[[TR_肿瘤结果]] 的根本区别。

**什么时候用 RS**：

- 方案规定按 RECIST 1.1 评价肿瘤应答，需要在每个肿瘤评估访视提交靶病灶应答、非靶病灶应答、新病灶情况、总体应答。
- 需要提交**独立评审（IRC）**与研究者（INV）两套评价，并标明哪一套是“被接受的”。
- 需要提交**最佳总体应答（Best Overall Response）**——注意：必须是**评价者给出的**，不是申办方事后算的。
- 需要提交对既往治疗/后续治疗的疗效（如“既往化疗最佳疗效 SD”），以及进展时间点。
- 需要提交临床分类分级（Child-Pugh、NYHA 等），且该工具属于“分类判定”而非“逐题问卷”。

**什么时候不用 RS**：

| 数据 | 应该去 | 原因 |
|---|---|---|
| 病灶的长径、短径、体积、摄取程度（SUV） | [[TR_肿瘤结果]] | 这是**测量值**，是 RS 判断的输入 |
| 病灶的解剖位置、病灶编号、是新病灶还是既有病灶 | [[TU_肿瘤识别]] | RS 不重复存放位置与识别信息 |
| 逐题作答、按手册计分的量表（HAMD、SF-36、EQ-5D） | [[QS_问卷]] | 属于 QRS 中的“问卷”，不是分类判定 |
| 步态、握力、6 分钟步行 | [[FT_功能测试]] | QRS 中的“功能测试” |
| 申办方从多次评估中算出的最佳应答、缓解持续时间、DoR | ADaM（ADRS） | IG 明确：RS 只放**采集到的**（含评价者/采集工具产生的）记录，不放申办方派生结果 |
| 单个实验室指标 | [[LB_实验室检查]] | 不是综合判断 |
| 生存状态（存活/死亡） | [[SS_受试者状态]] | 是受试者状态，不是疾病反应 |

> **零基础提示：RS、TU、TR 到底怎么分工？**
> 把肿瘤学数据想成三层：
> 1. **TU（Tumor Identification）**：发现了哪些病灶？在哪个器官、哪一侧、是靶病灶还是非靶病灶？——**“有哪些”**。
> 2. **TR（Tumor Results）**：每个病灶这次量出来多大？——**“多大”**。
> 3. **RS（Response）**：按 RECIST 规则综合这些尺寸，这次评价是 CR、PR、SD 还是 PD？——**“怎么样”**。
>
> 所以 RS 里**不应该出现毫米数**；TR 里**不应该出现 CR/PR**；TU 里**不应该出现尺寸**。三层用 `TRLNKID`/`TRLNKGRP` 与 `RSLNKID`/`RSLNKGRP` 串起来，关系再登记到 [[RELREC_记录关系]]。

---

## 2. 数据集结构

| 项目 | 内容 |
|---|---|
| 所属类别 | Findings（发现类） |
| 数据集文件 | `rs.xpt` |
| 数据集 Label | Disease Response and Clin Classification |
| 结构（one record per …） | **One record per response assessment or clinical classification assessment per time point per visit per subject per assessor per medical evaluator**（每个受试者、每个时间点/访视、每个评价者、每个医学评价人、每项评估一行） |
| Key 变量 | `STUDYID, USUBJID, RSTESTCD, RSCAT, RSEVAL, VISITNUM`（v3.4 结构定义；`RSSEQ` 为保证记录唯一的技术序号，业务上还需 `RSEVALID`/`RSTPTNUM` 才能区分同一角色下的多次评价） |
| 是否有 `--SEQ` | **有**，`RSSEQ` 为 Req，受试者内唯一 |
| 典型记录量级 | 受试者数 × 评估时点（每 6～8 周一次）× 评估项（靶/非靶/新病灶/总体，约 3～5 项）× 评价者（1～2 套）；肿瘤研究常见几千到几万行 |
| 排序 | 通常按 `USUBJID`、`RSCAT`、`VISITNUM`/`RSTPTNUM`、`RSEVAL`、`RSEVALID`、`RSSEQ` 排序 |
| 变量前缀 | `RS` |

**“per assessor per medical evaluator”是什么意思**：同一个时点，研究者评一套、独立评审（IRC）再评一套，甚至 IRC 内部有放射科医生 1、放射科医生 2 各评一套。每一套都是**独立的记录**，靠 `RSEVAL`（角色）与 `RSEVALID`（具体评价人标识）区分，再用 `RSACPTFL` 标出“最终被接受”的那一套。

**一句话判断**：这条数据是“**综合判断/分类结论**”，就进 RS；是“**某病灶的测量值**”进 TR；是“**某病灶的身份与位置**”进 TU。

---

## 3. 变量逐个说明

按 v3.4 规范表顺序，共 **46 个变量**（含全部 `Perm` 变量）。这是发现类里变量最多的域之一，因为要同时支撑“肿瘤应答”和“临床分类”两种场景；v3.4 相比 v3.3 新增了 `RSMETHOD`。

### 3.1 标识类（Identifier）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| STUDYID | Study Identifier | Char | Identifier | Req | 研究编号 | 全研究统一 |
| DOMAIN | Domain Abbreviation | Char | Identifier | Req | 固定值 `RS` | 每行都填 `RS` |
| USUBJID | Unique Subject Identifier | Char | Identifier | Req | 全研究唯一 | 与 [[DM_人口学]] 一致 |
| RSSEQ | Sequence Number | Num | Identifier | Req | 正整数 | 受试者内唯一，保证记录唯一性并用于排序 |
| RSGRPID | Group ID | Char | Identifier | Perm | 自由文本 | 把一组相关记录串起来（如同一评价者同一时点的全部评估项） |
| RSREFID | Reference ID | Char | Identifier | Perm | 自由文本 | 内部或外部引用标识（如影像系统编号、评审系统工单号） |
| RSSPID | Sponsor-Defined Identifier | Char | Identifier | Perm | 自由文本 | 申办方自定义编号，如 CRF 行号 |
| RSLNKID | Link ID | Char | Identifier | Perm | 自由文本 | 把**本条应答记录**链接到**另一域的单条测量记录**（如某条 TR 记录）；`LNKID` 在 `USUBJID` 内成组 |
| RSLNKGRP | Link Group ID | Char | Identifier | Perm | 自由文本 | 把**本条应答记录**链接到**一组**测量/评估记录（如本次总体应答用到的全部 TR 记录）；`LNKGRP` 在 `USUBJID` 内成组 |

> `RSLNKID` 是“点对点”，`RSLNKGRP` 是“点对面”。做总体应答（`OVRLRESP`）时，通常会用到本次时点的多条 TR 记录（靶病灶若干条 + 非靶病灶若干条），因此用 `RSLNKGRP` 更自然；如果只想追到某一条关键测量，用 `RSLNKID`。

### 3.2 主题与分类（Topic / Grouping）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| RSTESTCD | Assessment Short Name | Char | Topic | Req | 肿瘤：`(ONCRTSCD)`；临床分类：该工具专属 codelist | 评估项短名，≤8 字符、只能字母/数字/下划线。IG 举例 `TRGRESP`、`NTRGRESP`、`OVRLRESP`、`SYMPTDTR`、`CPS0102`。**用哪套 codelist 取决于 `RSCAT`** |
| RSTEST | Assessment Name | Char | Synonym Qualifier | Req | 肿瘤：`(ONCRTS)`；临床分类：该工具专属 codelist | 评估项全名，≤40 字符。IG 举例 `Target Response`、`Non-target Response`、`Overall Response`、`Symptomatic Deterioration`、`CPS01-Ascites` |
| RSCAT | Category for Assessment | Char | Grouping Qualifier | Exp | 肿瘤：`(ONCRSCAT)`；其他临床分类：`(CCCAT)` | 评估所属的**标准/工具**，如 `RECIST 1.1`、`CHILD-PUGH CLASSIFICATION`。原文注：**非肿瘤的临床分类必须填 RSCAT**；肿瘤应答虽为 Exp，实务上也总是填（否则无法知道用的是 RECIST 1.1 还是 iRECIST） |
| RSSCAT | Subcategory | Char | Grouping Qualifier | Perm | 自由文本 | `RSCAT` 的进一步细分，如 `TARGET LESIONS`、`NON-TARGET LESIONS`，或用于区分不同评价标准/版本 |

> **关键理解**：`RSTESTCD` 的 codelist 不是全局唯一的一套，而是**跟着 `RSCAT` 走**。
> - `RSCAT` 属于 `ONCRSCAT`（肿瘤应答标准）→ `RSTESTCD` 用 `ONCRTSCD`、`RSTEST` 用 `ONCRTS`、`RSSTRESC` 用 `ONCRSR`。
> - `RSCAT` 属于 `CCCAT`（其他临床分类）→ `RSTESTCD`/`RSTEST` 按 QRS Naming Rules 使用该工具**专属**的 codelist（例如 `CPS0102` / `CPS01-Ascites`）。
> 所以“`RSTESTCD` 到底允许哪些值”这个问题，必须先回答“`RSCAT` 是什么”。

### 3.3 结果类（Result Qualifier / Variable Qualifier）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| RSORRES | Result or Finding in Original Units | Char | Result Qualifier | Exp | 自由文本，如 `PR`、`SD`、`EQUIVOCAL`、`Increased weakness and weight loss` | 评价者原始判读结果；大小写随采集介质。症状性恶化时这里放**文字描述**，不是 `PD` |
| RSORRESU | Original Units | Char | Variable Qualifier | Perm | `(UNIT)` | `RSORRES` 的单位；应答分类通常为空，评分类工具可能用分 |
| RSSTRESC | Character Result/Finding in Std Format | Char | Result Qualifier | Exp | 肿瘤：`(ONCRSR)`；临床分类：分值/等级 | 标准化结果，如 `CR`、`PR`、`SD`、`PD`、`NE`；临床分类可为分数（如 `8`） |
| RSSTRESN | Numeric Result/Finding in Standard Units | Num | Result Qualifier | Perm | 数值 | `RSSTRESC` 的数值版；肿瘤应答一般**为空**（应答是分类），临床分类评分才填 |
| RSSTRESU | Standard Units | Char | Variable Qualifier | Perm | `(UNIT)` | 标准单位；评分类工具才用 |
| RSSTAT | Completion Status | Char | Record Qualifier | Perm | `(ND)`：`NOT DONE` | 评估未做（如该时点没做影像）；有结果时必须为空 |
| RSREASND | Reason Not Done | Char | Record Qualifier | Perm | 自由文本，如 `All target tumors not evaluated`、`Subject does not have non-target tumors` | 未做的原因，与 `RSSTAT = NOT DONE` 配套 |

> **易混点**：非靶病灶“本来就没有”不是“未评估”。如果受试者基线就没有非靶病灶，应按项目/RECIST 约定记录为 `NTRGRESP = NE` 或不建该条记录，而**不是**随手写 `RSSTAT = NOT DONE`。`RSREASND` 的 IG 示例里确实有 `Subject does not have non-target tumors`，但这类用法必须与方案/RECIST 规则一致，不能成了“省事”的借口。

### 3.4 评价者、方法与标志（Record / Variable Qualifier）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| RSNAM | Vendor Name | Char | Record Qualifier | Perm | 自由文本，如 `ACE IMAGING` | 执行评估的影像/评审供应商名称；研究者自己评时可为空 |
| RSMETHOD | Method of Test or Examination | Char | Record Qualifier | Perm | C158113（QRSMTHOD），如 `CT SCAN`、`MRI`、`PET/CT` | **v3.4 新增**。该项应答/分类所依据的检查或评估方法；用于说明“这个判断是怎么得到的”（如 RECIST 的影像方法、Child-Pugh 的临床+实验室综合判断），与 `RSCAT`（用哪套标准）互补 |
| RSLOBXFL | Last Observation Before Exposure Flag | Char | Record Qualifier | Perm | `(NY)`：`Y` 或空 | `RFXSTDTC` 之前**最后一条非缺失**记录标 `Y`；临床分类多次评估（含基线）时应包含该列 |
| RSBLFL | Baseline Flag | Char | Record Qualifier | Perm | `(NY)`：`Y` 或空 | 申办方定义的基线；仅为向后兼容保留，**权威基线在 ADaM** |
| RSDRVFL | Derived Flag | Char | Record Qualifier | Perm | `(NY)`：`Y` 或空 | 标记派生记录，如由 eCRF/ePRO 工具算出的总分；**申办方派生的应答不应出现在 RS** |
| RSEVAL | Evaluator | Char | Record Qualifier | Perm | `(EVAL)`，如 `INVESTIGATOR`、`INDEPENDENT ASSESSOR`、`ADJUDICATION COMMITTEE`、`RADIOLOGIST` | 给出评价的人的角色。**肿瘤应答期望必填**；一旦数据里混入独立评审，整列就不能有空值（研究者那几行要写 `INVESTIGATOR`） |
| RSEVALID | Evaluator Identifier | Char | Variable Qualifier | Perm | `(MEDEVAL)`，如 `RADIOLOGIST1`、`RADIOLOGIST2` | 区分**同一角色**下的多个评价人。`RSEVALID` 有值时 `RSEVAL` 必填 |
| RSACPTFL | Accepted Record Flag | Char | Record Qualifier | Perm | `(NY)`：`Y` 或空 | 多评价者时，标出“被接受”的那条评估。**必须由独立评审给出，不能由申办方派生** |

> 这四个变量是一组：`RSEVAL` 说“什么角色”，`RSEVALID` 说“这个角色里的哪一位”，`RSACPTFL` 说“最终采信哪一条”，`RSNAM` 说“哪家供应商”。做 IRC 研究时，这四列几乎都要在 spec 里定义清楚。`RSMETHOD` 不属于评价者组合，它回答的是“用什么方法评的”，例如 RECIST 1.1 通常填 `CT SCAN` 或 `MRI`，Child-Pugh 可填 `CLINICAL AND LABORATORY ASSESSMENT`。

> **评估方法（RECIST/WHO 等）怎么落变量**：分两个层次表达。**“用哪套评价标准/工具”** 放 `RSCAT`——如 `RECIST 1.1`、`WHO`、`IRECIST`、`LUGANO CLASSIFICATION`、`CHILD-PUGH CLASSIFICATION`；**“本次判断依据的检查方法”** 放 v3.4 新增的 `RSMETHOD`——如 `CT SCAN`、`MRI`、`PET/CT`、`BONE SCAN`。同一研究混用 RECIST 与 WHO 时必须用 `RSCAT` 区分，不能靠 `RSMETHOD` 或 `RSSCAT` 隐式表达；`RSMETHOD` 应与 [[TR_肿瘤结果]] 中测量所用的方法一致，避免“TR 用 MRI 测、RS 却写 CT”的溯源矛盾。

### 3.5 访视与时间（Timing）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| VISITNUM | Visit Number | Num | Timing | Exp | 数值 | 访视编号，与 [[SV_受试者访视]] 对齐 |
| VISIT | Visit Name | Char | Timing | Perm | 自由文本，如 `WEEK 6` | 方案定义的访视名 |
| VISITDY | Planned Study Day of Visit | Num | Timing | Perm | 整数 | 计划访视日 |
| TAETORD | Planned Order of Element within Arm | Num | Timing | Perm | 整数 | 该评估所属元素在臂内的计划顺序 |
| EPOCH | Epoch | Char | Timing | Perm | `(EPOCH)` | 观察日期所属试验阶段 |
| RSDTC | Date/Time of Assessment | Char | Timing | Exp | ISO 8601 | 评估日期/时间。临床分类若基于多项不同日期的检查，**可以派生**（按项目规则取关键日期） |
| RSDY | Study Day of Assessment | Num | Timing | Perm | 整数，无 0 | `RSDTC` 相对 `RFSTDTC` 的研究日 |

### 3.6 时间点与相对时间（Timing）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| RSTPT | Planned Time Point Name | Char | Timing | Perm | 自由文本 | 计划时间点名称（可相对于末次给药等固定参照） |
| RSTPTNUM | Planned Time Point Number | Num | Timing | Perm | 数值 | `RSTPT` 的数值版，用于排序 |
| RSELTM | Planned Elapsed Time from Time Point Ref | Char | Timing | Perm | ISO 8601 duration | 相对参照点的计划经过时间；不是时刻/日期时间 |
| RSTPTREF | Time Point Reference | Char | Timing | Perm | 自由文本，如 `PREVIOUS DOSE` | `RSELTM`/`RSTPTNUM`/`RSTPT` 的参照点 |
| RSRFTDTC | Date/Time of Reference Time Point | Char | Timing | Perm | ISO 8601 | 上述参照点的实际日期时间 |
| RSEVLINT | Evaluation Interval | Char | Timing | Perm | ISO 8601 duration，如 `-P2M` | 评估所覆盖的回顾区间（如“过去 2 个月”） |
| RSEVINTX | Evaluation Interval Text | Char | Timing | Perm | 自由文本，如 `LIFETIME`、`LAST NIGHT`、`RECENTLY` | 无法用 ISO 8601 表达的时间区间文字 |
| RSSTRTPT | Start Relative to Reference Time Point | Char | Timing | Perm | `(STENRF)`，如 `BEFORE`、`AFTER` | 观察**起点**相对于 `RSSTTPT` 的前后关系（不是所有 CT 值都允许，见 SDTMIG 4.4.7） |
| RSSTTPT | Start Reference Time Point | Char | Timing | Perm | 日期或文本，如 `SCREEN` | `RSSTRTPT` 所参照的起点 |
| RSENRTPT | End Relative to Reference Time Point | Char | Timing | Perm | `(STENRF)`，如 `BEFORE`、`AFTER` | 观察**终点**相对于 `RSENTPT` 的前后关系 |
| RSENTPT | End Reference Time Point | Char | Timing | Perm | 日期或文本，如 `SCREEN`、`STUDY TREATMENT DISCONTINUATION` | `RSENRTPT` 所参照的终点 |

> **易混补充**：
> - `RSTESTCD` / `RSTEST`：短名/全名，且**受 `RSCAT` 约束**；`TRGRESP` 只属于肿瘤应答标准，不能用于 Child-Pugh。
> - `RSCAT` / `RSSCAT`：标准/工具名 vs 其内部细分；`RSCAT` 在非肿瘤临床分类中是必填。
> - `RSORRES` / `RSSTRESC`：原始判读 vs 标准化（`ONCRSR`）；肿瘤应答两者常常字面相同，但语义不同（一个是采集值，一个是标准值）。
> - `RSSTRESN`：肿瘤应答**不用**；临床分类评分才用。
> - `RSLNKID` / `RSLNKGRP`：点对点 vs 点对面；都必须在 [[RELREC_记录关系]] 中有对应关系。
> - `RSEVAL` / `RSEVALID`：角色 vs 具体评价人；后者有值时前者不能空。
> - `RSACPTFL`：不是“最好的那条”，而是“评审委员会接受的那条”，且**不得由申办方派生**。
> - `RSSTRTPT`/`RSSTTPT` 与 `RSENRTPT`/`RSENTPT`：成对使用，描述“观察区间相对于某个参照点”的位置；常用于既往治疗疗效、筛选前进展。
> - **`RSCAT` / `RSMETHOD`**：`RSCAT` 是“用哪套标准/工具”（RECIST 1.1、WHO、Child-Pugh），`RSMETHOD` 是“用什么方法得到本次判断”（CT、MRI、临床评估）。二者不能互相替代：只写 `RSMETHOD` 无法知道判定标准，只写 `RSCAT` 无法知道依据什么检查。
> - **v3.3 与 v3.4 的 RS 规范表里都没有 `RSRESCAT`**：不要因为其他发现类域有 `--RESCAT` 就顺手加一列。若项目确实需要给应答结果再分一层类，应在 spec/cSDRG 中说明理由，或把非标分类放 SUPPRS；擅自加列会被 P21 报“变量不在标准中”。

---

## 4. 关键派生规则

1. **记录何时创建**：每次疾病评估时点（如每 6 周或 8 周），按**评估项 × 评价者 × 评价人**建记录。RECIST 1.1 的典型组合是：靶病灶应答（`TRGRESP`）、非靶病灶应答（`NTRGRESP`）、新病灶（`NEWLPROG`）、总体应答（`OVRLRESP`）。临床分类则按该工具的项目（如 Child-Pugh 的 5 个成分 + 总分/分级）建记录。
2. **`RSTESTCD` / `RSTEST` 映射**：先确定 `RSCAT`，再选 codelist。肿瘤应答用 `ONCRTSCD`/`ONCRTS` 的 Submission Value：`TRGRESP`/`Target Response`、`NTRGRESP`/`Non-target Response`、`NEWLPROG`/`New Lesion Progression`、`OVRLRESP`/`Overall Response`、`BESTRESP`/`Best Response`、`SYMPTDTR`/`Symptomatic Deterioration`。临床分类用该工具专属 codelist（如 `CPS0102`/`CPS01-Ascites`）。
3. **`RSCAT` 填写**：肿瘤应答填标准的 CT 术语（如 `RECIST 1.1`、`LUGANO CLASSIFICATION`、`IRECIST`）；非肿瘤临床分类填 `CCCAT` 中的术语（如 `CHILD-PUGH CLASSIFICATION`）。**判据标准未知或未收集**时，用 `RSCAT = UNSPECIFIED`（原文明确允许），不要空着。
4. **`RSORRES` 采集口径**：填评价者当时给出的原始判读（`PR`、`SD`、`EQUIVOCAL`、`UNEQUIVOCAL`），保留原始大小写。**唯一例外**是症状性恶化：`RSORRES` 放文字描述（如 `Increased weakness and weight loss`），`RSSTRESC` 放标准应答 `PD`——这是 SDTMIG 4.5.1.1“原始结果与标准结果”规则的特例，原文专门注明。
5. **`RSSTRESC` / `RSSTRESN` 派生**：肿瘤应答把 `RSORRES` 映射到 `(ONCRSR)` 的标准值（`CR`/`PR`/`SD`/`PD`/`NE` 等）；`RSSTRESN` 通常为空。临床分类把原始等级/描述映射为分值或等级，`RSSTRESN` 填数值（如 Child-Pugh 总分 8）。
6. **RECIST 1.1 靶病灶判定**（写进派生逻辑，供核对）：
   - `CR`：全部靶病灶消失，且所有病理性淋巴结短径缩小至 **<10 mm**；
   - `PR`：靶病灶直径之和（SLD）较**基线**减少 **≥30%**；
   - `PD`：SLD 较**研究期间最小 SLD** 增加 **≥20%**，且绝对值增加 **≥5 mm**；
   - `SD`：既未达 PR 也未达 PD。
   这些 SLD 计算属于分析层（ADaM/ADTR），RS 只承载“评价者按上述规则给出的结论”。
7. **RECIST 1.1 总体应答判定**（靶 + 非靶 + 新病灶综合）：
   - 出现**明确的新病灶** → `PD`；
   - 靶病灶 `CR` 且非靶病灶 `CR`（且无新病灶）→ `CR`；
   - 靶病灶 `PR` 且非靶病灶非 PD → `PR`；
   - 任一为 `PD` → `PD`；
   - 其余 → `SD`。
   新病灶“可疑/不确定”时可记为 `EQUIVOCAL`，下一次确认 `UNEQUIVOCAL` 后再判 `PD`——这正是 IG 第二个示例演示的场景。
8. **`RSLNKGRP` / `RSLNKID`**：把总体应答（`OVRLRESP`）链接到支撑它的 TR 记录组时，`RSLNKGRP` 与 TR 的 `TRLNKGRP` 取同一值（如 `A2`）；点对点溯源用 `RSLNKID` 对应 `TRLNKID`。**只写链接值不够**：必须在 [[RELREC_记录关系]] 里登记 `RS` 与 `TR`（或 `LB`、`CM`、`PR`）的关系，`RDOMAIN`/`IDVAR`/`IDVARVAL` 要能对上。
9. **`RSEVAL` / `RSEVALID` / `RSACPTFL`**：研究者评一套写 `RSEVAL = INVESTIGATOR`；独立评审写 `INDEPENDENT ASSESSOR`，并用 `RSEVALID` 区分 `RADIOLOGIST1`/`RADIOLOGIST2`。一旦数据里含独立评审，`RSEVAL` **整列不得有空值**。`RSACPTFL = Y` 由独立评审给出，**申办方不得自行派生**；采信规则的分析在 ADaM 完成。
10. **`RSDTC` / `RSDY`**：`RSDTC` 是**评估日期**（影像检查/临床评估日），不是读片日，也不一定是访视日；`RSDY = RSDTC − RFSTDTC`，无 0，日期不完整则不计算。临床分类基于多项不同日期的检查时，`RSDTC` 可按项目规则派生（如取最晚的关键检查日），并在 cSDRG 说明。
11. **最佳总体应答（`BESTRESP`）**：只有当**评价者**（研究者或 IRC）明确给出最佳应答时才进 RS；申办方从时间序列里挑出来的“最佳”属于分析结果，放 ADaM。确认（confirmed）规则（如需两次相隔 ≥4 周的 PR/CR 确认）按方案执行，不要在 RS 里自造确认标志。
12. **症状性恶化（`SYMPTDTR`）**：当临床判断“症状恶化 = 疾病进展”且无影像证据时，建一条 `RSTESTCD = SYMPTDTR` 的记录：`RSORRES` 为症状描述，`RSSTRESC = PD`，`RSCAT` 可为 `PROTOCOL DEFINED RESPONSE CRITERIA`。它通常还会参与总体应答判定，因此要写清与 `OVRLRESP` 的推导关系。
13. **既往治疗/后续治疗疗效**：用 `RSCAT = UNSPECIFIED`（标准未知）+ `RSSTRTPT`/`RSSTTPT`、`RSENRTPT`/`RSENTPT` 表示“在筛选前/研究治疗终止后”。例如 `RSENRTPT = BEFORE` + `RSENTPT = SCREEN` 表示该进展发生在筛选前；`RSSTRTPT = AFTER` + `RSSTTPT = STUDY TREATMENT DISCONTINUATION` 表示后续治疗期间。与 [[CM_合并用药]]/[[PR_操作与程序]] 的关联用 `RSLNKGRP` ↔ `CMLNKGRP`/`PRLNKGRP`。
14. **临床分类的总分/子分数**：如果由评价者记录，算“采集数据”，正常填 `RSORRES`/`RSSTRESC`/`RSSTRESN`；如果由 eCRF/ePRO 等采集工具在后台计算，则 `RSDRVFL = Y`。**注意原文在此处把变量写成了 `RSDRVL`，正确变量名是 `RSDRVFL`**。
15. **`RSSTAT` / `RSREASND`**：评估未做（如受试者未做影像、影像不可评估）才用 `NOT DONE` 并给原因；非靶病灶“不存在”应按 RECIST/方案约定处理，不要滥用 `NOT DONE`。
16. **多标准并存**：同一研究先用 RECIST 1.1、后改用 iRECIST 时，用 `RSCAT` 区分（`RECIST 1.1` vs `IRECIST`），不要靠 `RSSCAT` 隐式表达；否则 CT 校验与跨研究比较都会出问题。
17. **`RSMETHOD` 的填充（v3.4）**：凡提交了应答/分类记录，就应说明依据的检查方法。`RSMETHOD` 写实际使用的检查方法（`CT SCAN`、`MRI`、`PET/CT`、临床评估等），并尽量与同一次评估的 [[TR_肿瘤结果]] 测量方法一致；若同一时点靶病灶用 CT、脑部用 MRI，应按评估项分别填写，不要一条记录混写。

---

## 5. 与其他域的关系

- **与 [[TU_肿瘤识别]]（核心）**：TU 定义“有哪些病灶、在哪里、是靶还是非靶”，并给出 `TULNKID`；RS 通过 `RSLNKID`/`RSLNKGRP` 引用这些病灶记录。**RS 不存位置、不存病灶编号清单**，否则与 TU 重复。TU 的 `TUTESTCD`（如 `TUMIDENT`）描述识别行为，RS 的 `RSTESTCD` 描述应答判定——两者不能混。
- **与 [[TR_肿瘤结果]]（核心）**：TR 存每个病灶每次的测量值（`DIAMETER`、`TUMSTATE` 等），RS 存综合后的应答。TR 的 `TRLNKGRP` 与 RS 的 `RSLNKGRP` 取同一值，即“这一组测量支撑了这一条总体应答”；点对点用 `TRLNKID` ↔ `RSLNKID`。v3.4 的 `RSMETHOD` 应与支撑该判断的 TR 记录的测量方法（`TRMETHOD`）一致。**RS 里出现毫米数、TR 里出现 CR/PR，都是典型分层错误。**
- **与 [[DM_人口学]]**：`USUBJID` 一致；`RSDY` 依赖 `DM.RFSTDTC`；死亡日期 `DTHDTC` 与肿瘤应答的“进展后死亡”分析相关，但不在 RS 内重复。
- **与 [[SV_受试者访视]] / [[TV_试验访视]]**：`VISITNUM`/`VISIT`/`VISITDY` 来自访视体系；肿瘤评估往往有独立的“影像访视”，需在 TV 与 SV 中对齐。
- **与 [[TD_试验疾病评估]] / [[TM_试验疾病里程碑]]**：TD 定义计划评估区间（如每 8 周 ±7 天），TM 定义计划里程碑（如进展、死亡）；RS 的 `VISITNUM`/`RSTPTNUM` 应与 TD 的计划对齐，实际是否按时由 SV 反映。
- **与 [[LB_实验室检查]]**：某些应答标准会用到实验室指标（如骨髓瘤的 M 蛋白、CLL 的淋巴细胞计数）。**源数据必须留在 LB**，RS 只放综合判断；两者用 RELREC 关联。
- **与 [[CM_合并用药]] / [[PR_操作与程序]]**：既往化疗/放疗的疗效、后续治疗期间的进展，用 `RSLNKGRP` ↔ `CMLNKGRP`/`PRLNKGRP` 关联；`RSSTRTPT`/`RSENRTPT` 表达时间关系。
- **与 [[QS_问卷]] / [[FT_功能测试]]**：三者同属 QRS。问卷/量表 → QS；功能测试 → FT；疾病反应与临床分类 → RS。像“症状性恶化”这种基于临床判断的进展，仍属 RS，不进 QS。
- **与 [[SUPP_补充限定]]（SUPPRS）**：标准变量放不下的信息（如具体读片软件版本、评审批次号、非标评分说明）走 SUPPRS，`RDOMAIN = RS`、`IDVAR = RSSEQ`。
- **与 [[RELREC_记录关系]]**：`RSLNKID`/`RSLNKGRP` 只提供“链接值”，真正的域间关系必须在 RELREC 中登记；肿瘤研究里 RS–TR、RS–TU、RS–LB 的关系是高频检查点。
- **与 ADaM（ADRS/ADTR）**：最佳应答、确认应答、缓解持续时间（DoR）、至进展时间（TTP）等分析派生量都在 ADaM；**不要把 ADaM 结果反填回 RS**，否则违反“RS 只放采集数据”的原则。

---

## 6. 完整示例记录

这个例子演示一位受试者按 **RECIST 1.1** 做两次肿瘤评估：第 6 周靶病灶 `PR`、非靶病灶 `SD`、总体 `PR`；第 12 周靶病灶 `PD`、出现**明确的新病灶**、总体 `PD`。`RFSTDTC = 2024-03-01`，故第 6 周 `RSDY = 41`、第 12 周 `RSDY = 83`。

| STUDYID | DOMAIN | USUBJID | RSSEQ | RSLNKGRP | RSTESTCD | RSTEST | RSCAT | RSMETHOD | RSORRES | RSSTRESC | RSEVAL | VISITNUM | VISIT | RSDTC | RSDY |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| ABC-001 | RS | ABC-001-001 | 1 | | TRGRESP | Target Response | RECIST 1.1 | CT SCAN | PR | PR | INVESTIGATOR | 40 | WEEK 6 | 2024-04-10 | 41 |
| ABC-001 | RS | ABC-001-001 | 2 | | NTRGRESP | Non-target Response | RECIST 1.1 | CT SCAN | SD | SD | INVESTIGATOR | 40 | WEEK 6 | 2024-04-10 | 41 |
| ABC-001 | RS | ABC-001-001 | 3 | A2 | OVRLRESP | Overall Response | RECIST 1.1 | CT SCAN | PR | PR | INVESTIGATOR | 40 | WEEK 6 | 2024-04-10 | 41 |
| ABC-001 | RS | ABC-001-001 | 4 | | TRGRESP | Target Response | RECIST 1.1 | CT SCAN | PD | PD | INVESTIGATOR | 60 | WEEK 12 | 2024-05-22 | 83 |
| ABC-001 | RS | ABC-001-001 | 5 | | NEWLPROG | New Lesion Progression | RECIST 1.1 | CT SCAN | UNEQUIVOCAL | UNEQUIVOCAL | INVESTIGATOR | 60 | WEEK 12 | 2024-05-22 | 83 |
| ABC-001 | RS | ABC-001-001 | 6 | A3 | OVRLRESP | Overall Response | RECIST 1.1 | CT SCAN | PD | PD | INVESTIGATOR | 60 | WEEK 12 | 2024-05-22 | 83 |

**这个例子在演示什么**：

- 每个评估时点有三类记录：靶病灶应答、非靶病灶应答、总体应答（第 12 周多一条新病灶）。它们**不是**一条记录里三个字段，而是三/四条记录。
- 总体应答行带 `RSLNKGRP = A2`/`A3`，表示“这一条总体结论是由 A2/A3 那一组 TR 测量支撑的”；TR 里应有相同 `TRLNKGRP` 的记录，RELREC 中也应有 `RS–TR` 的关系登记。
- 第 12 周“新病灶”用独立记录 `NEWLPROG` 表达，值为 `UNEQUIVOCAL`（若不确定则为 `EQUIVOCAL`，如 IG 第二个示例）；总体应答据此判为 `PD`。
- 所有行 `RSEVAL = INVESTIGATOR`，说明是研究者评价。如果同一时点还有 IRC 数据，应另起一套记录，`RSEVAL = INDEPENDENT ASSESSOR`、`RSEVALID = RADIOLOGIST 1`，并用 `RSACPTFL` 标出被接受的那套。
- v3.4 新增的 `RSMETHOD = CT SCAN` 说明这些应答判断基于 CT 影像，与 TR 中同一时点的 CT 测量方法一致；若某次评估改用 MRI，应如实写 `MRI`，不要照抄前一次。
- `RSSTRESN` 全空：肿瘤应答是分类变量，不填数值；如果这是 Child-Pugh 分类，`RSSTRESN` 才会承载总分。

---

## 7. 常见错误与 Pinnacle 21 常报问题

1. **`RSCAT` 为空**：非肿瘤临床分类中 `RSCAT` 实质必填；肿瘤应答空着也无法判断用的是哪套标准。P21 常见提示大意是“RSCAT is null / not in codelist”。
2. **`RSCAT` 与 `RSTESTCD` 不匹配**：`RSCAT = CHILD-PUGH CLASSIFICATION` 却用 `TRGRESP`；或 `RSCAT = RECIST 1.1` 却用 `CPS0102`。因为 `RSTESTCD` 的 codelist 由 `RSCAT` 决定，这类错误会同时触发 CT 与逻辑检查。
3. **`RSTESTCD` 不在对应 CT**：大小写不对（`trgresp`）、超过 8 字符、含空格，或用了非该标准的自创缩写。
4. **`RSORRES` 里放测量值**：如 `RSORRES = 32`（毫米），这是 TR 的内容；RS 只放判读结论。
5. **症状性恶化写反**：`SYMPTDTR` 的 `RSORRES` 直接写 `PD`，丢掉了症状描述；正确是 `RSORRES = 症状文本`、`RSSTRESC = PD`。
6. **申办方派生的最佳应答进了 RS**：`BESTRESP` 不是评价者给的，而是编程从时间序列挑的，应放 ADaM。P21/审阅常见提示大意是“record not traceable to assessor”。
7. **`RSACPTFL` 由申办方填写**：原文明确不得派生；必须来自独立评审的采信结果。
8. **`RSLNKGRP` 有值但 RELREC 里没有对应关系**：链接值成了“孤儿”；或 `RSLNKGRP` 与 `TRLNKGRP` 取值不一致，导致溯源断裂。
9. **`RSEVAL` 有空值但数据里混有独立评审**：只要包含 IRC 数据，研究者行也必须写 `INVESTIGATOR`，否则整列不完整。
10. **`RSEVALID` 有值而 `RSEVAL` 为空**：违反“`RSEVALID` 有值时 `RSEVAL` 必填”。
11. **`RSSTAT = NOT DONE` 却有 `RSORRES`/`RSSTRESC`**：状态与结果互斥；P21 常见提示大意是“Result present when --STAT = NOT DONE”。
12. **把“无非靶病灶”写成 `NOT DONE`**：造成“未评估”与“本来就没有”混淆，影响总体应答判定。
13. **`RSDTC` 用了读片日期**：影像检查日与读片日可能相差数周，用错会把 `RSDY` 整体推移，影响 TTP 分析。
14. **`RSDY` 出现 0 或差一天**：`RSDTC = RFSTDTC` 时应为 1；`RFSTDTC` 缺失时不计算。
15. **`RSSEQ` 重复**：合并研究者与 IRC 两套数据、或合并多个评估项时最常见。
16. **同一时点多个评价者未区分**：两套记录 `RSEVAL`/`RSEVALID` 都一样，审阅者无法判断哪套是 IRC；或 `RSACPTFL` 两条都为 `Y`。
17. **`RSDRVFL` 该标不标**：eCRF 自动计算的总分当成采集数据，`RSORRES` 又为空，来源无法解释。
18. **`RSSTRESC` 用了非标准值**：如 `PARTIAL RESPONSE`、`PR（部分缓解）`，而 `(ONCRSR)` 要求 `PR`。
19. **（v3.4）仍按 3.3 的 45 变量表建 spec**：漏掉新增的 `RSMETHOD`，define 与数据集都没有该列，审阅者无法知道应答依据的检查方法。
20. **（v3.4）`RSMETHOD` 填错对象**：把标准名（`RECIST 1.1`）写进 `RSMETHOD`，或把评价者角色（`INVESTIGATOR`）写进去；`RSMETHOD` 只放检查/评估方法，标准名归 `RSCAT`、评价者归 `RSEVAL`。
21. **（v3.4）`RSMETHOD` 与 TR 的测量方法矛盾**：同一次评估在 RS 写 `CT SCAN`，TR 的 `TRMETHOD` 却是 `MRI`；除非确有两套检查，否则应统一并能在 RELREC 中追溯。

---

## 8. v3.4 与 v3.3 差异（对照）

**v3.4 基线**：RS 在 SDTMIG v3.4（对应 SDTM v2.0）中仍是 Findings 域，`rs.xpt`，结构为“每受试者、每时间点/访视、每评价者、每医学评价人、每项应答/分类评估一行”，Key 为 `STUDYID, USUBJID, RSTESTCD, RSCAT, RSEVAL, VISITNUM`，共 **46 个变量**（v3.3 为 45 个）。核心建模原则不变：位置在 [[TU_肿瘤识别]]、测量在 [[TR_肿瘤结果]]、判断在 RS。

| 变化 | v3.3 | v3.4 | 影响 |
|---|---|---|---|
| 新增变量 | — | `RSMETHOD`（Method of Test or Examination，Record Qualifier，Perm，C158113/QRSMTHOD） | 可结构化记录应答判断依据的检查方法（CT、MRI、PET/CT、临床评估），补上“标准 + 方法”的另一半信息 |
| 删除变量 | — | 无 | — |
| 角色/Core | `RSMETHOD` 不存在 | 新增变量为 Record Qualifier、Perm | 不影响既有变量角色；spec 需新增一列并定义 CT |
| 结构/CT | 45 变量；结构同左 | 46 变量；结构不变；`(ONCRSCAT)`/`(ONCRTSCD)`/`(ONCRTS)`/`(ONCRSR)`/`(CCCAT)`/`(MEDEVAL)` 随 CT 版本更新 | 需按 v3.4 CT 复核 `RSCAT`、`RSTESTCD`、`RSEVALID` 取值 |

**从 3.3 升级到 3.4 的动作**：①在 spec 与数据集中新增 `RSMETHOD`，为每条应答/分类记录填写检查或评估方法，并与 TR 的测量方法核对；②按 v3.4 CT 复核 `RSCAT`（RECIST 1.1、WHO、iRECIST、Lugano 等）、`RSTESTCD`/`RSTEST`、`RSSTRESC` 与 `RSEVALID`；③更新 define 的 `SDTMIGVER = 3.4`、`SDTMVER = 2.0`，并在 value-level metadata 中保留 `RSCAT` 与 `RSMETHOD` 的组合；④确认 RELREC 中 RS–TR、RS–TU 的关系仍完整。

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
- [[TR_肿瘤结果]]
- [[QS_问卷]]
- [[FT_功能测试]]
- [[LB_实验室检查]]
- [[SV_受试者访视]]
- [[TV_试验访视]]
- [[TD_试验疾病评估]]
- [[TM_试验疾病里程碑]]
- [[CM_合并用药]]
- [[PR_操作与程序]]
- [[SS_受试者状态]]
- [[SUPP_补充限定]]
- [[RELREC_记录关系]]
- [[09_DefineXML与Pinnacle21]]
- [[10_版本差异_v3.3与v3.4]]
