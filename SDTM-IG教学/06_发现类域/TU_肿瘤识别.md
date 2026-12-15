---
title: TU 肿瘤识别（Tumor/Lesion Identification）
tags:
  - SDTM
  - SDTMIG34
  - 发现类
  - TU
category: 发现类域
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
related:
  - "[[00_SDTM教程总索引]]"
  - "[[TR_肿瘤结果]]"
  - "[[RS_疾病反应与临床分类]]"
  - "[[LB_实验室检查]]"
  - "[[SUPP_补充限定]]"
created: 2026-12-06
---

# TU 肿瘤识别（Tumor/Lesion Identification）

> 一句话：TU 是肿瘤研究的“**病灶花名册**”——它只回答“**这个受试者身上有哪些病灶、每个病灶长在哪、用什么方法看到的、谁认定的**”，一行一个被识别的病灶；量出来多大在 [[TR_肿瘤结果]]，综合判成 CR/PR/SD/PD 在 [[RS_疾病反应与临床分类]]。
>
> 读者定位：零基础。读完能看懂 TU 的 spec、能自己拼出 `TULNKID`、能判断一条数据该进 TU 还是 TR，并知道为什么 TU 里没有 `TUSTRESN`。
> 版本：SDTMIG v3.4（对应 SDTM v2.0）；与 v3.3 的差异见第 8 节。

分类：发现类域 ｜ 总索引：[[00_SDTM教程总索引]] ｜ 相关：[[TR_肿瘤结果]]、[[RS_疾病反应与临床分类]]、[[SUPP_补充限定]]、[[RELREC_记录关系]]、[[PR_操作与程序]]

---

## 1. 用途与适用场景

TU 是 **Findings（发现类）** 域，IG 原文对它的定义是：用于**唯一标识**研究中被观察的肿瘤或病灶（malignant tumors、culprit lesions，以及淋巴结等其他疾病部位）的数据。通常由研究者（Investigator）和/或独立评估者（Independent Assessor）识别，并按疾病评估标准分类。以 RECIST 为例，这一步就是确定哪些是**靶病灶（Target）**、哪些是**非靶病灶（Non-Target）**、哪些是**新发病灶（New）**。

一条 TU 记录固定包含五类信息，缺一不可：

1. **身份**：`TULNKID`，这个病灶在整个研究里的“唯一编号”；
2. **位置**：`TULOC`（必要时加 `TULAT`/`TUDIR`/`TUPORTOT`）；
3. **识别方法**：`TUMETHOD`（`CT SCAN`、`MRI`）；
4. **谁识别的**：`TUEVAL`（角色）/`TUEVALID`（具体读片人）；
5. **什么时候识别的**：`TUDTC`/`TUDY`，以及访视信息。

**什么时候用 TU**：

- RECIST 1.1 / iRECIST 的基线病灶识别：把每个靶病灶、非靶病灶各登记一条。
- 研究过程中**新出现**的病灶（`TUORRES = NEW`），需要给它一个 `TULNKID` 供 TR 引用。
- 基线病灶在后续**分裂**成两个独立病灶，需要为分裂后的病灶各建一条 `TUSPLIT` 记录。
- 交叉设计等需要**重新基线（re-baseline）**的场景，重新识别一套靶/非靶病灶。
- 介入研究中的“罪犯病灶（culprit lesion）”、淋巴瘤的受累淋巴结部位识别。
- 良性异常（`BENIGN ABNORMALITY`）如果按方案需要单独登记，也可以放在 `TUORRES` 中。

**什么时候不用 TU**：

| 数据 | 应该去 | 原因 |
|---|---|---|
| 病灶这次量出来 30 mm、那个非靶病灶还是 PRESENT | [[TR_肿瘤结果]] | 测量/状态是 TR 的事，TU 只登记身份 |
| 靶病灶直径之和（SLD）、相对基线变化率、最佳百分比变化 | ADaM（ADTR） | 派生量，不是原始识别信息 |
| 总体应答 CR/PR/SD/PD、iRECIST 的 iUPD/iCPD | [[RS_疾病反应与临床分类]] | 应答是综合判断，不是单个病灶 |
| 影像检查这个“操作”本身（造影剂、扫描参数、设备） | [[PR_操作与程序]] | 操作过程信息进 PR，用 `RELREC` 关联 |
| 影像报告原文、读片医生的一段话 | [[CO_评论]] 或 SUPPTU | 非结构化描述 |
| 肿瘤标志物、淋巴细胞计数等实验室值 | [[LB_实验室检查]] | 不是影像/体检识别的病灶 |

