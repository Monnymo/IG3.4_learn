---
title: DM 人口学（Demographics）
tags:
  - SDTM
  - SDTMIG34
  - 特殊用途域
  - DM
category: 特殊用途域
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
related:
  - "[[00_SDTM教程总索引]]"
  - "[[SE_受试者元素]]"
  - "[[SV_受试者访视]]"
  - "[[TA_试验臂]]"
  - "[[SUPP_补充限定]]"
created: 2026-12-06
---

# DM 人口学（Demographics）

> 一句话：DM 里**一个受试者恰好一行**，是全研究所有其他受试者级数据集的“根”；没有 DM，审阅者连“这个 USUBJID 是谁、什么时候入组、分到哪个臂”都查不到。
>
> 读者定位：零基础。读完能看懂 DM 的 spec、知道 32 个标准变量各自装什么、能判断 ARM/ACTARM 为什么为空、能处理多选 RACE。

分类：特殊用途域 ｜ 总索引：[[00_SDTM教程总索引]] ｜ 相关：[[SE_受试者元素]]、[[SV_受试者访视]]、[[TA_试验臂]]、[[SUPP_补充限定]]、[[RELREC_记录关系]]

---

## 1. 用途与适用场景

DM 是 **Special Purpose** 域，回答三个最基础的问题：

1. **这个受试者是谁**：`USUBJID`、`SUBJID`、`SITEID`、`COUNTRY`。
2. **他什么时候进入、什么时候结束研究**：`RFSTDTC`/`RFENDTC`、`RFXSTDTC`/`RFXENDTC`、`RFCSTDTC`/`RFCENDTC`（挑战试验）、`RFICDTC`/`RFPENDTC`。
3. **他属于哪个人群、哪条治疗路径**：`ARMCD`/`ARM`、`ACTARMCD`/`ACTARM`、`SEX`、`AGE`、`RACE`、`ETHNIC`。

**什么时候用**：任何一项临床研究都必须提交 DM，包括筛选失败者、未随机者、未治疗者（这些人的“空”本身就是要表达的信息）。

**什么时候不用 / 不能用**：

- DM **不**放研究人群标志（ITT、SAFETY、FAS 等）。这些属于 ADaM 的 ADSL，IG 明确说不要放进 SDTM DM。
- 反复测量的东西（每次访视的体重、血压）不进 DM，进 [[VS_生命体征]] 等发现类域。
- 受试者“发生了什么事”（住院、AE、用药）不进 DM，进事件类/干预类域。
- 非 DM 的“受试者总体属性”（比如吸烟史、教育程度）可进 [[SC_受试者特征]]，不要硬塞进 DM。

> **零基础提示：为什么 DM 这么特殊？**
> 其他域是“一次观测一行”（一次给药、一个事件、一个化验），DM 是“一个人一行”。所以 DM 没有 `--SEQ`，也没有 `--TESTCD`；它的变量不带 `DM` 前缀（是 `AGE`、`SEX`、`RACE`，不是 `DMAGE`）。

---

## 2. 数据集结构

| 项目 | 内容 |
|---|---|
| 所属类别 | Special Purpose（特殊用途域） |
| 数据集文件 | `dm.xpt` |
| 数据集 Label | Demographics |
| 结构（one record per …） | **One record per subject**（每个受试者一行） |
| Key | `STUDYID, USUBJID`（有的 define 写 `USUBJID`） |
| 是否有 `--SEQ` | **没有**。DM 不用 `DMSEQ` |
| 典型记录量级 | 等于研究纳入的受试者总数（含筛选失败），一个不少 |
| 排序 | 通常按 `USUBJID` 排序 |
| 变量前缀 | **无前缀**（特殊用途域例外） |

**一句话判断**：只要是“这个人本身的、不随访视变化的、用来给其他域当锚点的属性或参考时间”，就进 DM。

---

## 3. 变量逐个说明

按原文规范表顺序：标识（Identifier）→ 参考时间/记录限定（Record Qualifier）→ 人群属性 → 治疗臂 → 地理/时间。**32 个标准变量逐一列出，`Perm` 变量也不省略；`VISITNUM`/`VISIT`/`VISITDY`/`DMXFN` 等 IG 允许增加的变量另见 3.7，不计入 32 个。**

