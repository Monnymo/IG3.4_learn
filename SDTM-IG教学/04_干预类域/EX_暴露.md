---
title: EX 暴露（Exposure）
tags:
  - SDTM
  - SDTMIG34
  - 干预类
  - EX
category: 干预类域
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
related:
  - "[[00_SDTM教程总索引]]"
  - "[[DM_人口学]]"
  - "[[EC_按收集方式记录的暴露]]"
  - "[[CM_合并用药]]"
  - "[[PR_操作与程序]]"
  - "[[AG_操作剂]]"
  - "[[SUPP_补充限定]]"
  - "[[RELREC_记录关系]]"
created: 2026-12-06
---

# EX 暴露（Exposure）

> 一句话：EX 是**方案规定试验治疗**的“分析版暴露账本”——按方案规定单位、按**恒定剂量区间**记录，一个区间一行；它是 `DM.RFXSTDTC`/`RFXENDTC` 的唯一来源，也是所有“受试者到底接受了多少试验药”分析的起点。
>
> 读者定位：零基础。读完能看懂 EX 的 spec、理解“恒定剂量区间”是什么、会从 EC 聚合出 EX、会由 EX 反推 DM 的参考日期、能分清 EX/EC/CM/AG 的边界。
> 版本：SDTMIG v3.4（对应 SDTM v2.0）。

分类：干预类域 ｜ 总索引：[[00_SDTM教程总索引]] ｜ 相关：[[EC_按收集方式记录的暴露]]、[[DM_人口学]]、[[CM_合并用药]]、[[PR_操作与程序]]、[[AG_操作剂]]

---

## 1. 用途与适用场景

EX（Exposure）属于 **Interventions（干预类）** 域，专门记录**受试者暴露于方案规定试验治疗（protocol-specified study treatment）**的细节。这里的“试验治疗”包括但不限于：安慰剂（placebo）、阳性对照药（active comparator）、研究性产品（investigational product）。

**什么时候必须有 EX：**

- 任何包含**方案规定试验治疗**的研究，都必须提交 EX。这是 IG 的硬要求。
- 需要知道“受试者到底在什么时间段、按什么剂量、什么途径接受了试验药”。
- 需要支撑 `DM.RFXSTDTC`/`RFXENDTC` 的派生（首次/末次研究治疗时间）。

**什么时候不用 EX（或不能用 EX）：**

- **非方案规定用药**（受试者自己吃的药、为治疗 AE 加的药）→ 进 [[CM_合并用药]]，不进 EX。
- **检查/操作中使用的制剂**（造影剂、麻醉剂、支气管扩张剂）→ 进 [[AG_操作剂]]；它们虽然可能是“药”，但不是“方案规定的试验治疗”。
- **药物发放/回收/清点**（发了几盒、退回几片）→ 进 DA（药物计数），不进 EX。
- **尚未揭盲、无法用方案单位表达剂量时**，IG 明确说 EX **暂不填**（待揭盲后再补）。此时原始给药可先在 EC 里保留。
- 餐食/营养品 → [[ML_餐食]]；烟酒咖啡 → [[SU_物质使用]]；手术操作 → [[PR_操作与程序]]。

**EX 的一个关键认知：EX 通常是“派生数据集”。**

IG 原文说，EX 在大多数情况下是**derived** 的：`EXDOSU` 反映的是**方案规定的单位**，而收集的原始数据点（如片数、输注体积）连同其他输入（随机化文件、浓度、规格、药物计数）一起，用来**推导** EX 记录。这就决定了 EX 与 [[EC_按收集方式记录的暴露]] 的分工：

> **EC 是原始收集（片数、mL），EX 是换算后的分析值（mg、mg/kg）。**

常见判定暴露的方法，从“最直接”到“最不直接”依次是：

1. 研究者**实际观察**到给药；
2. 自动发药设备记录的给药；
3. 受试者**回忆**；
4. 由**药物计数**数据推导；
5. 由**方案**推导。

方法越不直接，越需要在 define 里说清楚 EX 是怎么来的。

### 1.1 四个典型场景，帮你判断该不该建 EX

**场景一：开放标签、口服片剂、按 mg 收集。** CRF 上直接写“每次 20 mg、每日一次、2024-03-01 至 2024-04-21”。这类数据可以直接进 EX，EC 与 EX 完全重复，EC 可省。EX 一行覆盖整段恒定剂量区间。

