---
title: POOLDEF 池定义（Pool Definition）
tags:
  - SDTM
  - SDTM-v2.0
  - 关系与补充结构
  - POOLDEF
category: 关系与补充结构
ig_version: SDTM v2.0（POOLDEF）
compare_version: SDTMIG v3.4
related:
  - "[[00_SDTM教程总索引]]"
  - "[[RELREC_记录关系]]"
  - "[[RELSUB_受试者关系]]"
  - "[[SUPP_补充限定]]"
  - "[[RELSPEC_相关样本_v3.4]]"
  - "[[PC_药代动力学浓度]]"
  - "[[PP_药代动力学参数]]"
  - "[[DM_人口学]]"
created: 2026-12-06
---

# POOLDEF 池定义（Pool Definition）

> 一句话：POOLDEF 只回答一件事——**这个 `POOLID` 里到底装了哪些受试者**；它是一条“池成员映射表”，不是人群定义，也不是治疗臂或中心列表。
> 读者定位：零基础；读完能判断什么时候该用 `POOLID`、为什么 `POOLID` 与 `USUBJID` 不能同时有值、以及 POOLDEF 为什么不在 SDTMIG v3.4 的域章节里。

分类：关系与补充结构 ｜ 总索引：[[00_SDTM教程总索引]] ｜ 相关：[[RELREC_记录关系]]、[[RELSUB_受试者关系]]、[[SUPP_补充限定]]、[[PC_药代动力学浓度]]、[[PP_药代动力学参数]]

---

## 1. 用途与适用场景

POOLDEF（Pool Definition，池定义）用于一种很特殊的情况：**一条观测结果来自一组受试者，无法归属到其中任何一个人。**

SDTM Model（v1.7 起沿用，v3.4 对应 v2.0）对 `POOLID` 的定义是：“An identifier used to identify a result from a group of subjects that is not assignable to a specific subject.” 翻成中文就是：用来标识“一组受试者共同产生、但不能归给某一个受试者”的结果。

最典型的人用研究场景是 **pooled PK/PD**：为了减少采血次数或满足检测灵敏度，把 3 个受试者的血样混合后测一个浓度。这个浓度是 3 个人的混合值，不能写成其中任何一个人的 `PCORRES`；这时 PC 记录里 `USUBJID` 留空、`POOLID = POOL-A-01`，再由 POOLDEF 说明 `POOL-A-01` 里有哪 3 个 `USUBJID`。

非临床研究中，动物常按笼/组给药和检测，一个笼的结果也无法归属到单只动物，`POOLID` 同样适用。IG 在 RELSUB 的 Assumptions 里也提到：`POOLID` 最初就是为非临床研究设计的，人用研究如确有必要也可以使用。

### 1.1 什么时候用

| 场景 | 用 POOLID/POOLDEF？ | 说明 |
|---|---|---|
| 3 个受试者的血样混合后测一个 PK 浓度 | 用 | 结果无法归属个体，典型 pooled PK |
| 一组动物的笼内样品测一个结果 | 用 | 非临床常见 |
| 一组受试者共用一个环境样本/群体检测 | 用 | 结果归属到池 |
| 某个受试者的多个 aliquots 混合成一个样本 | **不用** | 这是“样本池”，不是“受试者池”；v3.4 用 RELSPEC，旧版用 RELREC/SUPP 变通 |
| 想标记 ITT、SAFETY、FAS 人群 | **不用** | 人群标志属于 ADaM 的 ADSL，不是 SDTM |
| 想标记治疗臂、中心、队列 | **不用** | 分别用 `ARMCD`/`SITEID`/`--CAT`，不是 POOLID |
| 想把同一组的受试者“归在一起”做统计 | **不用** | 用 `--GRPID` 或分析数据集，不是 POOLDEF |

### 1.2 它为什么不在 SDTMIG v3.4 的域章节里

