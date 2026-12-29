---
title: PP 药代动力学参数（Pharmacokinetics Parameters）
tags:
  - SDTM
  - SDTMIG34
  - 发现类
  - PP
  - Spec参考
category: 发现类域
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
related:
  - "[[00_SDTM教程总索引]]"
  - "[[PC_药代动力学浓度]]"
  - "[[EX_暴露]]"
  - "[[DM_人口学]]"
  - "[[LB_实验室检查]]"
  - "[[IS_免疫原性样本评估]]"
  - "[[RELREC_记录关系]]"
  - "[[SUPP_补充限定]]"
created: 2026-12-06
updated: 2026-12-20
---

# PP 药代动力学参数（Pharmacokinetics Parameters）

> 域规范表 [IG 第 271 页](../../SDTMIG_v3.4.pdf#page=271) 至 [IG 第 272 页](../../SDTMIG_v3.4.pdf#page=272) · [来源索引](../../SDTMIG_v3.4_来源索引.md) · [变量与数据集出处](../../SDTMIG_v3.4_来源文件/变量逐行出处.md) · [规则及行号](../../SDTMIG_v3.4_来源文件/校验规则出处.md)
> 页码对应 IG 原表。中文释义、来源候选项、长度和项目示例包含教学补充。

> [!summary] 定位：写 PP Spec 的单点参考手册（无需再翻 IG 3.4）
> - `PP` 是 PK 数据的**“成品库”**：存放由 [[PC_药代动力学浓度]] 浓度-时间曲线计算得到的**药代动力学参数**（如 `AUCLST`、`AUCIFO`、`CMAX`、`TMAX`、`LAMZHL`、`CLFO`、`VZFO` 等）。
> - 本文档完整收录 **SDTMIG v3.4 Section 6.3.5.9.2（PDF 第 271–275 页）** 及 **Section 6.3.5.9.3（PC–PP `RELREC` 关联，PDF 第 275–284 页）** 的全部元数据、**26 个标准变量逐字规范（v3.4 相对 v3.3 新增 `PPANMETH`、`PPTPTREF`）**、另附 3 个按需追加 Timing 变量（`VISITNUM`/`VISIT`/`VISITDY`）、**5 套单位子码表规则**、官方 3 个 PP Examples + 4 种 `RELREC` 关联模式、Spec 要点、P21/cSDRG 与 IG 原书勘误。
> - Excel 可直接复制粘贴的 Spec 模板：[PP_Variables_IG34.csv](../11_Spec模板库/PP_Variables_IG34.csv)（26 标准变量 + 3 追加 Timing 变量）｜ [PC_PP_CodeLists_IG34.csv](../11_Spec模板库/PC_PP_CodeLists_IG34.csv)（含 **35 个高频 `PKPARMCD`/`PKPARM`** + 5 套 PK 单位码表 + `PKANMET` 等共 84 条数据）。

分类：发现类域 ｜ 总索引：[[00_SDTM教程总索引]] ｜ 药代配对：[[PC_药代动力学浓度]] ｜ 相关：[[EX_暴露]]、[[DM_人口学]]、[[RELREC_记录关系]]、[[SUPP_补充限定]]

---

## 1. PP 定位与边界（放什么 / 不放什么）

**核心判准**：PP 原文定义是 *"A findings domain that contains pharmacokinetic parameters derived from pharmacokinetic concentration-time (PC) data."* PP 是一个**派生数据集（Derived Dataset）**，每一行代表某受试者在某条药时曲线下、某种建模方法算出的一个 PK 参数。

| ✅ 放 PP | ❌ 不放 PP（应放哪里） |
|---|---|
| 暴露参数：`AUCALL`、`AUCLST`、`AUCIFO`、`AUCIFP`、`AUCINT`、`AUCTAU`、`CMAX`、`CMIN`、`CAVG`、`CTROUGH` | 实测时间点血药/尿药浓度、尿体积、pH → [[PC_药代动力学浓度]] |
| 时间与速率参数：`TMAX`、`TLST`、`TLAG`、`LAMZ`、`LAMZHL`、`MRTEVLST`、`MRTIBLST` | 给药剂量、途径、给药时间 → [[EX_暴露]] |
| 清除率/分布容积/比值：`CLO`、`CLFO`、`VZO`、`VZFO`、`VSSO`、`RAAUC`、`RACMAX` | 群体 PK（PopPK）典型值、个体间变异（ETA/OMEGA）→ 分析/建模提交包，非个体级 PP |
| 剂量/体重归一化参数：`AUCLSTD`、`AUCIFOD`、`CMAXD` 等 | 常规临床化验与抗药抗体滴度 → [[LB_实验室检查]]、[[IS_免疫原性样本评估]] |
| 数据不足无法拟合的计划参数（`PPSTAT="NOT DONE"` + `PPREASND`） | 全参数共用的建模条件（如指数个数、权重、稳态/单剂量条件 `PKCOND`）→ [[SUPP_补充限定]]（`SUPPPP`） |

> [!tip] 记住 `PP` 和 `PC` 主题变量的错位对应
> `PC.PCTESTCD`/`PCTEST` = **分析物名**（如 `DRGA_PAR`/`Drug A Parent`）
> `PP.PPTESTCD`/`PPTEST` = **PK 参数名**（如 `CMAX`/`Max Conc`）
> `PP.PPCAT` 应填对应曲线的分析物名，取自 `PC.PCTEST`（IG 第 271 页）。项目宜统一拼写和大小写，便于核对。

---

## 2. 数据集级元数据与物理结构（Datasets Spec 直接抄）

### 2.1 `Datasets` 表标准元数据

| 元数据属性 | 标准取值 | 备注 |
|---|---|---|
| Dataset Name | `PP` | 域缩写大写 |
| Filename | `pp.xpt` | SAS Transport V5 文件名小写 |
| Dataset Label | `Pharmacokinetics Parameters` | 官方描述；Findings 类 |
| Class | `FINDINGS` | 发现类（6.3.5 样本型发现类） |
| Structure | `One record per PK parameter per time-concentration profile per modeling method per subject` | 每个受试者、每条药时曲线、每种建模方法、每个 PK 参数一行 |
| Purpose | `Tabulation` | 制表数据集 |
| Repeating | `Yes` | 同一受试者多参数/多分析物/多周期重复 |
| IsReferenceData | `No` | 受试者级数据 |
| Primary Keys | `STUDYID`, `USUBJID`, `PPTESTCD`, `PPCAT`, `VISITNUM`, `PPRFTDTC` | 示例键见 [IG 3.4 第 19 页](../../SDTMIG_v3.4_来源文件/CDISC_登录下载/SDTMIG_v3.4-FINAL_2022-07-21.pdf#page=19) §3.2.1（[ALL_Datasets_IG34.csv](../11_Spec模板库/ALL_Datasets_IG34.csv)）。实际键按 [IG 3.4 第 20 页](../../SDTMIG_v3.4_来源文件/CDISC_登录下载/SDTMIG_v3.4-FINAL_2022-07-21.pdf#page=20) §3.2.1.1 核实。分段 AUC 需结合实际数据判断 PPSTINT、PPENINT、PPSPEC 和 PPSCAT 是否参与区分记录。 |
| 是否有 `--SEQ` | **有**，`PPSEQ`（Req，Num） | 受试者内唯一 |
| 配套数据集 | `SUPPPP`（`supppp.xpt`）、`RELREC`（`relrec.xpt`） | `SUPPPP` 存共用模型条件；`RELREC` 回溯到 `PC` |
| 标准变量总数 | **26 个**（v3.3 为 24 个，**新增 2 个**） | **Req 6 / Exp 8 / Perm 12**；**Char 22 / Num 4** |
| 典型排序顺序 | `STUDYID, USUBJID, PPRFTDTC, PPCAT, PPSCAT, PPSPEC, PPTESTCD, PPSTINT, PPSEQ` | 最终按受试者递增生成 `PPSEQ` |

### 2.2 `VISITNUM` / `VISIT` / `VISITDY` 追加说明（必看）

PP 的 26 个域表变量未列 VISITNUM、VISIT、VISITDY，见 [IG 3.4 第 271 页](../../SDTMIG_v3.4_来源文件/CDISC_登录下载/SDTMIG_v3.4-FINAL_2022-07-21.pdf#page=271) 至第 272 页。示例键见 [IG 3.4 第 19 页](../../SDTMIG_v3.4_来源文件/CDISC_登录下载/SDTMIG_v3.4-FINAL_2022-07-21.pdf#page=19) §3.2.1（[ALL_Datasets_IG34.csv](../11_Spec模板库/ALL_Datasets_IG34.csv)）。实际键按 [IG 3.4 第 20 页](../../SDTMIG_v3.4_来源文件/CDISC_登录下载/SDTMIG_v3.4-FINAL_2022-07-21.pdf#page=20) §3.2.1.1 核实。示例 1 和 3 使用 VISITNUM、VISIT，见 [IG 3.4 第 273 页](../../SDTMIG_v3.4_来源文件/CDISC_登录下载/SDTMIG_v3.4-FINAL_2022-07-21.pdf#page=273) 至第 275 页。按采集方式和记录粒度决定是否增加访视字段。计划访视按 TV 定义填值，非计划访视留空 VISITDY，见 [IG 3.4 第 42 页](../../SDTMIG_v3.4_来源文件/CDISC_登录下载/SDTMIG_v3.4-FINAL_2022-07-21.pdf#page=42)。

---

## 3. 26 个标准变量全量规范表（Variables Spec 直接抄）

### 3.1 功能分组速记导航（4 组共 26 个）

| 分组 | 回答的问题 | 包含变量 | 数量 |
|---|---|---|---|
| ① 标识类（Identifier） | 谁的哪条参数、归哪条曲线？ | `STUDYID`、`DOMAIN`、`USUBJID`、`PPSEQ`、`PPGRPID` | 5 |
| ② 主题与分组（Topic / Synonym / Grouping） | 哪个参数、哪个分析物、哪种模型？ | `PPTESTCD`、`PPTEST`、`PPCAT`、`PPSCAT` | 4 |
| ③ 结果、状态与方法（Result / Record / Variable Qualifiers） | 算出多少、什么单位、用哪种样本和算法？ | `PPORRES`、`PPORRESU`、`PPSTRESC`、`PPSTRESN`、`PPSTRESU`、`PPSTAT`、`PPREASND`、`PPSPEC`、`PPANMETH`（🆕 v3.4） | 9 |
| ④ 时间与评估区间（Timing） | 何时计算、对应哪次给药零点、评估哪段区间？ | `TAETORD`、`EPOCH`、`PPDTC`、`PPDY`、`PPTPTREF`（🆕 v3.4）、`PPRFTDTC`、`PPSTINT`、`PPENINT` | 8 |

### 3.2 官方物理顺序 26 变量逐字规范表（IG 3.4 p.271–272）

| # | Variable Name | Variable Label | Type | CT / Format | Role | Core | 要点说明 |
|---|---|---|---|---|---|---|---|
| 1 | `STUDYID` | Study Identifier | Char | — | Identifier | Req | 研究唯一编号 [IG 第 271 页](../../SDTMIG_v3.4.pdf#page=271) |
| 2 | `DOMAIN` | Domain Abbreviation | Char | `PP` | Identifier | Req | 固定填 `PP` [IG 第 271 页](../../SDTMIG_v3.4.pdf#page=271) |
| 3 | `USUBJID` | Unique Subject Identifier | Char | — | Identifier | Req | 全研究唯一，与 `DM` 一致 [IG 第 271 页](../../SDTMIG_v3.4.pdf#page=271) |
| 4 | `PPSEQ` | Sequence Number | Num | — | Identifier | Req | 受试者内唯一数值序号 [IG 第 271 页](../../SDTMIG_v3.4.pdf#page=271) |
| 5 | `PPGRPID` | Group ID | Char | — | Identifier | Perm | 编组同一曲线/计算集的参数，供 `RELREC` 关联 `PC` [IG 第 271 页](../../SDTMIG_v3.4.pdf#page=271) |
| 6 | `PPTESTCD` | Parameter Short Name | Char | `(PKPARMCD)` | Topic | Req | ≤8 字符，绑 `C85839`，如 `AUCALL`、`AUCLST`、`CMAX`、`TMAX` [IG 第 271 页](../../SDTMIG_v3.4.pdf#page=271) |
| 7 | `PPTEST` | Parameter Name | Char | `(PKPARM)` | Synonym Qualifier | Req | ≤40 字符，绑 `C85493`，与 `PPTESTCD` 严格一一对应 [IG 第 271 页](../../SDTMIG_v3.4.pdf#page=271) |
| 8 | `PPCAT` | Parameter Category | Char | `*` | Grouping Qualifier | Exp | **对应 `PC.PCTEST`（分析物全名）**，如 `DRUG A PARENT` [IG 第 271 页](../../SDTMIG_v3.4.pdf#page=271) |
| 9 | `PPSCAT` | Parameter Subcategory | Char | `*` | Grouping Qualifier | Perm | 模型类型，如 `NON-COMPARTMENTAL`、`COMPARTMENTAL` [IG 第 271 页](../../SDTMIG_v3.4.pdf#page=271) |
| 10 | `PPORRES` | Result or Finding in Original Units | Char | — | Result Qualifier | Exp | 原始结果（字符型） [IG 第 271 页](../../SDTMIG_v3.4.pdf#page=271) |
| 11 | `PPORRESU` | Original Units | Char | `(PKUNIT)` `(PKUWG)` `(PKUWKG)` `(PKUDMG)` `(PKUDUG)` | Variable Qualifier | Exp | 按归一化类型选 5 套码表之一（见 4.2 / Assumption 3） [IG 第 271 页](../../SDTMIG_v3.4.pdf#page=271) |
| 12 | `PPSTRESC` | Character Result/Finding in Std Format | Char | — | Result Qualifier | Exp | 标准格式字符结果 [IG 第 272 页](../../SDTMIG_v3.4.pdf#page=272) |
| 13 | `PPSTRESN` | Numeric Result/Finding in Standard Units | Num | — | Result Qualifier | Exp | 标准单位数值结果；算不出留空 [IG 第 272 页](../../SDTMIG_v3.4.pdf#page=272) |
| 14 | `PPSTRESU` | Standard Units | Char | `(PKUNIT)` `(PKUWG)` `(PKUWKG)` `(PKUDMG)` `(PKUDUG)` | Variable Qualifier | Exp | 同 `PPORRESU` 规则；比值参数可空 [IG 第 272 页](../../SDTMIG_v3.4.pdf#page=272) |
| 15 | `PPSTAT` | Completion Status | Char | `(ND)` | Record Qualifier | Perm | 未能计算填 `NOT DONE`；有结果必须为空 [IG 第 272 页](../../SDTMIG_v3.4.pdf#page=272) |
| 16 | `PPREASND` | Reason Parameter Not Calculated | Char | — | Record Qualifier | Perm | 如 `INSUFFICIENT DATA` [IG 第 272 页](../../SDTMIG_v3.4.pdf#page=272) |
| 17 | `PPSPEC` | Specimen Material Type | Char | `(SPECTYPE)` | Record Qualifier | Exp | **多样本共同计算时必须留空！**（如血浆+尿算清除率） [IG 第 272 页](../../SDTMIG_v3.4.pdf#page=272) |
| 18 | `PPANMETH` 🆕 | Analysis Method | Char | `(PKANMET)` | Record Qualifier | Perm | **v3.4 新增**，绑 `C172330`；记录梯形积分公式或后协调比值分子/分母 [IG 第 272 页](../../SDTMIG_v3.4.pdf#page=272) |
| 19 | `TAETORD` | Planned Order of Element within Arm | Num | — | Timing | Perm | 元素在臂内的计划顺序 [IG 第 272 页](../../SDTMIG_v3.4.pdf#page=272) |
| 20 | `EPOCH` | Epoch | Char | `(EPOCH)` | Timing | Perm | 所属试验阶段 [IG 第 272 页](../../SDTMIG_v3.4.pdf#page=272) |
| 21 | `PPDTC` | Date/Time of Parameter Calculations | Char | ISO 8601 datetime or interval | Timing | Perm | 参数计算的**名义日期时间**（不是采样/给药日） [IG 第 272 页](../../SDTMIG_v3.4.pdf#page=272) |
| 22 | `PPDY` | Study Day of Parameter Calculations | Num | — | Timing | Perm | 计算日期相对 `RFSTDTC` 的研究日，无第 0 天 [IG 第 272 页](../../SDTMIG_v3.4.pdf#page=272) [勘误阅读版第 2 页](../../SDTMIG_v3.4_官方勘误.pdf#page=2) |
| 23 | `PPTPTREF` 🆕 | Time Point Reference | Char | — | Timing | Perm | **v3.4 新增**，参照点名称（如 `DAY 1 DOSE`），与 `PC.PCTPTREF` 对齐 [IG 第 272 页](../../SDTMIG_v3.4.pdf#page=272) |
| 24 | `PPRFTDTC` | Date/Time of Reference Point | Char | ISO 8601 datetime or interval | Timing | Exp | 应与计算该参数所用关联记录的 `PC.PCRFTDTC` 相同。见 [IG 3.4 第 19 页](../../SDTMIG_v3.4_来源文件/CDISC_登录下载/SDTMIG_v3.4-FINAL_2022-07-21.pdf#page=19) 的示例键。 [IG 第 272 页](../../SDTMIG_v3.4.pdf#page=272) |
| 25 | `PPSTINT` | Planned Start of Assessment Interval | Char | ISO 8601 duration | Timing | Perm | 分段区间起点（相对 `PPRFTDTC`），如 `PT0M`、`PT24H` [IG 第 272 页](../../SDTMIG_v3.4.pdf#page=272) |
| 26 | `PPENINT` | Planned End of Assessment Interval | Char | ISO 8601 duration | Timing | Perm | 分段区间终点（相对 `PPRFTDTC`），如 `PT24H`、`PT48H` [IG 第 272 页](../../SDTMIG_v3.4.pdf#page=272) |

---

## 4. 受控术语（CT）与 5 套单位代码表速查（CodeLists Spec 直接抄）

### 4.1 `PP` 直接绑定的官方代码表

[PC_PP_CodeLists_IG34.csv](../11_Spec模板库/PC_PP_CodeLists_IG34.csv) 收录 **35 个常用 `PKPARMCD`/`PKPARM` 参数**、五类单位示例（`PKUNIT` 16 条、`PKUDMG` 2 条、`PKUDUG` 1 条、`PKUWG` 1 条、`PKUWKG` 2 条）及 4 个 `PKANMET` 方法值。单位仅为教学子集。例如 `mL/h` 在 SDTM CT 2024-09-27 与 2026-03-27 的 `PKUNIT` 中均有收录，配套 CSV 未列。正式选值时按假设 3 选择码表，再核对项目锁定版本。

| 目标变量 | Codelist Name | NCI C-Code | 可扩展 | 核心要点 |
|---|---|---|---|---|
| `DOMAIN` | `DOMAIN` | `C66734` | Yes | 固定填 `PP` |
| `PPTESTCD` | `PKPARMCD` | **`C85839`** | Yes | 参数短名，如 `AUCLST`、`AUCIFO`、`CMAX`、`TMAX`、`LAMZHL`、`CLFO`、`VZFO` |
| `PPTEST` | `PKPARM` | **`C85493`** | Yes | 参数长名，与 `PKPARMCD` 严格一一对应 |
| `PPANMETH` 🆕 | `PKANMET` | **`C172330`** | Yes | 官方值含 **`METHOD` 后缀**：`LINEAR TRAPEZOIDAL METHOD`、`LIN-LOG TRAPEZOIDAL METHOD`、`LINEAR UP LOG DOWN METHOD`、`LINEAR TRAPEZOIDAL - LOG INTERPOLATION METHOD` |
| `PPSPEC` | `SPECTYPE` | `C78734` | Yes | `PLASMA`、`SERUM`、`BLOOD`、`URINE`；多样本联合计算时留空 |
| `PPSTAT` | `ND` | `C66789` | No | `NOT DONE` 或空 |
| `EPOCH` | `EPOCH` | `C99079` | Yes | `SCREENING`、`TREATMENT`、`FOLLOW-UP` |

### 4.2 `PPORRESU` / `PPSTRESU` 的 5 套官方单位子码表（PP Assumption 3）

| 适用参数类型 | Codelist Name | NCI C-Code | 常用 Submission Value 示例 |
|---|---|---|---|
| 非归一化参数（默认） | `PKUNIT` | **`C85494`** | `ng/mL`、`ug/mL`、`h*ng/mL`、`h*ug/mL`、`h`、`L`、`L/h`、`mL/min`、`/h`、`%` |
| 按体重（**g**）归一化 | `PKUWG` | **`C128684`** | `(L/h)/g`（多见于非临床/特殊体重归一化） |
| 按体重（**kg**）归一化 | `PKUWKG` | **`C128683`** | `(L/h)/kg`、`L/kg` |
| 按剂量（**mg**）归一化 | `PKUDMG` | **`C128685`** | `h*ng/mL/mg`、`ng/mL/mg` |
| 按剂量（**ug**）归一化 | `PKUDUG` | **`C128686`** | `day*ng/mL/ug`（`C112247`） |

> [!important] 常见拼写陷阱：`MRTEVLST`/`MRTIBLST` vs `MRTLAST`、`H` vs `h`、`METHOD` 后缀
> - 正式 NCI EVS `PKPARMCD` 中，平均滞留时间区分给药途径：`MRTEVLST`（血管外）、`MRTIBLST`（静脉推注）与 `MRTICLST`（静脉输注），旧资料常见的 `MRTLAST` 或非官方 `MRTIVLST` 易触发 CT 校验提示，需核对项目锁定版本。
> - 时间单位在 `PKUNIT` 中为**小写 `h`**（勿用大写 `H`，IG Example 1 Row 1/4 误印为 `H`）。
> - `PPANMETH` 绑定 `C172330 (PKANMET)`，正式提交值为 `LINEAR TRAPEZOIDAL METHOD` / `LIN-LOG TRAPEZOIDAL METHOD`（含 `METHOD` 后缀，勿简写）。

---

## 5. IG 3.4 官方 5 条 Assumptions 逐条精讲（PDF p.272–273）

1. **PP 是派生数据集（Assumption 1）**：可来源于不同结构的分析数据集（如 Phoenix WinNonlin 宽表导出），申办方需将其归一化为竖表（长表）结构适配 SDTM `PP`。
2. **全参数共用模型信息放 `SUPPPP`（Assumption 2）**：如指数个数（number of exponents）、模型权重（model weighting）、给药条件（`PKCOND`，如单剂量 vs 稳态）等。
3. **5 套归一化单位码表（Assumption 3）**：按非归一化（`PKUNIT`）、按剂量 mg/ug（`PKUDMG`/`PKUDUG`）、按体重 g/kg（`PKUWG`/`PKUWKG`）分别选择子码表，严禁混用。
4. **子码表避免同一概念重复冲突（Assumption 4）**：CDISC PK CT 规则通过多套子码表支持不同 PK 分析亚型的精确单位表达；最新规则见 CDISC 官网 CT 页面。
5. **通用限定词扩展与排除（Assumption 5）**：可按需添加 Identifier、Timing（如 `VISITNUM`/`VISIT`）及 Findings 通用限定词，但一般不使用 `--BODSYS`、`--SEV`。

---

## 6. 三大核心难点深度剖析

### 6.1 难点一：`PPSCAT` vs `PPANMETH`（以及后协调表达比值 `RAAUC`）

- **`PPSCAT`** 回答“**哪类模型**”：`NON-COMPARTMENTAL`（或 `NCA`）、`COMPARTMENTAL`。
- **`PPANMETH`（🆕 v3.4）** 回答“**具体算法/公式**”：
  1. 梯形积分方法：`LIN-LOG TRAPEZOIDAL METHOD`、`LINEAR TRAPEZOIDAL METHOD`、`LINEAR UP LOG DOWN METHOD`；
  2. **比值的后协调表达**（IG Example 2，第 273–274 页）。用 `PPTESTCD="RAAUC"`、`PPTEST="Ratio AUC"` 标识参数，`PPANMETH="DRUG METABOLITE 1 TO DRUG PARENT"` 表示代谢物 1 为分子、原型药为分母。按该方向复算时请看第 7.1 节的原表核对说明。

### 6.2 难点二：`PPTPTREF` 与 `PPRFTDTC` 配对 + 多样本 `PPSPEC` 留空规则

- **`PPTPTREF`（Perm）** 与 **`PPRFTDTC`（Exp）** 在本例配对使用，直接对应 `PC.PCTPTREF` 与 `PC.PCRFTDTC`：前者是人类可读的参照点名（`DAY 1 DOSE`），后者是实际零点时间戳（`2001-02-01T08:00`）。
- **`PPSPEC` 何时必须留空**：若某参数由**单一样本**计算（如仅血浆），填 `PLASMA`；若由**多种样本联合计算**（如同时使用血浆浓度和尿液排出量计算肾清除率 `CLR` 或总清除率 `CLO`），则 **`PPSPEC` 必须留空**（IG Example 1 Row 6/12/18/24）。

### 6.3 难点三：`PC` ↔ `PP` 在 `RELREC` 中的数据集级与 4 种记录级关联（Section 6.3.5.9.3, p.275–284）

申办方**必须**记录计算每个 PP 参数使用了哪些 PC 浓度记录（在分析元数据或 `RELREC` 中）。IG 3.4 给出 **1 种数据集级 + 4 种记录级** 方案：

| 场景 / 方案 | `RELREC` 写法 | 优缺点与适用条件 |
|---|---|---|
| **数据集级关联（最简）** | 仅 **2 行**：`PC` / `PCGRPID` / `MANY` / `A` 与 `PP` / `PPGRPID` / `MANY` / `A`（`USUBJID`、`IDVARVAL` 均留空） | **前提**：所有受试者的**全部参数**都使用了**全部 PC 时间点浓度**；`--GRPID` 须唯一区分分析物×参考时间点 |
| **记录级 Method A（多对多）** | `PC.PCGRPID` ↔ `PP.PPGRPID`（同一 `RELID`） | 记录数最少；需在 `PC` 和 `PP` 两端都构建 `--GRPID`（被剔除的 PC 点单独标如 `EXCLUDE` 或 `DY1_DRGX_B`） |
| **记录级 Method B（一对多）** | `PC.PCSEQ` ↔ `PP.PPGRPID` | 混合法：仅需在 `PP` 端赋 `PPGRPID`，适合中等复杂度（如 Example 1–3） |
| **记录级 Method C（多对一）** | `PC.PCGRPID` ↔ `PP.PPSEQ` | 混合法：仅需在 `PC` 端赋 `PCGRPID`，适合中等复杂度 |
| **记录级 Method D（一对一）** | `PC.PCSEQ` ↔ `PP.PPSEQ` | **无需**维护 `--GRPID`，完全依赖必填 `--SEQ`，最易通用化但 `RELREC` 行数最多（如 Example 4 各参数剔除点各异） |

```text
数据集级 RELREC 示例（全量使用场景）：
STUDYID  | RDOMAIN | USUBJID | IDVAR   | IDVARVAL | RELTYPE | RELID
ABC-123  | PC      |         | PCGRPID |          | MANY    | A
ABC-123  | PP      |         | PPGRPID |          | MANY    | A
```

---

## 7. IG 3.4 官方 Examples 精选解读（PDF p.273–275）

### 7.1 Example 1（Day 1 原药血浆/尿联合参数）+ Example 2（`PPANMETH` 后协调）+ Example 3（`AUCINT` 分段区间）

| 案例来源 | PPSEQ | PPGRPID | PPTESTCD | PPTEST | PPCAT | PPSCAT | PPORRES | PPORRESU | PPSTRESC | PPSTRESN | PPSTRESU | PPSPEC | PPANMETH | VISIT | PPDTC | PPRFTDTC | PPSTINT | PPENINT |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| Ex1 R1 | 1 | DAY1_PAR | TMAX | Time of CMAX | DRUG A PARENT | | 1.87 | h | 1.87 | 1.87 | `H`* | PLASMA | | DAY 1 | 2001-03-01 | 2001-02-01T08:00 | | |
| Ex1 R6 | 6 | DAY1_PAR | CLO | Total CL Obs | DRUG A PARENT | | 1.68 | L/h | 1.68 | 1.68 | L/h | *(空)* | | DAY 1 | 2001-03-01 | 2001-02-01T08:00 | | |
| Ex2 R1 | 1 | — | AUCINT | AUC from T1 to T2 | DRUG PARENT | NCA | 154.1 | h*ng/L | 154.1 | 154.1 | h*ng/L | PLASMA | LIN-LOG TRAPEZOIDAL METHOD | | | 2001-02-01T12:00 | | |
| Ex2 R4（原表值，见下方复算） | 4 | — | RAAUC | Ratio AUC | DRUG METABOLITE 1 | NCA | 1.07 | | 1.07 | 1.07 | | PLASMA | DRUG METABOLITE 1 TO DRUG PARENT | | | 2001-02-01T12:00 | | |
| Ex3 R4 | 4 | DRUGA_DAY1 | AUCINT | AUC from T1 to T2 | DRUG A PARENT | | 43.6 | h*ng/mL | 43.6 | 43.6 | h*ng/mL | PLASMA | | DAY 1 | 2001-02-25 | 2001-02-01T08:00 | `PT0M` | `PT24H` |
| Ex3 R13 | 20 | DRUGA_DAY14 | AUCINT | AUC from T1 to T2 | DRUG A PARENT | | 2.78 | h*ng/mL | 2.78 | 2.78 | h*ng/mL | PLASMA | | DAY 14 | 2001-02-25 | 2001-02-15T08:00 | `PT24H` | `PT48H` |

> [!warning] PP 示例核读与复算提示（保留原表数值，区分原文与教学复算）
> 1. **Example 1（p.273）**：Row 1/4 的 `PPSTRESU` 误印为大写 `H`（标准值为小写 `h`）。
>    原例的 `Time of CMAX` 为历史写法。按 SDTM CT 2024-09-27 和 2026-03-27，`PPTESTCD=TMAX` 对应 `PPTEST=Time of CMAX Observation`（C70919）。
> 2. **Example 2（p.274）**：表头误印 `PPRFID`（应为 `PPREFID`）和 `PPNOMDY`（v3.4 规范表无此变量）；且 Row 6–7 `PPSEQ` 重新从 `1、2` 编号（与 Row 1–2 冲突！）。
>    **比值复算**　原表第 4 行为 `1.07`。第 273 页明确分子为代谢物 1，分母为原型药。若按第 274 页第 2、1 行给出的同单位 AUC 并假设积分区间相同，`144.5 / 154.1 ≈ 0.94`。反向相除 `154.1 / 144.5 ≈ 1.07`。表中未展示完整计算输入，实际项目应核对积分区间、源数据及算法，不要根据这个数值倒置分子与分母。
> 3. **Example 3（第 275 页）**　按 `PPSTRESC`、`PPSTRESN`、`PPSTRESU` 的顺序，原表第 6 行 `VZFO` 为 `("256000", 256, "L")`，第 7 行 `CLFO` 为 `("20200", 20.2, "L/h")`。两行的字符结果与数值结果均不一致。按第 272 页变量定义，若沿用 L、L/h，可分别填 `("256", 256, "L")`、`("20.2", 20.2, "L/h")`。若改用 mL、mL/h，两列均须换算。仅凭原表无法确定作者原拟使用哪组单位。
> 4. **PC 与 PP 的关联（§6.3.5.9.3，第 276–278 页）**　原表将 4 个示例的 `--GRPID` 并列，实际提交只用适用的一列。第 277 页第 1–6 行 `PPGRPID (Example 4)` 依次为 `TMAX`、`CMAX`、`AUC`、`OTHER`、`OTHER`、`OTHER`。右侧 `PPTESTCD` 依次为 `TMAX`、`CMAX`、`AUCALL`、`LAMZHL`、`VZO`、`CLO`。读取时按表头分列。
>    **关联字段核对**　PC 示例含专表未列的 `PCBLFL`，适用性见 PC 讲义。Method A 第 3 行关联 PC 应用 `PCGRPID`。Method B 第 13、26 行按说明应关联 PP，使用 `RDOMAIN=PP`。第 26 行核对第 8 天的 `IDVARVAL=DY8DRGX` 和 `RELID=2`。

---

## 8. Spec 撰写要点

### 8.1 编写 PP Spec 的 5 项必检清单

1. **核对访视字段与实际键**　根据 PK 参数与访视的实际关联选择适用变量。用实交记录验证键唯一性，在 Define 说明纳入的列和键顺序。见 [IG 3.4 第 19 页](../../SDTMIG_v3.4_来源文件/CDISC_登录下载/SDTMIG_v3.4-FINAL_2022-07-21.pdf#page=19) 至第 21 页。
2. **映射 `PPTESTCD`/`PPTEST` 到 `C85839`/`C85493`**：核实 Phoenix WinNonlin / PKNCA 原始参数名到 CDISC 标准代码的映射表。
3. **核对 5 套单位子码表**：为每个参数逐一标记属于 `PKUNIT`/`PKUDMG`/`PKUDUG`/`PKUWG`/`PKUWKG` 哪一套（及无量纲比值置空）。
4. **明确 `PPSPEC` 留空条件与 `PPTPTREF`/`PPRFTDTC` 对齐**：明确哪些清除率是多样本综合参数。
5. **规划 `RELREC` 策略与 `SUPPPP`**：记录剔除点规则（Method A–D 或数据集级），并在 `SUPPPP` 预留 `PKCOND` 等共用属性。

> 参考时间与参照名称应对应 PC 中的同一次给药。分周期核对，不能用统一标签覆盖不同的给药事件。

---

## 9. 与其他域的跨表一致性勾稽矩阵

| 对照域 | 关联键 | 必须满足的一致性规则 |
|---|---|---|
| [[PC_药代动力学浓度]] | 受试者或样本池、分析物（`PCTEST` 对应 `PPCAT`）、给药参照点、相关标本及周期（可涉及多种标本） | 按项目映射确认分析物与曲线。必要时用 `RELREC` 关联 `PCGRPID`/`PCSEQ` 与 `PPGRPID`/`PPSEQ`，明确实际纳入的浓度记录。 |
| [[EX_暴露]] | `USUBJID`, `PPRFTDTC` ↔ `EXSTDTC` | 曲线参考零点通常对应给药时间；剂量归一化参数的分母剂量须与 `EX.EXDOSE` 一致 |
| [[DM_人口学]] | `STUDYID`, `USUBJID` | 所有 `USUBJID` 必须在 `DM` 中存在；`PPDY` 基于 `DM.RFSTDTC` |
| [[SUPP_补充限定]]（`SUPPPP`） | `IDVAR="PPSEQ"`, `IDVARVAL` | 稳态/单剂量条件（`PKCOND`）、权重、拟合指数数等共用属性放 `SUPPPP` |
| [[LB_实验室检查]] / [[IS_免疫原性样本评估]] | — | 互斥域边界：PK 参数仅入 `PP` |

---

## 10. 常见错误清单 + Pinnacle 21 核查对照与 cSDRG 模板

> **区分 SD1245 与 SD1282**　IG 3.4 第 272 页区分给药参照名称、参照时间和计划评估区间。第 273–274 页示例没有逐一展示所有可选字段。假设 5 允许追加适用的时间变量。能否增加 PPTPT、PPTPTNUM 或 PPELTM，取决于方案是否给参数本身定义了独立时点。
>
> [!example] 项目演练 · 以下数值与处理条件仅用于本例
> 教学示例 ABC-001 假定方案指定了评估窗口。两条 CMAX 都基于首次给药后 0–4 小时，PPSTINT 与 PPENINT 为 PT0H 和 PT4H。1、2、4 小时是 PC 的采样时点，不能把观察到峰值的 2 小时写成 CMAX 的计划时点。FDA 2508.1 在保留 PPTPTREF 时提示 SD1282，移除名称但保留 PPRFTDTC 时改报 SD1245。本例保留与 PC 一致的参照点，在 cSDRG 中说明。

### 10.1 高频错误快速自查表

| 编号 | 常见错误 | 正确做法 |
|---|---|---|
| 1 | 仅按名称直接连接，因大小写差异漏配，或因同名误配 | 项目宜从统一的分析物字典生成 `PC.PCTEST` 和 `PPCAT`。历史名称不同须核实映射，再核对受试者、标本和给药参照点。 |
| 2 | 仍按 v3.3 24 变量旧模板建表，遗漏 `PPANMETH`/`PPTPTREF` | 对齐 v3.4 26 变量规范（见第 3 节） |
| 3 | `PPANMETH` 简写为 `LINEAR TRAPEZOIDAL`（缺 `METHOD`） | 使用 `C172330` 官方值（含 `METHOD` 后缀） |
| 4 | 归一化参数误选 `PKUNIT` 或混用剂量/体重子码表 | 严格按 Assumption 3 对应 `PKUDMG`/`PKUDUG`/`PKUWG`/`PKUWKG` |
| 5 | 血浆+尿计算的清除率仍硬填 `PPSPEC="PLASMA"` | 多样本综合计算参数必须将 `PPSPEC` 留空 |
| 6 | 仅凭参数名决定是否填 `PPSTINT` 和 `PPENINT`，或用实测峰值时间代替计划边界 | 按方案和参数定义判断。分段 `AUCINT` 或限定窗口的 `CMAX` 可记录计划边界。整条曲线的 `CMAX`、`TMAX` 若无指定窗口，两列可留空。 |
| 7 | `LAMZHL` 点数不足硬填 `0` | 填 `PPSTAT="NOT DONE"`、`PPREASND="INSUFFICIENT DATA"` |
| 8 | 标准字符值与数值不一致，或单位换算遗漏 | 对可数值化的结果先核对 `PPSTRESC` 与 `PPSTRESN` 的数值，再按 `PPORRESU` 和 `PPSTRESU` 复算换算因子。清除率等复合单位要保留时间分母。 |

### 10.2 高频 Pinnacle 21（SDTMIG 3.4）核查提示与 cSDRG 说明模板

| 检查点（编号与级别以目标 P21 规则库为准） | 触发原因 | cSDRG / 修复处理 |
|---|---|---|
| 按概览示例键查重发现重复 | 同一曲线下多条 `AUCINT`（不同 `PPSTINT`/`PPENINT`）或不同 `PPSCAT` | 判断 PPSTINT、PPENINT、PPSCAT 等列是否需纳入实际键，按记录粒度验证唯一性并在 Define 描述。见 [IG 3.4 第 19 页](../../SDTMIG_v3.4_来源文件/CDISC_登录下载/SDTMIG_v3.4-FINAL_2022-07-21.pdf#page=19) 至第 21 页。 |
| `PPSPEC` 为空 | 多样本联合计算参数（如 `CLO`/`CLR`） | IG 明确要求留空，在 cSDRG 列示受影响的 `PPTESTCD` 即可 |
| `CT2002`（`PKPARMCD`/`PKUNIT`/`PKANMET` 不匹配） | 使用旧版 `MRTLAST`、大写 `H` 或缺 `METHOD` 后缀 | 对照 [PC_PP_CodeLists_IG34.csv](../11_Spec模板库/PC_PP_CodeLists_IG34.csv) 逐项修正 |
| `VISITNUM` 不在 PP 规范表 | 项目有访视信息但不确定是否追加 | 对照 [IG 3.4 第 19 页](../../SDTMIG_v3.4_来源文件/CDISC_登录下载/SDTMIG_v3.4-FINAL_2022-07-21.pdf#page=19) §3.2.1 的示例键及 [IG 3.4 第 273 页](../../SDTMIG_v3.4_来源文件/CDISC_登录下载/SDTMIG_v3.4-FINAL_2022-07-21.pdf#page=273) 至第 275 页的例 1、3，按实际粒度和可用访视信息判断。 |

> [!note] cSDRG 关于 `PC`–`PP` 关联与 `PPANMETH` 的标准说明模板
> *"Pharmacokinetic parameters in `PP` were derived via non-compartmental analysis (NCA) from plasma/urine concentration data in `PC`. Linear-up log-down trapezoidal rule is documented in `PPANMETH` (`C172330`). Records in `PP` are linked to the contributing concentration records in `PC` via `RELREC` using `[dataset-level PCGRPID-to-PPGRPID / record-level Method A/D]`. Parameters involving multiple specimen matrices (e.g., `CLO`) intentionally leave `PPSPEC` null per IG 3.4."*

---

## 11. SDTMIG v3.4 vs v3.3 差异清单（含 Appendix E 核对）

| 维度 | SDTMIG v3.3 | SDTMIG v3.4 | 影响与升级动作 |
|---|---|---|---|
| 章节位置 | Section 6.3 独立列出 | 归入 **Section 6.3.5.9.2**（`Specimen-based Findings Domains`） | 与 `PC` 合并为 PK 域对 |
| **新增变量 1** | — | **`PPANMETH`**（`Analysis Method`, Record Qualifier, Perm, **`(PKANMET)` / `C172330`**） | 记录 AUC 梯形算法及后协调比值分子/分母 |
| **新增变量 2** | — | **`PPTPTREF`**（`Time Point Reference`, Timing, Perm） | 与 `PPRFTDTC` 配对，对齐 `PC.PCTPTREF` |
| 标准变量总数 | 24 | **26（+2）** | 升级 Spec 必须补齐两列并声明 `C172330` |
| 示例键 | 末项为 PPTPTREF，见 [IG 3.3 第 19 页](../../SDTMIG_v3.4_来源文件/CDISC_登录下载/SDTMIG_v3.3_FINAL.pdf#page=19) | `STUDYID, USUBJID, PPTESTCD, PPCAT, VISITNUM, PPRFTDTC`，见 [IG 3.4 第 19 页](../../SDTMIG_v3.4_来源文件/CDISC_登录下载/SDTMIG_v3.4-FINAL_2022-07-21.pdf#page=19) | 3.4 示例末项为日期时间 PPRFTDTC。项目键按实际唯一性确定。 |
| Core / 单位码表 | Result 全 Exp；5 套单位码表 | 保持不变（`PKUNIT`/`PKUWG`/`PKUWKG`/`PKUDMG`/`PKUDUG`） | ISO 列描述细化为 `datetime or interval` / `duration` |

---

## 12. 原文页码速查与进阶自测题

### 12.1 原文页码速查（`SDTMIG_v3.4.pdf`）

| 内容模块 | PDF 页码 |
|---|---|
| Section 6.3.5.9.2 `PP` Description & 26-Variable Specification | p.271–272 |
| `PP` Assumptions (1–5) | p.272–273 |
| `PP` Example 1（Day 1 & Day 11 原药/代谢物、`CLO` 留空 `PPSPEC`） | p.273 |
| `PP` Example 2（`PPANMETH` 梯形法与 `RAAUC` 后协调 + `SUPPPP`） | p.273–274 |
| `PP` Example 3（`AUCINT` 与 `PPSTINT`/`PPENINT`） | p.274–275 |
| Section 6.3.5.9.3 Relating PP Records to PC Records（数据集级 + Method A–D） | p.275–284 |
| Appendix E Revision History（6.3.5 分组新增说明） | p.456 |

### 12.2 进阶自测题（7 题，点击展开答案）

> [!question]- 1. SDTMIG v3.4 相对 v3.3 在 `PP` 域新增了哪两个标准变量？分别属于什么 Role？
> **答案**：新增了 **`PPANMETH`**（`Analysis Method`，**Record Qualifier**，Perm，绑 `PKANMET`/`C172330`）和 **`PPTPTREF`**（`Time Point Reference`，**Timing**，Perm）。`PP` 标准变量总数由 24 增至 **26 个**。

> [!question]- 2. `PPCAT` 与 `PPTESTCD` 各自标识什么？怎样回溯至 `PC`？
> `PPTESTCD` 标识参数（如 `CMAX`），`PPCAT` 应填对应 `PC.PCTEST` 的分析物名。受控名称按术语来源保留大小写（第 4.3.2 节）。IG 未规定区分大小写的连接算法。即使名称完全相同，也要核对曲线归属和实际纳入的样本。

> [!question]- 3. 计算肾清除率 `CLR` 或总清除率 `CLO` 时若同时使用了血浆浓度和尿药数据，`PPSPEC` 应该填什么？
> **答案**：必须**留空（null）**！`PP` 规范明确规定当参数使用多种样本类型计算时 `PPSPEC` 留空，不能填 `"PLASMA; URINE"` 或只填 `"PLASMA"`。

> [!question]- 4. 用 `PPANMETH` 后协调表达“代谢物 1 与原型药的 AUC 比值”时，`PPTESTCD`、`PPTEST`、`PPANMETH`、`PPSTRESU` 分别怎么填？
> **答案**：`PPTESTCD="RAAUC"`、`PPTEST="Ratio AUC"`、`PPANMETH="DRUG METABOLITE 1 TO DRUG PARENT"`、`PPSTRESU` 留空（无量纲）。 代谢物 1 作分子，原型药作分母。按原表所列 AUC 且假定积分区间相同，复算约为 `0.94`，与原表 `1.07` 不一致，见第 7.1 节。

> [!question]- 5. 按剂量 mg 归一化的 `AUCLSTD` 和按体重 kg 归一化的 `CLFO`，分别必须从哪个 NCI EVS 单位子码表取值？
> **答案**：按剂量 **mg** 归一化用 **`PKUDMG`（`C128685`）**；按体重 **kg** 归一化用 **`PKUWKG`（`C128683`）**。详见 `PP` Assumption 3。

> [!question]- 6. 在 `RELREC` 中关联 `PC` 和 `PP` 时，什么情况下才允许只写 2 行数据集级关联？如果某受试者仅在半衰期计算中剔除了第 8、9 两个时间点，应该用什么方案？
> **答案**：只有当**所有受试者的全部参数均使用了全部 PC 浓度记录**时，才可用 2 行数据集级关联（`PC.PCGRPID` ↔ `PP.PPGRPID`，`RELTYPE="MANY"`）。若仅部分参数剔除个别时间点（IG Example 3），必须改用**记录级 `RELREC`**（Method A/B/C/D）。

> [!question]- 7. PP 域规范表未列 VISITNUM，示例为什么使用它？概览示例键的末项是什么？
> **答案**　[IG 3.4 第 19 页](../../SDTMIG_v3.4_来源文件/CDISC_登录下载/SDTMIG_v3.4-FINAL_2022-07-21.pdf#page=19) §3.2.1 展示的是示例键，末项是 PPRFTDTC。示例 1、3 用 VISITNUM 和 VISIT 表示相关访视。项目按数据粒度选择适用列，按 [IG 3.4 第 20 页](../../SDTMIG_v3.4_来源文件/CDISC_登录下载/SDTMIG_v3.4-FINAL_2022-07-21.pdf#page=20) §3.2.1.1 核对键。

---

## 相关笔记

- [[00_SDTM教程总索引]]
- [[PC_药代动力学浓度]]
- [[EX_暴露]]
- [[DM_人口学]]
- [[LB_实验室检查]]
- [[IS_免疫原性样本评估]]
- [[RELREC_记录关系]]
- [[SUPP_补充限定]]
- [[06_日期时间与ISO8601]]
- [[07_受控术语与编码]]
- [[09_DefineXML与Pinnacle21]]
- [[10_版本差异_v3.3与v3.4]]
