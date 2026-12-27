---
title: TR 肿瘤结果（Tumor/Lesion Results）
tags:
  - SDTM
  - SDTMIG34
  - 发现类
  - TR
  - Spec参考
  - RECIST
category: 发现类域
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
related:
  - "[[00_SDTM教程总索引]]"
  - "[[CT_肿瘤与疗效_TU_TR_RS]]"
  - "[[TU_肿瘤识别]]"
  - "[[RS_疾病反应与临床分类]]"
  - "[[PR_操作与程序]]"
  - "[[SUPP_补充限定]]"
  - "[[RELREC_记录关系]]"
created: 2026-12-06
updated: 2026-12-20
---

# TR 肿瘤结果（Tumor/Lesion Results）

> [!summary] 定位：写 TR Spec 的单点参考手册（无需再翻 IG 3.4）
> - TR 只装“**已经在 [[TU_肿瘤识别]] 里登记过的病灶，在各次评估时量出来多大 / 现在是什么状态**”。它**不装解剖位置**（在 TU），**不装综合疗效判断 CR/PR/SD/PD**（在 [[RS_疾病反应与临床分类]]）。
> - 本文档完整覆盖 **SDTMIG v3.4 Section 6.3.12.2 & 6.3.12.3（PDF 第 350–358 页）** 的全部元数据、**32 个标准变量逐字规范**、**8 条 Assumptions**（含 **`TOO SMALL TO MEASURE` → `5 mm` 官方例外**、**禁止派生未采集汇总项**）、**RECIST 1.1 官方 Ex2 & Ex3（含 BICR 与 `RELREC`）**、**Spec/SAS 实战与 P21/cSDRG 指南**。
> - 配套受控术语库：[[CT_肿瘤与疗效_TU_TR_RS]]（收录 `TRTESTCD`、`TRTEST`、`TRPROPRS`、`MEDEVAL` 等 NCI EVS 编码）。
> - Excel 可直接导入的 Spec 模板：[TR_Variables_IG34.csv](../11_Spec模板库/TR_Variables_IG34.csv)（32 标准变量）｜ [TU_TR_RS_CodeLists_IG34.csv](../11_Spec模板库/TU_TR_RS_CodeLists_IG34.csv)。

分类：发现类域 ｜ 总索引：[[00_SDTM教程总索引]] ｜ 配套码表：[[CT_肿瘤与疗效_TU_TR_RS]] ｜ 相关：[[TU_肿瘤识别]]、[[RS_疾病反应与临床分类]]、[[PR_操作与程序]]、[[SUPP_补充限定]]、[[RELREC_记录关系]]

---

## 1. 定位与边界（放什么 / 不放什么）

TR 属于 **Findings（发现类）** 域，承载对 TU 已识别肿瘤/病灶/感兴趣部位的**定量测量**和/或**定性评估**，支持基线及每次随访的动态跟踪。

| ✅ 放 TR | ❌ 不放 TR（应放哪里） |
|---|---|
| 靶病灶直径/长径/短径/面积/体积（`DIAMETER`/`LDIAM`/`LPERP`/`AREA`/`VOLUME`） | 病灶的位置（肝/肺）、偏侧性、靶/非靶/新病灶身份 → [[TU_肿瘤识别]] |
| 非靶病灶、新病灶及淋巴结的定性状态（`TUMSTATE`：`PRESENT`/`ABSENT`/`EQUIVOCAL`/`UNEQUIVOCAL`） | 靶/非靶/总体疗效判断（CR/PR/SD/PD/NE）→ [[RS_疾病反应与临床分类]] |
| **CRF/BICR 直接采集或传输**的汇总值（`SUMDIAM`、`SUMNLNLD`、`LNSTATE`、`ACNSD`、`PCBSD`、`PCNSD`） | **未采集、需由申办方派生**的 SLD、较基线/最低值变化率 → ADaM `ADTR` |
| 扫描未做/病灶无法评估状态（`TRSTAT = NOT DONE` + `TRREASND`） | 影像检查操作参数/造影剂 → [[PR_操作与程序]]（用 `RELREC` 关联） |
| 介入研究病灶结果（`LESSCIND`、`LESRVIND`） | M 蛋白、ctDNA、PSA 等实验室指标 → [[LB_实验室检查]] |

