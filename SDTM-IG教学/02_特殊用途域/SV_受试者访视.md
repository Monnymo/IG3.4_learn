---
title: SV 受试者访视（Subject Visits）
tags:
  - SDTM
  - SDTMIG34
  - 特殊用途域
  - SV
category: 特殊用途域
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
related:
  - "[[00_SDTM教程总索引]]"
  - "[[TV_试验访视]]"
  - "[[DM_人口学]]"
  - "[[SE_受试者元素]]"
  - "[[10_版本差异_v3.3与v3.4]]"
created: 2026-12-06
---

# SV 受试者访视（Subject Visits）

> 一句话：SV 记录**每个受试者每一次访视**的起止日期时间；v3.4 起它**同时容纳实际访视与计划访视**——实际访视回答“来了哪些、是哪天”，计划访视行回答“该来的有没有来、没来为什么”。它把散落在 LB、VS、EG 等域里的 `VISITNUM` 时间信息汇总成一张表，并与 [[TV_试验访视]] 的计划访视对照。
>
> 读者定位：零基础。读完能看懂 SV 的 16 个变量，能区分 `VISITNUM`/`VISIT`/`VISITDY`，能区分实际访视与计划访视（`SVPRESP`/`SVOCCUR`），能处理计划外访视与远程访视。

分类：特殊用途域 ｜ 总索引：[[00_SDTM教程总索引]] ｜ 相关：[[TV_试验访视]]、[[DM_人口学]]、[[SE_受试者元素]]、[[10_版本差异_v3.3与v3.4]]

---

## 1. 用途与适用场景

SV 是 **Special Purpose** 域，回答两组问题：**“这个受试者实际来了哪些访视，每次从哪天到哪天？”** 以及 **“方案计划的访视都发生了吗？没发生的为什么？”**

在 SDTM 里，访视信息原本是“散装”的：LB 有 `VISITNUM`，VS 有 `VISITNUM`，EG 有 `VISITNUM`，QS 也有 `VISITNUM`。审阅者如果想知道“第 8 周访视到底哪天做的”，得去每个域里翻。SV 把这些时间**汇总**成一张受试者级的访视清单。

**v3.4 的结构基准**：SV **同时包含每个受试者的实际访视和计划访视**。每一行由 `SVPRESP` 标明“这次访视是不是方案预先计划的”，由 `SVOCCUR` 标明“这次计划访视是否实际发生”。因此：

- 实际发生的一次访视，建一行：`VISITNUM`、`VISIT`、`VISITDY`，加实际起止 `SVSTDTC`/`SVENDTC`、研究日 `SVSTDY`/`SVENDY`；
- 计划了但没有发生的访视，也可以保留一行：`SVPRESP = Y`、`SVOCCUR = N`、`SVREASOC` 写未发生原因，实际日期可空；
- 计划外访视建一行：`SVPRESP = N`（或空）、`VISITNUM` 用小数插入、`SVUPDES` 说明原因；
- 接触方式（面对面/电话/视频）用 `SVCNTMOD`，因疫情调整用 `SVEPCHGI`。

**什么时候用 SV：**

- 研究有明确的访视安排（Screening、Day 1、Week 4、Follow-up…），并且受试者实际到院/接触。
- 发现类域（LB、VS、EG、PE、QS 等）使用了 `VISITNUM`；此时 SV 能把访视时间集中呈现。
- 需要评估访视依从性：计划访视是否做了、是否超窗、是否有计划外访视、计划访视为什么没做。
- 需要表达远程/电话访视及其原因（`SVCNTMOD`、`SVEPCHGI`）。

**什么时候不用 SV / 不能用 SV 表达：**

