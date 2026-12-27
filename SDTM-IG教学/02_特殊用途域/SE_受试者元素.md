---
title: SE 受试者元素（Subject Elements）
tags:
  - SDTM
  - SDTMIG34
  - 特殊用途域
  - SE
  - Spec参考
category: 特殊用途域
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
related:
  - "[[00_SDTM教程总索引]]"
  - "[[CT_通用_基础受控术语]]"
  - "[[DM_人口学]]"
  - "[[TA_试验臂]]"
  - "[[TE_试验元素]]"
  - "[[SV_受试者访视]]"
  - "[[EX_暴露]]"
  - "[[DS_处置]]"
  - "[[AE_不良事件]]"
  - "[[CO_评论]]"
  - "[[SUPP_补充限定]]"
  - "[[RELREC_记录关系]]"
created: 2026-12-06
updated: 2026-12-20
---

# SE 受试者元素（Subject Elements）

> [!summary] 定位：写 SE Spec 的单点参考手册（无需再翻 IG 3.4）
> - SE 是**受试者级时间骨架**：按实际时间顺序记录每个受试者走过了哪些 Element（元素）以及每个 Element 的精确起止日期时间，把 [[TA_试验臂]]/[[TE_试验元素]] 定义的“计划路径”落到每个个体身上，并**直接决定 [[DM_人口学]] 的 `ACTARMCD`/`ACTARM`**。
> - 本文档完整收录 **SDTMIG v3.4 Section 5.3（PDF 第 79–84 页）** 及 Appendix E（p.455）的全部元数据、**13 个标准变量逐字规范**、**11 条 Assumptions**、**官方 2 个跨表联动 Examples（SE + DM，含原文 `BIRTHDTC` 笔误修正）**、**Spec/SAS 派生实战与 P21 核查对照**。
> - **v3.4 核心更新**：新增 **`SESTDY`** 与 **`SEENDY`** 两个研究日派生变量（Timing / Perm），可直接与全库 `--DY` 对齐比较。
> - Excel 可直接复制粘贴的 Spec 模板：[SE_Variables_IG34.csv](../11_Spec模板库/SE_Variables_IG34.csv)（13 标准变量 + 3 允许追加 Identifier + 1 条件允许 `SEDUR`）｜ `EPOCH` 受控术语全表见 [[CT_通用_基础受控术语]]（`C99079`）。

分类：特殊用途域 ｜ 总索引：[[00_SDTM教程总索引]] ｜ 配套码表：[[CT_通用_基础受控术语]] ｜ 相关：[[DM_人口学]]、[[TA_试验臂]]、[[TE_试验元素]]、[[SV_受试者访视]]、[[EX_暴露]]、[[DS_处置]]

---

## 1. SE 定位与边界（放什么 / 不放什么）

**核心判准**：SE 回答 **“这个受试者实际按什么顺序走过试验的各个连续时间阶段（Element），每一段从何时开始、何时结束？”** IG 原文强调 *"Submission of the Subject Elements dataset is strongly recommended"*，且提交 SE 时应同时提交 [[TA_试验臂]] 与 [[TE_试验元素]]。

| ✅ 放 SE | ❌ 不放 SE（应放哪里） |
|---|---|
| 受试者实际经过的每个 Element（筛选、导入、治疗 A、洗脱、随访等） | 试验的计划 Element 字典与转换规则 `TESTRL`/`TEENRL`/`TEDUR` → [[TE_试验元素]] |
| 元素之间的精确转换时刻（`SESTDTC`/`SEENDTC` 无缝隙） | 每个 Arm 的计划 Element 序列与 `TAETORD` → [[TA_试验臂]] |
| 相对 `RFSTDTC` 的元素起止研究日（`SESTDY`/`SEENDY`，v3.4 新增） | 一次临床接触/到院访视及其起止日期 → [[SV_受试者访视]] |
| 偏离计划且无法用既有元素表达的时间段（`ETCD = "UNPLAN"` + `SEUPDES`） | 单次给药/暴露记录或剂量调整明细 → [[EX_暴露]] / [[EC_按收集方式记录的暴露]] |
| | 知情同意、筛选失败、随机化、完成、提前退出、失访、死亡等事件点 → [[DS_处置]] |
| | 针对某条 Element 的自由文本评论 → [[CO_评论]]（注意：**`SE` 不在 IG §8.4 所列 `SUPP--` 父域范围内**，独立观察须另行归域） |

> [!tip] 零基础辨析：Element、Epoch、Arm、Visit、Study Cell 到底怎么分？
> - **Arm（试验臂）**：受试者被分配的治疗路径/组别，如 `IV-ORAL`、`Drug A`。它是“组”的概念。
> - **Element（元素）**：构成试验的**连续时间块**，可被重复使用，如 `Screen`、`Placebo`、`Drug A`、`Washout`、`Follow-up`。回答“**这段时间在做什么**”。
> - **Epoch（阶段）**：整个试验视角的宏观时间阶段，如 `SCREENING`、`TREATMENT 1`、`TREATMENT 2`、`FOLLOW-UP`。交叉试验中，**“处理效应”来自 Element（药物），“周期效应”来自 Epoch（第几期）**。
> - **Study Cell（研究单元）**：Arm × Epoch 的交叉格子（试验设计矩阵单元格）。
> - **Visit（访视）**：一次临床接触（点或短窗口），如 `SCREEN`、`DAY 1`、`WEEK 4`。一次访视可以**跨越**两个 Element（如 Day 1 从 Screen 跨到 Treatment），一个 Element 也可包含多次访视。
> - **Subject Element（SE 的一行）**：某个受试者**实际**经过的一个 Element 及其真实起止时间。

---

## 2. 数据集级元数据与物理结构（Datasets Spec 直接抄）

### 2.1 `Datasets` 表标准元数据

| 元数据属性 | 标准取值 | 备注 |
|---|---|---|
| Dataset Name | `SE` | 域缩写大写 |
| Filename | `se.xpt` | SAS Transport V5 文件名小写 |
| Dataset Label | `Subject Elements` | ≤40 字符 |
| Class | `SPECIAL PURPOSE` | 特殊用途类 |
| Structure | `One record per actual Element per subject` | 每个受试者实际经过的每个 Element 一行 |
| Purpose | `Tabulation` | 制表数据集 |
| Repeating | `Yes` | 同一受试者通常有多行 |
| IsReferenceData | `No` | 受试者级数据 |
| Primary Keys | `STUDYID`, `USUBJID`, `ETCD`, `SESTDTC` | 唯一主键（同一 `ETCD` 可在不同时间重复出现） |
| 排序顺序 | `USUBJID`, `SESEQ`（等同按 `SESTDTC` 实际时间升序） | `SESEQ` 要求严格与时间顺序一致 |
| 是否有 `--SEQ` | **有，`SESEQ`（Req）** | 须与实际元素时间顺序一致（如 `10, 20, 30` 亦可，不一定连续从 1 开始） |
| 典型记录量级 | 平行设计每人 2～5 条；交叉/多阶段研究每人 6～20 条 | 筛败者通常仅 1 条（如 `SCRN`） |
| 标准变量总数 | **13 个** | **Req 6 / Exp 1 / Perm 6**；**Char 9 / Num 4**（`SESEQ`, `TAETORD`, `SESTDY`, `SEENDY` 为 Num） |

