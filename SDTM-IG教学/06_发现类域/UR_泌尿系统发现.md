---
title: UR 泌尿系统发现（Urinary System Findings）
tags:
  - SDTM
  - SDTMIG34
  - 发现类
  - 身体系统域
  - UR
  - Spec参考
category: 发现类域
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
created: 2026-12-06
updated: 2026-12-20
related:
  - "[[00_SDTM教程总索引]]"
  - "[[MO_形态学]]"
  - "[[DM_人口学]]"
  - "[[PR_操作与程序]]"
  - "[[LB_实验室检查]]"
  - "[[MB_微生物学样本]]"
  - "[[MS_微生物药敏]]"
  - "[[TU_肿瘤识别]]"
  - "[[TR_肿瘤结果]]"
  - "[[AE_不良事件]]"
  - "[[MH_病史]]"
  - "[[QS_问卷]]"
  - "[[VS_生命体征]]"
  - "[[RE_呼吸系统发现]]"
  - "[[CV_心血管系统发现]]"
  - "[[MK_肌肉骨骼系统发现]]"
  - "[[NV_神经系统发现]]"
  - "[[RP_生殖系统发现]]"
  - "[[SUPP_补充限定]]"
  - "[[RELREC_记录关系]]"
---

# UR 泌尿系统发现（Urinary System Findings）

> [!summary] 定位：写 UR Spec 的单点参考手册（无需再翻 IG 3.4）
> - `UR` 是 **SDTMIG v3.4 Section 6.3.7.8（PDF p.312–315）** 定义的身体系统发现域，承载**泌尿道（肾、输尿管、膀胱、尿道）**相关的**生理学与形态学发现**（如肾脏尺寸/体积、肾动脉/肾静脉数量、肾皮质血肿/手术损伤指示、PAH 清除率测肾血流、膀胱镜观察、尿流率/残余尿量等）。
> - **v3.4 三大核对要点**：① `MO` 域正式退役（p.285），**泌尿系统非肿瘤形态学测量全部统一归入 `UR`**；② **标准 43 变量表中不含 `URSPEC`、`URSPCUFL`**（尿液标本常规检测应进 [[LB_实验室检查]]，切勿按旧表补列！）；③ **官方 Keys 包含 `URLOC`、`URLAT`、`URDIR`**（不含时间点变量！），而 **`URDY` 在专表中为 `Perm`**（Generic 表为 `Exp`）。
> - 本文完整收录 **43 个标准变量逐字规范（Req 6 / Exp 5 / Perm 32；Char 36 / Num 7）**、CT 摘要（特别标注历史代码表名 `(URNSTSCD)`/`(URNSTS)`）、官方 Assumption、**2 个官方案例逐字全量数据**、Spec/SAS 实战、跨表勾稽、P21/cSDRG、v3.4 vs v3.3 差异、页码速查与 7 道自测题。
> - Excel 可直接复制粘贴的 Spec 模板：[UR_Variables_IG34.csv](../11_Spec模板库/UR_Variables_IG34.csv)（43 个标准变量，UTF-8 BOM）。

分类：发现类域（身体系统形态/生理组 Section 6.3.7） ｜ 总索引：[[00_SDTM教程总索引]] ｜ 姊妹域：[[CV_心血管系统发现]]、[[MK_肌肉骨骼系统发现]]、[[NV_神经系统发现]]、[[OE_眼科检查]]、[[RE_呼吸系统发现]]、[[RP_生殖系统发现]]

---

## 1. UR 定位与边界（放什么 / 不放什么）

**IG 3.4 官方定义**（p.312）：
> *A findings domain that contains physiological and morphological findings related to the urinary tract, including the organs involved in the creation and excretion of urine such as the kidneys, ureters, bladder and urethra.*

| ✅ 放 UR（泌尿系统生理学 + 形态学） | ❌ 不放 UR（应放哪里） |
|---|---|
| **肾脏影像形态学测量**：长、宽、厚、肾皮质厚度、肾体积（超声/CT/MRI） | **尿液常规实验室检查**：尿常规、尿蛋白、尿糖、尿比重、尿沉渣、尿微量白蛋白/肌酐比（uACR） → [[LB_实验室检查]] |
| **肾血管解剖发现**：左/右肾动脉数量（`RNLANUM`）、肾静脉数量（`RNLVNUM`） | **血液肾功能生化指标**：血肌酐（SCr）、eGFR、尿素氮（BUN）、胱抑素 C → [[LB_实验室检查]] |
| **肾脏异常指示标志**：血肿（`HEMAIND`）、手术损伤（`SGDMGIND`）、结石、积水 | **尿培养、细菌鉴定与药敏** → [[MB_微生物学样本]] / [[MS_微生物药敏]] |
| **肾血流动力学测量**：如对氨基马尿酸清除率（PAH clearance）测得的血流速率（`BLDFLRT`） | **临床不良事件**：肾绞痛、急性尿路感染、血尿加重、急性肾损伤事件 → [[AE_不良事件]] |
| **膀胱与尿道影像/内镜/功能发现**：膀胱壁厚度、膀胱镜形态所见、残余尿量（PVR）、尿流率（Uroflowmetry）/尿动力学检查 | **既往病史**：肾结石病史、慢性肾脏病（CKD）史 → [[MH_病史]] |
| **泌尿系统非肿瘤形态学测量**（原 v3.3 [[MO_形态学]] 退役后统一迁入） | **检查操作过程本身**：CT/超声/膀胱镜/导尿操作是否完成、操作日期 → [[PR_操作与程序]] |
| 泌尿系统专项影像或功能检查的总体判读 | **设备信息**：超声/CT/尿流计设备标识与参数 → `DI` / `DU`（SDTMIG-MD） |
| | **肾癌/膀胱癌等肿瘤病灶识别与追踪测量** → [[TU_肿瘤识别]] / [[TR_肿瘤结果]] |
| | **前列腺/泌尿症状量表**（如 IPSS、OAB-q） → [[QS_问卷]]；常规血压/体重 → [[VS_生命体征]] |

> [!tip] 零基础速记：为什么“尿常规”不在 `UR` 而在 `LB`？
> SDTM 分域依据的是**“数据的产生方式与观察类别”**，而不是“属于哪个器官”：
> - **生物标本检测（尿液/血液化验）** → 全部进 **Section 6.3.5 标本发现域**（[[LB_实验室检查]] / [[MB_微生物学样本]]）。
> - **影像、内镜、功能测得的器官结构与生理指标**（如左肾长 126 mm、左肾 2 条动脉、残余尿量、尿流率、膀胱镜所见） → 全部进 **`UR`**。
> - **域缩写陷阱**：`UR` 的官方前缀是 **`UR--`**，切勿误写为 `UI`（如 `UITESTCD` 属于非法变量名）。

