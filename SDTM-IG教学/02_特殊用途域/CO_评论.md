---
title: CO 评论（Comments）
tags:
  - SDTM
  - SDTMIG34
  - 特殊用途域
  - CO
category: 特殊用途域
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
related:
  - "[[00_SDTM教程总索引]]"
  - "[[DM_人口学]]"
  - "[[SUPP_补充限定]]"
  - "[[RELREC_记录关系]]"
  - "[[SV_受试者访视]]"
created: 2026-12-06
---

# CO 评论（Comments）

> 一句话：CO 专门装“自由文本评论”——不是 CRF 上某个问题的答案，而是研究者、审阅者、仲裁委员会等顺带写下的说明；每条评论通过 `RDOMAIN`/`IDVAR`/`IDVARVAL` 挂到父域的一条或多条记录上。
>
> 读者定位：零基础。读完能看懂 CO 的 spec，能判断一条评论是“受试者级”“域级”还是“记录级”，并能正确写出挂接键。

分类：特殊用途域 ｜ 总索引：[[00_SDTM教程总索引]] ｜ 相关：[[DM_人口学]]、[[SUPP_补充限定]]、[[RELREC_记录关系]]、[[SV_受试者访视]]

---

## 1. 用途与适用场景

CO 是 **Special Purpose** 域，回答一个很具体的问题：**那些不属于任何标准变量、又不适合放进 SUPP 的自由文本，放哪里？**

它的典型来源有三类：

1. **受试者级评论**：CRF 上单独一页“Comments”，或者研究者对受试者整体情况的一段说明。它不针对某个具体的 AE、CM 或化验记录。
2. **域级评论**：评论写在某张 CRF 页面的底部，明确属于某个域（例如 PE 页、LB 页），但没有指明具体是哪一条记录。
3. **记录级评论**：评论明确针对某一条 AE（如 `AESEQ = 7`）、某一组 EX（如 `EXGRPID = COMBO1`）或某几条 VS（如 `VSGRPID = VS2`）。

**什么时候用 CO：**

- CRF 上有专门的评论栏/评论页，内容是自由文本。
- 研究者对某条不良事件、某次给药、某次访视写了补充说明，且没有对应的标准变量可装。
- 数据清理过程中需要保留“为什么这样改”“这个值来自哪里”的说明（但注意：这类信息是否提交要与申办方/监管要求确认，很多项目放在 define 或数据管理文档里，不一定进 CO）。

**什么时候不用 CO：**

- **能用标准变量表达的结构化信息**：AE 的严重程度进 `AESEV`，与试验药的关系进 `AEREL`，结局进 `AEOUT`；不要把这些写进 `COVAL`。
- **方案偏离**：进 [[DV_方案偏离]]，不要用 CO 代替。
- **处置/里程碑**：筛选失败、随机、完成、退出、失访进 [[DS_处置]]；知情同意日期进 DM 的 `RFICDTC` 和/或 DS。
- **病史**：进 [[MH_病史]]；既往病史不是“评论”。
- **非标准变量值对**：如果是一个“变量名 + 值”的结构化补充，例如某个 CRF 字段没有标准变量，应优先考虑 [[SUPP_补充限定]]（SUPP--），而不是 CO。CO 装的是“一段话”，SUPP 装的是“一个非标准字段”。
- **AE 叙述、患者叙述**：通常是独立文档或外部文件，不是 CO 的典型内容。

还有一个容易忽略的边界：**CO 不是数据管理内部备注的仓库**。如果某段说明只是项目组内部使用、不会随数据集提交，就不要放进 CO；一旦放进 CO，它就是监管审阅可见的提交内容。翻译文本、编码说明、CRF 注释也不属于 CO 的典型用途，除非它们确实是 CRF 上收集的自由文本评论。

> **零基础提示：CO 不是“什么都能装的垃圾桶”**
> 判断标准很简单：**如果这句话是对某个问题的回答，先找标准变量；如果这句话是“顺带说明”，才考虑 CO。** CO 的 Topic 变量是 `COVAL`，也就是评论正文本身——这说明 CO 的主题就是“一段文字”，而不是某个测量或事件。

---

## 2. 数据集结构

