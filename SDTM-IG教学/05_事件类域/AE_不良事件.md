---
title: AE 不良事件（Adverse Events）
tags:
  - SDTM
  - SDTMIG34
  - 事件类
  - AE
category: 事件类域
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
related:
  - "[[00_SDTM教程总索引]]"
  - "[[DS_处置]]"
  - "[[MH_病史]]"
  - "[[CE_临床事件]]"
  - "[[SUPP_补充限定]]"
  - "[[RELREC_记录关系]]"
created: 2026-12-06
---

# AE 不良事件（Adverse Events）

> 一句话：AE 记录“受试者用药后发生的、不一定是药物引起的任何不良医学事件”，一个事件一行；它是安全性分析的地基，也是审阅者最先翻的域。
>
> 读者定位：零基础。读完能看懂 AE 的 spec，能分清“严重程度”和“严重性”，能判断一个事件该进 AE 还是 MH/CE/DS，能自己写出可过 P21 的 AE 记录。

分类：事件类域 ｜ 总索引：[[00_SDTM教程总索引]] ｜ 相关：[[DS_处置]]、[[MH_病史]]、[[CE_临床事件]]、[[SUPP_补充限定]]、[[RELREC_记录关系]]

---

## 1. 用途与适用场景

AE（Adverse Events，不良事件）是 Events 类别里最核心的域，回答四个问题：

1. **发生了什么**：`AETERM`（报告术语）、`AEDECOD`（词典编码后的 Preferred Term）。
2. **有多重**：`AESEV`（严重程度/强度）或 `AETOXGR`（毒性分级）。
3. **是不是 SAE**：`AESER`，以及 `AESDTH`、`AESHOSP`、`AESLIFE`、`AESDISAB`、`AESCONG`、`AESMIE` 等严重性标准。
4. **和试验药什么关系、怎么处理、结局如何**：`AEREL`、`AEACN`、`AEOUT`、`AESTDTC`/`AEENDTC`。

**什么时候用**：

- 受试者签署知情同意并进入研究后，发生的任何不良医学事件，无论是否与试验药有关，按方案要求应收集的，都进 AE。
- 筛选期发生的、方案要求收集的“治疗前事件”（pre-treatment events）也可以进 AE；是否收集要与监管方沟通，并以方案为准。
- 疫苗试验中，方案把某些“征集性事件”当作安全性事件收集时，也进 AE，并用 `AEPRESP = Y` 标明是预先列出的。

**什么时候不用 / 不能用**：

- **入组前的病史**不进 AE，进 [[MH_病史]]。判断线通常是“知情同意/首次给药之前”还是之后；方案另有规定的按方案。
- **研究状态、知情、随机、完成、退出、失访、死亡**这类“受试者走到哪一步”的记录，进 [[DS_处置]]，不进 AE。
- **方案偏离**进 [[DV_方案偏离]]，不要因为“偏离导致 AE”就把偏离本身写进 AE。
- **住院、门诊、急诊这类医疗接触本身**进 [[HO_医疗接触]]；住院的“原因”如果是 AE，则在 AE 里记录该事件，HO 记录“住过院”这一接触。
- **疾病本身的症状、方案规定不算 AE 的疗效终点事件**可能进 [[CE_临床事件]]；例如偏头痛试验中偏头痛发作本身按方案不算 AE，就放 CE。
- **实验室检查原始结果**进 [[LB_实验室检查]]；只有研究者判断为具有临床意义、构成 AE 时，才另建 AE 记录。
- 已经判定为“无不良事件”的受试者，**不要**提交一条“NO AE”记录；AE 只放真正发生的事件。

**补充：治疗中出现的不良事件（TEAE）与治疗前事件**

很多项目会区分“治疗中出现的不良事件”（treatment-emergent adverse event，TEAE）和“治疗前事件”。TEAE 不是 SDTM 的标准变量，而是分析阶段的概念：通常指首次给药后新发生，或给药前已存在但在给药后加重的 AE。SDTM 层面仍按事件逐条记录，通过 `AESTDTC` 与 `RFXSTDTC` 的时间先后来判断；研究者判断“加重”时，应在 `AETERM`/`AEMODIFY` 或补充信息中写清“worsening”，而不是自造 `AETEAE` 变量。治疗前事件是否提交，按方案和监管沟通决定；一旦提交，同样使用 AE 域，不要另开“PRE-AE”域。

**SAE 的六类标准（ICH E2A）**

| 严重性类别 | 对应变量 | 通俗解释 |
|---|---|---|
| 导致死亡 | `AESDTH` | 事件的结果是受试者死亡 |
| 危及生命 | `AESLIFE` | 事件发生时受试者面临死亡风险，不等于“致命” |
| 需住院或延长住院 | `AESHOSP` | 因事件入院，或原本住院被延长 |
| 持续或显著残疾/功能丧失 | `AESDISAB` | 事件造成长期或显著的功能损害 |
| 先天畸形/出生缺陷 | `AESCONG` | 事件与先天异常或出生缺陷有关 |
| 其他医学重要事件 | `AESMIE` | 未满足上述标准，但医学上重要，可能需干预防止上述结局 |

`AESCAN`（涉及癌症）和 `AESOD`（过量用药时发生）是历史遗留类别，不属于 ICH E2A 的 SAE 定义，但在一些旧研究或特定监管要求下仍可能使用。判断 SAE 时，先看是否满足六类标准，再看研究者总体判断；不能因为“住院方便观察”就把非医学必要住院当成 SAE，也不能因为事件“很重”就自动判 SAE。

> **零基础提示：AE 不是“化验单”，是“事件”。**
> 一次头痛、一次呕吐、一次皮疹，各是一条 AE 记录；而“第 3 次访视血压 150/95”是发现类域（VS）的记录。AE 关注的是“受试者身上发生了什么事”，所以它的 Topic 变量是 `AETERM`，而不是 `AETESTCD`。

