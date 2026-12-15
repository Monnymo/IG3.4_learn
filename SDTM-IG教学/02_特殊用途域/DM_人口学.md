---
title: DM 人口学（Demographics）
tags:
  - SDTM
  - SDTMIG34
  - 特殊用途域
  - DM
category: 特殊用途域
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
related:
  - "[[00_SDTM教程总索引]]"
  - "[[SE_受试者元素]]"
  - "[[SV_受试者访视]]"
  - "[[TA_试验臂]]"
  - "[[SUPP_补充限定]]"
  - "[[AG_操作剂]]"
created: 2026-12-06
updated: 2026-12-15
---

# DM 人口学（Demographics）

> [!summary] 30 秒看懂 DM
> - DM 就是每个受试者的**“户口本”**：**一个人一行**，记他是谁、哪个中心的、性别年龄种族、分到哪个组、什么时候开始和结束。
> - 其他所有域（AE、LB、EX……）里出现的受试者，**都必须能在 DM 里找到**。所以 DM 是所有受试者数据的“根”。
> - 学 DM 只要攻克 **3 个难点**：① 四对参考日期（第 4 节）；② 分组变量 ARM / ACTARM / ARMNRS（第 5 节）；③ 种族 RACE（第 6 节）。其余变量基本是“照 CRF 填”。
>
> 原文位置：SDTMIG v3.4 PDF **第 62–79 页**（Section 5.2）。页码速查见文末。

分类：特殊用途域 ｜ 总索引：[[00_SDTM教程总索引]] ｜ 相关：[[SE_受试者元素]]、[[SV_受试者访视]]、[[TA_试验臂]]、[[SUPP_补充限定]]、[[RELREC_记录关系]]

---

## 1. DM 放什么、不放什么

**放进 DM 的东西，满足一个条件：这个人“只有一个值”、不随访视变化。**

| ✅ 放 DM | ❌ 不放 DM，应该放哪 |
|---|---|
| 受试者编号、中心、国家 | 每次访视测的体重、血压 → [[VS_生命体征]] |
| 性别、年龄、种族、族裔、出生日期 | 吸烟史、教育程度等其他个人特征 → [[SC_受试者特征]] |
| 计划组 / 实际组 | 发生的事件、用药 → AE、CM 等域 |
| 知情同意日、首次/末次给药日、死亡日 | ITT、SAFETY 等**分析人群标志** → ADaM 的 ADSL（IG 明确禁止放进 SDTM，Assumption 5） |
| | 研究者写的自由文本评论 → [[CO_评论]] |

**谁要有 DM 记录？** 所有提交了数据的受试者都要有，包括**筛选失败、没随机、随机了但没用药**的人。他们很多变量是空的，而“为什么空”本身就是要交代的信息（见第 5 节）。

> [!note] 为什么 DM 和别的域长得不一样？
> 别的域是“**一次观测一行**”（一次给药、一个 AE、一个化验结果），所以有 `--SEQ`、`--TESTCD`，变量带域前缀（`AETERM`、`LBTESTCD`）。
> DM 是“**一个人一行**”，所以：**没有 `DMSEQ`**；变量基本**不带 DM 前缀**（是 `AGE`、`SEX`，不是 `DMAGE`），只有 `DMDTC`、`DMDY` 两个例外。

---

## 2. 数据集长什么样

| 项目 | 内容 |
|---|---|
| 文件名 | `dm.xpt` |
| 结构 | **One record per subject**（每个受试者一行） |
| Key | `STUDYID` + `USUBJID` |
| 行数 | = 提交了数据的受试者总数（含筛败），一个不能多、一个不能少 |
| 标准变量数 | **32 个**（另有 4 个允许追加的变量，见 3.6） |

先看一行长什么样（只列部分变量）：

