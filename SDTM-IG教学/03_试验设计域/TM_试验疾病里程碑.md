---
title: TM 试验疾病里程碑（Trial Disease Milestones）
tags:
  - SDTM
  - SDTMIG34
  - 试验设计域
  - TM
  - Spec参考
category: 试验设计域
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
related:
  - "[[00_SDTM教程总索引]]"
  - "[[SM_受试者疾病里程碑]]"
  - "[[TV_试验访视]]"
  - "[[TD_试验疾病评估]]"
  - "[[TA_试验臂]]"
  - "[[TE_试验元素]]"
  - "[[TS_试验汇总]]"
  - "[[AE_不良事件]]"
  - "[[CE_临床事件]]"
  - "[[MH_病史]]"
  - "[[SUPP_补充限定]]"
created: 2026-12-06
updated: 2026-12-20
---

# TM 试验疾病里程碑（Trial Disease Milestones）

> [!summary] 定位：写 TM Spec 的单点参考手册（无需再翻 IG 3.4）
> - TM 是整个试验的**“疾病里程碑词典”**：**每种会触发数据收集的疾病里程碑类型一行**，写清类型名（`MIDSTYPE`）、可判定定义（`TMDEF`）及同一受试者能否重复发生（`TMRPT`）。不含任何受试者数据与日期。
> - 本文档完整收录 **SDTMIG v3.4 Section 7.3.3（PDF 第 415 页）**、**Section 5.4 SM 联动规范（PDF 第 84–86 页）** 及 **Appendix E（PDF p.453, 458）** 的全部元数据、**5 个全 `Req` 字符变量逐字规范**（含 **v3.4 核心变更：`TM.TMDEF` Role 从 `Rule` 改为 `Variable Qualifier`**）、`(NY)` 封闭码表硬约束、**2 条 Assumptions**、**官方糖尿病示例及 `SM`+`MH`+`CE` 全链路联动还原**与 P21/cSDRG 话术。
> - Excel 可直接复制粘贴的 Spec 模板：[TM_Variables_IG34.csv](../11_Spec模板库/TM_Variables_IG34.csv)（UTF-8 with BOM，5 个标准变量）。

分类：试验设计域 ｜ 总索引：[[00_SDTM教程总索引]] ｜ 实际对照域：[[SM_受试者疾病里程碑]] ｜ 相关：[[TV_试验访视]]、[[TD_试验疾病评估]]、[[MH_病史]]、[[CE_临床事件]]、[[AE_不良事件]]

---

## 1. TM 定位、核心概念与边界（放什么 / 不放什么）

> [!note] 零基础提示：TM 是“字典”，SM 是“日记”
> - **疾病里程碑（Disease Milestone）**官方定义：*"observations or activities anticipated to occur in the course of the disease under study, and which trigger the collection of data"*（研究疾病病程中预期会发生、并触发数据收集的观察或活动）。
> - **TM（字典）**：每种类型一行，定义“低血糖事件是什么、能不能重复”。
> - **SM（日记）**：每个受试者每次发生一行，记录“受试者 001 在 2013-09-01 发生了一次低血糖（`MIDS = HYPO1`）”。

**典型疾病里程碑场景**：
- 糖尿病：初次诊断（`DIAGNOSIS`）、低血糖事件（`HYPOGLYCEMIC EVENT`）；
- 多发性硬化：复发（`RELAPSE`）；
- 镰状细胞病：血管闭塞危象（`VASO-OCCLUSIVE CRISIS`）；
- 肿瘤：疾病进展（`DISEASE PROGRESSION`）、开始后续抗肿瘤治疗。

