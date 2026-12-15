---
title: SC 受试者特征（Subject Characteristics）
tags:
  - SDTM
  - SDTMIG34
  - 发现类
  - SC
category: 发现类域
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
related:
  - "[[00_SDTM教程总索引]]"
  - "[[DM_人口学]]"
  - "[[LB_实验室检查]]"
  - "[[SUPP_补充限定]]"
  - "[[SS_受试者状态]]"
created: 2026-12-06
---

# SC 受试者特征（Subject Characteristics）

> 一句话：SC 是 DM 的“**补集**”——凡是“受试者身上固定的属性”，又没被 DM 的标准变量收走，就按“一个特征一行”放进 SC（婚姻状况、国籍/民族来源、教育程度、职业……）。v3.4 还可带 `VISITNUM`/`VISIT`/`VISITDY`，用于表达“这个特征是在哪次访视收集的”。
>
> 读者定位：零基础。读完能判断一条受试者属性该进 DM、SC、[[SU_物质使用]] 还是 [[MH_病史]]，能看懂 SC 的垂直结构，知道 `SCDTC` 为什么是 Perm 却仍建议填，也理解 v3.4 为什么要加访视变量。
> 版本：SDTMIG v3.4；v3.3 对照见第 8 节。

分类：发现类域 ｜ 总索引：[[00_SDTM教程总索引]] ｜ 相关：[[DM_人口学]]、[[SS_受试者状态]]、[[SU_物质使用]]、[[MH_病史]]、[[SUPP_补充限定]]

---

## 1. 用途与适用场景

SC 是 **Findings（发现类）** 域，原文定义非常克制：**“contains subject-related data not collected in other domains”**——装“其他域没装的、与受试者本人有关的数据”。它的典型例子是教育程度、婚姻状况、国籍/民族来源。

为什么 DM 不够？因为 DM 的结构是**固定**的：出生日期、年龄、性别、种族、族裔、国家这六类人群学变量，加上参考时间、治疗臂、中心信息，就是 DM 的全部。研究方案往往还会收集很多“人本身”的属性——婚姻状况、教育年限、职业、居住情况、民族/国籍来源、宠物、家庭收入等——这些既不是 DM 标准变量，也不是“事件”或“干预”，更不是反复测量的发现。它们需要一个**通用的、垂直结构的容器**，这就是 SC。

为什么不在 DM 里直接加列？因为 DM 的变量集是**全研究统一、跨研究可比**的固定集合，每加一列都会让“一人一行”的宽表变宽；而不同研究收集的受试者属性差异很大，硬加列会导致不同研究的 DM 结构各不相同。SC 改用垂直结构：把“特征名”放进 `SCTESTCD`，新增一个特征只是多几行，表结构不变。这也是 SDTM 处理“开放式属性集合”的通用手法——[[LB_实验室检查]] 用同一思路处理“任意检验项目”。

**v3.4 的一个实际扩展**：SC 增加了 `VISITNUM`、`VISIT`、`VISITDY` 三个 Timing 变量。这使得“某个特征是在哪次访视收集的”可以用标准方式表达，而不必只靠 `SCDTC` 推断。典型场景是：受试者特征在入组/基线等某次访视收集，需要在 define/审阅时明确其访视归属。需要注意：**SC 的结构仍是 one record per characteristic per subject**，访视变量是给“该特征的这次收集”定位用的，不是把 SC 改造成反复测量的状态域（会反复评估的状态仍应进 [[SS_受试者状态]]）。

**什么时候用 SC**：

- 只在筛选期收集一次、之后不再变化（或变化不是研究关注点）的受试者属性。
- 属性是“分类/文本/少量数值”，不适合放进 [[VS_生命体征]] 或 [[LB_实验室检查]]。
- 该属性没有专门的域可放（例如“婚姻状况”没有专属域）。
- 需要标明该特征是某次访视收集的（用 `VISITNUM`/`VISIT`/`VISITDY`）。

**什么时候不用 SC**（放进 SC 前必须先排除这些）：

