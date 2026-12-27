---
title: TE 试验元素（Trial Elements）
tags:
  - SDTM
  - SDTMIG34
  - 试验设计域
  - TE
  - Spec参考
category: 试验设计域
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
related:
  - "[[00_SDTM教程总索引]]"
  - "[[TA_试验臂]]"
  - "[[SE_受试者元素]]"
  - "[[TV_试验访视]]"
  - "[[TS_试验汇总]]"
  - "[[DM_人口学]]"
  - "[[06_日期时间与ISO8601]]"
created: 2026-12-06
updated: 2026-12-20
---

# TE 试验元素（Trial Elements）

> [!summary] 定位：写 TE Spec 的单点参考手册（无需再翻 IG 3.4）
> - TE 是试验设计模型的**“元素字典”**（Element Dictionary）：`TA` 中出现过的所有**唯一元素**在 `TE` 中**各定义一次**，写清代码、名称、开始规则、结束规则及/或计划时长。
> - 本文档完整收录 **SDTMIG v3.4 Section 7.2.2（PDF 第 402–407 页）** 及 **Appendix E（PDF p.453, 458）** 的全部规范、**7 个标准变量逐字定义**、**15 条 Assumptions**、**3 个官方 Examples**、**7.2.2.1 全部 3 大议题（粒度判断、三概念区分、3 步转换 + `special.xpt` 校验表）**、Spec/SAS 实战、P21/cSDRG 话术及自测题。
> - 配套文档：[[TA_试验臂]]（元素如何拼成臂）｜ [[SE_受试者元素]]（受试者实际执行）｜ [[06_日期时间与ISO8601]]（`TEDUR` 格式）。
> - Excel 可直接复制粘贴的 Spec 模板：[TE_Variables_IG34.csv](../11_Spec模板库/TE_Variables_IG34.csv)（UTF-8 with BOM，7 个标准变量）。

分类：试验设计域 ｜ 总索引：[[00_SDTM教程总索引]] ｜ 姊妹域：[[TA_试验臂]] ｜ 相关：[[SE_受试者元素]]、[[TV_试验访视]]、[[TS_试验汇总]]、[[DM_人口学]]

---

## 1. TE 定位、元素定义与边界（放什么 / 不放什么）

> [!note] “CRF 模板页”类比（IG 3.4 §7.2.2，PDF p.403）
> 一本 CRF 可能有 87 页，但只有 23 种唯一模板页。同理，[[TA_试验臂]] Example 1 有 **9 个 Study Cell（9 行）**，但只用到 **5 个唯一元素**，因此 `TE` 只有 **5 行**。一个元素可以在多条臂、多个 Epoch、甚至同一臂内反复出现，但在 `TE` 中**永远只占 1 行**。

**什么是合法的 Element（元素）？**
- 必须代表**一段有目的的时间区间，并伴随与受试者相关的活动**（治疗或非治疗，如筛选、清洗、休息、等待疾病发作、随访）。
- **`"Week 2 to week 4"` 不是合法元素**——名称必须描述这段时间“在做什么”，并明确**进入事件（`TESTRL`）**和**离开条件/时长（`TEENRL` / `TEDUR`）**。

| ✅ 放 TE | ❌ 不放 TE（应放哪里） |
|---|---|
| `TA` 中被引用的全部**唯一**治疗与非治疗元素 | 受试者实际经过的元素与起止日期 → [[SE_受试者元素]] |
| 每个元素的 `TESTRL`（开始规则）、`TEENRL`（结束规则）、`TEDUR`（固定时长） | 计划外元素（`UNPLAN`）→ [[SE_受试者元素]]（不污染 TE） |
| 起止规则不同的同类阶段（必须拆成不同 `ETCD`） | 元素属于哪个 `EPOCH`、在臂里排第几 → [[TA_试验臂]] |
| 单臂研究同样需要提交 `TE` | 访视名称与时间窗 → [[TV_试验访视]] |