- **计划访视的定义本身**：进 [[TV_试验访视]]。TV 定义“应该有哪些访视、编号是什么、计划第几天”；SV 记录“实际发生了什么、计划的是否发生”。
- **访视内的具体测量**：进 [[LB_实验室检查]]、[[VS_生命体征]]、[[EG_心电图检查]] 等；SV 不装结果值。
- **受试者的试验阶段**：Screen、Treatment、Follow-up 这类时间段进 [[SE_受试者元素]]；访视是“临床接触”，Element 是“时间段”，两者不是一回事。
- **处置事件**：完成、退出、失访进 [[DS_处置]]；虽然它们常发生在某次访视，但 DS 记录事件，SV 记录访视时间与是否发生。

> **零基础提示：`VISITNUM`、`VISIT`、`VISITDY` 分别是什么？**
> - **`VISITNUM`**：访视编号，**数值型**，用来排序，也是各域之间关联访视的键。计划外访视可以用小数编号（如 `4.1`）插在计划访视之间。
> - **`VISIT`**：访视名称，字符型，是 `VISITNUM` 的文字描述（如 `SCREEN`、`DAY 1`、`WEEK 4`）。它不要求每个受试者都填，尤其计划外访视可以只有编号没有名称。
> - **`VISITDY`**：**计划**研究日，来自方案/TV，表示这次访视“本来应该在第几天”。它不随受试者实际来院日期变化；计划外访视不填。
> - **`SVSTDY`/`SVENDY`**：**实际**研究日，由 `SVSTDTC`/`SVENDTC` 减去 DM 的 `RFSTDTC` 得到。把 `SVSTDY` 和 `VISITDY` 一比，就知道受试者来早了还是来晚了。
>
> 注意：`VISITNUM` 在本域的角色是 **Topic**，不是 Timing。SV 的“主题”就是“哪一次访视”，所以用编号做 Topic；时间角色由 `SVSTDTC`/`SVSTDY` 等承担。

---

## 2. 数据集结构

| 项目 | 内容 |
|---|---|
| 所属类别 | Special Purpose（特殊用途域） |
| 数据集文件 | `sv.xpt` |
| 数据集 Label | Subject Visits — Special Purpose, Version 3.4 |
| 结构（one record per …） | **One record per subject per actual visit**（每个受试者的每次实际访视一行）；v3.4 起**计划访视也可建行**，用 `SVPRESP`/`SVOCCUR` 区分实际与计划 |
| Key | `STUDYID, USUBJID, VISITNUM` |
| 是否有 `--SEQ` | **标准表没有 `SVSEQ`**；IG 允许按需增加 `--SEQ` 等 Identifier 变量，但增加后要在 define 中声明 |
| 典型记录量级 | 每人 5～30 条，取决于访视次数和研究时长；长期随访研究、含计划访视行时可能更多 |
| 排序 | 按 `USUBJID, VISITNUM` 排序（数值排序，计划外小数编号自然插入） |
| 变量前缀 | `SV` |

**一句话判断“什么进 SV、什么不进”**：**受试者的一次“临床接触”（有访视编号）进 SV；计划访视的定义进 TV；访视内的测量进各发现类域，试验阶段进 SE。** SV 是“访视时间与发生情况汇总表”，不是“访视结果表”。

SV 不是每个研究都必须提交，但只要研究按访视组织数据、且各域使用了 `VISITNUM`，提交 SV 会极大方便审阅者。v3.4 的 SV 与 TV 形成更完整的“计划 vs 实际”对照：TV 是计划字典，SV 是逐受试者的执行结果（包括未执行）。

---

## 3. 变量逐个说明

