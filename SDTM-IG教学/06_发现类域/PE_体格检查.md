---
title: PE 体格检查（Physical Examination）
tags:
  - SDTM
  - SDTMIG34
  - 发现类
  - PE
category: 发现类域
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
related:
  - "[[00_SDTM教程总索引]]"
  - "[[LB_实验室检查]]"
  - "[[VS_生命体征]]"
  - "[[MH_病史]]"
  - "[[AE_不良事件]]"
  - "[[SUPP_补充限定]]"
created: 2026-12-06
---

# PE 体格检查（Physical Examination）

> 一句话：PE 装的是“**全身体格检查**”看到的宏观结果——按**体系统**逐项记录“正常 / 异常”，异常再按条拆开、写清部位和性质。
>
> 读者定位：零基础。读完能看懂 PE 的 spec，能判断一次体检该拆成几行、`PEORRES` 和 `PESTRESC` 各放什么、以及为什么“没查”也要占一行。
> 版本：SDTMIG v3.4（对应 SDTM v2.0）；与 v3.3 的差异见第 8 节。

分类：发现类域 ｜ 总索引：[[00_SDTM教程总索引]] ｜ 相关：[[LB_实验室检查]]、[[VS_生命体征]]、[[MH_病史]]、[[AE_不良事件]]、[[SUPP_补充限定]]

---

## 1. 用途与适用场景

PE 是 **Findings（发现类）** 域，描述“医生用眼睛看、用手摸、用手指叩、用耳朵听”得到的体检结论。它是**宏观筛查性质**的：从头到脚过一遍，每个体系统给一个“正常/异常”的判断；发现异常时，再记录异常的原始描述、部位、侧别、检查方法，必要时做词典编码。

**什么时候用 PE**：

- 方案要求“全身体格检查（general physical examination）”，CRF 按 HEAD、ENT、SKIN、HEART、LUNGS、ABDOMEN、EXTREMITIES 等体系统逐项勾选。
- 体检发现异常，需要作为“发现（finding）”长期追踪（例如每次访视都记录同一处皮疹的变化）。
- 体检“没做”或“某个系统没查”，也需要用 `PESTAT = NOT DONE` + `PEREASND` 明确表达，而不是留空让人猜。

**什么时候不用 PE**（这是新手最容易放错的地方）：

| 数据 | 应该去 | 原因 |
|---|---|---|
| 身高、体重、BMI、体温、血压、脉搏、呼吸 | [[VS_生命体征]] | 这些是**可测量的数值型生命体征**，有标准单位与正常范围 |
| 血常规、生化、尿常规 | [[LB_实验室检查]] | 来自检验科的样本分析结果 |
| 心电图参数与 ECG 判读 | [[EG_心电图检查]] | 专门的电生理检查 |
| 眼底、视力、眼压 | [[OE_眼科检查]] | 目标器官的专项检查 |
| 心脏超声、射血分数 | [[CV_心血管系统发现]] | 治疗相关的专项系统评估 |
| 神经系统查体（反射、肌力、感觉） | [[NV_神经系统发现]] | 专项系统评估 |
| 呼吸系统专项（肺功能、听诊明细） | [[RE_呼吸系统发现]] | 专项系统评估 |
| 入组前就存在的疾病（高血压病史、手术史） | [[MH_病史]] | 是“病史事件”，不是本次体检的观察 |
| 本次体检发现的新发异常，且按 AE 报告 | [[AE_不良事件]] | 一旦作为 AE 收集，主体进 AE；PE 只保留“检查所见”这一层，两者用 [[RELREC_记录关系]] 或 [[CO_评论]] 关联 |

> **零基础提示：PE 到底一行是什么？**
> PE 的一行 = “**某次访视、某个体系统（或某个具体异常）**的一次检查结论”。如果 SKIN 系统查出一个痤疮、一个皮炎、一处左臂皮疹，那是 **3 行**，不是 1 行；如果 HEAD、ENT、HEART 都正常，那也是 **3 行**，每行 `PEORRES = NORMAL`。所以一次“全身体检正常”通常会产出 5～15 行，而不是 1 行。

