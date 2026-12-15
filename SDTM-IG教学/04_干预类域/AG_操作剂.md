---
title: AG 操作剂（Procedure Agents）
tags:
  - SDTM
  - SDTMIG34
  - 干预类
  - AG
category: 干预类域
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
related:
  - "[[00_SDTM教程总索引]]"
  - "[[DM_人口学]]"
  - "[[PR_操作与程序]]"
  - "[[CM_合并用药]]"
  - "[[EX_暴露]]"
  - "[[SUPP_补充限定]]"
  - "[[RELREC_记录关系]]"
created: 2026-12-06
---

# AG 操作剂（Procedure Agents）

> 一句话：AG 记录**为了完成某项操作/检查而给受试者的制剂**——造影剂、麻醉剂、支气管扩张剂、过敏原、示踪剂等；它们不是用来治病的，而是“检查的一部分”。
>
> 读者定位：零基础。读完能看懂 AG 的 spec、知道它为什么不能进 CM/EX、能处理“一次操作给多剂”“预指定操作剂”“检查前 4 小时是否用过药”这些场景，能理解 AG 与 PR、RE 的三角关系。
> 版本：SDTMIG v3.4（对应 SDTM v2.0）。

分类：干预类域 ｜ 总索引：[[00_SDTM教程总索引]] ｜ 相关：[[PR_操作与程序]]、[[CM_合并用药]]、[[EX_暴露]]、[[RELREC_记录关系]]

---

## 1. 用途与适用场景

AG（Procedure Agents）属于 **Interventions（干预类）** 域，专门填补一个“三不管”地带：**某些物质是在检查/操作中给受试者的，但它们既不是方案试验药，也不是治疗用药。** IG 原文把这个逻辑讲得很清楚：

- 放 [[CM_合并用药]] 不合适——尤其是那些**永远不会作为药物**给受试者的物质（如过敏原、放射示踪剂）。
- 放 [[EX_暴露]] 也不合适——虽然某项检查可能是研究计划的一部分，但这些数据的使用/分析方式与“研究治疗”完全不同。
- 放 [[PR_操作与程序]] 也不够——PR 一次操作只能记一条，而一次检查可能给**多剂**操作剂（如递增剂量的过敏原）。

所以 CDISC 新建了 AG：**一次操作可以对应多条 AG 记录**，且把“给制剂”与“做操作”分开。

**典型场景：**

- **支气管激发试验（BAC）**：给递增剂量的过敏原（如草花粉提取物）。
- **支气管扩张可逆性试验**：给短效支气管扩张剂（如沙丁胺醇），再看肺功能变化。
- **影像检查**：给造影剂（CT/MRI 对比剂）、放射性示踪剂（PET tracer）。
- **内镜/手术**：给镇静剂、麻醉剂。
- **皮肤试验**：给过敏原点刺。
- **葡萄糖耐量试验**：给葡萄糖（IG 在 ML 的假设中明确：糖耐量试验给的葡萄糖归 AG）。

**什么时候不用 AG：**

- 为**治疗目的**给的药（包括检查前 4 小时受试者自己用的短效支气管扩张剂）→ [[CM_合并用药]]。
- 方案规定试验治疗 → [[EX_暴露]]。
- 操作本身 → [[PR_操作与程序]]。
- 检查得到的**结果**（肺功能值、影像所见）→ Findings 域（RE、EG 等）。
- 餐食/营养品 → [[ML_餐食]]；烟酒咖啡 → [[SU_物质使用]]。

### 1.1 四个典型场景

**场景一：支气管激发试验（BAC）。** 为测定气道反应性，依次给生理盐水和递增剂量的过敏原。一次操作、多剂给药，每剂一条 AG，`AGDOSE` 递增，`AGDOSU` 可能是 `SQ-u/mL`。这是 AG 相对 PR 的最大优势：**PR 一条操作，AG 可多条给药**。

