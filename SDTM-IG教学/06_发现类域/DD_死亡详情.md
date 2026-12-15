---
title: DD 死亡详情（Death Details）
tags:
  - SDTM
  - SDTMIG34
  - 发现类
  - DD
category: 发现类域
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
related:
  - "[[00_SDTM教程总索引]]"
  - "[[DM_人口学]]"
  - "[[DS_处置]]"
  - "[[AE_不良事件]]"
  - "[[RELREC_记录关系]]"
created: 2026-12-06
---

# DD 死亡详情（Death Details）

> 一句话：DD 专门装“死亡原因与死亡相关细节”——主要死因、次要死因、死亡地点等；它不替代 AE 的致死事件，也不替代 DS 的死亡处置，更不替代 DM 的死亡日期。
>
> 读者定位：零基础。读完能看懂 DD 的 spec，知道 `DDTESTCD` 该填什么、`DDDTC` 为什么不是死亡日期、DD 与 DM/DS/AE 死亡信息如何对齐。
>
> 版本：SDTMIG v3.4；与 v3.3 的差异见第 8 节。

分类：发现类域 ｜ 总索引：[[00_SDTM教程总索引]] ｜ 相关：[[DM_人口学]]、[[DS_处置]]、[[AE_不良事件]]、[[RELREC_记录关系]]、[[SUPP_补充限定]]

---

## 1. 用途与适用场景

DD（Death Details）属于 **Findings（发现类）** 域，原文定义是：包含对受试者**死亡原因的诊断**。它的设计初衷是给“死亡时通常会收集、但以前没有明确归属”的信息一个统一的家，例如官方死因、死亡地点、是否目击等。

DD 回答的是这样一些问题：

1. **主要死因是什么**：`DDTESTCD = PRCDTH`，`DDORRES` 填具体死因。
2. **有没有次要死因**：`DDTESTCD = SECDTH`，可有多条。
3. **死亡发生在哪里**：`DDTESTCD = LOCDTH`，如 `HOME`、`HOSPITAL`。
4. **这个死因是否与治疗相关**：用 `DDRESCAT` 记录结果分类，如 `TREATMENT RELATED`、`NONTREATMENT RELATED`、`UNDETERMINED`、`ACCIDENTAL`。
5. **谁做的评估**：用 `DDEVAL` 记录评估者角色（如 `INVESTIGATOR`、`ADJUDICATION COMMITTEE`）。

**什么时候用 DD：**

- 研究中有受试者死亡，且 CRF 专门收集了死亡原因/死亡细节；
- 需要把“主要死因、次要死因、死亡地点、是否目击”等按统一结构提交；
- 需要把 DD 与 AE 的致死事件、DS 的死亡处置用 RELREC 关联起来。

**什么时候不用 DD：**

- **AE 里的致死事件本身**（`AEOUT = FATAL`、`AESDTH = Y`） → 留在 [[AE_不良事件]]，DD 不重复收集。
- **DS 里的死亡处置记录**（`DSTERM = DEATH`） → 留在 [[DS_处置]]，DD 不替代它。
- **DM 里的死亡日期和死亡标志**（`DTHDTC`、`DTHFL`） → 留在 [[DM_人口学]]。
- **尸检（autopsy）发现** → 原文明确说 DD 不用于装尸检数据；尸检是一个“操作/程序”，应按 [[PR_操作与程序]] 处理，其发现再按相应发现类域提交。
- **死亡相关的 SAE 详细叙述** → 仍在 AE/CO 等域，DD 只装死亡细节。

> **零基础提示：同一个人死亡，为什么会在 DM、DS、AE、DD 四个域都出现？**
> 因为它们回答的问题不同：
> - **DM**：这个人“什么时候死的、死没死”（`DTHDTC`、`DTHFL`），是受试者级属性；
> - **DS**：死亡作为“退出研究/处置事件”被记录（`DSTERM = DEATH`）；
> - **AE**：导致死亡的不良事件（`AESDTH = Y`、`AEOUT = FATAL`）；
> - **DD**：死亡原因的诊断细节（主要死因、次要死因、地点）。
> 四个域各司其职，通过 `USUBJID` 对齐，必要时用 [[RELREC_记录关系]] 做记录级关联。DD **不是**“死亡总表”，不要把所有死亡信息都搬进 DD。

