---
title: RELSUB 受试者关系（Related Subjects）
tags:
  - SDTM
  - SDTMIG34
  - 关系与补充结构
  - RELSUB
  - Spec参考
category: 关系与补充结构
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
related:
  - "[[00_SDTM教程总索引]]"
  - "[[08_关系结构总览_SUPP_RELREC_POOLDEF]]"
  - "[[RELREC_记录关系]]"
  - "[[POOLDEF_池定义]]"
  - "[[SUPP_补充限定]]"
  - "[[RELSPEC_相关样本_v3.4]]"
  - "[[DM_人口学]]"
created: 2026-12-06
updated: 2026-12-20
---

# RELSUB 受试者关系（Related Subjects）

> [!summary] 定位：写 RELSUB Spec 的单点参考手册（无需再翻 IG 3.4）
> - `RELSUB` 记录“**研究受试者与研究受试者之间**”收集到的亲属或关联关系；**每段关系必须双向成对写 2 行**（A→B 一行、B→A 一行，各自从自身视角填写 `SREL`）。
> - 本文档完整收录 **SDTMIG v3.4 Section 8.7（PDF 第 437–439 页）**、**Section 3.2.1（p.20）** 及 **Appendix E（p.453）** 的全部元数据、**精确 5 个标准变量逐字规范**、**8 条 Assumptions**、**官方案例 `HEM021` 6 行精编**、**SAS 实战校验模板** 与 **P21/cSDRG 对照**。
> - Excel 可直接复制粘贴的 Spec 模板：[RELSUB_Variables_IG34.csv](../11_Spec模板库/RELSUB_Variables_IG34.csv)（UTF-8 with BOM，5 个标准变量，列头对齐 `DM_Variables_IG34.csv`）。

分类：关系与补充结构 ｜ 总索引：[[00_SDTM教程总索引]] ｜ 相关：[[08_关系结构总览_SUPP_RELREC_POOLDEF]]、[[RELREC_记录关系]]、[[POOLDEF_池定义]]、[[RELSPEC_相关样本_v3.4]]、[[DM_人口学]]

---

## 1. 定位与适用场景（放什么 / 不放什么）

`RELSUB`（Related Subjects）用于表达**研究受试者之间收集到的关系**。SDTMIG v3.4 Section 8.7（p.437）列出了两类最典型的研究场景：

1. **母婴研究**：孕妇接受治疗，母亲和她的孩子同时是研究受试者；
2. **遗传病/家系研究**：纳入彼此有血缘关系的受试者，需要记录亲子、同胞、双胞胎等关系。

> [!warning] 硬性前提：双方都必须是研究受试者
> 如果一方是研究受试者、另一方**不是**研究受试者（例如入组母亲与其未入组婴儿、受试者与其未入组配偶/照顾者），**严禁**写入 `RELSUB`！IG 明确规定此类关系只能在 **`SDTMIG-AP` 的 `APRELSUB`（Associated Persons RELSUB）** 中表达。同时，`RELSUB` 数据集的存在本身不应影响研究是否决定收集关系数据，收集与否完全取决于方案需求。

### 1.1 SDTM 三层关系结构对照

| 层级 | 结构 | 回答的问题 | 典型例子 |
| --- | --- | --- | --- |
| **人 — 人** | **`RELSUB`** | 两个**受试者**之间是什么关系 | 母亲与子代、异卵双胞胎 |
| 样本 — 样本 | [[RELSPEC_相关样本_v3.4]] | 这个样本从哪个样本衍生而来、第几代 | 组织 → 子组织 → DNA |
| 记录 — 记录 | [[RELREC_记录关系]] | 哪条临床记录与哪条记录相关 | `AE` 与治疗它的 `CM` |

### 1.2 什么时候用 / 不用

| 场景 | 用 `RELSUB`？ | 说明 / 替代去向 |
| --- | --- | --- |
| 母亲与婴儿均为研究受试者 | **用** | 双向 2 行：`MOTHER, BIOLOGICAL` / `CHILD, BIOLOGICAL` |
| 一对异卵/同卵双胞胎均为受试者 | **用** | 双向 2 行：`TWIN, DIZYGOTIC` 或 CT 对应词条 |
| 遗传病家系中父子/同胞均为受试者 | **用** | 每段关系各自双向成对记录 |
| 受试者与未入组的家属/配偶/照顾者 | **不用** | 走 `SDTMIG-AP` 的 `APRELSUB`，或按方案不记录 |
| 受试者与医疗器械 | **不用** | 使用 `DR`（Device-Subject Relationships） |
| 标记某受试者属于哪个受试者池 | **不用** | 池成员映射走 [[POOLDEF_池定义]] |
| 关联两条临床记录（如母子两条 `AE`） | **不用** | 记录级关联走 [[RELREC_记录关系]] |
| 关联两个生物样本（如等分/提取 DNA） | **不用** | v3.4 样本谱系走 [[RELSPEC_相关样本_v3.4]] |

