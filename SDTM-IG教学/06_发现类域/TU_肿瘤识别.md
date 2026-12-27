---
title: TU 肿瘤识别（Tumor/Lesion Identification）
tags:
  - SDTM
  - SDTMIG34
  - 发现类
  - TU
  - Spec参考
  - RECIST
category: 发现类域
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
related:
  - "[[00_SDTM教程总索引]]"
  - "[[CT_肿瘤与疗效_TU_TR_RS]]"
  - "[[TR_肿瘤结果]]"
  - "[[RS_疾病反应与临床分类]]"
  - "[[PR_操作与程序]]"
  - "[[SUPP_补充限定]]"
  - "[[RELREC_记录关系]]"
created: 2026-12-06
updated: 2026-12-20
---

# TU 肿瘤识别（Tumor/Lesion Identification）

> [!summary] 定位：写 TU Spec 的单点参考手册（无需再翻 IG 3.4）
> - TU 是肿瘤与病灶研究的“**病灶花名册 / 户口本**”：只回答“**这个受试者身上有哪些病灶或感兴趣部位、每个长在哪、用什么方法看到的、谁认定的、什么时候识别的**”。量出来多大在 [[TR_肿瘤结果]]，综合判成 CR/PR/SD/PD 在 [[RS_疾病反应与临床分类]]。
> - 本文档完整覆盖 **SDTMIG v3.4 Section 6.3.12.1 & 6.3.12.3（PDF 第 344–349、353–358 页）** 的全部元数据、**31 个标准变量逐字规范**（外加 Assumption 9 示例出现的 `TUSTAT`）、**13 条 Assumptions**（含**指示题 `TIND`/`NTIND`/`METIND`、疾病复发相对位置 `DRCRLTLC`、感兴趣部位 `LOCATION OF INTEREST`**）、**3 个官方案例**、**Spec/SAS 实战与 P21/cSDRG 指南**。
> - 配套受控术语库：[[CT_肿瘤与疗效_TU_TR_RS]]（收录 `TUTESTCD`、`TUTEST`、`TUIDRS`、`MEDEVAL` 等 NCI EVS 编码）。
> - Excel 可直接导入的 Spec 模板：[TU_Variables_IG34.csv](../11_Spec模板库/TU_Variables_IG34.csv)（31 标准变量 + `TUSTAT`）｜ [TU_TR_RS_CodeLists_IG34.csv](../11_Spec模板库/TU_TR_RS_CodeLists_IG34.csv)。

分类：发现类域 ｜ 总索引：[[00_SDTM教程总索引]] ｜ 配套码表：[[CT_肿瘤与疗效_TU_TR_RS]] ｜ 相关：[[TR_肿瘤结果]]、[[RS_疾病反应与临床分类]]、[[PR_操作与程序]]、[[SUPP_补充限定]]、[[RELREC_记录关系]]

---

## 1. 定位与边界（放什么 / 不放什么）

TU 属于 **Findings（发现类）** 域，IG v3.4 Section 6.3.12.1 定义为：用于**唯一标识**研究中被观察的肿瘤、病灶或感兴趣部位（如恶性肿瘤、心血管罪犯病灶、器官、骨髓、淋巴结等其他疾病部位）。一条典型 TU 记录包含五类核心要素：

1. **身份标识**：`TULNKID`（全研究稳定的唯一病灶编码）；
2. **解剖位置**：`TULOC`（必要时配 `TULAT`/`TUDIR`/`TUPORTOT`）；
3. **识别方法**：`TUMETHOD`（`CT SCAN`、`MRI`、`PET SCAN`、`PHOTOGRAPHY`、`ANGIOGRAPHY` 等）；
4. **评估者角色**：`TUEVAL`（及具体读片人 `TUEVALID`）；
5. **时间信息**：`TUDTC`/`TUDY` 及访视信息。

| ✅ 放 TU | ❌ 不放 TU（应放哪里） |
|---|---|
| 基线识别的靶病灶（`TARGET`）、非靶病灶（`NON-TARGET`）、良性异常（`BENIGN ABNORMALITY`） | 病灶的长径/短径测量值、非靶病灶 `PRESENT`/`ABSENT` 状态 → [[TR_肿瘤结果]] |
| 随访期新出现的病灶（`NEW`）及分裂病灶（`TUSPLIT`） | 靶病灶直径总和（SLD）、变化率、最佳缩小比例 → ADaM `ADTR`（若 CRF/BICR 未直接采集） |
| 按器官/部位评估的感兴趣部位（`LOCATION OF INTEREST`，如 Lugano/IMWG） | 靶/非靶/总体疗效（CR/PR/SD/PD/NE）→ [[RS_疾病反应与临床分类]] |
| CRF 明确采集的指示题（`TIND`、`NTIND`、`METIND`） | 影像检查操作过程（造影剂、扫描参数、设备）→ [[PR_操作与程序]]（通过 `RELREC` 关联） |
| 疾病复发的相对位置（`DRCRLTLC`：`LOCAL`/`REGIONAL`/`DISTANT`/`CONTRALATERAL`） | 既往是否放疗/放疗后进展 → `SUPPTU`（`TUPREVIR`/`TUPREISP`） |
| 心血管外周介入（PVI）等非肿瘤研究病灶识别（Ex1） | 肿瘤标志物（CEA/CA-125）、ctDNA 等实验室检查 → [[LB_实验室检查]] |

