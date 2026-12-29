---
title: 08 关系结构总览：SUPP、RELREC、CO、POOLDEF、RELSUB、RELSPEC
tags:
  - SDTM
  - SDTMIG34
  - 基础
  - 关系
  - SUPP
  - RELREC
  - RELSUB
  - RELSPEC
  - POOLDEF
category: 基础
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
created: 2026-12-06
updated: 2026-12-20
related:
  - "[[00_SDTM教程总索引]]"
  - "[[07_受控术语与编码]]"
  - "[[09_DefineXML与Pinnacle21]]"
  - "[[SUPP_补充限定]]"
  - "[[RELREC_记录关系]]"
  - "[[CO_评论]]"
  - "[[POOLDEF_池定义]]"
  - "[[RELSUB_受试者关系]]"
  - "[[RELSPEC_相关样本_v3.4]]"
  - "[[FA_发现类About总论]]"
  - "[[SC_受试者特征]]"
  - "[[GF_基因组学发现]]"
  - "[[BS_生物样本发现]]"
  - "[[BE_生物样本事件]]"
---

# 08 关系结构总览：SUPP、RELREC、CO、POOLDEF、RELSUB、RELSPEC

> IG 对照　[IG 第 16 页](../../SDTMIG_v3.4.pdf#page=16)、[IG 第 429 页](../../SDTMIG_v3.4.pdf#page=429)、[IG 第 432 页](../../SDTMIG_v3.4.pdf#page=432)、[IG 第 438 页](../../SDTMIG_v3.4.pdf#page=438)、[IG 第 439 页](../../SDTMIG_v3.4.pdf#page=439) · [来源索引](../../SDTMIG_v3.4_来源索引.md)

> [!summary] 本篇定位：写 Spec 关系建模必查手册（完整对标 IG 3.4 Section 8.1–8.8，PDF p.427–440，外加 SDTM v2.0 `POOLDEF`）
> - 先问清数据本质：**是域内分组、非标准变量值、自由文本注释、记录/数据集关系、受试者池、受试者亲属关系，还是样本衍生谱系？**
> - **纠偏旧版遗漏与偏差**：
>   1. 补齐 **Section 8.4.4（何时不用 `SUPP--`）**、**Section 8.5（`CO` 关联父域）**、**Section 8.6（通用观察类/建新域/`FA` 判定六问，含 v3.4 新增 QRS 判定）**、**Section 8.3（`RELREC` 数据集级 `ONE`/`MANY`）**；
>   2. 明确单一 **`SUPPQUAL` 数据集早在 v3.1 后已废弃**，须按父域拆分为 `SUPP--`（超 8 字符时用 `SQ`）；
>   3. 精确核对 `SUPP--`（10 列）、`RELREC`（7 列）、`RELSUB`（5 列）、`RELSPEC`（6 列，v3.4 新增，`LEVEL` 为 **Num**）、`POOLDEF`（4 列，SDTM v2.0 模型结构）的全部变量名、顺序、Type、CT、Role 与 Core。

分类：基础 ｜ 总索引：[[00_SDTM教程总索引]] ｜ 上一篇：[[07_受控术语与编码]] ｜ 下一篇：[[09_DefineXML与Pinnacle21]]

---

## 1. 七种关系与扩展结构的分工总览

SDTM 通用观察类的标准变量无法覆盖临床试验收集的所有信息与关联。在 **IG 3.4 Section 8**（以及 **SDTM v2.0** 的 `POOLDEF`）中，共有 7 种核心机制各司其职：

| 机制 / 数据集 | IG / Model 章节 | 解决什么问题 | 粒度 | 关键标识变量 | 典型场景 |
|---|---|---|---|---|---|
| **`--GRPID`** | Section 8.1 | 同一受试者、同一域内的多条记录分组 | 域内记录组 | `--GRPID` | 联合用药方案、同一次 ECG 的多条测量 |
| **`RELREC`** | Section 8.2–8.3 | 跨域/域内对等记录关联，或拆分数据集级父子关系 | 记录对 / 数据集对 | `RDOMAIN` + `IDVAR`/`IDVARVAL` + `RELID` (+ `RELTYPE`) | AE 与 CM 因果关联；`TU`（`ONE`）与 `TR`（`MANY`） |
| **`SUPP--`** | Section 8.4 | 挂靠父域的非标准变量（NSV）值与主观归因 | 变量值 | `RDOMAIN` + `USUBJID` + `IDVAR`/`IDVARVAL` + `QNAM` | `AESOSP`（其他医学重要 SAE 说明）、`AETRTEM` |
| **`CO`** | Section 8.5 | 非结构化自由文本注释（可挂受试者/域/记录） | 评论条 | `RDOMAIN` + `IDVAR`/`IDVARVAL` (+ `COREF`) | CRF 上的自由文本备注、一般说明页 |
| **`RELSUB`** | Section 8.7 | 两名**研究受试者**（或池）之间的亲属/社会关系 | 双向受试者对 | `USUBJID`/`POOLID` + `RSUBJID` + `SREL` | 母婴研究、遗传病家系、双胞胎 |
| **`RELSPEC`** *(v3.4)* | Section 8.8 | 生物样本之间的**采集→等分→衍生谱系** | 样本标识 | `USUBJID` + `REFID` + `PARENT` + `LEVEL` | 组织样本拆分、提取 DNA/RNA |
| **`POOLDEF`** | SDTM v2.0 模型 | 无法归属单一受试者的**受试者池**成员定义 | 池×受试者 | `POOLID` + `USUBJID` (+ `APID`) | Pooled PK 混合血样、非临床笼内样本 |

> [!tip] 一句话定位口诀
> **域内打组用 `--GRPID`；缺变量/归因用 `SUPP--`；自由备注用 `CO`；记录/表间连线用 `RELREC`；受试者亲属用 `RELSUB`；样本谱系用 `RELSPEC`；多人混合测结果用 `POOLID` + `POOLDEF`。**

### Section 8 通用关联键（`IDVAR` 常用候选，PDF p.427）

所有关系结构都基于标准标识键 `STUDYID`、`DOMAIN`/`RDOMAIN`、`USUBJID`，记录级定位依赖 `IDVAR` 与 `IDVARVAL`。常见用作 `IDVAR` 的变量有：

- **`--SEQ`**：同一 `USUBJID` 在某域内的唯一记录序号（**注意专域例外**：`DM` 无 `DMSEQ`；`SV` 标准规范表无 `SVSEQ`、§5.5 假设 14 允许按需追加；`TSSEQ` 仅保证同一 `TSPARMCD` 内唯一；`RELREC` 无通用 `--SEQ`）。**仅适用于记录级关联，不可用于 Section 8.3 数据集级关系。**
- **`--REFID`**：申办方定义或外部系统标识（如实验室样本条码、ECG 编号），在所有通用观察类域均为 Permissible。
- **`--GRPID`**：同一 `USUBJID` 在某域内的分组标识（详见第 2 节）。

---

## 2. `--GRPID`：域内记录分组（Section 8.1，PDF p.428）

- 变量名为 `--GRPID`（如 `CMGRPID`、`EGGRPID`、`LBGRPID`），在所有通用观察类域中为 **Permissible**。
- **作用域严格限定在“同一 `USUBJID` + 同一域”内**：相同的 `--GRPID` 值在不同受试者或不同域之间**没有任何内在联系**。
- 申办方自定义取值，但若使用含业务语义的值（而非纯流水号），应在整个递交包内保持命名一致。
- **工程价值**：作为 `IDVAR` 引用时，可将 `RELREC`、`SUPP--`、`CO` 对一整组记录的关联**从多行压缩为 1 行**。

### IG 示例：`CMGRPID` 标识联合用药（PDF p.428）

| USUBJID | CMSEQ | CMGRPID | CMTRT | 说明 |
|---|---|---|---|---|
| 1234 | 1–3 | `COMBO THPY 1` | Med A / B / C | 受试者 1234 的第 1 组联合用药 |
| 1234 | 4–6 | `COMBO THPY 2` | Med D / E / F | 受试者 1234 的第 2 组联合用药 |
| 5678 | 1–3 | `COMBO THPY 1` | Med G / H / I | **取值同名但药物完全不同，跨受试者无语义** |
| 5678 | 4–6 | `COMBO THPY 2` | Med J / K / L | 受试者 5678 的第 2 组联合用药 |

---

## 3. `RELREC`：记录级与数据集级关系（Section 8.2–8.3，PDF p.429–431）

- **数据集结构**：`relrec.xpt`, Related Records — Relationship. **One record per related record, group of records or dataset**, Tabulation.
- **仅记录“收集到的”显式关系**：来源于 CRF 上的显式关联/勾选框，或 CRF 自身设计（如运动负荷试验期间采集的生命体征）。

### 3.1 `RELREC` 官方规范（7 列，PDF p.429）

| # | Variable Name | Variable Label | Type | CT / Codelist / Format | Role | Core | CDISC Notes 关键规则 |
|---|---|---|---|---|---|---|---|
| 1 | `STUDYID` | Study Identifier | Char | — | Identifier | **Req** | 研究唯一标识 |
| 2 | `RDOMAIN` | Related Domain Abbreviation | Char | `(DOMAIN)` | Identifier | **Req** | 相关记录所属父域代码（2 字符） |
| 3 | `USUBJID` | Unique Subject Identifier | Char | — | Identifier | **Exp** | **记录级关系必填；数据集级关系必须为空** |
| 4 | `IDVAR` | Identifying Variable | Char | `*` | Identifier | **Req** | 标识记录或合并键的变量名（如 `--SEQ`、`--GRPID`、`--LNKID`） |
| 5 | `IDVARVAL` | Identifying Variable Value | Char | — | Identifier | **Exp** | `IDVAR` 的值（**始终为字符型**，即使 `--SEQ` 为数值）；**数据集级关系必须为空** |
| 6 | `RELTYPE` | Relationship Type | Char | `(RELTYPE)` | Record Qualifier | **Exp** | **仅数据集级关系（8.3）使用**：取值 `ONE` 或 `MANY`；记录级关系留空 |
| 7 | `RELID` | Relationship Identifier | Char | — | Record Qualifier | **Req** | 同一 `USUBJID` 内唯一的关系 ID（数据集级为全局）；相同 `RELID` 的行互相关联 |

### 3.2 对等记录关系（Section 8.2.2 三大示例，PDF p.430）

同一受试者 `123456` 的不良事件（`AESEQ=5`）与 2 条伴随用药（`CMSEQ=11, 12`）及 2 条实验室结果（`LBSEQ=47, 48`）关联：

- **Example 1（两条独立关系）**：AE 与 2 条 CM 构成 `RELID = 1`，AE 与 2 条 LB 构成 `RELID = 2`（共 6 行），**表示 CM 与 LB 之间没有采集到直接关系**。
- **Example 2（一条共同关系）**：5 条记录全部赋予 `RELID = 1`（共 5 行），**表示 CM、LB 与 AE 三者互相均有关系**。
- **Example 3（配合 `CMGRPID` 压缩）**：若 2 条 CM 已有 `CMGRPID = COMBO1`，则第 2–3 行合并为 1 行：`CM | 123456 | CMGRPID | COMBO1 | | 1`（共 4 行）。

### 3.3 数据集级关系（Section 8.3，PDF p.430–431）

当申办方必须将关联信息拆入两个或多个数据集（如肿瘤评估 [[TU_肿瘤识别]] 与 `TR`），且审阅时需合并解释时使用。

- **规则 1**：`USUBJID` 和 `IDVARVAL` **必须为空**（代表整表之间的结构关系）。
- **规则 2**：**`IDVAR` 绝不能用 `--SEQ`**（`--SEQ` 仅在单受试者单域内有意义），通常使用 **`--LNKID`、`--LNKGRP`、`--GRPID`、`--SPID`、`--REFID`**。
- **规则 3**：**无需**把 `SUPP--` 或 `CO` 写入 `RELREC`（因为它们本身已携带父域主键）。
- **`RELTYPE` 三种组合**：
  1. **`ONE` 与 `ONE`**：无层级关系，同一 `USUBJID` 下两侧各最多 1 条匹配。
  2. **`ONE` 与 `MANY`**：父子层级关系（最常用）。
  3. **`MANY` 与 `MANY`**：罕见且难于合并，常提示并非用于标准 merge/join（如 `PP` 与 `PC`）。

**IG §8.3.1 历史示例：`TU`（`ONE`）→ `TR`（`MANY`）（PDF p.431）**：

| STUDYID | RDOMAIN | USUBJID | IDVAR | IDVARVAL | RELTYPE | RELID |
|---|---|---|---|---|---|---|
| EFC1234 | TU | | `TULNKID` | | `ONE` | 1 |
| EFC1234 | TR | | `TRLNKID` | | `MANY` | 1 |

> [!note] §1.5 勘误与肿瘤专域说明
> CDISC 官方勘误已将 §1.5 通用说明中 `RELTYPE = MANY` 侧更正为 `--LNKGRP`（而非 `--LNKID`），并说明 v3.4 部分历史示例尚未系统同步。但在肿瘤专域（TR Assumptions 1–2，p.352）中，`TULNKID` ↔ `TRLNKID` 用于标识同一病灶，而 `TRLNKGRP` 专门用于将测量组链接到 `RS.RSLNKGRP`；因此**切勿**将 `TU-TR` 的 `TRLNKID` 机械替换为 `TRLNKGRP`。

详见 [[RELREC_记录关系]]。

---

## 4. `SUPP--`：补充限定数据集（Section 8.4，PDF p.431–434）

SDTM **禁止在标准域中私自新增列**。所有非标准变量（NSV）及其取值、以及基于记录的客观/主观归因（attribution），均通过独立的 `SUPP--` 数据集关联回通用观察类域、`DM` 或 `SV`。

> [!warning] 纠偏：`SUPPQUAL` 单表已废弃！（Section 8.4.2，PDF p.433）
> SDTMIG v3.1 引入的单一 `SUPPQUAL` 数据集选项已**正式废弃（deprecated）**。必须按父域一一拆分提交，如 `suppdm.xpt`、`suppae.xpt`、`suppfamh.xpt`。
> **唯一缩写例外**：关联人员（Associated Persons）的拆分域若加 `SUPP` 超过 8 字符（如 `SUPPAPFAMH`），仅在此场景将 `SUPP` 缩写为 **`SQ`**（即 **`SQAPFAMH`**）。

### 4.1 `SUPP--` 官方规范（10 列，PDF p.432）

数据集结构：`supp--.xpt`, Supplemental Qualifiers for [domain name] — Relationship. **One record per supplemental qualifier per related parent domain record(s)**, Tabulation.

| # | Variable Name | Variable Label | Type | CT / Codelist / Format | Role | Core | CDISC Notes 关键规则 |
|---|---|---|---|---|---|---|---|
| 1 | `STUDYID` | Study Identifier | Char | — | Identifier | **Req** | 父记录研究标识 |
| 2 | `RDOMAIN` | Related Domain Abbreviation | Char | `(DOMAIN)` | Identifier | **Req** | 父域 2 字符缩写（拆分域的 `SUPP--` 仍必须填 2 字符域代码，如 `QS`、`FA`，见 IG 4.1.7 Rule 7） |
| 3 | `USUBJID` | Unique Subject Identifier | Char | — | Identifier | **Req** | 父记录受试者标识 |
| 4 | `IDVAR` | Identifying Variable | Char | `*` | Identifier | **Exp** | 定位父记录的变量名（如 `--SEQ`、`--GRPID`、`QSCAT`）；**`SUPPDM` 必须为空** |
| 5 | `IDVARVAL` | Identifying Variable Value | Char | — | Identifier | **Exp** | `IDVAR` 的值（字符型）；**`SUPPDM` 必须为空** |
| 6 | `QNAM` | Qualifier Variable Name | Char | `*` | **Topic** | **Req** | 补充变量短名：**≤8 字符**，不能数字开头，仅限字母/数字/下划线 |
| 7 | `QLABEL` | Qualifier Variable Label | Char | — | **Synonym Qualifier** | **Req** | 补充变量标签：**≤40 字符** |
| 8 | `QVAL` | Data Value | Char | — | **Result Qualifier** | **Req** | 取值；**严禁为空**（转置产生的空值行必须在提交前删除） |
| 9 | `QORIG` | Origin | Char | — | **Record Qualifier** | **Req** | 来源。配合 Define-XML 2.1 时对齐 Origin Type（`Collected`、`Derived`、`Assigned`、`Protocol`）；旧例 `CRF`/`eDT` 采集值应解释为 `Collected` |
| 10 | `QEVAL` | Evaluator | Char | `(EVAL)` | **Record Qualifier** | **Exp** | 评价者角色；**客观采集/派生数据必须为空**，仅主观归因填写（如 `SPONSOR`、`ADJUDICATION COMMITTEE`） |

### 4.2 关键建模规则与示例

- **前 6 列唯一性铁律**：`STUDYID + RDOMAIN + USUBJID + IDVAR + IDVARVAL + QNAM` 的组合必须全局唯一！若两人（如研究者与独立裁定委员会）均给出“治疗期出现标志”，**不得共用同一个 `QNAM`**，须拆为不同 `QNAM`（如 `AETRTEMI`、`AETRTEMA`），避免转置回父表时覆盖丢数。
- **`SUPPDM` 例外**：`DM` 一人一行，故 `SUPPDM` 的 `IDVAR` 与 `IDVARVAL` 均留空。
- **支持分组键作 `IDVAR`**：除了 `--SEQ`，还可用 `--GRPID` 或类别变量（如 `QSCAT`）一次挂靠多条父记录。
- **超过 200 字符的文本（§4.5.3.2）**　父域标准变量保留首段，续段按规则写入 `SUPP--`。非标准限定词从首段起即在 `SUPP--`。续段 QNAM 加序号，原名满 8 字符时替换末位。拆分同一文本的 QLABEL 不加数字。

> **中文与传输容量**　[IG 第 28 页](../../SDTMIG_v3.4.pdf#page=28)、[IG 第 55 页](../../SDTMIG_v3.4.pdf#page=55)–56 用字符数描述标签和文本。输出 XPT V5 时另按交付编码校验字节容量。标签字段 40 字节，字符值每列至多 [200 字节](../../SDTMIG_v3.4_来源文件/SAS_KB0041592.html)。UTF-8 中常用汉字通常占 3 字节，部分字符占 4 字节。按完整字符和语义边界拆分，核对每段字节数和回拼结果。见 [SAS XPT 布局 第 5 页](../../SDTMIG_v3.4_来源文件/SAS_XPT.pdf#page=5)–6、[FDA TCG 第 21 页](../../SDTMIG_v3.4_来源文件/FDA_TCG.pdf#page=21)。
- **Appendix C1 标准 `QNAM`**：`AESOSP`（Other Medically Important SAE，适用 `AE`）、`AETRTEM`（Treatment Emergent Flag，适用 `AE`）、`--REAS`（Reason，用于非医学适应症原因，如 `PRREAS`）。

**IG 示例 1：`SUPPAE`（`IDVAR = AESEQ`，PDF p.433）**

| STUDYID | RDOMAIN | USUBJID | IDVAR | IDVARVAL | QNAM | QLABEL | QVAL | QORIG | QEVAL |
|---|---|---|---|---|---|---|---|---|---|
| 1996001 | AE | 99-401 | `AESEQ` | `1` | `AESOSP` | Other Medically Important SAE | Spontaneous Abortion | CRF | |
| 1996001 | AE | 99-401 | `AESEQ` | `1` | `AETRTEM` | Treatment Emergent Flag | N | Derived | |

> 本节示例保留 `QORIG=CRF` 的历史写法。配合 Define-XML 2.1 时，直接采集的数据用 `Collected`。本例第 2 行的 `QEVAL` 已按 CDISC 勘误由 `SPONSOR` 改为空。

**IG 示例 2：`SUPPQS`（`IDVAR = QSCAT`，PDF p.434）**

| STUDYID | RDOMAIN | USUBJID | IDVAR | IDVARVAL | QNAM | QLABEL | QVAL | QORIG | QEVAL |
|---|---|---|---|---|---|---|---|---|---|
| 1996001 | QS | 99-401 | `QSCAT` | `BPI` | `QSLANG` | Questionnaire Language | FRENCH | CRF | |
| 1996001 | QS | 99-401 | `QSCAT` | `ADAS-COG` | `QSLANG` | Questionnaire Language | FRENCH | CRF | |

### 4.3 何时**不要**使用 `SUPP--`（Section 8.4.4，PDF p.434）

> [!caution] 四大禁区（写 Spec 时最容易被 P21 和 FDA 审阅退回的误用！）
> | ❌ 错误放进 `SUPP--` 的数据 | ✅ 正确归属 |
> |---|---|
> | 受试者级客观特征（如籍贯/民族起源、双胞胎类型） | 放入 **[[SC_受试者特征]]**（Subject Characteristics）域 |
> | Findings 域的整体判读/解释（如 ECG 总体判读） | 在原域新增一条检验记录（如 `EGTESTCD = "INTP"`），并用相同 `EGGRPID`/`EGREFID` 关联整组测量（见 Section 4.5.5） |
> | 与记录相关的自由文本评论（即使 CRF 与主表在同一行） | 放入 **[[CO_评论]]**（Comments）特殊用途域 |
> | 与父域记录**不直接相关**的独立观测数据 | 新建或放入独立的通用观察类域 / 特殊用途域（如 `FA`） |

详见 [[SUPP_补充限定]]。

---

## 5. `CO`：关联父域的自由文本评论（Section 8.5，PDF p.434–435）

`CO`（Comments）特殊用途域存放非结构化自由文本注释，复用与 `SUPP--` 完全一致的父域定位键（`STUDYID`、`RDOMAIN`、`USUBJID`、`IDVAR`、`IDVARVAL`；详见 [[CO_评论]]，共 13 个标准列，主键 `COVAL` 为 Topic）。

### 三种关联层级（`STUDYID`、`USUBJID`、`DOMAIN="CO"` 始终必填）

| 关联层级 | 典型来源 | `RDOMAIN` | `IDVAR` | `IDVARVAL` |
|---|---|---|---|---|
| 1. 仅关联受试者整体 | 独立的通用评论日志页（Log-style CRF） | 空 | 空 | 空 |
| 2. 关联受试者某整个域 | “AE 页面总体备注” | `CO.RDOMAIN` 填被评论域的两字符代码，如 `AE`。若数据集拆分，仍填域代码，如 `QS` | 空 | 空 |
| 3. 关联特定记录或记录组 | 某条 AE 或某组联合用药的备注 | 父域代码（如 `CM`） | 如 `AESEQ` / `CMGRPID` | 如 `5` / `COMBO1` |

- **补充定位手段**：无法仅靠上述键表达时，可用 `COREF` 填写 CRF 页码或模块名，并可按 Section 5.1 Assumption 5 添加 Timing 变量（如 `VISITNUM`、`VISIT`）。
- **单域限制**：因为每行 `RDOMAIN` 只能填 **1 个值**，若同一条注释同时关联多个域的记录，必须在 `CO` 中**重复该注释行**，分别指向各自父域。

---

## 6. 数据归属判断法则（Section 8.6，PDF p.435–437）

写 Spec 遇到陌生 CRF 页时，按 IG 3.4 Section 8.6 三步决策：

### 6.1 判定通用观察类（Section 8.6.1）

**优先看业务语义，切勿被物理表格结构误导！**（例如：即使没收集起止日期，`MH` 病史仍属于 Events；运动负荷试验过程是干预，但测得的生理指标是 Findings。）

- **Interventions（干预类）**：施加给受试者、**预期产生生理效应**的措施（如 `EX`、`CM`、`PR`）。
- **Events（事件类）**：受试者身上**自发发生**的事件/医学状况（如 `AE`、`MH`、`CE`、`DS`）。新 Events 域只用于明确**不是 AE** 的事件。
- **Findings（发现类）**：在受试者整体或其标本上执行的**测量、检查、评估**（如 `VS`、`LB`、`EG`、`PE`）。

### 6.2 何时合入旧域 vs 新建/拆分域（Section 8.6.2）

- **结构相同 → 合入现有域**，用 `--CAT` / `--SCAT` / `--SPEC` 区分（如所有符合标准的问卷归入 `QS` 用 `QSCAT` 区分；尿液检查归入 `LB` 用 `LBSPEC` 区分）。
- **主题/数据结构不同 → 拆为多个域**（如 `PC` 存“浓度-时间点”曲线数据，`PP` 存 AUC/Cmax/半衰期等参数数据，二者粒度与结构完全不同）。

### 6.3 区分 Interventions / Events / Findings / FA 六问表（Section 8.6.3，PDF p.436–437）

| 诊断问题 | 回答解读 |
|---|---|
| 1. 这是带单位等的**测量值**吗？ | **是** → Findings（若测量的是事件某方面，考虑 `FA`）；**否** → 不确定 |
| 2. 数据采自**每次访视表单**还是**全程日志页（Log form）**？ | **Log form**（跨研究持续填写）→ 多为 Events / Interventions；**单次访视采集** → 多为计划性 Findings（但初访可能含既往事件/干预） |
| 3. 采集的是什么**日期/时间**？ | **起止日期** → 多为 Events / Interventions；**评估日期** → 多为 Findings；与常规访视日期不同 → 多为独立事件/干预或病史 |
| 4. 是否采集**原始文本并编码**？ | **是** → 多为 Events / Interventions（编码的是 **Topic** 变量，如 `AETERM`）；注意 Findings 异常发现也可能编码，但编码的是 **Result**！**否** → 不确定 |
| 5. 若是关于事件的数据，它**适用于事件整体**吗？ | **是** → 传统 Events 域记录；**否**（存在多次基于时间的评估，如快照/切片）→ **`FA`**（Findings About） |
| 6. 是否符合 **QRS（问卷/评级/量表）** 标准？*(v3.4 新增)* | 若符合 CDISC QRS 定义，即使评估症状且看似“关于事件”，也优先归入 **`QS` / `FT` / `RS`**，而非 `FA`！（仅用视觉模拟尺等形式本身不自动构成 QRS） |

### 6.4 事件相关额外数据的最后二选一（PDF p.437）

1. **它是与事件相关的“另一项发现或干预”**（如发烧 102°F 吃了阿司匹林）→ 体温放 `VS`，阿司匹林放 `CM`，发烧放 `AE`，用 **`RELREC`** 互联。
2. **它是“关于事件本身”的属性**：
   - 能用 `SUPP--`（适用于事件整体且单变量即可表达）→ **优先 `SUPP--`**；
   - 不适合 `SUPP--`（满足 **FA Criterion 1–3**：时间粒度不同于事件整体 / 需单位或方法等多变量表达 / 预定义 AE 探查问项的 Y/N/NOT DONE）→ 放入 **[[FA_发现类About总论]]**。

---

## 7. `RELSUB`：受试者之间的关系（Section 8.7，PDF p.437–439）

数据集结构：`relsub.xpt`, Related Subjects — Relationship. **One record per relationship per related subject per subject**, Tabulation.

### 7.1 `RELSUB` 官方规范（5 列，PDF p.438）

| # | Variable Name | Variable Label | Type | CT / Codelist / Format | Role | Core | CDISC Notes 关键规则 |
|---|---|---|---|---|---|---|---|
| 1 | `STUDYID` | Study Identifier | Char | — | Identifier | **Req** | 研究唯一标识 |
| 2 | `USUBJID` | Unique Subject Identifier | Char | — | Identifier | **Exp** | 与 `POOLID` **二选一互斥**；若研究不用 `POOLID` 则每行必填 |
| 3 | `POOLID` | Pool Identifier | Char | — | Identifier | **Perm** | 池标识；填写则 `USUBJID` 必须为空且必须提交 `POOLDEF` |
| 4 | `RSUBJID` | Related Subject or Pool Identifier | Char | — | Identifier | **Req** | 关联受试者的 `USUBJID`（须在 `DM` 中存在）或池的 `POOLID` |
| 5 | `SREL` | Subject Relationship | Char | `(RELSUB)` | Record Qualifier | **Req** | `USUBJID`/`POOLID` 相对于 `RSUBJID` 的身份。母亲在左、孩子在右时填 `MOTHER, BIOLOGICAL` |

### 7.2 关键 Assumptions 与双向成对铁律（PDF p.438–439）

- **双方必须都是研究受试者**；若一方是非受试者亲属，绝不可放 `RELSUB`，只能走 `APRELSUB`。
- **必须成对双向记录（2 条记录/关系）**：如母亲对孩子写 `MOTHER, BIOLOGICAL`，同时孩子对母亲写 `CHILD, BIOLOGICAL`。若两人有 **2 种关系**（如姨妈兼乳母），则须写 **4 行**。
- **`SREL` 不得丢失颗粒度**：若原始收集 `"brother"`，不能粗化为 `"RELATIVE, FIRST DEGREE"`。

**IG 示例：`HEM021` 血友病研究（母亲 `001` 与异卵双胞胎 `002`、`003`，共 6 行）**

| STUDYID | USUBJID | RSUBJID | SREL |
|---|---|---|---|
| HEM021 | HEM021-001 | HEM021-002 | `MOTHER, BIOLOGICAL` |
| HEM021 | HEM021-001 | HEM021-003 | `MOTHER, BIOLOGICAL` |
| HEM021 | HEM021-002 | HEM021-001 | `CHILD, BIOLOGICAL` |
| HEM021 | HEM021-002 | HEM021-003 | `TWIN, DIZYGOTIC` |
| HEM021 | HEM021-003 | HEM021-001 | `CHILD, BIOLOGICAL` |
| HEM021 | HEM021-003 | HEM021-002 | `TWIN, DIZYGOTIC` |

详见 [[RELSUB_受试者关系]]。

---

## 8. `RELSPEC`：相关样本与谱系（v3.4 新增，Section 8.8，PDF p.439–440）

> [!note] 来源与修订状态（SDTMIG v3.4 Appendix E，PDF p.439, 459）
> `BE`、`BS` 与 `RELSPEC` 在 v3.4 中迁自临时版 **SDTMIG-PGx（2015-05-26）**（随 v3.4 发布准备退役 PGx 指南），目前仍在大幅修订以纳入未来版本。

数据集结构：`relspec.xpt`, Related Specimens — Relationship. **One record per specimen identifier per subject**, Tabulation.

### 8.1 `RELSPEC` 官方规范（6 列，PDF p.439）

| # | Variable Name | Variable Label | Type | CT / Codelist / Format | Role | Core | CDISC Notes 关键规则 |
|---|---|---|---|---|---|---|---|
| 1 | `STUDYID` | Study Identifier | Char | — | Identifier | **Req** | 研究唯一标识 |
| 2 | `USUBJID` | Unique Subject Identifier | Char | — | Identifier | **Req** | 受试者唯一标识 |
| 3 | `REFID` | Specimen ID | Char | — | Identifier | **Req** | 样本标识（`USUBJID` 内唯一，关联 [[BS_生物样本发现]] / [[BE_生物样本事件]] / [[GF_基因组学发现]] 中的 `--REFID`） |
| 4 | `SPEC` | Specimen Type | Char | `(SPECTYPE)(GENSMP)` | Variable Qualifier | **Perm** | 样本类型（Assumptions 另列 **`SPEC (C77529)`**、**`SPECTYPE (C78734)`**、**`GENSMP (C111114)`** 三套 CT 可按需选用） |
| 5 | `PARENT` | Specimen Parent | Char | — | Identifier | **Exp** | 父样本的 `REFID`（**原始采集样本留空**） |
| 6 | `LEVEL` | Specimen Level | **Num** | — | Variable Qualifier | **Req** | 谱系代数（**数值型**；`1` = 原始采集样本，`2`/`3`… = 等分/衍生样本） |

### 8.2 关键 Assumptions 与 IG 示例（PDF p.440）

- 仅用于管理**样本之间**的谱系关系，不得替代 `RELREC` 管理其他域的关系。
- **`LEVEL = 1` 且 `PARENT` 为空**代表原始采集样本；其余均为衍生样本。

| STUDYID | USUBJID | REFID | SPEC | PARENT | LEVEL |
|---|---|---|---|---|---|
| ABC-123 | 001-01 | `SPC-001` | TISSUE | | `1` |
| ABC-123 | 001-01 | `SPC-001-A` | TISSUE | `SPC-001` | `2` |
| ABC-123 | 001-01 | `SPC-001-B` | TISSUE | `SPC-001` | `2` |
| ABC-123 | 001-01 | `SPC-001-B-1` | DNA | `SPC-001-B` | `3` |
| ABC-123 | 001-01 | `SPC-003` | TISSUE | | `1` |
| ABC-123 | 001-01 | `SPC-003-A` | RNA | `SPC-003` | `2` |

详见 [[RELSPEC_相关样本_v3.4]]。

---

## 9. `POOLDEF`：受试者池定义（SDTM v2.0 模型结构，非 IG 域章节）

> [!important] 为什么 IG 3.4 目录里找不到 `POOLDEF`？
> `POOLDEF` 属于 **SDTM Model（v2.0）** 的关系结构，不在 SDTMIG v3.4 的域章节中单独列出，因此**没有 IG 的 `Core` 列、没有 `DOMAIN` 列、没有 `--SEQ`**；但只要提交数据中任何域使用了 `POOLID`，就**必须配套提交 `pooldef.xpt`**。

| # | Variable Name | Variable Label | Type | Role | Core（Model 无 Core 列） | 说明 |
|---|---|---|---|---|---|---|
| 1 | `STUDYID` | Study Identifier | Char | Identifier | — | 研究唯一标识 |
| 2 | `POOLID` | Pool Identifier | Char | Identifier | — | 池 ID（研究内唯一；如 `POOL-A-01`） |
| 3 | `USUBJID` | Unique Subject Identifier | Char | Identifier | — | 池内受试者 ID（每成员 1 行，须在 `DM` 中存在） |
| 4 | `APID` | Associated Persons Identifier | Char | Identifier | — | 关联人员池成员 ID（普通受试者池通常为空） |

- **最易混铁律**：
  - 在 **`PC` 等观测域**中：`USUBJID` 与 `POOLID` **严格互斥二选一**（池级结果填 `POOLID`，`USUBJID` 必须为空）；
  - 在 **`POOLDEF` 本身**中：`POOLID` 与 `USUBJID` **同时有值**（映射“这个池里包含哪个受试者”）。
- 详见 [[POOLDEF_池定义]]。

---

## 10. 关系建模选择决策树

```mermaid
flowchart TD
    A["标准域变量放不下的数据 / 关系"] --> B{"是同受试者、同域内分组?"}
    B -- 是 --> C["--GRPID (Section 8.1)"]
    B -- 否 --> D{"是受试者池(结果无法归属个体)?"}
    D -- 是 --> E["POOLID + POOLDEF (SDTM v2.0)"]
    D -- 否 --> F{"是受试者间的亲属/社会关系?"}
    F -- 是 --> G["RELSUB (Section 8.7; 非受试者走 APRELSUB)"]
    F -- 否 --> H{"是样本间的衍生/等分谱系?"}
    H -- 是 --> I["RELSPEC (v3.4, Section 8.8)"]
    H -- 否 --> J{"是非结构化自由文本备注?"}
    J -- 是 --> K["CO (Section 8.5)"]
    J -- 否 --> L{"是两条记录或两张表之间的关系?"}
    L -- 是 --> M["RELREC (8.2 记录级 / 8.3 数据集级 ONE·MANY)"]
    L -- 否 --> N{"满足 8.4.4 禁区或 FA 准则?"}
    N -- "客观特征" --> O["SC 域"]
    N -- "Findings 总体判读" --> P["原域新增 --TESTCD=INTP"]
    N -- "多次评估/需单位/预定义 AE 探查" --> Q["FA 域 (或 QRS)"]
    N -- "属于父域单值属性/主观归因" --> R["SUPP-- (Section 8.4)"]
```

---

## 11. 常见错误对照与 Pinnacle 21（P21）核查点

| # | 常见错误 | 正确做法 | 典型 P21 核查方向 |
|---|---|---|---|
| 1 | 仍提交单表 `SUPPQUAL.xpt` | 按父域拆分 `SUPP--`（超长用 `SQ`） | 数据集名 / Domain 结构校验 |
| 2 | `SUPP--` 中出现 `QVAL` 为空的记录 | 提交前删除所有 `QVAL` 为空的行 | Required 变量为空 / `SUPP--` 完整性 |
| 3 | `SUPPDM` 填写了 `IDVAR = DMSEQ` | `DM` 一人一行，`IDVAR` 与 `IDVARVAL` 均留空 | `SUPPDM` 键关联失败（找不到父记录） |
| 4 | `SUPP--` 两个评估者共用同一 `QNAM` | 拆为不同 `QNAM`（确保前 6 列唯一） | `SUPP--` 主键重复错误 |
| 5 | 客观采集/派生数据填了 `QEVAL` | 仅主观归因填 `QEVAL`，客观数据留空 | `QEVAL` 业务一致性检查 |
| 6 | 把 `SC` 特征、ECG 判读、自由评论放进 `SUPP--` | 分别放入 `SC`、`EG`（`INTP`）、`CO`（Section 8.4.4） | 审阅合规 / 语义归属核查 |
| 7 | `RELREC` 的 `IDVARVAL` 存数值型 | 全部转字符型（无前导空格） | 变量类型不符（`Type mismatch`） |
| 8 | 数据集级 `RELREC` 用了 `--SEQ` 或填了 `USUBJID` | 用 `--LNKID`/`--GRPID` 等；`USUBJID`/`IDVARVAL` 留空 | 数据集级 `RELREC` 键规则校验 |
| 9 | 把 `SUPP--` 或 `CO` 也写进 `RELREC` | 不需要，二者自带父域外键 | 冗余关系提示 |
| 10 | 有 `POOLID` 却未提交 `POOLDEF`，或与 `USUBJID` 同值 | 必须成对提交；观测域内二选一 | 孤立 `POOLID` / 互斥校验 |
| 11 | `RELSUB` 只写单向（只写母→子） | 必须双向成对写 2 条（含 `RSUBJID` 存在性） | `RELSUB` 对称性与 `DM` 参照完整性 |
| 12 | `RELSPEC.LEVEL` 做成字符型，或原始样本填了 `PARENT` | `LEVEL` 必为 **Num**；原始样本 `LEVEL=1` 且 `PARENT` 空 | 变量类型与谱系一致性 |

---

## 12. 自测题（点击展开答案）

> [!question]- 题 1：旧版常提到的 `SUPPQUAL` 单表在 SDTMIG v3.4 中还能提交吗？`SUPPAPFAMH` 超过 8 字符怎么办？
> **不能。** 单一 `SUPPQUAL` 在 v3.1 后已废弃（Section 8.4.2），必须按父域拆分为 `SUPP--`（如 `suppae.xpt`）。关联人员拆分域导致超 8 字符时，仅在该场景将 `SUPP` 缩写为 **`SQ`**，即 **`SQAPFAMH`**。

> [!question]- 题 2：`SUPP--` 共有几列？哪些列组成唯一性主键？`QNAM` 和 `QLABEL` 的长度上限分别是多少？
> 共 **10 列**（`STUDYID`, `RDOMAIN`, `USUBJID`, `IDVAR`, `IDVARVAL`, `QNAM`, `QLABEL`, `QVAL`, `QORIG`, `QEVAL`）。**前 6 列（`STUDYID`..`QNAM`）必须唯一**。`QNAM` ≤ **8 字符**（不能数字开头，仅字母/数字/下划线）；`QLABEL` ≤ **40 字符**。

> [!question]- 题 3：举出 IG Section 8.4.4 明确列出的“不要用 `SUPP--`”的四类数据及其正确去向。
> ① 受试者客观特征 → **`SC`**；② Findings 整体判读（如 ECG 判读） → 原域新增记录（如 **`EGTESTCD="INTP"`**）并用 `--GRPID`/`--REFID` 关联；③ 自由文本评论 → **`CO`**；④ 与父记录不直接相关的独立数据 → 其他通用观察类域或特殊用途域（如 `FA`）。

> [!question]- 题 4：`RELREC` 做数据集级关联（Section 8.3）时，`USUBJID`、`IDVARVAL`、`RELTYPE` 怎么填？为什么 `IDVAR` 不能用 `--SEQ`？
> `USUBJID` 和 `IDVARVAL` **必须留空**；`RELTYPE` 填 **`ONE`** 或 **`MANY`**。`--SEQ` 仅在单受试者单域内有唯一意义，不能跨数据集做 merge/join 键，应使用 `--LNKID`、`--LNKGRP`、`--GRPID`、`--SPID` 或 `--REFID`。

> [!question]- 题 5：如果一条 `CO` 评论同时关联某个受试者的 AE 记录和 CM 记录，该怎么放？
> 因为 `CO` 每行的 `RDOMAIN` 只能填 **1 个域代码**，所以必须将该评论在 `CO` 中**重复写 2 行**，分别指向 `RDOMAIN="AE"` 和 `RDOMAIN="CM"` 及各自 `IDVAR`/`IDVARVAL`（Section 8.5）。

> [!question]- 题 6：在 `RELSUB` 中记录一对母女（双方均为受试者）的关系，需要写几行？如果母亲还是该婴儿的乳母，又需要几行？
> 仅母女关系需 **2 行**（母→女 `MOTHER, BIOLOGICAL`；女→母 `CHILD, BIOLOGICAL`）。若存在 **2 种关系**，每种双向成对，共需 **4 行**（Section 8.7 Assumption 7–8）。

> [!question]- 题 7：`RELSPEC`（v3.4）中哪一列是数值型？如何识别原始采集样本？
> **`LEVEL`** 是数值型（**Num**，Core = Req）。原始采集样本的特征是 **`LEVEL = 1` 且 `PARENT` 为空**（Section 8.8）。

> [!question]- 题 8：某观测记录在 `PC` 域里用了 `POOLID`，它的 `USUBJID` 应填什么？在配套的 `POOLDEF` 里两者又怎么填？
> 在 `PC` 等观测域里，`USUBJID` **必须为空**（与 `POOLID` 二选一）；但在 `POOLDEF` 里，`POOLID` 与 `USUBJID` **同时有值**（每个池内受试者一行）。

---

## 相关笔记

- [[00_SDTM教程总索引]]
- [[07_受控术语与编码]]
- [[09_DefineXML与Pinnacle21]]
- [[SUPP_补充限定]]
- [[RELREC_记录关系]]
- [[CO_评论]]
- [[POOLDEF_池定义]]
- [[RELSUB_受试者关系]]
- [[RELSPEC_相关样本_v3.4]]
- [[FA_发现类About总论]]
- [[SC_受试者特征]]
- [[GF_基因组学发现]]
- [[BS_生物样本发现]]
- [[BE_生物样本事件]]
