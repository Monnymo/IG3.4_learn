---
title: IS 免疫原性样本评估（Immunogenicity Specimen Assessments）
tags:
  - SDTM
  - SDTMIG34
  - 发现类
  - IS
category: 发现类域
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
related:
  - "[[00_SDTM教程总索引]]"
  - "[[LB_实验室检查]]"
  - "[[EX_暴露]]"
  - "[[PC_药代动力学浓度]]"
  - "[[SUPP_补充限定]]"
  - "[[GF_基因组学发现]]"
  - "[[BS_生物样本发现]]"
  - "[[BE_生物样本事件]]"
created: 2026-12-06
---

# IS 免疫原性样本评估（Immunogenicity Specimen Assessments）

> 一句话：IS 专门装“治疗有没有激起免疫反应”的检测结果——疫苗的抗体滴度、生物药的抗药抗体（ADA）、中和抗体等；它不装给药事实，也不装普通临床化验。
>
> 读者定位：零基础。读完能看懂 IS 的 spec，理解 `ISTESTCD` 与 `ISCAT`/`ISSPEC`/`ISMETHOD` 的分工，能区分 IS 与 LB、EX、PC 的边界，并掌握 v3.4 把 IS 扩展成“接近实验室检查的完整结构”后的新变量。
>
> 版本：SDTMIG v3.4（对应 SDTM v2.0，共 54 个变量）；v3.3 差异见第 8 节。

分类：发现类域 ｜ 总索引：[[00_SDTM教程总索引]] ｜ 相关：[[LB_实验室检查]]、[[EX_暴露]]、[[PC_药代动力学浓度]]、[[SUPP_补充限定]]、[[DM_人口学]]、[[GF_基因组学发现]]、[[BS_生物样本发现]]、[[BE_生物样本事件]]

---

## 1. 用途与适用场景

IS（Immunogenicity Specimen Assessments）属于 **Findings（发现类）** 域，原文定义是：用于评估“治疗是否诱导了免疫反应（whether a therapy induced an immune response）”的检测。这个反应可以是**阳性**（positive）也可以是**阴性**（negative）。

原文 Assumption 给了一个很重要的视角：

- 疫苗的免疫反应通常是**期望的、有益的**（beneficial immune response）；
- 细胞治疗（如促红细胞生成素类）的免疫反应可能是**不良的**（adverse immune response）。

也就是说，IS 不是“不良事件域”，也不是“疗效域”，它只客观记录“免疫反应有没有、有多强”。

IS 常见回答的问题：

1. **疫苗有没有产生抗体**：如乙肝疫苗、水痘疫苗、肺炎球菌疫苗的抗体滴度。
2. **生物药有没有产生抗药抗体（ADA）**：如抗药抗体阳性/阴性、滴度。
3. **有没有中和抗体**：如中和抗体检测。
4. **免疫反应在不同访视如何变化**：基线、给药后第 4 周、第 12 周等。
5. **用什么样本、什么方法测的**：`ISSPEC`（如 `SERUM`）、`ISMETHOD`（如 `ELISA`、`ELISPOT`）。
6. **检测的参考范围和时间点**：v3.4 起还可以记录参考范围（`ISORNRLO`/`ISSTNRHI` 等）、计划时间点（`ISTPT`/`ISTPTNUM`/`ISTPTREF`）和采集结束时间（`ISENDTC`）。

**什么时候用 IS：**

- 疫苗研究、生物制品研究、细胞治疗研究中，方案要求做免疫原性检测；
- 需要提交抗体滴度、阳性/阴性判定、抗药抗体结果；
- 中心实验室返回的免疫原性检测结果需要结构化提交。

**什么时候不用 IS：**

- **疫苗/研究药物的给药事实** → 进 [[EX_暴露]]。原文示例特意说明：疫苗的给药信息在 Exposure 域，不在 IS 域。
- **普通临床化验**（血常规、肝肾功能、电解质） → 进 [[LB_实验室检查]]。
- **药代动力学浓度** → 进 [[PC_药代动力学浓度]]；药代参数 → [[PP_药代动力学参数]]。
- **微生物培养/药敏** → 进 [[MB_微生物学样本]] / [[MS_微生物药敏]]。
- **样本的采集、处理、储存、运输等生命周期事件** → 进 v3.4 的 [[BE_生物样本事件]]；样本本身的检查/表征结果 → [[BS_生物样本发现]]。不要把样本管理信息塞进 IS。
- **细胞表型/单细胞表征** → v3.4 的 CP 域；IS 只装“免疫反应”的检测结果。
- **基因组层面的发现** → v3.4 的 [[GF_基因组学发现]]；IS 只装免疫原性检测结果。

> **零基础提示：IS 和 LB 看起来都是“样本检测”，为什么要分开？**
> 因为它们的“主题”不同。LB 记录的是**临床实验室常规指标**（ALT、肌酐、白细胞……），用于安全性/有效性评估；IS 记录的是**治疗是否诱导免疫反应**（抗体、ADA、中和抗体），是免疫原性评价。v3.4 把 IS 的变量结构补齐到与 LB 非常接近（都有 `--TESTCD`、`--ORRES`、`--STRESC`、`--SPEC`、`--METHOD`，也都补上了参考范围、样本状态、时间点变量），但主题和受控术语仍然完全不同。判断方法很简单：**这个检测是不是在回答“有没有免疫反应”**？是，就进 IS；只是常规化验，就进 LB。

> **零基础提示：为什么 IS 的很多结果变量都是 Exp，而不是 Perm？**
> 因为免疫原性检测通常有明确的结果需要提交：原值、原单位、标准值、标准单位、数值结果。IS 的 `ISORRES`、`ISORRESU`、`ISSTRESC`、`ISSTRESN`、`ISSTRESU`、`ISLLOQ` 都是 Exp；这在发现类域里算比较“硬”的要求。项目不能因为“有些样本没测”就把这些列全删掉——没测的样本用 `ISSTAT = NOT DONE` 表达。

