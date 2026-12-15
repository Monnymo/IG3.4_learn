---
title: TI 入排标准（Trial Inclusion/Exclusion Criteria）
tags:
  - SDTM
  - SDTMIG34
  - 试验设计域
  - TI
category: 试验设计域
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
related:
  - "[[00_SDTM教程总索引]]"
  - "[[IE_未满足入排标准]]"
  - "[[TA_试验臂]]"
  - "[[TS_试验汇总]]"
  - "[[DM_人口学]]"
created: 2026-12-06
---

# TI 入排标准（Trial Inclusion/Exclusion Criteria）

> 一句话：TI 把方案里的**全部**入选/排除标准逐条结构化，一条标准一行；它回答"这个研究原本允许什么人进来"，而不是"某个受试者卡在哪一条"。
>
> 读者定位：零基础。读完能区分 TI 与 IE、能正确拆 `IETESTCD`/`IETEST`、能处理入排标准改版、能说清 `IEORRES`/`IESTRESC` 到底属于哪个域。

分类：试验设计域 ｜ 总索引：[[00_SDTM教程总索引]] ｜ 相关：[[IE_未满足入排标准]]、[[TA_试验臂]]、[[TS_试验汇总]]、[[DM_人口学]]、[[DV_方案偏离]]

> **零基础提示：TI 不是受试者数据。**
> TI 是"研究层面"的标准清单，没有 `USUBJID`、没有"某个人是否满足"的结果。某位受试者未满足哪条标准、原始结果是什么，属于发现类域 [[IE_未满足入排标准]]。TI 像考卷的题目，IE 像某位考生的错题记录；两者用 `IETESTCD` 关联，但绝不能合并成一个数据集。

## 1. 用途与适用场景

TI（Trial Inclusion/Exclusion Criteria）数据集为研究的每一条入选标准和排除标准各建一行。它是方案中"受试者选择标准"章节的表格化摘要，目的是让审阅者不读方案也能知道：这项研究招募什么样的受试者、标准共几条、哪些是入选、哪些是排除、标准何时改过版。

TI 的核心价值有三点：

1. **完整性**：TI 包含**全部**入排标准。IE 只记录受试者**未满足**的标准，因此如果没有 TI，审阅者看不到"本来应该满足什么"。
2. **可追溯**：`IETESTCD` 是标准的短代码，IE 用同一个代码引用；`TIVERS` 记录标准版本，能还原"某受试者入组时执行的是哪一版标准"。
3. **可计算**：`TIRL` 为将来把标准写成计算机可执行规则预留位置；目前通常是文本，但结构已经留好。

**什么时候必须有 TI**：所有提交 SDTM 的干预性研究都应提交 TI，尤其是入排标准较复杂、或试验过程中修订过标准的研究。**什么时候不用**：TI 不放受试者的筛选结果（去 IE）、不放随机化后的方案偏离（去 [[DV_方案偏离]]）、不放研究设计与治疗臂（去 [[TA_试验臂]]）。

**边界口诀**：

- "方案规定年龄≥18 岁" → TI。
- "001 号受试者年龄 17 岁，未满足 INCL02" → IE。
- "001 号受试者随机后漏服 3 天药" → DV，不是 IE。

### 1.1 一条好标准的写法

标准的质量直接决定 IE 能不能对上号。写 TI 时注意四点：

1. **一条只表达一个概念**。"年龄 18–65 岁、体重≥50 kg 且无肾病"应当拆成三条，而不是一条长句；否则受试者只违反其中一项时，IE 无法精确引用。
2. **保留方案的可判定性**。标准要能回答"是/否"，避免"研究者认为一般情况良好"这类无法复核的表述；如果方案原文确实模糊，`IETEST` 仍照原文，但可在 `TIRL` 中写出项目实际执行的判定口径。
3. **不要合并入选与排除**。同一件事既可能写成入选（"必须≥18 岁"），也可能写成排除（"<18 岁者排除"），但只能选一种口径，不能两条都建，否则 IE 会出现"同一个人同时违反两条"的假象。
4. **保留方案编号作为辅助**。方案里的 "Inclusion Criterion 3" 可以放进 IE 的 `IESPID`，但 TI 的 `IETESTCD` 仍按自己的稳定编码规则生成，不要直接把 "3" 当代码（不能以数字开头）。

