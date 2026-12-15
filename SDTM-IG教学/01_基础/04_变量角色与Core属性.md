---
title: 04 变量角色与 Core 属性
tags:
  - SDTM
  - SDTMIG34
  - 基础
  - 变量
category: 基础
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
related:
  - "[[00_SDTM教程总索引]]"
  - "[[03_域的分类与数据集结构]]"
  - "[[05_变量命名与派生规则]]"
created: 2026-12-06
---

# 04 变量角色与 Core 属性

> 一句话：**Role 决定变量在记录里“干什么”，Core 决定这个变量“必须不必须、能不能空”。**
> 这两列是读 spec 和过 P21 时最容易被忽略、也最容易报错的地方。

分类：基础 ｜ 总索引：[[00_SDTM教程总索引]] ｜ 上一篇：[[03_域的分类与数据集结构]] ｜ 下一篇：[[05_变量命名与派生规则]]

---

## 1. 五个角色（Role）

SDTM 把变量按“在一条观测里的作用”分成五类：

| Role | 中文 | 回答的问题 | 例子 |
|---|---|---|---|
| Identifier | 标识 | 这是谁、哪个研究、第几条？ | STUDYID、USUBJID、AESEQ |
| Topic | 主题 | 这条记录关于什么？ | AETERM、LBTESTCD、EXTRT |
| Timing | 时间 | 什么时候发生/测量？ | AESTDTC、LBDTC、VISITNUM |
| Qualifier | 限定 | 补充描述主题/结果 | AESEV、LBORRESU、AEOUT |
| Rule | 规则 | 试验设计中的分支/循环条件 | TABRANCH、TATRANS |

> 零基础提示：把一条记录想成一句话。
> **Identifier** 是主语和编号，**Topic** 是谓语/宾语，**Qualifier** 是定语状语，**Timing** 是时间状语。

---

## 2. Qualifier 的五个子类

Qualifier 最复杂，IG 又细分五类。判断方法：**它修饰谁？**

| 子类 | 修饰对象 | 典型变量 | 例子 |
|---|---|---|---|
| Grouping Qualifier | 给一组记录分类 | `--CAT`、`--SCAT` | LBCAT = HEMATOLOGY |
| Record Qualifier | 描述整条记录 | `--SEV`、`--OUT`、`--BLFL` | AESEV = MILD |
| Variable Qualifier | 修饰某一个变量 | `--ORRESU`、`AGEU` | LBORRESU 修饰 LBORRES |
| Synonym Qualifier | 主题/结果的同义描述 | `--TEST`、`--DECOD`、ARM | LBTEST = Hemoglobin |
| Result Qualifier | 结果本身 | `--ORRES`、`--STRESC`、`--STRESN` | LBORRES = 13.5 |

### 2.1 一个常见误区

`AESEV` 是 **Record Qualifier**，不是 Result Qualifier——它描述整个事件的严重程度，不是“检验结果”。
`LBORRES` 才是 Result Qualifier。

### 2.2 Rule 角色只出现在试验设计域

`TABRANCH`（分支条件）、`TATRANS`（转移条件）描述试验流程图，属于 Rule。普通受试者域没有 Rule 变量。

---

## 3. Core 三档：Req / Exp / Perm

这是提交合规的硬约束。

| Core | 含义 | 缺列会怎样 | 空值会怎样 |
|---|---|---|---|
| **Req**（Required） | 记录的基本识别或主题变量 | P21 报错 | 任何一条为空都报错 |
| **Exp**（Expected） | 让记录有意义的常用变量 | P21 报错 | 允许部分为空；整列全空需在 define 说明 |
| **Perm**（Permissible） | 可选变量 | 不报错 | 收集了就必须有列，即使全空 |

### 3.1 Exp 的准确理解

IG 原文：

- Expected 变量在大多数记录中非空。
- 如果研究**没有收集**这个数据项，仍然要保留空列，并在 define.xml 中注释说明“研究未收集”。
- 所以 Exp ≠ “必须有值”，而是“必须有列”。

### 3.2 Perm 的准确理解

- 研究**收集了**某个 Perm 变量代表的数据项 → **必须建列**，即使全空。
- 研究**没有收集** → **不要建列**，也不要在 define 中声明。
- “通常不用”不等于“禁止使用”。

> 这是新手最常违反的一条：
> “这个变量我们没收集，所以没放” ✅
> “这个变量收集了但全是空，所以删掉” ❌

### 3.3 一个对照例子

DM 的 `RACE` 是 Exp，`ETHNIC` 是 Perm：

