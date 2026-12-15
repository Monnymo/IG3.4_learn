---
title: MS 微生物药敏（Microbiology Susceptibility）
tags:
  - SDTM
  - SDTMIG34
  - 发现类
  - MS
category: 发现类域
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
related:
  - "[[00_SDTM教程总索引]]"
  - "[[MB_微生物学样本]]"
  - "[[MI_显微镜发现]]"
  - "[[LB_实验室检查]]"
  - "[[SUPP_补充限定]]"
  - "[[RELREC_记录关系]]"
created: 2026-12-06
---

# MS 微生物药敏（Microbiology Susceptibility）

> 一句话：MS 只回答一个问题——“从样本里鉴定出的那个菌，对某种药是敏感还是耐药、MIC 是多少”。菌的鉴定在 [[MB_微生物学样本]]，MS 不重复记录“是什么菌”，而是记录“这个菌对这个药的药敏结果”。
>
> 读者定位：零基础。读完能看懂 MS 的 spec、能区分定性药敏（S/I/R）与定量药敏（MIC）、能理解 `NHOID` 为什么是 MS 关联 MB 的关键变量、能正确把 MS 与 MB 关联起来。版本基准为 SDTMIG v3.4，v3.3 仅作对照（第 8 节）。

分类：发现类域 ｜ 总索引：[[00_SDTM教程总索引]] ｜ 相关：[[MB_微生物学样本]]、[[MI_显微镜发现]]、[[LB_实验室检查]]、[[SUPP_补充限定]]、[[RELREC_记录关系]]

---

## 1. 用途与适用场景

MS（Microbiology Susceptibility）属于 **Findings（发现类）**，原文限定得非常窄：**只承载药物敏感性试验结果**。包括：

- **表型药敏**：把药直接加到菌培养里，看菌是否被抑制；
- **基因型药敏**：结果只有“敏感/耐药”的检测（如某些核酸扩增试验 NAAT）；
- 适用生物很广：细菌、病毒、真菌、原虫、寄生虫。

**什么时候用 MS**：

- 报告里出现 `SUSCEPTIBLE`、`INTERMEDIATE`、`RESISTANT`（或 S/I/R）；
- 报告里出现 MIC（Minimum Inhibitory Concentration，最低抑菌浓度）；
- 报告里出现“某药在某某浓度下抑制/不抑制该菌”；
- 基因型检测只给“敏感/耐药”，不给具体突变。

**什么时候不用 MS**：

- **菌种鉴定、培养、病毒载量** → [[MB_微生物学样本]]。MS 不回答“是什么菌”，只回答“怕不怕药”。
- **具体基因突变/氨基酸改变** → PF（药物基因组学/遗传学 Findings）域；如果同时有突变和药敏，突变进 PF、药敏进 MS，用 [[RELREC_记录关系]] 关联。
- **宿主免疫反应**（抗体、中和抗体）→ [[IS_免疫原性样本评估]]。
- **常规生化/血常规** → [[LB_实验室检查]]。
- **给药暴露** → [[EX_暴露]]，不是 MS。

> **零基础提示：为什么 MS 不写菌名？**
> 因为“菌的身份”已经在 MB 里记录了。MS 的设计是“每个菌的每个药敏试验一行”，菌的身份用 `NHOID`（Non-host Organism ID）指向 MB 里那个菌。这样同一份培养的“鉴定”和“药敏”不会重复，也不会因为两边拼写不一致而打架。
>
> v3.2 时代没有 `NHOID`，只能靠 `MBGRPID = MSGRPID` 把 MB 和 MS 串起来；v3.3 新增 `NHOID` 后，这个链接不再是必须的。

---

## 2. 数据集结构

| 项目 | 内容 |
|---|---|
| 所属类别 | Findings（发现类） |
| 数据集文件 | `ms.xpt` |
| 数据集 Label | Microbiology Susceptibility — Findings |
| 结构（one record per …） | **One record per microbiology susceptibility test (or other organism-related finding) per organism found in MB**（MB 中每个菌、每项药敏试验一行） |
| Key | `STUDYID, USUBJID, MSTESTCD, VISITNUM, MSTPTREF, MSTPTNUM`（v3.4 `structures.txt`）；业务上常用 `USUBJID + NHOID + MSTESTCD + MSAGENT + MSDTC` 识别 |
| 是否有 `--SEQ` | **有**，`MSSEQ`，Req |
| 典型记录量级 | 一个菌做 10–20 种药敏很常见；多重耐药菌/疫苗研究可更多 |
| 排序 | 通常按 `USUBJID, MSDTC, NHOID, MSAGENT, MSSEQ` |
| 变量前缀 | `MS` |

