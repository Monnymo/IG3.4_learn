---
title: CT_通用 基础受控术语库
tags:
  - SDTM
  - SDTMIG34
  - CT
  - 受控术语
  - NY
  - ND
  - NRIND
  - EVAL
  - EPOCH
  - STENRF
  - LAT
  - DIR
  - PORTOT
  - LOC
  - UNIT
category: 受控术语库
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
related:
  - "[[07_受控术语与编码]]"
  - "[[CT_DM_国家与细分种族民族]]"
  - "[[05_变量命名与派生规则]]"
  - "[[06_日期时间与ISO8601]]"
  - "[[09_DefineXML与Pinnacle21]]"
  - "[[00_SDTM教程总索引]]"
created: 2026-12-20
updated: 2026-12-20
---

# CT_通用 基础受控术语库

> 取值原则 [IG 第 36 页](../../SDTMIG_v3.4.pdf#page=36) · [SDTM CT 2026-03-27 第 1 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=1) · [来源索引](../../SDTMIG_v3.4_来源索引.md) · [三版 CT 逐行对照](../../SDTMIG_v3.4_来源文件/代码表逐行出处.md)
> 未单列版本的补充查表链接以 2026-03-27 为参照。项目示例、译名与换算须按实际来源核对。

> [!summary] 使用说明
> - 本文档是 [[07_受控术语与编码]] 的配套**跨领域高频共享受控术语库**，集中收录全库多个域反复引用的 11 个基础代码表（Codelist），避免在各个域主文档中重复堆砌码表。
> - **权威版本提醒**：CDISC 受控术语（Controlled Terminology, CT）由 CDISC Controlled Terminology Team 协同 **NCI EVS（Enterprise Vocabulary Services）** 按季度维护与发布（参见 IG 3.4 Appendix C，PDF p.448）：
>   - CDISC 官方页：`https://www.cdisc.org/standards/terminology/controlled-terminology`
>   - NCI EVS 检索页：`https://www.cdisc.org/standards/terminology/controlled-terminology`
> - **工程底线**：具体项目的允许值集合、单个术语的 Term NCI C-Code、Submission Value 与 Extensible 属性**必须以项目锁定的 NCI EVS CDISC CT 发布包为准**；本文档仅收录核心高频参考条目，切勿替代官方 CT 包校验。

返回：[[07_受控术语与编码]] ｜ 总索引：[[00_SDTM教程总索引]] ｜ 姊妹篇：[[CT_DM_国家与细分种族民族]]

---

## 0. 全库高频共享 Codelist 总览

| Codelist 名称 | 中文名称 | NCI C-Code | Extensible | 典型绑定变量 | 核心使用注意 |
|---|---|---|:---:|---|---|
| **`NY`** | 是否响应（No Yes Response） | `C66742` | **No** | `--PRESP`, `--OCCUR`, `AESER`, `--CLSIG`, `--LOBXFL` 等 | 封闭清单；变量长度固定为 `1`（仅 `NA` 场景为 `2`） [SDTM CT 2026-03-27 第 1152 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=1152) |
| **`ND`** | 未完成（Not Done） | `C66789` | **No** | `--STAT`（Findings 类、部分其他域） | 仅在**未完成/未执行**时填 `NOT DONE`；已完成则**留空** [SDTM CT 2026-03-27 第 1123 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=1123) |
| **`NRIND`** | 参考范围指示符 | `C78736` | Yes | `LBNRIND`, `VSNRIND`, `EGNRIND` 等 | 勿将 `H`/`L`/`CRITICAL` 等实验室原始简写直接入库 [SDTM CT 2026-03-27 第 1138 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=1138) |
| **`EVAL`** | 评估者（Evaluator） | `C78735` | Yes | `--EVAL`, `QEVAL`（`SUPP--`） | 区分研究者、独立评审、裁决委员会等评估角色 [SDTM CT 2026-03-27 第 572 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=572) |
| **`EPOCH`** | 试验阶段（Epoch） | `C99079` | Yes | `EPOCH`（**无域前缀**！）、`TA.EPOCH`, `SE` | 需与试验设计域 `TA`/`TE`/`SE` 的阶段命名严格一致 [SDTM CT 2026-03-27 第 558 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=558) |
| **`STENRF`** | 相对参考期/时点关系 | `C66728` | **No** | `--STRF`, `--ENRF`, `--STRTPT`, `--ENRTPT` | **v3.4 强调区间变量与时点变量允许值严格互斥**；用 `UNKNOWN` [SDTM CT 2026-03-27 第 1568 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=1568) |
| **`LAT`** | 侧别（Laterality） | `C99073` | Yes | `--LAT` | 常见解剖/病灶/标本侧别限定 [SDTM CT 2026-03-27 第 880 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=880) |
| **`DIR`** | 方向（Directionality） | `C99074` | Yes | `--DIR` | 常见解剖方位限定 [SDTM CT 2026-03-27 第 441 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=441) |
| **`PORTOT`** | 部分/整体（Portion/Totality） | `C99075` | Yes | `--PORTOT` | 描述解剖部位或标本是整体、单一还是局部节段 [SDTM CT 2026-03-27 第 1307 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=1307) |
| **`LOC`** | 解剖部位（Anatomical Location） | `C74456` | Yes | `--LOC` | 规模庞大，本篇按系统分组列出高频参考条目 [SDTM CT 2026-03-27 第 967 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=967) |
| **`UNIT`** | 计量单位（Unit） | `C71620` | Yes | `--ORRESU`, `--STRESU`, `--DOSU` 等（按变量实际绑定的码表取值） | **严格区分大小写**（`mg` ≠ `MG`、`mL` ≠ `ml`） [SDTM CT 2026-03-27 第 1647 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=1647) |

> [!note] 关于 Term 级 C-Code 与 Codelist 级 C-Code
> 本库表格已核验并固定标注 **Codelist 级 NCI C-Code**（Define-XML 中写入 `<Alias Context="nci:ExtCodeID" Name="..."/>`）。单个术语的 Term NCI C-Code 及完整最新术语集合随季度 CT 包动态新增或修订，实际构建 Define-XML 时请直接从项目锁定的 NCI EVS 官方 Excel/ODM 包导入。

---

## 1. `NY` — 是否响应（No Yes Response）

| 属性 | 值 |
|---|---|
| Codelist Name | `NY` |
| NCI C-Code | `C66742` |
| Extensible | **No**（封闭代码表） |
| 适用场景 | 各类标志位（Flag）、预设事件/干预发生状态、严重不良事件各项条件等 |

| Submission Value | Decode | 中文释义 | 使用注意 |
|---|---|---|---|
| `Y` | Yes | 是 | 常规 Y/N 变量应与 `N` 成对完整填写 |
| `N` | No | 否 | 不可留空替代 `"N"`（除非属单选框/仅填 `"Y"` 的标志位） |
| `U` | Unknown | 未知 | 仅在方案/CRF 明确收集“未知”且 IG 允许时使用（IG 3.4 §4.3.7） |
| `NA` | Not Applicable | 不适用 | 仅在明确收集“不适用”且 IG 允许时使用（长度需设为 `2`） |

> [!warning] 子集声明与长度规则（IG 3.4 §4.3.3 & §4.3.7）
> - **`--PRESP`（预设标志）**：虽在规范表中关联 `(NY)`，但**仅允许 `"Y"`**（不得填 `"N"`），Define-XML 中应声明仅含 `Y` 的子集 Codelist。
> - **`--LOBXFL`（首次暴露前最后一次观察标志）**、`AETRTEM` 等仅需标识阳性记录的派生/单选标志：允许仅填 **`"Y"`**，其余留空（长度固定 `1`）。
> - **`AESER`、`--OCCUR`、`--CLSIG` 等双向问题**：应同时填充 `"Y"` 与 `"N"`（仅在确实缺失/未收集时留空），避免审阅者无法区分“否”与“缺失”。

---

## 2. `ND` — 未完成（Not Done）

| 属性 | 值 |
|---|---|
| Codelist Name | `ND` |
| NCI C-Code | `C66789` |
| Extensible | **No**（封闭代码表） |
| 适用场景 | Findings 类及部分其他域的 `--STAT`（Completion Status）变量 |

| Submission Value | Decode | 中文释义 | 使用注意 |
|---|---|---|---|
| `NOT DONE` | Not Done | 未完成 / 未执行 | 当某项检查或操作未执行时，`--STAT = "NOT DONE"`，原因放 `--REASND`，结果 `--ORRES`/`--STRESC`/`--STRESN` 留空 |

> [!tip] 典型防错
> - **切勿填 `"DONE"` 或 `"COMPLETED"`！** 如果检查已完成，**`--STAT` 必须留空**。
> - 明确记录整组未做时，可逐项提交或用 `--TESTCD` 的 `--ALL` 代码汇总一行，填 `--STAT="NOT DONE"`。例如整次访视生命体征未测可用 `VSTESTCD="VSALL"`。见 IG 3.4 §4.5.1.2 和 §4.5.1.3 例 3，以及 [[05_变量命名与派生规则]]。
> - 注意区分 `ND` 与 `C66789` 中的完整拼写：是带空格的 **`NOT DONE`**（长度 8），不是 `NOTDONE` 或 `ND`。

---

## 3. `NRIND` — 参考范围指示符（Reference Range Indicator）

| 属性 | 值 |
|---|---|
| Codelist Name | `NRIND` |
| NCI C-Code | `C78736` |
| Extensible | **Yes**（可扩展） |
| 适用场景 | `LB.LBNRIND`、`VS.VSNRIND`、`EG.EGNRIND` 等（配合 `--STNRLO`、`--STNRHI` 使用） |

| Submission Value | Decode | 中文释义 | 使用注意 |
|---|---|---|---|
| `NORMAL` | Normal | 正常 | 结果落在标准参考区间内（通常含上下界） |
| `ABNORMAL` | Abnormal | 异常 | 仅知异常但无高低方向时使用（如定性尿蛋白阳性、心电图异常） |
| `LOW` | Low | 偏低 | 结果低于标准参考范围下限 `--STNRLO` |
| `HIGH` | High | 偏高 | 结果高于标准参考范围上限 `--STNRHI` |

> [!warning] 常见非标准值误用
> - **`CRITICAL`、`CRITICAL HIGH`、`CRITICAL LOW`、`UNDETERMINED`、`BORDERLINE`、`H`、`L`、`N`、`ABN` 均不在标准 `NRIND` 初始清单中！**
> - 若源实验室数据提供危急值标记（如 `HH`/`LL`），标准做法是：`LBNRIND` 映射为 `HIGH`/`LOW`；如需保留原始危急值分级或临床显著性，分别放入 `SUPPLB` 或标准变量 `LBCLSIG` / `LBTOXGR`。
> - 因 `NRIND` 为 `Extensible = Yes`，若项目确实需要扩展新值，必须在 Define-XML 中明确标记 `def:ExtendedValue="Yes"` 并在 `cSDRG` 中说明。

---

## 4. `EVAL` — 评估者（Evaluator）

| 属性 | 值 |
|---|---|
| Codelist Name | `EVAL` |
| NCI C-Code | `C78735` |
| Extensible | **Yes**（可扩展） |
| 适用场景 | `--EVAL`（如 `TU.TUEVAL`、`TR.TREVAL`、`RS.RSEVAL`、`EG.EGEVAL`）及 `SUPP--.QEVAL` |

| Submission Value | Decode | 中文释义 | 使用注意 |
|---|---|---|---|
| `INVESTIGATOR` | Investigator | 研究者 | 最常见临床中心评估角色（多评价者时与独立评审区分） |
| `INDEPENDENT ASSESSOR` | Independent Assessor | 独立评估者 / BICR | 常用于肿瘤影像盲态独立中心阅片（BICR）或独立评分员 |
| `ADJUDICATION COMMITTEE` | Adjudication Committee | 裁决委员会 | 外部终点裁决委员会（CEC/EAC）的统一判定 |
| `RADIOLOGIST` | Radiologist | 影像科医师 | 具体专科阅片人角色（以锁定 CT 版本确认是否收录） |
| `PATHOLOGIST` | Pathologist | 病理科医师 | 组织病理学评估角色（以锁定 CT 版本确认是否收录） |
| `SPONSOR` | Sponsor | 申办方 | 由申办方医学或数据审阅做出的评估/判定（常见于 `QEVAL`） |

> [!note] 多评价者与 `SUPP--` 的配合
> 在 `SUPP--` 中，`QEVAL` 用于标明“该补充属性是谁判定的”（例如研究者评估的临床意义 vs 申办方医学派生的判定），常用 `INVESTIGATOR` 或 `SPONSOR`；当某域同时存在多方评估时（如 `EG` 同时有中心阅片与研究者评估），须确保 `--EVAL` 与 `--EVALID`（如 `RADIOLOGIST 1`）能唯一区分记录，避免关键键冲突。

---

## 5. `EPOCH` — 试验阶段（Epoch）

| 属性 | 值 |
|---|---|
| Codelist Name | `EPOCH` |
| NCI C-Code | `C99079` |
| Extensible | **Yes**（可扩展） |
| 适用场景 | **`EPOCH`**（⚠️ **无域前缀**，绝非 `--EPOCH`！），贯穿 `TA`、`SE`、`SV` 及各类观察域 |

| Submission Value | Decode | 中文释义 | 使用注意 |
|---|---|---|---|
| `SCREENING` | Screening | 筛选期 | 知情同意至首次给药/随机前（视方案定义） |
| `RUN-IN` | Run-in | 导入期 | 正式治疗前的导入/洗脱准备阶段 |
| `TREATMENT` | Treatment | 治疗期 | 通用治疗阶段名称 |
| `BLINDED TREATMENT` | Blinded Treatment | 盲态治疗期 | 含盲态/开放两阶段设计时更精确区分 |
| `OPEN LABEL TREATMENT` | Open Label Treatment | 开放标签治疗期 | ⚠️ 注意中间是**空格**，无连字符 |
| `FOLLOW-UP` | Follow-up | 随访期 | ⚠️ 注意中间有**连字符**（`FOLLOW-UP`） |

> [!tip] 跨表一致性检查
> `EPOCH` 为 `Extensible = Yes`（如可依方案扩展 `LONG-TERM FOLLOW-UP`、`WASHOUT`、`SAFETY FOLLOW-UP` 等，具体先核对锁定 CT 是否已收录），但**全研究所有域使用的 `EPOCH` 值必须与 [[TA_试验臂]]、`SE` 中定义的试验阶段名称逐字一致**，否则 P21 会报跨表不一致错误。

---

## 6. `STENRF` — 相对参考期/时点关系（Relation to Reference Period）

| 属性 | 值 |
|---|---|
| Codelist Name | `STENRF` |
| NCI C-Code | `C66728` |
| Extensible | **No**（封闭代码表） |
| 适用场景 | `--STRF`、`--ENRF`、`--STRTPT`、`--ENRTPT`（常见于 `AE`, `CM`, `MH`, `PR`, `SU`, `AG`, `CE`, `HO`, `RS` 等） |

| Submission Value | Decode | 中文释义 | 区间变量 `--STRF`/`--ENRF` | 时点变量 `--STRTPT`/`--ENRTPT` |
|---|---|---|:---:|:---:|
| `BEFORE` | Before | 在……之前 | ✅ 允许 | ✅ 允许（`--STRTPT` / `--ENRTPT`） |
| `COINCIDENT` | Coincident | 与……同时发生 | ❌ **禁止** | ✅ 允许（`--STRTPT` / `--ENRTPT`） |
| `DURING` | During | 在……期间 | ✅ 允许 | ❌ **禁止** |
| `DURING/AFTER` | During/After | 期间至之后 | ✅ 允许 | ❌ **禁止** |
| `BEFORE/DURING` | Before/During | 之前至期间 | IG 3.4 第 43 页未列为允许值 | ❌ **禁止** |
| `AFTER` | After | 在……之后 | ✅ 允许（`--STRF` 罕见） | ⚠️ 仅当参考时点早于收集日时允许 |
| `ONGOING` | Ongoing | 持续中（未结束） | ❌ **禁止** | ✅ 仅允许用于 **`--ENRTPT`** |
| `UNKNOWN` | Unknown | 未知 | ✅ 允许 | ✅ 允许 |

> [!warning] SDTMIG v3.4 两大高频必踩陷阱（IG 3.4 PDF p.43–44）
> 1. **`UNKNOWN` vs `U`**：在 NCI 概念体系中 `Unknown`（`C17998`）在 `(NY)` 代码表中 Submission Value 为 `U`；但在 **SDTMIG v3.4 的 `(STENRF)`（`C66728`）规则与示例中，明确要求使用全拼 `"UNKNOWN"`**（**不要**误写成 `"U"`）。
> 2. **先确定参照对象，再选择变量和值。**
>    - `--STRF`、`--ENRF` 以 `RFSTDTC` 至 `RFENDTC` 为参照，不填 `COINCIDENT` 或 `ONGOING`。已知事件在参考期前和期间均未结束，可用 `--ENRF=AFTER`。仅知某次评估仍持续时，使用 `--ENRTPT=ONGOING` 并在 `--ENTPT` 指明评估时点。
>    - `--STRTPT` / `--ENRTPT` 描述相对**某个具体参考时间点**（`--STTPT` / `--ENTPT`）的关系：**严禁填写 `DURING` 或 `DURING/AFTER`**！

---

## 7. `LAT` — 侧别（Laterality）

| 属性 | 值 |
|---|---|
| Codelist Name | `LAT` |
| NCI C-Code | `C99073` |
| Extensible | **Yes**（可扩展） |
| 适用场景 | `--LAT`（如 `AE`, `CM`, `PR`, `PE`, `MI`, `TU`, `TR`, `EG`, `VS` 等域） |

| Submission Value | Decode | 中文释义 | 使用注意 |
|---|---|---|---|
| `LEFT` | Left | 左侧 | 成对器官/肢体/注射部位的左侧 |
| `RIGHT` | Right | 右侧 | 成对器官/肢体/注射部位的右侧 |
| `BILATERAL` | Bilateral | 双侧 | 同时累及左右两侧 |
| `UNILATERAL` | Unilateral | 单侧 | 明确为单侧但未指明左或右 |
| `CONTRALATERAL` | Contralateral | 对侧 | 相对参照病灶/部位的对侧 |
| `IPSILATERAL` | Ipsilateral | 同侧 | 相对参照病灶/部位的同侧 |
| `LATERAL` | Lateral | 外侧 | 远离中线一侧（注意勿与 `DIR` 混淆使用） |

---

## 8. `DIR` — 方向（Directionality）

| 属性 | 值 |
|---|---|
| Codelist Name | `DIR` |
| NCI C-Code | `C99074` |
| Extensible | **Yes**（可扩展） |
| 适用场景 | `--DIR`（解剖位置、肿瘤病灶、活检或操作方向限定） |

| Submission Value | Decode | 中文释义 | 使用注意 |
|---|---|---|---|
| `ANTERIOR` | Anterior | 前侧 / 腹侧 | 身体或器官前方 |
| `POSTERIOR` | Posterior | 后侧 / 背侧 | 身体或器官后方 |
| `SUPERIOR` | Superior | 上方 | 靠近头侧 |
| `INFERIOR` | Inferior | 下方 | 靠近足侧 |
| `UPPER` | Upper | 上部 | 如上叶、上肢（常与解剖词搭配） |
| `LOWER` | Lower | 下部 | 如下叶、下肢 |
| `PROXIMAL` | Proximal | 近端 | 靠近躯干或附着点 |
| `DISTAL` | Distal | 远端 | 远离躯干或附着点 |
| `MEDIAL` | Medial | 内侧 | 靠近身体中线 |
| `LATERAL` | Lateral | 外侧 | 远离身体中线 |

---

## 9. `PORTOT` — 部分/整体（Portion or Totality）

| 属性 | 值 |
|---|---|
| Codelist Name | `PORTOT` |
| NCI C-Code | `C99075` |
| Extensible | **Yes**（可扩展） |
| 适用场景 | `--PORTOT`（与 `--LOC`、`--LAT`、`--DIR` 组合精细描述解剖部位或标本范围） |

| Submission Value | Decode | 中文释义 | 使用注意 |
|---|---|---|---|
| `ENTIRE` | Entire | 整体 / 全部 | 整个器官或全部区域 |
| `SINGLE` | Single | 单个 / 单一 | 单个病灶/结构 |
| `MULTIPLE` | Multiple | 多个 | 多个病灶/结构 |
| `SEGMENT` | Segment | 节段 / 分段 | 器官或血管的某一节段（如肝段、肺段） |

> [!note] 完整列表提示
> `PORTOT`（`C99075`）为可扩展代码表，官方 NCI EVS 还包括部分特殊形态/分布词（如局部、部分等）。若项目涉及复杂病理/肿瘤解剖描述，请直接检索锁定版 NCI EVS CDISC CT 包中的 `C99075` 表。

---

## 10. `LOC` — 常用解剖部位（Anatomical Location）

| 属性 | 值 |
|---|---|
| Codelist Name | `LOC` |
| NCI C-Code | `C74456` |
| Extensible | **Yes**（可扩展） |
| 适用场景 | `--LOC`（`VS.VSLOC`、`EX.EXLOC`、`CM.CMLOC`、`PR.PRLOC`、`TU.TULOC`、`PE.PELOC`、`LB.LBLOC` 等） |

> 以下按人体系统整理临床试验高频解剖部位 Submission Value 供快速查阅；具体是否包含细分血管/淋巴结/器官亚区**以项目锁定 NCI EVS `C74456` 全量表为准**。

| 解剖系统 / 分类 | 常见 Submission Value（示例） | 对应中文参考 | 典型使用域 |
|---|---|---|---|
| **头颈 / 感官** | `HEAD`, `NECK`, `EYE`, `EAR`, `NOSE`, `THROAT`, `ORAL CAVITY`, `BRAIN` | 头、颈、眼、耳、鼻、咽喉、口腔、脑 | `AE`, `PE`, `TU`, `PR` |
| **胸部 / 心血管** | `CHEST`, `LUNG`, `HEART`, `BREAST`, `MEDIASTINUM`, `PLEURA`, `AORTA` | 胸、肺、心、乳腺、纵隔、胸膜、主动脉 | `TU`, `TR`, `PR`, `PE` |
| **腹盆 / 消化泌尿** | `ABDOMEN`, `LIVER`, `STOMACH`, `COLON`, `RECTUM`, `PANCREAS`, `SPLEEN`, `KIDNEY`, `BLADDER`, `PROSTATE`, `UTERUS`, `OVARY`, `PELVIS` | 腹、肝、胃、结肠、直肠、胰腺、脾、肾、膀胱、前列腺、子宫、卵巢、盆腔 | `TU`, `TR`, `PR`, `MI` |
| **四肢 / 骨骼肌肉** | `ARM`, `FOREARM`, `UPPER ARM`, `HAND`, `LEG`, `THIGH`, `KNEE`, `FOOT`, `AXILLA`, `ABDOMINAL WALL`, `BACK`, `BONE`, `SPINE` | 上肢、前臂、上臂、手、腿、大腿、膝、足、腋窝、腹壁、背、骨、脊柱 | `VS`, `EX`, `PR`, `TU` |
| **体表 / 给药相关** | `SKIN`, `SUBCUTANEOUS TISSUE`, `VEIN`, `ARTERY`, `ANTECUBITAL FOSSA`, `BUTTOCK` | 皮肤、皮下组织、静脉、动脉、肘前窝、臀部 | `EX`, `CM`, `LB`, `VS` |
| **造血 / 淋巴免疫** | `LYMPH NODE`, `BONE MARROW`, `BLOOD` | 淋巴结、骨髓、血液 | `TU`, `MI`, `LB`, `PR` |

> [!tip] 拆解原则：不要把侧别和方向塞进 `--LOC`
> 遇到“右肺上叶”“左上臂”等复合表述时，优先按 SDTM 维度拆分：
> - **“左上臂”**：`--LOC = "UPPER ARM"`、`--LAT = "LEFT"`（而不是自造 `"LEFT UPPER ARM"`）。
> - **“右肺上叶”**：`--LOC = "LUNG"`、`--LAT = "RIGHT"`、`--DIR = "UPPER"`（或项目约定映射至对应标准解剖词）。

---

## 11. `UNIT` — 高频计量单位（Unit）

| 属性 | 值 |
|---|---|
| Codelist Name | `UNIT` |
| NCI C-Code | `C71620` |
| Extensible | **Yes**（可扩展） |
| 适用场景 | `LBORRESU`、`LBSTRESU`、`EGSTRESU` 等。`DM.AGEU` 用 AGEU，药代和生命体征单位分别核对 PKUNIT、VSRESU 等专用表。 |

> [!warning] 单位大小写与符号致命陷阱
> `UNIT` 代码表是**绝对大小写敏感**的，且必须使用标准英文 ASCII 符号（**严禁使用全角字符、中文单位如“毫克”“次/分”或非标准希腊字母乱码**）：
> - `mg` ✅ vs `MG` ❌（`MG` 可能代表其他含义或报错）
> - `mL` ✅ vs `ml` / `ML` ❌
> - 区分码表和量纲。2026-09-25 的 UNIT 中，`mg/mL` 的等价提交单位为 `g/L`，`ug/mL` 对应 `mg/L`。PKUNIT 则收录 `mg/mL`、`ug/mL`。先确认变量绑定与换算关系，再确定大小写和数值。 [SDTM CT 2026-09-25 第 1668 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-09-25.pdf#page=1668)
> - 实验室原始单位 `mIU/mL` 与 `IU/L` 等量，换成 `mIU/L` 需乘 1000。`cells/uL` 与 `10^6/L`、`10^3/uL` 与 `10^9/L` 分别等量，需确认所计对象相同。

| 单位类别 | 常见 Submission Value | 中文含义 | 典型使用域 / 变量 |
|---|---|---|---|
| **质量 / 剂量** | `kg`, `g`, `mg`, `ug`, `ng`, `pg`, `IU`, `U`, `mmol` | 千克、克、毫克、微克、纳克、皮克、国际单位、单位、毫摩尔 | `EX`/`CM`（剂量） |
| **体积** | `L`, `dL`, `mL`, `uL` | 升、分升、毫升、微升 | `EX`/`CM`、`LB` |
| **浓度 / 比例** | `g/L`, `g/dL`, `mg/L`, `mg/dL`, `mmol/L`, `umol/L`, `mIU/L`, `%` | 各类质量/摩尔/活性浓度及百分比 | `LB` |
| **细胞计数** | `10^9/L`, `10^12/L`, `10^6/L` | 血液学/细胞计数常用单位（以 CT 实际符号写法为准） | `LB`（血常规） |
| **酶活性** | `U/L`, `IU/L`, `U/mL` | 肝酶/血清酶活性单位 | `LB`（ALT/AST/ALP 等） |
| **心电间期** | `ms`、`s` | EG 的时间单位按 UNIT。VS 结果单位另查 VSRESU（C66770），例如 `mmHg`、`beats/min`、`C`、`F`，见 [SDTM CT 2026-03-27 第 1688 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=1688)。 | `EG` |
| **时间 / 频率** | `HOURS`, `min`, `s`, `ms` | 秒和毫秒用 `s`、`ms`。年龄单位参见下方 AGEU。 | `EX`, `CM`, `EG` |

> [!note] 单位换算防错联动
> - `LBORRESU` 保存实验室**原始报告单位**；`LBSTRESU` 保存项目统一换算后的**标准化单位**（例如将 `g/dL` 统一换算为 `g/L`）。
> - `DM.AGEU` 对应专门的 **`AGEU`（`C66781`，Extensible = No）** 代码表（复数形式 `YEARS`/`MONTHS`/`WEEKS`/`DAYS`/`HOURS`），不要与通用 `UNIT`（`C71620`）混挂！

---

## 相关笔记

- [[07_受控术语与编码]]（主文档）
- [[CT_DM_国家与细分种族民族]]（姊妹 CT 库：`COUNTRY` / `RACEC` / 中国民族）
- [[05_变量命名与派生规则]]（变量长度、ASCII 与 `--STAT`/`--REASND` 规则）
- [[06_日期时间与ISO8601]]（参考期与相对时间点规则）
- [[09_DefineXML与Pinnacle21]]（Codelist 声明、`def:ExtendedValue` 与 P21 报错排查）
- [[AE_不良事件]]
- [[CM_合并用药]]
- [[LB_实验室检查]]
- [[VS_生命体征]]
- [[TS_试验汇总]]
- [[00_SDTM教程总索引]]
