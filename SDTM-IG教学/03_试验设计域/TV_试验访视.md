---
title: TV 试验访视（Trial Visits）
tags:
  - SDTM
  - SDTMIG34
  - 试验设计域
  - TV
  - Spec参考
category: 试验设计域
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
related:
  - "[[00_SDTM教程总索引]]"
  - "[[TA_试验臂]]"
  - "[[TE_试验元素]]"
  - "[[SV_受试者访视]]"
  - "[[SE_受试者元素]]"
  - "[[DS_处置]]"
  - "[[TD_试验疾病评估]]"
  - "[[TM_试验疾病里程碑]]"
  - "[[TS_试验汇总]]"
created: 2026-12-06
updated: 2026-12-20
---

# TV 试验访视（Trial Visits）

> [!summary] 定位：写 TV Spec 的单点参考手册（无需再翻 IG 3.4）
> - TV 是试验设计模型中的**“访视时刻表”**：按 **“每条计划臂 × 每个计划访视”** 展开，不含任何受试者数据与实际日期，只定义访视编号、名称、计划研究日和起止规则。
> - 本文档完整收录 **SDTMIG v3.4 Section 7.3.1 & 7.3.1.1（PDF 第 407–410 页）** 及 **Appendix E（PDF p.453, 458）** 的全部元数据、**9 个标准变量逐字规范**（含 v3.4 **`TV.VISIT` 升级为 `Req`**）、**6 条 Assumptions**、**7.3.1.1 全部 4 大议题（TV Issues）**、**官方 Example 1 两套表格 + 扩展示例**、与 `SV`/`DS`/`TA`/`TE`/`TM` 的联动勾稽及 P21/cSDRG 话术。
> - Excel 可直接复制粘贴的 Spec 模板：[TV_Variables_IG34.csv](../11_Spec模板库/TV_Variables_IG34.csv)（UTF-8 with BOM，9 个标准变量）。

分类：试验设计域 ｜ 总索引：[[00_SDTM教程总索引]] ｜ 实际对照域：[[SV_受试者访视]] ｜ 相关：[[TA_试验臂]]、[[TE_试验元素]]、[[SE_受试者元素]]、[[DS_处置]]、[[TD_试验疾病评估]]、[[TM_试验疾病里程碑]]

---

## 1. TV 定位、核心概念与边界（放什么 / 不放什么）

> [!note] 零基础提示：TV 是“列车时刻表”，SV 是“乘客乘车记录”
> TV 属于 **Trial Design（试验设计）** 类，描述的是**方案打算在什么时候与受试者发生临床接触（clinical encounter）**，不是某个受试者的实际就诊。因此 TV 没有 `USUBJID`、没有 `TVSEQ`、也没有任何 `--DTC`。

| ✅ 放 TV | ❌ 不放 TV（应放哪里） |
|---|---|
| 方案 / SoA（Schedule of Assessments）定义的全部计划访视（即使全研究无人执行） | 受试者实际到院日期、漏访标志与原因 → [[SV_受试者访视]] |
| 由疾病里程碑触发、伴随额外到院的**条件访视（contingent visit）**（可选入 TV） | 计划外访视（unscheduled visit）→ 仅在 [[SV_受试者访视]] 中使用 TV 不存在的 `VISITNUM` |
| 计划在院外进行的日记/电话随访收集时点（若方案视作访视） | 试验元素与阶段（Screen、Run-in、Treatment、Follow-up）→ [[TE_试验元素]]、[[TA_试验臂]] |
| 访视相对于元素/Epoch 的开始规则（`TVSTRL`）与结束规则（`TVENRL`） | 与访视解耦的肿瘤/疾病评估固定节律（如每 8 周影像评估）→ [[TD_试验疾病评估]] |
| 各臂访视时点不同时，按臂拆分的完整计划访视表 | 疾病里程碑定义与触发规则 → [[TM_试验疾病里程碑]]（实际发生 → [[SM_受试者疾病里程碑]]） |

---

## 2. 数据集级元数据与物理结构（Datasets Spec 直接抄）

| 元数据属性 | 标准取值 | 备注 |
|---|---|---|
| Dataset Name | `TV` | 域缩写大写 |
| Filename | `tv.xpt` | SAS Transport V5 文件名小写 |
| Dataset Label | `Trial Visits` | ≤40 字符 |
| Class | `TRIAL DESIGN` | 试验设计类（IG 表中写 `Trial Design`） |
| Structure | `One record per planned Visit per Arm` | 所有臂访视相同则退化为每计划访视一行（`ARMCD` 全空） |
| Purpose | `Tabulation` | 制表数据集 |
| Repeating | `Yes` | 同一研究多行 |
| IsReferenceData | `Yes` | 试验级参考数据（不含 `USUBJID`） |
| Primary Keys | `STUDYID, ARMCD, VISITNUM`（IG §3.2.1 p.20 官方示例 Keys：`STUDYID, ARM, VISIT`） | 实操推荐唯一主键；`ARMCD` 全空时为 `STUDYID, VISITNUM` |
| 是否有 `--SEQ` | **无** | 不设 `TVSEQ`；顺序由 `VISITNUM` 表达 |
| 允许追加变量 | 无 | 访视窗上下限等保留在方案/ADaM 或元数据文档；`TV` 不在 IG §8.4 `SUPP--` 父域范围内，不得虚构 `USUBJID` 强建 `SUPPTV` |
| 标准变量总数 | **9 个** | **Req 5 / Exp 1 / Perm 3**；**Char 7 / Num 2**（仅 `VISITNUM`、`VISITDY` 为 Num） |
| 域级版本号 | **已移除** | IG 3.4 Appendix E §2.5（p.453）移除了 v3.3 引入的域级版本号 |

