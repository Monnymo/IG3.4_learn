---
title: OI 非宿主生物标识（Non-host Organism Identifiers）
tags:
  - SDTM
  - SDTMIG34
  - 研究参考
  - OI
category: 研究参考
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
related:
  - "[[00_SDTM教程总索引]]"
  - "[[MB_微生物学样本]]"
  - "[[MS_微生物药敏]]"
  - "[[MI_显微镜发现]]"
  - "[[IS_免疫原性样本评估]]"
  - "[[SUPP_补充限定]]"
  - "[[RELREC_记录关系]]"
  - "[[10_版本差异_v3.3与v3.4]]"
created: 2026-12-06
---

# OI 非宿主生物标识（Non-host Organism Identifiers）

> 一句话：OI 是“微生物/寄生虫的分类学名册”——给研究里出现的每个非宿主生物（细菌、病毒、真菌、寄生虫等）一个稳定的 `NHOID`，再逐行登记它被鉴定到了哪几个分类层级；受试者样本里“查到了什么”不写在 OI，而写在 MB/MS 等发现类域，用 `NHOID` 指回来。
>
> 读者定位：零基础。读完能看懂 OI 的 7 个变量、能判断一个生物该不该建 `NHOID`、能理解“为什么分类只到种、种以下怎么办”、能避免把 OI 写成受试者级数据集。
>
> 版本：SDTMIG v3.4（对应 SDTM v2.0）。OI 在 v3.4 为 7 个变量的研究参考结构，v3.3 仅作对照，见第 8 节。

分类：研究参考 ｜ 总索引：[[00_SDTM教程总索引]] ｜ 相关：[[MB_微生物学样本]]、[[MS_微生物药敏]]、[[MI_显微镜发现]]、[[IS_免疫原性样本评估]]、[[SUPP_补充限定]]、[[RELREC_记录关系]]

---

## 1. 用途与适用场景

OI（Non-host Organism Identifiers）属于 **Study Reference（研究参考）** 数据集。它只做一件事：**登记非宿主生物的分类学身份**。

v3.4 原文对它的定义是：OI 用于存储微生物或寄生虫的分类学命名层级，这些生物要么是在研究过程中实验确定的，要么是研究前已知的（例如作为参考株使用的实验室菌株）。

### 1.1 为什么需要单独的 OI

生物的生物学分类通常只稳定到 **species（种）** 这个层级。种以下的命名（亚型、株、群、基因型等）没有全球统一的标准，而且高度依赖具体生物。比如：

- HIV 可以分到 group（M/N/O）、subtype（A/B/C…）；
- HCV 可以分到 genotype（1/2/3…）和 subtype（a/b/c…）；
- 结核分枝杆菌有 spoligotype 这类在特定领域常用的分型术语；
- 细菌有时只鉴定到属（genus），有时到种（species），有时还带 strain。

如果强行用一个固定字段装“种、亚型、株”，不同研究、不同生物根本装不下。所以 OI 的设计是：**用一组参数（parameter）来描述分类层级，每个层级一行，层级由粗到细排列**。这样既能表达“只鉴定到种”，也能表达“种 + 群 + 亚型”。

### 1.2 什么算 non-host organism

OI 的“非宿主生物”范围比“病原体”宽：

- 病毒（如 HIV、HCV、流感病毒）；
- 细菌（如 *Klebsiella pneumoniae*、*Mycobacterium tuberculosis*）；
- 真菌；
- 寄生虫/原虫；
- 非致病的正常菌群（如肠道正常菌群）也可以，只要研究需要登记它的分类身份。

**不属于 OI 的内容**：

- **宿主物种**：临床前研究里的小鼠、大鼠、猴子等动物物种，不是 OI 的对象。OI 明确说不能用于 host species identification。
- **非分类学特征**：药敏（S/I/R、MIC）、生长速度、菌落形态、毒力等，不是“分类学身份”，不能放 OI。药敏进 [[MS_微生物药敏]]，培养/鉴定结果进 [[MB_微生物学样本]]。
- **受试者的检测结果**：某受试者样本里检出 HIV-1 M 群 C 亚型，这个“检出事实”属于 MB/MS 等发现类域；OI 只登记“HIV-1 M 群 C 亚型”这个生物身份本身。

