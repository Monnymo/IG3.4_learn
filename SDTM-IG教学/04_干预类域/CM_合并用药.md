---
title: CM 合并用药（Concomitant and Prior Medications）
tags:
  - SDTM
  - SDTMIG34
  - 干预类
  - CM
category: 干预类域
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
related:
  - "[[00_SDTM教程总索引]]"
  - "[[DM_人口学]]"
  - "[[EX_暴露]]"
  - "[[EC_按收集方式记录的暴露]]"
  - "[[PR_操作与程序]]"
  - "[[AG_操作剂]]"
  - "[[SUPP_补充限定]]"
  - "[[RELREC_记录关系]]"
created: 2026-12-06
---

# CM 合并用药（Concomitant and Prior Medications）

> 一句话：CM 装的是**受试者在研究期间（或入组前）使用的、非方案规定试验药**的药物与治疗，一句 CRF 上的“还用了什么药”最终都落到这里。
>
> 读者定位：零基础。读完能看懂 CM 的 spec、能判断一条用药该进 CM 还是 EX、能区分“既往用药”与“合并用药”、能处理预指定用药清单和“未用药”的记录。
> 版本：SDTMIG v3.4（对应 SDTM v2.0）。

分类：干预类域 ｜ 总索引：[[00_SDTM教程总索引]] ｜ 相关：[[EX_暴露]]、[[EC_按收集方式记录的暴露]]、[[PR_操作与程序]]、[[AG_操作剂]]、[[SU_物质使用]]

---

## 1. 用途与适用场景

CM（Concomitant and Prior Medications）是 **Interventions（干预类）** 域。它回答的问题是：**“除了方案规定的试验药，这个受试者还吃了、用了、抹了什么？”** 这些药物可能是入组前就在吃的（既往用药，prior），也可能是入组后为了处理某个不良事件、某个伴随疾病而新加的（合并用药，concomitant）。

**什么时候用 CM：**

- 受试者在研究期间服用的任何**非试验药**处方药、非处方药、中成药、外用药、吸入剂、注射剂、疫苗、滴眼液等。
- 入组前已经在用、并且延续到研究期的既往用药（如高血压患者的降压药）。
- 入组前曾用、研究开始时已停用的既往用药（如果方案要求收集“既往用药史”）。
- 为治疗不良事件（AE）而加用的药物——这类药物通常还要和 AE 做关联（见第 5 节）。
- 方案要求按**预指定清单（checklist）** 逐项询问“是否用过某类药”的，也用 CM 表达“用过 / 没用过 / 没问到”。

**什么时候不用 CM（这是最容易错的地方）：**

- **方案规定的试验用药**（investigational product、对照药、安慰剂）不进 CM，进 [[EX_暴露]]（必要时另有 [[EC_按收集方式记录的暴露]] 记录原始给药）。判断标准不是“是不是药”，而是“是不是方案规定要研究的那个治疗”。
- 作为**操作/检查的一部分**给受试者的制剂（如支气管激发试验的过敏原、影像检查的造影剂、肺功能检查前的支气管扩张剂）不进 CM，进 [[AG_操作剂]]。
- **烟、酒、咖啡因**等物质使用不进 CM，进 [[SU_物质使用]]。
- **餐食、营养品**不进 CM，进 [[ML_餐食]]；但“用来治疗低血糖的食物/饮料”按 IG 属于 CM（见第 5 节边界）。
- 手术、操作本身不是“药”，进 [[PR_操作与程序]]。
- 药物**发放/回收/清点**（发了几片、退回几片）不进 CM，进药物计数域（DA，属于 Findings，不在本篇展开）。

> **零基础提示：CM 和 EX 到底怎么分？**
> 一句话：**方案让你研究的那颗药 = EX；除此之外你吃的药 = CM。**
> 所以同一个成分可能两边都出现：比如试验药是“阿司匹林 100 mg”，受试者又因为头痛自己吃了“阿司匹林 500 mg”，那么 100 mg 那条进 EX，500 mg 那条进 CM。分域看的是“用药的角色/来源”，不是“药名”。

---

## 2. 数据集结构