---

## 2. 数据集级元数据与物理结构（Datasets Spec 直接抄）

### 2.1 `Datasets` 表标准元数据（Section 3.2.1 & Section 6.3.7.8 p.312）

| 元数据属性 | 标准取值 | 备注 |
|---|---|---|
| Dataset Name | `UR` | 域缩写大写（非 `UI`） |
| Filename | `ur.xpt` | SAS Transport V5 小写 |
| Dataset Label | `Urinary System Findings` | 23 字符（≤40） |
| Class | `FINDINGS` | 发现类（Section 6.3.7 形态/生理组） |
| Structure | `One record per finding per location per visit per subject` | PDF p.19（Section 3.2.1）与 p.312（Section 6.3.7.8）原文均笔误多写一个 `"per"`（`per per visit`），此处已修正 |
| Purpose | `Tabulation` | 制表数据集 |
| Repeating | `Yes` | 受试者内多行 |
| IsReferenceData | `No` | 受试者级数据 |
| Primary Keys | `STUDYID`, `USUBJID`, `VISITNUM`, `URTESTCD`, `URLOC`, `URLAT`, `URDIR` | ★ Section 3.2.1 官方表（见 `ALL_Datasets_IG34.csv`），**不含时间点列** |
| 扩展 Natural Key（项目实践） | `STUDYID, USUBJID, VISITNUM, URTESTCD, URLOC, URLAT, URDIR, URMETHOD, URTPTREF, URTPTNUM, URDTC` | 若项目含多种检查方法或重复时间点（如排尿前后/多时点尿流率），需扩展键并在 cSDRG 说明 |
| 配套数据集 | `SUPPUR`（`suppur.xpt`）、`RELREC`（`relrec.xpt`） | `UR` 无 `SPDEVID`，若需关联影像设备通过 `PR`/`RELREC` 衔接 |
| 标准变量总数 | **43 个**（不含 `URSPEC`/`URSPCUFL`） | **Req 6 / Exp 5 / Perm 32**；**Char 36 / Num 7** |

### 2.2 与姊妹身体系统域（`CV` / `MK` / `NV` / `RP`）的关键差异速记

| 对比项 | `CV` | `MK` | `NV` | `RP` | `UR` |
|---|---|---|---|---|---|
| 标准变量数 | 42 | 42 | 42 | 36 | **43** |
| `FOCID` / `--POS` | 有 `CVPOS` | 有 `MKPOS` | 有 `FOCID` | 均无 | **均无** |
| `--LOC` / `--LAT` / `--DIR` / `--METHOD` | 均有 | 均有 | 均有 | **均无** | **均有** |
| `--SPEC` / `--SPCUFL` | 无 | 无 | 无 | 无 | **均无**（勿按旧表补列） |
| `--LOBXFL` Core | `Exp` | `Exp` | **`Perm`** | **`Perm`** | **`Exp`** |
| `--DY` Core（专表） | `Perm` | **`Perm`** | `Perm` | `Perm` | **`Perm`**（Generic 表为 `Exp`） |
| 官方 Keys 特征 | 含 `CVTPTREF`/`CVTPTNUM` | 含 `MKLOC`/`MKLAT` | 含 `NVTPTNUM`/`NVLOC` | 含 `DOMAIN`/`RPTESTCD` | **含 `URLOC`/`URLAT`/`URDIR`** |

---

## 3. 43 个标准变量全量规范表（Variables Spec 直接抄）

按 **SDTMIG v3.4 PDF p.312–314** 官方物理顺序逐字核对，共 **43 个标准变量**（**Req 6 / Exp 5 / Perm 32**；**Num 7 / Char 36**）。`Num 7` 为：`URSEQ`、`URSTRESN`、`VISITNUM`、`VISITDY`、`TAETORD`、`URDY`、`URTPTNUM`。

> [!warning] 核对结论：`UR` 规范表不含 `URSPEC`、`URSPCUFL`
> 经逐字核对 **IG 3.4 PDF p.312–314**，`UR` 43 个标准变量表中**没有 `URSPEC`（标本类型）和 `URSPCUFL`（标本可用性）**，也没有 `SPDEVID`、`URCLSIG`、`URORNRLO`/`URORNRHI`/`URSTNRLO`/`URSTNRHI`/`URNRIND`。若项目确属尿液标本实验室检查，请直接归入 [[LB_实验室检查]] 或 [[MB_微生物学样本]]；若确属 `UR` 但需要补充非标准说明，应写入 `SUPPUR`，切勿擅自加列。

### 3.1 标识类（Identifier，9 个）

| # | Variable Name | Variable Label | Type | Controlled Terms / Format | Role | Core | 说明与 Spec 要点 |
|---|---|---|---|---|---|---|---|
| 1 | `STUDYID` | Study Identifier | Char | | Identifier | **Req** | 研究唯一编号，全库一致 |
| 2 | `DOMAIN` | Domain Abbreviation | Char | `UR` | Identifier | **Req** | 固定填 `UR`（严禁填 `UI`） |
| 3 | `USUBJID` | Unique Subject Identifier | Char | | Identifier | **Req** | 全局唯一受试者号，须存在于 [[DM_人口学]] |
| 4 | `URSEQ` | Sequence Number | Num | | Identifier | **Req** | 受试者内唯一；可为小数，不必从 1 开始 |
| 5 | `URGRPID` | Group ID | Char | | Identifier | Perm | 域内编组（如把同一次肾脏 CT 的多项测量归组） |
| 6 | `URREFID` | Reference ID | Char | | Identifier | Perm | 内部/外部标识（如标本 ID、医学影像 UUID）；**非文件路径** |
| 7 | `URSPID` | Sponsor-Defined Identifier | Char | | Identifier | Perm | 申办方自定义编号（如预印 CRF 行号） |
| 8 | `URLNKID` | Link ID | Char | | Identifier | Perm | 跨域链接键（一对一或一对多，如关联 `PR.PRLNKID`） |
| 9 | `URLNKGRP` | Link Group ID | Char | | Identifier | Perm | 跨域多对一链接组（注意 Label 含 `ID`） |