---

## 2. 数据集结构

| 项目 | 内容 |
|---|---|
| 所属类别 | Findings（发现类） |
| 数据集文件 | `is.xpt` |
| 数据集 Label | Immunogenicity Specimen Assessments |
| 结构（one record per …） | One record per test per visit per subject（每个受试者每个访视每个检测项目一行） |
| Key | `STUDYID, USUBJID, ISTESTCD, VISITNUM, ISDTC, ISTPTNUM`（v3.4 结构文件给出的标准 Key）；业务上常按 `USUBJID + ISTESTCD + VISITNUM + ISDTC (+ ISTPTNUM)` 理解唯一性 |
| 是否有 `--SEQ` | **有**，即 `ISSEQ`，Req |
| 典型记录量级 | 每个受试者、每个访视、每个抗体项目 1 行；一个疫苗研究常见每人 10–50 行 |
| 排序 | 常按 `USUBJID, ISDTC, ISTPTNUM, ISSEQ`，同一访视内按 `ISTESTCD` 排序 |
| 变量前缀 | `IS` |
| 数据集版本声明 | SDTMIG v3.4 / SDTM v2.0 |

**一句话判断“什么进 IS、什么不进”**：检测的主题是“**治疗诱导的免疫反应**”，就进 IS；给药事实进 EX，常规化验进 LB，药代浓度进 PC。

IS 的结构是标准的“纵向发现”结构：一个检测项目一行。一个受试者在同一访视测了 3 种抗体，就是 3 行；在 3 个访视各测一次，就是 9 行。v3.4 的 Key 里有 `ISTPTNUM`，说明**同一访视内多个计划时间点**的同一检测各占一行，用 `ISTPT`/`ISTPTNUM` 区分，而不是靠重复访视；`ISSEQ` 仍保证同一受试者内记录唯一，`ISDTC`/`ISENDTC`/`VISITNUM` 负责时间定位。

---

## 3. 变量逐个说明

下面按 v3.4 规范表顺序列出 **全部 54 个变量**，`Perm` 变量一个不省。v3.4 相对 v3.3 由 31 个扩展到 54 个，新增的 23 个变量集中补在对应分组中，并在本章末尾做小结。

### 3.1 标识类（Identifier）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| STUDYID | Study Identifier | Char | Identifier | Req | 研究编号 | 全研究统一的研究标识 |
| DOMAIN | Domain Abbreviation | Char | Identifier | Req | 固定值 `IS` | 本域缩写 |
| USUBJID | Unique Subject Identifier | Char | Identifier | Req | 全研究唯一 | 必须是 DM 中存在的受试者 |
| NHOID | Non-host Organism ID | Char | Identifier | Perm | 与 OI 的 `NHOID` 一致 | 当检测针对**非宿主生物**（如疫苗中的减毒病原、微生物载体）时，用它与 [[OI_非宿主生物标识]] 的记录关联；普通抗体检测留空 |
| ISSEQ | Sequence Number | Num | Identifier | Req | 任意有效整数 | 域内序号，保证同一受试者记录唯一 |
| ISGRPID | Group ID | Char | Identifier | Perm | 自由文本/编号 | 把同一受试者的一组相关记录（如同一份样本的多个检测）串起来 |
| ISREFID | Reference ID | Char | Identifier | Perm | 内部/外部样本标识 | 样本标识，如 `458975-01`；用于回溯中心实验室样本，可与 RELSPEC 的 `REFID` 对接 |
| ISSPID | Sponsor-Defined Identifier | Char | Identifier | Perm | 申办方自定义 | CRF 行号或实验室内部编号 |

### 3.2 主题与检测限定（Topic / Condition / Test Qualifier）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| ISTESTCD | Immunogenicity Test/Exam Short Name | Char | Topic | Req | `(ISTESTCD)` | 免疫原性检测项目短名，≤8 字符；如 `VZVAB`、`PNPSAB14` |
| ISTEST | Immunogenicity Test or Examination Name | Char | Synonym Qualifier | Req | `(ISTEST)` | 项目可读名称，≤40 字符；如 `Varicella-Zoster Virus Antibody` |
| ISTSTCND | Test Condition | Char | Variable Qualifier | Perm | C181175（TESTCOND） | 检测条件（如样本稀释、基质、刺激条件），说明这一行结果是在什么条件下得到的；同一检测项目有多个条件结果时用它区分 |
| ISCNDAGT | Test Condition Agent | Char | Record Qualifier | Perm | 项目/CT 中的试剂名 | 形成检测条件所用的试剂/条件物（如刺激用抗原、细胞因子、对照抗体），与 `ISTSTCND` 配套；不表示被检测的结合抗原 |
| ISBDAGNT | Binding Agent | Char | Variable Qualifier | Perm | C85491（MICROORG）、C181169 | **结合试剂/检测抗原**：assay 用来捕获或检测目标抗体的抗原或结合蛋白（如疫苗抗原、靶蛋白）。v3.4 起 IS 要求能说明“用什么抗原测的”，该变量即此用途 |
| ISTSTOPO | Test Operational Objective | Char | Variable Qualifier | Perm | C181170（TSTOPOBJ） | 检测的**操作目标**（如筛选、确认、定量、中和等，见 codelist C181170）；同一 `ISTESTCD` 下用途不同时用它区分（如 ADA 的 screening 与 confirmatory） |
| ISMSCBCE | Molecule Secreted by Cells | Char | Variable Qualifier | Perm | 项目定义分子名 | 当检测对象是**细胞分泌的分子**（如细胞因子、ELISPOT 的抗体分泌细胞产物）时记录该分子；普通血清抗体检测留空 |
| ISTSTDTL | Test Detail | Char | Variable Qualifier | Perm | 项目定义 | 检测细节，在同一 `ISTESTCD` 下进一步说明具体测定对象或细节（如亚型、片段、表位），比 `ISTEST` 更细；不要用它替代 `ISTESTCD` |