| ✅ 放 TM | ❌ 不放 TM（应放哪里） |
|---|---|
| 方案明确定义为疾病里程碑、且触发额外数据收集/访视的**类型**（每类型一行） | 受试者实际发生的里程碑实例、起止日期、研究日 → [[SM_受试者疾病里程碑]] |
| **研究开始前**预期已发生的里程碑类型（如糖尿病初次诊断） | 普通不良事件、非里程碑临床事件、常规病史 → [[AE_不良事件]]、[[CE_临床事件]]、[[MH_病史]] |
| **研究期间**预期发生的里程碑类型（如低血糖事件、肿瘤进展） | 由里程碑触发的额外到院安排（条件访视）→ [[TV_试验访视]] |
| 里程碑的可判定定义（`TMDEF`）与单受试者可重复性（`TMRPT`） | 疾病评估固定节律变化 → [[TD_试验疾病评估]] |
| | `MIDS`（属 SM）、`USUBJID`、`SMSTDTC`、`MILOC`/`MISTRESC`/`MISEV`（v3.4 无此三列） |

---

## 2. 数据集级元数据与物理结构（Datasets Spec 直接抄）

| 元数据属性 | 标准取值 | 备注 |
|---|---|---|
| Dataset Name | `TM` | 域缩写大写 |
| Filename | `tm.xpt` | SAS Transport V5 文件名小写 |
| Dataset Label | `Trial Disease Milestones` | ≤40 字符 |
| Class | `TRIAL DESIGN` | 试验设计类（IG 表中写 `Trial Design`） |
| Structure | `One record per Disease Milestone type` | 每种疾病里程碑类型一行 |
| Purpose | `Tabulation` | 制表数据集 |
| Repeating | `Yes` | 多数研究 1～4 行，少见超过 10 行 |
| IsReferenceData | `Yes` | 试验级参考数据（不含 `USUBJID`） |
| Primary Keys | `STUDYID`, `MIDSTYPE` | 唯一主键 |
| 是否有 `--SEQ` | **无** | 不设 `TMSEQ` |
| 允许追加变量 | 无 | 严禁把 SM 的 `MIDS` 或非标列 `MILOC`/`MISTRESC`/`MISEV` 加进 TM |
| 标准变量总数 | **5 个** | **Req 5（全部必填！）**；**Char 5 / Num 0**（全部为字符型） |
| 域级版本号 | **已移除** | IG 3.4 Appendix E §2.5（p.453）移除了旧版域级版本号 |

---

## 3. 5 个标准变量逐字规范表（Variables Spec 直接抄）

> Excel 直接复制粘贴：[TM_Variables_IG34.csv](../11_Spec模板库/TM_Variables_IG34.csv)（UTF-8 with BOM，Windows Excel 双击不乱码）。

顺序严格按 **SDTMIG v3.4 Section 7.3.3（PDF p.415）**——**全部 5 个变量均为 `Req` 且均为 `Char`**：

| # | Variable Name | 官方 Variable Label | Type | CT / Codelist / Format¹ | Role | Core | Spec 常用 Origin | 官方 CDISC Notes 完整细则与中文说明 |
|---:|---|---|---|---|---|---|---|---|
| 1 | `STUDYID` | Study Identifier | Char | — | Identifier | **Req** | Protocol | `Unique identifier for a study.` 全库所有域取值必须完全一致。 |
| 2 | `DOMAIN` | Domain Abbreviation | Char | `TM` | Identifier | **Req** | Assigned | `Two-character abbreviation for the domain, which must be TM.` 固定大写 `"TM"`。 |
| 3 | `MIDSTYPE` | Disease Milestone Type | Char | — | **Topic** | **Req** | Protocol / Assigned | `The type of disease milestone. Example: "HYPOGLYCEMIC EVENT".` 无标准 CT（申办方自定义）；TM 内唯一且须与 `SM.MIDSTYPE` **逐字一致**。 |
| 4 | `TMDEF` | Disease Milestone Definition | Char | — | **`Variable Qualifier`** | **Req** | Protocol | **`IG 3.4 关键变更`**：Role 从 `Rule` 改为 **`Variable Qualifier`**（修饰 `MIDSTYPE`，Appendix E p.458）。须写清可判定的阈值与边界条件。 |
| 5 | `TMRPT` | Disease Milestone Repetition Indicator | Char | `(NY)` | Record Qualifier | **Req** | Protocol / Assigned | `Indicates whether this is a disease milestone that can occur only once ("N") or a type of disease milestone that can occur multiple times ("Y").` |

