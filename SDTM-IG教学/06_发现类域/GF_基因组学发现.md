---
title: GF 基因组学发现（Genomics Findings）
tags:
  - SDTM
  - SDTMIG34
  - 发现类
  - GF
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
  - "[[SUPP_补充限定]]"
  - "[[RELREC_记录关系]]"
  - "[[OI_非宿主生物标识]]"
  - "[[PB_药物基因组生物标志物标识]]"
  - "[[10_版本差异_v3.3与v3.4]]"
created: 2026-12-06
---

# GF 基因组学发现（Genomics Findings）

> 一句话：GF 是基因组学的“化验单”——把受试者（或非宿主生物）的基因型、变异、拷贝数、表达、甲基化、基因编辑等发现，按“一个样本、一个观测、一个发现一行”记下来；它管的是**结果**，不管样本怎么来、怎么处理、怎么衍生。
>
> 读者定位：零基础。读完能看懂 `gf.xpt` 的 spec，彻底搞清楚 `GFTESTCD`/`GFTEST`/`GFTSTDTL` 的分工，`GFORRES`/`GFSTRESC`/`GFSTRESN` 三件套在基因组数据里为什么和 LB 不一样，`GFSYM`/`GFCHROM`/`GFGENLOC`/`GFPVRID`/`GFGENREF` 这一串“变异身份证”怎么填，以及 `GFSPEC`、`GFMETHOD`、`GFANMETH` 与 BS/BE/RELSPEC 的边界。
>
> 版本：SDTMIG v3.4（对应 SDTM v2.0）；GF 是 v3.4 新增域，v3.3 没有，差异见第 8 节。

分类：发现类域 ｜ 总索引：[[00_SDTM教程总索引]] ｜ 相关：[[DM_人口学]]、[[LB_实验室检查]]、[[BS_生物样本发现]]、[[BE_生物样本事件]]、[[RELSPEC_相关样本_v3.4]]、[[SUPP_补充限定]]、[[RELREC_记录关系]]

---

## 1. 用途与适用场景

GF（Genomics Findings，基因组学发现）属于 **Findings（发现类）** 域。它记录的是**基因组材料的结构、功能、进化、定位、编辑等方面的发现**，这里的“基因组材料”既可以是**受试者本人**的基因组，也可以是**非宿主生物**（病原体、共生菌、微生物组等，用 `NHOID` 指向 OI）的基因组。

GF 回答的问题包括：

1. **这个受试者/这个样本的基因型是什么**：`*1/*2`、野生型、突变型。
2. **检出了什么变异**：单核苷酸变异、插入缺失、拷贝数变化、基因融合、结构变异。
3. **变异落在哪个基因、哪条染色体、哪个位置**：`GFSYM`、`GFCHROM`、`GFGENLOC`、`GFGENSR`。
4. **这个变异有没有公开编号**：dbSNP 的 rs 号、ClinVar 的 VCV 号、COSMIC 的 COSM 号，填在 `GFPVRID`。
5. **变异是胚系还是体细胞**：`GFINHERT = GERMLINE`/`SOMATIC`。
6. **用的是什么参考基因组**：`GFGENREF = GRCh38`，还是某个菌株的参考基因组。
7. **怎么测的、怎么算的**：`GFMETHOD`（湿实验方法）与 `GFANMETH`（生物信息学分析方法）。
8. **结果来自哪个样本**：`GFREFID` 指向样本标识，`GFSPEC` 说明材料类型。
9. **做没做、为什么没做**：`GFSTAT`、`GFREASND`。

**什么时候用 GF：**

- 药物基因组学（PGx）检测：CYP2D6、DPYD、HLA-B 等基因型与代谢表型；
- 肿瘤体细胞突变检测：EGFR、KRAS、BRCA1/2、MSI、TMB；
- 胚系遗传病/易感基因检测；
- 拷贝数变异（CNV）、基因扩增/缺失；
- 基因表达、DNA 甲基化等表观遗传学发现；
- 基因编辑（如 CRISPR）后的编辑结果与脱靶分析；
- 微生物组/病原体全基因组分析（配合 `NHOID` 与 OI）；
- 需要把 VCF/BAM/FASTQ 等原始文件与可报告发现关联的场景（用 `GFXFN`）。

**什么时候不用 GF（边界）：**

- **样本的采集、处理、储存、运输、销毁等生命周期事件** → v3.4 用 [[BE_生物样本事件]]。
- **生物样本本身的检查/表征结果**（样本量、浓度、纯度、完整性、细胞活力等） → v3.4 用 [[BS_生物样本发现]]。
- **样本与样本之间的衍生/等分/混合关系** → v3.4 用 [[RELSPEC_相关样本_v3.4]]。
- **常规实验室化验**（血常规、生化、尿常规） → [[LB_实验室检查]]；即使样本是 DNA，只要测的是常规生化指标，也不进 GF。
- **微生物培养、鉴定、药敏** → [[MB_微生物学样本]]、[[MS_微生物药敏]]；GF 只放“基因组层面的发现”。
- **非宿主生物的分类学身份** → [[OI_非宿主生物标识]]；GF 通过 `NHOID` 引用它，不重复登记分类。
- **药物基因组生物标志物的“标识/定义”** → [[PB_药物基因组生物标志物标识]]；GF 放检测结果，不放标志物字典。
- **免疫原性检测**（抗体、ADA、中和抗体） → [[IS_免疫原性样本评估]]。
- **病理/显微镜形态学** → [[MI_显微镜发现]] 等。
- **原始测序 reads、比对文件、完整 VCF** → 不作为成千上万行写进 `gf.xpt`，而应放外部文件并用 `GFXFN` 指向；`gf.xpt` 只放**可报告/预设过滤后的发现**。

> **零基础提示：GF 和“基因检测报告”是什么关系？**
> 可以把 GF 想成把一份基因检测报告“拆成结构化行”：报告上每一条可报告的发现（一个基因型、一个变异、一个拷贝数结论、一个甲基化结论）就是一行；报告上不会逐条列出的几百万条原始变异，留在 VCF/BAM 里，用 `GFXFN` 指过去。**GF 是结论层，不是原始数据层**——这一点决定了它的记录量级、变量设计和审阅方式。

> **零基础提示：GF、BS、BE、RELSPEC 四个域怎么分工？**
> 用一条样本的“一生”来记：
> 1. 样本被采集、处理、储存、运输 → **BE**（事件）；
> 2. 样本本身被检查（浓度、纯度、RIN 值、细胞活力） → **BS**（样本发现）；
> 3. 样本被等分、衍生、混合（全血→DNA） → **RELSPEC**（样本关系）；
> 4. 在 DNA 上测出的基因型/变异 → **GF**（基因组发现）。
> 四者用样本标识（`REFID`）串起来；不要把“DNA 浓度”写进 GF，也不要把“EGFR 突变”写进 BS。

---

## 2. 数据结构

