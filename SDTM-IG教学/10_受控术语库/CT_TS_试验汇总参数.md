---
title: CT_TS 试验汇总参数受控术语库
tags:
  - SDTM
  - SDTMIG34
  - CT
  - TS
  - 受控术语
  - TSPARMCD
  - TSPARM
  - NULLFLAV
category: 受控术语库
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
related:
  - "[[TS_试验汇总]]"
  - "[[TI_入排标准]]"
  - "[[07_受控术语与编码]]"
  - "[[CT_通用_基础受控术语]]"
  - "[[09_DefineXML与Pinnacle21]]"
  - "[[00_SDTM教程总索引]]"
created: 2026-12-20
updated: 2026-12-20
---

# CT_TS 试验汇总参数受控术语库

> 取值原则 [IG 第 36 页](../../SDTMIG_v3.4.pdf#page=36) · [SDTM CT 2026-03-27 第 1 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=1) · [来源索引](../../SDTMIG_v3.4_来源索引.md) · [三版 CT 逐行对照](../../SDTMIG_v3.4_来源文件/代码表逐行出处.md) · [规则及行号](../../SDTMIG_v3.4_来源文件/校验规则出处.md)
> 未单列版本的补充查表链接以 2026-03-27 为参照。项目示例、译名与换算须按实际来源核对。

> [!summary] 使用说明
> - 本文档是 [[TS_试验汇总]] 的配套受控术语与监管提交参考库。因 **SDTMIG v3.4 已正式移除旧版 `Appendix C1: Trial Summary Codes`**，所有 `TSPARMCD` / `TSPARM` 及其值域关联均已迁移至外部 **CDISC Controlled Terminology (NCI EVS)** 与 **CDISC TS Codetable**。
> - **适用范围**：
>   1. **核心 Codelist 索引**：`TSPARMCD`（`C66738`）、`TSPARM`（`C67152`）、`DICTNAM`（`C66788`）及各高频参数值代码表。
>   2. **FDA / 临床提交高频核心 `TSPARMCD` / `TSPARM` 清单**（46 个核心参数 + 常见 `TSVAL` / `TSVALCD` / `TSVCDREF` / 必填性提示 / FDA 检查点）。
>   3. **ISO 21090 `NullFlavor Enumeration`**（`TSVALNF` 完整 15 项层级表与常见 C-Code 误区辟谣）。
> - **Excel 可直接导入的模板**：[TS_CodeLists_IG34.csv](../11_Spec模板库/TS_CodeLists_IG34.csv)（UTF-8 with BOM）。
> - **权威版本提醒**：具体申报项目**必须**以项目锁定的 **CDISC CT 发布版本**（NCI EVS: `https://www.cdisc.org/standards/terminology/controlled-terminology`）以及目标监管机构最新 **Technical Conformance Guide (TCG)** 与 **FDA Data Standards Catalog** 为准。

返回：[[TS_试验汇总]] ｜ 总索引：[[00_SDTM教程总索引]] ｜ 基础：[[07_受控术语与编码]]

---

## 1. TS 相关官方 Codelist 总览与关键 C-Code 辨析

| Codelist Name | NCI C-Code / OID | Extensible | 绑定变量 | 官方说明与使用注意 |
|---|---|---:|:---:|---|
| **`TSPARMCD`** | **`C66738`** | **Yes** | `TS.TSPARMCD` | Trial Summary Parameter Test Code（≤8 字符短代码） [SDTM CT 2026-03-27 第 1629 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=1629) |
| **`TSPARM`** | **`C67152`** | **Yes** | `TS.TSPARM` | Trial Summary Parameter Test Name（≤40 字符全名，与 `TSPARMCD` 1:1） [SDTM CT 2026-03-27 第 1626 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=1626) |
| **`DICTNAM`** | **`C66788`** | **Yes** | `TS.TSVCDREF` | Dictionary Name（参考术语系统名称，如 `CDISC CT`、`SNOMED`、`UNII`） [SDTM CT 2026-03-27 第 438 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=438) |
| **`TPHASE`** | **`C66737`** | **Yes** | `TSVAL` (`TPHASE`) | Trial Phase Response（期别代码表） [SDTM CT 2026-03-27 第 1612 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=1612) |
| **`TBLIND`** | **`C66735`** | **Yes** | `TSVAL` (`TBLIND`) | Trial Blinding Schema Response（盲态代码表） [SDTM CT 2026-03-27 第 1591 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=1591) |
| **`TCNTRL`** | **`C66785`** | **Yes** | `TSVAL` (`TCNTRL`) | Control Type Response（对照类型代码表） [SDTM CT 2026-03-27 第 1592 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=1592) |
| **`INTMODEL`** | **`C99076`** | **Yes** | `TSVAL` (`INTMODEL`) | Intervention Model Response（干预模型代码表） [SDTM CT 2026-03-27 第 814 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=814) |
| **`TINDTP`** | **`C66736`** | **Yes** | `TSVAL` (`TINDTP`) | Trial Indication Type Response（试验意图类型） [SDTM CT 2026-03-27 第 1603 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=1603) |
| **`TTYPE`** | **`C66739`** | **Yes** | `TSVAL` (`TTYPE`) | Trial Type Response（试验类型） [SDTM CT 2026-03-27 第 1636 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=1636) |
| **`STYPE`** | **`C99077`** | **No** | `TSVAL` (`STYPE`) | Study Type Response（研究类型） [SDTM CT 2026-03-27 第 1569 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=1569) |
| **`INTTYPE`** | **`C99078`** | **No** | `TSVAL` (`INTTYPE`) | Intervention Type Response（干预类型） [SDTM CT 2026-03-27 第 815 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=815) |
| **`SEXPOP`** | **`C66732`** | **No** | `TSVAL` (`SEXPOP`) | Sex of Participants Response（受试者性别范围：`BOTH`/`M`/`F`） [SDTM CT 2026-03-27 第 1469 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=1469) |
| **`NY`** | **`C66742`** | **No** | `TSVAL`（布尔参数） | No Yes Response（`Y`/`N`/`U`/`NA`）⚠️ **不是 NullFlavor！** [SDTM CT 2026-03-27 第 1152 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=1152) |
| **`ISO 21090 NullFlavor`** | `OID: 2.16.840.1.113883.5.1008` | **No** | `TS.TSVALNF` | HL7/ISO 外部标准空值原因枚举（详见第 4 节） |

> [!danger] 两个极易混淆的 NCI C-Code 辟谣！
> - **`C66742`** = **`NY`**（No Yes Response：`Y`/`N`/`U`/`NA`），用于 `RANDOM`、`ADDON`、`ADAPT`、`HLTSUBJI` 等参数的 **`TSVAL`**，**不是** `TSVALNF` 的代码表。
> - **`C127262`** = **`SETTING`**（Environmental Setting：环境场所，如 `CLINIC`），**不是** `NullFlavor` 代码表！
> - CDISC 核心 CT **不直接托管**原生 `NULLFLAV` Codelist；`TSVALNF` 依据 **SDTMIG v3.4 §7.4.2.1** 使用 **ISO 21090 `NullFlavor Enumeration`**（OID `2.16.840.1.113883.5.1008`），Pinnacle 21 等验证工具会在引擎内提供对应校验表。

---

## 2. 常见参数短名拼写陷阱速查（≤8 字符红线）

`TSPARMCD` 在 XPT 与 CT 中硬性限制 **≤ 8 字符**，以下是最常写错的 6 个参数：

| ❌ 错误/常见误写 | 字符数 | ✅ 官方正确 `TSPARMCD` | 官方 `TSPARM` | 说明 |
|---|:---:|---|---|---|
| `SDTMIGVER` | 9（超限！） | **`SDTIGVER`** | `SDTM IG Version` | NCI Term `C156604`，FDA Desired。检查 `SD2280` 的适用性与目标规则版本。 |
| `SDTMCTVER` | 9（超限！） | *(见说明)* | *(非 `C66738` 标准项)* | 官方 CT 版本请在 Define-XML `<def:Standards>` 与 cSDRG 声明；若项目要求写入 TS，须用 ≤8 字符合规代码（如自定义扩展 `SDTCTVER`）并在 Define 注明 |
| `BLIND` | 5 | **`TBLIND`** | `Trial Blinding Schema` | `BLIND` 不在 `C66738` |
| `PHASE` | 5 | **`TPHASE`** | `Trial Phase Classification` | `PHASE` 不在 `C66738` |
| `DOSFREQ` | 7 | **`DOSFRQ`** | `Dosing Frequency` | IG 3.4 Example 4 为 **`DOSFRQ`**（非 `DOSFREQ`） |
| `OUTMSPR` / `OUTMEAS` | 7 | **`OUTMSPRI`** | `Primary Outcome Measure` | IG 3.4 Assumption 16 / Example 4 原文笔误 |

---

## 3. 临床提交 / FDA 核心 `TSPARMCD` / `TSPARM` 清单

> 必填性说明：
> - **FDA Required / 必交**：FDA TCG / P21 重点硬性或强烈检查项（缺省常触发 Error/Warning）；
> - **FDA Desired / 期望**：FDA Data Standards Catalog / TCG 明确列为 Desired（缺省常触发如 `SD2280`/`SD2281` 提示）；
> - **Cond / 按适用**：视研究类型/设计适用（如肿瘤、分期、有对照、有截止日等）。

### 3.1 标识、版本与时间锚点（监管重点检查区）

| `TSPARMCD` | `TSPARM`（≤40） | 常见 `TSVAL` 示例 | `TSVALCD` / `TSVCDREF` | 提交重要性 | FDA / P21 检查点 |
|---|---|---|---|---|---|
| **`SDTIGVER`** | SDTM IG Version | `3.4` | 空 / 空 | **Cond / FDA Desired** | P21 `SD2280`（按目标规则版本确认）；若适用接收方要求提交版本参数（§7.4.2 Assumption 2），值须与接收方目录逐字一致，勿写 `SDTMIGVER` |
| **`SDTMVER`** | SDTM Version | `2.0` | 空 / 空 | **Cond / FDA Desired** | P21 `SD2281`（按目标规则版本确认）；若适用接收方要求提交版本参数（§7.4.2 Assumption 2），IG 3.4 对应 SDTM **`2.0`**（非 `1.7`） |
| **`SSTDTC`** | Study Start Date | `2024-01-15` | 空 / 本例留空 | **FDA Required** | P21 `SD2247`；按已入组者清单核对最早知情同意日期，严禁非 ISO 格式 |
| **`SENDTC`** | Study End Date | `2025-06-30` | 空 / 本例留空 | **Cond** | P21 `SD2248`；完成研究必填，未结束研究可用 `TSVALNF = "NAV"`，按接收方要求说明 |
| **`TITLE`** | Trial Title | 研究完整标题 | 空 / 空 | **必交** | 超 200 字符按单词拆分至 `TSVAL1..n`，Label 固定 `"Parameter Value"` |
| **`SPONSOR`** | Clinical Study Sponsor | 申办方全称 | 9 位码 / `D-U-N-S NUMBER` | **推荐/常用** | FDA 常用 D-U-N-S 编号 |
| **`REGID`** | Registry Identifier | `NCT` 后接 8 位数字 | 同值 / `ClinicalTrials.gov` | **推荐/常用** | 多注册号（如 EudraCT、CTR）用多行 + 不同 `TSSEQ` |
| **`DCUTDTC`** | Data Cutoff Date | `2024-12-31` | 空 / 本例留空 | **Cond** | 期中/锁库分析建议提供，与 `DCUTDESC` 用 `TSGRPID` 配对 |
| **`DCUTDESC`** | Data Cutoff Description | `PRIMARY ANALYSIS` | 空 / 空 | **Cond** | 与 `DCUTDTC` 共享同一 `TSGRPID` |
| **`FCNTRY`** | Planned Country of Investigational Sites | `CHN`、`USA` | 空 / `ISO 3166` | **推荐/常用** | 多国家多行；须覆盖 `DM.COUNTRY` 中出现的全部国家 |

> [!note] 关于 `SDTMCTVER`（CT 版本声明）
> 如上所述，CDISC `C66738` 标准清单不含 9 字符 `SDTMCTVER`；FDA 主要通过 **Define-XML v2.1** 与 **cSDRG** 校验 CT 发布版本日期（如 `2023-03-31`）。若团队模板包含 CT 版本行，请确保 `TSPARMCD` ≤ 8 字符并在 Define-XML 正确标注可扩展来源。`CT2002` 针对可扩展表的未收录值，代码长度需另查。

### 3.2 研究设计、盲态、随机与对照

| `TSPARMCD` | `TSPARM`（≤40） | 常见 `TSVAL` 示例 | `TSVALCD` / `TSVCDREF` | 提交重要性 | FDA / P21 检查点 |
|---|---|---|---|---|---|
| **`STYPE`** | Study Type | `INTERVENTIONAL` | `C98388` / `CDISC CT` | **FDA Required** | 绑定 `(STYPE)` (`C99077`) |
| **`TPHASE`** | Trial Phase Classification | `PHASE III TRIAL` | `C15602` / `CDISC CT` | **FDA Required** | 绑定 `(TPHASE)` (`C66737`)；不适用填 `TSVALNF = "NA"`；勿写成 `PHASE` |
| **`TTYPE`** | Trial Type | `EFFICACY` / `SAFETY` | `C49666` / `C49667` / `CDISC CT` | **推荐/常用** | 绑定 `(TTYPE)` (`C66739`)；可多条 |
| **`TINDTP`** | Trial Intent Type | `TREATMENT` | `C49656` / `CDISC CT` | **推荐/常用** | 绑定 `(TINDTP)` (`C66736`) |
| **`INTMODEL`** | Intervention Model | `PARALLEL` / `CROSS-OVER` | `C82639` / `C82637`（依次对应），词典为 `CDISC CT` | **推荐/常用** | 绑定 `INTMODEL`（C99076），按设计选择一组值和编号 |
| **`RANDOM`** | Trial is Randomized | `Y` / `N` | `C49488` / `C49487` / `CDISC CT` | **推荐/常用** | 绑定 `(NY)` (`C66742`) |
| **`TBLIND`** | Trial Blinding Schema | `DOUBLE BLIND` / `OPEN LABEL` | `C15228` / `C49659` / `CDISC CT` | **FDA Required** | 绑定 `(TBLIND)` (`C66735`)；勿写成 `BLIND` |
| **`TCNTRL`** | Control Type | `PLACEBO` / `ACTIVE` / `NONE` | `C49648` / `C49649` / `C41132` / `CDISC CT` | **推荐/常用** | 绑定 `(TCNTRL)` (`C66785`) |
| **`ADDON`** | Added on to Existing Treatments | `Y` / `N` | `C49488` / `C49487` / `CDISC CT` | **推荐/常用** | 绑定 `(NY)` (`C66742`) |
| **`ADAPT`** | Adaptive Design | `Y` / `N` | `C49488` / `C49487` / `CDISC CT` | **推荐/常用** | 绑定 `(NY)` (`C66742`) |
| **`NARMS`** | Planned Number of Arms | `2` | 空 / 空 | **推荐/常用** | 必须与 `TA` 不同 `ARMCD` 数量相等 |
| **`RANDQT`** | Randomization Quotient | `0.5` / `0.67` | 空 / 空 | **Cond** | 随机研究常用（如 2:1 为 `0.67`） |
| **`STRATFCT`** | Stratification Factor | `SEX` / `REGION` | 空 / 空 | **Cond** | 多分层因素多行 |
| **`STOPRULE`** | Study Stop Rules | `INTERIM ANALYSIS FOR FUTILITY` | 空 / 空 | **Cond** | 无停止规则可按方案说明或 `TSVALNF = "NA"` |
| **`LENGTH`** | Trial Length | `P12M` / `P24W` | 空 / 本例留空 | **推荐/常用** | 必须为 ISO 8601 Duration |

### 3.3 药物、给药与适应证

| `TSPARMCD` | `TSPARM`（≤40） | 常见 `TSVAL` 示例 | `TSVALCD` / `TSVCDREF` | 提交重要性 | FDA / P21 检查点 |
|---|---|---|---|---|---|
| **`TRT`** | Investigational Therapy or Treatment | `Gabapentin` / 试验药名 | 10 位 UNII / `UNII` | **FDA Required** | 尽量提供 FDA **UNII**（无正式 UNII 时留空 `TSVALCD` 并在 cSDRG 说明） |
| **`CURTRT`** | Current Therapy or Treatment | `Phenytoin` | UNII / `UNII` | **Cond** | 叠加治疗研究常用 |
| **`INTTYPE`** | Intervention Type | `DRUG` | `C1909` / `CDISC CT` | **推荐/常用** | 绑定 `(INTTYPE)` (`C99078`) |
| **`PCLAS`** | Pharmacologic Class | `Anti-epileptic Agent` | NUI / `MED-RT` | **FDA Required** | C98768 属于 PCLAS，MED-RT 为 C163416，见 [SDTM CT 2026-03-27 第 1630 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=1630)、[SDTM CT 2026-03-27 第 438 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=438)。分类值的编码另查药物词典。 |
| **`INDIC`** | Trial Disease/Condition Indication | 疾病标准名 | SNOMED 码 / `SNOMED` | **FDA Required** | 健康受试者纯 PK 研究填 `TSVAL` 空 + `TSVALNF = "NA"` |
| **`TDIGRP`** | Diagnosis Group | 入组患者基础疾病 | SNOMED 码 / `SNOMED` | **Cond** | 区分“受试者基础病”与“试验意图适应证”（见 IG Ex2） |
| **`DOSE`** | Dose per Administration | `50` | 空 / 空 | **Cond** | 多剂量用 `TSGRPID` 与 `DOSFRQ`/`DOSU`/`ROUTE` 配对 |
| **`DOSU`** | Dose Units | `mg` | `C28253` / `CDISC CT` | **Cond** | 绑定 `(UNIT)` (`C71620`)，严格区分大小写 [SDTM CT 2026-03-27 第 1647 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=1647) |
| **`DOSFRQ`** | Dosing Frequency | `BID` / `EVERY WEEK` | `C64496` / `C67069` / `CDISC CT` | **Cond** | 勿写成 `DOSFREQ` |
| **`ROUTE`** | Route of Administration | `ORAL` | `C38288` / `CDISC CT` | **Cond** | 绑定 `(ROUTE)` (`C66729`) [SDTM CT 2026-03-27 第 1432 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=1432) |

### 3.4 人群特征、样本量与目的/终点

| `TSPARMCD` | `TSPARM`（≤40） | 常见 `TSVAL` 示例 | `TSVALCD` / `TSVCDREF` | 提交重要性 | FDA / P21 检查点 |
|---|---|---|---|---|---|
| **`AGEMIN`** | Planned Minimum Age of Subjects | `P18Y` | 空 / 本例留空 | **FDA Required** | 必须为 ISO 8601 时长，与 `TI` 一致；无下限 `TSVALNF = "NINF"` |
| **`AGEMAX`** | Planned Maximum Age of Subjects | `P70Y` 或空 | 空 / 本例留空 | **FDA Required** | **无上限必须留空 `TSVAL` 并填 `TSVALNF = "PINF"`**（勿填 `NONE`） |
| **`SEXPOP`** | Sex of Participants | `BOTH` / `M` / `F` | `C49636`（`BOTH`） / `CDISC CT` | **FDA Required** | 绑定 **`(SEXPOP)` (`C66732`)**，勿误混 `DM.SEX` (`C66731`) [SDTM CT 2026-03-27 第 1466 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=1466) |
| **`HLTSUBJI`** | Healthy Subject Indicator | `Y` / `N` | `C49488` / `C49487` / `CDISC CT` | **推荐/常用** | 绑定 `(NY)` (`C66742`) |
| **`PLANSUB`** | Planned Number of Subjects | `300` | 空 / 空 | **推荐/常用** | 纯数字字符串，勿填 `TSVALCD` |
| **`ACTSUB`** | Actual Number of Subjects | `304` | 空 / 空 | **推荐/常用** | 与 `DM` 实际受试者数口径对齐（cSDRG 说明） |
| **`OBJPRIM`** | Trial Primary Objective | 主要目的全文 | 空 / 空 | **推荐/常用** | 无法区分主次时全放 `OBJPRIM`；超 200 字符拆 `TSVAL1..n` |
| **`OBJSEC`** | Trial Secondary Objective | 次要目的全文 | 空 / 空 | **推荐/常用** | 可多条 |
| **`OUTMSPRI`** | Primary Outcome Measure | 主要终点全文 | 空 / 空 | **推荐/常用** | 勿写成 `OUTMSPR`/`OUTMEAS`；超 200 字符拆 `TSVAL1..n` |
| **`OUTMSSEC`** | Secondary Outcome Measure | 次要终点全文 | 空 / 空 | **Cond** | 可多条 |
| **`OUTMSEXP`** | Exploratory Outcome Measure | 探索性终点全文 | 空 / 空 | **Cond** | 可多条 |

---

> **格式和编码分开核对**　上述日期和时长仍用 ISO 8601 格式。表中留空指本次没有引用外部代码，不能据此省略日期或时长。IG 原例与本次 DICTNAM 的差别见 [[TS_试验汇总]] 第 4.3 节。

## 4. `TSVALNF` — ISO 21090 `NullFlavor Enumeration` 全量表

来源：SDTMIG v3.4 Section 7.4.2.1（PDF pp. 424–425）；OID: `2.16.840.1.113883.5.1008`。

| 层级 | Submission Value | 英文名称 | 中文释义 | 说明与常见用法 |
|:---:|---|---|---|---|
| 1 | `NI` | No information | 无信息 | 最笼统的空值原因；默认兜底项 |
| 2 | `INV` | Invalid | 无效 | 值不属于允许值域 |
| 3 | `OTH` | Other | 其他 | 实际值不在约束代码表中 |
| 4 | `PINF` | Positive infinity | 正无穷 | **常用**：`AGEMAX` 无年龄上限 |
| 4 | `NINF` | Negative infinity | 负无穷 | 无数值下限 |
| 3 | `UNC` | Unencoded | 未编码 | 未尝试编码，仅保留原文 |
| 3 | `DER` | Derived | 须派生 | 值需由表达式派生 |
| 2 | `UNK` | Unknown | 未知 | 适用但未知 |
| 3 | `ASKU` | Asked but unknown | 问过未知 | 已获取/询问但不知 |
| 4 | `NAV` | Temporarily unavailable | 暂不可用 | 当前缺失、预期以后可得（如进行中研究的 `SENDTC`） |
| 3 | `NASK` | Not asked | 未询问 | 未曾询问/收集 |
| 3 | `QS` | Sufficient quantity | 足量 | 非零基质未定量 |
| 3 | `TRC` | Trace | 微量 | 大于零但过小不可定量 |
| 2 | `MSK` | Masked | 已遮蔽 | 因安全/隐私原因未提供 |
| 2 | `NA` | Not applicable | 不适用 | **常用**：健康受试者 PK 研究的 `INDIC`、非分期研究的 `TPHASE` |

> [!tip] FDA 申报核查 4 步快检
> 1. **是否齐备核心项**：`SDTIGVER`、`SDTMVER`、`SSTDTC`、`STYPE`、`TPHASE`、`TBLIND`、`TRT`、`PCLAS`、`INDIC`、`AGEMIN`、`AGEMAX`、`SEXPOP`。
> 2. **长度与代码合法性**：`TSPARMCD` ≤ 8 字符、`TSPARM` ≤ 40 字符，全部命中最新 `C66738`/`C67152`。
> 3. **互斥与空值检查**：`TSVAL` 与 `TSVALNF` 严禁同空或同满；`TSVALNF` 有值时 `TSVALCD`/`TSVCDREF`/`TSVCDVER` 必须全空。
> 4. **跨表一致性检查**：`NARMS` = `TA` 臂数；`AGEMIN`/`AGEMAX`/`SEXPOP` 与 `TI` 一致；`FCNTRY` 覆盖 `DM.COUNTRY`；`SSTDTC`/`SENDTC` 与受试者实际日期一致。

---

## 相关笔记

- [[TS_试验汇总]]（主文档）
- [[TI_入排标准]]
- [[CT_通用_基础受控术语]]
- [[07_受控术语与编码]]
- [[09_DefineXML与Pinnacle21]]
- [[00_SDTM教程总索引]]
