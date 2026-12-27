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

> [!summary] 定位：写 PP Spec 的单点参考手册（无需再翻 IG 3.4）
> - `PP` 是 PK 数据的**“成品库”**：存放由 [[PC_药代动力学浓度]] 浓度-时间曲线计算得到的**药代动力学参数**（如 `AUCLST`、`AUCIFO`、`CMAX`、`TMAX`、`LAMZHL`、`CLFO`、`VZFO` 等）。
> - 本文档完整收录 **SDTMIG v3.4 Section 6.3.5.9.2（PDF 第 271–275 页）** 及 **Section 6.3.5.9.3（PC–PP `RELREC` 关联，PDF 第 275–284 页）** 的全部元数据、**26 个标准变量逐字规范（v3.4 相对 v3.3 新增 `PPANMETH`、`PPTPTREF`）**、另附 3 个按需/Key 追加 Timing 变量（`VISITNUM`/`VISIT`/`VISITDY`）、**5 套单位子码表规则**、官方 3 个 PP Examples + 4 种 `RELREC` 关联模式、Spec/SAS 实战、P21/cSDRG 与 IG 原书勘误。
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
> `PP.PPCAT` = **分析物名**（必须等于对应 `PC.PCTEST`！）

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
| Primary Keys | `STUDYID`, `USUBJID`, `PPTESTCD`, `PPCAT`, `VISITNUM`, `PPRFTDTC` | **源自 IG 3.4 Section 3.2.1.1（[ALL_Datasets_IG34.csv](../11_Spec模板库/ALL_Datasets_IG34.csv)）**；含分段 `AUCINT` 时业务唯一键还需加 `PPSTINT`、`PPENINT`、`PPSPEC`、`PPSCAT` |
| 是否有 `--SEQ` | **有**，`PPSEQ`（Req，Num） | 受试者内唯一 |
| 配套数据集 | `SUPPPP`（`supppp.xpt`）、`RELREC`（`relrec.xpt`） | `SUPPPP` 存共用模型条件；`RELREC` 回溯到 `PC` |
| 标准变量总数 | **26 个**（v3.3 为 24 个，**新增 2 个**） | **Req 6 / Exp 8 / Perm 12**；**Char 22 / Num 4** |
| 典型排序顺序 | `STUDYID, USUBJID, PPRFTDTC, PPCAT, PPSCAT, PPSPEC, PPTESTCD, PPSTINT, PPSEQ` | 最终按受试者递增生成 `PPSEQ` |

### 2.2 `VISITNUM` / `VISIT` / `VISITDY` 追加说明（必看）