DD 的数据来源通常有三类：**死亡证明（death certificate）**、**研究者/临床医生的死亡原因判定**、**终点裁定委员会（adjudication committee）的裁定**。不同来源的措辞可能不同，所以 DD 同时保留 `DDORRES`（原样）和 `DDSTRESC`（标准化），并用 `DDEVAL` 说明是谁做的评估。若同一受试者既有死亡证明又有研究者判定，项目应事先约定以哪个为主、是否需要拆成多条记录；不要在一个 `DDORRES` 里混写两种来源的结论。

DD 的另一个特点是“**多死因**”。原文 Assumption 明确：死亡原因可能不止一个，可以拆成主要死因（primary）、次要死因（secondary）和/或其他合适的命名。落地时通常用 `DDTESTCD = PRCDTH` 记主要死因、`SECDTH` 记次要死因；如果有第三个、第四个 contributing cause，也建多条 `SECDTH`（或按项目扩展的 CT），用 `DDSEQ` 区分。不要把所有死因挤在一个 `DDORRES` 里用逗号分隔，那样既无法统计，也无法与 AE/DS 做记录级关联。

---

## 2. 数据集结构

| 项目 | 内容 |
|---|---|
| 所属类别 | Findings（发现类） |
| 数据集文件 | `dd.xpt` |
| 数据集 Label | Death Details |
| 数据集版本 | SDTMIG 3.4（对应 SDTM 2.0） |
| 结构（one record per …） | One record per finding per subject（每个受试者的每条死亡详情发现一行） |
| Key | `STUDYID, USUBJID, DDTESTCD`（取自 v3.4 structures.txt） |
| 是否有 `--SEQ` | **有**，即 `DDSEQ`，Req |
| 典型记录量级 | 只对死亡受试者建记录；每人通常 1–5 行（主要死因、次要死因、地点等） |
| 排序 | 常按 `USUBJID, DDSEQ`，`DDSEQ` 按主要→次要→地点的逻辑顺序 |
| 变量前缀 | `DD` |

**一句话判断“什么进 DD、什么不进”**：只有“**关于死亡原因/死亡情况的评估性发现**”才进 DD；死亡这个事件本身在 AE/DS，死亡日期/标志在 DM，尸检操作在 PR。

DD 的记录量很小——只有死亡受试者才有。它不是“每个受试者都有一行”的域，也不是“每个死亡受试者只有一行”的域：一个受试者可以有主要死因、次要死因、死亡地点等多条记录，所以需要 `DDSEQ` 来保证唯一。

---

## 3. 变量逐个说明

下面按 v3.4 规范表顺序列出 **全部 12 个变量**，`Perm` 变量不省略。

### 3.1 标识类（Identifier）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| STUDYID | Study Identifier | Char | Identifier | Req | 研究编号 | 全研究统一的研究标识 |
| DOMAIN | Domain Abbreviation | Char | Identifier | Req | 固定值 `DD` | 本域缩写 |
| USUBJID | Unique Subject Identifier | Char | Identifier | Req | 全研究唯一 | 必须是死亡受试者，且能在 DM 中找到 |
| DDSEQ | Sequence Number | Num | Identifier | Req | 任意有效整数 | 域内序号，保证同一受试者记录唯一 |

### 3.2 主题与同义限定（Topic / Synonym Qualifier）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| DDTESTCD | Death Detail Assessment Short Name | Char | Topic | Req | `(DTHDXCD)` | 死亡详情项目的短名，≤8 字符；如 `PRCDTH`（主要死因）、`SECDTH`（次要死因）、`LOCDTH`（死亡地点） |
| DDTEST | Death Detail Assessment Name | Char | Synonym Qualifier | Req | `(DTHDX)` | 项目的可读名称，≤40 字符；如 `Primary Cause of Death`、`Secondary Cause of Death`、`Location of Death` |

### 3.3 结果类（Result Qualifier / Variable Qualifier）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| DDORRES | Result or Finding as Collected | Char | Result Qualifier | Exp | 原始结果，字符型 | 按收集到的原样记录死因/地点等，如 `SUDDEN CARDIAC DEATH`、`HOME` |
| DDSTRESC | Character Result/Finding in Std Format | Char | Result Qualifier | Exp | 标准格式字符结果 | 由 `DDORRES` 复制或标准化；如 `CHF` → `CONGESTIVE HEART FAILURE`、`MEMORIAL HOSPITAL` → `HOSPITAL` |
| DDRESCAT | Result Category | Char | Variable Qualifier | Perm | `*` | 对结果分类，如 `TREATMENT RELATED`、`NONTREATMENT RELATED`、`UNDETERMINED`、`ACCIDENTAL` |