### 1.3 为什么一段关系必须写 2 行、多段关系分别成对

- **双向视角（Assumption 7）**：任何两个受试者之间的每段关系，必须写成方向相反的 **2 条记录**：
  - 第 1 条：`USUBJID = A`，`RSUBJID = B`，`SREL` = “A 相对于 B 是什么”；
  - 第 2 条：`USUBJID = B`，`RSUBJID = A`，`SREL` = “B 相对于 A 是什么”。
  - 好处：以任意受试者作为 `USUBJID` 检索时，均能直接获取其全部关系，无需反向全表扫描。
- **多段关系（Assumption 8）**：若两个受试者之间存在**不止一段关系**（IG 原例：一位女性既是婴儿的姨妈 *maternal aunt*，又是婴儿的乳母 *wet nurse*），则**每段关系各自写 2 行**（共 4 行），不得合并成一条复合值。

> [!tip] 零基础记忆法：RELSUB 是一本“双向通讯录”
> A 的名片夹里写“B 是我的孩子（视角：我是 `MOTHER, BIOLOGICAL`）”，B 的名片夹里也要写“A 是我的母亲（视角：我是 `CHILD, BIOLOGICAL`）”。只写一边，关系残缺；把 `MOTHER` 和 `CHILD` 误当两段独立关系各写两遍，则会变成 4 行重复。

---

## 2. 数据集级元数据与物理结构（Datasets Spec 直接抄）

严格对齐 **SDTMIG v3.4 Section 3.2.1（p.20）** 与 **Section 8.7（p.438）**：

| 元数据属性 | 标准取值 | 备注 |
| --- | --- | --- |
| Dataset Name | `RELSUB` | 关系数据集缩写大写 |
| Filename | `relsub.xpt` | SAS Transport V5 文件名小写 |
| Dataset Label | `Related Subjects` | Section 8.7 标题栏：`Related Subjects — Relationship`（v3.4 已移除域名版本号，不再写 `Version 1.0`） |
| Class | `RELATIONSHIP` | 特殊用途关系结构 |
| Structure | `One record per relationship per related subject per subject` | **Section 3.2.1 p.20 & Section 8.7 p.438 原文** |
| Purpose | `Tabulation` | 制表数据集 |
| Repeating | `Yes` | 同一 `USUBJID` 可有多段/多个相关受试者关系 |
| IsReferenceData | `No` | 受试者级关系表 |
| Primary Keys | `STUDYID, USUBJID, RSUBJID, SREL` | Section 3.2.1 p.20 原文；若某行使用 `POOLID`，主体标识替换为 `POOLID` |
| 是否有 `DOMAIN` / `--SEQ` | **均没有** | 无 `DOMAIN`、无 `RELSUBSEQ`、无 `--DTC` 日期变量 |
| 标准变量总数 | **精确 5 个** | **Req 3 / Exp 1 / Perm 1**；**全部 5 个均为 `Char`**（无 `Num` 变量） |
| 典型记录量级 | 关系对数 × 2 | 若存在多段关系，按独立关系数逐一 × 2 |
| 建议排序 | `STUDYID, USUBJID, POOLID, RSUBJID, SREL` | 常规无池时按 `STUDYID, USUBJID, RSUBJID, SREL` |

补充说明：

- **没有 `DOMAIN`**：数据集身份由文件名 `relsub.xpt` 与 Define-XML 标识，不要新增 `DOMAIN = "RELSUB"`。
- **没有日期变量**：`RELSUB` 只记录“是什么关系”，不记录“关系起止时间”。若研究需要描述关系时间变化，应在 `cSDRG` / `Define-XML` 中说明，切勿擅自添加日期列。
- **`USUBJID` 的 Core 是 `Exp` 而非 `Req`**：唯一允许 `USUBJID` 为空的情形是**该行填写了 `POOLID`**（且项目提交了 `POOLDEF`）。不使用 `POOLID` 的临床研究，每行 `USUBJID` 均必填。

---

## 3. 5 个标准变量全量规范表（Variables Spec 直接抄）

> Excel Spec 直接复制：[RELSUB_Variables_IG34.csv](../11_Spec模板库/RELSUB_Variables_IG34.csv)（UTF-8 with BOM）。

### 3.1 官方物理顺序 5 变量逐字规范表（IG 3.4 p.438）

