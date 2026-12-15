---
title: 01 SDTM 通用规则
tags:
  - SDTM
  - CDISC
  - 临床编程
  - 基础概念
created: 2026-12-06
source: D:/project/KFD-OX-1-001_SP_SA/sdtm_learn
verified: SAS 9.4 实跑通过（主编程 vs QC 零差异）
---
导航：[[00_索引]] ｜ 下一章 [[02_DM域详解]]

# 01 SDTM 通用规则（读懂 IG 的语言）

> 依据：SDTM v2.0 + SDTMIG v3.4（人用临床试验）。IG 3.3 与 3.4 在 DM 域上的差异见第 8 节。
> 读法：这一章是"字典"，不用背，用到回来查。真正要记住的只有三件事：
> **变量角色（Role）、核心属性（Core）、受控术语（CT）**。

---

## 1. SDTM 到底在做什么

原始数据（EDC 导出）长这样：列名是公司自己起的、日期格式随意、值是中文或内部编码。

SDTM 要把它变成**结构统一、变量名与含义固定、值受控**的表格，让监管方不用问申办方就能读懂。

三条最基本的要求：

1. **每个数据集是扁平表**：一行 = 一条观测（observation），一列 = 一个变量。
2. **变量名、label、类型、长度、取值范围都由标准规定**，不能自己发明。
3. **放不进标准变量的数据，不能丢**，要放到 `SUPP--`（补充限定）里。

### 1.1 域（Domain）

一个"域"= 一类逻辑相关的观测 + 一个两字符代码。这两字符代码同时出现在 4 个地方（很容易混）：

| 出现位置 | 例子 |
|---|---|
| 数据集名 | `DM`、`LB`、`AE` |
| `DOMAIN` 变量的值 | 每行 `DOMAIN = "DM"` |
| 变量名前缀 | `LBTESTCD`、`AESTDTC`（DM 是例外，变量没有 DM 前缀） |
| 关系表里的 `RDOMAIN` | `SUPPDM.RDOMAIN = "DM"` |

### 1.2 数据集的 4 类归属

| 类别 | 包含 | 说明 |
|---|---|---|
| 三大通用观测类（GOC） | Interventions（干预）、Events（事件）、Findings（发现） | 绝大多数域属于这里 |
| 特殊用途（Special Purpose） | **DM**、CO、SE、SV | 不属于三大类，结构自成一套 |
| 试验设计（TDM） | TA、TE、TI、TV、TS | 描述研究设计，不含受试者数据 |
| 关系（Relationship） | RELREC、SUPP-- | 描述数据集之间的关系 |

**DM 属于"特殊用途"，一个受试者一行** —— 这是 DM 比 LB/AE 简单得多的根本原因。

---

## 2. 变量角色（Role）

IG 把变量分成 5 种角色（Qualifier 下面还有 5 个子类）：

| Role | 中文 | 含义 | DM 里的例子 |
|---|---|---|---|
| **Identifier** | 标识 | 标识一条记录/一个受试者 | STUDYID、DOMAIN、USUBJID、SITEID |
| **Topic** | 主题 | 这条观测"关于什么" | SUBJID（DM 的 topic 变量） |
| **Timing** | 时间 | 这条观测的时间信息 | DMDTC、DMDY（DM 里只有这两个是 Timing） |
| **Qualifier** | 限定 | 描述/限定观测或变量 | 见下表 5 个子类 |
| **Rule** | 规则 | 试验设计里的分支/循环条件 | TABRANCH、TATRANS（只在 TDM 用） |

Qualifier 的 5 个子类：

| 子类 | 作用对象 | 例子 |
|---|---|---|
| Grouping Qualifier | 给记录分组 | `--CAT`、`--SCAT` |
| Record Qualifier | 描述整条记录 | AGE、SEX、RACE、`--BLFL`、**DM 里的 RF*DTC** |
| Variable Qualifier | 修饰**某一个**变量 | AGEU（修饰 AGE）、`--ORRESU`（修饰 `--ORRES`） |
| Synonym Qualifier | 同义/可互换的描述 | ARM、ACTARM、`--TEST`、`--DECOD` |
| Result Qualifier | 结果本身 | `--ORRES`、`--STRESC`、`--STRESN` |

