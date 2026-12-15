---
title: RELREC 记录关系（Related Records）
tags:
  - SDTM
  - SDTMIG34
  - 关系与补充结构
  - RELREC
category: 关系与补充结构
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
related:
  - "[[00_SDTM教程总索引]]"
  - "[[SUPP_补充限定]]"
  - "[[RELSUB_受试者关系]]"
  - "[[POOLDEF_池定义]]"
  - "[[RELSPEC_相关样本_v3.4]]"
  - "[[AE_不良事件]]"
  - "[[CM_合并用药]]"
created: 2026-12-06
---

# RELREC 记录关系（Related Records）

> 一句话：RELREC 是一张“关系登记表”——每一行只登记关系的一端，同一个 `RELID` 的几行合起来才是一条完整的关系。
> 读者定位：零基础；读完能判断什么时候需要 RELREC、怎么把“一对一／一对多／多对多／数据集级”写成行、怎么不被审阅者追问“这两条记录凭什么算相关”。

分类：关系与补充结构 ｜ 总索引：[[00_SDTM教程总索引]] ｜ 相关：[[SUPP_补充限定]]、[[RELSUB_受试者关系]]、[[POOLDEF_池定义]]、[[RELSPEC_相关样本_v3.4]]

---

## 1. 用途与适用场景

RELREC 解决的不是“某个变量放不下”，而是“**两条记录（或两组记录、两个数据集）之间存在关系，但这个关系在数据里看不出来**”。

SDTMIG v3.4 第 8.2 节说得很清楚：RELREC 用来描述**受试者记录之间**的关系；第 8.3 节进一步把它扩展到**数据集之间**的关系（例如一对多、父子关系）。两种用法共用同一张表、同一套变量。

关键限定词是 **collected**（收集到的）。IG 明确：RELREC 里的关系应当是在 CRF 上通过显式引用、勾选框，或者由 CRF 的设计本身收集到的。例如：

- CRF 上问“这个 AE 是否由某合并用药引起”，并让研究者勾选/填写对应的 CM 记录；
- 一次运动负荷试验中，按 CRF 设计同时采集的 VS 和 EG，天然属于同一次试验；
- 同一个事件在 AE 和 CE 里各有一条记录，CRF 明确说它们指的是同一件事。

反过来说，**统计分析发现的“相关”、时间上碰巧接近、同一个受试者身上同时发生**，都不是 RELREC 要表达的关系。RELREC 是“申办方声明这两条记录在业务上是一组”，不是“数据挖掘出来的相关性”。

### 1.1 什么时候用

| 场景 | 是否用 RELREC | 说明 |
|---|---|---|
| AE 由某个/某组 CM 治疗 | 用 | 最常见的一对多关系 |
| LB 异常对应某个 AE | 用 | 跨域记录关系 |
| 同一事件在 AE 与 CE 各有一条 | 用 | 两条记录指向同一临床事件 |
| PP 参数由哪些 PC 浓度点计算 | 用 | 多对多，IG 的 PK 示例就是这种 |
| TU 肿瘤识别与 TR 肿瘤结果 | 用（数据集级） | 用 `RELTYPE = ONE/MANY` 声明父子关系 |
| 同一次采血的多个 LB 检项 | 不用 | 用 `LBGRPID` 就够了，属于同域分组 |
| 某条记录的一条评论 | 不用 | 用 [[CO_评论]]，CO 自带父记录键 |
| 某条记录缺一个非标变量 | 不用 | 用 [[SUPP_补充限定]] |
| 两个受试者是母子 | 不用 | 用 [[RELSUB_受试者关系]] |
| 两个样本是等分/衍生/混合关系 | v3.4 用 RELSPEC，不用 RELREC | 用 [[RELSPEC_相关样本_v3.4]]；v3.3 无 RELSPEC，只能 RELREC/SUPP 变通 |

### 1.2 什么时候不用

