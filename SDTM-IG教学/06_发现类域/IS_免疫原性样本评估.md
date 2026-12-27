---
title: IS 免疫原性样本评估（Immunogenicity Specimen Assessments）
updated: 2026-12-20
created: 2026-12-06
tags:
  - SDTM
  - SDTMIG34
  - 发现类
  - IS
  - 免疫原性
  - ADA
  - 疫苗
  - Spec参考
category: 发现类域
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
related:
  - "[[00_SDTM教程总索引]]"
  - "[[DM_人口学]]"
  - "[[LB_实验室检查]]"
  - "[[EX_暴露]]"
  - "[[PC_药代动力学浓度]]"
  - "[[PP_药代动力学参数]]"
  - "[[CP_细胞表型发现]]"
  - "[[GF_基因组学发现]]"
  - "[[MB_微生物学样本]]"
  - "[[MS_微生物药敏]]"
  - "[[AE_不良事件]]"
  - "[[BE_生物样本事件]]"
  - "[[BS_生物样本发现]]"
  - "[[RELSPEC_相关样本_v3.4]]"
  - "[[OI_非宿主生物标识]]"
  - "[[SUPP_补充限定]]"
  - "[[RELREC_记录关系]]"
  - "[[09_DefineXML与Pinnacle21]]"
  - "[[10_版本差异_v3.3与v3.4]]"
---

# IS 免疫原性样本评估（Immunogenicity Specimen Assessments）

> [!summary] 定位：写 IS Spec 的单点参考手册（无需再翻 IG 3.4）
> - **IS（Immunogenicity Specimen Assessments）** 是 **SDTMIG v3.4 大幅修订扩展** 的 Findings 域：从“仅评估治疗诱导免疫反应”扩展到“**任何抗原（药物、疫苗、病原体、过敏原、自身抗原）诱导的体液或细胞免疫反应**”；**Appendix E（p.456）** 明确列出 **v3.4 新增 6 个核心变量：`NHOID`、`ISTSTCND`、`ISCNDAGT`、`ISBDAGNT`、`ISTSTOPO`、`ISMSCBCE`**，并补入一批原未列出的 Permissible 变量（全集达 **54 个变量**），重写全部 Assumptions 1–10，**重写 Examples 1–2 并新增 Examples 3–11**！
> - 本文档完整收录 **SDTMIG v3.4 Section 6.3.5.5（PDF 第 228–241 页）** 全部元数据、**54 个标准变量逐字规范**、**CT 代码表摘要**、**ADA 三层检测模型（`SCREEN`→`CONFIRM`→`QUANTIFY`）与疫苗/ELISpot/OPK 专题**、**11 个官方 Examples 全导览与核心实录**、**Spec/SAS 实战**、**跨表勾稽**、**P21/cSDRG 模板**、**v3.4 vs v3.3 对照** 及 **8 道折叠自测题**。
> - Excel 可直接复制粘贴的 Spec 模板：[IS_Variables_IG34.csv](../11_Spec模板库/IS_Variables_IG34.csv)（54 标准变量）｜ [IS_CodeLists_IG34.csv](../11_Spec模板库/IS_CodeLists_IG34.csv)（74 条常用 CT 与规范值，UTF-8 with BOM）。

分类：发现类域 ｜ 总索引：[[00_SDTM教程总索引]] ｜ 相关：[[DM_人口学]]、[[LB_实验室检查]]、[[EX_暴露]]、[[PC_药代动力学浓度]]、[[CP_细胞表型发现]]、[[GF_基因组学发现]]、[[MB_微生物学样本]]、[[BE_生物样本事件]]、[[BS_生物样本发现]]、[[RELSPEC_相关样本_v3.4]]、[[OI_非宿主生物标识]]、[[SUPP_补充限定]]、[[RELREC_记录关系]]

---

## 1. IS 定位与边界（放什么 / 不放什么）

**核心定义（Section 6.3.5.5 & Assumptions 1–6，PDF p.228, 231–232）**：IS 用于记录受试者体内**由抗原诱导的体液免疫（抗体）或细胞免疫反应**。抗原不仅限于治疗药物或疫苗（既有期望的保护性反应，也有不良的抗药抗体），还涵盖**过敏原、微生物感染、自身抗原（autoantibodies）及 HLA 抗体**等。

| ✅ 放 IS | ❌ 不放 IS（应放哪里） |
|---|---|
| 生物药的抗药抗体（ADA）：结合型（`ADA_BAB`）、中和型（`ADA_NAB`）、交叉反应型（`ADA_X`/`ADA_NX`）、抗前药/代谢物/多表位抗体 | **疫苗或研究药物的给药事实** → [[EX_暴露]] |
| 疫苗诱导的体液免疫抗体滴度（`MBIGGAB`）、微量中和（`MBNAB`）、调理吞噬杀菌（`MBFAB`/OPK） | **常规临床化验**以及**细胞因子、趋化因子、补体蛋白的浓度测定**（Assumption 6 明确规定！）→ [[LB_实验室检查]] |
| **非流式细胞术**测得的细胞免疫反应：如 B 细胞 ELISpot（`ABSCCL` 抗体分泌细胞）、T 细胞 ELISpot（`CYKSCCL` 细胞因子分泌细胞） | **流式细胞术**免疫表型/细胞内因子/受体占用（Assumption 4 明确规定！）→ [[CP_细胞表型发现]] |
| 自身免疫病自身抗体（`ATAB`：ANA 滴度与荧光核型、`SS-A60`/`SS-A52`/`SS-B`） | **微生物抗原/抗体（Ag/Ab）联合检测**（如第四代 HIV Ag/Ab 联合筛选，Assumption 5 明确例外！）→ [[MB_微生物学样本]] |
| 过敏原特异性 IgE 抗体与 RAST 分级（`ARIGEAB`，含混合过敏原 `ANIMAL MIX ANTIGENS, MULTIPLE`） | 药代动力学药物浓度 → [[PC_药代动力学浓度]]；PK 参数 → [[PP_药代动力学参数]] |
| 针对病原体感染产生的抗体（Assumption 2）及其他诱导性体液免疫（如抗 HLA 抗体，Assumption 3） | 样本生命周期事件 → [[BE_生物样本事件]]；样本质量表征 → [[BS_生物样本发现]]；衍生家谱 → [[RELSPEC_相关样本_v3.4]] |
| | 核酸序列与基因变异 → [[GF_基因组学发现]] |

> [!important] v3.4 最容易踩坑的两个 Assumption 5–6 边界！
> 1. **细胞因子蛋白 vs 分泌细胞因子的免疫细胞**：直接测血清/上清里 **IFN-γ 浓度**（pg/mL）→ 放 **[[LB_实验室检查]]**（Assumption 6）；用 **ELISpot** 数“分泌 IFN-γ 的细胞个数”（`SFC/10^6 PBMC`）→ 放 **IS**（`ISTESTCD=CYKSCCL` + `ISMSCBCE="INTERFERON GAMMA"`，Example 7）！
> 2. **Ag/Ab 联合筛查**：第四代 HIV **Ag/Ab 联合检测**常作为病原体识别/诊断而非免疫反应评估，Assumption 5 明确规定放 **[[MB_微生物学样本]]**！

---

## 2. 数据集级元数据与物理结构（Datasets Spec 直接抄）

