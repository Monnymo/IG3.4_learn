---
title: IE 未满足入排标准（Inclusion/Exclusion Criteria Not Met）
tags:
  - SDTM
  - SDTMIG34
  - 发现类
  - IE
  - Spec参考
category: 发现类域
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
related:
  - "[[00_SDTM教程总索引]]"
  - "[[TI_入排标准]]"
  - "[[DM_人口学]]"
  - "[[DV_方案偏离]]"
  - "[[SV_受试者访视]]"
  - "[[SUPP_补充限定]]"
created: 2026-12-06
updated: 2026-12-20
---

# IE 未满足入排标准（Inclusion/Exclusion Criteria Not Met）

> [!summary] 定位：写 IE Spec 的单点参考手册（无需再翻 IG 3.4）
> - IE 是受试者入组资格判定时的**“错题本”**——**仅记录受试者未满足的那几条入排标准**，绝不抄录全部标准；全部入排标准的完整清单放在试验设计域 [[TI_入排标准]]（“考卷”）。
> - **两大官方特例必背**：① **`IETEST` 上限 200 字符**（通用 `--TEST` 40 字符规则的官方例外，见 IG §4.5.3.1）；② **`IEORRES` / `IESTRESC` 方向须结合 `IECAT`**：**入选未满足填 `"N"`，排除被触发填 `"Y"`**。
> - 本文档完整收录 **SDTMIG v3.4 Section 6.3.4（PDF 第 193–194 页）** 与 §4.5.3.1（PDF 第 54–56 页）、§7.4.1（TI 联动）的全部元数据、**18 个标准变量逐字规范**、CT 摘要、**4 条 Assumptions**、**官方案例**、**Spec/SAS 实战与 P21/cSDRG 对照**。
> - Excel 可直接复制粘贴的 Spec 模板：[IE_Variables_IG34.csv](../11_Spec模板库/IE_Variables_IG34.csv)（18 个标准变量，UTF-8 with BOM）。

分类：发现类域 ｜ 总索引：[[00_SDTM教程总索引]] ｜ 相关：[[TI_入排标准]]、[[DM_人口学]]、[[DV_方案偏离]]、[[SV_受试者访视]]、[[SUPP_补充限定]]

---

## 1. IE 定位与边界（放什么 / 不放什么）

**核心判准**：只有在**入组资格判定时点**（如导入期结束、随机化前、首次给药前）判定为**未满足/被触发**的入选或排除标准，才进 IE。

| ✅ 放 IE | ❌ 不放 IE（应放哪里） |
|---|---|
| 筛败受试者未满足的入选标准 / 触发的排除标准 | 方案全部入排标准清单（无论是否有人违反） → [[TI_入排标准]] |
| 带着豁免/例外仍被纳入研究的受试者之未满足条目（IG Ex1） | **随机后/给药后研究过程中发生的方案偏离/违背**（漏服、超窗、违禁用药等） → [[DV_方案偏离]] |
| 判定时间点与访视（`IEDTC`、`VISITNUM`/`VISIT`/`VISITDY`） | 入组/筛败整体处置结论 → [[DM_人口学]]（`ARMNRS="SCREEN FAILURE"`）与 [[DS_处置]] |
| 主要/次要例外分类或子研究标记（`IESCAT`） | 判定理由/豁免审批说明/大段自由文本 → [[SUPP_补充限定]]（`SUPPIE`）或 [[CO_评论]] |

> [!note] 零基础提示：全满足的受试者没有 IE 记录，完全正常！
> IE 的核心 Assumption 第 1 条就强调：*“collect responses to **only those criteria that the subject did not meet**, and **not the responses to all criteria**.”* 若受试者符合全部入排标准，则 **IE 中 0 行**。

---

## 2. 数据集级元数据与物理结构（Datasets Spec 直接抄）

