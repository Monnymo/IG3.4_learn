---
title: SR 皮肤反应（Skin Response）
tags:
  - SDTM
  - SDTMIG34
  - 发现类About
  - SR
  - Skin Response
  - Spec参考
category: 发现类About
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
related:
  - "[[00_SDTM教程总索引]]"
  - "[[FA_发现类About总论]]"
  - "[[08_关系结构总览_SUPP_RELREC_POOLDEF]]"
  - "[[EX_暴露]]"
  - "[[AG_操作剂]]"
  - "[[AE_不良事件]]"
  - "[[SUPP_补充限定]]"
  - "[[RELREC_记录关系]]"
  - "[[IS_免疫原性样本评估]]"
  - "[[DM_人口学]]"
created: 2026-12-06
updated: 2026-12-20
---

# SR 皮肤反应（Skin Response）

> [!summary] 定位：写 SR Spec 的单点参考手册（无需再翻 IG 3.4）
> - SR 是 **Findings About 类的独立命名专域**（`DOMAIN = "SR"`，非 `"FA"`），专门用于提交**皮肤对抗原/激发物质的免疫反应读数**（如过敏原皮肤点刺/划痕/皮内试验、结核菌素 PPD 试验）。
> - 本文档完整收录 **SDTMIG v3.4 Section 6.4.5（PDF 第 375–381 页）** 及 Appendix E（p.458）的全部元数据：**39 个标准变量 + 4 个常用追加变量（含 v3.4 Example 1 新用 `FOCID` 与可追加 `SRCLSIG`/`SRLNKID`/`SRLNKGRP`）**、**Assumptions 1–4 与 16 个排除变量清单**、**3 个官方案例（含 `EX`/`AG` + `RELREC` 联动）**、**Spec/SAS 实战与 P21/cSDRG 对照**。
> - Excel 可直接复制粘贴的 Spec 模板：[SR_Variables_IG34.csv](../11_Spec模板库/SR_Variables_IG34.csv)（39 标准变量 + 4 允许追加通用变量）。

分类：发现类About ｜ 总索引：[[00_SDTM教程总索引]] ｜ 相关：[[FA_发现类About总论]]、[[EX_暴露]]、[[AG_操作剂]]、[[AE_不良事件]]、[[RELREC_记录关系]]、[[SUPP_补充限定]]

---

## 1. SR 定位与边界（放什么 / 严禁放什么）

> [!warning] 最易踩的红线：SR 不用于疫苗接种后的反应原性事件或普通注射部位反应！
> SDTMIG v3.4 **Assumption 2（p.377）** 明确规定：
> *"This domain is intended specifically for tests of the immune response to substances that are intended to provoke such a response (e.g., allergens used in allergy testing). **SR is not intended for other injection-site reactions, including reactogenicity events that may follow a vaccine administration.**"*
> - **判断准绳不是“皮肤有没有红肿硬结”，而是“给药目的”**：
>   - 为了**“检测/激发皮肤免疫反应”**而故意将抗原/过敏原引入皮肤（点刺、划痕、皮内 PPD）→ **`SR`**；
>   - 为了**“预防/治疗”**给药（疫苗接种、药物皮下注射）后出现的红斑、硬结、肿胀、疼痛、瘙痒等反应原性事件 → **`AE`**（若有分时点测量，用 **`FAAE`** 关联 `AE`）！

| ✅ 放 SR | ❌ 不放 SR（应放哪里） |
|---|---|
| 过敏原皮肤试验（点刺 skin-prick、划痕 skin-scratch、皮内 intradermal）的风团/红晕/硬结直径与反应分级 | 疫苗接种后的反应原性事件、普通药物注射部位反应、输液反应 → [[AE_不良事件]]（分时点测量进 [[FA_发现类About总论]] / `faae.xpt`） |
| 递增浓度抗原的剂量-反应测试（如 Johnson Grass 0.05/0.10/0.15/0.20 BAU/mL、Dog Epi IgG 0–2 mg） | 抗原/激发物质本身的给药剂量、途径、体积、时间 → 研究产品放 [[EX_暴露]]，操作辅助剂（如 PPD-S）放 [[AG_操作剂]] |
| 同次皮试的阳性对照（如 Histamine Control 10 mg/mL）与阴性对照 | 血清特异性 IgE、中和抗体滴度等**体外实验室检测** → [[LB_实验室检查]] / [[IS_免疫原性样本评估]] |
| 结核菌素 PPD（Mantoux 法）硬结最长径、水疱指示与独立判读结论（`POSITIVE`/`NEGATIVE`） | 皮肤试验期间出现的全身过敏反应（anaphylaxis）或严重局部坏死等非预期不良事件 → [[AE_不良事件]] |

### 1.1 SR 与 FA 的关系对比

SR 本质上是“穿了专属马甲的 FA”——当某一类 Findings About 数据量足够大、指标高度规范且具备专属 CT（`(SRTESTCD)`/`(SRTEST)`）时，IG 赋予它独立两位代码 `SR`。**全部 Findings About 通用规矩在 SR 同样适用**，主要差异如下：

| 对比项 | `FA`（通用 Findings About） | `SR`（皮肤反应专域） |
|---|---|---|
| `DOMAIN` 与前缀 | `FA` / `FA--` | `SR` / `SR--`（**绝不能写进 `fa.xpt`**） |
| 对象变量（Req） | `FAOBJ` | `SROBJ` |
| 专属 CT | `(FATESTCD)` 通用 + 多治疗领域 CT | `(SRTESTCD)` / `(SRTEST)` 专属 CT |
| **`--ORRESU`/`--STRESN`/`--STRESU` 的 Core** | **`Perm`** | **`Exp` ★**（皮肤试验核心结果为带单位数值） |
| 规范表变量数 | 30 个（不含 `--REFID`/`--NAM`/`--SPEC`/`--METHOD` 及 `--TPT*`） | **39 个**（内置 `SRREFID`/`SRNAM`/`SRSPEC`/`SRMETHOD` 及完整 `SRTPT*`/`SRELTM`/`SRRFTDTC`） |