| 元数据属性 | 标准取值 | 备注 |
|---|---|---|
| Dataset Name | `IS` | 域缩写大写 |
| Filename | `is.xpt` | 数据量大时可按 `ISCAT` 拆分（`DOMAIN` 仍为 `IS`） |
| Dataset Label | `Immunogenicity Specimen Assessments` | ≤40 字符 |
| Class | `FINDINGS` | 发现类（Section 6.3.5 样本类发现域） |
| Structure | `One record per test per visit per subject` | 每个受试者、每个访视、每项检测一行 |
| Purpose | `Tabulation` | 制表数据集 |
| Repeating | `Yes` | ADA 分层测试与疫苗多抗原常为同访视多行 |
| IsReferenceData | `No` | 受试者级数据 |
| Primary Keys | `STUDYID`, `USUBJID`, `ISTESTCD`, `ISBDAGNT`, **`ISMSCBCE`**（原文 Section 3.2.1 笔误写作 `ISSCMBCL`）, `ISTSTOPO`, `VISITNUM` | 对齐 IG 3.4 Section 3.2.1；**务必勘误 `ISSCMBCL` → `ISMSCBCE`** |
| 是否有 `--SEQ` | **有**，`ISSEQ`（Req） | 同一 `USUBJID` 内唯一，不强制从 1 连续递增（可为任意有效数值） |
| 配套数据集 | `SUPPIS`（`suppis.xpt`）、`OI`（非宿主生物）、`RELREC` | 如混合过敏原组分可拆入 `SUPPIS`（Ex 11 历史表头写作 `ISMIXCOP`，实施须用唯一 `QNAM` 如 `ISMIX1..4`） |
| 标准变量总数 | **54 个** | **Req 6 / Exp 13 / Perm 35**；**Char 43 / Num 11**（`ISSEQ`、`ISSTRESN`、`ISSTNRLO`、`ISSTNRHI`、`ISLLOQ`、`VISITNUM`、`VISITDY`、`TAETORD`、`ISDY`、`ISENDY`、`ISTPTNUM` 为 Num） |

> [!warning] 官方 Key 笔误与实际唯一键提醒
> 1. `SDTMIG_v3.4.pdf` Section 3.2.1（及 `ALL_Datasets_IG34.csv`）的 IS Primary Keys 印作 `ISSCMBCL`，但 IS 规范表里的真实变量名是 **`ISMSCBCE`**（Molecule Secreted by Cells）。写 Define-XML 时必须填 `ISMSCBCE`！
> 2. 同一访视内若出现不同刺激条件（`ISTSTCND`/`ISCNDAGT`）、不同细节（`ISTSTDTL`，如 Ex 10 `STAINING PATTERN` / Ex 11 `RAST SCORE`）、不同时间点（`ISTPTNUM`）或不同组（`ISGRPID`，如 Ex 10 的 `1a`/`1b`），需在 Define-XML / cSDRG 说明扩展业务唯一键。

---

## 3. 54 个标准变量全量规范表（Variables Spec 直接抄）

### 3.1 功能分组速记导航（6 组共 54 个，★ = v3.4 Appendix E 明确新增 6 变量）

| 分组 | 回答的问题 | 包含变量 | 数量 |
|---|---|---|---|
| ① 标识类 | 哪个研究、受试者、非宿主生物、组号、样本 ID？ | `STUDYID`、`DOMAIN`、`USUBJID`、★`NHOID`、`ISSEQ`、`ISGRPID`、`ISREFID`、`ISSPID` | 8 |
| ② 主题、条件、抗原、目标与分泌分子 | 测什么、什么条件/刺激剂、结合什么靶分子、哪一层目标、分泌什么分子？ | `ISTESTCD`、`ISTEST`、★`ISTSTCND`、★`ISCNDAGT`、★`ISBDAGNT`、★`ISTSTOPO`、★`ISMSCBCE`、`ISTSTDTL` | 8 |
| ③ 分组类 | 疫苗相关还是非相关？体液还是细胞免疫？ | `ISCAT`、`ISSCAT` | 2 |
| ④ 结果与参考范围 | 原值/单位/范围、标准值/单位/范围、范围指示？ | `ISORRES`、`ISORRESU`、`ISORNRLO`、`ISORNRHI`、`ISSTRESC`、`ISSTRESN`、`ISSTRESU`、`ISSTNRLO`、`ISSTNRHI`、`ISSTNRC`、`ISNRIND` | 11 |
| ⑤ 状态、样本、方法、标志与定量下限 | 未做原因、实验室、样本类型/状态/可用性、方法、标志位、LLOQ？ | `ISSTAT`、`ISREASND`、`ISNAM`、`ISSPEC`、`ISSPCCND`、`ISSPCUFL`、`ISMETHOD`、`ISLOBXFL`、`ISBLFL`、`ISDRVFL`、`ISLLOQ` | 11 |
| ⑥ 时间类 | 访视、顺序、阶段、采集起止时间、研究日、计划时间点？ | `VISITNUM`、`VISIT`、`VISITDY`、`TAETORD`、`EPOCH`、`ISDTC`、`ISENDTC`、`ISDY`、`ISENDY`、`ISTPT`、`ISTPTNUM`、`ISELTM`、`ISTPTREF`、`ISRFTDTC` | 14 |

### 3.2 官方物理顺序 54 变量逐字规范表

> 写 Excel Spec 想整列复制粘贴？直接打开：[IS_Variables_IG34.csv](../11_Spec模板库/IS_Variables_IG34.csv)（UTF-8 with BOM，Windows Excel 双击不乱码）。