| 数据 | 应该去 | 原因 |
|---|---|---|
| 出生日期、年龄、性别、种族、族裔、国家 | [[DM_人口学]] | DM 的标准变量，**不能**在 SC 里重复一份 |
| 吸烟、饮酒、咖啡因、 recreational drug 使用 | [[SU_物质使用]] | 有专属域，按物质使用建模 |
| 既往病史、手术史、家族史中的疾病 | [[MH_病史]] | 是“病史事件”，不是受试者属性 |
| 身高、体重、BMI、血压 | [[VS_生命体征]] | 可测量的生命体征 |
| 每次访视都在变的状态（生存状态、绝经状态、体能状态） | [[SS_受试者状态]] | 需要**周期性评估**，SC 只收“一次性”的属性 |
| 问卷/量表得分 | [[QS_问卷]] | 成套量表有专门的 QS 域 |
| 不良事件、合并用药、操作 | [[AE_不良事件]]、[[CM_合并用药]]、[[PR_操作与程序]] | 属于事件/干预 |
| 受试者人群标志（ITT、FAS、SAFFL） | ADaM（ADSL） | 分析人群标志不进 SDTM |

> **零基础提示：SC 和 SS 长得一样，怎么选？**
> 两者都是一行一个“测试项”，都有 `--ORRES`/`--STRESC`/`--DTC`。区别在**时间维度**：
> - **SC = 只收一次**（或方案规定只在入组时收一次），例如“婚姻状况”“国籍来源”；
> - **SS = 要反复评估**，看它有没有变化，例如“生存状态”每月电话随访一次、“绝经状态”每年评估一次。
>
> 换句话说：**问一次就够的 → SC；需要随访追踪的 → SS。** 如果某个属性第一次在 SC、后来又要跟踪变化，那它从一开始就应该设计成 SS。v3.4 给 SC 加访视变量，只是让“这一次收集”有明确的访视归属，并不改变“SC 不追踪变化”的定位。

---

## 2. 数据集结构

| 项目 | 内容 |
|---|---|
| 所属类别 | Findings（发现类） |
| 数据集文件 | `sc.xpt` |
| 数据集 Label | Subject Characteristics（Version 3.4） |
| 结构（one record per …） | **One record per characteristic per subject**（每个受试者、每个特征一行） |
| Key 变量 | `STUDYID, USUBJID, SCTESTCD` |
| 是否有 `--SEQ` | **有**，`SCSEQ` 为 Req，受试者内唯一 |
| 典型记录量级 | 受试者数 × 特征数（通常 3～15 个特征），一份 500 例的研究约 1500～7500 行，属于**小域** |
| 排序 | 通常按 `USUBJID`、`SCSEQ`（或 `SCTESTCD`）排序 |
| 变量前缀 | `SC` |

**注意一个反直觉点**：SC 的时间变量 `SCDTC` 是 **Perm（可选）**，不是 Exp。这符合“一次性属性”的定位——婚姻状况、国籍来源这类信息即使没有明确采集日期，也仍然有意义。但在实务上**强烈建议填写** `SCDTC`，否则审阅者无法判断这条属性是什么时候收集的、与哪个访视对应。

**一句话判断**：这条数据是“**受试者本人的、一次性的、非标准 DM 的属性**”，就进 SC；会随访变化、属于事件/干预/测量、或已在 DM 里的，都不进。

---

## 3. 变量逐个说明

按 v3.4 规范表顺序，共 **24 个变量**（含全部 `Perm` 变量）。

### 3.1 标识类（Identifier）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| STUDYID | Study Identifier | Char | Identifier | Req | 研究编号 | 全研究统一 |
| DOMAIN | Domain Abbreviation | Char | Identifier | Req | 固定值 `SC` | 每行都填 `SC` |
| USUBJID | Unique Subject Identifier | Char | Identifier | Req | 全研究唯一 | 与 [[DM_人口学]] 一致 |
| SCSEQ | Sequence Number | Num | Identifier | Req | 正整数 | 受试者内唯一；保证记录唯一性并用于排序 |
| SCGRPID | Group ID | Char | Identifier | Perm | 自由文本 | 把一组相关特征串起来（如“社会经济状况”一组题）；通常不用 |
| SCSPID | Sponsor-Defined Identifier | Char | Identifier | Perm | 自由文本 | 申办方编号，IG 举例为 CRF 行号或运营数据库中的行标识 |

