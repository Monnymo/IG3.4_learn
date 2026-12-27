---
title: TD 试验疾病评估（Trial Disease Assessments）
tags:
  - SDTM
  - SDTMIG34
  - 试验设计域
  - TD
  - Spec参考
category: 试验设计域
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
related:
  - "[[00_SDTM教程总索引]]"
  - "[[TV_试验访视]]"
  - "[[TA_试验臂]]"
  - "[[TE_试验元素]]"
  - "[[TM_试验疾病里程碑]]"
  - "[[SM_受试者疾病里程碑]]"
  - "[[RS_疾病反应与临床分类]]"
  - "[[TR_肿瘤结果]]"
  - "[[TU_肿瘤识别]]"
created: 2026-12-06
updated: 2026-12-20
---

# TD 试验疾病评估（Trial Disease Assessments）

> [!summary] 定位：写 TD Spec 的单点参考手册（无需再翻 IG 3.4）
> - TD 是肿瘤/周期性疗效评估的**“评估节律表”**：按 **“每个恒定评估周期/模式一行”** 展开，用 **`TDANCVAR`（ADSL 锚点变量名） + `TDSTOFF` + `TDTGTPAI` + `TDMINPAI`/`TDMAXPAI` + `TDNUMRPT`** 描述方案规定的评估间隔与允许窗口，用于评估时间偏倚（assessment time bias）分析（尤其是 PFS 终点）。
> - 本文档完整收录 **SDTMIG v3.4 Section 7.3.2（PDF 第 410–414 页）** 及 **Appendix E（PDF p.453, 458）** 的全部元数据、**9 个全 `Req` 变量逐字规范**、**5 条 Assumptions**（含 **v3.4 新增 Assumption 4**：明确 `TDSTOFF` 指向**首个评估间隔的起点**而非首次评估当天，彻底修正旧版 `P60W`/`P120W` 误区）、**官方 3 个 Examples（多段变间隔 / 双锚点 Rest / 随机+扩展期再基线）** 及原文勘误、跨标准 `ADSL` 勾稽与 P21/cSDRG 话术。
> - Excel 可直接复制粘贴的 Spec 模板：[TD_Variables_IG34.csv](../11_Spec模板库/TD_Variables_IG34.csv)（UTF-8 with BOM，9 个标准变量）。

分类：试验设计域 ｜ 总索引：[[00_SDTM教程总索引]] ｜ 访视对照：[[TV_试验访视]] ｜ 实际评估域：[[RS_疾病反应与临床分类]]、[[TR_肿瘤结果]]、[[TU_肿瘤识别]]

---

## 1. TD 定位、核心概念与边界（放什么 / 不放什么）

> [!note] 零基础提示：TD 管“疾病评估节律”，TV 管“人到医院”
> 肿瘤研究中，受试者可能每 3 周到院给药一次（进 [[TV_试验访视]]），但每 8 周才做一次 CT/MRI 影像评估（进 TD）。若实际影像评估系统性偏晚，无进展生存期（PFS）会被人为拉长；TD 为**评估时间偏倚（assessment time bias）**分析提供了可计算的计划基准。

| ✅ 放 TD | ❌ 不放 TD（应放哪里） |
|---|---|
| 方案规定、可用“锚点 + 偏移 + 固定间隔 + 窗口”描述的疾病评估节律（典型为 RECIST 肿瘤评估） | 实际评估日期、病灶测量及疗效反应结果 → [[TU_肿瘤识别]]、[[TR_肿瘤结果]]、[[RS_疾病反应与临床分类]] |
| 分段变化的评估节律（如前 48 周每 8 周、之后每 12 周、再之后每 24 周）的**每一段** | 到院访视安排（与评估绑定且无独立节律时仅建 TV）→ [[TV_试验访视]] |
| 开放式持续评估模式（“一直做到疾病进展/死亡”）的最后一段 | **休息期（Rest Period）**（无评估发生，不占 TD 行）→ [[TA_试验臂]]、[[TE_试验元素]] |
| 扩展期/第 2 周期重新基线（更换新锚点 `ANCH2DT`）后的评估模式 | 因受试者而异、事件驱动、无法用固定模式描述的评估节律（**IG 明确此时不应建 TD**） |
| | 评估方法（CT/MRI）、标准版本（RECIST 1.1）、`USUBJID`、`ARMCD`、`VISITNUM` |