IG 3.4 的 `PP` 26 变量标准规范表（p.271–272）中**未列出** `VISITNUM`、`VISIT`、`VISITDY`；但 **Section 3.2.1.1 的 PP Primary Keys 包含 `VISITNUM`**，且 IG 官方案例 **Example 1 和 Example 3 均实际使用了 `VISITNUM` 与 `VISIT`**。因此实操中**建议追加这 3 个 Timing 变量**（并在 Define-XML 明确声明），避免触发主键变量缺失检查。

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
| 1 | `STUDYID` | Study Identifier | Char | — | Identifier | Req | 研究唯一编号 |
| 2 | `DOMAIN` | Domain Abbreviation | Char | `PP` | Identifier | Req | 固定填 `PP` |
| 3 | `USUBJID` | Unique Subject Identifier | Char | — | Identifier | Req | 全研究唯一，与 `DM` 一致 |
| 4 | `PPSEQ` | Sequence Number | Num | — | Identifier | Req | 受试者内唯一数值序号 |
| 5 | `PPGRPID` | Group ID | Char | — | Identifier | Perm | 编组同一曲线/计算集的参数，供 `RELREC` 关联 `PC` |
| 6 | `PPTESTCD` | Parameter Short Name | Char | `(PKPARMCD)` | Topic | Req | ≤8 字符，绑 `C85839`，如 `AUCALL`、`AUCLST`、`CMAX`、`TMAX` |
| 7 | `PPTEST` | Parameter Name | Char | `(PKPARM)` | Synonym Qualifier | Req | ≤40 字符，绑 `C85493`，与 `PPTESTCD` 严格一一对应 |
| 8 | `PPCAT` | Parameter Category | Char | `*` | Grouping Qualifier | Exp | **对应 `PC.PCTEST`（分析物全名）**，如 `DRUG A PARENT` |
| 9 | `PPSCAT` | Parameter Subcategory | Char | `*` | Grouping Qualifier | Perm | 模型类型，如 `NON-COMPARTMENTAL`、`COMPARTMENTAL` |
| 10 | `PPORRES` | Result or Finding in Original Units | Char | — | Result Qualifier | Exp | 原始结果（字符型） |
| 11 | `PPORRESU` | Original Units | Char | `(PKUNIT)` `(PKUWG)` `(PKUWKG)` `(PKUDMG)` `(PKUDUG)` | Variable Qualifier | Exp | 按归一化类型选 5 套码表之一（见 4.2 / Assumption 3） |
| 12 | `PPSTRESC` | Character Result/Finding in Std Format | Char | — | Result Qualifier | Exp | 标准格式字符结果 |
| 13 | `PPSTRESN` | Numeric Result/Finding in Standard Units | Num | — | Result Qualifier | Exp | 标准单位数值结果；算不出留空 |
| 14 | `PPSTRESU` | Standard Units | Char | `(PKUNIT)` `(PKUWG)` `(PKUWKG)` `(PKUDMG)` `(PKUDUG)` | Variable Qualifier | Exp | 同 `PPORRESU` 规则；比值参数可空 |
| 15 | `PPSTAT` | Completion Status | Char | `(ND)` | Record Qualifier | Perm | 未能计算填 `NOT DONE`；有结果必须为空 |
| 16 | `PPREASND` | Reason Parameter Not Calculated | Char | — | Record Qualifier | Perm | 如 `INSUFFICIENT DATA` |
| 17 | `PPSPEC` | Specimen Material Type | Char | `(SPECTYPE)` | Record Qualifier | Exp | **多样本共同计算时必须留空！**（如血浆+尿算清除率） |
| 18 | `PPANMETH` 🆕 | Analysis Method | Char | `(PKANMET)` | Record Qualifier | Perm | **v3.4 新增**，绑 `C172330`；记录梯形积分公式或后协调比值分子/分母 |
| 19 | `TAETORD` | Planned Order of Element within Arm | Num | — | Timing | Perm | 元素在臂内的计划顺序 |
| 20 | `EPOCH` | Epoch | Char | `(EPOCH)` | Timing | Perm | 所属试验阶段 |
| 21 | `PPDTC` | Date/Time of Parameter Calculations | Char | ISO 8601 datetime or interval | Timing | Perm | 参数计算的**名义日期时间**（不是采样/给药日） |
| 22 | `PPDY` | Study Day of Parameter Calculations | Num | — | Timing | Perm | 计算日期相对 `RFSTDTC` 的研究日，无第 0 天 |
| 23 | `PPTPTREF` 🆕 | Time Point Reference | Char | — | Timing | Perm | **v3.4 新增**，参照点名称（如 `DAY 1 DOSE`），与 `PC.PCTPTREF` 对齐 |
| 24 | `PPRFTDTC` | Date/Time of Reference Point | Char | ISO 8601 datetime or interval | Timing | Exp | 必须等于对应 `PC.PCRFTDTC`；在 v3.4 Primary Keys 中 |
| 25 | `PPSTINT` | Planned Start of Assessment Interval | Char | ISO 8601 duration | Timing | Perm | 分段区间起点（相对 `PPRFTDTC`），如 `PT0M`、`PT24H` |
| 26 | `PPENINT` | Planned End of Assessment Interval | Char | ISO 8601 duration | Timing | Perm | 分段区间终点（相对 `PPRFTDTC`），如 `PT24H`、`PT48H` |