| 项目 | 内容 |
|---|---|
| 所属类别 | Interventions（干预类域） |
| 标准版本 | SDTMIG v3.4（对应 SDTM v2.0） |
| 数据集文件 | `cm.xpt` |
| 数据集 Label | Concomitant/Prior Medications |
| 结构（one record per …） | **One record per recorded intervention occurrence or constant-dosing interval per subject**（每个受试者、每次记录的用药事件或每个恒定剂量区间一行） |
| Key 变量 | `STUDYID, USUBJID, CMTRT, CMSTDTC` |
| 是否有 `--SEQ` | **有**，即 `CMSEQ`，Req |
| 典型记录量级 | 每个受试者数条到数十条；肿瘤/老年/慢病研究可上百条 |
| 排序 | 通常按 `USUBJID, CMSEQ`；`CMSEQ` 建议按时间顺序递增 |
| 变量前缀 | `CM` |

**“one record per” 怎么理解**：CM 不是“一条 CRF 行 = 一条记录”这么机械。IG 明确说，CM 的**结构化粒度由申办方定义**，只要满足审阅和分析需求即可。常见三种做法：

1. **每次用药事件一行**：同一种药今天吃一次、明天吃一次，各一行（`CMDOSFRQ = ONCE`）。
2. **每个恒定剂量区间一行**：同一种药、同一剂量、同一频次连续吃一段，合成一行（`CMSTDTC`~`CMENDTC`）。
3. **汇总成一行**：把某种药在整个研究期的使用压成一行，剂量写范围或最高剂量，频次写 `PRN`。

IG 的示例正好演示了这三种：受试者 ABC-0001 把每次阿司匹林使用单独记（6 行，`ONCE`）；ABC-0002 按“每天一次/每天两次”的剂量区间记（3 行）；ABC-0003 压成一行，`CMDOSFRQ = PRN`。

**什么进什么不进（一句话判断）**：

- 进：非试验药的任何“用了什么、什么时候用、用了多少、为什么用”。
- 不进：试验药（→EX/EC）、检查用制剂（→AG）、烟酒咖啡（→SU）、饭菜（→ML）、发药回收（→DA）。

---

## 3. 变量逐个说明

按源表顺序列出**全部 41 个变量**，`Perm` 变量一个也不省。本域 v3.4 无新增变量；角色调整见第 8 节。CM 的 Core 属性非常“宽松”——除 4 个标识 + 主题变量 `CMTRT` 外，几乎全是 `Perm`，这意味着“收集了就必须建列，没收集可以不出列”，但一旦建列，空着也要合规。

### 3.1 标识类（Identifier）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| STUDYID | Study Identifier | Char | Identifier | Req | 研究编号 | 全研究统一，所有域一致 |
| DOMAIN | Domain Abbreviation | Char | Identifier | Req | 固定值 `CM` | 本域缩写，每行都填 `CM` |
| USUBJID | Unique Subject Identifier | Char | Identifier | Req | 全研究唯一 | 与 DM 完全一致，跨域连接键 |
| CMSEQ | Sequence Number | Num | Identifier | Req | 任意有效数字 | 受试者内唯一序号，常按时间排序 |
| CMGRPID | Group ID | Char | Identifier | Perm | 自由文本 | 把同一方案/同一组用药绑在一起；**只在受试者内有效**，不同受试者同值不代表有关 |
| CMSPID | Sponsor-Defined Identifier | Char | Identifier | Perm | 自由文本 | 申办方自定义引用号，如 CRF 行号、操作库记录号 |

### 3.2 主题与名称类（Topic / Synonym Qualifier）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| CMTRT | Reported Name of Drug, Med, or Therapy | Char | Topic | Req | 自由文本 | **CRF 上原样的药名**；只能写药名，不能写剂量/剂型，如应写 `ASPIRIN` 而非 `ASPIRIN 100MG TABLET` |
| CMMODIFY | Modified Reported Name | Char | Synonym Qualifier | Perm | 自由文本 | 为编码方便而改写后的药名（如统一拼写、去掉商品名） |
| CMDECOD | Standardized Medication Name | Char | Synonym Qualifier | Perm | 词典（如 WHO Drug） | 词典标准名；词典无对应值时留空；须在 define 声明词典名与版本 |

