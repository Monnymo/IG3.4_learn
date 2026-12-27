---
title: QS 问卷（Questionnaires）
tags:
  - SDTM
  - SDTMIG34
  - 发现类
  - QS
  - Spec参考
  - QRS
category: 发现类域
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
related:
  - "[[00_SDTM教程总索引]]"
  - "[[FT_功能测试]]"
  - "[[RS_疾病反应与临床分类]]"
  - "[[LB_实验室检查]]"
  - "[[SUPP_补充限定]]"
  - "[[RELREC_记录关系]]"
created: 2026-12-06
updated: 2026-12-20
---

# QS 问卷（Questionnaires）

> [!summary] 定位：写 QS Spec 的单点参考手册（无需再翻 IG 3.4）
> - QS 装的是“**有名称（named）、独立成套（stand-alone）、结构/格式/内容标准化、通常计分且有书面施测分析方法**”的问卷/量表——**一道题（或一个子分数/总分）一行**。
> - 它归属 **QRS（Section 6.3.9）** 家族。**SDTMIG v3.4 关键变更**：**新增 `QSMETHOD`（绑定 `(QRSMTHOD)` `C158113`）与 `QSEVINTX`**、**移除 `QSEVAL`**（通用 QRS Assump 8 禁 `--EVAL`/`--EVALID`）、更新 **Section 4.1.7.1 拆域示例（`QSCG`/`QSPI`/`QSSW`）**、澄清 **Section 4.1.8.2 混合 Origin（VLM）** 与 **Section 4.5.1.2 两条 QRS 监管例外**。
> - 本文档完整收录 **SDTMIG v3.4 Section 6.3.9 & 6.3.9.2（PDF 第 318、324–329 页）** 及引用章节（3.2.1 / 4.1.7.1 / 4.1.8.2 / 4.5.1.2 / Appendix E）的全部元数据、**35 个标准变量逐字规范**、**CT 摘要**、**10 条 QRS 共享 Assumptions**、**官方案例（SWLS + 拆域三表）**、**Spec/SAS 实战与 P21/cSDRG 指南**。
> - Excel 可直接复制粘贴的 Spec 模板：[QS_Variables_IG34.csv](../11_Spec模板库/QS_Variables_IG34.csv)（35 标准变量，UTF-8 with BOM）。

分类：发现类域 ｜ 总索引：[[00_SDTM教程总索引]] ｜ 相关：[[FT_功能测试]]、[[RS_疾病反应与临床分类]]、[[LB_实验室检查]]、[[SUPP_补充限定]]、[[RELREC_记录关系]]

---

## 1. QS 定位与边界（放什么 / 不放什么）

**核心三要素**（IG Section 6.3.9.2）：
1. **named（有名称）**：如 `ADAS-COG`、`MDS-UPDRS`、`EQ-5D-5L`、`SF-36`、`SWLS`、`CGI`、`PI`、`HAMD`。
2. **stand-alone（独立成套）**：完整、可重复施测的工具，不是零散几个自编问题。
3. **defined standard structure, format, and content**：题目、选项、计分与施测分析方法均已标准化。

| ✅ 放 QS | ❌ 不放 QS（应放哪里） | 边界判据 |
|---|---|---|
| 成套抑郁/焦虑/认知/生活质量/症状量表（HAMD、MADRS、ADAS-Cog、EQ-5D、SF-36、SWLS、CGI、疼痛 VAS/NRS） | 步态、6 分钟步行、9-Hole Peg Test 等任务表现测试 → [[FT_功能测试]] | **回答问题/自评或访谈计分**进 QS；**当场做动作量表现**进 FT |
| **条目级**原始回答与标准分（每题一行） | RECIST 疾病反应、ECOG/Child-Pugh/GCS 等临床分类 → [[RS_疾病反应与临床分类]] | **成套问卷**进 QS；**反应判定/临床分类**进 RS |
| 评价者记录或 eCRF/ePRO/vendor 给出的**子分数与总分**（操作性派生须标 `QSDRVFL = "Y"`） | 对原始数值响应做变换/插补后生成的分析总分 → ADaM `ADQS` | SDTM 仅收采集或简单操作性派生；复杂插补分析放 ADaM |
| | 单个非量表检验指标 / 生命体征 / 体检 → [[LB_实验室检查]] / [[VS_生命体征]] / [[PE_体格检查]] | 非成套 QRS 工具 |
| | 单个 AE 相关症状严重度 → [[AE_不良事件]] 或 [[FA_发现类About总论]] | 事件属性归 AE/FA |
| | 量表版本（若未体现在 `QSCAT`）、语言、锚点文字 → `SUPPQS` / Define-XML Comments | 非逐条观测值 |

**常见量表在 QS 中的建模要点**：

| 量表 | 典型结构 | 建模注意点 |
|---|---|---|
| `EQ-5D-5L` | 5 个维度题 + 1 个 EQ VAS | 维度题 `QSORRES` 存文字（decode），`QSSTRESC`/`QSSTRESN` 存 1～5；VAS 存 0～100；效用指数若后台派生标 `QSDRVFL = "Y"` |
| `SF-36` | 36 条目 → 8 维度分 → 2 总结分 | **三层结构**靠 `QSTESTCD` 与 `QSSCAT` 区分；操作性派生维度/总结分标 `QSDRVFL = "Y"` |
| `HAMD-17` / `HAMD-21` | 17/21 条目（部分 0～4，部分 0～2） | 严格按手册转换标准分；版本差异尽量通过 `QSCAT` 区分（或 `QSGRPID`/Define Comments） |
| `SWLS`（官方 Ex1） | 5 条 1～7 级李克特量表 | `QSORRES` 存 `Slightly agree` 等文字，`QSSTRESC`/`QSSTRESN` 存 `5` 等分值 |
| `PI`（官方 4.1.7.1） | 疼痛强度 VAS（100 mm） | 示范 `QSMETHOD = "VISUAL ANALOG SCALE (100 MM)"`、`QSEVLINT = "-PT24H"`、及锚点放 `SUPPQSPI` |

---

## 2. 数据集级元数据、物理结构与按 `QSCAT` 拆域规则

### 2.1 `Datasets` 表标准元数据

