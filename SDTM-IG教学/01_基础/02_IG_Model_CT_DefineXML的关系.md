---
title: 02 SDTMIG、SDTM Model、CT、Define-XML 的关系
tags:
  - SDTM
  - SDTMIG34
  - 基础
  - 元数据
  - CT
category: 基础
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
related:
  - "[[00_SDTM教程总索引]]"
  - "[[01_SDTM是什么]]"
  - "[[07_受控术语与编码]]"
  - "[[09_DefineXML与Pinnacle21]]"
created: 2026-12-06
---

# 02 SDTMIG、SDTM Model、CT、Define-XML 的关系

> 一句话：**SDTM Model 定概念，SDTMIG 定落地，CT 定取值，Define-XML 定机器可读的元数据。**
> 四者缺一不可，但层次完全不同，初学最容易把它们混成“一个东西”。

分类：基础 ｜ 总索引：[[00_SDTM教程总索引]] ｜ 上一篇：[[01_SDTM是什么]] ｜ 下一篇：[[03_域的分类与数据集结构]]

---

## 1. 一张图看清四层

```mermaid
flowchart TD
    A[SDTM Model<br/>概念模型：观测类、变量角色、命名规则] --> B[SDTMIG<br/>实施指南：每个域有哪些变量、Core、假设、例子]
    C[CDISC Controlled Terminology<br/>受控术语：每个变量允许取什么值] --> B
    B --> D[你的 SDTM 数据集<br/>dm.xpt / ae.xpt / lb.xpt ...]
    C --> D
    D --> E[Define-XML<br/>把数据集的结构、变量、codelist、方法写成机器可读元数据]
    E --> F[Pinnacle 21 等校验器<br/>数据集 vs 标准 vs define 三方比对]
```

| 层 | 文件/标准 | 回答的问题 | 谁维护 |
|---|---|---|---|
| 模型 | SDTM v2.0 / v1.7 | 什么叫观测类？变量分哪些角色？ | CDISC |
| 实施指南 | SDTMIG v3.4 / v3.3 | DM 域具体有哪些变量？哪些必选？ | CDISC |
| 受控术语 | CDISC CT（NCI EVS 发布） | `AESEV` 能填哪些值？ | CDISC CT 团队 |
| 元数据 | Define-XML 2.1 / 2.0 | 这次提交的每个数据集/变量到底是什么？ | 申办方生成 |

---

## 2. SDTM Model：只讲“概念”

SDTM Model（v3.4 对应 v2.0，旧版 v3.3 对应 v1.7）定义的是**通用概念**，不规定具体域的全部变量。

核心概念：

1. **观测（Observation）**：一次测量、一个事件、一次干预。
2. **观测类（General Observation Class）**：
   - Interventions（干预）
   - Events（事件）
   - Findings（发现）
3. **变量角色（Role）**：Identifier、Topic、Timing、Qualifier、Rule。
4. **变量命名片段**：`--TESTCD`、`--DTC`、`--SEQ` 等。
5. **关系结构**：RELREC、SUPPQUAL、POOLDEF、RELSUB、RELSPEC。

> 模型像“语法”，告诉你名词、动词、形容词怎么用；但它不告诉你“AE 域有哪些具体变量”。

---

## 3. SDTMIG：把模型落到每个域

SDTMIG（Study Data Tabulation Model Implementation Guide）是**实施指南**，本教程以 v3.4 为基准。

它给出：

- 每个域的**用途、结构、变量表**（变量名、Label、类型、Role、Core、CT、Note）。
- 每个域的 **Assumptions**（建记录规则、派生规则、边界）。
- 每个域的 **Examples**（可直接对照的示例数据）。
- 试验设计域、关系结构、研究参考域的专门章节。
- 变量命名、日期、CT、缺失值等**通用假设**。

### 3.1 SDTMIG v3.4 ↔ SDTM v2.0 ↔ Define-XML 2.1

| 层 | 版本 |
|---|---|
| SDTMIG | v3.4 |
| SDTM Model | v2.0 |
| Define-XML | 2.1 |

v3.4 新增 GF/CP/BE/BS/RELSPEC 等域与关系结构，MO 退役（仅作历史保留）。

> 对照：旧组合 SDTMIG v3.3 ↔ SDTM v1.7（Define-XML 2.0/2.1）仅用于阅读存量项目资料，不作为本教程基准。

**IG 不能脱离 Model 单独读**：IG 里没展开的角色定义、命名规则，要回到 SDTM Model。

### 3.2 IG 的“域规范表”怎么读

以 AE 为例，一张表七列：