> **零基础提示：TU 到底是“检查结果”还是“名单”？**
> 很多人第一次看肿瘤 spec 会把 TU 当成“影像检查结果表”，于是把每次访视的测量值都塞进来。这是错的。TU 的正确心智模型是**“给病灶上户口”**：一个病灶一生只在 TU 里登记一次（基线），之后每次随访“它多大了、还在不在”全部记在 TR。IG 的 Assumption 明确写着：识别信息（包括位置描述）**不得在每个访视重复**。
> 只有三种情况才允许在基线之后新增 TU 记录：① 出现新病灶；② 原有病灶分裂；③ 方案要求重新基线。除此之外，随访期不该有新的 TU 行。

---

## 2. 数据集结构

| 项目 | 内容 |
|---|---|
| 所属类别 | Findings（发现类） |
| 数据集文件 | `tu.xpt` |
| 数据集 Label | Tumor/Lesion Identification |
| 结构（one record per …） | **One record per identified tumor per subject per assessor**（每个受试者、每个被识别的病灶、每个评估者一行；原文规范表标注 Version 1.0） |
| Key 变量 | `STUDYID, USUBJID, TUTESTCD, TULNKID, TUEVAL, VISITNUM` |
| 是否有 `--SEQ` | **有**，`TUSEQ` 为 Req，受试者内唯一，可任意有效数字 |
| 典型记录量级 | 每个受试者通常 2～10 条（靶病灶 1～5 个 + 非靶病灶若干 + 新病灶/分裂病灶），整个研究几百到几千行，远小于 TR |
| 排序 | 通常按 `USUBJID`、`TULNKID`、`TUDTC`/`VISITNUM`、`TUSEQ` 排序 |
| 变量前缀 | `TU` |
| 数据集版本声明 | `SDTMIGVER = 3.4`、`SDTMVER = 2.0`（define 中声明） |

**“per assessor”怎么理解**：同一个时点，研究者看一遍、独立评审委员会（IRC）看一遍，甚至 IRC 内两位放射科医生各看一遍，就产生**多套并行**的 TU 记录。区分靠 `TUEVAL`（角色，如 `INVESTIGATOR`、`INDEPENDENT ASSESSOR`）+ `TUEVALID`（具体读片人，如 `RADIOLOGIST 1`），被采纳的那套用 `TUACPTFL = Y` 标出。

**一句话判断**：这条数据是“**某个病灶的身份/位置/识别方式**”，进 TU；是“**这个病灶这次多大了**”，进 TR；是“**整体算不算进展**”，进 RS。

---

## 3. 变量逐个说明

按原文规范表顺序，共 **31 个变量**，标识类 9 个、主题与结果 5 个、限定类 10 个、时间类 7 个。**所有 `Perm` 变量均列出，一个不省。**

### 3.1 标识类（Identifier）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| STUDYID | Study Identifier | Char | Identifier | Req | 研究编号，如 `ABC-001` | 全研究统一，所有域必须一致 |
| DOMAIN | Domain Abbreviation | Char | Identifier | Req | 固定值 `TU` | 每行都填 `TU` |
| USUBJID | Unique Subject Identifier | Char | Identifier | Req | 全研究唯一 | 必须能在 [[DM_人口学]] 找到 |
| TUSEQ | Sequence Number | Num | Identifier | Req | 任意有效数字 | 受试者内唯一，主要作用是保证唯一性与排序，不承载业务含义 |
| TUGRPID | Group ID | Char | Identifier | Perm | 自由文本 | 把一组相关记录串起来；**当病灶被拆分或合并**、需要说明“这几条原本是一家”时特别有用 |
| TUREFID | Reference ID | Char | Identifier | Perm | 自由文本 | 内部或外部引用号，如影像号、PACS 检查号 |
| TUSPID | Sponsor-Defined Identifier | Char | Identifier | Perm | 自由文本 | 申办方自定义编号，常放 CRF 行号或读片工单行号 |
| TULNKID | Link ID | Char | Identifier | Exp | 自由文本，如 `T01`、`NT01`、`T04.1` | **TU 的“主键”**：给每个被识别病灶一个全研究稳定的唯一代码，TR 的 `TRLNKID` 与它一一对应 |
| TULNKGRP | Link Group ID | Char | Identifier | Perm | 自由文本 | 跨域链接用的**组**标识，通常是多对一；例如把“同一套再基线病灶”或“同一次识别评估”归到一组，供 RS/TR 做组级关联 |

