---
title: RELREC 记录关系（Related Records）
tags:
  - SDTM
  - SDTMIG34
  - 关系与补充结构
  - RELREC
  - Spec参考
category: 关系与补充结构
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
related:
  - "[[00_SDTM教程总索引]]"
  - "[[08_关系结构总览_SUPP_RELREC_POOLDEF]]"
  - "[[SUPP_补充限定]]"
  - "[[RELSUB_受试者关系]]"
  - "[[POOLDEF_池定义]]"
  - "[[RELSPEC_相关样本_v3.4]]"
  - "[[CO_评论]]"
  - "[[AE_不良事件]]"
  - "[[CM_合并用药]]"
  - "[[TU_肿瘤识别]]"
  - "[[TR_肿瘤结果]]"
created: 2026-12-06
updated: 2026-12-20
---

# RELREC 记录关系（Related Records）

> [!summary] 定位：写 RELREC Spec 的单点参考手册（无需再翻 IG 3.4）
> - `RELREC` 是一张“**关系登记表**”——**每一行只登记关系的一个端点**（单条记录、记录组或数据集），同一 `RELID` 的多行合起来才是一条完整的关系。
> - 本文档完整收录 **SDTMIG v3.4 Section 8.2–8.3（PDF 第 429–431 页）** 及引用章节（3.2.1 / 4.1.3 / 4.1.7 Rule 8 / Appendix E）的全部元数据、**精确 7 个标准变量逐字规范**、**CT 摘要**、**记录级 vs 数据集级规则**、**IG 官方案例（含拆域 `FACM` 示范）**、**Spec/SAS 实战与 P21/cSDRG 对照**。
> - Excel 可直接复制粘贴的 Spec 模板：[RELREC_Variables_IG34.csv](../11_Spec模板库/RELREC_Variables_IG34.csv)（UTF-8 with BOM，7 个标准变量，列头对齐 `DM_Variables_IG34.csv`）。

分类：关系与补充结构 ｜ 总索引：[[00_SDTM教程总索引]] ｜ 相关：[[08_关系结构总览_SUPP_RELREC_POOLDEF]]、[[SUPP_补充限定]]、[[RELSUB_受试者关系]]、[[POOLDEF_池定义]]、[[RELSPEC_相关样本_v3.4]]

---

## 1. 定位与边界（放什么 / 不放什么）

`RELREC` 解决的不是“某个变量放不下”，而是“**两条/两组收集到的记录（或两个拆分数据集）之间存在显式业务关系，但单靠记录本身看不出来**”。

SDTMIG v3.4 第 8.2 节与第 8.3 节定义了它的两种用法（共用同一张表与同一套 7 个变量）：
- **Section 8.2（Relating Peer Records）**：受试者内**记录级 / 组级**的对等关系（如治疗某不良事件的合并用药）。
- **Section 8.3（Relating Datasets）**：**数据集级**的关系（如 `TU` 与 `TR`、`CM` 与 `FACM` 的 `ONE`/`MANY` 父子层级关系）。

> [!important] 关键限定词：`collected`（收集到的）
> IG 明确要求：`RELREC` 中表达的必须是**收集到的关系**——要么通过 CRF 上的显式引用或勾选框收集，要么由 CRF 设计本身决定（如运动负荷试验中同步采集的 `VS` 与 `EG`）。**禁止**凭统计相关性、时间接近或同一受试者并发去“猜”关系并写入 `RELREC`。

| ✅ 放 `RELREC` | ❌ 不放 `RELREC`（应放哪里） |
|---|---|
| CRF 明确收集的 `AE` 与治疗它的 `CM`（一对多） | 同一域内同一次采血/联合用药分组 → 用 `--GRPID`（Section 8.1） |
| `LB` 异常结果对应某个 `AE`（跨域记录关系） | 某条记录缺一个标准变量值 → [[SUPP_补充限定]] |
| `PP` 参数由哪些 `PC` 浓度点计算（多对多） | 某条记录的一条自由文本评论 → [[CO_评论]] |
| `TU` 与 `TR`、`CM` 与 `FACM` 数据集级父子关联（`ONE`/`MANY`） | `SUPP--` 或 `CO` 指回父域（已自带父键，严禁建 `RELREC`） |
| `AE` 与 `FA`（或 `FA` 拆分域 `FACM`）数据集级关联 | 两个受试者是母子/双胞胎 → [[RELSUB_受试者关系]] |
| 同一事件在 `AE` 与 `CE` 各有一条且 CRF 明确指向同一事件 | 样本等分/衍生谱系 → v3.4 用 [[RELSPEC_相关样本_v3.4]]（v3.3 才变通用 `RELREC`） |
| | 临床业务内容（如 `AETERM`、`CMDOSE`）→ 留在原父域 |

