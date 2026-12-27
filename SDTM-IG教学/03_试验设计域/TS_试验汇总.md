---
title: TS 试验汇总（Trial Summary）
tags:
  - SDTM
  - SDTMIG34
  - 试验设计域
  - TS
  - Spec参考
category: 试验设计域
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
related:
  - "[[00_SDTM教程总索引]]"
  - "[[CT_TS_试验汇总参数]]"
  - "[[TA_试验臂]]"
  - "[[TE_试验元素]]"
  - "[[TI_入排标准]]"
  - "[[DM_人口学]]"
  - "[[EX_暴露]]"
  - "[[SV_受试者访视]]"
  - "[[SUPP_补充限定]]"
  - "[[RELREC_记录关系]]"
created: 2026-12-06
updated: 2026-12-20
---

# TS 试验汇总（Trial Summary）

> [!summary] 定位：写 TS Spec 的单点参考手册（无需再翻 IG 3.4）
> - TS 是整个研究的**“结构化简历”**，用 **`TSPARMCD` / `TSPARM` / `TSVAL`** 三件套逐行描述研究标题、期别、设计、盲态、臂数、药物、剂量、适应证、起止日期、版本声明等**研究级特征**（无 `USUBJID`）。
> - 本文档完整收录 **SDTMIG v3.4 Section 7.4.2 & 7.4.2.1（PDF pp. 417–425）** 及 Appendix E 的全部元数据、**11 个标准变量逐字规范**、**`TSVAL` 超 200 字符拆分规则（`TSVAL1..n`，Label 固定 `"Parameter Value"`）**、**ISO 21090 NullFlavor 完整 15 项层级表**、**`TSVALCD`/`TSVCDREF`/`TSVCDVER` 外部编码规则**、**旧 `Appendix C1` 移除说明**、**官方 4 个示例精粹** 与 **FDA/P21 核查清单**。
> - 常用必交参数全量清单与 NCI 码表见配套文档：[[CT_TS_试验汇总参数]]。
> - Excel 可直接复制粘贴的 Spec 模板：[TS_Variables_IG34.csv](../11_Spec模板库/TS_Variables_IG34.csv)（11 标准变量 + `TSVAL1`..`TSVALn` 扩展说明）｜ [TS_CodeLists_IG34.csv](../11_Spec模板库/TS_CodeLists_IG34.csv)（核心 `TSPARMCD`/`TSPARM` 与 ISO 21090 `NullFlavor` 枚举）。

分类：试验设计域 ｜ 总索引：[[00_SDTM教程总索引]] ｜ 配套码表：[[CT_TS_试验汇总参数]] ｜ 相关：[[TA_试验臂]]、[[TE_试验元素]]、[[TI_入排标准]]、[[DM_人口学]]、[[EX_暴露]]

---

## 1. TS 定位与边界（放什么 / 不放什么）

> [!note] 零基础提示：TS 没有 `USUBJID`，`TSSEQ` 也不是受试者内序号！
> - TS 每一行是**研究的一项特征**，不是某位受试者的观测。
> - `TSSEQ` 是**同一参数（`TSPARMCD`）内的记录序号**（IG 3.4 明确定义：*"ensure uniqueness within a parameter"*），用于区分同一参数的多个取值（如 `TTYPE = EFFICACY` 和 `SAFETY`）。
> - 四大试验设计域分工：**TS**（概要参数）｜ **TA**（臂 × 元素路径）｜ **TE**（元素字典）｜ **TI**（入排标准全集）。

| ✅ 放 TS | ❌ 不放 TS（应放哪里） |
|---|---|
| 研究标题、申办方、注册号、适应证、起止日期、截止日期 | 受试者级数据（`USUBJID`、人口学、给药、AE、LB）→ 各受试者域 |
| 设计特征：期别、随机、盲态、对照、模型、臂数、样本量 | 试验臂与元素的逐行转移路径 → [[TA_试验臂]]、[[TE_试验元素]] |
| 试验药、对照药、药理分类、给药剂量/单位/频率/途径 | 逐条入选/排除标准原文 → [[TI_入排标准]] |
| 主要/次要/探索性目的及对应终点 | 实际受试者用药剂量与依从性记录 → [[EX_暴露]] |
| **标准版本声明**（`SDTIGVER = 3.4`、`SDTMVER = 2.0`） | 无依据的自定义中文或非规范简称参数 |

### 1.1 IG 3.4 重大变更：**已移除旧 `Appendix C1: Trial Summary Codes`**