> [!tip] 为什么 `TE` 里绝对没有 `EPOCH`？
> 同一个元素可被多个 `EPOCH` 复用（例如 `REST` 同时出现在 `WASHOUT 1` 与 `WASHOUT 2`）。如果给 `TE` 强加 `EPOCH`，复用积木就无法表达。“这次使用属于哪个 Epoch”属于 [[TA_试验臂]] 的职责。

---

## 2. 数据集级元数据与物理结构（Datasets Spec 直接抄）

| 元数据属性 | 标准取值 | 备注 |
|---|---|---|
| Dataset Name | `TE` | 域缩写大写 |
| Filename | `te.xpt` | SAS Transport V5 文件名小写 |
| Dataset Label | `Trial Elements` | ≤40 字符 |
| Class | `TRIAL DESIGN` | 试验设计类（IG 表中写 `Trial Design`） |
| Structure | `One record per planned Element` | 每个计划元素一行 |
| Purpose | `Tabulation` | 制表数据集 |
| Repeating | `Yes` | 同一研究多行 |
| IsReferenceData | `Yes` | 试验级参考数据（不含 `USUBJID`） |
| Primary Keys | `STUDYID`, `ETCD` | 唯一主键 |
| 是否有 `--SEQ` | **无** | 不设 `TESEQ` |
| 标准变量总数 | **7 个** | **Req 5 / Exp 0 / Perm 2**；**Char 7 / Num 0（全部为字符型）** |

---

## 3. 7 个标准变量逐字规范表（Variables Spec 直接抄）

> Excel 直接复制粘贴：[TE_Variables_IG34.csv](../11_Spec模板库/TE_Variables_IG34.csv)（UTF-8 with BOM）。

| # | Variable Name | 官方 Variable Label | Type | CT / Codelist / Format¹ | Role | Core | Spec 常用 Origin | CDISC Notes 完整细则与中文说明 |
|---:|---|---|---|---|---|---|---|---|
| 1 | `STUDYID` | Study Identifier | Char | — | Identifier | **Req** | Protocol | `Unique identifier for a study.` 全研究唯一标识，与 TA、DM、TS、SE 完全一致。 |
| 2 | `DOMAIN` | Domain Abbreviation | Char | `TE` | Identifier | **Req** | Assigned | `Two-character abbreviation for the domain.` 固定填 `"TE"`。 |
| 3 | `ETCD` | Element Code | Char | `*` | **Topic** | **Req** | Assigned | **限长 8 字符**，无特殊字符限制。编程用短代码，不要求符合变量名规则。⚠️ **`TE`（及 `SE`）中为 `Topic`**，`TA` 中才是 `Record Qualifier`。 |
| 4 | `ELEMENT` | Description of Element | Char | `*` | Synonym Qualifier | **Req** | Assigned / Protocol | `The name of the element.` 描述本段目的，**不得引用具体臂或 Epoch**。与 `TA.ELEMENT` 逐字一致。 |
| 5 | `TESTRL` | Rule for Start of Element | Char | — | **Rule** | **Req** | Protocol | `Describes condition for beginning element.` 描述标志进入本元素的可采集事件（用于派生 `SE.SESTDTC`）。v3.4 Role 为 **`Rule`**。 |
| 6 | `TEENRL` | Rule for End of Element | Char | — | **Rule** | Perm² | Protocol | `Describes condition for ending element. Either TEENRL or TEDUR must be present for each element.` **只写何时应离开，不写下一步去哪**。v3.4 Role 为 **`Rule`**。 |
| 7 | `TEDUR` | Planned Duration of Element | Char | `ISO 8601 duration` | **Timing** | Perm² | Protocol | `Planned duration of element in ISO 8601 format. Used when the rule for ending the element is applied after a fixed duration.` 如 `P7D`、`P14D`、`P12W`。 |

