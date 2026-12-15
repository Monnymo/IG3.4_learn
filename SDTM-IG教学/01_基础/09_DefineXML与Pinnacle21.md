---
title: 09 Define-XML 与 Pinnacle 21 校验
tags:
  - SDTM
  - SDTMIG34
  - 基础
  - DefineXML
  - Pinnacle21
category: 基础
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
related:
  - "[[00_SDTM教程总索引]]"
  - "[[02_IG_Model_CT_DefineXML的关系]]"
  - "[[07_受控术语与编码]]"
  - "[[10_版本差异_v3.3与v3.4]]"
created: 2026-12-06
---

# 09 Define-XML 与 Pinnacle 21 校验

> 一句话：**数据集是事实，define.xml 是事实的机器可读说明书，P21 检查“事实、标准、说明书”三者是否一致。**
> 三者任何一处不一致，都会在提交前暴露。

分类：基础 ｜ 总索引：[[00_SDTM教程总索引]] ｜ 上一篇：[[08_关系结构总览_SUPP_RELREC_POOLDEF]] ｜ 下一篇：[[10_版本差异_v3.3与v3.4]]

---

## 1. 提交包里与元数据有关的东西

| 文件 | 作用 | 谁生成 |
|---|---|---|
| `*.xpt` | SDTM 数据集 | 编程 |
| `define.xml` | 数据集/变量/codelist/方法的结构化元数据 | 编程/统计/标准团队 |
| `define.pdf`（可选） | define 的可读版 | 工具导出 |
| aCRF | 注释 CRF，标明字段去向 | 数据管理/编程 |
| cSDRG | 临床研究数据审阅者指南 | 统计/编程 |
| TS | 试验摘要，含版本声明 | 统计/编程 |

> 监管审阅者先看 define 和 cSDRG，再回去看数据。define 写错，等于“说明书和实物不符”。

---

## 2. Define-XML 的核心结构

以 Define-XML 2.1（SDTMIG v3.4 配套）为例，主要元素：

| 元素 | 作用 |
|---|---|
| `ODM` | 根元素 |
| `Study` | 研究级信息 |
| `MetaDataVersion` | 元数据版本、标准版本（v3.4 项目声明 SDTMIG 3.4 / SDTM 2.0）、CT 版本 |
| `ItemGroupDef` | 一个数据集（如 AE） |
| `ItemDef` | 一个变量（如 AETERM） |
| `CodeList` | 一个 codelist（如 AESEV） |
| `MethodDef` | 派生方法 |
| `CommentDef` | 注释 |
| `ValueListDef` | 值级元数据（VLM） |
| `Origin` | 变量来源（Collected/Derived/Assigned/Protocol） |
| `leaf` | 数据集物理位置/文件名 |

### 2.1 一个变量的定义示例

```xml
<ItemDef OID="IT.AE.AESEV" Name="AESEV" DataType="text" Length="20">
  <Description>
    <TranslatedText xml:lang="en">Severity/Intensity</TranslatedText>
  </Description>
  <CodeListRef CodeListOID="CL.AESEV"/>
  <Origin Type="Collected"/>
</ItemDef>
```

### 2.2 一个数据集的声明示例

```xml
<ItemGroupDef OID="IG.AE" Name="AE" Domain="AE" SASDatasetName="AE"
              Purpose="Tabulation" def:Structure="One record per adverse event per subject"
              def:Class="EVENTS" def:ArchiveLocationID="LF.AE">
  <Description>
    <TranslatedText xml:lang="en">Adverse Events</TranslatedText>
  </Description>
  <ItemRef ItemOID="IT.AE.STUDYID" OrderNumber="1" Mandatory="Yes"/>
  <ItemRef ItemOID="IT.AE.DOMAIN"  OrderNumber="2" Mandatory="Yes"/>
  <!-- ... -->
</ItemGroupDef>
```

### 2.3 必须一致的关键属性

| 属性 | 数据集侧 | define 侧 |
|---|---|---|
| 变量名 | XPT 变量名 | `ItemDef Name` |
| Label | XPT label | `TranslatedText` |
| 类型 | Char/Num | `DataType` |
| 长度 | XPT length | `Length` |
| 顺序 | 数据集列顺序 | `OrderNumber` |
| Key | 排序键 | `keySequence` |
| codelist | 实际值 | `CodeListRef` |
| 来源 | 收集/派生 | `Origin Type` |
| 方法 | 派生逻辑 | `MethodDef` |

---

## 3. Pinnacle 21 在检查什么

P21（Pinnacle 21 Community/Enterprise）把三类输入放在一起比对：

1. **数据集**（XPT 的实际内容）。
2. **标准**（SDTMIG/SDTM/CT 的规则）。
3. **define.xml**（申办方声明的元数据）。

### 3.1 常见检查类别

| 类别 | 例子 |
|---|---|
| 结构 | 缺 Req 变量、缺 Exp 列、变量顺序错 |
| 类型/长度 | 数值变量存字符、长度不足 |
| CT | 值不在 codelist、大小写/空格 |
| 日期 | 非 ISO 8601、部分日期带时间、研究日错误 |
| 标识 | USUBJID 跨域不一致、STUDYID 不一致 |
| 唯一性 | `--SEQ` 重复、Key 重复 |
| 逻辑 | `--ENDTC < --STDTC`、有结果但 `--STAT = NOT DONE` |
| 元数据 | define 缺变量、define 与数据集 Label/长度不一致 |
| 关系 | SUPP 的 IDVAR 无效、RELREC 指向不存在的记录 |
| 试验设计 | TA/TE/TV 与 DM/SE/SV 不一致 |

### 3.2 严重程度

