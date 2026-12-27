---
title: LB 实验室检查（Laboratory Test Results）
tags:
  - SDTM
  - SDTMIG34
  - 发现类
  - LB
  - Spec参考
category: 发现类域
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
created: 2026-12-06
updated: 2026-12-20
related:
  - "[[00_SDTM教程总索引]]"
  - "[[CT_LB_实验室检项与单位]]"
  - "[[DM_人口学]]"
  - "[[EX_暴露]]"
  - "[[VS_生命体征]]"
  - "[[EG_心电图检查]]"
  - "[[IS_免疫原性样本评估]]"
  - "[[MB_微生物学样本]]"
  - "[[MS_微生物药敏]]"
  - "[[PC_药代动力学浓度]]"
  - "[[PP_药代动力学参数]]"
  - "[[SUPP_补充限定]]"
  - "[[RELREC_记录关系]]"
  - "[[RELSPEC_相关样本_v3.4]]"
  - "[[BS_生物样本发现]]"
  - "[[BE_生物样本事件]]"
  - "[[GF_基因组学发现]]"
  - "[[CP_细胞表型发现]]"
---

# LB 实验室检查（Laboratory Test Results）

> [!summary] 定位：写 LB Spec 的单点权威参考手册（无需再翻 IG 3.4）
> - LB 是临床试验数据量最大、最核心的 **Findings（发现类）** 域之一，也是“**原值 / 标准字符值 / 标准数值**”三件套与 **LOINC 映射元数据** 的标杆范本。
> - 本文档完整收录 **SDTMIG v3.4 Section 6.3.5.6（PDF p.241–248）** 及通用规范 **Section 6.3.5.1（p.194–196）**、**Section 4.5.1 / 4.5.5**、**Appendix E（p.457）** 的全部元数据、**62 个标准变量逐字规范**、**8 条 Assumptions**、**5 个官方案例**、**SAS 实战代码**、**P21 核查与 cSDRG 模板**。
> - 配套重磅受控术语速查库：**[[CT_LB_实验室检项与单位]]**（含 115 个唯一 LB 检项的 `LBTESTCD`/`LBTEST`、SI 与传统单位换算系数、`LBSPEC`、`LBNRIND`、定性结果及 v3.4 新变量 CT）。
> - Excel 可直接复制粘贴的 Spec 模板：[LB_Variables_IG34.csv](../11_Spec模板库/LB_Variables_IG34.csv)（62 标准变量 + 2 通用实验室可选变量）｜ [LB_CodeLists_IG34.csv](../11_Spec模板库/LB_CodeLists_IG34.csv)（全套核心代码表与 115 个 LB 检项及 10 个跨域参考项）。

分类：发现类域 ｜ 总索引：[[00_SDTM教程总索引]] ｜ 配套码表：[[CT_LB_实验室检项与单位]] ｜ 相关：[[DM_人口学]]、[[EX_暴露]]、[[VS_生命体征]]、[[EG_心电图检查]]、[[SUPP_补充限定]]、[[RELSPEC_相关样本_v3.4]]

---

## 1. LB 定位与边界（放什么 / 不放什么）

**核心定义（IG 3.4 原文）**：*A findings domain that contains laboratory test data such as hematology, clinical chemistry and urinalysis. This domain does not include microbiology or pharmacokinetic data, which are stored in separate domains.*

| ✅ 放 LB | ❌ 不放 LB（应放哪里） |
|---|---|
| 血常规（WBC、RBC、HGB、PLAT 及五分类等） | 细菌/真菌/寄生虫培养、鉴定、病毒载量定量（严格归类） → [[MB_微生物学样本]] |
| 血生化（肝功、肾功、电解质、血脂、血糖、心肌/胰腺酶、蛋白等） | 微生物药物敏感性试验 → [[MS_微生物药敏]] |
| 凝血功能（PT、INR、APTT、TT、FIBRINO、D-Dimer） | 血药浓度、PK 采样结果 → [[PC_药代动力学浓度]]；PK 参数 → [[PP_药代动力学参数]] |
| 尿常规、尿镜检、24 小时尿定量、尿妊娠试验 | 免疫原性检测（ADA、中和抗体、过敏原特异性 IgE） → [[IS_免疫原性样本评估]] |
| 甲状腺功能、常规肿瘤标志物、常规免疫球蛋白/补体 | 病理/组织学显微镜形态学检查 → [[MI_显微镜发现]] |
| 毒理筛查/确认/定量（IG Ex4）、简单靶点结合检测（IG Ex5） | 生命体征（血压、心率、体温、身高体重） → [[VS_生命体征]]；心电图 → [[EG_心电图检查]] |
| 研究者判定的实验室临床意义（v3.4 用 `LBCLSIG`） | 样本采集/分装/冻融/运输生命周期事件 → [[BE_生物样本事件]]；样本表征 → [[BS_生物样本发现]] |
| 中心实验室或本地实验室上报的汇总值（`LBCOLSRT`） | 基因组学变异 → [[GF_基因组学发现]]；细胞表型与谱系 → [[CP_细胞表型发现]] |

> [!tip] 零基础快速理解三个核心概念
> 1. **结果三件套**：`LBORRES`（原值，字符）→ `LBSTRESC`（标准格式/单位，字符）→ `LBSTRESN`（标准数值，Num）。**原值原样保留不丢，标准字符值 `LBSTRESC` 必须派生，纯数值才写入 `LBSTRESN`。**
> 2. **`LBNRIND` ≠ `LBCLSIG`**：`LBNRIND` 是“相对参考范围高/低/正常”（客观区间比对）；`LBCLSIG`（v3.4 晋升标准变量）是“研究者判断有没有临床意义”（主观临床判断）。**严禁把临床意义塞进 `LBNRIND`！**
> 3. **`LBLOBXFL` vs `LBBLFL` vs ADaM `ABLFL`**：`LBLOBXFL`（Exp）= 首次给药 `RFXSTDTC` 前最后一次非缺失观测；`LBBLFL`（Perm）仅为向后兼容保留；**正式统计分析基线一律以 ADaM `ADLB.ABLFL` 为准**。

---

## 2. 数据集级元数据与物理结构（Datasets Spec 直接抄）

### 2.1 `Datasets` 表标准元数据

| 元数据属性 | 标准取值 | 备注 |
|---|---|---|
| Dataset Name | `LB` | 即使按 `LBCAT` 拆文件，`DOMAIN` 仍固定为 `LB` |
| Filename | `lb.xpt` | 或拆分文件（§4.1.7 Rule 6：两字符域最长 4 字符，如 `lbch.xpt`、`lbhe.xpt`、`lbur.xpt`） |
| Dataset Label | `Laboratory Test Results` | ≤40 字符 |
| Class | `FINDINGS` | 发现类（Section 6.3.5 样本型发现域） |
| Structure | `One record per lab test per time point per visit per subject` | 每个受试者每个访视每个时间点每个检验项目一行 |
| Purpose | `Tabulation` | 制表数据集 |
| Repeating | `Yes` | 同一受试者多行 |
| IsReferenceData | `No` | 受试者级数据 |
| Primary Keys | `STUDYID`, `USUBJID`, `LBTESTCD`, `LBSPEC`, `VISITNUM`, `LBTPTREF`, `LBTPTNUM` | 官方主键（Define-XML KeySequence） |
| 配套数据集 | `SUPPLB`（`supplb.xpt`） | 仅放非标补充信息；v3.4 临床意义已直接放 `LBCLSIG` |
| 标准变量总数 | **62 个** | **Req 6 / Exp 14 / Perm 42**；**Char 52 / Num 10**（仅 `LBSEQ`/`LBSTRESN`/`LBSTNRLO`/`LBSTNRHI`/`VISITNUM`/`VISITDY`/`TAETORD`/`LBDY`/`LBENDY`/`LBTPTNUM` 为 Num） |

### 2.2 按 `LBCAT` 拆分大数据集与通用实验域借用变量

