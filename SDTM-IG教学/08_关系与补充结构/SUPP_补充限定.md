---
title: SUPP 补充限定（Supplemental Qualifiers）
tags:
  - SDTM
  - SDTMIG34
  - 关系与补充结构
  - SUPP
category: 关系与补充结构
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
related:
  - "[[00_SDTM教程总索引]]"
  - "[[RELREC_记录关系]]"
  - "[[RELSUB_受试者关系]]"
  - "[[POOLDEF_池定义]]"
  - "[[FA_发现类About总论]]"
  - "[[CO_评论]]"
  - "[[SC_受试者特征]]"
  - "[[DM_人口学]]"
created: 2026-12-06
---

# SUPP 补充限定（Supplemental Qualifiers）

> 一句话：SDTM 不允许随便加列，SUPP-- 就是“给已有记录补一个标准变量装不下的限定值”的官方出口——**一行只装一个变量值**，靠 `QNAM` 竖着放。
> 读者定位：零基础；读完能判断一条信息该进 SUPP、FA、RELREC 还是干脆换域，能自己写 `suppae.xpt`，也知道 QVAL 为什么不能为空、同一 QNAM 为什么不能一父多值。

分类：关系与补充结构 ｜ 总索引：[[00_SDTM教程总索引]] ｜ 相关：[[RELREC_记录关系]]、[[FA_发现类About总论]]、[[CO_评论]]、[[SC_受试者特征]]

---

## 1. 用途与适用场景

SUPP--（Supplemental Qualifiers，补充限定）解决的是一个非常具体的问题：**数据收集到了，但父域里没有对应的标准变量，而 SDTM 又不允许你给父域加列。**

SDTMIG v3.4 第 8.4 节开宗明义：SDTM 不允许增加新变量，所以用 Supplemental Qualifiers 特殊用途数据集来承载非标准变量，并把它们关联回 Events、Findings、Interventions 三大观测类或 DM 的父记录。

它有两种典型内容：

1. **非标准变量（non-standard variable）**：CRF 上收集了一个字段，但标准域没有对应变量。例如 AE 的“其他医学重要 SAE 说明”、QS 的“问卷语言版本”、MB 的“定量量表名称”。
2. **归因（attribution）**：对一条或多条观测的主观解释或分类，例如“这条 ECG 是否被裁定为有临床意义”“这个 AE 的因果关系由独立裁定委员会判定”。归因可能有多个人/机构各自给结论，SUPP-- 允许用不同 `QNAM` 分别承载。

SUPP-- 的一个关键设计是“**竖着放**”：父域里一个变量一列，SUPP 里一个变量值一行。父域 `AESEQ = 1` 的 AE 有 3 个非标属性，就写 3 行 SUPPAE，`QNAM` 分别是 3 个变量名，`QVAL` 分别是 3 个值。分析时按 `QNAM` 转置回宽表，就得到父域的“虚拟列”。

### 1.1 什么时候用 SUPP

| 场景 | 用 SUPP？ | 说明 |
|---|---|---|
| CRF 收集了“AE 是否导致住院”的补充说明，但标准变量只有 `AESHOSP` 的 Y/N | 用 | 补充说明放 `SUPPAE` |
| 问卷有“语言版本”（法语/德语），QS 没有标准变量 | 用 | 放 `SUPPQS`，`IDVAR = QSCAT` |
| ECG 的“临床意义”由独立裁定人判定 | 用 | 放 `SUPPEG`，`QNAM` 区分裁定人 |
| 多种族受试者的第 2、第 3 种族 | 用 | 放 `SUPPDM`，`QNAM = RACE1/RACE2` |
| 微生物检测的“定量量表名称” | 用 | 放 `SUPPMB`，`QNAM = MBQSCAL` |
| 受试者的“国籍”“双胎类型” | 不用 | 这是受试者级客观特征，放 [[SC_受试者特征]] |
| ECG 的“解释”本身是一个检项 | 不用 | 用 `EGTESTCD = INTP` 另建一条记录，不是 SUPP |
| 一条自由文本评论 | 不用 | 放 [[CO_评论]] |
| 两条记录之间的因果关系 | 不用 | 放 [[RELREC_记录关系]] |
| 数据与任何父记录都无关 | 不用 | 另建相应的 Events/Findings/Interventions 域 |

### 1.2 什么时候不该用 SUPP，而该用别的结构

