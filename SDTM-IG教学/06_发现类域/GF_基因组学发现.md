---
title: GF 基因组学发现（Genomics Findings）
updated: 2026-12-20
created: 2026-12-06
tags:
  - SDTM
  - SDTMIG34
  - 发现类
  - GF
  - 基因组学
  - PGx
  - Spec参考
category: 发现类域
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
related:
  - "[[00_SDTM教程总索引]]"
  - "[[DM_人口学]]"
  - "[[LB_实验室检查]]"
  - "[[BS_生物样本发现]]"
  - "[[BE_生物样本事件]]"
  - "[[RELSPEC_相关样本_v3.4]]"
  - "[[CP_细胞表型发现]]"
  - "[[IS_免疫原性样本评估]]"
  - "[[MB_微生物学样本]]"
  - "[[MS_微生物药敏]]"
  - "[[MI_显微镜发现]]"
  - "[[DI_器械标识]]"
  - "[[OI_非宿主生物标识]]"
  - "[[PB_药物基因组生物标志物标识]]"
  - "[[SUPP_补充限定]]"
  - "[[RELREC_记录关系]]"
  - "[[09_DefineXML与Pinnacle21]]"
  - "[[10_版本差异_v3.3与v3.4]]"
---

# GF 基因组学发现（Genomics Findings）

> [!summary] 定位：写 GF Spec 的单点参考手册（无需再翻 IG 3.4）
> - **GF（Genomics Findings）** 是 **SDTMIG v3.4（SDTM v2.0）全新引入** 的 Findings 域，**正式替代** 已废弃的 provisional `SDTMIG-PGx` 中的 **`PF`（Pharmacogenomics Findings）** 域。它用于存放宿主（受试者）与非宿主生物（病原体、病毒、寄生虫等）**核酸层面**的结构、功能、进化、定位与编辑相关发现，以及基于核酸推断或预测的蛋白/氨基酸变化。
> - 本文档完整收录 **SDTMIG v3.4 Section 6.3.5.4（PDF 第 220–228 页）** 及 **Appendix E（PDF 第 453、456 页）** 的全部元数据、**57 个标准变量逐字规范**、**7 组核心 CT 代码表摘要**、**9 条 Assumptions 精讲与原文勘误**、**5 个官方 Examples 全收录（含肿瘤 SNV+CNV、`DI` 测序面板、ABCG2 胚系基因型、转录组与 `GENESIG`、MSI、以及 `MB+GF+MS+RELREC` 四表联动流感耐药示例）**、**Spec/SAS 实战**、**跨表勾稽**、**P21/cSDRG 模板**、**v3.4 vs v3.3 对照** 及 **8 道折叠自测题**。
> - Excel 可直接复制粘贴的 Spec 模板：[GF_Variables_IG34.csv](../11_Spec模板库/GF_Variables_IG34.csv)（UTF-8 with BOM，57 个官方标准变量）。

分类：发现类域 ｜ 总索引：[[00_SDTM教程总索引]] ｜ 相关：[[DM_人口学]]、[[LB_实验室检查]]、[[BS_生物样本发现]]、[[BE_生物样本事件]]、[[RELSPEC_相关样本_v3.4]]、[[CP_细胞表型发现]]、[[MB_微生物学样本]]、[[MS_微生物药敏]]、[[DI_器械标识]]、[[OI_非宿主生物标识]]、[[PB_药物基因组生物标志物标识]]、[[SUPP_补充限定]]、[[RELREC_记录关系]]

---

## 1. GF 定位与边界（放什么 / 不放什么）

**核心判准（Assumption 1，PDF p.223）**：GF 记录的是**从核酸（DNA/RNA）直接评估**所得的结构、功能、进化、定位、编辑发现（含由此**推断/预测**的相关蛋白或氨基酸变化，如 `p.D1853N`、`R292K`）以及由此派生的汇总指标（如 Gene Signature、MSI Overall Status）。**直接测定蛋白/氨基酸本身不属于 GF 范围。**

| ✅ 放 GF | ❌ 不放 GF（应放哪里） |
|---|---|
| 单核苷酸变异（`SNV`）、插入缺失（InDel）、拷贝数变异（`CPNUMVAR`）、基因融合、结构变异 | **直接测定的蛋白/氨基酸**指标（如蛋白免疫定量、常规生化）→ [[LB_实验室检查]] 或免疫组化 → [[MI_显微镜发现]] |
| 药物基因组学（PGx）胚系基因型（如 `ABCG2` `rs2231142`、`CYP2D6`）、体细胞突变 | 样本采集、离心、提取、冻存、运输、销毁等**生命周期事件** → [[BE_生物样本事件]] |
| RNA 转录组表达水平（fragment count、FPKM/CPM/TPM、log2 差值）与基因特征评分（`GENESIG`） | 样本自身质量与载体属性（DNA 浓度、A260/280、RIN/DIN、体积、活率）→ [[BS_生物样本发现]] |
| 微卫星不稳定性（`MICRISTB`：整体状态与各不稳定亚区）、肿瘤突变负荷（TMB）、DNA 甲基化、基因编辑 | 样本之间的父子/分装/提取衍生家谱（全血 → DNA）→ [[RELSPEC_相关样本_v3.4]] |
| 非宿主生物（病原体/病毒）的**基因序列或耐药突变**（必须填 `NHOID`！） | **检出或鉴定活体非宿主生物/病原体**（不论是否用 PCR/NAAT）→ [[MB_微生物学样本]] |
| 原始测序/变异大文件的外部路径引用（通过 `GFXFN` 指向 `.xml`/`.fastq.gz`/`.csv`/`.vcf`） | 基于基因型推断的**药物敏感性/耐药性表型结论**（SUSCEPTIBLE/RESISTANT）→ [[MS_微生物药敏]] |
| | 抗体、ADA、中和抗体滴度及细胞因子分泌细胞 → [[IS_免疫原性样本评估]] |
| | 流式细胞术免疫表型/标志物表达/受体占用 → [[CP_细胞表型发现]] |

### 1.1 非宿主生物检测的三域分工黄金法则（Assumption 2 & Example 5）

| 域 | 关注问题 | 典型检测 | 关联键 |
|---|---|---|---|
| **[[MB_微生物学样本]]** | 样本里**有没有 / 是什么**病原体？（无论用培养还是 NAAT/PCR！） | 甲型流感 H3N2 核酸鉴定（`MCORGIDN`） | `MBREFID` |
| **GF** | 该病原体的**基因组/核酸本身**发生了什么变化？（必须填 `NHOID`！） | 流感 NA 基因 292 位点 `R292K` 突变（`SNV`） | `GFREFID`、`NHOID`、`GFLNKID` |
| **[[MS_微生物药敏]]** | 该病原体对某药物**敏感还是耐药**？（包括由基因型推断的耐药表型！） | 对奥司他韦 `RESISTANT`（`MICROSUS`） | `MSREFID`、`NHOID`、`MSLNKID` |

> [!important] 为什么不能把原始测序 reads 或全量 VCF 塞进 `gf.xpt`？
> `gf.xpt` 存放的是**可报告/经预设分析过滤后的发现与汇总指标**（结论层）。原始 FASTQ、BAM、全量 VCF/XML 文件应放在外部随附文件中，并用 **`GFXFN`** 指向文件名或相对路径（如 Example 1 的 `.vars.final.xml`、Example 3 的 `.fastq.gz`、Example 4 的 `.csv`），同时在 Define-XML 中说明文件清单。

---

## 2. 数据集级元数据与物理结构（Datasets Spec 直接抄）

