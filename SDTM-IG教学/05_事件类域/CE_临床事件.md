---
title: CE 临床事件（Clinical Events）
tags:
  - SDTM
  - SDTMIG34
  - 事件类
  - CE
  - Spec参考
category: 事件类域
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
related:
  - "[[00_SDTM教程总索引]]"
  - "[[AE_不良事件]]"
  - "[[MH_病史]]"
  - "[[DS_处置]]"
  - "[[HO_医疗接触]]"
  - "[[PR_操作与程序]]"
  - "[[FA_发现类About总论]]"
  - "[[SUPP_补充限定]]"
  - "[[RELREC_记录关系]]"
created: 2026-12-06
updated: 2026-12-20
---

# CE 临床事件（Clinical Events）

> [!summary] 定位：写 CE Spec 的单点参考手册（无需再翻 IG 3.4）
> - CE 收录**“方案定义有临床意义、但不归类为不良事件（AE）的临床事件”**——如所研究疾病本身的症状、疗效终点事件、疫苗试验的特定体征/症状、研究期发生的非 AE 骨折事件等。
> - **v3.4 三大重要变化**：① **新增 `CETOXGR`**（`Perm`，标准毒性分级，数值量表只填数字如 `"2"`）；② **新增 Example 3 骨折事件**（旧版放在 `FA` Example 4，现迁至 `MH + CE + PR + RELREC`）；③ 修订 Examples 1 与 2 提升清晰度。
> - 本文档完整收录 **SDTMIG v3.4 Section 6.2.3（PDF 第 148–155 页）** 及 Appendix E（p.455）的全部元数据、**32 个标准变量逐字规范**、**6 条 Assumptions**、**3 个官方完整示例 + `CETOXGR` 补充示例**、**Spec/SAS 实战与 P21/cSDRG 核查对照**。
> - Excel 可直接复制粘贴的 Spec 模板：[CE_Variables_IG34.csv](../11_Spec模板库/CE_Variables_IG34.csv)（32 标准变量 + 4 常用合法追加 Events 变量，UTF-8 with BOM）。

分类：事件类域 ｜ 总索引：[[00_SDTM教程总索引]] ｜ 相关：[[AE_不良事件]]、[[MH_病史]]、[[DS_处置]]、[[HO_医疗接触]]、[[PR_操作与程序]]、[[FA_发现类About总论]]、[[SUPP_补充限定]]、[[RELREC_记录关系]]

---

## 1. CE 定位与边界（CE vs AE / MH / FA 精确分工）

**核心判准**：CE 与 AE 的分界**不是“轻 vs 重”，而是方案与监管沟通定义的“是否作为不良事件报告”**。

| 场景 / 临床概念 | 判定依据 | 正确归属域 |
|---|---|---|
| 应报告的安全性不良事件（含轻/中/重/SAE） | 方案要求作为 AE 收集 | **[[AE_不良事件]]** |
| 所研究疾病自身的发作症状（如偏头痛试验中的偏头痛发作、相关征集性体征） | 方案明确“不作为 AE 报告” | **`CE`** |
| 疗效终点事件（如卒中预防试验中的 TIA、卒中、死亡判定） | 作为疗效终点收集追踪 | **`CE`**（注意：致死事件仍须入 `AE`，死亡退出原因须入 `DS`） |
| 疫苗试验中被界定为“体征/症状”的特定事件 | 若属严重事件，须补充 `--SER` 等 9 个严重性变量 | **`CE`** |
| **入组前**已存在的既往疾病或事件（如 Ex3 中入组前 5 年的骨折） | 发生于入组前（基线前） | **[[MH_病史]]** |
| **入组后/研究期**发生的非 AE 临床事件（如 Ex3 中研究期骨折及其并发症） | 发生于研究期，非 AE | **`CE`** |
| 骨折等事件的治疗措施（打石膏、牵引、手术） | 干预/操作程序 | **[[PR_操作与程序]]**（用 `RELREC` 关联 `MH`/`CE`） |
| 住院、急诊、门诊等医疗接触本身 | 医疗机构接触记录 | **[[HO_医疗接触]]** |
| 仅对某事件/干预的“属性或发现”（非独立事件本身） | 符合 Section 6.4.1 FA 判定标准 | **[[FA_发现类About总论]]**（如无症状体征性质/范围） |

> [!danger] 严禁把应报告的 AE 塞进 CE（Assumption 1 & 3）
> 1. CE 绝不能用来“分流”或“隐藏”本应报告的不良事件。
> 2. **慎用自由填写栏（`Other, Specify`）**：若 CE CRF 上设置了 `Other, Specify`，必须经过**人工医学审阅**，确保没有任何手写事件按方案标准本应报告为 AE。

---

## 2. 数据集级元数据与物理结构（Datasets Spec 直接抄）

### 2.1 `Datasets` 表标准元数据

| 元数据属性 | 标准取值 | 备注 |
|---|---|---|
| Dataset Name | `CE` | 域缩写大写 |
| Filename | `ce.xpt` | SAS Transport V5 文件名小写 |
| Dataset Label | `Clinical Events` | ≤40 字符 |
| Class | `EVENTS` | 事件类域（General Observation Class） |
| Structure | `One record per event per subject` | 每个受试者的每个临床事件一行 |
| Purpose | `Tabulation` | 制表数据集 |
| Repeating | `Yes` | 同一受试者可有多条事件（如多次发作） |
| IsReferenceData | `No` | 受试者级事件数据 |
| Primary Keys | `STUDYID`, `USUBJID`, `CETERM`, `CESTDTC` | 取自 Section 3.2.1 |
| 配套数据集 | `SUPPCE`（如 `CECAUSE`、`CECPLIND`）、`RELREC`（如关联 `PR`/`AE`） | 按需提交 |
| 标准变量总数 | **32 个** | **Req 5 / Exp 0 / Perm 27**；**Char 27 / Num 5**（`CESEQ`, `TAETORD`, `CEDY`, `CESTDY`, `CEENDY` 为 Num） |

