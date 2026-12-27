---
title: SC 受试者特征（Subject Characteristics）
tags:
  - SDTM
  - SDTMIG34
  - 发现类
  - SC
  - Spec参考
category: 发现类域
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
related:
  - "[[00_SDTM教程总索引]]"
  - "[[DM_人口学]]"
  - "[[SS_受试者状态]]"
  - "[[SU_物质使用]]"
  - "[[MH_病史]]"
  - "[[OE_眼科检查]]"
  - "[[SV_受试者访视]]"
  - "[[TV_试验访视]]"
  - "[[SUPP_补充限定]]"
  - "[[RELREC_记录关系]]"
created: 2026-12-06
updated: 2026-12-20
---

# SC 受试者特征（Subject Characteristics）

> [!summary] 定位：写 SC Spec 的单点参考手册（无需再翻 IG 3.4）
> - SC 是 [[DM_人口学]] 的“**扩展补集**”，基于 **Findings（发现类）** 通用观察类构建，承载**其他域未收集的、与受试者本人相关的宽泛或社会经济特征**（如国籍来源、婚姻状况、教育程度、学生身份、估计胎龄、静息非变动的虹膜颜色等）。
> - **v3.4 重大范围扩展**：**Section 1.3（PDF p.8）明列 SC 支持随时间多次收集！** 结构由 v3.3 的“每受试者每特征一行”正式变更为 **`One record per characteristic per visit per subject.`**，新增 **`VISITNUM`、`VISIT`、`VISITDY`** 三个 Timing 变量，Primary Keys 扩展为 **`STUDYID, USUBJID, SCTESTCD, VISITNUM`**，并新增 **Example 2（多次估计胎龄，追加 `SCMETHOD`）** 与 **Example 3（多年研究每年重复收集婚姻状况与学生身份）**。
> - 本文档完整收录 **SDTMIG v3.4 Section 6.3.10（PDF 第 339–342 页）** 及引用章节（1.3 p.8 / 3.2.1 / 6.3.7.5 p.302）的全部元数据、**24 个标准变量逐字规范**（另说明官方 Example 2 借用的 `SCMETHOD`）、核心 CT 摘要、**3 条 Assumptions**、**3 个官方案例**、**Spec/SAS 实战与 P21/cSDRG 对照**。
> - Excel 可直接复制粘贴的 Spec 模板：[SC_Variables_IG34.csv](../11_Spec模板库/SC_Variables_IG34.csv)（24 个标准变量 + 1 个官方示例追加变量 `SCMETHOD`，UTF-8 with BOM）。

分类：发现类域 ｜ 总索引：[[00_SDTM教程总索引]] ｜ 相关：[[DM_人口学]]、[[SS_受试者状态]]、[[SU_物质使用]]、[[MH_病史]]、[[OE_眼科检查]]、[[SUPP_补充限定]]

---

## 1. SC 定位与边界（放什么 / 不放什么）

**核心定义（IG 3.4 §6.3.10）**：*"A findings domain that contains subject-related data not collected in other domains."* —— 装“其他域没装的、与受试者本人有关的数据”，作为 DM 固定人口学结构之外的垂直扩展容器。

> [!important] 纠正一个常见误区：v3.4 中 SC **已经支持随时间重复收集**！
> 旧版（v3.3 及更早）教科书常说“SC 只收一次、会变化就必须进 SS”。但在 **SDTMIG v3.4** 中：
> - Section 1.3（p.8）明确声明：*"Expanded the scope of the SC domain to support collection over time."*
> - Example 3 直接在 SC 中每年重复记录同一受试者的 **`MARISTAT`（Marital Status）** 和 **`STDNTIND`（Student Indicator）**，展示随时间的变化！
> - 因此选 **SC** 还是 **SS**，不再只看“问一次还是问多次”，而要看**内容本质与 CT 归属**：
>   - **社会经济/人口学扩展/个体固有或长期背景特征**（即便跨年重采，如婚姻状况、学生身份、教育水平、多次估计的胎龄）→ **SC**；
>   - **为监测是否发生临床/状态转归而周期性评估的“一般状态特征”**（如生存状态 `SURVSTAT`）→ **[[SS_受试者状态]]**。

| ✅ 放 SC | ❌ 不放 SC（应放哪里） | 边界说明 |
|---|---|---|
| 国籍来源（`NATORIG`）、婚姻状况（`MARISTAT`）、学生身份（`STDNTIND`） | 出生日期、年龄、性别、种族、族裔、研究中心国家（`BRTHDTC`/`AGE`/`SEX`/`RACE`/`ETHNIC`/`COUNTRY`） → [[DM_人口学]] | DM 6 大固定人口学变量**严禁**在 SC 重复（细分种族/中国民族等走 `SUPPDM`） |
| 教育程度（`EDLEVEL`）、职业/就业状态（`EMPLOY`）、虹膜颜色（`EYECLR`，不预期随试验药物变化时） | 研究期间预期受药物影响的虹膜颜色/眼科检查 → [[OE_眼科检查]] | IG 3.4 §6.3.7.5（p.302）明文规定：若预期不会变化，虹膜颜色进 SC；若预期药物可能改变，进 OE |
| 胎儿/婴儿的估计胎龄（`EGESTAGE`，IG 3.4 Ex2；注意非生殖系统检查） | 烟、酒、咖啡因、滥用药物的**暴露使用情况**（种类、剂量、频率、起止时间） → [[SU_物质使用]] | ⚠️ 某些 CT 版本存在 `SMOKSTAT` 等静态分类，若项目同时收集吸烟量/频率/起止史，优先归入 SU 并避免与 SC 重复 |
| 需随访视记录的多年重采特征（如年度 `MARISTAT`、`STDNTIND`） | 生存状态等周期性一般状态评估（`SURVSTAT`） → [[SS_受试者状态]] | 按 `(SCTESTCD)` vs `(SSTESTCD)` CT 归属区分 |
| 关联人员（Associated Person，如母亲入组研究中的婴儿）的特征 | 关联人员若作为非受试者（AP）提交 → `APSC` 域（IG 3.4 Ex2 提及） | 使用 `APID`、`RSUBJID`、`SREL` 替代 `USUBJID` |
| | 既往病史、手术史、疾病家族史 → [[MH_病史]] | 属事件类病史，非受试者特征 |
| | 身高、体重、血压、实验室检验 → [[VS_生命体征]]、[[LB_实验室检查]] | 专属测量/检验域 |
| | 成套标准化问卷/量表 → [[QS_问卷]] | 属 QRS 家族 |
| | 分析人群标志（ITT/FAS/SAFFL）与派生分组（如年龄分组） → ADaM `ADSL` | 派生分析变量不进 SDTM |