| 序号 | 变量名 | Variable Label（官方逐字） | Type | CT / Codelist / Format | Role | Core | 关键规则与说明 |
|---:|---|---|---|---|---|---|---|
| 1 | `STUDYID` | Study Identifier | Char | | Identifier | Req | 研究唯一标识，全库一致 |
| 2 | `DOMAIN` | Domain Abbreviation | Char | `IS` | Identifier | Req | 固定填 `IS` |
| 3 | `USUBJID` | Unique Subject Identifier | Char | | Identifier | Req | 全局唯一受试者标识，须存在于 `DM` |
| 4 | ★`NHOID` | Non-host Organism ID | Char | | Identifier | Perm | **v3.4 新增**。仅非宿主生物为检测对象时填（Ex 8–9 微量中和/OPK），填直观菌/毒株名，配合 `OI` |
| 5 | `ISSEQ` | Sequence Number | Num | | Identifier | Req | `USUBJID` 内唯一序号，可为任意有效数值（含小数） |
| 6 | `ISGRPID` | Group ID | Char | | Identifier | Perm | 串联相关记录（如 Ex 1 三层 ADA、Ex 10 的 `1a`/`1b` 核型关联） |
| 7 | `ISREFID` | Reference ID | Char | | Identifier | Perm | 内部/外部样本标识（如 `"458975-01"`） |
| 8 | `ISSPID` | Sponsor-Defined Identifier | Char | | Identifier | Perm | 申办方自定义标识 |
| 9 | `ISTESTCD` | Immunogenicity Test/Exam Short Name | Char | `(ISTESTCD)` | Topic | Req | ≤8 字符，受 **C120525** 控制 |
| 10 | `ISTEST` | Immunogenicity Test or Examination Name | Char | `(ISTEST)` | Synonym Qualifier | Req | ≤40 字符，受 **C120526** 控制 |
| 11 | ★`ISTSTCND` | Test Condition | Char | `(TESTCOND)` | Variable Qualifier | Perm | **v3.4 新增**。计划检测条件（**C181175**），如 `WITH STIMULATING AGENT` |
| 12 | ★`ISCNDAGT` | Test Condition Agent | Char | | Record Qualifier | Perm | **v3.4 新增**。施加条件的试剂描述（如 `RSV-EPITOPE B`、`ESAT-6`） |
| 13 | ★`ISBDAGNT` | Binding Agent | Char | `(MICROORG)(ISBDAGT)` | Variable Qualifier | Perm | **v3.4 新增**。与 `ISTEST` 实体结合的靶分子/抗原（Assumption 7，**C85491 / C181169**） |
| 14 | ★`ISTSTOPO` | Test Operational Objective | Char | `(TSTOPOBJ)` | Variable Qualifier | Perm | **v3.4 新增**。IG 3.4 原列三值：`SCREEN`、`CONFIRM`、`QUANTIFY`（`C181170` 2024-09-27 与 2026-09-25 参考快照另含 `OVERALL SUBJECT STATUS`，22 字符；若启用须长度 ≥22 且按锁定 CT 确认，勿推断所有检测均可使用第 4 项） |
| 15 | ★`ISMSCBCE` | Molecule Secreted by Cells | Char | | Variable Qualifier | Perm | **v3.4 新增**。`ISTEST` 为分泌细胞时填被分泌分子（Ex 6–7） |
| 16 | `ISTSTDTL` | Test Detail | Char | | Variable Qualifier | Perm | 进一步说明检测细节（如 `NEUTRALIZING TITER 50%`、`OPSONIZATION INDEX`、`STAINING PATTERN`、`RAST SCORE`） |
| 17 | `ISCAT` | Category for Immunogenicity Test | Char | `*` | Grouping Qualifier | Perm | 疫苗推荐：`STUDY VACCINE-RELATED IMMUNOGENICITY` vs `NON-STUDY-RELATED IMMUNOGENICITY`（Assumption 9） |
| 18 | `ISSCAT` | Subcategory for Immunogenicity Test | Char | `*` | Grouping Qualifier | Perm | 推荐：`HUMORAL IMMUNITY` vs `CELLULAR IMMUNITY`（Assumption 9） |
| 19 | `ISORRES` | Results or Findings in Original Units | Char | | Result Qualifier | **Exp** | 原始检测结果（字符型） |
| 20 | `ISORRESU` | Original Units | Char | `(UNIT)` | Variable Qualifier | **Exp** | 原单位（C71620），如 `titer`、`U/mL`、`SFC/10^6 PBMC` |
| 21 | `ISORNRLO` | Reference Range Lower Limit in Orig Unit | Char | | Variable Qualifier | **Exp** | 连续结果原单位参考范围下限 |
| 22 | `ISORNRHI` | Reference Range Upper Limit in Orig Unit | Char | | Variable Qualifier | **Exp** | 连续结果原单位参考范围上限 |
| 23 | `ISSTRESC` | Character Result/Finding in Std Format | Char | | Result Qualifier | **Exp** | 标准化字符结果（如 `"1:25"` → `"25"`） |
| 24 | `ISSTRESN` | Numeric Results/Findings in Std. Units | Num | | Result Qualifier | **Exp** | 标准数值结果（定性结果留空） |
| 25 | `ISSTRESU` | Standard Units | Char | `(UNIT)` | Variable Qualifier | **Exp** | 标准单位（C71620） |
| 26 | `ISSTNRLO` | Reference Range Lower Limit-Std Units | Num | | Variable Qualifier | **Exp** | 连续结果标准单位参考范围下限 |
| 27 | `ISSTNRHI` | Reference Range Upper Limit-Std Units | Num | | Variable Qualifier | **Exp** | 连续结果标准单位参考范围上限 |
| 28 | `ISSTNRC` | Reference Range for Char Rslt-Std Units | Char | | Variable Qualifier | Perm | 字符/等级参考范围（如 `"-1 to +1"`、`"NEGATIVE TO TRACE"`） |
| 29 | `ISNRIND` | Reference Range Indicator | Char | `(NRIND)` | Variable Qualifier | **Exp** | C78736；Define-XML 须声明参照原值还是标准范围，**不表临床意义** |
| 30 | `ISSTAT` | Completion Status | Char | `(ND)` | Record Qualifier | Perm | `NOT DONE` 或空；`ISORRES` 有值时必须为空 |
| 31 | `ISREASND` | Reason Not Done | Char | | Record Qualifier | Perm | 与 `ISSTAT="NOT DONE"` 配对 |
| 32 | `ISNAM` | Vendor Name | Char | | Record Qualifier | Perm | 实验室/供应商名称 |
| 33 | `ISSPEC` | Specimen Type | Char | `(SPECTYPE)` | Record Qualifier | Perm | C78734，如 `SERUM`、`PERIPHERAL BLOOD MONONUCLEAR CELL` |
| 34 | `ISSPCCND` | Specimen Condition | Char | `(SPECCOND)` | Record Qualifier | Perm | C78733，如 `HEMOLYZED`、`ICTERIC`、`LIPEMIC` |
| 35 | `ISSPCUFL` | Specimen Usability for the Test | Char | `(NY)` | Record Qualifier | Perm | **不可用填 `"N"`，可用留空（严禁填 `"Y"`！）** |
| 36 | `ISMETHOD` | Method of Test or Examination | Char | `(METHOD)` | Record Qualifier | Perm | C85492，如 `ELECTROCHEMILUMINESCENCE IMMUNOASSAY`、`ELISPOT`、`ELISA` |
| 37 | `ISLOBXFL` | Last Observation Before Exposure Flag | Char | `(NY)` | Record Qualifier | Perm | `RFXSTDTC` 前最后非缺失观测标 `Y`，其余空 |
| 38 | `ISBLFL` | Baseline Flag | Char | `(NY)` | Record Qualifier | Perm | `Y` 或空（向后兼容；正式基线在 ADaM） |
| 39 | `ISDRVFL` | Derived Flag | Char | `(NY)` | Record Qualifier | Perm | `Y` 或空；若为 `Y`，`ISORRES` 可空，值存 `ISSTRESC`/`ISSTRESN` |
| 40 | `ISLLOQ` | Lower Limit of Quantitation | Num | | Variable Qualifier | **Exp** | 定量下限，单位同 `ISSTRESU` |
| 41 | `VISITNUM` | Visit Number | Num | | Timing | **Exp** | 访视编号 |
| 42 | `VISIT` | Visit Name | Char | | Timing | Perm | 访视名称 |
| 43 | `VISITDY` | Planned Study Day of Visit | Num | | Timing | Perm | 计划研究日 |
| 44 | `TAETORD` | Planned Order of Element within Arm | Num | | Timing | Perm | 臂内元素计划顺序（对齐 `TA`） |
| 45 | `EPOCH` | Epoch | Char | `(EPOCH)` | Timing | Perm | 研究阶段（对齐 `SE`） |
| 46 | `ISDTC` | Date/Time of Collection | Char | `ISO 8601 datetime or interval` | Timing | **Exp** | 样本采集日期时间 |
| 47 | `ISENDTC` | End Date/Time of Specimen Collection | Char | `ISO 8601 datetime or interval` | Timing | Perm | 采集/观测结束日期时间 |
| 48 | `ISDY` | Study Day of Visit/Collection/Exam | Num | | Timing | Perm | 相对 `DM.RFSTDTC` 研究日（无第 0 天） |
| 49 | `ISENDY` | Study Day of End of Specimen Collection | Num | | Timing | Perm | 结束研究日（无第 0 天） |
| 50 | `ISTPT` | Planned Time Point Name | Char | | Timing | Perm | 计划时间点名称 |
| 51 | `ISTPTNUM` | Planned Time Point Number | Num | | Timing | Perm | 计划时间点数值（用于排序） |
| 52 | `ISELTM` | Planned Elapsed Time from Time Point Ref | Char | `ISO 8601 duration` | Timing | Perm | 相对 `ISTPTREF` 的计划经过时间（如 `-PT15M`、`PT8H`） |
| 53 | `ISTPTREF` | Time Point Reference | Char | | Timing | Perm | 固定参考点名称 |
| 54 | `ISRFTDTC` | Date/Time of Reference Time Point | Char | `ISO 8601 datetime or interval` | Timing | Perm | 参考点实际日期时间 |

### 3.3 易混变量剖析（尤其注意 v3.4 新增 6 变量！）

- **`ISBDAGNT` vs `ISCNDAGT` vs `ISTSTCND`**：
  - `ISBDAGNT` = **结合靶分子/抗原**（组合 `ISTEST` + `ISBDAGNT` 直接构成被测分析物，如“针对**药物 AZ-007** 的结合型抗药抗体”）；**不是**方法限定符！
  - `ISTSTCND` = **检测系统施加的计划条件**（如 `WITH STIMULATING AGENT` / `WITHOUT STIMULATING AGENT`）；
  - `ISCNDAGT` = **用来施加该条件的刺激试剂**（如 `RSV-EPITOPE B`、`ESAT-6`、`CFP-10`、`Mitogen`）。