## 2. 数据集结构

| 项目 | 内容 |
|---|---|
| 所属类别 | Trial Design（试验设计域） |
| 数据集文件 | `ti.xpt` |
| 数据集 Label | Trial Inclusion/Exclusion Criteria |
| 结构（one record per …） | One record per I/E criterion（每条入排标准一行） |
| Key | `STUDYID, IETESTCD`；多版本时用 `TIVERS` 区分同一条标准的不同版本 |
| 是否有 `--SEQ` | **没有**。设计域不设 `TISEQ` |
| 典型记录量级 | 10–50 行；若标准改版，每个版本各一套，行数按版本累加 |
| 排序 | 通常按 `IECAT`（INCLUSION 在前）、`IETESTCD` 排序；顺序不影响语义 |
| 数据集版本 | 源表写 `Trial Inclusion/Exclusion Criteria — Trial Design, Version 3.4` |

**什么进 TI**：

- 方案中所有入选标准和排除标准，一条一行。
- 标准改版时，**每个完整版本各一套**；未改动的标准也要在新版本中重复出现。
- 每条标准的短代码、全文、类别、子类别、可执行规则、版本号。

**什么不进 TI**：

- 受试者是否满足标准、原始结果、标准结果（进 [[IE_未满足入排标准]]）。
- 受试者的筛选日期、筛选访视（进 [[SV_受试者访视]]、IE 的 `IEDTC`）。
- 随机化后的方案偏离/违背（进 [[DV_方案偏离]]）。
- 研究标题、适应证、计划样本量（进 [[TS_试验汇总]]）。

> **零基础提示：为什么 TI 没有 `--SEQ`，而 IE 有 `IESEQ`？**
> `--SEQ` 是"受试者内记录序号"。TI 一行是一条标准，不属于任何受试者，所以不需要；它的唯一性靠 `IETESTCD + TIVERS`。IE 一行是"某位受试者未满足的一条标准"，属于受试者，所以必须有 `IESEQ`。这也是判断一个域是不是受试者级数据的快速方法：看它有没有 `USUBJID` 和 `--SEQ`。

### 2.1 为什么 TI 的行数会随版本翻倍

TI 的记录数不是"标准条数"，而是"标准条数 × 有效版本数"。某研究有 20 条标准、改过 2 次版，如果每次都保留完整套，TI 就是 60 行。这是正常现象，不是重复提交。判断重复要看 `STUDYID + IETESTCD + TIVERS` 这个组合，而不是只看 `IETESTCD`。

也因此，TI 的排序建议按 `TIVERS`、`IECAT`、`IETESTCD` 三级排，先看版本、再看入选/排除、最后看条目。这样审阅者能一眼看出"每个版本各有多少条、哪些是新代码"。如果只按字母排，不同版本会交错在一起，改版差异很难读出来。

## 3. 变量逐个说明

按源表顺序列出全部 8 个变量，`Perm` 变量也列出。

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| STUDYID | Study Identifier | Char | Identifier | Req | 研究编号 | 全研究统一的研究标识，与 IE、DM、TS 一致 |
| DOMAIN | Domain Abbreviation | Char | Identifier | Req | 固定值 `TI` | 本域缩写，每行都填 `TI` |
| IETESTCD | Incl/Excl Criterion Short Name | Char | Topic | Req | `*`；≤8 字符，只能字母/数字/下划线，不能以数字开头 | **标准短代码**，TI 的 Topic；IE 用同一代码引用。虽然 CT 为 `*`，但项目内应建立稳定编码，如 `INCL01`、`EXCL01`；不能写成 `1TEST` |
| IETEST | Inclusion/Exclusion Criterion | Char | Synonym Qualifier | Req | `*`，≤200 字符 | **标准全文**，通常是方案原文；短代码描述不了的内容放这里。超过 200 字符时，`IETEST` 放有意义的摘要，全文放研究元数据 |
| IECAT | Inclusion/Exclusion Category | Char | Grouping Qualifier | Req | `(IECAT)`：`INCLUSION` / `EXCLUSION` | **大类**：这条是入选还是排除；必须用 CT 的 Submission Value，不是 "Inclusion Criteria" |
| IESCAT | Inclusion/Exclusion Subcategory | Char | Grouping Qualifier | Perm | `*`，如 `MAJOR`、`MINOR` | **子类别**：进一步分类，例如区分主研究/子研究，或主要/次要例外；没有需要就不填 |
| TIRL | Inclusion/Exclusion Criterion Rule | Char | Rule | Perm | 自由文本 | **可执行规则**：把标准写成计算机可判定的形式，为未来自动化预留；目前多数项目留空或写伪代码 |
| TIVERS | Protocol Criteria Versions | Char | Record Qualifier | Perm | 方案版本号，如 `1`、`2.2` | **标准版本号**：区分同一研究不同版本的入排标准；只有一个版本时可省略，但多版本时必须填 |

