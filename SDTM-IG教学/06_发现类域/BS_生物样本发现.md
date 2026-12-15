---
title: BS 生物样本发现（Biospecimen Findings）
tags:
  - SDTM
  - SDTMIG34
  - 发现类
  - BS
  - 生物样本
category: 发现类域
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
related:
  - "[[00_SDTM教程总索引]]"
  - "[[BE_生物样本事件]]"
  - "[[RELSPEC_相关样本_v3.4]]"
  - "[[GF_基因组学发现]]"
  - "[[CP_细胞表型发现]]"
  - "[[DM_人口学]]"
  - "[[LB_实验室检查]]"
  - "[[SUPP_补充限定]]"
  - "[[RELREC_记录关系]]"
created: 2026-12-06
---

# BS 生物样本发现（Biospecimen Findings）

> 一句话：BS 记录“**样本本身被量出来是什么样**”——体积、细胞数、活率、溶血程度、DNA/RNA 浓度、纯度、完整性，一个样本、一个检测项目、一次测量一行；它不是受试者的临床化验结果，也不是基因组或细胞表型结果。
>
> 读者定位：零基础。读完能看懂 BS 的 spec，能分清 BS 与 LB/GF/CP/BE 的边界，能正确填写“原值 / 标准字符值 / 标准数值”三件套，能用 `BSREFID` 把样本、事件、发现和家谱串起来，并知道 v3.4 项目为什么终于可以正式提交 `bs.xpt`。

分类：发现类域 ｜ 总索引：[[00_SDTM教程总索引]] ｜ 相关：[[BE_生物样本事件]]、[[RELSPEC_相关样本_v3.4]]、[[GF_基因组学发现]]、[[CP_细胞表型发现]]、[[DM_人口学]]、[[LB_实验室检查]]、[[SUPP_补充限定]]、[[RELREC_记录关系]]

---

## 1. 用途与边界

BS（Biospecimen Findings）属于 **Findings（发现类）** 域。它的测量对象不是受试者，而是**生物样本**。同样一份血浆，受试者的 ALT 是 LB，血浆是否溶血是 BS；同样一份 DNA，受试者有没有某个突变是 GF，DNA 浓度和纯度是 BS。BS 回答的是“这件样本够不够好、够不够用、是什么状态”，而不是“受试者得了什么病”。

BS 常见的测量内容包括：

1. **样本数量/体积**：全血采集量、血浆体积、组织重量、细胞悬液体积。
2. **样本质量/完整性**：溶血（hemolysis）、黄疸（icterus）、脂血（lipemia）、DNA/RNA 完整性（如 RIN、DIN）、片段大小分布。
3. **细胞学指标**：细胞总数、活细胞比例/活率、PBMC 回收率。
4. **浓度与纯度**：DNA/RNA 浓度、A260/A280、A260/A230、蛋白残留。
5. **适用性/处理状态**：样本是否可用于后续检测、是否冻融过、是否有凝块、是否被污染。
6. **样本固有属性**：样本类型、解剖来源区域、样本状况。

**什么时候用 BS：**

- 生物样本库或中心实验室需要对样本做质量评估（QC）；
- 基因组学、细胞表型、生物标志物检测前，需要记录样本的浓度、纯度、完整性、活率等前置指标；
- 项目要解释“为什么某样本没有进入下游检测”或“为什么检测失败”；
- 方案要求记录样本体积、采集量、组织重量等样本层面的测量；
- 需要与 BE、RELSPEC、GF、CP、LB 联合，形成“样本事件—样本质量—样本检测结果”的证据链。

**什么时候不用 BS / 不能用 BS：**

- **受试者的临床实验室检查**：血常规、生化、尿常规、凝血等进 [[LB_实验室检查]]。例如 ALT、肌酐、白细胞计数是 LB，不是 BS。
- **基因组学发现**：变异、拷贝数、表达、编辑等进 [[GF_基因组学发现]]。DNA 浓度是 BS，EGFR 突变是 GF。
- **细胞表型发现**：免疫表型、标志物表达、细胞谱系、功能实验进 [[CP_细胞表型发现]]。细胞活率可以是 BS，CD4+/CD8+ 比例是 CP。
- **微生物学与药敏**：培养、鉴定、药敏进 [[MB_微生物学样本]]、[[MS_微生物药敏]]。
- **样本生命周期事件**：采集、离心、分装、冻存、运输、销毁进 [[BE_生物样本事件]]。BE 记录“做了什么”，BS 记录“测出来是什么”。
- **样本与样本的父子/等分/混合关系**：进 [[RELSPEC_相关样本_v3.4]]。BS 不记录“这管血浆从哪管全血来”。
- **受试者的临床事件**：AE/CE/MH/DS 等，与 BS 无关；不要因为“样本质量差导致受试者重新采血”就把受试者的事件写进 BS。

### 1.1 四个域的分工：BE、BS、GF、CP

| 域 | 测量/记录对象 | 回答的问题 | 例子 |
|---|---|---|---|
| BE | 样本的**事件** | 样本经历了什么 | 采集、离心、分装、冻存、运输、销毁 |
| **BS** | 样本的**属性/质量** | 样本本身是什么状态、够不够用 | 体积 4.5 mL、溶血轻度、DNA 浓度 55 ng/μL、A260/280 = 1.85 |
| GF | 样本的**基因组发现** | 样本里有什么基因变异/表达 | EGFR L858R、BRCA1 致病突变、RNA 表达量 |
| CP | 样本的**细胞表型发现** | 细胞是什么类型、表达什么标志物 | CD4+ T 细胞 12%、PD-L1 阳性率 30% |

> **零基础提示：BS 是样本的“体检报告”，不是受试者的“化验单”。**
> 拿到一份血浆，先问“我测的是谁”。测的是受试者的血糖、肝功能，去 LB；测的是这管血浆有没有溶血、体积多少，来 BS；测的是这管血浆里的病毒 DNA 序列，去 GF；测的是这管血浆里的免疫细胞比例，去 CP。样本是“载体”，BS 只关心载体本身的状态；载体里装的东西（基因、细胞、临床指标）各有专属域。

### 1.2 写 BS 之前先问四个问题