- **`ISMSCBCE`（后协调神器）**：ELISpot 检测细胞数量时，`ISTEST` 写泛化细胞类别（如 `Antibody-secreting Cells`、`Cytokine-secreting Cells`），具体分泌的分子（如 `IGG ANTIBODY`、`INFLUENZA H1-SPECIFIC IGG ANTIBODY`、`INTERFERON GAMMA`）放 `ISMSCBCE`，彻底告别为每种分泌物预协调冗长的 `ISTEST`。
- **`ISSPCUFL` 与 `*FL` 截然相反！**：`ISLOBXFL`/`ISBLFL`/`ISDRVFL` 是 `Y`/空；而 **`ISSPCUFL` 是 `N`/空**（不可用填 `"N"`，可用必须留空，**严禁填 `"Y"`**！）。
- **`ISBDAGNT` 填 ADA 药物名与混合过敏原规则（Assumption 7a–b）**：
  - ADA 检测：CDISC 不控制药物商品名/代码，直接填入药物自由文本名称，并在 **Define-XML** 中作为 `ISBDAGT (C181169)` 的**扩展值**声明；
  - 混合过敏原：必须采用 **`"XXX, Multiple"`** 格式（如 `"ANIMAL MIX ANTIGENS, MULTIPLE"`、`"Dairy Mix Antigens, Multiple"`），需要细分具体成分时放入 **`SUPPIS`**（见 Example 11）。

---

## 4. 受控术语（CT）与代码表摘要

> 共 74 条数据，导入 Define-XML 或 Excel 前请按锁定版本核对 Spec 的代码表：[IS_CodeLists_IG34.csv](../11_Spec模板库/IS_CodeLists_IG34.csv)（UTF-8 with BOM）。

| 变量 | Codelist 简称 | NCI C-Code | 可扩性 | 典型提交值 / IG 3.4 示例 |
|---|---|---|---|---|
| `ISTESTCD` | `ISTESTCD` | `C120525` | Yes | `ADA_BAB`、`ADA_NAB`、`ADA_X`、`ADA_NX`、`MBIGGAB`、`ABSCCL`、`CYKSCCL`、`MBNAB`、`MBFAB`、`ATAB`、`ARIGEAB` |
| `ISTEST` | `ISTEST` | `C120526` | Yes | `Binding Antidrug Antibody`、`Neutralizing Binding Antidrug Antibody`、`Cross-Reactive Binding Antidrug Antibody`、`Neutraliz Cross-React Bind Antidrug AB`、`Microbial-induced IgG Antibody`、`Antibody-secreting Cells`、`Cytokine-secreting Cells`、`Neutralizing Microbial-induced Antibody`、`Functional Microbial-induced Antibody`、`Autoantibody`、`Allergen-induced IgE Antibody` |
| `ISTSTOPO` | `TSTOPOBJ` | `C181170` | **No（封闭）** | IG 3.4 原列 3 值：**`SCREEN`、`CONFIRM`、`QUANTIFY`**（Assumption 8）；2024-09-27 与 2026-09-25 参考 CT 快照另含 `OVERALL SUBJECT STATUS`（22 字符，长度若允许须 ≥22，且不得推断所有测试均可用） |
| `ISTSTCND` | `TESTCOND` | `C181175` | Yes | `WITH STIMULATING AGENT`、`WITHOUT STIMULATING AGENT` |
| `ISBDAGNT` | `ISBDAGT` / `MICROORG` | `C181169` / `C85491` | Yes | 自身抗原（`NUCLEAR AUTOANTIGENS`、`SJOGRENS SS-A60 ANTIGEN` 等）、过敏原（`DOG DANDER ANTIGEN`、`ANIMAL MIX ANTIGENS, MULTIPLE`）、微生物（`RESPIRATORY SYNCYTIAL VIRUS`）、ADA 药物名（扩展值） |
| `ISSPEC` | `SPECTYPE` | `C78734` | Yes | `SERUM`、`PLASMA`、`WHOLE BLOOD`、`PERIPHERAL BLOOD MONONUCLEAR CELL`、`CSF` |
| `ISSPCCND` | `SPECCOND` | `C78733` | Yes | `HEMOLYZED`、`ICTERIC`、`LIPEMIC`、`CLOTTED`、`INSUFFICIENT` |
| `ISMETHOD` | `METHOD` | `C85492` | Yes | `ELECTROCHEMILUMINESCENCE IMMUNOASSAY`、`ELISA`、`ELISPOT`、`HEMAGGLUTINATION INHIBITION ASSAY`、`REPORTER GENE IMMUNOASSAY`、`MICRONEUTRALIZATION ASSAY`、`OPSONOPHAGOCYTIC KILLING ASSAY`、`FLUORESCENT IMMUNOASSAY`、`MULTIPLEXED BEAD BASED IMMUNOASSAY`、`RIA` |
| `ISORRESU` / `ISSTRESU` | `UNIT` | `C71620` | Yes | `titer`（注意小写）、`U/mL`、`ug/mL`、`ng/mL`、`SFC/10^6 PBMC`、`unit/mL`、`Index Value`、`gpELISA` |
| `ISNRIND` | `NRIND` | `C78736` | Yes | `NORMAL`、`HIGH`、`LOW`、`ABNORMAL` |
| `ISSTAT` | `ND` | `C66789` | **No** | `NOT DONE`（或空） |
| `ISSPCUFL` / `*FL` | `NY` | `C66742` | **No** | `ISSPCUFL` 仅 **`N`/空**；`*FL` 仅 **`Y`/空** |
| `ISSTRESC` | （无独立 CT） | N/A | — | IG 示例常用：`POSITIVE`、`NEGATIVE`、`EQUIVOCAL`、`INDETERMINATE`、`SPECKLED PATTERN`、`NUCLEOLAR PATTERN` |

---

## 5. 核心建模专题与官方 Assumptions 精讲

### 5.1 ADA 分层检测三层模型（Tiered ADA Testing，Example 1）

```
样本入组检测（同一 ISREFID + 同一 ISGRPID）
   │
   ├─► Tier 1 筛查（ISTSTOPO = "SCREEN"）  → POSITIVE / NEGATIVE
   │         └─ 若阳性 ─┐
   ├─► Tier 2 确认（ISTSTOPO = "CONFIRM"） → POSITIVE / NEGATIVE
   │         └─ 若阳性 ─┐
   └─► Tier 3 定量/表征（ISTSTOPO = "QUANTIFY"） → 滴度 titer（如 50）；及/或 NAb 中和抗体检测
```

- **三个核心键协同**：**`ISTEST`**（抗体类型，如 `ADA_BAB`/`ADA_NAB`）+ **`ISBDAGNT`**（结合靶药名/内源蛋白/表位）+ **`ISTSTOPO`**（封闭三值 `SCREEN`/`CONFIRM`/`QUANTIFY`）不仅表达检测流程层级，还是区分同一份血清多行记录的官方 Key！
- **滴度标准化写法**：原值写 `"1:25"`、`"1:340"` 或 `"50"`（带单位 `titer`），标准化 **`ISSTRESC`/`ISSTRESN` 统一取稀释倒数数值**（如 `"25"`/`25`、`"340"`/`340`，见 Examples 5、8、10）。

### 5.2 疫苗免疫原性 `ISCAT` / `ISSCAT` 黄金准则（Assumption 9 & Example 5）

| 维度 | 官方推荐取值 | 使用规则 |
|---|---|---|
| **研究疫苗相关** | `ISCAT = "STUDY VACCINE-RELATED IMMUNOGENICITY"` | 针对研究疫苗靶抗原的检测——**基线（接种前）也必须填这个值！** 便于纵向分组对比 |
| **非研究相关** | `ISCAT = "NON-STUDY-RELATED IMMUNOGENICITY"` | 试验期间采集、但并非研究疫苗靶抗原（如自然感染或既往接种所致）的抗体检测 |
| **体液免疫** | `ISSCAT = "HUMORAL IMMUNITY"` | 抗体滴度、中和抗体、OPK、B 细胞 ELISpot 抗体分泌细胞 |
| **细胞免疫** | `ISSCAT = "CELLULAR IMMUNITY"` | T 细胞 ELISpot 细胞因子分泌细胞（非流式技术） |

