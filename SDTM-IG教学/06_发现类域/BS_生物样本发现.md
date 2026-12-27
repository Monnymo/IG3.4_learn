---
title: BS 生物样本发现（Biospecimen Findings）
updated: 2026-12-20
created: 2026-12-06
tags:
  - SDTM
  - SDTMIG34
  - 发现类
  - BS
  - 生物样本
  - Spec参考
category: 发现类域
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
related:
  - "[[00_SDTM教程总索引]]"
  - "[[BE_生物样本事件]]"
  - "[[RELSPEC_相关样本_v3.4]]"
  - "[[GF_基因组学发现]]"
  - "[[CP_细胞表型发现]]"
  - "[[DM_人口学]]"
  - "[[LB_实验室检查]]"
  - "[[MB_微生物学样本]]"
  - "[[MS_微生物药敏]]"
  - "[[SUPP_补充限定]]"
  - "[[RELREC_记录关系]]"
  - "[[09_DefineXML与Pinnacle21]]"
  - "[[10_版本差异_v3.3与v3.4]]"
---

# BS 生物样本发现（Biospecimen Findings）

> [!summary] 定位：写 BS Spec 的单点参考手册（无需再翻 IG 3.4）
> - **BS（Biospecimen Findings）** 是 **SDTMIG v3.4 自临时规范 SDTMIG-PGx（2015-05-26 发布，即将退役）正式并入主 IG** 的 Findings 域，记录**生物样本本身的属性、质量、纯度、完整性与处理特征测量值**（如体积、细胞活率、溶血程度、A260/A280、A260/A230、28S/18S、RIN/DIN）。
> - 本文档完整收录 **SDTMIG v3.4 Section 6.3.5.2（PDF 第 196–199 页）** 及 **Appendix E（PDF 第 453、456 页）** 的全部元数据、**35 个标准变量逐字规范**（含 Assumption 4 适配 SDTMIG 可添加的 4 个解剖位置变量）、**CT 摘要**、**5 条 Assumptions**、**官方案例 Example 1 + 实战扩展示例**、**Spec/SAS 实战**、**`BSREFID` 跨域联动**、**P21/cSDRG 模板**、**v3.4 vs v3.3 对照（含移除 Maycox 文献引用与 Row 5）** 与 **8 道折叠自测题**。
> - Excel 可直接复制粘贴的 Spec 模板：[BS_Variables_IG34.csv](../11_Spec模板库/BS_Variables_IG34.csv)（UTF-8 with BOM，35 标准变量 + 4 适配追加变量）。

分类：发现类域 ｜ 总索引：[[00_SDTM教程总索引]] ｜ 相关：[[BE_生物样本事件]]、[[RELSPEC_相关样本_v3.4]]、[[GF_基因组学发现]]、[[CP_细胞表型发现]]、[[DM_人口学]]、[[LB_实验室检查]]、[[SUPP_补充限定]]、[[RELREC_记录关系]]

---

## 1. BS 定位与边界（放什么 / 不放什么）

**核心判准**：BS 测量的是**“样本载体本身是什么状态、够不够好、能不能用”**，而**不是**受试者的临床化验结果，也不是样本里的基因变异或细胞免疫表型。BS 并不局限于 PGx（药物基因组学）样本，任何生物样本特征/质控指标均适用（Assumption 1）。

| ✅ 放 BS | ❌ 不放 BS（应放哪里） |
|---|---|
| 样本采集量/分装体积、组织重量、细胞悬液体积 | 受试者的 ALT、肌酐、血糖、血常规、凝血 → [[LB_实验室检查]] |
| 样本质量/完整性：RIN（RNA Integrity Number）、DIN、28S/18S 比值、溶血/黄疸/脂血程度 | 样本生命周期动作（采集、离心、分装、冻存、运输、销毁）→ [[BE_生物样本事件]] |
| 核酸浓度与纯度：DNA/RNA 浓度、A260/A280、A260/A230 | 样本之间的父子/等分/混合衍生家谱 → [[RELSPEC_相关样本_v3.4]] |
| 样本层面细胞总数、作为质控放行的细胞活率、回收率 | 基因突变、融合、拷贝数、表达量、编辑 → [[GF_基因组学发现]] |
| 样本处理特征与适用性判定（是否可用、有无凝块等） | 按标志物定义的细胞谱系、亚群比例、MFI、受体占用 → [[CP_细胞表型发现]] |
| | 微生物培养、鉴定、药敏 → [[MB_微生物学样本]]、[[MS_微生物药敏]] |

### 1.1 五个样本相关域的分工：BE / BS / RELSPEC / GF / CP

| 域 | 观察类 | 回答的问题 | 关键关联键 | 典型例子 |
|---|---|---|---|---|
| [[BE_生物样本事件]] | Events | 样本**经历了什么动作** | `BEREFID` | 采集、离心、提取 RNA、冻存、运输、销毁 |
| **BS** | Findings | 样本**本身测出来是什么状态** | **`BSREFID`** | 体积 4.5 mL、A260/A280 = 2.0、RIN = 9.5 |
| [[RELSPEC_相关样本_v3.4]] | Relationship | 样本**之间是什么父子/混合家谱** | `REFID` / `PARENT` / `LEVEL` | 全血 `SP-001` → 血浆 `SP-002` → DNA `SP-003` |
| [[GF_基因组学发现]] | Findings | 样本里的**核酸/基因组有什么发现** | `GFREFID` | EGFR L858R、BRCA1 变异、转录本表达 |
| [[CP_细胞表型发现]] | Findings | 样本里的**细胞按标志物是什么表型** | `CPREFID` | CD4+ T 细胞占比、PD-1 MFI、受体占用率 |

> [!note] 为什么 IG 3.4 正文说 BS “未来还会大幅修订”？
> Section 6.3.5.2 开篇明确注明：BE、BS 与 RELSPEC 是从 2015-05-26 发布的临时规范 **SDTMIG-PGx** 复制并做最小幅修订而并入 v3.4 的（以准备在 v3.4 发布后退役 SDTMIG-PGx），未来版本的 SDTMIG 仍将对这三个域进行更深入的修订。因此在编写当前 v3.4 项目 Spec 时，务必**以 v3.4 规范表为准**，同时关注 `BSSPEC`/`BSANTREG` 的 SDTMIG 适配规则（见第 5 节 Assumption 4）。