| 项目 | 内容 |
|---|---|
| 所属类别 | Special Purpose（特殊用途域） |
| 数据集文件 | `co.xpt` |
| 数据集 Label | Comments — Special Purpose, Version 3.4 |
| 结构（one record per …） | **One record per comment per subject**（每个受试者的每条评论一行） |
| Key | `STUDYID, RDOMAIN, USUBJID, COSEQ` |
| 是否有 `--SEQ` | **有**，`COSEQ` 为 Req。CO 需要序号保证同一受试者内记录唯一 |
| 典型记录量级 | 通常很少；一个受试者 0～几条，整个研究几十到几百条都很常见 |
| 排序 | 一般按 `USUBJID, COSEQ` 排序 |
| 变量前缀 | `CO`（特殊用途域，除标识变量外使用两字母前缀） |

**一句话判断“什么进 CO、什么不进”**：**自由文本、非结构化、无法用标准变量或 SUPP 的“变量名+值”表达的说明，才进 CO。** 一条评论可以只属于受试者，也可以属于某个域，或精确属于某条父记录。

需要特别注意：`RDOMAIN` 是 Key 的一部分，用于区分受试者级、域级与记录级评论；`IDVAR`、`IDVARVAL` 不是 Key，只描述“这条评论挂到哪条父记录”，同一受试者可以有多条评论挂到同一条父记录。

---

## 3. 变量逐个说明

按原文规范表顺序列出全部 **13 个变量**，包括所有 `Perm` 变量。

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| STUDYID | Study Identifier | Char | Identifier | Req | 研究编号 | 全研究统一的研究标识，所有域必须一致 |
| DOMAIN | Domain Abbreviation | Char | Identifier | Req | 固定值 `CO` | 本域缩写，两字符 |
| RDOMAIN | Related Domain Abbreviation | Char | Record Qualifier | Perm | 两字符域代码（可能受 CT 约束） | **父记录所在域的代码**；评论只属于受试者、不属于任何域时为空 |
| USUBJID | Unique Subject Identifier | Char | Identifier | Req | 全研究唯一 | 评论所属受试者；必须与父记录的 `USUBJID` 一致 |
| COSEQ | Sequence Number | Num | Identifier | Req | 正整数 | 同一受试者内唯一的评论序号，常用 1、2、3… |
| IDVAR | Identifying Variable | Char | Record Qualifier | Perm | 父域中的变量名，如 `AESEQ`、`CMGRPID` | **父记录中用于定位记录的变量名**；只在评论精确挂到父记录时填写 |
| IDVARVAL | Identifying Variable Value | Char | Record Qualifier | Perm | 父记录中 `IDVAR` 的取值，如 `7`、`COMBO1` | **父记录定位变量的值**；与 `IDVAR` 成对出现 |
| COREF | Comment Reference | Char | Record Qualifier | Perm | 申办方自定义，如 `650`、`DEMOG`、`650-VITALS-VISIT 2` | 评论的来源/出处说明，可以是 CRF 页码、模块名或组合 |
| COVAL | Comment | Char | Topic | Req | 自由文本 | 评论正文；超过 200 字符时继续放 `COVAL1`～`COVALn` |
| COEVAL | Evaluator | Char | Record Qualifier | Perm | 如 `CENTRAL`、`REVIEWER`、`ADJUDICATION COMMITTEE`、`PRINCIPAL INVESTIGATOR` | 评论的提出者/来源角色 |
| COEVALID | Evaluator Identifier | Char | Record Qualifier | Perm | 见 CT codelist MEDEVAL | 区分同一角色下的多个评价者，如 `RADIOLOGIST1`、`RADIOLOGIST2` |
| CODTC | Date/Time of Comment | Char | Timing | Perm | ISO 8601 | 评论日期时间；**若评论是父记录的子记录，应为空**；未收集时也可为空 |
| CODY | Study Day of Comment | Num | Timing | Perm | 整数，无 0 | 评论的研究日，按 `CODTC - RFSTDTC` 计算 |

### 易混变量补充

