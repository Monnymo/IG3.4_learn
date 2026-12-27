---
title: SV 受试者访视（Subject Visits）
tags:
  - SDTM
  - SDTMIG34
  - 特殊用途域
  - SV
  - Spec参考
category: 特殊用途域
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
related:
  - "[[00_SDTM教程总索引]]"
  - "[[CT_通用_基础受控术语]]"
  - "[[DM_人口学]]"
  - "[[SE_受试者元素]]"
  - "[[TV_试验访视]]"
  - "[[DS_处置]]"
  - "[[EX_暴露]]"
  - "[[LB_实验室检查]]"
  - "[[VS_生命体征]]"
  - "[[EG_心电图检查]]"
  - "[[CO_评论]]"
  - "[[SUPP_补充限定]]"
  - "[[RELREC_记录关系]]"
created: 2026-12-06
updated: 2026-12-20
---

# SV 受试者访视（Subject Visits）

> [!summary] 定位：写 SV Spec 的单点参考手册（无需再翻 IG 3.4）
> - **v3.4 重大扩展**：SV 在 SDTMIG v3.4 中**同时承载每个受试者的实际访视与计划访视（含未发生的计划访视）**，以及**方案中未正式命名为“访视”但收集了数据的受试者接触**（如电话/视频随访、临时安全性评估等）。
> - 本文档完整收录 **SDTMIG v3.4 Section 5.5（PDF 第 86–91 页）** 及 Appendix E（p.455）的全部元数据、**16 个标准变量逐字规范**、**3 个官方 CT 绑定与 `CNTMODE`（`C171445`）2026-09-25 版的 9 个预置值**、**16 条 Assumptions**、**官方 Example 1 全量三表（`TV` 8 行 + `DS` 6 行 + `SV` 15 行）**、**Spec/SAS 派生实战与 P21 核查对照**。
> - **v3.4 新增 5 变量**：`SVPRESP`、`SVOCCUR`、`SVREASOC`、`SVCNTMOD`、`SVEPCHGI`；同时 `SVUPDES` Role 变为 **`Record Qualifier`**。
> - Excel 可直接复制粘贴的 Spec 模板：[SV_Variables_IG34.csv](../11_Spec模板库/SV_Variables_IG34.csv)（16 标准变量 + 9 允许/谨慎追加变量）｜ [SV_CodeLists_IG34.csv](../11_Spec模板库/SV_CodeLists_IG34.csv)（`DOMAIN`、`NY`、`CNTMODE` 的 9 个预置值（2026-09-25 版）与 `SVREASOC` 示例约束）。

分类：特殊用途域 ｜ 总索引：[[00_SDTM教程总索引]] ｜ 配套码表：[[CT_通用_基础受控术语]] ｜ 相关：[[TV_试验访视]]、[[DM_人口学]]、[[SE_受试者元素]]、[[DS_处置]]、[[10_版本差异_v3.3与v3.4]]

---

## 1. SV 定位与边界（放什么 / 不放什么）

**核心判准**：SV 回答两组问题——**“这个受试者实际经历了哪些临床接触，每次从哪天到哪天、通过什么方式接触？”** 以及 **“退出前方案计划的访视是否都发生了？没发生的原因是什么？”**

| ✅ 放 SV | ❌ 不放 SV（应放哪里） |
|---|---|
| 实际发生的计划访视（`SVPRESP = "Y"`, `SVOCCUR = "Y"`） | 方案级的计划访视字典、编号与时间规则（`TVSTRL`/`TVENRL`）→ [[TV_试验访视]] |
| **退出/筛败/死亡前**预期发生但实际**未发生**的计划访视（`SVPRESP = "Y"`, `SVOCCUR = "N"`, `SVREASOC`） | 受试者的连续试验阶段（Screen、Treatment、Follow-up）→ [[SE_受试者元素]] |
| 计划外访视及非“访视”型但采集了数据的接触（`SVPRESP`/`SVOCCUR`/`VISITDY` **留空** + 唯一 `VISITNUM` 如 `4.1` + `SVUPDES`） | 访视内采集的检验、生命体征、心电图、体格检查结果 → [[LB_实验室检查]]、[[VS_生命体征]]、[[EG_心电图检查]]、[[PE_体格检查]] |
| 接触方式（面对面/电话/音视频/IVRS等，`SVCNTMOD`）与疫情相关变更（`SVEPCHGI`） | 知情同意、随机、完成、提前退出、失访、死亡事件 → [[DS_处置]] |
| **非** `SV` 主题的自由文本说明 → [[CO_评论]]（`IDVAR = "VISITNUM"`） | 退出/死亡/筛败**之后**的未来计划访视 → **严禁在 SV 建行**（Assumption 3 & 16） |

> [!tip] 零基础辨析：`VISITNUM`、`VISIT`、`VISITDY`、`SVSTDY` 到底怎么分？
> - **`VISITNUM`**：数值型访视编号，是 SV 的 **`Topic`** 变量（不是 Timing！），用于排序和跨域关联。计划外访视须赋予受试者内唯一且跨域一致的编号（常用小数如 `4.1`、`4.2`，**不强制小数**，亦不得让两次需分开的计划外访视共用 `99`）。
> - **`VISIT`**：字符型访视名称（如 `SCREEN`、`DAY 1`、`WEEK 4`），计划访视与 `TV.VISIT` 一致；计划外访视可留空。
> - **`VISITDY`**：**计划**研究日（来自 `TV`），表示“本来该第几天来”。**计划外访视不得填写**（Assumption 8）。
> - **`SVSTDY` / `SVENDY`**：**实际**研究日，由 `SVSTDTC`/`SVENDTC` 相对 `DM.RFSTDTC` 派生。**`SVSTDY` 与 `VISITDY` 一比，立刻看出提前/推迟/超窗！**

---

## 2. 数据集级元数据与物理结构（Datasets Spec 直接抄）

### 2.1 `Datasets` 表标准元数据

| 元数据属性 | 标准取值 | 备注 |
|---|---|---|
| Dataset Name | `SV` | 域缩写大写 |
| Filename | `sv.xpt` | SAS Transport V5 文件名小写 |
| Dataset Label | `Subject Visits` | ≤40 字符 |
| Class | `SPECIAL PURPOSE` | 特殊用途类 |
| Structure | `One record per actual or planned visit per subject` | 每个受试者每次实际或计划访视一行 |
| Purpose | `Tabulation` | 制表数据集 |
| Repeating | `Yes` | 同一受试者有多行 |
| IsReferenceData | `No` | 受试者级数据 |
| Primary Keys | `STUDYID`, `USUBJID`, `VISITNUM` | 唯一主键（⚠️ 见下方总表 `SVTERM` 笔误勘误） |
| 排序顺序 | `USUBJID`, `VISITNUM`（按数值排序，小数自动插在计划访视间） | 严禁存成带前导零字符 |
| 是否有 `--SEQ` | **标准表无 `SVSEQ`** | IG Assumption 14 允许按需添加 `SVSEQ` |
| 典型记录量级 | 每人 5～30 条（长期随访含计划行时更多） | 同一受试者同一 `VISITNUM` **有且仅有一行** |
| 标准变量总数 | **16 个** | **Req 4 / Exp 4 / Perm 8**；**Char 12 / Num 4**（`VISITNUM`, `VISITDY`, `SVSTDY`, `SVENDY` 为 Num） |

