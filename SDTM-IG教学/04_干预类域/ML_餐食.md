---
title: ML 餐食（Meal Data）
tags:
  - SDTM
  - SDTMIG34
  - 干预类
  - ML
category: 干预类域
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
related:
  - "[[00_SDTM教程总索引]]"
  - "[[DM_人口学]]"
  - "[[SU_物质使用]]"
  - "[[CM_合并用药]]"
  - "[[AG_操作剂]]"
  - "[[PC_药代动力学浓度]]"
  - "[[SUPP_补充限定]]"
created: 2026-12-06
---

# ML 餐食（Meal Data）

> 一句话：ML 记录受试者**吃了什么、吃了多少、什么时候吃的**，尤其用于 PK 分析中“给药与进餐的关系”以及把餐食当作事件诱因（低血糖、药物性肝损伤）的回溯。
>
> 读者定位：零基础。读完能看懂 ML 的 spec、知道餐食为什么单独成域、能分清 ML/SU/CM/AG 的边界、能处理“进餐是一个区间而不是一个时点”、能用 `MIDS`/`RELMIDS` 把餐食挂到疾病里程碑上。
> 版本：SDTMIG v3.4（对应 SDTM v2.0）。

分类：干预类域 ｜ 总索引：[[00_SDTM教程总索引]] ｜ 相关：[[SU_物质使用]]、[[CM_合并用药]]、[[AG_操作剂]]、[[PC_药代动力学浓度]]

---

## 1. 用途与适用场景

ML（Meal Data）属于 **Interventions（干预类）** 域，记录受试者的**餐食摄入**：吃了什么食物/营养品、吃了多少、什么形态（固体/液体）、频次、起止时间。它最典型的用途是**药代动力学（PK）分析**——很多药要“空腹”或“随餐”服用，必须知道给药前后受试者吃了什么、什么时候吃的。

**什么时候用 ML：**

- PK 研究需要记录“给药前/后多久进餐”“吃了什么类型的餐（高脂、标准餐）”。
- 把餐食作为**临床事件的诱因**收集：如“低血糖事件前的最后一餐”“疑似药物性肝损伤（DILI）前一周是否吃过某类食物”。
- 研究营养摄入/饮食习惯（如学校食堂干预研究）。

**什么时候不用 ML（IG 明确列出的边界）：**

- **研究性营养产品**（作为试验治疗的营养品）→ [[EX_暴露]] / [[EC_按收集方式记录的暴露]]。
- **用于治疗低血糖事件的食物/饮料** → [[CM_合并用药]]。
- **糖耐量试验中给的葡萄糖** → [[AG_操作剂]]。
- **含咖啡因饮料** → [[SU_物质使用]]。
- 烟、酒 → [[SU_物质使用]]。

**一句话判断**：ML 装的是“**不属于 EC/EX、CM、AG、SU 的任何食物或营养项**”。它是餐食的“兜底域”。

### 1.1 三个常见研究场景

**场景一：食物-药物相互作用（PK）研究。** 方案要求受试者在给药前 30 分钟吃完一份标准高脂早餐，然后在给药后 0、1、2、4、6 小时采血。ML 记录“标准高脂早餐”的 `MLTRT`、`MLSTDTC`、`MLENDTC`、份量与形态；PC 记录各时点血药浓度。两者通过时间对齐，分析“进食对吸收的影响”。

**场景二：低血糖事件的诱因回溯。** 每次低血糖事件前，受试者记录“最后一餐吃了什么”。ML 用 `MLCAT = HYPOGLYCEMIA EVALUATION` 归类，用 `MIDS`/`RELMIDS`/`MIDSDTC` 把这一餐挂到具体的低血糖事件里程碑上。这样分析时能直接回答“这次低血糖前吃的是零食还是正餐”。

**场景三：疑似 DILI 的食物排查。** 方案列出“野蘑菇、腰果、苏铁籽”等预指定食物，询问“过去一周是否吃过”。用 `MLPRESP = Y` 表示预指定，`MLOCCUR = Y/N` 表示吃/没吃；没吃的食物也要建记录，否则“没吃过”这个阴性结果会丢失。

这三个场景说明：ML 不只是“记菜单”，它常常是**事件归因**和**PK 解释**的关键证据。记录时要想清楚“分析时要用它回答什么问题”，再决定记多细。