---

## 2. 数据集结构

| 项目 | 内容 |
|---|---|
| 所属类别 | Findings（发现类） |
| 数据集文件 | `pe.xpt` |
| 数据集 Label | Physical Examination |
| 结构（one record per …） | **One record per body system or abnormality per visit per subject**（每个受试者、每次访视、每个体系统或每个异常一行） |
| Key 变量 | `STUDYID, USUBJID, PESEQ`（部分 define 写 `STUDYID, USUBJID, PESEQ, PETESTCD`） |
| 是否有 `--SEQ` | **有**，`PESEQ` 为 Req，受试者内唯一 |
| 典型记录量级 | 受试者数 × 访视数 × 体系统数（约 8～15），异常多时线性增加；III 期研究常见几万到十几万行 |
| 排序 | 通常按 `USUBJID`、`VISITNUM`、`PESEQ` 排序 |
| 变量前缀 | `PE` |

**一句话判断**：数据是“**全身体格检查**”的结论（正常/异常/未查），就进 PE；是“某个器官的专项检查”或“可测量的数值”，就去对应的系统域或 VS/LB。

---

## 3. 变量逐个说明

按原文规范表顺序，共 **30 个变量**（含全部 `Perm` 变量）。分组只是为了阅读方便，顺序未改动。

### 3.1 标识类（Identifier）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| STUDYID | Study Identifier | Char | Identifier | Req | 研究编号 | 全研究统一；所有域必须一致 |
| DOMAIN | Domain Abbreviation | Char | Identifier | Req | 固定值 `PE` | 本域缩写，每行都填 `PE` |
| USUBJID | Unique Subject Identifier | Char | Identifier | Req | 全研究唯一 | 与 [[DM_人口学]] 完全一致，跨域连接的主键 |
| PESEQ | Sequence Number | Num | Identifier | Req | 正整数 | 受试者内唯一，用来保证记录唯一性与排序；**不是**访视内的“第几个系统” |
| PEGRPID | Group ID | Char | Identifier | Perm | 自由文本 | 把同一“检查组”的若干记录串起来（例如同一次体检的全部系统，或同一组复检）；通常不用 |
| PESPID | Sponsor-Defined Identifier | Char | Identifier | Perm | 自由文本 | 申办方自定义编号，最常见的是 **CRF 行号**；同一体系统内有多条异常时，用它区分“第 1 条、第 2 条” |

> `PESEQ` 是技术序号（保证唯一），`PESPID` 是业务编号（对应 CRF 上的行）。二者不能互相替代：一个受试者可以没有 `PESPID`，但绝不能没有 `PESEQ`。

### 3.2 主题、类别与编码（Topic / Grouping / Record Qualifier）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| PETESTCD | Body System Examined Short Name | Char | Topic | Req | `*`，如 `HEAD`、`ENT`、`SKIN`、`HEART`、`PHYSEXAM` | 被检查部位的**短名**，≤8 字符、不能以数字开头、只能字母/数字/下划线；整份体检合并成一条时用 `PHYSEXAM` |
| PETEST | Body System Examined | Char | Synonym Qualifier | Req | `*`，如 `Head`、`Ear/Nose/Throat`、`Physical Examination` | `PETESTCD` 的**长名**，≤40 字符；整份体检合并成一条时为 `Physical Examination` |
| PEMODIFY | Modified Reported Term | Char | Synonym Qualifier | Perm | 自由文本 | 当 `PEORRES` 为了编码目的被改写时，改写后的文本放这里；一般不填 |
| PECAT | Category for Examination | Char | Grouping Qualifier | Perm | `*`，如 `GENERAL` | 检查的大类；常用于把“全身体检”与“针对性体检”分开 |
| PESCAT | Subcategory for Examination | Char | Grouping Qualifier | Perm | `*` | `PECAT` 的再细分，例如 `GENERAL` 下再分 `SKIN` |
| PEBODSYS | Body System or Organ Class | Char | Record Qualifier | Perm | 词典 SOC，如 `Skin and subcutaneous tissue disorders` | 异常经词典（MedDRA）编码后的 **System Organ Class**；只有编码过的异常才填 |