> [!important] 为什么 TR 里没有 `TRLOC`？
> SDTMIG v3.4 的 TR 规范表**不包含任何 `--LOC` 变量**。多域建模刻意消除冗余：病灶的唯一身份与解剖位置只在 [[TU_肿瘤识别]] 维护，TR 仅通过 `TRLNKID = TU.TULNKID` 引用。若随访表重复存位置，一旦前后录入矛盾就会丧失可溯源性。

---

## 2. 数据集级元数据与物理结构

| 元数据属性 | 标准取值 | 备注 |
|---|---|---|
| Dataset Name | `TR` | 域缩写大写 |
| Filename | `tr.xpt` | SAS Transport V5 文件名 |
| Dataset Label | `Tumor/Lesion Results` | ≤40 字符 |
| Class | `FINDINGS` | 发现类 |
| Structure | `One record per tumor measurement/assessment per visit per subject per assessor` | 每个受试者、每次访视、每个病灶、每个测试项、每个评估者一行 |
| Purpose | `Tabulation` | 制表数据集 |
| Repeating | `Yes` | 同一受试者有多条记录 |
| IsReferenceData | `No` | 受试者级数据 |
| Primary Keys | `STUDYID, USUBJID, TRTESTCD, TREVALID, VISITNUM` | IG §3.2.1（p.19）官方 Keys；项目实务 Natural Key 通常补充 `TRLNKID` 与 `TREVAL` |
| 配套数据集 | `SUPPTR`（`supptr.xpt`）、`RELREC`（`relrec.xpt`） | `RELREC` 声明 TR–TU 与 TR–RS 关系 |
| 标准变量总数 | **32 个** | **Req 6 / Exp 11 / Perm 15**；**Char 26 / Num 6**（`TRSEQ`, `TRSTRESN`, `VISITNUM`, `VISITDY`, `TAETORD`, `TRDY` 为 Num） |
| 版本声明 | `SDTIGVER = 3.4`、`SDTMVER = 2.0` | Define-XML 头声明（v3.4 已取消域级版本号） |

---

## 3. 32 个标准变量逐字规范表（Variables Spec 直接抄）

按 **SDTMIG v3.4 Section 6.3.12.2（PDF 第 350–352 页）** 原文顺序完整收录；模板见 [TR_Variables_IG34.csv](../11_Spec模板库/TR_Variables_IG34.csv)。

### 3.1 标识类（Identifier，9 个）

| Variable Name | Variable Label | Type | Controlled Terms / Format | Role | Core | 说明 / 关键约束 |
|---|---|---|---|---|---|---|
| `STUDYID` | Study Identifier | Char | | Identifier | Req | 研究唯一标识符，全库一致 |
| `DOMAIN` | Domain Abbreviation | Char | `TR` | Identifier | Req | 固定填 `TR` |
| `USUBJID` | Unique Subject Identifier | Char | | Identifier | Req | 全局唯一受试者编号 |
| `TRSEQ` | Sequence Number | Num | | Identifier | Req | 受试者内唯一序号 |
| `TRGRPID` | Group ID | Char | | Identifier | Perm | 组标识（IG Ex2/Ex3 用 `TARGET`、`NON-TARGET`、`NEW`） |
| `TRREFID` | Reference ID | Char | | Identifier | Perm | 内部/外部引用号 |
| `TRSPID` | Sponsor-Defined Identifier | Char | | Identifier | Perm | 申办方自定义编号 |
| `TRLNKID` | Link ID | Char | | Identifier | Exp | **一对一/多对一**链接到 `TU.TULNKID`；**汇总行**（如 `SUMDIAM`）通常为空 |
| `TRLNKGRP` | Link Group | Char | | Identifier | Perm | **分组**链接参与同一次 RS 评估的所有测量记录（如 `A1`/`A2`/`A3`），对应 `RS.RSLNKGRP` |

### 3.2 主题类（Topic / Synonym Qualifier，2 个）

| Variable Name | Variable Label | Type | Controlled Terms / Format | Role | Core | 说明 / 关键约束 |
|---|---|---|---|---|---|---|
| `TRTESTCD` | Tumor/Lesion Assessment Short Name | Char | `(TRTESTCD)` | Topic | Req | ≤8 字符；如 `DIAMETER`、`LDIAM`、`LPERP`、`TUMSTATE`、`SUMDIAM`、`LESSCIND` |
| `TRTEST` | Tumor/Lesion Assessment Test Name | Char | `(TRTEST)` | Synonym Qualifier | Req | ≤40 字符；如 `Diameter`、`Longest Diameter`、`Tumor State`、`Sum of Diameter` |

