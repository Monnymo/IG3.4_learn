---
title: CT_事件类_AE与DS受控术语
tags:
  - SDTM
  - SDTMIG34
  - CT
  - Events
  - AE
  - DS
  - 受控术语
category: 受控术语库
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
related:
  - "[[AE_不良事件]]"
  - "[[DS_处置]]"
  - "[[07_受控术语与编码]]"
  - "[[SUPP_补充限定]]"
  - "[[00_SDTM教程总索引]]"
created: 2026-12-20
updated: 2026-12-20
---

# CT_事件类：AE 与 DS 受控术语库

> 取值原则 [IG 第 36 页](../../SDTMIG_v3.4.pdf#page=36) · [SDTM CT 2026-03-27 第 1 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=1) · [来源索引](../../SDTMIG_v3.4_来源索引.md) · [三版 CT 逐行对照](../../SDTMIG_v3.4_来源文件/代码表逐行出处.md)
> 未单列版本的补充查表链接以 2026-03-27 为参照。项目示例、译名与换算须按实际来源核对。

> [!summary] 使用说明
> - 本文档是 [[AE_不良事件]] 与 [[DS_处置]] 的配套受控术语（CDISC/NCI EVS Controlled Terminology）参考手册，集中维护两域绑定的全部核心代码表、Submission Value、NCI 概念代码与变量级约束。
> - **权威版本提醒**：具体项目**必须**以项目锁定的 **CDISC SDTM Controlled Terminology 发布版本**（NCI EVS: `https://www.cdisc.org/standards/terminology/controlled-terminology`）及目标监管机构最新 **Technical Conformance Guide (TCG)**（FDA / NMPA / PMDA / EMA）为准。
> - Excel 可直接复制粘贴的配套模板：[AE_DS_CodeLists_IG34.csv](../11_Spec模板库/AE_DS_CodeLists_IG34.csv)（UTF-8 with BOM）。

返回：[[AE_不良事件]] ｜ [[DS_处置]] ｜ 总索引：[[00_SDTM教程总索引]] ｜ 基础：[[07_受控术语与编码]]

---

## 1. AE 与 DS 核心代码表总览

| # | Codelist Name | NCI Code | Extensible | 绑定域与变量 | 说明 |
|---:|---|---|---|---|---|
| 1 | `DOMAIN` | `C66734` | **Yes** | `AE.DOMAIN`、`DS.DOMAIN` | 分别固定取 `AE` / `DS` [SDTM CT 2026-03-27 第 449 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=449) |
| 2 | `AESEV` | `C66769` | **No**（封闭） | `AE.AESEV` | 不良事件严重程度/强度（3 项） [SDTM CT 2026-03-27 第 81 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=81) |
| 3 | `OUT` | `C66768` | **No**（封闭） | `AE.AEOUT` | 事件结局（6 项） [SDTM CT 2026-03-27 第 1203 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=1203) |
| 4 | `ACN` | `C66767` | **No**（封闭） | `AE.AEACN` | 对试验治疗采取的行动（8 项） [SDTM CT 2026-03-27 第 36 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=36) |
| 5 | `DEACNDEV` | `C111110` | **Yes**（可扩展） | `AE.AEACNDEV` | **v3.4 新增变量**，对器械采取的行动 [SDTM CT 2026-03-27 第 433 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=433) |
| 6 | `NY` | `C66742` | **No**（封闭） | `AE` 共 13 个 `(NY)` 变量 | 见第 2.5 节子集硬约束表 [SDTM CT 2026-03-27 第 1152 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=1152) |
| 7 | `LOC` | `C74456` | **Yes**（可扩展） | `AE.AELOC` | 解剖部位（常用高频子集） [SDTM CT 2026-03-27 第 967 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=967) |
| 8 | `EPOCH` | `C99079` | **Yes**（可扩展） | `AE.EPOCH`、`DS.EPOCH` | 须同时存在于 `TA.EPOCH` [SDTM CT 2026-03-27 第 558 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=558) |
| 9 | `STENRF` | `C66728` | **No**（封闭） | `AE.AEENRF`、`AE.AEENRTPT` | 相对参考期/参考点位置（注意变量级子集限制） [SDTM CT 2026-03-27 第 1568 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=1568) |
| 10 | `DSCAT` | `C74558` | **No**（封闭） | `DS.DSCAT` | 处置记录三大类别 [SDTM CT 2026-03-27 第 467 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=467) |
| 11 | `NCOMPLT` | `C66727` | **Yes**（可扩展） | `DS.DSDECOD`（`DISPOSITION EVENT`） | 完成状态/未完成原因 [SDTM CT 2026-03-27 第 1122 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=1122) |
| 12 | `PROTMLST` | `C114118` | **Yes**（可扩展） | `DS.DSDECOD`（`PROTOCOL MILESTONE`） | 方案里程碑术语 [SDTM CT 2026-03-27 第 1353 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=1353) |
| 13 | `OTHEVENT` | `C150811` | **Yes**（可扩展） | `DS.DSDECOD`（`OTHER EVENT`） | 其他重要事件（如 `TREATMENT UNBLINDED`） [SDTM CT 2026-03-27 第 1202 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=1202) |
| 14 | `DSSCAT` | —（参考官方表） | **Yes** | `DS.DSSCAT` | `STUDY PARTICIPATION` / `STUDY TREATMENT` / 药名 |

---

## 2. AE（不良事件）受控术语详表

### 2.1 `(AESEV)` — 严重程度/强度（`C66769`，Extensible = **No**）

| Submission Value | Decode | 中文含义 | 避坑提醒 |
|---|---|---|---|
| `MILD` | Mild | 轻度 | 封闭代码表，仅表示强度/程度 |
| `MODERATE` | Moderate | 中度 | 不可填 `MEDIUM` |
| `SEVERE` | Severe | 重度 | ⚠️ **不等于 SAE（`AESER = Y`）**；不可填 CTCAE `Grade 3` |

### 2.2 `(OUT)` — 事件结局（`C66768`，Extensible = **No**）

> 变量名是 `AEOUT`，但绑定的官方 Codelist Submission Value 是 **`OUT`**（无 `AE` 前缀）。

| Submission Value | Decode | 中文含义 | 联动与避坑提醒 |
|---|---|---|---|
| `RECOVERED/RESOLVED` | Recovered/Resolved | 痊愈/缓解 | 通常有完整 `AEENDTC` |
| `RECOVERING/RESOLVING` | Recovering/Resolving | 好转/缓解中 | 单凭结局不能判定结束相对时间，须另查评估时点及参考期。 |
| `NOT RECOVERED/NOT RESOLVED` | Not Recovered/Not Resolved | 未痊愈/未缓解 | 单凭结局不能判定结束相对时间，须另查评估时点及参考期。 |
| `RECOVERED/RESOLVED WITH SEQUELAE` | Recovered/Resolved with Sequelae | 痊愈但有后遗症 | ⚠️ 官方拼写是 **`SEQUELAE`（单 `L`）**；IG 3.4 Example 5 误印为 `SEQUELLAE` |
| `FATAL` | Fatal | 致命/死亡 | 须与 `AESDTH = Y`、`DS.DSDECOD = DEATH`、`DM.DTHDTC`/`DTHFL = Y` 一致 |
| `UNKNOWN` | Unknown | 未知 | 无法判定结局 |

### 2.3 `(ACN)` — 对试验治疗采取的行动（`C66767`，Extensible = **No**）

| Submission Value | Decode | 中文含义 | 适用说明与避坑 |
|---|---|---|---|
| `DOSE NOT CHANGED` | Dose Not Changed | 剂量未改变 | 维持原计划剂量继续用药 |
| `DOSE REDUCED` | Dose Reduced | 剂量减少 | 下调给药剂量 |
| `DOSE INCREASED` | Dose Increased | 剂量增加 | 上调给药剂量 |
| `DOSE RATE REDUCED` | Dose Rate Reduced | 给药速率降低 | 如减慢静脉输注速率（部分项目易漏） |
| `DRUG INTERRUPTED` | Drug Interrupted | 暂停用药 | 暂时停药（计划/可能恢复），勿与永久停药混淆 |
| `DRUG WITHDRAWN` | Drug Withdrawn | 永久停药 | ⚠️ 勿自造 `DRUG STOPPED` |
| `NOT APPLICABLE` | Not Applicable | 不适用 | 如给药前事件、受试者尚未用药 |
| `UNKNOWN` | Unknown | 未知 | 无法获知对试验药采取的行动 |

> [!important] Assumption 6 三分流原则
> - 对**试验治疗**的动作 → `AE.AEACN`（封闭 `(ACN)`）；
> - 对**器械**的动作 → `AE.AEACNDEV`（可扩展 `(DEACNDEV)`）；
> - 与药物剂量和器械**无关**的其他动作 → `AE.AEACNOTH`（自由文本，如揭盲、通知全科医生）。
> - 若给了合并治疗/其他处置 → `AE.AECONTRT = Y`，具体药物/操作放 [[CM_合并用药]] / [[PR_操作与程序]] 并用 [[RELREC_记录关系]] 关联。

### 2.4 `(DEACNDEV)` — 对器械采取的行动（`C111110`，Extensible = **Yes**）

SDTMIG v3.4 新增 `AEACNDEV` 绑定此代码表（来自 SDTMIG-MD 体系，**可扩展**）：

| Submission Value（NCI EVS 基线示例） | NCI Term Code | Decode | 中文含义 |
|---|---|---|---|
| `CALIBRATION` | `C69187` | Calibration | 校准 |
| `REMOVAL` | `C61575` | Removal | 移除/取出 |
| `REPROGRAMMING` | `C111306` | Reprogramming | 重新编程 |

> [!note] 与 IG 3.4 Example 5 & 6 演示值的区别
> `DEACNDEV` 是 **Extensible = Yes**（可扩展）代码表。IG 3.4 Example 5（p.142）演示了 `NONE`、`REMOVED`，Example 6（p.142）演示了 `SENSOR REPOSITIONED`、`SENSOR REPLACED AND REPOSITIONED`。实际项目中应优先匹配项目锁定 CDISC CT Excel 中的官方 Submission Value（如 `REMOVAL`），确无对应项时方可扩展并在 **Define-XML** 中标注 `def:ExtendedValue="Yes"`。

### 2.5 `(NY)` 子集约束（`C66742`，Extensible = **No**）

`(NY)` 全表含 `Y`、`N`、`U`、`NA` 四项，但在 `AE` 域各变量上的允许范围**收紧**如下：

| AE 变量 | 允许值 | 变量说明与约束 |
|---|---|---|
| `AEPRESP` | **`Y` 或空** | ⚠️ 严禁填 `N`；`Y` = 预先列出（征集性），自发自由文本报告留空 |
| `AESER` | **`Y` / `N`** | Core = **Exp**（非 Req）；是否严重不良事件总闸门 |
| `AESDTH`, `AESLIFE`, `AESHOSP`, `AESDISAB`, `AESCONG`, `AESMIE` | **`Y` / `N`（或空）** | ICH E2A 六大 SAE 标准；若在 `AESER=Y` 后“勾选适用项”，`AESER=N` 时可全空 |
| `AESCAN`, `AESOD` | **`Y` / `N`（或空）** | 历史遗留 SAE 标准（**不属于** ICH E2A/E2B） |
| `AESINTV` | **`Y` / `N`（或空）** | v3.4 新增；是否需医学/手术干预以防止永久损害（21 CFR 803.3(w)(3)） |
| `AEUNANT` | **`Y` / `N`（或空）** | v3.4 新增；非预期严重器械不良反应 UADE（21 CFR 812.3(s)），仅适用于 SAE 且存收集值 |
| `AECONTRT` | **`Y` / `N`（或空）** | 是否因事件给予合并或其他治疗 |

### 2.6 非强制 CT 的因果性参考（`AEREL` / `AERLDEV` / `AERLPRC` / `AERLPRT`）

| 变量 | 官方 CT 状态 | 常用术语参考 |
|---|---|---|
| `AE.AEREL` | `*`（无强制 CT，ICH E2A/E2B 示例） | `NOT RELATED`、`UNLIKELY RELATED`、`POSSIBLY RELATED`、`PROBABLY RELATED`、`RELATED`、`DEFINITELY NOT RELATED`（同一研究必须统一并写入 Define-XML） |
| `AE.AERLDEV`、`AERLPRC`、`AERLPRT` | `*`（EU 有指南，US 无强制 CT） | **EU MEDDEV 2.7/3**：`NOT RELATED`、`UNLIKELY`、`POSSIBLE`、`PROBABLE`、`CAUSAL RELATIONSHIP`；IG 3.4 Example 6 亦示范 **ISO 14155**（如 `CAUSAL`、`PROBABLE`） |

### 2.7 通用辅助代码表速查：`LOC`、`EPOCH`、`STENRF`

| Codelist | NCI Code | Extensible | 常用高频 Submission Value | 约束提示 |
|---|---|---|---|---|
| `LOC` | `C74456` | Yes | `ARM`、`LEG`、`HEAD`、`ABDOMEN`、`CHEST`、`BACK`、`HIP`、`ANKLE JOINT`、`INJECTION SITE` | 仅取项目锁定 CT 解剖部位词汇 |
| `EPOCH` | `C99079` | Yes | `SCREENING`、`RUN-IN`、`TREATMENT`、`TREATMENT 1`、`TREATMENT 2`、`WASHOUT`、`FOLLOW-UP` | 须与 `TA.EPOCH` 集合完全一致；按事件/处置开始日判断 |
| `STENRF` | `C66728` | No | `BEFORE`、`BEFORE/DURING`、`DURING`、`DURING/AFTER`、`AFTER`、`COINCIDENT`、`ONGOING`、`UNKNOWN` | ⚠️ 旧版 CT 曾用 `U`，SDTMIG v3.4 与现行 CT 统一用 `UNKNOWN`；见 IG Section 4.4.7：**`AEENRF` 仅允许 `BEFORE`/`DURING`/`AFTER` 等参考期相对值**（已知参考期前和期间均未结束才用 `AFTER`）；**`ONGOING` 仅用于 `AEENRTPT`** |

---

## 3. DS（处置）受控术语详表

### 3.1 `(DSCAT)` — 处置记录类别（`C74558`，Extensible = **No**）

| Submission Value | Decode | 中文含义 | `DSDECOD` 联动代码表 |
|---|---|---|---|
| `DISPOSITION EVENT` | Disposition Event | 处置事件 | **`NCOMPLT`（`C66727`）** |
| `PROTOCOL MILESTONE` | Protocol Milestone | 方案里程碑 | **`PROTMLST`（`C114118`）** |
| `OTHER EVENT` | Other Event | 其他事件 | **`OTHEVENT`（`C150811`）** / 申办方术语 |

### 3.2 `(NCOMPLT)` — 完成状态 / 未完成原因（`C66727`，Extensible = **Yes**）

> 下表收录 NCI EVS 官方常见高频项及对应概念代码（NCI Concept Code），全量条目请以项目锁定的 CDISC CT Excel 及 **`DS Codetable`** 为准。

| Submission Value | NCI Concept Code | Decode | 中文含义 | 常见使用与避坑说明 |
|---|---|---|---|---|
| `COMPLETED` | `C25250` | Completed | 完成 | 完成研究或某 Epoch/治疗；此时 `DSTERM` 也填 `COMPLETED` |
| `ADVERSE EVENT` | —（CT 既有项） | Adverse Event | 不良事件 | 因 AE 退出/停药；必要时配 `RELREC` 关联 `AE` |
| `DEATH` | —（CT 既有项） | Death | 死亡 | 须与 `DM.DTHDTC`/`DTHFL=Y`、`DD`、致死 `AE` 对齐 |
| `LOST TO FOLLOW-UP` | `C48227` | Lost to Follow-Up | 失访 | 联系不上受试者；注意与撤回知情区分 |
| `WITHDRAWAL BY SUBJECT` | `C49634` | Withdrawal by Subject | 受试者退出/撤回 | ⚠️ **现代 CT 首选提交值**；旧教程常用 `WITHDREW CONSENT`，请务必核对锁定 CT 版本 |
| `PHYSICIAN DECISION` | `C48250` | Physician Decision | 医生/研究者决定 | IG 3.4 Example 5 & 6 使用 |
| `PROTOCOL VIOLATION` | `C142185` | Protocol Violation | 违反方案 | IG 3.4 Example 1 & 2 使用（需与 `PROTOCOL DEVIATION` 按锁定版本区分） |
| `PROTOCOL DEVIATION` | `C50996` | Protocol Deviation | 方案偏离 | 仅表示“因偏离而终止”；偏离事件本身放 [[DV_方案偏离]] |
| `STUDY TERMINATED BY SPONSOR` | `C49632` | Study Terminated by Sponsor | 申办方终止研究 | 整项研究提前结束 |
| `SITE TERMINATED BY SPONSOR` | —（CT 既有项） | Site Terminated by Sponsor | 申办方终止中心 | 中心关闭导致受试者退出 |
| `SCREEN FAILURE` | `C49628` | Screen Failure | 筛选失败 | 筛败原因；须与 `DM.ARMNRS = SCREEN FAILURE` 及 [[IE_未满足入排标准]] 对齐 |
| `FAILURE TO MEET RANDOMIZATION CRITERIA` | —（CT 既有项） | Failure to Meet Randomization Criteria | 未达随机标准 | 核对锁定 CT 确切拼写 |
| `LACK OF EFFICACY` | `C48226` | Lack of Efficacy | 缺乏疗效 | 疗效不足导致终止 |
| `PROGRESSIVE DISEASE` | `C35571` | Progressive Disease | 疾病进展 | 肿瘤试验高频项（IG 3.4 Example 11 使用） |
| `NON-COMPLIANCE WITH STUDY DRUG` | `C49631` | Non-Compliance with Study Drug | 研究药物依从性不佳 | 未按方案规定用药 |
| `PREGNANCY` | `C191656` | Pregnancy | 妊娠 | 受试者本人妊娠（核对锁定 CT 版本） |
| `PARTNER PREGNANCY` | `C191340` | Partner Pregnancy | 伴侣妊娠 | 受试者伴侣妊娠（核对锁定 CT 版本） |
| `TECHNICAL PROBLEMS` | —（历史常用项） | Technical Problems | 技术问题 | 新版 CT 请核对是否改为 `LOGISTICAL PROBLEM`（`C176343`）等 |
| `OTHER` | 版本相关 | Other | 其他 | 2024-09-27 有此项，2026-09-25 未列。按锁定版本核对，优先记录具体原因。 [SDTM CT 2026-09-25 第 1144 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-09-25.pdf#page=1144) [SDTM CT 2024-09-27 第 1030 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2024-09-27.pdf#page=1030) |
| `UNKNOWN` | 扩展示例 | Unknown | 未知 | 2026-09-25 未列入 C66727。采用时核实依据并在 Define-XML 标注扩展。 [SDTM CT 2026-09-25 第 1144 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-09-25.pdf#page=1144) |

### 3.3 `(PROTMLST)` — 方案里程碑（`C114118`，Extensible = **Yes**）

| Submission Value | Decode | 中文含义 | 使用与勾稽提示 |
|---|---|---|---|
| `INFORMED CONSENT OBTAINED` | Informed Consent Obtained | 已获得知情同意 | 多次签署（重签/子研究）可多条；`DM.RFICDTC` 取**最早一条** |
| `RANDOMIZED` | Randomized | 已随机化 | 通常发生在首次治疗前，`EPOCH` 多为 `SCREENING` |
| `ENROLLED` | Enrolled | 已入组 | 2026-09-25 的 PROTMLST 未预置。先核实事件是否符合已有里程碑定义，确需扩展时标注 `def:ExtendedValue="Yes"`。 [SDTM CT 2026-09-25 第 1375 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-09-25.pdf#page=1375) |
| `SCREENED` | Screened | 已筛选 | 2026-09-25 的 PROTMLST 未预置。先核实事件是否符合已有里程碑定义，确需扩展时标注 `def:ExtendedValue="Yes"`。 [SDTM CT 2026-09-25 第 1375 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-09-25.pdf#page=1375) |
| `ASSIGNED` | Assigned | 已分配 | 2026-09-25 的 PROTMLST 未预置。先核实事件是否符合已有里程碑定义，确需扩展时标注 `def:ExtendedValue="Yes"`。 [SDTM CT 2026-09-25 第 1375 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-09-25.pdf#page=1375) |

### 3.4 `(OTHEVENT)` — 其他处置事件（`C150811`，Extensible = **Yes**）

| Submission Value | Decode | 中文含义 | 使用提示 |
|---|---|---|---|
| `TREATMENT UNBLINDED` | Treatment Unblinded | 治疗揭盲 | IG 3.4 Example 3 核心示例；**“维持盲态”不是事件，不建记录**；若记录原因，原因放 `DSTERM` |

### 3.5 `DS.DSSCAT` 常用取值与 `DS Codetable` 联动

| `DSCAT` | 推荐 `DSSCAT` | 说明 |
|---|---|---|
| `DISPOSITION EVENT` | `STUDY PARTICIPATION` | 研究参与层面（整项研究或某 Epoch 是否完成） |
| `DISPOSITION EVENT` | `STUDY TREATMENT` | 单药研究的治疗处置通用值 |
| `DISPOSITION EVENT` | `<具体药名>`（如 `LEVOFLOXACIN`、`DRUG1`） | 多药研究必须写具体药名，便于区分哪个药先停 |
| `PROTOCOL MILESTONE` / `OTHER EVENT` | 通常留空（如细分须遵循 CT） | IG Assumption 2c/2d：如使用须对齐额外受控术语 |

> [!tip] 官方 `DS Codetable`（SDTMIG v3.4 Assumption 2f 新增引用）
> CDISC 官方发布 `DS Codetable`（`https://www.cdisc.org/standards/terminology/controlled-terminology`），用于明确规定 **`DSCAT` 与 `DSSCAT`、`DSDECOD`（所属 codelist）之间的合法搭配关系**。写 Spec 与 P21 核查前务必对照当期版本。

---

## 相关笔记

- [[AE_不良事件]]（AE 主文档）
- [[DS_处置]]（DS 主文档）
- [[07_受控术语与编码]]
- [[SUPP_补充限定]]
- [[09_DefineXML与Pinnacle21]]
- [[00_SDTM教程总索引]]
