---
title: MB 微生物学样本（Microbiology Specimen）
tags:
  - SDTM
  - SDTMIG34
  - 发现类
  - MB
  - Spec参考
category: 发现类域
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
related:
  - "[[00_SDTM教程总索引]]"
  - "[[MS_微生物药敏]]"
  - "[[OI_非宿主生物标识]]"
  - "[[BE_生物样本事件]]"
  - "[[BS_生物样本发现]]"
  - "[[RELSPEC_相关样本_v3.4]]"
  - "[[DI_器械标识]]"
  - "[[GF_基因组学发现]]"
  - "[[MI_显微镜发现]]"
  - "[[LB_实验室检查]]"
  - "[[IS_免疫原性样本评估]]"
  - "[[SUPP_补充限定]]"
  - "[[RELREC_记录关系]]"
created: 2026-12-06
updated: 2026-12-20
---

# MB 微生物学样本（Microbiology Specimen）

> [!summary] 定位：写 MB Spec 的单点参考手册（无需再翻 IG 3.4）
> - MB 与 [[MS_微生物药敏]] 共同组成 **Microbiology 域对（Domain Pair）**：MB 回答“**受试者样本里有没有、是什么非宿主微生物、长什么样、量多少**”；它**不**记录药物敏感性（那是 [[MS_微生物药敏]]），也**不**记录组织切片病理（那是 [[MI_显微镜发现]]）。
> - 本文档完整收录 **SDTMIG v3.4 Section 6.3.5.7.1（PDF p.248–252）**、通用样本发现域说明（Section 6.3.5.1, PDF p.194–196）及 **4 个官方案例（PDF p.256–263，与 MS/BE/BS/RELSPEC/DI/RELREC 联动）**，逐字核对 **47 个标准变量 + 3 个官方案例追加变量**。
> - Excel 可直接复制粘贴的 Spec 模板：[MB_Variables_IG34.csv](../11_Spec模板库/MB_Variables_IG34.csv)（UTF-8 with BOM，47 标准变量 + 3 案例追加变量）。

分类：发现类域 ｜ 总索引：[[00_SDTM教程总索引]] ｜ 域对搭档：[[MS_微生物药敏]] ｜ 样本链路：[[BE_生物样本事件]]、[[BS_生物样本发现]]、[[RELSPEC_相关样本_v3.4]]、[[OI_非宿主生物标识]]

---

## 1. MB 定位与边界（放什么 / 不放什么）

MB（Microbiology Specimen）属于 **Findings（发现类）→ Specimen-based Findings（基于样本的发现类）**，专门承载**非宿主感染性生物（non-host organisms）**（细菌、病毒、真菌、寄生虫、原虫等）的**检测（detection）、鉴定（identification）、定量（quantification）及其他培养特征（culture characteristics）**。

| ✅ 放 MB | ❌ 不放 MB（应放哪里） |
|---|---|
| 痰/血/尿/脓液培养的非目标菌种鉴定（`MCORGIDN`），如 *Klebsiella pneumoniae*、*Enterococcus faecalis*、`NO GROWTH` | 药物敏感性试验（MIC、抑菌圈直径 `DIAZOINH`、S/I/R 判读）→ [[MS_微生物药敏]] |
| 目标病原体或抗原检测（如流感 A/B 抗原、结核分枝杆菌 `MTB`、抗酸杆菌 `AFB`、`MTBCMPLX`） | 微生物本身分类学层级（种/型/群/亚型/参考株字典）→ [[OI_非宿主生物标识]]（`oi.xpt`，Study Reference） |
| 病毒载量/核酸定量（如 HIV-1 RNA、HCV RNA）、菌落计数（`COLONY COUNT`）、涂片半定量细胞计数（`CELL COUNT`） | 微生物耐药基因突变/核苷酸/氨基酸位点改变 → [[GF_基因组学发现]]（`gf.xpt`，v3.4 替代原 PGx `PF`） |
| 菌落特征：生长/无生长、菌落颜色、菌落形态 | 组织切片病理、H&E、免疫组化（IHC）、细胞学评分 → [[MI_显微镜发现]] |
| 革兰染色、抗酸染色（Ziehl-Neelsen）结果与半定量 | 常规临床检验（血常规、生化、凝血、体液细胞分类）→ [[LB_实验室检查]] |
| | 宿主对微生物/药物的抗体、中和抗体、免疫原性 → [[IS_免疫原性样本评估]] |
| | 样本采集/分装/浓缩/培养起止时间事件 → [[BE_生物样本事件]]；样本体积/质量 QC → [[BS_生物样本发现]]；母子样本树 → [[RELSPEC_相关样本_v3.4]] |
| | 检测仪器/试剂盒（如 NAAT 平台）元数据 → [[DI_器械标识]] |

> [!tip] 零基础速记：微生物 4 域 + 病理/免疫边界
> - **有没有、是什么菌、量多少**（培养/染色/核酸检出）→ **`MB`**
> - **这个菌怕不怕药**（MIC、抑菌圈、S/I/R）→ **`MS`**
> - **这个菌的分类学身份证**（Species/Type/Group/Subtype/Genotype）→ **`OI`**（研究参考表，无 `USUBJID`）
> - **组织切片在显微镜下什么样**（包括 IHC）→ **`MI`**
> - **人（宿主）产生的抗体** → **`IS`**

---

## 2. 数据集级元数据与物理结构（Datasets Spec 直接抄）

### 2.1 `Datasets` 表标准元数据（对齐 IG p.18 与 p.249）

| 元数据属性 | 标准取值 | 备注 |
|---|---|---|
| Dataset Name | `MB` | 域缩写大写 |
| Filename | `mb.xpt` | SAS Transport V5 文件名小写 |
| Dataset Label | `Microbiology Specimen` | IG p.18 Dataset-level Metadata；Domain 描述为 `Microbiology Specimen — Findings` |
| Class | `FINDINGS` | 发现类（Section 6.3.5.7.1） |
| Structure | `One record per microbiology specimen finding per time point per visit per subject` | 每个受试者、每次访视、每个时间点、每项微生物学发现一行 |
| Purpose | `Tabulation` | 制表数据集 |
| Repeating | `Yes` | 同一受试者可有多条记录 |
| IsReferenceData | `No` | 受试者级数据 |
| Primary Keys（IG p.18） | `STUDYID`, `USUBJID`, `MBTESTCD`, `VISITNUM`, `MBTPTREF`, `MBTPTNUM` | Natural Key 提示；业务唯一行常还需 `MBREFID`、`MBSPEC`、`MBTSTDTL`、`MBMETHOD`、`MBORRES`、`MBDTC`（实际主键必含 `MBSEQ`） |
| 是否有 `--SEQ` | **有**，`MBSEQ`（Num，Req） | 受试者内唯一 |
| 配套数据集 | `SUPPMB`、`RELREC` | 常与 [[MS_微生物药敏]]、[[BE_生物样本事件]]、[[DI_器械标识]] 联动 |
| 标准变量总数 | **47 个** | **Req 6 / Exp 5 / Perm 36**；**Char 40 / Num 7** |

### 2.2 结构关键细节

1. **纵向“一发现一行”**：同一份样本培养出 2 种菌（如 *S. pneumoniae* + *K. pneumoniae*），就是 2 条 `MCORGIDN` 记录；同一种菌又测了菌落计数/菌落形态，再拆行并用 **`MBGRPID`** 编成一组。
2. **MB 是域对（Domain Pair）的父域**：与 [[MS_微生物药敏]] 共同组成 `MB/MS` 域对（Section 2.5）；`NHOID` **严禁出现在 MB 中**（Assumption 4），MB 通过 `MBTESTCD`/`MBTEST`（目标检测）或 `MBORRES`（非目标鉴定）表达微生物。
3. **Key 的工程防撞**：IG p.18 列出的 Natural Key 只有 6 列，但当同一受试者同一访视同一时间点做了两家实验室（Ex1）、或同一样本培养出 2 种菌（Ex2）时，那 6 列并不足以唯一区分记录——Spec `Methods` 应写清实际业务区分键，且排序建议为 `USUBJID, MBDTC, MBREFID, MBGRPID, MBTESTCD, MBTSTDTL, MBSEQ`。