### 3.4 记录限定（Record Qualifier）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| DDEVAL | Evaluator | Char | Record Qualifier | Perm | `(EVAL)` | 提供评估的人的角色，如 `INVESTIGATOR`、`ADJUDICATION COMMITTEE`；只用于主观评估数据 |

### 3.5 时间类（Timing）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| DDDTC | Date/Time of Collection | Char | Timing | Exp | ISO 8601 | **死亡详情数据的收集/评估日期**，不一定是死亡日期 |
| DDDY | Study Day of Collection | Num | Timing | Perm | 整数，无 0 | 相对 DM 的 `RFSTDTC` 计算的研究日 |

### 3.6 易混变量补充说明

- **`DDTESTCD` vs `DDTEST`**：短名/长名一对，必须来自 `(DTHDXCD)` / `(DTHDX)` 且一一对应。`PRCDTH` 对应 `Primary Cause of Death`，`SECDTH` 对应 `Secondary Cause of Death`；不要自己拼一个 `CAUSE1` 之类的代码。
- **`DDORRES` vs `DDSTRESC`**：DD 没有 `DDSTRESN`，也没有 `--ORRESU`，因为死亡详情基本都是文字。`DDORRES` 是原样收集（如 `CHF`），`DDSTRESC` 是标准化后的文字（如 `CONGESTIVE HEART FAILURE`）。两者都是 Exp，**不能只填一个**。
- **`DDRESCAT` 不是“死因分类”**：它是“结果分类”，用来标这个死因与治疗的关系（治疗相关/无关/未定/意外）。不要把“心血管”“呼吸系统”这类医学系统分类塞进 `DDRESCAT`；系统分类应通过 `DDTESTCD`/`DDORRES` 的编码或 SUPPDD 处理。
- **`DDEVAL` 不是“评估日期”**：它是评估者角色（`EVAL` codelist），不是日期；日期在 `DDDTC`。
- **`DDDTC` vs DM 的 `DTHDTC`**：`DDDTC` 是“死亡详情被评估/收集的日期”，`DTHDTC` 是“死亡发生的日期”。二者可以不同：例如 5 月 18 日死亡、5 月 20 日死亡原因评估完成，则 `DTHDTC = 2024-05-18`、`DDDTC = 2024-05-20`。原文专门强调 `DDDTC` “is not necessarily the date of death”。
- **`DDDY` vs `DTHDTC`**：`DDDY` 是基于 `DDDTC` 的研究日，不是死亡日的研究日；死亡日的研究日不在 DD 里单独设变量。

> **零基础提示：为什么 DD 没有 `DDSTAT`？**
> 因为 DD 的记录本身就是“已经收集到的死亡详情”。如果某个死因不知道，原文示例的做法是直接记录 `DDORRES = UNKNOWN`、`DDSTRESC = UNKNOWN`，而不是用 `NOT DONE`。DD 的 Assumption 也没有给 `--STAT` 留位置，所以不要给 DD 硬加 `DDSTAT`。

---

## 4. 关键派生规则