> [!note] CE 基于 Events 通用观察类（Assumption 4 & 6）
> 规范表虽列出 **32 个**变量，但 CE **允许添加任意 Identifier 变量**，且**可使用 Events 类的任意其他变量**（包括 `AE` 规范表里的变量，如 Example 3 的 `CELOC`、`CELAT`、`CECONTRT`，以及疫苗试验 Assumption 1b 要求的 `--SER`、`--SCAN`、`--SCONG`、`--SDTH`、`--SHOSP`、`--SDISAB`、`--SLIFE`、`--SOD`、`--SMIE`）。

---

## 3. 官方物理顺序 32 变量逐字规范表（Variables Spec 直接抄）

> 写 Excel Spec 想整列复制粘贴？直接打开：[CE_Variables_IG34.csv](../11_Spec模板库/CE_Variables_IG34.csv)（含 32 标准变量 + 4 常用合法追加 Events 变量，UTF-8 with BOM）。

### 3.1 功能分组速记导航（4 组共 32 个）

| 分组 | 包含变量 | 数量 |
|---|---|---:|
| ① 标识类（Identifier） | `STUDYID`、`DOMAIN`、`USUBJID`、`CESEQ`、`CEGRPID`、`CEREFID`、`CESPID` | 7 |
| ② 主题、编码与分组 | `CETERM`、`CEDECOD`、`CECAT`、`CESCAT`、`CEPRESP` | 5 |
| ③ 记录限定（Record Qualifier） | `CEOCCUR`、`CESTAT`、`CEREASND`、`CEBODSYS`、`CESEV`、`CETOXGR` | 6 |
| ④ 时间类（Timing） | `TAETORD`、`EPOCH`、`CEDTC`、`CESTDTC`、`CEENDTC`、`CEDY`、`CESTDY`、`CEENDY`、`CESTRF`、`CEENRF`、`CESTRTPT`、`CESTTPT`、`CEENRTPT`、`CEENTPT` | 14 |

### 3.2 官方物理顺序 32 变量逐字规范表

> 表中 Origin 为可能的数据来源或处理方式。按实际采集与派生流程选择。Define-XML 2.1 分开记录 Type 和适用的 Source，例如供应商采集的数据用 `Type="Collected"`、`Source="Vendor"`，不直接照抄含斜杠的简写。

