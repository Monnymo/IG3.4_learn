---
title: SUPP 补充限定（Supplemental Qualifiers）
tags:
  - SDTM
  - SDTMIG34
  - 关系与补充结构
  - SUPP
  - Spec参考
category: 关系与补充结构
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
related:
  - "[[00_SDTM教程总索引]]"
  - "[[08_关系结构总览_SUPP_RELREC_POOLDEF]]"
  - "[[RELREC_记录关系]]"
  - "[[RELSUB_受试者关系]]"
  - "[[POOLDEF_池定义]]"
  - "[[FA_发现类About总论]]"
  - "[[CO_评论]]"
  - "[[SC_受试者特征]]"
  - "[[DM_人口学]]"
  - "[[SV_受试者访视]]"
created: 2026-12-06
updated: 2026-12-20
---

# SUPP 补充限定（Supplemental Qualifiers）

> [!summary] 定位：写 SUPP-- Spec 的单点参考手册（无需再翻 IG 3.4）
> - SDTM 不允许给标准域随便加列，`SUPP--` 就是“**给已有父记录补一个标准变量装不下的限定值**”的官方出口——**一行只装一个变量值**，靠 `QNAM` 竖着放。
> - 本文档完整收录 **SDTMIG v3.4 Section 8.4（PDF 第 431–434 页）**、**Section 4.5.3.2（p.55–56 超长文本）**、**Section 4.1.7 Rule 7（拆域命名）**、**Appendix C1（p.448）** 及 **Appendix E（p.452, p.459）** 的全部规范、**精确 10 个标准变量逐字规范**、**CT 摘要**、**何时不用 `SUPP--`（8.4.4）**、**官方案例与实战模板**。
> - Excel 可直接复制粘贴的 Spec 模板：[SUPP_Variables_IG34.csv](../11_Spec模板库/SUPP_Variables_IG34.csv)（UTF-8 with BOM，10 个标准变量，列头对齐 `DM_Variables_IG34.csv`）。

分类：关系与补充结构 ｜ 总索引：[[00_SDTM教程总索引]] ｜ 相关：[[08_关系结构总览_SUPP_RELREC_POOLDEF]]、[[RELREC_记录关系]]、[[FA_发现类About总论]]、[[CO_评论]]、[[SC_受试者特征]]

---

## 1. 定位与边界（放什么 / 不放什么）

SDTMIG v3.4 Section 8.4 明确：`SUPP--` 用于向**三大通用观察类（Events、Findings、Interventions）**、**`DM`（Demographics）** 和 **`SV`（Subject Visits）** 的父记录挂接两类信息：
1. **非标准变量（NSV）**：CRF 收集了但父域没有对应标准变量的限定字段（如 `AESOSP`、`QSLANG`）。
2. **主观归因（Attribution）**：特定评价者对某条（或某组）记录的主观分类/解释（如独立裁定委员会判定的临床意义）。

### 1.1 历史演进与命名规范（Section 8.4.2 p.433）

- **废弃单表 `SUPPQUAL`**：SDTMIG v3.1 引入的“所有域合并为一个 `suppqual.xpt`”的选项**已废弃（deprecated）**。
- **一域一表 `SUPP--`**：每个有补充变量的父域对应一个独立 `supp--.xpt`（如 `suppdm.xpt`、`suppae.xpt`、`supplb.xpt`）。
- **拆分域与超 8 位 `SQ` 缩写**：
  - 拆分域（Section 4.1.7 Rule 7 p.24）：数据集名带拆分标识（如 `SUPPQS36`、`SUPPFACM`），但内部 **`RDOMAIN` 仍必须填 2 字符域缩写**（`QS`、`FA`）！
  - **超 8 字符命名限制**：在 Associated Persons 场景下（如 `APFAMH`），`SUPPAPFAMH` 超过 SAS V5 的 8 字符限制，**仅在此情形下**将 `SUPP` 缩写为 **`SQ`**，即 **`SQAPFAMH`**（Appendix E p.453 亦注明 `SQ` 为 `SDTMIG-AP` 保留）。

### 1.2 Section 8.4.4：何时**不要**使用 `SUPP--`（PDF 第 434 页）

| ❌ 严禁放 `SUPP--` 的 4 类情形（IG 8.4.4 原文） | 应放位置 | 例子 |
| --- | --- | --- |
| ① 受试者级客观特征 | [[SC_受试者特征]] | 国籍（national origin）、双胎类型（twin type） |
| ② 发现类检查的解释（应作额外检项） | 原 Findings 域新建记录 | 心电图解释 `EGTESTCD="INTP"`（同 `EGGRPID`/`EGREFID`）；另注意 v3.4 已将 `--CLSIG` 提升为标准变量 |
| ③ 针对记录的自由文本评论 | [[CO_评论]] | 即使和父记录在同一张 CRF 行收集，评论也必须进 `CO` |
| ④ 与任何父域记录无直接关系的数据 | 另建通用观察类域或特殊用途域 | 独立的临床事件/测量发现 |

