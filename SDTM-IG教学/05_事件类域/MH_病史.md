---
title: MH 病史（Medical History）
tags:
  - SDTM
  - SDTMIG34
  - 事件类
  - MH
category: 事件类域
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
related:
  - "[[00_SDTM教程总索引]]"
  - "[[AE_不良事件]]"
  - "[[CM_合并用药]]"
  - "[[PR_操作与程序]]"
  - "[[SUPP_补充限定]]"
  - "[[RELREC_记录关系]]"
created: 2026-12-06
---

# MH 病史（Medical History）

> 一句话：MH 记录受试者**进入研究之前**的疾病、症状、手术史、过敏史等既往情况，一个病史事件一行；入组后新发生或加重的事件归 AE，不在 MH 里重复。
>
> 读者定位：零基础。读完能判断一条病史该进 MH 还是 AE/CM/PR，能处理“持续中/已结束”的相对时间，能用 `MHEVDTYP` 区分“症状开始”和“确诊日期”。

分类：事件类域 ｜ 总索引：[[00_SDTM教程总索引]] ｜ 相关：[[AE_不良事件]]、[[CM_合并用药]]、[[PR_操作与程序]]、[[SUPP_补充限定]]、[[RELREC_记录关系]]

---

## 1. 用途与适用场景

MH（Medical History，病史）是 Events 类中记录“受试者入组前健康背景”的域。它回答：

- 受试者过去得过什么病（`MHTERM`、`MHDECOD`）；
- 这些病属于哪个系统/哪类病史（`MHCAT`、`MHSCAT`、`MHBODSYS`）；
- 什么时候开始的、什么时候结束的、入组时是否还在持续（`MHSTDTC`、`MHENDTC`、`MHENRF`）；
- 这个日期是“症状开始”还是“确诊”（`MHEVDTYP`）；
- 预先列出的病史问题是否发生、有没有回答（`MHPRESP`、`MHOCCUR`、`MHSTAT`）。

典型场景：

- 一般病史：高血压、糖尿病、哮喘、偏头痛、既往骨折；
- 心血管病史：心衰、心梗、卒中；
- 过敏史：青霉素过敏、食物过敏；
- 妇科/生殖病史；
- 主要诊断（肿瘤研究的原发肿瘤诊断等）；
- 危险因素清单：吸烟、肥胖、家族史等（按方案）。

**什么时候用 MH**：

- 知情同意/首次给药**之前**已经存在的疾病、症状、过敏、手术史（手术史若方案作为病史收集，可进 MH；若作为操作记录，进 [[PR_操作与程序]]）。
- 筛选期按 CRF 清单逐项询问的既往病史。
- 研究开始时就“持续中/活动”的慢性病。

**什么时候不用 MH**：

- **入组后新发生或加重的事件**进 [[AE_不良事件]]。MH 是“入组前背景”，AE 是“入组后事件”。
- **既往用药**进 [[CM_合并用药]]；**既往手术/操作**如按操作记录，进 [[PR_操作与程序]]。MH 只放“疾病/症状/诊断”本身。
- 研究处置、知情、随机、退出、死亡进 [[DS_处置]]。
- 方案偏离进 [[DV_方案偏离]]。
- 实验室、生命体征等测量进 Findings 域。
- 受试者“非疾病”的特征（吸烟量、教育程度、体重指数等）可进 [[SC_受试者特征]]，不要硬塞进 MH。

**MH、AE、CM、PR 的边界**

| 数据 | 进哪个域 | 判断要点 |
|---|---|---|
| 入组前确诊的高血压 | MH | 时间在知情/首剂之前，记录疾病本身 |
| 入组后新发的高血压 | AE | 时间在入组后，属于不良事件 |
| 入组前就有、入组后加重的高血压 | MH + AE | MH 保留基线，AE 记录加重事件，必要时 RELREC |
| 因高血压长期服用的药 | CM | 药物进 CM，疾病进 MH |
| 入组前的阑尾切除术 | PR 或 MH | 若按“操作”收集进 PR；若按“手术史”收集进 MH，二者择一 |
| 吸烟史 | SC 或 MH | 按方案约定；作为危险因素病史可进 MH，作为受试者特征可进 SC |

这张表的核心是“一个事实只在一个域做主记录”。同一个临床情况可能在多个域留下痕迹，但主记录必须有唯一归属；否则计数、去重和审阅都会出问题。