| # | Variable Name | 官方 Variable Label | Type | CT / Codelist / Format¹ | Role | Core | Spec 常用 Origin | 中文释义与 CDISC Notes 完整细则 |
|---:|---|---|---|---|---|---|---|---|
| 1 | `STUDYID` | Study Identifier | Char | — | Identifier | **Req** | Protocol | 研究唯一编号；全库所有域取值必须完全一致。 |
| 2 | `DOMAIN` | Domain Abbreviation | Char | `CE` | Identifier | **Req** | Assigned | 域两字符缩写，固定填 `"CE"`。 |
| 3 | `USUBJID` | Unique Subject Identifier | Char | — | Identifier | **Req** | Derived | 跨该产品所有研究及申报的全局唯一受试者编号；须存在于 `DM.USUBJID`。 |
| 4 | `CESEQ` | Sequence Number | **Num** | — | Identifier | **Req** | Derived | 受试者内唯一记录序号，可为任意有效数字。 |
| 5 | `CEGRPID` | Group ID | Char | — | Identifier | Perm | Derived / Assigned | 将同一受试者在本域内的一组相关记录串联在一起（如 Ex3 骨折与并发症）。 |
| 6 | `CEREFID` | Reference ID | Char | — | Identifier | Perm | CRF / Vendor | 内部或外部参考编号（如实验室标本 ID、ECG 波形或医学影像 UUID）。 |
| 7 | `CESPID` | Sponsor-Defined Identifier | Char | — | Identifier | Perm | CRF / Assigned | 申办方自定义标识符（如 Ex3 中 `CE1`/`CE2`/`CE3`）。 |
| 8 | `CETERM` | Reported Term for the Clinical Event | Char | — | **Topic** | **Req** | CRF | 医学状况或临床事件的报告术语，通常预印于 CRF。 |
| 9 | `CEDECOD` | Dictionary-Derived Term | Char | `*` | Synonym Qualifier | Perm | Derived / Assigned | 临床事件的受控术语/词典派生术语。须在 Define-XML 用 `external codelist` 声明词典名称与版本。 |
| 10 | `CECAT` | Category for the Clinical Event | Char | `*` | Grouping Qualifier | Perm | Assigned | 用于定义一组相关记录的大类。 |
| 11 | `CESCAT` | Subcategory for the Clinical Event | Char | `*` | Grouping Qualifier | Perm | Assigned | 对状况或事件的进一步细分类别。 |
| 12 | `CEPRESP` | Clinical Event Pre-specified | Char | `(NY)` | **Variable Qualifier** | Perm | Assigned | 标识 `CETERM` 事件是否预先设定。预设事件填 `"Y"`；自发报告事件留空。 |
| 13 | `CEOCCUR` | Clinical Event Occurrence | Char | `(NY)` | Record Qualifier | Perm | CRF | 用于征集特定事件是否发生。自发报告事件留空。 |
| 14 | `CESTAT` | Completion Status | Char | `(ND)` | Record Qualifier | Perm | CRF | 指示预设清单中的问题未被回答（取值 `"NOT DONE"` 或空）。 |
| 15 | `CEREASND` | Reason Clinical Event Not Collected | Char | — | Record Qualifier | Perm | CRF | 描述未收集临床事件数据的原因，与 `CESTAT="NOT DONE"` 配套使用。 |
| 16 | `CEBODSYS` | Body System or Organ Class | Char | `*` | Record Qualifier | Perm | Derived / Assigned | 词典派生的系统器官分类（SOC，如 MedDRA）。多轴词典下填申办方分析汇总表使用的 SOC（未必是主 SOC）。 |
| 17 | `CESEV` | Severity/Intensity | Char | `(SEVRS)` | Record Qualifier | Perm | CRF | 事件的严重程度或强度。示例：`"MILD"`, `"MODERATE"`, `"SEVERE"`。 |
| 18 | `CETOXGR` | Standard Toxicity Grade | Char | `*` | Record Qualifier | Perm | CRF | **v3.4 新增**。按标准毒性分级表（如 CTCAE v3.0/v5.0）评定的毒性等级。须在元数据中声明量表名称与版本；**若为数值量表，仅填数字（如 `"2"`，不要填 `"Grade 2"`）**。 |
| 19 | `TAETORD` | Planned Order of Element within Arm | **Num** | — | **Timing** | Perm | Derived | 临床事件开始所在元素在试验臂内的计划顺序号。 |
| 20 | `EPOCH` | Epoch | Char | `(EPOCH)` | **Timing** | Perm | Derived | 与临床事件开始日期时间关联的试验阶段。 |
| 21 | `CEDTC` | Date/Time of Event Collection | Char | `ISO 8601 datetime or interval` | **Timing** | Perm | CRF | 临床事件观测信息的收集日期时间（ISO 8601）。 |
| 22 | `CESTDTC` | Start Date/Time of Clinical Event | Char | `ISO 8601 datetime or interval` | **Timing** | Perm | CRF | 临床事件开始日期时间（ISO 8601，允许部分日期）。 |
| 23 | `CEENDTC` | End Date/Time of Clinical Event | Char | `ISO 8601 datetime or interval` | **Timing** | Perm | CRF | 临床事件结束日期时间（ISO 8601）。 |
| 24 | `CEDY` | Study Day of Event Collection | **Num** | — | **Timing** | Perm | Derived | 收集日相对 `DM.RFSTDTC` 的整数研究日（全库公式须一致，无第 0 天）。 |
| 25 | `CESTDY` | Study Day of Start of Event | **Num** | — | **Timing** | Perm | Derived | 开始日相对 `DM.RFSTDTC` 的实际整数研究日（无第 0 天）。 |
| 26 | `CEENDY` | Study Day of End of Event | **Num** | — | **Timing** | Perm | Derived | 结束日相对 `DM.RFSTDTC` 的实际整数研究日（无第 0 天）。 |
| 27 | `CESTRF` | Start Relative to Reference Period | Char | `(STENRF)` | **Timing** | Perm | CRF / Derived | 开始相对研究参考期（`DM.RFSTDTC`–`RFENDTC`）的位置；见 Section 4.4.7。 |
| 28 | `CEENRF` | End Relative to Reference Period | Char | `(STENRF)` | **Timing** | Perm | CRF / Derived | 结束相对研究参考期的位置；见 Section 4.4.7。 |
| 29 | `CESTRTPT` | Start Relative to Reference Time Point | Char | `(STENRF)` | **Timing** | Perm | CRF / Derived | 开始相对 `CESTTPT` 指定参考时间点的前后位置；见 Section 4.4.7。 |
| 30 | `CESTTPT` | Start Reference Time Point | Char | — | **Timing** | Perm | CRF / Assigned | `CESTRTPT` 指向的参考时间点（如 `"2003-12-15"`, `"VISIT 1"`）。 |
| 31 | `CEENRTPT` | End Relative to Reference Time Point | Char | `(STENRF)` | **Timing** | Perm | CRF / Derived | 结束相对 `CEENTPT` 指定参考时间点的前后位置；见 Section 4.4.7。 |
| 32 | `CEENTPT` | End Reference Time Point | Char | — | **Timing** | Perm | CRF / Assigned | `CEENRTPT` 指向的参考时间点（如 `"2003-12-25"`, `"VISIT 2"`）。 |

> **IG 原文表注说明**：
> - ¹ `*` 表示可能受控术语约束；`(CODELIST)` 表示直接绑定 CDISC/NCI 官方代码表（注：v3.4 规范表中 `CESEV` 明确标注为 **`(SEVRS)`**）。

### 3.3 常见合法追加的 Events 类借用变量

| 变量 | Label | Type | CT | Core（若使用） | 典型使用依据 |
|---|---|---|---|---|---|
| `CELOC` | Location of Event | Char | `(LOC)` | Perm | **Example 3**：骨折部位（如 `HUMERUS`, `FIBULA`） |
| `CELAT` | Laterality | Char | `(LAT)` | Perm | **Example 3**：骨折侧别（如 `RIGHT`, `LEFT`） |
| `CECONTRT` | Concomitant or Additional Trtmnt Given | Char | `(NY)` | Perm | **Example 3**：是否接受治疗措施（借用 `AECONTRT`） |
| `CESER` 及 8 项严重性标志 | Serious Event 等 | Char | `(NY)` | **Req（若涉及严重事件）** | **Assumption 1b**：疫苗试验中严重体征/症状纳入 CE 时必填（`--SCAN`, `--SCONG`, `--SDTH`, `--SHOSP`, `--SDISAB`, `--SLIFE`, `--SOD`, `--SMIE`） |

---

## 4. 固定受控术语（CT）与 `SUPPCE` 常用清单

| 对应变量 | Codelist Name | 典型 Submission Value / 说明 |
|---|---|---|
| `DOMAIN` | `DOMAIN` | 固定填 `CE` |
| `CEPRESP` | `(NY)` | 仅取 `"Y"` 或空（预设填 `Y`，自发留空） |
| `CEOCCUR` | `(NY)` | `"Y"`、`"N"` 或空（自发与 `NOT DONE` 均留空） |
| `CESTAT` | `(ND)` | 仅取 `"NOT DONE"` 或空 |
| `CESEV` | `(SEVRS)` | `"MILD"`, `"MODERATE"`, `"SEVERE"` |
| `CETOXGR` | `*`（外部量表如 CTCAE） | 数值量表**只填数字字符**（`"1"`, `"2"`, `"3"`, `"4"`, `"5"`），不要填 `"Grade 2"` |
| `EPOCH` | `(EPOCH)` | 如 `SCREENING`, `TREATMENT`, `FOLLOW-UP` |
| `CESTRF` / `CEENRF` / `CESTRTPT` / `CEENRTPT` | `(STENRF)` | 相对时间关系（非全部代码值适用，见 Section 4.4.7） |
| `CEDECOD` / `CEBODSYS` | 外部词典（如 MedDRA） | Define-XML 声明 External Codelist 与版本号 |