**一句话判断“什么进、什么不进”**：主题是“某个已鉴定出的菌对某个药的敏感性”，进 MS；主题是“这是什么菌/培养特征”，进 MB。

**结构上的关键点**：

1. MS 的记录数通常**远多于** MB：MB 一个菌一行（鉴定），MS 是这个菌 × N 个药。
2. `NHOID` 是菌的“身份证”，同一菌的所有药敏记录应使用同一个 `NHOID`。
3. 定性药敏和定量药敏的记录形态不同：定性用 `MSCONC`/`MSCONCU` 表示预设浓度，结果是 S/I/R；定量不用 `MSCONC`/`MSCONCU`，结果就是 MIC 数值。
4. `MSDTC` 在 MS 是 **Perm**（不是 Exp），但仍建议填，因为它是与 MB 对齐的关键时间。

---

## 3. 变量逐个说明

按 v3.4 规范表顺序，全部 **61 个变量**逐一列出，`Perm` 变量不省略。v3.4 相对 v3.3 删除了 10 个不再使用的变量（见第 8 节），变量表以 `v34_MS.txt` 为准。

### 3.1 标识类（Identifier）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| STUDYID | Study Identifier | Char | Identifier | Req | 研究编号 | 全研究统一 |
| DOMAIN | Domain Abbreviation | Char | Identifier | Req | 固定值 `MS` | 本域缩写 |
| USUBJID | Unique Subject Identifier | Char | Identifier | Req | 全研究唯一 | 与 DM 一致 |
| NHOID | Non-host Organism ID | Char | Identifier | Perm | 申办方定义的菌名 | 被检测的非宿主生物的标识；只在“菌是 TEST 的对象”时填，不能当作结果的限定词 |
| MSSEQ | Sequence Number | Num | Identifier | Req | 正整数 | 受试者内唯一 |
| MSGRPID | Group ID | Char | Identifier | Perm | 自由文本 | 本域内记录编组；v3.2 为 Exp，v3.3 改为 Perm，且不应用于跨域连接 |
| MSREFID | Reference ID | Char | Identifier | Perm | 培养物/分离株编号 | 被测试的培养物/分离株 ID；可与 BE 的 `BEREFID` 对接 |
| MSSPID | Sponsor-Defined Identifier | Char | Identifier | Perm | 申办方编号 | CRF 行号或系统行标识 |
| MSLNKID | Link ID | Char | Identifier | Perm | 自由文本 | 跨域关联，如把 PF 的突变结果与 MS 药敏结果关联 |

### 3.2 主题、药物与分组类（Topic / Qualifier / Grouping）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| MSTESTCD | Short Name of Assessment | Char | Topic | Req | `(MSTESTCD)` | 药敏检查短名，≤8 字符，如 `MIC`（Minimum Inhibitory Concentration）、`MICROSUS`（Microbial Susceptibility） |
| MSTEST | Name of Assessment | Char | Synonym Qualifier | Req | `(MSTEST)` | 对应全名，≤40 字符 |
| MSAGENT | Agent Name | Char | Variable Qualifier | Exp | 药物名 | 被测试的药物名，如 `Penicillin`、`Meropenem`、研究药物名 |
| MSCONC | Agent Concentration | Num | Variable Qualifier | Perm | 数值 | 预设的药物浓度；**定性药敏**才用，定量 MIC 不用 |
| MSCONCU | Agent Concentration Units | Char | Variable Qualifier | Perm | `(UNIT)` | `MSCONC` 的单位，如 `mg/L` |
| MSTSTDTL | Measurement, Test or Examination Detail | Char | Variable Qualifier | Perm | 自由文本 | 对 `MSTESTCD`/`MSTEST` 的进一步说明 |
| MSCAT | Category | Char | Grouping Qualifier | Perm | `*` | 记录大类 |
| MSSCAT | Subcategory | Char | Grouping Qualifier | Perm | `*` | 对 `MSCAT` 的再细分 |