| USUBJID | SITEID | AGE | AGEU | SEX | RACE | ARMCD | ARM | ACTARMCD | ACTARM | RFSTDTC | COUNTRY |
|---|---|---|---|---|---|---|---|---|---|---|---|
| ABC-001-001 | 001 | 57 | YEARS | M | WHITE | A | Drug A | A | Drug A | 2024-03-01 | CHN |

读法：“001 中心的 57 岁男性白人，计划分到 Drug A 组，实际也用的 Drug A，2024-03-01 首次用药，中心在中国。”

---

## 3. 32 个变量：分 6 组记

32 个变量看起来多，按“回答什么问题”分成 6 组就好记了：

| 组 | 回答的问题 | 变量数 |
|---|---|---|
| 3.1 身份 | 这是谁？ | 4 |
| 3.2 参考日期 | 什么时候开始、结束？ | 10 |
| 3.3 中心与研究者 | 在哪看的？ | 3 |
| 3.4 个人属性 + 国家 | 什么样的人？在哪个国家？ | 8 |
| 3.5 分组 | 分到哪组？实际用了什么？ | 6 |
| 3.6 收集时间 | 人口学资料什么时候收的？ | 2 |

> 表里 **Core** 的意思：`Req` = 必须有值；`Exp` = 列必须有，可以为空；`Perm` = 用到才加。详见 [[04_变量角色与Core属性]]。

### 3.1 身份：这是谁？

| 变量 | 中文 | Core | 怎么填 |
|---|---|---|---|
| STUDYID | 研究编号 | Req | 全研究统一，所有域一致 |
| DOMAIN | 域缩写 | Req | 固定填 `DM` |
| USUBJID | 全局唯一受试者号 | Req | 常用 `STUDYID-SITEID-SUBJID` 拼成，所有域必须用同一个 |
| SUBJID | 研究内受试者号 | Req | 一般就是 CRF 上写的受试者号 |

**USUBJID 和 SUBJID 的区别**：`SUBJID` 是“本研究里的编号”，`USUBJID` 是“跨所有研究的身份证号”。同一个人参加了同一药物的两个研究，`USUBJID` 能把他认出来。

> [!warning] 换中心怎么办？
> IG（Assumption 2）只规定一条硬线：**一个人只能有 1 条 DM 记录**。USUBJID / SUBJID / SITEID 具体怎么填由申办方决定，额外信息（比如原中心）可以放 SUPPDM。

### 3.2 参考日期：什么时候开始、结束？

这 10 个变量是 DM 最容易混的，**第 4 节专门用时间轴讲**。这里先列清单：

| 变量 | 中文 | Core | 一句话 |
|---|---|---|---|
| RFSTDTC | 参考开始日期 | Exp | 研究日 `--DY` 的“第 1 天”。通常 = 首次给药 |
| RFENDTC | 参考结束日期 | Exp | 通常 = 末次给药 / 结束试验。随机受试者必填 |
| RFXSTDTC | 首次研究治疗日期 | Exp | **固定** = 最早的 `EXSTDTC` |
| RFXENDTC | 末次研究治疗日期 | Exp | **固定** = 最晚的 `EXENDTC`（没有就用最晚的 `EXSTDTC`） |
| RFCSTDTC | 首次激发剂给药日期 | Perm | 只有激发试验用，= 最早的 `AGSTDTC` |
| RFCENDTC | 末次激发剂给药日期 | Perm | 只有激发试验用，= 最晚的 `AGENDTC` |
| RFICDTC | 知情同意日期 | Exp | 多次知情取**第一次**，要和 DS 里的知情同意记录一致 |
| RFPENDTC | 参与结束日期 | Exp | 锁库时该受试者**任意一条记录的最晚日期** |
| DTHDTC | 死亡日期 | Exp | 死亡受试者填 |
| DTHFL | 死亡标志 | Exp | 死了填 `Y`，否则空。**死亡日期不知道也要填 `Y`** |

> 这 10 个虽然都是日期，但角色是 **Record Qualifier，不是 Timing**（Assumption 7）。DM 里真正的 Timing 变量只有 `DMDTC`、`DMDY`。