| 项目 | 内容 |
|---|---|
| 所属类别 | Findings（发现类） |
| 数据集文件 | `gf.xpt` |
| 数据集 Label | Genomics Findings（基因组学发现；v3.4 源表标题作 “GF - Findings”，正式 Label 用 Genomics Findings） |
| 结构（one record per …） | One record per finding per observation per biospecimen per subject（每个受试者的每个生物样本、每个观测、每个发现一行） |
| Key | `STUDYID, USUBJID, GFTESTCD, GFSPEC, VISITNUM, GFTPTREF, GFTPTNUM` |
| 是否有 `--SEQ` | **有**，即 `GFSEQ`，Num，Req |
| 典型记录量级 | 中等偏大：一个样本的可报告发现通常几十到几百行；全研究可达数千到数万行。原始测序数据不进 XPT |
| 排序 | 建议按 `USUBJID, GFDTC, GFSPEC, GFTESTCD, GFSEQ` |
| 变量前缀 | `GF` |
| 变量数 | **57 个**（v3.4 IG 变量表，全部为 v3.4 新增） |
| 版本声明 | `SDTMIGVER = 3.4`、`SDTMVER = 2.0`（TS 与 define 必须一致） |

**关于 Key 的两点说明（零基础最容易忽略）：**

1. 官方 Key 用的是 `GFSPEC`（样本材料类型），**不是** `GFREFID`（样本标识）。这意味着“结构定义”只要求到“材料类型 + 测试 + 访视 + 时间点”这一层；但在真实数据里，同一受试者同一时间点可能有两个 DNA 样本、同一测试下有多个变异，所以**实际唯一性要靠 `GFSEQ` 保证**，并建议把 `GFREFID`、`GFSEQID`、`GFPVRID`、`GFCOPYID` 一起纳入业务唯一性核对。
2. `GFTPTREF` 与 `GFTPTNUM` 是 Key 的一部分，说明 GF 的结构把“相对参考点的计划时间”看作定位记录的重要维度；但基因组检测经常不按访视/时间点采样，这时这几个变量可以为空，**Key 的空值不改变“一行一个发现”的结构**。

**什么进 `gf.xpt`、什么不进：**

- **进**：可报告的基因型、变异、拷贝数、表达、甲基化、编辑结果、微生物组基因组结论；每条记录带样本标识、参考基因组、方法、遗传属性。
- **不进**：原始 reads/比对/VCF 全量（用 `GFXFN` 指向外部文件）；样本处理事件（BE）；样本浓度/纯度（BS）；样本衍生关系（RELSPEC）；微生物分类身份（OI）；常规化验（LB）；药敏（MS）。
- **不要为了“齐全”把检测 panel 里没有检出的所有位点都建成 `NOT DETECTED` 行**：只提交方案/报告定义的可报告发现；确需表达“阴性结论”时，按项目约定提交少量汇总行（见第 4 节第 8 条）。

---

## 3. 变量逐个说明

下面按 v3.4 源表顺序列出 **全部 57 个变量**，`Perm` 变量一个不省。为便于阅读分成六组，**组内顺序与 `v34_GF.txt` 完全一致**。

> **关于“新增变量”的小结**：GF 是 v3.4 全新引入的域，v3.3 没有 GF，因此这 57 个变量**整体都是 v3.4 新增**，不再单独标“新增变量”；与旧 PGx 指南 provisional PF 域的对应关系见第 8 节。

### 3.1 标识类（Identifier，11 个）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| STUDYID | Study Identifier | Char | Identifier | Req | 研究编号 | 全研究统一的研究标识，必须与 DM 及其他所有域一致；define 中的 Study OID 以它为依据 |
| DOMAIN | Domain Abbreviation | Char | Identifier | Req | 固定值 `GF` | 本域缩写；即使按项目拆成多个物理文件，也仍填 `GF` |
| USUBJID | Unique Subject Identifier | Char | Identifier | Req | 全研究唯一 | 必须是 DM 中存在的受试者；即使检测对象是非宿主生物，只要样本来自受试者，仍以受试者为记录主体 |
| SPDEVID | Sponsor Device Identifier | Char | Identifier | Perm | 申办方设备标识 | 当基因组发现由某个器械产生或与器械相关时填（如测序仪、芯片扫描仪）；必须与 DI 域的设备标识口径一致，无关联时留空 |
| NHOID | Non-Host Organism Identifier | Char | Identifier | Perm | 指向 OI 的标识 | **非宿主生物标识**：当基因组分析对象是病原体/共生菌/微生物组时填，值必须在 OI 中登记过；分析人类受试者自身基因组时留空 |
| GFSEQ | Sequence Number | Num | Identifier | Req | 正整数 | 域内序号；同一 `USUBJID` 内唯一，是记录唯一性的最后保障；建议按 `GFDTC → GFSPEC → GFTESTCD` 排序后连续编号 |
| GFGRPID | Group ID | Char | Identifier | Perm | 自由文本/编号 | 把同一组相关记录串起来，例如一次 NGS panel 检出的全部变异、一次全基因组测序的全部发现 |
| GFREFID | Reference ID | Char | Identifier | Exp | 样本标识 | **本域最重要的关联键**：装的是“这个结果来自哪个样本”，应与 BS 的 `BSREFID`、BE 的 `REFID`、RELSPEC 的 `REFID` 使用同一套编号；Exp 表示基因组结果必须可追溯到样本 |
| GFSPID | Sponsor-Defined Identifier | Char | Identifier | Perm | 申办方自定义 | 实验室 accession 号、报告行号、panel 内探针/位点编号等；用于回溯实验室原始报告 |
| GFLNKID | Link ID | Char | Identifier | Perm | 自由文本 | 链接 ID：把本条记录与另一个域中的某条记录配对（如某条变异结果对应某条 BS 样本表征记录）；与 RELREC 配合使用 |
| GFLNKGRP | Link Group ID | Char | Identifier | Perm | 自由文本 | 链接组 ID：一对多或多对多时，把一组记录编到同一个组号，表达“这一组记录互相关联” |