---

## 3. 9 个标准变量逐字规范表（Variables Spec 直接抄）

> Excel 直接复制粘贴：[TV_Variables_IG34.csv](../11_Spec模板库/TV_Variables_IG34.csv)（UTF-8 with BOM，Windows Excel 双击不乱码）。

顺序严格按 **SDTMIG v3.4 Section 7.3.1（PDF pp. 407–408）**：

| # | Variable Name | 官方 Variable Label | Type | CT / Codelist / Format¹ | Role | Core | Spec 常用 Origin | 官方 CDISC Notes 完整细则与中文说明 |
|---:|---|---|---|---|---|---|---|---|
| 1 | `STUDYID` | Study Identifier | Char | — | Identifier | **Req** | Protocol | `Unique identifier for a study.` 全库所有域取值必须完全一致。 |
| 2 | `DOMAIN` | Domain Abbreviation | Char | `TV` | Identifier | **Req** | Assigned | `Two-character abbreviation for the domain.` 每行固定填 `"TV"`（勿写 `TVISIT`）。 |
| 3 | `VISITNUM` | Visit Number | **Num** | — | **Topic** | **Req** | Protocol / Assigned | `Clinical encounter number. Numeric version of VISIT, used for sorting.` TV 的 Topic；数值型用于排序。**TV 中的取值集合即为计划访视的有效集合**。 |
| 4 | `VISIT` | Visit Name | Char | — | **Synonym Qualifier** | **Req** | Protocol | **`IG 3.4 变更为 Req`**：`Description of clinical encounter. This is often defined in the protocol. Used in addition to VISITNUM and/or VISITDY as a text description of the clinical encounter.` 同 `VISITNUM` 在受试者域中须逐字一致。 |
| 5 | `VISITDY` | Planned Study Day of Visit | **Num** | — | **Timing** | Perm | Protocol / Derived | `Planned study day of VISIT. Due to its sequential nature, used for sorting.` 相对 `RFSTDTC` 计算（Day 1 起，**无 Day 0**）；非固定日可留空。 |
| 6 | `ARMCD` | Planned Arm Code | Char | `*` | Record Qualifier | Exp | Protocol / Assigned | 1. **最长 20 字符**，无特殊字符限制（兼容 7 周期交叉试验拼码如 `A-B-C-D-E-F-G`）；2. **若各臂访视时点相同，`ARMCD` 应全部留空**；若不同则所有行必填（源自 `TA.ARMCD`）。 |
| 7 | `ARM` | Description of Planned Arm | Char | `*` | **Synonym Qualifier** | Perm | Protocol / Assigned | 1. `Name given to an arm or treatment group.` 2. 若访视时点与臂无关，则 `ARM` 应留空；非空时须与 `TA.ARM` 及 `ARMCD` 一一对应。 |
| 8 | `TVSTRL` | Visit Start Rule | Char | — | **Rule** | **Req** | Protocol | `Rule describing when the visit starts, in relation to the sequence of elements.` 尽量贴近方案原文措辞。 |
| 9 | `TVENRL` | Visit End Rule | Char | — | **Rule** | Perm | Protocol | `Rule describing when the visit ends, in relation to the sequence of elements.` **留空有明确语义：访视在开始当天结束**。 |

> **IG 原文表注说明**：¹ `*` 表示该变量可能受受控术语约束（此处 `ARMCD`/`ARM` 取值受 [[TA_试验臂]] 约束）。

### 3.1 易混变量辨析

| 容易混的点 | 正确理解 |
|---|---|
| `VISITNUM` vs `VISIT` vs `VISITDY` | `VISITNUM` 为数值编号（排序/主键）；`VISIT` 为文字名称（v3.4 为 **Req**）；`VISITDY` 为相对 `RFSTDTC` 的计划研究日（Perm）。 |
| `VISITDY` vs `--DY` | `VISITDY` 是**计划**研究日；`SVSTDY`/`--DY` 是**实际**研究日，不可互相替代。 |
| `TVSTRL` vs `TVENRL` | 前者为开始规则（**Req**）；后者为结束规则（Perm），留空 = 开始当天结束。 |
| `TV.VISITNUM` vs `SV.VISITNUM` | TV 不存在的 `VISITNUM` 出现在受试者域中即被视为**非计划访视**。 |
| `TV` 是否有 `TVSEQ` / `TVDTC` / `EPOCH` | **均无**。TV 标准变量严格只有 9 个。 |