---

## 2. 数据集级元数据与物理结构

| 元数据属性 | 标准取值 | 备注 |
|---|---|---|
| Dataset Name | `SR` | 独立域，不涉及 FA 式拆分 |
| Filename | `sr.xpt` | SAS Transport V5 小写 |
| Dataset Label | `Skin Response` | ≤40 字符（IG p.376） |
| Class | `FINDINGS ABOUT` | 独立代码 Findings About 域 |
| Structure | `One record per finding, per object, per time point, per visit per subject` | 每受试者、每对象、每时点、每访视、每项测量一行 |
| Purpose | `Tabulation` | 制表数据集 |
| Repeating | `Yes` | 一次试验通常产生多条（多测试物 × 多指标 × 多读数时点） |
| IsReferenceData | `No` | 受试者级数据 |
| **官方 Keys（p.19）** | `STUDYID, USUBJID, SRTESTCD, SROBJ, VISITNUM, SRTPTREF, SRTPTNUM` | 多点同物同指标（如 Ex1 背部 8 点）须加 `FOCID` 区分 |
| 配套数据集 | `SUPPSR`（`suppsr.xpt`） | `RDOMAIN = "SR"` |
| 标准变量总数 | **39 个** | **Req 7 / Exp 7 / Perm 25**；**Char 32 / Num 7**（`SRSEQ`、`SRSTRESN`、`VISITNUM`、`VISITDY`、`TAETORD`、`SRDY`、`SRTPTNUM` 为 Num） |

---

## 3. 39 个标准变量全量规范表 + 允许追加变量（Variables Spec 直接抄）

### 3.1 39 个标准变量（SDTMIG v3.4 p.376–377 逐字核对）

