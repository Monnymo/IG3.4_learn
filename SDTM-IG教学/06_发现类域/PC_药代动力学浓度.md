---
title: PC 药代动力学浓度（Pharmacokinetics Concentrations）
tags:
  - SDTM
  - SDTMIG34
  - 发现类
  - PC
category: 发现类域
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
related:
  - "[[00_SDTM教程总索引]]"
  - "[[PP_药代动力学参数]]"
  - "[[EX_暴露]]"
  - "[[LB_实验室检查]]"
  - "[[RELREC_记录关系]]"
  - "[[SUPP_补充限定]]"
created: 2026-12-06
---

# PC 药代动力学浓度（Pharmacokinetics Concentrations）

> 一句话：PC 记录“在什么时间点、从什么样本里、测到多少药/代谢物浓度”，是 PK 分析的原始素材；它**不**记录 AUC、Cmax 这些算出来的参数（那是 [[PP_药代动力学参数]]）。
>
> 读者定位：零基础。读完能看懂 PC 的 spec、能搭出正确的采样时间点体系（`PCTPT`/`PCTPTNUM`/`PCTPTREF`/`PCRFTDTC`/`PCELTM`）、能正确处理 LLOQ 与单位换算、能说清 PC 与 PP/EX/LB 的边界。

分类：发现类域 ｜ 总索引：[[00_SDTM教程总索引]] ｜ 相关：[[PP_药代动力学参数]]、[[EX_暴露]]、[[LB_实验室检查]]、[[RELREC_记录关系]]、[[SUPP_补充限定]]

---

## 1. 用途与适用场景

PC（Pharmacokinetics Concentrations）属于 **Findings（发现类）**，原文定义：contains concentrations of drugs or metabolites in fluids or tissues as a function of time。它承载：

- 血浆、血清、全血、尿液、组织中的**原型药**浓度；
- **代谢物**浓度；
- 尿液等样本的**样本属性**：体积（Volume）、pH、比重（Specific Gravity）等；
- 不同时间点/不同给药周期的浓度-时间曲线原始数据。

**什么时候用 PC**：

- 报告里是“某时间点某分析物的浓度”，例如 `0.1 ng/mL`、`<0.1 ng/mL`、`1250 pg/mL`；
- 需要计算 PK 参数（AUC、Cmax、Tmax、t1/2）的原始浓度数据；
- 尿排泄研究中的尿药浓度、尿体积、尿 pH。

**什么时候不用 PC**：

- **AUC、Cmax、Tmax、t1/2、CL、Vz 等参数** → [[PP_药代动力学参数]]。PC 是“观测值”，PP 是“计算值”。
- **给药剂量、给药时间、给药途径** → [[EX_暴露]]。PC 只记录采样得到的浓度，不记录给药本身。
- **常规临床化验**（肝肾功能、血常规）→ [[LB_实验室检查]]。即使分析物相同，只要是临床检验目的，仍走 LB。
- **受体占据、生物标志物药效** → 相应的 PD/生物标志物域，不是 PC。
- **样本采集操作本身** → [[PR_操作与程序]] / [[SV_受试者访视]]。

> **零基础提示：PC 与 PP 是“原料”和“成品”。**
> 你采了 10 个时间点的血，测出 10 个浓度 → 这 10 行是 PC。
> 用这 10 个点算出 AUC、Cmax、半衰期 → 这些是 PP。
> 所以 PC 的 `PCTESTCD` 是**分析物名**（如 `DRGA_PAR`），PP 的 `PPTESTCD` 是**参数名**（如 `AUCALL`、`CMAX`）。两者不要混在同一个域里。

---

## 2. 数据集结构