### 3.3 结果类（Result Qualifier）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| MSORRES | Result or Finding in Original Units | Char | Result Qualifier | Exp | 原始文本/数值 | 原始结果：定性为 `SUSCEPTIBLE`/`INTERMEDIATE`/`RESISTANT`，定量为 MIC 数值（如 `2`） |
| MSORRESU | Original Units | Char | Variable Qualifier | Perm | `(UNIT)` | `MSORRES` 的单位，如 `ug/mL`、`mg/L` |
| MSSTRESC | Result or Finding in Standard Format | Char | Result Qualifier | Exp | 标准化文本 | 标准化结果；可把 `NONE`/`NEG`/`NEGATIVE` 统一等 |
| MSSTRESN | Numeric Result/Finding in Standard Units | Num | Result Qualifier | Perm | 数值 | 数值结果从 `MSSTRESC` 复制；S/I/R 留空 |
| MSSTRESU | Standard Units | Char | Variable Qualifier | Perm | `(UNIT)` | `MSSTRESC`/`MSSTRESN` 的标准单位，如 `mol/L` |
| MSNRIND | Normal/Reference Range Indicator | Char | Variable Qualifier | Perm | `Y`/`N`/`HIGH`/`LOW`/`NORMAL`/`ABNORMAL` | 结果是否超出正常/参考范围 |
| MSRESCAT | Result Category | Char | Variable Qualifier | Perm | `(MSRESCAT)` | 结果分类；**v3.3 起不再用于把 MIC 分成 S/I/R**，该分类直接放 `MSORRES`/`MSSTRESC` |
| MSSTAT | Completion Status | Char | Record Qualifier | Perm | `(ND)`：`NOT DONE` 或空 | 试验未做/未产生结果时填 `NOT DONE` |
| MSREASND | Reason Not Done | Char | Record Qualifier | Perm | 自由文本 | 配合 `MSSTAT=NOT DONE` |
| MSXFN | External File Path | Char | Record Qualifier | Perm | 文件路径 | 外部文件（如原始药敏报告）路径 |
| MSNAM | Laboratory/Vendor Name | Char | Record Qualifier | Perm | 自由文本 | 出结果的实验室/供应商 |
| MSLOINC | LOINC Code | Char | Synonym Qualifier | Perm | LOINC 代码 | 项目的 LOINC 编码 |

### 3.4 样本与方法类（Record / Variable Qualifier）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| MSSPEC | Specimen Material Type | Char | Record Qualifier | Perm | `(SPECTYPE)` | 样本类型，如 `SPUTUM` |
| MSSPCCND | Specimen Condition | Char | Record Qualifier | Perm | `(SPECCOND)` | 样本状态，如 `CLOUDY` |
| MSLOC | Location Used for the Measurement | Char | Record Qualifier | Perm | `(LOC)` | 与测量相关的解剖部位 |
| MSLAT | Laterality | Char | Variable Qualifier | Perm | `(LAT)` | 左右侧 |
| MSDIR | Directionality | Char | Variable Qualifier | Perm | `(DIR)` | 方向 |
| MSMETHOD | Method of Test or Examination | Char | Record Qualifier | Perm | `(METHOD)` | 药敏方法，如 `EPSILOMETER`、`MACRO BROTH DILUTION` |
| MSANMETH | Analysis Method | Char | Record Qualifier | Perm | 自由文本 | 对复杂结果做二次分析的方法 |

