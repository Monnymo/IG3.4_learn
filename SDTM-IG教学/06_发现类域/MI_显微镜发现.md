---
title: MI 显微镜发现（Microscopic Findings）
tags:
  - SDTM
  - SDTMIG34
  - 发现类
  - MI
  - Spec参考
category: 发现类域
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
related:
  - "[[00_SDTM教程总索引]]"
  - "[[MB_微生物学样本]]"
  - "[[MS_微生物药敏]]"
  - "[[CP_细胞表型发现]]"
  - "[[LB_实验室检查]]"
  - "[[TU_肿瘤识别]]"
  - "[[TR_肿瘤结果]]"
  - "[[RS_疾病反应与临床分类]]"
  - "[[PR_操作与程序]]"
  - "[[SUPP_补充限定]]"
  - "[[RELREC_记录关系]]"
created: 2026-12-06
updated: 2026-12-20
---

# MI 显微镜发现（Microscopic Findings）

> [!summary] 定位：写 MI Spec 的单点参考手册（无需再翻 IG 3.4）
> - MI 装的是**组织样本在显微镜下的组织病理学、免疫组化（IHC）与染色评分发现**；它**不是**流式细胞表型（**IHC 归 MI，不归 [[CP_细胞表型发现]]**），**不是**血/尿等体液细胞计数（那是 [[LB_实验室检查]]），也**不是**微生物培养鉴定（那是 [[MB_微生物学样本]]）。
> - 本文档完整收录 **SDTMIG v3.4 Section 6.3.5.8（PDF p.263–267）** 的全部元数据、**37 个标准变量 + 1 个官方案例追加变量（`MIDRVFL`）**、**3 条 Assumptions** 与 **3 个官方案例（HER2 / ER Allred / NKX2-1 H-Score + `SUPPMI.MISCELOC`）**。
> - ⚠️ **重点勘误**：已修正旧笔记中的 Core 笔误——对照 IG 3.4 原表（p.265），**`MILOBXFL` = `Exp`、`MIBLFL` = `Perm`**！
> - Excel 可直接复制粘贴的 Spec 模板：[MI_Variables_IG34.csv](../11_Spec模板库/MI_Variables_IG34.csv)（UTF-8 with BOM，37 标准变量 + 1 案例追加变量）。

分类：发现类域 ｜ 总索引：[[00_SDTM教程总索引]] ｜ 核心边界：[[CP_细胞表型发现]]、[[LB_实验室检查]]、[[MB_微生物学样本]] ｜ 肿瘤协同：[[TU_肿瘤识别]]、[[TR_肿瘤结果]]、[[RS_疾病反应与临床分类]]

---

## 1. MI 定位与边界（放什么 / 不放什么）

MI（Microscopic Findings）属于 **Findings（发现类）→ Specimen-based Findings**，专门承载**组织样本经制片染色后的显微镜检查和组织病理学发现（histopathology findings and microscopic evaluations）**，包括采用细胞化学/免疫细胞化学染色评估的生物标志物。

| ✅ 放 MI | ❌ 不放 MI（应放哪里） |
|---|---|
| 肿瘤组织病理诊断（良性/恶性 `MIRESCAT`、组织学类型） | 血液、尿液等**体液样本**的细胞计数/分类/形态 → [[LB_实验室检查]]（Assumption 1 明文规定） |
| **免疫组化（IHC）**生物标志物：`HER2`、`BRCA1`、`TTF1`、`ESTRCPT`（ER）、`NKX2_1`、PD-L1 等 | **流式细胞术/质谱流式**等非显微镜细胞表型分析（IG `CP` 明文排除 IHC）→ [[CP_细胞表型发现]] |
| 特殊染色与半定量评分：Allred 评分、H-Score、染色强度（`0–3+`/`STRONG`）、阳性细胞百分比 | 微生物培养、菌种鉴定、病毒载量、革兰染色 → [[MB_微生物学样本]]；药敏 → [[MS_微生物药敏]] |
| 骨髓、肝、肾、皮肤、肺、乳腺等组织活检切片病理 | 影像学病灶识别与大小测量 → [[TU_肿瘤识别]] / [[TR_肿瘤结果]]；总体疗效评估 → [[RS_疾病反应与临床分类]] |
| 染色方法如 `IHC`、`Crystal violet`、`Safranin`、`Trypan blue`、`Propidium iodide` | 活检、穿刺、手术切除操作本身 → [[PR_操作与程序]] |
| | 亚细胞定位（细胞核 `NUCLEUS` / 细胞质 `CYTOPLASM`）→ [[SUPP_补充限定]]（`SUPPMI.MISCELOC`） |

> [!important] 必记边界：IHC 归 MI，不归 CP！
> SDTMIG v3.4 [[CP_细胞表型发现]]（Section 6.3.5.3, PDF p.200）明确规定：*“nor is it intended for findings originating from microscopic assessment of cells, including those employing immunohistochemical (IHC) techniques.”* **凡是显微镜/切片/IHC 来源的生物标志物表达与染色评分，一律放入 `MI`！**

---

## 2. 数据集级元数据与物理结构（Datasets Spec 直接抄）

### 2.1 `Datasets` 表标准元数据（对齐 IG p.18 与 p.264）

| 元数据属性 | 标准取值 | 备注 |
|---|---|---|
| Dataset Name | `MI` | 域缩写大写 |
| Filename | `mi.xpt` | SAS Transport V5 文件名小写 |
| Dataset Label | `Microscopic Findings` | IG p.18 Dataset-level Metadata；Domain 描述为 `Microscopic Findings — Findings` |
| Class | `FINDINGS` | 发现类（Section 6.3.5.8） |
| Structure | `One record per finding per specimen per subject` | 每个受试者、每个样本、每项显微镜发现一行 |
| Purpose | `Tabulation` | 制表数据集 |
| Repeating | `Yes` | 同一标志物可按比例/强度/总分拆多行 |
| IsReferenceData | `No` | 受试者级数据 |
| Primary Keys（IG p.18） | `STUDYID`, `USUBJID`, `MISPEC`, `MITESTCD` | 业务区分常还需 `MIREFID`、`MIGRPID`、`MITSTDTL`、`MILOC`、`MILAT`、`MIDTC`（实际主键必含 `MISEQ`） |
| 是否有 `--SEQ` | **有**，`MISEQ`（Num，Req） | 受试者内唯一 |
| 配套数据集 | `SUPPMI`（常用 `QNAM=MISCELOC`）、`RELREC` | 常与 [[PR_操作与程序]]、[[BE_生物样本事件]]、[[TU_肿瘤识别]] 联动 |
| 标准变量总数 | **37 个** | **Req 7 / Exp 6 / Perm 24**；**Char 31 / Num 6** |