这是新手最容易混的地方，必须一次讲清：

- **能用标准变量，就先用标准变量。** 例如“AE 是否严重”有 `AESER`，“是否导致住院”有 `AESHOSP`，“是否致命”有 `AESDTH`。不要因为 CRF 的措辞不同，就把这些塞进 SUPP。SUPP 是“标准表真的没有”时才用。
- **不能给父域加新变量。** SDTM 的变量集是固定的；在 `ae.xpt` 里加一列 `AESOSP` 是不允许的。正确做法是 `suppae.xpt` 里 `QNAM = AESOSP`。
- **如果这条信息本身是一条“发现/测量”，应该进 [[FA_发现类About总论]] 或相应的 Findings 域，而不是 SUPP。** 区别在于：SUPP 装的是“父记录的一个附加限定值”，它没有自己的检项名、结果、日期；FA 装的是“关于某个父事件/干预的一条独立发现”，有自己的 `FATESTCD`/`FAORRES` 等。举例：给某个 AE 做一个“严重程度评分”，如果评分是一个独立评估结果，应进 FA；如果只是给 AE 补一个“其他医学重要 SAE 说明”，进 SUPP。
- **如果问题是“两条记录之间的关系”，用 [[RELREC_记录关系]]。** SUPP 是“一条记录的变量值”，RELREC 是“两条记录的关联”。AE 由哪个 CM 治疗，是关系，不是 AE 的变量值。
- **如果是受试者级的客观属性，用 [[SC_受试者特征]]。** IG 明确举过“National Origin”“Twin Type”的例子：这些不该放 SUPPDM，而应放 SC。
- **如果是评论，用 [[CO_评论]]。** 评论即使是在同一条 CRF 记录里收集的，也应进 CO；CO 自带父记录键，不需要 RELREC。
- **如果数据与父域记录无关，另建域。** SUPP 的前提是“有一个父记录可以挂”；挂不上就不该用 SUPP。

> **零基础提示：SUPP 不是“垃圾桶”**
> 很多人把 SUPP 当成“所有放不下的东西都往里扔”。其实 SUPP 有很硬的边界：它必须能通过 `STUDYID + RDOMAIN + USUBJID + IDVAR/IDVARVAL` 精确挂到**一条（或一组）父记录**上；它的 `QVAL` 必须有值；同一个 `QNAM` 对同一条父记录只能有一个值。挂不上、值是空的、或者一条父记录有多个值，都不是“换个结构”能糊弄过去的，而是要重新判断这条数据到底该进哪个域。

### 1.3 一个父域对应一个 SUPP 数据集

IG 明确：域数据集与它的 Supplemental Qualifier 数据集是**一一对应**的。v3.1 时代那个“所有域合并成一个 `suppqual.xpt`”的选项已经废弃（deprecated）。现在的规则是：

- DM 的非标变量 → `suppdm.xpt`
- AE 的非标变量 → `suppae.xpt`
- LB 的非标变量 → `supplb.xpt`
- QS 的非标变量 → `suppqs.xpt`

数据集命名规则是 `SUPP--`，`--` 是父域缩写。如果父域被拆分（见 SDTMIG 4.1.7 Splitting Domains），数据集名可能变长，例如 `SUPPFAMH`。如果是 Associated Persons 的 Findings About 事件/干预，`SUPPAPFAMH` 会超过长度限制，这时只把 `SUPP` 缩成 `SQ`，写成 `SQAPFAMH`。

---

## 2. 数据集结构

| 项目 | 内容 |
|---|---|
| 所属类别 | Relationship（关系结构，特殊用途数据集） |
| SDTMIG 版本 | v3.4（对应 SDTM v2.0），数据集版本 3.4 |
| 数据集文件 | `supp--.xpt`，如 `suppae.xpt`、`suppdm.xpt`（v3.4 结构代码为 **SUPPQUAL**） |
| 数据集 Label | Supplemental Qualifiers for [domain name] |
| 结构（one record per …） | **One record per IDVAR, IDVARVAL, and QNAM value per subject**（每个受试者、每个父记录键、每个 `QNAM` 一行） |
| Key | `STUDYID + RDOMAIN + USUBJID + IDVAR + IDVARVAL + QNAM` |
| 是否有 `--SEQ` | **没有**。SUPP 不使用 `SUPPSEQ`；它用 `IDVAR`/`IDVARVAL` 指向父域的 `--SEQ` 等键 |
| 典型记录量级 | 父记录数 × 每个父记录的非标变量数；只保留 `QVAL` 非空的记录 |
| 排序 | 通常按 `USUBJID`、`RDOMAIN`、`IDVARVAL`、`QNAM` |
| 变量前缀 | **无**。SUPP 是固定 10 变量的结构，不随父域加前缀 |
| 一句话判断 | “父记录缺一个标准变量装不下的限定值，且这个值能挂到具体父记录上”时才建 SUPP |

