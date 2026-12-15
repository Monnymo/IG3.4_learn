---
title: RELSUB 受试者关系（Related Subjects）
tags:
  - SDTM
  - SDTMIG34
  - 关系与补充结构
  - RELSUB
category: 关系与补充结构
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
related:
  - "[[00_SDTM教程总索引]]"
  - "[[RELREC_记录关系]]"
  - "[[POOLDEF_池定义]]"
  - "[[SUPP_补充限定]]"
  - "[[RELSPEC_相关样本_v3.4]]"
  - "[[DM_人口学]]"
created: 2026-12-06
---

# RELSUB 受试者关系（Related Subjects）

> 一句话：RELSUB 记录“**受试者与受试者**”之间的亲属关系；每一段关系要写**两条方向相反**的记录，一条从 A 看 B，一条从 B 看 A。
> 读者定位：零基础；读完能判断母子/双胞胎/家系关系怎么写、为什么一段关系不能只写一行、`USUBJID` 与 `POOLID` 为什么二选一、以及 `SREL` 的取值要注意什么。

分类：关系与补充结构 ｜ 总索引：[[00_SDTM教程总索引]] ｜ 相关：[[RELREC_记录关系]]、[[POOLDEF_池定义]]、[[DM_人口学]]

---

## 1. 用途与适用场景

RELSUB（Related Subjects）描述**研究受试者之间收集到的关系**。SDTMIG v3.4 第 8.7 节说明：有些研究会纳入彼此相关的受试者，并且需要记录这些关系。最常见的两类场景是：

1. **母婴研究**：孕妇接受治疗，母亲和她的孩子都是研究受试者；
2. **遗传病/家系研究**：纳入彼此有血缘关系的受试者，需要记录亲子、同胞、双胞胎等关系。

RELSUB 的关键限定是“**双方都必须是研究受试者**”。如果一方是受试者、另一方不是受试者（例如入组的母亲与她未入组的孩子，或受试者与其未入组的配偶），这个关系**不能**写进 RELSUB；IG 明确，这种情况只能在 APRELSUB（Associated Persons RELSUB）中表达。

### 1.1 什么时候用

| 场景 | 用 RELSUB？ | 说明 |
|---|---|---|
| 母亲与婴儿都是受试者 | 用 | 最典型，`SREL` 写 `MOTHER, BIOLOGICAL` / `CHILD, BIOLOGICAL` |
| 一对双胞胎都是受试者 | 用 | `SREL` 写 `TWIN, DIZYGOTIC` 或 CT 里的相应值 |
| 遗传病家系中父子/兄弟姐妹都是受试者 | 用 | 每段关系成对记录 |
| 受试者与未入组的家属 | **不用** | 用 APRELSUB，或按项目约定不记录 |
| 受试者与照顾者/伴侣（非受试者） | **不用** | 同上；RELSUB 只限双方都是受试者 |
| 受试者与器械 | **不用** | 用 DR（Device-Subject Relationships） |
| 受试者属于哪个池 | **不用** | 用 [[POOLDEF_池定义]]；池成员不是“亲属关系” |
| 两条记录之间相关 | **不用** | 用 [[RELREC_记录关系]] |
| 两个样本之间相关 | **不用** | v3.4 用 [[RELSPEC_相关样本_v3.4]] |

### 1.2 为什么一段关系要写两行

这是 RELSUB 最核心的设计。IG 规定：**两个受试者之间的每一段关系，在 RELSUB 中都要表示为两条方向相反的关系记录**：

- 第一条：`USUBJID = A`，`RSUBJID = B`，`SREL` 描述“A 相对于 B 是什么”；
- 第二条：`USUBJID = B`，`RSUBJID = A`，`SREL` 描述“B 相对于 A 是什么”。

例如母亲 M 与孩子 C：

| USUBJID | RSUBJID | SREL |
|---|---|---|
| M | C | MOTHER, BIOLOGICAL |
| C | M | CHILD, BIOLOGICAL |

这两行的 `SREL` 不是“两个不同的关系”，而是**同一段关系的两个视角**。这样做的好处是：任何受试者作为 `USUBJID` 查询时，都能直接看到“他/她与谁有关系、是什么关系”，不需要反向查找。

### 1.3 多个关系要分别成对