---

## 2. 数据集级元数据与物理结构（Datasets Spec 直接抄）

| 元数据属性 | 标准取值 | 备注 |
|---|---|---|
| Dataset Name | `BS` | 域缩写大写 |
| Filename | `bs.xpt` | SAS Transport V5 文件名小写 |
| Dataset Label | `Biospecimen Findings` | ≤40 字符 |
| Class | `FINDINGS` | 发现类（Section 6.3.5 样本类发现域） |
| Structure | `One record per measurement per biospecimen identifier per subject` | 每个受试者、每个样本标识下、每项测量一行 |
| Purpose | `Tabulation` | 制表数据集 |
| Repeating | `Yes` | 同一受试者、同一样本通常多行 |
| IsReferenceData | `No` | 受试者级数据 |
| Primary Keys | `STUDYID`, `USUBJID`, `BSREFID`, `BSTESTCD` | 注：若同一样本同一项目在多个时间点重复测，需配合 `BSTPT`/`BSTPTNUM`/`BSDTC` 在 Define 中说明 |
| 是否有 `--SEQ` | **有**，`BSSEQ`（Req） | 在 `USUBJID` 内唯一，可为任意有效数值（含小数） |
| 配套数据集 | `SUPPBS`（`suppbs.xpt`） | 有非标补充信息时生成 |
| 标准变量总数 | **35 个** | **Req 6 / Exp 9 / Perm 20**；**Char 29 / Num 6**（`BSSEQ`、`BSSTRESN`、`VISITNUM`、`VISITDY`、`BSDY`、`BSTPTNUM` 为 Num） |

> [!important] 写 Spec 时容易看错的 6 个 Core 属性（务必核对原文！）
> 与通用的 `Generic Specimen-based Lab Findings`（6.3.5.1）和 `CP`/`LB` 不同，**BS 官方规范表（p.196–198）将以下 6 个常被误以为是 `Perm` 的变量标为了 `Exp`**：
> - **`BSREFID`** = **Exp**（CP/LB 中是 Perm）
> - **`BSCAT`** = **Exp**（CP/LB 中是 Perm）
> - **`BSORRESU`** = **Exp**（CP/LB 中是 Perm）
> - **`BSSTRESN`** = **Exp**（CP 中是 Perm）
> - **`BSSTRESU`** = **Exp**（CP 中是 Perm）
> - **`VISITNUM`** = **Exp**（CP 中是 Perm）

---

## 3. 35 个标准变量全量规范表（Variables Spec 直接抄）

### 3.1 功能分组速记导航（6 组共 35 个）

| 分组 | 回答的问题 | 包含变量 | 数量 |
|---|---|---|---|
| ① 标识类 | 哪个研究、哪个受试者、哪件样本、第几行？ | `STUDYID`、`DOMAIN`、`USUBJID`、`SPDEVID`、`BSSEQ`、`BSGRPID`、`BSREFID`、`BSSPID` | 8 |
| ② 主题与同义 | 测的是样本的什么指标？ | `BSTESTCD`、`BSTEST` | 2 |
| ③ 分组类 | 属于哪个检测大类/子类？ | `BSCAT`、`BSSCAT` | 2 |
| ④ 结果与状态 | 原值、标准值、单位与未做原因是什么？ | `BSORRES`、`BSORRESU`、`BSSTRESC`、`BSSTRESN`、`BSSTRESU`、`BSSTAT`、`BSREASND` | 7 |
| ⑤ 记录与样本限定 | 哪家实验室测、什么样本/部位/状况/方法、是否基线？ | `BSNAM`、`BSSPEC`、`BSANTREG`、`BSSPCCND`、`BSMETHOD`、`BSBLFL` | 6 |
| ⑥ 时间类 | 哪次访视、何时采集、第几天、哪个计划时间点？ | `VISITNUM`、`VISIT`、`VISITDY`、`BSDTC`、`BSDY`、`BSTPT`、`BSTPTNUM`、`BSELTM`、`BSTPTREF`、`BSRFTDTC` | 10 |

### 3.2 官方物理顺序 35 变量逐字规范表

> 写 Excel Spec 想整列复制粘贴？直接打开：[BS_Variables_IG34.csv](../11_Spec模板库/BS_Variables_IG34.csv)（UTF-8 with BOM，Windows Excel 双击不乱码，另附 Assumption 4 的 4 个 SDTMIG 适配追加变量）。