| 元数据属性 | 标准取值 | 备注 |
|---|---|---|
| Dataset Name | `GF` | 域缩写大写 |
| Filename | `gf.xpt` | 数据量大时可按 `GFCAT` 或检测类型拆分 |
| Dataset Label | `Genomics Findings` | ≤40 字符 |
| Class | `FINDINGS` | 发现类（Section 6.3.5 样本类发现域） |
| Structure | `One record per finding per observation per biospecimen per subject` | 每个受试者、每份生物样本、每次观测、每个发现一行 |
| Purpose | `Tabulation` | 制表数据集 |
| Repeating | `Yes` | 单份肿瘤 NGS 样本常产出数十至数百行 |
| IsReferenceData | `No` | 受试者级数据 |
| Primary Keys | `STUDYID`, `USUBJID`, `GFTESTCD`, `GFSPEC`, `VISITNUM`, `GFTPTREF`, `GFTPTNUM` | 对齐 IG 3.4 Section 3.2.1 与 `ALL_Datasets_IG34.csv` |
| 是否有 `--SEQ` | **有**，`GFSEQ`（Req） | 同一 `USUBJID` 内唯一，可为任意有效数值（含小数） |
| 配套数据集 | `SUPPGF`（`suppgf.xpt`）、`DI`（测序 panel 器械）、`OI`（非宿主生物）、`RELREC` | 基因 panel 属性建议放 `DI`，通过 `SPDEVID` 关联 |
| 标准变量总数 | **57 个** | **Req 6 / Exp 6 / Perm 45**；**Char 48 / Num 9**（`GFSEQ`、`GFSTRESN`、`GFSTREFN`、`GFLLOQ`、`GFREPNUM`、`VISITNUM`、`VISITDY`、`GFDY`、`GFTPTNUM` 为 Num） |

> [!tip] 写 Spec 时最容易忽略的 Core 属性对比
> - **GF 的 6 个 `Exp` 变量**：`GFREFID`、`GFORRES`、`GFSTRESC`、`GFMETHOD`、`VISITNUM`、`GFDTC`。注意 **`GFREFID` 和 `GFMETHOD` 在 GF 是 `Exp`**（比 `LB`/`IS` 更严格！因为基因组结果必须可追溯到核酸样本和湿实验技术）。
> - **`GFSTRESN` 是 `Perm`**（与 `CP` 相同，不同于 `LB`/`IS` 的 `Exp`）：因为大量基因组发现（基因型、氨基酸变化、核苷酸变化、MSI 状态）天然是字符型。
> - **实际唯一键提醒**：官方默认 7 列 Key 未包含 `GFREFID`、`GFTSTDTL`、`GFSYM`、`GFGENLOC`、`GFGENSR`、`GFANMETH`、`GFGRPID`、`GFPVRID`。真实提交中同一份 DNA 的多个变异（多行 `SNV`）必然共享同一 `GFTESTCD` 与 `GFSPEC`，因此须靠 `GFSEQ` 保障记录级唯一，并在 Define-XML / cSDRG 中声明业务扩展 Key。

---

## 3. 57 个标准变量全量规范表（Variables Spec 直接抄）

### 3.1 功能分组速记导航（6 组共 57 个）

| 分组 | 回答的问题 | 包含变量 | 数量 |
|---|---|---|---|
| ① 标识类 | 哪个研究、受试者、设备、非宿主生物、样本与链接？ | `STUDYID`、`DOMAIN`、`USUBJID`、`SPDEVID`、`NHOID`、`GFSEQ`、`GFGRPID`、`GFREFID`、`GFSPID`、`GFLNKID`、`GFLNKGRP` | 11 |
| ② 主题与分组 | 测什么基因组指标、具体细节、自定分类？ | `GFTESTCD`、`GFTEST`、`GFTSTDTL`、`GFCAT`、`GFSCAT` | 5 |
| ③ 结果与参考结果 | 原值/单位、参考结果、标准值/单位、结果分类？ | `GFORRES`、`GFORRESU`、`GFORREF`、`GFSTRESC`、`GFSTRESN`、`GFSTRESU`、`GFSTREFC`、`GFSTREFN`、`GFRESCAT` | 9 |
| ④ 基因组变异注释 | 胚系/体细胞、参考版本、染色体、基因、坐标、序列/变异库 ID、拷贝？ | `GFINHERT`、`GFGENREF`、`GFCHROM`、`GFSYM`、`GFSYMTYP`、`GFGENLOC`、`GFGENSR`、`GFSEQID`、`GFPVRID`、`GFCOPYID` | 10 |
| ⑤ 状态、文件、样本、方法与标志 | 未做原因、外部文件、实验室、核酸类型、湿/干实验方法、标志位？ | `GFSTAT`、`GFREASND`、`GFXFN`、`GFNAM`、`GFSPEC`、`GFMETHOD`、`GFRUNID`、`GFANMETH`、`GFBLFL`、`GFDRVFL`、`GFLLOQ`、`GFREPNUM` | 12 |
| ⑥ 时间类 | 访视、采集日期、研究日、计划时间点？ | `VISITNUM`、`VISIT`、`VISITDY`、`GFDTC`、`GFDY`、`GFTPT`、`GFTPTNUM`、`GFELTM`、`GFTPTREF`、`GFRFTDTC` | 10 |

### 3.2 官方物理顺序 57 变量逐字规范表

> 写 Excel Spec 想整列复制粘贴？直接打开：[GF_Variables_IG34.csv](../11_Spec模板库/GF_Variables_IG34.csv)（UTF-8 with BOM，Windows Excel 双击不乱码）。

