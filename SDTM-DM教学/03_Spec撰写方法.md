---
title: 03 Spec 撰写方法
tags:
  - SDTM
  - Spec
  - 元数据
  - 临床编程
created: 2026-12-06
source: D:/project/KFD-OX-1-001_SP_SA/sdtm_learn
verified: SAS 9.4 实跑通过（主编程 vs QC 零差异）
---
导航：[[00_索引]] ｜ 上一章 [[02_DM域详解]] ｜ 下一章 [[04_编程实现]]

# 03 Spec 撰写方法（SDTM Spec 怎么写）

> Spec = Specification（数据集说明/元数据规范）。
> 它是**唯一的事实来源**：主编程照它写、QC 照它独立实现、P21 照它校验、Define.xml 由它生成。
> 配套示例：[[DM_Variables.csv]]、[[DM_CodeLists.csv]]、[[DM_Methods.csv]]、[[DM_Datasets.csv]]。

---

## 1. Spec 是什么、谁用、什么时候写

| 谁用 | 用来干什么 |
|---|---|
| 主编程（你） | 照着写 SAS 程序；遇到"这个值怎么算"回 spec 查 |
| QC 程序员 | **只看 spec，不看主程序**，独立实现 |
| 数据管理 / 统计师 | 确认变量定义与 SAP/方案一致 |
| P21 校验 | 校验数据集结构、CT 值域、变量顺序 |
| Define.xml 生成 | 直接从 spec 导出 define.xml |
| 监管方审评 | 读 define.xml（本质是 spec 的另一种格式） |

**什么时候写**：方案定稿、CRF/EDC 设计确定后，原始数据到位**之前**就可以写初版；
原始数据到齐后按实际情况修订，并记录版本与修改历史。

**判断 spec 好坏的标准**：一个没参与过这个项目的程序员，只看 spec 就能写出和主编程**完全一致**的数据集。
做不到，说明 spec 写得不够。

---

## 2. Spec 的整体结构

你项目里的真实 spec（`KFD-OX-1-001 SDTM Spec.xlsx`）用的就是标准的 P21 风格，
包含这些 sheet：

| Sheet | 内容 | 必填 |
|---|---|---|
| **MDV** | MetaDataVersion：研究 OID、define 版本、CT 版本、IG 版本 | ✅ |
| **Standards** | 采用的标准与版本（SDTMIG 3.4 / SDTM 2.0 / CT 版本 / MedDRA 版本） | ✅ |
| **Datasets** | 数据集级元数据：名称、label、class、structure、purpose、keys、文件位置 | ✅ |
| **Variables** | **变量级元数据（核心表）** | ✅ |
| **CodeLists** | 受控术语清单 | ✅ |
| **Methods** | 推导方法说明（Variables 表里引用 Method ID） | 有派生变量就必须有 |
| **VLM** | Variable Length Metadata：字符变量长度/显示格式 | 视需要 |
| **External Dictionaries** | 外部字典（MedDRA、WHODrug、LOINC） | 有编码时需要 |
| **Supplemental Documents** | 关联文档（aCRF、SDRG、Reviewer's Guide） | 视需要 |

> 学习阶段先抓 4 张表：**Datasets / Variables / CodeLists / Methods**。
> 其余表等你做完整项目时再补。

---

## 3. Variables 表：逐列怎么填

这是最重要的一张表。列的定义与填写规则：

| 列 | 含义 | 填写规则 | 常见错误 |
|---|---|---|---|
| **Order** | 变量在数据集中的顺序 | 按 IG 规定的变量顺序编号（1,2,3…） | 按字母序排 → P21 报顺序错误 |
| **Dataset** | 所属数据集 | `DM` | — |
| **Variable Name** | 变量名 | 必须与 IG 完全一致（全大写） | 自己缩写、自造变量名 |
| **Variable Label** | 变量 label | **必须与 IG 完全一致**（≤40 字符） | 自己翻译成中文或改写 → P21 报错 |
| **Role** | 变量角色 | Identifier / Topic / Timing / Record Qualifier / Variable Qualifier / Grouping Qualifier / Synonym Qualifier / Result Qualifier / Rule | 抄错（尤其 DM 的 RF*DTC） |
| **Core** | 核心属性 | Req / Exp / Perm | 凭感觉填，不查 IG |
| **Type** | 数据类型 | Char / Num | — |
| **Length** | 长度 | 字符变量按实际最大长度（并留余量）；数值一般 8 | 长度太小导致截断 |
| **Codelist** | 受控术语编号 | CT 编号（如 `C66731`）或 ISO 格式；无则留空 | 填中文、填 decode |
| **Origin** | 来源 | 见第 4 节 | 全部填 `CRF` |
| **Derivation / Method** | 推导说明或 Method ID | 见第 5 节 | 写"见程序"（等于没写） |
| **Comment** | 备注 | 补充说明、偏离标准的理由 | — |