|   # | Variable Name | 官方 Variable Label | Type | CT / Codelist / Format¹ | Role | Core | Spec 常用 Origin | 中文释义与 CDISC Notes 完整细则 |
| --: | --- | --- | --- | --- | --- | --- | --- | --- |
|   1 | `STUDYID` | Study Identifier | Char | — | Identifier | **Req** | Protocol | 研究唯一编号；全库所有域取值必须完全一致。 |
|   2 | `DOMAIN` | Domain Abbreviation | Char | `BS` | Identifier | **Req** | Assigned | 域两字符缩写，固定填 `"BS"`。 |
|   3 | `USUBJID` | Unique Subject Identifier | Char | — | Identifier | **Req** | Derived | 全局唯一受试者编号，必须存在于 [[DM_人口学]]。 |
|   4 | `SPDEVID` | Sponsor Device Identifier | Char | — | Identifier | Perm | CRF / Vendor | 申办方定义的设备编号（测量涉及设备时填；勿作样本 ID）。 |
|   5 | `BSSEQ` | Sequence Number | **Num** | — | Identifier | **Req** | Derived | 受试者内唯一序号；可为任意有效数字（含小数），不必从 1 开始。 |
|   6 | `BSGRPID` | Group ID | Char | — | Identifier | Perm | Assigned / Vendor | 关联同一受试者内一组相关 BS 记录（如同一质控面板）。 |
|   7 | `BSREFID` | Reference ID | Char | — | Identifier | **Exp** | Vendor / CRF | **核心样本关联键**（如实验室样本 ID）；须与 BE/RELSPEC/GF/CP/LB 对齐。 |
|   8 | `BSSPID` | Sponsor-Defined Identifier | Char | — | Identifier | Perm | CRF / Vendor | 申办方自定义编号（如 CRF 行号、LIMS 流水号、条码号）。 |
|   9 | `BSTESTCD` | Biospecimen Test Short Name | Char | `(BSTESTCD)` | **Topic** | **Req** | Assigned / Vendor | 短名（≤8 字符，**不能以数字开头**，如 `VOLUME`、`RIN`、`I28S18S`）。 |
|  10 | `BSTEST` | Biospecimen Test Name | Char | `(BSTEST)` | Synonym Qualifier | **Req** | Assigned / Vendor | 长名（≤40 字符，如 `Volume`、`RNA Integrity Number`），与 `BSTESTCD` 一一对应。 |
|  11 | `BSCAT` | Category for Biospecimen Test | Char | — | Grouping Qualifier | **Exp** | Assigned | 检测大类，原文示例：`MEASUREMENT`、`QUALITY`、`QUALITY CONTROL`。 |
|  12 | `BSSCAT` | Subcategory for Biospecimen Test | Char | — | Grouping Qualifier | Perm | Assigned | `BSCAT` 的进一步细分。 |
|  13 | `BSORRES` | Result or Finding in Original Units | Char | — | Result Qualifier | **Exp** | Vendor / CRF | 原始收集/接收结果（字符型，不做单位换算）。 |
|  14 | `BSORRESU` | Original Units | Char | `(UNIT)` | Variable Qualifier | **Exp** | Vendor / CRF | 原单位（如 `mg`、`mL`）；无量纲比值（如 A260/A280、RIN）可留空。 |
|  15 | `BSSTRESC` | Character Result/Finding in Std Format | Char | — | Result Qualifier | **Exp** | Derived | 标准化格式/单位后的字符结果；所有结果均须存放，数值同时存 `BSSTRESN`。 |
|  16 | `BSSTRESN` | Numeric Result/Finding in Standard Units | **Num** | — | Result Qualifier | **Exp** | Derived | 标准单位下的数值结果（由 `BSSTRESC` 复制为数值）；纯文字结果留空。 |
|  17 | `BSSTRESU` | Standard Units | Char | `(UNIT)` | Variable Qualifier | **Exp** | Derived | `BSSTRESC`/`BSSTRESN` 的标准单位；无量纲比值可留空。 |
|  18 | `BSSTAT` | Completion Status | Char | `(ND)` | Record Qualifier | Perm | CRF / Vendor | 未完成状态：仅允许空值或 `"NOT DONE"`（与结果互斥）。 |
|  19 | `BSREASND` | Reason Test Not Done | Char | — | Record Qualifier | Perm | CRF / Vendor | 未完成原因，仅在 `BSSTAT = "NOT DONE"` 时填写。 |
|  20 | `BSNAM` | Vendor Name | Char | — | Record Qualifier | Perm | Assigned / Vendor | 提供检测结果的供应商/实验室名称或标识（原文 CT 列为空）。 |
|  21 | `BSSPEC` | Specimen Type | Char | `(SPECTYPE)(GENSMP)` | Record Qualifier | Perm | CRF / Vendor | 被测样本类型（如 `SERUM`、`PLASMA`、`URINE`、`SOFT TISSUE`、`rRNA`）。详见 Assumptions 2–4。 |
|  22 | `BSANTREG` | Anatomical Region of Specimen | Char | `*` | Variable Qualifier | Perm | CRF / Vendor | 组织/器官样本的具体解剖或生物学区域（如 `CORTEX`、`MEDULLA`、`MUCOSA`）。按 Assumption 4 适配 SDTMIG 时改用 `BSLOC` 并移除此列。 |
|  23 | `BSSPCCND` | Specimen Condition | Char | `(SPECCOND)` | Record Qualifier | Perm | Vendor / CRF | 样本物理状况（如 `HEMOLYZED`、`ICTERIC`、`LIPEMIC`）。 |
|  24 | `BSMETHOD` | Method of Test or Examination | Char | `(METHOD)` | Record Qualifier | Perm | Vendor / CRF | 检测方法（如 `SPECTROPHOTOMETRY`、`ELECTROPHORESIS`）。 |
|  25 | `BSBLFL` | Baseline Flag | Char | `(NY)` | Record Qualifier | Perm | Derived | 基线标志；仅填 `"Y"` 或空。 |
|  26 | `VISITNUM` | Visit Number | **Num** | — | **Timing** | **Exp** | CRF / Derived | 临床访视数值编号，用于排序（BS 中为 Exp）。 |
|  27 | `VISIT` | Visit Name | Char | — | **Timing** | Perm | CRF / Derived | 方案定义的临床访视名称。 |
|  28 | `VISITDY` | Planned Study Day of Visit | **Num** | — | **Timing** | Perm | Derived / TV | 计划访视研究日（整数）。 |
|  29 | `BSDTC` | Date/Time of Specimen Collection | Char | `ISO 8601 datetime or interval` | **Timing** | **Exp** | CRF / Vendor | **样本采集日期/时间**（非 QC 检测日期！），用于与 BE/GF/LB 对齐。 |
|  30 | `BSDY` | Study Day of Specimen Collection | **Num** | — | **Timing** | Perm | Derived | 样本采集日相对 `DM.RFSTDTC` 的整数研究日（无第 0 天）。 |
|  31 | `BSTPT` | Planned Time Point Name | Char | — | **Timing** | Perm | Protocol / CRF | 方案规定的计划时间点文本描述（如 `PRE-FREEZE`、`POST-THAW`）。 |
|  32 | `BSTPTNUM` | Planned Time Point Number | **Num** | — | **Timing** | Perm | Assigned / Protocol | `BSTPT` 的数值排序版本。 |
|  33 | `BSELTM` | Planned Elapsed Time from Time Point Ref | Char | `ISO 8601 duration` | **Timing** | Perm | Protocol | 相对 `BSTPTREF` 的计划经过时间（ISO 8601 duration，如 `-PT15M`、`PT24H`）。 |
|  34 | `BSTPTREF` | Time Point Reference | Char | — | **Timing** | Perm | Protocol | `BSELTM`/`BSTPTNUM`/`BSTPT` 所参照的固定时间点名称（如 `PREVIOUS DOSE`、`PREVIOUS MEAL`）。 |
|  35 | `BSRFTDTC` | Date/Time of Reference Time Point | Char | `ISO 8601 datetime or interval` | **Timing** | Perm | CRF / Derived | `BSTPTREF` 对应固定参考时间点的实际日期/时间。 |

