---
title: EC 按收集方式记录的暴露（Exposure as Collected）
tags:
  - SDTM
  - SDTMIG34
  - 干预类
  - EC
category: 干预类域
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
related:
  - "[[00_SDTM教程总索引]]"
  - "[[DM_人口学]]"
  - "[[EX_暴露]]"
  - "[[CM_合并用药]]"
  - "[[PR_操作与程序]]"
  - "[[AG_操作剂]]"
  - "[[SUPP_补充限定]]"
  - "[[RELREC_记录关系]]"
created: 2026-12-06
---

# EC 按收集方式记录的暴露（Exposure as Collected）

> 一句话：EC 是**“CRF 上怎么记，我就怎么存”**的试验治疗给药记录——受试者说吃了 2 片，就写 2 片；输液瓶上写了 5 mL，就写 5 mL；它不负责换算成方案单位。
>
> 读者定位：零基础。读完能看懂 EC 的 spec、知道 EC 和 EX 不是“重复收集”而是“原始 vs 聚合”、能写出 EC→EX 的聚合规则、能处理漏服/未给药（`ECOCCUR = N`）和 SCREENED/PERFORMED 两类记录。
> 版本：SDTMIG v3.4；与 v3.3 的差异见第 8 节。

分类：干预类域 ｜ 总索引：[[00_SDTM教程总索引]] ｜ 相关：[[EX_暴露]]、[[CM_合并用药]]、[[PR_操作与程序]]、[[AG_操作剂]]、[[RELREC_记录关系]]

---

## 1. 用途与适用场景

EC（Exposure as Collected）属于 **Interventions** 域，和 [[EX_暴露]] 是一对“孪生兄弟”，但职责完全不同：**EX 面向分析，用方案规定的单位描述暴露；EC 面向溯源，用收集时的原样描述给药。**

**什么时候必须建 EC：**

- 收集到的暴露信息**不能或不应直接放进 EX**。IG 给的两个典型例子：
  - CRF 按“片数”收集，但方案规定单位是 `mg`（需要知道每片多少毫克才能换算）。
  - CRF 按 `mL` 收集，但方案规定单位是 `mg/kg`（需要浓度和体重才能换算）。
- 需要保留**原始收集粒度**，供审阅者回溯“这个 EX 数字是怎么算出来的”。
- 需要区分**计划给药（SCHEDULED）与实际给药（PERFORMED）**。
- 需要记录**漏服、未给药、错过**（`ECOCCUR = N`）。
- 存在“瓶 A/B/C 各吃几片、组合成一个剂量”的盲态设计，需要保留每瓶的原始片数。

**什么时候可以不要 EC：**

- 整个 EC 数据集与 EX **完全重复**时，EC 是可选的（申办方自行决定）。例如开放标签研究，CRF 直接按 `mg` 收集且无换算，EC 就等于 EX，此时可只交 EX。
- 药物**发放/回收/清点**（发了几盒、退回几片）不进 EC，进 DA（药物计数，Findings 类）。
- 试验药**以外的用药**不进 EC，进 [[CM_合并用药]]。
- 操作/检查用制剂（造影剂、麻醉剂）不进 EC，进 [[AG_操作剂]]。

**EC 与 EX 的分工，一句话记：**

> **EC 是“收据”，EX 是“账本”。** 收据记你实际交了什么（2 片、5 mL），账本按统一货币（mg、mg/kg）记账。

### 1.1 EC 的三种常见记录形态

**形态一：逐次给药型。** 每次给药一行，适合门诊注射、每日记录、密集采样。例如连续 3 天每天注射一次，就是 3 条 EC，`ECSTDTC` 各不同。对应地，EX 既可按次聚合成 3 条，也可合成 1 条覆盖整段——聚合程度由申办方定。

**形态二：恒定区间型。** 连续多天同一剂量、同一频次，合成一行，`ECSTDTC`~`ECENDTC` 覆盖区间。这与 EX 的“恒定剂量区间”最接近，但单位仍是收集单位（片、mL）。

