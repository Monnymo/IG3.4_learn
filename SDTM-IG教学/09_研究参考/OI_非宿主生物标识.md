---
title: OI 非宿主生物标识（Non-host Organism Identifiers）
tags:
  - SDTM
  - SDTMIG34
  - 研究参考
  - OI
  - Spec参考
category: 研究参考
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
related:
  - "[[00_SDTM教程总索引]]"
  - "[[MB_微生物学样本]]"
  - "[[MS_微生物药敏]]"
  - "[[GF_基因组学发现]]"
  - "[[IS_免疫原性样本评估]]"
  - "[[MI_显微镜发现]]"
  - "[[SUPP_补充限定]]"
  - "[[RELREC_记录关系]]"
  - "[[DI_器械标识]]"
  - "[[PB_药物基因组生物标志物标识]]"
  - "[[10_版本差异_v3.3与v3.4]]"
created: 2026-12-06
updated: 2026-12-20
---

# OI 非宿主生物标识（Non-host Organism Identifiers）

> [!summary] 定位：写 OI Spec 的单点参考手册（无需再翻 IG 3.4）
> - **`OI` 是 SDTMIG v3.4 主 IG 第 9 章唯一收录规范表的 Study Reference（研究参考）域**（Section 9.2，PDF pp. 441–443；`DI` 为外部引用 `SDTMIG-MD`，`PB` 已随 `SDTMIG-PGx` 移除）。
> - 本质是**非宿主生物（病毒、细菌、真菌、寄生虫及正常菌群等）的分类学名册**：无 `USUBJID`，**IG §3.2.1 官方示例主键列为 `NHOID, OISEQ`**（PDF p. 20，未写出 `STUDYID`；但 `OI` 第 1 列仍包含 **`STUDYID`=`Req`**，真正不含的是 **`USUBJID`**）。
> - **全部 7 个标准变量均为 `Req`**（Char 6 / Num 1，仅 `OISEQ` 为 Num），采用 **`OIPARMCD` / `OIPARM` / `OIVAL` 纵表结构**按分类层级由粗到细逐行展开；**严禁添加规范表之外的变量**（Assumption 5）。
> - **高频坑位**：SDTMIG v3.4 **`MB` Assumption 4 明确禁止在 `MB` 使用 `NHOID`**；真正通过 `NHOID` 关联 `OI` 的发现类域是 **`MS`、`GF`、`IS`**。
> - Excel 可直接复制粘贴的 Spec 模板：[OI_Variables_IG34.csv](../11_Spec模板库/OI_Variables_IG34.csv)（UTF-8 with BOM，7 个标准变量全量元数据）。

分类：研究参考 ｜ 总索引：[[00_SDTM教程总索引]] ｜ 相关：[[MS_微生物药敏]]、[[GF_基因组学发现]]、[[IS_免疫原性样本评估]]、[[MB_微生物学样本]]、[[DI_器械标识]]、[[PB_药物基因组生物标志物标识]]

---

## 1. OI 定位与边界（放什么 / 不放什么）

生物分类通常只稳定到 **species（种）** 层级；种以下的命名（type、group、genotype、subtype、strain、spoligotype 等）缺乏全球统一标准且高度依赖具体生物。因此 `OI` 不设固定列，而是用一组 **`OIPARMCD` / `OIPARM` / `OIVAL` 参数行**灵活表达任意深度、由粗到细的分类学层级。

| ✅ 放 `OI` | ❌ 不放 `OI`（应放哪里） |
|---|---|
| 实验中鉴定出的病原体分类层级（HIV、HCV、流感病毒、细菌、真菌、寄生虫） | 宿主物种（小鼠、大鼠、猴等临床前动物物种）→ **明确禁用 `OI`** |
| 研究前已知的参考株/实验室菌株（如 HCV 参考株 `H77`） | 药敏结果（S/I/R、MIC、抑菌圈）→ [[MS_微生物药敏]] |
| 非致病的正常菌群（如肠道正常菌群）分类身份 | 培养检测、菌落计数、生长速率、形态特征 → [[MB_微生物学样本]] |
| 研究跨多域引用同一非宿主生物时，集中登记 `NHOID` | 受试者样本“检出了什么”的观测结果 → `MB`/`MS`/`GF`/`IS` |
| 需要区分鉴定精细度不同的同属/同型生物（各自独立 `NHOID`） | 非宿主生物的基因突变/测序发现 → [[GF_基因组学发现]] |