> [!warning] IG 3.4 原文总表笔误勘误（SV Primary Key）
> `SDTMIG v3.4` 概览总表（反映在部分汇总表中）曾将 `SV` 的 Natural Key 误印为 `STUDYID, USUBJID, SVTERM` —— 但 **SV 域根本不存在 `SVTERM` 变量**！
> 依据 Section 5.5 Specification 与 Assumption 2，**正确主键为 `STUDYID, USUBJID, VISITNUM`**（`VISITNUM` 是 SV 的 `Topic` 与 `Req`）。

### 2.2 允许追加、谨慎追加与禁止追加的变量（Assumption 14 & 15）

| 类别 | 变量名 | Role | 域假设允许范围与本模板建议位置 |
|---|---|---|---|
| **允许追加（Identifier）** | `SVSEQ`、`SVGRPID`、`SVREFID`、`SVSPID` | Identifier | IG §5.5 Assumption 14（p.88）允许按需加入；**本模板建议**置于 `USUBJID` 之后、`VISITNUM` 之前（`Order 3.1–3.4`，属教材约定） |
| **谨慎允许（阶段对齐）** | `TAETORD`、`EPOCH` | Timing | IG Assumption 15a 允许添加，**必须取访视开始时（而非结束时）**的值；**本模板建议**置于 `VISITDY` 之后、`SVSTDTC` 之前（`Order 11.1–11.2`，属教材约定） |
| **谨慎允许（仅限未发生登记日）** | `SVDTC`、`SVDY` | Timing | 已发生访视通常不需记录录入日；但当 **`SVPRESP = "Y"` 且 `SVOCCUR = "N"`** 时，可用 `--DTC`/`--DY` 记录**登记该访视未发生的日期**（Assumption 15b） |
| **谨慎允许（直接收集持续时间）** | `SVDUR` | Timing | 仅当访视持续时间为直接收集时才可添加（Assumption 15c） |
| **一般无必要** | `--STRF`、`--ENRF`、`--STRTPT`、`--STTPT`、`--ENRTPT`、`--ENTPT` | Timing | IG 称 *"although this seems unnecessary"*（Assumption 15e–f） |
| **明确不适用（禁止）** | `--TPT`、`--TPTNUM`、`--ELTM`、`--TPTREF`、`--RFTDTC` | Timing | SV 的主题是访视（Visit）而非时间点（Time Point）（Assumption 15d） |

---

## 3. 16 个标准变量全量规范表（Variables Spec 直接抄）

### 3.1 功能分组速记导航（4 组共 16 个）

| 分组 | 回答的问题 | 包含变量 | 数量 |
|---|---|---|---|
| ① 身份与访视标识 | 哪位受试者的哪一次访视？ | `STUDYID`、`DOMAIN`、`USUBJID`、`VISITNUM`、`VISIT` | 5 |
| ② 计划/发生/接触方式（v3.4 新增 5 变量） | 是计划的吗？发生了吗？没来为什么？怎么接触？疫情变更？ | `SVPRESP`、`SVOCCUR`、`SVREASOC`、`SVCNTMOD`、`SVEPCHGI` | 5 |
| ③ 计划日与实际时间轴 | 计划第几天、实际何时起止/第几天？ | `VISITDY`、`SVSTDTC`、`SVENDTC`、`SVSTDY`、`SVENDY` | 5 |
| ④ 计划外说明 | 计划外接触发生了什么？ | `SVUPDES` | 1 |

### 3.2 官方物理顺序 16 变量逐字规范表

> 写 Excel Spec 想整列复制粘贴？直接打开：[SV_Variables_IG34.csv](../11_Spec模板库/SV_Variables_IG34.csv)（UTF-8 with BOM，Windows Excel 双击不乱码）。

| # | Variable Name | 官方 Variable Label | Type | CT / Codelist / Format¹ | Role | Core | Spec 常用 Origin | 中文释义与 CDISC Notes 完整细则 |
|---:|---|---|---|---|---|---|---|---|
| 1 | `STUDYID` | Study Identifier | Char | — | Identifier | **Req** | Protocol | 研究唯一编号；全库所有域取值必须完全一致。 |
| 2 | `DOMAIN` | Domain Abbreviation | Char | `SV` | Identifier | **Req** | Assigned | 域两字符缩写（与该观察最相关域的缩写，也用作变量前缀以确保合并时唯一），固定填 `"SV"`。 |
| 3 | `USUBJID` | Unique Subject Identifier | Char | — | Identifier | **Req** | Derived | 跨该产品所有研究及申报的全局唯一受试者编号；须与 `DM.USUBJID` 一致。 |
| 4 | `VISITNUM` | Visit Number | **Num** | — | **Topic** | **Req** | Assigned / Derived | 临床接触编号（`VISIT` 的数值版，用于排序和关联）。同一受试者每个 `VISITNUM` 唯一；计划外访视常用小数编号（如 `4.1`，不强制小数）。 |
| 5 | `VISIT` | Visit Name | Char | — | **Synonym Qualifier** | Perm | Assigned / Derived | 方案定义的临床接触名称。计划访视与 `TV.VISIT` 一致；计划外访视可留空。 |
| 6 | `SVPRESP` | Pre-specified | Char | `(NY)` | **Variable Qualifier** | Exp | Assigned | **v3.4 新增**。标识是否为方案计划访视（即 `TV` 中定义）：计划访视填 **`"Y"`**，计划外访视**留空**。⚠️ Role 是 **`Variable Qualifier`**！ |
| 7 | `SVOCCUR` | Occurrence | Char | `(NY)` | Record Qualifier | Exp | CRF / Derived | **v3.4 新增**。记录计划访视是否实际发生（`"Y"`/`"N"`）。**计划外访视留空**。 |
| 8 | `SVREASOC` | Reason for Occur Value | Char | — | Record Qualifier | Perm | CRF | **v3.4 新增**。`SVOCCUR` 取值原因；当 `SVOCCUR = "N"` 时为计划访视未发生的原因（自由文本）。 |
| 9 | `SVCNTMOD` | Contact Mode | Char | `(CNTMODE)` | Record Qualifier | Perm | CRF | **v3.4 新增**。访视开展方式（`C171445`，可扩展），如 `"IN PERSON"`、`"TELEPHONE CALL"`、`"IVRS"`。 |
| 10 | `SVEPCHGI` | Epi/Pandemic Related Change Indicator | Char | `(NY)` | Record Qualifier | Perm | CRF / Assigned | **v3.4 新增**。指示该访视是否因流行病/大流行（如 COVID-19）而变更。 |
| 11 | `VISITDY` | Planned Study Day of Visit | **Num** | — | **Timing** | Perm | Assigned / Derived | 计划访视研究日（整数）。**计划外访视不得填写。** |
| 12 | `SVSTDTC` | Start Date/Time of Observation | Char | `ISO 8601 datetime or interval` | **Timing** | Exp | CRF / Derived | 访视实际开始日期时间（ISO 8601）；未发生计划访视（`SVOCCUR = "N"`）留空。 |
| 13 | `SVENDTC` | End Date/Time of Observation | Char | `ISO 8601 datetime or interval` | **Timing** | Exp | CRF / Derived | 访视实际结束日期时间（ISO 8601）；单日访视等于 `SVSTDTC`；未发生计划访视留空。 |
| 14 | `SVSTDY` | Study Day of Start of Observation | **Num** | — | **Timing** | Perm | Derived | 实际开始研究日（相对 `DM.RFSTDTC`，整数，无第 0 天）；部分日期或 `RFSTDTC` 为空时留空。 |
| 15 | `SVENDY` | Study Day of End of Observation | **Num** | — | **Timing** | Perm | Derived | 实际结束研究日（相对 `DM.RFSTDTC`，整数，无第 0 天）；部分日期或 `RFSTDTC` 为空时留空。 |
| 16 | `SVUPDES` | Description of Unplanned Visit | Char | — | Record Qualifier | Perm | CRF | 计划外访视中发生的情况/原因描述；**仅限计划外访视填写**。**v3.4 Role 为 `Record Qualifier`**。 |