### 3.1 标识类（Identifier）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| STUDYID | Study Identifier | Char | Identifier | Req | 研究编号 | 全研究统一的研究标识，所有域都要一致 |
| DOMAIN | Domain Abbreviation | Char | Identifier | Req | 固定值 `DM` | 本域缩写；DM 是唯一每行都填 `DM` 的特殊用途域之一 |
| USUBJID | Unique Subject Identifier | Char | Identifier | Req | 全研究唯一 | 跨所有研究/申请唯一标识受试者，常用 `STUDYID-SITEID-SUBJID` 拼接；**所有域必须用同一个 USUBJID** |
| SUBJID | Subject Identifier for the Study | Char | Topic | Req | 研究内唯一 | CRF 上的受试者号；DM 的 Topic 变量是它（其他域 Topic 是 `--TERM`/`--TESTCD`） |

> `USUBJID` 是“全局身份证”，`SUBJID` 是“本医院内部编号”。一个人中途换中心，`USUBJID` 不能变，只能有一条 DM 记录。

### 3.2 参考时间类（Record Qualifier，但其实是日期）

> 注意：这 10 个变量虽然装的是日期时间，**角色是 Record Qualifier，不是 Timing**。IG 专门说明：它们不用于其他观测类，所以不按 Timing 变量管理。

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| RFSTDTC | Subject Reference Start Date/Time | Char | Record Qualifier | Exp | ISO 8601 | **研究参考期起点**，通常=首次暴露；筛败/未随机/未治疗者为空。研究日 `--DY` 都以它为第 1 天基准 |
| RFENDTC | Subject Reference End Date/Time | Char | Record Qualifier | Exp | ISO 8601 | **研究参考期终点**，通常=末次暴露/结束试验；随机受试者必填；筛败/未分配为空 |
| RFXSTDTC | Date/Time of First Study Treatment | Char | Record Qualifier | Exp | ISO 8601 | **首次研究治疗**时间，恒等于最早的 `EXSTDTC`；不随申办方自定义 |
| RFXENDTC | Date/Time of Last Study Treatment | Char | Record Qualifier | Exp | ISO 8601 | **末次研究治疗**时间，等于最晚的 `EXENDTC`（若 EXENDTC 缺失则用最晚 `EXSTDTC`） |
| RFCSTDTC | Date/Time of First Challenge Agent Admin | Char | Record Qualifier | Perm | ISO 8601 | **首次挑战剂给药**时间；仅挑战试验（如过敏原/病原体/药物挑战）使用，非挑战研究为空 |
| RFCENDTC | Date/Time of Last Challenge Agent Admin | Char | Record Qualifier | Perm | ISO 8601 | **末次挑战剂给药**时间；仅挑战试验使用，非挑战研究为空 |
| RFICDTC | Date/Time of Informed Consent | Char | Record Qualifier | Exp | ISO 8601 | **知情同意**时间；多次知情取第一次；应与 DS 中知情同意里程碑一致 |
| RFPENDTC | Date/Time of End of Participation | Char | Record Qualifier | Exp | ISO 8601 | **参与结束**时间（完成、退出、失访、死亡等最后接触日） |
| DTHDTC | Date/Time of Death | Char | Record Qualifier | Exp | ISO 8601 | 死亡日期时间；死亡者必填（已知时） |
| DTHFL | Subject Death Flag | Char | Record Qualifier | Exp | `(NY)`：`Y` 或空 | 死亡标志；**死亡日期未知也要填 `Y`** |

参考期对照（最容易混）：

| 对 | 含义 | 是否可自定义 |
|---|---|---|
| `RFSTDTC` / `RFENDTC` | 研究参考期，通常首次~末次暴露 | 申办方可按方案定义（如洗脱期前入组） |
| `RFXSTDTC` / `RFXENDTC` | 首次~末次研究治疗 | **不可自定义**，保证审阅者总有“暴露区间” |
| `RFCSTDTC` / `RFCENDTC` | 挑战剂参考期，首次~末次挑战剂给药 | 仅挑战试验使用（`Perm`）；非挑战研究留空 |
| `RFICDTC` / `RFPENDTC` | 知情同意~最后参与 | 定义固定，覆盖整个参与期 |

