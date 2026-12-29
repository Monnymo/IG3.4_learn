---
title: CT_VS_EG_PE 生命体征、心电图与体格检查受控术语库
tags:
  - SDTM
  - SDTMIG34
  - CT
  - VS
  - EG
  - PE
  - 受控术语
category: 受控术语库
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
related:
  - "[[VS_生命体征]]"
  - "[[EG_心电图检查]]"
  - "[[PE_体格检查]]"
  - "[[CT_通用_基础受控术语]]"
  - "[[07_受控术语与编码]]"
  - "[[00_SDTM教程总索引]]"
created: 2026-12-20
updated: 2026-12-20
---

# CT_VS_EG_PE 生命体征、心电图与体格检查受控术语库

> 取值原则 [IG 第 36 页](../../SDTMIG_v3.4.pdf#page=36) · [SDTM CT 2026-03-27 第 1 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=1) · [来源索引](../../SDTMIG_v3.4_来源索引.md) · [三版 CT 逐行对照](../../SDTMIG_v3.4_来源文件/代码表逐行出处.md)
> 未单列版本的补充查表链接以 2026-03-27 为参照。项目示例、译名与换算须按实际来源核对。

> [!summary] 使用说明
> - 本文档是 [[VS_生命体征]]、[[EG_心电图检查]]、[[PE_体格检查]] 三个发现类核心域的配套受控术语（CT）与常用值速查手册。
> - **适用范围**：
>   1. **VS 域**：`(VSTESTCD)`/`(VSTEST)`（`C66741`/`C67153`，高频 22 项）、`(VSRESU)`（`C66770`）、`(POSITION)`（`C71148`）。
>   2. **EG 域**：`(EGTESTCD)`/`(EGTEST)`（`C71153`/`C71152`，高频 26 项）、`(EGMETHOD)`（`C71151`）、`(EGLEAD)`（`C90013`）、`(EGSTRESC)`（`C71150`）、`(NORMABNM)`（`C101834`），以及 Holter 套表 `(HETESTCD)`/`(HETEST)`/`(HESTRESC)`（`C120523`/`C120524`/`C120522`）索引。
>   3. **PE 域**：常用体系统 `PETESTCD`/`PETEST`（申办方自定义参考，**无单一强制官方 Codelist**）、`(METHOD)`（`C85492`）、`(LOC)`（`C74456`）、`(LAT)`（`C99073`）。
>   4. **通用配套表**：`(UNIT)`（`C71620`）、`(ND)`（`C66789`）、`(NY)`（`C66742`）、`(EVAL)`（`C78735`）、`(MEDEVAL)`（`C96777`）、`(EPOCH)`（`C99079`）。
> - Excel 可直接导入的合并码表：[VS_EG_PE_CodeLists_IG34.csv](../11_Spec模板库/VS_EG_PE_CodeLists_IG34.csv)（UTF-8 with BOM）。
> - **权威版本提醒**：所有 NCI C-Code 与提交值均已按 NCI EVS / CDISC SDTM CT 核对；具体申报项目**必须**以项目锁定的 **CDISC CT 发布版本**（NCI EVS: `https://www.cdisc.org/standards/terminology/controlled-terminology`）及 **VS / ECG Codetable** 为准。

返回：[[VS_生命体征]] ｜ [[EG_心电图检查]] ｜ [[PE_体格检查]] ｜ 通用基础CT：[[CT_通用_基础受控术语]] ｜ 总索引：[[00_SDTM教程总索引]]

---

## 1. 总览：发现类核心域 NCI EVS 代码表清单

> [!warning] 极易写错的 4 个 NCI C-Code 与提交值（已核实）
> 1. **`EGLEAD` 是 `C90013`（不是 `C71150`！）**；`C71150` 是 **`EGSTRESC`**（ECG Result Terminology）。
> 2. **`EGLEAD` 正式提交值为罗马数字**（`LEAD I`、`LEAD II`、`LEAD III`、`LEAD aVR`、`LEAD aVL`、`LEAD aVF`、`LEAD V1`–`LEAD V6`），**不是** `LEAD 1`/`LEAD 2`。
> 3. **`EGMETHOD` 提交值为 `12 LEAD STANDARD`（空格，无连字符）**，尽管 IG 3.4 CDISC Notes 举例误带连字符。
> 4. **`MEDEVAL` 是 `C96777`**（非 `C117745`，后者是 ADaM/Define 的 `ANLPURP`）。

| 适用域 | Codelist Name | NCI C-Code | Extensible | 绑定变量 | 用途说明 |
|---|---|---|---|---|---|
| VS | `VSTESTCD` | `C66741` | Yes | `VSTESTCD` | 生命体征测试短名（≤8 字符） [SDTM CT 2026-03-27 第 1691 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=1691) |
| VS | `VSTEST` | `C67153` | Yes | `VSTEST` | 生命体征测试全名（≤40 字符） [SDTM CT 2026-03-27 第 1689 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=1689) |
| VS | `VSRESU` | `C66770` | Yes | `VSORRESU`、`VSSTRESU` | 生命体征结果单位 [SDTM CT 2026-03-27 第 1688 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=1688) |
| VS / EG | `POSITION` | `C71148` | Yes | `VSPOS`、`EGPOS` | 测量时受试者体位 [SDTM CT 2026-03-27 第 1308 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=1308) |
| EG | `EGTESTCD` | `C71153` | Yes | `EGTESTCD` | 常规 10 秒心电图测试短名 [SDTM CT 2026-03-27 第 510 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=510) |
| EG | `EGTEST` | `C71152` | Yes | `EGTEST` | 常规 10 秒心电图测试全名 [SDTM CT 2026-03-27 第 507 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=507) |
| EG | `HETESTCD` | `C120523` | Yes | `EGTESTCD`（Holter） | 动态心电图（Holter）测试短名 [SDTM CT 2026-03-27 第 797 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=797) |
| EG | `HETEST` | `C120524` | Yes | `EGTEST`（Holter） | 动态心电图（Holter）测试全名 [SDTM CT 2026-03-27 第 796 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=796) |
| EG | `EGSTRESC` | `C71150` | Yes | `EGSTRESC`（常规异常） | 常规 10 秒心电图异常/节律结果 [SDTM CT 2026-03-27 第 502 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=502) |
| EG | `HESTRESC` | `C120522` | Yes | `EGSTRESC`（Holter 异常） | Holter 心电图异常/发现结果 [SDTM CT 2026-03-27 第 791 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=791) |
| EG | `NORMABNM` | `C101834` | **No** | `EGSTRESC`（`INTP`） | 正常/异常封闭结果词表 [SDTM CT 2026-03-27 第 1128 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=1128) |
| EG | `EGMETHOD` | `C71151` | Yes | `EGMETHOD` | 心电图检查方法 [SDTM CT 2026-03-27 第 499 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=499) |
| EG | `EGLEAD` | `C90013` | Yes | `EGLEAD` | 心电图测量导联 [SDTM CT 2026-03-27 第 498 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=498) |
| PE | *(无固定官方表)* | *概念 `C83362`* | N/A（申办方定义） | `PETESTCD`、`PETEST` | IG 标 `*`；申办方按方案自定义 |
| PE | `METHOD` | `C85492` | Yes | `PEMETHOD` | 检查手法（触/叩/听/视诊） [SDTM CT 2026-03-27 第 1026 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=1026) |
| VS / PE | `LOC` | `C74456` | Yes | `VSLOC`、`PELOC` | 解剖部位 [SDTM CT 2026-03-27 第 967 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=967) |
| VS / PE | `LAT` | `C99073` | Yes | `VSLAT`、`PELAT` | 偏侧性（左/右/双侧） [SDTM CT 2026-03-27 第 880 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=880) |
| EG / PE | `UNIT` | `C71620` | Yes | `EGORRESU`、`EGSTRESU`、`PEORRESU` | 通用测量单位 [SDTM CT 2026-03-27 第 1647 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=1647) |
| VS / EG / PE | `ND` | `C66789` | **No** | `VSSTAT`、`EGSTAT`、`PESTAT` | 未完成标志（`NOT DONE`） [SDTM CT 2026-03-27 第 1123 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=1123) |
| VS / EG / PE | `NY` | `C66742` | **No** | `*LOBXFL`、`*BLFL`、`*DRVFL`、`*CLSIG` | 是/否标志 [SDTM CT 2026-03-27 第 1152 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=1152) |
| EG / PE | `EVAL` | `C78735` | Yes | `EGEVAL`、`PEEVAL` | 评估者角色 [SDTM CT 2026-03-27 第 572 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=572) |
| EG | `MEDEVAL` | `C96777` | Yes | `EGEVALID` | 医学评估者编号区分 [SDTM CT 2026-03-27 第 1021 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=1021) |
| VS / EG / PE | `EPOCH` | `C99079` | Yes | `EPOCH` | 试验阶段 [SDTM CT 2026-03-27 第 558 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=558) |

---

## 2. VS 生命体征受控术语

### 2.1 `(VSTESTCD)` `C66741` / `(VSTEST)` `C67153`（高频 22 项）

| `VSTESTCD`（≤8 字符） | `VSTEST`（≤40 字符） | 中文名称 | 常用单位（`VSRESU`） | 典型体位/部位及备注 |
|---|---|---|---|---|
| `SYSBP` | `Systolic Blood Pressure` | 收缩压 | `mmHg` | `SITTING`/`SUPINE`/`STANDING` + `ARM` + `LEFT`/`RIGHT`；必须与 `DIABP` 拆成两行 |
| `DIABP` | `Diastolic Blood Pressure` | 舒张压 | `mmHg` | 与 `SYSBP` 成对记录 |
| `MAP` | `Mean Arterial Pressure` | 平均动脉压 | `mmHg` | 若为公式派生，标 `VSDRVFL = Y` |
| `PULSEPR` | `Pulse Pressure` | 脉压差 | `mmHg` | `SYSBP - DIABP`；派生标 `VSDRVFL = Y` |
| `PULSE` | `Pulse Rate` | 脉率/脉搏 | `beats/min` | 床旁触诊/常规生命体征最常用 |
| `HR` | `Heart Rate` | 心率 | `beats/min` | 与 `EG.EGHRMN` 来源不同，勿混淆 |
| `RESP` | `Respiratory Rate` | 呼吸频率 | `breaths/min` | 全小写单位 |
| `TEMP` | `Temperature` | 体温 | `C` / `F` | 配合 `VSLOC`（如 `SUBLINGUAL REGION`） |
| `OXYSAT` | `Oxygen Saturation` | 血氧饱和度 | `%` | SpO2，常见部位 `FINGER` |
| **非预置示例** `O2FLOW` | `Oxygen Flow Rate` | 氧流量 | `L/min` | 按 VSTESTCD、VSTEST、VSRESU 分别核对。不能因 `L/min` 在 UNIT 出现就直接用于 VS。 |
| `HEIGHT` | `Height` | 身高 | `cm` / `in` / `m` | 站立测量（`STANDING`） |
| `BODLNGTH` | `Body Length` | 身长（卧位） | `cm` / `in` | `C81298`；婴幼儿仰卧位身长 |
| `WEIGHT` | `Weight` | 体重 | `kg` / `LB` / `g` | 注意磅为大写 `LB` |
| `BMI` | `Body Mass Index` | 体质指数 | `kg/m2` | 派生标 `VSDRVFL = Y`，Define 注明公式 |
| `BSA` | `Body Surface Area` | 体表面积 | `m2` | 常用 Du Bois 或 Mosteller 公式 |
| `HDCIRC` | `Head Circumference` | 头围 | `cm` / `in` | 儿科常用 |
| `WSTCIR` | `Waist Circumference` | 腰围 | `cm` / `in` | 代谢/肥胖研究常用 |
| `HIPCIR` | `Hip Circumference` | 臀围 | `cm` / `in` | 代谢/肥胖研究常用 |
| `WAISTHIP` | `Waist to Hip Ratio` | 腰臀比 | *(无单位)* | `C17651`；`WSTCIR / HIPCIR`（Decode 无连字符） |
| `CHESTCIR` | `Chest Circumference` | 胸围 | `cm` / `in` | 人体测量 |
| `MUARMCIR` | `Mid-Upper Arm Circumference` | 中上臂围 | `cm` / `in` | 人体测量 |
| `FRMSIZE` | `Body Frame Size` | 体型框架大小 | *(定性无单位)* | 结果存 `VSSTRESC`，`VSSTRESN` 空 |

> [!tip] VS Codetable 关联提示
> CDISC 官方发布的 **VS Codetable**（见 `https://www.cdisc.org/standards/terminology/controlled-terminology`）规定了特定 `VSTESTCD` 与 `VSPOS`、`VSLOC`、`VSRESU` 等限定词之间的推荐关联关系（SDTMIG v3.4 VS Assumption 3）。

### 2.2 `(VSRESU)` `C66770` 常用生命体征单位与换算系数

| Submission Value | Decode | 中文含义 | 常见换算到标准单位 | 大小写避坑 |
|---|---|---|---|---|
| `mmHg` | Millimeter of Mercury | 毫米汞柱 | 基准（血压） | 混合大小写 |
| `beats/min` | Beats per Minute | 次/分（心跳） | 基准（脉率/心率） | ⚠️ 全小写，勿写 `bpm` |
| `breaths/min` | Breaths per Minute | 次/分（呼吸） | 基准（呼吸） | ⚠️ 全小写 |
| `C` | Degree Celsius | 摄氏度 | 基准（体温） | ⚠️ 大写 `C`，无 `°` 符号 |
| `F` | Degree Fahrenheit | 华氏度 | `C = (F - 32) × 5 / 9` | ⚠️ 大写 `F`，无 `°` 符号 |
| `kg` | Kilogram | 千克 | 基准（体重） | 小写 |
| `g` | Gram | 克 | `kg = g / 1000` | 小写 |
| `LB` | Pound | 磅 | `kg = LB × 0.453592` | ⚠️ **必须大写 `LB`** |
| `cm` | Centimeter | 厘米 | 基准（身高/围度） | 小写 |
| `m` | Meter | 米 | `cm = m × 100` | 小写 |
| `mm` | Millimeter | 毫米 | `cm = mm / 10` | 小写 |
| `in` | Inch | 英寸 | `cm = in × 2.54` | 小写 |
| `kg/m2` | Kilogram per Square Meter | 千克/平方米 | 基准（BMI） | 无上标 `²` |
| `m2` | Square Meter | 平方米 | 基准（BSA） | 无上标 `²` |
| `%` | Percentage | 百分比 | 基准（SpO2） | |
| `L/min` | Liters per Minute | 升/分 | 基准（氧流量） | `L/min` 在 UNIT 中，未列入 2026-09-25 的 VSRESU。绑定 C66770 时核对锁定版本，必要时声明扩展。 [SDTM CT 2026-09-25 第 1709 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-09-25.pdf#page=1709) [SDTM CT 2026-09-25 第 1675 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-09-25.pdf#page=1675) |

### 2.3 `(POSITION)` `C71148` 常用体位（VS 与 EG 共用）

| Submission Value | Decode | 中文含义 | 常见场景 |
|---|---|---|---|
| `SUPINE` | Supine | 仰卧位 | EG 最常用；卧立位血压 |
| `SITTING` | Sitting | 坐位 | 常规诊室血压、脉搏 |
| `STANDING` | Standing | 立位 | 身高、体重、卧立位血压 |
| `PRONE` | Prone | 俯卧位 | 特殊检查 |
| `SEMI-RECUMBENT` | Semi-Recumbent | 半卧位 | 重症或特殊卧位 |
| `LEFT LATERAL DECUBITUS` | Left Lateral Decubitus | 左侧卧位 | 心脏超声或特殊测量 |

---

## 3. EG 心电图检查受控术语

### 3.1 `(EGTESTCD)` `C71153` / `(EGTEST)` `C71152`（高频 26 项）

| `EGTESTCD` | `EGTEST` | 中文名称 | 典型 `EGCAT` | 常见单位 / 结果表 | 备注 |
|---|---|---|---|---|---|
| `EGHRMN` | `ECG Mean Heart Rate` | 心电图平均心率 | `MEASUREMENT` | `beats/min` | ⚠️ 官方标准名是 **`EGHRMN`**，勿写 `EGHRMEAN` |
| `EGVRMN` | `ECG Mean Ventricular Rate` | 心电图平均心室率 | `MEASUREMENT` | `beats/min` | `C119263` |
| `EGARMN` | `ECG Mean Atrial Rate` | 心电图平均心房率 | `MEASUREMENT` | `beats/min` | `C119256` |
| `PRAG` | `PR Interval, Aggregate` | PR间期（综合） | `INTERVAL` | `ms` | 多心搏汇总值 |
| `QRSAG` | `QRS Duration, Aggregate` | QRS时限（综合） | `INTERVAL` | `ms` | 多心搏汇总值 |
| `QTAG` | `QT Interval, Aggregate` | QT间期（综合） | `INTERVAL` | `ms` | 多心搏汇总值 |
| `RRAG` | `RR Interval, Aggregate` | RR间期（综合） | `INTERVAL` | `ms` | 多心搏汇总值 |
| `QTCBAG` | `QTcB Interval, Aggregate` | QTcB间期（Bazett） | `INTERVAL` | `ms` | `QT / √RR`（RR 单位 `s`） |
| `QTCFAG` | `QTcF Interval, Aggregate` | QTcF间期（Fridericia） | `INTERVAL` | `ms` | `QT / ∛RR`（RR 单位 `s`） |
| `QTCUNSAG` | `QTc Corr Method Unspecified, Aggregate` | QTc间期（未指明公式） | `INTERVAL` | `ms` | `C174285`；推荐改用 `QTCFAG`/`QTCBAG` |
| **非预置示例** `QTCIAG` | `QTci Interval, Aggregate` | QTci间期（个体化校正） | `INTERVAL` | `ms` | 非 `C71153` 官方预置项（`def:ExtendedValue="Yes"`）；搭配 QT 校正模型域说明 |
| `JTAG` | `JT Interval, Aggregate` | JT间期（综合） | `INTERVAL` | `ms` | |
| `PRSB` | `PR Interval, Single Beat` | PR间期（单一心搏） | `INTERVAL` | `ms` | 逐搏数据，配 `EGBEATNO` |
| `QRSSB` | `QRS Duration, Single Beat` | QRS时限（单一心搏） | `INTERVAL` | `ms` | 逐搏数据，配 `EGBEATNO` |
| `QTSB` | `QT Interval, Single Beat` | QT间期（单一心搏） | `INTERVAL` | `ms` | 逐搏数据，配 `EGBEATNO` |
| `RRSM` | `RR Interval, Single Measurement` | RR间期（单次测量） | `INTERVAL` | `ms` | 逐搏数据，第 1 搏无前导 R 波故无 RR |
| `P_AXIS` | `P Wave Axis` | P波电轴 | `MEASUREMENT` | `deg` | `C118164` |
| `QRS_AXIS` | `QRS Axis` | QRS电轴 | `MEASUREMENT` | `deg` | `C118165` |
| `T_AXIS` | `T Wave Axis` | T波电轴 | `MEASUREMENT` | `deg` | `C118166` |
| `INTP` | `Interpretation` | 整体解释 | `FINDING` | `(NORMABNM)` | 最常配合 `EGEVAL` 与 `EGCLSIG` |
| `RHYNOS` | `Rhythm Not Otherwise Specified` | 心律（未另特指） | `FINDING` | `(EGSTRESC)` | `C111307` |
| `SPRTARRY` | `Supraventricular Tachyarrhythmias` | 室上性快速心律失常 | `FINDING` | `(EGSTRESC)` | IG 3.4 Ex1 |
| `STSTWUW` | `ST Segment, T wave, and U wave` | ST段、T波及U波 | `FINDING` | `(EGSTRESC)` | IG 3.4 Ex1 |
| `CHYPTENL` | `Chamber Hypertrophy or Enlargement` | 心腔肥厚或扩大 | `FINDING` | `(EGSTRESC)` | IG 3.4 Ex1 |
| `AVCOND` | `Atrioventricular Conduction` | 房室传导 | `FINDING` | `(EGSTRESC)` | |
| `TECHQUAL` | `Technical Quality` | 技术质量 | *(可空)* | 自由文本/`(EGSTRESC)` | IG 3.4 Ex1 记录导联错置等质量问题 |

> [!note] Holter 动态心电图独立套表（勿与常规 10 秒混用）
> - **`HETESTCD` (`C120523`)** / **`HETEST` (`C120524`)** / **`HESTRESC` (`C120522`)**：专门用于 24 小时或连续 Holter 监测项目与异常结果。
> - 特定异常检查项与结果代码表之间的绑定关系，请查 CDISC 官方 **ECG Codetable**（SDTMIG v3.4 EG Assumption 2.a）。

### 3.2 `(EGMETHOD)` `C71151` 与 `(EGLEAD)` `C90013`

**`(EGMETHOD)`（`C71151`，Extensible = Yes）**：

| Submission Value | Decode | 中文含义 | 避坑提醒 |
|---|---|---|---|
| `12 LEAD STANDARD` | 12 Lead Standard | 标准 12 导联 | ⚠️ **空格无连字符**（勿填 `12-LEAD STANDARD`） |
| `12 LEAD CONTINUOUS ECG` | 12 Lead Continuous ECG | 连续 12 导联心电图 | `C123444` |
| `HOLTER CONTINUOUS ECG RECORDING` | Holter Continuous ECG Recording | 动态心电图监测 | `C38064`；测试项应配套 `(HETESTCD)` |

**`(EGLEAD)`（`C90013`，Extensible = Yes）** — 标准 12 导联全量提交值：

| 类别 | Submission Value | 避坑提醒 |
|---|---|---|
| 双极肢体导联 | `LEAD I`、`LEAD II`、`LEAD III` | ⚠️ **必须用罗马数字**（勿填 `LEAD 1`/`LEAD 2`） |
| 加压单极肢体导联 | `LEAD aVR`、`LEAD aVL`、`LEAD aVF` | ⚠️ 注意首字母小写 `a` |
| 胸前导联 | `LEAD V1`、`LEAD V2`、`LEAD V3`、`LEAD V4`、`LEAD V5`、`LEAD V6` | 空格 + 大写 `V` + 数字 |

### 3.3 `(NORMABNM)` `C101834` 与 `(EGSTRESC)` `C71150` 常见结果词

**`(NORMABNM)`（`C101834`，Extensible = No，封闭表）** — 常用于 `EGTESTCD = INTP`：

| Submission Value | Decode | 中文含义 |
|---|---|---|
| `NORMAL` | Normal | 正常 |
| `ABNORMAL` | Abnormal | 异常 |
| `INDETERMINATE` | Indeterminate | 不确定/无法判定 |

**`(EGSTRESC)`（`C71150`，Extensible = Yes）** — 常见节律与异常发现：

| Submission Value | Decode（教学英文释义） | 中文含义 | 典型来源 |
|---|---|---|---|
| `SINUS RHYTHM` | Sinus Rhythm | 窦性心律 | 常见节律 |
| `SINUS BRADYCARDIA` | Sinus Bradycardia | 窦性心动过缓 | 常见节律 |
| `SINUS TACHYCARDIA` | Sinus Tachycardia | 窦性心动过速 | 常见节律 |
| `ATRIAL FIBRILLATION` | Atrial Fibrillation | 心房颤动 | IG 3.4 Ex1 |
| `ATRIAL FLUTTER` | Atrial Flutter | 心房扑动 | IG 3.4 Ex1 |
| `1ST DEGREE AV BLOCK` | First Degree AV Block | 一度房室传导阻滞 | 注意是 `1ST` 而非 `FIRST` |
| `RIGHT BUNDLE BRANCH BLOCK` | Right Bundle Branch Block | 右束支传导阻滞 | |
| `LEFT BUNDLE BRANCH BLOCK` | Left Bundle Branch Block | 左束支传导阻滞 | |
| `LEFT VENTRICULAR HYPERTROPHY` | Left Ventricular Hypertrophy | 左心室肥厚 | IG 3.4 Ex1 |
| `PROLONGED QT` | Prolonged QT | QT 间期延长 | IG 3.4 Ex1 |
| `NON-SPECIFIC ST-T CHANGES` | Non-Specific ST-T Changes | 非特异性 ST-T 改变 | |

此处 Decode 沿用配套 CSV 的英文简释，可能与 NCI 首选名称不同。`EGSTRESC` 填写 Submission Value 列中的值。

---

## 4. PE 体格检查受控术语

### 4.1 常用体系统 `PETESTCD` / `PETEST`（申办方自定义参考）

> [!important] `PE.PETESTCD` 无单一强制 NCI Codelist
> 在 SDTMIG v3.4 规范表中，`PETESTCD` 和 `PETEST` 的 CT 列均为 `*`（申办方自定义受控术语；NCIt 中 `C83362` 仅为概念词而非强制提交表）。申办方须满足命名硬规则：**`PETESTCD` ≤ 8 字符、全大写、无空格、不以数字开头**；并在 Define-XML 中明确声明所用列表。

| `PETESTCD`（≤8 字符） | `PETEST`（≤40 字符） | 中文名称 | 备注 |
|---|---|---|---|
| `PHYSEXAM` | `Physical Examination` | 全身体格检查（合并单行） | **IG 3.4 原文指定值** |
| `GENAPP` | `General Appearance` | 一般状况 | 常见自定义 |
| `HEAD` | `Head` | 头部 | IG 3.4 Ex1 |
| `EYES` | `Eyes` | 眼部 | 若为眼科专项试验，改放 [[OE_眼科检查]] |
| `ENT` | `Ear/Nose/Throat` | 耳鼻喉 | IG 3.4 Ex1 |
| `HEENT` | `Head, Eyes, Ears, Nose, Throat` | 头眼耳鼻喉 | 合并系统常用 |
| `NECK` | `Neck` | 颈部 | |
| `SKIN` | `Skin` | 皮肤 | IG 3.4 Ex1 |
| `LYMPHNOD` | `Lymph Nodes` | 淋巴结 | |
| `HEART` | `Heart` | 心脏 | IG 3.4 Ex1（或 `CARDIO`） |
| `LUNGS` | `Lungs` | 肺部 | （或 `RESP`） |
| `CHEST` | `Chest` | 胸部 | |
| `ABDOMEN` | `Abdomen` | 腹部 | |
| `MUSCSKEL` | `Musculoskeletal` | 肌肉骨骼 | |
| `EXTREM` | `Extremities` | 四肢 | ⚠️ **勿写 `EXTREMITIES`（11 字符超长！）** |
| `NEURO` | `Neurological` | 神经系统 | 专项量表改放 [[NV_神经系统发现]] |
| `RECTAL` | `Rectum` | 直肠 | |
| `GENITO` | `Genitourinary` | 泌尿生殖系统 | |

### 4.2 常用检查方法 `(METHOD)` `C85492`、部位 `(LOC)` `C74456` 与侧别 `(LAT)` `C99073`

| Codelist | C-Code | 常用 Submission Value | 中文含义 | 备注 |
|---|---|---|---|---|
| `METHOD` | `C85492` | `PALPATION` / `PERCUSSION` / `AUSCULTATION` / `VISUAL INSPECTION` | 触诊 / 叩诊 / 听诊 / 视诊 | 核对锁定 CT 确认视诊为 `INSPECTION` 或 `VISUAL INSPECTION` |
| `LOC` | `C74456` | `ARM` / `SUBLINGUAL REGION` / `FACE` / `HAND` / `FINGER` | 手臂 / 舌下区 / 面部 / 手部 / 手指 | VS 口腔体温 IG Ex1 用 `SUBLINGUAL REGION`；IG 3.4 PE Ex1 演示用 `HANDS`，正式提交核对单数 `HAND` + `LAT` |
| `LAT` | `C99073` | `LEFT` / `RIGHT` / `BILATERAL` | 左侧 / 右侧 / 双侧 | ⚠️ Role 在 VS 为 **`Record Qualifier`**（已按 CDISC 官方 Errata 更正），在 PE 仍为 **`Variable Qualifier`** |

---

## 5. 常用单位 `(UNIT)` 与通用控制表速查

- **`EG` 常用 `(UNIT)` (`C71620`)**：`ms`（毫秒，间期标准，`msec` 仅同义词）、`s`（秒，`sec` 仅同义词，换算 `ms = s × 1000`）、`beats/min`（次/分）、`deg`（度，电轴）、`mV`（毫伏，波幅）。
- **`(ND)` (`C66789`, 封闭)**：`NOT DONE`。
- **`(NY)` (`C66742`, 封闭)**：`Y` / `N`（注意：`*LOBXFL`/`*BLFL`/`*DRVFL` **只许 `Y` 或空**；`VSCLSIG`/`EGCLSIG`/`PECLSIG` 允许 `Y`/`N`/空）。
- **`(EVAL)` (`C78735`)**：`INVESTIGATOR`、`PRINCIPAL INVESTIGATOR`、`CARDIOLOGIST`、`ADJUDICATION COMMITTEE`、`VENDOR`。
- **`(MEDEVAL)` (`C96777`)**：`RADIOLOGIST 1`、`RADIOLOGIST 2` 等。
- **`(EPOCH)` (`C99079`)**：`SCREENING`、`RUN-IN`、`TREATMENT`、`FOLLOW-UP`。

更多通用基础代码表见 [[CT_通用_基础受控术语]]。

---

## 相关笔记

- [[VS_生命体征]]（主文档）
- [[EG_心电图检查]]（主文档）
- [[PE_体格检查]]（主文档）
- [[CT_通用_基础受控术语]]
- [[07_受控术语与编码]]
- [[09_DefineXML与Pinnacle21]]
- [[00_SDTM教程总索引]]