> **易混细节提醒**：
> - `SVPRESP` 是 **`Variable Qualifier`**（因为它在修饰 `SVOCCUR` 是否预设），而不是 `Record Qualifier`！
> - `SV.SVUPDES` 是 **`Record Qualifier`**，而 `SE.SEUPDES` 是 **`Synonym Qualifier`**——写 Define-XML 时别串！

---

## 4. 固定受控术语（CT）与代码表全量速查（CodeLists Spec 直接抄）

> 写 Excel Spec 想整列复制粘贴？直接打开：[SV_CodeLists_IG34.csv](../11_Spec模板库/SV_CodeLists_IG34.csv)（UTF-8 with BOM，含 `DOMAIN`、`NY`、`CNTMODE` 的 9 个预置值（2026-09-25 版）与 `SVREASOC` 约束备注）。
> `CNTMODE` 可扩展。建库时请核对项目锁定的 NCI EVS CT 版本，确认预置值和项目扩展值。

| # | Codelist Name | NCI Code | Extensible | 对应 SV 变量 | 全量 Submission Value | Decode | 中文含义 | 变量级硬约束与避坑 |
|---:|---|---|---|---|---|---|---|---|
| 1 | `DOMAIN` | `C66734` | Yes | `DOMAIN` | `SV` | Subject Visits | 受试者访视 | 固定只填 `SV` |
| 2 | `NY` | `C66742` | **No** | `SVPRESP` | `Y` | Yes | 是 | ⚠️ **仅允许 `Y` 或空值**！计划外访视**留空**（严禁填 `N`） |
| 3 | `NY` | `C66742` | **No** | `SVOCCUR` | `Y` / `N` | Yes / No | 是 / 否 | 计划访视填 `Y`/`N`；计划外访视**留空** |
| 4 | `NY` | `C66742` | **No** | `SVEPCHGI` | `Y` / `N` | Yes / No | 是 / 否 | 仅表示疫情/流行病相关变更（项目统一用 `N` 或空） |
| 5 | **`CNTMODE`** | **`C171445`** | **Yes** | `SVCNTMOD` | `E-MAIL` | E-mail | 电子邮件 | 邮件方式随访/接触 |
| | | | | | `IN PERSON` | In Person | 面对面（现场） | 常规到中心访视 |
| | | | | | `IVRS` | Interactive Voice Response System | 交互式语音应答系统 | 自动语音菜单系统 |
| | | | | | `LETTER` | Letter | 信件 | 书面信函方式 |
| | | | | | `REMOTE AUDIO` | Remote Audio | 远程音频 | 音频会议（非普通电话） |
| | | | | | `REMOTE AUDIO VIDEO` | Remote Audio Video | 远程音视频 | 视频会议（Ex1 Row 14 使用） |
| | | | | | `SHIPMENT CONFIRMED BY SIGNATURE` | Shipment Confirmed by Signature | 签收确认 | 寄送物品签收确认 |
| | | | | | `TELEPHONE CALL` | Telephone Call | 电话 | ⚠️ **正确拼写含 `CALL`**（勿只写 `TELEPHONE`！） |
| | | | | | `TEXT MESSAGE` | Text Message | 短信 | 手机短信等简短电子消息 |

> [!note] `SVREASOC` 无绑定官方 CT
> `SVREASOC` 是自由文本（如 `SUBJECT LACKED TRANSPORTATION`、`CLINIC CLOSED DUE TO BAD WEATHER`）。如项目对未发生原因采用内部标准下拉词表，可在 Spec 中声明为申办方自定义码表，但不应误标为绑定 CDISC 官方 CT。

---

## 5. IG 3.4 官方 16 条 Assumptions 逐条全量精讲（PDF p.87–88）

| 编号 | 主题 | 官方规则核心内容与 Spec 落地要求 |
|---|---|---|
| **1** | 含实际与未发生访视 | 提交受试者实际经过的访视以及未发生的访视；计划访视参考 `TV`（Section 7.3.1）。 |
| **2** | `VISITNUM` 唯一性 | **同一受试者每个 `VISITNUM` 有且仅能有 1 行**。 |
| **3** | 最终处置后不建行 | **筛选失败、退出、死亡或其他方式终止参与的受试者，对其最终处置事件之后的计划访视不应创建 SV 记录！** |
| **4** | 计划/计划外与非到院接触 | 无论是否为实体到院访视，计划与计划外接触均放 SV：<br>• **4a**：`SVPRESP = "Y"` 标识计划访视行；<br>• **4b**：计划访视用 `SVOCCUR`（`"Y"`/`"N"`）标明是否发生；<br>• **4c**：**计划外访视的 `SVPRESP` 和 `SVOCCUR` 均必须留空**；<br>• **4d**：参照 Section 4.5.7（`--PRESP`/`--OCCUR` 通用规则）。 |
| **5** | 实际访视匹配计划访视 | 通常按 CRF 表单标签直接关联；如归属有歧义，申办方判定规则须写入 **Define-XML**。 |
| **6** | 计划外与非“访视”型接触 | 计划外访视应入 SV 并填 `SVUPDES`。实用判准：**只要某次接触收集的数据进入了任何带 `VISITNUM` 的域，通常就应视为访视、分配 `VISITNUM` 并写入 SV**（见 Section 4.4.5）。 |
| **7** | `SVCNTMOD` 与多方式 | 记录访视方式（如 `"IN PERSON"`、`"TELEPHONE CALL"`、`"REMOTE AUDIO VIDEO"`、`"IVRS"`）。若存在**多种接触方式**，遵循 Section 4.2.8.3（多值非结果限定符处理规则，如拆入 `SUPPSV`）。 |
| **8** | 计划外无 `VISITDY` | **计划外访视不得填写 `VISITDY`。** |
| **9** | `SVSTDY` 与 `VISITDY` 对比 | `SVSTDY` 为 `SVSTDTC` 对应的实际研究日；填了 `VISITDY` 的研究建议同步填 `SVSTDY` 以便比对超窗。 |
| **10** | `SVENDY` | `SVENDY` 为 `SVENDTC` 对应的实际研究日。 |
| **11** | 单日 vs 跨天访视 | 单日访视 `SVENDTC` 复制 `SVSTDTC`；若数据跨多天/多次物理来院收集（**常见于 Screening**），`SVSTDTC`/`SVENDTC` 须反映真实跨度。 |
| **12** | 计划内夹杂计划外评估 | 计划访视时间窗内临时做了计划外评估（如复查血常规）时，区分归入计划访视还是拆出计划外访视需要项目级判断。 |
| **13** | **筛选期排除知情前日期** | 用评估日期推算 `SVSTDTC`/`SVENDTC` 时，**筛选访视切勿把知情同意前的历史检查日期纳入 `SVSTDTC` 计算！** |
| **14** | 允许追加 Identifier | 允许按需添加 `SVSEQ`、`SVGRPID`、`SVREFID`、`SVSPID`。 |
| **15** | 追加 Timing 限制 | **15a**：若加 `TAETORD`/`EPOCH`，**须取访视开始时**的值；**15b**：未发生访视（`SVPRESP="Y", SVOCCUR="N"`）可用 `--DTC`/`--DY` 记录获知未发生的日期；**15c**：`--DUR` 仅直接收集时可加；**15d**：禁加 `--TPT*`/`--ELTM`/`--RFTDTC`；**15e–f**：`--STRF`/`--ENRF`/`--*TPT` 一般无必要。 |
| **16** | `SVOCCUR = "N"` 的边界 | **`SVOCCUR = "N"` 的记录仅针对受试者参与结束前（退出/死亡/筛败前）预期发生的计划访视创建**（与 Assumption 3 呼应）。 |