### 3.2 主题与分组类（Topic / Synonym / Grouping Qualifier，5 个）

| # | Variable Name | Variable Label | Type | Controlled Terms / Format | Role | Core | 说明与 Spec 要点 |
|---|---|---|---|---|---|---|---|
| 10 | `URTESTCD` | Short Name of Urinary Test | Char | `(URNSTSCD)` | Topic | **Req** | ≤8 字符，字母/数字/下划线，不以数字开头。CDISC Notes 例：`COUNT`、`LENGTH`、`RBLDFLW`；Ex1/Ex2 实际用 `LENGTH`、`RNLANUM`、`RNLVNUM`、`HEMAIND`、`SGDMGIND`、`BLDFLRT` |
| 11 | `URTEST` | Name of Urinary Test | Char | `(URNSTS)` | Synonym Qualifier | **Req** | ≤40 字符，与 `URTESTCD` 一一对应。如 `Length`、`Number of Renal Arteries`、`Blood Flow Rate` |
| 12 | `URTSTDTL` | Urinary Test Detail | Char | `*` | Variable Qualifier | Perm | 对 `URTESTCD`/`URTEST` 的进一步细化说明 |
| 13 | `URCAT` | Category for Urinary Test | Char | `*` | Grouping Qualifier | Perm | 大类分组（如 `IMAGING`、`URODYNAMICS`） |
| 14 | `URSCAT` | Subcategory for Urinary Test | Char | `*` | Grouping Qualifier | Perm | `URCAT` 下的细分 |

### 3.3 结果类（Result / Variable Qualifier，6 个）

| # | Variable Name | Variable Label | Type | Controlled Terms / Format | Role | Core | 说明与 Spec 要点 |
|---|---|---|---|---|---|---|---|
| 15 | `URORRES` | Result or Finding in Original Units | Char | | Result Qualifier | **Exp** | 原始采集结果（如 `12.6`、`2`、`Y`、`N`、`20`） |
| 16 | `URORRESU` | Original Units | Char | `(UNIT)` | Variable Qualifier | Perm | `URORRES` 对应原始单位（如 `cm`、`mL/min`） |
| 17 | `URSTRESC` | Character Result/Finding in Std Format | Char | | Result Qualifier | **Exp** | 标准化字符结果；所有发现均应填入。注意 CT 列为空 |
| 18 | `URSTRESN` | Numeric Result/Finding in Standard Units | Num | | Result Qualifier | Perm | 标准化数值结果（由 `URSTRESC` 复制）；定性结果留空 |
| 19 | `URSTRESU` | Standard Units | Char | `(UNIT)` | Variable Qualifier | Perm | `URSTRESC`/`URSTRESN` 对应标准单位（如 `mm`、`mL/min`） |
| 20 | `URRESCAT` | Result Category | Char | | Variable Qualifier | Perm | 结果分类（`UR` 无 `URNRIND` 列，如需标记正常/异常分类可用此列） |

### 3.4 状态、部位、方法、标志与评估者类（Record / Variable Qualifier，11 个）

| # | Variable Name | Variable Label | Type | Controlled Terms / Format | Role | Core | 说明与 Spec 要点 |
|---|---|---|---|---|---|---|---|
| 21 | `URSTAT` | Completion Status | Char | `(ND)` | Record Qualifier | Perm | 未执行/未生成结果填 `NOT DONE`；有结果时必须为空 |
| 22 | `URREASND` | Reason Not Done | Char | | Record Qualifier | Perm | 与 `URSTAT="NOT DONE"` 配套的未做原因 |
| 23 | `URLOC` | Location Used for the Measurement | Char | `(LOC)` | Record Qualifier | Perm | 解剖部位（如 `KIDNEY`、`KIDNEY, CORTEX`、`BLADDER`）。★ 纳入官方 Keys |
| 24 | `URLAT` | Laterality | Char | `(LAT)` | Variable Qualifier | Perm | 侧别（`RIGHT`、`LEFT`、`BILATERAL`）。★ 纳入官方 Keys |
| 25 | `URDIR` | Directionality | Char | `(DIR)` | Variable Qualifier | Perm | 方位（`ANTERIOR`、`LOWER`、`PROXIMAL`、`SUPERIOR`）。★ 纳入官方 Keys |
| 26 | `URMETHOD` | Method of Test or Examination | Char | `(METHOD)` | Record Qualifier | Perm | 检查方法（如 `CT SCAN`、`ULTRASOUND`、`PARA-AMINO HIPPURIC ACID CLEARANCE`） |
| 27 | `URLOBXFL` | Last Observation Before Exposure Flag | Char | `(NY)` | Record Qualifier | **Exp** | 暴露前（`< DM.RFXSTDTC`）最后一次非缺失观测；填 `Y` 或空 |
| 28 | `URBLFL` | Baseline Flag | Char | `(NY)` | Record Qualifier | Perm | 向后兼容保留；统计权威基线以 ADaM 为准 |
| 29 | `URDRVFL` | Derived Flag | Char | `(NY)` | Record Qualifier | Perm | 派生记录标志（如多次测量平均值）；填 `Y` 或空 |
| 30 | `UREVAL` | Evaluator | Char | `(EVAL)` | Record Qualifier | Perm | 主观评估者角色（如 `ADJUDICATION COMMITTEE`、`INDEPENDENT ASSESSOR`、`RADIOLOGIST`） |
| 31 | `UREVALID` | Evaluator Identifier | Char | `(MEDEVAL)` | Variable Qualifier | Perm | 区分同一角色下不同评估者（如 `RADIOLOGIST1`、`RADIOLOGIST2`） |

### 3.5 时间类（Timing，12 个）

