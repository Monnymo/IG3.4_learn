---
title: MB 微生物学样本（Microbiology Specimen）
tags:
  - SDTM
  - SDTMIG34
  - 发现类
  - MB
category: 发现类域
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
related:
  - "[[00_SDTM教程总索引]]"
  - "[[MS_微生物药敏]]"
  - "[[MI_显微镜发现]]"
  - "[[LB_实验室检查]]"
  - "[[SUPP_补充限定]]"
  - "[[RELREC_记录关系]]"
created: 2026-12-06
---

# MB 微生物学样本（Microbiology Specimen）

> 一句话：MB 记录的是“从受试者样本里查到了什么非宿主生物”——培养长出什么菌、鉴定出什么病毒/真菌/寄生虫、菌落长什么样、病毒载量多高；它**不**记录这个菌对药敏不耐药（那是 [[MS_微生物药敏]]），也**不**记录组织切片的显微镜病理（那是 [[MI_显微镜发现]]）。
>
> 读者定位：零基础。读完能看懂 MB 的 spec、能判断一条微生物结果该进 MB 还是 LB/MS/MI、能正确填写 `MBTESTCD`/`MBTEST`/`MBTSTDTL` 这一组最容易搞混的变量。

分类：发现类域 ｜ 总索引：[[00_SDTM教程总索引]] ｜ 相关：[[MS_微生物药敏]]、[[MI_显微镜发现]]、[[LB_实验室检查]]、[[SUPP_补充限定]]、[[RELREC_记录关系]]

---

## 1. 用途与适用场景

MB（Microbiology Specimen）属于 **Findings（发现类）**，专门承载**非宿主生物（non-host organisms）**的鉴定与培养结果，包括细菌、病毒、寄生虫、原虫和真菌。典型场景：

- 痰培养长出 *Klebsiella pneumoniae*，报告“KLEBSIELLA PNEUMONIAE”；
- 血培养、尿培养、伤口分泌物的培养与鉴定；
- 病毒核酸检测，例如 HIV-1 RNA、HCV RNA 的定性/定量；
- 真菌、抗酸杆菌等特殊染色或培养；
- 菌落特征：有无生长、菌落数量、颜色、形态；
- 目标病原体检测：如流感 A/B 的阳性/阴性。

**什么时候用 MB**：当数据的主题是“样本里存在/鉴定出了哪种微生物”，或者“某种微生物的培养特征是什么”。

**什么时候不用 MB**：

- **药敏试验**（MIC、S/I/R）→ [[MS_微生物药敏]]。这是 MB 原文最强调的一条边界。
- **组织切片的显微镜/组织病理检查**（IHC、H&E、细胞学）→ [[MI_显微镜发现]]。
- **常规临床化验**（血常规、生化、凝血）→ [[LB_实验室检查]]；微生物培养不属于 LB。
- **宿主对微生物的免疫反应**（抗体、中和抗体）→ [[IS_免疫原性样本评估]] 或相关免疫学域，不要塞进 MB。
- **给药、手术等干预** → 干预类域（[[EX_暴露]]、[[PR_操作与程序]]）。

> **零基础提示：MB、MS、MI 三兄弟怎么分？**
> 把一次微生物检查想成三步：
> 1. **有没有、是什么**（培养/鉴定/核酸）→ MB；
> 2. **这个菌怕不怕药**（MIC、S/I/R）→ MS；
> 3. **组织切片在显微镜下什么样**（病理、免疫组化）→ MI。
> 同一个样本可以同时产生 MB、MS、MI 记录，但它们回答的是三个不同问题，不能合并到一个域里。

---

## 2. 数据集结构