| 元数据属性 | 标准取值 | 备注 |
|---|---|---|
| Dataset Name | `QS`（拆域时为 4 字符如 `QSCG`、`QSPI`、`QSSW`） | 拆域后 `DOMAIN` 列值仍固定为 **`QS`** |
| Filename | `qs.xpt`（拆域时如 `qscg.xpt`） | SAS Transport V5 文件名小写 |
| Dataset Label | `Questionnaires` | ≤40 字符 |
| Class | `FINDINGS` | 发现类（QRS 家族） |
| Structure | `One record per questionnaire per question per time point per visit per subject` | 每个受试者、每次访视、每个时间点、每份问卷、每道题一行 |
| Purpose | `Tabulation` | 制表数据集 |
| Repeating | `Yes` | 同一受试者有多条记录 |
| IsReferenceData | `No` | 受试者级数据 |
| Primary Keys（IG 3.2.1） | `STUDYID`, `USUBJID`, `QSCAT`, `QSSCAT`, `VISITNUM`, `QSTESTCD` | 含多时点/多重复时实务上须叠加 `QSTPTREF`、`QSTPTNUM`（及追加的 `QSREPNUM`） |
| 配套数据集 | `SUPPQS`（拆域时 `SUPPQSCG`/`SUPPQSPI`/`SUPPQSSW`） | 拆域时 `RDOMAIN` 仍填 **`QS`** |
| 标准变量总数 | **35 个**（v3.3 为 34 个：**`+QSMETHOD`、`+QSEVINTX`、`-QSEVAL`**） | **Req 7 / Exp 5 / Perm 23**；**Char 28 / Num 7**（`QSSEQ`, `QSSTRESN`, `VISITNUM`, `VISITDY`, `TAETORD`, `QSDY`, `QSTPTNUM` 为 Num） |
| 版本声明 | `SDTIGVER = 3.4`、`SDTMVER = 2.0` | Define-XML 头声明（v3.4 已取消域级版本号） |

### 2.2 按 `QSCAT` 拆域规则（IG Section 4.1.7.1，PDF p.24–26）

QRS 数据集在实务和审评中**常规按单个工具（单个 `QSCAT`）拆分**。v3.4 官方更新示例将 `QS` 拆为 3 个物理数据集：

| 拆分物理数据集 | 文件名 | 对应的单一 `QSCAT` | 配套 `SUPP` 文件名 | 关键硬规则 |
|---|---|---|---|---|
| `QSCG` | `qscg.xpt` | `CGI`（Clinical Global Impressions） | `suppqscg.xpt` | `DOMAIN` 列仍填 **`QS`**；`SUPP` 的 `RDOMAIN` 仍填 **`QS`** |
| `QSPI` | `qspi.xpt` | `PI`（Pain Intensity） | `suppqspi.xpt` | 同上；示范了 `QSLOC = BACK`、`QSMETHOD`、`QSEVLINT` 及锚点 `SUPPQSPI` |
| `QSSW` | `qssw.xpt` | `SWLS`（Satisfaction With Life Scale） | `suppqssw.xpt` | 同上；**`QSSEQ` 在该受试者合并全部拆分文件（`QSCG`+`QSPI`+`QSSW`）后仍须唯一**（§4.1.7 Rule 3） |

> [!important] 拆域 4 条铁律（切勿踩坑！）
> 1. **物理名最多 4 字符**（如 `QSCG`/`QSPI`/`QSSW`），必须以 `QS` 开头；
> 2. **变量列 `DOMAIN` 仍固定填 `"QS"`**（**严禁**改成 `"QSCG"` 或 `"QSADAS"`）；
> 3. **变量前缀仍为 `QS`**（如 `QSSEQ`、`QSTESTCD`）；配套 `SUPP` 的 **`RDOMAIN` 仍填 `"QS"`**；
> 4. 拆分依据与数据集映射须写入 **Define-XML** 与 **cSDRG**（同时注意符合目标监管机构技术规范）。

---

## 3. 35 个标准变量全量规范表（Variables Spec 直接抄）

### 3.1 功能分组速记导航（4 组共 35 个）

| 分组 | 包含变量 | 数量 |
|---|---|---:|
| ① 标识类（Identifier） | `STUDYID`、`DOMAIN`、`USUBJID`、`QSSEQ`、`QSGRPID`、`QSSPID` | 6 |
| ② 主题与分类（Topic / Synonym / Grouping） | `QSTESTCD`、`QSTEST`、`QSCAT`、`QSSCAT` | 4 |
| ③ 结果、状态、方法与标志（Result / Variable / Record Qualifier） | `QSORRES`、`QSORRESU`、`QSSTRESC`、`QSSTRESN`、`QSSTRESU`、`QSSTAT`、`QSREASND`、`QSMETHOD`、`QSLOBXFL`、`QSBLFL`、`QSDRVFL` | 11 |
| ④ 访视、时间点与回顾区间（Timing） | `VISITNUM`、`VISIT`、`VISITDY`、`TAETORD`、`EPOCH`、`QSDTC`、`QSDY`、`QSTPT`、`QSTPTNUM`、`QSELTM`、`QSTPTREF`、`QSRFTDTC`、`QSEVLINT`、`QSEVINTX` | 14 |

### 3.2 官方物理顺序 35 变量逐字规范表（IG v3.4 Section 6.3.9.2，PDF p.324–326）

> 写 Excel Spec 想整列复制粘贴？直接打开：[QS_Variables_IG34.csv](../11_Spec模板库/QS_Variables_IG34.csv)（UTF-8 with BOM，Excel 双击不乱码）。