IG 还提到：两个受试者之间可能有**不止一段关系**。例如一位女性既是一个婴儿的姨妈（maternal aunt），又是这个婴儿的乳母（wet nurse）。这时每一段关系都要各自写两条记录，不能合并成一条。

> **零基础提示：RELSUB 是“双向通讯录”**
> 把 RELSUB 想成一本双向通讯录：A 的手机里存了“B 是我弟弟”，B 的手机里也要存“A 是我哥哥”。只存一边，另一边查不到；存成“A 是 B 的哥哥”一条，又无法回答“B 相对于 A 是什么”。所以 RELSUB 的规则是：**一段关系，两条记录，两个视角，方向相反**。写数据时先问自己“这两条记录是不是同一段关系的两个方向”，能省掉大量重复和矛盾。

---

## 2. 数据集结构

| 项目 | 内容 |
|---|---|
| 所属类别 | Relationship（关系结构，特殊用途数据集） |
| SDTMIG 版本 | v3.4（对应 SDTM v2.0），数据集版本 3.4 |
| 数据集文件 | `relsub.xpt` |
| 数据集 Label | Related Subjects — Relationships, Version 1.0 |
| 结构（one record per …） | **One record per relationship per related subject per subject**（每段关系、每个相关受试者、每个主体受试者一行） |
| Key | `STUDYID + USUBJID + RSUBJID + SREL`（v3.4 结构表）；使用 `POOLID` 时，主体标识键换成 `POOLID`，即 `STUDYID + POOLID + RSUBJID + SREL` |
| 是否有 `--SEQ` | **没有**。RELSUB 不使用 `RELSUBSEQ` |
| 典型记录量级 | 关系对数 × 2（每段关系两条方向记录）；多段关系再乘以关系数 |
| 排序 | 通常按 `USUBJID`、`RSUBJID`、`SREL` |
| 变量前缀 | **无**。RELSUB 不是 `--` 域，没有 `DOMAIN`、没有 `--DTC` |
| 一句话判断 | “两个**受试者**之间有收集到的亲属/家庭关系”时才建 RELSUB |

补充说明：

- **RELSUB 没有 `DOMAIN`。** 判断这一行属于哪个数据集，靠文件名 `relsub.xpt`，不是靠 `DOMAIN` 变量。
- **RELSUB 没有日期变量。** 它记录“关系是什么”，不记录“关系从什么时候开始/什么时候结束”。如果研究需要表达关系变化的时间，RELSUB 本身装不下，需要在 define/cSDRG 中说明，或按项目约定另做处理。
- **`USUBJID` 是 Exp，不是 Req，但这不代表可以随便空。** 只有在提交了 `POOLID` 且该行用池表达时才空；不提交 `POOLID` 的研究，每行都必须有 `USUBJID`。

---

## 3. 变量逐个说明

按原文规范表顺序：`STUDYID` → `USUBJID` → `POOLID` → `RSUBJID` → `SREL`。**5 个变量全部列出，`Perm` 变量也不省略。**

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| STUDYID | Study Identifier | Char | Identifier | Req | 研究编号 | 关系所属研究的标识 |
| USUBJID | Unique Subject Identifier | Char | Identifier | Exp | 全研究唯一的受试者 ID | 关系的主体受试者；与 `POOLID` 二选一，二者必须有且仅有一个有值 |
| POOLID | Pool Identifier | Char | Identifier | Perm | 池标识 | 如果主体是一个受试者池，填 `POOLID`；此时 `USUBJID` 必须为空，且 POOLDEF 必须存在 |
| RSUBJID | Related Subject or Pool Identifier | Char | Identifier | Req | `USUBJID` 或 `POOLID` 的值 | 相关受试者（或相关池）的标识；每一行都必须有值 |
| SREL | Subject Relationship | Char | Record Qualifier | Req | C100130（RELSUB），如 `MOTHER, BIOLOGICAL`、`CHILD, BIOLOGICAL`、`TWIN, DIZYGOTIC` | 描述 `USUBJID`/`POOLID` 相对于 `RSUBJID` 的关系；必须有值 |

### 3.1 `USUBJID` 与 `POOLID` 的二选一

IG 的规则很明确：