**场景二：双盲、按瓶发药、按片数收集。** CRF 上写“Bottle A 每次 2 片、Bottle B 每次 1 片，每日一次”。受试者和研究者都不知道每瓶里是什么。这时先把原始片数记进 EC；揭盲后知道 Bottle A 每片 10 mg、Bottle B 是安慰剂，再把“2 片×10 mg + 1 片×0 mg = 20 mg”聚合成一条 EX。EC 保留了“为什么是 20 mg”的证据。

**场景三：静脉输注、按 mL 和浓度收集。** CRF 上写“输注 99 mL、浓度 5.5 mg/mL、体重 55 kg”。方案单位是 mg/kg。先算实际总量 99×5.5=544.5 mg，再除以 55 kg 得 9.9 mg/kg，写进 EX；EC 里保留 99 mL 与 5.5 mg/mL。审阅者可以复算。

**场景四：滴定研究。** 起始 20 mg，因毒性降到 15 mg，再因疗效不足升到 25 mg。每一个剂量水平都是一个恒定剂量区间，EX 至少三条，剂量变化当天切开。若 CRF 还记录了每次实际服药，EC 可能更多条。

这四个场景的共同点：**EX 回答“按方案单位，受试者接受了多少”，EC 回答“原始记录长什么样”。**

### 1.2 为什么 EX 是“必须”，而 EC 常常“可选”

因为监管审阅和统计分析都需要一个**统一口径**的暴露变量。不同中心、不同 CRF 可能用片、mL、puff、袋等不同单位收集，如果不统一成 mg/mg/kg，就无法比较、无法做暴露-反应分析。EX 就是那个统一口径。EC 则是为了**可追溯**：当 EX 的数字是算出来的，审阅者必须能回到原始记录复算。所以 IG 说“EX 在所有含方案规定试验治疗的研究中必须存在”，而“EC 在整个数据集与 EX 完全重复时可省”。一句话：**EX 面向分析，EC 面向溯源**。

### 1.3 “暴露可信度阶梯”对设计的启示

IG 列的 5 种方法不是学术分类，而是提醒：不同来源的数据质量不同，派生规则要相应写清楚。实际观察最可靠，但成本最高；由方案推导最省事，但可能与实际不符。设计时应至少做到：如果 EX 是由药物计数推导的，要说明“领药量 − 回收量 = 服用量”的假设，以及是否扣除漏服；如果是由受试者回忆推导的，要说明回忆的时间窗和缺失处理。审阅者不一定要求最精确的来源，但一定要求“来源与派生透明”。这也是为什么 EX 常与 EC、DA 一起出现：它们分别回答“原始记录”“发放回收”，共同支撑 EX。

> **零基础提示：什么叫“恒定剂量区间（constant-dosing interval）”？**
> 就是一个时间段内，**治疗、剂量、频次、输注速率都不变**。例如“每周一次、每次 100 mg、连续 6 周”，如果每次给药都被记录，可以拆成 6 条 EX（每周一条）；如果只记录整段治疗，就合成 1 条 EX（覆盖 6 周）。这个“切多细”由申办方定义，但要能支持分析。**剂量一变，区间就要切开**：从 20 mg 降到 15 mg，必须在变化当天切成两条 EX。

---

## 2. 数据集结构

| 项目 | 内容 |
|---|---|
| 所属类别 | Interventions（干预类域） |
| 标准版本 | SDTMIG v3.4（对应 SDTM v2.0） |
| 数据集文件 | `ex.xpt` |
| 数据集 Label | Exposure |
| 结构（one record per …） | **One record per protocol-specified study treatment, constant-dosing interval, per subject**（每个受试者、每个方案规定治疗、每个恒定剂量区间一行） |
| Key 变量 | `STUDYID, USUBJID, EXTRT, EXSTDTC`；跨域关联常用 `EXLNKID`/`EXLNKGRP` |
| 是否有 `--SEQ` | **有**，即 `EXSEQ`，Req |
| 典型记录量级 | 每受试者 1 条（整段治疗）到数十条（频繁滴定/多次给药） |
| 排序 | 通常按 `USUBJID, EXSEQ`，`EXSEQ` 按时间递增 |
| 变量前缀 | `EX` |
| 必备性 | 所有含方案规定试验治疗的研究**必须**有 EX |

**“恒定剂量区间”的切分示例**（IG 原文）：某研究每周一次、标准剂量、连续 6 周。