| # | Variable Name | 官方 Variable Label | Type | CT / Codelist / Format¹ | Role | Core | Spec 常用 Origin | 中文释义与 CDISC Notes 要点 |
|--:|---|---|---|---|---|---|---|---|
| 1 | `STUDYID` | Study Identifier | Char | — | Identifier | **Req** | Protocol | 研究唯一标识符；全库一致。 |
| 2 | `DOMAIN` | Domain Abbreviation | Char | `QS` | Identifier | **Req** | Assigned | 域两字符缩写，固定填 `QS`（拆域也不变）。 |
| 3 | `USUBJID` | Unique Subject Identifier | Char | — | Identifier | **Req** | Derived | 跨该产品所有研究及申报全局唯一的受试者编号；须与 [[DM_人口学]] 一致。 |
| 4 | `QSSEQ` | Sequence Number | **Num** | — | Identifier | **Req** | Derived | 受试者内确保记录唯一的序号（§4.1.7 Rule 3：拆域后在 `USUBJID` 内跨所有拆分文件合并后仍须唯一），可为任意有效数字。 |
| 5 | `QSGRPID` | Group ID | Char | — | Identifier | Perm | Assigned / Derived | 串联同受试者内一组相关记录（若 `QSCAT` 未含版本，可暂用于标识量表版本号）。 |
| 6 | `QSSPID` | Sponsor-Defined Identifier | Char | — | Identifier | Perm | CRF / eDT | 申办方参考编号，原文举例为问卷上的题号。 |
| 7 | `QSTESTCD` | Question Short Name | Char | `*` | **Topic** | **Req** | CRF / eDT | 题目短名（≤8 字符，字母/数字/下划线，不能以数字开头）；按各问卷**独立发布的 codelist** 取值。举例：`ADCCMD01`、`BPR0103`。 |
| 8 | `QSTEST` | Question Name | Char | `*` | **Synonym Qualifier** | **Req** | CRF / eDT | 题目全名（≤40 字符，超长截短并将全文写入 study metadata）；按各问卷专属 codelist。举例：`BPR01 - Emotional Withdrawal`。 |
| 9 | `QSCAT` | Category of Question | Char | `(QSCAT)` | Grouping Qualifier | **Req** | CRF / Assigned | 题目所属问卷名称（如 `ADAS-COG`、`MDS-UPDRS`）。**Req，严禁为空**。 |
| 10 | `QSSCAT` | Subcategory for Question | Char | `*` | Grouping Qualifier | Perm | CRF / Assigned | 问卷内进一步细分维度/子量表（非 CDISC CT 管控）。举例：`MENTAL HEALTH`、`DEPRESSION`、`WORD RECALL`。 |
| 11 | `QSORRES` | Finding in Original Units | Char | — | Result Qualifier | **Exp** | CRF / eDT | 原始接收或收集的回答（如 `RARELY`、`SOMETIMES`）。**当 code 值具备统计意义标准分时，`QSORRES` 须存文字 decode**，标准分放 `QSSTRESC`/`QSSTRESN`。 |
| 12 | `QSORRESU` | Original Units | Char | `(UNIT)` | **Variable Qualifier** | Perm | CRF / eDT | `QSORRES` 的原始采集单位（如分钟/秒或 VAS 单位 `mm`）。 |
| 13 | `QSSTRESC` | Character Result/Finding in Std Format | Char | — | Result Qualifier | **Exp** | Derived / CRF | 标准格式或标准单位下的字符结果（如分数 `"0"`、`"1"`）；数值型同时填入 `QSSTRESN`。 |
| 14 | `QSSTRESN` | Numeric Finding in Standard Units | **Num** | — | Result Qualifier | Perm | Derived | `QSSTRESC` 的数值版本，存放全部数值型结果或分数。 |
| 15 | `QSSTRESU` | Standard Units | Char | `(UNIT)` | **Variable Qualifier** | Perm | Derived / Assigned | `QSSTRESC`/`QSSTRESN` 的标准单位。 |
| 16 | `QSSTAT` | Completion Status | Char | `(ND)` | Record Qualifier | Perm | CRF / Assigned | 标记题目未做/未答（`NOT DONE`）；只要 `QSORRES` 有值就必须为空。 |
| 17 | `QSREASND` | Reason Not Performed | Char | — | Record Qualifier | Perm | CRF / Assigned | 题目未答原因（如 `SUBJECT REFUSED`），与 `QSSTAT = "NOT DONE"` 配套；**QRS 逻辑跳题亦须填本列**（4.5.1.2 例外）。 |
| 18 | **`QSMETHOD`** | **Method of Test or Examination** | **Char** | **`(QRSMTHOD)`** | **Record Qualifier** | **Perm** | **CRF / eDT** | **⭐ v3.4 新增！** 测试或检查方法，绑定可扩展 **`(QRSMTHOD)`（`C158113`）**；官方 `qspi.xpt` 示例为 `VISUAL ANALOG SCALE (100 MM)`。 |
| 19 | `QSLOBXFL` | Last Observation Before Exposure Flag | Char | `(NY)` | Record Qualifier | **Exp** | Derived | 操作性派生标志：`RFXSTDTC` 之前最后一条非缺失记录标 `"Y"`，否则为空。 |
| 20 | `QSBLFL` | Baseline Flag | Char | `(NY)` | Record Qualifier | Perm | Derived | 申办方定义基线标志（`"Y"` 或空）；仅为向后兼容保留，权威基线在 ADaM。 |
| 21 | `QSDRVFL` | Derived Flag | Char | `(NY)` | Record Qualifier | Perm | Derived | 派生记录标志（`"Y"` 或空），如非来自 CRF 的平均值或申办方操作派生子分数/总分；为 `"Y"` 时 `QSORRES` 可空。 |
| 22 | `VISITNUM` | Visit Number | **Num** | — | **Timing** | **Exp** | Protocol / Assigned | 临床访视编号（数值版），用于排序。 |
| 23 | `VISIT` | Visit Name | Char | — | **Timing** | Perm | Protocol / Assigned | 方案定义的临床访视名称。 |
| 24 | `VISITDY` | Planned Study Day of Visit | **Num** | — | **Timing** | Perm | Protocol / Derived | 基于 `DM.RFSTDTC` 的计划访视研究日。 |
| 25 | `TAETORD` | Planned Order of Element within Arm | **Num** | — | **Timing** | Perm | Protocol / Derived | 评估所属 Element 在 Arm 中的计划顺序。 |
| 26 | `EPOCH` | Epoch | Char | `(EPOCH)` | **Timing** | Perm | Derived | 评估日期所属试验阶段。*(注：IG 3.4 原文 Note 误印为 `physical exam finding`，按本域含义理解即可。)* |
| 27 | `QSDTC` | Date/Time of Finding | Char | `ISO 8601 datetime or interval` | **Timing** | **Exp** | CRF / eDT | 问卷日期时间。 |
| 28 | `QSDY` | Study Day of Finding | **Num** | — | **Timing** | Perm | Derived | 相对 `DM.RFSTDTC` 的整数研究日（无第 0 天）。 |
| 29 | `QSTPT` | Planned Time Point Name | Char | — | **Timing** | Perm | Protocol / CRF | 问卷应施测的计划时间点文字描述（如相对末次给药）。 |
| 30 | `QSTPTNUM` | Planned Time Point Number | **Num** | — | **Timing** | Perm | Protocol / Assigned | 计划时间点数值版，辅助排序。 |
| 31 | `QSELTM` | Planned Elapsed Time from Time Point Ref | Char | `ISO 8601 duration` | **Timing** | Perm | Protocol / Assigned | 相对 `QSTPTREF` 的计划经过时长（如 `-PT15M`、`PT8H`，非时刻）。 |
| 32 | `QSTPTREF` | Time Point Reference | Char | — | **Timing** | Perm | Protocol / Assigned | `QSELTM`/`QSTPTNUM`/`QSTPT` 参照的固定时间点（如 `PREVIOUS DOSE`、`PREVIOUS MEAL`）。 |
| 33 | `QSRFTDTC` | Date/Time of Reference Time Point | Char | `ISO 8601 datetime or interval` | **Timing** | Perm | CRF / Derived | 参照点 `QSTPTREF` 的实际日期时间。 |
| 34 | `QSEVLINT` | Evaluation Interval | Char | `ISO 8601 duration or interval` | **Timing** | Perm | CRF / Assigned | 题目回顾评估区间（ISO 8601 格式），如 `-P2Y` 表示“过去 2 年”。 |
| 35 | **`QSEVINTX`** | **Evaluation Interval Text** | **Char** | — | **Timing** | **Perm** | **CRF / Assigned** | **⭐ v3.4 新增！** 无法用 ISO 8601 表示的回顾区间文本，如 `LIFETIME`、`LAST NIGHT`、`RECENTLY`、`OVER THE LAST FEW WEEKS`。 |