### 3.3 分组类（Grouping）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| ISCAT | Category for Immunogenicity Test | Char | Grouping Qualifier | Perm | `*`，如 `SEROLOGY`、`NEUTRALIZING ANTIBODY` | 检测大类；v3.4 起角色为 **Grouping Qualifier**，用于把同类检测归组分析 |
| ISSCAT | Subcategory for Immunogenicity Test | Char | Grouping Qualifier | Perm | `*` | `ISCAT` 的进一步细分（如按抗体类型、检测平台） |

### 3.4 结果与参考范围（Result / Reference Range）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| ISORRES | Results or Findings in Original Units | Char | Result Qualifier | Exp | 原始结果，字符型 | 原样收集的结果，如 `141.616`、`POSITIVE` |
| ISORRESU | Original Units | Char | Variable Qualifier | Exp | `(UNIT)` | `ISORRES` 的单位，如 `Index Value`、`gpELISA unit/mL`、`ug/mL` |
| ISORNRLO | Reference Range Lower Limit in Orig Unit | Char | Variable Qualifier | Exp | 原单位数值/字符 | 以**原单位**表示的参考范围下限，与 `ISORRES`/`ISORRESU` 配套；定性检测可留空 |
| ISORNRHI | Reference Range Upper Limit in Orig Unit | Char | Variable Qualifier | Exp | 原单位数值/字符 | 以**原单位**表示的参考范围上限，与 `ISORNRLO` 成对 |
| ISSTRESC | Character Result/Finding in Std Format | Char | Result Qualifier | Exp | 标准格式字符结果 | 由 `ISORRES` 复制或标准化 |
| ISSTRESN | Numeric Results/Findings in Std. Units | Num | Result Qualifier | Exp | 数值 | 标准结果是数值时，从 `ISSTRESC` 转成数值（源表为 Exp） |
| ISSTRESU | Standard Units | Char | Variable Qualifier | Exp | `(UNIT)` | `ISSTRESC`/`ISSTRESN` 的标准单位 |
| ISSTNRLO | Reference Range Lower Limit-Std Units | Num | Variable Qualifier | Exp | 数值 | 以**标准单位**表示的参考范围下限（数值型），与 `ISSTRESU` 一致 |
| ISSTNRHI | Reference Range Upper Limit-Std Units | Num | Variable Qualifier | Exp | 数值 | 以**标准单位**表示的参考范围上限（数值型） |
| ISSTNRC | Reference Range for Char Rslt-Std Units | Char | Variable Qualifier | Perm | 结构化描述 | 字符型标准结果对应的参考范围描述（如 `POSITIVE`/`<2.5` 的判定区间）；结果只能字符表达、不能用数值上下限时使用 |
| ISNRIND | Reference Range Indicator | Char | Variable Qualifier | Exp | C78736（NRIND） | 相对参考范围的位置指示，如 `NORMAL`、`LOW`、`HIGH`、`ABNORMAL`；由结果与参考范围比较得出 |

### 3.5 记录限定与检测属性（Record Qualifier）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| ISSTAT | Completion Status | Char | Record Qualifier | Perm | `(ND)`：`NOT DONE` 或空 | 表示检测没做；有结果时必须为空 |
| ISREASND | Reason Not Done | Char | Record Qualifier | Perm | 自由文本 | 与 `ISSTAT = NOT DONE` 配套，说明原因 |
| ISNAM | Vendor Name | Char | Record Qualifier | Perm | 实验室/供应商名称 | 执行检测的实验室或厂商 |
| ISSPEC | Specimen Type | Char | Record Qualifier | Perm | `(SPECTYPE)` | 样本类型，如 `SERUM`、`PLASMA`；回答“用什么样本测的”，不是样本编号 |
| ISSPCCND | Specimen Condition | Char | Record Qualifier | Perm | C78733（SPECCOND） | 样本**状态/质量**（如溶血、脂血、凝块），说明样本是否符合检测要求；与 `ISSPEC`（样本类型）不同 |
| ISSPCUFL | Specimen Usability for the Test | Char | Record Qualifier | Perm | C66742（NY） | 样本是否可用于该检测的标志（`Y`/`N`）；不可用时结合 `ISSTAT = NOT DONE`/`ISREASND` 说明 |
| ISMETHOD | Method of Test or Examination | Char | Record Qualifier | Perm | `(METHOD)` | 检测方法，如 `ELISA`、`ELISPOT`、`ENZYME IMMUNOASSAY` |
| ISLOBXFL | Last Observation Before Exposure Flag | Char | Record Qualifier | Perm | `(NY)`：`Y` 或空 | 标识 `RFXSTDTC` 之前同一检测的最后一条非缺失观测；源表为 Perm |
| ISBLFL | Baseline Flag | Char | Record Qualifier | Perm | `(NY)`：`Y` 或空 | 标识基线值；保留是为向后兼容，正式基线在 ADaM |
| ISDRVFL | Derived Flag | Char | Record Qualifier | Perm | C66742（NY） | 标识该记录是**派生**（`Y`）而非直接采集；用于区分原始观测与计算/推导记录 |
| ISLLOQ | Lower Limit of Quantitation | Num | Variable Qualifier | Exp | 数值 | 检测的定量下限；单位与 `ISSTRESU` 一致 |

