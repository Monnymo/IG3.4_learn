---
title: PP 药代动力学参数（Pharmacokinetics Parameters）
tags:
  - SDTM
  - SDTMIG34
  - 发现类
  - PP
category: 发现类域
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
related:
  - "[[00_SDTM教程总索引]]"
  - "[[PC_药代动力学浓度]]"
  - "[[EX_暴露]]"
  - "[[DM_人口学]]"
  - "[[SUPP_补充限定]]"
  - "[[RELREC_记录关系]]"
created: 2026-12-06
---

# PP 药代动力学参数（Pharmacokinetics Parameters）

> 一句话：PP 装的是“由浓度-时间曲线算出来的 PK 参数”——AUC、Cmax、Tmax、t1/2、CL、Vz 等；它**不是**实测浓度（实测浓度在 [[PC_药代动力学浓度]]），而是派生结果。
>
> 读者定位：零基础。读完能看懂 PP 的 spec、能区分 `PPCAT`（分析物）与 `PPSCAT`（模型类型）、能正确使用 `PPRFTDTC` 把参数与 PC 曲线对上、能处理单位归一化与“参数算不出来”的情况。版本基准为 SDTMIG v3.4，v3.3 仅作对照（第 8 节）。

分类：发现类域 ｜ 总索引：[[00_SDTM教程总索引]] ｜ 相关：[[PC_药代动力学浓度]]、[[EX_暴露]]、[[DM_人口学]]、[[SUPP_补充限定]]、[[RELREC_记录关系]]

---

## 1. 用途与适用场景

PP（Pharmacokinetics Parameters）属于 **Findings（发现类）**，原文定义：contains pharmacokinetic parameters derived from pharmacokinetic concentration-time (PC) data。它承载由 PC 浓度数据计算出的参数，常见包括：

- **暴露参数**：`AUCALL`（AUC All）、`AUCINT`（AUC from T1 to T2）、`CMAX`（Max Conc）；
- **时间参数**：`TMAX`（Time of CMAX）、`LAMZHL`（Half-Life Lambda z）；
- **清除/分布参数**：`CLO`（Total CL Obs）、`CLFO`（Total CL Obs by F）、`VZO`（Vz Obs）、`VZFO`（Vz Obs by F）、`VD`（Vol of Distribution）、`CL`（Clearance）；
- 其他由曲线衍生的参数。

**什么时候用 PP**：

- 数据来自 PK 分析（非房室分析 NCA 或房室模型），是“参数”而不是“浓度”；
- 需要把 PK 参数作为 SDTM 提交（即使分析时用 ADaM，PP 仍是 SDTM 侧的参数数据集）；
- 参数需要与 PC 曲线对应，供审阅者复算。

**什么时候不用 PP**：

- **实测浓度、样本属性** → [[PC_药代动力学浓度]]。
- **给药剂量/途径/时间** → [[EX_暴露]]。
- **临床化验** → [[LB_实验室检查]]。
- **PD/生物标志物**（如受体占据、酶抑制）→ 相应的 PD/生物标志物域。
- **群体 PK 的模型参数**（如群体典型值、个体间变异）→ 通常放分析数据集/专门结构，不是个体水平的 PP。

> **零基础提示：PP 是“算出来的”，所以它的很多规则和 PC 不一样。**
> PC 的结果是“测到的”，所以 `PCSTRESN` 是 Exp；PP 的结果是“算出来的”，`PPORRES` 可以空，值直接放 `PPSTRESC`/`PPSTRESN`。PP 也没有“原始样本”的概念，`PPSPEC` 只表示“这个参数是用哪种样本算的”，而且如果一个参数同时用了血浆和尿（如清除率），`PPSPEC` 要留空。

---

## 2. 数据集结构