> **零基础提示：为什么“进餐”不能像吃药一样只记一个日期？**
> 因为**进餐是一个时间段，不是一个时点**。一顿饭可能从 12:00 吃到 12:30。IG 因此规定：如果有开始和结束时间，分别放 `MLSTDTC` 和 `MLENDTC`；**如果只收集到开始时间，不要把 `MLSTDTC` 复制到 `MLENDTC`**（这与 EX 的“时点给药复制日期”规则相反）。只收集到开始时间时，这顿饭就按“时点事件”处理，`MLENDTC` 留空。

---

## 2. 数据集结构

| 项目 | 内容 |
|---|---|
| 所属类别 | Interventions（干预类域） |
| 标准版本 | SDTMIG v3.4（对应 SDTM v2.0） |
| 数据集文件 | `ml.xpt` |
| 数据集 Label | Meal Data |
| 结构（one record per …） | **One record per food product occurrence or constant intake interval per subject**（每个受试者、每种食物产品、每次摄入或每个恒定摄入区间一行） |
| Key 变量 | `STUDYID, USUBJID, MLTRT, MLSTDTC` |
| 是否有 `--SEQ` | **有**，即 `MLSEQ`，Req |
| 典型记录量级 | 每受试者数条（一顿饭可能拆成几个食物条目）；PK 研究可能按餐次多条 |
| 排序 | 按 `USUBJID, MLSEQ` |
| 变量前缀 | `ML` |
| 特别之处 | 时间变量较多（`MLDTC`/`MLSTDTC`/`MLENDTC`/`MLDY`/`MLSTDY`/`MLENDY`），并有疾病里程碑三件套（`MIDS`/`RELMIDS`/`MIDSDTC`） |

**“one record per food product occurrence” 怎么理解**：

- 一顿饭包含多种食物（水果卷、白牛奶、花生酱三明治），可每种食物一条，`MLTRT` 不同，`MLSTDTC` 相同。
- 同一食物在不同日期吃了多次，各一条。
- “恒定摄入区间”：连续多天每天吃同样的东西，可合成一条，`MLSTDTC`~`MLENDTC` 覆盖区间。

**什么进什么不进（一句话判断）**：

- 进：普通食物、营养品、饮品（非咖啡因）及其量、形态、时间。
- 不进：研究性营养产品（→EX/EC）、治疗低血糖的食物（→CM）、糖耐量试验葡萄糖（→AG）、咖啡因饮料（→SU）。

---

## 3. 变量逐个说明

按源表顺序列出**全部 37 个变量**，`Perm` 一个不省。本域 v3.4 无新增变量，变量集与结构同上一版。ML 的 Core 属性很“轻”：除 4 个标识 + `MLTRT` 外全是 `Perm`。

### 3.1 标识类（Identifier）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| STUDYID | Study Identifier | Char | Identifier | Req | 研究编号 | 全研究统一 |
| DOMAIN | Domain Abbreviation | Char | Identifier | Req | 固定值 `ML` | 本域缩写 |
| USUBJID | Unique Subject Identifier | Char | Identifier | Req | 全研究唯一 | 与 DM 一致 |
| MLSEQ | Sequence Number | Num | Identifier | Req | 任意有效数字 | 受试者内唯一序号 |
| MLGRPID | Group ID | Char | Identifier | Perm | 自由文本 | 把同一顿饭的多条食物记录绑在一起 |
| MLSPID | Sponsor-Defined Identifier | Char | Identifier | Perm | 自由文本 | 申办方自定义引用号，如 CRF 行号 |

### 3.2 主题与分类类（Topic / Grouping）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| MLTRT | Name of Meal | Char | Topic | Req | 自由文本/`*` | **CRF 原样的食物/餐食名**，如 `SNACK`、`NUTRITIONAL DRINK`、`WILD MUSHROOMS` |
| MLCAT | Category for Meal | Char | Grouping Qualifier | Perm | 自由文本/`*`，如 `HYPOGLYCEMIA EVALUATION`、`DILI EVALUATION` | 餐食大类 |
| MLSCAT | Subcategory for Meal | Char | Grouping Qualifier | Perm | 自由文本/`*` | 大类下的细分 |

### 3.3 预指定/发生类（Variable / Record Qualifier）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| MLPRESP | ML Pre-specified | Char | Variable Qualifier | Perm | `(NY)`：`Y` 或空 | 该餐食是否预指定 |
| MLOCCUR | ML Occurrence | Char | Record Qualifier | Perm | `(NY)`：`Y`/`N` | 预指定餐食**是否摄入** |
| MLSTAT | Completion Status | Char | Record Qualifier | Perm | `(ND)`：`NOT DONE` 或空 | 预指定问题**没回答** |
| MLREASND | Reason Meal Not Collected | Char | Record Qualifier | Perm | 自由文本 | 与 `MLSTAT=NOT DONE` 配套 |