### 3.2 主题、同义与分组（Topic / Synonym / Grouping，5 个）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| GFTESTCD | Short Name of Genomic Measurement | Char | Topic | Req | C181178 | 基因组检测的**短名**（≤8 字符），如基因型、变异、拷贝数、甲基化等“测的是什么类型”；**不是基因名**，基因名放 `GFSYM`。必须取自 CT codelist C181178 |
| GFTEST | Name of Genomic Measurement | Char | Synonym Qualifier | Req | C181179 | `GFTESTCD` 对应的可读名称，二者必须一一对应；同样取自 CT，不要自造长名 |
| GFTSTDTL | Measurement, Test, or Examination Detail | Char | Variable Qualifier | Perm | C181180 | 检测**细节**：当同一个 `GFTESTCD` 需要再区分“测的是哪个层面/哪种细节”时使用；不要把基因名、变异名、染色体位置塞进来（它们各有专属变量） |
| GFCAT | Category for Genomic Finding | Char | Grouping Qualifier | Perm | 申办方定义 | 基因组发现的**大类**，如 `PHARMACOGENOMICS`、`SOMATIC MUTATION`、`GERMLINE MUTATION`、`EPIGENETICS`、`MICROBIOME`；用于分组、拆文件和统计汇总，建议与 TS 中声明的类别一致 |
| GFSCAT | Subcategory for Genomic Finding | Char | Grouping Qualifier | Perm | 申办方定义 | 大类下的**子类**，如 `SNV`、`INDEL`、`CNV`、`FUSION`、`GERMLINE`、`SOMATIC`；注意不要与 `GFINHERT` 表达同一信息，`GFINHERT` 是 CT 控制的遗传属性，`GFSCAT` 是项目分组 |

### 3.3 结果类（Result，9 个）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| GFORRES | Result or Finding in Original Units | Char | Result Qualifier | Exp | 原始结果（字符） | 按检测报告**原样**填写，如 `*1/*2`、`c.2573T>G (p.L858R)`、`8`、`NOT DETECTED`；不做单位换算、不做命名统一 |
| GFORRESU | Original Units | Char | Variable Qualifier | Perm | C71620（UNIT） | `GFORRES` 的原单位，如 `copies`、`%`、`log2 ratio`；基因型/定性结果没有单位，留空 |
| GFORREF | Reference Result in Original Units | Char | Variable Qualifier | Perm | 字符 | 原单位下的**参考结果**：检测报告给出对照/参考样本结果时填（如参考等位基因、野生型对照值、参考样本的定量值）；与 `GFSTREFC`/`GFSTREFN` 配套 |
| GFSTRESC | Result or Finding in Standard Format | Char | Result Qualifier | Exp | 标准化字符结果 | **必须有值**：把 `GFORRES` 统一写法后的字符结果（大小写、命名、换算后的数值形式）。基因组结果即使不能转成数值，也必须在这里给出标准化字符值 |
| GFSTRESN | Numeric Result/Finding in Standard Units | Num | Result Qualifier | Perm | 数值 | 仅当 `GFSTRESC` 是**纯数值**时填（拷贝数、表达量、甲基化百分比、载量）；`A/G`、`NOT DETECTED` 这类字符结果不填。**GF 里它是 Perm 而不是 Exp**，因为大量基因组结果天然是字符型 |
| GFSTRESU | Standard Units | Char | Variable Qualifier | Perm | C71620（UNIT） | `GFSTRESC`/`GFSTRESN` 的标准单位；与标准值匹配，无单位时留空 |
| GFSTREFC | Reference Result in Standard Format | Char | Variable Qualifier | Perm | 字符 | 标准格式下的参考结果：由 `GFORREF` 标准化而来，或来自参考基因组/对照样本的结论；用于“结果 vs 参考”的对照展示 |
| GFSTREFN | Numeric Reference Result in Std Units | Num | Variable Qualifier | Perm | 数值 | 标准单位下的**数值**参考结果；只有参考结果本身是数值时才填（如参考样本拷贝数 = 2） |
| GFRESCAT | Result Category | Char | Variable Qualifier | Perm | 项目定义 | 给结果再归一个类，如 `WILD TYPE`/`MUTANT`、`POSITIVE`/`NEGATIVE`、`PATHOGENIC`/`BENIGN`/`VUS`（若项目采用）；取值由项目定义并在 define 说明，**不要与 `GFINHERT` 混用** |

### 3.4 基因组学变异注释（Genomic Annotation，10 个）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| GFINHERT | Inheritability | Char | Variable Qualifier | Perm | C181177 | **遗传属性**：区分 `GERMLINE`（胚系，来自生殖细胞、可遗传）与 `SOMATIC`（体细胞，肿瘤/组织获得性）等；直接决定结果怎么解释、怎么分层统计。具体允许值以 C181177 为准 |
| GFGENREF | Genome Reference | Char | Variable Qualifier | Perm | 自由文本 | **参考基因组/参考序列版本**：人类常用 `GRCh38`、`GRCh37/hg19`；微生物用参考株/参考基因组名（如 `E. coli K-12 MG1655`）。全研究同一物种必须统一，否则坐标不可解释；版本名要在 define 中声明 |
| GFCHROM | Chromosome Identifier | Char | Variable Qualifier | Perm | 自由文本 | 染色体标识，如 `1`、`7`、`X`、`Y`、`MT`；微生物无染色体概念时可留空或用项目约定的 contig 名 |
| GFSYM | Genomic Symbol | Char | Variable Qualifier | Perm | 自由文本 | **基因/转录本/区域的符号**：人类建议使用 HGNC 批准符号（`EGFR`、`BRCA1`、`CYP2D6`），不要写蛋白名、俗称或大小写混用 |
| GFSYMTYP | Genomic Symbol Type | Char | Variable Qualifier | Perm | C181176 | 说明 `GFSYM` 是哪一类符号（基因、蛋白、区域、转录本等）；取值见 C181176，不要自造类型 |
| GFGENLOC | Genetic Location | Char | Variable Qualifier | Perm | 自由文本 | **遗传位置**：如细胞遗传带 `7p11.2`、基因组坐标 `17:41197777`、`chr7:55191822`；写法全研究统一（带 vs 坐标），坐标系在 define 说明 |
| GFGENSR | Genetic Sub-Region | Char | Variable Qualifier | Perm | 自由文本 | **遗传亚区**：比 `GFGENLOC` 更细的结构位置，如 `exon 21`、`promoter`、`5' UTR`、`intron 3`；常用于说明变异落在哪个功能区 |
| GFSEQID | Sequence Identifier | Char | Variable Qualifier | Perm | 自由文本 | **序列标识**：变异描述所依据的那条参考序列的 ID，如转录本 `NM_005228.5`、参考 contig 名、测序序列编号；它回答“你说的是哪条序列上的位置” |
| GFPVRID | Published Variant Identifier | Char | Variable Qualifier | Perm | 自由文本 | **已发表变异标识**：公共数据库编号，如 dbSNP 的 `rs1234567`、ClinVar 的 `VCV000012345`、COSMIC 的 `COSM6223`；数据库名称/版本必须在 define 的外部 codelist 中声明 |
| GFCOPYID | Copy Identifier | Char | Variable Qualifier | Perm | 自由文本 | **拷贝标识**：当同一基因/区域存在多个拷贝时区分是哪一份（等位基因 1/2、基因重复、多拷贝质粒）；单拷贝场景留空 |