> **IG 原文表注说明**：¹ `*` 表示可能受控术语约束；圆括号 `(CODELIST)` 表示直接绑定 CDISC/NCI 代码表；`BS` 为固定字面量。

### 3.3 Assumption 4：适配 SDTMIG 时的 4 个替换/追加变量

| 追加变量 | 官方 Label | Type | CT | Role | 说明 |
|---|---|---|---|---|---|
| `BSLOC` | Location Used for the Measurement | Char | `(LOC)` | Record Qualifier | 取代 `BSANTREG` 的标准位置变量（同时 `BSSPEC` 改用 `SPECTYPE` `C78734`） |
| `BSLAT` | Laterality | Char | `(LAT)` | Variable Qualifier | 侧别（修饰 `BSLOC`） |
| `BSDIR` | Directionality | Char | `(DIR)` | Variable Qualifier | 方向（修饰 `BSLOC`） |
| `BSPORTOT` | Portion or Totality | Char | `(PORTOT)` | Variable Qualifier | 部分/整体（修饰 `BSLOC`） |

> [!warning] BS 标准规范表里**没有**的常见字段（不要照搬 LB/CP！）
> `BSDRVFL`、`BSLOINC`、`BSEVAL`、`BSBDAGNT`、`BSCLSIG`、`BSLOBXFL`、`EPOCH`、`TAETORD`、`BSXFN`、`BSRUNID` 均**不在 BS 的 35 变量规范表**中。若项目确实需要这些字段（例如检测日期 `BSQCDTC`、临床意义 `BSCLSIG`、分析批次号 `BSRUNID`），请放入 **`SUPPBS`** 并写入 Define-XML，或在 cSDRG 中解释。

---

## 4. 受控术语（CT）摘要速查

| # | Codelist Name | NCI Code | 绑定 BS 变量 | 常用值 / 要点 |
|---:|---|---|---|---|
| 1 | `DOMAIN` | `C66734` | `DOMAIN` | 固定填 `BS` |
| 2 | `BSTESTCD` / `BSTEST` | `C124300` / `C124299` | `BSTESTCD` / `BSTEST` | 须核对项目锁定 CT 版本；短名 ≤8 字符且**不得以数字开头**（IG 示例 `28S/18S` 写作 `I28S18S`） |
| 3 | `UNIT` | `C71620` | `BSORRESU`、`BSSTRESU` | 优先采用绑定表中的提交值（如 `mL`、`ug/L`、`%`）。下例原单位 `ng/uL` 在 2026-03-27 版 UNIT 中未列出，保留时按扩展项说明依据。无量纲比值可空 |
| 4 | `ND` | `C66789` | `BSSTAT` | `NOT DONE` 或空 |
| 5 | `SPECTYPE` | `C78734` | `BSSPEC` | SDTMIG 适配推荐（Assumption 4），如 `BLOOD`、`PLASMA`、`SERUM`、`URINE`、`SOFT TISSUE` |
| 6 | `GENSMP` | `C111114` | `BSSPEC` | 遗传物质生物样本（Assumption 2），如 `DNA`、`RNA`、`rRNA` |
| 7 | `SPEC` *(SEND)* | `C77529` | `BSSPEC` | 原 SDTMIG-PGx 非遗传样本说明引用了 SEND 的 `SPEC`（Assumption 3），临床提交一般按 Assumption 4 改为 `SPECTYPE` |
| 8 | `SPECCOND` | `C78733` | `BSSPCCND` | 样本状况，如 `HEMOLYZED`、`ICTERIC`、`LIPEMIC` |
| 9 | `METHOD` | `C85492` | `BSMETHOD` | 检测方法，如 `SPECTROPHOTOMETRY`、`ELECTROPHORESIS`、`FLUOROMETRY` |
| 10 | `NY` | `C66742` | `BSBLFL` | 仅填 `Y` 或空 |

> [!tip] `BSANTREG` 的 CT 提示
> `BSANTREG` 在原文标注 `*`（非正式 NCI 括号 codelist），示例给出 `CORTEX`、`MEDULLA`、`MUCOSA`；若按 Assumption 4 改用 `BSLOC`，则对应 `(LOC)` 代码表，原区域信息可放 `SUPPBS` 修饰 `BSLOC`。

---

## 5. IG 3.4 官方 5 条 Assumptions 与 Example 1 精讲

### 5.1 官方 Assumptions 1–5（PDF p.198）

| 编号 | 规则核心内容与 Spec 落地要求 |
|---|---|
| **1** | **不限于 PGx**：BS 用于存储样本处理与特征发现（类型、数量、大小、纯度、完整性等），**不限于药物基因组学（PGx）样本**。 |
| **2** | **遗传物质 `BSSPEC`**：对于遗传物质类生物样本，`BSSPEC` 取值来自 **`GENSMP`（`C111114`）** 代码表。 |
| **3** | **非遗传物质 `BSSPEC`（PGx 历史口径）**：非遗传样本取自 **`SPEC`（`C77529`）** 代码表（属于 SEND 术语）；需要进一步限定器官内具体区域时使用 `BSANTREG`。 |
| **4** | **适配 SDTMIG 的推荐做法**：在人类临床试验 SDTMIG 提交中使用 BS 时，`BSSPEC` 使用 **`SPECTYPE`（`C78734`）**，按需添加 **`--LOC`、`--LAT`、`--DIR`、`--PORTOT`**，并**移除 `BSANTREG`**；原应填入 `BSANTREG` 的值放入补充限定词（`SUPPBS`）以修饰 `BSLOC` 而非 `BSSPEC`。 |
| **5** | **一般不在 BS 中使用的变量**：`--POS`、`--ORNLO`*、`--ORNHI`*、`--STRNLO`*、`--STNRHI`、`--STNRC`、`--NRIND`、`--LEAD`、`--CSTATE`、`--ACPTFL`、`--FAST`、`--TOX`、`--TOXGR`、`--SEV`、`--DTHREL`。 |