> **IG 原文表注说明**：¹ `(NY)` 表示直接绑定 CDISC/NCI 官方封闭代码表 `C66742`。

### 3.1 易混变量辨析

| 容易混的点 | 正确理解 |
|---|---|
| `MIDSTYPE` vs `MIDS` | `MIDSTYPE` 是**类型名**（TM 和 SM 共有，用于关联）；`MIDS` 是**实例名**（如 `DIAG`、`HYPO1`，**只存在于 SM 及源域 MH/CE 等**）。 |
| `TMDEF` Role | 在 v3.4 中是 **`Variable Qualifier`**（修饰 `MIDSTYPE`），**不再是 `Rule`**！ |
| `MILOC`/`MISTRESC`/`MISEV` | 在 v3.4 的 **TM 和 SM 规范表中均不存在**，绝不可凭旧资料硬加。 |
| `TMRPT` 判断对象 | 问“**单个受试者**能否发生多次”，不是问“全研究能否发生多次”。 |

---

## 4. 受控术语（CT）与变量级硬约束

| 变量 | Codelist Name | NCI Code | Extensible | Submission Value | 变量级硬约束与避坑 |
|---|---|---|---|---|---|
| `DOMAIN` | `DOMAIN` | `C66734` | Yes | `TM` | TM 中**固定只取 `TM`**（勿写 `TMILE`、`MILESTONE`）。 |
| `TMRPT` | `NY` | `C66742` | **No** | **`Y`**（可重复）/ **`N`**（单次） | ⚠️ **变量级更严**：仅允许 `Y` 或 `N`！严禁填 `U`、`NA`、`YES`、`NO`、`1`、`0` 或留空。 |
| `MIDSTYPE` | 无标准 CT | — | — | 申办方自定义 | 建议全大写简洁英文短语（如 `DIAGNOSIS`、`HYPOGLYCEMIC EVENT`）；在 Define-XML 中列出完整取值清单并说明与 `SM` 逐字一致。 |
| `TMDEF` | 无标准 CT | — | — | 自由文本 | 应包含具体数值阈值（如 `glucose level below 3.9 mmol/L`），勿只写 `"see protocol"` 或 `"threshold level"`。 |

---

## 5. IG 3.4 官方 2 条 Assumptions 精讲（PDF p.415）

| 编号 | 主题 | 官方规则核心内容与 Spec 落地要求 |
|---|---|---|
| **1** | 里程碑可发生在研究前或研究期间 | 疾病里程碑既可能是**研究开始前**就预期发生的（如疾病初次诊断 `DIAGNOSIS`），也可能是**研究期间**预期发生的（如低血糖事件 `HYPOGLYCEMIC EVENT`）。特定受试者的实际发生记录统一放在 [[SM_受试者疾病里程碑]]。 |
| **2** | 一类型一行 + 定义放 `TMDEF` | TM 为**每种疾病里程碑类型**包含 1 行记录；该类型的完整定义放在 `TMDEF`。 |

---

## 6. 核心难点深度剖析：TM ↔ SM ↔ 源域（MH/CE 等）精确联动

### 6.1 `SM`（Section 5.4，PDF pp. 84–86）的 10 个变量速览

| `SM` 变量 | 类型 | Role | Core | 与 `TM` 的联动关系 |
|---|---|---|---|---|
| `STUDYID`, `DOMAIN`, `USUBJID` | Char | Identifier | Req | `DOMAIN='SM'`；`USUBJID ∈ DM.USUBJID` |
| `SMSEQ` | Num | Identifier | Req | 受试者内按时间顺序分配的唯一序号 |
| **`MIDS`** | Char | **Topic** | Req | **实例名**：受 **`TM.TMRPT`** 直接约束（见下表） |
| **`MIDSTYPE`** | Char | Record Qualifier | Req | **外键**：必须**逐字等于 `TM.MIDSTYPE`** |
| `SMSTDTC` / `SMENDTC` | Char | Timing | Exp | 实例实际起止时间（ISO 8601）；`SMSTDTC` 是关键日期 |
| `SMSTDY` / `SMENDY` | Num | Timing | Exp | 对应研究日（部分日期如 `2005-10` 时必须为空） |