> `TULNKID` 是 **Exp**——列必须有、值也必须有。没有它，TR 里的测量就成了“孤儿”。`TULNKGRP` 是 Perm，只有需要表达“一组记录同属一次评估/一套基线”时才填。

### 3.2 主题与结果（Topic / Synonym Qualifier / Result Qualifier）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| TUTESTCD | Tumor/Lesion ID Short Name | Char | Topic | Req | `(TUTESTCD)`；常见 `TUMIDENT`、`TUSPLIT` | 识别项短名；≤8 字符，只能字母/数字/下划线，不能以数字开头 |
| TUTEST | Tumor/Lesion ID Test Name | Char | Synonym Qualifier | Req | `(TUTEST)`；如 `Tumor Identification`、`Tumor Split` | `TUTESTCD` 的全名，≤40 字符，必须与 `TUTESTCD` 按 CT 成对出现 |
| TUORRES | Tumor/Lesion ID Result | Char | Result Qualifier | Exp | 自由文本；常见 `TARGET`、`NON-TARGET`、`NEW`、`BENIGN ABNORMALITY` | 识别的**结论**：这个病灶属于哪一类。注意它装的是“分类”，不是尺寸 |
| TUSTRESC | Tumor/Lesion ID Result Std. Format | Char | Result Qualifier | Exp | `(TUIDRS)` | `TUORRES` 的标准化版本；把所有同义写法（如 `TARGET LESION`、`TARGET`）统一到 CT 的 Submission Value |
| TUNAM | Laboratory/Vendor Name | Char | Record Qualifier | Perm | 自由文本 | 执行识别的影像中心/供应商名称；研究者自己完成全部识别时可为空 |

> **TU 没有 `TUSTRESN`，也没有 `TUSTRESU`**。这不是漏写：TU 的结果是**分类**（靶/非靶/新/良性），不是连续测量，所以只需要字符型的 `TUSTRESC`。数值测量（长径、短径）在 [[TR_肿瘤结果]] 的 `TRSTRESN` 里。

### 3.3 限定类（Record Qualifier / Variable Qualifier）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| TULOC | Location of the Tumor/Lesion | Char | Record Qualifier | Exp | `(LOC)`，如 `LIVER`、`LUNG`、`LYMPH NODE` | 病灶的解剖位置。**是 Exp**：只要识别了病灶，位置列就必须存在（值是否为空取决于采集详细程度） |
| TULAT | Laterality | Char | Variable Qualifier | Perm | `(LAT)`：`LEFT`、`RIGHT`、`BILATERAL` | 偏侧性，进一步细化 `TULOC` |
| TUDIR | Directionality | Char | Variable Qualifier | Perm | `(DIR)`：`UPPER`、`LOWER`、`ANTERIOR` 等 | 方向性，进一步细化 `TULOC` |
| TUPORTOT | Portion or Totality | Char | Variable Qualifier | Perm | `(PORTOT)`：`ENTIRE`、`SINGLE`、`SEGMENT`、`MULTIPLE` | 描述病灶是占据整个器官还是某个区段/多发病灶 |
| TUMETHOD | Method of Identification | Char | Record Qualifier | Exp | `(METHOD)`：`MRI`、`CT SCAN` 等 | 识别病灶所用的方法。**是 Exp**，因为“怎么发现这个病灶的”是判读可信度的前提 |
| TULOBXFL | Last Observation Before Exposure Flag | Char | Record Qualifier | Exp | `(NY)`：`Y` 或空 | 首次暴露（`RFXSTDTC`）之前**最后一条非缺失**记录标 `Y`；由程序派生 |
| TUBLFL | Baseline Flag | Char | Record Qualifier | Perm | `(NY)`：`Y` 或空 | 申办方定义的基线标志；仅为向后兼容保留，**权威基线在 ADaM** |
| TUEVAL | Evaluator | Char | Record Qualifier | Exp | `(EVAL)`：`INVESTIGATOR`、`INDEPENDENT ASSESSOR`、`ADJUDICATION COMMITTEE` | 给出识别结论的人的角色。**是 Exp**：只要纳入独立评审数据，**所有行都必须有值**，研究者那套也要写 `INVESTIGATOR` |
| TUEVALID | Evaluator Identifier | Char | Variable Qualifier | Perm | `(MEDEVAL)`：`RADIOLOGIST1`、`RADIOLOGIST2` | 区分同一角色下的多个评价人；**填了它就必须同时填 `TUEVAL`** |
| TUACPTFL | Accepted Record Flag | Char | Record Qualifier | Perm | `(NY)`：`Y` 或空 | 多评价者同时点评时，标出“被采纳”的那套；**只能由独立评审方给出，不得由申办方自行派生** |