| 项目 | 内容 |
|---|---|
| 所属类别 | Findings（发现类） |
| 数据集文件 | `pc.xpt` |
| 数据集 Label | Pharmacokinetics Concentrations — Findings |
| 结构（one record per …） | **One record per sample characteristic or time-point concentration per reference time point or per analyte per subject**（每个受试者、每个参考时间点、每个分析物、每个采样时间点的浓度或样本属性一行） |
| Key | `STUDYID, USUBJID, PCSEQ`；业务上常用 `USUBJID + PCTESTCD + PCSPEC + PCTPTREF + PCTPTNUM + PCDTC` 识别 |
| 是否有 `--SEQ` | **有**，`PCSEQ`，Req |
| 典型记录量级 | 每个受试者每个周期十几个到几十个时间点 × 分析物数量；密集采样研究可上百条 |
| 排序 | 通常按 `USUBJID, PCTPTREF, PCTPTNUM, PCTESTCD, PCSEQ` |
| 变量前缀 | `PC` |

**一句话判断“什么进、什么不进”**：主题是“某时间点的浓度/样本属性”，进 PC；主题是“由浓度算出的 PK 参数”，进 PP。

**结构上的关键点**：

1. **一个分析物 × 一个时间点 = 一行**。原药和代谢物各有一列 `PCTESTCD`，同一时间点会拆成多行。
2. **`PCTPTREF` 是“零点”的名字**。Day 1 给药、Day 11 给药会产生两套时间点，必须用不同的 `PCTPTREF`（如 `Day 1 Dose`、`Day 11 Dose`）区分，否则 `PCTPTNUM` 会冲突。
3. **`PCORRES` 与 `PCSTRESC` 可以是非数值字符**（如 `<0.1`），`PCSTRESN` 才是数值。
4. 原文抽取文件的表头写的是 “Version 3.2”，但变量表与 SDTMIG v3.4 的 PC 规范一致；本项目按 v3.4 使用，遇到表头版本字样不要被误导。

---

## 3. 变量逐个说明

按原文规范表顺序，全部 41 个变量逐一列出，`Perm` 变量不省略。

### 3.1 标识类（Identifier）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| STUDYID | Study Identifier | Char | Identifier | Req | 研究编号 | 全研究统一 |
| DOMAIN | Domain Abbreviation | Char | Identifier | Req | 固定值 `PC` | 本域缩写 |
| USUBJID | Unique Subject Identifier | Char | Identifier | Req | 全研究唯一 | 与 DM 一致 |
| PCSEQ | Sequence Number | Num | Identifier | Req | 正整数 | 受试者内唯一 |
| PCGRPID | Group ID | Char | Identifier | Perm | 自由文本 | 同一 PK 曲线/同一组记录编组，支持域内/跨域关系 |
| PCREFID | Reference ID | Char | Identifier | Perm | 样本编号 | 内部/外部样本标识，如采血管条码 |
| PCSPID | Sponsor-Defined Identifier | Char | Identifier | Perm | 申办方编号 | CRF 行号或系统行标识 |