- **SUPP-- 和 CO 不需要 RELREC。** IG 明确说：SUPP-- 和 CO 已经带有父记录的键（`USUBJID`、`IDVAR`/`IDVARVAL` 或 `--GRPID` 等），不需要再用 RELREC 去“指回”父记录。给 SUPPAE 再建一条 RELREC 关系是冗余的。
- **能由共同 key 直接推出的关系，不需要 RELREC。** 例如 TU 和 TR 都有 `--LNKID`，如果业务上只是“按这个 key 合并”，数据集级关系可以用 RELREC 声明，但记录级逐条配对通常没有必要。
- **RELREC 不存放临床内容。** 它不能替代 AE、CM、LB 的记录本身；不要在 RELREC 里加 `AETERM`、`CMDOSE` 之类的数据列。
- **“没有关系”不能表达。** RELREC 只登记“有关系”；两条记录不相关，就是不写，而不是写一行 `RELID` 为空表示无关。

> **零基础提示：RELREC 为什么一行不够？**
> 很多人第一次看 RELREC 会以为“一行就是一条关系”。其实一行只是关系的一个“端点”。比如 AE 第 3 条记录与 CM 第 7、8 条记录相关，RELREC 要写 3 行：一行写 AE，两行写 CM，三行的 `RELID` 都等于同一个值（例如 `1`）。审阅者看到“同一个 `RELID` 下至少有两个不同 `RDOMAIN` 的记录”，才认为这是一条成立的关系。只有一行、找不到另一端的 `RELID`，在逻辑上就是悬空的。

---

## 2. 数据集结构

| 项目 | 内容 |
|---|---|
| 所属类别 | Relationship（关系结构，特殊用途数据集） |
| SDTMIG 版本 | v3.4（对应 SDTM v2.0），数据集版本 3.4 |
| 数据集文件 | `relrec.xpt` |
| 数据集 Label | Related Records — Relationships |
| 结构（one record per …） | **One record per related record, group of records or dataset**（每条被关联的记录／记录组／数据集一行） |
| Key | `STUDYID + RDOMAIN + USUBJID + IDVAR + IDVARVAL + RELID`（v3.4 结构表直接给出；数据集级关系时 `USUBJID`、`IDVARVAL` 为空） |
| 是否有 `--SEQ` | **没有**。RELREC 不使用 `RELRECSEQ`；它用 `IDVAR`/`IDVARVAL` 指向父域的 `--SEQ` |
| 典型记录量级 | 一条关系至少 2 行；总行数 ≈ 所有关系两端的记录数之和 |
| 排序 | 通常按 `RELID`，再按 `RDOMAIN`、`IDVARVAL` |
| 变量前缀 | **无**。RELREC 不是 `--` 域，没有 `DOMAIN`、没有 `--TESTCD`、没有 `--DTC` |
| 一句话判断 | “两条／两组记录需要显式声明关联，而这个关联无法由共同 key 自然推出”时才建 RELREC |

补充说明：

- **RELREC 没有 `DOMAIN` 变量。** 它是特殊用途关系数据集，不是 Observations 类域，所以不能用“每行填 `RELREC`”来判断记录属于哪个域；判断“这一行属于哪个域”靠的是 `RDOMAIN`。
- **`USUBJID` 是 Exp，但在数据集级关系里必须为空。** 这不是“漏填”，而是 IG 规定的写法：当关系是“整个 TU 数据集对 整个 TR 数据集”时，没有单个受试者可以填。
- **`RELREC` 的结构粒度可粗可细**：可以细到单条记录（`IDVAR = AESEQ`），可以粗到一组记录（`IDVAR = CMGRPID`），也可以粗到整个数据集（`USUBJID`、`IDVARVAL` 都空）。

---

## 3. 变量逐个说明