### 1.3 什么时候需要 OI

- 研究涉及感染性疾病、疫苗、抗微生物药物，需要系统地登记病原体/参考株的分类；
- 同一生物的分类信息会在多个数据集里被引用（如 MB 的鉴定、MS 的药敏、PF/GF 的基因组发现）；
- 研究使用了参考株/实验室菌株（如 HCV 参考株 H77），需要把“参考株身份”与“临床分离株身份”区分开；
- 项目需要让审阅者能通过一个稳定标识（`NHOID`）把“这个菌是什么”与“这个菌发生了什么”关联起来。

### 1.4 什么时候不需要 OI

- 研究里没有非宿主生物数据；
- 只是做常规临床化验，不涉及微生物分类学；
- 只关心“阳性/阴性”，不需要登记生物的分类身份；
- 把 OI 当成“微生物结果表”来用——那是 MB/MS 的职责。

> **零基础提示：OI 和 MB/MS 的分工，像“户口本”和“就诊记录”。**
> OI 是户口本：登记“HIV-1 / M 群 / C 亚型”这个身份，以及它的 `NHOID`。MB/MS 是就诊记录：写“受试者 ABC-001-001 的样本里查到了这个身份，药敏如何”。就诊记录只写 `NHOID` 指回户口本，不重复抄一整页分类信息。这样同一株菌在多个样本、多个受试者中出现时，分类信息只登记一次。

### 1.5 这类研究参考数据集不是每个项目都需要

OI 是**按需提交**的。没有非宿主生物分类数据，就明确不提交 OI，不要造一个空的 `oi.xpt`。判断标准不是“研究是不是感染科”，而是“项目是否需要登记非宿主生物的分类学身份，并让其他数据集引用它”。

---

## 2. 数据集结构

| 项目 | 内容 |
|---|---|
| 所属类别 | Study Reference（研究参考） |
| SDTMIG 版本 | v3.4（对应 SDTM v2.0），数据集版本 3.4 |
| 数据集文件 | `oi.xpt` |
| 数据集 Label | Non-host Organism Identifiers — Study Reference, Version 1.0 |
| 结构（one record per …） | **One record per taxon per non-host organism**（每个非宿主生物的每个分类层级一行） |
| Key | `STUDYID + NHOID + OIPARMCD`（v3.4 结构表）；同一 `NHOID` 下 `OIPARMCD` 唯一，`OISEQ` 只作层级序号/排序，不进入 Key |
| 是否有 `USUBJID` | **没有**。OI 是研究级数据，不是受试者级数据 |
| 是否有 `--SEQ` | 没有通用的 `--SEQ`；OI 用 `OISEQ` 表达同一 `NHOID` 内的层级顺序 |
| 典型记录量级 | 等于“不同生物数 × 每个生物实际鉴定到的层级数”；常见几十条以内 |
| 排序 | 通常按 `NHOID, OISEQ` 排序 |
| 变量前缀 | `OI` |

**一句话判断“什么进、什么不进”**：这条记录的主题如果是“某个非宿主生物的一个分类层级叫什么”，就进 OI；如果主题是“某个受试者样本里查到了什么、对什么药敏感”，就不进 OI。

**结构上最关键的三点**：

1. **OI 没有 `USUBJID`**。它不是“每个受试者每个菌一行”，而是“每个生物身份每个分类层级一行”。受试者与生物的关联，在 MB/MS 等发现类域里通过 `NHOID` 完成。
2. **一个 `NHOID` 对应多条 OI 记录**。例如 HIV1MC 有 4 条：Species、Type、Group、Subtype。`NHOID` 是“生物身份”的组标识，`OISEQ` 是组内的层级序号。
3. **`OISEQ` 按从粗到细递增**。原文要求按 least to most specific 的层级顺序排列，`OISEQ` 递增。不要把最细的亚型放在第 1 行、种放在最后一行。