按 v3.4 规范表顺序列出全部 **16 个变量**。

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| STUDYID | Study Identifier | Char | Identifier | Req | 研究编号 | 全研究统一的研究标识 |
| DOMAIN | Domain Abbreviation | Char | Identifier | Req | 固定值 `SV` | 本域缩写 |
| USUBJID | Unique Subject Identifier | Char | Identifier | Req | 全研究唯一 | 受试者唯一标识，必须与 DM 一致 |
| VISITNUM | Visit Number | Num | Topic | Req | 数值；计划外可用小数，如 `4.1` | 临床接触编号；数值版 `VISIT`，用于排序和跨域关联 |
| VISIT | Visit Name | Char | Synonym Qualifier | Perm | 如 `SCREEN`、`DAY 1`、`WEEK 4` | 方案定义的访视名称；可与 `VISITNUM`/`VISITDY` 一起使用 |
| SVPRESP | Pre-specified | Char | Variable Qualifier | Exp | C66742（NY） | **计划访视标志**：`Y` 表示该行是方案预先计划的访视，空/`N` 表示计划外访视。用于区分计划行与实际行 |
| SVOCCUR | Occurrence | Char | Record Qualifier | Exp | C66742（NY） | **计划访视是否发生**：`Y` = 实际发生，`N` = 未发生。未发生时用 `SVREASOC` 说明原因，`SVSTDTC`/`SVENDTC` 可空 |
| SVREASOC | Reason for Occur Value | Char | Record Qualifier | Perm | 自由文本，如 `SUBJECT WITHDREW CONSENT` | **未发生原因**：当 `SVOCCUR = N` 时说明计划访视为什么没发生（退出、失访、AE、疫情限制等） |
| SVCNTMOD | Contact Mode | Char | Record Qualifier | Perm | C171445（CNTMODE） | **接触方式**：记录本次访视是面对面、电话、视频还是上门等，用于远程访视 |
| SVEPCHGI | Epi/Pandemic Related Change Indicator | Char | Record Qualifier | Perm | C66742（NY） | **疫情相关变更标志**：`Y` 表示该访视因流行病/疫情（如 COVID-19）而调整（改电话、改期、取消等） |
| VISITDY | Planned Study Day of Visit | Num | Timing | Perm | 整数，可为负 | **计划**研究日，以 DM 的 `RFSTDTC` 为基准；计划外访视不填 |
| SVSTDTC | Start Date/Time of Observation | Char | Timing | Exp | ISO 8601 datetime or interval | 访视实际开始日期时间；未发生的计划访视可为空 |
| SVENDTC | End Date/Time of Observation | Char | Timing | Exp | ISO 8601 datetime or interval | 访视实际结束日期时间；单日访视通常与 `SVSTDTC` 相同 |
| SVSTDY | Study Day of Start of Observation | Num | Timing | Perm | 整数，无 0 | 访视开始的实际研究日，按 `SVSTDTC - RFSTDTC` 计算 |
| SVENDY | Study Day of End of Observation | Num | Timing | Perm | 整数，无 0 | 访视结束的实际研究日，按 `SVENDTC - RFSTDTC` 计算 |
| SVUPDES | Description of Unplanned Visit | Char | Record Qualifier | Perm | 自由文本 | 计划外访视的说明，如 `Evaluation of AE` |

> **本域 v3.4 新增变量**：`SVPRESP`、`SVOCCUR`、`SVREASOC`、`SVCNTMOD`、`SVEPCHGI` 五个。它们共同支撑“实际 + 计划”结构：前三个负责“计划/发生/未发生原因”，后两个负责“远程访视/疫情调整”。同时 `SVUPDES` 的角色由 Synonym Qualifier 改为 **Record Qualifier**。

### 易混变量补充

