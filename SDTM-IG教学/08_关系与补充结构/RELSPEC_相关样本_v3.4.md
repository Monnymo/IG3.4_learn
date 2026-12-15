---
title: RELSPEC 相关样本（Related Specimens，v3.4）
tags:
  - SDTM
  - SDTMIG34
  - 关系与补充结构
  - RELSPEC
category: 关系与补充结构
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
related:
  - "[[00_SDTM教程总索引]]"
  - "[[RELREC_记录关系]]"
  - "[[RELSUB_受试者关系]]"
  - "[[POOLDEF_池定义]]"
  - "[[SUPP_补充限定]]"
  - "[[BE_生物样本事件]]"
  - "[[BS_生物样本发现]]"
  - "[[GF_基因组学发现]]"
  - "[[CP_细胞表型发现]]"
  - "[[LB_实验室检查]]"
created: 2026-12-06
---

# RELSPEC 相关样本（Related Specimens，v3.4）

> 一句话：RELSPEC 是一张“**样本谱系表**”——**每个样本一行**，`REFID` 标识这个样本自己，`PARENT` 指向它的父样本，`LEVEL` 标出它在谱系中的层级。它记录的是“样本从哪来”，不是在记录“关系类型”，也不是受试者关系或记录关系。
>
> **版本提示：RELSPEC 是 SDTMIG v3.4 从 SDTMIG-PGx 并入的 Relationship 类域。SDTMIG v3.3 主 IG 的域清单里没有这个域，也没有正式的 `relspec.xpt` 规范；v3.3 项目只能用 RELREC 或 SUPP 变通，不能提交 `relspec.xpt`。**

分类：关系与补充结构 ｜ 总索引：[[00_SDTM教程总索引]] ｜ 相关：[[RELREC_记录关系]]、[[RELSUB_受试者关系]]、[[POOLDEF_池定义]]、[[SUPP_补充限定]]

---

## 1. 用途与适用场景

RELSPEC（Related Specimens）描述**样本与样本之间的谱系关系**。它回答的核心问题只有一个：**“这个样本是从哪个样本来的，它处在样本处理链条的第几层？”**

典型场景包括：

- 一支全血样本 `S001` 离心后分出若干血浆等分样本 `S001-A`、`S001-B`；
- 血浆样本 `S001-A` 再继续分装成更小的子等分 `S001-A1`；
- 全血样本提取 DNA，形成 DNA 样本 `S001-C`；
- 一个原始组织样本经过切片、消化、冻存等处理，形成多个下游样本；
- 样本在生物样本库中按“原始样本—等分—子等分”形成多级层级，需要保留完整来源链。

这些场景的共同点是：**样本是分层的**。每个样本有唯一的样本标识 `REFID`，除最上游的原始样本外，每个样本都有一个父样本；`PARENT` 存父样本的 `REFID`，`LEVEL` 存层级深度。把同一受试者的所有样本按 `PARENT` 串起来，就得到一棵**样本谱系树**。

### 1.1 三层关系要分清

SDTM 里有三种“关系”结构，回答的问题完全不同，不能混用：

| 层级 | 结构 | 回答的问题 | 例子 |
|---|---|---|---|
| 受试者—受试者 | [[RELSUB_受试者关系]] | 谁和谁是什么亲属关系 | 母亲与孩子、双胞胎 |
| 样本—样本 | **RELSPEC（v3.4）** | 这个样本从哪个样本来、处在第几层 | 全血 `S001` → 血浆 `S001-A` |
| 记录—记录 | [[RELREC_记录关系]] | 哪条记录和哪条记录相关 | AE 与治疗它的 CM |

判断方法很直接：关系两端如果是“人”，用 RELSUB；如果是“记录”，用 RELREC；如果是“样本标识”（如 `S001`、`S001-A`），才考虑 RELSPEC。

### 1.2 什么时候用 RELSPEC