| 序号 | 变量名 | Variable Label（官方逐字） | Type | CT / Codelist / Format | Role | Core | 关键规则与说明 |
|---:|---|---|---|---|---|---|---|
| 1 | `STUDYID` | Study Identifier | Char | | Identifier | Req | 研究唯一标识，全库一致 |
| 2 | `DOMAIN` | Domain Abbreviation | Char | `GF` | Identifier | Req | 固定填 `GF` |
| 3 | `USUBJID` | Unique Subject Identifier | Char | | Identifier | Req | 全局唯一受试者标识，须存在于 `DM` |
| 4 | `SPDEVID` | Sponsor Device Identifier | Char | | Identifier | Perm | 测序 panel/检测平台标识，对接 `DI.SPDEVID` |
| 5 | `NHOID` | Non-Host Organism Identifier | Char | | Identifier | Perm | 仅非宿主生物为检测对象时填；填实验室报告直观名称（如 `INFLUENZA A H3N2`、`A/California/7/2009 (H1N1)`），不可用作结果限定符 |
| 6 | `GFSEQ` | Sequence Number | Num | | Identifier | Req | `USUBJID` 内唯一序号，可为任意有效数值（含小数） |
| 7 | `GFGRPID` | Group ID | Char | | Identifier | Perm | 串联同一变异的多行指标（Ex 1）或同一基因的多个转录组指标（Ex 3） |
| 8 | `GFREFID` | Reference ID | Char | | Identifier | **Exp** | **被测核酸样本唯一标识**，对接 `BS`/`BE`/`RELSPEC` |
| 9 | `GFSPID` | Sponsor-Defined Identifier | Char | | Identifier | Perm | 申办方自定义标识（如报告行号/内部编号） |
| 10 | `GFLNKID` | Link ID | Char | | Identifier | Perm | 跨数据集一对一/一对多链接键（Ex 5 连 `MS.MSLNKID`） |
| 11 | `GFLNKGRP` | Link Group ID | Char | | Identifier | Perm | 跨数据集多对一链接组键，配合 `RELREC` |
| 12 | `GFTESTCD` | Short Name of Genomic Measurement | Char | `(GFTESTCD)` | Topic | Req | ≤8 字符，受 **C181178** 控制；**禁填基因名/符号** |
| 13 | `GFTEST` | Name of Genomic Measurement | Char | `(GFTEST)` | Synonym Qualifier | Req | ≤40 字符，受 **C181179** 控制；**禁含基因名/符号** |
| 14 | `GFTSTDTL` | Measurement, Test, or Examination Detail | Char | `(GFTSDTL)` | Variable Qualifier | Perm | 官方简称 **`GFTSDTL`**（**C181180**），限定可报告细节（如 `GENOTYPE`、`READ DEPTH`） |
| 15 | `GFCAT` | Category for Genomic Finding | Char | | Grouping Qualifier | Perm | 申办方自定义，无 CDISC CT（Assumption 4） |
| 16 | `GFSCAT` | Subcategory for Genomic Finding | Char | | Grouping Qualifier | Perm | 申办方自定义，无 CDISC CT（Assumption 4） |
| 17 | `GFORRES` | Result or Finding in Original Units | Char | | Result Qualifier | **Exp** | 原始接收结果（字符型） |
| 18 | `GFORRESU` | Original Units | Char | `(UNIT)` | Variable Qualifier | Perm | `GFORRES` 原单位（C71620） |
| 19 | `GFORREF` | Reference Result in Original Units | Char | | Variable Qualifier | Perm | 原单位下的**参考结果**（如 Ex 2 参考基因型 `G/G`），**不是参考范围** |
| 20 | `GFSTRESC` | Result or Finding in Standard Format | Char | | Result Qualifier | **Exp** | 标准化字符结果；数值结果须同步写入 `GFSTRESN` |
| 21 | `GFSTRESN` | Numeric Result/Finding in Standard Units | Num | | Result Qualifier | Perm | 仅纯数值结果填写；在 GF 中为 **Perm** |
| 22 | `GFSTRESU` | Standard Units | Char | `(UNIT)` | Variable Qualifier | Perm | 用于 `GFSTRESC`/`GFSTRESN`/`GFSTREFC`/`GFSTREFN`（C71620） |
| 23 | `GFSTREFC` | Reference Result in Standard Format | Char | | Variable Qualifier | Perm | 由 `GFORREF` 复制或标准化的字符参考结果 |
| 24 | `GFSTREFN` | Numeric Reference Result in Std Units | Num | | Variable Qualifier | Perm | 数值型标准参考结果 |
| 25 | `GFRESCAT` | Result Category | Char | | Variable Qualifier | Perm | 结果分类 |
| 26 | `GFINHERT` | Inheritability | Char | `(INHERTGF)` | Variable Qualifier | Perm | **C181177**：`SOMATIC VARIATION` / `GERMLINE VARIATION` 等 |
| 27 | `GFGENREF` | Genome Reference | Char | | Variable Qualifier | Perm | 参考基因组版本，须含 build/patch/release（如 `GRCh38.p13`、`GRCh37.75`、`hs37d5`） |
| 28 | `GFCHROM` | Chromosome Identifier | Char | | Variable Qualifier | Perm | 染色体或 contig 名称/编号（如 `11`、`9`、`4`、`X`） |
| 29 | `GFSYM` | Genomic Symbol | Char | `*` | Variable Qualifier | Perm | 人类基因**必须用 HGNC 官方符号**（Assumption 5b） |
| 30 | `GFSYMTYP` | Genomic Symbol Type | Char | `(SYMTYPGF)` | Variable Qualifier | Perm | **C181176**：如 `GENE WITH PROTEIN PRODUCT` |
| 31 | `GFGENLOC` | Genetic Location | Char | | Variable Qualifier | Perm | 序列内位置（如 `108175462`、`4:88131171`、`292`） |
| 32 | `GFGENSR` | Genetic Sub-Region | Char | | Variable Qualifier | Perm | 基因亚区（如 `Exon 15`、`Kinase domain`、MSI 位点 `BAT-25`） |
| 33 | `GFSEQID` | Sequence Identifier | Char | | Variable Qualifier | Perm | 参考序列 ID（建议带版本，如 `ENST00000278616.4`、`NM_001101.5`、`U43427`） |
| 34 | `GFPVRID` | Published Variant Identifier | Char | | Variable Qualifier | Perm | 公共数据库变异编号（如 `rs2231142`、`COSM41596`） |
| 35 | `GFCOPYID` | Copy Identifier | Char | | Variable Qualifier | Perm | 区分同源染色体多拷贝靶标的自定义标识 |
| 36 | `GFSTAT` | Completion Status | Char | `(ND)` | Record Qualifier | Perm | `NOT DONE` 或空；有结果时必须为空 |
| 37 | `GFREASND` | Reason Test Not Done | Char | | Record Qualifier | Perm | 与 `GFSTAT="NOT DONE"` 配对 |
| 38 | `GFXFN` | External File Path | Char | | Record Qualifier | Perm | 外部原始/辅助文件路径（如 `.xml`/`.fastq.gz`/`.csv`） |
| 39 | `GFNAM` | Laboratory/Vendor Name | Char | | Record Qualifier | Perm | 主供应商名；多供应商时其余放 `SUPPGF` |
| 40 | `GFSPEC` | Specimen Material Type | Char | `(GENSMP)` | Record Qualifier | Perm | 核酸材料类型（**C111114**：`DNA`、`RNA` 等），**非组织来源** |
| 41 | `GFMETHOD` | Method of Test or Examination | Char | `(METHOD)` | Record Qualifier | **Exp** | **湿实验技术**（C85492，不含前处理/试剂，Assumption 8） |
| 42 | `GFRUNID` | Run ID | Char | | Record Qualifier | Perm | 湿实验检测批次/run 唯一标识（Ex 4） |
| 43 | `GFANMETH` | Analysis Method | Char | `(GFANMET)` | Record Qualifier | Perm | **干实验二次处理/计算公式**（**C181181**） |
| 44 | `GFBLFL` | Baseline Flag | Char | `(NY)` | Record Qualifier | Perm | `Y` 或空 |
| 45 | `GFDRVFL` | Derived Flag | Char | `(NY)` | Record Qualifier | Perm | `Y` 或空 |
| 46 | `GFLLOQ` | Lower Limit of Quantitation | Num | | Variable Qualifier | Perm | 定量下限，单位同 `GFSTRESU` |
| 47 | `GFREPNUM` | Repetition Number | Num | | Record Qualifier | Perm | 同一时间段湿实验重复检测实例号 |
| 48 | `VISITNUM` | Visit Number | Num | | Timing | **Exp** | 访视编号 |
| 49 | `VISIT` | Visit Name | Char | | Timing | Perm | 访视名称 |
| 50 | `VISITDY` | Planned Study Day of Visit | Num | | Timing | Perm | 计划研究日（整数） |
| 51 | `GFDTC` | Date/Time of Specimen Collection | Char | `ISO 8601 datetime or interval` | Timing | **Exp** | **样本采集**时间（非测序/分析/报告日期） |
| 52 | `GFDY` | Study Day of Specimen Collection | Num | | Timing | Perm | 相对 `DM.RFSTDTC` 实际研究日（无第 0 天） |
| 53 | `GFTPT` | Planned Time Point Name | Char | | Timing | Perm | 计划时间点名称 |
| 54 | `GFTPTNUM` | Planned Time Point Number | Num | | Timing | Perm | 计划时间点数值（用于排序） |
| 55 | `GFELTM` | Planned Elapsed Time from Time Point Ref | Char | `ISO 8601 duration` | Timing | Perm | 相对参考点的计划经过时间（如 `-PT15M`、`PT8H`） |
| 56 | `GFTPTREF` | Time Point Reference | Char | | Timing | Perm | 固定参考点名称 |
| 57 | `GFRFTDTC` | Date/Time of Reference Time Point | Char | `ISO 8601 datetime or interval` | Timing | Perm | 参考点实际日期时间 |

### 3.3 易混变量辨析