这是一个必须讲清的点：**POOLDEF 属于 SDTM Model 的关系结构，不在 SDTMIG v3.4 的域清单里。** v3.4 项目按 **SDTM v2.0** 的 POOLDEF 结构提交，而不是把它当作一个 IG 域。

- SDTM Model（v1.7 第 4.1.3 节 “Pool Definition Dataset”，v2.0 延续该结构）定义了 POOLDEF 的 4 个变量和用法；
- SDTMIG v3.4 是“实施指南”，它的域章节没有给 POOLDEF 单独开一节，只在标识变量、RELSUB 等地方引用它；
- 因此，v3.4 项目可以提交 `POOLDEF` 数据集，但不要指望在 IG 的域清单/域目录里找到“POOLDEF 域”；它的规范依据是 SDTM Model（v3.4 对应 SDTM v2.0）。

这也解释了为什么 POOLDEF 的变量表**没有 Core 列**：SDTM Model 的表格只给 Variable、Label、Type、Role、Description，不给 `Req/Exp/Perm`；Core 是 IG 层面对“变量是否必须出现”的约束，而 POOLDEF 不属于 IG 域章节。写 define 时，POOLDEF 的变量按 Model 的结构描述，不要硬套某个域的 Core。

### 1.3 一句话判断

只有“**一条结果无法归属到单个受试者，但需要说明它由哪些受试者共同产生**”时，才用 POOLDEF。能归属到个体，就老老实实写 `USUBJID`，不要为了“看起来整齐”去 pool。

> **零基础提示：`POOLID` 不是“分组编号”**
> 很多人看到 `POOLID` 就把它当成 `--GRPID` 的同类，用来给受试者分组。两者完全不同：
> - `--GRPID` 是“同一受试者、同一域内，把多条记录归成一组”，受试者还是那个受试者；
> - `POOLID` 是“这条结果根本不属于某一个受试者”，所以记录里 `USUBJID` 必须为空。
> 如果一条记录既有明确的 `USUBJID`，又想加 `POOLID` 表示“他属于某个组”，那一定是用错了：这种“组”应该用 `--GRPID`、`ARMCD` 或分析数据集来表达。

---

## 2. 数据集结构

| 项目 | 内容 |
|---|---|
| 所属类别 | SDTM Model 关系结构（v3.4 项目按 SDTM v2.0 的 POOLDEF 提交），**不在 SDTMIG v3.4 的域清单内** |
| 数据集名 | `POOLDEF`（物理文件名以项目 define 的约定为准） |
| 数据集 Label | Pool Definition |
| 结构（one record per …） | **One record per subject per pool**（每个池中的每个受试者一行；一个池有 N 个成员就写 N 行） |
| Key | `STUDYID + POOLID + USUBJID`（如使用 `APID`，则为 `STUDYID + POOLID + APID`） |
| 是否有 `--SEQ` | **没有**。POOLDEF 是纯映射表，不用 `POOLDEFSEQ` |
| 典型记录量级 | 池数 × 每个池的成员数；例如 10 个池、每池 3 人 = 30 行 |
| 排序 | 通常按 `POOLID`、`USUBJID` |
| 变量前缀 | **无**。POOLDEF 不是 `--` 域，没有 `DOMAIN` |
| 一句话判断 | “这条结果属于一个池，需要列出池里有哪些受试者”时才建 POOLDEF |

补充说明：

- **POOLDEF 没有 `DOMAIN`。** 它不描述“某条观测”，只描述“池的成员”；不要给它加 `DOMAIN = POOLDEF`。
- **POOLDEF 没有日期、没有结果、没有描述性变量。** 它是一个非常“薄”的映射表，只有 4 个标识变量。不要往里加“池类型”“混合方法”“池体积”等列；这些如果需要，应按项目约定放 SUPP 或 cSDRG，而不是擅自扩展 POOLDEF。
- **`POOLID` 与 `USUBJID` 在“观测数据集”里二选一，但在 POOLDEF 里两者都要有。** 这是最容易绕晕的地方：
  - 在 PC 等观测数据集里，一条池级记录：`USUBJID` 空、`POOLID` 有值；
  - 在 POOLDEF 里，同一行：`POOLID` 有值、`USUBJID` 也有值——因为它就是在说“这个池包含这个受试者”。