### 3.3 分类与“是否预指定”类（Grouping / Variable / Record Qualifier）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| CMCAT | Category for Medication | Char | Grouping Qualifier | Perm | 自由文本，如 `PRIOR`、`CONCOMITANT`、`ANTI-CANCER MEDICATION` | 用药大类；**既往 vs 合并**常放这里 |
| CMSCAT | Subcategory for Medication | Char | Grouping Qualifier | Perm | 自由文本，如 `CHEMOTHERAPY`、`HORMONAL THERAPY` | 大类下的细分 |
| CMPRESP | CM Pre-specified | Char | Variable Qualifier | Perm | `(NY)`：`Y` 或空 | 该药是否属于 CRF 预指定清单中的项 |
| CMOCCUR | CM Occurrence | Char | Record Qualifier | Perm | `(NY)`：`Y` / `N` | 预指定药**是否真的用了**；非预指定药必须为空 |
| CMSTAT | Completion Status | Char | Record Qualifier | Perm | `(ND)`：`NOT DONE` 或空 | 预指定问题**没回答**时用 `NOT DONE` |
| CMREASND | Reason Medication Not Collected | Char | Record Qualifier | Perm | 自由文本 | 与 `CMSTAT=NOT DONE` 配套，说明为什么没答 |
| CMINDC | Indication | Char | Record Qualifier | Perm | 自由文本，如 `NAUSEA`、`HYPERTENSION` | **为什么用这个药**（适应症/指征）；是区分既往/合并与关联 AE 的关键 |
| CMCLAS | Medication Class | Char | Variable Qualifier | Perm | 自由文本/编码 | 药物类别；编码到单一类别时填；多类别见第 4 节 |
| CMCLASCD | Medication Class Code | Char | Variable Qualifier | Perm | 编码 | `CMCLAS` 对应的类别代码 |

> `CMPRESP`/`CMOCCUR`/`CMSTAT`/`CMREASND` 是“预指定清单”四件套，逻辑要成组理解：**问了没有（PRESP）→ 用没用（OCCUR）→ 有没有答（STAT/REASND）**。

### 3.4 剂量类（Record / Variable Qualifier）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| CMDOSE | Dose per Administration | Num | Record Qualifier | Perm | 数值 | **每次给药量**；与 `CMDOSTXT` 互斥 |
| CMDOSTXT | Dose Description | Char | Record Qualifier | Perm | 自由文本，如 `200-400`、`15-20` | 非数值/范围剂量；与 `CMDOSE` 互斥 |
| CMDOSU | Dose Units | Char | Variable Qualifier | Perm | `(UNIT)`：如 `mg`、`ng`、`mg/kg` | `CMDOSE`/`CMDOSTOT`/`CMDOSTXT` 的单位 |
| CMDOSFRM | Dose Form | Char | Variable Qualifier | Perm | `(FRM)`：如 `TABLET`、`LOTION` | 剂型 |
| CMDOSFRQ | Dosing Frequency per Interval | Char | Record Qualifier | Perm | `(FREQ)`：如 `BID`、`Q12H`、`PRN`、`ONCE` | 给药频次 |
| CMDOSTOT | Total Daily Dose | Num | Record Qualifier | Perm | 数值 | 按“每日总剂量”收集时用，单位同 `CMDOSU` |
| CMDOSRGM | Intended Dose Regimen | Char | Record Qualifier | Perm | 自由文本，如 `TWO WEEKS ON, TWO WEEKS OFF` | 计划给药方案文字描述 |
| CMROUTE | Route of Administration | Char | Record Qualifier | Perm | `(ROUTE)`：如 `ORAL`、`INTRAVENOUS` | 给药途径 |
| CMADJ | Reason for Dose Adjustment | Char | Record Qualifier | Perm | 自由文本，如 `ADVERSE EVENT`、`INSUFFICIENT RESPONSE` | 为什么调整剂量 |
| CMRSDISC | Reason the Intervention Was Discontinued | Char | Record Qualifier | Perm | 自由文本，如 `TOXICITY/INTOLERANCE` | 停药原因；多行记录时**只填在时间上最后一行的记录** |