- **`GFTESTCD`/`GFTEST` vs `GFSYM`**：`GFTESTCD`/`GFTEST` 只装**测什么基因组现象/类型**（如 `SNV`、`CPNUMVAR`、`TRNSCPTN`、`GENESIG`、`MICRISTB`），**严禁把 `ATM`/`EGFR`/`ABCG2` 等基因名塞进去**；基因名统一放 **`GFSYM`**（Assumption 5a）。
- **`GFMETHOD` vs `GFANMETH`**：前者是**湿实验（wet lab）检测技术**（如 `TARGETED GENOME SEQUENCING`、`CAPILLARY ELECTROPHORESIS`），**不含前处理方法或试剂**（Assumption 8）；后者是**干实验（dry lab）二次分析/标准化算法或特征评分公式**（如 `FRAGMENTS PER KILOBASE MILLION FORMULA`、`IFN-1 GENE SIGNATURE`）。
- **`GFORREF`/`GFSTREFC`/`GFSTREFN` vs `LB` 的 `--NRLO`/`--NRHI`**：GF **没有**常规实验室正常参考范围上下限，只有参考基因组/对照序列的**参考结果**（如 Ex 2 中 `GFORRES = "T/T"` 对应的参考等位基因型 `GFORREF = "G/G"`）。
- **`GFSPEC`（`GENSMP` C111114）vs `BS`/`BE` 的 `SPECTYPE`（C78734）**：`GFSPEC` 填**实际用于测序/扩增的核酸类型**（`DNA`、`RNA`）；抽的血、切下来的肿瘤组织 FFPE 等原始生物样本类型记录在 `BE`/`BS`/`RELSPEC` 中，通过 `GFREFID` 关联。
- **`GFGENREF` vs `GFSEQID` vs `GFPVRID`**：`GFGENREF` = 整套参考基因组组装版本（如 `GRCh38.p13`）；`GFSEQID` = 具体某条参考转录本/基因/序列 ID（如 `ENST00000278616.4`、`NM_001101.5`、`U43427`）；`GFPVRID` = 外部数据库公开的变异 ID（如 `rs2231142`、`COSM41596`）。三者粒度逐级聚焦且**均应保留版本号**（Assumption 7）。
- **`NHOID` 填写铁律**：不是内部流水号 `NHO-001`！IG 3.4 CDISC Notes 明确要求填**基于实验室报告身份的直观名称**（如 `"A/California/7/2009 (H1N1)"`、`INFLUENZA A H3N2`），且**仅在非宿主生物是检测对象时填写**（绝不能拿来修饰宿主结果）。

---

## 4. 受控术语（CT）与代码表摘要

| 变量 | Codelist 简称 | NCI C-Code | 可扩性 | IG 3.4 官方常见提交值 / 示例 |
|---|---|---|---|---|
| `GFTESTCD` | `GFTESTCD` | `C181178` | Yes | `SNV`、`CPNUMVAR`、`TRNSCPTN`、`GENESIG`、`MICRISTB`（其余如融合/编辑/TMB 以锁定 CT 为准） |
| `GFTEST` | `GFTEST` | `C181179` | Yes | `Single Nucleotide Variation`、`Copy Number Variation`、`Transcription`、`Gene Signature`、`Microsatellite Instability` |
| `GFTSTDTL` | **`GFTSDTL`**（注意拼写） | `C181180` | Yes | `PREDICTED AMINO ACID CHANGE`、`PREDICTED CODING SEQUENCE CHANGE`、`VARIANT IMPACT CLASSIFICATION`、`READ DEPTH`、`VARIANT READ DEPTH/READ DEPTH`、`NUMBER OF GENE COPIES`、`NUMBER OF ALTERED EXONS`、`COPY NUMBER RATIO`、`COPY NUMBER ALTERATION INTERPRETATION`、`GENOTYPE`、`FRAGMENT COUNT`、`NORMALIZED LEVEL`、`PERCENTILE RANK`、`GENETIC TRANSCRIPTION INDICATOR`、`GENETIC TRANSCRIPTION INTERPRETATION`、`SCORE`、`MICROSATELLITE INSTABILITY OVERALL STATUS`、`DETECTION` |
| `GFINHERT` | `INHERTGF` | `C181177` | Yes | `SOMATIC VARIATION`、`GERMLINE VARIATION` |
| `GFSYMTYP` | `SYMTYPGF` | `C181176` | Yes | `GENE WITH PROTEIN PRODUCT`（其他如长链非编码 RNA、miRNA、假基因等见 NCI EVS） |
| `GFSPEC` | `GENSMP` | `C111114` | Yes | `DNA`、`RNA`（完整表还含 `cpDNA`、`ssDNA`、`pre-mRNA`、`snoRNA` 等核酸亚型） |
| `GFANMETH` | `GFANMET` | `C181181` | Yes | `FRAGMENTS PER KILOBASE MILLION FORMULA`、`COUNTS PER MILLION FORMULA`、`TRANSCRIPTS PER MILLION FORMULA`、`DIFFERENCES OF LOG2 INTENSITIES FORMULA`、`IFN-1 GENE SIGNATURE` |
| `GFMETHOD` | `METHOD` | `C85492` | Yes | `TARGETED GENOME SEQUENCING`、`REAL_TIME POLYMERASE CHAIN REACTION`、`TARGETED TRANSCRIPTOME SEQUENCING`、`CAPILLARY ELECTROPHORESIS` |
| `GFORRESU` / `GFSTRESU` | `UNIT` | `C71620` | Yes | `%`、`/MBP`、`/10^6` |
| `GFSTAT` | `ND` | `C66789` | No | `NOT DONE`（或空） |
| `GFBLFL` / `GFDRVFL` | `NY` | `C66742` | No | `Y`（或空） |

> [!note] 关于 `GFTSTDTL` 代码表简称与 `GFGENREF` / `GFSYM`
> 1. `GFTSTDTL` 对应的官方 CDISC 代码表简称是 **`GFTSDTL`**（比变量后缀少一个 `T`），在 Define-XML 中引用 `C181180` 时切勿写错。
> 2. `GFCAT` 与 `GFSCAT` **没有** CDISC CT（Assumption 4，完全申办方定义）。
> 3. `GFSYM` 在人类数据中引用外部标准 **HGNC**（`www.genenames.org`），需在 Define-XML 的外部字典中声明。

---

## 5. 官方 Assumptions 精讲与原文勘误（PDF p.223–224）

### 5.1 9 条核心 Assumptions 要点

1. **核酸作用域（Assumption 1）**：GF 涵盖宿主与非宿主生物核酸的结构、功能、进化、定位、编辑发现及汇总指标，以及从核酸推断/预测的蛋白或氨基酸变化；**直接测定蛋白/氨基酸本身不在 GF 范围内**。
2. **非宿主生物四分法（Assumption 2a–d）**：
   - `2a` 非宿主生物的遗传变异/序列结果放 GF，且**必须填 `NHOID`** 区分于宿主数据（配合 Section 9.2）；
   - `2b` 检测或鉴定活体非宿主生物/病原体（存在与否）→ 放 **[[MB_微生物学样本]]**；
   - `2c` 基因水平判断耐药/药敏结论 → 放 **[[MS_微生物药敏]]**；
   - `2d` 同一检测同时产出基因数据与耐药结论 → **拆分**：基因放 **GF**，耐药放 **MS**（通过 `GFLNKID`↔`MSLNKID` + `RELREC` 连接，见 Example 5）。
3. **测序平台与 Panel 关联（Assumption 3）**：检测平台/panel 标识填入 `SPDEVID`，并在 **`DI`**（Device Identifiers）域描述设备类型与厂商（如 `DEVTYPE = "Gene Panel"`、`MANUF = "ACME"`，见 Example 1、3）。
4. **分类变量无 CT（Assumption 4）**：`GFCAT`、`GFSCAT` 为申办方自定义，无 CDISC CT。
5. **基因符号与命名规范（Assumption 5a–b）**：`GFTESTCD`/`GFTEST` **绝不含基因名/基因符号**；人类数据的 `GFSYM` **必须取自 HGNC 官方符号表**。
6. **多注释警示（Assumption 6）**：若同一位点对应多种亚区注释，填 `GFGENSR` 时须在 **Define-XML** 说明注释来源，且注意 `GFGENSR` 依赖 `GFSEQID` 的精度。
7. **参考库版本粒度（Assumption 7）**：`GFGENREF`、`GFSEQID`、`GFPVRID` 的取值应保留采集到的完整粒度（version、build、patch、release），例如 `GRCh38.p13`、`ENST00000278616.4`、`COSM41596`。
8. **湿实验边界（Assumption 8）**：`GFMETHOD` 只列湿实验检测技术，**不含样本前处理方法或试剂**。
9. **一般不使用变量清单（Assumption 9）**：`--POS`、`--BODSYS`、`--ORNRLO`、`--ORNRHI`、`--STNRLO`、`--STNRHI`、`--STNRC`、`--NRIND`、`--CHRON`、`--DISTR`、`--ANTREG`、`--LOC`、`--LAT`、`--DIR`、`--PORTOT`、`--LEAD`、`--CSTATE`、`--SPCCND`、`--FAST`、`--TOX`、`--TOXGR`、`--SEV`。