### 3.5 标志、评估者与定量限类（Record / Variable Qualifier）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| MSLOBXFL | Last Observation Before Exposure Flag | Char | Record Qualifier | Perm | `(NY)`：`Y` 或空 | 暴露前最后一次非缺失观测 |
| MSBLFL | Baseline Flag | Char | Record Qualifier | Perm | `(NY)`：`Y` 或空 | 基线标志；为向后兼容保留，统计基线以 ADaM 为准 |
| MSFAST | Fasting Status | Char | Record Qualifier | Perm | `(NY)`：`Y`/`N`/`U`/空 | 是否空腹 |
| MSDRVFL | Derived Flag | Char | Record Qualifier | Perm | `(NY)`：`Y` 或空 | 派生记录标志 |
| MSEVAL | Evaluator | Char | Record Qualifier | Perm | `(EVAL)` | 评估者角色，如 `ADJUDICATION COMMITTEE`、`INDEPENDENT ASSESSOR`、`MICROSCOPIST` |
| MSEVALID | Evaluator Identifier | Char | Variable Qualifier | Perm | `(MEDEVAL)` | 区分同角色的多个评估者，如 `RADIOLOGIST1`、`RADIOLOGIST2` |
| MSACPTFL | Accepted Record Flag | Char | Record Qualifier | Perm | `(NY)`：`Y` 或空 | 多个评估者时，标识被独立评估者接受的那条记录 |
| MSLLOQ | Lower Limit of Quantitation | Num | Variable Qualifier | Perm | 数值 | 定量下限；单位同 `MSSTRESU` |
| MSULOQ | Upper Limit of Quantitation | Num | Variable Qualifier | Perm | 数值 | 定量上限；单位同 `MSSTRESU` |
| MSREPNUM | Repetition Number | Num | Record Qualifier | Perm | 正整数 | 同一时间窗内重复检测的序号 |

### 3.6 时间类（Timing）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| VISITNUM | Visit Number | Num | Timing | Exp | 数值 | 访视编号 |
| VISIT | Visit Name | Char | Timing | Perm | 方案访视名 | 访视名称 |
| VISITDY | Planned Study Day of Visit | Num | Timing | Perm | 整数 | 计划研究日 |
| TAETORD | Planned Order of Element within Arm | Num | Timing | Perm | 整数 | 样本采集所处元素在臂内的计划顺序 |
| EPOCH | Epoch | Char | Timing | Perm | `(EPOCH)` | 样本采集所属试验阶段 |
| MSDTC | Date/Time of Collection | Char | Timing | Perm | ISO 8601 | 样本采集日期时间 |
| MSDY | Study Day of Visit/Collection/Exam | Num | Timing | Perm | 整数，无 0 | 相对 `RFSTDTC` 的研究日 |
| MSDUR | Duration | Char | Timing | Perm | ISO 8601 duration | CRF 上收集的持续时间，非派生 |
| MSTPT | Planned Time Point Name | Char | Timing | Perm | 自由文本 | 计划时间点名称 |
| MSTPTNUM | Planned Time Point Number | Num | Timing | Perm | 数值 | 时间点排序用 |
| MSELTM | Planned Elapsed Time from Time Point Ref | Char | Timing | Perm | ISO 8601 duration | 相对参考点的计划经过时间 |
| MSTPTREF | Time Point Reference | Char | Timing | Perm | 自由文本 | 时间点参考，如 `PREVIOUS DOSE` |
| MSRFTDTC | Date/Time of Reference Time Point | Char | Timing | Perm | ISO 8601 | 参考时间点的实际日期时间 |
| MSEVLINT | Evaluation Interval | Char | Timing | Perm | ISO 8601 duration | 评估区间，如 `-P2M` 表示过去 2 个月；无法用 duration 表达时改用 `MSEVINTX` |
| MSEVINTX | Evaluation Interval Text | Char | Timing | Perm | 自由文本 | 无法用 ISO 8601 表示的区间，如 `LIFETIME`、`LAST NIGHT` |

### 3.7 易混变量补充