**形态三：计划/实际成对型。** 用 `ECMOOD` 区分 `SCHEDULED`（计划 10 mg/kg）与 `PERFORMED`（实际 99 mL、浓度 5.5 mg/mL）。计划记录帮助审阅者对比“本应给多少”和“实际给了多少”，尤其在剂量调整、提前终止的场景中价值很大。

记录形态的选择取决于 CRF 怎么收集、分析要多细，但无论哪种，**EC 都必须保留原始单位**；换算成方案单位是 EX 的事。

> **零基础提示：为什么有了 EX 还要 EC？**
> 因为审阅者要能**从原始数据复算**。假设 CRF 写“2 片”，EX 写“1000 mg”，中间藏着“每片 500 mg”和“一次吃 2 片”两个假设。如果没有 EC，审阅者无法验证 1000 mg 对不对；有了 EC（`ECDOSE = 2`、`ECDOSU = TABLET`），再配合 define 里写的换算规则，就能一步步复算。EC 的存在不是为了多交一份数据，而是为了**可追溯**。

---

## 2. 数据集结构

| 项目 | 内容 |
|---|---|
| 所属类别 | Interventions（干预类域） |
| 数据集文件 | `ec.xpt` |
| 数据集 Label | Exposure as Collected |
| 结构（one record per …） | **One record per protocol-specified study treatment, collected-dosing interval, per subject, per mood**（每个受试者、每个方案规定治疗、每个收集到的给药区间、每个 mood 一行；v3.4 结构定义） |
| Key 变量 | `STUDYID, USUBJID, ECTRT, ECMOOD, ECSTDTC`（v3.4 结构定义）；跨域关联常用 `ECLNKID`/`ECLNKGRP` |
| 是否有 `--SEQ` | **有**，即 `ECSEQ`，Req |
| 典型记录量级 | 每次给药一行或每个剂量区间一行；密集 PK/滴定研究可达数百条/人 |
| 排序 | 通常按 `USUBJID, ECSEQ`，`ECSEQ` 按时间递增 |
| 变量前缀 | `EC` |
| 特殊之处 | 结构里多了 **“per mood”**，即同一时间点可能有 `SCHEDULED` 与 `PERFORMED` 两条 |

**“per mood” 是什么**：`ECMOOD` 描述这条记录是“计划要发生的”还是“实际发生了的”。IG 目前给出的值包括：

- `SCHEDULED`：受试者层面的**计划/预期**给药记录。
- `PERFORMED`：受试者层面的**实际**给药记录。

同一访视、同一次给药，可能既有 `SCHEDULED`（计划 10 mg/kg）又有 `PERFORMED`（实际给了 99 mL）。这就是“one record per … per mood”的含义。

**什么进什么不进（一句话判断）**：

- 进：方案规定试验治疗的**原始收集值**（片数、mL、puff、浓度、批号、给药部位等）。
- 不进：非试验药（→CM）、药物发放回收（→DA）、检查用制剂（→AG）、餐食（→ML）。

---

## 3. 变量逐个说明

按 v3.4 源表顺序列出**全部 45 个变量**，`Perm` 一个不省；v3.4 相比 v3.3 新增 `ECREASOC`，并把 `ECDOSFRQ`、`ECDOSRGM` 的角色改为 Record Qualifier。

### 3.1 标识类（Identifier）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| STUDYID | Study Identifier | Char | Identifier | Req | 研究编号 | 全研究统一 |
| DOMAIN | Domain Abbreviation | Char | Identifier | Req | 固定值 `EC` | 本域缩写 |
| USUBJID | Unique Subject Identifier | Char | Identifier | Req | 全研究唯一 | 与 DM 一致 |
| ECSEQ | Sequence Number | Num | Identifier | Req | 任意有效数字 | 受试者内唯一序号 |
| ECGRPID | Group ID | Char | Identifier | Perm | 自由文本 | 把一组相关记录绑在一起（如一次访视的多瓶给药） |
| ECREFID | Reference ID | Char | Identifier | Perm | 自由文本 | 内部/外部标识，如试剂盒号、瓶签、药瓶 ID |
| ECSPID | Sponsor-Defined Identifier | Char | Identifier | Perm | 自由文本 | 申办方自定义引用号，如 CRF 行号、注射序号 |
| ECLNKID | Link ID | Char | Identifier | Perm | 自由文本 | **跨域一对一关联键**（常与 EX、FA 关联） |
| ECLNKGRP | Link Group ID | Char | Identifier | Perm | 自由文本 | **跨域多对一关联键**（多条 EC 聚合成一条 EX 时常用） |

