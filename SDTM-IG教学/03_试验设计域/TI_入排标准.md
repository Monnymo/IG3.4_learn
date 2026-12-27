---
title: TI 入排标准（Trial Inclusion/Exclusion Criteria）
tags:
  - SDTM
  - SDTMIG34
  - 试验设计域
  - TI
  - Spec参考
category: 试验设计域
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
related:
  - "[[00_SDTM教程总索引]]"
  - "[[IE_未满足入排标准]]"
  - "[[TA_试验臂]]"
  - "[[TE_试验元素]]"
  - "[[TS_试验汇总]]"
  - "[[DM_人口学]]"
  - "[[DV_方案偏离]]"
  - "[[SV_受试者访视]]"
  - "[[SUPP_补充限定]]"
  - "[[RELREC_记录关系]]"
created: 2026-12-06
updated: 2026-12-20
---

# TI 入排标准（Trial Inclusion/Exclusion Criteria）

> [!summary] 定位：写 TI Spec 的单点参考手册（无需再翻 IG 3.4）
> - TI 把方案中的**全部**入选标准与排除标准逐条结构化（**一条标准一行**），回答的是“这项研究原本允许什么人进来”，**不是**“某位受试者卡在哪一条”。
> - 本文档完整收录 **SDTMIG v3.4 Section 7.4.1（PDF pp. 416–417）** 及引用章节（Section 4.5.3.1、Section 6.3.4 `IE`、Appendix E）的全部元数据、**8 个标准变量逐字规范**、**`(IECAT)`（`C66797`）受控术语**、**5 条 Assumptions**、**`TIRL` 拟移除说明**、**官方双版本 Example 1**、**与 `IE` 域的精确勾稽**、**SAS 实现示例及 P21 核查清单**。
> - Excel 可直接复制粘贴的 Spec 模板：[TI_Variables_IG34.csv](../11_Spec模板库/TI_Variables_IG34.csv)（8 个标准变量，UTF-8 with BOM）。

分类：试验设计域 ｜ 总索引：[[00_SDTM教程总索引]] ｜ 相关：[[IE_未满足入排标准]]、[[TA_试验臂]]、[[TE_试验元素]]、[[TS_试验汇总]]、[[DM_人口学]]、[[DV_方案偏离]]

---

## 1. TI 定位与边界（放什么 / 不放什么）

> [!note] 零基础提示：TI 不是受试者数据
> TI 是**研究层面**的标准清单，**没有 `USUBJID`、没有 `IESEQ`、没有“某人是否满足”的结果**。某位受试者**未满足**哪条标准及其结果，属于发现类域 [[IE_未满足入排标准]]。
> - `TI` = 考卷上的**全部题目**
> - `IE` = 某位考生的**错题记录**
> 两者通过 `IETESTCD` 关联，但绝不能混为一张表。

| ✅ 放 TI | ❌ 不放 TI（应放哪里） |
|---|---|
| 方案中**所有**入选标准与排除标准（一条标准一行） | 受试者未满足的具体标准及评估结果（`IEORRES`/`IESTRESC`）→ [[IE_未满足入排标准]] |
| 标准改版后**每一个完整版本**的整套标准（用 `TIVERS` 区分） | 受试者筛选访视日期 → [[SV_受试者访视]]、[[IE_未满足入排标准]]（`IEDTC`） |
| 入选/排除分类（`IECAT`）及可选子分类（`IESCAT`） | 随机化/入组后发生的方案违背/偏离 → [[DV_方案偏离]] |
| 计算机可执行规则占位（`TIRL`，**IG 3.4 已拟移除**） | 研究标题、适应证、年龄上下限概要、样本量 → [[TS_试验汇总]] |
| | 方案/CRF 上的原始条款编号（仅在受试者记录引用时）→ [[IE_未满足入排标准]] 的 `IESPID` |

**边界口诀**：
- “方案规定年龄 ≥ 18 岁” → **TI**
- “001 号受试者年龄 17 岁，未满足 `INCL02`” → **IE**
- “001 号受试者随机后漏服 3 天药” → **DV**（不是 IE，也不是 TI）