### 3.3 中心与研究者：在哪看的？

| 变量 | 中文 | Core | 怎么填 |
|---|---|---|---|
| SITEID | 中心编号 | Req | **必须有值**，单中心研究也要给一个号 |
| INVID | 研究者编号 | Perm | 和 SITEID 不是一回事时才需要 |
| INVNAM | 研究者姓名 | Perm | 中心研究者名字 |

### 3.4 个人属性 + 国家：什么样的人？在哪个国家？

| 变量 | 中文 | Core | 怎么填 | 易错点 |
|---|---|---|---|---|
| BRTHDTC | 出生日期 | Perm | ISO 8601 | 涉及隐私，按法规决定收不收 |
| AGE | 年龄 | Exp | 数字（Num 型） | 可由 `BRTHDTC` 和 `RFSTDTC` 推算，也可直接用 CRF 收集的年龄 |
| AGEU | 年龄单位 | Exp | 一般 `YEARS` | 不是 `YEAR`；AGE 有值时 AGEU 不能空 |
| SEX | 性别 | **Req** | `M` / `F` / `U` / `UNDIFFERENTIATED` | 不能写 `Male`、`男` |
| RACE | 种族 | Exp | 受控术语 `(RACE)` | 多选、其他、拒答怎么填 → **第 6 节** |
| ETHNIC | 族裔 | Perm | `HISPANIC OR LATINO` / `NOT HISPANIC OR LATINO` / `NOT REPORTED` / `UNKNOWN` | 和 RACE 是两个独立问题，别混 |
| COUNTRY | 国家 | **Req** | 一般用 ISO 3166-1 三字母：`CHN`、`USA`、`JPN` | 不是 `CN`、`US`。监管机构另有要求时从其要求 |

> COUNTRY 记的是**研究中心所在的国家**，不是受试者国籍。

### 3.5 分组：分到哪组？实际用了什么？

| 变量 | 中文 | Core | 怎么填 |
|---|---|---|---|
| ARMCD | 计划组代码 | Exp | 来自 [[TA_试验臂]] 的 `ARMCD`，≤20 字符 |
| ARM | 计划组名称 | Exp | 来自 TA 的 `ARM`，和 ARMCD 一一对应 |
| ACTARMCD | 实际组代码 | Exp | 也来自 TA 的 `ARMCD` |
| ACTARM | 实际组名称 | Exp | 也来自 TA 的 `ARM` |
| ARMNRS | 组变量为空的原因 | Exp | 受控术语 `(ARMNULRS)` |
| ACTARMUD | 计划外实际治疗描述 | Exp | 自由文本 |

这 6 个变量怎么配合，**第 5 节用 6 种受试者讲**。

### 3.6 收集时间 + 允许追加的变量

| 变量 | 中文 | Core | 怎么填 |
|---|---|---|---|
| DMDTC | 人口学资料收集日期 | Perm | ISO 8601 |
| DMDY | 收集日的研究日 | Perm | 用 `DMDTC` 和 `RFSTDTC` 算（算法见第 4 节末尾） |

**DM 只允许额外追加 4 个变量**（Assumption 8）：`VISITNUM`、`VISIT`、`VISITDY`、`DMXFN`（外部文件名，比如患者叙述）。
除此之外的任何信息，**一律放 SUPPDM**，不能自己往 DM 里加列。

---

## 4. 难点一：四对参考日期

先看一个普通受试者的时间线：

```
 签知情同意     首次用药                        末次用药        最后一次随访
     │            │                               │               │
─────●────────────●───────────────────────────────●───────────────●──────▶ 时间
     │            │                               │               │
  RFICDTC      RFXSTDTC ─────────────────────── RFXENDTC        RFPENDTC
               RFSTDTC  ─────────────────────── RFENDTC
                (通常和上一行一样，但申办方可以自己定义)
```

四对日期各管一段：