| 项目 | 内容 |
|---|---|
| 所属类别 | Findings（发现类） |
| 数据集文件 | `pp.xpt` |
| 数据集 Label | Pharmacokinetics Parameters — Findings |
| 结构（one record per …） | **One record per PK parameter per time-concentration profile per modeling method per subject**（每个受试者、每个浓度-时间曲线、每种建模方法、每个 PK 参数一行） |
| Key | `STUDYID, USUBJID, PPTESTCD, PPCAT, VISITNUM, PPTPTREF`（v3.4 `structures.txt`）；业务上常用 `USUBJID + PPCAT + PPSPEC + PPRFTDTC + PPTESTCD + PPSCAT` 识别 |
| 是否有 `--SEQ` | **有**，`PPSEQ`，Req |
| 典型记录量级 | 每个受试者每个周期 5–20 个参数；多分析物/多周期可上百条 |
| 排序 | 通常按 `USUBJID, PPRFTDTC, PPCAT, PPTESTCD, PPSEQ` |
| 变量前缀 | `PP` |

**一句话判断“什么进、什么不进”**：主题是“由浓度曲线算出的参数”，进 PP；主题是“某时间点测到的浓度”，进 PC。

**结构上的关键点**：

1. **一条曲线 × 一个参数 = 一行**。同一曲线有 Cmax、Tmax、AUC 等，就是多行；靠 `PPGRPID`/`PPCAT`/`PPRFTDTC` 归组。
2. **`PPCAT` 是分析物名**，必须与 PC 的 `PCTEST` 对应；`PPSCAT` 是模型类型（`COMPARTMENTAL`/`NON-COMPARTMENTAL`）。
3. **`PPRFTDTC` 是与 PC 对齐的关键**：它必须等于对应 PC 记录的 `PCRFTDTC`。
4. PP 是派生数据集，原文也承认“可能由结构不同的分析数据集归一化而来”；因此 define 中要说明派生规则与来源。
5. v3.4 的 PP 规范表仍**没有** `VISITNUM`/`VISIT`，但 `structures.txt` 的 Key 含 `VISITNUM`；因此按一般规则增加这两个 Timing 变量，并在 define 中声明，不能默认它们一定出现在源表。
6. 一条曲线的识别还依赖 `PPTPTREF`（时间点参照名），它与 `PPRFTDTC` 配对使用：前者是“参照点叫什么”，后者是“参照点的实际时间”。

---

## 3. 变量逐个说明

按 v3.4 规范表顺序，全部 **26 个变量**逐一列出，`Perm` 变量不省略。v3.4 相对 v3.3 新增 `PPANMETH`、`PPTPTREF` 两个变量。

### 3.1 标识类（Identifier）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| STUDYID | Study Identifier | Char | Identifier | Req | 研究编号 | 全研究统一 |
| DOMAIN | Domain Abbreviation | Char | Identifier | Req | 固定值 `PP` | 本域缩写 |
| USUBJID | Unique Subject Identifier | Char | Identifier | Req | 全研究唯一 | 与 DM 一致 |
| PPSEQ | Sequence Number | Num | Identifier | Req | 正整数 | 受试者内唯一 |
| PPGRPID | Group ID | Char | Identifier | Perm | 自由文本 | 把同一条曲线的多个参数编组，如 `DAY1_PAR` |

### 3.2 参数主题与分组类（Topic / Synonym / Grouping Qualifier）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| PPTESTCD | Parameter Short Name | Char | Topic | Req | `(PKPARMCD)` | PK 参数短名，≤8 字符，如 `AUCALL`、`TMAX`、`CMAX`、`LAMZHL`、`VZO`、`CLO` |
| PPTEST | Parameter Name | Char | Synonym Qualifier | Req | `(PKPARM)` | 参数全名，≤40 字符，如 `AUC All`、`Time of CMAX`、`Max Conc` |
| PPCAT | Parameter Category | Char | Grouping Qualifier | Exp | 自由文本 | **对应分析物名**，必须与 PC 的 `PCTEST` 一致，如 `DRUG A PARENT` |
| PPSCAT | Parameter Subcategory | Char | Grouping Qualifier | Perm | 自由文本 | 模型类型，如 `COMPARTMENTAL`、`NON-COMPARTMENTAL` |