### 1.1 一条合格入排标准的拆分原则

1. **一条只表达一个可独立判定的概念**：若方案中一条合并了多个条件（如“年龄 18–65 岁且无严重肾病”），尽量按可追溯口径对应方案编号，避免 `IE` 只能笼统报错；若确属方案单一编号条款且不便拆号，应确保 `IETEST` 与 `IE` 逐字一致并在 Metadata/cSDRG 说明。
2. **不要把同一条件重复写成入选与排除**：例如不要既建一条入选“年龄 ≥ 18 岁”，又建一条排除“年龄 < 18 岁”，否则违反者可能在 `IE` 产生双倍记录。
3. **保留方案原意与 200 字符上限处理**：`IETEST` 是 **`--TEST` 40 字符通用限制的法定例外**（上限 **200 字符**）；超 200 字符时保留核心可辨识摘要，完整全文写入 Define-XML / cSDRG。

---

## 2. 数据集级元数据与物理结构（Datasets Spec 直接抄）

| 元数据属性 | 标准取值 | 备注 |
|---|---|---|
| Dataset Name | `TI` | 域缩写大写 |
| Filename | `ti.xpt` | SAS Transport V5 文件名小写 |
| Dataset Label | `Trial Inclusion/Exclusion Criteria` | 34 字符（≤40） |
| Class | `Trial Design` | 试验设计域 |
| Structure | `One record per I/E criterion` | 每条入排标准一行（多版本时每版本各一套完整标准） |
| Purpose | `Tabulation` | 制表数据集 |
| Repeating | `Yes` | 多条标准多行记录 |
| IsReferenceData | `Yes` | 非受试者级参考设计数据（无 `USUBJID`） |
| Primary Keys | `STUDYID, IETESTCD` | 概览表主键；**多版本时必须结合 `TIVERS`（`STUDYID, IETESTCD, TIVERS`）保证唯一** |
| 是否有 `--SEQ` | **没有** | 试验设计域除 `TS` 外通常无 `--SEQ`，TI 不设 `TISEQ` |
| 典型记录量级 | 10–50 行/版本 | 若标准改版 2 次且保留 3 个完整版本，总行数 = 条数 × 3 |
| 推荐排序 | `STUDYID, TIVERS, IECAT, IETESTCD` | 便于审阅者按版本、入选/排除顺序查阅；排序本身不影响语义 |
| 标准变量总数 | **8 个** | **Req 5 / Exp 0 / Perm 3**；全部为 **Char**（无 Num 变量） |
| 域级版本号 | **已移除** | IG 3.4 Appendix E (§2.5) 移除了 v3.3 的域级版本号 |

> [!tip] 为什么 TI 的行数会随改版翻倍？
> TI 记录数 = **每版标准条数 × 发生过入排标准变更的有效版本数**。例如某研究有 20 条标准，方案有 v1/v2/v3/v4 共 4 版，但仅在 v1 和 v4 修改过入排标准，则 TI 应包含 **2 套**完整标准（共 40 行，v2/v3 无需重复），`TIVERS` 分别为 `1` 和 `4`。切勿做“增量补丁”只放改动的那几条！

---

## 3. 8 个标准变量全量规范表（Variables Spec 直接抄）

> 写 Excel Spec 想整列复制粘贴？直接打开：[TI_Variables_IG34.csv](../11_Spec模板库/TI_Variables_IG34.csv)（UTF-8 with BOM，Windows Excel 双击不乱码）。

按 **SDTMIG v3.4 Section 7.4.1（PDF p.416）** 官方物理顺序列出全部 8 个变量：