| 这一对 | 管哪一段 | 能不能自定义 | 记法 |
|---|---|---|---|
| `RFICDTC` ~ `RFPENDTC` | 从签知情到最后一次参与，**整个参与期** | 不能 | 最长的一段 |
| `RFXSTDTC` ~ `RFXENDTC` | 首次到末次**研究用药** | **不能**，永远从 EX 取 | X = eXposure（暴露） |
| `RFSTDTC` ~ `RFENDTC` | **研究参考期**，用来算研究日 | **能**，申办方定义 | 通常 = 用药期 |
| `RFCSTDTC` ~ `RFCENDTC` | 首次到末次**激发剂**给药 | 不能，从 [[AG_操作剂]] 取 | C = Challenge，只有激发试验用 |

**为什么有了 RFSTDTC 还要 RFXSTDTC？**
RFSTDTC 可以自定义。比如有洗脱期的研究，可能把**入组日**定为 RFSTDTC，研究日就从入组日算起。这时 RFSTDTC ≠ 首次给药。RFXSTDTC 不许自定义，保证审评人员**永远能找到真实的用药区间**（Assumption 10b）。

**什么时候这些日期是空的？**

| 受试者 | RFSTDTC / RFENDTC | RFXSTDTC / RFXENDTC | RFICDTC / RFPENDTC |
|---|---|---|---|
| 正常用药 | 有 | 有 | 有 |
| 筛选失败 | 空 | 空 | **有** |
| 入组未分组 / 随机未用药 | 空（Assumption 9） | 空 | **有** |

> 一句话：**没用过药的人，跟“用药”有关的日期都是空的；但签过知情，所以知情和参与结束日期一定有。**

**激发试验是什么？** 先故意给受试者一种激发剂（比如过敏原、病原体）诱发病情，再看研究药能不能治或预防。激发剂记在 [[AG_操作剂]] 域：`RFCSTDTC` = 最早的 `AGSTDTC`，`RFCENDTC` = 最晚的 `AGENDTC`（原文第 63 页）。普通研究这两个变量不用加。

**研究日 `--DY` 怎么算**（DMDY 同理），以 `RFSTDTC` 为第 1 天，**没有第 0 天**：

- 日期 ≥ RFSTDTC：`DY = 日期 − RFSTDTC + 1`
- 日期 < RFSTDTC：`DY = 日期 − RFSTDTC`

例：RFSTDTC = 2024-03-01。DMDTC = 2024-03-01 → `DMDY = 1`；DMDTC = 2024-02-28 → `DMDY = -2`。详见 [[06_日期时间与ISO8601]]。

---

## 5. 难点二：分组变量 ARM / ACTARM / ARMNRS

**先理解两个概念：**

- **ARM（计划组）** = 随机时**分到**哪组，好比“录取通知书上写的专业”。
- **ACTARM（实际组）** = 实际**用了**哪组的治疗，好比“实际读的专业”。
- **ARMNRS** = 只回答一个问题：**“为什么有组变量是空的？”** 两组都有值，就不填。

### 6 种受试者，一张表看懂

| # | 情况 | ARMCD / ARM | ACTARMCD / ACTARM | ARMNRS | ACTARMUD |
|---|---|---|---|---|---|
| ① | 分到 A，用了 A | A / Drug A | A / Drug A | 空 | 空 |
| ② | 分到 A，实际用了 B（发错药） | A / Drug A | B / Drug B | **空** ⚠️ | 空 |
| ③ | 筛选失败 | 空 | 空 | `SCREEN FAILURE` | 空 |
| ④ | 入组了但没分组（比如导入期退出） | 空 | 空 | `NOT ASSIGNED` | 空 |
| ⑤ | 分到 A，但一次药都没用 | A / Drug A | 空 | `ASSIGNED, NOT TREATED` | 空 |
| ⑥ | 分到 A，实际用的治疗不属于任何计划组 | A / Drug A | 空 | `UNPLANNED TREATMENT` | **必须写**，如 `Drug C 50 mg` |