| 元数据属性 | 标准取值 | 备注 |
|---|---|---|
| Dataset Name | `IE` | 域缩写大写 |
| Filename | `ie.xpt` | SAS Transport V5 文件名小写 |
| Dataset Label | `Inclusion/Exclusion Criteria Not Met` | ≤40 字符 |
| Class | `FINDINGS` | 发现类 |
| Structure | `One record per inclusion/exclusion criterion not met per subject` | 每个受试者每条未满足的入排标准一行 |
| Purpose | `Tabulation` | 制表数据集 |
| Repeating | `Yes` | 同一受试者可能未满足多条标准 |
| IsReferenceData | `No` | 受试者级数据 |
| Primary Keys | `STUDYID`, `USUBJID`, `IETESTCD` | 取自 IG 3.4 §3.2.1 |
| 是否有 `--SEQ` | **有**，`IESEQ`（`Num`, `Req`） | 受试者内唯一 |
| 配套数据集 | `SUPPIE`（`suppie.xpt`） | 有额外属性时生成 |
| 标准变量总数 | **18 个** | **Req 9 / Exp 0 / Perm 9**；**Char 13 / Num 5**（`IESEQ`、`VISITNUM`、`VISITDY`、`TAETORD`、`IEDY` 为 Num） |
| 变量前缀 | `IE` | 除 `STUDYID`/`DOMAIN`/`USUBJID`/`VISIT*`/`TAETORD`/`EPOCH` 外 |

---

## 3. 18 个标准变量全量规范表（Variables Spec 直接抄）

> 写 Excel Spec 想整列复制粘贴？直接打开：[IE_Variables_IG34.csv](../11_Spec模板库/IE_Variables_IG34.csv)（UTF-8 with BOM，Windows Excel 双击不乱码）。

| # | Variable Name | 官方 Variable Label | Type | CT / Codelist / Format¹ | Role | Core | Spec 常用 Origin | 中文释义与 CDISC Notes 细则 |
|---:|---|---|---|---|---|---|---|---|
| 1 | `STUDYID` | Study Identifier | Char | — | Identifier | **Req** | Protocol | 研究唯一编号；全库一致。 |
| 2 | `DOMAIN` | Domain Abbreviation | Char | `IE` | Identifier | **Req** | Assigned | 两字符域缩写，固定填 `"IE"`。 |
| 3 | `USUBJID` | Unique Subject Identifier | Char | — | Identifier | **Req** | Derived | 跨研究/申报唯一受试者编号；须存在于 `DM`（含筛败者）。 |
| 4 | `IESEQ` | Sequence Number | **Num** | — | Identifier | **Req** | Derived | 域内受试者级唯一序号，可为任意有效数字。 |
| 5 | `IESPID` | Sponsor-Defined Identifier | Char | — | Identifier | Perm | CRF / Assigned | 申办方自定义引用编号，例如 CRF 上的入排标准编号。 |
| 6 | `IETESTCD` | Inclusion/Exclusion Criterion Short Name | Char | `*` | **Topic** | **Req** | Assigned / CRF | 标准短名，≤8 字符、不能以数字开头、仅含字母/数字/下划线。例：`"IN01"`、`"EX01"`；须与 `TI.IETESTCD` 严格一致。 |
| 7 | `IETEST` | Inclusion/Exclusion Criterion | Char | — | **Synonym Qualifier** | **Req** | Protocol / CRF | 未满足标准的原文描述。**40 字符通用规则的官方例外：上限 200 字符**；超 200 字符放有意义摘要，全文放研究元数据。 |
| 8 | `IECAT` | Inclusion/Exclusion Category | Char | `(IECAT)` | Grouping Qualifier | **Req** | Assigned / CRF | 入选/排除大类，封闭代码表：`INCLUSION` / `EXCLUSION`。 |
| 9 | `IESCAT` | Inclusion/Exclusion Subcategory | Char | `*` | Grouping Qualifier | Perm | Assigned / CRF | 进一步分类（如子研究标准、主要/次要例外 `MAJOR` / `MINOR`）。 |
| 10 | `IEORRES` | I/E Criterion Original Result | Char | `(NY)` | Result Qualifier | **Req** | CRF | 原始回答：**入选未满足填 `N`，排除被触发填 `Y`**。 |
| 11 | `IESTRESC` | I/E Criterion Result in Std Format | Char | `(NY)` | Result Qualifier | **Req** | Derived / CRF | 标准格式回答（通常与 `IEORRES` 一致，为 `Y` 或 `N`）。 |
| 12 | `VISITNUM` | Visit Number | **Num** | — | **Timing** | Perm | Assigned / CRF | 判定发生时的访视编号，用于排序。 |
| 13 | `VISIT` | Visit Name | Char | — | **Timing** | Perm | Assigned / CRF | 方案定义的访视名称。 |
| 14 | `VISITDY` | Planned Study Day of Visit | **Num** | — | **Timing** | Perm | Protocol / Derived | 基于 `DM.RFSTDTC` 的计划访视研究日。 |
| 15 | `TAETORD` | Planned Order of Element within Arm | **Num** | — | **Timing** | Perm | Derived | 评估所在 Element 在臂内的计划顺序。 |
| 16 | `EPOCH` | Epoch | Char | `(EPOCH)` | **Timing** | Perm | Derived | 判定日期对应的试验阶段（通常为筛选期）。 |
| 17 | `IEDTC` | Date/Time of Collection | Char | `ISO 8601 datetime or interval` | **Timing** | Perm | CRF | 入排标准收集/判定日期时间（ISO 8601）。 |
| 18 | `IEDY` | Study Day of Collection | **Num** | — | **Timing** | Perm | Derived | 收集研究日（整数，相对 `DM.RFSTDTC`，无第 0 天；筛选期通常为负）。 |