> [!warning] IG 3.4 原文 4 项排印及复算提示（PDF p.88–91）
> 1. **总表 Natural Key 笔误**：将 SV 主键误印为 `SVTERM`，正确为 **`STUDYID, USUBJID, VISITNUM`**。
> 2. **Assumption 7 正文（p.88）**：将 `SVCNTMOD` 示例略写为 `"TELEPHONE"`；而 **Specification（p.87）**、**Example 1 Row 15（p.91）** 与 **`CNTMODE`（`C171445`）** 的准确 Submission Value 是 **`"TELEPHONE CALL"`**！
> 3. **Example 1 Row 1 说明（p.90）**：正文称受试者 37 的筛选数据跨 *"4 days"*，但 `sv.xpt` 表格日期为 `2019-09-10` 至 `2019-09-16`（实际跨 7 个自然日）。
> 4. **Example 1 `SVSTDY`/`SVENDY` 与 `DSSTDY` 存在 1 天算术误差**：Subject 85 Day 1 为 `2019-12-19`，故 `2020-01-16`（Row 6）应为 Day `29`（原文印 `30`）、`2020-02-27`（Row 9 及 `ds.xpt` Row 4）应为 Day `71`（原文印 `72`）；Subject 101 Day 1 为 `2020-02-19`（2020 闰年 2 月 29 天），故 `2020-03-16`（Row 15 及 `ds.xpt` Row 6）应为 Day `27`（原文印 `26`）。

---

## 6. 三大核心难点深度剖析

### 6.1 难点一：`SVPRESP` / `SVOCCUR` / `SVREASOC` / `SVUPDES` 状态机矩阵

| 访视情形 | `VISITNUM` | `VISITDY` | `SVPRESP` | `SVOCCUR` | `SVREASOC` | `SVSTDTC` / `SVENDTC` | `SVUPDES` |
|---|---|---|---|---|---|---|---|
| 计划访视，已发生 | `TV` 整数编号 | `TV.VISITDY` | **`Y`** | **`Y`** | **空** | 有值（真实起止） | **空** |
| 计划访视，退出**前**漏访/未发生 | `TV` 整数编号 | `TV.VISITDY` | **`Y`** | **`N`** | **填原因** | **空**（若加 `SVDTC` 可记获知日） | **空** |
| 计划访视，退出/死亡/筛败**后** | — | — | — | — | — | **不建行！（Assumption 3 & 16）** | — |
| 计划外访视 / 非“访视”型接触 | 唯一编号（如小数 `4.1`、`4.2`，不强制小数） | **空** | **空** ⚠️ | **空** ⚠️ | **空** | 有值（真实起止） | **填原因/内容** |

> [!danger] 最常犯的 2 个新版本错法
> 1. 给**计划外访视**误填 `SVPRESP = "N"` 和/或 `SVOCCUR = "Y"` —— **错！** IG 3.4 Assumption 4c 与 Example 1 Row 14 明确规定：**计划外访视的 `SVPRESP` 与 `SVOCCUR` 都必须留空！**
> 2. 假设另一名受试者 Day 26 退出后，还把 `WEEK 4`/`WEEK 6` 都建成 `SVOCCUR = "N"` —— **错！** Assumption 3 & 16 明确禁止为最终处置之后的计划访视建行。

### 6.2 难点二：非“访视”型受试者接触与远程/疫情访视（`SVCNTMOD` + `SVEPCHGI`）

- **非“访视”型接触**：方案未命名为“Visit”但收集了进入任何含 `VISITNUM` 域的数据（如临时电话询问 AE 并记录了体征/问卷，或受试者在家自测上传），按 Assumption 4 & 6 应在 SV 建行，分配小数 `VISITNUM`，并用 `SVCNTMOD` 标明接触方式。
- **多接触方式**（Assumption 7 引用 Section 4.2.8.3）：如果同一次访视既现场采血又电话完成问卷，按多值非结果限定符处理（如 `SVCNTMOD = "MULTIPLE"` 或主方式 + `SUPPSV` 记录 `CNTMOD1`/`CNTMOD2`，具体核对项目 CT 与 Define 声明）。
- **`SVEPCHGI` 严格限定**：仅当**因流行病或大流行（如 COVID-19）**导致访视变更（改远程、改期、取消等）时标 `"Y"`；因个人出差、天气关闭诊所等非疫情原因导致的变更**不能标 `"Y"`**（见 Example 1 Row 13 恶劣天气关诊所 → `SVEPCHGI` 空）。

### 6.3 难点三：筛选期历史检查排除与超窗监控

- **Screening 跨天但不含历史日期**（Assumption 13）：若筛选访视在 CRF 中引用了签署知情同意前 3 周的既往 CT 或化验结果，`SVSTDTC` **不能**取那个历史日期，必须从 **知情同意当日或之后** 的实际筛选评估日期中取最小值！
- **超窗一目了然**：将 `SVSTDY` 与 `VISITDY` 对比（如 `VISITDY = 8`, `SVSTDY = 7` 表示提前 1 天）。对于筛选失败或未启动 `RFSTDTC` 的受试者（如 Example 1 Subject 37），`SVSTDY`/`SVENDY` 保持为空。

---

## 7. IG 3.4 官方 Example 1 完整精编（PDF p.89–91）

本例研究受 COVID-19 疫情影响，包含筛选失败者数据：**Subject 37**（筛败）、**Subject 85**（完成研究但漏了 Week 1）、**Subject 101**（Day 27（原印 Day 26） 提前退出；Week 2 因恶劣天气未发生；插入远程视频计划外访视 `4.1`；提前用电话完成 Follow-up）。

### 7.1 配套 `tv.xpt`（计划访视表，8 行）

| Row | STUDYID | DOMAIN | VISITNUM | VISIT | VISITDY | TVSTRL | TVENRL |
|---:|---|---|---:|---|---:|---|---|
| 1 | 123456 | TV | 1 | `SCREEN` | | Start of Screening Epoch | Up to 7 days after start of the Screening Epoch |
| 2 | 123456 | TV | 2 | `DAY 1` | 1 | On the day of, but before, the end of the Screen Epoch | On the day of, but after, the start of the Treatment Epoch |
| 3 | 123456 | TV | 3 | `WEEK 1` | 8 | 1 week after the start of the Treatment Epoch | |
| 4 | 123456 | TV | 4 | `WEEK 2` | 15 | 2 weeks after the start of the Treatment Epoch | |
| 5 | 123456 | TV | 5 | `WEEK 4` | 29 | 4 weeks after the start of the Treatment Epoch | |
| 6 | 123456 | TV | 6 | `WEEK 6` | 43 | 6 weeks after the start of the Treatment Epoch | |
| 7 | 123456 | TV | 7 | `WEEK 8` | 57 | 8 weeks after the start of the Treatment Epoch | |
| 8 | 123456 | TV | 8 | `FOLLOW-UP` | | The earlier of 14 days after the last dose of treatment and 10 weeks after the start of the Treatment Epoch | At Trial Exit |