| # | Variable Name | 官方 Variable Label | Type | CT / Codelist / Format¹ | Role | Core | Spec 常用 Origin | CDISC Notes 原文要点与中文释义 |
| --: | --- | --- | --- | --- | --- | --- | --- | --- |
| 1 | `STUDYID` | Study Identifier | Char | — | Identifier | **Req** | Protocol | 研究唯一标识符；与 `DM` 及全库所有域完全一致。 |
| 2 | `USUBJID` | Unique Subject Identifier | Char | — | Identifier | Exp | Derived | 跨产品所有研究与申报的全局唯一受试者 ID。**`USUBJID` 或 `POOLID` 必须有且仅有一个有值。** |
| 3 | `POOLID` | Pool Identifier | Char | — | Identifier | Perm | Assigned | 受试者池标识。**若填写 `POOLID`，必须存在覆盖池内每个成员的 `POOLDEF` 记录，且该行 `USUBJID` 必须为空。** |
| 4 | `RSUBJID` | Related Subject or Pool Identifier | Char | — | Identifier | **Req** | CRF / Derived | 相关受试者或相关池的标识，每行必填；填入相关受试者的 `USUBJID` 或相关池的 `POOLID`。 |
| 5 | `SREL` | Subject Relationship | Char | `(RELSUB)` | Record Qualifier | **Req** | CRF | 描述主体（`USUBJID` 或 `POOLID`）相对于相关对象（`RSUBJID`）的关系。对应 CDISC CT 代码表 **`RELSUB`（`C100130`）**。 |

> ¹ 在 IG 规范表中，括号 `(...)` 表示绑定 CDISC/NCI 受控术语代码表（Codelist）。

### 3.2 关键字段详解与原文细节提示

1. **`USUBJID` 与 `POOLID` 的“行级二选一”互斥规则**
   - 若项目提交了 `POOLID`，则**任意单行**中 `USUBJID` 与 `POOLID` **有且仅有一个有值**（`XOR` 关系）；
   - 若项目不使用 `POOLID`，则每行都必须填写 `USUBJID`（且通常无需输出全空的 `POOLID` 列，或按项目约定保留）；
   - 这种二选一是**行级**的：同一张 `relsub.xpt` 中，允许一部分行是“受试者 ↔ 受试者”（`USUBJID` 非空、`POOLID` 空），另一部分行是“池 ↔ 受试者”（`POOLID` 非空、`USUBJID` 空）。

2. **`RSUBJID` 的存在性校验（IG 3.4 原文小差异提醒）**
   - **规范表（p.438）** 描述：`RSUBJID` 可填写相关受试者的 `USUBJID` **或相关池的 `POOLID`**；
   - **Assumption 5（p.438）** 文本：*"RSUBJID must be a USUBJID value present in the Demographics (DM) domain. RSUBJID must be populated in every record."*
   - **实务处理**：常规受试者关系中，`RSUBJID` 必须严格 ∈ `DM.USUBJID`（严禁填未入组家属或 `"MOTHER"` 等自由文本）；若项目确实使用池关系，将 `RSUBJID` 填入已在 `POOLDEF` 中定义的 `POOLID`，并在 `cSDRG` 中注明与 Assumption 5 字面表述的对应说明，避免 P21 误判沟通成本。

3. **`SREL` 的方向与颗粒度不丢失原则**
   - 始终按 **“`USUBJID`/`POOLID` 是 `RSUBJID` 的什么”** 读表：
     - `USUBJID = 母亲`、`RSUBJID = 孩子` ⇒ `SREL = "MOTHER, BIOLOGICAL"`
     - `USUBJID = 孩子`、`RSUBJID = 母亲` ⇒ `SREL = "CHILD, BIOLOGICAL"`
   - 优先使用 CDISC CT `RELSUB`（`C100130`）的 **Submission Value**（注意全大写与逗号格式）；
   - **不得丢失颗粒度（Assumption 6）**：若 CT 中无恰当词条，可使用其他术语，但**不得比原始收集的 verbatim 更笼统**。IG 明确举例：原始收集为 `"brother"` 时，**禁止**泛化记录为 `"RELATIVE, FIRST DEGREE"`。

4. **常见误传的非标变量（切勿照抄进 Spec）**
   - `RELSUB` 是**数据集名**，不是变量名；
   - `RELSTR`、`RELSTRCD`、`RELDTC` 均**不属于** SDTMIG v3.4 的 `RELSUB` 变量。
   - 若确有关系补充属性，应评估是否通过 [[SUPP_补充限定]]（`SUPPRELSUB`——注意部分工具对无 `DOMAIN` 的关系表支持有限，实务上优先在 `cSDRG` 或 [[CO_评论]] 说明）承载，切勿擅自加列。

---

## 4. 8 条 Assumptions 官方要点与实战解读（IG 3.4 p.438）