---

## 3. 变量逐个说明

OI 的变量表很短，只有 7 个，而且**全部是 `Req`**。这是 OI 的一个特点：没有 `Exp`、没有 `Perm`，每一列都必须有值。按原文规范表顺序列出如下。

### 3.1 标识类（Identifier）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| STUDYID | Study Identifier | Char | Identifier | Req | 研究编号 | 全研究统一的研究标识，所有域必须一致 |
| DOMAIN | Domain Abbreviation | Char | Identifier | Req | 固定值 `OI` | 本域缩写；OI 不写受试者，只写生物分类 |
| NHOID | Non-host Organism Identifier | Char | Identifier | Req | 申办方定义的直观名称 | **非宿主生物的身份标识**。同一个 `NHOID` 代表同一个生物身份；其身份由该生物“全部已知分类层级”的 `OIPARMCD`/`OIVAL` 组合定义 |
| OISEQ | Sequence Number | Num | Identifier | Req | 正整数 | 同一 `NHOID` 内的记录序号，按分类层级从粗到细递增；唯一性由 `NHOID + OIPARMCD` 保证 |

### 3.2 主题与限定类（Topic / Synonym / Result）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| OIPARMCD | Non-host Organism ID Element Short Name | Char | Topic | Req | C179591（Non-host Organism ID Element Short Name） | 被描述的分类层级的**短名**。原文示例：`GROUP`、`GENTYP`、`SUBTYP`；示例数据中还有 `SPCIES`、`TYPE` |
| OIPARM | Non-host Organism ID Element Name | Char | Synonym Qualifier | Req | C179590（Non-host Organism ID Element Name） | 对应层级的**全名**。原文示例：`Group`、`Genotype`、`Subtype`；示例数据中还有 `Species`、`Type` |
| OIVAL | Non-host Organism ID Element Value | Char | Result Qualifier | Req | `*`（无固定 codelist） | 该层级在这一个生物上的**取值**。例如 Species=`HIV`、Type=`1`、Group=`M`、Subtype=`C` |

> 说明：v3.4 给 `OIPARMCD`、`OIPARM` 分别指定了 codelist（C179591、C179590），`OIVAL` 没有固定 codelist。具体 Submission Value 以项目所用 CT 包为准；不要把示例里的 `SPCIES`、`GENTYP` 当成唯一合法值。

> **常见混淆：OI 不是 Findings 结构。**
> 有些资料或旧模板会把 OI 写成 `OITESTCD`、`OITEST`、`OIORRES`、`OISTRESC`、`OIDTC`、`OIMETHOD` 这类 findings 风格变量；这些**不在 v3.4 的 OI 规范表**中。v3.4 的 OI 是 7 个变量的研究参考结构，用 `OIPARMCD`/`OIPARM`/`OIVAL` 描述分类层级，而不是 `--TESTCD`/`--ORRES` 那套结果变量。写 spec 时不要混用两套结构；若项目确有 findings 风格的 OI，必须说明依据的指南版本，并以该版本原文为准。

> **关于“与 MB/MS 用 USUBJID + 样本/时间关联”：**
> OI 本身没有 `USUBJID`，也没有样本/时间变量。`USUBJID`、样本 ID、采集时间都在 MB/MS 侧；OI 只提供 `NHOID`。所以准确的表述是：MB/MS 用 `USUBJID + 样本/时间 + NHOID` 定位到某次检测，再用 `NHOID` 回到 OI 查分类身份。不要把 `USUBJID` 加进 OI 来“建立关联”。

### 3.3 易混变量补充