| # | Variable | Variable Label | Type | Controlled Terms / Format | Role | Core | CDISC Notes 与说明 |
|---|---|---|---|---|---|---|---|
| 1 | `STUDYID` | Study Identifier | Char | | Identifier | Req | 全研究唯一标识，全库一致。 |
| 2 | `DOMAIN` | Domain Abbreviation | Char | `SR` | Identifier | Req | 固定填 `"SR"`（勿填 `"FA"`）。 |
| 3 | `USUBJID` | Unique Subject Identifier | Char | | Identifier | Req | 全局唯一受试者 ID，须存在于 [[DM_人口学]]。 |
| 4 | `SRSEQ` | Sequence Number | Num | | Identifier | Req | 受试者内唯一序号。 |
| 5 | `SRGRPID` | Group ID | Char | | Identifier | Perm | 绑定同一受试者同组结果（如 Ex3 将 PPD 的直径、水疱、判读绑成一组并关联 `AGSEQ`）。 |
| 6 | `SRREFID` | Reference ID | Char | | Identifier | Perm | 内部或外部样本标识（Specimen ID）。 |
| 7 | `SRSPID` | Sponsor-Defined Identifier | Char | | Identifier | Perm | 申办方自定义标识（如 Ex2 用 `SRSPID` ↔ `EXSPID` 做 `RELREC`）。 |
| 8 | `SRTESTCD` | Skin Response Test or Exam Short Name | Char | `(SRTESTCD)` | Topic | Req | ≤8 字符（字母/数字/下划线，不以数字开头）；v3.4 示例：`FLRMDIAM`、`REACTGR`、`IDRLDIAM`、`BLISTIND`、`INTP`。 |
| 9 | `SRTEST` | Skin Response Test or Examination Name | Char | `(SRTEST)` | Synonym Qualifier | Req | ≤40 字符；如 `Wheal Diameter`、`Flare Mean Diameter`、`Reaction Grade`、`Induration Longest Diameter`、`Blistering Indicator`、`Interpretation`。 |
| 10 | `SROBJ` | Object of the Observation | Char | | Record Qualifier | Req | **Findings About 标志变量，每条必填**。填免疫激发物/过敏原名称及浓度剂量（如 `"Johnson Grass IgE 0.15 BAU mL"`、`"Tuberculin PPD-S"`）。 |
| 11 | `SRCAT` | Category for Test | Char | | Grouping Qualifier | Perm | 跨受试者检测分类（本表 CT 列为空）。 |
| 12 | `SRSCAT` | Subcategory for Test | Char | | Grouping Qualifier | Perm | `SRCAT` 的进一步细分。 |
| 13 | `SRORRES` | Results or Findings in Original Units | Char | | Result Qualifier | Exp | 原始测量或描述结果（字符型）。 |
| 14 | `SRORRESU` | Original Units | Char | `(UNIT)` | Variable Qualifier | **`Exp` ★** | 原始单位（如 `mm`）。**SR 中为 Exp**（FA 中为 Perm）。 |
| 15 | `SRSTRESC` | Character Result/Finding in Std Format | Char | | Result Qualifier | Exp | 标准化字符结果（如反应描述映射分级 `"1+"`/`"2+"`/`"3+"`）；数值亦须同步存 `SRSTRESN`。 |
| 16 | `SRSTRESN` | Numeric Results/Findings in Std. Units | Num | | Result Qualifier | **`Exp` ★** | 标准化数值结果。**SR 中为 Exp**（FA 中为 Perm）。 |
| 17 | `SRSTRESU` | Standard Units | Char | `(UNIT)` | Variable Qualifier | **`Exp` ★** | 标准单位（如 `mm`）。**SR 中为 Exp**（FA 中为 Perm）。 |
| 18 | `SRSTAT` | Completion Status | Char | `(ND)` | Record Qualifier | Perm | 仅填 `NOT DONE` 或空；`SRORRES` 有值时必须为空。 |
| 19 | `SRREASND` | Reason Not Done | Char | | Record Qualifier | Perm | 未执行原因，配合 `SRSTAT = "NOT DONE"` 使用。 |
| 20 | `SRNAM` | Vendor Name | Char | | Record Qualifier | Perm | 提供测试结果的实验室或供应商名称/编号。 |
| 21 | `SRSPEC` | Specimen Type | Char | `(SPECTYPE)` | Record Qualifier | Perm | 标本类型，如 `"SKIN"`。 |
| 22 | `SRLOC` | Location Used for Measurement | Char | `(LOC)` | Record Qualifier | Perm | 测量解剖部位，如 `"BACK"`、`"FOREARM"`。 |
| 23 | `SRLAT` | Laterality | Char | `(LAT)` | Variable Qualifier | Perm | 侧别：`"RIGHT"`、`"LEFT"`、`"BILATERAL"`。 |
| 24 | `SRMETHOD` | Method of Test or Examination | Char | `(METHOD)` | Record Qualifier | Perm | 检测/测量方法，如 `"RULER"`（Ex3）、`"ELISA"`、`"EIA"`、`"MICRONEUTRALIZATION ASSAY"`、`"PLAQUE REDUCTION NEUTRALIZATION ASSAY"`。 |
| 25 | `SRLOBXFL` | Last Observation Before Exposure Flag | Char | `(NY)` | Record Qualifier | Perm | `RFXSTDTC` 前最后一个非缺失观测标志；仅 `"Y"` 或空。 |
| 26 | `SRBLFL` | Baseline Flag | Char | `(NY)` | Record Qualifier | Perm | 仅向后兼容；分析用权威基线标志在 ADaM；仅 `"Y"` 或空。 |
| 27 | `SREVAL` | Evaluator | Char | `(EVAL)` | Record Qualifier | Perm | 主观评估者角色（`INVESTIGATOR`、`ADJUDICATION COMMITTEE`、`VENDOR`）；客观/派生值应为空。 |
| 28 | `VISITNUM` | Visit Number | Num | | Timing | Exp | 访视编号（排序键；已入官方 Keys）。 |
| 29 | `VISIT` | Visit Name | Char | | Timing | Perm | 方案定义访视名称。 |
| 30 | `VISITDY` | Planned Study Day of Visit | Num | | Timing | Perm | 计划访视研究日（相对 `DM.RFSTDTC`）。 |
| 31 | `TAETORD` | Planned Order of Element within Arm | Num | | Timing | Perm | 臂内元素计划顺序。 |
| 32 | `EPOCH` | Epoch | Char | `(EPOCH)` | Timing | Perm | `"SCREENING"`、`"TREATMENT"`、`"FOLLOW-UP"`。 |
| 33 | `SRDTC` | Date/Time of Collection | Char | `ISO 8601 datetime or interval` | Timing | Exp | 实际采集/读数日期时间。 |
| 34 | `SRDY` | Study Day of Visit/Collection/Exam | Num | | Timing | Perm | 实际研究日（相对 `DM.RFSTDTC`，无第 0 天）。 |
| 35 | `SRTPT` | Planned Time Point Name | Char | | Timing | Perm | 计划时点名称（如 `"START"`、`"5 MIN POST"`、`"48 H"`）。 |
| 36 | `SRTPTNUM` | Planned Time Point Number | Num | | Timing | Perm | `SRTPT` 数值排序键（已入官方 Keys）。 |
| 37 | `SRELTM` | Planned Elapsed Time from Time Point Ref | Char | `ISO 8601 duration` | Timing | Perm | 相对 `SRTPTREF` 的计划经过时间（如 `"-PT15M"`、`"PT8H"`、`"PT48H"`）。*（注：原文 p.377 笔误将 `SRTPTREF` 印为 `EGTPTREF`）* |
| 38 | `SRTPTREF` | Time Point Reference | Char | | Timing | Perm | 固定参考时点名称（如 `"INTRADERMAL INJECTION"`、`"MANTOUX ADMINISTRATION"`；已入官方 Keys）。 |
| 39 | `SRRFTDTC` | Date/Time of Reference Time Point | Char | `ISO 8601 datetime or interval` | Timing | Perm | 参考时点的实际日期时间（如实际注射时间），与 `SRDTC` 对比计算实际延迟。 |

### 3.2 允许追加的常用通用变量（Assumption 4 / Ex1 / SDTM v2.0）

| 追加变量 | Variable Label | Type | Format / CT | Role | 说明 |
|---|---|---|---|---|---|
| **`FOCID`** | Focus of Study-Specific Interest | Char | | Identifier | ★ **v3.4 Example 1 正式启用**（p.378 & App E p.458）：背部多点试验位置由旧版 `SUPPSR`（`QUADRANT1–4`）改为标准 Identifier **`FOCID`**（`SITE1`–`SITE8`），确保每个测试位点唯一。 |
| `SRLNKID` | Link ID | Char | | Identifier | **SR 39 列规范表未内置**；按 Assumption 4 可追加以配合 `RELREC` 跨域关联。 |
| `SRLNKGRP` | Link Group | Char | | Identifier | **SR 39 列规范表未内置**；按 Assumption 4 可追加用于多对一分组关联。 |
| **`SRCLSIG`** | Clinically Significant, Collected | Char | `(NY)` | Record Qualifier | **SR 39 列规范表未内置**；因 SDTMIG v3.4 已将 `--CLSIG` 晋升为 Findings 通用标准变量（Appendix E p.454/456），若采集了临床意义判断可按 Assumption 4 直接追加至 `sr.xpt`（而非放 `SUPPSR`）。 |