| 项目 | 内容 |
|---|---|
| 所属类别 | Findings（发现类） |
| 数据集文件 | `mb.xpt` |
| 数据集 Label | Microbiology Specimen — Findings |
| 结构（one record per …） | **One record per microbiology specimen finding per time point per visit per subject**（每个受试者、每次访视、每个时间点、每项微生物学发现一行） |
| Key | `STUDYID, USUBJID, MBSEQ`；业务上常按 `USUBJID + MBTESTCD + MBSPEC + MBDTC + MBTPT` 识别 |
| 是否有 `--SEQ` | **有**，`MBSEQ`，Req |
| 典型记录量级 | 每个受试者几条到几十条；感染性疾病/疫苗研究可上百条 |
| 排序 | 通常按 `USUBJID, MBDTC, MBTESTCD, MBSEQ` |
| 变量前缀 | `MB` |

**一句话判断“什么进、什么不进”**：这条记录的主题如果是“样本里鉴定出的微生物/抗原/核酸，或该微生物的培养特征”，就进 MB；如果主题是“某药对该菌的抑制浓度”，进 MS；如果是“组织切片的病理形态”，进 MI。

**结构上的两个细节**：

1. MB 是**纵向结构**：一个样本培养出 3 种菌，就是 3 条（或更多）记录；同一种菌又做了菌落形态、定量，则再用 `MBTSTDTL` 拆成多条。
2. MB 允许**同一时间点同一访视**存在多条记录，靠 `MBSEQ` 保证唯一；不要用 `MBSEQ` 表达业务顺序，业务顺序用 `MBTPTNUM`、`VISITNUM` 等。

---

## 3. 变量逐个说明

按原文规范表顺序，全部 47 个变量逐一列出，`Perm` 变量不省略。

### 3.1 标识类（Identifier）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| STUDYID | Study Identifier | Char | Identifier | Req | 研究编号 | 全研究统一，所有域一致 |
| DOMAIN | Domain Abbreviation | Char | Identifier | Req | 固定值 `MB` | 本域缩写 |
| USUBJID | Unique Subject Identifier | Char | Identifier | Req | 全研究唯一 | 与 DM 完全一致 |
| FOCID | Focus of Study-Specific Interest | Char | Identifier | Perm | 自由文本 | 方案特别指定的研究关注点（如某病灶、某样本部位）；值本身要有语义 |
| MBSEQ | Sequence Number | Num | Identifier | Req | 正整数 | 受试者内唯一，保证记录不重复 |
| MBGRPID | Group ID | Char | Identifier | Perm | 自由文本 | 把同一菌的鉴定记录与菌落特征记录编成一组；v3.2 为 Exp，v3.3 改为 Perm |
| MBREFID | Reference ID | Char | Identifier | Perm | 样本/培养物编号 | 实验室样本 ID 或培养物 ID；可与 BE 域的 `BEREFID` 对接 |
| MBSPID | Sponsor-Defined Identifier | Char | Identifier | Perm | 申办方编号 | CRF 行号或实验室系统内的行标识 |
| MBLNKID | Link ID | Char | Identifier | Perm | 自由文本 | 跨域关联用，可把 MB 培养物与 PF/MS 记录关联 |
| MBLNKGRP | Link Group ID | Char | Identifier | Perm | 自由文本 | 多对一关联用的组 ID |

### 3.2 主题与限定类（Topic / Synonym / Variable / Grouping Qualifier）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| MBTESTCD | Microbiology Test or Finding Short Name | Char | Topic | Req | `(MBTESTCD)` | 微生物学检查短名，≤8 字符，只能用字母/数字/下划线，不能以数字开头；如 `MCORGIDN`、`GMNCOC` |
| MBTEST | Microbiology Test or Finding Name | Char | Synonym Qualifier | Req | `(MBTEST)` | 对应全名，≤40 字符；如 `Microbial Organism Identification`、`Gram Negative Cocci` |
| MBTSTDTL | Measurement, Test or Examination Detail | Char | Variable Qualifier | Perm | `*` | 进一步说明测的是什么细节：`DETECTION`、`VIRAL LOAD`、`QUANTIFICATION`、`COLONY COLOR`、`COLONY MORPHOLOGY` 等 |
| MBCAT | Category | Char | Grouping Qualifier | Perm | `*` | 记录大类，如按样本类型/检查类别分组 |
| MBSCAT | Subcategory | Char | Grouping Qualifier | Perm | `*` | 对 `MBCAT` 的再细分 |

