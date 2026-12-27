---
title: DA 产品计数（Product Accountability）
tags:
  - SDTM
  - SDTMIG34
  - 发现类
  - DA
  - Spec参考
category: 发现类域
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
related:
  - "[[00_SDTM教程总索引]]"
  - "[[EX_暴露]]"
  - "[[EC_按收集方式记录的暴露]]"
  - "[[CM_合并用药]]"
  - "[[DM_人口学]]"
  - "[[DV_方案偏离]]"
  - "[[SUPP_补充限定]]"
  - "[[RELREC_记录关系]]"
created: 2026-12-06
updated: 2026-12-20
---

# DA 产品计数（Product Accountability）

> [!summary] 定位：写 DA Spec 的单点参考手册（无需再翻 IG 3.4）
> - DA 是研究产品的**“收发账本”**——记录产品从药房/中心移交给受试者及从受试者退回的数量核对（receipt、dispensing、return、packaging）；它回答“**产品去哪了**”，而不是“受试者实际摄入/接受了多少”。
> - **v3.4 重大修订**：域全名由 *Drug Accountability* **正式更名为 `Product Accountability`**，适用范围扩展至药物、营养品等研究产品（**明确排除医疗器械**，器械流转归 SDTMIG-MD 的 `DT` 域）；并**新增 `DALNKID`、`DALNKGRP`** 两个跨域链接变量，用于与 [[EX_暴露]] / [[EC_按收集方式记录的暴露]] 联动。
> - 本文档完整收录 **SDTMIG v3.4 Section 6.3.1（PDF 第 180–182 页）** 与 Appendix E（PDF 第 456 页）的全部元数据、**27 个标准变量逐字规范**、核心 CT 代码表摘要、**4 条 Assumptions**、**3 个官方案例**、**Spec/SAS 实战与 P21/cSDRG 对照**。
> - Excel 可直接复制粘贴的 Spec 模板：[DA_Variables_IG34.csv](../11_Spec模板库/DA_Variables_IG34.csv)（27 个标准变量，UTF-8 with BOM）。

分类：发现类域 ｜ 总索引：[[00_SDTM教程总索引]] ｜ 相关：[[EX_暴露]]、[[EC_按收集方式记录的暴露]]、[[CM_合并用药]]、[[DM_人口学]]、[[DV_方案偏离]]、[[SUPP_补充限定]]、[[RELREC_记录关系]]

---

## 1. DA 定位与边界（放什么 / 不放什么）

**核心判准**：凡是**受试者级、关于研究产品（药物/营养品等，不含器械）移交数量与包装核对**的发现，进 DA；凡是**实际给药/使用事件**，进干预类域。

| ✅ 放 DA | ❌ 不放 DA（应放哪里） |
|---|---|
| 研究药物、导入期药、救援药的发放量（`DISPAMT`）与回收量（`RETAMT`） | 受试者实际接受的剂量、途径、起止时间 → [[EX_暴露]] / [[EC_按收集方式记录的暴露]] |
| 只核对容器/药盒数量与随机化一致性（如 `1 CONTAINER`） | **医疗器械**的移交、追踪与处置 → SDTMIG-MD 的 **`DT`（Device Tracking and Disposition）** 域（DA Assumption 1a 明确排除！） |
| 营养品/配方奶等非药物研究产品的配制量（`PREPAMT`）与剩余量（`REMAMT`） | 合并用药/既往用药的医学事实、剂量与适应症 → [[CM_合并用药]] |
| 包装标签号、药盒号、容器号等可追溯信息（`DAREFID`、`DASPID`） | **依从性百分比（Compliance %）**等分析派生指标 → **ADaM**（如 `ADEX` / `ADDA`） |
| 计划计数但未完成（如受试者未带回药瓶）：`DASTAT = "NOT DONE"` + `DAREASND` | 依从性差/漏服等引发的方案偏离判定 → [[DV_方案偏离]] |
| | 药物浓度、药代参数 → [[PC_药代动力学浓度]] / [[PP_药代动力学参数]] |
| | 包装破损、药片受潮、温度偏离备注 → [[SUPP_补充限定]]（`SUPPDA`） |

> [!note] 零基础提示：DA 的 “D” 在 v3.4 已不再局限于 Drug
> 旧教程常称 DA 为“药物计数”，但 **SDTMIG v3.4 已正式更名为 `Product Accountability`（产品计数）**。它的缩写仍保持 `DA`，但范围涵盖药物、营养制剂等非器械研究产品。只要记住一条：**DA 管“收发账本”，EX/EC 管“实际给药”，DT 管“器械流转”，ADaM 管“依从性计算”**。

---

## 2. 数据集级元数据与物理结构（Datasets Spec 直接抄）

| 元数据属性 | 标准取值 | 备注 |
|---|---|---|
| Dataset Name | `DA` | 域缩写大写 |
| Filename | `da.xpt` | SAS Transport V5 文件名小写 |
| Dataset Label | `Product Accountability` | ⚠️ **v3.4 更名**（v3.3 为 *Drug Accountability*） |
| Class | `FINDINGS` | 发现类 |
| Structure | `One record per product accountability finding per subject` | 每个受试者每条产品计数发现一行 |
| Purpose | `Tabulation` | 制表数据集 |
| Repeating | `Yes` | 同一受试者可有多条记录 |
| IsReferenceData | `No` | 受试者级数据 |
| Primary Keys | `STUDYID`, `USUBJID`, `DATESTCD`, `DADTC` | 取自 IG 3.4 §3.2.1（业务唯一键常需辅以 `DACAT`/`DASCAT`/`DASPID`/`DAGRPID`） |
| 是否有 `--SEQ` | **有**，`DASEQ`（`Num`, `Req`） | 受试者内唯一 |
| 配套数据集 | `SUPPDA`（`suppda.xpt`） | 有补充限定词时生成（无则不交） |
| 标准变量总数 | **27 个** | **Req 6 / Exp 4 / Perm 17**；**Char 21 / Num 6**（`DASEQ`、`DASTRESN`、`VISITNUM`、`VISITDY`、`TAETORD`、`DADY` 为 Num） |
| 变量前缀 | `DA` | 除 `STUDYID`/`DOMAIN`/`USUBJID`/`VISIT*`/`TAETORD`/`EPOCH` 外 |

