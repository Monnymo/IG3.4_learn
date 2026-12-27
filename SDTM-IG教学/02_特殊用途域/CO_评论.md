---
title: CO 评论（Comments）
tags:
  - SDTM
  - SDTMIG34
  - 特殊用途域
  - CO
  - Spec参考
category: 特殊用途域
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
related:
  - "[[00_SDTM教程总索引]]"
  - "[[DM_人口学]]"
  - "[[SV_受试者访视]]"
  - "[[AE_不良事件]]"
  - "[[CM_合并用药]]"
  - "[[EX_暴露]]"
  - "[[VS_生命体征]]"
  - "[[PE_体格检查]]"
  - "[[SUPP_补充限定]]"
  - "[[RELREC_记录关系]]"
  - "[[CT_通用_基础受控术语]]"
created: 2026-12-06
updated: 2026-12-20
---

# CO 评论（Comments）

> [!summary] 定位：写 CO Spec 的单点参考手册（无需再翻 IG 3.4）
> - CO 是专门存放**非结构化、主动填报自由文本评论**的特殊用途域（Special Purpose），通过 `RDOMAIN` / `IDVAR` / `IDVARVAL` 实现**受试者级、域级、记录/记录组级**三层挂接。
> - 本文档完整收录 **SDTMIG v3.4 Section 5.1（PDF 第 60–62 页）** 及引用章节（3.2.1 / 4.5.3 / 8.5 / Appendix E p.454）的全部元数据、**13 个标准变量逐字规范**、**受控术语速查**、**6 条官方 Assumptions（含 SDTM vs SDTMIG 结构差异与 `COVAL1..n` 拆分规则）**、**官方 Example 1 全部 8 行精编解读**、**Spec/SAS 实战与 P21 核查对照**。
> - Excel 可直接复制粘贴的 Spec 模板：[CO_Variables_IG34.csv](../11_Spec模板库/CO_Variables_IG34.csv)（13 标准变量 + 4 常见动态/追加变量：`COVAL1`、`VISITNUM`、`VISIT`、`VISITDY`，UTF-8 with BOM）。

分类：特殊用途域 ｜ 总索引：[[00_SDTM教程总索引]] ｜ 配套术语：[[CT_通用_基础受控术语]] ｜ 相关：[[DM_人口学]]、[[SV_受试者访视]]、[[SUPP_补充限定]]、[[RELREC_记录关系]]

---

## 1. CO 定位与边界（放什么 / 不放什么）

**核心判准**：放进 CO 的必须是 **“非针对特定问题答案的、自愿/主动填报的自由文本说明（voluntary free-text or unsolicited observations）”**，且无法由标准变量表达。CO 的 Topic 变量是 `COVAL`——它的主题就是一段文字本身。

| ✅ 放 CO | ❌ 不放 CO（应放哪里） |
|---|---|
| 独立“Comments / Additional Information”CRF 页上的自由文本评论 | 能映射到标准变量的结构化答案（如 AE 严重程度 `AESEV`、因果关系 `AEREL`、结局 `AEOUT`）→ 对应标准域 |
| 写在某个域 CRF 页底部、但未指定具体记录的域级说明 | “非标准字段名 + 值”的结构化补充（可被程序读取/转置的键值对）→ [[SUPP_补充限定]]（`SUPP--`） |
| 明确针对某条父记录（如 `AESEQ=7`）或某组父记录（如 `EXGRPID=COMBO1`、`VSGRPID=VS2`）的备注 | 两条独立临床记录之间的因果/关联关系（如 AE 与 CM 的治疗关系）→ [[RELREC_记录关系]] |
| 独立访视评论页上的说明（可挂 `SV`、写 `COREF` 或加 `VISITNUM`） | 方案偏离 → [[DV_方案偏离]]；研究处置里程碑 → [[DS_处置]]；既往病史 → [[MH_病史]] |
| 研究者、中央审阅者、仲裁委员会对特定数据留下的自由文本批注 | 内部数据管理清理备注（如“按 Query 12345 修改”）→ 仅限内部文档，通常**不进 CO** |

> [!note] 一句话分清 `CO` vs `SUPP--` vs `RELREC`
> - **`CO`**：一段“自由文本备注”，依附于受试者 / 域 / 父记录（**1 条评论 = 1 行**，正文在 `COVAL`）。
> - **`SUPP--`**：一个“非标准字段名 + 字段值”，给父记录加属性（**键 = 父记录 + `QNAM`**，值在 `QVAL`，且 `QVAL` 不能为空）。
> - **`RELREC`**：一条“记录 ↔ 记录”的关联边，描述同行关系或跨表关系（**不含自由文本内容**）。

> [!warning] 谨防把 CO 当成“垃圾桶”
> 1. 一旦放进 `co.xpt`，就是监管审阅可见的正式提交数据。内部 Query 追踪、翻译工作备注、CRF 标注说明通常不应进入 CO。
> 2. **IG 3.4 Section 8.4.4 明确规定**：即使申办方在源数据库里把评论和父记录放在同一张表里，评论也**不应**放进 `SUPP--`，而应放进 `CO`。
> 3. **IG 3.4 Section 8.5 限制**：单条 CO 记录的 `RDOMAIN` 只能填一个域代码。若同一段评论同时涉及两个域（如一条 AE 和一条 CM），应在 `CO` 中分别复制为两条记录，各指一个 `RDOMAIN`。

---

## 2. 数据集级元数据与物理结构（Datasets Spec 直接抄）

### 2.1 `Datasets` 表标准元数据