- **`NHOID` vs `MSAGENT`**：`NHOID` 是“菌是谁”，`MSAGENT` 是“测的什么药”。两者都是“限定”，但前者是生物，后者是药物。
- **`NHOID` 不能当结果**：原文强调它只能填“试验前已知的菌身份”，不能拿药敏结果反推菌名再填进去。
- **`MSCONC`/`MSCONCU` 只在定性药敏用**：表示“在哪个预设浓度下判断 S/I/R”；定量 MIC 时这两个变量为空，浓度值本身就是结果。
- **`MSORRES`/`MSSTRESC`/`MSSTRESN`**：S/I/R 只到 `MSSTRESC`；MIC 数值可到 `MSSTRESN`。低于/高于定量限的结果（如 `<=0.25`、`>32`）保留字符形式，数值留空，并可用 `MSLLOQ`/`MSULOQ` 说明。
- **`MSRESCAT` 的版本坑**：v3.2 用它把 MIC 分类成 S/I/R；v3.3 起明确**不再这样用**，分类结果直接放 `MSORRES`/`MSSTRESC`。如果项目仍填 `MSRESCAT=SUSCEPTIBLE`，要确认是否沿用旧习惯。
- **`MSGRPID` 的版本坑**：v3.2 是 Exp，且用于 MB-MS 关联；v3.3 起改为 Perm，且明确不要用 `--GRPID` 跨域连接。用 `NHOID` 即可。
- **`MSDTC` 是 Perm**：虽然药敏记录通常都有采集日期，但规范表给的是 Perm，不是 Exp；不要因为“常见”就写成 Exp。
- **`MSMETHOD` vs `MSANMETH`**：`MSMETHOD` 是药敏试验方法（如 `EPSILOMETER`、`MACRO BROTH DILUTION`），`MSANMETH` 是对结果做二次分析的方法；前者回答“怎么测的”，后者回答“怎么算的”，不要互换。
- **`MSEVLINT` vs `MSEVINTX`**：前者是 ISO 8601 duration（如 `-P2M`），后者是文字区间（如 `LIFETIME`）；能转成 duration 的优先用 `MSEVLINT`，两者不要写相互矛盾的内容。
- **v3.4 已删除的旧变量**：`MSMODIFY`、`MSENDTC`、`MSENDY`、`MSENRF`、`MSENRTPT`、`MSENTPT`、`MSSTRF`、`MSSTRTPT`、`MSSTTPT`、`MSSPCUFL` 在 v3.4 变量表中不存在，不要再建列；药名改写信息如确需保留，放 SUPPMS。
- **一般不用于 MS 的限定词**：原文列出 `--MODIFY`、`--BODSYS`、`--TOX`、`--TOXGR`、`--SEV` 一般不用；v3.4 变量表也不含 `MSMODIFY`，不要自行加回。

---

## 4. 关键派生规则

1. **记录何时创建**：MB 中每鉴定出一个菌，针对每个被测药物、每项药敏试验建一条 MS 记录。一个菌测 12 个药就是 12 条（或更多，若有重复/不同方法）。
2. **`NHOID` 的填法**：用实验室报告的菌身份构造一个直观、稳定的名称（如 `KLEBSIELLA PNEUMONIAE`、`A/California/7/2009 (H1N1)`）。同一菌在 MB 和 MS 中必须用同一个 `NHOID`；`NHOID` 只表示“试验前已知的身份”，不能拿结果回填。
3. **定性药敏**：`MSAGENT` 填药名，`MSCONC`/`MSCONCU` 填预设浓度与单位，`MSORRES`/`MSSTRESC` 填 `SUSCEPTIBLE`/`INTERMEDIATE`/`RESISTANT`，`MSSTRESN` 留空。
4. **定量药敏（MIC）**：`MSAGENT` 填药名，`MSCONC`/`MSCONCU` **留空**，`MSORRES` 填 MIC 数值，`MSORRESU`/`MSSTRESU` 填单位；能解析为数值时 `MSSTRESN` 同步填。
5. **`MSRESCAT` 不再承担 S/I/R 分类**：v3.3 起明确把分类结果放 `MSORRES`/`MSSTRESC`；`MSRESCAT` 只用于其他结果分类（如按项目定义）。
6. **`MSSTAT`/`MSREASND`**：药敏未做（如菌未存活、样本不足）时建记录并填 `NOT DONE` + 原因；结果变量全空。
7. **单位换算**：`MSORRESU` → `MSSTRESU` 的换算要可追溯；`MSLLOQ`/`MSULOQ` 的单位跟 `MSSTRESU` 走，不能各写一套。
8. **与 MB 关联**：优先用 `USUBJID + NHOID + 样本 ID + 采集时间`。样本 ID 用 `MSREFID`（对应 `MBREFID`），采集时间用 `MSDTC`（对应 `MBDTC`）。`MBGRPID=MSGRPID` 的旧关联方式自 v3.3 起不再要求。
9. **与 PF 关联**：基因型检测同时给突变和 S/R 时，突变进 PF、药敏进 MS，用 [[RELREC_记录关系]] 关联；只给 S/R 的 NAAT 可完全放 MS，不必建 PF。
10. **`MSMETHOD` / `MSANMETH`**：`MSMETHOD` 填药敏试验方法（如 `EPSILOMETER`、`MACRO BROTH DILUTION`、`DISK DIFFUSION`）；`MSANMETH` 只在结果经过二次分析（换算、归类、模型处理）时填，不要用它替代 `MSMETHOD`。
11. **标志**：`MSLOBXFL` 按 `USUBJID + NHOID + MSTESTCD + MSAGENT` 分组，取 `MSDTC < RFXSTDTC` 的最后非缺失值置 `Y`；`MSBLFL` 按 SAP 基线定义置 `Y`，同组一般只有一条。
12. **时间**：`MSDTC` 是样本采集时间，不是出报告时间；`MSDUR` 只在 CRF 收集了持续时间时填；`MSDY = MSDTC - RFSTDTC`，无 0。v3.4 变量表没有 `MSENDTC`/`MSENDY`，不要再用“观察结束”整套变量。
13. **重复检测**：同一时间窗内对同一菌同一药重复做，用 `MSREPNUM` 区分；不要把重复结果硬塞成多条无法区分的记录。
14. **`MSACPTFL`**：多评估者时，只给被接受的那条置 `Y`，其余为空；不要多条都 `Y`。