### 3.6 时间类（Timing）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| VISITNUM | Visit Number | Num | Timing | Exp | 访视编号 | 临床访视数值编号 |
| VISIT | Visit Name | Char | Timing | Perm | 访视名称 | 方案定义的访视名，如 `VISIT 1` |
| VISITDY | Planned Study Day of Visit | Num | Timing | Perm | 计划研究日 | 以 `RFSTDTC` 为基准的计划访视日 |
| TAETORD | Planned Order of Element within Arm | Num | Timing | Perm | 整数 | 该评估所在元素在臂内的计划顺序 |
| EPOCH | Epoch | Char | Timing | Perm | `(EPOCH)` | 评估所属研究阶段 |
| ISDTC | Date/Time of Collection | Char | Timing | Exp | ISO 8601 datetime or interval | 样本采集/检测的日期时间 |
| ISENDTC | End Date/Time of Specimen Collection | Char | Timing | Perm | ISO 8601 datetime or interval | 样本采集的**结束**日期时间；采集跨越时间段（如多时点、24 小时采集）时与 `ISDTC`（开始）配对，单时点采集可留空 |
| ISDY | Study Day of Visit/Collection/Exam | Num | Timing | Perm | 整数，无 0 | 相对 `RFSTDTC` 的研究日 |
| ISENDY | Study Day of End of Specimen Collection | Num | Timing | Perm | 整数，无 0 | 采集结束日相对 `RFSTDTC` 的研究日，与 `ISENDTC` 配套 |
| ISTPT | Planned Time Point Name | Char | Timing | Perm | 如 `DAY 1 PRE-DOSE`、`30 MIN POST DOSE` | 计划时间点名称，描述采样/检测的计划时点；与 `VISIT`（访视）不同，一个访视内可有多个时间点 |
| ISTPTNUM | Planned Time Point Number | Num | Timing | Perm | 数值编号 | 计划时间点数值编号，用于排序；与 `ISTPT` 成对，并参与本域 Key |
| ISELTM | Planned Elapsed Time from Time Point Ref | Char | Timing | Perm | ISO 8601 duration | 从参照时间点 `ISTPTREF` 到计划时间点的计划经过时间，如 `PT30M`、`P28D` |
| ISTPTREF | Time Point Reference | Char | Timing | Perm | 如 `PRE-DOSE`、`DOSE 1` | 计划时间点的参照点，说明 `ISTPT`/`ISELTM` 相对于什么 |
| ISRFTDTC | Date/Time of Reference Time Point | Char | Timing | Perm | ISO 8601 datetime or interval | 参照时间点的实际日期时间，使 `ISTPTREF`/`ISELTM` 能落到具体日期（如首次给药的实际时间） |

### 3.7 v3.4 新增变量小结

v3.4 相对 v3.3 新增 23 个变量（无删除），可归为四类：

- **检测条件与抗原**：`ISTSTCND`、`ISCNDAGT`、`ISBDAGNT`、`ISTSTOPO`、`ISMSCBCE`、`ISTSTDTL` —— 说明“用什么抗原/试剂、在什么条件、以什么操作目的”测的。
- **参考范围**：`ISORNRLO`、`ISORNRHI`、`ISSTNRLO`、`ISSTNRHI`、`ISSTNRC`、`ISNRIND` —— 让免疫原性结果像 LB 一样带参考范围与范围指示。
- **样本与记录属性**：`NHOID`、`ISSPCCND`、`ISSPCUFL`、`ISDRVFL` —— 非宿主生物关联、样本状态、样本可用性、派生标志。
- **时间点与采集区间**：`ISENDTC`、`ISENDY`、`ISTPT`、`ISTPTNUM`、`ISELTM`、`ISTPTREF`、`ISRFTDTC` —— 精确表达计划时间点、参照点和采集结束时间。

> 一句话概括：v3.4 的 IS 已从“简单免疫原性结果表”扩展为**接近 LB 的完整实验室结构**（主题/条件/抗原、结果、参考范围、样本、时间点、结束日期齐备）。

### 3.8 易混变量补充说明

- **`ISTESTCD` vs `ISTEST`**：短名/长名一对，必须来自 `(ISTESTCD)`/`(ISTEST)` 且一一对应。`ISTESTCD` ≤8 字符；像“Pneumococcal Polysacch AB Serotype 14”这种长名放在 `ISTEST`，短名用 `PNPSAB14`。
- **`ISCAT` 的角色**：v3.4 源表把 `ISCAT` 标为 **Grouping Qualifier**（v3.3 为 Synonym Qualifier），与 `ISSCAT` 一致，用于分组分析；不要再按 3.3 的旧角色写。`ISCAT = SEROLOGY` 表示血清学检测类别。
- **`ISORRES` vs `ISSTRESC` vs `ISSTRESN`**：原值/标准字符/标准数值三件套，且三者都是 Exp。若结果是数值，三者通常同值；若是文字（如 `POSITIVE`/`NEGATIVE`），只填 `ISORRES`/`ISSTRESC`，`ISSTRESN` 留空。
- **`ISORRESU` vs `ISSTRESU`**：原单位 vs 标准单位。免疫原性单位常很特殊（`gpELISA unit/mL`、`Index Value`、`ug/mL`），必须来自 `(UNIT)` 或项目定义的扩展单位，不能随意写中文。
- **`ISORNRLO`/`ISORNRHI` vs `ISSTNRLO`/`ISSTNRHI` vs `ISSTNRC`**：前两对分别是原单位、标准单位的数值参考范围；`ISSTNRC` 用于字符型标准结果的参考范围描述。三者按结果类型选用，不要混填。
- **`ISBDAGNT` vs `ISTSTCND`/`ISCNDAGT`**：`ISBDAGNT` 是“检测用的结合抗原/试剂”，`ISTSTCND` 是“检测条件”，`ISCNDAGT` 是“形成条件的试剂”；三者都可描述抗原/试剂，但语义层级不同。
- **`ISSPEC` vs `ISSPCCND`**：`ISSPEC` 是样本类型（`SERUM`），`ISSPCCND` 是样本状态（溶血/脂血等）。
- **`ISTPT` vs `VISIT`**：`VISIT` 是访视，`ISTPT` 是访视内的计划时间点；同一访视多次采样时靠 `ISTPT`/`ISTPTNUM` 区分。
- **`ISLLOQ` vs `ISORRES`**：`ISLLOQ` 是“定量下限”，是一个阈值（如 2.5），不是样本结果；结果低于下限时应按项目规则处理（如 `<2.5` 或按 LLOQ 赋值），并在 define 中说明。
- **`ISSTAT` vs `ISREASND`**：`ISSTAT` 只能 `NOT DONE` 或空；`ISREASND` 只在 `NOT DONE` 时填。