### 6.2 `TM.TMRPT` 对 `SM.MIDS` 的精确约束规则

| `TM.TMRPT` | 同一 `USUBJID + MIDSTYPE` 在 `SM` 允许条数 | `SM.MIDS` 命名规则（SM Assumption 2） | 示例 |
|---|---|---|---|
| **`N`**（单次） | **最多 1 条** | 可直接等于 `MIDSTYPE` 或其缩写（**不加序号**） | `DIAG`（对应 `DIAGNOSIS`） |
| **`Y`**（可重复） | **可多条** | 通常取 `MIDSTYPE` 缩写，并**必须以从 1 开始按时间顺序递增的序号结尾** | `HYPO1`, `HYPO2`, `HYPO3` |

### 6.3 源域如何标记疾病里程碑（`MIDS` vs `RELMIDS`/`MIDSDTC`）

```text
  TM (字典, 试验级)              SM (日记, 受试者级)                    源域 (MH / CE / FA 等)
  ───────────────────           ─────────────────────────────         ──────────────────────────
  MIDSTYPE = "DIAGNOSIS"   ◄─── MIDSTYPE = "DIAGNOSIS"                mh.xpt (MHEVDTYP="DIAGNOSIS")
  TMRPT = "N"                   MIDS = "DIAG"                  ◄───── MIDS = "DIAG" (本身即里程碑)
                                SMSTDTC = "2005-10"                   (无需 RELMIDS / MIDSDTC)

  MIDSTYPE = "HYPOGLYCEMIC ◄─── MIDSTYPE = "HYPOGLYCEMIC EVENT"       ce.xpt (CECAT="HYPOGLYCEMIC EVENT")
              EVENT"            MIDS = "HYPO1" / "HYPO2"       ◄───── MIDS = "HYPO1" / "HYPO2"
  TMRPT = "Y"                   SMSTDTC = "2013-09-01T11:00"          (关联收集的其他域才用 RELMIDS/MIDSDTC)
```

> [!tip] 为什么要区分 `MIDS` 与 `RELMIDS`？
> - 源记录**本身就是**该疾病里程碑（如 `MH` 诊断记录、`CE` 低血糖记录）→ 直接挂 **`MIDS`**，**不需要** `RELMIDS` 和 `MIDSDTC`（IG §5.4 Example 1）。
> - 其他伴随采集的检查记录（如低血糖发生时触发的一条 `LB` 血糖测定或 `CM` 救治用药）→ 使用 `RELMIDS` 指向对应的 `MIDS`。

---

## 7. IG 3.4 官方 Example 1 + `SM`/`MH`/`CE` 全链路还原（PDF pp. 415, 85–86）

### 7.1 `tm.xpt`（官方 §7.3.3 Example 1，PDF p.415）

| STUDYID | DOMAIN | MIDSTYPE | TMDEF | TMRPT |
|---|---|---|---|---|
| XYZ | TM | `DIAGNOSIS` | Initial diagnosis of diabetes, the first time a physician told the subject they had diabetes | `N` |
| XYZ | TM | `HYPOGLYCEMIC EVENT` | Hypoglycemic Event, the occurrence of a glucose level below (threshold level) | `Y` |

> *注：IG 原文特意提醒，真实申报项目的 `TMDEF` 必须写出**具体阈值**（如 `below 3.9 mmol/L (70 mg/dL)`），不要照抄占位词 `(threshold level)`。*

### 7.2 对应 `sm.xpt`（官方 §5.4 Example 1，PDF p.85）

| STUDYID | DOMAIN | USUBJID | SMSEQ | MIDS | MIDSTYPE | SMSTDTC | SMENDTC | SMSTDY | SMENDY |
|---|---|---|---:|---|---|---|---|---:|---:|
| XYZ | SM | 001 | 1 | `DIAG` | `DIAGNOSIS` | `2005-10` | | | |
| XYZ | SM | 001 | 2 | `HYPO1` | `HYPOGLYCEMIC EVENT` | `2013-09-01T11:00` | | 25\* | |
| XYZ | SM | 001 | 3 | `HYPO2` | `HYPOGLYCEMIC EVENT` | `2013-09-24T08:48`\* | | 50 | |
| XYZ | SM | 002 | 1 | `DIAG` | `DIAGNOSIS` | `2010-05-15` | | -1046\* | |