### 2.2 结构上的 3 个关键特征（与 MB/LB 的重要差异！）

1. **`MISPEC` 是 `Req` 必填**（MB/MS/CP/BS 中都是 `Perm`），每条 MI 记录必须声明样本类型（如 `TISSUE`、`BONE MARROW`）。
2. **`MISPCCND`（样本状态）和 `MILOBXFL`（暴露前最后观测标志）都是 `Exp`**，而 **`MIBLFL` 是 `Perm`**！（旧笔记曾误将 `MIBLFL` 标为 `Exp`，已修正。）
3. **`MITSTDTL` 的 Role 是 `Record Qualifier`**（绑定 `(MIFTSDTL)`），不同于 `MB.MBTSTDTL` 的 `Variable Qualifier`（绑定 `(MBFTSDTL)`）。

---

## 3. 37 个标准变量全量规范表（Variables Spec 直接抄）

### 3.1 功能分组速记导航（6 组共 37 个）

| 分组 | 数量 | 包含变量 |
|---|---|---|
| ① 标识类（Identifier） | 7 | `STUDYID`、`DOMAIN`、`USUBJID`、`MISEQ`、`MIGRPID`、`MIREFID`、`MISPID` |
| ② 主题与分组（Topic / Synonym / Detail / Grouping） | 5 | `MITESTCD`、`MITEST`、`MITSTDTL`、`MICAT`、`MISCAT` |
| ③ 结果类（Result / Status / Vendor） | 9 | `MIORRES`、`MIORRESU`、`MISTRESC`、`MISTRESN`、`MISTRESU`、`MIRESCAT`、`MISTAT`、`MIREASND`、`MINAM` |
| ④ 样本与方法（Specimen / Location / Method） | 6 | `MISPEC`、`MISPCCND`、`MILOC`、`MILAT`、`MIDIR`、`MIMETHOD` |
| ⑤ 标志与评估者（Flags / Evaluator） | 3 | `MILOBXFL`、`MIBLFL`、`MIEVAL` |
| ⑥ 时间类（Timing） | 7 | `VISITNUM`、`VISIT`、`VISITDY`、`TAETORD`、`EPOCH`、`MIDTC`、`MIDY` |

### 3.2 官方物理顺序 37 变量逐字规范表（IG p.264–265）

> 写 Excel Spec 想整列复制粘贴？直接打开：[MI_Variables_IG34.csv](../11_Spec模板库/MI_Variables_IG34.csv)（UTF-8 with BOM，Windows Excel 双击不乱码）。