### 3.4 剂量类（Record / Variable Qualifier）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| MLDOSE | Dose | Num | Record Qualifier | Perm | 数值 | 摄入量；与 `MLDOSTXT` 互斥 |
| MLDOSTXT | Dose Description | Char | Record Qualifier | Perm | 自由文本，如 `<1 per day`、`200-400` | 非数值/范围摄入量；与 `MLDOSE` 互斥 |
| MLDOSU | Dose Units | Char | Variable Qualifier | Perm | `(UNIT)`，如 `oz`、`g` | 摄入单位 |
| MLDOSFRM | Dose Form | Char | Variable Qualifier | Perm | `(FRM)`，如 `BAR, CHEWABLE` | 食物形态/剂型 |

### 3.5 时间类（Timing）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| VISITNUM | Visit Number | Num | Timing | Perm | 访视编号 | 餐食记录所在访视 |
| VISIT | Visit Name | Char | Timing | Perm | 访视名 | 访视名称 |
| VISITDY | Planned Study Day of Visit | Num | Timing | Perm | 整数 | 计划访视日 |
| TAETORD | Planned Order of Element within Arm | Num | Timing | Perm | 整数 | 进餐开始所在元素的计划顺序 |
| EPOCH | Epoch | Char | Timing | Perm | `(EPOCH)` | 进餐所处试验阶段 |
| MLDTC | Date/Time of Collection | Char | Timing | Perm | ISO 8601 | 餐食**信息收集**日期时间（不是进餐时间） |
| MLSTDTC | Start Date/Time of Meal | Char | Timing | Perm | ISO 8601 | 进餐开始日期时间 |
| MLENDTC | End Date/Time of Meal | Char | Timing | Perm | ISO 8601 | 进餐结束日期时间；**只收集到开始时间时留空，不复制** |
| MLDY | Study Day of Visit/Collection/Exam | Num | Timing | Perm | 整数，无 0 | `MLDTC` 相对 `RFSTDTC` 的研究日 |
| MLSTDY | Study Day of Start of Meal | Num | Timing | Perm | 整数，无 0 | `MLSTDTC` 相对 `RFSTDTC` 的研究日 |
| MLENDY | Study Day of End of Meal | Num | Timing | Perm | 整数，无 0 | `MLENDTC` 相对 `RFSTDTC` 的研究日 |
| MLDUR | Duration of Meal | Char | Timing | Perm | ISO 8601 duration | CRF 直接收集的进餐时长 |
| MLTPT | Planned Time Point Name | Char | Timing | Perm | 自由文本 | 计划时间点名称 |
| MLTPTNUM | Planned Time Point Number | Num | Timing | Perm | 数值 | `MLTPT` 的数值版 |
| MLELTM | Planned Elapsed Time from Time Point Ref | Char | Timing | Perm | ISO 8601 duration | 相对参照点的计划经过时间 |
| MLTPTREF | Time Point Reference | Char | Timing | Perm | 自由文本 | 参照点 |
| MLRFTDTC | Date/Time of Reference Time Point | Char | Timing | Perm | ISO 8601 | 参照点具体日期时间 |
| MIDS | Disease Milestone Instance Name | Char | Timing | Perm | 自由文本 | 疾病里程碑**实例名**，须与 TM 中定义的 `MIDSTYPE` 对应，受试者内唯一 |
| RELMIDS | Temporal Relation to Milestone Instance | Char | Timing | Perm | 自由文本，如 `IMMEDIATELY BEFORE`、`AT TIME OF`、`AFTER` | 餐食相对该里程碑实例的时间关系 |
| MIDSDTC | Disease Milestone Instance Date/Time | Char | Timing | Perm | ISO 8601 | 该里程碑实例的开始日期时间 |

### 3.6 补充：最易混的几组