> [!note] 零基础类比：`OI` 是“户口本”，`MS` / `GF` / `IS` 是“就诊记录”
> 户口本登记“HIV-1 / M 群 / C 亚型”这个身份并赋予稳定编号 `HIV1MC`；受试者的检测记录只写 `NHOID = "HIV1MC"` 指回户口本，不重复抄写 4 行分类层级。**没有非宿主生物分类需求时，按需不提交 `oi.xpt`，切勿造空表。**

---

## 2. 数据集级元数据与物理结构（Datasets Spec 直接抄）

按 **SDTMIG v3.4 Section 3.2.1（PDF p. 20）与 Section 9.2（PDF p. 441）** 官方定义：

| 元数据属性 | 标准取值 | 依据与说明 |
|---|---|---|
| Dataset Name | `OI` | 域缩写大写 |
| Filename | `oi.xpt` | SAS Transport V5 文件名小写 |
| Dataset Label | `Non-host Organism Identifiers` | IG 3.4 Section 3.2.1；Spec 标题为 `Non-host Organism Identifiers — Study Reference` |
| Class | `Study Reference` | 研究参考（注：Spec 首段文字沿用历史称谓 *special-purpose domain*，但 3.2.1 与标题均归类 `Study Reference`） |
| Structure | `One record per taxon per non-host organism` | 每个非宿主生物的每个分类层级一行 |
| Purpose | `Tabulation` | 制表数据集 |
| Repeating | `Yes` | 同一 `NHOID` 按分类层级多行 |
| IsReferenceData | `Yes` | 研究级参考数据，**无 `USUBJID`** |
| **Primary Keys** | **`NHOID, OISEQ`** | **IG 3.4 Section 3.2.1 官方示例主键列（未列出 `STUDYID`；但规范表第 1 列含 `STUDYID=Req`，真正不含的是 `USUBJID`）** |
| 是否有 `USUBJID` | **没有** | 研究级名册，不绑定单个受试者 |
| 是否有 `--SEQ` | **有 `OISEQ`（`Req`，`Num`）** | 标识同一 `NHOID` 内层级顺序（由粗到细递增） |
| 排序要求 | 按 `NHOID`、`OISEQ` 递增 | Assumption 4c：由 least specific 到 most specific |
| 标准变量总数 | **7 个** | **Req 7 / Exp 0 / Perm 0**；**Char 6 / Num 1**（仅 `OISEQ` 为 Num） |
| 域级版本号 | **已移除** | IG 3.4 Appendix E (§2.5) 移除 v3.3 的域级版本号 |

> [!important] 主键核对提醒：`NHOID, OISEQ`（注意第 1 列含 `STUDYID`，真正不含的是 `USUBJID`）
> 部分旧资料误把 `OI` 主键写成 `STUDYID + NHOID + OIPARMCD` 或误加 `USUBJID`。核对 **SDTMIG v3.4 Section 3.2.1（PDF p. 20）** 原表，`OI` 的官方 `Keys` 列逐字为 **`NHOID, OISEQ`**（未列出 `STUDYID`），而 **Section 9.2（p. 441）规范表第 1 列仍包含 `STUDYID`（`Req`）**，真正不含的是 `USUBJID`。在 `Define-XML` 中填写 `KeySequence` 时，建议对齐 `NHOID`（1）、`OISEQ`（2），并确保同一 `NHOID` 下 `OIPARMCD` 也不重复。

---

## 3. 7 个标准变量全量规范表（Variables Spec 直接抄）

> 写 Excel Spec 想整列复制粘贴？直接打开：[OI_Variables_IG34.csv](../11_Spec模板库/OI_Variables_IG34.csv)（UTF-8 with BOM，Windows Excel 双击不乱码）。

按 **SDTMIG v3.4 Section 9.2（PDF p. 441）** 官方物理顺序列出全部 7 个变量：