1. **记录何时创建**：只有受试者死亡且收集了死亡详情时才建 DD。一个受试者可以有多条：主要死因、次要死因、死亡地点、是否目击等，每条一个 `DDTESTCD`。
2. **`DDTESTCD`/`DDTEST` 的确定**：必须取自 `(DTHDXCD)`/`(DTHDX)`。主要死因用 `PRCDTH`/`Primary Cause of Death`，次要死因用 `SECDTH`/`Secondary Cause of Death`，死亡地点用 `LOCDTH`/`Location of Death`（均为原文示例值）。若有多个次要死因，可建多条 `SECDTH` 记录，用 `DDSEQ` 区分。
3. **`DDORRES` 的填写**：按 CRF/死亡证明/研究者记录原样填写，保留原始拼写与缩写（如 `CHF`、`MI`）。字符型，不存数值。
4. **`DDSTRESC` 的标准化**：把 `DDORRES` 转成标准表述。原文示例把 `CHF` 标准化为 `CONGESTIVE HEART FAILURE`、把 `MEMORIAL HOSPITAL` 标准化为 `HOSPITAL`。标准化规则要写进 define 或 cSDRG，保证可复现。
5. **`DDRESCAT` 的使用**：当 CRF 收集了“是否与治疗相关”时，把结论放 `DDRESCAT`（`TREATMENT RELATED`、`NONTREATMENT RELATED`、`UNDETERMINED`、`ACCIDENTAL` 等，见原文示例）。它是 Variable Qualifier，修饰的是结果，不是主题。
6. **`DDEVAL` 的使用**：只有当死因判断是“人/委员会做出的主观评估”时才填，如 `INVESTIGATOR`、`ADJUDICATION COMMITTEE`。如果死因直接抄自死亡证明、没有评估者角色，可留空。
7. **`DDDTC` 的填写**：填“死亡详情被收集/评估”的日期时间，ISO 8601 格式。**不要**想当然地填死亡日期；死亡日期在 DM 的 `DTHDTC`。若评估日期与死亡日期相同，也照实填，不要为了“看起来一致”而改。
8. **`DDDY` 的计算**：`DDDY = DDDTC - RFSTDTC`，规则同其他域：给药前为负、给药当天及以后为正、没有 0。`DDDTC` 或 `RFSTDTC` 不完整时不计算。
9. **与 AE 致死事件的关联**：DD 不复制 AE 的 `AEOUT`、`AESDTH`。若需要说明“这条 DD 记录对应哪条 AE 致死事件”，用 [[RELREC_记录关系]] 建立 `AE` 与 `DD` 的记录级关系（原文第二个 Example 就是 DS/AE/DD 三域用 RELREC 关联）。
10. **与 DS 死亡处置的关联**：DS 里的 `DSTERM = SUDDEN CARDIAC DEATH`、`DSDECOD = DEATH` 是“死亡作为处置事件”；DD 是“死因诊断”。两者可以同值也可以不同值，不要强行让它们相等，必要时用 RELREC 关联。
11. **与 DM 死亡信息的一致性**：DD 存在意味着该受试者应死亡，DM 的 `DTHFL` 应为 `Y`，`DTHDTC` 应有值（已知时）。若 DM 没有死亡标志而 DD 有记录，属于跨域逻辑错误。
12. **多条死因的排序**：`DDSEQ` 建议按“主要死因 → 次要死因 → 死亡地点 → 其他”的业务顺序编号，便于审阅者阅读；`DDSEQ` 只需唯一，不要求连续。
13. **死因未知的处理**：原文示例中，不知道死因时 `DDORRES = UNKNOWN`、`DDSTRESC = UNKNOWN`，仍然建记录。这样能区分“不知道”与“没收集”。
14. **尸检数据不进 DD**：若收集了尸检发现，应按 [[PR_操作与程序]] 记录尸检操作，其发现放到相应的发现类域（如 [[LB_实验室检查]]、[[MI_显微镜发现]] 等），不要塞进 DD。
15. **死因编码的处理**：DD 本身没有专门的“编码变量”。如果项目需要对死因做 MedDRA 或 ICD 编码，编码结果通常放 SUPPDD（或按项目约定的编码域），`DDORRES`/`DDSTRESC` 仍保留文字死因。不要为了放编码而擅自给 DD 加 `DDDECOD` 列。
16. **与死亡证明的一致性**：若 `DDORRES` 直接抄自死亡证明，应保持原文；若研究者有不同的临床判断，应另建一条记录或用 `DDEVAL` 区分，不要把两种结论合并成一句。跨来源的差异应在 cSDRG/define 中说明处理规则。

---

## 5. 与其他域的关系