**官方示例 `SUPPCE` 补充限定词（Example 3）**：
- `IDVAR = CESEQ`，`QNAM = CECAUSE`，`QLABEL = Cause of Event`，`QVAL = FALL` / `OTHER TRAUMA`
- `IDVAR = CESEQ`，`QNAM = CECPLIND`，`QLABEL = Complications Indicator`，`QVAL = Y` / `N`

---

## 5. IG 3.4 官方 6 条 Assumptions 逐条全量精讲（PDF p.150–151）

| 编号 | 主题 | 官方规则核心内容与 Spec 落地要求 |
|---|---|---|
| **1** | CE 与 AE 的审慎区分 | 须参考监管指南或咨询监管审评部门确定哪些事件归 CE、哪些归 AE。方案界定为不属 AE 的临床关注事件反映在 CE 中。 |
| **1a** | 疾病症状 | 如偏头痛研究中的偏头痛发作或伴随体征/症状，方案规定不作 AE 报告时放 CE。 |
| **1b** | 疫苗试验严重性变量 | 疫苗试验中某些 AE 可能被视作体征/症状放 CE；若任一事件属严重，**必须在 CE 中补充 `--SER` 及全部 8 个严重性标志**（`--SCAN`, `--SCONG`, `--SDTH`, `--SHOSP`, `--SDISAB`, `--SLIFE`, `--SOD`, `--SMIE`）。 |
| **1c** | 疗效终点事件 | 如缺血性卒中预防研究中的 TIA、卒中、死亡可放 CE 评估终点标准；但导致死亡的事件本身须报 `AE`，死亡亦须作为退出原因报 `DS`。 |
| **2** | `CEPRESP`/`CEOCCUR`/`CESTAT` 四象限 | 见下方第 6 节标准判定表。 |
| **3** | 慎用自由填写栏 | 在 CE CRF 上设置手写（write-in）事件须格外谨慎；申办方必须确保所有不良事件均记录在 `AE` 域。 |
| **4** | 允许追加 Identifier | 任何 Identifier 变量均可添加至 CE 域。 |
| **5a–5b** | 时间与相对时间变量 | `"Prior"`/`"Ongoing"` 评估很常见：相对参考期（`DM.RFSTDTC`/`RFENDTC`）用 `CESTRF`/`CEENRF`；相对其他特定日期用 `CESTRTPT`+`CESTTPT`、`CEENRTPT`+`CEENTPT`；适当时可添加其他 Timing 变量。 |
| **6** | 借用 Events 类变量 | CE 基于 Events 通用观察类，可使用 Events 类中的任意变量（**包括 `AE` 规范表中的变量**）。 |

---

## 6. 易混变量与 `CEPRESP`/`CEOCCUR`/`CESTAT` 四象限

### 6.1 官方 Assumption 2 判定表（写 Spec 必抄）

| 业务情形（Situation） | `CEPRESP` | `CEOCCUR` | `CESTAT` | `CESTDTC`/`CEENDTC`/`CESEV` |
|---|---|---|---|---|
| 自发报告事件发生（含 `Other, Specify`） | *(空)* | *(空)* | *(空)* | 按实际收集填写 |
| 预设事件**发生** | `Y` | `Y` | *(空)* | 按实际收集填写 |
| 预设事件**未发生** | `Y` | `N` | *(空)* | **留空**（无事件故无日期/严重程度） |
| 预设事件**未询问/无回答** | `Y` | *(空)* | `NOT DONE` | 留空；原因放 `CEREASND` |

### 6.2 易混变量辨析

- **`CESEV` vs `CETOXGR`**：`CESEV` 存严重程度词（`MILD`/`MODERATE`/`SEVERE`，`(SEVRS)`）；v3.4 新增的 **`CETOXGR`** 存标准毒性等级（如 CTCAE 的 **`"2"`** 而非 `"Grade 2"`）。二者可并存，切勿用 `CESEV` 硬装 CTCAE 级别。
- **`CETERM` vs `CEDECOD`**：`AE.AEDECOD` 为 Req，但 **`CE.CEDECOD` 为 Perm**；CE 不强制做词典编码，若做了则须在 Define-XML 声明 External Codelist。
- **`CEDTC` vs `CESTDTC`**：`CEDTC` 是数据收集时间，`CESTDTC` 是事件实际开始时间，二者可相差数周。

---

## 7. IG 3.4 官方完整 Examples 精讲（PDF p.151–155）

### Example 1：无访视日志的预设临床体征（PDF p.151）

CRF 为独立于访视的日志表（故无 `VISIT` 与 `CEDTC`），预列 `Rash`/`Wheezing`/`Edema`/`Conjunctivitis`，仅询问是否发生及首次发作开始日期。

**`ce.xpt`**

| Row | STUDYID | DOMAIN | USUBJID | CESEQ | CETERM | CEPRESP | CEOCCUR | CESTDTC |
|---:|---|---|---|---:|---|---|---|---|
| 1 | ABC123 | CE | 123 | 1 | `Rash` | Y | Y | 2006-05-03 |
| 2 | ABC123 | CE | 123 | 2 | `Wheezing` | Y | Y | 2006-05-03 |
| 3 | ABC123 | CE | 123 | 3 | `Edema` | Y | Y | 2006-05-03 |
| 4 | ABC123 | CE | 123 | 4 | `Conjunctivitis` | Y | N | *(空)* |

- Row 4 未发生：`CEOCCUR = "N"` 且无 `CESTDTC`。

