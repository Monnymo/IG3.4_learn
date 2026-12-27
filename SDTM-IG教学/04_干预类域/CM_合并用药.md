---
title: CM 合并用药（Concomitant and Prior Medications）
tags:
  - SDTM
  - SDTMIG34
  - 干预类
  - CM
  - Spec参考
category: 干预类域
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
related:
  - "[[00_SDTM教程总索引]]"
  - "[[DM_人口学]]"
  - "[[EX_暴露]]"
  - "[[EC_按收集方式记录的暴露]]"
  - "[[PR_操作与程序]]"
  - "[[AG_操作剂]]"
  - "[[AE_不良事件]]"
  - "[[ML_餐食]]"
  - "[[SU_物质使用]]"
  - "[[SUPP_补充限定]]"
  - "[[RELREC_记录关系]]"
created: 2026-12-06
updated: 2026-12-20
---

# CM 合并用药（Concomitant and Prior Medications）

> [!summary] 定位：写 CM Spec 的单点参考手册（无需再翻 IG 3.4）
> - CM 记录受试者在**入组前（既往）或研究期间（合并）使用的所有非方案试验治疗药物与疗法**——无论是为治疗伴随疾病、处理 AE，还是按需（PRN）服用。
> - 本文档完整收录 **SDTMIG v3.4 Section 6.1.2（PDF 第 98–103 页）** 及关联章节（4.2.8.3 / 4.4.7 / 4.5.3.2 / 4.5.6 / 4.5.7 / Appendix E 6.1）的全部元数据、**41 个标准变量逐字规范**、**WHO Drug 编码细则（含 >200 字符按分号拆分）**、**5 条官方 Assumptions**、**5 个官方 Examples（含 v3.4 新增 Example 5 类风湿关节炎层级预指定）**、**Spec/SAS 实战与 P21/cSDRG 对照**。
> - **v3.4 核心变更**：① **`CMDOSFRQ` 与 `CMDOSRGM` 的 Role 由 `Variable Qualifier` 正式变更为 `Record Qualifier`**；② **新增 Example 5**（类别/亚类别层级预指定 + `CMDTC`/`CMDY`/`CMENRTPT`/`CMENTPT`）；③ 通用变量 **`--REASOC`**（`CMREASOC`）晋升标准变量。
> - 大体积给药途径/频次/剂型码表见配套 [[CT_干预类_给药途径频次剂型]]。
> - Excel 可直接复制粘贴的 Spec 模板：[CM_Variables_IG34.csv](../11_Spec模板库/CM_Variables_IG34.csv)（UTF-8 with BOM，41 标准变量 + 6 常用/官方案例追加变量）。

分类：干预类域 ｜ 总索引：[[00_SDTM教程总索引]] ｜ 相关：[[DM_人口学]]、[[EX_暴露]]、[[EC_按收集方式记录的暴露]]、[[PR_操作与程序]]、[[AG_操作剂]]、[[AE_不良事件]]、[[SUPP_补充限定]]、[[RELREC_记录关系]]

---

## 1. CM 定位与边界（放什么 / 不放什么）

CM（Concomitant/Prior Medications）是临床试验中除 AE/LB 外记录量最大的干预类域，回答：**“除了方案要研究的试验药，这个受试者还用了什么药或治疗？”**

| ✅ 放 CM | ❌ 不放 CM（应放哪里） |
|---|---|
| 研究期间服用的非试验处方药、非处方药、中药/草药、疫苗、外用药、吸入剂、滴眼液 | **方案规定的试验治疗 / 对照药 / 安慰剂** → [[EX_暴露]] / [[EC_按收集方式记录的暴露]] |
| 入组前就在用且延续到研究期的药物（如长期降压药、避孕药） | **检查/操作过程中施用的制剂**（造影剂、麻醉剂、激发剂、检查中支扩剂）→ [[AG_操作剂]] |
| 入组前曾用、研究开始前已停用的既往治疗（若方案要求收集） | **手术 / 非药物操作本身** → [[PR_操作与程序]] |
| 为治疗 [[AE_不良事件]] 或基础疾病而加用的药物 | **烟、酒、咖啡因**等物质使用 → [[SU_物质使用]] |
| **用来治疗低血糖的食物/饮料**（IG ML 假设明确） | 普通餐食、常规营养品 → [[ML_餐食]] |
| CRF 预指定清单询问“是否用过某药/某类药”的阴性/阳性/未答记录 | 药物发放、回收、清点数量 → [[DA_药物计数]] |

> [!tip] 两个最容易混的黄金判据
> 1. **CM vs EX**：看**“是不是方案研究的那颗药”**。哪怕同一成分（如阿司匹林）：方案规定每天 100 mg → **EX**；受试者头痛自服 500 mg → **CM**。
> 2. **CM vs AG**：看**“用药目的”**。检查前 4 小时受试者自己为缓解症状吸的短效支扩剂 → **CM**；肺功能可逆性测试中由医护给予的沙丁胺醇 → **AG**。

---

## 2. 数据集级元数据与物理结构（Datasets Spec 直接抄）

### 2.1 `Datasets` 表标准元数据

| 元数据属性 | 标准取值 | 备注 |
|---|---|---|
| Dataset Name | `CM` | 域缩写大写 |
| Filename | `cm.xpt` | SAS Transport V5 文件名小写 |
| Dataset Label | `Concomitant/Prior Medications` | ≤40 字符 |
| Class | `INTERVENTIONS` | 干预类 |
| Structure | `One record per recorded intervention occurrence or constant-dosing interval per subject` | Assumption 1 补充：含 `prespecified medication assessment` |
| Purpose | `Tabulation` | 制表数据集 |
| Repeating | `Yes` | 同一受试者可有多条记录 |
| IsReferenceData | `No` | 受试者级数据 |
| Primary Keys | `STUDYID`, `USUBJID`, `CMTRT`, `CMSTDTC` | 来自 `ALL_Datasets_IG34.csv` / IG 3.2.1 |
| 排序建议 | `STUDYID`, `USUBJID`, `CMSEQ` | `CMSEQ` 建议按时间递增 |
| 配套数据集 | `SUPPCM`（`suppcm.xpt`）、`RELREC` | 有非标限定、超 200 字符拆分、多药理类别或与 AE/PR 关联时生成 |
| 标准变量总数 | **41 个** | **Req 5 / Exp 0 / Perm 36**；**Char 35 / Num 6**（`CMSEQ`、`CMDOSE`、`CMDOSTOT`、`TAETORD`、`CMSTDY`、`CMENDY` 为 Num） |

**“One record per” 三种合法建模粒度（IG Example 1）**：
1. **每次服药一行**（`CMDOSFRQ = "ONCE"`）：精准还原每次时间点；
2. **每个恒定剂量区间一行**（**最常见**）：剂量或频次变化时另起一行；
3. **整期汇总一行**（如 `CMDOSFRQ = "PRN"`）：仅当该药对安全性/有效性评估无需精确时间时才用（IG 明确注明“仅作示例，非推荐”）。

---

## 3. 41 个标准变量全量规范表（Variables Spec 直接抄）

> Excel 直接复制粘贴模板：[CM_Variables_IG34.csv](../11_Spec模板库/CM_Variables_IG34.csv)（UTF-8 with BOM，另附 `CMLNKID`、`CMLNKGRP`、`CMREASOC`、`CMDTC`、`CMDY`、`CMEVLINT` 6 个常用/官方案例追加变量）。

### 3.1 功能分组速记导航（5 组共 41 个）