> [!tip] 零基础心智模型：TU 是“给病灶上户口”
> 一个病灶**原则上只在 TU 里登记一次**（基线），随访期每次“它多大、还在不在”全部记在 [[TR_肿瘤结果]]。**IG Assumption 1 明确禁止在每个访视重复输出识别信息与位置描述！** 基线之后允许新增 TU 记录只有 3 种情况：① **新病灶出现**；② **既有病灶分裂**（`TUSPLIT`）；③ **方案要求重新基线**（如交叉设计 re-baseline）。

---

## 2. 数据集级元数据与物理结构

| 元数据属性 | 标准取值 | 备注 |
|---|---|---|
| Dataset Name | `TU` | 域缩写大写 |
| Filename | `tu.xpt` | SAS Transport V5 文件名 |
| Dataset Label | `Tumor/Lesion Identification` | ≤40 字符 |
| Class | `FINDINGS` | 发现类 |
| Structure | `One record per identified tumor per subject per assessor` | 每个受试者、每个被识别病灶、每个评估者一行 |
| Purpose | `Tabulation` | 制表数据集 |
| Repeating | `Yes` | 同一受试者可有多条病灶记录 |
| IsReferenceData | `No` | 受试者级数据 |
| Primary Keys | `STUDYID, USUBJID, TUEVALID, TULNKID` | IG §3.2.1（p.19）官方 Keys；项目实务 Natural Key 通常补充 `TUTESTCD`、`TUEVAL`、`VISITNUM` |
| 配套数据集 | `SUPPTU`（`supptu.xpt`）、`RELREC`（`relrec.xpt`） | `SUPPTU` 存放 `TUPREVIR`/`TUPREISP` 等 |
| 标准变量总数 | **31 个**（另示例使用 `TUSTAT`） | **Req 6 / Exp 9 / Perm 16**；**Char 26 / Num 5**（`TUSEQ`, `VISITNUM`, `VISITDY`, `TAETORD`, `TUDY` 为 Num） |
| 版本声明 | `SDTIGVER = 3.4`、`SDTMVER = 2.0` | Define-XML 头声明（v3.4 已取消域级版本号） |

---

## 3. 31 个标准变量逐字规范表（Variables Spec 直接抄）

按 **SDTMIG v3.4 Section 6.3.12.1（PDF 第 345–346 页）** 原文顺序完整收录，**变量名、Label 与 Core 均逐字保留**；模板见 [TU_Variables_IG34.csv](../11_Spec模板库/TU_Variables_IG34.csv)。

### 3.1 标识类（Identifier，9 个）

| Variable Name | Variable Label | Type | Controlled Terms / Format | Role | Core | 说明 / 关键约束 |
|---|---|---|---|---|---|---|
| `STUDYID` | Study Identifier | Char | | Identifier | Req | 研究唯一标识符，全库一致 |
| `DOMAIN` | Domain Abbreviation | Char | `TU` | Identifier | Req | 固定填 `TU` |
| `USUBJID` | Unique Subject Identifier | Char | | Identifier | Req | 全局唯一受试者编号，须在 [[DM_人口学]] 存在 |
| `TUSEQ` | Sequence Number | Num | | Identifier | Req | 受试者内唯一序号，可为任意有效数字 |
| `TUGRPID` | Group ID | Char | | Identifier | Perm | 组标识；常用于把分裂或合并病灶关联到父编号（如 `T04`） |
| `TUREFID` | Reference ID | Char | | Identifier | Perm | 内部/外部引用号（如医学影像 ID）；复发示例可对应 `PR.PRREFID` |
| `TUSPID` | Sponsor-Defined Identifier | Char | | Identifier | Perm | 申办方自定义编号（如 CRF 行号） |
| `TULNKID` | Link ID | Char | | Identifier | Exp | **核心主键**：链接到 `TR.TRLNKID` 的唯一病灶编码；全程保持不变 |
| `TULNKGRP` | Link Group ID | Char | | Identifier | Perm | 跨域组级链接标识（通常为多对一） |

### 3.2 主题与结果类（Topic / Result Qualifier，5 个）