> **说明**：① **v3.4 规范表已移除 `QSEVAL`**；② 虽然 35 列默认不含 `QSREPNUM`、`QSLOC`，但按 General Observation Class 规则在确实需要时可合法追加（例如 `qspi.xpt` 官方示范了 `QSLOC = BACK`，QRS Assump 5 说明了重复答题用 `--REPNUM`）。

### 3.3 易混变量对照

| 易混对 | 核心区别 |
|---|---|
| `QSCAT` vs `QSSCAT` | 问卷工具名称（Req，受 `(QSCAT)` CT 管控）vs 问卷内维度/子量表（Perm，非 CDISC CT 管控） |
| `QSORRES` vs `QSSTRESC` vs `QSSTRESN` | 原始选项文字（decode，如 `Slightly agree`）→ 标准字符分（`"5"`）→ 标准数值分（`5`） |
| `QSELTM` vs `QSEVLINT` vs `QSEVINTX` | 相对参照点时间偏移（`-PT15M`）vs ISO 回顾窗（`-P2Y`）vs 非 ISO 文字回顾窗（`LIFETIME`/`LAST NIGHT`） |
| `QSSTAT` vs `QSREASND` | 未答状态（仅 `NOT DONE` 或空）vs 未答/逻辑跳题原因 |
| `QSLOBXFL` vs `QSBLFL` vs `QSDRVFL` | 暴露前最后非缺失（Exp）/ 申办方基线（Perm）/ 操作性派生记录（Perm） |

---

## 4. 受控术语（CT）摘要与命名规则

| 变量 | Codelist Name | NCI Code | Extensible | 代表性提交值与使用要点 |
|---|---|---|---|---|
| `DOMAIN` | `DOMAIN` | `C66734` | Yes | 固定填 `QS`（拆域后依然为 `QS`） |
| `QSCAT` | `QSCAT`（Category of Questionnaire） | —（CDISC CT） | Yes | 如 `ADAS-COG`、`MDS-UPDRS`、`CGI`、`PI`、`SWLS`、`EQ-5D-5L`；全研究写法必须唯一 |
| `QSTESTCD` / `QSTEST` | 按问卷**独立发布**的 codelist | — | — | 见 CDISC CT 网页与 QRS Naming Rules；如 `SWLS0101`/`SWLS01-My Life is Close to Ideal`、`CGI0201`/`CGI02-Severity` |
| `QSMETHOD`（v3.4 新增） | `QRSMTHOD`（QRS Method） | `C158113` | Yes | 官方 `qspi.xpt` 示范值：`VISUAL ANALOG SCALE (100 MM)`；可扩展，务必核对锁定版 CT Submission Value |
| `QSORRESU` / `QSSTRESU` | `UNIT` | `C71620` | Yes | 如 `mm`、`min`、`sec`（多数分类问卷留空；见 [[CT_通用_基础受控术语]]） |
| `QSSTAT` | `ND` | `C66789` | No | 仅 `NOT DONE` 或空 |
| `QSLOBXFL` / `QSBLFL` / `QSDRVFL` | `NY` | `C66742` | No | **变量级约束**：仅允许 `Y` 或空（严禁填 `N`） |
| `EPOCH` | `EPOCH` | `C99079` | Yes | `SCREENING`、`RUN-IN`、`TREATMENT`、`FOLLOW-UP` |

---

## 5. 核心 Assumptions 与官方 Examples 精讲

### 5.1 QRS 共享 10 条 Assumptions（QS 无额外专属 Assumptions，PDF p.326–328）

IG 明确指出：*There are no additional QS-specific assumptions; all are included in the QRS Shared Assumptions.* 核心要点如下：

1. **`QSCAT` 与 `QSTESTCD`/`QSTEST`**：工具名放 `QSCAT`（参考 `(QSCAT)` 与 QRS Naming Rules）；题目短名/全名从各量表专属 codelist 获取。
2. **`QSSCAT`**：不在 CDISC CT 体系内，由对应 QRS supplement 管控。
3. **数值型标准响应**：仅在 CRF 说明、量表手册、工具网站或其他参考文档明确记录时才填入数值标准化分值。
4. **单题采集 vs 小计/总分派生（`QSDRVFL` 与 VLM 混合 Origin 铁律！）**：
   - CRF 上列出、手册/文献中有、或 eData 中已含的小计/总分均视为**采集数据**并纳入工具 CT（eData 特例可申请扩展 CT；**变换/插补后生成的总分一律放 ADaM**）。
   - **研究者手填**或**中心供应商/vendor 回传**的小计/总分：结果放 `QSORRES`/`QSSTRESC`/`QSSTRESN`，**`QSDRVFL` 为空**。
   - **申办方操作性后台派生**的小计/总分：**`QSDRVFL = "Y"`**，`QSORRES` 可空，`QSSTRESC`/`QSSTRESN` 放派生值。
   - **配合 Section 4.1.8.2（PDF p.26）**：同一列（如 `QSORRES`/`QSSTRESC`/`QSSTRESN`）同时存在单题采集值（`Collected`）与派生总分（`Derived`）时，**必须在 Define-XML 的 Value-Level Metadata（VLM）中分条目声明 `Origin`**！
5. **`--REPNUM`**：同一题目重复施测时按 `1, 2, ...` 连续编号（如追加 `QSREPNUM`）。
6. **版本管理**：版本号尽量体现在 `QSCAT` 中；否则通知 QRS Terminology Team，暂用 `QSGRPID` 标识，并在 Define-XML Comments（VLM for `QSCAT`）写明**版本**与**评分规则**。
7. **超长文本**：`QSTEST` >40 字符或 `QSORRES` >200 字符时截短有意义文本，全文记入 study metadata 与 aCRF。
8. **禁用 `QSEVAL` / `QSEVALID`**：**严禁用于 SDTM QRS 数据建模！** 确需区分自评/他评或评价者信息时放 `SUPPQS`。
9. **建模前必查 supplement**：访问 https://www.cdisc.org/standards/foundational/qrs 核查专属规范。
10. **一般不使用的 17 个限定词**：`--POS`、`--BODSYS`、`--ORNRLO`、`--ORNRHI`、`--STNRLO`、`--STNRHI`、`--STRNC`、`--NRIND`、`--XFN`、`--LOINC`、`--SPEC`、`--SPCCND`、`--LOC`、`--FAST`、`--TOX`、`--TOXGR`、`--SEV`。（注：特殊量表如 `qspi.xpt` 官方示例按需启用了 `QSLOC = BACK`。）