| 场景 | 用 RELSPEC？ | 说明 |
|---|---|---|
| 一个采集样本等分成多个 aliquots | 用 | 每个等分样本一行，`PARENT` 指向原样本 |
| 全血衍生出血浆、血清、DNA | 用 | 每个衍生样本一行，`PARENT` 指向来源样本 |
| 多级等分（原始 → 等分 → 子等分） | 用 | 逐级记录，`LEVEL` 逐级递增 |
| 样本在生物样本库中的处理谱系 | 用 | 用 `REFID` + `PARENT` + `LEVEL` 保留来源链 |
| 样本与受试者的关系 | **不用** | 用 `USUBJID` + 各域的 `--REFID`/`--SPID` |
| 样本的检测结果 | **不用** | 用 LB、MB、BS、GF、CP、IS 等 Findings 域 |
| 样本的采集、处理、储存、运输事件 | **不用** | 用 BE（Biospecimen Events） |
| 两个受试者是母子 | **不用** | 用 [[RELSUB_受试者关系]] |
| 两条记录相关 | **不用** | 用 [[RELREC_记录关系]] |
| 受试者池 | **不用** | 用 [[POOLDEF_池定义]]；那是“受试者池”，不是“样本谱系” |

### 1.3 为什么 v3.3 主 IG 用不了

RELSPEC 是 **SDTMIG v3.4 新增**的 Relationship 类域，来源是 SDTMIG-PGx 中的样本关系结构。SDTMIG v3.3 的主 IG 域章节里**没有** RELSPEC 的规范表，也没有 `relspec.xpt` 这个正式数据集。因此：

- v3.3 项目**不要**提交 `relspec.xpt`，P21 会把它当作“不在标准中的数据集”；
- v3.3 项目如果要表达样本谱系，只能用 [[RELREC_记录关系]]（用 `--REFID`/`--SPID` 关联样本记录）或 [[SUPP_补充限定]]（用 `QNAM` 存父样本 ID）变通；
- 变通方案必须在 define 和 cSDRG 里写清楚，说明“本项目为 v3.3，标准中没有 RELSPEC，样本谱系以变通方式表达”，避免审阅者误以为项目漏交了 v3.4 的域。

> **零基础提示：RELSPEC 是“样本的家谱”，不是“人的家谱”，也不是“关系清单”**
> 看到 “Related” 很容易联想到 RELSUB 的母子关系，或者以为它像 RELREC 一样“一条关系一行”。这两种理解都不对。RELSPEC 的主体是**样本**，粒度是**每个样本一行**：一个样本只在表里出现一次，它的父样本写在 `PARENT` 里，层级写在 `LEVEL` 里。三个等分样本不是“三条关系”，而是“三个样本三行”，每行的 `PARENT` 都指向同一个父样本。判断时先问“这一行代表哪个样本”，而不是“这一行代表哪条关系”。

---

## 2. 数据集结构

| 项目 | 内容 |
|---|---|
| 所属类别 | Relationship（关系结构，特殊用途数据集） |
| 数据集文件 | `relspec.xpt` |
| 数据集 Label | Related Specimens（相关样本） |
| 结构（one record per …） | **One record per specimen identifier per subject**（每个受试者、每个样本标识一行） |
| Key | `STUDYID + USUBJID + REFID` |
| 是否有 `--SEQ` | **没有**。RELSPEC 不使用 `RELSPECSEQ` |
| 是否有 `DOMAIN` | **没有**。RELSPEC 不是 `--` 域，没有 `DOMAIN` |
| 典型记录量级 | 等于样本数，而不是关系数。一个原始样本分 3 个等分，就是“原始 1 行 + 等分 3 行”，共 4 行 |
| 排序 | 通常按 `USUBJID`、`LEVEL`、`REFID` |
| 变量前缀 | **无**。所有变量都不带 `RELSPEC` 前缀 |

这张表的“一行”必须理解准确：

- **一行 = 一个样本**，由 `REFID` 唯一确定；同一个受试者内 `REFID` 不能重复。
- **`PARENT` 是这一行的父样本 `REFID`**，不是“关系编号”，也不是“关系类型”。
- **`LEVEL` 是这一行样本的层级**，通常原始样本为 1，子样本为 2，孙样本为 3，依此类推。

因为 `REFID` 在受试者内唯一、`PARENT` 只能填一个值，RELSPEC 天然是一棵“**单亲树**”：每个样本最多有一个父样本，不会出现“同一个样本占多行、每行写一个来源”的形状。这正是它被称为“样本谱系表”而不是“关系类型表”的根本原因。

补充说明：