> **零基础提示：`ISCAT` 和 `ISSCAT` 到底装什么？**
> 可以把 `ISCAT` 想成“检测大类”，比如 `SEROLOGY`（血清学）；`ISSCAT` 想成“大类下的小类”，比如按抗体类型、按检测平台细分。v3.4 中两者的角色都是 Grouping Qualifier，都用于分组分析。没有细分需求时 `ISSCAT` 留空，不要硬造层级。

---

## 4. 关键派生规则

1. **记录何时创建**：每完成一个免疫原性检测项目（每个受试者、每个访视/时间点、每种抗体/检测），就建一条记录。同一份血清测了 3 种抗体，就是 3 条记录；不同访视或不同时间点再各建一组。
2. **`ISTESTCD`/`ISTEST` 的确定**：必须来自 `(ISTESTCD)`/`(ISTEST)`，短名/长名一一对应。项目若使用自定义检测（如新的 ADA assay），应按 CDISC 流程申请或使用项目扩展 codelist，并在 define 中说明，不能随手造一个 `ADA1` 就完事。
3. **`ISCAT`/`ISSCAT` 的分层**：用 `ISCAT` 标检测大类（如 `SEROLOGY`），用 `ISSCAT` 做进一步细分；两者均为 Grouping Qualifier、均为 Perm，一旦使用全研究口径要统一。
4. **`ISBDAGNT`/`ISTSTCND`/`ISCNDAGT`/`ISTSTOPO` 的补充**（v3.4 新增）：当检测依赖特定抗原或条件（如 ADA 的捕获抗原、中和试验的病毒株、ELISPOT 的刺激抗原），分别填结合抗原、检测条件、条件试剂与操作目标；同一 `ISTESTCD` 下多抗原/多目标时靠这些变量区分。
5. **`ISMSCBCE`/`ISTSTDTL` 的补充**（v3.4 新增）：检测对象是细胞分泌分子时填 `ISMSCBCE`；需要在同一项目下再细分子型/片段/表位时填 `ISTSTDTL`。
6. **`ISORRES` 的填写**：按实验室返回原样填写，字符型。数值结果保留原始精度（如 `3115.016`）；定性结果保留原文（如 `POSITIVE`、`NEGATIVE`、`REACTIVE`）。
7. **`ISSTRESC`/`ISSTRESN` 的标准化**：把 `ISORRES` 转成标准格式。数值结果通常直接复制；定性结果把同义词统一（如 `POS`/`POSITIVE` → `POSITIVE`）。若标准结果是数值，写入 `ISSTRESN`；文字结果不写 `ISSTRESN`。
8. **`ISORRESU`/`ISSTRESU` 的统一**：单位必须来自 `(UNIT)`。像 `gpELISA unit/mL`、`Index Value`、`ug/mL` 这类免疫学单位，要确认在 CT 中的写法；没有现成单位时按 CDISC 新术语申请流程处理，不要自造缩写。
9. **参考范围的派生**（v3.4 新增）：有参考范围时，原单位写 `ISORNRLO`/`ISORNRHI`，标准单位写 `ISSTNRLO`/`ISSTNRHI`（数值型）；字符型结果无法用数值上下限时用 `ISSTNRC`；再按结果与范围比较派生 `ISNRIND`（`NORMAL`/`LOW`/`HIGH` 等）。无参考范围的定性检测可整体留空。
10. **`ISLLOQ` 与 `<LLOQ` 表达**：把检测的定量下限填入 `ISLLOQ`，单位与 `ISSTRESU` 一致；低于下限的结果如何表达（如 `<2.5`）应在 define/cSDRG 中说明，同一研究只能一种写法。
11. **`ISSPEC`/`ISSPCCND`/`ISSPCUFL` 的记录**：`ISSPEC` 写样本类型（`SERUM` 最常见），`ISSPCCND` 写样本状态，`ISSPCUFL` 写样本是否可用；同一检测在不同样本类型/状态下结果不可直接比较。
12. **`ISMETHOD`/`ISNAM` 的记录**：`ISMETHOD` 写检测方法（`ELISA`、`ELISPOT`、`ENZYME IMMUNOASSAY`），`ISNAM` 写执行检测的实验室/厂商，不要混用。
13. **`ISSTAT = NOT DONE` 的处理**：样本不足、样本丢失、受试者未采血等原因导致没做时，建一条 `ISSTAT = NOT DONE` 的记录，`ISREASND` 写原因，结果类变量留空；有结果时 `ISSTAT` 必须为空。
14. **`ISDRVFL` 的派生**（v3.4 新增）：若某条 IS 记录不是直接采集而是计算/推导（如由原始滴度换算出的标准值记录），标 `Y`，否则留空。
15. **`ISLOBXFL` 的派生**：在 `RFXSTDTC` 之前、同一 `ISTESTCD` 的最后一条非缺失记录标 `Y`。它是操作性指标，与 `ISBLFL`（基线标志）不是一回事。
16. **时间点与采集区间**（v3.4 新增）：方案有明确计划时间点时填 `ISTPT`/`ISTPTNUM`，并可用 `ISTPTREF`/`ISELTM`/`ISRFTDTC` 表达相对参照点；采集跨越时间段时用 `ISENDTC`/`ISENDY` 记录结束。`ISDTC`/`ISDY` 仍负责开始时间与研究日。
17. **与 EX 的勾稽**：IS 不记录疫苗/研究药物的给药；给药在 EX。做免疫原性分析时，用 `USUBJID` + `ISDTC`（或 `ISRFTDTC`）与 EX 的给药日期对齐，判断“基线/给药后”。
18. **基线与给药后的判定**：`ISLOBXFL` 标记给药前最后一次观测；`ISBLFL` 标记基线。不要用“第一行”当基线。
19. **阳性/阴性的判断**：若实验室给出 cutoff（如抗体滴度 ≥ 某值判阳性），阳性/阴性结果应作为 `ISORRES`/`ISSTRESC` 的值，cutoff 本身可放 `ISLLOQ` 或 SUPPIS，按项目约定并写进 define。
20. **非宿主生物关联**（v3.4 新增）：检测针对疫苗载体/病原等非宿主生物时，用 `NHOID` 与 [[OI_非宿主生物标识]] 关联；否则留空。

