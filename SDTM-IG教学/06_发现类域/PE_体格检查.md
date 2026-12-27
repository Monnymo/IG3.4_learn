---
title: PE 体格检查（Physical Examination）
tags:
  - SDTM
  - SDTMIG34
  - 发现类
  - PE
  - Spec参考
category: 发现类域
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
related:
  - "[[00_SDTM教程总索引]]"
  - "[[CT_VS_EG_PE_体征心电体格]]"
  - "[[VS_生命体征]]"
  - "[[LB_实验室检查]]"
  - "[[MH_病史]]"
  - "[[AE_不良事件]]"
  - "[[PR_操作与程序]]"
  - "[[SUPP_补充限定]]"
  - "[[RELREC_记录关系]]"
created: 2026-12-06
updated: 2026-12-20
---

# PE 体格检查（Physical Examination）

> [!summary] 定位：写 PE Spec 的单点参考手册（无需再翻 IG 3.4）
> - PE 装的是**全身体格检查（general physical examination）**通过视、触、叩、听得到的宏观结论（按体系统逐项记录 `NORMAL` / 异常描述 / `NOT DONE`）。
> - 本文档完整收录 **SDTMIG v3.4 Section 6.3.8（PDF 第 315–318 页）** 全部元数据、**30 个标准变量逐字规范**、**顶部两大官方声明（`--MODIFY`/`--BODSYS` 趋势 & CDASH Best Practice）**、**3 条 Assumptions**、**官方案例 Example 1**、**Spec/SAS 实战与 P21/cSDRG 核查对照**。
> - 配套受控术语库：[[CT_VS_EG_PE_体征心电体格]]（常用体系统 `PETESTCD`/`PETEST`、`METHOD`/`LOC`/`LAT`）。
> - Excel 可直接导入的 Spec 模板：[PE_Variables_IG34.csv](../11_Spec模板库/PE_Variables_IG34.csv)（30 标准变量）｜ [VS_EG_PE_CodeLists_IG34.csv](../11_Spec模板库/VS_EG_PE_CodeLists_IG34.csv)。

分类：发现类域 ｜ 总索引：[[00_SDTM教程总索引]] ｜ 配套码表：[[CT_VS_EG_PE_体征心电体格]] ｜ 相关：[[VS_生命体征]]、[[MH_病史]]、[[AE_不良事件]]、[[PR_操作与程序]]、[[SUPP_补充限定]]

---

## 1. 用途、CDASH 最佳实践与域边界

> [!warning] SDTMIG v3.4 Section 6.3.8 顶部两大官方声明（PDF p.315）
> 1. **未来版本拟弃用/限制**：`--MODIFY` 正被考虑在下一版中弃用；`--BODSYS` 正被考虑限制仅用于非临床研究（SEND）。
> 2. **CDASH Best Practice 替代路线**：在现代临床试验中，越来越多的项目**不再用 `PE` 域存放异常发现**——基线/筛选期已存在的异常直接进 **[[MH_病史]]**，基线后新发或加重的异常直接进 **[[AE_不良事件]]**（或 [[CE_临床事件]]），而“体格检查是否执行、检查日期”记录在 **[[PR_操作与程序]]** 中！**两种路线选其一，须在方案与 cSDRG 中明确声明。**

| ✅ 放 PE（传统按体系统路线） | ❌ 不放 PE（应放哪里） |
|---|---|
| 全身体检各体系统的正常（`NORMAL`）/异常描述/未查（`NOT DONE`） | 身高、体重、血压、脉搏、体温、呼吸 → [[VS_生命体征]] |
| 整份体格检查合并为一条结论（`PETESTCD = PHYSEXAM`） | 血常规、生化、尿常规 → [[LB_实验室检查]] |
| 同一体系统内多处异常（拆多行，用 `PESPID` 区分） | 心电图测量与判读 → [[EG_心电图检查]] |
| 异常的部位（`PELOC`）、侧别（`PELAT`）、手法（`PEMETHOD`） | 治疗靶器官专项检查 → [[OE_眼科检查]] / [[CV_心血管系统发现]] / [[NV_神经系统发现]] / [[RE_呼吸系统发现]] / [[RP_生殖系统发现]] |
| | 临床意义判断（**PE 无标准 `PECLSIG` 变量！**） → **`SUPPPE`**（`QNAM = PECLSIG`） |
| | 入组前既往疾病/基线后达标 AE（采用 CDASH 路线时） → [[MH_病史]] / [[AE_不良事件]] |