### 3.2 主题与分类类（Topic / Grouping）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| ECTRT | Name of Treatment | Char | Topic | Req | 自由文本/`*` | 受试者/给药者所知的治疗名称；盲态下可为 `TABLET A` 或 `MASKED` |
| ECMOOD | Mood | Char | Record Qualifier | Perm | `(BRDGMOOD)`，如 `SCHEDULED`、`PERFORMED` | 记录是“计划”还是“实际”；一旦实现必须所有行都填 |
| ECCAT | Category of Treatment | Char | Grouping Qualifier | Perm | 自由文本/`*` | 治疗大类 |
| ECSCAT | Subcategory of Treatment | Char | Grouping Qualifier | Perm | 自由文本/`*` | 大类下的细分 |

### 3.3 预指定/发生类（Variable / Record Qualifier）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| ECPRESP | Pre-Specified | Char | Variable Qualifier | Perm | `(NY)`：`Y` 或空 | 该治疗是否预指定 |
| ECOCCUR | Occurrence | Char | Record Qualifier | Perm | `(NY)`：`Y`/`N` | 是否真的给药；`N` 表示**未服、未给、错过**。`SCHEDULED` 记录一般不用 |
| ECREASOC | Reason for Occur Value | Char | Record Qualifier | Perm | 自由文本，如 `PATIENT MISTAKE`、`SUBJECT FORGOT`、`VOMITED`、`CLINICAL HOLD` | **v3.4 新增**。当 `ECOCCUR = N`（或需解释某次给药为何未按计划发生）时，记录该值/该次给药**未发生的原因**；不是“剂量调整原因”（那是 `ECADJ`） |

### 3.4 剂量类（Record / Variable Qualifier）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| ECDOSE | Dose | Num | Record Qualifier | Exp | 数值 | 每次/每区间剂量（收集单位）；与 `ECDOSTXT` 互斥 |
| ECDOSTXT | Dose Description | Char | Record Qualifier | Perm | 自由文本，如 `200-400` | 非数值/范围剂量；与 `ECDOSE` 互斥 |
| ECDOSU | Dose Units | Char | Variable Qualifier | Exp | `(UNIT)`，如 `TABLET`、`mL`、`mg/kg` | `ECDOSE`/`ECDOSTOT`/`ECDOSTXT` 的单位 |
| ECDOSFRM | Dose Form | Char | Variable Qualifier | Exp | `(FRM)`，如 `TABLET`、`INJECTION` | 剂型 |
| ECDOSFRQ | Dosing Frequency per Interval | Char | Record Qualifier | Perm | `(FREQ)`，如 `QD`、`BID`、`ONCE` | 给药频次 |
| ECDOSTOT | Total Daily Dose | Num | Record Qualifier | Perm | 数值 | 按每日总量收集时用；IG 提示该变量可能被弃用 |
| ECDOSRGM | Intended Dose Regimen | Char | Record Qualifier | Perm | 自由文本 | 计划方案描述 |
| ECROUTE | Route of Administration | Char | Variable Qualifier | Perm | `(ROUTE)`，如 `ORAL`、`SUBCUTANEOUS` | 给药途径 |
| ECLOT | Lot Number | Char | Record Qualifier | Perm | 自由文本 | 产品批号 |
| ECLOC | Location of Dose Administration | Char | Record Qualifier | Perm | `(LOC)`，如 `ARM`、`ABDOMEN` | 给药部位 |
| ECLAT | Laterality | Char | Variable Qualifier | Perm | `(LAT)`，如 `LEFT`、`RIGHT` | 偏侧性 |
| ECDIR | Directionality | Char | Variable Qualifier | Perm | `(DIR)`，如 `ANTERIOR`、`LOWER` | 方向性 |
| ECPORTOT | Portion or Totality | Char | Variable Qualifier | Perm | `(PORTOT)`，如 `ENTIRE`、`SINGLE` | 分布/范围 |
| ECFAST | Fasting Status | Char | Record Qualifier | Perm | `(NY)`：`Y`/`N` | 是否空腹给药 |
| ECPSTRG | Pharmaceutical Strength | Num | Record Qualifier | Perm | 数值 | 制剂强度（如每片/每 mL 有效成分量） |
| ECPSTRGU | Pharmaceutical Strength Units | Char | Variable Qualifier | Perm | `*`，如 `mg/TABLET`、`mg/mL` | 制剂强度单位 |
| ECADJ | Reason for Dose Adjustment | Char | Record Qualifier | Perm | 自由文本 | 为什么调整剂量 |

