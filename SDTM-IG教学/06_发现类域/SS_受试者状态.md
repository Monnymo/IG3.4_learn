---
title: SS 受试者状态（Subject Status）
tags:
  - SDTM
  - SDTMIG34
  - 发现类
  - SS
category: 发现类域
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
related:
  - "[[00_SDTM教程总索引]]"
  - "[[DM_人口学]]"
  - "[[DS_处置]]"
  - "[[LB_实验室检查]]"
  - "[[SUPP_补充限定]]"
created: 2026-12-06
---

# SS 受试者状态（Subject Status）

> 一句话：SS 只回答“**这个人在这个时点处于什么状态**”——存活还是死亡、绝经还是未绝经；它只存“问题 + 回答 + 日期”，**不存细节**，死亡日期去 DM、终末处置去 DS、死亡详情去 DD。
>
> 读者定位：零基础。读完能判断一条“状态”该进 SS 还是 SC/DM/DS，理解为什么 `SS` 里常常只有两三列有值，以及生存状态数据怎么和死亡数据对齐。
> 版本：SDTMIG v3.4（对应 SDTM v2.0）；与 v3.3 的差异见第 8 节。

分类：发现类域 ｜ 总索引：[[00_SDTM教程总索引]] ｜ 相关：[[DM_人口学]]、[[DS_处置]]、[[DD_死亡详情]]、[[SC_受试者特征]]、[[SUPP_补充限定]]

---

## 1. 用途与适用场景

SS 是 **Findings（发现类）** 域，原文定义是：装“**为判断是否发生变化而周期性评估的、受试者的一般状态特征**”。关键词是“**evaluated periodically**（周期性评估）”和“**whether they have changed**（是否变化）”。

它和 [[SC_受试者特征]] 是“双子星”：结构几乎一样（`--TESTCD`/`--TEST`/`--ORRES`/`--STRESC`/`--DTC`），区别只在时间维度——**SC 收一次，SS 反复收**。

**典型场景**：

1. **生存状态（Survival Status）**：研究治疗结束后，每月电话随访一次，问“还活着吗”。这是 IG 的原例，也是肿瘤研究中最常见的 SS 数据。
2. **绝经状态（Menopausal Status）**：妇科/内分泌研究中，按访视评估“绝经前 / 围绝经期 / 绝经后”。这是项目中的常见做法，具体 `SSTESTCD` 取值须核对 `(SSTESTCD)` codelist。
3. 其他“状态型”问题：是否怀孕（若方案按状态反复评估）、是否仍在吸烟（若按状态反复评估）等——但要注意与 [[SU_物质使用]]、[[MH_病史]] 的边界。

**什么时候不用 SS**：

| 数据 | 应该去 | 原因 |
|---|---|---|
| 死亡日期、死亡标志 | [[DM_人口学]] 的 `DTHDTC`/`DTHFL` | 死亡是受试者级参考信息，DM 必须承载 |
| 死亡原因、尸检结果、死亡相关细节 | [[DD_死亡详情]] | 有专属域 |
| 研究完成/退出/失访/死亡的“处置事件” | [[DS_处置]] | 处置是事件，SS 只是状态 |
| 入组时只问一次的属性（婚姻、教育、国籍来源） | [[SC_受试者特征]] | 不是周期性评估 |
| 生命体征、实验室指标、体检结论 | [[VS_生命体征]]、[[LB_实验室检查]]、[[PE_体格检查]] | 是可测量发现 |
| 疾病反应（CR/PR/SD/PD） | [[RS_疾病反应与临床分类]] | 是疗效判断 |
| 不良事件 | [[AE_不良事件]] | 是事件 |

> **零基础提示：为什么“死亡”这么麻烦，要分四个地方放？**
> 因为 SDTM 按“**数据的性质**”分域，而不是按“同一件事”分域：
> - “他还活着吗？”——每次随访问一次 → **SS**（状态，带评估日期）；
> - “他哪天死的？”——受试者级事实 → **DM** 的 `DTHDTC`/`DTHFL`；
> - “他为什么结束研究？”——处置事件 → **DS**（如 `DEATH` 的处置记录）；
> - “死亡的具体情形（原因、尸检）？”——细节 → **DD**。
>
> SS 里**只**放“问题、回答、日期”。这正是原文 Assumption 反复强调的：“SS does not contain details about the circumstances of a subject's status.”