| # | IG 3.4 Assumption 原文核心 | 实战落地要求 |
| --: | --- | --- |
| 1 | 仅表示**双方均为研究受试者**之间的关系；非受试者关系禁止入 `RELSUB`，只能报告在 `APRELSUB`；是否收集由研究需求决定 | 建表前先做 `DM` 人员交集过滤，非受试者分流至 `SDTMIG-AP` |
| 2 | `POOLID` 起源于非临床研究（动物组/笼），因人用临床试验确有必要时亦可使用而保留；**提交 `POOLID` 则必交 `POOLDEF`** | 人用试验若无受试者池，直接不用 `POOLID`；一旦使用则硬绑定 `POOLDEF` |
| 3 | 若提交 `POOLID`，则在任何一行记录中，`USUBJID` 与 `POOLID` **有且仅有一个**有值 | 编程断言：`missing(USUBJID) + missing(POOLID) = 1` |
| 4 | 若研究不使用 `POOLID`，则每行记录的 `USUBJID` 必须有值 | 编程断言：无池时 `not missing(USUBJID)` |
| 5 | `RSUBJID` 必须是 `DM` 域中存在的 `USUBJID`，且每行必填 | 与 `DM` 做左连接校验（有池时联合 `POOLDEF.POOLID` 校验，见 3.2） |
| 6 | `SREL` 尽量取自 CT codelist `RELSUB`；无合适词时可用其他词，但**不能比原始 verbatim 更笼统**（如 `"brother"` ≠ `"RELATIVE, FIRST DEGREE"`） | 映射表保留 1:1 语义精度，超 CT 词条写入 `Define-XML` 扩展项与 `cSDRG` |
| 7 | 2 个受试者之间的每段关系必须用 **2 条方向相反的记录**表达，`SREL` 分别从各自视角描述同一关系 | 从单向源表生成 `relsub.xpt` 时，使用双向映射字典成对输出 |
| 8 | 收集到的所有关系均应记录；若 2 人之间存在多段关系（如姨妈 + 乳母），则**每段关系各写 2 条记录** | 严禁按 `(USUBJID, RSUBJID)` 粗暴去重，去重键须含 `SREL` |

---

## 5. 与其他域的关系

- **[[DM_人口学]]**：`USUBJID`（无池时）与 `RSUBJID` 均须在 `DM` 中存在；`DM.SEX`、`BRTHDTC`、`AGE` 是校验关系合理性的核心依据（如生母应为 `F` 且早于子女出生，双胞胎出生日期通常一致）。
- **[[POOLDEF_池定义]]**：`RELSUB` 行级使用 `POOLID` 时，必须提交 `POOLDEF` 且列出该池全部成员。`POOLDEF` 回答“池里有谁”，`RELSUB` 回答“谁与谁是什么关系”。
- **[[RELREC_记录关系]]**：`RELSUB` 是“人—人”关系，`RELREC` 是“记录—记录”关系。母婴研究中，母亲与孩子的血缘关系进 `RELSUB`，母亲某条 `AE` 与孩子某条 `AE` 的临床关联进 `RELREC`。
- **[[RELSPEC_相关样本_v3.4]]**：`RELSUB` 是“人—人”，`RELSPEC` 是“样本—样本”，两者互不替代。
- **[[GF_基因组学发现]]**：家系/遗传学研究通常并交 `RELSUB` 与 `GF`（或配合 `BE`/`BS`），`RELSUB` 提供家系拓扑，`GF` 提供各自测序/变异结果。
- **[[SUPP_补充限定]] / [[CO_评论]]**：对关系存在特殊说明或疑问时（如“报告为双胞胎但出生日期差 1 天”），优先在 `CO` 或 `cSDRG` 说明，不给 `RELSUB` 加非标列。
- **`APRELSUB`（`SDTMIG-AP`）**：唯一判断标准是**对方是不是本研究受试者**——是则 `RELSUB`，否则 `APRELSUB`。
- **[[AE_不良事件]] / [[DS_处置]]**：`RELSUB` 不记录因果判断（`AEREL`）或事件处置，仅承载受试者间关系。

---

## 6. 完整示例记录

### 6.1 示例 1：IG 3.4 官方案例 `HEM021`（p.439，完整 6 行）

血友病研究 `HEM021` 纳入了一位母亲（`HEM021-001`）和她的一对异卵双胞胎儿子（`HEM021-002`、`HEM021-003`）。原文省略了示例不需要的部分 `Exp`/`Req` 变量。

**`dm.xpt`（节选）**

| Row | STUDYID | DOMAIN | USUBJID | BRTHDTC | AGE | AGEU | SEX |
| --: | --- | --- | --- | --- | --: | --- | --- |
| 1 | HEM021 | DM | HEM021-001 | 1941-05-16 | 60 | YEARS | F |
| 2 | HEM021 | DM | HEM021-002 | 1965-04-12 | 35 | YEARS | M |
| 3 | HEM021 | DM | HEM021-003 | 1965-04-12 | 35 | YEARS | M |

