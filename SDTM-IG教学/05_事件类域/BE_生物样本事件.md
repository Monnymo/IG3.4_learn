---
title: BE 生物样本事件（Biospecimen Events）
tags:
  - SDTM
  - SDTMIG34
  - 事件类
  - BE
  - 生物样本
category: 事件类域
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
related:
  - "[[00_SDTM教程总索引]]"
  - "[[BS_生物样本发现]]"
  - "[[RELSPEC_相关样本_v3.4]]"
  - "[[GF_基因组学发现]]"
  - "[[CP_细胞表型发现]]"
  - "[[DM_人口学]]"
  - "[[LB_实验室检查]]"
  - "[[SUPP_补充限定]]"
  - "[[RELREC_记录关系]]"
created: 2026-12-06
---

# BE 生物样本事件（Biospecimen Events）

> 一句话：BE 记录“**样本自己经历了什么**”——从采集、离心、分装、冻存、运输到销毁，一件样本上的每一次生命周期事件各占一行；它不记录受试者身上发生的医学事件，也不记录化验结果。
>
> 读者定位：零基础。读完能看懂 BE 的 spec，能分清 `BEDTC` 与 `BESTDTC`，能把一份样本的“旅行日记”拆成正确的行，能用 `BEREFID` 把 BE 与 BS、RELSPEC、GF、CP、LB 串起来，并知道 v3.4 项目为什么终于可以正式提交 `be.xpt`。

分类：事件类域 ｜ 总索引：[[00_SDTM教程总索引]] ｜ 相关：[[BS_生物样本发现]]、[[RELSPEC_相关样本_v3.4]]、[[GF_基因组学发现]]、[[CP_细胞表型发现]]、[[DM_人口学]]、[[LB_实验室检查]]、[[SUPP_补充限定]]、[[RELREC_记录关系]]

---

## 1. 用途与边界

BE（Biospecimen Events）属于 **Events（事件类）** 域。它的事件主体不是受试者，而是**生物样本（biospecimen）**。只要一件事是“样本被采集、被处理、被保存、被运输、被销毁”，就应该考虑进 BE。常见的生命周期环节包括：

1. **采集（collection）**：静脉采血、留尿、组织活检、拭子采集等，样本第一次离开受试者。
2. **处理（processing）**：离心、分装（aliquoting）、过滤、裂解、核酸提取、细胞分离、固定、染色等。
3. **储存（storage）**：冷冻、冷藏、室温保存、液氮保存、转移冰箱等。
4. **运输（shipment）**：从中心到实验室、从实验室到生物样本库、冷链运输、国际转运等。
5. **销毁/废弃（destruction/disposal）**：按方案或伦理要求销毁剩余样本。

BE 回答的核心问题是：**这件样本在什么时间、由谁、在什么地方、经历了哪一步处理？** 它让审阅者能够还原样本的完整链条，解释“为什么这个样本后来没有结果”“为什么这个样本的检测被延迟”“这个 DNA 是从哪份全血、哪个分装小管来的”。

**什么时候用 BE：**

- 方案要求记录样本采集、处理、储存、运输、销毁的时间和质量信息；
- 生物样本库（biobank）或中心实验室需要提交样本管理记录；
- 基因组学、细胞表型、生物标志物等专项检测要求追溯样本前处理过程；
- 样本在采集后发生偏离（如冷链中断、冻融次数超限、处理延迟），需要留下事件记录；
- 需要与 BS、GF、CP、RELSPEC 联合，建立“样本—事件—发现—关系”的完整证据链。

**什么时候不用 BE / 不能用 BE：**

- **受试者的不良事件、病史、临床事件、处置状态**：分别进 [[AE_不良事件]]、[[MH_病史]]、[[CE_临床事件]]、[[DS_处置]]，不要因为“与样本有关”就写进 BE。
- **实验室检查结果**：血常规、生化、尿常规等进 [[LB_实验室检查]]；微生物培养/药敏进 [[MB_微生物学样本]]/[[MS_微生物药敏]]。
- **样本本身的检查/表征结果**：如样本体积、DNA 浓度、RNA 完整性、溶血程度，进 [[BS_生物样本发现]]，不进 BE。BE 只记录“发生了什么”，不记录“测出来是多少”。
- **样本与样本的父子、等分、混合关系**：进 [[RELSPEC_相关样本_v3.4]]。RELSPEC 是“样本家谱”，BE 是“样本履历”。一次分装既会产生一个 BE 事件（分装动作），也会产生一条 RELSPEC 关系（子样本指向父样本），两者互补但不互相替代。
- **基因组学发现、细胞表型发现**：分别进 [[GF_基因组学发现]]、[[CP_细胞表型发现]]；BE 不承载变异、表达、表型结果。
- **样本库存台账、耗材批号、设备校准**：如果只是内部管理信息，且没有对应的标准变量，优先放 [[SUPP_补充限定]]（SUPPBE），不要擅自给 BE 加列。

### 1.1 BE 与“临床事件”的根本区别

这是零基础读者最容易混的地方。判断方法只有一句话：**事件的主体是谁？**

| 问题 | 主体 | 去的域 |
|---|---|---|
| 受试者头痛了 | 人 | AE |
| 受试者因头痛停药 | 人 | DS / EX |
| 受试者住院了 | 人 | HO |
| 受试者的血样在 4℃ 放了一夜 | 样本 | BE |
| 血样离心后分装成 3 管 | 样本 | BE |
| 血样运输途中干冰不足 | 样本 | BE |
| 血浆样本溶血程度为轻度 | 样本 | BS |
| 血浆样本的 DNA 浓度是 55 ng/μL | 样本 | BS |
| 这个 DNA 来自哪管全血 | 样本与样本 | RELSPEC |