| Variable Name | Variable Label | Type | Controlled Terms / Format | Role | Core | 说明 / 关键约束 |
|---|---|---|---|---|---|---|
| `TUTESTCD` | Tumor/Lesion ID Short Name | Char | `(TUTESTCD)` | Topic | Req | ≤8 字符（字母/数字/下划线，不以数字开头）；如 `TUMIDENT`、`TUSPLIT`、`TIND`、`NTIND`、`METIND`、`DRCRLTLC` |
| `TUTEST` | Tumor/Lesion ID Test Name | Char | `(TUTEST)` | Synonym Qualifier | Req | ≤40 字符；如 `Tumor Identification`、`Tumor Split`、`Disease Recurrence Relative Location` |
| `TUORRES` | Tumor/Lesion ID Result | Char | | Result Qualifier | Exp | 分类结果原文（非尺寸），如 `TARGET`、`NON-TARGET`、`NEW`、`BENIGN ABNORMALITY`、`LOCATION OF INTEREST` |
| `TUSTRESC` | Tumor/Lesion ID Result Std. Format | Char | `(TUIDRS)` | Result Qualifier | Exp | 标准化分类结果，映射至 `(TUIDRS)`（`C123650`）；关联见 Oncology Codetable |
| `TUNAM` | Laboratory/Vendor Name | Char | | Record Qualifier | Perm | 执行识别的影像供应商/中心名称；仅研究者数据时可空 |

> [!note] 为什么 TU 没有 `TUSTRESN` / `TUSTRESU`？
> 因为 TU 存储的是**分类结果**（靶/非靶/新病灶/感兴趣部位/复发相对位置）或指示题（`Y`/`N`），没有连续数值测量；尺寸和单位一律在 [[TR_肿瘤结果]] 的 `TRSTRESN` / `TRSTRESU`。

### 3.3 限定类（Record / Variable Qualifier，10 个）

| Variable Name | Variable Label | Type | Controlled Terms / Format | Role | Core | 说明 / 关键约束 |
|---|---|---|---|---|---|---|
| `TULOC` | Location of the Tumor/Lesion | Char | `(LOC)` | Record Qualifier | Exp | 解剖部位（如 `LIVER`、`LUNG`、`LYMPH NODE`）；勿拼接左右上下 |
| `TULAT` | Laterality | Char | `(LAT)` | Variable Qualifier | Perm | 偏侧性（`LEFT`、`RIGHT`、`BILATERAL`） |
| `TUDIR` | Directionality | Char | `(DIR)` | Variable Qualifier | Perm | 方向性（如 `UPPER`、`INTERIOR`） |
| `TUPORTOT` | Portion or Totality | Char | `(PORTOT)` | Variable Qualifier | Perm | 分布/部分或整体（`ENTIRE`、`SINGLE`、`SEGMENT`、`MULTIPLE`） |
| `TUMETHOD` | Method of Identification | Char | `(METHOD)` | Record Qualifier | Exp | 识别方法（`CT SCAN`、`MRI`、`PET SCAN`、`PHOTOGRAPHY`、`ANGIOGRAPHY`） |
| `TULOBXFL` | Last Observation Before Exposure Flag | Char | `(NY)` | Record Qualifier | Exp | `RFXSTDTC` 前最后一条非缺失记录填 `Y`，否则为空 |
| `TUBLFL` | Baseline Flag | Char | `(NY)` | Record Qualifier | Perm | 仅为向后兼容保留；权威基线在 ADaM |
| `TUEVAL` | Evaluator | Char | `(EVAL)` | Record Qualifier | Exp | 评估者角色。仅研究者数据时可空；**一旦纳入独立评审，整列不得有空值** |
| `TUEVALID` | Evaluator Identifier | Char | `(MEDEVAL)` | Variable Qualifier | Perm | 区分同角色多个阅片人（如 `RADIOLOGIST 1`、`RADIOLOGIST 2`）；填此列时 `TUEVAL` 必非空 |
| `TUACPTFL` | Accepted Record Flag | Char | `(NY)` | Record Qualifier | Perm | 多独立评审中标出被采纳记录；**必须由独立评审提供，严禁申办方派生** |

### 3.4 时间类（Timing，7 个）

| Variable Name | Variable Label | Type | Controlled Terms / Format | Role | Core | 说明 / 关键约束 |
|---|---|---|---|---|---|---|
| `VISITNUM` | Visit Number | Num | | Timing | Exp | 临床访视编号，与 [[SV_受试者访视]] 对齐 |
| `VISIT` | Visit Name | Char | | Timing | Perm | 方案定义访视名称（如 `SCREEN`、`WEEK 6`） |
| `VISITDY` | Planned Study Day of Visit | Num | | Timing | Perm | 计划访视日（相对 `DM.RFSTDTC`） |
| `TAETORD` | Planned Order of Element within Arm | Num | | Timing | Perm | 评估所属 Element 在 Arm 内的计划顺序 |
| `EPOCH` | Epoch | Char | `(EPOCH)` | Timing | Perm | 评估时点所属试验阶段 |
| `TUDTC` | Date/Time of Tumor/Lesion Identification | Char | ISO 8601 datetime or interval | Timing | Exp | **扫描/影像/体检实际执行日期时间**（不是读片日，也不是访视日） |
| `TUDY` | Study Day of Tumor/Lesion Identification | Num | | Timing | Perm | 相对 `DM.RFSTDTC` 的整数研究日，**无第 0 天** |