- **`DOMAIN` 与 `RDOMAIN`**：`DOMAIN` 永远是 `CO`；`RDOMAIN` 是“这条评论挂到哪个域”，如 `AE`、`CM`、`PE`。两个都叫 Domain，含义完全不同。
- **`IDVAR` 与 `IDVARVAL`**：一个装“变量名”（字符），一个装“变量值”（也是字符）。两者必须同时有值或同时为空，不能只填一个。`IDVARVAL` 是 Char，所以父记录 `AESEQ = 7` 要写成 `"7"`，不是数字 7。
- **`COREF` 与 `IDVARVAL`**：`COREF` 只是给人看的来源说明（如 `PAGE 650`），不参与程序化 join；真正能把评论和父记录连起来的是 `RDOMAIN + IDVAR + IDVARVAL`。不要用 `COREF` 代替 `IDVARVAL`。
- **`COVAL` 与 `COVAL1`～`COVALn`**：`COVAL` 永远放正文前 200 字符；`COVAL1` 放第 201～400 字符；以此类推。读取时要按顺序拼接，不能只看 `COVAL`。
- **`CODTC` 与 `CODY`**：`CODTC` 是评论日期，`CODY` 是由它算出的研究日。父记录级评论通常两者都空，因为时间继承自父记录。
- **`COEVAL` 与 `COEVALID`**：前者是角色/来源（如 `PRINCIPAL INVESTIGATOR`），后者用于在角色相同的情况下区分具体是谁（如 `RADIOLOGIST1`、`RADIOLOGIST2`）。

**允许增加的变量**：IG 允许向 CO 增加任何 Identifier 变量和 Timing 变量。但 Assumption 明确提醒，以下 qualifier 通常不在 CO 中使用：`--GRPID`、`--REFID`、`--SPID`、`VISIT`、`VISITNUM`、`VISITDY`、`TAETORD`、`--TPT`、`--TPTNUM`、`--ELTM`、`--TPTREF`、`--RFTDTC`。注意这是“generally not be used”，不是绝对禁止；IG 的示例 6～8 就演示了与访视相关的评论可以用 `RDOMAIN = SV`、`COREF` 或 `VISITNUM` 三种方式表达。

---

## 4. 关键派生规则

1. **记录何时创建**：只要收集到一段自由文本评论，就建一条 CO。评论不是“每个受试者固定一条”，而是“有一条算一条”。没有评论的受试者可以完全没有 CO 记录。
2. **`COSEQ` 的分配**：同一 `USUBJID` 内从 1 开始连续编号即可，必须唯一；如果同一受试者多条评论有明确时间顺序，建议按时间顺序编号，便于阅读。
3. **三层挂接模型**（最重要）：
   - **受试者级**：`RDOMAIN`、`IDVAR`、`IDVARVAL` 全空。这条评论只靠 `USUBJID` 与受试者关联，`CODTC` 若收集到就填。
   - **域级**：`RDOMAIN` 填父域代码（如 `PE`），`IDVAR`、`IDVARVAL` 为空。评论属于这个域，但不指向具体记录，`CODTC` 若收集到就填。
   - **记录级**：`RDOMAIN` 填父域代码，`IDVAR` 填父域中能唯一定位记录的变量名，`IDVARVAL` 填该变量的值。此时 `CODTC` 应为空，因为时间从父记录继承。
4. **`IDVAR` 必须是父域真实存在的变量名**，通常用 `--SEQ`（如 `AESEQ`）或 `--GRPID`（如 `CMGRPID`、`VSGRPID`）。变量名要区分大小写，必须与父数据集中的列名完全一致；不能写 `AESEQN`、`AE_SEQ` 这类父域没有的名字。
5. **`IDVARVAL` 必须是父记录该变量的实际取值**，按字符比较。若父记录是 `AESEQ = 7`，就写 `"7"`；若父记录 `CMGRPID = "COMBO1"`，就写 `"COMBO1"`。不要补前导零、不要写成 `7.0`，否则 join 不上。
6. **`IDVAR` 与 `IDVARVAL` 必须成对**：要么都有值，要么都为空。`RDOMAIN` 为空时，`IDVAR`/`IDVARVAL` 必须为空；不能出现“有域没记录键”的残缺组合。
7. **`CODTC` 的填法**：
   - 受试者级评论、域级评论：如果 CRF 收集了评论日期，就填 ISO 8601 日期时间；没收集就空。
   - 记录级评论：应为空，因为父记录已有 `--DTC`/`--STDTC`，评论的时间就是父记录的时间。
   - 如果评论写在一张独立的评论页上、且不属于任何域，日期应填在 `CODTC`。