- **一个 `POOLID` 至少对应两行 POOLDEF**（至少两个成员），否则“池”没有意义。虽然 Model 没有明文禁止单成员池，但业务上单成员池就是普通受试者，应该直接用 `USUBJID`。

---

## 3. 变量逐个说明

按 SDTM Model（v3.4 对应 SDTM v2.0；结构自 v1.7 第 4.1.3 节沿用）的顺序：`STUDYID` → `POOLID` → `USUBJID` → `APID`。**4 个变量全部列出。**

POOLDEF 不属于 SDTMIG v3.4 的域清单，因此下表没有 IG 式 Core；v3.4 项目按 SDTM v2.0 的 POOLDEF 结构提交。

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| STUDYID | Study Identifier | Char | Identifier | —（Model 表无 Core 列） | 研究编号 | 池所属研究的标识 |
| POOLID | Pool Identifier | Char | Identifier | —（Model 表无 Core 列） | 申办方自定义；同一研究内唯一 | 池的标识；一个 `POOLID` 代表一组共同产生结果、但结果不能归属到个体的受试者 |
| USUBJID | Unique Subject Identifier | Char | Identifier | —（Model 表无 Core 列） | 全研究唯一的受试者 ID | 池内成员；每个成员一行；必须能在 DM 中找到 |
| APID | Associated Persons Identifier | Char | Identifier | —（Model 表无 Core 列） | 申办方自定义；关联人员/人员组/人员池的标识 | 关联人员池的成员标识；人用临床研究的普通受试者池通常为空 |

### 3.1 `POOLID`

`POOLID` 是整个结构的核心。注意它的语义不是“组”，而是“**结果归属单元**”：

- 一个 `POOLID` 对应一个池；
- 池内的成员由 POOLDEF 的 N 行列出；
- 观测数据集（PC、LB、MB 等）里出现 `POOLID` 时，该记录的 `USUBJID` 必须为空；
- `POOLID` 在同一研究内必须唯一，不能两个组成不同的池共用一个 `POOLID`；
- 如果池的组成变了（例如第二周期重新分组），应使用新的 `POOLID`，不要复用旧 ID。

`POOLID` 的命名由申办方决定。建议用统一前缀 + 序号（如 `POOL-A-01`），不要在 `POOLID` 里编码治疗臂、剂量、中心等会变化的信息；这些信息应放在池级记录的其他标准变量或 define 说明里。

### 3.2 `USUBJID`

`USUBJID` 是池内成员。POOLDEF 的每一行就是一个“成员关系”：

- 同一个 `POOLID` 下可以有多行，每行一个 `USUBJID`；
- 同一个 `USUBJID` 也可以出现在多个 `POOLID` 下（例如不同时间点进入不同的池），这是允许的；
- 每个 `USUBJID` 必须能在 [[DM_人口学]] 中找到；池里不能出现 DM 没有的人；
- 如果受试者是筛败者、未入组者，一般不应进入池（除非研究设计明确把其样本纳入混合检测，此时也要在 DM 中有记录并说明）。

### 3.3 `APID`

`APID`（Associated Persons Identifier）是“关联人员”的标识。SDTM Model（v2.0）的定义是：标识单个关联人员、一组关联人员，或一个关联人员池。若 `APID` 标识的是一个池，则必须为每个关联人员保留 POOLDEF 记录。

在人用临床研究的普通受试者池里，`APID` 通常为空；它更多出现在涉及 Associated Persons（如照顾者、家庭成员、非受试者伴侣）的研究中。不要把 `APID` 和 `USUBJID` 混用：`USUBJID` 是受试者，`APID` 是关联人员。