### 3.3 结果与分析方法类（Result / Record Qualifier）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| PPORRES | Result or Finding in Original Units | Char | Result Qualifier | Exp | 原始文本/数值 | 原始结果；派生参数常直接由计算得到，可为空 |
| PPORRESU | Original Units | Char | Variable Qualifier | Exp | `(PKUNIT)`、`(PKUWG)`、`(PKUWKG)`、`(PKUDMG)`、`(PKUDUG)` | `PPORRES` 的单位；是否归一化决定用哪套 codelist |
| PPSTRESC | Character Result/Finding in Std Format | Char | Result Qualifier | Exp | 标准化文本 | 标准化后的字符结果 |
| PPSTRESN | Numeric Result/Finding in Standard Units | Num | Result Qualifier | Exp | 数值 | 数值结果从 `PPSTRESC` 复制；非数值参数（极少）留空 |
| PPSTRESU | Standard Units | Char | Variable Qualifier | Exp | 同上五套 codelist | `PPSTRESC`/`PPSTRESN` 的标准单位 |
| PPSTAT | Completion Status | Char | Record Qualifier | Perm | `(ND)`：`NOT DONE` 或空 | 参数未计算时填 `NOT DONE` |
| PPREASND | Reason Parameter Not Calculated | Char | Record Qualifier | Perm | 自由文本 | 如 `INSUFFICIENT DATA`，配合 `PPSTAT=NOT DONE` |
| PPSPEC | Specimen Material Type | Char | Record Qualifier | Exp | `(SPECTYPE)` | 计算参数所用样本类型，如 `SERUM`、`PLASMA`、`URINE`；**多样本来源时留空**（如清除率同时用血浆和尿） |
| PPANMETH | Analysis Method | Char | Record Qualifier | Perm | C172330 | 得到该参数所用的**分析方法**：如线性/对数梯形法、非房室分析、房室模型拟合等；同一 `PPSCAT` 下不同算法靠它区分 |

> **PP 结果变量的 Core 与 PC 不同**：`PPORRES`、`PPORRESU`、`PPSTRESC`、`PPSTRESN`、`PPSTRESU` 在 PP 全是 **Exp**；而 PC 的 `PCSTRESN` 虽也是 Exp，但 `PCULOQ` 是 Perm。写 define 时不要跨域套模板。

### 3.4 时间类（Timing）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| TAETORD | Planned Order of Element within Arm | Num | Timing | Perm | 整数 | 该参数所属元素在臂内的计划顺序 |
| EPOCH | Epoch | Char | Timing | Perm | `(EPOCH)` | 参数对应观察所属试验阶段 |
| PPDTC | Date/Time of Parameter Calculations | Char | Timing | Perm | ISO 8601 | 参数计算的**名义**日期时间，不是采样时间 |
| PPDY | Study Day of Parameter Calculations | Num | Timing | Perm | 整数，无 0 | 参数计算日期相对 `RFSTDTC` 的研究日 |
| PPTPTREF | Time Point Reference | Char | Timing | Perm | 自由文本，如 `PREVIOUS DOSE`、`DAY 1 DOSE` | 参数所对应曲线的**时间点参照名称**；应与 PC 的 `PCTPTREF` 一致，`PPRFTDTC` 则给出该参照点的实际日期时间 |
| PPRFTDTC | Date/Time of Reference Point | Char | Timing | Exp | ISO 8601 | 计算该参数所用 PC 记录的参考时间点；必须等于对应 PC 的 `PCRFTDTC` |
| PPSTINT | Planned Start of Assessment Interval | Char | Timing | Perm | ISO 8601 duration | 计划评估区间起点，相对 `PPRFTDTC`；用于 `AUCINT` 等分段参数 |
| PPENINT | Planned End of Assessment Interval | Char | Timing | Perm | ISO 8601 duration | 计划评估区间终点，相对 `PPRFTDTC`；与 `PPSTINT` 配对 |

### 3.5 易混变量补充

- **`PPCAT` vs `PPSCAT`**：`PPCAT` 是“哪个分析物”（对应 PC 的 `PCTEST`），`PPSCAT` 是“用什么模型算的”（房室/非房室）。两者维度不同，不要互换。
- **`PPTESTCD` vs `PCTESTCD`**：前者是参数名（`CMAX`、`AUCALL`），后者是分析物名（`DRGA_PAR`）。PP 的 `PPCAT` 才对应 PC 的分析物。
- **`PPORRES`/`PPSTRESC`/`PPSTRESN`**：PP 是派生数据，`PPORRES` 常为空，值直接放 `PPSTRESC`/`PPSTRESN`；不要为了“看起来像原始数据”硬造 `PPORRES`。
- **`PPORRESU`/`PPSTRESU` 的五套 codelist**：
  - 非归一化参数 → `(PKUNIT)`；
  - 按剂量（mg）归一化 → `(PKUDMG)`；
  - 按剂量（ug）归一化 → `(PKUDUG)`；
  - 按体重（g）归一化 → `(PKUWG)`；
  - 按体重（kg）归一化 → `(PKUWKG)`。
  单位选择必须与参数定义一致，不能同一参数一半用 `PKUNIT`、一半用 `PKUDMG`。