### 5.3 IG 3.4 原文勘误提醒（照抄示例会触发 P21 报错！）

| 原文位置 | 原文笔误 | 实际提交修正 |
|---|---|---|
| Section 3.2.1 Primary Keys (`ALL_Datasets_IG34.csv`) | `ISSCMBCL` | 规范表正确变量名为 **`ISMSCBCE`** |
| Example 5 Row 6–7 (p.236) | `STUDYID` 误印为 `RSC1230` | 应为 **`RSV1230`** |
| Example 5 Row 3–7 (p.236) & Example 10 Row 6–11 (p.240) | `ISSEQ` 在同一 `USUBJID` 内重置回 `1` | 实际提交 `ISSEQ` 必须在同一受试者内唯一（**不强制从 1 连续递增**；不同 `USUBJID` 可各自重复编号） |
| Example 11 Row 2–9 (p.241) | 成对行的 `ISSEQ` 重复（`2,2,3,3,4,4,5,5`） | 实际提交必须每行唯一编号（如 `1..9`，不必强制连续） |
| Example 11 `suppis.xpt` (p.241) | 原表头误印 `DOMAIN`，提交用 `RDOMAIN`。历史注：`IDVAR="ISBDAGNT"`, `IDVARVAL="1"` 且 4 组分共用 `QNAM="ISMIXCOP"` | 保留原表头作为历史注；**本例**实施例可用 `IDVAR="ISSEQ"`, `IDVARVAL="1"`（勿推广为所有 `SUPPIS` 固定用 `ISSEQ`）。且同一父行下 4 组分不可共用同一 `QNAM`，须示范 `ISMIX1`–`ISMIX4` 及唯一 `QLABEL`（使 6 列业务键唯一） |
| Example 5 正文 (p.236) | 多处文字误将 protein Z 写成 protein B | 正确含义是基线检出非疫苗组分蛋白 Z 抗体（故填 `NON-STUDY-RELATED IMMUNOGENICITY`） |

---

## 6. 官方 Examples 1–11 全导览与核心实录（PDF p.233–241）

| 案例 | PDF 页码 | 场景 | 关键变量示范 |
|---|---|---|---|
| **Ex 1** | 233 | ADA 三层分层检测（`DRUG AZ-007`） | `ADA_BAB` + `ISBDAGNT` + `ISTSTOPO`（`SCREEN`/`CONFIRM`/`QUANTIFY`）+ `ISGRPID=1` |
| **Ex 2** | 233–234 | 4 类 ADA 亚型（凝血因子 VIII 类似物 vs 内源因子 VIII） | `ADA_BAB`/`ADA_NAB`/`ADA_X`/`ADA_NX` + `ISBDAGNT` + `ISGRPID=1..4` |
| **Ex 3** | 234–235 | 前药与活性代谢物 ADA（`PRODRUG A` vs 代谢物） | `ISBDAGNT` 区分组分 + `ISGRPID=1..2` |
| **Ex 4** | 235 | 多表位 ADA（聚乙二醇干扰素 β-1a 全分子/活性部分/PEG 表位） | `ISBDAGNT` 区分表位；示范跳过 `CONFIRM` 直接 `QUANTIFY` |
| **Ex 5** | 235–236 | 疫苗研究：研究相关 vs 非研究相关抗体（RSV 蛋白 B vs 蛋白 Z） | `ISCAT` 黄金规则 + `"1:25"`→`25` 滴度标准化 |
| **Ex 6** | 237 | B 细胞 ELISpot 抗体分泌细胞（ASC） | `ABSCCL` + **`ISMSCBCE`** + `SFC/10^6 PBMC` + `PBMC` |
| **Ex 7** | 237–238 | T 细胞 ELISpot IFN-γ 分泌细胞（体外抗原刺激 vs 空白） | `CYKSCCL` + **`ISMSCBCE`** + **`ISTSTCND`** + **`ISCNDAGT`** |
| **Ex 8** | 238–239 | 微量中和试验（RSV NT50） | `MBNAB` + **`NHOID`** + `ISBDAGNT` + `ISTSTDTL="NEUTRALIZING TITER 50%"` |
| **Ex 9** | 239 | 调理吞噬杀菌试验 OPK（金黄色葡萄球菌，无量纲指数） | `MBFAB` + **`NHOID`** + `ISBDAGNT` + `ISTSTDTL="OPSONIZATION INDEX"` |
| **Ex 10** | 240 | 自身免疫病干燥综合征（ANA 核型与 SS-A60/SS-A52/SS-B） | `ATAB` + `ISGRPID="1a"/"1b"` 绑定滴度与核型 |
| **Ex 11** | 240–241 | 混合动物过敏原与单过敏原 IgE + RAST 分级 | `ARIGEAB` + `"ANIMAL MIX ANTIGENS, MULTIPLE"` + `SUPPIS`（原例表头 `ISMIXCOP` 历史注；实施示范 `ISMIX1..4` / `ISALGREG`） |

### 6.1 精选实录 A：Ex 1 — ADA 三层检测（`STUDYID=ABC`、`USUBJID=ABC-002`）

| ISSEQ | ISREFID | ISGRPID | ISTESTCD | ISTEST | ISBDAGNT | ISTSTOPO | ISCAT | ISORRES | ISORRESU | ISSTRESC | ISSTRESN | ISSTRESU | ISSPEC | ISMETHOD | ISDTC |
|---:|---|---|---|---|---|---|---|---|---|---|---:|---|---|---|---|
| 1 | V555 | 1 | ADA_BAB | Binding Antidrug Antibody | DRUG AZ-007 | SCREEN | ANTIDRUG ANTIBODIES | POSITIVE | | POSITIVE | | | SERUM | ELECTROCHEMILUMINESCENCE IMMUNOASSAY | 2017-07-27 |
| 2 | V555 | 1 | ADA_BAB | Binding Antidrug Antibody | DRUG AZ-007 | CONFIRM | ANTIDRUG ANTIBODIES | POSITIVE | | POSITIVE | | | SERUM | ELECTROCHEMILUMINESCENCE IMMUNOASSAY | 2017-07-27 |
| 3 | V555 | 1 | ADA_BAB | Binding Antidrug Antibody | DRUG AZ-007 | QUANTIFY | ANTIDRUG ANTIBODIES | 50 | titer | 50 | 50 | titer | SERUM | ELECTROCHEMILUMINESCENCE IMMUNOASSAY | 2017-07-27 |

### 6.2 精选实录 B：Ex 2 — 4 类 ADA 亚型（`USUBJID=ABC-001`、`ISREFID=A42839`）

| ISSEQ | ISGRPID | ISTESTCD | ISBDAGNT | ISTSTOPO | ISORRES | ISSTRESN | ISSTRESU | ISMETHOD |
|---:|---|---|---|---|---|---:|---|---|
| 1 | 1 | ADA_BAB | COAGULATION FACTOR VIII ANALOGUE DRUG | CONFIRM | POSITIVE | | | ELECTROCHEMILUMINESCENCE IMMUNOASSAY |
| 2 | 1 | ADA_BAB | COAGULATION FACTOR VIII ANALOGUE DRUG | QUANTIFY | 30 | 30 | titer | ELECTROCHEMILUMINESCENCE IMMUNOASSAY |
| 3 | 2 | ADA_NAB | COAGULATION FACTOR VIII ANALOGUE DRUG | CONFIRM | POSITIVE | | | HEMAGGLUTINATION INHIBITION ASSAY |
| 4 | 2 | ADA_NAB | COAGULATION FACTOR VIII ANALOGUE DRUG | QUANTIFY | 60 | 60 | titer | HEMAGGLUTINATION INHIBITION ASSAY |
| 5 | 3 | ADA_X | ENDOGENOUS COAGULATION FACTOR VIII | CONFIRM | POSITIVE | | | ELECTROCHEMILUMINESCENCE IMMUNOASSAY |
| 6 | 3 | ADA_X | ENDOGENOUS COAGULATION FACTOR VIII | QUANTIFY | 90 | 90 | titer | ELECTROCHEMILUMINESCENCE IMMUNOASSAY |
| 7 | 4 | ADA_NX | ENDOGENOUS COAGULATION FACTOR VIII | CONFIRM | POSITIVE | | | HEMAGGLUTINATION INHIBITION ASSAY |
| 8 | 4 | ADA_NX | ENDOGENOUS COAGULATION FACTOR VIII | QUANTIFY | 150 | 150 | titer | HEMAGGLUTINATION INHIBITION ASSAY |