---

## 4. 受控术语（CT）与取值约束

| 变量 | CT / 格式约束 | 官方代码表 / 权威来源 | 硬约束与避坑 |
|---|---|---|---|
| `DOMAIN` | 固定值 `TV` | `DOMAIN`（`C66734`，Extensible = Yes） | 固定大写 `TV`，勿写 `tv` 或 `TVISIT`。 |
| `ARMCD` | `*`（≤20 字符） | [[TA_试验臂]] 的 `TA.ARMCD` | 允许连字符等特殊字符；与臂无关时**全表为空**，与臂有关时**全表必填**。 |
| `ARM` | `*` | [[TA_试验臂]] 的 `TA.ARM` | 与 `ARMCD` 同空或同非空，且大小写、空格逐字一致。 |
| `VISITNUM` | 数值型 | 申办方/方案定义 | 同一 `ARMCD` 内唯一；条件访视可不按时间顺序编号。 |
| `VISIT` | 自由文本（无标准 CT） | 方案原文 | 大小写与拼写全研究统一（如勿混用 `Screening` / `Screen` / `SCREENING`）；**SV 中同 `VISITNUM` 必须逐字一致**。 |
| `VISITDY` | 整数 | 相对 [[DM_人口学]] `RFSTDTC` | `RFSTDTC` 当天为 `1`，前一天为 `-1`，**严禁出现 `0`**。 |
| `TVSTRL` / `TVENRL` | 自由文本规则 | 方案原文 / [[TA_试验臂]] / [[TE_试验元素]] | 必须写清参照点（Element/Epoch/TAETORD/上一访视），不可只写 `Week 4`。 |

---

## 5. IG 3.4 官方 6 条 Assumptions 逐条全量精讲（PDF p.408）

| 编号 | 主题 | 官方规则核心内容与 Spec 落地要求 |
|---|---|---|
| **1** | `ARMCD` 三种情形 | ① 所有臂访视安排**完全相同**（多数盲态平行研究）⇒ **`ARMCD` 与 `ARM` 全表留空**（退化为每计划访视一行）；<br>② 各臂访视**都不同** ⇒ 所有行填 `ARMCD`/`ARM`；<br>③ **部分相同、部分不同** ⇒ **所有行都必须填 `ARMCD`/`ARM`**（即使需为相同访视创建近重复记录），严禁半空半满。 |
| **2** | 访视可跨 Element / Epoch | 一次访视可以在一个元素开始、在另一个元素结束（例如基线/随机化访视中完成首剂给药，则从 Screen Epoch 跨入 Treatment Epoch）。 |
| **3** | `TVSTRL` 与 `VISITDY` 的关系 | `TVSTRL` 应反映方案措辞。若所有访视都相对 Day 1（`RFSTDTC`）安排，可同时填 `VISITDY`——**`VISITDY` 本质上是 `TVSTRL` 的特例表示**，二者严禁矛盾。 |
| **4** | 相对 `RFSTDTC` vs 相对上一访视 | 务必区分两种完全不同的调度语义：<br>• **Case 1（固定锚点）**：V3 在 `RFSTDTC` 后 2 周，V4 在 `RFSTDTC` 后 4 周 → V3 延误**不影响** V4；<br>• **Case 2（链式依赖）**：V3 在 `RFSTDTC` 后 2 周，V4 在 **V3 后 2 周** → V3 延误会**顺延** V4。 |
| **5** | `TVENRL` 留空的精确语义 | 许多方案默认访视当日结束，此时 `TVENRL` 留空表示“**在开始当天结束**”。但必须核实是否真的当天结束——**筛选访视（Screening）最常跨多日收集数据**，若如此必须填写结束规则。 |
| **6** | TV 与受试者域对齐铁律 | **TV 中的 `VISITNUM` 是计划访视的有效值集合**。受试者域（尤其 [[SV_受试者访视]]）中出现、但 TV 不存在的 `VISITNUM`，一律视为**非计划访视**。若受试者域同时含 `VISITNUM` 和 `VISIT`，且 `VISITNUM` 存在于 TV，则 **`VISIT` 必须与 TV 逐字一致**。 |

> [!warning] IG 3.4 原文 3 处著名笔误/勘误（写 Spec 时别被原文带偏！）
> 1. **TV Example 1 两张 `tv.xpt`（p.409）**：示范表未展示 `VISIT` 列（历史沿用旧例），但 **v3.4 规范表与 Appendix E（p.458）已强制要求 `VISIT` 为 `Req`**——实际提交**必须**包含且填满 `VISIT` 列！
> 2. **Section 7.3.1.1 *Contingent Visits*（p.410）**：原文交叉引用误写 `Section 6.2.8, Subject Visits`；在 SDTMIG v3.4 中，SV 实际位于 **Section 5.5**。
> 3. **Section 7.3.1.1 *Trial Visit Rules* / *Visit Schedules Expressed with Ranges*（p.410）**：前者末尾 `"The trial start rule"` 实际指 `TVSTRL`（Visit Start Rule）；后者示例句误将 `visit 2` 分析写成 `"visit 1 analysis"`（属排版笔误，意在强调计划范围与统计分析窗目的不同）。