> [!tip] 典型数据量级与排序建议
> - 每个受试者、每种产品/容器、每次访视通常 1–2 行（发放一行、回收一行）；营养品按餐次记录时行数会显著增多。
> - 排序建议：`STUDYID, USUBJID, DADTC, VISITNUM, DAGRPID, DATESTCD, DASEQ`（确保 `DASEQ` 与阅读顺序一致）。

---

## 3. 27 个标准变量全量规范表（Variables Spec 直接抄）

### 3.1 功能分组速记导航（6 组共 27 个）

| 分组 | 回答的问题 | 包含变量 | 数量 |
|---|---|---|---|
| ① 标识与链接 | 谁的哪条账？对应哪条给药/包装？ | `STUDYID`、`DOMAIN`、`USUBJID`、`DASEQ`、`DAGRPID`、`DAREFID`、`DASPID`、`DALNKID`、`DALNKGRP` | 9 |
| ② 主题与同义 | 计数的是哪项指标？ | `DATESTCD`、`DATEST` | 2 |
| ③ 分组限定 | 属于哪类产品、哪个包装/瓶？ | `DACAT`、`DASCAT` | 2 |
| ④ 结果三件套与单位 | 原值/标准字符/标准数值及单位？ | `DAORRES`、`DAORRESU`、`DASTRESC`、`DASTRESN`、`DASTRESU` | 5 |
| ⑤ 完成状态 | 这次计数做了没？没做为啥？ | `DASTAT`、`DAREASND` | 2 |
| ⑥ 时间与访视 | 哪次访视、哪个阶段、哪天数的？ | `VISITNUM`、`VISIT`、`VISITDY`、`TAETORD`、`EPOCH`、`DADTC`、`DADY` | 7 |

### 3.2 官方物理顺序 27 变量逐字规范表

> 写 Excel Spec 想整列复制粘贴？直接打开：[DA_Variables_IG34.csv](../11_Spec模板库/DA_Variables_IG34.csv)（UTF-8 with BOM，Windows Excel 双击不乱码）。