> [!important] 权威来源迁移（Appendix E，PDF pp. 458–459）
> SDTMIG v3.4 **已正式移除旧版 `Appendix C1: Trial Summary Codes`**（当前 `Appendix C1` 已变为原 `C2` 的 *Supplemental Qualifiers Name Codes*）。
> **现在去哪里查合法 `TSPARMCD` / `TSPARM` 及其值域关联？**
> 1. **NCI EVS CDISC Controlled Terminology**：`https://www.cancer.gov/research/resources/terminology/cdisc`
>    - **`TSPARMCD`** Codelist：`C66738`（Extensible = Yes）
>    - **`TSPARM`** Codelist：`C67152`（Extensible = Yes）
> 2. **CDISC TS Codetable**（参数与 `TSVAL` 代码表的映射关系）：`https://www.cdisc.org/standards/terminology/controlled-terminology`
> 3. **监管机构要求**：如 US FDA *Study Data Technical Conformance Guide (TCG)* 与 *FDA Data Standards Catalog*。

---

## 2. 数据集级元数据与物理结构（Datasets Spec 直接抄）

| 元数据属性 | 标准取值 | 备注 |
|---|---|---|
| Dataset Name | `TS` | 域缩写大写 |
| Filename | `ts.xpt` | SAS Transport V5 文件名小写 |
| Dataset Label | `Trial Summary` | IG 3.4 概览表为 `Trial Summary`（部分资料写 `Trial Summary Information`） |
| Class | `Trial Design` | 试验设计域 |
| Structure | `One record per trial summary parameter value` | 每个试验汇总参数值一行 |
| Purpose | `Tabulation` | 制表数据集 |
| Repeating | `Yes` | 多参数多行，同参数可多值 |
| IsReferenceData | `Yes` | 非受试者级参考设计数据（无 `USUBJID`） |
| Primary Keys | `STUDYID, TSPARMCD, TSSEQ` | 唯一主键；配对关系用 `TSGRPID` 表达 |
| 是否有 `--SEQ` | **有 `TSSEQ`（`Req`，`Num`）** | 保证同一 `TSPARMCD` 内唯一（IG Example 1/4 按参数从 1 编号；全表递增亦不违规） |
| 排序要求 | **无强制顺序** | Assumption 3 明确说明对参数排列顺序无任何要求 |
| 标准变量总数 | **11 个**（不含扩展长文本列 `TSVAL1..n`，超长文本按需追加） | **Req 5 / Exp 4 / Perm 2**；**Char 10 / Num 1**（仅 `TSSEQ` 为 Num） |
| 域级版本号 | **已移除** | IG 3.4 Appendix E (§2.5) 移除了 v3.3 的域级版本号 |

---

## 3. 11 个标准变量全量规范表（Variables Spec 直接抄）

> 写 Excel Spec 想整列复制粘贴？直接打开：[TS_Variables_IG34.csv](../11_Spec模板库/TS_Variables_IG34.csv)（UTF-8 with BOM，Windows Excel 双击不乱码）。

按 **SDTMIG v3.4 Section 7.4.2（PDF pp. 417–418）** 官方物理顺序列出全部 11 个变量：

| # | Variable Name | 官方 Variable Label | Type | 建议长度 | CT / Codelist / Format¹ | Role | Core | Spec 常用 Origin | 中文释义与 CDISC Notes 完整细则 |
|---:|---|---|---|---:|---|---|---|---|---|
| 1 | `STUDYID` | Study Identifier | Char | 20 | — | Identifier | **Req** | Protocol | 研究唯一编号；全库所有域取值必须完全一致。 |
| 2 | `DOMAIN` | Domain Abbreviation | Char | 2 | `TS` | Identifier | **Req** | Assigned | 域两字符缩写，固定填 `"TS"`。 |
| 3 | `TSSEQ` | Sequence Number | **Num** | 8 | — | Identifier | **Req** | Derived / Assigned | 序号，确保**同一 `TSPARMCD` 参数内记录唯一**，允许同参数有多条记录。 |
| 4 | `TSGRPID` | Group ID | Char | 20 | — | Identifier | Perm | Assigned | 组标识：将语义相关的一组记录绑定在一起（如分阶段 `PHASE 1B` / `PHASE 3`，或配对 `DOSE`+`DOSFRQ`+`DOSU`+`ROUTE`）。TS 无受试者，可跨任意块分组。 |
| 5 | `TSPARMCD` | Trial Summary Parameter Short Name | Char | 8 | `(TSPARMCD)` (`C66738`) | **Topic** | **Req** | Assigned | 参数短名（与 `TSPARM` 一一对应）。**上限 8 字符**，无特殊字符硬性限制但应简洁大写。可扩展，新增项须在元数据解释。 |
| 6 | `TSPARM` | Trial Summary Parameter | Char | 40 | `(TSPARM)` (`C67152`) | **Synonym Qualifier** | **Req** | Assigned | 参数全名。**上限 40 字符**，须与 `TSPARMCD` 严格一一对应。 |
| 7 | `TSVAL` | Parameter Value | Char | 200 | `*` | **Result Qualifier** | **Exp** | Protocol / Assigned / Derived | 参数值。可为文本、数值、ISO 8601 日期时间或时长。**仅当 `TSVALNF` 有值时才可为空**。超 200 字符按规则拆分到 `TSVAL1`–`TSVALn`（见 §4.1）。 |
| 8 | `TSVALNF` | Parameter Value Null Flavor | Char | 4 | `ISO 21090 NullFlavor` | **Result Qualifier** | Perm | Assigned | 空值原因（见 §4.2）。**仅当 `TSVAL` 为空时填写**；`TSVAL` 有值时必须为空。 |
| 9 | `TSVALCD` | Parameter Value Code | Char | 40 | `*` | **Result Qualifier** | **Exp** | Assigned | `TSVAL` 对应术语的编码（如 `"Y"` 的 `"C49488"`、Gabapentin 的 `"6CW7F3G59X"`）。**长度允许超过 8 字符**以容纳外部编码。无 CT 时必须为空。 |
| 10 | `TSVCDREF` | Name of the Reference Terminology | Char | 40 | `(DICTNAM)` (`C66788`) | **Result Qualifier** | **Exp** | Assigned | `TSVALCD` 所属参考术语系统名称（如 `CDISC CT`、`SNOMED`、`UNII`、`ISO 3166`、`MED-RT`、`D-U-N-S NUMBER`、`ClinicalTrials.gov`）。 |
| 11 | `TSVCDVER` | Version of the Reference Terminology | Char | 20 | — | **Result Qualifier** | **Exp** | Assigned | 参考术语系统版本号（如 CDISC CT 的 `"2021-12-17"`、SNOMED 的 `"2017-03"`）；不适用时可空。 |