### 3.3 结果类（Result / Variable Qualifier，7 个）

| Variable Name | Variable Label | Type | Controlled Terms / Format | Role | Core | 说明 / 关键约束 |
|---|---|---|---|---|---|---|
| `TRORRES` | Result or Finding in Original Units | Char | | Result Qualifier | Exp | 原始采集结果；RECIST 例外：`TOO SMALL TO MEASURE` 保留原样并映 `TRSTRESN = 5` |
| `TRORRESU` | Original Units | Char | `(UNIT)` | Variable Qualifier | Exp | 原始单位（如 `mm`、`cm`、`%`）；定性项留空 |
| `TRSTRESC` | Character Result/Finding in Std Format | Char | `(TRPROPRS)` | Result Qualifier | Exp | 标准化字符结果（数值转标准单位字符；定性映射至 `TRPROPRS` `C124309`） |
| `TRSTRESN` | Numeric Result/Finding in Standard Units | Num | | Result Qualifier | Exp | 标准化数值结果（定性项留空） |
| `TRSTRESU` | Standard Units | Char | `(UNIT)` | Variable Qualifier | Exp | `TRSTRESN` 对应的标准单位（如 `mm`、`%`） |
| `TRSTAT` | Completion Status | Char | `(ND)` | Record Qualifier | Perm | 未测量/未做填 `NOT DONE`；与 `TRORRES` 互斥 |
| `TRREASND` | Reason Not Done | Char | | Record Qualifier | Perm | 未做原因（如 `SCAN NOT PERFORMED`、`NOT ASSESSABLE: POOR IMAGEQUALITY`） |

### 3.4 检查限定类（Record / Variable Qualifier，7 个）

| Variable Name | Variable Label | Type | Controlled Terms / Format | Role | Core | 说明 / 关键约束 |
|---|---|---|---|---|---|---|
| `TRNAM` | Laboratory/Vendor Name | Char | | Record Qualifier | Perm | 执行测量的影像中心/供应商名称 |
| `TRMETHOD` | Method Used to Identify the Tumor/Lesion | Char | `(METHOD)` | Record Qualifier | Exp | ⚠️ **官方勘误**：IG v3.4 原文 Label 仍印作 `Identify`，其 Notes 正文为 *measure*；取值如 `CT SCAN`、`MRI`、`PET SCAN` |
| `TRLOBXFL` | Last Observation Before Exposure Flag | Char | `(NY)` | Record Qualifier | Exp | `RFXSTDTC` 前最后一条非缺失记录填 `Y` |
| `TRBLFL` | Baseline Flag | Char | `(NY)` | Record Qualifier | Perm | 仅为向后兼容保留；权威基线在 ADaM |
| `TREVAL` | Evaluator | Char | `(EVAL)` | Record Qualifier | Exp | 评估者角色（`INVESTIGATOR`、`INDEPENDENT ASSESSOR`、`ADJUDICATION COMMITTEE`） |
| `TREVALID` | Evaluator Identifier | Char | `(MEDEVAL)` | Variable Qualifier | Perm | 区分同角色多评价人（如 `RADIOLOGIST 1`）；有值时 `TREVAL` 必填 |
| `TRACPTFL` | Accepted Record Flag | Char | `(NY)` | Record Qualifier | Perm | 被独立评审采纳的记录标 `Y`；**严禁申办方派生** |

### 3.5 访视与时间类（Timing，7 个）

| Variable Name | Variable Label | Type | Controlled Terms / Format | Role | Core | 说明 / 关键约束 |
|---|---|---|---|---|---|---|
| `VISITNUM` | Visit Number | Num | | Timing | Exp | 临床访视编号 |
| `VISIT` | Visit Name | Char | | Timing | Perm | 方案定义访视名称 |
| `VISITDY` | Planned Study Day of Visit | Num | | Timing | Perm | 计划访视日 |
| `TAETORD` | Planned Order of Element within Arm | Num | | Timing | Perm | ⚠️ **官方勘误**：IG PDF p.351 将本行与 `EPOCH` 的 Notes 印反，按本义实现 |
| `EPOCH` | Epoch | Char | `(EPOCH)` | Timing | Perm | 评估所属试验阶段（同上，IG Notes 印反） |
| `TRDTC` | Date/Time of Tumor/Lesion Measurement | Char | ISO 8601 datetime or interval | Timing | Exp | 扫描/影像/体检的实际执行日期（非读片日、非访视日） |
| `TRDY` | Study Day of Tumor/Lesion Measurement | Num | | Timing | Perm | 相对 `DM.RFSTDTC` 的整数研究日，无第 0 天 |

