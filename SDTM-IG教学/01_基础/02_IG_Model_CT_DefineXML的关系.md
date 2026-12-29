---
title: 02 SDTMIG、SDTM Model、CT、Define-XML 的关系
tags:
  - SDTM
  - SDTMIG34
  - 基础
  - 元数据
  - CT
  - DefineXML
category: 基础
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
related:
  - "[[00_SDTM教程总索引]]"
  - "[[01_SDTM是什么]]"
  - "[[04_变量角色与Core属性]]"
  - "[[07_受控术语与编码]]"
  - "[[09_DefineXML与Pinnacle21]]"
  - "[[10_版本差异_v3.3与v3.4]]"
created: 2026-12-06
updated: 2026-12-20
---

# 02 SDTMIG、SDTM Model、CT、Define-XML 的关系

> IG 对照　[IG 第 7 页](../../SDTMIG_v3.4.pdf#page=7)、[IG 第 9 页](../../SDTMIG_v3.4.pdf#page=9)、[IG 第 36 页](../../SDTMIG_v3.4.pdf#page=36) · [来源索引](../../SDTMIG_v3.4_来源索引.md)

> [!summary] 一句话看懂四层标准（对标 SDTMIG v3.4 Section 1.4.1, 2.1–2.2, 3.1, 3.2.1.2, 4.3.1）
> - **SDTM Model 定概念，SDTMIG 定落地，CT 定取值，Define-XML 定机器可读元数据。**
> - 本篇补齐了写 Spec 必查的 **IG 域规范表逐列读法**、**`Controlled Terms, Codelist or Format` 列七种教学情形**、**`CDISC Notes`/`Core` 灰色列属性（Section 3.1）** 以及 **Value-Level Metadata (VLM) 完整概念（Section 3.2.1.2）**。

分类：基础 ｜ 总索引：[[00_SDTM教程总索引]] ｜ 上一篇：[[01_SDTM是什么]] ｜ 下一篇：[[03_域的分类与数据集结构]]

---

## 1. 一张图看清四层协作关系

```mermaid
flowchart TD
    A[SDTM Model v2.0<br/>概念模型：观测类、变量角色、通用命名规则] --> B[SDTMIG v3.4<br/>实施指南：每个域的变量表、Core、Assumptions、Examples]
    C[CDISC Controlled Terminology<br/>受控术语（NCI EVS）：每个变量允许取什么值] --> B
    B --> D[你的 SDTM 数据集<br/>dm.xpt / ae.xpt / lb.xpt ...]
    C --> D
    D --> E[Define-XML 2.1<br/>将结构、变量、Codelist、VLM、Origin、Method 写成机器可读元数据]
    E --> F[Pinnacle 21 校验器<br/>数据集 vs IG/Model/CT vs Define 三方逐项比对]
```

| 层次 | 权威文件 / 标准 | 回答的核心问题 | 维护方 |
|---|---|---|---|
| 概念模型层 | **SDTM v2.0**（旧 v1.7） | 什么是观测类？变量有哪些角色？哪些通用变量允许借用？ | CDISC SDS |
| 实施指南层 | **SDTMIG v3.4**（旧 v3.3） | 具体域（如 DM/AE/LB）包含哪些变量？Label/Role/Core/业务规则是什么？ | CDISC SDS |
| 受控术语层 | **CDISC CT**（按季度发布于 NCI EVS） | `SEX`、`AESEV`、`LBTESTCD` 允许填哪些精确字符串？是否可扩展？ | CDISC CT + NCI EVS |
| 提交元数据层 | **Define-XML 2.1**（旧 2.0） | **这次提交**实际包含哪些数据集、列、长度、Codelist、VLM 与派生算法？ | 申办方生成 |

---

## 2. SDTM Model：定义“语法”的概念模型

SDTM Model（v3.4 对应 **SDTM v2.0**；旧版 v3.3 对应 **SDTM v1.7**）是抽象概念框架，包含 5 大支柱：

1. **观测（Observation）**：一次测量、一个事件或一次干预（对应数据集中的一行）。
2. **三大通用观察类（General Observation Classes）**：`Interventions`（干预）、`Events`（事件）、`Findings`（发现）。
3. **五大变量角色（Roles）**：`Identifier`、`Topic`、`Timing`、`Qualifier`（含 5 个子类）、`Rule`。
4. **标准命名片段与通用变量池**：如 `--TESTCD`、`--ORRES`、`--DTC`、`--SEQ` 等；IG 规范表只是从中挑出常用子集，**同观察类的其他 SDTM 变量只要不被禁止，仍可按 `Perm` 借用**（详见 [[03_域的分类与数据集结构]]）。
5. **关系与辅助结构**：`RELREC`、`SUPPQUAL`、`POOLDEF`、`RELSUB`、`RELSPEC`。

> [!tip] 为什么要同时查 Model 和 IG？
> IG 规范表不会列出某个通用观察类的全部 Permissible 变量。如果某项信息在 IG 单域表里找不到变量，**先回 SDTM Model 同观察类找标准变量**，实在没有再考虑放 `SUPP--`（Section 2.5）。

---

## 3. SDTMIG 域规范表逐列读法（Section 1.4.1 & 3.1，PDF p.9–10, 17）

打开 IG 里任何一个域的 `Specification` 表，固定有 **7 列**。写 Spec 时要明确每一列的去向：

| IG 规范表列名 | 含义与写 Spec 要点 | 是否直接放进 Define-XML？ |
|---|---|---|
| `Variable Name` | 精确变量名；含 `--` 占位符时替换为 2 字符 `DOMAIN`（如 `--TESTCD`→`LBTESTCD`），无 `--` 的照抄（如 `STUDYID`、`VISITNUM`） | ✅ 是（`ItemDef/@Name`） |
| `Variable Label` | 官方英文标签（**≤40 字符**）；域内可能已按上下文定制；若借用规范表外允许变量，申办方须按 **Title Case** 自拟合适 Label | ✅ 是（`ItemDef/Description`） |
| `Type` | 只有 **`Char`** 或 **`Num`** 两种（直接取自 SDTM Model） | ✅ 是（`ItemDef/@DataType`） |
| `Controlled Terms, Codelist or Format` | 受控术语、外部词典或 ISO 8601 格式（**七种教学情形见下节 3.1**） | ✅ 是（`CodeListRef` / 格式说明） |
| `Role` | 标准域内已在 IG 定义的变量采用该域的角色，并核对官方勘误。IG 未列的标准变量查 SDTM 模型。见 [Define 2.1 第 73 页](../../SDTMIG_v3.4_来源文件/CDISC_登录下载/Define-XML_v2.1.pdf#page=73)。*注：若某变量是 Variable Qualifier 或 Synonym Qualifier，SDTM Model 会列出它所修饰的变量，但 SDTMIG 域规范表不会单列* | 如需记录，使用 `ItemRef/@Role`（ODM 原生可选属性，不加 `def:` 前缀）。见 [ODM 架构第 531 行](../../SDTMIG_v3.4_来源文件/CDISC_登录下载/schema/cdisc-odm-1.3.2/ODM1-3-2-foundation.xsd) |
| **`CDISC Notes`** *(灰底列)* | 解释变量含义、跨变量关系、何时/如何赋值及示例（**示例不代表正式 CT**） | ⚠️ **不原样提交给 FDA**（Section 3.1），但它是写 Spec `Methods`/`Comments` 与业务校验的根本依据 |
| **`Core`** *(灰底列)* | `Req` / `Exp` / `Perm`（详见 [[04_变量角色与Core属性]]） | ⚠️ **不原样提交**，但决定 `Mandatory="Yes/No"` 及缺列/全空注释 |

> [!note] 规范表只列出“最可能用到”的 Perm 变量
> IG Section 1.4.1 明确提醒：规范表包含全部 `Req` 和 `Exp` 变量，但只列出一部分常用 `Perm` 变量。**未列在表里但属于同一通用观察类（且未被 Section 2.7 或域假设禁止）的变量，依然允许按 `Perm` 加入**。

### 3.1 核心精解：`Controlled Terms, Codelist or Format` 列七种教学情形（Section 1.4.1 & 4.3.1）

写 Spec `CodeLists` 表时，**必须精确看懂这一列的七种教学情形**：

| # | IG 表里的写法示例 | 真实含义 | 写 Spec / Define-XML 怎么做 |
|---:|---|---|---|
| 1 | 单独一个星号 **`*`** | 可能受控术语约束（申办方自定义、暂无 CDISC 官方代码表、或需靠 VLM 指定） | 评估是否建立申办方自定义 Codelist 并在 Define 声明（如 `ARMCD` 源自 `TA`、`--CAT` 由申办方定） |
| 2 | 域代码字面量（如 **`DM`**、**`PR`**） | 仅限于 `DOMAIN` 变量，固定取该 2 字符值 | 绑定 `C66734` 或声明单值常量 `Origin=Assigned` |
| 3 | **圆括号单名**：如 **`(NY)`**、**`(SEX)`** | 绑定 CDISC/NCI 官方发布的同名 Codelist | 直接查 NCI EVS 对应 C-Code，**区分 `Extensible = Yes/No`**，数据集存 `Submission Value` |
| 4 | **多个圆括号名**：如 **`(LBTESTCD)`**、**`(UNIT)`** 等多表并列 | 该变量受 1 个或多个 CDISC Codelist 约束（不同记录用不同表） | **必须建立 Value-Level Metadata (VLM)** 指明哪类记录挂哪张代码表 |
| 5 | **结合 Notes 阅读单一表名**（如 `PRDECOD` 的 `(PROCEDUR)`） | p.125 的词典选项见 CDISC Notes，表名后没有星号 | 在 Define-XML 中记录实际使用的 CT 或外部词典及版本。 |
| 6 | **外部词典纯文本**：如 **`MedDRA`**、**`ISO 3166-1 alpha-3`** | 绑定 CDISC 之外的权威外部标准/词典 | Define-XML 声明 `ExternalCodeList` 名称与**具体版本号**（如 `MedDRA 26.0`），cSDRG 同步登记 |
| 7 | **格式纯文本**：如 **`ISO 8601 datetime or interval`** 或 **`ISO 8601 duration`** | 日期时间/区间或持续时间格式标准（v3.4 较 v3.3 细化了粒度） | 类型设为 `Char`（`partialDate`/`datetime`/`duration`），严禁存 SAS 数值日期 |

> [!warning] `CDISC Notes` 里的例子 ≠ 受控术语！
> IG Section 4.3 明确声明：*“Examples provided in the CDISC Notes column and domain examples are only examples and not intended to imply controlled terminology.”* 查正式允许值**必须查项目锁定的 NCI EVS CDISC CT**（`https://www.cdisc.org/standards/terminology/controlled-terminology`）。

---

## 4. CT：受控术语是“硬约束允许值清单”

每个 CDISC Codelist 有唯一 NCI Concept Code（例如 `SEX` = `C66731`）：

| Submission Value（**存数据集**） | Decode（**Define 展示**） | 中文含义 |
|---|---|---|
| `M` | `Male` | 男性 |
| `F` | `Female` | 女性 |
| `U` | `Unknown` | 未知 |
| `UNDIFFERENTIATED` | `Undifferentiated` | 未分化 |

四条铁律：
1. 数据集**永远存 `Submission Value`**（通常全大写、无首尾空格），不能存 Decode 或中文。
2. **`Extensible = No`**：封闭清单，**一个自造值都不能加**。
3. **`Extensible = Yes`**：允许申办方按规范扩充，但新增值**必须在 Define-XML 的 Codelist 中列出**。
4. **注意变量级子集限制**：例如 `DM.DTHFL` 绑定 `(NY)`（含 `Y`/`N`/`U`/`NA`），但 CDISC Notes 进一步限定 **`DTHFL` 只能填 `Y` 或空**。详见 [[07_受控术语与编码]]。

---

## 5. Define-XML 与 Value-Level Metadata (VLM)（Section 3.2.1.2，PDF p.20–21）

### 5.1 Define-XML 承载的核心元数据

| Define-XML 节点概念 | 对应 Spec 工作表 | 关键内容 |
|---|---|---|
| `ItemGroupDef` | `Datasets` | 数据集名、文件名、Label、Class、Structure、Keys、Repeating、IsReferenceData |
| `ItemDef` | `Variables` | 变量名、顺序、Type、Length、Label、Mandatory、Origin、`CodeListRef` |
| `ValueListDef` | **`ValueLevel`** | **按取值细分的变量元数据（VLM，见下节）** |
| `CodeList` / `ExternalCodeList` | `CodeLists` | CDISC Codelist / 外部词典 / 申办方自定义码表与 `Extensible` 标志 |
| `MethodDef` | `Methods` | 派生变量的精确算法说明（如 `--DY`、`AGE`、`RFXENDTC`） |
| `CommentDef` | `Comments` | 解释空列原因（`Exp` 未收集）、已知 CT 冲突或特殊处理 |

### 5.2 什么是 Value-Level Metadata (VLM)？为什么写 Findings / SUPP 离不开它？

**痛点**：`VS`、`LB`、`EG` 等 Findings 域是**“竖表（Normalized Vertical Structure）”**——收缩压、身高、体重、血型、尿蛋白定性全挤在同一列 `--ORRES` / `--STRESC` 里。它们的**数据类型、标准单位、允许码表、小数位、Origin 都不相同**，只写一条数据集级 `ItemDef` 无法准确描述！

**解法（VLM）**：在 `ValueLevel` 表中通过 **`WhereClause`**（如 `WHERE LBTESTCD = 'HGB'` 或 `WHERE QNAM = 'RACE1'`），为不同行子集分别定义元数据：

| 常见必须写 VLM 的 4 类场景 | 细分条件（WhereClause） | 细分属性示例 |
|---|---|---|
| Findings 域结果列（`--ORRES`/`--STRESC`/`--STRESN`/`--STRESU`） | 按 `--TESTCD`（及必要时 `--SPEC`/`--CAT`） | `HGB`：数值、单位 `g/L`、`Length=10`；`HIV`：字符、绑定定性结果 Codelist |
| **`SUPP--` 补充限定域的 `QVAL`** | 按 `QNAM` | `RACE1` 挂 `(RACE)`；`CRACE1` 挂 `(RACEC)`；`ETHNIC1` 挂外部民族表；`RACEOTH` 自由文本 |
| **混合 Origin 的变量**（Section 4.1.8.2） | 按 `--TESTCD` / 记录类别 | 例如 `QS` 中单题 `QSSTRESN` 为 `Collected`，总分 `QSSTRESN` 为 `Derived` |
| **多 Codelist 绑定变量** | 按类别/参数 | 例如 `TS.TSVAL` 根据 `TSPARMCD` 绑定不同 Codelist 或自由文本 |

---

## 6. 四者协作端到端示例

CRF 问“不良事件严重程度”，选项：`轻 / 中 / 重`。

| 环节 | 发生什么 |
|---|---|
| CRF 原始值 | 存储中文 `"轻"` |
| SDTMIG v3.4 | 规定 `AE` 域包含 `AESEV`（Label=`Severity/Intensity`，Type=`Char`，Core=`Perm`，Role=`Record Qualifier`，CT=`(AESEV)`） |
| CDISC CT | 规定 `(AESEV)` `C66769` 允许值：`MILD` / `MODERATE` / `SEVERE` |
| 数据集 `ae.xpt` | `AE.AESEV = "MILD"` |
| `define.xml` | 声明 `IT.AE.AESEV` 挂 `CodeListRef="CL.AESEV"`，`Origin=Collected` |
| Pinnacle 21 | 核验值是否在 `AESEV` 内、长度/Label/顺序/Origin 是否与 IG 及 Define 一致 |

---

## 7. 标准版本组合速查

| 适用项目 | SDTM Model | SDTMIG | Define-XML | 备注 |
|---|---|---|---|---|
| **新项目（本教程基准）** | **v2.0** | **v3.4** | **2.1** | 含 `BE`/`BS`/`CP`/`GF`/`RELSPEC`，无 `MO` |
| 历史存量项目 | v1.7 | v3.3 | 2.0 / 2.1 | 仅作对照，详见 [[10_版本差异_v3.3与v3.4]] |
| 更早项目 | v1.4 | v3.2 | 2.0 | 不建议新项目使用 |

> **全项目必须统一**：在 `ts.xpt` 中通过 `TSPARMCD="SDTIGVER"`（`TSVAL="3.4"`）、`TSPARMCD="SDTMVER"`（`TSVAL="2.0"`）声明，并与 `define.xml` 的 `def:Standard` 完全一致。

---

## 8. 自测题（点击展开答案）

> [!question]- 题 1：SDTM Model、SDTMIG、CDISC CT、Define-XML 四者各自回答什么问题？
> **Model** 定概念（观测类/角色/通用变量池）；**IG** 定域级落地（变量表/Core/Assumptions/Examples）；**CT** 定允许取值（Submission Value & Extensible）；**Define-XML** 定本次提交的机器可读元数据。

> [!question]- 题 2：`PRDECOD` 的 `(PROCEDUR)` 是否表示只能用该表？
> 还需阅读 p.125 的 CDISC Notes。使用外部词典时，记录名称和版本。不能在表名后自行加星号来表示这种选择。

> [!question]- 题 3：IG 规范表里最后两列（`CDISC Notes` 和 `Core`）会不会原样提交给监管机构？
> **不会**（Section 3.1 明确标为灰底辅助列）。但 `Core` 决定是否建列及 `Mandatory`，`CDISC Notes` 决定业务规则和 `Methods`/`Comments` 写法，P21 会间接核验。

> [!question]- 题 4：什么情况**必须**编写 Value-Level Metadata (VLM)？举 3 个例子。
> ① **Findings 域的结果变量**（按 `--TESTCD` 区分单位/类型/码表）；② **`SUPP--` 的 `QVAL`**（按 `QNAM` 区分含义与码表）；③ **同一变量混合了收集值与派生值**（如 `QS` 单题是 Collected、总分是 Derived，Section 4.1.8.2）。

> [!question]- 题 5：IG 规范表的 `CDISC Notes` 中举例 `MILD`，能否仅凭这个例子就认定它一定是正式 CT 值？
> **不能**（Section 4.3）。例子仅作说明用途，正式允许值与可扩展性必须核对项目锁定的 **NCI EVS CDISC CT** 发布版。

> [!question]- 题 6：为什么同一研究里不能 `DM` 用 IG 3.4、`AE` 用 IG 3.3？
> 因为 `ts.xpt` 与 `define.xml` 声明的是**研究级统一标准版本**，P21 校验规则集也按整套版本运行；混用会导致变量 Core、Role、新增变量与退役域判定全面冲突。

---

## 相关笔记

- [[00_SDTM教程总索引]]
- [[01_SDTM是什么]]
- [[03_域的分类与数据集结构]]
- [[04_变量角色与Core属性]]
- [[07_受控术语与编码]]
- [[09_DefineXML与Pinnacle21]]
- [[10_版本差异_v3.3与v3.4]]