补充说明：

- **数据集名与结构代码不是一回事。** v3.4 的文件/数据集名仍是 `supp--`（`suppae`、`suppdm`……），但 IG 结构表里的结构代码是 **SUPPQUAL**（“One record per IDVAR, IDVARVAL, and QNAM value per subject”）。写 define 的结构引用、按结构检索时应找 SUPPQUAL，不要把它误当成一个名为 `SUPP--` 的域。
- **SUPP 没有 `DOMAIN`。** 判断这一行属于哪个域，靠 `RDOMAIN`；`RDOMAIN` 是父域缩写，不是 `SUPPAE`。
- **`USUBJID` 是 Req。** 与 RELREC 不同，SUPP 的 `USUBJID` 不能为空（父记录一定是某个受试者的）。DM 的 SUPP 也一样。
- **`IDVAR`/`IDVARVAL` 在 DM 的 SUPP 中为空。** IG 明确：DM 是一人一行，`STUDYID + RDOMAIN + USUBJID` 已经足够定位唯一父记录，所以 `IDVAR` 和 `IDVARVAL` 都留空。这是 SUPP 唯一允许两个键都空的场景。
- **`QVAL` 是 Req，而且不能为空。** 从宽表转置生成的空值记录，提交前必须删除；否则 SUPP 会异常庞大，且 P21 会报 `QVAL` 缺失。

---

## 3. 变量逐个说明

按原文规范表顺序：`STUDYID` → `RDOMAIN` → `USUBJID` → `IDVAR` → `IDVARVAL` → `QNAM` → `QLABEL` → `QVAL` → `QORIG` → `QEVAL`。**10 个变量全部列出，`Exp` 变量也不省略。**

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| STUDYID | Study Identifier | Char | Identifier | Req | 研究编号 | 父记录所属研究的标识 |
| RDOMAIN | Related Domain Abbreviation | Char | Identifier | Req | C66734（DOMAIN），如 `DM`、`AE`、`QS`、`MB` | 父记录所在域的两位缩写；不是 `SUPP--` 自己的名字 |
| USUBJID | Unique Subject Identifier | Char | Identifier | Req | 全研究唯一的受试者 ID | 父记录所属受试者；必须与父域一致 |
| IDVAR | Identifying Variable | Char | Identifier | Exp | `*`：`--SEQ`、`--GRPID`、`QSCAT`、`MBTSTDTL` 等 | 父域中用来定位父记录的变量名；DM 的 SUPP 为空 |
| IDVARVAL | Identifying Variable Value | Char | Identifier | Exp | 字符值，如 `1`、`BPI` | `IDVAR` 的值；DM 的 SUPP 为空 |
| QNAM | Qualifier Variable Name | Char | Topic | Req | `*`：≤8 字符，字母开头，仅字母/数字/下划线 | 补充变量的“短名”，将来转置回父域时就是列名；同一父记录下不能重复 |
| QLABEL | Qualifier Variable Label | Char | Synonym Qualifier | Req | ≤40 字符 | `QNAM` 对应的长标签，通常就是转置后列的 Label |
| QVAL | Data Value | Char | Result Qualifier | Req | 任意字符值；**不能为空** | 这个补充变量在这条父记录上的值；数值也按字符存 |
| QORIG | Origin | Char | Record Qualifier | Req | `*`：常见 `CRF`、`eDT`、`Derived`、`Assigned` | 值的来源；见 SDTMIG 4.1.8 Origin Metadata |
| QEVAL | Evaluator | Char | Record Qualifier | Exp | C78735（EVAL），如 `ADJUDICATION COMMITTEE`、`SPONSOR`、`STATISTICIAN` | 评价者；只用于主观值；客观收集/推导的值必须为空 |

### 3.1 `QNAM` 的硬约束