- **`VISITNUM` 与 `VISIT`**：`VISITNUM` 是数值编号，用于排序和 join；`VISIT` 是文字名称。二者应一一对应（例如 `2` ↔ `DAY 1`），但 `VISIT` 是 Perm，计划外访视可以不填名称。
- **`VISITDY` 与 `SVSTDY`**：前者是**计划**第几天（来自方案/TV），后者是**实际**第几天（由实际日期算）。`VISITDY = 8` 而 `SVSTDY = 7`，说明这次访视比计划早一天。计划外访视 `VISITDY` 必须为空。
- **`SVSTDTC` 与 `SVENDTC`**：多数访视当天开始当天结束，两者相同；如果数据分几天收集（常见于筛选期），两者应不同，反映真实跨天情况。
- **`SVPRESP` 与 `SVOCCUR`**：`SVPRESP` 回答“是不是计划访视”，`SVOCCUR` 回答“计划访视到底发生没有”。计划访视且发生了 → `Y`/`Y`；计划访视未发生 → `Y`/`N`；计划外访视 → `N`（或空）/`Y`。
- **`SVOCCUR` 与 `SVREASOC`**：`SVOCCUR = N` 时必须用 `SVREASOC` 解释原因；`SVOCCUR = Y` 时 `SVREASOC` 应为空。
- **`SVCNTMOD` 与 `SVEPCHGI`**：前者是“怎么接触的”（电话/视频/上门），后者是“是否因疫情改变”。一次电话访视可能两者都填，但不是同义变量。
- **`SVSTDY`/`SVENDY` 与 `--DY` 规则**：以 `RFSTDTC` 为第 1 天，之前为负数，没有 0；日期只有年或年月时不计算。
- **`SVUPDES` 与 `VISIT`**：`SVUPDES` 不是访视名称，而是“为什么这次访视是计划外的”说明；不要用它装访视名，也不要在计划内访视上填它。

**允许增加的变量**：IG 允许向 SV 增加 `--SEQ`、`--GRPID`、`--REFID`、`--SPID` 等 Identifier 变量。增加 Timing 变量要谨慎：

- 如果加 `TAETORD` 和/或 `EPOCH`，其值必须是**访视开始时**的值，不是访视结束时的值。
- `--DTC`/`--DY` 在事件/干预域表示“数据收集日期”，对 SV 来说记录“访视起止是什么时候录入的”通常没有意义。
- `--DUR` 只有在访视持续时间是**直接收集**时才能加。
- `--TPT`、`--TPTNUM`、`--ELTM`、`--TPTREF`、`--RFTDTC` 这些支持时间点的变量不适合 SV，因为 SV 的主题是访视。

---

## 4. 关键派生规则

1. **记录何时创建**：受试者实际发生一次访视，就建一条 SV。判断“是不是一次访视”的实用规则是：**如果这次接触收集的数据进入了任何带 `VISITNUM` 的域，就应把它当作访视，并在 SV 中建记录、分配 `VISITNUM`。**
2. **实际访视与计划访视的识别**：多数情况下，CRF 表单是按计划访视设计的，表单上标了哪个访视，就认为实际访视对应哪个计划访视。v3.4 中用 `SVPRESP = Y` 标识这是一条计划访视；如果它发生了，`SVOCCUR = Y`。
3. **计划访视未发生时的写法**：对方案规定但受试者未完成的访视，保留一行 SV：`SVPRESP = Y`、`SVOCCUR = N`、`SVREASOC` 写原因（如 `SUBJECT WITHDREW CONSENT`、`LOST TO FOLLOW-UP`、`COVID-19 RESTRICTION`）；`SVSTDTC`/`SVENDTC`/`SVSTDY`/`SVENDY` 可空，`VISITDY` 仍按 TV 填计划日。这样“漏访”不必只靠与 TV 对比发现。
4. **计划外访视必须进 SV**：受试者因为 AE、重复化验、临时来院等原因发生计划外接触时，也要建 SV 记录；`VISITNUM` 用小数编号插在相邻计划访视之间（如 `4.1`），`SVPRESP = N`（或空），`SVUPDES` 写原因，`VISITDY` 留空。`VISIT` 可填可不填。
5. **`SVSTDTC`/`SVENDTC` 的推导**：
   - 如果 CRF 直接收集了访视开始/结束日期时间，直接用。
   - 如果没直接收集，就从该访视各评估的日期中推导：通常取该访视所有评估日期的最小值为 `SVSTDTC`、最大值为 `SVENDTC`。
   - 如果该访视只有一个日期，`SVSTDTC` 和 `SVENDTC` 都填这个日期。
   - 未发生的计划访视不推导实际日期，保持为空。