- **按 `LBCAT` 拆分规则（§4.1.7，p.23–24）**：LB 记录常达数十万行，项目常按 `LBCAT` 拆成最长 4 字符的文件名，如 **`lbch.xpt`**（生化）、**`lbhe.xpt`**（血常规）、**`lbur.xpt`**（尿常规），**不得使用超过 4 字符的 `lbchem.xpt` 等命名**。拆分后每个文件 `DOMAIN` 仍是 **`LB`**、配套 `SUPPLBCH` 的 `RDOMAIN` 仍为 `LB`、各拆分表的 `Perm` 变量可按需不同，且 **`LBSEQ` 必须在 `USUBJID` 内跨所有拆分文件全局唯一**（Rule 3）。
- **可选借用变量（Section 6.3.5.1 Generic Specimen-Based Lab Findings）**：若方法学需要提交定量上下限，可在 `LBLLOD` 后或相应 Qualifier 区借用通用变量 **`LBLLOQ`**（Lower Limit of Quantitation，Num，单位同 `LBSTRESU`）与 **`LBULOQ`**（Upper Limit of Quantitation，Num，单位同 `LBSTRESU`）。详见 [LB_Variables_IG34.csv](../11_Spec模板库/LB_Variables_IG34.csv)。

---

## 3. 62 个标准变量全量规范表（Variables Spec 直接抄）

### 3.1 功能分组速记导航（6 组共 62 个）

| 分组 | 包含变量 | 数量 |
|---|---|---:|
| ① 标识类（Identifier） | `STUDYID`、`DOMAIN`、`USUBJID`、`LBSEQ`、`LBGRPID`、`LBREFID`、`LBSPID` | 7 |
| ② 主题与检测属性（Topic / Synonym / Test Attr） | `LBTESTCD`、`LBTEST`、`LBTSTCND`★、`LBBDAGNT`★、`LBTSTOPO`★ | 5 |
| ③ 分组类（Grouping） | `LBCAT`、`LBSCAT` | 2 |
| ④ 结果与参考范围类（Result / Ref Range） | `LBORRES`、`LBORRESU`、`LBRESSCL`★、`LBRESTYP`★、`LBCOLSRT`★、`LBORNRLO`、`LBORNRHI`、`LBLLOD`★、`LBSTRESC`、`LBSTRESN`、`LBSTRESU`、`LBSTNRLO`、`LBSTNRHI`、`LBSTNRC` | 14 |
| ⑤ 判定、样本、方法与毒性（Qualifiers） | `LBNRIND`、`LBSTAT`、`LBREASND`、`LBNAM`、`LBLOINC`、`LBSPEC`、`LBSPCCND`、`LBSPCUFL`↺、`LBMETHOD`、`LBANMETH`↺、`LBTMTHSN`★、`LBLOBXFL`、`LBBLFL`、`LBFAST`、`LBDRVFL`、`LBTOX`、`LBTOXGR`、`LBCLSIG`★ | 18 |
| ⑥ 时间与时点类（Timing） | `VISITNUM`、`VISIT`、`VISITDY`、`TAETORD`、`EPOCH`、`LBDTC`、`LBENDTC`、`LBDY`、`LBENDY`、`LBTPT`、`LBTPTNUM`、`LBELTM`、`LBTPTREF`、`LBRFTDTC`、`LBPTFL`★、`LBPDUR`★ | 16 |

> 注：`★` = SDTMIG v3.4 **全新定义新增变量**（11 个）；`↺` = SDTMIG v3.4 **重新纳入规范表的 Perm 变量**（2 个：`LBSPCUFL`、`LBANMETH`）。另有 3 个旧/草案变量已被正式移除（`LBORREF`、`LBSTREFC`、`LBSTREFN`）。

### 3.2 官方物理顺序 62 变量逐字规范表

> 写 Excel Spec 想整列复制粘贴？直接打开：[LB_Variables_IG34.csv](../11_Spec模板库/LB_Variables_IG34.csv)（UTF-8 with BOM）。