- **`MLDTC` vs `MLSTDTC`**：`MLDTC` 是“**收集这条信息的日期**”（如 2024-03-20 回访问“上周吃了什么”），`MLSTDTC` 是“**进餐本身开始的日期**”（如 2024-03-15）。两者常不同，别混。
- **`MLSTDTC` vs `MLENDTC`**：进餐是区间；有开始才填开始，有结束才填结束。**只收集到开始时间时，`MLENDTC` 应留空**（与 EX 的复制规则相反）。
- **`MLDOSE` vs `MLDOSTXT`**：数值 vs 文本/范围，互斥。
- **`MLDOSU` vs `MLDOSFRM`**：单位（`oz`、`g`）vs 形态（`BAR, CHEWABLE`）。
- **`MIDS`/`RELMIDS`/`MIDSDTC`**：疾病里程碑三件套，用于把餐食挂到“低血糖事件”“DILI”这类里程碑上。`MIDS` 是实例名，`RELMIDS` 是时间关系，`MIDSDTC` 是该实例的时间。三者通常一起出现。

---

## 4. 关键派生规则

1. **记录何时创建**：凡收集到“受试者吃了某食物/营养品”（非 EC/EX、CM、AG、SU 覆盖的），就建一条 ML。一顿饭多种食物，可各一条。
2. **`MLTRT` 只写食物名**：`SNACK`、`NUTRITIONAL DRINK`、`WILD MUSHROOMS`；量、单位拆到 `MLDOSE`/`MLDOSU`。
3. **进餐是区间**：有起止时间分别填 `MLSTDTC`/`MLENDTC`；**只收集到开始时间时，`MLSTDTC` 只填开始，`MLENDTC` 留空**（IG 明确不复制）。
4. **`MLDTC` 不是进餐时间**：它是“这条信息什么时候收集的”。回顾性问卷（“上周吃了什么”）里 `MLDTC` 是访视日，`MLSTDTC` 才是真正进餐日。
5. **预指定清单**：`MLPRESP = Y` 表示预指定；`MLOCCUR = Y/N` 表示吃/没吃。非预指定餐食的 `MLOCCUR` 为空。问题没答时 `MLSTAT = NOT DONE` + `MLREASND`。
6. **份量与单位取 CT**：`MLDOSE = 1`、`MLDOSU = oz`、`MLDOSFRM = BAR, CHEWABLE`；单位用 `(UNIT)`，形态用 `(FRM)`。
7. **疾病里程碑关联**：用 `MIDS` 写实例名、`MIDSDTC` 写该实例时间、`RELMIDS` 写关系（如“低血糖事件前的最后一餐” → `RELMIDS = LAST MEAL PRIOR TO`）。`MIDS` 必须与 TM（试验疾病里程碑）/SM（受试者疾病里程碑）中定义的里程碑类型对应，且受试者内唯一。
8. **日期与部分日期**：`MLSTDTC`/`MLENDTC`/`MLDTC` 用 ISO 8601；部分日期不补全。
9. **研究日**：`MLDY`/`MLSTDY`/`MLENDY` 分别按 `MLDTC`/`MLSTDTC`/`MLENDTC - RFSTDTC` 计算，无 0；日期不完整不计算。
10. **`MLDUR` 只在 CRF 直接收集时填**：能用起止日期算的不填。
11. **`MLGRPID` 绑同一顿饭**：一顿饭的多条食物记录可用同一个 `MLGRPID` 绑在一起，便于分析“这一餐总摄入”。
12. **非标信息进 SUPP**：IG 未定义的限定（如“餐食制备方式”）放 SUPPML，不要自造变量。

### 4.1 进餐区间与 PK 采血的时间对齐

PK 研究里，ML 与 PC 的配合关键是**时间对齐**。假设受试者 08:00 开始吃标准早餐、08:30 吃完，09:00 给药，随后 0、0.5、1、2、4、6 小时采血。ML 记 `MLSTDTC = 08:00`、`MLENDTC = 08:30`；PC 记各采血时点的 `PCDTC` 与浓度。分析时可以算出“给药前 60 分钟完成进餐”“给药后 1 小时采血时距进餐结束 90 分钟”等派生时间。

若只收集到“08:00 进食”而没有结束时间，`MLENDTC` 留空，分析时只能按“时点事件”处理，精度下降。因此，**PK 研究应尽量收集进餐的起止时间**，而不是只记一个日期。另一个常见做法是把“标准餐”定义为 `MLTRT`，并用 `MLCAT = PK STANDARD MEAL` 标明，便于跨受试者比较。若要进一步表达“餐食相对给药的时间关系”，可加 `MLTPT`/`MLELTM`/`MLTPTREF`（如 `MLTPTREF = DOSE`、`MLELTM = -PT30M`），但不要把这些与 `MLSTDTC` 混为一谈。

---

## 5. 与其他域的关系