---

## 3. 47 个标准变量全量规范表（Variables Spec 直接抄）

### 3.1 功能分组速记导航（6 组共 47 个）

| 分组 | 数量 | 包含变量 |
|---|---|---|
| ① 标识类（Identifier） | 10 | `STUDYID`、`DOMAIN`、`USUBJID`、`FOCID`、`MBSEQ`、`MBGRPID`、`MBREFID`、`MBSPID`、`MBLNKID`、`MBLNKGRP` |
| ② 主题与分组（Topic / Synonym / Variable / Grouping） | 5 | `MBTESTCD`、`MBTEST`、`MBTSTDTL`、`MBCAT`、`MBSCAT` |
| ③ 结果类（Result / Status / Vendor / Code） | 10 | `MBORRES`、`MBORRESU`、`MBSTRESC`、`MBSTRESN`、`MBSTRESU`、`MBRESCAT`、`MBSTAT`、`MBREASND`、`MBNAM`、`MBLOINC` |
| ④ 样本与方法（Specimen / Location / Method） | 6 | `MBSPEC`、`MBSPCCND`、`MBLOC`、`MBLAT`、`MBDIR`、`MBMETHOD` |
| ⑤ 标志类（Flags） | 4 | `MBLOBXFL`、`MBBLFL`、`MBFAST`、`MBDRVFL` |
| ⑥ 时间类（Timing） | 12 | `VISITNUM`、`VISIT`、`VISITDY`、`TAETORD`、`EPOCH`、`MBDTC`、`MBDY`、`MBTPT`、`MBTPTNUM`、`MBELTM`、`MBTPTREF`、`MBRFTDTC` |

### 3.2 官方物理顺序 47 变量逐字规范表（IG p.249–251）

> 写 Excel Spec 想整列复制粘贴？直接打开：[MB_Variables_IG34.csv](../11_Spec模板库/MB_Variables_IG34.csv)（UTF-8 with BOM，Windows Excel 双击不乱码）。

| # | Variable Name | 官方 Variable Label | Type | CT / Codelist / Format¹ | Role | Core | Spec 常用 Origin | 中文释义与 CDISC Notes 要点 |
| --: | --- | --- | --- | --- | --- | --- | --- | --- |
| 1 | `STUDYID` | Study Identifier | Char | — | Identifier | **Req** | Protocol | 研究唯一编号；全库一致。 |
| 2 | `DOMAIN` | Domain Abbreviation | Char | `MB` | Identifier | **Req** | Assigned | 固定填 `"MB"`。 |
| 3 | `USUBJID` | Unique Subject Identifier | Char | — | Identifier | **Req** | Derived | 全局唯一受试者编号，必须存在于 DM。 |
| 4 | `FOCID` | Focus of Study-Specific Interest | Char | — | Identifier | Perm | CRF / Assigned | 方案特别指定的受试者/样本关注点，值本身应有语义。 |
| 5 | `MBSEQ` | Sequence Number | **Num** | — | Identifier | **Req** | Derived | 受试者内唯一序号（可为任意合法数值）。 |
| 6 | `MBGRPID` | Group ID | Char | — | Identifier | Perm | Assigned / Vendor | 本域内关联记录分组（如鉴定记录 + 菌落特征记录，见 Assumption 1.c.iii）；**不用于跨域关联**。 |
| 7 | `MBREFID` | Reference ID | Char | — | Identifier | Perm | Vendor / CRF | 内部/外部样本 ID（如培养母样本/分装管号）；关联 `BE.BEREFID`、`BS.BSREFID`、`MS.MSREFID`、`RELSPEC.REFID`。 |
| 8 | `MBSPID` | Sponsor-Defined Identifier | Char | — | Identifier | Perm | CRF / Vendor | 申办方参考编号（CRF 行号或数据库流水号）。 |
| 9 | `MBLNKID` | Link ID | Char | — | Identifier | Perm | Assigned | 跨域关联 ID（1:1 或 1:many），如连接 `GF` 或 `MS`（Ex1 `RELREC`）。 |
| 10 | `MBLNKGRP` | Link Group ID | Char | — | Identifier | Perm | Assigned | 跨域关联组 ID（多对一），如 Ex3 `RELREC` 连接 `BE.BELNKID`。 |
| 11 | `MBTESTCD` | Microbiology Test or Finding Short Name | Char | `(MBTESTCD)` | **Topic** | **Req** | Assigned / Vendor | ≤8 字符，仅字母/数字/下划线，不以数字开头。例：`MCORGIDN`、`GMNCOC`。 |
| 12 | `MBTEST` | Microbiology Test or Finding Name | Char | `(MBTEST)` | **Synonym Qualifier** | **Req** | Assigned / Vendor | ≤40 字符，检查全名。例：`Microbial Organism Identification`、`Gram Negative Cocci`、`HIV-1 RNA`。 |
| 13 | `MBTSTDTL` | Measurement, Test or Examination Detail | Char | `(MBFTSDTL)` | **Variable Qualifier** | Perm | Assigned / Vendor | 对 `MBTESTCD`/`MBTEST` 的进一步说明。例：`DETECTION`、`VIRAL LOAD`、`QUANTIFICATION`、`COLONY COUNT`。⚠️ **Role 为 Variable Qualifier**（MI 中为 Record Qualifier）。 |
| 14 | `MBCAT` | Category | Char | `*` | Grouping Qualifier | Perm | Assigned | 相关记录大类。 |
| 15 | `MBSCAT` | Subcategory | Char | `*` | Grouping Qualifier | Perm | Assigned | 对 `MBCAT` 的进一步细分。 |
| 16 | `MBORRES` | Result or Finding in Original Units | Char | — | Result Qualifier | **Exp** | Vendor / CRF | 原始结果。例：`+3 MODERATE`、`+2 FEW`、`<10`、`KLEBSIELLA PNEUMONIAE`、`STREPTOCOCCUS PNEUMONIAE`。非目标鉴定取 `Microorganism`（`C85491`）。 |
| 17 | `MBORRESU` | Original Units | Char | `(UNIT)` | Variable Qualifier | Perm | Vendor / CRF | `MBORRES` 原始单位。例：`mcg/mL`、`CFU`、`CFU/mL`。 |
| 18 | `MBSTRESC` | Result or Finding in Standard Format | Char | — | Result Qualifier | **Exp** | Derived | 标准化格式/单位字符结果。数值结果同步存 `MBSTRESN`。例：`+3 MODERATE`/`MOD` → `MODERATE`。 |
| 19 | `MBSTRESN` | Numeric Result/Finding in Standard Units | **Num** | — | Result Qualifier | Perm | Derived | 连续或数值型标准结果（从 `MBSTRESC` 复制为数值）。定性及含 `<`/`>` 的结果留空。 |
| 20 | `MBSTRESU` | Standard Units | Char | `(UNIT)` | Variable Qualifier | Perm | Derived | `MBSTRESC`/`MBSTRESN` 的标准单位。 |
| 21 | `MBRESCAT` | Result Category | Char | — | Variable Qualifier | Perm | Assigned / Vendor | 对发现结果的标准分类。 |
| 22 | `MBSTAT` | Completion Status | Char | `(ND)` | Record Qualifier | Perm | Vendor / CRF | 未做或无结果时填 `"NOT DONE"`；有结果必须为空。 |
| 23 | `MBREASND` | Reason Not Done | Char | — | Record Qualifier | Perm | Vendor / CRF | 与 `MBSTAT="NOT DONE"` 配套。例：`BROKEN EQUIPMENT`、`SUBJECT REFUSED`。 |
| 24 | `MBNAM` | Laboratory/Vendor Name | Char | — | Record Qualifier | Perm | Vendor / Assigned | 出结果的实验室/供应商名称或编号。 |
| 25 | `MBLOINC` | LOINC Code | Char | — | **Record Qualifier** | Perm | Assigned / Vendor | 主题变量的 LOINC 编码。（按 SDTMIG v3.4 官方勘误，Role 由原表 `Synonym Qualifier` 更正为 **`Record Qualifier`**。） |
| 26 | `MBSPEC` | Specimen Material Type | Char | `(SPECTYPE)` | Record Qualifier | Perm | CRF / Vendor | 样本类型。例：`SPUTUM`、`BLOOD`、`PUS`、`FLUID`。 |
| 27 | `MBSPCCND` | Specimen Condition | Char | `(SPECCOND)` | Record Qualifier | Perm | Vendor / CRF | 样本状态（自由或标准文本）。例：`CONTAMINATED`、`CONCENTRATED`。 |
| 28 | `MBLOC` | Specimen Collection Location | Char | `(LOC)` | Record Qualifier | Perm | CRF / Vendor | 采样解剖部位。例：`LUNG`、`SKIN`、`STOMACH`。 |
| 29 | `MBLAT` | Laterality | Char | `(LAT)` | Variable Qualifier | Perm | CRF / Vendor | 侧别：`RIGHT`、`LEFT`、`BILATERAL`。 |
| 30 | `MBDIR` | Directionality | Char | `(DIR)` | Variable Qualifier | Perm | CRF / Vendor | 方向：`ANTERIOR`、`LOWER`、`PROXIMAL`。 |
| 31 | `MBMETHOD` | Method of Test or Examination | Char | `(METHOD)` | Record Qualifier | **Exp** | Vendor / CRF | 检查方法。例：`GRAM STAIN`、`MICROBIAL CULTURE, LIQUID`、`QUANTITATIVE REVERSE TRANSCRIPTASE POLYMERASE CHAIN REACTION`。⚠️ **MB 中为 Exp**（MI/MS 中为 Perm）。 |
| 32 | `MBLOBXFL` | Last Observation Before Exposure Flag | Char | `(NY)` | Record Qualifier | Perm | Derived | `DM.RFXSTDTC` 之前最后一次非缺失观测（`"Y"` 或空）。 |
| 33 | `MBBLFL` | Baseline Flag | Char | `(NY)` | Record Qualifier | Perm | Derived | 基线标志（`"Y"` 或空）。仅为向后兼容保留，统计基线以 ADaM 为准。 |
| 34 | `MBFAST` | Fasting Status | Char | `(NY)` | Record Qualifier | Perm | CRF / Vendor | `"Y"`/`"N"`/`"U"` 或空。⚠️ Assumption 4 指出 `--FAST` 在 MB 中**通常不使用**，有采集才填。 |
| 35 | `MBDRVFL` | Derived Flag | Char | `(NY)` | Record Qualifier | Perm | Derived | 派生记录标志（`"Y"` 或空）。 |
| 36 | `VISITNUM` | Visit Number | **Num** | — | **Timing** | **Exp** | CRF / Derived | 访视编号（数值型，排序用）。 |
| 37 | `VISIT` | Visit Name | Char | — | **Timing** | Perm | CRF / Derived | 方案访视名。 |
| 38 | `VISITDY` | Planned Study Day of Visit | **Num** | — | **Timing** | Perm | TV / Derived | 计划访视研究日（整数）。 |
| 39 | `TAETORD` | Planned Order of Element within Arm | **Num** | — | **Timing** | Perm | Derived | 样本采集所在元素在臂内的计划顺序。 |
| 40 | `EPOCH` | Epoch | Char | `(EPOCH)` | **Timing** | Perm | Derived | 样本采集日期时间所属试验阶段。 |
| 41 | `MBDTC` | Date/Time of Collection | Char | `ISO 8601 datetime or interval` | **Timing** | **Exp** | CRF / Vendor | **样本采集**日期时间（非培养起止时间；过夜采样时为采集开始时间）。 |
| 42 | `MBDY` | Study Day of Visit/Collection/Exam | **Num** | — | **Timing** | Perm | Derived | 相对 `DM.RFSTDTC` 的研究日（整数，无第 0 天）。 |
| 43 | `MBTPT` | Planned Time Point Name | Char | — | **Timing** | Perm | Protocol / CRF | 计划时间点名。例：`Start`、`5 min post`。 |
| 44 | `MBTPTNUM` | Planned Time Point Number | **Num** | — | **Timing** | Perm | Protocol / Assigned | `MBTPT` 的数值排序版。 |
| 45 | `MBELTM` | Planned Elapsed Time from Time Point Ref | Char | `ISO 8601 duration` | **Timing** | Perm | Protocol | 相对 `MBTPTREF` 的计划经过时间。例：`-PT15M`、`PT8H`。 |
| 46 | `MBTPTREF` | Time Point Reference | Char | — | **Timing** | Perm | Protocol | 固定参考时间点名。例：`PREVIOUS DOSE`。 |
| 47 | `MBRFTDTC` | Date/Time of Reference Time Point | Char | `ISO 8601 datetime or interval` | **Timing** | Perm | CRF / Derived | `MBTPTREF` 对应的实际日期时间。 |