> **IG 原文表注说明**：¹ `*` 表示可能受控术语约束；`(CODELIST)` 表示绑定 CDISC/NCI 官方代码表；注意 `IE` 中 **9 个 Req 变量无一为 Exp**（`VISIT*`/`IEDTC`/`IEDY` 全部为 `Perm`）。

---

## 4. 固定受控术语（CT）与代码表摘要

| # | Codelist Name | NCI Code | Extensible | 对应 IE 变量 | Submission Value | Decode / 含义 | 硬约束与避坑 |
|---:|---|---|---|---|---|---|---|
| 1 | `DOMAIN` | `C66734` | Yes | `DOMAIN` | `IE` | Inclusion/Exclusion Criteria Not Met | 本域固定值 `IE` |
| 2 | `IECAT` | `C66797` | **No** | `IECAT` | `INCLUSION` | Inclusion | 严禁填 `INC` / `入选` |
| | | | | | `EXCLUSION` | Exclusion | 严禁填 `EXC` / `排除` |
| 3 | `NY` | `C66742` | **No** | `IEORRES` / `IESTRESC` | `N` | No | 用于 **入选未满足**（`IECAT="INCLUSION"`） |
| | | | | | `Y` | Yes | 用于 **排除被触发**（`IECAT="EXCLUSION"`） |
| 4 | `EPOCH` | `C99079` | **Yes** | `EPOCH` | `SCREENING` / `RUN-IN` 等 | 试验阶段 | 须与 `TA`/`SE` 一致 |

> [!tip] 为什么 `IEORRES` / `IESTRESC` 在实际 IE 数据里几乎只见 `N` 和 `Y`？
> 虽然 `(NY)` 全表含 `Y`/`N`/`U`/`NA`，但在 IE 只收“确定未满足/触发”的语境下，标准回答通常严格为 `N`（入选未满足）或 `Y`（排除被触发）。

---

## 5. IG 3.4 官方 4 条 Assumptions 逐条精讲（PDF p.194）