| # | Variable Name | 官方 Variable Label | Type | CT / Codelist / Format¹ | Role | Core | Spec 常用 Origin | 中文释义与 CDISC Notes 细则 |
|---:|---|---|---|---|---|---|---|---|
| 1 | `STUDYID` | Study Identifier | Char | — | Identifier | **Req** | Protocol | 研究唯一编号；全库所有域一致。 |
| 2 | `DOMAIN` | Domain Abbreviation | Char | `DA` | Identifier | **Req** | Assigned | 两字符域缩写，固定填 `"DA"`。 |
| 3 | `USUBJID` | Unique Subject Identifier | Char | — | Identifier | **Req** | Derived | 跨该产品所有研究与申报唯一的受试者编号；须存在于 [[DM_人口学]]。 |
| 4 | `DASEQ` | Sequence Number | **Num** | — | Identifier | **Req** | Derived | 域内受试者级唯一序号，可为任意有效数字。 |
| 5 | `DAGRPID` | Group ID | Char | — | Identifier | Perm | Assigned / Derived | 把同一受试者在本域内的一组相关记录绑在一起（如同一瓶药的发放与回收，或同一餐的配制与剩余）。 |
| 6 | `DAREFID` | Reference ID | Char | — | Identifier | Perm | CRF / Assigned | 可选内部或外部标识，如包装码（瓶标、包装标签、药盒标签）。 |
| 7 | `DASPID` | Sponsor-Defined Identifier | Char | — | Identifier | Perm | CRF / Assigned | 申办方自定义参考号，如 CRF 预印行号、操作数据库编号或包装/容器号。 |
| 8 | `DALNKID` | Link ID | Char | — | Identifier | Perm | Assigned / Derived | **v3.4 新增**。跨域链接相关记录（**一对一或一对多**关系），如关联 `DA` 与 [[EX_暴露]]/[[EC_按收集方式记录的暴露]]。 |
| 9 | `DALNKGRP` | Link Group ID | Char | — | Identifier | Perm | Assigned / Derived | **v3.4 新增**。跨域分组链接相关记录（**通常为多对一**关系）。 |
| 10 | `DATESTCD` | Short Name of Accountability Assessment | Char | `(DATESTCD)` | **Topic** | **Req** | Assigned / CRF | 计数项目短名，≤8 字符、不能以数字开头、仅含字母/数字/下划线。例：`"DISPAMT"`、`"RETAMT"`。 |
| 11 | `DATEST` | Name of Accountability Assessment | Char | `(DATEST)` | **Synonym Qualifier** | **Req** | Assigned / CRF | 计数项目逐字名称，≤40 字符，与 `DATESTCD` 一一对应。例：`"Dispensed Amount"`、`"Returned Amount"`。 |
| 12 | `DACAT` | Category | Char | `*` | Grouping Qualifier | Perm | Assigned / CRF | 定义主题变量所属大类（区分产品组）。例：`"STUDY MEDICATION"`、`"RESCUE MEDICATION"`。 |
| 13 | `DASCAT` | Subcategory | Char | `*` | Grouping Qualifier | Perm | Assigned / CRF | `DACAT` 下的进一步分类（如瓶号、产品子类别）。 |
| 14 | `DAORRES` | Result or Finding in Original Units | Char | — | Result Qualifier | Exp | CRF | 原始接收/收集的计数结果（字符型）。有效计数 `0` 须填 `"0"`。 |
| 15 | `DAORRESU` | Original Units | Char | `(UNIT)` | **Variable Qualifier** | Perm | CRF | `DAORRES` 的原始单位（如 `TABLET`、`CONTAINER`、`mL`）。 |
| 16 | `DASTRESC` | Result or Finding in Standard Format | Char | — | Result Qualifier | Exp | Derived | 由 `DAORRES` 复制或换算的标准格式/标准单位字符结果；数值结果也必须同时写入 `DASTRESC`。 |
| 17 | `DASTRESN` | Numeric Result/Finding in Standard Units | **Num** | — | Result Qualifier | Perm | Derived | 由 `DASTRESC` 转为数值的标准格式结果；仅用于连续或数值型结果。 |
| 18 | `DASTRESU` | Standard Units | Char | `(UNIT)` | **Variable Qualifier** | Perm | Derived / Assigned | `DASTRESC` 与 `DASTRESN` 使用的标准单位。 |
| 19 | `DASTAT` | Completion Status | Char | `(ND)` | Record Qualifier | Perm | CRF / Derived | 标识计数评估未完成；仅允许空值或 `"NOT DONE"`。 |
| 20 | `DAREASND` | Reason Not Done | Char | — | Record Qualifier | Perm | CRF | 未完成原因；仅在 `DASTAT = "NOT DONE"` 时填写。 |
| 21 | `VISITNUM` | Visit Number | **Num** | — | **Timing** | Exp | Assigned / CRF | 临床访视编号（`VISIT` 的数值版，用于排序）。 |
| 22 | `VISIT` | Visit Name | Char | — | **Timing** | Perm | Assigned / CRF | 方案定义的临床访视名称，可与 `VISITNUM`/`VISITDY` 并用。 |
| 23 | `VISITDY` | Planned Study Day of Visit | **Num** | — | **Timing** | Perm | Protocol / Derived | 基于 [[DM_人口学]] `RFSTDTC` 的计划访视研究日。 |
| 24 | `TAETORD` | Planned Order of Element within Arm | **Num** | — | **Timing** | Perm | Derived | 评估所在 Element 在臂内的计划顺序（见 [[TA_试验臂]]）。 |
| 25 | `EPOCH` | Epoch | Char | `(EPOCH)` | **Timing** | Perm | Derived | 观察开始日期时间（无则取收集日期时间）所属试验阶段。 |
| 26 | `DADTC` | Date/Time of Collection | Char | `ISO 8601 datetime or interval` | **Timing** | Exp | CRF | 产品计数评估日期时间（ISO 8601 字符格式）。 |
| 27 | `DADY` | Study Day of Visit/Collection/Exam | **Num** | — | **Timing** | Perm | Derived | 计数评估研究日（整数，相对 `DM.RFSTDTC`，无第 0 天）。 |

> **IG 原文表注说明**：¹ `*` 表示可能受控术语约束；`(CODELIST)` 表示绑定 CDISC/NCI 官方代码表；`ISO 8601 datetime or interval` 为 v3.4 细化后的日期格式标注。

---

## 4. 固定受控术语（CT）与代码表摘要

> [!important] 写 Spec 的 CT 提醒
> - `DA` 绑定的 `(UNIT)` 是**严格大小写敏感**的混合大小写代码表（如 `mL` 绝不可大写为 `ML`）。
> - `DATESTCD`/`DATEST` 为 **Extensible = Yes**：标准项目优先选用 NCI 官方 Submission Value，自定义扩展须写入 Define-XML 并避免与官方词语义重叠。

| # | Codelist Name | NCI Code | Extensible | 对应 DA 变量 | 高频 Submission Value | Decode / 含义 | 硬约束与避坑 |
|---:|---|---|---|---|---|---|---|
| 1 | `DOMAIN` | `C66734` | Yes | `DOMAIN` | `DA` | Product Accountability | 本域固定值 `DA` |
| 2 | `DATESTCD` | `C78732` | **Yes** | `DATESTCD` | `DISPAMT`（`C78721`） | Dispensed Amount / 发放量 | ≤8 字符；旧项目曾见非标 `DISAMT`，须统一用 `DISPAMT` |
| | | | | | `RETAMT`（`C78722`） | Returned Amount / 回收量 | 与 `DISPAMT` 最常成对出现 |
| | | | | | `PREPAMT`（`C170562`） | Prepared Amount / 配制量 | 营养品/液剂场景（v3.4 Example 3） |
| | | | | | `REMAMT`（`C170563`） | Remaining Amount / 剩余量 | 营养品/液剂场景（v3.4 Example 3） |
| 3 | `DATEST` | `C78731` | **Yes** | `DATEST` | `Dispensed Amount` | 发放量 | 与 `DATESTCD` 一一对应，≤40 字符 |
| | | | | | `Returned Amount` | 回收量 | 注意 IG 大小写 |
| | | | | | `Prepared Amount` | 配制量 | 营养品示例 |
| | | | | | `Remaining Amount` | 剩余量 | 营养品示例 |
| 4 | `UNIT` | `C71620` | **Yes** | `DAORRESU` / `DASTRESU` | `TABLET`、`CAPSULE`、`CONTAINER`、`VIAL`、`mL` | 片、胶囊、容器、瓶、毫升 | **大小写敏感**！勿把 `mL` 写成 `ML`，勿用复数 `TABLETS` |
| 5 | `ND` | `C66789` | **No** | `DASTAT` | `NOT DONE` | Not Done / 未完成 | 仅允许 `NOT DONE` 或空值 |
| 6 | `EPOCH` | `C99079` | **Yes** | `EPOCH` | `SCREENING`、`RUN-IN`、`TREATMENT`、`FOLLOW-UP` | 试验阶段 | 须与 `TA`/`SE` 口径一致 |