### 3.3 官方案例 Ex2–Ex4 实际使用、但未列入 47 变量规范表的追加变量

| Variable Name | 官方 Variable Label | Type | CT / Format | Role | Core | 出现案例与用途 |
| --- | --- | --- | --- | --- | --- | --- |
| `SPDEVID` | Sponsor Device Identifier | Char | — | Identifier | Perm | **Ex3 Row 3**：关联 [[DI_器械标识]] 域（`ABC765` = `HAIN GENOTYPE MTBDRplus`）。 |
| `MBRSLSCL`（原例表头历史拼法；实施推荐 **`MBRESSCL`**） | Result Scale | Char | `(RSLSCLRS)` | Record Qualifier | Perm | **Ex2/Ex3/Ex4**：标注结果量表（例示值 `Ord`、`Nom`、`Qn`；写正式数据时须核对当期 `(RSLSCLRS)` 提交值）。IG 3.4 原例表头印作 `MBRSLSCL`，按 SDTM v2.0 词干 `--RESSCL` 编写实施示例时请使用 **`MBRESSCL`**（交叉模型判断，非官方已公布勘误）。 |
| `MBENDTC` | End Date/Time of Collection | Char | `ISO 8601 datetime or interval` | Timing | Perm | **Ex4**：表示 8 小时过夜混合痰等时段性样本的**采集结束时间**（`MBDTC` 为采集开始时间）。 |

> ¹ 表注说明：`*` 表示可能受控术语约束；`(CODELIST)` 为 CDISC/NCI 官方代码表；`ISO 8601 ...` 为日期时间/时段格式。

---

## 4. 受控术语（CT）摘要与常用 `SUPPMB` 清单

### 4.1 `MB` 核心绑定的官方代码表