### 3.5 时间类（Timing）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| TAETORD | Planned Order of Element within Arm | Num | Timing | Perm | 整数 | 给药开始所在元素的计划顺序 |
| EPOCH | Epoch | Char | Timing | Perm | `(EPOCH)`，如 `RUN-IN`、`TREATMENT` | 记录所处试验阶段 |
| ECSTDTC | Start Date/Time of Treatment | Char | Timing | Exp | ISO 8601 | 给药开始日期时间 |
| ECENDTC | End Date/Time of Treatment | Char | Timing | Exp | ISO 8601 | 给药结束；时点给药时**复制 `ECSTDTC`** |
| ECSTDY | Study Day of Start of Treatment | Num | Timing | Perm | 整数，无 0 | 相对 `RFSTDTC` |
| ECENDY | Study Day of End of Treatment | Num | Timing | Perm | 整数，无 0 | 相对 `RFSTDTC` |
| ECDUR | Duration of Treatment | Char | Timing | Perm | ISO 8601 duration | CRF 直接收集的持续时间 |
| ECTPT | Planned Time Point Name | Char | Timing | Perm | 自由文本，如 `AM`、`PM` | 计划时间点名称 |
| ECTPTNUM | Planned Time Point Number | Num | Timing | Perm | 数值 | `ECTPT` 的数值版，便于排序 |
| ECELTM | Planned Elapsed Time from Time Point Ref | Char | Timing | Perm | ISO 8601 duration，如 `-PT30M` | 相对参照时点的计划经过时间 |
| ECTPTREF | Time Point Reference | Char | Timing | Perm | 自由文本，如 `STD BREAKFAST` | 上述参照点 |
| ECRFTDTC | Date/Time of Reference Time Point | Char | Timing | Perm | ISO 8601 | 参照时点的具体日期时间 |

### 3.6 补充：最易混的几组

- **`ECDOSE` vs `ECDOSTXT` vs `ECDOSTOT`**：`ECDOSE` 是数值型“每次/每区间量”；`ECDOSTXT` 是非数值/范围，二者互斥；`ECDOSTOT` 是“每日总量”，单位同 `ECDOSU`。
- **`ECDOSE`/`ECDOSU` vs `ECPSTRG`/`ECPSTRGU`**：前者是“给了多少”（如 5 mL），后者是“这个制剂多浓”（如 5.5 mg/mL）。IG 的输液例子正是用 `ECDOSE = 99`、`ECDOSU = mL`、`ECPSTRG = 5.5`、`ECPSTRGU = mg/mL` 来表达“实际给了 99 mL、浓度 5.5 mg/mL”。
- **`ECMOOD` vs `ECOCCUR` vs `ECREASOC`**：`ECMOOD` 区分计划/实际；`ECOCCUR` 只在“这次到底给没给”需要表达时用 `N`；`ECREASOC` 紧跟在 `ECOCCUR = N` 之后说明**为什么没发生**（漏服、呕吐、临床暂停等）。`ECREASOC` 是 v3.4 新增的 Record Qualifier，不再需要放 SUPPEC。
- **`ECDOSFRQ` / `ECDOSRGM` 的角色**：v3.4 中两者都是 **Record Qualifier**（v3.3 曾为 Variable Qualifier）；define 的 Role 属性要按 v3.4 写，别沿用旧 spec 模板。`ECDOSFRQ` 记录给药频次（`QD`/`BID`），`ECDOSRGM` 记录计划剂量方案文本，二者都描述整条给药记录，而不是修饰某个单一剂量值。
- **`ECLNKID` vs `ECLNKGRP`**：`ECLNKID` 常做一对一（一条 EC ↔ 一条 EX/FA）；`ECLNKGRP` 常做多对一（多条 EC ↔ 一条 EX）。
- **`ECSTDTC` vs `ECENDTC`**：对“时点给药”（口服片、预充注射器），只收集到一个日期时间时，应把 `ECSTDTC` **复制到 `ECENDTC`**，不要留空。