> 本教程不展开 Associated Persons 的完整规则；如果项目涉及 AP，请以 SDTMIG 的 Associated Persons Implementation Guide 和 SDTM Model（v2.0）相关章节为准。

### 3.4 为什么没有 Core

再强调一次：POOLDEF 的规范表来自 SDTM Model（v3.4 对应 SDTM v2.0），不是 SDTMIG v3.4 的域规范表。Model 表没有 Core 列，所以本笔记的 Core 列写“—”。这**不**意味着这些变量可以不填：

- `STUDYID`、`POOLID` 是定位一个池所必需的；
- `USUBJID`（或 `APID`）是定位池成员所必需的；
- 没有这些键，POOLDEF 就无法和观测数据集 join。

写 define 时，可以按“Identifier、必填”来描述，但不要虚构一个 `Req` 标签说“这是 IG 规定的 Core”。

---

## 4. 关键派生规则

1. **只在结果无法归属个体时用池**：如果能确定结果来自某个受试者，就必须写 `USUBJID`，不要用 `POOLID` 偷懒。池是“不得已”的结构，不是“分组”的工具。

2. **池至少两个成员**：一个池只有一个人，等于普通受试者记录；应直接用 `USUBJID`。业务上建议池成员数 ≥2，并在方案/统计分析计划中说明混合规则。

3. **观测数据集里 `POOLID` 与 `USUBJID` 二选一**：SDTM Model（v2.0）明确，每个观测类域至少要有一个受试者标识（`USUBJID`、`APID`、`SPDEVID` 或 `POOLID`）。当一条记录用 `POOLID` 时，`USUBJID` 必须为空；两者同时有值会让审阅者无法判断这条结果到底归谁。

4. **POOLDEF 必须覆盖池内每个成员**：观测数据集里出现的每个 `POOLID`，都必须在 POOLDEF 中有记录；每个成员都要有一行。缺一个成员，这个池的组成就不完整。

5. **成员必须存在于 DM**：POOLDEF 的 `USUBJID` 必须能在 [[DM_人口学]] 中找到。P21 常见提示大意是“POOLDEF 中的 USUBJID 不在 DM 中”。

6. **`POOLID` 在研究内唯一**：不能两个组成不同的池共用一个 `POOLID`；也不能在不同研究间复用同一个 `POOLID` 而不加研究前缀。建议命名时带研究/项目前缀。

7. **池组成变化要换新 `POOLID`**：如果一个池在第一周期是 A/B/C，第二周期变成 A/B/D，这不是同一个池；应使用新的 `POOLID`，并在 POOLDEF 中分别列出两套成员。

8. **不要在 `POOLID` 里编码治疗臂/剂量/中心**：这些信息会变化，且会让 `POOLID` 变成“业务代码”。`POOLID` 只应是稳定的池标识；治疗臂等信息放在池级记录的 `ARMCD`/`ARMNRS` 或 define 说明中。

9. **POOLDEF 不是人群定义**：ITT、SAFETY、FAS、PK 人群等标志属于 ADaM 的 ADSL，不是 SDTM 的 POOLDEF。不要用 `POOLID` 代替人群标志，也不要在 POOLDEF 里加 `ITTFL`。

10. **POOLDEF 不是样本池**：这是最关键的一条。POOLDEF 的“池”是**受试者池**；如果是一个受试者的多个 aliquots 混合成一个样本，或把多个样本混合后检测，那属于**样本级关系**，v3.4 用 [[RELSPEC_相关样本_v3.4]]，旧版用 [[RELREC_记录关系]] 或 [[SUPP_补充限定]] 变通。不要因为都叫“pool”就混用。

11. **用 `POOLID` 时必须提交 POOLDEF**：这是硬配对。观测数据集里有 `POOLID`，却没有 POOLDEF，审阅者无法知道池里是谁；P21 会报“缺少 POOLDEF”或“POOLID 无定义”。