> [!note] 允许按 Findings 通用规则追加的变量（如 `TUSTAT`）
> IG v3.4 标准表虽未列出 `TUSTAT`，但 **Assumption 9 的转移瘤指示题示例（PDF p.349）** 直接使用了 `TUSTAT = NOT DONE`。若 CRF 收集了某部位未评估的指示题，可追加 `TUSTAT`（Perm，`(ND)`）并写入 Define-XML。

---

## 4. 受控术语摘要

完整 NCI EVS 编码表与常见取值见 [[CT_肿瘤与疗效_TU_TR_RS]] 与 [TU_TR_RS_CodeLists_IG34.csv](../11_Spec模板库/TU_TR_RS_CodeLists_IG34.csv)。

| 变量 | Codelist Name | NCI Code | Extensible | 代表性提交值 |
|---|---|---|---|---|
| `TUTESTCD` | `TUTESTCD` | `C96784` | Yes | `TUMIDENT`、`TUSPLIT`、`TIND`、`NTIND`、`METIND`、`DRCRLTLC`、`LESIDENT` |
| `TUTEST` | `TUTEST` | `C96783` | Yes | `Tumor Identification`、`Tumor Split`、`Target Indicator`、`Disease Recurrence Relative Location` |
| `TUSTRESC` | `TUIDRS` | `C123650` | Yes | `TARGET`、`NON-TARGET`、`NEW`、`BENIGN ABNORMALITY`、`LOCATION OF INTEREST`、`LOCAL`、`REGIONAL`、`DISTANT`、`LOCOREGIONAL`、`CONTRALATERAL` |
| `TULOC` / `TULAT` / `TUDIR` / `TUPORTOT` | `(LOC)` / `(LAT)` / `(DIR)` / `(PORTOT)` | — | Yes | `LIVER`、`LUNG`、`LEFT`、`RIGHT`、`UPPER`、`ENTIRE`、`MULTIPLE` |
| `TUMETHOD` | `METHOD` | `C85492` | Yes | `CT SCAN`、`MRI`、`PET SCAN`、`PHOTOGRAPHY`、`ANGIOGRAPHY` |
| `TUEVAL` / `TUEVALID` | `EVAL` / `MEDEVAL` | `C78735` / `C96777` | Yes | `INVESTIGATOR`、`INDEPENDENT ASSESSOR`；`RADIOLOGIST 1`、`RADIOLOGIST 2`、`ADJUDICATOR` |

---

## 5. 核心 Assumptions 与官方 Examples（IG v3.4 完整要点）

### 5.1 关键 Assumptions（共 13 条，PDF p.346–349）

1. **一病灶一行、禁止按访视重复（Assumption 1）**：初始识别仅做一次；基线后仅限**新病灶**、**病灶分裂**、**重新基线（re-baseline）**三类情形新增记录。
2. **`TULNKID` 复合编码与分裂病灶（Assumption 2）**：`TULNKID` 可包含评估者前缀（如 `R1-`）、靶/非靶前缀（`T`/`NT`/`NEW`）、序号与分裂后缀（`.1`/`.2`）。分裂时保留父记录 `T04`，新增 `T04.1`/`T04.2` 并令 `TUTESTCD = TUSPLIT`、`TUGRPID = T04`。若采集系统仅上报合并汇总值，则只在 TR 表达。
3. **感兴趣部位建模（Assumption 3）**：针对 **Lugano**、**Kumar IMWG 2016** 等按器官/部位评估的标准，在 TU 中以 `TUORRES = LOCATION OF INTEREST` 登记如 `SPLEEN`、`LIVER`、`BONE MARROW`、`BODY`（全身 PET），以供 TR 关联各部位的定量/定性评估。
4. **新病灶必须 TU + TR 双写（Assumption 4 & 6）**：至少需包含 `TU`（`TUTESTCD = TUMIDENT`、`TUORRES = NEW`、`TULNKID = NEW01`）与 `TR`（`TRLNKID = NEW01`、`TRTESTCD = TUMSTATE`、`TRORRES = PRESENT`）。IG 给出 3 种采集颗粒度：①仅报新病灶出现（`TULOC` 空）；②报出现+部位；③报出现+部位+测量值。
5. **位置细化限定词（Assumption 5）**：利用 `TULAT`/`TUDIR`/`TUPORTOT` 进一步拆解 `TULOC`。
6. **`TUACPTFL` 与 `TUEVALID` 禁令（Assumption 7 & 8）**：`TUACPTFL` 只能由独立评审方给出，**严禁申办方自行派生**；`TUEVALID` 有值时 `TUEVAL` 必须有值。
7. **指示题（Indicator Questions，Assumption 9）**：**仅当 CRF 明确采集了指示题时**才收入 TU（未采集绝不凭空派生！）：
   - `TIND`（`Target Indicator`）/`NTIND`（`Non-Target Indicator`）：记录受试者是否有靶/非靶病灶（`Y`/`N`，此时 `TULNKID` 可为空）；
   - `METIND`（`Metastatic Tumor Site Indicator`）：基线按部位记录是否转移（`Y`/`N`，未检查可记 `TUSTAT = NOT DONE`）。