### 7.3 对应源域 `mh.xpt` 与 `ce.xpt`（官方 §5.4 Example 1，PDF pp. 85–86）

**`mh.xpt`（关键列）**：

| USUBJID | MHSEQ | MHTERM | MHDECOD | MHEVDTYP | MHPRESP | MHOCCUR | MHDTC | MHSTDTC | MIDS |
|---|---:|---|---|---|---|---|---|---|---|
| 001 | 1 | TYPE 2 DIABETES | Type 2 diabetes mellitus | `DIAGNOSIS` | Y | Y | 2013-08-06 | `2005-10` | **`DIAG`** |
| 002 | 1 | TYPE 2 DIABETES | Type 2 diabetes mellitus | `DIAGNOSIS` | Y | Y | 2013-08-06 | `2010-05-15` | **`DIAG`** |

**`ce.xpt`（关键列）**：

| USUBJID | CESEQ | CETERM | CEDECOD | CECAT | CEPRESP | CEOCCUR | CESTDTC | CEENDTC | MIDS |
|---|---:|---|---|---|---|---|---|---|---|
| 001 | 1 | HYPOGLYCEMIC EVENT | Hypoglycaemia | `HYPOGLYCEMIC EVENT` | Y | Y | `2013-09-01T11:00` | `2013-09-01T14:30`\* | **`HYPO1`** |
| 001 | 2\* | HYPOGLYCEMIC EVENT | Hypoglycaemia | `HYPOGLYCEMIC EVENT` | Y | Y | `2013-09-24T08:48`\* | `2013-09-24T10:00` | **`HYPO2`** |

> [!warning] IG 3.4 原文 `SM`/`CE` 示例中的 4 项排印及复算提示（\*标注）
> 1. `sm.xpt` Row 3（p.85）正文误写 `SMDY`（应为 `SMSTDY`），且时间印作 `8:48`（缺前导零，标准 ISO 8601 应为 `08:48`）。
> 2. `ce.xpt` Row 2（p.86）`CESEQ` 误印为 `1`（主键冲突，应为 `2`）。
> 3. `ce.xpt` Row 1（p.86）`CEENDTC` 印作 `2013-09-01T2:30`（缺前导零且早于开始时间 11:00，疑为 `14:30` 或次日 `02:30` 笔误）。
> 4. `sm.xpt` 原文 `SMSTDY` 存在 IG 3.4 官方算术不一致：由 `mh.xpt`（`MHDTC=2013-08-06`, `MHDY=1`）反推 `RFSTDTC=2013-08-06`，Row 2（`2013-09-01`）应为 `27`（原文印 `25`）、Row 4（`2010-05-15`）应为 `-1179`（原文印 `-1046`），与 [[SM_受试者疾病里程碑]] 勘误一致。

---

## 8. Spec 撰写与 SAS 编程派生实战手册

### 8.1 编写 TM Spec 的 5 张表必检清单

| Spec 工作表 | 必检项 |
|---|---|
| **`Datasets`** | Dataset=`TM`、Label=`Trial Disease Milestones`、Class=`TRIAL DESIGN`、Structure=`One record per Disease Milestone type`、Keys=`STUDYID, MIDSTYPE`、IsReferenceData=`Yes`。 |
| **`Variables`** | 严格 5 列物理顺序，**全部为 `Req` 且全部为 `Char`**；**`TMDEF` Role 标为 `Variable Qualifier`**（**切勿标 `Rule`**）。 |
| **`Methods`** | 写明每种里程碑的方案来源、可判定阈值及与 `SM`/源域（如 `MH`/`CE`）的对应规则。 |
| **`CodeLists`** | `DOMAIN` 固定 `TM`；`TMRPT` 绑定 `(NY)` `C66742` 并注明仅限 `Y`/`N`；`MIDSTYPE` 列明申办方自定义取值清单。 |
| **`ValueLevel`** | 无。 |

