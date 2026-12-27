---
title: BE 生物样本事件（Biospecimen Events）
tags:
  - SDTM
  - SDTMIG34
  - 事件类
  - BE
  - 生物样本
  - Spec参考
category: 事件类域
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
related:
  - "[[00_SDTM教程总索引]]"
  - "[[BS_生物样本发现]]"
  - "[[RELSPEC_相关样本_v3.4]]"
  - "[[GF_基因组学发现]]"
  - "[[CP_细胞表型发现]]"
  - "[[LB_实验室检查]]"
  - "[[DI_器械标识]]"
  - "[[DM_人口学]]"
  - "[[SUPP_补充限定]]"
  - "[[RELREC_记录关系]]"
created: 2026-12-06
updated: 2026-12-20
---

# BE 生物样本事件（Biospecimen Events）

> [!summary] 定位：写 BE Spec 的单点参考手册（v3.4 新并入正式域，无需再翻 IG 3.4）
> - BE 记录**“生物样本自身经历了什么动作”**——采集、速冻、储存、解冻、提取、分装、测序、运输、销毁等生命周期事件；它**不记录受试者医学事件**，也**不记录测量结果值**。
> - **v3.4 重大变更**：BE（连同 `BS`、`RELSPEC`）从 **SDTMIG-PGx（2015-05-26 临时版）** 复制并最小化更新后正式并入 SDTMIG v3.4 主 IG，用于准备废弃 SDTMIG-PGx。原文同步更新了 `BETERM`/`BEDECOD`，并将旧域简称 **`PF` 更新为 `GF`**（Genomics Findings）。
> - 本文档完整收录 **SDTMIG v3.4 Section 6.2.2（PDF 第 143–148 页）** 及 Section 3.2.1 / Appendix E（PDF p.453, p.455）的全部元数据、**25 个标准变量逐字规范**、**7 条 Assumptions**、**2 个官方完整示例（含 `BE+SUPPBE+BS+RELSPEC+RELREC` 联动）**、**Spec/SAS 实战与 P21/cSDRG 核查对照**。
> - Excel 可直接复制粘贴的 Spec 模板：[BE_Variables_IG34.csv](../11_Spec模板库/BE_Variables_IG34.csv)（25 个标准变量，UTF-8 with BOM）。

分类：事件类域 ｜ 总索引：[[00_SDTM教程总索引]] ｜ 相关：[[BS_生物样本发现]]、[[RELSPEC_相关样本_v3.4]]、[[GF_基因组学发现]]、[[CP_细胞表型发现]]、[[LB_实验室检查]]、[[DI_器械标识]]、[[DM_人口学]]、[[SUPP_补充限定]]、[[RELREC_记录关系]]

> [!note] 官方修订背景提示（PDF p.143 原文声明）
> BE、BS 与 RELSPEC 域的规范、假设与示例从 2015-05-26 发布的临时标准 **SDTMIG-PGx** 复制并做了最小化更新，目的是为 SDTMIG v3.4 发布后 **SDTMIG-PGx 的退役（retirement/deprecation）** 做准备。官方同时注明：这三个域目前正在进行大规模修订，将在 v3.4 **之后**的未来 SDTMIG 版本中发布更新版。

---

## 1. BE 定位与边界（放什么 / 不放什么）

**核心判准**：问两个问题——① **事件主体是样本还是人？** ② **记录的是“动作/过程”还是“测量结果/样本家谱”？**

| 业务场景 | 主体 / 性质 | 正确归属域 |
|---|---|---|
| 静脉采血、组织取材、拭子采集、脑组织收集 | 样本动作 | **`BE`** |
| 速冻（Flash Freezing）、解冻（Thawing）、离心、分装（Aliquoting）、RNA/DNA 提取、储存、运输、测序动作、销毁 | 样本动作 | **`BE`** |
| 样本体积 `2 cm3` / `12 mL`、速冻温度 `-80 C`、速冻介质 `DRY ICE/ISOPROPANOL`、RNA 完整性值 `RIN = 9.3` | 样本特征/质控发现 | **[[BS_生物样本发现]]** |
| 全血 → 血浆 → RNA → 3 管分装的父子衍生层级关系 | 样本间家谱 | **[[RELSPEC_相关样本_v3.4]]** |
| 测序/基因分型/表达谱的变异与生物标志物结果（替代旧版 `PF`） | 基因组学发现 | **[[GF_基因组学发现]]** |
| 流式细胞术等细胞表型/受体占有率检测结果 | 细胞表型发现 | **[[CP_细胞表型发现]]** |
| 常规血生化、血常规、尿液等临床化验结果 | 临床实验室发现 | **[[LB_实验室检查]]** |
| 采血管、冰箱、运输箱、纯化试剂盒等器械自身标识与属性 | 器械参考元数据 | **[[DI_器械标识]]**（及 `DO`） |
| 受试者头痛、晕针、因采样引发的局部血肿或住院 | 受试者医学事件 | **[[AE_不良事件]]** / **[[CE_临床事件]]** / **[[HO_医疗接触]]** |

> [!tip] 零基础记忆：BE 是样本的“旅行日记”，BS 是“体检报告”，RELSPEC 是“家族族谱”
> 一份血样被抽出来、离心、运去中心实验室、提取 RNA、分装成 3 管——这些**每一步动作**写在 **BE**；这管血 `12 mL`、提出来的 RNA `RIN = 9.3`——这些**测出来的指标**写在 **BS**；谁是谁的父样本、哪 3 管是等分出来的——这张**家谱**写在 **RELSPEC**；最终测序出来的基因结果写在 **GF**。四者靠统一的一套**样本编号（`--REFID` / `RELSPEC.REFID`）**串联！

---

## 2. 数据集级元数据与物理结构（Datasets Spec 直接抄）

### 2.1 `Datasets` 表标准元数据

| 元数据属性 | 标准取值 | 备注 |
|---|---|---|
| Dataset Name | `BE` | 域缩写大写 |
| Filename | `be.xpt` | SAS Transport V5 文件名小写 |
| Dataset Label | `Biospecimen Events` | ≤40 字符 |
| Class | `EVENTS` | 事件类域（General Observation Class） |
| Structure | `One record per instance per biospecimen event per biospecimen identifier per subject` | 每个受试者每个样本标识下、每类事件的每次发生各一行 |
| Purpose | `Tabulation` | 制表数据集 |
| Repeating | `Yes` | 同一受试者、同一样本均有多行 |
| IsReferenceData | `No` | 受试者级样本事件数据 |
| Primary Keys（实操/修正） | `STUDYID`, `USUBJID`, `BEREFID`, `BETERM`, `BESTDTC` | ⚠️ 见下方 IG 3.4 原文笔误说明 |
| 配套数据集 | `SUPPBE`（如存 `BESPEC`）、`BS`、`RELSPEC`、`DI`（如用 `SPDEVID`）、`RELREC` | 按实际收集与使用范围提交 |
| 标准变量总数 | **25 个** | **Req 5 / Exp 5 / Perm 15**；**Char 20 / Num 5**（`BESEQ`, `VISITNUM`, `VISITDY`, `BESTDY`, `BEENDY` 为 Num） |