---

## 4. 关键派生规则

1. **记录何时创建**：凡收集到方案规定试验治疗的给药信息，就按**收集时的粒度**建 EC 记录。每次给药、每个给药区间、每个时间点（AM/PM）、每个注射部位，都可以各成一行。
2. **`ECTRT` 的取值**：开放标签写真实治疗名；盲态下写受试者/给药者所见的名称（如 `TABLET A`、`BOTTLE A`）；完全不知名且需跨方交换时写 `MASKED`。
3. **`ECMOOD` 成对理解**：若要表达“计划 vs 实际”，`SCHEDULED` 与 `PERFORMED` 两类记录都要有；一旦启用 `ECMOOD`，**所有记录都必须填**，不能一半有一半空。计划记录的限定变量粒度可比实际记录粗。
4. **`ECOCCUR = N` 表达“没给/漏服/错过”**：例如 CRF 写“0 片”“0 mL”，要记成 `ECOCCUR = N`，**绝不能把 `ECDOSE` 设成 0**。若确有必要表达“本来应给多少但没给”，可填正数剂量并配 `ECOCCUR = N`。
5. **时点给药复制日期**：口服片、预充注射器等“瞬时完成”的给药，只收集到一个日期时间时，`ECENDTC = ECSTDTC`。
6. **`ECPSTRG` 用于表达浓度**：当收集的是体积（mL）而非剂量时，用 `ECDOSE`+`ECDOSU` 记体积、用 `ECPSTRG`+`ECPSTRGU` 记浓度，二者相乘即得剂量，供 EX 换算。
7. **`ECLNKID`/`ECLNKGRP` 建关联**：EC 与 EX、FA 的关系可在 RELREC 中描述。一对一关系用 `ECLNKID`，多对一（多条 EC 聚合成一条 EX）用 `ECLNKGRP`。
8. **EC→EX 聚合规则（核心）**：聚合的**程度由申办方定义**，但必须满足：
   - 按**方案规定单位**换算（片×每片 mg、mL×浓度 mg/mL、再按体重换算 mg/kg）。
   - 合并**同治疗、同剂量、同频次、连续时间**的区间为一条 EX；剂量或频次变化处切开。
   - **漏服/未给药不生成 EX 记录**；它的影响体现为 EX 记录之间的**时间缺口**。
   - 计划剂量（`SCHEDULED`）可与实际剂量（`PERFORMED`）对比，但 EX 通常取实际给药。
   - 换算逻辑必须在 define 的 derivations 中写明。
9. **部分日期不补全**：`ECSTDTC` 只知道年月就写 `YYYY-MM`；`ECENDTC` 同理。不要为了“看起来完整”补成月初/月末。
10. **研究日**：`ECSTDY`/`ECENDY` 按 `ECSTDTC`/`ECENDTC - RFSTDTC` 计算，无 0；日期不完整不计算。
11. **`ECDUR` 只在 CRF 直接收集时填**：能用起止日期算出来的，不要填 `ECDUR`。
12. **`ECREASOC` 记录未发生原因**：当 `ECOCCUR = N` 时，用 v3.4 标准变量 `ECREASOC` 直接写原因（如 `PATIENT MISTAKE`、`VOMITED`、`CLINICAL HOLD`）。`ECREASOC` 之外的补充说明（如详细叙述）才放 SUPPEC，不要把所有漏服原因都塞进 SUPP。

