---
title: DD 死亡详情（Death Details）
tags:
  - SDTM
  - SDTMIG34
  - 发现类
  - DD
  - Spec参考
category: 发现类域
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
related:
  - "[[00_SDTM教程总索引]]"
  - "[[DM_人口学]]"
  - "[[DS_处置]]"
  - "[[AE_不良事件]]"
  - "[[PR_操作与程序]]"
  - "[[RELREC_记录关系]]"
  - "[[SUPP_补充限定]]"
created: 2026-12-06
updated: 2026-12-20
---

# DD 死亡详情（Death Details）

> [!summary] 定位：写 DD Spec 的单点参考手册（无需再翻 IG 3.4）
> - DD 是**死亡原因与相关评估细节**的统一存放域（主要死因、次要死因、死亡地点、是否目击等）；它**不替代** `DM` 的死亡日期/标志、`DS` 的死亡处置，也**不汇总** `AE` 的致死事件。
> - **v3.4 重点变化**：**新增 Assumption 4**，正式引用 CDISC 官方 **`DD codetable`** 来约束 `DDTESTCD`/`DDTEST` 与对应响应代码表的映射关系；并同步细化 `DDDTC` 的 ISO 8601 格式标注。
> - 本文档完整收录 **SDTMIG v3.4 Section 6.3.2（PDF 第 183–185 页）** 与 Appendix E（PDF 第 456 页）的全部元数据、**12 个标准变量逐字规范**、核心 CT 代码表摘要、**5 条 Assumptions**、**2 个官方案例（含 `AE+DD+DS+RELREC` 四表联动）**、**Spec/SAS 实战与 P21/cSDRG 对照**。
> - Excel 可直接复制粘贴的 Spec 模板：[DD_Variables_IG34.csv](../11_Spec模板库/DD_Variables_IG34.csv)（12 个标准变量，UTF-8 with BOM）。

分类：发现类域 ｜ 总索引：[[00_SDTM教程总索引]] ｜ 相关：[[DM_人口学]]、[[DS_处置]]、[[AE_不良事件]]、[[PR_操作与程序]]、[[RELREC_记录关系]]、[[SUPP_补充限定]]

---

## 1. DD 定位与边界（放什么 / 不放什么）

**核心判准**：只有**专门的死亡详情 CRF 页面或死亡证明/裁定委员会收集到的死亡原因诊断与死亡细节评估**，才进 DD。

| ✅ 放 DD | ❌ 不放 DD（应放哪里） |
|---|---|
| 主要死因（`PRCDTH`）、次要死因（`SECDTH`） | 受试者死亡日期与死亡标志（`DTHDTC`、`DTHFL`） → [[DM_人口学]] |
| 死亡地点（`LOCDTH`，如 `HOME`、`HOSPITAL`） | 导致死亡的不良事件（`AESDTH="Y"`、`AEOUT="FATAL"`） → [[AE_不良事件]] |
| 是否目击死亡等其他细节评估（按 CT 与 `DD codetable`） | 死亡作为研究退出/处置事件（`DSDECOD="DEATH"`） → [[DS_处置]] |
| 治疗相关性结果分类（`DDRESCAT`）与评估者角色（`DDEVAL`） | **尸检操作及尸检发现结果** → 操作进 [[PR_操作与程序]]，发现进对应发现域（如 [[MI_显微镜发现]] / [[LB_实验室检查]]）（Assumption 3） |
| 死因未知时的显式记录（`DDORRES="UNKNOWN"`） | 死亡事件大段自由文本叙述 → [[CO_评论]]（或 `SUPPDD` 放额外属性如死亡证明编号） |

> [!note] 零基础提示：同一个人死亡，为什么会同时出现在 DM、DS、AE、DD 四个域？
> - **DM** 回答“**死了没、哪天死的**”（受试者级 `DTHFL`、`DTHDTC`）；
> - **DS** 回答“**是否因死亡退出/结束研究**”（处置事件 `DSCAT="DISPOSITION EVENT"`, `DSDECOD="DEATH"`）；
> - **AE** 回答“**哪个不良事件导致了死亡**”（不良事件 `AESDTH="Y"`, `AEOUT="FATAL"`）；
> - **DD** 回答“**死亡原因诊断与细节是什么**”（发现类 `PRCDTH`、`SECDTH`、`LOCDTH`）。
> 四域各司其职，通过 `USUBJID` 勾稽；如需精确说明“哪条 AE / DS 记录对应哪条 DD 死因”，使用 [[RELREC_记录关系]] 显式建立记录级关联。