### 3.2 主题与分类（Topic / Grouping）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| SCTESTCD | Subject Characteristic Short Name | Char | Topic | Req | C74559（SCTESTCD），如 `MARISTAT`、`NATORIG` | 特征的短名，≤8 字符、不能以数字开头、只能字母/数字/下划线。**优先用 CT 中已有的 Submission Value**，不要自创 |
| SCTEST | Subject Characteristic | Char | Synonym Qualifier | Req | C103330（SCTEST），如 `Marital Status`、`National Origin` | 特征全名，≤40 字符；与 `SCTESTCD` 一一对应 |
| SCCAT | Category for Subject Characteristic | Char | Grouping Qualifier | Perm | `*` | 特征的大类，如 `SOCIOECONOMIC`、`DEMOGRAPHIC SUPPLEMENT`；用于把同类特征分组 |
| SCSCAT | Subcategory for Subject Characteristic | Char | Grouping Qualifier | Perm | `*` | `SCCAT` 的再细分 |

> `SCTESTCD` 和 `SSTESTCD` 是两套不同的 CT。SC 的常见术语包括婚姻状况（`MARISTAT`/`Marital Status`）、国籍来源（`NATORIG`/`National Origin`）等；具体有哪些值，**必须查项目所用 CT 版本的 `(SCTESTCD)` codelist**。CT 里没有的项，要么在 define 中说明为 sponsor-defined，要么改放 SUPPSC。

### 3.3 结果类（Result Qualifier / Variable Qualifier）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| SCORRES | Result or Finding in Original Units | Char | Result Qualifier | Exp | 自由文本，如 `UNITED STATES`、`DIVORCED` | 原始收集值，按 CRF/EDC 上实际收集的写法记录 |
| SCORRESU | Original Units | Char | Variable Qualifier | Perm | C71620（UNIT） | `SCORRES` 的单位；分类属性通常为空，数值属性（如教育年限）才用 |
| SCSTRESC | Character Result/Finding in Std Format | Char | Result Qualifier | Exp | 标准化文本，如 `USA`、`DIVORCED` | 标准化结果：把同义写法统一（`UNITED STATES`/`USA`/`U.S.A.` → `USA`） |
| SCSTRESN | Numeric Result/Finding in Standard Units | Num | Result Qualifier | Perm | 数值 | `SCSTRESC` 的数值版；只有数值型特征（如教育年限 16）才填 |
| SCSTRESU | Standard Units | Char | Variable Qualifier | Perm | C71620（UNIT），如 `YEARS` | 标准单位，配合 `SCSTRESN` |
| SCSTAT | Completion Status | Char | Record Qualifier | Perm | C66789（ND）：`NOT DONE` | 该特征未收集（受试者拒答等）；有结果时必须为空 |
| SCREASND | Reason Not Performed | Char | Record Qualifier | Perm | 自由文本，如 `SUBJECT REFUSED` | 未收集的原因，与 `SCSTAT = NOT DONE` 配套 |

> **`SCORRES` 与 `SCSTRESC` 的关系**是本域的核心。IG 的原例是 `SCORRES = UNITED STATES` → `SCSTRESC = USA`、`SCORRES = CANADA` → `SCSTRESC = CAN`、`SCORRES = JAPAN` → `SCSTRESC = JPN`：**原始值保留，标准值统一到可比较的编码**。如果直接把 `USA` 写进 `SCORRES`，就丢失了“受试者当时填的是全称还是缩写”这一层信息。

### 3.4 时间类（Timing）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| VISITNUM | Visit Number | Num | Timing | Perm | 数值；计划外可用小数 | **访视编号**：该特征是在哪次访视收集的；v3.4 明确 SC 可按访视收集。计划外访视可用小数编号 |
| VISIT | Visit Name | Char | Timing | Perm | 如 `SCREEN`、`BASELINE` | **访视名称**：`VISITNUM` 的文字描述，应与 [[TV_试验访视]]、[[SV_受试者访视]] 一致 |
| VISITDY | Planned Study Day of Visit | Num | Timing | Perm | 整数，可为负 | **计划访视研究日**：来自 TV，表示本次访视计划在第几天；不随实际收集日期变化 |
| TAETORD | Planned Order of Element within Arm | Num | Timing | Perm | 整数 | 该特征收集时所属元素在臂内的计划顺序 |
| EPOCH | Epoch | Char | Timing | Perm | C99079（EPOCH） | 收集日期所属试验阶段；一次性属性通常落在 `SCREENING` |
| SCDTC | Date/Time of Collection | Char | Timing | Perm | ISO 8601 datetime or interval | 特征收集日期/时间；虽为 Perm，实务上建议填 |
| SCDY | Study Day of Examination | Num | Timing | Perm | 整数，无 0 | `SCDTC` 相对 `RFSTDTC` 的研究日 |