> **表注**：
> - ¹ `*` 表示可能受控术语约束；`ISO 8601 duration` 为 v3.4 细化后的标准格式声明（见 [[06_日期时间与ISO8601]]）。
> - ² **条件必填硬约束**：`TEENRL` 与 `TEDUR` 单个属性虽为 `Perm`，但**每一行两者至少必须填一个**（也可同时填且语义一致）。全空触发 P21 Error。

---

## 4. IG 3.4 官方 15 条 Assumptions 全量精讲（PDF p.403–404）

| # | 核心主题 | 官方规则与 Spec 落地要求 |
|---:|---|---|
| **1** | **无缝隙原则** | 元素之间**没有时间空隙**。前一个元素结束的瞬间，下一个元素即开始；受试者不会“悬在两个元素之间”。因此 `SE` 中相邻记录应 `prev.SEENDTC = next.SESTDTC`。 |
| **2** | `ELEMENT` 命名 | 标明治疗或非治疗活动目的（如 `Screening`、`Follow-up`、`Washout`），也可为被动等待（如 `Rest`、`Wait, for disease episode`）。 |
| **3** | `TESTRL`（治疗元素） | 标明标志进入本元素的事件；对于治疗元素，通常是**治疗开始（首剂给药）**。 |
| **4** | `TESTRL`（非治疗元素） | 紧跟治疗元素的洗脱/随访期，常相对前一个治疗的结束定义（如“前一个治疗 Epoch 末剂后 24 或 48 小时”）；非治疗接非治疗时，可用**决策事件**（如入组/随机化）作为起点（例如 `Wait` 元素自随机化开始）。 |
| **5** | 主动 vs 被动起点 | 治疗元素起点是“**主动的（active）**”（未给药就不进入，不论延迟多久）；洗脱/随访等非治疗元素起点是“**被动的（passive）**”（只要末剂已给且不再续给，进入不可避免）。 |
| **6** | **事件必须可采集** | `TESTRL` 所描述事件的日期/时间将被用于填充 `SE.SESTDTC`，因此**该事件日期/时间必须在 CRF 中被采集**（或可从其他域可靠推算）。 |
| **7** | 试验首个元素 | 作为臂内第 1 个元素的 `TESTRL` 即定义“试验开始”（Trial Entry），IG 示例统一用 **`Informed consent`**（签署知情同意）。 |
| **8** | **臂中性（arm-neutral）** | `TESTRL` 不得引用具体臂；若元素跨多臂出现，`ELEMENT` 也绝不可引用任何臂名。 |
| **9** | **阶段中性（epoch-neutral）** | `TESTRL` 不得引用具体 Epoch；若元素跨多个 Epoch 出现，`ELEMENT` 也绝不可引用具体 Epoch 名。 |
| **10** | **盲态试验标准措辞** | 分离“盲态可见部分”与“揭盲才知部分”，推荐句式：**`"First dose of study drug for a treatment epoch, where study drug is X."`** |
| **11** | 结束规则的本质 | 某元素的**实际**结束由下一个元素的**开始**决定；因此 `TEENRL` 写的是“**应当/计划**在何种条件下结束”，不是实际发生机制。 |
| **12** | 至少一个结束规则 | **`TEENRL` 与 `TEDUR` 至少填一个**，也可以两个都填。 |
| **13** | **结束规则 ≠ 去向** | 例如 `"15 days after start of element and after WBC values have recovered"`。**“下一步去哪”归 `TA` 管**，因此 `TEENRL` 不得提及臂名或目标阶段。 |
| **14** | `TEDUR` 格式等价性 | 固定时长元素用 ISO 8601 duration 表示；例如 **`P6W` 等价于 `"6 weeks after the start of the element"`**。 |
| **15** | **不同规则 = 不同元素** | 起止规则不同的阶段必须是不同元素、分配不同 `ETCD`/`ELEMENT`。例：同药 12 周 vs 24 周、固定 14 天清洗 vs “7 天测不到药则结束否则 14 天”。 |