| 元数据属性 | 标准取值 | 备注 |
|---|---|---|
| Dataset Name | `CO` | 域缩写大写 |
| Filename | `co.xpt` | SAS Transport V5 文件名小写 |
| Dataset Label | `Comments` | IG 章节标题：`Comments — Special Purpose` |
| Class | `SPECIAL PURPOSE` | 特殊用途类 |
| Structure | `One record per comment per subject` | SDTM v2.0 模型为 `One record per comment`；SDTMIG 要求 `USUBJID` 必填（见 Assumption 2） |
| Purpose | `Tabulation` | 制表数据集 |
| Repeating | `Yes` | 同一受试者可有多条评论 |
| IsReferenceData | `No` | 受试者级数据 |
| **Official Keys（IG 3.2.1）** | `STUDYID, USUBJID, IDVAR, COREF, CODTC` | PDF p.17 官方 Dataset-level Metadata 表定义 |
| 实操唯一排序键（推荐） | `STUDYID, USUBJID, COSEQ`（或含 `RDOMAIN`） | 当同受试者多条评论的 `IDVAR`/`COREF`/`CODTC` 均空或相同时，官方自然键可能无法区分物理行，`COSEQ` 保证绝对唯一 |
| 配套数据集 | **不适用**（`CO` 不在 §8.4 `SUPP--` 父域范围内） | 评论正文超 200 字符按 `COVAL1..n` 续列处理；说明性字段尽量用标准列或 `COREF` 表达 |
| 标准变量总数 | **13 个** | **Req 5 / Exp 0 / Perm 8**；**Char 11 / Num 2**（仅 `COSEQ`、`CODY` 为 Num） |

### 2.2 动态续写列与允许追加变量（Assumption 4 & 6 + Section 4.5.3 / 8.5）

| 变量 / 类型 | 官方 Variable Label | Type | Role | 用途与约束 | 精确插入位置 |
|---|---|---|---|---|---|
| `COVAL1` .. `COVALn` | `Comment`（每列固定！） | Char | Topic | 评论正文超过 200 字符时的续写列，每列最多 200 字符，应在**单词边界**断开 | 紧跟 `COVAL` 之后、`COEVAL` 之前 |
| 任何 **Identifier** 变量 | 同标准定义 | 按标准 | Identifier | Assumption 6 允许按需追加 | Identifier 区对应位置 |
| 任何 **Timing** 变量（如 `VISITNUM`、`VISIT`、`VISITDY`） | 同标准定义 | 按标准 | Timing | **v3.4 已将 `VISIT`、`VISITNUM`、`VISITDY` 从“通常不用”清单移除**，可用于访视级评论（见 Example 1 Row 8） | Timing 区：`COEVALID` 之后、`CODTC` 之前 |

> [!caution] Assumption 6 明确列出“通常不用于 CO”的限定词（9 个）
> `--GRPID`、`--REFID`、`--SPID`、`TAETORD`、`--TPT`、`--TPTNUM`、`--ELTM`、`--TPTREF`、`--RFTDTC`
> 注意：原文用的是 **generally not be used**，且 **v3.4 已移除 `VISIT`、`VISITNUM`、`VISITDY`**。编写 Spec 时请勿沿用 v3.3 旧笔记把访视变量误标为禁用。

---

## 3. 13 个标准变量全量规范表（Variables Spec 直接抄）

> 写 Excel Spec 想整列复制粘贴？直接打开：[CO_Variables_IG34.csv](../11_Spec模板库/CO_Variables_IG34.csv)（UTF-8 with BOM，Windows Excel 双击不乱码）。

### 3.1 功能分组速记导航（4 组共 13 个）

| 分组 | 回答的问题 | 包含变量 | 数量 |
|---|---|---|---|
| ① 身份标识 | 谁的第几条评论？ | `STUDYID`、`DOMAIN`、`USUBJID`、`COSEQ` | 4 |
| ② 挂接与来源 | 这条评论挂在哪个域/哪条记录、出自哪？ | `RDOMAIN`、`IDVAR`、`IDVARVAL`、`COREF` | 4 |
| ③ 内容与提出者 | 说了什么、谁说的？ | `COVAL`（+`COVAL1..n`）、`COEVAL`、`COEVALID` | 3 |
| ④ 时间 | 什么时候写的评论？ | `CODTC`、`CODY` | 2 |

> [!tip] 物理顺序防错提醒
> `RDOMAIN` 虽然语义上属于“挂接关系”（Record Qualifier），但在 **IG 3.4 官方物理顺序中排在第 3 位**（夹在 `DOMAIN` 和 `USUBJID` 之间），切勿移到 `IDVAR` 前面！

### 3.2 官方物理顺序 13 变量逐字规范表

| # | Variable Name | 官方 Variable Label | Type | CT / Codelist / Format¹ | Role | Core | Spec 常用 Origin | 官方 CDISC Notes 原文要点与中文细则 |
| --: | --- | --- | --- | --- | --- | --- | --- | --- |
| 1 | `STUDYID` | Study Identifier | Char | — | Identifier | **Req** | Protocol | Unique identifier for a study. 研究唯一编号，全库所有域取值必须一致。 |
| 2 | `DOMAIN` | Domain Abbreviation | Char | `CO` | Identifier | **Req** | Assigned | Two-character abbreviation for the domain. 本域两字符缩写，固定填 `"CO"`。 |
| 3 | `RDOMAIN` | Related Domain Abbreviation | Char | `(DOMAIN)` | Record Qualifier | Perm | Assigned / Derived | Two-character abbreviation for the domain of the parent record(s). Null for comments collected on a general comments or additional information CRF page. 父记录所在域代码；受试者级评论留空，严禁填 `CO`。 |
| 4 | `USUBJID` | Unique Subject Identifier | Char | — | Identifier | **Req** | Derived | Identifier used to uniquely identify a subject across all studies for all applications or submissions involving the product. 跨研究唯一受试者标识，必须与 `DM.USUBJID` 一致。 |
| 5 | `COSEQ` | Sequence Number | **Num** | — | Identifier | **Req** | Derived | Sequence Number given to ensure uniqueness of subject records within a domain. May be any valid number. 同一受试者内唯一的评论序号（通常从 1 递增）。 |
| 6 | `IDVAR` | Identifying Variable | Char | `*` | Record Qualifier | Perm | Assigned / Derived | Identifying variable in the parent dataset that identifies the record(s) to which the comment applies. Examples `AESEQ` or `CMGRPID`. Used only when individual comments are related to domain records. Null for comments collected on separate CRFs. 须为父域真实列名。 |
| 7 | `IDVARVAL` | Identifying Variable Value | Char | — | Record Qualifier | Perm | Derived | Value of identifying variable of the parent record(s). Used only when individual comments are related to domain records. Null for comments collected on separate CRFs. **字符型**，与 `IDVAR` 成对出现。 |
| 8 | `COREF` | Comment Reference | Char | — | Record Qualifier | Perm | CRF / Assigned | Sponsor-defined reference associated with the comment. May be the CRF page number (e.g., `650`), or a module name (e.g., `DEMOG`), or a combination of information that identifies the reference (e.g. `650-VITALS-VISIT 2`). 仅作来源参考说明，非 join 键。 |
| 9 | `COVAL` | Comment | Char | — | **Topic** | **Req** | CRF | The text of the comment. Text over 200 characters can be added to additional columns `COVAL1`-`COVALn`. *（原文笔误写 See Assumption 3，实际见 Assumption 4。）* |
| 10 | `COEVAL` | Evaluator | Char | `(EVAL)` | Record Qualifier | Perm | CRF / Assigned | Role of the person who provided the evaluation. Used only for results that are subjective (e.g., assigned by a person or a group). Example: `"INVESTIGATOR"`. |
| 11 | `COEVALID` | Evaluator Identifier | Char | `(MEDEVAL)` | **Variable Qualifier** | Perm | CRF / Assigned | Used to distinguish multiple evaluators with the same role recorded in `--EVAL`. Examples: `"RADIOLOGIST"`, `"RADIOLOGIST 1"`, `"RADIOLOGIST 2"`. *（PDF p.60 原印 `Record Qualifier`，已按 CDISC 官方 Errata 更正为 `Variable Qualifier`。）* |
| 12 | `CODTC` | Date/Time of Comment | Char | `ISO 8601 datetime or interval` | **Timing** | Perm | CRF | Date/time of comment on dedicated comment form. Should be null if this is a child record of another domain or if comment date was not collected. |
| 13 | `CODY` | Study Day of Comment | **Num** | — | **Timing** | Perm | Derived | Study day of the comment, in integer days. The algorithm for calculations must be relative to the sponsor-defined `RFSTDTC` variable in the Demographics (`DM`) domain. |