> **零基础提示：BE 是样本的“旅行日记”，不是受试者的“病历”。**
> 把样本想成一个出差的人：什么时候从受试者身上“出发”（采集）、在哪里“中转”（离心、分装）、住哪个“酒店”（储存）、坐哪趟“航班”（运输）、最后“退休”（销毁），这些行程都写进 BE。至于这个人（受试者）生病没有、吃什么药、住没住院，那是 AE/CM/DS 的事。两者可以通过 `USUBJID` 和时间关联，但不能混写在同一行。

### 1.2 写 BE 之前先问四个问题

1. **这件事发生在样本上，还是发生在人身上？** 发生在样本上才考虑 BE。
2. **这是“动作/过程”，还是“测量结果”？** 动作进 BE；结果进 BS/LB/GF/CP。
3. **涉及哪一件样本？** 用 `BEREFID` 指向唯一的样本标识；如果是新产生的样本（分装管、DNA），要决定事件挂在该新样本上还是源样本上，并在 spec 中统一。
4. **事件的发生时间和样本的采集时间分别是哪个？** `BESTDTC` 是事件发生时间，`BEDTC` 是样本采集时间，二者不能混。

这四个问题能挡住 BE 最常见的三类错误：把临床事件写进 BE、把 BS 结果写进 BE、把处理日期填进 `BEDTC`。

---

## 2. 数据集结构

| 项目 | 内容 |
|---|---|
| 所属类别 | Events（事件类域） |
| 规范版本 | SDTMIG v3.4（对应 SDTM v2.0） |
| 数据集文件 | `be.xpt` |
| 数据集 Label | Biospecimen Events |
| 结构（one record per …） | **One record per instance per biospecimen event per biospecimen identifier per subject**（每个受试者的每个样本标识下、每一类事件的每一次发生，各一行） |
| Key 变量 | `STUDYID, USUBJID, BEREFID, BETERM, BESTDTC` |
| 是否有 `--SEQ` | **有**，`BESEQ` 为 Req，必须在受试者内唯一 |
| 典型记录量级 | 中等：一份样本通常 2–8 条生命周期事件；一个 1000 人研究常见数千到数万条，一般少于 LB，但可能多于受试者数很多倍 |
| 排序 | 常按 `USUBJID, BEREFID, BESTDTC, BESEQ` 排序 |
| 变量前缀 | `BE` |
| 标准变量数 | 25 个（含 Perm 变量） |

**“one record per instance”怎么理解**：同一个样本可以经历多次同类事件。例如一份血浆在入库前冻存、出库时又冻存，两次冻存就是两个 instance，各建一行；两次运输也是两行。行与行之间靠 `BESEQ` 保证记录唯一，靠 `BEREFID + BETERM + BESTDTC` 在业务上区分“哪件样本、哪类事件、哪一次”。

**Key 为什么没有 `BESEQ`**：官方 Key 用业务键描述唯一性，`STUDYID + USUBJID + BEREFID + BETERM + BESTDTC` 已能定位“某受试者某样本某类事件在某个开始时间的一次发生”。但实际提交时仍必须有 `BESEQ`，并在受试者内唯一；如果同一秒内同一事件重复发生（极少见），要靠 `BESEQ` 才能区分。不要把 `BESEQ` 当成 Key 的替代品，也不要把 Key 当成“可以不要 `BESEQ`”。

**“什么进、什么不进”一句话**：样本的生命周期动作进 BE；样本的测量结果进 BS；样本的父子关系进 RELSPEC；样本的基因组/细胞表型结果进 GF/CP；受试者的临床事件进 AE/CE/MH/DS。

**关于 EPOCH、TAETORD**：v3.4 的 BE 变量表里**没有** `EPOCH`、`TAETORD`、`BESTRF` 等元素。不要因为 AE 有这些变量就照搬到 BE；BE 的时间线以 `BESTDTC`/`BEENDTC` 和 `BEDTC` 为主，若项目确实需要阶段信息，应通过 `VISITNUM`/`VISIT` 或 SUPPBE 表达，并在 define 中说明，不能私加标准变量名以外的列。

**关于 `VISITNUM` 的边界**：采集事件通常能对应一次访视，填 `VISITNUM`；离心、分装、冻存、运输往往发生在访视之后，未必属于某个临床访视，可以留空。不要为了“每行都有访视”而把处理事件的 `VISITNUM` 硬填成采集访视，否则审阅者会误以为处理也发生在访视现场。

---

## 3. 变量逐个说明

以下严格按 SDTMIG v3.4 的 `v34_BE.txt` 顺序列出 **全部 25 个变量**，`Type`、`Role`、`Core` 与源表逐行一致，`Perm` 变量一个不省。为便于阅读按角色分组，组内顺序与源表一致。

