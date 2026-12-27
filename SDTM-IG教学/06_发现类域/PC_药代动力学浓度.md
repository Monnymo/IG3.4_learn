---
title: PC 药代动力学浓度（Pharmacokinetics Concentrations）
tags:
  - SDTM
  - SDTMIG34
  - 发现类
  - PC
  - Spec参考
category: 发现类域
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
related:
  - "[[00_SDTM教程总索引]]"
  - "[[PP_药代动力学参数]]"
  - "[[EX_暴露]]"
  - "[[LB_实验室检查]]"
  - "[[IS_免疫原性样本评估]]"
  - "[[BE_生物样本事件]]"
  - "[[BS_生物样本发现]]"
  - "[[RELSPEC_相关样本_v3.4]]"
  - "[[RELREC_记录关系]]"
  - "[[SUPP_补充限定]]"
created: 2026-12-06
updated: 2026-12-20
---

# PC 药代动力学浓度（Pharmacokinetics Concentrations）

> [!summary] 定位：写 PC Spec 的单点参考手册（无需再翻 IG 3.4）
> - `PC` 是 PK 数据的**“原料库”**：记录受试者在各采样时间点、从血液/尿液/组织等样本中测得的**药物/代谢物浓度**以及**尿液等样本特征**（体积、pH、比重）。由浓度算出的 AUC、Cmax、t1/2 等参数归 [[PP_药代动力学参数]]。
> - 本文档完整收录 **SDTMIG v3.4 Section 6.3.5.9.1（PDF 第 267–271 页）** 及 **Section 6.3.5.9.3（PC–PP 关联，PDF 第 275–284 页）**、**Section 6.3.5.1 通用样本发现类（PDF 第 194–196 页）** 的全部元数据、**41 个标准变量逐字规范**（另附 3 个按需借用变量 `PCSPCUFL`/`PCLLOD`/`PCLOBXFL`）、受控术语摘要、Assumptions、官方案例、Spec/SAS 实战、跨表勾稽、P21/cSDRG 与 IG 原书勘误。
> - Excel 可直接复制粘贴的 Spec 模板：[PC_Variables_IG34.csv](../11_Spec模板库/PC_Variables_IG34.csv)（41 标准变量 + 3 借用变量）｜ [PC_PP_CodeLists_IG34.csv](../11_Spec模板库/PC_PP_CodeLists_IG34.csv)（PC/PP 合并高频受控术语全表）。

分类：发现类域 ｜ 总索引：[[00_SDTM教程总索引]] ｜ 药代配对：[[PP_药代动力学参数]] ｜ 相关：[[EX_暴露]]、[[LB_实验室检查]]、[[IS_免疫原性样本评估]]、[[RELREC_记录关系]]、[[SUPP_补充限定]]

---

## 1. PC 定位与边界（放什么 / 不放什么）

**核心判准**：PC 原文定义是 *"A findings domain that contains concentrations of drugs or metabolites in fluids or tissues as a function of time."* 只要目的是**药代动力学（PK）分析**的原始浓度或对应样本物理特征，就进 PC。

| ✅ 放 PC | ❌ 不放 PC（应放哪里） |
|---|---|
| 血浆/血清/全血/尿液/组织中的**原型药**与**代谢物**实测浓度 | **AUC、Cmax、Tmax、t1/2、CL/F、Vz/F** 等计算参数 → [[PP_药代动力学参数]] |
| 尿液等 PK 样本的**样本属性**（Volume、pH、Specific Gravity），`PCCAT="SPECIMEN PROPERTY"` | 实际给药剂量、途径、给药起止时间 → [[EX_暴露]]（或 [[EC_按收集方式记录的暴露]]） |
| 低于定量限（`<LLOQ` / `BLQ`）或高于定量限（`>ULOQ`）的原始/标准结果及 `PCLLOQ`/`PCULOQ` | 常规临床化验（肝肾功能、血常规、尿常规）→ [[LB_实验室检查]]（即使分析物同名） |
| 未采到/样本丢失/检测失败的计划采样点（`PCSTAT="NOT DONE"` + `PCREASND`） | 抗药抗体（ADA）、中和抗体（NAb）滴度 → [[IS_免疫原性样本评估]] |
| 多次测定均值等派生浓度记录（`PCDRVFL="Y"`） | 样本采集/冻存/分装等事件与衍生关系 → [[BE_生物样本事件]]、[[BS_生物样本发现]]、[[RELSPEC_相关样本_v3.4]] |
| | 汇总统计用的 BLQ 插补值（如 `SUPPPC.PCCALCN`，注：FDA TCG §4.1.3 针对 SEND 非临床，人用临床按项目约定）、稀释倍数、离心条件 → [[SUPP_补充限定]]（`SUPPPC`） |

> [!tip] 零基础心法：PC 是“原料”，PP 是“成品”
> 采了 10 个时间点的血测出 10 个浓度 → 10 行 `PC`（`PCTESTCD` 是**分析物名**，如 `DRGA_PAR`）；
> 用这 10 个点算出 Cmax、Tmax、AUClast、t1/2 → 这些行在 `PP`（`PPTESTCD` 是**参数名**，如 `CMAX`、`AUCLST`）。两者绝不混用。

---

## 2. 数据集级元数据与物理结构（Datasets Spec 直接抄）

### 2.1 `Datasets` 表标准元数据

| 元数据属性 | 标准取值 | 备注 |
|---|---|---|
| Dataset Name | `PC` | 域缩写大写 |
| Filename | `pc.xpt` | SAS Transport V5 文件名小写 |
| Dataset Label | `Pharmacokinetics Concentrations` | 官方描述；Findings 类 |
| Class | `FINDINGS` | 发现类（6.3.5 样本型发现类） |
| Structure | `One record per sample characteristic or time-point concentration per reference time point or per analyte per subject` | 每个受试者、每个分析物/样本特征、每个参考时间点、每个采样时间点一行 |
| Purpose | `Tabulation` | 制表数据集 |
| Repeating | `Yes` | 同一受试者多时间点/多分析物/多周期重复 |
| IsReferenceData | `No` | 受试者级数据 |
| Primary Keys | `STUDYID`, `USUBJID`, `PCTESTCD`, `VISITNUM`, `PCTPTREF`, `PCTPTNUM` | 源自 IG 3.4 Section 3.2.1.1（[ALL_Datasets_IG34.csv](../11_Spec模板库/ALL_Datasets_IG34.csv)）；若同时间点含血浆+尿液，业务唯一键须再加 `PCSPEC` |
| 是否有 `--SEQ` | **有**，`PCSEQ`（Req，Num） | 受试者内唯一 |
| 配套数据集 | `SUPPPC`（`supppc.xpt`）、`RELREC`（`relrec.xpt`） | `SUPPPC` 可按项目约定存统计插补值 `PCCALCN` 等；`RELREC` 用于关联 `PP` |
| 标准变量总数 | **41 个** | **Req 6 / Exp 10 / Perm 25**；**Char 31 / Num 10**（含 1 个 Topic、3 个 `Result/Var` 核心数值列等） |
| 典型排序顺序 | `STUDYID, USUBJID, PCTPTREF, PCTPTNUM, PCSPEC, PCTESTCD, PCSEQ` | `PCSEQ` 在最终排序后按受试者从 1 递增 |