- **RELSPEC 没有 `DOMAIN`。** 它不描述某条检测结果，只描述样本自身及其父样本，因此没有 `DOMAIN`、没有 `--TESTCD`、没有 `--DTC`。
- **RELSPEC 没有 `--SEQ`。** 它用 `REFID` 直接指向样本标识，不用序号定位。
- **`REFID` 必须能在本研究的样本标识体系中找到。** 通常来自 BE 的 `BEREFID`、BS 的 `BSREFID`、GF 的 `GFREFID`、CP 的 `CPREFID`、LB 的 `LBREFID` 等；不能凭空编一个样本 ID。
- **`PARENT` 必须指向同一受试者内真实存在的另一行 `REFID`。** 最上游样本没有父样本，`PARENT` 可以留空；一旦填写，就必须能在 `relspec.xpt` 内找到对应行。
- **`LEVEL` 必须与 `PARENT` 自洽。** 父样本的 `LEVEL` 加 1 应等于子样本的 `LEVEL`，不能跳级、不能倒挂。

---

## 3. 变量逐个说明

RELSPEC 在 SDTMIG v3.4 规范表中**只有 6 个变量**，下表一个不多、一个不少，顺序与 v3.4 原表一致。`Type`、`Role`、`Core`、`CT` 均按 v3.4 源表填写，不能用旧教程里猜测的变量替代。

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| STUDYID | Study Identifier | Char | Identifier | Req | 研究编号 | 样本谱系所属研究的标识，与 DM 及其他所有域一致 |
| USUBJID | Unique Subject Identifier | Char | Identifier | Req | 全研究唯一的受试者 ID | 样本所属受试者，必须能在 DM 中找到 |
| REFID | Specimen ID | Char | Identifier | Req | 样本标识 | 本行所代表样本的唯一标识；与各 Findings 域的 `--REFID` 同源 |
| SPEC | Specimen Type | Char | Variable Qualifier | Perm | C78734 / C111114（SPECTYPE 等） | 本行样本的类型，如全血、血浆、血清、DNA、尿液、组织 |
| PARENT | Specimen Parent | Char | Identifier | Exp | 父样本的 `REFID` | 本行样本的父样本标识；最上游样本可留空，填写时必须指向同一受试者内存在的 `REFID` |
| LEVEL | Specimen Level | Num | Variable Qualifier | Req | 整数层级 | 本行样本在谱系中的层级；通常原始样本为 1，子样本逐级加 1 |

### 3.1 `REFID`：这一行是哪个样本

`REFID` 是 RELSPEC 的主键之一，也是整张表的核心。它标识**本行所代表的那个样本**，而不是父样本，也不是受试者。填写要求：

- 在同一个 `USUBJID` 内唯一；同一个样本不能被写成两行；
- 与检测域的样本标识一致：`BE.BEREFID`、`BS.BSREFID`、`GF.GFREFID`、`CP.CPREFID`、`LB.LBREFID` 中出现过的样本 ID，才能作为 `REFID`；
- 大小写、连字符、前后缀要全项目统一，不能一处写 `S001-A`、另一处写 `S001A`；
- 不要用受试者 ID（如 `ABC-001-001`）充当 `REFID`，也不要把样本 ID 写进 `USUBJID`。

### 3.2 `PARENT`：父样本是谁

`PARENT` 存**父样本的 `REFID`**。它是 Exp（期望有值），含义是：

- 对原始样本（如直接采集的全血 `S001`），没有父样本，`PARENT` 留空；
- 对等分、衍生、子等分样本，`PARENT` 必须填写父样本的 `REFID`；
- 父样本必须与子样本在同一个 `USUBJID` 下，并在 `relspec.xpt` 中有自己的一行；
- 不允许形成环：A 的父是 B、B 的父又是 A，这种循环谱系在数据上是错误的；
- `PARENT` 只能填一个值。如果业务上是“多个来源混合成一个 pool”，RELSPEC 的单亲结构表达不了多父关系，不能把同一个 `REFID` 拆成多行硬塞，详见第 4 节。

### 3.3 `LEVEL`：在第几层

`LEVEL` 是数值型、Req，表示本行样本在谱系中的深度。推荐约定：

- 原始样本（无父样本）`LEVEL = 1`；
- 一级等分/衍生样本 `LEVEL = 2`；
- 二级等分 `LEVEL = 3`，依此类推；
- 子样本的 `LEVEL` 必须等于父样本 `LEVEL + 1`，不能跳级（如父为 1、子直接写 3），也不能倒挂（子小于父）；
- 同一受试者内，同一层级的样本可以有多条，`LEVEL` 相同是正常的。