> [!tip] 实际项目锁定 CT 版本核查
> 其他扩展计数词（如 *Unused Amount*、*Destroyed Amount*、*Lost Amount* 等）是否已收入当期 CT，须以项目锁定的 CDISC SDTM CT Excel `DATESTCD`/`DATEST` 页签为准。

---

## 5. IG 3.4 官方 4 条 Assumptions 逐条精讲（PDF p.181）

| 编号 | 主题 | 官方规则核心内容与 Spec 落地要求 |
|---|---|---|
| **1** | 域范围总述 | 记录移交给受试者或从受试者移交回来的研究产品数量（*amount of study product transferred to or from the study subject*）。 |
| **1a** | **明确排除器械** | **器械的移交不放在 DA**，而应放在 **Device Tracking and Disposition (`DT`)** 域（参见 *SDTMIG for Medical Devices*）。 |
| **1b** | 药物常用 test | 对于药物（drugs），移交通常用 `"Dispensed Amount"`（`DISPAMT`）与 `"Returned Amount"`（`RETAMT`）记录。 |
| **1c** | 非药物产品 test | 其他产品的术语可能不同；例如营养品（nutrition）可能用 `"Prepared Amount"` 和 `"Unused Amount"`。 |
| **2** | `DACAT` 区分产品组 | `DACAT` 可用于区分不同类别产品的移交（如救援药 *rescue medications* vs. 研究药 *investigational medications*）。 |
| **3** | 标签信息双通道 | `DAREFID` 和 `DASPID` **两者都可用于捕获标签信息**（如瓶标、包装标签、药盒号）；项目内须统一约定各自含义并写入 Define-XML。 |
| **4** | 一般不使用的限定词 | `--MODIFY`, `--POS`, `--BODSYS`, `--ORNRLO`, `--ORNRHI`, `--STNRLO`, `--STNRHI`, `--STNRC`, `--NRIND`, `--RESCAT`, `--XFN`, `--NAM`, `--LOINC`, `--SPEC`, `--SPCCND`, `--METHOD`, `--BLFL`, `--FAST`, `--DRVRL`*, `--TOX`, `--TOXGR`, `--SEV`。 |

> [!warning] IG 3.4 原文两处细节勘误提醒
> 1. **Assumption 1c vs Example 3（p.181–182）**：Assumption 1c 文字举例写的是 `"Unused Amount"`，但紧随其后的 **Example 3** 实际使用的是 **`REMAMT` / `Remaining Amount`**（官方 CT `C170563`）。实际项目务必以锁定 CT 词表为准。
> 2. **Assumption 4（p.181）**：原文将 `--DRVFL`（Derived Flag）误拼印为 `--DRVRL`。标准变量名应为 `--DRVFL`。

---

## 6. 核心难点深度剖析

### 6.1 识别与链接键四兄弟：`DAGRPID` / `DAREFID` / `DASPID` / `DALNKID` & `DALNKGRP`

| 变量 | 作用范围 | 典型用途 | IG 关系基数 | 严禁误用 |
|---|---|---|---|---|
| `DAGRPID` | **仅 DA 域内** | 绑定同一瓶药的发放与回收，或同一餐营养品的配制与剩余（见 Ex3） | 域内分组 | 当作跨域链接键 |
| `DAREFID` | 追溯/包装号 | 药盒号、瓶标号、外部物流参考号（常与 `EXREFID` 同口径） | 标签标识 | 替代 `DALNKID` |
| `DASPID` | 申办方自定义号 | CRF 行号、容器 ID（Ex2）、药房系统编号（常与 `EXSPID` 同口径） | 行/容器标识 | 未约定口径前后混填 |
| **`DALNKID`** | **跨域（v3.4 新增）** | 将 DA 记录与 [[EX_暴露]] / [[EC_按收集方式记录的暴露]] 精确关联 | **一对一或一对多** | 与 `DAREFID` 混填且两侧不一致 |
| **`DALNKGRP`** | **跨域（v3.4 新增）** | 将一组 DA 记录与另一域的记录/给药周期关联 | **通常为多对一** | 只在 DA 填而不配合 `RELREC`/目标域 |

### 6.2 `DA` 与 `EX` / `EC` / ADaM 依从性的职责边界

```text
药房/中心发放与回收 (DA)        受试者实际给药 (EC / EX)         分析数据集 (ADaM)
  • DISPAMT = 30 TABLET   ──┐     • EXSTDTC ~ EXENDTC              • 用药依从性 % =
  • RETAMT  = 5  TABLET     ├──── • EXDOSE / EXDOSFRQ              •   实际服药量 / 计划服药量
  • DASPID  = A375827       │     • EXSPID / EXREFID               •   (DISPAMT - RETAMT) / Planned
  • DALNKID / DALNKGRP   ───┘     • EXLNKID / EXLNKGRP             • 低依从性旗标 (COMPFL)
```