---

## 4. 受控术语（CT）与 5 套单位代码表速查（CodeLists Spec 直接抄）

### 4.1 `PP` 直接绑定的官方代码表

完整 **35 个高频 `PKPARMCD`/`PKPARM` 参数**（含 `AUCLST`、`AUCIFO`、`AUCIFP`、`AUCIFOD`、`AUCLSTD`、`AUCINT`、`AUCTAU`、`AUCPEO`、`AUCPEP`、`AUCPBEO`、`AUMCLST`、`AUMCIFO`、`CMAX`、`CMAXD`、`CMIN`、`CTROUGH`、`CAVG`、`CLST`、`TMAX`、`TLST`、`TLAG`、`LAMZ`、`LAMZHL`、`LAMZNPT`、`CLO`、`CLFO`、`VZO`、`VZFO`、`VSSO`、`MRTEVLST`、`MRTIBLST`、`RAAUC`、`RACMAX`）与全量单位/方法值均已收录于 [PC_PP_CodeLists_IG34.csv](../11_Spec模板库/PC_PP_CodeLists_IG34.csv)。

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
  2. **后协调表达比值（Post-coordination）**（IG Example 2 Row 4–5 经典用法）：不用在 `PPTEST` 里堆砌超长的 `"Ratio AUC of Drug Metabolite 1 to Drug Parent"`，只需填 **`PPTESTCD="RAAUC"`、`PPTEST="Ratio AUC"`**，同时用 **`PPANMETH="DRUG METABOLITE 1 TO DRUG PARENT"`** 说明分子与分母！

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
| Ex2 R4 | 4 | — | RAAUC | Ratio AUC | DRUG METABOLITE 1 | NCA | 1.07 | | 1.07 | 1.07 | | PLASMA | DRUG METABOLITE 1 TO DRUG PARENT | | | 2001-02-01T12:00 | | |
| Ex3 R4 | 4 | DRUGA_DAY1 | AUCINT | AUC from T1 to T2 | DRUG A PARENT | | 43.6 | h*ng/mL | 43.6 | 43.6 | h*ng/mL | PLASMA | | DAY 1 | 2001-02-25 | 2001-02-01T08:00 | `PT0M` | `PT24H` |
| Ex3 R13 | 20 | DRUGA_DAY14 | AUCINT | AUC from T1 to T2 | DRUG A PARENT | | 2.78 | h*ng/mL | 2.78 | 2.78 | h*ng/mL | PLASMA | | DAY 14 | 2001-02-25 | 2001-02-15T08:00 | `PT24H` | `PT48H` |

> [!warning] IG 3.4 原书 PP 章节排版勘误清单（千万别照抄！）
> 1. **Example 1（p.273）**：Row 1/4 的 `PPSTRESU` 误印为大写 `H`（标准值为小写 `h`）。
> 2. **Example 2（p.274）**：表头误印 `PPRFID`（应为 `PPREFID`）和 `PPNOMDY`（v3.4 规范表无此变量）；且 Row 6–7 `PPSEQ` 重新从 `1、2` 编号（与 Row 1–2 冲突！）。
> 3. **Example 3（p.275）**：Row 6 `VZFO` `PPORRES=256 L` 却误印 `PPSTRESC=256000`、`PPSTRESU=L`；Row 7 `CLFO` `PPORRES=20.2 L/hr` 却误印 `PPSTRESC=20200`、`PPSTRESU=L/h`（数值乘了 1000 但标准单位忘了换算为 mL！）。
> 4. **Section 6.3.5.9.3 `PC-PP` 关联表（p.276–278）**：`PC` 表多印了 `PCBLFL`（PC 规范表无此列）；`PP` 表 Row 1–6 的 `PPTESTCD` 错列印成 `TMAX`/`CMAX`/`AUC`/`OTHER`；Method A Row 3 把 `PC` 的 `IDVAR` 误印成 `PPGRPID`（应为 `PCGRPID`）；Method B Row 13/26 把 `PP` 的 `RDOMAIN` 误印成 `PC`（应为 `PP`），Row 26 `IDVARVAL` 和 `RELID` 也错拷了 Day 1 的值。