- **`NHOID` vs `OIPARMCD`/`OIVAL`**：`NHOID` 是“这一个生物”的组标识；`OIPARMCD`/`OIVAL` 是“这个生物在某一层级上叫什么”。一个 `NHOID` 下有多组 `OIPARMCD`/`OIVAL`，合起来才定义它的完整分类身份。
- **`OIPARMCD` vs `OIPARM`**：前者是短名（给程序/排序/CT 用），后者是全名（给人看）。两者必须成对且语义一致，不能一个写 `SUBTYP`、另一个写 `Group`。
- **`OISEQ` vs 通用的 `--SEQ`**：`OISEQ` 虽然中文也叫“序号”，但它是 OI 的标识变量，用于表达同一 `NHOID` 内分类层级从粗到细的顺序；v3.4 结构表的 Key 是 `STUDYID + NHOID + OIPARMCD`，同一 `NHOID` 下 `OIPARMCD` 唯一，`OISEQ` 不单独承担唯一性。
- **`OIVAL` vs MB 的 `MBORRES`**：`OIVAL` 是分类学层级的值（`HIV`、`1`、`M`、`C`），不是实验室检测的原始结果。某受试者样本“检出 HIV-1 M 群 C 亚型”这件事，结果在 MB/MS 里，不在 OI 的 `OIVAL` 里。
- **`SPCIES` 的写法**：SDTMIG 示例（v3.3 沿用至 v3.4）使用的是 `SPCIES`（不是 `SPECIES`）。这是原文的短名写法；项目中应原样使用或按项目 CT 执行，不要凭“拼写更正”自行改成 `SPECIES`，否则会与 CT/其他数据集不一致。

> **零基础提示：`NHOID` 是“物种身份证”，`OISEQ` 是“第几行”。**
> 你可以把 OI 想成一张表：第一列写“身份证号”（`NHOID`），第二列写“这是第几层”（`OISEQ`），第三列写“这一层叫什么”（`OIPARMCD/OIPARM`），第四列写“这一层的值”（`OIVAL`）。同一个身份证号会出现多行，因为一个生物有多个分类层级。不要指望一行就把“HIV-1 M 群 C 亚型”全写完。

---

## 4. 关键规则/派生

1. **记录何时创建**：研究中出现一个需要登记分类身份的非宿主生物，就为它分配一个 `NHOID`；该生物实际被鉴定到的每一个分类层级，建一条 OI 记录。只登记“实际知道/实际鉴定到”的层级，不要为了凑满层级而编造。
2. **`NHOID` 的命名**：由申办方定义，要求直观、稳定、可读。原文建议基于以下来源之一：
   - 实验室报告或研究者指定的生物名称；
   - 已发表的参考文献/数据库；
   - 参考株的通用名称（例如 HCV 参考株 H77，`NHOID` 可以填 `H77` 或 `HCV1a-H77`）。
   同一生物在研究内必须始终使用同一个 `NHOID`；不要一会儿用实验室拼写、一会儿用缩写。
3. **`NHOID` 的唯一性由“全部已知分类层级”决定**：原文的硬规则是——一个唯一的 `NHOID` 必须代表一个唯一的身份，而这个身份由该生物全部已知的 `OIPARMCD`/`OIVAL` 组合定义。
4. **“前两层相同、第三层有无不同”要拆成两个 `NHOID`**：如果两个生物在前两个分类层级上完全相同，但其中一个被鉴定到了第三层、另一个没有，它们必须分配两个不同的 `NHOID`。不能因为它们“看起来像同一个菌”就共用一个 `NHOID`，否则无法表达“一个鉴定得更细、一个更粗”。
5. **层级顺序**：`OIPARMCD`/`OIPARM` 必须按分类层级从 **least specific 到 most specific** 排列，`OISEQ` 随之递增。例如：
   - `OISEQ=1`：Species / 种；
   - `OISEQ=2`：Type / 型；
   - `OISEQ=3`：Group / 群；
   - `OISEQ=4`：Subtype / 亚型。
   不要把 Subtype 放在 Species 前面，也不要让 `OISEQ` 出现 0、负数、跳号或重复。