> [!tip] 零基础提示：为什么 `RELREC` 一行不够？
> 一行只登记关系的一个“端点”。若 `AE #5` 与 `CM #11`、`CM #12` 相关，必须写 3 行：1 行 `AE` + 2 行 `CM`，三行的 `RELID` 相同。同一个 `RELID` 若只有 1 行、找不到另一端，在逻辑上就是悬空错误。

---

## 2. 数据集级元数据与物理结构（Datasets Spec 直接抄）

### 2.1 `Datasets` 表标准元数据（对照 Section 3.2.1 p.20 & Section 8.2.1 p.429）

| 元数据属性 | 标准取值 | 备注 |
|---|---|---|
| Dataset Name | `RELREC` | 关系数据集缩写大写 |
| Filename | `relrec.xpt` | SAS Transport V5 文件名小写 |
| Dataset Label | `Related Records` | IG 规范标题：`Related Records — Relationship` |
| Class | `RELATIONSHIP` | 特殊用途关系结构（非通用观察类） |
| Structure | `One record per related record, group of records or dataset` | 每条被关联的记录、记录组或数据集一行 |
| Purpose | `Tabulation` | 制表数据集 |
| Repeating | `Yes` | 同一 `USUBJID` 可有多行 |
| IsReferenceData | `No` | 包含受试者级或数据集级关系 |
| Primary Keys | `STUDYID, RDOMAIN, USUBJID, IDVAR, IDVARVAL, RELID` | Section 3.2.1 p.20 明确列出（数据集级时 `USUBJID`、`IDVARVAL` 均为空） |
| 是否有 `DOMAIN` / `--SEQ` | **均没有** | 靠 `RDOMAIN` 区分所指向的域；用 `IDVAR`/`IDVARVAL` 指向父域 `--SEQ` |
| 允许追加 Timing 变量？ | **严禁**（Section 4.1.3 p.22） | `VISIT`、`VISITNUM`、`EPOCH` 等不得加入 `RELREC` |
| 标准变量总数 | **精确 7 个** | **Req 4 / Exp 3**；**全部为 `Char`（Char 7 / Num 0）** |

### 2.2 记录级 vs 数据集级结构速对比

| 维度 | 记录级 / 组级（Section 8.2） | 数据集级（Section 8.3） |
|---|---|---|
| `USUBJID` | **必填**（与父域一致，须在 `DM` 中） | **必须为空** |
| `IDVAR` | `--SEQ`、`--GRPID`、`--SPID`、`--REFID` 等 | `--GRPID`、`--SPID`、`--REFID`、`--LNKID`、`--LNKGRP`（**严禁 `--SEQ`**） |
| `IDVARVAL` | **必填**（始终字符型，如 `"5"`、`"COMBO1"`） | **必须为空** |
| `RELTYPE` | **必须为空** | **必填**（`ONE` 或 `MANY`） |
| `RDOMAIN` | 2 字符父域缩写（如 `AE`、`CM`） | 通常 2 字符；**拆分 FA 域可填 4 字符**（如 `FACM`，Section 4.1.7 Rule 8） |
| `RELID` | 同一 `USUBJID` 内唯一标识一条关系 | 同一数据集级关系的两行填相同 `RELID` |

---

## 3. 7 个标准变量全量规范表（Variables Spec 直接抄）

> Excel Spec 直接复制：[RELREC_Variables_IG34.csv](../11_Spec模板库/RELREC_Variables_IG34.csv)（UTF-8 with BOM）。

### 3.1 功能分组速记（2 组共 7 个）

| 分组 | 包含变量 | 数量 |
|---|---|---|
| ① 定位端点键（Identifiers） | `STUDYID`、`RDOMAIN`、`USUBJID`、`IDVAR`、`IDVARVAL` | 5 |
| ② 关系描述（Record Qualifiers） | `RELTYPE`、`RELID` | 2 |

### 3.2 官方物理顺序 7 变量逐字规范表（IG 3.4 p.429）

