---
title: 08 关系结构总览：SUPP、RELREC、POOLDEF、RELSPEC
tags:
  - SDTM
  - SDTMIG34
  - 基础
  - 关系
  - SUPP
  - RELREC
category: 基础
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
related:
  - "[[00_SDTM教程总索引]]"
  - "[[SUPP_补充限定]]"
  - "[[RELREC_记录关系]]"
  - "[[POOLDEF_池定义]]"
  - "[[RELSPEC_相关样本_v3.4]]"
  - "[[GF_基因组学发现]]"
  - "[[BS_生物样本发现]]"
  - "[[BE_生物样本事件]]"
created: 2026-12-06
---

# 08 关系结构总览：SUPP、RELREC、POOLDEF、RELSPEC

> 一句话：标准表放不下的信息、记录之间的关系、受试者池和样本谱系，分别由 **SUPPQUAL、RELREC、POOLDEF/RELSUB、RELSPEC** 承担。
> 先判断“是缺变量、缺关系，还是缺池/人”，再选结构。

分类：基础 ｜ 总索引：[[00_SDTM教程总索引]] ｜ 上一篇：[[07_受控术语与编码]] ｜ 下一篇：[[09_DefineXML与Pinnacle21]]

---

## 1. 六种结构的分工

| 结构 | 解决什么问题 | 粒度 | 典型场景 |
|---|---|---|---|
| `--GRPID` | 同一域内把多条记录分组 | 记录组 | 同一次采血的多个 LB 检项 |
| `SUPP--` | 标准变量放不下的**变量值** | 变量值 | “种族其他，请说明” |
| `RELREC` | 跨域/域内**记录之间的关系** | 记录对 | AE 与 CM 相关；LB 与 AE 相关 |
| `POOLDEF` | 一组受试者共享一条结果 | 受试者池 |  pooled 样本、群体检测 |
| `RELSUB` | 受试者之间的**亲属/母子关系** | 受试者对 | 母婴研究、遗传病家系 |
| `RELSPEC`（v3.4） | 样本之间的**衍生/混合关系** | 样本对 | 一个样本等分/混合成多个 |

> 记忆：**缺变量 → SUPP；缺关系 → RELREC；缺“谁属于谁” → POOLDEF/RELSUB。**

---

## 2. `--GRPID`：最轻量的组内关系

- 变量名：`--GRPID`（如 `LBGRPID`）。
- 同一受试者、同一域内，相同 `--GRPID` 的记录属于一组。
- 不跨域；跨域关系要用 RELREC。
- 常见用途：同一次访视/同一次采血的多个检项、同一组问卷条目。

```
LBGRPID = "V1-CHEM-01" 的记录：
  LBTESTCD = ALT
  LBTESTCD = AST
  LBTESTCD = ALP
```

---

## 3. SUPP--：补充限定

### 3.1 什么时候用

- 数据项**收集了**，但标准域没有对应变量。
- 有标准变量但硬塞会破坏语义（例如把“随机化日期”塞进 SUPPDM 是错的，应放 DM.RFSTDTC 或 DS）。
- 主要用于**非结果型**的补充属性；结果型数据优先考虑标准 Findings 变量。

### 3.2 固定结构

SUPP 的结构代码在 v3.4 是 **SUPPQUAL**。每个 `SUPP--` 数据集有 10 个变量：

| 变量 | 含义 |
|---|---|
| STUDYID | 研究标识 |
| RDOMAIN | 父域代码（如 DM、AE） |
| USUBJID | 受试者 ID |
| IDVAR | 父域中定位记录的变量名（如 AESEQ） |
| IDVARVAL | IDVAR 的值 |
| QNAM | 补充变量名（≤8 字符） |
| QLABEL | 补充变量 Label（≤40 字符） |
| QVAL | 值 |
| QORIG | 来源（CRF/Derived/Assigned 等） |
| QEVAL | 评价者（必要时） |

### 3.3 例子

DM 的“种族其他说明”：

| STUDYID | RDOMAIN | USUBJID | IDVAR | IDVARVAL | QNAM | QLABEL | QVAL | QORIG |
|---|---|---|---|---|---|---|---|---|
| ABC-001 | DM | ABC-001-001 | | | RACEOTH | Race Other Specify | 混血 | CRF |

AE 的“事件是否导致住院”若标准变量 `AESER` 不够细，可放 `SUPPAE`，`IDVAR = AESEQ`。

详见 [[SUPP_补充限定]]。

---

## 4. RELREC：记录之间的关系

### 4.1 什么时候用

- 两个域的记录之间存在**因果/关联/父子**关系。
- 同一域内两条记录需要显式配对。
- 例：
  - AE 由某个 CM 引起。
  - LB 异常对应某个 AE。
  - 同一事件在 AE 和 CE 中各有一条记录。
  - TU 的肿瘤与 TR 的结果对应。

### 4.2 结构

| 变量 | 含义 |
|---|---|
| STUDYID | 研究标识 |
| RDOMAIN | 本记录所属域 |
| USUBJID | 受试者 ID |
| IDVAR | 本域中定位记录的变量（如 AESEQ） |
| IDVARVAL | IDVAR 的值 |
| RELTYPE | 关系层级（ONE/MANY，数据集级关系时用） |
| RELID | 关系 ID，相同 RELID 的记录互相关联 |

### 4.3 例子

AE 1 与 CM 2 相关：

| STUDYID | RDOMAIN | USUBJID | IDVAR | IDVARVAL | RELTYPE | RELID |
|---|---|---|---|---|---|---|
| ABC-001 | AE | ABC-001-001 | AESEQ | 1 | | 1 |
| ABC-001 | CM | ABC-001-001 | CMSEQ | 2 | | 1 |