### 5.2 v3.4 新增：Section 4.5.1.2 两条 QRS 监管例外（PDF p.52，Appendix E p.454）

1. **保留 CRF 全部条目**：监管机构可能要求 `QS` 保留 **CRF 上的全部题目记录**（即使未显式问 Done/Not Done）；未答项填 `QSSTAT = "NOT DONE"`。
2. **逻辑跳题须填 `QSREASND`**：对于因问卷跳转规则而未作答的条目（**QRS logically skipped items**），必须保留记录并在 `QSREASND` 填入跳题原因（如 `LOGICALLY SKIPPED` 或具体跳题说明）。

### 5.3 官方 Example 1：生活满意度量表 `SWLS`〔IG p.328–329〕

**`qs.xpt`**（节选第 1 位受试者基线 `SWLS` 5 题，含 `QSLOBXFL = Y`；原文共 2 位受试者 10 行）

| STUDYID | DOMAIN | USUBJID | QSSEQ | QSTESTCD | QSTEST | QSCAT | QSORRES | QSSTRESC | QSSTRESN | QSLOBXFL | VISITNUM | QSDTC | QSDY |
|---|---|---|---:|---|---|---|---|---:|---|---:|---|---:|---:|
| CDISC01 | QS | CDISC01.100008 | 1 | SWLS0101 | SWLS01-My Life is Close to Ideal | SWLS | Slightly agree | 5 | 5 | Y | 1 | 2003-04-15 | 1 |
| CDISC01 | QS | CDISC01.100008 | 2 | SWLS0102 | SWLS01-My Life Conditions are Excellent | SWLS | Neither agree nor disagree | 4 | 4 | Y | 1 | 2003-04-15 | 1 |
| CDISC01 | QS | CDISC01.100008 | 3 | SWLS0103 | SWLS01-I Am Satisfied with My Life | SWLS | Agree | 6 | 6 | Y | 1 | 2003-04-15 | 1 |
| CDISC01 | QS | CDISC01.100008 | 4 | SWLS0104 | SWLS01-Have Gotten Important Things | SWLS | Disagree | 2 | 2 | Y | 1 | 2003-04-15 | 1 |
| CDISC01 | QS | CDISC01.100008 | 5 | SWLS0105 | SWLS01-Live Life Over Change Nothing | SWLS | Strongly disagree | 1 | 1 | Y | 1 | 2003-04-15 | 1 |

> **拆域配套亮点（Section 4.1.7.1，PDF p.24–26）**：
> - `qscg.xpt`（`QSCAT = CGI`）：`suppqscg.xpt` 用 `RDOMAIN = QS`、`IDVAR = QSCAT`、`IDVARVAL = CGI` 挂接问卷语言 **`QSLANG = GERMAN/FRENCH`**；
> - `qspi.xpt`（`QSCAT = PI`）：示范 **`QSMETHOD = "VISUAL ANALOG SCALE (100 MM)"`**、`QSEVLINT = "-PT24H"`、`QSLOC = "BACK"`；`suppqspi.xpt` 用 `QNAM = QSANTXLO`/`QSANTXHI`/`QSANVLLO`/`QSANVLHI` 记录疼痛刻度两端锚点文字与数值（`NO PAIN`/`WORST PAIN IMAGINABLE`、`0`/`100`）；
> - `qssw.xpt`（`QSCAT = SWLS`）：结构同上 `SWLS` 案例，`QSSEQ` 在 `USUBJID` 内跨 `QSCG`/`QSPI`/`QSSW` 全局唯一。

---

## 6. Spec 撰写与 SAS 编程派生实战

### 6.1 编写 QS Spec 的 5 张表必检清单（含 VLM 混合 Origin 示范！）

| Spec 工作表 | 必检项 |
|---|---|
| **`Datasets`** | 拆域时分别登记 `QSCG`/`QSPI`/`QSSW`（标注 `DOMAIN=QS`），Label ≤40 字符，Structure 与 Keys 精确对齐。 |
| **`Variables`** | 按 35 列规范表参考（`Req` 必有非空、`Exp` 必有、`Perm` 依研究是否包含该项决定，勿误解为固定 35 列）；**绝不包含 `QSEVAL`/`QSEVALID`**；**必须核对新增 `QSMETHOD`/`QSEVINTX`** 以及 **`QSLOBXFL` 的 Core 为 `Exp`**；7 个 Num 变量类型正确。 |
| **`Methods`** | 写明 `QSCAT`/`QSTESTCD` 映射、反向计分规则、单题 vs 总分 `QSDRVFL` 判定、逻辑跳题 `QSREASND` 填充、拆域策略及 `QSDY`/`QSLOBXFL` 算法。 |
| **`CodeLists`** | 绑定 `(QSCAT)`、`(QRSMTHOD)` `C158113`、`(UNIT)`、`(ND)`、`(NY)`、`(EPOCH)` 及各量表专属 `QSTESTCD`/`QSTEST` codelist（锁定 CT 版本）。 |
| **`ValueLevel`** | **重点**：① 为每个 `QSCAT` Comments 写明**版本号与评分规则**；② 同一变量同时含采集项与派生总分时，必须按 `QSTESTCD` 逐项拆开声明 **`Origin`**！ |

**Section 4.1.8.2 混合 `Origin`（VLM）Spec 写法示范**：

| Dataset | Variable | WhereClause（VLM 条件） | `Origin` | `QSDRVFL` | 备注 |
|---|---|---|---|---|---|
| `QS` | `QSORRES` | `QSTESTCD IN ('EQ5D0101'..'EQ5D0106')` | `Collected`（CRF/eDT） | 空 | 单题原始回答文字/VAS 数值 |
| `QS` | `QSSTRESC` / `QSSTRESN` | `QSTESTCD IN ('EQ5D0101'..'EQ5D0105')` | `Derived` | 空 | 由原始文字按评分手册映射为 1～5 分 |
| `QS` | `QSSTRESC` / `QSSTRESN` | `QSTESTCD = 'EQ5D01IX'`（后台派生总分/指数） | `Derived` | **`Y`** | 申办方操作性派生，`QSORRES` 可空 |