⚠️ **第 ② 种最容易错**：很多人觉得“和计划不一样，应该写个原因”。但 IG 规定，ARMCD 和 ACTARMCD **都有值时 ARMNRS 不能填**。两个值不一样，本身就说明了情况。

### 背成 4 条规则（Assumption 4a）

1. `ARMCD` 空 → `ARM` 也空，**`ARMNRS` 必须填**原因。
2. `ACTARMCD` 空 → `ACTARM` 也空，**`ARMNRS` 必须填**原因。两个都空时，一个原因同时解释两者。
3. `ARMCD` 和 `ACTARMCD` **都有值** → `ARMNRS` **必须空**。
4. `ARMNRS = UNPLANNED TREATMENT` → **`ACTARMUD` 必须填**实际治疗描述。

另外：ARM / ACTARM 的值**必须来自 TA 数据集**，代码和名称的一一对应关系也要和 TA 完全一致（大小写、空格都要一样）。唯一例外是“多阶段分组”的研究（比如双盲期后再分开放期），没走完所有阶段的人可以用截短的代码（原文 Example 3，第 69 页）。

---

## 6. 难点三：种族 RACE

### 先搞懂为什么麻烦

1. DM 一个人一行，**RACE 只能填一个值**。
2. 这个值要用受控术语 `(RACE)`，标准类别主要是：
   `AMERICAN INDIAN OR ALASKA NATIVE`、`ASIAN`、`BLACK OR AFRICAN AMERICAN`、`NATIVE HAWAIIAN OR OTHER PACIFIC ISLANDER`、`WHITE`，外加 `NOT REPORTED`、`UNKNOWN`。
3. 但 CRF 上会遇到：**勾了多个**、**勾了“其他”并写了说明**、**拒答**。DM 那一格放不下。

**解决办法：DM 里填一个“标准值”或“占位词”，详细内容放到 SUPPDM（DM 的“附加备注表”）。**

### 5 个人，5 种情况

| 受试者 | CRF 上的情况 | DM.RACE | SUPPDM（QNAM = QVAL） | 原文依据 |
|---|---|---|---|---|
| 张三 | 只勾了 Asian | `ASIAN` | 不需要 | — |
| 李四 | 勾 Other，写了 “Brazilian” | `OTHER` | `RACEOTH` = BRAZILIAN | Example 7（第 78–79 页） |
| 王五 | 勾 Other，写了 “Japanese”（能归类） | 申办方决定映射时填 `ASIAN`；不映射就填 `OTHER` | 原文可存一条 | Assumption 6 + 4.2.7.1 |
| 赵六 | 同时勾了 Asian 和 White | `MULTIPLE` | `RACE1` = ASIAN；`RACE2` = WHITE | Assumption 6 + 4.2.8.3 |
| 钱七 | 不知道 / 拒绝回答 | `UNKNOWN` | 收集了原因时：`RACEREAS` = 原因 | Example 7 |

**补充两条：**

- **多选但 CRF 让他指定了“主要种族”**：DM.RACE 填主要种族，其他种族放 SUPPDM（Assumption 6）。
- **CRF 收集了更细的种族**（比如 Asian 下面再选 Japanese、Chinese）：DM.RACE 填大类，细分值放 SUPPDM，QNAM 用 `CRACEn`（Collected Race n）。CDISC 有一张 **Racec-Ethnicc 对照表**，规定细分种族归哪个大类（Assumption 6a；Example 4–6，第 70–78 页）。

### 判断顺序

```
勾了几个？
├─ 多个 → 指定了主要种族吗？
│         ├─ 是 → RACE = 主要种族，其余放 SUPPDM
│         └─ 否 → RACE = MULTIPLE，每个都放 SUPPDM（RACE1、RACE2…）
└─ 一个 → 是什么？
          ├─ 标准类别 → 直接填
          ├─ 不知道 / 拒答 → RACE = UNKNOWN（原因可放 RACEREAS）
          └─ Other + 手写内容
                ├─ 能归到标准类别，且申办方决定映射 → RACE = 归类后的值
                └─ 归不了，或决定不映射 → RACE = OTHER，原文放 RACEOTH
```