---

## 4. 受控术语摘要

完整 NCI EVS 编码表见 [[CT_肿瘤与疗效_TU_TR_RS]] 与 [TU_TR_RS_CodeLists_IG34.csv](../11_Spec模板库/TU_TR_RS_CodeLists_IG34.csv)。

| 变量 | Codelist Name | NCI Code | Extensible | 代表性提交值 |
|---|---|---|---|---|
| `TRTESTCD` | `TRTESTCD` | `C96779` | Yes | `DIAMETER`、`LDIAM`、`LPERP`、`VOLUME`、`AREA`、`TUMSTATE`、`SUMDIAM`、`SUMNLNLD`、`LNSTATE`、`ACNSD`、`PCBSD`、`PCNSD`、`LESSCIND`、`LESRVIND` |
| `TRTEST` | `TRTEST` | `C96778` | Yes | `Diameter`、`Longest Diameter`、`Longest Perpendicular`、`Tumor State`、`Sum of Diameter` |
| `TRSTRESC` | `TRPROPRS` | `C124309` | Yes | `PRESENT`、`ABSENT`、`EQUIVOCAL`、`UNEQUIVOCAL`、`PATHOLOGICAL`、`NON-PATHOLOGICAL` |
| `TRORRESU` / `TRSTRESU` | `(UNIT)` | — | Yes | `mm`、`cm`、`%`、`mm2`、`mm3` |
| `TRMETHOD` | `METHOD` | `C85492` | Yes | `CT SCAN`、`MRI`、`PET SCAN`、`PHOTOGRAPHY`、`ANGIOGRAPHY` |
| `TREVAL` / `TREVALID` | `EVAL` / `MEDEVAL` | `C78735` / `C96777` | Yes | `INVESTIGATOR`、`INDEPENDENT ASSESSOR`；`RADIOLOGIST 1`、`RADIOLOGIST 2`、`ADJUDICATOR` |

---

## 5. 核心 Assumptions 与官方 Examples（IG v3.4 完整要点）

### 5.1 8 条关键 Assumptions（PDF p.352–353）

1. **`TRLNKID` ↔ `TU.TULNKID`（Assumption 1）**：组织 TU 与 TR 的关系需要建立 `RELREC` 数据集级关联（`ONE` ↔ `MANY`）。
2. **`TRLNKGRP` ↔ `RS.RSLNKGRP`（Assumption 2）**：把参与同一条 RS 应答判断的一组 TR 测量关联起来，同样需要 `RELREC` 数据集级关联。
3. **严禁申办方派生未采集的汇总项（Assumption 3）**：原文明确规定——*"The sponsor should not derive results for any test (e.g., percent change from nadir in sum of diameter) if the result was not collected."* **只有当 CRF 采集、采集系统直接呈现、或外部独立评审（BICR）通过电子数据传输入库时**，才允许在 TR 中出现 `SUMDIAM`、`SUMNLNLD`、`ACNSD`、`PCBSD`、`PCNSD` 等汇总/变化记录；否则一律在 ADaM `ADTR` 计算！
4. **`TOO SMALL TO MEASURE` → `5 mm` 官方例外（Assumption 4）**：RECIST 1.1 规定病灶“太小无法测量”时按 `5 mm` 计算总径。IG 给出单行表达例外（豁免 4.5.1.1 规则；*注：IG 3.4 p.352 原文笔误印作 `4.1.5.1`，实际指 Section `4.5.1.1`*）：

| TRLNKID | TRTESTCD | TRTEST | TRORRES | TRORRESU | TRSTRESC | TRSTRESN | TRSTRESU |
|---|---|---|---|---|---|---|---|
| `T01` | `DIAMETER` | `Diameter` | `TOO SMALL TO MEASURE` | `mm` | `5` | `5` | `mm` |