`LEVEL` 不是“关系类型代码”，不要用 1/2/3 去编码“等分/衍生/混合”这种语义；它只表示层级深度。

### 3.4 `SPEC`：样本类型

`SPEC` 是 Variable Qualifier、Perm，描述本行样本的类型，取值受 CT 约束（v3.4 源表给出 C78734 与 C111114 两个 codelist）。常见值如全血、血浆、血清、DNA、尿液、组织等，具体提交值以项目锁定的 CDISC CT 包为准。填写要点：

- 用 CT 的 Submission Value，不要写自由文本或中文；
- `SPEC` 描述的是**样本类型**，不是样本状态、体积、处理条件；这些属于 BE/BS 的变量；
- 同一个 `REFID` 的 `SPEC` 应与 BS/LB 等域中该样本的类型描述一致，避免同一管血在两张表里一个写全血、一个写血浆。

### 3.5 没有 `SPECID`、`RELSPECID`、`RELSTYPE`、`RELSPEC`

必须特别强调：**SDTMIG v3.4 的 RELSPEC 规范表里没有 `SPECID`、`RELSPECID`、`RELSTYPE`、`RELSPEC` 这些变量。** 旧教程曾把它们当成 RELSPEC 的变量，这是错误的（基于猜测，不是 v3.4 原表）。

v3.4 表达样本谱系的方式是：

- `REFID` 标识“我是谁”；
- `PARENT` 标识“我从谁来”；
- `LEVEL` 标识“我在第几层”；
- `SPEC` 说明“我是什么类型”。

因此，**不要再写 `RELSTYPE = ALIQUOT`、`RELSPEC = ALIQUOT OF` 这类“关系类型/关系描述”列**。关系和方向已经由 `PARENT` 与 `LEVEL` 表达：`PARENT` 指向谁，谁就是父；`LEVEL` 比父大 1，方向就是“父 → 子”。如果项目确实需要额外说明关系语义（如“等分自”“衍生自”），应放在 cSDRG、define 的注释或 SUPP 中，而不是伪造 RELSPEC 变量。

---

## 4. 关键派生规则

1. **只有 v3.4 项目可提交**：v3.3 主 IG 没有 RELSPEC，v3.3 项目不要提交 `relspec.xpt`；只能用 RELREC/SUPP 变通，并在 define/cSDRG 说明。

2. **一行一个样本，不是一行一条关系**：这是 RELSPEC 与 RELREC 最根本的区别。三个等分样本要写三行，不是一个父样本配三条“关系行”；同一个 `REFID` 在受试者内只能出现一次。

3. **`REFID` 必须可解析**：`REFID` 要能在本研究的样本标识体系中找到，通常与 BE/BS/GF/CP/LB 的 `--REFID` 一致；不能凭空编造，也不能一个用样本 ID、一个用受试者 ID。

4. **`PARENT` 必须指向真实存在的父样本**：父样本要在同一 `USUBJID` 下有自己的一行；最上游样本 `PARENT` 留空；不允许指向不存在的 `REFID`，也不允许跨受试者指向别人的样本。

5. **`LEVEL` 与 `PARENT` 自洽**：原始样本 `LEVEL = 1`；子样本 `LEVEL = 父样本 LEVEL + 1`；不跳级、不倒挂、不用 0 作起点（除非项目在 define 中另有明确约定并全项目统一）。

6. **等分（aliquot）逐级建行**：一个父样本分成 N 个等分，就建 N 行子样本，每行 `PARENT` 都指向同一个父 `REFID`。不要只写父样本一行、把 N 个等分塞进一个字段。

7. **衍生（derived）同样建行**：全血 → 血浆、血清、DNA，每个衍生样本一行，`PARENT` 指向来源样本；衍生样本再衍生，继续逐级记录。

8. **多级谱系逐级记录**：原始 → 一级等分 → 二级等分，要分别建行，`LEVEL` 依次为 1、2、3；不要跳过中间层直接写“原始 → 二级等分”，否则中间样本丢失，谱系断链。