### 3.5 时间类（Timing）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| TAETORD | Planned Order of Element within Arm | Num | Timing | Perm | 整数 | 用药开始所在元素的计划顺序；入组前开始的药为空 |
| EPOCH | Epoch | Char | Timing | Perm | `(EPOCH)` | 用药开始时间所属的试验阶段；入组前开始的药为空 |
| CMSTDTC | Start Date/Time of Medication | Char | Timing | Perm | ISO 8601 | 用药开始日期时间 |
| CMENDTC | End Date/Time of Medication | Char | Timing | Perm | ISO 8601 | 用药结束日期时间；未知/仍在用可空 |
| CMSTDY | Study Day of Start of Medication | Num | Timing | Perm | 整数，无 0 | 相对 `RFSTDTC` 的研究日 |
| CMENDY | Study Day of End of Medication | Num | Timing | Perm | 整数，无 0 | 相对 `RFSTDTC` 的研究日 |
| CMDUR | Duration | Char | Timing | Perm | ISO 8601 duration | CRF 直接收集的疗程；不要用起止日期去算 |
| CMSTRF | Start Relative to Reference Period | Char | Timing | Perm | `(STENRF)` | 开始相对研究参考期（`RFSTDTC`~`RFENDTC`）的前后关系 |
| CMENRF | End Relative to Reference Period | Char | Timing | Perm | `(STENRF)` | 结束相对研究参考期的前后关系，如 `ONGOING` |
| CMSTRTPT | Start Relative to Reference Time Point | Char | Timing | Perm | `(STENRF)` | 开始相对**某个参照时点**（由 `CMSTTPT` 定义）的前后 |
| CMSTTPT | Start Reference Time Point | Char | Timing | Perm | ISO 8601 或文字，如 `VISIT 1` | 上述参照时点 |
| CMENRTPT | End Relative to Reference Time Point | Char | Timing | Perm | `(STENRF)` | 结束相对某个参照时点（由 `CMENTPT` 定义）的前后 |
| CMENTPT | End Reference Time Point | Char | Timing | Perm | ISO 8601 或文字 | 上述参照时点 |

### 3.6 表格后补充：最易混的几组变量

- **`CMTRT` vs `CMMODIFY` vs `CMDECOD`**：`CMTRT` 是 CRF 原样，`CMMODIFY` 是“为了编码而人工改写”，`CMDECOD` 是词典返回的标准名。三者不是“越往后越准”，而是**来源不同**。若 CRF 原样已经可直接编码，`CMMODIFY` 可空。
- **`CMDOSE` vs `CMDOSTXT` vs `CMDOSTOT`**：`CMDOSE` 是“每次量”，`CMDOSTXT` 是“总量/范围写成文字”，`CMDOSTOT` 是“每日总量”。前者与第二种**互斥**；`CMDOSTOT` 与 `CMDOSE` 可并存但含义不同。
- **`CMSTDTC`/`CMENDTC` vs `CMSTRF`/`CMENRF` vs `CMSTRTPT`/`CMSTTPT`**：第一组是绝对日期；第二组是相对**研究参考期**；第三组是相对**任意参照时点**。别把“入组前”硬塞进日期，能拿到 `PRIOR` 这类信息时应翻译成 `CMSTRF`/`CMENRF`。
- **`CMCAT` vs `CMCLAS`**：`CMCAT` 是申办方/CRF 自定的业务分类（`PRIOR`/`CONCOMITANT`），`CMCLAS` 是编码词典给的药理类别。两者不应互相替代。
- **`CMINDC` vs `CMREASND`**：`CMINDC` 是“为什么用这个药”（适应症），`CMREASND` 是“为什么没收集到这条用药信息”。

---

## 4. 关键派生规则