8. **疾病复发相对位置（Assumption 10）**：辅助治疗等场景出现复发时，可用 `TUTESTCD = DRCRLTLC`（`Disease Recurrence Relative Location`），`TUORRES` 取 `LOCAL`、`REGIONAL`、`DISTANT`、`LOCOREGIONAL`、`CONTRALATERAL`，并通过 `TUREFID = PR.PRREFID` 关联 [[PR_操作与程序]] 中的每次扫描操作记录（仅当新肿瘤出现才建 TU 记录）。
9. **v3.4 `SUPPTU` 标准限定词更名（Assumption 11）**：**注意！** 在 SDTMIG v3.4 中，放疗相关补充限定词已按命名新规加上 `TU` 域前缀（见 Appendix E p.452）：
   - `TUPREVIR`（`Previously Irradiated`）：病灶既往是否接受过放疗（`Y`/`N`）；
   - `TUPREISP`（`Irradiated then Subsequent Progression`）：放疗后是否记录到疾病进展（`Y`/`N`）。
10. **与 PR 的关系及禁用限定词（Assumption 12 & 13）**：操作过程信息存 PR 并以 `RELREC` 关联；TU 一般不使用 `--MODIFY`、`--POS`、`--BODSYS`、`--ORNRLO`、`--ORNRHI`、`--STNRLO`、`--STNRHI`、`--STNRC`、`--NRIND`、`--XFN`、`--LOINC`、`--SPEC`、`--SPCCND`、`--FAST`、`--TOX`、`--TOXGR`、`--SEV`。

### 5.2 官方 Examples 导读（PDF p.353–358）

- **Example 1（非肿瘤 PVI 介入病灶）**：受试者 `40913` 在血管介入（PVI）中识别主动脉、血管、肢体及移植物病灶，使用 `LESIDENT`/`VSLIDENT`/`LMLIDENT`/`GRLIDENT`；移植物吻合口位置、材料（Gore-Tex）等细节放 `SUPPTU`（`TUPAGLL`、`TUPAGA`、`TUOTHLDS`、`TUPAGT`、`TUPAGSM`）。
- **Example 2（RECIST 1.1 研究者识别 + 病灶分裂 + `SUPPTU`）**：受试者 `44444` 在筛选期识别 `T01`–`T04`（靶）、`NT01`–`NT02`（非靶）；第 6 周 `T04` 分裂为 `T04.1`/`T04.2`（`TUGRPID = T04`，`TUTESTCD = TUSPLIT`）。配套 `SUPPTU` 中 `IDVAR = TULNKID`，记录 `T03` 的 `TUPREVIR = Y`、`TUPREISP = Y`！
- **Example 3（RECIST 1.1 独立评审 BICR + 新病灶）**：受试者 `55555` 由 `ACE IMAGING` 的 `RADIOLOGIST 1` 识别 `R1-T01`–`R1-T03`、`R1-NT01`–`R1-NT02`，并在第 6 周/第 12 周识别 `R1-NEW01`、`R1-NEW02`。注意 `TULNKID` 带上了 `R1-` 前缀！

---

## 6. Spec / SAS 实战示例

下面演示 RECIST 1.1 场景（含基线识别、第 6 周病灶分裂、第 12 周新病灶及 `TUPREVIR` 拆分），并附上规范的 `SAS` 生成骨架：

### 6.1 典型数据集示例（`tu.xpt` 关键列）

| USUBJID | TUSEQ | TUGRPID | TULNKID | TUTESTCD | TUTEST | TUORRES | TUSTRESC | TULOC | TULAT | TUMETHOD | TUEVAL | TULOBXFL | VISITNUM | VISIT | TUDTC | TUDY |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| ABC-001-001 | 1 | | T01 | TUMIDENT | Tumor Identification | TARGET | TARGET | LIVER | | CT SCAN | INVESTIGATOR | Y | 10 | SCREEN | 2024-02-20 | -10 |
| ABC-001-001 | 2 | | T02 | TUMIDENT | Tumor Identification | TARGET | TARGET | LUNG | RIGHT | CT SCAN | INVESTIGATOR | Y | 10 | SCREEN | 2024-02-20 | -10 |
| ABC-001-001 | 3 | | NT01 | TUMIDENT | Tumor Identification | NON-TARGET | NON-TARGET | LYMPH NODE | LEFT | MRI | INVESTIGATOR | Y | 10 | SCREEN | 2024-02-20 | -10 |
| ABC-001-001 | 4 | T02 | T02.1 | TUSPLIT | Tumor Split | TARGET | TARGET | LUNG | RIGHT | CT SCAN | INVESTIGATOR | | 40 | WEEK 6 | 2024-04-12 | 43 |
| ABC-001-001 | 5 | T02 | T02.2 | TUSPLIT | Tumor Split | TARGET | TARGET | LUNG | RIGHT | CT SCAN | INVESTIGATOR | | 40 | WEEK 6 | 2024-04-12 | 43 |
| ABC-001-001 | 6 | | NEW01 | TUMIDENT | Tumor Identification | NEW | NEW | BONE | | CT SCAN | INVESTIGATOR | | 60 | WEEK 12 | 2024-05-24 | 85 |