---

## 6. 核心难点深度剖析：§7.3.1.1 Trial Visits Issues 四大议题（PDF pp. 409–410）

### 6.1 议题一：Identifying Trial Visits（逻辑访视 ≠ 物理就诊）

| 场景 | 说明 | 建模处理 |
|---|---|---|
| **多日/多次物理就诊 → 1 个 Trial Visit** | 如 Screening 数据分 3 次到院抽血、做影像、复核入排 | 合并为 TV 中 1 行（如 `VISITNUM=1`, `VISIT=Screening`），用 `TVENRL` 注明跨日结束规则 |
| **1 次住院 → 多个 Trial Visits** | 如住院受试者住院期间按 Day 1/Day 2/Day 3 分批采集数据 | 按方案划分为多个逻辑访视，在 `TVSTRL`/`TVENRL` 中定义起止衔接 |
| **院外收集（日记/电话随访）** | 非实体门诊，但方案约定固定收集时点 | 若需要追踪依从性，可作为计划“访视”纳入 TV |

### 6.2 议题二：Trial Visit Rules（规则写法与 `TE` 区别）

- **与 `TESTRL` 的区别**：Element 必须无缝拼接（`TESTRL` 定义元素切换的精确时刻）；Visit 之间通常有**空隙时间**，无需首尾相接（住院按天切分访视除外）。
- **参照点灵活性**：`TVSTRL` 通常相对 Element 或 Epoch 的开始/结束（如 `"1-2 hours before end of First Wash-out"`、`"8 weeks after end of 2nd Treatment Epoch"`）；当同一臂重复使用同一元素时，必须加上 **`TAETORD` 或序数描述**（如 `"after the end of the 2nd Treatment Element"`）。
- **难以量化时的表达**：若方案说“基线访视完成随机化和发药，受试者当晚睡前首次服药”，无法量化具体提前多少小时，可用自然语言写为：`"On the same day as, but before, the start of the Treatment Epoch"`。

### 6.3 议题三：Visit Schedules Expressed with Ranges（计划范围 ≠ 分析窗）

```text
  计划访视范围 (TV / Protocol SoA)    :  第 12–16 天（告诉中心何时约受试者来）
  统计分析时间窗 (ADaM / SAP Analysis Window):  第 10–18 天（决定哪些数据点纳入该访视分析）
```

> [!important] 切勿混淆两种“窗口”
> TV 描述的是**方案计划时间（或计划范围）**，不是 ADaM 的分析时间窗（Analysis Window）。不要把 SAP 里的分析窗塞进 TV。

### 6.4 议题四：Contingent Visits（条件访视）与 `TM`/`SV` 决策

当某项计划数据收集由**触发事件或疾病里程碑**（见 [[TM_试验疾病里程碑]]）引发、且需要额外到院时，有两种处理方式：

| 方案 | 是否建 TV 行 | `VISITNUM` 要求 | 在 [[SV_受试者访视]] 中的表现 |
|---|---|---|---|
| **方案 A（纳入 TV）** | 是，建条件访视行，`TVSTRL` 写清触发条件（如 `Upon confirmation of disease progression`） | **必填**，但因发生时间不确定，**不必按时间顺序编号**（如用 `90`、`99` 或小数） | 视为**计划访视**（`SVPRESP='Y'`、`SVOCCUR='Y'`） |
| **方案 B（不纳入 TV）** | 否 | 无 | 视为**非计划访视**（`SVPRESP`、`SVOCCUR` 留空，用 TV 不存在的编号如 `99.01`） |

---

## 7. IG 3.4 官方 Examples 与多臂扩展示例全量精编

### 7.1 Example 1（官方）：平行设计跨 Epoch 访视（PDF p.409）

特点：`VISIT 2` 跨过 Screen → Run-in 边界（确认入排发生在该访视中）；`VISIT 3` 跨过 Run-in → Treatment 边界（首次给药发生在该访视中）。

**表 1A：方案给出精确时间点（理想化）**（注：按 v3.4 规范补注必填列 `VISIT` 提醒）

| STUDYID | DOMAIN | VISITNUM | *(VISIT — v3.4 必补)* | TVSTRL | TVENRL |
|---|---|---:|---|---|---|
| EX1 | TV | 1 | *(Screening)* | Start of Screen Epoch | 1 hour after start of Visit |
| EX1 | TV | 2 | *(Baseline / Run-in)* | 30 minutes before end of Screen Epoch | 30 minutes after start of Run-in Epoch |
| EX1 | TV | 3 | *(Randomization / Day 1)* | 30 minutes before end of Run-in Epoch | 1 hour after start of Treatment Epoch |
| EX1 | TV | 4 | *(Week 1)* | 1 week after start of Treatment Epoch | 1 hour after start of Visit |
| EX1 | TV | 5 | *(Week 2 / End of Study)* | 2 weeks after start of Treatment Epoch | 1 hour after start of Visit |