| 分组 | 回答的问题 | 包含变量 | 数量 |
|---|---|---|---|
| ① 标识 | 谁、第几条、哪一组方案？ | `STUDYID`、`DOMAIN`、`USUBJID`、`CMSEQ`、`CMGRPID`、`CMSPID` | 6 |
| ② 主题与编码名 | 用了什么药（原文/改写/标准）？ | `CMTRT`、`CMMODIFY`、`CMDECOD` | 3 |
| ③ 分类、预指定、适应症与药理类 | 什么分类、问没问、用没用、为何用、属哪类药？ | `CMCAT`、`CMSCAT`、`CMPRESP`、`CMOCCUR`、`CMSTAT`、`CMREASND`、`CMINDC`、`CMCLAS`、`CMCLASCD` | 9 |
| ④ 剂量、给药方式与调量/停药 | 用了多少、怎么用、为何调量/停药？ | `CMDOSE`、`CMDOSTXT`、`CMDOSU`、`CMDOSFRM`、`CMDOSFRQ`、`CMDOSTOT`、`CMDOSRGM`、`CMROUTE`、`CMADJ`、`CMRSDISC` | 10 |
| ⑤ 时间与相对时点 | 什么时候开始/结束、相对哪天？ | `TAETORD`、`EPOCH`、`CMSTDTC`、`CMENDTC`、`CMSTDY`、`CMENDY`、`CMDUR`、`CMSTRF`、`CMENRF`、`CMSTRTPT`、`CMSTTPT`、`CMENRTPT`、`CMENTPT` | 13 |

> [!note] 注意 CM 的两个独特处
> - CM 标准表里**没有 `VISITNUM`/`VISIT`/`VISITDY`**（典型按日志表 Log Form 收集，非访视表），但若项目确实需要，可按 Assumption 5 借用。
> - CM **没有任何 `Exp` 变量**（Req 5 / Exp 0 / Perm 36）：凡收集了的字段必须建列，未收集的 Perm 列可省略。

### 3.2 官方物理顺序 41 变量逐字规范表

| # | Variable Name | 官方 Variable Label | Type | CT / Codelist / Format¹ | Role | Core | Spec 常用 Origin | 中文释义与 CDISC Notes 完整细则 |
|---:|---|---|---|---|---|---|---|---|
| 1 | `STUDYID` | Study Identifier | Char | — | Identifier | **Req** | Protocol | 研究唯一编号；全库所有域一致。 |
| 2 | `DOMAIN` | Domain Abbreviation | Char | `CM` | Identifier | **Req** | Assigned | 域两字符缩写，固定填 `"CM"`。 |
| 3 | `USUBJID` | Unique Subject Identifier | Char | — | Identifier | **Req** | Derived | 全局唯一受试者编号，与 `DM.USUBJID` 一致。 |
| 4 | `CMSEQ` | Sequence Number | **Num** | — | Identifier | **Req** | Derived | 受试者内唯一序号，可为任意有效数字；建议按时间排序。 |
| 5 | `CMGRPID` | Group ID | Char | — | Identifier | Perm | Assigned / CRF | 将同一受试者的一组相关用药绑定（如联合方案）。**仅受试者内有效**。 |
| 6 | `CMSPID` | Sponsor-Defined Identifier | Char | — | Identifier | Perm | CRF / Assigned | 申办方自定义引用号（如 CRF 行号或关联键 `RV1`）。 |
| 7 | `CMTRT` | Reported Name of Drug, Med, or Therapy | Char | — | **Topic** | **Req** | CRF | CRF 预印或收集的药名/疗法原文（或预指定药组描述）。**不含剂量/剂型**。 |
| 8 | `CMMODIFY` | Modified Reported Name | Char | — | Synonym Qualifier | Perm | Assigned | 若为便于编码修改了 `CMTRT`，存放修改后文本。 |
| 9 | `CMDECOD` | Standardized Medication Name | Char | — | Synonym Qualifier | Perm | Assigned / Derived | 词典标准名（相当于 WHO Drug 通用名）。Define-XML 须用 `ExternalCodeList` 声明词典名与版本；无对应值留空；**超 200 字符按分号拆分（Assumption 2d）**。 |
| 10 | `CMCAT` | Category for Medication | Char | — | Grouping Qualifier | Perm | Assigned / CRF | 用药大类。官方示例：`"PRIOR"`、`"CONCOMITANT"`、`"ANTI-CANCER MEDICATION"`、`"GENERAL CONMED"`。 |
| 11 | `CMSCAT` | Subcategory for Medication | Char | — | Grouping Qualifier | Perm | Assigned / CRF | 进一步分类。官方示例：`"CHEMOTHERAPY"`、`"HORMONAL THERAPY"`、`"ALTERNATIVE THERAPY"`。 |
| 12 | `CMPRESP` | CM Pre-specified | Char | `(NY)` | **Variable Qualifier** | Perm | Assigned / CRF | 是否在 CRF 预指定清单中询问；仅允许 `"Y"` 或空值。 |
| 13 | `CMOCCUR` | CM Occurrence | Char | `(NY)` | Record Qualifier | Perm | CRF | 预指定药是否实际使用（`"Y"`/`"N"`）；**非预指定药必须为空**。 |
| 14 | `CMSTAT` | Completion Status | Char | `(ND)` | Record Qualifier | Perm | CRF | 预指定用药问题未回答；仅允许 `"NOT DONE"` 或空值。 |
| 15 | `CMREASND` | Reason Medication Not Collected | Char | — | Record Qualifier | Perm | CRF | 未回答原因，与 `CMSTAT = "NOT DONE"` 配套。 |
| 16 | `CMINDC` | Indication | Char | — | Record Qualifier | Perm | CRF | 用药适应症/指征（为什么用该药）。官方示例：`"NAUSEA"`、`"HYPERTENSION"`。 |
| 17 | `CMCLAS` | Medication Class | Char | — | **Variable Qualifier** | Perm | Assigned / Derived | 药物类别（来自编码）。单一类别直填；多类别按 §4.2.8.3 处理（`SUPPCM`）或省略 `CMCLAS`。 |
| 18 | `CMCLASCD` | Medication Class Code | Char | — | **Variable Qualifier** | Perm | Assigned / Derived | `CMCLAS` 对应的类别代码；多类别处理规则同 `CMCLAS`。 |
| 19 | `CMDOSE` | Dose per Administration | **Num** | — | Record Qualifier | Perm | CRF | 每次给药量。**`CMDOSTXT` 有值时不得填值（官方明文互斥）**。 |
| 20 | `CMDOSTXT` | Dose Description | Char | — | Record Qualifier | Perm | CRF | 文本/范围剂量描述（如 `"200-400"`、`"15-20"`）。**`CMDOSE` 有值时不得填值（官方明文互斥）**。 |
| 21 | `CMDOSU` | Dose Units | Char | `(UNIT)` | **Variable Qualifier** | Perm | CRF | `CMDOSE`、`CMDOSTOT` 或 `CMDOSTXT` 的单位（如 `"ng"`、`"mg"`、`"mg/kg"`）。 |
| 22 | `CMDOSFRM` | Dose Form | Char | `(FRM)` | **Variable Qualifier** | Perm | CRF | 剂型（如 `"TABLET"`、`"LOTION"`）。 |
| 23 | `CMDOSFRQ` | Dosing Frequency per Interval | Char | `(FREQ)` | **Record Qualifier** | Perm | CRF | 给药频次（如 `"BID"`、`"Q12H"`、`"PRN"`、`"ONCE"`）。**v3.4 Role 变更为 `Record Qualifier`**。 |
| 24 | `CMDOSTOT` | Total Daily Dose | **Num** | — | Record Qualifier | Perm | CRF | 按每日总剂量收集时填入（单位同 `CMDOSU`）；非每日总剂量放 `SUPPCM`。 |
| 25 | `CMDOSRGM` | Intended Dose Regimen | Char | — | **Record Qualifier** | Perm | CRF | 计划给药方案文本（如 `"TWO WEEKS ON, TWO WEEKS OFF"`）。**v3.4 Role 变更为 `Record Qualifier`**。 |
| 26 | `CMROUTE` | Route of Administration | Char | `(ROUTE)` | **Variable Qualifier** | Perm | CRF | 给药途径（如 `"ORAL"`、`"INTRAVENOUS"`）。*注：SDTMIG v3.4 Final PDF 规范表（p.99）标为 Variable Qualifier。* |
| 27 | `CMADJ` | Reason for Dose Adjustment | Char | — | Record Qualifier | Perm | CRF | 剂量调整原因。官方示例：`"ADVERSE EVENT"`、`"INSUFFICIENT RESPONSE"`、`"NON-MEDICAL REASON"`。 |
| 28 | `CMRSDISC` | Reason the Intervention Was Discontinued | Char | — | Record Qualifier | Perm | CRF | 停药原因。同一治疗跨多条连续记录时，**仅填在时间上最后一条记录**。 |
| 29 | `TAETORD` | Planned Order of Element within Arm | **Num** | — | **Timing** | Perm | Derived | 用药开始所在元素在 Arm 中的计划顺序；入组前开始的用药留空。 |
| 30 | `EPOCH` | Epoch | Char | `(EPOCH)` | **Timing** | Perm | Derived | 用药开始日期时间所属的试验阶段；入组前开始的用药留空。 |
| 31 | `CMSTDTC` | Start Date/Time of Medication | Char | `ISO 8601 datetime or interval` | **Timing** | Perm | CRF | 用药开始日期时间（ISO 8601）。 |
| 32 | `CMENDTC` | End Date/Time of Medication | Char | `ISO 8601 datetime or interval` | **Timing** | Perm | CRF | 用药结束日期时间（ISO 8601；未知或仍在用可空）。 |
| 33 | `CMSTDY` | Study Day of Start of Medication | **Num** | — | **Timing** | Perm | Derived | 相对 `DM.RFSTDTC` 的用药开始研究日（无第 0 天）。 |
| 34 | `CMENDY` | Study Day of End of Medication | **Num** | — | **Timing** | Perm | Derived | 相对 `DM.RFSTDTC` 的用药结束研究日（无第 0 天）。 |
| 35 | `CMDUR` | Duration | Char | `ISO 8601 duration` | **Timing** | Perm | CRF | 仅在 CRF 直接收集疗程时填入；**不得由起止时间计算**。 |
| 36 | `CMSTRF` | Start Relative to Reference Period | Char | `(STENRF)` | **Timing** | Perm | CRF / Derived | 开始相对研究参考期（`DM.RFSTDTC`~`RFENDTC`）的前后关系；`"PRIOR"` 可转译至此；见 §4.4.7。 |
| 37 | `CMENRF` | End Relative to Reference Period | Char | `(STENRF)` | **Timing** | Perm | CRF / Derived | 结束相对研究参考期的前后关系（如 `"PRIOR"`、`"ONGOING"`、`"CONTINUING"`）；见 §4.4.7。 |
| 38 | `CMSTRTPT` | Start Relative to Reference Time Point | Char | `(STENRF)` | **Timing** | Perm | CRF / Derived | 开始相对参照时点 `CMSTTPT` 的前后关系；见 §4.4.7。 |
| 39 | `CMSTTPT` | Start Reference Time Point | Char | — | **Timing** | Perm | CRF / Assigned | `CMSTRTPT` 指向的参照时点或 ISO 8601 日期（如 `"2003-12-15"`、`"VISIT 1"`）。 |
| 40 | `CMENRTPT` | End Relative to Reference Time Point | Char | `(STENRF)` | **Timing** | Perm | CRF / Derived | 结束相对参照时点 `CMENTPT` 的前后关系（如 `"BEFORE"`、`"ONGOING"`）；见 §4.4.7。 |
| 41 | `CMENTPT` | End Reference Time Point | Char | — | **Timing** | Perm | CRF / Assigned | `CMENRTPT` 指向的参照时点或 ISO 8601 日期（如 `"2003-12-25"`、`"VISIT 2"`）。 |