### Example 2：预设事件多次发作 + `NOT DONE` + `Other, Specify`（PDF p.151–152）

CRF 预列 `Nausea`/`Vomit`/`Diarrhea`，另设 `Other, Specify` 手写栏（须人工医学审阅确保不属 AE）。

**`ce.xpt`**

| Row | STUDYID | DOMAIN | USUBJID | CESEQ | CETERM | CEDECOD | CEPRESP | CEOCCUR | CESTAT | CESEV | CESTDTC | CEENDTC |
|---:|---|---|---|---:|---|---|---|---|---|---|---|---|
| 1 | ABC123 | CE | 123 | 1 | `NAUSEA` | Nausea | Y | Y | | MODERATE | 2005-10-12 | 2005-10-12 |
| 2 | ABC123 | CE | 123 | 2 | `NAUSEA` | Nausea | Y | Y | | MODERATE | 2005-10-14 | 2005-10-15 |
| 3 | ABC123 | CE | 123 | 3 | `VOMIT` | Vomiting | Y | N | | | | |
| 4 | ABC123 | CE | 123 | 4 | `DIARRHEA` | Diarrhoea | Y | | `NOT DONE` | | | |
| 5 | ABC123 | CE | 123 | 5 | `SEVERE HEAD PAIN` | Headache | *(空)* | *(空)* | | SEVERE | 2005-10-09 | 2005-10-11 |

- **Rows 1–2**：同一预设症状发作两次，各占一行且**两行都填 `CEPRESP = Y`、`CEOCCUR = Y`**。
- **Row 5**：来自 `Other, Specify`（自发报告），故 `CEPRESP` 与 `CEOCCUR` **均为空**。

### Example 3：骨折事件 — **v3.4 新增（从旧版 FA Example 4 迁入！）**（PDF p.152–155）

**业务背景**：研究要求入组前 5 年内有骨折史，同时追踪研究期内发生的骨折事件，并记录原因、部位/侧别、治疗措施（石膏/牵引/手术）与并发症。官方明确指出：**所收集数据不符合 `FA` 表征标准**——**入组前骨折入 `MH`**，**研究期骨折入 `CE`**，**治疗措施入 `PR`**，原因与并发症标志入 `SUPPMH`/`SUPPCE`，跨表关联走 `RELREC`！

**`mh.xpt`**（入组前 5 年骨折及并发症，`MHEVLINT = -P5Y`）

| Row | USUBJID | MHSEQ | MHGRPID | MHSPID | MHTERM | MHCAT | MHSCAT | MHPRESP | MHOCCUR | MHLOC | MHLAT | MHCONTRT | MHDTC | MHSTDTC | MHEVLINT |
|---:|---|---:|---|---|---|---|---|---|---|---|---|---|---|---|---|
| 1 | `ABC-US-701-002` | 1 | 1 | `MH1` | Fracture | FRACTURE-RELATED EVENTS | | Y | Y | RIB 3 | RIGHT | Y | 2006-05-13 | 2005-08-18 | `-P5Y` |
| 2 | `ABC-US-701-002` | 2 | 1 | | Soft Tissue Damage | FRACTURE-RELATED EVENTS | COMPLICATIONS | Y | Y | LUNG | | | 2006-05-13 | | |

**`ce.xpt`**（研究期 2 次骨折及第 2 次的并发症，借用 Events 变量 `CELOC`/`CELAT`/`CECONTRT`）

| Row | USUBJID | CESEQ | CEGRPID | CESPID | CETERM | CECAT | CESCAT | CEPRESP | CEOCCUR | CELOC | CELAT | CECONTRT | CEDTC | CESTDTC |
|---:|---|---:|---|---|---|---|---|---|---|---|---|---|---|---|
| 1 | `ABC-US-701-002` | 1 | | `CE1` | Fracture | FRACTURE-RELATED EVENTS | | Y | Y | HUMERUS | RIGHT | Y | 2006-07-09 | 2006-07-03 |
| 2 | `ABC-US-701-002` | 2 | 1 | `CE2` | Fracture | FRACTURE-RELATED EVENTS | | Y | Y | FIBULA | LEFT | N | 2006-10-23 | 2006-10-15 |
| 3 | `ABC-US-701-002` | 3 | 1 | `CE3` | Infection of fracture site | FRACTURE-RELATED EVENTS | COMPLICATIONS | Y | Y | | | | 2006-10-23 | |

**`suppce.xpt`**（骨折原因与是否有并发症）

| Row | STUDYID | RDOMAIN | USUBJID | IDVAR | IDVARVAL | QNAM | QLABEL | QVAL | QORIG |
|---:|---|---|---|---|---|---|---|---|---|
| 1 | ABC | CE | `ABC-US-701-002`* | `CESEQ` | 1 | `CECAUSE` | Cause of Event | `FALL` | CRF |
| 2 | ABC | CE | `ABC-US-701-002`* | `CESEQ` | 1 | `CECPLIND` | Complications Indicator | `N` | CRF |
| 3 | ABC | CE | `ABC-US-701-002`* | `CESEQ` | 2 | `CECAUSE` | Cause of Event | `OTHER TRAUMA` | CRF |
| 4 | ABC | CE | `ABC-US-701-002`* | `CESEQ` | 2 | `CECPLIND` | Complications Indicator | `Y` | CRF |

> [!warning] IG 3.4 Example 3 原文印刷笔误
> `suppmh.xpt` 与 `suppce.xpt` 的 `USUBJID` 在原文中误印为 `001-001`，实际必须与主表 `mh.xpt`/`ce.xpt` 一致（**`ABC-US-701-002`**，上表已标 `*` 勘误）。

**`pr.xpt`**（治疗措施，`PRSPID` 存入带域前缀的 `MH1`/`CE1`）