**场景二：支气管扩张可逆性试验。** 先测肺功能（RE），再给沙丁胺醇 2 puff（AG），20 分钟后再测肺功能（RE）。AG 给的是“检查的一部分”，不是治疗；而检查前 4 小时受试者自己用的短效支气管扩张剂是“治疗目的”，进 CM。同一个成分，两个域，靠“目的”区分。

**场景三：影像检查。** CT 给碘造影剂、MRI 给钆造影剂、PET 给放射性示踪剂。这些物质永远不会作为“治疗药”给受试者，放 CM 显然不合适，放 EX 也不对，正是 AG 的用武之地。

**场景四：内镜/手术镇静。** 检查或手术中给的镇静剂、麻醉剂，属于“操作的一部分”，记 AG；操作本身记 PR；术后为镇痛给的药则记 CM。

四个场景的共同逻辑：**AG 回答“为了做成这次检查/操作，给受试者用了什么”**。判断时先问“这次给药是为了检查还是为了治病”，答案决定进 AG 还是 CM。

> **零基础提示：AG 和 CM 最容易混，怎么分？**
> 看**这次给药的目的**：**为了完成检查/操作** → AG；**为了治病/缓解症状** → CM。
> IG 的经典例子：做可逆性试验前，问受试者“过去 4 小时有没有用过短效支气管扩张剂”——这次用药是**治疗目的**，记 CM；而**检查中**给的沙丁胺醇是**操作的一部分**，记 AG。同一成分，两个域，区别只在“目的”。

---

## 2. 数据集结构

| 项目 | 内容 |
|---|---|
| 所属类别 | Interventions（干预类域） |
| 标准版本 | SDTMIG v3.4（对应 SDTM v2.0） |
| 数据集文件 | `ag.xpt` |
| 数据集 Label | Procedure Agents |
| 结构（one record per …） | **One record per recorded intervention occurrence per subject**（每个受试者、每次记录的操作剂给药一行）；IG 假设里也表述为“one record per agent intervention episode, or pre-specified agent assessment per subject” |
| Key 变量 | `STUDYID, USUBJID, AGTRT, AGSTDTC` |
| 是否有 `--SEQ` | **有**，即 `AGSEQ`，Req |
| 典型记录量级 | 每次操作数条（如过敏原递增 4 剂 → 4 条）；一般不多 |
| 排序 | 按 `USUBJID, AGSEQ` |
| 变量前缀 | `AG` |
| 特别之处 | `VISITNUM` 在本域是 **Exp**（不是 Perm），这是 Interventions 域里少见的 |

**“一次操作多剂”怎么表达**：IG 的 BAC 示例中，一次筛查试验依次给了生理盐水 + 3 个递增剂量的草过敏原，共 **4 条 AG**，`AGSEQ` 分别 1~4，`AGTRT` 分别为 `SALINE`、`GRASS`、`GRASS`、`GRASS`，`AGDOSE` 递增。这正是 AG 相对 PR 的优势：**PR 一条操作，AG 多条给药**。

**什么进什么不进（一句话判断）**：

- 进：为完成检查/操作而给的造影剂、麻醉剂、支气管扩张剂、过敏原、示踪剂、葡萄糖等。
- 不进：治疗用药（→CM）、试验药（→EX）、操作本身（→PR）、检查结果（→Findings）。

---

## 3. 变量逐个说明

按源表顺序列出**全部 41 个变量**，`Perm` 一个不省。本域 v3.4 无新增变量；角色调整见第 8 节。

### 3.1 标识类（Identifier）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| STUDYID | Study Identifier | Char | Identifier | Req | 研究编号 | 全研究统一 |
| DOMAIN | Domain Abbreviation | Char | Identifier | Req | 固定值 `AG` | 本域缩写 |
| USUBJID | Unique Subject Identifier | Char | Identifier | Req | 全研究唯一 | 与 DM 一致 |
| AGSEQ | Sequence Number | Num | Identifier | Req | 任意有效数字 | 受试者内唯一序号 |
| AGGRPID | Group ID | Char | Identifier | Perm | 自由文本 | 把一组相关记录绑在一起 |
| AGSPID | Sponsor-Defined Identifier | Char | Identifier | Perm | 自由文本 | 申办方自定义引用号，如 CRF 行号 |
| AGLNKID | Link ID | Char | Identifier | Perm | 自由文本 | 跨域一对一关联键 |
| AGLNKGRP | Link Group ID | Char | Identifier | Perm | 自由文本 | 跨域多对一关联键 |