| # | Variable Name | 官方 Variable Label | Type | 建议长度 | CT / Codelist / Format¹ | Role | Core | Spec 常用 Origin | 中文释义与 CDISC Notes 原文细则 |
|---:|---|---|---|---:|---|---|---|---|---|
| 1 | `STUDYID` | Study Identifier | Char | 20 | — | Identifier | **Req** | Protocol | 研究唯一编号；全库所有域取值必须一致。 |
| 2 | `DOMAIN` | Domain Abbreviation | Char | 2 | `OI` | Identifier | **Req** | Assigned | 域两字符缩写，固定填 `"OI"`。 |
| 3 | `NHOID` | Non-host Organism Identifier | Char | 40 | — | Identifier | **Req** | Assigned | 申办方定义的非宿主生物直观名称（如实验室报告名）。必须对**该生物全部已知 `OIPARMCD`/`OIVAL` 组合**保持唯一。 |
| 4 | `OISEQ` | Sequence Number | **Num** | 8 | — | Identifier | **Req** | Derived / Assigned | 原文：*Sequence number to given to ensure uniqueness within a parameter within an organism (NHOID) within dataset.*（按分类层级由粗到细递增）。 |
| 5 | `OIPARMCD` | Non-host Organism ID Element Short Name | Char | 8 | `(OIPRMCD)` | **Topic** | **Req** | Assigned | 被描述分类层级的短名。官方示例：`"GROUP"`、`"GENTYP"`、`"SUBTYP"`（示例表另见 `"SPCIES"`、`"TYPE"`）。 |
| 6 | `OIPARM` | Non-host Organism ID Element Name | Char | 40 | `(OIPRM)` | **Synonym Qualifier** | **Req** | Assigned | 被描述分类层级的全名。官方示例：`"Group"`、`"Genotype"`、`"Subtype"`（示例表另见 `"Species"`、`"Type"`）。 |
| 7 | `OIVAL` | Non-host Organism ID Element Value | Char | 200 | `*` | **Result Qualifier** | **Req** | CRF / Assigned | `NHOID` 对应生物在 `OIPARMCD`/`OIPARM` 该分类层级上的取值（如 `"HIV"`、`"1"`、`"M"`、`"C"`）。 |

¹ `*` 表示可能受受控术语约束；括号内为 CDISC codelist 名称。**核对提示**：SDTMIG v3.4 PDF（p. 441）规范表直接印出 `(OIPRMCD)` 与 `(OIPRM)`（PDF 正文未列 NCI C-code；外部 CT 发布中常以 NCI C-code 维护——例如旧笔记曾提及 `C179591`/`C179590`，提交 Define-XML 前请务必以项目锁定版本的 NCI EVS CDISC CT 文件逐字核对）。

> [!warning] 常见混淆：OI 不是 Findings 域，也不允许加自定义列！
> - **没有** `OITESTCD`、`OITEST`、`OIORRES`、`OISTRESC`、`OIDTC`、`OIMETHOD`、`OISPEC`、`USUBJID` 等变量。
> - **Assumption 5** 明确要求：*Variables not listed in the OI domain specification table should not be used in OI data sets.* 需要更细的分类层级时，**纵向增加 `OIPARMCD`/`OIPARM`/`OIVAL` 行**，绝不横向加列。

---

## 4. 关键假设与建模规则（Assumptions 1–5 精要）

1. **适用对象边界（Assumption 1）**：涵盖病毒、病原体、寄生虫以及**非致病正常菌群**（如肠道正常菌群）。**严禁**用于宿主物种（如临床前实验动物），**严禁**存储非分类学特征（如药敏、生长速率）。
2. **`NHOID` 唯一性与粒度拆分（Assumption 2a）**：
   - 一个 `NHOID` 必须唯一代表一套完整的 `OIPARMCD`/`OIVAL` 组合。
   - **硬规则**：若两个生物前两层完全相同，但其中一个鉴定到了第 3 层、另一个未鉴定到第 3 层，**必须分配两个不同的 `NHOID`**！
3. **`NHOID` 命名来源（Assumption 2b）**：由申办方定义且直观可读，优先源于：① 实验室报告或研究者指定的名称；② 已发表文献或数据库中的参考株通用名（例如 HCV 参考株 H77 可填 `"H77"` 或 `"HCV1a-H77"`）。
4. **跨域引用原则（Assumption 3）**：在允许使用 `NHOID` 且以该非宿主生物为观测对象的域中，通过 `NHOID` 关联/合并回 `OI` 获取完整分类身份。
5. **分类层级纵表规则（Assumption 4）**：
   - 仅限分类学命名术语（官方分类阶元如 species，及常用分组词如 subtype、group、strain，或特定领域常用术语如结核的 spoligotype）。
   - **按 least specific → most specific 顺序排列，且 `OISEQ` 递增**。