`QNAM` 是 SUPP 的 Topic 变量，也是整个结构的“灵魂”。IG 规定：

- 长度 **不能超过 8 个字符**；
- **不能以数字开头**（`1TEST` 不合法）；
- 只能包含**字母、数字、下划线**，不能有空格、连字符、中文；
- 它通常会成为父域“横向视图”的列名，所以要和项目里的变量命名习惯一致。

常见错误是把 CRF 上的长问题名直接当 `QNAM`，例如 `AESOSPLEADTOHOSP`，超过 8 字符。正确做法是起一个短名（如 `AESOSP`），把长描述放到 `QLABEL`。

### 3.2 `QLABEL` 的 40 字符限制

`QLABEL` 是 `QNAM` 的长名，长度**不能超过 40 个字符**。SDTMIG 4.5.3.1 还把 `--TEST` 的 40 字符约定明确扩展到 SUPP 的 `QLABEL`：如果原始描述超过 40 字符，可以截取前 40 字符或缩写到 40 字符，完整描述放到 define-XML 或 cSDRG 中，并在 define 的 Origin 里引用 aCRF 页码。

不要为了“完整”把 60 个字符硬塞进 `QLABEL`；SAS v5 transport 的变量长度限制会让它被截断，审阅者反而看不到关键信息。

### 3.3 `QVAL` 的长度与超长文本

`QVAL` 是 Char，常规最大长度受 SAS v5 transport 限制（200 字符）。SDTMIG 4.5.3.2 对“超过 200 字符的文本”给了明确约定：

1. **前 200 个字符**放在父域变量里（如果这个值本来就对应父域变量）；
2. **后续每 200 个字符**放一条 SUPP-- 记录；
3. 拆分要**在单词之间**拆，不要把一个词劈开；
4. 如果超长文本本身就是一个 supplemental qualifier，**第一个 `QNAM` 用原始变量名，不带数字后缀**；
5. 后续 `QNAM` 在原名后**追加一位数字**，从 `1` 开始，例如 `QNAM`、`QNAM1`、`QNAM2`……

这条规则很实用：不要把一个 600 字符的文本硬截断成 200 字符，也不要给 `QVAL` 擅自加长到 1000；按上述分块写法，既保留信息，又符合 transport 限制。

### 3.4 `QORIG` 与 `QEVAL` 的配对

`QORIG` 表示值的来源，常见取值：

- `CRF`：直接在 CRF 上收集；
- `eDT`：电子数据传输；
- `Derived`：由其他数据推导；
- `Assigned`：由人或委员会主观判定/分配。

`QEVAL` 只用于**主观**值：当 `QORIG = Assigned` 时，`QEVAL` 应填写作出判定的角色，例如 `ADJUDICATION COMMITTEE`、`SPONSOR`、`STATISTICIAN`、`DATABASE ADMINISTRATOR`、`CLINICAL COORDINATOR` 等。客观收集或算法推导的值，`QEVAL` 必须为空。

一个常见错误是：`QORIG = Derived` 却填了 `QEVAL = SPONSOR`。推导不是“某个人主观判定”，除非这个推导本身依赖裁定；不确定时留空，并在 define 中说明。

### 3.5 同一 `QNAM` 只能有一个值

IG 规定：`STUDYID` 到 `QNAM` 这**前六列的组合必须唯一**。换句话说，同一个 `USUBJID`、同一个父记录键、同一个 `QNAM`，只能有一条 SUPP 记录。

这条规则的目的是保证审阅者可以安全地把 SUPP 转置回父域，而不会丢信息。如果同一条父记录上，同一个 `QNAM` 出现两个值，转置时必然有一个被覆盖。

那“多值”怎么办？IG 给了两条路：

1. **用不同的 `QNAM`**。最典型的例子是“AE 是否治疗中出现”由研究者和独立裁定人各自判定：不能都用 `AETRTEM`，而应写成 `AETRTEMI`（investigator）和 `AETRTEMA`（adjudicator）。
2. **用不同的 `IDVAR`/`IDVARVAL` 区分父记录范围**。例如同一个 `QNAM = QSLANG`，但 `IDVAR = QSCAT`、`IDVARVAL` 分别是 `BPI` 和 `ADAS-COG`，这样每条父记录（每个问卷类别）各有一个语言值，不算冲突。