### 3.1 从 IG 到 Variables 表的 6 步工作法

1. **抄骨架**：打开 IG 对应域的变量表，把变量名/label/Role/Core/Type 抄进 Variables 表（**一字不改**）。
2. **删列**：Perm 变量里，本研究**没收集**的，删掉这一行（不能出现在数据集里）。
3. **留列**：Perm 变量里，本研究**收集了**的，保留（哪怕全空）。
4. **填 Codelist**：有 CT 的填编号；日期类填 `ISO 8601`；无则空。
5. **填 Origin**：逐个变量想"这个值从哪来"（见下一节）。
6. **写 Derivation**：凡是 Derived 的，必须写清规则（见第 5 节），复杂规则抽到 Methods 表。

---

## 4. Origin（来源）怎么填

Define-XML 2.1 规定的 Origin Type：

| Origin | 含义 | DM 里的例子 | 通常搭配的 Source |
|---|---|---|---|
| **Collected** | 采集（CRF/eDT） | SUBJID、SITEID、SEX、AGE | `Investigator` + `Annotated CRF`（页码） |
| **Derived** | 由其他数据推导 | USUBJID、RFSTDTC、RFXSTDTC、ARMNRS | `Sponsor` |
| **Assigned** | 赋常量/赋规则值 | DOMAIN（常量 `DM`） | `Sponsor` |
| **Protocol** | 来自方案 | STUDYID | `Sponsor` |
| **Predecessor** | 来自上游数据集（SDTM→ADaM 常见） | ADaM 里大量使用 | 上游数据集名 |
| **Not Available** | 应有但无法获得 | 极少数情况 | — |

填写要点：

- **不要所有变量都填 CRF**。DM 里真正来自 CRF 的只有 SUBJID/SITEID/SEX/RACE/ETHNIC/COUNTRY/BRTHDTC/RFICDTC/DTHDTC 等；
  `USUBJID`、`DOMAIN`、所有 `RF*`/`RFX*`/`ARM*` 都是 Derived 或 Assigned。
- 采集类变量最好写清 **aCRF 页码**（`Collected; Investigator; Annotated CRF (acrf.pdf); pages 12`），
  这是监管方追溯的依据。
- `Assigned` 与 `Derived` 的区别：Assigned 是"人为规定一个值/规则"（如 DOMAIN='DM'、AGEU='YEARS'），
  Derived 是"从数据算出来"（如 USUBJID、RFXSTDTC）。

---

## 5. Derivation / Methods 怎么写（最考验功力）

**五条准则**：

1. **可复现**：别人按你的文字能算出完全一样的值。
2. **无歧义**：不能出现"取合适的值""视情况而定"。
3. **覆盖边界**：缺失怎么办、部分日期怎么办、多条记录怎么取极值、并列怎么办。
4. **写清优先级**：多个来源时谁优先。
5. **给理由**：非默认的定义（如 RFSTDTC 不用首次给药）要写为什么。

### 反例 vs 正例

❌ 差的写法：

```
RFSTDTC = 首次给药日期
```

问题：没给药的人怎么办？部分日期怎么办？时间要不要？为什么是首次给药？

✅ 好的写法（本例 [[DM_Methods.csv]] M2）：

```
RFSTDTC = 随机化日期时间（raw.dm.RANDDAT + RANDTIM），转 ISO 8601。
所有随机化受试者均赋值；未随机化受试者留空。
理由：选用随机化时点可保证全部随机化受试者都有参考起始日期，
满足 P21/FDA 对 randomized subject 的要求。
```

### 什么时候抽到 Methods 表

