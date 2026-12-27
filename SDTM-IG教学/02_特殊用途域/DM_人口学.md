---
title: DM 人口学（Demographics）
tags:
  - SDTM
  - SDTMIG34
  - 特殊用途域
  - DM
  - Spec参考
category: 特殊用途域
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
related:
  - "[[00_SDTM教程总索引]]"
  - "[[CT_DM_国家与细分种族民族]]"
  - "[[SE_受试者元素]]"
  - "[[SV_受试者访视]]"
  - "[[TA_试验臂]]"
  - "[[EX_暴露]]"
  - "[[AG_操作剂]]"
  - "[[DS_处置]]"
  - "[[DD_死亡详情]]"
  - "[[SC_受试者特征]]"
  - "[[CO_评论]]"
  - "[[SUPP_补充限定]]"
  - "[[RELREC_记录关系]]"
created: 2026-12-06
updated: 2026-12-20
---

# DM 人口学（Demographics）

> [!summary] 定位：写 DM Spec 的单点参考手册（无需再翻 IG 3.4）
> - DM 是每个受试者的**“户口本”**与全库**父域（Parent Domain）**：**一人一行**，其他所有域中出现的 `USUBJID` **都必须能在 DM 中找到**。
> - 本文档完整收录 **SDTMIG v3.4 Section 5.2（PDF 第 62–79 页）** 及引用章节（4.1.4 / 4.2.7.1 / 4.2.8.3 / 5.3 Ex1–2 / Appendix E）的全部元数据、**32 个标准变量逐字规范**、**7 个代码表的 DM 常用值和示例**、**10 条 Assumptions**、**7 个官方案例 + 2 个 SE 联动案例**、**Spec/SAS 派生实战与 P21 核查对照**。
> - 大体积外部/细分码表见配套链接文档：[[CT_DM_国家与细分种族民族]]（含 `COUNTRY` ISO 3166-1 Alpha-3、`(RACEC)` 细分种族、中国民族 `SUPPDM` 映射）。
> - Excel 可直接复制粘贴的 Spec 模板：[DM_Variables_IG34.csv](../11_Spec模板库/DM_Variables_IG34.csv)（32 标准变量 + 4 允许追加变量）｜ [DM_CodeLists_IG34.csv](../11_Spec模板库/DM_CodeLists_IG34.csv)（7 个代码表的 DM 常用值和示例）。

分类：特殊用途域 ｜ 总索引：[[00_SDTM教程总索引]] ｜ 配套码表：[[CT_DM_国家与细分种族民族]] ｜ 相关：[[SE_受试者元素]]、[[SV_受试者访视]]、[[TA_试验臂]]、[[SUPP_补充限定]]、[[RELREC_记录关系]]

---

## 1. DM 定位与边界（放什么 / 不放什么）

**核心判准**：放进 DM 的数据必须满足 **“受试者级、单一值、不随访视重复变化”**。

| ✅ 放 DM | ❌ 不放 DM（应放哪里） |
|---|---|
| 研究编号、中心编号、研究者编号/姓名、国家 | 每次访视测的身高、体重、血压、BMI → [[VS_生命体征]] |
| 受试者号、出生日期、年龄、性别、种族、族裔 | 吸烟史、教育程度、生育史、职业等其他个人特征 → [[SC_受试者特征]] |
| 计划分组 / 实际分组 / 空值原因 / 计划外治疗描述 | 不良事件、既往/合并用药、给药暴露 → [[AE_不良事件]]、[[CM_合并用药]]、[[EX_暴露]] |
| 知情同意日、参考起止日、首次/末次治疗日、激发剂起止日、参与结束日、死亡日/标志 | **分析人群标志**（ITT、SAFETY、PP、FAS 等）→ **ADaM `ADSL`**（IG 明确禁止放 SDTM/SUPPDM） |
| 人口学表单收集日期时间与研究日 | 自由文本评论 → [[CO_评论]] |
| | 细分种族、其他种族说明、多选种族、中国民族、换中心原中心 → [[SUPP_补充限定]]（`SUPPDM`） |

> [!danger] 严禁在 SDTM / SUPPDM 中放入的 5 个旧版人群标志（Assumption 5）
> 早期版本 SDTMIG 曾列出的以下 5 个标准补充限定词 **`QNAM`**，在 **SDTMIG v3.4 中明确禁止使用**：
> `COMPLT`、`FULLSET`、`ITT`、`PPROT`、`SAFETY`
> 所有分析人群标志必须统一放到 **ADaM `ADSL`** 数据集中（遵循 ADaMIG）。

**谁必须有 DM 记录？**
所有提交了数据的受试者**每人必须且仅有 1 行**，包括：
- 正常完成/脱落的随机化受试者；
- **筛选失败（Screen Failure）** 受试者（只要提交了筛选数据）；
- **入组但未分组（Not Assigned）** 受试者（如导入期退出）；
- **已分组/随机但未接受任何治疗（Assigned, Not Treated）** 受试者。

> [!note] 为什么 DM 长得和其他域不一样？
> - 三大类通用观察域（Interventions / Events / Findings）是“**一次观测一行**”，有 `--SEQ`，多数变量带域前缀（如 `AETERM`、`LBTESTCD`）。
> - DM 是“**一人一行**”的特殊用途域：
>   1. **没有 `DMSEQ`**；
>   2. **`SUBJID` 才是 Topic 变量**（不是 `--TESTCD`）；
>   3. 标准变量中**只有 `DMDTC` 和 `DMDY` 两个**带 `DM` 前缀（其余 `AGE`、`SEX`、`RACE` 等均无前缀）。

---

## 2. 数据集级元数据与物理结构（Datasets Spec 直接抄）

### 2.1 `Datasets` 表标准元数据

| 元数据属性 | 标准取值 | 备注 |
|---|---|---|
| Dataset Name | `DM` | 域缩写大写 |
| Filename | `dm.xpt` | SAS Transport V5 文件名小写 |
| Dataset Label | `Demographics` | ≤40 字符 |
| Class | `SPECIAL PURPOSE` | 特殊用途类 |
| Structure | `One record per subject` | 每个受试者一行 |
| Purpose | `Tabulation` | 制表数据集 |
| Repeating | `No` | 同一受试者不重复 |
| IsReferenceData | `No` | 受试者级数据 |
| Primary Keys | `STUDYID`, `USUBJID` | 唯一主键（也是 Natural Key） |
| 配套数据集 | `SUPPDM`（`suppdm.xpt`） | 有补充信息时生成（无则不交） |
| 标准变量总数 | **32 个** | **Req 7 / Exp 17 / Perm 8**；**Char 30 / Num 2**（仅 `AGE`、`DMDY` 为 Num） |

### 2.2 允许追加的 4 个非核心变量与精确摆放顺序（Assumption 8a / 8b + Section 4.1.4）

除 32 个标准变量外，DM **只允许**从其他类借用以下 **4 个变量**；除此之外的任何额外字段**一律放入 `SUPPDM`**，严禁自建列：

| 允许追加变量 | 官方 Variable Label | Type | Role | 借用来源与用途 | 精确插入位置 |
|---|---|---|---|---|---|
| `DMXFN` | `External File Name` | Char | Record Qualifier | 来自 Findings 类（`--XFN`），指向外部文件（如患者叙述文件） | Record Qualifier 区末尾：**`COUNTRY` 之后、`VISITNUM`/`DMDTC` 之前** |
| `VISITNUM` | `Visit Number` | Num | Timing | 人口学采集所属访视编号 | Timing 区开头：**`DMDTC` 之前** |
| `VISIT` | `Visit Name` | Char | Timing | 人口学采集所属访视名称 | `VISITNUM` 之后 |
| `VISITDY` | `Planned Study Day of Visit` | Num | Timing | 计划访视研究日 | `VISIT` 之后、`DMDTC` 之前 |

**含追加变量时的完整尾部顺序**：
`...` → `ACTARMUD` → `COUNTRY` → [`DMXFN`] → [`VISITNUM` → `VISIT` → `VISITDY`] → `DMDTC` → `DMDY`

> [!note] 为什么 `Define-XML` 的变量顺序必须和 `dm.xpt` 完全一致？
> IG Section 4.1.4 强制要求：**数据集物理列顺序 = Define-XML 声明顺序**。同时遵循 `Identifier → Topic → Qualifier → Timing` 的角色排序规则。

---

## 3. 32 个标准变量全量规范表（Variables Spec 直接抄）

### 3.1 功能分组速记导航（6 组共 32 个）

| 分组 | 回答的问题 | 包含变量 | 数量 |
|---|---|---|---|
| ① 身份标识 | 这是谁？ | `STUDYID`、`DOMAIN`、`USUBJID`、`SUBJID` | 4 |
| ② 参考日期与死亡 | 什么时候开始、结束、死亡？ | `RFSTDTC`、`RFENDTC`、`RFXSTDTC`、`RFXENDTC`、`RFCSTDTC`、`RFCENDTC`、`RFICDTC`、`RFPENDTC`、`DTHDTC`、`DTHFL` | 10 |
| ③ 中心与研究者 | 在哪个中心、谁负责？ | `SITEID`、`INVID`、`INVNAM` | 3 |
| ④ 个人属性 | 是什么样的人？ | `BRTHDTC`、`AGE`、`AGEU`、`SEX`、`RACE`、`ETHNIC` | 6 |
| ⑤ 分组与国家 | 分到哪组、实际用了什么、中心在哪国？ | `ARMCD`、`ARM`、`ACTARMCD`、`ACTARM`、`ARMNRS`、`ACTARMUD`、`COUNTRY` | 7 |
| ⑥ 收集时间 | 人口学资料什么时候收的？ | `DMDTC`、`DMDY` | 2 |

> [!tip] 记忆防错提醒
> `COUNTRY` 虽然语义上属于“中心/地理”，但在 **IG 3.4 官方物理顺序中排在第 30 位**（紧跟 `ACTARMUD` 后、`DMDTC` 前），**切勿**把它提前放到 `SITEID` 旁边！

### 3.2 官方物理顺序 32 变量逐字规范表

> 写 Excel Spec 想整列复制粘贴？直接打开：[DM_Variables_IG34.csv](../11_Spec模板库/DM_Variables_IG34.csv)（UTF-8 with BOM，Windows Excel 双击不乱码）。