| # | Variable Name | 官方 Variable Label | Type | 建议长度 | CT / Codelist / Format¹ | Role | Core | Spec 常用 Origin | 中文释义与 CDISC Notes 完整细则 |
|---:|---|---|---|---:|---|---|---|---|---|
| 1 | `STUDYID` | Study Identifier | Char | 20 | — | Identifier | **Req** | Protocol | 研究唯一编号；全库所有域（`DM`/`IE`/`TS`/`TA` 等）取值必须完全一致。 |
| 2 | `DOMAIN` | Domain Abbreviation | Char | 2 | `TI` | Identifier | **Req** | Assigned | 域两字符缩写，固定填 `"TI"`。 |
| 3 | `IETESTCD` | Incl/Excl Criterion Short Name | Char | 8 | `*` | **Topic** | **Req** | Assigned | `IETEST` 的短代码。**严格限制**：≤8 字符、**仅允许字母/数字/下划线**、**不能以数字开头**（如 `"1TEST"` 无效）。竖转横时可用作列名。使用 `IE` 前缀确保与 `IE` 域一致。推荐：`INCL01`、`EXCL01`。 |
| 4 | `IETEST` | Inclusion/Exclusion Criterion | Char | 200 | `*` | **Synonym Qualifier** | **Req** | Protocol | 入选或排除标准的完整文本。**是 40 字符 `--TEST` 通用规则的例外，上限为 200 字符**（IG §4.5.3.1）。超过 200 字符时，`IETEST` 放有意义的摘要文本，完整全文记录在研究元数据（Define-XML / cSDRG）。 |
| 5 | `IECAT` | Inclusion/Exclusion Category | Char | 9 | `(IECAT)` (`C66797`) | **Grouping Qualifier** | **Req** | Assigned | 入选/排除大类。封闭代码表（Non-extensible），仅允许 **`INCLUSION`** 或 **`EXCLUSION`**。 |
| 6 | `IESCAT` | Inclusion/Exclusion Subcategory | Char | 40 | `*` | **Grouping Qualifier** | Perm | Assigned | 例外/标准的进一步子分类。例如区分主研究与子研究，或标记主要/次要例外，官方示例：`"MAJOR"`、`"MINOR"`。 |
| 7 | `TIRL` | Inclusion/Exclusion Criterion Rule | Char | 200 | — | **Rule** | Perm | Assigned | 将标准表达为计算机可执行规则（见 Assumption 4）。⚠️ **IG 3.4 已正式新增“拟移除 `TIRL`”说明**，多数项目留空。 |
| 8 | `TIVERS` | Protocol Criteria Versions | Char | 20 | — | **Record Qualifier** | Perm | Protocol | 该套入排标准的版本号（直接采用方案版本号，如 `"1"`、`"2.2"`）。**若全研究仅 1 个版本可省略（留空）；多版本时必须填写**。 |

> ¹ 注：上表中 `*` 表示可能受受控术语或项目标准约束；圆括号 `(IECAT)` 表示绑定 CDISC/NCI 官方代码表 `C66797`（Non-extensible）。

### 3.1 配套受控术语：`(IECAT)` (`C66797`)

| Codelist Code | Codelist Name | Extensible | Submission Value | Decode | 中文释义 | 使用限制 |
|---|---|:---:|---|---|---|---|
| `C66797` | `IECAT` | **No**（封闭） | `INCLUSION` | Inclusion | 入选标准 | 严禁写成 `INCL`、`Inclusion`、`Inclusion Criteria` |
| `C66797` | `IECAT` | **No**（封闭） | `EXCLUSION` | Exclusion | 排除标准 | 严禁写成 `EXCL`、`Exclusion`、`Exclusion Criteria` |

---

## 4. IG 3.4 官方核心规则与特殊警示

### 4.1 `IETEST` 200 字符上限：40 字符通用规则的法定例外（Section 4.5.3.1）

在 SDTMIG 中，其他域的 `--TEST`（如 `LBTEST`、`VSTEST`）因为转置时会被用作 SAS V5 列标签（Label），所以上限被限制为 **40 字符**。
**唯独 `TI.IETEST` 与 `IE.IETEST` 是例外**（PDF p.55，Section 4.5.3.1）：因为入排标准不会转置为列标签，所以上限放宽至 **200 字符**。