| # | Variable Name | 官方 Variable Label | Type | CT / Codelist / Format¹ | Role | Core | 中文释义与 IG 3.4 CDISC Notes 核心细则 |
|---:|---|---|---|---|---|---|---|
| 1 | `STUDYID` | Study Identifier | Char | — | Identifier | **Req** | 研究唯一编号。 |
| 2 | `DOMAIN` | Domain Abbreviation | Char | `LB` | Identifier | **Req** | 固定填 `"LB"`（拆文件也不变）。 |
| 3 | `USUBJID` | Unique Subject Identifier | Char | — | Identifier | **Req** | 全局唯一受试者编号，必须存在于 DM。 |
| 4 | `LBSEQ` | Sequence Number | **Num** | — | Identifier | **Req** | 域内受试者记录唯一序号。 |
| 5 | `LBGRPID` | Group ID | Char | — | Identifier | Perm | 关联同一组相关记录（如 Ex1 均值+原始记录；Ex4 筛查→确认→定量）。 |
| 6 | `LBREFID` | Specimen ID | Char | — | Identifier | Perm | 样本唯一 ID（用于关联 [[RELSPEC_相关样本_v3.4]] / [[BE_生物样本事件]] / [[BS_生物样本发现]]）。 |
| 7 | `LBSPID` | Sponsor-Defined Identifier | Char | — | Identifier | Perm | 申办方自定义号（如 CRF 行号）。 |
| 8 | `LBTESTCD` | Lab Test or Examination Short Name | Char | `(LBTESTCD)` | **Topic** | **Req** | 检验短名（`C65047`），≤8 字符，不可数字开头。**v3.4 更新了 Label**。 |
| 9 | `LBTEST` | Lab Test or Examination Name | Char | `(LBTEST)` | Synonym Qualifier | **Req** | 检验长名（`C67154`），≤40 字符，与 `LBTESTCD` 一一对应。 |
| 10 | `LBTSTCND` ★ | Test Condition | Char | `(TESTCOND)` | Variable Qualifier | Perm | **v3.4 新增**。检测系统施加在样本上的计划条件（`C181175`），如 `1 DAY COLD INCUBATION`、`COLLAGEN INDUCED`。 |
| 11 | `LBBDAGNT` ★ | Binding Agent | Char | — | Variable Qualifier | Perm | **v3.4 新增**。与 `LBTEST` 实体存在结合关系的结合剂名（非方法限定词，见 Example 5）。 |
| 12 | `LBTSTOPO` ★ | Test Operational Objective | Char | `(TSTOPOBJ)` | Variable Qualifier | Perm | **v3.4 新增**。操作层面检测目的（`C181170`），如 `SCREEN`、`CONFIRM`、`QUANTIFY`（见 Example 4）。 |
| 13 | `LBCAT` | Category for Lab Test | Char | `*` | Grouping Qualifier | Exp | 检验大类（如 `HEMATOLOGY`、`CHEMISTRY`、`URINALYSIS`、`COAGULATION`）。 |
| 14 | `LBSCAT` | Subcategory for Lab Test | Char | `*` | Grouping Qualifier | Perm | 检验细分（如 `DIFFERENTIAL`、`LIVER FUNCTION`、`ELECTROLYTES`）。 |
| 15 | `LBORRES` | Result or Finding in Original Units | Char | — | Result Qualifier | Exp | 原始采集结果（字符型，保留 `<`、`>`、`-`、`MODERATE` 等原样）。 |
| 16 | `LBORRESU` | Original Units | Char | `(UNIT)` | Variable Qualifier | Exp | 原单位（`C71620`）。数学等价单位必须选官方 Submission Value（如 `g/L`）。 |
| 17 | `LBRESSCL` ★ | Result Scale | Char | `(RSLSCLRS)` | Record Qualifier | Perm | **v3.4 新增**。原始结果量表（`C177910`）：`QUANTITATIVE`/`ORDINAL`/`NOMINAL`/`NARRATIVE`。⚠️ **Appendix E 误印为 `LBRSLSCL`**。 |
| 18 | `LBRESTYP` ★ | Result Type | Char | `(RESTYPRS)` | Record Qualifier | Perm | **v3.4 新增**。原始结果属性类型（`C179588`），如 `MASS CONCENTRATION`、`NUMBER FRACTION`。 |
| 19 | `LBCOLSRT` ★ | Collected Summary Result Type | Char | `(COLSTYP)` | **Variable Qualifier** | Perm | 采集/供应商上报的汇总类型（`C177908`），如 `MEAN, ARITHMETIC`。与 `LBDRVFL` 区分！*（PDF p.242 原印 `Record Qualifier`，已按 CDISC 官方 Errata 更正为 `Variable Qualifier`。）* |
| 20 | `LBORNRLO` | Reference Range Lower Limit in Orig Unit | Char | — | Variable Qualifier | Exp | 原单位参考范围下限（字符型）；仅连续型结果填。 |
| 21 | `LBORNRHI` | Reference Range Upper Limit in Orig Unit | Char | — | Variable Qualifier | Exp | 原单位参考范围上限（允许 `"<200"` 等符号）；仅连续型结果填。 |
| 22 | `LBLLOD` ★ | Lower Limit of Detection | Char | — | Variable Qualifier | Perm | **v3.4 新增**。最低检出限（按原始接收形式记录，如 `"Detection limit <=0.01 ng/mL"`）。 |
| 23 | `LBSTRESC` | Character Result/Finding in Std Format | Char | `(LBSTRESC)` | Result Qualifier | Exp | 标准格式/单位的字符结果（**Exp 必填**）。带 `<`/`>` 时保留于本列。 |
| 24 | `LBSTRESN` | Numeric Result/Finding in Standard Units | **Num** | — | Result Qualifier | Exp | 标准单位数值结果；**仅纯数值填入**，定性及 `<`/`>` 结果必须留空。 |
| 25 | `LBSTRESU` | Standard Units | Char | `(UNIT)` | Variable Qualifier | Exp | 标准单位（`C71620`），同一检验项目全库统一。 |
| 26 | `LBSTNRLO` | Reference Range Lower Limit-Std Units | **Num** | — | Variable Qualifier | Exp | 标准单位参考范围下限（纯数值）；仅连续型结果填。 |
| 27 | `LBSTNRHI` | Reference Range Upper Limit-Std Units | **Num** | — | Variable Qualifier | Exp | 标准单位参考范围上限（纯数值，无 `<`）；仅连续型结果填。 |
| 28 | `LBSTNRC` | Reference Range for Char Rslt-Std Units | Char | — | Variable Qualifier | Perm | 定性/有序结果的正常范围（如 `"NEGATIVE to TRACE"`）；用它时四数值参考范围列须为空。 |
| 29 | `LBNRIND` | Reference Range Indicator | Char | `(NRIND)` | Variable Qualifier | Exp | 相对参考范围位置（`C78736`）。须在 Define 说明比对原范围还是标准范围。**非临床意义**！ |
| 30 | `LBSTAT` | Completion Status | Char | `(ND)` | Record Qualifier | Perm | 仅未完成时填 `"NOT DONE"`；有 `LBORRES` 时必须为空。 |
| 31 | `LBREASND` | Reason Test Not Done | Char | — | Record Qualifier | Perm | 与 `LBSTAT="NOT DONE"` 配套记录未检测原因。 |
| 32 | `LBNAM` | Vendor Name | Char | — | Record Qualifier | Perm | 执行检测的实验室或供应商名称。 |
| 33 | `LBLOINC` | LOINC Code | Char | `LOINC` | **Record Qualifier** | Perm | LOINC 编码；外部词典名与版本在 Define-XML 声明。*（PDF p.243 原印 `Synonym Qualifier`，已按 CDISC 官方 Errata 更正为 `Record Qualifier`。）* |
| 34 | `LBSPEC` | Specimen Type | Char | `(SPECTYPE)` | Record Qualifier | Perm | 样本类型（`C78734`），如 `SERUM`、`PLASMA`、`BLOOD`、`URINE`。**主键之一**。 |
| 35 | `LBSPCCND` | Specimen Condition | Char | `(SPECCOND)` | Record Qualifier | Perm | 样本状态（`C78733`），如 `HEMOLYZED`、`ICTERIC`、`LIPEMIC`。 |
| 36 | `LBSPCUFL` ↺ | Specimen Usability for the Test | Char | `(NY)` | Record Qualifier | Perm | **v3.4 重新纳入**。⚠️ **原文硬约束**：**样本不可用填 `"N"`，样本可用必须为空（null）**！严禁填 `"Y"`。 |
| 37 | `LBMETHOD` | Method of Test or Examination | Char | `(METHOD)` | Record Qualifier | Perm | 检测实验方法（`C85492`），如 `ELECTROPHORESIS`、`DIPSTICK MEASUREMENT METHOD`、`AUTOMATED COUNT`。 |
| 38 | `LBANMETH` ↺ | Analysis Method | Char | `(LBANMET)` | Record Qualifier | Perm | **v3.4 重新纳入**。用于复杂/汇总结果的**二次处理/计算公式**（`C160922`），如计算 eGFR 的 `CKD-EPI CREATININE FORMULA`/`MDRD 4 VARIABLE FORMULA`。 |
| 39 | `LBTMTHSN` ★ | Test Method Sensitivity | Char | `(TSTMTHSN)` | Record Qualifier | Perm | **v3.4 新增**。检测方法灵敏度分级（`C179589`），如 hs-CRP 的 `HIGH SENSITIVITY`。 |
| 40 | `LBLOBXFL` | Last Observation Before Exposure Flag | Char | `(NY)` | Record Qualifier | Exp | `RFXSTDTC` 前最后一条非缺失观测标志，仅 `"Y"` 或空。 |
| 41 | `LBBLFL` | Baseline Flag | Char | `(NY)` | Record Qualifier | Perm | 基线标志（仅 `"Y"` 或空）；仅为向后兼容保留，正式基线在 ADaM。 |
| 42 | `LBFAST` | Fasting Status | Char | `(NY)` | Record Qualifier | Perm | 空腹状态（示例 `"Y"`、`"N"`）。 |
| 43 | `LBDRVFL` | Derived Flag | Char | `(NY)` | Record Qualifier | Perm | 派生标志（仅 `"Y"` 或空）。**实验室算的值算 Collected，留空！** 仅申办方派生记录填 `"Y"`。 |
| 44 | `LBTOX` | Toxicity | Char | `*` | Variable Qualifier | Perm | 毒性描述（外部量表如 NCI CTCAE，须在 Define 声明版本）。 |
| 45 | `LBTOXGR` | Standard Toxicity Grade | Char | `*` | Record Qualifier | Perm | 毒性分级（数值量表只写数字如 `"2"`，不写 `"Grade 2"`）。 |
| 46 | `LBCLSIG` ★ | Clinically Significant, Collected | Char | `(NY)` | Record Qualifier | Perm | **v3.4 晋升标准变量**。研究者判断临床意义（`"Y"`/`"N"`/空），替代 v3.3 时代的 `SUPPLB.LBCLSIG`。 |
| 47 | `VISITNUM` | Visit Number | **Num** | — | Timing | Exp | 临床访视数值编号，**主键之一**。 |
| 48 | `VISIT` | Visit Name | Char | — | Timing | Perm | 访视名称。 |
| 49 | `VISITDY` | Planned Study Day of Visit | **Num** | — | Timing | Perm | 计划研究日（相对 `DM.RFSTDTC`）。 |
| 50 | `TAETORD` | Planned Order of Element within Arm | **Num** | — | Timing | Perm | 对应元素在臂内的计划顺序号。 |
| 51 | `EPOCH` | Epoch | Char | `(EPOCH)` | Timing | Perm | 所属研究时期（`C99079`）。 |
| 52 | `LBDTC` | Date/Time of Specimen Collection | Char | `ISO 8601 datetime or interval` | Timing | Exp | 样本采集开始/时点日期时间。 |
| 53 | `LBENDTC` | End Date/Time of Specimen Collection | Char | `ISO 8601 datetime or interval` | Timing | Perm | 样本采集结束时间（如 24 小时尿）。 |
| 54 | `LBDY` | Study Day of Specimen Collection | **Num** | — | Timing | Perm | 采集研究日（相对 `RFSTDTC`，无第 0 天）。 |
| 55 | `LBENDY` | Study Day of End of Observation | **Num** | — | Timing | Perm | 采集结束研究日（无第 0 天）。 |
| 56 | `LBTPT` | Planned Time Point Name | Char | — | Timing | Perm | 计划时间点名（如 `"Pre-dose"`、`"0-8 hours after dosing"`）。 |
| 57 | `LBTPTNUM` | Planned Time Point Number | **Num** | — | Timing | Perm | `LBTPT` 的数值排序号，**主键之一**。 |
| 58 | `LBELTM` | Planned Elapsed Time from Time Point Ref | Char | `ISO 8601 duration` | Timing | Perm | 相对 `LBTPTREF` 的计划经过时间（如 `"-PT15M"`、`"PT8H"`）。 |
| 59 | `LBTPTREF` | Time Point Reference | Char | — | Timing | Perm | 固定参考点名（如 `"Dosing"`），**主键之一**。 |
| 60 | `LBRFTDTC` | Date/Time of Reference Time Point | Char | `ISO 8601 datetime or interval` | Timing | Perm | 参考点实际日期时间。 |
| 61 | `LBPTFL` ★ | Point in Time Flag | Char | `(NY)` | Timing | Perm | **v3.4 新增**。单时点采集标志（`"Y"` 或空），辅助匹配 LOINC `Time Aspect="Pt"`。**若为 `"Y"` 则 `LBPDUR` 必空！** |
| 62 | `LBPDUR` ★ | Planned Duration | Char | `ISO 8601 duration` | Timing | Perm | **v3.4 新增**。计划采集持续时长（如 24 小时尿填 `"PT24H"`）。与 `LBPTFL="Y"` 互斥。 |