---

## 4. 受控术语（CT）与代码表摘要

| 变量 | Codelist / 格式 | IG v3.4 典型值与约束 |
|---|---|---|
| `SRTESTCD` / `SRTEST` | `(SRTESTCD)` / `(SRTEST)` | **v3.4 官方案例更新后精确值**：<br>• `FLRMDIAM` / `Flare Mean Diameter`（Ex1/Ex2）<br>• `REACTGR` / `Reaction Grade`（Ex2）<br>• `IDRLDIAM` / `Induration Longest Diameter`（Ex3）<br>• `BLISTIND` / `Blistering Indicator`（Ex3）<br>• `INTP` / `Interpretation`（Ex3）<br>*（注：旧教程误写的 `RCTGRDE`/`INDURDIA`/`BLISTER` 均需以最新 CDISC CT `(SRTESTCD)` 为准！）* |
| `SRORRESU` / `SRSTRESU` | `(UNIT)` | 如 `mm`、`cm`。直径类结果必填，定性判读留空。 |
| `SRSTAT` | `(ND)` | `NOT DONE` 或空。 |
| `SRSPEC` | `(SPECTYPE)` | 如 `SKIN`。 |
| `SRLOC` / `SRLAT` | `(LOC)` / `(LAT)` | `BACK`、`FOREARM` 等；`RIGHT`、`LEFT`、`BILATERAL`。 |
| `SRMETHOD` | `(METHOD)` | `RULER`（量尺读数）、`ELISA`、`EIA`、`MICRONEUTRALIZATION ASSAY`、`PLAQUE REDUCTION NEUTRALIZATION ASSAY`。 |
| `SRLOBXFL` / `SRBLFL` | `(NY)` | 仅限 `"Y"` 或空（**严禁填 `"N"`**）。 |
| `SREVAL` | `(EVAL)` | `INVESTIGATOR`、`ADJUDICATION COMMITTEE`、`VENDOR`。 |
| `EPOCH` | `(EPOCH)` | `SCREENING`、`TREATMENT`、`FOLLOW-UP`。 |
| `SRDTC` / `SRRFTDTC` | `ISO 8601 datetime or interval` | 如 `2011-01-19T14:08:24`、`2011-01-17T08:30:00`。 |
| `SRELTM` | `ISO 8601 duration` | 如 `PT48H`、`-PT15M`、`PT8H`（非时刻、非纯数字）。 |

---

## 5. 官方 Assumptions（1–4）与 16 个排除变量清单（p.377–378）

| # | 核心规则要点 |
|---|---|
| **1** | SR 用于表示关于某次干预的发现（Findings About），但使用独立域代码 **`SR`** 而非 `FA`。 |
| **2** | **专用于检测对“意在激发免疫反应之物质”（如过敏原）的皮肤免疫反应**；**不用于**其他注射部位反应，包括**疫苗接种后可能出现的反应原性事件（reactogenicity events）**。*（原文拼写笔误 `reactogencity`。）* |
| **3** | 由于同一受试者常同时暴露于多种测试物质，**每条记录必须填 `SROBJ`** 表示对应的测试物；测试方法可为皮肤点刺（skin-prick）、划痕（skin-scratch）等。 |
| **4** | 允许追加任意 Identifier、Timing 或 Findings 通用限定词，但以下 **16 个限定词一般不应在 SR 中使用**：<br>`--POS`、`--BODSYS`、`--ORNRLO`、`--ORNRHI`、`--STNRLO`、`--STNRHI`、`--STNRC`、`--NRIND`、`--RESCAT`、`--XFN`、`--LOINC`、`--SPCCND`、`--FAST`、`--TOX`、`--TOXGR`、`--SEV`。<br>（反应分级用 `SRTESTCD = "REACTGR"` 行表达，严禁自建 `SRSEV`/`SRTOXGR`/`SRRESCAT` 列。） |

---

## 6. 官方 Examples 1–3 精读（p.378–381）

### 6.1 Example 1：递增浓度过敏原 + 背部多点 **`FOCID`**（p.378）

受试者在背部接受 4 针组胺对照（`Histamine Control 10 mg/mL`）及 4 个递增浓度 `Johnson Grass`（`0.05` / `0.10` / `0.15` / `0.20 BAU/mL`）。

- ★ **v3.4 重大变更**：旧版背部象限（`QUADRANT1–4`）放在 `SUPPSR`，**v3.4 改为标准 Identifier `FOCID`（`SITE1`–`SITE8`）**，确保每个测试点位全局可区分。
- `SRTESTCD = "FLRMDIAM"`、`SRTEST = "Flare Mean Diameter"`、`SRLOC = "BACK"`，单位 `mm`。

### 6.2 Example 2：研究产品 `Dog Epi IgG` 剂量反应 + **`EX`** + **`RELREC`**（p.378–380）

受试者在 `FOREARM` 接受 0–2 mg 递增剂量 `Dog Epi IgG`（记录于 `ex.xpt`）：

