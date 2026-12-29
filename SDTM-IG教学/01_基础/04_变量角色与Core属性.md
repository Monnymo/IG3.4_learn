---
title: 04 变量角色与 Core 属性
tags:
  - SDTM
  - SDTMIG34
  - 基础
  - 变量
  - Role
  - Core
  - EPOCH
  - Origin
category: 基础
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
related:
  - "[[00_SDTM教程总索引]]"
  - "[[03_域的分类与数据集结构]]"
  - "[[05_变量命名与派生规则]]"
  - "[[06_日期时间与ISO8601]]"
  - "[[09_DefineXML与Pinnacle21]]"
created: 2026-12-06
updated: 2026-12-20
---

# 04 变量角色与 Core 属性

> IG 对照　[IG 第 11 页](../../SDTMIG_v3.4.pdf#page=11)、[IG 第 22 页](../../SDTMIG_v3.4.pdf#page=22) · [来源索引](../../SDTMIG_v3.4_来源索引.md)

> [!summary] 本篇定位：写 `Variables` Spec 必查的 Role / Core / Origin / EPOCH 铁律（对标 IG 3.4 Section 2.1, 2.5, 4.1.3–4.1.5, 4.1.8）
> - **Role** 决定变量在观测中“干什么”以及物理排列顺序；**Core** 决定“必须不必须有列、能不能空”。
> - **纠偏旧版两处错误**：① `SUBJID`（DM）是 **`Topic`** 不是 Identifier；② `SITEID`（DM）是 **`Record Qualifier`** 不是 Identifier；③ `EPOCH`/`VISITNUM`/`VISIT`/`VISITDY` 均**无域前缀**（绝不是 `--EPOCH`）。
> - **补齐核心规则**：`EPOCH` 官方赋值准则（Section 4.1.3.1）、`Origin` 元数据与混合来源 VLM（Section 4.1.8）、完整 `Identifier` 与 `Timing` 家族清单。

分类：基础 ｜ 总索引：[[00_SDTM教程总索引]] ｜ 上一篇：[[03_域的分类与数据集结构]] ｜ 下一篇：[[05_变量命名与派生规则]]

---

## 1. 五大变量角色（Role）（Section 2.1，PDF p.11）

SDTM 把变量按“在一条观测里的作用”分为 5 类：

| Role | 中文 | 回答的问题 | 典型例子 |
|---|---|---|---|
| **Identifier** | 标识 | 这是谁、哪个研究、哪条记录、哪个设备/样本？ | `STUDYID`、`DOMAIN`、`USUBJID`、`--SEQ`、`--REFID` |
| **Topic** | 主题 | 这条观测**关于什么**？ | `SUBJID`（DM）、`AETERM`、`LBTESTCD`、`EXTRT` |
| **Qualifier** | 限定 | 补充描述主题/结果/记录属性 | `AESEV`、`LBORRESU`、`AEOUT`、`AGE`、`SEX` |
| **Timing** | 时间 | 什么时候发生/采集、处于哪一访视/阶段？ | `AESTDTC`、`LBDTC`、`VISITNUM`、`EPOCH` |
| **Rule** | 规则 | 试验设计中的开始/结束/分支/循环条件 | `TABRANCH`、`TATRANS`、`TESTRL`、`TEENRL` |

> [!tip] 造句速记
> `Subject 101 had mild nausea starting on study day 6.`
> - **Identifier**（主语 ID）：`101`
> - **Topic**（核心主题）：`NAUSEA`
> - **Record Qualifier**（定语）：`MILD`
> - **Timing**（时间状语）：`study day 6`（`AESTDY = 6`）

### 1.1 Qualifier 的 5 个子类（判断方法：它修饰谁？）

| Qualifier 子类 | 修饰对象 | 典型变量 | 示例 |
|---|---|---|---|
| **Grouping Qualifier** | 对一组观测进行分类 | `--CAT`、`--SCAT` | `LBCAT = "HEMATOLOGY"` |
| **Result Qualifier** | Findings 域的**具体检验/评估结果** | `--ORRES`、`--STRESC`、`--STRESN` | `LBORRES = "13.5"` |
| **Synonym Qualifier** | 某变量（常为 Topic）的**同义/编码/全称** | `--MODIFY`、`--DECOD`、`--TEST`、`ARM`、`ACTARM`、`INVNAM` | `LBTEST = "Hemoglobin"`；`AEDECOD = "Headache"` |
| **Record Qualifier** | 描述**整条记录**的附加属性 | `--REASND`、`AESLIFE` 等 SAE 标志、DM 的 `AGE`/`SEX`/`RACE`/10 个日期、`--BLFL`、`--POS`、`--LOC`、`--SPEC`、`--NAM`、`--LOINC`、`--DOSFRQ`*(v3.4)*、`--DOSRGM`*(v3.4)* | `AESEV = "MILD"`；`DM.AGE = 57` |
| **Variable Qualifier** | 修饰**另一个特定变量**（脱离该变量无意义） | `--ORRESU`/`--ORNRLO`/`--ORNRHI`（修饰 `--ORRES`）；`--STRESU`/`--STNRLO`/`--STNRHI`（修饰 `--STRESN`）；`--DOSU`（修饰 `--DOSE`）；`AGEU`（修饰 `AGE`） | `LBORRESU = "g/dL"` 修饰 `LBORRES` |

> [!warning] 易错 Role 辨析表（写 Variables Spec 高频翻车点！）
> | 变量 | ❌ 常误填的 Role | ✅ IG 3.4 官方 Role | 原因说明 |
> |---|---|---|---|
> | `DM.SUBJID` | Identifier | **Topic** | DM 的主题就是“受试者”本身 |
> | `DM.SITEID` | Identifier | **Record Qualifier** | 描述受试者所属中心属性 |
> | `DM.RFSTDTC` 等 10 个日期 | Timing | **Record Qualifier** | 它们不用于通用观察类（DM Assumption 7） |
> | `DM.INVNAM` / `ARM` / `ACTARM` | Record Qualifier | **Synonym Qualifier** | 分别为 `INVID`/`ARMCD`/`ACTARMCD` 的全称 |
> | `DM.AGEU` | Record Qualifier | **Variable Qualifier** | 专修饰 `AGE` |
> | `AE.AESEV` | Result Qualifier | **Record Qualifier** | Events 域无 Result Qualifier；`AESEV` 描述整条事件 |
> | `EX.EXDOSFRQ` / `EXDOSRGM` | Variable Qualifier | **Record Qualifier** | **SDTMIG v3.4 Appendix E 明确变更**为 Record Qualifier |
> | `EG.EGBEATNO` | Variable Qualifier | **Identifier** | **SDTMIG v3.4 / SDTM v2.0 正式升为 Identifier** |

---

## 2. Core 三档：Req / Exp / Perm（Section 2.5 & 4.1.5，PDF p.13, 22–23）

| Core | 英文全称 | 数据集里必须有这一列吗？ | 允许为空吗？ | Spec / Define-XML 必须做什么 |
|---|---|---|---|---|
| **Req** | Required | **必须** | **绝不允许**（任何一行空都报 Error） | `Mandatory="Yes"` |
| **Exp** | Expected | **必须**（即使研究没收集！） | 允许部分为空；若整列全空仍须留列 | `Mandatory="No"`；**若研究未收集该项，必须在 Define-XML 注释说明“研究未收集”** |
| **Perm** | Permissible | **收集了必须建列**（即使全空）；没收集**不要建列** | 允许为空 | 若收集但全空须建列并在 Define 标注 `No Data Available`；未收集则**不要在 Define 声明** |

> [!important] IG Section 4.1.5 两个关键澄清
> 1. **`"generally not used"` ≠ 禁止使用**：某些域的假设里写某 Perm 变量“通常不用”，并不代表禁用；有合理业务场景时仍可使用。
> 2. **只有“没收集”才能删 Perm 列**：“收集了但全部受试者都为空，所以我把列删了” → **违规！**

**对照示例（DM：`RACE` = Exp，`ETHNIC` = Perm）**：

| 研究收集情况 | `RACE`（Exp） | `ETHNIC`（Perm） |
|---|---|---|
| 两者都收集 | 有列 + 有值 | 有列 + 有值 |
| 只收集 `RACE`，未收集 `ETHNIC` | 有列 + 有值 | **不建列、不在 Define 声明** |
| 收集了 `ETHNIC`，但碰巧全为空 | 有列 + 有值 | **必须建空列 + Define 标注无数据** |
| 未收集 `RACE`（如部分国家法规限制） | **仍须建空列 + Define 注释原因** | — |

---

## 3. 完整 Identifier 与 Timing 变量全家桶

### 3.1 Identifier 标识变量（注意区分域级差异）

| 变量 | 作用 | 适用范围 / 备注 |
|---|---|---|
| `STUDYID` | 研究唯一编号 | 所有标准域（含 `OI`；`OI` 不含的是 `USUBJID`） |
| `DOMAIN` | 2 字符域代码 | 所有受试者域、全部 7 个试验设计域及 `OI`（关系结构用 `RDOMAIN` 或无 `DOMAIN`） |
| `USUBJID` | 同一产品相关试验中不同人不得共用；已知同一人参加多项试验必须沿用同一编号（§4.2.3） | 所有受试者级域（字符型，保前导零；拼接格式非强制） |
| `--SEQ` | 受试者在该域内的唯一代理键序号 | 三大类域、`SE`/`SM`/`CO` 等（**`DM` 没有 `DMSEQ`**） |
| `--GRPID` | 组 ID，关联同受试者同域内的多条记录 | 多数域（Perm，申办方自定义） |
| `--REFID` | 外部/样本标识（如实验室条码、样本管号） | 多数域（Perm；`BE`/`BS`/`RELSPEC` 核心关联键） |
| `--SPID` | 申办方自定义行号/源系统记录号 | 多数域（Perm；常作追溯与 `RELREC` 键） |
| `--LNKID` | 跨域连接 ID（常用于 **1:N** 连接） | 如 `FA`/`TU`/`TR`/`DA`（Perm） |
| `--LNKGRP` | 跨域分组连接 ID（常用于 **N:1** 连接） | 如 `EX`/`TR`/`RS`/`DA`（Perm） |
| `APID` | 关联人员 ID（非受试者，见 `SDTMIG-AP`） | 仅 AP 相关数据 |
| `POOLID` | 受试者池 ID | 使用则**必须配套提交 `POOLDEF`**（Section 2.7） |
| `SPDEVID` | 申办方定义的器械 ID | 器械试验及 `AE`（v3.4 新增）/ `MK` 等 |
| `FOCID` | 检查焦点 ID（如特定视网膜区域/病灶） | `OE` 等域 |
| `EGBEATNO` | 心搏序号 | `EG` 域（**v3.4 升为 Identifier**） |

> *注：`SUBJID`（DM）为 **Topic**、`SITEID`（DM）为 **Record Qualifier**、`INVID`（DM）为 **Record Qualifier**，写 Spec 时切勿标成 Identifier！*

### 3.2 Timing 时间变量全家桶（**注意哪些没有域前缀！**）

| 变量 | 前缀规则 | 含义与格式 |
|---|---|---|
| `--DTC` | 带 `--` | 观测/采集日期时间（`Char`，`ISO 8601 datetime or interval`） |
| `--STDTC` / `--ENDTC` | 带 `--` | 开始/结束日期时间（`Char`，`ISO 8601 datetime or interval`） |
| `--DY` / `--STDY` / `--ENDY` | 带 `--` | 相对 `DM.RFSTDTC` 的整数研究日（`Num`，无 Day 0） |
| `--DUR` | 带 `--` | 持续时间（`Char`，`ISO 8601 duration`） |
| `--TPT` / `--TPTNUM` | 带 `--` | 计划时间点名称 / 数值排序键 |
| `--ELTM` | 带 `--` | 距参照时间点的计划经过时间（`Char`，`ISO 8601 duration`） |
| `--TPTREF` / `--RFTDTC` | 带 `--` | 参照时间点描述 / 参照时间点的实际 ISO 日期时间 |
| `--EVLINT` | 带 `--` | 评估区间（如 `-PT24H`，`ISO 8601 duration`） |
| `--STRTPT` / `--ENRTPT` | 带 `--` | 相对参照点的开始/结束关系（如 `BEFORE`/`ONGOING`） |
| `--STTPT` / `--ENTPT` | 带 `--` | 相对参照时间点名称 |
| **`EPOCH`** | **无前缀！** | 试验阶段（`SCREENING`/`TREATMENT`/`FOLLOW-UP` 等，规则见第 4 节） |
| **`VISITNUM`** | **无前缀！** | 访视编号（`Num`，合并/排序关键键） |
| **`VISIT`** | **无前缀！** | 访视名称（`Char`） |
| **`VISITDY`** | **无前缀！** | 计划访视研究日（`Num`） |
| **`TAETORD`** | **无前缀！** | 试验臂内元素的计划顺序（`TA`/`SE`） |

*(其余允许添加的时间变量规则详见 [[06_日期时间与ISO8601]]；注意 Section 4.1.3 禁止向 `SUPPQUAL` 或 `RELREC` 添加任何 Timing 变量，也不允许向通用观察类盲目违背 Section 4.4.8 规则。)*

---

## 4. `EPOCH` 官方赋值准则（Section 4.1.3.1，PDF p.22）

写 Spec `Methods` 时，`EPOCH`（**无域前缀！**）必须严格按以下官方规则定义：

| 所属观察类 | 判定基准日期变量 | 例外与边界说明 |
|---|---|---|
| **Findings 发现类** | **`--DTC`**（检查/采样日期时间） | 若为跨阶段区间采样（如跨期 24h 尿采集），可采用 `--ENDTC` 判定并在 Define 说明 |
| **Interventions 干预类** | **`--STDTC`**（开始日期时间） | 跨阶段持续给药/用药仍按开始日期归属 |
| **Events 事件类** | **`--STDTC`**（开始日期时间） | 跨阶段持续 AE 仍按 AE 开始日期归属 |

**三条红线**：
1. **禁止盲目填补（No Imputation）**：仅因日期时间精确度不足（如与元素切换日同天但无时分），不得随意凭空编造时间；但**允许依据 CRF 表单设计与结构**进行合理归属（并在 Define-XML 说明方法）。
2. **确实无法判定则留空**：若日期缺失或结构上实在无法确定所属 `EPOCH`，`EPOCH` 留空（null）。
3. **参与研究之前的数据 `EPOCH` 必须为空！**（例如入组/筛选前已开始的 `MH` 或既往 `CM`）。**注意：筛选期（Screening）属于受试者参与研究期间**（虽然通常早于 `DM.RFSTDTC`），因此筛选期的记录 `EPOCH = "SCREENING"`。

---

## 5. 变量物理排序规则（Section 4.1.4，PDF p.22）

**三大通用观察类**（Interventions / Events / Findings）的数据集列顺序，**必须严格按以下 4 大段排序，组内按 SDTM §§3.1.1–3.1.5 排列，且 `Define-XML` 顺序必须与 `.xpt` 物理顺序 100% 一致**：

```text
1. Identifiers（标识类：STUDYID → DOMAIN → USUBJID → [SPDEVID / NHOID / FOCID 等适用项] → --SEQ → 其他标识）
2. Topic（主题类：如 --TESTCD / --TERM / --TRT）
3. Qualifier（限定类：按 SDTM §§3.1.1–3.1.3.1 及单域规范表顺序）
4. Timing（时间类：按 SDTM §3.1.5 顺序，如 VISITNUM → VISIT → VISITDY → EPOCH → --DTC/--STDTC/--ENDTC → --DY/...）
```

> **适用范围提醒**：**特殊用途域**（`DM`/`CO`/`SE`/`SM`/`SV`）与试验设计域、关系结构**不机械套用**上述通用类口诀，须直接遵循**专域规范表与域假设**（例如 `CO` 的 `RDOMAIN` 在 `USUBJID` 前，`SV` 的 `VISITNUM` 为 Topic，`SEUPDES`/`SVUPDES` 在若干 Timing 变量之后）。适用时 `SPDEVID`、`NHOID`、`FOCID` 排在 `--SEQ` **之前**，切勿背成“`USUBJID` 后一定是 `--SEQ`”。
> 导出前按域规范表核对变量顺序，避免按字母或合并后的列序输出。

---

## 6. `Origin` 元数据规范（Section 4.1.8，PDF p.26）

在 Spec 中逐列核对来源，并按适用层级写入 Define-XML。来源统一时在变量层说明，已由完整值列表逐项描述时不再重复填父级。见 [Define 2.1 第 83 页](../../SDTMIG_v3.4_来源文件/CDISC_登录下载/Define-XML_v2.1.pdf#page=83)。

| Origin Type（Define 2.1） | 中文含义 | SDTM `@Source` 要求（§4.3.2.1） | 典型示例与说明 |
|---|---|---|---|
| **`Collected`** | 原始采集（CRF / ePRO / 供应商） | **必填**：`Subject` / `Investigator` / `Vendor` | `AETERM`（`Investigator`）、ePRO `QSORRES`（`Subject`）、中心实验室 `LBORRES`（`Vendor`）；Investigator 或 Subject 采集时须用 DocumentRef 关联 aCRF 的 leaf。见 [Define 2.1 第 83 页](../../SDTMIG_v3.4_来源文件/CDISC_登录下载/Define-XML_v2.1.pdf#page=83) |
| **`Derived`** | 程序计算/派生 | **必填**：`Sponsor` 或 `Vendor` | `AESTDY`、`--STRESN`、`DM.RFXSTDTC`、`--LOBXFL`；**必须**在 `Methods` 表写清精确算法 |
| **`Assigned`** | 直接赋常量或申办方/外部指定 | **必填**：`Sponsor` 或 `Vendor` | `DOMAIN`、编码映射规则、裁定委员会赋值 |
| **`Protocol`** | 源自研究方案（试验设计域常用） | **必填**：`Sponsor` | `TA.ARM`、`TI.IETEST`、`TS` 方案参数 |
| **`Predecessor`** | 前序标准数据集直接复制 | **不填 `@Source`**（唯一例外） | ADaM 中从 SDTM 复制的列（SDTM 极少用） |

> [!note] Define-XML 2.1 中不适用于 SDTM 的 `Not Available`
> 按 Define-XML v2.1 §4.3.2.1 组合规则，`Not Available` **不适用于标准 SDTM 数据集**（全空 `Exp` 或已收集但无数据的 `Perm` 变量应保留空列，在 `ItemRef` 上标记 `def:HasNoData="Yes"` 并在 `ItemDef` 挂接 `def:CommentOID` 说明原因）。另外在 XSD 语法层 `@Source` 属性本身为 optional，但 SDTM 提交规则要求除 `Predecessor` 外均填合法 `@Source`。 见 [Define 2.1 第 31 页](../../SDTMIG_v3.4_来源文件/CDISC_登录下载/Define-XML_v2.1.pdf#page=31)、[Define 2.1 第 73 页](../../SDTMIG_v3.4_来源文件/CDISC_登录下载/Define-XML_v2.1.pdf#page=73)、[Define 2.1 第 83 页](../../SDTMIG_v3.4_来源文件/CDISC_登录下载/Define-XML_v2.1.pdf#page=83)。

> [!warning] 混合 Origin 必须使用 VLM！（Section 4.1.8.2）
> - **`Origin = Derived`** 的含义是该列**所有行**均为派生；**`Origin = Collected`** 的含义是**所有行**均为采集。
> - 如果**同一列同时包含采集值与派生值**（最经典：`QS` 问卷的 `QSSTRESN` 中，单题是 `Collected`，总分是 `Derived`；或 `DM.AGE` 部分取 CRF、部分由出生日期算出），**必须在 Define-XML 的 `ValueLevel (VLM)` 中拆分声明各自的 Origin**！ 见 [IG 3.4 第 26 页](../../SDTMIG_v3.4_来源文件/CDISC_登录下载/SDTMIG_v3.4-FINAL_2022-07-21.pdf#page=26)、[Define 2.1 第 83 页](../../SDTMIG_v3.4_来源文件/CDISC_登录下载/Define-XML_v2.1.pdf#page=83)。

---

## 7. 自测题（点击展开答案）

> [!question]- 题 1：DM 域中 `SUBJID`、`SITEID`、`INVNAM`、`AGEU`、`RFSTDTC` 的官方 Role 分别是什么？
> `SUBJID` = **`Topic`**；`SITEID` = **`Record Qualifier`**；`INVNAM` = **`Synonym Qualifier`**；`AGEU` = **`Variable Qualifier`**；`RFSTDTC` = **`Record Qualifier`**（不是 Timing）。

> [!question]- 题 2：在 SDTMIG v3.4 中，哪两个暴露域变量的 Role 被改为了 `Record Qualifier`？`EG` 域中哪个变量升为了 `Identifier`？
> `EX`/`EC` 等干预类的 **`--DOSFRQ`** 和 **`--DOSRGM`** 改为 `Record Qualifier`；`EG` 域的 **`EGBEATNO`** 升为 `Identifier`。

> [!question]- 题 3：某 Perm 变量在 CRF 上收集了，但全研究 200 个受试者都没有值（全空），提交时该保留还是删除？
> **必须保留空列**，并在 Define-XML 中标注 `No Data Available`（Section 4.1.5）。只有“研究根本没收集该项”才可以删除。

> [!question]- 题 4：`EPOCH` 变量有没有域前缀（比如 `LBEPOCH`、`AEEPOCH`）？分别依据什么日期赋值？
> **没有域前缀**，所有域都叫 **`EPOCH`**。Findings 类按 **`--DTC`** 判定，Interventions 与 Events 类按 **`--STDTC`** 判定（Section 4.1.3.1）。

> [!question]- 题 5：筛选期（早于 `DM.RFSTDTC`）采集的空腹血糖，以及入组/签署知情前 5 年已确诊的高血压病史，它们的 `EPOCH` 分别填什么？
> 筛选期血糖属于受试者参与期，填 **`"SCREENING"`**；参与前已开始的高血压病史属于参加研究前，`EPOCH` **必须留空**（Section 4.1.3.1）。

> [!question]- 题 6：为什么 `QS` 问卷的 `QSSTRESN` 里既有单题得分（采集）又有总分（派生）时，不能简单在数据集级写 `Origin = Derived`？
> 因为 Section 4.1.8.2 规定 `Origin` 代表“该列全部行”。混合来源时必须在 **`ValueLevel`（VLM）** 中按 `QSTESTCD` 分别标注单题为 `Collected`、总分为 `Derived`。

> [!question]- 题 7：数据集里用了 `POOLID`，必须配套提交什么数据集？
> **`POOLDEF`**（Section 2.7）。

> [!question]- 题 8：Define-XML 里变量顺序和 `.xpt` 文件物理顺序不一致，P21 会放行吗？
> **不会**，违反 Section 4.1.4，必须保证 100% 一致。

---

## 相关笔记

- [[00_SDTM教程总索引]]
- [[03_域的分类与数据集结构]]
- [[05_变量命名与派生规则]]
- [[06_日期时间与ISO8601]]
- [[09_DefineXML与Pinnacle21]]