| 级别 | 含义 | 处理 |
|---|---|---|
| Error | 明确违规，通常必须修 | 提交前清零或逐条解释 |
| Warning | 可能有问题，需判断 | 评估后修或写 cSDRG 解释 |
| Notice | 提示性 | 了解即可，不必全改 |

> 不同 P21 版本/规则集（FDA、PMDA、NMPA）规则不同；不要盲目追求“零 Notice”，重点是 Error 和可解释的 Warning。

### 3.3 校验配置（v3.4）

- P21 的 Study Data Standard 选 **SDTM-IG 3.4**，不要沿用 SDTM-IG 3.3。
- define 的标准版本声明写 **SDTMIG 3.4 / SDTM 2.0**（配套 Define-XML 2.1）。
- **v3.4 新增域**（GF、CP、BE、BS 等）需要对应规则集；**退役的 MO** 不再按现役域校验，历史 MO 数据按项目约定与 cSDRG 说明处理。
- 关系结构新增 RELSPEC（样本谱系），需确认规则集支持 v3.4 的样本级关系校验。

---

## 4. 典型 P21 问题与修法

### 4.1 缺 Req / Exp 变量

**提示大意**：Required variable `AESTDTC` is missing；Expected variable `AEENDTC` is not present。

**修法**：

- 查 IG 规范表，确认 Core。
- Req 必须有列且有值。
- Exp 必须有列；没收集也要保留空列，并在 define 注释说明。

### 4.2 CT 值不在 codelist

**提示大意**：Value `Severe` is not in codelist `AESEV`。

**修法**：

- 映射到 Submission Value（`SEVERE`）。
- 检查空格、大小写。
- 确认 CT 版本。

### 4.3 日期格式

**提示大意**：`AESTDTC` is not a valid ISO 8601 date。

**修法**：

- 转成 `YYYY-MM-DD` 或允许的截断格式。
- 部分日期不要补全。
- 不要带 `00:00:00` 除非真实收集。

### 4.4 USUBJID 不一致

**提示大意**：`USUBJID` value not found in DM。

**修法**：

- 检查前导零、分隔符、大小写。
- 检查是否有受试者在非 DM 域出现但 DM 缺失。
- 检查筛选失败者是否该出现在某些域。

### 4.5 `--SEQ` 重复/顺序

**提示大意**：Duplicate `AESEQ` within USUBJID；records are not sorted by key。

**修法**：

- 按 Key 排序后重算 `--SEQ`。
- 确保 `--SEQ` 在同一受试者内唯一。

### 4.6 define 与数据集不一致

**提示大意**：Variable `AESEV` in dataset but not defined；Length mismatch。

**修法**：

- 重新生成 define（不要手改漏改）。
- 用 P21 的 define 比对功能逐项核对。
- 检查 codelist、Origin、Method。

### 4.7 SUPP/RELREC 关联错误

**提示大意**：`IDVAR` is not a valid variable；`IDVARVAL` does not match any record。

**修法**：

- `IDVAR` 必须是父域中存在的变量名。
- `IDVARVAL` 必须能定位到父记录。
- DM 的 SUPP 通常 `IDVAR/IDVARVAL` 为空。

---

## 5. 推荐工作流

```mermaid
flowchart LR
    A[写 Spec] --> B[主编程]
    B --> C[独立 QC]
    C --> D[生成 define]
    D --> E[P21 校验]
    E --> F{有 Error?}
    F -- 有 --> G[定位：数据/标准/define]
    G --> B
    F -- 无 --> H[审阅 Warning]
    H --> I[写 cSDRG 解释]
    I --> J[锁定提交包]
```

### 5.1 三条经验

1. **先锁 Spec，再写程序**：Spec 改了，程序、define、QC 都要跟着改。
2. **define 由 Spec/程序生成，不手写**：手写必漏。
3. **P21 不是最后一步**：每完成一个域就跑一次，问题越早越便宜。

---

## 6. Define 中的派生方法怎么写

例：`AESTDY` 的 Method：

```text
Study day relative to DM.RFSTDTC:
if AESTDTC >= RFSTDTC then AESTDY = AESTDTC - RFSTDTC + 1;
else AESTDY = AESTDTC - RFSTDTC.
Null if AESTDTC is partial or RFSTDTC is missing.
```

要求：

- 方法要能被人和程序共同理解。
- 引用的源变量要写清（域.变量）。
- 部分日期、缺失的处理要写明。
- 与程序实际逻辑一致。

---

## 7. 提交前自检清单

- [ ] 所有 Req 变量存在且非空。
- [ ] 所有 Exp 变量有列；全空的已在 define 注释。
- [ ] Perm 变量“收集了就有列，没收集就没列”。
- [ ] 变量顺序、Label、类型、长度与 IG/define 一致。
- [ ] CT 值全部合法，无首尾空格。
- [ ] 日期全部 ISO 8601，部分日期未补全。
- [ ] `--DY` 无 0，部分日期为空。
- [ ] `USUBJID` 跨域一致。
- [ ] `--SEQ` 唯一，数据按 Key 排序。
- [ ] SUPP/RELREC/POOLDEF 关联键有效。
- [ ] TS 声明了 SDTMIG/CT/词典版本。
- [ ] P21 Error 为 0，Warning 有解释。

---

## 8. 自测

1. define.xml 和数据集不一致，P21 能发现哪些问题？
2. Req、Exp、Perm 在 P21 里的表现有什么不同？
3. 为什么 define 不建议手写？
4. P21 的 Error 和 Warning 应该怎么处理？
5. 派生方法要写清哪三件事？
6. cSDRG 在提交包里的作用是什么？

---

## 相关笔记

- [[00_SDTM教程总索引]]
- [[02_IG_Model_CT_DefineXML的关系]]
- [[07_受控术语与编码]]
- [[10_版本差异_v3.3与v3.4]]