1. **记录何时创建**：只要收集到“受试者使用了某个非试验药/治疗”的信息，就建一条 CM。若方案用预指定清单且受试者“没用”，也要建一条 `CMOCCUR = N` 的记录（否则“没用”这个阴性结果会丢）。若问题根本没答，建 `CMSTAT = NOT DONE` 的记录。
2. **`CMTRT` 只放药名**：必须把剂量、剂型、频次拆到 `CMDOSE`/`CMDOSU`/`CMDOSFRM`/`CMDOSFRQ`。`ASPIRIN 100MG TABLET` 是典型错误，应拆成 `CMTRT=ASPIRIN`、`CMDOSE=100`、`CMDOSU=mg`、`CMDOSFRM=TABLET`。
3. **既往 vs 合并的判断**：IG 不强制用某个变量，但项目常用两种做法——(a) 用 `CMCAT = PRIOR` / `CONCOMITANT`；(b) 用 `CMINDC` + 起始日期相对 `RFSTDTC`。**推荐以“起始日期 vs `RFSTDTC`”为主证据**：`CMSTDTC < RFSTDTC` 且研究期仍在用 → 既往延续；`CMSTDTC >= RFSTDTC` → 研究期新用。若日期缺失，再用 `CMSTRF`=`BEFORE` 等相对信息兜底。
4. **编码（`CMDECOD`）**：用 WHO Drug 等标准词典对 `CMTRT`/`CMMODIFY` 编码；词典名与版本必须写进 define 的 external codelist。词典查不到对应项时 `CMDECOD` 留空，**不要自己编一个标准名**。
5. **多类别编码**：若一个药编码到多个 `CMCLAS`，按 IG 4.2.8.3“非结果限定变量的多值”处理（拆成多行或使用 SUPP），或干脆不填 `CMCLAS`。不要在一格里用分号堆多个类别。
6. **预指定清单四件套**：`CMPRESP = Y` 表示该药在清单里；`CMOCCUR = Y/N` 表示用/没用；`CMOCCUR` 为空且确实问过但没答时，`CMSTAT = NOT DONE` 并用 `CMREASND` 写原因。**非预指定药 `CMOCCUR` 必须为空**。
7. **日期与部分日期**：`CMSTDTC`/`CMENDTC` 用 ISO 8601；只知道年月就写 `2024-03`，**不要补成 `2024-03-01`**。`CMENDTC` 缺失（仍在用/未知）时，用 `CMENRF = ONGOING` 表达“仍在用”。
8. **研究日 `CMSTDY`/`CMENDY`**：用 `CMSTDTC - RFSTDTC` 计算，**没有 0**（给药当天为 1，前一天为 -1）。日期不完整或 `RFSTDTC` 缺失时不计算。
9. **`CMRSDISC` 只填最后一行**：一种药如果被拆成多个恒定剂量区间，停药原因只写在时间上最后那条记录上，前面几条留空。
10. **相对时点表达“长期用药”**：如受试者用避孕药多年且仍在用，`CMSTDTC` 填已知起始（可部分日期），`CMENDTC` 留空，同时 `CMENTPT = 评估日期`、`CMENRTPT = ONGOING`。
11. **`CMSEQ` 唯一且按时间**：同一受试者内 `CMSEQ` 不重复；建议按 `CMSTDTC` 升序赋值，便于审阅。
12. **`CMGRPID` 仅受试者内有效**：不同受试者用了同一个 `CMGRPID` 值只是巧合，不能据此跨受试者合并。

---

## 5. 与其他域的关系

- **与 [[DM_人口学]]**：`USUBJID` 必须能在 DM 找到；`CMSTDY`/`CMENDY` 以 `DM.RFSTDTC` 为基准；`CMCAT` 中“既往/合并”的判断依赖 `RFSTDTC`。
- **与 [[EX_暴露]]**：**最重要的边界**。EX 是方案规定的试验治疗；CM 是其他所有用药。判断口诀：“方案让我研究的那颗药 → EX；其余 → CM”。若某药既是试验药又被受试者额外使用，需分两条记录、分属两域。
- **与 [[EC_按收集方式记录的暴露]]**：EC 记录试验治疗的原始给药（如片数、mL）；CM 不记录试验治疗，两者不重叠。
- **与 [[AG_操作剂]]**：检查/操作中给的制剂（造影剂、支气管扩张剂、麻醉剂、过敏原）→ AG；为治疗目的给的同一成分 → CM。IG 的支气管扩张剂例子特别典型：**检查前 4 小时内是否用过短效支气管扩张剂**记 CM（治疗目的），**检查中给的沙丁胺醇**记 AG。
- **与 [[PR_操作与程序]]**：手术/操作本身 → PR；操作中用的药 → AG 或 CM。若操作导致用药，两者可通过 `--LNKID`/`RELREC` 关联。
- **与 [[SU_物质使用]]**：烟、酒、咖啡因 → SU；不要因为“也是摄入物”就塞进 CM。
- **与 [[ML_餐食]]**：普通餐食/营养品 → ML；但**用来治疗低血糖的食物/饮料**按 IG 属于 CM。
- **与 [[AE_不良事件]]**：为治疗 AE 而加的 CM，常需通过 `RELREC` 或分析层关联到具体 AE；`CMINDC` 可写 AE 的名称。SDTM 层不强制一一对应，但审阅者会看“这个药是不是为了那个 AE”。
- **与 [[SUPP_补充限定]]（SUPPCM）**：标准变量放不下的非标信息（如“药物是否自费”“服药依从性细节”）放 SUPPCM，不要擅自加列。
- **与 [[RELREC_记录关系]]**：CM 与 AE、CM 与 PR 等需要明确记录级关系时用 RELREC；仅在分析层关联、SDTM 无明确关系时可不建。