> **¹ 表注**：与 `AG` 规范表不同，IG 3.4 原文 `CM` 规范表中 `CMDECOD`/`CMCAT`/`CMSCAT`/`CMCLAS`/`CMCLASCD` 的 CT 列为空白（未标 `*`），但 `CMDECOD`/`CMCLAS`/`CMCLASCD` 在使用 WHO Drug 等词典时须在 Define-XML 声明 `ExternalCodeList`。

### 3.3 官方案例及实战中高频借用的通用观察类变量

- **`CMDTC` / `CMDY`**：收集日期时间及其研究日（**IG Example 5 实际使用！**）。
- **`CMEVLINT`**：回溯评估时间窗（如 `"-PT4H"` 表示检查前 4 小时，**AG Example 2 中 `cm.xpt` 实际使用！**）。
- **`CMREASOC`**：预指定用药 `CMOCCUR = "Y"/"N"` 的原因（**v3.4 晋升标准变量**，见 IG §4.5.6）。
- **`CMLNKID` / `CMLNKGRP`**：跨表关联键（与 AE、PR、AG 等联动）。
- **一般不用的通用变量（Assumption 5）**：`--MOOD`、`--LOT`。

---

## 4. 受控术语（CT）与 WHO Drug 编码规范

大体积给药途径 `(ROUTE)`、频次 `(FREQ)`、剂型 `(FRM)` 与单位 `(UNIT)` 完整码表见配套 [[CT_干预类_给药途径频次剂型]]。

### 4.1 关键内置代码表约束

| Codelist | NCI Code | 绑定 CM 变量 | 常用值 | 硬约束 |
|---|---|---|---|---|
| `DOMAIN` | `C66734` | `DOMAIN` | `CM` | 固定填 `"CM"` |
| `NY` | `C66742` | `CMPRESP`、`CMOCCUR` | `Y`、`N` | **`CMPRESP` 仅 `Y`/空**；非预指定 `CMOCCUR` 必空 |
| `ND` | — | `CMSTAT` | `NOT DONE` | 非空必配 `CMREASND`，且 `CMOCCUR` 必空 |
| `UNIT` | `C71620` | `CMDOSU` | `mg`、`ng`、`mg/kg`、`mL`、`TABLET` | `CMDOSE`/`CMDOSTOT`/`CMDOSTXT` 共用 |
| `FRM` | `C66726` | `CMDOSFRM` | `TABLET`、`CAPSULE`、`LOTION`、`INJECTION` | 与单位区分 |
| `FREQ` | `C71113` | `CMDOSFRQ` | `QD`、`BID`、`Q12H`、`PRN`、`ONCE` | v3.4 Role = `Record Qualifier` |
| `ROUTE` | `C66729` | `CMROUTE` | `ORAL`、`INTRAVENOUS`、`SUBCUTANEOUS` | 按锁定 CT 版本填写 |
| `EPOCH` | `C99079` | `EPOCH` | `SCREENING`、`TREATMENT`、`FOLLOW-UP` | **入组前开始的药必须为空** |
| `STENRF` | `C66728` | `CMSTRF`、`CMENRF`、`CMSTRTPT`、`CMENRTPT` | `BEFORE`、`DURING`、`AFTER`、`ONGOING`、`PRIOR` | 并非全集通用，见 IG §4.4.7 |