> `TULOC`、`TUMETHOD`、`TUEVAL` 三个都是 **Exp**，这在发现类域里算“要求很硬”的一组。它们共同回答“**在哪、怎么看到、谁说的**”。如果 spec 里把这三列删掉或全部留空，P21 会按“缺少 Exp 变量/Exp 变量无值”提示。

### 3.4 时间类（Timing）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| VISITNUM | Visit Number | Num | Timing | Exp | 数值 | 临床访视编号，用于排序；`VISIT` 的数值版 |
| VISIT | Visit Name | Char | Timing | Perm | 方案定义的访视名，如 `SCREEN`、`WEEK 16` | 访视名称 |
| VISITDY | Planned Study Day of Visit | Num | Timing | Perm | 整数 | 计划访视日，以 `RFSTDTC` 为基准 |
| TAETORD | Planned Order of Element within Arm | Num | Timing | Perm | 整数 | 该评估所属元素在臂内的计划顺序 |
| EPOCH | Epoch | Char | Timing | Perm | `(EPOCH)`：`SCREENING`、`TREATMENT`、`FOLLOW-UP` 等 | 评估时点所属的试验阶段 |
| TUDTC | Date/Time of Tumor/Lesion Identification | Char | Timing | Exp | ISO 8601 | **扫描/影像/体检的实际日期时间**。IG 特别强调：它不是“读片日”，也不是访视日 |
| TUDY | Study Day of Tumor/Lesion Identification | Num | Timing | Perm | 整数，无 0 | 以 `RFSTDTC` 为基准的研究日，按 `TUDTC - RFSTDTC` 计算 |

### 3.5 易混变量对照

| 容易混的一对 | 区别 |
|---|---|
| `TUTESTCD` vs `TUTEST` | 前者是 ≤8 字符的短名（程序里当变量名/筛选条件），后者是 ≤40 字符的全名；两者必须按 `(TUTESTCD)`/`(TUTEST)` CT 成对匹配，不能一个自创一个用标准 |
| `TUORRES` vs `TUSTRESC` | `TUORRES` 保留 CRF 原样，`TUSTRESC` 是标准化后的 CT 值。例如 CRF 写 `Target Lesion`，`TUSTRESC` 应为 `TARGET` |
| `TULNKID` vs `TULNKGRP` | `TULNKID` 是**单个病灶**的身份证（一对一，TR 用它）；`TULNKGRP` 是**一组记录**的批次号（多对一，RS/TR 组级关联用） |
| `TULOC` vs `TULAT`/`TUDIR`/`TUPORTOT` | 后者是前者的“细化限定”，只有采集被拆成多个字段时才用；`TULOC` 仍要填到能定位的最具体层级 |
| `TUEVAL` vs `TUEVALID` | `TUEVAL` 是角色（研究者/独立评审/裁决委员会），`TUEVALID` 是同一角色下的具体人（放射科医生 1/2） |
| `TULOBXFL` vs `TUBLFL` vs `TUACPTFL` | 前者是“暴露前最后一次”（程序派生），中者是“基线”（申办方定义、仅为兼容），后者是“多评审中被采纳的那套”（独立评审给） |
| `TUDTC` vs `VISIT` 日期 | `TUDTC` 是影像/体检实际发生日；访视日期在 [[SV_受试者访视]] 的 `SVSTDTC`。两者可以不同（比如访视当天没做成，隔天补做） |