1. **测的是样本本身，还是样本里的生物学对象？** 样本本身的状态进 BS；基因/细胞/临床指标进 GF/CP/LB。
2. **这是“测量结果”，还是“发生的事件”？** 结果进 BS；采集、处理、运输等动作进 BE。
3. **这件样本的唯一标识是什么？** 用 `BSREFID` 指向样本，且必须与 BE 的 `BEREFID`、RELSPEC 的 `REFID` 一致。
4. **结果的原始单位、标准单位、标准数值分别是什么？** 三件套要一次想清楚，不能只填原值。

这四个问题能挡住 BS 最常见的三类错误：把临床化验写进 BS、把事件写进 BS、只填原值不填标准值。

---

## 2. 数据集结构

| 项目 | 内容 |
|---|---|
| 所属类别 | Findings（发现类域） |
| 规范版本 | SDTMIG v3.4（对应 SDTM v2.0） |
| 数据集文件 | `bs.xpt` |
| 数据集 Label | Biospecimen Findings |
| 结构（one record per …） | **One record per measurement per biospecimen identifier per subject**（每个受试者的每个样本标识下、每一项测量各一行） |
| Key 变量 | `STUDYID, USUBJID, BSREFID, BSTESTCD` |
| 是否有 `--SEQ` | **有**，`BSSEQ` 为 Req，必须在受试者内唯一 |
| 典型记录量级 | 中等：一份样本通常 3–15 项 QC/表征指标；一个 1000 人研究常见数千到数万条，取决于样本数量和检测项目 |
| 排序 | 常按 `USUBJID, BSREFID, BSDTC, BSTESTCD, BSSEQ` 排序 |
| 变量前缀 | `BS` |
| 标准变量数 | 35 个（含 Perm 变量） |

**“one record per measurement”怎么理解**：一件样本可以测很多项（体积、溶血、DNA 浓度、A260/280……），每项一行；同一项在多个时间点重复测（如冻存前、复苏后各测一次活率），也各建一行。`BSSEQ` 负责记录唯一，`BSREFID + BSTESTCD` 负责业务定位。

**Key 为什么没有 `BSSEQ`、也没有 `VISITNUM`**：官方 Key 用 `STUDYID + USUBJID + BSREFID + BSTESTCD` 描述“某受试者某样本的某项测量”的唯一性。它假设同一份样本的同一检测项目在标准结构中只应有一条主记录；如果同一项目在多个时间点重复测量，则需要用 `BSTPT`/`BSTPTNUM`/`BSTPTREF`/`BSDTC` 等时间变量区分，并在 define 中说明“one record per measurement per time point”的实际口径。`BSSEQ` 仍是必填，且在受试者内唯一。

**“什么进、什么进”一句话**：样本本身的数量、质量、浓度、纯度、活率、完整性进 BS；样本的处理动作进 BE；样本的基因/细胞结果进 GF/CP；受试者的临床检验进 LB。

**关于 v3.4 变量表中没有的元素**：BS 的 v3.4 标准变量表里**没有** `BSDRVFL`、`BSLOINC`、`BSEVAL`、`BSBDAGNT`、`BSCLSIG`、`EPOCH`、`TAETORD`。不要因为 LB 有 `LBDRVFL`、`LBLOINC`、`LBCLSIG` 就照搬。若项目确实需要“是否派生”“LOINC 编码”“结合剂”“临床意义”等信息，应放 SUPPBS，并在 define 中声明；不能直接给 `bs.xpt` 加非标列。

**关于 BS 与 LB 的拆分**：如果同一项目既有临床化验又有样本 QC，建议分别建 `lb.xpt` 和 `bs.xpt`。不要把样本质量指标塞进 LB 的 `LBSPEC`/`LBSPCCND` 里“顺带”表达；也不要把临床化验塞进 BS。两者都用样本 ID，但主题不同、分析用途不同。

---

## 3. 变量逐个说明

以下严格按 SDTMIG v3.4 的 `v34_BS.txt` 顺序列出 **全部 35 个变量**，`Type`、`Role`、`Core` 与源表逐行一致，`Perm` 变量一个不省。为便于阅读按角色分组，组内顺序与源表一致。

### 3.1 标识类（Identifier，8 个）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| STUDYID | Study Identifier | Char | Identifier | Req | 研究编号 | 全研究统一的研究标识，必须与 DM 及其他域一致。 |
| DOMAIN | Domain Abbreviation | Char | Identifier | Req | 固定值 `BS` | 本域两字母缩写，固定填 `BS`；拆分文件也不能改。 |
| USUBJID | Unique Subject Identifier | Char | Identifier | Req | 全研究唯一 | 受试者唯一标识，必须能在 [[DM_人口学]] 中找到；样本属于哪位受试者靠它关联。 |
| SPDEVID | Sponsor Device Identifier | Char | Identifier | Perm | 申办方设备编号 | 当样本测量使用申办方定义的设备时填写设备标识；多数样本 QC 场景为空，不要拿它当样本 ID。 |
| BSSEQ | Sequence Number | Num | Identifier | Req | 任意有效整数 | 域内序号，在**受试者内唯一**；用于区分同一业务键下的重复记录，也便于 SUPPBS 关联。 |
| BSGRPID | Group ID | Char | Identifier | Perm | 自由文本/编号 | 把同一组相关测量串起来，如一次样本 QC 面板、一批同时检测的样本；不能替代 `BSCAT`。 |
| BSREFID | Reference ID | Char | Identifier | Exp | 样本唯一标识 | **BS 的核心关联键**：标识测量作用在哪件样本上。必须与 BE 的 `BEREFID`、GF 的 `GFREFID`、CP 的 `CPREFID`、LB 的 `LBREFID`、RELSPEC 的 `REFID` 使用同一套编号。 |
| BSSPID | Sponsor-Defined Identifier | Char | Identifier | Perm | 申办方自定义 | CRF 行号、实验室系统流水号、条码号等；用于回溯原始记录，不要求跨域一致。 |