12. **`POOLID` 可以出现在 RELSUB 中**：RELSUB 允许用 `POOLID` 代替 `USUBJID`，但前提是 POOLDEF 存在，且 `USUBJID` 与 `POOLID` 在每条记录中二选一。详见 [[RELSUB_受试者关系]]。

13. **池级记录的 `--SEQ` 仍然要有**：例如 PC 的池级记录，`PCSEQ` 仍然按域内顺序编号；`POOLID` 只是替代 `USUBJID` 作为受试者标识，不替代 `--SEQ`。

14. **不要给 POOLDEF 加列**：POOLDEF 只有 4 个变量。池的类型、混合方法、混合体积等信息，如果确实需要，应按项目约定放 SUPP 或 cSDRG，并在 define 中说明；不要擅自扩展 POOLDEF。

---

## 5. 与其他域的关系

- **与 [[DM_人口学]]**：POOLDEF 的每个 `USUBJID` 都必须能在 DM 中找到；DM 是“人”的根，POOLDEF 是“人属于哪个池”的映射。DM 本身不记录池。
- **与 [[PC_药代动力学浓度]]**：最典型的引用域。池级 PC 记录的 `USUBJID` 为空、`POOLID` 有值；`PCSEQ`、`PCTESTCD`、`PCORRES` 等照常填。POOLDEF 说明这个池由哪些受试者组成。
- **与 [[PP_药代动力学参数]]**：如果 PP 参数是基于池级浓度计算的，PP 记录也可能使用 `POOLID`；具体哪些参数允许池级，按 PP 规范和统计分析计划执行。不要为了“统一”把个体 PP 硬改成池级。
- **与 [[LB_实验室检查]] / [[MB_微生物学样本]] / [[IS_免疫原性样本评估]]**：理论上任何观测类域都可以用 `POOLID` 表示“结果无法归属个体”的池级检测；但是否使用取决于研究设计。使用时要确保该域的 `USUBJID` 为空、`POOLID` 有值。
- **与 [[RELSUB_受试者关系]]**：RELSUB 的 `USUBJID`/`POOLID` 二选一，`RSUBJID` 也可以是池。若 RELSUB 使用 `POOLID`，POOLDEF 必须存在；这表示“一个池与另一个受试者/池的关系”。
- **与 [[RELREC_记录关系]]**：RELREC 可以描述池级记录之间的关系；在 SDTM Model 的 RELID 说明里，唯一性范围可以是 `USUBJID`、`APID`、`POOLID` 或 `SPDEVID`。但 RELREC 不能替代 POOLDEF 的成员映射。
- **与 [[RELSPEC_相关样本_v3.4]]**：分工要清楚——POOLDEF 是“受试者池”，RELSPEC 是“样本关系”。一个池级检测结果可能既涉及“受试者池”（POOLDEF），又涉及“样本混合”（RELSPEC），这时两张表都要有，不要合并。
- **与 [[SUPP_补充限定]]**：POOLDEF 没有非标变量的位置；如果池级记录需要补充属性，应在对应的父域 SUPP 中处理（如果该域支持池级键），或在 define/cSDRG 中说明。不要给 POOLDEF 加 SUPP 式的伪列。

---

## 6. 完整示例记录

下面演示两个池：`POOL-A-01` 含 `ABC-001-001`、`ABC-001-002`、`ABC-001-003`；`POOL-B-01` 含 `ABC-001-004`、`ABC-001-005`、`ABC-001-006`。两个池分别做 pooled PK 检测。

### 6.1 `POOLDEF` 数据集

这个例子在演示：一个池几行，取决于池里有几个成员；`POOLID` 与 `USUBJID` 同时有值，因为这张表就是“成员映射”。