- **第 1–6 行**：`SRTESTCD = "REACTGR"`（`Reaction Grade`），`SRORRES` 存描述文本（如 `"ERYTHEMA, INFILTRATION, PAPULES, VESICLES"`），`SRSTRESC` 映射为标准分级（`"NEGATIVE"` / `"1+"` / `"2+"` / `"3+"`）。
- **第 7–12 行**：`SRTESTCD = "FLRMDIAM"`（`Flare Mean Diameter`），`SROBJ` 标明各剂量（`"Dog Epi 0 mg"` … `"Dog Epi 2 mg"`）。
- **配套 `ex.xpt`**：完整给药信息（`EXTRT`/`EXDOSE`/`EXDOSEU`/`EXROUTE`/`EXLOC`）留在 EX，不重复进 SR。
- **配套 `relrec.xpt`（记录级）**：每个剂量一个 `RELID`（`R1`–`R6`），例如 `R1` 关联 `SR.SRSPID = 1`、`SR.SRSPID = 7` 与 `EX.EXSPID = 1`。

### 6.3 Example 3：结核菌素 PPD Mantoux 试验 + **`AG`** + **`RELREC`**（p.380–381）

受试者 Visit 1 左前臂皮内注射 `Tuberculin PPD-S` 5 tuberculin unit / 0.1 mL（记录于 `ag.xpt`），Visit 2（计划注射后 `48 H`）读数：

| `SRSEQ` | `SRGRPID` | `SRTESTCD` | `SRTEST` | `SROBJ` | `SRORRES` | `SRORRESU` | `SRSTRESC` | `SRSTRESN` | `SRSTRESU` | `SRLOC` | `SRLAT` | `SRMETHOD` | `SRDTC` | `SRTPT` | `SRELTM` | `SRTPTREF` | `SRRFTDTC` |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| 1 | 1 | `IDRLDIAM` | `Induration Longest Diameter` | `Tuberculin PPD-S` | `16` | `mm` | `16` | `16` | `mm` | `FOREARM` | `LEFT` | `RULER` | `2011-01-19T14:08:24` | `48 H` | `PT48H` | `MANTOUX ADMINISTRATION` | `2011-01-17T08:30:00` |
| 2 | 1 | `BLISTIND` | `Blistering Indicator` | `Tuberculin PPD-S` | `Y` | | `Y` | | | `FOREARM` | `LEFT` | | `2011-01-19T14:08:24` | `48 H` | `PT48H` | `MANTOUX ADMINISTRATION` | `2011-01-17T08:30:00` |
| 3 | 1 | `INTP` | `Interpretation` | `Tuberculin PPD-S` | `POSITIVE` | | `POSITIVE` | | | | | | `2011-01-19T14:08:24` | `48 H` | `PT48H` | `MANTOUX ADMINISTRATION` | `2011-01-17T08:30:00` |

- **配套 `ag.xpt`**：`AGSEQ = 1`, `AGTRT = "Tuberculin PPD-S"`, `AGDOSE = 5`, `AGDOSU = "tuberculin unit"`, `AGVAMT = 0.1`, `AGVAMTU = "mL"`, `AGSTDTC = "2011-01-17T08:30:00"`。
- **配套 `relrec.xpt`**：`SR.SRGRPID = 1` ↔ `AG.AGSEQ = 1`（`RELID = "R1"`）。
- **时间核查示范**：计划 `48 H`（`SRELTM = "PT48H"`），对比 `SRDTC`（`2011-01-19T14:08:24`）与 `SRRFTDTC`（`2011-01-17T08:30:00`），实际经过 **53 小时 56 分钟**（*注：原文文本写 53h56m，严格相减为 53h38m24s，说明文档核查时应以真实时间戳计算*）。

---

## 7. 易混概念与实战决策

1. **给药父域选 `EX` 还是 `AG`？**
   - 过敏原/免疫治疗药物本身属于**研究治疗产品**（如 Ex2 `Dog Epi IgG`）→ **`EX`**；
   - 测试物属于**完成操作/诊断测试的辅助剂**（如 Ex3 `Tuberculin PPD-S`）→ **`AG`**。
2. **`SROBJ` 命名粒度**：同一次试验对同一抗原测多个递增浓度时，必须把浓度/剂量写进 `SROBJ`（如 `Johnson Grass 0.05 BAU/mL` vs `0.10 BAU/mL`），否则多行在业务主键上无法区分。
3. **背部多点试验用 `FOCID`，不要再放 `SUPPSR`**：这是 IG v3.4 Appendix E 对 SR Example 1 最核心的变更——使用 `FOCID = "SITE1".."SITE8"`。
4. **判读结果 `INTP` 单独成行**：结核菌素等试验不可仅凭直径直接推导阳性/阴性（还需结合感染风险因素），因此 `INTP` 必须作为独立行并与 `IDRLDIAM`/`BLISTIND` 共用 **`SRGRPID`**。
5. **时间点四件套区别**：`SRTPT`（名称，如 `48 H`）、`SRELTM`（计划经过时间 ISO 8601 duration，如 `PT48H`）、`SRTPTREF`（参考点名）、`SRRFTDTC`（参考点实际时间）。

---

## 8. Spec 撰写与 SAS 编程派生实战手册

### 8.1 编写 SR Spec 的 5 张表必检清单