**表 1B：方案仅宽松描述时间点（最常见）**

| STUDYID | DOMAIN | VISITNUM | *(VISIT — v3.4 必补)* | TVSTRL | TVENRL |
|---|---|---:|---|---|---|
| EX1 | TV | 1 | *(Screening)* | Start of Screen Epoch | *(空 = 当日结束)* |
| EX1 | TV | 2 | *(Baseline / Run-in)* | On the same day as, but before, the end of the Screen Epoch | On the same day as, but after, the start of the Run-in Epoch |
| EX1 | TV | 3 | *(Randomization / Day 1)* | On the same day as, but before, the end of the Run-in Epoch | On the same day as, but after, the start of the Treatment Epoch |
| EX1 | TV | 4 | *(Week 1)* | 1 week after start of Treatment Epoch | *(空 = 当日结束)* |
| EX1 | TV | 5 | *(Week 2 / End of Study)* | 2 weeks after start of Treatment Epoch | At Trial Exit |

### 7.2 扩展示例：两臂部分访视不同 + 条件访视（`ARMCD` 全表必填）

Arm A 在第 4 周访视，Arm B 在第 6 周访视；两臂均定义“疾病进展条件访视”（`VISITNUM = 90`）。按 Assumption 1，**只要存在臂间差异，所有行必须填 `ARMCD`/`ARM`**。

| STUDYID | DOMAIN | VISITNUM | VISIT | VISITDY | ARMCD | ARM | TVSTRL | TVENRL |
|---|---|---:|---|---:|---|---|---|---|
| ABC-001 | TV | 1 | Screening | -14 | A | Drug A 100 mg QD | Start of Screen Epoch | At completion of all Screening assessments |
| ABC-001 | TV | 2 | Baseline | 1 | A | Drug A 100 mg QD | On the same day as, but before, the start of the Treatment Epoch | |
| ABC-001 | TV | 3 | Week 4 | 29 | A | Drug A 100 mg QD | 4 weeks after the start of the Treatment Epoch | |
| ABC-001 | TV | 90 | Progression Visit | | A | Drug A 100 mg QD | Upon confirmation of disease progression | |
| ABC-001 | TV | 1 | Screening | -14 | B | Placebo | Start of Screen Epoch | At completion of all Screening assessments |
| ABC-001 | TV | 2 | Baseline | 1 | B | Placebo | On the same day as, but before, the start of the Treatment Epoch | |
| ABC-001 | TV | 3 | Week 6 | 43 | B | Placebo | 6 weeks after the start of the Treatment Epoch | |
| ABC-001 | TV | 90 | Progression Visit | | B | Placebo | Upon confirmation of disease progression | |

**要点解读**：
- 行 4、8 为条件访视：`VISITDY` 因触发时间不确定而**留空**，`VISITNUM = 90` 不必按时间顺序，但必须在 [[SV_受试者访视]] 中对齐。
- 若跨臂汇总时要求 `VISITNUM` 全研究语义唯一，可将 Arm B 第 6 周访视编为 `4` 而非复用 `3`。

---

## 8. Spec 撰写与 SAS 编程派生实战手册

### 8.1 编写 TV Spec 的 5 张表必检清单

| Spec 工作表 | 必检项 |
|---|---|
| **`Datasets`** | Dataset=`TV`、Label=`Trial Visits`、Class=`TRIAL DESIGN`、Structure=`One record per planned Visit per Arm`、Keys=`STUDYID, ARMCD, VISITNUM`（IG §3.2.1 官方示例 Keys：`STUDYID, ARM, VISIT`）、IsReferenceData=`Yes`。 |
| **`Variables`** | 严格 9 列物理顺序；`VISITNUM`/`VISITDY` 为 `Num`，其余 7 列为 `Char`；**`VISIT` Core 标为 `Req`**；`TVSTRL`/`TVENRL` Role 为 `Rule`。 |
| **`Methods`** | 说明：① 是否按臂拆分（`ARMCD` 全空或全填的理由）；② `VISITDY` 基准（相对 `RFSTDTC`，无 Day 0）及哪些访视留空；③ `TVENRL` 留空语义；④ 条件访视与非计划访视的边界。 |
| **`CodeLists`** | `DOMAIN` 固定 `TV`；`ARMCD`/`ARM` 声明源自 `TA`；无需为 `VISIT` 绑定官方 CT，但须说明全库一致性。 |
| **`ValueLevel`** | 一般无需；`TV` 不在 IG §8.4 `SUPP--` 父域范围内，访视窗说明保留在方案或元数据文档中。 |

### 8.2 SAS 创建与交叉校验模板

