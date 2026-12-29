---
title: 01 SDTM 是什么：它解决什么问题
tags:
  - SDTM
  - SDTMIG34
  - 基础
  - 零基础
  - 合规
category: 基础
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
related:
  - "[[00_SDTM教程总索引]]"
  - "[[02_IG_Model_CT_DefineXML的关系]]"
  - "[[03_域的分类与数据集结构]]"
  - "[[04_变量角色与Core属性]]"
  - "[[09_DefineXML与Pinnacle21]]"
  - "[[10_版本差异_v3.3与v3.4]]"
created: 2026-12-06
updated: 2026-12-20
---

# 01 SDTM 是什么：它解决什么问题

> IG 对照　[IG 第 7 页](../../SDTMIG_v3.4.pdf#page=7)、[IG 第 17 页](../../SDTMIG_v3.4.pdf#page=17)、[IG 第 28 页](../../SDTMIG_v3.4.pdf#page=28) · [来源索引](../../SDTMIG_v3.4_来源索引.md)

> [!summary] 30 秒看懂本篇（对标 SDTMIG v3.4 Section 1, 2.1–2.2, 3.2.2）
> - SDTM 是临床研究数据交给监管机构时用的**“统一表格语言”**：不负责采集，不负责统计分析，只负责把来源各异的数据整理成**结构、变量名、取值范围都可预测**的扁平提交数据集。
> - 本篇补齐了写 Spec 必背的 **SDTMIG v3.4 核心变更速览（Section 1.3）**、**配套标准家族（Section 1.4）**、**官方 10 条最低合规硬核清单（Section 3.2.2）** 与 **SAS V5 XPT 传输技术限制**。
> - 基准版本：**SDTMIG v3.4（2021-11-29 Final）↔ SDTM v2.0 ↔ Define-XML 2.1**；v3.3（对应 SDTM v1.7）仅作历史对照。

分类：基础 ｜ 总索引：[[00_SDTM教程总索引]] ｜ 下一篇：[[02_IG_Model_CT_DefineXML的关系]]

---

## 1. 先看一个真实痛点

同一个“不良事件”，三家医院/EDC 的原始导出可能完全不同：

| 来源 | 列名 | 严重程度 | 开始日期 |
|---|---|---|---|
| 中心 A | `AE_TERM` | `1` | `2026/3/5` |
| 中心 B | `不良事件名称` | `轻` | `05-MAR-2026` |
| 中心 C | `adverse_event` | `MILD` | `2026-03-05 00:00:00` |

监管审阅者拿到三张表，无法直接合并、无法自动跑核查程序、也无法跨研究做安全性汇总。

SDTM 做的事，就是把它们变成**结构完全一致**的标准表：

| STUDYID | DOMAIN | USUBJID | AESEQ | AETERM | AESEV | AESTDTC |
|---|---|---|---|---|---|---|
| ABC-001 | AE | ABC-001-001 | 1 | HEADACHE | MILD | 2026-03-05 |

列名固定、含义固定、类型固定、`AESEV` 只能取 CDISC 受控术语（CT）允许值、日期只能是 ISO 8601。**审阅者不需要再反复发问“这一列到底是什么”。**

---

## 2. SDTM 的正式定义与版本历史

SDTM（Study Data Tabulation Model，研究数据列表模型）由 **CDISC**（Clinical Data Interchange Standards Consortium，临床数据交换标准协会）制定，规定向监管机构提交的**人类临床试验列表数据**的标准组织、结构与格式。

关键词拆解：

- **Tabulation（列表）**：一行一条观测（observation），纯扁平表；不是分析数据集（ADaM），也不是关系型 EDC 数据库。
- **Model（模型）**：先由 SDTM 定义通用概念（观测类、变量角色、通用变量），再由实施指南（SDTMIG）落地到具体域。
- **Submission（提交）**：面向 US FDA、日本 PMDA、中国 NMPA、EMA 等监管审阅；所有收集了且会进入 ADaM 分析的数据，**必须能追溯到 SDTM 源头**（Section 2.5）。

> [!tip] 零基础比喻
> 把 SDTM 想成**临床试验数据的“普通话”**：各中心、各供应商的原始数据可以讲“方言”，但向监管交作业时必须统一讲“普通话”（SDTM）。

### 2.1 SDTMIG 历次正式发布时间线（PDF 第 1 页）

| 版本 | 发布日期 | 对应 SDTM 模型 | 说明 |
|---|---|---|---|
| **3.4 Final** | **2021-11-29** | **SDTM v2.0** | **本教程基准**；取代此前所有版本 |
| 3.3 Final | 2018-11-20 *(IG 3.4 PDF 封面误印为 2018-02-20)* | SDTM v1.7 | 存量项目常见对照版本 |
| 3.2 Final | 2013-11-26 | SDTM v1.4 | 较老存量项目 |
| 3.1.3 Final | 2012-07-16 | SDTM v1.3 | 历史版本 |
| 3.1.2 / 3.1.1 / 3.1 | 2004–2008 | SDTM v1.1–v1.2 | FDA 首次正式引用 3.1 |

---

## 3. SDTM 在数据流中的位置

```mermaid
flowchart LR
    A[CRF / EDC / 中心实验室<br/>ECG / ePRO / IWRS] --> B[原始数据 Raw]
    B --> C[CDASH 采集标准<br/>（采集层）]
    B --> D[SDTM 列表数据<br/>Tabulation]
    D --> E[ADaM 分析数据<br/>Analysis]
    D --> F[Define-XML 元数据]
    E --> F
    D --> G[监管提交包]
    E --> G
    F --> G
```

三层分工绝不能混淆：

| 层级 | 标准 | 回答的问题 | 典型数据集 | 数据加工边界 |
|---|---|---|---|---|
| 采集层 | CDASH | CRF 上该收什么、怎么命名 | 原始 eCRF 数据集 | 面向录入便利与核查 |
| **列表层** | **SDTM** | 交给监管的“事实表”长什么样 | `DM`、`AE`、`LB`、`EX` | 忠实保留事实；可做标准化单位转换、词典编码、ISO 日期转换与基础研究日派生 |
| 分析层 | ADaM | 统计分析、图表（TLFs）怎么做 | `ADSL`、`ADAE`、`ADLB` | 分析人群标志、缺失值填补、相对基线变化 `CHG`、派生终点、分析窗 |

---

## 4. 一套 SDTM 提交包里有什么 & SAS V5 XPT 硬限制

### 4.1 监管提交包核心组成

| 组成 | 文件名示例 | 作用 |
|---|---|---|
| SDTM 数据集 | `dm.xpt`、`ae.xpt`、`lb.xpt`… | 每个域（或拆分数据集）一个传输文件，小写命名 |
| `define.xml` | `define.xml`（配 `define2-1.xsl` 样式表） | **机器可读**元数据：声明数据集、变量、长度、Label、Origin、Codelist、VLM 与派生方法 |
| 注释 CRF（aCRF） | `acrf.pdf` | 标明每个 CRF 字段流向哪个 SDTM 变量/SUPP `QNAM` |
| 审阅者指南（cSDRG） | `csdrg.pdf` | 临床研究数据审阅者指南：解释数据来源、特殊约定、P21 未修复问题与原因 |
| TS 数据集 | `ts.xpt` | 试验设计摘要（必含标准版本、CT 版本、适应症、终点等） |
| P21 校验报告 | Validation Report | 提交前自查数据集 + Define-XML + 标准规则一致性 |

> [!warning] `define.xml` 不是普通 Word 说明书
> Pinnacle 21（P21）和监管审阅软件会**逐项比对 `define.xml` 与 `.xpt` 数据集**。数据集改了列、改了长度或改了码表而 `define.xml` 没同步更新，属于最常见提交缺陷。

### 4.2 SAS V5 Transport（`.xpt`）物理技术限制（全库通用硬约束）

因为监管现行仍以 SAS V5 XPT 为主流传输格式，写 Spec 时必须时刻遵守以下红线（详见 IG Section 4.2.1 / 4.2.9 / 4.5.3）：

| 技术指标 | 硬上限 | 常见违例与后果 |
|---|---|---|
| 数据集名（文件名） | **≤ 8 字符**（不含 `.xpt`），仅大写字母/数字（建议小写文件名） | `SUPPQUAL` 拆分名超 8 字符（如 `SUPPFACM` 正好 8 字符，`SUPPXXYYZ` 违规） |
| 变量名（列名） | **≤ 8 字符**，首字符字母，其余字母/数字/下划线 | 自造超长列名直接被 SAS 截断或报错 |
| 变量和数据集标签 | XPT V5 标签字段 40 字节 | IG 第 28 页对变量标签另规定最多 40 个字符，实交需同时检查编码后字节数。 |
| 单个字符变量 | XPT V5 最多 200 字节 | 按 §4.5.3.2 选择续段位置，CO、TS 分别使用 COVALn、TSVALn。 |
| 字符编码 | 依接收方要求与传输环境确定 | FDA TCG 讨论 ASCII 与 UTF-8 的兼容性风险，中文项目应按适用要求核对并实测读回。 |
| 变量数据类型 | 只有 **`Char`** 与 **`Num`** 两种 | 不允许日期数值格式直接充当 `--DTC`（`--DTC` 必须为 ISO 8601 `Char`） |

> **中文与传输容量**　[IG 第 28 页](../../SDTMIG_v3.4.pdf#page=28)、[IG 第 55 页](../../SDTMIG_v3.4.pdf#page=55)–56 用字符数描述标签和文本。输出 XPT V5 时另按交付编码校验字节容量。标签字段 40 字节，字符值每列至多 [200 字节](../../SDTMIG_v3.4_来源文件/SAS_KB0041592.html)。UTF-8 中常用汉字通常占 3 字节，部分字符占 4 字节。按完整字符和语义边界拆分，核对每段字节数和回拼结果。见 [SAS XPT 布局 第 5 页](../../SDTMIG_v3.4_来源文件/SAS_XPT.pdf#page=5)–6、[FDA TCG 第 21 页](../../SDTMIG_v3.4_来源文件/FDA_TCG.pdf#page=21)。

> **FDA 适用范围**　CDER、CBER 的临床研究应按研究启动日、申请类型及目录脚注判断适用版本。[FDA 目录 v11.1](../../SDTMIG_v3.4_来源文件/FDA_Catalog.xlsx) 的 Submission Data Standards 第 29、34 行列出 3.3 和 3.4。3.4 开始支持日为 2023-12-13，适用的要求起始日为 2025-03-15，不据此断定所有研究只能用 3.4。见 [联邦公报 第 1 页](../../SDTMIG_v3.4_来源文件/FDA_FR.pdf#page=1)–2。适用模块中，1734 核查 TS 及研究开始日期，1736 核查所需数据集和 Define。见 [FDA TRC 第 10 页](../../SDTMIG_v3.4_来源文件/FDA_TRCA.pdf#page=10)。

> **交换格式**　[CDISC Dataset-JSON v1.1 发布说明](../../SDTMIG_v3.4_来源文件/DatasetJSON.html)介绍了另一种数据交换格式。交付格式、字符编码和中文要求按接收方当前适用文件确认，不能由 IG 版本推定。

---

## 5. SDTMIG v3.4 核心变动速览（Section 1.3，PDF p.7–8）

v3.4 旨在与此前版本**向后兼容**，相对 v3.3 最重要的 13 项变动如下（全库明细见 [[10_版本差异_v3.3与v3.4]]）：

| # | 变动模块 | 核心变化摘要 |
|---:|---|---|
| 1 | `DA` 范围扩展 | 从“药物计数（Drug Accountability）”扩展为“**产品计数（Product Accountability）**”，覆盖药物、营养品等（不含器械） |
| 2 | 样本类发现域重组 | 新增 Section 6.3.5 统一归拢基于样本的实验室域（`BS`/`CP`/`GF`/`IS`/`LB`/`MB`/`MS`/`MI`/`PC`/`PP`）及通用规范表 |
| 3 | `IS` 域大幅扩展 | 扩展免疫原性范围，新增 6 个变量（Section 1.3 点名 3 个概念，Appendix E 明列 `ISBDAGNT`、`ISMSCBCE`、`ISTSTOPO`、`ISTSTCND`、`ISCNDAGT`、`NHOID`） |
| 4 | `LB` 域新增 10 变量 | `LBTSTCND`、`LBBDAGNT`、`LBTSTOPO`、`LBRESSCL`（Result Scale）等 10 个新变量（另含通用晋升变量 `LBCLSIG`，Appendix E 共列 11 个；详见 [[LB_实验室检查]]） |
| 5 | `MO` 域正式退役 | **Decommissioned**，v3.4 不得提交；形态学发现合并入身体系统发现域（`CV`/`MK`/`NV`/`OE`/`RE`/`UR`/`RP`） |
| 6 | 新增 `CP` 与 `GF` | `CP`（细胞表型发现）与 `GF`（基因组学发现，替代原 PGx 临时 `PF` 域） |
| 7 | 并入 `BE`、`BS`、`RELSPEC` | 从临时标准 `SDTMIG-PGx v1.0` 并入主 IG，准备最终废弃 `SDTMIG-PGx` |
| 8 | `QRS`（`FT`/`QS`/`RS`）更新 | 更新规范与假设；`RS` 拆分子章节分别讲“疾病反应”与“临床分类” |
| 9 | `TU` / `TR` 假设更新 | 补充指示题（indicator questions）、疾病复发约定与感兴趣部位建模 |
| 10 | `SC` 范围扩展 | 支持受试者特征**随时间多次收集**（不再仅限静态基线） |
| 11 | `FA` 指南与示例更新 | 强化“何时用 FA”与 `--OBJ` 决策树 |
| 12 | 5 个变量 Core 修正 | **`DSDY`、`DSSTDY`、`LBSTREFC`、`MILOBXFL`、`MIBLFL`** 见 Appendix E 的修订记录。其中 `LBSTREFC` 最终未列入 LB 规范表（p.457） |
| 13 | CT 更新 & 删 Appendix C1 | 全面更新 CT 引用；**移除旧 Appendix C1（Trial Summary Codes）**，改为统一查外部 NCI EVS CT |

*(另：DM 新增 `RFCSTDTC`/`RFCENDTC`；SV 新增 `SVPRESP`/`SVOCCUR`/`SVREASOC`/`SVCNTMOD`/`SVEPCHGI`；SE 新增 `SESTDY`/`SEENDY`；AE 新增 7 个器械相关变量。)*

---

## 6. SDTMIG 配套标准家族（Section 1.4，PDF p.9）

主 `SDTMIG v3.4` 覆盖绝大多数人类临床试验数据，但遇到特定对象时需联动以下独立指南：

| 实施指南 | 覆盖范围 | 典型结构 / 域 | 与 v3.4 主 IG 的关系 |
|---|---|---|---|
| **SDTMIG v3.4** | 人类临床试验受试者数据 | 63 个标准域 | 主指南（本教程基准） |
| **SDTMIG-AP** | **非受试者相关人员**（Associated Persons，如配偶、母亲、捐献者） | `APDM`、`APAE` 等 | 独立指南，按需配合 |
| **SDTMIG-MD** | **医疗器械**（Medical Devices） | `DI`、`DU`、`DO`、`DR`、`DX` 等 | 独立指南；v3.4 主 IG `AE` 已加入部分器械变量 |
| **SDTMIG-PGx v1.0** | 历史上的药物基因组/遗传学与生物样本 | 原 `PF`、`BE`、`BS`、`RELSPEC`、`PB` | **逐步退役**：主体已并入 v3.4（`PF`→`GF`，并入 `BE`/`BS`/`RELSPEC`） |

---

## 7. SDTM 三条底层规则与 SDTM 不做什么

### 7.1 三条底层规则

1. **一个数据集 = 一张扁平表**：一行一条观测，一列一个变量，不允许嵌套、合并单元格或多行表头。
2. **变量名与含义由标准锁定**：不得改名、不得挪作他用、不得修改官方类型/Role/Core；标准变量放不下的非标准属性放 `SUPP--`（Section 2.5）。
3. **不丢数据**：所有收集到的 CRF / 供应商原始字段，以及所有进入 ADaM 的源数据，在 SDTM 体系中（主域 + `SUPP--`）均须可追溯。

### 7.2 SDTM 明确不做什么

| ❌ 不是 SDTM 的职责 | ✅ 正确归属 |
|---|---|
| 缺失值填补（LOCF、均值填补、BLQ 填 1/2 LLOQ） | ADaM（并配填补标志） |
| 统计分析与检验（p 值、置信区间、生存分析） | ADaM / TLFs |
| 存放分析人群标志（`ITTFL`、`SAFFL`、`PPSFL`） | ADaM `ADSL`（IG DM Assumption 5 明令禁止放 SDTM） |
| 负责 CRF 采集界面设计 | CDASH 或申办方采集标准 |
| 把超 200 字节长文本硬塞或静默截断 | `SUPP--` / `COVALn` / `TSVALn` 拆分（Section 4.5.3.2） |

---

## 8. 官方最低合规清单（Section 3.2.2 Conformance，PDF p.21）

提交 SDTM 数据集时，**至少须同时满足以下 10 条合规底线**（写完 Spec 可逐条打勾）：

1. 遵循数据域的完整元数据架构（Datasets / Variables / ValueLevel / CodeLists / Methods）；
2. 在适用场景下优先使用标准 SDTMIG 域模型（不得随意另造自定义域）；
3. 使用标准的 2 字符域名与变量前缀（`--` 替换为实际 `DOMAIN`）；
4. 使用标准的 SDTM 变量名（不得擅自改拼写或挪用）；
5. 严格遵守每个变量的官方数据类型（`Char` / `Num`）；
6. 遵循标准规定的受控术语（CT）、外部词典与 ISO 8601 格式规范；
7. 将所有收集到的及相关的派生数据放入标准域、特殊用途域或通用观察类结构中（无遗漏）；
8. **包含所有 `Req` 与 `Exp` 变量列**，且确保所有 **`Req` 变量在每一行均非空**；
9. 确保每一条观测记录都包含恰当的 **Identifier**、**Timing** 与 **Topic** 变量；
10. 符合 `CDISC Notes` 列、通用 Assumptions（Section 4）以及各域专属 Assumptions 中的全部业务规则。

---

## 9. 监管提交与版本统一要求

- **US FDA**：要求电子申报符合最新 Study Data Technical Conformance Guide (TCG) 与 Data Standards Catalog；新研究普遍采用 **SDTMIG v3.4 + Define-XML 2.1**（存量旧研究保留 v3.3）。
- **中国 NMPA / 日本 PMDA / EMA**：均接受或要求 CDISC 标准；提交前须核对目标监管机构当期技术指导原则（尤其是 `COUNTRY` 码表、非 ASCII 中文字符处理及 CT 版本要求）。
- **全项目版本唯一性**：严禁“DM 用 v3.4、AE 用 v3.3”或“数据集按 v3.4 建、`ts.xpt` 里却写 `SDTIGVER=3.3`”。

---

## 10. 自测题（点击展开答案）

> [!question]- 题 1：SDTM 与 ADaM 的核心分工是什么？缺失值填补和分析人群标志应放哪里？
> SDTM 负责忠实提交“观测事实表”（List/Tabulation），ADaM 负责“分析就绪表”（Analysis）。缺失值填补（如 `<1` 填 `0.5`）与分析人群标志（`ITTFL`/`SAFFL`）**严禁放入 SDTM**，必须放在 **ADaM**（人群标志放 `ADSL`）。

> [!question]- 题 2：SAS V5 XPT 对数据集名、变量名、Label、单格字符长度的硬上限分别是多少？
> 数据集名和变量名不超过 8 个字符。XPT V5 标签字段 40 字节，单个字符值最多 200 字节。多字节编码另做读回核对。

> [!question]- 题 3：SDTMIG v3.4 中，哪一个经典域被正式退役（Decommissioned）？数据改放哪里？
> **`MO`（Morphology，形态学）** 被正式退役，不得提交 `mo.xpt`。形态学发现改放入对应的**身体系统 Findings 域**（`CV`、`MK`、`NV`、`OE`、`RE`、`UR`、`RP`）。

> [!question]- 题 4：`SDTMIG-PGx v1.0` 中的哪些核心内容已被并入 `SDTMIG v3.4`？
> `BE`（生物样本事件）、`BS`（生物样本发现）、`RELSPEC`（相关样本）直接并入 v3.4，原 `PF` 域被新域 **`GF`（基因组学发现）** 替代。

> [!question]- 题 5：某变量为 `Exp` 且本项目 CRF 未收集该数据项，按 Section 3.2.2 合规要求应该怎么处理？
> **必须保留该空列**在 `.xpt` 数据集中，并在 `define.xml`（及 Spec）中注释说明“研究未收集该数据项”。

> [!question]- 题 6：为什么说 `define.xml` 不是普通说明文档？
> 因为它是**机器可读的结构化元数据**，P21 和监管审阅系统会将其与 `.xpt` 数据集的列名、顺序、类型、长度、Label、CT 逐项自动比对，任何不一致都会触发 Error/Warning。

---

## 相关笔记

- [[00_SDTM教程总索引]]
- [[02_IG_Model_CT_DefineXML的关系]]
- [[03_域的分类与数据集结构]]
- [[04_变量角色与Core属性]]
- [[05_变量命名与派生规则]]
- [[09_DefineXML与Pinnacle21]]
- [[10_版本差异_v3.3与v3.4]]