### 3.1 容易混淆的变量

**`IETESTCD` 与 `IETEST`**：前者是短代码，后者是全文。`IETESTCD` 有严格命名限制：≤8 字符、只能字母/数字/下划线、不能以数字开头，且必须稳定；`IETEST` 是给人读的原文，可以长，但不超过 200 字符。两者是 1:1（在同一 `TIVERS` 内），不能一个代码对应两段不同文字。

**`IECAT` 与 `IESCAT`**：`IECAT` 只有两个合法值 `INCLUSION`/`EXCLUSION`，是 Req；`IESCAT` 是自由子类别，是 Perm，常用来分 `MAJOR`/`MINOR` 或子研究。不要把小类别写进 `IECAT`，也不要把 `IECAT` 写成 `INCL`/`EXCL`。

**`TIRL` 与 `IETEST`**：`IETEST` 是自然语言，`TIRL` 是机器可执行规则。`TIRL` 为空完全合法；不要把 `IETEST` 原样复制进 `TIRL` 冒充规则。

**`TIVERS` 与方案版本号**：`TIVERS` 记录的是**入排标准版本**，不一定等于方案版本。方案有 1、2、3、4 四版，但入排标准只在第 1 版和第 4 版变化，则 TI 只有两套，`TIVERS` 分别为 1 和 4。不要把每个方案版本都机械地复制一套。

> **零基础提示：`IEORRES`/`IESTRESC` 不在 TI 里。**
> 任务里常听到"TI 的 IEORRES、IESTRESC"，这两个变量其实属于 [[IE_未满足入排标准]]，不属于 TI。TI 只有 8 个变量，没有结果类变量。IE 中：
> - `IEORRES`：原始结果，CT 为 `(NY)`，记录受试者对这条标准的原始回答是否满足；
> - `IESTRESC`：标准化结果，CT 为 `(NY)`，把原始结果统一成标准格式。
> 两者都是 IE 的 Result Qualifier，Core 均为 Req。TI 提供"题目"，IE 提供"某人的答题结果"，用 `IETESTCD` 关联。把结果变量塞进 TI 是最常见的结构性错误之一。

**`IETESTCD` 与 `IESPID`**：TI 没有 `IESPID`；`IESPID` 是 IE 的 Perm 变量，可放 CRF 上的标准编号。若项目想保留方案里的原始编号，放在 IE 的 `IESPID`，不要往 TI 加列。

## 4. 关键派生规则