- **绝对不要把依从性百分比（如 `83.3%`）硬塞进 `DA`**：依从性属于分析派生指标，应在 **ADaM**（如 `ADEX` / `ADDA`）中结合 `DA`（`DISPAMT`/`RETAMT` 及 `DASPID`/`DALNKID`）、`EX`（`EXSPID`/`EXSTDTC`/`EXENDTC`）与方案计划用量计算。
- **若 CRF 同时用 `EXSPID` 与 `DASPID` 追踪同一药盒/药瓶**：在 Spec `Methods` 与 Define-XML 中明确说明二者映射规则，或在 `v3.4` 中优先配合 `DALNKID`/`DALNKGRP` + [[RELREC_记录关系]] 显式建联。
- **结果 `0` vs 缺失**：回收 0 片（受试者全部服完）必须填 `DAORRES="0"`, `DASTRESC="0"`, `DASTRESN=0`；受试者忘记带回药瓶导致没法数，应填 `DASTAT="NOT DONE"`, `DAREASND="SUBJECT DID NOT RETURN BOTTLE"`，结果类变量全空。

---

## 7. IG 3.4 官方 3 个 Examples 全量精编（PDF p.182）

### Example 1：研究药（2 瓶）+ 救援药按片计数

`da.xpt`（展示 `EPOCH`、`DAREFID`、`DASPID` 与 `0` 值回收）

| Row | STUDYID | DOMAIN | USUBJID | DASEQ | DAREFID | DASPID | DATESTCD | DATEST | DACAT | DASCAT | DAORRES | DAORRESU | DASTRESC | DASTRESN | DASTRESU | VISITNUM | EPOCH | DADTC |
|---:|---|---|---|---:|---|---|---|---|---|---|---|---|---:|---|---:|---|---|---|
| 1 | ABC | DA | ABC-01001 | 1 | XBYCC-E990A | A375827 | DISPAMT | Dispensed Amount | Study Medication | Bottle A | 30 | TABLET | 30 | 30 | TABLET | 1 | Study Med Period 1 | 2004-06-15 |
| 2 | ABC | DA | ABC-01001 | 2 | XBYCC-E990A | A375827 | RETAMT | Returned Amount | Study Medication | Bottle A | 5 | TABLET | 5 | 5 | TABLET | 2 | Study Med Period 1 | 2004-07-15 |
| 3 | ABC | DA | ABC-01001 | 3 | XBYCC-E990B | A227588 | DISPAMT | Dispensed Amount | Study Medication | Bottle B | 15 | TABLET | 15 | 15 | TABLET | 1 | Study Med Period 1 | 2004-06-15 |
| 4 | ABC | DA | ABC-01001 | 4 | XBYCC-E990B | A227588 | RETAMT | Returned Amount | Study Medication | Bottle B | 0 | TABLET | 0 | 0 | TABLET | 2 | Study Med Period 1 | 2004-07-15 |
| 5 | ABC | DA | ABC-01001 | 5 | | | DISPAMT | Dispensed Amount | Rescue Medication | | 10 | TABLET | 10 | 10 | TABLET | 1 | Study Med Period 1 | 2004-06-15 |
| 6 | ABC | DA | ABC-01001 | 6 | | | RETAMT | Returned Amount | Rescue Medication | | 10 | TABLET | 10 | 10 | TABLET | 2 | Study Med Period 1 | 2004-07-15 |

### Example 2：仅按容器核对发放（不追踪回收）

`da.xpt`（用 `DASPID` 记录容器编号，验证与随机分配一致）

| Row | STUDYID | DOMAIN | USUBJID | DASEQ | DASPID | DATESTCD | DATEST | DACAT | DASCAT | DAORRES | DAORRESU | DASTRESC | DASTRESN | DASTRESU | VISITNUM | DADTC |
|---:|---|---|---|---:|---|---|---|---|---|---|---|---|---:|---|---:|---|
| 1 | ABC | DA | ABC-01001 | 1 | AB001 | DISPAMT | Dispensed Amount | Study Medication | Drug A | 1 | CONTAINER | 1 | 1 | CONTAINER | 1 | 2004-06-15 |
| 2 | ABC | DA | ABC-01001 | 2 | AB002 | DISPAMT | Dispensed Amount | Study Medication | Drug B | 1 | CONTAINER | 1 | 1 | CONTAINER | 1 | 2004-06-15 |

### Example 3（v3.4 新增）：营养研究配方奶配制量与剩余量

`da.xpt`（用 `DAGRPID` 配对同一餐，`DASPID` 标识容器；注意单位 `mL` 保留标准混合大小写）

| Row | STUDYID | DOMAIN | USUBJID | DASEQ | DAGRPID | DASPID | DATESTCD | DATEST | DACAT | DAORRES | DAORRESU | DASTRESC | DASTRESN | DASTRESU | DADTC | DADY |
|---:|---|---|---|---:|---|---|---|---|---|---|---|---|---:|---|---|---:|
| 1 | ABC | DA | 101 | 1 | 1 | 1 | PREPAMT | Prepared Amount | Study Product | 100 | mL | 100 | 100 | mL | 2017-05-19 | 1 |
| 2 | ABC | DA | 101 | 2 | 1 | 1 | REMAMT | Remaining Amount | Study Product | 15 | mL | 15 | 15 | mL | 2017-05-19 | 1 |
| 3 | ABC | DA | 101 | 3 | 2 | 2 | PREPAMT | Prepared Amount | Study Product | 100 | mL | 100 | 100 | mL | 2017-05-19 | 1 |
| 4 | ABC | DA | 101 | 4 | 2 | 2 | REMAMT | Remaining Amount | Study Product | 25 | mL | 25 | 25 | mL | 2017-05-19 | 1 |
| 5 | ABC | DA | 101 | 5 | 3 | 1 | PREPAMT | Prepared Amount | Study Product | 100 | mL | 100 | 100 | mL | 2017-05-20 | 2 |
| 6 | ABC | DA | 101 | 6 | 3 | 1 | REMAMT | Remaining Amount | Study Product | 10 | mL | 10 | 10 | mL | 2017-05-20 | 2 |