---

## 5. 与其他域的关系

- **与 [[DM_人口学]]**：`USUBJID` 必须存在于 DM；`ISDY`/`ISENDY` 依赖 `RFSTDTC`；`ISLOBXFL` 依赖 `RFXSTDTC`。DM 的 `ARMCD`/`ACTARMCD` 可用于按治疗组分析免疫反应。
- **与 [[EX_暴露]]**：疫苗/研究药物的给药事实在 EX，IS 只装免疫反应检测。原文示例明确：“information about administration of the vaccine is found in the Exposure domain, not the Immunogenicity domain”。两者用 `USUBJID` + 日期对齐。
- **与 [[LB_实验室检查]]**：LB 是常规临床化验，IS 是免疫原性检测。v3.4 中 IS 的结构已与 LB 高度相似（结果、参考范围、样本、时间点变量齐备），但主题、CT、用途不同。不要把抗体滴度放进 LB，也不要把血常规放进 IS。
- **与 [[PC_药代动力学浓度]] / [[PP_药代动力学参数]]**：PC/PP 回答“药在体内的浓度/参数”，IS 回答“有没有免疫反应”。生物药研究常同时有 PK 和 ADA 数据，但域边界要清楚。
- **与 [[MB_微生物学样本]] / [[MS_微生物药敏]]**：如果检测的是“感染病原体”的抗体（如乙肝表面抗体），要区分“诊断性血清学”和“疫苗免疫原性”。前者通常按诊断性实验室检查处理，后者才是 IS；按研究目的和方案定义判断。
- **与 [[AE_不良事件]]**：免疫原性反应若构成不良事件（如过敏反应、免疫复合物病），AE 记录事件；IS 记录抗体检测结果。两者可用 RELREC 关联。
- **与 [[SUPP_补充限定]]（SUPPIS）**：cutoff 定义、检测批次、稀释倍数、判定规则等非标信息仍放 SUPPIS。注意 v3.4 已把参考范围、样本状态、样本可用性、检测条件/抗原等大量原“非标信息”升级为标准变量（`ISORNRLO`/`ISORNRHI`/`ISSTNRLO`/`ISSTNRHI`/`ISSTNRC`/`ISNRIND`/`ISSPCCND`/`ISSPCUFL`/`ISTSTCND`/`ISBDAGNT` 等），这些**不要再塞 SUPPIS**。
- **与 [[RELREC_记录关系]]**：当需要把某条 IS 记录与某条 AE、某条 EX 记录显式关联时，用 RELREC。
- **与 [[BE_生物样本事件]] / [[BS_生物样本发现]] / [[RELSPEC_相关样本_v3.4]]**：v3.4 中样本生命周期（采集、处理、储存、运输、销毁）归 BE，样本自身的检查/表征归 BS，样本标识关系归 RELSPEC。IS 的 `ISREFID` 可与 RELSPEC 的 `REFID` 对接，但不要把样本管理信息塞进 IS。
- **与 [[GF_基因组学发现]]**：GF 装基因组结构/功能/变异等发现；IS 只装免疫原性检测结果。两者可在同一受试者/样本上并行分析，但域边界不要混。
- **与 [[OI_非宿主生物标识]]**：检测针对非宿主生物时，用 `NHOID` 关联；OI 记录的是分类学信息，不是检测结果。

---

## 6. 完整示例记录

下面演示受试者 `ABC-001-001` 在疫苗研究中，基线（第 1 天给药前）和给药后第 28 天（第 29 天）各测两种抗体：水痘-带状疱疹病毒抗体（`VZVAB`）和肺炎球菌多糖抗体血清型 14（`PNPSAB14`）。假设 `RFSTDTC = 2024-03-01`；参考范围与 `ISNRIND` 为项目设定示例，实际以方案/lab 为准。