| Row | USUBJID | PRSEQ | PRSPID | PRTRT | PRCAT | PRPRESP | PROCCUR | PRDTC | PRSTDTC |
|---:|---|---:|---|---|---|---|---|---|---|
| 1 | `ABC-US-701-002` | 1 | `MH1` | Casting/Immobilization | FRACTURE TREATMENTS | Y | Y | 2006-05-13 | |
| 2 | `ABC-US-701-002` | 2 | `CE1` | Surgery | FRACTURE TREATMENTS | Y | Y | 2006-07-09 | |
| 3 | `ABC-US-701-002` | 3 | `CE1` | Traction | FRACTURE TREATMENTS | Y | Y | 2006-07-09 | |

**`relrec.xpt`**（数据集级 `ONE–MANY` 关联 `MH↔PR` 与 `CE↔PR`）

| Row | STUDYID | RDOMAIN | USUBJID | IDVAR | IDVARVAL | RELTYPE | RELID |
|---:|---|---|---|---|---|---|---|
| 1 | ABC | MH | | `MHSPID` | | `ONE` | 1 |
| 2 | ABC | PR | | `PRSPID` | | `MANY` | 1 |
| 3 | ABC | CE | | `CESPID` | | `ONE` | 2 |
| 4 | ABC | PR | | `PRSPID` | | `MANY` | 2 |

### 补充示例：v3.4 新增 `CETOXGR` 与 `CESEV` 并存写法

| USUBJID | CESEQ | CETERM | CESEV | CETOXGR | CESTDTC | 备注 |
|---|---:|---|---|---|---|---|
| ABC-001-001 | 1 | `DIARRHEA` | `MODERATE` | `2` | 2024-03-10 | 仅填数字字符 `"2"`，勿填 `"Grade 2"`；Define-XML 声明 CTCAE 版本 |

---

## 8. Spec 撰写与 SAS 编程派生实战手册

### 8.1 编写 CE Spec 的 5 张表必检清单

| Spec 工作表 | 必检项 |
|---|---|
| **`Datasets`** | Dataset=`CE`、Label=`Clinical Events`、Class=`EVENTS`、Structure=`One record per event per subject`、Keys=`STUDYID, USUBJID, CETERM, CESTDTC`。 |
| **`Variables`** | 32 标准列物理顺序对齐；若按 Example 3/Assumption 1b 借用 `CELOC`/`CELAT`/`CECONTRT`/`CESER` 等，正确插入对应 Role 区。 |
| **`Methods`** | 写明 **`AE` vs `CE` 分流标准**、预设事件 `CEPRESP`/`CEOCCUR`/`CESTAT` 映射规则、`CETOXGR` 量表与去前缀规则、`EPOCH`/`TAETORD` 判定（按 `CESTDTC`）、`CEDY`/`CESTDY`/`CEENDY` 算法。 |
| **`CodeLists`** | `(NY)`、`(ND)`、`(SEVRS)`、`(EPOCH)`、`(STENRF)`，以及 External Codelist（如 MedDRA、CTCAE 版本）。 |
| **`ValueLevel`/`SUPPCE`** | 若含 `CECAUSE`、`CECPLIND` 等补充项，写清 `IDVAR = CESEQ`、`QORIG` 及取值规则。 |

### 8.2 SAS 派生核心模板（含 `CETOXGR` 清洗与四象限质检）

```sas
data work.ce_pre work.ce_review;
    length cetoxgr $20;
    set work.ce_raw;
    /* 先核对来源，再清理互斥字段。保留冲突行的原始状态、日期、严重度和等级。 */
    if cepresp='Y' and (
          (not missing(ceoccur) and cmiss(cestat,cereasnd)<2)
       or (not missing(cereasnd) and cestat ne 'NOT DONE')
       or ((ceoccur='N' or cestat='NOT DONE')
           and cmiss(cestdtc,ceendtc,cesev,cetoxgr,_raw_toxgr)<5)
    ) then do;
        put 'WARNING: [CE_CONFLICT] 发生、未做或事件详情冲突，请核实。' usubjid= _n_= ceoccur= cestat=;
        output work.ce_review;
        delete;
    end;
    call missing(cestdy,ceendy);

    /* 示例限定单个整数等级或 Grade 加整数。允许范围另按实际量表检查。 */
    call missing(cetoxgr);
    if not missing(_raw_toxgr) then do;
        if prxmatch('/^(grade\s+)?\d{1,2}$/i',strip(_raw_toxgr)) then
            cetoxgr=prxchange('s/^grade\s+//i',1,strip(_raw_toxgr));
        else put 'WARNING: 无法确定单一毒性等级。' usubjid= _raw_toxgr=;
    end;

    /* 2. 预设与发生逻辑保护 */
    if cepresp = 'Y' then do;
        if ceoccur = 'N' then call missing(cestdtc, ceendtc, cesev, cetoxgr, cestat, cereasnd);
        else if cestat = 'NOT DONE' then call missing(ceoccur, cestdtc, ceendtc, cesev, cetoxgr);
    end;
    else do;
        /* 自发报告事件（如 Other, Specify）CEPRESP 与 CEOCCUR 均置空 */
        call missing(cepresp, ceoccur);
    end;

    /* 3. 研究日计算（基于 RFSTDTC，无第 0 天） */
    if prxmatch('/^\d{4}-\d{2}-\d{2}(T([01]\d|2[0-3])(:[0-5]\d(:[0-5]\d(\.\d{1,6})?)?)?(Z|[+-]((0\d|1[0-3]):[0-5]\d|14:00))?)?$/', strip(cestdtc)) and prxmatch('/^\d{4}-\d{2}-\d{2}(T([01]\d|2[0-3])(:[0-5]\d(:[0-5]\d(\.\d{1,6})?)?)?(Z|[+-]((0\d|1[0-3]):[0-5]\d|14:00))?)?$/', strip(rfstdtc)) then do;
        _stdt = input(substr(strip(cestdtc), 1, 10), ?? yymmdd10.);
        _rfdt = input(substr(strip(rfstdtc), 1, 10), ?? yymmdd10.);
        if not missing(_stdt) and not missing(_rfdt) then
            cestdy = _stdt - _rfdt + (_stdt >= _rfdt);
    end;
    if prxmatch('/^\d{4}-\d{2}-\d{2}(T([01]\d|2[0-3])(:[0-5]\d(:[0-5]\d(\.\d{1,6})?)?)?(Z|[+-]((0\d|1[0-3]):[0-5]\d|14:00))?)?$/', strip(ceendtc)) and prxmatch('/^\d{4}-\d{2}-\d{2}(T([01]\d|2[0-3])(:[0-5]\d(:[0-5]\d(\.\d{1,6})?)?)?(Z|[+-]((0\d|1[0-3]):[0-5]\d|14:00))?)?$/', strip(rfstdtc)) then do;
        _endt = input(substr(strip(ceendtc), 1, 10), ?? yymmdd10.);
        _rfdt = input(substr(strip(rfstdtc), 1, 10), ?? yymmdd10.);
        if not missing(_endt) and not missing(_rfdt) then
            ceendy = _endt - _rfdt + (_endt >= _rfdt);
    end;
    output work.ce_pre;
run;
```