### 2.2 规范表外的 3 个按需借用变量（源自 SDTM v2.0 Findings 通用观察类）

`PC` 41 个标准变量表中**不包含** `PCSPCUFL`、`PCLLOD`、`PCLOBXFL`、`PCBLFL`。若项目需要，可从 SDTM v2.0 Findings 通用观察类借用（注：IG 3.4 Section 6.3.5.1 p.195–196 通用表不含 `--SPCUFL`）并在 Define-XML 中明确声明：

| 借用变量 | 官方 Variable Label | Type | CT | Role | 用途与注意点 |
|---|---|---|---|---|---|
| `PCSPCUFL` | `Specimen Usability for the Test` | Char | `(NY)` | Record Qualifier | 标识样本是否不可用于测定（**样本不可用时填 `"N"`，可用必须为空，严禁填 `"Y"`**；同 `LBSPCUFL`/`ISSPCUFL`） |
| `PCLLOD` | `Lower Limit of Detection` | Char | — | Variable Qualifier | 检测下限（LOD，**字符型**），与数值型定量下限 `PCLLOQ` 区分 |
| `PCLOBXFL` | `Last Observation Before Exposure Flag` | Char | `(NY)` | Record Qualifier | 首次暴露前最后一次非空观测（仅 `Y` 或空）。注意：IG 3.4 规范表**无 `PCBLFL`** |

---

## 3. 41 个标准变量全量规范表（Variables Spec 直接抄）

### 3.1 功能分组速记导航（4 组共 41 个）

| 分组 | 回答的问题 | 包含变量 | 数量 |
|---|---|---|---|
| ① 标识类（Identifier） | 谁的哪条记录、哪一管样本、哪条曲线？ | `STUDYID`、`DOMAIN`、`USUBJID`、`PCSEQ`、`PCGRPID`、`PCREFID`、`PCSPID` | 7 |
| ② 主题与分组（Topic / Synonym / Grouping） | 测什么分析物或样本特征？ | `PCTESTCD`、`PCTEST`、`PCCAT`、`PCSCAT` | 4 |
| ③ 结果、状态与样本方法（Result / Record / Variable Qualifiers） | 测得多少、定量限是多少、什么基质和方法？ | `PCORRES`、`PCORRESU`、`PCSTRESC`、`PCSTRESN`、`PCSTRESU`、`PCSTAT`、`PCREASND`、`PCNAM`、`PCSPEC`、`PCSPCCND`、`PCMETHOD`、`PCFAST`、`PCDRVFL`、`PCLLOQ`、`PCULOQ` | 15 |
| ④ 时间与时间点体系（Timing） | 哪次访视、实际几点采、相对给药多久？ | `VISITNUM`、`VISIT`、`VISITDY`、`TAETORD`、`EPOCH`、`PCDTC`、`PCENDTC`、`PCDY`、`PCENDY`、`PCTPT`、`PCTPTNUM`、`PCELTM`、`PCTPTREF`、`PCRFTDTC`、`PCEVLINT` | 15 |

### 3.2 官方物理顺序 41 变量逐字规范表（IG 3.4 p.267–269）