如果既不能拆 `QNAM`、又不能改 `IDVAR`，那说明这条数据可能根本不属于“一条父记录的限定值”，应考虑 [[FA_发现类About总论]] 或另建域。

---

## 4. 关键派生规则

1. **记录何时创建**：当父域记录存在、且该记录有一个“标准变量装不下但确实属于它的限定值”时才建 SUPP 记录。父记录不存在，SUPP 记录就是悬空的。

2. **每个 `QVAL` 必须有值**：IG 明确“no records can be in SUPP-- with a null value for QVAL”。从宽表转置时产生的空值行，提交前必须删除。

3. **前六列组合唯一**：`STUDYID + RDOMAIN + USUBJID + IDVAR + IDVARVAL + QNAM` 唯一。同一父记录同一 `QNAM` 只能有一个值；多值用不同 `QNAM` 或不同 `IDVAR`（见 3.5）。

4. **`QNAM` 规则**：≤8 字符、字母开头、仅字母/数字/下划线；不能与父域已有变量重名（否则转置后列名冲突）。

5. **`QLABEL` 规则**：≤40 字符；超长按 4.5.3.1 截断/缩写，完整描述放 define/cSDRG。

6. **`QVAL` 规则**：常规 ≤200 字符；超长按 4.5.3.2 分块，`QNAM`、`QNAM1`、`QNAM2`……；数值也按字符存，不要带千分位或单位（单位应另设一个 `QNAM`，如 `--ORRESU` 的补充）。

7. **`QORIG` 规则**：必填；用 Origin 的标准取值（`CRF`、`eDT`、`Derived`、`Assigned` 等），不要写中文或自由描述。

8. **`QEVAL` 规则**：客观值留空；主观值（`QORIG = Assigned`）填角色。`QEVAL` 不是“操作人姓名”，而是“评价者角色”。

9. **DM 的 SUPP 特殊处理**：`IDVAR` 和 `IDVARVAL` 都为空，因为 DM 一人一行，`STUDYID + RDOMAIN + USUBJID` 足以定位父记录。不要写 `IDVAR = DMSEQ`（DM 没有 `DMSEQ`）。

10. **非 DM 的 SUPP**：`IDVAR` 用父域中能唯一定位的变量，常见 `--SEQ`；如果要给一组记录共享同一个限定值，用 `--GRPID`，`IDVARVAL` 填组值。IG 明确：`--GRPID` 在 SUPP 里同样可以像在 RELREC 里那样“压缩”多条父记录。

11. **`RDOMAIN` 规则**：填父域的两位缩写（`AE`、`CM`、`LB`、`QS`、`MB`、`DM`），不要写 `SUPPAE`、不要小写、不要写全称。

12. **数据集命名**：`supp--.xpt`，与父域一一对应；拆分域用长名（`SUPPFAMH`）；Associated Persons 的 Findings About 用 `SQAPFAMH`。不要把所有域合并成一个 `suppqual.xpt`。

13. **不要用 SUPP 装“新观测”**：如果这条数据有自己的检项、结果、日期，它应该是一条独立记录（FA/Findings/Events），而不是父记录的一个限定值。

14. **不要用 SUPP 装“关系”**：两条记录之间的关系用 [[RELREC_记录关系]]；SUPP 不表达“这两条记录相关”，只表达“这条记录多了一个变量值”。

15. **不要用 SUPP 装“评论”**：评论用 [[CO_评论]]；CO 自带父键，不需要 RELREC，也不需要 SUPP。

---

## 5. 与其他域的关系