| # | Variable Name | 官方 Variable Label | Type | CT / Codelist / Format¹ | Role | Core | Spec 常用 Origin | 中文释义与 CDISC Notes 要点 |
| --: | --- | --- | --- | --- | --- | --- | --- | --- |
| 1 | `STUDYID` | Study Identifier | Char | — | Identifier | **Req** | Protocol | 研究唯一编号；全库一致。 |
| 2 | `DOMAIN` | Domain Abbreviation | Char | `MI` | Identifier | **Req** | Assigned | 固定填 `"MI"`。 |
| 3 | `USUBJID` | Unique Subject Identifier | Char | — | Identifier | **Req** | Derived | 全局唯一受试者编号，必须存在于 DM。 |
| 4 | `MISEQ` | Sequence Number | **Num** | — | Identifier | **Req** | Derived | 受试者内唯一序号（可为任意合法数值）。 |
| 5 | `MIGRPID` | Group ID | Char | — | Identifier | Perm | Assigned / Vendor | 把同一受试者域内相关记录绑为一组（非治疗组号），如 Allred/H-Score 多行及 `SUPPMI.MISCELOC` 绑定键。 |
| 6 | `MIREFID` | Reference ID | Char | — | Identifier | Perm | Vendor / CRF | 内部/外部样本编号（如病理条码号、切片 ID）；可关联 `BE`/`BS`/`RELSPEC`。 |
| 7 | `MISPID` | Sponsor-Defined Identifier | Char | — | Identifier | Perm | CRF / Vendor | 申办方参考编号（如 CRF MI 页行号）。 |
| 8 | `MITESTCD` | Microscopic Examination Short Name | Char | `(MITSCD)` | **Topic** | **Req** | Assigned / Vendor | ≤8 字符，字母/数字/下划线，不以数字开头。例：`HER2`、`BRCA1`、`TTF1`、`ESTRCPT`、`NKX2_1`。 |
| 9 | `MITEST` | Microscopic Examination Name | Char | `(MITS)` | **Synonym Qualifier** | **Req** | Assigned / Vendor | ≤40 字符。例：`Human Epidermal Growth Factor Receptor 2`、`Breast Cancer Susceptibility Gene 1`、`Thyroid Transcription Factor 1`。 |
| 10 | `MITSTDTL` | Microscopic Examination Detail | Char | `(MIFTSDTL)` | **Record Qualifier** | Perm | Assigned / Vendor | 染色/评分具体属性（如 `STAINING INTENSITY`、`H SCORE TOTAL SCORE`、`PERCENT POSITIVE CELL`）。⚠️ **Role 为 Record Qualifier**（不同于 MB 的 Variable Qualifier）。 |
| 11 | `MICAT` | Category for Microscopic Finding | Char | `*` | Grouping Qualifier | Perm | Assigned | 相关记录大类。 |
| 12 | `MISCAT` | Subcategory for Microscopic Finding | Char | `*` | Grouping Qualifier | Perm | Assigned | 对 `MICAT` 的再细分。 |
| 13 | `MIORRES` | Result or Finding in Original Units | Char | — | Result Qualifier | **Exp** | Vendor / CRF | 原始病理报告值。派生总分行（如 Allred/H-Score Total）**留空**（见 Ex2/Ex3）。 |
| 14 | `MIORRESU` | Original Units | Char | `(UNIT)` | Variable Qualifier | Perm | Vendor / CRF | `MIORRES` 原始单位（如 `%`）。 |
| 15 | `MISTRESC` | Character Result/Finding in Std Format | Char | — | Result Qualifier | **Exp** | Derived | 标准化字符结果（数值结果同时写入 `MISTRESN`）。例：`STRONG` → `3`、`2+` 保留字符。 |
| 16 | `MISTRESN` | Numeric Result/Finding in Standard Units | **Num** | — | Result Qualifier | Perm | Derived | 数值型标准结果（从 `MISTRESC` 复制）。如 `3`、`25`、`110`；`2+` 留空。 |
| 17 | `MISTRESU` | Standard Units | Char | `(UNIT)` | Variable Qualifier | Perm | Derived | `MISTRESC`/`MISTRESN` 标准单位（如 `%`）。 |
| 18 | `MIRESCAT` | Result Category | Char | `*` | Variable Qualifier | Perm | Assigned / Vendor | 结果分类。例：`MALIGNANT`、`BENIGN`、`POSITIVE`、`NEGATIVE`（Ex1 演示）。 |
| 19 | `MISTAT` | Completion Status | Char | `(ND)` | Record Qualifier | Perm | Vendor / CRF | 有结果须为空；`MIORRES` 为空且未完成时填 `"NOT DONE"`。 |
| 20 | `MIREASND` | Reason Not Done | Char | — | Record Qualifier | Perm | Vendor / CRF | 与 `MISTAT="NOT DONE"` 配套。例：`SAMPLE AUTOLYZED`、`SPECIMEN LOST`。 |
| 21 | `MINAM` | Laboratory/Vendor Name | Char | — | Record Qualifier | Perm | Vendor / Assigned | 提供结果的实验室/病理科/供应商。 |
| 22 | `MISPEC` | Specimen Material Type | Char | `(SPECTYPE)` | Record Qualifier | **Req** | CRF / Vendor | 观察对象/样本类型（如 `TISSUE`、`BLOOD`、`BONE MARROW`）。⚠️ **MI 中为 Req 必填**。 |
| 23 | `MISPCCND` | Specimen Condition | Char | `(SPECCOND)` | Record Qualifier | **Exp** | Vendor / CRF | 样本状态（如 `AUTOLYZED`）。⚠️ **MI 中为 Exp**。 |
| 24 | `MILOC` | Specimen Collection Location | Char | `(LOC)` | Record Qualifier | Perm | CRF / Vendor | 采集解剖部位（如 `LUNG`、`BREAST`、`KNEE JOINT`、`ARM`、`THIGH`）。 |
| 25 | `MILAT` | Specimen Laterality within Subject | Char | `(LAT)` | Variable Qualifier | Perm | CRF / Vendor | 侧别（`LEFT`、`RIGHT`、`BILATERAL`）。 |
| 26 | `MIDIR` | Specimen Directionality within Subject | Char | `(DIR)` | Variable Qualifier | Perm | CRF / Vendor | 方向（`DORSAL`、`PROXIMAL`）。 |
| 27 | `MIMETHOD` | Method of Test or Examination | Char | `(METHOD)` | Record Qualifier | Perm | Vendor / CRF | 检查技术或染色方法。例：`IHC`、`Crystal violet`、`Safranin`、`Trypan blue`、`Propidium iodide`。 |
| 28 | `MILOBXFL` | Last Observation Before Exposure Flag | Char | `(NY)` | Record Qualifier | **Exp** | Derived | `DM.RFXSTDTC` 之前最后一次非缺失观测（`"Y"` 或空）。⚠️ **IG 3.4 原表 Core 为 `Exp`**。 |
| 29 | `MIBLFL` | Baseline Flag | Char | `(NY)` | Record Qualifier | Perm | Derived | 基线标志（`"Y"` 或空），为向后兼容保留；统计基线以 ADaM 为准。⚠️ **IG 3.4 原表 Core 为 `Perm`（非 Exp）**。 |
| 30 | `MIEVAL` | Evaluator | Char | `(EVAL)` | Record Qualifier | Perm | CRF / Vendor | 评估者角色（如 `PATHOLOGIST`、`PEER REVIEW`、`SPONSOR PATHOLOGIST`）。 |
| 31 | `VISITNUM` | Visit Number | **Num** | — | **Timing** | **Exp** | CRF / Derived | 访视编号（数值型，排序用）。 |
| 32 | `VISIT` | Visit Name | Char | — | **Timing** | Perm | CRF / Derived | 方案访视名。 |
| 33 | `VISITDY` | Planned Study Day of Visit | **Num** | — | **Timing** | Perm | TV / Derived | 计划访视研究日。 |
| 34 | `TAETORD` | Planned Order of Element within Arm | **Num** | — | **Timing** | Perm | Derived | 评估所在元素在臂内的计划顺序。 |
| 35 | `EPOCH` | Epoch | Char | `(EPOCH)` | **Timing** | Perm | Derived | 样本采集所属试验阶段。 |
| 36 | `MIDTC` | Date/Time of Specimen Collection | Char | `ISO 8601 datetime or interval` | **Timing** | **Exp** | CRF / Vendor | **样本采集**日期时间（非病理报告签发日）。 |
| 37 | `MIDY` | Study Day of Specimen Collection | **Num** | — | **Timing** | Perm | Derived | 相对 `DM.RFSTDTC` 的样本采集研究日（无第 0 天）。 |