### 3.2 主题与名称类（Topic / Synonym Qualifier）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| AGTRT | Reported Agent Name | Char | Topic | Req | 自由文本 | **CRF 原样的制剂名**，如 `ALBUTEROL`、`SALINE`、`GRASS` |
| AGMODIFY | Modified Reported Name | Char | Synonym Qualifier | Perm | 自由文本 | 为编码而改写后的名称 |
| AGDECOD | Standardized Agent Name | Char | Synonym Qualifier | Perm | 词典/`*` | 词典标准名；无对应值时留空 |

### 3.3 分类与预指定类（Grouping / Variable / Record Qualifier）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| AGCAT | Category for Agent | Char | Grouping Qualifier | Perm | 自由文本/`*`，如 `CHALLENGE AGENT`、`PET TRACER` | 制剂大类 |
| AGSCAT | Subcategory for Agent | Char | Grouping Qualifier | Perm | 自由文本/`*` | 大类下的细分 |
| AGPRESP | AG Pre-Specified | Char | Variable Qualifier | Perm | `(NY)`：`Y` 或空 | 该制剂是否预指定 |
| AGOCCUR | AG Occurrence | Char | Record Qualifier | Perm | `(NY)`：`Y`/`N` | 预指定制剂**是否使用** |
| AGSTAT | Completion Status | Char | Record Qualifier | Perm | `(ND)`：`NOT DONE` 或空 | 预指定问题**没回答** |
| AGREASND | Reason Procedure Agent Not Collected | Char | Record Qualifier | Perm | 自由文本 | 与 `AGSTAT=NOT DONE` 配套 |
| AGCLAS | Agent Class | Char | Variable Qualifier | Perm | 自由文本/`*` | 编码得到的制剂类别；多类别按 IG 4.2.8.3 或留空 |
| AGCLASCD | Agent Class Code | Char | Variable Qualifier | Perm | 编码 | `AGCLAS` 对应代码 |

### 3.4 剂量类（Record / Variable Qualifier）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| AGDOSE | Dose per Administration | Num | Record Qualifier | Perm | 数值 | 每次给药量 |
| AGDOSTXT | Dose Description | Char | Record Qualifier | Perm | 自由文本，如 `200-400`、`15-20` | 非数值/范围剂量 |
| AGDOSU | Dose Units | Char | Variable Qualifier | Perm | `(UNIT)`，如 `mg`、`PUFF`、`SQ-u/mL` | 剂量单位 |
| AGDOSFRM | Dose Form | Char | Variable Qualifier | Perm | `(FRM)`，如 `AEROSOL`、`INJECTION` | 剂型 |
| AGDOSFRQ | Dosing Frequency per Interval | Char | Record Qualifier | Perm | `(FREQ)`，如 `ONCE` | 给药频次 |
| AGROUTE | Route of Administration | Char | Record Qualifier | Perm | `(ROUTE)`，如 `RESPIRATORY (INHALATION)`、`INTRAVENOUS` | 给药途径 |