- **与 [[DM_人口学]]（SUPPDM）**：多种族的 `RACE1`/`RACE2`、原始种族 `RACEOTH`、其他非标人口学信息放这里。DM 的 SUPP 中 `IDVAR`/`IDVARVAL` 为空，这是最重要的例外。
- **与 [[AE_不良事件]]（SUPPAE）**：`AESOSP`（其他医学重要 SAE）、`AETRTEM`（治疗中出现标志）等。`IDVAR = AESEQ`，`IDVARVAL` 填对应 AE 的序号。
- **与 [[LB_实验室检查]]（SUPPLB）**：非标的检测细节、稀释倍数、量表名称等。注意不要把 `LBORRES`/`LBSTRESC` 能装的结果塞进 SUPP。
- **与 [[EG_心电图检查]]（SUPPEG）**：ECG 的裁定结论、机器解释之外的补充属性。若“解释”本身是检项，用 `EGTESTCD = INTP`，不要用 SUPP。
- **与 [[QS_问卷]]（SUPPQS）**：问卷语言版本是经典例子，`IDVAR = QSCAT`，`IDVARVAL = BPI`/`ADAS-COG`，一个问卷类别一个语言值。
- **与 [[MB_微生物学样本]]（SUPPMB）**：定量量表名称、培养基类型、稀释倍数等。IG 的例子就用了 `MBQSCAL`、`MBMEDTYP`、`MBDILFCT`。
- **与 [[FA_发现类About总论]]**：边界是“限定值 vs 独立发现”。给父记录补一个属性 → SUPP；对父事件/干预做一次独立评估并产生自己的检项/结果 → FA。
- **与 [[RELREC_记录关系]]**：边界是“变量值 vs 记录关系”。SUPP 和 RELREC 都靠父键工作，但 SUPP 是“给一条记录加变量”，RELREC 是“把两条记录连起来”。
- **与 [[CO_评论]]**：评论一律进 CO；CO 与 SUPP 的区别是，CO 的 `COVAL` 是自由文本评论，SUPP 的 `QVAL` 是结构化的限定值。
- **与 [[SC_受试者特征]]**：受试者级客观特征（国籍、双胎类型、吸烟史、教育程度）进 SC，不要进 SUPPDM。
- **与 [[POOLDEF_池定义]] / [[RELSUB_受试者关系]] / [[RELSPEC_相关样本_v3.4]]**：这三者是“关系/池”结构，不是“补充变量”结构；不要因为名字里都有“补充/关系”就混用。
- **与 [[GF_基因组学发现]] / [[BS_生物样本发现]] / [[BE_生物样本事件]]**：v3.4 新增域同样可以挂 SUPP--（`suppgf`、`suppbs`、`suppbe`），命名与规则不变；前提仍是能通过 `IDVAR`/`IDVARVAL` 挂到具体父记录。

---

## 6. 完整示例记录

### 6.1 `suppae.xpt`：给 AE 补三个非标属性

这个例子在演示：同一条 AE（`AESEQ = 3`）有三个非标属性，分别用三个不同的 `QNAM` 承载；其中 `AESOSP` 是 CRF 收集，`AETRTEM` 是推导，`AEADJ` 是独立裁定委员会的主观判定，所以 `QEVAL` 有值。

| Row | STUDYID | RDOMAIN | USUBJID | IDVAR | IDVARVAL | QNAM | QLABEL | QVAL | QORIG | QEVAL |
|---|---|---|---|---|---|---|---|---|---|---|
| 1 | ABC-001 | AE | ABC-001-001 | AESEQ | 3 | AESOSP | Other Medically Important SAE | HEPATIC FAILURE | CRF | |
| 2 | ABC-001 | AE | ABC-001-001 | AESEQ | 3 | AETRTEM | Treatment Emergent Flag | Y | Derived | |
| 3 | ABC-001 | AE | ABC-001-001 | AESEQ | 3 | AEADJ | Adjudicated Causality | RELATED | Assigned | ADJUDICATION COMMITTEE |
| 4 | ABC-001 | AE | ABC-001-001 | AESEQ | 7 | AESOSP | Other Medically Important SAE | NONE | CRF | |
| 5 | ABC-001 | AE | ABC-001-001 | AESEQ | 7 | AETRTEM | Treatment Emergent Flag | N | Derived | |
| 6 | ABC-001 | AE | ABC-001-001 | AESEQ | 7 | AEADJ | Adjudicated Causality | NOT RELATED | Assigned | ADJUDICATION COMMITTEE |

读法：

- 第 1–3 行都属于 `AESEQ = 3` 的那条 AE；三个 `QNAM` 不同，所以不违反“同一父记录同一 `QNAM` 只能一个值”。
- 第 4–6 行属于 `AESEQ = 7` 的另一条 AE。
- `QVAL` 全部有值；没有把空值转置进来。
- `AEADJ` 是主观裁定，`QORIG = Assigned`、`QEVAL = ADJUDICATION COMMITTEE`；`AETRTEM` 是算法推导，`QORIG = Derived`、`QEVAL` 为空。

### 6.2 `suppdm.xpt`：多种族受试者

这个例子在演示：DM 的 SUPP 中 `IDVAR`/`IDVARVAL` 必须为空，因为 DM 一人一行。