| # | Variable Name | 官方 Variable Label | Type | CT / Codelist / Format¹ | Role | Core | Spec 常用 Origin | 中文释义与 CDISC Notes 原文细则 |
| --: | --- | --- | --- | --- | --- | --- | --- | --- |
| 1 | `STUDYID` | Study Identifier | Char | — | Identifier | **Req** | Protocol | 研究唯一编号；必须与关联的父域记录一致。 |
| 2 | `RDOMAIN` | Related Domain Abbreviation | Char | `(DOMAIN)` | Identifier | **Req** | Assigned | 所指向父记录所在域的缩写（`C66734`）。**例外**：数据集级关系指向拆分 `FA` 域时可填 4 字符数据集名（如 `FACM`）。 |
| 3 | `USUBJID` | Unique Subject Identifier | Char | — | Identifier | Exp | Derived | 跨研究唯一受试者 ID。记录级/组级必填；**数据集级关系必须留空**。 |
| 4 | `IDVAR` | Identifying Variable | Char | `*` | Identifier | **Req** | Assigned | 在 `RDOMAIN` 数据集中用于定位相关记录的变量名（如 `--SEQ`、`--GRPID`）。**数据集级严禁用 `--SEQ`**。 |
| 5 | `IDVARVAL` | Identifying Variable Value | Char | — | Identifier | Exp | Derived / Assigned | `IDVAR` 的取值。**始终存字符型**（例如 `AESEQ=5` 存 `"5"`）。**数据集级关系必须留空**。 |
| 6 | `RELTYPE` | Relationship Type | Char | `(RELTYPE)` | Record Qualifier | Exp | Assigned | 标识关系中的层级类型，仅允许 `"ONE"` 或 `"MANY"`。**仅用于数据集级关系**（Section 8.3）；记录级必须留空。 |
| 7 | `RELID` | Relationship Identifier | Char | — | Record Qualifier | **Req** | Assigned | 同一 `USUBJID` 内唯一的关系 ID。同一 `USUBJID` 下 `RELID` 相同的行视为互相关联；申办方自定义，推荐统一命名规范。 |

> **IG 原文表注**：¹ `*` 表示可能受控术语约束；圆括号 `(CODELIST)` 表示直接绑定 CDISC/NCI 代码表。

### 3.3 高频易混点深剖

1. **`IDVAR` vs `IDVARVAL`**：`IDVAR` 填**变量名**（如 `AESEQ`），`IDVARVAL` 填**值**（如 `"5"`），切勿写反。且 `IDVAR` 必须是父域真实存在的列（如 `DM` 无 `DMSEQ`，不可写 `DMSEQ`）。
2. **`IDVARVAL` 永远是 `Char`**：即使父域 `--SEQ` 是数值型，`IDVARVAL` 也按字符保存，且格式须与父域值精确匹配（勿写 `"005"`、`"5.0"` 或带前导空格）。
3. **数据集级严禁用 `--SEQ`**：IG Section 8.3.1 明确 `--SEQ` 仅在“单个受试者、单个数据集内”有意义，不能跨数据集做 merge/join。必须用 `--GRPID`、`--SPID`、`--REFID`、`--LNKID`、`--LNKGRP` 等跨表键。
4. **`RELTYPE` 不是业务因果类型**：`ONE`/`MANY` 只表达基数层级（父/子），不表达“因果/伴随/治疗”。
5. **`RELID` 唯一范围**：`RELID` 仅在**同一 `USUBJID` 内**唯一（不同受试者均可从 `1` 开始），但同一受试者内不得用同一 `RELID` 表示两条互不相关的关系。建议全研究统一用纯数字或统一大写字母编码。
6. **拆分 `FA` 域 `RDOMAIN` 的特殊规则（Section 4.1.7 Rule 8 p.24）**：若数据集级关系连接 `CM` 与拆分的 `FACM`，`RELREC.RDOMAIN` 可填 4 字符 **`FACM`**（长度建议至少 `Char(4)`）；这与 `SUPPFACM` 的 `RDOMAIN` 必须填 2 字符 `FA` 不同！

---

## 4. 受控术语（CT）摘要

| Codelist Name | NCI Code | Extensible | 绑定变量 | 允许值 / 说明 |
| --- | --- | --- | --- | --- |
| `DOMAIN` | `C66734` | Yes | `RDOMAIN` | 两字符域缩写（`AE`、`CM`、`LB`、`TU`、`TR`、`PC`、`PP`、`FA` 等）；拆分 `FA` 域数据集级关系允许 4 字符（如 `FACM`）。 |
| `RELTYPE` | `C78737` | No | `RELTYPE` | 仅允许 **`ONE`**（一端/父端）与 **`MANY`**（多端/子端）。记录级关系留空。 |

---

## 5. 官方规则与 Assumptions 逐条详解

虽然 `RELREC` 在 IG 3.4 中未单列 `Assumptions` 小节，但 Section 8.2、8.3 及引用章节给出了 **8 条强制规则**：

