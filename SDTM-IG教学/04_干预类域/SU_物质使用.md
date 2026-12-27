---
title: SU 物质使用（Substance Use）
tags:
  - SDTM
  - SDTMIG34
  - 干预类
  - SU
  - Spec参考
category: 干预类域
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
related:
  - "[[00_SDTM教程总索引]]"
  - "[[DM_人口学]]"
  - "[[CM_合并用药]]"
  - "[[ML_餐食]]"
  - "[[EX_暴露]]"
  - "[[AG_操作剂]]"
  - "[[SC_受试者特征]]"
  - "[[QS_问卷]]"
  - "[[SUPP_补充限定]]"
  - "[[RELREC_记录关系]]"
created: 2026-12-06
updated: 2026-12-20
---

# SU 物质使用（Substance Use）

> [!summary] 定位：写 SU Spec 的单点参考手册（无需再翻 IG 3.4）
> - SU 记录受试者对**烟草、酒精、咖啡因**等非治疗目的物质的日常/慢性使用情况（种类、量、单位、频次、起止或相对时间），既可以是常规基线生活习惯信息，也可以是戒烟/戒酒等研究的核心疗效/安全性终点。
> - 本文档完整收录 **SDTMIG v3.4 Section 6.1.6（PDF 第 129–133 页）** 及联动章节（Section 4.2.8.3 / 4.4.7 / 4.5.6 / Appendix E 6.1）的全部元数据、**37 个标准变量逐字规范**、**5 个常用可借用变量**、**核心 CT 摘要**、**5 条官方 Assumptions**、**官方完整 Example 1（PDF p.133 原表）**、**Spec/SAS 派生实战与 P21/cSDRG 对照**。
> - **关键避坑**　① **`SUDOSFRQ` 和 `SUROUTE` 的 Role 均为 `Record Qualifier`**。PDF p.130 原印 `Variable Qualifier`，两项均已由 [CDISC 官方勘误](https://www.cdisc.org/standards/foundational/sdtmig/sdtmig-v3-4) 更正。② **吸烟史 vs [[SC_受试者特征]]** 边界清晰划分；③ **包年数（Pack-Years）派生归 ADaM（如 `ADSL` / `ADSU`）**，一般不塞进 `SU` 标准列。
> - 大体积给药途径/频次/剂型码表见配套 [[CT_干预类_给药途径频次剂型]]。
> - Excel 可直接复制粘贴的 Spec 模板：[SU_Variables_IG34.csv](../11_Spec模板库/SU_Variables_IG34.csv)（UTF-8 with BOM，37 标准变量 + 5 常用可借用变量）。

分类：干预类域 ｜ 总索引：[[00_SDTM教程总索引]] ｜ 相关：[[DM_人口学]]、[[CM_合并用药]]、[[ML_餐食]]、[[SC_受试者特征]]、[[EX_暴露]]、[[QS_问卷]]

---

## 1. SU 定位与边界（放什么 / 不放什么）

SU（Substance Use）定义：*An interventions domain that contains substance use information that may be used to assess the efficacy and/or safety of therapies that look to mitigate the effects of chronic substance use.*

常见三类物质：
- **烟草**：香烟（`CIGARETTES`）、雪茄（`CIGARS`）、烟斗、嚼烟、电子烟等。
- **酒精**：啤酒（`BEER`）、葡萄酒（`WINE`）、烈酒等。
- **咖啡因**：咖啡（`COFFEE`）、茶（`TEA`）、含咖啡因饮料（如能量饮料/可乐）等。

| ✅ 放 SU（习惯性/嗜好性摄入） | ❌ 不放 SU（应放哪里） |
|---|---|
| 吸烟/饮酒/咖啡因的种类、每次量、单位、频次、起止或相对时间 | **以治疗为目的的物质**（如尼古丁贴片戒烟药、医用乙醇）→ [[CM_合并用药]] / [[AG_操作剂]] |
| 当前吸烟 / 既往吸烟（已戒烟年份）/ 咖啡因当日摄入 | **普通餐食、营养品、不含咖啡因饮料** → [[ML_餐食]] |
| 预指定物质使用清单（`SUPRESP`/`SUOCCUR`）及未收集（`SUSTAT="NOT DONE"`） | **研究规定的试验用酒精/尼古丁干预产品** → [[EX_暴露]] / [[EC_按收集方式记录的暴露]] |
| | 仅收集**静态个人属性/分类标签**（如“是否吸烟者”“婚姻状况”“学历”）→ [[SC_受试者特征]] *(见下方详解)* |
| | **吸烟包年数（Pack-Years）派生分析指标** → **ADaM（`ADSL` / `ADSU`）** *(若 CRF 原始直接采集则放 `SUPPSU`)* |
| | 标准化量表/烟酒依赖问卷的**原始逐题作答**（如 FTND、AUDIT）→ [[QS_问卷]] |

> [!important] 高频灵魂拷问：吸烟史到底放 `SU` 还是 [[SC_受试者特征]]（`SC`）？
> - **放 `SU`（Interventions，首选默认）**：凡收集了**具体物质**（香烟/雪茄/电子烟）、**消费量**（每天几支/几包）、**频次**（`QD`）、**起止日期/戒烟年份**或“当前/既往/从未”状态，以及项目涉及戒烟/呼吸/肿瘤/慢病分析时，一律放 **`SU`**。
> - **放 `SC`（Findings）**：仅当方案**只把“吸烟状态”作为极简受试者特征标签**（无物质/剂量/起止日期，与学历、职业、生育史并列在同一张基线特征表），少数研究才选择放 `SC`（注意避免同一受试者的吸烟史在 `SU` 与 `SC` 双重录入！）。

---

## 2. 数据集级元数据与物理结构（Datasets Spec 直接抄）

### 2.1 `Datasets` 表标准元数据

| 元数据属性 | 标准取值 | 备注 |
|---|---|---|
| Dataset Name | `SU` | 域缩写大写 |
| Filename | `su.xpt` | SAS Transport V5 文件名小写 |
| Dataset Label | `Substance Use` | ≤40 字符 |
| Class | `INTERVENTIONS` | 干预类 |
| Structure | `One record per substance type per reported occurrence per subject` | 每个受试者、每种物质、每次报告的使用一行 |
| Purpose | `Tabulation` | 制表数据集 |
| Repeating | `Yes` | 同一受试者可有多条记录 |
| IsReferenceData | `No` | 受试者级数据 |
| Primary Keys | `STUDYID`, `USUBJID`, `SUTRT`, `SUSTDTC` | 来自 `ALL_Datasets_IG34.csv` / IG 3.2.1 |
| 排序建议 | `STUDYID`, `USUBJID`, `SUSEQ` | 多访视收集时可加 `VISITNUM` |
| 配套数据集 | `SUPPSU`（`suppsu.xpt`） | 如 CRF 直接收集的包年数、非日周期总量 |
| 标准变量总数 | **37 个** | **Req 5 / Exp 0 / Perm 32**；**Char 31 / Num 6**（`SUSEQ`、`SUDOSE`、`SUDOSTOT`、`TAETORD`、`SUSTDY`、`SUENDY` 为 Num） |

### 2.2 常用按需借用的 5 个通用变量（Assumption 4b / 5 + §4.5.6）

除 37 个标准变量外，IG Assumption 4b 明确：**若物质使用在多个访视重复收集（访视型），必须添加 `VISITNUM`**（`VISIT` 与 `VISITDY` 为 Perm）。最常借用以下 5 个：

| 借用变量 | 官方 Variable Label | Type | CT / Format | Role | Core | 借用依据与用途 |
|---|---|---|---|---|---|---|
| `SUREASOC` | Reason for Occur Value | Char | — | Record Qualifier | Perm | v3.4 晋升标准变量（IG §4.5.6）：预指定物质 `SUOCCUR=Y/N` 的原因 |
| `VISITNUM` | Visit Number | Num | — | Timing | Perm | **Assumption 4b 明确要求**：按访视重复收集物质使用时添加 |
| `VISIT` | Visit Name | Char | — | Timing | Perm | Assumption 4b：配合 `VISITNUM` |
| `VISITDY` | Planned Study Day of Visit | Num | — | Timing | Perm | Assumption 4b：配合 `VISITNUM` |
| `SUDTC` | Date/Time of Collection | Char | `ISO 8601 datetime or interval` | Timing | Perm | 借自 Interventions 通用类：问卷/评估收集日期时间 |

---

## 3. 37 个标准变量全量规范表（Variables Spec 直接抄）

> Excel 直接复制粘贴模板：[SU_Variables_IG34.csv](../11_Spec模板库/SU_Variables_IG34.csv)（UTF-8 with BOM，另附上述 5 个常用可借用变量）。

### 3.1 功能分组速记导航（5 组共 37 个）

| 分组 | 回答的问题 | 包含变量 | 数量 |
|---|---|---|---|
| ① 标识类 | 谁、第几条、哪一组？ | `STUDYID`、`DOMAIN`、`USUBJID`、`SUSEQ`、`SUGRPID`、`SUSPID` | 6 |
| ② 主题与编码名 | 使用了什么物质？ | `SUTRT`、`SUMODIFY`、`SUDECOD` | 3 |
| ③ 分类、预指定与类别 | 大类/细分、问没问/用没用？ | `SUCAT`、`SUSCAT`、`SUPRESP`、`SUOCCUR`、`SUSTAT`、`SUREASND`、`SUCLAS`、`SUCLASCD` | 8 |
| ④ 消费量与方式 | 用了多少、什么单位/形态/频次/途径？ | `SUDOSE`、`SUDOSTXT`、`SUDOSU`、`SUDOSFRM`、`SUDOSFRQ`、`SUDOSTOT`、`SUROUTE` | 7 |
| ⑤ 时间与相对时点 | 什么时候开始/戒掉、是否持续？ | `TAETORD`、`EPOCH`、`SUSTDTC`、`SUENDTC`、`SUSTDY`、`SUENDY`、`SUDUR`、`SUSTRF`、`SUENRF`、`SUSTRTPT`、`SUSTTPT`、`SUENRTPT`、`SUENTPT` | 13 |

### 3.2 官方物理顺序 37 变量逐字规范表

| # | Variable Name | 官方 Variable Label | Type | CT / Codelist / Format¹ | Role | Core | Spec 常用 Origin | 中文释义与 CDISC Notes 完整细则 |
|---:|---|---|---|---|---|---|---|---|
| 1 | `STUDYID` | Study Identifier | Char | — | Identifier | **Req** | Protocol | 研究唯一编号；全库一致。 |
| 2 | `DOMAIN` | Domain Abbreviation | Char | `SU` | Identifier | **Req** | Assigned | 域两字符缩写，固定填 `"SU"`。 |
| 3 | `USUBJID` | Unique Subject Identifier | Char | — | Identifier | **Req** | Derived | 全局唯一受试者编号，与 `DM.USUBJID` 一致。 |
| 4 | `SUSEQ` | Sequence Number | **Num** | — | Identifier | **Req** | Derived | 域内受试者级唯一序号，可为任意有效数字。 |
| 5 | `SUGRPID` | Group ID | Char | — | Identifier | Perm | Assigned / CRF | 绑定同一受试者相关记录；**不得替代 `SUCAT`/`SUSCAT`**。 |
| 6 | `SUSPID` | Sponsor-Defined Identifier | Char | — | Identifier | Perm | CRF / Assigned | 申办方自定义引用号（如烟酒 CRF 行号）。 |
| 7 | `SUTRT` | Reported Name of Substance | Char | — | **Topic** | **Req** | CRF | 物质名（如 `"CIGARETTES"`、`"COFFEE"`）。 |
| 8 | `SUMODIFY` | Modified Substance Name | Char | — | Synonym Qualifier | Perm | Assigned | 若为编码修改了 `SUTRT`，将改写文本放此。 |
| 9 | `SUDECOD` | Standardized Substance Name | Char | `*` | Synonym Qualifier | Perm | Assigned / Derived | 若选择编码（如 WHO Drug），填词典标准名；须在 Define-XML `ExternalCodeList` 声明词典与版本。 |
| 10 | `SUCAT` | Category for Substance Use | Char | `*` | Grouping Qualifier | Perm | Assigned / CRF | 大类（如 `"TOBACCO"`、`"ALCOHOL"`、`"CAFFEINE"`）。 |
| 11 | `SUSCAT` | Subcategory for Substance Use | Char | `*` | Grouping Qualifier | Perm | Assigned / CRF | 细分（如 `"CIGARS"`、`"CIGARETTES"`、`"BEER"`、`"WINE"`）。 |
| 12 | `SUPRESP` | SU Pre-Specified | Char | `(NY)` | Variable Qualifier | Perm | Assigned / CRF | 是否预指定询问特定物质。仅 `"Y"` 或空。 |
| 13 | `SUOCCUR` | SU Occurrence | Char | `(NY)` | Record Qualifier | Perm | CRF | 预指定物质是否使用（`"Y"`/`"N"`）；非预指定为空。 |
| 14 | `SUSTAT` | Completion Status | Char | `(ND)` | Record Qualifier | Perm | CRF | 预指定时表示未回答；无清单时表示未评估（`"NOT DONE"` 或空）。 |
| 15 | `SUREASND` | Reason Substance Use Not Collected | Char | — | Record Qualifier | Perm | CRF | 未收集原因，与 `SUSTAT="NOT DONE"` 配套。 |
| 16 | `SUCLAS` | Substance Use Class | Char | `*` | Variable Qualifier | Perm | Assigned / Derived | 编码得到的物质类别；多类别遵循 IG §4.2.8.3 或省略。 |
| 17 | `SUCLASCD` | Substance Use Class Code | Char | `*` | Variable Qualifier | Perm | Assigned / Derived | `SUCLAS` 对应代码（PDF p.129 原表标 `*`）。 |
| 18 | `SUDOSE` | Substance Use Consumption | **Num** | — | Record Qualifier | Perm | CRF | 摄入量（数值型）。`SUDOSTXT` 有值时不填。 |
| 19 | `SUDOSTXT` | Substance Use Consumption Text | Char | — | Record Qualifier | Perm | CRF | 文本/范围摄入量。`SUDOSE` 有值时不填。 |
| 20 | `SUDOSU` | Consumption Units | Char | `(UNIT)` | Variable Qualifier | Perm | CRF | `SUDOSE`/`SUDOSTOT`/`SUDOSTXT` 的单位（`"oz"`、`"CIGARETTE"`、`"PACK"`、`"g"`）。 |
| 21 | `SUDOSFRM` | Dose Form | Char | `(FRM)` | Variable Qualifier | Perm | CRF | 剂型/形态（PDF p.130 绑定 **`(FRM)`**，如 `"INJECTABLE"`、`"LIQUID"`、`"POWDER"`）。 |
| 22 | `SUDOSFRQ` | Use Frequency Per Interval | Char | `(FREQ)` | **Record Qualifier** | Perm | CRF | 频次（Example 1 用 `"QD"`）。*注：PDF p.130 原印 `Variable Qualifier`，已按 CDISC 官方 Errata 与 Appendix E 6.1 更正为 `Record Qualifier`。* |
| 23 | `SUDOSTOT` | Total Daily Consumption | **Num** | — | Record Qualifier | Perm | CRF | 每日总量（单位同 `SUDOSU`）；非日周期汇总值存 `SUPPSU`。 |
| 24 | `SUROUTE` | Route of Administration | Char | `(ROUTE)` | **Record Qualifier** | Perm | CRF | 途径（如 `"ORAL"`、`"INTRAVENOUS"`）。*注：PDF p.130 原印 `Variable Qualifier`，已按 CDISC 官方 Errata 更正为 `Record Qualifier`。* |
| 25 | `TAETORD` | Planned Order of Element within Arm | **Num** | — | Timing | Perm | Derived | 开始所在元素的计划顺序号；入组前开始为空。 |
| 26 | `EPOCH` | Epoch | Char | `(EPOCH)` | Timing | Perm | Derived | 开始所属试验阶段；入组前开始为空。 |
| 27 | `SUSTDTC` | Start Date/Time of Substance Use | Char | `ISO 8601 datetime or interval` | Timing | Perm | CRF | 开始日期时间（ISO 8601，允许部分日期不补全）。 |
| 28 | `SUENDTC` | End Date/Time of Substance Use | Char | `ISO 8601 datetime or interval` | Timing | Perm | CRF | 结束日期时间（ISO 8601，如戒烟年份 `"2003"`）。 |
| 29 | `SUSTDY` | Study Day of Start of Substance Use | **Num** | — | Timing | Perm | Derived | 相对 `DM.RFSTDTC` 的开始研究日（无第 0 天）。 |
| 30 | `SUENDY` | Study Day of End of Substance Use | **Num** | — | Timing | Perm | Derived | 相对 `DM.RFSTDTC` 的结束研究日（无第 0 天）。 |
| 31 | `SUDUR` | Duration of Substance Use | Char | `ISO 8601 duration` | Timing | Perm | CRF | CRF 直接收集的持续时间；不得由起止推算。 |
| 32 | `SUSTRF` | Start Relative to Reference Period | Char | `(STENRF)` | Timing | Perm | CRF / Derived | 开始相对研究参考期（`RFSTDTC`~`RFENDTC`）的关系；见 §4.4.7。 |
| 33 | `SUENRF` | End Relative to Reference Period | Char | `(STENRF)` | Timing | Perm | CRF / Derived | 结束相对研究参考期的关系（如 `"PRIOR"`、`"ONGOING"`）。 |
| 34 | `SUSTRTPT` | Start Relative to Reference Time Point | Char | `(STENRF)` | Timing | Perm | CRF / Derived | 开始相对参照时点（`SUSTTPT`）的关系；见 §4.4.7。 |
| 35 | `SUSTTPT` | Start Reference Time Point | Char | — | Timing | Perm | CRF / Assigned | `SUSTRTPT` 指向的参照时点或 ISO 日期。 |
| 36 | `SUENRTPT` | End Relative to Reference Time Point | Char | `(STENRF)` | Timing | Perm | CRF / Derived | 结束相对参照时点（`SUENTPT`）的关系；见 §4.4.7。 |
| 37 | `SUENTPT` | End Reference Time Point | Char | — | Timing | Perm | CRF / Assigned | `SUENRTPT` 指向的参照时点或 ISO 日期。 |

> **原印与实施**　PDF p.130 将 `SUDOSFRQ`、`SUROUTE` 印为 `Variable Qualifier`。CDISC 勘误将两者均更正为 `Record Qualifier`，`SUDOSFRQ` 还可对照 Appendix E 6.1（p.455）。

---

## 4. 固定受控术语（CT）摘要

通用 `(NY)`/`(ND)`/`(EPOCH)`/`(STENRF)` 详见 [[CT_通用_基础受控术语]]；大体积 `(UNIT)`/`(FRM)`/`(FREQ)`/`(ROUTE)` 见配套 [[CT_干预类_给药途径频次剂型]]。

| 代码表 | 对应变量 | 常用 Submission Value 示例 | 避坑提示 |
|---|---|---|---|
| `UNIT` (`C71620`) | `SUDOSU` | `PACK`、`CUP`、`CIGARETTE`、`oz`、`g` | 严格核对 CT Excel 是否含 `PACK`/`CUP`（若为可扩展码表且缺失，Define 中标 `Extended`） |
| `FREQ` (`C71113`) | `SUDOSFRQ` | **`QD`**（官方 Example 1 使用！）、`EVERY WEEK`、`BID` | 勿自造 `"PER DAY"` 替代 CT 词 **`QD`**，也勿误填非官方 Submission Value `QW`（若项目锁定 CT 无对应值再核实扩展） |
| `FRM` (`C66726`) | `SUDOSFRM` | `LIQUID`、`POWDER`、`INJECTABLE` | PDF p.130 绑定 **`(FRM)`**，非自由文本 `*` |
| `ROUTE` (`C66729`) | `SUROUTE` | `ORAL`、`INTRAVENOUS`、`RESPIRATORY (INHALATION)` | 吸烟途径勿简写 `INHALATION` |
| `STENRF` (`C66728`) | `SUSTRF`/`SUENRF`/`SUSTRTPT`/`SUENRTPT` | `BEFORE`、`ONGOING`、`PRIOR`、`AFTER` | 并非全部值均可用于每个变量，见 IG §4.4.7 |

---

## 5. IG 3.4 官方 5 条 Assumptions 逐条精讲（PDF p.131–132）

| 编号 | 主题 | 官方规则核心内容与 Spec 落地要求 |
|---|---|---|
| **1** | 收集粒度与方式 | 物质使用信息可独立于计划评估，也可为关键结局。很多试验只问“是否吸过烟？”，此时无需提交大量限定词；SU 同时支持预指定清单与自由文本记录。 |
| **2a–c** | 描述与编码 | `SUTRT` 为 Topic 且必填；编码时可选填 `SUMODIFY`；`SUDECOD` 源自标准词典（如 WHO Drug），须在 Define-XML `ExternalCodeList` 声明词典名与版本。 |
| **3a–b** | 分类与分组 | `SUCAT`/`SUSCAT` **不应与 `SUDECOD` 或 `SUTRT` 冗余**，应提供不同划分视角（例如按临床关心的“疑似阿片类”建独立分类）；`SUGRPID` 用于绑定相关记录，不得替代 `SUCAT`/`SUSCAT`。 |
| **4a–b** | 时间与访视 | `SUSTDTC`/`SUENDTC` 按需填充；**若在多个访视重复收集（visit-based），必须添加 `VISITNUM`**（`VISITDY`/`VISIT` 为 Perm）。 |
| **5** | 不常用变量 | 可追加 Interventions 类其他限定词，但通常不使用：`--MOOD`、`--LOT`。 |

> [!warning] IG 3.4 原文 2 处小笔误
> 1. **Example 1 Row 1 正文（p.132）**：原文误印 `"SUENTTP = 2006-01-01"`，正确变量名是 **`SUENTPT`**。
> 2. **给药频次与途径的角色**　`SUDOSFRQ`、`SUROUTE` 均按勘误填 `Record Qualifier`。验证器提示有差异时，核对所用规则版本。

---

## 6. 核心难点深度剖析

### 6.1 “当前吸烟 vs 既往吸烟 vs 从不吸烟 vs 没问到”四态矩阵

| 状态 | 建记录吗？ | `SUOCCUR` / `SUSTAT` | 绝对日期 (`SUSTDTC`/`SUENDTC`) | 相对时点 (`SUSTTPT`/`SUSTRTPT`/`SUENTPT`/`SUENRTPT`) |
|---|---|---|---|---|
| **当前吸烟**（如 2 包/天） | ✅ 建 | 均空（或 `SUPRESP=Y`, `SUOCCUR=Y`） | 均空（若知开始日期则填 `SUSTDTC`） | `SUSTTPT=评估日`, `SUSTRTPT=BEFORE`, `SUENTPT=评估日`, `SUENRTPT=ONGOING` |
| **既往吸烟**（如 2003 戒烟） | ✅ 建 | 均空（或 `SUPRESP=Y`, `SUOCCUR=Y`） | **`SUENDTC="2003"`**（部分日期不补全） | `SUSTTPT=评估日`, `SUSTRTPT=BEFORE`；**`SUENTPT`/`SUENRTPT` 留空** |
| **从不吸烟** | 可不建，**或**建阴性行 | 若建：`SUPRESP=Y`, **`SUOCCUR="N"`** | 均空 | 均空（剂量/频次也均空） |
| **未收集/未作答** | ✅ 建议建 | **`SUSTAT="NOT DONE"`** + `SUREASND`（`SUOCCUR` 空） | 均空 | 均空 |

> **黄金原则**：**能用绝对日期就用绝对日期；不知绝对日期才用相对时点兜底**。切勿同时填 `SUENDTC="2003"` 又填 `SUENRTPT="ONGOING"`。

### 6.2 吸烟“包年数（Pack-Years）”放 `SDTM SU` 还是 `ADaM`？

**公式**：$\text{Pack-Years} = \text{每日包数} \times \text{吸烟年数}$（1 包通常定义为 20 支）。
- **最佳实践**：**派生计算归 `ADaM`（如 `ADSL` 的自定义衍生变量或 `ADSU`）**，不在 `SDTM SU` 中硬造 `PACKYR` 列！
- **例外**：如果 **CRF 上直接收集了“包年数”数值**（作为原始收集字段，而非编程推算），应存入 **`SUPPSU`**（如 `QNAM="SUPACKYR"`、`QLABEL="Pack Years"`、`QORIG="CRF"`），同时在 `SU` 保留基础的 `SUDOSE`/`SUDOSU`/`SUDOSFRQ` 与起止时间供溯源。

---

## 7. IG 3.4 官方 Example 1 完整精编（PDF p.132–133）

背景：CRF 收集 ① 吸烟状态（当前/既往/从未、每日包数、戒烟年份）和 ② 当日咖啡因摄入（饮料种类、杯数）。“从不吸烟”且“当日无咖啡因摄入”的受试者本例未建记录（亦可选建 `SUOCCUR="N"` 行）。

**`su.xpt`**（**严格逐字还原 PDF p.133 原表**，注意 `SUDOSFRQ = QD`！）

| Row | STUDYID | DOMAIN | USUBJID | SUSEQ | SUTRT | SUCAT | SUSTAT | SUREASND | SUDOSE | SUDOSU | SUDOSFRQ | SUSTDTC | SUENDTC | SUSTTPT | SUSTRTPT | SUENTPT | SUENRTPT |
|---:|---|---|---|---:|---|---|---|---|---:|---|---|---|---|---|---|---|---|
| 1 | 1234 | SU | 1234005 | 1 | CIGARETTES | TOBACCO | | | 2 | PACK | QD | | | 2006-01-01 | BEFORE | 2006-01-01 | ONGOING |
| 2 | 1234 | SU | 1234005 | 2 | COFFEE | CAFFEINE | | | 3 | CUP | QD | 2006-01-01 | 2006-01-01 | | | | |
| 3 | 1234 | SU | 1234006 | 1 | CIGARETTES | TOBACCO | | | 1 | PACK | QD | | 2003 | 2006-03-15 | BEFORE | | |
| 4 | 1234 | SU | 1234006 | 2 | TEA | CAFFEINE | | | 1 | CUP | QD | 2006-03-15 | 2006-03-15 | | | | |
| 5 | 1234 | SU | 1234006 | 3 | COFFEE | CAFFEINE | | | 2 | CUP | QD | 2006-03-15 | 2006-03-15 | | | | |
| 6 | 1234 | SU | 1234007 | 1 | CIGARETTES | TOBACCO | NOT DONE | Subject left office before CRF was completed | | | | | | | | | |
| 7 | 1234 | SU | 1234007 | 2 | CAFFEINE | CAFFEINE | NOT DONE | Subject left office before CRF was completed | | | | | | | | | |

**要点解读**：
- 行 1（当前吸烟者）：起止相对时点成对指向评估日 `2006-01-01`（`BEFORE` → `ONGOING`）。
- 行 3（既往吸烟者）：只填 `SUSTTPT`/`SUSTRTPT`（开始日期未知）；结束日期已知为部分日期 `2003`，故放 `SUENDTC` 且**不填** `SUENTPT`/`SUENRTPT`。
- 行 6–7（漏收/未完访）：使用 **`SUSTAT = "NOT DONE"`** + `SUREASND`，**严禁**错写成 `SUOCCUR = "N"`。

---

## 8. Spec 撰写与 SAS 编程派生实战手册

### 8.1 编写 SU Spec 的必检清单

| Spec 工作表 | 必检项 |
|---|---|
| **`Datasets`** | Dataset=`SU`、Label=`Substance Use`、Class=`INTERVENTIONS`、Keys=`STUDYID, USUBJID, SUTRT, SUSTDTC`、Repeating=`Yes`。 |
| **`Variables`** | 按 37 个官方物理顺序排列；区分 6 个 `Num` 与 31 个 `Char`；多访视收集务必加 `VISITNUM`（Assumption 4b）；**按官方勘误将 `SUDOSFRQ` 和 `SUROUTE` 的 Role 均设为 `Record Qualifier`**。 |
| **`Methods`** | 写明 **SU vs CM/ML/SC/QS 分域原则**、四态（当前/既往/从不/未答）映射逻辑、部分日期与研究日算法、`SUCAT`/`SUSCAT` 与 `SUDECOD` 非冗余说明、包年数归 `ADaM`（或 CRF 原值存 `SUPPSU`）。 |
| **`CodeLists`** | 绑定 `(NY)`/`(ND)`/`(UNIT)`/`(FRM)`/`(FREQ)`/`(ROUTE)`/`(EPOCH)`/`(STENRF)`；若使用 WHO Drug 编码 `SUDECOD`/`SUCLAS`，配置 `ExternalCodeList`。 |

### 8.2 SAS 编程核心派生模板（含当前/既往吸烟四态映射）

```sas
/* 1. SU 核心清洗、相对时点与研究日计算（假定 raw_su 已与 dm.RFSTDTC 合并） */
data su_prep;
    length STUDYID $20 DOMAIN $2 USUBJID $40 SUTRT $200 SUCAT SUSCAT $60
           SUPRESP SUOCCUR $1 SUSTAT $8 SUREASND $200
           SUDOSTXT $40 SUDOSU $40 SUDOSFRM $60 SUDOSFRQ $40 SUROUTE $60
           SUSTDTC SUENDTC $40 SUSTRTPT SUENRTPT $20 SUSTTPT SUENTPT SUDUR $40;
    set raw_su;

    DOMAIN = 'SU';
    SUTRT  = strip(upcase(raw_substance));

    /* 吸烟四态映射示例 */
    if raw_smk_status = 'CURRENT' then do;
        if not missing(suendtc) then put 'WARNING: CURRENT 与结束日期冲突，需回查。' usubjid= suendtc=;
        call missing(suendtc,suendy);
        SUSTTPT  = strip(raw_assess_dtc);
        SUSTRTPT = 'BEFORE';
        SUENTPT  = strip(raw_assess_dtc);
        SUENRTPT = 'ONGOING';
    end;
    else if raw_smk_status = 'FORMER' then do;
        SUSTTPT  = strip(raw_assess_dtc);
        SUSTRTPT = 'BEFORE';
        /* SUENDTC 保留部分日期如 '2003'，不得填 SUENTPT/SUENRTPT */
        call missing(SUENTPT, SUENRTPT);
    end;
    else if raw_smk_status = 'NOT DONE' then do;
        SUSTAT = 'NOT DONE';
        SUREASND = strip(raw_reason_nd);
        /* 先保留源表供核查，只清理本例中属于实际使用的信息。 */
        call missing(suoccur,sudose,sudosu,sudosfrq,sudostxt,sudosfrm,sudostot,
                     suroute,sudur,sustdtc,suendtc,sustdy,suendy,susttpt,sustrtpt,suentpt,suenrtpt);
    end;

    /* 预指定逻辑兜底 */
    if SUPRESP ne 'Y' then call missing(SUOCCUR);
    if SUSTAT = 'NOT DONE' then call missing(SUOCCUR);
    else call missing(SUREASND);

    /* 研究日计算（无第 0 天；部分日期如 '2003' 不计算） */
    if index(strip(RFSTDTC), '/') = 0 and prxmatch('/^\d{4}-\d{2}-\d{2}(T\d{2}(:\d{2}(:\d{2}(\.\d+)?)?)?(Z|[+-]\d{2}:\d{2})?)?$/', strip(RFSTDTC)) then do;
        _rfdt = input(substr(strip(RFSTDTC), 1, 10), ?? yymmdd10.);
        if index(strip(SUSTDTC), '/') = 0 and prxmatch('/^\d{4}-\d{2}-\d{2}(T\d{2}(:\d{2}(:\d{2}(\.\d+)?)?)?(Z|[+-]\d{2}:\d{2})?)?$/', strip(SUSTDTC)) and not missing(_rfdt) then do;
            _st = input(substr(strip(SUSTDTC), 1, 10), ?? yymmdd10.);
            if not missing(_st) then SUSTDY = _st - _rfdt + (_st >= _rfdt);
        end;
        if index(strip(SUENDTC), '/') = 0 and prxmatch('/^\d{4}-\d{2}-\d{2}(T\d{2}(:\d{2}(:\d{2}(\.\d+)?)?)?(Z|[+-]\d{2}:\d{2})?)?$/', strip(SUENDTC)) and not missing(_rfdt) then do;
            _en = input(substr(strip(SUENDTC), 1, 10), ?? yymmdd10.);
            if not missing(_en) then SUENDY = _en - _rfdt + (_en >= _rfdt);
        end;
    end;
    drop _rfdt _st _en;
run;

/* 2. 排序并生成唯一 SUSEQ */
proc sort data=su_prep;
    by STUDYID USUBJID SUCAT SUSTDTC SUTRT;
run;

data su;
    set su_prep;
    by STUDYID USUBJID;
    if first.USUBJID then SUSEQ = 0;
    SUSEQ + 1;
run;
```

---

## 9. 与其他域的跨表一致性勾稽矩阵

| 关联域 | 关键勾稽规则（QC 必查） |
|---|---|
| [[DM_人口学]] | `SU.USUBJID ⊆ DM.USUBJID`；`SUSTDY`/`SUENDY` 与 `DM.RFSTDTC` 严格对齐（无第 0 天）。 |
| [[CM_合并用药]] | 戒烟替代药（如尼古丁贴片/伐尼克兰）放 **CM**，日常烟草放 **SU**；排查是否混用。 |
| [[ML_餐食]] | 含咖啡因饮料放 **SU**；不含咖啡因的普通饮料/食物放 **ML**。 |
| [[SC_受试者特征]] | 核查吸烟史未同时冗余录入 `SU` 与 `SC`（明确项目级唯一归属）。 |
| [[QS_问卷]] | 标准化烟酒量表（FTND/AUDIT）原始作答放 `QS`，结构化消费量放 `SU`。 |
| [[SUPP_补充限定]] | `SUPPSU` 的 `RDOMAIN='SU'`、`IDVAR='SUSEQ'`；CRF 原始包年数或非日总量存此。 |
| ADaM `ADSL`/`ADSU` | **包年数（Pack-Years）派生与吸烟分层标志**统一在 ADaM 实现并溯源至 `SU`。 |

---

## 10. 常见错误清单 + Pinnacle 21 核查对照与 cSDRG 模板

### 10.1 高频错误快速自查表

| 类别 | 典型错误 | 正确做法 |
|---|---|---|
| **分域** | 把尼古丁贴片（戒烟药）写进 SU；把咖啡写进 ML | 治疗药 → [[CM_合并用药]]；含咖啡因饮料 → SU |
| **状态混淆** | 把“未评估/没问到”写成 `SUOCCUR="N"` | 应 `SUSTAT="NOT DONE"` + `SUREASND`；`SUOCCUR="N"` 代表确定没用 |
| **相对时点** | 填了 `SUSTRTPT` 却缺 `SUSTTPT`；或既有 `SUENDTC="2003"` 又填 `SUENRTPT="ONGOING"` | 相对时点成对填写；已知绝对结束日期时不填 `SUENRTPT`/`SUENTPT` |
| **CT** | `SUDOSFRQ` 填自由文本 `"PER DAY"` 替代 `QD`；`SUDOSFRM` 当自由文本 | 按 `(FREQ)`/`(FRM)` 映射标准 CT（如 `QD`、`LIQUID`） |
| **角色** | 忽视 `SUDOSFRQ` 在 PDF 正文与 Appendix E 的差异 | 跑锁定 P21 核验并按规则库对齐，必要时在 cSDRG 说明 |
| **派生越界** | 在 `SU` 里自造 `PACKYR` 列 | 派生包年数归 ADaM；仅 CRF 直接采集的原始值放 `SUPPSU` |
| **访视缺失** | 多访视重复询问却未借用 `VISITNUM` | 按 Assumption 4b 添加 `VISITNUM` |

### 10.2 高频 Pinnacle 21（SDTMIG 3.4）核查提示与 cSDRG 说明模板

| 检查点（编号与级别以目标 P21 规则库为准） | 常见触发原因 | 是真错吗？ / 处理与 cSDRG 话术 |
|---|---|---|
| 缺少 Req `SUTRT` | `SUTRT` 为空 | **真错，必改**。 |
| `SUDOSFRQ`、`SUROUTE` 变量角色 | 沿用 PDF p.130 的 `Variable Qualifier` | 按官方勘误将 Spec 与 Define-XML 两项均设为 `Record Qualifier`。若工具提示有差异，核对规则库版本并记录原因。 |
| `CT2002`（可扩展码表术语检查：`SUDOSU`/`SUDOSFRQ`/`SUDOSFRM` 非 CT；具体规则号与级别以目标 P21 规则库为准） | 未映射标准 CT | 确认是否属可扩展码表新增值（如 `PACK`/`CUP`），否则修正为标准 CT。 |
| 状态与结果互斥检查点（`SUSTAT="NOT DONE"` 逻辑冲突；具体规则号以目标 P21 规则库为准） | 同时填 `SUOCCUR` 或明确未做且已采原因却缺 `SUREASND` | **真错，必改**。 |
| `SUDOSE` 与 `SUDOSTXT` 同时非空 | 互斥冲突 | **真错，必改**。 |
| `SUENDTC` 早于 `SUSTDTC` | 录入错误 | **真错，必改**。 |

---

## 11. SDTMIG v3.4 vs v3.3 完整差异清单（含 Appendix E 6.1 p.455）

| 变更项 | SDTMIG v3.3 | SDTMIG v3.4 | Spec 升级动作 |
|---|---|---|---|
| **标准变量集** | 37 个 | 37 个（无增删） | 维持 37 列结构 |
| **`SUDOSFRQ` Role** | `Variable Qualifier` | 按 Appendix E 6.1 与官方勘误更正为 `Record Qualifier` | 同步 Spec 和 Define-XML |
| **`SUROUTE` Role** | `Variable Qualifier` | **已按 SDTMIG v3.4 官方勘误由原表 `Variable Qualifier` 更正为 `Record Qualifier`** | 同步 Spec/Define-XML 为 `Record Qualifier`（按锁定 P21 规则库核实） |
| **ISO 8601 格式描述** | 笼统 `ISO 8601` | 细化为 `ISO 8601 datetime or interval` / `ISO 8601 duration` | 更新 Spec Format 列 |
| **通用变量 `--REASOC`** | 仅作补充限定词 | 晋升为 SDTM v2.0 标准变量（可按需借用 `SUREASOC`） | 预指定未用有原因时优先用 `SUREASOC` |
| **结构 / Key / 示例** | 相同 | 不变（Example 1 延续，注意 PDF p.132 `SUENTTP` 为原文笔误） | `TS` 升级 `SDTIGVER=3.4`、`SDTMVER=2.0` |

---

## 12. 原文页码速查与进阶自测题

### 12.1 原文页码速查（`SDTMIG_v3.4.pdf`）

| 内容 | PDF 页码 |
|---|---|
| 6.1.6 SU Description / Specification（37 标准变量） | 129–131 |
| SU Assumptions 1–5（粒度、编码、非冗余分类、访视、不常用变量） | 131–132 |
| SU Example 1 说明与 `su.xpt` 完整原表 | 132–133 |
| 联动参考：4.4.7 相对时间 / 4.5.6 `--REASOC` / Appendix E 6.1 | 47–48 / 57 / 455 |

### 12.2 进阶自测题（7 题，点击展开答案）

> [!question]- 题 1：在 SDTMIG v3.4 中，`SUDOSFRQ` 的 Role 有什么特别需要注意的“文档内部不一致”？
> PDF p.130 原印 `Variable Qualifier`，Appendix E 6.1（p.455）已说明频次变量改为 `Record Qualifier`。CDISC 官方勘误同时确认了 `SUDOSFRQ` 和 `SUROUTE` 均使用 `Record Qualifier`。

> [!question]- 题 2：吸烟史记录在什么时候放 `SU`，什么时候可以放 `SC`？
> 只要收集了具体物质、消费量、频次、起止/戒烟时间或“当前/既往/从未”状态，**默认首选放 `SU`**。仅当方案把它当作极简静态个人特征标签（无剂量/起止日期）且与学历、职业等并列收集时，才考虑放 [[SC_受试者特征]]——但绝不可在两个域重复录入。

> [!question]- 题 3：受试者报告“目前每天吸 2 包烟”与“2003 年戒烟（此前每天 1 包）”，两条记录在绝对日期与相对时点上分别怎么填？
> ① **当前吸烟**：`SUSTTPT=评估日`、`SUSTRTPT="BEFORE"`、`SUENTPT=评估日`、`SUENRTPT="ONGOING"`，`SUSTDTC`/`SUENDTC` 均空。  
> ② **既往吸烟**：`SUSTTPT=评估日`、`SUSTRTPT="BEFORE"`，**`SUENDTC="2003"`**（部分日期不补全），且**`SUENTPT`/`SUENRTPT` 必须留空**。

> [!question]- 题 4：吸烟“包年数（Pack-Years）”应该在 `SDTM SU` 里派生一列 `PACKYR` 吗？
> **不应该。** `SDTM` 不应存放派生分析指标，**包年数计算应归 `ADaM`（如 `ADSL` / `ADSU`）**。仅当 CRF 上直接采集了包年数原始值时，才存入 **`SUPPSU`**（如 `QNAM="SUPACKYR"`）。

> [!question]- 题 5：受试者访视提前离开导致吸烟问题根本没问到，该填 `SUOCCUR = "N"` 还是 `SUSTAT = "NOT DONE"`？
> 填 **`SUSTAT = "NOT DONE"`** 并补充 **`SUREASND`**（如 `"Subject left office before CRF was completed"`），同时 `SUOCCUR` 留空。`SUOCCUR = "N"` 只表示“问过了、受试者明确表示未使用”。

> [!question]- 题 6：在 `SU` 标准变量表中，`SUDOSFRM` 绑定的是自由文本 `*` 还是受控术语 `(FRM)`？Example 1 中 `SUDOSFRQ` 用了什么值？
> SDTMIG v3.4 PDF 第 130 页原表中 **`SUDOSFRM` 绑定的是 `(FRM)`**（部分旧笔记误标为 `*`）；Example 1（p.133）中 `SUDOSFRQ` 统一使用 **`QD`**（而非 `"PER DAY"`）。

> [!question]- 题 7：如果方案在筛选期、第 4 周、第 12 周重复询问受试者每周饮酒量，应该给 `SU` 添加什么关键 Timing 变量？
> 根据 **Assumption 4b**，必须添加 **`VISITNUM`**（`VISIT` 与 `VISITDY` 作为可选 Perm 一并配合）。

---

## 相关笔记

- [[00_SDTM教程总索引]]
- [[03_域的分类与数据集结构]]
- [[04_变量角色与Core属性]]
- [[05_变量命名与派生规则]]
- [[06_日期时间与ISO8601]]
- [[07_受控术语与编码]]
- [[CT_通用_基础受控术语]]
- [[DM_人口学]]
- [[CM_合并用药]]
- [[ML_餐食]]
- [[EX_暴露]]
- [[AG_操作剂]]
- [[SC_受试者特征]]
- [[QS_问卷]]
- [[SUPP_补充限定]]
- [[RELREC_记录关系]]
- [[09_DefineXML与Pinnacle21]]
- [[10_版本差异_v3.3与v3.4]]