---

## 4. 受控术语与核心代码表摘要（详见配套库）

> 按样本重列后共 **131 行**（115 个 LB 检项、10 个跨域参考项及 6 行重复展示）。CSV 另含 23 条 SPECTYPE、32 条 UNIT，详见：**[[CT_LB_实验室检项与单位]]**（或打开 [LB_CodeLists_IG34.csv](../11_Spec模板库/LB_CodeLists_IG34.csv) 直接复制）。

**写 LB CodeLists 最关键的 5 个易错点**：
1. **`LBTESTCD` / `LBTEST` 严格配对**：如 `ALT` 配 `Alanine Aminotransferase`（严禁自造 `SGPT`）；绝对值 `NEUT`（`10^9/L`）vs 百分比 `NEUTLE`（`%`）。
2. **`UNIT` 区分大小写与同义首选词**：`g/L` ≠ `mg/mL`（Assumption 7）、`10^9/L` ≠ `10*9/L`、`umol/L` 用 ASCII 小写 `u`。
3. **`LBRESSCL`/`LBRESTYP` 用完整 NCI 值**：不要照抄 IG Example 3 中的简写 `Ord`/`PrThr`，应写 `ORDINAL`/`PRESENCE OR THRESHOLD`。
4. **`LBSPCUFL` 只能填 `"N"` 或空**：不要照搬直觉填 `"Y"` 表示样本可用！
5. **`LBNRIND` 只取 `NORMAL`/`HIGH`/`LOW`/`ABNORMAL`**：不用于临床意义（临床意义放 `LBCLSIG`）。

---

## 5. IG 3.4 官方 8 条 Assumptions 全量精讲（PDF p.245–246）

| 编号 | 主题 | 官方核心规则与落地要求 |
|---|---|---|
| **1** | 数据来源 | 本域捕获 CRF 收集的本地实验室数据，或中心实验室/外部供应商传输的检验数据。 |
| **2** | 非连续结果参考范围 | 对于非连续数值型检验（如试纸法尿蛋白、尿色），`LBSTNRC` 可填有序范围（如 `"NEGATIVE to TRACE"`）或正常分类集合（如 `"YELLOW", "AMBER"`）；此时 **`LBORNRLO`、`LBORNRHI`、`LBSTNRLO`、`LBSTNRHI` 必须全为空**。 |
| **3** | 参考范围指示、毒性与临床意义 | `LBNRIND` 表示相对参考范围位置（如 `"HIGH"`、`"LOW"`）；若有毒性分级填 `LBTOX`/`LBTOXGR`；临床意义遵循 Section 4.5.5 填入标准变量 **`LBCLSIG`**（不再默认放 `SUPPLB`）。 |
| **4** | 跨时段样本采集 | 如 24 小时尿液采集：开始时间填 **`LBDTC`**，结束时间填 **`LBENDTC`**（见 Section 4.4.8）；计划持续时长在 v3.4 可同步填 **`LBPDUR = "PT24H"`**（且 `LBPTFL` 留空）。 |
| **5** | 一般不使用的通用限定词 | 可按需借用任意 Identifier/Timing/Findings Qualifier（如 `--LLOQ`/`--ULOQ`），但 **`--BODSYS`、`--SEV` 一般不在 LB 中使用**。 |
| **6** | 中心实验室计算值 ≠ Derived | **中心实验室按其自身流程计算出的结果视为 Collected，而不是 Derived！** 仅申办方或其代理（如 CRO）在生成提交数据时额外派生的记录才标 `LBDRVFL = "Y"`。 |
| **7** | `UNIT` 代码表同义词铁律 | `LBORRESU`（及 `LBSTRESU`）须取自 `UNIT`（`C71620`）的 Submission Value。若原单位不在表内，先核查是否存在数学等价的官方单位（原文举例：**`g/L` 与 `mg/mL` 数学等价，但 CT 仅收 `g/L`**）；仍无时才作为可扩展值写入 Define-XML 并提交新术语申请。 |
| **8** | `LBLOINC` 与 v3.4 新变量映射 | 可使用 CDISC 官方 **LOINC to LB Mapping Codetable** 协助映射 `LBLOINC`。除 `LBTEST`/`LBSPEC`/`LBMETHOD`/`LBORRESU` 外，关联 LOINC 维度还可拆入 `LBTPT`/`LBANMETH`/`LBPOS`/`LBLOC`/`LBFAST`/`LBTSTCND`/`LBBDAGNT`/`LBTSTOPO`/`LBRESSCL`/`LBRESTYP`/`LBCOLSRT`/`LBLLOD`/`LBPTFL`/`LBPDUR`——**仅在需要语义区分不同 `LBLOINC` 记录时才必填**。 |

> [!warning] IG 3.4 原文 3 处勘误避坑（写 Spec 别被误导！）
> 1. **Appendix E（p.457）**：把新变量 **`LBRESSCL`** 误印为 `LBRSLSCL`；以规范表（p.242）及 SDTM v2.0 为准，正确名称是 **`LBRESSCL`**！
> 2. **Example 3（p.247）**：表头把 `LBSTNRHI` 误印为 `LBSTRNHI`，且 `LBRESSCL`/`LBRESTYP` 写了 LOINC 简写 `Ord`/`PrThr`（正式数据请用 `ORDINAL`/`PRESENCE OR THRESHOLD`）。
> 3. **Example 1 Row 14（p.247）**：尿 `PH` 示范中 `LBSTRESC = "7.5"`、`LBSTNRLO = 5.00`、`LBSTNRHI = 9.00`，但原文示范漏填 `LBSTRESN = 7.5`——实际生产项目中若 `LBSTRESC` 为纯数值，应同步填入 `LBSTRESN = 7.5` 以避免 P21 核查提示！

---

## 6. 核心专题深度剖析（4 大实战难点）

### 6.1 结果三件套与带 `<`/`>` 不等号转换（Section 4.5.1.1）

| 场景 | `LBORRES` | `LBORRESU` | `LBSTRESC` | `LBSTRESN` | `LBSTRESU` | `LBLLOD` | 关键规则 |
|---|---|---|---|---|---|---|---|
| 单位换算（数值） | `30` | `g/L` | `3.0` | `3.0` | `g/dL` | | 原值保留，标准值按比例换算 |
| 带 `<` 号且需换算单位 | `<18` | `mg/dL` | `<1.0` | *(空)* | `mmol/L` | `18 mg/dL` | **保留 `<` 符号，数字按换算系数转换，但 `LBSTRESN` 必须为空！**（插补只在 ADaM 中做） |
| 低于检出限 / 未检出 | `<0.1` | `mg/L` | `<0.1` | *(空)* | `mg/L` | `0.1 mg/L` | `LBSTRESN` 必须为空；不可硬填 `0` 或 `0.05`！ |
| 超过上限 `>` | `>10000` | `10^6/L` | `>10000` | *(空)* | `10^6/L` | | 同上，保留 `>` 符号，`LBSTRESN` 为空 |
| 定性 / 半定量 | `-` / `NEG` | | `NEGATIVE` | *(空)* | | | 标准化同义词；参考范围写 `LBSTNRC` |
| 原参考上限带 `<`（胆固醇） | `229` | `mg/dL` | `229` | `229` | `mg/dL` | | `LBORNRHI = "<200"`，但 `LBSTNRHI = 199`（Num，须在 Define 说明规则） |

### 6.2 供应商汇总值 `LBCOLSRT` vs 申办方派生 `LBDRVFL`（IG Example 1 Rows 4–5）

```text
这是一条均值 / 最大值 / 汇总记录吗？
├─ 是外部中心实验室 / 供应商计算并直接上报给我们的？
│   └─ LBCOLSRT = "MEAN, ARITHMETIC"  ｜  LBDRVFL = (空)  ｜  LBORRES = (按收到值填或空)
└─ 是申办方 / CRO 在生成 SDTM 时用单条记录自行计算的？
    └─ LBDRVFL  = "Y"                 ｜  LBCOLSRT = (空) ｜  LBORRES = (空), 值放 LBSTRESC/LBSTRESN
```