---

## 2. 数据集级元数据与物理结构（Datasets Spec 直接抄）

| 元数据属性 | 标准取值 | 备注 |
|---|---|---|
| Dataset Name | `PE` | 域缩写大写 |
| Filename | `pe.xpt` | SAS Transport V5 小写 |
| Dataset Label | `Physical Examination` | ≤40 字符 |
| Class | `FINDINGS` | 发现类 |
| Structure | `One record per body system or abnormality per visit per subject` | 每受试者 × 每访视 × 每体系统或每异常一行 |
| Purpose | `Tabulation` | 制表数据集 |
| Repeating | `Yes` | 同一受试者多行 |
| IsReferenceData | `No` | 受试者级数据 |
| Primary Keys | `STUDYID, USUBJID, PETESTCD, VISITNUM` | IG §3.2.1（p.19）官方 Keys；同访视同体系统多条异常可用 `PESPID`/`PESEQ` 唯一区分 |
| 配套数据集 | `SUPPPE`（`supppe.xpt`） | 存 `PECLSIG` 等非标补充字段 |
| 标准变量总数 | **30 个** | **Req 6 / Exp 4 / Perm 20**；**Char 25 / Num 5**（`PESEQ, VISITNUM, VISITDY, TAETORD, PEDY`） |

> [!warning] PE 没有 `PECLSIG` 也没有 `PEALL`！
> 逐字核对 IG 3.4 `PE` 规范表（PDF p.316–317）：
> - **`PECLSIG` 不是 PE 标准变量**（VS 和 EG 有 `--CLSIG`，但 PE 规范表未纳入）。若 CRF 收集了体格检查临床意义，应放入 **`SUPPPE`**（`QNAM = PECLSIG`、`QLABEL = Clinically Significant`、`QVAL = Y/N`、`IDVAR = PESEQ`）。
> - **`PEALL` 不是 PE 标准变量**。若整份体格检查合并为一条记录提交，IG 原文规定使用 **`PETESTCD = "PHYSEXAM"`**、**`PETEST = "Physical Examination"`**。

---

## 3. 30 个标准变量全量规范表（Variables Spec 直接抄）

> Excel 直接复制粘贴：[PE_Variables_IG34.csv](../11_Spec模板库/PE_Variables_IG34.csv)（UTF-8 with BOM，30 标准变量）。