8. **超过 200 字符的拆分**：`COVAL` 放前 200 字符，`COVAL1` 放接下来的 200 字符，继续放 `COVAL2`、`COVAL3`……直到放完。拆分只是长度切分，不要在拼接时丢字符；`COVAL1` 不能单独存在而没有 `COVAL`。
9. **`CODY` 的计算**：`CODY = CODTC - RFSTDTC`，规则与所有 `--DY` 一致：给药/参考日当天为 1，前一天为 -1，没有 0。`CODTC` 或 `RFSTDTC` 不完整（只有年、或只有年月）时不计算。
10. **`COREF` 的用法**：它是“出处说明”，可以是 CRF 页码（`650`）、模块名（`DEMOG`）、页码+模块+访视的组合（`650-VITALS-VISIT 2`）。当一条评论只能靠“哪一页、哪次访视”来定位，而不能精确到某条记录时，用 `COREF` 表达来源，但不要把它当成机器 join 键。
11. **`COEVAL`/`COEVALID` 的用法**：`COEVAL` 说明评论是谁提出的（研究者、中央阅片、仲裁委员会等）；`COEVALID` 只在同一角色有多个评价者、需要区分时才填。两者都不是必填，但没有 `COEVAL` 时单独填 `COEVALID` 意义不明确。
12. **访视相关评论的三种写法**（IG 示例 6～8）：
    - 写法 A：`RDOMAIN = "SV"`、`IDVAR = "VISITNUM"`、`IDVARVAL = "4"`，把评论挂到 SV 的第 4 次访视记录上，`CODTC` 为空。
    - 写法 B：`RDOMAIN` 为空，`COREF = "VISIT 4"`，用来源说明表达“这是第 4 次访视的评论”。
    - 写法 C：`RDOMAIN` 为空，另加 `VISITNUM = 4`，用 Timing 变量表达访视。
    三种写法都能表达“与访视有关”，选择哪一种要在 define 中保持一致，不要同一项目混用三种。
13. **一条评论一行**：不要把多个独立评论合并进一个 `COVAL`；也不要把一条评论拆成多条记录（除非确实是不同来源/不同父记录的评论）。拆合并会破坏可追溯性。
14. **评论内容不要重复结构化数据**：如果 `COVAL` 写“AE 严重程度为重度”，而 `AESEV` 已经填了 `SEVERE`，就产生了冗余和不一致风险。评论应补充“为什么”“发生了什么”，而不是重复已有变量值。
15. **同一父记录可以有多条评论**：一条 AE 可以有“研究者评论”和“仲裁委员会评论”两条 CO，用不同的 `COEVAL`/`COSEQ` 区分。不要为了“一条父记录只挂一条评论”而把不同来源、不同时间的评论硬合并成一段。
16. **不要把“评论”当成“原始值”**：如果 CRF 上有一个问题，但答案是一段文字，而且这个答案有明确的问题标签，可能应通过 [[SUPP_补充限定]] 或某个域的 `--TERM` 表达；只有当它确实是“非 solicited 的补充说明”时，才进 CO。

**一个挂接的例子**：父记录 AE 为 `USUBJID = ABC-001-001, AESEQ = 7`。要给它挂一条评论，CO 记录写：

| CO.USUBJID | CO.RDOMAIN | CO.IDVAR | CO.IDVARVAL |
|---|---|---|---|
| ABC-001-001 | AE | AESEQ | 7 |

连接逻辑是：`CO.USUBJID = AE.USUBJID AND CO.RDOMAIN = "AE" AND CO.IDVAR = "AESEQ" AND CO.IDVARVAL = put(AE.AESEQ, best.)`。如果父记录是一组 EX，则改为 `IDVAR = "EXGRPID"`、`IDVARVAL = "COMBO1"`，一次挂到整组。