### 4.1 `ECOCCUR = N` 的正确用法

`ECOCCUR = N` 是“这次给药没发生”的标准表达，常见于三种情形：受试者自己漏服、门诊因故未给药、输注提前终止且未给足。使用时要注意三点。第一，**剂量变量留空，不要写 0**；`ECDOSE = 0` 会被误读为“给了 0 单位”，而 `ECOCCUR = N` 才是“没给”。第二，**时间变量仍要尽量填**，否则无法知道是哪一次漏了；`ECSTDTC` 应写计划/实际对应的日期。第三，**限定变量的粒度要与给药记录一致**：给了记录有 `ECLOC`、`ECDOSFRQ`，漏服记录也应有，便于分析“漏服是否与某部位/某频次相关”。若确需表达“本来应给多少但没给”，可填正数剂量并配 `ECOCCUR = N`，但这属于申办方的明确选择，不是默认做法。v3.4 还提供了 `ECREASOC` 专门承载“为什么没发生”，应与 `ECOCCUR = N` 同行填写（如 `PATIENT MISTAKE`、`VOMITED`、`CLINICAL HOLD`），使漏服原因成为可分析的标准字段，而不是 SUPP 里的自由文本。

---

## 5. 与其他域的关系

- **与 [[EX_暴露]]**：**最核心的一对关系**。EC 是原始收集，EX 是聚合换算后的分析用暴露。EC→EX 的聚合程度由申办方定义；若关系可描述，用 `RELREC` 写明，且 EX 的派生必须写进 define。v3.4 中 `ECOCCUR = N` 的漏服原因由 `ECREASOC` 保留在 EC，EX 侧仍表现为时间缺口。
- **与 [[DM_人口学]]**：`USUBJID` 一致；`ECSTDY`/`ECENDY` 以 `DM.RFSTDTC` 为基准；`ECSTDTC` 的最早值会影响 `DM.RFXSTDTC`。
- **与 [[CM_合并用药]]**：EC 只装试验治疗；其他用药进 CM，二者不重叠。
- **与 [[AG_操作剂]]**：EC 是治疗性给药；检查/操作中给的制剂进 AG。
- **与 [[PR_操作与程序]]**：若给药绑定某次操作（如门诊注射），可加 `VISITNUM`/`VISIT` 或用 `--LNKID` 关联 PR。
- **与 [[SUPP_补充限定]]（SUPPEC）**：`ECREASOC` 已是 v3.4 标准变量，漏服/未给药的主要原因直接放 EC；只有标准变量装不下的补充说明才进 SUPPEC。
- **与 [[RELREC_记录关系]]**：EC↔EX（一对一/多对一）、EC↔FA 的关系用 `--LNKID`/`--LNKGRP` 在 RELREC 中描述。
- **与 FA（Findings About）**：当同一剂量需要用第二种单位表达（如已用 mg/kg 又想要 mg），且数值+单位无法放 SUPP 时，用 FA 的 `DOSEALT`（IG 示例）。

---

## 6. 完整示例记录

下面演示一个双盲研究中的受试者 `ABC-001-001`，CRF 按瓶（Bottle A/B）与片数收集。第 1、2、5 行是实际给药（`PERFORMED`），第 3 行是漏服（`ECOCCUR = N`，`ECREASOC = PATIENT MISTAKE`），第 4、6 行是计划给药（`SCHEDULED`）。EX 的聚合见第 4 节规则。