9. **多来源 pool 不是 RELSPEC 的标准形状**：`REFID` 在受试者内唯一、`PARENT` 只能填一个父样本，所以 RELSPEC 只能表达“单亲树”。一个 pool 由多个来源样本混合而成时，不要为同一个 pool 的 `REFID` 写多行、每行填一个来源；这违反主键唯一性，也把谱系表误当成了关系表。确需表达多来源混合时，应在 cSDRG/define 中说明，并用 RELREC 或 SUPP 记录来源清单。

10. **跨受试者混合要特别小心**：如果一个 pool 混合了多个受试者的样本，`USUBJID` 怎么填、`REFID` 是否还能归属单个受试者，必须按 v3.4 原表和项目规则处理。不要想当然地把 pool 挂在第一个受试者名下；若结果无法归属个体，要与 [[POOLDEF_池定义]] 的“受试者池”概念分清。

11. **不要把检测结果放 RELSPEC**：样本的检测结果属于 LB、MB、BS、GF、CP、IS 等 Findings 域；RELSPEC 只描述样本自身与父样本，不存结果、单位、检测日期。

12. **不要把样本属性放 RELSPEC**：样本体积、状态、处理条件、采集时间属于 BE/BS 或 Findings 域；RELSPEC 只有样本标识与谱系变量。

13. **不要用 RELSPEC 表达“样本属于哪个访视”**：访视信息用 `VISIT`/`VISITNUM`/`--DTC`；RELSPEC 只回答“这个样本从哪个样本来、在第几层”。

14. **define/cSDRG 必须声明版本和样本标识体系**：说明项目使用 SDTMIG v3.4、RELSPEC 的 6 个变量、`REFID` 的来源（BE/BS/GF/CP/LB）、`LEVEL` 的起点约定、`PARENT` 的填写规则，以及 CT 版本。

> 计算示例：`S001`（全血，`LEVEL = 1`，`PARENT` 空）→ `S001-A`（血浆，`LEVEL = 2`，`PARENT = S001`）→ `S001-A1`（子等分，`LEVEL = 3`，`PARENT = S001-A`）。三级谱系三行，`LEVEL` 为 1、2、3，父链为 `S001-A1 → S001-A → S001`。

---

## 5. 与其他域的关系

- **与 [[DM_人口学]]**：`USUBJID` 必须能在 DM 中找到；RELSPEC 不重复受试者属性，只通过 `USUBJID` 挂到人。

- **与 [[BE_生物样本事件]]（Biospecimen Events）**：BE 记录样本的采集、处理、储存、运输等**事件**，`BEREFID` 是样本标识；RELSPEC 记录样本的**谱系**。同一个样本 ID 应同时出现在 `BE.BEREFID` 与 `RELSPEC.REFID` 中。BE 回答“这个样本经历了什么”，RELSPEC 回答“这个样本从哪个样本来”。

- **与 [[BS_生物样本发现]]（Biospecimen Findings）**：BS 记录样本本身的检查/表征结果，`BSREFID` 是样本标识；RELSPEC 通过 `REFID = BSREFID` 把谱系与样本表征结果关联起来。RELSPEC 不存 BS 的结果。

- **与 [[GF_基因组学发现]]（Genomics Findings）**：GF 记录基因组结构/功能/变异/编辑等发现，`GFREFID`（Exp）是样本标识；DNA/RNA 样本的 `REFID` 应与 `GFREFID` 一致。一个 DNA 样本在 RELSPEC 里可能 `LEVEL = 2`、`PARENT = S001`，它的测序结果则在 GF 中。

- **与 [[CP_细胞表型发现]]（Cell Phenotype Findings）**：CP 记录单细胞/颗粒悬液中的细胞表型、谱系、功能，`CPREFID`（Perm）是样本标识；细胞悬液样本的谱系用 RELSPEC 表达，表型结果用 CP 表达。

- **与 [[LB_实验室检查]]**：LB 的 `LBREFID`（Label 为 Specimen ID，Perm）标识样本；RELSPEC 可以引用这些 ID 表达样本衍生关系。不要把 LB 的检测结果写进 RELSPEC。

- **与 [[MB_微生物学样本]]**：MB 的 `MBREFID` 标识微生物样本；如果微生物样本经过等分/培养，RELSPEC 可以表达父样本与子样本的层级。

- **与 [[IS_免疫原性样本评估]]**：IS 的 `ISREFID` 同样可以作为 `REFID` 的来源；样本谱系仍由 RELSPEC 表达。