### 4.2 WHO Drug 编码全流程与超长字符串规则

临床试验中最常见的标准词典是 **WHO Drug Dictionary（WHODrug Global B3/C3）**：

1. **三列分工**：`CMTRT`（CRF 原文，不改字） → `CMMODIFY`（如需拼写/商品名修正以便编码） → `CMDECOD`（WHODrug 返回的通用名/Preferred Name 或复方成分串）。
2. **药理类别（`CMCLAS` / `CMCLASCD`）**：通常映射自 **ATC 级别**（如 ATC Level 1~4）。若单个药物编码到**多个 ATC 类别**：
   - 遵循 **IG §4.2.8.3**（如父域填 `"MULTIPLE"` 或留空，各子类别按 `CMCLAS1`/`CMCLAS2` 放 `SUPPCM`，或按项目约定只保留主要治疗用途对应 ATC 路径并说明）；
   - **严禁**在同一格里用分号堆砌 `"NSAID; ANALGESIC"`。
3. **超 200 字符的 `CMDECOD` 拆分（Assumption 2d，复方制剂常见！）**：
   - 当 WHODrug 返回的 `CMDECOD` 超过 SAS V5 200 字节上限时，必须遵循 IG **§4.5.3.2**：**按分号（`;`）而非空格拆分**！
   - 前 ≤200 字符存 `CM.CMDECOD`；后续片段存 `SUPPCM`，`QNAM = "CMDECOD1"`, `"CMDECOD2"`…（因 `CMDECOD` 为 7 字符，直接追加 1 位数字），**`QLABEL` 保持原样 `"Standardized Medication Name"`（不加数字后缀！）**。
4. **词典查无对应值**：`CMDECOD` 留空，**严禁自造**；在 **Define-XML** 中必须通过 `ExternalCodeList` 声明词典名称与确切版本（如 `WHODrug Global B3 March 2024`）。

---

## 5. IG 3.4 官方 5 条 Assumptions 逐条精讲（PDF p.100–101）

| 编号 | 主题 | 官方规则核心内容与 Spec 落地要求 |
|---|---|---|
| **1** | **数据集结构粒度** | `1 record per medication intervention episode, constant-dosing interval, or prespecified medication assessment per subject`。提交粒度可不同于采集粒度：常见按“方案变化新建一行”或“合并汇总为范围/最高剂量”（前提是满足评估需求）。 |
| **2** | **描述、编码与超 200 字符** | ① `CMTRT` 为 Req，仅放药名（或预指定药组描述），**严禁含剂量/剂型**（`"ASPIRIN 100MG TABLET"` 须拆分）。<br>② 允许改写原文编码时用 `CMMODIFY`。<br>③ `CMDECOD` 须在 Define-XML `ExternalCodeList` 声明词典与版本。<br>④ **2d**：WHODrug `CMDECOD` >200 字符时，按 **§4.5.3.2** 拆至 `SUPPCM`，**拆分点为分号而非空格**。 |
| **3** | **预指定四件套** | `CMPRESP="Y"` 标识预指定；`CMOCCUR="Y"/"N"` 标识是否发生。**非预指定药 `CMOCCUR` 必空**；全为自由文本采集时可不建 `CMPRESP`/`CMOCCUR` 列。预指定未答时，`CMOCCUR` 留空、`CMSTAT="NOT DONE"`，`CMREASND` 写原因。 |
| **4** | **相对时点表示长期用药** | 如受试者多年来持续使用避孕药：`CMSTDTC` 存已知起始（可为部分日期），`CMENDTC` 留空，同时设置 **`CMENTPT = "2007-04-30"`（评估日期）**、**`CMENRTPT = "ONGOING"`**。 |
| **5** | **一般不用的通用变量** | 允许借用任意 Identifier/Timing/Interventions Qualifier，但 **`--MOOD`** 和 **`--LOT`** 一般不在 CM 中使用。 |

---

## 6. 核心难点深度剖析：`CMPRESP` / `CMOCCUR` / `CMSTAT` / `CMREASND` / `CMREASOC`

这五个变量在预指定用药（Checklist / 层级问询）中极易填错，按下面决策树逐项对号入座：

```text
该条记录来自“自由文本登记（未预指定）”还是“CRF 预指定清单/类别”？
├─ 自由文本（未预指定）
│   └─ CMPRESP = 空  |  CMOCCUR = 空  |  CMSTAT = 空  |  CMREASND = 空  |  CMREASOC = 空
└─ CRF 预指定（CMPRESP = "Y"）
    ├─ 问题没回答 / 漏问 / 拒答
    │   └─ CMOCCUR = 空  |  CMSTAT = "NOT DONE"  |  CMREASND = 未答原因（如 "Subject declined"）
    ├─ 回答了“没用”
    │   └─ CMOCCUR = "N" |  CMSTAT = 空  |  CMREASND = 空  |  CMREASOC = 未用原因（如收集）
    └─ 回答了“用了”
        └─ CMOCCUR = "Y" |  CMSTAT = 空  |  CMREASND = 空  |  CMREASOC = 用药原因（非医学指征时）
```

> [!warning] `CMINDC` vs `CMREASOC` vs `CMREASND` 三者绝不能混
> - **`CMINDC`**（医学适应症/指征）：**治什么病**（如 `"NAUSEA"`、`"HYPERTENSION"`、`"RHEUMATOID ARTHRITIS"`）。
> - **`CMREASOC`**（`OCCUR` 的原因，v3.4 晋升标准变量）：为什么某预指定用药 `CMOCCUR = "N"` 或 `"Y"`（如患者不耐受未用）。
> - **`CMREASND`**（未完成收集的原因）：为什么**连用没用这个答案都没收集到**（与 `CMSTAT = "NOT DONE"` 绑定）。
> - 若是非预指定干预、且收集到的原因不属于医学指征，按 IG §4.5.6 放 `SUPPCM` 的 **`CMREAS`**。
> - 另外提醒 IG §4.5.7：**类似 `"Did the subject have any concomitant medications?"` 这种纯粹问“有没有任何合并用药”的总开关问题，不应在 CM 生成记录**（与 Example 5 中针对具体病种/药物类别的 `"PRIOR RA MEDICATIONS"` 不同）。

---

## 7. IG 3.4 官方 5 个 Examples 完整精编（PDF p.101–103）

### Example 1：三种记录粒度对比（逐次 / 恒定区间 / PRN 汇总）〔IG p.101–102〕

3 名受试者在同一时间段服用阿司匹林：

| Row | STUDYID | DOMAIN | USUBJID | CMSEQ | CMTRT | CMDOSE | CMDOSU | CMDOSFRQ | CMSTDTC | CMENDTC |
|---:|---|---|---|---:|---|---:|---|---|---|---|
| 1 | ABC | CM | ABC-0001 | 1 | ASPIRIN | 100 | mg | ONCE | 2004-01-01 | 2004-01-01 |
| 2 | ABC | CM | ABC-0001 | 2 | ASPIRIN | 100 | mg | ONCE | 2004-01-02 | 2004-01-02 |
| 3 | ABC | CM | ABC-0001 | 3 | ASPIRIN | 100 | mg | ONCE | 2004-01-03 | 2004-01-03 |
| 4 | ABC | CM | ABC-0001 | 4 | ASPIRIN | 100 | mg | ONCE | 2004-01-07 | 2004-01-07 |
| 5 | ABC | CM | ABC-0001 | 5 | ASPIRIN | 100 | mg | ONCE | 2004-01-07 | 2004-01-07 |
| 6 | ABC | CM | ABC-0001 | 6 | ASPIRIN | 100 | mg | ONCE | 2004-01-09 | 2004-01-09 |
| 7 | ABC | CM | ABC-0002 | 1 | ASPIRIN | 100 | mg | QD | 2004-01-01 | 2004-01-03 |
| 8 | ABC | CM | ABC-0002 | 2 | ASPIRIN | 100 | mg | BID | 2004-01-07 | 2004-01-07 |
| 9 | ABC | CM | ABC-0002 | 3 | ASPIRIN | 100 | mg | QD | 2004-01-09 | 2004-01-09 |
| 10 | ABC | CM | ABC-0003 | 1 | ASPIRIN | 100 | mg | PRN | 2004-01-01 | 2004-01-09 |