此外，**两条记录之间的关联**用 [[RELREC_记录关系]]，**受试者分析人群标志**（`ITT`、`SAFETY`、`PPROT`、`FULLSET`、`COMPLT`）按 DM Assumption 5 **严禁放 `SUPPDM`**，必须放 ADaM `ADSL`。

---

## 2. 数据集级元数据与物理结构（Datasets Spec 直接抄）

| 元数据属性 | 标准取值 | 备注 |
| --- | --- | --- |
| Dataset Name | `SUPP--`（如 `SUPPAE`、`SUPPDM`） | 一父域一表；超 8 位 `APFA` 域用 `SQ--` |
| Filename | `supp--.xpt` | SAS Transport V5 文件名小写 |
| Dataset Label | `Supplemental Qualifiers for [domain name]` | 如 `Supplemental Qualifiers for Adverse Events`（≤40 字符） |
| Class | `RELATIONSHIP` | 特殊用途关系结构（IG 结构代码常称 `SUPPQUAL`） |
| Structure | `One record per supplemental qualifier per related parent domain record(s)` | **Section 3.2.1 p.20 & Section 8.4.1 p.432 原文** |
| Purpose | `Tabulation` | 制表数据集 |
| Repeating | `Yes` | 同一 `USUBJID` 可有多行 |
| IsReferenceData | `No` | 依赖父域记录 |
| Primary Keys | `STUDYID, RDOMAIN, USUBJID, IDVAR, IDVARVAL, QNAM` | **前 6 列组合必须唯一** |
| 是否有 `DOMAIN` / `--SEQ` | **均没有** | 靠 `RDOMAIN` 标识父域；无 `SUPPSEQ` |
| 允许追加 Timing 变量？ | **严禁**（Section 4.1.3 p.22） | 严禁加入 `VISIT`/`VISITNUM`/`EPOCH` 等 |
| 标准变量总数 | **精确 10 个** | **Req 7 / Exp 3**；**全部为 `Char`（Char 10 / Num 0）** |

> [!important] `SUPPDM` 的唯一例外
> `DM` 一人一行，`STUDYID + RDOMAIN + USUBJID` 已足够唯一定位父记录，因此在 `suppdm.xpt` 中 **`IDVAR` 与 `IDVARVAL` 必须同时留空**（Section 8.4.1 p.433）。切勿填写 `IDVAR = "DMSEQ"`（`DM` 没有 `DMSEQ`）。

---

## 3. 10 个标准变量全量规范表（Variables Spec 直接抄）

> Excel Spec 直接复制：[SUPP_Variables_IG34.csv](../11_Spec模板库/SUPP_Variables_IG34.csv)（UTF-8 with BOM）。

### 3.1 功能分组速记（3 组共 10 个）

| 分组 | 包含变量 | 数量 |
| --- | --- | --- |
| ① 父记录定位键（Identifiers） | `STUDYID`、`RDOMAIN`、`USUBJID`、`IDVAR`、`IDVARVAL` | 5 |
| ② 补充变量定义与值（Topic / Qualifiers） | `QNAM`、`QLABEL`、`QVAL` | 3 |
| ③ 来源与评价者（Record Qualifiers） | `QORIG`、`QEVAL` | 2 |

### 3.2 官方物理顺序 10 变量逐字规范表（IG 3.4 p.432）

| # | Variable Name | 官方 Variable Label | Type | CT / Codelist / Format¹ | Role | Core | Spec 常用 Origin | 中文释义与 CDISC Notes 原文细则 |
| --: | --- | --- | --- | --- | --- | --- | --- | --- |
| 1 | `STUDYID` | Study Identifier | Char | — | Identifier | **Req** | Protocol | 父记录所属研究的唯一编号。 |
| 2 | `RDOMAIN` | Related Domain Abbreviation | Char | `(DOMAIN)` | Identifier | **Req** | Assigned | 父记录所在域的两字符缩写（`C66734`）。拆分域如 `SUPPFACM` 仍填 `"FA"`。 |
| 3 | `USUBJID` | Unique Subject Identifier | Char | — | Identifier | **Req** | Derived | 父记录所属受试者的唯一编号，必须与父域一致（不可为空）。 |
| 4 | `IDVAR` | Identifying Variable | Char | `*` | Identifier | Exp | Assigned | 父域中定位父记录的变量名（如 `--SEQ`、`--GRPID`、`QSCAT`）。**`SUPPDM` 留空**。 |
| 5 | `IDVARVAL` | Identifying Variable Value | Char | — | Identifier | Exp | Derived / Assigned | `IDVAR` 的取值（始终字符型）。**`SUPPDM` 留空**。 |
| 6 | `QNAM` | Qualifier Variable Name | Char | `*` | **Topic** | **Req** | Assigned | 补充变量短名（转置列名）。**≤8 字符**、不得以数字开头、仅含字母/数字/下划线。**v3.4 非 `DM` 规范加 2 字符域前缀**。 |
| 7 | `QLABEL` | Qualifier Variable Label | Char | — | Synonym Qualifier | **Req** | Assigned | `QNAM` 的长标签，**≤40 字符**。超长文本拆分规则见 3.4 节。 |
| 8 | `QVAL` | Data Value | Char | — | Result Qualifier | **Req** | CRF / Derived / Assigned / eDT | `QNAM` 的实际值（字符型），**严禁为空**（删除 null 行）。 |
| 9 | `QORIG` | Origin | Char | — | Record Qualifier | **Req** | Assigned | 数据来源。配合 Define-XML v2.1 时对齐 `Origin/@Type`（`Collected`、`Derived`、`Assigned`、`Protocol`）；旧例 `CRF`/`eDT` 采集内容应解释为 `Collected`。 |
| 10 | `QEVAL` | Evaluator | Char | `(EVAL)` | Record Qualifier | Exp | Assigned | 评价者角色（`C78735`）。**仅用于主观值**；客观收集或推导值留空。 |

