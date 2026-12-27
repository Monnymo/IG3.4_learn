---
title: AG 操作剂（Procedure Agents）
tags:
  - SDTM
  - SDTMIG34
  - 干预类
  - AG
  - Spec参考
category: 干预类域
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
related:
  - "[[00_SDTM教程总索引]]"
  - "[[DM_人口学]]"
  - "[[PR_操作与程序]]"
  - "[[CM_合并用药]]"
  - "[[EX_暴露]]"
  - "[[RE_呼吸系统发现]]"
  - "[[DI_器械标识]]"
  - "[[SUPP_补充限定]]"
  - "[[RELREC_记录关系]]"
created: 2026-12-06
updated: 2026-12-20
---

# AG 操作剂（Procedure Agents）

> [!summary] 定位：写 AG Spec 的单点参考手册（无需再翻 IG 3.4）
> - AG 专门记录**为了完成某项操作/检查而给受试者施用的制剂**（如激发剂、造影剂、麻醉剂、短效支气管扩张剂、放射性示踪剂、糖耐量试验葡萄糖），区别于“治病用药（CM）”与“试验治疗（EX）”。
> - 本文档完整收录 **SDTMIG v3.4 Section 6.1.1（PDF 第 92–97 页）** 及联动章节（`DM` Assumption 10c / Section 4.2.8.3 / 4.4.7 / 4.5.6 / Appendix E 6.1）的全部元数据、**41 个标准变量逐字规范**、**核心 CT 摘要**、**5 条官方 Assumptions**、**2 个官方完整跨表案例（BAC 递增过敏原 + 可逆性试验 5 域联表）**、**Spec/SAS 派生实战与 P21/cSDRG 对照**。
> - **v3.4 核心关注**：① 激发剂（Challenge Agent）通过 `AG` 直接派生 **`DM.RFCSTDTC`/`DM.RFCENDTC`**；② **`AGDOSFRQ` 的 Role 由 `Variable Qualifier` 正式变更为 `Record Qualifier`**（`AGDOSRGM` 同理，但本域一般不用）。
> - 大体积给药途径/频次/剂型码表见配套 [[CT_干预类_给药途径频次剂型]]。
> - Excel 可直接复制粘贴的 Spec 模板：[AG_Variables_IG34.csv](../11_Spec模板库/AG_Variables_IG34.csv)（UTF-8 with BOM，41 标准变量 + 4 常用可借用通用变量）。

分类：干预类域 ｜ 总索引：[[00_SDTM教程总索引]] ｜ 相关：[[DM_人口学]]、[[PR_操作与程序]]、[[CM_合并用药]]、[[EX_暴露]]、[[RE_呼吸系统发现]]、[[DI_器械标识]]、[[RELREC_记录关系]]

---

## 1. AG 定位与边界（放什么 / 不放什么）

AG（Procedure Agents）填补了 CDISC 标准中一个长期“三不管”的地带：**操作/检查过程中给受试者施用的物质**——它们既不是治疗目的的药物，也不是方案研究的试验药，又常涉及单次操作多剂给药（[[PR_操作与程序]] 不便拆分）。

| ✅ 放 AG（为了完成检查/操作而给） | ❌ 不放 AG（应放哪里） |
|---|---|
| 支气管激发试验（BAC）的生理盐水、递增过敏原 | **治疗/缓解症状**用的药物（含检查前 4 小时受试者自用短效支扩剂）→ [[CM_合并用药]] |
| 支气管扩张可逆性试验中**检查时**给的短效支扩剂（如沙丁胺醇） | 方案规定的**试验治疗/对照药/安慰剂** → [[EX_暴露]] / [[EC_按收集方式记录的暴露]] |
| CT/MRI 碘或钆造影剂、PET 放射性示踪剂 | **操作/检查本身**（如内镜、手术、活检过程）→ [[PR_操作与程序]] |
| 内镜/手术中作为操作一部分给的镇静剂、麻醉剂 | 检查产生的**测量结果**（FEV1、影像所见、ECG 等）→ [[RE_呼吸系统发现]] / [[EG_心电图检查]] / [[MI_显微镜发现]] 等 |
| 皮肤过敏原点刺液、激发试验（Challenge Trial）**激发剂** | 普通餐食、营养补充剂 → [[ML_餐食]] |
| **葡萄糖耐量试验（GTT）**给的葡萄糖（IG ML 假设明确） | 烟、酒、咖啡因等习惯性物质使用 → [[SU_物质使用]] |
| | 器械本身（如肺功能仪）→ [[DI_器械标识]] |

> [!important] 四域黄金判断口诀：AG vs PR vs CM vs EX
> - 问**“为了做什么而给？”**：
>   - 为了**验证/研究它的疗效与安全性**（方案试验药）→ **[[EX_暴露]]**
>   - 为了**治病/缓解症状/预防疾病**（非试验药）→ **[[CM_合并用药]]**
>   - 为了**完成某项检查/操作或诱发试验状态（激发剂）** → **AG**
> - 问**“记的是‘动作’还是‘物质’？”**：
>   - 操作本身（做了支气管镜/CT/可逆性测试）→ **[[PR_操作与程序]]**
>   - 操作中给了什么物质、几剂、什么浓度 → **AG**（一次操作可对应多条 AG）

### 1.1 典型实战场景速览

1. **人体激发试验（Challenge Trial，v3.4 重点）**：如哮喘过敏原激发、流感/病毒激发试验，方案规定施用激发剂（`AGCAT = "CHALLENGE AGENT"`）诱发待治疗/预防的疾病状态。这些记录是 **v3.4 新增 `DM.RFCSTDTC` / `DM.RFCENDTC` 的唯一权威来源**。
2. **支气管激发试验（BAC）**：一次筛查依次给生理盐水 + 3 个递增剂量草花粉过敏原 → 4 条 AG 记录（`AGDOSE` 递增，`AGDOSU = "SQ-u/mL"`）。
3. **支气管扩张可逆性试验**：检查前 4 小时问受试者“是否用过短效支扩剂”→ **CM**（治疗目的）；检查中给沙丁胺醇 2 puff → **AG**（操作的一部分）；给药前后 FEV1 与可逆率 → **RE**；肺功能仪信息 → **DI**；四者通过 `RV1` 在 **RELREC** 绑定。
4. **影像检查与内镜/手术麻醉**：CT 碘造影剂、PET 示踪剂、手术/内镜中给的麻醉/镇静剂进 **AG**；检查/手术过程进 **PR**；术后止痛药/镇吐药因属治疗目的进 **CM**。

---

## 2. 数据集级元数据与物理结构（Datasets Spec 直接抄）

### 2.1 `Datasets` 表标准元数据