---

## 8. Spec 撰写与 SAS 编程派生实战手册

### 8.1 编写 PP Spec 的 5 项必检清单

1. **确认是否纳入 `VISITNUM`/`VISIT`**：推荐纳入并在 Define-XML 声明，以对齐 v3.4 Primary Keys。
2. **映射 `PPTESTCD`/`PPTEST` 到 `C85839`/`C85493`**：核实 Phoenix WinNonlin / PKNCA 原始参数名到 CDISC 标准代码的映射表。
3. **核对 5 套单位子码表**：为每个参数逐一标记属于 `PKUNIT`/`PKUDMG`/`PKUDUG`/`PKUWG`/`PKUWKG` 哪一套（及无量纲比值置空）。
4. **明确 `PPSPEC` 留空条件与 `PPTPTREF`/`PPRFTDTC` 对齐**：明确哪些清除率是多样本综合参数。
5. **规划 `RELREC` 策略与 `SUPPPP`**：记录剔除点规则（Method A–D 或数据集级），并在 `SUPPPP` 预留 `PKCOND` 等共用属性。

### 8.2 SAS 关键派生参考代码（UTF-8 中文注释）

> **实跑核查**　`nca_out` 含与 PC 按同一给药事件匹配的 PPTPTREF、PPRFTDTC。本项目将单侧缺失转入 `pp_ref_review` 待核，这条检查不改变 IG 的 Core。不能用统一的给药标签覆盖不同周期。