> `BSREFID` 决定 BS 能不能被别人“接上”。如果 BS 的样本 ID 与 BE 不一致，审阅者就无法知道“这个 DNA 浓度对应哪次采集、哪次提取、哪份源样本”。项目启动时应先定样本编号规范，再写 spec。

### 3.2 主题与同义类（Topic / Synonym Qualifier，2 个）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| BSTESTCD | Biospecimen Test Short Name | Char | Topic | Req | C124300（BSTESTCD） | 样本检测项目短名，≤8 字符，如 `VOLUME`、`HEMOLYS`、`CELLCNT`、`VIABLE`、`CONC`、`A260280`、`DIN`、`RIN`。它是 BS 的 Topic，必须有值，且全研究同一项目用同一代码。 |
| BSTEST | Biospecimen Test Name | Char | Synonym Qualifier | Req | C124299（BSTEST） | 检测项目可读名称，≤40 字符，如 `Volume`、`Hemolysis`、`Cell Count`、`Viability`、`Concentration`、`A260/A280 Ratio`。必须与 `BSTESTCD` 一一对应。 |

> **`BSTESTCD` vs `BSTEST`**：短名用于程序和分析，长名用于人读和显示。两者必须成对、来自 C124300/C124299 的已发布术语。若 CT 中没有完全对应的项目，应按 CDISC 新术语流程申请，不能长期用自造代码；过渡期至少要在 define 的 codelist 中声明扩展值及其来源。本章示例中的 `BSTESTCD` 取值仅用于演示结构，实际以项目锁定版本的 C124300 发布值为准。

### 3.3 分组类（Grouping Qualifier，2 个）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| BSCAT | Category for Biospecimen Test | Char | Grouping Qualifier | Exp | 申办方定义，常用 `QUANTITY`、`QUALITY`、`PURITY`、`VIABILITY` | 检测大类，回答“这是数量、质量、纯度还是活率类指标”。它是 Exp，建议必填；全研究使用固定值集合并写入 define。 |
| BSSCAT | Subcategory for Biospecimen Test | Char | Grouping Qualifier | Perm | 申办方定义 | `BSCAT` 下的细分，如 `QUALITY` 下分 `HEMOLYSIS`、`INTEGRITY`；`PURITY` 下分 `DNA`、`RNA`。不要与 `BSTEST` 完全重复。 |

**`BSCAT`/`BSSCAT` 的使用边界**：它们是事先定义的分类，不是事后标签。若项目把“DNA 浓度”放 `QUANTITY`、把“A260/280”放 `PURITY`，就要在全研究保持一致；不要同一指标在不同中心分别落到不同类别。

### 3.4 结果类（Result Qualifier / Variable Qualifier，7 个）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| BSORRES | Result or Finding in Original Units | Char | Result Qualifier | Exp | 原始结果，字符型 | 按检测系统/CRF 原样填写的结果，如 `4.5`、`55.2`、`1.85`、`MILD`、`NEGATIVE`。不要在这一步做单位换算，也不要把文字结果硬转成数字。 |
| BSORRESU | Original Units | Char | Variable Qualifier | Exp | C71620（UNIT） | `BSORRES` 的原单位，如 `mL`、`ng/uL`、`%`、`10^6 cells/mL`；无量纲比值（如 A260/280）可留空。单位写法必须使用 CT 的 Submission Value。 |
| BSSTRESC | Character Result/Finding in Std Format | Char | Result Qualifier | Exp | 标准化字符结果 | 把 `BSORRES` 标准化后的字符结果：数值按标准单位换算，文字统一同义词（如 `NEG`/`NEGATIVE` → `NEGATIVE`）。**即使只有原值，也要尽量填这一列**，它是 Exp。 |
| BSSTRESN | Numeric Result/Finding in Standard Units | Num | Result Qualifier | Exp | 数值 | 当 `BSSTRESC` 是纯数值时，转成数值写入；文字结果（如 `MILD`、`POSITIVE`）不填。它让跨样本、跨中心的数值汇总成为可能。 |
| BSSTRESU | Standard Units | Char | Variable Qualifier | Exp | C71620（UNIT） | `BSSTRESC`/`BSSTRESN` 的标准单位，如 `mL`、`ng/uL`、`%`。全研究同类项目应使用一致的标准单位，否则汇总会出错。 |
| BSSTAT | Completion Status | Char | Record Qualifier | Perm | C66789（ND）：`NOT DONE` 或空 | 表示这项测量没做；有结果时必须为空。样本不足、样本丢失、设备故障、受试者拒绝等都可导致 `NOT DONE`。 |
| BSREASND | Reason Test Not Done | Char | Record Qualifier | Perm | 自由文本 | 与 `BSSTAT = NOT DONE` 配套，写原因，如 `INSUFFICIENT SPECIMEN`、`SPECIMEN LOST`、`EQUIPMENT FAILURE`。没有 `NOT DONE` 时不应单独填。 |

> **零基础提示：BS 的“三件套”与 LB 是同一套逻辑。**
> 任何一个可量化的样本指标，都尽量从三个层次表达：
> 1. **原值**：`BSORRES` + `BSORRESU`——检测系统/CRF 上原样是什么；
> 2. **标准字符值**：`BSSTRESC` + `BSSTRESU`——换算/标准化后的字符值；
> 3. **标准数值**：`BSSTRESN`——标准结果是纯数值时，用数值存。
> 例如 DNA 浓度原值 `55.2 ng/μL`，标准单位改用 `ng/mL`，则 `BSORRES = 55.2`、`BSORRESU = ng/uL`、`BSSTRESC = 55200`、`BSSTRESN = 55200`、`BSSTRESU = ng/mL`。如果项目决定原单位就是标准单位，三件套的值可以相同，但 `BSSTRESC` 不能空着。