### Example 2：极简记录（仅关心是否暴露某类抗惊厥药）〔IG p.102〕

| Row | STUDYID | DOMAIN | USUBJID | CMSEQ | CMTRT | CMCAT |
|---:|---|---|---|---:|---|---|
| 1 | ABC123 | CM | 1 | 1 | LITHIUM | ANTI-CONVULSANT |
| 2 | ABC123 | CM | 2 | 1 | VPA | ANTI-CONVULSANT |

### Example 3：预指定抗抑郁药 Checklist（`Y` / `N` / `NOT DONE`）〔IG p.102〕

| Row | STUDYID | DOMAIN | USUBJID | CMSEQ | CMTRT | CMPRESP | CMOCCUR | CMSTAT | CMREASND |
|---:|---|---|---|---:|---|---|---|---|---|
| 1 | ABC123 | CM | 1 | 1 | ZOLOFT | Y | Y | | |
| 2 | ABC123 | CM | 1 | 2 | PROZAC | Y | N | | |
| 3 | ABC123 | CM | 1 | 3 | PAXIL | Y | | NOT DONE | Didn't ask due to interruption |

### Example 4：联合治疗编组 `CMGRPID` 与停药原因 `CMRSDISC`〔IG p.102–103〕

丙肝（HCV）三联方案：`CMGRPID = "1"` **仅在各自受试者内分组**，受试者 `ABC123-765` 与 `ABC123-899` 同取 `"1"` 纯属巧合。

| Row | STUDYID | DOMAIN | USUBJID | CMSEQ | CMGRPID | CMTRT | CMCAT | CMDOSFRM | CMROUTE | CMRSDISC |
|---:|---|---|---|---:|---|---|---|---|---|---|
| 1 | ABC123 | CM | ABC123-765 | 1 | 1 | PEGINTRON | HCV TREATMENT | INJECTION | SUBCUTANEOUS | COMPLETED SCHEDULED TREATMENT |
| 2 | ABC123 | CM | ABC123-765 | 2 | 1 | RIBAVIRIN | HCV TREATMENT | TABLET | ORAL | COMPLETED SCHEDULED TREATMENT |
| 3 | ABC123 | CM | ABC123-765 | 3 | 1 | BOCEPREVIR | HCV TREATMENT | TABLET | ORAL | COMPLETED SCHEDULED TREATMENT |
| 4 | ABC123 | CM | ABC123-899 | 1 | 1 | PEGINTRON | HCV TREATMENT | INJECTION | SUBCUTANEOUS | TOXICITY/INTOLERANCE |
| 5 | ABC123 | CM | ABC123-899 | 2 | 1 | RIBAVIRIN | HCV TREATMENT | TABLET | ORAL | TOXICITY/INTOLERANCE |
| 6 | ABC123 | CM | ABC123-899 | 3 | 1 | BOCEPREVIR | HCV TREATMENT | TABLET | ORAL | TOXICITY/INTOLERANCE |

### Example 5：层级预指定用药与 `CMENRTPT`/`CMENTPT`（**v3.4 新增！**）〔IG p.103〕

背景：类风湿关节炎（RA）研究，先按大类询问是否用过 **Prior RA Medications**，再按亚类询问是否用过 **Prior DMARDs**；若受试者用过 DMARDs，再自由文本登记具体药物（仅展示 2 名受试者的 DMARDs 相关记录）。

**`cm.xpt`**

| Row | STUDYID | DOMAIN | USUBJID | CMSEQ | CMTRT | CMCAT | CMSCAT | CMPRESP | CMOCCUR | CMINDC | CMDTC | CMDY | CMENRTPT | CMENTPT |
|---:|---|---|---|---:|---|---|---|---|---|---|---|---:|---|---|
| 1 | ABC123 | CM | 101 | 1 | PRIOR RA MEDICATIONS | PRIOR RA MEDICATIONS | | Y | Y | RHEUMATOID ARTHRITIS | 2020-02-02 | -1 | | |
| 2 | ABC123 | CM | 101 | 2 | PRIOR DMARDS | PRIOR RA MEDICATIONS | PRIOR DMARDS | Y | N | RHEUMATOID ARTHRITIS | 2020-02-02 | -1 | | |
| 3 | ABC123 | CM | 102 | 1 | PRIOR RA MEDICATIONS | PRIOR RA MEDICATIONS | | Y | Y | RHEUMATOID ARTHRITIS | 2020-01-25 | -3 | | |
| 4 | ABC123 | CM | 102 | 2 | PRIOR DMARDS | PRIOR RA MEDICATIONS | PRIOR DMARDS | Y | Y | RHEUMATOID ARTHRITIS | 2020-01-25 | -3 | | |
| 5 | ABC123 | CM | 102 | 3 | SULFASALAZINE | PRIOR RA MEDICATIONS | PRIOR DMARDS | | | RHEUMATOID ARTHRITIS | 2020-01-25 | -3 | BEFORE | 2020-01-25 |
| 6 | ABC123 | CM | 102 | 4 | METHOTREXATE | PRIOR RA MEDICATIONS | PRIOR DMARDS | | | RHEUMATOID ARTHRITIS | 2020-01-25 | -3 | ONGOING | 2020-01-25 |

**Example 5 逐行精读（写免疫/肿瘤既往治疗 Spec 必看！）**：
- **Row 1 & 3（大类问题）**：`CMTRT = CMCAT = "PRIOR RA MEDICATIONS"`，`CMSCAT` 空，`CMPRESP = "Y"`，`CMOCCUR = "Y"`，表示是对**整个大类**的预指定提问。
- **Row 2（亚类阴性）**：受试者 `101` 回答未用过 DMARDs → `CMTRT = CMSCAT = "PRIOR DMARDS"`，`CMPRESP = "Y"`，`CMOCCUR = "N"`，因此后面**不再有**具体 DMARD 药物记录。
- **Row 4（亚类阳性）**：受试者 `102` 回答用过 DMARDs → `CMOCCUR = "Y"`，引出下面两条自由文本具体药。
- **Row 5 & 6（具体药物，非预指定）**：`SULFASALAZINE` 与 `METHOTREXATE` **不是预指定的**，所以 **`CMPRESP` 与 `CMOCCUR` 均为空**！且因为未收集具体起止日期，而是采集“评估日（`2020-01-25`）时是否仍在用”，所以精准使用 **`CMENTPT = "2020-01-25"`** + **`CMENRTPT = "BEFORE"` / `"ONGOING"`**。
- **注意借用列**：本例直接使用了通用观察类变量 **`CMDTC`** 与 **`CMDY`**（在 41 个标准 CM 变量之外，需在 Spec 中标明来源）。

---

## 8. Spec 撰写与 SAS 编程派生实战手册