| 元数据属性 | 标准取值 | 备注 |
|---|---|---|
| Dataset Name | `AG` | 域缩写大写 |
| Filename | `ag.xpt` | SAS Transport V5 文件名小写 |
| Dataset Label | `Procedure Agents` | ≤40 字符 |
| Class | `INTERVENTIONS` | 干预类 |
| Structure | `One record per recorded intervention occurrence per subject` | Assumption 2b 补充表述：`1 record per agent intervention episode, or prespecified agent assessment per subject` |
| Purpose | `Tabulation` | 制表数据集 |
| Repeating | `Yes` | 同一受试者可有多条记录 |
| IsReferenceData | `No` | 受试者级数据 |
| Primary Keys | `STUDYID`, `USUBJID`, `AGTRT`, `AGSTDTC` | 来自 `ALL_Datasets_IG34.csv` / IG 3.2.1 |
| 排序建议 | `STUDYID`, `USUBJID`, `AGSEQ` | `AGSEQ` 建议按给药时间升序排列 |
| 配套数据集 | `SUPPAG`（`suppag.xpt`）、`RELREC` | 有非标限定或跨域关系时生成 |
| 标准变量总数 | **41 个** | **Req 5 / Exp 1 / Perm 35**；**Char 34 / Num 7**（`AGSEQ`、`AGDOSE`、`VISITNUM`、`VISITDY`、`TAETORD`、`AGSTDY`、`AGENDY` 为 Num） |

> [!note] AG 域两个特别容易忽视的 Core 特点
> 1. **`VISITNUM` 是 `Exp`**（不是 Perm！）：这在 Interventions 类域中非常少见——与 `CM`（`VISITNUM` 甚至不在标准表里）形成鲜明对比，提交 AG 时必须保留 `VISITNUM`。
> 2. **`AGSTDTC` / `AGENDTC` 都是 `Perm`**：与 `EX.EXSTDTC`（Req/Exp）不同，IG 规范表里 AG 的起止日期均为 Perm。但**只要是激发试验（需派生 `DM.RFCSTDTC`/`RFCENDTC`）或需要按时间排序核查**，项目中必须收集 `AGSTDTC`（及 `AGENDTC`）。

---

## 3. 41 个标准变量全量规范表（Variables Spec 直接抄）

> Excel 直接复制粘贴模板：[AG_Variables_IG34.csv](../11_Spec模板库/AG_Variables_IG34.csv)（UTF-8 with BOM，另附 `AGREASOC`、`AGLOC`、`AGLAT`、`AGDTC` 4 个常见按需追加变量）。

### 3.1 功能分组速记导航（5 组共 41 个）

| 分组 | 回答的问题 | 包含变量 | 数量 |
|---|---|---|---|
| ① 标识与关联 | 谁、第几条、和谁有关？ | `STUDYID`、`DOMAIN`、`USUBJID`、`AGSEQ`、`AGGRPID`、`AGSPID`、`AGLNKID`、`AGLNKGRP` | 8 |
| ② 主题与编码名 | 给了什么制剂？ | `AGTRT`、`AGMODIFY`、`AGDECOD` | 3 |
| ③ 分类、预指定与类别 | 什么类别、问没问、用没用？ | `AGCAT`、`AGSCAT`、`AGPRESP`、`AGOCCUR`、`AGSTAT`、`AGREASND`、`AGCLAS`、`AGCLASCD` | 8 |
| ④ 剂量与给药方式 | 给了多少、什么剂型/频次/途径？ | `AGDOSE`、`AGDOSTXT`、`AGDOSU`、`AGDOSFRM`、`AGDOSFRQ`、`AGROUTE` | 6 |
| ⑤ 时间与相对时点 | 什么时候给的、哪次访视？ | `VISITNUM`、`VISIT`、`VISITDY`、`TAETORD`、`EPOCH`、`AGSTDTC`、`AGENDTC`、`AGSTDY`、`AGENDY`、`AGDUR`、`AGSTRF`、`AGENRF`、`AGSTRTPT`、`AGSTTPT`、`AGENRTPT`、`AGENTPT` | 16 |

### 3.2 官方物理顺序 41 变量逐字规范表