---

## 2. 数据集级元数据与物理结构（Datasets Spec 直接抄）

| 元数据属性 | 标准取值 | 备注 |
|---|---|---|
| Dataset Name | `DD` | 域缩写大写 |
| Filename | `dd.xpt` | SAS Transport V5 文件名小写 |
| Dataset Label | `Death Details` | ≤40 字符 |
| Class | `FINDINGS` | 发现类 |
| Structure | `One record per finding per subject` | 每个受试者每条死亡详情发现一行 |
| Purpose | `Tabulation` | 制表数据集 |
| Repeating | `Yes` | 同一死亡受试者通常有多行（主要死因/次要死因/地点等） |
| IsReferenceData | `No` | 受试者级数据 |
| Primary Keys | `STUDYID`, `USUBJID`, `DDTESTCD`, `DDDTC` | ⚠️ **取自 IG 3.4 §3.2.1**（注意包含 `DDDTC`） |
| 是否有 `--SEQ` | **有**，`DDSEQ`（`Num`, `Req`） | 受试者内唯一 |
| 配套数据集 | `SUPPDD`（`suppdd.xpt`） | 仅在有非标准补充字段时生成 |
| 标准变量总数 | **12 个** | **Req 6 / Exp 3 / Perm 3**；**Char 10 / Num 2**（仅 `DDSEQ`、`DDDY` 为 Num） |
| 变量前缀 | `DD` | 除 `STUDYID`/`DOMAIN`/`USUBJID` 外 |

> [!tip] DD 没有 `DDORRESU`、`DDSTRESN`、`DDSTRESU`、`DDSTAT`
> 死亡详情基本是分类或文字描述，无需数值化与单位变量；“不知道死因”时官方示例直接建记录并填 `DDORRES="UNKNOWN"`、`DDSTRESC="UNKNOWN"`，因此也不使用 `DDSTAT`。

---

## 3. 12 个标准变量全量规范表（Variables Spec 直接抄）

> 写 Excel Spec 想整列复制粘贴？直接打开：[DD_Variables_IG34.csv](../11_Spec模板库/DD_Variables_IG34.csv)（UTF-8 with BOM，Windows Excel 双击不乱码）。

| # | Variable Name | 官方 Variable Label | Type | CT / Codelist / Format¹ | Role | Core | Spec 常用 Origin | 中文释义与 CDISC Notes 细则 |
|---:|---|---|---|---|---|---|---|---|
| 1 | `STUDYID` | Study Identifier | Char | — | Identifier | **Req** | Protocol | 研究唯一编号；全库所有域一致。 |
| 2 | `DOMAIN` | Domain Abbreviation | Char | `DD` | Identifier | **Req** | Assigned | 两字符域缩写，固定填 `"DD"`。 |
| 3 | `USUBJID` | Unique Subject Identifier | Char | — | Identifier | **Req** | Derived | 跨研究/申报唯一受试者编号；须存在于 `DM` 且对应 `DM.DTHFL="Y"`。 |
| 4 | `DDSEQ` | Sequence Number | **Num** | — | Identifier | **Req** | Derived | 域内受试者级唯一序号，可为任意有效数字。 |
| 5 | `DDTESTCD` | Death Detail Assessment Short Name | Char | `(DTHDXCD)` | **Topic** | **Req** | Assigned / CRF | 死亡详情评估短名，≤8 字符、不能以数字开头、仅含字母/数字/下划线。例：`"PRCDTH"`、`"SECDTH"`。 |
| 6 | `DDTEST` | Death Detail Assessment Name | Char | `(DTHDX)` | **Synonym Qualifier** | **Req** | Assigned / CRF | `DDTESTCD` 对应的长名称，≤40 字符。例：`"Primary Cause of Death"`、`"Secondary Cause of Death"`。 |
| 7 | `DDORRES` | Result or Finding as Collected | Char | — | Result Qualifier | Exp | CRF | 原始收集的评估结果（注意 Label 为 `as Collected`）。响应值 codelist 关联见 `DD codetable`。 |
| 8 | `DDSTRESC` | Character Result/Finding in Std Format | Char | — | Result Qualifier | Exp | Derived / CRF | 从 `DDORRES` 复制或标准化后的字符结果。例：`CHF` → `CONGESTIVE HEART FAILURE`。 |
| 9 | `DDRESCAT` | Result Category | Char | `*` | **Variable Qualifier** | Perm | CRF / Assigned | 结果分类。例：`"TREATMENT RELATED"`、`"NONTREATMENT RELATED"`、`"UNDETERMINED"`、`"ACCIDENTAL"`。 |
| 10 | `DDEVAL` | Evaluator | Char | `(EVAL)` | Record Qualifier | Perm | CRF / Assigned | 提供评估的人员/委员会角色（如 `"INVESTIGATOR"`、`"ADJUDICATION COMMITTEE"`）。 |
| 11 | `DDDTC` | Date/Time of Collection | Char | `ISO 8601 datetime or interval` | **Timing** | Exp | CRF | 死亡诊断或死亡详情评估数据的**收集日期时间**（ISO 8601）。**不一定是死亡日期！** |
| 12 | `DDDY` | Study Day of Collection | **Num** | — | **Timing** | Perm | Derived | 基于 `DDDTC` 与 `DM.RFSTDTC` 计算的收集研究日（整数，无第 0 天）。 |