**`relsub.xpt`（完整 6 行）**

| Row | STUDYID | USUBJID | RSUBJID | SREL |
| --: | --- | --- | --- | --- |
| 1 | HEM021 | HEM021-001 | HEM021-002 | MOTHER, BIOLOGICAL |
| 2 | HEM021 | HEM021-001 | HEM021-003 | MOTHER, BIOLOGICAL |
| 3 | HEM021 | HEM021-002 | HEM021-001 | CHILD, BIOLOGICAL |
| 4 | HEM021 | HEM021-002 | HEM021-003 | TWIN, DIZYGOTIC |
| 5 | HEM021 | HEM021-003 | HEM021-001 | CHILD, BIOLOGICAL |
| 6 | HEM021 | HEM021-003 | HEM021-002 | TWIN, DIZYGOTIC |

逐行解读：

- **第 1 行与第 3 行**（母子关系 1）：母亲 `001` 对长子 `002` 为 `MOTHER, BIOLOGICAL`，反向 `002` 对 `001` 为 `CHILD, BIOLOGICAL`；
- **第 2 行与第 5 行**（母子关系 2）：母亲 `001` 对次子 `003` 为 `MOTHER, BIOLOGICAL`，反向 `003` 对 `001` 为 `CHILD, BIOLOGICAL`；
- **第 4 行与第 6 行**（双胞胎关系）：`002` 与 `003` 互为 `TWIN, DIZYGOTIC`；
- 共 **3 段关系 × 2 行 = 6 行**；本研究不使用受试者池，因此规范表中的 `POOLID` 未展示（或全空）。
- **版本核实说明**：IG 3.4 原文 p.439 已正确拼写为 **`TWIN, DIZYGOTIC`**（早期版本文档中曾有 `DIZOGOTIC` 笔误，3.4 申报请务必以最新 CDISC CT `C100130` 的 Submission Value 为准）。

### 6.2 示例 2（教学扩充）：两位受试者存在多段关系（Assumption 8）

假设研究 `ABC-002` 中，`ABC-002-010`（成年女性）既是入组婴儿 `ABC-002-011` 的姨妈，又是其乳母。两段关系必须**各自写 2 行，共 4 行**：

| Row | STUDYID | USUBJID | RSUBJID | SREL | 说明 |
| --: | --- | --- | --- | --- | --- |
| 1 | ABC-002 | ABC-002-010 | ABC-002-011 | AUNT, MATERNAL | 关系 1 正向（示意值，提交前核对 CT） |
| 2 | ABC-002 | ABC-002-011 | ABC-002-010 | NEPHEW OR NIECE | 关系 1 反向（按实际性别取更具体词条） |
| 3 | ABC-002 | ABC-002-010 | ABC-002-011 | WET NURSE | 关系 2 正向（CT 无对应时保留具体词） |
| 4 | ABC-002 | ABC-002-011 | ABC-002-010 | INFANT, BREASTFED | 关系 2 反向（示意图；不得丢颗粒度） |

> 实战提示：涉及非 CT 扩展词条时，须在 `Define-XML` 中将 codelist 设为可扩展或按规定说明，并在 `cSDRG` 逐条列明对应 verbatim 与理由。

### 6.3 示例 3（教学扩充）：涉及受试者池 `POOLID` 的双向写法

若 `HEM021-002` 与 `HEM021-003` 组成池 `POOL-TWIN-01`（`POOLDEF` 已定义 2 名成员），并需记录该池与母亲 `HEM021-001` 的关系：

| Row | STUDYID | USUBJID | POOLID | RSUBJID | SREL |
| --: | --- | --- | --- | --- | --- |
| 1 | HEM021 | | POOL-TWIN-01 | HEM021-001 | CHILD, BIOLOGICAL |
| 2 | HEM021 | HEM021-001 | | POOL-TWIN-01 | MOTHER, BIOLOGICAL |

注意：每行 `USUBJID` 与 `POOLID` 均严格二选一；第 1 行主体是池（`USUBJID` 空），第 2 行主体是母亲（`POOLID` 空）。

---

## 7. SAS 实战生成与完整性校验模板

以下脚本演示如何从“单向原始关系采集表”**成对生成双向 `relsub.xpt`**，并执行全量勾稽自检（适用于无池常规人用研究；有池时扩展 `POOLDEF` 联合校验即可）：