1. **逐条拆标准**：读方案"入选标准"和"排除标准"章节，每一条编号建一行。不要合并多条为一条，也不要把一条拆成多行。
2. **`IETESTCD` 编码**：≤8 字符、字母/数字/下划线、首字符不能是数字。推荐 `INCL01`、`INCL02`、`EXCL01`；与 IE 共用同一套代码，一旦发布不要改。
3. **`IETEST` 填全文**：优先使用方案原文；翻译版本要忠实原意。超过 200 字符时，`IETEST` 写能独立理解的摘要，完整文本放研究元数据/define 的注释中。
4. **`IECAT` 只填两值**：入选填 `INCLUSION`，排除填 `EXCLUSION`；大小写与 CT 一致。不要用 `INCL`、`EXCL`、`Inclusion`。
5. **`IESCAT` 按需填**：只有确实需要区分时才填，例如 `MAJOR`/`MINOR`、`SUBSTUDY A`。空值合法。
6. **`TIRL` 可空**：有可执行规则就填，没有就空；不要为了"看起来完整"把自然语言复制进去。
7. **`TIVERS` 赋值**：只有一个版本时可空；有多个版本时，每个版本都要填，且同一版本内所有标准的 `TIVERS` 相同。
8. **改版时保留完整套**：标准修订后，新版本要包含**全部**标准（包括未改动的），而不是只放改动的那几条。未改动标准在新版本中重复出现，`TIVERS` 用新版本号。
9. **单条标准不单独设版本**：某条标准改了，视为一条**新标准**，要给新的 `IETESTCD`。若原编号是 `INCL03` 且方案没给新号，可用字母后缀 `INCL03A`、`INCL03B` 区分。
10. **版本号用方案版本号**：`TIVERS` 直接采用方案中对应的版本标识（如 `1`、`2.2`），不要自造 `V1`、`FINAL`。
11. **TI 不写结果**：不要把 `IEORRES`、`IESTRESC`、`USUBJID`、`IEDTC` 加进 TI；这些属于 IE。
12. **与 IE 的引用一致**：IE 里的 `IETESTCD` 必须能在 TI 找到；同一代码的 `IETEST`/`IECAT` 在 TI 与 IE 中应一致。

> 示例：某方案第 1 版要求"年龄≥21 岁"，第 2.2 版改为"年龄≥18 岁"。TI 应有 6 行：第 1 版 3 条（INCL01、INCL02、EXCL01），第 2.2 版同样 3 条，其中年龄标准改用新代码 `INCL02A`，文字改为 `Age 18 or greater`。

### 4.1 改版场景怎么处理

改版是 TI 最容易出错的地方。正确做法是"整版复制、逐条修订"：先把上一版全部标准复制到新版本，`TIVERS` 改成新版本号；再对改动的那条标准给新 `IETESTCD` 和新文字；未改动的标准保持原代码、原文字，只改 `TIVERS`。这样每个 `TIVERS` 都有一套完整、可独立阅读的标准。

不要做"增量补丁"：只在新版本放改动条目，会让审阅者以为旧标准失效；也不要让一条标准的文字在不同版本里"同名不同义"。如果方案只改了错别字、不影响判定，是否升版按项目 SOP 决定；一旦升版，仍应保留完整套。

### 4.2 `TIRL` 的定位

`TIRL` 是为"计算机可执行规则"预留的，不是必填项。当前多数项目留空，或写伪代码，例如 `AGE >= 18 AND AGE <= 65`。它不能替代 `IETEST`：`IETEST` 是方案原文，`TIRL` 是项目对原文的机器化解释。两者不一致时，以方案和 `IETEST` 为准，并在元数据中说明 `TIRL` 的口径。若项目没有真正的可执行规则引擎，宁可留空，也不要复制一段自然语言冒充规则。

## 5. 与其他域的关系

- **与 [[IE_未满足入排标准]]（最强关联）**：TI 是"标准全集"，IE 是"受试者未满足的子集"。IE 的 `IETESTCD` 必须来自 TI；IE 的 `IETEST`/`IECAT` 通常与 TI 一致；IE 的 `IEORRES`/`IESTRESC` 是结果，TI 没有。
- **与 [[DM_人口学]]**：受试者是否入组、筛选失败原因与入排标准有关；DM 的 `ARMCD` 为空且 `ARMNRS = SCREEN FAILURE` 时，具体卡在哪条标准要看 IE。
- **与 [[TA_试验臂]]、[[TE_试验元素]]**：TI 管"谁可以进来"，TA/TE 管"进来后怎么走"。筛选元素（Screen）的结束规则通常就是"所有入排标准评估完成"。
- **与 [[TS_试验汇总]]**：TS 的 `TITLE`、`INDIC`、`AGEMIN`/`AGEMAX`、`SEXPOP`、`PLANSUB` 等参数应与 TI 的标准相互印证。例如 TI 写"年龄≥18 岁"，TS 的 `AGEMIN` 不应写 `P21Y`。
- **与 [[DV_方案偏离]]**：IE 只记录**入组时**未满足的入排标准；随机后发生的方案违背进 DV。不要把两者混用。
- **与 [[SV_受试者访视]]**：筛选访视是评估入排标准的时间点，SV 的筛选访视日期与 IE 的 `IEDTC` 应对得上。
- **与 [[SUPP_补充限定]]**：TI 没有典型的非标信息；若要把标准对应到方案章节号，走 SUPPTI，不要擅自加列。
- **与 [[RELREC_记录关系]]**：TI 与 IE 靠 `IETESTCD` 自然关联，一般不需要 RELREC。