> `MBTESTCD` 与 `MBTEST` 必须成对、语义一致。`MBTESTCD` 是给程序做列名/排序用的“代号”，`MBTEST` 是给人看的“全名”。两者都不是结果，结果在 `MBORRES`。

### 3.3 结果类（Result Qualifier）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| MBORRES | Result or Finding in Original Units | Char | Result Qualifier | Exp | 原始文本/数值 | 原始结果，如 `KLEBSIELLA PNEUMONIAE`、`POSITIVE`、`+3 MODERATE`、`<10` |
| MBORRESU | Original Units | Char | Variable Qualifier | Perm | `(UNIT)` | `MBORRES` 的原始单位，如 `mcg/mL`、`IU/mL` |
| MBSTRESC | Result or Finding in Standard Format | Char | Result Qualifier | Exp | 标准化文本 | 把 `MBORRES` 统一成标准格式/标准单位；字符型 |
| MBSTRESN | Numeric Result/Finding in Standard Units | Num | Result Qualifier | Perm | 数值 | 仅当结果是数值时，从 `MBSTRESC` 复制为数值；定性结果留空 |
| MBSTRESU | Standard Units | Char | Variable Qualifier | Perm | `(UNIT)` | `MBSTRESC`/`MBSTRESN` 的标准单位 |
| MBRESCAT | Result Category | Char | Variable Qualifier | Perm | 自由文本 | 对结果作分类，如 `POSITIVE`/`NEGATIVE`；v3.2 为 Exp，v3.3 改为 Perm |
| MBSTAT | Completion Status | Char | Record Qualifier | Perm | `(ND)`：`NOT DONE` 或空 | 检查未做/未产生结果时填 `NOT DONE`；有结果时必须为空 |
| MBREASND | Reason Not Done | Char | Record Qualifier | Perm | 自由文本 | 配合 `MBSTAT=NOT DONE`，如 `BROKEN EQUIPMENT`、`SUBJECT REFUSED` |
| MBNAM | Laboratory/Vendor Name | Char | Record Qualifier | Perm | 自由文本 | 出结果的实验室/供应商名称或编号 |
| MBLOINC | LOINC Code | Char | Synonym Qualifier | Perm | LOINC 代码 | 检验项目的 LOINC 编码 |

### 3.4 样本与检查方法类（Record / Variable Qualifier）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| MBSPEC | Specimen Material Type | Char | Record Qualifier | Perm | `(SPECTYPE)` | 样本类型，如 `SPUTUM`、`BLOOD`、`PUS`、`URINE` |
| MBSPCCND | Specimen Condition | Char | Record Qualifier | Perm | `(SPECCOND)` | 样本状态，如 `CONTAMINATED` |
| MBLOC | Specimen Collection Location | Char | Record Qualifier | Perm | `(LOC)` | 采集部位，如 `LUNG`、`WOUND` |
| MBLAT | Laterality | Char | Variable Qualifier | Perm | `(LAT)` | 左右侧，如 `LEFT`、`RIGHT`、`BILATERAL` |
| MBDIR | Directionality | Char | Variable Qualifier | Perm | `(DIR)` | 方向，如 `ANTERIOR`、`PROXIMAL` |
| MBMETHOD | Method of Test or Examination | Char | Record Qualifier | Exp | `(METHOD)` | 检查方法，如 `GRAM STAIN`、`MICROBIAL CULTURE, LIQUID`、`QUANTITATIVE REVERSE TRANSCRIPTASE POLYMERASE CHAIN REACTION` |