### 3.1 标识类（Identifier，8 个）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| STUDYID | Study Identifier | Char | Identifier | Req | 研究编号 | 全研究统一的研究标识，所有域必须一致；通常与 DM 的 `STUDYID` 完全相同。 |
| DOMAIN | Domain Abbreviation | Char | Identifier | Req | 固定值 `BE` | 本域两字母缩写，固定填 `BE`；即使拆成多个物理文件也不能改。 |
| USUBJID | Unique Subject Identifier | Char | Identifier | Req | 全研究唯一 | 受试者唯一标识，必须能在 [[DM_人口学]] 中找到；样本属于哪位受试者，靠它关联。 |
| SPDEVID | Sponsor Device Identifier | Char | Identifier | Perm | 申办方设备编号 | 当样本事件涉及申办方定义的采集/处理设备时填写设备标识；多数样本管理场景为空，不要拿它当样本 ID。 |
| BESEQ | Sequence Number | Num | Identifier | Req | 任意有效整数 | 域内序号，在**受试者内唯一**；常按事件发生时间或录入顺序编号，用于区分同一业务键下的重复记录。 |
| BEGRPID | Group ID | Char | Identifier | Perm | 自由文本/编号 | 把同一批处理、同一次运输或同一组相关事件串起来；例如一次离心同时处理 6 管样本，可用同一个 `BEGRPID` 标识这批操作。它不能替代 `BECAT`。 |
| BEREFID | Reference ID | Char | Identifier | Exp | 样本唯一标识 | **BE 的核心关联键**：标识事件作用在哪件样本上。必须与 BS 的 `BSREFID`、GF 的 `GFREFID`、CP 的 `CPREFID`、LB 的 `LBREFID`、RELSPEC 的 `REFID` 使用同一套样本编号规则。 |
| BESPID | Sponsor-Defined Identifier | Char | Identifier | Perm | 申办方自定义 | CRF 行号、样本管理系统的内部流水号、条码号等；用于回溯原始记录，不要求跨域一致。 |

> `BEREFID` 是 BE 的“生命线”。没有它，事件就不知道发生在哪件样本上，BS/GF/CP/LB 也无法回溯。建议在项目启动时先定一份样本编号规范（例如 `SP-001`、`SP-001.1`、`SP-001.DNA`），全研究统一使用。

### 3.2 主题与同义类（Topic / Synonym Qualifier，3 个）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| BETERM | Reported Term for the Biospecimen Event | Char | Topic | Req | 自由文本 | **报告术语原文**，描述发生了什么，如 `BLOOD COLLECTION`、`CENTRIFUGATION`、`ALIQUOTING`、`FREEZING`、`SHIPMENT TO CENTRAL LAB`、`DNA EXTRACTION`。BE 的 Topic 是它，不是 `BETESTCD`（BE 没有测试代码）。 |
| BEMODIFY | Modified Reported Term | Char | Synonym Qualifier | Perm | 自由文本 | 为编码或统一表述而修改后的术语；修改必须有 SOP 依据并可追溯。不要拿它放词典编码结果，编码结果是 `BEDECOD`。 |
| BEDECOD | Dictionary-Derived Term | Char | Synonym Qualifier | Perm | C124297（BEDECOD 专用 CT） | 由 `BETERM`（或 `BEMODIFY`）映射得到的标准事件术语。它让不同中心的不同写法归一到同一术语，便于汇总。若 CT 中没有合适术语，宁可留空并在 define 说明，也不要自造编码值。 |

> **`BETERM` vs `BEDECOD`**：前者是“现场怎么说”，后者是“标准怎么说”。例如现场写 `SPUN DOWN BLOOD`，`BETERM` 保留原文，`BEDECOD` 映射为 `CENTRIFUGATION`。两者不是二选一：`BETERM` 必填，`BEDECOD` 在有词典映射时填写。

### 3.3 分组类（Grouping Qualifier，2 个）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| BECAT | Category for Biospecimen Event | Char | Grouping Qualifier | Perm | 申办方定义，常用 `COLLECTION`、`PROCESSING`、`STORAGE`、`SHIPMENT`、`DESTRUCTION` | 事件大类。它回答“这是生命周期哪一阶段的事件”，是 BE 汇总和审阅的第一层分组。建议全研究使用固定取值集合并写入 define。 |
| BESCAT | Subcategory for Biospecimen Event | Char | Grouping Qualifier | Perm | 申办方定义 | `BECAT` 下的细分，如 `PROCESSING` 下再分 `CENTRIFUGATION`、`ALIQUOTING`、`EXTRACTION`；`SHIPMENT` 下再分 `DOMESTIC`、`INTERNATIONAL`。不要与 `BETERM` 重复到完全同义。 |

**`BECAT`/`BESCAT` 的使用边界**：它们是**事先定义**的分类，不是事后根据结果打的标签。若项目只用 `BETERM` 而不分类，至少要在 define 中说明；若分类，必须保证同一类事件在全研究内归类一致，不能一会儿把离心放 `PROCESSING`、一会儿放 `LAB`。

### 3.4 记录限定类（Record Qualifier，3 个）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| BELOC | Anatomical Location of Event | Char | Record Qualifier | Perm | C74456（LOC） | 事件涉及的**解剖部位**，如采血在 `ARM`、活检在 `LIVER`。它描述“人身上的位置”，不是冰箱、液氮罐、运输箱等存储位置；存储位置应放 SUPPBE 或样本管理系统，不要塞进 `BELOC`。 |
| BEPARTY | Accountable Party | Char | Record Qualifier | Perm | 自由文本/申办方定义 | 对这次事件负责的主体，如 `SITE`、`SPONSOR`、`CENTRAL LAB`、`COURIER`、`BIOREPOSITORY`。它回答“谁对这一步负责”，不是“谁操作了仪器”。 |
| BEPRTYID | Identification of Accountable Party | Char | Record Qualifier | Perm | 自由文本/编号 | `BEPARTY` 的具体标识，如中心编号 `SITE-01`、实验室编号 `LAB-02`、快递公司编号 `COURIER-07`。与 `BEPARTY` 配套使用，单独填 ID 而不填类别会让审阅者无法解释。 |