### 8.2 SAS 创建 `TM` 及与 `SM` 双向勾稽模板

```sas
data sdtm.tm;
    length STUDYID $20 DOMAIN $2 MIDSTYPE $40 TMDEF $200 TMRPT $1;
    STUDYID  = "ABC-001";
    DOMAIN   = "TM";
    MIDSTYPE = "DIAGNOSIS";
    TMDEF    = "Initial diagnosis of type 2 diabetes mellitus by a physician.";
    TMRPT    = "N";
    output;

    MIDSTYPE = "HYPOGLYCEMIC EVENT";
    TMDEF    = "Documented glucose level below 3.9 mmol/L (70 mg/dL), with or without symptoms.";
    TMRPT    = "Y";
    output;
run;

proc sort data=sdtm.tm nodupkey;
    by STUDYID MIDSTYPE;
run;

/* QC 必查 1：SM.MIDSTYPE 必须全部在 TM.MIDSTYPE 中存在 */
proc sql;
    title "QC1: SM 中存在但 TM 中未定义的 MIDSTYPE";
    select distinct s.MIDSTYPE
    from sdtm.sm as s
    left join sdtm.tm as t
      on s.MIDSTYPE = t.MIDSTYPE
    where missing(t.MIDSTYPE);

    /* QC 必查 2：TMRPT='N' 时同一受试者同类型不得超过 1 条 */
    title "QC2: 违反 TMRPT='N' 单次约束的 SM 记录";
    select s.USUBJID, s.MIDSTYPE, count(*) as n_cnt
    from sdtm.sm as s
    inner join sdtm.tm as t
      on s.MIDSTYPE = t.MIDSTYPE and t.TMRPT = "N"
    group by s.USUBJID, s.MIDSTYPE
    having count(*) > 1;
quit;
```

---

## 9. 与其他域的跨表一致性勾稽矩阵

| 关联域 | 关键勾稽规则（QC 必查） |
|---|---|
| [[SM_受试者疾病里程碑]] | **核心联动**：`SM.MIDSTYPE ⊆ TM.MIDSTYPE`（逐字一致）；`TM.TMRPT='N'` ⇒ SM 同 `USUBJID + MIDSTYPE` 最多 1 条（`MIDS` 无序号）；`TM.TMRPT='Y'` ⇒ SM 同 `USUBJID + MIDSTYPE` 可多条（`MIDS` 按时间序号 `1,2…` 递增）。 |
| [[MH_病史]] / [[CE_临床事件]] | 源记录本身即疾病里程碑时，携带 `MIDS` 对应 `SM.MIDS`（不需 `RELMIDS`/`MIDSDTC`）。 |
| [[AE_不良事件]] | 同一临床事件若同时符合 AE 与里程碑定义（如严重低血糖），按方案约定分别记录安全性属性（AE）与里程碑时间线（SM），分析时严防重复计数。 |
| [[TV_试验访视]] | 里程碑触发额外到院时，TV 可建条件访视并在 `TVSTRL` 中写明对应触发条件。 |
| [[TD_试验疾病评估]] | 里程碑（如进展）若引发评估节律切换或再基线，由 TD 新建 `TDORDER` 行表达。 |
| [[TA_试验臂]] / [[TE_试验元素]] | 里程碑可能触发进入新 Epoch（如 Follow-up），但勿把 Epoch 名当作 `MIDSTYPE`。 |
| [[TS_试验汇总]] | 里程碑定义权威来源是 `TM`，勿在 TS 维护另一套矛盾定义。 |

---

## 10. 常见错误清单 + Pinnacle 21 核查对照与 cSDRG 解释模板

### 10.1 高频错误快速自查表