> [!warning] IG 3.4 原文笔误勘误（Section 3.2.1 Keys）
> 在 `SDTMIG_v3.4.pdf` 的 **Section 3.2.1 Dataset-level Metadata** 汇总表中，`BE` 的 Keys 被印刷为 `STUDYID, USUBJID, BEREFID, BETERM, BESDTC`。但 `BE` 规范表中**并不存在 `BESDTC`**，实际变量名为 **`BESTDTC`**（`Start Date/Time of Biospecimen Event`）。编写项目 Spec、Define-XML 与 P21 核查时，应统一使用 **`BESTDTC`**。

**关于 BE 的“多次发生（per instance）”**：同一份样本若冻融两次，就有两次 `FREEZING` 和两次 `THAWING` 记录，各占一行；`BESEQ` 保证受试者内物理记录唯一。

---

## 3. 官方物理顺序 25 变量逐字规范表（Variables Spec 直接抄）

> 写 Excel Spec 想整列复制粘贴？直接打开：[BE_Variables_IG34.csv](../11_Spec模板库/BE_Variables_IG34.csv)（UTF-8 with BOM，Windows Excel 双击不乱码）。

### 3.1 功能分组速记导航（5 组共 25 个）

| 分组 | 回答的问题 | 包含变量 | 数量 |
|---|---|---|---:|
| ① 标识类（Identifier） | 哪项研究、哪位受试者、哪台设备、哪件样本？ | `STUDYID`、`DOMAIN`、`USUBJID`、`SPDEVID`、`BESEQ`、`BEGRPID`、`BEREFID`、`BESPID` | 8 |
| ② 主题与同义（Topic / Synonym） | 样本经历了什么动作？标准术语是什么？ | `BETERM`、`BEMODIFY`、`BEDECOD` | 3 |
| ③ 分组类（Grouping） | 属于生命周期哪个阶段？ | `BECAT`、`BESCAT` | 2 |
| ④ 记录/变量限定（Record / Variable Qualifier） | 解剖部位？哪一方负责保管？保管方标识（Variable Qualifier）？ | `BELOC`、`BEPARTY`、`BEPRTYID` | 3 |
| ⑤ 时间类（Timing） | 哪个采集访视？何时采的样？何时做的处理？持续多久？ | `VISITNUM`、`VISIT`、`VISITDY`、`BEDTC`、`BESTDTC`、`BEENDTC`、`BESTDY`、`BEENDY`、`BEDUR` | 9 |

### 3.2 官方物理顺序 25 变量逐字规范表

> 表中 Origin 为可能的数据来源或处理方式。按实际采集与派生流程选择。Define-XML 2.1 分开记录 Type 和适用的 Source，例如供应商采集的数据用 `Type="Collected"`、`Source="Vendor"`，不直接照抄含斜杠的简写。

| # | Variable Name | 官方 Variable Label | Type | CT / Codelist / Format¹ | Role | Core | Spec 常用 Origin | 中文释义与 CDISC Notes 完整细则 |
|---:|---|---|---|---|---|---|---|---|
| 1 | `STUDYID` | Study Identifier | Char | — | Identifier | **Req** | Protocol | 研究唯一编号；全库所有域取值必须完全一致。 |
| 2 | `DOMAIN` | Domain Abbreviation | Char | `BE` | Identifier | **Req** | Assigned | 域两字符缩写，固定填 `"BE"`。 |
| 3 | `USUBJID` | Unique Subject Identifier | Char | — | Identifier | **Req** | Derived | 跨该产品所有研究及申报的全局唯一受试者编号；须存在于 `DM.USUBJID`。 |
| 4 | `SPDEVID` | Sponsor Device Identifier | Char | — | Identifier | Perm | CRF / Vendor | 申办方器械/容器/设备编号（如采血管、冰箱、运输箱、纯化试剂盒）。**使用此变量时须配套提交 `DI` 数据集**（见 [[DI_器械标识]]）。 |
| 5 | `BESEQ` | Sequence Number | **Num** | — | Identifier | **Req** | Derived | 受试者内唯一记录序号。可为任意有效数字（含小数），不必从 1 开始。 |
| 6 | `BEGRPID` | Group ID | Char | — | Identifier | Perm | Derived / Assigned | 可选分组标识，用于将同一受试者在本域内的一组相关记录串联在一起。 |
| 7 | `BEREFID` | Reference ID | Char | — | Identifier | Exp | CRF / Vendor | 受事件影响或由事件创建的样本内部/外部唯一标识（如分装时填**子样本** ID 而非父样本 ID）。**仅限存放样本 ID**。 |
| 8 | `BESPID` | Sponsor-Defined Identifier | Char | — | Identifier | Perm | CRF / Vendor | 可选的申办方自定义参考号（例如 CRF 行号、LIMS 流水号）。 |
| 9 | `BETERM` | Reported Term for the Biospecimen Event | Char | — | **Topic** | **Req** | CRF / Vendor | 事件观察的 Topic 变量：原文或预设的事件名称。**v3.4 已相对 SDTMIG-PGx 更新**。 |
| 10 | `BEMODIFY` | Modified Reported Term | Char | — | Synonym Qualifier | Perm | Derived / Assigned | 若出于编码目的修改了 `BETERM`，修改后的文本放于此处。 |
| 11 | `BEDECOD` | Dictionary-Derived Term | Char | `(BEDECOD)` | Synonym Qualifier | Perm | Derived / Assigned | `BETERM` 或 `BEMODIFY` 的词典派生文本描述（若适用）。**v3.4 已相对 SDTMIG-PGx 更新**。 |
| 12 | `BECAT` | Category for Biospecimen Event | Char | — | Grouping Qualifier | Perm | Assigned | 定义 Topic 值的大类。原文举例：`COLLECTION`, `PREPARATION`, `TRANSPORT`（官方 Ex2 亦用 `EXTRACTION`, `STORING`）。 |
| 13 | `BESCAT` | Subcategory for Biospecimen Event | Char | — | Grouping Qualifier | Perm | Assigned | `BECAT` 取值的进一步细分。 |
| 14 | `BELOC` | Anatomical Location of Event | Char | `(LOC)` | Record Qualifier | Perm | CRF | 与事件相关的受试者解剖部位（如 `BRAIN`, `LUNG`）。仅受试者直接参与并受影响时填（**Assumption 3**）。 |
| 15 | `BEPARTY` | Accountable Party | Char | `*` | Record Qualifier | Perm | CRF / Vendor | 执行 `BETERM` 活动后对可转移对象（样本）负责的主体（如个人、机构如 `SPONSOR`/`ABC LAB`、或作为代理的地点如 `SITE`）。通常与 `BEPRTYID` 配套。 |
| 16 | `BEPRTYID` | Identification of Accountable Party | Char | — | **Variable Qualifier** | Perm | CRF / Vendor | 执行 `BETERM` 后负责样本的具体主体标识（如中心号 `01`, `05`）。若 `BEPARTY` 已唯一标识责任方，可为空。*注：PDF p.143 原印 `Record Qualifier`，已按 CDISC 官方 Errata 更正为 `Variable Qualifier`。* |
| 17 | `VISITNUM` | Visit Number | **Num** | — | **Timing** | Exp | CRF / Derived | 临床访视数值编号（用于排序）。**Assumption 6c：所有记录均指向原始样本采集的访视**。 |
| 18 | `VISIT` | Visit Name | Char | — | **Timing** | Perm | CRF / Derived | 方案定义的临床访视名称。**Assumption 6c：指向原始样本采集的访视**。 |
| 19 | `VISITDY` | Planned Study Day of Visit | **Num** | — | **Timing** | Perm | Derived / Protocol | `VISIT` 的计划研究日（整数）。**Assumption 6c：指向原始样本采集的访视**。 |
| 20 | `BEDTC` | Date/Time of Specimen Collection | Char | `ISO 8601 datetime or interval` | **Timing** | Exp | CRF / Vendor | **样本采集日期时间**（非数据收集日！）。提取/衍生样本**必须从父样本继承复制**（**Assumption 6b**）。 |
| 21 | `BESTDTC` | Start Date/Time of Biospecimen Event | Char | `ISO 8601 datetime or interval` | **Timing** | Exp | CRF / Vendor | 生物样本事件开始日期时间。 |
| 22 | `BEENDTC` | End Date/Time of Biospecimen Event | Char | `ISO 8601 datetime or interval` | **Timing** | Exp | CRF / Vendor | 生物样本事件结束日期时间。**Assumption 6a：若结束时间与开始时间相同，留空**。 |
| 23 | `BESTDY` | Study Day of Start of Biospecimen Event | **Num** | — | **Timing** | Perm | Derived | 事件开始相对 `DM.RFSTDTC` 的实际整数研究日（无第 0 天）。 |
| 24 | `BEENDY` | Study Day of End of Biospecimen Event | **Num** | — | **Timing** | Perm | Derived | 事件结束相对 `DM.RFSTDTC` 的实际整数研究日（无第 0 天）。 |
| 25 | `BEDUR` | Duration of Biospecimen Event | Char | `ISO 8601 duration` | **Timing** | Perm | CRF | 直接收集的持续时间与单位（如 `P1DT2H`）。仅当 CRF 直接收集且非由起止日期派生时使用。 |