- **与 [[SU_物质使用]]**：**核心边界**。含咖啡因饮料 → SU；普通食物/营养品 → ML。IG 在 ML 的假设中明确“Caffeinated drinks represented in SU”。
- **与 [[CM_合并用药]]**：**核心边界**。治疗低血糖的食物/饮料 → CM；普通餐食 → ML。
- **与 [[AG_操作剂]]**：**核心边界**。糖耐量试验给的葡萄糖 → AG；普通餐食 → ML。
- **与 [[EX_暴露]] / [[EC_按收集方式记录的暴露]]**：研究性营养产品 → EX/EC；普通餐食 → ML。
- **与 [[DM_人口学]]**：`USUBJID` 一致；`MLDY`/`MLSTDY`/`MLENDY` 以 `DM.RFSTDTC` 为基准。
- **与 [[PC_药代动力学浓度]]**：PK 研究中 ML 与 PC 常配合——记录“给药前多久进餐”“进餐与采血的时间关系”；可用 `--LNKID` 或 RELREC 关联。
- **与 SM/TM（疾病里程碑）**：`MIDS`/`RELMIDS`/`MIDSDTC` 把餐食挂到疾病里程碑实例上。TM 定义里程碑类型，SM 记录受试者实际经历的里程碑，ML 通过 `MIDS` 引用具体实例。
- **与 [[SUPP_补充限定]]（SUPPML）**：非标信息放 SUPPML。

还要注意 ML 与 [[QS_问卷]] 的分工：食物频率问卷（FFQ）的原始作答可以进 QS，而结构化的“某食物摄入量/频次”进 ML；两者可并存，但不要把同一份问卷答案同时原样塞进 ML。

---

## 6. 完整示例记录

下面演示受试者 `ABC-001-001` 的 6 条 ML：低血糖事件前的最后一餐（3 条，一条一个食物）、DILI 评估中“吃过野蘑菇”、DILI 评估中“没吃腰果”、以及一条带份量的营养饮品。

| STUDYID | DOMAIN | USUBJID | MLSEQ | MLGRPID | MLTRT | MLCAT | MLPRESP | MLOCCUR | MLDOSE | MLDOSU | MLDOSFRM | MLDTC | MLSTDTC | MLENDTC | RELMIDS | MIDS | MIDSDTC |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| ABC-001 | ML | ABC-001-001 | 1 | 1 | SNACK | HYPOGLYCEMIA EVALUATION | Y | Y | | | | 2024-03-20 | 2024-03-20T14:15 | | LAST MEAL PRIOR TO | HYPO1 | 2024-03-20T19:20 |
| ABC-001 | ML | ABC-001-001 | 2 | 1 | NUTRITIONAL DRINK | HYPOGLYCEMIA EVALUATION | Y | Y | 8 | oz | LIQUID | 2024-03-20 | 2024-03-20T14:15 | | LAST MEAL PRIOR TO | HYPO1 | 2024-03-20T19:20 |
| ABC-001 | ML | ABC-001-001 | 3 | 1 | MEAL | HYPOGLYCEMIA EVALUATION | Y | Y | | | | 2024-03-20 | 2024-03-20T14:15 | | LAST MEAL PRIOR TO | HYPO1 | 2024-03-20T19:20 |
| ABC-001 | ML | ABC-001-001 | 4 | 2 | WILD MUSHROOMS | DILI EVALUATION | Y | Y | | | | 2024-04-02 | 2024-03-28 | | | | |
| ABC-001 | ML | ABC-001-001 | 5 | 2 | ACKEE FRUIT | DILI EVALUATION | Y | N | | | | 2024-04-02 | | | | | |
| ABC-001 | ML | ABC-001-001 | 6 | 2 | CYCAD SEEDS | DILI EVALUATION | Y | N | | | | 2024-04-02 | | | | | |

**这个例子在演示什么：**

- 行 1-3：低血糖事件（`HYPO1`）前的最后一顿，`MLGRPID = 1` 把“零食 + 营养饮品 + 正餐”绑成一餐；三条都用 `RELMIDS = LAST MEAL PRIOR TO` 挂到同一里程碑实例，`MIDSDTC = 2024-03-20T19:20` 是事件发生时间。注意 `MLDTC`（收集日）与 `MLSTDTC`（进餐日）不同。
- 行 4：DILI 评估中吃过野蘑菇，有进食日期 `MLSTDTC = 2024-03-28`，`MLENDTC` 空（只知开始/时点）。
- 行 5-6：预指定食物“腰果”“苏铁籽”，问过（`MLPRESP = Y`）但没吃（`MLOCCUR = N`），所以 `MLSTDTC` 为空。
- 整表演示了“餐食是区间/时点”的处理：行 1 只知开始时间，`MLENDTC` 留空，未复制。