```sas
/* 假设 nca_out 为 Phoenix WinNonlin / PKNCA 导出的参数宽表转长表后数据 */
/* 并已合并 pc_ref（唯一提取 USUBJID + PPCAT(=PCTEST) + PPTPTREF(=PCTPTREF) -> PPRFTDTC）及 dm(RFSTDTC) */
data pp_step1 pp_ref_review;
    length PPTESTCD $8 PPTEST PPCAT PPSCAT PPSPEC $40
           PPANMETH $60 PPORRES PPSTRESC $200 PPORRESU PPSTRESU $40
           PPSTAT $8 PPREASND $200 PPSTINT PPENINT $20;
    set nca_out;
    /* 两列同取自核实后的给药参照表，缺一时隔离核查，不从日期猜测名称。 */
    if missing(pprftdtc) ne missing(pptptref) then do;
        output pp_ref_review;
        delete;
    end;

    /* 1. v3.4 新增字段赋值：算法须取自实际 NCA 软件设置（勿按参数名硬编码，亦勿混写 LIN-LOG 与 Linear-up log-down） */
    if PPTESTCD in ('AUCALL', 'AUCLST', 'AUCIFO', 'AUCIFP', 'AUCINT', 'AUCTAU') then
        PPANMETH = strip(nca_method_ct); /* 须严格映射至实际采用的 C172330 提交值（含 METHOD 后缀） */
    else if PPTESTCD in ('RAAUC','RACMAX') and not missing(ratio_desc) then
        PPANMETH = strip(ratio_desc);    /* 后协调表达：分子 TO 分母 */

    /* 2. 多样本综合计算参数（如血浆+尿计算的肾清除率/总清除率）PPSPEC 置空 */
    if PPTESTCD in ('CLO', 'CLR') and multi_spec_flag = 'Y' then call missing(PPSPEC);

    /* 3. 分段参数 AUCINT 必填 PPSTINT / PPENINT；整曲线参数必须置空 */
    if PPTESTCD ne 'AUCINT' then call missing(PPSTINT, PPENINT);

    /* 4. 处理无法计算的参数（禁止填 0） */
    /* nca_out.raw_status 为来源状态，只有明确未做且没有结果时才映射。 */
    if upcase(strip(raw_status))='NOT DONE' and cmiss(raw_num,raw_char)<2 then do;
        put 'ERROR: 未做状态与参数结果冲突。' usubjid= pptestcd=;
        abort cancel;
    end;
    if upcase(strip(raw_status))='NOT DONE' then do;
        PPSTAT   = 'NOT DONE';
        PPREASND = strip(raw_reasnd);
        call missing(PPORRES, PPORRESU, PPSTRESC, PPSTRESN, PPSTRESU);
    end;
    else if not missing(raw_num) then do;
        call missing(PPSTAT, PPREASND);
        PPORRES = strip(raw_char);
        /* 仅在明确同单位或命中换算因子时才写 PPSTRESN/PPSTRESC，防止缺系数时写出字符 '.' */
        if not missing(conv_factor) then do;
            PPSTRESN = raw_num * conv_factor;
            PPSTRESC = strip(put(PPSTRESN, best32.));
        end;
        else do;
            call missing(PPSTRESN, PPSTRESC);
            put "WARN" "ING: [PP_CONV] 缺少单位换算系数，待核查: " USUBJID= PPTESTCD= PPORRESU= PPSTRESU=;
        end;
    end;
    else do;
        call missing(PPSTAT,PPREASND,PPSTRESN);
        PPORRES=strip(raw_char);
        PPSTRESC='';
        put 'WARNING: 参数结果或状态待核，保留原文供复核。' usubjid= pptestcd= raw_status= raw_reasnd=;
    end;

    /* 5. PPDY 基于参数计算日期 PPDTC 与 DM.RFSTDTC（无第 0 天） */
    if index(strip(PPDTC), '/') = 0 and prxmatch('/^\d{4}-\d{2}-\d{2}(T\d{2}(:\d{2}(:\d{2}(\.\d+)?)?)?(Z|[+-]\d{2}:\d{2})?)?$/', strip(PPDTC)) and index(strip(RFSTDTC), '/') = 0 and prxmatch('/^\d{4}-\d{2}-\d{2}(T\d{2}(:\d{2}(:\d{2}(\.\d+)?)?)?(Z|[+-]\d{2}:\d{2})?)?$/', strip(RFSTDTC)) then do;
        _ppdt = input(substr(strip(PPDTC), 1, 10), ?? yymmdd10.);
        _rfdt = input(substr(strip(RFSTDTC), 1, 10), ?? yymmdd10.);
        if nmiss(_ppdt, _rfdt) = 0 then
            PPDY = (_ppdt - _rfdt) + (_ppdt >= _rfdt);
    end;
    output pp_step1;
run;
```

---

## 9. 与其他域的跨表一致性勾稽矩阵

| 对照域 | 关联键 | 必须满足的一致性规则 |
|---|---|---|
| [[PC_药代动力学浓度]] | `USUBJID`, `PPCAT`=`PCTEST`, `PPRFTDTC`=`PCRFTDTC`, `PPTPTREF`=`PCTPTREF` | 每条 PP 曲线须能在 `PC` 中找到对应浓度记录；通过 `RELREC`（`PCGRPID`/`PCSEQ` ↔ `PPGRPID`/`PPSEQ`）文档化精确来源 |
| [[EX_暴露]] | `USUBJID`, `PPRFTDTC` ↔ `EXSTDTC` | 曲线参考零点通常对应给药时间；剂量归一化参数的分母剂量须与 `EX.EXDOSE` 一致 |
| [[DM_人口学]] | `STUDYID`, `USUBJID` | 所有 `USUBJID` 必须在 `DM` 中存在；`PPDY` 基于 `DM.RFSTDTC` |
| [[SUPP_补充限定]]（`SUPPPP`） | `IDVAR="PPSEQ"`, `IDVARVAL` | 稳态/单剂量条件（`PKCOND`）、权重、拟合指数数等共用属性放 `SUPPPP` |
| [[LB_实验室检查]] / [[IS_免疫原性样本评估]] | — | 互斥域边界：PK 参数仅入 `PP` |