> [!important] TD 的适用局限（Assumption 1，PDF p.411）
> - IG 原文明确指出：TD 主要是**针对 RECIST 评估与评估时间偏倚分析**设计的，即便在肿瘤领域也效用有限（例如套用到 Cheson 或其他标准可能困难或不合适）。
> - 非肿瘤研究可以使用 TD，但通常没有必要。
> - **TD 只描述“什么时候评估”，不描述“评估什么”**：9 个变量全是时间/次数参数，不含 `--TESTCD`、`--METHOD`。

---

## 2. 数据集级元数据与物理结构（Datasets Spec 直接抄）

| 元数据属性 | 标准取值 | 备注 |
|---|---|---|
| Dataset Name | `TD` | 域缩写大写 |
| Filename | `td.xpt` | SAS Transport V5 文件名小写 |
| Dataset Label | `Trial Disease Assessments` | ≤40 字符 |
| Class | `TRIAL DESIGN` | 试验设计类（IG 表中写 `Trial Design`） |
| Structure | `One record per planned constant assessment period` | 每个恒定间隔评估模式一行 |
| Purpose | `Tabulation` | 制表数据集 |
| Repeating | `Yes` | 同一研究通常 2～6 行 |
| IsReferenceData | `Yes` | 试验级参考数据（不含 `USUBJID`） |
| Primary Keys | `STUDYID`, `TDORDER` | 唯一主键 |
| 是否有 `--SEQ` | **无** | 不设 `TDSEQ`；模式顺序由 `TDORDER` 表达 |
| 是否有 `ARMCD` | **无** | v3.4 TD 规范表无臂变量；若各臂节律不同，须在方案/Define/ADaM 说明 |
| 允许追加变量 | 无 | 严禁自建 `ARMCD`、`TDPAICND`、`USUBJID` 等列 |
| 标准变量总数 | **9 个** | **Req 9（全部必填！）**；**Char 7 / Num 2**（仅 `TDORDER`、`TDNUMRPT` 为 Num） |
| 域级版本号 | **已移除** | IG 3.4 Appendix E §2.5（p.453）移除了旧版标注的 `Trial Design, Version 3.2` |

---

## 3. 9 个标准变量逐字规范表（Variables Spec 直接抄）

> Excel 直接复制粘贴：[TD_Variables_IG34.csv](../11_Spec模板库/TD_Variables_IG34.csv)（UTF-8 with BOM，Windows Excel 双击不乱码）。

顺序严格按 **SDTMIG v3.4 Section 7.3.2（PDF pp. 410–411）**——**全部 9 个变量均为 `Req`，任何一行均不可留空**：

| # | Variable Name | 官方 Variable Label | Type | CT / Codelist / Format¹ | Role | Core | Spec 常用 Origin | 官方 CDISC Notes 完整细则与中文说明 |
|---:|---|---|---|---|---|---|---|---|
| 1 | `STUDYID` | Study Identifier | Char | — | Identifier | **Req** | Protocol | `Unique identifier for a study.` 全库所有域取值必须完全一致。 |
| 2 | `DOMAIN` | Domain Abbreviation | Char | `TD` | Identifier | **Req** | Assigned | `Two-character abbreviation for the domain.` 每行固定填 `"TD"`。 |
| 3 | `TDORDER` | Sequence of Planned Assessment Schedule | **Num** | — | **Timing** | **Req** | Assigned | `A number given to ensure ordinal sequencing of the planned assessment schedules within a trial.` 排序的是**评估模式**，不是第几次评估。 |
| 4 | `TDANCVAR` | Anchor Variable Name | Char | — | **Timing** | **Req** | Assigned | **跨标准引用**：存放 **ADaM `ADSL`** 中的锚点日期变量**名**（如 `"ANCH1DT"`、`"ANCH2DT"`），**不是日期值**。默认首个模式用 `ANCH1DT`。 |
| 5 | `TDSTOFF` | Offset from the Anchor | Char | `ISO 8601 duration` | **Timing** | **Req** | Protocol | 相对 `TDANCVAR` 锚点日期的固定偏移。**IG 3.4 统一为正值或零**（如 `P0D`、`P48W`、`P96W`）。**指向本模式首个间隔的起点**（见 Assumption 4）。 |
| 6 | `TDTGTPAI` | Planned Assessment Interval | Char | `ISO 8601 duration` | **Timing** | **Req** | Protocol | `The planned interval between disease assessments represented in ISO 8601 character format.` 相邻评估目标间隔（如 `P8W`、`P12W`、`P24W`）。 |
| 7 | `TDMINPAI` | Planned Assessment Interval Minimum | Char | `ISO 8601 duration` | **Timing** | **Req** | Protocol | 允许间隔的**下限**（绝对时长，非负值）。如目标 `P8W`、提前 3 天 → `P53D`。 |
| 8 | `TDMAXPAI` | Planned Assessment Interval Maximum | Char | `ISO 8601 duration` | **Timing** | **Req** | Protocol | 允许间隔的**上限**（绝对时长）。如目标 `P8W`、延后 1 周 → `P9W`。 |
| 9 | `TDNUMRPT` | Maximum Number of Actual Assessments | **Num** | — | Record Qualifier | **Req** | Protocol / Derived | 该评估模式的最大评估次数。开放式模式（直到进展/死亡）填**分析时全研究任意受试者在该模式下实际发生的最大评估次数**。 |