### 2.2 允许追加、谨慎追加与禁止追加的变量（Assumption 10 & 11）

| 类别 | 变量名 | Role | 域假设允许范围与本模板建议位置 |
|---|---|---|---|
| **允许追加（Identifier）** | `SEGRPID`、`SEREFID`、`SESPID` | Identifier | IG §5.3 Assumption 10（p.81）允许按需加入；**本模板建议**置于 `SESEQ` 之后、`ETCD` 之前（`Order 4.1–4.3`，属教材约定） |
| **谨慎允许（仅限直接收集）** | `SEDUR` | Timing | IG Assumption 11b 允许在持续时间为**直接收集**（而非由 `SESTDTC`/`SEENDTC` 派生）时添加；**本模板建议**置于 `SEENDY` 之后、`SEUPDES` 之前（`Order 12.1`，属教材约定） |
| **一般不建议** | `SEDTC`、`SEDY` | Timing | 元素本身是来自其他域的**二次派生**，通常无意义记录“元素日期何时录入” |
| **明确不适用（禁止）** | `--TPT`、`--TPTNUM`、`--ELTM`、`--TPTREF`、`--RFTDTC` | Timing | SE 的主题是连续 Element 而非时间点（Time Point） |

**含可选追加变量时的完整列序**：
`STUDYID` → `DOMAIN` → `USUBJID` → `SESEQ` → [`SEGRPID` → `SEREFID` → `SESPID`] → `ETCD` → `ELEMENT` → `TAETORD` → `EPOCH` → `SESTDTC` → `SEENDTC` → `SESTDY` → `SEENDY` → [`SEDUR`] → `SEUPDES`

---

## 3. 13 个标准变量全量规范表（Variables Spec 直接抄）

### 3.1 功能分组速记导航（4 组共 13 个）

| 分组 | 回答的问题 | 包含变量 | 数量 |
|---|---|---|---|
| ① 身份与顺序标识 | 这是谁的第几段？ | `STUDYID`、`DOMAIN`、`USUBJID`、`SESEQ` | 4 |
| ② 元素定义 | 这一段叫什么元素？ | `ETCD`、`ELEMENT` | 2 |
| ③ 计划对照与时间轴 | 计划第几步、哪一阶段、起止何时/第几天？ | `TAETORD`、`EPOCH`、`SESTDTC`、`SEENDTC`、`SESTDY`、`SEENDY` | 6 |
| ④ 计划外说明 | 计划外那段发生了什么？ | `SEUPDES` | 1 |

### 3.2 官方物理顺序 13 变量逐字规范表

> 写 Excel Spec 想整列复制粘贴？直接打开：[SE_Variables_IG34.csv](../11_Spec模板库/SE_Variables_IG34.csv)（UTF-8 with BOM，Windows Excel 双击不乱码）。

| # | Variable Name | 官方 Variable Label | Type | CT / Codelist / Format¹ | Role | Core | Spec 常用 Origin | 中文释义与 CDISC Notes 完整细则 |
|---:|---|---|---|---|---|---|---|---|
| 1 | `STUDYID` | Study Identifier | Char | — | Identifier | **Req** | Protocol | 研究唯一编号；全库所有域取值必须完全一致。 |
| 2 | `DOMAIN` | Domain Abbreviation | Char | `SE` | Identifier | **Req** | Assigned | 域两字符缩写，固定填 `"SE"`。 |
| 3 | `USUBJID` | Unique Subject Identifier | Char | — | Identifier | **Req** | Derived | 跨该产品所有研究及申报的全局唯一受试者编号；须与 `DM.USUBJID` 一致。 |
| 4 | `SESEQ` | Sequence Number | **Num** | — | Identifier | **Req** | Derived | 域内受试者记录唯一序号；**必须与实际时间顺序（`SESTDTC` 升序）严格一致**（比一般域要求更严）。 |
| 5 | `ETCD` | Element Code | Char | `*` | **Topic** | **Req** | Derived / Assigned | ① 元素短代码（`ELEMENT` 的配套代码），**限制 ≤8 字符**，无特殊字符限制；一般不作为变量名使用。<br>② 若实际经过的元素偏离计划且需视为新元素，填 **`"UNPLAN"`**。 |
| 6 | `ELEMENT` | Description of Element | Char | `*` | **Synonym Qualifier** | Perm | Derived / Assigned | 元素完整名称，应与 `TE.ELEMENT` 一致。**当 `ETCD = "UNPLAN"` 时必须为空。** |
| 7 | `TAETORD` | Planned Order of Element within Arm | **Num** | — | **Timing** | Perm | Derived / Assigned | 该元素在受试者**被分配 Arm 的计划序列**中的顺序号（非实际顺序）。计划外或乱序元素留空（见 Assumption 6）。 |
| 8 | `EPOCH` | Epoch | Char | `(EPOCH)` | **Timing** | Perm | Derived / Assigned | 该元素在受试者被分配 Arm 计划序列中所属的试验阶段（`C99079`）。偏离/计划外取值规则写入 Define-XML。 |
| 9 | `SESTDTC` | Start Date/Time of Element | Char | `ISO 8601 datetime or interval` | **Timing** | **Req** | Derived | 元素开始日期时间。⚠️ **罕见的必填 `--STDTC`**！不可为空，但允许年/年月等部分日期（见 Assumption 9）。 |
| 10 | `SEENDTC` | End Date/Time of Element | Char | `ISO 8601 datetime or interval` | **Timing** | Exp | Derived | 元素结束日期时间。无缝隙规则下**等于下一行的 `SESTDTC`**。 |
| 11 | `SESTDY` | Study Day of Start of Element | **Num** | — | **Timing** | Perm | Derived | **v3.4 新增**。相对申办方定义 `DM.RFSTDTC` 的元素开始研究日（当天为 1，无第 0 天）。 |
| 12 | `SEENDY` | Study Day of End of Element | **Num** | — | **Timing** | Perm | Derived | **v3.4 新增**。相对申办方定义 `DM.RFSTDTC` 的元素结束研究日（当天为 1，无第 0 天）。 |
| 13 | `SEUPDES` | Description of Unplanned Element | Char | — | **Synonym Qualifier** | Perm | Assigned / Derived | 描述计划外元素期间受试者发生了什么。**仅当 `ETCD = "UNPLAN"` 时填写。** |

