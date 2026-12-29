---
title: RS 疾病反应与临床分类（Disease Response and Clin Classification）
tags:
  - SDTM
  - SDTMIG34
  - 发现类
  - RS
  - Spec参考
  - RECIST
  - QRS
category: 发现类域
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
related:
  - "[[00_SDTM教程总索引]]"
  - "[[CT_肿瘤与疗效_TU_TR_RS]]"
  - "[[TU_肿瘤识别]]"
  - "[[TR_肿瘤结果]]"
  - "[[QS_问卷]]"
  - "[[FT_功能测试]]"
  - "[[RELREC_记录关系]]"
created: 2026-12-06
updated: 2026-12-20
---

# RS 疾病反应与临床分类（Disease Response and Clin Classification）

> 域规范表 [IG 第 329 页](../../SDTMIG_v3.4.pdf#page=329) 至 [IG 第 332 页](../../SDTMIG_v3.4.pdf#page=332) · [来源索引](../../SDTMIG_v3.4_来源索引.md) · [变量与数据集出处](../../SDTMIG_v3.4_来源文件/变量逐行出处.md) · [三版 CT 逐行对照](../../SDTMIG_v3.4_来源文件/代码表逐行出处.md)
> 页码对应 IG 原表。中文释义、来源候选项、长度和项目示例包含教学补充。

> [!summary] 定位：写 RS Spec 的单点参考手册（无需再翻 IG 3.4）
> - RS 装的是“**判断 / 分类**”而不是“**原始测量**”：它归属 QRS（Section 6.3.9），在 SDTMIG v3.4 中**共享一套 46 变量规范表，但拆分为两个独立用例与假设子章节**：
>   1. **6.3.9.3.1 Disease Response Use Case（疾病反应）**：如 RECIST 1.1、iRECIST、Lugano、RANO 等肿瘤疗效评价（输出 `CR`/`PR`/`SD`/`PD`/`NE`）。
>   2. **6.3.9.3.2 Clinical Classifications Use Case（临床分类）**：如 ECOG、NYHA、Child-Pugh、GCS NINDS VERSION 等已发表临床分类工具（输出序数等级/分值）。
> - 本文档完整覆盖 **SDTMIG v3.4 Section 6.3.9 & 6.3.9.3（PDF 第 318、329–339 页）** 的全部元数据、**46 个标准变量逐字规范**（含 **v3.4 新增 `RSMETHOD`**）、**两个用例的 Assumptions 核心差异（尤其 `RSEVAL`/`RSEVALID` 禁用边界！）**、**4 个官方案例**、**Spec 要点与 P21/cSDRG 指南**。
> - 配套受控术语库：[[CT_肿瘤与疗效_TU_TR_RS]]（收录 `ONCRSCAT`、`ONCRTSCD`、`ONCRTS`、`ONCRSR`、`CCCAT`、`QRSMTHOD`、`MEDEVAL` 等 NCI EVS 编码）。
> - Excel 可直接导入的 Spec 模板：[RS_Variables_IG34.csv](../11_Spec模板库/RS_Variables_IG34.csv)（46 标准变量）｜ [TU_TR_RS_CodeLists_IG34.csv](../11_Spec模板库/TU_TR_RS_CodeLists_IG34.csv)。

分类：发现类域 ｜ 总索引：[[00_SDTM教程总索引]] ｜ 配套码表：[[CT_肿瘤与疗效_TU_TR_RS]] ｜ 相关：[[TU_肿瘤识别]]、[[TR_肿瘤结果]]、[[QS_问卷]]、[[FT_功能测试]]、[[RELREC_记录关系]]

---

## 1. 定位与边界（两个用例对比 + 放什么 / 不放什么）

### 1.1 两大用例核心对比（IG v3.4 拆分子章节！）

| 对比维度 | 6.3.9.3.1 Disease Response（疾病反应） | 6.3.9.3.2 Clinical Classifications（临床分类） |
|---|---|---|
| 典型标准 / 工具 | `RECIST 1.1`、`iRECIST`、`LUGANO`、`RANO`、`WHO` | `ECOG`、`NYHA`、`CHILD-PUGH CLASSIFICATION`、`GCS NINDS VERSION` |
| `RSCAT` 代码表 | `(ONCRSCAT)`（`C124298`）；未知填 `UNSPECIFIED` | `(CCCAT)`（`C118971`）；**非肿瘤临床分类实质必填** |
| `RSTESTCD` / `RSTEST` | `(ONCRTSCD)` / `(ONCRTS)`（`C96782` / `C96781`） | **按 QRS Naming Rules 使用该工具专属 codelist**（如 `GCS0101`、`CPS0102`） |
| `RSSTRESC` / `RSSTRESN` | `(ONCRSR)`（`C96785`）；`RSSTRESN` 通常**为空** | 分值或序数等级；数值评分同时填 `RSSTRESN` |
| **`RSEVAL` / `RSEVALID`** | **期望填写**！含独立评审时整列不得有空；`RSEVALID` 受 `(MEDEVAL)` 约束 | **禁止使用！**（通用 QRS Assumption 8：*`--EVAL` and `--EVALID` must not be used to model QRS data in SDTM*） |
| `RSDRVFL` | **严禁**放申办方派生的应答/最佳应答（放 ADaM） | 申办方操作性派生的总分/小计可标 `Y`（外部供应商/研究者直报不标） |
| `RSLOBXFL` | Perm | 多次评估含基线时**应包含**（CDISC Notes） |
| 源数据链接 | `RSLNKGRP` ↔ `TR.TRLNKGRP` / `LB` / `CM` / `PR` | 源实验室/生命体征值须留在 LB/VS 原域，RS 仅放评分范围与分数 |

### 1.2 放 RS vs 不放 RS

| ✅ 放 RS | ❌ 不放 RS（应放哪里） |
|---|---|
| 靶/非靶/总体疗效判断、新病灶进展（`NEWLPROG`）、症状性恶化（`SYMPTDTR`） | 病灶的长径/短径测量值、非靶状态 → [[TR_肿瘤结果]] |
| 评价者（研究者/BICR）直接给出的 `BESTRESP`、既往/后续治疗疗效 | 病灶解剖位置、病灶编号清单、分裂/新病灶身份 → [[TU_肿瘤识别]] |
| 疾病复发指示题（`DRCRIND`，`RSCAT = PROTOCOL DEFINED RESPONSE CRITERIA`） | 申办方事后从时间序列计算的 BOR、DoR、PFS、TTP → ADaM `ADRS` / `ADTTE` |
| 临床分类工具（ECOG、Child-Pugh、NYHA、GCS）各分项与总分 | 逐题自评问卷量表（SF-36、EQ-5D、SWLS）→ [[QS_问卷]] |
| | 动作/任务型功能测试（6 分钟步行、T25FW）→ [[FT_功能测试]] |
| | 单项实验室检验值（如 M 蛋白、总胆红素原始值）→ [[LB_实验室检查]] |

---

## 2. 数据集级元数据与物理结构

| 元数据属性 | 标准取值 | 备注 |
|---|---|---|
| Dataset Name | `RS` | 域缩写大写 |
| Filename | `rs.xpt` | SAS Transport V5 文件名 |
| Dataset Label | `Disease Response and Clin Classification` | ≤40 字符 |
| Class | `FINDINGS` | 发现类（QRS 家族） |
| Structure | `One record per response assessment or clinical classification assessment per time point per visit per subject per assessor per medical evaluator` | 每个受试者、每时间点/访视、每评估者、每医学评估人、每评估项一行 |
| Purpose | `Tabulation` | 制表数据集 |
| Repeating | `Yes` | 同一受试者有多条记录 |
| IsReferenceData | `No` | 受试者级数据 |
| Primary Keys | `STUDYID, USUBJID, RSTESTCD, VISITNUM, RSTPTREF, RSTPTNUM, RSEVAL, RSEVALID` | IG §3.2.1（p.19）官方 Keys；实务含多套评价标准/工具时建议追加 `RSCAT` 按实际评估者、记录粒度及唯一性确定 KeySequence，勿机械照抄概览键。见 [IG 第 21 页](../../SDTMIG_v3.4.pdf#page=21)。临床分类等 QRS 数据不使用 RSEVAL、RSEVALID。见 [IG 第 338 页](../../SDTMIG_v3.4.pdf#page=338)。 |
| 配套数据集 | `SUPPRS`（`supprs.xpt`）、`RELREC`（`relrec.xpt`） | `RELREC` 声明 RS–TR、RS–LB、RS–CM、RS–PR |
| 标准变量总数 | **46 个**（v3.3 为 45 个，**新增 `RSMETHOD`**） | **Req 6 / Exp 5 / Perm 35**；**Char 39 / Num 7**（`RSSEQ`, `RSSTRESN`, `VISITNUM`, `VISITDY`, `TAETORD`, `RSDY`, `RSTPTNUM` 为 Num） |
| 版本声明 | `SDTIGVER = 3.4`、`SDTMVER = 2.0` | Define-XML 头声明（v3.4 已取消域级版本号） |

---

## 3. 46 个标准变量逐字规范表（Variables Spec 直接抄）

按 **SDTMIG v3.4 Section 6.3.9.3（PDF 第 329–332 页）** 原文顺序完整收录；模板见 [RS_Variables_IG34.csv](../11_Spec模板库/RS_Variables_IG34.csv)。

### 3.1 标识类（Identifier，9 个）

| Variable Name | Variable Label | Type | Controlled Terms / Format | Role | Core | 说明 / 关键约束 |
|---|---|---|---|---|---|---|
| `STUDYID` | Study Identifier | Char | | Identifier | Req | 研究唯一标识符 [IG 第 329 页](../../SDTMIG_v3.4.pdf#page=329) |
| `DOMAIN` | Domain Abbreviation | Char | `RS` | Identifier | Req | 固定填 `RS` [IG 第 329 页](../../SDTMIG_v3.4.pdf#page=329) |
| `USUBJID` | Unique Subject Identifier | Char | | Identifier | Req | 全局唯一受试者编号 [IG 第 329 页](../../SDTMIG_v3.4.pdf#page=329) |
| `RSSEQ` | Sequence Number | Num | | Identifier | Req | 受试者内唯一序号 [IG 第 329 页](../../SDTMIG_v3.4.pdf#page=329) |
| `RSGRPID` | Group ID | Char | | Identifier | Perm | 组标识（临床分类无版本CT时可暂存版本号） [IG 第 329 页](../../SDTMIG_v3.4.pdf#page=329) |
| `RSREFID` | Reference ID | Char | | Identifier | Perm | 内部/外部引用号 [IG 第 329 页](../../SDTMIG_v3.4.pdf#page=329) |
| `RSSPID` | Sponsor-Defined Identifier | Char | | Identifier | Perm | 申办方自定义编号 [IG 第 329 页](../../SDTMIG_v3.4.pdf#page=329) |
| `RSLNKID` | Link ID | Char | | Identifier | Perm | 点对点链接到另一域单条测量记录（`USUBJID` 内成组） [IG 第 329 页](../../SDTMIG_v3.4.pdf#page=329) |
| `RSLNKGRP` | Link Group ID | Char | | Identifier | Perm | 点对面链接到一组支撑记录（`TR.TRLNKGRP`/`CM.CMLNKGRP`/`PR.PRLNKGRP`） [IG 第 329 页](../../SDTMIG_v3.4.pdf#page=329) |

### 3.2 主题与分类（Topic / Grouping Qualifier，4 个）

| Variable Name | Variable Label | Type | Controlled Terms / Format | Role | Core | 说明 / 关键约束 |
|---|---|---|---|---|---|---|
| `RSTESTCD` | Assessment Short Name | Char | `(ONCRTSCD)` | Topic | Req | ≤8 字符；肿瘤用 `(ONCRTSCD)`，临床分类用该工具专属 codelist [IG 第 329 页](../../SDTMIG_v3.4.pdf#page=329) |
| `RSTEST` | Assessment Name | Char | `(ONCRTS)` | Synonym Qualifier | Req | ≤40 字符；肿瘤用 `(ONCRTS)`，临床分类用该工具专属 codelist [IG 第 330 页](../../SDTMIG_v3.4.pdf#page=330) |
| `RSCAT` | Category for Assessment | Char | `(ONCRSCAT)(CCCAT)` | Grouping Qualifier | Exp | 肿瘤用 `(ONCRSCAT)`；临床分类**必须填** `(CCCAT)`；未知填 `UNSPECIFIED` [IG 第 330 页](../../SDTMIG_v3.4.pdf#page=330) |
| `RSSCAT` | Subcategory | Char | | Grouping Qualifier | Perm | `RSCAT` 的进一步细分（非 CDISC CT 管控） [IG 第 330 页](../../SDTMIG_v3.4.pdf#page=330) |

### 3.3 结果类（Result / Variable Qualifier，7 个）

| Variable Name | Variable Label | Type | Controlled Terms / Format | Role | Core | 说明 / 关键约束 |
|---|---|---|---|---|---|---|
| `RSORRES` | Result or Finding in Original Units | Char | | Result Qualifier | Exp | 原始采集结果；**症状性恶化特例**放症状描述文本 [IG 第 330 页](../../SDTMIG_v3.4.pdf#page=330) |
| `RSORRESU` | Original Units | Char | `(UNIT)` | Variable Qualifier | Perm | 原始单位（临床分类引用检查范围时使用；肿瘤应答空） [IG 第 330 页](../../SDTMIG_v3.4.pdf#page=330) |
| `RSSTRESC` | Character Result/Finding in Std Format | Char | `(ONCRSR)` | Result Qualifier | Exp | 肿瘤用 `(ONCRSR)`；临床分类存序数等级或分值字符 [IG 第 330 页](../../SDTMIG_v3.4.pdf#page=330) |
| `RSSTRESN` | Numeric Result/Finding in Standard Units | Num | | Result Qualifier | Perm | 肿瘤应答通常为空；临床分类数值分值填此列 [IG 第 330 页](../../SDTMIG_v3.4.pdf#page=330) |
| `RSSTRESU` | Standard Units | Char | `(UNIT)` | Variable Qualifier | Perm | 标准单位 [IG 第 330 页](../../SDTMIG_v3.4.pdf#page=330) |
| `RSSTAT` | Completion Status | Char | `(ND)` | Record Qualifier | Perm | 评估未执行填 `NOT DONE`（与 `RSORRES` 互斥） [IG 第 330 页](../../SDTMIG_v3.4.pdf#page=330) |
| `RSREASND` | Reason Not Done | Char | | Record Qualifier | Perm | 未执行原因（如 `All target tumors not evaluated`） [IG 第 330 页](../../SDTMIG_v3.4.pdf#page=330) |

### 3.4 方法、评价者与标志（Record / Variable Qualifier，8 个）

| Variable Name | Variable Label | Type | Controlled Terms / Format | Role | Core | 说明 / 关键约束 |
|---|---|---|---|---|---|---|
| `RSNAM` | Vendor Name | Char | | Record Qualifier | Perm | 执行评估的供应商/中心影像机构名称（如 `ACE IMAGING`） [IG 第 330 页](../../SDTMIG_v3.4.pdf#page=330) |
| **`RSMETHOD`** | **Method of Test or Examination** | **Char** | **`(QRSMTHOD)`** | **Record Qualifier** | **Perm** | **⭐ v3.4 新增！** 绑定可扩展 `(QRSMTHOD)`（`C158113`），与 `RSCAT`（标准名）互补 [IG 第 330 页](../../SDTMIG_v3.4.pdf#page=330) |
| `RSLOBXFL` | Last Observation Before Exposure Flag | Char | `(NY)` | Record Qualifier | Perm | `RFXSTDTC` 前最后非缺失记录标 `Y`（临床分类多时点时应包含） [IG 第 330 页](../../SDTMIG_v3.4.pdf#page=330) |
| `RSBLFL` | Baseline Flag | Char | `(NY)` | Record Qualifier | Perm | 仅为向后兼容保留；权威基线在 ADaM [IG 第 330 页](../../SDTMIG_v3.4.pdf#page=330) |
| `RSDRVFL` | Derived Flag | Char | `(NY)` | Record Qualifier | Perm | 申办方操作性派生的记录标 `Y`（肿瘤应答禁交申办方派生结果） [IG 第 330 页](../../SDTMIG_v3.4.pdf#page=330) |
| `RSEVAL` | Evaluator | Char | `(EVAL)` | Record Qualifier | Perm | **肿瘤应答期望必填**（含 IRC 整列禁空）；**临床分类禁止使用！** [IG 第 331 页](../../SDTMIG_v3.4.pdf#page=331) |
| `RSEVALID` | Evaluator Identifier | Char | `(MEDEVAL)` | Variable Qualifier | Perm | 肿瘤应答区分多读片人（`RADIOLOGIST 1/2`、`ADJUDICATOR`）；**临床分类禁止使用！** [IG 第 331 页](../../SDTMIG_v3.4.pdf#page=331) |
| `RSACPTFL` | Accepted Record Flag | Char | `(NY)` | Record Qualifier | Perm | 多独立评审中标出被采纳记录；**严禁申办方自行派生** [IG 第 331 页](../../SDTMIG_v3.4.pdf#page=331) |

### 3.5 访视与相对时间（Timing，18 个）

| Variable Name | Variable Label | Type | Controlled Terms / Format | Role | Core | 说明 / 关键约束 |
|---|---|---|---|---|---|---|
| `VISITNUM` | Visit Number | Num | | Timing | Exp | 临床访视编号 [IG 第 331 页](../../SDTMIG_v3.4.pdf#page=331) |
| `VISIT` | Visit Name | Char | | Timing | Perm | 方案定义访视名称 [IG 第 331 页](../../SDTMIG_v3.4.pdf#page=331) |
| `VISITDY` | Planned Study Day of Visit | Num | | Timing | Perm | 计划访视研究日 [IG 第 331 页](../../SDTMIG_v3.4.pdf#page=331) |
| `TAETORD` | Planned Order of Element within Arm | Num | | Timing | Perm | 评估所属 Element 在 Arm 中的计划顺序 [IG 第 331 页](../../SDTMIG_v3.4.pdf#page=331) |
| `EPOCH` | Epoch | Char | `(EPOCH)` | Timing | Perm | 评估所属试验阶段 [IG 第 331 页](../../SDTMIG_v3.4.pdf#page=331) |
| `RSDTC` | Date/Time of Assessment | Char | ISO 8601 datetime or interval | Timing | Exp | 评估日期时间；基于多日检查的应答可按规则派生（Assump 10） [IG 第 331 页](../../SDTMIG_v3.4.pdf#page=331) |
| `RSDY` | Study Day of Assessment | Num | | Timing | Perm | 相对 `DM.RFSTDTC` 的整数研究日，无第 0 天 [IG 第 331 页](../../SDTMIG_v3.4.pdf#page=331) |
| `RSTPT` | Planned Time Point Name | Char | | Timing | Perm | 计划时间点文本描述 [IG 第 331 页](../../SDTMIG_v3.4.pdf#page=331) |
| `RSTPTNUM` | Planned Time Point Number | Num | | Timing | Perm | 计划时间点数值版 [IG 第 331 页](../../SDTMIG_v3.4.pdf#page=331) |
| `RSELTM` | Planned Elapsed Time from Time Point Ref | Char | ISO 8601 duration | Timing | Perm | 相对 `RSTPTREF` 的计划经过时间（duration） [IG 第 331 页](../../SDTMIG_v3.4.pdf#page=331) |
| `RSTPTREF` | Time Point Reference | Char | | Timing | Perm | 计划时间点参照点 [IG 第 331 页](../../SDTMIG_v3.4.pdf#page=331) |
| `RSRFTDTC` | Date/Time of Reference Time Point | Char | ISO 8601 datetime or interval | Timing | Perm | 参照点实际日期时间 [IG 第 331 页](../../SDTMIG_v3.4.pdf#page=331) |
| `RSEVLINT` | Evaluation Interval | Char | ISO 8601 duration or interval | Timing | Perm | 回顾评估区间（如 `-P2M`） [IG 第 331 页](../../SDTMIG_v3.4.pdf#page=331) |
| `RSEVINTX` | Evaluation Interval Text | Char | | Timing | Perm | 无法用 ISO 表达的评估区间文本（如 `LIFETIME`） [IG 第 331 页](../../SDTMIG_v3.4.pdf#page=331) |
| `RSSTRTPT` | Start Relative to Reference Time Point | Char | `(STENRF)` | Timing | Perm | 起点相对 `RSSTTPT` 关系（如 `AFTER`） [IG 第 331 页](../../SDTMIG_v3.4.pdf#page=331) |
| `RSSTTPT` | Start Reference Time Point | Char | | Timing | Perm | 起点参照点（如 `STUDY TREATMENT DISCONTINUATION`） [IG 第 331 页](../../SDTMIG_v3.4.pdf#page=331) |
| `RSENRTPT` | End Relative to Reference Time Point | Char | `(STENRF)` | Timing | Perm | 终点相对 `RSENTPT` 关系（如 `BEFORE`） [IG 第 332 页](../../SDTMIG_v3.4.pdf#page=332) |
| `RSENTPT` | End Reference Time Point | Char | | Timing | Perm | 终点参照点（如 `SCREEN`） [IG 第 332 页](../../SDTMIG_v3.4.pdf#page=332) |

> [!tip] `RSCAT` vs `RSMETHOD` 区分口诀
> **`RSCAT`** 回答“**依据哪套标准/工具判定的？**”（`RECIST 1.1`、`iRECIST`、`LUGANO`、`ECOG`、`CHILD-PUGH CLASSIFICATION`）；**`RSMETHOD`**（v3.4 新增，`C158113`/`QRSMTHOD`）回答“**用什么检查/评估方法得到本次结果的？**”（如可扩展填入 `CT SCAN`、`MRI` 或量表技术 `VISUAL ANALOG SCALE (100 MM)`）。切忌把 `RECIST 1.1` 写进 `RSMETHOD`！ `CT SCAN`、`MRI` 在 METHOD 中有预置值，在 2026-09-25 的 QRSMTHOD 中未预置。若用于绑定后者的 `RSMETHOD`，按锁定版本核查并在 Define-XML 标明扩展项（`def:ExtendedValue="Yes"`）。 [SDTM CT 2026-09-25 第 1410 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-09-25.pdf#page=1410)

---

## 4. 受控术语摘要

完整 NCI EVS 编码表见 [[CT_肿瘤与疗效_TU_TR_RS]] 与 [TU_TR_RS_CodeLists_IG34.csv](../11_Spec模板库/TU_TR_RS_CodeLists_IG34.csv)。

| 变量 | Codelist Name | NCI Code | Extensible | 代表性提交值 |
|---|---|---|---|---|
| `RSCAT`（肿瘤） | `ONCRSCAT` | `C124298` | Yes | `RECIST 1.1`、`iRECIST`、`LUGANO`、`RANO`、`WHO`、`PROTOCOL DEFINED RESPONSE CRITERIA`、`UNSPECIFIED` |
| `RSCAT`（临床分类） | `CCCAT` | `C118971` | Yes | `ECOG`、`CHILD-PUGH CLASSIFICATION`、`GCS NINDS VERSION`、`NYHA CLASS` |
| `RSTESTCD` / `RSTEST`（肿瘤） | `ONCRTSCD` / `ONCRTS` | `C96782` / `C96781` | Yes | `OVRLRESP`、`TRGRESP`、`NTRGRESP`、`NEWLPROG`、`NEWLIND`、`BESTRESP`、`SYMPTDTR`、`DRCRIND` |
| `RSSTRESC`（肿瘤） | `ONCRSR` | `C96785` | Yes | `CR`、`PR`、`SD`、`PD`、`NE`、`NON-CR/NON-PD`、`iCR`/`iPR`/`iSD`/`iUPD`/`iCPD`、`EQUIVOCAL`/`UNEQUIVOCAL` |
| `RSMETHOD`（v3.4 新增） | `QRSMTHOD` | `C158113` | Yes | `VISUAL ANALOG SCALE (100 MM)` 等（可扩展） |
| `RSEVAL` / `RSEVALID`（肿瘤） | `EVAL` / `MEDEVAL` | `C78735` / `C96777` | Yes | `INVESTIGATOR`、`INDEPENDENT ASSESSOR`；`RADIOLOGIST 1`、`RADIOLOGIST 2`、`ADJUDICATOR` |

---

## 5. 核心 Assumptions 与官方 Examples（两大用例详解）

### 5.1 Disease Response 用例（6.3.9.3.1，11 条 Assumptions，PDF p.332–336）

1. **`ONCRSR` 统一用 `Response` 不用 `Remission`（Assump 2b）**：实体瘤与非实体瘤统一提交 `CR`/`PR` 等，`remission` 仅作同义词。
2. **严禁申办方派生结果入 RS（Assump 3）**：`BESTRESP`（最佳总体应答）**仅在研究者或独立评审直接给出时**才入 RS；申办方从时间序列派生的 BOR/DoR/PFS 必须放 ADaM `ADRS`/`ADTTE`。
3. **跨源数据保留原域 + `RELREC`（Assump 4 & 5）**：支撑应答的实验室指标留在 [[LB_实验室检查]]、影像测量留在 [[TR_肿瘤结果]]，通过 `RSLNKGRP`/`RSLNKID` + `RELREC` 串联。
4. **症状性恶化 `SYMPTDTR` 特例（Assump 5c）**：`RSORRES` 放**症状描述原文**（如 `Pleural Effusion` / `Increased weakness and weight loss`），`RSSTRESC` 放标准应答 **`PD`**，`RSCAT = PROTOCOL DEFINED RESPONSE CRITERIA`。
5. **既往/后续治疗疗效（Assump 6，Ex3）**：标准未知用 `RSCAT = UNSPECIFIED`；用 `RSENRTPT = BEFORE`/`RSENTPT = SCREEN` 表达筛选前、`RSSTRTPT = AFTER`/`RSSTTPT = STUDY TREATMENT DISCONTINUATION` 表达停药后；用 `RSLNKGRP` 链接 `CM.CMLNKGRP` / `PR.PRLNKGRP`。
6. **`RSEVALID`、`RSACPTFL` 与复发指示（Assump 7–9）**：疾病反应中 `RSEVALID` 受 `MEDEVAL`（`C96777`）约束；`RSACPTFL` **不得由申办方派生**；疾病复发评估用 `RSTESTCD = DRCRIND`（`Disease Recurrence Indicator`）。
7. **多日检查允许派生 `RSDTC`（Assump 10）**：当一次总体应答基于不同日期的多个扫描/体检时，允许按项目规则派生 `RSDTC`（如取最晚扫描日）并在 cSDRG 说明。
8. **官方 Example 1–3 要点**：
   - **Ex1（PDF p.334）**：研究者按 RECIST 1.1 在第 6 周评 `PR`（`RSLNKGRP = A2`），第 12 周因胸腔积液症状性恶化（`SYMPTDTR`）按 `PROTOCOL DEFINED RESPONSE CRITERIA` 评 `PD`（`A3`）；
   - **Ex2（PDF p.335）**：独立评审 `ACE IMAGING` / `RADIOLOGIST 1`（`RSACPTFL = Y`）第 6 周发现**可疑新病灶**（`NEWLPROG = EQUIVOCAL`，总体仍 `PR`），第 12 周确认为**明确新病灶**（`UNEQUIVOCAL`，总体 `PD`）；
   - **Ex3（PDF p.336）**：既往化疗/放疗及停药后抗癌治疗的 `BESTRESP` 与 `OVRLRESP`（`CM1`/`CM2`/`PR2`/`CM3` 链接）。*(注：Ex3 Row 3 PDF 原文将 `MINIMAL RESPONSE` 误拼为 `MINIMAL REPSONSE`，正文说明中亦将 `RSLNKGRP` 误印为 `RSPLNKGRP`。)*

### 5.2 Clinical Classifications 用例（6.3.9.3.2，PDF p.336–339）

1. **专属规则（Assump 1–3）**：基于已发表标准输出序数或分类分数（如 ECOG 0–5、Child-Pugh、GCS）；若引用了其他域的数值区间（如“胆红素 2–3 mg/dL”），**原始值留在 LB**，RS 仅放区间字符串与对应分数！
2. **与 FT/QS 共享的 10 条通用 QRS Assumptions**：
   - `RSCAT` 取 `CCCAT`（`C118971`），**版本号**原则上含在 `--CAT` 中（或暂存 `RSGRPID` 并写入 Define-XML Comments）；
   - 小计/总分若在 CRF 上出现或由外部中心给出，按采集值处理（`RSDRVFL` 为空）；若由申办方操作性后台计算，则标 `RSDRVFL = Y`；
   - **⚠️ 铁律（通用 QRS Assumption 8）**：临床分类建模**严禁使用 `RSEVAL` 与 `RSEVALID`**！
   - **官方 Ex1（GCS NINDS VERSION，PDF p.339）**：演示 `GCS0101`–`GCS0104`（含总分 `5`）及混淆因素项 `GCS0105A`–`GCS0105H`，`RSLOBXFL = Y`，`RSEVAL` 留空不适用。

---

## 6. Spec 示例

### 6.1 典型数据集示例（`rs.xpt`：RECIST 1.1 研究者 vs BICR + `RSMETHOD`）

| USUBJID | RSSEQ | RSLNKGRP | RSTESTCD | RSTEST | RSCAT | RSMETHOD | RSORRES | RSSTRESC | RSNAM | RSEVAL | RSEVALID | RSACPTFL | VISITNUM | VISIT | RSDTC | RSDY |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| ABC-001-001 | 1 | | TRGRESP | Target Response | RECIST 1.1 | CT SCAN | PR | PR | | INVESTIGATOR | | | 40 | WEEK 6 | 2024-04-12 | 43 |
| ABC-001-001 | 2 | | NTRGRESP | Non-target Response | RECIST 1.1 | MRI | CR | CR | | INVESTIGATOR | | | 40 | WEEK 6 | 2024-04-12 | 43 |
| ABC-001-001 | 3 | A2 | OVRLRESP | Overall Response | RECIST 1.1 | CT SCAN | PR | PR | | INVESTIGATOR | | | 40 | WEEK 6 | 2024-04-12 | 43 |
| ABC-001-001 | 4 | A2_BICR | OVRLRESP | Overall Response | RECIST 1.1 | CT SCAN | PR | PR | ACE IMAGING | INDEPENDENT ASSESSOR | RADIOLOGIST 1 | Y | 40 | WEEK 6 | 2024-04-12 | 43 |
| ABC-001-001 | 5 | | NEWLPROG | New Lesion Progression | RECIST 1.1 | CT SCAN | UNEQUIVOCAL | UNEQUIVOCAL | | INVESTIGATOR | | | 60 | WEEK 12 | 2024-05-24 | 85 |
| ABC-001-001 | 6 | A3 | OVRLRESP | Overall Response | RECIST 1.1 | CT SCAN | PD | PD | | INVESTIGATOR | | | 60 | WEEK 12 | 2024-05-24 | 85 |

---

## 7. 跨表勾稽与三域联动

- **与 [[TR_肿瘤结果]]**：`TR.TRLNKGRP` = `RS.RSLNKGRP`（`RELREC` 数据集级链接，上例研究者评估组 `A2` 仅对应研究者 `RSSEQ=3` 的 1 条应答，独立评审组应使用独立的 `TR` 测量来源与组号如 `A2_BICR`，切勿把两者的评估共用同一组号直连出 `3×2=6` 对）；`RS.RSMETHOD` 若填写影像方法，须与支撑它的 `TR.TRMETHOD` 一致。
- **与 [[TU_肿瘤识别]]**：通过 `TR` 间接串联；`TU` 的 `TULNKID` 不直接出现于 `RS.OVRLRESP`。
- **与 [[CM_合并用药]] / [[PR_操作与程序]]**：既往/后续抗肿瘤治疗疗效通过 `RSLNKGRP` ↔ `CMLNKGRP`/`PRLNKGRP` 链接并登记 `RELREC`。
- **与 [[LB_实验室检查]]**：多发性骨髓瘤（M 蛋白）、CLL 等需综合实验室值判定应答，以及 Child-Pugh 引用胆红素/白蛋白时，源值留在 LB，用 `RELREC` 链接。
- **与 [[DM_人口学]] / [[SV_受试者访视]] / [[TD_试验疾病评估]] / [[TM_试验疾病里程碑]]**：`RSDY` 依赖 `DM.RFSTDTC`；评估访视计划对齐 TV/TD/TM。

---

## 8. 常见错误、Pinnacle 21 核查与 cSDRG 说明要点

1. **仍按 v3.3 的 45 变量表建 spec**：漏掉了 **v3.4 新增的 `RSMETHOD`**。
2. **把标准名（`RECIST 1.1`）填进 `RSMETHOD`**：标准名归 `RSCAT`，方法归 `RSMETHOD`。
3. **临床分类误填 `RSEVAL` / `RSEVALID`**：违反 QRS 通用 Assumption 8。
4. **肿瘤应答含 BICR 却遗漏研究者行 `RSEVAL = INVESTIGATOR`**，或 `RSEVALID` 有值而 `RSEVAL` 空。
5. **申办方自行派生的 `BESTRESP` 或 `RSACPTFL` 进了 RS**：违反 Assumption 3 / 8a，应在 ADaM 处理。
6. **症状性恶化 `SYMPTDTR` 写反**：把 `PD` 写进 `RSORRES` 丢掉了症状描述原文。
7. **`RSLNKGRP` 无对应 `RELREC` 记录**，或 `RSCAT` 与 `RSTESTCD` 所属 codelist 不匹配。
8. **误加非标准列 `RSRESCAT`**：v3.3 与 v3.4 的 RS 规范表均无此列。
9. **`cSDRG` 必写要点**：分别说明疾病反应与临床分类两类记录的 `RSCAT` 体系、是否使用 `RSMETHOD` 及扩展值、`RSEVAL`/`RSEVALID` 的分用例使用规则、多日扫描下 `RSDTC` 派生法则以及 `RELREC` 链接明细。

---

## 9. v3.4 与 v3.3 差异对照

| 维度 | SDTMIG v3.3 | SDTMIG v3.4 | 迁移影响 |
|---|---|---|---|
| 变量总数 | 45 变量 | **46 变量**（**新增 `RSMETHOD`**，Perm，`C158113`/`QRSMTHOD`） | Spec/数据集/Define 需评估新增 `RSMETHOD` |
| 域级版本号 | 规范表标注版本 | **取消**域级版本号（Appendix E p.453） | Define-XML 更新为 `SDTIGVER = 3.4` / `SDTMVER = 2.0` |
| 子章节结构 | 合并呈现 | 明确拆分为 **6.3.9.3.1 Disease Response** 与 **6.3.9.3.2 Clinical Classifications** | 分别核对两类用例的 CT 与 `RSEVAL` 禁用约束 |
| `RSDTC` 格式 | `ISO 8601` | 细化为 `ISO 8601 datetime or interval` | 更新 Define-XML 声明 |
| 已知勘误 | `RSDRVL` 等 | PDF 仍偶见 `RSPLNKGRP`/`MINIMAL REPSONSE`，按标准 `RSLNKGRP`/`MINIMAL RESPONSE` 实施 | 勿照抄 PDF 笔误 |

---

## 10. IG v3.4 原文页码速查

| 章节 / 内容 | PDF 页码 |
|---|---|
| 6.3.9 QRS Domains 总述（说明 RS 拆分双用例） | p.318 |
| 6.3.9.3 RS Description & Specification（46 变量，含 `RSMETHOD`） | p.329–332 |
| 6.3.9.3.1 Disease Response Use Case Assumptions（1–11） | p.332–334 |
| Disease Response Examples 1–3（SYMPTDTR / BICR EQUIVOCAL / Prior Therapy） | p.334–336 |
| 6.3.9.3.2 Clinical Classifications Use Case & 通用 QRS Assumptions（含禁用 `RSEVAL`） | p.336–339 |
| Clinical Classifications Example 1（GCS NINDS VERSION） | p.339 |

---

## 11. 自测题（8 道，点击展开核对答案）

> [!question]- Q1：SDTMIG v3.4 相比 v3.3，RS 域新增了哪个变量？它的 Role、Core 和绑定 codelist 是什么？
> **答案**：新增了 **`RSMETHOD`**（Label: `Method of Test or Examination`），Role 为 `Record Qualifier`，Core 为 `Perm`，绑定可扩展 codelist **`(QRSMTHOD)`（`C158113`）**。

> [!question]- Q2：`RSCAT` 和 `RSMETHOD` 有什么本质区别？
> **答案**：`RSCAT` 记录**评价标准或工具名称**（如 `RECIST 1.1`、`iRECIST`、`ECOG`、`CHILD-PUGH CLASSIFICATION`）；`RSMETHOD` 记录**检查或评估方法**（如 `CT SCAN`、`MRI` 或量表技术）。两者互补，绝不能把 `RECIST 1.1` 填进 `RSMETHOD`。

> [!question]- Q3：同在 RS 域中，Disease Response 与 Clinical Classifications 对 `RSEVAL`/`RSEVALID` 的规定有何根本不同？
> **答案**：**Disease Response** 中 `RSEVAL` 期望填写（一旦含独立评审，整列不得有空），`RSEVALID` 受 `(MEDEVAL)`（`C96777`）约束；而 **Clinical Classifications**（遵循通用 QRS Assumption 8）**严禁使用 `RSEVAL` 和 `RSEVALID`**。

> [!question]- Q4：为什么在 `ONCRSR`（`C96785`）中没有 `COMPLETE REMISSION`，淋巴瘤研究也要提交 `CR`？
> **答案**：IG v3.4 Assumption 2b 说明，FDA、CDISC 与 NCI-EVS 达成共识：实体瘤的 *response* 与血液瘤的 *remission* 功能同义，统一以 `Response` 作为提交值（`remission` 仅作为同义词）。

> [!question]- Q5：症状性恶化（`SYMPTDTR`）记录的 `RSORRES` 和 `RSSTRESC` 应该分别填什么？
> **答案**：这是官方特例：`RSORRES` 填**症状恶化原文描述**（如 `Pleural Effusion`），`RSSTRESC` 填标准化应答 **`PD`**，`RSCAT` 常用 `PROTOCOL DEFINED RESPONSE CRITERIA`。

> [!question]- Q6：程序员能不能根据受试者所有访视的 `OVRLRESP` 自己算出一条 `BESTRESP`（最佳总体应答）放进 RS？
> **答案**：**不能**。IG v3.4 Assumption 3a 明确规定，只有研究者或独立评审**直接给出**的 `BESTRESP` 才能进入 RS；申办方派生的最佳应答必须在 ADaM `ADRS` 中提供。

> [!question]- Q7：如果一条 RS 总体应答记录基于 3 次不同日期的检查（如胸部 CT 与头颅 MRI 差了 2 天），`RSDTC` 怎么办？
> **答案**：IG v3.4 Disease Response Assumption 10 允许在多日检查场景下**派生 `RSDTC`**（例如按项目规则取最晚关键扫描日），并在 Define-XML 与 cSDRG 中写明派生规则。

> [!question]- Q8：记录既往化疗疗效且不知具体评价标准时，`RSCAT`、`RSENRTPT`/`RSENTPT` 和 `RSLNKGRP` 怎么配合？
> **答案**：`RSCAT = "UNSPECIFIED"`，`RSENRTPT = "BEFORE"`，`RSENTPT = "SCREEN"`，并用 `RSLNKGRP` 与 [[CM_合并用药]] 的 `CMLNKGRP` 取同值并在 [[RELREC_记录关系]] 中声明关联。

---

## 相关笔记

- [[00_SDTM教程总索引]]
- [[CT_肿瘤与疗效_TU_TR_RS]]
- [[TU_肿瘤识别]]
- [[TR_肿瘤结果]]
- [[DM_人口学]]
- [[QS_问卷]]
- [[FT_功能测试]]
- [[LB_实验室检查]]
- [[SV_受试者访视]]
- [[TD_试验疾病评估]]
- [[TM_试验疾病里程碑]]
- [[CM_合并用药]]
- [[PR_操作与程序]]
- [[SUPP_补充限定]]
- [[RELREC_记录关系]]
- [[09_DefineXML与Pinnacle21]]
- [[10_版本差异_v3.3与v3.4]]