### 3.2 主题、分组与结果类（Topic / Synonym / Grouping / Result Qualifier）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| PCTESTCD | Pharmacokinetic Test Short Name | Char | Topic | Req | 无 CT（原文空白） | 分析物/样本属性短名，≤8 字符，如 `ASA`、`VOL`、`SPG`、`DRGA_PAR` |
| PCTEST | Pharmacokinetic Test Name | Char | Synonym Qualifier | Req | 无 CT（原文空白） | 对应全名，≤40 字符，如 `Acetylsalicylic Acid`、`Volume`、`Specific Gravity` |
| PCCAT | Test Category | Char | Grouping Qualifier | Perm | `*` | 记录大类，常用 `ANALYTE`（分析物）与 `SPECIMEN PROPERTY`（样本属性） |
| PCSCAT | Test Subcategory | Char | Grouping Qualifier | Perm | `*` | 对 `PCCAT` 的再细分 |
| PCORRES | Result or Finding in Original Units | Char | Result Qualifier | Exp | 原始文本/数值 | 原始结果，如 `5.4`、`<0.1`、`3500` |
| PCORRESU | Original Units | Char | Variable Qualifier | Exp | `(PKUNIT)` | `PCORRES` 的原始单位，如 `ng/mL`、`mg/L` |
| PCSTRESC | Character Result/Finding in Std Format | Char | Result Qualifier | Exp | 标准化文本 | 标准化后的字符结果，低于定量限可保留 `<0.1` |
| PCSTRESN | Numeric Result/Finding in Standard Units | Num | Result Qualifier | Exp | 数值 | 数值结果从 `PCSTRESC` 复制；`<0.1` 等字符结果留空 |
| PCSTRESU | Standard Units | Char | Variable Qualifier | Exp | `(PKUNIT)` | `PCSTRESC`/`PCSTRESN` 的标准单位 |
| PCSTAT | Completion Status | Char | Record Qualifier | Perm | `(ND)`：`NOT DONE` 或空 | 未获得结果时填 `NOT DONE`；有结果时必须空 |
| PCREASND | Reason Test Not Done | Char | Record Qualifier | Perm | 自由文本 | 如 `SPECIMEN LOST`，配合 `PCSTAT=NOT DONE` |
| PCNAM | Vendor Name | Char | Record Qualifier | Exp | 自由文本 | 提供结果的实验室/供应商 |
| PCSPEC | Specimen Material Type | Char | Record Qualifier | Exp | `(SPECTYPE)` | 样本类型，如 `SERUM`、`PLASMA`、`URINE`、`TISSUE` |

### 3.3 样本、方法与标志类（Record / Variable Qualifier）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| PCSPCCND | Specimen Condition | Char | Record Qualifier | Perm | `(SPECCOND)` | 样本状态，如 `HEMOLYZED`、`ICTERIC`、`LIPEMIC` |
| PCMETHOD | Method of Test or Examination | Char | Record Qualifier | Perm | `(METHOD)` | 检测方法，如 `HPLC/MS`、`ELISA`；粒度要足以区分研究内不同方法 |
| PCFAST | Fasting Status | Char | Record Qualifier | Perm | `(NY)` | 是否空腹；与采样条件相关时填 |
| PCDRVFL | Derived Flag | Char | Record Qualifier | Perm | `(NY)`：`Y` 或空 | 派生记录标志；派生时 `PCORRES` 可空、`PCSTRESC`/`PCSTRESN` 放派生值 |
| PCLLOQ | Lower Limit of Quantitation | Num | Variable Qualifier | Exp | 数值 | 定量下限；单位跟 `PCSTRESU` 走 |
| PCULOQ | Upper Limit of Quantitation | Num | Variable Qualifier | Perm | 数值 | 定量上限；单位跟 `PCSTRESU` 走 |

> **PC 没有基线标志变量**：规范表中没有 `PCBLFL`，也没有 `PCLOBXFL`。基线/暴露前判断靠 `PCTPT`（如 `PREDOSE`）、`PCRFTDTC` 与 `PCDTC` 的关系，或在 ADaM 中派生。