| # | Variable Name | 官方 Variable Label | Type | CT / Codelist / Format¹ | Role | Core | Spec 常用 Origin | 中文释义与 CDISC Notes 核实细则 |
|---:|---|---|---|---|---|---|---|---|
| 1 | `STUDYID` | Study Identifier | Char | — | Identifier | **Req** | Protocol | 研究唯一编号；全库一致。 |
| 2 | `DOMAIN` | Domain Abbreviation | Char | `PE` | Identifier | **Req** | Assigned | 固定填 `"PE"`。 |
| 3 | `USUBJID` | Unique Subject Identifier | Char | — | Identifier | **Req** | Derived | 全局唯一受试者编号；须与 [[DM_人口学]] 一致。 |
| 4 | `PESEQ` | Sequence Number | **Num** | — | Identifier | **Req** | Derived | 受试者内唯一序号。 |
| 5 | `PEGRPID` | Group ID | Char | — | Identifier | Perm | Derived / Assigned | 关联同一组相关记录。 |
| 6 | `PESPID` | Sponsor-Defined Identifier | Char | — | Identifier | Perm | CRF / Assigned | 申办方自定义号（如 CRF 行号，区分同体系统多条异常）。 |
| 7 | `PETESTCD` | Body System Examined Short Name | Char | `*` | **Topic** | **Req** | CRF / Assigned | ≤8 字符（无固定官方 Codelist）；如 `HEAD`/`ENT`/`SKIN`；整份合并填 **`PHYSEXAM`**。 |
| 8 | `PETEST` | Body System Examined | Char | `*` | Synonym Qualifier | **Req** | CRF / Assigned | ≤40 字符；如 `Head`/`Ear/Nose/Throat`；整份合并填 **`Physical Examination`**。 |
| 9 | `PEMODIFY` | Modified Reported Term | Char | — | Synonym Qualifier | Perm | Assigned | 为编码目的改写的 `PEORRES`。⚠️ 未来拟弃用。 |
| 10 | `PECAT` | Category for Examination | Char | `*` | Grouping Qualifier | Perm | Assigned / CRF | 检查大类，如 `GENERAL`。 |
| 11 | `PESCAT` | Subcategory for Examination | Char | `*` | Grouping Qualifier | Perm | Assigned / CRF | 对 `PECAT` 的进一步细分。 |
| 12 | `PEBODSYS` | Body System or Organ Class | Char | — | Record Qualifier | Perm | Derived / MedDRA | 编码后异常所属 **MedDRA SOC**。⚠️ 未来拟限非临床使用。 |
| 13 | `PEORRES` | Verbatim Examination Finding | Char | — | Result Qualifier | Exp | CRF | 异常原始描述；**无异常固定填 `NORMAL`**；未查须空且 `PESTAT = NOT DONE`。 |
| 14 | `PEORRESU` | Original Units | Char | `(UNIT)` | Variable Qualifier | Perm | CRF | 原始单位（`C71620`）；定性体检多为空。 |
| 15 | `PESTRESC` | Character Result/Finding in Std Format | Char | — | Result Qualifier | Exp | Derived / MedDRA | 有发现填词典 PT 或复制 `PEORRES`；正常填 `NORMAL`；**`PEORRES` 为空时 `PESTRESC` 必空**。 |
| 16 | `PESTAT` | Completion Status | Char | `(ND)` | Record Qualifier | Perm | CRF | 未查填 `NOT DONE`；有结果时必空。 |
| 17 | `PEREASND` | Reason Not Examined | Char | — | Record Qualifier | Perm | CRF | 未查原因，与 `PESTAT = NOT DONE` 配套。 |
| 18 | `PELOC` | Location of Physical Exam Finding | Char | `(LOC)` | Record Qualifier | Perm | CRF | 解剖部位（`C74456`），如 `FACE`/`HANDS`/`ARM`。 |
| 19 | `PELAT` | Laterality | Char | `(LAT)` | **Variable Qualifier** | Perm | CRF | 偏侧性（`C99073`）：`RIGHT`/`LEFT`/`BILATERAL`。⚠️ **PE 中 Role 为 `Variable Qualifier`（与 VS 不同）**。 |
| 20 | `PEMETHOD` | Method of Test or Examination | Char | `(METHOD)` | Record Qualifier | Perm | CRF | 手法（`C85492`）：`PALPATION`/`PERCUSSION`/`AUSCULTATION` 等。 |
| 21 | `PELOBXFL` | Last Observation Before Exposure Flag | Char | `(NY)` | Record Qualifier | **Perm** | Derived | `RFXSTDTC` 前最后一条非缺失结果标 `Y`。⚠️ **PE 中 Core 为 `Perm`（VS/EG 为 `Exp`）**。 |
| 22 | `PEBLFL` | Baseline Flag | Char | `(NY)` | Record Qualifier | Perm | Derived | 向后兼容保留（`Y`/空）；权威基线在 ADaM。 |
| 23 | `PEEVAL` | Evaluator | Char | `(EVAL)` | Record Qualifier | Perm | CRF | 主观评估者角色（`C78735`），如 `INVESTIGATOR`。 |
| 24 | `VISITNUM` | Visit Number | **Num** | — | Timing | Exp | Assigned / CRF | 访视数值编号，须与 [[SV_受试者访视]]/[[TV_试验访视]] 对齐。 |
| 25 | `VISIT` | Visit Name | Char | — | Timing | Perm | Assigned / CRF | 访视名称。 |
| 26 | `VISITDY` | Planned Study Day of Visit | **Num** | — | Timing | Perm | Assigned | 计划访视日（整数）。 |
| 27 | `TAETORD` | Planned Order of Element within Arm | **Num** | — | Timing | Perm | Derived | 评估所属元素在臂内的计划顺序。 |
| 28 | `EPOCH` | Epoch | Char | `(EPOCH)` | Timing | Perm | Derived | 试验阶段（`C99079`）。 |
| 29 | `PEDTC` | Date/Time of Examination | Char | `ISO 8601 datetime or interval` | Timing | Exp | CRF | 体检日期时间（ISO 8601）；仅有日期时不补 `T00:00`。 |
| 30 | `PEDY` | Study Day of Examination | **Num** | — | Timing | Perm | Derived | 研究日（整数，无第 0 天，基于 `DM.RFSTDTC`）。 |