| Codelist | 绑定变量 | 典型 Submission Value / 用法说明 | 易错避坑 |
| --- | --- | --- | --- |
| `(MBTESTCD)` / `(MBTEST)` | `MBTESTCD`、`MBTEST` | 非目标鉴定：`MCORGIDN` / `Microbial Organism Identification`；目标检测/特征：`GMNCOC` / `Gram Negative Cocci`、`GMNROD` / `Gram Negative Rods`、`AFB` / `Acid-Fast Bacilli`、`MTB` / `Mycobacterium tuberculosis`、`MTBCMPLX` / `Mycobacterium Tuberculosis Complex` | 两者必须严格成对；CDISC 官方另提供 *Microbiology (MB/MS) CT Rules* 文档（`cdisc.org`）。 |
| `(MBFTSDTL)` | `MBTSTDTL` | `DETECTION`、`COLONY COUNT`、`CELL COUNT`、`VIRAL LOAD`、`QUANTIFICATION`、`COLONY COLOR`、`COLONY MORPHOLOGY` | ⚠️ 旧笔记曾标为 `*`，IG 3.4 规范表已明确绑定 **`(MBFTSDTL)`**。 |
| `Microorganism (C85491)` | `MBORRES`（非目标鉴定时） | `ENTEROCOCCUS FAECALIS`、`STREPTOCOCCUS PNEUMONIAE`、`KLEBSIELLA PNEUMONIAE`、`INFLUENZA A VIRUS SUBTYPE H1N1`、`CLONORCHIS SINENSIS` | Assumption 1b 明确指定：非目标鉴定 `MBTESTCD=MCORGIDN` 时，`MBORRES` 取自 **`C85491`**。 |
| `(UNIT)` | `MBORRESU`、`MBSTRESU` | `CFU`、`CFU/mL`、`IU/mL`、`mcg/mL` | `MBSTRESN` 有值时务必配套单位（无量纲除外）。 |
| `(SPECTYPE)` | `MBSPEC` | `SPUTUM`、`BLOOD`、`PUS`、`FLUID`、`URINE` | 不要填中文“痰”或缩写。 |
| `(SPECCOND)` | `MBSPCCND` | `CONTAMINATED`、`CONCENTRATED` | 培养污染同时可用 `SUPPMB.MBCNMIND` 标记（见 Ex4）。 |
| `(LOC)` / `(LAT)` / `(DIR)` | `MBLOC`、`MBLAT`、`MBDIR` | `LUNG`、`SKIN`、`STOMACH`；`LEFT`/`RIGHT`/`BILATERAL`；`ANTERIOR`/`LOWER`/`PROXIMAL` | 采集部位 ≠ 样本类型。 |
| `(METHOD)` | `MBMETHOD` | `GRAM STAIN`、`MICROBIAL CULTURE, LIQUID`、`MICROBIAL CULTURE, SOLID`、`ZIEHL NEELSEN ACID FAST STAIN`、`NUCLEIC ACID AMPLIFICATION TEST`、`QUANTITATIVE REVERSE TRANSCRIPTASE POLYMERASE CHAIN REACTION` | 注意 `MBMETHOD` 在 MB 为 **Exp**。 |
| `(ND)` | `MBSTAT` | `NOT DONE` 或空 | 有结果必须为空。 |
| `(NY)` | `MBLOBXFL`、`MBBLFL`、`MBDRVFL`、`MBFAST` | 标志列仅 `Y`/空；`MBFAST` 可为 `Y`/`N`/`U`/空 | 勿在标志列填 `N`。 |
| `(EPOCH)` | `EPOCH` | `SCREENING`、`TREATMENT`、`FOLLOW-UP` 等 | 按采集时间匹配 `SE`。 |

### 4.2 官方案例 Ex2–Ex4 中的标准 `SUPPMB` 限定词清单

| `QNAM` | `QLABEL` | 推荐 `IDVAR` | 示例 `QVAL` | `QORIG` | 出处案例 |
| --- | --- | --- | --- | --- | --- |
| `MBQSCAL` | `Quantification Scale` | `MBSEQ`（或 `MBTSTDTL`） | `CDC semi-quantitative score for gram staining` / `Smear Quantification: ...` | `Collected` | Ex2 / Ex3 |
| `MBMICERT` | `Microbial Identification Certainty` | `MBSEQ` | `DEFINITIVE`（基因分型）/ `PRESUMPTIVE`（仅培养） | `Collected` | Ex3 |
| `MBMEDTYP` | `Medium Type` | `MBREFID` | `MIDDLEBROOK 7H10 AGAR` | `Collected` | Ex3 |
| `MBDILFCT` | `Dilution Factor` | `MBSEQ` | `10^-2`（稀释倍数，用于回算标准 `CFU/mL`） | `Collected` | Ex3 |
| `MBCNMIND` | `Culture Contamination Indicator` | `MBSEQ` | `Y`（培养污染但仍报告结果时标识） | `Collected` | Ex4 |

---

## 5. IG 3.4 官方 Assumptions 逐条全量精讲（PDF p.251–252）

| 编号 | 主题 | 官方规则核心内容与 Spec 落地要求 |
| --- | --- | --- |
| **1a** | 目标病原体/抗原检测（Targeted） | 当检测针对特定生物、菌群或抗原时：**`MBTEST`** 填被检目标名称；**`MBTSTDTL = "DETECTION"`**；结果一般为 `"PRESENT"`/`"ABSENT"`、`"POSITIVE"`/`"NEGATIVE"` 或 `"INDETERMINATE"`。若检测可区分 2 种以上相近生物（如 `Influenza A/B Antigen`），结果可填具体检出名（如 `"INFLUENZA A ANTIGEN"`）。 |
| **1b** | 非目标鉴定（Non-targeted） | 如普通培养皿（不限定单一目标）：**`MBTESTCD = "MCORGIDN"`**、**`MBTEST = "Microbial Organism Identification"`**；`MBORRES` 填检出微生物名，取值来自 **Microorganism Codelist (`C85491`)**（无生长填 `NO GROWTH`）。 |
| **1c** | 培养特征（Culture Characteristics） | 覆盖生长/无生长、菌落定量、菌落颜色、菌落形态等（**不含药敏**，药敏进 [[MS_微生物药敏]]）：<br>• **i.** `MBTESTCD`/`MBTEST` 填被描述的生物或菌群名；<br>• **ii.** `MBTSTDTL` 填特征名（如 `"COLONY COUNT"`、`"VIRAL LOAD"`）；<br>• **iii.** 用 **`MBGRPID`** 把特征记录与对应的鉴定记录编为一组；<br>• **iv.** 详见 CDISC 官方 *Controlled Terminology Rules for Microbiology (MB/MS)*。 |
| **2** | `MBDTC` 语义 | **`MBDTC` 始终表示样本采集日期（time of specimen collection）**，而非接种、孵育或出报告日期。 |
| **3** | 培养起止时间与 `BE` 关联 | 若样本经过培养，培养开始（接种）和结束（判读）日期分别放入 [[BE_生物样本事件]] 的 **`BESTDTC`** 与 **`BEENDTC`**；`--REFID` 表示在 BE 中最初分配的样本 ID：<br>• **a.** 通过 **`MBREFID` ↔ `BEREFID`** 连接培养日期；<br>• **b.** 同一样本关联多项事件与检测时，为避免多对多合并，须补充使用 **`--LNKID` / `--LNKGRP`**（见 Ex3 `RELREC`）。 |
| **4** | **禁 `NHOID`** 与通常不用的限定词 | **`NHOID` 严禁用于 MB 域**（它只用于 [[MS_微生物药敏]]、[[OI_非宿主生物标识]] 等域）。此外通常不在 MB 使用：`--MODIFY`、`--BODSYS`、`--FAST`、`--TOX`、`--TOXGR`、`--SEV`（注意规范表仍保留 `MBFAST` 为 Perm，无相关需求不填）。 |

> [!warning] IG 3.4 原文 `MB` 案例 4 处已知笔误/勘误（写 Spec 勿照抄！）
> 1. **Ex2 `suppbe.xpt` / `suppmb.xpt`（PDF p.258）**：`USUBJID` 误印为 `ABC-01-101`，与主表 `be.xpt`/`mb.xpt` 的 `ABC-001-001` 不一致。
> 2. **Ex3 `suppmb.xpt`（PDF p.262）**：行号跳印为 `1, 2, 3, 4, 7, 8`（缺失 5、6）。
> 3. **Ex4 `mb.xpt` 表头（PDF p.263）**：`MBGRPID` 误拼为 `MBGPRID`；`MBSTRESN` 误拼为 `MBTRESN`（正确列名均为标准名）。
> 4. **Ex1 联动 `ms.xpt`（PDF p.257）**：`MSDTC` 写成 `2005-06-19T08:00`，与父表 `MBDTC = 2005-07-21T08:00` 不一致。

---

## 6. 核心难点深度剖析

### 6.1 三种 `MBTESTCD` / `MBTEST` / `MBTSTDTL` 建模模式（一表分清）