> **IG 原文勘误提示**：IG 3.4 p.433 正文末尾曾笔误引用 `"guidelines provided in the CDISC Notes for QVAL"`，实际 `QNAM` 命名规则写在 `QNAM` 行的 CDISC Notes 中。

### 3.3 `QNAM` 命名铁律与 v3.4 全局域前缀规范

- **硬约束**：长度 **≤8 字符**；**不能以数字开头**（`1TEST` 非法）；仅限英文字母、数字、下划线；不得与父域已有变量重名（防止转置覆盖标准列）。
- **v3.4 全局规范（Appendix E p.452）**：**除 `DM` 等极少数例外外，SDTMIG v3.4 已将补充限定词 `QNAM` 全局更新为以 2 字符域缩写开头**（例如 `AE` 域用 `AESOSP`/`AETRTEM`，`PR` 域用 `PRREAS`）。
- 命名词根参考 **Appendix D: CDISC Variable-naming Fragments**（p.449–451，如 `REAS`、`HOSP`、`FL`、`OTH`、`ADJ` 等）。

### 3.4 `>200` 字符超长文本拆分 vs 多值分别存放（Section 4.5.3.2 p.55–56 核心考点！）

| 场景 | `QNAM` 规则 | `QLABEL` 规则 | 原因 |
| --- | --- | --- | --- |
| **超长文本 `>200` 字符拆分**（来自父域变量） | 首 200 字符放父域变量；后续每 200 字符放 `SUPP--`，在原变量名后追加 1 位数字（若原名已满 8 字符，如 `AEACNOTH`，替换末位为 `AEACNOT1`） | **保持原始标签，严禁加数字后缀！** | 它们在概念上是**同一个变量的同一个长值**，拆分仅因 SAS V5 200 字节限制 |
| **超长文本 `>200` 字符拆分**（本身是 `SUPP--` NSV） | 首段用**不带数字**的原名（如 `PRREAS`）；后续按词边界拆出 `PRREAS1`、`PRREAS2`…… | **保持原始标签，严禁加数字后缀！**（均填 `Reason`） | 同上 |
| **非结果限定词的多个独立值**（如不同评价者判定） | 使用**不同且唯一**的 `QNAM`（如 `AETRTEMI` / `AETRTEMA`） | **`QLABEL` 也必须唯一区分！**（如 `TE Flag, Inv` / `TE Flag, Adj`） | 它们代表**不同概念/不同来源**的变量值 |

> 特殊域 `>200` 对比（p.56）：`CO` 用 `COVAL`/`COVAL1..n`，`TS` 用 `TSVAL`/`TSVAL1..n`，`TI`/`IE` 在 `IETEST` 放有意义摘要并在元数据存全文。

### 3.5 `QORIG` 与 `QEVAL` 配对及 IG 原文争议说明