> **IG 原文表注说明**：
> - ¹ `*` 表示变量可能受控术语约束；`(CODELIST)` 表示直接绑定 CDISC/NCI 官方代码表；`ISO 8601 datetime or interval` 与 `ISO 8601 duration` 为 v3.4 细化后的时间格式标签。

---

## 4. 固定受控术语（CT）与 `SUPPBE` 常用清单

### 4.1 `BE` 直接关联的官方代码表

| 对应变量 | Codelist Name | NCI 参考码 | 说明与官方示例值 |
|---|---|---|---|
| `DOMAIN` | `DOMAIN` | `C66734` | 固定填 `BE` |
| `BEDECOD` | `(BEDECOD)` | `C124297` | 样本生命周期标准动词。官方案例示例：`COLLECTING`, `FLASH FREEZING`, `STORING`, `THAWING`, `SHIPPING`, `EXTRACTING`, `ALIQUOTING`, `SEQUENCING`, `FREEZING`（实际提交必须严格核对项目锁定的 CT 版本） |
| `BELOC` | `(LOC)` | `C74456` | 解剖部位。官方案例示例：`BRAIN`, `LUNG`（⚠️ 绝不可填冰箱/液氮罐编号） |
| `BEPARTY` | `*` | 申办方/扩展 CT | 责任方类别。官方案例：`SITE`, `ABC LAB`（常用还有 `SPONSOR`, `CENTRAL LAB`, `BIOREPOSITORY`, `COURIER`） |
| `SUPPBE.BESPEC` | `(SPECTYPE)` / `(GENSMP)` | `C78734` / `C111114` | 官方 Example 1 & 2 均用 `SUPPBE` 的 `QNAM=BESPEC` 记录样本类型：非遗传物质取 **`(SPECTYPE)`**（如 `TISSUE`, `BLOOD`, `PLASMA`），遗传物质取 **`(GENSMP)`**（如 `RNA`, `DNA`） |

### 4.2 `SUPPBE` 官方示例与常见补充限定词

| `IDVAR` | `QNAM` | `QLABEL` | `QVAL` 示例 / CT | `QORIG` | 使用场景 |
|---|---|---|---|---|---|
| `BEREFID` | `BESPEC` | `Specimen Type` | `TISSUE` / `BLOOD` / `PLASMA` / `RNA` | `CRF` / `Collected` | **IG 3.4 官方 Ex1 & Ex2 标准写法**：为样本补充样本类型（与 `--SPEC` 一致） |
| `BESEQ` | `BEFRZCYC` | `Freeze-Thaw Cycle Number` | `1`, `2`… | `Vendor` | 常见自定义：冻融次数记录 |
| `BESEQ` | `BESTLOC` | `Storage Location` | `FREEZER-3 / RACK-A` | `Vendor` | 常见自定义：储存设备/货架位置（避免错填进 `BELOC`） |
| `BESEQ` | `BETRANST` | `Transit Condition` | `DRY ICE` / `AMBIENT` | `Vendor` | 常见自定义：运输温控条件（若未作为 `BS` 测量提交） |

---

## 5. IG 3.4 官方 7 条 Assumptions 逐条全量精讲（PDF p.144–145）

| 编号 | 主题 | 官方规则核心内容与 Spec 落地要求 |
|---|---|---|
| **1** | 适用范围 | `BE` 记录影响或可能影响样本的任何动作（采集、冻融、分装、运输等）；**无论样本采集目的为何**（PK、生物标志物、基因组学、普通检验），均适用本域。 |
| **2** | `BEREFID` 指向规则 | `BEREFID` 标识**受该事件影响最大（most affected）的样本**。对于**分装（aliquoting）**等创建新样本的动作，应填**子样本 ID**（而非父样本 ID）。`BEREFID` 严禁存放样本 ID 以外的任何标识。 |
| **3** | `BELOC` 填写条件 | `BELOC` 存放受试者的相关解剖部位，因此**仅当受试者直接参与并受 `BETERM` 事件影响时才填写**（如采集行填 `BRAIN`；离心、储存、解冻、运输行均留空）。 |
| **4** | `BEPARTY` 与 `BEPRTYID` 配对 | 二者联合标识执行 `BETERM` 后对样本负责的个人或机构。例：`BETERM = COLLECTED` 时，`BEPARTY = SITE`、`BEPRTYID = 02`。若 `BEPARTY` 本身已能唯一标识责任方（如单申办方研究中的 `SPONSOR`），`BEPRTYID` 可留空。 |
| **5** | 责任方空值例外 | 通常 `BEPARTY`/`BEPRTYID` 指向动作后**持有样本**的一方。但在样本**丢失（lost）或销毁（destroyed）**等情况下，二者**可留空**。 |
| **6a** | `BESTDTC` 与 `BEENDTC` | 二者存放 `BETERM` 事件的开始与结束时间。**关键细则：如果事件结束时间与开始时间相同（瞬时事件），`BEENDTC` 应留空！** |
| **6b** | `BEDTC` 特殊语义 | **与其他 Events 域不同**，`BEDTC` **不存放数据收集日期时间**，而是存放**样本采集日期时间**（与发现类样本域 `--DTC` 对齐）。提取或衍生样本的 `BEDTC` **必须从父样本复制继承**。 |
| **6c** | `VISITNUM`/`VISIT`/`VISITDY` 语义 | **所有 BE 记录**的 `VISITNUM`、`VISIT`、`VISITDY` **均指向原始样本被采集时的那次访视**（即使后续处理、储存、运输发生在访视数天之后，也保留原始采集访视信息）。 |
| **7** | 一般不使用的变量 | 词典层级变量（`--LLT`, `--LLTCD`, `--PTCD`, `--HLT`, `--HLTCD`, `--HLGT`, `--HLGTCD`）；AE 专有变量（`--SEV`, `--SER`, `--ACN`, `--ACNOTH`, `--ACNDEV`, `--REL`, `--RELNST`, `--PATT`, `--OUT`, `--SCAN`, `--SCONG`, `--SDISAB`, `--SDTH`, `--SHOSP`, `--SLIFE`, `--SOD`, `--SMIE`, `--CONTRT`）；毒性变量（`--TOX`, `--TOXGR`）。 |