---

## 6. 完整示例记录

下面演示同一个受试者 `ABC-001-001` 的 6 条 CM，覆盖：研究期新用的合并用药、入组前就在用的既往用药、带适应症的用药、预指定清单“没用”、预指定清单“没答”、以及一次 PRN 用药。

| STUDYID | DOMAIN | USUBJID | CMSEQ | CMTRT | CMCAT | CMPRESP | CMOCCUR | CMSTAT | CMREASND | CMINDC | CMDOSE | CMDOSU | CMDOSFRM | CMDOSFRQ | CMROUTE | CMSTDTC | CMENDTC | CMSTDY | CMENDY |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| ABC-001 | CM | ABC-001-001 | 1 | METFORMIN | PRIOR | | | | | DIABETES MELLITUS | 500 | mg | TABLET | BID | ORAL | 2023-11-01 | | -121 | |
| ABC-001 | CM | ABC-001-001 | 2 | PARACETAMOL | CONCOMITANT | | | | | HEADACHE | 500 | mg | TABLET | PRN | ORAL | 2024-03-05 | 2024-03-07 | 5 | 7 |
| ABC-001 | CM | ABC-001-001 | 3 | OMEPRAZOLE | CONCOMITANT | | | | | GASTRIC PROTECTION | 20 | mg | CAPSULE | QD | ORAL | 2024-03-01 | 2024-04-30 | 1 | 61 |
| ABC-001 | CM | ABC-001-001 | 4 | ZOLOFT | CONCOMITANT | Y | N | | | | | | | | | | | | |
| ABC-001 | CM | ABC-001-001 | 5 | PROZAC | CONCOMITANT | Y | | NOT DONE | Subject declined to answer | | | | | | | | | | |
| ABC-001 | CM | ABC-001-001 | 6 | IBUPROFEN | CONCOMITANT | | | | | BACK PAIN | 400 | mg | TABLET | PRN | ORAL | 2024-04-10 | 2024-04-12 | 41 | 43 |

**这个例子在演示什么：**

- 行 1：入组前就在用的降压/降糖类既往用药，`CMCAT = PRIOR`，`CMSTDTC` 早于 `RFSTDTC`（`CMSTDY = -121`），`CMENDTC` 空表示仍在用。
- 行 2：研究期因头痛新用的对乙酰氨基酚，`CMCAT = CONCOMITANT`，起止日期都在研究期内，`CMDOSFRQ = PRN`。
- 行 3：为胃黏膜保护而用的奥美拉唑，`CMINDC` 写明指征，是“合并用药”的典型。
- 行 4：预指定清单里的舍曲林，问过（`CMPRESP = Y`），受试者说没用（`CMOCCUR = N`），所以不填剂量与日期。
- 行 5：预指定清单里的氟西汀，问过（`CMPRESP = Y`），但受试者拒答，`CMOCCUR` 空、`CMSTAT = NOT DONE`、`CMREASND` 写原因。
- 行 6：因背痛临时用的布洛芬，剂量与日期齐全，可用来说明“同一受试者多条记录时 `CMSEQ` 按时间递增”。

配套的 SUPPCM（若要把“是否自费”这类信息挂在行 6 上）：

| RDOMAIN | USUBJID | IDVAR | IDVARVAL | QNAM | QLABEL | QVAL | QORIG |
|---|---|---|---|---|---|---|---|
| CM | ABC-001-001 | CMSEQ | 6 | CMSELFPAY | Self-pay Flag | Y | CRF |

---

## 7. 常见错误与 Pinnacle 21 常报问题