> [!tip] 关于 `DALNKID` / `DALNKGRP` 的实战用法补充
> 官方 3 个 Example 未直接演示 `DALNKID`/`DALNKGRP`。若项目需要将“第 1 次发放（`DISPAMT`）”关联到对应给药期的 `EX`/`EC` 记录，可令 `DA.DALNKID = "DA-EX-001"`、`EX.EXLNKID = "DA-EX-001"`（一对一/一对多），或将多条发放/回收记录共用 `DA.DALNKGRP = "PERIOD1"` 对应 `EX.EXLNKGRP = "PERIOD1"`，并配合 [[RELREC_记录关系]] 声明数据集级或记录级链接。

---

## 8. Spec 撰写与 SAS 编程派生实战手册

### 8.1 编写 DA Spec 的 5 张表必检清单

| Spec 工作表 | 必检项 |
|---|---|
| **`Datasets`** | Label = **`Product Accountability`**（勿写旧名 *Drug Accountability*）；Class = `FINDINGS`；Structure = `One record per product accountability finding per subject`；Keys = `STUDYID, USUBJID, DATESTCD, DADTC`。 |
| **`Variables`** | 27 列物理顺序对齐（含 `DALNKID`、`DALNKGRP`）；Num 仅 6 个（`DASEQ`/`DASTRESN`/`VISITNUM`/`VISITDY`/`TAETORD`/`DADY`），其余 21 个为 Char（含 `DAORRES`、`DASTRESC`）。 |
| **`Methods`** | 写明 `DAREFID`/`DASPID` 各自含义、`DALNKID`/`DALNKGRP` 链接语义（若启用）、`0` vs `NOT DONE` 处理规则、`DADY` 公式与部分日期规则。 |
| **`CodeLists`** | `DATESTCD`(`C78732`)、`DATEST`(`C78731`)、`UNIT`(`C71620`，保留混合大小写)、`ND`(`C66789`)、`EPOCH`(`C99079`)。 |
| **`ValueLevel`** | 按 `DATESTCD` 定义各计项的数据类型、预期单位（如 `TABLET` / `mL`）及 Origin。 |

### 8.2 SAS 派生核心模板（中文注释）

```sas
/* DA 产品计数核心派生示例：结果三件套、NOT DONE 互斥保护、研究日与排序编号 */
data da_prep;
    length studyid $20 domain $2 usubjid $40 dagrpid darefid daspid dalnkid dalnkgrp $40
           datestcd $8 datest $40 dacat dascat $40
           daorres dastresc $40 daorresu dastresu $20
           dastat $8 dareasnd $200 epoch $40 dadtc $40;
    set raw_da;

    domain = 'DA';

    /* 1. 处理未完成状态与结果三件套互斥规则 */
    if upcase(strip(notdone_fl)) = 'Y' then do;
        dastat   = 'NOT DONE';
        dareasnd = strip(reasnd_raw);
        call missing(daorres, daorresu, dastresc, dastresn, dastresu);
    end;
    else do;
        call missing(dastat, dareasnd);
        /* 保留有效 0 值，仅用 missing() 判断是否真正为空 */
        if not missing(amt_raw) then daorres = strip(put(amt_raw, best32.));
        daorresu = strip(unit_ct); /* 保持 CT 原始大小写，例如 mL、TABLET */
        dastresc = daorres;
        /* 仅当 DASTRESC 为纯合法数值时转为 DASTRESN */
        if not missing(dastresc) and prxmatch('/^-?\d+(\.\d+)?$/', strip(dastresc)) then
            dastresn = input(dastresc, best32.);
        else call missing(dastresn); /* 源表可能已带同名旧值。原始字符结果保留。 */
        dastresu = daorresu;
    end;

    /* 2. 计算研究日 DADY（无第 0 天；仅完整 YYYY-MM-DD 日期计算） */
    if index(strip(dadtc), '/') = 0 and prxmatch('/^\d{4}-\d{2}-\d{2}(T\d{2}(:\d{2}(:\d{2}(\.\d+)?)?)?(Z|[+-]\d{2}:\d{2})?)?$/', strip(dadtc)) and index(strip(rfstdtc), '/') = 0 and prxmatch('/^\d{4}-\d{2}-\d{2}(T\d{2}(:\d{2}(:\d{2}(\.\d+)?)?)?(Z|[+-]\d{2}:\d{2})?)?$/', strip(rfstdtc)) then do;
        _dadt = input(substr(strip(dadtc), 1, 10), ?? yymmdd10.);
        _rfdt = input(substr(strip(rfstdtc), 1, 10), ?? yymmdd10.);
        if not missing(_dadt) and not missing(_rfdt) then
            dady = _dadt - _rfdt + (_dadt >= _rfdt);
    end;
run;

/* 3. 固定排序后生成受试者内唯一 DASEQ */
proc sort data=da_prep;
    by studyid usubjid dadtc visitnum dagrpid datestcd daspid;
run;

data da;
    set da_prep;
    by studyid usubjid;
    if first.usubjid then daseq = 0;
    daseq + 1;
run;
```

`amt_raw` 为数值来源。若输入含限定符结果，本例假设原文已存入 `DAORRES`。`DASTRESN` 仅由纯数字结果生成。提交前按研究阶段核对 `EPOCH`，并依据最终数据确定列宽。