### 7.2 配套 `ds.xpt`（处置记录表，6 行）

| Row | STUDYID | DOMAIN | USUBJID | DSSEQ | DSTERM | DSDECOD | DSCAT | DSSCAT | EPOCH | DSDTC | DSSTDTC | DSSTDY |
|---:|---|---|---|---:|---|---|---|---|---|---|---|---:|
| 1 | 123456 | DS | 37 | 1 | INFORMED CONSENT OBTAINED | INFORMED CONSENT OBTAINED | PROTOCOL MILESTONE | | SCREENING | 2019-09-10 | 2019-09-10 | |
| 2 | 123456 | DS | 37 | 2 | SCREEN FAILURE | SCREEN FAILURE | DISPOSITION EVENT | STUDY PARTICIPATION | SCREENING | 2019-09-16 | 2019-09-16 | |
| 3 | 123456 | DS | 85 | 1 | INFORMED CONSENT OBTAINED | INFORMED CONSENT OBTAINED | PROTOCOL MILESTONE | | SCREENING | 2019-12-13 | 2019-12-13 | -6 |
| 4 | 123456 | DS | 85 | 2 | COMPLETED | COMPLETED | DISPOSITION EVENT | STUDY PARTICIPATION | TREATMENT | 2020-02-27 | 2020-02-27 | 72 |
| 5 | 123456 | DS | 101 | 1 | INFORMED CONSENT OBTAINED | INFORMED CONSENT OBTAINED | PROTOCOL MILESTONE | | SCREENING | 2020-02-13 | 2020-02-13 | -6 |
| 6 | 123456 | DS | 101 | 2 | WITHDRAWAL BY SUBJECT | WITHDRAWAL BY SUBJECT | DISPOSITION EVENT | STUDY PARTICIPATION | TREATMENT | 2020-03-16 | 2020-03-16 | 26 |

### 7.3 主表 `sv.xpt`（完整 15 行，逐字核对官方 PDF）

| Row | STUDYID | DOMAIN | USUBJID | VISITNUM | VISIT | SVPRESP | SVOCCUR | SVREASOC | SVCNTMOD | SVEPCHGI | VISITDY | SVSTDTC | SVENDTC | SVSTDY | SVENDY | SVUPDES |
|---:|---|---|---|---:|---|---|---|---|---|---|---:|---|---|---:|---:|---|
| 1 | 123456 | SV | 37 | 1 | `SCREEN` | `Y` | `Y` | | `IN PERSON` | | | 2019-09-10 | 2019-09-16 | | | |
| 2 | 123456 | SV | 85 | 1 | `SCREEN` | `Y` | `Y` | | `IN PERSON` | | | 2019-12-13 | 2019-12-18 | -6 | -1 | |
| 3 | 123456 | SV | 85 | 2 | `DAY 1` | `Y` | `Y` | | `IN PERSON` | | 1 | 2019-12-19 | 2019-12-19 | 1 | 1 | |
| 4 | 123456 | SV | 85 | 3 | `WEEK 1` | `Y` | **`N`** | `SUBJECT LACKED TRANSPORTATION` | | | 8 | | | | | |
| 5 | 123456 | SV | 85 | 4 | `WEEK 2` | `Y` | `Y` | | `IN PERSON` | | 15 | 2020-01-02 | 2020-01-02 | 15 | 15 | |
| 6 | 123456 | SV | 85 | 5 | `WEEK 4` | `Y` | `Y` | | `IN PERSON` | | 29 | 2020-01-16 | 2020-01-16 | 30 | 30 | |
| 7 | 123456 | SV | 85 | 6 | `WEEK 6` | `Y` | `Y` | | `IN PERSON` | | 43 | 2020-01-30 | 2020-01-30 | 43 | 43 | |
| 8 | 123456 | SV | 85 | 7 | `WEEK 8` | `Y` | `Y` | | `IN PERSON` | | 57 | 2020-02-13 | 2020-02-13 | 57 | 57 | |
| 9 | 123456 | SV | 85 | 8 | `FOLLOW-UP` | `Y` | `Y` | | `IN PERSON` | | | 2020-02-27 | 2020-02-27 | 72 | 72 | |
| 10 | 123456 | SV | 101 | 1 | `SCREEN` | `Y` | `Y` | | `IN PERSON` | | | 2020-02-13 | 2020-02-18 | -6 | -1 | |
| 11 | 123456 | SV | 101 | 2 | `DAY 1` | `Y` | `Y` | | `IN PERSON` | | 1 | 2020-02-19 | 2020-02-19 | 1 | 1 | |
| 12 | 123456 | SV | 101 | 3 | `WEEK 1` | `Y` | `Y` | | `IN PERSON` | | 8 | 2020-02-25 | 2020-02-25 | 7 | 7 | |
| 13 | 123456 | SV | 101 | 4 | `WEEK 2` | `Y` | **`N`** | `CLINIC CLOSED DUE TO BAD WEATHER` | | | 15 | | | | | |
| 14 | 123456 | SV | 101 | **`4.1`** | *(空)* | *(空)* | *(空)* | | `REMOTE AUDIO VIDEO` | **`Y`** | *(空)* | 2020-03-07 | 2020-03-07 | 18 | 18 | `EVALUATION OF AE` |
| 15 | 123456 | SV | 101 | 8 | `FOLLOW-UP` | `Y` | `Y` | | `TELEPHONE CALL` | **`Y`** | | 2020-03-16 | 2020-03-16 | 26 | 26 | |

> 表中研究日保留原印值。按各自的第 1 天复算，受试者 85 的第 6、9 行分别为第 29、71 天，101 的第 15 行为第 27 天。相应 DS 日期同样按此基准核对。

**核心看点解读**：
- **Row 1（Subject 37）**：筛选失败 ⇒ `DM.RFSTDTC` 为空 ⇒ `SVSTDY`/`SVENDY` 均为空；无后续 `DAY 1`~`FOLLOW-UP` 行（Assumption 3）。
- **Row 4（Subject 85 `WEEK 1`）**：研究期间漏访 ⇒ `SVPRESP = Y`、`SVOCCUR = N`、`SVREASOC = SUBJECT LACKED TRANSPORTATION`、`VISITDY = 8` 保留、实际日期与接触方式均空。
- **Row 13（Subject 101 `WEEK 2`）**：因恶劣天气未发生（非疫情 ⇒ `SVEPCHGI` 空）。
- **Row 14（Subject 101 `4.1`）**：**计划外远程视频 AE 评估访视** ⇒ `VISIT` 空、**`SVPRESP` 空、`SVOCCUR` 空**、`VISITDY` 空、`SVCNTMOD = REMOTE AUDIO VIDEO`、`SVEPCHGI = Y`、`SVUPDES = EVALUATION OF AE`。
- **Row 15（Subject 101 `FOLLOW-UP`）**：Day 27（原印 Day 26） 退出当天电话完成随访 ⇒ `SVCNTMOD = TELEPHONE CALL`、`SVEPCHGI = Y`；而退出前从未到来的 `WEEK 4`/`6`/`8` **均不建行**（Assumption 3 & 16）！