---

## 4. 受控术语（CT）要点与速查链接

详见 [[CT_VS_EG_PE_体征心电体格]] 及 [VS_EG_PE_CodeLists_IG34.csv](../11_Spec模板库/VS_EG_PE_CodeLists_IG34.csv)：

- **`PETESTCD`/`PETEST`**：IG 标 `*`，**无单一强制 NCI Codelist**（NCIt `C83362` 为概念词）；常用 `PHYSEXAM`、`GENAPP`、`HEAD`、`EYES`、`ENT`、`HEENT`、`NECK`、`SKIN`、`LYMPHNOD`、`HEART`、`LUNGS`、`CHEST`、`ABDOMEN`、`MUSCSKEL`、`EXTREM`（⚠️ **勿写 `EXTREMITIES`，11 字符超长！**）、`NEURO`、`RECTAL`、`GENITO`。
- **`(METHOD)` `C85492`**：`PALPATION`、`PERCUSSION`、`AUSCULTATION`、`VISUAL INSPECTION`（核对锁定 CT）。
- **`(LOC)` `C74456` / `(LAT)` `C99073` / `(ND)` `C66789` / `(NY)` `C66742` / `(EVAL)` `C78735` / `(EPOCH)` `C99079`**。

---

## 5. IG 3.4 官方 3 条 Assumptions 精讲（PDF p.317）

| 编号 | 主题 | 核心规则与 Spec 落地要求 |
|---|---|---|
| **1 / 1.a / 1.b** | 全身体检 vs 靶器官专项 | PE 记录视/触/叩/听的宏观全身体检结论。**1.a**：针对治疗领域的专项系统检查应放对应专项域（心血管→[[CV_心血管系统发现]]、眼科→[[OE_眼科检查]]、生殖→[[RP_生殖系统发现]]）。**1.b**：采集指引参考 CDASHIG Section 8.3.11。 |
| **2** | 异常发现编码 | 作为 PE 发现收集时，原始词放 `PEORRES`、编码词（PT）放 `PESTRESC`；若作为病史或 AE 收集，分别放 `MHTERM`/`MHDECOD` 或 `AETERM`/`AEDECOD`。 |
| **3** | 一般不用的限定词 | 可按需追加其他 Identifiers、Timing 或 Findings 通用限定词，但**一般不使用**：`--XFN`、`--NAM`、`--LOINC`、`--FAST`、`--TOX`、`--TOXGR`。 |

---

## 6. IG 3.4 官方案例 Example 1 全 6 行（PDF p.318）

> [!note] 原文小笔误修正
> IG 3.4 PDF p.318 Row 3–5 的 `PEBODSYS` 少印了末尾 `s`（`Skin and subcutaneous tissue disorder`），实际标准 **MedDRA SOC** 应为复数 **`Skin and subcutaneous tissue disorders`**。