### 3.5 时间类（Timing）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| VISITNUM | Visit Number | Num | Timing | Exp | 访视编号 | 操作剂给药所在访视编号 |
| VISIT | Visit Name | Char | Timing | Perm | 访视名 | 访视名称 |
| VISITDY | Planned Study Day of Visit | Num | Timing | Perm | 整数 | 计划访视日，以 `RFSTDTC` 为基准 |
| TAETORD | Planned Order of Element within Arm | Num | Timing | Perm | 整数 | 给药开始所在元素的计划顺序 |
| EPOCH | Epoch | Char | Timing | Perm | `(EPOCH)` | 给药所处试验阶段 |
| AGSTDTC | Start Date/Time of Agent | Char | Timing | Perm | ISO 8601 | 给药开始日期时间 |
| AGENDTC | End Date/Time of Agent | Char | Timing | Perm | ISO 8601 | 给药结束日期时间 |
| AGSTDY | Study Day of Start of Agent | Num | Timing | Perm | 整数，无 0 | 相对 `RFSTDTC` |
| AGENDY | Study Day of End of Agent | Num | Timing | Perm | 整数，无 0 | 相对 `RFSTDTC` |
| AGDUR | Duration of Agent | Char | Timing | Perm | ISO 8601 duration | CRF 直接收集的持续时间 |
| AGSTRF | Start Relative to Reference Period | Char | Timing | Perm | `(STENRF)` | 开始相对研究参考期的前后 |
| AGENRF | End Relative to Reference Period | Char | Timing | Perm | `(STENRF)` | 结束相对研究参考期的前后 |
| AGSTRTPT | Start Relative to Reference Time Point | Char | Timing | Perm | `(STENRF)` | 开始相对参照时点（由 `AGSTTPT` 定义）的前后 |
| AGSTTPT | Start Reference Time Point | Char | Timing | Perm | ISO 8601 或文字 | 上述参照时点 |
| AGENRTPT | End Relative to Reference Time Point | Char | Timing | Perm | `(STENRF)` | 结束相对参照时点（由 `AGENTPT` 定义）的前后 |
| AGENTPT | End Reference Time Point | Char | Timing | Perm | ISO 8601 或文字 | 上述参照时点 |

### 3.6 补充：最易混的几组

- **`AGTRT` vs `AGDECOD`**：CRF 原样 vs 词典标准名。
- **`AGDOSE` vs `AGDOSTXT`**：数值 vs 文本/范围（本域源表未标互斥，但项目实践仍应二选一，避免同格混用）。
- **`AGDOSU` vs `AGDOSFRM`**：单位（`PUFF`、`mg`）vs 剂型（`AEROSOL`、`INJECTION`）。
- **`VISITNUM` 是 Exp**：本域 `VISITNUM` 是 Exp（其他 Interventions 域多为 Perm），意味着“如果这个域用访视表达时间，`VISITNUM` 必须有列”。`VISIT`/`VISITDY` 仍是 Perm。
- **`AGSTDTC`/`AGENDTC` 都是 Perm**：与 EX/PR 的 `--STDTC` 为 Exp 不同，AG 的起止日期在本域源表里都是 Perm。但项目一般仍会填，尤其用于定位给药时点。
- **`--INDC`、`--DOSTOT`、`--DOSRGM` 一般不用**：IG 明确，AG 的给药是“检查的一部分”而非治疗，`--INDC`（适应症）通常不适用；`--DOSTOT`/`--DOSRGM` 因操作剂多为单次给药也通常不用。

---

## 4. 关键派生规则