按原文规范表顺序：`STUDYID` → `RDOMAIN` → `USUBJID` → `IDVAR` → `IDVARVAL` → `RELTYPE` → `RELID`。**7 个变量全部列出，`Exp` 变量也不省略。**

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| STUDYID | Study Identifier | Char | Identifier | Req | 研究编号 | 关系所属研究的标识，必须与父域记录一致 |
| RDOMAIN | Related Domain Abbreviation | Char | Identifier | Req | C66734（DOMAIN），如 `AE`、`CM`、`LB`、`TU`、`TR` | 本行所指向的父记录所在域的两位缩写；不是 `RELREC` 自己的域名 |
| USUBJID | Unique Subject Identifier | Char | Identifier | Exp | 全研究唯一的受试者 ID | 关系所属受试者；数据集级关系时必须为空 |
| IDVAR | Identifying Variable | Char | Identifier | Req | `*`：`--SEQ`、`--GRPID`、`--SPID`、`--REFID`、`--LNKID`、`--LNKGRP` 等 | 在 `RDOMAIN` 指定的数据集里，用来定位“这一端记录（或记录组）”的变量名 |
| IDVARVAL | Identifying Variable Value | Char | Identifier | Exp | 字符值；如 `AESEQ` 的 `5` | `IDVAR` 变量的取值；用来唯一定位父记录；数据集级关系时必须为空 |
| RELTYPE | Relationship Type | Char | Record Qualifier | Exp | C78737（RELTYPE）：`ONE` / `MANY` | **只在数据集级关系中使用**；标识该数据集在一对多关系里是“一”端还是“多”端 |
| RELID | Relationship Identifier | Char | Record Qualifier | Req | 申办方自定义，同一 `USUBJID` 内唯一 | 关系 ID；同一个 `USUBJID` 下 `RELID` 相同的所有行，被认为属于同一条关系 |

> `RelType` 虽然叫“Type”，但它不是“因果／伴随／治疗”这种业务类型，而是**层级类型**：`ONE` 表示“一”端，`MANY` 表示“多”端。业务类型（例如“AE 由 CM 治疗”）RELREC 不单独存，需要靠 CRF、SUPP 或 cSDRG 说明。

### 3.1 易混点：`IDVAR` 到底填什么

`IDVAR` 填的是**变量名**，不是变量值；`IDVARVAL` 才填**值**。例如要指向 `AESEQ = 5` 的那条 AE：

| 变量 | 正确 | 错误 |
|---|---|---|
| `IDVAR` | `AESEQ` | `5` |
| `IDVARVAL` | `5` | `AESEQ` |

`IDVAR` 必须是**父域数据集中真实存在的变量**。如果父域没有 `--SEQ`（例如 DM 一人一行），就不能写 `DMSEQ`。DM 与 SUPPDM 的关系靠 `USUBJID` 就够了，RELREC 一般也不用于 DM。

### 3.2 易混点：`--SEQ` 能不能用于数据集级关系

**不能。** IG 明确：`IDVAR` 用于数据集级关系时，必须是能在两个数据集之间做 merge/join 的 key；`--SEQ` 只在“一个受试者、一个数据集内部”有意义，跨数据集没有可比性。数据集级关系常用的 key 是 `--GRPID`、`--SPID`、`--REFID`、`--LNKID`、`--LNKGRP`。

### 3.3 易混点：`RELID` 的“唯一”范围

`RELID` 只在**同一个 `USUBJID` 内**唯一，不是全研究唯一。不同受试者都使用 `RELID = 1` 是允许的，因为 `USUBJID` 已经把范围隔开了。但同一受试者内，不能用同一个 `RELID` 表示两条不同的关系——否则两条关系会被合并成一条。

IG 建议申办方给 `RELID` 定一个统一规则（例如全用数字、全用大写字母），避免同一项目里 `1`、`rel-01`、`REL001` 混用。

---

## 4. 关键派生规则

1. **记录何时创建**：只有当“两条／两组记录之间的关系是收集到的”时才建 RELREC。没有收集关系，就不建；不要用算法从日期、剂量、事件名去“猜”关系。

2. **一条关系至少两行**：RELREC 的最小单位是“关系”，不是“行”。一条关系必须有两个或以上的端点，且这些端点的 `RELID` 相同、`RDOMAIN` 不完全相同（同域内配对也允许，但必须有区分度）。

3. **`RELID` 的生成**：由申办方自定义，同一 `USUBJID` 内唯一。推荐用连续数字或统一前缀；不要用有业务含义但会变化的字符串（例如把 AE 词条拼进 `RELID`）。