### 3.4 时间类（Timing）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| VISITNUM | Visit Number | Num | Timing | Exp | 数值 | 访视编号 |
| VISIT | Visit Name | Char | Timing | Perm | 方案访视名 | 访视名称 |
| VISITDY | Planned Study Day of Visit | Num | Timing | Perm | 整数 | 计划研究日 |
| TAETORD | Planned Order of Element within Arm | Num | Timing | Perm | 整数 | 该采样所处元素在臂内的计划顺序 |
| EPOCH | Epoch | Char | Timing | Perm | `(EPOCH)` | 观察开始时间/采样时间所属试验阶段 |
| PCDTC | Date/Time of Specimen Collection | Char | Timing | Exp | ISO 8601 | **实际**采样日期时间；无结束时间时就是采样时间 |
| PCENDTC | End Date/Time of Specimen Collection | Char | Timing | Perm | ISO 8601 | 采样结束日期时间；点采样时可为空（或按项目规范与 `PCDTC` 相同） |
| PCDY | Actual Study Day of Specimen Collection | Num | Timing | Perm | 整数，无 0 | 相对 `RFSTDTC` 的研究日 |
| PCENDY | Study Day of End of Observation | Num | Timing | Perm | 整数，无 0 | 采样结束的研究日 |
| PCTPT | Planned Time Point Name | Char | Timing | Perm | 自由文本 | 计划时间点名称，如 `PREDOSE`、`1H30MIN`、`6H` |
| PCTPTNUM | Planned Time Point Number | Num | Timing | Perm | 数值 | 时间点排序用，如 0、1.5、6、24 |
| PCELTM | Planned Elapsed Time from Time Point Ref | Char | Timing | Perm | ISO 8601 duration | 相对参考点的计划经过时间，如 `-PT15M`、`PT1H30M`、`PT6H` |
| PCTPTREF | Time Point Reference | Char | Timing | Perm | 自由文本 | “零点”名称，如 `Day 1 Dose`、`Day 11 Dose` |
| PCRFTDTC | Date/Time of Reference Point | Char | Timing | Perm | ISO 8601 | `PCTPTREF` 对应的实际日期时间 |
| PCEVLINT | Evaluation Interval | Char | Timing | Perm | ISO 8601 duration | 计划评估/采集区间，如尿样 `-PT6H`；实际区间由 `PCDTC`/`PCENDTC` 算 |

### 3.5 易混变量补充

- **`PCTPT` / `PCTPTNUM` / `PCELTM` / `PCTPTREF` / `PCRFTDTC` 五件套**：
  - `PCTPTREF` 是“零点叫什么”（Day 1 给药、Day 11 给药）；
  - `PCRFTDTC` 是“这个零点实际几点”；
  - `PCTPT` 是“时间点叫什么”（PREDOSE、1H30MIN、6H）；
  - `PCTPTNUM` 是“时间点的数值，排序用”；
  - `PCELTM` 是“相对零点的计划经过时间，ISO 8601 时长”。
  只填 `PCTPT` 不填 `PCTPTNUM`，排序会乱；只填 `PCTPTNUM` 不填 `PCTPTREF`，多周期曲线会撞车。
- **`PCDTC` vs `PCRFTDTC`**：`PCDTC` 是“这一管血实际什么时候采的”，`PCRFTDTC` 是“这一曲线的零点（如给药）是什么时候”。两者不能互相替代。
- **`PCORRES`/`PCSTRESC`/`PCSTRESN`**：`<0.1` 这种低于定量限的结果保留在 `PCORRES`/`PCSTRESC`，`PCSTRESN` 为空；**不要填 0，也不要填 LLOQ 或 LLOQ/2**。插补是 ADaM 分析规则。
- **`PCLLOQ`/`PCULOQ`**：单位是 `PCSTRESU`，不是 `PCORRESU`；如果原始单位与标准单位不同，先换算再写定量限。
- **`PCORRESU`/`PCSTRESU` 都是 Exp**：PK 浓度必须有单位，不能只填数值。
- **`PCSTRESN` 是 Exp（不是 Perm）**：这是 PC 与 MB/MS 的一个差异；只要结果是数值，就应该有 `PCSTRESN`。
- **`PCENDTC` 与点采样**：原文示例中，尿液点采样时 `PCDTC` 与 `PCENDTC` 填相同值，明确表示“这是一个时点样本，不是区间样本”；若项目约定点采样 `PCENDTC` 留空，也可，但要全研究一致。
- **`PCEVLINT` vs 实际区间**：`PCEVLINT` 是计划区间（如 `-PT6H`），实际采集区间由 `PCDTC` 到 `PCENDTC` 计算；不要拿 `PCEVLINT` 当实际时间。
- **`PCCAT`**：分析物用 `ANALYTE`，尿体积/pH 等用 `SPECIMEN PROPERTY`；不要把样本属性混进分析物里。
- **一般不用于 PC 的限定词**：原文明确 `--BODSYS`、`--SEV` 一般不用；PC 也不设基线标志（没有 `PCBLFL`），基线在 ADaM 中派生。