```sas
/* 从方案受控 Excel/CSV 元数据直接读入 TV，严禁用 SV 去重反推！ */
data sdtm.tv;
    length STUDYID $20 DOMAIN $2 VISITNUM 8 VISIT $40 VISITDY 8
           ARMCD $20 ARM $200 TVSTRL $200 TVENRL $200;
    set raw.tv_spec;
    /* 方案表包含 STUDYID。仅在同一研究内核对臂和访视。 */
    if missing(studyid) then do;
        put 'ERROR: TV 缺少研究编号。';
        abort cancel;
    end;
    DOMAIN  = "TV";
    VISIT   = strip(VISIT);
    ARMCD   = strip(ARMCD);
    ARM     = strip(ARM);
    TVSTRL  = strip(TVSTRL);
    TVENRL  = strip(TVENRL);
    keep STUDYID DOMAIN VISITNUM VISIT VISITDY ARMCD ARM TVSTRL TVENRL;
run;

proc sort data=sdtm.tv nodupkey dupout=dup_tv;
    by STUDYID ARMCD VISITNUM;
run;

/* 关键 QC 检查：1) ARMCD 半空半满；2) VISITDY=0；3) TV 与 TA 臂一致性 */
proc sql;
    title "QC1: 检查 ARMCD 是否半空半满";
    select STUDYID, count(*) as n_total,
           sum(missing(ARMCD)) as n_miss,
           sum(not missing(ARMCD)) as n_nonmiss
    from sdtm.tv group by STUDYID;

    title "QC2: 检查 VISITDY 是否误填 0 或 VISIT/TVSTRL 缺失";
    select * from sdtm.tv
    where VISITDY = 0 or missing(VISIT) or missing(TVSTRL);

    title "QC3: 检查 TV.ARMCD/ARM 是否均存在于 TA";
    create table qc_tv_arm as
    select distinct t.STUDYID, t.ARMCD, t.ARM
    from sdtm.tv as t
    left join sdtm.ta as a
      on t.STUDYID = a.STUDYID and t.ARMCD = a.ARMCD and t.ARM = a.ARM
    where missing(t.ARMCD) ne missing(t.ARM)
       or (not missing(t.ARMCD) and missing(a.ARMCD));
quit;
title;
```

---

## 9. 与其他域的跨表一致性勾稽矩阵

| 关联域 | 关键勾稽规则（QC 必查） |
|---|---|
| [[SV_受试者访视]] | **核心联动**：TV 的 `(VISITNUM, VISIT)` 为计划访视全集；SV 中已发生/漏访的计划访视（`SVPRESP='Y'`）的 `VISITNUM`、`VISIT`、`VISITDY` 必须与 TV 逐字一致（v3.4 中漏访以 `SVOCCUR='N'` 表达）；SV 中 TV 不存在的 `VISITNUM` 均为非计划访视（`SVPRESP`/`SVOCCUR` 留空）。 |
| [[DS_处置]] | `TV` 中若定义了 `End of Treatment`、`End of Study`、`Early Termination` 等访视且 `TVENRL = "At Trial Exit"`，其触发语义应与 `DS` 处置里程碑及退出原因逻辑衔接；受试者提前退出后不再预期发生的后续计划访视，可在 `SV` 与 `DS` 间核查合理性。 |
| [[TA_试验臂]] | `TV.ARMCD`（非空时）∈ `TA.ARMCD`，且 `(ARMCD, ARM)` 与 TA 逐字一一对应；`TVSTRL`/`TVENRL` 中引用的 `EPOCH`、`ELEMENT`、`TAETORD` 须真实存在于 TA。 |
| [[TE_试验元素]] | `TVSTRL`/`TVENRL` 引用的元素起止规则须与 `TE` 定义一致，不能引用 TE 中不存在的元素。 |
| [[SE_受试者元素]] | 跨 Epoch 访视在 `SE` 中对应元素切换；`SV` 实际日期结合 `SE` 起止可核对是否符合 `TVSTRL`/`TVENRL` 预期。 |
| [[DM_人口学]] | `VISITDY` 的 Day 1 基准来自 `DM.RFSTDTC`；若 `RFSTDTC` 定义改为入组日/随机日，TV 的 `VISITDY` 必须同步调整。 |
| [[TD_试验疾病评估]] | TV 管“到院访视”，TD 管“固定疾病评估节律”；二者可完全解耦，勿把每 8 周影像硬塞为 TV 访视。 |
| [[TM_试验疾病里程碑]] | 条件访视在 `TVSTRL` 中写明的触发事件，应与 `TM.MIDSTYPE`/`TMDEF` 定义一致。 |
| 其他含 `VISITNUM`/`VISIT` 域 | 所有受试者域（LB/VS/EG/AE/QS 等）只要同时包含 `VISITNUM` 与 `VISIT`，当 `VISITNUM` 存在于 TV 时，`VISIT` 必须与 TV 逐字一致。 |

---

## 10. 常见错误清单 + Pinnacle 21 核查对照与 cSDRG 解释模板

### 10.1 高频错误快速自查表