| Row | STUDYID | RDOMAIN | USUBJID | IDVAR | IDVARVAL | QNAM | QLABEL | QVAL | QORIG | QEVAL |
|---|---|---|---|---|---|---|---|---|---|---|
| 1 | ABC-001 | DM | ABC-001-001 | | | RACE1 | Race 1 | WHITE | CRF | |
| 2 | ABC-001 | DM | ABC-001-001 | | | RACE2 | Race 2 | ASIAN | CRF | |
| 3 | ABC-001 | DM | ABC-001-001 | | | RACEOTH | Race, Other | BRAZILIAN | CRF | |

读法：

- DM 里该受试者的 `RACE = MULTIPLE`，具体种族拆到 SUPPDM 的 `RACE1`、`RACE2`；`RACEOTH` 存“其他，请说明”的原文。
- `IDVAR`、`IDVARVAL` 都空；如果写成 `IDVAR = DMSEQ`，就是错误，因为 DM 没有 `DMSEQ`。

### 6.3 `suppqs.xpt`：用 `IDVAR = QSCAT` 表达“每个问卷一个语言值”

这个例子在演示：同一个 `QNAM = QSLANG`，通过不同的 `IDVARVAL`（问卷类别）区分父记录范围，所以同一受试者可以有多条记录而不冲突。

| Row | STUDYID | RDOMAIN | USUBJID | IDVAR | IDVARVAL | QNAM | QLABEL | QVAL | QORIG | QEVAL |
|---|---|---|---|---|---|---|---|---|---|---|
| 1 | ABC-001 | QS | ABC-001-001 | QSCAT | BPI | QSLANG | Questionnaire Language | FRENCH | CRF | |
| 2 | ABC-001 | QS | ABC-001-001 | QSCAT | ADAS-COG | QSLANG | Questionnaire Language | FRENCH | CRF | |
| 3 | ABC-001 | QS | ABC-001-001 | QSCAT | SF-36 | QSLANG | Questionnaire Language | GERMAN | CRF | |

读法：

- 同一个 `QNAM`、同一个受试者，但 `IDVARVAL` 不同，所以每条“父记录”各有一个值，不违反唯一性。
- 如果同一个问卷类别下出现两个 `QSLANG` 值，那就是错误，必须拆 `QNAM` 或确认数据是否收集错了。

---

## 7. 常见错误与 Pinnacle 21 常报问题

1. **`QVAL` 为空**：转置时把空值也生成了 SUPP 记录。IG 明确要求提交前删除 `QVAL` 为空的记录；P21 常见提示大意是“SUPP 中 QVAL 缺失”。

2. **同一父记录同一 `QNAM` 有多个值**：违反前六列唯一性。转置回父域时会丢信息；应改用不同 `QNAM`（如 `AETRTEMI`/`AETRTEMA`）或不同 `IDVAR` 区分。

3. **`QNAM` 超过 8 字符**：如 `AESOSPITAL`。SAS 变量名限制和 IG 规则都不允许；应缩写并在 `QLABEL` 里写全。

4. **`QNAM` 以数字开头或含非法字符**：如 `1TEST`、`AE-SOSP`、`AE SOSP`。只允许字母开头，且只含字母、数字、下划线。

5. **`QLABEL` 超过 40 字符**：被 transport 截断，审阅者看不到完整标签；应按 4.5.3.1 缩写，完整描述放 define/cSDRG。

6. **`QORIG` 缺失或用了非标准值**：如写“CRF 录入”“研究者填写”。`QORIG` 是 Req，应使用 Origin 的标准取值（`CRF`、`eDT`、`Derived`、`Assigned` 等）。

7. **客观数据填了 `QEVAL`**：例如 `QORIG = Derived` 却填 `QEVAL = SPONSOR`。客观值/推导值的 `QEVAL` 必须为空；只有主观判定才填角色。

8. **DM 的 SUPP 填了 `IDVAR = DMSEQ`**：DM 没有 `DMSEQ`，且一人一行不需要 `IDVAR`；DM 的 SUPP 中 `IDVAR`/`IDVARVAL` 应为空。

9. **`RDOMAIN` 写错**：写成 `SUPPAE`、`AE `（带空格）、`ae`（小写）或 `Adverse Events`（全称）。必须是 `(DOMAIN)` 里的两位大写缩写。