6. **多天访视不要压成一天**：有些访视（尤其 Screening）的数据可能跨几天收集；SV 应反映真实的 `SVSTDTC`/`SVENDTC`。反过来，如果方案把多次物理来院当作一个计划访视，也应合并为一条 SV，并在 define 中说明。
7. **`SVSTDY`/`SVENDY` 计算**：`SVSTDY = SVSTDTC - RFSTDTC`，`SVENDY = SVENDTC - RFSTDTC`；参考日当天为 1，之前为负，没有 0。`SVSTDTC`/`SVENDTC` 或 `RFSTDTC` 不完整时不计算。
8. **`SVCNTMOD` 的填写**：在 CRF 收集了接触方式时填写，取值用 C171445（CNTMODE）的 Submission Value（如 `TELEPHONE`、`VIDEO`、`IN PERSON`）；不要用自由文本。未收集时留空。
9. **`SVEPCHGI` 的填写**：当访视因疫情发生调整（改电话/视频、改期、取消、减少来院）时填 `Y`；没有疫情相关调整时填 `N` 或留空（项目内统一）。它与 `SVCNTMOD`、`SVREASOC` 配合解释疫情期访视变化。
10. **计划 vs 实际的比较**：用 `VISITDY`（计划）与 `SVSTDY`（实际）比较可发现超窗；用 SV 中 `SVPRESP = Y` 的 `VISITNUM` 集合与 TV 的 `VISITNUM` 集合比较：
    - TV 有、SV 无计划行 → **SV 漏建计划行**（v3.4 应保留计划行）；
    - 计划行 `SVOCCUR = N` → **计划访视未发生**；
    - SV 有、TV 没有 → **计划外访视**；
    - 两者都有但 `SVSTDY` 与 `VISITDY` 差距大 → **超窗**。
11. **访视编号规则**：计划访视的 `VISITNUM` 必须与 TV 一致；计划外访视使用不与任何计划编号冲突的小数，不能重复使用某个计划访视的编号来装计划外访视。
12. **同一受试者 `VISITNUM` 唯一性**：每条实际访视应只对应一行；v3.4 的计划行与实际行用 `SVPRESP`/`SVOCCUR` 区分，不应把同一次实际访视拆成两条重复记录。若同一编号真的发生了两次，说明其中一次应改为计划外编号。
13. **`TAETORD`/`EPOCH` 若增加，取访视开始时的值**：一次访视可能跨 Element/Epoch，IG 明确要求取访视**开始时**的值。
14. **部分日期处理**：`SVSTDTC`/`SVENDTC` 允许只有年或年月，**不要擅自补日**；对应研究日留空。
15. **时间顺序**：`SVENDTC` 不能早于 `SVSTDTC`；精度不同时要保证逻辑上不矛盾。

---

## 5. 与其他域的关系