| STUDYID | DOMAIN | USUBJID | ECSEQ | ECLNKID | ECLNKGRP | ECTRT | ECMOOD | ECPRESP | ECOCCUR | ECREASOC | ECDOSE | ECDOSU | ECDOSFRM | ECDOSFRQ | ECROUTE | EPOCH | ECSTDTC | ECENDTC | ECSTDY | ECENDY |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| ABC-001 | EC | ABC-001-001 | 1 | A2-20240301 | G1 | BOTTLE A | PERFORMED | Y | Y | | 2 | TABLET | TABLET | QD | ORAL | TREATMENT | 2024-03-01 | 2024-03-07 | 1 | 7 |
| ABC-001 | EC | ABC-001-001 | 2 | B1-20240301 | G1 | BOTTLE B | PERFORMED | Y | Y | | 1 | TABLET | TABLET | QD | ORAL | TREATMENT | 2024-03-01 | 2024-03-07 | 1 | 7 |
| ABC-001 | EC | ABC-001-001 | 3 | A0-20240308 | G2 | BOTTLE A | PERFORMED | Y | N | PATIENT MISTAKE | | TABLET | TABLET | QD | ORAL | TREATMENT | 2024-03-08 | 2024-03-08 | 8 | 8 |
| ABC-001 | EC | ABC-001-001 | 4 | | G1 | BOTTLE A | SCHEDULED | Y | | | 2 | TABLET | TABLET | QD | ORAL | TREATMENT | 2024-03-01 | 2024-03-01 | 1 | 1 |
| ABC-001 | EC | ABC-001-001 | 5 | A2-20240309 | G2 | BOTTLE A | PERFORMED | Y | Y | | 2 | TABLET | TABLET | QD | ORAL | TREATMENT | 2024-03-09 | 2024-03-14 | 9 | 14 |
| ABC-001 | EC | ABC-001-001 | 6 | | G1 | BOTTLE B | SCHEDULED | Y | | | 1 | TABLET | TABLET | QD | ORAL | TREATMENT | 2024-03-01 | 2024-03-01 | 1 | 1 |

**这个例子在演示什么：**

- 行 1-2：同一次给药涉及两瓶，各记一行，`ECLNKGRP = G1` 把两瓶绑成“同一次给药”，便于后续聚合成一条 EX。
- 行 3：2024-03-08 受试者没吃瓶 A，`ECOCCUR = N`、`ECREASOC = PATIENT MISTAKE`，`ECDOSE` 留空——**不能用 0 表示漏服**；v3.4 中原因直接写在 EC 行，不需要建 SUPPEC 记录。
- 行 4：计划给药 `SCHEDULED`，只写计划剂量，`ECOCCUR` 不填（计划记录一般不用）。
- 行 5：3 月 9 日起恢复，`ECLNKID` 换新值。
- 行 6：瓶 B 的计划记录，与行 1 对应。

如果后续换算成 EX（假设每瓶每片 10 mg），聚合结果会是：2024-03-01~03-07 合计 30 mg QD、03-08 缺失（缺口）、03-09~03-14 合计 30 mg QD——**漏服在 EX 里表现为时间缺口，而不是一条 0 剂量记录**。

v3.4 中漏服原因不再需要单独的 SUPPEC：第 3 行已用标准变量 `ECREASOC = PATIENT MISTAKE` 表达。只有当原因需要更长的叙述性说明、而 `ECREASOC` 装不下时，才考虑 SUPPEC 的补充限定。

---

## 7. 常见错误与 Pinnacle 21 常报问题