> ¹ 注：IG 3.4 中 `TSVAL` 的 `CDISC Notes` 写 *"See Assumption 8"*，实为 **Assumption 4** 讲述 >200 字符拆分（Assumption 8 讲的是 `TSVAL` 与代码表映射）。此外 IG 3.4 中 TS **没有 `TSLOC` 变量**，切勿自行加列。

---

## 4. 三大核心工程规则（必读）

### 4.1 `TSVAL` 超过 200 字符拆分规则（`TSVAL1`–`TSVALn`，Section 4.5.3.2）

由于 SAS V5 XPT 单列字符长度限制为 **200 字节**，`TITLE`、`OBJPRIM`、`OUTMSPRI` 等长文本经常超限。**TS 的处理方式不同于受试者域（受试者域走 `SUPP--`）**：

1. **直接在 `TS` 表内向右新增列**：`TSVAL`、`TSVAL1`、`TSVAL2`、……、`TSVALn`（不放入 `SUPPTS`）；
2. **变量 Label 固定相同**：**`TSVAL1`、`TSVAL2`… 的 Variable Label 必须一律写 `"Parameter Value"`**（**严禁**加数字后缀如 `"Parameter Value 1"`！因为拆分后的列仍共同表达同一个概念的值）；
3. **在单词边界拆分**：每段 ≤ 200 字符，尽量在空格/单词之间断行，便于阅读；
4. **Define-XML 声明**：必须把新增的 `TSVAL1`..`TSVALn` 一并写入 `ts.xpt` 的变量定义（`Role = Result Qualifier`、`Core = Perm`、`Type = Char`、`Length ≤ 200`）。

### 4.2 Section 7.4.2.1 `TSVALNF`（ISO 21090 NullFlavor）完整使用规范

> [!warning] 两个最容易踩的坑（务必牢记！）
> 1. **互斥铁律**：`TSVAL` 为空 ⇔ `TSVALNF` 必填；`TSVAL` 有值 ⇔ `TSVALNF` **必须为空**。且当 `TSVAL` 为空时，**`TSVALCD`、`TSVCDREF`、`TSVCDVER` 也必须全为空**！
> 2. **CT 本身已含“UNKNOWN”/“NOT APPLICABLE”时（Assumption 11）**：如果某个参数的 `TSVAL` 代码表本身包含 `UNKNOWN` 或 `NOT APPLICABLE`（如药物剂型代码表），**必须填进 `TSVAL`，而 `TSVALNF` 留空**！
> 3. **C-Code 辟谣与 IG 勘误**：
>    - **ISO 21090 `NullFlavor Enumeration`** 属于 **HL7 外部标准**（OID: `2.16.840.1.113883.5.1008`），**并非** CDISC 原生 `C66742`（`C66742` 是 **`NY`** 是否代码表！）或 `C127262`（`C127262` 是 **`SETTING`** 环境场所代码表！）。Pinnacle 21 等校验工具会内置扩展表校验 `TSVALNF`。
>    - IG 3.4 PDF p.424 正文误称 *"14 terms"*，但紧随其后的官方表格**实际列出了 15 个枚举值**（且有一句 *"supersedes Appendix C1, Supplemental Qualifiers Name Codes"* 属历史文字笔误残留，不要被误导）。

**选值原则：能具体就不要笼统**（优先选层级编号更深的精确值）：