6. **只写分类学命名，不写非分类学特征**：药敏、生长速度、菌落形态、毒力、耐药表型等，都不是 taxonomy nomenclature，不能放 OI。药敏进 [[MS_微生物药敏]]，培养特征进 [[MB_微生物学样本]]。
7. **不用于宿主物种**：临床前研究里的动物物种（mouse、rat、monkey 等）不能用 OI 表示。OI 的 “non-host” 是相对于“宿主”而言的，宿主本身的物种鉴定不在这个域。
8. **OI 不写受试者、不写日期**：OI 是研究参考数据，不是一次采样/一次检测。它没有 `USUBJID`，也没有 `--DTC`。不要因为“想知道什么时候鉴定的”就给 OI 加日期列；鉴定发生的时间属于 MB/MS 等发现类域。
9. **其他域如何引用 OI**：凡是描述这些非宿主生物观测的数据集，都可以使用 `NHOID` 指向 OI。使用者通过 `NHOID` 合并，就能知道这个生物“完整已知分类是什么”。这正是 OI 存在的价值：分类信息登记一次，多处引用。
10. **OI 不允许加规范表之外的变量**：原文 Assumptions 明确说，OI 域表中未列出的变量不应在 OI 数据集中使用。想表达更多分类层级，正确做法是**增加 `OIPARMCD`/`OIVAL` 行**，而不是加列。想表达非分类学信息，去别的域，不要塞进 OI。
11. **同一 `NHOID` 下 `OIPARMCD` 不应重复**：一个生物在一个层级上只有一个值。若同一 `NHOID` 出现两条 `OIPARMCD=SUBTYP`，要么是重复记录，要么是错误地合并了两个生物。
12. **大小写与拼写**：分类学名称和 `OIPARMCD` 在同一研究内要统一。原文示例用的是 `HIV`、`HCV`、`M`、`C` 这类大写/首字母大写形式；项目应制定统一规则，不要 `hiv`、`Hiv`、`HIV` 混用。
13. **CT 的处理**：`OIPARMCD`、`OIPARM`、`OIVAL` 都可能受 CT 约束。若项目 CT 给出了 Submission Value，应使用 Submission Value；若没有，按原文示例和项目约定执行，并在 define 中说明。
14. **参考株 vs 临床分离株**：参考株（如 H77）和临床分离株即使分类相同，也应按研究需要决定是否使用不同 `NHOID`。原文的示例就把参考株 H77 单独作为一个 `NHOID`，与临床 HCV2C 分开登记。

---

## 5. 与其他域的关系