> **IG 原文表注说明**：¹ 纯文本 `ISO 8601 duration` 表示遵循 ISO 8601 持续时间格式（详见 [[06_日期时间与ISO8601]]）。

### 3.1 易混变量辨析

| 容易混的点 | 正确理解 |
|---|---|
| `TDORDER` vs `--SEQ` | `TDORDER` 排序的是“恒定评估模式”，TD 无 `TDSEQ`。 |
| `TDANCVAR` vs 锚点日期值 | `TDANCVAR` 装的是 **ADSL 变量名字符串**（如 `ANCH1DT`），绝不是 `2024-03-01`。 |
| `TDSTOFF` vs `TDTGTPAI` | `TDSTOFF` = 模式**第一个间隔起点**相对锚点的偏移；`TDTGTPAI` = 模式内部相邻评估的间隔。 |
| `TDMINPAI`/`TDMAXPAI` vs 偏差值 | 必须填从参照点起算的**绝对时长**（如 `P53D`/`P9W`），不可填 `-3 days`/`+1 week`。 |
| `TDSTOFF = P48W` vs `P60W` | **IG 3.4 关键规则**：第 1 段结束在第 48 周、第 2 段间隔 12 周且第 2 段首次评估在第 60 周时，**`TDSTOFF` 必须填 `P48W`**（不是 `P60W`！）。 |
| `TDPAICND` | v3.4 的 9 个标准变量中**没有**此变量，切勿凭记忆添加。 |

---

## 4. 受控术语（CT）与 ISO 8601 持续时间格式约束

| 变量 | CT / 格式约束 | 取值示例 | 硬约束与避坑 |
|---|---|---|---|
| `DOMAIN` | 固定值 `TD` | `TD` | 来自 `DOMAIN`（`C66734`），固定大写 `TD`。 |
| `TDANCVAR` | ADaM 变量命名规范（≤8 字符） | `ANCH1DT`, `ANCH2DT` | 必须在提交的 **ADaM `ADSL`** 中真实存在同名数值日期变量。 |
| `TDSTOFF` | `ISO 8601 duration`（正或零） | `P0D`, `P48W`, `P96W` | 不可为空（无偏移写 `P0D`）；不可写负值或 `48 weeks`。 |
| `TDTGTPAI` | `ISO 8601 duration` | `P8W`, `P12W`, `P24W` | `P` + 数值 + 单位（`D`=天，`W`=周，`M`=月，`Y`=年）；勿写 `8W`、`56 days`。 |
| `TDMINPAI` | `ISO 8601 duration` | `P53D`, `P11W`, `P23W` | 须满足 **`TDMINPAI ≤ TDTGTPAI ≤ TDMAXPAI`**。 |
| `TDMAXPAI` | `ISO 8601 duration` | `P9W`, `P13W`, `P25W` | 换算成天后再比较（如 `P53D ≤ P8W(56D) ≤ P9W(63D)`）。 |
| `TDNUMRPT` | 正整数 | `6`, `4`, `12`, `17` | 不可为 0 或空（`Req`）。 |

---

## 5. IG 3.4 官方 5 条 Assumptions 逐条全量精讲（PDF pp. 411–412）

| 编号 | 主题 | 官方规则核心内容与 Spec 落地要求 |
|---|---|---|
| **1** | 目的与适用边界 | 用于当疾病评估节律不必然绑定访视时的评估依从性与**评估时间偏倚**分析（特别是 PFS 终点）。**专为 RECIST 设计**，用于 Cheson 等标准可能不合适；非肿瘤研究可用但通常无必要。 |
| **2** | 锚点变量 `TDANCVAR`（跨标准引 `ADSL`） | 每个评估模式都必须指定锚点变量，且**必须存在于 ADaM `ADSL`**。首个模式默认 `ANCH1DT`；命名遵循 ADaM 规范（`ANCH1DT`、`ANCH2DT`……）。**一个锚点可供多个模式共用**，后续模式用 `TDSTOFF` 区分起点。 |
| **3** | 偏移变量 `TDSTOFF`（v3.4 统一为非负） | 若某评估模式不恰好从锚点日开始，`TDSTOFF` 表示模式起点相对锚点的偏移。**v3.4 原文已统一规定为 `positive or zero`（正值或零）的 ISO 8601 duration**（消除了早期版本“可负”的冲突描述）。 |
| **4** | **★ v3.4 新增：模式起点的精确定义** | 一个评估模式由**“一系列等长间隔 + 每个间隔后的一次评估”**组成。因此，**模式中的第 1 次评估计划发生在：`锚点日期 + TDSTOFF + TDTGTPAI`**！**基线评估（Baseline）通常前面没有间隔，因此不计入评估模式。** |
| **5** | 何时不应创建 TD | 当疾病评估节律**可能因单个受试者而异**时（例如第一阶段完成由事件驱动），**不应创建 TD 数据集**。 |