4. **一对一关系**：写 2 行，两个端点各一行，`RELID` 相同。例如 AE #3 与 CM #7 相关。

5. **一对多关系**：写 `1 + N` 行。“一”端一行，“多”端每个记录一行，`RELID` 全部相同。例如 AE #3 与 CM #7、#8 相关，写 3 行。

6. **多对多关系**：写 `M + N` 行，全部同 `RELID`。这种关系在 merge/join 时会产生笛卡尔积，IG 也承认它“unusual and challenging”。如果业务上其实可以分组，优先用 `--GRPID` 把“多”端压缩成一行（见下一条）。

7. **组级关系**：把 `IDVAR` 设为 `--GRPID`，`IDVARVAL` 设为组值，一行就能代表一组记录。IG 的例子：两条 CM 都用 `CMGRPID = "COMBO1"`，本来要写两行 CM，压缩成一行 `CMGRPID / COMBO1`。这是 RELREC 最实用的优化之一。

8. **数据集级关系**：`USUBJID` 和 `IDVARVAL` 都为空，`IDVAR` 填两个数据集共同的 merge key，`RELTYPE` 必填。IG 的例子是 TU 对 TR：TU 侧 `RELTYPE = ONE`、`IDVAR = TULNKID`；TR 侧 `RELTYPE = MANY`、`IDVAR = TRLNKID`。

9. **`RELTYPE` 只在数据集级使用**：记录级关系（`IDVAR = --SEQ` 或 `--GRPID`）不填 `RELTYPE`，留空。把 `ONE`/`MANY` 填到记录级是常见错误。

10. **`RELTYPE` 的四种组合**：
    - `ONE` + `ONE`：两个数据集之间没有层级，只是可能一对一匹配；
    - `ONE` + `MANY`：存在父子层级，`ONE` 端一条可对应 `MANY` 端多条；
    - `MANY` + `ONE`：同上，只是书写顺序不同；
    - `MANY` + `MANY`：少见，通常表示“不是用来做 merge 的关系”，例如 PP 与 PC 的多对多。

11. **`IDVARVAL` 是字符型**：即使父域的 `--SEQ` 是数值，`IDVARVAL` 也按字符存储。不要带前导零、不要写 `5.0`、不要加引号；值应与父域变量“看起来一致”。

12. **关系两端必须属于同一个 `USUBJID`**（记录级）。RELREC 不表达跨受试者的关系；跨受试者要用 [[RELSUB_受试者关系]]。

13. **RELREC 不复制数据**：不要在 RELREC 里加临床变量。关系涉及的临床内容仍保存在 AE、CM、LB 等父域中；RELREC 只提供“指针”。

14. **关系不是“新观测”**：如果一条数据本身是一个新的观测（有自己的检项、结果、日期），它应该进相应的 Findings/Events/Interventions 域，而不是硬塞进 RELREC。

---

## 5. 与其他域的关系