- **与 [[MB_微生物学样本]]**：MB 记录“某受试者样本里培养/鉴定出了什么微生物”，是受试者级发现；OI 记录“这个微生物的分类身份是什么”，是研究级参考。两者通过生物身份关联：MB 的鉴定结果应与 OI 的 `OIVAL` 语义一致；如果项目在 MB 中使用了 `NHOID`（按项目/版本约定），则直接以 `NHOID` 关联。
- **与 [[MS_微生物药敏]]**：MS 记录“某个菌对某个药的药敏”，其中 `NHOID` 是菌的身份标识，指向 OI。v3.4 的 MS 明确使用 `NHOID`；OI 提供这个 `NHOID` 对应的分类详情。两者是“身份—药敏结果”的关系。
- **与 [[MI_显微镜发现]]**：MI 是组织切片的显微镜/病理发现，可能提到微生物；OI 不记录显微镜所见，只登记分类身份。若 MI 中需要引用某个生物，按项目约定的 `NHOID` 或结果编码关联。
- **与 [[IS_免疫原性样本评估]]**：IS 记录宿主对生物的免疫反应（抗体、中和抗体等），OI 记录生物本身的身份。两者回答不同问题，不要混用。
- **与 [[GF_基因组学发现]]**：如果研究对非宿主生物做基因组分析，基因组结构、功能、变异、编辑等发现进 GF；OI 仍然只提供分类身份。两者按 `NHOID`（必要时配合 `GFSPEC`/RELSPEC）关联。
- **与 [[BS_生物样本发现]] / [[BE_生物样本事件]]**：BS 记录样本本身的检测/表征结果，BE 记录样本采集、处理、储存、运输等生命周期事件；OI 不涉及样本生命周期，只登记生物身份。样本中发现某生物时，用 `NHOID` 指回 OI。
- **与 [[RELSPEC_相关样本_v3.4]]**：RELSPEC 表达样本之间的等分/衍生/混合关系，OI 表达生物的分类身份，两者不重叠；只有当需要把“某生物身份”与“样本关系”一起追溯时，才通过 BS/BE 中的 `NHOID` 与 RELSPEC 的 `REFID` 协同使用。
- **与 [[LB_实验室检查]]**：血常规、生化等常规化验不属于 OI；微生物培养/鉴定属于 MB，药敏属于 MS。OI 不承载任何受试者检验结果。
- **与 [[DM_人口学]]**：OI 没有 `USUBJID`，所以不与 DM 直接相连。只有当 OI 的 `NHOID` 被 MB/MS 等受试者级域引用时，才通过那些域的 `USUBJID` 间接与 DM 建立联系。
- **与 [[SUPP_补充限定]]**：OI 原文明确不允许使用规范表之外的变量。因此，额外的分类层级应该用更多的 `OIPARMCD`/`OIVAL` 行表达，而不是放 SUPP；SUPP 不是 OI 的“扩展列”捷径。只有在项目有非常特殊的非标准信息、且确实无法用 OI 结构表达时，才按项目约定考虑 SUPP，并在 define 中说明。
- **与 [[RELREC_记录关系]]**：OI 与 MB/MS 的关联通常靠 `NHOID` 就够了，不需要 RELREC。只有当需要表达“某条 OI 记录与某条发现记录”的非标准、多对多关系，且 `NHOID` 不足以表达时，才使用 RELREC。
- **与 [[10_版本差异_v3.3与v3.4]]**：v3.4 新增 GF，可承载非宿主生物的基因组发现；OI 仍然是分类学身份登记，不会被 GF 取代。

---

## 6. 完整示例记录

下面是 SDTMIG 原文 OI 示例（v3.3 沿用至 v3.4，真实记录，14 行）。它展示了两株 HIV、两株 HCV 的分类登记：`NHOID` 是生物身份，`OIPARM` 是层级名称，`OIVAL` 是该层级的取值。

| Row | STUDYID | DOMAIN | NHOID | OISEQ | OIPARMCD | OIPARM | OIVAL |
|---|---|---|---|---|---|---|---|
| 1 | STUDY123 | OI | HIV1MC | 1 | SPCIES | Species | HIV |
| 2 | STUDY123 | OI | HIV1MC | 2 | TYPE | Type | 1 |
| 3 | STUDY123 | OI | HIV1MC | 3 | GROUP | Group | M |
| 4 | STUDY123 | OI | HIV1MC | 4 | SUBTYP | Subtype | C |
| 5 | STUDY123 | OI | HIV1MB | 1 | SPCIES | Species | HIV |
| 6 | STUDY123 | OI | HIV1MB | 2 | TYPE | Type | 1 |
| 7 | STUDY123 | OI | HIV1MB | 3 | GROUP | Group | M |
| 8 | STUDY123 | OI | HIV1MB | 4 | SUBTYP | Subtype | B |
| 9 | STUDY123 | OI | HCV2C | 1 | SPCIES | Species | HCV |
| 10 | STUDY123 | OI | HCV2C | 2 | GENTYP | Genotype | 2 |
| 11 | STUDY123 | OI | HCV2C | 3 | SUBTYP | Subtype | C |
| 12 | STUDY123 | OI | H77 | 1 | SPCIES | Species | HCV |
| 13 | STUDY123 | OI | H77 | 2 | GENTYP | Genotype | 1 |
| 14 | STUDY123 | OI | H77 | 3 | SUBTYP | Subtype | A |

**这个例子在演示什么**：