| # | Variable Name | Variable Label | Type | Controlled Terms / Format | Role | Core | 说明与 Spec 要点 |
|---|---|---|---|---|---|---|---|
| 32 | `VISITNUM` | Visit Number | Num | | Timing | **Exp** | 访视数字编号，用于排序。★ 纳入官方 Keys |
| 33 | `VISIT` | Visit Name | Char | | Timing | Perm | 方案定义的访视名称（如 `VISIT 1`） |
| 34 | `VISITDY` | Planned Study Day of Visit | Num | | Timing | Perm | 计划研究日（整数） |
| 35 | `TAETORD` | Planned Order of Element within Arm | Num | | Timing | Perm | 所属元素在 Arm 内的计划顺序 |
| 36 | `EPOCH` | Epoch | Char | `(EPOCH)` | Timing | Perm | 试验阶段 |
| 37 | `URDTC` | Date/Time of Collection | Char | `ISO 8601 datetime or interval` | Timing | **Exp** | 检查/采集日期时间（ISO 8601） |
| 38 | `URDY` | Study Day of Visit/Collection/Exam | Num | | Timing | Perm | 相对 `DM.RFSTDTC` 的实际研究日（无第 0 天）。★ 专表为 `Perm` |
| 39 | `URTPT` | Planned Time Point Name | Char | | Timing | Perm | 计划时间点文本描述 |
| 40 | `URTPTNUM` | Planned Time Point Number | Num | | Timing | Perm | 计划时间点数值排序键 |
| 41 | `URELTM` | Planned Elapsed Time from Time Point Ref | Char | `ISO 8601 duration` | Timing | Perm | 相对参考点的计划经过时间（ISO duration，如 `PT30M`） |
| 42 | `URTPTREF` | Time Point Reference | Char | | Timing | Perm | 参考时间点名称（如 `PREVIOUS DOSE`、`PREVIOUS MEAL`） |
| 43 | `URRFTDTC` | Date/Time of Reference Time Point | Char | `ISO 8601 datetime or interval` | Timing | Perm | `URTPTREF` 对应的实际日期时间 |

### 3.6 易混变量速记对照

| 易混组合 | 核心区分规则 |
|---|---|
| `URTESTCD` vs `URTEST` | 代码（≤8 字符）与全名（≤40 字符）严格 1:1；CT 命名是 `(URNSTSCD)` / `(URNSTS)` |
| `URORRES` → `URSTRESC` → `URSTRESN` | 原始值 → 标准字符值 → 标准数值；如 `12.6 cm` 转 `126 mm` 时三列分别存 `12.6`/`126`/`126`；定性 `Y`/`N` 仅到 `URSTRESC` |
| `URLOC` vs `URLAT` vs `URDIR` | 器官/亚结构 → 左右侧别 → 内部方位；例如 `KIDNEY, CORTEX` + `LEFT` + `SUPERIOR` |
| `URRESCAT` vs `URNRIND` | `UR` 标准表**没有** `URORNRLO`/`URORNRHI`/`URNRIND`；需要结果分类时使用 `URRESCAT` |
| `URLOBXFL` vs `URBLFL` vs `URDRVFL` | 暴露前末次（`Exp`）/ 申办方旧版基线（`Perm`）/ 派生汇总记录（`Perm`） |
| `URREFID` vs `URLNKID` vs `URGRPID` | 外部影像/标本号（非路径） / 跨域链接（如连 `PR`） / 域内多行编组 |

---

## 4. 受控术语（CT）与代码表摘要

| 变量 | 官方 CT / Codelist 标注 | 典型标准值 / 注意事项 |
|---|---|---|
| `URTESTCD` | `(URNSTSCD)` | 历史代码表名（非 `URTESTCD`！）。Ex1/Ex2 含 `LENGTH`、`RNLANUM`、`RNLVNUM`、`HEMAIND`、`SGDMGIND`、`BLDFLRT`；Notes 例另含 `COUNT`、`RBLDFLW`。写入 Define-XML 时以当期 CDISC CT 包为准 |
| `URTEST` | `(URNSTS)` | 与 `(URNSTSCD)` 严格 1:1 配对 |
| `URTSTDTL` / `URCAT` / `URSCAT` | `*` | 标记为可受 CT 约束；当前无强制专属表时，在 Define-XML 中明确申办方自定义 codelist |
| `URORRESU` / `URSTRESU` | `(UNIT)` | 如 `cm`、`mm`、`mL`、`mL/min`、`mL/s`；注意大小写与 UCUM 风格一致 |
| `URLOC` | `(LOC)` | 如 `KIDNEY`、`KIDNEY, CORTEX`、`URETER`、`BLADDER`、`URETHRA` |
| `URLAT` | `(LAT)` | `LEFT`、`RIGHT`、`BILATERAL` |
| `URDIR` | `(DIR)` | `ANTERIOR`、`POSTERIOR`、`SUPERIOR`、`LOWER`、`PROXIMAL`、`DISTAL` |
| `URMETHOD` | `(METHOD)` | 如 `CT SCAN`、`ULTRASOUND`、`MRI`、`CYSTOSCOPY`、`PARA-AMINO HIPPURIC ACID CLEARANCE` |
| `URSTAT` | `(ND)` | `NOT DONE` 或空 |
| `URLOBXFL` / `URBLFL` / `URDRVFL` | `(NY)` | `Y` 或空 |
| `UREVAL` | `(EVAL)` | `INVESTIGATOR`、`RADIOLOGIST`、`INDEPENDENT ASSESSOR`、`ADJUDICATION COMMITTEE` |
| `UREVALID` | `(MEDEVAL)` | `RADIOLOGIST1`、`RADIOLOGIST2` 等 |
| `EPOCH` | `(EPOCH)` | `SCREENING`、`TREATMENT`、`FOLLOW-UP` 等 |

> [!note] 提示：示例 1 中 `HEMAIND`/`SGDMGIND` 使用 `Y`/`N`
> 与旧版教程自编示例的 `ABSENT`/`PRESENT` 不同，**IG 3.4 官方 Example 1（PDF p.315）** 对血肿指示（`HEMAIND`）和手术损伤指示（`SGDMGIND`）使用的是 `N` 和 `Y`（均存字符型 `URORRES`/`URSTRESC`，`URSTRESN` 留空）。实际项目须对照当期 CT 与 CRF 选项核定。

---

## 5. IG 3.4 官方 Assumptions 精讲（PDF p.314）

**IG 3.4 的 `UR` 仅列出 1 条核心 Assumption（原文逐字要义）**：

1. **允许按需增补通用发现类变量，但以下 14 个限定变量通常不在 `UR` 中使用**：
   - `--MODIFY`（修饰词）
   - `--BODSYS`（身体系统）
   - `--ORNRLO`、`--ORNRHI`、`--STNRLO`、`--STNRHI`、`--NRIND`（正常参考范围及指示符）
   - `--LOINC`（实验室 LOINC 编码）
   - `--SPCCND`（标本状况）
   - `--FAST`（空腹标志）
   - `--TOX`、`--TOXGR`（毒性及分级）
   - `--SEV`（严重程度）
   - `--LLOQ`（定量下限）