- **≤ 200 字符**：直接将方案原文填入 `IETEST`；
- **> 200 字符**：将截短但**仍有独立语义**的摘要填入 `IETEST`（切勿机械截断到半个单词或丢失关键阈值），并在 **Define-XML**（`def:CommentDef`）和/或 **cSDRG** 中记录完整原文（若 aCRF 含全文，可在 Origin 中指向 aCRF 页码）。
- ⚠️ **IG 3.4 原文小瑕疵提醒**：TI Assumption 5 原文写 *"If a criterion text is <200 characters... if the text is >200 characters..."*（漏写了恰好等于 200 的边界），工程上按 **`≤200` 放入 `IETEST`、`>200` 摘要+元数据** 处理即可。

### 4.2 `TIRL` 在 IG 3.4 中的状态：**拟移除（Proposed Removal）**

> [!warning] SDTMIG v3.4 新增章节：`TI – Proposed Removal of Variable TIRL`（PDF p.416）
> IG 3.4 明确说明：
> *"The variable TIRL was included in the Trial Inclusion/Exclusion Criteria (TI) domain in anticipation of developing a way to represent eligibility criteria in a computer-executable manner. However, such a method has not been developed, and it is not clear that an SDTM dataset would be the best place to represent such a computer-executable representation."*
>
> **实操建议**：
> - 在 IG 3.4 中 `TIRL` 仍保留为 `Perm`，若项目中确实无真正可执行的计算机规则引擎，**直接省略该列或留空**；
> - **绝对不要**把 `IETEST` 的自然语言文本原样复制进 `TIRL` 冒充规则；
> - 不要再投入大量人力手写伪代码，避免后续升级版本删除该列时产生返工。

### 4.3 5 条官方 Assumptions 逐条解读

1. **改版保留完整套（Assumption 1）**：若试验期间修订了入排标准，每一版**完整**的入排标准清单都必须放入 TI，用 `TIVERS` 区分版本。
2. **仅使用“变更过标准”的方案版本号（Assumption 2）**：使用方案版本号标识 `TIVERS`；但若方案有 `1, 2, 3, 4` 四版，而入排标准在 `2` 和 `3` 未改动、仅在 `4` 变更，则 TI 只需保留 `TIVERS = "1"` 和 `TIVERS = "4"` **两套**，切勿机械复制 4 套。
3. **单条标准没有版本，改了就是新 `IETESTCD`（Assumption 3）**：某条标准一旦内容变更，必须视作**新标准**并分配新的 `IETESTCD`。若方案未给新编号，推荐在原编号后追加字母后缀区分，例如从 `INCL02` 改为 `INCL02A`（或 `INCL003A`、`INCL003B`）。
4. **`TIRL` 定位（Assumption 4）**：`IETEST` 存原文文本，`TIRL` 仅为未来机器可执行规则预留（且 IG 3.4 已拟移除）。
5. **200 字符边界（Assumption 5）**：≤ 200 字符直填 `IETEST`；> 200 字符写有意义的摘要，全文见研究元数据（Section 4.5.3.1）。

### 4.4 易混淆变量辨析

| 易混淆组合 | 正确区分 |
|---|---|
| `IETESTCD` vs `IETEST` | 前者是 ≤8 字符的短代码（仅字母/数字/下划线，不以数字开头）；后者是 ≤200 字符的标准全文（同一 `TIVERS` 下 1:1）。 |
| `IECAT` vs `IESCAT` | `IECAT` 是 `Req`、封闭码表 `(IECAT)`（`INCLUSION`/`EXCLUSION`）；`IESCAT` 是 `Perm`、自由子类别（如 `MAJOR`/`MINOR`）。 |
| `TIVERS` vs 方案版本 | 只包含**入排标准发生实际变化**的方案版本；直接填 `"1"`、`"2.2"`，不要自造 `"V1"`、`"FINAL"`。 |
| `IEORRES`/`IESTRESC` | **不在 TI 中！** 属于 [[IE_未满足入排标准]] 的 Result Qualifier（`Req`）。TI 只有 8 个变量。 |
| `IESPID` | **不在 TI 中！** 属于 [[IE_未满足入排标准]] 的 Perm Identifier，用于存 CRF/方案行号。 |