| Row | PESEQ | PESPID | PETESTCD | PETEST | PELOC | PELAT | PEBODSYS | PEORRES | PESTRESC | VISITNUM | VISIT | VISITDY | PEDTC | PEDY |
|---:|---:|---:|---|---|---|---|---|---|---|---:|---|---:|---|---:|
| 1 | 1 | | `HEAD` | Head | | | | `NORMAL` | `NORMAL` | -1 | BASELINE | -1 | 1999-06-06 | -3 |
| 2 | 2 | | `ENT` | Ear/Nose/Throat | | | | `NORMAL` | `NORMAL` | -1 | BASELINE | -1 | 1999-06-06 | -3 |
| 3 | 3 | 1 | `SKIN` | Skin | `FACE` | | Skin and subcutaneous tissue disorders | `ACNE` | `Acne` | -1 | BASELINE | -1 | 1999-06-06 | -3 |
| 4 | 4 | 2 | `SKIN` | Skin | `HANDS` | | Skin and subcutaneous tissue disorders | `DERMATITIS` | `Dermatitis` | -1 | BASELINE | -1 | 1999-06-06 | -3 |
| 5 | 5 | 3 | `SKIN` | Skin | `ARM` | `LEFT` | Skin and subcutaneous tissue disorders | `SKIN RASH` | `Rash` | -1 | BASELINE | -1 | 1999-06-06 | -3 |
| 6 | 6 | | `HEART` | Heart | | | | `NORMAL` | `NORMAL` | -1 | BASELINE | -1 | 1999-06-06 | -3 |

*(临床实践中若某系统未查，另建 1 行：`PEORRES = ""`、`PESTRESC = ""`、`PESTAT = "NOT DONE"`、`PEREASND = "SUBJECT REFUSED"`。)*

---

## 7. Spec 撰写与 SAS 编程派生实战

```sas
/* raw_pe 已合入受试者的 RFSTDTC，并包含原始状态、异常描述及编码列。 */
data pe_pre pe_review;
    length pestat $8 pereasnd peorres pestresc pebodsys $200;
    set raw_pe;
    call missing(pedy);
/* 1. PEORRES 三态处理与 PESTRESC 同步规则 */
if upcase(strip(pe_status)) = 'NOT DONE' then do;
    pestat   = 'NOT DONE';
    pereasnd = upcase(strip(raw_reason));
    call missing(peorres, pestresc, pebodsys);
end;
else if upcase(strip(pe_status)) = 'NORMAL' then do;
    peorres  = 'NORMAL';
    pestresc = 'NORMAL';
    call missing(pestat, pereasnd, pebodsys);
end;
else do;
    /* 异常发现：原始文本 -> peorres；MedDRA 编码 PT -> pestresc（未编码则复制 peorres） */
    peorres  = upcase(strip(raw_abnorm));
    pestresc = coalescec(strip(meddra_pt), peorres);
    pebodsys = strip(meddra_soc);
    call missing(pestat, pereasnd);
end;

/* 2. 硬性校验：PEORRES 空则 PESTRESC 必空 */
if missing(peorres) then do;
    if not missing(pebodsys) or not missing(pestresc) then do;
        put 'WARNING: 无原文但有编码，保留该行并核实来源。' usubjid=;
        output pe_review;
        delete;
    end;
    call missing(pestresc,pebodsys);
end;

/* 3. 研究日 PEDY（无第 0 天） */
if index(strip(pedtc), '/') = 0 and prxmatch('/^\d{4}-\d{2}-\d{2}(T\d{2}(:\d{2}(:\d{2}(\.\d+)?)?)?(Z|[+-]\d{2}:\d{2})?)?$/', strip(pedtc)) and index(strip(rfstdtc), '/') = 0 and prxmatch('/^\d{4}-\d{2}-\d{2}(T\d{2}(:\d{2}(:\d{2}(\.\d+)?)?)?(Z|[+-]\d{2}:\d{2})?)?$/', strip(rfstdtc)) then do;
    _pedt = input(substr(strip(pedtc), 1, 10), ?? yymmdd10.);
    _rfdt = input(substr(strip(rfstdtc), 1, 10), ?? yymmdd10.);
    if not missing(_pedt) and not missing(_rfdt) then
        pedy = _pedt - _rfdt + (_pedt >= _rfdt);
end;
output pe_pre;
drop _pedt _rfdt;
run;
```

**`SUPPPE` 临床意义映射模板（当 CRF 采集了 `PECLSIG` 时）**：
- `STUDYID`、`RDOMAIN = "PE"`、`USUBJID`、`IDVAR = "PESEQ"`、`IDVARVAL = strip(put(peseq, best.))`
- `QNAM = "PECLSIG"`、`QLABEL = "Clinically Significant"`、`QVAL = "Y"` 或 `"N"`、`QORIG = "CRF"`