| 场景 | `MBTESTCD` / `MBTEST` 填什么 | `MBTSTDTL` 填什么 | `MBORRES` 填什么 | 需用 `MBGRPID` 吗 |
| --- | --- | --- | --- | --- |
| **① 非目标鉴定**（培养皿长什么报什么） | 固定 `MCORGIDN` / `Microbial Organism Identification` | 通常**留空** | 菌名（取 `C85491`）或 `NO GROWTH` | 可与同菌特征行编组 |
| **② 目标检测**（点名查某菌/某病毒/抗原） | 被检目标名（如 `MTB`、`AFB`、`GMNCOC`） | 固定 **`DETECTION`** | `PRESENT`/`ABSENT`、`POSITIVE`/`NEGATIVE` 或具体型别 | 可与该目标的定量/计数行编组 |
| **③ 定量 / 培养特征**（病毒载量/菌落计数/涂片等级） | 被描述的目标/菌名（如 `MTB`、`GMNCOC`、`HCRNA`） | 特征名（如 `COLONY COUNT`、`CELL COUNT`、`VIRAL LOAD`） | 原始值（如 `147`、`2+`、`1250000`） | **强烈建议**与对应鉴定/检测行同 `MBGRPID` |

### 6.2 `MB` 与 `MS` 跨域关联策略对比（v3.2 → v3.3/v3.4 演进）

| 关联方式 | 适用情形 | 注意事项 |
| --- | --- | --- |
| **`MBREFID` = `MSREFID`** + 样本采集时间一致 | 最常用的样本级对齐键 | 一管样本同时做多份检测时可能产生多对多（many-to-many），详见 Ex3 |
| **`RELREC` + `MBLNKID` / `MSLNKGRP`**（Ex1） | 需要把某次 MB 鉴定行（`ONE`）精确连到多条 MS 药敏行（`MANY`） | **标准推荐方式**，不占用 `MBGRPID` |
| **`RELREC` + `MBLNKGRP` / `BELNKID`**（Ex3） | 把 BE 的培养起止时间（`ONE`）连到 MB 培养的多条结果行（`MANY`） | 避免同管母样本在 BE/BS/MB/MS 之间多对多笛卡尔积 |
| **`MBGRPID` = `MSGRPID`**（v3.2 旧习惯） | 仅旧项目兼容 | **自 v3.3 起不再推荐用 `--GRPID` 跨域关联**；`--GRPID` 仅限域内编组 |
| **`MB.MBORRES` ↔ `MS.NHOID`** | 理解菌种对应关系 | `MB` **严禁**建 `NHOID`；`MS.NHOID` 由申办方按检出菌名稳定命名，并可在 [[OI_非宿主生物标识]] 定义分类学 |

---

## 7. IG 3.4 官方 4 个 Examples 全量精编（含联动表，PDF p.256–263）

### Example 1：中心+当地双实验室鉴定 *Enterococcus faecalis* + `RELREC` 连 MS〔p.256–257〕

**`mb.xpt`**（关键列）：两家实验室各自独立报告同一份皮肤体液样本（`SPEC01`），各赋不同 `MBLNKID` 以便与 MS 联动。

| MBSEQ | MBREFID | MBLNKID | MBTESTCD | MBTEST | MBORRES | MBSTRESC | MBNAM | MBSPEC | MBLOC | MBMETHOD | VISITNUM | MBDTC |
| ---: | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | ---: | --- |
| 1 | `SPEC01` | `1` | `MCORGIDN` | Microbial Organism Identification | `ENTEROCOCCUS FAECALIS` | `ENTEROCOCCUS FAECALIS` | `CENTRAL LAB ABC` | `FLUID` | `SKIN` | `MICROBIAL CULTURE, SOLID` | 1 | `2005-07-21T08:00` |
| 2 | `SPEC01` | `2` | `MCORGIDN` | Microbial Organism Identification | `ENTEROCOCCUS FAECALIS` | `ENTEROCOCCUS FAECALIS` | `LOCAL LAB XYZ` | `FLUID` | `SKIN` | `MICROBIAL CULTURE, SOLID` | 1 | `2005-07-21T08:00` |

**`relrec.xpt`**：把 `MB.MBLNKID`（`ONE`）连到 `MS.MSLNKGRP`（`MANY`）（对应 MS 行见 [[MS_微生物药敏]] Example 1）。

| STUDYID | RDOMAIN | USUBJID | IDVAR | IDVARVAL | RELTYPE | RELID |
| --- | --- | --- | --- | --- | --- | --- |
| ABC | `MB` | | `MBLNKID` | | `ONE` | `A` |
| ABC | `MS` | | `MSLNKGRP` | | `MANY` | `A` |

### Example 2：3 次访视痰培养追踪清除 + `BE`/`SUPPBE`/`SUPPMB`〔p.257–259〕

受试者 `ABC-001-001` 在 3 次访视留痰（`SP01`–`SP03`，采集事件见 `BE`），演示革兰染色检测+半定量与培养菌株随访清除（至 `NO GROWTH`）。

> **样本关联核查**　原例 pp.258–259 中，`SP03` 在 MB 培养为 `NO GROWTH`，MS 第 9–10 行却列有该样本的肺炎克雷伯菌药敏。保留原例供对照，实际建库须复核样本号和菌株来源。

**`mb.xpt`**（关键列，均 `MBLOC=LUNG`）：

| MBSEQ | MBREFID | MBTESTCD | MBTEST | MBTSTDTL | MBORRES | MBRSLSCL¹ | MBSTRESC | MBMETHOD | VISITNUM | MBDTC |
| ---: | --- | --- | --- | --- | --- | --- | --- | --- | ---: | --- |
| 1 | `SP01` | `GMNCOC` | Gram Negative Cocci | `DETECTION` | `PRESENT` | `Ord` | `PRESENT` | `GRAM STAIN` | 1 | `2005-06-19T08:00` |
| 2 | `SP01` | `GMNCOC` | Gram Negative Cocci | `CELL COUNT` | `2+` | `Ord` | `FEW` | `GRAM STAIN` | 1 | `2005-06-19T08:00` |
| 3 | `SP01` | `GMNROD` | Gram Negative Rods | `DETECTION` | `PRESENT` | `Ord` | `PRESENT` | `GRAM STAIN` | 1 | `2005-06-19T08:00` |
| 4 | `SP01` | `GMNROD` | Gram Negative Rods | `CELL COUNT` | `2+` | `Ord` | `FEW` | `GRAM STAIN` | 1 | `2005-06-19T08:00` |
| 5 | `SP01` | `MCORGIDN` | Microbial Organism Identification | | `STREPTOCOCCUS PNEUMONIAE` | `Nom` | `STREPTOCOCCUS PNEUMONIAE` | `MICROBIAL CULTURE, SOLID` | 1 | `2005-06-19T08:00` |
| 6 | `SP01` | `MCORGIDN` | Microbial Organism Identification | | `KLEBSIELLA PNEUMONIAE` | `Nom` | `KLEBSIELLA PNEUMONIAE` | `MICROBIAL CULTURE, SOLID` | 1 | `2005-06-19T08:00` |
| 7 | `SP02` | `MCORGIDN` | Microbial Organism Identification | | `KLEBSIELLA PNEUMONIAE` | `Nom` | `KLEBSIELLA PNEUMONIAE` | `MICROBIAL CULTURE, SOLID` | 2 | `2005-06-26T08:00` |
| 8 | `SP03` | `MCORGIDN` | Microbial Organism Identification | | `NO GROWTH` | `Nom` | `NO GROWTH` | `MICROBIAL CULTURE, SOLID` | 3 | `2005-07-06T08:00` |

*¹ 例表注：Ex2–Ex4 原文表头印作 `MBRSLSCL`（历史拼法），实施示例推荐按 SDTM v2.0 词干 `--RESSCL` 命名为 `MBRESSCL`（Role = `Record Qualifier`，词表 `(RSLSCLRS)`）。*

*要点*：`2+` 在 `MBSTRESC` 标准化解码为 `FEW`，所用量表记录在 `SUPPMB`（`QNAM=MBQSCAL`）。配套 MS 药敏见 [[MS_微生物药敏]] Example 2。

### Example 3：结核全链路（`BE` + `BS` + `RELSPEC` + `MB` + `MS` + `DI` + `RELREC`）〔p.259–263〕

疑似结核患儿一次胃液抽吸（母样本 `100`，20 mL）分装为 5 个子管（`100.1`–`100.5`，每管 4 mL，在 [[RELSPEC_相关样本_v3.4]] 定义 `PARENT=100, LEVEL=2`）。`100.1` 做浓缩与抗酸染色，`100.2` 用 NAAT（`SPDEVID=ABC765`）做分型与基因药敏，`100.3` 做固体培养，`100.4`/`100.5` 做表型药敏（见 [[MS_微生物药敏]] Example 3）。