1. **仅记录收集到的关系**（p.429）：必须是 CRF 显式引用、勾选框或 CRF 设计本身确立的关系。
2. **用 `--GRPID` 压缩行数**（Section 8.1 p.428 & 8.2 p.429）：若多条同域记录在业务上作为一个整体（如联合用药 `CMGRPID = "COMBO1"`），在 `RELREC` 中只需写 1 行 `IDVAR="CMGRPID"`、`IDVARVAL="COMBO1"`。
3. **数据集级关系仅用于拆分且需联合分析的数据集**（Section 8.3 p.430）：`SUPP--` 与 `CO` 自带父记录键，**无需**在 `RELREC` 中声明它们与父域的关系。
4. **`RELTYPE` 的合法组合**（Section 8.3.1 p.431）：
   - **`ONE` + `ONE`**：无层级关系，同一 `USUBJID` 内各数据集最多 1 条记录匹配同一 `IDVAR` 值。
   - **`ONE` + `MANY`**（或书写倒序的 **`MANY` + `ONE`**）：存在父子层级，`ONE` 端 1 条可对应 `MANY` 端多条。
   - **`MANY` + `MANY`**：少见且 merge/join 极易产生笛卡尔积（如 `PP` 与 `PC`），通常仅作关系声明而不用于直接 merge。
5. **数据集级关系 `USUBJID` 与 `IDVARVAL` 必须为空**，且 **`IDVAR` 禁止使用 `--SEQ`**（p.431）。
6. **`RELID` 匹配原则**（p.429）：同一 `USUBJID` 下 `RELID` 相同的所有行视为一个关系组；记录级关系允许同一条父记录出现在多个不同 `RELID` 中。
7. **拆分 Findings About 域特例**（Section 4.1.7 Rule 8 p.24）：数据集级关系指向 `FACM` 等拆分 `FA` 域时，`RDOMAIN` 可填 4 字符数据集名 `FACM`。
8. **禁止追加 Timing 变量与临床列**（Section 4.1.3 p.22）：`RELREC` 固定 7 列，严禁塞入 `VISIT`、`EPOCH`、`AETERM`、`CMTRT` 等列。

---

## 6. 与其他域的关系

- **与 [[DM_人口学]]**：记录级 `USUBJID` 必须在 `DM` 中存在；数据集级 `USUBJID` 留空。
- **与 [[SUPP_补充限定]]**：`SUPP--` 存“非标准变量值”，`RELREC` 存“记录间关联”；**`SUPP--` 自带父键，严禁建 `RELREC`**。
- **与 [[CO_评论]]**：`CO` 存自由文本评论且自带父键，**无需建 `RELREC`**。
- **与 [[RELSUB_受试者关系]]**：`RELREC` 关联“记录”，`RELSUB` 关联“受试者”（如母子）。跨受试者关系不能用 `RELREC`。
- **与 [[POOLDEF_池定义]]**：`POOLDEF` 定义受试者池成员，不能用 `RELREC` 替代。
- **与 [[RELSPEC_相关样本_v3.4]]**：v3.4 样本谱系（等分/衍生）用 `RELSPEC`，不再用 `RELREC` 变通；但样本事件/发现“记录”之间的业务关系仍可用 `RELREC`。
- **与 [[AE_不良事件]] / [[CM_合并用药]] / [[LB_实验室检查]]**：最经典记录级一对多/多对多场景；因果判断强度仍存 `AEREL` 或 `SUPPAE`，`RELREC` 只表达“相关”。
- **与 [[TU_肿瘤识别]] / [[TR_肿瘤结果]]**：最经典数据集级 `ONE`/`MANY` 场景（§8.3.1 历史示例 `TULNKID` / `TRLNKID`；注：CDISC §1.5 官方勘误将通用 `MANY` 端更正为 `--LNKGRP`，但肿瘤专域中 `TRLNKGRP` 已用于 `TR-RS` 链路，故 `TU-TR` 不得机械替换）。
- **与 [[PC_药代动力学浓度]] / [[PP_药代动力学参数]]**：典型多对多场景（见 IG Section 6.3.5.9.3）。

---

## 7. 官方完整示例记录

### 7.1 IG Section 8.2.2 Example 1：同一 AE 参与两条独立关系（p.430）

`USUBJID = "123456"` 的 `AE #5` 分别与 2 条 `CM` 及 2 条 `LB` 有收集关系，但 `CM` 与 `LB` 之间**无**收集关系，因此必须拆为两个不同的 `RELID`：