### 3.5 记录限定与变量限定（Record Qualifier / Variable Qualifier，6 个）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| BSNAM | Vendor Name | Char | Record Qualifier | Perm | 实验室/检测机构名称或代码 | 执行这项样本测量的实验室或检测机构。同一项目可能有多个实验室，`BSNAM` 帮助解释方法/单位差异；不要与 `BEPARTY` 混淆，后者是 BE 中事件的责任方。 |
| BSSPEC | Specimen Type | Char | Record Qualifier | Perm | C78734（SPECTYPE）；C111114 | 样本类型，如 `BLOOD`、`PLASMA`、`SERUM`、`URINE`、`TISSUE`、`DNA`、`RNA`、`PBMC`。它回答“测的是什么样本”，是 BS 最重要的限定变量之一。 |
| BSANTREG | Anatomical Region of Specimen | Char | Variable Qualifier | Perm | 自由文本/申办方定义 | 样本的解剖来源区域，如 `LEFT ARM`、`LIVER`、`COLON`。它比 `BSSPEC` 更具体，用于区分同一类样本的不同取材部位；不要拿它当储存位置。 |
| BSSPCCND | Specimen Condition | Char | Record Qualifier | Perm | C78733（SPECCOND） | 样本状况，如 `HEMOLYZED`、`ICTERIC`、`LIPEMIC`、`CLOTTED`。它描述“样本现在是什么状态”，常与溶血、黄疸、脂血等质量指标配合使用。 |
| BSMETHOD | Method of Test or Examination | Char | Record Qualifier | Perm | C85492（METHOD） | 检测方法，如 `SPECTROPHOTOMETRY`、`FLUOROMETRY`、`PCR`、`ELECTROPHORESIS`、`FLOW CYTOMETRY`。方法不同会直接影响结果解释，必须尽量填写并使用 CT 值。 |
| BSBLFL | Baseline Flag | Char | Record Qualifier | Perm | C66742（NY）：`Y` 或空 | 标识同一受试者、同一 `BSTESTCD`（必要时同一样本）在基线时点的记录。每项检测通常只应有一条基线记录；正式基线分析仍在 ADaM 中确定。 |

> **关于 `BSBDAGNT` 与 `BSCLSIG`：v3.4 源表没有这两个变量。**
> 网络上一些 PGx/生物样本模板会出现“结合剂（binding agent）”和“临床意义（clinical significance）”字段，但 SDTMIG v3.4 的 BS 变量表**不包含** `BSBDAGNT`、`BSCLSIG`。结合剂在 LB 中有 `LBBDAGNT`（用于配体结合类实验室检测）；BS 若确实需要记录检测中使用的结合剂，或研究者对样本质量指标的临床意义判断，应放 **SUPPBS**（例如 `QNAM = BSCLSIG`），并在 define 中声明，不能私自给 `bs.xpt` 加列。这是“以源表为准”的典型例子。

### 3.6 时间类（Timing，10 个）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| VISITNUM | Visit Number | Num | Timing | Exp | 访视编号 | 与样本测量相关的临床访视数值编号；如果测量发生在访视现场/样本采集时，通常填写；后续实验室 QC 可能没有对应访视，可留空。 |
| VISIT | Visit Name | Char | Timing | Perm | 访视名称 | `VISITNUM` 对应的访视名称，应与 DM/SV 的命名一致。 |
| VISITDY | Planned Study Day of Visit | Num | Timing | Perm | 计划研究日 | 方案中该访视的计划研究日，以 `RFSTDTC` 为基准；不是实际测量日，实际研究日看 `BSDY`。 |
| BSDTC | Date/Time of Specimen Collection | Char | Timing | Exp | ISO 8601 datetime or interval | **样本采集日期/时间**，不是测量/检测日期。无论 QC 是在采集当天还是几天后完成，`BSDTC` 都填样本最初采集的时间；这样 BS 才能与 BE 的 `BEDTC`、LB 的 `LBDTC`、GF 的 `GFDTC` 对齐。 |
| BSDY | Study Day of Specimen Collection | Num | Timing | Perm | 整数，无 0 | 样本采集日相对 DM 的 `RFSTDTC` 的研究日；`BSDTC = RFSTDTC` 当天为 1，前一天为 -1，没有 0。部分日期无法计算时留空。 |
| BSTPT | Planned Time Point Name | Char | Timing | Perm | 文本 | 计划时间点名称，如 `PRE-FREEZE`、`POST-THAW`、`BASELINE`、`24H`。用于区分同一份样本在不同时间点的重复测量。 |
| BSTPTNUM | Planned Time Point Number | Num | Timing | Perm | 整数 | `BSTPT` 的数值版本，用于排序和程序化比较；应与 `BSTPT` 成对使用。 |
| BSELTM | Planned Elapsed Time from Time Point Ref | Char | Timing | Perm | ISO 8601 duration | 相对参考时间点的计划经过时间，如 `-PT15M`、`PT24H`、`P7D`；与 `BSTPTREF`/`BSRFTDTC` 配合。 |
| BSTPTREF | Time Point Reference | Char | Timing | Perm | 文本 | 固定参考点名称，如 `COLLECTION`、`FREEZING`、`THAWING`、`FIRST DOSE`。它说明 `BSELTM` 是相对哪个事件计算的。 |
| BSRFTDTC | Date/Time of Reference Time Point | Char | Timing | Perm | ISO 8601 datetime or interval | `BSTPTREF` 所指参考时间点的实际日期/时间，如冻存时间、复苏时间、首次给药时间。它让时间点可还原。 |

> **`BSDTC` 与“检测日期”的区别**：BS 的标准变量表只有采集时间 `BSDTC`，没有“检测/测量日期”。如果项目必须记录“这批 QC 是哪天做的”，应放 SUPPBS（例如 `QNAM = BSDTC` 不合适，应自定义如 `BSQCDTC`）并在 define 说明。不要把检测日期填进 `BSDTC`，否则 BS 与 BE/LB 的时间线会错位。

---

## 4. 关键派生规则