### 3.5 标志类（Record Qualifier）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| MBLOBXFL | Last Observation Before Exposure Flag | Char | Record Qualifier | Perm | `(NY)`：`Y` 或空 | 操作型派生标志：`RFXSTDTC` 之前最后一次非缺失观测 |
| MBBLFL | Baseline Flag | Char | Record Qualifier | Perm | `(NY)`：`Y` 或空 | 基线标志；仅为向后兼容保留，统计基线以 ADaM 为准 |
| MBFAST | Fasting Status | Char | Record Qualifier | Perm | `(NY)`：`Y`/`N`/`U`/空 | 是否空腹；与样本采集有关时才填 |
| MBDRVFL | Derived Flag | Char | Record Qualifier | Perm | `(NY)`：`Y` 或空 | 派生记录标志，如多条结果取均值 |

### 3.6 时间类（Timing）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| VISITNUM | Visit Number | Num | Timing | Exp | 数值 | 访视编号，排序用 |
| VISIT | Visit Name | Char | Timing | Perm | 方案访视名 | 访视名称 |
| VISITDY | Planned Study Day of Visit | Num | Timing | Perm | 整数 | 计划研究日 |
| TAETORD | Planned Order of Element within Arm | Num | Timing | Perm | 整数 | 该样本采集所处元素在臂内的计划顺序 |
| EPOCH | Epoch | Char | Timing | Perm | `(EPOCH)` | 样本采集时点所属的试验阶段 |
| MBDTC | Date/Time of Collection | Char | Timing | Exp | ISO 8601 | **样本采集**日期时间，不是培养日期 |
| MBDY | Study Day of Visit/Collection/Exam | Num | Timing | Perm | 整数，无 0 | 相对 `RFSTDTC` 的研究日 |
| MBTPT | Planned Time Point Name | Char | Timing | Perm | 自由文本 | 计划时间点名称，如 `Start`、`5 min post` |
| MBTPTNUM | Planned Time Point Number | Num | Timing | Perm | 数值 | 时间点排序用 |
| MBELTM | Planned Elapsed Time from Time Point Ref | Char | Timing | Perm | ISO 8601 duration | 相对参考点的计划经过时间，如 `-PT15M`、`PT8H` |
| MBTPTREF | Time Point Reference | Char | Timing | Perm | 自由文本 | 时间点的固定参考，如 `PREVIOUS DOSE` |
| MBRFTDTC | Date/Time of Reference Time Point | Char | Timing | Perm | ISO 8601 | `MBTPTREF` 对应的实际日期时间 |

### 3.7 易混变量补充

- **`MBTESTCD` vs `MBTEST` vs `MBTSTDTL`**：三者是“主题三件套”。`MBTESTCD/MBTEST` 说“查的是什么”（菌名、菌群、核酸），`MBTSTDTL` 说“具体看这个检查的哪个方面”（检测、定量、菌落颜色）。例如 `MBTESTCD=MCORGIDN`、`MBTEST=Microbial Organism Identification`、`MBTSTDTL=COLONY MORPHOLOGY`。
- **`MBORRES` / `MBSTRESC` / `MBSTRESN`**：原始值 → 标准文本 → 标准数值。定性结果（`POSITIVE`）只到 `MBSTRESC`；定量结果（`1250000`）才需要 `MBSTRESN`。`MBSTRESN` 为 Perm，不是必填。
- **`MBSPEC` vs `MBLOC`**：`MBSPEC` 是“什么东西”（痰、血、脓），`MBLOC` 是“从哪来”（肺、伤口）。两者可同时有值。
- **`MBDTC` vs 培养起止日期**：`MBDTC` 只放**采集**时间；培养开始/结束时间在 BE 域的 `BESTDTC`/`BEENDTC`，通过 `MBREFID = BEREFID` 关联。不要把它塞进 `MBENDTC`（MB 没有这个变量）。
- **`MBGRPID` vs `MBLNKID`/`MBLNKGRP`**：`MBGRPID` 只在本域内把相关记录分组（如菌落特征与鉴定），**不用于跨域连接**；跨域连接用 `MBLNKID`、`MBLNKGRP` 或 `MBREFID`。
- **`MBLOINC`、`MBFAST` 的口径问题**：原文规范表列了 `MBLOINC` 与 `MBFAST`，但文末 Assumptions 又说 `--FAST`、`--LOINC` “generally not used in MB”。建列以规范表为准（Perm），是否填充看项目实际；没有数据就不要硬造。
- **`MBBLFL` 与 `MBLOBXFL`**：前者是“基线”，后者是“暴露前最后一次观测”，两者定义不同，不能混用；基线选择规则由 SAP 决定。
- **`NHOID` 不允许出现在 MB**：非宿主生物的“身份标识”变量 `NHOID` 只用于 [[MS_微生物药敏]]；MB 里用 `MBTESTCD`/`MBTEST` 表达菌/检查，不要自创 `MBNHOID`。
- **一般不用于 MB 的限定词**：原文列出 `--MODIFY`、`--BODSYS`、`--TOX`、`--TOXGR`、`--SEV` 通常不用于 MB；不要因为“看起来相关”就加列。