| Row | STUDYID | RDOMAIN | USUBJID | IDVAR | IDVARVAL | RELTYPE | RELID |
| --: | --- | --- | --- | --- | --- | --- | --- |
| 1 | EFC1234 | AE | 123456 | AESEQ | 5 | | 1 |
| 2 | EFC1234 | CM | 123456 | CMSEQ | 11 | | 1 |
| 3 | EFC1234 | CM | 123456 | CMSEQ | 12 | | 1 |
| 4 | EFC1234 | AE | 123456 | AESEQ | 5 | | 2 |
| 5 | EFC1234 | LB | 123456 | LBSEQ | 47 | | 2 |
| 6 | EFC1234 | LB | 123456 | LBSEQ | 48 | | 2 |

### 7.2 IG Section 8.2.2 Example 2 & Example 3：合并关系与 `--GRPID` 压缩（p.430）

若收集方式表明 `AE`、`CM`、`LB` 全属同一条关系，合并到 `RELID = 1`（Example 2，5 行）。进一步若两条 `CM` 在 `CM` 域已用 `CMGRPID = "COMBO1"` 分组，则压缩为 **4 行**（Example 3）：

| Row | STUDYID | RDOMAIN | USUBJID | IDVAR | IDVARVAL | RELTYPE | RELID |
| --: | --- | --- | --- | --- | --- | --- | --- |
| 1 | EFC1234 | AE | 123456 | AESEQ | 5 | | 1 |
| 2 | EFC1234 | CM | 123456 | CMGRPID | COMBO1 | | 1 |
| 3 | EFC1234 | LB | 123456 | LBSEQ | 47 | | 1 |
| 4 | EFC1234 | LB | 123456 | LBSEQ | 48 | | 1 |

> 注：IG 8.2.2 原文描述写 `"COMBO 1"`（带空格），表格数据行写 `COMBO1`（无空格）；实战中必须与 `cm.xpt` 的 `CMGRPID` **逐字完全一致**。

### 7.3 IG Section 8.3.1 Example 1（历史示例）：数据集级 `TU` 与 `TR`（p.431）

| Row | STUDYID | RDOMAIN | USUBJID | IDVAR | IDVARVAL | RELTYPE | RELID |
| --: | --- | --- | --- | --- | --- | --- | --- |
| 1 | EFC1234 | TU | | TULNKID | | ONE | 1 |
| 2 | EFC1234 | TR | | TRLNKID | | MANY | 1 |

> [!note] §1.5 官方勘误与肿瘤专域区别
> CDISC 官方勘误已将 §1.5 通用说明中 `RELTYPE = MANY` 端更正为 `--LNKGRP`（而非 `--LNKID`），并说明 v3.4 部分历史示例未系统同步。但在肿瘤专域（TR Assumptions 1–2，p.352）中，`TULNKID` ↔ `TRLNKID` 用于关联同一病灶，而 `TRLNKGRP` 专门标识支撑 `RS.RSLNKGRP` 的测量组；教学与建模时须区分两类业务键，**不得**将 `TU-TR` 的 `TRLNKID` 机械改为 `TRLNKGRP`。

### 7.4 IG Section 4.1.7 Rule 8 Example：拆分 `FA` 域 `FACM` 数据集级关系（p.24）

| Row | STUDYID | RDOMAIN | USUBJID | IDVAR | IDVARVAL | RELTYPE | RELID |
| --: | --- | --- | --- | --- | --- | --- | --- |
| 1 | ABC | CM | | CMSPID | | ONE | 1 |
| 2 | ABC | FACM | | FASPID | | MANY | 1 |

> 实战要点：`RDOMAIN` 在第 2 行直接填写了 4 字符的 **`FACM`**，方便审阅者直接定位到 `facm.xpt` 而非歧义的 `FA`。

---

## 8. Spec 撰写与 SAS 编程实战手册

### 8.1 编写 `RELREC` Spec 的 5 张表必检清单

| Spec 工作表 | 必检项 |
| --- | --- |
| **`Datasets`** | Dataset=`RELREC`、Class=`RELATIONSHIP`、Structure=`One record per related record, group of records or dataset`、Keys=`STUDYID, RDOMAIN, USUBJID, IDVAR, IDVARVAL, RELID`。 |
| **`Variables`** | 精确 7 列全 `Char`；顺序严丝合缝；若涉及 `FACM` 等拆域，`RDOMAIN` 长度设为 `4`（否则 `2`）；`IDVARVAL` 设为 `Char`（如 `200`）。 |
| **`Methods`** | 写明每类 `RELID` 的业务含义（如 AE-CM 关联来源 CRF 页面）、数据集级关系 `IDVAR` 合并键及 `ONE`/`MANY` 依据。 |
| **`CodeLists`** | `RDOMAIN` 绑定 `(DOMAIN)`（若用 `FACM` 需在 Define 中注明拆分扩展）；`RELTYPE` 绑定 `(RELTYPE)`（仅 `ONE`/`MANY`）。 |
| **`ValueLevel`** | 一般无需 VLM；在 `cSDRG` 中说明每组关系的业务语义与合并方式。 |