### 6.3 整组未做检查 `LBALL`（Section 4.5.1.2）

当 CRF 明确采集了“整组实验室检查是否完成 = 否”（如整个尿常规没做），且不想逐项生成 15 行空记录时，IG 3.4 允许生成 **1 行汇总未做记录**：
- `LBTESTCD = "LBALL"`
- `LBTEST = "Laboratory Test Results"`（⚠️ 注意原文精确写法，不是 `"Laboratory"`！）
- `LBCAT = "URINALYSIS"`
- `LBORRES = ""`、`LBSTRESC = ""`、`LBSTRESN = .`
- `LBSTAT = "NOT DONE"`
- `LBREASND = "Subject could not void"`（如已采集原因）

### 6.4 `LBPTFL` vs `LBPDUR` vs `LBENDTC`（单时点与跨时段尿采集）

| 采集类型 | `LBPTFL` | `LBPDUR` | `LBDTC` | `LBENDTC` | 说明 |
|---|---|---|---|---|---|
| 常规单次采血 / 瞬时尿 | **`Y`** | *(空)* | 采血时间 | *(空)* | 匹配 LOINC `Time Aspect = Pt` |
| 24 小时尿蛋白（Ex1 Row 9） | *(空)* | **`PT24H`** | 开始收集时间 | 结束收集时间 | `LBPTFL="Y"` 与 `LBPDUR` **互斥** |
| 派生均值/最大值（Ex1 Rows 4–5） | *(空)* | *(空)* | 取第一次采集日 | *(空)* | 不代表单时点，也不填 `LBLOINC` |

---

## 7. IG 3.4 官方 5 个 Examples 全量精编（PDF p.246–248）

> 为便于阅读省略不变列（`STUDYID="ABC"`、`DOMAIN="LB"`、`USUBJID="ABC-001-001"`）。

### Example 1：综合示范（v3.4 全部核心新变量亮相）〔p.246–247，节选关键行〕

| SEQ | GRP | TESTCD | TEST | LBTSTCND | LBCAT / SCAT | ORRES (U) | RESSCL / RESTYP | COLSRT | LLOD | STRESC / N (U) | NRLO–HI / NRC | NRIND | STAT / REASND | SPEC / METHOD | TMTHSN | DRV | CLSIG | DTC / PTFL / PDUR |
|---:|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| 1 | | `ALB` | Albumin | | `CHEMISTRY` | `30 g/L` | `QUANTITATIVE` / `MASS CONCENTRATION` | | | `3.0` / `3.0 g/dL` | `3.5`–`5` | `LOW` | | `SERUM` / `ELECTROPHORESIS` | | | `N` | `1999-06-19` / `Y` / |
| 2 | `A` | `ALP` | Alkaline Phosphatase | | `CHEMISTRY` | `398 IU/L` | `QUANTITATIVE` / `CATALYTIC CONCENTRATION` | | | `398` / `398 IU/L` | `40`–`160` | | | `SERUM` | | | | `1999-06-19` / `Y` / |
| 3 | `A` | `ALP` | Alkaline Phosphatase | | `CHEMISTRY` | `350 IU/L` | `QUANTITATIVE` / `CATALYTIC CONCENTRATION` | | | `350` / `350 IU/L` | `40`–`160` | | | `SERUM` | | | | `1999-06-20` / `Y` / |
| 4 | `A` | `ALP` | Alkaline Phosphatase | | `CHEMISTRY` | *(供应商均值)* | `QUANTITATIVE` / `CATALYTIC CONCENTRATION` | `MEAN, ARITHMETIC` | | `374` / `374 IU/L` | `40`–`160` | | | `SERUM` | | *(空)* | | `1999-06-19` / / |
| 5 | `A` | `ALP` | Alkaline Phosphatase | | `CHEMISTRY` | *(申办方最大)* | `QUANTITATIVE` / `CATALYTIC CONCENTRATION` | *(空)* | | `398` / `398 IU/L` | `40`–`160` | | | `SERUM` | | **`Y`** | | `1999-06-19` / / |
| 6 | | `CRP` | C Reactive Protein | | `CHEMISTRY` | `2.5 mg/L` | `QUANTITATIVE` / `MASS CONCENTRATION` | | | `2.5` / `2.5 mg/L` | `0.5`–`10` | | | `SERUM` | **`HIGH SENSITIVITY`** | | | `1999-06-19` / `Y` / |
| 7 | | `CRYOGLBN` | Cryoglobulin | **`1D COLD INCUBATION`（原例，提交核对 `1 DAY COLD INCUBATION`）** | `CHEMISTRY` | `ABSENT` | `ORDINAL` / `PRESENCE OR THRESHOLD` | | | `ABSENT` / | | | | `SERUM` / `OBSERVATION` | | | | `1999-06-19` / `Y` / |
| 8 | | `PSA` | Prostate Specific Antigen | | `CHEMISTRY` | `3.3 ug/L` | `QUANTITATIVE` / `MASS CONCENTRATION` | | **`Detection limit <=0.01 ng/mL`** | `3.3` / `3.3 ug/L` | `0`–`2.5` | | | `SERUM` | | | | `1999-06-19` / `Y` / |
| 9 | | `PROT` | Protein | | `CHEMISTRY` | `200 g/L` | `QUANTITATIVE` / `MASS CONCENTRATION` | | | `200` / `200 g/L` | | | | `URINE` | | | | `1999-06-19` / *(空)* / **`PT24H`** |
| 10 | | `PLATAGGR` | Platelet Aggregation | **`COLLAGEN INDUCED`** | `COAGULATION` | `NORMAL` | `ORDINAL` / `PRESENCE OR THRESHOLD` | | | `NORMAL` / | | | | `PLATELET RICH PLASMA` | | | | `1999-06-19` / `Y` / |
| 12 | | `LYMLE` | Lymphocytes/Leukocytes | | `HEMATOLOGY` / `DIFFERENTIAL` | `6.7 %` | `QUANTITATIVE` / `NUMBER FRACTION` | | | `6.7` / `6.7 %` | `25`–`40` | `LOW` | | `BLOOD` / `AUTOMATED COUNT` | | | `N` | `1999-06-19` / `Y` / |
| 15 | | `ALB` | Albumin | | `CHEMISTRY` | | `QUANTITATIVE` / `MASS CONCENTRATION` | | | | | | **`NOT DONE`** / `INSUFFICIENT SAMPLE` | `SERUM` / `ELECTROPHORESIS` | | | | `1999-07-21` / `Y` / |
| 16 | | `CHOL` | Cholesterol | | `CHEMISTRY` | `229 mg/dL` | `QUANTITATIVE` / `MASS CONCENTRATION` | | | `229` / `229 mg/dL` | `0`–`199` *(原 `<200`)* | | | `SERUM` | | | | `1999-07-21` / `Y` / |
| 18 | | `PROT` | Protein | | `URINALYSIS` | `MODERATE` | `ORDINAL` / `PRESENCE OR THRESHOLD` | | | `MODERATE` / | **`NEGATIVE to TRACE`** | `ABNORMAL` | | `URINE` / `TEST STRIP` | | | `N` | `1999-07-21` / `Y` / |

### Example 2：给药前后定时尿液采集（Timing 五件套）〔p.247〕

| LBSEQ | LBTESTCD | LBORRES | LBSTRESN | LBDTC | LBENDTC | LBTPT | LBTPTNUM | LBELTM | LBTPTREF | LBRFTDTC |
|---:|---|---|---|---|---|---|---:|---|---|---|
| 1 | `GLUC` | `7 mg/dL` | `0.39 mmol/L` | `1999-06-19T04:00` | `1999-06-19T07:45` | `Pre-dose` | 1 | **`-PT15M`** | `Dosing` | `1999-06-19T08:00` |
| 2 | `GLUC` | `11 mg/dL` | `0.61 mmol/L` | `1999-06-19T08:00` | `1999-06-19T16:00` | `0-8 hours after dosing` | 2 | **`PT8H`** | `Dosing` | `1999-06-19T08:00` |
| 3 | `GLUC` | `9 mg/dL` | `0.5 mmol/L` | `1999-06-19T16:00` | `1999-06-20T00:00` | `8-16 hours after dosing` | 3 | **`PT16H`** | `Dosing` | `1999-06-19T08:00` |