> **IG 原文表注说明**：
> - ¹ **`*` 号**表示可能受控术语约束（`IDVAR` 须取父域真实变量名）；**圆括号 `(CODELIST)`** 表示绑定 CDISC/NCI 官方代码表；`ISO 8601 datetime or interval` 为日期格式标准。
> - **IG 3.4 原文交叉引用勘误提示**（写 Spec 时注意不要被绕晕）：
>   1. 规范表第 9 行 `COVAL` 的 CDISC Notes 写 `"See Assumption 3."`，实际超 200 字符拆分规则在 **Assumption 4**（PDF p.61）。
>   2. Section 8.5（PDF p.434）与 Appendix E（PDF p.454）均引用 `"CO Assumptions #5"` / `"assumption 5"`，实际“可追加 Identifier/Timing 及通常不用限定词”是 **Assumption 6**（PDF p.61）。

---

## 4. 固定受控术语（CT）速查

| # | 对应 CO 变量 | Codelist Name | NCI Code | Extensible | 典型/固定 Submission Value | 约束与避坑 |
| --- | --- | --- | --- | --- | --- | --- |
| 1 | `DOMAIN` | `DOMAIN` | `C66734` | Yes | `CO`（固定唯一） | 严禁写其他值 |
| 2 | `RDOMAIN` | `DOMAIN` | `C66734` | Yes | 本研究实际提交的父域 2 字符代码（如 `AE`、`EX`、`PE`、`VS`、`SV`、`DM`） | 受试者级评论留空；**严禁填 `CO`**（自引用）；不可指向未提交的域 |
| 3 | `IDVAR` | `*`（父域列名） | — | — | 常见如 `AESEQ`、`CMGRPID`、`EXGRPID`、`VSGRPID`、`VISITNUM` | 区分大小写，必须与父数据集物理变量名完全一致 |
| 4 | `COEVAL` | `EVAL` | `C78735` | Yes | 如 `INVESTIGATOR`、`PRINCIPAL INVESTIGATOR`、`ADJUDICATION COMMITTEE`、`INDEPENDENT ASSESSOR`、`SPONSOR` | 完整常用值见 [[CT_通用_基础受控术语]]；**注**：IG 规范表举例 `"INVESTIGATOR"`，官方 Example 1 全部用 `"PRINCIPAL INVESTIGATOR"`（`EVAL` 为可扩展表，核对当期 CT 包） |
| 5 | `COEVALID` | `MEDEVAL` | *随 CT 包核对* | Yes | 官方 Notes 示例：`RADIOLOGIST`、`RADIOLOGIST 1`、`RADIOLOGIST 2` | 仅当同一 `COEVAL` 角色下需区分多个评价者时填写；一般应与 `COEVAL` 成对出现 |
| 6 | `CODTC` | 格式标准 | — | — | `ISO 8601 datetime or interval`（如 `2003-11-08`、`2024-03-05T09:30`） | 无时间不得悬空带 `T`；子记录评论应留空 |

---

## 5. IG 3.4 全部 6 条官方 Assumptions 逐条精讲（含 Section 4.5.3 & 8.5）

### Assumption 1：CO 的适用范围（自由文本、非问题答案）
- 用于提交与一个或多个 SDTM 域关联的自由文本评论（关联方式见 Section 8.5），或收集在独立评论 CRF 页上的评论。
- **关键界定**：评论通常**不是**对特定 CRF 问题的回答（not responses to specific questions），而是自愿填写的自由文本或非征询性观察（voluntary free-text or unsolicited observations）。

### Assumption 2：SDTM 模型与 SDTMIG 的结构差异（v3.4 新增！）
- **SDTM v2.0 Model 层**：`Comments` 域的结构是 **`One record per comment`**（理论上可含不隶属特定受试者的评论）。
- **SDTMIG v3.4 层**：在人用临床试验中 **`USUBJID` 是必填（Req）**，因此 SDTMIG 的结构收敛为 **`One record per comment per subject`**（每条评论必须归属某个具体受试者）。

### Assumption 3：三类评论来源与 `RDOMAIN` / `IDVAR` / `IDVARVAL` / `CODTC` 填法矩阵