### 8.2 SAS 构建与校验模板

```sas
/* 构建记录级 RELREC 示例：AE 与治疗 AE 的 CM（假设已整理好带非空且分组正确 RELID 的映射表 ae_cm_map） */
data work.relrec_rec;
    length STUDYID $20 RDOMAIN $4 USUBJID $40 IDVAR $8 IDVARVAL $200 RELTYPE $4 RELID $20;
    set work.ae_cm_map;
    if missing(RELID) then put "ERR" "OR: [RELREC] 记录级 RELID 缺失: " USUBJID= aeseq= cmseq=;
    /* 输出 AE 端点 */
    RDOMAIN  = "AE";
    IDVAR    = "AESEQ";
    IDVARVAL = strip(put(aeseq, best12.)); /* 始终转为字符且无前导空格 */
    RELTYPE  = "";                         /* 记录级 RELTYPE 必须留空 */
    output;
    /* 输出 CM 端点 */
    RDOMAIN  = "CM";
    IDVAR    = "CMSEQ";
    IDVARVAL = strip(put(cmseq, best12.));
    RELTYPE  = "";
    output;
    keep STUDYID RDOMAIN USUBJID IDVAR IDVARVAL RELTYPE RELID;
run;

/* 构建数据集级关系（TU-TR，保留专域病灶键 TULNKID/TRLNKID，USUBJID 与 IDVARVAL 留空） */
data work.relrec_ds;
    length STUDYID $20 RDOMAIN $4 USUBJID $40 IDVAR $8 IDVARVAL $200 RELTYPE $4 RELID $20;
    STUDYID = "ABC-001"; USUBJID = ""; IDVARVAL = ""; RELID = "100";
    RDOMAIN = "TU"; IDVAR = "TULNKID"; RELTYPE = "ONE";  output;
    RDOMAIN = "TR"; IDVAR = "TRLNKID"; RELTYPE = "MANY"; output;
run;

/* 1. 显式拼接记录级与数据集级关系 */
data work.relrec_all;
    set work.relrec_rec work.relrec_ds;
run;

/* 2. 先核查重复键及 RELTYPE 冲突（留档诊断，严禁直接 nodupkey 掩盖冲突） */
/* 将空值与非空的混用也列为冲突。同键全部空值可出现在记录级关联中。 */
proc sql;
    create table work.relrec_dup as
    select studyid, rdomain, usubjid, idvar, idvarval, relid,
           count(*) as n_rows, count(distinct reltype) as n_types,
           sum(missing(reltype)) as n_blank
    from work.relrec_all
    group by studyid, rdomain, usubjid, idvar, idvarval, relid
    having count(*)>1;
quit;
data work.relrec_conflict;
    set work.relrec_dup;
    if n_types>1 or (n_types=1 and n_blank>0);
run;
data _null_;
    if n_bad>0 then do;
        put 'ERROR: 请先核查 work.relrec_conflict。' n_bad=;
        abort cancel;
    end;
    stop;
    set work.relrec_conflict nobs=n_bad;
run;
proc sort data=work.relrec_all(keep=STUDYID RDOMAIN USUBJID IDVAR IDVARVAL RELTYPE RELID)
          out=sdtm.relrec nodupkey dupout=work.relrec_exact_dups;
    by STUDYID RDOMAIN USUBJID IDVAR IDVARVAL RELID RELTYPE;
run;
```

---

## 9. 跨表一致性勾稽矩阵

| 关联对象 | QC 必查勾稽规则 |
| --- | --- |
| **所有父域** | 每行 `RDOMAIN` 对应的物理 `.xpt` 必须存在；`IDVAR` 必须是该域真实存在的变量名。 |
| **记录级端点存在性** | `USUBJID` ∈ `DM.USUBJID`；按 `(USUBJID, IDVAR=IDVARVAL)` 在父域中**必须至少命中 1 条真实记录**（无孤儿指针）。 |
| **组级 `--GRPID` 校验** | 用 `--GRPID` 时，父域中该 `USUBJID + --GRPID` 必须存在且确实涵盖对应分组记录。 |
| **数据集级匹配键** | `USUBJID` 与 `IDVARVAL` 均为空；`RELTYPE` 仅取 `ONE`/`MANY`；`IDVAR` 非 `--SEQ` 且两侧数据集均存在该变量。 |
| **`RELID` 完整性** | 每个 `(USUBJID, RELID)`（数据集级为 `RELID`）至少包含 **2 行**，无单端悬空记录。 |
| **`SUPP--` / `CO`** | 确认 `RELREC` 中未出现 `RDOMAIN` 为 `SUPP--` 或 `CO` 的冗余关系行。 |