| STUDYID | DOMAIN | USUBJID | ISSEQ | ISTESTCD | ISTEST | ISCAT | ISORRES | ISORRESU | ISSTRESC | ISSTRESN | ISSTRESU | ISORNRLO | ISORNRHI | ISSTNRLO | ISSTNRHI | ISNRIND | ISSPEC | ISMETHOD | ISLOBXFL | ISLLOQ | VISITNUM | VISIT | ISTPT | ISTPTNUM | ISDTC | ISENDTC | ISDY |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| ABC-001 | IS | ABC-001-001 | 1 | VZVAB | Varicella-Zoster Virus Antibody | SEROLOGY | 141.616 | gpELISA unit/mL | 141.616 | 141.616 | gpELISA unit/mL | 2.5 | | 2.5 | | NORMAL | SERUM | ENZYME IMMUNOASSAY | Y | 2.5 | 1 | VISIT 1 | DAY 1 PRE-DOSE | 1 | 2024-03-01 | 2024-03-01T10:15 | 1 |
| ABC-001 | IS | ABC-001-001 | 2 | PNPSAB14 | Pneumococcal Polysacch AB Serotype 14 | SEROLOGY | 9.715 | ug/mL | 9.715 | 9.715 | ug/mL | 2.5 | | 2.5 | | NORMAL | SERUM | ENZYME IMMUNOASSAY | Y | 2.5 | 1 | VISIT 1 | DAY 1 PRE-DOSE | 1 | 2024-03-01 | 2024-03-01T10:15 | 1 |
| ABC-001 | IS | ABC-001-001 | 3 | VZVAB | Varicella-Zoster Virus Antibody | SEROLOGY | 870.871 | gpELISA unit/mL | 870.871 | 870.871 | gpELISA unit/mL | 2.5 | | 2.5 | | HIGH | SERUM | ENZYME IMMUNOASSAY | | 2.5 | 2 | VISIT 2 | DAY 29 | 96 | 2024-03-29 | 2024-03-29T09:40 | 29 |
| ABC-001 | IS | ABC-001-001 | 4 | PNPSAB14 | Pneumococcal Polysacch AB Serotype 14 | SEROLOGY | 13.244 | ug/mL | 13.244 | 13.244 | ug/mL | 2.5 | | 2.5 | | HIGH | SERUM | ENZYME IMMUNOASSAY | | 2.5 | 2 | VISIT 2 | DAY 29 | 96 | 2024-03-29 | 2024-03-29T09:40 | 29 |

**这个例子在演示什么**：

- 行 1–2：基线（给药前）检测两种抗体，`ISLOBXFL = Y` 表示这是给药前最后一次观测；`ISTPT = DAY 1 PRE-DOSE`、`ISTPTNUM = 1` 是 v3.4 新增的计划时间点表达。
- 行 3–4：给药后第 28 天（研究第 29 天）复测，`ISLOBXFL` 为空；抗体水平上升，`ISNRIND = HIGH` 体现免疫反应。
- `ISORNRLO`/`ISSTNRLO = 2.5` 与 `ISLLOQ` 一致（示例），`ISORNRHI`/`ISSTNRHI` 留空表示只有下限；字符型结果场景可改用 `ISSTNRC`。
- `ISTPT`/`ISTPTNUM` 与 `VISITNUM`/`VISIT` 配合定位访视内时间点；`ISDTC` 是采集开始时间，`ISENDTC` 是结束时间（单时点采集时与开始相同）。
- `ISCAT = SEROLOGY` 是 Grouping Qualifier；`ISSPEC = SERUM`、`ISMETHOD = ENZYME IMMUNOASSAY` 分别说明样本类型和方法。
- `ISORRES`、`ISSTRESC`、`ISSTRESN` 三者同值，单位一致；这是数值型免疫原性结果的标准写法。
- `ISDY` 相对 `RFSTDTC = 2024-03-01` 计算，第 1 天为 1、第 29 天为 29。

---

## 7. 常见错误与 Pinnacle 21 常报问题

1. **`ISTESTCD` 不在 `(ISTESTCD)`**：自造 `ADA1`、`AB1` 等。P21 常见提示大意是“值不在 codelist ISTESTCD 中”。应使用标准值或按流程扩展。
2. **`ISTESTCD` 与 `ISTEST` 不匹配**：如 `VZVAB` 配 `Pneumococcal Polysacch AB Serotype 14`。两者必须一一对应。
3. **把给药信息写进 IS**：在 IS 里记录“第 1 天接种疫苗 0.5 mL”。给药事实应进 EX。
4. **把常规化验放进 IS**：把血常规、肝肾功能放进 IS。应进 LB。
5. **`ISORRES` 存成数值型**：`ISORRES` 是 Char，即使内容是数字也要按字符提交；数值副本放 `ISSTRESN`。
6. **`ISSTRESC` 为空但 `ISORRES` 有值**：`ISSTRESC` 是 Exp，必须填。
7. **`ISSTRESN` 填了文字结果**：如把 `POSITIVE` 塞进数值变量。文字结果只放 `ISSTRESC`。
8. **单位不在 `(UNIT)` 或自造缩写**：`gpELISA`、`index`、`titer` 混用。应按 CT 的 Submission Value 或申请新术语。
9. **`ISSTAT = NOT DONE` 却有结果**：两者互斥；有结果时 `ISSTAT` 必须为空。
10. **`ISREASND` 单独出现**：没有 `NOT DONE` 却填原因。
11. **`ISLLOQ` 与结果单位不一致**：`ISLLOQ` 的单位应与 `ISSTRESU` 一致；不要把 mg/dL 的下限配到 ug/mL 的结果上。
12. **`ISLOBXFL` 标错**：把给药后的记录标成 `Y`，或同一检测项目标了多条 `Y`。P21 常见提示大意是“--LOBXFL 在一个受试者/检测内应唯一”。
13. **`ISDTC` 非 ISO 8601**：写成 `2024/03/01`、`01-MAR-2024`。
14. **`ISDY` 算成 0 或差一天**：`ISDTC = RFSTDTC` 时应为 1。
15. **`ISSEQ` 重复**：同一 `USUBJID` 内两条记录 `ISSEQ` 相同。
16. **`USUBJID` 不在 DM 中**：P21 常见提示大意是“USUBJID 不在 DM 中”。
17. **`ISCAT` 取值与 `ISSPEC` 混淆**：把 `ISCAT` 写成 `SERUM`（应为 `SEROLOGY`）；`SERUM` 是 `ISSPEC` 的值。另注意 `ISCAT` 在 v3.4 是 Grouping Qualifier，不要再按 3.3 的 Synonym Qualifier 去理解。
18. **给 IS 擅自加列**：如 `ISCUTOFF`、`ISPOS`。v3.4 已把参考范围、样本状态、检测条件等标准变量补齐，仍属非标的信息才进 SUPPIS。
19. **v3.4 项目仍用 3.3 的 31 变量旧表**：只提交 31 列，漏掉 `NHOID`、参考范围、样本状态、时间点、采集结束日期等 23 个 v3.4 变量。必须按 v3.4 的 54 变量表建库，不能直接复制 3.3 变量集。
20. **漏 `ISTPT`/`ISTPTNUM`/`ISTPTREF`/`ISELTM`**：同一访视内多个计划时间点的检测只靠 `VISIT` 定位，导致时间点无法区分、Key 不唯一。v3.4 应按 `ISTPT`/`ISTPTNUM` 展开。
21. **有采集区间却不填 `ISENDTC`/`ISENDY`**：多时点或跨时段采集只写 `ISDTC`，无法表达采集结束时间。
22. **漏检测条件/抗原**：ADA、中和试验、ELISPOT 等不填 `ISBDAGNT`/`ISTSTCND`/`ISCNDAGT`/`ISTSTOPO`，无法说明“用什么抗原、什么条件、什么目的测的”。
23. **把 v3.4 标准变量塞进 SUPPIS**：把参考范围（`ISORNRLO` 等）、样本状态（`ISSPCCND`）、检测条件（`ISTSTCND`）等已标准化的信息仍放 SUPPIS，造成重复且不合规。
24. **`ISNRIND` 与参考范围不一致**：`ISNRIND` 应与 `ISORRES`/`ISSTRESN` 和参考范围的实际比较结果一致，不能随手写。