---

## 4. 关键派生规则

1. **什么时候建 TU 记录**：受试者完成一次病灶识别（通常是基线影像/体检判读）后，**每个被识别的病灶建一条**。靶病灶 3 个、非靶病灶 2 个，就建 5 条。不要把“一次影像检查”建成一条。
2. **`TUTESTCD`/`TUTEST` 取值**：常规识别用 `TUMIDENT` / `Tumor Identification`；病灶分裂用 `TUSPLIT` / `Tumor Split`。两者都必须取自 `(TUTESTCD)`/`(TUTEST)`，不得自造 `TARGET`、`LESION` 之类当测试名。
3. **`TUORRES` → `TUSTRESC`**：`TUORRES` 照抄 CRF/读片表原文，`TUSTRESC` 映射到 `(TUIDRS)` 的 Submission Value。常见映射：`Target`/`TARGET LESION` → `TARGET`；`Non-target` → `NON-TARGET`；`New lesion` → `NEW`；`Benign` → `BENIGN ABNORMALITY`。映射表要写进 define 的 Value-Level Metadata。
4. **`TULNKID` 的构造**：IG 说它是**复合值**，可以携带四类信息——① 评估者角色（当不是主要研究者时）；② 靶/非靶；③ 追踪序号；④ 是否分裂。项目里最常见的写法是 `T01`、`T02`…（靶）、`NT01`、`NT02`…（非靶）、`NEW01`（新病灶）；多评审时加前缀，如 `R1-T01`、`R2-T01`。**规则一旦定下，全研究不能变**，否则 TR 对不上。
5. **分裂病灶的编号**：原病灶 `T04` 在第 16 周分裂为两个，则新增两条 `TUSPLIT` 记录，`TULNKID` 分别为 `T04.1`、`T04.2`（在父编号后加 `.1`/`.2`），`TUORRES` 仍为 `TARGET`，`TUGRPID` 建议填父编号以便追溯。父记录 `T04` 本身保留不动。
6. **`TULOC` 的映射**：CRF 上的解剖部位要映射到 `(LOC)` 的标准词。如果位置被拆成“部位 + 左右 + 上下 + 范围”多个字段，则分别落到 `TULOC`/`TULAT`/`TUDIR`/`TUPORTOT`，**不要**把 `LIVER-LEFT` 这种拼接串硬塞进 `TULOC`。
7. **`TUDTC` 取哪个日期**：取**扫描/影像/体检实际执行的日期时间**。不是影像科出报告/读片的日期，也不是访视计划日期。若只有日期没有时间，就写 `2024-02-20`，不要补 `T00:00`。
8. **`TUDY` 的计算**：`TUDTC - RFSTDTC`，在 `RFSTDTC` 当天或之后 `+1`，之前不加；**没有第 0 天**。例如 `RFSTDTC = 2024-03-01`、`TUDTC = 2024-02-20` → `TUDY = -10`；`TUDTC = 2024-06-18` → `TUDY = 110`。任一端不完整则不计算，留空（详见 [[06_日期时间与ISO8601]]）。
9. **`TUEVAL`/`TUEVALID` 的配套**：只有研究者数据时，`TUEVAL` 可留空（IG 允许），但一旦纳入独立评审，**研究者行必须补 `INVESTIGATOR`**；`TUEVALID` 有值则 `TUEVAL` 必须有值，二者不能单独存在。
10. **`TUACPTFL` 不归申办方**：它由独立评审在多个评审人意见不一致时指定“采纳哪套”。申办方不能为了“方便分析”自行标 `Y`；记录选择应在 ADaM 里做。这是 IG 明文限制。
11. **新病灶必须 TU + TR 双写**：发现明确的新病灶时，TU 建一条 `TUORRES = NEW`，同时 TR 至少要有一条 `TRLNKID = 该新病灶编号`、`TRTESTCD = TUMSTATE`、`TRORRES = PRESENT` 的记录。只写 TU 不写 TR（或反之）是最常见的“跨域不完整”问题。
12. **未做影像怎么表达**：TU 规范表**没有** `--STAT`/`--REASND`，所以“这次没做影像/没法评估”不产生 TU 记录。未评估状态应在 TR（`TRSTAT = NOT DONE` 及原因）或 RS（整体不可评估）侧表达，必要时用 SUPPTU 补充说明。
13. **影像操作信息走 PR**：如果采集了扫描参数、造影剂、设备型号等“操作过程”数据，放 [[PR_操作与程序]]，再用 [[RELREC_记录关系]] 把 PR 与 TU 关联（通常是 dataset-to-dataset 链接）。