```sas
/*====================================================================
 * 功能：由单向受试者关系源表生成双向 RELSUB 并完成核心 QC 校验
 * 适用：SDTMIG v3.4 Section 8.7（常规人用试验，无 POOLID）
 *====================================================================*/

/* 1. 模拟原始单向关系表（仅记录了主体 A -> 对象 B 的一个方向） */
data work.raw_rel;
    length STUDYID $20 USUBJID $40 RSUBJID $40 SREL_FWD $40 SREL_REV $40;
    infile datalines dlm='|' truncover;
    input STUDYID $ USUBJID $ RSUBJID $ SREL_FWD :$40. SREL_REV :$40.;
    datalines;
HEM021|HEM021-001|HEM021-002|MOTHER, BIOLOGICAL|CHILD, BIOLOGICAL
HEM021|HEM021-001|HEM021-003|MOTHER, BIOLOGICAL|CHILD, BIOLOGICAL
HEM021|HEM021-002|HEM021-003|TWIN, DIZYGOTIC|TWIN, DIZYGOTIC
;
run;

/* 2. 展开双向成对记录（每段关系输出 2 行，保留全部独立关系） */
data work.relsub_pre;
    set work.raw_rel;
    length SREL $40 _tmp_id $40;

    /* 方向 1：A -> B */
    SREL = strip(SREL_FWD);
    output;

    /* 方向 2：B -> A（互换主体与相关对象，写入反向视角 SREL） */
    _tmp_id = USUBJID;
    USUBJID = RSUBJID;
    RSUBJID = _tmp_id;
    SREL    = strip(SREL_REV);
    output;

    keep STUDYID USUBJID RSUBJID SREL;
run;

/* 3. 按主键去重并排序输出（注意去重键含 SREL，避免误删多段关系） */
proc sort data=work.relsub_pre
          out=sdtm.relsub(label="Related Subjects")
          nodupkey;
    by STUDYID USUBJID RSUBJID SREL;
run;

/* 4. 核心 QC 校验 */
/* 4.1 校验 USUBJID 与 RSUBJID 均存在于 DM，且排除自引用（A -> A） */
proc sql;
    title "QC-1: RELSUB 中不在 DM 或自引用的异常记录";
    select a.*
    from sdtm.relsub a
    left join sdtm.dm b on a.STUDYID = b.STUDYID and a.USUBJID = b.USUBJID
    left join sdtm.dm c on a.STUDYID = c.STUDYID and a.RSUBJID = c.USUBJID
    where missing(b.USUBJID) or missing(c.USUBJID) or a.USUBJID = a.RSUBJID;

/* 4.2 逐条比对原始关系的两个方向。每种关系分别用原始正向词和反向词匹配。 */
    title "QC-2: 关系缺失或反向词不符";
    select a.*
    from work.raw_rel a
    where missing(a.srel_fwd) or missing(a.srel_rev)
       or not exists (select * from sdtm.relsub b
          where b.studyid=a.studyid and b.usubjid=a.usubjid and b.rsubjid=a.rsubjid
            and b.srel=a.srel_fwd)
       or not exists (select * from sdtm.relsub b
          where b.studyid=a.studyid and b.usubjid=a.rsubjid and b.rsubjid=a.usubjid
            and b.srel=a.srel_rev);
    /* 4.3 本例检查亲生父母及双胞胎，不推断社会关系。 */
    create table relsub_birth as
    select a.*,b.sex,b.brthdtc as birth_a,c.brthdtc as birth_b
    from sdtm.relsub a
    inner join sdtm.dm b on a.studyid=b.studyid and a.usubjid=b.usubjid
    inner join sdtm.dm c on a.studyid=c.studyid and a.rsubjid=c.usubjid;
quit;
data relsub_conflict relsub_birth_review;
    set relsub_birth;
    if srel not in ('MOTHER, BIOLOGICAL','FATHER, BIOLOGICAL') and index(srel,'TWIN')=0 then delete;
    if (srel='MOTHER, BIOLOGICAL' and sex='M') or
       (srel='FATHER, BIOLOGICAL' and sex='F') then output relsub_conflict;
    if prxmatch('/^\d{4}-\d{2}-\d{2}$/',strip(birth_a)) then da=input(birth_a,?? yymmdd10.);
    if prxmatch('/^\d{4}-\d{2}-\d{2}$/',strip(birth_b)) then db=input(birth_b,?? yymmdd10.);
    if n(da,db)<2 then output relsub_birth_review;
    else if index(srel,'TWIN') then do;
        if da ne db then output relsub_birth_review;
    end;
    else if da>=db then output relsub_conflict;
run;
title;
```

> 若研究使用了 `POOLID`，请在校验 4.1 中放宽 `USUBJID` 与 `POOLID` 的联合检查，并增加断言：`where (missing(USUBJID) + missing(POOLID)) ne 1;` 以确保行级互斥；同时校验所有非空 `POOLID`（及池型 `RSUBJID`）均存在于 `POOLDEF`。