### 6.2 SAS 核心映射代码骨架

> **实跑核查**　先编译 [[06_日期时间与ISO8601]] §13.2 的 `%calc_sdtm_dy`、`%ig_time` 和 `%ig_pre`。输入按研究和受试者合入 DM.RFSTDTC 和 RFXSTDTC。保留已按访视和实际时间核实的 EPOCH。用病灶、检项和评估者区分末次结果。

```sas
/* 目的：从原始病灶识别表生成 SDTM TU 与 SUPPTU（简化示意，raw_tu 已按研究和受试者合入 DM.RFSTDTC，访视名按方案标准化） */
proc sort data=raw_tu out=tu_sorted;
    by usubjid tudtc tulnkid tutestcd;
run;

data work.tu_base(keep=STUDYID DOMAIN USUBJID TUGRPID TUREFID TULNKID TUTESTCD TUTEST
                       TUORRES TUSTRESC TULOC TULAT TUMETHOD TUEVAL TUEVALID TUACPTFL
                       VISITNUM VISIT EPOCH TUDTC TUDY TULOBXFL RFXSTDTC);
    length STUDYID $20 DOMAIN $2 USUBJID $40 TUGRPID TULNKID $40
           TUTESTCD $8 TUTEST $40 TUORRES TUSTRESC $200
           TULOC $60 TULAT $20 TUMETHOD TUEVAL TUEVALID $40
           TUACPTFL TULOBXFL $1 VISIT $40 TUDTC $40;
    set tu_sorted;
    by usubjid;
    /* 输入表须含 STUDYID，保留源研究编号。 */
    DOMAIN  = "TU";
    /* 首次识别、新病灶、分裂或方案允许的重新基线。筛选与基线若指同一病灶，上游须先确认唯一识别行。 */
    if upcase(strip(visit)) in ("SCREEN","SCREENING","BASELINE","RE-BASELINE","REBASELINE")
       or upcase(strip(tu_type)) in ("NEW","SPLIT","RE-BASELINE","REBASELINE");
    /* 2. 标准化结果映射（示例） */
    if upcase(strip(tuorres)) in ("TARGET", "TARGET LESION") then tustresc = "TARGET";
    else if upcase(strip(tuorres)) in ("NON-TARGET", "NON TARGET") then tustresc = "NON-TARGET";
    else if upcase(strip(tuorres)) in ("NEW", "NEW LESION") then tustresc = "NEW";
    else tustresc = upcase(strip(tuorres)); /* 兜底处理 BENIGN ABNORMALITY / LOCATION OF INTEREST / Y / N 等 */
    /* 3. 计算研究日（无第 0 天，依赖 DM.RFSTDTC；加 ?? 防护部分/无效日期） */
    if index(strip(tudtc), '/') = 0 and prxmatch('/^\d{4}-\d{2}-\d{2}(T\d{2}(:\d{2}(:\d{2}(\.\d+)?)?)?(Z|[+-]\d{2}:\d{2})?)?$/', strip(tudtc)) and index(strip(rfstdtc), '/') = 0 and prxmatch('/^\d{4}-\d{2}-\d{2}(T\d{2}(:\d{2}(:\d{2}(\.\d+)?)?)?(Z|[+-]\d{2}:\d{2})?)?$/', strip(rfstdtc)) then do;
        _d = input(substr(strip(tudtc), 1, 10), ?? yymmdd10.);
        _r = input(substr(strip(rfstdtc), 1, 10), ?? yymmdd10.);
        if not missing(_d) and not missing(_r) then
            tudy = (_d - _r) + (_d >= _r);
    end;
    /* 4. 暴露前最后非缺失记录标志需跨受试者+病灶+测试+评估者排序后判定 */
    /* 注：TUACPTFL 严禁由申办方派生，仅透传独立评审源数据 */
run;

/* 按主键排序并生成唯一 TUSEQ */
proc sort data=work.tu_base out=work.tu_seq;
    by STUDYID USUBJID TULNKID TUTESTCD TUEVAL TUEVALID VISITNUM TUDTC;
run;

data work.tu_numbered;
    set work.tu_seq;
    by STUDYID USUBJID;
    if first.USUBJID then TUSEQ = 1;
    else TUSEQ + 1;
run;

/* 时间顺序按可比较的时间戳判定。同刻先按方案确定优先级，
   本例用已固定的序号处理并列。并列处理规则应写入元数据。 */
data _tu_cand;
    length tulobxfl $1;
    set work.tu_numbered;
    call missing(tulobxfl);
    %ig_pre(tudtc,tustresc,_pre)
run;
proc sort data=_tu_cand;
    by studyid usubjid tulnkid tutestcd tueval tuevalid _pre _obs_dt tuseq;
run;
data sdtm.tu;
    set _tu_cand;
    by studyid usubjid tulnkid tutestcd tueval tuevalid _pre;
    if _pre=1 and last._pre then tulobxfl='Y';
    drop _pre _obs_dt rfxstdtc;
run;
proc sort data=sdtm.tu;
    by studyid usubjid tuseq;
run;
```