6. **禁止扩展变量（Assumption 5）**：规范表未列出的 7 个变量以外的字段，不应出现在 `oi.xpt` 中。
7. **全 `Req` 无空值**：只为“实际已知/实际鉴定到”的层级建行；未鉴定到的层级直接不建行，禁止造 `OIVAL = ""` 或 `"UNKNOWN"` 凑行数。
8. **区分原例与目标术语版本**。IG 3.4 Example 1 保留 `SPCIES`（6 个字符）、`GENTYP` 和 `SUBTYP`。本例使用的 SDTM CT 2026-03-27 和 2026-09-25 中，`Species`、`Genotype`、`Subtype` 对应 `SPECIES`、`GENOTYPE`、`SUBTYPE`。提交前按目标版本核对短码和名称的配对。

---

## 5. 与其他域的关联与跨表架构

```mermaid
flowchart LR
    OI["OI (Study Reference)<br/>主键: NHOID, OISEQ<br/>分类学身份名册"]
    MS["MS (Findings)<br/>NHOID (Perm)<br/>药物敏感性/耐药"]
    GF["GF (Findings)<br/>NHOID (Perm)<br/>非宿主基因组/变异"]
    IS["IS (Findings)<br/>NHOID (v3.4 新增)<br/>抗微生物免疫学评估"]
    MB["MB (Findings)<br/>⚠ 禁止使用 NHOID<br/>(MB Assumption 4)"]
    OI -- "NHOID" --> MS
    OI -- "NHOID" --> GF
    OI -- "NHOID" --> IS
    MB -. "通过 --REFID / --LNKID / RELREC<br/>或生物名语义与 MS/GF 联动" .-> MS
```

- **与 [[MS_微生物药敏]]（使用 `NHOID`，`Perm`）**：当非宿主生物是 `MSTEST` 的检测对象时，填入与 `OI` 完全一致的 `NHOID`；药敏结果留在 `MS`，分类详情查 `OI`。
- **与 [[GF_基因组学发现]]（使用 `NHOID`，`Perm`）**：`GF` Assumption 2a 明确规定——对受试者样本中非宿主生物进行基因检测/测序时，**必须填充 `NHOID`** 以区分于宿主自身基因数据（并配合 `GFSYM`/`GFSEQID` 等）。
- **与 [[IS_免疫原性样本评估]]（v3.4 新增 `NHOID`）**：Appendix E（PDF p. 456）确认 `IS` 新增 6 个变量包含 `NHOID`——当免疫学检测直接评估宿主抗体对某微生物/毒株的效应（该微生物即检测主体）时，用 `NHOID` 指向 `OI`。
- **与 [[MB_微生物学样本]]（⚠ 重大禁令！）**：**SDTMIG v3.4 `MB` Assumption 4（PDF p. 252）白纸黑字写明：*"The variable NHOID is not allowed for use in the MB domain."*（`MB` 域不允许使用 `NHOID` 变量！）** 原因是 `MB` 的目的是从样本中“检测/鉴定”存在哪种生物（结果写在 `MBORRES`/`MBSTRESC`），而非以已知 `NHOID` 作为主体。旧版文档误写“项目可在 MB 使用 NHOID”已在此更正。
- **与 [[MI_显微镜发现]] / [[BS_生物样本发现]] / [[BE_生物样本事件]]**：样本培养起止与采集等事件进 `BE`（用 `BEREFID`/`BELNKID` 关联 `MB`/`MS`），样本属性进 `BS`，组织切片显微镜所见进 `MI`；均不与 `OI` 重复存储分类阶元。
- **与 [[DM_人口学]] / [[SUPP_补充限定]] / [[RELREC_记录关系]]**：`OI` 无 `USUBJID`，不与 `DM` 直接相连；Assumption 5 禁用未列变量，更多层级通过加行而非 `SUPPOI` 表达；正常引用仅靠 `NHOID` 键，无需强建 `RELREC`。

---

## 6. 官方完整示例（SDTMIG v3.4 Example 1，PDF pp. 442–443）

以下 **14 行**完整摘自 **SDTMIG v3.4 Section 9.2 Example 1**，演示两株 HIV、一株临床 HCV 及一株参考株 HCV（`H77`）的纵表分类登记：

| Row | STUDYID | DOMAIN | NHOID | OISEQ | OIPARMCD | OIPARM | OIVAL |
|---:|---|---|---|---:|---|---|---|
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