1. **一行代表一项测量，不是一件样本一行**。同一份血浆测了体积、溶血、DNA 浓度，就是三行；同一项在冻存前、复苏后各测一次，就是两行。不要为了“省行”把多个指标拼在一个 `BSORRES` 里，也不要把一次测量拆成多行重复记录。
2. **`BSREFID` 必须与全项目样本 ID 体系一致**。`BSREFID` 应等于 BE 的 `BEREFID`、GF 的 `GFREFID`、CP 的 `CPREFID`、LB 的 `LBREFID`、RELSPEC 的 `REFID`。如果样本经过分装/衍生，测的是哪一级样本，就填哪一级的 ID；不要用父样本 ID 代替子样本 ID。
3. **`BSSEQ` 在受试者内唯一**。建议按 `BSREFID`、`BSDTC`、`BSTESTCD` 的业务顺序编号；`BSSEQ` 是 SUPPBS 的关联键，必须稳定，不能因为排序变化而重排。
4. **`BSTESTCD`/`BSTEST` 一一对应且全研究统一**。把实验室原始项目名映射到 C124300/C124299 的标准术语；同一项目不能一半用 `CONC`、一半用 `CONCENTRATION`。CT 中没有的项目按新术语流程申请，过渡期在 define 中声明扩展值。
5. **`BSCAT`/`BSSCAT` 先定值域**。建议固定 `QUANTITY`（体积、细胞数）、`QUALITY`（溶血、完整性）、`PURITY`（A260/280、蛋白残留）、`VIABILITY`（活率）等大类；`BSSCAT` 只做必要细分，避免分类爆炸。
6. **结果三件套必须完整**。`BSORRES` 保留原样，`BSSTRESC` 做标准化，`BSSTRESN` 只在标准结果是纯数值时填。不能只填 `BSORRES` 而空着 `BSSTRESC`（后者是 Exp）；也不能把 `MILD`、`POSITIVE` 等文字塞进 `BSSTRESN`。
7. **单位换算要“值和单位一起换”**。`BSORRES = 55.2`、`BSORRESU = ng/uL`，若标准单位是 `ng/mL`，则 `BSSTRESC = 55200`、`BSSTRESN = 55200`、`BSSTRESU = ng/mL`；不能只改单位不改值。`BSORRESU`/`BSSTRESU` 必须来自 C71620（UNIT）。
8. **`BSSTAT = NOT DONE` 与结果互斥**。样本不足、样本丢失、设备故障时，建一条 `BSSTAT = NOT DONE` 的记录，`BSREASND` 写原因，结果类变量留空；有结果时 `BSSTAT` 必须为空。不要用空结果“暗示”没做。
9. **`BSSPEC` 与 `BSANTREG` 分工**。`BSSPEC` 是样本类型（`PLASMA`、`DNA`、`TISSUE`），`BSANTREG` 是解剖来源区域（`LIVER`、`LEFT ARM`）。两者不能互相替代；`BSSPEC` 为空会让审阅者不知道测的是什么样本。
10. **`BSSPCCND` 只描述样本状态**。`HEMOLYZED`、`ICTERIC`、`LIPEMIC` 等是样本状况，不是检测结果；如果同时有“溶血程度”这个检测项目，`BSTESTCD = HEMOLYS`、`BSORRES = MILD`，`BSSPCCND` 可填 `HEMOLYZED`，两者可以并存但含义不同。
11. **`BSMETHOD` 使用 CT 并保持方法可解释**。同一项目不同方法（如 DNA 浓度用分光光度法 vs 荧光法）结果可能有差异，`BSMETHOD` 必须填写并在 define 中说明；不能把方法写成自由文本长句。
12. **`BSNAM` 记录执行测量的实验室**。多中心、多实验室项目必须填；同一实验室在全研究使用统一名称/代码；`BSNAM` 不是检测方法，也不是事件责任方。
13. **`BSBLFL` 每项检测通常只有一条**。按方案定义的基线时点（如首次给药前）标记 `Y`；如果同一项目有多个基线样本，必须在 spec 中明确选哪一个。基线标志不是“正常值标志”，也不是“参考范围标志”。
14. **`BSDTC` 是采集时间，`BSDY` 按它计算**。`BSDTC` 全项目应与 BE 的 `BEDTC` 对齐；`BSDY` 以 `RFSTDTC` 为基准，无 0。若只知道月份，`BSDTC` 写 `2024-03`，`BSDY` 留空，不能补成 1 日。
15. **重复测量的时间点要写清**。同一份样本在冻存前、复苏后测活率，用 `BSTPT = PRE-FREEZE`/`POST-THAW`、`BSTPTNUM`、`BSTPTREF`/`BSRFTDTC` 区分；不要只靠 `BSSEQ` 让审阅者猜顺序。
16. **与 GF/CP 的关联键是 `BSREFID + BSTESTCD`**。GF/CP 的 `--REFID` 应等于 `BSREFID`；BS 的 QC 结果可解释 GF/CP 为什么失败或为什么某样本被排除。不要把 GF/CP 的结果复制进 `BSORRES`。
17. **派生/补充信息进 SUPPBS**。`BSDRVFL`、`BSLOINC`、`BSBDAGNT`、`BSCLSIG`、检测日期、冻融次数等不在 v3.4 BS 变量表中，放 SUPPBS，用 `RDOMAIN = BS`、`IDVAR = BSSEQ`、`IDVARVAL` 关联。
18. **池样本（pool）的处理**。如果测量对象是混合样本，`BSREFID` 指向 pool 的样本 ID，`BSSPEC` 填 pool 的样本类型；pool 与来源样本的关系用 RELSPEC 表达。不要把多个来源样本 ID 拼成一个 `BSREFID`，也不要在 BS 中重复每个来源的测量值。

---

## 5. 与其他域的关系