> [!tip] 一句话记住
> **DM 里只放“标准值”或“占位词”（MULTIPLE / OTHER / UNKNOWN），具体内容都放 SUPPDM。** 而且 SUPPDM 里的种族值也要用同一套 `(RACE)` 受控术语，这样不管数据在列里还是行里，汇总口径都一致（Assumption 6）。

> [!warning] P21 会报 Warning，属正常
> `OTHER` 和 `MULTIPLE` 是 IG 规定的写法，但**不在** `(RACE)` 受控术语表里（这张表是不可扩展的）。所以 Pinnacle 21 会报 **CT2002**（值不在代码表中）。这是 IG 和受控术语之间的已知矛盾，在 Reviewer's Guide 里解释一下即可。

---

## 7. 完整示例：6 个受试者

为了好读，只列关键变量。其余变量（STUDYID、DOMAIN、SUBJID、AGEU、COUNTRY 等）省略。

**dm.xpt**

| USUBJID | RFICDTC | RFSTDTC | RFXSTDTC | RFXENDTC | SEX | RACE | ARMCD | ACTARMCD | ARMNRS | ACTARMUD |
|---|---|---|---|---|---|---|---|---|---|---|
| ABC-001-001 | 2024-02-20 | 2024-03-01 | 2024-03-01 | 2024-05-30 | M | WHITE | A | A | | |
| ABC-001-002 | 2024-02-22 | 2024-03-05 | 2024-03-05 | 2024-05-28 | F | ASIAN | A | B | | |
| ABC-001-003 | 2024-02-25 | | | | M | BLACK OR AFRICAN AMERICAN | | | SCREEN FAILURE | |
| ABC-001-004 | 2024-02-26 | | | | F | OTHER | A | | ASSIGNED, NOT TREATED | |
| ABC-001-005 | 2024-03-01 | 2024-03-10 | 2024-03-10 | 2024-05-01 | M | MULTIPLE | B | B | | |
| ABC-001-006 | 2024-03-02 | 2024-03-12 | 2024-03-12 | 2024-04-11 | F | UNKNOWN | A | | UNPLANNED TREATMENT | Drug C 50 mg PO QD |

**逐行解读：**

- **001**：最标准的情况。分到 A、用了 A，ARMNRS 空。
- **002**：分到 A，实际用了 B。两个组变量都有值，所以 **ARMNRS 不填**（第 5 节 ②）。
- **003**：筛选失败。组变量全空，ARMNRS = SCREEN FAILURE；用药相关日期全空，但签过知情，所以 RFICDTC 有值。
- **004**：随机到 A 但没用药，ACTARMCD 空，ARMNRS = ASSIGNED, NOT TREATED；种族勾了“其他”，所以 RACE = OTHER。
- **005**：种族多选，RACE = MULTIPLE。
- **006**：分到 A，实际用了计划外的 Drug C，ARMNRS = UNPLANNED TREATMENT，ACTARMUD 写明实际治疗；种族不知道，RACE = UNKNOWN。

**suppdm.xpt**（对应上面的 RACE）

| RDOMAIN | USUBJID | IDVAR | IDVARVAL | QNAM | QLABEL | QVAL | QORIG |
|---|---|---|---|---|---|---|---|
| DM | ABC-001-004 | | | RACEOTH | Race, Other | BRAZILIAN | CRF |
| DM | ABC-001-005 | | | RACE1 | Race 1 | ASIAN | CRF |
| DM | ABC-001-005 | | | RACE2 | Race 2 | WHITE | CRF |
| DM | ABC-001-006 | | | RACEREAS | Race, Reason Details | REFUGEE - DO NOT KNOW MY RACE | CRF |