- **与 [[RELREC_记录关系]]**：RELSPEC 是“样本—样本”的谱系，RELREC 是“记录—记录”的关系。同一研究可以两者并存：样本来源用 RELSPEC，检测记录之间的关系用 RELREC。对于多来源 pool 这类 RELSPEC 单亲结构表达不了的关系，RELREC 可以作为补充。

- **与 [[RELSUB_受试者关系]]**：RELSPEC 是“样本—样本”，RELSUB 是“人—人”。母婴研究中，母亲与孩子的受试者关系用 RELSUB；母亲样本与孩子样本各自独立，不要用 RELSPEC 表达“母子样本”。

- **与 [[POOLDEF_池定义]]**：POOLDEF 是“受试者池”，RELSPEC 是“样本谱系”。一个 pool 检测结果可能既涉及受试者池，又涉及样本混合；两张表的分工要在 define 中写清楚，不能互相替代。

- **与 [[SUPP_补充限定]]**：v3.3 没有 RELSPEC，SUPP 是变通手段之一（`QNAM = PARENT` 存父样本 ID）；v3.4 项目应优先用 RELSPEC，不要把标准谱系字段塞进 SUPP。RELSPEC 装不下的补充说明（如 pool 的来源清单）才放 SUPP。

---

## 6. 完整示例记录

下面用受试者 `ABC-001-001` 演示一棵样本谱系树：采集全血 `S001`；从 `S001` 分出两个等分 `S001-A`（血浆）和 `S001-B`（DNA）；`S001-A` 再分出一个子等分 `S001-A1`；另外单独采集一份尿液 `S002`。共 **5 个样本、5 行记录**，而不是“5 条关系”。

### 6.1 `relspec.xpt`（v3.4）

| STUDYID | USUBJID | REFID | SPEC | PARENT | LEVEL |
|---|---|---|---|---|---|
| ABC-001 | ABC-001-001 | S001 | BLOOD | | 1 |
| ABC-001 | ABC-001-001 | S001-A | PLASMA | S001 | 2 |
| ABC-001 | ABC-001-001 | S001-B | DNA | S001 | 2 |
| ABC-001 | ABC-001-001 | S001-A1 | PLASMA | S001-A | 3 |
| ABC-001 | ABC-001-001 | S002 | URINE | | 1 |

读法：

- 第 1 行：`S001` 是全血原始样本，没有父样本，所以 `PARENT` 空、`LEVEL = 1`。
- 第 2 行：`S001-A` 是 `S001` 的血浆等分，`PARENT = S001`、`LEVEL = 2`。
- 第 3 行：`S001-B` 是从 `S001` 提取的 DNA，同样 `PARENT = S001`、`LEVEL = 2`；它与 `S001-A` 是同级兄弟样本，各自独立成行。
- 第 4 行：`S001-A1` 是 `S001-A` 的子等分，`PARENT = S001-A`、`LEVEL = 3`，体现“原始 → 一级等分 → 二级等分”的三级谱系。
- 第 5 行：`S002` 是另一份原始样本（尿液），没有父样本，`PARENT` 空、`LEVEL = 1`；它与 `S001` 是两棵独立的谱系树，靠 `REFID` 区分。
- 关键点：表里共有 5 行，代表 5 个样本；父子边只有 3 条（`S001→S001-A`、`S001→S001-B`、`S001-A→S001-A1`）。这直观说明 RELSPEC 是“每个样本一行”，不是“每条关系一行”。

### 6.2 与其他域的 `REFID` 对接

同一个样本 ID 会出现在多个域中，RELSPEC 只负责其中“谱系”这一层：

| 域 | 变量 | 示例值 | 与 RELSPEC 的关系 |
|---|---|---|---|
| BE | `BEREFID` | `S001` | 记录 `S001` 的采集/处理事件 |
| BS | `BSREFID` | `S001-A` | 记录 `S001-A` 的样本表征结果 |
| GF | `GFREFID` | `S001-B` | 记录 `S001-B`（DNA）的基因组发现 |
| CP | `CPREFID` | `S001-A1` | 记录 `S001-A1` 的细胞表型结果 |
| LB | `LBREFID` | `S001` | 记录 `S001` 的实验室检查结果 |
| `relspec.xpt` | `REFID` / `PARENT` | `S001-A` / `S001` | 只说明样本谱系，不存上述任何结果 |