---

## 8. v3.4 与 v3.3 差异（对照）

**v3.4 基线**：IS（Immunogenicity Specimen Assessments）在 SDTMIG v3.4（对应 SDTM v2.0）中的结构是 **One record per test per visit per subject**，Key 为 `STUDYID, USUBJID, ISTESTCD, VISITNUM, ISDTC, ISTPTNUM`，共 **54 个变量**。v3.4 把 IS 从 3.3 的“简单免疫原性结果表”扩展为接近 LB 的完整实验室检查结构：补齐检测条件/结合抗原、参考范围、样本状态、计划时间点、采集结束日期等，结果为 **3.3 的 31 个变量 + 新增 23 个变量**（无删除）。

| 变化 | v3.3 | v3.4 | 影响 |
|---|---|---|---|
| 变量总数 | 31 | 54 | 数据集列数增加，必须按 54 变量建库 |
| 新增：检测条件/抗原 | — | `ISTSTCND`、`ISCNDAGT`、`ISBDAGNT`、`ISTSTOPO`、`ISMSCBCE`、`ISTSTDTL` | 能说明“用什么抗原/试剂、什么条件、什么操作目的测的” |
| 新增：参考范围 | — | `ISORNRLO`、`ISORNRHI`、`ISSTNRLO`、`ISSTNRHI`、`ISSTNRC`、`ISNRIND` | 结果可带参考范围与范围指示，语义贴近 LB |
| 新增：样本/记录属性 | — | `NHOID`、`ISSPCCND`、`ISSPCUFL`、`ISDRVFL` | 支持非宿主生物关联、样本状态/可用性、派生标志 |
| 新增：时间点/采集区间 | — | `ISENDTC`、`ISENDY`、`ISTPT`、`ISTPTNUM`、`ISELTM`、`ISTPTREF`、`ISRFTDTC` | 计划时间点与采集结束时间可精确表达 |
| 角色变化 | `ISCAT` = Synonym Qualifier | `ISCAT` = **Grouping Qualifier** | `ISCAT` 与 `ISSCAT` 一致，均用于分组分析 |
| 结构/Key | 结构同、Key 按 `STUDYID, USUBJID, ISSEQ` 理解 | Key = `STUDYID, USUBJID, ISTESTCD, VISITNUM, ISDTC, ISTPTNUM` | `ISTPTNUM` 进入 Key，同一访视多时间点各占一行 |
| 删除变量 | — | 无 | 无变量被移除 |
| CT 版本 | 3.3 时期 CT | 3.4 时期 CT（含 C181175、C181170、C181169、C78733、C78736 等） | 需按 v3.4 CT 版本校验 |

**从 3.3 升级到 3.4 的动作**：

1. 变量表按 v3.4 的 54 行重建，补齐新增的 23 个变量，逐行核对 Type/Role/Core 与 v3.4 源表一致。
2. 把 `ISCAT` 的角色改为 Grouping Qualifier，并同步正文与 define。
3. 按新 Key 检查唯一性：同一 `USUBJID + ISTESTCD + VISITNUM + ISDTC + ISTPTNUM` 不应重复；有访视内多时间点的数据要拆行。
4. 把原先放在 SUPPIS 的参考范围、样本状态、检测条件/抗原、时间点等信息迁到对应标准变量；仅真正非标的信息留在 SUPPIS。
5. 更新 define 的标准版本声明（SDTMIG v3.4 / SDTM v2.0）与 CT 版本，并复核 `ISTESTCD`/`ISTEST` 术语。
6. 评估与 BE/BS/RELSPEC/GF 的边界：样本生命周期进 BE，样本表征进 BS，样本标识关系进 RELSPEC，基因组发现进 GF，IS 只保留免疫原性检测结果。

---

## 相关笔记

- [[00_SDTM教程总索引]]
- [[03_域的分类与数据集结构]]
- [[04_变量角色与Core属性]]
- [[05_变量命名与派生规则]]
- [[06_日期时间与ISO8601]]
- [[07_受控术语与编码]]
- [[LB_实验室检查]]
- [[EX_暴露]]
- [[PC_药代动力学浓度]]
- [[PP_药代动力学参数]]
- [[MB_微生物学样本]]
- [[AE_不良事件]]
- [[DM_人口学]]
- [[SUPP_补充限定]]
- [[RELREC_记录关系]]
- [[GF_基因组学发现]]
- [[BS_生物样本发现]]
- [[BE_生物样本事件]]
- [[OI_非宿主生物标识]]
- [[09_DefineXML与Pinnacle21]]
- [[10_版本差异_v3.3与v3.4]]