**写 AE 之前先问自己四个问题**：第一，这件事是入组前就有还是入组后新发/加重？前者可能进 MH，后者才可能进 AE。第二，方案是否要求把它作为 AE 收集？如果方案明确排除（如疗效终点事件），它可能进 CE。第三，它是不是“实际发生”的事件？没有发生就不要建记录。第四，它的开始日、结束日、严重性、因果关系分别来自哪里？把来源想清楚，再落 `AESTDTC`、`AESER`、`AEREL`。这四个问题能挡住大部分“放错域”和“字段乱填”的错误。

---

## 2. 数据集结构

| 项目 | 内容 |
|---|---|
| 所属类别 | Events（事件类域） |
| 数据集文件 | `ae.xpt` |
| 数据集 Label | Adverse Events |
| 结构（one record per …） | **One record per adverse event per subject**（每个受试者的每个不良事件一行） |
| Key 变量 | `STUDYID, USUBJID, AEDECOD, AESTDTC`（v3.4 结构 Key；行唯一性另由 `AESEQ` 保证） |
| 是否有 `--SEQ` | **有**，`AESEQ` 为 Req，必须在受试者内唯一 |
| 典型记录量级 | 一个研究几百到几万条；肿瘤、疫苗、长期随访研究可达数万条，远多于受试者数 |
| 排序 | 通常按 `USUBJID, AESEQ` 排序 |
| 变量前缀 | `AE` |

**一句话判断“什么进、什么不进”**：同一个受试者、同一个“事件定义”下的一次不良医学事件进 AE；受试者的既往病史进 MH；受试者的研究流程状态进 DS；医疗接触本身进 HO。

**“一个事件”的边界由申办方定义**。IG 允许两种常见做法：

- **合并式**：一次事件从开始到结束只提交一条，严重程度、因果性、严重性取整个过程中的最高级别。
- **拆分式**：严重程度、因果性、严重性发生变化时，新建一条记录，认为每次变化代表不同事件；也可用 `AEGRPID` 把同一事件的多个记录串起来。

不管选哪种，数据集级元数据必须说清楚“one record per …”到底怎么定义，否则审阅者无法解释发生率。

---

## 3. 变量逐个说明

以下严格按 v3.4 规范表顺序列出 **全部 60 个变量**，包括所有 `Perm` 变量。`Type`、`Role`、`Core` 与 v3.4 源表逐行一致；其中 7 个是 v3.4 新增的器械/操作相关变量。

### 3.1 标识类（Identifier）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| STUDYID | Study Identifier | Char | Identifier | Req | 研究编号 | 全研究统一，所有域一致 |
| DOMAIN | Domain Abbreviation | Char | Identifier | Req | 固定 `AE` | 本域两字母缩写 |
| USUBJID | Unique Subject Identifier | Char | Identifier | Req | 全研究唯一 | 与 DM 同一套编号，跨域必须一致 |
| SPDEVID | Sponsor Device Identifier | Char | Identifier | Perm | 自由文本（如 `DEV-0001`） | **申办方器械标识**：器械相关 AE 用它指向 [[DI_器械标识]] 中的器械，同一 SPDEVID 在 DI 中描述型号/序列号；非器械研究留空 |
| AESEQ | Sequence Number | Num | Identifier | Req | 任意有效数字 | 受试者内唯一；常按事件发生顺序编号 |
| AEGRPID | Group ID | Char | Identifier | Perm | 自由文本/数字 | 把同一事件的拆分记录串成一组；不能替代 `AECAT`/`AESCAT` |
| AEREFID | Reference ID | Char | Identifier | Perm | 自由文本 | 外部/内部参考号，如 SAE 报告表编号 |
| AESPID | Sponsor-Defined Identifier | Char | Identifier | Perm | 自由文本 | 申办方自定义行号，如 CRF 上的 AE 行号 |

### 3.2 主题与编码类（Topic / Synonym / Variable Qualifier）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| AETERM | Reported Term for the Adverse Event | Char | Topic | Req | 自由文本 | **报告术语原文**，AE 的 Topic，必须有值 |
| AEMODIFY | Modified Reported Term | Char | Synonym Qualifier | Perm | 自由文本 | 为编码方便而修改后的术语；修改动作要有 SOP 依据 |
| AELLT | Lowest Level Term | Char | Variable Qualifier | Exp | MedDRA | MedDRA  Lowest Level Term 文本 |
| AELLTCD | Lowest Level Term Code | Num | Variable Qualifier | Exp | MedDRA | LLT 的数字代码 |
| AEDECOD | Dictionary-Derived Term | Char | Synonym Qualifier | Req | MedDRA | 词典编码后的 **Preferred Term（PT）**，必须有值 |
| AEPTCD | Preferred Term Code | Num | Variable Qualifier | Exp | MedDRA | PT 的数字代码 |
| AEHLT | High Level Term | Char | Variable Qualifier | Exp | MedDRA | 主要 SOC 下的 HLT 文本 |
| AEHLTCD | High Level Term Code | Num | Variable Qualifier | Exp | MedDRA | HLT 代码 |
| AEHLGT | High Level Group Term | Char | Variable Qualifier | Exp | MedDRA | 主要 SOC 下的 HLGT 文本 |
| AEHLGTCD | High Level Group Term Code | Num | Variable Qualifier | Exp | MedDRA | HLGT 代码 |

> 只有 MedDRA 编码的提交才需要 `AELLT`、`AELLTCD`、`AEPTCD`、`AEHLT`、`AEHLTCD`、`AEHLGT`、`AEHLGTCD`、`AEBDSYCD`、`AESOC`、`AESOCCD`。非 MedDRA 编码不要硬填这些列。