5. **`TRACPTFL` 与 `TREVALID`（Assumption 5 & 6）**：`TRACPTFL` 只能由独立评审方提供，**严禁申办方派生**；`TREVALID` 必须与 `TREVAL` 成对出现。
6. **影像操作关联 PR 与禁用限定词（Assumption 7 & 8）**：影像操作详情存 [[PR_操作与程序]] 并用 `RELREC` 关联；TR 一般不用 `--POS`、`--BODSYS`、`--ORNRLO`、`--ORNRHI`、`--STNRLO`、`--STNRHI`、`--STNRC`、`--NRIND`、`--XFN`、`--LOINC`、`--SPEC`、`--SPCCND`、`--FAST`、`--TOX`、`--TOXGR`、`--SEV`。

### 5.2 官方 Examples 导读（PDF p.354–358）

- **Example 2（RECIST 1.1 研究者评估，PDF p.355–356）**：
  - 基线（`TRLNKGRP = A1`）记录 `T01`–`T04` 的 `DIAMETER`（含淋巴结 `T03` 短径 `15 mm`）以及 `NT01`–`NT02` 的 `TUMSTATE = PRESENT`；并展示外部采集的 `SUMDIAM = 62`、`SUMNLNLD = 47`；
  - 第 6 周（`A2`）展示 **`T02` = `TOO SMALL TO MEASURE` → `TRSTRESN = 5`**、分裂病灶 `T04.1 = 6 mm` / `T04.2 = 7 mm`，以及 `LNSTATE = PATHOLOGICAL`、`ACNSD = -32`、`PCBSD = -52%`、`PCNSD = -52%`；
  - 第 12 周（`A3`）展示 `T03` 未做扫描（`TRSTAT = NOT DONE`, `TRREASND = SCAN NOT PERFORMED`）及 `T04` 图像质量差不可评估。
  - *(注：PDF p.355 Example 2 的 `TRSEQ` 漏印了 Row 12；Row 27 `NT01` 漏印 `PRESENT`，实际生产不可缺值。)*
- **Example 3（RECIST 1.1 独立评审 BICR，PDF p.356–358）**：
  - 展示 `TRNAM = ACE IMAGING`、`TREVAL = INDEPENDENT ASSESSOR`、`TREVALID = RADIOLOGIST 1`；
  - 展示第 6 周新病灶 `R1-NEW01` 处于 **`EQUIVOCAL`（可疑）**，第 12 周仍 `EQUIVOCAL`，但新出现 `R1-NEW02` 为 **`UNEQUIVOCAL`（明确）**。
  - *(注：PDF p.357 Row 15 `PCBSD` 原文误印 `-50 %` vs `TRSTRESC = -60`，同一行 `TRSTRESN = -50`，与 `TRORRES` 一致；Row 25 `LNSTATE` 原文漏印连字符 `NONPATHOLOGICAL`，正式 CT 为 `NON-PATHOLOGICAL`。)*

---

## 6. Spec / SAS 实战示例

### 6.1 典型三剑客联动片段（`tr.xpt` 关键列，衔接 [[TU_肿瘤识别]] 与 [[RS_疾病反应与临床分类]]）

| USUBJID | TRSEQ | TRGRPID | TRLNKGRP | TRLNKID | TRTESTCD | TRTEST | TRORRES | TRORRESU | TRSTRESC | TRSTRESN | TRSTRESU | TRMETHOD | TREVAL | TRLOBXFL | VISITNUM | VISIT | TRDTC | TRDY |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| ABC-001-001 | 1 | TARGET | A1 | T01 | DIAMETER | Diameter | 30 | mm | 30 | 30 | mm | CT SCAN | INVESTIGATOR | Y | 10 | SCREEN | 2024-02-20 | -10 |
| ABC-001-001 | 2 | TARGET | A1 | T02 | DIAMETER | Diameter | 1.8 | cm | 18 | 18 | mm | CT SCAN | INVESTIGATOR | Y | 10 | SCREEN | 2024-02-20 | -10 |
| ABC-001-001 | 3 | NON-TARGET | A1 | NT01 | TUMSTATE | Tumor State | PRESENT | | PRESENT | | | MRI | INVESTIGATOR | Y | 10 | SCREEN | 2024-02-20 | -10 |
| ABC-001-001 | 4 | TARGET | A2 | T01 | DIAMETER | Diameter | 18 | mm | 18 | 18 | mm | CT SCAN | INVESTIGATOR | | 40 | WEEK 6 | 2024-04-12 | 43 |
| ABC-001-001 | 5 | TARGET | A2 | T02 | DIAMETER | Diameter | TOO SMALL TO MEASURE | mm | 5 | 5 | mm | CT SCAN | INVESTIGATOR | | 40 | WEEK 6 | 2024-04-12 | 43 |
| ABC-001-001 | 6 | NON-TARGET | A2 | NT01 | TUMSTATE | Tumor State | ABSENT | | ABSENT | | | MRI | INVESTIGATOR | | 40 | WEEK 6 | 2024-04-12 | 43 |
| ABC-001-001 | 7 | NEW | A3 | NEW01 | TUMSTATE | Tumor State | UNEQUIVOCAL | | UNEQUIVOCAL | | | CT SCAN | INVESTIGATOR | | 60 | WEEK 12 | 2024-05-24 | 85 |