> **`BELOC` 与“储存位置”的区别**：`BELOC` 是解剖位置（`ARM`、`LIVER`），不是 `FREEZER-3`、`TANK-2`、`ROOM-210`。把储存设备编号写进 `BELOC` 是 BE 的典型错误之一；如果项目确实要追踪储存位置，应在 SUPPBE 中用 `QNAM` 定义补充变量，并在 define 中声明。

### 3.5 时间类（Timing，9 个）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| VISITNUM | Visit Number | Num | Timing | Exp | 访视编号 | 与事件相关的临床访视数值编号；采集事件通常有，处理/储存/运输事件可能没有。不要为了完整性硬填。 |
| VISIT | Visit Name | Char | Timing | Perm | 访视名称 | `VISITNUM` 对应的访视名称，如 `SCREENING`、`WEEK 1`、`UNSCHEDULED 1`；应与 DM/SV 的访视命名一致。 |
| VISITDY | Planned Study Day of Visit | Num | Timing | Perm | 计划研究日 | 方案中该访视的计划研究日，以 `RFSTDTC` 为基准；它不是事件实际发生的研究日，实际研究日看 `BESTDY`。 |
| BEDTC | Date/Time of Specimen Collection | Char | Timing | Exp | ISO 8601 datetime or interval | **样本采集日期/时间**。注意：即使这一行记录的是离心、冻存、运输，`BEDTC` 仍然是“这份样本最初被采集”的时间，不是事件发生时间。它是把 BE 与 BS/LB/GF/CP 对齐的时间锚点。 |
| BESTDTC | Start Date/Time of Biospecimen Event | Char | Timing | Exp | ISO 8601 datetime or interval | **事件开始日期/时间**。采集事件可与 `BEDTC` 相同；处理、储存、运输、销毁事件则填写该动作实际开始的时间。允许部分日期，但不能补全。 |
| BEENDTC | End Date/Time of Biospecimen Event | Char | Timing | Exp | ISO 8601 datetime or interval | 事件结束日期/时间。瞬时事件（如一次冻存动作）可与 `BESTDTC` 相同或留空；跨时段事件（运输、长时间离心）应填写。不得早于 `BESTDTC`。 |
| BESTDY | Study Day of Start of Biospecimen Event | Num | Timing | Perm | 整数，无 0 | 事件开始日相对 DM 的 `RFSTDTC` 的研究日。计算基准是 `BESTDTC`，不是 `BEDTC`；`BESTDTC = RFSTDTC` 当天为 1，前一天为 -1，没有 0。 |
| BEENDY | Study Day of End of Biospecimen Event | Num | Timing | Perm | 整数，无 0 | 事件结束日相对 `RFSTDTC` 的研究日。`BEENDTC` 为空时不计算；与 `BESTDY` 同一套规则，同样没有 0。 |
| BEDUR | Duration of Biospecimen Event | Char | Timing | Perm | ISO 8601 duration | 事件持续时间，如 `PT15M`、`PT1H30M`、`P1DT4H`。只在 CRF/系统直接收集持续时间时填写；若已有 `BESTDTC`/`BEENDTC`，不要另行“算一个”与之可能矛盾的 `BEDUR`。 |

> **零基础提示：`BEDTC` 和 `BESTDTC` 到底差在哪？**
> 把样本想成一件快递：`BEDTC` 是“这件货最初是什么时候从发件人手里寄出的”（样本采集时间），`BESTDTC` 是“当前这条物流记录是什么时候发生的”（本次事件时间）。一份 3 月 1 日采集的血，3 月 2 日运输、3 月 4 日提取 DNA：三条记录的 `BEDTC` 都是 `2024-03-01T08:15`，但 `BESTDTC` 分别是 3 月 2 日、3 月 4 日。如果每条记录都把 `BEDTC` 填成当天，样本时间线就断了，BS/LB 也对不上。

> **旧模板/口误里的 `BESCSTDTC`、`BEADTC`、`BESPC`、`BEMETHOD`：v3.4 的 BE 源表没有这些变量。**
> 采集日期/时间用 `BEDTC`，事件起止用 `BESTDTC`/`BEENDTC`；样本类型属于样本属性，放在 BS 的 `BSSPEC`；检测方法也放在 BS 的 `BSMETHOD`。不要因为旧模板、PGx 早期版本或同事口头说法出现过这些名字，就给 `be.xpt` 加列。本章示例中的 `BETERM`/`BEDECOD` 取值仅用于演示结构，实际提交必须使用项目锁定的 CT 版本中的已发布值；CT 无对应值时按新术语流程申请，并在 define 中声明。

---

## 4. 关键派生规则