> [!warning] IG 3.4 原文两处勘误提示（写 Spec 时注意！）
> 1. **Assumption 5（p.198）**：原文把 `--ORNRLO`、`--ORNRHI`、`--STNRLO` 少印了一个字母 `R`（写成了 `--ORNLO`、`--ORNHI`、`--STRNLO`），正确标准变量名带 `R`。
> 2. **Example 1（p.199）**：从旧版 SDTMIG-PGx 搬运时，示范表头保留了 **`BSXFN`** 和 **`BSRUNID`** 两列——但这两列**并不在 BS 的 35 变量规范表中**（`--XFN` 属通用 Findings 变量，`--RUNID` 在 PGx/实验室场景常见，临床提交若使用须在 Define-XML 明确来源与角色，或放 `SUPPBS`）。

### 5.2 官方 Example 1：RNA 纯度与完整性 QC〔IG p.198–199〕

演示同一份 `rRNA` 样本（`BSREFID = 1148.26704`）在基线访视（`2005-03-21T11:28:17`）做的 4 项质控测量。注意 Row 3 因为 `TESTCD` 不能以数字开头，将 `28S/18S` 命名为 **`I28S18S`**（前缀 `I` 代表 Integrity）：

| Row | STUDYID | DOMAIN | USUBJID | BSSEQ | BSREFID | BSTESTCD | BSTEST | BSCAT | BSORRES | BSSTRESC | BSSTRESN | BSXFN* | BSNAM | BSSPEC | BSMETHOD | BSRUNID* | VISIT | VISITNUM | VISITDY | BSDTC |
|---:|---|---|---|---:|---|---|---|---|---|---|---|---|---|---|---|---|---|---:|---:|---|
| 1 | A12345 | BS | 43871 | 1 | 1148.26704 | `A260A230` | `A260/A230` | `QUALITY CONTROL` | 2.05 | 2.05 | 2.05 | 2.16.090.1.135764.3.4:7280912 | Deluxe Central Labs | `rRNA` | `SPECTROPHOTOMETRY` | 1000450001 | Baseline | 1 | 1 | 2005-03-21T11:28:17 |
| 2 | A12345 | BS | 43871 | 2 | 1148.26704 | `A260A280` | `A260/A280` | `QUALITY CONTROL` | 2 | 2 | 2 | 2.16.090.1.135764.3.4:7280912 | Deluxe Central Labs | `rRNA` | `SPECTROPHOTOMETRY` | 1000450001 | Baseline | 1 | 1 | 2005-03-21T11:28:17 |
| 3 | A12345 | BS | 43871 | 3 | 1148.26704 | `I28S18S` | `28S/18S` | `QUALITY CONTROL` | 1.2 | 1.2 | 1.2 | 2.16.090.1.135764.3.4:7280912 | Deluxe Central Labs | `rRNA` | `ELECTROPHORESIS` | 1000450001 | Baseline | 1 | 1 | 2005-03-21T11:28:17 |
| 4 | A12345 | BS | 43871 | 4 | 1148.26704 | `RIN` | `RNA INTEGRITY NUMBER` | `QUALITY CONTROL` | 9.5 | 9.5 | 9.5 | 2.16.090.1.135764.3.4:7280912 | Deluxe Central Labs | `rRNA` | `ELECTROPHORESIS` | 1000450001 | Baseline | 1 | 1 | 2005-03-21T11:28:17 |

*注：`BSXFN`、`BSRUNID` 为原文 Example 1 保留列，非 BS 35 标准规范表变量。四个指标均为无量纲值，故示范表未列 `BSORRESU`/`BSSTRESU`（实际提交仍需按表结构建列并置空或依项目需要说明）。*

### 5.3 实战扩展示例：全血 → 血浆 → DNA 样本质控链条

假设受试者 `ABC-001-001`（`RFSTDTC = 2024-03-01`），全血 `SP-001` 分离出血浆 `SP-002`，提取 DNA `SP-003`，另有一项因样本不足未测：

| BSSEQ | BSREFID | BSTESTCD | BSTEST | BSCAT | BSORRES | BSORRESU | BSSTRESC | BSSTRESN | BSSTRESU | BSSTAT | BSREASND | BSSPEC | BSSPCCND | BSMETHOD | BSBLFL | VISITNUM | BSDTC | BSDY |
|---:|---|---|---|---|---|---|---|---:|---|---|---|---|---|---|---|---:|---|---:|
| 1 | `SP-001` | `VOLUME` | Volume | QUANTITY | 8.0 | mL | 8.0 | 8.0 | mL | | | BLOOD | | | Y | 1 | 2024-03-01 | 1 |
| 2 | `SP-002` | `HEMOLYS` | Hemolysis | QUALITY | MILD | | MILD | | | | | PLASMA | HEMOLYZED | VISUAL | Y | 1 | 2024-03-01 | 1 |
| 3 | `SP-003` | `CONC` | Concentration | QUANTITY | 55.2 | ng/uL | 55.2 | 55.2 | ng/uL | | | DNA | | FLUOROMETRY | Y | 1 | 2024-03-01 | 1 |
| 4 | `SP-003` | `DIN` | DNA Integrity Number | QUALITY | | | | | | `NOT DONE` | `INSUFFICIENT SPECIMEN` | DNA | | ELECTROPHORESIS | | 1 | 2024-03-01 | 1 |

**要点**：Row 2 是字符结果，`BSSTRESC = "MILD"` 而 `BSSTRESN` 留空；`BSSPCCND = "HEMOLYZED"` 与溶血检测项可并存。Row 4 体现 `BSSTAT = "NOT DONE"` 时结果全空、`BSREASND` 写明原因。

---

## 6. Spec 撰写与 SAS 编程派生实战手册

### 6.1 编写 BS Spec 的 5 张表必检清单