> [!warning] IG 3.4 原文 3 处著名笔误/勘误（PDF pp. 413–414）
> 1. **Example 2 正文 vs 表格（p.413）**：Row 2 正文说允许上下限为 `"-1 week and +1 week"`（应为 `P7W` / `P9W`），但下方 `td.xpt` 表中 Row 2 印成了 **`P53D` / `P9W`**（复制自 Row 1）。实战写 Spec 应以**方案真实窗口**为准！
> 2. **Example 3 表头拼写（p.414）**：`td.xpt` 表头误印为 **`TDTGPAI`**（少了一个 `T`）；正确标准变量名是 **`TDTGTPAI`**。
> 3. **Example 3 正文 vs 表格（p.414）**：第 3 条说明文字写 `"from week 96 and repeats every 24 weeks (week 120, week 144, etc.)"`（从 Example 1 复制残留），而 `td.xpt` Row 3 实际值为 **`ANCH2DT`, `P0D`, `P12W`, `P11W`, `P13W`, `17`**（匹配扩展期再基线后每 12 周评估的图景）。

---

## 6. 核心难点深度剖析：目标日与允许窗口计算模型

按 **IG 3.4 新增 Assumption 4**，每个评估模式的时间轴几何关系如下：

```text
  ANCH1DT
  (基线不计入)  TDSTOFF=P0D                 TDSTOFF=P48W                   TDSTOFF=P96W
     │◄───────── Pattern 1 (每8周×6次) ────────►│◄──── Pattern 2 (每12周×4次) ────►│◄─ Pattern 3 (每24周,开放) ─►
     ├─────┬─────┬─────┬─────┬─────┬─────┬───────┼────────┼────────┼────────┼──────┼─────────────┼────────────▶
     0     W8    W16   W24   W32   W40   W48    W60      W72      W84      W96    W120          W144
          (P8W)                                (+P12W)                           (+P24W)
         [P53D..P9W]                         [P11W..P13W]                      [P23W..P25W]
```

**通用精确公式**（设锚点日期为 `A`）：

| 评估序号（模式内第 `k` 次，`k = 1…TDNUMRPT`） | 目标日（Target Date） | 允许窗口（Earliest ~ Latest） |
|---|---|---|
| **第 1 次评估（`k = 1`）** | `A + TDSTOFF + TDTGTPAI` | `[A + TDSTOFF + TDMINPAI,  A + TDSTOFF + TDMAXPAI]` |
| **第 `k` 次评估（`k > 1`）** | `A + TDSTOFF + k × TDTGTPAI` | `[第 (k-1) 次目标日 + TDMINPAI,  第 (k-1) 次目标日 + TDMAXPAI]` |

> **算例演练**（设 `ANCH1DT = 2024-03-01`）：
> - **Pattern 1**（`TDSTOFF=P0D`, `TDTGTPAI=P8W`, `TDMINPAI=P53D`, `TDMAXPAI=P9W`, `TDNUMRPT=6`）：
>   - 第 1 次（W8）：目标 `2024-04-26`（+56 天），允许 `2024-04-23`（+53 天）至 `2024-05-03`（+63 天）。
>   - 第 6 次（W48）：目标 `2025-01-31`（+336 天），允许 `2025-01-28` 至 `2025-02-07`。
> - **Pattern 2**（`TDSTOFF=P48W`, `TDTGTPAI=P12W`, `TDMINPAI=P11W`, `TDMAXPAI=P13W`, `TDNUMRPT=4`）：
>   - 第 1 次（W60 = 48W + 12W）：目标 = `2024-03-01 + 48W + 12W = 2025-04-25`，允许 `[W48 + 11W, W48 + 13W]`（即 `2025-04-18` 至 `2025-05-02`）。

---

## 7. IG 3.4 官方 3 个 Examples 全量精编（PDF pp. 412–414）