- **`PPSPEC` 什么时候空**：一个参数由多种样本共同计算（如清除率同时用血浆浓度和尿量/尿浓度）时留空；只用血浆算的参数填 `PLASMA`。
- **`PPSCAT` vs `PPANMETH`**：`PPSCAT` 说明“用什么类型的模型”（`COMPARTMENTAL`/`NON-COMPARTMENTAL`），`PPANMETH` 说明“用哪种具体分析方法/算法”（如线性梯形法）。同一 `PPSCAT` 下可以有多种 `PPANMETH`，不要只填一个。
- **`PPRFTDTC` vs `PPTPTREF`**：`PPTPTREF` 是参照点的名称（如 `DAY 1 DOSE`），`PPRFTDTC` 是这个参照点的实际日期时间；两者配对使用，且要与 PC 的 `PCTPTREF`/`PCRFTDTC` 一致。
- **`PPRFTDTC` vs `PPDTC`**：`PPRFTDTC` 是“这条曲线对应的给药/零点时间”（来自 PC 的 `PCRFTDTC`），`PPDTC` 是“哪天算的参数”。两者语义完全不同，不能混填。
- **`PPSTINT`/`PPENINT` 只用于分段参数**：如 `AUCINT` 的 T1→T2；对 `CMAX`、`TMAX` 这类整条曲线参数应留空。
- **`PPSEQ` 不是排序键**：排序应按 `PPRFTDTC`、`PPCAT`、`PPTESTCD` 等业务变量；`PPSEQ` 只保证唯一。
- **示例中的 `VISITNUM`/`VISIT`**：v3.4 的 PP 规范表没有这两个变量，但 `structures.txt` 的 Key 含 `VISITNUM`；按一般规则增加，并在 define 中声明，不要误以为它们是 PP 源表的固定列。
- **一般不用于 PP 的限定词**：原文明确 `--BODSYS`、`--SEV` 一般不用；PP 是派生参数集，不要把临床检验/事件类变量硬塞进来。

---

## 4. 关键派生规则