### 3.3 分组类（Grouping Qualifier）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| AECAT | Category for Adverse Event | Char | Grouping Qualifier | Perm | `*` | 预先定义的事件大类，如 `BLEEDING`、`NEUROPSYCHIATRIC` |
| AESCAT | Subcategory for Adverse Event | Char | Grouping Qualifier | Perm | `*` | `AECAT` 的进一步细分，如 `NEUROLOGIC` |
| AEPRESP | Pre-Specified Adverse Event | Char | Variable Qualifier | Perm | `(NY)`：`Y` 或空 | `Y` 表示该事件在 CRF 上预先列出；自发报告为空 |

**`AECAT`/`AESCAT` 的使用边界**：它们用于“事先定义”的分类（如特别关注的不良事件专用 CRF 页），不能与 `AEDECOD`/`AEBODSYS` 的词典分类重复，也不能用于事后加的“临床显著”标签。

### 3.4 记录限定类（Record Qualifier）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| AEBODSYS | Body System or Organ Class | Char | Record Qualifier | Exp | MedDRA | 申办方用于分析/汇总的 SOC；多轴词典下不一定等于 primary SOC |
| AEBDSYCD | Body System or Organ Class Code | Num | Variable Qualifier | Exp | MedDRA | `AEBODSYS` 对应的 SOC 代码 |
| AESOC | Primary System Organ Class | Char | Variable Qualifier | Exp | MedDRA | MedDRA 的 **primary SOC** 文本 |
| AESOCCD | Primary System Organ Class Code | Num | Variable Qualifier | Exp | MedDRA | primary SOC 代码；若分析用 primary SOC，则与 `AEBDSYCD` 相同 |
| AELOC | Location of Event | Char | Record Qualifier | Perm | `(LOC)` | 事件解剖部位，如皮疹在 `ARM` |
| AESEV | Severity/Intensity | Char | Record Qualifier | Perm | `(AESEV)`：`MILD` / `MODERATE` / `SEVERE` | 严重程度/强度，不是“严重性” |
| AESER | Serious Event | Char | Record Qualifier | Exp | `(NY)`：`Y` / `N` | 是否为 SAE；Y/N 必须有值（若收集） |
| AEACN | Action Taken with Study Treatment | Char | Record Qualifier | Exp | `(ACN)` | 因事件对**试验治疗**采取的行动 |
| AEACNOTH | Other Action Taken | Char | Record Qualifier | Perm | 自由文本 | 与试验治疗剂量无关的其他处理 |
| AEACNDEV | Action Taken with Device | Char | Record Qualifier | Perm | C111110（DEACNDEV） | **对器械采取的行动**（停用/调整/更换等）；只写对器械的动作，对试验药的动作仍用 `AEACN` |
| AEREL | Causality | Char | Record Qualifier | Exp | `*` | 研究者对事件与试验治疗因果关系的判断 |
| AERLDEV | Relationship of Event to Device | Char | Record Qualifier | Perm | 自由文本/见 CT | 研究者判断事件与**器械**的关系；与 `AEREL`（对试验药）是两个不同对象 |
| AERELNST | Relationship to Non-Study Treatment | Char | Record Qualifier | Perm | 自由文本 | 事件是否更可能由非试验药导致 |
| AEPATT | Pattern of Adverse Event | Char | Record Qualifier | Perm | `*` | 事件随时间模式，如 `INTERMITTENT`、`CONTINUOUS` |
| AEOUT | Outcome of Adverse Event | Char | Record Qualifier | Perm | `(OUT)` | 事件结局，如 `RECOVERED/RESOLVED`、`FATAL` |
| AESCAN | Involves Cancer | Char | Record Qualifier | Perm | `(NY)` | 是否涉及癌症；legacy 严重性标准，不属于 ICH E2A |
| AESCONG | Congenital Anomaly or Birth Defect | Char | Record Qualifier | Perm | `(NY)` | 是否导致先天畸形/出生缺陷 |
| AESDISAB | Persist or Signif Disability/Incapacity | Char | Record Qualifier | Perm | `(NY)` | 是否导致持续或显著残疾/功能丧失 |
| AESDTH | Results in Death | Char | Record Qualifier | Perm | `(NY)` | 是否导致死亡 |
| AESHOSP | Requires or Prolongs Hospitalization | Char | Record Qualifier | Perm | `(NY)` | 是否导致住院或延长住院 |
| AESLIFE | Is Life Threatening | Char | Record Qualifier | Perm | `(NY)` | 是否危及生命 |
| AESOD | Occurred with Overdose | Char | Record Qualifier | Perm | `(NY)` | 是否在过量用药情况下发生；legacy 标准 |
| AESMIE | Other Medically Important Serious Event | Char | Record Qualifier | Perm | `(NY)` | 是否属于其他医学重要严重事件 |
| AESINTV | Needs Intervention to Prevent Impairment | Char | Record Qualifier | Perm | C66742（NY） | 是否需要干预以防止永久性损伤/功能损害 |
| AEUNANT | Unanticipated Adverse Device Effect | Char | Record Qualifier | Perm | C66742（NY） | 是否为非预期严重器械不良反应（UADE） |
| AERLPRT | Rel of AE to Non-Dev-Rel Study Activity | Char | Record Qualifier | Perm | 自由文本/见 CT | 该事件与**非器械相关的研究操作/活动**（如方案规定的检查、操作）的关系 |
| AERLPRC | Rel of AE to Device-Related Procedure | Char | Record Qualifier | Perm | 自由文本/见 CT | 该事件与**器械相关操作/程序**（如植入、器械使用操作）的关系 |
| AECONTRT | Concomitant or Additional Trtmnt Given | Char | Record Qualifier | Perm | `(NY)` | 是否因该事件给予其他治疗 |
| AETOXGR | Standard Toxicity Grade | Char | Record Qualifier | Perm | `*` | 按 CTCAE 等标准毒性量表的分级；数字量表只写数字 |