> 注意 `PETESTCD` 描述的是“**查了哪个部位**”，`PEBODSYS` 描述的是“**异常属于哪个器官系统类**”。HEAD 正常时不需要 `PEBODSYS`；SKIN 查出痤疮时，`PETESTCD = SKIN`，`PEBODSYS = Skin and subcutaneous tissue disorders`。

### 3.3 结果与完成状态（Result / Record Qualifier）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| PEORRES | Verbatim Examination Finding | Char | Result Qualifier | Exp | 自由文本；正常时固定 `NORMAL` | 异常发现的**原始文字描述**；检查完成且无异常时写 `NORMAL`；未查时**必须为空**，并令 `PESTAT = NOT DONE` |
| PEORRESU | Original Units | Char | Variable Qualifier | Perm | `(UNIT)` | `PEORRES` 的单位；体检结论多为文字，通常为空（若记录“肿块 2 cm”之类才用） |
| PESTRESC | Character Result/Finding in Std Format | Char | Result Qualifier | Exp | 词典 PT 或 `PEORRES` 原值 | 标准化结果：编码过就是**词典 Preferred Term**，没编码就**等于** `PEORRES`；`PEORRES` 为空时它**必须为空** |
| PESTAT | Completion Status | Char | Record Qualifier | Perm | `(ND)`：`NOT DONE` | 表示“该体系统/该次体检没做”；只要有结果（`PEORRES`/`PESTRESC` 非空）就**必须为空** |
| PEREASND | Reason Not Examined | Char | Record Qualifier | Perm | 自由文本，如 `SUBJECT REFUSED` | 没做的原因，与 `PESTAT = NOT DONE` 配套使用 |

> `PEORRES` 与 `PESTRESC` 是“同一件事的两种写法”，**不是**“原值 vs 正常值”。正常体检：`PEORRES = NORMAL`、`PESTRESC = NORMAL`；异常且已编码：`PEORRES = ACNE`、`PESTRESC = Acne`（MedDRA PT）。

### 3.4 检查限定（位置、方法、标志、评价者）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| PELOC | Location of Physical Exam Finding | Char | Record Qualifier | Perm | `(LOC)`，如 `FACE`、`HANDS`、`ARM` | 异常的**解剖部位**，用 CT 的 Submission Value，不要写 `LEFT ARM` 这种混合文本 |
| PELAT | Laterality | Char | Variable Qualifier | Perm | `(LAT)`：`LEFT` / `RIGHT` / `BILATERAL` | 侧别；与 `PELOC` 配合表达“左臂”= `PELOC = ARM` + `PELAT = LEFT` |
| PEMETHOD | Method of Test or Examination | Char | Record Qualifier | Perm | `(METHOD)`，如 `PALPATION`、`PERCUSSION`、`AUSCULTATION`、`INSPECTION` | 检查方法；体检方法学信息，多数项目不逐条填 |
| PELOBXFL | Last Observation Before Exposure Flag | Char | Record Qualifier | Perm | `(NY)`：`Y` 或空 | 操作性派生标志：`RFXSTDTC` 之前**最后一条非缺失**记录标 `Y` |
| PEBLFL | Baseline Flag | Char | Record Qualifier | Perm | `(NY)`：`Y` 或空 | 申办方定义的基线标志；按 IG 仅为向后兼容保留，**权威基线在 ADaM** |
| PEEVAL | Evaluator | Char | Record Qualifier | Perm | `(EVAL)`，如 `INVESTIGATOR` | 给出该结论的人的角色；只有主观判断才需要 |

> `PELOBXFL` 与 `PEBLFL` 都是“基线类”标志，但语义不同：前者是机械规则（给药前最后一条非缺失），后者是方案/统计定义的基线。两者可以指向同一条记录，也可以不同。

