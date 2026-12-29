---
title: PB 药物基因组/遗传生物标志物标识（Pharmacogenomic/Genetic Biomarker Identifiers）
tags:
  - SDTM
  - SDTMIG-PGx
  - 研究参考
  - PB
  - 历史退役
category: 研究参考
ig_version: SDTMIG-PGx（历史/已弃用）
compare_version: SDTMIG v3.4
related:
  - "[[00_SDTM教程总索引]]"
  - "[[GF_基因组学发现]]"
  - "[[CP_细胞表型发现]]"
  - "[[BE_生物样本事件]]"
  - "[[BS_生物样本发现]]"
  - "[[RELSPEC_相关样本_v3.4]]"
  - "[[OI_非宿主生物标识]]"
  - "[[DI_器械标识]]"
  - "[[10_版本差异_v3.3与v3.4]]"
  - "[[09_DefineXML与Pinnacle21]]"
created: 2026-12-06
updated: 2026-12-20
---

# PB 药物基因组/遗传生物标志物标识（Pharmacogenomic/Genetic Biomarker Identifiers）

> IG 对照　[IG 第 221 页](../../SDTMIG_v3.4.pdf#page=221)、[IG 第 459 页](../../SDTMIG_v3.4.pdf#page=459) · [来源索引](../../SDTMIG_v3.4_来源索引.md)

> [!summary] 定位：历史退役标准与向 v3.4 `GF` 迁移手册（已从 v3.4 主 IG 移除）
> - **核心结论**：**`PB` 已随 `SDTMIG-PGx v1.0`（2015-05-26 发布）的退役路线，从 SDTMIG v3.4 主 IG 的 Section 9.3 中正式删除**（Appendix E，PDF p. 459）。**本知识库不虚构 v3.4 主 IG 的 `PB_Variables_IG34.csv`。**
> - **新项目绝对不要再新建 `PB` 或 `PF`**！原 `SDTMIG-PGx` 内容并入/升级为 v3.4 的 **5 个新增结构**（其中 **`GF`**、**`CP`** 为新域，`GF` 取代 `PF`；**`BE`**、**`BS`**、**`RELSPEC`** 由 `SDTMIG-PGx` 移入，`RELSPEC` 属关系结构）。注意：原 `PB`（§9.3 已删除）**不存在统一的 `PB` → `OI`/新域映射**，须按数据实际概念逐项重新评估归入 `GF`/`CP`/`BS`/`BE`/`RELSPEC`（`OI`/`NHOID` 仅用于**非宿主生物**身份，不得用于人类受试者生物标志物）。
> - 本文档专供：① 读懂历史 `PGx` 提交包；② 将旧 `PB`/`PF` 项目平稳迁移至 **v3.4 `GF`**；③ 撰写规范的 `cSDRG` 声明说明为何无 `PB`。

分类：研究参考（历史退役） ｜ 总索引：[[00_SDTM教程总索引]] ｜ 相关：[[GF_基因组学发现]]、[[CP_细胞表型发现]]、[[BE_生物样本事件]]、[[BS_生物样本发现]]、[[RELSPEC_相关样本_v3.4]]、[[OI_非宿主生物标识]]、[[DI_器械标识]]

---

## 1. 权威退役依据（SDTMIG v3.4 原文逐字核对）

**① Section 1.4（PDF p. 9）**：
> *"Historically, the SDTM Implementation Guide for Pharmacogenomics/Genetics (SDTMIG-PGx) has provided structures for pharmacogenetic/genomic data and for data about biospecimens. Much of the content of the SDTMIG-PGx has been incorporated into and/or superseded by the SDTMIG v3.4."*

**② Appendix E: Revision History — Section 9 Study References（PDF p. 459）**：
> *"Removed 'Identifiers for pharmacogenomic/genetic biomarkers' from the list, and deleted Section 9.3. PB was part of SDTMIG-PGx. SDTMIG-PGx, originally published 2015-05-26, is to be deprecated with the publication of SDTMIG v3.4."*

**③ Appendix E — Section 6.3.5.4 Genomics Findings (GF)（PDF p. 456）**：
> *"This is a new domain and replaces the PF domain from the provisional SDTMIG-PGx, originally published 2015-05-26, to be deprecated with the publication of SDTMIG v3.4."*

| 维度 | 历史 `SDTMIG-PGx v1.0`（2015） | 现行 `SDTMIG v3.4`（2021） |
|---|---|---|
| **主 IG Section 9 收录** | 曾列为 Section 9.3 外部引用 | **已彻底删除 Section 9.3** |
| **指南状态** | Provisional（临时） | **随 v3.4 发布进入弃用/退役（deprecated）** |
| **基因组学发现域** | `PB`（标识）+ `PF`（发现） | **`GF`（单一自洽的基因组学发现域）** |
| **细胞表型/免疫分型** | 无独立域 | **`CP`（新域）** |
| **样本生命周期/关系** | `SDTMIG-PGx` 内附 `BE`/`BS`/`RELSPEC` | **正式纳入主 IG：`BE`、`BS`、`RELSPEC`** |
| **新项目是否提交 `pb.xpt`** | 按需 | **不提交！禁止新建空或自定义 `pb.xpt`** |

---

## 2. 历史 `PB` 的原初概念（供读懂旧提交包）

在历史 `SDTMIG-PGx` 项目中，`PB` 属于 Study Reference（不含 `USUBJID`），用来登记“一组遗传变异组成的药物基因组/遗传生物标志物”身份（如 `HLA-B*57:01`、`CYP2D6` 慢代谢表型、`EGFR T790M`、`BRCA1` 致病变异），再由历史 `PF` 数据集引用。

> [!warning] 切勿凭记忆编造旧 `PB` 变量规范表
> SDTMIG v3.4 主 IG 不含 `PB` 的任何变量名、Role、Core 或 CT。若确需维护历史 `PGx v1.0` 申报包，**必须调取该项目锁定的 `SDTMIG-PGx v1.0`（2015-05-26）原文逐项核对**；若项目升级或新建，直接跳过 `PB` 按第 3 节使用 **`GF`**。

---

## 3. 核心迁移对照：旧 `PB`（参考信息）→ v3.4 `GF`（基因组学发现）

**SDTMIG v3.4 的核心架构革新**是把原本分散在 `PB` 中的**基因符号、染色体、外显子/亚区、参考序列、基因组参考版本、公开变异编号、遗传性**直接内建为 **`GF` 域的标准 `Perm` 变量**（PDF pp. 221–222），彻底消除维护两张表（`PB` + `PF`）的冗余与断链风险！

| 原 `PB` / `PF` 承载的概念 | v3.4 目标域 | **v3.4 官方标准变量名** | 官方 Label、格式及示例（GF 规范表[第 221 页](../../SDTMIG_v3.4.pdf#page=221)、[第 222 页](../../SDTMIG_v3.4.pdf#page=222)） | Core |
|---|---|---|---|---|
| **基因/基因组符号** | [[GF_基因组学发现]] | **`GFSYM`** | `Genomic Symbol`（人类基因须取自 HGNC `www.genenames.org`；`GFTESTCD`/`GFTEST` **禁止**包含基因名！） | Perm |
| **符号实体类型** | [[GF_基因组学发现]] | **`GFSYMTYP`** | `Genomic Symbol Type`；CT `(SYMTYPGF)` | Perm |
| **染色体 / contig** | [[GF_基因组学发现]] | **`GFCHROM`** | `Chromosome Identifier`（如 `"17"`, `"X"`） | Perm |
| **外显子 / 功能亚区** | [[GF_基因组学发现]] | **`GFGENSR`** | `Genetic Sub-Region`（如 `"Exon 15"`, `"Kinase domain"`） | Perm |
| **序列内具体位置** | [[GF_基因组学发现]] | **`GFGENLOC`** | `Genetic Location`（如坐标或氨基酸位点） | Perm |
| **参考序列/转录本 ID** | [[GF_基因组学发现]] | **`GFSEQID`** | `Sequence Identifier`（如 `"NM_001234"`, `"ENSG00000182533"`, `"ENST00000343849.2"`） | Perm |
| **基因组参考构建版本** | [[GF_基因组学发现]] | **`GFGENREF`** | `Genome Reference`（如 `"GRCh38.p13"`） | Perm |
| **公开变异数据库编号** | [[GF_基因组学发现]] | **`GFPVRID`** | `Published Variant Identifier`（如 `"rs2231142"`, `"COSM41596"`） | Perm |
| **同源染色体拷贝区分** | [[GF_基因组学发现]] | **`GFCOPYID`** | `Copy Identifier`（区分同源染色体上的不同拷贝） | Perm |
| **胚系 vs 体细胞遗传性** | [[GF_基因组学发现]] | **`GFINHERT`** | `Inheritability`；CT `(INHERTGF)` | Perm |
| **检测项目与细分描述** | [[GF_基因组学发现]] | **`GFTESTCD` / `GFTEST` / `GFTSTDTL`** | 检测类型（如变异、微卫星不稳定性），不含基因符号 | Req / Req / Perm |
| **检测/变异原始与标准结果** | [[GF_基因组学发现]] | **`GFORRES` / `GFSTRESC`** | 原始/标准化结果（HGVS 表达、阳性/阴性、等位基因型等） | Exp / Exp |
| **非宿主生物基因（病毒/细菌）** | [[GF_基因组学发现]] + [[OI_非宿主生物标识]] | **`NHOID`** | `GF` Assumption 2a：非宿主基因组检测必填 `NHOID` 关联 `OI` | Perm |
| **检测平台 / 试剂盒** | [[GF_基因组学发现]] + [[DI_器械标识]] | **`SPDEVID`** | `GF` Assumption 3：检测平台/panel 关联 `DI`（`SDTMIG-MD`） | Perm |
| **多变异组合 / 单倍型分组** | [[GF_基因组学发现]] | **`GFGRPID`** / **`GFLNKID`** | 同受试者内将组成同一复合标志物的多条记录成组或跨表联动 | Perm |
| **细胞表型 / 表面标志物表达** | [[CP_细胞表型发现]] | **`CPTESTCD` / `CPTEST` / `CPORRES`** | 独立新域，不再混入 `PB`/`PF` | — |
| **样本采集、处理、衍生关系** | [[BE_生物样本事件]] / [[BS_生物样本发现]] / [[RELSPEC_相关样本_v3.4]] | `--REFID` / `RELSPEC` | 样本生命周期正式纳入主 IG | — |

> [!tip] 迁移黄金检查点：`GFSYM` 与 `GFTESTCD`/`GFTEST` 必须解耦！
> `GF` Assumption 5a（PDF p. 224）明确规定：**`GFTESTCD` 和 `GFTEST` 不得包含基因名称或基因符号**（如不要建 `EGFRVAR`、`BRCA1`）；正确做法是把基因符号统一放到 **`GFSYM`**（如 `"EGFR"`, `"BRCA1"`），把外显子放到 **`GFGENSR`**，把转录本放到 **`GFSEQID`**！

---

## 4. 迁移动作清单（从旧 `PB`+`PF` 升级到 v3.4 `GF`）

1. **停用 `PB` 与 `PF`**：新提交确认不再生成 `pb.xpt` 与 `pf.xpt`。
2. **展开内嵌信息**：将原 `PB` 中登记的基因符号、染色体、外显子、转录本参考 ID、基因组构建版本、dbSNP/COSMIC 编号逐一映射到每条受试者级 `GF` 记录的 `GFSYM`、`GFCHROM`、`GFGENSR`、`GFSEQID`、`GFGENREF`、`GFPVRID` 等变量。
3. **复合标志物/单倍型处理**：用 `GFGRPID` 将同一受试者下构成某个表型（如 `CYP2D6` 慢代谢者）的多条变异记录成组，或按 `GFTESTCD` 单独记录汇总判定结果（参考 `GF` Example 4 总体状态 + 子区域行模式）。
4. **样本与非宿主/器械分流**：
   - 样本采集/提取事件 → `BE`；样本质量/浓度/纯度 → `BS`；样本衍生/分装关系 → `RELSPEC`；
   - 病毒/细菌耐药基因 → `GF`（填 **`NHOID`** 关联 `OI`）+ 药敏结论 → `MS`；
   - 测序平台/检测试剂盒 → **`SPDEVID`** 关联 `DI`。
5. **版本与数据库锁定**：在 `Define-XML` / `cSDRG` 中锁定 HGNC、HGVS、基因组构建（如 `GRCh38.p13`）及转录本版本号。

---

## 5. `cSDRG` 声明模板（可直接改写复用）

### 场景 A：新项目按 SDTMIG v3.4 申报（无 `PB`、`PF`）

```text
3.X Pharmacogenomic / Genomic Findings (No PB or PF Datasets Submitted)
In SDTMIG v3.4 (Appendix E, Section 9), the provisional SDTMIG-PGx (2015-05-26)
has been deprecated and Section 9.3 (PB - Pharmacogenomic/Genetic Biomarker
Identifiers) has been removed. Accordingly, neither PB (pb.xpt) nor PF (pf.xpt)
is submitted for this study. All pharmacogenomic and genetic biomarker findings
are represented in the Genomics Findings (GF) domain, using standard embedded
variables (e.g., GFSYM, GFSYMTYP, GFCHROM, GFGENSR, GFGENLOC, GFSEQID,
GFGENREF, GFPVRID, GFINHERT). Biospecimen events, findings, and relationships
are modeled in BE, BS, and RELSPEC, respectively.
```

### 场景 B：历史跨版本项目说明（含旧 `PGx` 遗留数据）

```text
3.X Historical PGx Datasets (SDTMIG-PGx v1.0)
Note that the legacy PB/PF datasets included for Study [STUDYID] were originally
created under provisional SDTMIG-PGx v1.0 (2015-05-26) prior to the publication
of SDTMIG v3.4. For new studies conducted under SDTMIG v3.4, PB and PF are no
longer applicable and have been superseded by GF (and CP/BE/BS/RELSPEC as needed).
```

---

## 6. 折叠自测题（6 题，点击展开核对答案）

<details>
<summary>1. `PB` 在 SDTMIG v3.4 中处于什么状态？Appendix E 是如何记录的？</summary>

**已正式删除/退役**。Appendix E（PDF p. 459）明确记录删除了 Section 9.3（`PB`），并说明 `SDTMIG-PGx`（2015-05-26）随 SDTMIG v3.4 的发布进入弃用状态（deprecated）。
</details>

<details>
<summary>2. 新项目使用 SDTMIG v3.4 进行药物基因组/遗传学申报时，还应该提交 `pb.xpt` 和 `pf.xpt` 吗？</summary>

**不应该**。两者均已被 **`GF`（Genomics Findings）** 取代；同时细胞表型进入 **`CP`**，样本事件/发现/关系进入 **`BE` / `BS` / `RELSPEC`**。
</details>

<details>
<summary>3. 原本放在 `PB` 里的“基因符号、染色体、外显子、参考转录本、基因组版本、rs 编号”，在 v3.4 `GF` 中分别对应哪些变量？</summary>

依次对应：**`GFSYM`**（基因符号）、**`GFCHROM`**（染色体）、**`GFGENSR`**（外显子/亚区）、**`GFSEQID`**（参考序列/转录本）、**`GFGENREF`**（基因组参考构建如 `GRCh38.p13`）、**`GFPVRID`**（公开变异 ID 如 `rs2231142`、`COSM41596`）。
</details>

<details>
<summary>4. 在 v3.4 `GF` 域中，能不能把基因名 `EGFR` 写进 `GFTESTCD` 或 `GFTEST`？</summary>

**不能！** `GF` Assumption 5a 明确规定 `GFTESTCD` 和 `GFTEST` **不应包含基因名称或符号**；人类基因符号必须取自 HGNC 并放入 **`GFSYM`**。
</details>

<details>
<summary>5. 如果在 v3.4 `GF` 中测的是非宿主微生物（如 HCV/流感病毒）的基因变异，如何区分于人类受试者自身基因数据？</summary>

根据 `GF` Assumption 2a，**必须填充 `NHOID`** 指向 **`OI`** 域中的非宿主生物身份记录。
</details>

<details>
<summary>6. 为什么本知识库不为 `PB` 创建 `PB_Variables_IG34.csv`？</summary>

因为 `PB` **已从 SDTMIG v3.4 主 IG 移除**，不存在 v3.4 版本的 `PB` 标准变量表。维护历史提交包时须查阅项目实际锁定的 `SDTMIG-PGx v1.0` 原文。
</details>

---

## 相关笔记

- [[00_SDTM教程总索引]]
- [[GF_基因组学发现]]
- [[CP_细胞表型发现]]
- [[BE_生物样本事件]]
- [[BS_生物样本发现]]
- [[RELSPEC_相关样本_v3.4]]
- [[OI_非宿主生物标识]]
- [[DI_器械标识]]
- [[07_受控术语与编码]]
- [[09_DefineXML与Pinnacle21]]
- [[10_版本差异_v3.3与v3.4]]