| 编号 | 主题 | 官方规则核心内容与 Spec 落地要求 |
|---|---|---|
| **1** | 仅收未满足条目 | IE 域的意图是**仅收集受试者没满足的那些标准**，而不是所有标准的回答。全部入排标准清单见 **Section 7.4.1 `TI`**。 |
| **2** | 限定时间点、区别于 DV | 用于记录**确定入组资格时点**（如导入期结束、随机前）的例外；**不用于收集研究过程中（随机后/给药后）发生的方案偏离/违背**（见 Section 6.2.7 `DV`）。 |
| **3** | **`IETEST` 200 字符上限** | `IETEST` **仅用于标准原文描述**。不超过 200 字符时直接放入 `IETEST`；**超过 200 字符时，在 `IETEST` 放有意义的摘要文本，在研究元数据（Define-XML / cSDRG / aCRF）中描述完整文本**（见 **§4.5.3.1**，不要按 §4.5.3.2 拆分到 `SUPPIE`！）。 |
| **4** | 一般不使用的限定词 | `--MODIFY`, `--POS`, `--BODSYS`, `--ORRESU`, `--ORNRLO`, `--ORNRHI`, `--STRESN`, `--STRESU`, `--STNRLO`, `--STNRHI`, `--STNRC`, `--NRIND`, `--RESCAT`, `--XFN`, `--NAM`, `--LOINC`, `--SPEC`, `--SPCCND`, `--LOC`, `--METHOD`, `--BLFL`, `--LOBXFL`, `--FAST`, `--DRVFL`, `--TOX`, `--TOXGR`, `--SEV`, `--STAT`。 |

---

## 6. 核心难点深度剖析

### 6.1 `IEORRES` / `IESTRESC` 方向判别矩阵（最易错！）

| `IECAT` | 标准问法示例 | 合格情况（**不进 IE**） | 未满足/违背情况（**进 IE**） |
|---|---|---|---|
| `INCLUSION` | *Acceptable mammogram from local radiologist?* | `Y`（满足 → 不建记录） | **`IEORRES = "N"`, `IESTRESC = "N"`** |
| `EXCLUSION` | *Ventricular Rate (excluded condition present)?* | `N`（未触发 → 不建记录） | **`IEORRES = "Y"`, `IESTRESC = "Y"`** |

> [!danger] 千万警惕“反向提问”的排除标准！
> 如果极少数 CRF 把排除标准写成正向肯定句（如“受试者未妊娠？”），映射到 SDTM 前必须仔细核对原始问句语义，确保 **`IEORRES` 的真实语义与 `TI` 对应标准及 `IECAT` 严格一致**，并在 Spec/cSDRG 中明确写清转换规则，避免审阅误读。

### 6.2 `IETEST` 超过 200 字符怎么处理？（§4.5.3.1 & §4.5.3.2 特例对照）

- **普通 Findings 域 `--TEST`**：上限 **40 字符**（因为转置横向表时要作为列标签）。
- **`IE.IETEST` 和 `TI.IETEST`**：**上限 200 字符**（官方明确例外，因为不预期转置为列标签）。
- **超过 200 字符时**：**不是**拆到 `SUPPIE`（如 `IETEST1`），而是遵循 **§4.5.3.2 汇总表特例**：在 `IETEST` 存放**有意义的摘要文本（≤200 字符）**，并将**完整原文写入研究元数据**（Define-XML ValueLevel / Origin 指向 aCRF，或在 cSDRG 附表列出完整原文）。

### 6.3 `IE` vs `TI`（含 `TIVERS` 版本控制）vs `DV`

```text
方案定义阶段 (TI 试验设计域)         入组资格判定时点 (IE 发现类域)          随机/给药后研究期间 (DV 事件类域)
• 全部标准清单 (无 USUBJID)          • 仅未满足的条目 (有 USUBJID)           • 方案偏离/违背事件 (有 USUBJID)
• IETESTCD, IETEST, IECAT, IESCAT    • IETESTCD, IETEST, IECAT, IESCAT       • DVTERM, DVDECOD, DVCAT
• TIVERS (多版本修正区分)             • IEORRES / IESTRESC (N / Y)            • DVSTDTC / DVENDTC
  若标准改了 → 新 IETESTCD (INCL02A)  └─ 可在 SUPPIE 按需记录 TIVERS 回溯      (如漏服、超窗、违禁合并药)
```