### 8.1 编写 CM Spec 的必检清单

| Spec 工作表 | 必检项 |
|---|---|
| **`Datasets`** | Dataset=`CM`、Label=`Concomitant/Prior Medications`、Class=`INTERVENTIONS`、Keys=`STUDYID, USUBJID, CMTRT, CMSTDTC`、Repeating=`Yes`。 |
| **`Variables`** | 严格按 41 列官方物理顺序排列；按需追加 `CMDTC`/`CMDY`/`CMREASOC`/`CMEVLINT`/`CMLNKID`；**`CMDOSFRQ`、`CMDOSRGM` Role 均填 `Record Qualifier`**；`CMROUTE` 按锁定规则库（v3.4 Final PDF 为 `Variable Qualifier`）；区分 6 个 `Num` 与 35 个 `Char` 列。 |
| **`Methods`** | 写明 **CM vs EX/AG 边界规则**、**`CMTRT` 剥离剂量剂型规则**、**`CMCAT` 既往/合并口径**（相对 `RFSTDTC`）、**WHODrug 编码版本及 >200 字符按分号拆分规则**、**`CMDOSE`/`CMDOSTXT` 互斥规则**、**`CMRSDISC` 仅填末行规则**。 |
| **`CodeLists`** | 配置 `(NY)`/`(ND)`/`(UNIT)`/`(FRM)`/`(FREQ)`/`(ROUTE)`/`(EPOCH)`/`(STENRF)`；`ExternalCodeList` 声明 **WHODrug 名称与版本**。 |
| **`ValueLevel`** | 若使用 `SUPPCM`（如 `CMDECOD1` 拆长文本、`CMCLAS1..n` 多类别、`CMREAS` 非医学原因），逐项写明 `QNAM`/`QLABEL`/`QORIG`/`CodeList`。 |

### 8.2 SAS 编程核心派生模板（含 >200 字符按分号拆分 & 研究日）

```sas
/* 1. 准备 CM 主体变量与安全互斥校验 */
data cm_prep;
    length STUDYID $20 DOMAIN $2 USUBJID $40 CMTRT CMMODIFY $200 CMDECOD $32767 /* 暂存宽长度供下游按分号拆分 */
           CMCAT CMSCAT $60 CMPRESP CMOCCUR $1 CMSTAT $8 CMREASND CMINDC $200
           CMCLAS $200 CMCLASCD $40 CMDOSTXT $40 CMDOSU $40 CMDOSFRM $60
           CMDOSFRQ $40 CMDOSRGM $200 CMROUTE $60 CMADJ CMRSDISC $200
           CMSTDTC CMENDTC $40 CMENRTPT $20 CMENTPT $40;
    set raw_cm;

    DOMAIN = 'CM';
    CMTRT  = strip(upcase(raw_drug_name));

    /* 官方明文互斥：CMDOSE 与 CMDOSTXT 不得同时有值 */
    if not missing(CMDOSE) and not missing(CMDOSTXT) then do;
        put 'ERROR: 剂量和剂量文本冲突，核查原值。' usubjid= cmdose= cmdostxt=;
        abort cancel;
    end;

    /* 预指定四件套逻辑兜底 */
    if CMPRESP ne 'Y' then call missing(CMOCCUR);
    if CMSTAT = 'NOT DONE' then call missing(CMOCCUR);
    else call missing(CMREASND);

    /* 研究日计算（无第 0 天；部分日期不计算） */
    if index(strip(CMSTDTC), '/') = 0 and prxmatch('/^\d{4}-\d{2}-\d{2}(T\d{2}(:\d{2}(:\d{2}(\.\d+)?)?)?(Z|[+-]\d{2}:\d{2})?)?$/', strip(CMSTDTC)) and index(strip(RFSTDTC), '/') = 0 and prxmatch('/^\d{4}-\d{2}-\d{2}(T\d{2}(:\d{2}(:\d{2}(\.\d+)?)?)?(Z|[+-]\d{2}:\d{2})?)?$/', strip(RFSTDTC)) then do;
        _stdt = input(substr(strip(CMSTDTC), 1, 10), ?? yymmdd10.);
        _rfdt = input(substr(strip(RFSTDTC), 1, 10), ?? yymmdd10.);
        if not missing(_stdt) and not missing(_rfdt) then
            CMSTDY = _stdt - _rfdt + (_stdt >= _rfdt);
    end;
    if index(strip(CMENDTC), '/') = 0 and prxmatch('/^\d{4}-\d{2}-\d{2}(T\d{2}(:\d{2}(:\d{2}(\.\d+)?)?)?(Z|[+-]\d{2}:\d{2})?)?$/', strip(CMENDTC)) and index(strip(RFSTDTC), '/') = 0 and prxmatch('/^\d{4}-\d{2}-\d{2}(T\d{2}(:\d{2}(:\d{2}(\.\d+)?)?)?(Z|[+-]\d{2}:\d{2})?)?$/', strip(RFSTDTC)) then do;
        _endt = input(substr(strip(CMENDTC), 1, 10), ?? yymmdd10.);
        _rfdt = input(substr(strip(RFSTDTC), 1, 10), ?? yymmdd10.);
        if not missing(_endt) and not missing(_rfdt) then
            CMENDY = _endt - _rfdt + (_endt >= _rfdt);
    end;

    /* 仍在用（无结束日期）且采集了评估日时设置 CMENRTPT/CMENTPT（参考 Ex5 / Assumption 4） */
    if missing(CMENDTC) and upcase(raw_ongoing)='Y' then do;
        if not missing(raw_assess_dtc) then do;
            CMENRTPT='ONGOING';
            CMENTPT=raw_assess_dtc;
        end;
        else do;
            call missing(CMENRTPT,CMENTPT);
            put 'WARNING: 持续用药缺评估时点。' usubjid=;
        end;
    end;
    drop _stdt _endt _rfdt;
run;

/* 2. 先区分独立疗程（_course_id），再生成唯一 CMSEQ，并确保 CMRSDISC 仅保留在同一疗程最后一个剂量区间 */
proc sort data=cm_prep;
    by STUDYID USUBJID CMTRT _course_id CMSTDTC CMENDTC;
run;

data cm_base;
    set cm_prep;
    by STUDYID USUBJID CMTRT _course_id;
    if first.USUBJID then CMSEQ = 0;
    CMSEQ + 1;
    /* 同药两次独立疗程各自保留停药原因，仅清掉同一疗程内的非末条区间 */
    if not last._course_id then call missing(CMRSDISC);
run;

/* 3. 约定输入为单字节文本，词典成分以分号分隔。
   只在分号边界切分，分号与后续空格保留在下一段开头。
   为避免 XPT 去除尾空格，本例要求分号前无空格。 */
data cm(drop=_raw_decod _rem _cut _idx _part _suffix _course_id rdomain idvar idvarval qnam qlabel qval qorig qeval)
     supp_decod(keep=studyid rdomain usubjid idvar idvarval qnam qlabel qval qorig qeval);
    length rdomain $2 idvar qnam $8 idvarval $40 qlabel $40 qval cmdecod _part $200
           qorig qeval $40 _rem $32767 _suffix $8;
    set cm_base(rename=(CMDECOD=_raw_decod));
    _rem=strip(_raw_decod);
    _idx=0;
    do until (missing(_rem));
        if lengthn(_rem)<=200 then do;
            _part=_rem;
            _rem='';
        end;
        else do;
            /* 找前 201 字节的最后一个分号，留到下一段，保留分号后的空格。 */
            _cut=findc(substr(_rem,1,201),';','b');
            if _cut<=1 then do;
                put 'ERROR: 无可用分号边界，请核对超长单项。' usubjid= cmseq=;
                abort cancel;
            end;
            if substr(_rem,_cut-1,1)=' ' then do;
                put 'ERROR: 分号前有空格，请先核实词典格式。' usubjid= cmseq=;
                abort cancel;
            end;
            _part=substr(_rem,1,_cut-1);
            _rem=substr(_rem,_cut);
        end;
        if _idx=0 then do;
            CMDECOD=_part;
            output cm;
        end;
        else do;
            RDOMAIN='CM'; IDVAR='CMSEQ'; IDVARVAL=strip(put(cmseq,best32.));
            _suffix=strip(put(_idx,8.));
            QNAM=cats(substr('CMDECOD',1,8-lengthn(_suffix)),_suffix);
            QLABEL='Standardized Medication Name';
            QORIG='Derived'; QEVAL=''; QVAL=_part;
            output supp_decod;
        end;
        _idx=_idx+1;
    end;
run;
```