---

## 5. 与其他域的精确勾稽关系

- **与 [[IE_未满足入排标准]]（最强勾稽，P21 必查）**：
  - `IE` 中的每一个 `IETESTCD` **必须存在于 `TI.IETESTCD` 中**；
  - 同一 `IETESTCD` 的 `IECAT`（以及未超长时的 `IETEST`）在 `TI` 与 `IE` 中应严格一致；
  - 注意 **`IEORRES` / `IESTRESC` 的语义**：在 `IE` 中记录的是受试者**针对该条标准原文的回答**——依据 IG 3.4 `IE` 规范（PDF p.264，Example 1）：
    - 未满足**入选标准**（如 `"Age 21 or greater"`）→ `IEORRES = "N"`, `IESTRESC = "N"`；
    - 触犯**排除标准**（如 `"Ventricular Rate > 100"` / `"Pregnant"`）→ `IEORRES = "Y"`, `IESTRESC = "Y"`。
    - （切勿将 `TI` 与 `IE` 合并，也不要在 `IE` 中提交所有已满足的标准！）
- **与 [[DM_人口学]]**：筛败受试者在 `DM` 中 `ARMCD`/`ACTARMCD` 留空、`ARMNRS = "SCREEN FAILURE"`，具体未满足哪条标准去 `IE` 查，再通过 `IETESTCD` 回溯 `TI` 的全集。
- **与 [[TS_试验汇总]]**：`TI` 的年龄、性别条件必须与 `TS` 的 `AGEMIN`/`AGEMAX`、`SEXPOP` 严格一致（如 `TI` 写 ≥18 岁，`TS` 的 `AGEMIN` 必须是 `P18Y`，不能写成 `P21Y`）。
- **与 [[TA_试验臂]]、[[TE_试验元素]]**：`TI` 定义入组门槛，`TA`/`TE` 定义入组后的治疗路径。
- **与 [[DV_方案偏离]]**：入组前/入组时资格不符记入 `IE`；随机化后违反方案规定记入 `DV`。
- **与 [[SV_受试者访视]]**：筛选访视日期应覆盖 `IE.IEDTC` 评估日期。
- **与 [[SUPP_补充限定]] / [[RELREC_记录关系]]**：**`TI` 不在 IG §8.4 `SUPP--` 父域范围内**，不得虚构 `USUBJID` 强建 `SUPPTI`（方案章节号映射等非标元数据保留在方案或元数据文档中）；`TI` 与 `IE` 通过 `IETESTCD` 自然关联，无需 `RELREC`。

---

## 6. 官方双版本示例与 `IE` 联动片段

### 6.1 SDTMIG v3.4 Official Example 1（PDF p.417）

某研究有两个入排标准版本：第 `1` 版要求年龄 ≥ 21 岁，第 `2.2` 版放宽为 ≥ 18 岁。未改动的 `INCL01` 和 `EXCL01` 在新版本中完整保留，修改的年龄标准改为新代码 `INCL02A`：

| STUDYID | DOMAIN | IETESTCD | IETEST | IECAT | TIVERS |
|---|---|---|---|---|---|
| XYZ | TI | INCL01 | Has disease under study | INCLUSION | 1 |
| XYZ | TI | INCL02 | Age 21 or greater | INCLUSION | 1 |
| XYZ | TI | EXCL01 | Pregnant or lactating | EXCLUSION | 1 |
| XYZ | TI | INCL01 | Has disease under study | INCLUSION | 2.2 |
| XYZ | TI | INCL02A | Age 18 or greater | INCLUSION | 2.2 |
| XYZ | TI | EXCL01 | Pregnant or lactating | EXCLUSION | 2.2 |

> 注：本例未使用 `IESCAT` 和 `TIRL`，故物理数据集中可省略这两列或留空。实际项目若含子类别，可在 `IECAT` 后插入 `IESCAT`（如 `MAJOR` / `MINOR`）。