| # | Variable Name | 官方 Variable Label | Type | CT / Codelist / Format¹ | Role | Core | Spec 常用 Origin | 中文释义与 CDISC Notes 完整细则 |
|---:|---|---|---|---|---|---|---|---|
| 1 | `STUDYID` | Study Identifier | Char | — | Identifier | **Req** | Protocol | 研究唯一编号；全库所有域一致。 |
| 2 | `DOMAIN` | Domain Abbreviation | Char | `AG` | Identifier | **Req** | Assigned | 域两字符缩写，固定填 `"AG"`。 |
| 3 | `USUBJID` | Unique Subject Identifier | Char | — | Identifier | **Req** | Derived | 全局唯一受试者编号，与 `DM.USUBJID` 一致。 |
| 4 | `AGSEQ` | Sequence Number | **Num** | — | Identifier | **Req** | Derived | 受试者内唯一序号，可为任意有效数字。 |
| 5 | `AGGRPID` | Group ID | Char | — | Identifier | Perm | Assigned / CRF | 将同一受试者 AG 域内相关记录绑成一组。 |
| 6 | `AGSPID` | Sponsor-Defined Identifier | Char | — | Identifier | Perm | CRF / Assigned | 申办方自定义引用号（如 CRF 行号或关联标识 `RV1`）。 |
| 7 | `AGLNKID` | Link ID | Char | — | Identifier | Perm | Assigned / CRF | 跨域一对一或一对多关联键。 |
| 8 | `AGLNKGRP` | Link Group ID | Char | — | Identifier | Perm | Assigned / CRF | 跨域关联组键，通常用于多对一关系。 |
| 9 | `AGTRT` | Reported Agent Name | Char | — | **Topic** | **Req** | CRF | CRF 预印或收集的操作剂原始名；**只写制剂名，不含剂量/剂型**（如 `"ALBUTEROL"`，而非 `"ALBUTEROL 2 PUFF"`）。 |
| 10 | `AGMODIFY` | Modified Reported Name | Char | — | Synonym Qualifier | Perm | Assigned | 若为便于编码改写了 `AGTRT`，存放改写后的文本。 |
| 11 | `AGDECOD` | Standardized Agent Name | Char | `*` | Synonym Qualifier | Perm | Assigned / Derived | 词典标准名（相当于 WHO Drug 通用名）。须在 Define-XML ExternalCodeList 声明词典名与版本；词典无对应值则留空。 |
| 12 | `AGCAT` | Category for Agent | Char | `*` | Grouping Qualifier | Perm | Assigned / CRF | 制剂大类。官方示例：`"CHALLENGE AGENT"`、`"PET TRACER"`。 |
| 13 | `AGSCAT` | Subcategory for Agent | Char | `*` | Grouping Qualifier | Perm | Assigned / CRF | 制剂大类下的细分。 |
| 14 | `AGPRESP` | AG Pre-Specified | Char | `(NY)` | **Variable Qualifier** | Perm | Assigned / CRF | 指示该制剂是否在 CRF 上被预指定询问；仅允许 `"Y"` 或空值。 |
| 15 | `AGOCCUR` | AG Occurrence | Char | `(NY)` | Record Qualifier | Perm | CRF | 预指定制剂是否实际使用（`"Y"`/`"N"`）；**非预指定制剂必须为空**。 |
| 16 | `AGSTAT` | Completion Status | Char | `(ND)` | Record Qualifier | Perm | CRF | 表示预指定制剂问题**未作答**；仅允许 `"NOT DONE"` 或空值。 |
| 17 | `AGREASND` | Reason Procedure Agent Not Collected | Char | — | Record Qualifier | Perm | CRF | 未收集操作剂回答的原因，与 `AGSTAT = "NOT DONE"` 配套。 |
| 18 | `AGCLAS` | Agent Class | Char | `*` | **Variable Qualifier** | Perm | Assigned / Derived | 制剂类别（常来自编码）。单一类别直填；多类别按 IG §4.2.8.3（`SUPPAG`）处理或省略 `AGCLAS`。 |
| 19 | `AGCLASCD` | Agent Class Code | Char | `*` | **Variable Qualifier** | Perm | Assigned / Derived | `AGCLAS` 对应的类别代码；多类别处理规则同 `AGCLAS`。 |
| 20 | `AGDOSE` | Dose per Administration | **Num** | — | Record Qualifier | Perm | CRF | 每次 `AGTRT` 给药量（数值型）。 |
| 21 | `AGDOSTXT` | Dose Description | Char | — | Record Qualifier | Perm | CRF | 文本/范围形式给药量（如 `"200-400"`、`"15-20"`）；单位可存 `AGDOSU`。 |
| 22 | `AGDOSU` | Dose Units | Char | `(UNIT)` | **Variable Qualifier** | Perm | CRF | `AGDOSE` 与 `AGDOSTXT` 的单位（如 `"ng"`、`"mg"`、`"mg/kg"`）。 |
| 23 | `AGDOSFRM` | Dose Form | Char | `(FRM)` | **Variable Qualifier** | Perm | CRF | `AGTRT` 的剂型（如 `"TABLET"`、`"AEROSOL"`）。 |
| 24 | `AGDOSFRQ` | Dosing Frequency per Interval | Char | `(FREQ)` | **Record Qualifier** | Perm | CRF | 给药频次（如 `"ONCE"`）。**v3.4 Role 由 Variable Qualifier 变更为 Record Qualifier**。 |
| 25 | `AGROUTE` | Route of Administration | Char | `(ROUTE)` | **Record Qualifier** | Perm | CRF | 给药途径（如 `"ORAL"`）。*注：SDTMIG v3.4 原排印版 PDF p.93 印为 `Variable Qualifier`，已按 CDISC 官方 Errata 更正为 `Record Qualifier`。* |
| 26 | `VISITNUM` | Visit Number | **Num** | — | **Timing** | **Exp** | CRF / Assigned | 临床访视编号（用于排序）。**本域为 Exp**。 |
| 27 | `VISIT` | Visit Name | Char | — | **Timing** | Perm | CRF / Assigned | 方案定义的访视名称；可与 `VISITNUM` 和/或 `VISITDY` 并用。 |
| 28 | `VISITDY` | Planned Study Day of Visit | **Num** | — | **Timing** | Perm | Derived / Assigned | 基于 `DM.RFSTDTC` 的计划访视研究日。 |
| 29 | `TAETORD` | Planned Order of Element within Arm | **Num** | — | **Timing** | Perm | Derived | 给药开始时所在试验元素在 Arm 中的计划顺序。 |
| 30 | `EPOCH` | Epoch | Char | `(EPOCH)` | **Timing** | Perm | Derived | 与给药开始日期时间关联的试验阶段。 |
| 31 | `AGSTDTC` | Start Date/Time of Agent | Char | `ISO 8601 datetime or interval` | **Timing** | Perm | CRF | 给药开始日期时间（ISO 8601）。激发试验派生 `DM.RFCSTDTC` 的直接来源。 |
| 32 | `AGENDTC` | End Date/Time of Agent | Char | `ISO 8601 datetime or interval` | **Timing** | Perm | CRF | 给药结束日期时间（ISO 8601）。激发试验派生 `DM.RFCENDTC` 时优先取此值。 |
| 33 | `AGSTDY` | Study Day of Start of Agent | **Num** | — | **Timing** | Perm | Derived | 相对申办方定义 `DM.RFSTDTC` 的开始研究日（无第 0 天）。 |
| 34 | `AGENDY` | Study Day of End of Agent | **Num** | — | **Timing** | Perm | Derived | 相对申办方定义 `DM.RFSTDTC` 的结束研究日（无第 0 天）。 |
| 35 | `AGDUR` | Duration of Agent | Char | `ISO 8601 duration` | **Timing** | Perm | CRF | 仅在 CRF 直接收集持续时间时填入；**不得由起止时间计算**。 |
| 36 | `AGSTRF` | Start Relative to Reference Period | Char | `(STENRF)` | **Timing** | Perm | CRF / Derived | 开始相对研究参考期（`DM.RFSTDTC`~`RFENDTC`）的前后关系；见 §4.4.7。 |
| 37 | `AGENRF` | End Relative to Reference Period | Char | `(STENRF)` | **Timing** | Perm | CRF / Derived | 结束相对研究参考期的前后关系；见 §4.4.7。 |
| 38 | `AGSTRTPT` | Start Relative to Reference Time Point | Char | `(STENRF)` | **Timing** | Perm | CRF / Derived | 开始相对参照时点 `AGSTTPT` 的前后关系；见 §4.4.7。 |
| 39 | `AGSTTPT` | Start Reference Time Point | Char | — | **Timing** | Perm | CRF / Assigned | `AGSTRTPT` 指向的参照时点或 ISO 8601 日期（如 `"2003-12-15"`、`"VISIT 1"`）。 |
| 40 | `AGENRTPT` | End Relative to Reference Time Point | Char | `(STENRF)` | **Timing** | Perm | CRF / Derived | 结束相对参照时点 `AGENTPT` 的前后关系；见 §4.4.7。 |
| 41 | `AGENTPT` | End Reference Time Point | Char | — | **Timing** | Perm | CRF / Assigned | `AGENRTPT` 指向的参照时点或 ISO 8601 日期（如 `"2003-12-25"`、`"VISIT 2"`）。 |

> **¹ 表注**：`*` 表示可能受控术语约束（如外部词典或申办方码表）；圆括号 `(CODELIST)` 表示绑定 CDISC/NCI 官方代码表。IG 原文 p.94 的 `AGENTPT`/`AGENRTPT` CDISC Notes 有一处重复句子排版小笔误，不影响含义。

### 3.3 常见可借用的通用观察类变量（Assumption 5）

IG Assumption 5 允许按需从 Interventions 通用观察类添加 Identifier、Timing 或 Qualifier 变量，例如：
- **`AGREASOC`**（`Reason for Occur Value`，Record Qualifier，Perm）：v3.4 晋升标准变量，用于说明预指定操作剂 `AGOCCUR = "Y"` 或 `"N"` 的**原因**（例如因哮喘急性发作未做支气管激发试验而 `AGOCCUR = "N"`）。注意区别于 `AGREASND`（问题压根没回答）。
- **`AGLOC` / `AGLAT`**：给药/点刺部位及侧别（如皮肤过敏原点刺试验）。
- **`AGDTC`**：记录/问询收集日期时间。
- **一般不建议使用的变量**：`--INDC`（操作剂用于检查而非治疗）、`--DOSTOT`、`--DOSRGM`（操作剂多为单次给药）。

---