> [!tip] 这条 Assumption 印证了什么？
> `UR` 不常用 `--LOINC`、`--SPCCND`、`--FAST`、`--LLOQ` 和正常范围列——再次确认**常规尿液/血液化验应走 [[LB_实验室检查]]**，`UR` 聚焦于器官结构的影像/形态与功能测量。

---

## 6. IG 3.4 官方 Examples 全量精编（PDF p.314–315）

### Example 1：CT 影像肾脏形态与异常指示（5 行全量，PDF p.315）

演示受试者 `ABC-001-011` 通过 CT 扫描测量左肾长度、左肾动脉数、左肾静脉数及两项预设异常标志（血肿、手术损伤）。

| Row | STUDYID | DOMAIN | USUBJID | URSEQ | URTESTCD | URTEST | URORRES | URORRESU | URSTRESC | URSTRESN | URSTRESU | URLOC | URLAT | URDIR | URMETHOD | URDTC |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| 1 | ABC | UR | ABC-001-011 | 1 | `LENGTH` | Length | 12.6 | cm | 126 | 126 | mm | KIDNEY | LEFT | | CT SCAN | 2016-03-30 |
| 2 | ABC | UR | ABC-001-011 | 2 | `RNLANUM` | Number of Renal Arteries | 2 | | 2 | 2 | | KIDNEY | LEFT | | CT SCAN | 2016-03-30 |
| 3 | ABC | UR | ABC-001-011 | 3 | `RNLVNUM` | Number of Renal Veins | 1 | | 1 | 1 | | KIDNEY | LEFT | | CT SCAN | 2016-03-30 |
| 4 | ABC | UR | ABC-001-011 | 4 | `HEMAIND` | Hematoma Indicator | N | | N | | | KIDNEY | | | CT SCAN | 2016-03-30 |
| 5 | ABC | UR | ABC-001-011 | 5 | `SGDMGIND` | Surgical Damage Indicator | Y | | Y | | | KIDNEY, CORTEX | LEFT | SUPERIOR | CT SCAN | 2016-03-30 |

**要点解析**：
- **Row 1**：`12.6 cm` 标准化为 `126 mm`，同时填写 `URORRESU`/`URSTRESU` 与 `URSTRESN`。
- **Row 2–3**：官方 Example 1 使用的是专属代码 **`RNLANUM` / `RNLVNUM`**（而非泛化代码 `COUNT`！），并配合 `URLOC=KIDNEY`、`URLAT=LEFT`。
- **Row 4**：无血肿（`N`）时仅填 `URLOC=KIDNEY`、`URLAT` 和 `URDIR` 留空；原文注：若存在血肿，则需用 `URLOC`（必要时加 `URDIR`）标明具体位置。
- **Row 5**：左肾皮质上部手术损伤（`Y`），用 `URLOC=KIDNEY, CORTEX` + `URLAT=LEFT` + `URDIR=SUPERIOR` 三层定位。原文同时提示：SDTM 语法上无法严格区分 `--LOC` 是修饰 `--TEST` 还是修饰发现结果（本例即为修饰结果）。

### Example 2：PAH 清除率测定肾血流速率（3 行全量，PDF p.315）

演示受试者 `DEF-0123` 在 3 次访视中采用对氨基马尿酸（PAH）清除率测定双肾/左肾/右肾血流速率。

| Row | STUDYID | DOMAIN | USUBJID | URSEQ | URTESTCD | URTEST | URORRES | URORRESU | URSTRESC | URSTRESN | URSTRESU | URLOC | URLAT | URMETHOD | VISITNUM | VISIT | URDTC |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| 1 | DEF | UR | DEF-0123 | 1 | `BLDFLRT` | Blood Flow Rate | 20 | mL/min | 20 | 20 | mL/min | KIDNEY | BILATERAL | PARA-AMINO HIPPURIC ACID CLEARANCE | 1 | VISIT 1 | 2016-03-15 |
| 2 | DEF | UR | DEF-0123 | 2 | `BLDFLRT` | Blood Flow Rate | 10 | mL/min | 10 | 10 | mL/min | KIDNEY | LEFT | PARA-AMINO HIPPURIC ACID CLEARANCE | 2 | VISIT 2 | 2016-03-20 |
| 3 | DEF | UR | DEF-0123 | 3 | `BLDFLRT` | Blood Flow Rate | 10 | mL/min | 10 | 10 | mL/min | KIDNEY | RIGHT | PARA-AMINO HIPPURIC ACID CLEARANCE | 3 | VISIT 3 | 2016-04-07 |

**要点解析**：
- 本例 `URTESTCD` 使用 **`BLDFLRT`（Blood Flow Rate）**，通过 `URLOC=KIDNEY` 表明是肾血流（`URTESTCD` CDISC Notes 另提 `RBLDFLW` 示例，建模时应按当期 CT 确认选用）。
- 通过 `URLAT` 区分 `BILATERAL`（双侧汇总）、`LEFT`（左肾）与 `RIGHT`（右肾）。
- 完整记录 `URMETHOD="PARA-AMINO HIPPURIC ACID CLEARANCE"`，保证方法学可追溯。

---

## 7. Spec 撰写与 SAS 编程派生实战手册

### 7.1 编写 UR Spec 必检清单

1. **边界清查**：确认 spec 中没有混入尿常规、尿蛋白、血肌酐、eGFR、尿培养（这些必须分流到 [[LB_实验室检查]] / [[MB_微生物学样本]]）。
2. **变量核验**：直接基于 [UR_Variables_IG34.csv](../11_Spec模板库/UR_Variables_IG34.csv) 建表；确认**不包含 `URSPEC`、`URSPCUFL`**，也未误加 `URNRIND`/`URORNRLO`/`SPDEVID`。
3. **代码表核验**：在 Define-XML 的 Codelist 中将 `URTESTCD`/`URTEST` 对应到 **`(URNSTSCD)` / `(URNSTS)`**（或核对当期 CT 最新名称），确保 `RNLANUM`、`RNLVNUM`、`BLDFLRT` 等取值均已登记。
4. **成对器官主键核验**：对肾脏、输尿管等成对结构，强制要求源端采集/映射 `URLAT`（`LEFT`/`RIGHT`/`BILATERAL`），避免官方 Keys 冲突。
5. **未做记录与 `URLOBXFL`**：检查未执行时保留一行 `URSTAT="NOT DONE"` + `URREASND`；派生 `URLOBXFL` 时剔除 `URSTAT="NOT DONE"` 或空结果记录。