| Spec 工作表 | 必检项 |
|---|---|
| **`Datasets`** | `DOMAIN = "SR"`、Label = `Skin Response`、Class = `FINDINGS ABOUT`、Keys 参照 `STUDYID, USUBJID, SRTESTCD, SROBJ, VISITNUM, SRTPTREF, SRTPTNUM`（若多点位则加入 `FOCID`）。 |
| **`Variables`** | 39 个标准变量逐列对齐；确认 **`SRORRESU`/`SRSTRESN`/`SRSTRESU` Core 均为 `Exp`**；多点皮试加 `FOCID`；严禁出现 Assumption 4 排除的 16 个限定词（如 `SRSEV`/`SRRESCAT`/`SRNRIND`）。 |
| **`Methods`** | 写明 `SROBJ` 拼接含浓度规范、`REACTGR` 描述文本→分级映射表、直径单位统一换算 `mm`、`SRGRPID` 绑定规则、`SRELTM` ISO duration 格式及 `SRDY` 计算。 |
| **`CodeLists`** | 绑定 `(SRTESTCD)`/`(SRTEST)`（使用最新 CDISC CT）、`(UNIT)`、`(ND)`、`(SPECTYPE)`、`(LOC)`、`(LAT)`、`(METHOD)`、`(NY)`、`(EVAL)`、`(EPOCH)`。 |
| **`ValueLevel`** | 按 `SRTESTCD` 细分结果类型与单位（如 `FLRMDIAM`/`IDRLDIAM` 为数值 + `mm`；`REACTGR` 为分级字符；`BLISTIND` 为 `Y`/`N`；`INTP` 为 `POSITIVE`/`NEGATIVE`）。 |

### 8.2 SAS 核心派生模板（含描述→分级映射与 `SRDY`）

```sas
data sr_out;
    length srobj $200 srstr_raw $200 srstresc $200 srstresu $40 _op $2;
    set raw_sr;

    call missing(srstresc,srstresn,srstresu);
    /* 1. 反应描述映射到标准分级（Ex2 逻辑） */
    if srtestcd = 'REACTGR' then do;
        srstr_raw = upcase(strip(srorres));
        select (srstr_raw);
            when ('NEGATIVE', 'NONE') srstresc = 'NEGATIVE';
            when ('ERYTHEMA, INFILTRATION, POSSIBLY DISCRETE PAPULES') srstresc = '1+';
            when ('ERYTHEMA, INFILTRATION, PAPULES, VESICLES') srstresc = '2+';
            when ('ERYTHEMA, INFILTRATION, PAPULES, COALESCING VESICLES') srstresc = '3+';
            otherwise srstresc = srstr_raw;
        end;
        call missing(srstresn, srorresu, srstresu);
    end;
    /* 2. 直径等数值型结果统一换算为 mm */
    else if srtestcd in ('FLRMDIAM', 'IDRLDIAM') and not missing(srorres) then do;
        if upcase(strip(srorresu)) in ('CM','MM') and
           prxmatch('/^(<=|>=|<|>)?\s*[+-]?(\d+\.?\d*|\.\d+)$/',strip(srorres)) then do;
            _op=compress(strip(srorres),'<>=','k');
            _val=input(prxchange('s/^(<=|>=|<|>)\s*//',1,strip(srorres)),?? best32.);
            if not missing(_val) then do;
                if upcase(strip(srorresu))='CM' then _val=_val*10;
                srstresc=cats(_op,put(_val,best32.));
                if missing(_op) then srstresn=_val;
                srstresu='mm';
            end;
            else put 'WARNING: 直径数值无法解析。' usubjid= srorres=;
        end;
        else do;
            srstresc=strip(srorres);
            srstresu=strip(srorresu);
            put 'WARNING: 直径或单位待复核，暂保留原文。' usubjid= srorres= srorresu=;
        end;
    end;
    else srstresc = strip(srorres);

    /* 3. SRSTAT = NOT DONE 互斥保护 */
    if srstat = 'NOT DONE' then call missing(srorres, srorresu, srstresc, srstresn, srstresu);

    /* 4. SRDY 计算（无第 0 天） */
    if index(strip(srdtc), '/') = 0 and prxmatch('/^\d{4}-\d{2}-\d{2}(T\d{2}(:\d{2}(:\d{2}(\.\d+)?)?)?(Z|[+-]\d{2}:\d{2})?)?$/', strip(srdtc)) and index(strip(rfstdtc), '/') = 0 and prxmatch('/^\d{4}-\d{2}-\d{2}(T\d{2}(:\d{2}(:\d{2}(\.\d+)?)?)?(Z|[+-]\d{2}:\d{2})?)?$/', strip(rfstdtc)) then do;
        _srdt = input(substr(strip(srdtc), 1, 10), ?? yymmdd10.);
        _rfdt = input(substr(strip(rfstdtc), 1, 10), ?? yymmdd10.);
        if not missing(_srdt) and not missing(_rfdt) then
            srdy = _srdt - _rfdt + (_srdt >= _rfdt);
    end;
    drop _op _val srstr_raw _srdt _rfdt;
run;
```

---

## 9. 与其他域的跨表一致性勾稽矩阵