### 7.1 Example 1：单锚点三段变间隔（含开放式模式）〔PDF p.412〕

同一锚点 `ANCH1DT`：① 前 6 次每 8 周（W8–W48，窗 −3 天/+1 周）；② 随后 4 次每 12 周（W60–W96，窗 ±1 周）；③ 随后每 24 周直至进展（W120+，窗 ±1 周，分析时观察到最大 12 次）。

| STUDYID | DOMAIN | TDORDER | TDANCVAR | TDSTOFF | TDTGTPAI | TDMINPAI | TDMAXPAI | TDNUMRPT |
|---|---|---:|---|---|---|---|---|---:|
| ABC123 | TD | 1 | `ANCH1DT` | **`P0D`** | `P8W` | `P53D` | `P9W` | 6 |
| ABC123 | TD | 2 | `ANCH1DT` | **`P48W`** | `P12W` | `P11W` | `P13W` | 4 |
| ABC123 | TD | 3 | `ANCH1DT` | **`P96W`** | `P24W` | `P23W` | `P25W` | 12 |

### 7.2 Example 2：双周期交叉 + Rest 休息期 + 双锚点〔PDF p.413〕

周期 1 按 `ANCH1DT` 每 8 周评估直至进展（最大实际 6 次）；中间有 **28 天 Rest 期（不建 TD 行！必须在 TA/TE 中体现）**；周期 2 重新基线，从 `ANCH2DT` 起每 8 周评估直至进展（最大实际 4 次）。

| STUDYID | DOMAIN | TDORDER | TDANCVAR | TDSTOFF | TDTGTPAI | TDMINPAI | TDMAXPAI | TDNUMRPT |
|---|---|---:|---|---|---|---|---|---:|
| ABC123 | TD | 1 | `ANCH1DT` | `P0D` | `P8W` | `P53D` | `P9W` | 6 |
| ABC123 | TD | 2 | `ANCH2DT` | `P0D` | `P8W` | `P53D`\* | `P9W` | 4 |

*\*注：正文描述周期 2 窗口为 `±1 week`（对应 `P7W`/`P9W`），但原文表格误印为 `P53D`/`P9W`。*

### 7.3 Example 3：随机治疗期 + 扩展治疗期再基线〔PDF p.414〕

随机期前 6 次每 8 周（W8–W48），随后每 12 周直至进展（开放式，最大 17 次）；部分受试者进入扩展期再基线，切换至 `ANCH2DT` 并重新按每 12 周评估直至进展（开放式，最大 17 次）。

| STUDYID | DOMAIN | TDORDER | TDANCVAR | TDSTOFF | TDTGTPAI\* | TDMINPAI | TDMAXPAI | TDNUMRPT |
|---|---|---:|---|---|---|---|---|---:|
| ABC123 | TD | 1 | `ANCH1DT` | `P0D` | `P8W` | `P53D` | `P9W` | 6 |
| ABC123 | TD | 2 | `ANCH1DT` | **`P48W`** | `P12W` | `P11W` | `P13W` | 17 |
| ABC123 | TD | 3 | `ANCH2DT` | **`P0D`** | `P12W` | `P11W` | `P13W` | 17 |

*\*注：已修正原文表头拼写笔误 `TDTGPAI` → `TDTGTPAI`。*

---

## 8. Spec 撰写与 SAS 编程派生实战手册

### 8.1 编写 TD Spec 的 5 张表必检清单

| Spec 工作表 | 必检项 |
|---|---|
| **`Datasets`** | Dataset=`TD`、Label=`Trial Disease Assessments`、Class=`TRIAL DESIGN`、Structure=`One record per planned constant assessment period`、Keys=`STUDYID, TDORDER`、IsReferenceData=`Yes`。 |
| **`Variables`** | 严格 9 列物理顺序，**全部为 `Req`**；`TDORDER`/`TDNUMRPT` 为 `Num`，其余 7 列为 `Char`；4 个间隔/偏移列格式写 `ISO 8601 duration`。 |
| **`Methods`** | 写清：① 是否适用 TD（RECIST 固定节律）；② `ANCH1DT`/`ANCH2DT` 在 ADSL 中的派生口径（如随机化日/扩展期首剂日）；③ **明确按 Assumption 4 定义 `TDSTOFF`**；④ 开放式 `TDNUMRPT` 的动态统计规则（锁库更新）。 |
| **`CodeLists`** | `DOMAIN` 固定 `TD`；无需外部 CT。 |
| **`ValueLevel`** | 无。 |

### 8.2 SAS 创建 `TD` 及开放式 `TDNUMRPT` 校验模板