> **IG 原文表注说明**：
> - ¹ `*` 表示可能受控术语或试验设计字典（`TE`/`TA`）约束；圆括号 `(EPOCH)` 表示绑定 CDISC/NCI 官方代码表 `C99079`；`SE` 表示固定字面量。
> - 注意 `SEUPDES` 的官方 Role 是 **`Synonym Qualifier`**（而 `SV.SVUPDES` 在 v3.4 中是 `Record Qualifier`，切勿混淆！）。

---

## 4. 固定受控术语（CT）与代码表速查

SE 自身不引入专属复杂码表，仅依赖 2 个标准代码表及 [[TE_试验元素]] 内部字典：

| # | 变量 | Codelist Name | NCI Code | Extensible | 取值要求 / 说明 | 详细码表 |
|---:|---|---|---|---|---|---|
| 1 | `DOMAIN` | `DOMAIN` | `C66734` | Yes | 固定只填 `SE` | — |
| 2 | `EPOCH` | `EPOCH` | `C99079` | **Yes** | 常用 `SCREENING`、`RUN-IN`、`TREATMENT`、`BLINDED TREATMENT`、`OPEN LABEL TREATMENT`、`FOLLOW-UP`（区分空格与连字符）；须与 `TA.EPOCH` 严格一致 | [[CT_通用_基础受控术语#5. EPOCH — 试验阶段（Epoch）]] |
| 3 | `ETCD` | *(来自 `TE` 字典)* | — | — | **≤8 字符**，无特殊字符限制；必须存在于 `TE.ETCD`，计划外固定填 **`UNPLAN`** | 见 [[TE_试验元素]] |
| 4 | `ELEMENT` | *(来自 `TE` 字典)* | — | — | 与 `TE.ELEMENT` 一一对应；`ETCD = "UNPLAN"` 时**必须留空** | 见 [[TE_试验元素]] |

---

## 5. IG 3.4 官方 11 条 Assumptions 逐条全量精讲（PDF p.80–81）

> 导语：IG 强烈建议提交 `SE`，并同时提交定义元素与臂序列的 `TE` 和 `TA`（Section 7.2.2 & 7.2.1）。

| 编号 | 主题 | 官方规则核心内容与 Spec 落地要求 |
|---|---|---|
| **1** | 转换日期来自 `TE` | SE 的起止日期就是 `TE` 中转换事件（`TESTRL`）实际发生的日期。实际经历偏离计划时需医学/统计判断（如单剂量 PK 计划 5 mg / 10 mg 却误给了 7 mg，需决定如何映射）。 |
| **2** | 推导规则写入 Define | 若元素转换日期/时间未在 CRF 直接收集，必须在 **Define-XML 的 Comments 列**说明推断 `SESTDTC` 的方法。 |
| **3** | 异常持续期的表示选择 | 若元素未按计划进行或结束（例如计划 5 天给药+1 周结束，实际 4 周后才进入下一期），申办方须决定表示为“异常长的原元素”，还是“正常元素 + 一段计划外非治疗元素”。 |
| **4** | 计划外元素 `UNPLAN` | 当某段时间无法用任何计划 Element 表示时，创建 `ETCD = "UNPLAN"` 的记录，并在 **`SEUPDES`** 中写明发生情况（同时 `ELEMENT` 与 `TAETORD` 均留空）。 |
| **5** | `SESEQ` 必须按时间顺序 | `SESTDTC` 决定实际元素的时间先后；**`SESEQ` 必须与实际时间顺序严格一致**（IG 明确指出：这比其他域“仅要求 `--SEQ` 在受试者内唯一”更严格！）。 |
| **6** | `TAETORD` 是计划顺序 | `TAETORD` 表示元素在**被分配 Arm 的计划序列**中的顺序号，切勿与实际顺序 `SESEQ` 混淆。以下情况 **`TAETORD` 必须留空**：① `ETCD = "UNPLAN"`；② 元素不在所属 Arm 计划内（如平行臂 A 却用了 B）；③ 虽在 `TE` 中定义但**乱序**（如计划 A→B→C→D，实走 A→D→B→C，则由申办方决定哪些行填 `TAETORD` 并在 Define-XML Comments 说明理由）。 |
| **7** | `EPOCH` 赋值与偏离决策 | 按计划序列执行的受试者，`SE.EPOCH` 须与 `TA.EPOCH` 完全一致。对于 `UNPLAN` 或偏离计划的元素，由申办方决定填什么 `EPOCH`（或留空），并写入 **Define-XML 中 SE 的 `EPOCH` 行**。 |
| **8** | **无缝隙铁律（No Gaps）** | 定义上 Element 之间**不存在空档**，因此**前一个 Element 的 `SEENDTC` 必须永远等于下一个 Element 的 `SESTDTC`**。 |
| **9** | **`SESTDTC` 罕见必填** | 在所有受试者级数据集中，**只有 SE 的 `SESTDTC` 是 `Req`**（其他域 `--STDTC` 均非 Req）。逻辑：既然确认受试者进入了某 Element，就一定存在关于其何时开始的信息（允许不精确，如仅年/年月），故**绝不可为空**。 |
| **10** | 允许追加的 Identifier | 允许按需添加 `SEGRPID`、`SEREFID`、`SESPID`。 |
| **11** | 追加 Timing 的限制 | **11a**：不建议加 `--DTC`/`--DY`（Element 是二次派生，记录录入日无意义）；**11b**：`--DUR` 仅在持续时间为**直接收集**时允许添加；**11c**：禁止加时间点变量（`--TPT`、`--TPTNUM`、`--ELTM`、`--TPTREF`、`--RFTDTC`）。 |

> [!warning] IG 3.4 原文笔误勘误（PDF p.82–84）
> 在 **SDTMIG v3.4 Section 5.3 Examples 1 与 2** 的配套 `dm.xpt` 示范表头中，原文将出生日期列误印为 **`BIRTHDTC`**（8 字符，多了一个 `I`）。
> 正确官方标准变量名为 **`BRTHDTC`**（7 字符，见 Section 5.2 Demographics PDF p.63）。写 DM/SE Spec 或做 QC 时切勿被该表头误导！

---

## 6. 三大核心难点深度剖析

### 6.1 难点一：无缝隙规则、`SESTDTC` 必填与 `SESTDY`/`SEENDY` 研究日

```text
  知情同意            首次给药(T10:32)       第二次换药(T09:47)       进入随访/出组
     │                      │                      │                      │
  [  SCREENING (SCRN)  ][  TREATMENT 1 (IV)  ][  TREATMENT 2 (ORAL)  ][ FOLLOW-UP ]
  2006-06-01            2006-06-03T10:32     2006-06-10T09:47       2006-06-17
                        ▲                    ▲                      ▲
                   SEENDTC(1) =          SEENDTC(2) =           SEENDTC(3) =
                   SESTDTC(2)            SESTDTC(3)             SESTDTC(4)
```

- **精度不一致时的衔接**（见官方 Example 1）：`SCREEN` 的 `SESTDTC` 只有日期（`2006-06-01`），但结束时对应首次给药收集了精确时间（`2006-06-03T10:32`），则 `SCREEN.SEENDTC` 与 `IV.SESTDTC` 都填 `2006-06-03T10:32`，保持**字面完全相等**。
- **同日完成的元素**：如 `FOLLOWUP` 的 `SESTDTC = SEENDTC = 2006-06-17`（未收集时间时允许相同）。
- **`SESTDTC` 为何是全库特例 Req**：只要能确认受试者进入该元素，哪怕只知道年份（`2024`）或年月（`2024-03`），也要填入；**严禁擅自补 `-01`**。
- **`SESTDY`/`SEENDY` 计算（v3.4 新增）**：以 `DM.RFSTDTC` 为第 1 天，之前为负，**无第 0 天**；只要 `RFSTDTC` 或元素起止日期不是完整 `YYYY-MM-DD`，对应研究日**必须留空**。

### 6.2 难点二：`SE` 如何决定 `DM.ACTARMCD`（五类场景完整矩阵）

`DM.ARMCD`/`ARM` 是**计划臂**（永不因执行偏差改变）；`DM.ACTARMCD`/`ACTARM` 是**实际臂**，必须以 `SE` 记录的实际元素序列为依据链：

| 情形 | SE 实际元素序列表现 | `DM.ACTARMCD` / `ACTARM` | `DM.ARMNRS` | `DM.ACTARMUD` |
|---|---|---|---|---|
| **A. 完全按计划走** | 与分配臂在 `TA` 中的序列完全一致 | = `ARMCD` / `ARM` | **空** | 空 |
| **B. 走成另一已定义臂** | 计划 `OI`（ORAL→IV），实际 `IV`→`ORAL`（`IO` 在 `TA` 中存在） | 填实际匹配的 `IO` / `IV-ORAL` | **空** ⚠️ | 空 |
| **C. 只走完前几个元素就退出** | 计划 `IO`（IV→ORAL），只完成 `IV` 即退出（无乱序/错药） | **仍填 `IO` / `IV-ORAL`** | **空** | 空 |
| **D. 含无法匹配任何臂的计划外治疗** | 中途插入 `ETCD = UNPLAN`（如误发他药），组合不在 `TA` 中 | **留空** | `UNPLANNED TREATMENT` | **必填**（描述实给情况） |
| **E. 筛败 / 未分组 / 随机未用药** | 仅 `SCRN`（或 `SCRN`→`RI`），无任何治疗元素 | **留空** | `SCREEN FAILURE` / `NOT ASSIGNED` / `ASSIGNED, NOT TREATED` | 空 |

> [!important] 记住 2 个最容易判错的边界
> 1. **情形 B 不是计划外**：只要实际元素序列在 `TA` 中找得到对应的 Arm，就填那个 Arm 的 `ACTARMCD`，**绝不可**填 `ARMNRS`！
> 2. **情形 C 仍按分配臂**：只走了所属臂的一部分且未错药，IG Example 1（Subject 791）明确要求 `ACTARMCD` 仍填所属臂 `IO`（多阶段未完成二次分配截短例外见 [[DM_人口学]] Assumption 4b）。

### 6.3 难点三：`SE` 与 `TA`/`TE` 联动及 `UNPLAN` 三条硬规则

- **`TE` 是字典**：每个唯一 Element 一行，`ETCD` 唯一，定义 `TESTRL`（开始规则）、`TEENRL`/`TEDUR`。
- **`TA` 是路径模板**：同一 `ETCD` 可在同一 Arm 或不同 Arm 多次出现（如 `Drug A → Rest → Drug A`），由 `TAETORD` 区分步序。
- **`SE` 是个体足迹**：连接 `TA`/`TE` 时**必须用 `ETCD`（不要用 `ELEMENT` 字符串）**；同一 `ETCD` 在同一 Arm 出现两次时，`SE` 两行的 `TAETORD` 也要分别对应（如 2 和 4）。
- **`ETCD = "UNPLAN"` 三条硬规则**：
  1. **`ELEMENT` 必须留空**；
  2. **`TAETORD` 必须留空**；
  3. **`SEUPDES` 应填写**具体发生了什么计划外情况（`EPOCH` 由申办方决策并在 Define-XML 说明）。

---

## 7. IG 3.4 官方 2 个 Examples 完整精编（PDF p.81–84）

> 为便于阅读，省略必填固定列 `STUDYID`、`DOMAIN`；配套 `dm.xpt` 表头已将原文笔误 `BIRTHDTC` 修正为标准 **`BRTHDTC`**。

### Example 1：四阶段交叉试验（按计划 vs 顺序颠倒 vs 提前退出）〔IG p.82–83〕

**`se.xpt`**（注：IG 原文 Example 未展示 v3.4 新增的 `SESTDY`/`SEENDY`，下方括号为按 `RFSTDTC = 2006-06-03` 推算的参考值）

| Row | USUBJID | SESEQ | ETCD | SESTDTC | SEENDTC | SEUPDES | TAETORD | EPOCH | *(SESTDY)* | *(SEENDY)* |
|---:|---|---:|---|---|---|---|---:|---|---:|---:|
| 1 | 789 | 1 | `SCREEN` | 2006-06-01 | 2006-06-03T10:32 | | 1 | `SCREENING` | -2 | 1 |
| 2 | 789 | 2 | `IV` | 2006-06-03T10:32 | 2006-06-10T09:47 | | 2 | `TREATMENT 1` | 1 | 8 |
| 3 | 789 | 3 | `ORAL` | 2006-06-10T09:47 | 2006-06-17 | | 3 | `TREATMENT 2` | 8 | 15 |
| 4 | 789 | 4 | `FOLLOWUP` | 2006-06-17 | 2006-06-17 | | 4 | `FOLLOW-UP` | 15 | 15 |
| 5 | 790 | 1 | `SCREEN` | 2006-06-01 | 2006-06-03T10:14 | | 1 | `SCREENING` | -2 | 1 |
| 6 | 790 | 2 | `IV` | 2006-06-03T10:14 | 2006-06-10T10:32 | | *(空)* | `TREATMENT 1` | 1 | 8 |
| 7 | 790 | 3 | `ORAL` | 2006-06-10T10:32 | 2006-06-17 | | *(空)* | `TREATMENT 2` | 8 | 15 |
| 8 | 790 | 4 | `FOLLOWUP` | 2006-06-17 | 2006-06-17 | | 4 | `FOLLOW-UP` | 15 | 15 |
| 9 | 791 | 1 | `SCREEN` | 2006-06-01 | 2006-06-03T10:17 | | 1 | `SCREENING` | -2 | 1 |
| 10 | 791 | 2 | `IV` | 2006-06-03T10:17 | 2006-06-07 | | 2 | `TREATMENT 1` | 1 | 5 |

**配套 `dm.xpt`**（已修正原文 `BIRTHDTC` → `BRTHDTC`）

| Row | USUBJID | SUBJID | RFSTDTC | RFENDTC | SITEID | INVNAM | BRTHDTC | AGE | AGEU | SEX | RACE | ETHNIC | ARMCD | ARM | ACTARMCD | ACTARM | ARMNRS | ACTARMUD | COUNTRY |
|---:|---|---|---|---|---|---|---|---:|---|---|---|---|---|---|---|---|---|---|---|
| 1 | 789 | 001 | 2006-06-03 | 2006-06-17 | 01 | SMITH, J | 1948-12-13 | 57 | YEARS | M | WHITE | HISPANIC OR LATINO | `IO` | `IV-ORAL` | `IO` | `IV-ORAL` | | | USA |
| 2 | 790 | 002 | 2006-06-03 | 2006-06-17 | 01 | SMITH, J | 1955-03-22 | 51 | YEARS | M | WHITE | NOT HISPANIC OR LATINO | `OI` | `ORAL-IV` | `IO` | `IV-ORAL` | | | USA |
| 3 | 791 | 003 | 2006-06-03 | 2006-06-07 | 01 | SMITH, J | 1956-07-17 | 49 | YEARS | M | WHITE | NOT HISPANIC OR LATINO | `IO` | `IV-ORAL` | `IO` | `IV-ORAL` | | | USA |

**要点解读**：
- **789**：完全按 `IV-ORAL` 计划执行；注意 `SCREEN.SEENDTC` 与 `IV.SESTDTC` 精确到分钟并完全相等；`FOLLOWUP` 同日开始结束。
- **790**：计划 `OI`（ORAL→IV），实际错走 `IV`→`ORAL`。因顺序乱了，Row 6–7 的 **`TAETORD` 留空**（Assumption 6）；申办方选择按实际顺序赋 `EPOCH`（`TREATMENT 1`/`2`）；DM 中 `ARMCD = OI`、`ACTARMCD = IO`、`ARMNRS` 空。
- **791**：计划 `IO`，只完成 `IV` 即退出；因实际部分完全符合计划臂，DM 中 `ACTARMCD` 仍为 **`IO`**。

### Example 2：两阶段分配试验（截短退出 + 双盲期误发药 `UNPLAN`）〔IG p.83–84〕

本例对应 TA Example Trial 3（第 1 阶段双盲随机 `A`/`B`，第 2 阶段按疗效分配开放期 `A`/`R`）。给药仅记录日期无时间，故同日转换时的归属算法须写入 Define-XML。

**`se.xpt`**

| Row | USUBJID | SESEQ | ETCD | SESTDTC | SEENDTC | SEUPDES | TAETORD | EPOCH |
|---:|---|---:|---|---|---|---|---:|---|
| 1 | 123 | 1 | `SCRN` | 2006-06-01 | 2006-06-03 | | 1 | `SCREENING` |
| 2 | 123 | 2 | `DBA` | 2006-06-03 | 2006-06-10 | | 2 | `BLINDED TREATMENT` |
| 3 | 456 | 1 | `SCRN` | 2006-05-01 | 2006-05-03 | | 1 | `SCREENING` |
| 4 | 456 | 2 | `DBA` | 2006-05-03 | 2006-05-31 | | 2 | `BLINDED TREATMENT` |
| 5 | 456 | 3 | **`UNPLAN`** | 2006-05-31 | 2006-06-13 | `Drug B dispensed in error` | *(空)* | `BLINDED TREATMENT` |
| 6 | 456 | 4 | `RSC` | 2006-06-13 | 2006-07-30 | | 3 | `OPEN LABEL TREATMENT` |

**配套 `dm.xpt`**（已修正原文 `BIRTHDTC` → `BRTHDTC`）

| Row | USUBJID | SUBJID | RFSTDTC | RFENDTC | SITEID | INVNAM | BRTHDTC | AGE | AGEU | SEX | RACE | ETHNIC | ARMCD | ARM | ACTARMCD | ACTARM | ARMNRS | ACTARMUD | COUNTRY |
|---:|---|---|---|---|---|---|---|---:|---|---|---|---|---|---|---|---|---|---|---|
| 1 | 123 | 012 | 2006-06-03 | 2006-06-10 | 01 | JONES, D | 1943-12-08 | 62 | YEARS | M | ASIAN | HISPANIC OR LATINO | `A` | `A` | `A` | `A` | | | USA |
| 2 | 456 | 103 | 2006-05-03 | 2006-07-30 | 01 | JONES, D | 1950-05-15 | 55 | YEARS | F | WHITE | NOT HISPANIC OR LATINO | `AR` | `A-Rescue` | *(空)* | *(空)* | `UNPLANNED TREATMENT` | `Drug B dispensed for part of Drug A element` | USA |

**要点解读**：
- **123**：双盲随机 A 后未进入开放期分配即退出，只走 2 个元素，DM 使用截短代码 **`A`**（DM Assumption 4b 例外）。
- **456**：双盲期最后 2 周误发 Drug B，单独拆出 `SESEQ = 3`、`ETCD = "UNPLAN"`、`SEUPDES = "Drug B dispensed in error"`、`TAETORD` 留空，但申办方仍将 `EPOCH` 设为 `BLINDED TREATMENT`；因整体治疗混合了 A 和 B，不匹配任何计划臂，DM 中 `ACTARMCD`/`ACTARM` 留空、`ARMNRS = "UNPLANNED TREATMENT"`、`ACTARMUD` 详述原因。

---

## 8. Spec 撰写与 SAS 编程派生实战手册

### 8.1 编写 SE Spec 的 5 张表必检清单

| Spec 工作表 | 必检项 |
|---|---|
| **`Datasets`** | Dataset=`SE`、Label=`Subject Elements`、Class=`SPECIAL PURPOSE`、Structure=`One record per actual Element per subject`、Keys=`STUDYID, USUBJID, ETCD, SESTDTC`、Repeating=`Yes`。 |
| **`Variables`** | 13 列严格按物理顺序排列；4 个 Num（`SESEQ`/`TAETORD`/`SESTDY`/`SEENDY`）、9 个 Char；Core（Req 6 / Exp 1 / Perm 6）；核对 **`SESTDTC` = Req**、`SEUPDES` Role = **`Synonym Qualifier`**。 |
| **`Methods`** | 写明每个 Element 的 `SESTDTC`/`SEENDTC` 转换事件来源（对齐 `TE.TESTRL`）、无缝隙规则、`UNPLAN` 判定阈值、`TAETORD` 留空规则、偏离时 `EPOCH` 赋值原则、**`SESTDY`/`SEENDY` 算法**、以及同日跨 Element 观测归属规则。 |
| **`CodeLists`** | `DOMAIN` 固定 `SE`；`EPOCH` 绑定 `C99079`（`(EPOCH)`，Extensible=Yes）；`ETCD` 注明源自 `TE` 且计划外用 `UNPLAN`。 |
| **`ValueLevel`** | 一般无需；`SE` 不在 IG §8.4 `SUPP--` 父域范围内，优先检查标准列与允许追加项（自由文本评论用 `CO`）。 |

### 8.2 核心变量标准派生逻辑与边界条件

| 变量 | 标准派生逻辑 / Spec Methods 写法 | 易踩工程坑 |
|---|---|---|
| `SESTDTC` / `SEENDTC` | 按 `TE.TESTRL` 从 `DS`（知情/完成/退出）、`EX`（首次/末次给药）、`PR`/`EC` 提取转换日期；再按时间排序后用“下一行 `SESTDTC`”强制回写本行 `SEENDTC`（保证无缝隙）。 | 忽略时间精度差异，或直接从两个不同源各算起止造成 1～2 天 gap。 |
| `SESEQ` | 按 `USUBJID`、`SESTDTC`（以及同日时的计划顺序/业务规则）排序后生成 `1, 2, 3...`。 | 仅保证唯一未按时间顺序排，违反 Assumption 5！ |
| `ETCD` / `ELEMENT` | 用 `ETCD` 左关联 `TE` 取标准 `ELEMENT`；`ETCD = "UNPLAN"` 时清空 `ELEMENT` 并填 `SEUPDES`。 | `ELEMENT` 手写导致与 `TE.ELEMENT` 大小写或剂量文字不一致。 |
| `TAETORD` / `EPOCH` | 与 `DM.ARMCD` + `ETCD`（按顺序）匹配 `TA`；若 `ETCD = "UNPLAN"` 或顺序/归属偏离计划臂，清空 `TAETORD`，`EPOCH` 按申办方规则赋值并记入 Define。 | 误把 `SESEQ` 当成 `TAETORD` 填给乱序或 `UNPLAN` 记录。 |
| `SESTDY` / `SEENDY` | 与 `DM.RFSTDTC` 计算整数研究日（无第 0 天）；部分日期或 `RFSTDTC` 为空时留空。 | 忘掉 v3.4 新增了这两个变量，或参考日当天算成 `0`。 |

**SAS 派生与无缝隙校验模板**：

> **实跑核查**　本例 `se_raw` 要求预先核实 EPOCH。按实际阶段映射，不能以 ELEMENT 名称直接替代。终末 SEENDTC 超过 DM.RFPENDTC 时应回查双方数据，不得直接截短。

```sas
/* 1. 按受试者与实际开始日期时间排序，派生 SESEQ（严格时间顺序） */
proc sort data=se_raw out=se_sorted;
    by usubjid sestdtc _tie_order; /* _tie_order 用于解决同日同秒转换的先后 */
run;

/* 2. 使用反向排序滞后法，用下一行的 SESTDTC 回写当前行的 SEENDTC（保证无缝隙） */
data se_nogap;
    set se_sorted;
    by usubjid;
    if first.usubjid then seseq = 0;
    seseq + 1;
run;

proc sort data=se_nogap out=se_rev;
    by usubjid descending seseq;
run;

data se_linked;
    length _next_sestdtc seendtc_chk $40;
    set se_rev;
    by usubjid;
    retain _next_sestdtc;
    if first.usubjid then do;
        _next_sestdtc = '';
        seendtc_chk = seendtc; /* 最后一行保留完成/退出/失访等结束时间 */
    end;
    else do;
        seendtc_chk = _next_sestdtc; /* 强制无缝隙：SEENDTC = 下一行 SESTDTC */
    end;
    _next_sestdtc = sestdtc;
    drop _next_sestdtc;
run;

/* 3. 恢复升序并派生 SESTDY / SEENDY（v3.4 新增，无第 0 天） */
proc sort data=se_linked; by usubjid seseq; run;

data se_final;
    merge se_linked(in=a) dm(keep=usubjid rfstdtc);
    by usubjid;
    if a;
    seendtc = seendtc_chk;

    /* 计划外元素三条硬规则防御 */
    if upcase(etcd) = 'UNPLAN' then do;
        call missing(element, taetord);
    end;

    /* 计算研究日（仅完整 YYYY-MM-DD） */
    if index(strip(rfstdtc), '/') = 0 and prxmatch('/^\d{4}-\d{2}-\d{2}(T\d{2}(:\d{2}(:\d{2}(\.\d+)?)?)?(Z|[+-]\d{2}:\d{2})?)?$/', strip(rfstdtc)) then do;
        _rfdt = input(substr(strip(rfstdtc), 1, 10), ?? yymmdd10.);
        if index(strip(sestdtc), '/') = 0 and prxmatch('/^\d{4}-\d{2}-\d{2}(T\d{2}(:\d{2}(:\d{2}(\.\d+)?)?)?(Z|[+-]\d{2}:\d{2})?)?$/', strip(sestdtc)) then do;
            _stdt = input(substr(strip(sestdtc), 1, 10), ?? yymmdd10.);
            if not missing(_stdt) and not missing(_rfdt) then
                sestdy = _stdt - _rfdt + (_stdt >= _rfdt);
        end;
        if index(strip(seendtc), '/') = 0 and prxmatch('/^\d{4}-\d{2}-\d{2}(T\d{2}(:\d{2}(:\d{2}(\.\d+)?)?)?(Z|[+-]\d{2}:\d{2})?)?$/', strip(seendtc)) then do;
            _endt = input(substr(strip(seendtc), 1, 10), ?? yymmdd10.);
            if not missing(_endt) and not missing(_rfdt) then
                seendy = _endt - _rfdt + (_endt >= _rfdt);
        end;
    end;
    drop seendtc_chk _tie_order _rfdt _stdt _endt;
run;
```

---

## 9. 与其他域的跨表一致性勾稽矩阵

| 关联域 | 关键勾稽规则（QC 必查） |
|---|---|
| **[[DM_人口学]]** | `SE.USUBJID` ⊆ `DM.USUBJID`；`SE` 实际元素序列决定 `DM.ACTARMCD`/`ACTARM`（含 `UNPLAN` → `ARMNRS='UNPLANNED TREATMENT'`）；`DM.RFXSTDTC` = 首个治疗元素 `SESTDTC`、`DM.RFXENDTC` 通常 = 末个治疗元素 `SEENDTC`；`SESTDY`/`SEENDY` 以 `DM.RFSTDTC` 为基准；最后一条 `SEENDTC` 对齐 `DM.RFENDTC`/`RFPENDTC`。 |
| **[[TE_试验元素]]** | 除 `UNPLAN` 外，所有 `SE.ETCD` 必须存在于 `TE.ETCD`，且 `SE.ELEMENT = TE.ELEMENT`；元素起止对应 `TE.TESTRL`/`TEENRL` 定义。 |
| **[[TA_试验臂]]** | 按计划走的元素，`SE.TAETORD`、`SE.EPOCH`、`SE.ETCD` 须与 `TA` 中该受试者 `DM.ARMCD` 对应行完全一致。 |
| **[[SV_受试者访视]]** | 访视与 Element 非一一对应（单次访视可跨元素）；若 `SV` 添加 `EPOCH`/`TAETORD`，须取访视**开始时**落在哪个 SE 记录的值。 |
| **[[EX_暴露]] / [[EC_按收集方式记录的暴露]] / [[PR_操作与程序]]** | 治疗元素起止通常源自 `EX` 首次/末次实际给药日期；无 `EX` 记录的受试者一般不应有治疗元素。 |
| **[[DS_处置]]** | 首条 `SESTDTC` 常与知情同意里程碑一致；末条 `SEENDTC` 应与完成/退出/失访/死亡日期一致（筛败者常仅 1 条 `SCRN`）。 |
| **[[AE_不良事件]]**（及各类观察域） | 用 `--DTC`/`--STDTC` 与 SE 区间比较可派生各域的 `EPOCH`；SE 本身不记录 AE/LB 等内容。 |
| **[[CO_评论]]** | 用 `RDOMAIN="SE"`、`IDVAR="SESEQ"` 和对应的 `IDVARVAL` 定位具体元素记录。§8.4 的补充限定父域不含 SE。 |
| **[[RELREC_记录关系]]** | 一般无需建立（通过 `ETCD`/`TAETORD` 即可与 `TE`/`TA` 关联）。 |

---

## 10. 常见错误清单 + Pinnacle 21 核查对照与 cSDRG 说明模板

### 10.1 高频错误快速自查表

| 类别 | 典型错误 | 正确做法 |
|---|---|---|
| **必填与空档** | `SESTDTC` 留空 | `SESTDTC` 是 **Req**，哪怕只有年/年月也必须填（严禁补 `-01`） |
| **无缝隙** | 前行 `SEENDTC = 2024-03-01`、下行 `SESTDTC = 2024-03-03` | 相邻元素必须首尾相等；真有空档应插入 `UNPLAN` |
| **顺序** | `SESEQ` 未按 `SESTDTC` 升序排列 | 严格按时间顺序编号 `1, 2, 3...` |
| **计划外** | `ETCD = UNPLAN` 却填了 `ELEMENT` 或 `TAETORD`，或漏填 `SEUPDES` | 三条硬规则：`ELEMENT` 空、`TAETORD` 空、`SEUPDES` 填说明 |
| **顺序混淆** | 乱序受试者仍把 `TAETORD` 编成 `1, 2, 3` | `TAETORD` 是计划顺序，乱序元素按 Assumption 6 留空 |
| **字典** | `ETCD` 在 `TE` 中找不到、超 8 字符，或 `ELEMENT` 与 `TE` 不一致 | 连接 `TE` 赋值，`ETCD` ≤8 字符 |
| **CT** | `EPOCH` 写成 `TREATMENT PERIOD 1` 或小写 | 使用 `(EPOCH)` `C99079` Submission Value 并与 `TA` 逐字一致 |
| **DM 联动** | `SE` 含 `UNPLAN` 错药，`DM.ACTARMCD` 仍填原臂 | 按五类矩阵重核 `ACTARMCD`/`ARMNRS`/`ACTARMUD` |
| **研究日** | `SESTDY`/`SEENDY` 参考日写成 `0` 或部分日期硬算 | 第 1 天为 `RFSTDTC` 当日，无第 0 天；部分日期留空 |
| **时间点** | 强行给 SE 添加 `--TPT`/`--TPTNUM`/`--ELTM` | 禁止（Assumption 11c） |

### 10.2 高频 Pinnacle 21（SDTMIG 3.4）核查提示与 cSDRG 说明模板

| 典型 P21 提示方向（参考 ID） | 常见触发原因 | 是真错吗？ / 标准处理与 cSDRG 话术 |
|---|---|---|
| `SD0085` / `SD0086`（相邻 Element 存在间隙或重叠） | 转换时间未做无缝隙对齐 | **真错，必改**。按 `SEENDTC(i) = SESTDTC(i+1)` 修正；确属未覆盖阶段改建 `UNPLAN`。 |
| `SD0008` / `SD0002`（`SESTDTC` 缺失或非 ISO 8601） | 遗漏元素开始日期或格式不规范 | **真错，必改**。补齐 ISO 8601 开始日期（允许部分精度）。 |
| 试验元素引用完整性检查点（`ETCD` 不在 `TE` 中；具体规则号以目标 P21 规则库为准） | 拼写/大小写错误或漏建 `TE` 记录 | **真错，必改**。非 `UNPLAN` 的 `ETCD` 必须精确匹配 `TE.ETCD`。 |
| `SD0067`（`SESEQ` 与时间顺序不一致） | 仅按原始导入顺序编号 | **真错，必改**。按 `USUBJID, SESTDTC` 升序重算 `SESEQ`。 |
| `SD1078`（`SEENDTC` 早于 `SESTDTC`） | 跨日/格式混用或源数据日期录入倒挂 | **真错，必改**。核查源数据与 `EX`/`DS` 日期。 |
| `UNPLAN` 元素规则检查点（仍含 `TAETORD`/`ELEMENT`；具体规则号以目标 P21 规则库为准） | 违反 Assumption 4 & 6 | **真错，必改**。清空 `ELEMENT` 与 `TAETORD`，保留 `SEUPDES`。 |
| *(cSDRG 说明场景)* 同日跨元素归属歧义 | 转换日期仅收集日期无时间（同 Example 2） | **非错，须在 cSDRG 与 Define-XML 声明**：*"Because transition dates were collected without time, observations occurring on transition dates were assigned to [Epoch/Element] per the algorithm documented in Define-XML (SE.SESTDTC / EPOCH Comments)."* |

---

## 11. SDTMIG v3.4 vs v3.3 完整差异清单（含 Appendix E p.455）

| 变更项 | SDTMIG v3.3 | SDTMIG v3.4 | Spec 升级动作 |
|---|---|---|---|
| **新增变量** | 无 | 新增 **`SESTDY`**、`SEENDY`（Timing / Perm / Num） | Variables 表在 `SEENDTC` 后、`SEUPDES` 前补两列并派生 |
| **标准变量总数** | 11 个 | **13 个**（Req 6 / Exp 1 / Perm 6） | 同步更新 Define-XML 与 SAS 保留列序 |
| **ISO 8601 格式标注** | `ISO 8601` | **`ISO 8601 datetime or interval`** | 更新 Spec 格式描述列 |
| **数据集结构 / Key / Assumptions** | One record per actual Element per subject；`STUDYID, USUBJID, ETCD, SESTDTC`；11 条 Assumptions | 完全一致 | 无需重构主键或 `UNPLAN` 规则 |
| **CT 依赖** | `(EPOCH)` | `(EPOCH)`（`C99079`，可扩展） | 核对锁定 CT 版本 |

项目级全库差异见 [[10_版本差异_v3.3与v3.4]]。

---

## 12. 原文页码速查与进阶自测题

### 12.1 原文页码速查（`SDTMIG_v3.4.pdf`）

| 内容 | PDF 页码 |
|---|---|
| SE Description / Overview & Specification（13 变量） | 79–80 |
| SE Assumptions 1–11 | 80–81 |
| Example 1（四阶段交叉试验：正常/乱序/早退 `SE + DM`） | 81–83 |
| Example 2（两阶段试验：截短退出与 `UNPLAN` 误发药 `SE + DM`） | 83–84 |
| Appendix E（v3.4 相对 v3.3 修订历史：Added SESTDY and SEENDY） | 455 |
| 关联章节：7.2.1 `TA` / 7.2.2 `TE` / 4.4.4 `--DY` | 见对应域文档 |

### 12.2 进阶自测题（8 题，点击展开答案）

> [!question]- 题 1：在所有受试者级 SDTM 数据集中，哪个 `--STDTC` 是罕见的 `Req`（必填）？如果只收集到年份可以吗？
> **`SE.SESTDTC`**（Assumption 9）。可以只填年份（如 `"2024"`）或年月（`"2024-03"`），**但绝不可为空**，也严禁擅自补 `-01`。

> [!question]- 题 2：受试者上一个 Element 的 `SEENDTC` 为 `2024-03-01`，下一个 Element 的 `SESTDTC` 可以是 `2024-03-03` 吗？如果中间确实有 2 天停药观察怎么办？
> **不可以。** Element 之间定义上无缝隙，前一行 `SEENDTC` 必须等于下一行 `SESTDTC`（Assumption 8）。若确实存在不属于任何计划元素的 2 天，需决策延长既有元素，或插入一条 `ETCD = "UNPLAN"`、`SESTDTC = "2024-03-01"`、`SEENDTC = "2024-03-03"` 的计划外记录。

> [!question]- 题 3：当 `SE.ETCD = "UNPLAN"` 时，`ELEMENT`、`TAETORD`、`SEUPDES` 分别必须怎么处理？
> 三条硬规则：**`ELEMENT` 必须留空**；**`TAETORD` 必须留空**；**`SEUPDES` 应填写**具体发生了什么计划外情况。

> [!question]- 题 4：交叉试验计划先 `ORAL` 后 `IV`（`OI`），某受试者实际先 `IV` 后 `ORAL`（`IO` 在 `TA` 中存在）。`SE` 的 `SESEQ`、`TAETORD` 和 `DM` 的 `ACTARMCD`、`ARMNRS` 分别怎么填？
> - `SE`：`SESEQ` 按实际顺序编（`IV` 在前为 2、`ORAL` 在后为 3）；乱序的两行 **`TAETORD` 均留空**（Assumption 6）。
> - `DM`：`ARMCD = "OI"`（计划不变）、**`ACTARMCD = "IO"`**（匹配 `TA` 中的 `IO` 臂）、**`ARMNRS` 留空**。

> [!question]- 题 5：双盲期前半程用 Drug A、后半程误发 Drug B（混合治疗不匹配任何 `TA` 臂），`SE` 和 `DM` 怎么填？
> - `SE`：把误发 Drug B 的时间段单独建一行 `ETCD = "UNPLAN"`、`ELEMENT` 空、`TAETORD` 空、`SEUPDES = "Drug B dispensed in error"`。
> - `DM`：`ARMCD`/`ARM` 保持计划值；**`ACTARMCD`/`ACTARM` 留空**；**`ARMNRS = "UNPLANNED TREATMENT"`**；`ACTARMUD` 填写具体描述。

> [!question]- 题 6：为什么 SE 的 `SESEQ` 要求比 AE/LB 等域的 `--SEQ` 更严格？
> 其他域的 `--SEQ` 通常只要求在受试者内唯一即可；而 **SE Assumption 5 明确要求 `SESEQ` 必须与实际时间顺序（`SESTDTC` 升序）严格一致**。

> [!question]- 题 7：SDTMIG v3.4 相比 v3.3 给 SE 新增了哪 2 个变量？`SE.SEUPDES` 的 Role 是什么？
> 新增 **`SESTDY`** 与 **`SEENDY`**（Timing / Perm / Num）。`SE.SEUPDES` 的 Role 是 **`Synonym Qualifier`**（注意区别于 `SV.SVUPDES` 的 `Record Qualifier`）。

> [!question]- 题 8：看 IG 3.4 Section 5.3 Examples 1–2 的示范 `dm.xpt` 表头时，为什么不能直接复制 `BIRTHDTC`？
> **`BIRTHDTC` 是 IG 3.4 原文笔误**（8 字符，多了一个 `I`）。标准官方变量名是 **`BRTHDTC`**（7 字符，见 Section 5.2 Demographics）。

---

## 相关笔记

- [[00_SDTM教程总索引]]
- [[CT_通用_基础受控术语]]
- [[DM_人口学]]
- [[TA_试验臂]]
- [[TE_试验元素]]
- [[SV_受试者访视]]
- [[EX_暴露]]
- [[EC_按收集方式记录的暴露]]
- [[PR_操作与程序]]
- [[DS_处置]]
- [[AE_不良事件]]
- [[CO_评论]]
- [[SUPP_补充限定]]
- [[RELREC_记录关系]]
- [[06_日期时间与ISO8601]]
- [[09_DefineXML与Pinnacle21]]
- [[10_版本差异_v3.3与v3.4]]