## 4. 受控术语（CT）与代码表速查

完整大体积给药途径 `(ROUTE)`、给药频次 `(FREQ)`、剂型 `(FRM)` 与常用单位 `(UNIT)` 对照表，请见配套 [[CT_干预类_给药途径频次剂型]]。此处汇总 `AG` 直接绑定的关键代码表约束：

| Codelist | NCI Code | 绑定 AG 变量 | 常见 / 官方示例值 | 变量级硬约束 |
|---|---|---|---|---|
| `DOMAIN` | `C66734` | `DOMAIN` | `AG` | 固定填 `"AG"` |
| `NY` | `C66742` | `AGPRESP`、`AGOCCUR` | `Y`、`N` | **`AGPRESP` 仅 `Y` 或空**；`AGOCCUR` 仅预指定项填 `Y`/`N`，非预指定必须为空 |
| `ND` | — | `AGSTAT` | `NOT DONE` | 仅 `"NOT DONE"` 或空值；非空时须配 `AGREASND` |
| `UNIT` | `C71620` | `AGDOSU` | `mg`、`ng`、`mg/kg`、`mL`、`PUFF`、`SQ-u/mL` | 须核对项目锁定 CT 版本 |
| `FRM` | `C66726` | `AGDOSFRM` | `AEROSOL`、`TABLET`、`INJECTION` | 与 `AGDOSU` 区分（剂型 vs 单位） |
| `FREQ` | `C71113` | `AGDOSFRQ` | `ONCE` | 操作剂最常见为 `ONCE` |
| `ROUTE` | `C66729` | `AGROUTE` | `RESPIRATORY (INHALATION)`、`INTRAVENOUS`、`ORAL` | 吸入勿简写为 `INHALATION` |
| `EPOCH` | `C99079` | `EPOCH` | `SCREENING`、`TREATMENT`、`FOLLOW-UP` | 须与 `TA`/`SE` 匹配 |
| `STENRF` | `C66728` | `AGSTRF`、`AGENRF`、`AGSTRTPT`、`AGENRTPT` | `BEFORE`、`DURING`、`AFTER`、`ONGOING`、`COINCIDENT` | 并非所有值均可用于每个变量，严格遵循 IG §4.4.7 |

> [!tip] 编码词典与 `AGDECOD` / `AGCLAS` / `AGCLASCD`
> `AG` 原文标注这些变量为 `*`（可能受控术语约束）。若使用 WHO Drug 等词典对操作剂编码，必须在 **Define-XML** 的 `ExternalCodeList` 节点中声明词典名称与版本；若某过敏原/示踪剂在词典中无对应条目，则 **`AGDECOD` 留空**，严禁自造标准名。

---

## 5. IG 3.4 官方 5 条 Assumptions 逐条精讲（PDF p.94–95）

| 编号 | 主题 | 官方规则核心内容与 Spec 落地要求 |
|---|---|---|
| **1** | **域创立目的与边界** | ① **vs [[CM_合并用药]]**：许多检查用物质永远不会当药用；即便本身是药，作为检查流程一部分给药也不是治疗意图。<br>② **vs [[EX_暴露]]**：检查虽在方案内，但不按研究治疗的方式分析。<br>③ **vs [[PR_操作与程序]]**：AG 允许为**单次操作记录多剂物质给药**，并将“给制剂”与“不涉及给药的操作”解耦。<br>④ **与 PR 协同**：若同时收集了该操作的实施信息，操作本身应记录在 **PR** 域。 |
| **2** | **示例与结构** | ① 典型示例：可逆性评估中给的短效支气管扩张剂、影像学使用的造影剂或放射性标记物质。<br>② 结构：`1 record per agent intervention episode, or prespecified agent assessment per subject`。申办方自行定义 episode 粒度以满足审阅与分析需求。 |
| **3** | **`AGTRT` 与编码** | ① `AGTRT` 为 Topic 且 Req，**只能含制剂名**，严禁混入剂量/剂型/其他限定词（`"ALBUTEROL 2 PUFF"` 错误，须拆成 `AGTRT="ALBUTEROL"`、`AGDOSE=2`、`AGDOSU="PUFF"`、`AGDOSFRM="AEROSOL"`）。<br>② 若申办方允许修改原文便于编码，使用 `AGMODIFY`。<br>③ `AGDECOD` 为标准词典映射结果，须在 Define-XML 声明词典名与版本。 |
| **4** | **预指定与发生/缺失** | `AGPRESP="Y"` 标识预指定；`AGOCCUR="Y"/"N"` 标识是否施用。**非预指定制剂 `AGOCCUR` 必须为空**。若全为自由文本采集，`AGPRESP`/`AGOCCUR` 可不建列。预指定但未收集 Y/N 回答时，`AGOCCUR` 留空、`AGSTAT="NOT DONE"`，可用 `AGREASND` 说明原因。 |
| **5** | **可追加变量与不常用变量** | 允许添加任意通用观察类的 Identifier、Timing、Interventions Qualifier。但 **`--INDC` 一般不用**（非治疗意图）；**`--DOSTOT` 和 `--DOSRGM` 一般不用**（操作剂多为单次给药粒度）。 |

---

## 6. 核心难点深度剖析

### 6.1 v3.4 重点：`AG` 激发剂与 `DM.RFCSTDTC` / `DM.RFCENDTC` 联动

SDTMIG v3.4 在 **[[DM_人口学]]（Section 5.2, Assumption 10c, PDF p.63 & p.67）** 中专门新增了一对受试者级参考期变量 **`RFCSTDTC`** 和 **`RFCENDTC`**（均为 `Perm`），用于**方案规定施用激发剂（Challenge Agent）以诱发试验待治愈/缓解/治疗/预防疾病状态**的研究：

```text
  AG 域（仅筛选激发剂记录，如 AGCAT = "CHALLENGE AGENT" 且实际已给药）
  ┌─────────────────────────────────────────────────────────────────────┐
  │  Row 1: AGSTDTC = 2024-03-15T10:56   AGENDTC = 2024-03-15T10:56     │
  │  Row 2: AGSTDTC = 2024-03-15T11:19   AGENDTC = 2024-03-15T11:19     │
  │  Row 3: AGSTDTC = 2024-03-15T12:06   AGENDTC = (空)                 │
  └───────────────┬─────────────────────────────────────────┬───────────┘
                  │ min(AGSTDTC)                            │ max(coalescec(AGENDTC, AGSTDTC))
                  ▼                                         ▼
           DM.RFCSTDTC                               DM.RFCENDTC
      (Date/Time of First                        (Date/Time of Last
      Challenge Agent Admin)                    Challenge Agent Admin)
```

- **精准口径（来自 DM 规范表与 Assumption 10c）**：
  - `DM.RFCSTDTC` = 激发剂记录中最早的 **`AGSTDTC`**（不可自定义）。
  - `DM.RFCENDTC` = 激发剂记录中最晚的 **`AGENDTC`**（若 `AGENDTC` 未收集或缺失，则回退取最晚的 **`AGSTDTC`**）。