**要点解读**：
- **行 1–4 vs 行 5–8**：`HIV1MC`（C 亚型）与 `HIV1MB`（B 亚型，用作参考）前三层完全相同，仅 Subtype 不同 → 各自独立 `NHOID`。
- **行 9–11**：`HCV2C` 仅鉴定到 3 层（Species → Genotype → Subtype），无需强凑 Type/Group 行。
- **行 12–14**：`H77` 是已知 HCV 1a 参考株，单独建 `NHOID = "H77"` 与临床分离株区分。
- **全局无 `USUBJID`、`--DTC`**：若受试者在 `MS`/`GF`/`IS` 测到 HIV-1 M 群 C 亚型，只需写 `NHOID = "HIV1MC"` 即可回溯。

---

## 7. SAS / SQL 参考派生骨架

```sas
/* 下列短码按 SDTM CT 2026-03-27 映射，保留上文 IG 原始案例供对照。 */
/* 构建 OI 研究参考数据集示例（7 个 Req 变量，按 NHOID + 层级顺序生成 OISEQ） */
data work.oi_raw;
    length STUDYID $20 DOMAIN $2 NHOID $40 OIPARMCD $8 OIPARM $40 OIVAL $200 _lvl 8;
    infile datalines dlm='|' truncover;
    input NHOID $ _lvl OIPARMCD $ OIPARM $ OIVAL $;
    STUDYID = "STUDY123";
    DOMAIN  = "OI";
datalines;
HIV1MC|1|SPECIES|Species|HIV
HIV1MC|2|TYPE|Type|1
HIV1MC|3|GROUP|Group|M
HIV1MC|4|SUBTYPE|Subtype|C
HCV2C|1|SPECIES|Species|HCV
HCV2C|2|GENOTYPE|Genotype|2
HCV2C|3|SUBTYPE|Subtype|C
;
run;

/* 按 NHOID 与层级由粗到细排序并派生连续 OISEQ，严格检查重复层级 */
proc sort data=work.oi_raw out=work.oi_checked nodupkey dupout=work.oi_dup;
    by STUDYID NHOID OIPARMCD;
run;
data _null_;
    if n_bad>0 then do;
        put 'ERROR: 同一研究、NHOID、OIPARMCD 重复，请核对 work.oi_dup 与原表。' n_bad=;
        abort cancel;
    end;
    stop;
    set work.oi_dup nobs=n_bad;
run;

proc sort data=work.oi_checked;
    by STUDYID NHOID _lvl;
run;

data sdtm.oi(label="Non-host Organism Identifiers" keep=STUDYID DOMAIN NHOID OISEQ OIPARMCD OIPARM OIVAL);
    set work.oi_checked;
    by STUDYID NHOID;
    if first.NHOID then OISEQ = 1;
    else OISEQ + 1;
    label
        STUDYID  = "Study Identifier"
        DOMAIN   = "Domain Abbreviation"
        NHOID    = "Non-host Organism Identifier"
        OISEQ    = "Sequence Number"
        OIPARMCD = "Non-host Organism ID Element Short Name"
        OIPARM   = "Non-host Organism ID Element Name"
        OIVAL    = "Non-host Organism ID Element Value"
    ;
run;
```

---

## 8. 常见错误与 Pinnacle 21 核查清单

> **SD1005**　本章独立示例使用 STUDY123。并入另一项演示研究时，要先用同一份研究主数据生成标识，并同步核对 NHOID 的引用。真实项目不得通过全表覆盖 STUDYID 合并不同研究。