---

## 4. 关键派生规则

1. **记录何时创建**：每采集一个样本、每做一项微生物学检查、每得到一个发现，就建一条记录。一个样本培养出多种菌，按“菌 × 检查”拆行。检查做了但没结果（如培养污染、样本不足），也要建记录并填 `MBSTAT=NOT DONE`。
2. **`MBTESTCD`/`MBTEST` 的选择**：
   - 目标病原体检测（targeted）：`MBTEST` 填被检测的病原体/抗原名（如 `Influenza A/B`），`MBTSTDTL=DETECTION`，结果一般是 `PRESENT`/`ABSENT`、`POSITIVE`/`NEGATIVE`、`INDETERMINATE`，也可能是具体型别（`Influenza A`）。
   - 非目标鉴定（non-targeted，培养能长什么就鉴定什么）：`MBTESTCD=MCORGIDN`、`MBTEST=Microbial Organism Identification`，`MBORRES` 填检出的微生物名，取值来自 `(MICROORGANISM)` codelist（C85491）。
3. **培养特征（culture characteristics）**：`MBTESTCD/MBTEST` 填“被描述的菌/菌群”，`MBTSTDTL` 填特征名（如 `COLONY COLOR`、`COLONY MORPHOLOGY`、`GROWTH`），`MBGRPID` 与同菌的鉴定记录编组。注意：培养特征**不包括**药敏，药敏进 MS。
4. **结果三件套**：`MBORRES` 原样保留实验室报告（包括 `<10`、`+3 MODERATE`）；`MBSTRESC` 做标准化（如把 `+3 MODERATE`、`MOD`、`MODERATE` 统一为 `MODERATE`）；只有数值结果才在 `MBSTRESN` 填数，定性结果留空。
5. **单位换算**：`MBORRESU` → `MBSTRESU` 的换算因子必须在 define/SAP 中可追溯；`MBSTRESN` 必须与 `MBSTRESU` 配套。不能只改数值不改单位。
6. **`MBSTAT`/`MBREASND`**：`MBORRES` 为空且确实没做/没结果时，`MBSTAT=NOT DONE` 并填原因；只要有结果，`MBSTAT` 必须为空。`MBSTAT=NOT DONE` 时 `MBORRES`、`MBSTRESC`、`MBSTRESN` 都应为空。
7. **`MBDTC` 与 `MBDY`**：`MBDTC` 用 ISO 8601（可只到日期）；`MBDY = MBDTC - RFSTDTC`，给药前为负、给药后为正，**没有 0**（详见 [[06_日期时间与ISO8601]]）。日期不完整时不计算 `MBDY`。
8. **`MBLOBXFL`**：按 `USUBJID + MBTESTCD + MBSPEC` 分组，在 `MBDTC < RFXSTDTC` 的记录中取最后一条非缺失值置 `Y`，其余为空。`MBBLFL` 按方案基线定义单独置 `Y`，同一分组一般只能有一条 `Y`。
9. **样本 ID 关联**：`MBREFID` 填实验室样本号/培养物号；若项目使用 BE 域记录采样/培养事件，则 `MBREFID = BEREFID`，必要时再用 `MBLNKID` 处理一对多。
10. **访视与时间点**：`VISITNUM/VISIT` 表示临床访视，`MBTPT/MBTPTNUM/MBELTM/MBTPTREF/MBRFTDTC` 表示访视内的精确时间点；同一访视多次采样靠时间点区分，不能只靠 `MBSEQ`。
11. **`EPOCH`**：按采集日期落在哪个试验阶段派生（如 `SCREENING`、`TREATMENT`、`FOLLOW-UP`），不要按数据录入时间。
12. **`MBGRPID` 的版本差异**：v3.2 中它是 Exp 且用于 MB-MS 关联；v3.3 改为 Perm，且明确“不要用 `--GRPID` 跨域连接”。新项目直接用 MS 的 `NHOID` 标识菌，不再依赖 `MBGRPID`。