| Spec 工作表 | 必检项 |
|---|---|
| **`Datasets`** | Dataset=`BS`、Label=`Biospecimen Findings`、Class=`FINDINGS`、Structure=`One record per measurement per biospecimen identifier per subject`、Keys=`STUDYID, USUBJID, BSREFID, BSTESTCD`。 |
| **`Variables`** | 按本文 3.2 节逐列对齐 35 列物理顺序与 Label；核对 `BSREFID`/`BSCAT`/`BSORRESU`/`BSSTRESN`/`BSSTRESU`/`VISITNUM` 均为 **`Exp`**；若按 Assumption 4 使用 `BSLOC`/`BSLAT`/`BSDIR`/`BSPORTOT`，移除 `BSANTREG`。 |
| **`Methods`** | 写清 `BSREFID` 统一编号规范（与 BE/RELSPEC/GF/CP 对齐）、单位换算规则、`BSDTC` 取样本采集日（非检测日）、重复测量时间点规则（`BSTPT*`）、`BSBLFL` 基线选取逻辑。 |
| **`CodeLists`** | 明确 `BSSPEC` 采用 `SPECTYPE (C78734)` 还是 `GENSMP (C111114)`（或二者并存，分别说明适用范围）；绑定 `BSTESTCD`/`BSTEST`/`UNIT`/`ND`/`SPECCOND`/`METHOD`/`NY`。 |
| **`ValueLevel`（`SUPPBS`）** | 收集到的非标字段（如检测日期 `BSQCDTC`、冻融次数 `FRZTHWN`、临床意义 `BSCLSIG`、`BSDRVFL`、`BSRUNID`）逐一定义 `QNAM`（≤8 字符）、`IDVAR='BSSEQ'`。 |

### 6.2 核心派生逻辑与 SAS 收尾模板

```sas
data bs_raw;
    length bsstresc $200 bsstresu $40 _op $2;
    set raw_bs; /* 已合入 DM.RFSTDTC */
/* 1. BS 核心结果三件套标准化与单位换算示例 */
if bsstat = 'NOT DONE' then do;
    call missing(bsorres, bsorresu, bsstresc, bsstresn, bsstresu);
end;
else do;
    /* 示例：1 ng/uL = 1000 ug/L。原单位按项目扩展保留，标准单位选用 UNIT 中的 ug/L */
    if bstestcd = 'CONC' and upcase(bsorresu) = 'NG/UL' then do;
        _num = input(bsorres, ?? best32.);
        if not missing(_num) then do;
            bsstresn = _num * 1000;
            bsstresc = strip(put(bsstresn, best32.));
            bsstresu = 'ug/L';
        end;
        else do;
            /* 处理带 </> 等比较符的结果：拆分符号并同步换算至 BSSTRESC，BSSTRESN 留空 */
            call missing(bsstresn);
            if prxmatch('/^(<=|>=|<|>)\s*[+-]?(\d+\.?\d*|\.\d+)$/', strip(bsorres)) then do;
                _op = prxchange('s/^(<=|>=|<|>)\s*.*$/$1/', 1, strip(bsorres));
                _nv = input(prxchange('s/^(<=|>=|<|>)\s*//', 1, strip(bsorres)), ?? best32.);
                bsstresc = cats(_op, strip(put(_nv * 1000, best32.)));
                bsstresu = 'ug/L';
            end;
            else do;
                bsstresc = strip(bsorres);
                bsstresu = strip(bsorresu);
            end;
        end;
    end;
    else do;
        bsstresc = strip(bsorres);
        bsstresu = strip(bsorresu);
        /* 仅当为纯数值字符时转入 BSSTRESN，避免 <0.01 或 MILD 报错 */
        if not missing(bsstresc) and prxmatch('/^[+-]?(\d+\.?\d*|\.\d+)$/', bsstresc) then
            bsstresn = input(bsstresc, best.);
        else
            call missing(bsstresn);
    end;
end;

/* 2. 研究日 BSDY 计算（无第 0 天；仅完整 YYYY-MM-DD 计算） */
if index(strip(bsdtc), '/') = 0 and prxmatch('/^\d{4}-\d{2}-\d{2}(T\d{2}(:\d{2}(:\d{2}(\.\d+)?)?)?(Z|[+-]\d{2}:\d{2})?)?$/', strip(bsdtc)) and index(strip(rfstdtc), '/') = 0 and prxmatch('/^\d{4}-\d{2}-\d{2}(T\d{2}(:\d{2}(:\d{2}(\.\d+)?)?)?(Z|[+-]\d{2}:\d{2})?)?$/', strip(rfstdtc)) then do;
    _bsdt = input(substr(strip(bsdtc), 1, 10), ?? yymmdd10.);
    _rfdt = input(substr(strip(rfstdtc), 1, 10), ?? yymmdd10.);
    if not missing(_bsdt) and not missing(_rfdt) then
        bsdy = _bsdt - _rfdt + (_bsdt >= _rfdt);
end;
drop _op _nv _num _bsdt _rfdt;
run;

/* 3. 按业务键排序后生成受试者内唯一 BSSEQ */
proc sort data=bs_raw;
    by studyid usubjid bsrefid bsdtc bstestcd bstptnum;
run;

data bs_final;
    set bs_raw;
    by studyid usubjid;
    if first.usubjid then bsseq = 0;
    bsseq + 1;
run;
```

---

## 7. 与其他域的跨表一致性勾稽矩阵

| 关联域 | 关键勾稽规则（QC 必查） |
|---|---|
| [[DM_人口学]] | `BS.USUBJID ∈ DM.USUBJID`；`BS.BSDY` 严格基于 `DM.RFSTDTC` 计算（无 0）。 |
| [[BE_生物样本事件]] | **`BS.BSREFID = BE.BEREFID`**；`BS.BSDTC`（采集时间）应与该样本在 `BE` 中的采集事件时间对齐（不要填 QC 完成时间）。 |
| [[RELSPEC_相关样本_v3.4]] | **`BS.BSREFID = RELSPEC.REFID`**；母样本与子/混合样本各有独立 `REFID`，BS 指向**实际被测那一级样本**。 |
| [[GF_基因组学发现]] | **`BS.BSREFID = GF.GFREFID`**；核酸浓度/A260A280/RIN/DIN 等 BS 质控结果用于解释 GF 检测成功、失败或排除原因。 |
| [[CP_细胞表型发现]] | **`BS.BSREFID = CP.CPREFID`**；作为样本质量放行的细胞总数/活率放 BS，作为免疫表型 panel 读数的细胞状态结果放 CP，**避免同一数值两处重复提交**。 |
| [[LB_实验室检查]] | 主题隔离：临床化验放 LB，样本载体 QC 放 BS；同一管血同时有 LB 与 BS 时，用 `LBREFID = BSREFID` 与采集时间对齐。 |
| [[SUPP_补充限定]] | `SUPPBS` 关联键固定为 `RDOMAIN='BS'`、`IDVAR='BSSEQ'`、`IDVARVAL=strip(put(BSSEQ, best.))`。 |
| [[RELREC_记录关系]] | 需要表达**记录—记录**关系（如某条 BS 失败直接关联某条 GF/CP 未做）且 `--REFID` 不足以表达时使用；不替代 RELSPEC 的样本家谱功能。 |