---

## 2. 数据集结构

| 项目 | 内容 |
|---|---|
| 所属类别 | Findings（发现类） |
| 数据集文件 | `ss.xpt` |
| 数据集 Label | Subject Status |
| 结构（one record per …） | **One record per finding per visit per subject**（每个受试者、每次访视、每个状态问题一行） |
| Key 变量 | `STUDYID, USUBJID, SSTESTCD, VISITNUM` |
| 是否有 `--SEQ` | **有**，`SSSEQ` 为 Req，受试者内唯一 |
| 典型记录量级 | 受试者数 × 评估次数（如每月 1 次 × 3～12 次）；生存随访研究常见几千行，是**小域** |
| 排序 | 通常按 `USUBJID`、`SSTESTCD`、`SSDTC`（或 `VISITNUM`）排序 |
| 变量前缀 | `SS` |
| 数据集版本声明 | `SDTMIGVER = 3.4`、`SDTMVER = 2.0`（define 中声明） |

**为什么 SS 的变量比 LB 少这么多**：因为 SS 的回答几乎都是**分类/短文本**（`ALIVE`/`DEAD`），不需要单位、正常范围、数值结果。原文 Assumption 明确列出：`--ORRESU`、`--STRESN`、`--STRESU`、`--ORNRLO`、`--ORNRHI`、`--STNRLO`、`--STNRHI`、`--NRIND`、`--RESCAT`、`--LOC`、`--METHOD`、`--BLFL`、`--DRVFL` 等**一般不用**于 SS——这也解释了为什么规范表里没有 `SSSTRESN`。所以 SS 的 spec 可以很短：把 `SSTESTCD`、`SSORRES`、`SSSTRESC`、`SSDTC`、`VISITNUM` 这五列做对，就完成了大部分工作。

**一句话判断**：数据是“**在某个时点对受试者整体状态的判断**”，就进 SS；是细节、是事件、是一次性属性、是可测量指标，都不进。

---

## 3. 变量逐个说明

按原文规范表顺序，共 **22 个变量**（含全部 `Perm` 变量）。

### 3.1 标识类（Identifier）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| STUDYID | Study Identifier | Char | Identifier | Req | 研究编号 | 全研究统一 |
| DOMAIN | Domain Abbreviation | Char | Identifier | Req | 固定值 `SS` | 每行都填 `SS` |
| USUBJID | Unique Subject Identifier | Char | Identifier | Req | 全研究唯一 | 与 [[DM_人口学]] 一致 |
| SSSEQ | Sequence Number | Num | Identifier | Req | 正整数 | 受试者内唯一；保证记录唯一性并用于排序 |
| SSGRPID | Group ID | Char | Identifier | Perm | 自由文本 | 把同一次随访的多个状态问题串起来（如同时问生存状态与绝经状态） |
| SSSPID | Sponsor-Defined Identifier | Char | Identifier | Perm | 自由文本 | 申办方编号；IG 举例为“操作/检查页面的行号” |

### 3.2 主题与分类（Topic / Grouping）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| SSTESTCD | Status Short Name | Char | Topic | Req | `(SSTESTCD)`，如 `SURVSTAT` | 状态评估的短名，≤8 字符、不能以数字开头、只能字母/数字/下划线 |
| SSTEST | Status Name | Char | Synonym Qualifier | Req | `(SSTEST)`，如 `Survival Status` | 状态评估的全名，≤40 字符 |
| SSCAT | Category for Assessment | Char | Grouping Qualifier | Perm | `*` | 跨受试者对观察分类，如 `SURVIVAL`、`REPRODUCTIVE` |
| SSSCAT | Subcategory for Assessment | Char | Grouping Qualifier | Perm | `*` | `SSCAT` 的再细分 |

> `SSTESTCD`/`SSTEST` 是**受控术语**（两列在规范表里都带 `(SSTESTCD)`/`(SSTEST)`）。`SURVSTAT`/`Survival Status` 是 IG 明确给出的例子；绝经状态等其它取值的 Submission Value 必须查 CT，不能顺手编一个。