- 如果提交了 `POOLID`，那么在**任何一条记录**中，`USUBJID` 和 `POOLID` **有且仅有一个**有值；
- 如果研究不使用 `POOLID`，那么**每一条记录**都必须有 `USUBJID`；
- 如果使用了 `POOLID`，则必须提交 POOLDEF，且池内每个受试者都要有 POOLDEF 记录。

这里的“二选一”是**行级**的，不是“整个数据集只能选一种”。一个研究可以既有受试者-受试者关系（`USUBJID` 有值），又有池-受试者关系（`POOLID` 有值），只要每一行只填一个。

### 3.2 `RSUBJID` 必须指向真实存在的受试者/池

`RSUBJID` 是 Req，每行必须有值。IG 明确：`RSUBJID` 必须是 DM 域中存在的 `USUBJID` 值（如果指向池，则是已定义的 `POOLID`）。

这意味着：

- 不能把“未入组的父亲”写进 `RSUBJID`；
- 不能写自由文本（如 `MOTHER`、`TWIN SISTER`）当 `RSUBJID`；
- `RSUBJID` 的值必须能被 DM（或 POOLDEF）解析。

### 3.3 `SREL` 的方向与具体性

`SREL` 描述的是“**主体相对于相关对象**”的关系：

- `USUBJID = 母亲`、`RSUBJID = 孩子` → `SREL = MOTHER, BIOLOGICAL`；
- `USUBJID = 孩子`、`RSUBJID = 母亲` → `SREL = CHILD, BIOLOGICAL`。

IG 对 `SREL` 有两条重要要求：

1. **优先使用 CDISC 受控术语 codelist RELSUB 中的值**；
2. 如果没有合适的词，可以用其他词，但 **`SREL` 不能比原始收集的 verbatim 更笼统**。IG 举例：如果收集到的是 “brother”，就不应该只写 `RELATIVE, FIRST DEGREE`；后者比“兄弟”更模糊，会丢失信息。

### 3.4 特别说明：RELSUB、RELSTR、RELSTRCD 不是本域的变量

有些资料或项目模板里会出现 `RELSUB`、`RELSTR`、`RELSTRCD` 这样的变量名。需要明确：**SDTMIG v3.4 的 RELSUB 数据集只有 5 个变量**（`STUDYID`、`USUBJID`、`POOLID`、`RSUBJID`、`SREL`），关系值统一放在 `SREL`。

- `RELSUB` 是**数据集名**，不是变量名；
- `RELSTR`/`RELSTRCD` 不是 v3.4 RELSUB 的变量；
- 看到这类写法，先回 v3.4 原表核对，不要照抄进 define。

如果你需要记录“关系的强度/类型”等额外信息，应判断它是否属于标准 `SREL` 的取值；不属于的话，按项目约定用 SUPP 或 cSDRG 说明，而不是擅自给 RELSUB 加列。

---

## 4. 关键派生规则

1. **只有双方都是受试者才进 RELSUB**：受试者与未入组家属的关系不属于 RELSUB；IG 明确这种情况只能在 APRELSUB 中表达。

2. **一段关系两条记录**：每段关系必须写成方向相反的两条记录，`USUBJID`/`RSUBJID` 互换，`SREL` 分别描述两个视角。只写一条，关系不完整。

3. **两条记录的 `SREL` 是“同一关系的两个视角”**：例如 `MOTHER, BIOLOGICAL` 与 `CHILD, BIOLOGICAL`，不是两个不同的关系；不要把它们当成两段独立关系再各写两条，导致四条重复记录。

4. **`RSUBJID` 必须是 DM 中的 `USUBJID`（或已定义的 `POOLID`）**：不能指向未入组者、不能写自由文本、不能指向不存在的受试者。

5. **`USUBJID` 与 `POOLID` 行级二选一**：提交了 `POOLID` 时，每行必须有且仅有一个有值；不提交 `POOLID` 时，每行必须有 `USUBJID`。

6. **使用 `POOLID` 必须提交 POOLDEF**：且池内每个受试者都要有 POOLDEF 记录；否则 RELSUB 的池关系无法解析。

7. **多段关系分别成对**：两个受试者之间有多段关系（如姨妈 + 乳母）时，每段关系各自两条记录；不要合并成一条复合 `SREL`。