> [!important] 纠正旧版常见误解（Assumption 6a & 6c）
> 不少团队写 Spec 时容易犯两个反向错误：
> 1. **误以为处理/运输行 `VISITNUM` 要留空** → IG 3.4 **Assumption 6c** 与官方 Example 1、Example 2 全部明确：后续处理/储存/解冻/运输/提取/分装/测序行的 `VISITNUM`、`VISIT`、`VISITDY` **统一填写原始样本采集的访视**！
> 2. **误以为瞬时事件的 `BEENDTC` 要抄成等于 `BESTDTC`** → IG 3.4 **Assumption 6a** 明确：**当结束时间等于开始时间时，`BEENDTC` 留空**（如 Ex1 Row 1 采集行、Ex2 Rows 1–2, 5–7, 9–10）。

---

## 6. 易混变量与核心架构辨析

| 对比维度 | 左侧 | 右侧 | 一句话判定标准 |
|---|---|---|---|
| **两个日期** | `BEDTC`（样本采集时间） | `BESTDTC`/`BEENDTC`（事件起止时间） | 3 月 1 日采血、3 月 4 日提 RNA：两行的 `BEDTC` 都是 `3 月 1 日`，提 RNA 的 `BESTDTC` 是 `3 月 4 日`。 |
| **设备 vs 样本** | `SPDEVID`（设备/容器 ID） | `BEREFID`（样本 ID） | `SPDEVID` 放采血管、冰箱、液氮罐、纯化试剂盒 ID（须交 `DI`）；`BEREFID` 只放样本 ID。 |
| **位置 vs 储位** | `BELOC`（受试者解剖部位） | `SUPPBE.BESTLOC` / `SPDEVID`（冰箱/储位） | `BELOC` 仅在受试者身上采集/活检时填（`BRAIN`、`ARM`）；储存冰箱放 `SPDEVID` 或 `SUPPBE`。 |
| **责任方** | `BEPARTY`（责任方类型/通用名） | `BEPRTYID`（具体标识） | 有多个中心/实验室时用 `BEPARTY=SITE` + `BEPRTYID=01`；研究内唯一机构（如 `ABC LAB`）可只填 `BEPARTY`。 |
| **BE vs BS** | `BE`（动作与时间过程） | `BS`（样本测量与质控属性） | “进行了速冻（15:07–15:09）”放 `BE`；“速冻温度 -80℃、介质干冰/异丙醇”放 `BS`，通过 `RELREC` 或 `BEREFID=BSREFID` 互链。 |
| **BE vs RELSPEC** | `BE`（事件履历） | `RELSPEC`（父子衍生树） | 分装/提取时：`BE` 记事件动作（挂在子样本 `BEREFID` 上）；`RELSPEC` 记 `REFID`、`SPEC`、`PARENT`、`LEVEL`。 |
| **GF vs 旧版 PF** | **`GF`**（v3.4 正式基因组发现域） | `PF`（已废弃的 PGx 旧称） | v3.4 必须用 **`GF`**（`GFREFID`, `GFSEQ`），不要再引用已废弃的 `PF`。 |

---

## 7. IG 3.4 官方完整 Examples 精讲（PDF p.145–148）

### Example 1：脑组织样本采集 → 速冻 → 储存 → 解冻 → 运输（`BE + SUPPBE + BS + RELREC`）

**业务背景**：部分检测对样本速冻和运输时间极度敏感。受试者 `43871` 在基线访视（`VISITNUM=1`）采集脑组织 `1148.267`，随后速冻、入冰箱保存、解冻并运往唯一合作方 `ABC LAB`。

**`be.xpt`**（注：所有行保留原始 `BEDTC = 2005-03-20` 与 `VISITNUM = 1`, `VISIT = BASELINE`）

| Row | STUDYID | DOMAIN | USUBJID | SPDEVID | BESEQ | BEREFID | BETERM | BEDECOD | BEPARTY | BEPRTYID | BECAT | BELOC | VISITNUM | VISIT | BEDTC | BESTDTC | BEENDTC |
|---:|---|---|---|---|---:|---|---|---|---|---|---|---|---:|---|---|---|---|
| 1 | ABC134 | BE | 43871 | `TS409871` | 1 | `1148.267` | Collecting | `COLLECTING` | SITE | 01 | COLLECTION | `BRAIN` | 1 | BASELINE | 2005-03-20 | 2005-03-20T15:07 | *(空)* |
| 2 | ABC134 | BE | 43871 | | 2 | `1148.267` | Flash Freezing | `FLASH FREEZING` | SITE | 01 | PREPARATION | | 1 | BASELINE | 2005-03-20 | 2005-03-20T15:07 | 2005-03-20T15:09 |
| 3 | ABC134 | BE | 43871 | `309827` | 3 | `1148.267` | Storing | `STORING` | SITE | 01 | STORING | | 1 | BASELINE | 2005-03-20 | 2005-03-20T15:09 | 2005-03-21T10:29 |
| 4 | ABC134 | BE | 43871 | | 4 | `1148.267` | Thawing | `THAWING` | SITE | 01 | PREPARATION | | 1 | BASELINE | 2005-03-20 | 2005-03-21T10:29 | 2005-03-21T10:36 |
| 5 | ABC134 | BE | 43871 | `LN43871` | 5 | `1148.267` | Shipping | `SHIPPING` | `ABC LAB` | *(空)* | TRANSPORT | | 1 | BASELINE | 2005-03-20 | 2005-03-21T11:00 | 2005-03-21T15:00 |

- **`SPDEVID` 妙用**（需配套 `di.xpt`）：Row 1 标识采集容器、Row 3 标识冷冻冰箱、Row 5 标识运输容器。
- **Row 5 `BEPRTYID` 为空**：因为研究内只有一个 `ABC LAB`，`BEPARTY` 本身已足够唯一标识。

**`suppbe.xpt`**（用 `IDVAR = BEREFID` 挂接样本类型）

| Row | STUDYID | RDOMAIN | USUBJID | IDVAR | IDVARVAL | QNAM | QLABEL | QVAL | QORIG | QEVAL |
|---:|---|---|---|---|---|---|---|---|---|---|
| 1 | ABC134 | BE | 43871 | `BEREFID` | `1148.267` | `BESPEC` | SPECIMEN TYPE | `TISSUE` | CRF | |

**`bs.xpt`**（样本发现：体积、速冻温度与介质）