### 3.3 结果与状态（Result / Record Qualifier）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| SSORRES | Result or Finding Original Result | Char | Result Qualifier | Exp | 自由文本，如 `ALIVE`、`DEAD` | 状态评估的原始结果，按 CRF/电话随访记录原样填写 |
| SSSTRESC | Character Result/Finding in Std Format | Char | Result Qualifier | Exp | `(SSTATRS)`，如 `ALIVE`、`DEAD`、`UNKNOWN` | 标准化结果；把同义写法统一（`Alive`/`LIVING`/`存活` → `ALIVE`） |
| SSSTAT | Completion Status | Char | Record Qualifier | Perm | `(ND)`：`NOT DONE` | 该次状态评估未完成（失访、拒答）；有结果时必须为空 |
| SSREASND | Reason Assessment Not Performed | Char | Record Qualifier | Perm | 自由文本，如 `SUBJECT REFUSED`、`LOST TO FOLLOW-UP` | 未完成的原因，与 `SSSTAT = NOT DONE` 配套 |

> `SSSTRESC` 是本域唯一带明确 codelist 的结果变量（`(SSTATRS)`），且是 **Exp**：只要 `SSORRES` 有值，就必须有标准化值。`SSORRES` 与 `SSSTRESC` 常常字面相同，但一个是“记录的”，一个是“标准化的”，不能因此省略后者。

### 3.4 评价者（Record Qualifier）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| SSEVAL | Evaluator | Char | Record Qualifier | Perm | `(EVAL)`，如 `CAREGIVER`、`ADJUDICATION COMMITTEE`、`FRIEND` | 给出该状态判断的人；只有主观评价才需要。IG 特别说明：由采集/派生数据得出的记录应为空 |

> 生存状态如果由受试者本人回答，通常不需要 `SSEVAL`；如果是家属、照护者代答，或由裁决委员会判定，就应填 `CAREGIVER`/`FRIEND`/`ADJUDICATION COMMITTEE`。

### 3.5 访视与时间（Timing）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| VISITNUM | Visit Number | Num | Timing | Exp | 数值 | 访视编号；电话随访也算一次“访视”，需在 TV/SV 或项目约定中定义 |
| VISIT | Visit Name | Char | Timing | Perm | 自由文本，如 `MONTH 1` | 访视名称 |
| VISITDY | Planned Study Day of Visit | Num | Timing | Perm | 整数 | 计划访视日 |
| TAETORD | Planned Order of Element within Arm | Num | Timing | Perm | 整数 | 该评估所属元素在臂内的计划顺序（常为随访元素） |
| EPOCH | Epoch | Char | Timing | Perm | `(EPOCH)` | 评估日期所属试验阶段（常见 `FOLLOW-UP`） |
| SSDTC | Date/Time of Assessment | Char | Timing | Exp | ISO 8601 | 状态评估日期/时间；电话随访日也算 |
| SSDY | Study Day of Assessment | Num | Timing | Perm | 整数，无 0 | `SSDTC` 相对 `RFSTDTC` 的研究日 |

> **易混补充**：
> - `SSTESTCD` / `SSTEST`：短名/全名，来自 `(SSTESTCD)`/`(SSTEST)` CT。
> - `SSORRES` / `SSSTRESC`：原始回答 vs 标准化回答；后者用 `(SSTATRS)`。
> - `SSSTAT` / `SSREASND`：未评估状态 vs 原因。
> - `SSDTC` / `SSDY`：评估日与研究日；**`SSDTC` 是 Exp，必须有**。
> - `SSEVAL`：仅在“别人代答/委员会判定”时填；自己答的客观记录留空。
> - SS **没有** `SSSTRESN`：状态是分类结果，不设数值列。

---

## 4. 关键派生规则