**关于 S/I/R 的判读标准**：S/I/R 不是 SDTM 规定的固定阈值，而是实验室按 CLSI、EUCAST 或项目方案判读的结果；SDTM 只负责把判读结果原样放进 `MSORRES`/`MSSTRESC`。因此 define 中应说明判读标准及版本，审阅者才能理解为什么同一个 MIC 在不同研究里可能被判为 S 或 R。

---

## 5. 与其他域的关系

- **与 [[MB_微生物学样本]]**：最核心的一对。MB 记录“菌是什么”，MS 记录“这个菌对药敏不耐药”。关联键是 `USUBJID + NHOID`，再加上样本 ID（`MSREFID`/`MBREFID`）与采集时间（`MSDTC`/`MBDTC`）以保证精确对应。
- **与 [[MI_显微镜发现]]**：MI 是组织病理，MS 是药敏，二者通常不直接关联；同一感染病例可能同时有组织病理和药敏，但回答不同问题。
- **与 PF（药物基因组学/遗传学 Findings）**：耐药突变放 PF，药敏表型放 MS；两者都有时用 [[RELREC_记录关系]] 关联。只给 S/R 的基因型检测可只放 MS。
- **与 [[LB_实验室检查]]**：常规化验放 LB；药敏不是常规生化，放 MS。
- **与 [[IS_免疫原性样本评估]]**：宿主抗体/中和抗体放 IS；MS 只描述药物对微生物的抑制。
- **与 [[EX_暴露]]**：MS 本身不记录给药；若研究药物就是 `MSAGENT`（如抗感染药的体外药敏），药名与 EX 的暴露药物可能相同，但语义不同（体外 vs 体内），不要混。
- **与 BE（Biospecimen Events）**：培养起止日期在 BE，`MSREFID = BEREFID` 可把药敏记录与培养事件对齐。
- **与 [[SUPP_补充限定]]**：MS 没有标准变量承载的药敏判读标准（如 CLSI/EUCAST 版本）、实验室内部编码等，放 SUPP--。
- **与 [[RELREC_记录关系]]**：MS 与 PF、MB 需要精确配对且 `--REFID` 不够时使用；能靠 `NHOID` + `--REFID` 唯一对应时可不建。
- **与 [[DM_人口学]]**：`USUBJID`、`STUDYID` 一致；`MSDY`、`VISITDY`、`EPOCH` 以 `RFSTDTC` 为基准。

---

## 6. 完整示例记录

下面演示一名受试者（`ABC-001-001`）痰培养检出 *Klebsiella pneumoniae* 后，对 4 种药做药敏的结果：2 条定性、2 条定量 MIC。