| 来源类型 | 典型 CRF 场景 | `RDOMAIN` | `IDVAR` | `IDVARVAL` | `CODTC` | 对应官方 Example 1 |
| --- | --- | --- | --- | --- | --- | --- |
| **3a. 受试者级评论** | 独立通用评论页 / 补充信息页，不针对任何特定域或记录 | **空** | **空** | **空** | 有收集则**填** | Row 1（以及访视无域选项 Row 7, 8） |
| **3b. 域级评论** | 某张域 CRF 页底部（如 PE 页），未指明具体哪条记录 | **填父域代码**（如 `PE`） | **空** | **空** | 有收集则**填** | Row 2 |
| **3c. 记录 / 组级评论** | 明确针对单条记录（`AESEQ=7`）或一组记录（`EXGRPID=COMBO1`） | **填父域代码**（如 `AE`/`EX`/`VS`） | **填父域键名**（如 `AESEQ`/`EXGRPID`） | **填键值（字符）**（如 `"7"`/`"COMBO1"`） | **应为空**（继承父记录时间） | Rows 3–5（及挂 SV 的 Row 6） |

> [!important] 为什么记录级评论的 `CODTC` 应为空？
> 原文明确说明：*“CODTC should be null because the timing of the parent record(s) is inherited by the comment record.”* 如果在子记录评论上再填日期，容易与父记录的 `--STDTC`/`--DTC` 产生时间线冲突。

### Assumption 4：超 200 字符的 `COVAL1..COVALn` 拆分规则（结合 Section 4.5.3 p.56）
- 与一般观察类域（超 200 字符需把后续文本塞入 `SUPP--`）不同，**CO 拥有专属横向拆分规则**：
  - 前 200 字符放 `COVAL`；
  - 第 201–400 字符放 `COVAL1`；
  - 再往后依次放 `COVAL2`、`COVAL3`……直到全部放完。
- **Section 4.5.3 补充的两条强制规范**：
  1. **单词边界断开**：拆分时应在单词之间（between words）截断以保持可读性（因此 `COVAL` 实际长度可能略小于 200 字符，如 195 字符，切勿硬劈单词！）；
  2. **固定 Label**：所有续写列 `COVAL1`～`COVALn` 的 Variable Label **都必须固定为 `"Comment"`**（不要写成 `"Comment 1"`、`"Comment Cont"`！）。
- 注意对比另外 3 个特殊域（Section 4.5.3）：`TS` 横向拆到 `TSVAL1..n`（Label 固定 `"Parameter Value"`）；`TI`/`IE` 的 `IETEST` 超 200 字符时填有意义的摘要并在研究元数据中提供全文；其余普通域（如 `AE.AEACNOTH`、`SUPPPR.PRREAS`）则拆到 `SUPP--`。

### Assumption 5：`COREF` 可为空，仅用于识别出处
- 当不需要额外说明出处时，`COREF` 可以留空（如 Example 1 Row 1、Row 5）。
- 当需要标识来源（如 CRF 页码 `650`、页码区间 `320-355`、模块名 `DEMOG`、组合 `650-VITALS-VISIT 2` 或访视说明 `VISIT 7`）时填写 `COREF`。但它**仅是人工参考标签**，不能替代 `RDOMAIN`+`IDVAR`+`IDVARVAL` 作为程序关联键。

### Assumption 6：允许追加与通常不用的变量
- 允许向 CO 添加**任何 Identifier 变量**和**任何 Timing 变量**（v3.4 起包括 `VISITNUM`、`VISIT`、`VISITDY`）。
- 以下 9 个限定词**通常不用于 CO**：`--GRPID`、`--REFID`、`--SPID`、`TAETORD`、`--TPT`、`--TPTNUM`、`--ELTM`、`--TPTREF`、`--RFTDTC`。

### Section 8.5 补充规则：跨多域评论的处理
- 由于 `RDOMAIN` 单行只能存一个两字符域代码，**一条评论若同时指向多个域的记录**（如同时说明 AE 和 CM），需要按父域**拆分为多行 CO 记录**（同一 `COVAL` 可复用，各行 `COSEQ` 唯一、`RDOMAIN`/`IDVAR`/`IDVARVAL` 各指对应父记录）。

---

## 6. 核心难点决策树

### 6.1 这段文字该进哪个域？

```mermaid
flowchart TD
    A["拿到一段 CRF 文本/备注"] --> B{"是对特定 CRF 问题的结构化回答吗?"}
    B -- "是" --> C{"有对应的 SDTM 标准变量吗?"}
    C -- "是" --> D["放入对应标准域变量 (如 AESEV / AEREL / DSTERM)"]
    C -- "否" --> E["判断是否为新观测或非标准属性"]
    E -- "非标准属性 (字段名+值)" --> F["SUPP-- (QNAM/QLABEL/QVAL)"]
    E -- "独立观测 (事件/干预/发现)" --> G["对应通用观察类域"]
    B -- "否: 自愿/非征询自由文本" --> H{"属于内部 DM 清理备注吗?"}
    H -- "是 (如 Query 号/内部核查)" --> I["不进 SDTM, 留内部文档"]
    H -- "否: 需随申报提交" --> J["放入 CO (COVAL, 超200字符拆 COVAL1..n)"]
```

### 6.2 确定进 CO 后，如何填写挂接键？

```mermaid
flowchart TD
    A["一条需提交的自由文本评论"] --> B{"是否针对某个特定域?"}
    B -- "否: 通用/独立评论页" --> C{"是否仅与某次访视有关?"}
    C -- "否" --> D["受试者级: RDOMAIN/IDVAR/IDVARVAL 全空, CODTC 如有则填"]
    C -- "是" --> E["访视评论 3 选 1 (全项目统一):<br/>方案A: 挂 SV (RDOMAIN=SV, IDVAR=VISITNUM, IDVARVAL=4, CODTC空)<br/>方案B: RDOMAIN空, COREF=VISIT 4<br/>方案C: RDOMAIN空, 追加 VISITNUM=4"]
    B -- "是: 明确属于某域" --> F{"是否针对具体记录或记录组?"}
    F -- "否: 如写在 PE 页底部" --> G["域级: RDOMAIN=PE, IDVAR/IDVARVAL 空, CODTC 如有则填"]
    F -- "是: 单条或一组记录" --> H["记录/组级: RDOMAIN=父域,<br/>IDVAR=父域唯一键/组键 (如 AESEQ/EXGRPID),<br/>IDVARVAL=键值字符, CODTC 留空"]
```

---

## 7. 官方 Example 1 全部 8 行精编与逐行解读（PDF p.61–62）