---

## 2. 数据集级元数据与物理结构（Datasets Spec 直接抄）

| 元数据属性 | 标准取值 | 备注 |
|---|---|---|
| Dataset Name | `SC` | 域缩写大写 |
| Filename | `sc.xpt` | SAS Transport V5 文件名小写 |
| Dataset Label | `Subject Characteristics` | ≤40 字符 |
| Class | `FINDINGS` | 发现类 |
| Structure | `One record per characteristic per visit per subject.` | **v3.4 更新**（v3.3 无 `per visit`） |
| Purpose | `Tabulation` | 制表数据集 |
| Repeating | `Yes` | 多特征及（v3.4）多访视重复 |
| IsReferenceData | `No` | 受试者级数据 |
| Primary Keys（IG 3.4 §3.2.1） | `STUDYID`, `USUBJID`, `SCTESTCD`, `VISITNUM` | **v3.4 新增 `VISITNUM`**（同访视多估计时用 `SCSEQ` / `SCMETHOD` 区分） |
| 是否有 `--SEQ` | **有**，`SCSEQ`（`Num`, `Req`） | 受试者内唯一 |
| 配套数据集 | `SUPPSC`（`suppsc.xpt`） | 有补充非标限定词时生成 |
| 标准变量总数 | **24 个**（v3.3 为 21 个：**`+VISITNUM`、`+VISIT`、`+VISITDY`**） | **Req 6 / Exp 2 / Perm 16**；**Char 18 / Num 6**（`SCSEQ`, `SCSTRESN`, `VISITNUM`, `VISITDY`, `TAETORD`, `SCDY` 为 Num） |
| 变量前缀 | `SC` | 除 `STUDYID`/`DOMAIN`/`USUBJID`/`VISITNUM`/`VISIT`/`VISITDY`/`TAETORD`/`EPOCH` 外 |
| 官方示例借用追加变量 | `SCMETHOD`（来自 Findings 通用变量 `--METHOD`） | Assumption 3 **未**禁用 `--METHOD`；IG 3.4 Example 2 实际使用 |

> [!tip] 为什么 `SCDTC` 和 `VISITNUM` 都是 **Perm**？
> 尽管 SC 在 v3.4 支持随访视重复收集，但仍有大量传统研究只在筛选期收一次婚姻状况/国籍来源，甚至未记录精确采集日期。因此 `SCDTC` 与 `VISITNUM`/`VISIT`/`VISITDY` 均保持 **Perm**（不像 `SS` 为 `Exp`）。**实务建议**：只要数据存在采集日期或访视归属，一律填齐 `SCDTC` 与 `VISITNUM`/`VISIT`，否则跨访视重采时无法区分记录时点。

---

## 3. 24 个标准变量全量规范表（Variables Spec 直接抄）

### 3.1 功能分组速记导航（4 组共 24 个标准变量）

| 分组 | 包含变量 | 数量 |
|---|---|---:|
| ① 标识类（Identifier） | `STUDYID`、`DOMAIN`、`USUBJID`、`SCSEQ`、`SCGRPID`、`SCSPID` | 6 |
| ② 主题与分类（Topic / Synonym / Grouping） | `SCTESTCD`、`SCTEST`、`SCCAT`、`SCSCAT` | 4 |
| ③ 结果与状态（Result / Variable / Record Qualifier） | `SCORRES`、`SCORRESU`、`SCSTRESC`、`SCSTRESN`、`SCSTRESU`、`SCSTAT`、`SCREASND` | 7 |
| ④ 访视与时间（Timing） | **`VISITNUM`**、**`VISIT`**、**`VISITDY`**、`TAETORD`、`EPOCH`、`SCDTC`、`SCDY` | 7 |

### 3.2 官方物理顺序 24 变量逐字规范表（IG v3.4 §6.3.10，PDF p.340–341）

> 写 Excel Spec 想整列复制粘贴？直接打开：[SC_Variables_IG34.csv](../11_Spec模板库/SC_Variables_IG34.csv)（UTF-8 with BOM，Windows Excel 双击不乱码；末尾另附官方 Ex2 使用的 `SCMETHOD`）。