---

## 5. 与其他域的关系

- **与 [[DM_人口学]]**：CO 是受试者级数据集，每条评论都必须有 `USUBJID`，且该 `USUBJID` 必须能在 DM 找到。评论只关于受试者本人时，`RDOMAIN`/`IDVAR`/`IDVARVAL` 全空，靠 `USUBJID` 与 DM 关联。
- **与 [[AE_不良事件]]**：最常见的记录级挂接。评论针对某条 AE 时，`RDOMAIN = "AE"`、`IDVAR = "AESEQ"`、`IDVARVAL` 为该 AE 的 `AESEQ`。若评论针对一组 AE，可用 `AEGRPID` 作为 `IDVAR`。
- **与 [[CM_合并用药]]**：可用 `CMSEQ` 或 `CMGRPID` 挂接。IG 示例中多次用药组合用 `EXGRPID`/`CMGRPID` 一次挂一组。
- **与 [[EX_暴露]]**：`RDOMAIN = "EX"`，`IDVAR` 可用 `EXSEQ` 或 `EXGRPID`。批量给药/组合用药的评论适合用 `--GRPID`。
- **与 [[VS_生命体征]] / [[LB_实验室检查]] / [[EG_心电图检查]]**：这些发现类域通常有 `--SEQ` 和 `--GRPID`，评论可挂单条或一组。若评论只写在某张 CRF 页面底部、无法定位到具体记录，则只填 `RDOMAIN`，`IDVAR`/`IDVARVAL` 留空。
- **与 [[SV_受试者访视]]**：访视级评论有三种表达方式（见第 4 节第 12 条）。若用写法 A，`RDOMAIN = "SV"`、`IDVAR = "VISITNUM"`、`IDVARVAL` 为该访视的 `VISITNUM`。
- **与 [[SUPP_补充限定]]**：SUPP 装“非标准变量名 + 值”的结构化补充；CO 装“自由文本说明”。如果一条信息既能拆成变量名/值、又需要被程序读取，优先 SUPP；如果只是一段话，用 CO。不要把整段评论塞进 SUPP 的 `QVAL`，也不要把结构化的 SUPP 值写成 `COVAL`。
- **与 [[RELREC_记录关系]]**：RELREC 描述“记录与记录”的关系（如 AE 与 CM 的因果关联）；CO 描述“评论与父记录”的依附关系。不要把 CO 当作 RELREC 使用，也不要用 RELREC 去挂评论。
- **与 [[DV_方案偏离]]**：方案偏离是结构化的事件域，有 `DVTERM`、`DVSTDTC` 等变量；不要因为“偏离原因是一段话”就把整个偏离放进 CO。
- **与 [[DS_处置]]**：受试者完成/退出/失访是处置事件，进 DS；对处置的补充说明才进 CO（并挂到对应 DS 记录）。
- **与 [[MH_病史]] / [[CE_临床事件]]**：对某条病史或临床事件的补充说明，可用 `MHSEQ`/`CESEQ` 挂接。

---

## 6. 完整示例记录

下面演示 6 条评论：受试者级、域级、单条 AE 级、一组 EX 级、访视级（挂 SV）、以及只靠 `COREF` 表达访视的评论。示例研究为 `ABC-001`，受试者为 `ABC-001-001`。

| STUDYID | DOMAIN | RDOMAIN | USUBJID | COSEQ | IDVAR | IDVARVAL | COREF | COVAL | COVAL1 | COEVAL | CODTC |
|---|---|---|---|---|---|---|---|---|---|---|---|
| ABC-001 | CO | | ABC-001-001 | 1 | | | | Subject reports occasional dizziness in the morning; no action taken. | | PRINCIPAL INVESTIGATOR | 2024-03-05 |
| ABC-001 | CO | PE | ABC-001-001 | 2 | | | VISIT 7 | ECG machine was recalibrated before this assessment. | | PRINCIPAL INVESTIGATOR | 2024-03-15 |
| ABC-001 | CO | AE | ABC-001-001 | 3 | AESEQ | 7 | PAGE 650 | Headache considered related to study drug; dose not changed. | | PRINCIPAL INVESTIGATOR | |
| ABC-001 | CO | EX | ABC-001-001 | 4 | EXGRPID | COMBO1 | PAGE 320-355 | Subject received the combination infusion over 90 minutes instead of the protocol-specified 60 minutes because of mild infusion-site reaction. The infusion was completed without interruption and the subject was monitored for an additional 30 minutes. | The remaining text of this long comment continues here. | PRINCIPAL INVESTIGATOR | |
| ABC-001 | CO | SV | ABC-001-001 | 5 | VISITNUM | 4 | | Visit conducted by telephone because the subject was unable to travel. | | PRINCIPAL INVESTIGATOR | |
| ABC-001 | CO | | ABC-001-001 | 6 | | | VISIT 5 | Follow-up comment entered on the visit-specific comment page. | | PRINCIPAL INVESTIGATOR | 2024-05-02 |