| 层级 | NullFlavor | 英文名称 | 中文释义 | 典型临床场景 |
|:---:|---|---|---|---|
| 1 | `NI` | No information | 无信息（最笼统） | 仅知道缺失，无法说明原因时默认使用 |
| 2 | `INV` | Invalid | 值不合法 | 源数据不符合目标变量允许值域 |
| 3 | `OTH` | Other | 其他 | 实际值不在约束值域内 |
| 4 | **`PINF`** | Positive infinity | 正无穷 | **最常见**：`AGEMAX` 无年龄上限 |
| 4 | **`NINF`** | Negative infinity | 负无穷 | 无数值下限 |
| 3 | `UNC` | Unencoded | 未编码 | 仅保留未编码原始信息 |
| 3 | `DER` | Derived | 须派生 | 真实值需由其他表达式派生 |
| 2 | **`UNK`** | Unknown | 未知 | 适用但不知道 |
| 3 | `ASKU` | Asked but unknown | 询问但未知 | 已尝试获取但未查得 |
| 4 | `NAV` | Temporarily unavailable | 暂时不可用 | 当前缺失、预期后续可得（如期中分析未完成的 `SENDTC`） |
| 3 | `NASK` | Not asked | 未询问 | 未曾收集/询问 |
| 3 | `QS` | Sufficient quantity | 足量 | 处方/配比中非零但作为基质不具体定量 |
| 3 | `TRC` | Trace | 微量 | 大于零但过小无法定量 |
| 2 | `MSK` | Masked | 已遮蔽 | 因安全/隐私原因未提供（⚠️ 提示存在该信息） |
| 2 | **`NA`** | Not applicable | 不适用 | **最常见**：健康受试者 PK 研究的 `INDIC`、非分期研究的 `TPHASE` |

### 4.3 `TSVALCD` / `TSVCDREF` / `TSVCDVER` 外部编码三件套规则

> **原例与校验版本**　IG 3.4 第 421 页 Example 1 第 43 行把 `ISO 8601` 放在 SSTDTC 的 TSVCDREF。第 6 节保留该示例写法。第 7 节和联合模拟研究按本次术语版本将日期写入 `TSVAL`，没有外部编码时留空 `TSVCDREF`。它未列入 2026-03-27 版 DICTNAM，FDA 2508.1 会报 CT2002。实施时按目标版本核对扩展依据。该警告与缺少 SSTDTC（SD2232）或日期格式错误（SD2247）分别处理。

| 场景 | `TSVAL` | `TSVALCD` | `TSVCDREF` | `TSVCDVER` |
|---|---|---|---|---|
| 自由文本/纯数字（`TITLE`, `PLANSUB`, `ACTSUB`, `NARMS`, `OBJPRIM`, `RANDQT`） | 实际文本/数字 | **空** | **空** | **空** |
| CDISC CT 响应项（`RANDOM`, `TBLIND`, `TCNTRL`, `INTMODEL`, `SEXPOP`, `TPHASE`, `TTYPE`, `STYPE`, `INTTYPE`） | 标准 Submission Value | NCI Term C-Code（如 `C49488`） | `CDISC CT` | CT 发布日期（如 `2021-12-17`） |
| ISO 8601 日期/时长（`SSTDTC`, `SENDTC`, `DCUTDTC`, `AGEMIN`, `AGEMAX`, `LENGTH`） | 如 `2024-03-11`、`P18Y` | **空** | 本次实现留空，见第 6 节原例 | 空 |
| ISO 3166 国家（`FCNTRY`） | 如 `CHN`、`USA` | **空** | `ISO 3166` | 可空 |
| 适应证/诊断组（`INDIC`, `TDIGRP`） | 疾病名称 | SNOMED CT Code | `SNOMED` | 如 `2021-09` |
| 试验药物/对照药（`TRT`, `CURTRT`） | 药物名称 | FDA UNII Code（10 位） | `UNII` | 记录实际使用的 UNII 发布版本 |
| 药理分类（`PCLAS`） | 药理类别 | MED-RT NUI（如 `N0000175753`） | `MED-RT` | 记录实际使用的 MED-RT 版本 |
| 申办方（`SPONSOR`） | 申办方全称 | 9 位 D-U-N-S 码 | `D-U-N-S NUMBER` | 可空 |
| 注册号（`REGID`） | ClinicalTrials.gov 的 `NCT` 后接 8 位数字 | 同注册号 | `ClinicalTrials.gov` / `EudraCT` | 可空 |
| `TSVALNF` 有值时 | **空** | **空** | **空** | **空** |

> [!tip] `SDTIGVER` / `SDTMVER` / CT 版本声明（核心避坑！）
> - **标准 IG 版本参数短名是 `SDTIGVER`（8 字符，`C156604`），`TSPARM = "SDTM IG Version"`，`TSVAL = "3.4"`**！**切勿**写成 9 字符的 `SDTMIGVER`（超出 `TSPARMCD` 8 字符上限！）。
> - **标准 SDTM 模型版本参数短名是 `SDTMVER`（7 字符），`TSPARM = "SDTM Version"`，`TSVAL = "2.0"`**。
> - **CT 版本声明**：CDISC CT `C66738` 并无 9 字符的 `SDTMCTVER` 参数；CT 版本应主要在 **Define-XML v2.1 `<def:Standards>`**（`Name="SDTMCT"`）及 **cSDRG** 中准确声明。若内部 SOP 要求在 TS 补充，须采用 ≤8 字符合规代码（如自定义扩展 `SDTCTVER`）并在 Define-XML 明确声明为扩展术语。
> - 完整 FDA 必交参数与最新 `TSPARMCD`/`TSPARM` 对照表请查阅 [[CT_TS_试验汇总参数]]。