> **挑战剂参考期**：`RFCSTDTC`/`RFCENDTC` 是 v3.4 新增的一对参考时间，分别记录首次、末次**挑战剂**（challenge agent，如过敏原、病原体或药物挑战）给药时间。它们只在挑战试验中有值，且为 `Perm`；非挑战研究保留空列即可，不要用它们替代 `RFSTDTC`/`RFXSTDTC`。

**本域 v3.4 新增变量**：`RFCSTDTC`、`RFCENDTC`（挑战剂参考期，`Perm`，仅挑战试验使用）。

### 3.3 中心与研究者

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| SITEID | Study Site Identifier | Char | Record Qualifier | Req | 中心编号 | 中心唯一标识；CDISC 假定它总是存在 |
| INVID | Investigator Identifier | Char | Record Qualifier | Perm | 研究者编号 | 与 SITEID 不同时才需要；SITEID 已能代表研究者时可不用 |
| INVNAM | Investigator Name | Char | Synonym Qualifier | Perm | 研究者姓名 | 中心研究者姓名 |

### 3.4 出生与人群属性

| 变量      | Label              | 类型   | 角色                 | Core | 取值 / CT                                                                                 | 说明                                       |
| ------- | ------------------ | ---- | ------------------ | ---- | --------------------------------------------------------------------------------------- | ---------------------------------------- |
| BRTHDTC | Date/Time of Birth | Char | Record Qualifier   | Perm | ISO 8601                                                                                | 出生日期；涉及隐私，按法规谨慎收集                        |
| AGE     | Age                | Num  | Record Qualifier   | Exp  | 数值                                                                                      | 按 `AGEU` 表示的年龄；可由 `RFSTDTC - BRTHDTC` 推导 |
| AGEU    | Age Units          | Char | Variable Qualifier | Exp  | `(AGEU)`，如 `YEARS`                                                                      | `AGE` 的单位                                |
| SEX     | Sex                | Char | Record Qualifier   | Req  | `(SEX)`：`M` / `F` / `U` / `UNDIFFERENTIATED` 等                                          | 生理性别                                     |
| RACE    | Race               | Char | Record Qualifier   | Exp  | `(RACE)`，如 `WHITE`、`ASIAN`、`MULTIPLE`、`OTHER`、`UNKNOWN`                                 | 种族；多选见第 4.5 节                            |
| ETHNIC  | Ethnicity          | Char | Record Qualifier   | Perm | `(ETHNIC)`：`HISPANIC OR LATINO` / `NOT HISPANIC OR LATINO` / `UNKNOWN` / `NOT REPORTED` | 族裔，与 RACE 是两个维度，不要合并                     |
| COUNTRY | Country            | Char | Record Qualifier   | Req  | ISO 3166-1 Alpha-3，如 `USA`、`CHN`                                                        | 中心所在国家，**三字母代码**                         |

> `AGE` 是 Num，`AGEU` 是它的 Variable Qualifier；`SEX` 用 `M/F`，不是 `Male/Female`；`COUNTRY` 用 `USA` 不是 `US`。

### 3.5 治疗臂相关（纯空值也有规则）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| ARMCD | Planned Arm Code | Char | Record Qualifier | Exp | `*`（受 CT 约束，≤20 字符） | **计划臂代码**，必须取自 [[TA_试验臂]] 的 `ARMCD`（多阶段分配例外） |
| ARM | Description of Planned Arm | Char | Synonym Qualifier | Exp | `*` | 计划臂名称，必须与 `ARMCD` 一一对应，取自 TA 的 `ARM` |
| ACTARMCD | Actual Arm Code | Char | Record Qualifier | Exp | `*`（≤20 字符） | **实际臂代码**，正常情况取自 TA 的 `ARMCD`；未按计划治疗时可为空 |
| ACTARM | Description of Actual Arm | Char | Synonym Qualifier | Exp | `*` | 实际臂名称，与 `ACTARMCD` 一一对应 |
| ARMNRS | Reason Arm and/or Actual Arm is Null | Char | Record Qualifier | Exp | `*`，如 `SCREEN FAILURE`、`NOT ASSIGNED`、`ASSIGNED, NOT TREATED`、`UNPLANNED TREATMENT` | 臂变量为空时的**原因**；两对臂变量都填了就不能填它 |
| ACTARMUD | Description of Unplanned Actual Arm | Char | Record Qualifier | Exp | 自由文本 | 受试者接受了计划外治疗时的描述；仅当 `ARMNRS = UNPLANNED TREATMENT` 时填 |