---

## 5. 与其他域的关系

- **与 [[TR_肿瘤结果]]（最强关联）**：`TR.TRLNKID = TU.TULNKID`，一对一。TU 给身份和位置，TR 给每次随访的测量值/状态。TU 中每个靶/非靶病灶都应在 TR 中有对应的基线测量；TR 中出现的每个 `TRLNKID` 都应能在 TU 找到“户口”。IG 也允许用 `RELREC` 做 dataset-to-dataset 的显式声明。
- **与 [[RS_疾病反应与临床分类]]**：RS 存的是**整体应答**（`RSORRES = CR/PR/SD/PD/NE`），由 TR 的逐病灶测量按 RECIST 规则综合而来，不直接引用 TU 的 `TULNKID`；需要把“这次应答评估基于哪组病灶”说清时，用 `TULNKGRP` / `RSLNKGRP` 做组级关联。
- **与 [[DM_人口学]]**：`USUBJID` 必须一致；`TUDY` 依赖 DM 的 `RFSTDTC`；`TULOBXFL` 依赖 `RFXSTDTC`。DM 里没有“肿瘤类型”这类信息，肿瘤诊断/分期应进 [[MH_病史]] 或 [[SC_受试者特征]]（按项目约定）。
- **与 [[SV_受试者访视]]**：`VISITNUM`/`VISIT` 应能在 SV 中找到对应访视；`TUDTC` 与 `SVSTDTC` 可以不同（补做影像）。
- **与 [[PR_操作与程序]]**：影像/活检等操作的过程信息在 PR；用 `RELREC` 关联到 TU 的具体病灶识别记录。
- **与 [[EX_暴露]]**：`TULOBXFL` 以 `RFXSTDTC`（即最早暴露）为界；`TUDY` 以 `RFSTDTC` 为基准。
- **与 [[SUPP_补充限定]]（SUPPTU）**：IG 明确给出两个肿瘤专用 supplemental qualifier——`PREVIR`（Previously Irradiated，该病灶既往是否接受过放疗）与 `PREVIRP`（Irradiated then Subsequent Progression，放疗后是否进展）。其他非标信息（如读片备注、病灶来源）也放 SUPPTU，`RDOMAIN = TU`、`IDVAR = TUSEQ`。
- **与 [[RELREC_记录关系]]**：TU 与 PR、TU 与 TR 的非标准关联、分裂病灶的父子关系说明，都可用 RELREC 表达；但 `TULNKID` 本身已能覆盖绝大多数 TU–TR 关联。
- **与 [[LB_实验室检查]]**：肿瘤标志物（CEA、CA-125）、ctDNA 等实验室指标在 LB，不因“和肿瘤有关”就放进 TU。
- **与 [[PE_体格检查]]**：可触及的浅表病灶（如皮下结节、淋巴结）由体检发现时，识别记录仍在 TU（`TUMETHOD = PHYSICAL EXAMINATION`），体检的一般性描述在 PE。

---

## 6. 完整示例记录

下面演示一名受试者在基线识别 3 个靶病灶 + 1 个非靶病灶，第 16 周其中一个靶病灶分裂为两个，第 32 周出现一个新病灶。设 `RFSTDTC = 2024-03-01`，基线影像日为 2024-02-20（`TUDY = -10`），第 16 周为 2024-06-18（`TUDY = 110`），第 32 周为 2024-10-08（`TUDY = 222`）。为便于阅读只列关键列。