1. **记录何时创建**：每次执行状态评估（访视、电话、远程随访）建一条记录；一次随访问两个状态问题就建两条，用 `SSGRPID` 标明“同一次随访”。
2. **`SSTESTCD` / `SSTEST` 映射**：从 `(SSTESTCD)`/`(SSTEST)` 取 Submission Value。`SURVSTAT`/`Survival Status` 是 IG 示例；绝经状态等其他问题必须先查 CT，没有对应术语时在 define 中声明为 sponsor-defined。
3. **`SSORRES` 原样记录**：按实际回答填写（`ALIVE`/`DEAD`，或“存活/死亡”的英文对应写法），不在此处做同义合并。
4. **`SSSTRESC` 标准化**：映射到 `(SSTATRS)` 的标准值（如 `ALIVE`、`DEAD`、`UNKNOWN`）。只要 `SSORRES` 有值，`SSSTRESC` 就必须有值。
5. **`SSSTAT` / `SSREASND`**：失访、拒答、无法联系时，`SSSTAT = NOT DONE` 且给原因；**不要**用 `SSORRES = UNKNOWN` 代替“没评估”——前者是“评估了、结果未知”，后者是“没评估”，语义不同。
6. **死亡时的三处落点**（本域最关键的规则）：
   - SS：该次随访 `SSORRES = DEAD`、`SSSTRESC = DEAD`，`SSDTC` = 获知/确认死亡的评估日；
   - DM：`DTHDTC` = 死亡日期、`DTHFL = Y`；
   - DS：一条 `DSDECOD = DEATH` 的终末处置记录；细节（死因、尸检）进 [[DD_死亡详情]]。
   **死亡日期不能只写在 SS 里**，也不能用 `SSDTC` 冒充 `DTHDTC`（评估日 ≠ 死亡日）。
7. **`SSDTC` / `SSDY`**：`SSDTC` 是评估日期（电话随访日也算），`SSDY = SSDTC − RFSTDTC`，无 0，日期不完整不计算。
8. **`VISITNUM` / `VISIT`**：电话随访往往不是方案访视，项目上可定义专门的随访访视号（如 10/20/30），并在 TV/SV 或 cSDRG 中说明；`VISIT` 写 `MONTH 1` 这类可读名称。
9. **`EPOCH`**：随访期评估通常为 `FOLLOW-UP`；按 `SSDTC` 与元素区间判断，不要按 CRF 表头猜。
10. **`SSEVAL`**：受试者本人回答 → 空（客观记录）；家属/照护者代答 → `CAREGIVER`/`FRIEND`；委员会裁定 → `ADJUDICATION COMMITTEE`。
11. **`SSGRPID`**：同一次随访的多个状态问题用同一个 `SSGRPID`，便于把“生存状态 + 绝经状态”还原成一次评估。
12. **时间序列完整性**：生存随访应覆盖方案要求的每个时点；失访也要留下 `NOT DONE` 记录，否则审阅者无法区分“没随访”和“数据丢失”。
13. **不要放细节**：死亡原因、住院经过、AE、合并用药、检验结果都不进 SS；需要与这些数据关联时用 [[RELREC_记录关系]]。
14. **绝经状态等状态型问题**：如果方案只在入组时问一次，应进 [[SC_受试者特征]]；只有在“反复评估、关注变化”时才进 SS。这个判断要在 spec 阶段定死。
15. **同一随访多个问题的排序**：同一次随访问多个状态问题时，`SSSEQ` 的分配顺序应跨受试者保持一致（例如按 `SSTESTCD` 字母序或 CRF 顺序），否则把 SS 转置成宽表时会错位。
16. **访视窗口与 `SSDTC` 的一致性**：生存随访有窗口（如每月 ±7 天），`SSDTC` 应落在窗口内；超窗要有方案允许的记录，不能既超窗又不说明，否则时间序列分析会把评估时点算错。

---

## 5. 与其他域的关系

- **与 [[DM_人口学]]**：`USUBJID` 一致；`SSDY` 依赖 `DM.RFSTDTC`；生存状态为 `DEAD` 时，`DM.DTHDTC`/`DM.DTHFL` 必须同步有值。**DM 是死亡事实的权威来源，SS 只是状态评估。** 两者日期不一致时，生存分析以 `DTHDTC` 为锚点，`SSDTC` 只表示“何时获知”。
- **与 [[DS_处置]]**：`DSDECOD = DEATH` 的终末处置记录与 SS 的 `DEAD` 必须一致；完成/退出/失访也由 DS 承载，SS 不重复处置事件。
- **与 [[DD_死亡详情]]**：死亡原因、尸检、死亡地点等细节进 DD；SS 只留“DEAD + 评估日”。
- **与 [[SC_受试者特征]]**：SC 收“一次性属性”，SS 收“周期性状态”；同一概念不要两边都放（如绝经状态只能选一个域）。
- **与 [[SV_受试者访视]] / [[TV_试验访视]]**：`VISITNUM`/`VISIT` 应能对应到访视体系；电话随访若不在 TV 中，需在 cSDRG 说明。
- **与 [[AE_不良事件]]**：导致死亡的 AE（`AESDTH = Y`）应与 SS 的 `DEAD`、DM 的 `DTHDTC` 时间线一致；三者不一致是审阅高频问题。
- **与 [[LB_实验室检查]] / [[VS_生命体征]]**：状态是“综合判断”，不是检验/测量值；不要用 SS 存单个指标。
- **与 [[SUPP_补充限定]]（SUPPSS）**：状态评估的方式（电话/上门/远程）、受访人关系等非标信息放 SUPPSS，`RDOMAIN = SS`、`IDVAR = SSSEQ`。
- **与 [[RELREC_记录关系]]**：由某次状态评估触发的后续数据（如因“DEAD”而补录的 DS/DD/AE）可用 RELREC 关联，原文明确允许。
- **与 ADaM**：生存分析（OS）在 ADaM 完成；SS 只提供评估时点的原始状态。