- **与 [[DM_人口学]]**：`USUBJID` 必须能在 DM 中找到；数据集级关系里 `USUBJID` 为空，这是 RELREC 唯一可以“没有受试者”的场景。DM 本身一般不需要 RELREC。
- **与 [[SUPP_补充限定]]**：两者都靠“父记录键”工作，但分工不同——SUPP 表达“父记录缺一个变量值”，RELREC 表达“两条记录有关系”。**SUPP-- 和 CO 已经自带父键，不需要 RELREC 再指回父域**。
- **与 [[CO_评论]]**：评论挂在某条/某组记录上，CO 自带 `IDVAR`/`IDVARVAL` 语义；不要为了“评论对应哪条记录”再建 RELREC。
- **与 [[RELSUB_受试者关系]]**：RELREC 是“记录—记录”，RELSUB 是“受试者—受试者”。母亲与婴儿都是受试者，用 RELSUB；母亲的一条 AE 与婴儿的一条 AE 相关，用 RELREC。
- **与 [[POOLDEF_池定义]]**：池级结果（例如 pooled PC）的 `USUBJID` 为空、`POOLID` 有值；如果池级记录之间需要关系，RELREC 仍可用，但 `RELID` 的唯一性范围应理解为该池标识。RELREC 不能替代 POOLDEF 的“池成员映射”。
- **与 [[RELSPEC_相关样本_v3.4]]**：RELREC 关联的是“记录”，RELSPEC 关联的是“样本”。v3.4 用 RELSPEC 表达样本的等分/衍生/混合等父子关系；v3.3 没有 RELSPEC，只能用 RELREC/SUPP 变通。不要把两者混为一谈。
- **与 [[BE_生物样本事件]] / [[BS_生物样本发现]]**：v3.4 新增的样本生命周期事件与样本发现记录，若这些“记录”之间需要显式声明关系（例如某次处理事件对应某条样本发现），仍用 RELREC；若关系发生在“样本本身”，用 RELSPEC。
- **与 [[GF_基因组学发现]]**：基因组发现常与样本、检测记录并存；GF 记录本身之间的关联仍用 RELREC，GF 与样本的对应关系用 RELSPEC/`GFSPEC`。
- **与 [[AE_不良事件]] / [[CM_合并用药]]**：最经典的用法——AE 与治疗它的 CM 建立一对多关系；AE 与判断为相关的 CM 建立“因果”关系时，注意 RELREC 只表达“有关联”，不表达“因果强度”，因果判断仍应放在 `AEREL` 或 SUPP 的归因变量里。
- **与 [[LB_实验室检查]]**：LB 异常与 AE 的对应关系常用 RELREC；如果只是同一次采血，用 `LBGRPID`，不要滥用 RELREC。
- **与 [[TU_肿瘤识别]] / [[TR_肿瘤结果]]**：数据集级关系的标准示例；用 `TULNKID`/`TRLNKID` 作为 `IDVAR`，`RELTYPE` 填 `ONE`/`MANY`。
- **与 [[PC_药代动力学浓度]] / [[PP_药代动力学参数]]**：PP 参数由哪些 PC 浓度点计算，常用多对多 RELREC；这是 IG 明确提到的场景。

---

## 6. 完整示例记录

下面用同一受试者 `ABC-001-001` 演示三件事：同一 AE 分别与两组记录建立关系、同一记录可以出现在多条关系中、以及 `RELID` 如何区分关系。

### 6.1 记录级关系（AE 与 CM、AE 与 LB）

这个例子在演示：AE 第 3 条记录，既与两条 CM（第 7、8 条）相关，也与两条 LB（第 21、22 条）相关；CM 与 LB 之间没有关系，所以必须用两个不同的 `RELID`。

| Row | STUDYID | RDOMAIN | USUBJID | IDVAR | IDVARVAL | RELTYPE | RELID |
|---|---|---|---|---|---|---|---|
| 1 | ABC-001 | AE | ABC-001-001 | AESEQ | 3 | | 1 |
| 2 | ABC-001 | CM | ABC-001-001 | CMSEQ | 7 | | 1 |
| 3 | ABC-001 | CM | ABC-001-001 | CMSEQ | 8 | | 1 |
| 4 | ABC-001 | AE | ABC-001-001 | AESEQ | 3 | | 2 |
| 5 | ABC-001 | LB | ABC-001-001 | LBSEQ | 21 | | 2 |
| 6 | ABC-001 | LB | ABC-001-001 | LBSEQ | 22 | | 2 |

读法：

- `RELID = 1` 的三行：AE #3 与 CM #7、CM #8 属于同一条关系（一对多）。
- `RELID = 2` 的三行：同一条 AE #3 与 LB #21、LB #22 属于另一条关系。
- AE #3 在两张关系里各出现一次，这是允许的；因为 `RELID` 不同，唯一性不被破坏。
- 注意第 1 行和第 4 行 `RDOMAIN`、`IDVAR`、`IDVARVAL` 完全一样，只有 `RELID` 不同——这正是“同一记录参与多条关系”的写法。

### 6.2 数据集级关系（TU 与 TR）