---

## 4. 关键派生规则

1. **记录何时创建**：每个分析物、每个采样时间点、每种样本建一条记录。一个时间点测原药和代谢物 → 两行；再加尿体积/pH → 再加行。
2. **分析物命名**：`PCTESTCD` 用稳定、≤8 字符的短名（`DRGA_PAR`、`DRGA_MET`、`VOL`、`PH`），`PCTEST` 用可读全名。PC 原文没有给分析物 CT，项目需在 define 中声明自定义 codelist。
3. **`PCCAT` 分类**：药物/代谢物 → `ANALYTE`；样本体积、pH、比重 → `SPECIMEN PROPERTY`。同一 `PCTESTCD` 的 `PCCAT` 要稳定。
4. **结果三件套与 LLOQ**：
   - `PCORRES` 原样保留，如 `<0.1`；
   - `PCSTRESC` 标准化，仍保留 `<0.1`；
   - `PCSTRESN` 只在能解析为数值时填；
   - 低于定量限时填 `PCLLOQ=0.10`，**不要**在 SDTM 里做 LLOQ/2 或 0 的插补。
5. **单位换算**：`PCORRESU` → `PCSTRESU` 的换算因子必须可追溯；`PCSTRESN` 与 `PCSTRESU` 必须配套；`PCLLOQ`/`PCULOQ` 用标准单位。
6. **时间点体系**：
   - 每条曲线定义一个 `PCTPTREF`（如 `Day 1 Dose`），并填 `PCRFTDTC`（实际给药时间）；
   - 曲线内每个点填 `PCTPT`、`PCTPTNUM`、`PCELTM`；
   - 多周期曲线必须用不同 `PCTPTREF`，否则 `PCTPTNUM` 重复。
7. **实际采样时间**：`PCDTC` 填实际时间（含时分），不要填计划时间；计划时间在 `PCTPT`/`PCELTM`。偏离窗口时，`PCDTC` 与 `PCRFTDTC` 的差值就是实际经过时间。
8. **区间采样（尿液）**：`PCDTC` 填区间开始、`PCENDTC` 填区间结束；点采样时 `PCENDTC` 可空或与 `PCDTC` 相同（原文示例用相同值）。`PCEVLINT` 填计划区间，实际区间由两者相减。
9. **`PCDY`/`PCENDY`**：`PCDY = PCDTC - RFSTDTC`，无 0；跨天采样时 `PCENDY` 可能比 `PCDY` 大 1。
10. **`PCSTAT`/`PCREASND`**：样本丢失、未采到、检测失败时，建记录并填 `NOT DONE` + 原因；结果变量全空。
11. **`PCDRVFL`**：只有派生记录（如多次测量均值、从其他记录计算）才填 `Y`；`PCORRES` 可空，值放 `PCSTRESC`/`PCSTRESN`。
12. **与 PP 的连接**：PP 的 `PPRFTDTC` 必须等于对应 PC 记录的 `PCRFTDTC`；`PPCAT` 必须等于对应分析物的 `PCTEST`。这样审阅者才能把参数与浓度曲线对上。
13. **与 EX 的连接**：`PCRFTDTC` 通常等于 [[EX_暴露]] 中对应给药记录的 `EXSTDTC`；若不等，要在 define/SAP 中说明原因（如输注结束时间作为零点）。
14. **PC 与 LB 的边界**：PK 目的的分析物浓度进 PC；临床检验目的（即使分析物相同）进 LB。不要同一数据两边都交。