- **与 [[DM_人口学]]**：`USUBJID` 必须存在于 DM；`BSDY` 依赖 DM 的 `RFSTDTC`。若受试者未治疗、`RFSTDTC` 为空，`BSDY` 无法计算，应留空并说明。DM 的 `SEX`、`AGE`、`ARMCD` 可用于解释样本质量差异。
- **与 [[BE_生物样本事件]]（BS↔BE 互链）**：BE 记录样本的采集、处理、储存、运输、销毁；BS 记录样本本身的质量/数量。两者通过 `BSREFID = BEREFID` 关联：一份血浆可以先有采集、离心、冻存、运输四条 BE，再有体积、溶血、DNA 浓度等多条 BS。BE 的 `BEDTC` 与 BS 的 `BSDTC` 都指向同一次采集，应一致；BE 的 `BESTDTC` 是事件时间，不是 BS 的测量时间，不能混用。
- **与 [[RELSPEC_相关样本_v3.4]]**：RELSPEC 的 `REFID` 是当前样本，`PARENT` 是父样本，`LEVEL` 是层级；BS 的 `BSREFID` 应与 `REFID` 一致。全血 → 血浆 → DNA 的链条，RELSPEC 管家谱，BS 管每件样本的质量；两者不能互相替代。v3.3 项目没有正式 RELSPEC，只能用 RELREC/SUPP 变通；v3.4 项目应直接用 RELSPEC。
- **与 [[GF_基因组学发现]]**：GF 的 `GFREFID` 指向被测样本，应与 BS 的 `BSREFID` 一致；GF 的 `GFDTC` 是样本采集时间，应与 BS 的 `BSDTC`、BE 的 `BEDTC` 对齐。BS 的浓度/纯度/完整性可以解释 GF 的失败或排除；GF 的变异/表达结果不能写进 BS。
- **与 [[CP_细胞表型发现]]**：CP 的 `CPREFID` 同样应等于 `BSREFID`；CP 记录细胞表型/标志物表达，BS 记录细胞总数、活率、样本状态。PBMC 分离、冻存、复苏在 BE，复苏后活率在 BS，复苏后表型在 CP；三者时间线要能对上。
- **与 [[LB_实验室检查]]**：LB 记录受试者的临床实验室结果，BS 记录样本本身的 QC/表征。两者都用样本 ID（`LBREFID`/`BSREFID`），但主题不同。例如“血钾 4.2 mmol/L”是 LB，“血浆体积 4.5 mL、轻度溶血”是 BS。不要把 LB 的参考范围、临床意义变量照搬到 BS；也不要把 BS 的样本质量指标塞进 LB 的 `LBSPCCND`。
- **与 [[SUPP_补充限定]]（SUPPBS）**：`BSDRVFL`、`BSLOINC`、`BSBDAGNT`、`BSCLSIG`、检测日期、冻融次数、设备编号、样本库位置等非标信息放 SUPPBS；关联键是 `RDOMAIN = BS`、`USUBJID`、`IDVAR = BSSEQ`、`IDVARVAL = BSSEQ 值`。`QNAM` 不超过 8 字符，`QLABEL` 写清含义。
- **与 [[RELREC_记录关系]]**：当一条 BS 记录需要与某条 BE、某条 GF/CP、某条 LB 建立“记录—记录”关系，而 `--REFID` 不足以表达时，用 RELREC。RELREC 不替代 RELSPEC：前者是记录关系，后者是样本关系。
- **与 [[MB_微生物学样本]] / [[MS_微生物药敏]]**：微生物样本的采集、培养、鉴定、药敏各有专属域；不要因为“都是样本”就把微生物结果写进 BS。BS 只做样本本身的 QC/表征。

---

## 6. 完整示例记录

下面演示受试者 `ABC-001-001` 的样本 QC 结果。假设 `RFSTDTC = 2024-03-01`（首次给药），全血 `SP-001`、血浆 `SP-002`、DNA `SP-003` 均于 2024-03-01 采集。共 6 条 BS 记录。

| STUDYID | DOMAIN | USUBJID | BSSEQ | BSREFID | BSSPID | BSTESTCD | BSTEST | BSCAT | BSSCAT | BSORRES | BSORRESU | BSSTRESC | BSSTRESN | BSSTRESU | BSSTAT | BSREASND | BSNAM | BSSPEC | BSANTREG | BSSPCCND | BSMETHOD | BSBLFL | VISITNUM | BSDTC | BSDY | BSTPT |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| ABC-001 | BS | ABC-001-001 | 1 | SP-001 | QC-01 | VOLUME | Volume | QUANTITY | COLLECTION | 8.0 | mL | 8.0 | 8.0 | mL |  |  | SITE LAB | BLOOD | LEFT ARM |  |  | Y | 1 | 2024-03-01 | 1 | BASELINE |
| ABC-001 | BS | ABC-001-001 | 2 | SP-002 | QC-02 | VOLUME | Volume | QUANTITY | ALIQUOT | 4.5 | mL | 4.5 | 4.5 | mL |  |  | SITE LAB | PLASMA |  |  |  | Y | 1 | 2024-03-01 | 1 | BASELINE |
| ABC-001 | BS | ABC-001-001 | 3 | SP-002 | QC-03 | HEMOLYS | Hemolysis | QUALITY | HEMOLYSIS | MILD |  | MILD |  |  |  |  | SITE LAB | PLASMA |  | HEMOLYZED | VISUAL | Y | 1 | 2024-03-01 | 1 | BASELINE |
| ABC-001 | BS | ABC-001-001 | 4 | SP-003 | QC-04 | CONC | Concentration | QUANTITY | DNA | 55.2 | ng/uL | 55.2 | 55.2 | ng/uL |  |  | CENTRAL LAB | DNA |  |  | FLUOROMETRY | Y | 1 | 2024-03-01 | 1 | BASELINE |
| ABC-001 | BS | ABC-001-001 | 5 | SP-003 | QC-05 | A260280 | A260/A280 Ratio | PURITY | DNA | 1.85 |  | 1.85 | 1.85 |  |  |  | CENTRAL LAB | DNA |  |  | SPECTROPHOTOMETRY | Y | 1 | 2024-03-01 | 1 | BASELINE |
| ABC-001 | BS | ABC-001-001 | 6 | SP-003 | QC-06 | DIN | DNA Integrity Number | QUALITY | INTEGRITY | 8.7 |  | 8.7 | 8.7 |  |  |  | CENTRAL LAB | DNA |  |  | ELECTROPHORESIS | Y | 1 | 2024-03-01 | 1 | BASELINE |

**这个例子在演示什么**：