---

## 9. 与其他域的跨表一致性勾稽矩阵

| 关联域 | 关键勾稽规则（QC 必查） |
|---|---|
| [[DM_人口学]] | `DA.USUBJID` ⊆ `DM.USUBJID`；`DADY` 严格基于 `DM.RFSTDTC` 计算；核对发放产品类别与分配臂（`ARMCD`/`ACTARMCD`）无逻辑矛盾。 |
| [[EX_暴露]] / [[EC_按收集方式记录的暴露]] | 发放时间通常早于或等于首次实际给药日；`DAREFID`/`DASPID` 与 `EXREFID`/`EXSPID`（或 `EC*`）若共用编号须口径一致；启用 `DALNKID`/`DALNKGRP` 时链接双方取值须逐字匹配。 |
| [[CM_合并用药]] | 救援药若同时记录于 `DA` 与 `CM`，数量进 `DA`、用药起止与医学原因进 `CM`，药名/阶段逻辑自洽。 |
| [[SV_受试者访视]] / [[TV_试验访视]] | `VISITNUM`/`VISIT`/`VISITDY` 与 `SV`/`TV` 一致；非计划访视按项目 SOP 编号。 |
| [[SE_受试者元素]] / [[TA_试验臂]] | 若填入 `EPOCH`/`TAETORD`，须与 `SE` 实际阶段及 `TA` 计划顺序一致。 |
| [[DV_方案偏离]] | 漏返药/严重低依从构成方案偏离时，偏离记录进 `DV`，`DA` 仅提供客观数量。 |
| [[SUPP_补充限定]] / [[RELREC_记录关系]] | 非标备注放 `SUPPDA`；复杂多对多跨表关系（如与 `EX`/`EC`/`CM`）用 `RELREC` 声明。 |
| ADaM（如 `ADEX`/`ADDA`） | 依从性计算公式以 `DA` 的 `DISPAMT`/`RETAMT`（或 `PREPAMT`/`REMAMT`）为源，核查 `DISPAMT >= RETAMT`（异常超返需查明原因并在 cSDRG 说明）。 |

---

## 10. 常见错误清单 + Pinnacle 21 核查对照与 cSDRG 解释模板

| 典型问题 / P21 提示方向 | 常见触发原因 | 真错？ / 处理方案与 cSDRG 话术 |
|---|---|---|
| **Dataset Label 仍写 `Drug Accountability`** | 沿用 v3.3 旧模板 | **真错，必改**。v3.4 官方 Label 为 `Product Accountability`。 |
| **`DAORRES` 存为数值型或 `0` 被误置空** | 直接映射原始数值或用 `if amt` 判断真假 | **真错，必改**。`DAORRES` 必须为 `Char`；计数为 0 须存 `"0"`。 |
| **`UNIT` 大小写错误（如 `ML` 替代 `mL`、`TABLETS` 替代 `TABLET`）** | 统一 `upcase()` 了混合大小写 CT | **真错，必改**。`(UNIT)`（`C71620`）大小写敏感，保留 CT 原貌。 |
| **`DATESTCD` 使用非标 `DISAMT` 或超出 8 字符** | 沿用早期旧示例或自造缩写 | **真错，必改**。使用 `C78732` 官方 Submission Value（`DISPAMT`/`RETAMT` 等）。 |
| **`DASTAT = "NOT DONE"` 同时有 `DAORRES` 或空 `DAREASND`** | 未做互斥清空处理 | **真错，必改**。`NOT DONE` 时清空结果/单位并填 `DAREASND`。 |
| **`DALNKID`/`DALNKGRP` 与 `EX`/`EC` 失配，或误放容器号** | 把 `DAGRPID`/`DAREFID` 逻辑混用到 `DALNK*` | **真错，必改**。确认链接双方 `--LNKID`/`--LNKGRP` 精确一致并在 Define 说明语义。 |
| **器械移交数据放进 `DA`** | 未区分药物/产品与医疗器械 | **真错，必改**。器械移交须放 SDTMIG-MD 的 `DT` 域（Assumption 1a）。 |
| **Primary Key 重复警告（如同日同 `DATESTCD` 多瓶发放）** | 同一受试者同日发放 Bottle A 与 Bottle B（均 `DISPAMT`） | **常见合理警告**。§3.2.1 官方默认键未含 `DASPID`/`DASCAT`/`DAGRPID`，可在 cSDRG 说明：*"Multiple records exist per STUDYID/USUBJID/DATESTCD/DADTC due to multiple containers dispensed on the same date, uniquely identified by DASPID/DASCAT and DASEQ."* |
| **依从性异常（`RETAMT > DISPAMT`）** | 原始录入串瓶或补发未登记 | **数据质疑核查**。回查 DM/药房原始记录；若为确认事实则在 cSDRG 说明。 |

---

## 11. SDTMIG v3.4 vs v3.3 完整差异清单（含 Appendix E p.456）

| 变更项 | SDTMIG v3.3 | SDTMIG v3.4 | Spec 升级动作 |
|---|---|---|---|
| **域名称与定义** | *Drug Accountability*（仅聚焦药物） | **`Product Accountability`**（范围扩至药物、营养品等） | 更新 `Datasets` 表 Label 与 Define-XML 描述。 |
| **范围排除器械** | 未明确写出排除条款 | **Assumption 1a 明确排除医疗器械**（器械归 SDTMIG-MD 的 `DT` 域） | 核查项目中是否混入器械发放数据。 |
| **新增标准变量** | 25 个变量 | 新增 **`DALNKID`**、**`DALNKGRP`**（Identifier, Perm），共 **27 个** | 若需与 `EX`/`EC` 联动则纳入 Spec 与 Define-XML。 |
| **Assumptions & Examples** | 仅 Ex1/Ex2（药物片剂与容器） | 扩写 Assumption 1b/1c，新增 **Example 3（营养品配方奶 `PREPAMT`/`REMAMT`）** | 更新 CT 核查（`PREPAMT`/`REMAMT`）与单位大小写检查（`mL`）。 |
| **ISO 8601 格式标注** | 笼统写 `ISO 8601` | 细化为 `ISO 8601 datetime or interval` | 同步更新 Variables Spec 与 Define-XML。 |