> [!warning] IG 3.4 原文 1 处小笔误（PDF p.404）
> TE Examples 引言段中写了 *"crossover trial such as TA Example Trial 3"*，实际**交叉试验是 TA Example Trial 2**（TA Example Trial 3 是多阶段分支试验）。读原文时勿被误导。

---

## 5. IG 3.4 官方 3 个 Examples 精编（PDF p.404–405）

### Example 1：对应 TA Example 1（3 臂平行试验，固定时长）

| STUDYID | DOMAIN | ETCD | ELEMENT | TESTRL | TEENRL | TEDUR |
|---|---|---|---|---|---|---|
| EX1 | TE | SCRN | Screen | Informed consent | 1 week after start of Element | P7D |
| EX1 | TE | RI | Run-In | Eligibility confirmed | 2 weeks after start of Element | P14D |
| EX1 | TE | P | Placebo | First dose of study drug, where drug is placebo | 2 weeks after start of Element | P14D |
| EX1 | TE | A | Drug A | First dose of study drug, where drug is Drug A | 2 weeks after start of Element | P14D |
| EX1 | TE | B | Drug B | First dose of study drug, where drug is Drug B | 2 weeks after start of Element | P14D |

> 要点：TA 有 9 行，TE 仅 **5 行**；每行同时填写 `TEENRL` 与等价的 `TEDUR`。

### Example 2：对应 TA Example 2（3 周期交叉试验，固定时长）

| STUDYID | DOMAIN | ETCD | ELEMENT | TESTRL | TEENRL | TEDUR |
|---|---|---|---|---|---|---|
| EX2 | TE | SCRN | Screen | Informed consent | 2 weeks after start of Element | P14D |
| EX2 | TE | P | Placebo | First dose of a treatment Epoch, where dose is placebo | 2 weeks after start of Element | P14D |
| EX2 | TE | 5 | 5 mg | First dose of a treatment Epoch, where dose is 5 mg drug | 2 weeks after start of Element | P14D |
| EX2 | TE | 10 | 10 mg | First dose of a treatment Epoch, where dose is 10 mg drug | 2 weeks after start of Element | P14D |
| EX2 | TE | REST | Rest | 48 hrs after last dose of preceding treatment Epoch | 1 week after start of Element | P7D |
| EX2 | TE | FU | Follow-up | 48 hrs after last dose of third treatment Epoch | 3 weeks after start of Element | P21D |

> 要点：TA 有 21 行，TE 仅 **6 行**；`REST` 只定义 1 次，`TESTRL` 用“前一个治疗 Epoch 末剂后 48 小时”实现复用。

### Example 3：对应 TA Example 4（周期性化疗，混合固定/非固定时长）

| STUDYID | DOMAIN | ETCD | ELEMENT | TESTRL | TEENRL | TEDUR |
|---|---|---|---|---|---|---|
| EX4 | TE | SCRN | Screen | Informed Consent | Screening assessments are complete, up to 2 weeks after start of Element | |
| EX4 | TE | A | Trt A | First dose of treatment Element, where drug is Treatment A | 5 days after start of Element | P5D |
| EX4 | TE | B | Trt B | First dose of treatment Element, where drug is Treatment B | 5 days after start of Element | P5D |
| EX4 | TE | REST | Rest | Last dose of previous treatment cycle + 24 hrs | At least 16 days after start of Element and WBC recovered | |
| EX4 | TE | FU | Follow-up | Decision not to treat further | 4 weeks | P28D |

> 要点：`SCRN`（可提前结束）与 `REST`（视 WBC 恢复情况）**长度不固定，故 `TEDUR` 留空，仅填 `TEENRL`**；`A`/`B`/`FU` 固定时长同时填 `TEENRL` 与 `TEDUR`。

---

## 6. Section 7.2.2.1 Trial Elements Issues 三大核心议题（PDF p.405–407）

### 6.1 议题一：元素粒度是判断，不是公式（Granularity of Trial Elements）

以“**每周加量直至达标**”的剂量滴定设计为例，IG 给出 3 种合法建法：