- **必须过滤的记录**：派生时**仅纳入实际施用的激发剂记录**（例如剔除 `AGOCCUR = "N"`、`AGSTAT = "NOT DONE"` 的记录；若 AG 同时存有 CT 造影剂、可逆性试验沙丁胺醇、麻醉剂等非激发剂，**必须通过 `AGCAT`/`AGSCAT` 或 `AGTRT` 精准过滤出激发剂**，切勿直接对整个 AG 取极值！）。
- **普通药物临床试验**：若方案不含激发剂，`DM` 中**不要添加** `RFCSTDTC`/`RFCENDTC`。

### 6.2 `AG` + `CM` + `RE` + `DI` + `RELREC`（+ `PR`）的跨表联结模型

一次检查常牵涉多个域，各自各司其职，用受试者内唯一标识（如 `RV1`）通过 `RELREC` 串成完整时间线：
- **[[CM_合并用药]]**：检查前 4 小时内是否用过短效支扩剂（治疗目的，`CMEVLINT = "-PT4H"`）；
- **AG**：检查中实际施用的支扩剂（操作的一部分，`AGDOSE = 2`, `AGDOSU = "PUFF"`）；
- **[[PR_操作与程序]]**：如收集了操作实施记录（如肺功能测试、CT 扫描过程本身），记录在此；
- **[[RE_呼吸系统发现]]**：给药前 5 分钟 `FEV1`、给药后 20 分钟 `FEV1`、可逆性百分比 `PTCREV`；
- **[[DI_器械标识]]**：记录测试所用肺功能仪（`SPDEVID = "ABC001"`）。

---

## 7. IG 3.4 官方 2 个 Examples 完整精编（PDF p.95–97）

### Example 1：支气管激发试验（BAC）递增过敏原给药〔IG p.95–96〕

背景：皮试确定草花粉（`GRASS`）为受试者过敏原后，在筛查期 BAC 中依次施用生理盐水 + 3 个递增剂量的草花粉过敏原。肺功能结果放 `RE` 域（本例未展示）。

**`ag.xpt`**

| Row | STUDYID | DOMAIN | USUBJID | AGSEQ | AGTRT | AGPRESP | AGOCCUR | AGDOSE | AGDOSU | AGROUTE | VISIT | AGENDTC |
|---:|---|---|---|---:|---|---|---|---|---|---|---|---|
| 1 | XYZ | AG | XYZ-001-001 | 1 | SALINE | Y | Y | 0 | SQ-u/mL | RESPIRATORY (INHALATION) | SCREENING | 2010-11-07T10:56:00 |
| 2 | XYZ | AG | XYZ-001-001 | 2 | GRASS | Y | Y | 250 | SQ-u/mL | RESPIRATORY (INHALATION) | SCREENING | 2010-11-07T11:19:00 |
| 3 | XYZ | AG | XYZ-001-001 | 3 | GRASS | Y | Y | 1000 | SQ-u/mL | RESPIRATORY (INHALATION) | SCREENING | 2010-11-07T11:43:00 |
| 4 | XYZ | AG | XYZ-001-001 | 4 | GRASS | Y | Y | 2000 | SQ-u/mL | RESPIRATORY (INHALATION) | SCREENING | 2010-11-07T12:06:00 |

**要点解读**：
- 一次 BAC 操作对应 **4 条 AG 记录**，保留了递增浓度轨迹（0 → 250 → 1000 → 2000 `SQ-u/mL`）。
- 本例只收集了完成时间 `AGENDTC`（且 `AGSTDTC` 为 Perm，可为空）；若为需要派生 `DM.RFCSTDTC` 的激发试验，Spec 阶段应确保同时收集 `AGSTDTC`。

### Example 2：支气管扩张可逆性试验 5 域联表（`CM + AG + RE + DI + RELREC`）〔IG p.96–97〕

背景：先核查受试者前 4 小时内是否用过短效支气管扩张剂（治疗目的 → **CM**），随后在可逆性评估中吸入沙丁胺醇（操作目的 → **AG**），并于给药前 5 分钟与给药后 20 分钟测 FEV1 并记录可逆率（**RE** + 器械 **DI**），所有记录通过 `RV1` 在 **RELREC** 绑定。

**`cm.xpt`**（检查前 4 小时是否用过任意短效支扩剂——预指定药组名，故 `CMTRT` 与 `CMCAT` 相同）

| Row | STUDYID | DOMAIN | USUBJID | CMSEQ | CMSPID | CMTRT | CMCAT | CMPRESP | CMOCCUR | CMEVLINT |
|---:|---|---|---|---:|---|---|---|---|---|---|
| 1 | XYZ | CM | XYZ-001-001 | 1 | RV1 | SHORT-ACTING BRONCHODILATOR | SHORT-ACTING BRONCHODILATOR | Y | N | -PT4H |

**`ag.xpt`**（检查中给的沙丁胺醇）

| Row | STUDYID | DOMAIN | USUBJID | AGSEQ | AGSPID | AGTRT | AGPRESP | AGOCCUR | AGDOSE | AGDOSU | AGDOSFRM | AGDOSFRQ | AGROUTE | VISIT | AGSTDTC |
|---:|---|---|---|---:|---|---|---|---|---:|---|---|---|---|---|---|
| 1 | XYZ | AG | XYZ-001-001 | 1 | RV1 | ALBUTEROL | Y | Y | 2 | PUFF | AEROSOL | ONCE | RESPIRATORY (INHALATION) | VISIT 2 | 2013-06-18T10:05 |

**`re.xpt`**（给药前 5 分钟、给药后 20 分钟 FEV1 与 CRF 采集的可逆性百分比）

| Row | USUBJID | SPDEVID | RESEQ | REGRPID | RETESTCD | RETEST | REORRES | REORRESU | RESTRESC | RESTRESN | RESTRESU | VISIT | REDTC | RETPT | RETPTNUM | REELTM | RETPTREF | RERFTDTC |
|---|---|---|---:|---|---|---|---|---|---|---:|---|---|---|---|---:|---|---|---|
| 1 | XYZ-001-001 | ABC001 | 1 | RV1 | FEV1 | Forced Expiratory Volume in 1 Second | 2.43 | L | 2.43 | 2.43 | L | VISIT 2 | 2013-06-18T10:00 | PRE-BRONCHODILATOR ADMINISTRATION | 1 | -PT5M | BRONCHODILATOR ADMINISTRATION | 2013-06-18T10:05 |
| 2 | XYZ-001-001 | ABC001 | 2 | RV1 | FEV1 | Forced Expiratory Volume in 1 Second | 2.77 | L | 2.77 | 2.77 | L | VISIT 2 | 2013-06-18T10:00 | POST-BRONCHODILATOR ADMINISTRATION | 2 | PT20M | BRONCHODILATOR ADMINISTRATION | 2013-06-18T10:05 |
| 3 | XYZ-001-001 | ABC001 | 3 | RV1 | PTCREV | Percentage Reversibility | 13.99 | % | 13.99 | 13.99 | % | VISIT 2 | 2013-06-18T10:00 | | | | BRONCHODILATOR ADMINISTRATION | 2013-06-18T10:05 |

**`di.xpt`**（肺功能仪器械定义）