| 情况 | RACE | ETHNIC |
|---|---|---|
| 研究收集了种族和族裔 | 有列有值 | 有列有值 |
| 研究收集了种族，没收集族裔 | 有列有值 | 不建列 |
| 研究收集了族裔，但全空 | 有列有值 | 必须有列，值空 |

---

## 4. 标识变量（Identifier）全家桶

| 变量 | 作用 | 出现在 |
|---|---|---|
| STUDYID | 研究标识 | 几乎所有域 |
| DOMAIN | 域代码 | 三大类域、特殊用途域 |
| USUBJID | 全研究唯一受试者 ID | 受试者级域 |
| SUBJID | 中心内受试者 ID | DM |
| SITEID | 中心 ID | DM |
| `--SEQ` | 域内序号 | 三大类域 |
| `--GRPID` | 组 ID，连接同组记录 | 多数域（Perm） |
| `--REFID` | 样本/外部标识 | 多数域（Perm） |
| `--SPID` | 申办方自定义标识 | 多数域（Perm） |
| `--LNKID` / `--LNKGRP` | 跨域连接 | 部分域（Perm） |
| `--APID` | 关联人员 ID | AP 数据 |

### 4.1 `USUBJID` 的构造

常见格式：

```
STUDYID-SITEID-SUBJID
ABC-001-001
```

要求：

- 全研究唯一，跨数据集一致。
- 字符型，保留前导零（`001` 不能变成 `1`）。
- 不要用随机化号、筛选号混用；同一受试者所有域必须完全一致。

### 4.2 `--SEQ` 的规则

- 三大类域通常有 `--SEQ`，Core = Req。
- 在同一受试者、同一域内唯一。
- 通常是排序后的序号 1..n，也允许不连续/小数（IG 允许 any valid number）。
- DM 是特殊用途域，没有 `DMSEQ`。

---

## 5. 时间变量（Timing）全家桶

| 变量 | 含义 | 备注 |
|---|---|---|
| `--DTC` | 观测日期时间 | ISO 8601 字符 |
| `--STDTC` | 开始日期时间 | 事件/干预/元素 |
| `--ENDTC` | 结束日期时间 | 事件/干预/元素 |
| `--DY` | 相对 RFSTDTC 的研究日 | 整数，无 Day 0 |
| `--STDY` | 开始研究日 | 相对 RFSTDTC |
| `--ENDY` | 结束研究日 | 相对 RFSTDTC |
| `--DUR` | 持续时间 | ISO 8601 duration |
| `--TPT` | 时间点名称 | 如 30 MIN POST |
| `--TPTNUM` | 时间点数值 | 用于排序 |
| `--ELTM` | 计划经过时间 | ISO 8601 duration |
| `--TPTREF` | 时间点参照 | 如 PREVIOUS DOSE |
| `--RFTDTC` | 参照时间点日期 | 如 PK 参照 |
| `--EVLINT` | 评估区间 | 如 12 HOURS |
| EPOCH | 试验阶段 | SCREENING/TREATMENT/FOLLOW-UP |
| VISIT / VISITNUM / VISITDY | 访视 | 受试者实际/计划访视 |

详见 [[06_日期时间与ISO8601]]。

---

## 6. 变量顺序

IG 规定数据集内变量顺序：

```
1. Identifier 标识类
2. Topic 主题类
3. Qualifier 限定类（按 IG 表顺序）
4. Timing 时间类
```

P21 会检查顺序是否与 IG 一致。写 spec 和 `attrib` 时按这个顺序排，不要按字母排。

---

## 7. Role 与 Core 的常见 P21 问题

| 问题 | 典型提示大意 |
|---|---|
| Req 变量缺失 | “Required variable X is missing” |
| Exp 列缺失 | “Expected variable X is not present” |
| Perm 变量该有没有 | “Variable X is permissible but present with all null values” 需在 define 说明 |
| Role 与 IG 不符 | “Role of variable X does not match SDTMIG” |
| 变量顺序错 | “Variables are not in the expected order” |
| Label 不一致 | “Variable label does not match SDTMIG” |
| 长度不一致 | “Variable length is less/greater than expected” |

不要死记规则号；理解“数据集、IG、define 三方要一致”即可。

---

## 8. 自测

1. `AESEV` 是什么角色？它修饰整条记录还是修饰某个变量？
2. Exp 变量整列全空，允许吗？需要做什么？
3. Perm 变量收集了但全空，能不能不建列？
4. DM 为什么没有 `--SEQ`？
5. 变量顺序应该按什么排？
6. `USUBJID` 为什么必须字符型？

---

## 相关笔记

- [[00_SDTM教程总索引]]
- [[03_域的分类与数据集结构]]
- [[05_变量命名与派生规则]]
- [[06_日期时间与ISO8601]]
- [[09_DefineXML与Pinnacle21]]