### 3.3 官方案例 Ex2 & Ex3 实际使用的追加变量

| Variable Name | 官方 Variable Label | Type | CT | Role | Core | 说明与勘误 |
| --- | --- | --- | --- | --- | --- | --- |
| `MIDRVFL` | Derived Flag | Char | `(NY)` | Record Qualifier | Perm | 未列入 37 变量规范表（Assumption 3 提示 `--DRVFL` 一般不用），但在 **Ex2**（正确拼写 **`MIDRVFL`**）与 **Ex3**（表头误拼 `MIDRVL`）中用于标记派生总分行（`Y`）。如项目需要标记申办方派生总分，按 Findings 通用观察类规则合理追加并在 cSDRG 说明。 |

---

## 4. 受控术语（CT）摘要与常用 `SUPPMI` 清单

### 4.1 `MI` 核心绑定的官方代码表

| Codelist | 绑定变量 | 典型 Submission Value / 示例 | 避坑提醒 |
| --- | --- | --- | --- |
| `(MITSCD)` / `(MITS)` | `MITESTCD`、`MITEST` | `HER2` / `Human Epidermal Growth Factor Receptor 2`；`BRCA1` / `Breast Cancer Susceptibility Gene 1`；`TTF1` / `Thyroid Transcription Factor 1`；`ESTRCPT` / `Estrogen Receptor`；`NKX2_1` / `NK2 Homeobox 1` | 注意 `MITESTCD` ≤8 字符（`NKX2_1` 用下划线替代连字符） |
| `(MIFTSDTL)` | `MITSTDTL` | `STAINING INTENSITY`、`ALLRED PROPORTION POSITIVE SCORE`、`ALLRED STAINING INTENSITY SCORE`、`ALLRED TOTAL SCORE`、`H SCORE STAINING INTENSITY 0`..`3+`、`H SCORE TOTAL SCORE`、`PERCENT POSITIVE CELL` | 不要把 `IHC` 写进 `MITSTDTL`（`IHC` 进 `MIMETHOD`） |
| `(SPECTYPE)` | `MISPEC` | `TISSUE`、`BONE MARROW`、`BLOOD` | **`MISPEC` 为 `Req` 必填**；但血/尿常规细胞学按 Assumption 1 进 `LB` |
| `(SPECCOND)` | `MISPCCND` | `AUTOLYZED` | **`MISPCCND` 为 `Exp`** |
| `(LOC)` / `(LAT)` / `(DIR)` | `MILOC`、`MILAT`、`MIDIR` | `BREAST`、`LUNG`、`KNEE JOINT`；`LEFT`/`RIGHT`/`BILATERAL`；`DORSAL`/`PROXIMAL` | 成对器官务必填 `MILAT` |
| `(METHOD)` | `MIMETHOD` | `IHC`、`Crystal violet`、`Safranin`、`Trypan blue`、`Propidium iodide` | IHC 明确放 MI |
| `(UNIT)` | `MIORRESU`、`MISTRESU` | `%` | H-Score / Allred 评分无单位 |
| `(EVAL)` | `MIEVAL` | `PATHOLOGIST`、`PEER REVIEW`、`SPONSOR PATHOLOGIST` | 派生行或纯仪器值留空 |
| `(ND)` / `(NY)` / `(EPOCH)` | `MISTAT`、`MILOBXFL`/`MIBLFL`、`EPOCH` | `NOT DONE` / 空；`Y` / 空；`SCREENING` 等 | 标志列仅 `Y`/空 |

### 4.2 标准 `SUPPMI` 限定词（IG Ex2 & Ex3）

| `QNAM` | `QLABEL` | `IDVAR` | 示例 `QVAL` | `QORIG` | 适用场景 |
| --- | --- | --- | --- | --- | --- |
| **`MISCELOC`** | `Subcellular Location` | **`MIGRPID`** | `NUCLEUS`（细胞核）、`CYTOPLASM`（细胞质） | `CRF` | IHC 染色亚细胞定位（Ex2/Ex3 官方示范） |

---

## 5. IG 3.4 官方 3 条 Assumptions 逐条全量精讲（PDF p.265）

| 编号 | 主题 | 官方规则核心内容与 Spec 落地要求 |
| --- | --- | --- |
| **1** | 组织病理与体液边界 | 本域存放**组织样本（tissue samples）的显微镜检查发现**（通常经染色制片）。血液、尿液等**体液中的细胞检查**归为临床检验，应存入 **[[LB_实验室检查]]**。通过组织学/组织病理学检查（采用细胞化学/免疫细胞化学染色，如 IHC）评估的生物标志物存入 **MI**。 |
| **2** | 生物标志物拆分规范 | 在 MI 中表示生物标志物结果时：**`MITESTCD`** 反映目标标志物（如 `"BRCA1"`、`"HER2"`、`"TTF1"`），**`MITSTDTL`** 进一步描述染色结果细节（如 `"H SCORE TOTAL SCORE"`、`"STAINING INTENSITY"`、`"PERCENT POSITIVE CELL"`）。 |
| **3** | 通常不用的限定词 | 可按需追加任意 Identifier、Timing 或 Findings 通用观察类限定词；但以下限定词通常不在 MI 中使用：`--POS`、`--MODIFY`、`--ORNRLO`、`--ORNRHI`、`--STNRLO`、`--STNRHI`、`--STNRC`、`--NRIND`、`--LEAD`、`--CSTATE`、`--BLFL`、`--FAST`、`--DRVFL`、`--LLOQ`、`--ULOQ`。 |

> [!warning] IG 3.4 原文 `MI` 2 处容易踩坑的细节
> 1. **`MILOBXFL` vs `MIBLFL` Core**：规范表（p.265）明确为 **`MILOBXFL` = `Exp`**、**`MIBLFL` = `Perm`**（且 Assumption 3 建议通常不用 `--BLFL`）。*旧笔记第 3.7/8 节曾误将 `MIBLFL` 写成 `Exp`，本次已彻底修正！*
> 2. **Ex3 `mi.xpt` 表头拼写笔误（p.267）**：原文将 `MIDRVFL` 误印为 **`MIDRVL`**（少字母 `F`）；正确变量名见 Ex2：`MIDRVFL`（且注意它不在 37 变量规范表中）。