- 若**不收集**每次给药信息 → EX 每人 **1 条**，覆盖整个 6 周治疗期。
- 若**监测**每次给药 → EX 最多 **6 条**，每周一条。

**什么进什么不进（一句话判断）**：

- 进：方案规定试验治疗的“治疗名 + 剂量 + 单位 + 频次 + 途径 + 起止 + 阶段”。
- 不进：非试验药（→CM）、原始片数/mL（→EC 或作为 EX 的输入）、发药回收（→DA）、检查用制剂（→AG）。

### 2.1 记录粒度怎么选

粒度没有标准答案，但有四个判断原则。第一，**分析需要多细就记多细**：如果主要终点只是“是否暴露”，整段一条足够；如果要做暴露-反应、剂量-时间曲线，就必须按剂量区间甚至逐次给药记。第二，**剂量、频次、途径、剂型任一变化就切开**，否则一条记录内部自相矛盾，`EXDOSE` 到底代表哪一段就说不清。第三，**不要把“发药”当成“暴露”**：受试者领了 30 片不代表吃了 30 片；EX 记的是“实际接受”，不是“领走”。这也是为什么 EX 常需结合 EC 或 DA（药物计数）来派生。第四，**保持与 DM 的参考日期一致**：`EXSTDTC` 的最早值会成为 `DM.RFXSTDTC`，如果粒度切得太粗、把给药前的时间也算进去，会污染研究参考期，进而让全库 `--DY` 出错。

---

## 3. 变量逐个说明

按源表顺序列出**全部 37 个变量**，`Perm` 一个不省。本域 v3.4 无新增变量；EX 与 EC 已拆为两个独立数据集，详见第 8 节。

### 3.1 标识类（Identifier）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| STUDYID | Study Identifier | Char | Identifier | Req | 研究编号 | 全研究统一 |
| DOMAIN | Domain Abbreviation | Char | Identifier | Req | 固定值 `EX` | 本域缩写 |
| USUBJID | Unique Subject Identifier | Char | Identifier | Req | 全研究唯一 | 与 DM 一致 |
| EXSEQ | Sequence Number | Num | Identifier | Req | 任意有效数字 | 受试者内唯一序号，建议按时间递增 |
| EXGRPID | Group ID | Char | Identifier | Perm | 自由文本 | 把一组相关记录绑在一起（如联合用药方案） |
| EXREFID | Reference ID | Char | Identifier | Perm | 自由文本 | 内部/外部标识，如试剂盒号、瓶签、药瓶 ID |
| EXSPID | Sponsor-Defined Identifier | Char | Identifier | Perm | 自由文本 | 申办方自定义引用号 |
| EXLNKID | Link ID | Char | Identifier | Perm | 自由文本 | 跨域一对一关联键 |
| EXLNKGRP | Link Group ID | Char | Identifier | Perm | 自由文本 | 跨域多对一关联键（多条 EC 聚合成一条 EX 时用） |

### 3.2 主题与分类类（Topic / Grouping）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| EXTRT | Name of Treatment | Char | Topic | Req | 自由文本/`*` | 方案规定试验治疗名称；**只写药名**，剂量/剂型拆到别的变量 |
| EXCAT | Category of Treatment | Char | Grouping Qualifier | Perm | 自由文本/`*`，如 `ACTIVE COMPARATOR` | 治疗大类 |
| EXSCAT | Subcategory of Treatment | Char | Grouping Qualifier | Perm | 自由文本/`*` | 大类下的细分 |