### 3.5 时间类（Timing）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| VISITNUM | Visit Number | Num | Timing | Exp | 数值 | 访视编号，用于排序；必须与 [[SV_受试者访视]]/[[TV_试验访视]] 对得上 |
| VISIT | Visit Name | Char | Timing | Perm | 自由文本，如 `BASELINE` | 方案定义的访视名称 |
| VISITDY | Planned Study Day of Visit | Num | Timing | Perm | 整数 | 计划访视日（按方案），可为负数 |
| TAETORD | Planned Order of Element within Arm | Num | Timing | Perm | 整数 | 该评估所属元素在臂内的计划顺序，用于区分筛选期/治疗期/随访期 |
| EPOCH | Epoch | Char | Timing | Perm | `(EPOCH)` | 观察日期所属的试验阶段（SCREENING/TREATMENT/FOLLOW-UP） |
| PEDTC | Date/Time of Examination | Char | Timing | Exp | ISO 8601 | 体检日期/时间；只收集日期就写日期，**不要补 `T00:00`** |
| PEDY | Study Day of Examination | Num | Timing | Perm | 整数，无 0 | `PEDTC` 相对 `RFSTDTC` 的研究日 |

> **易混补充**：
> - `PETESTCD` / `PETEST`：短名/长名，必须成对且语义一致；`PETESTCD` 是 Topic，不能空。
> - `PEORRES` / `PESTRESC`：原始描述 vs 标准化结果；`PESTRESC` 是 Exp，**列必须存在**。
> - `PESTAT` / `PEREASND`：状态 vs 原因；`PESTAT` 非空时结果必须空。
> - `PESEQ` / `PESPID`：技术序号 vs CRF 行号。
> - `PELOC` / `PELAT`：部位 vs 侧别，拆成两个变量，不要合并。
> - `PEBODSYS`：**MedDRA SOC**，不是“检查的体系统”，也不是自由文本。
> - `PEORRESU`：体检结论基本不用单位，常年为空，但列可以存在。

---

## 4. 关键派生规则

1. **记录何时创建**：只要方案规定做全身体检，每次访视就要为**每个被检查的体系统**建一条记录；某系统查出多个独立异常，则**一个异常一条**（用 `PESPID` 区分）。整个体检合并成一条时，`PETESTCD = PHYSEXAM`、`PETEST = Physical Examination`。
2. **`PETESTCD` / `PETEST` 映射**：从 CRF 的体系统勾选项映射到短名/长名，短名统一**大写、无空格、≤8 字符**。常见映射：`HEAD`/`Head`、`ENT`/`Ear/Nose/Throat`、`SKIN`/`Skin`、`HEART`/`Heart`、`LUNGS`/`Lungs`、`ABDOMEN`/`Abdomen`、`EXTREMITIES`/`Extremities`、`RECTAL`/`Rectum`。
3. **`PEORRES` 的三态**：
   - 查了、正常 → `PEORRES = NORMAL`（固定大写写法，不要写 `WNL`、`NORMAL/NEGATIVE`、`未见异常`）；
   - 查了、异常 → `PEORRES` = CRF 上的原始描述（如 `ACNE`、`SKIN RASH`）；
   - 没查 → `PEORRES` 为空 + `PESTAT = NOT DONE` + `PEREASND`。