- `QORIG`：按 [CDISC Known Issue](https://www.cdisc.org/kb/known-issues/qorig-values-not-matching-define-xml-v2-1-origin-type-values)，与 **Define-XML v2.1** 配合时使用 `Collected`、`Derived`、`Assigned`、`Protocol`（旧例中的 `CRF`、`eDT` 采集内容应解释为 `Collected`，避免把采集渠道与 Origin Type 混写）。
- `QEVAL`：仅在**主观归因**（如 `QORIG = "Assigned"`）时填入评价者角色（如 `ADJUDICATION COMMITTEE`、`SPONSOR`、`STATISTICIAN`）；客观收集或纯算法推导**留空**。
- **CDISC 官方勘误**：IG v3.4 PDF §8.4.3 Example 1 Row 2（p.433）原印为 `QORIG="Derived"` 与 `QEVAL="SPONSOR"` 并存；**CDISC 官方勘误已将该行 `QEVAL` 更正为空（null）**（真实主观归因仍可填写评价者）。

---

## 4. 受控术语（CT）与 Appendix C1 摘要

### 4.1 绑定的 CDISC 官方代码表

| Codelist Name | NCI Code | Extensible | 绑定变量 | 说明 |
| --- | --- | --- | --- | --- |
| `DOMAIN` | `C66734` | Yes | `RDOMAIN` | 两字符父域缩写（如 `DM`、`AE`、`QS`、`SV`） |
| `EVAL` | `C78735` | Yes | `QEVAL` | 评价者角色，如 `ADJUDICATION COMMITTEE`、`SPONSOR`、`STATISTICIAN`、`DATABASE ADMINISTRATOR`、`CLINICAL COORDINATOR`（见 [[CT_通用_基础受控术语]]） |

### 4.2 Appendix C1: Supplemental Qualifiers Name Codes（p.448，v3.4 全量 3 条）

> **注意编号变更**：v3.3 中的 `Appendix C2` 在 v3.4 中已重编为 **`Appendix C1`**（原 `C1` TS Codes 已移除），且 `--CLSIG` 因提升为 Findings 标准变量被移除、`--REASOC` 提升为标准变量。

| `QNAM` | `QLABEL` | Applicable Domains |
| --- | --- | --- |
| `AESOSP` | `Other Medically Important SAE` | `AE` |
| `AETRTEM` | `Treatment Emergent Flag` | `AE` |
| `--REAS` | `Reason` | 非医学适应症的干预域原因，或话题非医学状况的特定事件域（如 `HO`） |

---

## 5. 官方规则与关键派生约定（Section 8.4）

1. **一父域一 `SUPP--` 数据集**（8.4.2），禁止使用已废弃的单表 `suppqual.xpt`。
2. **`QVAL` 严禁为空**（8.4.1）：从宽表转置产生的 null 行提交前必须删除。
3. **前 6 列唯一**（8.4）：`STUDYID + RDOMAIN + USUBJID + IDVAR + IDVARVAL + QNAM` 不可重复；多值拆 `QNAM` 或改用 `--GRPID`/`QSCAT` 等区分范围。
4. **`DM` 的 `SUPPDM` 留空 `IDVAR`/`IDVARVAL`**（8.4.1）。
5. **用 `--GRPID` 批量挂接**（8.4）：如同 `RELREC`，可给一组 `EG`/`LB`/`CM` 共享一条主观归因（如 `IDVAR="EGGRPID"`）。
6. **拆分域规则**（4.1.7 Rule 7）：数据集名可带拆分后缀（`SUPPFACM`），但 `RDOMAIN` 必须保持 2 字符 `FA`。
7. **超 8 位 `APFA` 域用 `SQ` 前缀**（8.4.2）：如 `SQAPFAMH`。
8. **禁止追加 Timing 变量**（4.1.3）。

---

## 6. 与其他域的关系

- **与 [[DM_人口学]]（`SUPPDM`）**：`IDVAR`/`IDVARVAL` 必须留空；存 `RACE1..n`、`CRACE1..n`、`RACEOTH`、`RACEREAS`、`ETHNIC1..n`、`ORIGSITE`；禁放 `ITT`/`SAFETY` 等人群标志。
- **与 [[SV_受试者访视]]（`SUPPSV`）**：IG Section 8.4 明确支持对 `SV` 使用 `SUPP--`（例如补充未纳入标准列的访视说明）。
- **与 [[FA_发现类About总论]]**：**属性 vs 独立观测**——给事件/干预补一个单一限定值进 `SUPP--`；有自己检项名、结果、日期的多项评估进 `FA`。
- **与 [[RELREC_记录关系]]**：**变量值 vs 记录关系**；`SUPP--` 自带父键，绝不用 `RELREC` 指回父域。
- **与 [[CO_评论]]**：自由文本评论进 `CO`，结构化限定值进 `SUPP--`。
- **与 [[SC_受试者特征]]**：受试者级客观特征（国籍、双胎类型）进 `SC`，不进 `SUPPDM`。
- **与 [[RELSPEC_相关样本_v3.4]] / [[GF_基因组学发现]] / [[BS_生物样本发现]] / [[BE_生物样本事件]]**：v3.4 新增域同样遵循 `supp--.xpt` 与 2 字符域前缀 `QNAM` 规范。

---

## 7. 官方完整示例记录

### 7.1 IG Section 8.4.3 Example 1：`suppae.xpt`（p.433）

| Row | STUDYID | RDOMAIN | USUBJID | IDVAR | IDVARVAL | QNAM | QLABEL | QVAL | QORIG | QEVAL |
| --: | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| 1 | 1996001 | AE | 99-401 | AESEQ | 1 | AESOSP | Other Medically Important SAE | Spontaneous Abortion | CRF | |
| 2 | 1996001 | AE | 99-401 | AESEQ | 1 | AETRTEM | Treatment Emergent Flag | N | Derived | |

> 注：Row 1 的 `CRF` 忠实保留原示例历史写法（配合 Define-XML v2.1 应解释/映射为 `Collected`）；Row 2 的 `QEVAL` 原排印版印为 `SPONSOR`，**已按 CDISC SDTMIG v3.4 Official Errata 更正为空（null）**。

### 7.2 IG Section 8.4.3 Example 2：`suppqs.xpt`（按 `QSCAT` 挂接问卷语言，p.434）

| Row | STUDYID | RDOMAIN | USUBJID | IDVAR | IDVARVAL | QNAM | QLABEL | QVAL | QORIG | QEVAL |
| --: | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| 1 | 1996001 | QS | 99-401 | QSCAT | BPI | QSLANG | Questionnaire Language | FRENCH | CRF | |
| 2 | 1996001 | QS | 99-401 | QSCAT | ADAS-COG | QSLANG | Questionnaire Language | FRENCH | CRF | |
| 3 | 1996001 | QS | 99-802 | QSCAT | BPI | QSLANG | Questionnaire Language | GERMAN | CRF | |
| 4 | 1996001 | QS | 99-802 | QSCAT | ADAS-COG | QSLANG | Questionnaire Language | GERMAN | CRF | |

### 7.3 IG Section 4.5.3.2 Example 3：`supppr.xpt` 超长文本拆分示范（p.56）

| Row | STUDYID | RDOMAIN | USUBJID | IDVAR | IDVARVAL | QNAM | QLABEL | QVAL | QORIG |
| --: | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| 1 | 12345 | PR | 99-123 | PRSEQ | 4 | PRREAS | Reason | *(前约 200 字符，按词边界断开)* | CRF |
| 2 | 12345 | PR | 99-123 | PRSEQ | 4 | PRREAS1 | Reason | *(剩余字符)* | CRF |

> **重点观察**：`QNAM` 为 `PRREAS` → `PRREAS1`，而两行的 `QLABEL` **完全相同，都是 `Reason`（不加数字后缀）**。

---

## 8. Spec 撰写与 SAS 编程实战手册

### 8.1 编写 `SUPP--` Spec 的 5 张表必检清单

| Spec 工作表 | 必检项 |
| --- | --- |
| **`Datasets`** | 按父域逐一声明 `SUPPDM`/`SUPPAE` 等；Class=`RELATIONSHIP`；Keys=`STUDYID, RDOMAIN, USUBJID, IDVAR, IDVARVAL, QNAM`。 |
| **`Variables`** | 精确 10 列全 `Char`；`QNAM` 长 `8`、`QLABEL` 长 `40`、`QVAL` 长 `200`；顺序完全一致。 |
| **`ValueLevel`（核心）** | **逐个 `QNAM`** 声明其 `QLABEL`、实际业务长度、数据类型、绑定 `CodeList`、`QORIG`（如 `CRF` 页码）及派生算法。 |
| **`Methods`** | 写明超 200 字符拆分规则、非 `DM` 2 字符域前缀规则及 `QVAL` 去空规则。 |
| **`CodeLists`** | `RDOMAIN` 绑定 `(DOMAIN)`、`QEVAL` 绑定 `(EVAL)`；各 `QNAM` 对应的业务 CT 在 `ValueLevel` 挂接。 |

### 8.2 SAS 安全生成 `SUPP--` 与超长拆分模板

本例的 `out=` 使用独立的 WORK 表名（如 `work.suppce`），成员名最多 28 个字符，以便追加 `_all`、`_chk` 和 `_dup`。发生重键时停止本次提交，核对所有同键行后重跑。若同名输出已存在，仍是旧版本，不可当作本次结果。

在本机 Pinnacle 21 的 FDA 2508.1 规则下，同一 SUPPCE 父记录重复使用同一 `QNAM` 会触发 `SD0086`（Warning）。本例为防止去重丢值，选择在生成输出前中止。

```sas
/* 1. 生成 SUPP-- 长文本拆分片段：
 *    - rdomain= 参数化父域两字符缩写（默认 AE，兼容跨任意 §8.4 支持域复用）；
 *    - qorig= 默认使用 Define-XML 2.1 对齐值 Collected；
 *    - _rem 按 max_rem_len 设置，默认 4000 字节。超出时停止；
 *    - 自动识别数值/字符型 IDVAR；
 *    - 提前预留后缀宽度并检查 QNAM 空名/非法字符/重名冲突（防止 ABCDEFG1 等后缀碰撞）。 */
%macro add_supp_long(out=, src=, rdomain=AE, idvar=AESEQ, qnam=, qlabel=, valvar=, qorig=Collected, qeval=, max_rem_len=4000);
%local dsid col kind rc _ndup;
%let dsid=%sysfunc(open(&src,i));
%if &dsid=0 %then %do;
    %put ERROR: Cannot open &src..;
    %return;
%end;
%let col=%sysfunc(varnum(&dsid,&idvar));
%if &col>0 %then %let kind=%sysfunc(vartype(&dsid,&col));
%let rc=%sysfunc(close(&dsid));
%if &col=0 %then %do;
    %put ERROR: IDVAR &idvar not found in &src..;
    %return;
%end;
data &out._all;
    length STUDYID $20 RDOMAIN $2 USUBJID $40 IDVAR $8 IDVARVAL $200
           QNAM $8 QLABEL $40 QVAL $200 QORIG $20 QEVAL $40
           _rem $&max_rem_len. _sfx $8 _qbase $8;
    set &src.;
    RDOMAIN = upcase("&rdomain.");
    IDVAR   = upcase("&idvar.");
    /* 按 IDVAR 真实类型安全字符化（避免字符分组键套用 best12.） */
    %if &kind=N %then %do;
        IDVARVAL=strip(put(&idvar,best32.));
    %end;
    %else %do;
        if lengthn(strip(&idvar))>200 then do;
            put 'ERROR: IDVARVAL 超长。' usubjid=;
            abort cancel;
        end;
        IDVARVAL=strip(&idvar);
    %end;

    QLABEL = "&qlabel.";   /* 超长拆分时保持原 Label，严禁加数字后缀 */
    QORIG  = "&qorig.";
    QEVAL  = "&qeval.";

    /* 检查源文本长度是否超过缓冲上限 */
    _len=lengthn(strip(&valvar));
    if _len>&max_rem_len then do;
        put 'ERROR: [SUPP_LONG] 源文本超过缓冲上限。' USUBJID= IDVARVAL= _len= "max_rem_len=&max_rem_len";
        abort cancel;
    end;
    _rem = strip(&valvar.);
    if missing(_rem) then delete; /* 严禁保留空 QVAL */

    _qbase = upcase(strip("&qnam."));
    _i = 0;
    do while (lengthn(_rem) > 0);
        if _i = 0 then QNAM = _qbase;
        else do;
            _sfx = strip(put(_i, best12.));
            /* 提前检查长度：若基名+后缀超过 8 字符，截断基名并在日志告警潜在碰撞风险 */
            if lengthn(_qbase) + lengthn(_sfx) <= 8 then
                QNAM = cats(_qbase, _sfx);
            else do;
                QNAM = cats(substr(_qbase, 1, 8 - lengthn(_sfx)), _sfx);
                put "WARN" "ING: [SUPP_LONG] 基名过长已截尾生成 QNAM（请核查与首段或他段是否重名，如 ABCDEFG1）: " _qbase= _i= QNAM=;
            end;
        end;
        if missing(QNAM) or not prxmatch('/^[A-Z_][A-Z0-9_]{0,7}$/', strip(QNAM)) then
            put "ERR" "OR: [SUPP_LONG] 非法或为空的 QNAM: " USUBJID= IDVARVAL= QNAM=;

        if lengthn(_rem) <= 200 then do;
            QVAL = _rem;
            _rem = "";
        end;
        else do;
            /* 按空格边界断开，避免劈开单词 */
            _pos = findc(reverse(substr(_rem, 1, 200)), " ");
            if _pos > 0 and _pos < 200 then _cut = 200 - _pos;
            else _cut = 200;
            QVAL = strip(substr(_rem, 1, _cut));
            _rem = strip(substr(_rem, _cut + 1));
        end;
        output;
        _i + 1;
    end;
    keep STUDYID RDOMAIN USUBJID IDVAR IDVARVAL QNAM QLABEL QVAL QORIG QEVAL;
run;

/* 2. 使用独立的工作表检查六列键。_all 保留全部生成行，_dup 保留同键的第二行及以后各行。 */
proc sort data=&out._all out=&out._chk nodupkey dupout=&out._dup;
    by STUDYID RDOMAIN USUBJID IDVAR IDVARVAL QNAM;
run;
proc sql noprint;
    select count(*) into :_ndup trimmed from &out._dup;
quit;
%if &_ndup > 0 %then %do;
    %put ERROR: [SUPP_DUP] &_ndup duplicate rows. Review &out._all and &out._dup.;
    %abort cancel;
%end;
data &out.;
    set &out._chk;
run;
%mend;
```

---

## 9. 跨表一致性勾稽矩阵

| 关联对象 | QC 必查勾稽规则 |
| --- | --- |
| **对应父域** | 每条非 `DM` 的 `SUPP--` 记录，按 `(STUDYID, USUBJID, IDVAR=IDVARVAL)` 必须在父域中命中 ≥1 条记录；无孤儿记录。 |
| **`DM` vs `SUPPDM`** | `SUPPDM.USUBJID` ⊆ `DM.USUBJID`；`IDVAR`/`IDVARVAL` 均为空；`RACE=MULTIPLE` 时必有 `RACE1..n`，`RACE=OTHER` 时必有 `RACEOTH`。 |
| **拆分域** | `SUPPFACM` 的 `RDOMAIN` 必须为 `"FA"`（非 `"FACM"`）。 |
| **`QNAM` 防冲突** | 所有 `QNAM` 不得与对应父域的任何现有变量重名；`QVAL` 非空行数为 100%。 |
| **Define-XML** | `SUPP--` 中出现的每一个唯一 `QNAM` 都必须在 `ValueLevel` Metadata 中完整定义，且 `QLABEL` 一致。 |

---

## 10. 常见错误清单 + Pinnacle 21 核查对照与 cSDRG 模板

| 典型错误 / P21 提示方向 | 常见触发原因 | 处理与 cSDRG 话术 |
| --- | --- | --- |
| `QVAL` 缺失 / 为空 | 宽转长未过滤空值 | **真错，必改**。提交前删除所有 `missing(QVAL)` 行。 |
| 前 6 列重复 | 同一父记录同一 `QNAM` 多行（如两评价者同名） | **真错，必改**。拆分为唯一 `QNAM` 与唯一 `QLABEL`。 |
| `QNAM` 超 8 位/数字开头/重名 | 命名不合规或缺少前缀规划 | **真错，必改**。遵循 ≤8 字符及 v3.4 2 字符域前缀。 |
| `QLABEL` 超 40 位或拆分加了数字 | 未按 Section 4.5.3.1/4.5.3.2 执行 | **真错，必改**。超长文本拆分时 `QLABEL` 必须一致且不加数字。 |
| `SUPPDM` 填了 `IDVAR="DMSEQ"` | 照搬其他域模板 | **真错，必改**。`SUPPDM` 的 `IDVAR` 与 `IDVARVAL` 留空。 |
| `SUPP--` 含 `CO` 评论或 `SC` 特征 | 违反 Section 8.4.4 | **真错，必改**。迁移至 `CO` / `SC`。 |
| `SUPPDM` 含 `SAFETY`/`ITT` | 违反 DM Assumption 5 | **真错，必改**。移入 ADaM `ADSL`。 |
| 客观推导值填了 `QEVAL` | 参考了 IG 8.4.3 Ex1 Row 2 | **建议修复或说明**。纯算法推导留空；若确需保留，在 cSDRG 说明评价角色含义。 |

---

## 11. SDTMIG v3.4 vs v3.3 差异清单（含 Appendix E p.452, p.459）

| 变更项 | SDTMIG v3.3 | SDTMIG v3.4 | 升级动作 |
| --- | --- | --- | --- |
| **全局 `QNAM` 域前缀** | 部分 `QNAM` 不带域前缀 | **全局更新**：除 `DM` 等极少数例外外，`QNAM` 开头统一加 **2 字符域缩写**（p.452） | 核查自定义及标准 `QNAM`，新项目统一加前缀 |
| **Appendix 编号** | `Appendix C2` | 重编为 **`Appendix C1`**（p.448, 459）；移除 `--CLSIG`（已晋升为 Findings 标准变量）；`--REASOC` 亦已在 p.454–455 晋升为标准变量（未列入最终 p.448 C1 表，尽管 p.459 变更日志误留 `"Added --REASOC"` 字样） | 优先用父域标准变量 `--CLSIG`/`--REASOC`，不再放 `SUPP--` |
| **`USUBJID` CDISC Notes** | 简短描述 | 同步其他域完整描述（p.459） | 更新 Define-XML / Spec 备注 |
| **`SV` 明确纳入支持** | 通用规则 | Section 8.4 明确列举 `(Events, Findings, Interventions), DM, and SV` | 如有 `SV` 非标列，合规建 `SUPPSV` |
| **`SQ` 缩写保留** | 规则存在 | Appendix E p.453 明确在 2.6 中将 `SQ` 登记为 `SDTMIG-AP` 保留代码 | `APFA` 域使用 `SQAPFA--` |

---

## 12. 原文页码速查与进阶自测题

### 12.1 原文页码速查（`SDTMIG_v3.4.pdf`）

| 内容 | PDF 页码 |
| --- | --- |
| Section 3.2.1 `SUPP--` 数据集级元数据与 Keys | 20 |
| Section 4.1.3 禁止添加 Timing 变量 | 22 |
| Section 4.1.7 Rule 7（拆分域 `SUPPFACM` 的 `RDOMAIN="FA"`） | 24 |
| Section 4.5.3.2 `>200` 字符文本拆分规范与 `PRREAS`/`PRREAS1` 示例 | 55–56 |
| Section 8.4 & 8.4.1 `SUPP--` 规范表（10 变量） | 431–433 |
| Section 8.4.2 废弃 `SUPPQUAL` 单表、`SUPP--` 与 `SQ` 命名 | 433 |
| Section 8.4.3 Example 1–2（`suppae.xpt` / `suppqs.xpt`） | 433–434 |
| Section 8.4.4 何时不使用 `SUPP--` | 434 |
| Appendix C1 `Supplemental Qualifiers Name Codes` | 448 |
| Appendix D 变量命名词根（Variable-naming Fragments） | 449–451 |
| Appendix E（全局域前缀与 `SUPP--` 修订历史） | 452, 459 |

### 12.2 进阶自测题（8 题，点击展开答案）

> [!question]- 题 1：`SUPPQUAL` 单表选项在 SDTMIG v3.4 中还允许提交吗？超 8 字符的 Associated Persons Findings About 补充数据集怎么命名？
> **不允许**（已自 v3.1 之后废弃），必须一父域一表命名为 `supp--.xpt`。若如 `SUPPAPFAMH` 超 8 字符，**仅在此情形**将 `SUPP` 缩为 `SQ`，即 `SQAPFAMH`。

> [!question]- 题 2：在 `SUPPDM` 中，`IDVAR`、`IDVARVAL` 与 `USUBJID` 分别怎么填？可以填 `IDVAR="DMSEQ"` 吗？
> `USUBJID` **必填（Req）**；`IDVAR` 和 `IDVARVAL` **必须留空**，严禁填 `DMSEQ`（`DM` 一人一行，无 `DMSEQ`）。

> [!question]- 题 3：某 `PR` 非标准限定词 `PRREAS`（Label: `Reason`）内容长达 350 字符，按 Section 4.5.3.2 拆分到 `SUPPPR` 后，两行的 `QNAM` 和 `QLABEL` 分别是什么？
> 第 1 行：`QNAM="PRREAS"`，`QLABEL="Reason"`；第 2 行：`QNAM="PRREAS1"`，`QLABEL="Reason"`（**`QLABEL` 不加数字后缀**，并在词边界断开）。

> [!question]- 题 4：如果是两个不同评价者对同一 `AE` 的“治疗中出现”判定（非超长文本），`QNAM` 和 `QLABEL` 该怎么写？
> **两者都必须唯一区分**：例如 `QNAM="AETRTEMI"`、`QLABEL="TE Flag, Investigator"` 和 `QNAM="AETRTEMA"`、`QLABEL="TE Flag, Adjudicator"`。

> [!question]- 题 5：v3.4 中对于 `QNAM` 的命名新增/强化了什么全局规范？
> 除 `DM` 等极少数例外外，**所有补充限定词 `QNAM` 开头应加上 2 字符域缩写**（Appendix E p.452），且须 ≤8 字符、字母开头、仅限字母/数字/下划线。

> [!question]- 题 6：根据 Section 8.4.4，哪些数据**不应**放进 `SUPP--`？（至少列 3 类）
> ① 受试者级客观特征（如国籍、双胎类型 → `SC`）；② 发现类解释（如 `EGTESTCD="INTP"` → 原域新增记录）；③ 自由文本评论（→ `CO`）；④ 与父域记录无关的数据（→ 另建域）。

> [!question]- 题 7：父域有 100 条 `AE`，其中仅 3 条有 `AESOSP` 值，其余 97 条为空。`suppae.xpt` 应有几行？
> **仅 3 行。** `QVAL` 为 Req 且严禁为空，转置产生的 null 行必须在提交前删除。

> [!question]- 题 8：v3.3 时代的 `SUPPLB` 里曾存 `LBCLSIG`（临床意义），v3.4 还需要放 `SUPPLB` 吗？
> **不需要。** SDTMIG v3.4 已将 `--CLSIG`（如 `LBCLSIG`、`EGCLSIG`）提升为 Findings 标准变量，直接放入父域即可；`Appendix C1` 也已移除 `--CLSIG`。

---

## 相关笔记

- [[00_SDTM教程总索引]]
- [[08_关系结构总览_SUPP_RELREC_POOLDEF]]
- [[RELREC_记录关系]]
- [[RELSUB_受试者关系]]
- [[POOLDEF_池定义]]
- [[RELSPEC_相关样本_v3.4]]
- [[DM_人口学]]
- [[SV_受试者访视]]
- [[AE_不良事件]]
- [[LB_实验室检查]]
- [[EG_心电图检查]]
- [[QS_问卷]]
- [[MB_微生物学样本]]
- [[FA_发现类About总论]]
- [[CO_评论]]
- [[SC_受试者特征]]
- [[CT_通用_基础受控术语]]
- [[09_DefineXML与Pinnacle21]]
- [[10_版本差异_v3.3与v3.4]]