这个例子在演示：不是逐条肿瘤配对，而是声明“整个 TU 数据集与整个 TR 数据集存在一对多（父子）关系”。因此 `USUBJID` 和 `IDVARVAL` 都为空。

| Row | STUDYID | RDOMAIN | USUBJID | IDVAR | IDVARVAL | RELTYPE | RELID |
|---|---|---|---|---|---|---|---|
| 1 | ABC-001 | TU | | TULNKID | | ONE | 10 |
| 2 | ABC-001 | TR | | TRLNKID | | MANY | 10 |

读法：

- `RELTYPE = ONE` 的 TU 是“父”，`RELTYPE = MANY` 的 TR 是“子”。
- `IDVAR` 必须是两个数据集共同的 merge key；这里用 `--LNKID`，不能用 `TUSEQ`/`TRSEQ`。
- 如果后续要按受试者逐条配对，那属于记录级关系，应改用 `USUBJID + IDVAR + IDVARVAL`，不要用数据集级写法。

### 6.3 组级关系（用 `--GRPID` 压缩）

如果两条 CM 在父域里已经有 `CMGRPID = "COMBO1"`，RELREC 可以只写一行 CM：

| Row | STUDYID | RDOMAIN | USUBJID | IDVAR | IDVARVAL | RELTYPE | RELID |
|---|---|---|---|---|---|---|---|
| 1 | ABC-001 | AE | ABC-001-001 | AESEQ | 3 | | 1 |
| 2 | ABC-001 | CM | ABC-001-001 | CMGRPID | COMBO1 | | 1 |

这表示“AE #3 与 `CMGRPID = COMBO1` 这一组 CM 相关”，行数从 3 行降到 2 行。前提是父域确实有 `CMGRPID`，且这一组记录在业务上就是一个整体。

---

## 7. 常见错误与 Pinnacle 21 常报问题

1. **只写一行，关系悬空**：某个 `RELID` 在数据里只有一条记录，找不到另一端。P21 常见提示大意是“RELREC 中的关系不完整／无法解析”。一条关系至少要能组成一对。

2. **`RELID` 为空**：`RELID` 是 Req，空值会让这一行无法归入任何关系。P21 会直接报缺失必需变量。

3. **用 `RELID` 表达“关系类型”**：例如把 `RELID` 写成 `AE_CM`、`CAUSAL`。`RELID` 只是标识符，同一受试者内必须唯一；把它当类型用，会让多条关系撞在一起。

4. **`IDVAR` 和 `IDVARVAL` 写反**：`IDVAR = 5`、`IDVARVAL = AESEQ`。这是最典型的结构错误，P21 无法在父域找到名为 `5` 的变量。

5. **`IDVAR` 指向父域不存在的变量**：例如 DM 写 `DMSEQ`（DM 没有 `DMSEQ`），或 AE 写 `AEGRPID` 但父域没有这一列。`IDVAR` 必须是父域真实存在的变量。

6. **数据集级关系用了 `--SEQ`**：`IDVAR = AESEQ` 且 `USUBJID` 为空、`RELTYPE = ONE`。`--SEQ` 不能跨数据集做 merge，应改用 `--LNKID`、`--GRPID`、`--REFID` 等。

7. **数据集级关系没把 `USUBJID`/`IDVARVAL` 留空**：如果声明的是“整个数据集对数据集”，却填了某个受试者，逻辑上就变成“只对这个受试者成立”，与 `RELTYPE` 的语义冲突。

8. **记录级关系填了 `RELTYPE`**：`IDVAR = AESEQ` 却写 `RELTYPE = ONE`。`RELTYPE` 只用于数据集级关系，记录级应留空。

9. **`IDVARVAL` 格式与父域不一致**：父域 `AESEQ = 5`，RELREC 写 `005` 或 `5.0`，导致 join 不上。`IDVARVAL` 是字符型，但值应与父域变量显示值一致。

10. **关系两端 `USUBJID` 不同**：记录级 RELREC 里，AE 属于 `ABC-001-001`、CM 属于 `ABC-001-002`。RELREC 不表达跨受试者关系；这种情况应检查是不是 [[RELSUB_受试者关系]] 或数据本身错了。