---

## 7. 跨表勾稽与三域联动（TU ↔ TR ↔ RS + RELREC）

- **与 [[TR_肿瘤结果]]（核心 `ONE` ↔ `MANY`）**：通过 `TU.TULNKID` = `TR.TRLNKID` 关联；**必须**在 [[RELREC_记录关系]] 中声明数据集级关联：

| STUDYID | RDOMAIN | USUBJID | IDVAR | IDVARVAL | RELTYPE | RELID |
|---|---|---|---|---|---|---|
| ABC | `TU` | | `TULNKID` | | `ONE` | `1` |
| ABC | `TR` | | `TRLNKID` | | `MANY` | `1` |

- **与 [[RS_疾病反应与临床分类]]**：RS 综合 TR 测量做出判断；一般不直接与单个 TU 病灶做 `LNKID` 链接，但当 RS 关联多条 TR 记录时由 `TR.TRLNKGRP` = `RS.RSLNKGRP` 衔接。
- **与 [[DM_人口学]]**：`USUBJID` 必须在 DM 中存在；`TUDY` 基准为 `DM.RFSTDTC`；`TULOBXFL` 基准为 `DM.RFXSTDTC`。
- **与 [[PR_操作与程序]]**：影像扫描参数、造影剂存 PR；复发场景 `TU.TUREFID` 可对应 `PR.PRREFID`，亦可通过 `RELREC` 声明关联。
- **与 [[SUPP_补充限定]]（`SUPPTU`）**：放疗史 `TUPREVIR`、放疗后进展 `TUPREISP` 放入 `SUPPTU`；注意 IG v3.4 Ex2 使用 `IDVAR = TULNKID`、`IDVARVAL = T03`（亦可用 `IDVAR = TUSEQ`，全研究统一即可）。

---

## 8. 常见错误、Pinnacle 21 核查与 cSDRG 说明要点

1. **随访期重复输出已有病灶**：违反 Assumption 1（`TU` 应一病灶一行），会导致重复 `TULNKID` 核查告警。
2. **新病灶只写 TU 不写 TR（或反之）**：导致孤儿 `TULNKID`/`TRLNKID`。必须在 TU（`TUORRES = NEW`）与 TR（`TRTESTCD = TUMSTATE`、`TRORRES = PRESENT`）双写。
3. **未采集指示题却强行派生**：违反 Assumption 9（*"If indicator questions are not collected, do not introduce them into TU."*）。
4. **`SUPPTU` 仍用旧名 `PREVIR`/`PREVIRP`**：IG v3.4 已更名为 **`TUPREVIR` / `TUPREISP`**。
5. **纳入 BICR 后 `TUEVAL` 有空值**：研究者行必须显式补填 `INVESTIGATOR`；`TUEVALID` 有值时 `TUEVAL` 不得为空。
6. **申办方自行派生 `TUACPTFL`**：违反 Assumption 7，必须在 ADaM 中做分析记录筛选。
7. **`TUDTC` 误用读片日或访视日**：必须取实际扫描/检查日；`TUDY` 禁止出现 `0`。
8. **`cSDRG` 必写要点**：说明 `TULNKID` 命名规范（靶/非靶/新病灶/分裂/BICR 前缀）、`SUPPTU` 中 `IDVAR` 选择（`TULNKID` vs `TUSEQ`）、与 `TR` 的 `RELREC` 关系及新病灶采集颗粒度。

---

## 9. v3.4 与 v3.3 差异对照

| 维度 | SDTMIG v3.3 | SDTMIG v3.4 | 迁移影响 |
|---|---|---|---|
| 变量数与结构 | 31 变量，一病灶一行 | 同左（31 变量，无新增/删除） | 无结构变动 |
| 域级版本号 | 规范表标注 Version 1.0 | **取消**域级版本号（Appendix E p.453） | Define-XML 更新为 `SDTIGVER = 3.4` / `SDTMVER = 2.0` |
| `SUPPTU` 标准限定词名 | `PREVIR` / `PREVIRP`（无域前缀） | **`TUPREVIR` / `TUPREISP`**（统一加 `TU` 前缀，Assump 11 & App E p.452） | 重点检查并更新 `SUPPTU.QNAM` 与 Define-XML VLM |
| 新增/明晰 Assumptions | 基础识别与分裂 | 明确指示题（`TIND`/`NTIND`/`METIND`）、疾病复发相对位置（`DRCRLTLC`）、感兴趣部位（`LOCATION OF INTEREST`）与 `TUDTC` ISO 格式细化 | 复核复发/辅助治疗/淋巴瘤项目映射 |
| 受控术语 | 旧版 CT | `(TUTESTCD)`/`(TUTEST)`/`(TUIDRS)`/`(MEDEVAL)` 更新 | 核对 `TUIDRS`（`C123650`）等最新提交值 |