1. **一行代表一次事件发生，不是一件样本一行**。采集、离心、分装、冻存、运输、销毁是不同事件，各建一行；同一类事件发生两次（如两次冻存）也建两行。不要把整条生命周期压成一行，也不要把一次处理拆成多行重复记录。
2. **采集事件必须先有**。任何样本的第一条 BE 记录通常是采集事件，`BESTDTC` 与 `BEDTC` 相同或非常接近；后续处理事件才有“事件时间晚于采集时间”的情况。若一份样本没有采集事件却有处理事件，审阅者会质疑样本来源。
3. **`BEREFID` 的分配要全项目统一**。建议在样本采集时即赋予唯一 ID，后续分装、衍生样本再分配子 ID；`BEREFID` 不能在不同受试者之间重复，也不能同一件样本在不同域写成不同值。BE 的 `BEREFID`、BS 的 `BSREFID`、GF 的 `GFREFID`、CP 的 `CPREFID`、LB 的 `LBREFID`、RELSPEC 的 `REFID` 必须是同一套编号。
4. **新样本的产生要决定事件挂在哪件样本上**。例如全血 `SP-001` 离心后产生血浆 `SP-002`：离心事件可以记在源样本 `SP-001` 上，分装事件记在子样本 `SP-002` 上；DNA 提取产生 `SP-003`，提取事件记在 `SP-003` 上还是 `SP-001` 上，项目必须二选一并写进 spec。无论选哪种，RELSPEC 都要用 `PARENT` 记录父子关系，BE 不承担“家谱”职责。
5. **`BESEQ` 在受试者内唯一**。通常按 `BESTDTC` 时间顺序编号；同一时间多行时按业务顺序（采集→处理→储存→运输）编号。`BESEQ` 不是样本 ID，也不是事件代码，不能跨受试者复用同一套序号后不做区分。
6. **`BECAT`/`BESCAT` 先定值域再录数据**。建议在 spec 中固定 `COLLECTION`、`PROCESSING`、`STORAGE`、`SHIPMENT`、`DESTRUCTION` 五个大类，再用 `BESCAT` 细分。不要边录边造分类，否则同一事件在不同中心会落到不同类别。
7. **`BETERM` 保留原文，`BEDECOD` 负责归一**。`BETERM` 按 CRF/样本管理系统原文填写，保留拼写；`BEDECOD` 用 C124297 中的标准术语映射。映射规则、词典版本要写进 define；没有合适术语时留空并说明，不要硬编。
8. **`BEDTC` 全生命周期保持不变**。同一份样本的所有 BE 记录，`BEDTC` 都应等于该样本的采集时间；如果分装样本的采集时间继承自父样本，也要写父样本的采集时间，而不是分装时间。这样 BE 才能和 BS/LB 的 `BSDTC`/`LBDTC` 对齐。
9. **`BESTDTC`/`BEENDTC` 用 ISO 8601，部分日期不补全**。完整日期 `2024-03-01`，带时间 `2024-03-01T09:00`；只知道月份就写 `2024-03`。部分日期无法计算 `BESTDY`/`BEENDY`，应留空，不能猜成当月 1 日。
10. **`BESTDY`/`BEENDY` 以 `RFSTDTC` 为基准，且没有 0**。`BESTDTC = RFSTDTC` 当天为 1，前一天为 -1；`BEENDTC` 为空则 `BEENDY` 为空。注意基准是事件时间 `BESTDTC`，不是采集时间 `BEDTC`。
11. **`BEDUR` 只在直接收集时填**。若 CRF 直接问“这次离心持续多久”，填 `PT15M`；若只有起止时间，优先用 `BESTDTC`/`BEENDTC` 表达，不要另算一个可能与日期不一致的 `BEDUR`。若确实要派生，应在 define 的计算方法中写明算法。
12. **`BEPARTY` 与 `BEPRTYID` 成对使用**。`BEPARTY = SITE` 时 `BEPRTYID` 填中心编号；`BEPARTY = COURIER` 时填承运商编号；`BEPARTY = CENTRAL LAB` 时填实验室编号。只填类别不填 ID，或只填 ID 不填类别，都会降低可追溯性。
13. **与 BS 的键：`BEREFID = BSREFID`**。一件样本可以有多个 BE 事件和多条 BS 测量，两者是多对多的时间序列；关联时用 `USUBJID + BEREFID/BSREFID`，必要时再加 `BESTDTC`/`BSDTC` 和时间窗口。不要在 BE 里复制 BS 的结果值。
14. **与 RELSPEC 的键：`BEREFID = REFID`，父子看 `PARENT`/`LEVEL`**。RELSPEC 的 `REFID` 是当前样本，`PARENT` 是父样本，`LEVEL` 是层级。BE 记录每件样本自己的事件；RELSPEC 只描述“谁从谁来”。分装、衍生、混合三类场景都要同时考虑 BE 事件行和 RELSPEC 关系行。
15. **与 GF/CP/LB 的键：统一用 `--REFID` 关联**。GF 用 `GFREFID`，CP 用 `CPREFID`，LB 用 `LBREFID`；这些值都应等于 BE 的 `BEREFID`。若某项检测使用了混合样本（pool），`BEREFID` 指向 pool 的样本 ID，pool 与来源样本的关系用 RELSPEC 表达，不能把多个来源 ID 塞进一个 `BEREFID`。
16. **补充信息进 SUPPBE**。储存位置、冻融次数、设备编号、运输温度等如果变量表没有对应标准变量，放 SUPPBE，用 `RDOMAIN = BE`、`IDVAR = BESEQ`、`IDVARVAL` 关联；不要直接给 `be.xpt` 加非标列。

---

## 5. 与其他域的关系