### 6.2 SAS 核心单位换算与 `TOO SMALL TO MEASURE` 处理骨架

> **实跑核查**　先编译 [[06_日期时间与ISO8601]] §13.2 的 `%calc_sdtm_dy`、`%ig_time` 和 `%ig_pre`。输入按研究和受试者合入 DM.RFSTDTC 和 RFXSTDTC。使用 `tr_final`，输入含病灶链接、评估者及评估者编号，TRSEQ 事先固定。

```sas
/* 目的：处理定量单位换算（cm -> mm）、TSTM 例外及定性状态标准化 */
data work.tr_map;
    length STUDYID $20 DOMAIN $2 USUBJID $40 TRGRPID TRLNKGRP TRLNKID $40
           TRTESTCD $8 TRTEST $40 TRORRES TRSTRESC $200 TRORRESU TRSTRESU $20
           TRSTAT $8 TRREASND $200 TRMETHOD TREVAL $40 TRLOBXFL $1 TRDTC $40;
    set raw_tr;
    %calc_sdtm_dy(dtc=trdtc,outdy=trdy)
    drop rfstdtc;
    /* 输入表须含 STUDYID，保留源研究编号。 */
    DOMAIN  = "TR";

    if upcase(strip(trtestcd)) in ("DIAMETER", "LDIAM", "LPERP") then do;
        if upcase(strip(trorres)) = "TOO SMALL TO MEASURE" then do;
            /* IG v3.4 Assumption 4 官方例外 */
            trstresc = "5";
            trstresn = 5;
            trstresu = "mm";
        end;
        else if not missing(trorres) and missing(trstat) then do;
            _val = input(trorres, ?? best32.);
            if not missing(_val) then do;
                if upcase(strip(trorresu)) = "CM" then do;
                    trstresn = round(_val * 10, 0.01);
                    trstresu = "mm";
                end;
                else do;
                    trstresn = _val;
                    trstresu = strip(trorresu); /* 保留标准大小写，勿盲目 lowcase()，正式工程按单位映射表转换 */
                end;
                trstresc = strip(put(trstresn, best32.));
            end;
            else do;
                call missing(trstresn, trstresu);
                trstresc = upcase(strip(trorres));
            end;
        end;
    end;
    else if upcase(strip(trtestcd)) = "TUMSTATE" then do;
        trstresc = upcase(strip(trorres));
        call missing(trorresu, trstresn, trstresu);
    end;

    /* 状态与结果互斥防御 */
    if upcase(trstat) = "NOT DONE" then call missing(trorres, trorresu, trstresc, trstresn, trstresu);
run;

/* 时间顺序按可比较的时间戳判定。同刻先按方案确定优先级，
   本例用已固定的序号处理并列。并列处理规则应写入元数据。 */
data _tr_cand;
    length trlobxfl $1;
    set work.tr_map;
    call missing(trlobxfl);
    %ig_pre(trdtc,trstresc,_pre)
run;
proc sort data=_tr_cand;
    by studyid usubjid trlnkid trtestcd treval trevalid _pre _obs_dt trseq;
run;
data work.tr_final;
    set _tr_cand;
    by studyid usubjid trlnkid trtestcd treval trevalid _pre;
    if _pre=1 and last._pre then trlobxfl='Y';
    drop _pre _obs_dt rfxstdtc;
run;
proc sort data=work.tr_final;
    by studyid usubjid trseq;
run;
```