| # | Variable Name | Variable Label | Type | CT / Format | Role | Core | 要点说明 |
|---|---|---|---|---|---|---|---|
| 1 | `STUDYID` | Study Identifier | Char | — | Identifier | Req | 研究唯一编号 |
| 2 | `DOMAIN` | Domain Abbreviation | Char | `PC` | Identifier | Req | 固定填 `PC` |
| 3 | `USUBJID` | Unique Subject Identifier | Char | — | Identifier | Req | 全研究/全申报唯一，与 `DM` 一致 |
| 4 | `PCSEQ` | Sequence Number | Num | — | Identifier | Req | 受试者内唯一数值序号 |
| 5 | `PCGRPID` | Group ID | Char | — | Identifier | Perm | 编组相关记录，支持域内及与 `PP` 的 `RELREC` 关联 |
| 6 | `PCREFID` | Reference ID | Char | — | Identifier | Perm | 内部/外部样本 ID（如采血管条码） |
| 7 | `PCSPID` | Sponsor-Defined Identifier | Char | — | Identifier | Perm | 申办方自定义参考号 |
| 8 | `PCTESTCD` | Pharmacokinetic Test Short Name | Char | — | Topic | Req | ≤8 字符，非数字开头，仅字母/数字/下划线；无官方 CT，项目自建 |
| 9 | `PCTEST` | Pharmacokinetic Test Name | Char | — | Synonym Qualifier | Req | ≤40 字符；常规临床检验应入 `LB` |
| 10 | `PCCAT` | Test Category | Char | `*` | Grouping Qualifier | Perm | 常用 `ANALYTE`、`SPECIMEN PROPERTY` |
| 11 | `PCSCAT` | Test Subcategory | Char | `*` | Grouping Qualifier | Perm | 对 `PCCAT` 的进一步细分 |
| 12 | `PCORRES` | Result or Finding in Original Units | Char | — | Result Qualifier | Exp | 实验室原始报告结果，如 `5.4`、`<0.1`、`<LLOQ` |
| 13 | `PCORRESU` | Original Units | Char | `(PKUNIT)` | Variable Qualifier | Exp | 原始单位，如 `ng/mL`、`ug/mL`、`mL` |
| 14 | `PCSTRESC` | Character Result/Finding in Std Format | Char | — | Result Qualifier | Exp | 标准格式字符结果；低于定量限可保留 `<LLOQ` 或按项目约定填 `BLQ`（见 6.1） |
| 15 | `PCSTRESN` | Numeric Result/Finding in Standard Units | Num | — | Result Qualifier | **Exp** | **注意 Core 为 Exp**；`<LLOQ`/`BLQ` 必须留空 |
| 16 | `PCSTRESU` | Standard Units | Char | `(PKUNIT)` | Variable Qualifier | Exp | 标准单位，须与 `PCLLOQ`/`PCULOQ` 一致 |
| 17 | `PCSTAT` | Completion Status | Char | `(ND)` | Record Qualifier | Perm | 未获结果填 `NOT DONE`；有结果必须为空 |
| 18 | `PCREASND` | Reason Test Not Done | Char | — | Record Qualifier | Perm | 未完成原因，如 `SPECIMEN LOST` |
| 19 | `PCNAM` | Vendor Name | Char | — | Record Qualifier | **Exp** | 实验室/供应商名称，Core 为 Exp |
| 20 | `PCSPEC` | Specimen Material Type | Char | `(SPECTYPE)` | Record Qualifier | Exp | 样本类型，如 `PLASMA`、`SERUM`、`URINE` |
| 21 | `PCSPCCND` | Specimen Condition | Char | `(SPECCOND)` | Record Qualifier | Perm | 如 `HEMOLYZED`、`ICTERIC`、`LIPEMIC` |
| 22 | `PCMETHOD` | Method of Test or Examination | Char | `(METHOD)` | Record Qualifier | Perm | 如 `LC/MS/MS`、`HPLC/MS`、`ELISA`，粒度须能区分方法 |
| 23 | `PCFAST` | Fasting Status | Char | `(NY)` | Record Qualifier | Perm | 空腹状态 |
| 24 | `PCDRVFL` | Derived Flag | Char | `(NY)` | Record Qualifier | Perm | 仅 `Y` 或空；为 `Y` 时 `PCORRES` 可空 |
| 25 | `PCLLOQ` | Lower Limit of Quantitation | Num | — | Variable Qualifier | **Exp** | 定量下限（数值），单位同 `PCSTRESU` |
| 26 | `PCULOQ` | Upper Limit of Quantitation | Num | — | Variable Qualifier | Perm | 定量上限（数值），单位同 `PCSTRESU` |
| 27 | `VISITNUM` | Visit Number | Num | — | Timing | Exp | 访视编号（排序用；在 Primary Keys 中） |
| 28 | `VISIT` | Visit Name | Char | — | Timing | Perm | 访视名称 |
| 29 | `VISITDY` | Planned Study Day of Visit | Num | — | Timing | Perm | 计划研究日 |
| 30 | `TAETORD` | Planned Order of Element within Arm | Num | — | Timing | Perm | 元素在臂内的计划顺序 |
| 31 | `EPOCH` | Epoch | Char | `(EPOCH)` | Timing | Perm | 所属试验阶段 |
| 32 | `PCDTC` | Date/Time of Specimen Collection | Char | ISO 8601 datetime or interval | Timing | Exp | 实际采样时间；区间采样时为起点 |
| 33 | `PCENDTC` | End Date/Time of Specimen Collection | Char | ISO 8601 datetime or interval | Timing | Perm | 区间采样终点；点采样口径须全库一致（见 6.3） |
| 34 | `PCDY` | Actual Study Day of Specimen Collection | Num | — | Timing | Perm | 相对 `RFSTDTC` 整数研究日，无第 0 天 |
| 35 | `PCENDY` | Study Day of End of Observation | Num | — | Timing | Perm | 结束时间研究日，无第 0 天 |
| 36 | `PCTPT` | Planned Time Point Name | Char | — | Timing | Perm | 计划时间点名，如 `PREDOSE`、`1H30MIN`、`6H` |
| 37 | `PCTPTNUM` | Planned Time Point Number | Num | — | Timing | Perm | 数值时间点（排序用；在 Primary Keys 中） |
| 38 | `PCELTM` | Planned Elapsed Time from Time Point Ref | Char | ISO 8601 duration | Timing | Perm | 相对参考点的计划时长，如 `-PT15M`、`PT6H` |
| 39 | `PCTPTREF` | Time Point Reference | Char | — | Timing | Perm | “零点”名称，如 `Day 1 Dose`、`MOST RECENT DOSE` |
| 40 | `PCRFTDTC` | Date/Time of Reference Point | Char | ISO 8601 datetime or interval | Timing | Perm | 参考零点的实际日期时间 |
| 41 | `PCEVLINT` | Evaluation Interval | Char | ISO 8601 duration or interval | Timing | Perm | 计划评估/采集区间，如 `-PT6H` |

> [!important] 别被 Findings 通用模板带偏：`PC` 有 3 个容易写错的 Core 属性
> - `PCSTRESN`：**Exp**（其他不少 Findings 域如 MB/MS/BS 为 Perm）；
> - `PCNAM`：**Exp**（外部生物分析实验室必须填供应商名）；
> - `PCLLOQ`：**Exp**，而 `PCULOQ` 才是 **Perm**。

---

## 4. 受控术语（CT）与代码表摘要（CodeLists Spec 直接抄）

完整高频值已收录于 [PC_PP_CodeLists_IG34.csv](../11_Spec模板库/PC_PP_CodeLists_IG34.csv)（共 84 条数据）。下表为 `PC` 直接绑定的官方代码表及关键注意点：

| 目标变量 | Codelist Name | NCI C-Code | 可扩展 | 高频 Submission Value 与注意事项 |
|---|---|---|---|---|
| `DOMAIN` | `DOMAIN` | `C66734` | Yes | 固定填 `PC` |
| `PCTESTCD` / `PCTEST` | —（无官方 CT） | — | 自定义 | 项目在 Define-XML 自定义可扩展码表，如 `DRGA_PAR`/`Drug A Parent`、`VOLUME`/`Volume`、`PH`/`PH` |
| `PCORRESU` / `PCSTRESU` | `PKUNIT` | `C85494` | Yes | `ng/mL`、`pg/mL`、`ug/mL`、`mL`（**大小写敏感**，尿 pH 无单位留空） |
| `PCSTAT` | `ND` | `C66789` | No | `NOT DONE` 或空 |
| `PCSPEC` | `SPECTYPE` | `C78734` | Yes | `PLASMA`、`SERUM`、`BLOOD`、`URINE`、`TISSUE`、`CEREBROSPINAL FLUID` |
| `PCSPCCND` | `SPECCOND` | `C78733` | Yes | `HEMOLYZED`、`ICTERIC`、`LIPEMIC`、`CLOTTED` |
| `PCMETHOD` | `METHOD` | `C85492` | Yes | `LC/MS/MS`、`HPLC/MS`、`ELISA`、`ELECTROCHEMILUMINESCENCE IMMUNOASSAY` |
| `PCFAST` / `PCDRVFL` / `PCSPCUFL` | `NY` | `C66742` | No | `PCDRVFL`/`PCLOBXFL` 仅 `Y` 或空；`PCFAST` 可填 `Y`/`N`；**`PCSPCUFL` 不可用填 `"N"`、可用必须为空（严禁填 `"Y"`）** |
| `EPOCH` | `EPOCH` | `C99079` | Yes | `SCREENING`、`TREATMENT`、`FOLLOW-UP`（须与 `SE.EPOCH` 一致） |
| `PCSTRESC`（BLQ 规则） | FDA TCG §4.1.3（SEND）参考 | — | — | 非独立 CT 码表；**SEND 部分要求填 `BLQ`**（区别于生物分析报告 `BQL`），人用 SDTM 按项目约定并在 cSDRG 说明，详见 6.1 |