---

## 10. 常见错误清单 + Pinnacle 21 核查对照与 cSDRG 模板

> **区分 SD1245 与 SD1282**　IG 3.4 第 272 页区分给药参照名称、参照时间和计划评估区间。第 273–274 页示例没有逐一展示所有可选字段。假设 5 允许追加适用的时间变量。能否增加 PPTPT、PPTPTNUM 或 PPELTM，取决于方案是否给参数本身定义了独立时点。
>
> ABC-001 两条 CMAX 都基于首次给药后 0–4 小时，PPSTINT 与 PPENINT 为 PT0H 和 PT4H。1、2、4 小时是 PC 的采样时点，不能把观察到峰值的 2 小时写成 CMAX 的计划时点。FDA 2508.1 在保留 PPTPTREF 时提示 SD1282，移除名称但保留 PPRFTDTC 时改报 SD1245。本例保留与 PC 一致的参照点，在 cSDRG 中说明。

### 10.1 高频错误快速自查表

| 编号 | 常见错误 | 正确做法 |
|---|---|---|
| 1 | `PPCAT` 与 `PC.PCTEST` 拼写/大小写不一致 | 直接从 `PC.PCTEST` 派生 `PPCAT` |
| 2 | 仍按 v3.3 24 变量旧模板建表，遗漏 `PPANMETH`/`PPTPTREF` | 对齐 v3.4 26 变量规范（见第 3 节） |
| 3 | `PPANMETH` 简写为 `LINEAR TRAPEZOIDAL`（缺 `METHOD`） | 使用 `C172330` 官方值（含 `METHOD` 后缀） |
| 4 | 归一化参数误选 `PKUNIT` 或混用剂量/体重子码表 | 严格按 Assumption 3 对应 `PKUDMG`/`PKUDUG`/`PKUWG`/`PKUWKG` |
| 5 | 血浆+尿计算的清除率仍硬填 `PPSPEC="PLASMA"` | 多样本综合计算参数必须将 `PPSPEC` 留空 |
| 6 | 给 `CMAX`/`TMAX` 也填了 `PPSTINT`/`PPENINT` | 仅 `AUCINT` 等分段区间参数填写 |
| 7 | `LAMZHL` 点数不足硬填 `0` | 填 `PPSTAT="NOT DONE"`、`PPREASND="INSUFFICIENT DATA"` |
| 8 | `PPORRESU` 单位变了但 `PPSTRESN` 漏乘/多乘换算因子（类似 IG Ex3 勘误） | 建立自动化量纲交叉 QC 检查（如 `CMAX` 与 `PCSTRESN` 最大值量级核对） |

### 10.2 高频 Pinnacle 21（SDTMIG 3.4）核查提示与 cSDRG 说明模板