8. **`SREL` 优先用 CT**：能从 `(RELSUB)` 找到合适值就用；没有合适值可用其他词，但不能比原始收集更笼统（不能把 “brother” 写成 `RELATIVE, FIRST DEGREE`）。

9. **关系是“收集到的”**：不要根据姓氏、地址、出生日期去推断亲属关系；RELSUB 只记录 CRF 上收集到的关系。

10. **不表达“没有关系”**：两个受试者没有关系，就是不写；不要写一行 `SREL = UNRELATED` 来表示“无关”（除非 CT 明确允许且业务确有意义）。

11. **关系变化要有说明**：RELSUB 没有日期变量，不能表达“何时成为母子/何时解除关系”。如果研究需要时间维度，需在 define/cSDRG 中说明处理方式，不要擅自加日期列。

12. **与 DM 的一致性**：母子关系的双方在 DM 中的 `SEX`、`BRTHDTC`、`AGE` 应能相互印证；双胞胎的 `BRTHDTC` 通常相同或非常接近。P21/审阅者会做这类一致性检查。

13. **不要把 RELSUB 当 RELREC 用**：RELSUB 是“受试者—受试者”，RELREC 是“记录—记录”。母亲的一条 AE 与孩子的一条 AE 相关，用 RELREC；母亲与孩子本人的关系，用 RELSUB。

14. **不要把 RELSUB 当 POOLDEF 用**：池成员不是亲属关系；池用 POOLDEF，亲属关系用 RELSUB。两者可以在同一研究中并存，但语义不能混。

---

## 5. 与其他域的关系

- **与 [[DM_人口学]]**：`USUBJID` 和 `RSUBJID` 都必须能在 DM 中找到；DM 的 `SEX`、`BRTHDTC`、`AGE` 是校验 RELSUB 关系合理性的依据。母亲应为 `F`，孩子应有合理的出生日期。
- **与 [[POOLDEF_池定义]]**：RELSUB 的 `USUBJID`/`POOLID` 二选一；如果 RELSUB 使用 `POOLID`，POOLDEF 必须存在，且池内成员完整。POOLDEF 只说明“池里有谁”，RELSUB 说明“谁与谁是什么关系”。
- **与 [[RELREC_记录关系]]**：RELSUB 是受试者级关系，RELREC 是记录级关系。两者可以同时存在：母亲与孩子是 RELSUB 关系；母亲的一条 AE 与孩子的一条 AE 相关，是 RELREC 关系。
- **与 [[RELSPEC_相关样本_v3.4]]**：RELSUB 是“人—人”，RELSPEC 是“样本—样本”。母婴研究里，母亲和孩子的样本各自独立；不要把样本关系写进 RELSUB。
- **与 [[GF_基因组学发现]]**：家系/遗传病研究常同时提交 RELSUB 与 GF；RELSUB 说明“谁与谁是亲属”，GF 说明“各自的基因组发现是什么”，两者互补但不能互相替代。
- **与 [[BS_生物样本发现]] / [[BE_生物样本事件]]**：受试者的样本采集、处理事件与样本发现分别进 BE/BS；RELSUB 仍只记录人与人的关系，不承载样本信息。
- **与 [[SUPP_补充限定]]**：RELSUB 只有 5 个标准变量；如果确实有非标的关系属性需要记录，按项目约定用 SUPP 或 cSDRG 说明，不要擅自加列。大多数情况下，`SREL` 的 CT 已经足够表达关系。
- **与 APRELSUB**：受试者与**非受试者**（如未入组的家属、照顾者）的关系，不能用 RELSUB，只能用 APRELSUB。两者的区别是“对方是不是研究受试者”，不是“关系亲不亲”。
- **与 [[AE_不良事件]] / [[DS_处置]]**：母婴研究中，母亲与婴儿的 AE、DS 可能相关；但 RELSUB 只记录“母子关系”本身，不记录 AE 的因果或处置。AE 之间的关系用 RELREC，AE 的因果判断用 `AEREL`。
- **与 [[CO_评论]]**：关于关系的自由文本说明（如“双胞胎，但出生日期记录不一致”）应放 CO，不要塞进 RELSUB。

---

## 6. 完整示例记录

下面用 `ABC-001` 研究中的一位母亲和一对异卵双胞胎演示：母亲 `ABC-001-001`，孩子 `ABC-001-002`、`ABC-001-003`。三人在 DM 中都有记录。