---

## 5. IG 3.4 官方 3 条 Assumptions 逐条精讲（PDF p.269）

1. **样本属性也可以入 PC（Assumption 1）**：*"This domain can be used to represent specimen properties (e.g., volume, pH) in addition to drug and metabolite concentration measurements."*
   - 尿排泄研究计算尿药排泄量（`Ae = 尿药浓度 × 尿体积`）时，同一管尿样的 `VOLUME`、`PH`、`SPG` 必须放在 `PC` 并标 `PCCAT="SPECIMEN PROPERTY"`，共享同一个 `PCREFID` 和 `PCDTC`/`PCENDTC`。
2. **遵循 CDISC PK 受控术语规则（Assumption 2）**：*"CDISC Controlled Terminology Rules for Pharmacokinetics are available at https://www.cdisc.org/standards/terminology/controlled-terminology."*
   - 尤其是 `(PKUNIT)` 的大小写规范与单位表达方式，不能与临床检验 `(UNIT)` 混用规则。
3. **可自由扩展通用变量，但排除少数不适用限定词（Assumption 3）**：*"Any Identifiers, Timing variables, or Findings general observation class qualifiers may be added to the PC domain, but the following Qualifiers would not generally be used: --BODSYS, --SEV."*
   - 也就是说，`PCSPCUFL`、`PCLLOD`、`PCLOBXFL`、`PCRFTDTC` 等通用类允许按需引入（并在 Define-XML 声明），但 `--BODSYS` 和 `--SEV` 一般不用。

---

## 6. 三大核心难点深度剖析

### 6.1 难点一：`<LLOQ`、`BLQ` 与 `BQL` 适用范围（区分 SEND 与人用 SDTM）