*(注：拆分后可用还原测试比对按数字后缀顺序直接拼接的全文与原始 `CMDECOD`，并检查 `supp_decod` 前 6 列唯一。)*

---

## 9. 与其他域的跨表一致性勾稽矩阵

| 关联域 | 关键勾稽规则（QC 必查） |
|---|---|
| [[DM_人口学]] | `CM.USUBJID ⊆ DM.USUBJID`；`CMSTDY`/`CMENDY` 严格对齐 `DM.RFSTDTC`；入组前开始（`CMSTDTC < RFSTDTC`）的用药 `EPOCH`/`TAETORD` 为空。 |
| [[EX_暴露]] / [[EC_按收集方式记录的暴露]] | 严查试验治疗是否误入 CM（重复计入 EX 与 CM）；如方案含相同通用名背景治疗，需有明确来源/角色区分。 |
| [[AG_操作剂]] | 治疗目的进 CM，操作目的进 AG（参见 AG Example 2 中 `cm.xpt` 的 `RV1` 联表）。 |
| [[AE_不良事件]] | 因 AE 启动的合并用药（`AE.AECONTRT="Y"` 时，审阅员会期待 CM 中找到对应 `CMINDC` 或 `RELREC` 关联记录；且用药日期应合理衔接 AE 起止日期）。 |
| [[MH_病史]] | 长期既往用药的 `CMINDC` 通常应与 `MH` 记录对应。 |
| [[PR_操作与程序]] | 手术/操作放 PR，围手术期治疗用药放 CM，术中麻醉/造影剂放 AG。 |
| [[ML_餐食]] / [[SU_物质使用]] | 治疗低血糖的糖/食物进 CM；日常餐食进 ML；烟酒咖啡进 SU。 |
| [[SUPP_补充限定]] / [[RELREC_记录关系]] | `SUPPCM` 的 `RDOMAIN='CM'`、`IDVAR='CMSEQ'`；`CMDECOD1` 等长文本拆分的 `QLABEL` 不带数字后缀；`CMCLAS1..n` 等多值限定的 `QLABEL` 须唯一命名。 |

---

## 10. 常见错误清单 + Pinnacle 21 核查对照与 cSDRG 模板

### 10.1 高频错误快速自查表

| 类别 | 典型错误 | 正确做法 |
|---|---|---|
| **主题/编码** | `CMTRT="ASPIRIN 100MG TABLET"` | 拆为 `CMTRT` + `CMDOSE`/`CMDOSU`/`CMDOSFRM` |
| **主题/编码** | `CMDECOD` 有值但 Define 未配 `ExternalCodeList` | 声明 WHODrug 名称与确切版本 |
| **编码** | 超 200 字符 `CMDECOD` 按空格截断或硬截 200 字符 | 按 Assumption 2d **在分号处拆分**至 `SUPPCM.CMDECOD1..n` |
| **编码** | 多 ATC 类别用分号拼在 `CMCLAS` 一格内 | 按 §4.2.8.3 拆分 `SUPPCM` 或省略 |
| **分域** | 试验药或造影剂/检查支扩剂混进 CM | 分别迁至 `EX` / `AG` |
| **互斥** | `CMDOSE` 与 `CMDOSTXT` 同时有值 | 官方明文互斥，二选一 |
| **预指定** | 非预指定药填了 `CMOCCUR`；`CMSTAT="NOT DONE"` 仍填 `CMOCCUR` 或缺 `CMREASND` | 严格按第 6 节决策树填写 |
| **预指定** | 在 CM 生成 `CMTRT="ANY CONCOMITANT MEDICATION?"` | IG §4.5.7 明令禁止（无意义的“是否有任何用药”总开关问题） |
| **业务** | `CMRSDISC` 填在多段连续记录的每一行 | 仅填在时间上**最后一条记录** |
| **业务** | `CMCAT` 与 `CMCLAS` 混用；`CMINDC` 与 `CMREASND` 混用 | `CMCAT`=业务分类；`CMCLAS`=药理分类；`CMINDC`=适应症；`CMREASND`=未答原因 |
| **时间** | 入组前开始的药填了 `EPOCH`/`TAETORD`；部分日期强行补 `01`；`CMSTDY=0` | 既往用药 `EPOCH`/`TAETORD` 留空；保留部分日期；无第 0 天 |

### 10.2 高频 Pinnacle 21（SDTMIG 3.4）核查提示与 cSDRG 说明模板

| 检查点（编号与级别以目标 P21 规则库为准） | 常见触发原因 | 是真错吗？ / 处理与 cSDRG 话术 |
|---|---|---|
| 缺少 Req 变量 `CMTRT` | `CMTRT` 为空 | **真错，必改**。 |
| `CMDOSE` 与 `CMDOSTXT` 同时有值 | 数值与文本描述重复填充 | **真错，必改**。二选一保留。 |
| `CMENDTC` 早于 `CMSTDTC` | 录入倒置 | **真错，必改**。核实源数据并提 Query。 |
| `CT2002`（可扩展码表术语检查：`CMDOSU`/`CMDOSFRM`/`CMDOSFRQ`/`CMROUTE` 非 CT；具体规则号与级别以目标 P21 规则库为准） | 自由文本未标准化 | **真错，必改**；确属 Extensible 码表合理扩展时在 Define-XML 声明。 |
| `CMSTAT="NOT DONE"` 冲突 | `CMOCCUR` 非空或缺 `CMREASND` | **真错，必改**。 |
| 变量元数据检查点（变量 Role 与 IG 3.4 / Define-XML 不一致；具体规则号以目标 P21 规则库为准） | v3.3 沿用 `CMDOSFRQ`/`CMDOSRGM` 为 `Variable Qualifier` | **真错，必改**。v3.4 均改为 **`Record Qualifier`**。 |
| `CMDECOD` 词典未声明 | Define-XML 漏配 WHODrug `ExternalCodeList` | **真错，必改**。 |
| 受试者引用完整性检查点（`USUBJID` 不在 `DM`；具体规则号以目标 P21 规则库为准） | 孤儿受试者 | **真错，必改**。 |
| `CM` 有记录但 `CMSTDTC` 为空 | 仅收集了 `CMENRTPT`/`CMENTPT`（如 Example 5）或未知开始日期 | **视情况**：如确属未知或仅按评估点收集（如 IG Example 5），属合法情况，在 cSDRG 说明 *"Start dates were not collected/unknown; relative timing variables were populated per SDTMIG v3.4 Section 6.1.2 Example 5."* |

---

## 11. SDTMIG v3.4 vs v3.3 完整差异清单（含 Appendix E p.455）