| Row | BSSEQ | BSGRPID | BSREFID | BSTESTCD | BSTEST | BSCAT | BSORRES | BSORRESU | BSSTRESC | BSSTRESN | BSSTRESU | BSSPEC | BSANTREG | VISITNUM | BSDTC |
|---:|---:|---|---|---|---|---|---|---|---|---:|---|---|---|---:|---|
| 1 | 1 | | `1148.267` | `VOLUME` | Volume | SPECIMEN MEASUREMENT | 2 | cm3 | 2 | 2 | cm3 | BRAIN | CEREBRAL AQUEDUCT | 1 | 2005-03-20 |
| 2 | 2 | `267FF` | `1148.267` | `TEMP` | Temperature | SPECIMEN HANDLING | -80 | C | -80 | -80 | C | BRAIN | CEREBRAL AQUEDUCT | 1 | 2005-03-20 |
| 3 | 3 | `267FF` | `1148.267` | `FFRZMAT` | Flash Freeze Material | SPECIMEN HANDLING | DRY ICE/ISOPROPANOL* | | DRY ICE/ISOPROPANOL* | | | BRAIN | CEREBRAL AQUEDUCT | 1 | `2005-03-20`* |

> [!warning] IG 3.4 Example 1 原文印刷笔误
> `bs.xpt` Row 3 原文将 `ISOPROPANOL` 误印为 `ISOPOPANOL`、将 `BSDTC` 截断误印为 `5-0`（上表已标注 `*` 供参考勘误）。

**`relrec.xpt`**（把“采集”与“体积”挂钩，把“速冻”与“温度+介质”挂钩）

| Row | STUDYID | RDOMAIN | USUBJID | IDVAR | IDVARVAL | RELTYPE | RELID |
|---:|---|---|---|---|---|---|---|
| 1 | ABC134 | BE | 43871 | `BESEQ` | 1 | | 1 |
| 2 | ABC134 | BS | 43871 | `BSSEQ` | 1 | | 1 |
| 3 | ABC134 | BE | 43871 | `BESEQ` | 2 | | 2 |
| 4 | ABC134 | BS | 43871 | `BSGRPID` | `267FF` | | 2 |

---

### Example 2：血浆游离 RNA（cfRNA）采集 → 离心 → 运输 → 提取 → 分装 → 测序与冻存（`BE + SUPPBE + BS + RELSPEC + RELREC + GF`）

**业务背景**：受试者 `MU-298` 在 `VISITNUM = 2` 采集全血 `298B1`，离心提取血浆 `298B1-1`，运至 `ABC LAB` 后用纯化试剂盒 `PURKIT` 提取 RNA `298R1-1R0`，再分装为 3 管（`298R1-1R1`、`298R1-1R2`、`298R1-1R3`）：第 1 管立即测序（结果存 **GF**），后 2 管冻存。

**`be.xpt`**（注意所有 10 行的 `VISITNUM = 2` 与 `BEDTC = 2010-04-01T11:50` 保持不变！）

| Row | BESEQ | SPDEVID | BEREFID | BETERM | BEDECOD | BEPARTY | BEPRTYID | BECAT | VISITNUM | BEDTC | BESTDTC | BEENDTC |
|---:|---:|---|---|---|---|---|---|---|---:|---|---|---|
| 1 | 1 | | `298B1` | Collecting | `COLLECTING` | SITE | 05 | COLLECTION | 2 | 2010-04-01T11:50 | 2010-04-01T11:50 | *(空)* |
| 2 | 2 | `293USHE8` | `298B1-1` | Extracting | `EXTRACTING` | SITE | 05 | EXTRACTION | 2 | 2010-04-01T11:50 | 2010-04-01T12:10 | *(空)* |
| 3 | 3 | | `298B1-1` | Shipping | `SHIPPING` | ABC LAB | | TRANSPORT | 2 | 2010-04-01T11:50 | 2010-04-01T15:00 | 2010-04-02T08:00* |
| 4 | 4 | `PURKIT` | `298R1-1R0` | Extracting | `EXTRACTING` | ABC LAB | | EXTRACTION | 2 | 2010-04-01T11:50 | 2010-04-02T09:00* | 2010-04-05T13:50 |
| 5 | 5 | | `298R1-1R1` | Aliquoting | `ALIQUOTING` | ABC LAB | | PREPARATION | 2 | 2010-04-01T11:50 | 2010-04-05T13:50 | *(空)* |
| 6 | 6 | | `298R1-1R2` | Aliquoting | `ALIQUOTING` | ABC LAB | | PREPARATION | 2 | 2010-04-01T11:50 | 2010-04-05T13:50 | *(空)* |
| 7 | 7 | | `298R1-1R3` | Aliquoted | `ALIQUOTING` | ABC LAB | | PREPARATION | 2 | 2010-04-01T11:50 | 2010-04-05T13:50 | *(空)* |
| 8 | 8 | | `298R1-1R1` | Sequenced | `SEQUENCING` | ABC LAB | | PREPARATION | 2 | 2010-04-01T11:50 | 2010-04-05T13:50 | 2010-04-06T10:30 |
| 9 | 9 | | `298R1-1R2` | Frozen | `FREEZING` | ABC LAB | | PREPARATION | 2 | 2010-04-01T11:50 | 2010-04-05T13:50 | *(空)* |
| 10 | 10 | | `298R1-1R3` | Frozen | `FREEZING` | ABC LAB | | PREPARATION | 2 | 2010-04-01T11:50 | 2010-04-05T13:50 | *(空)* |

- **Rows 5–7（分装）**：依据 Assumption 2，`BEREFID` 均填**子样本 ID**（`298R1-1R1` / `R2` / `R3`）；Row 7 原文 `BETERM = "Aliquoted"` 归一到相同的 `BEDECOD = "ALIQUOTING"`，完美示范了 `BETERM` 保留原文、`BEDECOD` 统一编码。

**`suppbe.xpt`**（前 2 行用 `(SPECTYPE)`，后 4 行用 `(GENSMP)`）

| Row | IDVAR | IDVARVAL | QNAM | QLABEL | QVAL | QORIG |
|---:|---|---|---|---|---|---|
| 1 | `BEREFID` | `298B1` | `BESPEC` | Specimen Type | `BLOOD` | CRF |
| 2 | `BEREFID` | `298B1-1` | `BESPEC` | Specimen Type | `PLASMA` | CRF |
| 3 | `BEREFID` | `298R1-1R0` | `BESPEC` | Specimen Type | `RNA` | Collected |
| 4 | `BEREFID` | `298R1-1R1` | `BESPEC` | Specimen Type | `RNA` | Collected |
| 5 | `BEREFID` | `298R1-1R2` | `BESPEC` | Specimen Type | `RNA` | Collected |
| 6 | `BEREFID` | `298R1-1R3` | `BESPEC` | Specimen Type | `RNA` | Collected |

**`relspec.xpt`**（维护 4 层样本家谱树，见 [[RELSPEC_相关样本_v3.4]]）

| Row | STUDYID | USUBJID | REFID | SPEC | PARENT | LEVEL |
|---:|---|---|---|---|---|---:|
| 1 | 3441271 | MU-298 | `298B1` | `BLOOD` | *(空)* | 1 |
| 2 | 3441271 | MU-298 | `298B1-1` | `PLASMA` | `298B1` | 2 |
| 3 | 3441271 | MU-298 | `298R1-1R0` | `RNA` | `298B1-1` | 3 |
| 4 | 3441271 | MU-298 | `298R1-1R1` | `RNA` | `298R1-1R0` | 4 |
| 5 | 3441271 | MU-298 | `298R1-1R2` | `RNA` | `298R1-1R0` | 4 |
| 6 | 3441271 | MU-298 | `298R1-1R3` | `RNA` | `298R1-1R0` | 4 |