---

## 5. 与其他域的跨表核对关系

- **与 [[TA_试验臂]]（强关联）**：`NARMS` 必须等于 `TA` 中不同 `ARMCD` 的个数；`RANDOM`、`TBLIND`、`INTMODEL`、`TCNTRL` 必须与 `TA` 的 `TABRANCH` 与臂设计一致。
- **与 [[TE_试验元素]]**：`TRT` 对应治疗元素，`LENGTH` 应与各元素计划时长匹配。
- **与 [[TI_入排标准]]**：`AGEMIN`/`AGEMAX`、`SEXPOP`、`HLTSUBJI` 必须与 `TI` 的入排条件一致。
- **与 [[DM_人口学]]**：`ACTSUB` 需与 `DM` 实际受试者数口径一致（通常在 cSDRG 写明是随机人数还是入组人数）；`FCNTRY` 需覆盖 `DM.COUNTRY` 中出现的全部国家；按 [FDA 技术指南](https://www.fda.gov/media/153632/download#page=27)，临床研究 `SSTDTC` 取已入组受试者中最早的知情同意日期。先核实入组人群，再核对 `DM.RFICDTC`，避免选入仅筛选而未入组者。
- **与 [[EX_暴露]]**：`DOSE`、`DOSU`、`DOSFRQ`、`ROUTE` 是计划方案摘要；`EX` 是实际暴露。
- **与 [[SV_受试者访视]]**：`SENDTC` 常与末例受试者末次访视日呼应（若期中提交尚无结束日期，则 `TSVAL` 留空、`TSVALNF = "NAV"` 或按 FDA 要求处理）。

---

## 6. 官方示例精粹（IG 3.4 Example 1, 3, 4）

### 6.1 核心参数 + 版本声明 + `TSVALCD` 示范

| STUDYID | DOMAIN | TSSEQ | TSGRPID | TSPARMCD | TSPARM | TSVAL | TSVALNF | TSVALCD | TSVCDREF | TSVCDVER |
|---|---|---|---|---|---|---|---|---|---|---|
| ABC-001 | TS | 1 | | `SDTIGVER` | SDTM IG Version | 3.4 | | | | |
| ABC-001 | TS | 1 | | `SDTMVER` | SDTM Version | 2.0 | | | | |
| ABC-001 | TS | 1 | | `SSTDTC` | Study Start Date | 2024-01-15 | | | ISO 8601 | |
| ABC-001 | TS | 1 | | `TITLE` | Trial Title | A Phase 3 Study of Drug A in Disease X | | | | |
| ABC-001 | TS | 1 | | `NARMS` | Planned Number of Arms | 2 | | | | |
| ABC-001 | TS | 1 | | `RANDOM` | Trial is Randomized | Y | | C49488 | CDISC CT | 2021-12-17 |
| ABC-001 | TS | 1 | | `TBLIND` | Trial Blinding Schema | DOUBLE BLIND | | C15228 | CDISC CT | 2021-12-17 |
| ABC-001 | TS | 1 | | `AGEMIN` | Planned Minimum Age of Subjects | P18Y | | | ISO 8601 | |
| ABC-001 | TS | 1 | | `AGEMAX` | Planned Maximum Age of Subjects | | `PINF` | | | |
| ABC-001 | TS | 1 | | `TPHASE` | Trial Phase Classification | Phase III Trial | | C15602 | CDISC CT | 2021-12-17 |
| ABC-001 | TS | 1 | | `TTYPE` | Trial Type | EFFICACY | | C49666 | CDISC CT | 2021-12-17 |
| ABC-001 | TS | 2 | | `TTYPE` | Trial Type | SAFETY | | C49667 | CDISC CT | 2021-12-17 |
| ABC-001 | TS | 1 | | `FCNTRY` | Planned Country of Investigational Sites | CHN | | | ISO 3166-1 Alpha-3 | |
| ABC-001 | TS | 2 | | `FCNTRY` | Planned Country of Investigational Sites | USA | | | ISO 3166-1 Alpha-3 | |

### 6.2 `TSGRPID` 分组配对示范（摘自 IG 3.4 Assumption 13 & Example 4）

当多个剂量方案或分阶段研究（如 Phase 1b/3）并存时，必须用 `TSGRPID` 绑定同一组参数：

| TSSEQ | TSGRPID | TSPARMCD | TSPARM | TSVAL |
|---:|---|---|---|---|
| 1 | `DRUG X` | `DOSE` | Dose per Administration | 200 |
| 1 | `DRUG X` | `DOSU` | Dose Units | mg |
| 1 | `DRUG X` | `DOSFRQ` | Dosing Frequency | EVERY WEEK |
| 1 | `DRUG Z` | `DOSE` | Dose per Administration | 10000 |
| 1 | `DRUG Z` | `DOSU` | Dose Units | PFU |
| 1 | `DRUG Z` | `DOSFRQ` | Dosing Frequency | EVERY 2 WEEKS |

> [!note] IG 3.4 原文几处笔误勘误汇总
> - **Assumption 16** 将主要终点参数代码误印为 `OUTMSPR`，正确 CT 代码为 **`OUTMSPRI`**（Example 1 正确）。
> - **Example 4** 将终点代码误印为 `OUTMEAS`，应区分 `OUTMSPRI`/`OUTMSSEC`/`OUTMSEXP`/`OUTMSADD`。
> - **Example 2 Row 1** 将 `TITLE` 的 `TSPARM` 误印为 `Trial Type`，正确应为 **`Trial Title`**。
> - **`TSVAL` CDISC Notes** 引用拆分规则时写 `Assumption 8`，实际拆分规则在 **`Assumption 4`**。

---

## 7. SAS 生成研究开始日期并拆分长文本

本例处理一项临床研究。`work.enroll` 由经核对的入组清单与 DM 按 STUDYID、USUBJID 合并，每人一行，`ENROLLED` 为项目辅助标志 Y/N。`RFICDTC` 为已核实的知情同意日期或时间戳。先查清未匹配、漏记和部分日期，再计算最早日期。不得以首次给药日或方案批准日替代。

`work.ts_long` 含同一研究除 SSTDTC 外的其他参数及原始值 `_raw_val`。若上游已有 SSTDTC，先核对并从此输入中移出，避免重复生成。下游从 `work.ts_split` 选择 TS 规范列导出。项目仍须核对全部适用参数。

**验算**　两名已入组受试者的同意日分别为 2024-02-20、2024-02-22。另一人于 2024-01-01 签署但未入组。应只生成一条 `SSTDTC`，`TSVAL=2024-02-20`，`TSVALCD`、`TSVCDREF` 和 `TSVCDVER` 均为空。

> **实跑核查**　本示例同时提供 SDTIGVER 与 SDTMVER。试验目的、设计、日期、申办方和研究登记信息等按方案及实际记录逐项填充。缺少依据时应列为待核，不能为消除警告编造日期、登记号或给所有参数统一填 NA。

```sas
/* 从已核实的入组清单取同意日期，按记录的本地日期计算。 */
data work._consent;
    set work.enroll;
    if missing(studyid) or missing(usubjid) or enrolled not in ('Y','N') then do;
        put 'ERROR: [TS_POP] 缺少标识或入组状态。' studyid= usubjid=;
        abort cancel;
    end;
    if enrolled='Y';
    if prxmatch('/^\d{4}-\d{2}-\d{2}(T([01]\d|2[0-3])(:[0-5]\d(:[0-5]\d(\.\d+)?)?)?(Z|[+-]((0\d|1[0-3]):[0-5]\d|14:00))?)?$/',strip(rficdtc))
        then _day=input(substr(strip(rficdtc),1,10),?? yymmdd10.);
    if missing(_day) then do;
        put 'ERROR: [TS_DATE] 请核实已入组受试者的同意日。' studyid= usubjid= rficdtc=;
        abort cancel;
    end;
    keep studyid usubjid _day;
run;

proc sql;
    create table work._first as
    select studyid, min(_day) as _first_day, count(*) as _nsub,
           count(distinct usubjid) as _nuniq
    from work._consent group by studyid;
quit;

data work._start;
    length domain $2 tsparmcd $8 tsparm $40 _raw_val $1000 tsvcdref $40;
    if _nstudy ne 1 then do;
        put 'ERROR: [TS_SCOPE] 本例需要一项研究且至少一名已入组受试者。';
        abort cancel;
    end;
    set work._first nobs=_nstudy;
    if _nsub ne _nuniq then do;
        put 'ERROR: [TS_DUP] 入组清单重复。';
        abort cancel;
    end;
    domain='TS';
    tsseq=1;
    tsparmcd='SSTDTC';
    tsparm='Study Start Date';
    _raw_val=put(_first_day,yymmdd10.);
    call missing(tsvcdref); /* 日期采用 ISO 8601 格式，本例未引用外部代码。 */
    keep studyid domain tsseq tsparmcd tsparm _raw_val tsvcdref;
run;

data work._ts_input;
    if _n_=1 then set work._start(keep=studyid rename=(studyid=_expected));
    length _raw_val $1000;
    set work.ts_long(in=other) work._start;
    if studyid ne _expected or (other and upcase(strip(tsparmcd))='SSTDTC') then do;
        put 'ERROR: [TS_INPUT] 研究编号不一致或 SSTDTC 已存在。' studyid= tsparmcd=;
        abort cancel;
    end;
    drop _expected;
run;

/* 将 TSVAL 超过 200 字符的长文本按空格边界拆分为 TSVAL, TSVAL1, TSVAL2... */
/* SDTMIG 3.4 / SDTM 2.0 教学包。仅对已确认适用的版本补建缺行，
   上游已有版本须与本次构建一致，同一参数不重复生成。 */
data work._ts_ready;
    set work._ts_input end=_last;
    retain _ig _model 0;
    if tsparmcd='SDTIGVER' then do;
        _ig+1;
        if _ig>1 or strip(_raw_val) ne '3.4' then do;
            put 'ERROR: [TS_VERSION] 请核实 SDTIGVER。';
            abort cancel;
        end;
    end;
    if tsparmcd='SDTMVER' then do;
        _model+1;
        if _model>1 or strip(_raw_val) ne '2.0' then do;
            put 'ERROR: [TS_VERSION] 请核实 SDTMVER。';
            abort cancel;
        end;
    end;
    output;
    /* 最后一行来自 _start，不继承任何其他参数的编码或版本。 */
    if _last then do;
        call missing(tsvcdref);
        if not _ig then do;
            tsparmcd='SDTIGVER'; tsparm='SDTM IG Version'; _raw_val='3.4'; output;
        end;
        if not _model then do;
            tsparmcd='SDTMVER'; tsparm='SDTM Version'; _raw_val='2.0'; output;
        end;
    end;
    drop _ig _model;
run;

data work.ts_split;
    length TSVAL TSVAL1 TSVAL2 TSVAL3 TSVAL4 $200 _rem $32767;
    set work._ts_ready; /* 假设原始 _raw_val 最长 1000 字节，按单字节文本处理 */
    array vals[5] $200 TSVAL TSVAL1-TSVAL4;
    call missing(of vals[*]);

    _rem = strip(_raw_val);
    do _i = 1 to dim(vals) while(lengthn(strip(_rem)) > 0);
        if lengthn(strip(_rem)) <= 200 then do;
            vals[_i] = strip(_rem);
            _rem = "";
        end;
        else do;
            /* 若第 201 位恰好为空格，直接整取前 200 字符 */
            if substr(_rem, 201, 1) = " " then do;
                vals[_i] = substr(_rem, 1, 200);
                _rem = strip(substr(_rem, 202));
            end;
            else do;
                /* 在 200 字符内寻找最后一个空格实现按单词断行；无空格时硬切 200 字符不丢字 */
                _pos = findc(reverse(substr(_rem, 1, 200)), " ");
                if _pos > 0 then do;
                    _cut = 200 - _pos + 1;
                    vals[_i] = strip(substr(_rem, 1, _cut - 1));
                    _rem = strip(substr(_rem, _cut + 1));
                end;
                else do;
                    vals[_i] = substr(_rem, 1, 200);
                    _rem = strip(substr(_rem, 201));
                end;
            end;
        end;
    end;
    if not missing(_rem) then do;
        put 'ERROR: TSVAL 拆分后仍有剩余，需增加同标签续列。' tsparmcd=;
        abort cancel;
    end;

    /* 关键规则：TSVAL 及所有 TSVAL1..n 的 Label 必须完全相同！ */
    label TSVAL  = "Parameter Value"
          TSVAL1 = "Parameter Value"
          TSVAL2 = "Parameter Value"
          TSVAL3 = "Parameter Value"
          TSVAL4 = "Parameter Value";

    drop _raw_val _rem _i _pos _cut;
run;
```

---

### 联合模拟研究的核对方法

先把 TS 与方案、TA 和 DM 对齐。ABC-001 模拟方案设 2 臂、计划随机 4 人。6 人签署同意，其中 2 人筛选失败，故 `PLANSUB=4`、`ACTSUB=4`、`NARMS=2`。按入组清单取得 `SSTDTC=2024-02-20`，最终参与结束日为 `SENDTC=2024-03-28`。截止日期和截止说明共用 `TSGRPID=CUT1`。

本例试验意图 `TINDTP=TREATMENT`，试验类型 `TTYPE=SAFETY`。两者含义不同。`TRT` 和 `PCLAS` 分别对应 UNII 和 MED-RT，版本按所用术语资料填写。FDA 2508.1 会对版本缺失提示 SD1260。`FCNTRY` 的值用三字母国家码，当前 DICTNAM 中对应的词典名为 `ISO 3166`。教学模拟没有真实登记，单独注明不适用。正式研究须核对注册平台和登记号。

## 8. 常见错误与 Pinnacle 21 / FDA 常报问题

| # | 常见问题 | 典型 P21 提示方向 | 正确处理方式 |
|---:|---|---|---|
| 1 | 缺版本声明或写超长代码 `SDTMIGVER` | SD2280 / SD2281 / 超 8 字符 | 若接收方要求提交版本参数（§7.4.2 Assumption 2），须填 **`SDTIGVER = 3.4`** 与 **`SDTMVER = 2.0`**（具体必交清单依接收方技术指南确定） |
| 2 | 缺 `SSTDTC` / `SENDTC` 或非 ISO 8601 | FDA 2508.1 缺行分别为 SD2232 / SD2233，格式错误分别为 SD2247 / SD2248 | 严格 `YYYY-MM-DD`；未完成研究 `SENDTC` 按规定用 `TSVALNF` |
| 3 | `TSVAL` 与 `TSVALNF` 同时有值或同时为空 | 违反互斥约束 | 二选一互斥；`TSVAL` 空时 `TSVALCD`/`TSVCDREF`/`TSVCDVER` 也必空 |
| 4 | `TSVALNF` 自造 `NONE`/`MISSING` 或错引 `C66742` | 不在 ISO 21090 NullFlavor 中 | 用 `PINF`/`NA`/`UNK`/`NAV` 等标准值（OID `2.16.840.1.113883.5.1008`） |
| 5 | `TSVAL` 超 200 字符未拆，或 `TSVAL1` Label 加了数字 | Define/XPT 校验失败 | 拆成 `TSVAL1..n`，Label 全部固定 `"Parameter Value"` |
| 6 | 盲态写成 `BLIND`、期别写成 `PHASE`、频率写成 `DOSFREQ` | `CT2002`（可扩展码表 `C66738`，具体规则号与级别以目标 P21 规则库为准） | 以 `C66738` 为准：**`TBLIND`**、**`TPHASE`**、**`DOSFRQ`** |
| 7 | `AGEMIN`/`AGEMAX`/`LENGTH` 未用 ISO 8601 时长 | 写 `18` / `70 years` | 改为 `P18Y`、`P70Y`、`P12M`；无上限用 `TSVALNF="PINF"` |
| 8 | 有 `TSVALCD` 却缺 `TSVCDREF`（或反之自由文本乱填代码） | 编码三件套不一致 | `TITLE`/`PLANSUB` 留空；CT/UNII/SNOMED 填全 `TSVALCD`+`TSVCDREF` |
| 9 | `TSSEQ` 重复或缺失 | 主键 `STUDYID+TSPARMCD+TSSEQ` 冲突 | 保证同一 `TSPARMCD` 内 `TSSEQ` 唯一 |
| 10 | `NARMS` 与 `TA` 不一致或 `FCNTRY` 未覆盖 `DM.COUNTRY` | 跨表一致性错误 | 提交前写核对程序自动比对 `TA`/`DM`/`TI` |

---

## 9. v3.4 与 v3.3 差异（对照）

| 维度 | SDTMIG v3.3 | SDTMIG v3.4 | 升级影响与动作 |
|---|---|---|---|
| **章节编号** | 曾与 `TI` 顺序颠倒 | 修正为 **`7.4.2 TS`**（`7.4.2.1 Use of Null Flavor`） | 更新文档引用章节 |
| **旧 `Appendix C1`** | 含 `Trial Summary Codes` | **已彻底移除**（改引外部 CT 与 TS Codetable） | 必须查最新 NCI EVS `C66738`/`C67152` 及监管 TCG |
| **域级版本号** | `Version 3.2` | **已移除**（Appendix E §2.5） | Define-XML 不再声明域级版本号 |
| **版本声明取值** | `SDTIGVER=3.3`、`SDTMVER=1.7` | **`SDTIGVER=3.4`、`SDTMVER=2.0`** | 适用时按接收方要求同步更新 `TSVAL`（§7.4.2 Assumption 2） |
| **`TSSEQ` 定义** | 早期表述模糊 | 明确 *"ensure uniqueness within a parameter"* | 可按参数从 1 编号（与官方示例一致） |
| **`INDIC` 与 `TSGRPID`** | 说明较简略 | 明确健康受试者 PK 研究 `INDIC` 填 `TSVALNF=NA`；新增 Example 4 演示多阶段/多药 `TSGRPID` | 按新示例建模 |
| **变量数与结构** | 11 个变量 | **11 个变量**（不含扩展 `TSVAL1..n`，超长文本按需追加），结构不变 | 物理结构兼容 |

全项目级变化见 [[10_版本差异_v3.3与v3.4]]；全量核心参数见 [[CT_TS_试验汇总参数]]。

---

## 相关笔记

- [[00_SDTM教程总索引]]
- [[CT_TS_试验汇总参数]]
- [[CT_通用_基础受控术语]]
- [[07_受控术语与编码]]
- [[TA_试验臂]]
- [[TE_试验元素]]
- [[TI_入排标准]]
- [[TV_试验访视]]
- [[DM_人口学]]
- [[EX_暴露]]
- [[SV_受试者访视]]
- [[SUPP_补充限定]]
- [[RELREC_记录关系]]
- [[09_DefineXML与Pinnacle21]]
- [[10_版本差异_v3.3与v3.4]]