> **本域 v3.4 新增变量**：`VISITNUM`、`VISIT`、`VISITDY`。三者都是 Timing / Perm，用于说明“这个特征是在哪次访视收集的”。它们不是把 SC 变成多次测量域，而是给“按访视收集的受试者特征”提供标准的访视归属；与 `SCDTC` 配合使用时，`VISITNUM`/`VISIT` 表达计划访视，`SCDTC` 表达实际收集日期。

> **易混补充**：
> - `SCTESTCD` / `SCTEST`：短名/全名，都来自 `(SCTESTCD)`/`(SCTEST)` CT；`SCTESTCD` 是 Topic，不能空。
> - `SCORRES` / `SCSTRESC` / `SCSTRESN`：原始值 → 标准文本 → 标准数值；分类属性通常只到 `SCSTRESC`。
> - `SCORRESU` / `SCSTRESU`：原始单位/标准单位，分类属性为空。
> - `SCSTAT` / `SCREASND`：未收集状态 vs 原因。
> - `SCDTC` / `SCDY`：收集日期与研究日；`SCDTC` 是 Perm，但没有它就算不出 `SCDY`。
> - `VISITNUM` / `VISIT` / `VISITDY`：实际访视编号 / 访视名称 / 计划研究日；三者的计划值应与 TV 一致。
> - `SCCAT` / `SCSCAT`：大类/子类，都是 Perm；不要用它们代替 `SCTESTCD`。

---

## 4. 关键派生规则

1. **记录何时创建**：受试者签署知情、进入筛选后，每收集到一个“非 DM 的受试者属性”就建一条记录；**一个特征一行**，同一特征不要重复建记录。
2. **先做“归属判定”**：在写 spec 前逐项过一遍——是 DM 标准变量吗（SEX/RACE/ETHNIC/AGE/COUNTRY/BRTHDTC）？是物质使用吗（→ [[SU_物质使用]]）？是病史吗（→ [[MH_病史]]）？是需要随访的状态吗（→ [[SS_受试者状态]]）？是量表吗（→ [[QS_问卷]]）？**四问都否**，才留在 SC。
3. **`SCTESTCD` / `SCTEST` 映射**：优先取 `(SCTESTCD)`/`(SCTEST)` 中已有的 Submission Value（如 `MARISTAT`/`Marital Status`、`NATORIG`/`National Origin`）。短名必须 ≤8 字符、大写、无空格。CT 中没有的项，在 define 中声明为 sponsor-defined，并在 cSDRG 说明来源。
4. **`SCORRES` 原样保留**：按 CRF/EDC 上实际收集的文字记录，不做同义合并、不翻译、不改大小写。
5. **`SCSTRESC` 标准化**：
   - 国家/国籍来源：统一为 **ISO 3166-1 Alpha-3**（`USA`、`CAN`、`JPN`、`CHN`），不是二字母、不是中文；
   - 婚姻状况：统一为 CT/项目约定的 Submission Value（`MARRIED`、`DIVORCED`、`NEVER MARRIED`、`WIDOWED` 等）；
   - 教育程度：按项目定义的等级或年限统一（如 `YEARS` 数值，或 `HIGH SCHOOL`/`COLLEGE` 等等级）。