### 6.2 实战扩展案例（`EQ-5D-5L` + 派生总分 + `NOT DONE` / 逻辑跳题）

| USUBJID | QSSEQ | QSTESTCD | QSTEST | QSCAT | QSSCAT | QSORRES | QSSTRESC | QSSTRESN | QSMETHOD | QSEVINTX | QSDRVFL | QSSTAT | QSREASND | VISITNUM | QSDTC | QSDY |
|---|---:|---|---|---|---|---|---|---:|---|---|---|---|---|---:|---|---:|
| ABC-001-001 | 1 | EQ5D0101 | EQ5D01-Mobility | EQ-5D-5L | MOBILITY | No problems | 1 | 1 | | | | | | 2 | 2024-03-05 | 5 |
| ABC-001-001 | 2 | EQ5D0102 | EQ5D01-Self-care | EQ-5D-5L | SELF-CARE | Slight problems | 2 | 2 | | | | | | 2 | 2024-03-05 | 5 |
| ABC-001-001 | 3 | EQ5D0106 | EQ5D01-EQ VAS | EQ-5D-5L | GLOBAL HEALTH | 75 | 75 | 75 | VISUAL ANALOG SCALE (100 MM) | | | | | 2 | 2024-03-05 | 5 |
| ABC-001-001 | 4 | EQ5D01IX | EQ5D01-Index Score | EQ-5D-5L | SUMMARY | | 0.85 | 0.85 | | | **Y** | | | 2 | 2024-03-05 | 5 |
| ABC-001-001 | 5 | DEMO0102 | DEMO01-Follow-up Item | DEMO | DETAIL | | | | | PAST 7 DAYS | | **NOT DONE** | **LOGICALLY SKIPPED** | 2 | 2024-03-05 | 5 |

> *注：示例行 3 展示 `(QRSMTHOD)` 官方 Submission Value 形式，行 4 展示后台派生总分（`QSDRVFL='Y'`、`QSORRES` 空，VLM `Origin=Derived`），行 5 展示逻辑跳题（`QSSTAT='NOT DONE'` + `QSREASND='LOGICALLY SKIPPED'`）与 `QSEVINTX`（无法/未用 ISO duration 时的文字回顾窗）。*

### 6.3 SAS 核心映射与拆域代码骨架

```sas
/* 先编译《06_日期时间与ISO8601》§13.2 中的 %calc_sdtm_dy、%ig_time 和 %ig_pre。 */
/* 目的：构建符合 SDTMIG v3.4 的 QS，并示范按 QSCAT 拆域（严禁含 QSEVAL/QSEVALID） */
/* RAW_QS 含 STUDYID 和稳定的源行顺序 SRCID。CALC_SCORE 是按量表手册
   已核实的题目数值映射或派生分数，本例限无单位的数值评分题。
   DM 每个研究、受试者一行。 */
proc sort data=raw_qs out=_qs_in;
    by studyid usubjid;
run;
proc sort data=dm(keep=studyid usubjid rfstdtc rfxstdtc) out=_qs_dm;
    by studyid usubjid;
run;

data work.qs_all work.qs_review;
    length STUDYID $20 DOMAIN $2 USUBJID $40 QSGRPID QSSPID $40
           QSTESTCD $8 QSTEST $40 QSCAT $60 QSSCAT $40
           QSORRES QSSTRESC $200 QSORRESU QSSTRESU $20
           QSSTAT $8 QSREASND $200 QSMETHOD $60
           QSLOBXFL QSBLFL QSDRVFL $1 VISIT $40 QSDTC $40
           QSEVLINT $40 QSEVINTX $100;
    merge _qs_in(in=a) _qs_dm(in=b);
    by studyid usubjid;
    if a;
    domain='QS';
    if not b or missing(studyid) or missing(usubjid) or missing(qscat)
       or missing(qstestcd) or missing(srcid) then do;
        output work.qs_review;
        delete;
    end;

    /* 未知、评分未提供或结果与跳题状态冲突时保留原行待核。 */
    _skip=(skip_flag=1 or upcase(strip(raw_stat))='NOT DONE');
    if (_skip and (not missing(raw_orres) or derived_score_fl=1 or not missing(calc_score)))
       or (not _skip and (missing(calc_score) or
           (derived_score_fl ne 1 and missing(raw_orres))))
       or (derived_score_fl=1 and not missing(raw_orres)) then do;
        output work.qs_review;
        delete;
    end;

    call missing(qsorres,qsorresu,qsstresc,qsstresn,qsstresu,qsstat,
                 qsreasnd,qsdrvfl,qslobxfl);
    if _skip then do;
        qsstat='NOT DONE';
        qsreasnd=upcase(strip(raw_reasnd));
        if skip_flag=1 and missing(qsreasnd) then qsreasnd='LOGICALLY SKIPPED';
    end;
    else do;
        if derived_score_fl=1 then qsdrvfl='Y';
        else qsorres=strip(raw_orres);
        qsstresn=calc_score;
        qsstresc=strip(put(qsstresn,best32.));
    end;
    %calc_sdtm_dy(dtc=qsdtc,outdy=qsdy)
    %ig_pre(qsdtc,qsstresc,_pre)
    output work.qs_all;
run;

/* 以量表、子类和题目分组。同刻次序按已核实的源行顺序。 */
proc sort data=work.qs_all;
    by studyid usubjid qscat qsscat qstestcd _pre _obs_dt srcid;
run;
data work.qs_flag;
    set work.qs_all;
    by studyid usubjid qscat qsscat qstestcd _pre;
    if _pre and last._pre then qslobxfl='Y';
    drop _pre _obs_dt _skip rfstdtc rfxstdtc;
run;

/* 3. §4.1.7 Rule 3：先在合并后的完整 QS 内按 USUBJID 统一编排 QSSEQ，再按 QSCAT 拆域（确保跨表唯一！） */
proc sort data=work.qs_flag out=work.qs_seqed;
    by studyid usubjid qscat qsscat qstestcd visitnum qstptnum qsdtc srcid;
run;
data work.qs_seqed;
    set work.qs_seqed;
    by studyid usubjid;
    if first.usubjid then QSSEQ = 1;
    else QSSEQ + 1;
run;
/* 拆分前按合并全集确定变量、顺序、标签和字符长度，拆分后沿用。
   导出 XPT 时不要按每个子表各自缩短字段，否则可能触发 SD1116。
   本例的 SWLS 只演示单题。已核实的 PHQ-9 总分可用 PHQ0111、
   PHQ01-Total Score（C113887），不可把通用 TOTAL 套入任意量表。 */
%macro split_qs(cat_val=, out_ds=);
    data sdtm.&out_ds.(drop=raw_orres raw_stat raw_reasnd skip_flag derived_score_fl calc_score srcid);
        set work.qs_seqed(where=(QSCAT="&cat_val."));
    run;
%mend;
/* %split_qs(cat_val=CGI,  out_ds=qscg); */
/* %split_qs(cat_val=PI,   out_ds=qspi); */
/* %split_qs(cat_val=SWLS, out_ds=qssw); */
/* %split_qs(cat_val=PHQ-9,out_ds=qsph); */
```