> `AESER` 是“总闸门”。若 CRF 先问“是否严重”，再勾选严重性类别，则 `AESER = N` 时各 `AESxxx` 可以为空；若 `AESER = Y`，至少有一个严重性类别为 `Y`。反过来，如果每个类别都单独收集，则 `AESER` 可由这些类别派生。

### 3.5 时间类（Timing）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| TAETORD | Planned Order of Element within Arm | Num | Timing | Perm | 整数 | 事件开始时所在元素在臂内的计划顺序 |
| EPOCH | Epoch | Char | Timing | Perm | `(EPOCH)` | **按 `AESTDTC` 判断**事件开始所属的试验阶段 |
| AESTDTC | Start Date/Time of Adverse Event | Char | Timing | Exp | ISO 8601 | 事件开始日期/时间，允许部分日期 |
| AEENDTC | End Date/Time of Adverse Event | Char | Timing | Exp | ISO 8601 | 事件结束日期/时间；未结束可空 |
| AESTDY | Study Day of Start of Adverse Event | Num | Timing | Perm | 整数，无 0 | 开始日相对 `RFSTDTC` 的研究日 |
| AEENDY | Study Day of End of Adverse Event | Num | Timing | Perm | 整数，无 0 | 结束日相对 `RFSTDTC` 的研究日 |
| AEDUR | Duration of Adverse Event | Char | Timing | Perm | ISO 8601 duration | 仅在 CRF 直接收集持续时间且不由起止日期推导时使用 |
| AEENRF | End Relative to Reference Period | Char | Timing | Perm | `(STENRF)` | 未结束事件相对 `RFSTDTC`/`RFENDTC` 参考期的位置 |
| AEENRTPT | End Relative to Reference Time Point | Char | Timing | Perm | `(STENRF)` | 未结束事件相对另一参考时间点的位置 |
| AEENTPT | End Reference Time Point | Char | Timing | Perm | 日期或文本 | `AEENRTPT` 所指向的参考时间点 |

> **器械相关 AE 的 7 个新增变量怎么分工**：`SPDEVID` 指向 DI 中的器械；`AEACNDEV`、`AERLDEV` 记录“对器械做了什么 / 事件与器械是否相关”；`AESINTV`、`AEUNANT` 回答“是否需干预防止损害 / 是否非预期严重器械不良反应”；`AERLPRT`、`AERLPRC` 则把事件归因到**研究操作**（非器械相关 / 器械相关）。这里的“关系”是事件与操作或器械的关系，**不是**本 AE 与另一条更早 AE 的父子关系——AE 的父子/分组关系用 `AEGRPID` 或 [[RELREC_记录关系]] 表达。

> 规范表里没有 `AEDTC`。v3.4 IG 在 Assumptions 里明确说“Additional timing variables (such as AEDTC) may be used when appropriate”，即可以按需增加收集日期 `AEDTC`/`AEDY`，但它们不是 IG 标准表中的固定变量。

### 3.6 易混变量补充

1. **`AETERM` vs `AEMODIFY` vs `AEDECOD`**：`AETERM` 是 CRF 原文；`AEMODIFY` 是“为了编码而修改后的文本”；`AEDECOD` 是词典给出的 PT。三者不能互相替代，`AETERM` 和 `AEDECOD` 都是 Req。
2. **`AELLT` vs `AEDECOD`**：`AELLT` 是 MedDRA 最低层级术语（LLT），`AEDECOD` 是 PT。多数项目 `AEDECOD` 必填，`AELLT` 在 MedDRA 提交中为 Exp。
3. **`AEBODSYS` vs `AESOC`**：`AEBODSYS` 是“申办方分析用的 SOC”，多轴 MedDRA 下可以不是 primary SOC；`AESOC` 是词典的 primary SOC。两者相等只是因为项目选择用 primary SOC 做分析，不是定义上必然相等。
4. **`AESEV` vs `AETOXGR` vs ECOG**：`AESEV` 是轻度/中度/重度；`AETOXGR` 是 CTCAE 等毒性分级。**ECOG 是体力状态评分，不是 AE 严重程度，也不是毒性分级**，不能塞进 `AESEV` 或 `AETOXGR`。多数项目 `AESEV` 与 `AETOXGR` 只填一个。
5. **`AESER` vs 严重性类别**：`AESER` 是“是否 SAE”的总判断；`AESDTH`/`AESHOSP`/`AESLIFE`/`AESDISAB`/`AESCONG`/`AESMIE` 是 SAE 的具体理由。不能把 `AESER = Y` 当成“严重程度高”，也不能用 `AESEV = SEVERE` 代替 SAE。
6. **`AEACN` vs `AEACNOTH`**：`AEACN` 只描述“对试验治疗”的动作（停药、减量、增量、不变等）；`AEACNOTH` 描述其他处理（如揭盲、请全科医生）。v3.4 **也没有 `AEACT`**，不要自造这个变量；对试验治疗的动作就是 `AEACN`。
7. **`AEREL` vs `AERELNST`**：`AEREL` 是对试验药的因果关系；`AERELNST` 是对“非试验治疗”的因果关系，通常是自由文本。
8. **`AEOUT` vs `AESDTH`**：`AEOUT = FATAL` 表示结局是死亡；`AESDTH = Y` 表示该事件导致死亡。两者应一致，并与 DS 的死亡记录、DM 的 `DTHDTC`/`DTHFL` 对齐。
9. **`AEENRF` vs `AEENRTPT`/`AEENTPT`**：事件“持续中”如果相对整个研究参考期，用 `AEENRF = AFTER`；如果相对末次安全性随访等特定时间点，用 `AEENRTPT` + `AEENTPT`。

---

## 4. 关键派生规则