---

## 12. 原文页码速查与进阶自测题

### 12.1 原文页码速查（`SDTMIG_v3.4.pdf`）

| 内容 | PDF 页码 |
|---|---|
| §3.2.1 `DA` Dataset-level Metadata（Primary Keys） | 18 |
| §6.3.1 `DA` 概述与 27 变量 Specification 表 | 180–181 |
| `DA` Assumptions 1–4（含 1a 排除器械、1b/1c 药物/营养品、勘误 `--DRVRL`） | 181 |
| `DA` Examples 1–3（研究药+救援药、容器核对、营养品配方奶） | 182 |
| Appendix E（v3.4 相对 v3.3 DA 修订历史） | 456 |

### 12.2 进阶自测题（7 题，点击展开答案）

> [!question]- 题 1：SDTMIG v3.4 把 DA 的英文全称改成了什么？为什么改？医疗器械发放能进 DA 吗？
> 从 *Drug Accountability* 改为 **`Product Accountability`**，以涵盖药物之外的研究产品（如营养品/配方奶，见 Example 3）。**不能放医疗器械**——Assumption 1a 明确规定器械移交应使用 SDTMIG-MD 的 **`DT`** 域。

> [!question]- 题 2：v3.4 在 DA 新增了哪两个变量？它们和 `DAGRPID`、`DAREFID` 有什么本质区别？
> 新增 **`DALNKID`** 和 **`DALNKGRP`**（均为 Identifier、Perm）。`DAGRPID` 只在 **DA 域内部**编组（如绑定同一瓶药发放与回收）；`DAREFID`/`DASPID` 用于包装/标签/CRF 行追溯；而 `DALNKID`（一对一或一对多）与 `DALNKGRP`（通常多对一）专门用于**跨域**记录级关联（如 `DA` ↔ `EX`/`EC`）。

> [!question]- 题 3：受试者把药片全部吃光、空瓶退回，回收量 `RETAMT` 应该留空还是填 0？如果受试者根本没带回药瓶呢？
> 全部吃光空瓶退回：是有效观测结果，必须填 **`DAORRES="0"`、`DASTRESC="0"`、`DASTRESN=0`**。没带回药瓶无法盘点：应填 **`DASTAT="NOT DONE"`、`DAREASND="SUBJECT DID NOT RETURN BOTTLE"`**，同时结果与单位变量全部留空。

> [!question]- 题 4：计算药物依从性百分比（如 `86.7%`）应该放在 `DA` 里吗？为什么？
> **不应该。** `DA` 只存储移交与盘点的原始事实（如 `DISPAMT`、`RETAMT`），依从性百分比需结合实际/计划剂量计算，属于分析派生指标，应放在 **ADaM** 数据集（如 `ADEX`/`ADDA`）中。

> [!question]- 题 5：在 DA Example 3 中，营养品体积单位写的是 `mL`。如果在 SAS 中把所有字符值都执行了 `upcase()` 会有什么后果？
> 会把 `mL` 错改成 `ML`。而 `(UNIT)`（`C71620`）是**严格大小写敏感**的代码表，`"ML"` 不匹配标准 Submission Value `"mL"`，将触发 P21 受控术语校验错误（甚至产生量纲歧义）。

> [!question]- 题 6：为什么 `DA` 的 `STUDYID+USUBJID+DATESTCD+DADTC` 在实际项目中可能不是绝对唯一的？触发 P21 重复键警告怎么处理？
> 同一受试者完全可能在同一天发放两瓶不同的药（如 Bottle A 和 Bottle B，都是 `DATESTCD="DISPAMT"`、同一 `DADTC`）。此时可用 `DASPID`/`DASCAT`/`DAGRPID` 与 `DASEQ` 唯一区分，并在 **cSDRG** 中说明这是合法业务场景。

> [!question]- 题 7：在 DA 的官方规范中，`DAORRES` 和 `DASTRESC` 的数据类型和 Core 属性分别是什么？
> 两者都是 **`Char`**、**`Exp`**。即使计数值是纯数字，也必须先以字符形式存入 `DAORRES` 与 `DASTRESC`，再将纯数值结果同步转换为数值型放入 `DASTRESN`（`Num`、`Perm`）。

---

## 相关笔记

- [[00_SDTM教程总索引]]
- [[03_域的分类与数据集结构]]
- [[04_变量角色与Core属性]]
- [[05_变量命名与派生规则]]
- [[06_日期时间与ISO8601]]
- [[07_受控术语与编码]]
- [[EX_暴露]]
- [[EC_按收集方式记录的暴露]]
- [[CM_合并用药]]
- [[PR_操作与程序]]
- [[DV_方案偏离]]
- [[DM_人口学]]
- [[SV_受试者访视]]
- [[SE_受试者元素]]
- [[TA_试验臂]]
- [[SUPP_补充限定]]
- [[RELREC_记录关系]]
- [[09_DefineXML与Pinnacle21]]
- [[10_版本差异_v3.3与v3.4]]