### 5.1 TI 与 IE 对不上的三种典型

第一种是**代码对不上**：IE 用 `INCL03`，TI 只有 `INCL3` 或 `INCL03A`。这通常发生在标准改版后，IE 仍引用旧代码。第二种是**版本对不上**：同一 `IETESTCD` 在 TI 有两个版本、文字不同，IE 却没带版本信息，无法判断受试者当时执行的是哪一版。解决办法是在 IE 的 `IETEST` 中保留当时的原文，并在研究元数据中说明版本对应关系。第三种是**类别对不上**：TI 把某条写成 `EXCLUSION`，IE 却标 `INCLUSION`，导致"违反排除标准"被误读成"未满足入选标准"。

因此，发布 TI 前应做一次"代码—文字—类别—版本"的四列核对，并确认 IE 只引用了当前有效的代码。若标准已改版而旧版本仍需保留，IE 记录应能通过 `IETEST` 原文或项目注释追溯到当时执行的版本。

## 6. 完整示例记录

下面演示 ABC-001 的入排标准，共两个版本：第 1 版要求年龄≥21 岁，第 2.2 版放宽到≥18 岁。未改动的标准在新版本中重复出现，改动的年龄标准使用新代码 `INCL02A`。

| STUDYID | DOMAIN | IETESTCD | IETEST | IECAT | IESCAT | TIRL | TIVERS |
|---|---|---|---|---|---|---|---|
| ABC-001 | TI | INCL01 | Has histologically confirmed disease under study | INCLUSION | | | 1 |
| ABC-001 | TI | INCL02 | Age 21 or greater | INCLUSION | | | 1 |
| ABC-001 | TI | EXCL01 | Pregnant or lactating | EXCLUSION | | | 1 |
| ABC-001 | TI | INCL01 | Has histologically confirmed disease under study | INCLUSION | | | 2.2 |
| ABC-001 | TI | INCL02A | Age 18 or greater | INCLUSION | | | 2.2 |
| ABC-001 | TI | EXCL01 | Pregnant or lactating | EXCLUSION | | | 2.2 |

**这个例子在演示什么**：

- 每一行是一条标准，不是一位受试者；没有 `USUBJID`、没有结果变量。
- 第 1 版和第 2.2 版各 3 条，未改动的 `INCL01`、`EXCL01` 在两个版本都出现，靠 `TIVERS` 区分。
- 年龄标准从 21 岁改到 18 岁，视为新标准，代码从 `INCL02` 变为 `INCL02A`，而不是沿用旧代码改文字。
- `IECAT` 只用 `INCLUSION`/`EXCLUSION` 两个 CT 值；`IESCAT`、`TIRL` 为空，表示没有子类别和可执行规则。
- `TIVERS` 用方案版本号 `1`、`2.2`，不是 `V1`、`V2`。

> **注意：TI 没有 `USUBJID`。** 下面用受试者 `ABC-001-001` 的 IE 片段说明 TI 的标准如何被某位受试者"引用"：

| USUBJID | IESEQ | IETESTCD | IETEST | IECAT | IEORRES | IESTRESC | IEDTC |
|---|---|---|---|---|---|---|---|
| ABC-001-001 | 1 | INCL02 | Age 21 or greater | INCLUSION | N | N | 2024-02-20 |

该受试者在第 1 版标准下年龄未达 21 岁，`IEORRES = N`、`IESTRESC = N`，经方案豁免后入组；这条 IE 记录通过 `IETESTCD = INCL02` 指回 TI 的题目。注意结果 `N` 在 IE，不在 TI。