**`mb.xpt`**（受试者 `ABC-01-101`，`MBLOC=STOMACH`，`VISITNUM=1`，`MBDTC=2011-01-17T06:00`）：

| MBSEQ | SPDEVID | MBGRPID | MBLNKGRP | MBREFID | MBTESTCD | MBTSTDTL | MBORRES | MBORRESU | MBRSLSCL¹ | MBSTRESC | MBSTRESN | MBSTRESU | MBSPCCND | MBMETHOD |
| ---: | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | ---: | --- | --- | --- |
| 1 | | `1` | | `100.1` | `AFB` | `DETECTION` | `PRESENT` | | `Ord` | `PRESENT` | | | `CONCENTRATED` | `ZIEHL NEELSEN ACID FAST STAIN` |
| 2 | | `1` | | `100.1` | `AFB` | `CELL COUNT` | `3+` | | `Ord` | `3+` | | | `CONCENTRATED` | `ZIEHL NEELSEN ACID FAST STAIN` |
| 3 | `ABC765` | | | `100.2` | `MTBCMPLX` | `DETECTION` | `PRESENT` | | `Ord` | `PRESENT` | | | | `NUCLEIC ACID AMPLIFICATION TEST` |
| 4 | | `2` | `1` | `100.3` | `MTB` | `DETECTION` | `PRESENT` | | `Ord` | `PRESENT` | | | | `MICROBIAL CULTURE, SOLID` |
| 5 | | `2` | `1` | `100.3` | `MTB` | `COLONY COUNT` | `147` | `CFU` | `Qn` | `14700` | 14700 | `CFU/mL` | | `MICROBIAL CULTURE, SOLID` |
| 6 | | `2` | `1` | `100.3` | `MTB` | `COLONY COUNT` | `2+` | | `Ord` | `2+` | | | | `MICROBIAL CULTURE, SOLID` |

*要点解读*：
- 行 5 **稀释倍数回算**：平板实际数到 `147 CFU`，因样液经过 `10^-2`（1/100）稀释（记入 `SUPPMB.MBDILFCT`），故标准结果 `MBSTRESC`/`MBSTRESN` = `14700`、`MBSTRESU` = `CFU/mL`！
- 行 3（NAAT）确证程度 `SUPPMB.MBMICERT = DEFINITIVE`；行 4（固体培养）为 `PRESUMPTIVE`。
- **`relrec.xpt` 三组关系**：`A`（`BE.BELNKID` `ONE` ↔ `MB.MBLNKGRP` `MANY`）；`B`（`BE.BELNKID` `ONE` ↔ `MS.MSLNKID` `ONE`）；`C`（`MB.MBREFID` `ONE` ↔ `MS.MSREFID` `MANY`）。

### Example 4：污染培养上报与过夜 8 小时混合痰采集〔p.263〕

演示两个特殊场景：① 培养受污染但申办方决定仍上报时，用 `SUPPMB.MBCNMIND = Y` 标注；② 过夜 8 小时混合痰用 `MBDTC`（开始）+ `MBENDTC`（结束）（注：已修正原文表头 `MBGPRID`/`MBTRESN` 笔误）。

| MBSEQ | MBREFID | MBGRPID | MBTESTCD | MBTSTDTL | MBORRES | MBORRESU | MBRSLSCL¹ | MBSTRESC | MBSTRESN | MBSTRESU | MBSPEC | MBLOC | MBDTC | MBENDTC |
| ---: | --- | --- | --- | --- | --- | --- | --- | --- | ---: | --- | --- | --- | --- | --- |
| 1 | `600` | `1` | `MTB` | `DETECTION` | `PRESENT` | | `Ord` | `PRESENT` | | | `SPUTUM` | `LUNG` | `2011-03-01T22:00` | `2011-03-02T06:00` |
| 2 | `600` | `1` | `MTB` | `COLONY COUNT` | `87` | `CFU/mL` | `Qn` | `87` | 87 | `CFU/mL` | `SPUTUM` | `LUNG` | `2011-03-01T22:00` | `2011-03-02T06:00` |

---

## 8. Spec 撰写与 SAS 编程派生实战手册

### 8.1 MB Spec 5 张表必检清单

| 工作表 | 必检项 |
| --- | --- |
| **`Datasets`** | `MB` / `Microbiology Specimen` / `FINDINGS` / `Tabulation` / 结构与 Key 对齐 Section 6.3.5.7.1。 |
| **`Variables`** | 严格按 47 列顺序（`MBTSTDTL` Role = `Variable Qualifier`，CT = `(MBFTSDTL)`；`MBMETHOD` 与 `MBDTC` 为 `Exp`；`MBLOINC` Role = `Record Qualifier`（勘误）；**严禁出现 `NHOID`**，而 `--MODIFY`/`--FAST` 等属于“通常不用”而非禁止）。研究未包含 `Exp` 项时保留空列并说明，`Perm` 依研究包含情况决定；按需追加 `SPDEVID`/`MBRESSCL`（原例表头印作 `MBRSLSCL`）/`MBENDTC`（须服从域假设）。 |
| **`Methods`** | 写明目标/非目标 `MBTESTCD` 映射表、稀释倍数回算 `MBSTRESN` 规则、`MBGRPID` 编组键、与 `BE`/`MS` 的关联键（`MBREFID`、`MBLNKID`/`MBLNKGRP`）、`MBLOBXFL` 分组键、`MBDY` 公式。 |
| **`CodeLists`** | 锁定 `(MBTESTCD)`、`(MBTEST)`、`(MBFTSDTL)`、`Microorganism (C85491)`、`(UNIT)`、`(SPECTYPE)`、`(METHOD)` 等版本；特别说明 `C85491` 用于非目标鉴定 `MBORRES`。 |
| **`ValueLevel`** | 对 `MBTESTCD` / `MBTSTDTL` 分离定量（如 `COLONY COUNT`/`VIRAL LOAD`）与定性（`DETECTION`）的结果类型、单位和长度。 |

### 8.2 SAS 派生核心模板

```sas
data mb_pre;
    length mbstresc $200 mbstresu $40 mbstat $8 mbreasnd $200;
    set raw_mb;
    call missing(mbdy);
    /* 1. MB 结果标准化：严格区分数值、带符号字符（<10）与定性结果 */
    if not missing(mborres) then do;
        mbstat = "";
        mbreasnd = "";
        mbstresc = strip(upcase(mborres));
        /* 半定量/同义词标准化示例 */
        if mbtestcd = "GMNCOC" and mbtstdtl = "CELL COUNT" then do;
            if mbstresc in ("+3 MODERATE", "MOD", "MODERATE") then mbstresc = "MODERATE";
            else if mbstresc in ("2+", "+2 FEW", "FEW") then mbstresc = "FEW";
        end;
        /* 稀释倍数回算示例（若存在稀释因子变量 dil_factor 如 0.01） */
        if not missing(input(mbstresc, ?? best.)) and indexc(mbstresc, "<>=") = 0 then do;
            if not missing(dil_factor) and dil_factor > 0 then do;
                mbstresn = input(mbstresc, best.) / dil_factor;
                mbstresc = strip(put(mbstresn, best.));
                mbstresu = "CFU/mL";
            end;
            else do;
                mbstresn = input(mbstresc, best.);
                mbstresu = mborresu;
            end;
        end;
        else if indexc(mbstresc, "<>=") > 0 then do;
            /* 如 <10 CFU/mL：保留字符结果中的比较符和适用单位，不编造数值标准结果 */
            call missing(mbstresn);
            mbstresu = mborresu;
        end;
        else do;
            call missing(mbstresn);
            mbstresu = "";
        end;
    end;
    else do;
        /* 仅在有明确未做证据（上游已标 NOT DONE 或未做标志 _not_done=1）时写入 MBSTAT="NOT DONE"，
           不因结果为空自动补建未做记录；已有明确原因才填 MBREASND */
        if upcase(strip(mbstat)) = "NOT DONE" or _not_done = 1 then do;
            mbstat = "NOT DONE";
            call missing(mborresu, mbstresc, mbstresn, mbstresu);
        end;
        else do;
            call missing(mbstat, mbreasnd, mbstresc, mbstresn, mbstresu);
        end;
    end;

    /* 2. MBDY 计算（无第 0 天，部分日期留空） */
    if index(strip(mbdtc), '/') = 0 and prxmatch('/^\d{4}-\d{2}-\d{2}(T\d{2}(:\d{2}(:\d{2}(\.\d+)?)?)?(Z|[+-]\d{2}:\d{2})?)?$/', strip(mbdtc)) and index(strip(rfstdtc), '/') = 0 and prxmatch('/^\d{4}-\d{2}-\d{2}(T\d{2}(:\d{2}(:\d{2}(\.\d+)?)?)?(Z|[+-]\d{2}:\d{2})?)?$/', strip(rfstdtc)) then do;
        _mbdt = input(substr(strip(mbdtc), 1, 10), ?? yymmdd10.);
        _rfdt = input(substr(strip(rfstdtc), 1, 10), ?? yymmdd10.);
        if not missing(_mbdt) and not missing(_rfdt) then
            mbdy = _mbdt - _rfdt + (_mbdt >= _rfdt);
    end;
    drop _mbdt _rfdt;
run;

/* 3. 排序与生成 MBSEQ（保证受试者内唯一） */
proc sort data=mb_pre;
    by studyid usubjid mbdtc mbrefid mbgrpid mbtestcd mbtstdtl mbmethod mborres;
run;
data mb;
    set mb_pre;
    by studyid usubjid;
    if first.usubjid then mbseq = 0;
    mbseq + 1;
run;
```