| 列 | 含义 | 易错点 |
|---|---|---|
| Variable Name | 变量名 | 不能改拼写 |
| Variable Label | 变量标签 | 最长 40 字符，define 里要一致 |
| Type | Char / Num | 数值型变量不能存字符 |
| Controlled Terms / Codelist | 允许值或 codelist | 不是“建议值”，是硬约束 |
| Role | 变量角色 | P21 会与 Model 比对 |
| CDISC Notes | 官方说明 | 解释变量用途 |
| Core | Req / Exp / Perm | 决定“必须有没有列、能不能空” |

详见 [[04_变量角色与Core属性]]。

---

## 4. CT：受控术语不是“参考资料”

CT（Controlled Terminology）是**允许值清单**，每个 codelist 有编号（如 `C66731`）。

例如 `SEX` 的 codelist：

| Submission Value | Decode | 说明 |
|---|---|---|
| M | Male | 男性 |
| F | Female | 女性 |
| U | Unknown | 未知 |
| UNDIFFERENTIATED | Undifferentiated | 未分化 |

规则：

1. 数据集里存 **Submission Value**（通常大写），不是 Decode，更不是中文。
2. codelist 标 `Extensible = No` 时，一个自造值都不能加。
3. 标 `Extensible = Yes` 时，可以加申办方值，但要在 define 中声明。
4. 映射不到就留空，不要硬塞“看起来合理”的值。

CT 的完整用法见 [[07_受控术语与编码]]。

---

## 5. Define-XML：数据集的“说明书 + 身份证”

Define-XML 是提交包中的元数据文件，描述：

- 有哪些数据集（ItemGroupDef）。
- 每个数据集有哪些变量（ItemDef）、顺序、类型、长度、Label、Origin。
- 每个变量的 codelist、value list、派生方法（MethodDef）。
- 数据集的主键（`keySequence`）、结构（`Structure`）、Class。
- 注释（CommentDef）、来源（Origin）。

它和数据集的关系：

```
数据集 = 事实
define.xml = 对事实的结构化描述
P21 = 检查两者是否一致，且是否符合 IG/CT
```

常见坑：

- 数据集有 `AESEV`，define 没声明。
- define 声明了 `AESEV` 是 `(AESEV)` codelist，实际数据出现 `SEVERE `（带空格）。
- 变量长度 define 写 20，实际 XPT 是 200。
- 派生方法写了，但程序没按方法做。

详见 [[09_DefineXML与Pinnacle21]]。

---

## 6. 四者协作的一个例子

CRF 问“不良事件严重程度”，选项：轻 / 中 / 重。

| 环节 | 发生什么 |
|---|---|
| CRF | 存中文“轻” |
| SDTM 映射 | 映射为 CT Submission Value `MILD` |
| SDTMIG | 规定 AE 域必须有 `AESEV`，Core = Perm，codelist = `(AESEV)` |
| CT | 规定允许值 `MILD / MODERATE / SEVERE` |
| 数据集 | `AE.AESEV = "MILD"` |
| Define-XML | 声明 `AESEV` 使用 codelist `AESEV`，Origin = Collected |
| P21 | 检查值是否在 codelist、define 是否与数据集一致 |

任何一环断了，提交都会出问题：中文没映射 → CT 报错；IG 版本用错 → Core/Role 报错；define 没写 → 元数据不一致。

---

## 7. 版本组合速查

| 项目使用 | SDTM Model | SDTMIG | Define-XML | 备注 |
|---|---|---|---|---|
| 本教程基准（新项目） | v2.0 | v3.4 | 2.1 | 新增基因组/生物样本域 |
| 历史存量项目 | v1.7 | v3.3 | 2.0 或 2.1 | 仅作对照 |
| 更早项目 | v1.4 | v3.2 | 2.0 | 不建议新项目采用 |

> **全项目必须统一**：不能 DM 用 3.4、AE 用 3.3；也不能数据集用 3.4、TS 里写 3.3。版本声明写在 TS（`TSPARMCD = SDTMIGVER`）和 define 的 `MetaDataVersion` 中。

---

## 8. 自测

1. SDTM Model 和 SDTMIG 的分工，用一句话说清。
2. CT 的 Submission Value 和 Decode 有什么区别？数据集里存哪个？
3. Define-XML 是“给人看的说明”还是“给机器读的元数据”？为什么？
4. 如果 CT 里没有合适的值，能不能自己造一个？分几种情况？
5. 为什么 P21 能发现“define 与数据集不一致”？

---

## 相关笔记

- [[00_SDTM教程总索引]]
- [[01_SDTM是什么]]
- [[04_变量角色与Core属性]]
- [[07_受控术语与编码]]
- [[09_DefineXML与Pinnacle21]]
- [[10_版本差异_v3.3与v3.4]]