**PK 时间点体系怎么落地，可以用一个检查清单**：

1. 先问“零点是什么”：是首次给药、某周期给药、还是末次给药？给每个零点起一个稳定的 `PCTPTREF` 名字。
2. 再问“每个零点实际几点”：填 `PCRFTDTC`，通常等于 EX 的 `EXSTDTC`。
3. 再列时间点：`PCTPT` 用事先约定的人读名称，`PCTPTNUM` 用可排序的数值（0、0.25、1.5、6、24），`PCELTM` 用 ISO 8601 时长（PT15M、PT1H30M、PT6H）。
4. 最后核对唯一性：同一 `USUBJID + PCTESTCD + PCSPEC + PCTPTREF + PCTPTNUM` 只能有一条，否则说明曲线/分析物/样本没有区分开。

这个清单能挡住 PC 最常见的三类错误：时间点撞车、零点缺失、计划时间与实际时间混用。对于尿液等区间样本，还要多问一句“这是点样本还是区间样本”：点样本 `PCENDTC` 可空或等于 `PCDTC`；区间样本必须填 `PCENDTC`，并用 `PCEVLINT` 表示计划区间。否则审阅者无法判断尿药浓度对应的是哪一段尿。

**`PCMETHOD` 的粒度要够细**：同一个分析物可能先用 ELISA 筛查、再用 LC-MS/MS 确认；如果只写 `IMMUNOASSAY`，审阅者无法判断两批数据是否可比。方法名、平台、关键试剂/色谱柱信息能写就写，写不下的放 SUPP--。另外，`PCNAM` 是 Exp：只要结果来自外部实验室，就应填实验室名，方便追溯。

---

## 5. 与其他域的关系

- **与 [[PP_药代动力学参数]]**：PC 是原始浓度，PP 是由 PC 派生的参数。关联键：`USUBJID` + `PPCAT = PCTEST` + `PPRFTDTC = PCRFTDTC`（+ 样本类型/周期）。一个 PP 参数通常对应一条 PC 曲线。
- **与 [[EX_暴露]]**：`PCRFTDTC` 的“零点”通常就是给药时间，应与 EX 的 `EXSTDTC` 一致；给药剂量、途径、频次在 EX，不在 PC。
- **与 [[DM_人口学]]**：`USUBJID`、`STUDYID` 一致；`PCDY`、`VISITDY`、`EPOCH` 以 `RFSTDTC` 为基准。
- **与 [[LB_实验室检查]]**：临床化验放 LB，PK 浓度放 PC；两者都用结果三件套，但目的不同。
- **与 [[PR_操作与程序]] / [[SV_受试者访视]]**：采样操作、访视执行放 PR/SV；PC 只记录采样得到的浓度与采样时间。
- **与 [[SUPP_补充限定]]**：PC 没有标准变量承载的信息（如采血部位、离心条件、检测批号、稀释倍数）放 SUPP--。
- **与 [[RELREC_记录关系]]**：同一采样事件产生 PC 与 LB/PD 记录，或 PC 需要与 EX 精确配对时使用；能靠 `USUBJID + PCDTC + PCTESTCD` 唯一对应时可不建。
- **与 [[IS_免疫原性样本评估]]**：免疫原性（抗体/中和抗体）放 IS，不是 PC；PC 只测小分子/生物药的浓度。

---

## 6. 完整示例记录

下面演示一名受试者（`ABC-001-001`）Day 1 单次给药后的血浆原药浓度与尿体积：给药前、给药后 1.5 h、6 h、24 h，以及 0–6 h 尿体积。