4. **`PESTRESC` 派生**：先做词典编码（通常 MedDRA），编码成功则 `PESTRESC` = 词典 **Preferred Term**；未编码则 `PESTRESC` **直接复制 `PEORRES`**。`PEORRES` 为空时，`PESTRESC` 必须为空（IG 明文规定）。
5. **`PEBODSYS` 派生**：只在编码过的异常记录上填，取 MedDRA 的 **System Organ Class**（如 `Skin and subcutaneous tissue disorders`）。正常记录和未查记录都不填。
6. **`PELOC` / `PELAT` 派生**：把 CRF 的“左前臂”“右小腿”拆成 `PELOC`（`(LOC)` Submission Value，如 `ARM`、`LEG`）+ `PELAT`（`LEFT`/`RIGHT`/`BILATERAL`）。不要把左右写进 `PELOC`。
7. **`PEMETHOD`**：只有方案要求区分检查手法时才填（`PALPATION`、`PERCUSSION`、`AUSCULTATION`、`INSPECTION`），否则整列为空。
8. **`PESTAT` 与 `PEREASND` 的配对**：`PESTAT = NOT DONE` 时项目惯例必须给 `PEREASND`（如 `SUBJECT REFUSED`、`NOT APPLICABLE`）；反向，`PESTAT` 非空时 `PEORRES`、`PESTRESC` 必须都为空。
9. **`PEDTC`**：用 ISO 8601。完整日期 `2024-02-28`；只知年月 `2024-02`；只知年 `2024`。**部分日期不补全**，不写 `2024-02-01` 冒充。日期时间用 `T` 连接，时区用 `+08:00`。
10. **`PEDY` 计算**：`PEDY = PEDTC − RFSTDTC`（以 `DM.RFSTDTC` 为第 1 天），**没有 0**：给药前为负、给药当天为 1。任一端不完整（如只有 `2024-02`）则不计算，留空。
11. **`VISITNUM` / `VISIT` / `VISITDY`**：从 [[SV_受试者访视]] 取值，`VISITNUM` 必须能在 [[TV_试验访视]] 找到；非计划访视（unscheduled）用项目约定的编号段，`VISITDY` 可空。
12. **`EPOCH` 派生**：按 `PEDTC` 落在哪个元素/阶段区间判断（对照 [[SE_受试者元素]] 与 `DM.RFSTDTC`），不要凭 CRF 页面标题猜。
13. **`PELOBXFL`**：按受试者 + `PETESTCD` 分组，取 `PEDTC < RFXSTDTC` 的最后一条非缺失记录标 `Y`，其余为空。
14. **`PEBLFL`**：按方案定义的基线访视（通常是筛选/基线访视）标 `Y`；同一 `PETESTCD` 只能有一条 `Y`。
15. **拆分粒度**：一个体系统 → 一条“正常”记录；多条异常 → 多条记录；不要用分号把三个异常塞进一个 `PEORRES`。

---

## 5. 与其他域的关系

- **与 [[DM_人口学]]**：`USUBJID`、`STUDYID` 必须一致；`PEDY` 依赖 `DM.RFSTDTC`；`SEX`/`AGE` 可帮助判断某些体检发现的合理性（但不进 PE）。
- **与 [[SV_受试者访视]] / [[TV_试验访视]]**：`VISITNUM`/`VISIT`/`VISITDY` 来自访视体系；PE 的每次记录都应能落到一次 SV 访视上。
- **与 [[LB_实验室检查]]**：同为发现类，结果三件套的写法完全同构；区别是 LB 有标准的检验项目 CT、单位、正常范围，PE 是“正常/异常 + 文字描述”。
- **与 [[VS_生命体征]]**：身高体重血压等**数值**进 VS，不进 PE；很多机构把“一般外观”放 PE、把“体格测量”放 VS，边界要写进 spec。
- **与 [[MH_病史]]**：入组前已存在的疾病、手术史进 MH；本次体检“看到”的异常进 PE。同一件事不要两边重复；如果既作为病史又作为体检所见，用 [[RELREC_记录关系]] 明确关联。
- **与 [[AE_不良事件]]**：体检发现的新发异常如果达到 AE 标准，**主体进 AE**（有 `AETERM`、`AESEV`、`AESTDTC` 等）；PE 只保留“检查所见”。两边都交时，用 `PESPID`/`AESPID` 或 RELREC 关联，避免审阅者认为是两条独立事件。
- **与系统专项域（[[CV_心血管系统发现]]、[[OE_眼科检查]]、[[RE_呼吸系统发现]]、[[NV_神经系统发现]]、[[MK_肌肉骨骼系统发现]]、[[UR_泌尿系统发现]]）**：针对治疗目标的专项检查进这些域，PE 只装“全身体检”的宏观结论。
- **与 [[FT_功能测试]]**：步态、握力、认知等功能性测试进 FT，不是 PE。
- **与 [[SUPP_补充限定]]（SUPPPE）**：PE 没有标准变量承载的信息（如“异常程度分级”“是否需要复查”“照片文件名”以外的非标字段）走 SUPPPE，`RDOMAIN = PE`、`IDVAR = PESEQ`。
- **与 [[CO_评论]]**：对某条体检发现的自由文本补充说明放 CO，不新增列。
- **与 [[RELREC_记录关系]]**：PE 与 AE/MH 的“同一条临床事实”关联、或与影像/照片文件关联时使用。