读表要点：审阅者可以拿 `RELSPEC.REFID` 去 BE/BS/GF/CP/LB 里找同名的 `--REFID`，从而把“样本从哪来”和“这个样本测出了什么”串起来。如果 `REFID` 在各域之间拼写不一致，链路就断了。

---

## 7. 常见错误与 Pinnacle 21 常报问题

1. **v3.3 项目提交了 `relspec.xpt`**：v3.3 主 IG 没有 RELSPEC 域，P21 会报“数据集不在标准中/无法识别”。应删除，改用 RELREC/SUPP 变通。

2. **沿用旧教程的错误变量**：在 `relspec.xpt` 里写 `SPECID`、`RELSPECID`、`RELSTYPE`、`RELSPEC`。v3.4 规范表只有 6 个变量，这些列都不存在，P21 会按“非标准变量/变量缺失”报错。应改为 `REFID`、`SPEC`、`PARENT`、`LEVEL`。

3. **把 RELSPEC 当“关系类型表”写**：为一个父样本和三个等分写三条“关系行”，或给同一个 `REFID` 写多行。RELSPEC 是每个样本一行，`REFID` 在受试者内必须唯一；三个等分就是三行不同 `REFID` 的子样本。

4. **`PARENT` 指向不存在的 `REFID`**：父样本没有自己的行，或 `PARENT` 拼写与父样本 `REFID` 不一致，导致谱系断链。P21 常见提示大意是“引用的样本标识无法解析”。

5. **`PARENT` 跨受试者**：子样本的 `PARENT` 指向了另一个 `USUBJID` 的样本。样本谱系必须在同一受试者内闭合；跨受试者混合要按项目规则另行处理，不能直接跨人指父。

6. **`LEVEL` 与 `PARENT` 不自洽**：父 `LEVEL = 1`、子却写 `LEVEL = 3`；或子 `LEVEL` 小于父；或 `LEVEL` 用 0 起点但项目未统一约定。P21 可能报“层级不一致/数值异常”，审阅也会质疑谱系逻辑。

7. **`LEVEL` 用了非整数或空值**：`LEVEL` 是 Num、Req，不能写 `"2A"`、`"LEVEL2"` 或留空。所有行都必须有层级值。

8. **`REFID` 与 `--REFID` 不一致**：RELSPEC 写 `S001-A`，BS 写 `S001A`、LB 写 `S1-A`。同一实体在不同域用不同 ID，导致无法关联。项目内必须统一命名规则。

9. **把受试者 ID 写进 `REFID`，或把样本 ID 写进 `USUBJID`**：`REFID` 是样本标识，`USUBJID` 是受试者标识，两者不能互换。

10. **把检测结果、单位、日期写进 RELSPEC**：RELSPEC 没有结果、单位、时间变量；这些属于 LB/MB/BS/GF/CP/IS 或 BE。硬加列会被判为非标准变量。

11. **用 RELSPEC 表达受试者关系或记录关系**：把母亲/孩子的 `USUBJID` 当样本 ID 写进 `REFID`，或用 `REFID`/`PARENT` 去关联两条检测记录。前者应用 RELSUB，后者应用 RELREC。

12. **多来源 pool 硬塞进单亲结构**：为同一个 pool 的 `REFID` 写多行、每行一个来源，违反 `REFID` 唯一性，也误用了 `PARENT`。应改用 RELREC/SUPP 记录来源清单，并在 cSDRG 说明。

13. **同一个样本重复成行**：`S001-A` 在 `relspec.xpt` 里出现两次（例如一次作为某样本的子、一次作为另一关系的父）。每个样本只能有一行，父子关系靠 `PARENT` 指回，不需要为“当父”再写一行。

14. **`SPEC` 用自由文本或中文**：写 `"血浆"`、`"blood sample"`，而不是 CT 的 Submission Value。应按 C78734/C111114 的取值填写，并与其他域保持一致。

15. **define 未声明 v3.4 或未声明样本标识体系**：提交了 RELSPEC，但 define 的 standard version 还是 3.3，或 cSDRG 没说明 `REFID` 来源、`LEVEL` 起点、`PARENT` 规则。审阅者会认为版本与元数据不一致。

---

## 8. v3.4 与 v3.3 差异（对照）