- **与 [[DM_人口学]]**：`USUBJID` 必须存在于 DM；`BESTDY`/`BEENDY` 依赖 DM 的 `RFSTDTC`。若受试者未接受治疗、`RFSTDTC` 为空，研究日无法计算，应留空并在 define 说明。DM 的 `ARMCD`、`SITEID` 也常用于解释样本处理中心的差异。
- **与 [[BS_生物样本发现]]（BE↔BS 互链）**：BE 记录样本“经历了什么”，BS 记录样本“测出来是什么”。两者通过 `BEREFID = BSREFID` 关联：一份血浆可以先有采集、离心、冻存、运输四条 BE，再有体积、溶血、DNA 浓度等多条 BS。BE 的 `BEDTC` 与 BS 的 `BSDTC` 都指向同一次采集，应能对上；BE 的 `BESTDTC` 则是处理时间，不要拿它当 BS 的检测时间。
- **与 [[RELSPEC_相关样本_v3.4]]**：RELSPEC 是样本家谱，BE 是样本履历。全血 → 血浆 → DNA 的链条，RELSPEC 用 `REFID`/`PARENT`/`LEVEL` 表达；BE 则在每件样本上记录采集、离心、分装、提取等事件。两者都用样本 ID，但 RELSPEC 不记录事件时间，BE 不记录父子关系，不能互相替代。v3.3 项目没有正式 RELSPEC，只能用 RELREC/SUPP 变通；v3.4 项目应直接用 RELSPEC。
- **与 [[GF_基因组学发现]]**：GF 的 `GFREFID` 指向被测样本，应与 BE 的 `BEREFID` 一致；GF 的 `GFDTC` 是样本采集时间，可与 BE 的 `BEDTC` 对齐。BE 可解释“为什么 GF 结果缺失/延迟”（如运输延误、DNA 提取失败），但不要把 GF 的变异结果写进 BE。
- **与 [[CP_细胞表型发现]]**：CP 的 `CPREFID` 同样应等于 `BEREFID`；CP 关注细胞表型/标志物表达，BE 关注样本处理（如 PBMC 分离、冻存、复苏）。复苏、冻存等事件在 BE，复苏后的细胞表型在 CP；两者时间线要能对上。
- **与 [[LB_实验室检查]]**：LB 的 `LBREFID` 是样本 ID，`LBSPEC` 是样本类型；BE 的 `BEREFID` 与 `LBREFID` 应一致。LB 记录临床化验结果，BE 记录样本处理事件；不要把“离心 10 分钟”写进 LB，也不要把“ALT 升高”写进 BE。
- **与 [[SUPP_补充限定]]（SUPPBE）**：储存位置、冻融次数、运输温度、设备校准、样本库货架号等非标信息放 SUPPBE；关联键是 `RDOMAIN = BE`、`USUBJID`、`IDVAR = BESEQ`、`IDVARVAL = BESEQ 值`。`QNAM` 不超过 8 字符，`QLABEL` 写清含义。
- **与 [[RELREC_记录关系]]**：当一条 BE 记录需要与某条 AE、某条 LB、某条运输记录建立“记录—记录”关系，而 `--REFID` 不足以表达时，用 RELREC。RELREC 不替代 RELSPEC：前者是记录关系，后者是样本关系。
- **与 [[AE_不良事件]] / [[CE_临床事件]]**：样本处理事故（如冷链中断）本身不是受试者 AE；只有研究者判断该事故导致受试者受到伤害时，才另建 AE。BE 记录事故，AE 记录受试者事件，两者可用 RELREC 关联。

---

## 6. 完整示例记录

下面演示受试者 `ABC-001-001` 的一份全血 `SP-001` 及其衍生样本的生命周期。假设 `RFSTDTC = 2024-03-01`（首次给药），第 1 次访视采集全血；`SP-002` 是血浆分装，`SP-003` 是 DNA。共 6 条 BE 记录。

| STUDYID | DOMAIN | USUBJID | BESEQ | BEREFID | BESPID | BECAT | BETERM | BEDECOD | BELOC | BEPARTY | BEPRTYID | VISITNUM | BEDTC | BESTDTC | BEENDTC | BESTDY | BEENDY | BEDUR |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| ABC-001 | BE | ABC-001-001 | 1 | SP-001 | SAMP-01 | COLLECTION | BLOOD COLLECTION | COLLECTION | ARM | SITE | SITE-01 | 1 | 2024-03-01T08:15 | 2024-03-01T08:15 | 2024-03-01T08:20 | 1 | 1 | PT5M |
| ABC-001 | BE | ABC-001-001 | 2 | SP-001 | SAMP-01 | PROCESSING | CENTRIFUGATION | CENTRIFUGATION |  | SITE | SITE-01 |  | 2024-03-01T08:15 | 2024-03-01T09:00 | 2024-03-01T09:15 | 1 | 1 | PT15M |
| ABC-001 | BE | ABC-001-001 | 3 | SP-002 | SAMP-02 | PROCESSING | ALIQUOTING | ALIQUOTING |  | SITE | SITE-01 |  | 2024-03-01T08:15 | 2024-03-01T09:20 | 2024-03-01T09:40 | 1 | 1 | PT20M |
| ABC-001 | BE | ABC-001-001 | 4 | SP-002 | SAMP-02 | STORAGE | FREEZING | FREEZING |  | SITE | SITE-01 |  | 2024-03-01T08:15 | 2024-03-01T09:45 | 2024-03-01T09:50 | 1 | 1 | PT5M |
| ABC-001 | BE | ABC-001-001 | 5 | SP-002 | SAMP-02 | SHIPMENT | SHIPMENT TO CENTRAL LAB | SHIPMENT |  | COURIER | COURIER-07 |  | 2024-03-01T08:15 | 2024-03-02T10:00 | 2024-03-03T14:00 | 2 | 3 | P1DT4H |
| ABC-001 | BE | ABC-001-001 | 6 | SP-003 | SAMP-03 | PROCESSING | DNA EXTRACTION | EXTRACTION |  | CENTRAL LAB | LAB-02 |  | 2024-03-01T08:15 | 2024-03-04T11:00 | 2024-03-04T12:30 | 4 | 4 | PT1H30M |

**这个例子在演示什么**：