---

## 6. 完整示例记录

这个例子演示一次筛选期全身体检：HEAD、ENT、HEART 正常；SKIN 查出 3 处异常（痤疮、皮炎、左臂皮疹），用 `PESPID` 区分并做了 MedDRA 编码；RECTAL 因受试者拒绝未查。`RFSTDTC = 2024-03-01`，体检日 `2024-02-28`，故 `PEDY = -2`。

| STUDYID | DOMAIN | USUBJID | PESEQ | PESPID | PETESTCD | PETEST | PECAT | PELOC | PELAT | PEBODSYS | PEORRES | PESTRESC | PESTAT | PEREASND | VISITNUM | VISIT | PEDTC | PEDY |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| ABC-001 | PE | ABC-001-001 | 1 | | HEAD | Head | GENERAL | | | | NORMAL | NORMAL | | | 1 | SCREENING | 2024-02-28 | -2 |
| ABC-001 | PE | ABC-001-001 | 2 | | ENT | Ear/Nose/Throat | GENERAL | | | | NORMAL | NORMAL | | | 1 | SCREENING | 2024-02-28 | -2 |
| ABC-001 | PE | ABC-001-001 | 3 | 1 | SKIN | Skin | GENERAL | FACE | | Skin and subcutaneous tissue disorders | ACNE | Acne | | | 1 | SCREENING | 2024-02-28 | -2 |
| ABC-001 | PE | ABC-001-001 | 4 | 2 | SKIN | Skin | GENERAL | ARM | LEFT | Skin and subcutaneous tissue disorders | SKIN RASH | Rash | | | 1 | SCREENING | 2024-02-28 | -2 |
| ABC-001 | PE | ABC-001-001 | 5 | | HEART | Heart | GENERAL | | | | NORMAL | NORMAL | | | 1 | SCREENING | 2024-02-28 | -2 |
| ABC-001 | PE | ABC-001-001 | 6 | | RECTAL | Rectum | GENERAL | | | | | | NOT DONE | SUBJECT REFUSED | 1 | SCREENING | 2024-02-28 | -2 |

**这个例子在演示什么**：

- 行 1、2、5：正常体系统，`PEORRES = PESTRESC = NORMAL`，`PEBODSYS`、`PELOC`、`PELAT` 全空。
- 行 3、4：同一体系统（SKIN）两条异常，用 `PESPID = 1/2` 区分；`PESTRESC` 是 MedDRA PT，`PEBODSYS` 是 MedDRA SOC；行 4 用 `PELOC = ARM` + `PELAT = LEFT` 表达“左臂”，而不是把 `LEFT ARM` 塞进 `PELOC`。
- 行 6：未查 → `PEORRES`/`PESTRESC` 为空、`PESTAT = NOT DONE`、`PEREASND` 给原因。**它仍然占一行**，这就是“没做也要有记录”的含义。

---

## 7. 常见错误与 Pinnacle 21 常报问题

