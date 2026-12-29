---
title: CT_LB 实验室检项与单位受控术语库
tags:
  - SDTM
  - SDTMIG34
  - CT
  - LB
  - 受控术语
  - LBTESTCD
  - UNIT
  - SPECTYPE
  - NRIND
category: 受控术语库
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
related:
  - "[[LB_实验室检查]]"
  - "[[07_受控术语与编码]]"
  - "[[CT_通用_基础受控术语]]"
  - "[[MB_微生物学样本]]"
  - "[[IS_免疫原性样本评估]]"
  - "[[00_SDTM教程总索引]]"
created: 2026-12-20
updated: 2026-12-20
---

# CT_LB 实验室检项与单位受控术语库

> 取值原则 [IG 第 36 页](../../SDTMIG_v3.4.pdf#page=36) · [SDTM CT 2026-03-27 第 1 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=1) · [来源索引](../../SDTMIG_v3.4_来源索引.md) · [三版 CT 逐行对照](../../SDTMIG_v3.4_来源文件/代码表逐行出处.md)
> 未单列版本的补充查表链接以 2026-03-27 为参照。项目示例、译名与换算须按实际来源核对。

> [!summary] 使用说明：写 LB Spec 的权威受控术语速查字典
> - 本文档是 [[LB_实验室检查]] 的配套受控术语库，收录临床试验最常用的 **115 项唯一 `LB` 实验室检验项目**（`LBTESTCD` `C65047` / `LBTEST` `C67154`；按单纯抗体检测计，另列 6 项 `IS`、4 项 `MB` 参考，联合检测按检测对象判定。另有 6 项血/尿双样本重列展示，CKMB 质量和活性分列，合计 132 行）、常用 SI 与传统单位换算系数（`UNIT` `C71620`）、`LBCAT`/`LBSCAT` 常用分类、`LBSPEC`（`C78734`）23 种样本类型、`LBSPCCND`（`C78733`）、`LBNRIND`（`C78736`）、`LBSTRESC` 常见定性结果（无单一独立强制 CT）、`LBMETHOD`（`C85492`），以及 **SDTMIG v3.4 新增变量的全部配套 CT 代码表**（`RSLSCLRS`/`RESTYPRS`/`COLSTYP`/`TESTCOND`/`TSTOPOBJ`/`TSTMTHSN`/`LBANMET`）。
> - Excel 可直接复制粘贴的配套码表：[LB_CodeLists_IG34.csv](../11_Spec模板库/LB_CodeLists_IG34.csv)（UTF-8 with BOM，Windows Excel 双击不乱码）。
> - **权威版本提醒**：CDISC 受控术语每季度由 NCI EVS 更新（`https://www.cdisc.org/standards/terminology/controlled-terminology`）。具体申报项目**必须**以项目锁定的 **SDTM CT Excel** 以及 **LOINC to LB Mapping Codetable** 为最终准绳，本文标 `⚠️` 的条目尤其需要对照当期 CT 确认精确拼写与域归属（`LB` vs `MB`/`IS`）。

返回：[[LB_实验室检查]] ｜ 总索引：[[00_SDTM教程总索引]] ｜ 通用 CT：[[07_受控术语与编码]]、[[CT_通用_基础受控术语]]

---

## 1. `LB` 绑定的全部 CDISC 官方代码表总览

| 变量名 | Codelist Name | NCI Code | Extensible | 核心用途 / 避坑提醒 |
|---|---|---|---|---|
| `DOMAIN` | `DOMAIN` | `C66734` | Yes | 固定值 `LB`（即使按 `LBCAT` 拆分为 `lbch.xpt` 也不变；双字符域拆表名最长 4 字符） [SDTM CT 2026-03-27 第 449 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=449) |
| `LBTESTCD` | `LBTESTCD` | `C65047` | Yes | 检验项目短名，≤8 字符，全大写 [SDTM CT 2026-03-27 第 922 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=922) |
| `LBTEST` | `LBTEST` | `C67154` | Yes | 检验项目长名，≤40 字符，与 `LBTESTCD` 一一对应 [SDTM CT 2026-03-27 第 883 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=883) |
| `LBORRESU` / `LBSTRESU` | `UNIT` | `C71620` | Yes | 区分大小写；等价单位须用官方 Submission Value（如 `g/L` 而非 `mg/mL`） [SDTM CT 2026-03-27 第 1647 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=1647) |
| `LBSTRESC` | *(无单一独立强制 CT)* | N/A | — | 定性/分类标准结果常见值（如 `NEGATIVE`、`MODERATE`；注：`C102580` 非现行独立官方 Codelist） |
| `LBNRIND` | `NRIND` | `C78736` | Yes | 参考范围指示（`NORMAL`/`HIGH`/`LOW`/`ABNORMAL`），**非临床意义** [SDTM CT 2026-03-27 第 1138 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=1138) |
| `LBSPEC` | `SPECTYPE` | `C78734` | Yes | 样本类型（`SERUM`/`PLASMA`/`BLOOD`/`URINE` 等） [SDTM CT 2026-03-27 第 1551 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=1551) |
| `LBSPCCND` | `SPECCOND` | `C78733` | Yes | 样本状态（`HEMOLYZED`/`ICTERIC`/`LIPEMIC` 等） [SDTM CT 2026-03-27 第 1549 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=1549) |
| `LBMETHOD` | `METHOD` | `C85492` | Yes | 检测实验方法（`DIPSTICK MEASUREMENT METHOD`/`AUTOMATED COUNT` 等） [SDTM CT 2026-03-27 第 1026 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=1026) |
| `LBSTAT` | `ND` | `C66789` | **No** | 仅允许 `NOT DONE` 或空 [SDTM CT 2026-03-27 第 1123 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=1123) |
| `LBLOBXFL` / `LBBLFL` / `LBDRVFL` / `LBFAST` / `LBCLSIG` / `LBPTFL` / `LBSPCUFL` | `NY` | `C66742` | **No** | 注意变量级硬约束：多数 Flag 仅 `Y`/空；**`LBSPCUFL` 仅 `N`/空** [SDTM CT 2026-03-27 第 1152 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=1152) |
| `EPOCH` | `EPOCH` | `C99079` | Yes | 研究时期（`SCREENING`/`TREATMENT`/`FOLLOW-UP` 等） [SDTM CT 2026-03-27 第 558 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=558) |
| `LBLOINC` | `LOINC`（外部词典） | — | 外部 | 在 Define-XML 声明外部词典名与版本 |
| **`LBTSTCND`** *(v3.4)* | `TESTCOND` | `C181175` | Yes | 检测计划条件（如 `1 DAY COLD INCUBATION`、`COLLAGEN INDUCED`（IG 示例，2026-09-25 需按扩展处理）） [SDTM CT 2026-09-25 第 1619 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-09-25.pdf#page=1619) |
| **`LBTSTOPO`** *(v3.4)* | `TSTOPOBJ` | `C181170` | **No** | 操作目的（`SCREEN`/`CONFIRM`/`QUANTIFY`） [SDTM CT 2026-03-27 第 1635 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=1635) |
| **`LBRESSCL`** *(v3.4)* | `RSLSCLRS` | `C177910` | Yes | 结果量表（`QUANTITATIVE`/`ORDINAL`/`NOMINAL`/`NARRATIVE`） [SDTM CT 2026-03-27 第 1441 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=1441) |
| **`LBRESTYP`** *(v3.4)* | `RESTYPRS` | `C179588` | Yes | 结果属性类型（`MASS CONCENTRATION` 等） [SDTM CT 2026-03-27 第 1420 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=1420) |
| **`LBCOLSRT`** *(v3.4)* | `COLSTYP` | `C177908` | Yes | 收集汇总结果类型（`MEAN, ARITHMETIC` 等） [SDTM CT 2026-03-27 第 275 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=275) |
| **`LBTMTHSN`** *(v3.4)* | `TSTMTHSN` | `C179589` | Yes | 方法灵敏度（如 `HIGH SENSITIVITY`） [SDTM CT 2026-03-27 第 1634 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=1634) |
| **`LBANMETH`** *(v3.4)* | `LBANMET` | `C160922` | Yes | 二次分析/计算公式（如估算 eGFR 的 `CKD-EPI CREATININE FORMULA`/`MDRD 4 VARIABLE FORMULA`） [SDTM CT 2026-03-27 第 881 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=881) |

---

## 2. 临床高频 132 行检验项目与归属参考对照表（`LBTESTCD` / `LBTEST` + 单位换算）

> [!tip] 单位换算黄金法则
> - 本表给出的“换算系数参考”均为 **常见传统单位 → SI 标准单位** 的乘法系数（例如 `mg/dL → umol/L` 的肌酐系数为 `×88.4`）。
> - **标准化范围**　以可比的测量对象、量纲、标本和方法为单位确定目标单位。保留原结果和原单位，记录换算依据、精度及参考范围处理。仅凭同一 `LBTESTCD` 不足以决定换算。

### 2.1 血常规（Hematology，25 项）

常用 `LBCAT = HEMATOLOGY`，白细胞分类推荐 `LBSCAT = DIFFERENTIAL`（见 IG 3.4 LB Example 1 Rows 12–13）。

| `LBTESTCD` | `LBTEST`（官方英文长名） | `LBCAT` / `LBSCAT` | 常用 `LBSPEC` | 典型 SI 标准单位 (`LBSTRESU`) | 常见传统单位 (`LBORRESU`) | 换算系数参考（传统 → SI） | 中文名 / 避坑 |
|---|---|---|---|---|---|---|---|
| `WBC` | `Leukocytes` | `HEMATOLOGY` | `BLOOD` | `10^9/L` | `10^3/uL` | ×1（数值相等） | 白细胞计数；勿写 `10*9/L` |
| `RBC` | `Erythrocytes` | `HEMATOLOGY` | `BLOOD` | `10^12/L` | `10^6/uL` | ×1（数值相等） | 红细胞计数 |
| `HGB` | `Hemoglobin` | `HEMATOLOGY` | `BLOOD` | `g/L` | `g/dL` | ×10 | 血红蛋白 |
| `HCT` | `Hematocrit` | `HEMATOLOGY` | `BLOOD` | `L/L` | `%` | `% → L/L` ×0.01，反向 `L/L → %` ×100 | 红细胞压积（临床亦常用 `%` 作目标单位） |
| `MCV` | `Ery. Mean Corpuscular Volume` | `HEMATOLOGY` | `BLOOD` | `fL` | `um^3` | ×1（数值相等） | 平均红细胞体积 ⚠️ |
| `MCH` | `Ery. Mean Corpuscular Hemoglobin` | `HEMATOLOGY` | `BLOOD` | `fmol` | `pg` | ×0.06206（临床反向 `fmol → pg` ×16.11） | 平均红细胞血红蛋白量 ⚠️ |
| `MCHC` | `Ery. Mean Corpuscular HGB Concentration` | `HEMATOLOGY` | `BLOOD` | `g/L` | `g/dL` | ×10 | 平均红细胞血红蛋白浓度 ⚠️ |
| `RDW` | `Erythrocytes Distribution Width` | `HEMATOLOGY` | `BLOOD` | `%` | `%` | ×1 | 红细胞分布宽度（常指 RDW-CV） |
| `PLAT` | `Platelets` | `HEMATOLOGY` | `BLOOD` | `10^9/L` | `10^3/uL` | ×1（数值相等） | 血小板计数；勿自造 `PLT` |
| `MPV` | `Mean Platelet Volume` | `HEMATOLOGY` | `BLOOD` | `fL` | `fL` | ×1 | 平均血小板体积 |
| `PDW` | `Platelet Distribution Width` | `HEMATOLOGY` | `BLOOD` | `%` | `%` 或 `fL` | 按仪器原单位统一 | 血小板分布宽度 |
| `PLATHCT` | `Platelet Hematocrit` | `HEMATOLOGY` | `BLOOD` | `%` | `%` | ×1 | 血小板压积（同义词 `Plateletcrit`；勿与降钙素原混淆） |
| `NEUT` | `Neutrophils` | `HEMATOLOGY` / `DIFFERENTIAL` | `BLOOD` | `10^9/L` | `10^3/uL` | ×1 | 中性粒细胞**绝对值** |
| `NEUTLE` | `Neutrophils/Leukocytes` | `HEMATOLOGY` / `DIFFERENTIAL` | `BLOOD` | `%` | `%` | ×1 | 中性粒细胞**百分比** |
| `LYM` | `Lymphocytes` | `HEMATOLOGY` / `DIFFERENTIAL` | `BLOOD` | `10^9/L` | `10^3/uL` | ×1 | 淋巴细胞**绝对值** |
| `LYMLE` | `Lymphocytes/Leukocytes` | `HEMATOLOGY` / `DIFFERENTIAL` | `BLOOD` | `%` | `%` | ×1 | 淋巴细胞**百分比**（IG Ex1） |
| `MONO` | `Monocytes` | `HEMATOLOGY` / `DIFFERENTIAL` | `BLOOD` | `10^9/L` | `10^3/uL` | ×1 | 单核细胞**绝对值** |
| `MONOLE` | `Monocytes/Leukocytes` | `HEMATOLOGY` / `DIFFERENTIAL` | `BLOOD` | `%` | `%` | ×1 | 单核细胞**百分比** |
| `EOS` | `Eosinophils` | `HEMATOLOGY` / `DIFFERENTIAL` | `BLOOD` | `10^9/L` | `10^3/uL` | ×1 | 嗜酸性粒细胞**绝对值** |
| `EOSLE` | `Eosinophils/Leukocytes` | `HEMATOLOGY` / `DIFFERENTIAL` | `BLOOD` | `%` | `%` | ×1 | 嗜酸性粒细胞**百分比** |
| `BASO` | `Basophils` | `HEMATOLOGY` / `DIFFERENTIAL` | `BLOOD` | `10^9/L` | `10^3/uL` | ×1 | 嗜碱性粒细胞**绝对值** |
| `BASOLE` | `Basophils/Leukocytes` | `HEMATOLOGY` / `DIFFERENTIAL` | `BLOOD` | `%` | `%` | ×1 | 嗜碱性粒细胞**百分比** |
| `RETI` | `Reticulocytes` | `HEMATOLOGY` | `BLOOD` | `10^9/L` | `10^3/uL` | ×1 | 网织红细胞**绝对值** |
| `RETIRBC` | `Reticulocytes/Erythrocytes` | `HEMATOLOGY` | `BLOOD` | `%` | `%` | ×1 | 网织红细胞**百分比** |
| `ESR` | `Erythrocyte Sedimentation Rate` | `HEMATOLOGY` | `BLOOD` | `mm/h` | `mm/h` | ×1 | 红细胞沉降率（血沉） |

> [!note] 绝对值 vs 百分比区分速记
> 白细胞五分类**绝对值**直接用细胞名缩写（`NEUT`/`LYM`/`MONO`/`EOS`/`BASO`，单位 `10^9/L`），**占白细胞百分比**一律加 **`LE`** 后缀（`NEUTLE`/`LYMLE`/`MONOLE`/`EOSLE`/`BASOLE`，单位 `%`）；同理网织红细胞占红细胞百分比为 `RETIRBC`。严禁把两者混进同一个 `LBTESTCD`！

### 2.2 血生化（Clinical Chemistry，46 项）

#### (a) 肝功能 Liver Function（13 项）

| `LBTESTCD` | `LBTEST` | `LBSCAT` | 常用 `LBSPEC` | SI 标准单位 | 传统单位 | 换算系数（传统 → SI） | 中文名 / 避坑 |
|---|---|---|---|---|---|---|---|
| `ALT` | `Alanine Aminotransferase` | `LIVER FUNCTION` | `SERUM` | `U/L` | `IU/L` | ×1 | 丙氨酸氨基转移酶（勿写 `SGPT`） |
| `AST` | `Aspartate Aminotransferase` | `LIVER FUNCTION` | `SERUM` | `U/L` | `IU/L` | ×1 | 天冬氨酸氨基转移酶（勿写 `SGOT`） |
| `ALP` | `Alkaline Phosphatase` | `LIVER FUNCTION` | `SERUM` | `U/L` | `IU/L` | ×1 | 碱性磷酸酶（IG Ex1 用 `IU/L`） |
| `GGT` | `Gamma Glutamyl Transferase` | `LIVER FUNCTION` | `SERUM` | `U/L` | `IU/L` | ×1 | γ-谷氨酰转移酶 |
| `BILI` | `Bilirubin` | `LIVER FUNCTION` | `SERUM` | `umol/L` | `mg/dL` | ×17.104 | 总胆红素（勿自造 `TBIL`） |
| `BILDIR` | `Direct Bilirubin` | `LIVER FUNCTION` | `SERUM` | `umol/L` | `mg/dL` | ×17.104 | 直接/结合胆红素 |
| `BILIND` | `Indirect Bilirubin` | `LIVER FUNCTION` | `SERUM` | `umol/L` | `mg/dL` | ×17.104 | 间接/非结合胆红素 |
| `PROT` | `Protein` | `LIVER FUNCTION` | `SERUM` | `g/L` | `g/dL` | ×10 | 总蛋白 |
| `ALB` | `Albumin` | `LIVER FUNCTION` | `SERUM` | `g/L` | `g/dL` | ×10 | 白蛋白（IG Ex1 为 `g/L → g/dL` ÷10） |
| `GLOBUL` | `Globulin` | `LIVER FUNCTION` | `SERUM` | `g/L` | `g/dL` | ×10 | 球蛋白 |
| `ALBGLOB` | `Albumin/Globulin` | `LIVER FUNCTION` | `SERUM` | `RATIO` | 无单位 | ×1 | 白球比（A/G）⚠️ 核对 CT 版本 |
| `PREALB` | `Prealbumin` | `LIVER FUNCTION` | `SERUM` | `mg/L` | `mg/dL` | ×10 | 前白蛋白 |
| `BILEAC` | `Bile Acid` | `LIVER FUNCTION` | `SERUM` | `umol/L` | `ug/mL` | 按分子类型 | 总胆汁酸 ⚠️ 核对 CT 版本 |

#### (b) 肾功能 Renal Function（7 项）

| `LBTESTCD` | `LBTEST` | `LBSCAT` | 常用 `LBSPEC` | SI 标准单位 | 传统单位 | 换算系数（传统 → SI） | 中文名 / 避坑 |
|---|---|---|---|---|---|---|---|
| `CREAT` | `Creatinine` | `RENAL FUNCTION` | `SERUM` | `umol/L` | `mg/dL` | ×88.4 | 血肌酐 |
| `UREA` | `Urea` | `RENAL FUNCTION` | `SERUM` | `mmol/L` | `mg/dL` | `Urea mg/dL → mmol/L`: ×0.1665 | 尿素（⚠️ 与 `UREAN`/`BUN` 分子不同） |
| `UREAN` | `Urea Nitrogen` | `RENAL FUNCTION` | `SERUM` | `mmol/L` | `mg/dL` | `BUN mg/dL → mmol/L`: ×0.357 | 血尿素氮（勿写 `BUN`） |
| `URATE` | `Urate` | `RENAL FUNCTION` | `SERUM` | `umol/L` | `mg/dL` | ×59.48 | 尿酸（勿自造 `UA`） |
| `GFRE` | `Glomerular Filtration Rate, Estimated` | `RENAL FUNCTION` | `SERUM` | `mL/min/1.73 m2` | `mL/min/1.73 m2` | ×1 | 估算肾小球滤过率（勿误写为肿瘤靶标 `EGFR`；按 BSA 校正见 `GFRBSA`）；公式写 `LBANMETH` UNIT 的 C67412 提交值含空格，无空格形式仅为同义词。见 [SDTM CT 2026-03-27 第 1656 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=1656)。 |
| `CREATCLR` | `Creatinine Clearance` | `RENAL FUNCTION` | `SERUM` / `URINE` | `mL/min` | `mL/min` | ×1 | 肌酐清除率；公式写 `LBANMETH` |
| `CYSTATC` | `Cystatin C` | `RENAL FUNCTION` | `SERUM` | `mg/L` | `mg/L` | ×1 | 胱抑素 C |

#### (c) 电解质 Electrolytes（8 项）

| `LBTESTCD` | `LBTEST` | `LBSCAT` | 常用 `LBSPEC` | SI 标准单位 | 传统单位 | 换算系数（传统 → SI） | 中文名 / 避坑 |
|---|---|---|---|---|---|---|---|
| `SODIUM` | `Sodium` | `ELECTROLYTES` | `SERUM` | `mmol/L` | `mEq/L` | ×1 | 钠（勿写 `NA`） |
| `K` | `Potassium` | `ELECTROLYTES` | `SERUM` | `mmol/L` | `mEq/L` | ×1 | 钾（溶血可致假性高钾，查 `LBSPCCND`） |
| `CL` | `Chloride` | `ELECTROLYTES` | `SERUM` | `mmol/L` | `mEq/L` | ×1 | 氯 |
| `BICARB` | `Bicarbonate` | `ELECTROLYTES` | `SERUM` | `mmol/L` | `mEq/L` | ×1 | 碳酸氢根 |
| `CO2` | `Carbon Dioxide` | `ELECTROLYTES` | `SERUM` | `mmol/L` | `mEq/L` | ×1 | 总二氧化碳 |
| `CA` | `Calcium` | `ELECTROLYTES` | `SERUM` | `mmol/L` | `mg/dL` | ×0.2495 | 总钙 |
| `PHOS` | `Phosphate` | `ELECTROLYTES` | `SERUM` | `mmol/L` | `mg/dL` | ×0.3229 | 无机磷 |
| `MG` | `Magnesium` | `ELECTROLYTES` | `SERUM` | `mmol/L` | `mg/dL` | ×0.4114 | 镁 |

#### (d) 血糖代谢、酶学、心肌与铁代谢（18 项）

| `LBTESTCD` | `LBTEST` | `LBSCAT` | 常用 `LBSPEC` | SI 标准单位 | 传统单位 | 换算系数（传统 → SI） | 中文名 / 避坑 |
|---|---|---|---|---|---|---|---|
| `GLUC` | `Glucose` | `METABOLIC` | `SERUM` / `PLASMA` | `mmol/L` | `mg/dL` | ×0.0555 | 血糖（常配 `LBFAST`） |
| `HBA1C` | `Hemoglobin A1C` | `METABOLIC` | `BLOOD` | `mmol/mol` | `%` | `(x-2.152)×10.93`（反向 `mmol/mol → %`: `(x×0.09148)+2.152`） | 糖化血红蛋白（IFCC SI 为 `mmol/mol`，NGSP 常用 `%`） |
| `INSULIN` | `Insulin` | `METABOLIC` | `SERUM` | `pmol/L` | `uIU/mL` | ×6.945 | 胰岛素 |
| `FRUCT` | `Fructosamine` | `METABOLIC` | `SERUM` | `umol/L` | `umol/L` | ×1 | 果糖胺 |
| `LDH` | `Lactate Dehydrogenase` | `ENZYMES` | `SERUM` | `U/L` | `IU/L` | ×1 | 乳酸脱氢酶 |
| `CK` | `Creatine Kinase` | `ENZYMES` | `SERUM` | `U/L` | `IU/L` | ×1 | 肌酸激酶（勿写 `CPK`） |
| `CKMB` | `Creatine Kinase MB` | `CARDIAC` | `SERUM` | `ug/L` | `ng/mL` | ×1 | 质量浓度示例 |
| `CKMB` | `Creatine Kinase MB` | `CARDIAC` | `SERUM` | `U/L` | `U/L` | ×1 | 催化活性浓度示例。不得用质量换算系数互转，按实际方法区分。 |
| `AMYLASE` | `Amylase` | `PANCREATIC` | `SERUM` | `U/L` | `IU/L` | ×1 | 淀粉酶 |
| `LIPASET` | `Lipase` | `PANCREATIC` | `SERUM` | `U/L` | `IU/L` | ×1 | 脂肪酶（注意官方全称） |
| `TROPONI` | `Troponin I` | `CARDIAC` | `SERUM` / `PLASMA` | `ng/L` | `ng/mL` | ×1000（或保持 `ug/L`） | 肌钙蛋白 I |
| `TROPONT` | `Troponin T` | `CARDIAC` | `SERUM` / `PLASMA` | `ng/L` | `ng/mL` | ×1000 | 高敏法配 `LBTMTHSN` |
| `MGB` | `Myoglobin` | `CARDIAC` | `SERUM` / `PLASMA` | `ug/L` | `ng/mL` | ×1 | 肌红蛋白 |
| `BNP` | `Brain Natriuretic Peptide` | `CARDIAC` | `PLASMA` | `ng/L` | `pg/mL` | ×1 | 脑钠肽 |
| `BNPPRONT` | `N-Terminal ProB-type Natriuretic Peptide` | `CARDIAC` | `SERUM` / `PLASMA` | `ng/L` | `pg/mL` | ×1 | N 端脑钠肽前体 ⚠️ 核对 CT |
| `CRP` | `C Reactive Protein` | `INFLAMMATION` | `SERUM` | `mg/L` | `mg/dL` | ×10 | C 反应蛋白（高敏法见 Ex1） |
| `FERRITIN` | `Ferritin` | `IRON` | `SERUM` | `ug/L` | `ng/mL` | ×1 | 铁蛋白 |
| `IRON` | `Iron` | `IRON` | `SERUM` | `umol/L` | `ug/dL` | ×0.1791 | 血清铁 |
| `IBCT` | `Total Iron Binding Capacity` | `IRON` | `SERUM` | `umol/L` | `ug/dL` | ×0.1791 | 总铁结合力 |

### 2.3 凝血（Coagulation，8 项）

`LBCAT` 可用 `COAGULATION`（见 IG Ex1 Row 10）或归入 `HEMATOLOGY` 下 `LBSCAT = COAGULATION`。

| `LBTESTCD` | `LBTEST` | `LBCAT` | 常用 `LBSPEC` | SI 标准单位 | 传统单位 | 换算系数（传统 → SI） | 中文名 / 避坑 |
|---|---|---|---|---|---|---|---|
| `PT` | `Prothrombin Time` | `COAGULATION` | `PLASMA` | `s` | `s`（同义词 `sec`） | ×1 | 凝血酶原时间（CT 标准值为 `s`） |
| `INR` | `Prothrombin Intl. Normalized Ratio` | `COAGULATION` | `PLASMA` | `RATIO`（或空） | 无单位 | ×1 | 国际标准化比值 |
| `APTT` | `Activated Partial Thromboplastin Time` | `COAGULATION` | `PLASMA` | `s` | `s`（同义词 `sec`） | ×1 | 活化部分凝血活酶时间 |
| `TT` | `Thrombin Time` | `COAGULATION` | `PLASMA` | `s` | `s`（同义词 `sec`） | ×1 | 凝血酶时间 |
| `FIBRINO` | `Fibrinogen` | `COAGULATION` | `PLASMA` | `g/L` | `mg/dL` | ×0.01 | 纤维蛋白原 |
| `DDIMER` | `D-Dimer` | `COAGULATION` | `PLASMA` | `mg/L` | `ug/mL` / `ng/mL` | `ug/mL → mg/L` ×1，`ng/mL → mg/L` ×0.001 | D-二聚体（⚠️ 区分 FEU 与 DDU） |
| `ANTHRMA` | `Antithrombin Activity` | `COAGULATION` | `PLASMA` | `%` | `%` | ×1 | 抗凝血酶 III 活性（抗原测定见 `ANTHRMAG`） |
| `FDP` | `Fibrin Degradation Products` | `COAGULATION` | `PLASMA` | `mg/L` | `ug/mL` | ×1 | 纤维蛋白降解产物 |

### 2.4 尿常规与尿检（Urinalysis，20 项）

| `LBTESTCD` | `LBTEST` | `LBCAT` / `LBSCAT` | 常用 `LBSPEC` | SI 标准单位 / 表达 | 传统单位 | 换算系数参考 | 中文名 / 避坑 |
|---|---|---|---|---|---|---|---|
| `PH` | `pH` | `URINALYSIS` | `URINE` | 无单位 | 无单位 | ×1 | 尿 pH（IG Ex1 Row 14） |
| `SPGRAV` | `Specific Gravity` | `URINALYSIS` | `URINE` | 无单位 | 无单位 | ×1 | 尿比重 |
| `COLOR` | `Color` | `URINALYSIS` | `URINE` | 定性（如 `YELLOW`） | 定性 | — | 尿颜色（用 `LBSTNRC`） |
| `CLARITY` | `Clarity` | `URINALYSIS` | `URINE` | 定性（如 `CLEAR`） | 定性 | — | 尿透明度 |
| `PROT` | `Protein` | `URINALYSIS` | `URINE` | 定性 / `g/L` | 定性 / `mg/dL` | `mg/dL → g/L` ×0.01 | 尿蛋白（24h 尿配 `LBPDUR=PT24H`） |
| `GLUC` | `Glucose` | `URINALYSIS` | `URINE` | 定性 / `mmol/L` | 定性 / `mg/dL` | ×0.0555 | 尿糖（IG Ex2） |
| `KETONES` | `Ketones` | `URINALYSIS` | `URINE` | 定性（`NEGATIVE`~`4+`） | 定性 | — | 尿酮体 |
| `OCCBLD` | `Occult Blood` | `URINALYSIS` | `URINE` | 定性 | 定性 | — | 尿潜血 |
| `BILI` | `Bilirubin` | `URINALYSIS` | `URINE` | 定性 | 定性 | — | 尿胆红素 |
| `UROBIL` | `Urobilinogen` | `URINALYSIS` | `URINE` | `umol/L` 或定性 | `mg/dL` | `mg/dL → umol/L` ×16.9 | 尿胆原 |
| `NITRITE` | `Nitrite` | `URINALYSIS` | `URINE` | `NEGATIVE`/`POSITIVE` | 定性 | — | 尿亚硝酸盐 |
| `LEUKASE` | `Leukocyte Esterase` | `URINALYSIS` | `URINE` | 定性 | 定性 | — | 尿白细胞酯酶 |
| `RBC` | `Erythrocytes` | `URINALYSIS` / `MICROSCOPY` | `URINE` | `/HPF` 或 `10^6/L` | `/HPF` | — | 尿镜检红细胞 |
| `WBC` | `Leukocytes` | `URINALYSIS` / `MICROSCOPY` | `URINE` | `/HPF` 或 `10^6/L` | `/HPF` | — | 尿镜检白细胞 |
| `EPIC` | `Epithelial Cells` | `URINALYSIS` / `MICROSCOPY` | `URINE` | `/HPF` | `/HPF` | — | 尿上皮细胞 |
| `CASTS` | `Casts` | `URINALYSIS` / `MICROSCOPY` | `URINE` | `/LPF` | `/LPF` | — | 尿管型 |
| `BACT` | `Bacteria` | `URINALYSIS` / `MICROSCOPY` | `URINE` | 定性 / `/HPF` | 定性 | — | 尿镜检细菌（培养放 [[MB_微生物学样本]]） |
| `CRYSTALS` | `Crystals` | `URINALYSIS` / `MICROSCOPY` | `URINE` | 定性 / `/HPF` | 定性 | — | 尿结晶 |
| `CREAT` | `Creatinine` | `URINALYSIS` | `URINE` | `mmol/L` | `mg/dL` | ×0.0884 | 尿肌酐 |
| `ALBCREAT` | `Albumin/Creatinine` | `URINALYSIS` | `URINE` | `mg/mmol` | `mg/g` | ×0.113 | 尿白蛋白/肌酐比 ⚠️ 核对 CT |

### 2.5 血脂、甲状腺、免疫、病毒血清学、妊娠与肿瘤标志物（32 项）

| 子类 | `LBTESTCD` | `LBTEST` | 常用 `LBSPEC` | SI 标准单位 | 传统单位 | 换算系数（传统 → SI） | 中文名 / 避坑 |
|---|---|---|---|---|---|---|---|
| **血脂** | `CHOL` | `Cholesterol` | `SERUM` | `mmol/L` | `mg/dL` | ×0.02586 | 总胆固醇（IG Ex1） |
| **血脂** | `HDL` | `HDL Cholesterol` | `SERUM` | `mmol/L` | `mg/dL` | ×0.02586 | 高密度脂蛋白胆固醇 |
| **血脂** | `LDL` | `LDL Cholesterol` | `SERUM` | `mmol/L` | `mg/dL` | ×0.02586 | 低密度脂蛋白胆固醇 |
| **血脂** | `TRIG` | `Triglycerides` | `SERUM` | `mmol/L` | `mg/dL` | ×0.01129 | 甘油三酯（空腹采血） |
| **甲状腺** | `TSH` | `Thyrotropin` | `SERUM` | `mIU/L` | `uIU/mL` | ×1 | 促甲状腺激素 |
| **甲状腺** | `T3` | `Triiodothyronine` | `SERUM` | `nmol/L` | `ng/dL` | ×0.01536 | 总 T3 |
| **甲状腺** | `T3FR` | `Triiodothyronine, Free` | `SERUM` | `pmol/L` | `pg/mL` | ×1.536 | 游离 T3 |
| **甲状腺** | `T4` | `Thyroxine` | `SERUM` | `nmol/L` | `ug/dL` | ×12.871 | 总 T4 |
| **甲状腺** | `T4FR` | `Thyroxine, Free` | `SERUM` | `pmol/L` | `ng/dL` | ×12.871 | 游离 T4 |
| **免疫** | `IGG` | `Immunoglobulin G` | `SERUM` | `g/L` | `mg/dL` | ×0.01 | 免疫球蛋白 G |
| **免疫** | `IGA` | `Immunoglobulin A` | `SERUM` | `g/L` | `mg/dL` | ×0.01 | 免疫球蛋白 A |
| **免疫** | `IGM` | `Immunoglobulin M` | `SERUM` | `g/L` | `mg/dL` | ×0.01 | 免疫球蛋白 M |
| **免疫** | `IGE` | `Immunoglobulin E` | `SERUM` | `IU/mL` | `IU/mL` | ×1 | 总 IgE（过敏原特异性 IgE 放 [[IS_免疫原性样本评估]]） |
| **免疫** | `RFATAB` | `Autoantibody, Rheumatoid Factor` | `SERUM` | `IU/mL` | `IU/mL` | ×1 | 自身抗体按 IS 测试核对，C201306。[SDTM CT 2026-03-27 第 845 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=845)、[SDTM CT 2026-03-27 第 842 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=842)。标本、单位和测定条件按实际资料确认。 |
| **免疫** | `C3` | `Complement C3` | `SERUM` | `g/L` | `mg/dL` | ×0.01 | 补体 C3 |
| **免疫** | `C4` | `Complement C4` | `SERUM` | `g/L` | `mg/dL` | ×0.01 | 补体 C4 |
| **血清学** | `HBSAG` | `Hepatitis B Virus Surface Antigen` | `SERUM` | 定性 / `IU/mL` | 定性 | — | 乙肝表面抗原 ⚠️ 2026-09-25 快照的 MBTESTCD / MBTEST（C120527 / C120528）有对应项，抗原检测按 [[MB_微生物学样本]] [SDTM CT 2026-09-25 第 1030 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-09-25.pdf#page=1030) |
| **血清学** | `HBSAB` | `Hepatitis B Virus Surface Antibody` | `SERUM` | 定性 / `IU/L` | `mIU/mL` | ×1 | 乙肝表面抗体 ⚠️ 宿主抗体反应按 §6.3.5.5 归 [[IS_免疫原性样本评估]] |
| **血清学** | `HBCAB` | `Hepatitis B Virus Core Antibody` | `SERUM` | 定性 | 定性 | — | 乙肝核心抗体 ⚠️ 宿主抗体反应按 §6.3.5.5 归 [[IS_免疫原性样本评估]] |
| **血清学** | `HBEAG` | `Hepatitis B Virus e Antigen` | `SERUM` | 定性 | 定性 | — | 乙肝 e 抗原 ⚠️ 2026-09-25 快照的 MBTESTCD / MBTEST（C120527 / C120528）有对应项，抗原检测按 [[MB_微生物学样本]] [SDTM CT 2026-09-25 第 1030 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-09-25.pdf#page=1030) |
| **血清学** | `HBEAB` | `Hepatitis B Virus e Antibody` | `SERUM` | 定性 | 定性 | — | 乙肝 e 抗体 ⚠️ 宿主抗体反应按 §6.3.5.5 归 [[IS_免疫原性样本评估]] |
| **血清学** | `HCVAB` | `Hepatitis C Virus Antibody` | `SERUM` | 定性 | 定性 | — | 丙肝抗体 ⚠️ 宿主抗体反应按 §6.3.5.5 归 [[IS_免疫原性样本评估]] |
| **血清学** | `HIVAB` | `HIV Antibody` | `SERUM` | 定性 | 定性 | — | HIV 抗体 ⚠️ 单纯抗体归 `IS`；第四代 Ag/Ab 联检按 §6.3.5.5 Assumption 5 归 `MB` |
| **病毒学** | `HBVDNA` | `Hepatitis B Virus DNA` | `PLASMA` / `SERUM` | `IU/mL` | `copies/mL` | 依试剂盒 | 乙肝 DNA ⚠️ 病原体核酸按 [[MB_微生物学样本]] 评估 |
| **病毒学** | `HCVRNA` | `Hepatitis C Virus RNA` | `PLASMA` / `SERUM` | `IU/mL` | `IU/mL` | ×1 | 丙肝 RNA ⚠️ 病原体核酸按 [[MB_微生物学样本]] 评估 |
| **妊娠** | `HCG` | `Choriogonadotropin Beta` | `URINE` / `SERUM` | 定性 / `IU/L` | `mIU/mL` | ×1 | 妊娠试验（IG Ex3） |
| **肿瘤标志物** | `AFP` | `Alpha Fetoprotein` | `SERUM` | `ug/L` | `ng/mL` | ×1 | 甲胎蛋白 |
| **肿瘤标志物** | `CEA` | `Carcinoembryonic Antigen` | `SERUM` | `ug/L` | `ng/mL` | ×1 | 癌胚抗原 |
| **肿瘤标志物** | `CA125AG` | `Cancer Antigen 125` | `SERUM` | `U/mL` | `U/mL` | ×1 | 糖类抗原 125 |
| **肿瘤标志物** | `CA19_9AG` | `Cancer Antigen 19-9` | `SERUM` | `U/mL` | `U/mL` | ×1 | 糖类抗原 19-9 |
| **肿瘤标志物** | `CA15_3AG` | `Cancer Antigen 15-3` | `SERUM` | `U/mL` | `U/mL` | ×1 | 糖类抗原 15-3 |
| **肿瘤标志物** | `PSA` | `Prostate Specific Antigen` | `SERUM` | `ug/L` | `ng/mL` | ×1 | 前列腺特异性抗原（IG Ex1） |

> [!warning] 感染学与血清学域边界（§6.3.5.5 Assumptions 2–6，p.231–232）
> **不能仅凭“筛查”或“血清”决定归域**，必须按**检测对象**判定：
> - **感染诱导的宿主抗体反应**（如针对病原体的抗体滴度）→ **[[IS_免疫原性样本评估]]**；
> - **微生物抗原/抗体联合检测**（如第四代 HIV Ag/Ab 联检）与**病原体核酸检测** → **[[MB_微生物学样本]]**（药敏归 [[MS_微生物药敏]]）；
> - **细胞因子、趋化因子、补体蛋白** → **[[LB_实验室检查]]**；流式细胞术细胞表型 → **[[CP_细胞表型发现]]**。
> 正式 `TESTCD` 须核对项目锁定的 CT 版本，勿将历史/参考字符串直接当作官方 `MBTESTCD` 或机械换域前缀。

---

## 3. `LBCAT` / `LBSCAT` 常用分类参考

`LBCAT` 和 `LBSCAT` 在 IG 规范表中标为 `*`（可由申办方定义或参照行业惯例）：

| 常见 `LBCAT` | 常见 `LBSCAT` 细分示例 | 说明 |
|---|---|---|
| `HEMATOLOGY` | `DIFFERENTIAL`、`RETICULOCYTES`、`COAGULATION`（若不单列大类） | 血常规与白细胞五分类 |
| `CHEMISTRY` | `LIVER FUNCTION`、`RENAL FUNCTION`、`ELECTROLYTES`、`LIPIDS`、`METABOLIC`、`ENZYMES`、`CARDIAC`、`PANCREATIC`、`THYROID`、`IRON`、`INFLAMMATION`、`TUMOR MARKERS`、`PREGNANCY` | 临床化学/生化 |
| `COAGULATION` | —（或 `ROUTINE COAGULATION`） | 凝血功能（IG Ex1 单独作 `LBCAT`） |
| `URINALYSIS` | `DIPSTICK`、`MACROSCOPIC`、`MICROSCOPY` | 尿常规、镜检与尿生化 |
| `IMMUNOLOGY` | `IMMUNOGLOBULINS`、`AUTOIMMUNE`、`COMPLEMENT` | 常规免疫指标 |
| `SEROLOGY` | `HEPATITIS`、`RETROVIRUS` | 筛查期病毒血清学 |
| `DRUG TOXICITY` | — | IG 3.4 LB Example 4 尿毒理筛查/确认/定量 |
| `TARGET ENGAGEMENT` | — | IG 3.4 LB Example 5 靶点结合实验 |

---

## 4. `LBSPEC`（`SPECTYPE` `C78734`）高频 23 种样本类型

Extensible = **Yes**。注意 `LBSPEC` 是 LB 域 **Primary Key** 之一！

| Submission Value | Decode | 中文名 | 典型使用场景 |
|---|---|---|---|
| `SERUM` | Serum | 血清 | 绝大多数生化、甲状腺、肿瘤标志物、血清学 |
| `PLASMA` | Plasma | 血浆 | 凝血、BNP、部分血糖与病毒定量 |
| `BLOOD` | Blood | 血液 | 血常规、HbA1c、血气等。原始描述 Whole Blood 对应 `BLOOD`。 |
| `URINE` | Urine | 尿液 | 尿常规、24h 尿蛋白、尿妊娠试验 |
| `URINE SEDIMENT` | Urine Sediment | 尿沉渣 | 显微镜下管型/结晶/细胞 |
| `PLATELET RICH PLASMA` | Platelet Rich Plasma | 富血小板血浆 | 血小板聚集实验（IG 3.4 Ex1 Row 10） |
| `PLATELET POOR PLASMA` | Platelet Poor Plasma | 贫血小板血浆 | 特殊凝血实验 |
| `CEREBROSPINAL FLUID` | Cerebrospinal Fluid | 脑脊液 | 神经系统疾病检查 |
| `SALIVA` | Saliva | 唾液 | 激素/皮质醇/部分快速筛查 |
| `SPUTUM` | Sputum | 痰液 | 呼吸系统常规/细胞学 |
| `STOOL` | Stool | 粪便 | 粪隐血/常规 |
| `SYNOVIAL FLUID` | Synovial Fluid | 滑液 | 关节炎滑液检查 |
| `PLEURAL FLUID` | Pleural Fluid | 胸腔积液 | 渗出/漏出液检查 |
| `PERITONEAL FLUID` | Peritoneal Fluid | 腹水 | 肝硬化/肿瘤腹水检查 |
| `PERICARDIAL FLUID` | Pericardial Fluid | 心包积液 | 心包穿刺液检查 |
| `SEMEN` | Semen | 精液 | 生殖毒性/精液分析 |
| `PERSPIRATION` | Perspiration | 汗液 | 氯化物汗液试验 |
| `AMNIOTIC FLUID` | Amniotic Fluid | 羊水 | 产前检查 |
| `BONE MARROW` | Bone Marrow | 骨髓 | 血液肿瘤 |
| `THROAT SWAB` | Throat Swab | 咽拭子 | 感染筛查。2026-09-25 为扩展示例 [SDTM CT 2026-09-25 第 1573 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-09-25.pdf#page=1573) |
| `NASOPHARYNGEAL SWAB` | Nasopharyngeal Swab | 鼻咽拭子 | 呼吸道病原筛查。2026-09-25 为扩展示例 [SDTM CT 2026-09-25 第 1573 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-09-25.pdf#page=1573) |
| `HAIR` | Hair | 毛发 | 毒理/微量元素 |
| `NAIL` | Nail | 指甲 | 特殊毒理 |

---

## 5. `LBSPCCND`（`C78733`）、`LBNRIND`（`C78736`）、`LBFAST`、`LBSTAT`、`LBCLSIG`

### 5.1 `LBNRIND` — `NRIND`（`C78736`，Extensible = Yes）

| Submission Value | NCI Code | Decode | 中文含义 |
|---|---|---|---|
| `NORMAL` | `C78727` | Normal | 正常（在参考范围内） |
| `HIGH` | `C78800` | High | 偏高（高于参考范围上限） |
| `LOW` | `C78801` | Low | 偏低（低于参考范围下限） |
| `ABNORMAL` | `C78802` | Abnormal | 异常（常用于定性/等级结果超出 `LBSTNRC`） |

### 5.2 `LBSPCCND` — `SPECCOND`（`C78733`，Extensible = Yes）

常用 Submission Value：`HEMOLYZED`（`C70720` 溶血）、`ICTERIC`（`C98744` 黄疸）、`LIPEMIC`（`C70715` 脂血）、`CLOTTED`（`C78724` 凝固）、`CONTAMINATED`（污染）、`INSUFFICIENT`（量不足）、`TURBID`（浑浊）、`THAWED`（解冻）、`DILUTED`（稀释）。

### 5.3 `NY`（`C66742`，封闭）与 `ND`（`C66789`，封闭）在 LB 的精准约束

| 变量 | 绑定 CT | 允许提交的值 | 严禁提交的值 |
|---|---|---|---|
| `LBSTAT` | `ND` (`C66789`) | **`NOT DONE`** 或空 | `MISSING`、`ND`、`N/A` |
| `LBFAST` | `NY` (`C66742`) | `Y`、`N`（空腹未知时按项目规定 `U` 或空） | `YES`、`NO`、`FASTING` |
| `LBCLSIG` *(v3.4)* | `NY` (`C66742`) | `Y`、`N` 或空 | `CS`、`NCS`、`YES`、`NO` |
| `LBLOBXFL` / `LBBLFL` / `LBDRVFL` / `LBPTFL` | `NY` (`C66742`) | **`Y` 或空** | **`N`**、`U`、`NA` |
| **`LBSPCUFL`** *(v3.4)* | `NY` (`C66742`) | **`N` 或空**（不可用填 `N`，可用留空！） | **`Y`** |

---

## 6. `LBSTRESC` 常见定性 / 半定量标准结果（无单一独立强制 CT）

> [!note] 说明
> `C102580` 并非现行 CDISC CT 独立官方 Codelist；下表归纳临床常用定性/半定量标准化结果值供参考，实际提交以项目锁定 CT 与 Define-XML 声明为准。

| 类别 | 原始常见写法 (`LBORRES`) | 推荐标准值 (`LBSTRESC`) | 中文含义 | `LBSTRESN` |
|---|---|---|---|---|
| 阴阳性 | `-`、`NEG`、`NONE`、`NEGATIVE` | `NEGATIVE` | 阴性 | 留空 |
| 阴阳性 | `+`、`POS`、`POSITIVE` | `POSITIVE` | 阳性 | 留空 |
| 存在性 | `ABSENT` / `PRESENT` | `ABSENT` / `PRESENT` | 不存在 / 存在 | 留空 |
| 反应性 | `NONREACTIVE` / `REACTIVE` | `NONREACTIVE` / `REACTIVE` | 无反应性 / 有反应性 | 留空 |
| 半定量 | `TRACE`、`TR` | `TRACE` | 微量/弱阳 | 留空 |
| 半定量 | `1+`、`+1`、`+`（按层级） | `1+` / `2+` / `3+` / `4+` | 1+ ~ 4+ | 留空 |
| 量级词 | `SMALL` / `MODERATE` / `LARGE` | `SMALL` / `MODERATE` / `LARGE` | 少量 / 中量 / 大量 | 留空 |
| 正常性 | `WNL`、`NORM`、`NORMAL` | `NORMAL` | 正常 | 留空 |
| 正常性 | `ABN`、`ABNORMAL` | `ABNORMAL` | 异常 | 留空 |
| 灰区/不确定 | `EQUIVOCAL`、`BORDERLINE`、`INDETERMINATE` | 原词全大写 | 可疑 / 临界 / 不确定 | 留空 |
| 带比较符的数值 | `<0.1` | 同单位保留 `<0.1`，换单位时换算界限并保留比较符 | 低于给定界限 | 留空 |
| 定性文字 | `BLQ`、`NOT DETECTED` | 按实验室定义分别标准化，不能直接互换 | 低于定量限与未检出含义不同，区分 `--LLOQ` 与 `LBLLOD`（第 196、243 页） | 留空 |

---

## 7. SDTMIG v3.4 新增变量的配套受控术语速查

> [!important] 写 Spec 必核对：不要把简称当正式 CT 值！
> IG 3.4 LB Example 3（p.247）中将 `LBRESSCL`/`LBRESTYP` 简写为 `Ord`/`PrThr`（那是 LOINC 简写），正式提交请使用 Example 1 与 NCI CT 的**完整 Submission Value**（如下表）。

| 变量名 | Codelist (NCI Code) | 常用 / IG 3.4 官方案例值 | 说明 |
|---|---|---|---|
| `LBRESSCL` | `RSLSCLRS` (`C177910`) | `QUANTITATIVE`、`ORDINAL`、`NOMINAL`、`NARRATIVE` | 结果量表（⚠️ Appendix E 误印为 `LBRSLSCL`） |
| `LBRESTYP` | `RESTYPRS` (`C179588`) | `MASS CONCENTRATION`、`SUBSTANCE CONCENTRATION`、`CATALYTIC CONCENTRATION`、`NUMBER CONCENTRATION`、`NUMBER FRACTION`、`RATIO`、`PRESENCE OR THRESHOLD`、`LOG SUBSTANCE CONCENTRATION` | 结果属性类型（配合 LOINC 映射） |
| `LBCOLSRT` | `COLSTYP` (`C177908`) | `MEAN, ARITHMETIC`、`MEAN, GEOMETRIC`、`MEDIAN`、`MINIMUM`、`MAXIMUM`、`SUM` | 仅供应商上报的汇总值填此列 |
| `LBTSTOPO` | `TSTOPOBJ` (`C181170`) | `SCREEN`、`CONFIRM`、`QUANTIFY` | IG Example 4 筛查→确认→定量 |
| `LBTSTCND` | `TESTCOND` (`C181175`) | `1 DAY COLD INCUBATION`、`COLLAGEN INDUCED`（IG 示例，2026-09-25 需按扩展处理） | IG Example 1 Rows 7 & 10 [SDTM CT 2026-09-25 第 1619 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-09-25.pdf#page=1619) |
| `LBTMTHSN` | `TSTMTHSN` (`C179589`) | `HIGH SENSITIVITY` | IG Example 1 Row 6（hs-CRP） |
| `LBANMETH` | `LBANMET` (`C160922`) | `CKD-EPI CREATININE FORMULA`、`MDRD 4 VARIABLE FORMULA`、`COCKCROFT-GAULT FORMULA`（以锁定 CT 为准） | 计算公式/二次分析方法 |

---

## 8. 常用 `UNIT`（`C71620`）易错大小写避坑对照

| ❌ 错误写法 | ✅ 正确 CT Submission Value | 原因 |
|---|---|---|
| `g/l`、`G/L`、`mg/mL` | `g/L` | 区分大小写；`mg/mL` 与 `g/L` 数学等价但 CT 仅收 `g/L`（Assumption 7） |
| `10*9/L`、`x10^9/L`、`K/uL` | `10^9/L` | 统一使用 `^` 幂次格式 |
| `μmol/L`、`mcmoI/L` | `umol/L` | ASCII 纯字符，用小写 `u` 代替 `μ` |
| `μg/L`、`mcg/L` | `ug/L` | ASCII 纯字符，用小写 `u` 代替 `μ` |
| `IU/l`、`iu/L` | `IU/L` | `IU` 与 `L` 必须大写 |
| `u/L`、`U/l` | `U/L` | `U` 与 `L` 必须大写 |
| `mm/hr`、`mm/H` | `mm/h` | 核对当期 CT（主流为 `mm/h`） |
| `SEC`、`seconds`、`sec` | `s` | `UNIT (C71620)` 标准提交值为 `s`（`sec` 仅同义词） |

---

## 相关笔记

- [[LB_实验室检查]]（主文档）
- [[07_受控术语与编码]]
- [[CT_通用_基础受控术语]]
- [[MB_微生物学样本]]
- [[IS_免疫原性样本评估]]
- [[09_DefineXML与Pinnacle21]]
- [[00_SDTM教程总索引]]