---

## 8. 跨表一致性勾稽矩阵

| 关联域 | 关键勾稽规则（QC 必查） |
|---|---|
| [[DM_人口学]] | `PE.USUBJID ⊆ DM.USUBJID`；`PEDY` 依赖 `DM.RFSTDTC`。 |
| [[VS_生命体征]] | 身高/体重/血压/体温/脉搏均在 VS，不出现在 PE。 |
| [[MH_病史]] / [[AE_不良事件]] | 如采用 **CDASH Best Practice** 路线，确认异常在 MH/AE 中无遗漏；如双报，用 [[RELREC_记录关系]] 关联避免重复计数。 |
| [[PR_操作与程序]] | 采用 CDASH Best Practice 时，体检是否完成与日期在 `PR`（`PRTRT = PHYSICAL EXAMINATION`）。 |
| [[SUPP_补充限定]]（`SUPPPE`） | `PECLSIG`、`IDVAR = PESEQ`、`IDVARVAL` 须存在于 `PE.PESEQ`。 |
| 专项系统域 | 心血管 [[CV_心血管系统发现]]、眼科 [[OE_眼科检查]]、呼吸 [[RE_呼吸系统发现]]、神经 [[NV_神经系统发现]] 等不混入 PE。 |

---

## 9. 常见错误、Pinnacle 21 核查对照与 cSDRG 模板

| 检查点（编号与级别以目标 P21 规则库为准） | 触发原因 | 修复方式 / cSDRG 话术 |
|---|---|---|
| 变量长度超限 | `PETESTCD = "EXTREMITIES"`（11 字符！） | 缩为 **`EXTREM`**（≤8 字符） |
| `PESTRESC` 缺失或空（`SD0057` 仅检查 Exp 缺列，行值另查） | 未将 `PEORRES` 复制/编码至 `PESTRESC` | `PESTRESC` 是 `Exp`；未编码则复制 `PEORRES` |
| `PEORRES` 空但 `PESTRESC` 非空 | 违背 IG 硬规则 | 两者同步置空 |
| 正常写成 `WNL`/`NEGATIVE`/`未见异常` | 不符合 IG Notes | 固定统一填 **`NORMAL`** |
| `PESTAT = NOT DONE` 仍有结果或填 `NORMAL` | 逻辑矛盾 | 未查时 `PEORRES`/`PESTRESC` 必空 |
| `PE` 里强行添加 `PECLSIG` 或 `PEALL` 列 | 误以为是标准变量 | `PECLSIG` 移入 `SUPPPE`；合并一行用 `PETESTCD = PHYSEXAM` |
| `PELOC` 写 `LEFT ARM` | 未拆侧别 | 拆为 `PELOC = ARM` + `PELAT = LEFT` |
| 变量元数据检查点（`PELAT` Role 误写；具体规则号以目标 P21 规则库为准） | 误照抄 VS 的 Role | PE 中 `PELAT` Role 为 **`Variable Qualifier`** |

**cSDRG 说明模板（`PE` 路线声明）**：
> *"Physical examination data were collected by body system and submitted in the PE domain per SDTMIG v3.4 Section 6.3.8. Clinical significance assessments collected on the CRF were stored in SUPPPE (QNAM='PECLSIG'). Sponsor-defined PETESTCD/PETEST terms are documented in Define-XML."*

---

## 10. SDTMIG v3.4 vs v3.3 差异清单

| 变更项 | SDTMIG v3.3 | SDTMIG v3.4 | Spec 升级动作 |
|---|---|---|---|
| 变量数与结构 | 30 个变量；`STUDYID, USUBJID, PETESTCD, VISITNUM` | **无结构与变量增减（仍 30 个）** | 核对 CT 版本与 Define-XML `SDTIGVER=3.4` |
| 顶部声明 | CDASH Best Practice 说明 | 明确保留 **Proposed Removal of `--MODIFY` and `--BODSYS`** 与 **CDASH Best Practice** 路线 | 新项目立项时优先评估是否采用 `MH`/`AE` + `PR` 路线 |
| `ISO 8601` 描述 | `ISO 8601` | 细化为 **`ISO 8601 datetime or interval`** | 同步更新 Spec 格式列与 Define-XML |