---

## 9. 与其他域的跨表一致性勾稽矩阵

| 关联域 | 关键勾稽规则（QC 必查） |
| --- | --- |
| [[DM_人口学]] | `USUBJID` ∈ `DM.USUBJID`；`MBDY` 基于 `DM.RFSTDTC`（无 0）；`MBLOBXFL` 基于 `DM.RFXSTDTC`。 |
| [[MS_微生物药敏]] | 每个 `MS` 药敏记录原则上应对应 `MB` 中检出的病原体（同 `USUBJID`、`MBREFID=MSREFID`、`MBDTC=MSDTC`；如使用 `RELREC`，核查 `MBLNKID`/`MSLNKGRP` 一致且无断链）。 |
| [[OI_非宿主生物标识]] | 若项目提交 `OI`，`MB` 非目标鉴定检出菌与 `MS.NHOID` 在分类学上须无矛盾（但 `MB` 本身**不得**含 `NHOID` 列）。 |
| [[BE_生物样本事件]] | `MB.MBREFID` 须存在于 `BE.BEREFID`；`MBDTC` = 对应采集事件 `BE.BEDTC`；培养起止时间在 `BE.BESTDTC`/`BEENDTC`，通过 `RELREC`（`BELNKID` ↔ `MBLNKGRP`）连接。 |
| [[BS_生物样本发现]] | 同一样本（`MBREFID = BSREFID`）的样本类型、部位及采集日期需一致。 |
| [[RELSPEC_相关样本_v3.4]] | `MB.MBREFID` 若指向子样本（`LEVEL ≥ 2`），须能在 `RELSPEC.REFID` 追溯到 `LEVEL = 1` 母样本。 |
| [[DI_器械标识]] | 若使用 `SPDEVID`（如 Ex3 NAAT 仪器），该值须存在于 `DI.SPDEVID`。 |
| [[GF_基因组学发现]] | 微生物基因分型/耐药突变检测进 `GF`，需与原培养 `MB` 关联时通过 `MBLNKID` + `RELREC`。 |
| [[MI_显微镜发现]] / [[LB_实验室检查]] / [[IS_免疫原性样本评估]] | 确认无错域：组织病理/IHC → `MI`；血/尿常规生化 → `LB`；宿主抗体 → `IS`。 |
| [[SUPP_补充限定]] | `SUPPMB` 的 `RDOMAIN='MB'`、`IDVAR`（如 `MBSEQ`/`MBREFID`）及 `IDVARVAL` 均须在 `MB` 中精确命中。 |

---

## 10. 常见错误清单 + Pinnacle 21 核查对照与 cSDRG 说明模板

### 10.1 高频错误快速自查表

| 类别 | 典型错误 | 正确做法 |
| --- | --- | --- |
| **错域** | 把 MIC、S/I/R 放进 MB；把 IHC/病理放进 MB | 药敏 → `MS`；组织病理/IHC → `MI` |
| **禁止变量** | 在 MB 中自建 **`NHOID`** 或 `MBNHOID` | Assumption 4 明令禁止 `NHOID` 用于 MB |
| **主题/CT** | 非目标鉴定没用 `MCORGIDN`；`MBTSTDTL` 未对齐 `(MBFTSDTL)` | 非目标鉴定固定 `MCORGIDN` + `C85491`；`MBTSTDTL` 用 `(MBFTSDTL)` |
| **角色/Core** | `MBTSTDTL` Role 误抄 MI（`Record Qualifier`）；`MBMETHOD` 写成 Perm | MB 中 `MBTSTDTL` 为 **`Variable Qualifier`**，`MBMETHOD` 为 **`Exp`** |
| **结果** | `<10` 或 `POSITIVE` 强转数值进 `MBSTRESN`；稀释计数未换算标准单位 | 含 `<`/`>` 留空 `MBSTRESN`；稀释计数回算后 `MBSTRESU` 对齐 |
| **状态** | `MBSTAT='NOT DONE'` 同时 `MBORRES` 有值，或无结果却漏填 `MBSTAT` | 严格互斥 |
| **时间** | `MBDTC` 填成培养判读日/出报告日；`MBDY` 出现 `0` | `MBDTC` 只填采集时间；培养起止进 `BE` |
| **关联** | 用 `MBGRPID` 跨表连接 `MS` | 用 `MBREFID`/`MBLNKID`/`MBLNKGRP` + `RELREC` |

### 10.2 高频 Pinnacle 21 提示与 cSDRG 话术

| P21 提示方向（参考 ID） | 常见原因 | 处理与 cSDRG 说明模板 |
| --- | --- | --- |
| `SD0002` / `SD0057`（不在规范表中的变量） | 添加了 `NHOID`（真错）；或添加了 `SPDEVID`/`MBRESSCL`（原例表头印作 `MBRSLSCL`）/`MBENDTC`（合法追加） | `NHOID` **必删**；若使用 Ex2–Ex4 示范的 Findings 类变量（如 `MBRESSCL`、`SPDEVID`、`MBENDTC`），在 cSDRG 说明：*"Per SDTMIG v3.4 Section 6.3.5.7.3 Examples and SDTM v2.0 Findings class, [SPDEVID/MBRESSCL/MBENDTC] was included."*（注：原例表头印作 `MBRSLSCL`，实施推荐 `MBRESSCL`。） |
| `SD0063`（Role/Label/Core 不符） | `MBTSTDTL` Role 错写或 `MBMETHOD` Core 错写 | 对照第 3.2 节逐字修正 |
| `CT2002`（可扩展码表术语检查：`C85491`/`(MBFTSDTL)`；具体规则号与级别以目标 P21 规则库为准） | `MBORRES` 非目标鉴定菌名不在 `C85491`，或 `(MBFTSDTL)` 拼写偏差 | 优先映射到 `C85491` / `(MBFTSDTL)`；若为可扩展词表新增合理微生物名，核查 CT 版本并在 cSDRG 说明 |
| `SD1077`（`MBSTAT` 与结果矛盾） | `NOT DONE` 记录存在非空结果 | **真错，必改** |
| `RELREC` 引用完整性检查点（悬空引用；具体规则号以目标 P21 规则库为准） | `MBLNKID`/`MBREFID` 在目标域找不到 | 核查 `MB`/`MS`/`BE`/`RELREC` 键一致性 |

---

## 11. SDTMIG v3.4 vs v3.3 差异清单（对照 Appendix E）