## 7. 常见错误与 Pinnacle 21 常报问题

1. **TI 缺标准**：只提交了部分入排标准，尤其是排除标准或子研究标准。TI 应为全集。
2. **同一版本内 `IETESTCD` 重复**：两条不同标准用同一代码，导致 IE 无法区分。`STUDYID + IETESTCD + TIVERS` 应唯一。
3. **`IETESTCD` 命名违规**：超过 8 字符、含空格/连字符、以数字开头（如 `1TEST`）、含中文；只允许字母、数字、下划线。
4. **`IECAT` 值不在 CT**：写 `INCL`、`EXCL`、`Inclusion`；必须是 `INCLUSION`/`EXCLUSION`。
5. **`TIVERS` 混乱**：多版本却全空；或同一版本内 `TIVERS` 不一致；或把方案版本号写成 `V1.0`。
6. **改版只放改动条目**：新版本只列改动的几条，未改动标准消失，导致该版本标准不完整。
7. **改了文字却沿用旧 `IETESTCD`**：单条标准变化应视为新标准，用新代码（如 `INCL02A`），否则同一代码在不同版本含义不同，IE 无法追溯。
8. **把 IE 的结果塞进 TI**：TI 出现 `IEORRES`、`IESTRESC`、`USUBJID`、`IEDTC`、`IESEQ` 等列。这是把"题目"和"答题"混在一起。
9. **`IETEST` 超 200 字符未处理**：整段长文本直接放 `IETEST`，超出变量长度；应摘要 + 元数据全文。
10. **IE 记录了全部标准**：IE 只应记录未满足的标准，不是所有标准都建一行；"全部标准"在 TI。
11. **IE 的 `IETESTCD` 在 TI 找不到**：两域代码不统一，P21 常见提示大意是"value not found in TI"。
12. **把随机后违背写进 IE**：IE 用于入组时资格判断；随机后的方案违背应进 [[DV_方案偏离]]。
13. **`IETEST` 与 `IECAT` 自相矛盾**：文字是排除标准，`IECAT` 却填 `INCLUSION`。
14. **define.xml 与 TI 不一致**：`IECAT` codelist、`IETESTCD` 长度、变量 Role/Core 与数据集不符。

## 8. v3.4 与 v3.3 差异（对照）

**v3.4 基线**：TI 在 SDTMIG v3.4（对应 SDTM v2.0）中仍是 one record per I/E criterion，Key 为 `STUDYID, IETESTCD`，共 **8 个变量**；`IETESTCD` 为 Topic，`IECAT` 为 Req/Grouping Qualifier，`TIVERS` 用于区分标准版本。

| 变化 | v3.3 | v3.4 | 影响 |
|---|---|---|---|
| 变量集/结构 | 8 个变量 | 8 个变量，结构同左 | 变量集/结构一致 |
| CT | `(IECAT)` | `(IECAT)`（C66797） | 复核 `INCLUSION`/`EXCLUSION` Submission Value |
| 数据集版本 | Version 3.2 | Version 3.4 | define 中版本声明改为 3.4 |

**从 3.3 升级到 3.4 的动作**：更新 define 版本声明与 `(IECAT)` CT 包；保持 `IETESTCD` 命名与 `TIVERS` 规则不变。变量集/结构一致，差异在 CT 版本与 define 版本声明。

全项目级变化见 [[10_版本差异_v3.3与v3.4]]；TI 与这些域无直接结构关系。

## 相关笔记

- [[00_SDTM教程总索引]]
- [[03_域的分类与数据集结构]]
- [[04_变量角色与Core属性]]
- [[05_变量命名与派生规则]]
- [[07_受控术语与编码]]
- [[IE_未满足入排标准]]
- [[TA_试验臂]]
- [[TE_试验元素]]
- [[TS_试验汇总]]
- [[DM_人口学]]
- [[DV_方案偏离]]
- [[SV_受试者访视]]
- [[SUPP_补充限定]]
- [[09_DefineXML与Pinnacle21]]
- [[10_版本差异_v3.3与v3.4]]