`work.ce_review` 保存待核记录。应将其与 `work.ce_pre` 的行数相加核对输入总数，解决冲突后重跑，避免在提交时漏掉待核事件。提交前按实际研究阶段核对 `EPOCH`，并按最终数据重新评估字符列宽。

---

## 9. 与其他域的跨表一致性勾稽矩阵

| 关联域 | 关键勾稽规则（QC 必查） |
|---|---|
| [[AE_不良事件]] | 同一事件不得无说明同时作为主记录出现在 AE 与 CE；CE 中若含致死事件，致死原因须入 AE。 |
| [[MH_病史]] | 参考 Ex3：入组前发生进 `MH`，研究期发生进 `CE`；两侧分类命名（`MHCAT`/`CECAT`）与 `SUPP`（`MHCAUSE`/`CECAUSE`）宜对称。 |
| [[DS_处置]] | CE 事件导致研究退出或死亡时，`DS` 须记录相应处置/死亡事件。 |
| [[PR_操作与程序]] | 如 Ex3：`PR.PRSPID` 关联 `CE.CESPID`（含域前缀防撞号），并在 `RELREC` 声明 `ONE–MANY`。 |
| [[HO_医疗接触]] | CE 临床事件伴随住院/急诊时，`HO` 记录医疗接触本身。 |
| [[FA_发现类About总论]] | 如事件本身不符 FA 条件（如骨折事件），优先放 `MH`/`CE`；仅将符合 6.4.1 标准的属性发现放 `FA`。 |
| [[SUPP_补充限定]] | `SUPPCE.RDOMAIN = 'CE'`, `IDVAR = 'CESEQ'`, `USUBJID` 必须与 `CE` 主表严格一致。 |

---

## 10. 常见错误清单 + Pinnacle 21 核查对照与 cSDRG 说明模板

### 10.1 高频错误快速自查表

| 类别 | 典型错误 | 正确做法 |
|---|---|---|
| **边界** | 把应报 AE 放入 CE，或 CE 的 `Other, Specify` 未经人工医学审阅 | 严格按方案划分并在 cSDRG 说明审阅机制 |
| **逻辑** | `CEPRESP='Y'` 但 `CEOCCUR` 与 `CESTAT` 同时为空 | 发生填 `Y`、未发生填 `N`、未答填 `CESTAT='NOT DONE'` |
| **逻辑** | `CEOCCUR='N'` 却填了 `CESTDTC`/`CESEV` | 未发生事件不得有日期与严重程度 |
| **逻辑** | 自发报告事件（如 `Other, Specify`）误填 `CEOCCUR='Y'` | 自发报告的 `CEPRESP` 与 `CEOCCUR` 均须留空 |
| **CT / v3.4** | `CETOXGR` 填成 `"Grade 2"`，或仍把 CTCAE 等级塞进 `CESEV` | `CETOXGR` 仅填 `"2"`；`CESEV` 仅填 `(SEVRS)` 严重程度词 |
| **日期** | `CEENDTC < CESTDTC`；`CESTDY = 0`；部分日期补 `01` | 核查源数据；无第 0 天；保留原精度 |
| **严重性** | 疫苗试验严重 CE 事件漏加 `--SER` 等 9 个严重性变量 | 按 Assumption 1b 补全并在 Define-XML 声明 |

### 10.2 高频 Pinnacle 21（SDTMIG 3.4）核查提示与 cSDRG 话术

| 检查点（编号与级别以目标 P21 规则库为准） | 常见触发原因 | 标准处理与 cSDRG 说明模板 |
|---|---|---|
| 受试者引用完整性检查点（`USUBJID` 不在 `DM`；具体规则号以目标 P21 规则库为准） | `CE` 含无 `DM` 记录受试者 | **真错，必改**。 |
| `CT2001`（非可扩展码表术语检查：`CESEV` 不在 `(SEVRS)`；具体规则号与级别以目标 P21 规则库为准） | 把 `GRADE 3` 等毒性分级误填入 `CESEV` | **真错，必改**：迁入 **`CETOXGR = "3"`**，`CESEV` 留空或填 `MILD`/`MODERATE`/`SEVERE`。 |
| `CEENDTC < CESTDTC` | 起止日期倒置 | **真错，必改**。 |
| `CEOCCUR` 与 `CESTAT` 互斥违规 | 两者同时非空，或 `CESTAT='NOT DONE'` 缺 `CEREASND` | **真错，必改**。 |
| External Codelist 未声明 | 使用了 `CEDECOD`/`CETOXGR` 但 Define-XML 未挂外部词典/量表版本 | **真错，必改**；在 Define-XML 与 cSDRG 写明 MedDRA / CTCAE 版本。 |

---

## 11. SDTMIG v3.4 vs v3.3 完整差异清单（含 Appendix E p.455）