---

## 5. 与其他域的关系

- **与 [[DM_人口学]]**：`USUBJID`、`STUDYID` 必须与 DM 一致；`MBDY`、`VISITDY`、`EPOCH` 的基准都来自 DM 的 `RFSTDTC`；`MBLOBXFL` 以 `RFXSTDTC` 为界。
- **与 [[MS_微生物药敏]]**：这是最近的一对。同一个菌的鉴定在 MB，药敏在 MS。关联键是 `USUBJID` + 样本 ID（`MBREFID`/`MSREFID`）+ 采集时间（`MBDTC`/`MSDTC`），菌的身份用 MS 的 `NHOID` 明确。v3.2 用 `MBGRPID=MSGRPID` 关联，v3.3 不再要求；如项目仍想连接，可用 `--LNKID`/`--REFID`，但不是必须。
- **与 [[MI_显微镜发现]]**：MB 是“微生物培养/鉴定”，MI 是“组织切片的显微镜/组织病理”。革兰染色等以样本中微生物为主题的检查可放 MB；组织病理、免疫组化、细胞学放 MI。
- **与 [[LB_实验室检查]]**：血常规、生化、凝血、尿常规等临床化验放 LB；微生物培养/鉴定放 MB。两者都用“结果三件套”，但主题不同。
- **与 [[IS_免疫原性样本评估]]**：宿主抗体/中和抗体等免疫原性评估放 IS，不是 MB；MB 只描述非宿主生物本身。
- **与 [[PR_操作与程序]]**：采样、支气管镜、穿刺等操作放 PR；MB 只记录这些操作得到的微生物结果。需要把结果与操作对应时用 [[RELREC_记录关系]]。
- **与 BE（Biospecimen Events）**：若项目使用 BE 记录样本采集/培养事件，`MBREFID` 与 `BEREFID` 对应，培养起止日期从 BE 取。
- **与 [[SUPP_补充限定]]（SUPP--）**：MB 没有标准变量承载的信息（如实验室内部编码、额外的方法学细节、菌株保存信息）放 SUPP--，不要在 MB 里加列。
- **与 [[OI_非宿主生物标识]]**：OI 描述非宿主生物本身的属性（分类、来源），MB 描述“在某受试者样本中检出该生物”的发现；两者概念相邻但用途不同。
- **与 [[RELREC_记录关系]]**：当同一培养物同时产生 MB、MS、PF 记录，或需要把 MB 与 PR/BE 精确配对时，用 RELREC 明确关系；能靠 `--REFID` 唯一对应时可不建 RELREC。