### 3.5 记录限定与检测信息（Record Qualifier，12 个）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| GFSTAT | Completion Status | Char | Record Qualifier | Perm | C66789（ND）：`NOT DONE` 或空 | 表示这次基因组检测**没做**。注意：`NOT DETECTED`（未检出）是**结果**，不是 `NOT DONE`；有结果时 `GFSTAT` 必须为空 |
| GFREASND | Reason Test Not Done | Char | Record Qualifier | Perm | 自由文本 | 与 `GFSTAT = NOT DONE` 配套，如 `SPECIMEN QNS`、`DNA QUALITY INSUFFICIENT`、`SUBJECT WITHDREW`；没有 NOT DONE 时不要单独填 |
| GFXFN | External File Path | Char | Record Qualifier | Perm | 文件路径 | 指向无法放进 XPT 的外部文件（VCF/BAM/FASTQ/报告 PDF）；define 要说明路径规则、文件清单与命名约定 |
| GFNAM | Laboratory/Vendor Name | Char | Record Qualifier | Perm | 实验室/供应商名 | 执行检测的实验室或测序服务商；跨实验室汇总时用于识别批次差异 |
| GFSPEC | Specimen Material Type | Char | Record Qualifier | Perm | C111114 | **实际用于基因组检测的材料类型**，如 `DNA`、`RNA`、`PLASMA`、`TISSUE`、`STOOL`、`SALIVA`、`FFPE`；它不是采集部位（那是 BS 的 `BSANTREG`），也不是样本关系 |
| GFMETHOD | Method of Test or Examination | Char | Record Qualifier | Exp | C85492（METHOD） | **湿实验/平台层面**的方法，如 `PCR`、`NGS`、`WGS`、`WES`、`SANGER SEQUENCING`、`FISH`、`MICROARRAY`、`PYROSEQUENCING`；建议每个有结果的记录都填 |
| GFRUNID | Run ID | Char | Record Qualifier | Perm | 自由文本 | 测序 run/芯片批次标识；用于追溯批次效应、重跑与质控，同一批样本共用一个 `GFRUNID` |
| GFANMETH | Analysis Method | Char | Record Qualifier | Perm | C181181 | **生物信息学/统计分析层面**的方法，如 `GATK`、`MUTECT2`、`BWA-MEM`、`STAR`、`MLST`、`ALLELE CALLING`；与 `GFMETHOD` 分工：一个偏“怎么测”，一个偏“怎么算” |
| GFBLFL | Baseline Flag | Char | Record Qualifier | Perm | C66742（NY）：`Y` 或空 | 同一受试者同一测试在基线时点标 `Y`；保留是为辅助，正式基线以 ADaM 为准 |
| GFDRVFL | Derived Flag | Char | Record Qualifier | Perm | C66742（NY）：`Y` 或空 | `Y` 表示该结果是申办方**派生/计算**出来的（如重复均值、重新注释的致病性判定）；实验室自己报告的衍生结果不算 derived |
| GFLLOQ | Lower Limit of Quantitation | Num | Variable Qualifier | Perm | 数值 | **定量下限**：定量型基因组检测（拷贝数、表达量、甲基化比例、病原载量）能可靠定量的最低值；低于此值按项目规则报告为 `<LLOQ` 或等价表达 |
| GFREPNUM | Repetition Number | Num | Record Qualifier | Perm | 正整数 | **重复序号**：同一测试在同一时间点做了多次重复/复孔时用 1、2、3… 区分；不同样本、不同时间点不要用重复号来区分 |

### 3.6 时间类（Timing，10 个）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| VISITNUM | Visit Number | Num | Timing | Exp | 访视编号 | 与 SV/TA 中的访视定义一致；基因组检测常不按访视采样，此时可不填或填计划访视 |
| VISIT | Visit Name | Char | Timing | Perm | 访视名称 | 方案定义的访视名，与 `VISITNUM` 配对 |
| VISITDY | Planned Study Day of Visit | Num | Timing | Perm | 计划研究日 | 以 `RFSTDTC` 为基准的计划访视日；与实际采集日 `GFDY` 不是一回事 |
| GFDTC | Date/Time of Specimen Collection | Char | Timing | Exp | ISO 8601 datetime or interval | **样本采集**日期/时间；注意不是测序日期、不是分析日期、不是报告日期；允许部分日期（如 `2024-03`），但精度要全研究一致 |
| GFDY | Study Day of Specimen Collection | Num | Timing | Perm | 整数，无 0 | 采集日相对 `DM.RFSTDTC` 的研究日；采集日 = `RFSTDTC` 时为 1，之前为负；`RFSTDTC` 缺失时留空 |
| GFTPT | Planned Time Point Name | Char | Timing | Perm | 自由文本 | 计划时间点名称，如 `PRE-DOSE`、`CYCLE 2 DAY 1`、`DAY 29`；用于计划采样的确切时点 |
| GFTPTNUM | Planned Time Point Number | Num | Timing | Perm | 整数 | `GFTPT` 的数值版本，用于排序；二者一一对应 |
| GFELTM | Planned Elapsed Time from Time Point Ref | Char | Timing | Perm | ISO 8601 duration | 相对固定参考点的计划经过时间，如 `-PT15M`、`P28D`、`PT8H` |
| GFTPTREF | Time Point Reference | Char | Timing | Perm | 自由文本 | 固定参考点名称，如 `DOSING`、`CYCLE START`、`SURGERY`；当参考点是具体事件时，配合 `GFRFTDTC` |
| GFRFTDTC | Date/Time of Reference Time Point | Char | Timing | Perm | ISO 8601 datetime or interval | `GFTPTREF` 所指参考点的日期/时间，如给药时间、手术时间、周期开始时间 |

### 3.7 易混变量补充说明

- **`GFTESTCD` vs `GFSYM`**：前者是“测的是什么类型”（基因型/变异/拷贝数），后者是“测的是哪个基因”。把 `EGFR` 填进 `GFTESTCD`、把 `VARIANT` 填进 `GFSYM` 是最常见的对调错误。
- **`GFTESTCD` vs `GFTSTDTL`**：`GFTESTCD` 决定“测试类别”，`GFTSTDTL` 只做同类测试内部的细节细分；能用 `GFSYM`/`GFPVRID`/`GFGENSR` 表达的，不要塞进 `GFTSTDTL`。
- **`GFORRES` vs `GFSTRESC` vs `GFSTRESN`**：原值 / 标准字符 / 标准数值。基因组结果大多是字符（`A/G`、`*1/*2`、`NOT DETECTED`），所以 `GFSTRESN` 经常为空，这与 LB 的“数值型为主”不同；但 `GFSTRESC` 是 Exp，**不能不填**。
- **`GFORRESU` vs `GFSTRESU`**：原单位 vs 标准单位，都是 Perm。基因组数据很多没有单位，空值是正常的；一旦有单位（`copies`、`%`），两边都要自洽。
- **`GFORREF`/`GFSTREFC`/`GFSTREFN`**：三者是“参考结果”的原值、标准字符、标准数值。它们描述的是**参考样本/参考等位基因/参考基因组给出的结果**，不是“参考范围”，也不是“临床意义”。
- **`GFGENREF` vs `GFSEQID`**：前者是“参考基因组版本/参考序列集合”（GRCh38），后者是“具体那条序列的编号”（NM_005228.5）。先有版本，再谈序列，再谈坐标。
- **`GFSPEC` vs `BS` 的 `BSSPEC`**：含义相近（都是材料/样本类型），但 GF 的 `GFSPEC` 描述“用于基因组检测的材料”，BS 的 `BSSPEC` 描述“被表征的样本类型”；两者可以相同，也可以用 `GFREFID` 关联到更细的样本记录。
- **`GFMETHOD` vs `GFANMETH`**：`GFMETHOD` 是湿实验/平台方法（NGS、FISH），`GFANMETH` 是数据分析方法（MUTECT2、GATK）。把 `GATK` 填进 `GFMETHOD` 是典型错误。
- **`GFSTAT` vs `GFRESCAT`**：`GFSTAT = NOT DONE` 表示“没做”；`GFRESCAT = NEGATIVE` 或 `GFORRES = NOT DETECTED` 表示“做了但没检出”。二者语义完全相反。
- **`GFINHERT` vs `GFSCAT`**：`GFINHERT` 是 CT 控制的遗传属性（GERMLINE/SOMATIC），`GFSCAT` 是项目自定义子类。不要用 `GFSCAT` 替代 `GFINHERT`，否则跨研究无法比较。