| Row | STUDYID | POOLID | USUBJID | APID |
|---|---|---|---|---|
| 1 | ABC-001 | POOL-A-01 | ABC-001-001 | |
| 2 | ABC-001 | POOL-A-01 | ABC-001-002 | |
| 3 | ABC-001 | POOL-A-01 | ABC-001-003 | |
| 4 | ABC-001 | POOL-B-01 | ABC-001-004 | |
| 5 | ABC-001 | POOL-B-01 | ABC-001-005 | |
| 6 | ABC-001 | POOL-B-01 | ABC-001-006 | |

读法：

- `POOL-A-01` 有 3 行，说明这个池由 3 个受试者组成；`POOL-B-01` 同理。
- `APID` 全空，说明是人用临床研究的普通受试者池，不涉及关联人员。
- 这 6 行的 `USUBJID` 都必须能在 DM 中找到；如果 DM 里没有 `ABC-001-006`，这个池的成员映射就不完整。

### 6.2 `pc.xpt`：池级 PK 浓度

这个例子在演示：池级记录的 `USUBJID` 必须为空、`POOLID` 必须有值；`PCSEQ` 仍然是域内序号。

| Row | STUDYID | DOMAIN | USUBJID | POOLID | PCSEQ | PCTESTCD | PCTEST | PCORRES | PCORRESU | PCSTRESC | PCSTRESN | PCSTRESU | PCDTC |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| 1 | ABC-001 | PC | | POOL-A-01 | 1 | DRUGX | Drug X | 12.5 | ng/mL | 12.5 | 12.5 | ng/mL | 2024-03-15T08:30 |
| 2 | ABC-001 | PC | | POOL-B-01 | 2 | DRUGX | Drug X | 9.8 | ng/mL | 9.8 | 9.8 | ng/mL | 2024-03-15T08:30 |

读法：

- 第 1 行是 `POOL-A-01` 的混合浓度，不能写成 `ABC-001-001` 的浓度；因此 `USUBJID` 为空。
- 第 2 行是 `POOL-B-01` 的混合浓度，`PCSEQ = 2` 继续按域内顺序编号。
- 如果同一受试者又有自己的个体浓度记录，那是另一条 `USUBJID` 有值的记录，与池级记录并存；不要用同一条记录同时表达“个体”和“池”。

### 6.3 对照：什么时候不该用 POOLDEF

如果 `ABC-001-001` 一个人的血样被分成 3 个 aliquots，分别测出 3 个浓度，这不是 POOLDEF 的场景：

- 每条记录都属于 `ABC-001-001`，`USUBJID` 应该有值；
- 3 个 aliquots 是同一个人的样本，样本关系应通过 `PCREFID`/`PCSPID` 区分，或用 [[RELSPEC_相关样本_v3.4]]（v3.4）/[[RELREC_记录关系]]（旧版变通）表达；
- 把它们 pool 成一个 `POOLID` 会错误地丢掉“这是同一个人的样本”这一信息。

---

## 7. 常见错误与 Pinnacle 21 常报问题

1. **有 `POOLID` 但没有 POOLDEF**：观测数据集里出现 `POOLID`，却没有对应的成员映射。P21 常见提示大意是“POOLID 没有 POOLDEF 定义”。

2. **POOLDEF 缺成员**：池里有 3 个人，POOLDEF 只写了 2 行。审阅者无法知道第三个是谁；池的组成不完整。

3. **POOLDEF 的 `USUBJID` 不在 DM 中**：成员是筛败者、测试数据，或拼写错误。P21 常见提示大意是“USUBJID 不在 DM 中”。

4. **`POOLID` 与 `USUBJID` 同时有值（观测数据集）**：一条 PC 记录既写 `USUBJID` 又写 `POOLID`，无法判断结果归属。应二选一：个体记录填 `USUBJID`，池级记录填 `POOLID`。

5. **`POOLID` 重复但组成不同**：两个不同的池共用一个 `POOLID`，或池组成变化后复用旧 `POOLID`。应保证 `POOLID` 在研究内唯一，且一个 `POOLID` 对应一套固定成员。