| 建模方案 | 建法描述 | 适用分析目的 |
|---|---|---|
| **方案 a（最细）** | 每个固定剂量建 1 个 1 周元素 + 1 个可变长维持元素 | 需逐剂量比较不良事件或实验室指标 |
| **方案 b（适中）** | 1 个可变长“滴定元素” + 1 个可变长“维持元素” | 仅关心“多久完成滴定” |
| **方案 c（最简）** | 合并为 1 个“滴定给药元素” | 滴定属常规步骤、分析上不关心过程 |

同类判断也适用于：交叉试验的 `Treatment` 与 `Rest` 是否合并（TA Ex2）；周期化疗的 `Trt` 与 `Rest` 是否合并（TA Ex4–6）。

### 6.2 议题二：区分 `Element`、`Study Cell`、`Epoch`

- 许多简单试验中筛选/随访 Epoch 每臂只有同名单一元素，易混淆；必要时可在描述中附带 `"Element"` 或 `"Epoch"` 消歧。
- **交叉试验是最清晰的区分教材**：在 PK 模型中，**`Treatment effect`（治疗效应）来自 `Element`**（Placebo、5 mg、10 mg），而 **`Period effect`（周期效应）来自 `Epoch`**（第一、二、三治疗期）。

### 6.3 议题三：元素转换 3 步机制与内部核查表 `special.xpt`

**完整转换必须同时查 `TE` 与 `TA`**：

| 步骤 | 问题 | 答案所在表与变量 |
|---:|---|---|
| **1** | 是否应当离开当前元素？ | **`TE.TEENRL`**（或 **`TE.TEDUR`**） |
| **2** | 下一个进入哪个元素？ | 先看 **`TA.TABRANCH`**（分支）；否则看 **`TA.TATRANS`**（臂内跳转）；两者都空则按 **`TA.TAETORD`** 走下一行 |
| **3** | 什么事件标志正式进入下一元素？ | **`TE.TESTRL`**（对应日期填入 `SE.SESTDTC`） |

> [!caution] 内部校验工作表 `special.xpt`（**严禁随包提交！**）
> IG 3.4 Appendix E 特别将旧版示例名由 `ta.xpt` 修正为 **`special.xpt`**。编程核查时，强烈建议将 `TA` 左连接 `TE` 生成临时宽表审阅（确认每条相同 `ETCD` 的 `TESTRL`/`TEENRL`/`TEDUR` 完全一致，并通读每条转换链无断档），但**最终提交包内严禁包含该临时表**。

| ARM | EPOCH | TAETORD | ELEMENT | TESTRL | TEENRL | TEDUR | TABRANCH | TATRANS |
|---|---|---:|---|---|---|---|---|---|
| A | Screen | 1 | Screen | Informed Consent | Screening assessments are complete, up to 2 weeks after start of Element | | Randomized to A | |
| A | Treatment | 2 | Trt A | First dose of treatment in Element, where drug is Treatment A | 5 days after start of Element | P5D | | |
| A | Treatment | 3 | Rest | Last dose of previous treatment cycle + 24 hrs | 16 days after start of Element and WBC recovers | | | If disease progression, go to Follow-up Epoch |
| A | Treatment | 4 | Trt A | First dose of treatment in Element, where drug is Treatment A | 5 days after start of Element | P5D | | |

---

## 7. Spec 撰写与 SAS 编程派生实战手册

### 7.1 编写 TE Spec 必检清单

| Spec 工作表 | 必检项 |
|---|---|
| **`Datasets`** | `TE` / `te.xpt` / `Trial Elements` / `TRIAL DESIGN` / `One record per planned Element` / Keys=`STUDYID, ETCD` / `IsReferenceData=Yes`。 |
| **`Variables`** | 7 列全 `Char`；顺序严丝合缝；`ETCD` ≤8 字符且 Role=`Topic`；`TESTRL`/`TEENRL` Role=`Rule`；`TEDUR` 格式=`ISO 8601 duration`、Role=`Timing`。 |
| **`Methods / Comments`** | 明确“至少填 `TEENRL` 或 `TEDUR`”约束、盲态措辞原则、以及 `TESTRL` 对应 CRF 的具体日期来源（如 `DS.DSSTDTC`、`EX.EXSTDTC`），便于编写 `SE` Spec。 |