- **与 [[DM_人口学]]**：`USUBJID` 必须存在于 DM；DD 有记录时 DM 的 `DTHFL = Y`、`DTHDTC` 应有值（已知时）。DM v3.4 中 `DTHDTC`/`DTHFL` 都是 Record Qualifier、`Exp`，且 `DTHFL` 在死亡日期未知时也必须填 `Y`。`DDDY` 依赖 DM 的 `RFSTDTC`。DM 是受试者级“死亡事实”，DD 是“死亡原因细节”。
- **与 [[DS_处置]]**：DS 记录死亡作为处置事件（`DSTERM`/`DSDECOD = DEATH`，`DSCAT = DISPOSITION EVENT`）；DD 记录死因诊断。原文示例明确演示了同一受试者的 DS 死亡记录与 DD 主要死因记录通过 RELREC 关联。
- **与 [[AE_不良事件]]**：AE 记录导致死亡的不良事件（`AESDTH = Y`、`AEOUT = FATAL`）；DD 记录死亡原因评估。原文强调 DD 不用于“汇总”AE 的 `AEOUT`/`AESDTH`，相关数据用 RELREC 链接。
- **与 [[RELREC_记录关系]]**：当需要把 DD 的某条死因记录与 AE 的致死事件、DS 的死亡处置显式关联时，用 RELREC。原文第二个 Example 给出了 `DS`、`AE`、`DD` 三域同一 `RELID` 的写法。
- **与 [[PR_操作与程序]]**：尸检是程序，不是 DD 的发现；尸检操作进 PR，尸检发现进相应发现域。
- **与 [[SUPP_补充限定]]（SUPPDD）**：DD 没有的补充信息（如死亡证明编号、死亡证明语言、额外备注）放 SUPPDD，不要擅自给 DD 加列。DD 的 Assumption 也列出了“一般不用”的限定变量（`--POS`、`--BODSYS`、`--SPEC`、`--METHOD`、`--BLFL` 等）。
- **与 [[CO_评论]]**：对死亡的自由文本叙述放 CO，不要塞进 `DDORRES` 当“大段描述”。

---

## 6. 完整示例记录

下面演示受试者 `ABC-001-001` 死亡后的三条 DD 记录：主要死因、次要死因、死亡地点。假设 `RFSTDTC = 2024-03-01`，死亡日期为 2024-05-18，死亡详情评估日期为 2024-05-20，因此 `DDDY = 81`。

| STUDYID | DOMAIN | USUBJID | DDSEQ | DDTESTCD | DDTEST | DDORRES | DDSTRESC | DDRESCAT | DDEVAL | DDDTC | DDDY |
|---|---|---|---|---|---|---|---|---|---|---|---|
| ABC-001 | DD | ABC-001-001 | 1 | PRCDTH | Primary Cause of Death | ACUTE MYOCARDIAL INFARCTION | ACUTE MYOCARDIAL INFARCTION | TREATMENT RELATED | INVESTIGATOR | 2024-05-20 | 81 |
| ABC-001 | DD | ABC-001-001 | 2 | SECDTH | Secondary Cause of Death | CHF | CONGESTIVE HEART FAILURE | NONTREATMENT RELATED | INVESTIGATOR | 2024-05-20 | 81 |
| ABC-001 | DD | ABC-001-001 | 3 | LOCDTH | Location of Death | MEMORIAL HOSPITAL | HOSPITAL | | | 2024-05-20 | 81 |

**这个例子在演示什么**：

- 行 1：主要死因，`DDORRES` 与 `DDSTRESC` 相同；`DDRESCAT` 说明评估为治疗相关；`DDEVAL` 记录评估者为研究者。
- 行 2：次要死因，`DDORRES = CHF` 是缩写，`DDSTRESC = CONGESTIVE HEART FAILURE` 是标准化后的完整表述，体现“原值/标准值”的区别。
- 行 3：死亡地点，`DDORRES = MEMORIAL HOSPITAL` 标准化为 `HOSPITAL`；地点不涉及治疗相关性，`DDRESCAT` 与 `DDEVAL` 留空。
- 三条记录 `DDDTC` 都是 2024-05-20，表示同一次死亡详情评估；它不是死亡日期 2024-05-18。
- `DDDY = 81` 由 `DDDTC` 相对 `RFSTDTC = 2024-03-01` 计算：3 月 1 日为第 1 天，5 月 20 日为第 81 天。

配套地，DM 中该受试者应有 `DTHFL = Y`、`DTHDTC = 2024-05-18`；DS 中应有一条 `DSTERM = DEATH`、`DSDECOD = DEATH` 的处置记录；AE 中若有致死事件，应有 `AESDTH = Y`、`AEOUT = FATAL`。这四者通过 `USUBJID` 对齐，需要记录级关联时再用 RELREC。

---

## 7. 常见错误与 Pinnacle 21 常报问题

DD 的检查重点不是“记录多不多”，而是“跨域死亡信息是否自洽”：DM 有没有死亡标志、DS 有没有死亡处置、AE 有没有致死事件、DD 的死因是否与它们讲得通。下面按结构、CT、日期、逻辑、关系五类列出常见问题。