| 类别 | 典型错误 | 正确做法 |
|---|---|---|
| **角色** | 沿用 v3.3 旧习惯将 `TM.TMDEF` Role 标为 `Rule` | **v3.4 已改为 `Variable Qualifier`**（修饰 `MIDSTYPE`） |
| **结构** | 加 `MIDS`、`USUBJID`、`SMSTDTC` 或 `MILOC`/`MISTRESC`/`MISEV` | TM 严格仅 5 列；`MIDS` 在 SM；后三列在 v3.4 不存在 |
| **对齐** | TM 写 `HYPOGLYCEMIC EVENT`，SM 写 `Hypoglycemic Event` 或 `HYPO` | 两域 `MIDSTYPE` 大小写、空格必须逐字一致 |
| **重复性** | `TMRPT` 填 `YES`/`NO`/`1`/`0`；或按“全研究发生几次”误全填 `Y` | 仅限 `Y`/`N`；按**单个受试者**能否重复判断 |
| **定义** | `TMDEF` 照抄 `threshold level` 或写“见方案” | 写出具体可判定阈值（如 `< 3.9 mmol/L`）与时间范围 |
| **来源** | 从 `SM` 去重倒推 `TM`；或遗漏入组前发生的 `DIAGNOSIS` | 严格源自方案；允许包含研究前发生的里程碑 |

### 10.2 高频 Pinnacle 21（SDTMIG 3.4）核查提示与 cSDRG 说明模板

| 检查点（编号与级别以目标 P21 规则库为准） | 常见触发原因 | 是真错吗？ / 标准处理与 cSDRG 话术 |
|---|---|---|
| Define 元数据不一致 | `TMDEF` 的 Role 在 Define-XML 中仍写 `Rule` | **真错，必改**（v3.4 已变更为 `Variable Qualifier`，`Variable Qualified = MIDSTYPE`）。 |
| `CT2001`（非可扩展码表 `(NY)` 术语检查：`TMRPT` 非法值；具体规则号与级别以目标 P21 规则库为准） | 填了 `YES`/`NO`/`1`/`0` 或空值 | **真错，必改**。统一改为 `Y` 或 `N`。 |
| `SM.MIDSTYPE` 未在 `TM` 中定义 | 拼写/大小写不一致，或 SM 新增类型漏补 TM | **真错，必改**。统一字符串或补齐 TM 定义行。 |
| `TMRPT='N'` 但 SM 同受试者出现多条 | 重复判定错误或误将亚型混入同一 `MIDSTYPE` | **真错，必改**。核查方案后修正 `TMRPT` 或拆分子类型。 |
| `TM` 已定义但 `SM` 无记录（可解释） | 方案定义了里程碑（如复发），但研究期间无人发生 | **合法**。在 cSDRG 说明：*"TM includes protocol-defined milestone types; zero records in SM for [TYPE] indicates no subjects experienced this milestone prior to cutoff."* |

---

## 11. SDTMIG v3.4 vs v3.3 完整差异清单（含 Appendix E p.458）

| 变更项 | SDTMIG v3.3 | SDTMIG v3.4 | Spec 升级动作 |
|---|---|---|---|
| **★ `TM.TMDEF` 变量 Role** | **`Rule`** | **`Variable Qualifier`**（Variable Qualified = **`MIDSTYPE`**） | **必改！** 更新 Variables Spec、Define-XML 与 P21 配置中的 `TMDEF` Role。 |
| **域级版本号** | `Trial Design, Version 1.0` 等 | **移除域级版本号**（Appendix E §2.5 p.453） | 仅保留 TS 中 `SDTIGVER=3.4`、`SDTMVER=2.0`。 |
| **关联域 `SM` 备注** | 旧版 `USUBJID` 备注 | 仅统一 `SM.USUBJID` CDISC Notes 描述（Appendix E p.455） | 无结构变化；复核 `TM` ↔ `SM` ↔ 源域 `MIDS` 映射。 |
| **变量总数 / 结构 / 主键** | 5 个变量，每类型一行 | **不变**（5 个全 `Req` 字符变量，`STUDYID, MIDSTYPE`） | 无需增删列。 |

项目级全库版本差异见 [[10_版本差异_v3.3与v3.4]]。

---

## 12. 原文页码速查与进阶自测题

### 12.1 原文页码速查（`SDTMIG_v3.4.pdf`）