---

## 6. 核心难点深度剖析：IHC 报告拆解四步法

收到一份免疫组化（IHC）病理报告时，按以下 4 步拆解为标准 MI 记录：

1. **定主题 `MITESTCD`/`MITEST`**：测什么标志物就写什么（`HER2`、`ESTRCPT`、`NKX2_1`），**绝不要把 `IHC` 当测试名**（`IHC` 进 `MIMETHOD`）。
2. **拆属性 `MITSTDTL`**：把同一标志物的“比例分 / 强度等级 / 各强度细胞占比 / 派生总分（Allred Total 或 H-Score）”拆成**多行**，每行一个 `MITSTDTL`。
3. **编组 `MIGRPID`**：同一份切片、同一标志物（及同一亚细胞定位）的所有行共享同一个 **`MIGRPID`**；若同时测了左乳与右乳、或同时判读了核与质，必须拆成不同 `MIGRPID`。亚细胞定位挂 `SUPPMI`：`IDVAR="MIGRPID"`、`QNAM="MISCELOC"`。
4. **分结果落点**：
   - 字符/分级结果（`0`、`2+`）：`MISTRESC` 保留字符；可转纯数字（如 `STRONG` → `3`、`25%` → `25`）时同步填 `MISTRESN`；
   - **申办方派生总分**（如 Allred Total = 比例分 + 强度分，H-Score = `0×%0 + 1×%1+ + 2×%2+ + 3×%3+`）：**`MIORRES` 留空**，`MISTRESC`/`MISTRESN` 填总分（若为病理医生直接报出的总分则属 Collected，填入 `MIORRES`）；
   - 定性结论（如 HER2 `0`/`1+` → `NEGATIVE`、`2+`/`3+` → `POSITIVE`；肿瘤 `MALIGNANT`/`BENIGN`）放入 `MIRESCAT`。

---

## 7. IG 3.4 官方 3 个 Examples 全量精编（PDF p.266–267）

### Example 1：HER2 IHC 染色强度与阴/阳性分类（`MIRESCAT`）〔p.266〕

规则：0–1+ 归为 `NEGATIVE`，2+–3+ 归为 `POSITIVE`。

| USUBJID | MISEQ | MITESTCD | MITEST | MITSTDTL | MIORRES | MISTRESC | MIRESCAT | MISPEC | MILOC | MIMETHOD | VISIT | MIDTC |
| --- | ---: | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| `ABC-1001` | 1 | `HER2` | Human Epidermal Growth Factor Receptor 2 | `STAINING INTENSITY` | `0` | `0` | `NEGATIVE` | `TISSUE` | `BREAST` | `IHC` | `SCREENING` | `2001-06-15` |
| `ABC-2002` | 1 | `HER2` | Human Epidermal Growth Factor Receptor 2 | `STAINING INTENSITY` | `2+` | `2+` | `POSITIVE` | `TISSUE` | `BREAST` | `IHC` | `SCREENING` | `2001-06-15` |

### Example 2：雌激素受体（ER）Allred 评分 + `SUPPMI.MISCELOC`〔p.266〕

Allred 总分 = 比例阳性分（0–5）+ 染色强度分（None=0, Weak=1, Intermediate=2, Strong=3）。派生总分行 **`MIORRES` 留空**，`MIDRVFL=Y`。

**`mi.xpt`**（`USUBJID=ABC-1001`，`MISPEC=TISSUE`，`MILOC=BREAST`，`MIMETHOD=IHC`，`VISIT=SCREENING`，`MIDTC=2001-06-15`）：

| MISEQ | MIGRPID | MITESTCD | MITEST | MITSTDTL | MIORRES | MISTRESC | MISTRESN | MIDRVFL |
| ---: | --- | --- | --- | --- | --- | --- | ---: | --- |
| 1 | `1` | `ESTRCPT` | Estrogen Receptor | `ALLRED PROPORTION POSITIVE SCORE` | `3` | `3` | 3 | |
| 2 | `1` | `ESTRCPT` | Estrogen Receptor | `ALLRED STAINING INTENSITY SCORE` | `STRONG` | `3` | 3 | |
| 3 | `1` | `ESTRCPT` | Estrogen Receptor | `ALLRED TOTAL SCORE` | | `6` | 6 | `Y` |

**`suppmi.xpt`**：`IDVAR="MIGRPID"`, `IDVARVAL="1"`, `QNAM="MISCELOC"`, `QLABEL="Subcellular Location"`, `QVAL="NUCLEUS"`, `QORIG="CRF"`。

### Example 3：NKX2-1（TTF1）H-Score（0–300）+ `SUPPMI.MISCELOC`〔p.267〕

`H-Score = 0×25 + 1×40 + 2×35 + 3×0 = 110`（注：原文 `MIDRVL` 已正名为 `MIDRVFL`）。

**`mi.xpt`**（`USUBJID=ABC-1001`，`MISPEC=TISSUE`，`MILOC=LUNG`，`MIMETHOD=IHC`，`VISIT=SCREENING`，`MIDTC=2001-06-15`）：

| MISEQ | MIGRPID | MITESTCD | MITEST | MITSTDTL | MIORRES | MIORRESU | MISTRESC | MISTRESN | MISTRESU | MIDRVFL |
| ---: | --- | --- | --- | --- | --- | --- | --- | ---: | --- | --- |
| 1 | `1` | `NKX2_1` | NK2 Homeobox 1 | `H SCORE STAINING INTENSITY 0` | `25` | `%` | `25` | 25 | `%` | |
| 2 | `1` | `NKX2_1` | NK2 Homeobox 1 | `H SCORE STAINING INTENSITY 1+` | `40` | `%` | `40` | 40 | `%` | |
| 3 | `1` | `NKX2_1` | NK2 Homeobox 1 | `H SCORE STAINING INTENSITY 2+` | `35` | `%` | `35` | 35 | `%` | |
| 4 | `1` | `NKX2_1` | NK2 Homeobox 1 | `H SCORE STAINING INTENSITY 3+` | `0` | `%` | `0` | 0 | `%` | |
| 5 | `1` | `NKX2_1` | NK2 Homeobox 1 | `H SCORE TOTAL SCORE` | | | `110` | 110 | | `Y` |