---

## 8. 跨表一致性勾稽矩阵

| 勾稽规则 | QC 必查项 |
| --- | --- |
| **主键唯一** | `STUDYID + USUBJID + RSUBJID + SREL` 唯一（有池时为 `STUDYID + POOLID + RSUBJID + SREL`）。 |
| **双向成对** | 对任何两主体 `(A, B)`，正向记录条数必须等于反向记录条数（且 `SREL` 语义互逆）。 |
| **无自引用** | `USUBJID ne RSUBJID`（且 `POOLID ne RSUBJID`）。 |
| **受试者存在性** | 所有非空 `USUBJID` 及非池 `RSUBJID` 均须 ∈ `DM.USUBJID`。 |
| **池依赖闭环** | 若出现 `POOLID`，每行 `USUBJID`/`POOLID` 必有且仅有一个非空；且 `POOLDEF` 必须提交并覆盖全部成员。 |
| **人口学合理性** | `MOTHER`/`FATHER` 性别与 `DM.SEX` 相符、出生日期早于 `CHILD`；双胞胎 `BRTHDTC` 通常一致或相近（差异需解释）。 |

---

## 9. 常见错误清单 + Pinnacle 21 对照与 cSDRG 话术模板

> **SD0064 与 SD1005**　HEM021 示例使用独立成员清单。合并验证要同时从同一项目的 DM 检查 USUBJID 与 RSUBJID。不能将其他研究中的同名或同尾号成员视为同一人。

| 典型错误 / P21 提示方向 | 常见触发原因 | 处理方式 / cSDRG 话术 |
| --- | --- | --- |
| 仅写单向记录（缺反向配对） | 漏掉 Assumption 7 双向生成逻辑 | **真错，必改**。成对补充反向记录与对应视角 `SREL`。 |
| `MOTHER`/`CHILD` 各写 2 遍导致 4 行 | 把一对关系的两个视角误当两段独立关系 | **真错，必改**。一段关系仅 2 行，A→B 与 B→A 各 1 行。 |
| `RSUBJID` 不在 `DM` 中 | 误将未入组家属写入 `RELSUB` 或拼写错误 | **真错，必改**。非受试者关系移至 `APRELSUB`；核对 ID 拼写。 |
| `USUBJID` 与 `POOLID` 同时有值或全空 | 违反行级互斥规则 | **真错，必改**。确保每行有且仅有一个有值。 |
| 使用 `POOLID` 但未提交 `POOLDEF` | 遗漏硬性配套表 | **真错，必改**。补交完整 `POOLDEF` 并核对所有成员。 |
| `SREL` 含非 CT 值 / Decode 值 / 自由文本 | 写了 `"Mother"` 或 `"mom"`，或将 `"brother"` 泛化为 `"RELATIVE, FIRST DEGREE"` | 若属拼写/泛化，**必改**；若 CT 确无对应词条而保留具体词，在 cSDRG 说明：*"No exact term exists in CDISC CT codelist RELSUB (C100130) for collected verbatim '[verbatim]'. Per SDTMIG v3.4 Section 8.7 Assumption 6, a more specific custom term '[SREL]' was retained rather than generalizing to a less specific CT term."* |
| 多段关系被去重/合并成 1 对 | 按 `(USUBJID, RSUBJID)` 误删 | **真错，必改**。去重键须包含 `SREL`，每段关系独立成对输出。 |
| 与 `DM` 性别/出生日期矛盾 | 录入笔误（如双胞胎日期差 1 天或父母 `SEX` 错填） | 回查 CRF 确认；若为原始采集真实情况，保留并在 cSDRG 解释。 |
| 擅自加 `RELSTR`/`RELSTRCD`/`RELDTC` | 误抄非标模板 | **真错，必改**。严格保留 5 个标准变量。 |
| `POOLID` 填入 `RSUBJID` 触发 `RSUBJID` 不在 `DM` 提示 | IG Assumption 5 字面仅写 `DM.USUBJID` | 若确为合法池关系，核实 `POOLDEF` 完整后在 cSDRG 说明：*"Per the RELSUB Specification table (SDTMIG v3.4 Section 8.7, p.438), RSUBJID is populated with POOLID for pool-level relationships defined in POOLDEF."* |

---

## 10. SDTMIG v3.4 vs v3.3 差异清单（含 Appendix E p.453）