---

## 8. 常见错误清单 + Pinnacle 21 核查对照与 cSDRG 解释模板

> **导出核查**　原始采集单位与标准结果单位分别审核。`ng/uL` 在本次 UNIT 中触发 CT2002，须核对原始单位和扩展依据。对带比较符的结果保留字符结果。只有这类结果时 BSSTRESN 可整列为空。若按研究阶段追加 EPOCH，导出选择列时也要保留，不能仅靠固定的 35 列清单。

### 8.1 高频错误快速自查表

| 类别 | 典型错误 | 正确做法 |
|---|---|---|
| **标识** | `BSREFID` 为空，或与 `BE.BEREFID`/`RELSPEC.REFID` 编号体系不一致 | 项目启动前统一样本编号；`BSREFID` 在 BS 为 **Exp** |
| **主题** | `BSTESTCD` 以数字开头（如 `28S18S`）或超 8 字符（如 `DNA_CONCENTRATION`） | 参照 Example 1 用 `I28S18S`，≤8 字符且匹配 C124300/C124299 |
| **Core** | 误将 `BSREFID`/`BSCAT`/`BSORRESU`/`BSSTRESN`/`BSSTRESU`/`VISITNUM` 当成 Perm 直接删除或留空 | 对照 BS 规范表，这 6 列在 BS 均为 **Exp** |
| **结果** | 只填 `BSORRES` 不填 `BSSTRESC`；或单位换算只改单位不改数值 | 三件套同步标准化；数值型同步填 `BSSTRESN` |
| **结果** | 把 `MILD`/`POSITIVE` 等文字塞进数值变量 `BSSTRESN` | 文字结果仅放 `BSORRES`/`BSSTRESC`，`BSSTRESN` 留空 |
| **状态** | `BSSTAT='NOT DONE'` 同时有结果值，或只填 `BSREASND` 没填 `BSSTAT` | 二者互斥；未做时结果变量全空 |
| **时间** | 把 QC **检测日期**填进 `BSDTC` | `BSDTC` 只能填**样本采集时间**；检测日期若需保留放 `SUPPBS` |
| **边界** | 把 ALT/肌酐写进 BS、把 EGFR 突变写进 BS、把 CD4% 写进 BS | 分别归入 LB / GF / CP |
| **结构** | 直接给 `bs.xpt` 加 `BSBDAGNT`/`BSCLSIG`/`BSDRVFL`/`BSLOINC` | 放入 `SUPPBS` 并在 Define-XML 声明 |
| **版本** | 在 SDTMIG v3.3 项目中直接提交 `bs.xpt` | v3.3 主 IG 无 BS，仅 v3.4 项目可直接按主 IG 提交 |

### 8.2 典型 Pinnacle 21（SDTMIG 3.4）提示与 cSDRG 模板

| 检查点（编号与级别以目标 P21 规则库为准） | 常见触发原因 | 是真错吗？ / 处理与 cSDRG 话术 |
|---|---|---|
| `BSREFID`/`BSCAT`/`BSSTRESN` 等 Exp 缺失（`SD0057` 仅检查 Exp 缺列，行值另查） | 未按 BS 规范表保留 Exp 列，或字符结果导致整列 `BSSTRESN` 为空 | 若为纯定性/无量纲检测导致 `BSSTRESN`/`BSORRESU` 全空：**可解释**，在 cSDRG 说明：*"BSORRESU/BSSTRESU/BSSTRESN are null for dimensionless or qualitative biospecimen tests (e.g., Hemolysis visual grading)."* |
| `CT2002`（可扩展码表术语检查：`BSSPEC` 不在 codelist 中；具体规则号与级别以目标 P21 规则库为准） | 混合使用了 `SPECTYPE (C78734)` 与 `GENSMP (C111114)`（如 `rRNA`/`DNA` 与 `PLASMA`） | 核对项目锁定 CT 与 Assumption 2–4；若混用需在 Define-XML 用 Value-Level Metadata 区分绑定 codelist，并在 cSDRG 注明。 |
| 受试者引用完整性检查点（`USUBJID` 不在 `DM`；具体规则号以目标 P21 规则库为准） | 样本来自未入 DM 的记录 | **真错，必改**。 |
| 非标准/追加变量元数据检查点（`BSXFN`/`BSRUNID`；具体规则号以目标 P21 规则库为准） | 照抄了 IG Example 1 中的 `BSXFN`/`BSRUNID` | 核对是否真正需要；若使用 `BSRUNID`，推荐移至 `SUPPBS`，或按 Define-XML 规范在 cSDRG 说明其源自 SDTMIG v3.4 Section 6.3.5.2 Example 1。 |
| `BSDY = 0` 或与 `RFSTDTC` 不符 | 研究日公式误算为 0 或对部分日期强行补 `01` | **真错，必改**。 |

---

## 9. SDTMIG v3.4 vs v3.3 差异清单（含 Appendix E p.453, 456）

| 变更项 | SDTMIG v3.3 | SDTMIG v3.4 | 升级动作 |
|---|---|---|---|
| **域可用性** | **不在主 IG 正式域清单中**（仅存在于 2015-05-26 发布的临时规范 `SDTMIG-PGx v1.0`） | **正式并入主 IG（Section 6.3.5.2）**，`SDTMIG-PGx` 即将退役 | v3.4 项目可直接提交 `bs.xpt` 并更新 `TS` 中 `SDTIGVER=3.4`、`SDTMVER=2.0`。 |
| **修订说明与勘误** | SDTMIG-PGx 含旧版 **Row 5** 及 **Maycox 文献引用** | Appendix E（p.456）明确注明：**已移除 Row 5 及过时且可能错误的 Maycox 论文引用**，以免造成混淆 | 升级旧 PGx Spec 时删除对 Maycox 文献及旧 Row 5 的引用。 |
| **配套样本域** | 主 IG 无 `BE`、`RELSPEC`、`GF`、`CP` | 同步纳入 `BE`、`RELSPEC`、`GF`、`CP` | 使用 `BSREFID` = `BEREFID` = `RELSPEC.REFID` = `GFREFID`/`CPREFID` 打通全链路。 |
| **ISO 8601 格式粒度** | 笼统 `ISO 8601` | 细化为 `ISO 8601 datetime or interval` 与 `ISO 8601 duration` | 同步更新 Variables Spec 与 Define-XML 格式列。 |
| **变量规范** | 主 IG 无规范表 | 35 个标准变量（6 Req / 9 Exp / 20 Perm）；含 `SPDEVID`、`BSANTREG`、`BSSPCCND` 等 | 按本文 3.2 节逐列建 Spec；若适配人类 SDTMIG 推荐按 Assumption 4 切换为 `BSLOC`。 |