| Row | STUDYID | DOMAIN | SPDEVID | DISEQ | DIPARMCD | DIPARM | DIVAL |
|---:|---|---|---|---:|---|---|---|
| 1 | XYZ | DI | ABC001 | 1 | TYPE | Device Type | SPIROMETER |

**`relrec.xpt`**（通过 `RV1` 绑定三域记录级关系）

| Row | STUDYID | RDOMAIN | USUBJID | IDVAR | IDVARVAL | RELTYPE | RELID |
|---:|---|---|---|---|---|---|---|
| 1 | XYZ | AG | XYZ-001-001 | AGSPID | RV1 | | 1 |
| 2 | XYZ | RE | XYZ-001-001 | REGRPID | RV1 | | 1 |
| 3 | XYZ | CM | XYZ-001-001 | CMSPID | RV1 | | 1 |

> [!note] 注意观察 Example 2 的两个精妙细节
> 1. `cm.xpt` 的 `CMTRT` 与 `CMCAT` 都填 `"SHORT-ACTING BRONCHODILATOR"`——这是预指定**药组**（而非单药）的标准表达（IG §4.5.7 / CM Ex5 同理）。
> 2. `re.xpt` 中 `REDTC` 是评估日期时间，而 `RERFTDTC`（`2013-06-18T10:05`）正好等于 `ag.xpt` 的 **`AGSTDTC`**，跨表精确吻合！

---

## 8. Spec 撰写与 SAS 编程派生实战手册

### 8.1 编写 AG Spec 的必检清单

| Spec 工作表 | 必检项 |
|---|---|
| **`Datasets`** | Dataset=`AG`、Label=`Procedure Agents`、Class=`INTERVENTIONS`、Keys=`STUDYID, USUBJID, AGTRT, AGSTDTC`、Repeating=`Yes`。 |
| **`Variables`** | 严格按 41 列官方物理顺序排列；**确认包含 `VISITNUM`（Exp）**；`AGDOSFRQ` 与 `AGROUTE` Role 均填 **`Record Qualifier`**（`AGROUTE` 已按 SDTMIG v3.4 官方勘误由原表 `Variable Qualifier` 更正）；区分 7 个 `Num` 列与 34 个 `Char` 列。 |
| **`Methods`** | 写明 **AG vs CM/PR/EX 的分域判定规则**、**`AGTRT` 剥离剂量/剂型的清洗逻辑**、**预指定项 `AGPRESP`/`AGOCCUR`/`AGSTAT`/`AGREASND` 处理逻辑**、**激发剂标识规则（供 `DM.RFCSTDTC`/`RFCENDTC` 调用）**、`AGSTDY`/`AGENDY` 算法、与 `PR`/`RE` 关联键生成规则。 |
| **`CodeLists`** | 绑定 `(NY)`/`(ND)`/`(UNIT)`/`(FRM)`/`(FREQ)`/`(ROUTE)`/`(EPOCH)`/`(STENRF)`；若使用 WHO Drug 编码 `AGDECOD`/`AGCLAS`，配置 `ExternalCodeList` 并写明词典版本。 |

### 8.2 SAS 编程核心派生模板（含激发剂给 DM 提供参考期）

> 运行前先编译 [[06_日期时间与ISO8601]] §13.2 的 `%ig_time` 和 `%ig_pre`。核对时间精度、时区与同刻记录的顺序后再汇总。

```sas
/* 1. AG 核心清洗与研究日计算（假定已读入原始操作剂表 raw_ag 与 dm） */
data ag_prep;
    length STUDYID $20 DOMAIN $2 USUBJID $40 AGTRT AGDECOD $200
           AGCAT $60 AGPRESP AGOCCUR $1 AGSTAT $8 AGREASND $200
           AGDOSTXT $40 AGDOSU $40 AGDOSFRM $60 AGDOSFRQ $40 AGROUTE $60
           AGSTDTC AGENDTC $40;
    set raw_ag;

    DOMAIN = 'AG';
    /* 规范字符并去除首尾空格（AGTRT 严禁包含剂量/剂型） */
    AGTRT = strip(upcase(raw_agent_name));

    /* 预指定四件套逻辑校验兜底 */
    if AGPRESP ne 'Y' then call missing(AGOCCUR);
    if AGSTAT = 'NOT DONE' then call missing(AGOCCUR);
    else call missing(AGREASND);

    /* 研究日计算（无第 0 天；部分日期不计算） */
    if index(strip(AGSTDTC), '/') = 0 and prxmatch('/^\d{4}-\d{2}-\d{2}(T\d{2}(:\d{2}(:\d{2}(\.\d+)?)?)?(Z|[+-]\d{2}:\d{2})?)?$/', strip(AGSTDTC)) and index(strip(RFSTDTC), '/') = 0 and prxmatch('/^\d{4}-\d{2}-\d{2}(T\d{2}(:\d{2}(:\d{2}(\.\d+)?)?)?(Z|[+-]\d{2}:\d{2})?)?$/', strip(RFSTDTC)) then do;
        _stdt = input(substr(strip(AGSTDTC), 1, 10), ?? yymmdd10.);
        _rfdt = input(substr(strip(RFSTDTC), 1, 10), ?? yymmdd10.);
        if not missing(_stdt) and not missing(_rfdt) then
            AGSTDY = _stdt - _rfdt + (_stdt >= _rfdt);
    end;
    if index(strip(AGENDTC), '/') = 0 and prxmatch('/^\d{4}-\d{2}-\d{2}(T\d{2}(:\d{2}(:\d{2}(\.\d+)?)?)?(Z|[+-]\d{2}:\d{2})?)?$/', strip(AGENDTC)) and index(strip(RFSTDTC), '/') = 0 and prxmatch('/^\d{4}-\d{2}-\d{2}(T\d{2}(:\d{2}(:\d{2}(\.\d+)?)?)?(Z|[+-]\d{2}:\d{2})?)?$/', strip(RFSTDTC)) then do;
        _endt = input(substr(strip(AGENDTC), 1, 10), ?? yymmdd10.);
        _rfdt = input(substr(strip(RFSTDTC), 1, 10), ?? yymmdd10.);
        if not missing(_endt) and not missing(_rfdt) then
            AGENDY = _endt - _rfdt + (_endt >= _rfdt);
    end;
    drop _stdt _endt _rfdt;
run;

/* 2. 排序并生成唯一 AGSEQ */
proc sort data=ag_prep;
    by STUDYID USUBJID AGSTDTC AGENDTC VISITNUM AGTRT;
run;

data ag;
    set ag_prep;
    by STUDYID USUBJID;
    if first.USUBJID then AGSEQ = 0;
    AGSEQ + 1;
run;

/* 3. 激发试验专用：供 DM 派生 RFCSTDTC / RFCENDTC */
/* 仅筛选真实施用的激发剂记录（剔除未发生 AGOCCUR='N'、NOT DONE 及非激发剂如造影剂） */
/* 只处理已确认施用的激发剂。原始时间戳用于输出，数值时间用于排序。 */
proc sort data=ag(where=(upcase(agcat)='CHALLENGE AGENT' and
    agoccur ne 'N' and agstat ne 'NOT DONE')) out=challenge;
    by studyid usubjid;
run;
data dm_rfc_dates(keep=studyid usubjid rfcstdtc rfcendtc) rfc_review;
    length rfcstdtc rfcendtc _end $40;
    set challenge;
    by studyid usubjid;
    retain _first _last _z _precision _bad rfcstdtc rfcendtc;
    _end=coalescec(agendtc,agstdtc);
    %ig_time(agstdtc,_a)
    %ig_time(_end,_b)
    if first.usubjid then do;
        call missing(_first,_last,rfcstdtc,rfcendtc);
        _z=_a_zone; _precision=_a_step; _bad=0;
    end;
    if n(_a_dt,_b_dt)<2 or _b_dt<_a_dt or _z ne _a_zone or _z ne _b_zone
       or _precision ne _a_step or _precision ne _b_step then do;
        _bad=1; output rfc_review;
    end;
    else do;
        if missing(_first) or _a_dt<_first then do; _first=_a_dt; rfcstdtc=agstdtc; end;
        if missing(_last) or _b_dt>_last then do; _last=_b_dt; rfcendtc=_end; end;
    end;
    if last.usubjid and not _bad then output dm_rfc_dates;
run;
```