### 5.2 IG 3.4 原文排版勘误提醒（写 Spec 勿照抄笔误！）

| 原文位置 | 原文笔误 | 正确写法 |
|---|---|---|
| GF Assumption 9 (p.224) | 列出 `ORNRHI`（漏 `--`）与 `--CHRON` | 意指 `--ORNRHI`；`GF` 规范表无这些变量 |
| GF Example 2 (p.225) | `GFMETHOD` 写作 `REAL_TIME POLYMERASE CHAIN REACTION`（带下划线） | 核对实际锁定版 `METHOD (C85492)` 提交值（空格 vs 下划线） |
| GF Example 5 正文 (p.228) | 写作 `GFLINKID` | 规范表与表头拼写为 **`GFLNKID`**（无 I） |
| GF Example 5 `relrec.xpt` (p.228) | `STUDYID` 写作 `PS001` | 实际项目应与 `gf.xpt`/`ms.xpt` 一致（示例为 `INFLU122`） |
| GF Example 5 `mb.xpt` (p.227) | `MBTEST` 拼作 `Idenitifcation` | 正确为 `Identification` |
| GF Example 3 Row 1–6 vs 7–12 (p.226) | `ACTB` 与 `GAPDH` 同属样本 `ABU3908A52` 但 `GFDTC` 不同（`09-04` vs `09-18`），且 `GENESIG` 行沿用 `GFSYM=ACTB` | 实操中需复核样本采集日及汇总评分是否应留空 `GFSYM`/`GFSEQID`（并在 Define-XML 说明） |

---

## 6. 官方 Examples 导览与精选实录（5 个案例全收录）

| 案例 | PDF 页码 | 核心场景 | 演示关键变量 / 结构 |
|---|---|---|---|
| **Example 1** | 224–225 | 肿瘤靶向测序（`ATM` 体细胞 SNV + `CDKN2A` CNV） | `SPDEVID`→`DI`、`GFGRPID`、`GFINHERT="SOMATIC VARIATION"`、`GFPVRID`、`GFXFN`、`GFTSTDTL` 多指标展开 |
| **Example 2** | 225 | 正常血液 `ABCG2` 胚系基因型（3 例纯合/杂合/野生） | `GFINHERT="GERMLINE VARIATION"`、**`GFORREF`/`GFSTREFC="G/G"`**、`GFSEQID=ENSG...`、`GFPVRID=rs2231142` |
| **Example 3** | 225–226 | 靶向转录组（`ACTB`/`GAPDH` 计数与归一化 + `IFN-1` 评分） | `GFTESTCD=TRNSCPTN` & `GENESIG`、`GFANMETH` 区分 FPKM/CPM/TPM/log2 差值、`SPDEVID`→`DI` |
| **Example 4** | 227 | 微卫星不稳定性（`MSI-Stable` 总结 + 5 个单碱基重复位点） | `GFTESTCD=MICRISTB`、**`GFGENSR`**（`BAT-25`/`BAT-26`/`MONO-27`/`NR-21`/`NR-24`）、`GFRUNID`、`GFXFN` |
| **Example 5** | 227–228 | 流感 H3N2 奥司他韦耐药（**MB + GF + MS + RELREC 四表联动**） | **`NHOID="INFLUENZA A H3N2"`**、`GFLNKID`↔`MSLNKID` + `RELREC (RELTYPE=ONE)` |

### 6.1 精选实录 A：Example 1 — 肿瘤 SNV + CNV 与 `DI` 面板（摘录关键列）

| GFSEQ | GFGRPID | GFTESTCD | GFTSTDTL | GFORRES | GFORRESU | GFSTRESN | GFINHERT | GFGENREF | GFCHROM | GFSYM | GFGENLOC | GFSEQID | GFPVRID |
|---:|---|---|---|---|---|---:|---|---|---|---|---|---|---|
| 1 | 1 | SNV | PREDICTED AMINO ACID CHANGE | D1853N | | | SOMATIC VARIATION | GRCh37.75 | 11 | ATM | 108175462 | ENST00000278616.4 | COSM41596 |
| 2 | 1 | SNV | PREDICTED CODING SEQUENCE CHANGE | 5557G>A | | | SOMATIC VARIATION | GRCh37.75 | 11 | ATM | 108175462 | ENST00000278616.4 | COSM41596 |
| 3 | 1 | SNV | VARIANT IMPACT CLASSIFICATION | ambiguous | | | SOMATIC VARIATION | GRCh37.75 | 11 | ATM | 108175462 | ENST00000278616.4 | COSM41596 |
| 4 | 1 | SNV | READ DEPTH | 501 | | 501 | SOMATIC VARIATION | GRCh37.75 | 11 | ATM | 108175462 | ENST00000278616.4 | COSM41596 |
| 5 | 1 | SNV | VARIANT READ DEPTH/READ DEPTH | 51 | % | 51 | SOMATIC VARIATION | GRCh37.75 | 11 | ATM | 108175462 | ENST00000278616.4 | COSM41596 |
| 6 | 2 | CPNUMVAR | NUMBER OF GENE COPIES | 0 | | 0 | SOMATIC VARIATION | GRCh37.75 | 9 | CDKN2A | 21967751 | ENST00000579755.1 | COSM12473 |
| 7 | 2 | CPNUMVAR | NUMBER OF ALTERED EXONS | 6 of 6 | | | SOMATIC VARIATION | GRCh37.75 | 9 | CDKN2A | 21967751 | ENST00000579755.1 | COSM12473 |
| 8 | 2 | CPNUMVAR | COPY NUMBER RATIO | 0.63 | | 0.63 | SOMATIC VARIATION | GRCh37.75 | 9 | CDKN2A | 21967751 | ENST00000579755.1 | COSM12473 |
| 9 | 2 | CPNUMVAR | COPY NUMBER ALTERATION INTERPRETATION | loss | | | SOMATIC VARIATION | GRCh37.75 | 9 | CDKN2A | 21967751 | ENST00000579755.1 | COSM12473 |

> 公共列：`STUDYID=ABC-123`、`DOMAIN=GF`、`USUBJID=123101`、`SPDEVID=ACME GenePanel 500`、`GFREFID=TRF001338`、`GFSYMTYP=GENE WITH PROTEIN PRODUCT`、`GFSPEC=DNA`、`GFMETHOD=TARGETED GENOME SEQUENCING`、`GFNAM=ACME SEQUENCING LLC`、`GFXFN=/compbio/analysis/.../TRF001338.01.vars.final.xml`。配套 `di.xpt` 记录 `ACME GenePanel 500` 的 `DEVTYPE=Gene Panel`、`MANUF=ACME`。

### 6.2 精选实录 B：Example 2 — 胚系基因型与参考结果 `GFORREF`/`GFSTREFC`

| USUBJID | GFREFID | GFTESTCD | GFTSTDTL | GFORRES | GFORREF | GFSTRESC | GFSTREFC | GFINHERT | GFGENREF | GFCHROM | GFSYM | GFGENLOC | GFPVRID |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| C12345-001 | NA18537 | SNV | GENOTYPE | T/T | G/G | T/T | G/G | GERMLINE VARIATION | GRCh38.p13 | 4 | ABCG2 | 4:88131171 | rs2231142 |
| C12345-002 | NA07000 | SNV | GENOTYPE | G/T | G/G | G/T | G/G | GERMLINE VARIATION | GRCh38.p13 | 4 | ABCG2 | 4:88131171 | rs2231142 |
| C12345-003 | NA00131 | SNV | GENOTYPE | G/G | G/G | G/G | G/G | GERMLINE VARIATION | GRCh38.p13 | 4 | ABCG2 | 4:88131171 | rs2231142 |