| STUDYID | DOMAIN | USUBJID | NHOID | MSSEQ | MSREFID | MSTESTCD | MSTEST | MSAGENT | MSCONC | MSCONCU | MSORRES | MSORRESU | MSSTRESC | MSSTRESN | MSSTRESU | MSSPEC | MSMETHOD | VISITNUM | MSDTC | MSDY |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| ABC-001 | MS | ABC-001-001 | KLEBSIELLA PNEUMONIAE | 1 | S-0001 | MICROSUS | Microbial Susceptibility | Ampicillin | 8 | ug/mL | RESISTANT | | RESISTANT | | | SPUTUM | MACRO BROTH DILUTION | 1 | 2024-03-05 | 5 |
| ABC-001 | MS | ABC-001-001 | KLEBSIELLA PNEUMONIAE | 2 | S-0001 | MICROSUS | Microbial Susceptibility | Meropenem | 1 | ug/mL | SUSCEPTIBLE | | SUSCEPTIBLE | | | SPUTUM | MACRO BROTH DILUTION | 1 | 2024-03-05 | 5 |
| ABC-001 | MS | ABC-001-001 | KLEBSIELLA PNEUMONIAE | 3 | S-0001 | MIC | Minimum Inhibitory Concentration | Gentamicin | | | 2 | ug/mL | 2 | 2 | ug/mL | SPUTUM | EPSILOMETER | 1 | 2024-03-05 | 5 |
| ABC-001 | MS | ABC-001-001 | KLEBSIELLA PNEUMONIAE | 4 | S-0001 | MIC | Minimum Inhibitory Concentration | Ciprofloxacin | | | 0.5 | ug/mL | 0.5 | 0.5 | ug/mL | SPUTUM | EPSILOMETER | 1 | 2024-03-05 | 5 |

**这个例子在演示什么**：

- 行 1–2：定性药敏，`MSCONC`/`MSCONCU` 表示预设浓度（8、1 ug/mL），结果为 `RESISTANT`/`SUSCEPTIBLE`，`MSSTRESN` 为空。
- 行 3–4：定量 MIC，`MSCONC`/`MSCONCU` 为空，MIC 值就是结果，`MSSTRESN` 同步有值。
- 所有行 `NHOID` 相同，表示同一个菌；`MSREFID=S-0001` 与 MB 的 `MBREFID` 对应。
- `MSDTC=2024-03-05`、`RFSTDTC=2024-03-01`，故 `MSDY=5`。
- `MSRESCAT` 全部为空：v3.3 起不再用它表示 S/I/R。

---

## 7. 常见错误与 Pinnacle 21 常报问题

1. **把菌名当结果写进 `MSORRES`**：`MSORRES` 应该是 S/I/R 或 MIC，不是 `KLEBSIELLA PNEUMONIAE`；菌名进 `NHOID` 或 MB。
2. **`NHOID` 为空或每个药写不同拼写**：同一菌的 4 条药敏用了 4 种菌名，导致无法归组。P21 常见提示大意是“同一受试者内变量值不一致”。
3. **`NHOID` 拿结果回填**：把“药敏后才知道的菌名/耐药型”写进 `NHOID`，违反“只填试验前已知身份”的规则。
4. **定量 MIC 还填 `MSCONC`/`MSCONCU`**：混淆了“预设浓度”和“MIC 结果”。
5. **定性药敏没填 `MSCONC`/`MSCONCU`**：无法解释 S/I/R 是在哪个浓度下判定的。
6. **S/I/R 塞进 `MSSTRESN`**：非数值进入 Num 变量。
7. **MIC 是 `<=0.25` 却把 `MSSTRESN` 填 0.25 或 0**：低于定量限应保留字符结果、数值留空，并用 `MSLLOQ` 说明。
8. **`MSRESCAT` 仍用于 S/I/R**：v3.3 起不再这样用；应把分类放 `MSORRES`/`MSSTRESC`。
9. **`MSGRPID` 用于跨域连接 MB**：v3.3 起已改为 Perm 且不应用于跨域；应使用 `NHOID`/`--REFID`/`--LNKID`。
10. **`MSDTC` 写成 Exp**：规范表是 Perm；define 中 Core 写错会被 P21/审阅者指出。
11. **`MSSTAT=NOT DONE` 但 `MSORRES` 有值**：完成状态与结果矛盾。
12. **`MSSTRESN` 有值但 `MSSTRESU` 为空**：数值缺单位。
13. **`MSLLOQ`/`MSULOQ` 单位与 `MSSTRESU` 不一致**：如 LLOQ 用 mg/L、结果用 ug/mL。
14. **仍按 71 变量旧表提交**：保留了 v3.4 已删除的 `MSMODIFY`、`MSENDTC`、`MSENDY`、`MSENRF`、`MSENRTPT`、`MSENTPT`、`MSSTRF`、`MSSTRTPT`、`MSSTTPT`、`MSSPCUFL`；变量表必须按 61 个重建，define 与数据列都要清理。
15. **漏建 `MSEVLINT`/`MSEVINTX`**：需要表达评估区间时，用 `MSEVLINT`（ISO 8601 duration）或 `MSEVINTX`（文字），不要塞进 `MSTEST` 或注释。
16. **`MSANMETH` 与 `MSMETHOD` 混用**：把药敏试验方法写进 `MSANMETH`（或反之），define 中语义会错位。
17. **`MSACPTFL` 多条 `Y`**：同一组被接受记录只能有一条。
18. **日期非 ISO 8601 或 `MSDY` 出现 0**：`MSDTC=RFSTDTC` 时 `MSDY` 应为 1。
19. **`MSSEQ` 重复**：Req 变量，受试者内必须唯一。