1. **记录何时创建**：凡为完成操作/检查而给受试者制剂，就建一条 AG。一次操作给多剂，**每剂一条**（如 BAC 的 4 剂 → 4 条）。
2. **`AGTRT` 只写制剂名**：`ALBUTEROL 2 PUFF` 是错误值，应拆成 `AGTRT = ALBUTEROL`、`AGDOSE = 2`、`AGDOSU = PUFF`、`AGDOSFRM = AEROSOL`。
3. **治疗 vs 操作的目的判断**：同一成分，治疗目的 → CM；操作目的 → AG。IG 的“检查前 4 小时支气管扩张剂”例子就是分水岭：**检查前自己用的** → CM（治疗），**检查中给的** → AG。
4. **与 PR 的关联**：AG 记录“给了什么”，PR 记录“做了什么操作”。若都收集，用 `AGSPID`/`PRSPID` 或 `AGLNKID`/`PRLNKID` 在 RELREC 中关联（IG 示例用 `RV1` 把 AG、RE、CM 绑到同一次可逆性试验）。
5. **预指定清单**：`AGPRESP = Y` 表示预指定；`AGOCCUR = Y/N` 表示用/没用。非预指定制剂的 `AGOCCUR` 为空。问题没答时 `AGSTAT = NOT DONE` + `AGREASND`。
6. **盲态处理**：AG 一般不含盲底，但若涉及研究治疗相关信息，仍需按盲态规则处理。
7. **单位取 CT**：`AGDOSU` 用 `(UNIT)`（如 `PUFF`、`SQ-u/mL`），`AGROUTE` 用 `(ROUTE)`（如 `RESPIRATORY (INHALATION)`）。
8. **日期与部分日期**：`AGSTDTC`/`AGENDTC` 用 ISO 8601；部分日期不补全。
9. **研究日**：`AGSTDY`/`AGENDY` 按 `AGSTDTC`/`AGENDTC - RFSTDTC` 计算，无 0；日期不完整不计算。
10. **`AGDUR` 只在 CRF 直接收集时填**：能用起止日期算的不填。
11. **不要滥用 `--INDC`**：AG 是检查的一部分，通常没有“治疗适应症”；若确需说明原因，按项目约定处理，不要硬套 CM 的逻辑。
12. **非标信息进 SUPP**：IG 未定义的限定放 SUPPAG，不要自造变量。

### 4.1 AG、PR、Findings 的“三角关系”怎么建

一次检查往往牵涉三个域：PR（做了什么检查）、AG（检查中给了什么制剂）、Findings（检查得到什么结果）。三者应通过同一个“检查标识”串起来。IG 的可逆性试验示例用 `RV1`：CM 的 `CMSPID = RV1`、AG 的 `AGSPID = RV1`、RE 的 `REGRPID = RV1`，再在 RELREC 里把三者关联。这样审阅者能还原完整时间线：“检查前是否用过药（CM）→ 检查中给了什么（AG）→ 检查结果如何（RE）”。

如果没有这个键，三个域的数据就是三盘散沙，无法回答“给药后肺功能有没有改善”。建键的原则是：**同一个操作实例，用一个受试者内唯一的字符串标识**，并在各域用对应的 `--SPID`/`--LNKID`/`--GRPID` 引用。键值不必是全局唯一的，只要在受试者内唯一即可；跨受试者同值不表示有关。

---

## 5. 与其他域的关系

- **与 [[PR_操作与程序]]**：**最紧密的一对**。PR 记操作本身，AG 记操作/检查中给的制剂。二者用 `--LNKID`/`--LNKGRP` 或 RELREC 关联。
- **与 [[CM_合并用药]]**：**核心边界**。治疗目的 → CM；操作目的 → AG。检查前受试者自己用的药 → CM；检查中给的 → AG。
- **与 [[EX_暴露]]**：AG 不是试验治疗；试验药 → EX。
- **与 [[DM_人口学]]**：`USUBJID` 一致；`AGSTDY`/`AGENDY` 以 `DM.RFSTDTC` 为基准；`VISITNUM`/`VISIT` 与 SV 的访视定义一致。
- **与 Findings 域**：AG 给药后的检查结果进 RE（呼吸）、EG（心电）、MI（显微）等；AG 与这些结果用 `--LNKID`/RELREC 关联（IG 示例：AG 给的沙丁胺醇 ↔ RE 的 FEV1 结果）。
- **与 [[ML_餐食]]**：IG 明确，**糖耐量试验给的葡萄糖归 AG**，不归 ML。
- **与 [[SU_物质使用]]**：SU 是习惯性摄入；AG 是操作中给的制剂。
- **与 [[SUPP_补充限定]]（SUPPAG）**：非标信息放 SUPPAG。

需要强调：AG 不因为“用了药”就归入 CM。判断标准始终是**这次给药的目的**；目的说不清时，回看方案与 CRF 的提问方式，通常能判断是“检查流程的一部分”还是“治疗”。

---

## 6. 完整示例记录