相同 `RELID = 1` 的两条记录建立关系。

### 4.4 注意

- `IDVAR` 必须是父域中能唯一定位记录的变量，通常是 `--SEQ`。
- `IDVARVAL` 是字符型，即使 `--SEQ` 是数值。
- 一对一、一对多、多对多都通过 `RELID` 表达。
- 关系是“声明”，不是“复制数据”；不要在 RELREC 里重复存临床内容。

详见 [[RELREC_记录关系]]。

---

## 5. POOLDEF：受试者池

### 5.1 什么时候用

- 一条结果无法归属到单个受试者，而是来自一组受试者（pool）。
- 例：多个受试者的样本混合检测、群体药代/环境样本。
- 使用 `POOLID` 的域，必须同时提交 `POOLDEF`。

### 5.2 结构（SDTM Model 关系结构，不在 IG 域章节）

> POOLDEF 仍是 SDTM 模型中的关系结构，不在 SDTMIG 的域章节里单独列出；随使用 `POOLID` 的域一起提交。

| 变量 | 含义 |
|---|---|
| STUDYID | 研究标识 |
| POOLID | 池 ID |
| USUBJID | 池内受试者 ID |
| APID | 关联人员 ID（如适用） |

一个 `POOLID` 对应多行，每行一个受试者。

### 5.3 使用规则

- 含 `POOLID` 的记录，`USUBJID` 必须为空；`POOLID` 与 `USUBJID` 二选一。
- `POOLDEF` 必须覆盖池内每个受试者。
- 常见于非临床研究，人用研究如确有必要也可用。

详见 [[POOLDEF_池定义]]。

---

## 6. RELSUB：受试者之间的关系

### 6.1 什么时候用

- 受试者之间存在亲属关系，且研究需要记录。
- 最常见：母婴研究（母亲与婴儿都是受试者）。
- 遗传病家系研究。

### 6.2 结构

| 变量 | 含义 |
|---|---|
| STUDYID | 研究标识 |
| USUBJID | 受试者 ID（或 POOLID） |
| POOLID | 池 ID（与 USUBJID 二选一） |
| RSUBJID | 相关受试者/池 ID |
| SREL | 关系（如 MOTHER、FATHER、TWIN） |

详见 [[RELSUB_受试者关系]]。

---

## 7. RELSPEC（v3.4）：样本之间的关系

v3.4 新增，用于描述样本的衍生、等分、混合关系（样本谱系）：

- 一个样本等分成多个 aliquots。
- 多个样本混合成一个 pool。
- 一个样本经过处理变成另一个样本。

结构（v3.4）：

| 变量 | 含义 |
|---|---|
| STUDYID | 研究标识 |
| USUBJID | 受试者 ID |
| REFID | 样本引用 ID（对应父域中的 `--REFID`） |
| SPEC | 样本类型/描述 |
| PARENT | 父样本的 REFID（谱系上一级） |
| LEVEL | 谱系层级（如 1 = 原始样本，2 = 等分/衍生样本） |

它不是受试者关系，也不是记录关系，而是**样本级关系**。典型用于 [[GF_基因组学发现]]、[[BS_生物样本发现]]、[[BE_生物样本事件]] 等 v3.4 新增域。详见 [[RELSPEC_相关样本_v3.4]]。

---

## 8. 选择决策树

```mermaid
flowchart TD
    A[标准表放不下什么？] --> B{是一个“变量值”吗？}
    B -- 是 --> C[SUPP--]
    B -- 否 --> D{是两条记录之间的关系吗？}
    D -- 是 --> E[RELREC]
    D -- 否 --> F{是一组受试者共享结果吗？}
    F -- 是 --> G[POOLDEF + POOLID]
    F -- 否 --> H{是受试者之间的亲属关系吗？}
    H -- 是 --> I[RELSUB]
    H -- 否 --> J{是样本之间的衍生/混合关系吗？}
    J -- 是 --> K[RELSPEC（v3.4）]
    J -- 否 --> L[重新判断域/变量，或考虑自定义域]
```

---

## 9. 常见错误

| 错误 | 正确做法 |
|---|---|
| 把标准变量硬改名塞进 SUPP | 先用标准变量 |
| SUPP 的 IDVAR 用错（如 DM 用 DMSEQ） | DM 一人一行，IDVAR/IDVARVAL 留空 |
| RELREC 的 IDVARVAL 存数值 | 字符型 |
| 用 RELREC 代替 SUPP | 关系≠变量值 |
| 有 POOLID 但没提交 POOLDEF | 必须成对 |
| POOLID 与 USUBJID 同时有值 | 二选一 |
| RELSUB 用于非亲属关系 | 只用于受试者/池关系 |

---

## 10. 自测

1. SUPP 和 RELREC 的分工是什么？
2. DM 的 SUPP 为什么 IDVAR 留空？
3. RELREC 的 RELID 有什么用？
4. POOLID 和 USUBJID 能不能同时有值？
5. 母婴研究用哪个结构？
6. RELSPEC 和 RELREC 的区别？

---

## 相关笔记

- [[00_SDTM教程总索引]]
- [[SUPP_补充限定]]
- [[RELREC_记录关系]]
- [[POOLDEF_池定义]]
- [[RELSUB_受试者关系]]
- [[RELSPEC_相关样本_v3.4]]
- [[GF_基因组学发现]]
- [[BS_生物样本发现]]
- [[BE_生物样本事件]]