| # | Variable Name | 官方 Variable Label | Type | CT / Codelist / Format¹ | Role | Core | Spec 常用 Origin | 中文释义与 CDISC Notes 细则 |
|--:|---|---|---|---|---|---|---|---|
| 1 | `STUDYID` | Study Identifier | Char | — | Identifier | **Req** | Protocol | 研究唯一编号；全库所有域完全一致。 |
| 2 | `DOMAIN` | Domain Abbreviation | Char | `SC` | Identifier | **Req** | Assigned | 两字符域缩写，固定填 `"SC"`。 |
| 3 | `USUBJID` | Unique Subject Identifier | Char | — | Identifier | **Req** | Derived | 跨该产品所有研究及申报的全局唯一受试者编号；须存在于 `DM`。 |
| 4 | `SCSEQ` | Sequence Number | **Num** | — | Identifier | **Req** | Derived | 域内受试者级唯一序号，可为任意有效数字。 |
| 5 | `SCGRPID` | Group ID | Char | — | Identifier | Perm | Derived / Assigned | 把同一受试者的一组相关记录串起来（如多选特征拆分或同类题组）。 |
| 6 | `SCSPID` | Sponsor-Defined Identifier | Char | — | Identifier | Perm | Assigned / CRF | 申办方参考编号（可为 CRF 预印行号或运营数据库标识）。 |
| 7 | `SCTESTCD` | Subject Characteristic Short Name | Char | `(SCTESTCD)` | **Topic** | **Req** | Assigned / CRF | 特征短名，≤8 字符、不能以数字开头、仅含字母/数字/下划线。IG 示例：`"MARISTAT"`、`"NATORIG"`（Ex2/Ex3 另有 `"EGESTAGE"`、`"STDNTIND"`）。 |
| 8 | `SCTEST` | Subject Characteristic | Char | `(SCTEST)` | **Synonym Qualifier** | **Req** | Assigned / CRF | 特征全名，≤40 字符，与 `SCTESTCD` 一一对应。IG 示例：`"Marital Status"`、`"National Origin"`。 |
| 9 | `SCCAT` | Category for Subject Characteristic | Char | `*` | Grouping Qualifier | Perm | Assigned / CRF | 特征大类（如 `"PREGNANCY-RELATED FINDINGS"`、`"SOCIOECONOMIC"`）。 |
| 10 | `SCSCAT` | Subcategory for Subject Characteristic | Char | `*` | Grouping Qualifier | Perm | Assigned / CRF | `SCCAT` 的进一步细分。 |
| 11 | `SCORRES` | Result or Finding in Original Units | Char | — | Result Qualifier | **Exp** | CRF | 原始收集的受试者特征结果（原样保留写法，如 `"UNITED STATES"`）。 |
| 12 | `SCORRESU` | Original Units | Char | `(UNIT)` | Variable Qualifier | Perm | CRF | `SCORRES` 的原始单位（数值型特征如 `"DAYS"` 才填；分类特征留空）。 |
| 13 | `SCSTRESC` | Character Result/Finding in Std Format | Char | — | Result Qualifier | **Exp** | Derived / CRF | 从 `SCORRES` 复制或标准化后的字符结果（如 `"USA"`、`NONE`/`NEG`/`NEGATIVE` → `"NEGATIVE"`）；数值结果也须同步存为字符形式。 |
| 14 | `SCSTRESN` | Numeric Result/Finding in Standard Units | **Num** | — | Result Qualifier | Perm | Derived | 数值型特征的标准数值结果（如胎龄 `100`）；从 `SCSTRESC` 复制为数值型。 |
| 15 | `SCSTRESU` | Standard Units | Char | `(UNIT)` | Variable Qualifier | Perm | Derived / CRF | 配合 `SCSTRESC`/`SCSTRESN` 的标准单位（如 `"DAYS"`）。 |
| 16 | `SCSTAT` | Completion Status | Char | `(ND)` | Record Qualifier | Perm | CRF | 指示该测量/评估未执行（`"NOT DONE"`）；`SCORRES` 有值时必须为空。 |
| 17 | `SCREASND` | Reason Not Performed | Char | — | Record Qualifier | Perm | CRF | 未获得结果的原因（如 `"Subject refused"`），与 `SCSTAT="NOT DONE"` 配套。 |
| 18 | `VISITNUM` | Visit Number | **Num** | — | **Timing** | Perm | Assigned / CRF | **v3.4 新增**：访视编号（数值型，用于排序；计划外可用小数如 `13.1`）。 |
| 19 | `VISIT` | Visit Name | Char | — | **Timing** | Perm | Assigned / CRF | **v3.4 新增**：方案定义的访视名称，须与 [[TV_试验访视]]/[[SV_受试者访视]] 一致。 |
| 20 | `VISITDY` | Planned Study Day of Visit | **Num** | — | **Timing** | Perm | Assigned / Derived | **v3.4 新增**：基于 `DM.RFSTDTC` 的计划访视研究日（计划外访视留空）。 |
| 21 | `TAETORD` | Planned Order of Element within Arm | **Num** | — | **Timing** | Perm | Derived | 所属 Element 在受试者试验臂内的计划顺序号。 |
| 22 | `EPOCH` | Epoch | Char | `(EPOCH)` | **Timing** | Perm | Derived | 评估/收集开始日期所属的试验阶段（须与 `TA`/`SE` 匹配）。 |
| 23 | `SCDTC` | Date/Time of Collection | Char | `ISO 8601 datetime or interval` | **Timing** | Perm | CRF | 收集日期时间（ISO 8601，v3.4 细化标注）；实务强烈建议填写。 |
| 24 | `SCDY` | Study Day of Examination | **Num** | — | **Timing** | Perm | Derived | 收集日相对 `DM.RFSTDTC` 的研究日（整数，无第 0 天；部分日期不计算）。 |

> **IG 原文表注说明**：¹ `*` 表示可能受控术语约束；`(CODELIST)` 表示绑定 CDISC/NCI 官方代码表；`ISO 8601 datetime or interval` 为 v3.4 细化格式标注。
> **官方 Example 2 追加变量提示**：`SCMETHOD`（Label: `Method of Test or Examination`，Char，CT: `(METHOD)`，Role: Record Qualifier，Core: Perm）——插入位置在 `SCREASND` 之后、`VISITNUM` 之前（按 Record Qualifier 区在 Timing 区之前的顺序规则）。

---