下面演示受试者 `ABC-001-001` 的 6 条 AG：支气管激发试验的递增过敏原（4 条）、可逆性试验的沙丁胺醇、以及影像检查的造影剂。

| STUDYID | DOMAIN | USUBJID | AGSEQ | AGSPID | AGTRT | AGCAT | AGPRESP | AGOCCUR | AGDOSE | AGDOSU | AGDOSFRM | AGDOSFRQ | AGROUTE | VISITNUM | VISIT | AGSTDTC | AGENDTC |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| ABC-001 | AG | ABC-001-001 | 1 | BAC1 | SALINE | CHALLENGE AGENT | Y | Y | 0 | SQ-u/mL | AEROSOL | ONCE | RESPIRATORY (INHALATION) | 3 | VISIT 3 | 2024-03-15T10:56 | 2024-03-15T10:56 |
| ABC-001 | AG | ABC-001-001 | 2 | BAC1 | GRASS | CHALLENGE AGENT | Y | Y | 250 | SQ-u/mL | AEROSOL | ONCE | RESPIRATORY (INHALATION) | 3 | VISIT 3 | 2024-03-15T11:19 | 2024-03-15T11:19 |
| ABC-001 | AG | ABC-001-001 | 3 | BAC1 | GRASS | CHALLENGE AGENT | Y | Y | 1000 | SQ-u/mL | AEROSOL | ONCE | RESPIRATORY (INHALATION) | 3 | VISIT 3 | 2024-03-15T11:43 | 2024-03-15T11:43 |
| ABC-001 | AG | ABC-001-001 | 4 | BAC1 | GRASS | CHALLENGE AGENT | Y | Y | 2000 | SQ-u/mL | AEROSOL | ONCE | RESPIRATORY (INHALATION) | 3 | VISIT 3 | 2024-03-15T12:06 | 2024-03-15T12:06 |
| ABC-001 | AG | ABC-001-001 | 5 | RV1 | ALBUTEROL | BRONCHODILATOR | Y | Y | 2 | PUFF | AEROSOL | ONCE | RESPIRATORY (INHALATION) | 4 | VISIT 4 | 2024-03-22T10:05 | 2024-03-22T10:05 |
| ABC-001 | AG | ABC-001-001 | 6 | CT1 | IODIXANOL | CONTRAST AGENT | Y | Y | 100 | mL | INJECTION | ONCE | INTRAVENOUS | 5 | VISIT 5 | 2024-04-01T09:30 | 2024-04-01T09:35 |

**这个例子在演示什么：**

- 行 1-4：一次支气管激发试验（BAC）给了 4 剂（生理盐水 + 3 个递增剂量草过敏原），每剂一条 AG，`AGSPID = BAC1` 把它们绑到同一次操作；`AGDOSE` 递增，`AGDOSU = SQ-u/mL`。
- 行 5：可逆性试验（`AGSPID = RV1`）给沙丁胺醇 2 puff；对应的肺功能结果在 RE 域，用 `RV1` 关联；检查前 4 小时受试者自己是否用过短效支气管扩张剂则记在 CM。
- 行 6：CT 造影剂碘克沙醇 100 mL 静脉注射；对应的影像所见进相应 Findings 域。

配套 RELREC（AG、RE、CM 绑到同一次可逆性试验）：

| RDOMAIN | USUBJID | IDVAR | IDVARVAL | RELTYPE | RELID |
|---|---|---|---|---|---|
| AG | ABC-001-001 | AGSPID | RV1 | | 1 |
| RE | ABC-001-001 | REGRPID | RV1 | | 1 |
| CM | ABC-001-001 | CMSPID | RV1 | | 1 |

---

## 7. 常见错误与 Pinnacle 21 常报问题

AG 的错误几乎都围绕“**目的判断**”和“**关联缺失**”。目的判断错，就会把操作剂写成 CM，或把治疗用药写成 AG；关联缺失，则 AG 给了制剂、RE 出了结果，却无法证明它们属于同一次检查。前者靠理解 IG 对 AG 的定位，后者靠用好 `--SPID`/`--LNKID` 并在 RELREC 中登记。