- **行 1–4**：`NHOID=HIV1MC`，表示 HIV-1、M 群、C 亚型。四个层级从 Species 到 Subtype，`OISEQ` 递增。
- **行 5–8**：`NHOID=HIV1MB`，表示 HIV-1、M 群、B 亚型。它与 HIV1MC 在前三层相同，只有 Subtype 不同，因此是两个不同的 `NHOID`。
- **行 9–11**：`NHOID=HCV2C`，表示 HCV 基因型 2、亚型 C。注意这里只有 3 层：Species、Genotype、Subtype，没有 Type/Group；OI 只登记实际鉴定到的层级。
- **行 12–14**：`NHOID=H77`，是 HCV 1a 的参考株。参考株单独使用一个 `NHOID`，与临床分离株区分开。
- **所有行都没有 `USUBJID`**：这是研究参考数据集，不是某个受试者的检测结果。
- **`SPCIES` 是原文的短名**：不要因为看起来像拼写错误就改成 `SPECIES`；按原文/项目 CT 使用。

**如何与 MB/MS 配合**：如果受试者 `ABC-001-001` 的样本中检出了 HIV-1 M 群 C 亚型，MB/MS 的记录会写 `NHOID=HIV1MC`（在有 `NHOID` 的域中），审阅者再到 OI 中查 `HIV1MC`，就能看到完整的分类层级。MB/MS 不需要重复写 Species/Type/Group/Subtype 四行。

---

## 7. 常见错误与 Pinnacle 21 常报问题

1. **把 OI 做成受试者级数据集**：在 OI 里加 `USUBJID`、`VISIT`、`--DTC`，或者按“每个受试者每个菌一行”组织。OI 没有 `USUBJID`，它是研究级参考数据。P21 常见提示大意是“变量不属于该数据集”。
2. **`NHOID` 不唯一/一菌多号**：同一个生物在不同记录里用了不同的 `NHOID`，导致 MB/MS 无法归组。P21 常见提示大意是“同一实体标识不一致”。
3. **一个 `NHOID` 对应两套分类**：同一个 `NHOID` 下出现两组互相矛盾的 `OIPARMCD`/`OIVAL`（例如同时有 Subtype C 和 Subtype B）。`NHOID` 必须唯一代表一个身份。
4. **前两层相同、第三层有无不同却共用一个 `NHOID`**：违反了原文的硬规则。一个鉴定到 Subtype、另一个只到 Group，必须拆成两个 `NHOID`。
5. **`OISEQ` 不从 1 开始、跳号或重复**：同一 `NHOID` 内 `OISEQ` 应连续递增、唯一；`OISEQ=0` 或重复都是结构问题。
6. **层级顺序反了**：把 Subtype 放在 `OISEQ=1`、Species 放在最后，违反“least to most specific”的要求。审阅者会无法理解层级关系。
7. **`OIPARMCD` 与 `OIPARM` 不成对**：`SUBTYP` 配了 `Group`，或同一短名在不同记录里对应不同全名。两者必须语义一致。
8. **把药敏/生长速度写进 OI**：`OIVAL` 填了 `SUSCEPTIBLE`、`RESISTANT`、`MIC=2`、`slow growth` 等非分类学信息。药敏进 MS，培养特征进 MB。
9. **用 OI 表示宿主物种**：把小鼠、大鼠、猴等实验动物物种登记进 OI。OI 只用于 non-host organism，不用于 host species。
10. **为没鉴定到的层级编造记录**：只鉴定到 Species，却硬加一条 `Subtype=UNKNOWN` 或空值来“凑层级”。OI 只登记实际知道的层级；没鉴定到就不建那一行。
11. **在 OI 里加规范表之外的变量**：例如加 `OIDTC`、`OISPEC`、`OISTRAIN`。原文明确说未列出的变量不应使用；更多分类层级应通过增加 `OIPARMCD`/`OIVAL` 行表达。
12. **`OIVAL` 为空**：OI 的 7 个变量全部是 `Req`，`OIVAL` 不能空；如果某个层级不知道值，就不应该建这一行。
13. **`NHOID` 使用不稳定/不可读的实验室原始字符串**：例如带日期、带样本号、带空格的超长名称，导致同一生物在不同时间无法匹配。`NHOID` 应是稳定的身份标识，不是一次性样本号。
14. **把参考株和临床株混为一谈**：参考株 H77 与临床 HCV 1a 分离株用了同一个 `NHOID`，或反过来同一参考株在不同记录里用了不同 `NHOID`。
15. **`DOMAIN` 填错**：OI 数据集的 `DOMAIN` 必须是 `OI`；填成 `MB`、`MS` 或其他缩写会导致数据集识别错误。
16. **大小写/拼写不一致**：`HIV`/`hiv`、`Subtype`/`subtype`、`SPCIES`/`SPECIES` 混用，导致同一分类在不同记录里看起来不同。
17. **用 v3.3 的旧 CT 包校验 `OIPARMCD`/`OIPARM`**：v3.4 已为这两个变量指定 C179591、C179590；升级时必须换用与 v3.4 对应的 CT 版本，否则会出现“合法值被判错、非法值被放过”。
18. **把 v3.4 新增域的内容塞进 OI**：非宿主生物的基因组发现应进 [[GF_基因组学发现]]，样本生命周期与样本表征应进 [[BE_生物样本事件]] / [[BS_生物样本发现]]；OI 只保留分类身份，不能当成“微生物总表”。