### 6.3 精选实录 C：Example 4 — MSI 微卫星不稳定性（`GFGENSR` + `GFRUNID`）

| GFSEQ | GFTESTCD | GFTSTDTL | GFORRES | GFSTRESC | GFGENSR | GFRUNID | GFXFN | GFSPEC | GFMETHOD |
|---:|---|---|---|---|---|---|---|---|---|
| 1 | MICRISTB | MICROSATELLITE INSTABILITY OVERALL STATUS | MSI-Stable | MSI-Stable | | MSI-010418 | msi_abc_gf.csv | DNA | CAPILLARY ELECTROPHORESIS |
| 2 | MICRISTB | DETECTION | Not Detected | Not Detected | BAT-25 | MSI-010418 | msi_abc_gf.csv | DNA | CAPILLARY ELECTROPHORESIS |
| 3 | MICRISTB | DETECTION | Not Detected | Not Detected | BAT-26 | MSI-010418 | msi_abc_gf.csv | DNA | CAPILLARY ELECTROPHORESIS |
| 4 | MICRISTB | DETECTION | Not Detected | Not Detected | MONO-27 | MSI-010418 | msi_abc_gf.csv | DNA | CAPILLARY ELECTROPHORESIS |
| 5 | MICRISTB | DETECTION | Not Detected | Not Detected | NR-21 | MSI-010418 | msi_abc_gf.csv | DNA | CAPILLARY ELECTROPHORESIS |
| 6 | MICRISTB | DETECTION | Not Detected | Not Detected | NR-24 | MSI-010418 | msi_abc_gf.csv | DNA | CAPILLARY ELECTROPHORESIS |

### 6.4 精选实录 D：Example 5 — 流感 H3N2 四表联动（`MB` + `GF` + `MS` + `RELREC`）

**`gf.xpt`（NA 基因 292 位点耐药变异）**：

| GFSEQ | GFREFID | NHOID | GFLNKID | GFTESTCD | GFTSTDTL | GFORRES | GFSYM | GFGENLOC | GFSEQID | GFSPEC | VISIT | GFDTC |
|---:|---|---|---|---|---|---|---|---|---|---|---|---|
| 1 | INFLU0101.1 | INFLUENZA A H3N2 | GF-MS-01 | SNV | PREDICTED AMINO ACID CHANGE | R292R | NA | 292 | U43427 | RNA | BASELINE | 2020-06-11 |
| 2 | INFLU0102 | INFLUENZA A H3N2 | GF-MS-02 | SNV | PREDICTED AMINO ACID CHANGE | R292K | NA | 292 | U43427 | RNA | DAY 2 | 2020-06-12 |
| 3 | INFLU0103 | INFLUENZA A H3N2 | GF-MS-03 | SNV | PREDICTED AMINO ACID CHANGE | R292K | NA | 292 | U43427 | RNA | DAY 5 | 2020-06-15 |

**`ms.xpt`（奥司他韦敏感/耐药表型）** 与 **`relrec.xpt`（纠正 `STUDYID` 为 `INFLU122`）**：
- `MS`：`MSLNKID = GF-MS-01` → `SUSCEPTIBLE`；`GF-MS-02`/`GF-MS-03` → `RESISTANT`（`MSAGENT=OSELTAMIVIR`，`NHOID=INFLUENZA A H3N2`）。
- `RELREC`：两行 `RDOMAIN=GF, IDVAR=GFLNKID, RELTYPE=ONE, RELID=1` 与 `RDOMAIN=MS, IDVAR=MSLNKID, RELTYPE=ONE, RELID=1`。

> [!tip] 常见场景速映射：基因融合、基因编辑、TMB
> - **基因融合（Fusion）**：用融合相关 `GFTESTCD`（以项目锁定版 C181178 为准），`GFGRPID` 将两个伴侣基因记录绑成一组，各自填写 `GFSYM`、`GFCHROM`、`GFGENLOC`、`GFSEQID`；
> - **肿瘤突变负荷（TMB）**：可作为汇总级 `GFTESTCD`（如 Mutations/Mb 单位），`GFANMETH` 与 `SPDEVID` 标明算法与 panel；
> - **基因编辑**：记录目标编辑位点核苷酸/氨基酸变化、`GFGENREF`、`GFSEQID` 及外部比对文件 `GFXFN`。

---

## 7. Spec 撰写与 SAS 实现实战要点

```sas
/*====================================================================
 * GF 基因组学发现核心派生模板（SDTMIG v3.4）
 * 重点：1) 严格区分湿实验 GFMETHOD 与干实验 GFANMETH
 *       2) GFSTRESN 仅对纯数值结果赋值，防止 NOTE: Invalid numeric data
 *       3) GFSTAT="NOT DONE" 与结果互斥
 *       4) 使用 GFREFID 对接 BE/BS/RELSPEC，NHOID 对接 OI
 *===================================================================*/
data gf_prep;
    length STUDYID $20 DOMAIN $2 USUBJID $40 SPDEVID $40 NHOID $40
           GFGRPID $20 GFREFID $40 GFLNKID $40
           GFTESTCD $8 GFTEST $40 GFTSTDTL $60 GFCAT $40 GFSCAT $40
           GFORRES $200 GFORRESU $20 GFORREF $200
           GFSTRESC $200 GFSTRESU $20 GFSTREFC $200
           GFINHERT $40 GFGENREF $40 GFCHROM $20 GFSYM $40 GFSYMTYP $40
           GFGENLOC $40 GFGENSR $40 GFSEQID $40 GFPVRID $40
           GFSTAT $8 GFREASND $200 GFXFN $200 GFNAM $100
           GFSPEC $20 GFMETHOD $60 GFRUNID $40 GFANMETH $60
           GFBLFL $1 GFDRVFL $1 GFDTC $40 VISIT $40;
    set raw_gf_mapped;

    /* 输入表须含 STUDYID，保留源研究编号。 */
    DOMAIN  = "GF";

    /* 未做与结果互斥检查 */
    if not missing(GFORRES) then do;
        GFSTAT   = "";
        GFREASND = "";
        GFSTRESC = strip(GFORRES);
        /* 仅纯数值字符串才转入 GFSTRESN（避免产生无效数值 NOTE） */
        if prxmatch('/^[+-]?(\d+\.?\d*|\.\d+)$/', strip(GFSTRESC)) then do;
            GFSTRESN = input(GFSTRESC, best32.);
            GFSTRESU = GFORRESU;
        end;
        else do;
            GFSTRESN = .;
            GFSTRESU = GFORRESU; /* 带 </> 等符号的定量结果保留单位 */
        end;
    end;
    else if GFSTAT = "NOT DONE" then do;
        call missing(GFORRES, GFORRESU, GFSTRESC, GFSTRESN, GFSTRESU);
    end;

    /* 标准化参考结果（如 Example 2 的 G/G） */
    call missing(gfstrefn);
    if not missing(GFORREF) then do;
        GFSTREFC = strip(GFORREF);
        if prxmatch('/^[+-]?(\d+\.?\d*|\.\d+)$/', strip(GFSTREFC)) then
            GFSTREFN = input(GFSTREFC, best32.);
    end;

    /* 研究日派生（无第 0 天；防护部分/无效日期） */
    if index(strip(GFDTC), '/') = 0 and prxmatch('/^\d{4}-\d{2}-\d{2}(T\d{2}(:\d{2}(:\d{2}(\.\d+)?)?)?(Z|[+-]\d{2}:\d{2})?)?$/', strip(GFDTC)) and index(strip(RFSTDTC), '/') = 0 and prxmatch('/^\d{4}-\d{2}-\d{2}(T\d{2}(:\d{2}(:\d{2}(\.\d+)?)?)?(Z|[+-]\d{2}:\d{2})?)?$/', strip(RFSTDTC)) then do;
        _dt   = input(substr(strip(GFDTC), 1, 10), ?? yymmdd10.);
        _rfdt = input(substr(strip(RFSTDTC), 1, 10), ?? yymmdd10.);
        if not missing(_dt) and not missing(_rfdt) then do;
            if _dt >= _rfdt then GFDY = _dt - _rfdt + 1;
            else GFDY = _dt - _rfdt;
        end;
    end;
    drop _dt _rfdt;
run;

proc sort data=gf_prep;
    by USUBJID GFDTC GFSPEC GFTESTCD GFGRPID GFSYM GFGENLOC GFTSTDTL;
run;

data gf_final;
    set gf_prep;
    by USUBJID;
    if first.USUBJID then GFSEQ = 0;
    GFSEQ + 1;
run;
```