| 检查点（编号与级别以目标 P21 规则库为准） | 触发原因 | cSDRG / 修复处理 |
|---|---|---|
| 主键唯一性检查点（默认键重复；具体规则号以目标 P21 规则库为准） | 同一曲线下多条 `AUCINT`（不同 `PPSTINT`/`PPENINT`）或不同 `PPSCAT` | Primary Keys 未含区间变量属 IG 定义限制，在 cSDRG 说明完整自然键含 `PPSTINT`/`PPENINT`/`PPSCAT` |
| `PPSPEC` 为空 | 多样本联合计算参数（如 `CLO`/`CLR`） | IG 明确要求留空，在 cSDRG 列示受影响的 `PPTESTCD` 即可 |
| `CT2002`（`PKPARMCD`/`PKUNIT`/`PKANMET` 不匹配） | 使用旧版 `MRTLAST`、大写 `H` 或缺 `METHOD` 后缀 | 对照 [PC_PP_CodeLists_IG34.csv](../11_Spec模板库/PC_PP_CodeLists_IG34.csv) 逐项修正 |
| `VISITNUM` 不在 PP 规范表 | 追加了 `VISITNUM`/`VISIT` | 在 Define-XML 说明系按 Section 3.2.1.1 PP Primary Keys 及 IG Ex1/Ex3 追加 |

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
| Primary Keys | 不含 `PPRFTDTC`（旧版差异） | **`STUDYID, USUBJID, PPTESTCD, PPCAT, VISITNUM, PPRFTDTC`**（[ALL_Datasets_IG34.csv](../11_Spec模板库/ALL_Datasets_IG34.csv)） | 注意是 `PPRFTDTC` 而非 `PPTPTREF`！且需核查是否追加 `VISITNUM` |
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

> [!question]- 2. 为什么 `PP.PPCAT` 必须等于 `PC.PCTEST` 而不是 `PP.PPTESTCD`？
> **答案**：因为 `PP` 的 Topic 变量 `PPTESTCD` 已经被 PK 参数名（如 `CMAX`、`AUCLST`）占用了，所以必须借助 `PPCAT` 标识“这个参数算的是哪个分析物”，并与 `PC.PCTEST` 严格一致才能回溯药时曲线。

> [!question]- 3. 计算肾清除率 `CLR` 或总清除率 `CLO` 时若同时使用了血浆浓度和尿药数据，`PPSPEC` 应该填什么？
> **答案**：必须**留空（null）**！`PP` 规范明确规定当参数使用多种样本类型计算时 `PPSPEC` 留空，不能填 `"PLASMA; URINE"` 或只填 `"PLASMA"`。

> [!question]- 4. 用 `PPANMETH` 后协调表达“代谢物 1 与原型药的 AUC 比值”时，`PPTESTCD`、`PPTEST`、`PPANMETH`、`PPSTRESU` 分别怎么填？
> **答案**：`PPTESTCD="RAAUC"`、`PPTEST="Ratio AUC"`、`PPANMETH="DRUG METABOLITE 1 TO DRUG PARENT"`、`PPSTRESU` 留空（无量纲）。

> [!question]- 5. 按剂量 mg 归一化的 `AUCLSTD` 和按体重 kg 归一化的 `CLFO`，分别必须从哪个 NCI EVS 单位子码表取值？
> **答案**：按剂量 **mg** 归一化用 **`PKUDMG`（`C128685`）**；按体重 **kg** 归一化用 **`PKUWKG`（`C128683`）**。详见 `PP` Assumption 3。

> [!question]- 6. 在 `RELREC` 中关联 `PC` 和 `PP` 时，什么情况下才允许只写 2 行数据集级关联？如果某受试者仅在半衰期计算中剔除了第 8、9 两个时间点，应该用什么方案？
> **答案**：只有当**所有受试者的全部参数均使用了全部 PC 浓度记录**时，才可用 2 行数据集级关联（`PC.PCGRPID` ↔ `PP.PPGRPID`，`RELTYPE="MANY"`）。若仅部分参数剔除个别时间点（IG Example 3），必须改用**记录级 `RELREC`**（Method A/B/C/D）。

> [!question]- 7. `PP` 26 个标准变量表中没有 `VISITNUM`，为什么实际建模中强烈建议追加？PP 的 Primary Keys 第 6 个变量是 `PPTPTREF` 还是 `PPRFTDTC`？
> **答案**：因为 IG 3.4 Section 3.2.1.1（`ALL_Datasets`）定义的 `PP` Primary Keys 明确包含 `VISITNUM`，且 IG 官方案例 Ex1/Ex3 均使用了 `VISITNUM`/`VISIT`。另外，第 6 个 Primary Key 是 **`PPRFTDTC`**（不是 `PPTPTREF`）。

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