1. **记录何时创建**：只有“实际发生”的不良事件才建记录。受试者报告“无 AE”时，不提交空记录；预先列出的 AE 未发生，也不在 AE 里建 `AEOCCUR = N` 的记录，而应把“发生/未发生”放到 FA 等 Findings 数据集。
2. **`AETERM` 必填**：直接把 CRF 上的报告术语填入，保留原始拼写和大小写；不要为了“好看”先翻译成中文再提交，除非项目规定提交语言。
3. **`AEMODIFY` 的使用**：仅当申办方 SOP 允许为编码而修改原文时填写；修改前后都应在数据管理文档中可追溯。不要用它来放“编码后的 PT”，PT 是 `AEDECOD`。
4. **MedDRA 编码**：用锁定的 MedDRA 版本对 `AETERM`（或 `AEMODIFY`）编码，得到 `AEDECOD`（PT）、`AELLT`（LLT）、`AEHLT`/`AEHLGT`、`AEBODSYS`（分析 SOC）、`AESOC`（primary SOC）及对应代码。词典名称和版本必须写进 Define-XML 的 external codelist。
5. **`AESER` 与 SAE 判定**：按 ICH E2A，SAE 指导致死亡、危及生命、需住院或延长住院、持续或显著残疾/功能丧失、先天畸形/出生缺陷，或“其他医学重要事件”。研究者判断为 SAE 时 `AESER = Y`，并至少有一个严重性类别为 `Y`。`AESCAN`、`AESOD` 是历史遗留类别，不属于 ICH 定义，但旧研究可能仍在使用。
6. **严重程度不参与 SAE 判定**：`AESEV = SEVERE` 只说明“重”，不等于“严重”（serious）。一个重度头痛可以不是 SAE；一个轻度但导致住院的事件可以是 SAE。
7. **毒性分级**：若方案使用 CTCAE，应填 `AETOXGR` 而不是把 CTCAE 级别硬映射成 `AESEV`；数字量表只写 `2`，不写 `Grade 2`。若同时收集了 `AESEV` 和 `AETOXGR`，两者不能互相矛盾。
8. **因果性 `AEREL`**：记录研究者判断，常见取值来自 ICH E2A/E2B，如 `NOT RELATED`、`UNLIKELY RELATED`、`POSSIBLY RELATED`、`RELATED`。v3.4 的 `AEREL` 仍没有强制 CT，但项目应统一取值集合并写进 define；不要同一 study 里混用“相关/无关”和英文 CT。
9. **对试验治疗的行动 `AEACN`**：按 `(ACN)` 取值，如 `DRUG WITHDRAWN`、`DOSE REDUCED`、`DOSE INCREASED`、`DOSE NOT CHANGED`、`UNKNOWN`、`NOT APPLICABLE`。停药后如果还给了其他处理，写 `AEACNOTH`。
10. **结局 `AEOUT`**：按 `(OUT)` 取值，常见 `RECOVERED/RESOLVED`、`RECOVERING/RESOLVING`、`NOT RECOVERED/NOT RESOLVED`、`RECOVERED/RESOLVED WITH SEQUELAE`、`FATAL`、`UNKNOWN`。结局为 `FATAL` 时，`AESDTH` 应为 `Y`，并与 DS 的 `DSDECOD = DEATH`、DM 的 `DTHDTC`/`DTHFL = Y` 一致。
11. **`AESTDTC`/`AEENDTC` 用 ISO 8601**：完整日期 `2024-03-05`，带时间 `2024-03-05T14:30`。**部分日期不要补全**：只知道“2024-03”就写 `2024-03`，不知道日就不要编成 `2024-03-01`。部分日期无法计算研究日。举例：受试者只记得“3 月中旬开始头痛”，可写 `2024-03-15` 只有在其确实记得日时才写；若只记得月份，写 `2024-03`，`AESTDY` 留空。若只知道年份，写 `2024`。若事件在给药当天发生但只收集到日期，`AESTDTC = RFSTDTC` 时 `AESTDY = 1`；若只收集到月份，则无法判断是否在给药前，研究日必须为空，不能猜。
12. **持续中的事件**：`AEENDTC` 留空，按参考期填 `AEENRF = AFTER`（相对 `RFENDTC`），或用 `AEENRTPT` + `AEENTPT` 表示相对某次访视/日期仍在持续。不要为了“有结束日期”而填一个数据截止日。
13. **研究日 `AESTDY`/`AEENDY`**：以 DM 的 `RFSTDTC` 为第 1 天。`AESTDTC = RFSTDTC` 当天 → `AESTDY = 1`；前一天 → `-1`；**没有 0**。结束日同理。`AESTDTC` 或 `RFSTDTC` 不完整时不计算。
14. **`EPOCH`/`TAETORD` 按开始日**：若包含 `EPOCH`，必须根据 `AESTDTC` 判断事件开始属于哪个 Epoch，而不是 `AEENDTC`；`TAETORD` 也取事件开始时所在元素的顺序。开始日与元素起始日相同、精度不足以区分时，要在 Define-XML 的计算方法中写明假设。
15. **事件合并/拆分的落点**：若把多次严重程度变化合并为一条，`AESEV` 取最高级别，`AEREL` 取最强相关，`AESER` 取最严重；若拆成多条，建议用 `AEGRPID` 关联，并在 spec 中说明“one record per severity episode”。
16. **补充信息进 SUPPAE**：`AESMIE` 的“其他医学重要事件”描述用 SUPPAE 的 `AESOSP`；MedDRA 的额外层级如果规范表没列，也可放 SUPPAE。不要把非标变量直接加进 AE 列。
17. **器械相关 AE 的 7 个变量**：`SPDEVID` 取 DI 中的器械标识；`AEACNDEV` 按 DEACNDEV（C111110）记录对器械采取的行动；`AERLDEV` 记录研究者对事件与器械关系的判断；`AESINTV`/`AEUNANT` 按 NY 记录“是否需干预防止损害”“是否非预期严重器械不良反应”；`AERLPRT`/`AERLPRC` 记录事件与研究操作/器械操作的关系。非器械研究这些列保留为空，不要自造值。