> **零基础提示：MH 和 AE 的分界线是“时间 + 是否新发/加重”。**
> 入组前就有、入组时仍存在的病 → MH，并用 `MHENRF = DURING/AFTER` 表示持续到研究期。入组后新发生的病 → AE。入组前有、入组后加重且方案定义为 AE → 在 AE 记录加重事件，MH 保留基线病史，两者可用 RELREC 关联，但不能把同一次加重既当 MH 又当 AE 重复计数。

---

## 2. 数据集结构

| 项目 | 内容 |
|---|---|
| 所属类别 | Events（事件类域） |
| 数据集文件 | `mh.xpt` |
| 数据集 Label | Medical History |
| 数据集版本 | SDTMIG 3.4（对应 SDTM 2.0） |
| 结构（one record per …） | **One record per medical history event per subject**（每个受试者的每个病史事件一行） |
| Key 变量 | `STUDYID, USUBJID, MHDECOD`（取自 v3.4 structures.txt） |
| 是否有 `--SEQ` | **有**，`MHSEQ` 为 Req，受试者内唯一 |
| 典型记录量级 | 每个受试者几条到几十条；老年、慢病研究更多 |
| 排序 | 通常按 `USUBJID, MHSEQ` 或按 `MHCAT, MHSEQ` |
| 变量前缀 | `MH` |

**什么进 MH、什么不进**：

- 进：入组前已存在的疾病、症状、过敏、主要诊断、按方案收集的危险因素/病史清单项。
- 不进：入组后新发/加重事件（AE）、既往用药（CM）、操作过程（PR）、研究状态（DS）、方案偏离（DV）。

**同一疾病可以有多条记录**。例如“心衰”既收集了症状开始日期，又收集了确诊日期，按 IG 的做法应建两条记录，用 `MHEVDTYP` 区分，并用 `MHSPID` 或 `MHGRPID` 关联。这不是重复，而是同一个疾病的不同“日期侧面”。

---

## 3. 变量逐个说明

以下按 v3.4 规范表顺序列出 **全部 27 个变量**，包括全部 `Perm` 变量。

### 3.1 标识类（Identifier）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| STUDYID | Study Identifier | Char | Identifier | Req | 研究编号 | 全研究统一 |
| DOMAIN | Domain Abbreviation | Char | Identifier | Req | 固定 `MH` | 本域缩写 |
| USUBJID | Unique Subject Identifier | Char | Identifier | Req | 全研究唯一 | 与 DM 一致 |
| MHSEQ | Sequence Number | Num | Identifier | Req | 任意有效数字 | 受试者内唯一 |
| MHGRPID | Group ID | Char | Identifier | Perm | 自由文本/数字 | 把同一疾病的多条记录（如症状开始/确诊）串起来 |
| MHREFID | Reference ID | Char | Identifier | Perm | 自由文本 | 内部/外部病史标识 |
| MHSPID | Sponsor-Defined Identifier | Char | Identifier | Perm | 自由文本 | 申办方自定义标识，如 CRF 行号；也可用于关联同一疾病的多条记录 |

### 3.2 主题、编码与分组类

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| MHTERM | Reported Term for the Medical History | Char | Topic | Req | 自由文本/预印术语 | 病史事件的报告术语，MH 的 Topic，必须有值 |
| MHMODIFY | Modified Reported Term | Char | Synonym Qualifier | Perm | 自由文本 | 为编码方便而修改后的术语；按 SOP 使用 |
| MHDECOD | Dictionary-Derived Term | Char | Synonym Qualifier | Perm | `*` | 词典编码后的 PT；编码时才填 |
| MHEVDTYP | Medical History Event Date Type | Char | Variable Qualifier | Perm | C124301（MHEDTTYP） | 说明 `MHSTDTC`/`MHENDTC` 代表疾病的哪个日期侧面，如 `DIAGNOSIS`、`SYMPTOMS`、`RELAPSE`、`INFECTION` |
| MHCAT | Category for Medical History | Char | Grouping Qualifier | Perm | `*` | 病史大类，如 `GENERAL MEDICAL HISTORY`、`CARDIAC MEDICAL HISTORY`、`ALLERGY MEDICAL HISTORY` |
| MHSCAT | Subcategory for Medical History | Char | Grouping Qualifier | Perm | `*` | `MHCAT` 的进一步细分，常放 CRF 上的系统/部位，如 `RESPIRATORY`、`CNS` |
| MHPRESP | Medical History Event Pre-Specified | Char | Variable Qualifier | Perm | `(NY)`：`Y` 或空 | `Y` 表示该病史术语在 CRF 上预先列出 |
| MHOCCUR | Medical History Occurrence | Char | Record Qualifier | Perm | `(NY)`：`Y` / `N` 或空 | 预先列出的病史条件是否曾经发生/存在；自发报告为空 |
| MHSTAT | Completion Status | Char | Record Qualifier | Perm | `(ND)`：`NOT DONE` | 预先列出的问题未问/未答时使用 |
| MHREASND | Reason Medical History Not Collected | Char | Record Qualifier | Perm | 自由文本 | `MHSTAT = NOT DONE` 时的原因 |
| MHBODSYS | Body System or Organ Class | Char | Record Qualifier | Perm | `*` | 词典派生的 SOC；多轴词典下是分析用 SOC |