| 变更项 | SDTMIG v3.3 | SDTMIG v3.4 | 升级动作 |
|---|---|---|---|
| **新增变量** | 31 个标准变量 | 新增 **`CETOXGR`**（`Standard Toxicity Grade`, `Perm`, `Record Qualifier`），共 **32 个** | 有标准毒性分级（如 CTCAE）时新增 `CETOXGR`（置于 `CESEV` 后），数值量表只填数字 |
| **新增官方示例** | 无骨折示例（原在 **`FA` Example 4**） | **新增 Example 3（骨折事件）**：入组前入 `MH`，研究期入 `CE`，治疗措施入 `PR` + `RELREC` | 遇到类似“骨折/疾病事件”CRF 时优先参考 `CE` Ex3 而非 `FA` |
| **修订官方示例** | 旧版 Ex1、Ex2 | 修订 Examples 1 与 2 以提升清晰度 | 对齐 `CEPRESP`/`CEOCCUR`/`CESTAT` 示范写法 |
| **`CESEV` CT 表述** | 旧 CT 注解 | 规范表明确标注为 **`(SEVRS)`** | 对齐 `(SEVRS)` 代码表 Submission Value |
| **时间格式粒度** | 笼统 `ISO 8601` | 细化为 `ISO 8601 datetime or interval` | 同步更新 Variables Spec 与 Define-XML |

项目级全库版本差异见 [[10_版本差异_v3.3与v3.4]]。

---

## 12. 原文页码速查与进阶自测题

### 12.1 原文页码速查（`SDTMIG_v3.4.pdf`）

| 内容 | PDF 页码 |
|---|---|
| `CE` 变量规范表（32 变量，Section 6.2.3） | 148–150 |
| `CE` Assumptions 1–6（含 Assumption 2 四象限表） | 150–151 |
| Example 1（无访视日志的预设临床体征） | 151 |
| Example 2（预设事件多次发作 + `NOT DONE` + `Other, Specify`） | 151–152 |
| **Example 3（骨折事件 `MH+SUPPMH+CE+SUPPCE+PR+RELREC`，v3.4 新增）** | 152–155 |
| Appendix E（6.2.3 修订历史：`CETOXGR`、骨折示例、Ex1–2 修订） | 455 |

### 12.2 进阶自测题（7 题，点击展开答案）

> [!question]- 题 1：研究期发生了一起骨折事件，并且方案未将其报告为 AE。SDTMIG v3.4 推荐把“研究期骨折”、“入组前 5 年骨折”和“骨折手术治疗”分别放在哪三个域？
> 研究期骨折 → **`CE`**；入组前 5 年骨折 → **`MH`**（`MHEVLINT = "-P5Y"`）；骨折手术/石膏/牵引 → **`PR`**（用 `RELREC` 与 `MH`/`CE` 关联）。旧版放在 `FA` Example 4，v3.4 已明确指出不符合 `FA` 标准并迁至 `CE` Example 3。

> [!question]- 题 2：在 SDTMIG v3.4 新增的 `CETOXGR` 中，CTCAE 2 级应该填 `"Grade 2"` 还是 `"2"`？
> **只填 `"2"`！** 原文 CDISC Notes 明确：*"If value is from a numeric scale, represent only the number (e.g., "2", not "Grade 2")."* 同时须在 Define-XML / 元数据中声明量表名称与版本。

> [!question]- 题 3：某预设临床事件清单上包含 `Other, Specify`，受试者手写了 `"SEVERE HEAD PAIN"`（经医学审阅确认不属 AE）。该行的 `CEPRESP` 和 `CEOCCUR` 怎么填？
> **两个都留空！** 因为 `"Other, Specify"` 手写事件不是预先列出的具体术语（见 Assumption 2 与 Example 2 Row 5）。

> [!question]- 题 4：预设症状 `Nausea` 在受试者身上发作了两次（10 月 12 日与 10 月 14 日）。建 2 行记录时，`CEPRESP` 和 `CEOCCUR` 只填在第 1 行还是 2 行都填？
> **2 行都要填 `CEPRESP = "Y"`、`CEOCCUR = "Y"`**（见 Example 2 Rows 1–2）。

> [!question]- 题 5：CE 与 AE 的变量 Core 属性有一个经典差异——关于词典编码变量 `--DECOD`，二者分别是什么 Core？
> `AE.AEDECOD` 是 **`Req`**（必填）；而 `CE.CEDECOD` 是 **`Perm`**（可选）。

> [!question]- 题 6：在疫苗试验中，方案将部分严重临床体征/症状放进 `CE` 收集。此时 `CE` 的 32 变量规范表够用吗？必须加什么？
> **不够！** Assumption 1b 规定：若任何 CE 事件被视为严重（serious），**必须在 `CE` 域中添加 `--SER` 及全部 8 个严重性标志**（`--SCAN`, `--SCONG`, `--SDTH`, `--SHOSP`, `--SDISAB`, `--SLIFE`, `--SOD`, `--SMIE`）。

> [!question]- 题 7：在 `CE` 规范表中没有 `CELOC`、`CELAT`、`CECONTRT`，但 Example 3 却直接把它们放进了 `ce.xpt`。这是违规自建列吗？
> **不是违规。** Assumption 6 明确说明：CE 基于 Events 通用观察类，允许直接使用 Events 类的任意变量（包括 `AE` 规范表中已有的变量），只需在 Define-XML 中正确声明即可。

---

## 相关笔记

- [[00_SDTM教程总索引]]
- [[03_域的分类与数据集结构]]
- [[04_变量角色与Core属性]]
- [[05_变量命名与派生规则]]
- [[06_日期时间与ISO8601]]
- [[07_受控术语与编码]]
- [[AE_不良事件]]
- [[MH_病史]]
- [[DS_处置]]
- [[HO_医疗接触]]
- [[PR_操作与程序]]
- [[FA_发现类About总论]]
- [[SUPP_补充限定]]
- [[RELREC_记录关系]]
- [[09_DefineXML与Pinnacle21]]
- [[10_版本差异_v3.3与v3.4]]