## 4. 受控术语（CT）与 `SC Codetable` 摘要

| # | Codelist Name | NCI Code | 对应 SC 变量 | 典型/官方 Submission Value 示例 | 硬约束与避坑 |
|--:|---|---|---|---|---|
| 1 | `DOMAIN` | `C66734` | `DOMAIN` | `SC` | 本域固定值 `SC` |
| 2 | `SCTESTCD` | `C74559` | `SCTESTCD` | IG 原文：`NATORIG`、`MARISTAT`、`EGESTAGE`、`STDNTIND`<br>常见（**核对当期 CT**）：`EDLEVEL`、`EMPLOY`、`EYECLR`、`SMOKSTAT` | ≤8 字符大写无空格；**优先取 CT 已有值**。⚠️ 若研究收集吸烟详情（频次/量），归入 [[SU_物质使用]] 而非用 `SMOKSTAT` 重复 |
| 3 | `SCTEST` | `C103330` | `SCTEST` | IG 原文：`National Origin`、`Marital Status`、`Estimated Gestational Age`、`Student Indicator` | 与 `SCTESTCD` 严格一一对应，≤40 字符 |
| 4 | `UNIT` | `C71620` | `SCORRESU`、`SCSTRESU` | `DAYS`、`YEARS` | 仅数值特征填；区分大小写 |
| 5 | `ND` | `C66789` | `SCSTAT` | `NOT DONE` | 非可扩展；有结果时必空 |
| 6 | `EPOCH` | `C99079` | `EPOCH` | `SCREENING`、`TREATMENT`、`FOLLOW-UP` | 详见 [[CT_通用_基础受控术语]] |