---

## 10. 常见错误清单 + Pinnacle 21 核查对照与 cSDRG 模板

### 10.1 高频错误速查

1. **关系悬空**：某 `RELID` 只有 1 行记录。
2. **`IDVAR` 与 `IDVARVAL` 写反**：如 `IDVAR="5"`、`IDVARVAL="AESEQ"`。
3. **数据集级误用 `--SEQ`**：`USUBJID` 为空却写 `IDVAR="AESEQ"`。
4. **数据集级未留空 `USUBJID`/`IDVARVAL`**，或**记录级误填 `RELTYPE`**。
5. **`IDVARVAL` 格式失配**：`AESEQ=5` 却存 `"005"` 或 `"5.0"`。
6. **两端 `USUBJID` 不同**：跨受试者应改用 [[RELSUB_受试者关系]]。
7. **把 `RELID` 当业务类型用**（如填 `"CAUSAL"` 导致多条关系被错误合并）。
8. **冗余指向 `SUPP--`/`CO`**，或把“时间接近”编造成关系。
9. **塞入非标列**：如 `AETERM`、`VISITNUM`、`EPOCH`。

### 10.2 Pinnacle 21（SDTMIG 3.4）核查对照与 cSDRG 说明模板

| 典型 P21 提示方向 | 常见触发原因 | 处理与 cSDRG 话术 |
| --- | --- | --- |
| `RELREC` 关系只有 1 行 / 无对应端点 | 过滤父域时漏删 `RELREC`，或 `IDVARVAL` 拼写/前导零不一致 | **真错，必改**。确保每次父域过滤后同步重算 `RELREC` 并核对 `strip(put(...))`。 |
| `IDVAR` 在 `RDOMAIN` 中不存在 | 指向未纳入提交的 `Perm` 列或误写 `DMSEQ` | **真错，必改**。核实父域变量表。 |
| `RELTYPE` 在记录级有值 / 数据集级为空 | 混淆 Section 8.2 与 Section 8.3 规则 | **真错，必改**。严格二分：记录级留空，数据集级必填 `ONE`/`MANY`。 |
| `RDOMAIN` 填入 4 字符 `FACM` 触发 `CT2002` | 数据集级关系指向拆分 `FA` 域 | **IG 允许（可解释）**。cSDRG 话术：*"Per SDTMIG v3.4 Section 4.1.7 Rule 8, 4-character dataset name 'FACM' is used in RELREC.RDOMAIN to identify the split Findings About dataset in the dataset-level relationship."* |
| 数据集级 `MANY`/`MANY` 提示 | 如 `PP` 与 `PC` 关系 | 确认业务确实为多对多并在 cSDRG 说明不可直接按单键一对一合并。 |

---

## 11. SDTMIG v3.4 vs v3.3 差异清单（含 Appendix E p.458）

| 变更项 | SDTMIG v3.3 | SDTMIG v3.4 | 升级动作 |
| --- | --- | --- | --- |
| **变量清单与结构** | 7 变量（全 Char），结构与 Key 一致 | **无新增/删除变量**；Primary Keys 明确为 `STUDYID, RDOMAIN, USUBJID, IDVAR, IDVARVAL, RELID` | 按 Key 执行唯一性校验 |
| **Section 8.2.2 导语** | 旧版描述 | **澄清导语文字**，更清晰地说明如何在 `RELREC` 中表达关系（Appendix E p.458） | 复核关系业务语义文档 |
| **新增关联场景** | 无 `RELSPEC`/`BE`/`BS`/`GF`/`CP` | **新增 `RELSPEC`**（样本谱系不再用 `RELREC` 变通）；`FA` 示例（如 `AE`-`FA`）补充 `RELREC` | 迁移样本谱系至 [[RELSPEC_相关样本_v3.4]] |
| **CT / 版本声明** | `RDOMAIN`=C66734、`RELTYPE`=C78737 | 随最新 CT 包同步更新 | Define 中声明 `SDTMIG 3.4` / `SDTM 2.0` |

---

## 12. 原文页码速查与进阶自测题

### 12.1 原文页码速查（`SDTMIG_v3.4.pdf`）