---

## 6. 完整示例记录

这个例子演示两位受试者研究治疗结束后的月度电话随访：第一位连续 3 个月均为 `ALIVE`；第二位第 1 个月 `ALIVE`、第 2 个月 `DEAD`（其死亡日期进 DM，终末处置进 DS，此处不展示）。`RFSTDTC = 2024-03-01`。

| STUDYID | DOMAIN | USUBJID | SSSEQ | SSTESTCD | SSTEST | SSORRES | SSSTRESC | SSEVAL | VISITNUM | VISIT | SSDTC | SSDY |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| ABC-001 | SS | ABC-001-001 | 1 | SURVSTAT | Survival Status | ALIVE | ALIVE | | 10 | MONTH 1 | 2024-04-15 | 46 |
| ABC-001 | SS | ABC-001-001 | 2 | SURVSTAT | Survival Status | ALIVE | ALIVE | | 20 | MONTH 2 | 2024-05-12 | 73 |
| ABC-001 | SS | ABC-001-001 | 3 | SURVSTAT | Survival Status | ALIVE | ALIVE | | 30 | MONTH 3 | 2024-06-15 | 107 |
| ABC-001 | SS | ABC-001-002 | 1 | SURVSTAT | Survival Status | ALIVE | ALIVE | | 10 | MONTH 1 | 2024-04-15 | 46 |
| ABC-001 | SS | ABC-001-002 | 2 | SURVSTAT | Survival Status | DEAD | DEAD | CAREGIVER | 20 | MONTH 2 | 2024-05-12 | 73 |

**这个例子在演示什么**：

- 一行一次评估：同一受试者按 `SSDTC` 形成时间序列，`SSSEQ` 递增。
- `SSORRES` 与 `SSSTRESC` 都是 `ALIVE`/`DEAD`，因为原回答已是标准写法；如果原记录是 `Living`，则 `SSORRES = Living`、`SSSTRESC = ALIVE`。
- 第 5 行 `SSEVAL = CAREGIVER`：受试者已死亡，状态由家属告知，属于“他人代答”，所以填评价者；前 4 行是受试者本人/常规随访，`SSEVAL` 为空。
- **重点看“缺失的部分”**：死亡日期 `DTHDTC` 不在这里，而在 DM；`DSDECOD = DEATH` 的记录在 DS；死因细节在 DD。SS 只有“DEAD + 2024-05-12 这个评估日”。
- 如果第 2 个月联系不上，应有一条 `SSSTAT = NOT DONE`、`SSREASND = LOST TO FOLLOW-UP` 的记录，而不是把整行删掉。

---

## 7. 常见错误与 Pinnacle 21 常报问题