6. **`SCSTRESN` / `SCSTRESU`**：只有数值型特征才填。例如“受教育年限”15 年 → `SCORRES = 15`、`SCSTRESC = "15"`、`SCSTRESN = 15`、`SCSTRESU = YEARS`。
7. **多选特征**：一个特征允许多个答案时（如“民族来源”可多选），**拆成多条记录**（用 `SCGRPID` 分组）或放到 [[SUPP_补充限定]]（SUPPSC）；**不要**用分号/逗号把多个值塞进一个 `SCORRES`。
8. **`SCDTC` / `SCDY`**：填写实际收集日期；`SCDY = SCDTC − RFSTDTC`，无 0；`SCDTC` 不完整则不计算 `SCDY`。
9. **`SCSTAT` / `SCREASND`**：受试者拒答、无法获得时用 `NOT DONE` + 原因；结果与状态互斥。
10. **访视变量（v3.4）**：如果该特征是在某次访视收集的，填 `VISITNUM`/`VISIT`；计划访视的 `VISITNUM`/`VISIT`/`VISITDY` 必须与 [[TV_试验访视]] 一致，并能与 [[SV_受试者访视]] 对应。计划外访视用小数 `VISITNUM`，`VISITDY` 留空。若特征没有明确访视归属，这三个变量可留空，只用 `SCDTC`。
11. **“一次性”原则**：SC 只承载“入组时收集、之后不关注变化”的属性。如果某属性在研究期间会反复评估（如体能状态 ECOG、绝经状态），应设计为 [[SS_受试者状态]]，不要在 SC 里堆多行不同日期的记录。
12. **与 DM 不重复**：`SEX`、`RACE`、`ETHNIC`、`AGE`、`COUNTRY`、`BRTHDTC` **只能出现在 DM**。需要“更细的种族/族裔子项”时，走 SUPPDM，而不是在 SC 里再建 `RACE` 记录。
13. **隐私与敏感信息**：家庭收入、宗教、性取向等敏感属性，收集与提交都要符合法规与伦理要求；SC 不因为“能放”就必须放。
14. **与 CRF 对齐**：`SCSPID` 可记录 CRF 行号，便于双向溯源；`SCCAT` 用于把“社会经济”“人口学补充”等分组，便于 define 与审阅。
15. **派生/计算属性**：如“BMI 分类”这类由其他变量算出的属性，不应作为 SC 采集记录提交；放 ADaM。

---

## 5. 与其他域的关系

- **与 [[DM_人口学]]（最重要）**：SC 与 DM 是**互补**关系，不是包含关系。DM 装固定的人群学标准变量，SC 装“DM 装不下的受试者属性”。`USUBJID` 必须一致；`SCDY` 依赖 `DM.RFSTDTC`。**绝不能把 `RACE`/`SEX`/`COUNTRY` 在 SC 里再抄一遍。**
- **与 [[SS_受试者状态]]**：SC 是“问一次”，SS 是“反复问、看变化”。婚姻状况通常进 SC；生存状态、绝经状态进 SS。两者如果都出现，说明归属判定没做清楚。
- **与 [[SV_受试者访视]] / [[TV_试验访视]]**：v3.4 的 `VISITNUM`/`VISIT`/`VISITDY` 必须与 SV/TV 对齐。SC 记录特征本身，SV 记录访视时间；不要把整次访视的信息重复写进 SC。
- **与 [[SU_物质使用]]**：吸烟、饮酒、咖啡因、药物滥用有专属域，**不要**用 `SCTESTCD = SMOKER` 之类塞进 SC。
- **与 [[MH_病史]]**：既往疾病、手术、家族史进 MH；SC 只放“属性”，不放“事件”。
- **与 [[QS_问卷]]**：成套量表（含单题量表）进 QS；SC 只放单个、无评分规则的属性。
- **与 [[VS_生命体征]] / [[LB_实验室检查]]**：身高体重、实验室指标是可测量发现，走 VS/LB，不进 SC。
- **与 [[SUPP_补充限定]]（SUPPSC）**：多选值、CT 未覆盖的原始文本、需要保留的补充说明放 SUPPSC，`RDOMAIN = SC`、`IDVAR = SCSEQ`。
- **与 [[CO_评论]]**：对某条特征的文字补充说明放 CO。
- **与 [[RELREC_记录关系]]**：一般不需要；只有要把 SC 记录与其他域的记录做非标准关联时才用。
- **与 ADaM（ADSL）**：SC 的很多特征会被 ADSL 引用（如教育程度分组）；但人群标志、派生分类只在 ADaM，不回填 SC。

---

## 6. 完整示例记录

这个例子演示 3 位受试者在筛选访视收集的“国籍来源”和“婚姻状况”：`SCORRES` 保留原始写法，`SCSTRESC` 标准化（国家统一为 ISO Alpha-3）；第 3 位受试者拒绝回答婚姻状况，用 `SCSTAT = NOT DONE`。`RFSTDTC = 2024-03-01`，收集日 `2024-02-25`，故 `SCDY = -5`。三行都由筛选访视（`VISITNUM = 1`、`VISIT = SCREEN`、`VISITDY = -7`）收集。