6. **把 POOLDEF 当人群定义**：在 POOLDEF 里加 `ITTFL`、`SAFFL`、`FASFL`，或用 `POOLID` 标记“全分析集”。这些属于 ADaM ADSL，不是 SDTM。

7. **把 `POOLID` 当 `--GRPID` 用**：受试者有明确 `USUBJID`，却为了“分组”加 `POOLID`。这种“组”应该用 `--GRPID`、`ARMCD` 或分析数据集。

8. **把样本池当受试者池**：一个受试者的多个 aliquots 混合，却建了 `POOLID`。这是样本级关系，不是受试者池；v3.4 用 RELSPEC，旧版用 RELREC/SUPP 变通。

9. **`POOLID` 里编码了治疗臂/剂量**：例如 `POOL-DRUG-A-50MG-01`。一旦剂量调整或池重组，ID 就失效；应使用稳定的池标识。

10. **池级记录仍然填了 `USUBJID` 的 `--SEQ` 逻辑**：池级记录的 `--SEQ` 仍要按域内顺序编号，但不能因为 `USUBJID` 为空就不填 `--SEQ`；`--SEQ` 是域级序号，不是受试者级序号。

11. **POOLDEF 加了非标列**：例如“池类型”“混合方法”“池体积”。POOLDEF 只有 4 个变量；这些信息应放 SUPP/cSDRG，或按项目约定处理。

12. **`APID` 与 `USUBJID` 混用**：把关联人员写成 `USUBJID`，或把受试者写成 `APID`。两者语义不同；人用普通受试者池的 `APID` 通常为空。

13. **`POOLID` 大小写/空格不一致**：PC 里写 `POOL-A-01`，POOLDEF 里写 `pool-a-01` 或 `POOL A 01`，join 不上。ID 必须逐字符一致。

14. **提交了 POOLDEF 但没有任何 `POOLID` 引用**：POOLDEF 是“按需”数据集；没有池级记录就不需要提交。多余的数据集会让审阅者困惑。

---

## 8. 版本定位：v3.4 主 IG 与 SDTM v2.0 的 POOLDEF（对照）

**v3.4 基线**：SDTMIG v3.4 的域清单**不含 POOLDEF**；POOLDEF 是 SDTM 模型的关系结构，v3.4 项目按 **SDTM v2.0** 的 POOLDEF 结构提交，共 4 个变量（`STUDYID`、`POOLID`、`USUBJID`、`APID`）。

| 事项 | v3.3 体系 | v3.4 体系 | 影响 |
|---|---|---|---|
| POOLDEF 定位 | SDTM Model v1.7 关系结构 | SDTM Model v2.0 关系结构，不在 IG 域清单 | 变量不变，依据版本更新 |
| 4 个变量 | STUDYID / POOLID / USUBJID / APID | 同左 | 保留 4 变量表 |
| 样本级关系 | RELREC / SUPP 变通 | RELSPEC 正式域 | 受试者池仍用 POOLDEF，样本池用 RELSPEC |

**升级动作**：从 v3.3 升 v3.4 时，POOLDEF 的结构不用改，但要把 define 的版本依据改为 SDTM v2.0；复核 `POOLID` 命名是否与新增域的样本标识冲突，并在 cSDRG/define 中写清 RELSPEC 与 POOLDEF 的分工。全项目级差异见 [[10_版本差异_v3.3与v3.4]]。

---

## 相关笔记

- [[00_SDTM教程总索引]]
- [[08_关系结构总览_SUPP_RELREC_POOLDEF]]
- [[RELREC_记录关系]]
- [[RELSUB_受试者关系]]
- [[SUPP_补充限定]]
- [[RELSPEC_相关样本_v3.4]]
- [[DM_人口学]]
- [[PC_药代动力学浓度]]
- [[PP_药代动力学参数]]
- [[LB_实验室检查]]
- [[MB_微生物学样本]]
- [[IS_免疫原性样本评估]]
- [[09_DefineXML与Pinnacle21]]
- [[10_版本差异_v3.3与v3.4]]