IG 3.4 的 `CO` 只有 **Example 1**，共 8 行，一次性覆盖了受试者级、域级、单条记录、记录组、超长文本拆分（`COVAL`/`COVAL1`/`COVAL2`）以及访视级评论的 **3 种合法方案**。

**`co.xpt`**（注：官方原文未展示 `COEVALID` 与 `CODY`，但 Row 8 展示了追加列 `VISITNUM`）

| Row | STUDYID | DOMAIN | RDOMAIN | USUBJID | COSEQ | IDVAR | IDVARVAL | COREF | COVAL | COVAL1 | COVAL2 | COEVAL | VISITNUM | CODTC |
| --: | --- | --- | --- | --- | --: | --- | --- | --- | --- | --- | --- | --- | --: | --- |
| 1 | 1234 | CO | | AB-99 | 1 | | | | Comment text | | | PRINCIPAL INVESTIGATOR | | 2003-11-08 |
| 2 | 1234 | CO | PE | AB-99 | 2 | | | VISIT 7 | Comment text | | | PRINCIPAL INVESTIGATOR | | 2004-01-14 |
| 3 | 1234 | CO | AE | AB-99 | 3 | AESEQ | 7 | PAGE 650 | First 200 characters | Next 200 characters | Remaining text | PRINCIPAL INVESTIGATOR | | |
| 4 | 1234 | CO | EX | AB-99 | 4 | EXGRPID | COMBO1 | PAGE 320-355 | First 200 characters | Remaining text | | PRINCIPAL INVESTIGATOR | | |
| 5 | 1234 | CO | VS | AB-99 | 5 | VSGRPID | VS2 | | Comment text | | | PRINCIPAL INVESTIGATOR | | |
| 6 | 1234 | CO | SV | AB-99 | 6 | VISITNUM | 4 | | Comment Text | | | PRINCIPAL INVESTIGATOR | | |
| 7 | 1234 | CO | | AB-99 | 7 | | | VISIT 4 | Comment Text | | | PRINCIPAL INVESTIGATOR | | |
| 8 | 1234 | CO | | AB-99 | 8 | | | | Comment Text | | | PRINCIPAL INVESTIGATOR | 4 | |

**逐行要点解读**：
- **Row 1（受试者级，Assumption 3a）**：收集在独立评论页，与特定域/记录无关 ⇒ `RDOMAIN`、`IDVAR`、`IDVARVAL` 全空；无出处说明 ⇒ `COREF` 空；采集了日期 ⇒ `CODTC = "2003-11-08"`。
- **Row 2（域级，Assumption 3b）**：收集在 Visit 7 的 PE 页面底部，未指明具体哪条体格检查记录 ⇒ `RDOMAIN = "PE"`，`IDVAR`/`IDVARVAL` 为空；`COREF = "VISIT 7"` 记录出处；`CODTC = "2004-01-14"`。
- **Row 3（单条记录级 + 3 段拆分，Assumption 3c & 4）**：挂到 `AESEQ = 7` 的单条 AE 记录；`IDVARVAL` 为字符 `"7"`；`COREF = "PAGE 650"`；正文 >400 字符，依次拆到 `COVAL`、`COVAL1`、`COVAL2`（每列 Label 均须为 `"Comment"`）；**`CODTC` 留空**（时间继承自 AE）。
- **Row 4（记录组级 + 2 段拆分，Assumption 3c & 4）**：挂到一组 `EXGRPID = "COMBO1"` 的给药记录；`COREF = "PAGE 320-355"`；正文 201–400 字符，拆到 `COVAL` 与 `COVAL1`；`CODTC` 留空。
- **Row 5（记录组级，无 `COREF`）**：挂到一组 `VSGRPID = "VS2"` 的生命体征记录；`COREF` 为空（印证 Assumption 5）；`CODTC` 留空。
- **Row 6（访视评论方案 A：挂接 `SV`）**：通过 `RDOMAIN = "SV"`、`IDVAR = "VISITNUM"`、`IDVARVAL = "4"` 直接关联受试者第 4 次访视记录；`CODTC` 留空。
- **Row 7（访视评论方案 B：用 `COREF`）**：不挂 `SV`，`RDOMAIN`/`IDVAR`/`IDVARVAL` 全空，用 `COREF = "VISIT 4"` 表达关联第 4 次访视。
- **Row 8（访视评论方案 C：追加 `VISITNUM`）**：不挂 `SV`，`RDOMAIN`/`IDVAR`/`IDVARVAL` 全空，追加 Timing 变量 `VISITNUM = 4`（印证 v3.4 允许在 CO 中使用访视变量）。**实操建议**：同一项目内访视级评论必须选定一种方案并贯穿到底，并在 Define-XML / cSDRG 说明，切勿混用！

---

## 8. Spec 撰写与 SAS 编程派生实战手册

### 8.1 编写 CO Spec 的 5 张表必检清单

| Spec 工作表 | 必检项 |
| --- | --- |
| **`Datasets`** | Dataset=`CO`、Label=`Comments`、Class=`SPECIAL PURPOSE`、Structure=`One record per comment per subject`、Keys 写明 `STUDYID, USUBJID, IDVAR, COREF, CODTC`（或按 P21/Define 需要核对唯一性键）。 |
| **`Variables`** | 严格遵循 13 列物理顺序（`RDOMAIN` 在第 3 位）；`COSEQ` 和 `CODY` 为 `Num` 其余全 `Char`；**Core 统计：Req 5 / Exp 0 / Perm 8**；若有 `COVAL1..n`，置于 `COVAL` 后、`COEVAL` 前且 **Label 全部固定 `"Comment"`**；若追加 `VISITNUM`/`VISIT`/`VISITDY`，置于 `COEVALID` 后、`CODTC` 前。 |
| **`Methods`** | 写明三层挂接规则、`IDVARVAL` 去前导零/转字符规则、`COVAL1..n` **按单词边界**切分逻辑、记录级评论 `CODTC` 置空原则、访视评论所选方案（A/B/C）、`CODY` 计算口径（无第 0 天）。 |
| **`CodeLists`** | `DOMAIN`（`C66734`，固定 `CO`）、`RDOMAIN`（`C66734`，仅限提交域）、`COEVAL`（`C78735` `(EVAL)`）、`COEVALID`（`(MEDEVAL)`）、`CODTC`（`ISO 8601 datetime or interval`）。 |
| **`Comments / cSDRG`** | 说明是否因单评论跨多域进行了复制；如含访视级评论，注明采用 Row 6/7/8 中的哪一种策略；如有非 `EVAL` 扩展值需说明。 |