**`relrec.xpt`**（数据集级多对多 `BE↔BS` + 记录级 `BE↔GF`）

| Row | STUDYID | RDOMAIN | USUBJID | IDVAR | IDVARVAL | RELTYPE | RELID |
|---:|---|---|---|---|---|---|---|
| 1 | 3441271 | `BE` | *(空)* | `BEREFID` | *(空)* | `MANY` | 1 |
| 2 | 3441271 | `BS` | *(空)* | `BSREFID` | *(空)* | `MANY` | 1 |
| 3 | 3441271 | `BE` | MU-298 | `BESEQ` | 8 | | 2 |
| 4 | 3441271 | `GF` | MU-298 | `GFSEQ` | 1 | | 2 |
| 5 | 3441271 | `GF` | MU-298 | `GFSEQ` | 2 | | 2 |
| 6 | 3441271 | `GF` | MU-298 | `GFSEQ` | 3 | | 2 |

> [!warning] IG 3.4 Example 2 原文印刷笔误清单（写 Spec 避坑）
> 1. **文字残留旧称 `PF` / 误印 `BESPDEVID`**：说明文字 Rows 2 & 4 误写 `BESPDEVID`（规范表与数据列均为 **`SPDEVID`**）；Row 8 说明仍残留旧称 `PF`（Pharmacogenomics Findings），但 **`relrec.xpt` 已正确改用 `GF` / `GFSEQ`**！
> 2. **时间缺前导零**：原文 Rows 3–4 印为 `2010-04-02T8:00` 与 `2010-04-02T9:00`；实操 ISO 8601 **必须补前导零**为 `08:00` / `09:00`（上表已标注 `*`）。
> 3. **`bs.xpt` 笔误**：原文 Rows 1–2 的 `BSSTRESC` 与 `BSSTRESN` 均错印成 `6`（对应 `BSORRES` 是 `12 mL` / `7 mL`）；Rows 3–4 的 `BSREFID` 误印为 `298B1-1R0`（`be.xpt`/`suppbe.xpt`/`relspec.xpt` 均为 **`298R1-1R0`**）。

---

## 8. Spec 撰写与 SAS 编程派生实战手册

### 8.1 编写 BE Spec 的 5 张表必检清单

| Spec 工作表 | 必检项 |
|---|---|
| **`Datasets`** | Dataset=`BE`、Label=`Biospecimen Events`、Class=`EVENTS`、Structure=`One record per instance per biospecimen event per biospecimen identifier per subject`、Keys=`STUDYID, USUBJID, BEREFID, BETERM, BESTDTC`（勿抄原文笔误 `BESDTC`）。 |
| **`Variables`** | IG 基表有 25 列，项目可按模型增列。基表有 5 个数值型（`BESEQ`, `VISITNUM`, `VISITDY`, `BESTDY`, `BEENDY`）；Core（Req 5 / Exp 5 / Perm 15）。 |
| **`Methods`** | 写明 **`BEREFID` 编号与子样本挂接规则**、**`BEDTC` 从父样本继承规则**、**`VISITNUM`/`VISIT`/`VISITDY` 继承原始采集访视规则**、**`BEENDTC` 同起止时间置空规则**、`BEDY`（选用时）、`BESTDY`/`BEENDY` 算法、`BEDECOD` 映射来源。 |
| **`CodeLists`** | 绑定 `(BEDECOD)` `C124297`、`(LOC)` `C74456` 及 `SUPPBE.BESPEC` 的 `(SPECTYPE)` / `(GENSMP)`。 |
| **`ValueLevel`/`SUPPBE`** | 明确 `IDVAR = BEREFID`（样本级，如 `BESPEC`）与 `IDVAR = BESEQ`（事件级，如冻融次数）各自的 `QNAM`/`QLABEL`/`QORIG`。 |

### 8.2 SAS 派生核心模板

> **SD1083 与附加时间变量**　IG 3.4 第 23 页 §4.1.5 允许按模型补充未被限制的时间变量。§6.2.2 第 144–145 页说明 BEDTC 是原始采样时间，衍生样本可继承父样本的采样时间。按 §4.4.4 第 41–42 页，从 BEDTC 和 DM.RFSTDTC 的日期部分计算 BEDY。它是附加的 Timing 数值列，在 BEENDTC 后、BESTDY 前，未计入上文的 25 列基表。
>
> **区分采样与处理**　若 RFSTDTC 为 2024-02-29，2 月 28 日采样、3 月 1 日处理，则 BEDY 为 −1，BESTDY 为 2。若采样时间只知年月，即使处理日期完整，也要留空 BEDY。BEENDTC 与 BESTDTC 相同时按假设 6a 留空 BEENDTC，对应 BEENDY 也留空。

```sas
/* 假设 work.be_raw 已包含原始样本事件、父样本采集时间 _par_bedtc 与采集访视 */
/* 并已从 DM 关联 RFSTDTC */
data work.be_pre;
    set work.be_raw;

    /* 1. 瞬时事件：BEENDTC 与 BESTDTC 完全相同时，按 Assumption 6a 置空 */
    if not missing(beendtc) and strip(beendtc) = strip(bestdtc) then
        call missing(beendtc);

    /* 2. BEDTC 继承规则（Assumption 6b）：衍生样本沿用父样本原始采集时间 */
    if missing(bedtc) and not missing(_par_bedtc) then
        bedtc = _par_bedtc;

    /* 3. 分别计算采集日、事件开始日、事件结束日。 */
    length bedy bestdy beendy 8;
    label bedy = "Study Day of Visit/Collection/Exam";
    call missing(bedy, bestdy, beendy);
    drop _coldate _stdt _endt _rfdt _par_bedtc rfstdtc;
    if prxmatch('/^\d{4}-\d{2}-\d{2}(T([01]\d|2[0-3])(:[0-5]\d(:[0-5]\d(\.\d{1,6})?)?)?(Z|[+-]((0\d|1[0-3]):[0-5]\d|14:00))?)?$/', strip(bedtc)) and prxmatch('/^\d{4}-\d{2}-\d{2}(T([01]\d|2[0-3])(:[0-5]\d(:[0-5]\d(\.\d{1,6})?)?)?(Z|[+-]((0\d|1[0-3]):[0-5]\d|14:00))?)?$/', strip(rfstdtc)) then do;
        _coldate = input(substr(strip(bedtc), 1, 10), ?? yymmdd10.);
        _rfdt = input(substr(strip(rfstdtc), 1, 10), ?? yymmdd10.);
        if not missing(_coldate) and not missing(_rfdt) then
            bedy = _coldate - _rfdt + (_coldate >= _rfdt);
    end;
    if prxmatch('/^\d{4}-\d{2}-\d{2}(T([01]\d|2[0-3])(:[0-5]\d(:[0-5]\d(\.\d{1,6})?)?)?(Z|[+-]((0\d|1[0-3]):[0-5]\d|14:00))?)?$/', strip(bestdtc)) and prxmatch('/^\d{4}-\d{2}-\d{2}(T([01]\d|2[0-3])(:[0-5]\d(:[0-5]\d(\.\d{1,6})?)?)?(Z|[+-]((0\d|1[0-3]):[0-5]\d|14:00))?)?$/', strip(rfstdtc)) then do;
        _stdt = input(substr(strip(bestdtc), 1, 10), ?? yymmdd10.);
        _rfdt = input(substr(strip(rfstdtc), 1, 10), ?? yymmdd10.);
        if not missing(_stdt) and not missing(_rfdt) then
            bestdy = _stdt - _rfdt + (_stdt >= _rfdt);
    end;
    if prxmatch('/^\d{4}-\d{2}-\d{2}(T([01]\d|2[0-3])(:[0-5]\d(:[0-5]\d(\.\d{1,6})?)?)?(Z|[+-]((0\d|1[0-3]):[0-5]\d|14:00))?)?$/', strip(beendtc)) and prxmatch('/^\d{4}-\d{2}-\d{2}(T([01]\d|2[0-3])(:[0-5]\d(:[0-5]\d(\.\d{1,6})?)?)?(Z|[+-]((0\d|1[0-3]):[0-5]\d|14:00))?)?$/', strip(rfstdtc)) then do;
        _endt = input(substr(strip(beendtc), 1, 10), ?? yymmdd10.);
        _rfdt = input(substr(strip(rfstdtc), 1, 10), ?? yymmdd10.);
        if not missing(_endt) and not missing(_rfdt) then
            beendy = _endt - _rfdt + (_endt >= _rfdt);
    end;

    /* 4. 注意：BEDUR 仅在 CRF 直接收集时保留，禁止用起止时间反推后混填 */
run;

/* 5. 按时间顺序生成受试者内唯一 BESEQ */
proc sort data=work.be_pre;
    by studyid usubjid bestdtc berefid beterm;
run;

data work.be;
    set work.be_pre;
    by studyid usubjid;
    if first.usubjid then beseq = 0;
    beseq + 1;
run;
```