1. **`CMTRT` 里塞了剂量/剂型**：写成 `ASPIRIN 100MG TABLET`，导致编码失败、`CMDECOD` 为空。应拆成 `CMTRT` + `CMDOSE`/`CMDOSU`/`CMDOSFRM`。
2. **`CMTRT` 为空**：`CMTRT` 是 Req，P21 常见提示大意是“Required variable CMTRT is missing”。
3. **试验药混进 CM**：把方案规定的试验用药也记到 CM，造成与 EX 重复。审阅者会问“为什么同一颗药两个域都有”。
4. **`CMDOSE` 与 `CMDOSTXT` 同时有值**：两者互斥，P21 常见提示大意是“CMDOSE and CMDOSTXT should not both be populated”。
5. **`CMOCCUR` 用在非预指定药上**：非预指定药 `CMOCCUR` 必须为空；有值会被质疑“凭什么说它‘没发生’”。
6. **`CMSTAT = NOT DONE` 但 `CMOCCUR` 也填了 Y/N**：逻辑冲突。回答缺失时 `CMOCCUR` 应为空、`CMSTAT = NOT DONE`。
7. **`CMSTAT` 填了 `NOT DONE` 却没 `CMREASND`**：原因缺失，审阅者无法判断是漏填还是拒答。
8. **日期非 ISO 8601**：`CMSTDTC = 2024/03/05` 或 `05-MAR-2024`；或把部分日期强行补成 `2024-03-01`。
9. **`CMENDTC` 早于 `CMSTDTC`**：P21 常见提示大意是“CMENDTC is before CMSTDTC”。
10. **`CMSTDY`/`CMENDY` 算错或出现 0**：给药当天应为 1；日期不完整时不应计算。
11. **`CMSEQ` 重复**：同一 `USUBJID` 内 `CMSEQ` 不唯一，P21 常见提示大意是“CMSEQ is not unique within subject”。
12. **`CMDECOD` 有值但 define 没声明词典**：编码不可追溯。必须在 define 的 external codelist 写清词典名与版本。
13. **`CMCAT` 与 `CMCLAS` 混用**：把 `PRIOR` 写进 `CMCLAS`，或把药理类别写进 `CMCAT`，语义错位。
14. **多类别硬塞一格**：`CMCLAS = "NSAID; ANALGESIC"`，不符合单值变量要求。
15. **`CMRSDISC` 填在每一行**：多区间记录时应只填最后一行。
16. **`USUBJID` 与 DM 不一致**：CM 中出现 DM 没有的受试者编号，P21 常见提示大意是“USUBJID not found in DM”。

---

## 8. v3.4 与 v3.3 差异（对照）

**v3.4 基线**：CM 在 SDTMIG v3.4（对应 SDTM v2.0）中仍属 Interventions 域，结构为 one record per recorded intervention occurrence or constant-dosing interval per subject，共 41 个变量；Key 为 `STUDYID, USUBJID, CMTRT, CMSTDTC`。

| 变化 | v3.3 | v3.4 | 影响 |
|---|---|---|---|
| 变量集 | 41 | 41 | 无增删 |
| 角色 | `CMDOSFRQ`、`CMDOSRGM` 为 Variable Qualifier | 均为 Record Qualifier | 角色分类修正，变量含义不变 |
| ROUTE 角色 | 元数据曾标为 Variable Qualifier | 按 v3.4 勘误为 Record Qualifier | 以 Record Qualifier 提交 |
| 结构/CT | 同一结构 | 结构、Key 不变；CT 版本随 IG 升级 | 需按 3.4 CT 与 define 声明 |

**从 3.3 升级到 3.4 的动作**：define 声明 `SDTMIGVER = 3.4`、`SDTMVER = 2.0`；将 `CMDOSFRQ`、`CMDOSRGM`、`CMROUTE` 的 Role 改为 Record Qualifier；复核 `CMDECOD` 词典版本以及 `(UNIT)`/`(FREQ)`/`(ROUTE)` 的 CT 版本；结构与 Key 无需重构。

---

## 相关笔记

- [[00_SDTM教程总索引]]
- [[03_域的分类与数据集结构]]
- [[04_变量角色与Core属性]]
- [[05_变量命名与派生规则]]
- [[06_日期时间与ISO8601]]
- [[07_受控术语与编码]]
- [[DM_人口学]]
- [[EX_暴露]]
- [[EC_按收集方式记录的暴露]]
- [[PR_操作与程序]]
- [[AG_操作剂]]
- [[SU_物质使用]]
- [[ML_餐食]]
- [[AE_不良事件]]
- [[SUPP_补充限定]]
- [[RELREC_记录关系]]
- [[09_DefineXML与Pinnacle21]]
- [[10_版本差异_v3.3与v3.4]]