### 6.3 精选实录 C：Ex 7 — T 细胞 ELISpot（`ISMSCBCE` + `ISTSTCND` + `ISCNDAGT`）

| ISSEQ | ISTESTCD | ISMSCBCE | ISTSTCND | ISCNDAGT | ISSCAT | ISORRES | ISORRESU | ISSTRESN | VISIT | ISDTC |
|---:|---|---|---|---|---|---|---|---:|---|---|
| 1 | CYKSCCL | INTERFERON GAMMA | WITHOUT STIMULATING AGENT | | CELLULAR IMMUNITY | 5.1 | SFC/10^6 PBMC | 5.1 | BASELINE | 2017-05-27 |
| 2 | CYKSCCL | INTERFERON GAMMA | WITH STIMULATING AGENT | RSV-EPITOPE B | CELLULAR IMMUNITY | 10.5 | SFC/10^6 PBMC | 10.5 | BASELINE | 2017-05-27 |
| 3 | CYKSCCL | INTERFERON GAMMA | WITHOUT STIMULATING AGENT | | CELLULAR IMMUNITY | 60.8 | SFC/10^6 PBMC | 60.8 | VISIT 1 | 2017-08-27 |
| 4 | CYKSCCL | INTERFERON GAMMA | WITH STIMULATING AGENT | RSV-EPITOPE B | CELLULAR IMMUNITY | 260.5 | SFC/10^6 PBMC | 260.5 | VISIT 1 | 2017-08-27 |

### 6.4 精选实录 D：Ex 8–9 — 微量中和与 OPK（`NHOID` + `ISBDAGNT` + `ISTSTDTL`）

| 示例 | NHOID | ISTESTCD | ISBDAGNT | ISTSTDTL | ISORRES | ISSTRESC | ISSTRESN | ISSTRESU | ISMETHOD |
|---|---|---|---|---|---|---|---:|---|---|
| Ex 8 (Baseline) | RESPIRATORY SYNCYTIAL VIRUS | MBNAB | RESPIRATORY SYNCYTIAL VIRUS | NEUTRALIZING TITER 50% | 1:40 | 40 | 40 | titer | MICRONEUTRALIZATION ASSAY |
| Ex 8 (Visit 2) | RESPIRATORY SYNCYTIAL VIRUS | MBNAB | RESPIRATORY SYNCYTIAL VIRUS | NEUTRALIZING TITER 50% | 1:200 | 200 | 200 | titer | MICRONEUTRALIZATION ASSAY |
| Ex 9 (Baseline) | STAPHYLOCOCCUS AUREUS 04-02981 | MBFAB | STAPHYLOCOCCUS AUREUS–EPITOPE X | OPSONIZATION INDEX | 100 | 100 | 100 | | OPSONOPHAGOCYTIC KILLING ASSAY |
| Ex 9 (Visit 2) | STAPHYLOCOCCUS AUREUS 04-02981 | MBFAB | STAPHYLOCOCCUS AUREUS–EPITOPE X | OPSONIZATION INDEX | 5000 | 5000 | 5000 | | OPSONOPHAGOCYTIC KILLING ASSAY |

### 6.5 精选实录 E：Ex 11 — 混合过敏原与 `SUPPIS`（保留历史注并示范唯一 `QNAM`）

- `is.xpt` Row 1：`ISTESTCD=ARIGEAB`、`ISBDAGNT="ANIMAL MIX ANTIGENS, MULTIPLE"`、`ISORRES="POSITIVE"`、`ISSPEC=SERUM`、`ISMETHOD=RIA`。
- 后续 Row 2–9 分别列出 `DOG`/`CAT`/`HORSE`/`COW DANDER ANTIGEN` 的 IgE 浓度（`U/mL`）及对应 `ISTSTDTL="RAST SCORE"`。
- `suppis.xpt` 拆解混合组分（**历史注**：PDF p.241 原例表头 `DOMAIN` 应为 `RDOMAIN`，原行使用 `IDVAR="ISBDAGNT"`、`IDVARVAL="1"` 且 4 行均用 `QNAM="ISMIXCOP"`）：实施示例**仅在本例**使用 `IDVAR="ISSEQ"`、`IDVARVAL="1"` 精确定位父行（勿推广为所有 `SUPPIS` 固定用 `ISSEQ`），并将 4 个独立组分拆为唯一 `QNAM` 与区分 `QLABEL`：`ISMIX1`/`Mixture Component 1`=`"DOG"`、`ISMIX2`/`Mixture Component 2`=`"CAT"`、`ISMIX3`/`Mixture Component 3`=`"HORSE"`、`ISMIX4`/`Mixture Component 4`=`"COW"`（确保 6 列组合键唯一，转宽表不丢项）；或按区域报告（`QNAM="ISALGREG"`、`QLABEL="Allergen Mixture Region"`、`QVAL="CENTRAL CA, AREA 14"`）。

---

## 7. Spec 撰写与 SAS 实现实战要点

```sas
/*====================================================================
 * IS 免疫原性样本评估核心派生模板（SDTMIG v3.4）
 * 重点：1) 滴度 "1:25" -> 数值 25（保留原值在 ISORRES）
 *       2) ISSPCUFL 不可用填 "N"，可用留空（严禁填 "Y"！）
 *       3) ISTSTOPO 的 IG 示例列三值，另核对锁定 CT 是否适用 OVERALL SUBJECT STATUS（22 字符）
 *       4) ISSTAT="NOT DONE" 与结果互斥
 *===================================================================*/
data is_prep;
    length STUDYID $20 DOMAIN $2 USUBJID $40 NHOID $40
           ISGRPID $20 ISREFID $40 ISTESTCD $8 ISTEST $40
           ISTSTCND $60 ISCNDAGT $60 ISBDAGNT $80 ISTSTOPO $30
           ISMSCBCE $60 ISTSTDTL $60 ISCAT $60 ISSCAT $40
           ISORRES $200 ISORRESU $20 ISORNRLO $40 ISORNRHI $40
           ISSTRESC $200 ISSTRESU $20 ISSTNRC $60 ISNRIND $20
           ISSTAT $8 ISREASND $200 ISNAM $100
           ISSPEC $40 ISSPCCND $40 ISSPCUFL $1 ISMETHOD $60
           ISLOBXFL $1 ISBLFL $1 ISDRVFL $1
           ISDTC $40 ISENDTC $40 VISIT $40;
    set raw_is_mapped;

    /* 输入表须含 STUDYID，保留源研究编号。 */
    DOMAIN  = "IS";

    /* 样本可用性标志防护：仅允许 "N" 或空 */
    if upcase(strip(ISSPCUFL)) = "Y" then ISSPCUFL = "";

    /* 滴度及纯数值标准化 */
    if not missing(ISORRES) then do;
        ISSTAT   = "";
        ISREASND = "";
        /* 如 "1:25" / "1:340" 提取稀释倒数 */
        if prxmatch('/^1:\d+(\.\d+)?$/', strip(ISORRES)) then do;
            ISSTRESC = strip(scan(ISORRES, 2, ':'));
            ISSTRESN = input(ISSTRESC, best.);
            if missing(ISSTRESU) then ISSTRESU = "titer";
        end;
        else do;
            ISSTRESC = upcase(strip(ISORRES));
            if prxmatch('/^[+-]?\d+(\.\d+)?$/', strip(ISSTRESC)) then do;
                ISSTRESN = input(ISSTRESC, best.);
                ISSTRESU = ISORRESU;
            end;
            else do;
                ISSTRESN = .;
                ISSTRESU = ISORRESU; /* 带 </> 等符号的定量结果保留单位 */
            end;
        end;
    end;
    else if ISSTAT = "NOT DONE" then do;
        call missing(ISORRES, ISORRESU, ISSTRESC, ISSTRESN, ISSTRESU);
    end;

    /* 研究日计算（无第 0 天；防护部分/无效日期） */
    if index(strip(ISDTC), '/') = 0 and prxmatch('/^\d{4}-\d{2}-\d{2}(T\d{2}(:\d{2}(:\d{2}(\.\d+)?)?)?(Z|[+-]\d{2}:\d{2})?)?$/', strip(ISDTC)) and index(strip(RFSTDTC), '/') = 0 and prxmatch('/^\d{4}-\d{2}-\d{2}(T\d{2}(:\d{2}(:\d{2}(\.\d+)?)?)?(Z|[+-]\d{2}:\d{2})?)?$/', strip(RFSTDTC)) then do;
        _dt   = input(substr(strip(ISDTC), 1, 10), ?? yymmdd10.);
        _rfdt = input(substr(strip(RFSTDTC), 1, 10), ?? yymmdd10.);
        if not missing(_dt) and not missing(_rfdt) then
            ISDY = ifn(_dt >= _rfdt, _dt - _rfdt + 1, _dt - _rfdt);
    end;
    drop _dt _rfdt;
run;

proc sort data=is_prep;
    by USUBJID VISITNUM ISDTC ISTPTNUM ISTESTCD ISBDAGNT ISMSCBCE ISTSTOPO ISGRPID ISTSTDTL;
run;

data is_final;
    set is_prep;
    by USUBJID;
    if first.USUBJID then ISSEQ = 0;
    ISSEQ + 1;
run;
```