| 内容 | PDF 页码 |
|---|---|
| TM 描述与变量规范表（Specification，5 变量全 `Req`） | 415 |
| TM Assumptions 1–2 与官方 Example 1（`tm.xpt`） | 415 |
| SM（Section 5.4，规范表、Assumptions 与 `sm.xpt`/`mh.xpt`/`ce.xpt` 联动示例） | 84–86 |
| Appendix E（v3.4 相对 v3.3 变更：**`TMDEF` Role 改为 `Variable Qualifier`**） | 453, 458 |

### 12.2 进阶自测题（7 题，点击展开答案）

> [!question]- 题 1：SDTMIG v3.4 对 `TM` 域变量元数据最关键的修改是什么？
> **`TM.TMDEF` 的 Role 从 `Rule` 变更为 `Variable Qualifier`**（其修饰变量 `Variable Qualified` 为 `MIDSTYPE`），见 Appendix E p.458。

> [!question]- 题 2：`MIDS`（疾病里程碑实例名）属于 `TM` 还是 `SM`？它和 `MIDSTYPE` 有什么区别？
> `MIDS` 属于 **`SM`**（以及作为里程碑记录的源域如 `MH`/`CE`），**不属于 `TM`**。`MIDSTYPE` 是类型名（如 `HYPOGLYCEMIC EVENT`，连接 `TM` 和 `SM`）；`MIDS` 是具体某一次发生的实例名（如 `HYPO1`、`HYPO2`）。

> [!question]- 题 3：判断 `TMRPT` 时，对于“糖尿病初次诊断（`DIAGNOSIS`）”，全研究 500 人每人诊断一次、一共 500 条记录，应该填 `Y` 还是 `N`？
> **填 `N`。** `TMRPT` 判断的是**单个受试者**能否发生多次，而非全研究。每人一生只有一次初次诊断，因此 `TMRPT = "N"`。

> [!question]- 题 4：如果 `TM.TMRPT = "Y"`，`SM` 中同一受试者发生 2 次低血糖事件时，`SM.MIDS` 应该怎么命名？
> 通常取 `MIDSTYPE` 的缩写，并**必须以从 1 开始按时间顺序递增的序号结尾**（如 `HYPO1`、`HYPO2`），见 SM Assumption 2b。

> [!question]- 题 5：糖尿病“初次诊断”发生在入组前 5 年，能把它放进 `TM` 和 `SM` 吗？如果日期只知道 `2005-10`，`SMSTDY` 怎么填？
> **可以**（TM Assumption 1 明确里程碑可以发生在研究开始前）。因 `2005-10` 是部分日期，**`SMSTDY` 必须留空**（SM Assumption 3b）。

> [!question]- 题 6：在 `mh.xpt` 中，一条诊断记录本身就是 `DIAGNOSIS` 疾病里程碑。它应该使用 `MIDS` 还是 `RELMIDS`？
> 直接使用 **`MIDS`**（如 `MIDS = "DIAG"`），不需要 `RELMIDS` 和 `MIDSDTC`（IG §5.4 Example 1）。`RELMIDS` 用于与里程碑相关联的其他伴随记录。

> [!question]- 题 7：可以在 `TM` 中加入 `MILOC`、`MISTRESC`、`MISEV` 这 3 列记录里程碑部位、结果和严重程度吗？
> **绝对不可以。** v3.4 的 `TM` 和 `SM` 规范表中均不存在这 3 个变量。TM 严格只有 5 个变量；具体属性应留在父域（如 `AE`/`CE`/`FA`）。

---

## 相关笔记

- [[00_SDTM教程总索引]]
- [[03_域的分类与数据集结构]]
- [[04_变量角色与Core属性]]
- [[05_变量命名与派生规则]]
- [[SM_受试者疾病里程碑]]
- [[TV_试验访视]]
- [[TD_试验疾病评估]]
- [[TA_试验臂]]
- [[TE_试验元素]]
- [[TS_试验汇总]]
- [[AE_不良事件]]
- [[CE_临床事件]]
- [[MH_病史]]
- [[DM_人口学]]
- [[SUPP_补充限定]]
- [[09_DefineXML与Pinnacle21]]
- [[10_版本差异_v3.3与v3.4]]