---

## 7. 跨表一致性勾稽矩阵

| 关联域 | 关键勾稽规则（QC 必查） |
|---|---|
| [[DM_人口学]] | `QS.USUBJID ⊆ DM.USUBJID`；`QSDY` 依赖 `DM.RFSTDTC`；`QSLOBXFL` 依赖 `DM.RFXSTDTC`。 |
| [[SV_受试者访视]] / [[TV_试验访视]] | `VISITNUM`/`VISIT`/`VISITDY` 须与访视体系对齐；同访视多时点用 `QSTPT`/`QSTPTNUM` 区分。 |
| [[FT_功能测试]] / [[RS_疾病反应与临床分类]] | 严格按 QRS 官方归域（问卷 → QS、任务表现 → FT、反应/临床分类 → RS），禁跨域重复或混装。 |
| [[LB_实验室检查]] | 同构 Findings 域对照；实验室检验值不进 QS。 |
| [[AE_不良事件]] / [[CO_评论]] / [[RELREC_记录关系]] | 问卷触发报告的 AE 须独立进入 AE，需要显式关联时使用 `RELREC`。 |
| [[SUPP_补充限定]] | 拆域时 `SUPPQSCG`/`SUPPQSPI`/`SUPPQSSW` 的 **`RDOMAIN` 仍为 `"QS"`**；用于存语言 `QSLANG`、锚点 `QSANTXLO`/`QSANVLLO`、必要时的评价者信息及版本补充说明。 |
| ADaM `ADQS` | 复杂插补、较基线变化、权威基线（`ABLFL`）及应答者分析一律在 ADaM 完成。 |

---

## 8. 常见错误清单、Pinnacle 21 核查与 cSDRG 解释模板

1. **仍按 v3.3 的 34 变量表提交**：保留了已移除的 **`QSEVAL`**，或漏掉新增的 **`QSMETHOD`/`QSEVINTX`**，或把 **`QSLOBXFL`** 的 Core 仍写为 `Perm`（v3.4 为 `Exp`）。
2. **拆域时改坏 `DOMAIN` 或 `RDOMAIN`**：把 `qscg.xpt` 的 `DOMAIN` 写成 `QSCG`，或把 `suppqscg.xpt` 的 `RDOMAIN` 写成 `QSCG`（均必须保持 **`QS`**）。
3. **`QSORRES` 直接存数字分值丢掉原始文字**：如李克特量表直接放 `5` 而不放 `Slightly agree`，无法核对转录与反向计分。
4. **混合 `Origin` 未在 Define-XML 做 VLM 拆分**：单题为 `Collected`、总分为 `Derived`（`QSDRVFL = "Y"`），整列笼统填 `Collected` 会引发溯源质疑。
5. **把未答/逻辑跳题填成 `0` 分或直接删行**：`0` 是最低有效分而非缺失；违反 Section 4.5.1.2 两条 QRS 监管例外。
6. **`QSSTAT = "NOT DONE"` 却同时有结果，或 QRS 逻辑跳题漏填 `QSREASND`**（注：一般确认未做但未收集原因时通常留空 `QSREASND`，不可自造原因）。
7. **把 `QSCAT` 留空或写法不统一**：Req 变量空值触发 Error；混用 `EQ5D`/`EQ-5D-5L`。
8. **`QSTESTCD` 超 8 字符/不在专属 codelist；`QSTEST` 超 40 字符未截短**。
9. **`QSMETHOD` 使用非 `(QRSMTHOD)` 受控词或误填评分方法**。
10. **忽略反向计分题或量表版本/语言差异**：应在 cSDRG 记录所用 CT 版本、量表版本、施测语言与评分手册依据。
11. **cSDRG 必写要点**：拆域清单（如 `QSCG`/`QSPI`/`QSSW` 均属于 `DOMAIN=QS`）、各量表 `QSCAT`/版本/语言/计分规则、单题 vs 派生总分的 `QSDRVFL` 与 VLM `Origin` 说明、CRF 全条目保留与逻辑跳题 `QSREASND` 策略、`QSMETHOD` 与 `QSEVINTX` 启用情况、以及 `QSEVAL` 已移除的说明。

---

## 9. SDTMIG v3.4 vs v3.3 完整差异对照

| 变更项 | SDTMIG v3.3 | SDTMIG v3.4 | 升级动作 |
|---|---|---|---|
| **变量总数** | 34 个 | **35 个**（**`+QSMETHOD`、`+QSEVINTX`、`-QSEVAL`**） | 删 `QSEVAL`，评估并补齐 `QSMETHOD`/`QSEVINTX` |
| **新增 `QSMETHOD`** | 无 | Perm，Record Qualifier，绑定 **`(QRSMTHOD)`（`C158113`）** | 对齐锁定版 CT；如 `VISUAL ANALOG SCALE (100 MM)` |
| **新增 `QSEVINTX`** | 无 | Perm，Timing | 无法用 ISO 8601 duration 表达的回顾窗填此列 |
| **移除 `QSEVAL`** | 存在 | **移除**，QRS Assump 8 **禁 `--EVAL`/`--EVALID`** | 彻底删除；确需评价者放 `SUPPQS` |
| **`QSLOBXFL` Core** | Perm | **Exp** | Define-XML Core 必改 `Exp` 并确保派生逻辑 |
| **4.1.7.1 拆域示例** | 旧版示例 | 更新为 **`QSCG`/`QSPI`/`QSSW`** 与 **`SUPPQSCG`/`SUPPQSPI`/`SUPPQSSW`** | 按单 `QSCAT` 拆域，保持 `DOMAIN`/`RDOMAIN = "QS"` |
| **4.1.8.2 混合 `Origin`** | 笼统描述 | 明确以 **QS** 举例：单题采集 + 总分派生须用 **VLM** 声明 `Origin` | Define-XML `ValueLevel` 分项标注 |
| **4.5.1.2 监管例外** | 无 | **新增**：保留 CRF 全部条目；**逻辑跳题填 `QSREASND`** | ETL 保留跳过行并填 `QSREASND` |
| **域级版本号 / ISO 格式** | 有 / `ISO 8601` | **取消域级版本** / 细化为 `datetime or interval`、`duration` | 更新 Define-XML 头与格式声明 |
| **原文笔误提示** | — | `EPOCH` CDISC Notes 误印为 `physical exam finding` | Spec 中按 QS 实际含义表述 |