| STUDYID | DOMAIN | USUBJID | SCSEQ | SCTESTCD | SCTEST | SCORRES | SCSTRESC | SCSTAT | SCREASND | VISITNUM | VISIT | VISITDY | SCDTC | SCDY |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| ABC-001 | SC | ABC-001-001 | 1 | NATORIG | National Origin | UNITED STATES | USA | | | 1 | SCREEN | -7 | 2024-02-25 | -5 |
| ABC-001 | SC | ABC-001-001 | 2 | MARISTAT | Marital Status | MARRIED | MARRIED | | | 1 | SCREEN | -7 | 2024-02-25 | -5 |
| ABC-001 | SC | ABC-001-002 | 1 | NATORIG | National Origin | CANADA | CAN | | | 1 | SCREEN | -7 | 2024-02-26 | -4 |
| ABC-001 | SC | ABC-001-002 | 2 | MARISTAT | Marital Status | NEVER MARRIED | NEVER MARRIED | | | 1 | SCREEN | -7 | 2024-02-26 | -4 |
| ABC-001 | SC | ABC-001-003 | 1 | NATORIG | National Origin | JAPAN | JPN | | | 1 | SCREEN | -7 | 2024-02-27 | -3 |
| ABC-001 | SC | ABC-001-003 | 2 | MARISTAT | Marital Status | | | NOT DONE | SUBJECT REFUSED | 1 | SCREEN | -7 | 2024-02-27 | -3 |

**这个例子在演示什么**：

- 一行一个特征：每位受试者两行（国籍来源、婚姻状况），`SCSEQ` 在受试者内唯一。
- `SCORRES = UNITED STATES` → `SCSTRESC = USA`；`CANADA` → `CAN`；`JAPAN` → `JPN`。标准化只发生在 `SCSTRESC`，原始值必须保留。
- `MARRIED`、`NEVER MARRIED` 本身已是标准写法，`SCSTRESC` 与 `SCORRES` 相同。
- 第 3 位受试者的婚姻状况：`SCORRES`/`SCSTRESC` 为空、`SCSTAT = NOT DONE`、`SCREASND` 给原因——这条记录仍然存在，表达“问过、但拒答”。
- `VISITNUM = 1`、`VISIT = SCREEN`、`VISITDY = -7` 表示这些特征都是筛选访视收集的；计划值须与 TV 一致，实际访视须能在 SV 找到。
- 所有行 `SCDTC` 都有值，`SCDY` 为负数，表示在首次给药前收集。

---

## 7. 常见错误与 Pinnacle 21 常报问题

1. **把 DM 变量抄进 SC**：出现 `SCTESTCD = RACE`、`SEX`、`COUNTRY` 等记录，与 DM 重复。审阅者会质疑哪个是权威值。
2. **该进 SU 的放 SC**：吸烟史、饮酒史写成 `SCTESTCD = SMOKER`/`ALCOHOL`，应进 [[SU_物质使用]]。
3. **该进 MH 的放 SC**：把“高血压病史”“阑尾切除术”当特征记录；应进 [[MH_病史]]。
4. **该进 SS 的放 SC**：把每月随访的生存状态、绝经状态堆在 SC 里，导致同一受试者同一 `SCTESTCD` 多条不同 `SCDTC` 的记录。
5. **多选值挤在一列**：`SCORRES = "WHITE; ASIAN"` 或 `"MARRIED,DIVORCED"`；应拆记录或放 SUPPSC。
6. **`SCTESTCD` 自创且不在 CT**：如 `MSTATUS`、`NATIONALITY`（应为 `MARISTAT`、`NATORIG`）；P21 常见提示大意是“value not found in codelist”。
7. **`SCTESTCD` 超 8 字符、含空格/小写**：格式错误。
8. **`SCSTRESC` 未标准化**：国家仍写 `United States`、`U.S.`、`美国`，或婚姻状态在同一列里混用 `Single`/`NEVER MARRIED`。
9. **`SCORRES` 直接被标准值覆盖**：只留 `USA`，无法核对原始回答。
10. **`SCSTAT = NOT DONE` 却有 `SCORRES`**：状态与结果互斥；P21 常见提示大意是“Result present when --STAT = NOT DONE”。
11. **`SCSEQ` 重复**：合并多个 CRF 模块或多个中心数据时最常见。
12. **`SCDTC` 缺失或非 ISO 8601**：`2024/02/25`、`25-FEB-2024`；虽为 Perm，但缺失会让 `SCDY` 无法计算，也失去时间溯源。
13. **`SCDY` 出现 0**：`SCDTC = RFSTDTC` 时应为 1。
14. **`SCCAT` 用来代替 `SCTESTCD`**：把“婚姻状况”写进 `SCCAT` 而 `SCTESTCD` 留空或写成 `OTHER`。
15. **把变化型数据当“一次性”提交**：同一特征多次收集却不进 SS，导致 SC 的“one record per characteristic”假设被破坏。
16. **敏感信息无授权收集/提交**：收入、宗教等超范围收集，或未按法规去标识化。
17. **`SCCAT`/`SCSCAT` 滥用**：把本该由 `SCTESTCD` 表达的信息塞进 `SCCAT`。
18. **（v3.4）`VISITNUM` 与 SV/TV 不一致**：SC 写第 2 次访视，SV/TV 中该编号是别的访视，或 TV 根本没有这个编号。
19. **（v3.4）`VISIT` 与 `VISITNUM` 不匹配**：`VISITNUM = 1` 却写 `VISIT = WEEK 4`。
20. **（v3.4）给计划外访视填了 `VISITDY`**：`VISITDY` 只表示计划日，计划外访视应留空。
21. **（v3.4）用访视变量把 SC 当成 SS**：同一特征按多次访视重复提交，却不进 [[SS_受试者状态]]，破坏 SC 的结构假设。