> [!important] `SC Codetable`（Assumption 2）
> `SCTESTCD`/`SCTEST` 与**各自响应值 codelist**（如婚姻状况对应的编码表、国籍来源对应的国家代码等）之间的配对关系发布在官方 **`SC Codetable`** 中（[CDISC Controlled Terminology](https://www.cdisc.org/standards/terminology/controlled-terminology)）。写 Spec 时须下载项目锁定日期的 `SC Codetable` 逐项核对，切勿把不同 `SCTESTCD` 的响应值混用或自造编码。

---

## 5. IG 3.4 官方 3 条 Assumptions 逐条精讲（PDF p.341）

1. **Assumption 1（定位与跨时间收集）**：SC 基于 Findings 通用观察类，是固定人口学数据（DM：出生日期、年龄、性别、种族、族裔、国家）的扩展，包括社会经济或其他宽泛特征。**“Subject characteristics may be collected periodically over time.”** 典型例子包括教育程度、婚姻状况与国籍来源。
2. **Assumption 2（`SC Codetable`）**：部分 SC 检测项与其响应值 codelist 的绑定关系在官方 **`SC Codetable`** 中说明。
3. **Assumption 3（可追加与一般不使用的 Findings 限定词）**：可向 SC 追加任意 Identifier、Timing 或 Findings 通用观察类限定词（如 Ex2 追加的 `SCMETHOD`），但以下 **22 个**限定词**一般不应在 SC 中使用**：
   - `--MODIFY`、`--POS`、`--BODSYS`、`--ORNRLO`、`--ORNRHI`、`--STNRLO`、`--STNRHI`、`--STNRC`、`--NRIND`、`--RESCAT`、`--XFN`、`--NAM`、`--LOINC`、`--SPEC`、`--SPCCND`、`--BLFL`、`--LOBXFL`、`--FAST`、`--DRVFL`、`--TOX`、`--TOXGR`、`--SEV`。

> [!tip] 留意清单里**没有** `--METHOD`！
> 正因为 Assumption 3 未禁用 `--METHOD`，IG 3.4 Example 2 才能合法追加 **`SCMETHOD`**（用于记录“末次月经史 / 超声 / Ballard 评分”三种胎龄估算方法）。此外也注意：**不要**在 SC 中强塞 `--BLFL`/`--LOBXFL` 或参考范围变量。

---

## 6. 核心难点深度剖析

### 6.1 混合单位结果禁止直接写进 `SCORRES`（Ex2 规则）
IG 3.4 p.342 明确提醒：胎龄常以“**20 周 5 天**”这种混合单位（mixed units）表述或采集，但 **SDTM 不支持单条 Findings 记录同时带两种单位**。因此必须在 ETL 阶段统一换算成单一单位（例如天数：`20×7+5 = 145 DAYS`），存入 `SCORRES="145"`、`SCORRESU="DAYS"`、`SCSTRESC="145"`、`SCSTRESN=145`、`SCSTRESU="DAYS"`（若需保留原始混合文本供审计溯源，可放 `SUPPSC` 或在 Spec/cSDRG 中说明转换算法）。

### 6.2 多选特征怎么建模？
同一受试者、同一特征（如语言或民族补充属性）允许勾选多个选项时：
- **禁止**把多值用逗号/分号拼接进同一条 `SCORRES`；
- 应拆分为多条记录并用 `SCGRPID` 串联，或通过 [[SUPP_补充限定]]（`SUPPSC`）保存（注意若存在同一 `VISITNUM` 相同 `SCTESTCD` 多行，须核查 Primary Key 唯一性说明并确保 `SCSEQ` 唯一）。

### 6.3 与 `DM`、`SU`、`OE`、`SS` 的快速判定决策表
- **DM 已有标准列？**（`AGE`/`BRTHDTC`/`SEX`/`RACE`/`ETHNIC`/`COUNTRY`）→ 仅放 **DM**（细化多选种族等放 `SUPPDM`）。
- **烟/酒/咖啡因/药物使用暴露？** → **[[SU_物质使用]]**（勿与 `SCTESTCD=SMOKSTAT` 双重提交）。
- **虹膜颜色？** → 研究期预期不随药变 → **SC**；预期药物可能改变 → **[[OE_眼科检查]]**（IG 3.4 §6.3.7.5）。
- **生存状态等临床周期状态？** → **[[SS_受试者状态]]**。
- **其余受试者宽泛/社会经济属性（可单次亦可多年重采）？** → **SC**。

---

## 7. IG 3.4 官方 3 个 Examples 全量精编（PDF p.341–342）

### 7.1 Example 1：一次性收集（国籍来源与婚姻状况标准化）
展示每人仅收集一次的特征：`SCORRES` 保留原始写法，`SCSTRESC` 统一标准编码（如 `UNITED STATES` → `USA`）。

| Row | STUDYID | DOMAIN | USUBJID | SCSEQ | SCTESTCD | SCTEST | SCORRES | SCSTRESC | SCDTC |
|--:|---|---|---|--:|---|---|---|---|---|
| 1 | ABC | SC | ABC-001-001 | 1 | NATORIG | National Origin | UNITED STATES | USA | 1999-06-19 |
| 2 | ABC | SC | ABC-001-001 | 2 | MARISTAT | Marital Status | DIVORCED | DIVORCED | 1999-06-19 |
| 3 | ABC | SC | ABC-001-002 | 1 | NATORIG | National Origin | CANADA | CAN | 1999-03-19 |
| 4 | ABC | SC | ABC-001-002 | 2 | MARISTAT | Marital Status | MARRIED | MARRIED | 1999-03-19 |
| 5 | ABC | SC | ABC-001-003 | 1 | NATORIG | National Origin | USA | USA | 1999-05-03 |
| 6 | ABC | SC | ABC-001-003 | 2 | MARISTAT | Marital Status | NEVER MARRIED | NEVER MARRIED | 1999-05-03 |
| 7 | ABC | SC | ABC-001-201 | 1 | NATORIG | National Origin | JAPAN | JPN | 1999-06-14 |
| 8 | ABC | SC | ABC-002-001 | 2 | MARISTAT | Marital Status | WIDOWED | WIDOWED | 1999-06-14 |

> [!note] 原文疑问提示
> IG 3.4 PDF p.341 Example 1 第 7–8 行 `USUBJID` 原文印作 `ABC-001-201`（`SCSEQ=1`）和 `ABC-002-001`（`SCSEQ=2`）。注意：不能仅因出现 `1`、`2` 就认定受试者号印错或强行合并两人（§4.2.3）；实际提交中只需保证**同一受试者内** `SCSEQ` 唯一（不必从 1 连续编号）。

### 7.2 Example 2（v3.4 新增重点）：同一特征多次记录 + 追加 `SCMETHOD` + `VISITNUM`
婴儿为研究受试者（若婴儿是母亲研究中的关联人，则改用 **`APSC`** 域并用 `APID`/`RSUBJID`/`SREL`）。展示同一受试者不同访视、不同方法估算的 `EGESTAGE`（混合单位统一换算为 `DAYS`）。

| Row | STUDYID | DOMAIN | USUBJID | SCSEQ | SCTESTCD | SCTEST | SCCAT | SCORRES | SCORRESU | SCSTRESC | SCSTRESN | SCSTRESU | SCMETHOD | VISITNUM | SCDTC | SCDY |
|--:|---|---|---|--:|---|---|---|---|---|---|--:|---|---|--:|---|--:|
| 1 | ABC-123 | SC | 101 | 1 | EGESTAGE | Estimated Gestational Age | PREGNANCY-RELATED FINDINGS | 100 | DAYS | 100 | 100 | DAYS | MENSTRUAL HISTORY | 10 | 2017-03-02 | 196 |
| 2 | ABC-123 | SC | 101 | 2 | EGESTAGE | Estimated Gestational Age | PREGNANCY-RELATED FINDINGS | 135 | DAYS | 135 | 135 | DAYS | ULTRASOUND | 11 | 2017-04-01¹ | 226 |
| 3 | ABC-123 | SC | 101 | 3 | EGESTAGE | Estimated Gestational Age | PREGNANCY-RELATED FINDINGS | 265 | DAYS | 265 | 265 | DAYS | BALLARD | 13.1 | 2017-06-10¹ | 297² |

> ¹ 注：IG 3.4 PDF p.342 原文排版误印为 `20-17-04-01` 和 `20-17-06-10`，上表已按合法 ISO 8601 更正为 `2017-04-01`、`2017-06-10`。原文亦提醒：本例中的部分 `METHOD` 值在当时未必已全部收录于 `(METHOD)` codelist，实务须核对当期 CT。  
> ² 注：前两行均反推出同一参考日 `RFSTDTC = 2016-08-19`；若前两行日期与参考日无误，2017-06-10 距 2017-04-01 为 70 天，精确复算 `SCDY` 应为 **`296`**（226 + 70 = 296），而非原例印出的 `297`。

### 7.3 Example 3（v3.4 新增重点）：多年随访重复收集婚姻状况与学生身份
展示同一受试者在 3 年间每年收集一次 `MARISTAT` 与 `STDNTIND` 的纵向变化（直接验证 v3.4 范围扩展）。

| Row | STUDYID | DOMAIN | USUBJID | SCSEQ | SCTESTCD | SCTEST | SCORRES | SCSTRESC | SCDTC | SCDY |
|--:|---|---|---|--:|---|---|---|---|---|--:|
| 1 | ABC123 | SC | 305 | 1 | MARISTAT | Marital Status | NEVER MARRIED | NEVER MARRIED | 2012-01-14 | -2 |
| 2 | ABC123 | SC | 305 | 2 | STDNTIND | Student Indicator | Y | Y | 2012-01-14 | -2 |
| 3 | ABC123 | SC | 305 | 3 | MARISTAT | Marital Status | DOMESTIC PARTNER | DOMESTIC PARTNER | 2013-01-22 | 374 |
| 4 | ABC123 | SC | 305 | 4 | STDNTIND | Student Indicator | Y | Y | 2013-01-22 | 374 |
| 5 | ABC123 | SC | 305 | 5 | MARISTAT | Marital Status | MARRIED | MARRIED | 2014-01-16 | 734 |
| 6 | ABC123 | SC | 305 | 6 | STDNTIND | Student Indicator | N | N | 2014-01-16 | 734 |

> ¹ 注：IG 3.4 p.342 原文将 Row 3–4/5–6 的 `SCDY` 印为 `374`/`734`；按 2012 闰年无第 0 天公式由 `RFSTDTC=2012-01-16` 精确计算应为 `373`/`732`，属官方示例算术小误。

---

## 8. Spec 撰写与 SAS 编程派生实战手册

### 8.1 Spec 关键字段填写口径
- **`Origin`**：`SCTESTCD`/`SCTEST` 通常为 `Assigned`（或 `CRF`）；`SCORRES`/`SCORRESU`/`SCSTAT`/`SCREASND`/`SCDTC` 为 `CRF`；`SCSTRESC`/`SCSTRESN`/`SCSTRESU`/`SCDY`/`EPOCH`/`SCSEQ` 为 `Derived`。
- **`Define-XML` VLM（值级元数据）**：因不同 `SCTESTCD` 的结果数据类型不同（`MARISTAT` 为字符、`EGESTAGE` 为数值带单位），**强烈建议**对 `SCORRES`/`SCSTRESC` 基于 `SCTESTCD` 配置 **Value-Level Metadata（VLM）**，分别绑定各自的响应 codelist 与单位限制。

### 8.2 SAS 纵向构造 `SC` 核心代码示例（含 `VISITNUM`、`NOT DONE` 与混合类型安全处理）

```sas
/* 假设 raw_sc 已完成纵向展开，每行一条原始特征记录；已关联 dm.rfstdtc */
data sc_base;
    length STUDYID $20 DOMAIN $2 USUBJID $40
           SCTESTCD $8 SCTEST $40 SCCAT $40
           SCORRES SCSTRESC $200 SCORRESU SCSTRESU $20
           SCSTAT $8 SCREASND $200 VISIT $40 SCDTC $40;
    merge raw_sc(in=a) dm(keep=USUBJID RFSTDTC);
    by USUBJID;
    if a;

    DOMAIN = "SC";

    /* 原始结果与标准化示例：仅保留原值，标准值独立映射 */
    select (upcase(SCTESTCD));
        when ("NATORIG") do;
            SCTEST = "National Origin";
            if upcase(SCORRES) = "UNITED STATES" then SCSTRESC = "USA";
            else if upcase(SCORRES) = "CANADA" then SCSTRESC = "CAN";
            else SCSTRESC = upcase(strip(SCORRES));
        end;
        when ("MARISTAT") do;
            SCTEST = "Marital Status";
            SCSTRESC = upcase(strip(SCORRES));
        end;
        when ("EGESTAGE") do;
            SCTEST = "Estimated Gestational Age";
            /* 假设已在 raw_sc 将周+天统一换算为天，避免混合单位 */
            call missing(scstresn,scstresu);
            SCSTRESC = strip(SCORRES);
            if not missing(SCSTRESC) then do;
                SCSTRESN = input(SCSTRESC, ?? best.);
                if not missing(scstresn) then scstresu="DAYS";
                else put 'WARNING: 孕龄未转换成天，请核实原结果。' usubjid= scorres=;
            end;
        end;
        otherwise;
    end;

    /* NOT DONE 互斥保护 */
    if upcase(SCSTAT) = "NOT DONE" then do;
        call missing(SCORRES, SCORRESU, SCSTRESC, SCSTRESN, SCSTRESU);
    end;
    else do;
        call missing(SCSTAT, SCREASND);
    end;

    /* SCDY 计算：完整日期且 RFSTDTC 存在时派生，无第 0 天 */
    if index(strip(SCDTC), '/') = 0 and prxmatch('/^\d{4}-\d{2}-\d{2}(T\d{2}(:\d{2}(:\d{2}(\.\d+)?)?)?(Z|[+-]\d{2}:\d{2})?)?$/', strip(SCDTC)) and index(strip(RFSTDTC), '/') = 0 and prxmatch('/^\d{4}-\d{2}-\d{2}(T\d{2}(:\d{2}(:\d{2}(\.\d+)?)?)?(Z|[+-]\d{2}:\d{2})?)?$/', strip(RFSTDTC)) then do;
        _scdt = input(substr(strip(SCDTC), 1, 10), ?? yymmdd10.);
        _rfdt = input(substr(strip(RFSTDTC), 1, 10), ?? yymmdd10.);
        if n(_scdt, _rfdt) = 2 then SCDY = _scdt - _rfdt + (_scdt >= _rfdt);
    end;
    drop _scdt _rfdt RFSTDTC;
run;

/* 按主键排序并生成受试者内唯一 SCSEQ */
proc sort data=sc_base;
    by STUDYID USUBJID SCTESTCD VISITNUM SCDTC;
run;

data sdtm.sc(label="Subject Characteristics");
    retain STUDYID DOMAIN USUBJID SCSEQ SCTESTCD SCTEST SCCAT
           SCORRES SCORRESU SCSTRESC SCSTRESN SCSTRESU
           SCSTAT SCREASND VISITNUM VISIT VISITDY SCDTC SCDY;
    set sc_base;
    by STUDYID USUBJID;
    if first.USUBJID then SCSEQ = 0;
    SCSEQ + 1;
run;
```

---

## 9. 与其他域的跨表一致性勾稽矩阵

| 关联域 | 勾稽规则 | 不一致风险 |
|---|---|---|
| [[DM_人口学]] | `SC.USUBJID` 必须全部存在于 `DM`；`SCDY` 依赖 `DM.RFSTDTC`；**严禁**在 SC 中重复 `SEX`/`RACE`/`ETHNIC`/`AGE`/`BRTHDTC`/`COUNTRY` | 孤立记录；权威值冲突 |
| [[TV_试验访视]] / [[SV_受试者访视]] | 若填 `VISITNUM`/`VISIT`/`VISITDY`，计划访视必须与 TV 一致、实际访视能在 SV 找到；计划外访视 `VISITDY` 必须为空 | P21 跨表访视核查失败 |
| [[SU_物质使用]] | 烟酒咖啡因暴露数据归 `SU`，不可同时在 `SC` 用 `SMOKSTAT` 重复建立相同数据 | 域归属冲突 |
| [[OE_眼科检查]] | 虹膜颜色（Iris Color）：预期不随药改变放 `SC`，预期可能改变放 `OE` | 域选择错误（IG §6.3.7.5） |
| [[SS_受试者状态]] | 生存状态（`SURVSTAT`）等周期性临床状态进 `SS`；社会经济/人口学扩展属性进 `SC` | 域归属混淆 |
| [[SUPP_补充限定]] | 多选值、混合单位原文备注、非标特征补充说明存 `SUPPSC`（`RDOMAIN="SC"`, `IDVAR="SCSEQ"`） | 主表列污染 |
| [[RELREC_记录关系]] | 一般不常用；需与他域显式关联时使用 | — |

---

## 10. 常见错误清单 + Pinnacle 21 核查对照与 cSDRG 解释模板

| # | 常见错误 / P21 触发场景 | 严重度 / 核查方向 | 修正动作或 cSDRG 解释口径 |
|--:|---|---|---|
| 1 | 仍沿用 v3.3 认知，强行删除重复访视的 SC 记录或错放去 `SS` | 建模错误 | IG 3.4 §6.3.10 已允许按访视重复收集；对照 `SCTESTCD` CT 与方案判定归属 |
| 2 | `SC` 里重复提交 `SEX`/`RACE`/`AGE`/`COUNTRY` | 审阅高频质询 | 删除 SC 重复行，统一保留在 [[DM_人口学]] |
| 3 | 胎龄等混合单位直接填 `SCORRES="20 weeks 5 days"` | 结构/校验违规 | 统一换算为单一单位（如 `DAYS`），在 cSDRG 写明换算公式 |
| 4 | `SCTESTCD`/`SCTEST` 不在 `(SCTESTCD)`/`(SCTEST)` CT 或超 8/40 字符 | `CT` 校验报错 | 优先改用官方 Submission Value；确为申办方扩展须在 Define 标 `Extended` 并在 cSDRG 说明 |
| 5 | `SCSTAT="NOT DONE"` 同时 `SCORRES`/`SCSTRESC` 非空 | 逻辑冲突 | 置空结果变量，仅保留 `SCSTAT` + `SCREASND` |
| 6 | 同一 `(STUDYID, USUBJID, SCTESTCD, VISITNUM)` 出现多行且未说明 | Primary Key 重复 | 检查是否因同访视多种 `SCMETHOD`（如 Ex2）或漏设 `VISITNUM`；在 cSDRG 解释实际唯一键 |
| 7 | `SCSTRESC` 未标准化或直接覆盖了 `SCORRES` | 溯源丢失 | 保留 `SCORRES` 原始采集写法，标准化值仅写入 `SCSTRESC` |
| 8 | 计划外访视（如 `VISITNUM=13.1`）误填 `VISITDY` | 跨表一致性报错 | 计划外访视 `VISITDY` 必须为空 |
| 9 | 仍追加 `SCBLFL`/`SCLOBXFL` 或参考范围列 | Assumption 3 提示 | 移除；SC 不使用基线标志与正常范围 |

**cSDRG 解释模板（当存在 sponsor-defined `SCTESTCD` 或 `SCMETHOD` 扩展示例时）**：
> *"Subject Characteristics (`SC`) follows SDTMIG v3.4 (`One record per characteristic per visit per subject`), supporting repeated collection across visits using `VISITNUM`/`VISIT`. Where `EGESTAGE` was collected using mixed units (weeks and days), values were converted to total days (`DAYS`) in `SCORRES`/`SCSTRESC`/`SCSTRESN`. Any `SCTESTCD` or `SCMETHOD` terms not present in the locked CDISC CT release are documented as extended/sponsor-defined terms in `define.xml`."*

---

## 11. SDTMIG v3.4 vs v3.3 完整差异清单

| 变更维度 | SDTMIG v3.3 | SDTMIG v3.4 | 迁移与 Spec 调整要点 |
|---|---|---|---|
| 范围与定位 | 偏向单次收集 | **支持随时间多次收集**（Section 1.3 p.8 明列） | 允许同一 `SCTESTCD` 多条记录表达时间变化 |
| Structure | One record per characteristic per subject | **`One record per characteristic per visit per subject.`** | 同步更新 Datasets Spec 与 Define-XML |
| Primary Keys | `STUDYID, USUBJID, SCTESTCD` | **`STUDYID, USUBJID, SCTESTCD, VISITNUM`** | 更新主键定义与查重逻辑 |
| 变量总数 | 21 个 | **24 个**（新增 `VISITNUM`、`VISIT`、`VISITDY`，均为 Timing/Perm） | Variables Spec 增补 3 列并核对物理顺序 |
| 官方 Examples | 仅 Ex1（单次 `NATORIG`/`MARISTAT`） | **新增 Ex2（`EGESTAGE`+`SCMETHOD`）与 Ex3（多年 `MARISTAT`/`STDNTIND`）** | 掌握混合单位换算、`APSC` 提示与纵向记录范式 |
| Format 标注 | `ISO 8601` | `ISO 8601 datetime or interval` | 更新 Define-XML/Spec 描述 |
| Appendix E 记录 | — | **未单列 6.3.10 变更**（注：属“overview only, not all revisions included”） | 以 Section 1.3（p.8）与 §6.3.10 正文为准 |
| 域级版本号 | 曾标域版本号 | **取消域级版本号**（Appendix E §2.5） | 移除旧版域版本声明 |

---

## 12. 原文页码速查与进阶自测题

### 12.1 IG v3.4 原文页码速查

| 章节内容 | PDF 页码 |
|---|---|
| §1.3 重大变更清单（明列 SC 扩展支持随时间收集） | p.8 |
| §3.2.1 Dataset-level Metadata（SC 结构与 Keys） | 见总表 |
| §6.3.7.5 `OE` 交叉引用（虹膜颜色进 SC vs OE） | p.302 |
| §6.3.10 SC Description / Overview | p.339 |
| §6.3.10 SC Specification（24 标准变量） | p.340–341 |
| §6.3.10 SC Assumptions（3 条 + 22 个禁用限定词） | p.341 |
| §6.3.10 SC Example 1（`NATORIG`/`MARISTAT`） | p.341 |
| §6.3.10 SC Example 2（`EGESTAGE` + `SCMETHOD` + `APSC` 说明） | p.341–342 |
| §6.3.10 SC Example 3（多年 `MARISTAT`/`STDNTIND`） | p.342 |

### 12.2 进阶自测题（点击展开核对答案）

> [!question]- Q1：SDTMIG v3.4 中 SC 的结构描述与 Primary Keys 是什么？相比 v3.3 新增了哪 3 个标准变量？
> **答案**：结构为 `One record per characteristic per visit per subject.`；Primary Keys 为 `STUDYID, USUBJID, SCTESTCD, VISITNUM`；新增 `VISITNUM`、`VISIT`、`VISITDY`（均为 `Timing` / `Perm`），标准变量总数由 21 增至 **24 个**。

> [!question]- Q2：SC 的 24 个标准变量中，Req / Exp / Perm 各有几个？数值型（Num）变量是哪 6 个？
> **答案**：**Req 6**（`STUDYID`, `DOMAIN`, `USUBJID`, `SCSEQ`, `SCTESTCD`, `SCTEST`）、**Exp 2**（`SCORRES`, `SCSTRESC`）、**Perm 16**；**Num 6** 个：`SCSEQ`、`SCSTRESN`、`VISITNUM`、`VISITDY`、`TAETORD`、`SCDY`（其余 18 个为 Char）。

> [!question]- Q3：如果某项多年随访研究每年采集一次婚姻状况（`MARISTAT`）和学生身份（`STDNTIND`），在 v3.4 中是否可以继续放在 SC？
> **答案**：**可以！** IG 3.4 §1.3（p.8）、§6.3.10 Assumption 1 及 **Example 3** 明确支持在 SC 中随时间多次收集受试者特征。

> [!question]- Q4：研究收集了婴儿的估计胎龄，原始写法是 `"20 weeks and 5 days"`，能直接存进 `SCORRES` 吗？如果该婴儿是母亲入组研究中的非受试者关联人员，该放哪个域？
> **答案**：**不能直接存混合单位！** 须统一换算成单一单位（如 `DAYS`：`"145"`，`SCORRESU="DAYS"`、`SCSTRESN=145`、`SCSTRESU="DAYS"`）。如果婴儿是关联人员而非受试者，应存入 **`APSC`** 域（用 `APID`/`RSUBJID`/`SREL` 替代 `USUBJID`）。

> [!question]- Q5：IG 3.4 Example 2 用到了 `SCMETHOD`，但 24 个标准变量表里并没有它，这是否合规？
> **答案**：**合规。** SC Assumption 3 允许追加 Findings 通用观察类限定词，且列出的 22 个一般不用变量清单中**不包含 `--METHOD`**。

> [!question]- Q6：研究收集了受试者虹膜颜色（Iris Color），什么时候放 SC，什么时候放 OE？
> **答案**：依据 IG 3.4 §6.3.7.5（p.302）：若研究药物**不预期**改变虹膜颜色，放 **SC**；若药物**可能改变**虹膜颜色（需动态监测变化），放 **[[OE_眼科检查]]**（`OELOC="IRIS"`）。

> [!question]- Q7：如果受试者同时有“吸烟状态”（`SMOKSTAT`）和每日吸烟包数/起止日期，应如何建模避免冲突？
> **答案**：应将吸烟暴露信息统一放进 **[[SU_物质使用]]**，避免在 SC 中再用 `SMOKSTAT` 重复提交同一概念导致双域权威值冲突。

---

## 相关笔记

- [[00_SDTM教程总索引]]
- [[03_域的分类与数据集结构]]
- [[04_变量角色与Core属性]]
- [[05_变量命名与派生规则]]
- [[06_日期时间与ISO8601]]
- [[07_受控术语与编码]]
- [[DM_人口学]]
- [[SS_受试者状态]]
- [[SU_物质使用]]
- [[MH_病史]]
- [[OE_眼科检查]]
- [[VS_生命体征]]
- [[LB_实验室检查]]
- [[QS_问卷]]
- [[SV_受试者访视]]
- [[TV_试验访视]]
- [[SUPP_补充限定]]
- [[RELREC_记录关系]]
- [[09_DefineXML与Pinnacle21]]
- [[10_版本差异_v3.3与v3.4]]
- [[CT_通用_基础受控术语]]