- 规则超过 1~2 句话；
- 多个变量共用同一规则（如 ARMNRS/ACTARMUD）；
- 需要列举判定表（如 ARM 系列的 6 种场景）。

抽到 Methods 后，Variables 表的 Derivation 列只写 `Method M2` 这样的引用。

---

## 6. CodeLists 表

| 列 | 说明 |
|---|---|
| Codelist ID | CT 编号（如 `C66731`）或自编 ID |
| Codelist Name | 名称（如 `Sex`） |
| Submission Value | **数据集里实际存的值**（`M`） |
| Decode | 展示用解释（`Male`） |
| Extensible | Yes / No |
| Comment | 备注（如"申办方扩展值"） |

三条规则：

1. **Submission Value 必须与 CT 官方值完全一致**（大小写、空格都算）。
2. 自定义值必须标 `Extensible = Yes` 的 codelist 才能加，并在 Comment 说明。
3. 数据集里出现的每个 CT 值，都必须在这张表里能查到（否则 P21 报"值不在 codelist"）。

---

## 7. Datasets 表

| 列 | DM 的值 |
|---|---|
| Dataset | `DM` |
| Label | `Demographics` |
| Class | `SPECIAL PURPOSE` |
| Structure | `One record per subject` |
| Purpose | `Tabulation` |
| Keys | `STUDYID, USUBJID` |
| Location | `dm.xpt` |

`SUPPDM` 也要单独一行（Class = `RELATIONSHIP`）。

---

## 8. Spec 与 Define.xml 的对应关系

Define.xml 就是 spec 的 XML 表达，字段一一对应：

| Spec 列 | Define.xml 元素/属性 |
|---|---|
| Datasets.Dataset | `<ItemGroupDef Name="DM" ...>` |
| Datasets.Keys | `<ItemRef ... KeySequence="1"/>` |
| Variables.Variable Name | `<ItemDef OID="IT.DM.AGE" Name="AGE" ...>` |
| Variables.Variable Label | `SASFieldName` + `def:Label` |
| Variables.Type | `DataType="text"/"integer"` |
| Variables.Length | `Length="3"` |
| Variables.Role | `def:Role="Record Qualifier"` |
| Variables.Codelist | `<CodeListRef CodeListOID="CL.C66731"/>` |
| Variables.Origin | `<def:Origin Type="Collected"><Description>...</Description></def:Origin>` |
| Methods | `<MethodDef OID="MT.M2" ...>` + `<MethodRef>` |
| CodeLists | `<CodeList OID="CL.C66731" ...>` + `<CodeListItem>` |

所以**spec 写得好，define.xml 基本不用手工改**（用 P21 或 defineR 之类的工具生成即可）。

---

## 9. Spec 常见错误 10 条

1. Label 自己改写/翻译 → P21 报 label 不符。
2. Role/Core 凭记忆填，没查 IG → define.xml 与 IG 不一致。
3. Perm 变量"收集了但全空"就删列 → 违反 Permissible 规则。
4. Origin 全填 `CRF` → 审评无法追溯。
5. Derivation 写"见程序"/"同主编程" → QC 无法独立实现。
6. 没写边界情况（缺失、部分日期、并列）→ 主编程与 QC 各写一套，结果不一致。
7. CodeList 只写 decode 不写 submission value → 数据集里存的值对不上。
8. 变量顺序按字母排 → P21 报顺序错误。
9. Length 写太小 → 程序里被截断（本例真实踩过：`ARMNRS` 长度 19 截断了 22 位的值）。
10. 没有版本与修改历史 → 后期不知道哪版是对的。

---

## 10. 自测

1. `DOMAIN` 变量的 Origin 应该填什么？为什么不是 `Collected`？
2. 一个变量在 EDC 里采集、但值全为空，spec 里该怎么处理？
3. `AGEU='YEARS'` 这种"人为规定"的值，Origin 填什么？
4. 为什么 RFSTDTC 的推导必须写"未随机化者留空"？
5. spec 里 Variables 表的顺序按什么排？

（答案见 [[07_练习与自测]]）

---

## 相关文件

- [[DM_Datasets.csv]]
- [[DM_Variables.csv]]
- [[DM_CodeLists.csv]]
- [[DM_Methods.csv]]
- 返回 [[00_索引]]