---

## 5. 与其他域的关系

- **与 [[DM_人口学]]**：`USUBJID` 必须能在 DM 找到；`AESTDY`/`AEENDY` 以 DM 的 `RFSTDTC` 为基准；死亡事件要与 DM 的 `DTHDTC`、`DTHFL` 一致；`RFSTDTC` 为空（筛败/未治疗）时研究日无法计算。
- **与 [[DS_处置]]**：因 AE 退出研究时，DS 里有一条 `DSCAT = DISPOSITION EVENT`、`DSDECOD = ADVERSE EVENT` 的记录，`DSSTDTC` 是“决定退出/停止治疗”的日期，不一定等于 `AESTDTC` 或 `AEENDTC`。AE 导致死亡时，DS 的 `DSDECOD = DEATH` 与 AE 的 `AESDTH = Y`/`AEOUT = FATAL` 必须能对上；需要精确关联时用 [[RELREC_记录关系]]。
- **与 [[MH_病史]]**：入组前已存在的疾病进 MH；入组后新发生或加重的同一疾病才可能进 AE。若方案把“既往疾病加重”定义为 AE，要避免在 MH 和 AE 重复记录同一事件而不说明关系。
- **与 [[CE_临床事件]]**：CE 放“不作为 AE 报告”的临床事件（如方案规定不算 AE 的疾病症状、疗效终点事件）。一个事件不能同时既在 AE 又在 CE 作为同一条主记录；边界按方案和监管沟通确定。
- **与 [[HO_医疗接触]]**：AE 导致住院时，AE 记录事件及 `AESHOSP = Y`，HO 记录“住院”这次医疗接触（入院/出院日期、机构）。两者通过受试者和时间关联，必要时用 RELREC。**住院次数统计以 HO 为准，AE 的 `AESHOSP` 只回答“这个事件是否导致/延长住院”**；一个事件可以导致多次住院，一次住院也可以由多个 AE 共同导致，不能简单用 AE 条数当住院次数。
- **与 [[CM_合并用药]] / [[EX_暴露]]**：AE 发生后用了什么合并药进 CM；因 AE 调整试验药进 `AEACN` 和 EX 的剂量记录；AE 与 CM 的“因 AE 用药”关系可用 RELREC。若 CM 记录的是“治疗 AE 的药”，AE 的 `AECONTRT = Y` 可与之呼应，但 `AECONTRT` 只表示“给了其他治疗”，不记录具体药名。
- **与 [[LB_实验室检查]]**：实验室异常本身在 LB；只有研究者判定为 AE 的临床显著异常才另建 AE。AE 的严重程度不要直接复制 LB 的参考范围标记。
- **与 [[DI_器械标识]]**：器械相关 AE 用 `SPDEVID` 指向 DI 中的器械；`AEACNDEV`、`AERLDEV`、`AESINTV`、`AEUNANT` 描述器械维度，同一器械在两处必须使用同一个 `SPDEVID`。
- **与 [[PR_操作与程序]]**：`AERLPRT`/`AERLPRC` 分别对应“非器械相关研究操作/器械相关操作”，具体的操作记录在 PR；需要精确关联时用 [[RELREC_记录关系]]。
- **与 [[FA_发现类About总论]]**：预先列出的 AE 是否发生、发生次数等“关于事件的问题”放 FA；FA 与 AE 可用 RELREC 关联。注意 AE 里不建“未发生”的记录，而 FA 可以为每个预先列出的术语建一条“发生/未发生”的记录，两者分工不要颠倒。
- **与 [[SUPP_补充限定]]（SUPPAE）**：`AESOSP`、额外的 MedDRA 层级、非标严重性描述等放 SUPPAE；关联键是 `RDOMAIN = AE`、`USUBJID`、`IDVAR = AESEQ`、`IDVARVAL = AESEQ 值`。
- **与 [[DD_死亡详情]]**：死亡相关细节（死亡原因、尸检等）在 DD；AE 只记录“该事件导致死亡”，不要把死亡详情全部塞进 AE。

---

## 6. 完整示例记录

下面演示受试者 `ABC-001-001` 的 5 条 AE，并追加 1 条 `ABC-001-002` 的器械相关 AE（第 6 行）。假设 `ABC-001-001` 的 `RFSTDTC = 2024-03-01`（首次给药）、`RFENDTC = 2024-05-30`；`ABC-001-002` 的 `RFSTDTC = 2024-03-05`。第 1 条是给药前事件，第 2–3 条是治疗期非严重事件，第 4 条是 SAE 且持续中，第 5 条是导致死亡的 SAE，第 6 条演示 `SPDEVID`/`AEACNDEV`。