**ARM 相关变量的硬规则**（IG Assumption）：

1. `ARMCD` 空 → `ARM` 必须空，且 `ARMNRS` 必须填（说明为什么空）。
2. `ACTARMCD` 空 → `ACTARM` 必须空，且 `ARMNRS` 必须填。
3. 两对臂变量**都填了**时，`ARMNRS` 必须为空。
4. `ARMCD` 与 `ACTARMCD` 不同，本身已能说明情况，**不要**填 `ARMNRS`。
5. `ARMNRS = UNPLANNED TREATMENT` → 必须填 `ACTARMUD`。
6. `ARMCD`/`ARM` 与 `ACTARMCD`/`ACTARM` 的一一对应关系必须保持。

### 3.6 收集时间

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| DMDTC | Date/Time of Collection | Char | Timing | Perm | ISO 8601 | 人口学资料的收集日期 |
| DMDY | Study Day of Collection | Num | Timing | Perm | 整数，无 0 | 收集日的研究日，按 `DMDTC - RFSTDTC` 计算 |

> DM 里只有 `DMDTC`/`DMDY` 两个是真正的 Timing 角色；其余日期都是 Record Qualifier。

### 3.7 允许额外增加的变量（IG 明确限定）

只有以下 4 个可以加：

| 变量 | 角色 | 说明 |
|---|---|---|
| VISITNUM | Timing | 访视编号（DM 很少用） |
| VISIT | Timing | 访视名称 |
| VISITDY | Timing | 计划访视日 |
| DMXFN | Record Qualifier | External File Name，指向患者叙述等外部文件 |

其他任何变量都要走 [[SUPP_补充限定]]（SUPPDM），不能擅自加列。

---

## 4. 关键派生规则

1. **记录何时创建**：受试者一旦进入研究（哪怕只签了 ICF 就筛败），就要建一条 DM。**筛选失败者也必须有 DM 记录**，且 `ARMNRS = SCREEN FAILURE`。
2. **`RFSTDTC`**：默认取首次研究用药日期（= 最早 `EXSTDTC`）。筛败、入组未分配、随机未治疗者按设计可为空；此时 `--DY` 无法计算，对应域的研究日为空。
3. **`RFXSTDTC`/`RFXENDTC`**：直接由 [[EX_暴露]] 聚合：`RFXSTDTC = MIN(EXSTDTC)`，`RFXENDTC = MAX(EXENDTC)`（EXENDTC 全空时用 `MAX(EXSTDTC)`）。
4. **`RFENDTC`**：通常等于末次暴露或结束试验日；随机受试者必填，筛败/未分配为空。
5. **`RFICDTC`**：取第一次知情同意日期；若 DS 记录了知情同意里程碑，两者必须一致。
6. **`RFPENDTC`**：取该受试者在锁库数据库中**最后一条记录**的日期（不一定是研究结束日，若为期中分析）。
7. **`AGE` 推导**：按方案规定的时点（常为知情或首次给药）用 `BRTHDTC` 计算整岁；`BRTHDTC` 缺失时按 CRF 直接收集的年龄填。`AGEU` 一般固定 `YEARS`。
8. **`RACE` 映射**：
   - 单选 → 直接映射到 `(RACE)` 的 Submission Value。
   - 允许多选 → `RACE = MULTIPLE`，各选项进 SUPPDM（`RACE1`、`RACE2`…）。
   - 有“主要种族” → DM 填主要种族，其余进 SUPPDM。
   - “Other, Specify” 且不映射 → `RACE = OTHER`，原文进 SUPPDM 的 `RACEOTH`。
   - 拒绝提供 → `RACE = UNKNOWN`（或空，按项目约定，但 CT 里 `UNKNOWN` 可用）。