---

## 8. Spec 撰写与 SAS 编程派生实战手册

### 8.1 编写 SV Spec 的 5 张表必检清单

| Spec 工作表 | 必检项 |
|---|---|
| **`Datasets`** | Dataset=`SV`、Label=`Subject Visits`、Class=`SPECIAL PURPOSE`、Structure=`One record per actual or planned visit per subject`、Keys=`STUDYID, USUBJID, VISITNUM`（**勿抄成 `SVTERM`**）、Repeating=`Yes`。 |
| **`Variables`** | 16 列按官方物理顺序；4 个 Num（`VISITNUM`/`VISITDY`/`SVSTDY`/`SVENDY`）、12 个 Char；Core（Req 4 / Exp 4 / Perm 8）；核对 **`SVPRESP` = Variable Qualifier**、**`SVUPDES` = Record Qualifier**。 |
| **`Methods`** | 写明 `SVSTDTC`/`SVENDTC` 汇总源域清单与 **Screening 排除知情前日期**规则、计划行生成口径（退出前未发生 vs 退出后不建行）、计划外 `VISITNUM` 小数编号规则、多接触方式处理规则、以及 `SVEPCHGI` 判定标准。 |
| **`CodeLists`** | `DOMAIN` 固定 `SV`；`NY`（`C66742`）在 `SVPRESP` 声明仅含 `Y` 子集；`SVCNTMOD` 绑定 `CNTMODE`（`C171445`，Extensible=Yes，用 `TELEPHONE CALL`）；`SVREASOC` 标自由文本。 |
| **`ValueLevel`** | 若将多种接触方式或额外说明放入 `SUPPSV`，定义 `QNAM`/`QLABEL` 并设 `IDVAR = "VISITNUM"`。 |

### 8.2 SAS 派生与边界校验模板

> 运行前先编译 [[06_日期时间与ISO8601]] §13.2 的 `%ig_time` 和 `%ig_pre`。核对时间精度、时区与同刻记录的顺序后再汇总。

```sas
/* 1. all_visit_events 含 STUDYID、USUBJID、VISITNUM 和字符 evdt。
   本例按本地日历日排除知情前记录。要求 DM 每个研究、受试者唯一。 */
proc sql;
    create table sv_events as
    select a.studyid,a.usubjid,a.visitnum,a.evdt,b.rficdtc
    from all_visit_events a left join dm(keep=studyid usubjid rficdtc) b
    on a.studyid=b.studyid and a.usubjid=b.usubjid
    where not missing(a.evdt);
quit;
data sv_ok sv_date_review;
    set sv_events;
    %ig_time(evdt,_ev)
    %ig_time(rficdtc,_ic)
    if missing(_ev_dt) or (visitnum=1 and missing(_ic_day)) then output sv_date_review;
    else if visitnum ne 1 or _ev_day >= _ic_day then output sv_ok;
run;
/* 筛选访视在本例固定为 VISITNUM=1。待核记录可能影响极值，须先解决。 */
data _null_;
    if n_review>0 then do;
        put 'ERROR: 请先复核 sv_date_review。' n_review=;
        abort cancel;
    end;
    stop;
    set sv_date_review nobs=n_review;
run;
proc sort data=sv_ok; by studyid usubjid visitnum _ev_dt; run;
data sv_dates(keep=studyid usubjid visitnum _min_dt _max_dt);
    length _min_dt _max_dt $40;
    set sv_ok;
    by studyid usubjid visitnum;
    retain _min_dt _z _precision _mixed;
    if first.visitnum then do;
        _min_dt=evdt; _z=_ev_zone; _precision=_ev_step; _mixed=0;
    end;
    if _z ne _ev_zone or _precision ne _ev_step then _mixed=1;
    if last.visitnum then do;
        if _mixed then do;
            put 'ERROR: 访视时间基准或精度混用，暂不汇总。' studyid= usubjid= visitnum=;
            abort cancel;
        end;
        else do; _max_dt=evdt; output; end;
    end;
run;
/* 先处理 sv_date_review 和混合时间错误，重新汇总。部分日期不作为知情前记录删除。 */
proc sort data=dm out=work.sv_dm; by studyid usubjid; run;

/* 2. 先按 STUDYID+USUBJID+VISITNUM 显式合入 sv_dates 与 dm，再依据发生证据判定 SVOCCUR */
proc sort data=sv_base;  by studyid usubjid visitnum; run;
proc sort data=sv_dates; by studyid usubjid visitnum; run;

data sv_visit;
    merge sv_base(in=a)
          sv_dates(keep=studyid usubjid visitnum _min_dt _max_dt);
    by studyid usubjid visitnum;
    if a;
run;

data sv_final;
    length svstdtc svendtc $40 _ev_occur $1 _rfp_dt _stdt _endt _rfdt 8;
    merge sv_visit(in=a)
          work.sv_dm(keep=studyid usubjid rfstdtc rfpendtc);
    by studyid usubjid;
    if a;

    if _is_unplanned = 1 then do;
        call missing(svpresp, svoccur, visitdy, svreasoc);
        svstdtc = coalescec(svstdtc, _min_dt);
        svendtc = coalescec(svendtc, _max_dt, svstdtc);
    end;
    else do;
        svpresp = 'Y';
        /* _ev_occur 来自采集到的访视发生状态/接触证据（而非单纯看 svstdtc 是否为空） */
        if upcase(_ev_occur) = 'Y' then do;
            svoccur = 'Y';
            svstdtc = coalescec(svstdtc, _min_dt);
            svendtc = coalescec(svendtc, _max_dt, svstdtc);
            call missing(svreasoc, svupdes);
            /* 已确认发生但暂缺日期的电话访视仍保持 SVOCCUR='Y'，日期留空待核查 */
        end;
        else if upcase(_ev_occur) = 'N' then do;
            svoccur = 'N';
            call missing(svstdtc, svendtc, svstdy, svendy, svupdes);
            /* 退出/筛败/死亡之后的未来计划访视删除（Assumption 3 & 16） */
            if not missing(visit_target_dt) and index(strip(rfpendtc), '/') = 0
               and prxmatch('/^\d{4}-\d{2}-\d{2}(T\d{2}(:\d{2}(:\d{2}(\.\d+)?)?)?(Z|[+-]\d{2}:\d{2})?)?$/', strip(rfpendtc)) then do;
                _rfp_dt = input(substr(strip(rfpendtc), 1, 10), ?? yymmdd10.);
                if not missing(_rfp_dt) and visit_target_dt > _rfp_dt then delete;
            end;
        end;
        else do;
            /* 既无发生证据也无明确未发生证据：待数据澄清，严禁自动写成 'N' */
            call missing(svoccur);
        end;
    end;

    /* 派生实际研究日（无第 0 天；整串校验拒绝区间、脏字符、部分或非法日历日期） */
    if index(strip(rfstdtc), '/') = 0
       and prxmatch('/^\d{4}-\d{2}-\d{2}(T\d{2}(:\d{2}(:\d{2}(\.\d+)?)?)?(Z|[+-]\d{2}:\d{2})?)?$/', strip(rfstdtc)) then do;
        _rfdt = input(substr(strip(rfstdtc), 1, 10), ?? yymmdd10.);
        if not missing(_rfdt) then do;
            if index(strip(svstdtc), '/') = 0
               and prxmatch('/^\d{4}-\d{2}-\d{2}(T\d{2}(:\d{2}(:\d{2}(\.\d+)?)?)?(Z|[+-]\d{2}:\d{2})?)?$/', strip(svstdtc)) then do;
                _stdt = input(substr(strip(svstdtc), 1, 10), ?? yymmdd10.);
                if not missing(_stdt) then svstdy = _stdt - _rfdt + (_stdt >= _rfdt);
            end;
            if index(strip(svendtc), '/') = 0
               and prxmatch('/^\d{4}-\d{2}-\d{2}(T\d{2}(:\d{2}(:\d{2}(\.\d+)?)?)?(Z|[+-]\d{2}:\d{2})?)?$/', strip(svendtc)) then do;
                _endt = input(substr(strip(svendtc), 1, 10), ?? yymmdd10.);
                if not missing(_endt) then svendy = _endt - _rfdt + (_endt >= _rfdt);
            end;
        end;
    end;
    drop _is_unplanned _ev_occur _min_dt _max_dt _rfp_dt visit_target_dt _rfdt _stdt _endt;
run;
```