- 行 1：全血采集量 8.0 mL，`BSSPEC = BLOOD`、`BSANTREG = LEFT ARM`，`BSMETHOD` 留空（体积可由采集系统直接得到），`BSBLFL = Y`。
- 行 2：血浆分装体积 4.5 mL，`BSSPEC = PLASMA`；`BSSCAT = ALIQUOT` 表示这是分装后的样本测量。
- 行 3：溶血程度为 `MILD`，属于文字结果，`BSSTRESC = MILD`，但 `BSSTRESN` 留空；`BSSPCCND = HEMOLYZED` 描述样本状况，与检测结果互相补充。
- 行 4：DNA 浓度原值与标准值相同（项目决定用 `ng/uL` 作标准单位），`BSSTRESN = 55.2`；方法为荧光法 `FLUOROMETRY`。
- 行 5：A260/A280 比值是无量纲指标，`BSORRESU`/`BSSTRESU` 留空，`BSSTRESN = 1.85`；方法为分光光度法。
- 行 6：DNA 完整性 `DIN = 8.7`，属于质量指标，`BSCAT = QUALITY`、`BSSCAT = INTEGRITY`；方法为电泳。
- 六行的 `BSDTC` 都是 `2024-03-01`（采集日），不是 QC 完成日；`BSDY = 1`；`BSTPT = BASELINE` 表示基线样本。若同一 DNA 在冻存/复苏后复测，可再用 `BSTPT = POST-THAW`、`BSTPTNUM`、`BSTPTREF = THAWING`、`BSRFTDTC = 复苏时间` 建新行。

如果某项因样本不足没做，可写：`BSTESTCD = CONC`、`BSSTAT = NOT DONE`、`BSREASND = INSUFFICIENT SPECIMEN`，`BSORRES`/`BSSTRESC`/`BSSTRESN` 全空。这样审阅者能区分“没做”与“数据丢失”。

---

## 7. 常见错误与 Pinnacle 21 常报问题

1. **`BSREFID` 为空或与 BE 不一致**：`BSREFID` 是 Exp，缺失会让结果无法挂到样本上；更常见的是 BS 用了一套样本编号、BE 用另一套，导致“测的是哪管样本”无法回溯。P21 常见提示大意是“预期变量缺失”或“跨域 ID 不一致”。
2. **`BSTESTCD` 不在 CT 中或与 `BSTEST` 不匹配**：自造 `DNA_CONC`、`PURITY1`，或 `CONC` 配 `A260/A280 Ratio`。两者必须一一对应，并使用 C124300/C124299 的术语。P21 常见提示大意是“值不在 codelist 中”。
3. **只填 `BSORRES` 不填 `BSSTRESC`**：`BSSTRESC` 是 Exp，必须有值；常见于“原样搬运”。即使原单位就是标准单位，也应把值复制到 `BSSTRESC`。
4. **单位换算只改单位不改值**：`BSORRES = 55.2 ng/uL`，`BSSTRESC = 55.2` 但 `BSSTRESU = ng/mL`。标准值应换算为 55200。
5. **`BSSTRESN` 填了文字结果**：把 `MILD`、`POSITIVE`、`NEGATIVE` 塞进数值变量。文字结果只放 `BSORRES`/`BSSTRESC`。
6. **`BSSTAT = NOT DONE` 却有结果**：两者互斥；有结果时 `BSSTAT` 必须为空。也有项目只填 `BSREASND` 却没有 `BSSTAT = NOT DONE`。
7. **把检测日期填进 `BSDTC`**：`BSDTC` 是样本采集时间，不是 QC 完成时间。QC 在 3 月 4 日做、样本 3 月 1 日采，`BSDTC` 仍应是 3 月 1 日；否则 BS 与 BE/LB 对不上。
8. **`BSDY` 算成 0 或差一天**：`BSDTC = RFSTDTC` 时应为 1。P21 常见提示大意是“--DY 不应为 0”或“--DY 计算不一致”。
9. **`BSSPEC` 缺失或与 `BSCAT` 混淆**：`BSSPEC` 是样本类型（`PLASMA`/`DNA`），`BSCAT` 是检测大类（`QUALITY`/`PURITY`）。把 `DNA` 填进 `BSCAT`、把 `PURITY` 填进 `BSSPEC` 都会让审阅者误解。
10. **`BSSPCCND` 当检测结果用**：把“溶血程度”只写在 `BSSPCCND`，却没有 `BSTESTCD = HEMOLYS` 的结果行；或把 `MILD` 写进 `BSSPCCND`。`BSSPCCND` 应填 `HEMOLYZED` 这类状态值（C78733），程度值应作为检测结果。
11. **`BSMETHOD` 用自由文本长句**：如 `WE USED THE LAB'S STANDARD SPECTROPHOTOMETRY METHOD`。应使用 C85492 的标准值（如 `SPECTROPHOTOMETRY`），细节放 define/SUPPBS。
12. **`BSNAM` 与 `BEPARTY` 混用**：`BSNAM` 是执行测量的实验室，`BEPARTY` 是 BE 中事件的责任方。把承运商写进 `BSNAM`，或把检测实验室写进 `BEPARTY`，都会造成语义错位。
13. **`BSBLFL` 同一项目多条 `Y`**：同一受试者、同一 `BSTESTCD`、同一样本出现多条基线标志。应在 spec 中明确基线时点；正式基线在 ADaM 确定。
14. **部分日期被补全**：CRF 只记录 `2024-03`，提交成 `2024-03-01`。这会造成虚假精确，且 `BSDY` 可能算错。
15. **给 BS 擅自加列**：如 `BSBDAGNT`、`BSCLSIG`、`BSLOINC`、`BSDRVFL`。v3.4 的 BS 变量表没有这些列；应放 SUPPBS，并在 define 中声明。
16. **把临床化验或基因组结果写进 BS**：如 `BSTESTCD = ALT`、`BSTESTCD = EGFR`。ALT 进 LB，EGFR 变异进 GF；BS 只做样本本身的数量/质量/纯度/活率。
17. **在 v3.3 项目中提交 `bs.xpt`**：v3.3 主 IG 没有 BS 正式域，强行提交属于版本混用；v3.3 只能按 SDTMIG-PGx 或变通方案执行，并明确声明。
18. **SUPPBS 关联键错**：`RDOMAIN` 写成 `BS` 但 `IDVAR`/`IDVARVAL` 不是 `BSSEQ`，或 `QNAM` 超过 8 字符，导致无法挂回父记录。