---

## 6. 完整示例记录

下面演示一名受试者（`ABC-001-001`）第 1 天痰培养的 5 条记录：非目标鉴定、菌落形态、病毒载量、目标检测阴性、以及“未做”的记录。

| STUDYID | DOMAIN | USUBJID | MBSEQ | MBGRPID | MBREFID | MBTESTCD | MBTEST | MBTSTDTL | MBORRES | MBORRESU | MBSTRESC | MBSTRESN | MBSTRESU | MBSPEC | MBLOC | MBMETHOD | MBSTAT | MBREASND | VISITNUM | MBDTC | MBDY |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| ABC-001 | MB | ABC-001-001 | 1 | 1 | S-0001 | MCORGIDN | Microbial Organism Identification | | KLEBSIELLA PNEUMONIAE | | KLEBSIELLA PNEUMONIAE | | | SPUTUM | LUNG | MICROBIAL CULTURE, LIQUID | | | 1 | 2024-03-05 | 5 |
| ABC-001 | MB | ABC-001-001 | 2 | 1 | S-0001 | GMNCOC | Gram Negative Cocci | COLONY MORPHOLOGY | LARGE, MUCOID | | LARGE, MUCOID | | | SPUTUM | LUNG | MICROBIAL CULTURE, LIQUID | | | 1 | 2024-03-05 | 5 |
| ABC-001 | MB | ABC-001-001 | 3 | 2 | S-0002 | HCRNA | Hepatitis C Virus RNA | VIRAL LOAD | 1250000 | IU/mL | 1250000 | 1250000 | IU/mL | SERUM | | QUANTITATIVE REVERSE TRANSCRIPTASE POLYMERASE CHAIN REACTION | | | 1 | 2024-03-05 | 5 |
| ABC-001 | MB | ABC-001-001 | 4 | 3 | S-0003 | INFAB | Influenza A/B | DETECTION | NEGATIVE | | NEGATIVE | | | NASAL SWAB | NOSE | REAL-TIME POLYMERASE CHAIN REACTION | | | 1 | 2024-03-05 | 5 |
| ABC-001 | MB | ABC-001-001 | 5 | | S-0004 | MCORGIDN | Microbial Organism Identification | | | | | | | URINE | | MICROBIAL CULTURE, LIQUID | NOT DONE | SUBJECT REFUSED | 1 | 2024-03-05 | 5 |

**这个例子在演示什么**：

- 行 1–2：非目标鉴定 + 菌落形态，用 `MBGRPID=1` 把“这是同一个菌”绑在一起；`MBTSTDTL` 区分“鉴定”和“形态”。
- 行 3：定量核酸结果，`MBORRES` 与 `MBSTRESN` 都有值，单位统一为 `IU/mL`。
- 行 4：目标检测，`MBTSTDTL=DETECTION`，结果为定性 `NEGATIVE`，所以 `MBSTRESN` 为空。
- 行 5：样本采集了但培养未做，`MBSTAT=NOT DONE`、`MBREASND` 说明原因，所有结果变量为空。
- 所有行 `MBDTC=2024-03-05`、`RFSTDTC=2024-03-01`，故 `MBDY=5`。
- 注：`INFAB` 是为了演示而使用的短名；实际项目应使用所用 `(MBTESTCD)` CT 中的 Submission Value。

---

## 7. 常见错误与 Pinnacle 21 常报问题