### 3.3 剂量类（Record / Variable Qualifier）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| EXDOSE | Dose | Num | Record Qualifier | Exp | 数值 | 每次/每区间剂量（方案单位）；与 `EXDOSTXT` 互斥；安慰剂写 0 |
| EXDOSTXT | Dose Description | Char | Record Qualifier | Perm | 自由文本，如 `200-400` | 非数值/范围剂量；与 `EXDOSE` 互斥 |
| EXDOSU | Dose Units | Char | Variable Qualifier | Exp | `(UNIT)`，如 `mg`、`mg/kg`、`mg/m2` | **方案规定单位**，EX 的核心 |
| EXDOSFRM | Dose Form | Char | Variable Qualifier | Exp | `(FRM)`，如 `TABLET`、`INJECTION` | 剂型 |
| EXDOSFRQ | Dosing Frequency per Interval | Char | Record Qualifier | Perm | `(FREQ)`，如 `QD`、`BID`、`Q2H` | 给药频次 |
| EXDOSRGM | Intended Dose Regimen | Char | Record Qualifier | Perm | 自由文本，如 `TWO WEEKS ON, TWO WEEKS OFF` | 计划方案描述 |
| EXROUTE | Route of Administration | Char | Record Qualifier | Perm | `(ROUTE)`，如 `ORAL`、`INTRAVENOUS` | 给药途径 |
| EXLOT | Lot Number | Char | Record Qualifier | Perm | 自由文本 | 产品批号 |
| EXLOC | Location of Dose Administration | Char | Record Qualifier | Perm | `(LOC)`，如 `ARM`、`ABDOMEN` | 给药部位 |
| EXLAT | Laterality | Char | Variable Qualifier | Perm | `(LAT)`，如 `LEFT`、`RIGHT` | 偏侧性 |
| EXDIR | Directionality | Char | Variable Qualifier | Perm | `(DIR)`，如 `ANTERIOR`、`LOWER` | 方向性 |
| EXFAST | Fasting Status | Char | Record Qualifier | Perm | `(NY)`：`Y`/`N` | 是否空腹给药 |
| EXADJ | Reason for Dose Adjustment | Char | Record Qualifier | Perm | `*`/自由文本 | 为什么调整剂量（如 `Reduced due to toxicity`） |

### 3.4 时间类（Timing）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| TAETORD | Planned Order of Element within Arm | Num | Timing | Perm | 整数 | 给药开始所在元素的计划顺序 |
| EPOCH | Epoch | Char | Timing | Perm | `(EPOCH)`，如 `RUN-IN`、`TREATMENT` | 记录所处试验阶段 |
| EXSTDTC | Start Date/Time of Treatment | Char | Timing | Exp | ISO 8601 | 给药开始日期时间 |
| EXENDTC | End Date/Time of Treatment | Char | Timing | Exp | ISO 8601 | 给药结束；时点给药时**复制 `EXSTDTC`** |
| EXSTDY | Study Day of Start of Treatment | Num | Timing | Perm | 整数，无 0 | 相对 `RFSTDTC` |
| EXENDY | Study Day of End of Treatment | Num | Timing | Perm | 整数，无 0 | 相对 `RFSTDTC` |
| EXDUR | Duration of Treatment | Char | Timing | Perm | ISO 8601 duration | CRF 直接收集的持续时间 |
| EXTPT | Planned Time Point Name | Char | Timing | Perm | 自由文本，如 `AM` | 计划时间点名称 |
| EXTPTNUM | Planned Time Point Number | Num | Timing | Perm | 数值 | `EXTPT` 的数值版 |
| EXELTM | Planned Elapsed Time from Time Point Ref | Char | Timing | Perm | ISO 8601 duration，如 `-PT30M` | 相对参照点的计划经过时间 |
| EXTPTREF | Time Point Reference | Char | Timing | Perm | 自由文本，如 `STD BREAKFAST` | 参照点 |
| EXRFTDTC | Date/Time of Reference Time Point | Char | Timing | Perm | ISO 8601 | 参照点具体日期时间 |

### 3.5 补充：最易混的几组

- **`EXTRT` vs `EXDOSE`/`EXDOSU`/`EXDOSFRM`**：`EXTRT` 只放药名；`ASPIRIN 100MG TABLET` 是典型的错误值，应拆开。
- **`EXDOSE` vs `EXDOSTXT`**：数值 vs 文本/范围，互斥。`EXDOSE = 0` 只用于**安慰剂**，不用于漏服（漏服不进 EX）。
- **`EXDOSU` vs `EXDOSFRM`**：单位（mg、mg/kg）vs 剂型（TABLET、CAPSULE），不要混。
- **`EXSTDTC`/`EXENDTC` vs `EXSTDY`/`EXENDY`**：日期 vs 研究日。研究日以 `RFSTDTC` 为基准、无 0。
- **`EXLNKID` vs `EXLNKGRP`**：一对一 vs 多对一。EC→EX 聚合时，多条 EC 用 `ECLNKGRP` 指向一条 EX。
- **`EXLOC`/`EXLAT` 的“多值”**：若多次注射部位不同（腹部左/中/右），EX 可只写共同的 `EXLOC`，或用 IG 4.2.8.3 的多值处理；不要在一格里堆多个部位。

---

## 4. 关键派生规则