---

## 9. 与其他域的跨表一致性勾稽矩阵

| 关联域 | 关键勾稽规则（QC 必查） |
|---|---|
| **[[TV_试验访视]]** | 所有 `SVPRESP = "Y"` 的 `VISITNUM` 必须存在于 `TV`，且 `VISIT`/`VISITDY` 与 `TV` 一致；计划外访视（`SVPRESP` 空）不得与 `TV.VISITNUM` 重复。 |
| **[[DM_人口学]]** | `SV.USUBJID` ⊆ `DM.USUBJID`；`SVSTDY`/`SVENDY` 以 `DM.RFSTDTC` 为基准（`RFSTDTC` 空则研究日全空）；`DM.RFPENDTC` ≥ 所有 `SVOCCUR = "Y"` 访视的 `SVENDTC`。 |
| **[[SE_受试者元素]]** | 访视可跨 Element（如 Day 1）；若 `SV` 添加 `TAETORD`/`EPOCH`，须取访视**开始时**所在 SE 元素的值。 |
| **[[DS_处置]]** | 最终处置事件（筛败/退出/死亡）之后的计划访视**不得**出现于 SV；处置前的 `SVOCCUR = "N"` 原因（`SVREASOC`）与 `DS` 背景相符。 |
| **[[LB_实验室检查]] / [[VS_生命体征]] / [[EG_心电图检查]] / [[PE_体格检查]] / [[QS_问卷]]** | 各域中出现的非空 `VISITNUM`（含计划外小数编号）都必须在 `SV` 中找到对应行（且 `SVOCCUR` 不得为 `N`），`VISIT` 名称保持一致。 |
| **[[EX_暴露]]** | 给药常发生于特定访视，EX 记录暴露剂量明细，SV 记录访视时间与接触方式。 |
| **[[CO_评论]] / [[SUPP_补充限定]]** | 均可用 `RDOMAIN = "SV"`、`IDVAR = "VISITNUM"`、`IDVARVAL = put(visitnum, best.)` 挂接。 |
| **[[RELREC_记录关系]]** | 一般不需要（通过 `VISITNUM` 即可关联）。 |

---

## 10. 常见错误清单 + Pinnacle 21 核查对照与 cSDRG 说明模板

### 10.1 高频错误快速自查表

| 类别 | 典型错误 | 正确做法 |
|---|---|---|
| **主键/编号** | `VISITNUM` 为空、重复，或用字符 `"04.1"` | 数值型且受试者内唯一；计划外须赋予不冲突编号（常用小数如 `4.1`、`4.2`，不强制小数） |
| **计划外标志** | 计划外访视填了 `SVPRESP = "N"`、`SVOCCUR = "Y"` 或 `VISITDY` | **全部留空！**（Assumption 4c & 8） |
| **计划未发生** | 退出/死亡/筛败**之后**的访视仍建 `SVOCCUR = "N"` 行 | 删除！仅保留最终处置前预期发生的未发生访视（Assumption 3 & 16） |
| **日期** | `SVOCCUR = "N"` 仍填了实际日期；Screening 混入知情前历史检查日 | 未发生留空实际日期；筛选排除早于 `RFICDTC` 的历史记录（Assumption 13） |
| **接触方式** | `SVCNTMOD` 写 `PHONE` / `TELEPHONE` / `VIDEO` | 必须用 `C171445` 准确 Submission Value（如 `TELEPHONE CALL`、`REMOTE AUDIO VIDEO`） |
| **疫情标志** | 天气、交通原因改期也标 `SVEPCHGI = "Y"` | 仅流行病/大流行相关变更标 `"Y"` |
| **结构/顺序** | 把 `SVPRESP` 当成 `Record Qualifier` 或把 `SVUPDES` 当成 `Synonym Qualifier` | 严格对齐 v3.4：`SVPRESP` = **`Variable Qualifier`**，`SVUPDES` = **`Record Qualifier`** |
| **跨表** | `LB`/`VS` 里有 `VISITNUM = 4.1`，但 `SV` 漏建该行 | 所有出现在观察域的 `VISITNUM` 必须存在于 `SV` |

### 10.2 高频 Pinnacle 21（SDTMIG 3.4）核查提示与 cSDRG 说明模板

| 典型 P21 提示方向（参考 ID） | 常见触发原因 | 是真错吗？ / 标准处理与 cSDRG 话术 |
|---|---|---|
| `CT2002`（`SVCNTMOD` 不在 `C171445` 中） | ① 略写为 `TELEPHONE`；② 申办方扩展新方式 | ① 略写：**真错，改为 `TELEPHONE CALL`**。<br>② 扩展：确认 `CNTMODE` 为 `Extensible = Yes` 后在 Define-XML 标 `ExtendedValue="Yes"` 并在 cSDRG 说明。 |
| 访视编号唯一性与 `TV` 对齐检查点（`VISITNUM` 重复或计划访视不在 `TV`；具体规则号以目标 P21 规则库为准） | 计划外复用了计划编号，或未建 `SV` 计划外行 | **真错，必改**。计划外访视须使用受试者内唯一且不与 `TV` 冲突的编号（如小数 `4.1`、`4.2`，不可无条件共用 `99`）。 |
| `SD1078`（`SVENDTC` 早于 `SVSTDTC`） | 日期时间格式混用或源数据录反 | **真错，必改**。核查源域日期。 |
| `SD0070` / `SD1114`（`SVSTDTC` 缺失） | ① 实际发生访视漏日期（真错）；② `SVOCCUR = "N"`（合法） | 核查是否属于 `SVPRESP="Y"` 且 `SVOCCUR="N"`；若误报在 cSDRG 引用 Assumption 4 & 16 说明。 |
| 计划外访视变量检查点（`VISITDY` 出现在计划外访视；具体规则号以目标 P21 规则库为准） | 违反 Assumption 8 | **真错，必改**。清空计划外访视的 `VISITDY`。 |
| 变量元数据检查点（Role/Label 与 IG 3.4 / Define-XML 不一致；具体规则号以目标 P21 规则库为准） | 沿用 v3.3 将 `SVUPDES` 标为 `Synonym Qualifier` | **真错，必改**。改为 `Record Qualifier`；`SVPRESP` 设为 `Variable Qualifier`。 |