| 类别 | 典型错误 | 正确做法 |
|---|---|---|
| **来源** | 用 SV 去重“倒推”TV | 必须源自方案 SoA；保留计划了但没人执行的访视 |
| **结构** | 加了 `USUBJID`、`TVSEQ`、`EPOCH`、`VISITMINDAY` | TV 严格仅 9 个标准变量；分析窗放 SAP/ADaM |
| **`VISIT`** | 按旧版惯例留空或省略 `VISIT` | **v3.4 中 `VISIT` 为 `Req`**，必须非空且与 SV 一致 |
| **`ARMCD`** | 臂间时点不同却全空；或一半为空一半有值 | 相同全空；部分/全部不同则**全填**（近重复允许） |
| **`VISITDY`** | 填 `0`；或动态访视硬估算一个假天数 | 无 Day 0；动态时点留空，由 `TVSTRL` 承载 |
| **规则** | `TVSTRL` 只写 `Week 4`；跨日筛选 `TVENRL` 留空 | 必须写清参照点；跨日访视明确填写 `TVENRL` |
| **对齐** | 非计划访视塞进 TV；SV 与 TV 的 `VISIT` 大小写不同 | 非计划访视只在 SV；两域 `VISIT` 逐字对齐 |
| **条件** | 方案规定进展加做访视，却未与团队确认入 TV 还是算非计划 | 明确约定：入 TV 则赋唯一 `VISITNUM` 并写触发规则 |

### 10.2 高频 Pinnacle 21（SDTMIG 3.4）核查提示与 cSDRG 说明模板

| 典型 P21 提示方向（参考 ID） | 常见触发原因 | 是真错吗？ / 标准处理与 cSDRG 话术 |
|---|---|---|
| 试验臂一致性检查点（`TV.ARMCD`/`ARM` 不在 `TA`；具体规则号以目标 P21 规则库为准） | 拼写、大小写或空格与 `TA` 不一致 | **真错，必改**。直接 `left join TA` 同步取值。 |
| `SD0070` / `SD0071`（`VISIT` 与 `VISITNUM` 不一一对应） | TV 与 SV/LB/VS 等域的同一 `VISITNUM` 对应不同 `VISIT` | **真错，必改**。以 TV 为唯一权威源回刷各域 `VISIT`。 |
| `SD1001` / `SD0002`（`TV.VISIT` 为空或缺失列） | 沿用旧版把 `VISIT` 当 `Perm` 处理 | **真错，必改**（v3.4 已强制 `VISIT` 为 `Req`）。 |
| `SD0004` / 跨臂键冲突（`STUDYID+ARMCD+VISITNUM` 重复） | 同一臂内复用 `VISITNUM` | **真错，必改**。确保同臂内 `VISITNUM` 唯一。 |
| `SD1090`（`VISITNUM` 出现在 SV 但不在 TV） | ① 合法非计划访视；② 漏建计划/条件访视 | ① 非计划访视：**正常（可解释）**，在 cSDRG 说明非计划访视编号规则（如 `99.xx`）；② 漏建则补齐 TV。 |
| `TV.VISITDY` 与 `TVSTRL` 口径说明（非 Error） | 跨臂或链式依赖导致无固定 `VISITDY` | 在 cSDRG 说明：*"VISITDY was left blank for dynamic/contingent visits whose timing depends on prior visits or trigger events; scheduling rules are detailed in TVSTRL."* |

---

## 11. SDTMIG v3.4 vs v3.3 完整差异清单（含 Appendix E p.458）

| 变更项 | SDTMIG v3.3 | SDTMIG v3.4 | Spec 升级动作 |
|---|---|---|---|
| **`TV.VISIT` Core 属性** | `Perm`（早期版本口径） | **`Req`**，并修订 `VISIT` CDISC Notes（Appendix E p.458） | **必查**：确保 TV 包含 `VISIT` 列且无空值；更新 Define-XML `Mandatory="Yes"`。 |
| **Rule 变量定义** | 旧版描述 | SDTM v2.0 修订 Rule 变量定义（Appendix E §2.1 p.453） | `TVSTRL`/`TVENRL` 角色仍为 `Rule`，复核定义说明。 |
| **域级版本号** | `Trial Design, Version 3.2` 等 | **移除域级版本号**（Appendix E §2.5 p.453） | 从 Spec / Define 注释中移除旧域级版本号，TS 中声明 `SDTIGVER=3.4`、`SDTMVER=2.0`。 |
| **与 `SV` 的联动** | `SV` 仅含实际发生的访视 | `SV` 扩展为同时含实际与未发生计划访视（新增 `SVPRESP`/`SVOCCUR`/`SVREASOC`/`SVCNTMOD`/`SVEPCHGI`） | 核对 TV 计划访视集合与 SV `SVPRESP='Y'` 记录的完整映射。 |
| **变量总数 / 结构 / 主键** | 9 个变量，每臂每计划访视一行 | **不变**（9 个变量；IG §3.2.1 官方示例 Keys：`STUDYID, ARM, VISIT`，实操推荐 `STUDYID, ARMCD, VISITNUM`） | 无需增删列。 |

项目级全库版本差异见 [[10_版本差异_v3.3与v3.4]]。