10. **把标准变量塞进 SUPP**：例如把 `AESTDTC`、`AESER` 写成 SUPPAE 的 `QNAM`。这些在父域已有标准变量，应直接填父域，不应进 SUPP。

11. **把评论放 SUPP**：把自由文本评论写成 `QNAM = COMMENT`。评论应进 [[CO_评论]]，CO 才是评论的标准结构。

12. **把受试者级客观数据放 SUPP**：例如国籍、双胎类型、吸烟史。IG 明确这些应进 [[SC_受试者特征]]，不是 SUPPDM。

13. **SUPP 记录找不到父记录**：`IDVARVAL` 与父域 `--SEQ` 对不上，或 `USUBJID` 在父域不存在。P21 常见提示大意是“SUPP 记录无法关联到父域记录”。

14. **数据集命名错误**：写成 `supp_ae.xpt`、`supp-ae.xpt`、`supplemental_ae.xpt`。规范是 `suppae.xpt`；拆分域用 `SUPPFAMH`；Associated Persons 用 `SQAPFAMH`。

15. **所有域合并成一个 `suppqual.xpt`**：这是 v3.1 的旧做法，已废弃。每个父域一个 SUPP 数据集。

16. **`QVAL` 被硬截断**：长文本只保留前 200 字符，后面的信息丢失。应按 4.5.3.2 用 `QNAM1`、`QNAM2` 分块。

17. **`QNAM` 与父域变量重名**：例如在 SUPPAE 里用 `AESER` 作为 `QNAM`，转置回父域时会和标准变量冲突。`QNAM` 应是父域没有的名字。

18. **`IDVAR` 用了父域不存在的变量**：例如 LB 写 `LBGRPID` 但父域没有这一列。`IDVAR` 必须是父域真实存在的变量。

---

## 8. v3.4 与 v3.3 差异（对照）

**v3.4 基线**：本域在 SDTMIG v3.4（对应 SDTM v2.0）中对应结构代码 **SUPPQUAL**，结构为 “One record per IDVAR, IDVARVAL, and QNAM value per subject”，Key 为 `STUDYID + RDOMAIN + USUBJID + IDVAR + IDVARVAL + QNAM`，共 10 个变量。实际提交时数据集名仍是 `supp--`（按父域命名），SUPPQUAL 只是结构代码。

| 变化 | v3.3 | v3.4 | 影响 |
|---|---|---|---|
| 新增变量 | — | — | 无 |
| 删除变量 | — | — | 无 |
| 角色/Core | Identifier 4 + Topic 1 + Synonym Qualifier 1 + Result Qualifier 1 + Record Qualifier 3 | 同左 | 无变化 |
| 结构/Key | 10 变量，结构代码 SUPPQUAL | 同左（结构表以 SUPPQUAL 列出） | 无结构变化 |
| CT/版本声明 | `RDOMAIN`=C66734、`QEVAL`=C78735 | 同一 codelist 的 CT 版本更新 | 随当年 CT 包核对；`QNAM`/`QLABEL` 建议值见 Appendix C2 |

**从 3.3 升级到 3.4 的动作**：变量集、结构、唯一性规则不变；重点复核 `QNAM` 是否与 v3.4 新增域（GF、CP、BE、BS 等）的标准变量重名、`QORIG`/`QEVAL` 取值是否符合最新 Origin/Evaluator CT，以及 define 中 SUPP 的 Value-Level Metadata 是否完整、结构代码是否按 SUPPQUAL 声明。

---

## 相关笔记

- [[00_SDTM教程总索引]]
- [[08_关系结构总览_SUPP_RELREC_POOLDEF]]
- [[RELREC_记录关系]]
- [[RELSUB_受试者关系]]
- [[POOLDEF_池定义]]
- [[RELSPEC_相关样本_v3.4]]
- [[GF_基因组学发现]]
- [[BS_生物样本发现]]
- [[BE_生物样本事件]]
- [[DM_人口学]]
- [[AE_不良事件]]
- [[LB_实验室检查]]
- [[EG_心电图检查]]
- [[QS_问卷]]
- [[MB_微生物学样本]]
- [[FA_发现类About总论]]
- [[CO_评论]]
- [[SC_受试者特征]]
- [[09_DefineXML与Pinnacle21]]
- [[10_版本差异_v3.3与v3.4]]