| # | 常见错误 | 典型 P21 / 审阅问题 | 正确处理 |
|---:|---|---|---|
| 1 | 在 `OI` 里添加 `USUBJID`、`VISIT`、`OIDTC`、`OISPEC` 等列 | 违反 Assumption 5 / 非法变量 | 仅保留官方 7 个变量；新增分类层级改用加行 |
| 2 | 在 **`MB` 域** 里加 `NHOID` 关联 `OI` | 违反 `MB` Assumption 4 | `MB` 严禁 `NHOID`；仅在 `MS`/`GF`/`IS` 按规则使用 |
| 3 | 前两层相同、第三层有无不同却共用一个 `NHOID` | 违反 Assumption 2a | 拆分为两个不同的 `NHOID` |
| 4 | 层级顺序颠倒（Subtype 在前、Species 在后） | 违反 Assumption 4c | 由粗到细（least to most specific）排布，`OISEQ` 递增 |
| 5 | 把药敏（S/I/R、MIC）或宿主动物（Mouse/Monkey）放进 `OI` | 违反 Assumption 1 | 药敏进 `MS`；`OI` 严禁宿主物种 |
| 6 | 主键写成 `USUBJID` 或误把 `OISEQ` 留空/重复 | 违反 Section 3.2.1 主键 `NHOID, OISEQ` | 确认 `NHOID, OISEQ` 唯一且非空 |
| 7 | `OIVAL` 留空或填 `UNKNOWN` 凑满层级 | 7 变量全 `Req`，不得空值 | 未鉴定层级直接不建记录 |
| 8 | 忽略历史示例与目标 CT 的差别或 `OIPARMCD`/`OIPARM` 错配 | CT 不一致 / 语义矛盾 | 严格对照 `(OIPRMCD)` / `(OIPRM)` CT 并保持成对 |
| 9 | 项目无非宿主生物分类需求却提交空 `oi.xpt` | 不必要的空数据集 | 按需提交，无数据则不提交 |
| 10 | 跨表 `NHOID` 大小写或空格不一致 | `MS`/`GF`/`IS` 关联孤儿值 | 统一构造规则并在 `Define-XML` 注明 |

---

## 9. Define-XML 与 cSDRG 声明要点

- **Define-XML**：Dataset Class 设为 `Study Reference`，`IsReferenceData="Yes"`，`Repeating="Yes"`，主键顺序（`KeySequence`）标注为 **`NHOID` (1), `OISEQ` (2)**；`OIPARMCD`/`OIPARM` 绑定项目锁定版本的 CT codelist `(OIPRMCD)` / `(OIPRM)`；不要声明域级版本号。
- **cSDRG**：简述 `NHOID` 的命名规则（实验室报告名 vs 数据库参考株名）、参考株与临床分离株区分策略、以及哪些下游域（如 `MS`/`GF`/`IS`）通过 `NHOID` 引用 `OI`。

---

## 10. v3.4 与 v3.3 差异（对照）

| 维度 | SDTMIG v3.3 | SDTMIG v3.4 | 升级影响与动作 |
|---|---|---|---|
| 变量与结构 | 7 个变量（全 `Req`），一生物一分类层级一行 | **无增删变量**，结构与官方 Example 1 完全一致 | 物理结构兼容 |
| 主键与域版本 | Section 3.2.1 为 `NHOID, OISEQ`；标注域级版本号 | Section 3.2.1 仍为 **`NHOID, OISEQ`**；**移除域级版本号**（Appendix E §2.5） | Define-XML 删除域级版本声明 |
| CT 标注 | `(OIPRMCD)` / `(OIPRM)` 随 CT 更新 | 规范表为 `(OIPRMCD)` / `(OIPRM)`、`OIVAL` 为 `*` | 升级至与 v3.4 匹配的 NCI EVS CT 版本 |
| 关联域扩张 | 主要配合 `MS` | **新增 `GF`（含 Assumption 2a 强制 `NHOID`）与 `IS` 新增 `NHOID`**；重申 **`MB` 禁用 `NHOID`** | 审视 `GF`/`IS`/`MS` 的 `NHOID` 覆盖与 `MB` 合规 |

---

## 11. 常见 FAQ

- **Q1：`OIPARMCD` 和 `OIPARM` 一定要照抄 `SPCIES`/`GROUP`/`GENTYP`/`SUBTYP` 吗？**
  不一定只限于这几个，但必须属于 `(OIPRMCD)`/`(OIPRM)` 受控术语或符合 CT 扩展规则，并仅限分类学命名（如结核研究里的 spoligotype）。
- **Q2：两个受试者都检出了 HIV-1 M 群 C 亚型，且一个用参考株、一个来自临床分离，要建两个 `NHOID` 吗？**
  若分类完全相同且研究不需区分株来源，可共用；若如官方示例 `H77` 一样需要区分“参考株”与“临床分离株”，应分别赋予独立 `NHOID` 并在 cSDRG 说明。
- **Q3：为什么官方 `OI` 的 `Keys` 没写 `STUDYID`？**
  Section 3.2.1 表中多数单研究参考数据集（如 `OI`）将自然主键精简列为 `NHOID, OISEQ`（以协助审阅者定位唯一记录）。在跨研究池化场景下通常仍会与 `STUDYID` 联合识别，但单研究 `Define-XML` 应以 `NHOID, OISEQ` 为核心。