### 3.3 时间类（Timing）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| TAETORD | Planned Order of Element within Arm | Num | Timing | Perm | 整数 | 评估时所在元素的计划顺序 |
| EPOCH | Epoch | Char | Timing | Perm | `(EPOCH)` | 病史事件评估所属试验阶段 |
| MHDTC | Date/Time of History Collection | Char | Timing | Perm | ISO 8601 | 病史信息的收集日期/时间 |
| MHSTDTC | Start Date/Time of Medical History Event | Char | Timing | Perm | ISO 8601 | 病史事件开始日期/时间，允许部分日期 |
| MHENDTC | End Date/Time of Medical History Event | Char | Timing | Perm | ISO 8601 | 病史事件结束日期/时间 |
| MHDY | Study Day of History Collection | Num | Timing | Perm | 整数，无 0 | 收集日相对 `RFSTDTC` 的研究日 |
| MHENRF | End Relative to Reference Period | Char | Timing | Perm | `(STENRF)` | 病史结束相对研究参考期（`RFSTDTC`/`RFENDTC`）的位置 |
| MHENRTPT | End Relative to Reference Time Point | Char | Timing | Perm | `(STENRF)` | 病史结束相对特定参考时间点的位置 |
| MHENTPT | End Reference Time Point | Char | Timing | Perm | 日期或文本 | `MHENRTPT` 指向的参考点 |

### 3.4 易混变量补充

- **`MHTERM` vs `MHMODIFY` vs `MHDECOD`**：`MHTERM` 是原文，Req；`MHMODIFY` 是为编码修改后的文本，Perm；`MHDECOD` 是词典 PT，Perm。MH 不强制编码，所以 `MHDECOD` 可以空。
- **`MHCAT`/`MHSCAT` vs `MHBODSYS`**：`MHCAT`/`MHSCAT` 是 CRF 上预先划分的病史类别/系统（如“一般病史-呼吸系统”）；`MHBODSYS` 是词典编码得到的 SOC。两者可以不同，不能互相替代。
- **`MHPRESP` vs `MHOCCUR`**：`MHPRESP = Y` 表示“这个问题是预先列出的”；`MHOCCUR` 表示“到底有没有这个病史”。两者成对使用。
- **`MHOCCUR` vs `MHSTAT`**：有明确“有/没有”时填 `MHOCCUR`（`Y`/`N`）；问题没问/没答时，`MHOCCUR` 空、`MHSTAT = NOT DONE`，原因放 `MHREASND`。
- **`MHENRF` vs `MHENRTPT`/`MHENTPT`**：病史“持续中”如果相对整个研究参考期（如“入组时仍活动”），用 `MHENRF = DURING/AFTER`；如果相对某次访视/某个日期，用 `MHENRTPT` + `MHENTPT`。
- **`MHSTTPT` 在 v3.4 不存在**：v3.4 MH 规范表只有“结束相对”的 `MHENRF`、`MHENRTPT`、`MHENTPT`；Assumptions 提到可按需增加 `MHSTRF` 等额外 Timing 变量。若项目确实要表达“开始相对某时间点”，应按 Events 类规则增加变量并在 define 声明，不要假设 `MHSTTPT` 是标准变量。

---

## 4. 关键派生规则