- **与 [[TV_试验访视]]**：TV 是“计划访视字典”，定义每个 Arm 的计划 `VISITNUM`、`VISIT`、`VISITDY` 以及访视开始/结束规则 `TVSTRL`/`TVENRL`；SV 是“实际访视 + 计划访视执行结果”。TV 中出现的 `VISITNUM` 是计划访视的合法值；SV 中 `SVPRESP = Y` 的行应与 TV 对应，`SVOCCUR = N` 表示该计划访视未发生。
- **与 [[DM_人口学]]**：`USUBJID` 必须一致；`SVSTDY`/`SVENDY` 以 DM 的 `RFSTDTC` 为基准；`VISITDY` 也是相对 `RFSTDTC` 的计划日。若 `RFSTDTC` 为空，实际研究日无法计算。
- **与 [[SE_受试者元素]]**：访视与 Element 不是一一对应。一次访视可以跨 Element，一个 Element 也可以包含多次访视。SV 记录接触时间，SE 记录试验阶段；两者可以互相解释，但不能互相替代。若 SV 增加了 `EPOCH`，应取访视开始时的 Epoch。
- **与 [[LB_实验室检查]] / [[VS_生命体征]] / [[EG_心电图检查]] / [[PE_体格检查]] / [[QS_问卷]]**：这些发现类域通常带 `VISITNUM`（可能还有 `VISIT`、`VISITDY`）。SV 汇总这些访视的时间。各域的 `VISITNUM`/`VISIT` 必须与 SV、TV 保持一致。
- **与 [[DS_处置]]**：完成、退出、失访等处置常发生在某次访视，但 DS 记录的是处置事件，SV 记录访视时间与是否发生。计划访视因退出而未发生时，`SVOCCUR = N` 的 `SVREASOC` 应与 DS 的退出原因呼应。
- **与 [[EX_暴露]]**：给药可能发生在某次访视（如 Day 1），但 EX 记录每次给药/暴露，SV 只记录访视时间。
- **与 [[CO_评论]]**：与访视相关的评论可以挂到 SV：`RDOMAIN = "SV"`、`IDVAR = "VISITNUM"`、`IDVARVAL` 为该访视编号；或增加 `VISITNUM` 变量。多种写法选一种并在项目内统一。
- **与 [[SUPP_补充限定]]**：SV 的非标准补充信息可放 SUPP--，用 `IDVAR = "VISITNUM"` 关联。
- **与 [[RELREC_记录关系]]**：通常不需要，因为 `VISITNUM` 已经能跨域关联。
- **与 [[10_版本差异_v3.3与v3.4]]**：SV 的结构扩展见第 8 节。

---

## 6. 完整示例记录

下面演示 `ABC-001-001` 的访视：筛选期跨 5 天、Day 1 按计划、Week 1 比计划早一天、Week 2 按计划、Week 4 计划访视未发生、一次电话形式的计划外访视、以及提前进行的 Follow-up。

| STUDYID | DOMAIN | USUBJID | VISITNUM | VISIT | SVPRESP | SVOCCUR | SVREASOC | SVCNTMOD | SVEPCHGI | VISITDY | SVSTDTC | SVENDTC | SVSTDY | SVENDY | SVUPDES |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| ABC-001 | SV | ABC-001-001 | 1 | SCREEN | Y | Y | | | N | -7 | 2024-02-20 | 2024-02-24 | -10 | -6 | |
| ABC-001 | SV | ABC-001-001 | 2 | DAY 1 | Y | Y | | | N | 1 | 2024-03-01 | 2024-03-01 | 1 | 1 | |
| ABC-001 | SV | ABC-001-001 | 3 | WEEK 1 | Y | Y | | | N | 8 | 2024-03-07 | 2024-03-07 | 7 | 7 | |
| ABC-001 | SV | ABC-001-001 | 4 | WEEK 2 | Y | Y | | | N | 15 | 2024-03-15 | 2024-03-15 | 15 | 15 | |
| ABC-001 | SV | ABC-001-001 | 5 | WEEK 4 | Y | N | SUBJECT WITHDREW CONSENT | | N | 29 | | | | | |
| ABC-001 | SV | ABC-001-001 | 4.1 | | N | Y | | TELEPHONE | Y | | 2024-03-18 | 2024-03-18 | 18 | 18 | Evaluation of AE |
| ABC-001 | SV | ABC-001-001 | 8 | FOLLOW-UP | Y | Y | | | N | 71 | 2024-03-25 | 2024-03-25 | 25 | 25 | |

**这个例子在演示什么**：