1. **先有 PC，才有 PP**：PP 必须由同一受试者、同一曲线、同一分析物的 PC 浓度数据计算。没有对应 PC 记录却出现 PP 参数，审阅者无法复算。
2. **曲线识别**：用 `PPCAT`（分析物）+ `PPSPEC`（样本）+ `PPTPTREF`/`PPRFTDTC`（参照点名称与实际时间）+ `PPSCAT`（模型）+ `PPGRPID` 共同定义一条曲线；同一受试者多周期（Day 1、Day 11）必须用不同 `PPRFTDTC`/`PPGRPID` 区分。
3. **`PPCAT` 必须等于 PC 的 `PCTEST`**：如 PC 用 `Drug A Parent`，PP 的 `PPCAT` 也用 `Drug A Parent`；拼写/大小写要一致，否则无法对齐。
4. **`PPTESTCD`/`PPTEST` 取自 PK 参数 CT**：`AUCALL`/`AUC All`、`CMAX`/`Max Conc`、`TMAX`/`Time of CMAX`、`LAMZHL`/`Half-Life Lambda z`、`VZO`/`Vz Obs`、`CLO`/`Total CL Obs` 等；不要自创与 CT 冲突的代码。
5. **AUC 的算法与区间**：`AUCALL` 表示整条曲线；`AUCINT` 表示 T1→T2 的分段 AUC，用 `PPSTINT`/`PPENINT` 表示 T1、T2（ISO 8601 duration，相对 `PPRFTDTC`）。线性/对数梯形法的选择写进 define/SAP。
6. **BLQ 处理**：低于定量限的浓度在计算 AUC/Cmax 时怎么处理（剔除、按 0、按 LLOQ/2）必须在 SAP/define 中说明；PP 只呈现结果，不呈现插补规则。
7. **`TMAX`**：取实测浓度最大值对应的时间，单位通常为 `h`；若多个时间点并列最大，按 SAP 规定取第一个或最后一个，并在 define 说明。
8. **`LAMZHL`（半衰期）**：由末端消除速率常数 λz 计算；末端相选点规则、最少点数要写进 SAP。数据不足时不要硬算，填 `PPSTAT=NOT DONE`、`PPREASND=INSUFFICIENT DATA`。
9. **清除率/分布容积**：`CLO`/`CL` 等若同时使用血浆和尿数据，`PPSPEC` 留空；`VZO`/`VZFO` 用血浆曲线时填 `PLASMA`。
10. **单位与归一化**：先确定参数是否按剂量/体重归一化，再选 `(PKUNIT)`/`(PKUDMG)`/`(PKUDUG)`/`(PKUWG)`/`(PKUWKG)`；`PPORRESU` 与 `PPSTRESU` 必须同属一套逻辑，换算因子可追溯。
11. **`PPRFTDTC` 对齐**：直接复制对应 PC 记录的 `PCRFTDTC`；同一曲线的所有参数 `PPRFTDTC` 必须一致。
12. **`PPDTC`/`PPDY`**：填参数计算的名义日期与其研究日；不要用采样日期替代。`PPDY = PPDTC - RFSTDTC`，无 0。
13. **`PPSTAT`/`PPREASND`**：参数算不出来（数据不足、曲线无法拟合）时建记录并填 `NOT DONE` + 原因；结果变量全空。
14. **精度与舍入**：`PPORRES` 保留分析输出的原始精度，`PPSTRESN` 按 define 声明的有效数字/小数位存储；不要在 SDTM 里反复四舍五入导致复算不一致。
15. **模型细节**：指数个数、权重、拟合算法等“全参数共用”的信息放 SUPPPP（[[SUPP_补充限定]]），不要塞进 PP 的每条记录；单条参数特有的算法差异用 `PPANMETH` 表达。
16. **`PPANMETH` 的填法**：只在需要说明“这个参数是怎么算出来的”时填，取 CT C172330 的 Submission Value（如线性梯形法）；同一曲线所有参数若用同一方法，可统一填；`PPANMETH` 不能替代 `PPSCAT`。
17. **`PPTPTREF` 的填法**：与对应 PC 记录的 `PCTPTREF` 保持同一写法（如 `DAY 1 DOSE`、`PREVIOUS DOSE`），并与 `PPRFTDTC` 配对；同一曲线的所有参数 `PPTPTREF` 必须一致，不能一个参数写 `DAY 1 DOSE`、另一个写 `DOSE 1`。

**常见 PK 参数速查（零基础版）**：

- `CMAX`（Max Conc）：给药后观察到的最高浓度，反映暴露峰值。
- `TMAX`（Time of CMAX）：达到 Cmax 的时间，反映吸收速度。
- `AUCALL`（AUC All）：整条浓度-时间曲线下的面积，反映总暴露；`AUCINT` 是其中 T1→T2 的一段。
- `LAMZHL`（Half-Life Lambda z）：末端消除半衰期，反映药物从体内消除的快慢。
- `CLO`/`CL`（Clearance）：单位时间内被清除的血浆体积；`CLFO` 是按生物利用度 F 校正后的口服清除率。
- `VZO`/`VZFO`/`VD`（Volume of Distribution）：表观分布容积，反映药物在体内分布得广不广。

这些参数不是“越多越好”，而是按方案/SAP 预先定义；没有定义的参数不要为了“完整”硬加。每个参数都要能回答三个问题：由哪条 PC 曲线算的（`PPRFTDTC`）、用什么模型/方法算的（`PPSCAT`）、单位是什么（`PPSTRESU`）。

**归一化参数怎么选单位**：如果方案要求“按剂量归一化”，先确认剂量单位是 mg 还是 ug，再分别用 `(PKUDMG)` 或 `(PKUDUG)`；如果按体重归一化，先确认体重单位是 g 还是 kg，再用 `(PKUWG)` 或 `(PKUWKG)`。不要在同一参数上混用两套归一化；也不要把“剂量归一化”和“体重归一化”同时塞进一个单位字符串。define 中要写清归一化公式，审阅者才能复算。