### Example 3：妊娠试验阴性标准化与男性未做记录〔p.247〕

- **女性 `ABC-001-001`**：`LBTESTCD="HCG"`, `LBTEST="Choriogonadotropin Beta"`, `LBORRES="-"`, **`LBSTRESC="NEGATIVE"`**, `LBSPEC="URINE"`, `LBLOBXFL="Y"`。
- **男性 `ABC-001-002`**：`LBTESTCD="HCG"`, `LBORRES=""`, `LBSTRESC=""`, **`LBSTAT="NOT DONE"`**, **`LBREASND="NOT APPLICABLE (SUBJECT MALE)"`**。

### Example 4：毒理“筛查 → 确认 → 定量”三步链（`LBTSTOPO`，p.248）

| LBGRPID | LBSEQ | LBTESTCD | **`LBTSTOPO`** | LBCAT | LBORRES / U | LBSTRESC / N / U | LBLOINC | LBMETHOD |
|---:|---:|---|---|---|---|---|---|---|
| `1` | 1 | `CANNAB` | **`SCREEN`** | `DRUG TOXICITY` | `POSITIVE` | `POSITIVE` | `19287-2` | `KINETIC MICROPARTICLE IMMUNOASSAY` |
| `1` | 2 | `CANNAB` | **`CONFIRM`** | `DRUG TOXICITY` | `POSITIVE` | `POSITIVE` | `19289-8` | `MASS SPECTROMETRY` |
| `1` | 3 | `CANNAB` | **`QUANTIFY`** | `DRUG TOXICITY` | `271 ug/L` | `271` / `271 ug/L` | `42860-7` | `GC/MS` |

### Example 5：结合剂 `LBBDAGNT` 靶点结合检测（p.248）

| LBSEQ | LBTESTCD | LBTEST | **`LBBDAGNT`** | LBCAT | LBORRES / U | LBSPEC / LBMETHOD |
|---:|---|---|---|---|---|---|
| 1 | `HGFR` | Hepatocyte Growth Factor Receptor | **`ABC-8675309`** | `TARGET ENGAGEMENT` | `35 ng/mL` | `SERUM` / `ELISA` |
| 2 | `HGFRFR` | Hepatocyte Growth Factor Receptor, Free | **`ABC-8675309`** | `TARGET ENGAGEMENT` | `10 ng/mL` | `SERUM` / `ELISA` |
| 3 | `EGFR` | Epidermal Growth Factor Receptor | **`ABC-8675309`** | `TARGET ENGAGEMENT` | `100 ng/mL` | `SERUM` / `ELISA` |
| 4 | `EGFRFR` | Epidermal Growth Factor Receptor, Free | **`ABC-8675309`** | `TARGET ENGAGEMENT` | `20 ng/mL` | `SERUM` / `ELISA` |

> 说明：此处“Free”不是天然游离受体，而是**未结合药物 `ABC-8675309` 的游离受体**，必须靠 `LBBDAGNT` 澄清检测实体。

---

## 8. Spec 撰写、VLM 与 SAS 编程实战手册

### 8.1 Define-XML 的 VLM（Value-Level Metadata）编写要点

LB 的 `LBORRES`、`LBSTRESC`、`LBSTRESN`、`LBSTRESU`、`LBRESSCL` 等高度依赖具体检验项目，**必须在 Define-XML `ValueLevel` 表中按 `LBTESTCD`（必要时加 `LBCAT`+`LBSPEC`，如血 `PROT` vs 尿 `PROT`、血 `GLUC` vs 尿 `GLUC`）定义**：
- `WhereClause` 示例：`LBCAT = 'CHEMISTRY' AND LBTESTCD = 'ALB' AND LBSPEC = 'SERUM'` → DataType=`float`、SignificantDigits=`1`、Unit=`g/L`；
- `WhereClause` 示例：`LBCAT = 'URINALYSIS' AND LBTESTCD = 'PROT' AND LBSPEC = 'URINE'` → DataType=`text`、绑定定性 `CodeList`；
- `LBNRIND` 的 `Comments` **必须明确写明**参照的是 `LBORNRLO/HI` 还是 `LBSTNRLO/HI`；
- `LBTOX`/`LBTOXGR` 须配置外部词典（如 `NCI CTCAE v5.0`）。

### 8.2 SAS 核心派生模板（单位换算 + 不等号保护 + `LBNRIND` + `LBLOBXFL`）

> 运行前先编译 [[06_日期时间与ISO8601]] §13.2 的 `%ig_time` 和 `%ig_pre`。核对时间精度、时区与同刻记录的顺序后再汇总。

> **实跑核查**　先编译 [[06_日期时间与ISO8601]] §13.2 的 `%calc_sdtm_dy`、`%ig_time` 和 `%ig_pre`。DM 应有 RFSTDTC 与 RFXSTDTC。

```sas
/* 1. SI 单位标准化换算 + 不等号（< / >）安全保留（遵循 IG 3.4 Section 4.5.1.1） */
data lb_std;
    length lbstresc $200 lbstresu $40 lbnrind $20 _op $4 _numtxt $40;
    set lb_raw; /* 预先按稳定来源顺序排列。std_unit、factor 为映射表给出的目标单位、乘数。 */
    _raw_seq=_n_;
    /* 拆解可能存在的比较符（如 "<0.1"、">=1000"） */
    _op = '';
    if prxmatch('/^(<=|>=|<|>)\s*/', strip(lborres)) then do;
        _op     = strip(prxchange('s/^(<=|>=|<|>)\s*.*$/$1/', 1, strip(lborres)));
        _numtxt = strip(prxchange('s/^(<=|>=|<|>)\s*//', 1, strip(lborres)));
    end;
    else _numtxt = strip(lborres);

    /* 若为有效纯数值文本：同单位显式取 1，缺映射系数须告警待核，严禁掉入定性分支！ */
    call missing(_eff_factor,lbstnrlo,lbstnrhi,lbstresc,lbstresn,lbstresu,lbnrind);
    _orig_n = input(_numtxt, ?? best32.);
    if not missing(_orig_n) then do;
        if strip(lborresu)=strip(std_unit) and (missing(factor) or factor=1) then
            _eff_factor=1; /* 两单位均空时仅适用于已确认的无量纲检项 */
        else if cmiss(lborresu,std_unit)=0 and strip(lborresu) ne strip(std_unit)
                and factor>0 then _eff_factor=factor;
        else put 'ERROR: [LB_CONV] 单位或系数待核，不生成标准值和标准范围。'
            usubjid= lbtestcd= lborresu= std_unit= factor=;
        if not missing(_eff_factor) then do;
            _std_n = _orig_n * _eff_factor;
            lbstresu = std_unit;
            if missing(_op) then do;
                lbstresn = _std_n;
                lbstresc = strip(putn(_std_n, 'best32.'));
            end;
            else do;
                lbstresn = .;
                lbstresc = cats(_op, strip(putn(_std_n, 'best32.')));
            end;
        end;
    end;
    else do;
        /* 定性结果标准化（如 - / NEG / NONE → NEGATIVE） */
        lbstresn = .;
        lbstresu = '';
        select (upcase(strip(lborres)));
            when ('-', 'NEG', 'NONE', 'NEGATIVE') lbstresc = 'NEGATIVE';
            when ('+', 'POS', 'POSITIVE')         lbstresc = 'POSITIVE';
            otherwise lbstresc = upcase(strip(lborres));
        end;
    end;

    /* 参考范围换算（仅连续型结果） */
    if not missing(_eff_factor) then do;
        _lo=input(lbornrlo,?? best32.);
        _hi=input(lbornrhi,?? best32.);
        if not missing(_lo) then lbstnrlo=_lo*_eff_factor;
        if not missing(_hi) then lbstnrhi=_hi*_eff_factor;
    end;
    drop _lo _hi _eff_factor _numtxt _orig_n _std_n _op;

    /* 2. LBNRIND 判定（以标准范围为例；Define Comments 须说明口径） */
    if not missing(lbstresn) then do;
        if not missing(lbstnrlo) and lbstresn < lbstnrlo then lbnrind = 'LOW';
        else if not missing(lbstnrhi) and lbstresn > lbstnrhi then lbnrind = 'HIGH';
        else if not missing(lbstnrlo) or not missing(lbstnrhi) then lbnrind = 'NORMAL';
    end;

    /* 3. 样本可用性与 Flag 硬约束兜底 */
    if lbspcufl = 'Y' then call missing(lbspcufl); /* IG3.4：可用必为空 */
    if lbptfl = 'Y' then call missing(lbpdur);     /* IG3.4：与 LBPDUR 互斥 */
run;

/* 4. 派生 LBLOBXFL（RFXSTDTC 之前最后一个非缺失观测） */
proc sql;
    create table lb_pre as
    select a.*, b.rfstdtc, b.rfxstdtc
    from lb_std a
    left join dm b on a.studyid=b.studyid and a.usubjid = b.usubjid;
quit;

data lb_flag;
    length lblobxfl $1;
    set lb_pre;
    %calc_sdtm_dy(dtc=lbdtc,outdy=lbdy)
    drop rfstdtc;
    call missing(lblobxfl);
    %ig_pre(lbdtc,lbstresc,_is_pre)
run;
proc sort data=lb_flag;
    by studyid usubjid lbtestcd lbspec _is_pre _obs_dt _raw_seq;
run;
data lb_final;
    set lb_flag;
    by studyid usubjid lbtestcd lbspec _is_pre;
    if _is_pre=1 and last._is_pre then lblobxfl='Y';
    drop _is_pre _obs_dt _raw_seq;
run;
```