---

## 10. 原文页码速查（`SDTMIG_v3.4.pdf`）

| 章节 / 内容 | PDF 页码 |
|---|---|
| 3.2.1 Dataset-level Metadata（QS 行与默认 Key） | p.19 |
| 4.1.7.1 Example of Splitting Questionnaires（`QSCG`/`QSPI`/`QSSW` + `SUPP`） | p.24–26 |
| 4.1.8.2 Origin Metadata for Records（VLM 混合 `Origin`） | p.26 |
| 4.5.1.2 Tests Not Done（新增两条 QRS 监管例外） | p.52 |
| 6.3.9 QRS Domains 总述 | p.318 |
| 6.3.9.2 QS Description & Specification（35 变量，含 `QSMETHOD`/`QSEVINTX`） | p.324–326 |
| QS Assumptions（无专属，全引 QRS Shared Assumptions 1–10） | p.326–328 |
| QS Example 1：Satisfaction With Life Scale（`SWLS`） | p.328–329 |
| Appendix E：修订历史（4.1 拆域/Origin、4.5.1.2 例外、全局变更） | p.452–454 |

---

## 11. 进阶自测题（8 道，点击展开核对答案）

> [!question]- 题 1：SDTMIG v3.4 相比 v3.3，QS 域在变量集和 Core 上有哪些变化？
> 变量数从 34 增至 **35 个**：**新增 `QSMETHOD`**（Record Qualifier，Perm，`(QRSMTHOD)` `C158113`）和 **`QSEVINTX`**（Timing，Perm）；**移除 `QSEVAL`**（QRS Assump 8 严禁使用 `--EVAL`/`--EVALID`）；`QSLOBXFL` 的 Core 为 **`Exp`**。

> [!question]- 题 2：按 IG Section 4.1.7.1 把 `QS` 拆分为 `QSCG`、`QSPI`、`QSSW` 后，`DOMAIN`、`QSSEQ` 和 `SUPPQSCG.RDOMAIN` 分别怎么填？
> 三个物理数据集内的 **`DOMAIN` 都必须仍填 `"QS"`**；**`QSSEQ` 在同一研究同一受试者的全部拆分文件（`QSCG`+`QSPI`+`QSSW`）合并后仍须唯一**（如 `QSCG` 已用 `1`、`2`，`QSPI` 可用 `3` 或 `10`，不能再用 `1`）；`suppqscg.xpt` 的 **`RDOMAIN` 仍必须填 `"QS"`**（不是 `"QSCG"`）。

> [!question]- 题 3：同一列 `QSSTRESC`/`QSSTRESN` 里既有 CRF 收集的单题回答，又有申办方后台计算的总分（`QSDRVFL = "Y"`），Define-XML 怎么标注 `Origin`？
> 遵循 **Section 4.1.8.2**：不能在变量级笼统写死 `Collected` 或 `Derived`，必须在 Define-XML 的 **Value-Level Metadata（VLM）** 中按 `QSTESTCD` 逐项拆分，分别标注 `Collected` 与 `Derived`。

> [!question]- 题 4：问卷题干写着“过去 2 年内”和“一生中（Lifetime）”，分别应填入哪个时间变量？
> “过去 2 年内”能用 ISO 8601 duration 表达，填 **`QSEVLINT = "-P2Y"`**；“Lifetime”无法用 ISO 8601 duration 表达，填 **v3.4 新增的 `QSEVINTX = "LIFETIME"`**。

> [!question]- 题 5：5 级李克特量表中受试者勾选“Slightly agree”（评分手册对应 5 分），`QSORRES`、`QSSTRESC`、`QSSTRESN` 分别填什么？
> **`QSORRES = "Slightly agree"`**（保留原始 decode 文字）、**`QSSTRESC = "5"`**、**`QSSTRESN = 5`**。切忌把 `5` 直接写进 `QSORRES` 丢掉原始回答文本。

> [!question]- 题 6：第 3 题因为第 2 题选了“否”而按 CRF 跳转规则跳过（未显示给受试者），按 v3.4 Section 4.5.1.2 应该怎么处理？
> 监管机构可能要求 QRS 保留 CRF 全部条目，且 **QRS 逻辑跳题须填 `QSREASND`**：因此保留第 3 题记录，`QSORRES`/`QSSTRESC`/`QSSTRESN` 留空，**`QSSTAT = "NOT DONE"`**，**`QSREASND = "LOGICALLY SKIPPED"`**（或项目约定的跳题说明）。

> [!question]- 题 7：总分出现在 CRF 上由研究者手填，还是由中心供应商（vendor）直接回传，需要把 `QSDRVFL` 标成 `"Y"` 吗？
> **不需要。** 按 QRS Shared Assumption 4b-i，CRF 上研究者手填的总分或来自中心供应商/vendor 的总分均视作采集数据（放 `QSORRES`），**`QSDRVFL` 必须留空**；只有**申办方操作性后台派生**的小计/总分才标 **`QSDRVFL = "Y"`**。

> [!question]- 题 8：在 IG 3.4 的 `QS` 规范表中，`EPOCH` 的 CDISC Notes 有什么印刷小笔误？
> PDF p.325 `EPOCH` 的 Notes 误印为 `"Epoch associated with the observation date/time of the physical exam finding."`（复制自 PE 域忘记改词）；实际建模时按问卷 `QSDTC` 所属试验阶段理解即可。

---



**拆分后复核**　先从全部量表确定公共字段长度，再分别导出。逐文件压缩 QSCAT、QSORRES、QSTEST、QSTESTCD、VISIT 可能触发 SD1116。合并校验时同时检查 QSSEQ 在同一主体的全部分表中唯一、各分表的访视对应 SV，以及派生总分所需的题目在同一主体同一访视内齐备。

## 相关笔记

- [[00_SDTM教程总索引]]
- [[03_域的分类与数据集结构]]
- [[04_变量角色与Core属性]]
- [[05_变量命名与派生规则]]
- [[06_日期时间与ISO8601]]
- [[07_受控术语与编码]]
- [[CT_通用_基础受控术语]]
- [[DM_人口学]]
- [[SV_受试者访视]]
- [[TV_试验访视]]
- [[LB_实验室检查]]
- [[FT_功能测试]]
- [[RS_疾病反应与临床分类]]
- [[AE_不良事件]]
- [[FA_发现类About总论]]
- [[SUPP_补充限定]]
- [[RELREC_记录关系]]
- [[09_DefineXML与Pinnacle21]]
- [[10_版本差异_v3.3与v3.4]]