- **多版本方案修正与 `TIVERS`**：按 IG §7.4.1（TI Assumption 1–3），如果试验期间修订了入排标准，`TI` 必须保留每一版的完整集合，并用 **`TIVERS`** 区分版本；若某条标准内容被修改，**必须分配新的 `IETESTCD`**（如 `INCL02` → `INCL02A`）。这样，`IE.IETESTCD` 就能精确对应到受试者筛选时实际适用的那一版标准（若项目需显式记录受试者适用的版本，可在 `SUPPIE` 放 `QNAM="TIVERS"`）。

---

## 7. IG 3.4 官方 Example 1 全量精编（PDF p.194）

本例展示 3 名**未满足全部入排标准但仍被纳入研究**的受试者（共 4 条记录）。

`ie.xpt`

| Row | STUDYID | DOMAIN | USUBJID | IESEQ | IESPID | IETESTCD | IETEST | IECAT | IEORRES | IESTRESC | VISITNUM | VISIT | VISITDY | IEDTC | IEDY |
|---:|---|---|---|---:|---|---|---|---|---|---|---:|---|---:|---|---:|
| 1 | XYZ | IE | XYZ-0007 | 1 | 17 | EXCL17 | Ventricular Rate | EXCLUSION | Y | Y | 1 | WEEK -8 | -56 | 1999-01-10 | -58 |
| 2 | XYZ | IE | XYZ-0007 | 2 | 3 | INCL03 | Acceptable mammogram from local radiologist? | INCLUSION | N | N | 1 | WEEK -8 | -56 | 1999-01-10 | -58 |
| 3 | XYZ | IE | XYZ-0047 | 1 | 3 | INCL03 | Acceptable mammogram from local radiologist? | INCLUSION | N | N | 1 | WEEK -8 | -56 | 1999-01-12 | -56 |
| 4 | XYZ | IE | XYZ-0096 | 1 | 3 | INCL03 | Acceptable mammogram from local radiologist? | INCLUSION | N | N | 1 | WEEK -8 | -56 | 1999-01-13 | -55 |

**要点解读**：
- `XYZ-0007` 同时触发排除标准 `EXCL17`（**`Y`**）且未满足入选标准 `INCL03`（**`N`**）。
- `VISITDY = -56` 为计划筛选日，`IEDY = -58/-56/-55` 为实际判定研究日，体现计划日与实际日可不同。
- `IESPID` 保留 CRF 原始编号 `17`/`3`，`IETESTCD` 使用与 `TI` 一致的短名 `EXCL17`/`INCL03`。

---

## 8. Spec 撰写与 SAS 编程派生实战手册

### 8.1 编写 IE Spec 的 5 张表必检清单

| Spec 工作表 | 必检项 |
|---|---|
| **`Datasets`** | Label = `Inclusion/Exclusion Criteria Not Met`；Class = `FINDINGS`；Structure = `One record per inclusion/exclusion criterion not met per subject`；Keys = `STUDYID, USUBJID, IETESTCD`。 |
| **`Variables`** | 18 列物理顺序对齐；`IETEST` 长度设为 `200`；Req 9 个（无 Exp），Num 5 个。 |
| **`Methods`** | 写明只保留未满足条目的过滤条件、与 `TI` 的 `IETESTCD`/`IETEST`/`IECAT`/`IESCAT` 关联规则、`IEORRES` 方向核对、超 200 字符摘要处理、以及与 `DV` 的边界约定。 |
| **`CodeLists`** | `IECAT`(`C66797`, Extensible=No)、`NY`(`C66742`, Extensible=No)、`EPOCH`(`C99079`)。 |
| **`ValueLevel` / 元数据** | 若有 `IETEST` 原始描述 >200 字符，在 Define-XML / cSDRG 完整记录原文映射表。 |