> **IG 原文表注说明**：¹ `*` 表示可能受控术语约束；`(CODELIST)` 表示绑定 CDISC/NCI 官方代码表；`ISO 8601 datetime or interval` 为 v3.4 细化标注。

---

## 4. 固定受控术语（CT）与 `DD codetable` 摘要

| # | Codelist Name | NCI Code | Extensible | 对应 DD 变量 | 常见 Submission Value | Decode / 含义 | 硬约束与避坑 |
|---:|---|---|---|---|---|---|---|
| 1 | `DOMAIN` | `C66734` | Yes | `DOMAIN` | `DD` | Death Details | 本域固定值 `DD` |
| 2 | `DTHDXCD` | `C116108` | **Yes** | `DDTESTCD` | `PRCDTH` | Primary Cause of Death / 主要死因 | IG Example 1 & 2 使用 |
| | | | | | `SECDTH` | Secondary Cause of Death / 次要死因 | IG Example 1 使用；多条次要死因用 `DDSEQ` 区分 |
| | | | | | `LOCDTH` | Location of Death / 死亡地点 | IG Example 1 使用 |
| | | | | | `DTHAUTOP`（核查当期 CT） | Autopsy Performed / 是否尸检（指示项） | ⚠️ 仅当锁定 CT 存在且只记录“是否做了尸检”的指示器时核实使用；**尸检发现本身严禁进 DD**（Assumption 3） |
| 3 | `DTHDX` | `C116107` | **Yes** | `DDTEST` | `Primary Cause of Death` 等 | 与 `DTHDXCD` 一一对应 | ≤40 字符 |
| 4 | `EVAL` | `C78735` | **Yes** | `DDEVAL` | `INVESTIGATOR`、`ADJUDICATION COMMITTEE` | 研究者、裁定委员会 | 填**角色**，不填具体姓名或日期 |