### 6.1 先看 DM（节选）

| Row | STUDYID | DOMAIN | USUBJID | BRTHDTC | AGE | AGEU | SEX |
|---|---|---|---|---|---|---|---|
| 1 | ABC-001 | DM | ABC-001-001 | 1985-05-16 | 39 | YEARS | F |
| 2 | ABC-001 | DM | ABC-001-002 | 2024-04-12 | 0 | YEARS | M |
| 3 | ABC-001 | DM | ABC-001-003 | 2024-04-12 | 0 | YEARS | M |

### 6.2 `relsub.xpt`

这个例子在演示：母亲与两个孩子各有一段关系，每段关系两条方向记录；两个孩子之间还有一段双胞胎关系，同样两条方向记录。

| Row | STUDYID | USUBJID | POOLID | RSUBJID | SREL |
|---|---|---|---|---|---|
| 1 | ABC-001 | ABC-001-001 | | ABC-001-002 | MOTHER, BIOLOGICAL |
| 2 | ABC-001 | ABC-001-001 | | ABC-001-003 | MOTHER, BIOLOGICAL |
| 3 | ABC-001 | ABC-001-002 | | ABC-001-001 | CHILD, BIOLOGICAL |
| 4 | ABC-001 | ABC-001-002 | | ABC-001-003 | TWIN, DIZYGOTIC |
| 5 | ABC-001 | ABC-001-003 | | ABC-001-001 | CHILD, BIOLOGICAL |
| 6 | ABC-001 | ABC-001-003 | | ABC-001-002 | TWIN, DIZYGOTIC |

读法：

- 第 1 行与第 3 行是一对：母亲看孩子是 `MOTHER, BIOLOGICAL`，孩子看母亲是 `CHILD, BIOLOGICAL`。
- 第 2 行与第 5 行是一对：母亲与第二个孩子的关系。
- 第 4 行与第 6 行是一对：两个孩子之间的双胞胎关系，互相都是 `TWIN, DIZYGOTIC`。
- 一共 3 段关系（母子 ×2、双胞胎 ×1），每段 2 行，共 6 行。
- `POOLID` 全空，说明这个研究没有用池来表达这些关系。

> 说明：SDTMIG 原例（v3.3 沿用至 v3.4）中 `TWIN, DIZOGOTIC` 的拼写为原文示例写法；提交时应以项目所用 CDISC CT 包中的 Submission Value 为准（通常为 `TWIN, DIZYGOTIC`），不要照抄示例拼写。

### 6.3 如果关系涉及池

假设 `ABC-001-002` 和 `ABC-001-003` 被定义为一个池 `POOL-TWIN-01`，且研究要表达“这个池与母亲的关系”，则可以写成：

| Row | STUDYID | USUBJID | POOLID | RSUBJID | SREL |
|---|---|---|---|---|---|
| 1 | ABC-001 | | POOL-TWIN-01 | ABC-001-001 | CHILD, BIOLOGICAL |
| 2 | ABC-001 | ABC-001-001 | | POOL-TWIN-01 | MOTHER, BIOLOGICAL |

这要求 POOLDEF 中 `POOL-TWIN-01` 有 `ABC-001-002`、`ABC-001-003` 两条成员记录。注意每行仍然只有一个主体标识有值：第 1 行是 `POOLID`，第 2 行是 `USUBJID`。

---

## 7. 常见错误与 Pinnacle 21 常报问题

1. **只写一条方向记录**：母亲→孩子写了，孩子→母亲没写。P21 常见提示大意是“RELSUB 关系不完整/单向”。RELSUB 要求成对。

2. **把两条方向记录当成两段关系，又各写两条**：结果出现四条重复记录。应理解 `MOTHER`/`CHILD` 是同一段关系的两个视角，不是两段关系。

3. **`RSUBJID` 不在 DM 中**：写了一个未入组的家属，或拼写错误。`RSUBJID` 必须是 DM 中真实存在的 `USUBJID`（或已定义的 `POOLID`）。

4. **`USUBJID` 与 `POOLID` 同时有值**：提交了 `POOLID` 的研究里，某行既填 `USUBJID` 又填 `POOLID`。行级二选一，必须有且仅有一个有值。

