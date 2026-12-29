---
title: CP 细胞表型发现（Cell Phenotype Findings）
updated: 2026-12-20
created: 2026-12-06
tags:
  - SDTM
  - SDTMIG34
  - 发现类
  - CP
  - 细胞表型
  - 流式细胞术
  - Spec参考
category: 发现类域
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
related:
  - "[[00_SDTM教程总索引]]"
  - "[[DM_人口学]]"
  - "[[LB_实验室检查]]"
  - "[[BS_生物样本发现]]"
  - "[[BE_生物样本事件]]"
  - "[[RELSPEC_相关样本_v3.4]]"
  - "[[GF_基因组学发现]]"
  - "[[IS_免疫原性样本评估]]"
  - "[[MI_显微镜发现]]"
  - "[[EX_暴露]]"
  - "[[PR_操作与程序]]"
  - "[[SUPP_补充限定]]"
  - "[[RELREC_记录关系]]"
  - "[[09_DefineXML与Pinnacle21]]"
  - "[[10_版本差异_v3.3与v3.4]]"
---

# CP 细胞表型发现（Cell Phenotype Findings）

> 域规范表 [IG 第 200 页](../../SDTMIG_v3.4.pdf#page=200) 至 [IG 第 204 页](../../SDTMIG_v3.4.pdf#page=204) · [来源索引](../../SDTMIG_v3.4_来源索引.md) · [变量与数据集出处](../../SDTMIG_v3.4_来源文件/变量逐行出处.md) · [规则及行号](../../SDTMIG_v3.4_来源文件/校验规则出处.md)
> 页码对应 IG 原表。中文释义、来源候选项、长度和项目示例包含教学补充。

> [!summary] 定位：写 CP Spec 的单点参考手册（无需再翻 IG 3.4）
> - **CP（Cell Phenotype Findings）** 是 **SDTMIG v3.4 全新引入** 的 Findings 域，专门存放**游离组织样本（全血、体液、骨髓穿刺液）或单细胞/颗粒悬液**中，基于**标志物表达**对细胞表型、谱系、亚群、细胞状态与功能进行表征的检测结果（如流式细胞术免疫表型、单标志物定量表达 `MdFI`/`MESF`、细胞功能活化、靶点/受体占用率）。
> - 本文档完整收录 **SDTMIG v3.4 Section 6.3.5.3（PDF 第 199–220 页）** 及 **Appendix E（PDF 第 453、456 页）** 的全部元数据、**62 个标准变量逐字规范**（含官方 Example 4/8 追加使用的 `CPREPNUM`）、**17 组 CT 摘要**、**10 条 Assumptions（含标记字符串 8 条格式铁律与原文疑点核对）**、**设门/亚群/受体占用专题剖析**、**9 个官方案例导览与精选实录**、**Spec 要点**、**跨表勾稽**、**P21/cSDRG 模板**、**v3.4 vs v3.3 对照** 与 **8 道折叠自测题**。
> - Excel 可直接复制粘贴的 Spec 模板：[CP_Variables_IG34.csv](../11_Spec模板库/CP_Variables_IG34.csv)（UTF-8 with BOM，62 标准变量 + `CPREPNUM` 扩展变量）。

分类：发现类域 ｜ 总索引：[[00_SDTM教程总索引]] ｜ 相关：[[DM_人口学]]、[[LB_实验室检查]]、[[BS_生物样本发现]]、[[BE_生物样本事件]]、[[RELSPEC_相关样本_v3.4]]、[[GF_基因组学发现]]、[[IS_免疫原性样本评估]]、[[MI_显微镜发现]]、[[SUPP_补充限定]]、[[RELREC_记录关系]]

---

## 1. CP 定位与边界（放什么 / 不放什么）

**核心判准（Assumption 1–2）**：CP **仅用于**包含“**基于细胞标志物识别或限定特定细胞群**”这一表型分群组件的检测，且当前仅针对**游离组织样本（blood、other body fluids、bone marrow aspirates）与单细胞/颗粒悬液**建模，**暂不适用于实体组织切片**。

| ✅ 放 CP | ❌ 不放 CP（应放哪里） |
|---|---|
| 流式细胞术（Flow Cytometry）、CyTOF 免疫表型分群（计数、占淋巴/白细胞比例、比值） | 常规血常规白细胞分类（中性粒/淋巴/单核 %）、生化、尿常规 → [[LB_实验室检查]] |
| 单标志物定量表达（如 `CD99 Expression`、`CD83 Expression` 的 `MdFI`/`MESF`） | 样本载体自身属性与质量（体积、活率放行质控、溶血、浓度、RIN/DIN）→ [[BS_生物样本发现]] |
| 特定标志物限定细胞群上的功能/细胞状态读数（如 `CD45+CD3+CD4+CD8-` 辅助 T 细胞内 IFN-γ、凋亡/增殖/活化） | **未定义标志物表型的总 PBMC 细胞因子分泌**（Assumption 2 明确排除）→ [[LB_实验室检查]] |
| 靶点/受体占用率（Target / Receptor Occupancy，直接法与间接法，含结合、背景、总靶点） | 实体组织切片的显微镜形态学与 **免疫组化（IHC）** → [[MI_显微镜发现]] |
| 细胞表面/胞浆/胞核标志物的亚群与亚细胞定位表征（如 `cCD152`） | 基因序列、变异、融合、拷贝数、转录组表达（含 scRNA-seq 表达矩阵）→ [[GF_基因组学发现]] |
| | 抗药抗体（ADA）、中和抗体滴度 → [[IS_免疫原性样本评估]] |
| | 样本采集、离心、分装、冻存、运输、销毁事件 → [[BE_生物样本事件]] |

### 1.1 五个样本相关域的分工（含与 LB / IS / MI 边界）

| 域 | 观察类 | 核心边界 | 关键关联键 | 典型例子 |
|---|---|---|---|---|
| **CP** | Findings | 悬液中**按标志物定义细胞群**的表型、表达量与受体占用 | `CPREFID` | `CD45+CD3+CD4+CD8-` 占比、`CD95 MdFI`、CD99 RO% |
| [[LB_实验室检查]] | Findings | 常规临床化验与**无标志物分群**的体液检验 | `LBREFID` | 血常规五分类（血球仪）、ALT、未分群 PBMC 分泌的 IFN-γ |
| [[BS_生物样本发现]] | Findings | **样本载体本身**的状态、纯度与质控放行指标 | `BSREFID` | 体积 4.5 mL、质控放行细胞活率 92%、RIN 9.5 |
| [[BE_生物样本事件]] | Events | 样本生命周期**操作事件** | `BEREFID` | 采集、离心、冻存、复苏、运输、销毁 |
| [[RELSPEC_相关样本_v3.4]] | Relationship | 样本间的父子/分装/混合衍生家谱 | `REFID`/`PARENT` | 全血 `SP-01` → PBMC `SP-02` |
| [[GF_基因组学发现]] | Findings | **核酸层面**序列变异与转录组发现 | `GFREFID` | EGFR L858R、RNA 表达量 |
| [[IS_免疫原性样本评估]] | Findings | 抗药抗体（ADA）与中和抗体评估 | `ISREFID` | ADA 筛选阳性、中和抗体滴度 |
| [[MI_显微镜发现]] | Findings | 显微镜下组织/细胞形态学（**含 IHC**） | `MIREFID` | HE 染色组织学分级、实体瘤 PD-L1 IHC |

> [!tip] 活率（Viability）和 IHC 两大高频易混点
> 1. **活率**：若作为**样本放行质控**（“这管 PBMC 复苏后能用吗？”）→ 放 **[[BS_生物样本发现]]**；若作为流式表型 panel 的**细胞状态读数**（对比 `VIABLE` vs `NON-VIABLE` / `APOPTOTIC`）→ 放 **CP**（`CPCELSTA` + `CPCSMRKS`）。**严禁同一数值两处重复提交**。
> 2. **免疫组化（IHC）**：IG 3.4 Section 6.3.5.3（p.199）明确指出 **CP 不用于显微镜评估或 IHC 技术**——实体瘤/切片 IHC 应归入 **[[MI_显微镜发现]]**。

---

## 2. 数据集级元数据与物理结构（Datasets Spec 直接抄）

| 元数据属性 | 标准取值 | 备注 |
|---|---|---|
| Dataset Name | `CP` | 域缩写大写 |
| Filename | `cp.xpt` | 数据量大时可按 `CPCAT` 或 `CPTSTPNL` 拆分 |
| Dataset Label | `Cell Phenotype Findings` | ≤40 字符 |
| Class | `FINDINGS` | 发现类（Section 6.3.5 样本类发现域） |
| Structure | `One record per test per specimen per timepoint per visit per subject` | 每个受试者每个访视每个时间点每份样本每个检测项一行 |
| Purpose | `Tabulation` | 制表数据集 |
| Repeating | `Yes` | 单份样本一个 panel 常产出十余至数十行 |
| IsReferenceData | `No` | 受试者级数据 |
| Primary Keys | `STUDYID`, `USUBJID`, `CPTESTCD`, `CPSPEC`, `VISITNUM`, `CPTPTREF`, `CPTPTNUM` | 对齐 `ALL_Datasets_IG34.csv`；实操注意下方的唯一键补充 |
| 是否有 `--SEQ` | **有**，`CPSEQ`（Req） | 同一 `USUBJID` 内唯一，可为任意有效数值 |
| 配套数据集 | `SUPPCP`（`suppcp.xpt`） | 非标补充信息（如荧光通道、补偿设置、软件版本） |
| 标准变量总数 | **62 个** | **Req 6 / Exp 4 / Perm 52**；**Char 53 / Num 9**（`CPSEQ`、`CPSTRESN`、`CPSTNRLO`、`CPSTNRHI`、`VISITNUM`、`VISITDY`、`TAETORD`、`CPDY`、`CPTPTNUM` 为 Num） |

> [!important] 写 Spec 时最容易看错的 2 个 Core 属性（对比 LB / BS！）
> 1. **`CPMRKSTR` = `Exp`**：它是 CP 新增的 14+ 专用变量中**唯一一个 `Exp`** 变量（其余 `CPSBMRKS`、`CPCELSTA`、`CPGATE`、`CPBDAGNT` 等全是 `Perm`）。
> 2. **`CPSTRESN` = `Perm`**（`BSSTRESN` 与 `LBSTRESN` 都是 `Exp`，但 **CP 中是 `Perm`**！）：因为流式/细胞表型包含定性或汇总情形。同时 `CPDTC` 是 `Exp`，`CPORRES`/`CPSTRESC` 是 `Exp`。

**关于唯一键与数据集拆分**：
- **实际唯一键提醒**：当同一访视、同一时间点存在多个亚谱系（`CPSBMRKS`）、多种细胞状态（`CPCELSTA`）、不同刺激条件（`CPTSTCND`）、不同抗体克隆（`CPABCLID`）或重复孔（`CPREPNUM`）时，仅靠默认 7 列 Key 会出现“业务键重复”（如官方 Example 3 Row 2–3 的 `CPTESTCD` 都是 `MNS`、Example 4 Row 1–2 的复孔）。请在 **Define-XML** 与 **cSDRG** 中明确声明项目级扩展 Key（如加上 `CPGRPID`/`CPSBMRKS`/`CPCELSTA`/`CPTSTCND`/`CPREPNUM`）。
- **拆分数据集**：按 `CPCAT`（如 `cpimmuno.xpt`、`cpfunc.xpt`）或 `CPTSTPNL` 拆分时，所有文件 `DOMAIN` 仍为 `CP`，变量集与 Define-XML 声明保持一致。

---

## 3. 62 个标准变量全量规范表（Variables Spec 直接抄）

### 3.1 功能分组速记导航（6 组共 62 个）

| 分组 | 回答的问题 | 包含变量 | 数量 |
|---|---|---|---|
| ① 标识类 | 哪个研究、受试者、样本、组号、关联键？ | `STUDYID`、`DOMAIN`、`USUBJID`、`CPSEQ`、`CPGRPID`、`CPREFID`、`CPSPID`、`CPLNKID`、`CPLNKGRP` | 9 |
| ② 主题、亚群、状态与条件 | 测什么细胞群、哪个亚谱系/状态、什么条件？ | `CPTESTCD`、`CPTEST`、`CPSBMRKS`、`CPCELSTA`、`CPCSMRKS`、`CPTSTCND` | 6 |
| ③ 试剂、标志物、门控与分组 | 什么刺激剂/抗体/克隆、完整标志物串、怎么设门、哪类面板？ | `CPCNDAGT`、`CPBDAGNT`、`CPABCLID`、`CPMRKSTR`、`CPGATE`、`CPGATDEF`、`CPSPTSTD`、`CPCAT`、`CPSCAT`、`CPTSTPNL` | 10 |
| ④ 结果与参考范围 | 原值、尺度、物理量、汇总类型、标准值与参考区间？ | `CPORRES`、`CPORRESU`、`CPRESSCL`、`CPRESTYP`、`CPCOLSRT`、`CPORNRLO`、`CPORNRHI`、`CPSTRESC`、`CPSTRESN`、`CPSTRESU`、`CPSTNRLO`、`CPSTNRHI`、`CPNRIND` | 13 |
| ⑤ 状态、来源、样本、方法与标志 | 是否未做、哪个实验室、LOINC、什么样本/方法、标志位？ | `CPSTAT`、`CPREASND`、`CPNAM`、`CPLOINC`、`CPSPEC`、`CPSPCCND`、`CPMETHOD`、`CPANMETH`、`CPLOBXFL`、`CPBLFL`、`CPDRVFL`、`CPCLSIG` | 12 |
| ⑥ 时间类 | 哪次访视、阶段、采集时间、研究日、计划时间点？ | `VISITNUM`、`VISIT`、`VISITDY`、`TAETORD`、`EPOCH`、`CPDTC`、`CPDY`、`CPTPT`、`CPTPTNUM`、`CPELTM`、`CPTPTREF`、`CPRFTDTC` | 12 |

### 3.2 官方物理顺序 62 变量逐字规范表

> 写 Excel Spec 想整列复制粘贴？直接打开：[CP_Variables_IG34.csv](../11_Spec模板库/CP_Variables_IG34.csv)（UTF-8 with BOM，Windows Excel 双击不乱码，另附官方 Example 4/8 使用的 `CPREPNUM`）。

|   # | Variable Name | 官方 Variable Label | Type | CT / Codelist / Format¹ | Role | Core | Spec 常用 Origin | 中文释义与 CDISC Notes 完整细则 |
| --: | --- | --- | --- | --- | --- | --- | --- | --- |
|   1 | `STUDYID` | Study Identifier | Char | — | Identifier | **Req** | Protocol | 研究唯一编号；全库所有域取值必须完全一致。 [IG 第 200 页](../../SDTMIG_v3.4.pdf#page=200) |
|   2 | `DOMAIN` | Domain Abbreviation | Char | `CP` | Identifier | **Req** | Assigned | 域两字符缩写，固定填 `"CP"`。 [IG 第 200 页](../../SDTMIG_v3.4.pdf#page=200) |
|   3 | `USUBJID` | Unique Subject Identifier | Char | — | Identifier | **Req** | Derived | 全局唯一受试者编号，必须存在于 [[DM_人口学]]。 [IG 第 200 页](../../SDTMIG_v3.4.pdf#page=200) |
|   4 | `CPSEQ` | Sequence Number | **Num** | — | Identifier | **Req** | Derived | 受试者内唯一序号；可为任意有效数字。 [IG 第 200 页](../../SDTMIG_v3.4.pdf#page=200) |
|   5 | `CPGRPID` | Group ID | Char | — | Identifier | Perm | Assigned / Vendor | 将同一受试者在 CP 内的一组相关记录串联（如比值与其分子/分母行）。 [IG 第 200 页](../../SDTMIG_v3.4.pdf#page=200) |
|   6 | `CPREFID` | Reference ID | Char | — | Identifier | Perm | Vendor / CRF | 内部或外部样本标识；建议与 BS/BE/RELSPEC 对齐。 [IG 第 200 页](../../SDTMIG_v3.4.pdf#page=200) |
|   7 | `CPSPID` | Sponsor-Defined Identifier | Char | — | Identifier | Perm | CRF / Vendor | 申办方自定义编号（如 CRF 实验室页行号、LIMS 流水号）。 [IG 第 200 页](../../SDTMIG_v3.4.pdf#page=200) |
|   8 | `CPLNKID` | Link ID | Char | — | Identifier | Perm | Assigned / Derived | 跨域关联记录标识（一对一或一对多），配合 [[RELREC_记录关系]] 使用。 [IG 第 200 页](../../SDTMIG_v3.4.pdf#page=200) |
|   9 | `CPLNKGRP` | Link Group ID | Char | — | Identifier | Perm | Assigned / Derived | 跨域关联记录组标识（通常为多对一），配合 [[RELREC_记录关系]] 使用。 [IG 第 200 页](../../SDTMIG_v3.4.pdf#page=200) |
|  10 | `CPTESTCD` | Test or Examination Short Name | Char | `(CPTESTCD)` | **Topic** | **Req** | Assigned / Vendor | 短名（≤8 字符，**不得以数字开头**，仅限字母/数字/下划线，如 `MONO`、`MNS`）。 [IG 第 200 页](../../SDTMIG_v3.4.pdf#page=200) |
|  11 | `CPTEST` | Name of Measurement, Test or Examination | Char | `(CPTEST)` | Synonym Qualifier | **Req** | Assigned / Vendor | 长名（≤40 字符）。填科学界公认的细胞群名称（而非 `CD4` 等通俗名）。当使用 `CPSBMRKS`/`CPCELSTA`/`CPCSMRKS` 细分时必须加 **`"Sub"`** 后缀（如 `Monocytes Sub`）。 [IG 第 200 页](../../SDTMIG_v3.4.pdf#page=200) |
|  12 | `CPSBMRKS` | Sublineage Marker String | Char | — | Variable Qualifier | Perm | Vendor / Assigned | 定义未命名**亚谱系**的补充标记串（如 `CCR2+CD16-`），配合 `CPTEST`（带 `Sub`）使用。 [IG 第 201 页](../../SDTMIG_v3.4.pdf#page=201) |
|  13 | `CPCELSTA` | Cell State | Char | `(CELSTATE)` | Variable Qualifier | Perm | Vendor / Assigned | 细胞功能/生物状态（如 `ACTIVATED`、`PROLIFERATING`、`APOPTOTIC`、`VIABLE`、`NON-VIABLE`）。多状态用分号分隔（如 `"VIABLE; APOPTOTIC"`）；**与 `CPCSMRKS` 严格成对出现**。 [IG 第 201 页](../../SDTMIG_v3.4.pdf#page=201) |
|  14 | `CPCSMRKS` | Cell State Marker String | Char | — | Variable Qualifier | Perm | Vendor / Assigned | 判定 `CPCELSTA` 所用标记串（如 `Ki67+`、`7AAD-ANXV+`）；**与 `CPCELSTA` 严格成对出现**。 [IG 第 201 页](../../SDTMIG_v3.4.pdf#page=201) |
|  15 | `CPTSTCND` | Test Condition | Char | `(TESTCOND)` | Variable Qualifier | Perm | Vendor / CRF | 检测时施加的可变实验条件（如 `WITH STIMULATING AGENT`、`WITHOUT STIMULATING AGENT`、`SATURATED CONDITION WITH BINDING AGENT`）。 [IG 第 201 页](../../SDTMIG_v3.4.pdf#page=201) |
|  16 | `CPCNDAGT` | Test Condition Agent | Char | — | Record Qualifier | Perm | Vendor / CRF | 施加 `CPTSTCND` 所用具体试剂（如 `PMA`、`IONOMYCIN`、`MACROPHAGE INFLAMMATORY PROTEIN 1BETA`）。 [IG 第 201 页](../../SDTMIG_v3.4.pdf#page=201) |
|  17 | `CPBDAGNT` | Binding Agent | Char | — | **Variable Qualifier** | Perm | Vendor / CRF | 与 `CPTEST` 实体结合的物质（治疗性抗体、探针抗体、同型对照 `IGG1 ISOTYPE`、`CDxx BINDING MOLECULE`）。*注：PDF p.201 原印 `Record Qualifier`，已按 CDISC 官方 Errata 更正为 `Variable Qualifier`。拼写无 `N`。* [IG 第 201 页](../../SDTMIG_v3.4.pdf#page=201) [勘误阅读版第 2 页](../../SDTMIG_v3.4_官方勘误.pdf#page=2) |
|  18 | `CPABCLID` | Antibody Clone Identifier | Char | — | Record Qualifier | Perm | Vendor / CRF | 赋予 `CPBDAGNT` 特异性的抗体克隆号（如 `HA5`、`2D4`）。 [IG 第 201 页](../../SDTMIG_v3.4.pdf#page=201) |
|  19 | `CPMRKSTR` | Marker String | Char | — | Record Qualifier | **Exp** | Vendor / Assigned | **CP 唯一新增 `Exp` 变量！** 实验室操作定义检测的完整标志物组合（含亚谱系/状态/活率标志物）。遵循 Assumption 8。 [IG 第 201 页](../../SDTMIG_v3.4.pdf#page=201) |
|  20 | `CPGATE` | Gate | Char | — | Record Qualifier | Perm | Vendor / Assigned | 申办方/实验室定义的门名称（如 `LEUK`、`LYM`、`BLym Naive`、`MONOCYTES`）。 [IG 第 201 页](../../SDTMIG_v3.4.pdf#page=201) |
|  21 | `CPGATDEF` | Gate Definition | Char | — | Record Qualifier | Perm | Vendor / Assigned | 按顺序排列的设门参数定义，各子门之间以竖线 **`\|`** 分隔（如 `FSC+SSC+\|CD45+\| CD19+`）。*注：拼写无中间 `E`。* [IG 第 202 页](../../SDTMIG_v3.4.pdf#page=202) |
|  22 | `CPSPTSTD` | Sponsor Test Description | Char | — | Record Qualifier | Perm | Vendor / Assigned | 结构化的申办方/实验室字典级检测全称描述（非随意自由文本），常用于单标志物表达补足靶细胞群名。 [IG 第 202 页](../../SDTMIG_v3.4.pdf#page=202) |
|  23 | `CPCAT` | Category | Char | `(CPCAT)` | Grouping Qualifier | Perm | Assigned | 检测大类：`IMMUNOPHENOTYPING`、`CELL FUNCTION`、`TARGET ENGAGEMENT`。 [IG 第 202 页](../../SDTMIG_v3.4.pdf#page=202) |
|  24 | `CPSCAT` | Subcategory | Char | — | Grouping Qualifier | Perm | Assigned | `CPCAT` 进一步细分（如 `B CELL ACTIVATION`、`RECEPTOR OCCUPANCY`）。 [IG 第 202 页](../../SDTMIG_v3.4.pdf#page=202) |
|  25 | `CPTSTPNL` | Test Panel | Char | — | Grouping Qualifier | Perm | Assigned / Vendor | 归组同一检测面板（panel）的多项检测，可与 `CPGRPID` 协同。 [IG 第 202 页](../../SDTMIG_v3.4.pdf#page=202) |
|  26 | `CPORRES` | Result or Finding in Original Units | Char | — | Result Qualifier | **Exp** | Vendor / CRF | 原始接收/收集的结果（字符型，不做单位换算）。 [IG 第 202 页](../../SDTMIG_v3.4.pdf#page=202) |
|  27 | `CPORRESU` | Original Units | Char | `(UNIT)` | Variable Qualifier | Perm | Vendor / CRF | 原始单位（如 `10^6/L`、`%`、`MESF`、`MdFI`、`Events`）。 [IG 第 202 页](../../SDTMIG_v3.4.pdf#page=202) |
|  28 | `CPRESSCL` | Result Scale | Char | `(RSLSCLRS)` | Record Qualifier | Perm | Assigned / Vendor | 结果测量尺度（`QUANTITATIVE`、`ORDINAL`、`NOMINAL`、`NARRATIVE` 等）。 [IG 第 202 页](../../SDTMIG_v3.4.pdf#page=202) |
|  29 | `CPRESTYP` | Result Type | Char | `(RESTYPRS)` | Record Qualifier | Perm | Assigned / Vendor | 物理量类型（`NUMBER CONCENTRATION`、`NUMBER FRACTION`、`RATIO`、`FLUORESCENCE INTENSITY`、`NUMBER`）。 [IG 第 202 页](../../SDTMIG_v3.4.pdf#page=202) |
|  30 | `CPCOLSRT` | Collected Summary Result Type | Char | `(COLSTYP)` | **Variable Qualifier** | Perm | Vendor / CRF | 供应商/CRF 直接报告的汇总结果类型（如 `MEAN`、`MEDIAN`）；申办方自算汇总应放 ADaM。*（PDF p.202 原印 `Record Qualifier`，已按 CDISC 官方 Errata 更正为 `Variable Qualifier`。）* [IG 第 202 页](../../SDTMIG_v3.4.pdf#page=202) [勘误阅读版第 2 页](../../SDTMIG_v3.4_官方勘误.pdf#page=2) |
|  31 | `CPORNRLO` | Reference Range Lower Limit in Orig Unit | Char | — | Variable Qualifier | Perm | Vendor | 原单位参考范围下限（仅连续型结果填写）。 [IG 第 202 页](../../SDTMIG_v3.4.pdf#page=202) |
|  32 | `CPORNRHI` | Reference Range Upper Limit in Orig Unit | Char | — | Variable Qualifier | Perm | Vendor | 原单位参考范围上限（仅连续型结果填写）。 [IG 第 202 页](../../SDTMIG_v3.4.pdf#page=202) |
|  33 | `CPSTRESC` | Result or Finding in Standard Format | Char | — | Result Qualifier | **Exp** | Derived | 标准化格式/单位后的字符结果；所有结果均须存放，数值同步存 `CPSTRESN`。 [IG 第 202 页](../../SDTMIG_v3.4.pdf#page=202) |
|  34 | `CPSTRESN` | Numeric Result/Finding in Standard Units | **Num** | — | Result Qualifier | Perm | Derived | 标准单位数值结果（**CP 中为 Perm**）；纯文字或带符号（如 `<0.01`）留空。 [IG 第 202 页](../../SDTMIG_v3.4.pdf#page=202) |
|  35 | `CPSTRESU` | Standard Units | Char | `(UNIT)` | Variable Qualifier | Perm | Derived | `CPSTRESC`/`CPSTRESN` 的标准单位。 [IG 第 203 页](../../SDTMIG_v3.4.pdf#page=203) |
|  36 | `CPSTNRLO` | Reference Range Lower Limit-Std Units | **Num** | — | Variable Qualifier | Perm | Derived / Vendor | 标准单位参考范围下限（纯数值，仅连续型）。 [IG 第 203 页](../../SDTMIG_v3.4.pdf#page=203) |
|  37 | `CPSTNRHI` | Reference Range Upper Limit-Std Units | **Num** | — | Variable Qualifier | Perm | Derived / Vendor | 标准单位参考范围上限（纯数值，仅连续型）。 [IG 第 203 页](../../SDTMIG_v3.4.pdf#page=203) |
|  38 | `CPNRIND` | Reference Range Indicator | Char | `(NRIND)` | Variable Qualifier | Perm | Derived / Vendor | 相对参考范围位置（`NORMAL`、`ABNORMAL`、`HIGH`、`LOW`）；**勿表示临床意义**。 [IG 第 203 页](../../SDTMIG_v3.4.pdf#page=203) |
|  39 | `CPSTAT` | Completion Status | Char | `(ND)` | Record Qualifier | Perm | CRF / Vendor | 未完成状态：仅允许空或 `"NOT DONE"`（与 `CPORRES` 互斥）。 [IG 第 203 页](../../SDTMIG_v3.4.pdf#page=203) |
|  40 | `CPREASND` | Reason Not Done | Char | — | Record Qualifier | Perm | CRF / Vendor | 未做原因（如 `BROKEN EQUIPMENT`、`SUBJECT REFUSED`、`SPECIMEN LOST`），仅 `CPSTAT="NOT DONE"` 时填。 [IG 第 203 页](../../SDTMIG_v3.4.pdf#page=203) |
|  41 | `CPNAM` | Vendor Name | Char | — | Record Qualifier | Perm | Assigned / Vendor | 执行检测的实验室名称或标识（原文 CT 列为空）。 [IG 第 203 页](../../SDTMIG_v3.4.pdf#page=203) |
|  42 | `CPLOINC` | LOINC Code | Char | `LOINC` | **Record Qualifier** | Perm | Assigned / Vendor | LOINC 编码；须在 Define-XML 外部 codelist 声明词典名称与版本。*（PDF p.203 原印 `Synonym Qualifier`，已按 CDISC 官方 Errata 更正为 `Record Qualifier`。）* [IG 第 203 页](../../SDTMIG_v3.4.pdf#page=203) [勘误阅读版第 2 页](../../SDTMIG_v3.4_官方勘误.pdf#page=2) |
|  43 | `CPSPEC` | Specimen Type | Char | `(SPECTYPE)` | Record Qualifier | Perm | CRF / Vendor | 样本类型（如 `BLOOD`、`BONE MARROW`）。 [IG 第 203 页](../../SDTMIG_v3.4.pdf#page=203) |
|  44 | `CPSPCCND` | Specimen Condition | Char | `(SPECCOND)` | Record Qualifier | Perm | Vendor / CRF | 样本物理状况/质量（如 `CLOTTED`、`HEMOLYZED`）。 [IG 第 203 页](../../SDTMIG_v3.4.pdf#page=203) |
|  45 | `CPMETHOD` | Method of Test or Examination | Char | `(METHOD)` | Record Qualifier | Perm | Vendor / CRF | 检测方法（如 `FLOW CYTOMETRY`、`CALCULATION`）。 [IG 第 203 页](../../SDTMIG_v3.4.pdf#page=203) |
|  46 | `CPANMETH` | Analysis Method | Char | — | Record Qualifier | Perm | Vendor / Assigned | 二次处理或计算公式说明（如 `STIMULATED/UNSTIMULATED`）。 [IG 第 203 页](../../SDTMIG_v3.4.pdf#page=203) |
|  47 | `CPLOBXFL` | Last Observation Before Exposure Flag | Char | `(NY)` | Record Qualifier | Perm | Derived | `RFXSTDTC` 之前最后一条非缺失观测标志；仅填 `"Y"` 或空。 [IG 第 203 页](../../SDTMIG_v3.4.pdf#page=203) |
|  48 | `CPBLFL` | Baseline Flag | Char | `(NY)` | Record Qualifier | Perm | Derived | 基线标志；仅填 `"Y"` 或空。 [IG 第 203 页](../../SDTMIG_v3.4.pdf#page=203) |
|  49 | `CPDRVFL` | Derived Flag | Char | `(NY)` | Record Qualifier | Perm | Derived | 派生记录标志；仅 `"Y"` 或空。**实验室按 SOP 计算报告的值视为 collected，本列留空**（Assumption 3）。 [IG 第 203 页](../../SDTMIG_v3.4.pdf#page=203) |
|  50 | `CPCLSIG` | Clinically Significant, Collected | Char | `(NY)` | Record Qualifier | Perm | CRF | 研究者收集的临床意义判断（v3.4 晋升标准 Findings 变量）。 [IG 第 203 页](../../SDTMIG_v3.4.pdf#page=203) |
|  51 | `VISITNUM` | Visit Number | **Num** | — | **Timing** | Perm | CRF / Derived | 临床访视数值编号，用于排序。 [IG 第 203 页](../../SDTMIG_v3.4.pdf#page=203) |
|  52 | `VISIT` | Visit Name | Char | — | **Timing** | Perm | CRF / Derived | 方案定义的临床访视名称。 [IG 第 203 页](../../SDTMIG_v3.4.pdf#page=203) |
|  53 | `VISITDY` | Planned Study Day of Visit | **Num** | — | **Timing** | Perm | Derived / TV | 基于 `DM.RFSTDTC` 的计划访视研究日（整数）。 [IG 第 203 页](../../SDTMIG_v3.4.pdf#page=203) |
|  54 | `TAETORD` | Planned Order of Element within Arm | **Num** | — | **Timing** | Perm | Derived / TA | 该评估所在元素在臂内的计划顺序。 [IG 第 203 页](../../SDTMIG_v3.4.pdf#page=203) |
|  55 | `EPOCH` | Epoch | Char | `(EPOCH)` | **Timing** | Perm | Derived / SE | 研究阶段（如 `SCREENING`、`TREATMENT`、`FOLLOW-UP`）。 [IG 第 203 页](../../SDTMIG_v3.4.pdf#page=203) |
|  56 | `CPDTC` | Date/Time of Collection | Char | `ISO 8601 datetime or interval` | **Timing** | **Exp** | CRF / Vendor | **样本采集日期/时间**（ISO 8601；CP 中为 **Exp**）。 [IG 第 203 页](../../SDTMIG_v3.4.pdf#page=203) |
|  57 | `CPDY` | Study Day of Visit/Collection/Exam | **Num** | — | **Timing** | Perm | Derived | 采集日相对 `DM.RFSTDTC` 的整数研究日（无第 0 天）。 [IG 第 204 页](../../SDTMIG_v3.4.pdf#page=204) |
|  58 | `CPTPT` | Planned Time Point Name | Char | — | **Timing** | Perm | Protocol / CRF | 计划时间点文本描述（如 `1 hour post`、`PREDOSE`）。 [IG 第 204 页](../../SDTMIG_v3.4.pdf#page=204) |
|  59 | `CPTPTNUM` | Planned Time Point Number | **Num** | — | **Timing** | Perm | Assigned / Protocol | `CPTPT` 数值排序版本（相对 `CPTPTREF` 升序）。 [IG 第 204 页](../../SDTMIG_v3.4.pdf#page=204) |
|  60 | `CPELTM` | Planned Elapsed Time from Time Point Ref | Char | `ISO 8601 duration` | **Timing** | Perm | Protocol | 相对 `CPTPTREF` 的计划经过时间（如 `-PT15M`、`PT8H`）。 [IG 第 204 页](../../SDTMIG_v3.4.pdf#page=204) |
|  61 | `CPTPTREF` | Time Point Reference | Char | — | **Timing** | Perm | Protocol | 固定参考点名称（如 `PREVIOUS DOSE`、`PREVIOUS MEAL`）。 [IG 第 204 页](../../SDTMIG_v3.4.pdf#page=204) |
|  62 | `CPRFTDTC` | Date/Time of Reference Time Point | Char | `ISO 8601 datetime or interval` | **Timing** | Perm | CRF / Derived | `CPTPTREF` 对应固定参考点的实际日期时间。 [IG 第 204 页](../../SDTMIG_v3.4.pdf#page=204) |

> **IG 原文表注说明**：¹ 圆括号 `(CODELIST)` 表示直接绑定 CDISC/NCI 代码表；`LOINC` 为外部词典；`CP` 为固定字面量。

### 3.3 官方示例额外出现的变量（不在 62 变量规范表内）

| 变量名 | Label | Type | Role | Core | 出处与说明 |
|---|---|---|---|---|---|
| `CPREPNUM` | Repetition Number | Num | Record Qualifier | Perm | 源自 SDTM v2.0 通用 Findings 变量 `--REPNUM`，在 **Example 4（p.214）** 和 **Example 8（p.219）** 中用于区分重复孔/复测（`1`、`2`），汇总均值行置空。**写 Spec 时若含复孔，可从 SDTM v2.0 合法引入并在 Define-XML 声明。** |

> [!warning] CP 官方规范表里**没有**的字段
> 如荧光染料名/通道、补偿矩阵、分析软件版本号、FCS 文件路径、门控图附件、检测完成日期 `CPQCDTC` 等，均不在 CP 62 变量规范表内；请放入 **`SUPPCP`**（或仅借用通用 Findings 变量 `--XFN` 指向外部文件并在 Define-XML 说明）。

### 3.4 易混变量速记对照

| 易混组 | 核心区分 |
|---|---|
| `CPMRKSTR` vs `CPSBMRKS` vs `CPCSMRKS` | **`CPMRKSTR`（Exp）** 是主群+亚谱系+状态+活率的**全集**；**`CPSBMRKS`** 只放定义未命名**亚谱系**的增量标记（如 `CCR2+CD16-`）；**`CPCSMRKS`** 只放判定 **`CPCELSTA`** 的状态标记（如 `Ki67+`）。三者不可互相顶替！ |
| `CPGATE` vs `CPGATDEF` | `CPGATE` 是门的**名称**（如 `BLym Naive`）；`CPGATDEF` 是按顺序用 `\|` 分隔的**设门参数路径**（如 `FSC+SSC+\|CD45+\|CD19+\|IgD+CD27-`）。 |
| `CPBDAGNT` vs `CPABCLID` vs `CPCNDAGT` | `CPBDAGNT` = 结合物质/抗体靶标（`ANTI-CD99 ANTIBODY`）；`CPABCLID` = 抗体克隆号（`HA5`、`2D4`）；`CPCNDAGT` = 实验条件施加的**刺激剂**（`PMA`、`MIP-1β`）。 |
| `CPMETHOD` vs `CPANMETH` | `CPMETHOD` = 检测技术（`FLOW CYTOMETRY` / `CALCULATION`，受控术语 `C85492`）；`CPANMETH` = 二次计算公式/分析算法（如 `STIMULATED/UNSTIMULATED`）。 |
| `CPCOLSRT` vs `CPDRVFL` | **供应商/中心实验室报告的汇总值（均值/比值）仍视为 collected**：填 `CPCOLSRT='MEAN'`，`CPDRVFL` **留空**（Assumption 3）！只有申办方自己二次计算的记录才填 `CPDRVFL='Y'`。 |
| `CPSTRESN`（Perm） vs `LBSTRESN`/`BSSTRESN`（Exp） | CP 规范表把 `CPSTRESN` 标为 `Perm`（不强制数值），而 LB/BS 均为 `Exp`。 |
| `CPNRIND` vs `CPCLSIG` | `CPNRIND` 仅表示相对参考区间高/低/正常；`CPCLSIG` 表示研究者判断的临床意义。 |

---

## 4. 受控术语（CT）摘要速查

| # | Codelist Name | NCI Code | 绑定 CP 变量 | 常用值 / 要点 |
|---:|---|---|---|---|
| 1 | `DOMAIN` | `C66734` | `DOMAIN` | 固定填 `CP` |
| 2 | `CPTESTCD` / `CPTEST` | `C181173` / `C181174` | `CPTESTCD` / `CPTEST` | 细胞群+测量类型（如 `WBC`/`Leukocytes`、`TLYCE`/`T-Lymphocytes`、`CD95X`/`CD95 Expression`、`TGOCC`/`Target Occupancy`） |
| 3 | `CELSTATE` | `C181172` | `CPCELSTA` | `VIABLE`、`NON-VIABLE`、`APOPTOTIC`、`ACTIVATED`、`PROLIFERATING`、`NON-PROLIFERATING`、`EXHAUSTED`、`SENESCENT` |
| 4 | `TESTCOND` | `C181175` | `CPTSTCND` | `WITH STIMULATING AGENT`、`WITHOUT STIMULATING AGENT`、`SATURATED CONDITION WITH BINDING AGENT` |
| 5 | `CPCAT` | `C181171` | `CPCAT` | `IMMUNOPHENOTYPING`、`CELL FUNCTION`、`TARGET ENGAGEMENT` |
| 6 | `UNIT` | `C71620` | `CPORRESU`、`CPSTRESU` | `%`、`10^6/L`、`MESF`、`MdFI`、`Events`、`RATIO`（提交前须核对 NCI EVS `UNIT` Submission Value，Assumption 10） |
| 7 | `RSLSCLRS` | `C177910` | `CPRESSCL` | `QUANTITATIVE`、`ORDINAL`、`NOMINAL`、`NARRATIVE` |
| 8 | `RESTYPRS` | `C179588` | `CPRESTYP` | `NUMBER CONCENTRATION`、`NUMBER FRACTION`、`RATIO`、`FLUORESCENCE INTENSITY`、`NUMBER` |
| 9 | `COLSTYP` | `C177908` | `CPCOLSRT` | `MEAN`、`MEDIAN`、`MINIMUM`、`MAXIMUM`、`STANDARD DEVIATION` |
| 10 | `NRIND` | `C78736` | `CPNRIND` | `NORMAL`、`ABNORMAL`、`HIGH`、`LOW` |
| 11 | `ND` | `C66789` | `CPSTAT` | `NOT DONE` 或空 |
| 12 | `LOINC` *(外部词典)* | — | `CPLOINC` | 在 Define-XML 声明字典名与版本 |
| 13 | `SPECTYPE` | `C78734` | `CPSPEC` | `BLOOD`、`BONE MARROW`、`CSF` 等 |
| 14 | `SPECCOND` | `C78733` | `CPSPCCND` | `CLOTTED`、`HEMOLYZED`、`ICTERIC`、`LIPEMIC` |
| 15 | `METHOD` | `C85492` | `CPMETHOD` | `FLOW CYTOMETRY`、`MASS CYTOMETRY`、`CALCULATION` |
| 16 | `NY` | `C66742` | `CPLOBXFL`、`CPBLFL`、`CPDRVFL`、`CPCLSIG` | `Y` 或空（`CPCLSIG` 可按采集含 `Y`/`N`） |
| 17 | `EPOCH` | `C99079` | `EPOCH` | `SCREENING`、`TREATMENT`、`FOLLOW-UP` |

> [!tip] 3 个关键 CT 提醒
> `CPMRKSTR`、`CPSBMRKS`、`CPCSMRKS` 目前**无正式 CDISC CT 代码表**，但必须严格遵循 Assumption 8 的格式规范！`CPORRESU` 若遇新单位且无法等值换算到 `UNIT (C71620)`，须按 Assumption 10 向 NCI Term Request（`https://ncitermform.nci.nih.gov/`）申请。

---

## 5. IG 3.4 官方 10 条 Assumptions 全量精讲（PDF p.205–208）

### 5.1 Assumptions 1–10 规则速览

| 编号 | 规则核心内容与 Spec 落地要求 |
|---|---|
| **1** | 适用于游离组织样本与细胞悬液中基于标志物/染料的细胞表型及相关数据。 |
| **2** | **必须有表型分群组件**：如在 `CD45+CD3+CD4+CD8-` 辅助 T 细胞上测 IFN-γ 放 CP；在未定义表型的总 `"PBMC"` 上测 IFN-γ 分泌**不放 CP**。 |
| **3** | 实验室按自身 SOP 计算并报告的值（含均值、比值、刺激指数、RO%）均视为 **collected**，**`CPDRVFL` 留空**！ |
| **4** | **`CPCELSTA` 与 `CPCSMRKS` 严格成对**：填了 `CPCELSTA` 必填 `CPCSMRKS`；反之亦然。 |
| **5** | 按假设 5，`CPSBMRKS`、`CPCELSTA`、`CPCSMRKS` 只要一项有值，`CPTEST` 应使用带 `Sub` 后缀的名称来标明亚群。若状态已预协调进比值名称且三项均空，无需加后缀。pp.214–215 的 `STIMDX`、`CD95X` 与此文字存在差异，须结合检测类型和锁定 CT 复核，勿自行改名。 |
| **6a** | **免疫表型用例**：`CPTEST` 写细胞群名（非 `CD4`）；`CPMRKSTR` 填完整标志物串（**包含** `CPSBMRKS` 与 `CPCSMRKS` 中的所有标记）。 |
| **6b** | **单标志物定量表达用例**：① `CPTEST` = `<Marker> Expression`（如 `CD99 Expression`）；② `CPMRKSTR` = `<Marker> <Unit> <Full Population String>`（如 **`CD99 MESF CD45+CD3-CD19+CD99+`**，注意靶标志物在前后各出现一次！分隔符推荐用单位缩写如 `MESF`、`MdFI`）。 |
| **6c** | **其他用例（如受体占用）**：`CPTEST` 用通用名（如 `Total Bound`、`Target Occupancy`），靶点/抗体信息放到 `CPBDAGNT` 和/或 `CPTSTPNL`。 |
| **7** | **活率（Viability）标注**：① 默认测的都是活细胞，除非专门引入活率染料以**对比活细胞 vs 死/凋亡细胞**，否则通常不填 `CPCELSTA`/`CPCSMRKS`（避免给 `CPTEST` 加 `Sub`）；② 无论 `CPCELSTA` 是否填，`CPMRKSTR` 必须包含活率标志物（如 `7AAD-`）；③ 若 `CPGATE` 写了 `Viable`，`CPGATDEF` 也必含 `7AAD-`。 |
| **8** | **标记字符串 8 条格式铁律**（见下方 5.2 节）。 |
| **9** | 可加 `CPNRIND` 标识相对参考范围（`CPORNRLO`/`CPORNRHI`）的位置（`HIGH`/`LOW` 等）。 |
| **10** | `CPORRESU` 必须使用 NCI EVS `UNIT (C71620)` 中的 CDISC Submission Value。 |

### 5.2 Assumption 8：标记字符串（`CPMRKSTR`/`CPSBMRKS`/`CPCSMRKS`）8 条格式铁律

| 条款 | 规范要求 | ✅ 正确示例 | ❌ 错误示例 |
|---|---|---|---|
| **8a** | **禁用分隔符与标点**（无 `,`、空格、`/`、`\|`、`-`）；连字符易与阴性 `-` 混淆 | `HLADR+`、`Ki67+` | `HLA-DR+`、`CD45+, CD3+` |
| **8b** | 正斜杠 **`/` 仅用于**分隔比例/比值中的**分子串**与**分母串** | `CD45+CD3+CD4+/CD45+CD3+` | `CD45+/CD3+/CD4+` |
| **8c** | CD 分子**必须保留 `"CD"` 前缀** | `CD45+CD3+CD4+CD8-` | `45+3+4+8-` |
| **8d** | **按层级从高到低排序**：谱系层级 → 非谱系标志物 → 细胞状态/活率标记 | `CD45+CD3+CD19-CD4+CD8-CD197+CD45RA-CD278+Ki67+7AAD-` | 随意打乱顺序 |
| **8e** | **FSC / SSC**：常省略，但当无专属谱系标志物必须靠散射区分时（如淋巴细胞 vs 总白细胞）**应写入 `CPMRKSTR`** | `CD45+SSClo/CD45+`、`CD45+FSC SSC` | `CD45+/CD45+` |
| **8f–g** | **推荐统一五档表达等级**：`-`（无/阴性，或 `-lo`）、`lo`（低）、`mid`（中）、`+`（正常阳性）、`hi`（高表达） | `CD16+HLADRhi`、`SSCmid` | 混用 `neg`/`min`/`pos`/`++`/`bright` |
| **8h** | **亚细胞定位前缀**（需要区分膜/胞浆/胞核时加小写前缀）：**`m`**（membrane）、**`c`**（cytoplasm）、**`n`**（nucleus） | `cCD152+`（胞浆 CTLA4） | 未区分定位引发歧义 |

> [!warning] IG 3.4 Section 6.3.5.3 原文多处笔误勘误（写 Spec 务必以规范表为准！）
> 1. **变量名笔误**：正文 p.199 写 `--BNDAGT` / `--GATEDEF`，Assumptions 4/8d/Ex2 写 `CPSCMRKS` / `CPSMRKS` / `CPCSMRKR` / `CPGATEDEF`，正文 Ex4/Ex8 写 `REPNUM`——**正确规范表变量名**分别是：**`CPBDAGNT`**、**`CPGATDEF`**、**`CPCSMRKS`**（及扩展变量 **`CPREPNUM`**）。
> 2. **Example 1b Row 4（p.211）**：`CPSEQ` 误印为 `3`（与 Row 3 重复，实应为 `4`）。
> 3. **Example 2 Row 6（p.212）**：`CPDTC` 误印为 `2020-08-16T04:20`（其余行均为 `T12:20`）。
> 4. **Example 6（p.216–217）**：Rows 7–32 `CPGATDEF` 漏印 `+`（`CD45LIN-` vs `CD45+LIN-`）；Row 7 `CPMRKSTR` 分母末尾漏 `-`（`CD1c` vs `CD1c-`）；Row 29 `CPTESTCD` 漏 `P`（`DCPSDC` vs `DCPSDCP`）。
> 5. **Example 8 Row 11（p.219）**：`CPSTRESU` 误印为 `MdFI`（而 `CPORRESU = %`，应为 `%`）。
> 6. **Example 9 Row 1（p.220）**：`CPORRES = 85`，但 `CPSTRESC`/`CPSTRESN` 误印为 `83`。
> 7. **`CPELTM` Notes（p.204）**：示例 `"T8H"` 漏写了 ISO 8601 前缀 `P`，正确写法为 **`PT8H`**。

---

## 6. 核心专题深度剖析

### 6.1 设门树（Gating）与 `CPGATE` / `CPGATDEF`

```text
原始采集事件 (All Events)
 └─ FSC+SSC+ （排除碎片与粘连体）
     └─ CD45+ （LEUK 白细胞）
         └─ CD45+CD19+ （BLym B淋巴细胞）
             └─ CD45+CD19+IgD+CD27- （BLym Naive 初始B细胞）
                 └─ CD45+CD19+IgD+CD27-CD95+ （CD95+ BLym Naive 最终门）
```

- **全路径写法**（推荐用于复杂面板，如 Ex5 Row 6）：`CPGATE = "CD95+ BLym Naive"`，`CPGATDEF = "FSC+SSC+|CD45+|CD19+|IgD+CD27-|CD95+"`（用 `|` 严格按设门顺序连接）。
- **倒数第二门（penultimate gate）写法**（Ex7 Row 1）：当靶点标志物（如 `CDxx`）不属于母群命名定义时，可只报 `CPGATE = "MONOCYTES"`、`CPGATDEF = "FSC SSC|CD45+CD14+"`，而在 `CPMRKSTR` 写全 `CD45+CD14+CDxx+`。
- **简化分母写法**（Ex1b Row 4）：当分子分母共有大量重复标记时，IG 演示了用 `CPGATE` 门名替代分母串（如 `CD45+FSC SSC/LEUK`），但**优先推荐两端均写完整标志物**。

### 6.2 母细胞群 → 亚谱系 → 细胞状态 → 比值的协同拆分

| 场景 | `CPTEST` | `CPSBMRKS` | `CPCELSTA` | `CPCSMRKS` | `CPMRKSTR` |
|---|---|---|---|---|---|
| 母细胞群（总单核） | `Monocytes` | *(空)* | *(空)* | *(空)* | `CD14+` |
| 亚谱系（未命名） | `Mono Sub` | `CDxx+CDyy-` | *(空)* | *(空)* | `CD14+CDxx+CDyy-` |
| 细胞状态（增殖） | `Mono Sub` | *(空)* | `PROLIFERATING` | `Ki67+` | `CD14+Ki67+` |
| 亚谱系 + 细胞状态 | `Mono Sub` | `CDxx+CDyy-` | `APOPTOTIC` | `ANXV+` | `CD14+CDxx+CDyy-ANXV+` |
| 两者比值（预协调） | `Mono Prolif/Mono NonProlif` | *(空)* | *(空)* | *(空)* | `CD14+Ki67+/CD14+Ki67-` |

> **一句话口诀**：**有额外增量拆分就写 `Sub`；把状态写进 `CPTEST` 做跨状态比值时，去掉 `Sub` 且清空 `CPCELSTA`/`CPCSMRKS`！**

### 6.3 受体占用率（Receptor Occupancy）：直接法 vs 间接法

| 对比维度 | 直接法（Example 8, p.218–219） | 间接法（Example 9, p.219–220） |
|---|---|---|
| 原理 | 直接用荧光二抗检测**已结合药物**的受体 vs **过量药物饱和**后的总受体，并减同型对照背景 | 用竞争性探针（`HA5`）测**剩余游离位点** vs 非竞争探针（`2D4`）测**总受体表达量**（监控表达波动），并用未标记过量探针测背景 |
| 关键区分变量 | `CPBDAGNT`（`ANTI-CDxx ANTIBODY` vs `IGG1 ISOTYPE`）、`CPTSTCND`（空 vs `SATURATED CONDITION WITH BINDING AGENT`）、`CPREPNUM`、`CPCOLSRT` | `CPBDAGNT` + `CPABCLID`（`HA5` vs `2D4`）、`CPTSTCND`（未标记饱和测背景）、`CPBLFL='Y'`（Pre-dose 基线）、`CPTPT`/`CPTPTNUM` |
| 核心计算公式 | `RO% = (Delta Bound Mean) * 100 / (Delta Total Mean)` | `RO% = (Pre-dose Delta Free - Post-dose Delta Free) / Pre-dose Delta Free` |

---

## 7. IG 3.4 官方 9 个 Examples 导览与精选实录

### 7.1 官方 Examples 覆盖矩阵（PDF p.208–220）

| 案例 | 业务场景 | 核心演示变量 |
|---|---|---|
| **Ex1a** (p.208–210) | 常规白细胞免疫表型面板（16 行，含 T/B/NK/单核计数、百分比、CD4/CD8 比值） | `CPMRKSTR`（仅此一个新列）、`CPRESSCL`、`CPRESTYP` |
| **Ex1b** (p.210–211) | 同上简化，演示设门与门名作分母的替代写法 | `CPGATE`、`CPGATDEF`、`CPMRKSTR` 用门名 `LEUK` 作分母 |
| **Ex2** (p.211–212) | 淋巴细胞凋亡（11 行：活/死/凋亡/双标/活死比值） | `CPCELSTA`（多值分号）、`CPCSMRKS`、`Sub` 后缀与预协调对比 |
| **Ex3** (p.212–213) | 单核细胞亚群（12 行：增殖/非增殖 + 未命名 `CDxx`/`CDyy` 亚谱系） | `CPSBMRKS` + `CPCELSTA` + `CPCSMRKS` 协同、`CPGRPID` |
| **Ex4** (p.213–214) | 刺激/未刺激 CCR5 细胞功能（7 行，含复孔、均值、刺激指数） | `CPTSTCND`、`CPCNDAGT`、`CPREPNUM`、`CPCOLSRT`、`CPANMETH` |
| **Ex5** (p.214–215) | B 细胞活化与单标志物 CD95 定量表达（8 行，含终门事件数 `Events`） | `CD95 Expression` + `CD95 MdFI CD45+CD19+CD95+`、全路径 `CPGATDEF` |
| **Ex6** (p.215–217) | 复杂树突状细胞 pDC 面板（32 行） | `CPSPTSTD`（字典级结构化描述补足靶细胞群名） |
| **Ex7** (p.217–218) | 仅提交最终受体占用率 RO%（3 行，3 种设门写法） | 倒数第二门 vs 终门 vs 靶标即谱系标志物 |
| **Ex8** (p.218–219) | 受体占用**直接法**全流程（11 行） | `CPTSTCND` 饱和、`IGG1 ISOTYPE` 背景、`CPREPNUM`、`CPCOLSRT` |
| **Ex9** (p.219–220) | 受体占用**间接法**全流程（14 行，含给药前/24h 后） | `CPABCLID`（`HA5`/`2D4`）、`CPBLFL='Y'`、`CPTPT`/`CPTPTNUM` |

### 7.2 精选核心示范记录（浓缩自官方 Ex1a / Ex2 / Ex4 / Ex5）

| 案例来源 | CPSEQ | CPTESTCD | CPTEST | CPSBMRKS / CPCELSTA / CPCSMRKS | CPTSTCND / CPCNDAGT | CPMRKSTR | CPGATE | CPGATDEF | CPORRES (U) | CPSTRESN (U) | CPRESTYP |
|---|---:|---|---|---|---|---|---|---|---|---|---|
| Ex1a-R1 | 1 | `WBC` | `Leukocytes` | — | — | `CD45+` | — | — | `6630 10^6/L` | `6630 10^6/L` | `NUMBER CONCENTRATION` |
| Ex1a-R3 | 3 | `LYMLE` | `Lymphocytes/Leukocytes` | — | — | `CD45+FSC SSC/CD45+` | — | — | `25.8 %` | `25.8 %` | `NUMBER FRACTION` |
| Ex1a-R16 | 16 | `TLYHTLYC` | `TLym Help/TLym Cytx` | — | — | `CD45+CD3+CD4+CD8-/CD45+CD3+CD4-CD8+` | — | — | `0.62` | `0.62` | `RATIO` |
| Ex2-R7 | 7 | `LYS` | `Lym Sub` | `VIABLE; APOPTOTIC` / `7AAD-ANXV+` | — | `CD45+7AAD-ANXV+` | `LYM` | `FSC SSC\|CD45+` | `665 10^6/L` | `665 10^6/L` | `NUMBER CONCENTRATION` |
| Ex2-R11 | 11 | `LYVLYNV` | `Lym Viable/Lym NonViable` | *(预协调，均空)* | — | `CD45+7AAD-/CD45+7AAD+` | `LYM` | `FSC SSC\|CD45+` | `19 RATIO` | `19 RATIO` | `RATIO` |
| Ex4-R6 | 3 | `TLCSTLC` | `TLym Cytx Sub/TLym Cytx` | `ACTIVATED` / `pCCR5+` | `WITH STIMULATING AGENT` / `MIP-1β` | `CD3+CD8+pCCR5+/CD3+CD8+` | `TLym Cytx` | `FSC SSC\|CD3+CD8+` | `2.8 %` *(MEAN)* | `2.8 %` | `NUMBER FRACTION` |
| Ex5-R3 | 3 | `CD95X` | `CD95 Expression`（原例未带 Sub，见假设 5） | `APOPTOTIC` / `CD95+` | — | `CD95 MdFI CD45+CD19+CD95+` | `CD95+ BLym` | `FSC+SSC+\|CD45+\|CD19+CD95+` | `100 MdFI` | `100 MdFI` | `FLUORESCENCE INTENSITY` |
| Ex5-R6 | 3 | `BLYN` | `BLym Naive Sub` | `APOPTOTIC` / `CD95+` | — | `CD45+CD19+IgD+CD27-CD95+/CD45+CD19+IgD+CD27-` | `CD95+ BLym Naive` | `FSC+SSC+\|CD45+\|CD19+\|IgD+CD27-\|CD95+` | `2946 Events` | `2946 Events` | `NUMBER` |

*注：上表 Ex4-R6 中 `CPCNDAGT` 官方全称为 `MACROPHAGE INFLAMMATORY PROTEIN 1BETA`；Ex4-R6 另有 `CPCOLSRT = MEAN`、`CPMETHOD = CALCULATION`；`CPSEQ` 示各自案例行内原编号。*

---

## 8. Spec 撰写要点

### 8.1 编写 CP Spec 的 5 张表必检清单

| Spec 工作表 | 必检项 |
|---|---|
| **`Datasets`** | Dataset=`CP`、Label=`Cell Phenotype Findings`、Class=`FINDINGS`、Structure=`One record per test per specimen per timepoint per visit per subject`、默认 7 列 Keys（如含复孔/状态/刺激条件，须在 Define 明确扩展 Key）。 |
| **`Variables`** | 按本文 3.2 节逐列对齐 62 列物理顺序与 Label；核对 `CPMRKSTR`/`CPORRES`/`CPSTRESC`/`CPDTC` 为 **`Exp`**、`CPSTRESN` 为 **`Perm`**；若含复孔，说明引入 `CPREPNUM`（`Additional`）。 |
| **`Methods`** | 写明 `CPMRKSTR` 拼接标准（Assumption 8）、`CPGATE`/`CPGATDEF` 命名与 `\|` 分隔规则、`Sub` 后缀逻辑、`CPCELSTA`/`CPCSMRKS` 成对规则、供应商汇总值不标 `CPDRVFL`（Assumption 3）、`CPDY` 与 `CPBLFL` 定义。 |
| **`CodeLists`** | 绑定 `C181171`–`C181175`、`C177908`、`C177910`、`C179588`、`UNIT (C71620)`、`SPECTYPE (C78734)`、`SPECCOND (C78733)`、`METHOD (C85492)`、`NRIND (C78736)`、`ND (C66789)`、`NY (C66742)`、`EPOCH (C99079)` 及外部 `LOINC`。 |
| **`ValueLevel`（`SUPPCP`）** | 荧光通道/染料、补偿矩阵、门控软件/版本、FCS 文件索引、检测日期 `CPQCDTC` 等放入 `SUPPCP`，逐一定义 `QNAM`、`QLABEL`、`IDVAR='CPSEQ'`。 |

---

## 9. 与其他域的跨表一致性勾稽矩阵

| 关联域 | 关键勾稽规则（QC 必查） |
|---|---|
| [[DM_人口学]] | `CP.USUBJID ∈ DM.USUBJID`；`CP.CPDY` 基于 `DM.RFSTDTC`（无 0）；`CPLOBXFL` 基于 `DM.RFXSTDTC`。 |
| [[LB_实验室检查]] | 主题隔离：血球仪常规分类 → LB；标志物分群 → CP；未分群 PBMC 细胞因子分泌 → LB。同管血可借助 `CPREFID = LBREFID` 对齐。 |
| [[BS_生物样本发现]] | **`CP.CPREFID = BS.BSREFID`**；用于样本质控放行的细胞总数/活率放 BS，用于表型状态对比的 `VIABLE` 放 CP，**严禁重复提交**。 |
| [[BE_生物样本事件]] | **`CP.CPREFID = BE.BEREFID`**；`CP.CPDTC`（采集时间）与 `BE` 采集事件时间对齐。 |
| [[RELSPEC_相关样本_v3.4]] | 样本经过分装/PBMC 分离/混合时，`CP.CPREFID` 指向实际检测那一级样本的 `RELSPEC.REFID`。 |
| [[GF_基因组学发现]] | 核酸变异/scRNA-seq 表达矩阵放 GF；流式/蛋白标志物表型放 CP。 |
| [[IS_免疫原性样本评估]] | ADA 与中和抗体滴度放 IS，不放 CP。 |
| [[MI_显微镜发现]] | 实体组织切片及 IHC 染色结果放 MI，不放 CP。 |
| [[EX_暴露]] | `CPLOBXFL` 与给药前后动态分析依赖 `EX` 最早给药时间；`CPRFTDTC` 可引用给药时间。 |
| [[PR_操作与程序]] | 骨髓穿刺、白细胞单采等临床操作记于 PR，产出的悬液检测结果记于 CP。 |
| [[SUPP_补充限定]] | `SUPPCP` 固定 `RDOMAIN='CP'`、`IDVAR='CPSEQ'`。 |
| [[RELREC_记录关系]] | 需建立 CP 与 BS/BE/LB 间特定记录关联（且 `--REFID` 不够用）时使用。 |

---

## 10. 常见错误清单 + Pinnacle 21 核查对照与 cSDRG 解释模板

### 10.1 高频错误快速自查表

| 类别 | 典型错误 | 正确做法 |
|---|---|---|
| **域边界** | 把常规血常规分类、IHC 或未分群 PBMC 分泌细胞因子放进 CP | 分别归入 LB / MI / LB |
| **主题** | 沿用旧 LB 习惯把 `CD4`、`CD4PCT` 填入 `CPTEST`/`CPTESTCD` | `CPTEST` 填公认细胞群名（如 `TLym Help`），标志物放 `CPMRKSTR` |
| **亚群/状态** | 只填 `CPCELSTA` 不填 `CPCSMRKS`；或填了 `CPSBMRKS` 却漏了 `Sub` 后缀 | 严格执行 Assumptions 4–5 |
| **标志物** | `CPMRKSTR` 为空；含空格/逗号/`HLA-DR` 连字符；漏 `CD` 前缀 | 遵循 Assumption 8；`CPMRKSTR` 在 CP 为 **Exp** |
| **标志物** | 单标志物表达 `CPMRKSTR` 漏了开头的定量靶标志物或单位分隔符 | 写成 `CD99 MESF CD45+CD3-CD19+CD99+` |
| **汇总/派生** | 把供应商报告的复孔均值标成 `CPDRVFL='Y'` | 供应商汇总填 `CPCOLSRT='MEAN'`，`CPDRVFL` 留空 |
| **变量名** | 照搬正文笔误写出 `CPBNDAGT`、`CPGATEDEF`、`CPSCMRKS` | 严格使用规范表拼写：**`CPBDAGNT`**、**`CPGATDEF`**、**`CPCSMRKS`** |
| **结果** | 把 `<0.01` 或 `POSITIVE` 塞进数值型 `CPSTRESN`；或 `CPSTRESC` 留空 | `CPSTRESC` 填全值，`CPSTRESN` 仅填纯数值 |
| **状态** | `CPSTAT='NOT DONE'` 同时填结果；或只填 `CPREASND` | 互斥；未做时结果全空 |
| **结构** | 私加 `CPCOMP`、`CPCHANNEL` 等非标列 | 一律放入 `SUPPCP` |

### 10.2 典型 Pinnacle 21（SDTMIG 3.4）提示与 cSDRG 模板

| 检查点（编号与级别以目标 P21 规则库为准） | 常见触发原因 | 是真错吗？ / 处理与 cSDRG 话术 |
|---|---|---|
| `CPMRKSTR` / `CPDTC` / `CPSTRESC` 缺失（`SD0057` 仅检查 Exp 缺列，行值另查） | 未意识到 `CPMRKSTR` 是 CP 的 `Exp` 列 | **真错，必改**（`CPSTAT='NOT DONE'` 时结果列可空）。 |
| `CT2002`（可扩展码表术语检查：`CPTESTCD`/`CPTEST`/`CPCAT`/`CELSTATE`/`UNIT` 不在 CT；具体规则号与级别以目标 P21 规则库为准） | 自造短名、单位不在 `UNIT (C71620)` | 核对 C181171–C181175 与 C71620；若为新词且已申请/暂用自定义，在 cSDRG 注明并列出映射。 |
| 默认 7 列 Key 重复 | 同一访视同一时间点含多亚群/状态/条件/复孔 | 核查业务键是否真重；若合理共存，在 Define-XML 声明扩展 Key 并在 cSDRG 解释：*"CP records within the same visit/timepoint are uniquely distinguished by CPSBMRKS, CPCELSTA, CPTSTCND, and CPREPNUM."* |
| 变量元数据检查点（`CPREPNUM` 未列入 CP 规范表；具体规则号以目标 P21 规则库为准） | 参照 Example 4/8 引入了 `CPREPNUM` | **合法扩展（SDTM v2.0 通用 Findings 变量）**；在 Define-XML 正常定义并 cSDRG 说明：*"CPREPNUM is included per SDTMIG v3.4 Section 6.3.5.3 Examples 4 and 8 to distinguish technical replicates."* |
| 受试者引用完整性及研究日检查点（`USUBJID` 不在 DM / `CPDY=0`；具体规则号以目标 P21 规则库为准） | 关联失配或研究日公式错误 | **真错，必改**。 |

---

## 11. SDTMIG v3.4 vs v3.3 差异清单（含 Appendix E p.453, 456）

| 变更项 | SDTMIG v3.3 | SDTMIG v3.4 | 升级动作 |
|---|---|---|---|
| **域可用性** | **不存在 CP 域**（以往常权宜放在 `LB` 中，并在 `LBTEST` 里塞 `CD4` 等标志物名） | **全新引入正式域（Section 6.3.5.3）**，共 62 个标准变量 | v3.4 项目流式/细胞表型数据迁移到 `cp.xpt`；更新 `TS` 中 `SDTIGVER=3.4`、`SDTMVER=2.0`。 |
| **新增专用变量** | — | 新增 `CPSBMRKS`、`CPCELSTA`、`CPCSMRKS`、`CPTSTCND`、`CPCNDAGT`、`CPBDAGNT`、`CPABCLID`、`CPMRKSTR`（Exp）、`CPGATE`、`CPGATDEF`、`CPSPTSTD`、`CPTSTPNL`、`CPRESSCL`、`CPRESTYP`、`CPCOLSRT`、`CPANMETH` 等 | 严格按 62 列规范表建 Spec，并声明 `CPMRKSTR` 为 `Exp`。 |
| **新增 CT 代码表** | — | `C181171`（`CPCAT`）、`C181172`（`CELSTATE`）、`C181173`（`CPTESTCD`）、`C181174`（`CPTEST`）、`C181175`（`TESTCOND`）、`C177908`（`COLSTYP`）、`C177910`（`RSLSCLRS`）、`C179588`（`RESTYPRS`） | 在 Define-XML 声明上述 codelist 与项目 CT 版本。 |
| **配套样本域** | v3.3 无 `BE`/`BS`/`RELSPEC`/`GF` | 同步新增 `BE`、`BS`、`RELSPEC`、`GF` | 通过 `--REFID` 打通样本采集 → 质控 → 表型/基因组全链路。 |
| **ISO 8601 格式粒度** | 笼统 `ISO 8601` | 细化为 `ISO 8601 datetime or interval` 与 `ISO 8601 duration` | 同步更新 Variables Spec 与 Define-XML 格式列。 |

> **v3.3 项目提醒**：v3.3 中不存在 CP，切勿在 v3.3 提交包中使用；若项目停留在 v3.3 且含流式数据，通常需按申办方与监管沟通方案暂存 `LB`（并在 Define/cSDRG 解释）。

---

## 12. 原文页码速查与进阶自测题

### 12.1 原文页码速查（`SDTMIG_v3.4.pdf`）

| 内容 | PDF 页码 |
|---|---|
| CP Description/Overview（边界、与 LB/IS/MI/IHC 区分） | 199–200 |
| CP Specification（62 个标准变量逐字规范表） | 200–204 |
| CP Assumptions 1–10（成对规则、`Sub` 后缀、单标志物表达、8 条标记串铁律） | 205–208 |
| Examples 1a & 1b（常规免疫表型 + 简化设门） | 208–211 |
| Example 2（淋巴细胞凋亡、`CPCELSTA`/`CPCSMRKS`、活死比值） | 211–212 |
| Example 3（单核细胞亚群、`CPSBMRKS` + `CPCELSTA`） | 212–213 |
| Example 4（刺激条件、`CPREPNUM`、`CPCOLSRT`） | 213–214 |
| Example 5（单标志物 CD95 定量表达 `MdFI`、终门 `Events`） | 214–215 |
| Example 6（复杂 pDC 面板、`CPSPTSTD`） | 215–217 |
| Example 7（最终受体占用率 3 种设门写法） | 217–218 |
| Example 8（受体占用**直接法**全流程） | 218–219 |
| Example 9（受体占用**间接法**全流程） | 219–220 |
| Appendix E（v3.4 新增域清单与 6.3.5.3 说明） | 453, 456 |

### 12.2 进阶自测题（8 题，点击展开答案）

> [!question]- 题 1：以下哪项数据**应该**放进 CP？① 血球分析仪出的淋巴细胞百分比；② 实体瘤 PD-L1 IHC 染色阳性率；③ 未分群 PBMC 经刺激分泌的 IFN-γ；④ 流式测的 `CD45+CD3+CD4+CD8-` 细胞内 IFN-γ。
> **只有 ④** 放 CP！① 归 **[[LB_实验室检查]]**；② 归 **[[MI_显微镜发现]]**（IG 明确排除 IHC）；③ 归 **[[LB_实验室检查]]**（Assumption 2 明确排除未定义表型的 `"PBMC"`）。

> [!question]- 题 2：在 CP 62 个标准变量中，唯一新增的 `Exp` 变量是哪个？`CPSTRESN` 的 Core 属性是什么？
> 唯一新增的 `Exp` 变量是 **`CPMRKSTR`**（全集共 6 Req / 4 Exp / 52 Perm）；**`CPSTRESN` 在 CP 中是 `Perm`**（不同于 BS/LB 的 `Exp`）。

> [!question]- 题 3：判断以下 `CPMRKSTR` 写法哪些违背 Assumption 8：① `45+3+4+`；② `CD45+HLA-DR+`；③ `CD45+CD3+/CD45+`；④ `cCD152+`。
> ① 违背 **8c**（漏 `"CD"` 前缀）；② 违背 **8a**（`HLA-DR` 含连字符，应写 `HLADR+`）；③④ **完全正确**（`/` 分隔分子分母，小写 `c` 表示胞浆定位）。

> [!question]- 题 4：某记录测的是增殖状态的单核细胞（`CPCELSTA = "PROLIFERATING"`），还应注意哪两个联动规则？
> 1. **Assumption 4**：必须同时填写 **`CPCSMRKS`**（如 `"Ki67+"`）；
> 2. **Assumption 5**：`CPTEST` 必须加上 **`"Sub"`** 后缀（如 `"Mono Sub"`）。 本题为亚群命名场景。p.214 的 Stimulation Index 和 p.215 的 CD95 Expression 示例未带后缀，需单独核查。

> [!question]- 题 5：单标志物定量表达检测 `CD99 Expression`（单位 `MESF`，测在 `CD45+CD3-CD19+CD99+` 细胞群上），`CPMRKSTR` 按 Assumption 6b 应该怎么写？
> 应写为 **`"CD99 MESF CD45+CD3-CD19+CD99+"`**（靶标志物 + 空格 + 单位缩写分隔符 + 空格 + 含该靶标志物的完整目标细胞群标记串）。

> [!question]- 题 6：中心实验室报告了 2 个复孔结果及它们的均值 `MEAN`，同时还报告了 `STIMULATED/UNSTIMULATED` 刺激指数。这些均值行和指数行的 `CPDRVFL` 要填 `"Y"` 吗？
> **不要！** 按 **Assumption 3**，供应商按 SOP 计算并报告的结果均视为 collected，**`CPDRVFL` 必须留空**；均值行填 `CPCOLSRT = "MEAN"`，指数行在 `CPANMETH` 写明计算公式。

> [!question]- 题 7：IG 3.4 原文正文和 Assumptions 偶尔出现 `CPBNDAGT`、`CPGATEDEF`、`CPSCMRKS`，在正式 `.xpt` 和 Define-XML 里应该使用哪个拼写？
> 必须以 **CP 官方规范表（p.200–204）** 为准：分别为 **`CPBDAGNT`**（无 N）、**`CPGATDEF`**（无中间 E）、**`CPCSMRKS`**（带 C 无重复 S）。

> [!question]- 题 8：对比 Example 2（淋巴细胞凋亡）中“单个细胞状态的占比”与“活细胞 / 非活细胞比值（`Lym Viable/Lym NonViable`）”，`CPCELSTA` 与 `Sub` 后缀处理有什么不同？
> 单个细胞状态占比填 `CPCELSTA` + `CPCSMRKS` 并在 `CPTEST` 加 **`"Sub"`**；而跨两种状态的**比值**把状态**预协调**进了 `CPTEST`（`Lym Viable/Lym NonViable`），因此**清空 `CPCELSTA`/`CPCSMRKS` 且不加 `"Sub"`**（仅在 `CPMRKSTR` 写出 `CD45+7AAD-/CD45+7AAD+`）。

---

## 相关笔记

- [[00_SDTM教程总索引]]
- [[03_域的分类与数据集结构]]
- [[04_变量角色与Core属性]]
- [[05_变量命名与派生规则]]
- [[06_日期时间与ISO8601]]
- [[07_受控术语与编码]]
- [[DM_人口学]]
- [[LB_实验室检查]]
- [[BS_生物样本发现]]
- [[BE_生物样本事件]]
- [[RELSPEC_相关样本_v3.4]]
- [[GF_基因组学发现]]
- [[IS_免疫原性样本评估]]
- [[MI_显微镜发现]]
- [[EX_暴露]]
- [[PR_操作与程序]]
- [[SUPP_补充限定]]
- [[RELREC_记录关系]]
- [[09_DefineXML与Pinnacle21]]
- [[10_版本差异_v3.3与v3.4]]