- 行 1：筛选访视的数据跨 5 天收集，`SVSTDTC` 与 `SVENDTC` 不同；`VISITDY = -7` 是计划日，`SVSTDY = -10` 是实际开始日。
- 行 2：Day 1 当天开始、当天结束，`SVPRESP = Y`、`SVOCCUR = Y`。
- 行 3：Week 1 计划第 8 天，实际第 7 天来院，早一天。
- 行 4：Week 2 按计划完成。
- 行 5：**计划了 Week 4 但受试者退出**：`SVPRESP = Y`、`SVOCCUR = N`、`SVREASOC` 说明“撤回知情”，实际日期和研究日留空——这就是 v3.4“计划行”的写法，漏访在 SV 内直接可见。
- 行 6：计划外访视，`VISITNUM = 4.1`、`SVPRESP = N`、`SVOCCUR = Y`；因疫情改用电话接触（`SVCNTMOD = TELEPHONE`、`SVEPCHGI = Y`），`VISITDY` 为空，`SVUPDES` 说明“Evaluation of AE”。
- 行 7：Follow-up 计划第 71 天，实际第 25 天，明显提前。

---

## 7. 常见错误与 Pinnacle 21 常报问题

1. **`VISITNUM` 为空**：SV 的 Topic 是 `VISITNUM`，实际访视必须有编号；空编号无法排序、无法与 TV 对比。
2. **`VISITNUM` 重复**：同一受试者出现两条 `VISITNUM = 3`。每次实际访视只能有一个编号；重复通常是计划外访视没改编号，或数据重复。
3. **计划外访视没有编号**：只在 `SVUPDES` 写了原因，却没有给 `VISITNUM`；应分配一个不与计划编号冲突的小数编号。
4. **计划外访视填了 `VISITDY`**：`VISITDY` 只表示计划日，计划外访视不应填写。
5. **`VISIT` 与 `VISITNUM` 不匹配**：`VISITNUM = 2` 却写 `VISIT = "WEEK 4"`，或与 TV 中同一编号的名称不同。
6. **`SVSTDTC` 为空**：实际发生的访视没有开始日期；`SVSTDTC` 是 Exp，通常应有值。注意：未发生的计划访视（`SVOCCUR = N`）可以为空，这是 v3.4 的正常情形。
7. **`SVENDTC` 早于 `SVSTDTC`**：结束时间早于开始时间，常见于日期时间格式混用或录入错误。
8. **多天访视被压成一天**：筛选数据实际跨 5 天，却把 `SVSTDTC`/`SVENDTC` 都填成同一天。
9. **`SVSTDY`/`SVENDY` 算错**：参考日当天写成 0（应为 1）；锚点不是 `RFSTDTC`；或日期改了但研究日没重算。
10. **部分日期被补全**：只有 `2024-02`，却写成 `2024-02-01`，再据此算研究日。
11. **非 ISO 8601 日期**：`2024/02/20`、`20-FEB-2024`；应使用 `YYYY-MM-DD` 或带时间的 ISO 格式。
12. **有访视数据但没有 SV 记录**：LB/VS/EG 里有 `VISITNUM = 3` 的记录，SV 却没有第 3 次访视。
13. **`SVUPDES` 用在计划内访视上**：计划访视不应填 `SVUPDES`；它只用于计划外访视。
14. **`USUBJID` 与其他域不一致**：SV 的受试者编号在 DM 找不到，或与 LB/VS 的不同。
15. **擅自增加 `SVSEQ` 但不声明**：SV 标准表没有 `SVSEQ`；如果加了 `--SEQ`，必须在 define 中声明。
16. **加了 `EPOCH` 但填了访视结束时的值**：IG 要求取访视开始时的值。
17. **`VISITNUM` 用了字符/带前导零**：`VISITNUM` 是 Num，应写 `4.1` 而不是 `"04.1"`。
18. **（v3.4）计划访视漏建行**：方案有 Week 4，但 SV 里既没有实际行也没有 `SVOCCUR = N` 的计划行；v3.4 应保留计划行，让“未发生”可见。
19. **（v3.4）`SVOCCUR = N` 却仍填实际日期**：未发生的访视不应有 `SVSTDTC`/`SVENDTC`/`SVSTDY`/`SVENDY`。
20. **（v3.4）`SVOCCUR = N` 但 `SVREASOC` 为空**：未发生却没有原因，审阅者无法判断是漏填还是真没做。
21. **（v3.4）`SVPRESP` 与 TV 矛盾**：`SVPRESP = Y` 的 `VISITNUM` 在 TV 中不存在，或 TV 有的计划访视在 SV 中没有对应计划行。
22. **（v3.4）`SVCNTMOD` 用自由文本**：写成 `phone call`、`telephone visit`，而不是 C171445 的 Submission Value；P21 会报“value not found in codelist”。
23. **（v3.4）`SVEPCHGI` 滥用**：把任何访视改期都标 `Y`，却没有疫情相关原因；`SVEPCHGI` 只表示疫情/流行病相关变更。