**提交前自查顺序**：先查 Key 与 `BSSEQ`（`STUDYID + USUBJID + BSSEQ` 是否唯一），再查两个必填（`BSTESTCD`、`BSTEST` 是否有值），然后查结果三件套（`BSSTRESC` 是否为空、`BSSTRESN` 是否混入文字），最后查时间与跨域键（`BSDTC` 是否为采集日、`BSREFID` 是否等于 BE/GF/CP 的样本 ID）。这个顺序能一次扫掉 BS 最常见的错误。

---

## 8. v3.4 与 v3.3 差异（对照）

**v3.4 基线**：BS 在 SDTMIG v3.4（对应 SDTM v2.0）中是正式的 **Findings 域**，数据集 `bs.xpt`，结构为“每个受试者的每个样本标识下、每项测量一行”，Key 为 `STUDYID, USUBJID, BSREFID, BSTESTCD`，共 **35 个标准变量**。它把样本本身的数量、质量、浓度、纯度、活率、完整性等表征结果标准化，并用 `BSREFID` 与 BE、GF、CP、LB、RELSPEC 打通。

| 变化 | v3.3 | v3.4 | 影响 |
|---|---|---|---|
| 域可用性 | BS 不在 SDTMIG v3.3 主 IG 的正式域清单中；只在 **SDTMIG-PGx v1.0** 中定义，v3.3 正文引用 PGx 的 BE/BS 示例 | BS 并入 v3.4 主 IG，成为正式 Findings 域 | v3.3 项目不能按主 IG 提交 `bs.xpt`；v3.4 项目应正式提交 |
| 结构/Key | 无主 IG 规范表；PGx 中为样本测量结构 | One record per measurement per biospecimen identifier per subject；Key 为 `STUDYID, USUBJID, BSREFID, BSTESTCD` | 项目需按“样本 + 检测项目 + 时间点”建行，不能沿用“样本台账一行” |
| 变量集 | 主 IG 无 35 变量表；PGx 变量集与 v3.4 基本一致 | 35 个变量，含 `BSREFID`（Exp）、`BSCAT`（Exp）、结果三件套（Exp）、`BSSPEC`/`BSMETHOD`/`BSBLFL` | 按 v3.4 变量表逐列建 spec；不要照搬 LB 的 `LBDRVFL`/`LBLOINC`/`LBCLSIG` |
| 主题变量 | `BSTESTCD`/`BSTEST` 为核心 | 同左；CT 使用 C124300/C124299 | 需要建立项目术语到标准术语的映射并声明 CT 版本 |
| 结果表达 | 原值/标准字符/标准数值三件套 | 同左；`BSORRES`、`BSSTRESC`、`BSSTRESN` 均为 Exp | 只填原值、不做标准化仍是高频错误 |
| 时间 | `BSDTC` 为采集时间，PGx 已有时间点变量 | 主 IG 明确 `BSDTC` 是采集时间；`BSTPT`/`BSTPTNUM`/`BSELTM`/`BSTPTREF`/`BSRFTDTC` 支持重复测量 | 升级时不要把 QC 完成日填进 `BSDTC` |
| 关系结构 | v3.3 主 IG 无 RELSPEC；正文 PGx 示例出现 `relspec.xpt` | RELSPEC 成为 v3.4 正式 Relationship 域 | v3.4 用 RELSPEC 表达样本家谱；v3.3 只能用 RELREC/SUPP 变通 |
| CT/版本声明 | 旧 CT 包；`SDTMIGVER` 为 3.3、`SDTMVER` 为 1.7 | v3.4 CT 包；`SDTMIGVER = 3.4`、`SDTMVER = 2.0` | define 与数据集元数据必须同步升级 |

**从 3.3 升级到 3.4 的动作**：

1. **确认域清单**：把 `bs.xpt` 加入提交包，更新 define 的域列表和数据集 Label（Biospecimen Findings）。
2. **统一样本 ID**：为每件被测样本分配全项目唯一的 `BSREFID`，并与 BE/GF/CP/LB/RELSPEC 的样本 ID 对齐；这是 BS 能否被正确解释的前提。
3. **梳理检测项目**：把内部 QC 指标映射到 C124300/C124299，建立 `BSTESTCD`/`BSTEST` 对照表；CT 没有的项目按新术语流程申请或声明扩展值。
4. **补齐结果三件套**：为每个数值指标确定原单位、标准单位、换算系数，填 `BSORRES`/`BSORRESU`/`BSSTRESC`/`BSSTRESN`/`BSSTRESU`；文字指标只填 `BSORRES`/`BSSTRESC`。
5. **补样本属性**：填写 `BSSPEC`、`BSANTREG`、`BSSPCCND`、`BSMETHOD`、`BSNAM`、`BSBLFL`；没有对应访视的 QC 记录可留空 `VISITNUM`。
6. **补 RELSPEC**：用 `REFID`/`PARENT`/`LEVEL` 记录父样本、子样本、混合样本关系，替换 v3.3 时代的 RELREC/SUPP 变通。
7. **更新版本声明与 CT**：`SDTMIGVER = 3.4`、`SDTMVER = 2.0`，define 的外部 codelist 写清 CT 包版本；用 v3.4 规则重跑 P21。
8. **不要混用**：v3.3 项目不要提交 `bs.xpt` 或 `relspec.xpt`；如果必须表达样本发现，应按 SDTMIG-PGx 或项目与监管沟通的方案执行，并在 define/cSDRG 中写明，不能假装它是 v3.3 主 IG 域。

---

## 相关笔记

- [[00_SDTM教程总索引]]
- [[03_域的分类与数据集结构]]
- [[04_变量角色与Core属性]]
- [[05_变量命名与派生规则]]
- [[06_日期时间与ISO8601]]
- [[07_受控术语与编码]]
- [[BE_生物样本事件]]
- [[RELSPEC_相关样本_v3.4]]
- [[GF_基因组学发现]]
- [[CP_细胞表型发现]]
- [[DM_人口学]]
- [[LB_实验室检查]]
- [[MB_微生物学样本]]
- [[MS_微生物药敏]]
- [[SUPP_补充限定]]
- [[RELREC_记录关系]]
- [[09_DefineXML与Pinnacle21]]
- [[10_版本差异_v3.3与v3.4]]