---

## 7. 跨表勾稽与三域联动（TU ↔ TR ↔ RS + RELREC）

```text
TU（1 个病灶身份）  ── TULNKID = TRLNKID ──▶  TR（每次访视测量/状态）  ── TRLNKGRP = RSLNKGRP ──▶  RS（综合疗效评估）
```

**经典 `RELREC` 数据集级链接表**：

| STUDYID | RDOMAIN | USUBJID | IDVAR | IDVARVAL | RELTYPE | RELID |
|---|---|---|---|---|---|---|
| ABC | `TU` | | `TULNKID` | | `ONE` | `1` |
| ABC | `TR` | | `TRLNKID` | | `MANY` | `1` |
| ABC | `TR` | | `TRLNKGRP` | | `MANY` | `2` |
| ABC | `RS` | | `RSLNKGRP` | | `ONE` | `2` |

> [!note] 若同一时点 RS 含多条评估项（如 `TRGRESP`、`NTRGRESP`、`OVRLRESP`）共用 `RSLNKGRP`，`RELREC` 中 `TR` 与 `RS` 的 `RELTYPE` 也可均为 `MANY` 或仅在 `OVRLRESP` 挂接 `RSLNKGRP`（全研究统一，并在 cSDRG 声明）。  
> **联表验收提醒**：上表 `ABC-001-001` 的 `A2` 有 3 条**研究者** `TR` 记录，与 `RS` 中研究者评估的 `A2`（1 行）直连得到 **3 对**（满足 `MANY` ↔ `ONE`）；独立评审（BICR）须拥有独立的测量来源与组号（如 `A2_BICR`），切勿与研究者共用 `A2` 造成 `3×2=6` 对错配。

---

## 8. 常见错误、Pinnacle 21 核查与 cSDRG 说明要点

1. **自建 `TRLOC` / `TRLAT`**：TR 标准表无解剖位置变量，P21 报非标准变量；位置只放 TU。
2. **申办方自行派生 `SUMDIAM` / `PCBSD` / `PCNSD` 入 TR**：违反 Assumption 3；仅限 CRF 采集或外部传输（如 BICR 数据包），其余放 ADaM `ADTR`。
3. **孤儿 `TRLNKID`**：TR 中出现 TU 不存在的病灶 ID（最常见原因是新病灶漏写 TU 或分裂病灶改了父 ID）。
4. **单位漏换算或大小写错误**：`TRORRES = 1.8 cm` 而 `TRSTRESN = 1.8 mm`（漏 ×10）；或 `TRORRESU` 填 `CM`、`millimeters`。
5. **`TOO SMALL TO MEASURE` 被直接置空 `TRSTRESN`**：漏用 Assumption 4 例外映射 `5 mm`。
6. **`TRSTAT = NOT DONE` 却同时有结果**，或未测量的靶病灶直接删行导致无法与基线配对。
7. **`TRDTC` 误用读片日**、**`TRDY` 出现 0**、**含 BICR 时 `TREVAL` 出现空值**、**申办方自填 `TRACPTFL`**。
8. **`cSDRG` 必写要点**：说明 `TRTESTCD` 选用了 `DIAMETER` 还是 `LDIAM`/`LPERP`；若含 `SUMDIAM`/`PCBSD` 等汇总行，明确其来源是 CRF/BICR 而非申办方派生；解释 `TOO SMALL TO MEASURE` → `5 mm` 规则及 IG v3.4 PDF 中 `TRMETHOD` 标签/Notes 与 `TAETORD`/`EPOCH` Notes 勘误。

---

## 9. v3.4 与 v3.3 差异对照

| 维度 | SDTMIG v3.3 | SDTMIG v3.4 | 迁移影响 |
|---|---|---|---|
| 变量数与结构 | 32 变量，一测量一行 | 同左（32 变量，无新增/删除） | 无结构变动 |
| 域级版本号 | 规范表标注 Version 1.0 | **取消**域级版本号（Appendix E p.453） | Define-XML 更新为 `SDTIGVER = 3.4` / `SDTMVER = 2.0` |
| 受控术语 | 旧版 CT | `(TRTESTCD)`/`(TRTEST)`/`(TRPROPRS)`/`(MEDEVAL)` 更新 | 核对 `TRPROPRS`（`C124309`）等最新提交值 |
| 时间格式粒度 | `ISO 8601` | 细化为 `ISO 8601 datetime or interval` | 更新 Define-XML 声明 |