|   # | Variable Name | 官方 Variable Label                        | Type    | CT / Codelist / Format¹         | Role                   | Core    | Spec 常用 Origin     | 中文释义与 CDISC Notes 完整细则                                                                                                           |
| --: | ------------- | ---------------------------------------- | ------- | ------------------------------- | ---------------------- | ------- | ------------------ | -------------------------------------------------------------------------------------------------------------------------------- |
|   1 | `STUDYID`     | Study Identifier                         | Char    | —                               | Identifier             | **Req** | Protocol           | 研究唯一编号；全库所有域取值必须完全一致。                                                                                                            |
|   2 | `DOMAIN`      | Domain Abbreviation                      | Char    | `DM`                            | Identifier             | **Req** | Assigned           | 域两字符缩写，固定填 `"DM"`。                                                                                                               |
|   3 | `USUBJID`     | Unique Subject Identifier                | Char    | —                               | Identifier             | **Req** | Derived            | 同一产品相关试验中不同人不得共用编号；**已知同一受试者参加多项试验必须沿用同一 `USUBJID`**（§4.2.3 例：从 `ACME01` 进入 `ACME14` 仍用 `ACME01-05-001`，不得仅因 `SUBJID` 相同就推定同人）。常用 `STUDYID-SITEID-SUBJID` 仅作首次分配法；全库所有域必须用同一值。 |
|   4 | `SUBJID`      | Subject Identifier for the Study         | Char    | —                               | **Topic**              | **Req** | CRF                | 研究内唯一受试者编号（通常即 CRF 编号）。**必须存字符型**以保留前导零。                                                                                         |
|   5 | `RFSTDTC`     | Subject Reference Start Date/Time        | Char    | `ISO 8601 datetime or interval` | Record Qualifier       | Exp     | Derived            | 受试者参考起始日期时间，用于计算全库 `--DY`。通常为首次研究治疗暴露时间；何时可空或替代定义见 **Assumption 9 & 10a**。                                                       |
|   6 | `RFENDTC`     | Subject Reference End Date/Time          | Char    | `ISO 8601 datetime or interval` | Record Qualifier       | Exp     | Derived            | 受试者参考结束日期时间。通常为判定结束试验的时间（常等于末次暴露时间）。**所有随机化受试者必填**；筛败或未分组者为空。                                                                    |
|   7 | `RFXSTDTC`    | Date/Time of First Study Treatment       | Char    | `ISO 8601 datetime or interval` | Record Qualifier       | Exp     | Derived            | 首次接受任何方案规定治疗/疗法的日期时间，**固定等于最早的 `EXSTDTC`**（不可自定义）。见 **Assumption 10b**。                                                          |
|   8 | `RFXENDTC`    | Date/Time of Last Study Treatment        | Char    | `ISO 8601 datetime or interval` | Record Qualifier       | Exp     | Derived            | 末次接受任何方案规定治疗/疗法的日期时间，**固定等于最晚的 `EXENDTC`**（若 `EXENDTC` 未收集或缺失，则回退取最晚的 `EXSTDTC`）。                                                |
|   9 | `RFCSTDTC`    | Date/Time of First Challenge Agent Admin | Char    | `ISO 8601 datetime or interval` | Record Qualifier       | Perm    | Derived            | **v3.4 新增**。仅当方案规定使用激发剂（Challenge Agent）诱发病情时使用；固定等于激发剂记录中最早的 `AGSTDTC`。见 **Assumption 10c**。                                    |
|  10 | `RFCENDTC`    | Date/Time of Last Challenge Agent Admin  | Char    | `ISO 8601 datetime or interval` | Record Qualifier       | Perm    | Derived            | **v3.4 新增**。仅当方案规定使用激发剂时使用；固定等于激发剂记录中最晚的 `AGENDTC`（若缺失则取最晚的 `AGSTDTC`）。                                                          |
|  11 | `RFICDTC`     | Date/Time of Informed Consent            | Char    | `ISO 8601 datetime or interval` | Record Qualifier       | Exp     | CRF / Derived      | 知情同意日期时间。若 `DS` 记录了知情同意里程碑，必须与其一致；多次签署取**首次**。仅在未收集知情日期的研究中才为空。见 **Assumption 10d**。                                             |
|  12 | `RFPENDTC`    | Date/Time of End of Participation        | Char    | `ISO 8601 datetime or interval` | Record Qualifier       | Exp     | Derived            | 按方案结束试验参与或随访的日期时间，应对应**最后已知接触日期**（完成、退出、末次随访、失访记录日、死亡日等）；期中提交取锁库时该受试者任意记录的最晚日期。见 **Assumption 10d**。                             |
|  13 | `DTHDTC`      | Date/Time of Death                       | Char    | `ISO 8601 datetime or interval` | Record Qualifier       | Exp     | CRF / Derived      | 死亡受试者的死亡日期时间（临床试验数据库捕获值）；未死亡者为空。                                                                                                 |
|  14 | `DTHFL`       | Subject Death Flag                       | Char    | `(NY)`                          | Record Qualifier       | Exp     | Derived / CRF      | 死亡标志。**仅允许 `"Y"` 或空值（严禁填 `"N"`）**。**即使死亡日期未知，只要确认死亡也必须填 `"Y"`**。                                                                 |
|  15 | `SITEID`      | Study Site Identifier                    | Char    | `*`                             | Record Qualifier       | **Req** | CRF                | 研究内中心唯一编号。单中心研究也必须赋值；见 **Assumption 1**。                                                                                         |
|  16 | `INVID`       | Investigator Identifier                  | Char    | —                               | Record Qualifier       | Perm    | CRF                | 研究者编号。可与 `SITEID` 并用；若 `SITEID` 与 `INVID` 等价则无需使用。                                                                               |
|  17 | `INVNAM`      | Investigator Name                        | Char    | —                               | **Synonym Qualifier**  | Perm    | CRF                | 该中心的主要研究者姓名。                                                                                                                     |
|  18 | `BRTHDTC`     | Date/Time of Birth                       | Char    | `ISO 8601 datetime or interval` | Record Qualifier       | Perm    | CRF                | 受试者出生日期时间。涉及隐私合规，按当地法规决定是否收集/提交；见 **Assumption 3**。                                                                              |
|  19 | `AGE`         | Age                                      | **Num** | —                               | Record Qualifier       | Exp     | CRF / Derived      | 以 `AGEU` 表示的年龄（数值型）。可由 `RFSTDTC` 与 `BRTHDTC` 推算，也可取 CRF 直接收集值；因隐私限制 `BRTHDTC` 未必存在。                                              |
|  20 | `AGEU`        | Age Units                                | Char    | `(AGEU)`                        | **Variable Qualifier** | Exp     | CRF / Derived      | 与 `AGE` 配对的年龄单位（`YEARS`/`MONTHS`/`WEEKS`/`DAYS`/`HOURS`）。`AGE` 有值时必有值；`AGE` 为空时必须为空。                                             |
|  21 | `SEX`         | Sex                                      | Char    | `(SEX)`                         | Record Qualifier       | **Req** | CRF                | 受试者性别（`F`/`M`/`U`/`UNDIFFERENTIATED` 为历史写法，2026-09-25 对应 `INTERSEX`）。封闭代码表，不可自造。                                                                                |
|  22 | `RACE`        | Race                                     | Char    | `(RACE)`                        | Record Qualifier       | Exp     | CRF                | 受试者种族。参考 FDA 2016 指南²；多选/其他/未知及细分种族详见 **Assumption 6 / 6a** 与第 6.3 节。                                                            |
|  23 | `ETHNIC`      | Ethnicity                                | Char    | `(ETHNIC)`                      | Record Qualifier       | Perm    | CRF                | 受试者族裔。参考 FDA 2016 指南²；封闭代码表（与 `RACE` 独立）。                                                                                        |
|  24 | `ARMCD`       | Planned Arm Code                         | Char    | `*`                             | Record Qualifier       | Exp     | Derived / Assigned | 计划试验臂代码，**最长 20 字符**（不受 `TESTCD` 字符规则限制，便于交叉试验多阶段拼码如 `A-B-C-D-E-F-G`）。未分组时为空且 `ARMNRS` 必填。除多阶段截短例外外，**必须是 `TA.ARMCD` 中的值**。      |
|  25 | `ARM`         | Description of Planned Arm               | Char    | `*`                             | **Synonym Qualifier**  | Exp     | Derived / Assigned | 计划试验臂描述，与 `ARMCD` 保持严格一一对应。未分组时为空且 `ARMNRS` 必填。除多阶段截短例外外，**必须是 `TA.ARM` 中的值**。                                                   |
|  26 | `ACTARMCD`    | Actual Arm Code                          | Char    | `*`                             | Record Qualifier       | Exp     | Derived            | 实际试验臂代码，**最长 20 字符**（不受 `TESTCD` 字符规则限制）。未分组或实际治疗不属于任何计划臂时为空且 `ARMNRS` 必填。除多阶段截短例外外，**必须是 `TA.ARMCD` 中的值**。                      |
|  27 | `ACTARM`      | Description of Actual Arm                | Char    | `*`                             | **Synonym Qualifier**  | Exp     | Derived            | 实际试验臂描述，与 `ACTARMCD` 一一对应。未分组或计划外治疗时为空且 `ARMNRS` 必填。除多阶段截短例外外，**必须是 `TA.ARM` 中的值**。                                              |
|  28 | `ARMNRS`      | Reason Arm and/or Actual Arm is Null     | Char    | `(ARMNULRS)`                    | Record Qualifier       | Exp     | Derived / Assigned | 解释 `ARM`/`ARMCD` 和/或 `ACTARM`/`ACTARMCD` 为空的编码原因。若两者均空，同一原因同时解释两者；两者均非空时**必须为空**。见 **Assumption 4a**。                            |
|  29 | `ACTARMUD`    | Description of Unplanned Actual Arm      | Char    | —                               | Record Qualifier       | Exp     | Derived / Assigned | 当受试者实际接受的治疗不属于任何计划试验臂（即 `ARMNRS = "UNPLANNED TREATMENT"`）时，填写实际治疗的自由文本描述。                                                        |
|  30 | `COUNTRY`     | Country                                  | Char    | —                               | Record Qualifier       | **Req** | CRF / Assigned     | **研究中心**所在国家/地区（非受试者国籍）。**v3.4 规范表此列已清空**，CDISC Notes 规定：通常用 ISO 3166-1 Alpha-3；若监管机构另有要求（如 FDA），遵循监管要求。码表见 [[CT_DM_国家与细分种族民族]]。 |
|  31 | `DMDTC`       | Date/Time of Collection                  | Char    | `ISO 8601 datetime or interval` | **Timing**             | Perm    | CRF                | 人口学资料收集日期时间（DM 中唯二的 Timing 变量之一）。                                                                                                |
|  32 | `DMDY`        | Study Day of Collection                  | **Num** | —                               | **Timing**             | Perm    | Derived            | 收集日对应的整数研究日（基于 `DMDTC` 与 `RFSTDTC` 计算，无第 0 天）。                                                                                   |

> **IG 原文表注说明**：
> - ¹ **`*` 号**表示该变量可能受控术语约束（如申办方自定义、`TA` 派生值或尚未建表的术语）；**圆括号 `(CODELIST)`** 表示该变量直接绑定 CDISC/NCI 官方代码表；纯文本 `ISO 8601 datetime or interval` 表示日期时间格式标准；`DM` 表示固定字面量。
> - ² FDA 官方指南引用：*Food and Drug Administration. Collection of Race and Ethnicity Data in Clinical Trials. US Department of Health and Human Services; 2016.*

---

## 4. 固定受控术语（CT）与代码表速查（DOMAIN 为子集，RACE 含 IG 特例）

> 写 Excel Spec 想整列复制粘贴？直接打开：[DM_CodeLists_IG34.csv](../11_Spec模板库/DM_CodeLists_IG34.csv)（UTF-8 with BOM，含 7 个代码表的 DM 选值与约束备注）。

> [!important] 写 Spec 的三条铁律
> 1. 数据集里**永远存 `Submission Value`**（通常全大写、无首尾空格）；`Decode` 仅用于 Define-XML 展示。
> 2. **`Extensible = No`（封闭代码表）**：严禁自造值；确实无匹配项时按 IG 规定留空或走 `SUPPDM`。
> 3. **变量级限制可能比代码表更严**：例如 `DTHFL` 绑定 `(NY)` 代码表，但 CDISC Notes 进一步限制**只能取 `Y` 或空**。

### 4.1 `DM` 直接绑定的 7 个 CDISC 官方代码表