---

## 9. 与其他域的跨表一致性勾稽矩阵

| 关联域 | 关键勾稽规则（QC 必查） |
|---|---|
| [[DM_人口学]] | `LB.USUBJID ⊆ DM.USUBJID`；`LBDY`/`LBENDY` 相对 `DM.RFSTDTC`（无 0）；`LBLOBXFL` 相对 `DM.RFXSTDTC`；男性 `HCG` 如建记录应为 `NOT DONE`。 |
| [[EX_暴露]] | 给药前后时间窗与 `LBTPTREF`/`LBRFTDTC` 核对；`LBLOBXFL` 不得晚于首次暴露 `EXSTDTC`。 |
| [[AE_不良事件]] | 严重实验室异常若记入 AE（如“ALT 升高”），可用 [[RELREC_记录关系]] 关联；AE 的 `AESEV` 不塞入 LB。 |
| [[BE_生物样本事件]] / [[BS_生物样本发现]] | 同一份样本通过 `LBREFID` 与 `BEREFID`/`BSREFID` 经 [[RELSPEC_相关样本_v3.4]] 关联。 |
| [[MB_微生物学样本]] / [[MS_微生物药敏]] | 确认微生物培养、药敏及病毒核酸定量无跨两域重复/错放。 |
| [[PC_药代动力学浓度]] / [[IS_免疫原性样本评估]] | PK 血药浓度归 PC；抗药抗体/过敏原特异性 IgE 归 IS。 |
| [[SUPP_补充限定]] | v3.4 下临床意义已放 `LB.LBCLSIG`，核查 `SUPPLB` 无重复 `QNAM = LBCLSIG`。 |
| ADaM `ADLB` | `LBSTRESN` 为 `ADLB.AVAL` 主来源；`<LLOD` 等缺失数值的插补逻辑（如 `1/2 LLOD`）仅在 `ADLB` 执行。 |

---

## 10. 常见错误清单 + Pinnacle 21 核查对照与 cSDRG 模板