1. **`DDTESTCD` 不在 `(DTHDXCD)` 中**：自己造 `CAUSE`、`DEATH1` 之类。P21 常见提示大意是“值不在 codelist DTHDXCD 中”。应使用 `PRCDTH`、`SECDTH`、`LOCDTH` 等标准值。
2. **`DDTESTCD` 与 `DDTEST` 不匹配**：如 `PRCDTH` 配 `Secondary Cause of Death`。两者必须一一对应。
3. **`DDSTRESC` 为空但 `DDORRES` 有值**：两者都是 Exp，必须都填；常见于只映射原值、忘了标准化。
4. **把 `DDDTC` 当成死亡日期**：直接填 DM 的 `DTHDTC`，导致“评估日期”与“死亡日期”被混为一谈。原文明确说 `DDDTC` 不一定是死亡日期。
5. **死因未知时不建记录**：导致“不知道死因”和“没收集”无法区分。原文示例用 `UNKNOWN` 明确表达“未知”。
6. **把 AE/DS 信息复制进 DD**：在 DD 里重复 `AEOUT`、`AESDTH`、`DSTERM` 的内容。DD 不用于汇总这些，相关记录用 RELREC 关联即可。
7. **把尸检发现写进 DD**：尸检是程序，应按 PR + 相应发现域处理。
8. **DD 有记录但 DM 无 `DTHFL = Y`**：跨域逻辑矛盾。P21 常见提示大意是“DD 记录对应的受试者在 DM 中未标记死亡”。
9. **`DDRESCAT` 滥用**：把“心血管系统”“呼吸系统”等医学分类塞进 `DDRESCAT`，或把“主要/次要”塞进去。`DDRESCAT` 是结果分类（治疗相关/无关/未定/意外）。
10. **`DDEVAL` 填了日期或姓名**：`DDEVAL` 是 `(EVAL)` 角色代码，不是日期也不是人名。
11. **`DDDY` 算成 0 或差一天**：`DDDTC = RFSTDTC` 时应为 1；部分日期不完整时不应硬算。
12. **`DDDTC` 非 ISO 8601**：写成 `2024/05/20`、`20-MAY-2024`，或把只有年月的日期补成具体日。
13. **`DDSEQ` 重复**：同一 `USUBJID` 内两条记录 `DDSEQ` 相同。P21 常见提示大意是“--SEQ 在受试者内不唯一”。
14. **`USUBJID` 不在 DM 中**：DD 出现 DM 没有的受试者。P21 常见提示大意是“USUBJID 不在 DM 中”。
15. **给 DD 擅自加列**：如 `DDAUTOPSY`、`DDCAUSE`。非标信息应进 SUPPDD。

---

## 8. v3.4 与 v3.3 差异（对照）

**v3.4 基线**：DD 在 SDTMIG v3.4（对应 SDTM v2.0）中属于 Findings 类，结构为“One record per finding per subject”，Key 为 `STUDYID, USUBJID, DDTESTCD`，共 **12 个变量**；`DDTESTCD`/`DDTEST` 为 Topic/Synonym，`DDORRES`/`DDSTRESC` 为结果，`DDDTC` 是收集日期（不是死亡日期）。

v3.4 与本域 v3.3 的变量集/结构一致；差异仅在 CT 版本与 define 的版本声明（SDTMIG 3.4 / SDTM 2.0）。

**从 3.3 升级到 3.4 的动作**：无需改变量结构；复核 `(DTHDXCD)`（C116108）、`(DTHDX)`（C116107）、`(EVAL)`（C78735）等 codelist 的 Submission Value；确保 DD 与 DM 的 `DTHDTC`/`DTHFL`、DS 的 `DEATH`、AE 的 `AESDTH`/`AEOUT` 对齐，define 声明 SDTMIG 3.4 / SDTM 2.0。全项目级差异见 [[10_版本差异_v3.3与v3.4]]。

---

## 相关笔记

- [[00_SDTM教程总索引]]
- [[03_域的分类与数据集结构]]
- [[04_变量角色与Core属性]]
- [[05_变量命名与派生规则]]
- [[06_日期时间与ISO8601]]
- [[07_受控术语与编码]]
- [[DM_人口学]]
- [[DS_处置]]
- [[AE_不良事件]]
- [[PR_操作与程序]]
- [[CO_评论]]
- [[SUPP_补充限定]]
- [[RELREC_记录关系]]
- [[09_DefineXML与Pinnacle21]]
- [[10_版本差异_v3.3与v3.4]]