| STUDYID | DOMAIN | USUBJID | SPDEVID | AESEQ | AETERM | AEMODIFY | AEDECOD | AEBODSYS | AESEV | AESER | AEACN | AEACNDEV | AEREL | AEOUT | AESDTH | AESHOSP | AESLIFE | AESMIE | EPOCH | AESTDTC | AEENDTC | AESTDY | AEENDY | AEENRF |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| ABC-001 | AE | ABC-001-001 |  | 1 | HEADACHE |  | Headache | Nervous system disorders | MILD | N | DOSE NOT CHANGED |  | NOT RELATED | RECOVERED/RESOLVED |  |  |  |  | SCREENING | 2024-02-28 | 2024-02-29 | -2 | -1 |  |
| ABC-001 | AE | ABC-001-001 |  | 2 | NAUSEA |  | Nausea | Gastrointestinal disorders | MODERATE | N | DOSE REDUCED |  | POSSIBLY RELATED | RECOVERED/RESOLVED |  |  |  |  | TREATMENT | 2024-03-02 | 2024-03-04 | 2 | 4 |  |
| ABC-001 | AE | ABC-001-001 |  | 3 | RASH | RASH GENERALIZED | Rash | Skin and subcutaneous tissue disorders | SEVERE | N | DRUG WITHDRAWN |  | RELATED | RECOVERING/RESOLVING |  |  |  |  | TREATMENT | 2024-03-05 |  | 5 |  | AFTER |
| ABC-001 | AE | ABC-001-001 |  | 4 | PULMONARY EMBOLISM |  | Pulmonary embolism | Vascular disorders | SEVERE | Y | DRUG WITHDRAWN |  | PROBABLY RELATED | RECOVERING/RESOLVING | N | Y | Y | N | TREATMENT | 2024-03-10 |  | 10 |  | AFTER |
| ABC-001 | AE | ABC-001-001 |  | 5 | SEPTIC SHOCK |  | Septic shock | Infections and infestations | SEVERE | Y | DRUG WITHDRAWN |  | POSSIBLY RELATED | FATAL | Y | Y | Y | N | TREATMENT | 2024-04-20 | 2024-04-22 | 51 | 53 |  |
| ABC-001 | AE | ABC-001-002 | DEV-0002 | 1 | CATHETER SITE INFECTION |  | Catheter site infection | Infections and infestations | MODERATE | N | DOSE NOT CHANGED | DEVICE REMOVED | NOT RELATED | RECOVERED/RESOLVED |  |  |  |  | TREATMENT | 2024-03-20 | 2024-03-25 | 16 | 21 |  |

**这个例子在演示什么**：

- 行 1：给药前发生的头痛，`AESTDY = -2`，说明筛选期事件也可以进 AE；`EPOCH = SCREENING` 按开始日判断。
- 行 2：治疗期恶心，减量处理（`AEACN = DOSE REDUCED`），因果关系为 `POSSIBLY RELATED`；同日给药，研究日从 1 开始。
- 行 3：皮疹修改了报告术语（`AEMODIFY`），严重程度为 `SEVERE`，但 `AESER = N`——再次说明“重”不等于“严重”；事件未结束，`AEENDTC` 空、`AEENRF = AFTER`。
- 行 4：肺栓塞是 SAE，`AESER = Y`，因住院（`AESHOSP = Y`）且危及生命（`AESLIFE = Y`）；`AESDTH = N`，`AESMIE = N`。
- 行 5：感染性休克导致死亡，`AESDTH = Y`、`AEOUT = FATAL`；`AEENDTC = 死亡日期`，应与 DS 的 `DSDECOD = DEATH`、`DSSTDTC = 2024-04-22` 以及 DM 的 `DTHDTC = 2024-04-22`、`DTHFL = Y` 对齐。
- 行 6：器械相关 AE（中心静脉导管感染），`SPDEVID = DEV-0002` 指向 DI 中的器械，`AEACNDEV = DEVICE REMOVED` 表示对器械采取的行动；该列取值必须来自 C111110（DEACNDEV），示例值仅用于演示，非器械研究可整列为空。

**把死亡时间线串起来**：假设受试者 4 月 20 日发生感染性休克（`AESTDTC`），4 月 22 日死亡（`AEENDTC`、`AESDTH = Y`、`AEOUT = FATAL`），DS 在 4 月 25 日才完成死亡处置记录（`DSDTC = 2024-04-25`），但 `DSSTDTC = 2024-04-22`。DM 的 `DTHDTC` 取 4 月 22 日，`DTHFL = Y`，`RFPENDTC` 也取 4 月 22 日或项目定义的最终参与日。审阅者会把 AE 的结束日、DS 的死亡发生日、DM 的死亡日三者对齐；`DSDTC` 与它们不同是正常的，因为它只是“信息收集日”。若这三个日期互相矛盾，P21 和审阅都会质疑死亡数据的可靠性。

---

## 7. 常见错误与 Pinnacle 21 常报问题