**这个例子在演示什么**：

- 行 1：评论只属于受试者，三个挂接变量全空，`CODTC` 有值。
- 行 2：评论属于 PE 域但不指向具体记录，`RDOMAIN = PE`，`IDVAR`/`IDVARVAL` 空，`COREF = VISIT 7` 说明来源，`CODTC` 有值。
- 行 3：评论精确挂到 `AESEQ = 7` 的 AE 记录，`CODTC` 为空（时间继承自 AE）。
- 行 4：评论挂到一组 `EXGRPID = COMBO1` 的给药记录；正文超过 200 字符，`COVAL` 放前 200 字符，`COVAL1` 放剩余部分。
- 行 5：评论挂到 SV 的第 4 次访视记录，`RDOMAIN = SV`、`IDVAR = VISITNUM`、`IDVARVAL = "4"`，`CODTC` 为空。
- 行 6：评论与第 5 次访视有关，但没有挂到 SV 记录，而是用 `COREF = VISIT 5` 表达来源；`CODTC` 填评论日期。

配套的父记录（仅展示关键列，帮助理解挂接）：

| 域 | USUBJID | 关键变量 | 值 |
|---|---|---|---|
| AE | ABC-001-001 | AESEQ | 7 |
| EX | ABC-001-001 | EXGRPID | COMBO1 |
| SV | ABC-001-001 | VISITNUM | 4 |

---

## 7. 常见错误与 Pinnacle 21 常报问题