**`suppmi.xpt`**：`IDVAR="MIGRPID"`, `IDVARVAL="1"`, `QNAM="MISCELOC"`, `QLABEL="Subcellular Location"`, `QVAL="CYTOPLASM"`, `QORIG="CRF"`。

---

## 8. Spec 撰写与 SAS 编程派生实战手册

### 8.1 MI Spec 5 张表必检清单

| 工作表 | 必检项 |
| --- | --- |
| **`Datasets`** | `MI` / `Microscopic Findings` / `FINDINGS` / `Tabulation` / 结构与 Key 对齐 Section 6.3.5.8。 |
| **`Variables`** | 按 37 列顺序；必核 **`MISPEC`=`Req`**、**`MISPCCND`=`Exp`**、**`MILOBXFL`=`Exp`**、**`MIBLFL`=`Perm`**、**`MITSTDTL` Role = `Record Qualifier`**。若建 `MIDRVFL` 须在 cSDRG 说明出处。 |
| **`Methods`** | 写明 `MITESTCD`/`MITSTDTL` 映射、强度分值转换（如 `STRONG`→`3`）、Allred/H-Score 派生公式（并留空 `MIORRES`）、`MIGRPID` 编组规则、`MILOBXFL` 分组键、`MIDY` 算法。 |
| **`CodeLists`** | `(MITSCD)`、`(MITS)`、`(MIFTSDTL)`、`(SPECTYPE)`、`(SPECCOND)`、`(LOC)`、`(LAT)`、`(DIR)`、`(METHOD)`、`(EVAL)`、`(UNIT)`。 |
| **`ValueLevel`** | 按 `MITESTCD` + `MITSTDTL` 区分评分类型、单位（`%` vs 无单位）及 `MIRESCAT` 规则；`SUPPMI` 定义 `MISCELOC`。 |

### 8.2 SAS 派生核心模板（Allred / H-Score / `MILOBXFL`）

> 运行前先编译 [[06_日期时间与ISO8601]] §13.2 的 `%ig_time` 和 `%ig_pre`。核对时间精度、时区与同刻记录的顺序后再汇总。

> **实跑核查**　先编译 [[06_日期时间与ISO8601]] §13.2 的 `%calc_sdtm_dy`、`%ig_time` 和 `%ig_pre`。输入按研究和受试者合入 DM.RFSTDTC 和 RFXSTDTC。

```sas
/* 1. H-Score 自动汇总派生（同一 usubjid + migrpid + mitestcd） */
proc sql;
    create table hscore_drv as
    select studyid, domain, usubjid, migrpid, mirefid, mitestcd, mitest,
           "H SCORE TOTAL SCORE" as mitstdtl length=60,
           "" as miorres length=200,
           sum(
               case
                   when r.mitstdtl = "H SCORE STAINING INTENSITY 0"  then 0 * mistresn
                   when r.mitstdtl = "H SCORE STAINING INTENSITY 1+" then 1 * mistresn
                   when r.mitstdtl = "H SCORE STAINING INTENSITY 2+" then 2 * mistresn
                   when r.mitstdtl = "H SCORE STAINING INTENSITY 3+" then 3 * mistresn
                   else 0
               end
           ) as _hscore,
           mispec, mispccnd, miloc, milat, midir, mimethod,
           visitnum, visit, midtc, midy
    from mi_raw as r
    where r.mitstdtl like "H SCORE STAINING INTENSITY %"
    group by studyid, domain, usubjid, migrpid, mirefid, mitestcd, mitest,
             mispec, mispccnd, miloc, milat, midir, mimethod, visitnum, visit, midtc, midy
    having count(*)=4 and count(distinct r.mitstdtl)=4 and count(r.mistresn)=4
       and sum(case when r.mitstdtl in ("H SCORE STAINING INTENSITY 0",
            "H SCORE STAINING INTENSITY 1+","H SCORE STAINING INTENSITY 2+",
            "H SCORE STAINING INTENSITY 3+") then 1 else 0 end)=4;
quit;

data hscore_drv;
    length mistresc $200;
    set hscore_drv(rename=(_hscore=mistresn));
    mistresc = strip(put(mistresn, best.));
    midrvfl  = "Y"; /* 本例保留总分的派生标识，原始强度分量不赋值。 */
run;

/* 2. MILOBXFL 派生（Core=Exp：RFXSTDTC 之前最后一次非缺失观测） */
/* mi_all 含待评估行、合入的 DM.RFXSTDTC 及稳定顺序 mi_tmp_ord。 */
data mi_lobx_pre;
    length milobxfl $1;
    set mi_all;
    %calc_sdtm_dy(dtc=midtc,outdy=midy)
    drop rfstdtc;
    call missing(milobxfl);
    %ig_pre(midtc,mistresc,_cand)
run;
proc sort data=mi_lobx_pre;
    by studyid usubjid mitestcd mitstdtl mispec miloc milat _cand _obs_dt mi_tmp_ord;
run;
data mi_lobx;
    set mi_lobx_pre;
    by studyid usubjid mitestcd mitstdtl mispec miloc milat _cand;
    if _cand=1 and last._cand then milobxfl='Y';
    drop _cand _obs_dt mi_tmp_ord;
run;
```

---

## 9. 与其他域的跨表一致性勾稽矩阵