### 6.2 `IE` 域引用 `TI` 联动示例（注意 `USUBJID` 与结果只在 `IE` 中）

| STUDYID | DOMAIN | USUBJID | IESEQ | IESPID | IETESTCD | IETEST | IECAT | IEORRES | IESTRESC | IEDTC |
|---|---|---|---|---|---|---|---|---|---|---|
| XYZ | IE | XYZ-001 | 1 | 2 | INCL02 | Age 21 or greater | INCLUSION | N | N | 2024-02-20 |
| XYZ | IE | XYZ-002 | 1 | 1 | EXCL01 | Pregnant or lactating | EXCLUSION | Y | Y | 2024-03-05 |

- `XYZ-001` 未满足第 1 版入选标准 `INCL02`（回答为 `N`），`XYZ-002` 触犯排除标准 `EXCL01`（回答为 `Y`）。两者均可凭 `IETESTCD` 精确追溯回 `TI`。

---

## 7. SAS 构造示例（中文注释）

```sas
/* 示例：按方案文本构建双版本 TI 数据集（严禁在 TI 中加入 USUBJID/IEORRES） */
data work.ti_raw;
    length STUDYID $20 DOMAIN $2 IETESTCD $8 _ietest_raw $32767
           IECAT $9 IESCAT $40 TIVERS $20;
    STUDYID = "ABC-001";
    DOMAIN  = "TI";

    /* 版本 1 完整标准 */
    TIVERS = "1";
    IETESTCD = "INCL01";  IECAT = "INCLUSION"; _ietest_raw = "Has disease under study"; output;
    IETESTCD = "INCL02";  IECAT = "INCLUSION"; _ietest_raw = "Age 21 or greater";       output;
    IETESTCD = "EXCL01";  IECAT = "EXCLUSION"; _ietest_raw = "Pregnant or lactating";   output;

    /* 版本 2.2 完整标准：仅年龄条件变化，分配新代码 INCL02A */
    TIVERS = "2.2";
    IETESTCD = "INCL01";  IECAT = "INCLUSION"; _ietest_raw = "Has disease under study"; output;
    IETESTCD = "INCL02A"; IECAT = "INCLUSION"; _ietest_raw = "Age 18 or greater";       output;
    IETESTCD = "EXCL01";  IECAT = "EXCLUSION"; _ietest_raw = "Pregnant or lactating";   output;
run;

/* 先核查原始文本，再写入 200 字节目标列。超长时由医学团队提供有意义摘要，全文入研究元数据。 */
data work.ti_checked(drop=_ietest_raw);
    length STUDYID $20 DOMAIN $2 IETESTCD $8 IETEST $200 IECAT $9 IESCAT $40 TIVERS $20;
    set work.ti_raw;
    if not prxmatch('/^[A-Za-z_][A-Za-z0-9_]{0,7}$/',strip(ietestcd))
       or missing(_ietest_raw) or lengthn(strip(_ietest_raw))>200 then do;
        put 'ERROR: 核对标准代码或摘要后重跑。' tivers= ietestcd=;
        abort cancel;
    end;
    ietest=strip(_ietest_raw);
    label studyid="Study Identifier" domain="Domain Abbreviation"
          ietestcd="Incl/Excl Criterion Short Name" ietest="Inclusion/Exclusion Criterion"
          iecat="Inclusion/Exclusion Category" iescat="Inclusion/Exclusion Subcategory"
          tivers="Protocol Criteria Versions";
run;
proc sort data=work.ti_checked;
    by studyid tivers ietestcd;
run;
data sdtm.ti;
    set work.ti_checked;
    by studyid tivers ietestcd;
    if not (first.ietestcd and last.ietestcd) then do;
        put 'ERROR: TI 键重复。' studyid= tivers= ietestcd=;
        abort cancel;
    end;
run;
```

> [!tip] 导出提示
> 若 `IESCAT` 全空且未使用，可根据项目 Spec 决定保留或省略；`TIRL` 在 IG 3.4 已拟移除，通常不输出该列（若保留则须确保非自然语言抄写）。