---

## 9. 与其他域的跨表一致性勾稽矩阵

| 关联域 | 关键勾稽规则（QC 必查） |
|---|---|
| [[DM_人口学]] | `AG.USUBJID ⊆ DM.USUBJID`；`AGSTDY`/`AGENDY` 与 `DM.RFSTDTC` 严格对齐；**激发试验中 `DM.RFCSTDTC = min(AG.AGSTDTC)`、`DM.RFCENDTC = max(coalescec(AG.AGENDTC, AG.AGSTDTC))`（仅激发剂实际给药记录）**。 |
| [[PR_操作与程序]] | AG 记“操作中施用的制剂”，PR 记“操作本身”。若同时存在，可通过 `AGLNKID`/`PRLNKID` 或 `RELREC` 核查一一/多对一关系及时间戳一致性。 |
| [[CM_合并用药]] | 严格排查同一成分/同一时间点是否重复录入 CM 与 AG（治疗目的 → CM，操作目的 → AG）。如检查前 4 小时用药在 CM，检查中用药在 AG。 |
| [[EX_暴露]] | 试验治疗不得误入 AG；方案激发剂不得误入 EX（否则污染 `DM.RFXSTDTC`/`RFXENDTC`）。 |
| [[RE_呼吸系统发现]] / Findings | 给药后的检查结果（如 `RE.RERFTDTC`）应与 `AG.AGSTDTC` 吻合，且通过 `RELREC` 建立关联（见 Example 2）。 |
| [[SV_受试者访视]] | `VISITNUM`/`VISIT` 须与 `SV` / `TV` 一致。 |
| [[SE_受试者元素]] | 若填充 `EPOCH`/`TAETORD`，须落在该受试者 `SE` 对应时间区间内。 |
| [[ML_餐食]] | 葡萄糖耐量试验施用的葡萄糖在 **AG**，不在 ML。 |
| [[SUPP_补充限定]] / [[RELREC_记录关系]] | `SUPPAG` 的 `RDOMAIN='AG'`、`IDVAR='AGSEQ'`；`RELREC` 中 `IDVARVAL` 必须真实存在于 AG 对应列。 |

---

## 10. 常见错误清单 + Pinnacle 21 核查对照与 cSDRG 模板

### 10.1 高频错误快速自查表

| 类别 | 典型错误 | 正确做法 |
|---|---|---|
| **分域** | 把造影剂、麻醉剂、检查中支扩剂放进 CM | 按“操作目的”归入 AG |
| **分域** | 把受试者治疗用支扩剂或术后止痛药放进 AG | 按“治疗目的”归入 CM |
| **主题** | `AGTRT` 写成 `"ALBUTEROL 2 PUFF"` | 拆为 `AGTRT="ALBUTEROL"`、`AGDOSE=2`、`AGDOSU="PUFF"`、`AGDOSFRM="AEROSOL"` |
| **结构** | 一次 BAC 4 个递增剂量压缩成 1 行 | 每剂一行，`AGSEQ` 递增，用 `AGSPID`/`AGGRPID` 绑定 |
| **必填/Exp** | `AGTRT` 为空；漏建 `VISITNUM` 列 | `AGTRT` 为 Req；**`VISITNUM` 在 AG 是 Exp，务必保留** |
| **预指定** | 非预指定制剂填了 `AGOCCUR`；`AGSTAT="NOT DONE"` 缺 `AGREASND` | 非预指定 `AGOCCUR` 必空；未作答时 `AGOCCUR` 空、`AGSTAT="NOT DONE"` + `AGREASND` |
| **联动** | 激发试验未过滤造影剂直接算 `DM.RFCSTDTC` | 严格限定激发剂（如 `AGCAT="CHALLENGE AGENT"`）且排除 `AGOCCUR="N"` / `NOT DONE` |
| **时间** | `AGENDTC < AGSTDTC`；`AGSTDY` 出现 0；强行补全部分日期 | 起止逻辑正确；无第 0 天；保留部分日期且不算 `--DY` |
| **CT** | `AGROUTE="INHALATION"` | 按 `(ROUTE)` 标准填 `"RESPIRATORY (INHALATION)"` |
| **关联** | 给了沙丁胺醇、出了 FEV1，无 `AGSPID`/`RELREC` 键 | 用 `RV1` 等标识在 `RELREC` 完整关联 AG、RE、CM |

### 10.2 高频 Pinnacle 21（SDTMIG 3.4）核查提示与 cSDRG 说明模板

| 检查点（编号与级别以目标 P21 规则库为准） | 常见触发原因 | 是真错吗？ / 处理与 cSDRG 话术 |
|---|---|---|
| 缺少 Req `AGTRT` 或 Exp `VISITNUM` | `AGTRT` 为空或未输出 `VISITNUM` | **真错，必改**。注意 Interventions 中 `AG.VISITNUM` 独为 Exp。 |
| `CT2002`（可扩展码表术语检查：`AGDOSU`/`AGROUTE`/`AGDOSFRM` 非 CT；具体规则号与级别以目标 P21 规则库为准） | 自由文本未映射标准术语（如 `INHALATION`） | **真错，必改**；确属 Extensible 码表新增单位（如特殊生物测定单位），确认后在 Define-XML 注明扩展项。 |
| 状态与结果互斥检查点（`AGSTAT="NOT DONE"` 逻辑冲突；具体规则号以目标 P21 规则库为准） | 同时填了 `AGOCCUR` 或明确未做且已采原因却缺 `AGREASND` | **真错，必改**。未答时 `AGOCCUR` 必须为空；有明确原因时补 `AGREASND`。 |
| 变量元数据检查点（变量 Role 与 IG 3.4 勘误/Define-XML 不一致；具体规则号以目标 P21 规则库为准） | v3.3 沿用 `AGDOSFRQ` 为 `Variable Qualifier` | **真错，必改**。v3.4 中 `AGDOSFRQ` Role 必须为 **`Record Qualifier`**。 |
| `AGENDTC` 早于 `AGSTDTC` | 录入错误或时间跨日处理不当 | **真错，必改**。核实源数据并提 Query。 |
| 受试者引用完整性检查点（`USUBJID` 在 `DM` 找不到；具体规则号以目标 P21 规则库为准） | 孤儿受试者 | **真错，必改**。 |
| `AGDECOD` 词典未在 Define 声明 | 使用了 WHO Drug 但漏配 `ExternalCodeList` | **真错，必改**。在 Define-XML 补齐词典名与版本。 |