**既然 PP 是派生的，为什么还要作为 SDTM 提交？** 因为审阅者需要在不重建分析数据集的情况下，直接把参数与浓度曲线对上、检查单位与算法是否合理。PP 不是“可交可不交”的附件，而是 PK 研究结果的可追溯载体；因此 `PPRFTDTC`、`PPCAT`、`PPSPEC`、`PPSCAT` 这几个“定位变量”比参数值本身更容易出错，也更值得在 define 中解释清楚。如果项目同时有 ADaM 的 PK 参数集，PP 与 ADaM 的数值应一致；不一致时要以“哪个是提交主数据”为准并在 define 说明，不能两边各说各话。

---

## 5. 与其他域的关系

- **与 [[PC_药代动力学浓度]]**：最核心的一对。PC 是原料，PP 是成品。关联键：`USUBJID` + `PPCAT = PCTEST` + `PPRFTDTC = PCRFTDTC` + `PPTPTREF = PCTPTREF`（+ `PPSPEC`/周期）。审阅者用这组键把参数回溯到浓度曲线。
- **与 [[EX_暴露]]**：`PPRFTDTC` 的零点通常就是给药时间，应与 EX 的 `EXSTDTC` 对应；剂量、途径、频次在 EX，不在 PP。
- **与 [[DM_人口学]]**：`USUBJID`、`STUDYID` 一致；`PPDY`、`EPOCH` 以 `RFSTDTC` 为基准；体重归一化的参数还会用到 DM 的体重（但体重本身在 VS/SC，不在 PP）。
- **与 [[LB_实验室检查]]**：临床化验放 LB；PK 参数放 PP。
- **与 [[SUPP_补充限定]]（SUPPPP）**：模型指数个数、权重、末端相选点规则、算法版本等全参数信息放 SUPPPP；单条参数的算法差异用 `PPANMETH`，不要放 SUPP。
- **与 [[RELREC_记录关系]]**：当 PP 需要与多条 PC 记录精确关联，或一个 PP 参数对应多个分析物/样本时，用 RELREC 明确关系；能靠 `PPRFTDTC` + `PPCAT` 唯一对应时可不建。
- **与 ADaM**：PP 是 SDTM 侧的派生参数集；统计分析用的 PK 参数可能在 ADaM（如 ADPP）。两者值应一致，但用途不同；不要拿 ADaM 的变量名套 PP。
- **与 [[IS_免疫原性样本评估]]**：免疫原性参数（抗体滴度等）放 IS，不是 PP；PP 只放 PK 参数。

---

## 6. 完整示例记录

下面演示一名受试者（`ABC-001-001`）Day 1 单次给药后，由血浆浓度曲线算出的 6 个 PK 参数（非房室分析）。