| 关联域 | 关键勾稽规则（QC 必查） |
| --- | --- |
| [[DM_人口学]] | `USUBJID` ∈ `DM.USUBJID`；`MIDY` 基于 `DM.RFSTDTC`（无 0）；`MILOBXFL` 基于 `DM.RFXSTDTC`。 |
| [[CP_细胞表型发现]] | 核查无越界：**凡显微镜/IHC 结果须在 `MI`**，流式细胞术表型在 `CP`。 |
| [[LB_实验室检查]] | 体液（血、尿、脑脊液）常规细胞学/形态学应在 `LB`；组织切片病理在 `MI`。 |
| [[MB_微生物学样本]] | 微生物培养/鉴定/革兰染色进 `MB`；组织病理进 `MI`；同一组织样本同时产出时用 `--REFID` 或 `RELREC` 关联。 |
| [[TU_肿瘤识别]] / [[TR_肿瘤结果]] / [[RS_疾病反应与临床分类]] | 肿瘤研究中 `PR`（活检）→ `MI`（病理/IHC）→ `TU`/`TR`（影像病灶与测量）→ `RS`（总体疗效评估），四条线清晰分离，按需用 `RELREC` 关联。 |
| [[PR_操作与程序]] | 活检/切除操作在 `PR`，结果在 `MI`；`MIDTC` 应与活检采样日对齐。 |
| [[SUPP_补充限定]] | `SUPPMI` 的 `QNAM="MISCELOC"` 如绑定 `IDVAR="MIGRPID"`，核查同组记录确属同一亚细胞定位。 |

---

## 10. 常见错误清单 + Pinnacle 21 核查对照与 cSDRG 说明模板

**评分的单位与派生标志**（§6.3.5.8，第 264–267 页）　在同一检项下，染色强度各分量用百分比，H-score 总分无单位。FDA 2508.1 可能在总分行提示 SD0029，不可把分量的百分号复制给总分。按 IG 示例选择附加 MIDRVFL 时，按 Findings 顺序放在标志组内，排在访视与时间变量之前。SD1075 提示需确认是否采用该变量，SD1079 则要另查列顺序。用 MITSTDTL 区分分量与总分，并在 Define 的算法中写清强度权重。



### 10.1 高频错误快速自查表

| 类别 | 典型错误 | 正确做法 |
| --- | --- | --- |
| **Core 误写** | **`MISPEC` 留空**；把 **`MILOBXFL` 写成 Perm** 或把 **`MIBLFL` 写成 Exp** | 对照 IG 3.4 原表：`MISPEC`=`Req`、`MISPCCND`=`Exp`、`MILOBXFL`=`Exp`、`MIBLFL`=`Perm` |
| **错域** | 把 IHC 放进 `CP`；把血/尿细胞计数放进 `MI`；把微生物培养放进 `MI` | IHC → `MI`；体液细胞学 → `LB`；微生物 → `MB` |
| **Role** | 把 `MITSTDTL` 的 Role 照抄 `MB` 写成 `Variable Qualifier` | `MI.MITSTDTL` Role 必须为 **`Record Qualifier`** |
| **结果** | 派生总分行（Allred/H-Score）仍填了 `MIORRES`；把 `2+` 塞进 `MISTRESN` | 派生总分 `MIORRES` 留空；字符评分留空 `MISTRESN` |
| **部位** | 乳腺/肺/肾等成对器官漏填 `MILAT` | 填 `LEFT`/`RIGHT`/`BILATERAL` |
| **变量名** | 照抄 Ex3 表头拼错 **`MIDRVL`** | 正确变量名为 **`MIDRVFL`**（且注意不在规范表，若添加须说明） |
| **时间** | `MIDTC` 填成病理报告签发日；`MIDY` 出现 `0` | `MIDTC` 填样本采集时间；无第 0 天 |
| **评估者** | 给纯派生总分行填 `MIEVAL='PATHOLOGIST'` | 派生行 `MIEVAL` 留空（见 Ex2/Ex3） |

### 10.2 高频 Pinnacle 21 提示与 cSDRG 话术

| P21 提示方向（参考 ID） | 常见原因 | 处理与 cSDRG 说明模板 |
| --- | --- | --- |
| `SD0002`（`MISPEC` 缺失） | 从 LB 习惯漏填样本类型 | **真错，必改**（`MISPEC` 为 `Req`） |
| `SD0063`（Role / Core 不一致） | `MITSTDTL` Role 错写、`MILOBXFL`/`MIBLFL` Core 颠倒 | 对照第 3.2 节逐字修正 |
| `SD1075`（FDA 2508.1） | §6.3.5.8 假设 3 将 `--DRVFL` 列为通常不用 | §4.1.5 允许有依据的使用。第 266–267 页示例区分派生总分和原始分量。ABC-001 删除标志后总分行改报 SD0047，故本例只给派生总分赋 `Y`，在 Define 和 cSDRG 中解释。 |
| `SD1076`（`MILOBXFL` 缺失） | `MILOBXFL` 为 `Exp` 但未生成或未解释 | 按 `RFXSTDTC` 派生；若全研究无暴露前组织样本，在 cSDRG 说明原因 |
| `SD1077`（`MISTAT` 与结果矛盾） | `NOT DONE` 与 `MIORRES` 并存 | **真错，必改** |

---

## 11. SDTMIG v3.4 vs v3.3 差异清单（对照 Appendix E）

> **Appendix E 说明**：SDTMIG v3.4 Appendix E 未单独列出 Section 6.3.5.8（MI）的专属变更条目，MI 的 37 变量结构与 v3.3 保持稳定；关键更新如下：