**同一检测的两套单位**　按 [FDA 数据技术一致性指南的 LB 与 LC 小节](https://www.fda.gov/media/153632/download#page=26)核对接收方是否需要常规单位域 LC。FDA 2508.1 可在有 LB 但没有 LC 时提示 SD1485。LC 属自定义域，沿用 LB 的结构、检测与采样键，域前缀改为 LC，保留原始结果和单位。结果、数值上下限和单位都要同步转换，在 Define 中写明转换和舍入规则。

本模拟例的血清葡萄糖从 `5 mmol/L` 转为 `90.1 mg/dL`。常规单位数值和字符结果分别为 `90.1` 和 `"90.1"`。若 LCSTRESC 沿用原结果的 3 字节长度，可能被截为 `90.`。在 SAS 的 SET 之前按转换后的全体值声明长度，并检查数值与字符结果一致。比较符结果须另走字符逻辑。



### 10.1 高频错误快速自查表

| 类别 | 典型错误 | 正确做法 |
|---|---|---|
| **CT** | 自造 `SGPT`/`SGOT`/`CPK`/`TBIL`/`PLT` | 映射到 `ALT`/`AST`/`CK`/`BILI`/`PLAT`（见 [[CT_LB_实验室检项与单位]]） |
| **结果** | 把 `<0.1`、`NEGATIVE`、`MODERATE` 填入 `LBSTRESN` | 保留于 `LBSTRESC`，**`LBSTRESN` 必须留空** |
| **单位** | 换算后只改 `LBSTRESU` 忘了改数值；或写 `10*9/L`、`g/l` | 值与单位同步转换；严格用 `C71620` 区分大小写值 |
| **参考范围** | `LBSTNRHI` 填入 `"<200"`；定性尿蛋白误填数值上下限 | `LBSTNRHI` 为纯 Num；定性结果改用 `LBSTNRC` 且四数值范围列留空 |
| **临床意义** | 把 `LBNRIND` 当临床意义；或 v3.4 仍只放 `SUPPLB` | `LBNRIND` 表参考范围；临床意义直接填标准变量 `LBCLSIG` |
| **v3.4 新变量** | `LBSPCUFL` 填 `"Y"`；`LBPTFL="Y"` 同时填 `LBPDUR` | `LBSPCUFL` 仅 `"N"`/空；`LBPTFL="Y"` 与 `LBPDUR` 互斥 |
| **参考结果变量** | 沿用 `LBSTREFC`/`LBORREF`/`LBSTREFN` | 最终 LB 规范表未列三者。仅在有明确用例时按 §2.7、LB 假设 5 评估追加并记录依据。 |
| **拼写** | 照抄 Appendix E 把 `LBRESSCL` 写成 `LBRSLSCL` | 必须写 **`LBRESSCL`** |
| **主键/拆表** | 拆文件后改写 `DOMAIN="LBCH"`；`LBSEQ` 重复 | 拆文件后 `DOMAIN` 仍为 `"LB"`；`LBSEQ` 必须唯一 |

### 10.2 高频 Pinnacle 21（SDTMIG 3.4）提示与 cSDRG 解释模板

| 典型提示方向 | 常见触发原因 | 标准处理 / cSDRG 说明模板 |
|---|---|---|
| `SD0003` / `SD0063`（键重复或变量顺序不符） | 漏掉 `LBSPEC`/`LBTPTNUM` 导致主键重复，或变量列序未按 62 列对齐 | **真错，必改**。核查重复采集是否应区分 `LBTPTNUM`/`LBTSTCND` 并重排物理列序。 |
| `CT2002`（可扩展码表术语检查：`LBTESTCD`/`UNIT` 不在 CT；具体规则号与级别以目标 P21 规则库为准） | 大小写不一致、自造缩写，或新检测项目暂无 CDISC CT | 可映射的必改；确属新检测/新单位时在 Define 标 `ExtendedValue="Yes"`，并于 cSDRG 列出说明。 |
| `SD1031` / `SD1030`（`LBSTRESC` 与 `LBSTRESN` 不一致） | `LBSTRESC` 为纯数值却漏填 `LBSTRESN`（如尿 pH），或带 `<` 却强塞数值 | **真错，必改**。纯数值必同步填 `LBSTRESN`；带 `<`/`>` 必置空 `LBSTRESN`。 |
| `SD0046`（`LBSTAT="NOT DONE"` 与 `LBORRES` 冲突） | 未做记录误带结果或默认值 | **真错，必改**。清空 `LBORRES`/`LBSTRESC`/`LBSTRESN`。 |
| `SD0062`（`LBNRIND` 口径不一致） | 未说明 `LBNRIND` 依据原范围还是标准范围 | 在 Define-XML `LBNRIND.Comments` 及 cSDRG 声明：*"LBNRIND was derived based on standardized reference ranges (LBSTNRLO/LBSTNRHI) for continuous tests and LBSTNRC for categorical tests."* |

---

## 11. SDTMIG v3.4 vs v3.3 完整差异清单（含 Appendix E p.457 勘误）

| 变更项 | SDTMIG v3.3 | SDTMIG v3.4 | Spec 升级动作 |
|---|---|---|---|
| **变量总数** | 50 个 | **62 个**（净增 12） | 按 62 变量重建 Spec 与 Define-XML，复核全部拆分文件 |
| **全新新增变量（11 个）** | — | `LBTSTCND`、`LBBDAGNT`、`LBTSTOPO`、**`LBRESSCL`**（⚠️ App E 误印 `LBRSLSCL`）、`LBRESTYP`、`LBCOLSRT`、`LBLLOD`、`LBTMTHSN`、`LBCLSIG`、`LBPTFL`、`LBPDUR` | 均为 Perm；启用时严格遵守对应 CT 与互斥规则 |
| **重新纳入规范表（2 个）** | 不在 LB 规范表 | `LBSPCUFL`（仅 `"N"`/空）、`LBANMETH`（二次计算公式） | 按原文约束赋值，切勿误解用途 |
| **相对 v3.3 减少 1 列** | `LBSTREFC`（Exp） | 最终表未列 `LBSTREFC`。`LBORREF`、`LBSTREFN` 在修订过程中曾纳入再移除，均不在 v3.3 表内 | 50 + 11 + 2 − 1 = 62。特殊用例按 §2.7、LB 假设 5 评估。 |
| **`LBTESTCD` Label 更新** | Lab Test Short Name | **`Lab Test or Examination Short Name`** | 同步更新 Variables Spec 与 Define-XML |
| **临床意义归宿** | 通常放 `SUPPLB` | 晋升为标准变量 **`LBCLSIG`** | 新项目直接入 LB；旧项目迁移清理 `SUPPLB` 重复项 |
| **Assumptions / Examples** | 旧版 3 个示例 | 新增 Assumption 8（LOINC 映射）；重写 Ex1–3，新增 Ex4（`LBTSTOPO`）与 Ex5（`LBBDAGNT`） | 对照新例核查 `LBCOLSRT`/`LBDRVFL`/`LBPTFL`/`LBPDUR` 写法 |

项目级全库版本差异见 [[10_版本差异_v3.3与v3.4]]。

---

## 12. 原文页码速查与进阶自测题

### 12.1 原文页码速查（`SDTMIG_v3.4.pdf`）

| 内容 | PDF 页码 |
|---|---|
| 6.3.5.1 Generic Specimen-Based Lab Findings（含 `--LLOQ`/`--ULOQ`） | 194–196 |
| 6.3.5.6 LB 变量规范表（Specification，62 变量） | 242–245 |
| LB Assumptions 1–8 | 245–246 |
| LB Example 1（综合示范，含 `LBCOLSRT`/`LBDRVFL`/`LBLLOD`/`LBTMTHSN`/`LBCLSIG`/`LBPTFL`/`LBPDUR`） | 246–247 |
| LB Example 2（定时尿液采集 Timing 五件套） | 247 |
| LB Example 3（妊娠试验阴性标准化与男性未做） | 247 |
| LB Example 4（毒理 `LBTSTOPO`：SCREEN/CONFIRM/QUANTIFY） | 248 |
| LB Example 5（结合剂 `LBBDAGNT`） | 248 |
| 通用规则：4.5.1 原值/标准值/不等号/`LBALL` & 4.5.5 `--CLSIG` | 51–53, 57 |
| Appendix E（v3.4 相对 v3.3 LB 修订历史，注意 `LBRSLSCL` 勘误） | 457 |

### 12.2 进阶自测题（10 题，点击展开答案）

> [!question]- 题 1：中心实验室发回的报告里 `ALB = <18 mg/dL`，若标准单位为 `mmol/L`（假设系数 0.05），`LBSTRESC` 与 `LBSTRESN` 怎么填？
> `LBSTRESC = "<0.9"`（**保留不等号并完成单位换算**），**`LBSTRESN` 必须留空**；若分析需要数值插补，只能在 ADaM 中进行。

> [!question]- 题 2：中心实验室按其仪器内部公式算出的 eGFR，应不应该标 `LBDRVFL = "Y"`？公式名放哪个变量？
> **不应该**（Assumption 6：中心实验室算出的结果视为 Collected，`LBDRVFL` 留空）；计算公式（如 `CKD-EPI CREATININE FORMULA`）在 v3.4 中放入 **`LBANMETH`**（`C160922`）。

> [!question]- 题 3：某份溶血样本不能用于测钾离子，`LBSPCUFL` 填 `"N"`；那另一份正常可用的血清样本，`LBSPCUFL` 填 `"Y"` 还是留空？
> **必须留空（null）！** IG 3.4 原文明确：`LBSPCUFL` 不可用填 `"N"`，可用必须为空，严禁填 `"Y"`。

> [!question]- 题 4：SDTMIG v3.4 Appendix E（p.457）里写的新变量 `LBRSLSCL` 是正确的变量名吗？
> **不是**，那是 Appendix E 的印刷错误！正式规范表（p.242）和 SDTM v2.0 中的正确变量名是 **`LBRESSCL`**。

> [!question]- 题 5：v3.4 最终规范表中 `LBORREF`、`LBSTREFC`、`LBSTREFN` 这三个变量还在吗？
> **都不在了。** Appendix E p.457 明确说明因无明确用例，三者已从最终规范表中彻底移除。 这说明默认列集的变化。项目另有适用场景时，按 §2.7 和 LB 假设 5 判断能否追加。

> [!question]- 题 6：外部供应商直接计算并返回了两次 ALP 的算术平均值，与申办方自己用 SAS 算出的最大值相比，`LBCOLSRT` 和 `LBDRVFL` 怎么区分填写？
> - 供应商上报的均值：**`LBCOLSRT = "MEAN, ARITHMETIC"`**，`LBDRVFL` **留空**。
> - 申办方自行派生的最大值：**`LBDRVFL = "Y"`**，`LBCOLSRT` **留空**（IG Example 1 Rows 4–5）。

> [!question]- 题 7：24 小时尿蛋白采集记录中，`LBPTFL` 与 `LBPDUR` 怎么填？能同时填吗？
> **不能同时填！** `LBPDUR = "PT24H"`，`LBPTFL` **留空**（规范表明确：若 `LBPTFL = "Y"` 则 `LBPDUR` 必空）。

> [!question]- 题 8：整个尿常规检查未做且 CRF 明确问了“是否完成 = 否”，若只提交 1 条汇总记录，`LBTESTCD` 与 `LBTEST` 分别填什么？
> **`LBTESTCD = "LBALL"`**、**`LBTEST = "Laboratory Test Results"`**（注意不是 `"Laboratory"`）、`LBCAT = "URINALYSIS"`、`LBSTAT = "NOT DONE"`。

> [!question]- 题 9：尿蛋白试纸结果是 `MODERATE`，参考范围是 `NEGATIVE to TRACE`，这 5 个参考范围变量怎么填？
> **`LBSTNRC = "NEGATIVE to TRACE"`**，其余四个数值参考范围变量（`LBORNRLO`/`LBORNRHI`/`LBSTNRLO`/`LBSTNRHI`）**必须全为空**（Assumption 2）。

> [!question]- 题 10：实验室报告某受试者白细胞分类中“中性粒细胞百分比 65%”和“中性粒细胞绝对值 4.5 × 10⁹/L”，分别用什么 `LBTESTCD`？
> 百分比用 **`NEUTLE`**（`LBTEST = "Neutrophils/Leukocytes"`，单位 `%`）；绝对值用 **`NEUT`**（`LBTEST = "Neutrophils"`，单位 `10^9/L`）。详见 [[CT_LB_实验室检项与单位]]。

---

## 相关笔记

- [[CT_LB_实验室检项与单位]]（配套重磅速查库：131 行检项展示与单位换算）
- [[00_SDTM教程总索引]]
- [[03_域的分类与数据集结构]]
- [[04_变量角色与Core属性]]
- [[05_变量命名与派生规则]]
- [[06_日期时间与ISO8601]]
- [[07_受控术语与编码]]
- [[DM_人口学]]
- [[EX_暴露]]
- [[VS_生命体征]]
- [[EG_心电图检查]]
- [[IS_免疫原性样本评估]]
- [[MB_微生物学样本]]
- [[MS_微生物药敏]]
- [[PC_药代动力学浓度]]
- [[PP_药代动力学参数]]
- [[MI_显微镜发现]]
- [[AE_不良事件]]
- [[SUPP_补充限定]]
- [[RELREC_记录关系]]
- [[RELSPEC_相关样本_v3.4]]
- [[BS_生物样本发现]]
- [[BE_生物样本事件]]
- [[GF_基因组学发现]]
- [[CP_细胞表型发现]]
- [[09_DefineXML与Pinnacle21]]
- [[10_版本差异_v3.3与v3.4]]