- 行 1：采集事件，`BEDTC = BESTDTC = 2024-03-01T08:15`，`BELOC = ARM` 表示采血部位；`VISITNUM = 1` 对应第 1 次访视。
- 行 2：离心事件发生在源样本 `SP-001` 上，`BEDTC` 仍是采集时间 08:15，`BESTDTC` 是离心开始时间 09:00；`VISITNUM` 留空，因为处理发生在访视之后。
- 行 3：分装事件记在子样本 `SP-002`（血浆）上，`BESTDTC` 09:20；`BEDTC` 仍继承原始采集时间 08:15。
- 行 4：冻存事件仍记在 `SP-002`，`BESTDTC` 09:45，`BEDUR = PT5M`。
- 行 5：运输事件跨两天，`BESTDTC = 2024-03-02T10:00`、`BEENDTC = 2024-03-03T14:00`，所以 `BESTDY = 2`、`BEENDY = 3`，`BEDUR = P1DT4H`；责任方是承运商 `COURIER-07`。
- 行 6：DNA 提取事件记在衍生样本 `SP-003` 上，`BESTDTC = 2024-03-04T11:00`，`BESTDY = 4`；`BEPARTY = CENTRAL LAB`、`BEPRTYID = LAB-02`。RELSPEC 中用 `REFID = SP-003`、`PARENT = SP-001`、`LEVEL = 2` 表达 DNA 来自全血。
- 六行的 `BEDTC` 全部相同，这是 BE 最关键的一致性检查点；如果哪一行 `BEDTC` 变成了当天，说明把采集时间和事件时间混了。

如果项目还要记录销毁事件，可再加一行：`BEREFID = SP-002`、`BECAT = DESTRUCTION`、`BETERM = SAMPLE DESTRUCTION`、`BESTDTC = 2024-06-30T09:00`、`BEDTC = 2024-03-01T08:15`，`BEPARTY = BIOREPOSITORY`。这能完整展示样本从采集到销毁的闭环。

---

## 7. 常见错误与 Pinnacle 21 常报问题

1. **`BEREFID` 为空或不一致**：`BEREFID` 是 Exp，缺失会让事件无法挂到样本上；更常见的是 BE 的 `BEREFID` 与 BS 的 `BSREFID`、GF 的 `GFREFID` 写成两套编号，导致跨域对不上。P21 常见提示大意是“必需/预期变量缺失”或“跨域 ID 不一致”。
2. **`BETERM` 为空**：`BETERM` 是 Topic、Req，必须有值。只填了 `BEDECOD` 而没有原文，或只写了一个内部代码，都不合格。
3. **把处理日期填进 `BEDTC`**：这是 BE 最高频的错误。`BEDTC` 是样本采集时间，不是事件时间；离心、冻存、运输行的 `BEDTC` 应保持原始采集时间，否则 BE 与 BS/LB 的时间线断裂。
4. **`BESTDTC` 与 `BEENDTC` 顺序颠倒**：运输结束早于开始、离心结束早于开始，常见于跨时区或手工录入。P21 常见提示大意是“结束日期早于开始日期”。
5. **`BESTDY` 按 `BEDTC` 计算或用错基准**：`BESTDY` 应基于 `BESTDTC` 相对 `RFSTDTC`；若按采集时间算，运输行的研究日会全部变成 1。也有项目把 `BESTDTC = RFSTDTC` 算成 0，P21 常见提示大意是“--DY 不应为 0”或“与日期不一致”。
6. **`BECAT` 缺失或取值混乱**：同一类离心事件在不同中心分别写成 `PROCESSING`、`LAB`、`SAMPLE HANDLING`，无法汇总。应在 spec 中固定值域，并在 define 中声明。
7. **把临床事件写进 BE**：如 `BETERM = HEADACHE`、`BETERM = HOSPITALIZATION`。这些是受试者事件，应进 AE/HO；BE 只写样本事件。
8. **把 BS 结果写进 BE**：如 `BETERM = DNA CONCENTRATION 55 NG/UL`。浓度是 BS 的 `BSORRES`，BE 只记录“DNA 提取”这个动作。
9. **`BELOC` 填成储存位置**：`BELOC = FREEZER-3`、`BELOC = TANK-2`。`BELOC` 是解剖部位（`ARM`、`LIVER`），储存位置应放 SUPPBE。
10. **`BEPARTY` 与 `BEPRTYID` 不配套**：只填 `SITE` 不填中心号，或只填 `LAB-02` 不填类别；审阅者无法知道 `LAB-02` 是中心实验室还是本地实验室。
11. **`BESEQ` 在受试者内重复**：不同样本用了相同序号且没有其他区分，P21 常见提示大意是“--SEQ 在受试者内不唯一”。应按时间或样本重新编号。
12. **`BEDUR` 与起止时间矛盾**：`BESTDTC = 09:00`、`BEENDTC = 09:15`，却写 `BEDUR = PT30M`。若 `BEDUR` 是直接收集的，应核对来源；若是派生的，应与日期一致。
13. **部分日期被补全**：CRF 只记录 `2024-03`，提交成 `2024-03-01`。这会造成虚假精确，且 `BESTDY` 可能算错。
14. **给 BE 擅自加列**：如 `BEEVAL`、`BESTRESC`、`BESTRESN`、`BEDEVICE`。BE 是 Events 域，不是 Findings 域；结果类变量不属于 BE。非标信息进 SUPPBE。
15. **在 v3.3 项目中提交 `be.xpt`**：v3.3 主 IG 没有 BE 正式域，强行提交会被审阅者质疑版本混用；v3.3 只能用 PGx 规范或变通方案，并明确声明。
16. **`VISITNUM` 硬填到处理/运输行**：处理发生在访视之后却填了采集访视，导致“访视现场离心”的误解。没有对应访视时留空是允许的。
17. **`BEDECOD` 未声明词典/版本**：使用了 C124297 的术语却没有在 define 中写清 CT 版本，或数据用一个版本、define 写另一个版本。P21 常见提示大意是“值不在 codelist 中”或“外部 codelist 未声明”。

