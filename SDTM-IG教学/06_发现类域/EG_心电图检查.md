---
title: EG 心电图检查（ECG Test Results）
tags:
  - SDTM
  - SDTMIG34
  - 发现类
  - EG
  - Spec参考
category: 发现类域
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
related:
  - "[[00_SDTM教程总索引]]"
  - "[[CT_VS_EG_PE_体征心电体格]]"
  - "[[VS_生命体征]]"
  - "[[LB_实验室检查]]"
  - "[[AE_不良事件]]"
  - "[[CE_临床事件]]"
  - "[[DM_人口学]]"
  - "[[SUPP_补充限定]]"
  - "[[RELREC_记录关系]]"
created: 2026-12-06
updated: 2026-12-20
---

# EG 心电图检查（ECG Test Results）

> 域规范表 [IG 第 185 页](../../SDTMIG_v3.4.pdf#page=185) 至 [IG 第 188 页](../../SDTMIG_v3.4.pdf#page=188) · [来源索引](../../SDTMIG_v3.4_来源索引.md) · [变量与数据集出处](../../SDTMIG_v3.4_来源文件/变量逐行出处.md) · [三版 CT 逐行对照](../../SDTMIG_v3.4_来源文件/代码表逐行出处.md) · [规则及行号](../../SDTMIG_v3.4_来源文件/校验规则出处.md)
> 页码对应 IG 原表。中文释义、来源候选项、长度和项目示例包含教学补充。

> [!summary] 定位：写 EG Spec 的单点参考手册（无需再翻 IG 3.4）
> - EG 装的是心电图的**“测量值 + 异常发现 + 整体解释”**，覆盖常规 10 秒 12 导联、连续记录重复提取片段（`EGREPNUM`）及 Holter 逐搏（`EGBEATNO`）三种粒度。
> - 本文档完整收录 **SDTMIG v3.4 Section 6.3.3（PDF 第 185–192 页）** 全部元数据、**44 个标准变量逐字规范**（含 v3.4 新增 `EGCLSIG`、`EGBEATNO` Role 升级为 `Identifier`、`EGSTRESC` 三套代码表与 3 个允许追加变量）、**11 条 Assumptions**、**官方案例 Examples 1–4**、**Spec 要点与 P21/cSDRG 核查对照**。
> - 配套受控术语库：[[CT_VS_EG_PE_体征心电体格]]（`EGTESTCD`/`EGTEST`/`EGMETHOD`/`EGLEAD`/`EGSTRESC`/`NORMABNM`/Holter 套表）。
> - Excel 可直接导入的 Spec 模板：[EG_Variables_IG34.csv](../11_Spec模板库/EG_Variables_IG34.csv)（44 标准变量 + 3 允许追加）｜ [VS_EG_PE_CodeLists_IG34.csv](../11_Spec模板库/VS_EG_PE_CodeLists_IG34.csv)。

分类：发现类域 ｜ 总索引：[[00_SDTM教程总索引]] ｜ 配套码表：[[CT_VS_EG_PE_体征心电体格]] ｜ 相关：[[VS_生命体征]]、[[LB_实验室检查]]、[[AE_不良事件]]、[[SUPP_补充限定]]、[[RELREC_记录关系]]

---

## 1. 用途与域边界（放什么 / 不放什么）

EG 属于 **Findings（发现类）** 域，定义：*包含心电图数据，包括受试者体位、评估方法、所有周期测量、所有异常发现以及收集或派生的整体解释*。

| ✅ 放 EG | ❌ 不放 EG（应放哪里） |
|---|---|
| 心电图心率（`EGHRMN`、`EGVRMN`、`EGARMN`） | 床旁触诊/监护脉率与心率（`PULSE`/`HR`） → [[VS_生命体征]] |
| 综合测量间期（`PRAG`、`QRSAG`、`QTAG`、`RRAG`、`QTCBAG`、`QTCFAG`） | 心肌酶、肌钙蛋白、BNP 等血液化验 → [[LB_实验室检查]] |
| 单一心搏逐搏测量（`PRSB`、`QRSSB`、`QTSB`、`RRSM`） | 达到 AE 标准的临床事件（如急性心梗、房颤事件） → [[AE_不良事件]] / [[CE_临床事件]] |
| 电轴（`P_AXIS`/`QRS_AXIS`/`T_AXIS`）、异常发现、技术质量（`TECHQUAL`） | 心脏超声、射血分数、影像学检查 → [[CV_心血管系统发现]] / [[PR_操作与程序]] |
| 整体解释（`INTP`：`NORMAL`/`ABNORMAL`）与采集临床意义（`EGCLSIG`） | QT 校正模型本身的参数表 → 专用 `QT` 域（与 EG 按 `EGTESTCD` 对应） |

**三种常见数据粒度**：
1. **常规 10 秒 12 导联**：一份心电图拆成多行（心率 + 间期 + 异常 + `INTP`），共用 `EGREFID`、`EGDTC`，用 `(EGTESTCD)`/`(EGTEST)`。
2. **三次重复/多片段提取（replicate）**：同一时点提取 3 个 10 秒片段（常见于心脏安全性研究），用 **`EGREPNUM` = 1, 2, 3** 区分（IG Example 3）。
3. **Holter 逐搏（beat-to-beat）**：24 小时连续心电图可达数万～十万心搏，用 **`EGBEATNO`** 区分心搏（v3.4 Role 升级为 `Identifier`），测试项与异常改用 **`(HETESTCD)`/`(HETEST)`/`(HESTRESC)`**。

---

## 2. 数据集级元数据与物理结构（Datasets Spec 直接抄）

| 元数据属性 | 标准取值 | 备注 |
|---|---|---|
| Dataset Name | `EG` | 域缩写大写 |
| Filename | `eg.xpt` | SAS Transport V5 小写 |
| Dataset Label | `ECG Test Results` | ≤40 字符 |
| Class | `FINDINGS` | 发现类 |
| Structure | `One record per ECG observation per replicate per time point or one record per ECG observation per beat per visit per subject` | 覆盖重复片段与逐搏两种粒度 |
| Purpose | `Tabulation` | 制表数据集 |
| Repeating | `Yes` | 同一受试者多行 |
| IsReferenceData | `No` | 受试者级数据 |
| Primary Keys | `STUDYID, USUBJID, EGTESTCD, VISITNUM, EGTPTREF, EGTPTNUM` | 实际唯一键通常还须 `EGREFID` + `EGREPNUM` / `EGBEATNO` + `EGEVAL` |
| 配套数据集 | `SUPPEG`（`suppeg.xpt`） | 仅放标准变量装不下的非标备注 |
| 标准变量总数 | **44 个** | **Req 6 / Exp 5 / Perm 33**；**Char 35 / Num 9**（`EGSEQ, EGBEATNO, EGSTRESN, EGREPNUM, VISITNUM, VISITDY, TAETORD, EGDY, EGTPTNUM`） |

> [!important] EG 与 VS 的一个关键 Core 差异
> 在 VS 中，结果五件套全都是 `Exp`；而在 EG 中，**只有 `EGORRES` 和 `EGSTRESC` 是 `Exp`**，**`EGORRESU`、`EGSTRESN`、`EGSTRESU` 都是 `Perm`**（因 EG 包含大量定性异常与整体解释记录）。

---

## 3. 44 个标准变量全量规范表（Variables Spec 直接抄）

> Excel 直接复制粘贴：[EG_Variables_IG34.csv](../11_Spec模板库/EG_Variables_IG34.csv)（UTF-8 with BOM，含 44 标准变量 + 3 允许追加变量）。

### 3.1 官方物理顺序 44 标准变量逐字规范表

| # | Variable Name | 官方 Variable Label | Type | CT / Codelist / Format¹ | Role | Core | Spec 常用 Origin | 中文释义与 CDISC Notes 核实细则 |
|---:|---|---|---|---|---|---|---|---|
| 1 | `STUDYID` | Study Identifier | Char | — | Identifier | **Req** | Protocol | 研究唯一编号；全库一致。 [IG 第 185 页](../../SDTMIG_v3.4.pdf#page=185) |
| 2 | `DOMAIN` | Domain Abbreviation | Char | `EG` | Identifier | **Req** | Assigned | 固定填 `"EG"`。 [IG 第 185 页](../../SDTMIG_v3.4.pdf#page=185) |
| 3 | `USUBJID` | Unique Subject Identifier | Char | — | Identifier | **Req** | Derived | 全局唯一受试者编号；须与 [[DM_人口学]] 一致。 [IG 第 185 页](../../SDTMIG_v3.4.pdf#page=185) |
| 4 | `SPDEVID` | Sponsor Device Identifier | Char | — | Identifier | Perm | CRF / Vendor | 申办方定义的设备标识。 [IG 第 185 页](../../SDTMIG_v3.4.pdf#page=185) |
| 5 | `EGSEQ` | Sequence Number | **Num** | — | Identifier | **Req** | Derived | 受试者内唯一序号。 [IG 第 185 页](../../SDTMIG_v3.4.pdf#page=185) |
| 6 | `EGGRPID` | Group ID | Char | — | Identifier | Perm | Derived / Assigned | 将相关记录分组（如 Ex2 双评阅者对比）。 [IG 第 185 页](../../SDTMIG_v3.4.pdf#page=185) |
| 7 | `EGREFID` | ECG Reference ID | Char | — | Identifier | Perm | Vendor / Assigned | 唯一心电图追踪号（如 UUID、`334PT89`）；**聚合结果预期必填**以关联仓库波形。 [IG 第 185 页](../../SDTMIG_v3.4.pdf#page=185) |
| 8 | `EGSPID` | Sponsor-Defined Identifier | Char | — | Identifier | Perm | CRF / Assigned | 申办方自定义参考号，如 CRF 行号。 [IG 第 186 页](../../SDTMIG_v3.4.pdf#page=186) |
| 9 | `EGBEATNO` | ECG Beat Number | **Num** | — | **Identifier** | Perm | Vendor / Assigned | **v3.4 Role 升级**：由 Variable Qualifier 改为 **`Identifier`**（对齐 SDTM v2.0）；逐搏数据标识第几个心搏。 [IG 第 186 页](../../SDTMIG_v3.4.pdf#page=186) |
| 10 | `EGTESTCD` | ECG Test or Examination Short Name | Char | `(EGTESTCD)(HETESTCD)` | **Topic** | **Req** | Vendor / CRF | ≤8 字符；两套表：常规 `C71153`、Holter `C120523`。 [IG 第 186 页](../../SDTMIG_v3.4.pdf#page=186) |
| 11 | `EGTEST` | ECG Test or Examination Name | Char | `(EGTEST)(HETEST)` | Synonym Qualifier | **Req** | Vendor / CRF | ≤40 字符；两套表：常规 `C71152`、Holter `C120524`。 [IG 第 186 页](../../SDTMIG_v3.4.pdf#page=186) |
| 12 | `EGCAT` | Category for ECG | Char | `*` | Grouping Qualifier | Perm | Assigned / Vendor | 常用：`MEASUREMENT`、`INTERVAL`、`FINDING`。 [IG 第 186 页](../../SDTMIG_v3.4.pdf#page=186) |
| 13 | `EGSCAT` | Subcategory for ECG | Char | `*` | Grouping Qualifier | Perm | Assigned / Vendor | 对 `EGCAT` 的进一步细分。 [IG 第 186 页](../../SDTMIG_v3.4.pdf#page=186) |
| 14 | `EGPOS` | ECG Position of Subject | Char | `(POSITION)` | Record Qualifier | Perm | CRF / Vendor | 体位（`C71148`）：`SUPINE`/`STANDING`/`SITTING`。 [IG 第 186 页](../../SDTMIG_v3.4.pdf#page=186) |
| 15 | `EGORRES` | Result or Finding in Original Units | Char | — | Result Qualifier | Exp | Vendor / CRF | 原始结果（如 `62`、`0.151`、`ATRIAL FIBRILLATION`）。申办方派生记录可空。 [IG 第 186 页](../../SDTMIG_v3.4.pdf#page=186) |
| 16 | `EGORRESU` | Original Units | Char | `(UNIT)` | Variable Qualifier | Perm | Vendor / CRF | 原始单位（`C71620`），按 CT 应使用 `s`、`ms`、`beats/min`（原 PDF 部分历史示例曾印 `sec`/`msec`）。 [IG 第 186 页](../../SDTMIG_v3.4.pdf#page=186) |
| 17 | `EGSTRESC` | Character Result/Finding in Std Format | Char | `(EGSTRESC)(HESTRESC)(NORMABNM)` | Result Qualifier | Exp | Derived / Vendor | 标准化字符结果。**三套表**：常规异常 `C71150`、Holter 异常 `C120522`、整体解释/通用 `C101834`。 [IG 第 186 页](../../SDTMIG_v3.4.pdf#page=186) |
| 18 | `EGSTRESN` | Numeric Result/Finding in Standard Units | **Num** | — | Result Qualifier | Perm | Derived | 标准单位数值结果（仅数值型填写）。 [IG 第 186 页](../../SDTMIG_v3.4.pdf#page=186) |
| 19 | `EGSTRESU` | Standard Units | Char | `(UNIT)` | Variable Qualifier | Perm | Derived / Assigned | 标准单位（`C71620`），间期常用 `ms`（原 PDF 部分历史示例曾印 `msec`）。 [IG 第 186 页](../../SDTMIG_v3.4.pdf#page=186) |
| 20 | `EGSTAT` | Completion Status | Char | `(ND)` | Record Qualifier | Perm | CRF / Vendor | 仅填 `NOT DONE` 或空。`EGORRES` 有值时必空。 [IG 第 186 页](../../SDTMIG_v3.4.pdf#page=186) |
| 21 | `EGREASND` | Reason ECG Not Done | Char | — | Record Qualifier | Perm | CRF / Vendor | 未做原因，与 `EGSTAT = NOT DONE` 配套。 [IG 第 186 页](../../SDTMIG_v3.4.pdf#page=186) |
| 22 | `EGXFN` | ECG External File Path | Char | — | Record Qualifier | Perm | Vendor / Assigned | 外部心电波形文件的文件名与路径（如 XML 波形）。 [IG 第 187 页](../../SDTMIG_v3.4.pdf#page=187) |
| 23 | `EGNAM` | Vendor Name | Char | — | Record Qualifier | Perm | Vendor / Assigned | 中心实验室/供应商名称。 [IG 第 187 页](../../SDTMIG_v3.4.pdf#page=187) |
| 24 | `EGMETHOD` | Method of Test or Examination | Char | `(EGMETHOD)` | Record Qualifier | Perm | Vendor / CRF | 检查方法（`C71151`）。官方提交值 **`12 LEAD STANDARD`**（空格无连字符）。 [IG 第 187 页](../../SDTMIG_v3.4.pdf#page=187) |
| 25 | `EGLEAD` | Lead Location Used for Measurement | Char | `(EGLEAD)` | Record Qualifier | Perm | Vendor / CRF | 测量导联（`C90013`）。⚠️ 官方提交值为**罗马数字**（`LEAD I`、`LEAD II`、`LEAD aVR`、`LEAD V1`）。 [IG 第 187 页](../../SDTMIG_v3.4.pdf#page=187) |
| 26 | `EGLOBXFL` | Last Observation Before Exposure Flag | Char | `(NY)` | Record Qualifier | Exp | Derived | `RFXSTDTC` 前最后一条非缺失结果标 `Y`，其余空。 [IG 第 187 页](../../SDTMIG_v3.4.pdf#page=187) |
| 27 | `EGBLFL` | Baseline Flag | Char | `(NY)` | Record Qualifier | Perm | Derived | 向后兼容保留（`Y`/空）；统计权威基线在 ADaM。 [IG 第 187 页](../../SDTMIG_v3.4.pdf#page=187) |
| 28 | `EGDRVFL` | Derived Flag | Char | `(NY)` | Record Qualifier | Perm | Derived | 派生记录标 `Y`（如申办方计算的 QTcB/QTcF，此时 `EGORRES` 可空）；**厂商直接返回的值留空**。 [IG 第 187 页](../../SDTMIG_v3.4.pdf#page=187) |
| 29 | `EGEVAL` | Evaluator | Char | `(EVAL)` | Record Qualifier | Perm | CRF / Vendor | 主观判读角色（`C78735`）：`INVESTIGATOR`/`CARDIOLOGIST`/`VENDOR`；机器采集或派生数据留空。 [IG 第 187 页](../../SDTMIG_v3.4.pdf#page=187) |
| 30 | `EGEVALID` | Evaluator Identifier | Char | `(MEDEVAL)` | Variable Qualifier | Perm | CRF / Vendor | 区分同角色多位评估者（**`C96777`**），如 `RADIOLOGIST 1`/`2`。 [IG 第 187 页](../../SDTMIG_v3.4.pdf#page=187) |
| 31 | `EGCLSIG` | Clinically Significant, Collected | Char | `(NY)` | Record Qualifier | Perm | CRF / Vendor | **v3.4 新增标准变量**。采集到的临床意义判断（`Y`/`N`/空），详见 **Section 4.5.5** 与 Ex1。 [IG 第 187 页](../../SDTMIG_v3.4.pdf#page=187) |
| 32 | `EGREPNUM` | Repetition Number | **Num** | — | Record Qualifier | Perm | Vendor / Assigned | 同一时间窗/时点内同一项目的重复序号（如三次重复 1/2/3）。 [IG 第 187 页](../../SDTMIG_v3.4.pdf#page=187) |
| 33 | `VISITNUM` | Visit Number | **Num** | — | Timing | Exp | Assigned / CRF | 访视数值编号，用于排序。 [IG 第 187 页](../../SDTMIG_v3.4.pdf#page=187) |
| 34 | `VISIT` | Visit Name | Char | — | Timing | Perm | Assigned / CRF | 方案定义的访视名称。 [IG 第 187 页](../../SDTMIG_v3.4.pdf#page=187) |
| 35 | `VISITDY` | Planned Study Day of Visit | **Num** | — | Timing | Perm | Assigned | 计划访视研究日（整数）。 [IG 第 187 页](../../SDTMIG_v3.4.pdf#page=187) |
| 36 | `TAETORD` | Planned Order of Element within Arm | **Num** | — | Timing | Perm | Derived | 评估所属元素在臂内的计划顺序。 [IG 第 187 页](../../SDTMIG_v3.4.pdf#page=187) |
| 37 | `EPOCH` | Epoch | Char | `(EPOCH)` | Timing | Perm | Derived | 试验阶段（`C99079`）。 [IG 第 187 页](../../SDTMIG_v3.4.pdf#page=187) |
| 38 | `EGDTC` | Date/Time of ECG | Char | `ISO 8601 datetime or interval` | Timing | Exp | CRF / Vendor | 检查日期时间（ISO 8601）；逐搏可精确至小数秒（如 `2014-02-11T14:32:12.3`）。 [IG 第 187 页](../../SDTMIG_v3.4.pdf#page=187) |
| 39 | `EGDY` | Study Day of ECG | **Num** | — | Timing | Perm | Derived | 研究日（整数，无第 0 天，基于 `DM.RFSTDTC`）。 [IG 第 187 页](../../SDTMIG_v3.4.pdf#page=187) |
| 40 | `EGTPT` | Planned Time Point Name | Char | — | Timing | Perm | Assigned / CRF | 计划时点名称，如 `Start`、`5 min post`、`1 HR`。 [IG 第 187 页](../../SDTMIG_v3.4.pdf#page=187) |
| 41 | `EGTPTNUM` | Planned Time Point Number | **Num** | — | Timing | Perm | Assigned | `EGTPT` 数值排序版。 [IG 第 187 页](../../SDTMIG_v3.4.pdf#page=187) |
| 42 | `EGELTM` | Planned Elapsed Time from Time Point Ref | Char | `ISO 8601 duration` | Timing | Perm | Assigned | 相对 `EGTPTREF` 的计划经过时长（如 `-PT15M`、`PT8H`）。 [IG 第 188 页](../../SDTMIG_v3.4.pdf#page=188) |
| 43 | `EGTPTREF` | Time Point Reference | Char | — | Timing | Perm | Assigned | 固定参考点名称，如 `PREVIOUS DOSE`。 [IG 第 188 页](../../SDTMIG_v3.4.pdf#page=188) |
| 44 | `EGRFTDTC` | Date/Time of Reference Time Point | Char | `ISO 8601 datetime or interval` | Timing | Perm | CRF / Derived | 参考点实际日期时间（ISO 8601）。 [IG 第 188 页](../../SDTMIG_v3.4.pdf#page=188) |

### 3.2 允许追加的 3 个参考范围变量（Assumption 8）

| 允许追加变量 | Label | Type | Role | 插入位置与说明 |
|---|---|---|---|---|
| `EGORNRLO` | Reference Range Lower Limit in Orig Unit | Char | Variable Qualifier | **`EGORRESU` 之后、`EGORNRHI`/`EGSTRESC` 之前**；原始单位正常下限 |
| `EGORNRHI` | Reference Range Upper Limit in Orig Unit | Char | Variable Qualifier | **`EGORNRLO` 之后、`EGSTRESC` 之前**；原始单位正常上限 |
| `EGNRIND` | Reference Range Indicator | Char | Variable Qualifier | `EGORNRHI` 之后；`(NRIND)` 如 `HIGH`/`LOW` |

---

## 4. 受控术语（CT）要点与速查链接

详见 [[CT_VS_EG_PE_体征心电体格]] 及 [VS_EG_PE_CodeLists_IG34.csv](../11_Spec模板库/VS_EG_PE_CodeLists_IG34.csv)：

- **常规测试项**：`(EGTESTCD)` `C71153` / `(EGTEST)` `C71152` — 注意心电平均心率官方短名是 **`EGHRMN`**（勿写 `EGHRMEAN`）。
- **Holter 独立套表**：`(HETESTCD)` `C120523` / `(HETEST)` `C120524` / `(HESTRESC)` `C120522`。
- **结果三套表**：`(EGSTRESC)` `C71150`（异常/节律）、`(HESTRESC)` `C120522`（Holter 异常）、`(NORMABNM)` `C101834`（封闭表：`NORMAL`/`ABNORMAL`/`INDETERMINATE`，用于 `INTP`）。
- **方法与导联**：`(EGMETHOD)` `C71151`（`12 LEAD STANDARD` 空格无连字符）；`(EGLEAD)` **`C90013`**（罗马数字 `LEAD I`、`LEAD II`、`LEAD aVR`、`LEAD V1`–`V6`）。
- **评估者**：`(EVAL)` `C78735`；`(MEDEVAL)` **`C96777`**。

---

## 5. IG 3.4 官方 11 条 Assumptions 精讲（PDF p.188–189）

| 编号 | 主题 | 核心规则与 Spec 落地要求 |
|---|---|---|
| **1** | `EGREFID` vs `EGXFN` | `EGREFID` 存心电图唯一追踪号（如 UUID）；`EGXFN` 存外部心电波形文件的文件名与路径。 |
| **2 / 2.a** | 两套 CT 与 **ECG Codetable** | 常规 10 秒与 Holter 使用各自独立的测试和结果代码表；**2.a（v3.4 新增）**：部分异常测试项与响应代码表的绑定见官方 **ECG codetable**。 |
| **3** | 聚合结果必填 `EGREFID` | 对非逐搏的聚合参数记录（如 `QTAG`/`RRAG`/`PRAG`/`QRSAG`），每份唯一心电图**预期填 `EGREFID`** 以匹配仓库波形。 |
| **4** | 逐搏记录无 `EGREFID` | 逐搏测量不单独存波形于仓库，因此通常无 `EGREFID`。 |
| **5** | QT 校正公式区分 | 用受控术语区分：`QTCFAG`（Fridericia：`QT / ∛RR`）、`QTCBAG`（Bazett：`QT / √RR`）。 |
| **6** | `EGBEATNO` | 逐搏记录中用于区分第几个心搏（v3.4 Role 为 **`Identifier`**）。 |
| **7** | `EGREPNUM` | 同一时间窗/时点内多次重复测量/多个片段时用于区分重复编号。 |
| **8** | 参考范围与 `EGCLSIG` | 可加 `EGORNRLO`/`EGORNRHI`/`EGNRIND`；采集到的临床意义放 **`EGCLSIG`**（引用 **Section 4.5.5** 及 Ex1）。 |
| **9** | **派生 vs 厂商返回 QTc** | **申办方自行计算**的 `QTCFAG`/`QTCBAG` → **`EGDRVFL = "Y"`、`EGORRES` 留空**；**中心实验室/厂商直接返回**的 → 值放 **`EGORRES`、`EGDRVFL` 留空**。 |
| **10** | 与 `QT` 域联用 | 自定义个体校正模型代码（如 `QTCIAG1`、`QTCIAG2`）须在研究层面统一定义并在 Define-XML 文档中写清含义。 |
| **11** | 不常用限定词与 **`--LOINC`** | 一般不用 `--MODIFY`、`--BODSYS`、`--SPEC`、`--SPCCND`、`--FAST`、`--SEV`；且**不建议使用 `--LOINC`**。 |

> [!warning] IG 3.4 原文 2 处容易踩坑的举例笔误
> 1. **EG Notes p.187**：`EGMETHOD` 举例 `"12-LEAD STANDARD"`（带连字符），而 CT `C71151` 与 Example 3/4 实际提交值为 **`"12 LEAD STANDARD"`**（空格无连字符）。
> 2. **EG Notes p.187**：`EGLEAD` 举例 `"LEAD 1", "LEAD 2"`（阿拉伯数字），而 CT `C90013` 与 Example 3/4 实际提交值为罗马数字 **`"LEAD I"`, `"LEAD II"`**。

---

## 6. IG 3.4 官方 4 个 Examples 精编（PDF p.189–192）

> **示例单位**　[IG 第 190 页](../../SDTMIG_v3.4.pdf#page=190)–192 的 `sec`、`msec` 保留原表写法。新项目原始结果按实记录，标准化时按锁定的 UNIT 核对 `s`、`ms`，数值同步换算。见 [SDTM CT 2026-03-27 第 1658 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=1658)、[SDTM CT 2026-03-27 第 1656 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=1656)。

### Example 1：综合 12 导联（含 `EGCLSIG`、`EGDRVFL`、`TECHQUAL`、`INTP`）

受试者 `XYZ-US-701-002`，`Screening 1`（`2003-04-15T11:58`，`EGDY = -36`），`EGREFID = 334PT89`，`EGXFN = PQW436789-07.xml`。

| Row | EGSEQ | EGTESTCD | EGTEST | EGCAT | EGORRES | EGORRESU | EGSTRESC | EGSTRESN | EGSTRESU | EGDRVFL | EGCLSIG |
|---:|---:|---|---|---|---|---|---|---:|---|---|---|
| 1 | 1 | `EGHRMN` | ECG Mean Heart Rate | MEASUREMENT | 62 | beats/min | 62 | 62 | beats/min | | **N** |
| 2 | 2 | `PRAG` | PR Interval, Aggregate | INTERVAL | **0.15** | **sec** | **150** | **150** | **msec** | | **Y** |
| 3 | 3 | `QRSAG` | QRS Duration, Aggregate | INTERVAL | 0.103 | sec | 103 | 103 | msec | | |
| 4 | 4 | `QTAG` | QT Interval, Aggregate | INTERVAL | 0.406 | sec | 406 | 406 | msec | | |
| 5 | 5 | `QTCBAG` | QTcB Interval, Aggregate | INTERVAL | *(空)* | | 469 | 469 | msec | **Y** | |
| 6 | 6 | `QTCFAG` | QTcF Interval, Aggregate | INTERVAL | *(空)* | | 446 | 446 | msec | **Y** | |
| 7 | 7 | `SPRTARRY` | Supraventricular Tachyarrhythmias | FINDING | ATRIAL FIBRILLATION | | ATRIAL FIBRILLATION | | | | |
| 8 | 8 | `SPRTARRY` | Supraventricular Tachyarrhythmias | FINDING | ATRIAL FLUTTER | | ATRIAL FLUTTER | | | | |
| 9 | 9 | `STSTWUW` | ST Segment, T wave, and U wave | FINDING | PROLONGED QT | | PROLONGED QT | | | | |
| 10 | 10 | `CHYPTENL` | Chamber Hypertrophy or Enlargement | FINDING | LEFT VENTRICULAR HYPERTROPHY | | LEFT VENTRICULAR HYPERTROPHY | | | | |
| 11 | 11 | `TECHQUAL` | Technical Quality | *(空)* | OTHER INCORRECT ELECTRODE PLACEMENT | | OTHER INCORRECT ELECTRODE PLACEMENT | | | | |
| 12 | 12 | `INTP` | Interpretation | *(空)* | ABNORMAL | | ABNORMAL | | | | |

### Example 2：同一份心电图双评阅者（`EGGRPID` + `EGEVAL`）

| Row | EGSEQ | EGGRPID | EGTESTCD | EGORRES | EGSTRESC | EGLOBXFL | EGEVAL | VISIT | EGDTC |
|---:|---:|---|---|---|---|---|---|---|---|
| 1 | 1 | | INTP | NORMAL | NORMAL | | PRINCIPAL INVESTIGATOR | SCREEN I | 2003-11-26 |
| 2 | 2 | | INTP | ABNORMAL | ABNORMAL | **Y** | PRINCIPAL INVESTIGATOR | SCREEN II | 2003-11-27 |
| 3 | 3 | | INTP | ABNORMAL | ABNORMAL | | PRINCIPAL INVESTIGATOR | DAY 10 | 2003-12-07T09:02 |
| 4 | 4 | **Comp 1** | INTP | ABNORMAL | ABNORMAL | | PRINCIPAL INVESTIGATOR | DAY 15 | 2003-12-12 |
| 5 | 5 | **Comp 1** | INTP | ABNORMAL | ABNORMAL | | CARDIOLOGIST | DAY 15 | 2003-12-12 |

### Example 3：三次重复 10 秒心电图片段（`EGREPNUM` = 1, 2, 3）

从连续记录中为 `1 HR` 与 `2 HR` 两个计划时点各提取 3 个 10 秒片段（`EGMETHOD = 12 LEAD STANDARD`、`EGLEAD = LEAD II`）：

| Row | EGTESTCD | EGORRES | EGSTRESN | EGSTRESU | EGDTC（首搏时间） | EGTPT | EGREPNUM |
|---:|---|---:|---:|---|---|---|---:|
| 1 | `PRAG` | 176 | 176 | msec | `2014-03-22T10:00:21` | `1 HR` | **1** |
| 5 | `PRAG` | 176 | 176 | msec | `2014-03-22T10:01:35` | `1 HR` | **2** |
| 9 | `PRAG` | 169 | 169 | msec | `2014-03-22T10:02:14` | `1 HR` | **3** |
| 13 | `PRAG` | 176 | 176 | msec | `2014-03-22T11:00:21` | `2 HR` | **1** |

*(每片段实际含 `PRAG`、`RRAG`、`QRSAG`、`QTAG` 4 项，共 24 行。)*

### Example 4：Holter 逐搏记录（`EGBEATNO` + 单一心搏 `*SB`/`*SM`）

| Row | EGBEATNO | EGTESTCD | EGTEST | EGORRES | EGSTRESU | EGDTC（精确到 0.1 秒） | 说明 |
|---:|---:|---|---|---:|---|---|---|
| 1–2 | **1** | `PRSB` / `QRSSB` | Single Beat | 176 / 97 | msec | `2014-02-11T14:32:12.3` | 第 1 搏无前导 R 波，**不建 `RRSM` 空行** |
| 3–5 | **2** | `PRSB` / `RRSM` / `QRSSB` | Single Beat / Meas | 176 / 679 / 95 | msec | `2014-02-11T14:32:13.3` | 有前导 R 波，含 `RRSM` |
| 6–8 | **3** | `PRSB` / `RRSM` / `QRSSB` | Single Beat / Meas | 169 / 661 / 90 | msec | `2014-02-11T15:32:14.2` | 中间干扰间隔 1 小时，因前有不完整搏 R 波故含 `RRSM` |

---

## 7. Spec 撰写要点

### 7.1 单一心搏 vs 综合测量 & QTc 公式

| 类型 | 常见后缀 | 代表代码 | 用途 |
|---|---|---|---|
| **综合测量（Aggregate）** | `...AG` | `PRAG`、`QRSAG`、`QTAG`、`RRAG`、`QTCBAG`、`QTCFAG` | 常规 12 导联或 10 秒片段均值 |
| **单一心搏（Single Beat）** | `...SB` / `...SM` | `PRSB`、`QRSSB`、`QTSB`、`RRSM` | 逐搏记录，须配 `EGBEATNO` |

- **QTcB（Bazett）**：`QTcB = QT / sqrt(RR / 1000)`（假设 QT、RR 单位均为 `ms`）；
- **QTcF（Fridericia）**：`QTcF = QT / ((RR / 1000) ** (1/3))`（单位均为 `ms`）。

> [!tip] 三次重复心电图（Triplicate ECG）与均值
> 在临床安全性研究中，常在每个计划时点连续测 3 次心电图：`EGREPNUM = 1, 2, 3` 记录三次原始值；若需在 ADaM 统计均值，建议在 **ADaM `ADEG`** 中派生均值分析行（避免在 SDTM 混入过多衍生行）。如方案要求在 SDTM 提交均值，须标 **`EGDRVFL = "Y"`** 且 `EGORRES` 留空。

---

## 8. 跨表一致性勾稽矩阵

| 关联域 | 关键勾稽规则（QC 必查） |
|---|---|
| [[DM_人口学]] | `EG.USUBJID ⊆ DM.USUBJID`；`EGDY` 依赖 `DM.RFSTDTC`；`EGLOBXFL` 依赖 `DM.RFXSTDTC`。 |
| [[VS_生命体征]] | `EG.EGHRMN`（ECG 平均心率）≠ `VS.PULSE`/`HR`（床旁生命体征），来源不同，严禁互拷。 |
| [[AE_不良事件]] / [[CE_临床事件]] | 有临床意义的心电图异常（`EGCLSIG = Y`）若达 AE 标准，应核查 [[AE_不良事件]] 中是否同步上报（可用 [[RELREC_记录关系]] 关联）。 |
| [[SUPP_补充限定]]（`SUPPEG`） | v3.4 起采集临床意义放标准列 **`EG.EGCLSIG`**，不再放 `SUPPEG`；`SUPPEG` 仅放非标字段。 |
| [[LB_实验室检查]] | 肌钙蛋白、CK-MB 等心脏标志物与 EG 共同支持心脏安全性评估。 |
| ADaM `ADEG` | 三次重复均值、基线 `ABLFL`、较基线变化 `CHG`（如 ΔQTcF）、分类阈值（>450/480/500 msec）在 `ADEG` 完成。 |

---

## 9. 常见错误、Pinnacle 21 核查对照与 cSDRG 模板

| P21 方向 / 常见错误 | 触发原因 | 修复方式 / cSDRG 话术 |
|---|---|---|
| `CT2002`（可扩展码表术语检查：`EGHRMEAN` 不在 CT；具体规则号与级别以目标 P21 规则库为准） | 误写 `EGHRMEAN` | 改用官方 **`EGHRMN`**（`C71153`） |
| `CT2002`（可扩展码表 `EGLEAD` `C90013` 检查；具体规则号与级别以目标 P21 规则库为准） | 照抄 IG Notes 举例用阿拉伯数字 | 改用罗马数字 **`LEAD I`、`LEAD II`** |
| `CT2002`（可扩展码表 `EGMETHOD` `C71151` 检查；具体规则号与级别以目标 P21 规则库为准） | 多写了连字符 | 改为 **`12 LEAD STANDARD`** |
| 变量元数据检查点（`EGBEATNO` Role 与 IG 3.4 不符；具体规则号以目标 P21 规则库为准） | 沿用 v3.3 写成 Variable Qualifier | v3.4 须改为 **`Identifier`** |
| `EGCLSIG` 放 `SUPPEG` 或填 `YES`/`NO` | 沿用 v3.3 旧做法或未控 CT | 迁入标准列 `EG.EGCLSIG`，仅取 `Y`/`N`/空 |
| 派生 QTc 未标 `EGDRVFL = Y` 或误填 `EGORRES` | 混淆厂商返回与申办方派生 | 申办方算：`EGDRVFL=Y`、`EGORRES` 空；厂商给：`EGORRES` 填、`EGDRVFL` 空 |
| 将 0.15 s 的单位改为 ms 却保留原数值 | 漏乘 1000 | 标准结果同步填 `EGSTRESC=150`、`EGSTRESN=150` 和 `EGSTRESU=ms` |
| 混淆 `EGTESTCD` 与 `HETESTCD` | Holter 测项填进常规码表 | 按数据类型严格分套表 |
| `EGSTRESC` 遗漏 `(NORMABNM)` 绑定 | Define-XML 未挂 `C101834` | VLM 中将 `INTP` 的 `EGSTRESC` 挂 `NORMABNM`（`C101834`） |

**cSDRG 常见说明模板（QTcF 来源）**：
> *"Aggregate QTcF values (EGTESTCD='QTCFAG') provided directly by the central ECG vendor are stored in EGORRES with EGDRVFL left blank. Where QTcF was not supplied by the vendor and was calculated by the sponsor from QTAG and RRAG, EGORRES is left blank, EGDRVFL is set to 'Y', and the derived value is stored in EGSTRESC/EGSTRESN."*

---

## 10. SDTMIG v3.4 vs v3.3 完整差异清单（Appendix E p.456）

| 变更项 | SDTMIG v3.3 | SDTMIG v3.4 | Spec 升级动作 |
|---|---|---|---|
| **新增标准变量** | 43 个变量 | 新增 **`EGCLSIG`**（Perm，Record Qualifier，`(NY)`），共 **44 个** | 在 `EGEVALID` 后、`EGREPNUM` 前加入，并将采集临床意义从 `SUPPEG` 迁回 |
| **`EGBEATNO` Role** | `Variable Qualifier` | **`Identifier`**（对齐 SDTM v2.0） | 同步更新 Variables Spec 与 Define-XML 中 Role 属性 |
| **Assumption 2.a** | 无 | 新增引用 **ECG codetable** | 核对官方 ECG codetable 中异常测项与响应代码表关联 |
| **`EGSTRESC` 绑定表** | `(EGSTRESC)`/`(HESTRESC)` | 明确列示三套：**`(EGSTRESC)(HESTRESC)(NORMABNM)`** | Define-XML VLM 区分 `INTP` 与异常项 |
| **数据结构 / Key** | 不变 | 不变 | TS 更新 `SDTIGVER=3.4`、`SDTMVER=2.0` |

项目级全库版本差异见 [[10_版本差异_v3.3与v3.4]]。

---

## 11. 原文页码速查（`SDTMIG_v3.4.pdf`）

| 内容 | PDF 页码 |
|---|---|
| `6.3.3 ECG Test Results (EG)` 变量规范表（44 变量） | 185–188 |
| EG Assumptions 1–11（`EGREFID`/`EGXFN`、ECG codetable、QTc、派生标志、`--LOINC`） | 188–189 |
| Example 1（综合 12 导联，含 `EGCLSIG`、`EGDRVFL`、`TECHQUAL`、`INTP`） | 189–190 |
| Example 2（双评阅者 `EGGRPID` + `EGEVAL`） | 190 |
| Example 3（`EGREPNUM` 3 次 10 秒重复片段） | 190–191 |
| Example 4（`EGBEATNO` Holter 逐搏记录） | 191–192 |
| Appendix E（6.3.3 v3.4 变更摘要） | 456 |

---

## 12. 进阶自测题（8 题，点击展开答案）

> [!question]- 题 1：SDTMIG v3.4 对 EG 做了哪三项官方修订（Appendix E p.456）？
> ① 新增 **`EGCLSIG`**（Perm，Record Qualifier，`(NY)`）；② 将 **`EGBEATNO`** 的 Role 从 `Variable Qualifier` 升级为 **`Identifier`**（对齐 SDTM v2.0）；③ 新增 **Assumption 2.a** 引用官方 **ECG codetable**。

> [!question]- 题 2：`EGLEAD` 的 NCI EVS C-Code 是什么？“II 导联”提交值怎么写？
> C-Code 是 **`C90013`**（注意：**不是 `C71150`**，`C71150` 是 `EGSTRESC`）。正确提交值是罗马数字 **`LEAD II`**（勿写 `LEAD 2`）。

> [!question]- 题 3：中心实验室直接返回的 `QTcF` 与申办方用公式自己算的 `QTcF`，在 `EGORRES` 和 `EGDRVFL` 上有什么区别？
> 厂商直接返回：**`EGORRES` 填值、`EGDRVFL` 留空**；申办方自行派生：**`EGORRES` 留空、`EGDRVFL = "Y"`**，结果写入 `EGSTRESC`/`EGSTRESN`（Assumption 9）。

> [!question]- 题 4：`EGMETHOD` 官方 CT (`C71151`) 中“标准 12 导联”的正确提交值有没有连字符？
> **没有连字符**，正确值为 **`12 LEAD STANDARD`**（空格分隔）。

> [!question]- 题 5：EG 中 `EGORRESU`、`EGSTRESN`、`EGSTRESU` 的 Core 属性是什么？与 VS 一样吗？
> **不一样。** EG 中这三个变量都是 **`Perm`**（只有 `EGORRES`、`EGSTRESC` 是 `Exp`）；而 VS 中结果五件套全都是 `Exp`。

> [!question]- 题 6：“心电图平均心率”的官方 `EGTESTCD` 提交值是什么？为什么不要写 `EGHRMEAN`？
> 官方提交值是 **`EGHRMN`**（≤6 字符，`C71153`），`EGHRMEAN` 是常见口语/历史别名，不在标准 CT 中。

> [!question]- 题 7：在 Holter 逐搏数据（Example 4）中，为什么第 1 个心搏（`EGBEATNO = 1`）没有 `RRSM` 记录？
> 因为 RR 间期是当前心搏 R 波与**前一搏** R 波的间隔，第 1 搏前面没有完整 R 波，所以**不建 `RRSM` 空行**。

> [!question]- 题 8：`EGTESTCD = INTP` 时，`EGSTRESC` 绑定哪个代码表？它是不是封闭代码表？
> 绑定 **`(NORMABNM)`**（**`C101834`**），是**封闭代码表（Extensible = No）**，常用值 `NORMAL` / `ABNORMAL` / `INDETERMINATE`。

---

## 相关笔记

- [[CT_VS_EG_PE_体征心电体格]]（配套码表）
- [[00_SDTM教程总索引]]
- [[VS_生命体征]]
- [[LB_实验室检查]]
- [[AE_不良事件]]
- [[CE_临床事件]]
- [[DM_人口学]]
- [[SUPP_补充限定]]
- [[RELREC_记录关系]]
- [[09_DefineXML与Pinnacle21]]
- [[10_版本差异_v3.3与v3.4]]