### 7.2 SAS 构建与校验参考模板

```sas
data te;
    length STUDYID $20 DOMAIN $2 ETCD $8 ELEMENT $200
           TESTRL $200 TEENRL $200 TEDUR $20;
    label
        STUDYID = "Study Identifier"
        DOMAIN  = "Domain Abbreviation"
        ETCD    = "Element Code"
        ELEMENT = "Description of Element"
        TESTRL  = "Rule for Start of Element"
        TEENRL  = "Rule for End of Element"
        TEDUR   = "Planned Duration of Element"
    ;
    STUDYID = "ABC-001";
    DOMAIN  = "TE";

    ETCD="SCRN"; ELEMENT="Screen";    TESTRL="Informed consent obtained"; TEENRL="All screening assessments complete, up to 14 days after start of Element"; TEDUR="";     output;
    ETCD="TRTA"; ELEMENT="Drug A";    TESTRL="First dose of study drug in a treatment epoch, where study drug is Drug A"; TEENRL="12 weeks after start of Element"; TEDUR="P12W"; output;
    ETCD="PBO";  ELEMENT="Placebo";   TESTRL="First dose of study drug in a treatment epoch, where study drug is Placebo"; TEENRL="12 weeks after start of Element"; TEDUR="P12W"; output;
    ETCD="FU";   ELEMENT="Follow-up"; TESTRL="Last dose of study drug in preceding treatment epoch"; TEENRL="4 weeks after start of Element"; TEDUR="P4W";  output;
run;

/* 关键自检 1：主键唯一性 */
proc sort data=te nodupkey dupout=dup_te;
    by STUDYID ETCD;
run;

/* 关键自检 2：TEENRL/TEDUR 至少填一个 & TEDUR 为合规 ISO 8601 时长 */
data chk_te;
    set te;
    if missing(TEENRL) and missing(TEDUR) then flag_end = "ERROR: 结束规则全空";
    /* 示例只校验无符号整数分量。周单独使用，其他分量按次序且不可重复。 */
    if not missing(TEDUR) and not prxmatch('/^P(?:\d+W|(?=\d|T)(?:\d+Y)?(?:\d+M)?(?:\d+D)?(?:T(?=\d)(?:\d+H)?(?:\d+M)?(?:\d+S)?)?)$/',strip(TEDUR))
        then flag_dur = "ERROR: 不符合示例时长格式";
    if flag_end ne "" or flag_dur ne "";
run;
```

---

## 8. 跨表一致性勾稽矩阵

| 关联域 | 关键勾稽规则（QC 必查） |
|---|---|
| [[TA_试验臂]] | `distinct TA.ETCD ⊆ TE.ETCD`（理想情况下严格相等）；相同 `ETCD` 下 `TA.ELEMENT = TE.ELEMENT`。 |
| [[SE_受试者元素]] | 除 `ETCD="UNPLAN"` 外，所有 `SE.ETCD ∈ TE.ETCD`；`SE.SESTDTC` 对应 `TE.TESTRL` 描述的事件；`prev.SEENDTC = next.SESTDTC`（无缝隙）。 |
| [[DM_人口学]] | `DM.RFXSTDTC` 对应首个治疗元素的 `SESTDTC`；`DM.RFXENDTC` 通常对应末个治疗元素的 `SEENDTC`。 |
| [[TV_试验访视]] | `TV` 访视锚点与 `VISITDY` 须与 `TE.TEDUR` 计划时长吻合，避免“元素已结束但计划访视仍在其内”。 |
| [[EX_暴露]] / [[DS_处置]] | 治疗元素 `TESTRL`/`TEENRL` 应与 `EX` 首末给药及 `DS` 处置节点对应。 |
| [[TS_试验汇总]] | `TS.LENGTH`（研究总时长）应能覆盖 `TA` 路径上各元素 `TE.TEDUR` 之和。 |