---

## 11. SDTMIG v3.4 vs v3.3 完整差异清单（含 Appendix E p.455）

> Appendix E 背景备注：SDTMIG v3.4 草案曾考虑将 SV 移至 Events 类，经公众评议（Public Review）后决定**暂保留为 Special Purpose 类的 Subject Visits 域**。

| 变更项 | SDTMIG v3.3 | SDTMIG v3.4 | Spec 升级动作 |
|---|---|---|---|
| **数据集定位与范围** | 仅含实际发生的访视；漏访需与 `TV` 对比才能发现 | **同时包含实际访视与未发生的计划访视**；新增关于“非方案指定为 Visit 的受试者接触”说明 | 补齐退出前未发生计划访视行与非访视型接触行 |
| **新增变量（5 个）** | 无 | **`SVPRESP`**、`SVOCCUR`、`SVREASOC`、`SVCNTMOD`、`SVEPCHGI` | Variables 表在 `VISIT` 后、`VISITDY` 前补齐 5 列 |
| **标准变量总数** | 11 个 | **16 个**（Req 4 / Exp 4 / Perm 8） | 同步更新 Define-XML 与列序 |
| **`SVUPDES` Role** | `Synonym Qualifier` | **`Record Qualifier`** | Define-XML 与 Spec 中更新 Role |
| **新增 CT 绑定** | 无 | `SVPRESP`/`SVOCCUR`/`SVEPCHGI` → `(NY)` (`C66742`)；`SVCNTMOD` → `(CNTMODE)` (`C171445`) | 更新 CodeLists 与 CT 版本 |
| **新增 Assumptions** | 无未发生访视与接触方式细则 | 新增 `SVPRESP`/`SVOCCUR`、`SVCNTMOD`、多接触方式（4.2.8.3）、`SVOCCUR="N"` 边界（Assumption 3 & 16） | 更新 Spec Methods 与 cSDRG 说明 |

项目级全库差异见 [[10_版本差异_v3.3与v3.4]]。

---

## 12. 原文页码速查与进阶自测题

### 12.1 原文页码速查（`SDTMIG_v3.4.pdf`）

| 内容 | PDF 页码 |
|---|---|
| SV Description / Overview & Specification（16 变量） | 86–87 |
| SV Assumptions 1–16 | 87–88 |
| Example 1（`tv.xpt` 8 行 + `ds.xpt` 6 行 + `sv.xpt` 15 行，含疫情变更与漏访） | 89–91 |
| Appendix E（v3.4 相对 v3.3 修订历史：保留 Special Purpose + 新增 5 变量） | 455 |
| 关联章节：4.2.8.3 多值非结果限定符 / 4.4.5 临床接触与访视 / 4.5.7 `--PRESP`/`--OCCUR` / 7.3.1 `TV` | 见对应基础/试验设计笔记 |

### 12.2 进阶自测题（8 题，点击展开答案）

> [!question]- 题 1：SDTMIG v3.4 相比 v3.3 给 SV 新增了哪 5 个变量？其中哪一个变量的 Role 是 `Variable Qualifier`？
> 新增 **`SVPRESP`**、`SVOCCUR`、`SVREASOC`、`SVCNTMOD`、`SVEPCHGI`。其中 **`SVPRESP`** 的 Role 是 **`Variable Qualifier`**（其余 4 个以及 `SVUPDES` 均为 `Record Qualifier`）。

> [!question]- 题 2：假设另一名受试者在 Day 15（Week 2）因恶劣天气没来医院，随后在 Day 26 主动退出研究（方案还有 Week 4、Week 6、Week 8）。请问 SV 里应该给哪些访视建 `SVOCCUR = "N"` 的行？
> **只给 `WEEK 2` 建 `SVPRESP="Y"`, `SVOCCUR="N"`, `SVREASOC="CLINIC CLOSED DUE TO BAD WEATHER"` 的行。** `WEEK 4`/`6`/`8` 位于受试者退出之后，按 **Assumption 3 & 16 不得建行**。

> [!question]- 题 3：计划外访视（如 `VISITNUM = 4.1`）的 `SVPRESP`、`SVOCCUR` 和 `VISITDY` 应该填 `"N"`/`"Y"`/`0` 还是留空？
> **全部留空！** 依据 **Assumption 4c**（计划外访视 `SVPRESP` 与 `SVOCCUR` 必须为空）和 **Assumption 8**（`VISITDY` 不得填于计划外访视）。

> [!question]- 题 4：使用 `SVCNTMOD` 记录电话随访时，应该填 `"TELEPHONE"` 还是 `"TELEPHONE CALL"`？
> **`"TELEPHONE CALL"`**（NCI `C171445` `CNTMODE` 标准 Submission Value，与 Specification p.87 及 Example 1 Row 15 一致）。Assumption 7 正文中的 `"TELEPHONE"` 属于略写笔误。

> [!question]- 题 5：某项目在筛选访视（`VISITNUM = 1`）收集了受试者签署知情同意前 10 天在医院做过的血常规报告，用评估日期派生 `SVSTDTC` 时应该把该报告日期算进去吗？
> **不应该。** Assumption 13 明确规定：**知情同意之前的历史检查日期不得纳入筛选访视 `SVSTDTC` 的计算**。

> [!question]- 题 6：在 SV 的 `SDTMIG v3.4` 规范中，如果受试者因为“恶劣天气诊所关闭”没来做访视，`SVEPCHGI` 填 `Y` 吗？
> **不填 `Y`（留空或填 `N`）。** `SVEPCHGI` 仅用于标记因**流行病或大流行（如 COVID-19）**引起的访视变更（见 Example 1 Row 13）。

> [!question]- 题 7：某些汇总表把 SV 的主键印成 `STUDYID, USUBJID, SVTERM`，这正确吗？正确主键是什么？
> **不正确（IG 3.4 总表笔误，SV 没有 `SVTERM`）。** 正确主键为 **`STUDYID, USUBJID, VISITNUM`**（同一受试者每个 `VISITNUM` 唯一）。

> [!question]- 题 8：在什么特殊情况下，IG 3.4 允许在 SV 中添加 `SVDTC` 和 `SVDY`？若添加 `EPOCH`，该取访视哪一时刻的值？
> 当 **`SVPRESP = "Y"` 且 `SVOCCUR = "N"`** 时，可用 `SVDTC`/`SVDY` 记录“登记该计划访视未发生”的日期（Assumption 15b）。若添加 `EPOCH`/`TAETORD`，必须取**访视开始时**（而非结束时）的值（Assumption 15a）。

---

## 相关笔记

- [[00_SDTM教程总索引]]
- [[CT_通用_基础受控术语]]
- [[TV_试验访视]]
- [[DM_人口学]]
- [[SE_受试者元素]]
- [[LB_实验室检查]]
- [[VS_生命体征]]
- [[EG_心电图检查]]
- [[PE_体格检查]]
- [[QS_问卷]]
- [[DS_处置]]
- [[EX_暴露]]
- [[CO_评论]]
- [[SUPP_补充限定]]
- [[RELREC_记录关系]]
- [[06_日期时间与ISO8601]]
- [[09_DefineXML与Pinnacle21]]
- [[10_版本差异_v3.3与v3.4]]