---

## 10. IG v3.4 原文页码速查

| 章节 / 内容 | PDF 页码 |
|---|---|
| 6.3.12.2 TR Description & Specification（32 变量） | p.350–352 |
| TR Assumptions 1–8（含 TSTM → 5mm 例外 / 禁派生未采集项） | p.352–353 |
| 6.3.12.3 Example 2（RECIST 1.1 研究者 TR + RELREC） | p.354–356 |
| 6.3.12.3 Example 3（RECIST 1.1 BICR TR + RELREC） | p.356–358 |

---

## 11. 自测题（6 道，点击展开核对答案）

> [!question]- Q1：为什么 TR 数据集中不应该出现 `TRLOC` 变量？
> **答案**：SDTM 多域模型刻意去重。病灶的解剖位置（`TULOC`/`TULAT`/`TUDIR`/`TUPORTOT`）仅在 [[TU_肿瘤识别]] 维护一次，TR 通过 `TRLNKID = TU.TULNKID` 关联引用，避免同一病灶跨访视录入位置不一致。

> [!question]- Q2：什么情况下 `SUMDIAM`、`PCBSD`、`PCNSD` 等汇总/变化记录可以放入 TR？什么情况下不行？
> **答案**：依据 IG v3.4 Assumption 3，**只有当这些数据在 CRF 上直接采集、由采集系统呈现、或由外部独立评审（BICR）传输提供时**，才允许放入 TR；若原始数据未提供、需要申办方自行计算，则**禁止派生入 TR**，应放入 ADaM `ADTR`。

> [!question]- Q3：RECIST 1.1 中若某靶病灶“太小无法测量”（`TOO SMALL TO MEASURE`），在 TR 中如何标准化？
> **答案**：依据 IG v3.4 Assumption 4（4.5.1.1 规则的官方例外；*注：IG 3.4 p.352 原文笔误印作 `4.1.5.1`，实际指 Section `4.5.1.1`*），在同一行保留 `TRORRES = "TOO SMALL TO MEASURE"`、`TRORRESU = "mm"`，同时将 `TRSTRESC = "5"`、`TRSTRESN = 5`、`TRSTRESU = "mm"`。

> [!question]- Q4：IG v3.4 TR 规范表中，`TRMETHOD`、`TAETORD`、`EPOCH` 有什么已知的排版勘误？
> **答案**：① `TRMETHOD` 的 Variable Label 原文仍误印为 `Method Used to Identify the Tumor/Lesion`（其 CDISC Notes 才准确写成 *measure*）；② PDF p.351 将 `TAETORD` 与 `EPOCH` 两行的 CDISC Notes 相互印反了，编程须按变量本义实现。

> [!question]- Q5：如果某随访时点靶病灶 `T03` 因未做 MRI 而缺失测量，应该删除该行还是保留？
> **答案**：**必须保留该行**，将 `TRORRES`/`TRSTRESC`/`TRSTRESN` 留空，并填 `TRSTAT = NOT DONE`、`TRREASND = SCAN NOT PERFORMED`，以保持与基线病灶配对完整。

> [!question]- Q6：在 `RELREC` 中，TU 与 TR、TR 与 RS 的数据集级关联分别用哪对变量？
> **答案**：TU ↔ TR 使用 `TU.TULNKID` ↔ `TR.TRLNKID`（`ONE` ↔ `MANY`）；TR ↔ RS 使用 `TR.TRLNKGRP` ↔ `RS.RSLNKGRP`（`MANY` ↔ `ONE` 或 `MANY` ↔ `MANY`，视 RS 侧记录粒度而定）。

---

## 相关笔记

- [[00_SDTM教程总索引]]
- [[CT_肿瘤与疗效_TU_TR_RS]]
- [[TU_肿瘤识别]]
- [[RS_疾病反应与临床分类]]
- [[DM_人口学]]
- [[SV_受试者访视]]
- [[PR_操作与程序]]
- [[LB_实验室检查]]
- [[SUPP_补充限定]]
- [[RELREC_记录关系]]
- [[09_DefineXML与Pinnacle21]]
- [[10_版本差异_v3.3与v3.4]]