### 8.2 SAS 派生核心模板（中文注释）

> **实跑核查**　`raw_ie` 需含按实际评估日期与研究阶段核对的 EPOCH。不能只因是入排标准就一律写 SCREENING。

```sas
/* IE 未满足入排标准派生示例：仅保留未满足条目，并严格对齐 TI 元数据 */
/* ti_latest_map 必须按研究、版本、代码唯一，超长标准先在 TI 完成摘要与元数据全文核对。 */
data _null_;
    set ti_latest_map;
    if missing(ietest) or lengthn(strip(ietest))>200 then do;
        put 'ERROR: 请核对 TI 摘要。' studyid= tivers= ietestcd=;
        abort cancel;
    end;
run;
proc sql;
    create table ie_prep as
    select
        a.studyid,
        'IE' as domain length=2,
        a.usubjid,
        strip(a.iespid) as iespid length=20,
        strip(a.ietestcd) as ietestcd length=8,
        /* 严格从 TI 关联标准的原文、大类与小类，避免手工拼写不一致 */
        strip(t.ietest) as ietest length=200,
        strip(t.iecat) as iecat length=10,
        strip(t.iescat) as iescat length=40,
        upcase(strip(a.raw_resp)) as ieorres length=1,
        upcase(strip(a.raw_resp)) as iestresc length=1,
        a.visitnum,
        strip(a.visit) as visit length=40,
        a.visitdy,
        a.epoch,
        strip(a.iedtc) as iedtc length=40,
        d.rfstdtc
    from raw_ie as a
    inner join ti_latest_map as t
        on a.studyid=t.studyid and a.ietestcd = t.ietestcd and a.tivers = t.tivers
    left join dm as d
        on a.studyid=d.studyid and a.usubjid = d.usubjid
    /* 核心过滤：仅保留入选未满足 (N) 或排除被触发 (Y) */
    where (upcase(strip(t.iecat)) = 'INCLUSION' and upcase(strip(a.raw_resp)) = 'N')
       or (upcase(strip(t.iecat)) = 'EXCLUSION' and upcase(strip(a.raw_resp)) = 'Y')
    order by a.studyid, a.usubjid, t.iecat, a.ietestcd;
quit;

data ie;
    set ie_prep;
    by studyid usubjid;
    /* 先编译《06_日期时间与ISO8601》§13.2 的 %calc_sdtm_dy。
       在 DATA 步校验完整日期并计算研究日，筛选期可为负数。 */
    %calc_sdtm_dy(dtc=iedtc,refdtc=rfstdtc,outdy=iedy)
    drop rfstdtc;
    if first.usubjid then ieseq = 0;
    ieseq + 1;
run;
```

---

## 9. 与其他域的跨表一致性勾稽矩阵

| 关联域 | 关键勾稽规则（QC 必查） |
|---|---|
| [[TI_入排标准]] | `IE.IETESTCD` ⊆ `TI.IETESTCD`；同一标准在 `IE` 与 `TI` 的 `IETEST`、`IECAT`、`IESCAT` 须逐字一致（多版本方案修正时结合 `TIVERS` 与新 `IETESTCD` 核对）。 |
| [[DM_人口学]] | `IE.USUBJID` ⊆ `DM.USUBJID`（含筛败受试者）；筛选失败者 `DM.ARMNRS="SCREEN FAILURE"`，且其 `DM.RFSTDTC` 为空时 `IE.IEDY` 也须为空。 |
| [[DS_处置]] | 筛败受试者在 `DS` 的 `SCREEN FAILURE` 处置与 `IE` 记录逻辑相呼应。 |
| [[DV_方案偏离]] | 入组资格判定时点例外进 `IE`，随机/给药后过程偏离进 `DV`；若豁免入组同时在项目 SOP 中登记为重大偏离，须在 cSDRG 说明 `IE` 与 `DV` 的交叉引用策略，避免无说明重复。 |
| [[SV_受试者访视]] / [[TV_试验访视]] | `VISITNUM`/`VISIT`/`VISITDY` 须与 `SV`/`TV` 一致。 |
| [[SUPP_补充限定]] / [[CO_评论]] | 豁免说明、适用 `TIVERS`、额外理由放 `SUPPIE`；叙述性说明放 `CO`。 |

