---
title: CT_肿瘤与疗效 TU/TR/RS 受控术语库
tags:
  - SDTM
  - SDTMIG34
  - CT
  - TU
  - TR
  - RS
  - 受控术语
  - ONCRSR
  - RECIST
category: 受控术语库
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
related:
  - "[[TU_肿瘤识别]]"
  - "[[TR_肿瘤结果]]"
  - "[[RS_疾病反应与临床分类]]"
  - "[[07_受控术语与编码]]"
  - "[[00_SDTM教程总索引]]"
created: 2026-12-20
updated: 2026-12-20
---

# CT_肿瘤与疗效 TU/TR/RS 受控术语库

> 取值原则 [IG 第 36 页](../../SDTMIG_v3.4.pdf#page=36) · [SDTM CT 2026-03-27 第 1 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=1) · [来源索引](../../SDTMIG_v3.4_来源索引.md) · [三版 CT 逐行对照](../../SDTMIG_v3.4_来源文件/代码表逐行出处.md)
> 未单列版本的补充查表链接以 2026-03-27 为参照。项目示例、译名与换算须按实际来源核对。

> [!summary] 使用说明
> - 本文档是 [[TU_肿瘤识别]]、[[TR_肿瘤结果]]、[[RS_疾病反应与临床分类]] 三大肿瘤与疗效域的配套受控术语（CT）与代码表速查库，避免大体积码表挤占域主文档篇幅。
> - **配套可导入模板**：[TU_TR_RS_CodeLists_IG34.csv](../11_Spec模板库/TU_TR_RS_CodeLists_IG34.csv)（UTF-8 BOM，可直接复制粘贴进 Excel Spec 的 `CodeLists` 页签）。 代码行的 Decode 提供配对长名，长名独立行仅为选摘。导入前按项目所选代码补齐配对名，包括 `PDIND` 对应的 `Progressive Disease Indicator`。
> - **权威版本提醒**：具体项目**必须**以项目锁定的 **CDISC SDTM Controlled Terminology 发布版本**（NCI EVS: `https://www.cdisc.org/standards/terminology/controlled-terminology`）以及配套 **Oncology Codetable / CT Rules for Oncology** 为准。肿瘤学 CT 每季度更新（尤其是 `ONCRSCAT`、`ONCRTSCD`、`ONCRSR`、`TRTESTCD` 与 `CCCAT`）。

返回：[[TU_肿瘤识别]] ｜ [[TR_肿瘤结果]] ｜ [[RS_疾病反应与临床分类]] ｜ 总索引：[[00_SDTM教程总索引]] ｜ 基础：[[07_受控术语与编码]]

---

## 0. 核心 Codelist 总览矩阵（NCI EVS 核实）

| 适用域与变量 | Codelist Name | NCI Code | Extensible | 核心用途说明 |
|---|---|---|---|---|
| `TU.TUTESTCD` | `TUTESTCD` | `C96784` | Yes | 病灶识别、分裂、指示题与复发位置短名 [SDTM CT 2026-03-27 第 1641 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=1641) |
| `TU.TUTEST` | `TUTEST` | `C96783` | Yes | `TUTESTCD` 配对全名（≤40 字符） [SDTM CT 2026-03-27 第 1640 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=1640) |
| `TU.TUSTRESC` | `TUIDRS` | `C123650` | Yes | 病灶分类与相对位置标准结果（注：`C96780` 为相关概念“Tumor and Lesion Identification Result Terminology”） [SDTM CT 2026-03-27 第 1639 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=1639) |
| `TR.TRTESTCD` | `TRTESTCD` | `C96779` | Yes | 病灶直径、面积、体积、状态等测量/评估项短名 [SDTM CT 2026-03-27 第 1616 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=1616) |
| `TR.TRTEST` | `TRTEST` | `C96778` | Yes | `TRTESTCD` 配对全名（≤40 字符） [SDTM CT 2026-03-27 第 1614 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=1614) |
| `TR.TRSTRESC` | `TRPROPRS` | `C124309` | Yes | 定性肿瘤状态/属性标准结果 [SDTM CT 2026-03-27 第 1613 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=1613) |
| `RS.RSCAT`（肿瘤） | `ONCRSCAT` | `C124298` | Yes | 肿瘤疗效评价标准（RECIST 1.1、iRECIST、Lugano 等） [SDTM CT 2026-03-27 第 1194 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=1194) |
| `RS.RSCAT`（临床分类） | `CCCAT` | `C118971` | Yes | 临床分类工具名（ECOG、NYHA、Child-Pugh、GCS 等；`C118970` 为父概念集） [SDTM CT 2026-03-27 第 228 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=228) |
| `RS.RSTESTCD`（肿瘤） | `ONCRTSCD` | `C96782` | Yes | 肿瘤应答评估项短名（`OVRLRESP`、`TRGRESP` 等） [SDTM CT 2026-03-27 第 1201 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=1201) |
| `RS.RSTEST`（肿瘤） | `ONCRTS` | `C96781` | Yes | `ONCRTSCD` 配对全名（≤40 字符） [SDTM CT 2026-03-27 第 1200 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=1200) |
| `RS.RSSTRESC`（肿瘤） | `ONCRSR` | `C96785` | Yes | 肿瘤应答标准结果（`CR`/`PR`/`SD`/`PD`/`NE` 等） [SDTM CT 2026-03-27 第 1198 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=1198) |
| `RS.RSMETHOD` | `QRSMTHOD` | `C158113` | Yes | **v3.4 新增** `RSMETHOD` 绑定的 QRS 方法代码表 [SDTM CT 2026-03-27 第 1388 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=1388) |
| `TU/TR/RS.--EVALID` | `MEDEVAL` | `C96777` | Yes | 医学评估人唯一标识（`RADIOLOGIST 1/2`、`ADJUDICATOR` 等） [SDTM CT 2026-03-27 第 1021 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=1021) |
| `TU/TR/RS.--EVAL` | `EVAL` | `C78735` | Yes | 评估者角色（`INVESTIGATOR`、`INDEPENDENT ASSESSOR` 等） [SDTM CT 2026-03-27 第 572 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=572) |
| `TU/TR.--METHOD` | `METHOD` | `C85492` | Yes | 影像/检查方法（`CT SCAN`、`MRI`、`PET SCAN` 等） [SDTM CT 2026-03-27 第 1026 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=1026) |

> [!tip] 跨术语一致原则：为什么 `ONCRSR` 只有 `RESPONSE` 没有 `REMISSION`？
> IG v3.4 Section 6.3.9.3.1 Assumption 2b 明确说明：FDA、CDISC、NCI-EVS 与学术专家达成共识，实体瘤常用的 **response** 与血液瘤常用的 **remission** 功能同义，因此在 `ONCRSR` 提交值中**统一使用 `Response`**（`remission` 仅作为同义词保留）。提交时不得自行造词 `COMPLETE REMISSION`。

---

## 1. TU 域核心代码表（识别与分类）

### 1.1 `TUTESTCD` (`C96784`) 与 `TUTEST` (`C96783`)

| `TUTESTCD` | `TUTEST`（≤40 字符） | 中文释义 | `TUSTRESC` 常见取值 | 适用场景 / IG 3.4 出处 |
|---|---|---|---|---|
| `TUMIDENT` | `Tumor Identification` | 肿瘤/病灶识别 | `TARGET`、`NON-TARGET`、`NEW`、`LOCATION OF INTEREST`、`BENIGN ABNORMALITY` | 基线识别、新病灶识别、感兴趣部位识别（Ex2, Ex3, Assump 3/6） 原始词与标准值要区分，见下表的非预置示例。 |
| `TUSPLIT` | `Tumor Split` | 病灶分裂 | `TARGET`、`NON-TARGET` | 基线病灶后续分裂为多个独立病灶（Ex2 Row 7–8） |
| `TIND` | `Target Indicator` | 靶病灶指示题 | `Y`、`N`（配 `(NY)`） | 仅当 CRF 采集了“是否有靶病灶”指示题（Assump 9） |
| `NTIND` | `Non-Target Indicator` | 非靶病灶指示题 | `Y`、`N`（配 `(NY)`） | 仅当 CRF 采集了“是否有非靶病灶”指示题（Assump 9） |
| `METIND` | `Metastatic Tumor Site Indicator` | 转移瘤部位指示题 | `Y`、`N`（或空配 `TUSTAT=NOT DONE`） | 基线按部位采集是否存在转移（Assump 9, PDF p.349） |
| `DRCRLTLC` | `Disease Recurrence Relative Location` | 疾病复发相对位置 | `LOCAL`、`REGIONAL`、`DISTANT`、`LOCOREGIONAL`、`CONTRALATERAL` | 辅助治疗等疾病复发场景（Assump 10, PDF p.349） 原始词与标准值要区分，见下表的非预置示例。 |
| `LESIDENT` | `Lesion Identification` | 病灶识别（非肿瘤） | `TARGET`、`NON-TARGET` | 心血管 PVI 等非癌性病灶（Ex1, PDF p.353） |
| `VSLIDENT` | `Vessel Lesion Identification` | 血管病灶识别 | `TARGET` | 心血管 PVI（Ex1） |
| `LMLIDENT` | `Limb Lesion Identification` | 肢体病灶识别 | `TARGET` | 心血管 PVI（Ex1） |
| `GRLIDENT` | `Graft Lesion Identification` | 移植物病灶识别 | `TARGET` | 心血管 PVI（Ex1） |

### 1.2 `TUIDRS` (`C123650`) — `TU.TUSTRESC` 常见提交值

| Submission Value | 中文释义 | 配对 `TUTESTCD` | 编程注意事项 |
|---|---|---|---|
| `TARGET` | 靶病灶 | `TUMIDENT` / `TUSPLIT` | 勿填 `TARGET LESION`（应放 `TUORRES` 原文） |
| `NON-TARGET` | 非靶病灶 | `TUMIDENT` / `TUSPLIT` | 注意连字符，勿写成 `NONTARGET` |
| `NEW` | 新病灶 | `TUMIDENT` | 必须同时在 TR 中写至少一条 `TRTESTCD=TUMSTATE` |
| **非预置示例** `BENIGN ABNORMALITY` | 良性异常 | `TUMIDENT` | IG 的原始结果示例。标准化为 TUIDRS 时先核对 `BENIGN`，原词未预置（2026-09-25 快照，采用扩展时须标注 `def:ExtendedValue="Yes"`）。 [SDTM CT 2026-09-25 第 1660 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-09-25.pdf#page=1660) |
| `LOCATION OF INTEREST` | 感兴趣部位 | `TUMIDENT` | Lugano、Kumar IMWG 2016 等按器官/部位评估（Assump 3） |
| `LOCAL` | 局部复发 | `DRCRLTLC` | 如原发同侧乳腺复发 |
| `REGIONAL` | 区域复发 | `DRCRLTLC` | 如区域淋巴结复发 |
| `DISTANT` | 远处复发 | `DRCRLTLC` | 如肝、结肠等远处转移复发 |
| `LOCOREGIONAL` | 局部区域复发 | `DRCRLTLC` | IG v3.4 Assump 10 文本提及 |
| **非预置示例** `CONTRALATERAL` | 对侧复发 | `DRCRLTLC` | TUIDRS 未预置，结合 DRCRLTLC 评估（2026-09-25 快照，采用扩展时须标注 `def:ExtendedValue="Yes"`）。 [SDTM CT 2026-09-25 第 1660 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-09-25.pdf#page=1660) |

---

## 2. TR 域核心代码表（测量与状态）

### 2.1 `TRTESTCD` (`C96779`) 与 `TRTEST` (`C96778`)

| `TRTESTCD` | `TRTEST`（≤40 字符） | 中文释义 | 结果类型 / 单位 | 说明 / IG 3.4 出处 |
|---|---|---|---|---|
| `DIAMETER` | `Diameter` | 直径 | 数值（`mm`） | IG Ex2/Ex3 用于 RECIST 1.1 靶病灶 |
| `LDIAM` | `Longest Diameter` | 最长径 | 数值（`mm`） | 实体瘤非淋巴结靶病灶常见提交值 |
| `LPERP` | `Longest Perpendicular` | 最大垂直径 / 短径 | 数值（`mm`） | 淋巴结短轴或 WHO/Lugano 双径测量 |
| `VOLUME` | `Volume` | 体积 | 数值（`mm3` / `cm3`） | 三维体积测量 |
| `AREA` | `Area` | 面积 | 数值（`mm2` / `cm2`） | 二维乘积（SPD/PPD 单病灶面积） |
| `TUMSTATE` | `Tumor State` | 肿瘤/病灶状态 | 定性（`TRPROPRS`） | 非靶病灶、新病灶及淋巴结单项状态 |
| `SUMDIAM` | `Sum of Diameter` | 直径总和 | 数值（`mm`） | ⚠️ 仅当 CRF/BICR 直接采集/传输时收录，**勿由申办方派生** |
| `SUMNLNLD` | `Sum Diameters of Non Lymph Node Tumors` | 非淋巴结病灶直径总和 | 数值（`mm`） | IG Ex2/Ex3；未采集则放 ADTR |
| `LNSTATE` | `Lymph Node State` | 淋巴结状态 | 定性（`PATHOLOGICAL`/`NON-PATHOLOGICAL`） | IG Ex2/Ex3 汇总淋巴结短径是否 ≥10 mm（`C124448`，单数 `Node`） |
| `ACNSD` | `Absolute Change Nadir in Sum of Diam` | 较最低值直径和绝对变化 | 数值（`mm`） | ⚠️ 仅限外部传输/CRF 采集（Assump 3） |
| `PCBSD` | `Percent Change Baseline in Sum of Diam` | 较基线直径和百分比变化 | 数值（`%`） | ⚠️ 仅限外部传输/CRF 采集（Assump 3）；IG 3.4 Ex2 Row 19 曾误印 47 字符，正式提交须用 CT 官方 38 字符值 |
| `PCNSD` | `Percent Change Nadir in Sum of Diam` | 较最低值直径和百分比变化 | 数值（`%`） | ⚠️ 仅限外部传输/CRF 采集（Assump 3） |
| `LESSCIND` | `Lesion Success Indicator` | 病灶成功指示题 | 定性（`Y`/`N`） | 介入研究（如心血管 PVI） |
| `LESRVIND` | `Lesion Revascularization Indicator` | 病灶血运重建指示题 | 定性（`Y`/`N`） | 介入研究（如心血管 PVI） |

> [!warning] `TRTESTCD` 名称差异提示（`DIAMETER` vs `LDIAM` / `LPERP`）
> 在实际项目中，靶病灶长径可能统一使用 `DIAMETER`（IG v3.4 Ex2/Ex3 写法），也可能严格区分非淋巴结 `LDIAM` 与淋巴结/垂直径 `LPERP`（许多申办方与 BICR 传输规范写法）。**同一研究内必须全研究统一**，并在 Define-XML 与 cSDRG 中明确说明。

### 2.2 `TRPROPRS` (`C124309`) — `TR.TRSTRESC` 常见定性提交值

| Submission Value | 中文释义 | 适用 `TRTESTCD` | 说明 |
|---|---|---|---|
| `PRESENT` | 存在 | `TUMSTATE` | 非靶病灶持续存在，或明确新病灶出现 |
| `ABSENT` | 消失 / 不存在 | `TUMSTATE` | 非靶病灶消失，或淋巴结恢复非病理状态 |
| `EQUIVOCAL` | 可疑 / 不确定 | `TUMSTATE` | 可疑新病灶或不确定病变（IG Ex3 Row 19） |
| `UNEQUIVOCAL` | 明确 / 确切 | `TUMSTATE` | 明确新病灶或明确进展（IG Ex3 Row 32） |
| `PATHOLOGICAL` | 病理性 | `LNSTATE` | 至少 1 个靶淋巴结短径 ≥10 mm |
| `NON-PATHOLOGICAL` | 非病理性 | `LNSTATE` | 所有靶淋巴结短径 <10 mm（⚠️ IG Ex3 PDF 漏印连字符，CT 核查时以带连字符标准值为准） |

---

## 3. RS 域核心代码表（疾病反应与临床分类）

### 3.1 `ONCRSCAT` (`C124298`) — 肿瘤疗效 `RS.RSCAT` 常用值

| Submission Value | 全称 / 适用瘤种 | 备注 |
|---|---|---|
| `RECIST 1.1` | Response Evaluation Criteria in Solid Tumors v1.1（实体瘤） | 最常用 |
| `RECIST 1.0` | Response Evaluation Criteria in Solid Tumors v1.0（实体瘤） | 历史标准 |
| `iRECIST` | Modified RECIST for Immunotherapy（免疫治疗实体瘤） | 注意锁定 CT 版本的准确大小写（常见 `iRECIST`） |
| `LUGANO CLASSIFICATION` | Lugano Classification（淋巴瘤） | `C126025`；淋巴瘤疗效评价常用标准 |
| `RANO` | Response Assessment in Neuro-Oncology（脑肿瘤） | 神经肿瘤常用 |
| **非预置示例** `WHO` | World Health Organization Criteria（实体瘤双径） | ONCRSCAT 未预置该泛称，优先核对具体版本（2026-09-25 快照，采用扩展时须标注 `def:ExtendedValue="Yes"`）。 [SDTM CT 2026-09-25 第 1216 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-09-25.pdf#page=1216) |
| `PROTOCOL DEFINED RESPONSE CRITERIA` | 方案定义的疗效标准 | IG RS Ex1 用于症状性恶化 `SYMPTDTR` 及复发判断（Assump 9） |
| `UNSPECIFIED` | 未指定 | IG RS Ex3：既往/后续治疗疗效标准未知或未采集时使用（Assump 6b） |

### 3.2 `CCCAT` (`C118971`) — 临床分类 `RS.RSCAT` 代表性示例

| Submission Value（参考） | 中文名称 | 备注 |
|---|---|---|
| `ECOG` | ECOG 体力状态评分 | 肿瘤基线/随访最常用；具体名称与专属 `RSTESTCD` 查最新 QRS supplement |
| `CHILD-PUGH CLASSIFICATION` | Child-Pugh 肝功能分级 | IG RS 规范表举例 |
| `GCS NINDS V1.0` | 格拉斯哥昏迷量表 NINDS 版 | `C124710`；IG RS Clinical Classifications Ex1（`GCS0101`–`GCS0105H`） |
| **非预置示例** `NYHA CLASS` | NYHA 心功能分级 | CCCAT 未预置该泛称，核查具体分类（2026-09-25 快照，采用扩展时须标注 `def:ExtendedValue="Yes"`）。 [SDTM CT 2026-09-25 第 229 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-09-25.pdf#page=229) |
| `AJCC STAGING` | AJCC 肿瘤分期（示例） | CCCAT 未预置该泛称，按项目核对分期版本（2026-09-25 快照，采用扩展时须标注 `def:ExtendedValue="Yes"`）。 [SDTM CT 2026-09-25 第 229 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-09-25.pdf#page=229) |

### 3.3 `ONCRTSCD` (`C96782`) 与 `ONCRTS` (`C96781`) — 肿瘤应答测试项

| `RSTESTCD` | `RSTEST`（≤40 字符） | 中文释义 | 对应 `RSSTRESC` 常见值 |
|---|---|---|---|
| `OVRLRESP` | `Overall Response` | 总体疗效评估 | `CR`/`PR`/`SD`/`PD`/`NE`（iRECIST 含 `iCR`/`iPR`/`iSD`/`iUPD`/`iCPD`） |
| `TRGRESP` | `Target Response` | 靶病灶疗效评估 | `CR`/`PR`/`SD`/`PD`/`NE` |
| `NTRGRESP` | `Non-target Response` | 非靶病灶疗效评估 | `CR`/`NON-CR/NON-PD`/`SD`/`PD`/`NE` |
| `NEWLPROG` | `New Lesion Progression` | 新病灶进展 | `EQUIVOCAL`/`UNEQUIVOCAL`（IG RS Ex2） |
| `NEWLIND` | `New Lesion Indicator` | 新病灶指示题 | `Y`/`N` |
| `BESTRESP` | `Best Overall Response` | 最佳总体疗效 | 仅评价者/BICR 直接给出时入 RS（`C94536`，IG RS Ex3） |
| `SYMPTDTR` | `Symptomatic Deterioration` | 症状性恶化 | `PD`（⚠️ 特例：`RSORRES` 放症状文本！） |
| `DRCRIND` | `Disease Recurrence Indicator` | 疾病复发指示题 | `Y`/`N`（IG RS Assump 9） |
| `PDIND` | `Progressive Disease Indicator` | 疾病进展指示题 | `Y`/`N`（`C225736`；2026-09-25 CT 核对为 `Progressive Disease Indicator`，2024-09-27 未命中；替代旧词 `PROGRES`） [SDTM CT 2026-09-25 第 1223 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-09-25.pdf#page=1223) [SDTM CT 2026-03-27 第 1200 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=1200) [SDTM CT 2026-03-27 第 1201 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=1201) |

### 3.4 `ONCRSR` (`C96785`) — 肿瘤应答标准结果 `RS.RSSTRESC`

| Submission Value | 中文释义 | 典型场景 | 避坑提示 |
|---|---|---|---|
| `CR` | 完全缓解（Complete Response） | 靶/非靶/总体 | 勿填 `COMPLETE RESPONSE` 或 `COMPLETE REMISSION` |
| `PR` | 部分缓解（Partial Response） | 靶/总体 | RECIST 1.1：SLD 较基线降 ≥30% |
| `SD` | 疾病稳定（Stable Disease） | 靶/非靶/总体 | 既未达 PR 也未达 PD |
| `PD` | 疾病进展（Progressive Disease） | 靶/非靶/总体/症状恶化 | 靶 SLD 较 Nadir 增 ≥20% 且 ≥5mm，或明确新病灶 |
| `NE` | 不可评估（Not Evaluable） | 靶/非靶/总体 | 部分 CT 版本同时含 `NE` 与 `NOT EVALUABLE`，全研究须统一 |
| `NON-CR/NON-PD` | 非 CR/非 PD | RECIST 1.1 非靶病灶 | 注意中间斜杠和连字符 |
| `iCR` | 免疫完全缓解 | iRECIST | 核对项目 CT 版本大小写 |
| `iPR` | 免疫部分缓解 | iRECIST | |
| `iSD` | 免疫疾病稳定 | iRECIST | |
| `iUPD` | 免疫未确认疾病进展 | iRECIST | 首次符合 PD 条件时先记 `iUPD` |
| `iCPD` | 免疫已确认疾病进展 | iRECIST | 后续 4–8 周确认进展后记 `iCPD` |
| `EQUIVOCAL` | 可疑 / 不确定 | `NEWLPROG` | IG RS Ex2 Row 3 |
| `UNEQUIVOCAL` | 明确 / 确切 | `NEWLPROG` | IG RS Ex2 Row 7 |
| **非预置示例** `NOT APPLICABLE` | 不适用 | 如无非靶病灶 | ONCRSR 未预置，不等同 `RSSTAT=NOT DONE`（2026-09-25 快照，采用扩展时须标注 `def:ExtendedValue="Yes"`）。 [SDTM CT 2026-09-25 第 1220 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-09-25.pdf#page=1220) |

---

## 4. 跨三域通用术语（评价者、方法与标志）

### 4.1 `MEDEVAL` (`C96777`) — 医学评估人标识（`--EVALID`）

| Submission Value | 中文释义 | 配合 `--EVAL` | 说明 |
|---|---|---|---|
| `RADIOLOGIST 1` | 放射科医生 1 | `INDEPENDENT ASSESSOR` | BICR 双盲阅片人 1（注意 IG Ex 表格中为带空格 `RADIOLOGIST 1`，Notes 中偶有 `RADIOLOGIST1`，务必以项目锁定 CT 版本为准！） |
| `RADIOLOGIST 2` | 放射科医生 2 | `INDEPENDENT ASSESSOR` | BICR 双盲阅片人 2 |
| `ADJUDICATOR 1` | 仲裁阅片人 1 | `ADJUDICATION COMMITTEE` / `INDEPENDENT ASSESSOR` | `C150867`；官方带编号（多仲裁使用 `ADJUDICATOR 1/2/3`） |
| `ONCOLOGIST 1` | 肿瘤科医生 1 | `INDEPENDENT ASSESSOR` | 多学科临床评审场景 |

### 4.2 `EVAL` (`C78735`) 与 `METHOD` (`C85492`) 高频值

| Codelist | Submission Value | 中文释义 | 注意事项 |
|---|---|---|---|
| `EVAL` | `INVESTIGATOR` | 研究者 | 数据含独立评审时，研究者行**必须**显式填此值 |
| `EVAL` | `INDEPENDENT ASSESSOR` | 独立评审者 | BICR / IRC |
| `EVAL` | `ADJUDICATION COMMITTEE` | 裁决委员会 | 仲裁委员会 |
| `METHOD` | `CT SCAN` | CT 扫描 | ⚠️ 勿简写为 `CT` |
| `METHOD` | `MRI` | 核磁共振成像 | |
| `METHOD` | `PET SCAN` | PET 扫描 | 淋巴瘤常用 |
| `METHOD` | `PHOTOGRAPHY` | 摄影/照相 | 皮肤/浅表病灶 |
| `METHOD` | `ANGIOGRAPHY` | 血管造影 | 心血管介入 PVI 示例 |

### 4.3 `QRSMTHOD` (`C158113`) — `RS.RSMETHOD`（v3.4 新增）

- **定位**：v3.4 新增 `RS.RSMETHOD` 在规范表中显式引用 **`(QRSMTHOD)`（`C158113`，Extensible = Yes）**。
- **典型官方值**（QRS 通用场景）：`VISUAL ANALOG SCALE (100 MM)`、`VISUAL ANALOG SCALE (50 MM)`、`NUMERICAL RATING SCALE 5-POINT` 等。
- **肿瘤应答场景提醒**：因 `QRSMTHOD` 为 **Extensible**，当项目用 `RSMETHOD` 记录应答依据的影像方法（如 `CT SCAN`、`MRI`、`PET/CT`）时，需在 Define-XML 中声明扩展项并在 cSDRG 说明；若无对应方法信息，因 `RSMETHOD` 为 `Perm` 亦可留空或按申办方 SOP 统一处理。

---

## 相关笔记

- [[TU_肿瘤识别]]（主文档）
- [[TR_肿瘤结果]]（主文档）
- [[RS_疾病反应与临床分类]]（主文档）
- [[07_受控术语与编码]]
- [[RELREC_记录关系]]
- [[09_DefineXML与Pinnacle21]]
- [[00_SDTM教程总索引]]