---

## 8. 跨表一致性勾稽矩阵

| 关联域 | 关键勾稽规则（QC 必查） |
|---|---|
| [[DM_人口学]] | `IS.USUBJID ∈ DM.USUBJID`；`ISDY`/`ISENDY` 基于 `DM.RFSTDTC`（无 0）；`ISLOBXFL` 基于 `DM.RFXSTDTC`。 |
| [[EX_暴露]] | 疫苗/生物药给药记录只在 `EX`；免疫反应评估只在 `IS`，用 `USUBJID` + 日期判断给药前/给药后。 |
| [[LB_实验室检查]] | 细胞因子/趋化因子/补体蛋白浓度在 `LB`（Assumption 6）；ELISpot 分泌细胞计数在 `IS`。 |
| [[CP_细胞表型发现]] | 流式细胞术免疫表型/胞内因子/RO 在 `CP`（Assumption 4）；非流式细胞免疫在 `IS`。 |
| [[MB_微生物学样本]] | 第四代 HIV Ag/Ab 联合筛选在 `MB`（Assumption 5）；病原体诱导抗体滴度评估在 `IS`。 |
| [[PC_药代动力学浓度]] / [[PP_药代动力学参数]] | 药物暴露浓度/参数在 `PC`/`PP`，ADA 滴度在 `IS`，常需在同一时间点联查 ADA 对 PK 的影响。 |
| [[BE_生物样本事件]] / [[BS_生物样本发现]] / [[RELSPEC_相关样本_v3.4]] | `IS.ISREFID` 对接样本编号；采集/冻存事件放 `BE`，溶血质控放 `BS`，血清分装家谱放 `RELSPEC`。 |
| [[OI_非宿主生物标识]] | 非空 `IS.NHOID`（Ex 8–9 微量中和/OPK 靶菌毒株）应在 `OI` 中有对应记录。 |
| [[AE_不良事件]] / [[RELREC_记录关系]] | 严重免疫反应/过敏事件记在 `AE`，需要记录级关联时用 `RELREC`。 |
| [[SUPP_补充限定]] | `SUPPIS` 固定 `RDOMAIN='IS'`，`IDVAR` 视父记录粒度选用（如 Ex 11 **本例**可用 `IDVAR='ISSEQ'`，不推广为全部 `SUPPIS` 固定用 `ISSEQ`）；放混合过敏原独立组分（示范唯一 `QNAM` 如 `ISMIX1..4`）、区域（`ISALGREG`）、cut-point 备注等。 |

---

## 9. 常见错误清单 + Pinnacle 21 核查对照与 cSDRG 模板

### 9.1 高频错误快速自查表

| 类别 | 典型错误 | 正确做法 |
|---|---|---|
| **样本可用性** | `ISSPCUFL` 填 `"Y"` | CDISC Notes 明确：**不可用填 `"N"`，可用留空**（严禁 `"Y"`） |
| **操作目标** | `ISTSTOPO` 自造 `"TITRATION"`/`"TIER 3"`/`"NAB"` | 封闭代码表 `TSTOPOBJ (C181170)` 仅允许 **`SCREEN`、`CONFIRM`、`QUANTIFY`** |
| **Key 拼写** | Define-XML 的 Key 照抄原文笔误 `ISSCMBCL` | 正确变量名为 **`ISMSCBCE`** |
| **边界错误** | 把 IFN-γ 血清浓度或 HIV 第四代 Ag/Ab 联检放进 IS | 分别归入 **`LB`**（Assumption 6）与 **`MB`**（Assumption 5） |
| **混合过敏原** | 把多个动物过敏原用逗号堆在 `ISBDAGNT` 里 | 写 `"ANIMAL MIX ANTIGENS, MULTIPLE"`，单组分拆分进 **`SUPPIS`** |
| **结果转换** | 把 `"1:25"` 或 `"POSITIVE"` 直接塞进数值型 `ISSTRESN` | `"1:25"` 提取 `25` 进 `ISSTRESN`（单位 `titer`）；定性结果 `ISSTRESN` 留空 |
| **序号唯一** | 照搬 IG 3.4 Example 5/10/11 重置或重复 `ISSEQ` | 同一 `USUBJID` 内 **`ISSEQ` 必须严格唯一** |
| **抗原/刺激** | 把 `RSV-EPITOPE B` 填进 `ISBDAGNT`（ELISpot 刺激剂） | 刺激条件放 `ISTSTCND` + `ISCNDAGT`；结合靶分子才放 `ISBDAGNT` |

### 9.2 典型 Pinnacle 21（SDTMIG 3.4）提示与 cSDRG 模板

| 典型 P21 提示方向 | 常见触发原因 | 是真错吗？ / 处理与 cSDRG 话术 |
|---|---|---|
| `CT2001`（`ISTSTOPO` 不在 `TSTOPOBJ` 锁定值域内） | `TSTOPOBJ` (`C181170`) 是**非可扩展**封闭表（IG 3.4 原列三值；两版参考 CT 快照另含 `OVERALL SUBJECT STATUS`） | **真错，必改**（具体规则号与级别以目标 P21 规则库为准）。 |
| `CT2002`（`ISBDAGNT` 含自定义药物名） | ADA 药物名不在可扩展词表 `ISBDAGT (C181169)` 预置词中 | **合法扩展（Assumption 7a）**：在 Define-XML 作为 `ISBDAGT` 扩展值登记并在 cSDRG 声明（可扩展词表对应提示常为 `CT2002`，具体规则号与级别按目标 P21 规则版本确认）。 |
| `SD0003` / `SD0004`（参考范围/结果 `Exp` 列缺失） | 定性检测（无连续参考范围）留空了 `ISORNRLO`/`ISORNRHI`/`ISSTNRLO`/`ISSTNRHI`/`ISSTRESN` | **合理空值**（CDISC Notes 规定连续型才填范围）。在 cSDRG 注明：*"Reference range limits and ISSTRESN are null for qualitative immunogenicity records (e.g., SCREEN/CONFIRM)."* |
| `SD0011` / `SD0012`（默认 Key 重复） | 同访视有多个刺激条件、`ISTSTDTL`、时间点或组号 | 核查业务键；若合理共存，cSDRG 解释：*"IS records sharing default keys are uniquely distinguished by ISTSTCND, ISCNDAGT, ISTSTDTL, ISGRPID, and ISTPTNUM."* |
| `SD0063` / `ISSCMBCL` 不存在 | 误用 Section 3.2.1 原文笔误 | **真错，改为 `ISMSCBCE`**。 |