> **零基础提示：为什么 GF 的结果大多是字符，却还要求 `GFSTRESC` 必须有值？**
> 因为 SDTM 的 Findings 域都遵循“原值 → 标准字符 → 标准数值”的通用模式，审阅者需要一个**统一写法**的结果层来跨实验室比较。例如两个实验室分别报告 `c.2573T>G` 和 `p.L858R`，`GFORRES` 保留各自原文，但 `GFSTRESC` 要统一成项目约定的写法（如都写成 `c.2573T>G (p.L858R)`）。所以 `GFSTRESC` 是 Exp，`GFSTRESN` 只在结果是纯数值时才填。

---

## 4. 关键派生规则

1. **建行粒度**：一个受试者（或非宿主生物）× 一个生物样本（`GFREFID`）× 一个采集时点（`GFDTC`）× 一个可报告发现（`GFTESTCD` + 具体变异/基因型/位点）= 一行。一次 panel 检出 5 个变异就是 5 行；同一变异在两个样本各检出一次就是 2 行。**原始 reads/完整 VCF 不建行**。
2. **先定“测什么类型”，再定“测的是哪个对象”**：先用 CT 确定 `GFTESTCD`/`GFTEST`（基因型、变异、拷贝数、甲基化……），再用 `GFSYM`/`GFCHROM`/`GFGENLOC`/`GFGENSR`/`GFPVRID` 定位对象；`GFTSTDTL` 只放同类测试的细节细分，不承担基因名/变异名。
3. **结果三件套**：`GFORRES` 原样录入；`GFSTRESC` 做写法统一（必须非空）；`GFSTRESN` 仅在标准结果是纯数值时填。例：拷贝数原值 `8`、单位 `copies` → `GFORRES = 8`、`GFORRESU = copies`、`GFSTRESC = 8`、`GFSTRESN = 8`、`GFSTRESU = copies`；基因型 `*1/*2` → `GFORRES`/`GFSTRESC` 都是 `*1/*2`，`GFSTRESN` 留空。
4. **基因/变异标识链**：`GFSYM`（HGNC 符号）→ `GFSYMTYP`（符号类型）→ `GFCHROM`（染色体）→ `GFGENLOC`（位置）→ `GFGENSR`（亚区）→ `GFSEQID`（参考序列）→ `GFPVRID`（公开变异号）→ `GFCOPYID`（拷贝）。变异描述建议用 HGVS 命名法（`c.2573T>G`、`p.L858R`），并保证“参考序列 + 坐标 + 等位基因”三者自洽。
5. **参考基因组必须统一**：`GFGENREF` 在同一物种内只能有一个主版本（如人类全部 `GRCh38`）；不同版本混用会让 `GFGENLOC` 的坐标无法解释。若研究中途换版本，必须在 define/cSDRG 中说明，并考虑同时给出新旧坐标。
6. **参考结果与参考范围要分清**：`GFORREF`/`GFSTREFC`/`GFSTREFN` 装的是**参考样本/参考等位基因的结果**；基因组学通常没有 LB 那种“正常参考范围”，不要硬造 `GFORNRLO/HI`（v3.4 IG 的 57 个变量里也没有它们）。
7. **检测方法链**：`GFMETHOD`（湿实验，Exp）→ `GFNAM`（哪家实验室）→ `GFRUNID`（哪个 run/批次）→ `GFANMETH`（哪套分析流程）。四个变量一起回答“结果可不可信、可不可复现”。
8. **缺失与“未做”**：样本不足、DNA 质量不合格、受试者退出导致没做 → 建一条 `GFSTAT = NOT DONE` 的记录，`GFREASND` 写原因，结果类变量全空；**做了但没检出** → 正常建记录，`GFORRES = NOT DETECTED`（或项目约定的阴性表达），`GFSTAT` 为空。两者绝不能混。
9. **`GFSTAT` 与结果互斥**：有 `GFORRES`/`GFSTRESC` 时，`GFSTAT` 必须为空；`GFSTAT = NOT DONE` 时不得有结果。`GFREASND` 只能与 `NOT DONE` 同时出现。
10. **样本关联键**：`GFREFID` 必须能在样本体系里找到对应记录——与 BS 的 `BSREFID`、BE 的 `REFID`、RELSPEC 的 `REFID` 使用同一套编号规则；`GFSPEC` 说明材料类型；若分析对象是非宿主生物，还要填 `NHOID` 且该值在 OI 中存在。缺少这些键，基因组结果就是“孤儿数据”。
11. **遗传属性判定**：`GFINHERT` 应根据样本来源与实验设计判定——外周血/唾液等生殖系来源、且未见肿瘤特异性证据 → `GERMLINE`；肿瘤组织、且与配对正常样本比较后确认 → `SOMATIC`；没有配对样本时不要武断推断，可按项目规则留空或使用 CT 中的未知类值。判定依据建议写入 define 或 SUPPGF。
12. **`GFRESCAT` 的归类**：可按项目需要把结果分为 `WILD TYPE`/`MUTANT`、`POSITIVE`/`NEGATIVE` 或致病性等级（`PATHOGENIC`/`BENIGN`/`VUS`）。一旦采用，全研究必须用同一套词表，并在 define 的 codelist 中声明；**不要**用它表达“临床意义是/否”，那是另一个概念。
13. **`GFBLFL`/`GFDRVFL`**：`GFBLFL = Y` 用于同一受试者同一测试的基线记录，每个测试宜只有一条；`GFDRVFL = Y` 仅用于申办方额外派生的记录（如重复均值、重新注释），实验室自己报告的衍生结果不算 derived。正式基线以 ADaM 为准。
14. **时间变量**：`GFDTC` 是**样本采集**时间，不是测序/分析/报告时间；`GFDY` 相对 `RFSTDTC` 计算、无 0。测序日期、分析日期、报告日期在 57 个 IG 变量里没有位置，需要时放 SUPPGF（`QNAM` 自定义）并在 define 说明，**不要**挪用 `GFDTC`。
15. **重复与多值**：同一测试在同一时间点做了技术重复 → 用 `GFREPNUM` 区分；同一测试下多个不同变异 → 建多行（不同 `GFSYM`/`GFPVRID`/`GFGENLOC`），不要用多列或一格里塞多个值。`GFGRPID` 可把同一次检测的多行串起来。
16. **外部文件**：原始测序数据、比对文件、完整变异列表放外部文件，用 `GFXFN` 指向；`gf.xpt` 中只保留可报告发现。define 要列出文件清单、路径规则、生成工具与版本。
17. **不要与 LB/BS 重复提交**：同一个结果只在一个域出现。基因检测的“DNA 浓度/纯度”进 BS；基因检测的“突变结论”进 GF；不要把 GF 的变异结论再复制一份到 LB，也不要把 BS 的样本质量指标放进 GF。