---

## 8. v3.4 与 v3.3 差异（对照）

**v3.4 基线**：本域在 SDTMIG v3.4（对应 SDTM v2.0）中仍是 Study Reference 结构，结构为 “One record per taxon per non-host organism”，Key 为 `STUDYID + NHOID + OIPARMCD`，共 7 个变量，全部为 `Req`（`OISEQ` 为 Num，其余为 Char）。

| 变化 | v3.3 | v3.4 | 影响 |
|---|---|---|---|
| 新增变量 | — | — | 无 |
| 删除变量 | — | — | 无 |
| 角色/Core | Identifier 4 + Topic 1 + Synonym Qualifier 1 + Result Qualifier 1，全 Req | 同左 | 无变化 |
| 结构/Key | 7 变量，一生物一分类层级一行 | 同左；Key 明确为 `STUDYID, NHOID, OIPARMCD` | 无结构变化 |
| CT/版本声明 | `OIPARMCD`/`OIPARM` 无固定 codelist，示例短名（`SPCIES`、`GENTYP` 等） | `OIPARMCD`=C179591、`OIPARM`=C179590，随 CT 版本更新 | 升级时换用 v3.4 对应 CT 版本核对 Submission Value |
| 相关域 | 无 GF/BS/BE/RELSPEC | 新增 GF、BS、BE、RELSPEC | OI 定位不变，仍只做分类身份，发现/样本信息分流到新域 |

**从 3.3 升级到 3.4 的动作**：OI 变量集与结构不变；重点是换用 v3.4 的 `OIPARMCD`/`OIPARM` codelist，复核 `NHOID` 命名规则，并把非宿主生物的基因组发现、样本事件/样本发现分别迁到 [[GF_基因组学发现]]、[[BE_生物样本事件]]、[[BS_生物样本发现]]，define 中的 SDTMIG 版本声明改为 3.4。

---

## 相关笔记

- [[00_SDTM教程总索引]]
- [[03_域的分类与数据集结构]]
- [[04_变量角色与Core属性]]
- [[05_变量命名与派生规则]]
- [[07_受控术语与编码]]
- [[MB_微生物学样本]]
- [[MS_微生物药敏]]
- [[MI_显微镜发现]]
- [[IS_免疫原性样本评估]]
- [[LB_实验室检查]]
- [[DM_人口学]]
- [[SUPP_补充限定]]
- [[RELREC_记录关系]]
- [[GF_基因组学发现]]
- [[BS_生物样本发现]]
- [[BE_生物样本事件]]
- [[RELSPEC_相关样本_v3.4]]
- [[09_DefineXML与Pinnacle21]]
- [[10_版本差异_v3.3与v3.4]]