### 7.2 核心 SAS 派生逻辑示例（示意片段）

```sas
/* 步骤 1：清洗原始泌尿影像/功能数据并标准化单位（例：cm -> mm） */
data work.ur_prep;
    length STUDYID $20 DOMAIN $2 USUBJID $40
           URTESTCD $8 URTEST $40 URORRES $200 URORRESU $40
           URSTRESC $200 URSTRESU $40 URSTAT $8 URREASND $200
           URLOC $40 URLAT $20 URDIR $20 URMETHOD $40
           URDTC $20 URLOBXFL $1;
    set work.raw_ur;

    STUDYID = strip(study_id);
    DOMAIN  = "UR";
    USUBJID = catx("-", STUDYID, strip(site_id), strip(subj_id));

    /* 标准化单位换算：仅针对数值型长度 cm -> mm */
    if upcase(strip(URTESTCD)) = "LENGTH" and lowcase(strip(URORRESU)) = "cm"
       and not missing(input(URORRES, ?? best32.)) then do;
        URSTRESN = round(input(URORRES, best32.) * 10, 0.01);
        URSTRESC = strip(put(URSTRESN, best32.));
        URSTRESU = "mm";
    end;
    else if not missing(input(URORRES, ?? best32.)) then do;
        URSTRESN = input(URORRES, best32.);
        URSTRESC = strip(URORRES);
        URSTRESU = strip(URORRESU);
    end;
    else do;
        /* 定性结果（如 Y/N/NORMAL）仅存字符型 */
        URSTRESN = .;
        URSTRESC = upcase(strip(URORRES));
        URSTRESU = "";
    end;

    /* 未执行记录清理结果字段 */
    if upcase(strip(URSTAT)) = "NOT DONE" then do;
        call missing(URORRES, URORRESU, URSTRESC, URSTRESN, URSTRESU);
    end;
run;

/* 步骤 2：关联 DM 计算 URDY（无第 0 天）及暴露前末次标志 URLOBXFL */
proc sql;
    create table work.ur_dm as
    select a.*, b.RFSTDTC, b.RFXSTDTC
    from work.ur_prep as a
    left join sdtm.dm as b
      on a.STUDYID = b.STUDYID and a.USUBJID = b.USUBJID;
quit;

data work.ur_flag;
    set work.ur_dm;
    if length(URDTC) >= 10 and length(RFSTDTC) >= 10 then do;
        _ur_dt = input(substr(URDTC, 1, 10), ?? yymmdd10.);
        _rf_dt = input(substr(RFSTDTC, 1, 10), ?? yymmdd10.);
        if nmiss(_ur_dt, _rf_dt) = 0 then
            URDY = _ur_dt - _rf_dt + (_ur_dt >= _rf_dt);
    end;
    /* 筛选暴露前非缺失记录候选 */
    _pre_exp = (not missing(URSTRESC) and not missing(URDTC) and not missing(RFXSTDTC)
                and URDTC < RFXSTDTC);
run;

proc sort data=work.ur_flag;
    by STUDYID USUBJID URTESTCD URLOC URLAT URDIR URMETHOD _pre_exp URDTC VISITNUM;
run;

data work.ur_lobx;
    set work.ur_flag;
    by STUDYID USUBJID URTESTCD URLOC URLAT URDIR URMETHOD _pre_exp;
    if _pre_exp = 1 and last._pre_exp then URLOBXFL = "Y";
    else URLOBXFL = "";
run;

/* 步骤 3：按官方 Keys 排序并生成受试者内唯一 URSEQ */
proc sort data=work.ur_lobx;
    by STUDYID USUBJID VISITNUM URTESTCD URLOC URLAT URDIR URMETHOD URDTC;
run;

data sdtm.ur(label="Urinary System Findings");
    set work.ur_lobx;
    by STUDYID USUBJID;
    if first.USUBJID then URSEQ = 1;
    else URSEQ + 1;
    drop RFSTDTC RFXSTDTC _ur_dt _rf_dt _pre_exp;
run;
```

> [!note] 提示
> 上述 `URLOBXFL` 逻辑为示意骨架；实际项目须按 SAP/SDTMIG 4.4 处理“仅日期 vs 含时间部分日期”的暴露前比较规则。

---

## 8. 与其他域的跨表一致性勾稽矩阵

| 关联域 | 勾稽字段 / 关系 | 必须满足的一致性规则 |
|---|---|---|
| [[DM_人口学]] | `STUDYID`、`USUBJID`、`RFSTDTC`、`RFXSTDTC` | 全部 `USUBJID` 必须在 `DM` 中存在；`URDY` 相对 `RFSTDTC`，`URLOBXFL` 相对 `RFXSTDTC` |
| [[LB_实验室检查]] | 主题分工 | 尿常规、尿蛋白、血肌酐、eGFR、BUN 必须放 `LB`，不得出现在 `UR`；与 `UR` 无重复指标 |
| [[MB_微生物学样本]] / [[MS_微生物药敏]] | 主题分工 | 尿培养/病原体鉴定与药敏走 `MB`/`MS`，`UR` 不接收微生物学结果 |
| [[PR_操作与程序]] | `URLNKID` ↔ `PRLNKID` 或 `RELREC` | CT、超声、膀胱镜、导尿等操作过程放 `PR`；本域放检查结果，若建链接不得出现孤链 |
| `DI` / `DU`（器械域） | 通过 `PR` 或 `RELREC` 间接关联 | `UR` 无 `SPDEVID` 标准列，不得硬加；设备型号与使用参数放 `DI`/`DU` |
| [[MO_形态学]] | v3.4 退役迁移 | v3.4 严禁再提交 `mo.xpt`；原 `MO` 泌尿非肿瘤形态学测量须全部映射并迁入 `UR` |
| [[TU_肿瘤识别]] / [[TR_肿瘤结果]] | 主题分工 | 肾脏/膀胱肿瘤靶病灶追踪测量放 `TU`/`TR`；`UR` 只装非肿瘤形态/功能发现 |
| [[AE_不良事件]] / [[MH_病史]] | 事件 vs 发现 | 肾绞痛、尿路感染发作放 `AE`；慢性肾病/结石史放 `MH`；可按需建 `RELREC` |
| [[QS_问卷]] / [[VS_生命体征]] | 问卷/生命体征分工 | IPSS/OAB-q 放 `QS`；常规血压/体重放 `VS` |
| [[RE_呼吸系统发现]] / [[CV_心血管系统发现]] / [[MK_肌肉骨骼系统发现]] / [[NV_神经系统发现]] / [[RP_生殖系统发现]] | 姊妹身体系统域 | 解剖系统严格互斥，不跨系统混放 |
| [[SUPP_补充限定]]（`SUPPUR`） | `RDOMAIN='UR'`, `IDVAR='URSEQ'`, `IDVARVAL` | 承载非标准属性（如影像重建层厚、测量软件、单位换算说明）；`IDVARVAL` 须能唯一匹配 `URSEQ` |
| [[RELREC_记录关系]] | `RELID` 关联 | 与 `PR`/`DU`/`AE` 做精确多对多或数据集级关联 |