9. **`DMDY` 计算**：`DMDTC - RFSTDTC`，结果 **≥1** 为给药后，**≤-1** 为给药前，**没有 0**（详见 [[06_日期时间与ISO8601]]）。`DMDTC` 或 `RFSTDTC` 不完整时不计算。
10. **`USUBJID` 一致性**：所有域的 `USUBJID` 必须能在 DM 找到；DM 里不能有重复 `USUBJID`。
11. **`SITEID` 为空**：`SITEID` 是 Req，不能为空；单中心研究也要给一个中心号。
12. **`COUNTRY`**：必须用 ISO 3166-1 Alpha-3（`USA`、`CHN`、`JPN`），不是二字母，也不是中文。
13. **挑战剂参考期 `RFCSTDTC`/`RFCENDTC`**：取挑战剂给药记录的首次开始、末次结束（挑战剂通常按收集方式记在 [[EC_按收集方式记录的暴露]]）；仅挑战试验填写，非挑战研究留空。它们不参与 `--DY` 的基准计算，`--DY` 仍以 `RFSTDTC` 为第 1 天。

> 计算示例：`RFSTDTC = 2006-01-12`，`DMDTC = 2006-01-10` → `DMDY = -2`；`DMDTC = 2006-01-12` → `DMDY = 1`。

---

## 5. 与其他域的关系

- **与 [[SE_受试者元素]]**：SE 记录受试者实际经过的元素序列，`ACTARMCD` 由 SE 推出的实际路径决定；`RFXSTDTC` 应等于第一个治疗元素的 `SESTDTC`，`RFXENDTC` 常等于最后一个治疗元素的 `SEENDTC`。
- **与 [[TA_试验臂]]**：`ARMCD`/`ARM`/`ACTARMCD`/`ACTARM` 的正常取值必须来自 TA；TA 的 `ARMCD`↔`ARM` 一一对应关系要在 DM 保持。
- **与 [[SV_受试者访视]]**：访视安排与执行靠 SV；DM 只提供受试者级参考时间。
- **与 [[EX_暴露]]**：`RFXSTDTC`/`RFXENDTC` 由 EX 的最早/最晚暴露推导。
- **与 [[EC_按收集方式记录的暴露]]**：挑战试验中挑战剂给药按收集方式记录在 EC，`RFCSTDTC`/`RFCENDTC` 由 EC 的首次/末次给药聚合；非挑战研究不需要这两个变量。
- **与 [[DS_处置]]**：`RFICDTC` 对应 DS 的知情同意里程碑；`RFPENDTC` 对应完成/退出/失访/死亡等处置；`DTHDTC`/`DTHFL` 应与 DS 的死亡记录、[[DD_死亡详情]] 一致。
- **与 [[SUPP_补充限定]]（SUPPDM）**：多选 RACE、原始种族、其他非标人口学信息放这里；DM 本身只保留标准变量。
- **与 [[RELREC_记录关系]]**：一般 DM 不需要 RELREC；只有要把 DM 与其他域的记录做非标准关联时才用。
- **与 [[SC_受试者特征]]**：SC 放“非 DM 标准变量”的受试者特征（如吸烟史、教育程度），不要把这些塞进 DM。
- **与 [[CO_评论]]**：针对受试者的自由文本评论放 CO，不要在 DM 里加注释列。

---

## 6. 完整示例记录

下面演示 6 个受试者：正常随机并完成、正常随机并完成（另一臂）、筛败、随机未治疗、实际臂与计划臂不一致、接受了计划外治疗。