```sas
/* 1. 由方案评估模式表生成 TD（实际 TDNUMRPT 可在开放式模式按 RS/TR 动态更新） */
data sdtm.td;
    length STUDYID $20 DOMAIN $2 TDORDER 8 TDANCVAR $8
           TDSTOFF $20 TDTGTPAI $20 TDMINPAI $20 TDMAXPAI $20 TDNUMRPT 8;
    input TDORDER TDANCVAR $ TDSTOFF $ TDTGTPAI $ TDMINPAI $ TDMAXPAI $ TDNUMRPT;
    STUDYID = "ABC-001";
    DOMAIN  = "TD";
    datalines;
1 ANCH1DT P0D  P8W  P53D P9W  6
2 ANCH1DT P48W P12W P11W P13W 4
3 ANCH1DT P96W P24W P23W P25W 12
;
run;

proc sort data=sdtm.td nodupkey dupout=dup_td;
    by STUDYID TDORDER;
run;

/* 2. 简易 ISO 8601 duration 转天数函数式校验：确认 TDMINPAI <= TDTGTPAI <= TDMAXPAI */
data qc_td_check;
    set sdtm.td;
    array durs[4] $20 TDSTOFF TDTGTPAI TDMINPAI TDMAXPAI;
    array days[4]     _off _tgt _min _max;
    do i = 1 to 4;
        if missing(durs[i]) then do;
            put 'ERROR: [TD_MISSING] 缺少必需间隔。' TDORDER= i=;
            continue;
        end;
        /* 负偏移只报一次，其余窗口仍须逐项检查。 */
        if i=1 and substr(strip(durs[i]),1,1)='-' then do;
            put 'ERROR: [TD_NEG] TDSTOFF 不可为负。' TDORDER= TDSTOFF=;
            continue;
        end;
        if not prxmatch('/^P\d+[DWMY]$/i', strip(durs[i])) then do;
            put 'WARNING: [TD_FORMAT] 超出本例的单一间隔格式，请核实。' TDORDER= i= durs[i]=;
            continue;
        end;
        _num = input(compress(durs[i], '', 'kd'), best.);
        _unit = upcase(substr(strip(durs[i]), lengthn(strip(durs[i])), 1));
        if _unit = 'D' then days[i] = _num;
        else if _unit = 'W' then days[i] = _num * 7;
        else if _unit = 'M' then days[i] = _num * 30.4375;
        else if _unit = 'Y' then days[i] = _num * 365.25;
    end;
    if not missing(_min) and not missing(_tgt) and not missing(_max) and not (_min <= _tgt <= _max)
        then put "ERR" "OR: 窗口与目标逻辑矛盾 TDORDER=" TDORDER;
    if missing(TDNUMRPT) or TDNUMRPT <= 0 or TDNUMRPT ne int(TDNUMRPT) then put "ERR" "OR: TDNUMRPT 非法 TDORDER=" TDORDER;
run;
```

这里的 `PUT` 负责写日志。自动化流程如需阻断输出，应另行统计异常并设置停止条件，不能仅凭批处理返回码判断数据合格。

---

## 9. 与其他域的跨表一致性勾稽矩阵

| 关联域 / 标准 | 关键勾稽规则（QC 必查） |
|---|---|
| **ADaM `ADSL`**（跨标准） | **硬性依赖**：`TD.TDANCVAR` 的每一个取值（如 `ANCH1DT`、`ANCH2DT`）**必须真实存在于提交的 `ADSL`** 数据集中且为日期变量，定义在 ADRG/cSDRG 中双端一致。 |
| [[RS_疾病反应与临床分类]] | RS 记录实际反应评估（如 CR/PR/SD/PD）；用 RS 的实际评估日期减去 ADSL 锚点日期，与 TD 推算的目标日/窗口对比以分析评估时间偏倚。 |
| [[TR_肿瘤结果]] / [[TU_肿瘤识别]] | TR/TU 记录病灶识别与测量日期；同样是评估依从性比对的实际数据端。 |
| [[TV_试验访视]] | TV 管“到院访视”，TD 管“疾病评估节律”；二者经常不同步，不要互相抄表。 |
| [[TA_试验臂]] / [[TE_试验元素]] | 例 2 中 Rest 休息期不进 TD，但必须在 TA/TE 中完整定义。 |
| [[TM_试验疾病里程碑]] / [[SM_受试者疾病里程碑]] | 若疾病里程碑（如进展）触发进入扩展期再基线，可在 TD 中以新锚点 `ANCH2DT` 建后续模式。 |
| [[TS_试验汇总]] | 方案评估概述可在 TS 简要体现，但结构化可计算的节律参数只放 TD。 |