---

## 9. 常见错误清单、Pinnacle 21 提示与 cSDRG 模板

### 9.1 高频错误与 P21 核查对照表

| # | 常见错误 | 典型 Pinnacle 21 提示 | 修正方法 |
|---|---|---|---|
| 1 | 将 `DOMAIN` 误写为 `UI` 或变量用 `UI--` | Invalid Domain / Variable not in IG | 严格使用 `UR` 与 `UR--` 前缀 |
| 2 | 仍按旧表提交 `URSPEC` / `URSPCUFL` | Unexpected variable in UR | 删除两列；尿液标本检验分流至 `LB`/`MB`，补充说明放 `SUPPUR` |
| 3 | 硬加 `URNRIND` / `URORNRLO` / `SPDEVID` | Variable not in domain table | 分类用 `URRESCAT`；设备信息走 `DI`/`DU` + `PR`/`RELREC` |
| 4 | Define-XML Codelist 误命名为 `URTESTCD` | Terminology / Codelist mismatch | 按 IG 3.4 原文核对 `(URNSTSCD)` / `(URNSTS)` |
| 5 | 成对器官（左/右肾）漏填 `URLAT` | Duplicate Key (`STUDYID, USUBJID, VISITNUM, URTESTCD, URLOC, URLAT, URDIR`) | 左右肾/输尿管分别填 `LEFT`/`RIGHT`，双侧汇总填 `BILATERAL` |
| 6 | 把尿常规/血肌酐/eGFR 塞进 `UR` | 审阅质询 / 域归属错误 | 标本化验全部迁移至 [[LB_实验室检查]] |
| 7 | `URSTRESC` 为空，或定性结果（`Y`/`N`）误入 `URSTRESN` | Missing Exp variable / Type mismatch | `URSTRESC` 必填；数值才填入 `URSTRESN` |
| 8 | `URORRESU`/`URSTRESU` 单位换算错误或缺失 | Unit inconsistency | 例：`12.6 cm` 换算为 `126 mm`；定性结果留空单位 |
| 9 | `URSTAT="NOT DONE"` 同时存在结果值，或漏填 `URREASND` | Inconsistent STAT / REASND | 未执行记录清空结果列，填写真实未做原因 |
| 10 | `URREFID` 填入本地/外部影像文件路径 | 规范性问题 | `URREFID` 仅存业务 ID 或 UUID |
| 11 | v3.4 项目仍同时提交 `mo.xpt` | Domain MO not valid in SDTMIG 3.4 | 按 [[MO_形态学]] 迁移表将泌尿形态学迁入 `UR` 并删除 `mo.xpt` |
| 12 | 忽略 `URDY` 规则出现第 0 天或对不完整日期硬算 | Invalid Study Day | 按 `URDT - RFSTDT + (URDT >= RFSTDT)` 计算，不完整日期留空 |

### 9.2 cSDRG 说明模板（按需复制修改）

> **Urinary System Findings (`UR`)**
> 1. **Domain Scope & Boundary**: Pursuant to SDTMIG v3.4 Section 6.3.7.8, the `UR` domain contains physiological and morphological findings of the urinary tract (e.g., renal imaging dimensions, renal vessel counts, renal blood flow, and bladder/urodynamic assessments). Routine urinalysis, serum creatinine, eGFR, and blood urea nitrogen are reported in `LB`, and urine culture results are reported in `MB`/`MS`. With the decommissioning of `MO` in SDTMIG v3.4, all non-oncology urinary morphology findings are consolidated in `UR`.
> 2. **Variables Excluded / Omitted**: Consistent with the SDTMIG v3.4 `UR` specification (43 variables), `URSPEC` and `URSPCUFL` are not included. Normal range variables (`URORNRLO`, `URORNRHI`, `URSTNRLO`, `URSTNRHI`, `URNRIND`) are not used per the `UR` domain assumption.
> 3. **Key Structure & Terminology**: Records are uniquely identified by `STUDYID`, `USUBJID`, `VISITNUM`, `URTESTCD`, `URLOC`, `URLAT`, and `URDIR` [if multiple time points/methods exist, state additional natural key variables]. Controlled terminology codelists `(URNSTSCD)` and `(URNSTS)` are applied to `URTESTCD` and `URTEST` [list any sponsor-extended terms].

---

## 10. SDTMIG v3.4 vs v3.3 差异清单

| 对比维度 | SDTMIG v3.3 | SDTMIG v3.4 | 实操影响 |
|---|---|---|---|
| 变量总数与标本列 | 旧版部分资料/模板常含 `URSPEC`/`URSPCUFL`（共 45 列） | **官方 43 变量表不含 `URSPEC`、`URSPCUFL`** | 必须按 v3.4 表删除这两列；尿液标本检验分流 `LB`/`MB`，补充信息放 `SUPPUR` |
| `MO` 形态学域生态 | `MO` 与 `UR` 并存，泌尿形态学可二选一 | **`MO` 正式退役**，非肿瘤泌尿形态学统一迁入 `UR` | 升级时将原 `MO` 泌尿发现映射为 `URTESTCD`/`URLOC`/`URLAT`，并停止提交 `mo.xpt` |
| 数据集版本号声明 | 域级版本号（如 Version 3.3） | Appendix E p.453：**取消域级版本号**，统一随 IG 3.4 / SDTM v2.0 | Define-XML 声明 `SDTIGVER=3.4`、`SDTMVER=2.0` |
| 时间格式标注 | `ISO 8601` 笼统描述 | 细化为 `ISO 8601 datetime or interval` / `ISO 8601 duration` | 更新 Define-XML / Spec 中的格式描述 |
| 官方 Keys 与 Structure | 旧笔记易误混时间点列 | Section 3.2.1 明确 Keys 为 `STUDYID, USUBJID, VISITNUM, URTESTCD, URLOC, URLAT, URDIR` | 核验主键唯一性，确保成对器官 `URLAT` 完整 |
| 受控术语 | `(URNSTSCD)`/`(URNSTS)` 等 | 随当期 CDISC CT 持续更新 | 核对 `RNLANUM`、`RNLVNUM`、`BLDFLRT`、`HEMAIND`、`SGDMGIND` 等取值 |