| STUDYID | DOMAIN | USUBJID | PCSEQ | PCGRPID | PCREFID | PCTESTCD | PCTEST | PCCAT | PCORRES | PCORRESU | PCSTRESC | PCSTRESN | PCSTRESU | PCSTAT | PCLLOQ | PCULOQ | PCSPEC | PCMETHOD | VISITNUM | PCDTC | PCENDTC | PCDY | PCTPT | PCTPTNUM | PCTPTREF | PCRFTDTC | PCELTM | PCEVLINT |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| ABC-001 | PC | ABC-001-001 | 1 | Day 1 | A554134-10 | DRGA_PAR | Drug A Parent | ANALYTE | <0.1 | ng/mL | <0.1 | | ng/mL | | 0.10 | 20 | PLASMA | HPLC/MS | 1 | 2024-03-01T07:45 | | 1 | PREDOSE | 0 | Day 1 Dose | 2024-03-01T08:00 | -PT15M | |
| ABC-001 | PC | ABC-001-001 | 2 | Day 1 | A554134-11 | DRGA_PAR | Drug A Parent | ANALYTE | 5.4 | ng/mL | 5.4 | 5.4 | ng/mL | | 0.10 | 20 | PLASMA | HPLC/MS | 1 | 2024-03-01T09:30 | | 1 | 1H30MIN | 1.5 | Day 1 Dose | 2024-03-01T08:00 | PT1H30M | |
| ABC-001 | PC | ABC-001-001 | 3 | Day 1 | A554134-12 | DRGA_PAR | Drug A Parent | ANALYTE | 1.09 | ng/mL | 1.09 | 1.09 | ng/mL | | 0.10 | 20 | PLASMA | HPLC/MS | 1 | 2024-03-01T14:00 | | 1 | 6H | 6 | Day 1 Dose | 2024-03-01T08:00 | PT6H | |
| ABC-001 | PC | ABC-001-001 | 4 | Day 1 | A554134-13 | DRGA_PAR | Drug A Parent | ANALYTE | <0.1 | ng/mL | <0.1 | | ng/mL | | 0.10 | 20 | PLASMA | HPLC/MS | 2 | 2024-03-02T08:00 | | 2 | 24H | 24 | Day 1 Dose | 2024-03-01T08:00 | PT24H | |
| ABC-001 | PC | ABC-001-001 | 5 | Day 1 | A554134-14 | VOL | Volume | SPECIMEN PROPERTY | 3500 | mL | 3500 | 3500 | mL | | | | URINE | | 1 | 2024-03-01T08:00 | 2024-03-01T14:03 | 1 | 6H | 6 | Day 1 Dose | 2024-03-01T08:00 | PT6H | -PT6H |

**这个例子在演示什么**：

- 行 1：给药前低于定量限，`PCORRES`/`PCSTRESC` 为 `<0.1`，`PCSTRESN` 为空，`PCLLOQ=0.10`。
- 行 2–4：给药后 1.5 h、6 h、24 h 的浓度，数值结果三件套齐全；24 h 已低于定量限。
- 行 5：尿体积是样本属性（`PCCAT=SPECIMEN PROPERTY`），区间采样，`PCDTC`/`PCENDTC` 分别表示 0–6 h 的起止；`PCEVLINT=-PT6H` 是计划区间。
- 所有行用 `PCTPTREF=Day 1 Dose`、`PCRFTDTC=2024-03-01T08:00` 作为同一曲线的零点；`PCTPTNUM` 用于排序。
- `PCDTC=2024-03-01` 时 `PCDY=1`；`2024-03-02` 时 `PCDY=2`（`RFSTDTC=2024-03-01`）。

---

## 7. 常见错误与 Pinnacle 21 常报问题