项目级全库版本差异见 [[10_版本差异_v3.3与v3.4]]。

---

## 11. 原文页码速查（`SDTMIG_v3.4.pdf`）

| 内容 | PDF 页码 |
|---|---|
| `--MODIFY`/`--BODSYS` 趋势声明 & CDASH Best Practice 路线 | 315 |
| `6.3.8 Physical Examination (PE)` 变量规范表（30 变量） | 316–317 |
| PE Assumptions 1–3（全身体检 vs 专项域、编码、禁用限定词） | 317 |
| PE Example 1（`HEAD`/`ENT`/`SKIN` 多异常/`HEART`） | 318 |

---

## 12. 进阶自测题（8 题，点击展开答案）

> [!question]- 题 1：`PECLSIG` 是 SDTMIG v3.4 `PE` 域的标准变量吗？临床意义放哪里？
> **不是。** VS（`VSCLSIG`）和 EG（`EGCLSIG`）有标准变量，但 PE 规范表共 30 个变量中**不含 `PECLSIG`**。若 CRF 采集了体格检查临床意义，应放 **`SUPPPE`**（`QNAM = "PECLSIG"`、`IDVAR = "PESEQ"`）。

> [!question]- 题 2：如果将整份体格检查合并为一条记录提交，`PETESTCD` 和 `PETEST` 应填什么？能不能自造 `PEALL`？
> IG 3.4 明确规定填 **`PETESTCD = "PHYSEXAM"`**、**`PETEST = "Physical Examination"`**；PE 规范表没有 `PEALL` 列。

> [!question]- 题 3：为什么 `PETESTCD = "EXTREMITIES"` 会触发 P21 Error？
> 因为 `PETESTCD` 硬性限制 **≤ 8 个字符**，而 `EXTREMITIES` 有 11 个字符。应缩写为 `EXTREM`（`PETEST = "Extremities"`）。

> [!question]- 题 4：IG 3.4 中 `PE.PELAT` 的 Role 和 `PE.PELOBXFL` 的 Core 与 `VS` 分别有何不同？
> `PE.PELAT` Role 为 **`Variable Qualifier`**（`VS.VSLAT` 已按 SDTMIG v3.4 官方勘误由原表 `Result Qualifier` 更正为 **`Record Qualifier`**）；`PE.PELOBXFL` Core 为 **`Perm`**（`VS.VSLOBXFL` 与 `EG.EGLOBXFL` 均为 `Exp`）。

> [!question]- 题 5：什么是 IG 3.4 顶部推荐的 PE “CDASH Best Practice” 替代路线？
> 基线/筛选期已存在的异常进 **`MH`**，基线后新发或加重的异常进 **`AE`/`CE`**，“体格检查是否完成、日期”进 **`PR`**，此时可不生成 `PE` 域。

> [!question]- 题 6：体格检查某个体系统“查了但未见异常”，`PEORRES` 可以写 `WNL` 或 `NEGATIVE` 吗？
> **不可以。** IG 3.4 明确规定无异常时固定填 **`"NORMAL"`**，并同步填入 `PESTRESC = "NORMAL"`。

> [!question]- 题 7：IG 3.4 提示未来版本拟对 PE 中哪两个变量做弃用或限制？
> **`--MODIFY`**（`PEMODIFY`）拟弃用；**`--BODSYS`**（`PEBODSYS`）拟限制仅用于非临床研究。

> [!question]- 题 8：`PEORRES` 为空时，`PESTRESC` 可以有值吗？
> **绝对不可以。** IG 3.4 逐字规定：*"If PEORRES is null, PESTRESC must be null."*

---

## 相关笔记

- [[CT_VS_EG_PE_体征心电体格]]（配套码表）
- [[00_SDTM教程总索引]]
- [[VS_生命体征]]
- [[EG_心电图检查]]
- [[LB_实验室检查]]
- [[MH_病史]]
- [[AE_不良事件]]
- [[PR_操作与程序]]
- [[SUPP_补充限定]]
- [[RELREC_记录关系]]
- [[09_DefineXML与Pinnacle21]]
- [[10_版本差异_v3.3与v3.4]]