| 关联域 | 关键勾稽规则（QC 必查） |
|---|---|
| [[FA_发现类About总论]] | SR 与 FA 互不重复：过敏原/PPD 免疫激发皮试放 SR，疫苗反应原性与普通注射部位反应放 AE/FAAE。 |
| [[EX_暴露]] | 研究产品型抗原试验（Ex2）：完整剂量/途径/起止存 EX，SR 与 EX 必须通过 **`RELREC`**（如 `SRSPID ↔ EXSPID`）关联。 |
| [[AG_操作剂]] | 操作/诊断辅助剂型皮试（Ex3）：完整给药信息存 AG，SR 与 AG 通过 **`RELREC`**（如 `SRGRPID ↔ AGSEQ`）关联，`SRRFTDTC` 应与 `AG.AGSTDTC` 对齐。 |
| [[AE_不良事件]] | 疫苗反应原性事件及皮试诱发的非预期全身/严重不良事件放 AE，不混入 SR。 |
| [[SUPP_补充限定]] | `SUPPSR.RDOMAIN = "SR"`；**多点位（`SITE1`–`SITE8`）优先放主表 `FOCID` 而非 `SUPPSR`**；其余非标字段（如批号）才放 `SUPPSR`。 |
| [[RELREC_记录关系]] | 记录级关联填写 `USUBJID` 与 `IDVARVAL`；`SROBJ` 文本不足以替代 `RELREC`。 |
| [[DM_人口学]] | `SR.USUBJID ⊆ DM.USUBJID`；`SRDY` 对齐 `DM.RFSTDTC`；`SRLOBXFL` 对齐 `DM.RFXSTDTC`。 |
| [[LB_实验室检查]] / [[IS_免疫原性样本评估]] | 血清 IgE、抗体滴度等体外检测结果放 LB/IS，不放 SR。 |

---

## 10. 常见错误清单 + Pinnacle 21 核查对照与 cSDRG 解释模板

| 典型 P21 提示方向 / 常见错误 | 原因说明 | 正确做法 / cSDRG 处理 |
|---|---|---|
| `SD0002`（`SROBJ` 为空） | `SROBJ` 为 `Req`，每条必填 | 填入激发物质/抗原名及必要浓度剂量，勿填测试名或结果。 |
| **误将疫苗反应原性放入 SR** | 混淆“皮肤上有反应”与“激发免疫反应试验” | **语义级错误（P21 未必报错，审阅必质疑）**；移回 `AE`（分时点放 `FAAE`）。 |
| **`SRORRESU`/`SRSTRESN`/`SRSTRESU` 漏列或空值** | 误按 FA 的 `Perm` 处理 | **SR 中三者均为 `Exp`**！保留列并为数值直径结果填入标准值及单位。 |
| `CT2002`（`SRTESTCD` 无效） | 沿用过时短名（如 `RCTGRDE`/`INDURDIA`/`BLISTER`） | 核对最新 CDISC CT `(SRTESTCD)`（如 v3.4 示例 `REACTGR`/`IDRLDIAM`/`BLISTIND`）。 |
| **背部象限仍放 `SUPPSR` 或塞进 `SRLOC`** | 未跟进 v3.4 Ex1 规范变更 | `SRLOC = "BACK"`，具体位点用标准 Identifier **`FOCID`**（`SITE1`–`SITE8`）。 |
| **`SRSTAT = "NOT DONE"` 却仍有结果** | 互斥逻辑违反 | `NOT DONE` 时结果与单位全空，原因写 `SRREASND`。 |
| **`SRELTM` 写成 `48` 或 `48 hours`** | 非 ISO 8601 duration | 改写为 **`PT48H`**（参考点前为负，如 `"-PT15M"`）。 |
| **新增 `SRSEV`/`SRTOXGR`/`SRRESCAT` 等列** | 违反 Assumption 4 排除清单 | 删除自定义列；分级用 `SRTESTCD = "REACTGR"` 行表达。 |
| **缺少 `SRGRPID` 绑定判读行** | PPD 直径、水疱与 `INTP` 散落无组号 | 同一判读产生的多条记录必须共用同一 `SRGRPID`。 |
| **缺少与 `EX`/`AG` 的 `RELREC`** | 以为 `SROBJ` 已足够关联给药 | 显式生成 `RELREC` 连接 `SR` 与 `EX`/`AG`。 |

---

## 11. SDTMIG v3.4 vs v3.3 完整差异清单（Appendix E p.458）

| 变更项 | SDTMIG v3.3 | SDTMIG v3.4 | Spec 升级动作 |
|---|---|---|---|
| **`USUBJID` CDISC Notes** | 旧版措辞 | 更新与全库其他域一致 | 同步 `Variables` Spec Notes。 |
| **ISO 8601 格式粒度** | 笼统 `ISO 8601` | 细化为 `ISO 8601 datetime or interval` / `ISO 8601 duration` | 同步 Spec 格式列与 Define-XML。 |
| **Example 1 多测试位点** | 背部 4 象限（`QUADRANT1–4`）放 **`SUPPSR`** | ★ **改用标准 Identifier `FOCID`（`SITE1`–`SITE8`）** | 多点位皮试启用 `FOCID`，不再放 `SUPPSR`。 |
| **Example 3 受控术语** | 旧版 `SRTESTCD`/`SRTEST` 写法 | 按最新 CDISC CT 更新为 **`IDRLDIAM` / `BLISTIND` / `INTP`** | 复核项目 `(SRTESTCD)`/`(SRTEST)` 编码。 |
| **`--CLSIG` 通用升级** | 需放 `SUPPSR` | 通用 Findings 升级为标准 `--CLSIG`（SR 规范表未内置，但可按 Assumption 4 追加 `SRCLSIG`） | 仅在收集临床意义判断时追加至主表。 |
| **数据结构与适用范围** | 39 变量、排除疫苗反应原性 | 39 变量、继续排除疫苗反应原性 | 无需改动核心结构；TS 更新 `SDTIGVER=3.4`。 |

> [!note] 原文（PDF p.377）两处已知印刷笔误
> - `SRELTM` 的 CDISC Notes 中将 `SRTPTREF` 误印为 `EGTPTREF`（复制自 EG 域所致），实际应参照 **`SRTPTREF`**；
> - Assumption 2 中 `reactogenicity` 误拼为 `reactogencity`。

全库级版本变更见 [[10_版本差异_v3.3与v3.4]]。

---