---

## 10. IG v3.4 原文页码速查

| 章节 / 内容 | PDF 页码 |
|---|---|
| 6.3.12 Tumor/Lesion Domains 总述 | p.344 |
| 6.3.12.1 TU Description & Specification（31 变量） | p.344–346 |
| TU Assumptions 1–13（含 Split / LOI / Indicator / Recurrence / `TUPREVIR`） | p.346–349 |
| 6.3.12.3 Example 1（PVI 非癌性病灶 + SUPPTU） | p.353–354 |
| 6.3.12.3 Example 2（RECIST 1.1 分裂 + SUPPTU `TUPREVIR`） | p.354 |
| 6.3.12.3 Example 3（BICR `RADIOLOGIST 1` + 新病灶） | p.356 |
| Appendix E 修订记录（取消域版本 / SUPP 前缀规则） | p.452–453 |

---

## 11. 自测题（6 道，点击展开核对答案）

> [!question]- Q1：为什么 TU 规范表中没有 `TUSTRESN` 和 `TUSTRESU`？
> **答案**：TU 只记录病灶的**分类识别结果**（`TARGET`、`NON-TARGET`、`NEW`、`LOCATION OF INTEREST`、`LOCAL/DISTANT` 等）或指示题（`Y`/`N`），不包含连续数值测量与单位。病灶的定量尺寸（如直径 mm、体积）一律放入 [[TR_肿瘤结果]]。

> [!question]- Q2：某受试者基线靶病灶 `T04` 在第 6 周分裂成两个独立病灶，在 TU 中应如何处理？
> **答案**：**保留原父记录 `T04` 不动**，新增两条记录：`TULNKID = T04.1` 和 `T04.2`，`TUTESTCD = TUSPLIT`、`TUTEST = Tumor Split`、`TUORRES = TUSTRESC = TARGET`，并用 `TUGRPID = T04` 关联父病灶。

> [!question]- Q3：SDTMIG v3.4 中，记录“该病灶既往是否接受过放疗”以及“放疗后是否进展”的 `SUPPTU.QNAM` 应写什么？
> **答案**：应写为 **`TUPREVIR`**（Previously Irradiated）和 **`TUPREISP`**（Irradiated then Subsequent Progression）。相比 v3.3 的旧名，v3.4 已按附录 E 规则统一加上了 `TU` 域前缀。

> [!question]- Q4：如果某研究 CRF 没有收集“受试者基线是否有靶病灶”这道题，程序员能不能自己根据 TU 记录派生一条 `TUTESTCD = TIND`？
> **答案**：**不能**。IG v3.4 Assumption 9 明确规定：*"If indicator questions are not collected, do not introduce them into TU."*

> [!question]- Q5：在同时包含研究者（Investigator）和独立盲态评审（BICR）数据的 TU 数据集中，`TUEVAL` 和 `TUACPTFL` 有哪些硬性要求？
> **答案**：① 一旦包含独立评审数据，**`TUEVAL` 整列不得有空值**，研究者记录必须显式填 `INVESTIGATOR`；② `TUEVALID` 有值时 `TUEVAL` 必须同时有值；③ **`TUACPTFL` 只能由独立评审方给出，严禁申办方自行派生**。

> [!question]- Q6：在辅助乳腺癌研究中，如何表达受试者在肝和右侧乳腺出现了疾病复发？
> **答案**：使用 `TUTESTCD = DRCRLTLC`（`Disease Recurrence Relative Location`）：肝复发记录填 `TUORRES = DISTANT`、`TULOC = LIVER`；右侧乳腺（原发左侧）填 `TUORRES = CONTRALATERAL`、`TULOC = BREAST`、`TULAT = RIGHT`，并用 `TUREFID` 对应 [[PR_操作与程序]] 中的影像检查记录。

---

## 相关笔记

- [[00_SDTM教程总索引]]
- [[CT_肿瘤与疗效_TU_TR_RS]]
- [[TR_肿瘤结果]]
- [[RS_疾病反应与临床分类]]
- [[DM_人口学]]
- [[SV_受试者访视]]
- [[PR_操作与程序]]
- [[LB_实验室检查]]
- [[SUPP_补充限定]]
- [[RELREC_记录关系]]
- [[09_DefineXML与Pinnacle21]]
- [[10_版本差异_v3.3与v3.4]]