| STUDYID | DOMAIN | USUBJID | PPSEQ | PPGRPID | PPTESTCD | PPTEST | PPCAT | PPSCAT | PPORRES | PPORRESU | PPSTRESC | PPSTRESN | PPSTRESU | PPSPEC | PPANMETH | VISITNUM | VISIT | PPDTC | PPDY | PPTPTREF | PPRFTDTC |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| ABC-001 | PP | ABC-001-001 | 1 | DAY1_PAR | TMAX | Time of CMAX | DRUG A PARENT | NON-COMPARTMENTAL | 1.87 | h | 1.87 | 1.87 | h | PLASMA | | 1 | DAY 1 | 2024-03-20 | 20 | DAY 1 DOSE | 2024-03-01T08:00 |
| ABC-001 | PP | ABC-001-001 | 2 | DAY1_PAR | CMAX | Max Conc | DRUG A PARENT | NON-COMPARTMENTAL | 44.5 | ug/L | 44.5 | 44.5 | ug/L | PLASMA | | 1 | DAY 1 | 2024-03-20 | 20 | DAY 1 DOSE | 2024-03-01T08:00 |
| ABC-001 | PP | ABC-001-001 | 3 | DAY1_PAR | AUCALL | AUC All | DRUG A PARENT | NON-COMPARTMENTAL | 294.7 | h*ug/L | 294.7 | 294.7 | h*ug/L | PLASMA | LINEAR TRAPEZOIDAL | 1 | DAY 1 | 2024-03-20 | 20 | DAY 1 DOSE | 2024-03-01T08:00 |
| ABC-001 | PP | ABC-001-001 | 4 | DAY1_PAR | LAMZHL | Half-Life Lambda z | DRUG A PARENT | NON-COMPARTMENTAL | 0.75 | h | 0.75 | 0.75 | h | PLASMA | | 1 | DAY 1 | 2024-03-20 | 20 | DAY 1 DOSE | 2024-03-01T08:00 |
| ABC-001 | PP | ABC-001-001 | 5 | DAY1_PAR | VZO | Vz Obs | DRUG A PARENT | NON-COMPARTMENTAL | 10.9 | L | 10.9 | 10.9 | L | PLASMA | | 1 | DAY 1 | 2024-03-20 | 20 | DAY 1 DOSE | 2024-03-01T08:00 |
| ABC-001 | PP | ABC-001-001 | 6 | DAY1_PAR | CLO | Total CL Obs | DRUG A PARENT | NON-COMPARTMENTAL | 1.68 | L/h | 1.68 | 1.68 | L/h | | | 1 | DAY 1 | 2024-03-20 | 20 | DAY 1 DOSE | 2024-03-01T08:00 |

**这个例子在演示什么**：

- 6 行参数都属于同一条曲线：`PPCAT=DRUG A PARENT`、`PPTPTREF=DAY 1 DOSE`、`PPRFTDTC=2024-03-01T08:00`、`PPGRPID=DAY1_PAR`。
- `PPTESTCD` 用 CT 中的参数代码（`TMAX`、`CMAX`、`AUCALL`、`LAMZHL`、`VZO`、`CLO`），`PPTEST` 用对应全名。
- `PPSCAT=NON-COMPARTMENTAL` 表示非房室分析；`AUCALL` 行的 `PPANMETH=LINEAR TRAPEZOIDAL` 说明曲线下面积用线性梯形法计算，其余参数不需要填积分方法。
- `PPTPTREF=DAY 1 DOSE` 与 `PPRFTDTC` 配对：前者是参照点名称，后者是它的实际时间；两者都应与 PC 的 `PCTPTREF`/`PCRFTDTC` 一致。
- `CLO` 用血浆和尿数据共同计算，所以 `PPSPEC` 留空；其余血浆参数填 `PLASMA`。
- `PPDTC=2024-03-20` 是参数计算日期，`RFSTDTC=2024-03-01`，故 `PPDY=20`；`PPRFTDTC` 是给药零点，不是计算日期。
- `VISITNUM`/`VISIT` 是按一般规则增加的 Timing 变量（v3.4 规范表未列，但 `structures.txt` 的 Key 含 `VISITNUM`）。

---

## 7. 常见错误与 Pinnacle 21 常报问题