---

## 8. 常见错误与 Pinnacle 21 常报问题

| # | 常见问题 | 典型 P21 提示方向 | 正确处理方式 |
|---:|---|---|---|
| 1 | `IETESTCD` 命名违规 | 超 8 字符、含空格/连字符、数字开头（如 `1INCL`） | 仅用字母/数字/下划线，首字符非数字，≤8 字符 |
| 2 | 改版后只放改动条目 | 某版本标准清单不完整 | 整版复制上一版全部条目，只改变动项的代码与文字 |
| 3 | 修改了标准文字却沿用旧 `IETESTCD` | 同一 `IETESTCD` 对应多段不同 `IETEST` | 视为新标准，追加后缀（如 `INCL02A`） |
| 4 | `IETESTCD` 在 `TI` 与 `IE` 对不上 | `IE.IETESTCD` value not found in `TI` | 统一编码字典，发布前做 `IE` 左连接 `TI` 零孤儿核对 |
| 5 | `IECAT` 值不在 `(IECAT)` | `CT2001`（非可扩展码表 `C66797`，具体规则号与级别以目标 P21 规则库为准） | 只能填全大写 `INCLUSION` 或 `EXCLUSION` |
| 6 | `IETEST` 超 200 字符被截断丢失语义 | 超过 SAS XPT 长度限制或含义残缺 | 写独立可理解摘要，完整全文放 Define-XML / cSDRG |
| 7 | `TIRL` 抄写自然语言 | 滥用拟移除规则变量 | IG 3.4 已拟移除 `TIRL`，无真实可执行规则则留空/省略 |
| 8 | 把 `IEORRES`/`IESTRESC`/`USUBJID` 放入 `TI` | 出现非法非标变量 | `TI` 是研究级参考表，结果与 `USUBJID` 均属 `IE` |
| 9 | `TIVERS` 与方案版本号脱节或写 `V1.0` | 版本标识不规范 | 多版本必填方案原版本号（如 `1`、`2.2`）；单版本可留空 |
| 10 | `TI` 与 `TS` 年龄/性别标准矛盾 | 跨表一致性审阅质疑 | 核对 `TI` 与 `TS.AGEMIN`/`AGEMAX`/`SEXPOP` |

---

## 9. v3.4 与 v3.3 差异（对照）

| 维度 | SDTMIG v3.3 | SDTMIG v3.4 | 升级影响与动作 |
|---|---|---|---|
| **章节编号** | 曾与 `TS` 顺序颠倒 | 修正为 **`7.4.1 TI`** / `7.4.2 TS` | 更新 Spec 与文档引用章节号 |
| **域级版本号** | `Version 3.2` | **已移除**（Appendix E §2.5） | Define-XML 不再声明域级 `3.2`/`3.4` 版本 |
| **变量集与结构** | 8 个变量，结构同右 | **8 个变量**（Req 5 / Perm 3），结构不变 | 数据集物理结构无需改造 |
| **`TIRL` 状态** | 普通 `Perm` 变量 | **新增“拟移除 `TIRL`”专项说明** | 避免新增对 `TIRL` 的依赖，通常留空/省略 |
| **受控术语** | `(IECAT)` | `(IECAT)`（`C66797`，Non-extensible） | 按项目锁定的最新 NCI EVS CT 包校验 |

全项目级变化见 [[10_版本差异_v3.3与v3.4]]。

---

## 相关笔记

- [[00_SDTM教程总索引]]
- [[03_域的分类与数据集结构]]
- [[04_变量角色与Core属性]]
- [[05_变量命名与派生规则]]
- [[07_受控术语与编码]]
- [[IE_未满足入排标准]]
- [[TA_试验臂]]
- [[TE_试验元素]]
- [[TS_试验汇总]]
- [[DM_人口学]]
- [[DV_方案偏离]]
- [[SV_受试者访视]]
- [[SUPP_补充限定]]
- [[RELREC_记录关系]]
- [[09_DefineXML与Pinnacle21]]
- [[10_版本差异_v3.3与v3.4]]