1. **把药敏放进 MB**：在 MB 里出现 `MIC`、`SUSCEPTIBLE`/`RESISTANT` 这类药敏结果。应放 [[MS_微生物药敏]]。P21 常见提示大意是“变量/取值不属于该域”。
2. **把组织病理放进 MB**：IHC、H&E、细胞学结果出现在 MB。应放 [[MI_显微镜发现]]。
3. **`MBTESTCD` 超过 8 字符或含非法字符**：如 `MICROORGANISM`、`1TEST`、`KLEB-PNEU`。规范只允许字母、数字、下划线，且不能以数字开头。
4. **`MBTEST` 超过 40 字符**：被截断或直接报长度问题。
5. **`MBTESTCD` 与 `MBTEST` 不成对**：同一代码在不同记录中对应不同全名，或代码/名称与 CT 不一致。
6. **有结果却填了 `MBSTAT=NOT DONE`**：或反过来 `MBSTAT=NOT DONE` 但 `MBORRES` 有值。P21 会报“Completion status 与结果矛盾”。
7. **`MBSTRESN` 填了非数值**：把 `POSITIVE`、`<10` 直接塞进数值变量，导致类型错误或缺失。
8. **`MBORRES` 是 `<0.1` 却把 `MBSTRESN` 填 0 或 0.1**：低于定量下限应保留字符结果，数值留空；插补属于 ADaM 分析规则，不是 SDTM。
9. **单位不匹配**：`MBORRESU=mg/L` 但 `MBSTRESU=ug/mL` 且数值没换算；或 `MBSTRESN` 有值而 `MBSTRESU` 为空。
10. **`MBDTC` 填成培养结束日期**：`MBDTC` 必须是样本采集时间；培养起止日期应在 BE。
11. **`MBDY` 出现 0 或算错**：`MBDTC=RFSTDTC` 时应为 1；日期不完整时不应硬算。
12. **`MBGRPID` 被用来跨域连接 MB 与 MS**：v3.3 已明确不应用 `--GRPID` 跨域；应改用 `NHOID`/`--REFID`/`--LNKID`。
13. **`MBLOBXFL` 每个分组多个 `Y`**：同一 `USUBJID + MBTESTCD + MBSPEC` 只能有一个暴露前最后观测。
14. **`MBSEQ` 重复或为空**：`MBSEQ` 是 Req，受试者内必须唯一。
15. **日期非 ISO 8601**：`2024/03/05`、`05-MAR-2024` 都不合法；部分日期应保留部分精度，不要强行补全。
16. **`MBSPEC` 使用自由文本**：应尽量映射到 `(SPECTYPE)` 的 Submission Value（如 `SPUTUM`），而不是“痰”。

---

## 8. v3.4 与 v3.3 差异（对照）

- **MB 在 v3.4 未见结构性变化**：仍是一样本/一发现一行，仍以 `MBTESTCD/MBTEST/MBTSTDTL` 组织主题，仍用结果三件套。具体 Core/CT 以项目所用 v3.4 原表为准。
- v3.3 已经把 `MBGRPID` 从 Exp 降为 Perm，并明确“不要用 `--GRPID` 跨域连接”，这一口径在 v3.4 延续。
- 若项目从 3.3 升 3.4，需要复核的是：`(MBTESTCD)`/`(MBTEST)`/`(MICROORGANISM)` 等 codelist 版本、`MBTSTDTL` 的取值是否仍在 CT 中，以及 define 的标准版本声明。
- 全项目级差异（MO 退役、GF/CP/BE/BS/RELSPEC 新增等）见 [[10_版本差异_v3.3与v3.4]]，与 MB 无直接结构关系。

---

## 相关笔记

- [[00_SDTM教程总索引]]
- [[03_域的分类与数据集结构]]
- [[04_变量角色与Core属性]]
- [[05_变量命名与派生规则]]
- [[06_日期时间与ISO8601]]
- [[07_受控术语与编码]]
- [[MS_微生物药敏]]
- [[MI_显微镜发现]]
- [[LB_实验室检查]]
- [[IS_免疫原性样本评估]]
- [[OI_非宿主生物标识]]
- [[PR_操作与程序]]
- [[DM_人口学]]
- [[SUPP_补充限定]]
- [[RELREC_记录关系]]
- [[09_DefineXML与Pinnacle21]]
- [[10_版本差异_v3.3与v3.4]]