1. **把 `DOMAIN` 写成别的值**：CO 的 `DOMAIN` 必须是 `CO`；`RDOMAIN` 才是父域。P21 常见提示大意是“DOMAIN 值与数据集不匹配”。
2. **`RDOMAIN` 填成 `CO`**：这表示“评论的父域是评论自己”，形成自引用。受试者级评论应让 `RDOMAIN` 为空，而不是填 `CO`。
3. **`RDOMAIN` 有值但 `IDVAR`/`IDVARVAL` 只填了一个**：两者必须成对；只填一个会导致无法 join，也会被 P21 提示为不一致。
4. **`IDVAR` 写了父域不存在的变量**：如父域是 AE，却写 `IDVAR = "AEID"`（AE 没有这个变量）。P21/define 检查常见提示大意是“IDVAR 在父数据集中不存在”。
5. **`IDVARVAL` 与父记录值格式不一致**：父记录 `AESEQ = 7`，CO 写成 `"007"` 或 `"7.0"`；字符比较时 join 不上。数值型父键要按父域的实际显示值写。
6. **记录级评论填了 `CODTC`**：评论挂到具体父记录时，`CODTC` 应为空；填了一个与父记录无关的日期会造成时间线混乱。
7. **`CODTC` 不是 ISO 8601**：如 `2024/03/05`、`05-MAR-2024`；必须用 `2024-03-05` 或带时间的 ISO 8601 格式。
8. **长评论被截断**：正文超过 200 字符，只保留了 `COVAL` 前 200 字符，后续没有放 `COVAL1`～`COVALn`，信息丢失。P21 常见提示大意是“COVAL 长度超限”。
9. **只有 `COVAL1` 没有 `COVAL`**：`COVAL` 是 Req，必须先有 `COVAL`；`COVAL1` 只是续写。
10. **`COVAL` 为空**：CO 的 Topic 是 `COVAL`，空评论没有意义，也违反 Req。
11. **把结构化数据塞进评论**：如 `COVAL = "Severity: SEVERE"`，而 `AESEV` 已经存在。应先映射到标准变量；CO 只补充说明。
12. **`COREF` 当 join 键用**：只填 `COREF = "PAGE 650"`，却不填 `RDOMAIN`/`IDVAR`/`IDVARVAL`，程序无法定位父记录；`COREF` 只是来源说明。
13. **`USUBJID` 与父记录不一致**：评论挂在 `AESEQ = 7`，但 `USUBJID` 写成了另一个受试者；join 后挂错人。P21 常见提示大意是“USUBJID 不在 DM 中”或“关联记录不一致”。
14. **`COSEQ` 重复**：同一受试者出现两个 `COSEQ = 3`。`COSEQ` 只需在受试者内唯一，但必须唯一。
15. **`CODY` 算错或出现 0**：`CODTC = RFSTDTC` 时应为 1；`CODTC` 只有年月时不应计算 `CODY`。
16. **`COEVALID` 单独出现**：没有 `COEVAL` 说明角色，单独一个 `COEVALID` 无法解释；且 `COEVALID` 应来自 `(MEDEVAL)` codelist。
17. **同一项目的访视评论三种写法混用**：一部分 `RDOMAIN = SV`、一部分 `COREF`、一部分加 `VISITNUM`，导致审阅者无法统一理解。应在 define 中固定一种策略。
18. **把内部数据管理备注提交进 CO**：如“此值已按 Query 12345 修改”。这类备注通常不属于临床数据内容；一旦提交就是审阅可见的正式评论，发布前应确认是否真的需要。
19. **`RDOMAIN` 与父域实际存在性不符**：`RDOMAIN = "LB"`，但研究根本没提交 LB；或 `IDVAR` 指向的父域变量在该域中不是可用的定位键。P21/define 常见提示大意是“关联域或关联变量不存在”。

---

## 8. v3.4 与 v3.3 差异（对照）

**v3.4 基线**：CO 在 SDTMIG v3.4（对应 SDTM v2.0）中仍是 one record per comment per subject，Key 为 `STUDYID, RDOMAIN, USUBJID, COSEQ`，共 **13 个变量**；`COVAL` 为 Topic，`RDOMAIN`/`IDVAR`/`IDVARVAL` 负责挂接父记录，`COEVALID` 使用 `(MEDEVAL)`。

| 变化 | v3.3 | v3.4 | 影响 |
|---|---|---|---|
| 变量集/结构 | 13 个变量 | 13 个变量，结构同左 | 变量集/结构一致 |
| CT | `(MEDEVAL)`、域代码 CT | 随 v3.4 CT 包更新 | 复核 `COEVALID` 的 CT 版本 |
| 数据集版本 | Version 3.3 | Version 3.4 | define 中版本声明改为 3.4 |

**从 3.3 升级到 3.4 的动作**：更新 define 中 CO 的变量声明与版本、复核 `IDVAR` 指向的父域变量在 v3.4 仍存在；`COVAL` 长度/拆分规则不变。变量集/结构一致，差异在 CT 版本与 define 版本声明。

全项目级变化（SV 扩展、GF/CP/BE/BS 新增、MO 退役、IS 调整等）见 [[10_版本差异_v3.3与v3.4]]；CO 与这些域无直接结构关系。

---

## 相关笔记

- [[00_SDTM教程总索引]]
- [[03_域的分类与数据集结构]]
- [[04_变量角色与Core属性]]
- [[05_变量命名与派生规则]]
- [[06_日期时间与ISO8601]]
- [[07_受控术语与编码]]
- [[08_关系结构总览_SUPP_RELREC_POOLDEF]]
- [[DM_人口学]]
- [[AE_不良事件]]
- [[CM_合并用药]]
- [[EX_暴露]]
- [[SV_受试者访视]]
- [[SUPP_补充限定]]
- [[RELREC_记录关系]]
- [[DV_方案偏离]]
- [[DS_处置]]
- [[09_DefineXML与Pinnacle21]]
- [[10_版本差异_v3.3与v3.4]]