---

## 9. 与其他域的跨表一致性勾稽矩阵

| 关联域 | 关键勾稽规则（QC 必查） |
|---|---|
| [[DM_人口学]] | `BE.USUBJID` ⊆ `DM.USUBJID`；`BESTDY`/`BEENDY` 与 `DM.RFSTDTC` 计算一致。 |
| [[BS_生物样本发现]] | `BE.BEREFID` ↔ `BS.BSREFID` 一致；`BE.BEDTC` 与对应采集 `BS.BSDTC` 对齐；如存在多对多或特定事件绑定，须在 `RELREC` 中声明。 |
| [[RELSPEC_相关样本_v3.4]] | `BE.BEREFID` ⊆ `RELSPEC.REFID`（若提交 `RELSPEC`）；衍生/分装样本应有对应 `PARENT` 与递增 `LEVEL`。 |
| [[GF_基因组学发现]] | `BE.BEREFID` = `GF.GFREFID`（样本级匹配）；测序等关键事件可用 `RELREC` 将 `BE.BESEQ` 关联至 `GF.GFSEQ`。 |
| [[CP_细胞表型发现]] | `BE.BEREFID` = `CP.CPREFID`；PBMC 分离、冻存、复苏时间线需逻辑早于或匹配 `CP` 检测。 |
| [[LB_实验室检查]] | 若同时追踪临床检验样本处理，`BE.BEREFID` 应与 `LB.LBREFID` 保持同一套样本编号。 |
| [[DI_器械标识]] | 只要 `BE.SPDEVID` 非空，所有 `SPDEVID` 值必须能在 `DI` 数据集中找到对应记录。 |
| [[SUPP_补充限定]] | `SUPPBE.RDOMAIN='BE'`；按样本补充（如 `BESPEC`）时 `IDVAR='BEREFID'`，按单条事件补充时 `IDVAR='BESEQ'`。 |
| [[RELREC_记录关系]] | `BE` 与 `BS` 常用数据集级 `MANY–MANY`（`BEREFID` ↔ `BSREFID`）；特定事件与发现用记录级（`BESEQ` ↔ `BSSEQ`/`BSGRPID`/`GFSEQ`）。 |

---

## 10. 常见错误清单 + Pinnacle 21 核查对照与 cSDRG 说明模板

### 10.1 高频错误快速自查表

| 类别 | 典型错误 | 正确做法 |
|---|---|---|
| **定位** | 把头痛、晕针等受试者事件或 `DNA 55 ng/uL` 写进 BE | 医学事件进 `AE`/`CE`；样本指标测量值进 `BS` |
| **样本 ID** | 分装事件 `BEREFID` 填了父样本 ID，或与 `BS`/`RELSPEC` 不一致 | 按 Assumption 2 填**子样本 ID**，全库统一 `--REFID` |
| **时间** | 把离心/冻存/运输日期误填入 `BEDTC` | `BEDTC` 恒为原始**样本采集时间**（衍生样本继承父样本） |
| **时间** | 瞬时事件把 `BEENDTC` 抄成等于 `BESTDTC` | 按 Assumption 6a，结束=开始时 **`BEENDTC` 留空** |
| **时间** | ISO 8601 缺少前导零（如 `T8:00`）或部分日期补 `01` | 严格补齐 `T08:00`；部分日期保持原始精度 |
| **访视** | 后续处理/运输行的 `VISITNUM`/`VISIT` 清空 | 按 Assumption 6c，所有行填**原始样本采集访视** |
| **部位** | `BELOC` 填成 `FREEZER-3`、`TANK-2` | `BELOC` 仅填受试者解剖部位（`BRAIN`/`LUNG`），储存设备放 `SPDEVID`/`SUPPBE` |
| **器械** | 使用了 `SPDEVID` 却漏交 `DI`（Device Identifiers）数据集 | 提交 `di.xpt` 覆盖全部 `SPDEVID` |
| **变量** | 照搬 IG 3.2.1 笔误命名 `BESDTC`，或塞入 `BESEV`/`BEMETHOD` | 开始时间为 `BESTDTC`；严禁添加 Findings 或 AE 变量 |

### 10.2 高频 Pinnacle 21（SDTMIG 3.4）核查提示与 cSDRG 话术

| 检查点（编号与级别以目标 P21 规则库为准） | 常见触发原因 | 标准处理与 cSDRG 说明模板 |
|---|---|---|
| 受试者引用完整性检查点（`USUBJID` 不在 `DM` 中；具体规则号以目标 P21 规则库为准） | `BE` 含未纳入 `DM` 的受试者或内部质控空白对照样 | **真错，必改**（剔除无受试者归属的空白质控样或补齐 `DM`）。 |
| `CT2002`（可扩展码表术语检查：`BEDECOD`/`BELOC` 不在 CT；具体规则号与级别以目标 P21 规则库为准） | 使用了旧版 PGx 术语、自造动词或拼写未对齐 `C124297`/`C74456` | 对齐当期 CT；若属可扩展表新增术语须在 Define-XML 中标明 `Extensible` 并在 cSDRG 说明。 |
| `BEENDTC < BESTDTC` | 跨时区或手工录入导致起止倒置 | **真错，必改**；核查 LIMS 时区与原始时间戳。 |
| `BESTDY` 为 0 或与日期不符 | 误按 `BEDTC` 而非 `BESTDTC` 计算 `BESTDY` | **真错，必改**；`BESTDY` 基准为 `BESTDTC` vs `DM.RFSTDTC`。 |
| `SPDEVID` 在 `DI` 中缺失 | 填写了采集管/冰箱编号但未提交 `di.xpt` | **真错，必改**；补齐 `DI` 数据集并在 Define-XML 声明。 |
| Key 不一致提示 | 沿用了 IG Section 3.2.1 表格笔误 `BESDTC` | 在 Define-XML 与 cSDRG 注明：*"Per SDTMIG v3.4 Section 6.2.2 Specification table, the start date/time key variable is BESTDTC (correcting the BESDTC typographical error in Section 3.2.1)."* |