---

## 9. 常见错误清单 + Pinnacle 21 核查对照与 cSDRG 话术

| 高频触发问题 / P21 提示方向 | 典型原因 | 修复方案与 cSDRG 话术 |
|---|---|---|
| `ETCD` 重复 / 超过 8 字符 | 未去重直接抄 `TA`，或缩写太长 | **真错，必改**。按 `STUDYID+ETCD` 唯一，缩短至 ≤8 字符。 |
| `TEENRL` 与 `TEDUR` 同时为空 | 漏写可变时长元素的结束条件 | **真错，必改**。固定时长填 `TEDUR`，可变时长填 `TEENRL`（两者也可并存）。 |
| `TEDUR` 非 ISO 8601 duration | 写成 `12 weeks`、`84 days`、`12周` | **真错，必改**。改为 `P12W` 或 `P84D`（全库统一周/天口径）。 |
| `TESTRL` 为空或不可采集 | 写成“研究者认为合适”等无日期事件 | **真错，必改**。绑定 CRF 实际采集日期事件（否则 `SE` 无法派生）。 |
| `ELEMENT`/`TESTRL` 引用具体臂或 Epoch | 如 `"Drug A Arm"`、`"Treatment 1 First Dose"` | **真错，必改**。保持 arm-neutral、epoch-neutral，否则无法跨臂复用。 |
| `TEENRL` 写成去向 | 如 `"Go to Follow-up"` | **真错，必改**。仅写离开条件；去向归 `TA.TABRANCH`/`TATRANS`/`TAETORD`。 |
| 同规则拆分或异规则复用 | 12 周和 24 周共用同一个 `ETCD` | **真错，必改**。起止规则不同必须拆为不同元素（Assumption 15）。 |
| 在 `TE` 中误加 `EPOCH` 或 `UNPLAN` | 混淆 `TE` 与 `TA`/`SE` | **真错，必改**。`EPOCH` 放 `TA`，`UNPLAN` 只放 `SE`。 |
| `TA` 某 `ETCD` 在 `TE` 找不到 | 漏定义非治疗元素（如 `SCRN`/`FU`） | **真错，必改**。补齐 `TE` 并在 cSDRG 核对 `TA`/`TE`/`SE` 三表齐套。 |

---

## 10. SDTMIG v3.4 vs v3.3 完整差异清单（Appendix E p.453, p.458）

| 变更项 | SDTMIG v3.3 | SDTMIG v3.4 | Spec 升级动作 |
|---|---|---|---|
| **域级版本号** | 表头标注 `Version 3.2` | **移除域级版本号**（§2.5） | 勿在 Define-XML 标旧域版本，统一跟 IG 3.4 |
| **`TEDUR` 格式列** | 简写或旧版 ISO 描述 | 细化为 **`ISO 8601 duration`** | 同步更新 Variables Spec 与 Define-XML 格式 |
| **`Rule` 变量 CDISC Notes** | 与 `TA` 略有差异 | **对齐 `TA` 与 `TE` 中 Rule 变量（`TESTRL`/`TEENRL`）的措辞** | 核对最新 Label 与 Notes |
| **§7.2.2.1 示例数据集名** | 误印为 `ta.xpt` | **更正为 `special.xpt`**（强调非提交数据集） | 内部校验表严禁放入提交包 |
| **变量集与结构** | 7 变量、`STUDYID, ETCD` | **完全一致** | 无需增删变量 |

项目级全库版本差异见 [[10_版本差异_v3.3与v3.4]]。

---

## 11. 原文页码速查（`SDTMIG_v3.4.pdf`）