| USUBJID | SUBJID | RFSTDTC | RFENDTC | RFXSTDTC | RFXENDTC | RFICDTC | RFPENDTC | SITEID | AGE | AGEU | SEX | RACE | ETHNIC | ARMCD | ARM | ACTARMCD | ACTARM | ARMNRS | ACTARMUD | COUNTRY |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| ABC-001-001 | 001 | 2024-03-01 | 2024-05-30 | 2024-03-01 | 2024-05-30 | 2024-02-20 | 2024-06-10 | 001 | 57 | YEARS | M | WHITE | NOT HISPANIC OR LATINO | A | Drug A | A | Drug A | | | USA |
| ABC-001-002 | 002 | 2024-03-05 | 2024-05-28 | 2024-03-05 | 2024-05-28 | 2024-02-22 | 2024-06-03 | 001 | 50 | YEARS | F | ASIAN | NOT HISPANIC OR LATINO | B | Placebo | B | Placebo | | | USA |
| ABC-001-003 | 003 | | | | | 2024-02-25 | 2024-02-28 | 001 | 68 | YEARS | M | BLACK OR AFRICAN AMERICAN | NOT HISPANIC OR LATINO | | | | | SCREEN FAILURE | | USA |
| ABC-001-004 | 004 | | | | | 2024-02-26 | 2024-03-20 | 001 | 45 | YEARS | F | WHITE | HISPANIC OR LATINO | A | Drug A | | | ASSIGNED, NOT TREATED | | USA |
| ABC-001-005 | 005 | 2024-03-10 | 2024-05-01 | 2024-03-10 | 2024-05-01 | 2024-03-01 | 2024-05-15 | 002 | 61 | YEARS | M | MULTIPLE | UNKNOWN | A | Drug A | B | Placebo | | | CHN |
| ABC-001-006 | 006 | 2024-03-12 | 2024-04-11 | 2024-03-12 | 2024-04-11 | 2024-03-02 | 2024-04-20 | 002 | 39 | YEARS | F | WHITE | NOT HISPANIC OR LATINO | | | | | UNPLANNED TREATMENT | Drug C 50 mg PO daily | CHN |

**这个例子在演示什么**：

- 行 1–2：标准随机受试者，臂变量成对填写，`ARMNRS` 为空。
- 行 3：筛败，两对臂变量全空，`ARMNRS = SCREEN FAILURE`；`RFSTDTC`/`RFENDTC`/`RFXSTDTC`/`RFXENDTC` 均为空，但 `RFICDTC`/`RFPENDTC` 有值。
- 行 4：随机了但没治疗，`ARMCD`/`ARM` 有值、`ACTARMCD`/`ACTARM` 为空，`ARMNRS = ASSIGNED, NOT TREATED`。
- 行 5：多选 RACE → `RACE = MULTIPLE`（具体选项在 SUPPDM）；实际臂与计划臂不一致，**不填** `ARMNRS`。
- 行 6：接受了计划外治疗 → `ARMNRS = UNPLANNED TREATMENT` 且 `ACTARMUD` 有描述；注意此时 `ARMCD`/`ACTARMCD` 都空，`ARMNRS` 同时解释两者。

配套的 SUPPDM（行 5 的多种族）：

| RDOMAIN | USUBJID | QNAM | QLABEL | QVAL | QORIG |
|---|---|---|---|---|---|
| DM | ABC-001-005 | RACE1 | Race 1 | WHITE | CRF |
| DM | ABC-001-005 | RACE2 | Race 2 | ASIAN | CRF |
| DM | ABC-001-005 | RACEOTH | Race, Other | BRAZILIAN | CRF |

---

## 7. 常见错误与 Pinnacle 21 常报问题