> **为什么 IDVAR / IDVARVAL 是空的？** 这两列用来指出“备注挂在父域哪一条记录上”。DM 一个人只有一行，知道 USUBJID 就能定位，所以留空。详见 [[SUPP_补充限定]]。

---

## 8. 和其他域的关系

| 相关域 | 怎么关联 |
|---|---|
| **所有域** | 所有域的 `USUBJID` 都必须能在 DM 找到 |
| [[TA_试验臂]] | ARMCD / ARM / ACTARMCD / ACTARM 的取值必须来自 TA |
| [[SE_受试者元素]] | SE 记录受试者实际走过的阶段，**ACTARMCD 由 SE 决定**；RFXSTDTC 应等于第一个治疗阶段的 SESTDTC |
| [[EX_暴露]] | RFXSTDTC = 最早 EXSTDTC；RFXENDTC = 最晚 EXENDTC |
| [[AG_操作剂]] | 激发试验中，RFCSTDTC / RFCENDTC 由激发剂的 AGSTDTC / AGENDTC 得出 |
| [[DS_处置]] | RFICDTC 要和 DS 的知情同意记录一致；死亡信息要和 DS、[[DD_死亡详情]] 一致 |
| [[SV_受试者访视]] | 访视记录在 SV；DM 只提供受试者级的参考时间 |
| [[SUPP_补充限定]] | 多选种族、其他种族、DM 放不下的额外信息都放 SUPPDM |
| [[SC_受试者特征]] | DM 没有标准变量的个人特征（吸烟史、教育程度等）放 SC |
| [[CO_评论]] | 关于受试者的自由文本评论放 CO |

---

## 9. 常见错误清单（按类别）

**身份类**
1. DM 里同一个 `USUBJID` 出现两行（常见于换中心）。
2. AE、LB 等域里有 DM 找不到的 `USUBJID`（常见于漏交筛败者）。
3. `SITEID` 为空（它是 Req）。

**日期类**
4. 日期不是 ISO 8601，比如 `2024/03/01`、`01MAR2024`；或者把不完整的日期硬补成完整日期。
5. 有用药数据的受试者，`RFSTDTC` 却是空的，导致全库 `--DY` 算不出来。
6. `DMDY` 出现 0（研究日没有第 0 天）。
7. 死亡但日期未知时，`DTHFL` 没填 `Y`。

**分组类**
8. `ARMCD` 空了，`ARMNRS` 也空着。
9. `ARMCD` 和 `ACTARMCD` 都有值，却填了 `ARMNRS`。
10. `ARMNRS = UNPLANNED TREATMENT`，但 `ACTARMUD` 空着。
11. `ARMCD` / `ARM` 在 TA 里找不到，或者大小写、空格和 TA 对不上。

**受控术语类**
12. `SEX` 写成 `Male` / `Female`（应为 `M` / `F`）。
13. `COUNTRY` 用两字母 `CN` / `US`（一般应为 `CHN` / `USA`）。
14. `AGEU` 写成 `YEAR`（应为 `YEARS`），或者 AGE 有值、AGEU 空着。
15. 多选种族直接把多个值塞进 `RACE`（应填 `MULTIPLE` + SUPPDM）；SUPPDM 里的种族没用 `(RACE)` 受控术语。

**结构类**
16. 在 DM 里放了 `ITTFL`、`SAFFL` 等人群标志（应放 ADaM ADSL）。
17. 在 DM 里自己加了列（除 VISITNUM / VISIT / VISITDY / DMXFN 外，都应放 SUPPDM）。

> 关于 RACE = OTHER / MULTIPLE 触发的 P21 **CT2002 Warning**：这是 IG 和受控术语的已知矛盾，不算你做错，在 Reviewer's Guide 里说明即可。

---

## 10. v3.4 与 v3.3 的差异

| 变化 | v3.3 | v3.4 |
|---|---|---|
| 新增变量 | — | `RFCSTDTC`、`RFCENDTC`（激发剂参考期，Perm） |
| 标准变量数 | 30 | 32 |
| 结构 / Key | 一人一行 | 不变 |