---

## 8. v3.4 与 v3.3 差异（对照）

**v3.4 基线**：SV 在 SDTMIG v3.4（对应 SDTM v2.0）中**同时包含每个受试者的实际访视与计划访视**，结构为 one record per subject per actual visit（计划访视可额外建行），Key 为 `STUDYID, USUBJID, VISITNUM`，共 16 个变量。计划访视用 `SVPRESP` 标识、用 `SVOCCUR` 表示是否发生、用 `SVREASOC` 说明未发生原因；远程/疫情相关变化用 `SVCNTMOD`、`SVEPCHGI` 表达。

| 变化 | v3.3 | v3.4 | 影响 |
|---|---|---|---|
| 新增变量 | — | `SVPRESP`、`SVOCCUR`、`SVREASOC`、`SVCNTMOD`、`SVEPCHGI` | 支持“实际 + 计划”访视、远程访视、疫情变更 |
| 结构 | 只含实际访视；漏访只能靠与 TV 对比发现 | 实际访视与计划访视均可建行 | 漏访可在 SV 内用 `SVOCCUR = N` + `SVREASOC` 直接表达 |
| 角色 | `SVUPDES` = Synonym Qualifier | `SVUPDES` = Record Qualifier | define 中 Role 需更新 |
| 变量数 | 11 | 16 | spec 需补齐 5 个变量 |
| CT | — | `SVPRESP`/`SVOCCUR`/`SVEPCHGI` 用 C66742（NY）；`SVCNTMOD` 用 C171445（CNTMODE） | 需更新 CT 版本 |
| 数据集版本 | Version 3.2（v3.3 教程沿用的标签） | Version 3.4 | define 中版本声明改为 3.4 |

**从 3.3 升级到 3.4 的动作**：

1. 变量表补 `SVPRESP`、`SVOCCUR`、`SVREASOC`、`SVCNTMOD`、`SVEPCHGI`，并按 v3.4 顺序排列；
2. 把 `SVUPDES` 的 Role 改为 Record Qualifier；
3. 对每个计划访视决定是否保留计划行：建议保留，用 `SVOCCUR` 表示是否发生；
4. 把原先塞进 `SVUPDES` 的“电话访视”“疫情改期”信息迁到 `SVCNTMOD`/`SVEPCHGI`；
5. 更新 define 中 SV 的版本、变量与 CT 声明，并复核 `SVPRESP`/`SVOCCUR` 与 TV 的一致性。

版本总表见 [[10_版本差异_v3.3与v3.4]]；计划访视定义见 [[TV_试验访视]]。

---

## 相关笔记

- [[00_SDTM教程总索引]]
- [[03_域的分类与数据集结构]]
- [[04_变量角色与Core属性]]
- [[05_变量命名与派生规则]]
- [[06_日期时间与ISO8601]]
- [[07_受控术语与编码]]
- [[TV_试验访视]]
- [[DM_人口学]]
- [[SE_受试者元素]]
- [[LB_实验室检查]]
- [[VS_生命体征]]
- [[EG_心电图检查]]
- [[DS_处置]]
- [[EX_暴露]]
- [[CO_评论]]
- [[SUPP_补充限定]]
- [[RELREC_记录关系]]
- [[09_DefineXML与Pinnacle21]]
- [[10_版本差异_v3.3与v3.4]]