---

## 7. 常见错误与 Pinnacle 21 常报问题

ML 最容易错的是“**域边界**”和“**时间语义**”。域边界方面，它是“兜底域”——只要某食物/营养项已被 EC/EX、CM、AG、SU 覆盖，就不应再进 ML。时间语义方面，`MLDTC`（收集时间）、`MLSTDTC`（进餐开始）、`MLENDTC`（进餐结束）三者含义不同，且“只收集到开始时间时不复制”是 ML 特有的规则。把这两点做对，大部分问题就消失了。

1. **把普通餐食写成 CM**：应进 ML；CM 只放“治疗低血糖”等有治疗目的的食物。
2. **把含咖啡因饮料写进 ML**：应进 SU。
3. **把糖耐量试验葡萄糖写进 ML**：应进 AG。
4. **`MLTRT` 为空**：`MLTRT` 是 Req，P21 常见提示大意是“Required variable MLTRT is missing”。
5. **`MLTRT` 里塞了份量/单位**：应拆到 `MLDOSE`/`MLDOSU`。
6. **`MLDOSE` 与 `MLDOSTXT` 同时有值**：互斥，P21 常见提示大意是“MLDOSE and MLDOSTXT should not both be populated”。
7. **只收集到开始时间却把 `MLSTDTC` 复制到 `MLENDTC`**：违反 IG 对 ML 的特别规定（与 EX 相反）。
8. **把 `MLDTC` 当进餐时间**：`MLDTC` 是信息收集时间，`MLSTDTC` 才是进餐时间。
9. **`MLENDTC` 早于 `MLSTDTC`**：逻辑错误。
10. **日期非 ISO 8601 或强行补全**：`2024/03/20`、`20-MAR-2024`。
11. **`MLSTDY`/`MLENDY`/`MLDY` 出现 0 或算错**：当天应为 1。
12. **`MLSEQ` 重复**：同一受试者内不唯一。
13. **`MIDS` 在 TM/SM 中找不到**：里程碑实例名无定义，审阅者无法定位。
14. **`RELMIDS` 有值但 `MIDS`/`MIDSDTC` 缺失**：关系无法落地。
15. **`MLOCCUR = N` 却填了份量/日期**：没吃的东西不应有摄入量（除非收集的是计划日期，那应走 `MLTPT` 等）。
16. **非预指定食物填了 `MLOCCUR`**：应为空。
17. **`MLDOSU` 与 `MLDOSFRM` 混用**：把 `LIQUID` 写进 `MLDOSU`、把 `oz` 写进 `MLDOSFRM`，会导致单位/形态错位。

---

## 8. v3.4 与 v3.3 差异（对照）

**v3.4 基线**：ML 在 SDTMIG v3.4（对应 SDTM v2.0）中仍属 Interventions 域，结构为 one record per food product occurrence or constant intake interval per subject，共 37 个变量；Key 为 `STUDYID, USUBJID, MLTRT, MLSTDTC`。

v3.4 与本域 v3.3 的变量集/结构一致，差异在 CT 与 define 版本声明。`MLDTC`/`MLSTDTC`/`MLENDTC` 的语义、`MIDS`/`RELMIDS`/`MIDSDTC` 的疾病里程碑用法均未改变。

**从 3.3 升级到 3.4 的动作**：define 声明 `SDTMIGVER = 3.4`、`SDTMVER = 2.0`；复核 `(UNIT)`/`(FRM)` 的 CT 版本；无需改变量表或结构。

---

## 相关笔记

- [[00_SDTM教程总索引]]
- [[03_域的分类与数据集结构]]
- [[04_变量角色与Core属性]]
- [[05_变量命名与派生规则]]
- [[06_日期时间与ISO8601]]
- [[07_受控术语与编码]]
- [[DM_人口学]]
- [[SU_物质使用]]
- [[CM_合并用药]]
- [[AG_操作剂]]
- [[EX_暴露]]
- [[PC_药代动力学浓度]]
- [[SM_受试者疾病里程碑]]
- [[TM_试验疾病里程碑]]
- [[SUPP_补充限定]]
- [[RELREC_记录关系]]
- [[09_DefineXML与Pinnacle21]]
- [[10_版本差异_v3.3与v3.4]]