1. **先判断时间边界**：以知情同意/首次给药为界，之前已存在的疾病进 MH；之后新发生或加重的进 AE。方案另有定义（如筛选期事件归 AE）的按方案，但必须在 spec 中写清。
2. **记录粒度**：一个病史事件一条记录。同一疾病的不同日期侧面（症状开始、确诊、复发）各建一条，用 `MHEVDTYP` 区分，并用 `MHGRPID` 或 `MHSPID` 关联。
3. **`MHTERM` 必填**：直接用 CRF 上的报告术语或预印术语；不要只填编码后的 PT，也不要把多个疾病塞进一条 `MHTERM`。
4. **`MHMODIFY` 按 SOP 使用**：仅当申办方允许为编码而修改原文时填；修改前后要可追溯。不要把编码结果写进 `MHMODIFY`。
5. **编码**：若使用 MedDRA 等词典，`MHDECOD` 填 PT，`MHBODSYS` 填 SOC；词典名称和版本写进 Define-XML。未编码时两者可空。
6. **`MHCAT`/`MHSCAT` 与 `MHBODSYS` 分开**：`MHCAT`/`MHSCAT` 表达 CRF 的病史模块/系统，`MHBODSYS` 表达词典 SOC。即使两者文字相同，也不要互相复制；分类不能只用 `MEDICAL HISTORY` 这种与域代码重复的泛值。
7. **`MHEVDTYP` 的使用**：如果收集日期时明确说明“这是确诊日期/症状开始日期/复发日期”，就填对应值（如 `DIAGNOSIS`、`SYMPTOMS`、`RELAPSE`）；如果只是笼统问“何时开始”，不需要 `MHEVDTYP`，该变量可空。若一个疾病收集了两个不同日期，建两条记录，分别填 `MHEVDTYP`。
8. **预先列出的病史**：CRF 用清单逐项询问时，每个清单项建记录：有该病史填 `MHPRESP = Y`、`MHOCCUR = Y`；没有填 `MHPRESP = Y`、`MHOCCUR = N`；没问/没答填 `MHOCCUR` 空、`MHSTAT = NOT DONE`，原因放 `MHREASND`。
9. **自发报告的病史**：`MHPRESP`/`MHOCCUR` 为空；只有确实存在/发生过的病史才建记录，没有就不建。
10. **日期格式与部分日期**：ISO 8601；只知道年份就写 `2015`，只知道年月写 `2015-06`，不要补成 `2015-06-01`。部分日期不能算研究日。
11. **持续中的病史**：入组时仍活动/持续的慢性病，`MHENDTC` 可空，用 `MHENRF = DURING/AFTER` 表示结束发生在研究参考期内或之后；如果相对某次访视仍持续，用 `MHENRTPT = ONGOING` + `MHENTPT` 指向该访视/日期。
12. **已结束的病史**：有明确结束日期填 `MHENDTC`；若只知道“入组前已结束”，可用 `MHENRF = BEFORE` 表示结束在参考期之前。
13. **研究日**：`MHDY = MHDTC - RFSTDTC`，`RFSTDTC` 当天为 1，前一天为 -1，没有 0；`RFSTDTC` 为空或 `MHDTC` 不完整时不计算。
14. **`EPOCH`/`TAETORD`**：MH 通常在筛选期收集，`EPOCH` 常为 `SCREENING`；若在治疗期补问病史，按实际评估时点填。
15. **既往治疗不进 MH**：既往用药进 CM，既往手术/操作按项目规则进 PR；MH 只记录疾病/症状/诊断本身。
16. **不要把“无病史”写成一条记录**：自发报告场景下没有病史就不建记录；只有预先列出的清单项才用 `MHOCCUR = N` 表示“问过、没有”。

---

## 5. 与其他域的关系