---

## 10. SDTMIG v3.4 vs v3.3 差异清单（含 Appendix E p.456）

| 变更项 | SDTMIG v3.3 | SDTMIG v3.4 | 升级动作 |
|---|---|---|---|
| **域定义与范围** | 聚焦“治疗是否诱导免疫反应” | 扩展为“**抗原诱导的体液或细胞免疫反应**”（含过敏原、自身抗原、病原体、HLA 等） | 复核自身抗体、过敏原 IgE、疫苗非研究相关抗体归域 |
| **变量总数** | 精简子集 | **54 个标准变量**（`Exp` 扩至 13 个） | 按 54 列规范表重构 Spec |
| **Appendix E 明确新增 6 变量** | — | **`NHOID`、`ISTSTCND`、`ISCNDAGT`、`ISBDAGNT`、`ISTSTOPO`、`ISMSCBCE`** | 必须纳入 Spec，落实 ADA/ELISpot/OPK 新模型 |
| **补录的 Permissible 变量** | 部分未列入 IS 规范表 | 补入参考范围、样本状态/可用性、派生标志、采集结束日期及计划时间点等通用 Findings/Timing 变量 | 清理 `SUPPIS` 中原本暂存的标准变量，迁回主表 |
| **Assumptions 与 Examples** | 旧版假设与少量示例 | **全部替换 Assumptions**（1–10）；**重写 Examples 1–2，新增 Examples 3–11** | 按三层 ADA、`ISCAT`/`ISSCAT` 黄金规则与 `SUPPIS` 拆分重构 |
| **CT 代码表** | 3.3 时期 CT | 引入 **`C181169` (`ISBDAGT`)、`C181170` (`TSTOPOBJ`)、`C181175` (`TESTCOND`)** 等 | 更新 Define-XML 与 CT 版本 |

---

## 11. 原文页码速查与进阶自测题

### 11.1 原文页码速查（`SDTMIG_v3.4.pdf`）

| 内容 | PDF 页码 |
|---|---|
| IS Description/Overview | 228 |
| IS Specification（54 个标准变量逐字规范表） | 229–231 |
| IS Assumptions 1–10 | 231–232 |
| Examples 1–4（ADA 三层/亚型/前药代谢物/多表位） | 233–235 |
| Example 5（疫苗研究相关 vs 非研究相关 `ISCAT`/`ISSCAT`） | 235–236 |
| Examples 6–7（B/T 细胞 ELISpot、`ISMSCBCE`/`ISTSTCND`/`ISCNDAGT`） | 237–238 |
| Examples 8–9（微量中和 NT50 与 OPK 试验、`NHOID`） | 238–239 |
| Examples 10–11（干燥综合征自身抗体、混合动物过敏原 + `SUPPIS`） | 240–241 |
| Appendix E（6.3.5.5 修订摘要） | 456 |

### 11.2 进阶自测题（8 题，点击展开答案）

> [!question]- 题 1：SDTMIG v3.4 Appendix E 明确指出 IS 域**新增了哪 6 个核心变量**？
> **`ISBDAGNT`、`ISMSCBCE`、`ISTSTOPO`、`ISTSTCND`、`ISCNDAGT`、`NHOID`**。

> [!question]- 题 2：`ISTSTOPO` 对应的代码表叫什么、是否可扩展？合法取值有哪几个？
> 对应 **`TSTOPOBJ`（C181170）**，是**非可扩展封闭代码表（Non-extensible）**。IG 3.4 原文（Assumption 8）列示 3 个值：**`SCREEN`、`CONFIRM`、`QUANTIFY`**；此外 2024-09-27 与 2026-09-25 两版参考 CT 快照另含 `OVERALL SUBJECT STATUS`（22 字符），若项目锁定版本允许须确保列长度 ≥22 且不可推断所有检测均可用该第 4 项。

> [!question]- 题 3：判断以下 4 项检测各自归属哪个域：① 血清 IFN-γ 蛋白浓度（pg/mL）；② T 细胞 ELISpot 的 IFN-γ 分泌细胞数（`SFC/10^6 PBMC`）；③ 第四代 HIV Ag/Ab 联合检测；④ 流式细胞术测的辅助 T 细胞内 IFN-γ。
> ① → **`LB`**（Assumption 6）；② → **`IS`**（`CYKSCCL` + `ISMSCBCE`，Example 7）；③ → **`MB`**（Assumption 5 例外）；④ → **`CP`**（Assumption 4）。

> [!question]- 题 4：`ISSPCUFL` 如果样本**可用**，应该填 `"Y"` 还是留空？如果**不可用**呢？
> **可用留空，不可用填 `"N"`**（严禁填 `"Y"`！这是 `ISSPCUFL` 与 `ISBLFL`/`ISLOBXFL`/`ISDRVFL` 的重大区别）。

> [!question]- 题 5：在疫苗研究中，接种前（Baseline）测得的针对**研究疫苗靶抗原**的抗体记录，`ISCAT` 应填 `"STUDY VACCINE-RELATED IMMUNOGENICITY"` 还是 `"NON-STUDY-RELATED IMMUNOGENICITY"`？
> 填 **`"STUDY VACCINE-RELATED IMMUNOGENICITY"`**（Example 5 明确解释：即使接种前尚未给药，也应如此分类以支持基线与接种后的分组对比）。

> [!question]- 题 6：混合动物过敏原检测（包含狗、猫、马、牛皮屑），`ISBDAGNT` 应按什么格式填写？单个成分放在哪里？
> `ISBDAGNT` 填 **`"ANIMAL MIX ANTIGENS, MULTIPLE"`**（格式 `"XXX, Multiple"`，Assumption 7b）；单个成分拆分放入 **`SUPPIS`**（PDF p.241 原例表头历史注写作 `ISMIXCOP` 且 `IDVAR="ISBDAGNT"`；实施时**仅在本例**可用 `IDVAR="ISSEQ"`，勿推广为全部 `SUPPIS` 固定用 `ISSEQ`，且 4 组分须使用唯一 `QNAM` 如 `ISMIX1..4` 及各自 `QLABEL`）。

> [!question]- 题 7：IS 域在 IG 3.4 Section 3.2.1（及 `ALL_Datasets_IG34.csv`）的 Primary Keys 里印了一个拼错的变量名，是哪一个？正确名是什么？
> 印错为 **`ISSCMBCL`**，IS 规范表里的正确变量名是 **`ISMSCBCE`**（Molecule Secreted by Cells）。

> [!question]- 题 8：在 T 细胞 ELISpot（Example 7）中，“用 `RSV-EPITOPE B` 刺激 PBMC 后分泌 `INTERFERON GAMMA` 的细胞数”，`RSV-EPITOPE B` 应填 `ISBDAGNT` 还是 `ISCNDAGT`？
> 填 **`ISCNDAGT`**（并配套 `ISTSTCND = "WITH STIMULATING AGENT"`），而 `INTERFERON GAMMA` 填 **`ISMSCBCE`**。`ISBDAGNT` 仅用于与 `ISTEST` 实体形成结合关系的靶抗原/分子。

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
- [[EX_暴露]]
- [[PC_药代动力学浓度]]
- [[PP_药代动力学参数]]
- [[CP_细胞表型发现]]
- [[GF_基因组学发现]]
- [[MB_微生物学样本]]
- [[MS_微生物药敏]]
- [[AE_不良事件]]
- [[BE_生物样本事件]]
- [[BS_生物样本发现]]
- [[RELSPEC_相关样本_v3.4]]
- [[OI_非宿主生物标识]]
- [[SUPP_补充限定]]
- [[RELREC_记录关系]]
- [[09_DefineXML与Pinnacle21]]
- [[10_版本差异_v3.3与v3.4]]