---

## 10. 常见错误清单 + Pinnacle 21 核查对照与 cSDRG 解释模板

### 10.1 高频错误快速自查表

| 类别 | 典型错误 | 正确做法 |
|---|---|---|
| **偏移** | 沿用旧误区将第 2 段 `TDSTOFF` 写成首次评估日（`P60W` 而非 `P48W`） | 严格遵循 **v3.4 Assumption 4**：指向第 2 段**首个间隔起点**（`P48W`） |
| **锚点** | `TDANCVAR` 写成日期（`2024-03-01`）；或 `ADSL` 中无同名变量 | 填 ADSL 中真实存在的变量名（如 `ANCH1DT`） |
| **格式** | 写成 `8 weeks`、`8W`、`-3 days`、`+1 week` | 严格 `ISO 8601 duration` 绝对时长（`P8W`、`P53D`、`P9W`） |
| **逻辑** | `TDMINPAI > TDTGTPAI` 或 `TDSTOFF` 为负值 | 必须非负且满足 `TDMINPAI ≤ TDTGTPAI ≤ TDMAXPAI` |
| **次数** | 开放式模式 `TDNUMRPT` 留空、填 0 或填“计划次数” | 锁库时统计全研究任意受试者在该模式下的最大实际评估次数 |
| **结构** | 加 `USUBJID`、`ARMCD`、`TDPAICND`；把 Rest 期建成一行；事件驱动时硬建 TD | 严格仅 9 列；Rest 期不建行；因人而异时**不建 TD** |

### 10.2 高频 Pinnacle 21（SDTMIG 3.4）核查提示与 cSDRG 说明模板

| 典型 P21 提示方向（参考 ID） | 常见触发原因 | 是真错吗？ / 标准处理与 cSDRG 话术 |
|---|---|---|
| `SD0002` / 必填变量缺失 | 任意 9 个 `Req` 变量为空（尤其是 `TDSTOFF` 漏填 `P0D`、`TDNUMRPT` 空） | **真错，必改**。9 列全部 `Req`，无偏移填 `P0D`。 |
| ISO 8601 duration 格式校验错误 | 漏前缀 `P`、写了负号或英文单词 | **真错，必改**。统一为 `P<n><D/W/M/Y>`。 |
| `TDANCVAR` 与 ADSL 不一致（人工/跨标准核查） | `TD` 引用 `ANCH1DT`，但 `ADSL` 叫 `ANCHDT1` 或未提交该列 | **真错，必改**。在 cSDRG 与 ADRG 同步注明锚点派生规则：*"TDANCVAR references anchor date variable(s) ANCH1DT (randomization date) / ANCH2DT (extension baseline date) in ADaM ADSL."* |
| 为什么未提交 `TD`？（cSDRG 说明） | 评估节律因受试者而异、或非 RECIST 研究 | 在 cSDRG 引用 Section 7.3.2 Assumption 1 & 5：*"TD was not created because the disease assessment schedule is tied to clinic visits / varies by subject (event-driven)."* |

---

## 11. SDTMIG v3.4 vs v3.3 完整差异清单（含 Appendix E p.458）

| 变更项 | SDTMIG v3.3 | SDTMIG v3.4 | Spec 升级动作 |
|---|---|---|---|
| **★ 新增 Assumption 4** | 未明确定义评估模式起点（容易把 `TDSTOFF` 错填成首次评估时间） | **明确澄清**：模式起点 = **首个评估间隔的起点**；首次评估 = `锚点 + TDSTOFF + TDTGTPAI`；基线评估不计入模式（Appendix E p.458） | **必改！** 复核所有 `TDORDER > 1` 行的 `TDSTOFF`（如将误填的 `P60W`/`P120W` 修正为 `P48W`/`P96W`）。 |
| **★ 修正 Example 1 & 3 图表** | 旧图与 `TDSTOFF` 数值存在歧义/错误 | 更新示意图并**修正 `TDSTOFF` 取值**（Appendix E p.458） | 对照本文第 7 节验证项目 Spec 逻辑。 |
| **`TDSTOFF` 符号一致性** | Assumptions 中曾提到可正可负，与 Notes 冲突 | **统一为正值或零**（Assumption 3 p.411） | 确保所有 `TDSTOFF` ≥ 0（如 `P0D`、`P48W`）。 |
| **ISO 格式列描述** | 较笼统 | 细化为 **`ISO 8601 duration`** | 同步更新 Variables Spec 与 Define-XML。 |
| **域级版本号** | `Trial Design, Version 3.2` | **移除域级版本号**（Appendix E §2.5 p.453） | 仅保留 TS 中 `SDTIGVER=3.4`、`SDTMVER=2.0`。 |