> **Appendix E 说明**：SDTMIG v3.4 Appendix E 未单独列出 Section 6.3.5.7（MB/MS）的专属变更条目，MB 的 47 变量结构与 v3.3 保持稳定；但受全书级修订（p.452, p.456–457）影响，须注意以下要点：

| 变更项 | SDTMIG v3.3 | SDTMIG v3.4 | Spec 升级动作 |
| --- | --- | --- | --- |
| **章节归类** | Findings 独立小节 | 归入新增 **Section 6.3.5 Specimen-based Findings Domains**（配通用规范 6.3.5.1） | 更新 Spec 引用章节号 |
| **ISO 8601 粒度** | 笼统写 `ISO 8601` | 细化为 `ISO 8601 datetime or interval`、`ISO 8601 duration` | 同步更新 Variables Spec 格式列 |
| **域级版本号** | 曾带 domain version | 全书移除域级版本号（见 Section 2.5） | `TS` 仅声明 `SDTIGVER=3.4`、`SDTMVER=2.0` |
| **基因分型/突变域引用** | 原引 PGx `PF` | v3.4 新增 **`GF` (Genomic Findings)** 替代 `PF`（见 [[GF_基因组学发现]]） | 关联耐药突变/基因分型时统一指向 `GF` |
| **样本事件/发现/谱系域** | 引用独立 SDTMIG-PGx | **`BE`、`BS`、`RELSPEC`** 已正式并入 SDTMIG v3.4 | Ex3 全链路示例域现均属 SDTMIG v3.4 标准域 |
| **变量清单与 `MBGRPID`** | 47 变量，`MBGRPID` 为 Perm | 47 变量不变，`MBGRPID` 仍为 Perm（不用于跨域连接） | 复核 `(MBTESTCD)`/`(MBTEST)`/`(MBFTSDTL)`/`C85491` 当期 CT 版本 |

项目级全库版本差异见 [[10_版本差异_v3.3与v3.4]]。

---

## 12. 原文页码速查与进阶自测题

### 12.1 原文页码速查（`SDTMIG_v3.4.pdf`）

| 内容 | PDF 页码 |
| --- | --- |
| Dataset-level Metadata 总表（含 `MB`/`MI`/`MS` Structure & Keys） | 18 |
| 6.3.5.1 Generic Specimen-based Lab Findings 通用规范表 | 194–196 |
| 6.3.5.7 Microbiology Domains 导言 & 6.3.5.7.1 MB Specification（47 变量） | 248–251 |
| MB Assumptions 1–4（目标/非目标/培养特征/`MBDTC`/`BE`/禁 `NHOID`） | 251–252 |
| 6.3.5.7.3 Example 1（双实验室鉴定 + `RELREC` 连 MS） | 256–257 |
| Example 2（3 访视痰培养清除 + `BE`/`SUPPBE`/`SUPPMB`） | 257–259 |
| Example 3（结核全链路 `BE`/`BS`/`RELSPEC`/`MB`/`MS`/`DI`/`RELREC`） | 259–263 |
| Example 4（污染培养 `MBCNMIND` + 过夜混合痰 `MBENDTC`） | 263 |
| Appendix E 修订历史（通用条款 & Section 6.3.5 新增） | 452, 456 |

### 12.2 进阶自测题（7 题，点击展开答案）

> [!question]- 题 1：能否在 `mb.xpt` 中添加 `NHOID` 来标识菌种，以便和 `ms.xpt` 直接合并？
> **严禁。** IG 3.4 MB Assumption 4 明确规定：*"The variable NHOID is not allowed for use in the MB domain."* `NHOID` 只能用于 [[MS_微生物药敏]]、[[OI_非宿主生物标识]] 等允许它的域。MB↔MS 关联应使用 `MBREFID`/`MSREFID`、`MBLNKID`/`MSLNKGRP`（+ `RELREC`）等。

> [!question]- 题 2：同样是 `MCORGIDN` 培养和 `Influenza A/B` 检测，`MBTESTCD`/`MBTEST`/`MBTSTDTL` 和 `MBORRES` 怎么填？
> **非目标鉴定**（普通培养）：`MBTESTCD="MCORGIDN"`、`MBTEST="Microbial Organism Identification"`、`MBTSTDTL` 空，`MBORRES` 填检出菌名（取 `C85491`，无生长填 `NO GROWTH`）。**目标检测**：`MBTEST` 填目标生物/抗原名（如 `Influenza A/B Antigen`），`MBTSTDTL="DETECTION"`，`MBORRES` 填 `PRESENT`/`ABSENT`、`POSITIVE`/`NEGATIVE` 或区分出的具体型别。

> [!question]- 题 3：`MB` 中 `MBTSTDTL` 的 Role 是什么？它和 `MI` 中 `MITSTDTL` 有何区别？
> 在 **MB** 中，`MBTSTDTL` 的 Role 是 **`Variable Qualifier`**（CT 为 `(MBFTSDTL)`）；而在 **MI** 中，`MITSTDTL` 的 Role 是 **`Record Qualifier`**（CT 为 `(MIFTSDTL)`）。写 Define-XML 时严禁互抄。

> [!question]- 题 4：样本于 `2024-03-01` 采集，`2024-03-02` 接种培养，`2024-03-05` 出结果。`MBDTC` 填哪个日期？培养起止日期放哪里？
> `MBDTC` **必须填样本采集日期 `2024-03-01`**（Assumption 2）。接种与判读日期放入 [[BE_生物样本事件]] 的 `BESTDTC`（`2024-03-02`）与 `BEENDTC`（`2024-03-05`），通过 `MBREFID=BEREFID`（或 `RELREC` `BELNKID`↔`MBLNKGRP`）关联。

> [!question]- 题 5：平板稀释 `10^-2` 后计数到 `147 CFU`，`MBORRES` 和 `MBSTRESN` 怎么填？稀释倍数放哪里？
> 按 IG 3.4 Example 3 Row 5：`MBORRES="147"`、`MBORRESU="CFU"`；回算后 `MBSTRESC="14700"`、`MBSTRESN=14700`、`MBSTRESU="CFU/mL"`；稀释倍数写入 `SUPPMB`：`QNAM="MBDILFCT"`、`QVAL="10^-2"`。

> [!question]- 题 6：为什么 `MB.MBGRPID` 不应再用于连接 `MB` 和 `MS`？它现在用来干什么？
> `MBGRPID`（Perm）只用于**本域内**把同一菌的鉴定记录与菌落/定量特征记录编成一组（Assumption 1.c.iii）。自 SDTMIG v3.3 起不再用 `--GRPID` 跨域关联；跨表连 `MS` 应使用 `--REFID` 或 `MBLNKID`/`MSLNKGRP` 配合 [[RELREC_记录关系]]。

> [!question]- 题 7：官方案例 Ex4 中出现的 `MBENDTC` 表示培养结束日期吗？它是否在 47 变量规范表中？
> **不是培养结束日期**，而是过夜 8 小时混合痰等**时段性样本的采集结束时间**（`MBDTC` 为采集开始时间）。`MBENDTC` **不在** MB 47 变量规范表中，属于来自 SDTM v2.0 Findings 类的可选追加变量（类似还有 `SPDEVID` 与模型变量 `MBRESSCL`；原例表头印作 `MBRSLSCL`）。

---

## 相关笔记

- [[00_SDTM教程总索引]]
- [[MS_微生物药敏]]（域对搭档）
- [[OI_非宿主生物标识]]（分类学字典）
- [[BE_生物样本事件]] / [[BS_生物样本发现]] / [[RELSPEC_相关样本_v3.4]]（样本全链路）
- [[DI_器械标识]] / [[GF_基因组学发现]]
- [[MI_显微镜发现]] / [[LB_实验室检查]] / [[IS_免疫原性样本评估]]
- [[DM_人口学]] / [[SUPP_补充限定]] / [[RELREC_记录关系]]
- [[06_日期时间与ISO8601]] / [[07_受控术语与编码]] / [[09_DefineXML与Pinnacle21]] / [[10_版本差异_v3.3与v3.4]]