---

## 12. 折叠自测题（8 题，点击展开核对答案）

<details>
<summary>1. SDTMIG v3.4 主 IG 第 9 章中，哪几个研究参考域提供了完整变量规范表？</summary>

仅 **`OI`（Section 9.2）**。`DI`（Section 9.1）仅给出外部 `SDTMIG-MD` 引用；原 `PB`（Section 9.3）已随 `SDTMIG-PGx` 退场从 v3.4 主 IG 中删除。
</details>

<details>
<summary>2. `OI` 在 SDTMIG v3.4 Section 3.2.1 中的官方主键是什么？是否含 `STUDYID` 或 `USUBJID`？</summary>

官方主键为 **`NHOID, OISEQ`**，**既不含 `STUDYID`，也不含 `USUBJID`**。
</details>

<details>
<summary>3. `OI` 共有几个标准变量？其中哪个是数值型？Core 分布如何？</summary>

共 **7 个标准变量**（`STUDYID`, `DOMAIN`, `NHOID`, `OISEQ`, `OIPARMCD`, `OIPARM`, `OIVAL`），**全部为 `Req`**；仅 **`OISEQ`** 为 `Num`，其余 6 个均为 `Char`。
</details>

<details>
<summary>4. 能否在 `MB` 域中添加 `NHOID` 来关联 `OI`？为什么？</summary>

**绝对不行！** SDTMIG v3.4 **`MB` Assumption 4（PDF p. 252）明确规定 `NHOID` 不允许在 `MB` 域中使用**。通过 `NHOID` 关联 `OI` 的域是 **`MS`、`GF`、`IS`**。
</details>

<details>
<summary>5. 两株病毒的前两层分类（Species/Type）完全相同，但 A 株鉴定到 Subtype，B 株未鉴定到，应如何分配 `NHOID`？</summary>

根据 **Assumption 2a**，必须分配**两个不同的 `NHOID`**，因为 `NHOID` 唯一代表其“全部已知 `OIPARMCD`/`OIVAL` 组合”。
</details>

<details>
<summary>6. 对受试者样本中的流感病毒做耐药基因位点测序，应该放在哪个域？`NHOID` 是否必填？</summary>

基因位点/序列变异结果放 **`GF` 域**（`GF` Assumption 2a 要求**必须填充 `NHOID`** 以区分于人类宿主基因）；若同时给出“敏感/耐药”药敏结论，药敏部分放 **`MS` 域**。
</details>

<details>
<summary>7. 项目想记录某个细菌的“菌落生长速率”和“最细一级的血清型”，应该放哪里？</summary>

“血清型”（分类学命名）可作为 **`OI`** 中新的一行（如 `OISEQ` 递增的 `OIPARMCD`/`OIPARM`/`OIVAL`）；“生长速率”属于非分类学特征，**严禁放入 `OI`**（Assumption 1），应按观测性质放入 `MB` 等相关域。
</details>

<details>
<summary>8. 官方 `OI` Example 1 中 Species 的 `OIPARMCD` 是 `SPECIES` 还是 `SPCIES`？`OISEQ` 排列顺序有什么硬要求？</summary>

官方 Example 1 写的是 **`SPCIES`**（历史短码，本文 SAS 示例按 2026-03-27 版映射为 `SPECIES`）；`OISEQ` 必须按分类层级 **least specific → most specific（由粗到细）**递增排列。
</details>

---

## 相关笔记

- [[00_SDTM教程总索引]]
- [[03_域的分类与数据集结构]]
- [[04_变量角色与Core属性]]
- [[05_变量命名与派生规则]]
- [[07_受控术语与编码]]
- [[09_DefineXML与Pinnacle21]]
- [[10_版本差异_v3.3与v3.4]]
- [[MB_微生物学样本]]
- [[MS_微生物药敏]]
- [[GF_基因组学发现]]
- [[IS_免疫原性样本评估]]
- [[MI_显微镜发现]]
- [[BS_生物样本发现]]
- [[BE_生物样本事件]]
- [[SUPP_补充限定]]
- [[RELREC_记录关系]]
- [[DI_器械标识]]
- [[PB_药物基因组生物标志物标识]]