---

## 11. SDTMIG v3.4 vs v3.3 完整差异清单（含 Appendix E p.453, p.455）

| 变更项 | SDTMIG v3.3 | SDTMIG v3.4 | 升级动作 |
|---|---|---|---|
| **域收录状态** | **不在** v3.3 主 IG 正式域清单中（仅见于临时标准 **SDTMIG-PGx**，2015-05-26） | **正式并入** SDTMIG v3.4 主 IG（Section 6.2.2）；准备废弃 SDTMIG-PGx | v3.4 项目正式将 `be.xpt` 纳入提交包与 Define-XML；v3.3 项目勿混交 |
| **术语与变量更新** | 基于 SDTMIG-PGx 旧表述 | Appendix E 明确：**`BETERM` 与 `BEDECOD` 已更新** | 重新核对 `C124297` (`(BEDECOD)`) 提交值 |
| **基因组学联动域** | 指向旧域 **`PF`**（Pharmacogenomics Findings） | **`PF` 正式替换为 `GF`**（Genomics Findings） | 所有 `RELREC` 及 Spec 说明中将 `PF`/`PFSEQ` 改为 **`GF`/`GFSEQ`** |
| **样本关系域联动** | 主 IG 无正式 `RELSPEC` | **`RELSPEC`**（Section 8.8）正式并入 v3.4 | 用 `RELSPEC` 替代旧版变通关联表 |
| **时间格式粒度** | 笼统 `ISO 8601` | 细化为 `ISO 8601 datetime or interval` / `ISO 8601 duration` | 同步更新 Variables Spec 与 Define-XML |
| **版本声明** | `SDTIGVER = 3.3` / `SDTMVER = 1.7` | `SDTIGVER = 3.4` / `SDTMVER = 2.0` | 同步更新 `TS` 与 Define-XML |

项目级全库版本差异见 [[10_版本差异_v3.3与v3.4]]。

---

## 12. 原文页码速查与进阶自测题

### 12.1 原文页码速查（`SDTMIG_v3.4.pdf`）

| 内容 | PDF 页码 |
|---|---|
| `BE` 变量规范表（25 变量，Section 6.2.2） | 143–144 |
| `BE` Assumptions 1–7（含 6a–6c） | 144–145 |
| Example 1（脑组织采集/速冻/储存/解冻/运输 `BE+SUPPBE+BS+RELREC`） | 145–146 |
| Example 2（血浆 cfRNA `BE+SUPPBE+BS+RELSPEC+RELREC`） | 146–148 |
| `RELSPEC`（Section 8.8） / `BS`（Section 6.3.5.2） | 见 [[RELSPEC_相关样本_v3.4]] / [[BS_生物样本发现]] |
| `Section 3.2.1`（BE Keys 表格，含 `BESDTC` 笔误） | 见 `ig34_sec1_4_appD.txt` |
| Appendix E（新增域清单与 6.2.2 修订历史） | 453, 455 |

### 12.2 进阶自测题（7 题，点击展开答案）

> [!question]- 题 1：血样 `298B1-1` 提取 RNA 生成 `298R1-1R0`，再分装成 `298R1-1R1`、`298R1-1R2`、`298R1-1R3`。这 3 条分装记录的 `BEREFID` 应该填母样本 `298R1-1R0` 还是各自的子样本 ID？
> 填**各自的子样本 ID**（`298R1-1R1` / `R2` / `R3`）。Assumption 2 规定：`BEREFID` 标识受该事件影响最大的样本；对于分装等创建新样本的动作，填**子样本 ID** 而非父样本 ID。

> [!question]- 题 2：受试者在第 1 次访视（`2024-03-01`）抽血，血样在 `2024-03-05` 于中心实验室被解冻并提取 DNA。那么“解冻”这一行的 `BEDTC` 与 `VISITNUM` 分别怎么填？
> **`BEDTC = "2024-03-01"`（原始采集时间），`VISITNUM = 1`（原始采集访视）**。分别依据 Assumption 6b 与 6c——`BEDTC` 不是数据收集日期，而是原始样本采集日期（衍生样本亦从父样本继承）；所有 BE 行的访视变量均指向原始样本采集时的访视。

> [!question]- 题 3：某次速冻动作的开始和结束时间都是 `2024-03-01T09:00`，`BEENDTC` 应该填 `2024-03-01T09:00` 还是留空？
> **留空。** Assumption 6a 明确规定：*"If the end date/time is the same as the start date/time for the event, then BEENDTC is null."*

> [!question]- 题 4：样本在运输途中遗失或按伦理要求销毁，没有后续接收方，`BEPARTY` 与 `BEPRTYID` 可以留空吗？
> **可以。** Assumption 5 明确：样本丢失（lost）或销毁（destroyed）等情况下，`BEPARTY` 与 `BEPRTYID` 可留空。

> [!question]- 题 5：如果把存放血浆样本的冷冻冰箱编号 `309827` 写进了 `BELOC`，对不对？应该放在哪？
> **不对！** `BELOC` 绑定 `(LOC)`，仅用于存放受试者直接参与采集时的**解剖部位**（如 `BRAIN`）。冷冻冰箱编号应放 **`SPDEVID`**（如 Ex1 Row 3，并配套提交 **`DI`** 数据集），详细货架储位则放 `SUPPBE`。

> [!question]- 题 6：在 SDTMIG v3.4 中，Example 2 的 `be.xpt` 测序事件（`BESEQ = 8`）应通过 `RELREC` 关联到哪个域的记录？还是 `PF` 吗？
> **不是 `PF`，而是 `GF`（Genomics Findings）！** v3.4 用 `GF` 替代了已废弃的 SDTMIG-PGx 中的 `PF` 域（见 `relrec.xpt` 的 `RDOMAIN = "GF"`, `IDVAR = "GFSEQ"`）。

> [!question]- 题 7：在 `SDTMIG_v3.4.pdf` Section 3.2.1 汇总表中，BE 的 Key 印成了 `BESDTC`，我们应该在 `.xpt` 里建 `BESDTC` 还是 `BESTDTC`？
> **必须建 `BESTDTC`！** `BESDTC` 是 Section 3.2.1 表格的印刷笔误；Section 6.2.2 规范表与全部示例中的正式变量名都是 `BESTDTC`。建议在 cSDRG 中顺带注明该笔误。

---

## 相关笔记

- [[00_SDTM教程总索引]]
- [[03_域的分类与数据集结构]]
- [[04_变量角色与Core属性]]
- [[05_变量命名与派生规则]]
- [[06_日期时间与ISO8601]]
- [[07_受控术语与编码]]
- [[BS_生物样本发现]]
- [[RELSPEC_相关样本_v3.4]]
- [[GF_基因组学发现]]
- [[CP_细胞表型发现]]
- [[LB_实验室检查]]
- [[DI_器械标识]]
- [[DM_人口学]]
- [[AE_不良事件]]
- [[CE_临床事件]]
- [[SUPP_补充限定]]
- [[RELREC_记录关系]]
- [[09_DefineXML与Pinnacle21]]
- [[10_版本差异_v3.3与v3.4]]