---

## 5. 与其他域的关系

- **与 [[DM_人口学]]**：`USUBJID` 必须在 DM 中存在；`GFDY` 依赖 `DM.RFSTDTC`；DM 的 `SEX`、`AGE`、`RACE`、`ARMCD` 常用于基因组结果的亚组分析（如按性别分析 X 染色体变异）。DM 中也可有基因组相关的人口学/种族信息，但**变异结果只在 GF**。
- **与 [[LB_实验室检查]]**：LB 是常规实验室化验，GF 是基因组学发现；两者结构相似（都有“原值/标准值/数值”三件套、都有 `--SPEC`/`--METHOD`），但**变量体系与用途不同**：GF 多了基因/变异/参考基因组/遗传属性等注释变量，也没有参考范围类变量。不要把基因检测结果写进 LB，也不要把血常规写进 GF。两者可以通过 `USUBJID` + `GFDTC`/`LBDTC` 在同一时间轴上对齐。
- **与 [[BS_生物样本发现]]**：BS 记录样本本身的表征（浓度、纯度、RIN、细胞活力、体积等），GF 记录在样本上测出的基因组结果。典型链路：BS 记录“DNA 浓度 50 ng/µL、A260/280 = 1.8”，GF 记录“该 DNA 检出 EGFR L858R”。用 `GFREFID` ↔ `BSREFID` 关联。**BS 笔记可能尚未创建，链接先保留，后续会补。**
- **与 [[BE_生物样本事件]]**：BE 记录样本的采集、处理、储存、运输、销毁等**事件**；GF 不记录这些事件。样本“什么时候采、怎么处理”在 BE，“测出什么”在 GF；用样本标识（BE 的 `REFID`）与 `GFREFID` 对齐。**BE 笔记可能尚未创建，链接先保留，后续会补。**
- **与 [[RELSPEC_相关样本_v3.4]]**：RELSPEC 记录样本与样本的衍生/等分/混合关系（全血 → DNA、parent → aliquots）；GF 记录 DNA 上的基因组发现。两者通过 `REFID` 串联：先用 RELSPEC 找到“这个 DNA 来自哪个全血”，再用 `GFREFID` 找到“这个 DNA 上测出了什么”。GF 本身**不表达**样本家谱。
- **与 [[SUPP_补充限定]]（SUPPGF）**：GF 的 57 个变量装不下的非标信息放 SUPPGF，例如测序日期、分析日期、报告日期、临床意义判断、变异等位基因频率（VAF）、测序深度、质控备注、致病性证据等级。`QNAM` 用项目约定并在 define 声明；**不要**擅自给 `gf.xpt` 加列。
- **与 [[RELREC_记录关系]]**：当需要表达“某条 GF 记录与某条 AE/CM/LB/BS 记录相关”，而 `GFLNKID`/`GFLNKGRP` 或 `GFREFID` 不足以表达时，用 RELREC 建立记录级关系；样本级关系优先用 RELSPEC。
- **与 [[OI_非宿主生物标识]]**：分析病原体/微生物组基因组时，`NHOID` 指向 OI 中登记的分类学身份；OI 回答“这是什么生物”，GF 回答“它的基因组有什么发现”。OI 没有 `USUBJID`，两者通过 GF 的 `USUBJID` + `NHOID` 建立联系。
- **与 [[PB_药物基因组生物标志物标识]]**：PB 是药物基因组生物标志物的“标识/字典”（标志物是什么、对应哪个基因/变异），GF 是“检测结果”。PB 来自 SDTMIG-PGx 体系；GF 引用其概念但不复制其标识记录。
- **与 [[IS_免疫原性样本评估]]**：IS 记录宿主对生物/药物的免疫反应，GF 记录基因组层面的发现；两者都可能与生物样本相关，但回答的问题不同，不要混用。
- **与 [[MB_微生物学样本]] / [[MS_微生物药敏]]**：MB/MS 记录培养、鉴定、药敏；GF 可记录对同一病原体的基因组分析（如耐药基因、序列分型），用 `NHOID` 关联，但**不重复**培养/药敏结论。
- **与 [[MI_显微镜发现]]**：MI 是形态学/病理学发现，GF 是分子层面发现；同一肿瘤样本可能同时有 MI 和 GF 记录，用样本标识关联即可。

---

## 6. 完整示例记录

下面演示受试者 `ABC-001-001`（`RFSTDTC = 2024-03-01`）的 6 条基因组学发现。`STUDYID = ABC-001`、`DOMAIN = GF`、`USUBJID = ABC-001-001` 在两张表中相同，不再重复。示例中的 `GFTESTCD`/`GFTEST` 仅为教学演示，实际项目必须使用 CDISC CT codelist C181178/C181179 的 Submission Value。

**表 A：测试、结果与样本**