---

## 8. v3.4 与 v3.3 差异（对照）

**v3.4 基线**：本域在 SDTMIG v3.4（对应 SDTM v2.0）中为 Findings 域，结构为 “One record per microbiology susceptibility test (or other organism-related finding) per organism found in MB”，共 **61 个变量**；仍以 `NHOID` 标识菌、`MSAGENT` 标识药，`MSDTC`/`MSGRPID` 仍为 Perm。

| 变化 | v3.3 | v3.4 | 影响 |
|---|---|---|---|
| 变量数 | 71 | 61 | 删除 10 个变量，变量表需重建 |
| 删除变量 | `MSMODIFY` | — | 药名改写信息改放 SUPPMS（如确需） |
| 删除变量 | `MSENDTC`、`MSENDY` | — | 观察结束日期/研究日不再提交 |
| 删除变量 | `MSSTRF`、`MSENRF` | — | 相对参考期的起止位置不再提交 |
| 删除变量 | `MSSTRTPT`、`MSSTTPT`、`MSENRTPT`、`MSENTPT` | — | 相对参考时间点的整套变量移除 |
| 删除变量 | `MSSPCUFL` | — | 样本可用性不再用标准变量表达 |
| 新增变量 | — | 无 | — |
| Core/Role | — | 无变化 | `MSDTC` 仍 Perm、`MSGRPID` 仍 Perm、`MSRESCAT` 仍 Perm |
| CT | 旧版 | 更新 | `(MSTESTCD)`、`(MSTEST)`、`(MSRESCAT)`、`(METHOD)` 需按 v3.4 CT 复核 |

**从 v3.3 升级到 v3.4 的动作**：删除上述 10 列并清理 define/SUPPMS 中的引用；变量表按 61 个重建；复核 `MSTESTCD`/`MSTEST`、`MSRESCAT`、`MSMETHOD` 的 CT 版本；`NHOID` + `MSREFID` 关联 MB 的口径不变，`MSEVLINT`/`MSEVINTX` 按需补建。

---

## 相关笔记

- [[00_SDTM教程总索引]]
- [[03_域的分类与数据集结构]]
- [[04_变量角色与Core属性]]
- [[05_变量命名与派生规则]]
- [[06_日期时间与ISO8601]]
- [[07_受控术语与编码]]
- [[MB_微生物学样本]]
- [[MI_显微镜发现]]
- [[LB_实验室检查]]
- [[IS_免疫原性样本评估]]
- [[DM_人口学]]
- [[SUPP_补充限定]]
- [[RELREC_记录关系]]
- [[09_DefineXML与Pinnacle21]]
- [[10_版本差异_v3.3与v3.4]]