| USUBJID | TUSEQ | TULNKID | TUTESTCD | TUTEST | TUORRES | TUSTRESC | TULOC | TULAT | TUMETHOD | TUEVAL | TUDTC | TUDY | VISITNUM | VISIT |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| ABC-001-001 | 1 | T01 | TUMIDENT | Tumor Identification | TARGET | TARGET | LIVER | | CT SCAN | INVESTIGATOR | 2024-02-20 | -10 | 1 | SCREEN |
| ABC-001-001 | 2 | T02 | TUMIDENT | Tumor Identification | TARGET | TARGET | LUNG | RIGHT | CT SCAN | INVESTIGATOR | 2024-02-20 | -10 | 1 | SCREEN |
| ABC-001-001 | 3 | T03 | TUMIDENT | Tumor Identification | TARGET | TARGET | LIVER | | CT SCAN | INVESTIGATOR | 2024-02-20 | -10 | 1 | SCREEN |
| ABC-001-001 | 4 | NT01 | TUMIDENT | Tumor Identification | NON-TARGET | NON-TARGET | LYMPH NODE | LEFT | CT SCAN | INVESTIGATOR | 2024-02-20 | -10 | 1 | SCREEN |
| ABC-001-001 | 5 | T03.1 | TUSPLIT | Tumor Split | TARGET | TARGET | LIVER | | CT SCAN | INVESTIGATOR | 2024-06-18 | 110 | 5 | WEEK 16 |
| ABC-001-001 | 6 | NEW01 | TUMIDENT | Tumor Identification | NEW | NEW | BONE | | CT SCAN | INVESTIGATOR | 2024-10-08 | 222 | 9 | WEEK 32 |

**这个例子在演示什么**：

- 行 1–4：基线一次性识别。三个靶病灶 `T01`/`T02`/`T03`、一个非靶病灶 `NT01`，各一行；位置只在 TU 出现一次，后续随访不再重复。
- 行 5：`T03` 在第 16 周分裂，只展示了 `T03.1` 一条（实际还应有一条 `T03.2`，同一次访视、同样 `TUSPLIT`），`TULNKID` 在父编号后加 `.1`；父记录 `T03` 保留不动，可用 `TUGRPID = T03` 把父子串起来。
- 行 6：第 32 周新发骨病灶，`TUORRES = NEW`，并需要同时在 [[TR_肿瘤结果]] 里写一条 `TRLNKID = NEW01`、`TRTESTCD = TUMSTATE`、`TRORRES = PRESENT`。
- `TUACPTFL` 全空：本示例只有研究者一套识别数据，没有独立评审，因此不需要（也不允许申办方自行）标记采纳记录。
- 注意 `TUDTC` 用的是影像执行日，而不是访视计划日；`TUDY` 以 `RFSTDTC` 为基准且无第 0 天。

---

## 7. 常见错误与 Pinnacle 21 常报问题