1. **记录何时创建**：受试者每暴露于方案规定试验治疗一个“恒定剂量区间”，就建一条 EX。区间内治疗、剂量、频次、途径不变；任一变化即切开。
2. **`EXTRT` 只写治疗名**：剂量、剂型、频次分别放 `EXDOSE`/`EXDOSU`/`EXDOSFRM`/`EXDOSFRQ`。
3. **安慰剂写法**：`EXTRT = PLACEBO`、`EXDOSE = 0`（表示 0 mg 有效成分）。不要因为“没给有效成分”就不建 EX。
4. **`EXDOSU` 必须是方案单位**：这是 EX 与 EC 的根本区别。EC 可能用 `TABLET`/`mL`，EX 必须换算成 `mg`/`mg/kg`/`mg/m2`。换算依赖：片数×每片 mg、体积×浓度、剂量/体重、剂量/体表面积。
5. **从 EC 聚合到 EX**：
   - 先按方案单位换算每条 EC 的给药量；
   - 合并“同治疗 + 同剂量 + 同频次 + 连续时间”的区间；
   - 剂量/频次变化处切开；
   - **漏服/未给药不生成 EX 记录**，其影响表现为 EX 记录之间的**时间缺口**；
   - 聚合程度（逐次 vs 整段）由申办方定义，并在 define 中写明派生。
6. **时点给药复制日期**：口服片、预充注射器等只收集到一个日期时间时，`EXENDTC = EXSTDTC`。
7. **由 EX 反推 DM**：`DM.RFXSTDTC = MIN(EXSTDTC)`；`DM.RFXENDTC = MAX(EXENDTC)`（若 `EXENDTC` 全空，则用 `MAX(EXSTDTC)`）。这是 EX 与 DM 之间最重要的联动。
8. **研究日**：`EXSTDY = EXSTDTC - RFSTDTC`，`EXENDY = EXENDTC - RFSTDTC`，结果无 0（给药当天为 1）。日期不完整时不计算。
9. **`EXDUR` 只在 CRF 直接收集时填**：能用起止日期算的，不填 `EXDUR`。
10. **剂量调整要留痕**：剂量变化时切开记录，并在新记录上写 `EXADJ`（如 `Reduced due to toxicity`）。旧记录不必重复写。
11. **`VISITNUM` 的使用边界**：只有当**整个剂量区间落在一次临床访视内**（如门诊注射）时，才可加 `VISITNUM`。若受试者在家吃药、区间跨访视，**不要**加 `VISITNUM`，也不能用 `VISITNUM` 表示“某次访视开始用药后持续一段时间”。
12. **不得用 `EXVAMT`/`EXVAMTU` 记原始量**：当 EC 与 EX 同时实现时，收集值应放 `ECDOSE`/`ECDOSU`，EX 里不要再用 `EXVAMT`/`EXVAMTU`。
13. **盲态处理**：研究仍处于盲态、无法用方案单位表达剂量时，EX 暂不填；待揭盲后补齐。

### 4.1 一个完整的 EC→EX 换算示例

假设某双盲研究，CRF 按瓶收集片数，揭盲后已知：Bottle A 每片 10 mg 活性成分，Bottle B 为安慰剂（每片 0 mg）。受试者 ABC-001-001 的 EC 记录如下：3 月 1 日至 3 月 7 日，Bottle A 2 片 QD、Bottle B 1 片 QD；3 月 8 日，Bottle A 0 片（漏服）、Bottle B 1 片；3 月 9 日至 3 月 14 日，Bottle A 2 片 QD、Bottle B 1 片 QD。

换算过程：每日活性成分 = 2×10 + 1×0 = 20 mg。3 月 8 日 Bottle A 为 0，活性成分 = 0×10 + 1×0 = 0 mg，属于“未给药”，不生成 EX 记录。聚合后的 EX 是：3 月 1 日至 3 月 7 日一条、3 月 9 日至 3 月 14 日一条，均为 DRUG A、20 mg、QD、ORAL。

这里有三个要点。第一，**漏服的 3 月 8 日没有 EX 记录**，它表现为两条 EX 之间的时间缺口，而不是一条 `EXDOSE = 0` 的记录；`EXDOSE = 0` 只留给安慰剂。第二，虽然 Bottle B 每天都吃，但它是 0 mg 安慰剂，不影响活性成分剂量，所以不单独生成 DRUG A 的 EX 记录；若方案要求把安慰剂也作为治疗记录，可另建 `EXTRT = PLACEBO`。第三，define 里必须写清“每片 10 mg、按瓶换算、漏服不生成记录”这三条派生规则，否则审阅者无法从 EC 复算到 EX。