| 变更项 | SDTMIG v3.3 | SDTMIG v3.4 | Spec 升级动作 |
|---|---|---|---|
| **变量数量** | 41 个标准变量 | 41 个标准变量（无增删） | 维持 41 列结构 |
| **`CMDOSFRQ` / `CMDOSRGM` Role** | `Variable Qualifier` | **均为 `Record Qualifier`**（Appendix E 6.1 明确变更） | 更新 Variables Spec 与 Define-XML Role |
| **`CMROUTE` Role** | `Variable Qualifier` | **SDTMIG v3.4 Final PDF（p.99）规范表仍为 `Variable Qualifier`** | 默认按 v3.4 Final 原表填 `Variable Qualifier`，跑 P21 核实 |
| **Official Examples** | Example 1–4 | **新增 Example 5**（类风湿关节炎层级预指定 + `CMDTC`/`CMDY`/`CMENRTPT`/`CMENTPT`） | 涉及疾病大类/亚类既往治疗询问时参照 Example 5 建模 |
| **通用变量 `--REASOC`** | 补充限定词 | 晋升为 SDTM v2.0 标准变量（可按需借用 `CMREASOC`） | 解释预指定 `CMOCCUR="Y"/"N"` 原因时用 `CMREASOC` |
| **ISO 8601 格式描述** | 笼统写 `ISO 8601` | 细化为 `ISO 8601 datetime or interval` / `ISO 8601 duration` | 更新 Variables Spec Format 列 |
| **结构 / Key** | 相同 | 不变 | `TS` 声明 `SDTIGVER=3.4`、`SDTMVER=2.0` |

---

## 12. 原文页码速查与进阶自测题

### 12.1 原文页码速查（`SDTMIG_v3.4.pdf`）

| 内容 | PDF 页码 |
|---|---|
| CM Description / Specification（41 变量） | 98–100 |
| CM Assumptions 1–5（粒度、编码与 >200 字符分号拆分、预指定、长期用药、`--MOOD`/`--LOT`） | 100–101 |
| CM Example 1（三种记录粒度对比） | 101–102 |
| CM Example 2（抗惊厥药极简表）& Example 3（抗抑郁药预指定清单） | 102 |
| CM Example 4（HCV 联合治疗 `CMGRPID` & `CMRSDISC`） | 102–103 |
| CM Example 5（RA 既往用药层级预指定，**v3.4 新增**） | 103 |
| 通用规则：4.2.8.3 多值限定 / 4.5.3.2 >200 字符拆分 / 4.5.6 `--REASOC` / 4.5.7 预指定 | 35 / 55–56 / 57–58 |
| Appendix E（6.1 `--DOSFRQ`/`--DOSRGM` 角色变更 & 6.1.2 Example 5 新增） | 455 |

### 12.2 进阶自测题（8 题，点击展开答案）

> [!question]- 题 1：WHODrug 返回的某复方药 `CMDECOD` 长达 240 个字符，应该在空格还是分号处拆分？拆到 `SUPPCM` 后 `QLABEL` 要写 `"Standardized Medication Name 1"` 吗？
> 必须按 **Assumption 2d** 在**分号（`;`）而非空格处**拆分。且因属于长文本拆分（IG §4.5.3.2，非多值限定），`QNAM = "CMDECOD1"`，但 **`QLABEL` 保持原样 `"Standardized Medication Name"`，不加数字后缀**。

> [!question]- 题 2：在 SDTMIG v3.4 中，`CMDOSFRQ`、`CMDOSRGM` 的 Role 改成了什么？`CMROUTE` 在 v3.4 Final PDF 规范表里是什么？
> `CMDOSFRQ` 与 `CMDOSRGM` 均已正式改为 **`Record Qualifier`**（Appendix E 6.1）；`CMROUTE` 在 SDTMIG v3.4 Final PDF（p.99）规范表中仍为 **`Variable Qualifier`**。

> [!question]- 题 3：v3.4 新增的 CM Example 5 中，受试者 102 回答“用过 Prior DMARDs”，并自由文本上报了 `SULFASALAZINE` 和 `METHOTREXATE`。请问这两条具体药物记录的 `CMPRESP` 和 `CMOCCUR` 怎么填？
> **均留空！** 只有大类问题 `"PRIOR RA MEDICATIONS"` 和亚类问题 `"PRIOR DMARDS"` 填了 `CMPRESP = "Y"`、`CMOCCUR = "Y"`；具体上报的 `SULFASALAZINE` 和 `METHOTREXATE` 是非预指定自由文本，因此 `CMPRESP` 与 `CMOCCUR` 必须为空。

> [!question]- 题 4：受试者 A 和受试者 B 在同一个丙肝研究里都接受了 `PEGINTRON + RIBAVIRIN + BOCEPREVIR`，在 `CM` 中两者的 `CMGRPID` 都是 `"1"`。这说明可以把 A 和 B 的 `CMGRPID="1"` 跨受试者合并分析吗？
> **不可以。** `CMGRPID` 仅在**同一受试者内有效**（Example 4 明确强调两个不同受试者取相同值纯属巧合）。

> [!question]- 题 5：某药物因剂量从 10 mg 调到 20 mg 拆成了 2 条连续记录，最终因不耐受停药。`CMRSDISC` 应该填在两行上还是只填在某一行？
> **只填在时间上最后一条记录**（20 mg 那一行），第一行留空（规范表 `CMRSDISC` CDISC Notes 明文要求）。

> [!question]- 题 6：受试者因轻度低血糖口服了两块糖和一杯含糖饮料；另一次在糖尿病筛查 OGTT 中喝了 75 g 葡萄糖溶液。分别归哪个域？
> 治疗低血糖的食物/饮料 → **`CM`**；葡萄糖耐量试验施用的葡萄糖 → **[[AG_操作剂]]**；日常三餐/常规营养品 → **[[ML_餐食]]**。

> [!question]- 题 7：可以在 `CM` 域里生成一条 `CMTRT = "ANY CONCOMITANT MEDICATION?"`、`CMOCCUR = "N"` 的记录来证明某个受试者没吃过任何合并用药吗？
> **不可以。** IG §4.5.7 明文规定：这类“有没有任何合并用药”的总开关问题既不是有效的 `CMTRT`，也没有记录意义，不应放入 `CM`。

> [!question]- 题 8：`CMDOSE` 与 `CMDOSTXT`、`CMINDC` 与 `CMREASND` 分别有什么区别？
> `CMDOSE`（数值型单次剂量）与 `CMDOSTXT`（文本/范围剂量）**官方明文互斥**，不可同时有值。`CMINDC` 是**治疗什么病（适应症）**；`CMREASND` 是**为什么没回答预指定用药问题（与 `CMSTAT = "NOT DONE"` 配套）**。

---

## 相关笔记

- [[00_SDTM教程总索引]]
- [[03_域的分类与数据集结构]]
- [[04_变量角色与Core属性]]
- [[05_变量命名与派生规则]]
- [[06_日期时间与ISO8601]]
- [[07_受控术语与编码]]
- [[DM_人口学]]
- [[EX_暴露]]
- [[EC_按收集方式记录的暴露]]
- [[PR_操作与程序]]
- [[AG_操作剂]]
- [[AE_不良事件]]
- [[MH_病史]]
- [[SU_物质使用]]
- [[ML_餐食]]
- [[DA_药物计数]]
- [[SUPP_补充限定]]
- [[RELREC_记录关系]]
- [[09_DefineXML与Pinnacle21]]
- [[10_版本差异_v3.3与v3.4]]