1. **把每次随访的测量都建成 TU 记录**：同一 `TULNKID` 在每个访视重复出现。TU 的 Assumption 明确要求识别信息不得按访视重复；随访测量应进 TR。P21 常见提示大意是“同一受试者同一 `TULNKID` 存在重复识别记录”。
2. **`TULNKID` 为空或不稳定**：`TULNKID` 是 Exp，不能空；也不能第一次叫 `T01`、第二次叫 `LESION1`。TR 的 `TRLNKID` 会因此全部变成孤儿。
3. **`TUTESTCD` 自创**：用 `TARGET`、`LESION`、`TUMOR` 当测试短名。`TUTESTCD` 只能取 `(TUTESTCD)` 中的值（`TUMIDENT`、`TUSPLIT` 等），且必须与 `TUTEST` 成对。
4. **`TUORRES` 与 `TUSTRESC` 不一致**：`TUORRES = Target Lesion` 而 `TUSTRESC` 空；或 `TUSTRESC` 写了 `TARGET LESION` 这种非 CT 值。`TUSTRESC` 必须是 `(TUIDRS)` 的 Submission Value。
5. **`TULOC` 缺失或拼接**：Exp 变量整列为空，或写成 `LIVER, LEFT LOBE` 这种复合串。应拆到 `TULOC` + `TULAT`/`TUDIR`/`TUPORTOT`。
6. **`TUMETHOD` 为空**：Exp 变量无值。RECIST 场景应写 `CT SCAN` 或 `MRI`，且要与 TR 的 `TRMETHOD` 一致（同一病灶同一时点不应一个说 CT 一个说 MRI）。
7. **纳入独立评审后 `TUEVAL` 有空值**：IG 要求“只要包含一个或多个独立评审的数据，`TUEVAL` 整列不得有空值”，研究者行必须写 `INVESTIGATOR`。
8. **`TUEVALID` 有值但 `TUEVAL` 为空**：两者必须同时存在；`TUEVALID` 还必须在 `(MEDEVAL)` 中。
9. **申办方自己填 `TUACPTFL = Y`**：违反 IG 限制（该标志只由独立评审给出）。P21 常见提示大意是“`TUACPTFL` 不应由申办方派生/填充”。
10. **新病灶只在 TR 出现、TU 没有记录**：新病灶必须在 TU 和 TR 双写；只在 TR 写 `TUMSTATE = PRESENT` 会导致“TR 的 `TRLNKID` 在 TU 中不存在”。
11. **分裂病灶直接改父记录**：把 `T04` 的位置/编号改成 `T04.1`，导致历史 TR 记录对不上。正确做法是保留父记录、新增 `.1`/`.2` 子记录。
12. **`TUDTC` 用了读片日或访视日**：IG 明确指出 `TUDTC` 是扫描/影像/体检日期，不是读片日，也不是访视日。
13. **`TUDY` 算错或出现 0**：`TUDTC = RFSTDTC` 时应为 1；`TUDTC` 早于 `RFSTDTC` 时为负且不加 1。
14. **`TUDTC` 非 ISO 8601**：写成 `2024/02/20`、`20-FEB-2024`，或把只有年月日的日期补成 `T00:00`。
15. **不该用的变量硬加**：IG 列出 TU 一般不使用的限定词，包括 `--MODIFY`、`--POS`、`--BODSYS`、`--ORNRLO`、`--ORNRHI`、`--STNRLO`、`--STNRHI`、`--STNRC`、`--NRIND`、`--XFN`、`--LOINC`、`--SPEC`、`--SPCCND`、`--FAST`、`--TOX`、`--TOXGR`、`--SEV`；需要这些语义时应重新考虑数据该放哪个域，或用 SUPPTU。

---

## 8. v3.4 与 v3.3 差异（对照）

**v3.4 基线**：TU 在 SDTMIG v3.4（对应 SDTM v2.0）中仍是肿瘤 Findings 域，数据集 `tu.xpt`，结构为 one record per identified tumor per subject per assessor，Key 为 `STUDYID, USUBJID, TUTESTCD, TULNKID, TUEVAL, VISITNUM`，共 **31 个变量**；`TUSEQ` 为 Req，`TULNKID`、`TULOC`、`TUMETHOD`、`TUEVAL` 为 Exp。

| 变化 | v3.3 | v3.4 | 影响 |
|---|---|---|---|
| 变量集/结构 | 31 个变量，一病灶一行 | 同左 | 无结构变化 |
| 角色/Core | `TULNKID`、`TULOC`、`TUMETHOD`、`TUEVAL` 为 Exp | 同左 | 无需调整 |
| CT | `(TUTESTCD)`/`(TUTEST)`/`(TUIDRS)`/`(METHOD)` 旧版 | 更新到 v3.4 周期版本 | define 需更新 CT 声明 |
| 版本声明 | `SDTMIGVER = 3.3`、`SDTMVER = 1.7` | `SDTMIGVER = 3.4`、`SDTMVER = 2.0` | define 头必须改 |

**从 3.3 升级到 3.4 的动作**：更新 define 版本声明为 3.4/2.0；复核 `TUTESTCD`/`TUTEST` 的 CT 版本与 `TUACPTFL` 的使用说明；确认 `TULNKID` 与 TR 的 `TRLNKID` 一一对应、新病灶/分裂病灶的表达完整。

---

## 相关笔记

- [[00_SDTM教程总索引]]
- [[03_域的分类与数据集结构]]
- [[04_变量角色与Core属性]]
- [[05_变量命名与派生规则]]
- [[06_日期时间与ISO8601]]
- [[07_受控术语与编码]]
- [[TR_肿瘤结果]]
- [[RS_疾病反应与临床分类]]
- [[DM_人口学]]
- [[SV_受试者访视]]
- [[PR_操作与程序]]
- [[EX_暴露]]
- [[LB_实验室检查]]
- [[PE_体格检查]]
- [[SUPP_补充限定]]
- [[RELREC_记录关系]]
- [[09_DefineXML与Pinnacle21]]
- [[10_版本差异_v3.3与v3.4]]