| # | Codelist Name | NCI Code | Extensible | 对应 DM 变量 | Submission Value 示例 | Decode | 中文含义 | 变量级硬约束与避坑 |
|---:|---|---|---|---|---|---|---|---|
| 1 | `DOMAIN` | `C66734` | Yes | `DOMAIN` | `DM` | Demographics | 人口学 | DM 中**固定只取 `DM`**（其余值见其他域）。 |
| 2 | `NY` | `C66742` | **No** | `DTHFL` | `Y` | Yes | 是 | ⚠️ **`DTHFL` 仅允许 `Y` 或空值**！严禁填 `N`、`U`、`NA`。 |
| | | | | | `N` / `U` / `NA` | No / Unknown / Not Applicable | 否/未知/不适用 | （仅属 `(NY)` 全表值，**不可用于 `DTHFL`**） |
| 3 | `AGEU` | `C66781` | **No** | `AGEU` | `YEARS` | Years | 岁/年 | 最常用；**勿写成单数 `YEAR`** |
| | | | | | `MONTHS` | Months | 月 | 婴幼儿常用 |
| | | | | | `WEEKS` | Weeks | 周 | 新生儿常用 |
| | | | | | `DAYS` | Days | 天 | 新生儿常用 |
| | | | | | `HOURS` | Hours | 小时 | 极早期新生儿 |
| 4 | `SEX` | `C66731` | **No** | `SEX` | `F` | Female | 女性 | 勿写成 `Female`、`女` |
| | | | | | `M` | Male | 男性 | 勿写成 `Male`、`男` |
| | | | | | `U` | Unknown | 未知 | 仅在确实不知性别时使用 |
| | | | | | `UNDIFFERENTIATED` | Undifferentiated | 未分化/双性 | 历史版本用语。2026-09-25 的 SEX（C66731）将同一概念 C45908 列为 `INTERSEX`。按项目锁定版本选值。 |
| 5 | `RACE` | `C74457` | **No** | `RACE` | `AMERICAN INDIAN OR ALASKA NATIVE` | American Indian or Alaska Native | 美洲印第安人或阿拉斯加原住民 | FDA 五大标准类别之一 |
| | | | | | `ASIAN` | Asian | 亚洲人 | 中国受试者通常归此类 |
| | | | | | `BLACK OR AFRICAN AMERICAN` | Black or African American | 黑人或非裔美国人 | |
| | | | | | `NATIVE HAWAIIAN OR OTHER PACIFIC ISLANDER` | Native Hawaiian or Other Pacific Islander | 夏威夷原住民或其他太平洋岛民 | ⚠️ 末尾**没有 `S`**（IG 原文 Ex1 有笔误） |
| | | | | | `WHITE` | White | 白人 | 勿填 `CAUCASIAN` |
| | | | | | `NOT REPORTED` | Not Reported | 未报告/拒答 | |
| | | | | | `UNKNOWN` | Unknown | 未知 | 如难民、收养、无从得知（IG 3.4 新增说明） |
| | | | | | *(IG 占位词)* `MULTIPLE` | — | 多种族（多选） | ⚠️ **在部分 CT 快照中未解析**，若锁定版 `C74457`（非可扩展）不含该词，可能触发 `CT2001`（具体规则号与级别以目标 P21 规则库为准） |
| | | | | | *(IG 占位词)* `OTHER` | — | 其他种族 | ⚠️ **同上**；自由文本须进 `SUPPDM.RACEOTH` |
| 6 | `ETHNIC` | `C66790` | **No** | `ETHNIC` | `HISPANIC OR LATINO` | Hispanic or Latino | 西班牙裔或拉丁裔 | 与 `RACE` 独立，勿混填 |
| | | | | | `NOT HISPANIC OR LATINO` | Not Hispanic or Latino | 非西班牙裔或拉丁裔 | |
| | | | | | `NOT REPORTED` | Not Reported | 未报告/拒答 | |
| | | | | | `UNKNOWN` | Unknown | 未知 | |
| 7 | `ARMNULRS` | `C142179` | **Yes** | `ARMNRS` | `SCREEN FAILURE` | Screen Failure | 筛选失败 | 未达入排标准，未分组、未治疗（`ARM*`/`ACTARM*` 全空） |
| | | | | | `NOT ASSIGNED` | Not Assigned | 未分配试验臂 | 通过筛选（如进入 Run-in）但未分组退出，未治疗（全空） |
| | | | | | `ASSIGNED, NOT TREATED` | Assigned, Not Treated | 已分配未治疗 | 注意**有逗号+空格**！有 `ARM*` 无 `ACTARM*` |
| | | | | | `UNPLANNED TREATMENT` | Unplanned Treatment | 接受计划外治疗 | 实际治疗不匹配任何 `TA` 臂；**`ACTARMUD` 必填** |

> [!tip] 关于 `(RACE)` `C74457` 与 `MULTIPLE`/`OTHER` 的版本提醒
> - 不同年度发布的 CDISC CT 版本对 `C74457` 的维护略有调整（如历史上 `Extensible = No`，且 `OTHER` / `MULTIPLE` 不在官方封闭词表内；而在 `SDTMIG` 的文本规定与部分旧版 CT 中又允许 `OTHER`、`MULTIPLE`）。
> - **写 Spec 时务必核对项目锁定的 CT Excel**：若 `MULTIPLE` / `OTHER` 不在当期 `C74457` 里，切勿强行改代码去掉它们，应照 IG 3.4 填写 `MULTIPLE`/`OTHER`，并在 **cSDRG** 中说明触发不可扩展码表术语提示（如 `CT2001`，具体规则号与级别以目标 P21 规则库为准）为已知 IG-CT 差异。

### 4.2 `COUNTRY` 常用高频速查（全量 65+ 国家/地区见外链文档）

| 国家/地区 | Alpha-3（推荐） | 勿用 Alpha-2 | 国家/地区 | Alpha-3（推荐） | 勿用 Alpha-2 |
|---|---|---|---|---|---|
| 中国大陆 | `CHN` | `CN` | 美国 | `USA` | `US` |
| 中国香港 | `HKG` | `HK` | 日本 | `JPN` | `JP` |
| 中国澳门 | `MAC` | `MO` | 韩国 | `KOR` | `KR` |
| 中国台湾 | `TWN` | `TW` | 新加坡 | `SGP` | `SG` |
| 英国 | `GBR` | `GB` / `UK` | 德国 | `DEU` | `DE` / `GER` |
| 法国 | `FRA` | `FR` | 澳大利亚 | `AUS` | `AU` |