- **与 [[AE_不良事件]]**：最重要的边界。MH 是入组前背景，AE 是入组后新发/加重事件。同一疾病“基线存在、后来加重”时，MH 保留基线记录，AE 记录加重事件；两者可用 [[RELREC_记录关系]] 关联，但不能重复计数。
- **与 [[CM_合并用药]]**：既往和合并用药进 CM；MH 只记录疾病。不要因为“这个病一直吃药”就把药写进 MH。
- **与 [[PR_操作与程序]]**：既往手术如果作为“操作”收集，进 PR；如果作为“病史事件”收集（如“阑尾切除术史”），可进 MH，但同一件事不要两边都当主记录。
- **与 [[SC_受试者特征]]**：吸烟史、饮酒史、教育程度等“特征”可进 SC；如果方案把“吸烟”作为危险因素病史收集，也可进 MH，按项目约定统一。
- **与 [[DM_人口学]]**：`USUBJID` 必须一致；`MHDY` 以 DM 的 `RFSTDTC` 为基准；MH 不提供 DM 的参考日期。
- **与 [[DS_处置]]**：MH 不记录研究状态；入组前已存在的病导致筛选失败时，DS 记录筛败处置，MH 记录病史。
- **与 [[SUPP_补充限定]]（SUPPMH）**：MH 规范表没有的细节（如病史的额外编码层级、家族史细节）放 SUPPMH；关联键为 `RDOMAIN = MH`、`IDVAR = MHSEQ`。
- **与 [[RELREC_记录关系]]**：MH 与 AE（同一疾病基线/加重）、MH 与 CM（因病用药）可用 RELREC 关联。
- **与 [[CO_评论]]**：病史的自由文本补充说明放 CO，不要加非标注释列。

---

## 6. 完整示例记录

下面演示受试者 `ABC-001-001` 的 5 条病史。假设 `RFSTDTC = 2024-03-01`，所有病史均在入组前已存在。

| STUDYID | DOMAIN | USUBJID | MHSEQ | MHTERM | MHDECOD | MHEVDTYP | MHCAT | MHSCAT | MHPRESP | MHOCCUR | MHSTAT | MHREASND | MHBODSYS | MHSTDTC | MHENDTC | MHENRF | MHDY |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| ABC-001 | MH | ABC-001-001 | 1 | HYPERTENSION | Hypertension | DIAGNOSIS | GENERAL MEDICAL HISTORY | CARDIAC |  |  |  |  | Vascular disorders | 2010-05-12 |  | DURING/AFTER | -9 |
| ABC-001 | MH | ABC-001-001 | 2 | ASTHMA | Asthma | DIAGNOSIS | GENERAL MEDICAL HISTORY | RESPIRATORY |  |  |  |  | Respiratory system disorders | 2005-03-20 |  | DURING/AFTER | -9 |
| ABC-001 | MH | ABC-001-001 | 3 | TYPE 2 DIABETES MELLITUS | Type 2 diabetes mellitus | DIAGNOSIS | GENERAL MEDICAL HISTORY | METABOLIC |  |  |  |  | Metabolism and nutrition disorders | 2018-11-02 |  | DURING/AFTER | -9 |
| ABC-001 | MH | ABC-001-001 | 4 | MIGRAINE | Migraine | SYMPTOM ONSET | GENERAL MEDICAL HISTORY | CNS |  |  |  |  | Nervous system disorders | 2020-06 |  | DURING/AFTER | -9 |
| ABC-001 | MH | ABC-001-001 | 5 | CHRONIC KIDNEY DISEASE | Chronic kidney disease | DIAGNOSIS | GENERAL MEDICAL HISTORY | RENAL | Y |  | NOT DONE | SUBJECT UNABLE TO RECALL | Renal and urinary disorders |  |  |  | -9 |

**这个例子在演示什么**：

- 行 1–3：高血压、哮喘、2 型糖尿病都是入组前确诊的慢性病，`MHEVDTYP = DIAGNOSIS` 说明 `MHSTDTC` 是确诊日期；`MHENDTC` 空、`MHENRF = DURING/AFTER` 表示入组时仍持续。
- 行 4：偏头痛只有年月精度（`2020-06`），没有补成 `2020-06-01`；`MHEVDTYP = SYMPTOM ONSET` 说明这是症状开始日期，而不是确诊日期。
- 行 5：慢性肾病是预先列出的病史问题（`MHPRESP = Y`），但受试者想不起来，`MHOCCUR` 空、`MHSTAT = NOT DONE`、`MHREASND = SUBJECT UNABLE TO RECALL`。这比随便填 `N` 更准确。
- 所有记录的 `MHDY = -9`，因为病史在筛选访视（2024-02-20）收集，距 `RFSTDTC = 2024-03-01` 为 9 天前。注意研究日没有 0。
- 如果入组后偏头痛加重并被判定为 AE，则 AE 中新发一条偏头痛事件，MH 保留基线记录；两者可用 RELREC 关联。

---

## 7. 常见错误与 Pinnacle 21 常报问题