### 8.2 SAS 单词边界拆分 `COVAL` 与挂接标准化模板

```sas
/* max_n 包括首列。示例按单字节提交文本拆分，先转换并检查字符编码。 */
%macro split_co(max_n=3);
%local j;
%if &max_n < 1 %then %do;
    %put ERROR: max_n must be positive.;
    %return;
%end;
data co_split;
    length _rem $32767 _chunk $200;
    array cvals[&max_n] $200 coval
        %do j=1 %to %eval(&max_n-1); %str( )coval&j %end; ;
    set raw_co;
    call missing(of cvals[*]);

    /* 清理首尾空白与非法换行/制表符（压缩多余空白为单空格） */
    _rem = compbl(translate(strip(raw_comment), '   ', '0D0A09'x));
    _rem = strip(_rem);

    do _i = 1 to &max_n.;
        if missing(_rem) then leave;
        if lengthn(_rem) <= 200 then do;
            cvals{_i} = _rem;
            _rem = '';
        end;
        else do;
            /* 从第 201 位往前找最后一个空格，保证不在单词中间切断 */
            if substr(_rem, 201, 1) = ' ' then _cut = 200;
            else do;
                _chunk = substr(_rem, 1, 200);
                _pos = findc(_chunk, ' ', 'b'); /* 'b' = 反向查找最后一个空格 */
                if _pos > 0 then _cut = _pos - 1;
                else _cut = 200; /* 极罕见：单个连续字符串 >200 字符，只能硬切 */
            end;
            cvals{_i} = strip(substr(_rem, 1, _cut));
            _rem = strip(substr(_rem, _cut + 1));
        end;
    end;

    if not missing(_rem) then do;
        put 'ERROR: 评论未拆完，请增加 max_n 后重跑。' usubjid=;
        abort cancel;
    end;

    /* 2. 标准化 IDVARVAL（防止数值转字符带前导空格或小数点） */
    if not missing(idvar) then do;
        idvar = upcase(strip(idvar));
        idvarval = strip(idvarval);
    end;
    else call missing(idvarval);

    /* 3. 记录级评论（IDVAR 非空）强制清空 CODTC 与 CODY（Assumption 3c） */
    if not missing(idvar) then call missing(codtc, cody);
    else if index(strip(codtc), '/') = 0 and prxmatch('/^\d{4}-\d{2}-\d{2}(T\d{2}(:\d{2}(:\d{2}(\.\d+)?)?)?(Z|[+-]\d{2}:\d{2})?)?$/', strip(codtc)) and index(strip(rfstdtc), '/') = 0 and prxmatch('/^\d{4}-\d{2}-\d{2}(T\d{2}(:\d{2}(:\d{2}(\.\d+)?)?)?(Z|[+-]\d{2}:\d{2})?)?$/', strip(rfstdtc)) then do;
        _codt = input(substr(strip(codtc), 1, 10), ?? yymmdd10.);
        _rfdt = input(substr(strip(rfstdtc), 1, 10), ?? yymmdd10.);
        if not missing(_codt) and not missing(_rfdt) then
            cody = _codt - _rfdt + (_codt >= _rfdt);
    end;

    /* 4. 按 IG 3.4 规则固定续写列 Label 为 "Comment" */
    label coval="Comment"
        %do j=1 %to %eval(&max_n-1); %str( )coval&j="Comment" %end; ;
    drop _rem _chunk _i _cut _pos _codt _rfdt;
run;
%mend;
%split_co(max_n=3);
```

> [!tip] 数值键转字符防坑
> 生成 `IDVARVAL` 时，如果父域主键是数值型（如 `AESEQ = 7` 或 `VISITNUM = 4.1`），务必用 `strip(put(aeseq, best.))`（或对整数用 `best32.`），避免产生 `"         7"`（左补空格）或 `"7.00"`，导致跨表 join 失败。

---

## 9. 与其他域的跨表一致性勾稽矩阵

| 关联域 | 关键勾稽规则（QC 必查） |
| --- | --- |
| [[DM_人口学]] | 全量 `CO.USUBJID` ⊆ `DM.USUBJID`；`STUDYID` 一致；`CODY` 基于 `DM.RFSTDTC` 计算（无 0）。 |
| **所有 `RDOMAIN` 指向的父域** | 非空 `CO.RDOMAIN` 必须是本次提交实际存在的数据集（且 `RDOMAIN ≠ 'CO'`）；`IDVAR` 必须是该父域真实存在的列名。 |
| **记录级关联**（`AE`/`CM`/`EX`/`VS`/`LB`/`PE`/`SV` 等） | 当 `IDVAR`/`IDVARVAL` 非空时，`SQL join` 条件 `(CO.USUBJID = P.USUBJID AND CO.IDVARVAL = strip(put(P.<IDVAR>, best.)))`（字符列直接相等）**必须至少命中 1 条父记录**，零孤儿评论！ |
| [[SV_受试者访视]] | 若采用访视评论方案 A：`RDOMAIN='SV'`、`IDVAR='VISITNUM'`、`IDVARVAL` 必须能在该受试者 `SV` 中匹配到对应访视。 |
| [[SUPP_补充限定]] | 自由文本评论不得误塞入 `SUPP--`；结构化非标准属性不得误塞入 `CO`。 |
| [[RELREC_记录关系]] | IG Section 8.3 明确指出：**无需**在 `RELREC` 中再次声明 `CO` 与父域的关系，因为 `CO` 自带 `RDOMAIN`/`IDVAR`/`IDVARVAL`。 |

---

## 10. 常见错误清单 + Pinnacle 21 核查对照与 cSDRG 解释模板

### 10.1 高频错误快速自查表