**升级动作**：激发试验在 `RFXENDTC` 后面加上这两列，用 AG 域的激发剂给药记录推算；普通研究不用加。Define-XML 声明 SDTMIG 3.4 / SDTM 2.0，并复核 SEX、RACE、ETHNIC、ARMNULRS 等受控术语的版本。项目级差异见 [[10_版本差异_v3.3与v3.4]]。

---

## 11. 原文页码速查（SDTMIG_v3.4.pdf）

| 内容 | 页码 |
|---|---|
| DM 变量规范表（Specification） | 62–64 |
| DM Assumptions 1–4（中心、USUBJID、出生日期、分组规则） | 65 |
| Assumptions 5–10（人群标志、**种族**、日期角色、追加变量、RFSTDTC、四对参考期） | 66–67 |
| Example 1（完整 DM，含筛败） | 68 |
| Example 2（分组 + SE 对照） | 68–69 |
| Example 3（多阶段分组） | 69 |
| Example 4–6（细分种族 CRACEn） | 70–78 |
| Example 7（OTHER / UNKNOWN 种族） | 78–79 |
| 4.2.7.1 “Other, specify” 的通用处理 | 31–32 |
| 4.2.8.3 多值（MULTIPLE）的通用处理 | 35 |

---

## 12. 自测题

> [!question]- 题 1：受试者随机到 Drug A，但药房发错，全程用的 Drug B。ARMNRS 填什么？
> **不填，留空。** ARMCD = A，ACTARMCD = B，两个都有值，ARMNRS 必须为空。两个值不一样就已经说明了情况（Assumption 4a-iii）。

> [!question]- 题 2：筛选失败的受试者，下面哪些变量有值？RFSTDTC、RFXSTDTC、RFICDTC、RFPENDTC、ARMCD、ARMNRS
> 有值的：**RFICDTC、RFPENDTC、ARMNRS（= SCREEN FAILURE）**。RFSTDTC、RFXSTDTC、ARMCD 都为空。

> [!question]- 题 3：CRF 种族勾了 “Other”，写了 “Brazilian”。DM 和 SUPPDM 怎么填？
> DM：`RACE = OTHER`；SUPPDM：`QNAM = RACEOTH`，`QLABEL = Race, Other`，`QVAL = BRAZILIAN`（Example 7）。

> [!question]- 题 4：有洗脱期的研究，方案规定研究日从入组日算起。RFSTDTC 和 RFXSTDTC 一样吗？
> **不一样。** RFSTDTC = 入组日（申办方自定义，用来算研究日）；RFXSTDTC = 首次用药日（固定从 EX 取，不能自定义）。

> [!question]- 题 5：RFSTDTC = 2024-03-01，某条 AE 开始于 2024-03-01，AESTDY 是多少？开始于 2024-02-29 呢？
> 2024-03-01 → **1**；2024-02-29 → **-1**（没有第 0 天）。

> [!question]- 题 6：申办方想在 DM 里加一列“BMI”，可以吗？
> **不可以。** DM 只允许追加 VISITNUM、VISIT、VISITDY、DMXFN。BMI 一般放 [[VS_生命体征]]（如果是测量值）或 SUPPDM。

---

## 相关笔记

- [[00_SDTM教程总索引]]
- [[03_域的分类与数据集结构]]
- [[04_变量角色与Core属性]]
- [[05_变量命名与派生规则]]
- [[06_日期时间与ISO8601]]
- [[07_受控术语与编码]]
- [[SE_受试者元素]]
- [[SV_受试者访视]]
- [[TA_试验臂]]
- [[EX_暴露]]
- [[AG_操作剂]]
- [[DS_处置]]
- [[DD_死亡详情]]
- [[SC_受试者特征]]
- [[SUPP_补充限定]]
- [[RELREC_记录关系]]
- [[09_DefineXML与Pinnacle21]]
- [[10_版本差异_v3.3与v3.4]]