> [!important] v3.4 新增要点：`DD codetable` 官方映射表
> **SDTMIG v3.4 Assumption 4** 明确规定：DD 的检验项（`DDTESTCD`/`DDTEST`）与对应的**响应值（`DDORRES`/`DDSTRESC`）代码表**是分开维护的，两者之间的配对规则发布在官方 **`DD codetable`** 中（[CDISC Controlled Terminology](https://www.cdisc.org/standards/terminology/controlled-terminology)）。写 Spec 时应下载项目锁定日期对应的 `DD codetable` 核查每个 `DDTESTCD` 允许的响应值 codelist（如是/否型、地点型、自由文本型等）。

---

## 5. IG 3.4 官方 5 条 Assumptions 逐条精讲（PDF p.184）

| 编号 | 主题 | 官方规则核心内容与 Spec 落地要求 |
|---|---|---|
| **1** | 多死因与额外细节 | 死因可能不止一个，可拆分为主要死因（primary）、次要死因（secondary）或其他合适分类；也可包含死亡地点、是否目击（witnessed）等细节。切勿把多个死因拼成一个字符串塞入同一行。 |
| **2** | 不替代/不汇总其他域 | 死亡详情通常收集于专门 CRF 页。**DD 不用于汇总其他域的标准变量**（如 `AE.AEOUT`、`AE.AESDTH`、`DS.DSTERM`）。与其他域中死亡相关记录的关联应使用 [[RELREC_记录关系]]。 |
| **3** | **不含尸检数据** | DD **不用于存放尸检（autopsy）获得的数据**。尸检属于操作程序（procedure），通常会伴随多种发现，应按 [[PR_操作与程序]] 及其配套发现域（如 [[MI_显微镜发现]] / [[LB_实验室检查]]）处理。 |
| **4** | **v3.4 新增：`DD codetable`** | DD 的 tests 与 responses 各有独立 codelist；二者之间的关联关系在官方 **`DD codetable`** 中说明（`https://www.cdisc.org/standards/terminology/controlled-terminology`）。 |
| **5** | 一般不使用的限定词 | 允许按需补充通用 Identifier、Timing 或 Findings 限定词，但以下一般不用：`--MODIFY`, `--POS`, `--BODSYS`, `--ORNRLO`, `--ORNRHI`, `--STNRLO`, `--STNRHI`, `--STNRC`, `--NRIND`, `--NAM`, `--LOINC`, `--SPEC`, `--SPCCND`, `--LOBXFL`, `--BLFL`, `--FAST`, `--DRVFL`, `--TOX`, `--TOXGR`, `--SEV`。 |

---

## 6. 核心难点深度剖析

### 6.1 四域死亡信息严格勾稽分工图

```text
                       受试者 ABC12301001 于 2011-01-10 突发心源性死亡
                                            │
        ┌───────────────────┬───────────────┴───────────────┬───────────────────┐
        ▼                   ▼                               ▼                   ▼
   DM (受试者级)       DS (处置事件)                   AE (不良事件)        DD (死亡详情发现)
  • DTHFL = "Y"      • DSCAT="DISPOSITION EVENT"     • AESDTH = "Y"       • DDTESTCD = "PRCDTH"
  • DTHDTC =         • DSDECOD = "DEATH"             • AEOUT  = "FATAL"   • DDORRES/DDSTRESC =
    "2011-01-10"     • DSTERM  = "SUDDEN CARDIAC     • AETERM = "SUDDEN     "SUDDEN CARDIAC DEATH"
                       DEATH"                          CARDIAC DEATH"     • DDDTC = "2011-01-12"
                     • DSSTDTC = "2011-01-10"        • AEENDTC="2011-01-10"  (评估/收集日≠死亡日!)
                            │                               │                   │
                            └───────────────────────────────┴───────────────────┘
                                        RELREC: 同一 RELID = 1 显式链接
```

### 6.2 `DDDTC` vs `DM.DTHDTC`：绝对不要混淆！

- **`DM.DTHDTC`**：实际**死亡发生**的日期时间（例如 `2011-01-10`）。
- **`DD.DDDTC`**：死亡原因诊断/死亡详情评估**被收集**的日期时间（例如 `2011-01-12`，评估晚于死亡 2 天）。
- 原文 CDISC Notes 明确警示：*"This is not necessarily the date of death."* **`DDDY` 是基于 `DDDTC` 计算的收集研究日**，而不是死亡日研究日。

### 6.3 `DDRESCAT`、`DDEVAL` 与医学编码的处理

- **`DDRESCAT`**：修饰结果的分类（如 `TREATMENT RELATED` / `NONTREATMENT RELATED` / `UNDETERMINED` / `ACCIDENTAL`），**不要**把“主要/次要”或心血管/呼吸系统分类塞进 `DDRESCAT`。
- **`DDEVAL`**：仅在主观判定场景（如研究者、终点裁定委员会）填写 `(EVAL)` 角色；直接誊抄死亡证明且无评估角色时可留空。
- **多来源差异与 MedDRA/ICD 编码**：若死亡证明与研究者判定结论不一致，可拆成多条记录并用 `DDEVAL`（或 `SUPPDD` 来源说明）区分，并在 cSDRG 中交代优先级。DD 无标准 `DDDECOD`/`DDBODSYS` 列，若项目需编码死因，可置于 `SUPPDD` 而不要擅自加列。

---

## 7. IG 3.4 官方 2 个 Examples 全量精编（PDF p.184–185）

### Example 1：主要死因、次要死因、死亡地点与 `UNKNOWN` 场景

`dd.xpt`

| Row | STUDYID | DOMAIN | USUBJID | DDSEQ | DDTESTCD | DDTEST | DDORRES | DDSTRESC | DDDTC |
|---:|---|---|---|---:|---|---|---|---|---|
| 1 | ABC123 | DD | ABC12301001 | 1 | PRCDTH | Primary Cause of Death | SUDDEN CARDIAC DEATH | SUDDEN CARDIAC DEATH | 2011-01-12 |
| 2 | ABC123 | DD | ABC12301001 | 2 | LOCDTH | Location of Death | HOME | HOME | 2011-01-12 |
| 3 | ABC123 | DD | ABC12301002 | 1 | PRCDTH | Primary Cause of Death | UNKNOWN | UNKNOWN | 2011-03-15 |
| 4 | ABC123 | DD | ABC12301002 | 2 | LOCDTH | Location of Death | UNKNOWN | UNKNOWN | 2011-03-15 |
| 5 | ABC123 | DD | ABC12301023 | 1 | PRCDTH | Primary Cause of Death | CARDIAC ARRHYTHMIA | CARDIAC ARRHYTHMIA | 2011-09-09 |
| 6 | ABC123 | DD | ABC12301023 | 2 | SECDTH | Secondary Cause of Death | CHF | CONGESTIVE HEART FAILURE | 2011-09-09 |
| 7 | ABC123 | DD | ABC12301023 | 3 | LOCDTH | Location of Death | MEMORIAL HOSPITAL | HOSPITAL | 2011-09-09 |

**要点解读**：
- Row 3–4：死因或地点未知时仍建记录并填 `UNKNOWN`，以区分“未知”与“漏收”。
- Row 6–7：`CHF` 标准化为 `CONGESTIVE HEART FAILURE`，`MEMORIAL HOSPITAL` 标准化为 `HOSPITAL`，展现 `DDORRES` 与 `DDSTRESC` 的分工。

### Example 2：`AE` + `DD` + `DS` + `RELREC` 四表联动

1. **`ae.xpt`**（致死不良事件）

| Row | STUDYID | DOMAIN | USUBJID | AESEQ | AETERM | AESTDTC | AEENDTC | AEDECOD | AEBODSYS | AEOUT | AESER | AESDTH |
|---:|---|---|---|---:|---|---|---|---|---|---|---|---|
| 1 | ABC123 | AE | ABC12301001 | 6 | SUDDEN CARDIAC DEATH | 2011-01-10 | 2011-01-10 | SUDDEN CARDIAC DEATH | CARDIOVASCULAR SYSTEM | FATAL | Y | Y |

2. **`dd.xpt`**（主要死因诊断，收集日期 `2011-01-12` 晚于死亡日 `2011-01-10`）

| Row | STUDYID | DOMAIN | USUBJID | DDSEQ | DDTESTCD | DDTEST | DDORRES | DDSTRESC | DDDTC |
|---:|---|---|---|---:|---|---|---|---|---|
| 1 | ABC123 | DD | ABC12301001 | 1 | PRCDTH | Primary Cause of Death | SUDDEN CARDIAC DEATH | SUDDEN CARDIAC DEATH | 2011-01-12 |

3. **`ds.xpt`**（死亡处置事件，`DSSTDTC = DSDTC = 2011-01-10`）

| Row | STUDYID | DOMAIN | USUBJID | DSSEQ | DSTERM | DSDECOD | DSCAT | DSDTC | DSSTDTC |
|---:|---|---|---|---:|---|---|---|---|---|
| 1 | ABC123 | DS | ABC12301001 | 1 | INFORMED CONSENT OBTAINED | INFORMED CONSENT OBTAINED | PROTOCOL MILESTONE | 2011-01-02 | 2011-01-02 |
| 2 | ABC123 | DS | ABC12301001 | 2 | RANDOMIZED | RANDOMIZED | PROTOCOL MILESTONE | 2011-01-03 | 2011-01-03 |
| 3 | ABC123 | DS | ABC12301001 | 3 | SUDDEN CARDIAC DEATH | DEATH | DISPOSITION EVENT | 2011-01-10 | 2011-01-10 |

4. **`relrec.xpt`**（三域通过同一 `RELID = 1` 绑定）

| Row | STUDYID | RDOMAIN | USUBJID | IDVAR | IDVARVAL | RELTYPE | RELID |
|---:|---|---|---|---|---|---|---|
| 1 | ABC123 | DS | ABC12301001 | DSSEQ | 3 | | 1 |
| 2 | ABC123 | AE | ABC12301001 | AESEQ | 6 | | 1 |
| 3 | ABC123 | DD | ABC12301001 | DDSEQ | 1 | | 1 |

---

## 8. Spec 撰写与 SAS 编程派生实战手册

### 8.1 编写 DD Spec 的 5 张表必检清单

| Spec 工作表 | 必检项 |
|---|---|
| **`Datasets`** | Label = `Death Details`；Class = `FINDINGS`；Structure = `One record per finding per subject`；Keys = **`STUDYID, USUBJID, DDTESTCD, DDDTC`**。 |
| **`Variables`** | 12 列物理顺序对齐；`DDSEQ`、`DDDY` 为 `Num`，其余 10 个为 `Char`；Label 精确使用 `Result or Finding as Collected` 等 IG 原文。 |
| **`Methods`** | 写明 `DDTESTCD`/`DDTEST` 映射、`DDSTRESC` 标准化规则（及 `UNKNOWN` 处理）、`DDDTC` 来源（区分于 `DM.DTHDTC`）、与 `AE`/`DS` 的 `RELREC` 策略。 |
| **`CodeLists`** | `DTHDXCD`(`C116108`)、`DTHDX`(`C116107`)、`EVAL`(`C78735`)，并核查官方 **`DD codetable`** 响应值约束。 |
| **`ValueLevel`** | 按 `DDTESTCD` 逐项指定 `DDORRES`/`DDSTRESC` 的允许值或代码表引用。 |

### 8.2 SAS 派生核心模板（中文注释）

```sas
/* DD 死亡详情核心派生示例：标准化结果、UNKNOWN 显式保留与收集研究日计算 */
data dd_prep;
    length studyid $20 domain $2 usubjid $40
           ddtestcd $8 ddtest $40 ddorres ddstrsc_tmp ddstresc $200
           ddrescat $40 ddeval $40 dddtc $40;
    set raw_dd;

    domain = 'DD';

    /* 1. 仅按原始收集值映射，未知值明确保留 UNKNOWN */
    ddorres = strip(raw_result);
    if missing(ddorres) and upcase(strip(unk_fl)) = 'Y' then ddorres = 'UNKNOWN';

    /* 2. 标准化结果（项目示例映射，实际按 Spec 字典表 join） */
    ddstrsc_tmp = upcase(ddorres);
    select (ddstrsc_tmp);
        when ('CHF')               ddstresc = 'CONGESTIVE HEART FAILURE';
        when ('MEMORIAL HOSPITAL') ddstresc = 'HOSPITAL';
        otherwise                  ddstresc = ddstrsc_tmp;
    end;

    /* 3. 计算收集研究日 DDDY（基于 DDDTC，不是 DM.DTHDTC；无第 0 天） */
    if index(strip(dddtc), '/') = 0 and prxmatch('/^\d{4}-\d{2}-\d{2}(T\d{2}(:\d{2}(:\d{2}(\.\d+)?)?)?(Z|[+-]\d{2}:\d{2})?)?$/', strip(dddtc)) and index(strip(rfstdtc), '/') = 0 and prxmatch('/^\d{4}-\d{2}-\d{2}(T\d{2}(:\d{2}(:\d{2}(\.\d+)?)?)?(Z|[+-]\d{2}:\d{2})?)?$/', strip(rfstdtc)) then do;
        _dddt = input(substr(strip(dddtc), 1, 10), ?? yymmdd10.);
        _rfdt = input(substr(strip(rfstdtc), 1, 10), ?? yymmdd10.);
        if not missing(_dddt) and not missing(_rfdt) then
            dddy = _dddt - _rfdt + (_dddt >= _rfdt);
    end;

    drop ddstrsc_tmp;
run;

/* 4. 建议按主要死因 → 次要死因 → 地点 → 其他顺序编号 DDSEQ */
proc sort data=dd_prep;
    by studyid usubjid dddtc ddtestcd ddorres;
run;

data dd;
    set dd_prep;
    by studyid usubjid;
    if first.usubjid then ddseq = 0;
    ddseq + 1;
run;
```

---

## 9. 与其他域的跨表一致性勾稽矩阵

| 关联域 | 关键勾稽规则（QC 必查） |
|---|---|
| [[DM_人口学]] | `DD` 中出现的每个 `USUBJID` 在 `DM` 中必须满足 **`DM.DTHFL = "Y"`**；若 `DM.DTHDTC` 有值，核对 `DD.DDDTC ≥ DM.DTHDTC`（评估通常不早于死亡日，例外须核查）。`DDDY` 基于 `DM.RFSTDTC`。 |
| [[DS_处置]] | 死亡受试者通常在 `DS` 有一条 `DSDECOD="DEATH"`、`DSCAT="DISPOSITION EVENT"` 的记录；`DS.DSSTDTC` 应与 `DM.DTHDTC` 一致；必要时用 `RELREC` 与 `DD` 绑定。 |
| [[AE_不良事件]] | 若死亡由 AE 引起，`AE` 中应有 `AEOUT="FATAL"` 且 `AESDTH="Y"` 的记录，其 `AEENDTC` 应与 `DM.DTHDTC` 一致或合理接近；与 `DD` 死因逻辑相符，用 `RELREC` 链接。 |
| [[PR_操作与程序]] | 尸检操作进 `PR`，尸检发现进相应发现类域（如 [[MI_显微镜发现]] / [[LB_实验室检查]]），不进 `DD`。 |
| [[RELREC_记录关系]] | 显式记录 `DS` ↔ `AE` ↔ `DD` 对应死亡记录之间的关系（见 IG Example 2）。 |
| [[SUPP_补充限定]] / [[CO_评论]] | 死亡证明编号、额外编码或备注放 `SUPPDD`；自由文本叙述放 `CO`。 |

---

## 10. 常见错误清单 + Pinnacle 21 核查对照与 cSDRG 解释模板

> **SD1253**　死亡详情行应能追溯到同一研究、同一受试者的死亡证据。核对 DM.DTHFL、DTHDTC 及处置记录。DD 的采集或评估时间不能自动代替死亡日期，不能仅凭 DD 存在就回写 DM。

| 典型问题 / P21 提示方向 | 常见触发原因 | 真错？ / 处理方案与 cSDRG 话术 |
|---|---|---|
| **DD 有记录但 `DM.DTHFL ≠ "Y"`** | 漏更新 `DM` 死亡标志或受试者过滤错误 | **真错，必改**。核查死亡状态并在四域（`DM`/`DS`/`AE`/`DD`）闭环修正。 |
| **直接把 `DM.DTHDTC` 填入 `DD.DDDTC`** | 混淆死亡日与评估/收集日 | **真错，必改**。`DDDTC` 应取死亡详情实际收集/评估日期。 |
| **Primary Key 重复警告（同一受试者多条 `SECDTH`）** | 同一受试者同次评估存在 2 个及以上次要死因 | **常见合理警告**。在 cSDRG 说明：*"Multiple SECDTH records on the same DDDTC represent multiple contributing/secondary causes of death, uniquely identified by DDSEQ."* |
| **把尸检结果明细写入 `DD`** | 忽略 Assumption 3 限制 | **真错，必改**。尸检操作转入 `PR`，发现转入对应发现类域。 |
| **擅自新增 `DDDECOD` / `DDSTAT` / `DDAUTOPSY` 列** | 未按 IG 12 变量规范建模 | **真错，必改**。非标准字段进 `SUPPDD`。 |
| **`DDTESTCD` 不在 `(DTHDXCD)` 或响应不符合 `DD codetable`** | 自造 `CAUSE1` 等非标词，或未核查 v3.4 `DD codetable` | **真错/需审阅**。优先采用官方 `C116108` 术语；合理扩展须在 Define-XML 与 cSDRG 说明。 |
| **`DDORRES` 有值但 `DDSTRESC` 为空** | 遗漏派生 Exp 变量 `DDSTRESC` | **真错，必改**。无须标准化时也须原样复制至 `DDSTRESC`。 |

---

## 11. SDTMIG v3.4 vs v3.3 完整差异清单（含 Appendix E p.456）

| 变更项 | SDTMIG v3.3 | SDTMIG v3.4 | Spec 升级动作 |
|---|---|---|---|
| **Assumptions 新增** | 4 条 Assumptions | **新增 Assumption 4：正式引用官方 `DD codetable`**（原第 4 条顺延为第 5 条） | 按锁定版本核对 `DD codetable` 中 test 与 response codelist 的配对关系。 |
| **ISO 8601 格式标注** | 笼统写 `ISO 8601` | `DDDTC` 细化为 `ISO 8601 datetime or interval` | 同步更新 Variables Spec 与 Define-XML。 |
| **变量清单与结构** | 12 变量 | **无变化**（仍为 12 变量；Key = `STUDYID, USUBJID, DDTESTCD, DDDTC`） | 复核 `(DTHDXCD)`/`(DTHDX)`/`(EVAL)` CT 版本及 TS 版本声明 `SDTIGVER=3.4`。 |

---

## 12. 原文页码速查与进阶自测题

### 12.1 原文页码速查（`SDTMIG_v3.4.pdf`）

| 内容 | PDF 页码 |
|---|---|
| §3.2.1 `DD` Dataset-level Metadata（Primary Keys） | 18 |
| §6.3.2 `DD` 概述与 12 变量 Specification 表 | 183 |
| `DD` Assumptions 1–5（含 v3.4 新增 Assumption 4 `DD codetable`） | 184 |
| `DD` Example 1（主/次死因、地点、`UNKNOWN`） | 184 |
| `DD` Example 2（`AE` + `DD` + `DS` + `RELREC` 联动） | 184–185 |
| Appendix E（v3.4 相对 v3.3 DD 修订历史） | 456 |

### 12.2 进阶自测题（6 题，点击展开答案）

> [!question]- 题 1：SDTMIG v3.4 相对 v3.3 对 DD 域最核心的修订是什么？
> **新增 Assumption 4**，明确指出 DD 的 tests 与 responses 使用各自独立的 codelist，并引用 CDISC 官方 **`DD codetable`** 来规定二者之间的关联。变量总数仍为 12 个。

> [!question]- 题 2：受试者 2024-05-18 死亡，研究者 2024-05-20 在死亡详情页填写了主要死因。`DM.DTHDTC` 和 `DD.DDDTC` 分别填什么？
> `DM.DTHDTC = "2024-05-18"`（实际死亡日期），`DD.DDDTC = "2024-05-20"`（死亡详情**评估/收集**日期）。`DD.DDDY` 必须基于 `DDDTC` 计算。

> [!question]- 题 3：同一受试者死亡时，`DM`、`DS`、`AE`、`DD` 四个域分别承担什么职责？如何做记录级关联？
> `DM` 记录受试者级死亡事实（`DTHFL="Y"`、`DTHDTC`）；`DS` 记录死亡处置事件（`DSDECOD="DEATH"`）；`AE` 记录致死不良事件（`AESDTH="Y"`、`AEOUT="FATAL"`）；`DD` 记录死因诊断与死亡细节（`PRCDTH`/`SECDTH`/`LOCDTH`）。跨表记录级关联通过 **`RELREC`** 使用同一 `RELID` 完成。

> [!question]- 题 4：尸检（autopsy）发现的心肌梗死面积、肺部病理切片结果应该放进 `DD` 吗？
> **绝对不能。** Assumption 3 明确规定 DD 不包含尸检数据。尸检操作应按 **`PR`**（操作与程序）处理，尸检发现则按性质进入对应发现类域（如 `MI`/`LB`）。

> [!question]- 题 5：某受试者确认死亡但死因和死亡地点均未知，DD 里该怎么处理？需要用 `DDSTAT="NOT DONE"` 吗？
> 不需要（DD 标准规范中不含 `DDSTAT`）。参照 IG Example 1 Row 3–4，应建记录并显式填 **`DDORRES="UNKNOWN"`、`DDSTRESC="UNKNOWN"`**，以区别于“未收集”。

> [!question]- 题 6：在 `DD` 官方 §3.2.1 规范中，Dataset Primary Keys 包含哪几个变量？如果一个受试者同日有两条 `SECDTH` 记录怎么办？
> 官方 Primary Keys 为 **`STUDYID, USUBJID, DDTESTCD, DDDTC`**。同日有多条次要死因（`SECDTH`）时，每条保持唯一 `DDSEQ`，并在 **cSDRG** 中说明多条次要死因导致主键警告属合法业务情形。

---

## 相关笔记

- [[00_SDTM教程总索引]]
- [[03_域的分类与数据集结构]]
- [[04_变量角色与Core属性]]
- [[05_变量命名与派生规则]]
- [[06_日期时间与ISO8601]]
- [[07_受控术语与编码]]
- [[DM_人口学]]
- [[DS_处置]]
- [[AE_不良事件]]
- [[PR_操作与程序]]
- [[MI_显微镜发现]]
- [[LB_实验室检查]]
- [[CO_评论]]
- [[SUPP_补充限定]]
- [[RELREC_记录关系]]
- [[09_DefineXML与Pinnacle21]]
- [[10_版本差异_v3.3与v3.4]]