| 类别 | 典型错误 | 正确做法 |
| --- | --- | --- |
| **挂接** | `RDOMAIN` 填成 `"CO"`（自引用） | 受试者级评论应让 `RDOMAIN` 留空 |
| **挂接** | `IDVAR` 与 `IDVARVAL` 只填一个；或 `RDOMAIN` 空但 `IDVAR` 有值 | 三者合法组合只有：`全空` / `仅 RDOMAIN` / `三者全有` |
| **挂接** | `IDVAR` 写了父域不存在的变量（如 `AEID`）；或 `IDVARVAL` 带前导零/小数（`"007"` / `"7.0"`） | 严格与父域列名及无空格原始值对齐 |
| **挂接** | 评论挂接 `AE`、`CM` 等子记录却仍填了 `CODTC` | 记录级评论 `CODTC`、`CODY` 应为空（继承父记录） |
| **挂接** | 把 `COREF` 当成 join 键用，不填 `RDOMAIN`/`IDVAR`/`IDVARVAL` | 需要机器关联时必须填挂接三键 |
| **正文** | `COVAL` 超过 200 字符被直接截断，或只有 `COVAL1` 没 `COVAL` | 按单词边界依次拆到 `COVAL` → `COVAL1` → `COVAL2`… |
| **正文** | `COVAL1` 的 Label 写成了 `"Comment 1"` 或 `"Comment Continuation"` | 按 Section 4.5.3 固定为 `"Comment"` |
| **正文** | `COVAL` 为空；或把结构化字段（如 `Severity: SEVERE`）放进 `COVAL` | 删除空评论；结构化信息回归标准域或 `SUPP--` |
| **顺序/CT** | 把 `RDOMAIN` 放到 `USUBJID` 后面；`COEVALID` 单独有值而 `COEVAL` 空 | `RDOMAIN` 固定第 3 位；`COEVALID` 配合 `COEVAL` 使用 |
| **时间** | `CODTC` 非 ISO 8601；部分日期算出了 `CODY`；`CODY = 0` | 严格 ISO 8601；部分日期 `CODY` 留空；无第 0 天 |
| **策略** | 同一项目中访视评论混用 `SV` 挂接、`COREF`、`VISITNUM` 三种方案 | 在 Define-XML/Spec 中统一选定 1 种 |
| **合规** | 把内部 DM Query 备注或 `RELREC` 冗余关系提交进 CO/RELREC | 清理内部备注；不要在 `RELREC` 重复登记 CO 关联 |

### 10.2 高频 Pinnacle 21（SDTMIG 3.4）核查提示与 cSDRG 说明模板

| 典型 P21 提示方向（参考 ID） | 常见触发原因 | 是真错吗？ / 标准处理与 cSDRG 话术 |
| --- | --- | --- |
| 受试者引用完整性检查点（`USUBJID` 不在 `DM` 中；具体规则号以目标 P21 规则库为准） | 包含未入 DM 的受试者评论 | **真错，必改**。补齐 DM 或检查筛选过滤。 |
| `SD0077` / `SD1014`（`RDOMAIN`/`IDVAR`/`IDVARVAL` 无效或找不到父记录） | `IDVAR` 拼错、`IDVARVAL` 补零/带小数、父域未提交或受试者下无该父记录 | **真错，必改**。逐条做关联审计，确保 100% 命中父记录。 |
| `SD0078`（`RDOMAIN`、`IDVAR`、`IDVARVAL` 不完整） | 只填了 `IDVAR` 没填 `IDVARVAL`，或 `RDOMAIN` 空却填了 `IDVAR` | **真错，必改**。严格对齐 Assumption 3 三种组合。 |
| 变量元数据检查点（变量顺序或 Label 与 IG 3.4 / Define-XML 不符；具体规则号以目标 P21 规则库为准） | `RDOMAIN` 位置错误，或 `COVAL1..n` Label 未固定为 `"Comment"` | **真错，必改**。对照本文第 2.2 与 3.2 节逐字修正。 |
| `SD0061` / `SD1090`（重复 Key 记录） | 同一受试者多条评论的 `IDVAR`/`COREF`/`CODTC` 相同或均空（撞 IG 3.2.1 自然键） | **常见 Warning**：确认确为多条独立评论且 `COSEQ` 唯一后，在 cSDRG 说明：*"Multiple independent comments exist for the same subject with identical/null IDVAR, COREF, and CODTC; COSEQ ensures unique record identification."* |
| `CT2002`（可扩展码表术语检查：`COEVAL` / `COEVALID` 不在 CT 中；具体规则号与级别以目标 P21 规则库为准） | 使用了旧版或自造评价者名称（如 `PI` 而非 `INVESTIGATOR`） | 若为拼写/简称：**真错，改为标准 Submission Value**；若确属可扩展码表新角色，确认 CT 版本并注明。 |
| `SD1042` / 长度提示（`COVAL` 超 200 字符） | SAS 导出 `COVAL` 长度 >200 而未拆分 | **真错，必改**。按 Assumption 4 拆分为 `COVAL` + `COVAL1..n`（每列 ≤200）。 |

---

## 11. SDTMIG v3.4 vs v3.3 完整差异清单（含 Appendix E p.454）

| 变更项 | SDTMIG v3.3 | SDTMIG v3.4 | Spec 升级动作 |
| --- | --- | --- | --- |
| **Assumption 2（结构差异）** | 无此条 | **新增**：明确说明 SDTM 模型层结构为 `One record per comment`，因人用临床试验 `USUBJID` 必填，SDTMIG 层结构为 `One record per comment per subject` | 在 Spec/Define 说明中保持 `One record per comment per subject` |
| **Assumption 6（访视变量）** | 将 `VISIT`、`VISITNUM`、`VISITDY` 列入“通常不用于 CO” | **已将 `VISIT`、`VISITNUM`、`VISITDY` 从排除清单中移除**（Appendix E 误写为 `#5`） | 访视评论可合规使用 Row 8 方案（追加 `VISITNUM` 等） |
| **Assumption 1（澄清）** | 通用描述 | 增加对 AE 与 CE 相关的澄清说明（详见 Appendix E p.454 提示） | 复核 AE/CE 评论均按自由文本原则处理 |
| **`CODTC` 格式列** | `ISO 8601` | 细化为 **`ISO 8601 datetime or interval`** | 更新 Variables Spec 格式列与 Define-XML |
| **域级版本号** | Domain Version 3.3 | **取消**域级版本号（统一随 SDTMIG v3.4） | 更新 TS `SDTIGVER=3.4`、`SDTMVER=2.0` |
| **变量清单 / 数量** | 13 个标准变量 | 不变（13 个标准变量） | 无需增删标准列；核对 `(DOMAIN)`/`(EVAL)`/`(MEDEVAL)` CT 版本 |