---

## 10. 常见错误清单 + Pinnacle 21 核查对照与 cSDRG 解释模板

| 典型问题 / P21 提示方向 | 常见触发原因 | 真错？ / 处理方案与 cSDRG 话术 |
|---|---|---|
| **把全部入排标准（含 `INCLUSION="Y"`、`EXCLUSION="N"`）都导入 `IE`** | 违反 Assumption 1 | **真错，必改**。仅保留未满足/被触发的条目；全部标准放在 `TI`。 |
| **`IEORRES` 方向填反（入选填 `Y` / 排除填 `N`）** | 机械地将“未满足”全填成 `N` 或 `Y` | **真错，必改**。严格按 `IECAT` 区分：`INCLUSION→N`、`EXCLUSION→Y`。 |
| **`IE.IETESTCD`/`IETEST`/`IECAT` 与 `TI` 不一致** | 各自手工维护映射、未从 `TI` join | **真错，必改**。核查拼写、大小写及多版本 `TIVERS` 对应的 `IETESTCD`。 |
| **`IETEST` 超 200 字符或被截断到 40 字符** | 误用 40 字符规则，或未在元数据记录全文 | **真错，必改**。≤200 字符完整保留；>200 字符填摘要并在 Define-XML/cSDRG 附完整原文。 |
| **将随机后方案偏离（超窗/漏服）写入 `IE`** | 未区分 `IE` 与 `DV` 边界 | **真错，必改**。随机后偏离一律移入 `DV`。 |
| **筛败者有 `IE` 记录但 `DM` 缺失** | 过滤掉了筛败受试者 | **真错，必改**。补齐 `DM` 记录（`ARMNRS="SCREEN FAILURE"`）。 |
| **`SD0063`/变量 Label 或擅自增加 `IESTAT`/`IEREASON`** | 违反 Assumption 4 | **真错，必改**。`IE` 无 `--STAT`，额外信息进 `SUPPIE`。 |

> [!tip] 超 200 字符 cSDRG 常用英文说明模板
> *"Per SDTMIG v3.4 Section 4.5.3.1 and Section 6.3.4 Assumption 3, inclusion/exclusion criteria text exceeding 200 characters was summarized in IE.IETEST (and TI.IETEST) with meaningful text up to 200 characters; the complete verbatim protocol text is provided in Define-XML / Appendix [X] of this cSDRG."*

---

## 11. SDTMIG v3.4 vs v3.3 完整差异清单（含 Appendix E p.456）

| 变更项 | SDTMIG v3.3 | SDTMIG v3.4 | Spec 升级动作 |
|---|---|---|---|
| **变量清单与结构** | 18 变量（Req 9 / Perm 9） | **无变化**（仍为 18 变量；Key = `STUDYID, USUBJID, IETESTCD`） | 无需增删列；确认 `IETEST` 长度设为 `200`。 |
| **ISO 8601 格式标注** | 笼统写 `ISO 8601` | `IEDTC` 细化为 `ISO 8601 datetime or interval` | 同步更新 Variables Spec 与 Define-XML。 |
| **关联域 `TI` 提醒** | `TIRL` 存在 | `TI` 新增对拟移除 `TIRL` 的说明（Appendix E p.458） | 同步复核 `IE` 与 `TI` 的 `IETESTCD`/`IETEST`/`IECAT`/`IESCAT`/`TIVERS` 对齐及 TS 版本声明 `SDTIGVER=3.4`。 |

---

## 12. 原文页码速查与进阶自测题

### 12.1 原文页码速查（`SDTMIG_v3.4.pdf`）