1. **把入组后 AE 放进 MH**：为了“保持基线干净”把治疗后事件写进 MH，导致 AE 漏报。MH 只放入组前背景。
2. **把 MH 当“所有病史+用药+手术”大杂烩**：既往用药应在 CM，操作应在 PR；MH 只放疾病/症状/诊断。
3. **`MHTERM` 为空**：Topic 缺失；P21 常见提示大意是“Req 变量缺失”。
4. **`MHTERM` 一条塞多个疾病**：如 `HYPERTENSION, DIABETES, ASTHMA`。应每个疾病一条记录。
5. **`MHCAT` 只填 `MEDICAL HISTORY`**：与域代码重复，没有提供分类信息；应使用更有意义的类别（如 `CARDIAC MEDICAL HISTORY`、`ALLERGY MEDICAL HISTORY`）。
6. **`MHCAT` 与 `MHBODSYS` 混用**：把词典 SOC 直接填进 `MHCAT`，或把 CRF 系统名当 `MHBODSYS`。两者来源不同，不能互相替代。
7. **`MHEVDTYP` 该填不填/不该填乱填**：收集的是确诊日期却空着；或只是笼统问“何时开始”却硬填 `DIAGNOSIS`。
8. **同一疾病两个日期没有拆记录**：症状开始和确诊日期都有，却只保留一个，另一个塞进注释或丢掉。
9. **`MHPRESP = Y` 但 `MHOCCUR` 空且 `MHSTAT` 也空**：无法判断“没有”还是“没问”。
10. **`MHSTAT = NOT DONE` 却有 `MHOCCUR = Y/N`**：逻辑冲突。
11. **日期被补全**：只知道 `2020` 或 `2020-06`，却填 `2020-06-01`；研究日也随之算错。
12. **`MHENDTC` 早于 `MHSTDTC`**：日期顺序错误；P21 常见提示大意是“结束日期早于开始日期”。
13. **持续中的病史被强行填结束日**：为了“有结束日期”填了数据截止日，导致 `MHENRF` 与日期矛盾。
14. **`MHDY` 出现 0 或算错**：`MHDTC = RFSTDTC` 应为 1；P21 常见提示大意是“--DY 与日期不一致”。
15. **把“无病史”写成一条记录**：自发报告场景下没有病史就不建记录；只有预先列出的清单项才用 `MHOCCUR = N`。
16. **使用不存在的 `MHSTTPT`/`MHSTRTPT`**：v3.4 MH 表没有开始相对时间点变量；如确需，按 Events 类增加并声明，不要假设它是标准变量。
17. **`MHSEQ` 重复或缺失**：Key 不唯一；P21 常见提示大意是“记录不唯一”。
18. **SUPPMH 关联键错**：`RDOMAIN = MH` 但 `IDVAR`/`IDVARVAL` 不是 `MHSEQ`，无法挂回父记录。

---

## 8. v3.4 与 v3.3 差异（对照）

**v3.4 基线**：MH 在 SDTMIG v3.4（对应 SDTM v2.0）中仍是“每个受试者的每个病史事件一行”，结构为“One record per medical history event per subject”，Key 为 `STUDYID, USUBJID, MHDECOD`，共 **27 个变量**；`MHTERM` 为 Topic，`MHEVDTYP` 用于日期侧面，`MHPRESP`/`MHOCCUR`/`MHSTAT` 逻辑不变。

v3.4 与本域 v3.3 的变量集/结构一致；差异仅在 CT 版本与 define 的版本声明（SDTMIG 3.4 / SDTM 2.0）。

**从 3.3 升级到 3.4 的动作**：无需改变量结构，复核 `(MHEDTTYP)`（C124301）、`(NY)`、`(ND)`、`(STENRF)` 等 codelist 的 Submission Value，define 声明 SDTMIG 3.4 / SDTM 2.0。全项目级差异见 [[10_版本差异_v3.3与v3.4]]。

---

## 相关笔记

- [[00_SDTM教程总索引]]
- [[03_域的分类与数据集结构]]
- [[04_变量角色与Core属性]]
- [[05_变量命名与派生规则]]
- [[06_日期时间与ISO8601]]
- [[07_受控术语与编码]]
- [[AE_不良事件]]
- [[CM_合并用药]]
- [[PR_操作与程序]]
- [[SC_受试者特征]]
- [[DS_处置]]
- [[SUPP_补充限定]]
- [[RELREC_记录关系]]
- [[09_DefineXML与Pinnacle21]]
- [[10_版本差异_v3.3与v3.4]]