1. **把实测浓度放进 PP**：`PCTESTCD`/浓度值出现在 PP，或 `PPTESTCD` 写了分析物名。应放 [[PC_药代动力学浓度]]。
2. **`PPCAT` 与 PC 的 `PCTEST` 不一致**：拼写、大小写、空格不同，导致参数无法回溯到曲线。
3. **`PPRFTDTC` 为空或与 PC 的 `PCRFTDTC` 不一致**：无法证明参数由哪条曲线算出。
4. **`PPTESTCD` 不在 `(PKPARMCD)` 中**：自创参数代码，P21 报“value not in codelist”。
5. **`PPTEST` 超过 40 字符**。
6. **`PPORRESU`/`PPSTRESU` 选错 codelist**：归一化参数用了 `(PKUNIT)`，或非归一化参数用了 `(PKUDMG)`。
7. **`PPORRESU` 与 `PPSTRESU` 单位不一致却数值没换算**：如原始 `mg/L`、标准 `ug/mL`，数值未乘 1000。
8. **`PPSPEC` 该空不空**：清除率同时用血浆和尿，却填了 `PLASMA`；或只用血浆却留空。
9. **`PPSTINT`/`PPENINT` 用在整条曲线参数上**：`CMAX`、`TMAX` 也填区间，语义错误。
10. **`PPSTINT`/`PPENINT` 不是 ISO 8601 duration**：如 `0-24h`、`T1-T2`。
11. **`PPSTAT=NOT DONE` 但结果有值**：状态与结果矛盾。
12. **参数算不出来却硬填 0**：数据不足应 `NOT DONE` + `INSUFFICIENT DATA`，不要用 0 冒充。
13. **`PPDTC` 填成采样日期**：`PPDTC` 是参数计算日期；采样时间在 `PPRFTDTC`/PC。
14. **`PPDY` 出现 0 或日期不完整硬算**：`PPDTC=RFSTDTC` 应为 1。
15. **`PPGRPID` 把不同曲线混在一组**：Day 1 与 Day 11 参数共用组 ID，审阅者无法区分。
16. **模型细节塞进每条 PP 记录**：指数个数、权重等应放 SUPPPP，不是 PP 的变量。
17. **`PPSEQ` 重复**：Req 变量，受试者内必须唯一。
18. **单位大小写不一致**：`h`/`H`、`L`/`l` 混用，P21 可能报 CT 不匹配。
19. **仍按 v3.3 的 24 变量旧表提交**：漏建 v3.4 新增的 `PPANMETH`/`PPTPTREF`，define 与 IG 变量清单不一致。
20. **`PPANMETH` 与 `PPSCAT` 填成同一个值**：把模型类型重复写进分析方法，结果无法区分“用什么模型”和“用什么算法”。
21. **`PPTPTREF` 与 PC 的 `PCTPTREF` 不一致**：如 PP 写 `DAY 1 DOSE`、PC 写 `DOSE 1`，按参照点回溯曲线会对不上。

---

## 8. v3.4 与 v3.3 差异（对照）

**v3.4 基线**：本域在 SDTMIG v3.4（对应 SDTM v2.0）中为 Findings 域，结构为 “One record per PK parameter per time-concentration profile per modeling method per subject”，共 **26 个变量**；`PPCAT` 对应分析物、`PPRFTDTC` 对应参照点、`PPSTINT`/`PPENINT` 表示分段区间。

| 变化 | v3.3 | v3.4 | 影响 |
|---|---|---|---|
| 新增变量 | — | `PPANMETH`（Record Qualifier，Perm，C172330） | 可记录得到参数的分析方法/算法 |
| 新增变量 | — | `PPTPTREF`（Timing，Perm） | 参照点名称与 `PPRFTDTC` 配对 |
| 变量数 | 24 | 26 | 变量表 +2 |
| 结构/Key | 结构不变 | 结构不变；v3.4 Key 为 `STUDYID, USUBJID, PPTESTCD, PPCAT, VISITNUM, PPTPTREF` | Key 按 structures.txt 复核，`VISITNUM` 需增加 |
| Core/Role | — | 无变化 | 结果变量仍全为 Exp |
| CT | 旧版 | 更新 | `(PKPARMCD)`/`(PKPARM)`、五套单位 codelist、C172330 复核 |

**从 v3.3 升级到 v3.4 的动作**：补 `PPANMETH`、`PPTPTREF` 两列并写明 CT 与语义；Key 按 `STUDYID, USUBJID, PPTESTCD, PPCAT, VISITNUM, PPTPTREF` 复核（`VISITNUM` 按 structures.txt 增加）；复核 `(PKPARMCD)`/`(PKPARM)` 与单位 codelist 版本；`PPORRESU`/`PPSTRESU` 仍为 Exp，不得留空。

---

## 相关笔记

- [[00_SDTM教程总索引]]
- [[03_域的分类与数据集结构]]
- [[04_变量角色与Core属性]]
- [[05_变量命名与派生规则]]
- [[06_日期时间与ISO8601]]
- [[07_受控术语与编码]]
- [[PC_药代动力学浓度]]
- [[EX_暴露]]
- [[DM_人口学]]
- [[LB_实验室检查]]
- [[IS_免疫原性样本评估]]
- [[SUPP_补充限定]]
- [[RELREC_记录关系]]
- [[09_DefineXML与Pinnacle21]]
- [[10_版本差异_v3.3与v3.4]]