| 内容 | PDF 页码 |
|---|---|
| §3.2.1 `IE` Dataset-level Metadata（Primary Keys） | 18 |
| §4.5.3.1 `--TEST` >40 字符规则（`IE.IETEST`/`TI.IETEST` 200 字符例外） | 54–55 |
| §4.5.3.2 >200 字符特例汇总表 | 56 |
| §6.3.4 `IE` 概述与 18 变量 Specification 表 | 193 |
| `IE` Assumptions 1–4 与 Example 1 | 194 |
| §7.4.1 `TI`（与 `IE` 勾稽及 `TIVERS` 说明） | 416–417 |

### 12.2 进阶自测题（6 题，点击展开答案）

> [!question]- 题 1：为什么 `IE.IETEST` 的长度上限是 200 字符，而不是其他 Findings 域 `--TEST` 的 40 字符？如果原文超过 200 字符怎么办？
> 因为 `IE.IETEST`（以及 `TI.IETEST`）**不预期在转置横向表时被用作列标签**（IG §4.5.3.1）。若超过 200 字符，**不要拆进 `SUPPIE`**，而是在 `IETEST` 放 ≤200 字符的有意义摘要，并将完整原文写入研究元数据（Define-XML / cSDRG / aCRF）。

> [!question]- 题 2：受试者未满足入选标准 `INCL03`，又触发了排除标准 `EXCL17`。`IEORRES` 和 `IESTRESC` 分别填什么？
> `INCL03`（`IECAT="INCLUSION"`）：**`IEORRES="N"`、`IESTRESC="N"`**；`EXCL17`（`IECAT="EXCLUSION"`）：**`IEORRES="Y"`、`IESTRESC="Y"`**。

> [!question]- 题 3：某试验共 25 条入排标准，某受试者全部满足。这个受试者在 `IE` 里有几行？
> **0 行。** IE 只记录受试者**未满足**的标准（Assumption 1）；完整 25 条标准保存在试验设计域 `TI` 中。

> [!question]- 题 4：受试者随机化入组后第 4 周漏服研究药 5 天，且访视超窗 7 天。这些信息应该进 `IE` 还是 `DV`？
> 进 **`DV`（方案偏离）**。Assumption 2 明确规定 `IE` 只用于**入组资格判定时点**的例外，不用于收集研究过程中（随机后/给药后）发生的方案偏离。

> [!question]- 题 5：研究进行到一半方案修订，将入选标准 `INCL02`（年龄 ≥21 岁）改为 ≥18 岁。`TI` 和 `IE` 如何保持准确勾稽？
> 按 `TI` Assumption 1–3，在 `TI` 中用 **`TIVERS`** 区分两个版本，并给修改后的标准分配**新的 `IETESTCD`**（如 **`INCL02A`**）。这样 `IE.IETESTCD` 可精确回溯到受试者实际适用的标准版本原文。

> [!question]- 题 6：`IE` 的 18 个标准变量中，`VISITNUM` 和 `IEDTC` 是 `Exp` 还是 `Perm`？`IE` 里有几个 `Exp` 变量？
> `VISITNUM` 与 `IEDTC` 在 `IE` 中均为 **`Perm`**；`IE` 的 18 个变量是 **9 个 `Req` + 0 个 `Exp` + 9 个 `Perm`**。

---

## 相关笔记

- [[00_SDTM教程总索引]]
- [[03_域的分类与数据集结构]]
- [[04_变量角色与Core属性]]
- [[05_变量命名与派生规则]]
- [[06_日期时间与ISO8601]]
- [[07_受控术语与编码]]
- [[TI_入排标准]]
- [[DM_人口学]]
- [[DS_处置]]
- [[DV_方案偏离]]
- [[SV_受试者访视]]
- [[SE_受试者元素]]
- [[CO_评论]]
- [[SUPP_补充限定]]
- [[09_DefineXML与Pinnacle21]]
- [[10_版本差异_v3.3与v3.4]]