> ⚠️ **高频易错点**：DM 里的 `RFSTDTC / RFENDTC / RFXSTDTC / RFXENDTC / RFICDTC / RFPENDTC / BRTHDTC / DTHDTC`
> 在现行 IG 中是 **Record Qualifier**，不是 Timing（IG 3.1.1 时代曾是 Timing，后来改了）。
> 只有 `DMDTC`、`DMDY` 是 Timing。二手资料里两种说法都有，
> **以你项目采用的 IG 版本原表为准，P21 会校验 Role 与 IG 是否一致**。

---

## 3. 核心属性（Core）

| Core | 含义 | 实际后果 |
|---|---|---|
| **Req**（Required） | 必须存在且必须有值 | 缺列或整列为空 → P21 报错 |
| **Exp**（Expected） | 必须存在；值可以为空（除非该变量本身有条件要求） | 缺列 → 报错；空值一般可以 |
| **Perm**（Permissible） | 可选 | **收集了就必须纳入（哪怕全空）；没收集就绝不能出现，也不要写进 define.xml** |

**Permissible 规则**是新手最容易违反的：
"这个变量我们没收集，所以数据集里没有这一列" —— 正确；
"这个变量我们收集了，但值都是空，所以干脆不放这一列" —— 错误，必须放。

DM 里的 Perm 变量：`INVID`、`INVNAM`、`BRTHDTC`、`ETHNIC`、`DMDTC`、`DMDY`、
IG 3.4 新增的 `RFCSTDTC`/`RFCENDTC`（仅含挑战剂的研究用）。

---

## 4. 受控术语（CT, Controlled Terminology）

CT = 一份"允许值清单"，由 CDISC 维护（发布在 NCI EVS，每个 codelist 有编号如 `C66731`）。

关键概念：

| 概念 | 说明 |
|---|---|
| **Submission Value** | 提交用的值（大写，如 `M`、`ASIAN`）—— 数据集里存这个 |
| **Decode** | 给人看的解释（`Male`、`Asian`）—— 放在 define.xml 的 codelist 里 |
| **Extensible = Yes** | 允许申办方自加值；**No** 则一个都不能加 |
| **CT 版本** | 每次提交要声明 CT 版本（P21 会检查） |

实操三原则：

1. 值必须是 **Submission Value**（大写、拼写完全一致），不能是中文或内部编码。
2. 映射不到就**留空**，不要硬塞一个"看起来合理"的值。
3. **Extensible = No** 的 codelist 绝不能自造值；需要额外信息就走 `SUPP--`。

> 例：SEX 的 codelist 是 `C66731`，允许值 `M / F / U / UNDIFFERENTIATED`。
> EDC 里录的是"男"，你必须映射成 `M`；录的是"未知"，映射成 `U`。

---

## 5. Key 变量与排序

每个数据集都有 **Key 变量**（写在 spec 的 Datasets 表里，也写进 define.xml 的 `keySequence`）：

- DM：`STUDYID`、`USUBJID`
- LB：`STUDYID`、`USUBJID`、`LBTESTCD`、`LBVISITNUM`（示例）
- AE：`STUDYID`、`USUBJID`、`AESEQ`

**数据集必须按 Key 排序后输出**（P21 会检查顺序与 key 一致性）。
另外：三大类域必须有 `--SEQ`（序号），DM 是特殊用途域，**没有 SEQ**。

---

## 6. ISO 8601 日期时间

SDTM 里所有 `--DTC` 变量都是**字符**，格式为 ISO 8601：

| 完整度 | 写法 | 说明 |
|---|---|---|
| 年 | `2026` | 允许 |
| 年月 | `2026-03` | 允许（部分日期） |
| 年月日 | `2026-03-05` | 最常见 |
| 年月日 + 时间 | `2026-03-05T08:00` | 中间是字母 `T` |
| 带秒 | `2026-03-05T08:00:30` | 允许 |
| 时区 | `2026-03-05T08:00+08:00` | 一般不提交 |

**三条铁律**：