| 变更项 | SDTMIG v3.3 | SDTMIG v3.4 | Spec 升级动作 |
| --- | --- | --- | --- |
| **章节归类** | Findings 独立小节 | 归入新增 **Section 6.3.5 Specimen-based Findings Domains** | 更新 Spec 引用章节号 |
| **变量数 / Core** | 37 变量 | **37 变量不变**：`MISPEC`=`Req`、`MISPCCND`=`Exp`、**`MILOBXFL`=`Exp`**、**`MIBLFL`=`Perm`** | 务必修正旧资料中误写 `MIBLFL=Exp` 的错误 |
| **与新增 `CP` 域的边界** | 无 `CP` 域 | v3.4 新增 [[CP_细胞表型发现]]，并明确 **IHC 仍归 `MI`、不归 `CP`** | 多组学/肿瘤项目 Spec 评审明确划分 `MI` vs `CP` |
| **ISO 8601 格式粒度** | 笼统 `ISO 8601` | 细化为 `ISO 8601 datetime or interval` | 同步更新 Variables Spec 格式列 |
| **CT 复核** | 旧版 CT | 复核 `(MITSCD)`、`(MITS)`、`(MIFTSDTL)`、`(SPECTYPE)`、`(METHOD)` | 对齐项目锁定 CT Excel |

项目级全库版本差异见 [[10_版本差异_v3.3与v3.4]]。

---

## 12. 原文页码速查与进阶自测题

### 12.1 原文页码速查（`SDTMIG_v3.4.pdf`）

| 内容 | PDF 页码 |
| --- | --- |
| Dataset-level Metadata 总表（`MI` Structure & Keys） | 18 |
| `CP` 排除 IHC 边界说明（Section 6.3.5.3） | 200 |
| 6.3.5.8 MI Description & Specification（37 变量） | 263–265 |
| MI Assumptions 1–3（组织 vs 体液、标志物拆分、不用限定词） | 265 |
| Example 1（HER2 IHC 强度与 `MIRESCAT`） | 266 |
| Example 2（ER Allred 评分 + `MIDRVFL` + `SUPPMI.MISCELOC`） | 266 |
| Example 3（NKX2-1 / TTF1 H-Score + `SUPPMI.MISCELOC`） | 267 |
| Appendix E 修订历史（通用条款 & Section 6.3.5 新增） | 452, 456 |

### 12.2 进阶自测题（7 题，点击展开答案）

> [!question]- 题 1：在 SDTMIG v3.4 `MI` 规范表中，`MILOBXFL`、`MIBLFL`、`MISPEC`、`MISPCCND` 的 Core 分别是什么？
> `MISPEC` = **`Req`**；`MISPCCND` = **`Exp`**；**`MILOBXFL` = `Exp`**；**`MIBLFL` = `Perm`**（切勿再沿用旧笔记把 `MIBLFL` 写成 `Exp`）。

> [!question]- 题 2：SDTMIG v3.4 新增了 `CP`（细胞表型发现）域，免疫组化（IHC）测出的 PD-L1 / HER2 应该进 `CP` 还是 `MI`？
> **进 `MI`。** `CP`（Section 6.3.5.3, PDF p.200）明确规定不用于显微镜细胞评估及采用 IHC 技术的发现；`MI` Assumption 1 明确规定组织病理学与细胞化学/免疫细胞化学染色标志物存入 `MI`。

> [!question]- 题 3：血液/尿液里的红白细胞形态和骨髓活检组织的切片病理，分别进哪个域？
> 血/尿等**体液细胞学**按 Assumption 1 归为常规实验室检查，进 **[[LB_实验室检查]]**；**组织块制片染色**（如骨髓活检、肿瘤切片）进 **`MI`**。

> [!question]- 题 4：`MI` 中派生出的 Allred Total Score 或 H-Score 记录，`MIORRES` 应该怎么填？`MIDRVFL` 在规范表里吗？
> 派生总分行的 **`MIORRES` 留空**，数值写入 `MISTRESC` 和 `MISTRESN`（见 Ex2 Row 3 与 Ex3 Row 5）。**`MIDRVFL` 不在 37 变量规范表中**（且 Ex3 表头原文误拼为 `MIDRVL`），若项目决定添加，须在 Define-XML / cSDRG 中说明其源自 SDTM v2.0 Findings 类及官方 Ex2/Ex3。

> [!question]- 题 5：IHC 报告同时注明染色发生在“细胞核（Nucleus）”，该信息放在 `MI` 的哪一列？
> `MI` 无亚细胞定位标准变量；按官方 Ex2/Ex3 示范，放入 **`SUPPMI`**：`IDVAR="MIGRPID"`、`IDVARVAL=<对应组号>`、`QNAM="MISCELOC"`、`QLABEL="Subcellular Location"`、`QVAL="NUCLEUS"`。

> [!question]- 题 6：为什么在肿瘤研究 `MI` 里 `MIGRPID` 特别重要？左右乳腺各做了一次 HER2 检测能共享同一个 `MIGRPID` 吗？
> `MIGRPID` 把同一份切片、同一标志物的多项评分行（如比例分、强度分、总分）以及对应的 `SUPPMI.MISCELOC` 绑成逻辑组。**左右乳腺不能共享同一个 `MIGRPID`**，必须拆成两组并用 `MILAT="LEFT"` / `"RIGHT"` 区分。

> [!question]- 题 7：在 Define-XML 里填写 `MI.MITSTDTL` 时，其 Role 和 Codelist 是什么？能直接复制 `MB.MBTSTDTL` 吗？
> **不能复制！** `MI.MITSTDTL` 的 Role 是 **`Record Qualifier`**，绑定 **`(MIFTSDTL)`**；而 `MB.MBTSTDTL` 的 Role 是 `Variable Qualifier`，绑定 `(MBFTSDTL)`。

---

## 相关笔记

- [[00_SDTM教程总索引]]
- [[CP_细胞表型发现]]（IHC 边界对照）
- [[MB_微生物学样本]] / [[MS_微生物药敏]]
- [[LB_实验室检查]]
- [[TU_肿瘤识别]] / [[TR_肿瘤结果]] / [[RS_疾病反应与临床分类]]
- [[PR_操作与程序]] / [[DM_人口学]] / [[SUPP_补充限定]] / [[RELREC_记录关系]]
- [[06_日期时间与ISO8601]] / [[07_受控术语与编码]] / [[09_DefineXML与Pinnacle21]] / [[10_版本差异_v3.3与v3.4]]