1. **`USUBJID` 重复**：DM 出现两条同一 `USUBJID`（受试者换中心时最易发生）。DM 必须一人一行，换中心改 `SITEID` 不定 `USUBJID`。
2. **`USUBJID` 与其他域对不上**：AE/LB 里出现 DM 没有的 `USUBJID`（常见于漏交筛败者或测试数据）。P21 常见提示大意是“USUBJID 不在 DM 中”。
3. **`RFSTDTC` 为空但有给药后数据**：`ARMNRS` 不是筛败/未分配，却 `RFSTDTC` 空，导致全库 `--DY` 缺失。
4. **`ARM`/`ARMCD` 与 TA 不一致**：DM 的 `ARMCD` 在 TA 里找不到，或 `ARMCD`↔`ARM` 对应关系与 TA 不同（大小写、空格、全半角）。
5. **该空不空 / 该填不填**：`ARMCD` 空但 `ARMNRS` 也空；或 `ARMCD`、`ACTARMCD` 都有值却填了 `ARMNRS`。
6. **`ARMNRS` 用了 `UNPLANNED TREATMENT` 却没 `ACTARMUD`**。
7. **`SEX` 用了 `Male`/`Female`**：CT 要求 `M`/`F`/`U` 等 Submission Value，不是 Decode 值。
8. **`COUNTRY` 用了二字母**（`US`、`CN`）：要求 ISO 3166-1 Alpha-3（`USA`、`CHN`）。
9. **`AGEU` 与 `AGE` 不匹配**：`AGE` 有值但 `AGEU` 空，或 `AGEU` 用了 `YEAR`（应为 `YEARS`）。
10. **多选 RACE 处理错**：三个种族直接塞在 `RACE` 一列里（应 `MULTIPLE` + SUPPDM）；或 SUPPDM 里没使用同一套 `(RACE)` CT。
11. **日期非 ISO 8601**：`RFSTDTC = 2024/03/01` 或 `01-MAR-2024`；部分日期被强行补成 `2024-03-01`。
12. **`DMDY` 算错或出现 0**：`DMDTC = RFSTDTC` 时应为 1，不是 0。
13. **提交了研究人群标志**：DM 里出现 `ITTFL`、`SAFFL`、`FASFL` 等（应放 ADaM ADSL）。
14. **DM 擅自加列**：除 `VISITNUM`/`VISIT`/`VISITDY`/`DMXFN` 外新增变量（应进 SUPPDM）。
15. **`SITEID` 为空**：Req 变量缺失。
16. **`DTHFL = Y` 但 `DTHDTC` 有值却与其他域死亡日期矛盾**；或死亡日期未知时 `DTHFL` 没填 `Y`。

---

## 8. v3.4 与 v3.3 差异（对照）

**v3.4 基线**：DM 在 SDTMIG v3.4（对应 SDTM v2.0）中仍是“每个受试者一行”，Key 为 `STUDYID + USUBJID`，共 **32 个标准变量**（另有 `VISITNUM`/`VISIT`/`VISITDY`/`DMXFN` 等 IG 允许增加的变量，不计入标准变量数）。

| 变化 | v3.3 | v3.4 | 影响 |
|---|---|---|---|
| 新增变量 | — | `RFCSTDTC`、`RFCENDTC` | 挑战剂参考期，仅挑战试验使用；均为 `Perm` |
| 删除变量 | — | — | DM 变量集无删除 |
| 角色/Core | 30 个变量 | 32 个变量 | 新增两变量均为 Record Qualifier / `Perm`，其余不变 |
| 结构/CT | 一人一行 | 一人一行，结构不变 | 其余变量、Key、Core 不变；CT 版本随 v3.4 更新 |

**从 3.3 升级到 3.4 的动作**：在 DM 变量表中按 v3.4 顺序补 `RFCSTDTC`、`RFCENDTC` 两列（位于 `RFXENDTC` 之后），非挑战研究保留空列；挑战试验从挑战剂给药记录（通常 EC）聚合首次/末次给药时间；define 声明 SDTMIG 3.4 / SDTM 2.0，并复核 `DTHFL`、`AGEU`、`SEX`、`RACE`、`ETHNIC`、`ARMNRS` 等 codelist 的版本。全项目级差异（SV 扩展、GF/CP/BE/BS/RELSPEC 新增、MO 退役、IS 修订）见 [[10_版本差异_v3.3与v3.4]]。

---

## 相关笔记

- [[00_SDTM教程总索引]]
- [[03_域的分类与数据集结构]]
- [[04_变量角色与Core属性]]
- [[05_变量命名与派生规则]]
- [[06_日期时间与ISO8601]]
- [[07_受控术语与编码]]
- [[SE_受试者元素]]
- [[SV_受试者访视]]
- [[TA_试验臂]]
- [[EX_暴露]]
- [[DS_处置]]
- [[DD_死亡详情]]
- [[SC_受试者特征]]
- [[SUPP_补充限定]]
- [[RELREC_记录关系]]
- [[09_DefineXML与Pinnacle21]]
- [[10_版本差异_v3.3与v3.4]]