| 行 | GFSEQ | GFTESTCD | GFTEST | GFCAT | GFORRES | GFORRESU | GFSTRESC | GFSTRESN | GFSTRESU | GFINHERT | GFREFID | GFSPEC | GFDTC | GFDY |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| 1 | 1 | GENOTYPE | Genotype | PHARMACOGENOMICS | *1/*2 | | *1/*2 | | | GERMLINE | BS-001-001-B01 | DNA | 2024-03-01 | 1 |
| 2 | 2 | VARIANT | Variant | SOMATIC MUTATION | c.2573T>G (p.L858R) | | c.2573T>G (p.L858R) | | | SOMATIC | BS-001-001-T01 | TISSUE | 2024-04-05 | 36 |
| 3 | 3 | COPYNUM | Copy Number | GENOMIC ABERRATION | 8 | copies | 8 | 8 | copies | SOMATIC | BS-001-001-T01 | TISSUE | 2024-04-05 | 36 |
| 4 | 4 | METHYL | Methylation | EPIGENETICS | 12.5 | % | 12.5 | 12.5 | % | SOMATIC | BS-001-001-T01 | TISSUE | 2024-04-05 | 36 |
| 5 | 5 | GENOTYPE | Genotype | MICROBIOME | ST131 | | ST131 | | | | BS-001-001-S01 | STOOL | 2024-03-01 | 1 |
| 6 | 6 | VARIANT | Variant | GERMLINE MUTATION | NOT DETECTED | | NOT DETECTED | | | GERMLINE | BS-001-001-B01 | DNA | 2024-03-01 | 1 |

**表 B：基因组注释、方法与运行信息**

| 行 | GFGENREF | GFCHROM | GFSYM | GFSYMTYP | GFGENLOC | GFGENSR | GFSEQID | GFPVRID | GFCOPYID | NHOID | GFMETHOD | GFANMETH | GFRUNID | GFSTAT |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| 1 | GRCh38 | 22 | CYP2D6 | GENE | 22q13.2 | | NM_000106.6 | | | | PCR | ALLELE CALLING | RUN-2024-03-01 | |
| 2 | GRCh38 | 7 | EGFR | GENE | 7p11.2 | exon 21 | NM_005228.5 | COSM6223 | | | NGS | MUTECT2 | RUN-2024-04-05 | |
| 3 | GRCh38 | 17 | ERBB2 | GENE | 17q12 | | | | | | FISH | SIGNAL COUNTING | RUN-2024-04-05 | |
| 4 | GRCh38 | 10 | MGMT | GENE | 10q26.3 | promoter | NM_002412.5 | | | | PYROSEQUENCING | METHYLATION CALLING | RUN-2024-04-05 | |
| 5 | E. coli K-12 MG1655 | | | | | | | | | NHO-001 | WGS | MLST | RUN-2024-03-01 | |
| 6 | GRCh38 | 17 | BRCA1 | GENE | 17q21.31 | | NM_007294.4 | | | | NGS | MUTECT2 | RUN-2024-03-01 | |

**这个例子在演示什么：**

- 行 1：药物基因组学基因型，`GFTESTCD = GENOTYPE` 表示“测的是基因型”这一类型，`GFSYM = CYP2D6` 才是基因；`GFINHERT = GERMLINE`；结果 `*1/*2` 是字符，所以 `GFSTRESN` 为空，但 `GFSTRESC` 必须有值。
- 行 2：肿瘤组织体细胞变异，用 HGVS 命名；`GFINHERT = SOMATIC`；`GFPVRID = COSM6223` 指向 COSMIC 编号；`GFGENSR = exon 21` 说明落在哪个功能区；`GFANMETH = MUTECT2` 与 `GFMETHOD = NGS` 分工明确。
- 行 3：拷贝数，是真正的数值结果，所以 `GFSTRESN = 8` 且 `GFSTRESU = copies`；同时给出 `GFORRESU = copies`，原值与标准值一致。
- 行 4：甲基化百分比，同样是数值型，`GFSTRESN = 12.5`；`GFGENSR = promoter` 说明测的是启动子区。
- 行 5：微生物组/非宿主生物，`NHOID = NHO-001` 指向 OI；`GFGENREF` 不是人类版本而是参考菌株 `E. coli K-12 MG1655`，说明 `GFGENREF` 必须与分析对象匹配；`GFINHERT` 留空（对细菌无意义）。
- 行 6：**做了但未检出**，`GFORRES = GFSTRESC = NOT DETECTED`，`GFSTAT` 为空。这与 `GFSTAT = NOT DONE` 完全不同——后者表示“根本没做”。
- 六行都没有填 `GFSTREFC`/`GFSTREFN`，因为本例没有参考样本结果；若检测报告给出对照样本的定量值，应补在参考结果变量中。

**“没做”的记录怎么写：**

如果该受试者第 3 周期肿瘤组织 DNA 质量不合格、无法做 NGS，可建一条：`GFTESTCD = VARIANT`、`GFTEST = Variant`、`GFSPEC = TISSUE`、`GFSTAT = NOT DONE`、`GFREASND = DNA QUALITY INSUFFICIENT`，`GFORRES`/`GFSTRESC`/`GFSTRESN`/`GFINHERT`/`GFGENREF` 等全部留空，`GFDTC = 2024-05-10`、`GFDY = 71`（以 `RFSTDTC = 2024-03-01` 计）。这样审阅者能区分“样本没测”和“测了没有变异”。

---

## 7. 常见错误与 Pinnacle 21 常报问题

1. **`GFTESTCD` 不在 C181178 / `GFTEST` 不在 C181179**：自造短名（如 `EGFRMUT`、`GENE1`），或把基因名当测试代码。P21 常见提示大意是“值不在 codelist GFTESTCD 中”。应改为标准测试类型（基因型/变异/拷贝数等），基因信息放 `GFSYM`。
2. **`GFTESTCD` 与 `GFTEST` 不匹配**：如 `VARIANT` 配 `Copy Number`。二者必须一一对应，且都取自 CT。
3. **把原始测序数据展开成行**：把 VCF 里几百万人变异逐条写进 `gf.xpt`，导致数据集爆炸。应按方案/报告只提交可报告发现，原始文件用 `GFXFN` 指向。
4. **`GFREFID` 为空或与样本体系对不上**：结果无法追溯到样本，也无法与 BS/BE/RELSPEC 关联。`GFREFID` 是 Exp，必须填，且编号规则要与样本域一致。
5. **`GFSPEC` 填错层级**：把采集部位（`LEFT LUNG`）或样本状态（`HEMOLYZED`）填进 `GFSPEC`。它只装**材料类型**（`DNA`/`RNA`/`TISSUE`/`STOOL` 等，C111114）。
6. **`GFGENREF` 缺失或全研究混用版本**：一半 `GRCh37`、一半 `GRCh38`，导致坐标无法比对。同一物种必须统一主版本，并在 define 声明。
7. **把 `GFMETHOD` 和 `GFANMETH` 混用**：把 `GATK`/`MUTECT2` 填进 `GFMETHOD`，或把 `NGS` 填进 `GFANMETH`。前者是湿实验方法（C85492），后者是分析方法（C181181）。
8. **把 `NOT DETECTED` 当成 `GFSTAT = NOT DONE`**：把阴性结果写成“未做”，或反之。`NOT DETECTED` 是结果，`NOT DONE` 是没做；二者互斥。
9. **`GFORRES` 有值但 `GFSTRESC` 为空**：`GFSTRESC` 是 Exp，必须有值；常见于“只做了原样搬运”。
10. **`GFSTRESN` 填了字符结果**：把 `A/G`、`*1/*2`、`NOT DETECTED` 塞进 Num 变量。只有纯数值标准结果才填 `GFSTRESN`。
11. **`GFINHERT` 判错**：没有配对正常样本就把肿瘤变异标成 `GERMLINE`，或把胚系变异标成 `SOMATIC`。应基于样本来源和实验设计判定，判定依据写清楚。
12. **`GFDTC` 填成测序/分析/报告日期**：该变量是“样本采集日期”。测序日期、分析日期应放 SUPPGF 或 define 说明，不能挪用 `GFDTC`。
13. **`GFDY` 算成 0 或与 `GFDTC` 不一致**：`GFDTC = RFSTDTC` 时应为 1；P21 常见提示大意是“--DY 不应为 0”或“--DY 计算不一致”。
14. **`GFSEQ` 在受试者内重复**：P21 常见提示大意是“--SEQ 在受试者内不唯一”。`GFSEQ` 是记录唯一性的最后保障。
15. **`USUBJID` 不在 DM 中**：P21 常见提示大意是“USUBJID 不在 DM 中”。所有受试者级域都必须与 DM 对齐。
16. **`NHOID` 用了 OI 中不存在的值**：非宿主生物发现必须能回溯到 OI 的分类学记录，否则审阅者无法判断“这是什么生物”。
17. **把样本质量/处理信息塞进 GF**：DNA 浓度、A260/280、RIN、采集/处理事件应分别进 BS/BE，不要占用 GF 的变量或自造列。
18. **擅自给 `gf.xpt` 加列**：如 `GFCLSIG`、`GFSEV`、`GFVAF`、`GFDEPTH`。v3.4 IG 的 GF 只有 57 个变量，非标信息进 SUPPGF，并在 define 声明。
19. **同一结果在 LB 与 GF 重复提交**：如把“EGFR 突变”同时写进 LB 和 GF。一个结果只应出现在一个域。
20. **`GFBLFL` 在同一测试标了多条 `Y`**：每个受试者每个测试的基线记录宜只有一条；多标会让基线分析歧义。

---

## 8. v3.4 与 v3.3 差异（对照）

**v3.4 基线**：GF（Genomics Findings）是 SDTMIG v3.4（对应 SDTM v2.0）**新增的 Findings 域**，数据集为 `gf.xpt`，结构为 “One record per finding per observation per biospecimen per subject”，Key 为 `STUDYID, USUBJID, GFTESTCD, GFSPEC, VISITNUM, GFTPTREF, GFTPTNUM`，共 **57 个变量**（STUDYID 到 GFRFTDTC），覆盖标识、测试、结果、基因组注释、记录限定与时间六类信息。

| 变化 | v3.3 | v3.4 | 影响 |
|---|---|---|---|
| 域是否存在 | **没有 GF** | **新增 GF**，57 个变量 | 基因组学结果有了正式的 SDTM 落点 |
| 前身/替代 | SDTMIG-PGx 中的 **provisional PF 域** | 由 GF 取代 PF 的定位 | 新项目不再使用 PF；旧 PF 数据需按 GF 变量表重新映射 |
| 数据集与结构 | — | `gf.xpt`；one record per finding per observation per biospecimen per subject | 结构定义首次出现 |
| 关键变量 | — | `GFTESTCD`/`GFTEST`/`GFTSTDTL`、`GFSPEC`、`GFINHERT`、`GFGENREF`、`GFCHROM`、`GFSYM`、`GFGENLOC`、`GFGENSR`、`GFSEQID`、`GFPVRID`、`GFCOPYID`、`GFANMETH`、`GFRUNID`、`GFLLOQ`、`GFXFN` | 基因组学注释能力显著强于 PF |
| 结果模型 | PF 的 provisional 变量 | `GFORRES`/`GFSTRESC`/`GFSTRESN` 三件套；`GFSTRESN` 为 Perm | 承认基因组结果大量为字符型 |
| 与样本域的关系 | 与 BE/BS/RELSPEC 不存在（这些域也新增） | `GFREFID` 与 BS/BE/RELSPEC 的 `REFID` 对接；`NHOID` 对接 OI | 形成“样本事件 → 样本发现 → 样本关系 → 基因组发现”的链路 |
| CT | — | `GFTESTCD` C181178、`GFTEST` C181179、`GFTSTDTL` C181180、`GFINHERT` C181177、`GFSYMTYP` C181176、`GFANMETH` C181181 | 必须使用 v3.4 的 CT 版本，不能沿用 PF 的旧值 |
| 3.3 项目能否使用 | **不能** | 可用 | v3.3 没有 `gf.xpt` 的合法位置；3.3 项目只能沿用当时的 PGx/PF 变通方案并在 define 说明，或整体升级到 v3.4 |

**从 3.3 升级到 3.4 的动作：**

1. **确认版本可用性**：项目是否允许升级到 SDTMIG v3.4（`SDTMIGVER = 3.4`、`SDTMVER = 2.0`）；3.3 锁定项目不能提交 GF，需先完成版本升级评估。
2. **PF → GF 映射**：把旧 PF 数据集按“测试类型 → `GFTESTCD`/`GFTEST`、基因 → `GFSYM`、变异 → `GFPVRID`、结果 → `GFORRES`/`GFSTRESC`/`GFSTRESN`”逐列映射；PF 中有而 GF 没有的变量（以及 GF 没有而项目需要的信息）改放 SUPPGF。
3. **补齐样本键**：为每条 GF 记录补 `GFREFID`，并确保与 BS/BE/RELSPEC 的 `REFID` 一致；非宿主生物补 `NHOID` 并与 OI 对齐。
4. **重做 CT**：`GFTESTCD`/`GFTEST`/`GFTSTDTL`/`GFINHERT`/`GFSYMTYP`/`GFANMETH` 全部改用 v3.4 CT 的 Submission Value；旧 PF 的本地词表不能直接沿用。
5. **补基因组注释**：补 `GFGENREF`（统一参考基因组版本）、`GFCHROM`、`GFGENLOC`、`GFGENSR`、`GFSEQID`、`GFCOPYID`、`GFINHERT`、`GFANMETH`、`GFRUNID`，让结果可复现。
6. **重跑校验**：用支持 v3.4 的 P21 规则集与 define 校验，重点检查 57 个变量是否齐全、CT 是否合法、`GFREFID` 是否可回溯、`GFSTAT` 与结果是否互斥。
7. **同步文档**：更新 define 的 codelist、外部文件清单（`GFXFN`）、参考基因组版本声明，以及 TS 中的版本与类别声明。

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
- [[OI_非宿主生物标识]]
- [[PB_药物基因组生物标志物标识]]
- [[IS_免疫原性样本评估]]
- [[MB_微生物学样本]]
- [[MS_微生物药敏]]
- [[MI_显微镜发现]]
- [[SUPP_补充限定]]
- [[RELREC_记录关系]]
- [[09_DefineXML与Pinnacle21]]
- [[10_版本差异_v3.3与v3.4]]