11. **用 RELREC 代替 SUPP/CO**：为了说明“这条 AE 有一个非标变量”或“这条 AE 有一条评论”而建 RELREC。SUPP 和 CO 已经自带父键，不需要 RELREC；这类冗余会被审阅者质疑。

12. **RELREC 里塞临床数据**：加了 `AETERM`、`CMTRT`、`LBTESTCD` 等列。RELREC 只有 7 个标准变量，不能扩展；需要描述关系性质时，用 SUPP 或 cSDRG。

13. **`RELID` 在同一受试者内重复但含义不同**：两条互不相关的关系都用了 `RELID = 1`，结果被合并成一条多端点的“大关系”。P21 不一定能发现语义错误，但审阅者会发现关系图异常。

14. **`--GRPID` 组级关系前提不成立**：RELREC 写 `CMGRPID = COMBO1`，但父域 CM 里根本没有这个组，或该组只有一条记录。组级关系要求父域确实按该 `--GRPID` 分组。

15. **把“时间接近”当关系**：AE 与同一天发生的 CM 全部用 RELREC 连起来，但 CRF 并没有收集“治疗关系”。这属于编造关系，审阅时很难解释。

16. **版本混用**：v3.4 项目里仍照抄 v3.3 的旧示例（例如用 RELREC/SUPP 变通样本关系，而不是用 RELSPEC），或 define 里把标准版本写成 3.3。v3.4 项目应以 v3.4 结构表和 CT 包为准。

---

## 8. v3.4 与 v3.3 差异（对照）

**v3.4 基线**：本域在 SDTMIG v3.4（对应 SDTM v2.0）中仍是 Relationship 类特殊用途结构，结构为 “One record per related record, group of records or dataset”，Key 为 `STUDYID + RDOMAIN + USUBJID + IDVAR + IDVARVAL + RELID`，共 7 个变量，全部为 Char。

| 变化 | v3.3 | v3.4 | 影响 |
|---|---|---|---|
| 新增变量 | — | — | 无 |
| 删除变量 | — | — | 无 |
| 角色/Core | Identifier 5 + Record Qualifier 2 | 同左 | 无变化 |
| 结构/Key | 7 变量，记录级 + 数据集级两种用法 | 同左；Key 明确列为 `STUDYID, RDOMAIN, USUBJID, IDVAR, IDVARVAL, RELID` | 无结构变化，按 Key 做唯一性校验 |
| CT/版本声明 | `RDOMAIN`=C66734、`RELTYPE`=C78737 | 同一 codelist 的 CT 版本更新 | 需随当年 CT 包核对 Submission Value |

**从 3.3 升级到 3.4 的动作**：RELREC 变量集与结构不变，重点复核 `IDVAR` 指向的变量在新域结构中是否仍存在（尤其 v3.4 新增的 BE/BS/GF/RELSPEC 相关结构）、`RELTYPE` 的 ONE/MANY 组合是否符合业务，以及 define 中的 SDTMIG 版本声明改为 3.4。样本关系不要再沿用 v3.3 的 RELREC/SUPP 变通写法，改用 [[RELSPEC_相关样本_v3.4]]。

---

## 相关笔记

- [[00_SDTM教程总索引]]
- [[08_关系结构总览_SUPP_RELREC_POOLDEF]]
- [[SUPP_补充限定]]
- [[RELSUB_受试者关系]]
- [[POOLDEF_池定义]]
- [[RELSPEC_相关样本_v3.4]]
- [[BE_生物样本事件]]
- [[BS_生物样本发现]]
- [[GF_基因组学发现]]
- [[DM_人口学]]
- [[AE_不良事件]]
- [[CM_合并用药]]
- [[LB_实验室检查]]
- [[TU_肿瘤识别]]
- [[TR_肿瘤结果]]
- [[PC_药代动力学浓度]]
- [[PP_药代动力学参数]]
- [[CO_评论]]
- [[09_DefineXML与Pinnacle21]]
- [[10_版本差异_v3.3与v3.4]]