---

## 11. 原文页码速查（`SDTMIG_v3.4.pdf`）

| 内容模块 | PDF 页码 | 章节 |
|---|---|---|
| `UR` 数据集级元数据与官方 Keys | p.19（及 `ALL_Datasets_IG34.csv`） | Section 3.2.1 |
| `MO` 正式退役与身体系统域整合说明 | p.285 | Section 6.3.6 & 6.3.7 |
| 身体系统域通用模板（Generic Table） | p.285–286 | Section 6.3.7.1 |
| `UR` 域定义与规范表（43 变量） | p.312–314 | Section 6.3.7.8 |
| `UR` Assumptions（14 个通常不用限定变量） | p.314 | Section 6.3.7.8 |
| `UR` Example 1（CT 肾脏测量，5 行） | p.314–315 | Section 6.3.7.8 |
| `UR` Example 2（PAH 肾血流，3 行） | p.315 | Section 6.3.7.8 |
| 版本变更与 `MO` 退役附录说明 | p.452–453 | Appendix E |

---

## 12. 进阶自测题（7 题，点击展开答案）

<details>
<summary><b>Q1.</b> 尿常规蛋白定量、eGFR、尿培养、膀胱残余尿量、左肾体积这 5 项数据，分别应进入哪个域？</summary>

- **尿常规蛋白定量、eGFR** → [[LB_实验室检查]]（尿液/血液标本检测）；
- **尿培养** → [[MB_微生物学样本]]（微生物学域）；
- **膀胱残余尿量、左肾体积** → **`UR`**（泌尿系统功能/形态学发现）。
</details>

<details>
<summary><b>Q2.</b> SDTMIG v3.4 的 `UR` 官方规范表共多少个变量？`URSPEC` 和 `URSPCUFL` 能否放入 `ur.xpt`？</summary>

共 **43 个**标准变量（Req 6 / Exp 5 / Perm 32；Char 36 / Num 7）。**不含 `URSPEC` 与 `URSPCUFL`**，因此 v3.4 项目不得将这两列放入 `ur.xpt`；标本化验应走 `LB`/`MB`，非标准补充信息放 `SUPPUR`。
</details>

<details>
<summary><b>Q3.</b> `UR` 的官方 Keys 是什么？为什么对左/右肾数据不填 `URLAT` 会导致严重问题？</summary>

官方 Keys 为：`STUDYID, USUBJID, VISITNUM, URTESTCD, URLOC, URLAT, URDIR`（不含时间点变量）。成对器官（左/右肾、左/右输尿管）在同一访视测同一指标时，如果不填 `URLAT`，不仅语义无法区分左右，还会直接触发官方 Primary Keys 重复冲突。
</details>

<details>
<summary><b>Q4.</b> 在 IG 3.4 官方 Example 1 中，“左肾动脉数量 = 2”的 `URTESTCD` 是什么？“左肾皮质上部手术损伤 = 存在”如何表达三层定位与结果？</summary>

- 左肾动脉数量：`URTESTCD="RNLANUM"`、`URTEST="Number of Renal Arteries"`（不是泛化的 `COUNT`）；
- 左肾皮质上部手术损伤：`URTESTCD="SGDMGIND"`、`URORRES="Y"`、`URSTRESC="Y"`、`URSTRESN` 留空；三层定位为 `URLOC="KIDNEY, CORTEX"`、`URLAT="LEFT"`、`URDIR="SUPERIOR"`。
</details>

<details>
<summary><b>Q5.</b> `UR` 的 `URTESTCD`/`URTEST` 对应哪两个受控术语表？为什么容易在 Define-XML 中写错？</summary>

IG 3.4 原文表标注为 **`(URNSTSCD)`** 和 **`(URNSTS)`**。常见错误是想当然写成 `(URTESTCD)`/`(URTEST)`，导致 Define-XML 与 CDISC 官方 CT 名称不匹配。
</details>

<details>
<summary><b>Q6.</b> `URDY` 在 Generic 通用表（p.286）和 `UR` 专表（p.314）中的 Core 属性有何不同？</summary>

Generic 通用表中 `--DY` 标为 `Exp`，而 **`UR` 专表（p.314）中 `URDY` 为 `Perm`**。编写 Spec 与 Define-XML 时必须以 `UR` 专表为准。
</details>

<details>
<summary><b>Q7.</b> 如果一项肾脏肿瘤在基线被选定为靶病灶，并在治疗期间多次按 RECIST 测量最长径，应该放 `UR` 还是其他域？</summary>

应放 **[[TU_肿瘤识别]] / [[TR_肿瘤结果]]**（肿瘤追踪专门域），**不能**放入 `UR`；`UR` 仅记录非肿瘤追踪目的的泌尿系统形态学与功能发现。
</details>

---

## 相关笔记

- [[00_SDTM教程总索引]]
- [[03_域的分类与数据集结构]]
- [[04_变量角色与Core属性]]
- [[05_变量命名与派生规则]]
- [[06_日期时间与ISO8601]]
- [[07_受控术语与编码]]
- [[09_DefineXML与Pinnacle21]]
- [[10_版本差异_v3.3与v3.4]]
- [[MO_形态学]]
- [[DM_人口学]]
- [[PR_操作与程序]]
- [[LB_实验室检查]]
- [[MB_微生物学样本]]
- [[MS_微生物药敏]]
- [[TU_肿瘤识别]]
- [[TR_肿瘤结果]]
- [[AE_不良事件]]
- [[MH_病史]]
- [[QS_问卷]]
- [[VS_生命体征]]
- [[CV_心血管系统发现]]
- [[MK_肌肉骨骼系统发现]]
- [[NV_神经系统发现]]
- [[OE_眼科检查]]
- [[RE_呼吸系统发现]]
- [[RP_生殖系统发现]]
- [[SUPP_补充限定]]
- [[RELREC_记录关系]]