> [!warning] 适用范围纠正（FDA TCG §4.1.3 位于 SEND 非临床部分）
> [FDA Study Data Technical Conformance Guide](https://www.fda.gov/media/153632/download#page=39) 中关于 `PCSTRESC = "BLQ"`（区分生物分析报告 `BQL`）以及在 `SUPPPC.PCCALCN` 中提交汇总统计插补值的条文位于 **Section 4.1.3（SEND 非临床毒理/药代部分）**，并非人用临床 SDTM IG 3.4 的强制规定。临床项目可经申办方与统计团队约定借鉴该口径，或在 cSDRG 中声明保留 `"<LLOQ"` 等标准写法：

| 变量 | 源数据报 `"<0.1"` 或 `"<LLOQ"` 时的常见参考填法 | 核心原则与避坑 |
|---|---|---|
| `PCORRES` | 原样保留源字符，如 `"<0.1"` 或 `"<LLOQ"` | 严禁改成 `0` 或直接清空 |
| `PCSTRESC` | 参考 SEND/行业常见做法填 `"BLQ"`，或按项目约定保留 `"<0.1"`（须在 cSDRG 写清口径） | 勿不加说明混用 `BLQ`/`BQL` |
| `PCSTRESN` | **必须留空（null）** | 严禁填 `0`、`LLOQ` 或 `LLOQ/2` |
| `PCSTRESU` | 仍须填入标准单位（如 `"ng/mL"`） | 勿因 `PCSTRESN` 为空就把单位清空 |
| `PCLLOQ` | 填入数值型定量下限（如 `0.10`，单位同 `PCSTRESU`） | 必须与 `PCSTRESU` 同量纲 |
| `SUPPPC` (`PCCALCN`) | 若临床项目约定需为统计复算保留 BLQ 插补值，可借鉴 SEND 做法写入 `QNAM="PCCALCN"`；若无约定或放 ADaM，则无需生成 | 严禁把插补值直接覆盖到 `PCSTRESN` |

> [!warning] 别忘了 `>ULOQ`（超出定量上限）
> 高于定量上限且无法再稀释复测时，`PCORRES` 保留 `">20"`（原文），`PCSTRESC` 标准化为 `">20"`（或 `"ALQ"`，视 CT 约定并在 cSDRG 说明），`PCSTRESN` **留空**，`PCULOQ` 填 `20`（数值型，单位同 `PCSTRESU`）。

### 6.2 难点二：时间点五件套与 `PCELTM` 正负号规则

| 变量 | 含义 | 给药前 15 min 示例 | 给药后 1.5 h 示例 | 多周期防撞车要点 |
|---|---|---|---|---|
| `PCTPTREF` | 固定参考“零点”名称 | `Day 1 Dose` | `Day 1 Dose` | Day 1 与 Day 11 **必须不同**（如 `Day 11 Dose`） |
| `PCRFTDTC` | 零点的实际日期时间 | `2024-03-01T08:00` | `2024-03-01T08:00` | 通常等于 [[EX_暴露]] 对应 `EXSTDTC`，亦须与 `PP.PPRFTDTC` 相等 |
| `PCTPT` | 计划时间点人读名 | `PREDOSE` | `1H30MIN` | 同一 `PCTPTREF` 下清晰可辨 |
| `PCTPTNUM` | 排序用数值 | `0`（或 `-0.25`） | `1.5` | 同一 `PCTPTREF + PCSPEC + PCTESTCD` 下唯一 |
| `PCELTM` | 计划经过时长（**ISO 8601 duration**） | **`-PT15M`**（负值！） | **`PT1H30M`**（正值） | **禁止**写成钟点时间（如 `07:45`）；统一简写（用 `PT6H` 而非混用 `PT6H00M`） |

### 6.3 难点三：尿液区间采样 vs 点采样 & `PCGRPID` vs `RELREC`

1. **点采样 vs 区间采样**：
   - **血浆点采样**：`PCDTC` 填实际采血时间，`PCENDTC` 留空，`PCEVLINT` 留空。
   - **尿液点采样**（如给药前即刻尿）：IG Example 1 将 `PCDTC` 和 `PCENDTC` 填为**相同值**（如均填 `2001-02-01T07:45`）以明确表明“不是区间样本”；但规范表文字说明“无结束时间时 `PCENDTC` 留空”。项目只需**全库统一一种口径并在 cSDRG 说明**。
   - **尿液区间采样**（如给药后 0–6 h 尿）：`PCDTC` 填区间开始（`08:00`），`PCENDTC` 填区间结束（`14:03`）；`PCELTM` 算的是**零点到区间终点**（`PT6H`）；`PCEVLINT` 填计划回溯区间（**`-PT6H`**，即 `PCTPT` 前 6 小时）；实际采集时长由 `PCENDTC - PCDTC` 计算（6 h 3 min）。
2. **`PCGRPID` 与 `RELREC` 的关系**：
   - `PCGRPID` 用于把**同一条 PK 曲线**（同一受试者、同一分析物、同一参考时间点、且用于相同参数计算集）的 PC 记录打包；
   - 在与 [[PP_药代动力学参数]] 建立 `RELREC` 时：若所有受试者全部参数均使用了全部 PC 浓度，可在 `RELREC` 写 **2 行数据集级关联**（`PC.PCGRPID` ↔ `PP.PPGRPID`，`RELTYPE="MANY"`）；若存在部分时间点被剔除或仅某些参数剔除，则需用记录级 Method A/B/C/D（详见 [[PP_药代动力学参数]] 第 6.3 节）。

---

## 7. IG 3.4 官方 Example 1 精选解读（PDF p.270–271）

下表摘录 IG 3.4 Example 1 中极具代表性的 **8 行**（原表共 32 行，覆盖 Day 1 与 Day 11 的血浆/尿液、原型/代谢物、样本属性、未完成记录与区间尿）：

| PCSEQ | PCGRPID | PCREFID | PCTESTCD | PCTEST | PCCAT | PCSPEC | PCORRES | PCORRESU | PCSTRESC | PCSTRESN | PCSTRESU | PCSTAT | PCLLOQ | PCULOQ | VISIT | PCDTC | PCENDTC | PCDY | PCTPT | PCTPTNUM | PCTPTREF | PCRFTDTC | PCELTM | PCEVLINT |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| 1 | Day 1 | A554134-10 | DRGA_MET | Drug A Metabolite | ANALYTE | PLASMA | `<0.1` | ng/mL | `<0.1` | | ng/mL | | 0.10 | 20 | DAY 1 | 2001-02-01T07:45 | | 1 | PREDOSE | 0 | Day 1 Dose | 2001-02-01T08:00 | `-PT15M` | |
| 3 | Day 1 | A554134-11 | DRGA_MET | Drug A Metabolite | ANALYTE | URINE | `<2` | ng/mL | `<2` | | ng/mL | | 2.00 | 500 | DAY 1 | 2001-02-01T07:45 | 2001-02-01T07:45 | 1 | PREDOSE | 0 | Day 1 Dose | 2001-02-01T08:00 | `-PT15M` | |
| 5 | Day 1 | A554134-11 | VOLUME | Volume | SPECIMEN PROPERTY | URINE | 3500 | mL | `100`* | `100`* | mL | | | | DAY 1 | 2001-02-01T07:45 | 2001-02-01T07:45 | 1 | PREDOSE | 0 | Day 1 Dose | 2001-02-01T08:00 | `-PT15M` | |
| 6 | Day 1 | A554134-11 | PH | PH | SPECIMEN PROPERTY | URINE | 5.5 | | 5.5 | 5.5 | | | | | DAY 1 | 2001-02-01T07:45 | 2001-02-01T07:45 | 1 | PREDOSE | 0 | Day 1 Dose | 2001-02-01T08:00 | `-PT15M` | |
| 8 | Day 1 | A554134-12 | DRGA_PAR | Drug A Parent | ANALYTE | PLASMA | 4.74 | ng/mL | 4.74 | 4.74 | ng/mL | | 0.10 | 20 | DAY 1 | 2001-02-01T09:30 | | 1 | 1H30MIN | 1.5 | Day 1 Dose | 2001-02-01T08:00 | `PT1H30M` | |
| 11 | Day 1 | A554134-14 | DRGA_MET | Drug A Metabolite | ANALYTE | PLASMA | | | | | | NOT DONE | | `20`* | DAY 2 | 2001-02-02T08:00 | | 2 | 24H | 24 | Day 1 Dose | 2001-02-01T08:00 | `PT24H` | |
| 17 | Day 11 | A554134-17 | DRGA_MET | Drug A Metabolite | ANALYTE | URINE | 245 | ng/mL | 245 | 245 | ng/mL | | 2.00 | 500 | DAY 11 | 2001-02-11T08:00 | 2001-02-11T14:03 | 11 | 6H | 6 | Day 11 Dose | 2001-02-11T08:00 | `PT6H` | `-PT6H` |
| 19 | Day 11 | A554134-17 | VOLUME | Volume | SPECIMEN PROPERTY | URINE | 574 | mL | 574 | 574 | mL | | | | DAY 11 | 2001-02-11T08:00 | 2001-02-11T14:03 | 11 | 6H | 6 | Day 11 Dose | 2001-02-11T08:00 | `PT6H` | `-PT6H` |

> [!warning] IG 3.4 原书 Example 1 中发现的排版勘误（切勿照抄）
> - Row 5（`VOLUME`）：`PCORRES = 3500 mL`，但原书误印 `PCSTRESC = 100`、`PCSTRESN = 100`（真实项目应同为 `3500`）。
> - Row 11（`PCSTAT = NOT DONE`）：原书漏填 `PCREASND`，且错误保留了 `PCULOQ = 20`（未检测时定量上限通常也置空）。
> - Row 9（未展示）：`PCELTM` 印成 `PT6H00M`，而 Row 10 印成 `PT6H`，同一时间点格式不一致（推荐统一简洁格式 `PT6H`）。
> - 若项目约定采用 SEND 式 `BLQ` 口径，Row 1 与 Row 3 的 `PCSTRESC` 可由 `<0.1`/`<2` 映射为 `BLQ`（须在 cSDRG 声明，详见 6.1）。

---

## 8. Spec 撰写与 SAS 编程派生实战手册

### 8.1 编写 PC Spec 的 5 项必检清单

1. **自定义 `PCTESTCD`/`PCTEST` 码表**：明确每个分析物（原型、各代谢物）与尿样特征的 8/40 字符命名、对应 `PCCAT` 与 `PCSPEC`。
2. **明确 BLQ 处理口径**：在 Spec `Methods` 和 Define-XML 中写清 `PCORRES` 保留原值、`PCSTRESC`（保留 `"<LLOQ"` 或按项目约定借鉴 SEND 写 `"BLQ"`）、`PCSTRESN` 置空、`PCLLOQ` 单位与 `PCSTRESU` 同步；若项目约定在 SDTM 存放统计插补值，再定义 `SUPPPC.PCCALCN`。
3. **锁定单位换算因子**：实验室原始单位 `mg/L` 和 `ug/L` 在本例分别等量映射为 PKUNIT 的 `ug/mL` 与 `ng/mL`。若统一到 `ng/mL`，前者数值乘 1000，后者不变，确保 `PCSTRESN` 与 `PCLLOQ`/`PCULOQ` 同步换算。
4. **对齐 `EX` 给出 `PCRFTDTC` 算法**：写清每个 `PCTPTREF` 对应的 `EX.EXSTDTC`（静脉输注研究明确是输注开始 EOI 还是结束时间作为零点）。
5. **规划 `PCGRPID` 与 `RELREC`**：若本项目有 `PP`，提前与 PK 科学家确认是否有被剔除点，决定 `PCGRPID` 的颗粒度。

### 8.2 SAS 关键派生参考代码（UTF-8 中文注释）

```sas
/* 假设 raw_pc 已读入生物分析传输文件并合并 ex_ref(PCRFTDTC) 与 dm(RFSTDTC) */
/* raw_blq 为实验室传输的 Y/N 定量限判定，raw_unit_ct 是 raw_unit 预先映射的 PKUNIT。
   相同量纲的别名先统一，结果和定量限一起换算。未知 BLQ 状态时保留原限定符。 */
data pc_step1;
    length PCTESTCD $8 PCTEST PCCAT PCSPEC PCMETHOD $40
           PCORRES PCSTRESC $200 PCORRESU PCSTRESU $20
           PCSTAT $8 PCREASND $200 PCELTM PCEVLINT $20;
    set raw_pc;
    _blq_flag=(upcase(strip(raw_blq))='Y');

    /* 1. 统一决定“是否执行单位换算”：避免 PCCAT 为空时数值乘 1000 却仍贴原单位 ug/mL（误差 1000 倍）！ */
    PCORRES  = strip(raw_res);
    PCORRESU = strip(raw_unit_ct); /* 已映射至 PKUNIT 精确大小写 */
    _conv_hit = 0;
    conv_factor = 1;
    if strip(PCORRESU)='ug/mL' then do; conv_factor=1000; _conv_hit=1; end;
    else if strip(PCORRESU)='pg/mL' then do; conv_factor=0.001; _conv_hit=1; end;
    else if strip(PCORRESU)='ng/mL' then _conv_hit=1;

    /* 当 PCCAT 为空（Perm）时，只要不是样本属性且命中浓度换算规则就同步换算数值与单位 */
    _do_conv = (upcase(strip(PCCAT)) ne 'SPECIMEN PROPERTY' and _conv_hit = 1);
    if _do_conv then PCSTRESU = 'ng/mL';
    else do;
        conv_factor = 1; /* 未换算单位时系数必须强制归 1，杜绝 2 ug/mL -> 2000 ug/mL！ */
        PCSTRESU = PCORRESU;
    end;

    /* 2. 处理结果三件套及低于/高于定量限（按项目约定选择 BLQ 或保留 <LLOQ） */
    if missing(PCORRES) and upcase(strip(raw_stat)) = 'NOT DONE' then do;
        PCSTAT   = 'NOT DONE';
        PCREASND = strip(raw_reasnd);
        call missing(PCSTRESC, PCSTRESN, PCSTRESU, PCLLOQ, PCULOQ);
    end;
    else if upcase(strip(PCORRES)) in ('BLQ','BQL')
            or (substr(PCORRES, 1, 1) = '<' and _blq_flag = 1) then do;
        PCSTRESC = 'BLQ';              /* 项目约定借鉴 SEND 口径时填 BLQ；否则保留原限定符表达式 */
        PCSTRESN = .;                  /* 严禁填 0 或 LLOQ/2 */
        PCLLOQ   = raw_lloq * conv_factor;
        PCULOQ   = raw_uloq * conv_factor;
    end;
    else if prxmatch('/^(<=|>=|<|>)\s*-?\d+(\.\d+)?$/', strip(PCORRES)) then do;
        /* 通用带比较符（<、<=、>、>=）定量限结果：拆分符号与数值，按同一 conv_factor 换算 */
        _op = prxchange('s/^(<=|>=|<|>).*$/$1/', 1, strip(PCORRES));
        _lim_val = input(strip(prxchange('s/^(<=|>=|<|>)\s*//', 1, strip(PCORRES))), ?? best32.);
        if not missing(_lim_val) then
            PCSTRESC = cats(_op, strip(put(_lim_val * conv_factor, best32.)));
        else
            PCSTRESC = strip(PCORRES);
        PCSTRESN = .;
        PCLLOQ   = raw_lloq * conv_factor;
        PCULOQ   = raw_uloq * conv_factor;
    end;
    else do;
        num_val = input(PCORRES, ?? best32.);
        if not missing(num_val) then do;
            PCSTRESN = num_val * conv_factor;
            PCSTRESC = strip(put(PCSTRESN, best32.));
            PCLLOQ   = raw_lloq * conv_factor;
            PCULOQ   = raw_uloq * conv_factor;
        end;
        else do;
            call missing(PCSTRESN);
            PCSTRESC = strip(PCORRES);
        end;
    end;

    /* 3. 计算研究日 PCDY（无第 0 天） */
    if index(strip(PCDTC), '/') = 0 and prxmatch('/^\d{4}-\d{2}-\d{2}(T\d{2}(:\d{2}(:\d{2}(\.\d+)?)?)?(Z|[+-]\d{2}:\d{2})?)?$/', strip(PCDTC)) and index(strip(RFSTDTC), '/') = 0 and prxmatch('/^\d{4}-\d{2}-\d{2}(T\d{2}(:\d{2}(:\d{2}(\.\d+)?)?)?(Z|[+-]\d{2}:\d{2})?)?$/', strip(RFSTDTC)) then do;
        _pcdt = input(substr(strip(PCDTC), 1, 10), ?? yymmdd10.);
        _rfdt = input(substr(strip(RFSTDTC), 1, 10), ?? yymmdd10.);
        if nmiss(_pcdt, _rfdt) = 0 then
            PCDY = (_pcdt - _rfdt) + (_pcdt >= _rfdt);
    end;
run;
```

---

## 9. 与其他域的跨表一致性勾稽矩阵

| 对照域 | 关联键 | 必须满足的一致性规则 |
|---|---|---|
| [[DM_人口学]] | `STUDYID`, `USUBJID` | PC 中所有 `USUBJID` 必须在 `DM` 中存在；`PCDY`/`PCENDY` 基于 `DM.RFSTDTC` |
| [[EX_暴露]] | `USUBJID`, `PCRFTDTC` ↔ `EXSTDTC` | 多剂量/单剂量 curves 的 `PCRFTDTC` 通常精确等于对应给药的 `EX.EXSTDTC`（若用输注结束时间 `EXENDTC` 作为零点须在 Define/cSDRG 写明） |
| [[PP_药代动力学参数]] | `USUBJID`, `PCTEST`=`PPCAT`, `PCRFTDTC`=`PPRFTDTC`, `PCTPTREF`=`PPTPTREF` | 每条 PP 参数必须能回溯到对应的 PC 浓度曲线；若需显式指明剔除点，通过 `RELREC`（`PCGRPID`/`PCSEQ` ↔ `PPGRPID`/`PPSEQ`）关联 |
| [[SV_受试者访视]] / [[TV_试验访视]] | `USUBJID`, `VISITNUM`, `VISIT` | 计划访视编号/名称须与 `TV`/`SV` 对齐 |
| [[SE_受试者元素]] | `USUBJID`, `PCDTC` 落入 `[SESTDTC, SEENDTC]` | `EPOCH` 与 `TAETORD` 须与受试者实际所处 Element 一致 |
| [[BE_生物样本事件]] / [[BS_生物样本发现]] / [[RELSPEC_相关样本_v3.4]] | `USUBJID`, `PCREFID` | 若研究使用生物样本追踪域，采血条码/分装母子样本 ID 须与 `PCREFID` 联动 |
| [[SUPP_补充限定]]（`SUPPPC`） | `IDVAR="PCSEQ"`, `IDVARVAL` | 若项目约定在 SDTM 记录 BLQ 统计插补值（如 `PCCALCN`，注：FDA TCG §4.1.3 为 SEND 口径）、稀释倍数、批号等可放 `SUPPPC`，`IDVARVAL` 须能在 `PC.PCSEQ` 中找到 |
| [[LB_实验室检查]] / [[IS_免疫原性样本评估]] | — | 数据边界互斥：常规临床化验放 `LB`、ADA/NAb 放 `IS`，不重复提交 |

---

## 10. 常见错误清单 + Pinnacle 21 核查对照与 cSDRG 模板

**个体与混合样本共同提交**　按主体或 POOLID、分析物、给药参照点、时点区分记录。混合样本的成员由 POOLDEF 指向 DM。个体 PP 的 CMAX 只从该人的定量浓度计算，排除池记录和带比较符的结果。ABC-001 的两人峰值为 5 和 3，池的同一时点结果为 4。用 RELREC 分别把每人的 PPSEQ 与其 PCSEQ 关联。



> **池记录**　IG 3.4 第 267 页 PC 表将 USUBJID 列为 Req。第 16 页 §2.7 允许适用时使用 POOLID 并要求提交 POOLDEF，第 269 页 PC 假设 3 允许追加标识符。第 438 页关于 USUBJID 与 POOLID 的互斥说明属于 RELSUB，不能当作 PC 的明文豁免。PC.POOLID 有值且 USUBJID 为空时，FDA 2508.1 可同时报告 SD0002 和 SD1076。核对池定义、成员所在 DM 及模型适用性。在 Define 中说明 POOLID 及聚合粒度，不要把任一成员的 USUBJID 复制到池结果。

### 10.1 高频错误快速自查表

| 编号 | 常见错误 | 正确做法 |
|---|---|---|
| 1 | 把 `AUC`/`CMAX`/`TMAX` 写进 `PC` | 移入 [[PP_药代动力学参数]] |
| 2 | `PCSTRESC` 与 `PCSTRESN` 口径混淆，或把 `PCSTRESN` 填成 `0`/`LLOQ/2` | `PCSTRESN` 留空；`PCSTRESC` 可保留 `"<LLOQ"` 或按项目约定借鉴 SEND 口径填 `"BLQ"`（需在 cSDRG 声明），插补值可按约定放 `SUPPPC.PCCALCN` 或 ADaM |
| 3 | `PCLLOQ` 单位沿用 `PCORRESU` 而未同步换算成 `PCSTRESU` | `PCLLOQ`/`PCULOQ` 必须与 `PCSTRESU` 同一量纲 |
| 4 | `PCTESTCD` 超 8 字符或含空格/连字符（如 `DRUG-A`） | 仅限大写字母、数字、下划线，≤8 字符且非数字开头 |
| 5 | 多周期曲线共用同一个 `PCTPTREF` | Day 1 与 Day 11 用不同 `PCTPTREF`（如 `Day 1 Dose` vs `Day 11 Dose`） |
| 6 | `PCELTM` 填了实际经过时间或钟点时间 | `PCELTM` 是**计划** ISO 8601 duration（如 `-PT15M`、`PT6H`） |
| 7 | `PCSTAT="NOT DONE"` 但保留了 `PCORRES` 或 `PCULOQ` | 状态与结果互斥，未做时结果与定量限置空 |
| 8 | `PCNAM` 为空 | 在 PC 中 `PCNAM` 的 Core 为 **Exp**，外部实验室检测必填 |
| 9 | 尿液 `VOLUME`/`PH` 未标注 `PCCAT="SPECIMEN PROPERTY"` | 明确与 `ANALYTE` 区分，防止下游 PK 脚本误当药物浓度 |

### 10.2 高频 Pinnacle 21（SDTMIG 3.4）核查提示与 cSDRG 说明模板

| 检查点（编号与级别以目标 P21 规则库为准） | 触发原因 | cSDRG / 修复处理 |
|---|---|---|
| 标准单位 `PCSTRESU` 缺失 | `PCSTRESN` 有值但 `PCSTRESU` 为空 | 先核对检项是否有单位及换算规则。原始单位 `PCORRESU` 单独检查。 |
| `PCNAM` / `PCLLOQ` 为空 | `Exp` 变量整列或部分为空 | 生物分析记录必填；`VOLUME`/`PH` 无定量限可在 cSDRG 注明“样本属性无 `PCLLOQ`” |
| 主键唯一性检查点（默认键重复；具体规则号以目标 P21 规则库为准） | 同一受试者同访视同 `PCTPTNUM` 存在血浆与尿液两条记录 | Primary Keys 未含 `PCSPEC` 属 IG 定义限制，确认业务键 `...+PCSPEC` 唯一并在 cSDRG 说明 |
| `CT2002`（非 CT 值） | `PCORRESU`/`PCSTRESU`/`PCSPEC` 大小写或拼写不在锁定的 NCI CT 中 | 核对 [PC_PP_CodeLists_IG34.csv](../11_Spec模板库/PC_PP_CodeLists_IG34.csv) 精确大小写（如 `ng/mL` 而非 `NG/ML`） |
| `PCELTM` 格式 | 未使用 ISO 8601 duration | 修正为 `-PT15M`、`PT1H30M`、`PT6H` |

> [!note] cSDRG 关于 `BLQ` 的说明模板（按项目实际约定调整）
> *"Records with concentrations below the lower limit of quantitation (LLOQ) are retained with the original bioanalytical result in `PCORRES`, standardized as `'BLQ'` in `PCSTRESC` (following study-specific convention; note that FDA TCG §4.1.3 addresses SEND), left null in `PCSTRESN`, and accompanied by numeric `PCLLOQ` in `PCSTRESU` units. If numeric values used solely for summary concentration statistics are submitted in `SUPPPC` (`QNAM='PCCALCN'`), document the imputation rule explicitly here."*

---

## 11. SDTMIG v3.4 vs v3.3 差异清单

| 维度 | SDTMIG v3.3 | SDTMIG v3.4 | 实际影响 |
|---|---|---|---|
| 章节位置 | Section 6.3 独立列出 | 归入 **Section 6.3.5.9.1**（`Specimen-based Findings Domains` 下属 Pharmacokinetics） | 与 `PP` 组成 PK 域对，新增 Section 6.3.5.1 通用规范 |
| 变量数与 Core | 41 个标准变量 | **41 个标准变量**（无新增/删除）；`PCSTRESN`/`PCNAM`/`PCLLOQ` 仍为 **Exp**，`PCULOQ` 为 **Perm** | 结构稳定，从 v3.3 升级无需增删列 |
| ISO 格式列粒度 | 统写 `ISO 8601` | 细化为 `ISO 8601 datetime or interval` / `ISO 8601 duration` / `ISO 8601 duration or interval` | 对齐 SDTM v2.0 与 Define-XML v2.1 |
| 通用可借用变量 | — | Section 6.3.5.1 明确列示 `--LLOD`、`--LOBXFL` 等通用样本发现类变量 | 若项目需记录 `PCSPCUFL`/`PCLLOD`，须在 Define-XML 声明 |
| 配套关联域 | `RELREC` | 除 `RELREC` 外，可与 v3.4 新增的 [[BE_生物样本事件]]、[[BS_生物样本发现]]、[[RELSPEC_相关样本_v3.4]] 联动 | 涉及样本追踪的研究可按 `PCREFID` 打通 |

---

## 12. 原文页码速查与进阶自测题

### 12.1 原文页码速查（`SDTMIG_v3.4.pdf`）

| 内容模块 | PDF 页码 |
|---|---|
| Section 6.3.5.1 Generic Specimen-based Lab Findings Specification | p.194–196 |
| Section 6.3.5.9.1 `PC` Description & 41-Variable Specification | p.267–269 |
| `PC` Assumptions (1–3) | p.269 |
| `PC` Example 1（Day 1 & Day 11 血浆/尿液、原型/代谢物、样本属性） | p.270–271 |
| Section 6.3.5.9.3 Relating PP Records to PC Records（`RELREC` 4 种方法） | p.275–284 |
| Appendix E Revision History（6.3.5 分组新增说明） | p.456 |

### 12.2 进阶自测题（7 题，点击展开答案）

> [!question]- 1. `PC` 的 `PCSTRESN`、`PCNAM`、`PCLLOQ`、`PCULOQ` 四个变量的 Core 分别是什么？
> **答案**：`PCSTRESN` = **Exp**、`PCNAM` = **Exp**、`PCLLOQ` = **Exp**、`PCULOQ` = **Perm**。前三者极易被其他 Findings 域的通用模板误标为 Perm，写 Define-XML 时务必核对。

> [!question]- 2. 实验室报告某血浆样本浓度为 `"<0.5"`（单位 `ng/mL`），若项目约定按限定符保留原结果或借鉴 SEND 的 BLQ 表达，且已确认定量下限为 0.5 ng/mL，`PCORRES`、`PCSTRESC`、`PCSTRESN`、`PCSTRESU`、`PCLLOQ` 应该怎么填？若用于均值汇总按 `0` 插补，放哪里？
> **答案**：`PCORRES="<0.5"`、`PCSTRESN` **留空**、`PCSTRESU="ng/mL"`、`PCLLOQ=0.5`（数值型）；`PCSTRESC` 可保留 `"<0.5"` 或按项目约定借鉴 SEND 口径填 `"BLQ"`（并在 cSDRG 说明）。注：FDA TCG §4.1.3 中关于 `BLQ`/`SUPPPC.PCCALCN` 的条款位于 SEND 非临床部分，临床项目仅在事先约定需要复算时才提交 `SUPPPC.PCCALCN`。

> [!question]- 3. 为什么给药前 15 分钟采血的 `PCELTM` 必须写成 `-PT15M` 而不是 `07:45` 或 `15 min`？
> **答案**：`PCELTM` 是相对 `PCTPTREF` 的**计划经过时长**，规范要求使用 **ISO 8601 duration** 格式，负号表示发生在参考零点之前；钟点时间不属于 duration。

> [!question]- 4. 某受试者 Day 1 和 Day 11 都有 `0H`、`1H`、`6H`、`24H` 采样，如果不区分 `PCTPTREF` 会出现什么问题？
> **答案**：同一 `STUDYID + USUBJID + PCTESTCD + PCSPEC` 下 `PCTPTNUM` 会冲突，且如果同一访视合并采集会直接触发主键重复（数据检查点，具体规则号以目标 P21 规则库为准）；下游 `PP` 也无法区分这两条独立的药时曲线。

> [!question]- 5. 尿液收集的 0–6 h 区间样本（实际 `08:00` 到 `14:03`），`PCTPT` 标为 `6H`，请问 `PCELTM` 和 `PCEVLINT` 分别填什么？
> **答案**：`PCELTM="PT6H"`（零点至收集区间**终点**的计划经过时间）；`PCEVLINT="-PT6H"`（相对 `PCTPT` 回溯的计划采集区间）。实际区间 6 h 3 min 由 `PCENDTC - PCDTC` 计算。

> [!question]- 6. `PCSPCUFL`（样本可用性标志）是 `PC` 41 个标准规范表里的变量吗？如果项目要使用，要注意什么？
> **答案**：**不是**。它不在 IG 3.4 的 `PC` 41 变量标准规范表中，而是从 SDTM v2.0 Findings 通用观察类（类似 `LBSPCUFL`/`ISSPCUFL`）按需借用；使用时**样本不可用填 `"N"`，可用必须为空（严禁填 `"Y"`）**，并须在 Define-XML 中明确声明来源与定义。

> [!question]- 7. 尿液样本测得的 `VOLUME = 574 mL` 和 `PH = 5.5` 应该放 `LB` 还是 `PC`？`PCCAT` 填什么？
> **答案**：作为 PK 尿排泄计算（如尿药排泄量 `Ae`）配套收集的样本特征，应放 `PC`，`PCCAT="SPECIMEN PROPERTY"`，并与同管尿液药物浓度共享 `PCREFID` 和采样区间时间 `PCDTC`/`PCENDTC`。

---

## 相关笔记

- [[00_SDTM教程总索引]]
- [[PP_药代动力学参数]]
- [[EX_暴露]]
- [[LB_实验室检查]]
- [[IS_免疫原性样本评估]]
- [[BE_生物样本事件]]
- [[BS_生物样本发现]]
- [[RELSPEC_相关样本_v3.4]]
- [[RELREC_记录关系]]
- [[SUPP_补充限定]]
- [[06_日期时间与ISO8601]]
- [[07_受控术语与编码]]
- [[09_DefineXML与Pinnacle21]]
- [[10_版本差异_v3.3与v3.4]]