| 内容 | PDF 页码 |
|---|---|
| §7.2.2 TE Overview & Specification（7 变量规范表） | 402–403 |
| §7.2.2 TE Assumptions 1–15 | 403–404 |
| TE Examples 1–3（平行、交叉、周期性化疗） | 404–405 |
| §7.2.2.1 Trial Elements Issues（粒度、三概念、3 步转换 + `special.xpt`） | 405–407 |
| Appendix E（v3.4 修订历史：移除域版本、Rule 对齐、`special.xpt` 更名） | 453, 458 |

---

## 12. 进阶自测题（8 题，点击展开答案）

> [!question]- 题 1：为什么 `TE` 里没有 `EPOCH` 变量？
> 因为同一个元素（如 `REST`）可以在多个 `EPOCH`（如 `WASHOUT 1` 与 `WASHOUT 2`）中反复复用。元素本身不绑定阶段，“某次使用属于哪个阶段”由 [[TA_试验臂]] 的 `EPOCH` 定义。

> [!question]- 题 2：`TEENRL` 和 `TEDUR` 的 Core 都是 `Perm`，是不是两个都可以留空？
> **绝对不行。** CDISC Notes 与 Assumption 12 强制要求：对于 `TE` 的**每一行，两者至少必须填一个**（也可同时填且语义一致）。

> [!question]- 题 3：以下哪一个是合法的 `TEDUR`？`"12 weeks"`、`"84 days"`、`"P12W"`、`"P84D"`。
> 只有 **`"P12W"`** 和 **`"P84D"`** 合法（标准 `ISO 8601 duration`），两者语义等价，项目内应统一选一种（周或天）。

> [!question]- 题 4：`TE.TEENRL` 可以写 `"If disease progression, go to Follow-up"` 吗？为什么？
> **不可以。** `TEENRL` 只能写“**应当离开当前元素的条件**”，不能写“下一步去哪”（去向是 `TA.TATRANS`/`TABRANCH` 的职责）。

> [!question]- 题 5：某盲态双臂试验，`TRTA` 的 `TESTRL` 应该怎么写才符合 IG Assumption 10？
> 推荐分离盲态可见部分与揭盲信息，如：**`"First dose of study drug for a treatment epoch, where study drug is Drug A."`**，且不引用臂名或具体 Epoch 序号。

> [!question]- 题 6：受试者实际经历了方案中未定义的 2 周误服药阶段，需要往 `TE` 里补一行 `ETCD = "UNPLAN"` 吗？
> **不需要，严禁污染 `TE`。** 计划外元素只在 [[SE_受试者元素]] 中使用 `ETCD = "UNPLAN"` 并填写 `SEUPDES`。

> [!question]- 题 7：在交叉试验的 PK 分析中，“Treatment effect”和“Period effect”分别对应 Trial Design 中的哪个概念？
> **Treatment effect 对应 `Element`**（如 Placebo、5 mg、10 mg）；**Period effect 对应 `Epoch`**（如第一、二、三治疗期）。

> [!question]- 题 8：IG 3.4 §7.2.2.1 合并 `TA` 与 `TE` 展示的 `special.xpt` 应该一起放进递交包吗？
> **严禁提交。** `special.xpt` 只是设计/QC 核查时的内部辅助宽表（v3.4 专门将旧版误标的 `ta.xpt` 改名为 `special.xpt`），不是标准 SDTM 数据集。

---

## 相关笔记

- [[00_SDTM教程总索引]]
- [[03_域的分类与数据集结构]]
- [[04_变量角色与Core属性]]
- [[05_变量命名与派生规则]]
- [[06_日期时间与ISO8601]]
- [[TA_试验臂]]
- [[SE_受试者元素]]
- [[TV_试验访视]]
- [[TS_试验汇总]]
- [[DM_人口学]]
- [[EX_暴露]]
- [[DS_处置]]
- [[SUPP_补充限定]]
- [[09_DefineXML与Pinnacle21]]
- [[10_版本差异_v3.3与v3.4]]