项目级全库版本差异见 [[10_版本差异_v3.3与v3.4]]。

---

## 12. 原文页码速查与进阶自测题

### 12.1 原文页码速查（`SDTMIG_v3.4.pdf`）

| 内容 | PDF 页码 |
|---|---|
| TD 描述与变量规范表（Specification，9 变量全 `Req`） | 410–411 |
| TD Assumptions 1–5（含新增 Assumption 4） | 411–412 |
| Example 1（单锚点 3 段变间隔，含开放式） | 412 |
| Example 2（双周期交叉 + Rest + 双锚点） | 413 |
| Example 3（随机 + 扩展再基线，表头 `TDTGPAI` 笔误） | 414 |
| Appendix E（v3.4 相对 v3.3 TD 修订：Assumption 4 与 `TDSTOFF` 修正） | 453, 458 |

### 12.2 进阶自测题（7 题，点击展开答案）

> [!question]- 题 1：在 `td.xpt` 中，`TDANCVAR = "ANCH1DT"` 表示什么？这个变量必须存在于 SDTM 还是 ADaM？
> `TDANCVAR` 存放的是**变量名字符串**（不是日期值），它必须真实存在于 **ADaM `ADSL`** 数据集中（保存受试者级的锚点日期，默认首个模式用 `ANCH1DT`）。

> [!question]- 题 2：某肿瘤研究前 6 次每 8 周评估（W8、W16、W24、W32、W40、W48），第 2 段从 W48 之后改为每 12 周评估（W60、W72、W84、W96）。按 IG 3.4 新增 Assumption 4，第 2 行的 `TDSTOFF` 应该填 `P48W` 还是 `P60W`？
> **填 `P48W`。** 因为模式起点是**首个间隔的起点**，第 2 段第 1 次评估发生在 `锚点 + TDSTOFF (P48W) + TDTGTPAI (P12W) = W60`。

> [!question]- 题 3：基线肿瘤评估（Baseline CT）应该计入 TD 的第 1 个评估模式吗？
> **不应计入**（Assumption 4）。基线评估前面没有评估间隔，而 TD 模式定义为“等长间隔 + 评估”的序列。

> [!question]- 题 4：方案写“每 8 周一次，允许提前 3 天、延后 1 周”。`TDMINPAI` 和 `TDMAXPAI` 分别怎么填？能填 `-3D` 和 `+1W` 吗？
> **填 `P53D` 和 `P9W`**（绝对时长，满足 `P53D ≤ P8W(56D) ≤ P9W(63D)`）。**严禁**填 `-3D`、`+1W`。

> [!question]- 题 5：如果肿瘤研究两个治疗组（Arm A vs Arm B）的影像评估节律完全不同，能给 TD 加一列 `ARMCD` 吗？
> **不能。** v3.4 TD 规范表只有 9 个标准变量，没有 `ARMCD`。遇到臂间节律不同属于标准模型局限，需在方案/Define/cSDRG/ADaM 层面补充说明，不可擅自添加非标准列。

> [!question]- 题 6：周期 1 和周期 2 之间有一段 28 天的 Rest 休息期（不做影像评估），要在 TD 中为它建一行吗？
> **不要**（Example 2）。Rest 期没有疾病评估，不占 TD 行，但必须在 [[TA_试验臂]] 和 [[TE_试验元素]] 中体现。

> [!question]- 题 7：如果方案最后一段写“每 24 周评估一次直至疾病进展或死亡”，没有写固定总次数，`TDNUMRPT` 怎么填？能留空吗？
> **不能留空**（TD 全部 9 个变量均为 `Req`）。必须在锁库/分析时统计全研究**任意受试者在该模式下实际发生的最大评估次数**并填入 `TDNUMRPT`。

---

## 相关笔记

- [[00_SDTM教程总索引]]
- [[03_域的分类与数据集结构]]
- [[04_变量角色与Core属性]]
- [[05_变量命名与派生规则]]
- [[06_日期时间与ISO8601]]
- [[TV_试验访视]]
- [[TA_试验臂]]
- [[TE_试验元素]]
- [[TM_试验疾病里程碑]]
- [[SM_受试者疾病里程碑]]
- [[RS_疾病反应与临床分类]]
- [[TR_肿瘤结果]]
- [[TU_肿瘤识别]]
- [[DM_人口学]]
- [[TS_试验汇总]]
- [[SUPP_补充限定]]
- [[09_DefineXML与Pinnacle21]]
- [[10_版本差异_v3.3与v3.4]]