**v3.4 基线**：RELSPEC 是 SDTMIG v3.4（对应 SDTM v2.0）Relationship 类中的样本谱系域，结构为 **One record per specimen identifier per subject**，Key 为 `STUDYID + USUBJID + REFID`，共 **6 个变量**：`STUDYID`、`USUBJID`、`REFID`、`SPEC`、`PARENT`、`LEVEL`。它用 `REFID` 标识样本自身、`PARENT` 指向父样本、`LEVEL` 表示层级、`SPEC` 表示样本类型，本质是一张“样本谱系表”。

| 变化 | v3.3 | v3.4 | 影响 |
|---|---|---|---|
| 域是否存在 | 主 IG 无 RELSPEC，无正式 `relspec.xpt` | 新增 RELSPEC，Relationship 类 | v3.4 可直接提交样本谱系 |
| 来源 | 仅 SDTMIG-PGx 中有样本关系结构 | 从 SDTMIG-PGx 并入主 IG | v3.4 成为主 IG 的标准域 |
| 变量集 | 无标准变量表 | `REFID`、`SPEC`、`PARENT`、`LEVEL` 等 6 个 | 旧猜的 `SPECID`/`RELSPECID`/`RELSTYPE`/`RELSPEC` 全部作废 |
| 结构 | 无 | 每个样本一行，单亲树 | 不是“每条关系一行” |
| 表达方式 | 只能 RELREC/SUPP 变通 | `PARENT` + `LEVEL` 直接表达谱系 | 更简洁、可校验 |

需要特别说明的版本事实：

- **RELSPEC 是 SDTMIG v3.4 从 SDTMIG-PGx 并入的域**，不是 v3.3 主 IG 的一部分。v3.3 主 IG 的域清单、变量表、数据集规范里都没有 RELSPEC。
- **v3.3 只能用 RELREC 或 SUPP 变通**：用 RELREC 以 `IDVAR = --REFID`/`--SPID` 关联父子样本记录，或用 SUPP 的 `QNAM = PARENT` 存父样本 ID；这些都不是 IG 规定的标准 RELSPEC，必须在 define/cSDRG 中说明。
- **v3.4 的 RELSPEC 没有“关系类型”变量**：样本关系由 `PARENT` 指向谁、`LEVEL` 比父大 1 来表达。任何“ALIQUOT / DERIVED / POOLED”式的类型列都不是 v3.4 的 RELSPEC 变量，不要自行添加。
- **v3.4 同时有 BE（Biospecimen Events）与 BS（Biospecimen Findings）**：BE 记录样本生命周期事件，BS 记录样本表征结果，RELSPEC 记录样本谱系；三者通过 `--REFID` 与 `REFID` 对接，形成“样本采集—处理—谱系—结果”的完整链条。GF、CP、LB 等 Findings 域也通过各自的 `--REFID` 与 RELSPEC 对接。

**从 3.3 升级到 3.4 的动作**：

1. 梳理现有样本标识体系，确认 BE/BS/GF/CP/LB 中 `--REFID` 的实际取值与命名规则；
2. 按“每个样本一行”建立 `relspec.xpt`，先放原始样本（`LEVEL = 1`、`PARENT` 空），再逐级放等分/衍生样本；
3. 校验 `PARENT` 都能在同一 `USUBJID` 内找到对应 `REFID`，`LEVEL` 与父样本自洽；
4. 把原先用 RELREC/SUPP 变通表达的样本关系迁移到 RELSPEC，并在 define/cSDRG 中删除“变通”说明、改为标准域声明；
5. 更新 define 的标准版本（`SDTMIGVER = 3.4`、`SDTMVER = 2.0`）、codelist 版本与 cSDRG 的样本谱系说明。

---

## 相关笔记

- [[00_SDTM教程总索引]]
- [[08_关系结构总览_SUPP_RELREC_POOLDEF]]
- [[RELREC_记录关系]]
- [[RELSUB_受试者关系]]
- [[POOLDEF_池定义]]
- [[SUPP_补充限定]]
- [[DM_人口学]]
- [[BE_生物样本事件]]
- [[BS_生物样本发现]]
- [[GF_基因组学发现]]
- [[CP_细胞表型发现]]
- [[LB_实验室检查]]
- [[MB_微生物学样本]]
- [[IS_免疫原性样本评估]]
- [[10_版本差异_v3.3与v3.4]]
- [[09_DefineXML与Pinnacle21]]