| 变更项 | SDTMIG v3.3 | SDTMIG v3.4 | 升级动作 |
| --- | --- | --- | --- |
| 变量数量与名称 | 5 个（`STUDYID, USUBJID, POOLID, RSUBJID, SREL`） | 同左，无增删 | 无需增减列 |
| Core / Role / Type | Req 3 / Exp 1 / Perm 1；全 `Char` | 同左 | 无变化 |
| 域名版本号 | 带有域级版本号（如 v1.0） | **移除域名版本号**（Appendix E Section 2.5 p.453） | `Define-XML` 移除 `Version 1.0` 描述 |
| `SREL` 受控术语 | `RELSUB`（`C100130`） | 同一 codelist，CT 随版本更新 | 升级时逐条复核 Submission Value |
| 官方示例拼写 | 曾出现 `TWIN, DIZOGOTIC` 笔误 | p.439 已修正为 **`TWIN, DIZYGOTIC`** | 核对生产数据拼写无误 |
| 版本声明 | `SDTMIG 3.3` | **`SDTMIG 3.4` / `SDTM 2.0`** | 更新 `TS`（`SDTIGVER`）与 `Define-XML` |

---

## 11. 原文页码速查与进阶自测题

### 11.1 原文页码速查（`SDTMIG_v3.4.pdf`）

| 内容 | PDF 页码 |
| --- | --- |
| Section 2.7 `POOLID` 在人用临床试验中的允许说明 | 16 |
| Section 3.2.1 `RELSUB` 数据集级元数据与 Primary Keys | 20 |
| Section 8.7 `RELSUB` 概述与背景 | 437 |
| Section 8.7 `RELSUB` 5 变量规范表与 Assumptions 1–8 | 438 |
| Section 8.7 Example 1（`HEM021`，`dm.xpt` 3 行 + `relsub.xpt` 6 行） | 439 |
| Appendix E（移除域级版本号等总体修订） | 452–453 |

### 11.2 进阶自测题（6 题，点击展开答案）

> [!question]- 题 1：某研究纳入了患病母亲（已入组）及其照顾者丈夫（未入组），两人夫妻关系能否写进 `RELSUB`？
> **不能。** Section 8.7 Assumption 1 明确 `RELSUB` 仅限**双方均为研究受试者**之间的关系。受试者与非受试者之间的关系只能写入 `SDTMIG-AP` 的 **`APRELSUB`**。

> [!question]- 题 2：`RELSUB` 有几个标准变量？其中是否有 `DOMAIN`、`RELSUBSEQ` 或日期变量？
> 精确 **5 个**（全为 `Char`）：`STUDYID`、`USUBJID`、`POOLID`、`RSUBJID`、`SREL`。**没有** `DOMAIN`、**没有** `RELSUBSEQ`、**没有**日期变量。

> [!question]- 题 3：一对双胞胎和他们的母亲都已入组（类似官方案例 `HEM021`），`relsub.xpt` 至少应有几行？为什么？
> **6 行**。一共存在 3 段关系（母亲-长子、母亲-次子、长子-次子），根据 Assumption 7 每段关系须双向成对写 2 行，3 × 2 = 6 行。

> [!question]- 题 4：如果两位受试者之间存在两段独立关系（例如既是姨妈又是乳母），该怎么表示？SAS 去重时应注意什么？
> **每段关系各自成对写 2 行，共 4 行**（Assumption 8），不得合并成一条复合值。SAS 去重键必须包含 `SREL`（`STUDYID USUBJID RSUBJID SREL`），严禁只按 `(STUDYID, USUBJID, RSUBJID)` 去重。

> [!question]- 题 5：CRF 收集到的亲属关系 verbatim 为 `"brother"`，若一时查不到具体词条，能否先写 `SREL = "RELATIVE, FIRST DEGREE"`？
> **不能。** Assumption 6 明确禁止 `SREL` 比原始收集的 verbatim 更笼统，并以 `"brother"` → `"RELATIVE, FIRST DEGREE"` 作为反面示例。

> [!question]- 题 6：为什么 `RELSUB.USUBJID` 的 Core 是 `Exp` 而不是 `Req`？在什么唯一情形下它允许为空？
> 因为 `RELSUB` 包含可选变量 `POOLID`；当某一行**使用 `POOLID` 标识受试者池**时，该行 `USUBJID` 必须为空（行级二选一），且项目必须提交 `POOLDEF`。不使用 `POOLID` 的研究，每行 `USUBJID` 均必填。

---

## 相关笔记

- [[00_SDTM教程总索引]]
- [[08_关系结构总览_SUPP_RELREC_POOLDEF]]
- [[RELREC_记录关系]]
- [[POOLDEF_池定义]]
- [[SUPP_补充限定]]
- [[RELSPEC_相关样本_v3.4]]
- [[GF_基因组学发现]]
- [[BS_生物样本发现]]
- [[BE_生物样本事件]]
- [[DM_人口学]]
- [[AE_不良事件]]
- [[DS_处置]]
- [[CO_评论]]
- [[09_DefineXML与Pinnacle21]]
- [[10_版本差异_v3.3与v3.4]]