1. **`AETERM` 或 `AEDECOD` 为空**：两者都是 Req。常见于只填了编码结果没留原文，或只留原文没编码。P21 常见提示大意是“Req 变量缺失”。
2. **`AESER = Y` 但所有严重性类别都空**：应至少有一个 `AESDTH`/`AESHOSP`/`AESLIFE`/`AESDISAB`/`AESCONG`/`AESMIE` 为 `Y`；反之 `AESER = N` 却有类别为 `Y` 也是逻辑冲突。
3. **把 `AESEV` 当成 SAE**：`AESEV = SEVERE` 被误当成 `AESER = Y`，或反过来把 SAE 等同于重度。P21 不一定报，但审阅会质疑。
4. **`AESEV` 与 `AETOXGR` 混用**：把 CTCAE 的 `Grade 3` 写进 `AESEV`，或把 `SEVERE` 写进 `AETOXGR`。`AETOXGR` 数字量表只写数字。
5. **把 ECOG 评分当 AE 分级**：`AESEV = ECOG 2` 之类。ECOG 是体力状态，应在 [[SC_受试者特征]] 或专门量表中，不是 AE 的严重程度。
6. **部分日期被补全**：CRF 只收集到 `2024-03`，提交成 `2024-03-01`。这会造成虚假的精确性，且研究日算错。
7. **`AESTDY` 出现 0 或差一天**：`AESTDTC = RFSTDTC` 应为 1；P21 常见提示大意是“--DY 与日期/RFSTDTC 不一致”。
8. **`AEENDTC` 早于 `AESTDTC`**：常见于跨年、跨月手工录入错误；P21 会报日期顺序。
9. **持续中的事件被强行填结束日**：`AEENDTC` 填了数据截止日，却没有任何标志说明这是截断；或者 `AEENDTC` 空但 `AEENRF` 也空，审阅者无法知道事件是否还在持续。
10. **`AEOUT = FATAL` 但 `AESDTH` 不是 `Y`**：或 AE 死亡日期与 DS 的死亡记录、DM 的 `DTHDTC` 不一致。P21 常见提示大意是“死亡相关变量/日期不一致”。
11. **`AEACN` 用了自造值或把其他处理塞进去**：如 `DRUG STOPPED` 不在 `(ACN)` 中；或把“请专科会诊”写进 `AEACN` 而不是 `AEACNOTH`。另有人误用 `AEACT`——v3.4 也没有这个变量。
12. **`AEREL` 取值不统一**：同一研究里既有 `RELATED` 又有 `相关`，或使用未在 define 中声明的 codelist。P21 常见提示大意是“值不在定义的 codelist 中”。
13. **`AEBODSYS` 与 `AESOC` 混为一谈**：只填一个就以为够了，或在多轴 MedDRA 下把 primary SOC 强行当分析 SOC，导致汇总表与数据不一致。
14. **MedDRA 版本未声明**：define 的 external codelist 没写词典名称/版本，或数据用 v24.0 编码、define 写 v25.0。
15. **提交“无 AE”记录**：为了“证明受试者没有 AE”建一条 `AETERM = NONE` 的记录。AE 只放实际发生的事件。
16. **`AEGRPID` 用错**：把 `AEGRPID` 当成分类变量跨受试者使用，或同一事件的多条记录没有共同 `AEGRPID`，导致无法还原事件。
17. **SUPPAE 关联键错**：`RDOMAIN` 写成 `AE` 但 `IDVAR`/`IDVARVAL` 不是 `AESEQ`，或 `QNAM` 超过 8 字符，导致无法挂回父记录。
18. **`EPOCH` 按结束日判断**：事件跨 Epoch 时，`EPOCH` 填了结束日所在阶段，与“按开始日”的规则相反。
19. **器械相关 AE 漏 `SPDEVID`**：器械试验中事件由器械引起或与器械相关，却没有填 `SPDEVID`，导致无法与 [[DI_器械标识]] 关联；P21 和审阅都会质疑器械安全性数据不完整。
20. **把模型超集变量当 IG 变量**：v3.4 的 IG 只列 60 个变量；`AEOCCUR`、`AESTAT`、`AEDTC`、`VISITNUM` 等属于模型层面（Model Permissible / Prohibited / SEND Only）的变量，不是本域 IG 标准变量，不能直接塞进 AE 变量表。需要时按 IG Assumptions 允许的额外 timing 变量处理，或把非标信息放进 SUPPAE。

**提交前自查顺序**：先查 Key（`STUDYID + USUBJID + AESEQ` 是否唯一），再查三个 Req（`AETERM`、`AEDECOD`、`AESER` 是否有值），然后查严重性逻辑（`AESER = Y` 时至少一个类别为 `Y`），最后查时间线（`AEENDTC` 不早于 `AESTDTC`、`AESTDY`/`AEENDY` 与日期一致、死亡日期与 DS/DM 一致）。这个顺序能把最常见的 P21 错误一次扫掉，比逐条变量看效率高得多。若时间允许，再核对 MedDRA 版本和 SUPPAE 关联键。

---

## 8. v3.4 与 v3.3 差异（对照）

**v3.4 基线**：AE 在 SDTMIG v3.4（对应 SDTM v2.0）中仍是“每个受试者的每个不良事件一行”，Topic 为 `AETERM`、编码 PT 为 `AEDECOD`，`AESER` 与严重性类别的逻辑不变；变量表共 **60 个**，其中 7 个是 v3.4 新增的器械/操作相关变量。

| 变化 | v3.3 | v3.4 | 影响 |
|---|---|---|---|
| 新增变量 | — | `SPDEVID`、`AEACNDEV`、`AERLDEV`、`AESINTV`、`AEUNANT`、`AERLPRT`、`AERLPRC` | 均为 `Perm`；用于器械相关 AE 与操作归因 |
| 删除变量 | — | — | 无删除 |
| 角色/Core | 53 个变量 | 60 个变量 | 其余变量的 Type/Role/Core 不变 |
| 结构/CT | 结构不变 | 结构不变；新增 `DEACNDEV`（C111110）与 NY codelist | 非器械研究保留空列 |

**从 3.3 升级到 3.4 的动作**：在 AE 变量表中按 v3.4 顺序补 7 列——`SPDEVID` 放在 `USUBJID` 之后，其余 6 个放在记录限定类；收集了就必须建列，未收集可全空；define 声明 SDTMIG 3.4 / SDTM 2.0，并复核 MedDRA 版本声明与 `(AESEV)`/`(OUT)`/`(ACN)`/`(NY)`/`(EPOCH)` 等 codelist 的 Submission Value。全项目级差异（SV 扩展、GF/CP/BE/BS/RELSPEC 新增、MO 退役等）见 [[10_版本差异_v3.3与v3.4]]。

---

## 相关笔记

- [[00_SDTM教程总索引]]
- [[03_域的分类与数据集结构]]
- [[04_变量角色与Core属性]]
- [[05_变量命名与派生规则]]
- [[06_日期时间与ISO8601]]
- [[07_受控术语与编码]]
- [[DS_处置]]
- [[MH_病史]]
- [[CE_临床事件]]
- [[HO_医疗接触]]
- [[LB_实验室检查]]
- [[CM_合并用药]]
- [[EX_暴露]]
- [[FA_发现类About总论]]
- [[DD_死亡详情]]
- [[DI_器械标识]]
- [[PR_操作与程序]]
- [[SUPP_补充限定]]
- [[RELREC_记录关系]]
- [[09_DefineXML与Pinnacle21]]
- [[10_版本差异_v3.3与v3.4]]