| 内容 | PDF 页码 |
| --- | --- |
| Section 3.2.1 `RELREC` 数据集级元数据与 Keys | 20 |
| Section 4.1.3 禁止向 `RELREC` 添加 Timing 变量 | 22 |
| Section 4.1.7 Rule 8（拆分 `FA` 域 `FACM` 在 `RELREC.RDOMAIN` 填 4 字符） | 24 |
| Section 8.1 `--GRPID` 分组压缩说明与示例 | 428 |
| Section 8.2 & 8.2.1 `RELREC` 规范表（7 变量） | 429 |
| Section 8.2.2 Example 1–3（记录级与组级示例） | 430 |
| Section 8.3 & 8.3.1 数据集级关系与 `ONE`/`MANY` 示例 | 430–431 |
| Appendix E（`RELREC` 修订历史） | 458 |

### 12.2 进阶自测题（7 题，点击展开答案）

> [!question]- 题 1：受试者 `001` 的 `AE #5` 同时与 `CM #11`、`CM #12` 相关，需要在 `RELREC` 写几行？如果 `CM #11` 与 `CM #12` 已有 `CMGRPID = "COMBO1"` 呢？
> 未分组时写 **3 行**（1 行 `AE` + 2 行 `CM`，同一 `RELID`）；若已用 `CMGRPID = "COMBO1"` 分组，可压缩为 **2 行**（1 行 `AE #5` + 1 行 `CMGRPID = "COMBO1"`）。

> [!question]- 题 2：在数据集级关系（如 `TU` 与 `TR`）中，能否将 `IDVAR` 设为 `TUSEQ` 和 `TRSEQ`？为什么？
> **严禁。** `--SEQ` 只在“单个受试者、单个数据集内”有意义，不能跨数据集做 merge/join；数据集级必须使用 `--LNKID`、`--GRPID`、`--REFID`、`--SPID`、`--LNKGRP` 等跨表键。

> [!question]- 题 3：记录级关系中 `IDVAR = "AESEQ"`，父域 `AESEQ` 是数值型 `5`，那么 `RELREC.IDVARVAL` 应该是什么类型、填什么？能否填 `RELTYPE = "ONE"`？
> **`IDVARVAL` 始终为字符型**，填 `"5"`（无前导零、无小数点）；**`RELTYPE` 必须留空**（`ONE`/`MANY` 仅用于数据集级关系）。

> [!question]- 题 4：在拆分的 Findings About 数据集 `FACM` 中，在 `SUPPFACM` 里 `RDOMAIN` 填什么？在 `RELREC` 数据集级关系里 `RDOMAIN` 又可以填什么？
> `SUPPFACM` 中 `RDOMAIN` **必须填 2 字符 `"FA"`**（Section 4.1.7 Rule 7）；`RELREC` 数据集级关系中 `RDOMAIN` **可以填 4 字符 `"FACM"`**（Section 4.1.7 Rule 8）。

> [!question]- 题 5：是否需要为 `SUPPAE` 和 `CO` 建立与父域 `AE` 之间的 `RELREC` 关系？
> **不需要，严禁冗余。** `SUPP--` 和 `CO` 本身已经自带父记录键（`STUDYID`, `RDOMAIN`, `USUBJID`, `IDVAR`, `IDVARVAL`），直接关联即可。

> [!question]- 题 6：同一个 `USUBJID` 的 `AE #5` 分别与 2 条 `CM` 及 2 条 `LB` 有关，但 `CM` 与 `LB` 之间**没有**收集关系，该用几个 `RELID`？
> **2 个不同的 `RELID`**（例如 `RELID=1` 放 `AE #5 + CM`，`RELID=2` 放 `AE #5 + LB`）。同一条 `AE #5` 允许在不同 `RELID` 中重复出现。

> [!question]- 题 7：能否在 `RELREC` 中追加 `VISITNUM`、`VISIT` 或 `EPOCH` 等 Timing 变量？
> **不能。** Section 4.1.3 明确规定 Timing 变量禁止添加到 `RELREC`（或 `SUPPQUAL`）中。

---

## 相关笔记

- [[00_SDTM教程总索引]]
- [[08_关系结构总览_SUPP_RELREC_POOLDEF]]
- [[SUPP_补充限定]]
- [[RELSUB_受试者关系]]
- [[POOLDEF_池定义]]
- [[RELSPEC_相关样本_v3.4]]
- [[CO_评论]]
- [[DM_人口学]]
- [[AE_不良事件]]
- [[CM_合并用药]]
- [[LB_实验室检查]]
- [[TU_肿瘤识别]]
- [[TR_肿瘤结果]]
- [[PC_药代动力学浓度]]
- [[PP_药代动力学参数]]
- [[09_DefineXML与Pinnacle21]]
- [[10_版本差异_v3.3与v3.4]]