### 4.2 四种常见的聚合失败模式

第一，把不同剂量合并成一条，导致 `EXDOSE` 只能写平均值或最高值，丢失剂量-时间信息。第二，把漏服写成 0 剂量记录，污染“安慰剂 = 0”的语义。第三，把不同途径（口服与静脉）合并，`EXROUTE` 无法单值。第四，把不同 EPOCH（如 RUN-IN 与 TREATMENT）合并，`EPOCH` 只能取一个，导致按阶段分析失真。避免方法很简单：**治疗、剂量、频次、途径、剂型、EPOCH 任一不同就切开**。切得细不会丢信息，切得粗却会永久损失信息。

---

## 5. 与其他域的关系

- **与 [[EC_按收集方式记录的暴露]]**：**最核心的一对关系**。EC 是原始收集（片数、mL、浓度），EX 是换算后的分析值（mg、mg/kg）。EC→EX 的聚合程度由申办方定义；关系可描述时用 `--LNKID`/`--LNKGRP` 在 [[RELREC_记录关系]] 中说明；EX 的派生必须写进 define。
- **与 [[DM_人口学]]**：`DM.RFXSTDTC`/`RFXENDTC` 由 EX 的最早/最晚暴露派生；`EXSTDY`/`EXENDY` 以 `DM.RFSTDTC` 为基准；`USUBJID` 必须一致。
- **与 [[CM_合并用药]]**：EX 是方案试验治疗，CM 是其他所有用药。同一成分若既是试验药又被额外使用，分两条、分属两域。
- **与 [[AG_操作剂]]**：EX 是治疗性试验治疗；检查/操作中给的制剂进 AG。
- **与 [[PR_操作与程序]]**：若给药绑定某次操作（如门诊注射），可加 `VISITNUM`/`VISIT` 或用 `--LNKID` 关联 PR；但“给药”本身仍在 EX。
- **与 DA（药物计数，Findings）**：DA 记录发放/回收/依从性，可作为 EX 派生的输入，但不是 EX。
- **与 [[SUPP_补充限定]]（SUPPEX）**：标准变量放不下的信息放 SUPPEX，不要擅自加列。
- **与 FA（Findings About）**：当同一剂量需用第二种单位表达、且数值+单位无法放 SUPP 时，用 FA 的 `DOSEALT`（IG 示例：已用 mg/kg，又想要 mg）。

还有一个容易被忽略的关系：**EX 与 ADaM 的 ADEX/ADSL**。SDTM 的 EX 是原始暴露，ADaM 里会据此派生“暴露时长、剂量强度、是否暴露”等分析变量；SDTM 阶段不要预先算好这些分析指标，否则一旦分析计划调整就要返工。同理，`DM.RFXSTDTC`/`RFXENDTC` 是 SDTM 层的参考日期，不应把“末次给药后随访 30 天”这类分析窗口塞进 EX 或 DM。保持 SDTM“记录事实”、ADaM“派生分析”的分工，是这两层都不出错的前提。

---

## 6. 完整示例记录

下面演示受试者 `ABC-001-001` 的 6 条 EX，覆盖：整段恒定剂量、剂量下调、剂量上调、时点给药、安慰剂、以及一段重新加量。假设 `RFSTDTC = 2024-03-01`。

| STUDYID | DOMAIN | USUBJID | EXSEQ | EXTRT | EXDOSE | EXDOSU | EXDOSFRM | EXDOSFRQ | EXROUTE | EXADJ | EPOCH | EXSTDTC | EXENDTC | EXSTDY | EXENDY |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| ABC-001 | EX | ABC-001-001 | 1 | DRUG A | 20 | mg | TABLET | QD | ORAL | | TREATMENT | 2024-03-01 | 2024-04-21 | 1 | 52 |
| ABC-001 | EX | ABC-001-001 | 2 | DRUG A | 15 | mg | TABLET | QD | ORAL | Reduced due to toxicity | TREATMENT | 2024-04-22 | 2024-06-01 | 53 | 93 |
| ABC-001 | EX | ABC-001-001 | 3 | DRUG A | 25 | mg | TABLET | QD | ORAL | Increased due to suboptimal efficacy | TREATMENT | 2024-06-02 | 2024-07-01 | 94 | 123 |
| ABC-001 | EX | ABC-001-001 | 4 | PLACEBO | 0 | mg | TABLET | QD | ORAL | | TREATMENT | 2024-07-02 | 2024-07-02 | 124 | 124 |
| ABC-001 | EX | ABC-001-001 | 5 | DRUG A | 30 | mg | TABLET | BID | ORAL | | TREATMENT | 2024-07-03 | 2024-07-10 | 125 | 132 |
| ABC-001 | EX | ABC-001-001 | 6 | DRUG A | 30 | mg | TABLET | QD | ORAL | | TREATMENT | 2024-07-11 | 2024-07-20 | 133 | 142 |