**提交前自查顺序**：先查 Key 与 `BESEQ`（`STUDYID + USUBJID + BESEQ` 是否唯一），再查三个必填（`BETERM`、`BESTDTC`、`BEDTC` 是否有值），然后查 `BEDTC` 是否全样本一致、`BESTDTC`/`BEENDTC` 顺序是否正确，最后查跨域键（`BEREFID` 是否等于 BS/GF/CP/RELSPEC 的样本 ID）。这个顺序能一次扫掉 BE 最常见的错误。

---

## 8. v3.4 与 v3.3 差异（对照）

**v3.4 基线**：BE 在 SDTMIG v3.4（对应 SDTM v2.0）中是正式的 **Events 域**，数据集 `be.xpt`，结构为“每个受试者的每个样本标识下、每类事件的每次发生一行”，Key 为 `STUDYID, USUBJID, BEREFID, BETERM, BESTDTC`，共 **25 个标准变量**。它把样本采集、处理、储存、运输、销毁等生命周期事件标准化，并用 `BEREFID` 与 BS、GF、CP、LB、RELSPEC 打通。

| 变化 | v3.3 | v3.4 | 影响 |
|---|---|---|---|
| 域可用性 | BE 不在 SDTMIG v3.3 主 IG 的正式域清单中；只在 **SDTMIG-PGx v1.0** 中定义，v3.3 正文引用 PGx 的 BE/BS 示例 | BE 并入 v3.4 主 IG，成为正式 Events 域 | v3.3 项目不能按主 IG 提交 `be.xpt`；v3.4 项目应正式提交 |
| 结构/Key | 无主 IG 规范表；PGx 中为样本事件结构 | One record per instance per biospecimen event per biospecimen identifier per subject；Key 为 `STUDYID, USUBJID, BEREFID, BETERM, BESTDTC` | 项目需按 v3.4 结构建行，不能沿用“一件样本一行”的内部台账 |
| 变量集 | 主 IG 无 25 变量表；PGx 变量集与 v3.4 基本一致 | 25 个变量，含 `BEREFID`（Exp）、`BEDTC`（Exp）、`BESTDTC`/`BEENDTC`（Exp）、`BEPARTY`/`BEPRTYID` | 按 v3.4 变量表逐列建 spec，不要漏 `BEPARTY`/`BEPRTYID` |
| 主题/编码 | `BETERM` 为 Topic | 同左；`BEDECOD` 使用 C124297 | 需要建立 `BETERM → BEDECOD` 映射并声明 CT 版本 |
| 时间 | `BEDTC` 与 `BESTDTC` 的区分已在 PGx 中提出 | 主 IG 明确 `BEDTC` 是采集时间、`BESTDTC` 是事件时间 | 升级时最容易出错的是把两者混用，需重点核查 |
| 关系结构 | v3.3 主 IG 无 RELSPEC；正文 PGx 示例出现 `relspec.xpt` | RELSPEC 成为 v3.4 正式 Relationship 域 | v3.4 用 RELSPEC 表达样本家谱；v3.3 只能用 RELREC/SUPP 变通 |
| CT/版本声明 | 旧 CT 包；`SDTMIGVER` 为 3.3、`SDTMVER` 为 1.7 | v3.4 CT 包；`SDTMIGVER = 3.4`、`SDTMVER = 2.0` | define 与数据集元数据必须同步升级 |

**从 3.3 升级到 3.4 的动作**：

1. **确认域清单**：把 `be.xpt` 加入提交包，更新 define 的域列表和数据集 Label（Biospecimen Events）。
2. **重建样本 ID 体系**：为每件样本分配全项目唯一的 `BEREFID`，并确保它与 BS/GF/CP/LB/RELSPEC 使用同一套编号；这是升级能否成功的关键。
3. **把内部样本台账映射为事件行**：采集、离心、分装、冻存、运输、销毁逐条建行，补 `BECAT`、`BETERM`、`BESTDTC`、`BEENDTC`、`BEPARTY`、`BEPRTYID`；`BEDTC` 统一填原始采集时间。
4. **建立 `BETERM → BEDECOD` 映射**：按 C124297 做术语归一，无法映射的留空并说明。
5. **补 RELSPEC**：用 `REFID`/`PARENT`/`LEVEL` 记录父样本、子样本、混合样本关系，替换 v3.3 时代的 RELREC/SUPP 变通。
6. **更新版本声明与 CT**：`SDTMIGVER = 3.4`、`SDTMVER = 2.0`，define 的外部 codelist 写清 CT 包版本；用 v3.4 规则重跑 P21。
7. **不要混用**：v3.3 项目不要提交 `be.xpt` 或 `relspec.xpt`；如果必须表达样本事件，应按 SDTMIG-PGx 或项目与监管沟通的方案执行，并在 define/cSDRG 中写明，不能假装它是 v3.3 主 IG 域。

---

## 相关笔记

- [[00_SDTM教程总索引]]
- [[03_域的分类与数据集结构]]
- [[04_变量角色与Core属性]]
- [[05_变量命名与派生规则]]
- [[06_日期时间与ISO8601]]
- [[07_受控术语与编码]]
- [[BS_生物样本发现]]
- [[RELSPEC_相关样本_v3.4]]
- [[GF_基因组学发现]]
- [[CP_细胞表型发现]]
- [[DM_人口学]]
- [[LB_实验室检查]]
- [[AE_不良事件]]
- [[CE_临床事件]]
- [[SUPP_补充限定]]
- [[RELREC_记录关系]]
- [[09_DefineXML与Pinnacle21]]
- [[10_版本差异_v3.3与v3.4]]