1. **把死亡日期写进 SS 而不写 DM**：`DTHDTC`/`DTHFL` 为空，SS 却有 `DEAD`。P21 与审阅常见提示大意是“Death information inconsistent with DM”。
2. **用 `SSDTC` 当死亡日期**：评估日 ≠ 死亡日；两者可能相差数天到数周。
3. **SS 里塞死亡细节**：死亡原因、住院经过、尸检结果写成 `SSTESTCD` 或 `SSORRES`，应进 [[DD_死亡详情]]/[[DS_处置]]/[[AE_不良事件]]。
4. **该进 SC 的放 SS**：婚姻状况、教育程度等一次性属性被按月重复评估。
5. **该进 SS 的放 SC**：绝经状态按月评估却堆在 SC，破坏“one record per characteristic”。
6. **用 `SSORRES = UNKNOWN` 代替失访**：把“没评估”伪装成“评估了但结果未知”，生存分析会误判。应 `SSSTAT = NOT DONE` + `SSREASND`。
7. **`SSSTAT = NOT DONE` 却有 `SSORRES`**：状态与结果互斥；P21 常见提示大意是“Result present when --STAT = NOT DONE”。
8. **`SSSTRESC` 缺失**：它是 Exp，`SSORRES` 有值时必须有标准化值。
9. **`SSTESTCD` 自创或不在 CT**：如 `SURVIVAL`（应为 `SURVSTAT`）、`MENOPAUSE`（须查 CT 是否有对应术语）。
10. **`SSSEQ` 重复**：多次随访合并、或同一随访多个问题时最常见。
11. **`SSDTC` 非 ISO 8601 或被补全**：`2024/04/15`、`15-APR-2024`，或只知年月却补成月初。
12. **`SSDY` 出现 0 或算错**：`SSDTC = RFSTDTC` 时应为 1；跨年计算时容易差 1 天。
13. **`VISITNUM` 凭空造**：电话随访用了 TV 里不存在的访视号，且 cSDRG 没有说明。
14. **失访后直接停止记录**：最后一条是 `ALIVE`，之后没有任何 `NOT DONE` 或死亡记录，审阅者无法判断是失访还是数据截断。
15. **`SSEVAL` 用错**：受试者本人回答却填 `INVESTIGATOR`，或家属代答却留空。
16. **SS 与 SV 的时间对不上**：`VISITNUM` 指向的 SV 访视日期与 `SSDTC` 相差很远（例如把死亡后的随访日写成评估日），或 `SSDTC` 落在访视窗口外却没有任何说明，审阅者会怀疑记录错配。
17. **绝经状态等术语硬编码**：自造 `SSTESTCD = MENOPAUSE` 而没有核对 `(SSTESTCD)` codelist，导致 CT 校验失败或与其他研究无法合并。

---

## 8. v3.4 与 v3.3 差异（对照）

**v3.4 基线**：SS 在 SDTMIG v3.4（对应 SDTM v2.0）中仍是 Findings 域，数据集 `ss.xpt`，结构为 one record per finding per visit per subject，Key 为 `STUDYID, USUBJID, SSTESTCD, VISITNUM`，共 **22 个变量**；`SSSEQ` 为 Req，`SSDTC` 为 Exp，`SSSTRESC` 用 C124304（SSTATRS）。

| 变化 | v3.3 | v3.4 | 影响 |
|---|---|---|---|
| 变量集/结构 | 22 个变量，一评估一行 | 同左 | 无结构变化 |
| 角色/Core | `SSSEQ` Req；`SSSTRESC` Exp | 同左 | 无需调整 |
| CT | `(SSTESTCD)`/`(SSTEST)`/`(SSTATRS)` 旧版 | 更新到 v3.4 周期版本 | define 需更新 CT 声明与版本 |
| 版本声明 | `SDTMIGVER = 3.3`、`SDTMVER = 1.7` | `SDTMIGVER = 3.4`、`SDTMVER = 2.0` | define 头必须改 |

**从 3.3 升级到 3.4 的动作**：更新 define 版本声明为 3.4/2.0；核对 `(SSTESTCD)`/`(SSTEST)`/`(SSTATRS)` 的 CT 版本，确保绝经状态等术语有正式 Submission Value；复核生存状态与 DM/DS/DD 的一致性，以及电话随访访视在 TV/SV 中的表达。

---

## 相关笔记

- [[00_SDTM教程总索引]]
- [[03_域的分类与数据集结构]]
- [[04_变量角色与Core属性]]
- [[05_变量命名与派生规则]]
- [[06_日期时间与ISO8601]]
- [[07_受控术语与编码]]
- [[DM_人口学]]
- [[DS_处置]]
- [[DD_死亡详情]]
- [[SC_受试者特征]]
- [[AE_不良事件]]
- [[SV_受试者访视]]
- [[TV_试验访视]]
- [[SUPP_补充限定]]
- [[RELREC_记录关系]]
- [[09_DefineXML与Pinnacle21]]
- [[10_版本差异_v3.3与v3.4]]