1. **把 EC 当成 EX 的完全复制**：若两域逐行完全相同，EC 就没有存在意义（可省），却还硬交。要么让 EC 保留原始粒度，要么不交 EC。
2. **`ECDOSE` 与 `ECDOSTXT` 同时有值**：互斥，P21 常见提示大意是“ECDOSE and ECDOSTXT should not both be populated”。
3. **用 `ECDOSE = 0` 表示漏服**：IG 明确禁止；应用 `ECOCCUR = N`。
4. **`ECOCCUR = N` 却没有任何限定/时间变量**：无法解释“哪次漏了”，应至少保留 `ECSTDTC`/`VISIT` 等等粒度信息。
5. **`ECMOOD` 只填了一部分记录**：一旦实现 `ECMOOD`，所有记录都必须有值。
6. **`ECSTDTC` 有值但 `ECENDTC` 空（时点给药）**：时点给药应把 `ECSTDTC` 复制到 `ECENDTC`。
7. **`ECTRT` 写了剂量/剂型**：如 `DRUG X 500MG TABLET`，应拆到 `ECDOSE`/`ECDOSU`/`ECDOSFRM`。
8. **`ECDOSU` 用了非 CT 值**：`(UNIT)` 有受控术语，`TABLET`、`mL`、`mg/kg` 等应取标准值。
9. **日期非 ISO 8601 或强行补全**：`2024/03/01`、`01-MAR-2024`，或把 `2024-03` 补成 `2024-03-01`。
10. **`ECENDTC` 早于 `ECSTDTC`**：逻辑错误，P21 常见提示大意是“ECENDTC is before ECSTDTC”。
11. **`ECSTDY`/`ECENDY` 出现 0 或算错**：给药当天应为 1。
12. **`ECSEQ` 重复**：同一受试者内不唯一。
13. **盲态信息泄露**：`ECTRT` 在盲态研究里直接写真实药名，破坏盲态。盲态下应写 `TABLET A`/`MASKED`。
14. **EC→EX 无派生说明**：EC 与 EX 都在，但 define 没写怎么换算，审阅者无法复算。
15. **（v3.4）漏服原因仍塞 SUPPEC 或自造变量**：`ECREASOC` 已是 EC 的标准 Record Qualifier，应直接放在 EC 行并配 `ECOCCUR = N`；只有 `ECREASOC` 之外的补充说明才进 SUPPEC。
16. **（v3.4）仍按 3.3 的 44 变量表建 spec**：漏掉 `ECREASOC`，导致漏服原因没有标准落点，审阅者只能看到 `ECOCCUR = N` 却不知原因。
17. **（v3.4）`ECDOSFRQ`/`ECDOSRGM` 的 Role 仍写成 Variable Qualifier**：v3.4 已改为 Record Qualifier，define 的 Role 属性与 spec 模板都要同步；否则变量元数据与 IG 不一致。

---

## 8. v3.4 与 v3.3 差异（对照）

**v3.4 基线**：EC 在 SDTMIG v3.4（对应 SDTM v2.0）中仍是 Interventions 域，`ec.xpt`，结构为“每受试者、每方案规定治疗、每恒定剂量区间、每 mood 一行”，Key 为 `STUDYID, USUBJID, ECTRT, ECMOOD, ECSTDTC`，共 **45 个变量**（v3.3 为 44 个）。核心定位不变：原始收集粒度归 EC，按方案单位聚合换算归 [[EX_暴露]]。

| 变化 | v3.3 | v3.4 | 影响 |
|---|---|---|---|
| 新增变量 | — | `ECREASOC`（Reason for Occur Value，Record Qualifier，Perm） | 漏服/未给药/临床暂停等原因成为标准字段，可直接分析，不必再塞 SUPPEC |
| 删除变量 | — | 无 | — |
| 角色 | `ECDOSFRQ`、`ECDOSRGM` 为 Variable Qualifier | 两者改为 Record Qualifier | define 的 Role 与 spec 模板需同步；语义仍是修饰整条给药记录 |
| 结构/CT | 44 变量；结构同左 | 45 变量；结构不变；`(BRDGMOOD)`、`(UNIT)`、`(FREQ)`、`(ROUTE)` 随 CT 版本更新 | 按 v3.4 CT 复核 `ECMOOD`、`ECDOSU`、`ECDOSFRQ`、`ECROUTE` 取值 |

**从 3.3 升级到 3.4 的动作**：①在 spec 与数据集中新增 `ECREASOC`，在 `ECOCCUR = N` 的记录上写明未发生原因，并清理原先放在 SUPPEC 的同类内容；②把 `ECDOSFRQ`、`ECDOSRGM` 的 Role 改为 Record Qualifier；③按 v3.4 CT 复核 `ECMOOD`、`(UNIT)`、`(FREQ)`、`(ROUTE)`；④更新 define 的 `SDTMIGVER = 3.4`、`SDTMVER = 2.0`，保留 EC→EX 的派生说明与 RELREC 关系。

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
- [[CM_合并用药]]
- [[PR_操作与程序]]
- [[AG_操作剂]]
- [[SUPP_补充限定]]
- [[RELREC_记录关系]]
- [[09_DefineXML与Pinnacle21]]
- [[10_版本差异_v3.3与v3.4]]