1. **把治疗用药写进 AG**：受试者自己为缓解症状用的支气管扩张剂应进 CM；AG 只放“检查/操作中给的”。
2. **把操作剂写进 CM**：造影剂、麻醉剂应进 AG；否则会被质疑“为什么把检查用药当治疗用药”。
3. **`AGTRT` 为空**：`AGTRT` 是 Req，P21 常见提示大意是“Required variable AGTRT is missing”。
4. **`AGTRT` 里塞了剂量/剂型**：如 `ALBUTEROL 2 PUFF`，应拆到 `AGDOSE`/`AGDOSU`/`AGDOSFRM`。
5. **一次操作多剂却只记一条**：如 BAC 的 4 剂压成 1 条，丢失递增剂量信息。
6. **`AGDOSU` 用了非 CT 值**：`PUFF`、`SQ-u/mL` 应取 `(UNIT)` 标准值。
7. **`AGROUTE` 用了非 CT 值**：如把 `INHALATION` 写成 `RESPIRATORY (INHALATION)` 之外的随意写法。
8. **`AGSTAT = NOT DONE` 却没 `AGREASND`**：原因缺失。
9. **非预指定制剂填了 `AGOCCUR`**：应为空。
10. **日期非 ISO 8601 或强行补全**：`2024/03/15`、`15-MAR-2024`。
11. **`AGENDTC` 早于 `AGSTDTC`**：逻辑错误。
12. **`AGSTDY`/`AGENDY` 出现 0 或算错**：给药当天应为 1。
13. **`AGSEQ` 重复**：同一受试者内不唯一。
14. **`VISITNUM` 缺失**：本域 `VISITNUM` 是 Exp，若用访视表达时间，必须有列且有值。
15. **与 PR/RE 无关联**：AG 给了制剂、RE 出了结果，却没有任何键把它们绑到同一次检查，审阅者无法还原时间线。

---

## 8. v3.4 与 v3.3 差异（对照）

**v3.4 基线**：AG 在 SDTMIG v3.4（对应 SDTM v2.0）中仍属 Interventions 域，结构为 one record per recorded intervention occurrence per subject，共 41 个变量；Key 为 `STUDYID, USUBJID, AGTRT, AGSTDTC`。

| 变化 | v3.3 | v3.4 | 影响 |
|---|---|---|---|
| 变量集 | 41 | 41 | 无增删 |
| 角色 | `AGDOSFRQ` 为 Variable Qualifier | `AGDOSFRQ` 为 Record Qualifier | 角色分类修正，变量含义不变 |
| ROUTE 角色 | 元数据曾标为 Variable Qualifier | 按 v3.4 勘误为 Record Qualifier | 以 Record Qualifier 提交 |
| 结构/CT | 同一结构 | 结构、Key 不变；CT 版本随 IG 升级 | 需按 3.4 CT 与 define 声明 |

**从 3.3 升级到 3.4 的动作**：define 声明 `SDTMIGVER = 3.4`、`SDTMVER = 2.0`；将 `AGDOSFRQ`、`AGROUTE` 的 Role 改为 Record Qualifier；复核 `(UNIT)`/`(ROUTE)`/`(FREQ)` 的 CT 版本；结构与 Key 无需重构。“操作目的进 AG、治疗目的进 CM”的边界不变。

---

## 相关笔记

- [[00_SDTM教程总索引]]
- [[03_域的分类与数据集结构]]
- [[04_变量角色与Core属性]]
- [[05_变量命名与派生规则]]
- [[06_日期时间与ISO8601]]
- [[07_受控术语与编码]]
- [[DM_人口学]]
- [[PR_操作与程序]]
- [[CM_合并用药]]
- [[EX_暴露]]
- [[RE_呼吸系统发现]]
- [[SUPP_补充限定]]
- [[RELREC_记录关系]]
- [[09_DefineXML与Pinnacle21]]
- [[10_版本差异_v3.3与v3.4]]