## 12. 原文页码速查与进阶自测题

### 12.1 原文页码速查（`SDTMIG_v3.4.pdf`）

| 内容 | PDF 页码 |
|---|---|
| SR 官方 Keys（`STUDYID, USUBJID, SRTESTCD, SROBJ, VISITNUM, SRTPTREF, SRTPTNUM`） | 19 |
| SR Description / Overview & Specification（39 个标准变量） | 375–377 |
| SR Assumptions 1–4（含排除疫苗反应原性与 16 个排除限定词） | 377–378 |
| SR Example 1（`Johnson Grass` 递增浓度 + `FOCID = SITE1–8`） | 378 |
| SR Example 2（`Dog Epi IgG` + `REACTGR`/`FLRMDIAM` + `EX` + `RELREC`） | 378–380 |
| SR Example 3（`Tuberculin PPD-S` Mantoux 试验 + `AG` + `RELREC`） | 380–381 |
| Appendix E（v3.4 相对 v3.3 修订历史，6.4.5 SR 段落） | 458 |

### 12.2 进阶自测题（8 题，点击展开答案）

> [!question]- 题 1：临床试验受试者接种疫苗后 24 小时出现注射部位红肿、硬结 3 cm、局部疼痛。这些数据该进 `SR` 吗？
> **严禁进 `SR`！** Assumption 2 明确排除普通注射部位反应与**疫苗反应原性事件（reactogenicity events）**。这些事件应进 **`AE`**（若有分时点直径/严重程度测量，进 `FAAE`）。

> [!question]- 题 2：在 `SR` 中，`SRORRESU`、`SRSTRESN`、`SRSTRESU` 的 Core 属性是什么？与 `FA` 有何不同？
> **`SR` 中三者均为 `Exp`**；而在 **`FA` 中三者均为 `Perm`**。

> [!question]- 题 3：SDTMIG v3.4 的 SR Example 1 中，受试者背部的多个皮试位置（`SITE1`–`SITE8`）应该放 `SUPPSR` 还是主表哪个变量？
> 放主表标准 Identifier 变量 **`FOCID`**（v3.4 Appendix E p.458 明确从旧版 `SUPPSR` 的 `QUADRANT1–4` 迁移至 `FOCID = SITE1..SITE8`）。

> [!question]- 题 4：SR 的 39 个标准变量表中是否内置了 `SRCLSIG`？如果方案确实收集了临床意义判断该放哪？
> **39 列规范表中未内置 `SRCLSIG`**。但由于 SDTMIG v3.4 已将 `--CLSIG` 晋升为 Findings 通用标准变量，按 **Assumption 4** 允许直接追加 `SRCLSIG` 至 `sr.xpt` 主表（而不用放 `SUPPSR`）。

> [!question]- 题 5：结核菌素 PPD 试验同时记录了硬结最长径、水疱指示和阳性/阴性判读，为什么 `INTP` 要单独成行且用 `SRGRPID` 绑定？
> 因为 PPD 判读并非单纯由直径决定（还需结合受试者感染风险因素），属于独立结论行；通过 **`SRGRPID`** 把 `IDRLDIAM`、`BLISTIND` 与 `INTP` 绑为一组，审阅者才能追溯判读依据并通过 `RELREC` 整组关联到 `AG`。

> [!question]- 题 6：过敏原皮肤试验中，测试物记录在 `EX` 还是 `AG`？
> - 若测试物是**研究产品/治疗方案**（如 Ex2 `Dog Epi IgG`）→ **`EX`**；
> - 若测试物是**诊断/操作辅助物质**（如 Ex3 `Tuberculin PPD-S`）→ **`AG`**。

> [!question]- 题 7：SR 规范中 `SRELTM` 的 `"计划注射后 48 小时"` 应该怎么写？
> 按 ISO 8601 duration 格式写为 **`PT48H`**（参考点前 15 分钟写 `"-PT15M"`），严禁写 `"48"` 或 `"48 hours"`。

> [!question]- 题 8：SR Assumption 4 中列举了哪些常见不建议使用的 Qualifier？反应分级该如何表达？
> 不建议使用的 16 个限定词：`--POS`, `--BODSYS`, `--ORNRLO`, `--ORNRHI`, `--STNRLO`, `--STNRHI`, `--STNRC`, `--NRIND`, `--RESCAT`, `--XFN`, `--LOINC`, `--SPCCND`, `--FAST`, `--TOX`, `--TOXGR`, `--SEV`。反应分级必须作为观测行表达（**`SRTESTCD = "REACTGR"`**），`SRORRES` 放原始描述、`SRSTRESC` 放标准分级（如 `"1+"`/`"2+"`/`"3+"`）。

---

## 相关笔记

- [[00_SDTM教程总索引]]
- [[03_域的分类与数据集结构]]
- [[04_变量角色与Core属性]]
- [[05_变量命名与派生规则]]
- [[06_日期时间与ISO8601]]
- [[07_受控术语与编码]]
- [[08_关系结构总览_SUPP_RELREC_POOLDEF]]
- [[FA_发现类About总论]]
- [[EX_暴露]]
- [[AG_操作剂]]
- [[AE_不良事件]]
- [[SUPP_补充限定]]
- [[RELREC_记录关系]]
- [[DM_人口学]]
- [[LB_实验室检查]]
- [[IS_免疫原性样本评估]]
- [[BE_生物样本事件]]
- [[BS_生物样本发现]]
- [[GF_基因组学发现]]
- [[CP_细胞表型发现]]
- [[09_DefineXML与Pinnacle21]]
- [[10_版本差异_v3.3与v3.4]]