5. **用了 `POOLID` 但没有 POOLDEF**：RELSUB 的池关系无法解析。必须提交 POOLDEF，且池内每个成员都有记录。

6. **`SREL` 为空**：`SREL` 是 Req，不能空。关系值必须明确写出。

7. **`SREL` 用了 Decode 值或自由文本**：例如 `Mother`、`biological mother`、`mom`。应使用 CT 的 Submission Value（如 `MOTHER, BIOLOGICAL`），大小写和逗号都要一致。

8. **`SREL` 比原始收集更笼统**：收集到 “brother”，却写 `RELATIVE, FIRST DEGREE`。IG 明确不允许这样降级；应尽量保留具体关系。

9. **把非受试者写进 RELSUB**：受试者与未入组配偶/孩子的关系。应使用 APRELSUB，或按项目约定不记录。

10. **把池成员当亲属关系**：为了说明“这几个人属于同一池”，在 RELSUB 里写 `SREL = POOL MEMBER`。池成员用 POOLDEF，不是 RELSUB。

11. **关系与 DM 矛盾**：母亲 `SEX = M`，或孩子的 `BRTHDTC` 晚于母亲；双胞胎 `BRTHDTC` 相差几年。审阅者会质疑数据质量。

12. **多段关系合并成一条**：一个人既是姨妈又是乳母，却只写一条 `SREL = AUNT`。每段关系应各自成对记录。

13. **把 RELSUB 当 RELREC 用**：用 RELSUB 连接母亲的一条 AE 与孩子的一条 AE。RELSUB 只记录“人—人”的关系；记录关系用 RELREC。

14. **擅自给 RELSUB 加变量**：加 `RELSTR`、`RELSTRCD`、`RELDTC` 等。v3.4 RELSUB 只有 5 个变量；额外信息应通过 SUPP 或 cSDRG 说明。

15. **`STUDYID` 与 DM 不一致**：RELSUB 的 `STUDYID` 写成 `ABC-001`，DM 写成 `ABC001`。所有域的 `STUDYID` 必须逐字符一致。

---

## 8. v3.4 与 v3.3 差异（对照）

**v3.4 基线**：本域在 SDTMIG v3.4（对应 SDTM v2.0）中仍是 Relationship 类特殊用途结构，结构为 “One record per relationship per related subject per subject”，Key 为 `STUDYID + USUBJID + RSUBJID + SREL`，共 5 个变量（`STUDYID`、`USUBJID`、`POOLID`、`RSUBJID`、`SREL`），`SREL` 取 C100130（RELSUB）受控术语。

| 变化 | v3.3 | v3.4 | 影响 |
|---|---|---|---|
| 新增变量 | — | — | 无 |
| 删除变量 | — | — | 无 |
| 角色/Core | Identifier 4 + Record Qualifier 1 | 同左 | 无变化 |
| 结构/Key | 5 变量，一段关系两条方向记录 | 同左 | 无结构变化 |
| CT/版本声明 | `SREL` 使用 RELSUB codelist（C100130） | 同一 RELSUB codelist，CT 版本更新（亲属关系词条可能新增/修订） | 升级时逐条核对 `SREL` 的 Submission Value |

**从 3.3 升级到 3.4 的动作**：变量与结构不变，重点是核对 `SREL` 是否仍在最新 RELSUB codelist 中、`POOLID` 规则是否与 v3.4 的 POOLDEF 一致，并把 define 中的 SDTMIG 版本声明改为 3.4。APRELSUB 在 v3.4 仍存在，非受试者关系继续走 APRELSUB，不要混入 RELSUB。

---

## 相关笔记

- [[00_SDTM教程总索引]]
- [[08_关系结构总览_SUPP_RELREC_POOLDEF]]
- [[RELREC_记录关系]]
- [[POOLDEF_池定义]]
- [[SUPP_补充限定]]
- [[RELSPEC_相关样本_v3.4]]
- [[GF_基因组学发现]]
- [[BS_生物样本发现]]
- [[BE_生物样本事件]]
- [[DM_人口学]]
- [[AE_不良事件]]
- [[DS_处置]]
- [[CO_评论]]
- [[09_DefineXML与Pinnacle21]]
- [[10_版本差异_v3.3与v3.4]]