---

## 8. v3.4 与 v3.3 差异（对照）

**v3.4 基线**：SC 在 SDTMIG v3.4（对应 SDTM v2.0）中仍是 one record per characteristic per subject，Key 为 `STUDYID, USUBJID, SCTESTCD`，共 **24 个变量**。结果变量 `SCORRES`/`SCSTRESC` 为 Exp，`SCDTC` 仍为 Perm；新增 `VISITNUM`、`VISIT`、`VISITDY` 三个 Timing 变量，使 SC 可按访视收集并标明访视归属。

| 变化 | v3.3 | v3.4 | 影响 |
|---|---|---|---|
| 新增变量 | — | `VISITNUM`、`VISIT`、`VISITDY` | SC 可按访视收集，访视归属标准化 |
| 变量数 | 21 | 24 | spec 需补三列 |
| 结构 | one record per characteristic per subject | 同左 | 无变化；访视变量不改变结构 |
| 角色/Core | — | 三新增变量均为 Timing / Perm | 可空；有访视归属时填 |
| CT | `(SCTESTCD)`/`(SCTEST)` | 同上（C74559/C103330），另 `(UNIT)` C71620、`(ND)` C66789、`(EPOCH)` C99079 | 复核 CT 版本 |
| 数据集版本 | — | Version 3.4 | define 中版本声明改为 3.4 |

**从 3.3 升级到 3.4 的动作**：

1. 变量表补 `VISITNUM`、`VISIT`、`VISITDY`，放在 `SCDY` 之前的 Timing 区；
2. 对“按访视收集”的特征，补填访视变量，并核对与 [[TV_试验访视]]、[[SV_受试者访视]] 一致；
3. 复核 `(SCTESTCD)`/`(SCTEST)` 与 CT 版本，确认 sponsor-defined 术语说明仍成立；
4. 确认没有把“反复评估”的特征留在 SC 而应迁往 [[SS_受试者状态]]。

全项目级变化（新增 GF/CP/BE/BS/RELSPEC、MO 退役、SV 扩展、IS 修订等）见 [[10_版本差异_v3.3与v3.4]]。

---

## 相关笔记

- [[00_SDTM教程总索引]]
- [[03_域的分类与数据集结构]]
- [[04_变量角色与Core属性]]
- [[05_变量命名与派生规则]]
- [[06_日期时间与ISO8601]]
- [[07_受控术语与编码]]
- [[DM_人口学]]
- [[SS_受试者状态]]
- [[SU_物质使用]]
- [[MH_病史]]
- [[QS_问卷]]
- [[VS_生命体征]]
- [[LB_实验室检查]]
- [[SV_受试者访视]]
- [[TV_试验访视]]
- [[SUPP_补充限定]]
- [[RELREC_记录关系]]
- [[CO_评论]]
- [[09_DefineXML与Pinnacle21]]
- [[10_版本差异_v3.3与v3.4]]