1. **把 PK 参数写进 PC**：`AUC`、`CMAX`、`TMAX`、`T1/2` 出现在 `PCTESTCD`。应放 [[PP_药代动力学参数]]。
2. **`PCTESTCD` 超过 8 字符或含非法字符**：如 `DRUG_A_PARENT`、`Cmax`（大小写混用且超长）。
3. **`PCTEST` 超过 40 字符**。
4. **`PCORRESU` 或 `PCSTRESU` 为空**：PK 浓度必须有单位；P21 常见提示大意是“数值结果缺单位”。
5. **`PCSTRESN` 有值但 `PCSTRESU` 为空**：数值与单位不配套。
6. **`<0.1` 被填成 0 或 0.1**：低于定量限应保留字符结果、数值留空；插补不是 SDTM 的事。
7. **`PCLLOQ` 单位与 `PCSTRESU` 不一致**：如 LLOQ 用 `mg/L`、浓度用 `ng/mL`。
8. **`PCTPTNUM` 重复或缺失**：同一 `PCTPTREF` 内时间点数值必须唯一；缺 `PCTPTNUM` 会导致排序错误。
9. **多周期曲线共用一个 `PCTPTREF`**：Day 1 与 Day 11 的 `PCTPTNUM` 撞车，审阅者无法区分曲线。
10. **`PCRFTDTC` 为空**：没有零点，`PCELTM`/`PCTPT` 无法解释；多周期研究尤其常见。
11. **`PCDTC` 填计划时间**：`PCDTC` 是实际采样时间；计划时间应放 `PCTPT`/`PCELTM`。
12. **`PCENDTC` 早于 `PCDTC`**：区间采样逻辑错误。
13. **点采样 `PCENDTC` 与 `PCDTC` 不一致且无说明**：原文示例点采样填相同值；若项目约定留空，要全研究一致。
14. **`PCDY` 出现 0 或日期不完整硬算**：`PCDTC=RFSTDTC` 应为 1。
15. **`PCSTAT=NOT DONE` 但 `PCORRES` 有值**：状态与结果矛盾。
16. **把临床化验放进 PC**：肝肾功能、血常规应进 LB；PC 只放 PK 目的的分析物。
17. **`PCCAT` 混用**：尿体积没标 `SPECIMEN PROPERTY`，被当成分析物。
18. **`PCDRVFL=Y` 但 `PCORRES` 也有值且无说明**：派生记录应能区分“实测”与“算出”。

---

## 8. v3.4 与 v3.3 差异（对照）

- **PC 在 v3.4 未见结构性变化**：仍是“一分析物一时间点一行”，仍用 `PCTPT`/`PCTPTNUM`/`PCTPTREF`/`PCRFTDTC`/`PCELTM` 组织时间点，仍以 `PCLLOQ` 表示定量下限。
- 原文抽取文件表头写 “Version 3.2”，且变量表与 SDTMIG v3.4 的 PC 规范一致；本项目按 v3.4 使用，Core/CT 以 v3.4 原表为准。
- 需要复核的是：`(PKUNIT)`、`(SPECTYPE)`、`(METHOD)` 等 codelist 版本，以及 `PCSTRESN` 是否仍为 Exp、`PCULOQ` 是否仍为 Perm。
- 全项目级差异（MO 退役、GF/CP/BE/BS/RELSPEC 新增等）见 [[10_版本差异_v3.3与v3.4]]，与 PC 无直接结构关系。
- 口径提醒：PC 的 `PCSTRESN` 在规范表中是 **Exp**，define 中不要写成 Perm；`PCULOQ` 才是 Perm。这一组 Core 容易被其他 Findings 域的模板带偏。

---

## 相关笔记

- [[00_SDTM教程总索引]]
- [[03_域的分类与数据集结构]]
- [[04_变量角色与Core属性]]
- [[05_变量命名与派生规则]]
- [[06_日期时间与ISO8601]]
- [[07_受控术语与编码]]
- [[PP_药代动力学参数]]
- [[EX_暴露]]
- [[LB_实验室检查]]
- [[IS_免疫原性样本评估]]
- [[PR_操作与程序]]
- [[SV_受试者访视]]
- [[DM_人口学]]
- [[SUPP_补充限定]]
- [[RELREC_记录关系]]
- [[09_DefineXML与Pinnacle21]]
- [[10_版本差异_v3.3与v3.4]]