> **v3.3 项目提醒**：v3.3 主 IG 没有 BS 正式域，切勿在 v3.3 提交包中假装它是主 IG 域；若确需提交，须依据 SDTMIG-PGx 或经监管沟通后的定制方案在 cSDRG 中明确声明。

---

## 10. 原文页码速查与进阶自测题

### 10.1 原文页码速查（`SDTMIG_v3.4.pdf`）

| 内容 | PDF 页码 |
|---|---|
| Section 6.3.5 样本类发现域总述 & 6.3.5.1 通用模板 | 194–196 |
| BS Description/Overview & Specification（35 变量） | 196–198 |
| BS Assumptions 1–5（含 GENSMP / SPEC / SPECTYPE 适配与禁用变量） | 198 |
| BS Example 1（RNA 纯度与完整性 QC，`A260A230`/`A260A280`/`I28S18S`/`RIN`） | 198–199 |
| Appendix E（v3.4 新增域清单 & 6.3.5.2 移除 Row 5 / Maycox 引用说明） | 453, 456 |

### 10.2 进阶自测题（8 题，点击展开答案）

> [!question]- 题 1：同一份血浆样本测了受试者血钾 `4.2 mmol/L`、血浆体积 `4.5 mL`、血浆轻度溶血，分别应该放哪个域？
> 血钾是受试者临床检验结果，放 **[[LB_实验室检查]]**；血浆体积和溶血程度是**样本载体本身**的属性与质量，放 **BS**。

> [!question]- 题 2：在 SDTMIG v3.4 中，BS 的 `BSREFID`、`BSCAT`、`BSORRESU`、`BSSTRESN`、`BSSTRESU`、`VISITNUM` 的 Core 是 Perm 还是 Exp？
> **全部是 `Exp`**！这是 BS 规范表与 LB/CP 非常容易混淆的地方（全表共 6 Req / 9 Exp / 20 Perm）。

> [!question]- 题 3：BS Example 1 中，为什么 `28S/18S` 的 `BSTESTCD` 写作 `I28S18S` 而不是 `28S18S`？
> 因为 SDTM 规则规定 **`--TESTCD` 不能以数字开头**，所以原文在前面加了字母 **`I`**（代表 Integrity）。

> [!question]- 题 4：样本 3 月 1 日采集，3 月 5 日才在中心实验室完成 RNA 完整性（RIN）检测。`BSDTC` 应该填 `2024-03-01` 还是 `2024-03-05`？
> **填 `2024-03-01`**（样本采集时间，Label 为 *Date/Time of Specimen Collection*），这样才能与 `BE.BEDTC`、`GF.GFDTC`、`LB.LBDTC` 对齐；若必须记录 QC 检测日期，请放 **`SUPPBS`**（如 `QNAM = BSQCDTC`）。

> [!question]- 题 5：Assumption 4 对在 SDTMIG 中适配 BS 的 `BSSPEC` 和 `BSANTREG` 给出了什么建议？
> 建议 **`BSSPEC` 使用 `SPECTYPE (C78734)`**，按需添加 **`BSLOC`、`BSLAT`、`BSDIR`、`BSPORTOT`**，并**移除 `BSANTREG`**；原应填入 `BSANTREG` 的内容改放 `SUPPBS` 用来修饰 `BSLOC` 而非 `BSSPEC`。

> [!question]- 题 6：SDTMIG v3.4 相对临时规范 SDTMIG-PGx 在 BS 章节做了哪两处明确删除？
> 根据 **Appendix E（PDF p.456）**，v3.4 删除了旧版 **Row 5** 以及对 **Maycox 论文的引用**（原文注明其已过时且可能存在错误，保留会造成混淆）。

> [!question]- 题 7：BS 官方 Example 1 的表格里出现了 `BSXFN` 和 `BSRUNID` 两列，它们是 BS 标准 35 变量表里的吗？
> **不是**。这两列是搬运 SDTMIG-PGx 示例时保留下来的非 BS 规范表列；编写正式 Spec 时，如需保留批次号（`BSRUNID`）建议放 `SUPPBS`，如按通用 Findings 借用 `BSXFN` 则需在 Define-XML 中明确说明。

> [!question]- 题 8：PBMC 复苏后同时报告了“样本活率 92%（用于质控放行）”和“CD4+ T 细胞占淋巴细胞 38%”，以及“PBMC 冻存→复苏”的操作记录。这三个信息分别怎么落域？
> 冻存/复苏动作 → **[[BE_生物样本事件]]**；用于质控放行的样本活率 → **BS**；CD4+ T 细胞免疫表型比例 → **[[CP_细胞表型发现]]**。三者通过统一的样本标识（`BEREFID = BSREFID = CPREFID`）关联；如果样本有父子衍生关系，再用 **[[RELSPEC_相关样本_v3.4]]** 串联。

---

## 相关笔记

- [[00_SDTM教程总索引]]
- [[03_域的分类与数据集结构]]
- [[04_变量角色与Core属性]]
- [[05_变量命名与派生规则]]
- [[06_日期时间与ISO8601]]
- [[07_受控术语与编码]]
- [[BE_生物样本事件]]
- [[RELSPEC_相关样本_v3.4]]
- [[GF_基因组学发现]]
- [[CP_细胞表型发现]]
- [[DM_人口学]]
- [[LB_实验室检查]]
- [[MB_微生物学样本]]
- [[MS_微生物药敏]]
- [[SUPP_补充限定]]
- [[RELREC_记录关系]]
- [[09_DefineXML与Pinnacle21]]
- [[10_版本差异_v3.3与v3.4]]