---

## 8. 跨表一致性勾稽矩阵

| 关联域 | 关键勾稽规则（QC 必查） |
|---|---|
| [[DM_人口学]] | `GF.USUBJID ∈ DM.USUBJID`；`GF.GFDY` 基于 `DM.RFSTDTC`（无 0）。 |
| [[BE_生物样本事件]] | **`GF.GFREFID = BE.BEREFID`**（或经 `RELSPEC` 追溯至原始样本）；`GF.GFDTC` 与采集事件日期一致。 |
| [[BS_生物样本发现]] | **`GF.GFREFID = BS.BSREFID`**；DNA 浓度/纯度/RIN 存 BS，突变/表达结论存 GF，严禁重复。 |
| [[RELSPEC_相关样本_v3.4]] | `全血 → 肿瘤 FFPE → 提取 DNA` 的衍生家谱在 `RELSPEC` 中记录，`GF.GFREFID` 指向实际测序的核酸 ID。 |
| [[DI_器械标识]] | 非空 `GF.SPDEVID` 必须在 `DI.SPDEVID` 中存在（描述 Gene Panel / 测序器械属性）。 |
| [[OI_非宿主生物标识]] | 非空 `GF.NHOID` 应在 `OI` 中登记分类学身份（注意直观名称对齐）。 |
| [[MB_微生物学样本]] | 病原体物种鉴定在 `MB`，该病原体的基因组变异在 `GF`（Ex 5）。 |
| [[MS_微生物药敏]] | 由基因变异推断的耐药表型在 `MS`，通过 `GFLNKID`↔`MSLNKID` 与 `RELREC` 关联（Ex 5）。 |
| [[PB_药物基因组生物标志物标识]] | PGx 标志物字典/标识体系与 `GF` 检测结果边界分明（注意 `SDTMIG-PGx` 已随 v3.4 退役）。 |
| [[LB_实验室检查]] / [[CP_细胞表型发现]] / [[MI_显微镜发现]] | 直接蛋白测定、流式细胞术、IHC 形态学各自归位，不写入 GF。 |
| [[SUPP_补充限定]] | `SUPPGF` 固定 `RDOMAIN='GF'`、`IDVAR='GFSEQ'`（测序日期、分析日期、多供应商等非标信息）。 |
| [[RELREC_记录关系]] | 与 `MS`/`BS`/`AE` 等需要记录级显式链接时使用（如 Ex 5 `RELTYPE='ONE'`）。 |

---

## 9. 常见错误清单 + Pinnacle 21 核查对照与 cSDRG 模板

> **SD1077**　如研究阶段可确定，先按项目选定的标本或观测时间与 SE 核对，再按允许的附加时间列导出 EPOCH。检查最终 XPT 和 Define，避免源表已有、投影时遗漏。

### 9.1 高频错误快速自查表

| 类别 | 典型错误 | 正确做法 |
|---|---|---|
| **主题/基因** | 把 `EGFR`/`BRCA1` 填进 `GFTESTCD` | `GFTESTCD` 填 `SNV`/`CPNUMVAR` 等（C181178），基因填 `GFSYM`（HGNC） |
| **名称/代码** | `GFTSTDTL` 在 Define 引用代码表写成 `GFTSTDTL` | 官方代码表简称是 **`GFTSDTL`**（C181180） |
| **样本材料** | `GFSPEC` 填 `TISSUE`、`STOOL`、`WHOLE BLOOD` | `GFSPEC` 用 **`GENSMP`（C111114）** 填核酸类型（`DNA`/`RNA`） |
| **非宿主生物** | `NHOID` 填流水号 `NHO-001` 或用于宿主结果 | 填实验室报告直观名称（如 `INFLUENZA A H3N2`），仅非宿主为检测对象时填 |
| **湿/干方法** | 把 `MUTECT2`/`GATK`/FPKM 填进 `GFMETHOD` | 湿实验放 `GFMETHOD`（Exp）；干实验算法/公式放 `GFANMETH`（C181181） |
| **参考结果** | 在 GF 中硬造 `GFORNRLO`/`GFSTNRHI` | GF 无正常范围；参考等位基因型放 `GFORREF`/`GFSTREFC` |
| **版本粒度** | `GFGENREF` 仅写 `GRCh38` 或全研究混用 `GRCh37`/`38` | 统一主版本并尽量保留 patch/release（如 `GRCh38.p13`） |
| **域边界** | 把耐药结论 `RESISTANT` 直接填在 GF；或把原始 VCF 展开成百万行 | 耐药表型拆分至 `MS`；原始文件用 `GFXFN` 外链 |
| **时间** | 把测序/分析/报告日期填进 `GFDTC` | `GFDTC` 仅为**样本采集时间**，分析日期放 `SUPPGF` |
| **数值** | 把 `D1853N`/`6 of 6`/`T/T` 塞进 `GFSTRESN` | 仅纯数值填 `GFSTRESN`（GF 中为 Perm） |

### 9.2 典型 Pinnacle 21（SDTMIG 3.4）提示与 cSDRG 模板

| 检查点（编号与级别以目标 P21 规则库为准） | 常见触发原因 | 是真错吗？ / 处理与 cSDRG 话术 |
|---|---|---|
| `GFREFID` / `GFMETHOD` / `GFSTRESC` 缺失（`SD0057` 仅检查 Exp 缺列，行值另查） | 沿用旧模板忽略 GF 的 6 个 `Exp` 列 | **真错，必改**（`GFSTAT='NOT DONE'` 时结果列可空）。 |
| `CT2002`（可扩展）术语检查（`GFTESTCD`/`GFTSDTL`/`INHERTGF`/`SYMTYPGF`/`GENSMP`/`GFANMET`；具体规则号与级别以目标 P21 规则库为准） | 自造短名、填错 `GFSPEC` 或 `GFINHERT` 少写 `VARIATION` | 核对 C181176–C181181 与 C111114；自定义扩充须在 Define-XML 与 cSDRG 登记。 |
| 默认 7 列 Key 重复 | 同一 DNA 样本检出多个变异/指标 | 业务上必然存在。cSDRG 解释：*"Multiple reportable findings from the same nucleic acid specimen share the default 7-column key and are uniquely identified by GFGRPID, GFSYM, GFGENLOC, GFTSTDTL, and GFSEQ."* |
| `GFXFN` 外部文件不存在或路径不合规 | 绝对路径或漏打包外部文件 | 改为相对路径并随提交包交付，在 cSDRG 列出外部文件清单。 |
| 受试者引用完整性及研究日检查点（`USUBJID` 不在 DM / `GFDY=0`；具体规则号以目标 P21 规则库为准） | 关联失配或研究日公式错误 | **真错，必改**。 |

---

## 10. SDTMIG v3.4 vs v3.3 差异清单（含 Appendix E p.453, 456）