1. **不允许补全缺失部分**。原始只到月，就写 `2026-03`，不能写成 `2026-03-01`。
   （ADaM 里才可以按 SAP 规则填补，并用 imputation flag 标记。）
2. **部分日期不能带时间**。`2026-03T08:00` 是非法的。
3. **缺失就是空字符串**，不要写 `UK`、`NA`、`-`。

---

## 7. SUPP--（补充限定）

标准变量放不下、但又不能丢的信息 → 放 `SUPP--`（如 `SUPPDM`、`SUPPLB`）。

固定 10 个变量：

| 变量 | 说明 |
|---|---|
| STUDYID | 研究标识 |
| RDOMAIN | 关联的域（如 `DM`） |
| USUBJID | 受试者唯一标识 |
| IDVAR | 父域中用于定位记录的变量名（DM 一人一行 → 留空） |
| IDVARVAL | IDVAR 的值（DM → 留空） |
| **QNAM** | 补充变量名，≤8 字符、全大写（如 `RACEOTH`） |
| **QLABEL** | 补充变量 label，≤40 字符 |
| **QVAL** | 值 |
| QORIG | 来源（`CRF` / `Derived` / `Assigned` …） |
| QEVAL | 评价者（需要时用，如 `INVESTIGATOR`） |

什么时候用 SUPP--，什么时候不用：

- ✅ 收集了但没有标准变量可放（如"种族其他，请说明"的自由文本）
- ❌ 有标准变量却不用（如"随机化日期"应放 DM.RFSTDTC 或 DS，不要塞 SUPPDM）
- ❌ 为了"省事"把一整列标准变量改名塞进 SUPP--

---

## 8. IG 3.3 vs 3.4（DM 相关）

| 变化 | IG 3.3 | IG 3.4 |
|---|---|---|
| ARM/ARMCD 的 Core | Exp | Exp（3.3 起从 Req 降为 Exp） |
| `ARMNRS` / `ACTARMUD` | 3.3 新增（Exp） | 同 3.3 |
| `RFCSTDTC` / `RFCENDTC` | 无 | **3.4 新增**（Perm，仅含挑战剂的研究） |
| 其他域 | — | 新增 GF、CP、BE、BS、RELSPEC；MO 废弃；SV 结构变化 |

**结论**：只做 DM，3.3 和 3.4 几乎一样；选哪个版本由项目/申办方决定，
但**必须全项目统一，并在 TS 与 define.xml 里声明**（`SDTMIGVER`）。

> 补充：IG 3.3 起 ARM/ACTARM 的填法是**重大变化** —— 筛选失败、未分配、随机未用药的受试者，
> ARM/ARMCD 与 ACTARM/ACTARMCD **一律留空**，原因写进 `ARMNRS`。
> 旧做法（填 `SCRNFAIL` / `NOTASSGN` / `NOTTRT`）已不推荐；
> FDA 的 Technical Conformance Guide 也倾向留空。具体以项目约定 + P21 结果为准。

---

## 9. 一个域的"通用骨架"

任何域的变量都按这个顺序排列（IG 规定，P21 会检查）：

```
1. 标识类   STUDYID DOMAIN USUBJID [--SEQ] [IDVAR 类]
2. 主题类   --TESTCD/--TEST、--TRT、--TERM 之类
3. 限定类   按 IG 表格顺序
4. 时间类   --DTC --DY --STDTC --ENDTC --STDY --ENDY ...
```

写 spec 和写程序时都照这个顺序来，最后用 `attrib` 按 IG 顺序输出。

---

## 10. 自测（看完能答上来才算过）

1. DM 里 `RFSTDTC` 的 Role 是什么？为什么不是 Timing？
2. 一个 Perm 变量"没收集"和"收集了但全空"，处理方式有什么不同？
3. 原始日期只到月，SDTM 里怎么写？能不能加上时间？
4. `SUPPDM` 里 `IDVAR` 为什么留空？
5. 数据集输出前为什么要排序？按什么排？
6. SEX 录成"男"，你写什么？为什么不能写 `MALE`？

（答案见 [[07_练习与自测]]）

---

## 相关文件

- [[02_DM域详解]]
- [[03_Spec撰写方法]]
- 返回 [[00_索引]]