---

## 12. 原文页码速查与进阶自测题

### 12.1 原文页码速查（`SDTMIG_v3.4.pdf`）

| 内容 | PDF 页码 |
|---|---|
| 7.3 Schedule for Assessments（TV、TD、TM 总述） | 407 |
| TV 描述与变量规范表（Specification，9 变量） | 407–408 |
| TV Assumptions 1–6 | 408 |
| TV Example 1（平行设计跨 Epoch 访视示意图与两套 `tv.xpt`） | 409 |
| 7.3.1.1 Trial Visits Issues（4 大议题：识别/规则/范围/条件访视） | 409–410 |
| SV（Section 5.5，联动参考） | 86–91 |
| Appendix E（v3.4 相对 v3.3 TV 变更：`VISIT` 改 `Req`、移除域版本号） | 453, 458 |

### 12.2 进阶自测题（7 题，点击展开答案）

> [!question]- 题 1：在 SDTMIG v3.4 中，`TV.VISIT` 的 Core 属性是什么？相对 v3.3 有什么变化？
> **为 `Req`（必填）。** 根据 Appendix E（p.458），v3.4 将 `VISIT` 改为 Required 并修订了其 CDISC Notes（说明其作为临床接触的文字描述常在方案中定义）。

> [!question]- 题 2：某两臂平行研究中，Screening 和 Baseline 两臂完全相同，但 Week 4 访视在 Arm A 发生、Arm B 改在 Week 6。`TV.ARMCD` 应该怎么填？
> **所有行都必须填 `ARMCD` 和 `ARM`**（Assumption 1）。即使 Screening 和 Baseline 需要在 A、B 两臂下分别创建近重复记录，也严禁同一列一半有值一半为空。

> [!question]- 题 3：`TVENRL` 留空代表“缺失/未知”还是有特定语义？什么访视最容易错留空？
> **留空有明确语义：访视在开始当天结束**（Assumption 5）。**筛选访视（Screening）**最容易在实操中跨多日收集数据却被误留空。

> [!question]- 题 4：TV 里计划了 `VISITNUM = 5`（Week 12），但因受试者提前脱落或入组人数少，SV 里整个研究没有任何一条 `VISITNUM = 5` 的记录。应该删掉 TV 的这一行吗？
> **绝对不能删。** TV 来自方案计划而非 SV 去重；删掉会破坏方案完整性与依从性分析基准。在 v3.4 中，对于提前退出的受试者，还可在 SV 中按需用 `SVPRESP='Y'`、`SVOCCUR='N'` 记录未发生计划访视。

> [!question]- 题 5：方案说“第 3 次访视在 Day 1 后 2 周；第 4 次访视在第 3 次访视后 2 周”。如果某受试者第 3 次访视晚了 1 周，第 4 次访视怎么受影响？`VISITDY` 怎么处理？
> 这是 Assumption 4 的 **Case 2（链式依赖）**：第 3 次延迟会导致第 4 次也顺延 1 周。`TVSTRL` 必须明确写出 `"2 weeks after Visit 3"`（不能只写 `"Week 4"`）；因时点依赖前一次访视而非固定相对 `RFSTDTC`，第 4 次访视的 `VISITDY` 建议留空（避免与 `TVSTRL` 矛盾）。

> [!question]- 题 6：方案规定“确认疾病进展时需额外到院评估”。如果不把它放进 TV，会在 SV 中被当成什么？如果放进 TV，它的 `VISITNUM` 必须按时间顺序排列吗？
> 不放进 TV → 在 SV 中被当作**非计划访视（unplanned visit）**。放进 TV（称为 **contingent visit / 条件访视**）→ 必须分配 `VISITNUM`，但因发生时间不确定，**不必按时间顺序编号**（如用 `90`）。

> [!question]- 题 7：方案写“Week 4 访视计划在第 26–30 天完成”，SAP 写“第 22–35 天的化验数据归入 Week 4 分析”。这两个区间是同一个东西吗？应该把哪个写进 TV？
> **不是同一个东西**（§7.3.1.1 *Visit Schedules Expressed with Ranges*）。前者是方案**计划访视范围**（可在 `TVSTRL` 体现），后者是**统计分析时间窗（Analysis Window）**，属于 SAP/ADaM 范畴，绝不可塞进 TV。

---

## 相关笔记

- [[00_SDTM教程总索引]]
- [[03_域的分类与数据集结构]]
- [[04_变量角色与Core属性]]
- [[05_变量命名与派生规则]]
- [[06_日期时间与ISO8601]]
- [[TA_试验臂]]
- [[TE_试验元素]]
- [[SV_受试者访视]]
- [[SE_受试者元素]]
- [[DS_处置]]
- [[TD_试验疾病评估]]
- [[TM_试验疾病里程碑]]
- [[TS_试验汇总]]
- [[DM_人口学]]
- [[SUPP_补充限定]]
- [[09_DefineXML与Pinnacle21]]
- [[10_版本差异_v3.3与v3.4]]