| 变更项 | SDTMIG v3.3 | SDTMIG v3.4 | 升级动作 |
|---|---|---|---|
| **域可用性** | **不存在 GF 域**（此前仅见于已宣布废弃的 provisional `SDTMIG-PGx` 中的 `PF` 域） | **全新引入正式域（Section 6.3.5.4）**，共 **57 个变量**，正式替代 `PF` | v3.4 新项目禁用 `PF`，全部迁至 `gf.xpt`；声明 `SDTIGVER=3.4`、`SDTMVER=2.0`。 |
| **注释与方法变量** | 仅 `PF` 临时变量 | 新增 `GFINHERT`、`GFGENREF`、`GFCHROM`、`GFSYM`、`GFSYMTYP`、`GFGENLOC`、`GFGENSR`、`GFSEQID`、`GFPVRID`、`GFCOPYID`、`GFANMETH`、`GFRUNID`、`GFORREF`/`GFSTREFC`/`GFSTREFN`、`GFXFN` 等 | 全面升级至 57 列规范表，落实 `GFREFID`/`GFMETHOD` 为 `Exp`。 |
| **新增 CT 代码表** | — | `C181176`（`SYMTYPGF`）、`C181177`（`INHERTGF`）、`C181178`（`GFTESTCD`）、`C181179`（`GFTEST`）、`C181180`（`GFTSDTL`）、`C181181`（`GFANMET`） | 在 Define-XML 声明新 codelist 与外部 `HGNC`。 |
| **配套域生态** | 无 `BE`/`BS`/`RELSPEC`/`CP` | 与 `BE`/`BS`/`RELSPEC`/`DI`/`OI`/`MB`/`MS` 无缝配合 | 用 `GFREFID` 连样本、`SPDEVID` 连 `DI`、`NHOID` 连 `OI`、`GFLNKID` 连 `MS`。 |
| **ISO 8601 粒度** | 笼统 `ISO 8601` | 细化为 `ISO 8601 datetime or interval` 与 `ISO 8601 duration` | 同步更新 Variables Spec 与 Define-XML。 |

---

## 11. 原文页码速查与进阶自测题

### 11.1 原文页码速查（`SDTMIG_v3.4.pdf`）

| 内容 | PDF 页码 |
|---|---|
| GF Description/Overview | 220 |
| GF Specification（57 个标准变量逐字规范表） | 221–223 |
| GF Assumptions 1–9 | 223–224 |
| Example 1（肿瘤 `ATM` SNV + `CDKN2A` CNV + `DI` 面板） | 224–225 |
| Example 2（`ABCG2` 胚系基因型 + `GFORREF`/`GFSTREFC`） | 225 |
| Example 3（`ACTB`/`GAPDH` 转录组 + `GENESIG` + `DI` 面板） | 225–226 |
| Example 4（`MICRISTB` 微卫星不稳定性 + `GFGENSR` + `GFRUNID`） | 227 |
| Example 5（流感 H3N2：`MB` + `GF` + `MS` + `RELREC` 四表联动） | 227–228 |
| Appendix E（v3.4 新增域清单与 6.3.5.4 替代 `PF` 说明） | 453, 456 |

### 11.2 进阶自测题（8 题，点击展开答案）

> [!question]- 题 1：GF 正式替代了哪个旧标准中的临时域？旧域的缩写是什么？
> 替代了 **provisional `SDTMIG-PGx`**（2015-05-26 发布，随 SDTMIG v3.4 发布而废弃）中的 **`PF`（Pharmacogenomics Findings）** 域。

> [!question]- 题 2：在 GF 57 个标准变量中，有哪 **6 个 `Exp`** 变量？为什么 `GFSTRESN` 不是 `Exp`？
> 6 个 `Exp` 变量为：**`GFREFID`、`GFORRES`、`GFSTRESC`、`GFMETHOD`、`VISITNUM`、`GFDTC`**。`GFSTRESN` 在 GF 中为 **`Perm`**，因为基因型（`T/T`）、核苷酸/氨基酸变化（`5557G>A`、`D1853N`）、MSI 状态等大量基因组发现天然是字符型。

> [!question]- 题 3：以下信息各自应该放哪个域？① 用 NAAT 检出甲型流感病毒 H3N2；② 检出 NA 基因 292 位点 `R292K` 突变；③ 据此推断对奥司他韦耐药；④ 测得该样本 DNA 浓度 50 ng/µL。
> ① → **`MB`**；② → **`GF`**（填 `NHOID="INFLUENZA A H3N2"`）；③ → **`MS`**（通过 `GFLNKID`↔`MSLNKID` + `RELREC` 与 GF 连接）；④ → **`BS`**。

> [!question]- 题 4：能不能把 `EGFR`、`BRCA1` 填进 `GFTESTCD`？`GFTSTDTL` 引用的官方 CT 代码表简称是什么？
> **严禁！** Assumption 5a 明确规定 `GFTESTCD`/`GFTEST` 不得包含基因名或基因符号；基因名必须填 **`GFSYM`**（人类采用 HGNC 官方符号）。`GFTSTDTL` 对应的官方 CT 代码表简称是 **`GFTSDTL`**（C181180，少一个 `T`）。

> [!question]- 题 5：`GFSPEC` 在 GF 里应该填 `TISSUE` 还是 `DNA`？它引用哪张代码表？
> 应填 **`DNA`**（或 `RNA` 等核酸材料类型），引用 **`GENSMP`（C111114）**；组织、全血等采集样本类型属于 `BE`/`BS`/`RELSPEC`（`SPECTYPE` C78734）。

> [!question]- 题 6：在测序数据分析中，`TARGETED GENOME SEQUENCING`、`MUTECT2`/FPKM 公式、`样本裂解/磁珠纯化` 各自是否应填在 `GFMETHOD`？
> 只有 **`TARGETED GENOME SEQUENCING`** 填 **`GFMETHOD`**（湿实验检测技术）；FPKM/`MUTECT2` 等二次计算分析放 **`GFANMETH`**（C181181）；样本前处理/试剂**不进 `GFMETHOD`**（Assumption 8）。

> [!question]- 题 7：在 GF 中如何填写参考等位基因型（如 `ABCG2` `rs2231142` 的参考 `G/G`）？为什么不用 `GFORNRLO`/`GFORNRHI`？
> 填在 **`GFORREF`**（原始参考结果）与 **`GFSTREFC`**（标准参考结果）。GF Assumption 9 明确一般不使用参考范围变量（`--ORNRLO`/`--ORNRHI`/`--STNRLO`/`--STNRHI`），且 GF 规范表本身不包含这些列。

> [!question]- 题 8：在 Example 5 流感病毒耐药中，GF 的 `NHOID` 应该填 `"NHO-001"` 还是 `"INFLUENZA A H3N2"`？直接测血液中的某个蛋白浓度能放 GF 吗？
> 应填 **`"INFLUENZA A H3N2"`**（CDISC Notes 规定填基于实验室报告身份的直观名称）。**不能**将直接测蛋白/氨基酸本身放入 GF（Assumption 1 明确排除，GF 仅含从核酸评估及其推断/预测的蛋白/氨基酸变化）。

---

## 相关笔记

- [[00_SDTM教程总索引]]
- [[03_域的分类与数据集结构]]
- [[04_变量角色与Core属性]]
- [[05_变量命名与派生规则]]
- [[06_日期时间与ISO8601]]
- [[07_受控术语与编码]]
- [[DM_人口学]]
- [[LB_实验室检查]]
- [[BS_生物样本发现]]
- [[BE_生物样本事件]]
- [[RELSPEC_相关样本_v3.4]]
- [[CP_细胞表型发现]]
- [[IS_免疫原性样本评估]]
- [[MB_微生物学样本]]
- [[MS_微生物药敏]]
- [[MI_显微镜发现]]
- [[DI_器械标识]]
- [[OI_非宿主生物标识]]
- [[PB_药物基因组生物标志物标识]]
- [[SUPP_补充限定]]
- [[RELREC_记录关系]]
- [[09_DefineXML与Pinnacle21]]
- [[10_版本差异_v3.3与v3.4]]