---

## 11. SDTMIG v3.4 vs v3.3 完整差异清单（含 Appendix E p.455）

| 变更项 | SDTMIG v3.3 | SDTMIG v3.4 | Spec 升级动作 |
|---|---|---|---|
| **变量数量** | 41 个标准变量 | 41 个标准变量（无增删） | 维持 41 列结构 |
| **`AGDOSFRQ` Role** | `Variable Qualifier` | **`Record Qualifier`**（Appendix E 6.1 明确变更，与 SDTM v2.0 对齐） | 更新 Variables Spec 与 Define-XML 中 `AGDOSFRQ` Role |
| **`AGROUTE` Role** | `Variable Qualifier` | PDF p.93 原印 `Variable Qualifier`，CDISC Errata 更正为 **`Record Qualifier`** | Spec 按勘误填写 `Record Qualifier`。 |
| **激发剂与 DM 联动** | `DM` 无激发剂参考期 | `DM` 新增 **`RFCSTDTC` / `RFCENDTC`**（Perm），固定源自 AG 激发剂记录 | 激发试验须确保 `AGCAT` 区分激发剂并收集完整 `AGSTDTC`/`AGENDTC` |
| **ISO 8601 格式说明** | 笼统写 `ISO 8601` | 细化为 `ISO 8601 datetime or interval` / `ISO 8601 duration` | 更新 Variables Spec Format 列 |
| **通用变量 `--REASOC`** | 仅作补充限定词 | 晋升为 SDTM v2.0 标准变量（可按需借用 `AGREASOC`） | 预指定未施用且收集了原因时优先用 `AGREASOC` 而非 `SUPPAG` |
| **结构 / Key / 示例** | 相同 | 不变（`Example 1`、`Example 2` 延续） | `TS` 中升级 `SDTIGVER=3.4`、`SDTMVER=2.0` |

---

## 12. 原文页码速查与进阶自测题

### 12.1 原文页码速查（`SDTMIG_v3.4.pdf`）

| 内容 | PDF 页码 |
|---|---|
| 6.1 Interventions 导语 & AG Description / Specification（41 变量） | 92–94 |
| AG Assumptions 1–5（目的、结构、编码、预指定、不常用变量） | 94–95 |
| AG Example 1（支气管激发试验 BAC 递增过敏原） | 95–96 |
| AG Example 2（可逆性试验 `CM + AG + RE + DI + RELREC` 5 域联表） | 96–97 |
| DM 激发剂参考期 `RFCSTDTC` / `RFCENDTC`（Assumption 10c） | 63, 67 |
| 通用规则：4.2.8.3 多值限定 / 4.4.7 相对时间 / 4.5.6 `--REASOC` | 35 / 47–48 / 57 |
| Appendix E（6.1 Interventions `--DOSFRQ`/`--DOSRGM` 角色变更） | 455 |

### 12.2 进阶自测题（7 题，点击展开答案）

> [!question]- 题 1：受试者在做支气管扩张可逆性试验前 4 小时，因胸闷自己吸了一次沙丁胺醇；检查中又由护士给了 2 puff 沙丁胺醇。这两次同一个成分分别放哪个域？
> 前者是**治疗/缓解症状** → 放 **[[CM_合并用药]]**（如 `CMEVLINT = "-PT4H"`）；后者是**完成检查的一部分** → 放 **AG**。判断依据是“给药目的”，不是药名。

> [!question]- 题 2：在 SDTMIG v3.4 中，哪两个新增的 `DM` 变量直接由 `AG` 派生？如何取极值？
> **`DM.RFCSTDTC`** 和 **`DM.RFCENDTC`**（仅用于方案规定了激发剂的试验）。`RFCSTDTC` = 实际施用激发剂记录中最早的 `AGSTDTC`；`RFCENDTC` = 最晚的 `AGENDTC`（若缺失则回退取最晚的 `AGSTDTC`）。若 AG 里同时有造影剂或麻醉剂，**必须先过滤出激发剂**。

> [!question]- 题 3：在 `AG` 域规范表中，`VISITNUM` 的 Core 是 `Perm` 还是 `Exp`？`AGSTDTC` 呢？
> **`VISITNUM` 是 `Exp`**（在 Interventions 类中少见，务必建列）；**`AGSTDTC` / `AGENDTC` 均是 `Perm`**（但激发试验或需排序时项目中必须收集）。

> [!question]- 题 4：v3.4 中 `AGDOSFRQ` 的 Role 是什么？`AGROUTE` 在 SDTMIG v3.4 Final PDF 规范表里又是什么？
> `AGDOSFRQ` 在 v3.4 中正式变更为 **`Record Qualifier`**（Appendix E 6.1 明确规定）；`AGROUTE` 在 SDTMIG v3.4 Final PDF 原表（p.93）中**仍标注为 `Variable Qualifier`**。 以上为原印值。实施时按 CDISC 官方勘误，将 `AGROUTE` 填为 **`Record Qualifier`**。

> [!question]- 题 5：糖尿病筛查做口服葡萄糖耐量试验（OGTT）时喝的 75 g 葡萄糖溶液，应该放 `ML`（餐食）、`CM` 还是 `AG`？
> **放 `AG`**。IG 在 [[ML_餐食]] 域假设中明确：葡萄糖耐量试验给的葡萄糖归 AG（而用于治疗低血糖的食物/饮料归 CM，日常餐食归 ML）。

> [!question]- 题 6：为什么一次支气管激发试验（BAC）依次给了生理盐水和 3 个递增剂量草花粉，要记 4 条 AG 而不是压缩成 1 条 `PR`？
> AG 的设计初衷之一就是支持**单次操作多剂给药**（Assumption 1c），每剂一条才能准确保存各自递增的 `AGDOSE`、`AGSTDTC`/`AGENDTC` 与先后顺序。

> [!question]- 题 7：受试者因急性感染取消了预指定的支气管激发试验（问到了，确定没给激发剂，且记录了取消原因）和“漏问没答”两种情况，分别怎么填？
> ① **明确没给且有原因**：`AGPRESP = "Y"`、`AGOCCUR = "N"`、原因放入借用的 **`AGREASOC`**（v3.4 晋升标准变量），`AGSTAT` 留空。  
> ② **问题没回答**：`AGPRESP = "Y"`、`AGOCCUR` 留空、**`AGSTAT = "NOT DONE"`**、原因放入 **`AGREASND`**。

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
- [[ML_餐食]]
- [[SU_物质使用]]
- [[RE_呼吸系统发现]]
- [[DI_器械标识]]
- [[SUPP_补充限定]]
- [[RELREC_记录关系]]
- [[09_DefineXML与Pinnacle21]]
- [[10_版本差异_v3.3与v3.4]]