👉 **完整 65+ 国家/地区 ISO 3166-1 Alpha-3 对照表、易混体育代码避坑**：[[CT_DM_国家与细分种族民族#1. COUNTRY — ISO 3166-1 Alpha-3 常用国家与地区代码对照表]]

### 4.3 `SUPPDM` 常用标准 `QNAM` / `QLABEL` 清单

`DM` 是一人一行，因此 `SUPPDM` 中 **`IDVAR` 与 `IDVARVAL` 均留空**。

| `QNAM`（≤8 字符） | `QLABEL`（≤40 字符） | `QVAL` 取值规范 / CT | `QORIG` | 适用场景（IG 依据） |
|---|---|---|---|---|
| `RACE1`, `RACE2`… | `Race 1`, `Race 2`… | `(RACE)` `C74457` | `CRF` | 多选高阶种族（`DM.RACE = MULTIPLE` 或有主种族时存次种族，Ex4 / 4.2.8.3） |
| `CRACE1`, `CRACEn` | `Collected Race 1`, `Collected Race n` | `(RACEC)` `C128689`（Extensible = Yes） | `CRF` | 细分种族（Ex4 / Ex6，见 [[CT_DM_国家与细分种族民族]]） |
| `RACEOTH` | `Race, Other` | 自由文本（建议大写） | `CRF` | 选 `OTHER` 时的补充说明（Ex7 / 4.2.7.1） |
| `RACEREAS` | `Race, Reason Details` | 自由文本 | `CRF` | 选 `UNKNOWN` 时收集的具体原因（Ex7） |
| `ETHNIC1`, `ETHNIC2`… | `Collected Ethnicity 1`, `Collected Ethnicity 2`… | 外部/申办方自定义码表（如中国民族） | `CRF` | **中国民族（汉/苗/壮等）**细分（Ex5，见 [[CT_DM_国家与细分种族民族]]） |
| `ORIGSITE` | `Original Site Identifier` | 中心编号（字符） | `CRF` / `Derived` | 受试者试验中途换中心时保留原中心（Assumption 2 示例，申办方自定义） |

👉 **完整 `(RACEC)` 细分种族表与中国 56 个民族英文拼写参考**：[[CT_DM_国家与细分种族民族]]

---

## 5. IG 3.4 官方 10 条 Assumptions 逐条全量精讲（PDF p.65–67）

| 编号 | 主题 | 官方规则核心内容与 Spec 落地要求 |
|---|---|---|
| **1** | 中心与研究者标识 | 各申办方区分中心与研究者的方式不同。CDISC 假设 **`SITEID` 必须始终存在**，`INVID`/`INVNAM` 按需使用；全研究须保持一致，并在 **Define-XML** 中明确解释变量含义。 |
| **2** | `SUBJID`/`USUBJID` 与换中心 | 每个受试者必须有 `SUBJID` 与全局唯一 `USUBJID`。若受试者在试验中途**更换研究中心**，由申办方决定如何赋值 `USUBJID`/`SUBJID`/`SITEID`（如保留初始编号或更新当前中心），但**每个受试者仍只能提交 1 条 DM 记录**；额外信息（如原中心号、换中心日期）可放 `SUPPDM`。 |
| **3** | `BRTHDTC` 隐私合规 | 收集 `BRTHDTC` 存在受试者隐私风险。模型保留此 Perm 变量供需要提交的申办方使用，但必须遵守适用监管隐私法规（如 HIPAA、GDPR、中国个人信息保护法），必要时仅保留出生年或仅提交 `AGE`。 |
| **4** | 分组变量与 `TA` 严格对齐 | 除多阶段随机化（4b）外，`ARM`/`ACTARM` **必须**取自 `TA.ARM`，`ARMCD`/`ACTARMCD` **必须**取自 `TA.ARMCD`（或为空），且严格保持 `TA` 中的**一一对应关系**（大小写、空格全一致）。 |
| **4a-i** | `ARMCD` 为空 | `ARMCD` 为空 ⇒ `ARM` **必须为空**，且 **`ARMNRS` 必须填**空值原因。 |
| **4a-ii** | `ACTARMCD` 为空 | `ACTARMCD` 为空 ⇒ `ACTARM` **必须为空**，且 **`ARMNRS` 必须填**空值原因。若两者都为空（如筛败/未分组），**同一个 `ARMNRS` 值同时解释两者**。 |
| **4a-iii** | 两者均非空 | `ARMCD` 与 `ACTARMCD` **都有值** ⇒ **`ARMNRS` 必须为空**！即使两者值不同（分到 A 却用了 B），差异本身已充分说明情况，**绝不可**填 `ARMNRS`。 |
| **4a-iv** | 计划外治疗 | 若 `ARMNRS = "UNPLANNED TREATMENT"` ⇒ **`ACTARMUD` 必须填**实际接受的计划外治疗描述。 |
| **4b** | 多阶段随机化截短例外 | 当试验采用多阶段分组（如先双盲随机 `A`/`B`，再按疗效分配开放期 `A`/`R` 拼成 `AA`/`AR`），若受试者**未完成全部阶段就退出**，允许在 `ARMCD`/`ACTARMCD` 使用**截短代码**（如 `A`），并对 `ARM`/`ACTARM` 同步截短保持一一对应。**这是唯一允许 DM 组代码不在 `TA` 中出现的合法例外**（仅限多阶段试验中未走完所有阶段的受试者）。见 **Example 3**。 |
| **4c** | 分组联动 `SE` 示例索引 | `SE` 记录受试者实际经历的元素序列，**`SE` 决定 `ACTARMCD` 的取值**。对应官方案例：筛败见 Ex1；未分组见 Ex2；错药与混合计划外治疗见 Section 5.3 Ex1–2（本文 **Example 8**）。 |
| **5** | 禁止人群标志 | **SDTM 中严禁包含分析人群标志**，包括旧版曾有的 `COMPLT`、`FULLSET`、`ITT`、`PPROT`、`SAFETY` 补充限定词。人群标志一律放入 **ADaM `ADSL`**。 |
| **6** | 种族多选、`Other` 与 `Unknown` | ① **多选**：`DM.RACE = "MULTIPLE"`，逐项存入 `SUPPDM`（遵循 Section 4.2.8.3）；`DM` 和 `SUPPDM` 应使用同一套 `(RACE)` 受控术语以保证按列或按行汇总口径一致。<br>② **多选但指定了主种族**：`DM.RACE` 填主种族，其余次要种族放 `SUPPDM`。<br>③ **`Other, Specify`**：遵循 Section 4.2.7.1；若申办方按 FDA 指南不进行重新归类映射，则 `DM.RACE = "OTHER"`，原文存 `SUPPDM.RACEOTH`。<br>④ **拒答/不知道**：如难民、被收养或信息不可得，`DM.RACE = "UNKNOWN"`（原因可存 `SUPPDM.RACEREAS`）。见 **Examples 4–7**。 |
| **6a** | `Racec-Ethnicc Codetable` | CDISC 官方发布 `Racec-Ethnicc Codetable`，用于规范细分收集种族/族裔与高阶标准 `(RACE)`/`(ETHNIC)` 之间的映射关系。详见 [[CT_DM_国家与细分种族民族]]。 |
| **7** | 10 个日期的角色定义 | `RFSTDTC`、`RFENDTC`、`RFXSTDTC`、`RFXENDTC`、`RFCSTDTC`、`RFCENDTC`、`RFICDTC`、`RFPENDTC`、`DTHDTC`、`BRTHDTC` 虽然都是日期时间，但在 DM 中角色是 **`Record Qualifier`（不是 `Timing`）**，因为它们不用于三大通用观察类。DM 中真正的 Timing 变量只有 `DMDTC`、`DMDY`（及借用的 `VISIT*`）。 |
| **8a/8b** | 仅允许追加的 4 个变量 | Timing 变量仅允许加 `VISITNUM`、`VISIT`、`VISITDY`；Qualifier 变量仅允许加 `DMXFN`（外部文件名，如患者叙述）。位置必须遵守 **Section 4.1.4** 排序规则。 |
| **9** | `RFSTDTC` 缺失与替代定义 | `RFSTDTC` 用于算 `--DY`。干预性试验通常取首次用药时间；此时筛败、未分组、随机未用药者 `RFSTDTC` 为空。若研究中有**大量预期不接受治疗的受试者**（如非干预/观察性研究、设无治疗臂、随机到给药间隔较长），可选用其他方案里程碑（如入组/随机日）作为 `RFSTDTC`。 |
| **10** | 四对参考期的总述 | DM 包含 4 对起止参考期变量以适配不同参考口径；实际项目中某些对的数值可能完全相等（尤其是 `RFSTDTC`/`RFENDTC` 与 `RFXSTDTC`/`RFXENDTC`）。 |
| **10a** | `RFSTDTC` ~ `RFENDTC` | **申办方自定义**的研究参考期。通常为首次/末次暴露；但若存在洗脱期或筛选期必需操作（如活检），可把入组日定为 `RFSTDTC`——此时全库 `--DY` 将以入组日而非首次给药日为 Day 1。 |
| **10b** | `RFXSTDTC` ~ `RFXENDTC` | **不可自定义**！在所有干预性试验中固定表示首次与末次研究治疗暴露，确保审评员永远能定位真实用药区间。`RFXSTDTC` 应等于 `SE` 中**第一个治疗元素**的 `SESTDTC`；`RFXENDTC` 通常等于**最后一个治疗元素**的 `SEENDTC`。 |
| **10c** | `RFCSTDTC` ~ `RFCENDTC` | **v3.4 新增**。仅用于方案规定了**激发剂（Challenge Agent）**诱发病情的试验，固定表示激发剂的首次/末次暴露（源自 [[AG_操作剂]] 域）。 |
| **10d** | `RFICDTC` ~ `RFPENDTC` | **固定口径**，表示受试者**整个参与试验期间**（首次知情同意 → 最后一次参与事件/活动）。仅观察性无干预试验中才可能与 `RFSTDTC`~`RFENDTC` 重合。<br>• `RFICDTC`：与 `DS` 知情同意里程碑一致；多次知情取**最早一次**。<br>• `RFPENDTC`：对应提交锁库时数据库中该受试者**任何一条记录的最晚日期**（若为**期中分析**提交，可能早于该受试者最终出组日）。 |

> [!warning] IG 3.4 原文 3 处著名笔误/勘误（写 Spec 时别被原文带偏！）
> 1. **Assumption 9（p.66）**：原文示例误写为 `ARMNRS = "NOT TREATED"`，而官方 `(ARMNULRS)`（`C142179`）代码表及 Example 2 的正确 Submission Value 是 **`"ASSIGNED, NOT TREATED"`**。
> 2. **Example 1 Row 6（p.68）**：原文误写 `NATIVE HAWAIIAN OR OTHER PACIFIC ISLANDERS`（末尾多了 `S`）；正确官方 CT 值是单数 **`NATIVE HAWAIIAN OR OTHER PACIFIC ISLANDER`**。（另：Example 3 正文 p.69 有一处拼写笔误 `ACTRMCD`，正确变量名 `ACTARMCD`；Example 7 p.78 表格行号误印为 `1, 2, 3, 3`。）
> 3. **Section 5.3 Examples 1–2（p.82–84）**：`dm.xpt` 示范表头误印为 `BIRTHDTC`（8 字符拼错）；正确标准变量名是 **`BRTHDTC`**（7 字符，无 `I`）。

---

## 6. 三大核心难点深度剖析

### 6.1 难点一：四对参考日期 + 死亡日期

```text
  签知情同意        (可选)激发剂     首次研究用药                    末次研究用药        最后一次参与/死亡
      │                 │                │                               │                     │
──────●─────────────────●────────────────●───────────────────────────────●─────────────────────●──────▶ 时间
      │                 │                │                               │                     │
   RFICDTC          RFCSTDTC ── RFCENDTC RFXSTDTC ──────────────────── RFXENDTC             RFPENDTC
                    (仅激发试验,来自AG)  RFSTDTC  ──────────────────── RFENDTC              (DTHDTC/DTHFL)
                                         (通常等于RFX*, 但申办方可自定义)
```

| 参考期配对 | 管哪一段 | 能否自定义 | 权威来源 | 常见值相等情况 |
|---|---|---|---|---|
| `RFICDTC` ~ `RFPENDTC` | 知情同意 → 最后一次接触 | **不能** | `DS`/CRF（最早知情）；全库最晚参与记录 | 观察性研究可能等于 `RFSTDTC`~`RFENDTC` |
| `RFXSTDTC` ~ `RFXENDTC` | 首次 → 末次研究治疗暴露 | **不能** | 固定源自 [[EX_暴露]]；与 [[SE_受试者元素]] 首末治疗元素核对 | 最常等于 `RFSTDTC`~`RFENDTC` |
| `RFSTDTC` ~ `RFENDTC` | 研究参考期（`--DY` 基准） | **能** | 申办方定义（须全研究一致并写入 Methods） | 可选首次给药 / 入组 / 随机化日 |
| `RFCSTDTC` ~ `RFCENDTC` | 首次 → 末次激发剂给药 | **不能** | 固定源自 [[AG_操作剂]]（激发剂记录） | 普通研究**不添加**这两列 |

**不同受试者类型的空值矩阵**：

| 受试者类型 | `RFSTDTC` / `RFENDTC` | `RFXSTDTC` / `RFXENDTC` | `RFICDTC` / `RFPENDTC` |
|---|---|---|---|
| 正常随机且已用药 | 有值 | 有值 | 有值 |
| 筛选失败（`SCREEN FAILURE`） | **空** | **空** | **有值** |
| 入组未分组（`NOT ASSIGNED`） | **空**（除非自定义为入组日） | **空** | **有值** |
| 已分组未用药（`ASSIGNED, NOT TREATED`） | 若定义为首次给药 → **空**；若定义为随机日 → 有值 | **空** | **有值** |

**研究日 `--DY` 计算公式（`DMDY` 同理，没有第 0 天）**：
- 若日期 ≥ `RFSTDTC` 的日期部分：`DY = (目标日期 - RFSTDTC日期) + 1`
- 若日期 < `RFSTDTC` 的日期部分：`DY = (目标日期 - RFSTDTC日期)`
- **部分日期规则**：只要目标日期或 `RFSTDTC` 缺少**年/月/日**任意一位，**`DY` 必须为空**（严禁强行补 `01` 计算）。

### 6.2 难点二：分组变量 `ARM` / `ACTARM` / `ARMNRS` / `ACTARMUD`（7 种场景全覆盖）

| # | 受试者场景 | `ARMCD` / `ARM` | `ACTARMCD` / `ACTARM` | `ARMNRS` | `ACTARMUD` |
|---|---|---|---|---|---|
| ① | 随机到 A，按计划接受 A | `A` / `Drug A` | `A` / `Drug A` | **空** | 空 |
| ② | 随机到 A，全程错用 B（B 在 `TA` 中） | `A` / `Drug A` | `B` / `Drug B` | **空** ⚠️ | 空 |
| ③ | 交叉试验 `IO` 臂，完成 `I` 后提前退出（未到 `O`） | `IO` / `IV-ORAL` | `IO` / `IV-ORAL` | **空** | 空（见 Ex8 Row 791） |
| ④ | 筛选失败 | 空 | 空 | `SCREEN FAILURE` | 空 |
| ⑤ | 通过筛选进入 Run-in 但未随机/分组 | 空 | 空 | `NOT ASSIGNED` | 空 |
| ⑥ | 随机到 A，但一次药都没用 | `A` / `Drug A` | 空 | `ASSIGNED, NOT TREATED` | 空 |
| ⑦ | 随机到 A，实际用了不在任何 `TA` 臂中的药（或 A/B 混用） | `A` / `Drug A` | 空 | `UNPLANNED TREATMENT` | **必填**，如 `Drug C 50 mg` |
| ⑧ | 多阶段随机化（如 `AA`/`AR`），仅完成第一阶段退出 | `A` / `A` *(截短)* | `A` / `A` *(截短)* | **空** | 空（见 Ex3） |

> [!tip] 四条铁律（背下来零出错）
> 1. `ARMCD` 空 ⇔ `ARM` 空；`ACTARMCD` 空 ⇔ `ACTARM` 空。
> 2. 任意一对为空 ⇒ `ARMNRS` **必填**（两者均空时填同一个原因）。
> 3. 两对都有值 ⇒ `ARMNRS` **必空**（哪怕 `ARMCD ≠ ACTARMCD`）。
> 4. `ARMNRS = UNPLANNED TREATMENT` ⇒ `ACTARMUD` **必填**。

### 6.3 难点三：种族 `RACE`、族裔 `ETHNIC` 与中国民族映射

**`RACE` 判定决策树**：

```text
CRF 勾选了几个种族大类？
├─ 0 个 / 拒答 / 不知道
│   ├─ 拒答 → RACE = NOT REPORTED
│   └─ 不知道（如收养/难民/无从得知）→ RACE = UNKNOWN（收集了原因则放 SUPPDM.RACEREAS）
├─ 多个（Check all that apply）
│   ├─ CRF 明确指定了“主要种族”？
│   │   ├─ 是 → DM.RACE = 主要种族；其余种族放 SUPPDM（RACE1/2…）
│   │   └─ 否 → DM.RACE = MULTIPLE；全部所选种族放 SUPPDM（RACE1/2…，均使用 (RACE) CT）
│   └─ 同时收集了细分种族？→ 各细分值同步放 SUPPDM（CRACEn，使用 (RACEC) CT）
└─ 1 个
    ├─ 属于 FDA 五大标准类别 → 直接填 DM.RACE（如有细分值，同步放 SUPPDM.CRACEn）
    └─ 勾选 "Other" + 手写自由文本（IG Section 4.2.7.1 三种策略）
        ├─ 策略 1（保持封闭 CT，最推荐）：DM.RACE = OTHER；原文放 SUPPDM.RACEOTH
        ├─ 策略 2（可归类且申办方决定映射）：DM.RACE = 归类后的标准值；原文仍保留于 SUPPDM.RACEOTH
        └─ 策略 3（纯自由文本不控 CT）：一般不用于 DM.RACE（DM.RACE 要求绑定 CT）
```

**中国民族（汉族、苗族、壮族等）处理原则**：
- 国际多中心/兼顾 FDA 提交：`DM.RACE = ASIAN`、`DM.ETHNIC = NOT HISPANIC OR LATINO`（按实际采集），民族细分放 `SUPPDM`：`QNAM = ETHNIC1`（多选加 `ETHNIC2`）、`QLABEL = Collected Ethnicity 1`、`QVAL = HAN CHINESE` / `MIAO` / `ZHUANG`（严格来自 IG 3.4 **Example 5**）。
- 详细 56 个民族英文拼写及纯 NMPA 项目约定见 [[CT_DM_国家与细分种族民族#3. 中国民族（汉族及主要少数民族）SUPPDM 映射参考]]。

---

## 7. IG 3.4 官方 7 个 Examples + SE 联动案例全量精编

> 为便于阅读，各例省略不变或非重点列；`STUDYID` 与 `DOMAIN` 在实际提交数据集中必填。

### Example 1：完整标准 DM（含筛败受试者）〔IG p.68〕

**`dm.xpt`**（注：已修正原文 Row 6 `ISLANDERS` → `ISLANDER` 笔误）

| USUBJID | SUBJID | RFSTDTC | RFENDTC | RFXSTDTC | RFXENDTC | RFICDTC | RFPENDTC | SITEID | INVNAM | BRTHDTC | AGE | AGEU | SEX | RACE | ETHNIC | ARMCD | ARM | ACTARMCD | ACTARM | ARMNRS | COUNTRY |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| ABC12301001 | 01001 | 2006-01-12 | 2006-03-10 | 2006-01-12 | 2006-03-10 | 2006-01-03 | 2006-04-01 | 01 | JOHNSON, M | 1948-12-13 | 57 | YEARS | M | WHITE | HISPANIC OR LATINO | A | Drug A | A | Drug A | | USA |
| ABC12301002 | 01002 | 2006-01-15 | 2006-02-28 | 2006-01-15 | 2006-02-28 | 2006-01-04 | 2006-03-26 | 01 | JOHNSON, M | 1955-03-22 | 50 | YEARS | M | WHITE | NOT HISPANIC OR LATINO | P | Placebo | P | Placebo | | USA |
| ABC12301003 | 01003 | 2006-01-16 | 2006-03-19 | 2006-01-16 | 2006-03-19 | 2006-01-02 | 2006-03-19 | 01 | JOHNSON, M | 1938-01-19 | 68 | YEARS | F | BLACK OR AFRICAN AMERICAN | NOT HISPANIC OR LATINO | P | Placebo | P | Placebo | | USA |
| ABC12301004 | 01004 | | | | | 2006-01-07 | 2006-01-08 | 01 | JOHNSON, M | 1941-07-02 | | | M | ASIAN | NOT HISPANIC OR LATINO | | | | | SCREEN FAILURE | USA |
| ABC12302001 | 02001 | 2006-02-02 | 2006-03-31 | 2006-02-02 | 2006-03-31 | 2006-01-15 | 2006-04-12 | 02 | GONZALEZ, E | 1950-06-23 | 55 | YEARS | F | AMERICAN INDIAN OR ALASKA NATIVE | NOT HISPANIC OR LATINO | P | Placebo | P | Placebo | | USA |
| ABC12302002 | 02002 | 2006-02-03 | 2006-04-05 | 2006-02-03 | 2006-04-05 | 2006-01-10 | 2006-04-25 | 02 | GONZALEZ, E | 1956-05-05 | 49 | YEARS | F | NATIVE HAWAIIAN OR OTHER PACIFIC ISLANDER | NOT HISPANIC OR LATINO | A | Drug A | A | Drug A | | USA |

**要点解读**：
- Row 4（`01004`）为筛选失败：`RFSTDTC`、`RFENDTC`、`RFXSTDTC`、`RFXENDTC`、`AGE`、`AGEU`（注意：因为 `RFSTDTC` 为空无法用其算年龄时，若 CRF 也未采集则 `AGE`/`AGEU` 均空）、`ARM*`、`ACTARM*` 均空；但 `RFICDTC`、`RFPENDTC`、`ARMNRS = SCREEN FAILURE` 必须有值。
- Row 3（`01003`）`RFPENDTC = RFENDTC = RFXENDTC = 2006-03-19`，说明末次给药即末次参与。 原表 p.68 的 `AGE=68` 予以保留。若按本篇周岁算法，1938-01-19 出生者在 2006-01-16 为 **67 周岁**。p.63 允许按日期推导年龄，未限定唯一来源。

### Example 2：Run-in 试验 `DM + SE` 联表（筛败 vs 未分组 vs 随机未治疗）〔IG p.68–69〕

设计包含 `SCRN`（筛选）→ `RI`（导入期）→ 随机分配到 `A` 或 `B`。

**`dm.xpt`**（关键列）

| USUBJID | ARMCD | ARM | ACTARMCD | ACTARM | ARMNRS | ACTARMUD |
|---|---|---|---|---|---|---|
| 001 | A | Drug A | A | Drug A | | |
| 002 | B | Drug B | B | Drug B | | |
| 003 | | | | | SCREEN FAILURE | |
| 004 | | | | | NOT ASSIGNED | |
| 005 | A | Drug A | | | ASSIGNED, NOT TREATED | |

**`se.xpt`**（关键列）

| USUBJID | SESEQ | ETCD | ELEMENT | SESTDTC | SEENDTC |
|---|---|---|---|---|---|
| 001 | 1–3 | SCRN → RI → A | Screen → Run-In → Drug A | 2006-06-01 → 06-07 → 06-21 | 2006-06-07 → 06-21 → 07-05 |
| 002 | 1–3 | SCRN → RI → B | Screen → Run-In → Drug B | 2006-05-03 → 05-10 → 05-24 | 2006-05-10 → 05-24 → 06-07 |
| 003 | 1 | SCRN | Screen | 2006-06-27 | 2006-06-30 |
| 004 | 1–2 | SCRN → RI | Screen → Run-In | 2006-05-14 → 05-21 | 2006-05-21 → 05-26 |
| 005 | 1–2 | SCRN → RI | Screen → Run-In | 2006-05-14 → 05-21 | 2006-05-21 → 05-26 |

**要点解读**：同样在 `SE` 里没有进入治疗元素，`003`（筛败退出）填 `SCREEN FAILURE`、`004`（导入期退出未随机）填 `NOT ASSIGNED`、`005`（已随机但用药前退出）有 `ARMCD=A` 且填 `ASSIGNED, NOT TREATED`。

### Example 3：多阶段随机化 `DM + SE` 联表（截短代码例外）〔IG p.69〕

设计：第 1 阶段双盲随机 `A`/`B`，第 2 阶段按疗效分配开放期 `A`/`R`（`TA` 中的完整臂为 `AA`、`AR`、`BA`、`BR`）。

**`dm.xpt`**

| USUBJID | ARMCD | ARM | ACTARMCD | ACTARM | ARMNRS | ACTARMUD |
|---|---|---|---|---|---|---|
| 001 | AA | A-OPEN A | AA | A-OPEN A | | |
| 002 | **A** | **A** | **A** | **A** | | |
| 003 | AR | A-RESCUE | BR | B-RESCUE | | |

**`se.xpt`**

| USUBJID | SESEQ | ETCD | ELEMENT | SESTDTC | SEENDTC |
|---|---|---|---|---|---|
| 001 | 1–3 | SCRN → DBA → OA | Screen → Treatment A → Open Drug A | 2006-01-07 → 01-12 → 04-10 | 2006-01-12 → 04-10 → 07-05 |
| 002 | 1–2 | SCRN → DBA | Screen → Treatment A | 2006-02-03 → 02-10 | 2006-02-10 → 03-24 |
| 003 | 1–3 | SCRN → DBB → RSC | Screen → Treatment B → Rescue | 2006-02-22 → 03-01 → 06-27 | 2006-03-01 → 06-27 → 09-24 |

**要点解读**：
- `002` 在双盲期失访，未进入开放期第二次分配，故使用截短代码 **`A`**（不在 `TA` 中，属 **Assumption 4b** 合法例外，cSDRG 须注明）。
- `003` 第 1 阶段计划 `A` 实给 `B`，第 2 阶段计划并实给 `RESCUE`，故 `ARMCD = AR`、`ACTARMCD = BR`，两者均非空 ⇒ **`ARMNRS` 为空**。

### Example 4：多选高阶种族 + 细分种族 `DM + SUPPDM`〔IG p.70–74〕

受试者 `ABC789-010-047` 同时勾了 `ASIAN`（细分 `CHINESE`、`KOREAN`）与 `WHITE`（细分 `RUSSIAN`）。

**`dm.xpt`**

| USUBJID | SUBJID | RACE |
|---|---|---|
| ABC789-010-045 | 010-045 | `WHITE` |
| ABC789-010-046 | 010-046 | `ASIAN` |
| ABC789-010-047 | 010-047 | `MULTIPLE` |

**`suppdm.xpt`**（针对 `ABC789-010-047`）

| RDOMAIN | USUBJID | IDVAR | IDVARVAL | QNAM | QLABEL | QVAL | QORIG |
|---|---|---|---|---|---|---|---|
| DM | ABC789-010-047 | | | `RACE2` | Race 2 | `ASIAN` | CRF |
| DM | ABC789-010-047 | | | `RACE5` | Race 5 | `WHITE` | CRF |
| DM | ABC789-010-047 | | | `CRACE8` | Collected Race 8 | `CHINESE` | CRF |
| DM | ABC789-010-047 | | | `CRACE10` | Collected Race 10 | `KOREAN` | CRF |
| DM | ABC789-010-047 | | | `CRACE21` | Collected Race 21 | `RUSSIAN` | CRF |

### Example 5：中国民族细分 `DM + SUPPDM`〔IG p.74，中国项目必看〕

**`dm.xpt`**

| USUBJID | SUBJID | AGE | AGEU | SEX | RACE | ETHNIC |
|---|---|---|---|---|---|---|
| ABC789-010-045 | 010-045 | 20 | YEARS | M | `ASIAN` | `NOT HISPANIC OR LATINO` |
| ABC789-010-047 | 010-047 | 24 | YEARS | F | `ASIAN` | `NOT HISPANIC OR LATINO` |

**`suppdm.xpt`**

| RDOMAIN | USUBJID | IDVAR | IDVARVAL | QNAM | QLABEL | QVAL | QORIG |
|---|---|---|---|---|---|---|---|
| DM | ABC789-010-045 | | | `ETHNIC1` | Collected Ethnicity 1 | `HAN CHINESE` | CRF |
| DM | ABC789-010-047 | | | `ETHNIC1` | Collected Ethnicity 1 | `MIAO` | CRF |
| DM | ABC789-010-047 | | | `ETHNIC2` | Collected Ethnicity 2 | `ZHUANG` | CRF |

### Example 6：单选高阶种族 + 细分种族 `CRACEn`〔IG p.75–78〕

**`dm.xpt`**

| USUBJID | SUBJID | RACE |
|---|---|---|
| ABC789-010-001 | 010-001 | `ASIAN` |
| ABC789-010-002 | 010-002 | `BLACK OR AFRICAN AMERICAN` |
| ABC789-010-003 | 010-003 | `BLACK OR AFRICAN AMERICAN` |

**`suppdm.xpt`**

| RDOMAIN | USUBJID | IDVAR | IDVARVAL | QNAM | QLABEL | QVAL | QORIG |
|---|---|---|---|---|---|---|---|
| DM | ABC789-010-001 | | | `CRACE3` | Collected Race 3 | `JAPANESE` | CRF |
| DM | ABC789-010-002 | | | `CRACE5` | Collected Race 5 | `AFRICAN AMERICAN` | CRF |
| DM | ABC789-010-003 | | | `CRACE8` | Collected Race 8 | `BLACK` | CRF |

### Example 7：种族选 `OTHER` 与 `UNKNOWN`〔IG p.78–79〕

**`dm.xpt`**

| USUBJID | SUBJID | AGE | AGEU | SEX | RACE | ETHNIC |
|---|---|---|---|---|---|---|
| ABC789-010-047 | 010-047 | 24 | YEARS | F | `OTHER` | `HISPANIC OR LATINO` |
| ABC789-010-048 | 010-048 | 33 | YEARS | M | `UNKNOWN` | `HISPANIC OR LATINO` |

**`suppdm.xpt`**

| RDOMAIN | USUBJID | IDVAR | IDVARVAL | QNAM | QLABEL | QVAL | QORIG |
|---|---|---|---|---|---|---|---|
| DM | ABC789-010-047 | | | `RACEOTH` | Race, Other | `BRAZILIAN` | CRF |
| DM | ABC789-010-048 | | | `RACEREAS` | Race, Reason Details | `REFUGEE - DO NOT KNOW MY RACE` | CRF |

### Example 8（补充）：交叉早退 & 部分错药计划外治疗〔源自 IG Section 5.3 Ex1 & Ex2, p.82–84〕

**`dm.xpt`**（注：已修正原文表头 `BIRTHDTC` → `BRTHDTC`）

| USUBJID | SUBJID | 实际经过的 SE 元素 | ARMCD | ARM | ACTARMCD | ACTARM | ARMNRS | ACTARMUD |
|---|---|---|---|---|---|---|---|---|
| 789 | 001 | SCREEN → IV → ORAL → FOLLOWUP | IO | IV-ORAL | IO | IV-ORAL | | |
| 790 | 002 | SCREEN → **IV → ORAL** → FOLLOWUP | OI | ORAL-IV | IO | IV-ORAL | | |
| 791 | 003 | SCREEN → **IV**（提前退出，未进入 ORAL） | IO | IV-ORAL | **IO** | **IV-ORAL** | | |
| 456 | 103 | SCRN → DBA → **UNPLAN** (Drug B) → RSC | AR | A-Rescue | *(空)* | *(空)* | `UNPLANNED TREATMENT` | `Drug B dispensed for part of Drug A element` |

**要点解读**：
- `790`：计划先口服再静脉（`OI`），实际先静脉再口服（`IO`），因 `IO` 在 `TA` 中存在，故 `ACTARMCD = IO` 且 `ARMNRS` 空。
- `791`：计划 `IV-ORAL`，只完成 `IV` 即退出，但实际走过的部分**完全符合**计划臂，故 `ACTARMCD` 仍填 `IO`。
- `456`：双盲期前半用 Drug A、后半误发 Drug B，混合治疗**不匹配任何 `TA` 计划臂**，故 `ACTARMCD`/`ACTARM` 留空、`ARMNRS = UNPLANNED TREATMENT`、`ACTARMUD` 写清原因。

---

## 8. Spec 撰写与 SAS 编程派生实战手册

### 8.1 编写 DM Spec 的 5 张表必检清单

| Spec 工作表 | 必检项 |
|---|---|
| **`Datasets`** | Dataset=`DM`、Label=`Demographics`、Class=`SPECIAL PURPOSE`、Structure=`One record per subject`、Keys=`STUDYID, USUBJID`、Repeating=`No`。 |
| **`Variables`** | 32 列物理顺序严丝合缝（`COUNTRY` 在第 30 位）；`AGE`/`DMDY` 为 `Num` 其余全 `Char`；Core（Req 7 / Exp 17 / Perm 8）与 Role（尤其 `SUBJID`=Topic、`AGEU`=Variable Qualifier、`INVNAM`/`ARM`/`ACTARM`=Synonym Qualifier、10 个日期=Record Qualifier）逐列对齐。 |
| **`Methods`** | 写明 **`USUBJID` 首次分配及跨试验同人沿用规则**、**`RFSTDTC`/`RFENDTC` 申办方定义**、**`RFXSTDTC`/`RFXENDTC` 推导与回退规则**、**`RFPENDTC` 纳入/排除域清单**、**`AGE` 来源与周岁公式**、**`ARM*`/`ACTARM*`/`ARMNRS` 判定逻辑**、**`DMDY` 算法**。 |
| **`CodeLists`** | 绑定 `(NY)`/`(AGEU)`/`(SEX)`/`(RACE)`/`(ETHNIC)`/`(ARMNULRS)` 及 `COUNTRY`（ISO 3166-1 Alpha-3）；明确写出 **`DTHFL` 仅限 `Y`/空**、`AGEU`/`SEX`/`ETHNIC`/`NY` 为 `Extensible=No`。 |
| **`ValueLevel`（`SUPPDM`）** | 若生成 `SUPPDM`，逐一定义每个 `QNAM`（如 `RACEOTH`、`RACE1..n`、`CRACE1..n`、`ETHNIC1..n`）的 `QLABEL`、`QORIG`、长度及对应的 `CodeList`（避免 `ETHNIC1` 误挂封闭 `(ETHNIC)`）。 |

### 8.2 核心变量标准派生逻辑、边界条件与 Spec Methods 参考写法

| 变量 | 标准派生逻辑 / Spec Methods 写法 | 易踩工程坑 |
|---|---|---|
| `SUBJID` / `USUBJID` | `SUBJID` 字符读入并 `strip()`；首次分配常用 `USUBJID = catx('-', STUDYID, SITEID, SUBJID)`（或按申办方 SOP 确定）。**已知同一人参加多项试验时，应沿用既有 `USUBJID`**（§4.2.3 例：`ACME01` 受试者进入 `ACME14` 仍保留 `ACME01-05-001`）。 | `SUBJID` 若被 Excel/SAS 读成数值，`001` 变 `1`，导致失配；不同试验 `SUBJID` 相同不足以认定为同一人。 |
| `RFSTDTC` / `RFENDTC` | 在 Spec 中**明确声明口径**（例如：首次/末次研究用药，或随机化日/出组日）。若选首次用药，注意随机未用药者为空。 | 未写清“随机未给药者 `RFSTDTC` 取随机日还是留空”，导致后续 `--DY` 核查口径混乱。 |
| `RFXSTDTC` / `RFXENDTC` | 由 `EX`（排除未给药记录，如 `EXDOSE = 0` 且非安慰剂或 `EXOCCUR = 'N'` 的记录；仅保留实际暴露）：<br>• `RFXSTDTC = min(EXSTDTC)`（完整日期优先）；<br>• `RFXENDTC = max(coalescec(EXENDTC, EXSTDTC))`。 | **边界**：`EXENDTC` 缺失时必须回退用 `EXSTDTC`；注意比较日期时间字符串前确保为合法 ISO 8601 格式，且处理**部分日期**（如 `2024-03` 不能直接与 `2024-03-01` 盲目字典序比大小导致错误）。 |
| `RFCSTDTC` / `RFCENDTC` | 仅激发试验添加。从 `AG` 筛选激发剂记录：`min(AGSTDTC)` 与 `max(coalescec(AGENDTC, AGSTDTC))`。 | 普通药物临床试验**不要加**这两列（Perm）。 |
| `RFICDTC` | 优先取 `DS` 中 `DSDECOD = 'INFORMED CONSENT OBTAINED'`（或对应方案里程碑）的**最早** `DSSTDTC`；若多份知情（重签），取**首次签署日**。 | 误取重签知情日期覆盖了首次知情日，导致筛选期检查早于 `RFICDTC`。 |
| `RFPENDTC` | 取该受试者在提交锁库范围内**所有真实受试者参与/接触事件的最晚日期**。<br>• **✅ 应纳入**：`DS` 完成/退出/失访/随访日、`SV` 实际访视日、`EX`/`CM`/`AE` 起止日、`LB`/`VS`/`EG`/`PE` 实际采集日、`DTHDTC`（若死亡）。<br>• **❌ 应排除**：数据录入/修改/锁库日、未发生访视（`SVOCCUR='N'`）、未做检查（`--STAT='NOT DONE'`）日期、死后出具的尸检/报告日期（除非确属参与记录并有说明）。 | 混入“数据录入日”或“计划访视日”，导致 `RFPENDTC` 晚于死亡日期 `DTHDTC` 或出现未来日期！ |
| `DTHDTC` / `DTHFL` | 若 `DS`/`DD`/`AE` 任一确认死亡：`DTHFL = 'Y'`，`DTHDTC` 取临床确认死亡日期时间（ISO 8601）；未死亡两者均空。 | 死亡日期未知时漏填 `DTHFL = 'Y'`；或者给存活受试者误填 `DTHFL = 'N'`。 |
| `AGE` / `AGEU` | 优先用 CRF 收集的年龄（提取数字 + 标准 `AGEU`）；若需派生且 `BRTHDTC` 与 `RFSTDTC` 均为**完整 `YYYY-MM-DD` 日期**，计算精确周岁（见下方 SAS 代码）。`AGE` 空则 `AGEU` **必须置空**。 | ⚠️ **`floor((rfstdt - brthdt)/365.25)` 在闰年或生日当天可能差 1 岁**！推荐用月日比较法或 SAS `intck('year', brthdt, rfstdt, 'c')`。 |
| `ARM*` / `ACTARM*` / `ARMNRS` / `ACTARMUD` | ① `ARMCD`/`ARM` 取自随机化系统/CRF，并 `left join` `TA` 精确校验；<br>② `ACTARMCD`/`ACTARM` 按 `SE`/`EX` 实际经历的治疗元素比对 `TA` 得出；<br>③ 严格按 Assumption 4a-i~iv 赋值 `ARMNRS` 与 `ACTARMUD`。 | 在代码里手写 `ARM = "Drug A"` 而不是从 `TA` 表 lookup，导致大小写或空格与 `TA` 不一致触发 P21 Error。 |
| `DMDY` | 仅当 `DMDTC` 与 `RFSTDTC` 均不含 `/` 区间、通过整串 ISO 8601 正则校验并加 `??` 修饰符读入合法日历日时计算：`dm_dt - rf_dt + (dm_dt >= rf_dt)`。 | `DMDY` 出现 `0`；部分日期/区间/`2025-02-29`/`2024-03-01XYZ` 未校验就直接 `input(..., yymmdd10.)` 报错。 |

**SAS 精确周岁计算与 DM 收尾模板**：

```sas
/* 本例仅演示按出生日期推导年龄。若项目直接采集 AGE，另按采集规则处理。 */
data work.dm_derived;
    length ageu $20;
    set work.dm_input;
    call missing(age,ageu,dmdy);
    /* 1. 按完整日历日计算周岁 */
    /* 接受完整日历日期或含完整日期的时间戳，部分日期不补值。 */
if index(strip(brthdtc), '/') = 0 and prxmatch('/^\d{4}-\d{2}-\d{2}(T\d{2}(:\d{2}(:\d{2}(\.\d+)?)?)?(Z|[+-]\d{2}:\d{2})?)?$/', strip(brthdtc)) and index(strip(rfstdtc), '/') = 0 and prxmatch('/^\d{4}-\d{2}-\d{2}(T\d{2}(:\d{2}(:\d{2}(\.\d+)?)?)?(Z|[+-]\d{2}:\d{2})?)?$/', strip(rfstdtc)) then do;
    _brthdt = input(substr(strip(brthdtc), 1, 10), ?? yymmdd10.);
    _rfstdt = input(substr(strip(rfstdtc), 1, 10), ?? yymmdd10.);
    if not missing(_brthdt) and not missing(_rfstdt) then do;
        if _rfstdt < _brthdt then
            put 'WARNING: [DM_AGE] 出生日期晚于参考日期，年龄及单位留空待核。' usubjid=;
        else do;
            age = intck('year', _brthdt, _rfstdt, 'c');
            ageu = 'YEARS';
        end;
    end;
end;

/* 2. 联动兜底：AGE 缺失则 AGEU 必须为空 */
if missing(age) then call missing(ageu);

/* 3. 研究日计算（无第 0 天） */
if index(strip(dmdtc), '/') = 0 and prxmatch('/^\d{4}-\d{2}-\d{2}(T\d{2}(:\d{2}(:\d{2}(\.\d+)?)?)?(Z|[+-]\d{2}:\d{2})?)?$/', strip(dmdtc)) and index(strip(rfstdtc), '/') = 0 and prxmatch('/^\d{4}-\d{2}-\d{2}(T\d{2}(:\d{2}(:\d{2}(\.\d+)?)?)?(Z|[+-]\d{2}:\d{2})?)?$/', strip(rfstdtc)) then do;
    _dmdt = input(substr(strip(dmdtc), 1, 10), ?? yymmdd10.);
    _rfdt = input(substr(strip(rfstdtc), 1, 10), ?? yymmdd10.);
    if not missing(_dmdt) and not missing(_rfdt) then
        dmdy = _dmdt - _rfdt + (_dmdt >= _rfdt);
end;

    drop _brthdt _rfstdt _dmdt _rfdt;
run;

/* 4. 此为中间表。最终输出按项目 Spec 显式 KEEP，按 IG 3.4 规定的顺序、类型和标签建表。 */
/* 务必检查所有字符列无首尾空格、无非法制表符/换行符 */
```

---

## 9. 与其他域的跨表一致性勾稽矩阵

| 关联域 | 关键勾稽规则（QC 必查） |
|---|---|
| **所有受试者级域** | 所有域的 `USUBJID` 集合 ⊆ `DM.USUBJID`（无孤儿受试者）；`STUDYID` 全库一致。 |
| [[TA_试验臂]] | 除多阶段截短例外外，`DM.ARMCD`/`ARM` 及 `DM.ACTARMCD`/`ACTARM` 必须精确存在于 `TA` 且一一对应。 |
| [[SE_受试者元素]] | `SE` 的元素序列决定 `ACTARMCD`；`DM.RFXSTDTC = SE` 首个治疗元素的 `SESTDTC`；`DM.RFXENDTC` 通常等于 `SE` 末个治疗元素的 `SEENDTC`。 |
| [[EX_暴露]] | `DM.RFXSTDTC = min(EX.EXSTDTC)`；`DM.RFXENDTC = max(coalescec(EX.EXENDTC, EX.EXSTDTC))`；若 `EX` 有用药记录，`ACTARMCD` 或 `ACTARMUD` 不得双空。 |
| [[AG_操作剂]] | 激发试验中，`DM.RFCSTDTC = min(AG.AGSTDTC)`；`DM.RFCENDTC = max(coalescec(AG.AGENDTC, AG.AGSTDTC))`（限激发剂记录）。 |
| [[DS_处置]] | `DM.RFICDTC` 等于 `DS` 首次知情同意记录的 `DSSTDTC`；`SCREEN FAILURE` 等 `ARMNRS` 应与 `DS` 处置结果一致；死亡信息与 `DS` 一致。 |
| [[DD_死亡详情]] / [[AE_不良事件]] | `DM.DTHFL = 'Y'` 时，死亡日期 `DM.DTHDTC` 应与 `DD` / 致死性 `AE`（`AEOUT='FATAL'`）一致；`DM.RFPENDTC ≥ DM.DTHDTC`（若有异常须核查原因）。 |
| [[SV_受试者访视]] | `DM.RFPENDTC` 应 ≥ 该受试者所有**实际发生**访视的 `SVENDTC`/`SVSTDTC`。 |
| [[SUPP_补充限定]] | `SUPPDM` 的 `RDOMAIN='DM'`、`IDVAR=''`、`IDVARVAL=''`、`USUBJID ∈ DM.USUBJID`；`RACE=MULTIPLE` 时 `SUPPDM` 须有 `RACE1..n`；`RACE=OTHER` 时须有 `RACEOTH`。 |
| [[SC_受试者特征]] | 不属于 DM 标准的个人静态特征（吸烟史、学历等）放 SC。 |
| [[CO_评论]] | 关于受试者的自由文本评论放 CO（`RDOMAIN='DM'`，`IDVAR=''`）。 |
| ADaM `ADSL` | `ADSL` 继承 DM 全部核心属性，并额外承担人群标志（`ITTFL`/`SAFFL`/`PPSFL` 等）与分析分组（`TRT01P`/`TRT01A`）。 |

---

## 10. 常见错误清单 + Pinnacle 21 核查对照与 cSDRG 解释模板

**联合校验**　筛选失败和实际治疗偏离计划要分别判断。接受治疗但实际序列不属于任一计划臂时，记录 `ARMNRS=UNPLANNED TREATMENT`、实际用药描述 `ACTARMUD` 和真实首次、末次给药时间。FDA 2508.1 在这种情况下仍可能触发 SD1366、SD2237 和 SD1340。按随机、发药、EC、EX 和 SE 追溯，不能为消警删除暴露或清空随访事实。第 64–65 页 §5.2 假设 4a(iv) 要求在 ARMNRS 为 UNPLANNED TREATMENT 时描述实际用药。全体受试者都没有计划外治疗时，按第 23 页 §4.1.5 保留 ACTARMUD 预期空列，在 Define 中注明原因，并在 cSDRG 中回应 SD1149。筛选失败原因填在 ARMNRS。



> **联合检查**　全库一致性复核需按 STUDYID、USUBJID 检查 DS 中知情同意及处置记录、DD 死亡详情和 SE 结束时间。SD1204 应先核实随访范围和 RFPENDTC。ACTARMUD、ARMNRS、DTHFL、DTHDTC 无适用记录时可出现整列为空提示，不能给未发生死亡的受试者补死亡日期。

### 10.1 高频错误快速自查表

| 类别 | 典型错误 | 正确做法 |
|---|---|---|
| **身份** | 同一 `USUBJID` 在 DM 出现 2 行（多因换中心） | DM 唯一键 `STUDYID+USUBJID`，换中心保留 1 行，原中心放 `SUPPDM` |
| **身份** | 漏交筛选失败者，导致 AE/DS/SV 有孤儿 `USUBJID` | 所有提交了任意数据的受试者必须进 DM |
| **身份** | `SUBJID` 读成数值丢前导零；`SITEID` 为空 | 全程字符 `strip()`；`SITEID` 为 Req 必填 |
| **日期** | 用 `2024/03/01`、`01MAR2024` 或悬空 `T`；把部分日期硬补 `01` | 严格 ISO 8601；缺时间不拼 `T`；部分日期保持原样 |
| **日期** | 已用药者 `RFSTDTC`/`RFXSTDTC` 为空；`DMDY` 出现 `0` | 核查 EX 关联；研究日无第 0 天 |
| **日期** | `RFPENDTC` 混入数据录入日/计划访视日导致晚于死亡日 | 仅取实际参与/接触记录的最晚日期 |
| **死亡** | 死亡日期未知时漏填 `DTHFL='Y'`；存活者误填 `DTHFL='N'` | `DTHFL` 仅取 `'Y'` 或空 |
| **分组** | `ARMCD` 空但 `ARMNRS` 也空；或两者都有值却填了 `ARMNRS` | 严格遵守 Assumption 4a-i~iv |
| **分组** | 沿用 IG 3.2 旧习惯填 `ARMCD='SCRNFAIL'`/`'NOTTRT'` | 留空并改填 `ARMNRS`（`SCREEN FAILURE` / `ASSIGNED, NOT TREATED`） |
| **分组** | `ARMNRS='UNPLANNED TREATMENT'` 但 `ACTARMUD` 空 | 必须填入计划外实际治疗描述 |
| **分组** | 手拼 `ARM`/`ACTARM` 与 `TA` 大小写或空格不一致 | 统一从 `TA` 表关联匹配 |
| **CT** | `SEX='Male'`/`'男'`；`AGEU='YEAR'`；`COUNTRY='CN'`/`'US'` | 用 `M`/`F`、`YEARS`、`CHN`/`USA` |
| **CT** | `AGE` 为空但 `AGEU='YEARS'` | `AGE` 空则 `AGEU` 必空 |
| **CT** | 多选种族直接用逗号塞进 `RACE`（如 `ASIAN, WHITE`） | `RACE='MULTIPLE'`，分项进 `SUPPDM`（`RACE1`/`RACE2`） |
| **结构** | DM 塞入 `ITTFL`/`SAFFL` 或 `BMI` 等自定义列 | 人群标志进 `ADSL`；BMI 进 `VS`；其他额外列进 `SUPPDM` |
| **顺序** | 把 `COUNTRY` 放到 `SITEID` 旁边；Define 顺序与 `.xpt` 不同 | `COUNTRY` 在第 30 位（`ACTARMUD` 后、`DMDTC` 前） |

### 10.2 高频 Pinnacle 21（SDTMIG 3.4）核查提示与 cSDRG 说明模板

| 典型 P21 提示方向（参考 ID） | 常见触发原因 | 是真错吗？ / 标准处理与 cSDRG 话术 |
|---|---|---|
| `CT2001`（非可扩展码表值未命中；具体规则号与级别以目标 P21 规则库为准） | `DM.RACE` 使用了 `OTHER` 或 `MULTIPLE` | **IG 与 CT 已知冲突（可解释 Warning）**。确认 `SUPPDM` 已正确存放 `RACEOTH` / `RACE1..n` 后，在 cSDRG 写明：*"Per SDTMIG v3.4 Section 5.2 Assumption 6, 'MULTIPLE' / 'OTHER' was populated in DM.RACE with individual race values/free text stored in SUPPDM."* |
| 试验臂一致性检查点（`ARM`/`ARMCD` 不在 `TA` 中；具体规则号与级别以目标 P21 规则库为准） | ① 拼写不一致；② 多阶段随机化截短代码 | ① 若属拼写问题：**真错，修复**。<br>② 若属 Assumption 4b 多阶段退出：**合法例外**，在 cSDRG 引用 Section 5.2 Assumption 4b 说明截短规则。 |
| 受试者引用完整性检查点（子域 `USUBJID` 在 DM 中找不到；注：P21 经典规则中 `SD0083` 指 DM 内 `USUBJID` 重复，具体规则号以目标规则库为准） | 子域包含未纳入 DM 的受试者 | **真错，必改**。补齐 DM 记录或核查过滤口径。 |
| `RFSTDTC` 与治疗数据一致性检查点（`RFSTDTC` 为空但有治疗数据；具体规则号以目标 P21 规则库为准） | `EX` 有给药记录却未正确关联 `RFSTDTC` | **真错，必改**。排查 `EX` 匹配及部分日期逻辑。 |
| 暴露极值一致性检查点（`RFXSTDTC`/`RFXENDTC` 与 `EX` 不一致；具体规则号以目标 P21 规则库为准） | `EXENDTC` 缺失未回退 `EXSTDTC`，或未过滤未给药记录 | **真错，必改**。对齐 `EX` 实际暴露极值。 |
| 变量配对检查点（`AGE`/`AGEU` 不配对；具体规则号以目标 P21 规则库为准） | `AGE` 有值 `AGEU` 空，或 `AGE` 空 `AGEU` 有值 | **真错，必改**。严格保持两者同空或同非空。 |
| 变量元数据检查点（变量顺序或英文 Label 与 IG 3.4 / Define-XML 不一致；具体规则号以目标 P21 规则库为准） | 变量顺序（如 `COUNTRY` 位置）或英文 Label 与 IG/Define 不一致 | **真错，必改**。直接对照本文第 3.2 节逐字修正。 |

---

## 11. SDTMIG v3.4 vs v3.3 完整差异清单（含 Appendix E p.454–455）

| 变更项 | SDTMIG v3.3 | SDTMIG v3.4 | Spec 升级动作 |
|---|---|---|---|
| **新增标准变量** | 30 个标准变量 | 新增 **`RFCSTDTC`**、**`RFCENDTC`**（Perm，激发剂参考期），共 **32 个** | 激发试验在 `RFXENDTC` 后加入并关联 `AG`；普通研究不加。 |
| **`COUNTRY` 规范列** | CT 列标注 `ISO 3166-1 Alpha-3` | **CT 列清空**；CDISC Notes 改为 *“通常用 ISO 3166-1 Alpha-3；若监管机构另有要求（如 FDA），遵循其要求”* | 编写 Spec 时核对目标监管机构 TCG（FDA/NMPA）。 |
| **ISO 8601 格式描述** | 笼统写 `ISO 8601` | 全部日期列细化为 **`ISO 8601 datetime or interval`** | 同步更新 Variables Spec 格式列与 Define-XML。 |
| **Assumption 6 / 6a** | 未详述 `UNKNOWN` 与官方对照表链接 | ① 明确补充受试者不知/难民/收养等场景填 `RACE = "UNKNOWN"`；② 6a 指向官方 **`Racec-Ethnicc Codetable`** | 更新 `RACE` 映射文档及 `SUPPDM.RACEREAS` 说明。 |
| **Official Examples** | 旧版 Ex 2/3/4/5/8/10 | **大幅重构**：删除旧 Ex 2/3/4/5/8/10，新增/重写 **Ex 4–7** 以体现 CDASH → SDTM 连续性（含中国民族 Ex5 与 `OTHER`/`UNKNOWN` Ex7） | 按新版 Ex 4–7 规范 `CRACEn` / `ETHNICn` / `RACEOTH` / `RACEREAS` 命名。 |
| **数据集结构 / Key** | 一人一行、`STUDYID+USUBJID` | 不变 | 无需调整；TS 中更新 `SDTIGVER=3.4`、`SDTMVER=2.0`。 |

项目级全库版本差异见 [[10_版本差异_v3.3与v3.4]]。

---

## 12. 原文页码速查与进阶自测题

### 12.1 原文页码速查（`SDTMIG_v3.4.pdf`）

| 内容 | PDF 页码 |
|---|---|
| DM 变量规范表（Specification，32 变量） | 62–64 |
| DM Assumptions 1–4（中心、换中心、`BRTHDTC` 隐私、分组 4a/4b/4c） | 65–66 |
| DM Assumptions 5–10（禁人群标志、种族/6a、日期角色、追加变量、`RFSTDTC`、四对参考期） | 66–67 |
| Example 1（完整标准 DM，含筛败） | 68 |
| Example 2（Run-in 试验 `DM + SE`） | 68–69 |
| Example 3（多阶段分组截短代码 `DM + SE`） | 69 |
| Example 4（多选种族 + 细分 `CRACEn`，`DM + SUPPDM`） | 70–74 |
| Example 5（中国汉族/苗族/壮族 `ETHNICn`，`DM + SUPPDM`） | 74 |
| Example 6（单选大类 + 细分 `CRACEn`，`DM + SUPPDM`） | 75–78 |
| Example 7（`OTHER` / `UNKNOWN` 种族，`RACEOTH` / `RACEREAS`） | 78–79 |
| SE Example 1–2（交叉早退与混合错药 `UNPLANNED TREATMENT`） | 81–84 |
| 通用规则：4.1.4 排序 / 4.2.7.1 `Other, specify` / 4.2.8.3 `MULTIPLE` | 22 / 31–32 / 35 |
| Appendix E（v3.4 相对 v3.3 DM 修订历史） | 454–455 |

### 12.2 进阶自测题（10 题，点击展开答案）

> [!question]- 题 1：受试者随机到 Drug A，但药房全程发错给了 Drug B（B 在 TA 中）。`ARMNRS` 填什么？
> **留空。** `ARMCD=A`、`ACTARMCD=B`，两者都有值时 `ARMNRS` 必须为空（Assumption 4a-iii）。

> [!question]- 题 2：在 `dm.xpt` 官方物理顺序中，`COUNTRY` 排在第几位？在谁后面、谁前面？
> **第 30 位**（共 32 个标准变量）：排在 **`ACTARMUD` 之后、`DMDTC` 之前**（若追加 `DMXFN`/`VISIT*`，则在 `COUNTRY` 之后依次排列）。

> [!question]- 题 3：受试者已确认死亡但家属不知具体死亡日期，`DTHDTC` 与 `DTHFL` 怎么填？存活受试者的 `DTHFL` 填 `N` 吗？
> 死亡者：`DTHDTC` 留空，**`DTHFL = "Y"`**。存活者：**`DTHFL` 必须留空，严禁填 `"N"`**（尽管绑定 `(NY)` 代码表）。

> [!question]- 题 4：`DM` 里 10 个参考/出生/死亡日期变量的 Role 是 `Timing` 还是 `Record Qualifier`？DM 哪几个变量才是 `Timing`？
> 这 10 个日期全部是 **`Record Qualifier`**（Assumption 7）。DM 标准变量中真正的 `Timing` 只有 **`DMDTC` 和 `DMDY`**（若借用 `VISITNUM`/`VISIT`/`VISITDY`，它们也是 `Timing`）。

> [!question]- 题 5：多阶段随机化试验（完整臂 `AA`/`AR`/`BA`/`BR`）中，某受试者在完成第 1 阶段双盲治疗 A 后失访退出，未进入第 2 阶段分配。`ARMCD` 怎么填？算违反 `TA` 规则吗？
> `ARMCD = "A"`、`ARM = "A"`、`ACTARMCD = "A"`、`ACTARM = "A"`、`ARMNRS = ""`。**不算违反**，这是 **Assumption 4b** 唯一允许不在 `TA` 中的合法例外，须在 cSDRG 说明。

> [!question]- 题 6：中国受试者 CRF 登记为“苗族 + 壮族”，在兼顾 FDA/国际多中心提交时，`DM` 和 `SUPPDM` 怎么填？
> 按 IG 3.4 Example 5：`DM.RACE = "ASIAN"`，`DM.ETHNIC = "NOT HISPANIC OR LATINO"`；`SUPPDM` 新增两条（`IDVAR`/`IDVARVAL` 留空）：`QNAM="ETHNIC1"`, `QLABEL="Collected Ethnicity 1"`, `QVAL="MIAO"`；`QNAM="ETHNIC2"`, `QLABEL="Collected Ethnicity 2"`, `QVAL="ZHUANG"`。

> [!question]- 题 7：期中分析（Interim Analysis）锁库提交时，某受试者仍在随访中，预计 3 个月后才出组。`RFPENDTC` 填什么？
> 填**锁库时该受试者在数据库中任意一条真实参与/接触记录的最晚日期**，而不是未来预计出组日（Assumption 10d）。

> [!question]- 题 8：某项目没有收集 `AGE`，只收集了 `BRTHDTC` 和 `RFSTDTC`，且受试者出生日为 `1990-05-15`、`RFSTDTC` 为 `2024-05-15`。应该填 `AGE = 34` 吗？如果 `BRTHDTC = 1990-05`（部分日期）呢？
> 完整日期且正好满 34 岁生日：`AGE = 34`、`AGEU = "YEARS"`（用周年精确计算 `intck('year', d1, d2, 'c')`）。若为部分日期 `1990-05`：**无法准确推算周岁，`AGE` 与 `AGEU` 均须留空**（不可硬补 `01` 计算）。

> [!question]- 题 9：交叉试验 `IO` 臂受试者完成 `IV` 元素后提前退出，未进入 `ORAL` 元素。`ACTARMCD` 填 `I`、`IO` 还是留空？
> **填 `IO`**（`ACTARM = "IV-ORAL"`，`ARMNRS` 留空），因为其实际经历的部分完全符合计划臂序列（IG Section 5.3 Example 1, Subject 791）。

> [!question]- 题 10：申办方想在 `SUPPDM` 中添加 `QNAM = "SAFETY"` 标记安全性分析集，或者在 `DM` 里加一列 `BMI`，分别可以吗？
> **都不可以。** `SAFETY`/`ITT`/`PPROT`/`FULLSET`/`COMPLT` 被 Assumption 5 **明令禁止**放进 SDTM/SUPPDM，必须放 **ADaM `ADSL`**；`BMI` 是测量发现值，应放 **[[VS_生命体征]]**，DM 仅允许追加 `VISITNUM`/`VISIT`/`VISITDY`/`DMXFN` 4 列。

---

## 相关笔记

- [[CT_DM_国家与细分种族民族]]（配套码表：`COUNTRY`、`RACEC`、中国民族）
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