1. **`PESTRESC` 整列为空**：`PESTRESC` 是 `Exp`，列必须存在；有异常时必须有值（编码后的 PT 或复制的 `PEORRES`）。P21 常见提示大意是“Expected variable is missing / null”。
2. **`PEORRES` 为空但 `PESTRESC` 有值**（或反之）：IG 明确要求 `PEORRES` 为空时 `PESTRESC` 必须为空。
3. **正常写成 `WNL`、`NEGATIVE`、`NORMAL/NEGATIVE`、`未见异常`**：正常必须统一为 `NORMAL`，否则 P21 的 CT/一致性检查会报“value not found in codelist”。
4. **`PESTAT = NOT DONE` 却有 `PEORRES`**：状态与结果互斥，P21 常见提示大意是“Result present when --STAT = NOT DONE”。
5. **未查却填 `NORMAL`**：这是逻辑错误，比格式错更严重；审阅者会认为该受试者被检查过。
6. **`PETESTCD` 超过 8 字符、含空格/小写、以数字开头**：如 `PHYSICAL EXAM`、`skin`、`1HEAD`，都不合法。
7. **`PETEST` 超过 40 字符**：如把整句 CRF 描述塞进来；应缩写为体系统名。
8. **`PEBODSYS` 填成 `SKIN` 或自由文本**：它要的是 MedDRA SOC（`Skin and subcutaneous tissue disorders`），不是 `PETESTCD` 的复写。
9. **`PELOC` 写 `LEFT ARM` / `左臂`**：应拆为 `PELOC = ARM` + `PELAT = LEFT`，并使用 `(LOC)`/`(LAT)` 的 Submission Value。
10. **`PEDTC` 非 ISO 8601**：`2024/02/28`、`28-FEB-2024`、`20240228` 都会被报；部分日期被补成 `2024-02-01` 也会被数据质量规则标记。
11. **`PEDY` 算成 0 或差一天**：`PEDTC = RFSTDTC` 时应为 **1**；`PEDY` 以 `DM.RFSTDTC` 为锚点，不是首次访视日。
12. **`PESEQ` 重复**：同一 `USUBJID` 内 `PESEQ` 必须唯一；合并多个中心/多个 CRF 模块时最容易重复。
13. **`VISITNUM` 不在 TV 中**：访视编号凭空造（如 `VISITNUM = 99.1` 却未在 TV/项目约定中定义）。
14. **把测量值塞进 PE**：体重、体温、血压出现在 `PETESTCD` 里（应进 [[VS_生命体征]]），或“左心室射血分数”进 PE（应进 [[CV_心血管系统发现]]）。
15. **同一异常在 PE 与 AE 重复且无关联**：两边都交但没有 RELREC/`--SPID` 关联，审阅者无法判断是否同一事件。
16. **`PELOBXFL` 多条 `Y`**：同一受试者同一 `PETESTCD` 若有多条给药前记录，只能最后一条非缺失标 `Y`。

---

## 8. v3.4 与 v3.3 差异（对照）

- **PE 的结构与变量集在 v3.4 中未见结构性变化**：仍是 Findings 域，仍按“体系统/异常 × 访视”建记录，`PESEQ` 仍为 Req。
- 受影响的通常是**受控术语版本**（`(LOC)`、`(LAT)`、`(METHOD)`、`(EPOCH)` 等 codelist 随 CDISC CT 发布更新），以及 define 中的标准版本声明；变量本身不增不减。
- 全项目级变化（新增 GF/CP/BE/BS/RELSPEC、MO 退役、SV 扩展、IS 修订）见 [[10_版本差异_v3.3与v3.4]]，与 PE 无直接关系。
- 若从 v3.3 升 v3.4，PE 需要复核的是：CT 版本是否变化、`PETESTCD` 是否仍用项目自建 codelist（PE 的 `PETESTCD` 原文为 `*`，没有统一 CT，需在 define 中说明来源）。

---

## 相关笔记

- [[00_SDTM教程总索引]]
- [[03_域的分类与数据集结构]]
- [[04_变量角色与Core属性]]
- [[05_变量命名与派生规则]]
- [[06_日期时间与ISO8601]]
- [[07_受控术语与编码]]
- [[DM_人口学]]
- [[SV_受试者访视]]
- [[TV_试验访视]]
- [[LB_实验室检查]]
- [[VS_生命体征]]
- [[EG_心电图检查]]
- [[MH_病史]]
- [[AE_不良事件]]
- [[CV_心血管系统发现]]
- [[OE_眼科检查]]
- [[FT_功能测试]]
- [[SUPP_补充限定]]
- [[RELREC_记录关系]]
- [[CO_评论]]
- [[09_DefineXML与Pinnacle21]]
- [[10_版本差异_v3.3与v3.4]]