项目级全库版本差异见 [[10_版本差异_v3.3与v3.4]]。

---

## 12. 原文页码速查与进阶自测题

### 12.1 原文页码速查（`SDTMIG_v3.4.pdf`）

| 内容 | PDF 页码 |
| --- | --- |
| Dataset-level Metadata 表（`CO` 官方 Keys） | 17 |
| 超 200 字符拆分总表（`COVAL1..n` 单词边界与 Label `"Comment"`） | 56 |
| `CO` 变量规范表（Specification，13 标准变量） | 60 |
| `CO` Assumptions 1–6 | 61 |
| `CO` Example 1（全部 8 行） | 61–62 |
| Section 8.3 / 8.4.4（无需用 RELREC；评论禁入 SUPP--） | 430 / 434 |
| Section 8.5 Relating Comments to a Parent Domain（跨多域拆行） | 434–435 |
| Appendix E（v3.4 相对 v3.3 `CO` 修订历史） | 454 |

### 12.2 进阶自测题（8 题，点击展开答案）

> [!question]- 题 1：在 `co.xpt` 官方物理顺序中，`RDOMAIN` 排在第几位？如果评论是受试者级的（通用评论页），`RDOMAIN` 该填 `"CO"` 还是留空？
> 排在 **第 3 位**（`STUDYID` → `DOMAIN` → **`RDOMAIN`** → `USUBJID`）。受试者级评论 **`RDOMAIN` 必须留空**，严禁填 `"CO"`（填 `"CO"` 代表自引用）。

> [!question]- 题 2：一条评论精准挂在 `AE` 域的 `AESEQ = 7` 上，而且 CRF 备注页同时记录了填备注的日期 `2024-05-10`。`CODTC` 应该填吗？`IDVARVAL` 应该写成数字还是字符？
> **`CODTC` 应留空**（Assumption 3c：记录级评论的时间继承自父记录）。`IDVARVAL` 是 **Char** 型，必须写成无空格无小数的字符 **`"7"`**（不能写成 `"007"` 或 `"7.0"`）。

> [!question]- 题 3：某评论长达 430 字符，如何存放？`COVAL1` 和 `COVAL2` 的 Variable Label 分别是什么？
> 按 **Assumption 4 & Section 4.5.3**：拆为 `COVAL`、`COVAL1`、`COVAL2` 三列，**并在单词边界处断开**（每列 ≤200 字符）。三列的 Variable Label **全部必须固定为 `"Comment"`**（不能写 `"Comment 1"` 或 `"Comment 2"`）。

> [!question]- 题 4：IG 3.4 中，还能不能在 `CO` 数据集里追加 `VISITNUM` 变量？相比 v3.3 有什么变化？
> **可以。** SDTMIG v3.4 Appendix E 明确把 **`VISIT`、`VISITNUM`、`VISITDY`** 从 `CO` Assumption 6 的“通常不用”清单中移除了，而且官方 Example 1 Row 8 就直接演示了在 `CO` 中使用 `VISITNUM = 4`。

> [!question]- 题 5：如果一段评论同时涉及 `AE` 域的一条不良事件和 `CM` 域的一条合并用药，能否在一行 `CO` 里写 `RDOMAIN = "AE, CM"`？应该怎么处理？
> **绝对不行。** `RDOMAIN` 只能存一个两字符域代码（Section 8.5）。正确做法是：**在 `CO` 中拆成两行记录**（分配不同的 `COSEQ`），第一行挂 `AE` 记录，第二行挂 `CM` 记录。

> [!question]- 题 6：为什么 `CO` 有官方 Keys `STUDYID, USUBJID, IDVAR, COREF, CODTC`（IG 3.2.1），但实操写程序排序/防重时通常要用 `COSEQ`？
> 因为同一受试者完全可能有多条独立评论同时满足 `IDVAR=""`、`COREF=""`、`CODTC` 相同或空（如两段同日通用评论），此时官方自然键无法唯一区分行。`COSEQ` 是必填 Identifier，能绝对保证受试者内每行唯一。

> [!question]- 题 7：研究在源数据表里把 `AE` 的某条评论写在了 `AE` 表的 `AECOM` 字段里。映射成 SDTM 时，该放 `SUPPAE` 还是 `CO`？需要在 `RELREC` 里登记吗？
> 应放 **`CO`**（`RDOMAIN="AE"`, `IDVAR="AESEQ"`, `IDVARVAL=strip(put(AESEQ,best.))`），**不要**放 `SUPPAE`（Section 8.4.4 明确规定评论不放 `SUPP--`）。也**不需要**在 `RELREC` 里登记（Section 8.3）。

> [!question]- 题 8：IG 3.4 规范表里的 `COVAL` CDISC Notes 写着 `"See Assumption 3."`，而 Section 8.5 写着 `"CO assumptions #5"`，分别实际对应哪个 Assumption？
> 这是 IG 3.4 原文的两处编号笔误：`COVAL` 超 200 字符拆分规则实际在 **Assumption 4**；允许添加 Identifier/Timing 及通常不用的限定词清单实际在 **Assumption 6**。

---

## 相关笔记

- [[00_SDTM教程总索引]]
- [[03_域的分类与数据集结构]]
- [[04_变量角色与Core属性]]
- [[05_变量命名与派生规则]]
- [[06_日期时间与ISO8601]]
- [[07_受控术语与编码]]
- [[08_关系结构总览_SUPP_RELREC_POOLDEF]]
- [[CT_通用_基础受控术语]]
- [[DM_人口学]]
- [[AE_不良事件]]
- [[CM_合并用药]]
- [[EX_暴露]]
- [[VS_生命体征]]
- [[PE_体格检查]]
- [[SV_受试者访视]]
- [[SUPP_补充限定]]
- [[RELREC_记录关系]]
- [[DV_方案偏离]]
- [[DS_处置]]
- [[09_DefineXML与Pinnacle21]]
- [[10_版本差异_v3.3与v3.4]]