**这个例子在演示什么：**

- 行 1：整段恒定剂量，20 mg QD，从第 1 天到第 52 天，一条记录覆盖整段。
- 行 2：剂量因毒性下调到 15 mg，**必须切开**成新记录，`EXADJ` 说明原因。
- 行 3：剂量因疗效不足上调到 25 mg，再切一条。
- 行 4：时点给药的安慰剂，`EXDOSE = 0`、`EXENDTC = EXSTDTC`（同一天），表示 0 mg 有效成分。
- 行 5-6：频次从 QD 变成 BID 后又回到 QD，各自切开；体现“频次变也要切区间”。

配套：由这 6 条可派生 `DM.RFXSTDTC = 2024-03-01`、`DM.RFXENDTC = 2024-07-20`。

如果这段数据来自 EC（例如 CRF 记的是片数），则 EC 里可能是“2 片 QD”“1.5 片 QD”等原始值，聚合时按每片 10 mg 换算成 20/15/25 mg，并在 define 写明换算规则。

### 6.1 与上面 EX 对应的 EC（教学构造）

为说明聚合关系，假设行 1 的 20 mg 来自“Bottle A 2 片 QD”，对应的 EC 是：`ECTRT = BOTTLE A`、`ECMOOD = PERFORMED`、`ECOCCUR = Y`、`ECDOSE = 2`、`ECDOSU = TABLET`、`ECDOSFRQ = QD`、`ECSTDTC = 2024-03-01`、`ECENDTC = 2024-04-21`。行 2 的 15 mg 来自“Bottle A 1.5 片 QD”，EC 里 `ECDOSE = 1.5`、`ECDOSU = TABLET`；行 3 的 25 mg 来自“Bottle A 2.5 片 QD”。可见 EC 用片、EX 用 mg，二者通过“每片 10 mg”的换算规则相连。若 CRF 还区分 Bottle B（安慰剂），EC 里会有额外的 BOTTLE B 记录，但聚合进 EX 时按 0 mg 处理，或并入同一治疗记录。**EC 用收集单位，EX 用方案单位**——这条边界贯穿整个域。

---

## 7. 常见错误与 Pinnacle 21 常报问题

EX 的问题高度集中在三处：**域边界**（该不该进 EX）、**区间切分**（一条记录是否真的恒定）、**EC/EX 一致性**（换算是否可复算）。P21 的自动规则能抓一部分结构和 CT 问题，但“剂量变了没切区间”“EC 与 EX 对不上”这类语义问题，主要靠审阅者人工发现。因此，除了跑 P21，还要做三件事：按 `USUBJID` 核对 `RFXSTDTC` 与 `MIN(EXSTDTC)` 是否一致；按治疗与剂量排序，看相邻区间是否重叠或断层；随机抽几条 EC，手工复算 EX 的换算。下面列出的错误按这三类排列。

1. **把非试验药放进 EX**：受试者自己买的药、治疗 AE 的药应进 CM。P21 不会直接报，但审阅者会质疑“为什么 EX 里有方案没规定的药”。
2. **`EXTRT` 写了剂量/剂型**：如 `DRUG A 20MG TABLET`，应拆到 `EXDOSE`/`EXDOSU`/`EXDOSFRM`。
3. **`EXDOSE` 与 `EXDOSTXT` 同时有值**：互斥，P21 常见提示大意是“EXDOSE and EXDOSTXT should not both be populated”。
4. **用 `EXDOSE = 0` 表示漏服**：EX 不记录漏服；漏服表现为区间缺口，或用 EC 的 `ECOCCUR = N`。
5. **`EXDOSU` 用了收集单位**：如把 `TABLET`、`mL` 直接写进 EX，而方案单位是 `mg`/`mg/kg`。这是 EX/EC 混用的典型。
6. **剂量变化没切区间**：一条记录里前半段 20 mg、后半段 15 mg，违反“恒定剂量区间”定义。
7. **`EXENDTC` 早于 `EXSTDTC`**：P21 常见提示大意是“EXENDTC is before EXSTDTC”。
8. **时点给药 `EXENDTC` 为空**：应复制 `EXSTDTC`。
9. **`EXSTDY`/`EXENDY` 出现 0 或算错**：给药当天应为 1；日期不完整不计算。
10. **`EXSEQ` 重复**：同一受试者内不唯一。
11. **`EXSTDTC` 为空**：`EXSTDTC` 是 Exp，缺失会导致无法派生 `RFXSTDTC`，`--DY` 全线失效。
12. **`DM.RFXSTDTC` 与 `MIN(EXSTDTC)` 不一致**：两域对不上，P21/审阅会发现。
13. **在家用药却加了 `VISITNUM`**：违反 IG 对 `VISITNUM` 的使用边界。
14. **盲态研究直接写真实药名**：`EXTRT` 泄露盲底；应待揭盲或按方案处理。
15. **EC 与 EX 同时存在但无派生说明**：define 未写换算逻辑，审阅者无法复算。
16. **`EXVAMT`/`EXVAMTU` 与 EC 并用**：IG 明确两者同用时不应在 EX 用 `EXVAMT`/`EXVAMTU`。
17. **`EXDOSU` 与 `EXDOSFRM` 混用**：把 `TABLET` 写进 `EXDOSU`、把 `mg` 写进 `EXDOSFRM`，会导致单位/剂型错位，后续单位换算全错。
18. **安慰剂不建 EX 记录**：方案有安慰剂臂就必须建 `EXTRT = PLACEBO`、`EXDOSE = 0` 的记录；漏建会让“安慰剂组暴露”变成空白。

---

## 8. v3.4 与 v3.3 差异（对照）

**v3.4 基线**：EX 在 SDTMIG v3.4（对应 SDTM v2.0）中仍属 Interventions 域，结构为 one record per protocol-specified study treatment, constant-dosing interval, per subject，共 **37 个 EX 标准变量**；Key 为 `STUDYID, USUBJID, EXTRT, EXSTDTC`。EC（按收集方式记录的暴露）是独立数据集 `ec.xpt`，不再并入 EX。

| 变化 | v3.3 | v3.4 | 影响 |
|---|---|---|---|
| 变量集 | 旧教程按 76 个变量列示（混入 39 个 EC 变量） | 37 个 EX 标准变量 | 删除 `ECSEQ`、`ECTRT`、`ECMOOD`、`ECDOSE`、`ECSTDTC` 等全部 EC 变量 |
| 数据集拆分 | EX 表内含 EC 变量 | EX 与 EC 分表 | 原始收集量放 EC，换算后的方案单位放 EX |
| 角色 | `EXDOSFRQ`、`EXDOSRGM` 为 Variable Qualifier | 均为 Record Qualifier | 角色分类修正，变量含义不变 |
| ROUTE 角色 | 元数据曾标为 Variable Qualifier | 按 v3.4 勘误为 Record Qualifier | 以 Record Qualifier 提交 |
| 结构/CT | 同一结构 | EX 结构、Key 不变；CT 版本随 IG 升级 | 需按 3.4 CT 与 define 声明 |

**从 3.3 升级到 3.4 的动作**：把 EC 相关变量从 EX 移出，EC 作为独立数据集提交；EX 只保留 37 个标准变量；define 声明 `SDTMIGVER = 3.4`、`SDTMVER = 2.0`；将 `EXDOSFRQ`、`EXDOSRGM`、`EXROUTE` 的 Role 改为 Record Qualifier；复核 EC→EX 派生说明及 `(UNIT)`/`(FREQ)`/`(ROUTE)`/`(EPOCH)` 的 CT 版本。

---

## 相关笔记

- [[00_SDTM教程总索引]]
- [[03_域的分类与数据集结构]]
- [[04_变量角色与Core属性]]
- [[05_变量命名与派生规则]]
- [[06_日期时间与ISO8601]]
- [[07_受控术语与编码]]
- [[DM_人口学]]
- [[EC_按收集方式记录的暴露]]
- [[CM_合并用药]]
- [[PR_操作与程序]]
- [[AG_操作剂]]
- [[SUPP_补充限定]]
- [[RELREC_记录关系]]
- [[09_DefineXML与Pinnacle21]]
- [[10_版本差异_v3.3与v3.4]]
