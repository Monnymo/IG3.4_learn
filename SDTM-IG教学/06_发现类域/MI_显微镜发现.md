---
title: MI 显微镜发现（Microscopic Findings）
tags:
  - SDTM
  - SDTMIG34
  - 发现类
  - MI
category: 发现类域
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
related:
  - "[[00_SDTM教程总索引]]"
  - "[[MB_微生物学样本]]"
  - "[[LB_实验室检查]]"
  - "[[TU_肿瘤识别]]"
  - "[[TR_肿瘤结果]]"
  - "[[SUPP_补充限定]]"
created: 2026-12-06
---

# MI 显微镜发现（Microscopic Findings）

> 一句话：MI 装的是“把组织放到显微镜下（常常还染了色）看到的结果”——组织病理、免疫组化、细胞学评分；它不是微生物培养（[[MB_微生物学样本]]），也不是血/尿里细胞计数的常规化验（[[LB_实验室检查]]）。
>
> 读者定位：零基础。读完能看懂 MI 的 spec、能判断一个病理/免疫组化结果该进 MI 还是 LB/MB、能正确拆出 `MITESTCD` + `MITSTDTL` + `MIGRPID` 这组“生物标志物三件套”。

分类：发现类域 ｜ 总索引：[[00_SDTM教程总索引]] ｜ 相关：[[MB_微生物学样本]]、[[LB_实验室检查]]、[[TU_肿瘤识别]]、[[TR_肿瘤结果]]、[[SUPP_补充限定]]、[[RELREC_记录关系]]

---

## 1. 用途与适用场景

MI（Microscopic Findings）属于 **Findings（发现类）**，承载**组织样本的显微镜检查和组织病理学发现**。原文定义很直接：contains histopathology findings and microscopic evaluations。典型场景：

- 肿瘤组织的病理诊断：良性/恶性、组织学类型；
- 免疫组化（IHC）：HER2、ER/PR、BRCA1、TTF1、PD-L1 等；
- 特殊染色：Crystal Violet、Safranin、Trypan Blue、Propidium Iodide 等；
- 染色结果的半定量评分：反应评分（Reaction Score）、染色强度（Stain Intensity）、H-Score、阳性细胞百分比；
- 骨髓、皮肤、肝、肾等组织活检的显微镜描述。

**什么时候用 MI**：

- 检查对象是**组织（TISSUE）**，需要制片、染色、显微镜/病理医生判读；
- 结果是**病理学/细胞学**的性质（malignant/benign、染色评分、细胞百分比）。

**什么时候不用 MI**：

- **血液、尿液等体液里的细胞计数/形态**：原文明确说，这类“fluid specimens such as blood or urine”的细胞检查按 lab test 处理，进 [[LB_实验室检查]]。
- **微生物培养、鉴定、病毒载量** → [[MB_微生物学样本]]；药敏 → [[MS_微生物药敏]]。
- **影像学看到的肿块大小/位置** → [[TU_肿瘤识别]]（识别病灶）和 [[TR_肿瘤结果]]（测量/评估）；MI 是“取到组织后在显微镜下看”，不是影像。
- **手术/活检操作本身** → [[PR_操作与程序]]；MI 只记录操作得到的病理结果。

> **零基础提示：MI 与 LB 最容易混。**
> 同样是“显微镜下看细胞”，关键看**样本是什么**：
> - 血、尿、脑脊液等**体液**里的细胞计数/分类 → LB；
> - 取出来的**组织块**做成切片、染色、由病理医生判读 → MI。
> 另一个判断法：报告来自“检验科/血液科实验室”多半是 LB；来自“病理科”的多半是 MI。

---

## 2. 数据集结构

| 项目 | 内容 |
|---|---|
| 所属类别 | Findings（发现类） |
| 数据集文件 | `mi.xpt` |
| 数据集 Label | Microscopic Findings — Findings |
| 结构（one record per …） | **One record per finding per specimen per subject**（每个受试者、每个样本、每项显微镜发现一行） |
| Key | `STUDYID, USUBJID, MISEQ`；业务上常用 `USUBJID + MISPEC + MITESTCD + MITSTDTL + MIDTC` 识别 |
| 是否有 `--SEQ` | **有**，`MISEQ`，Req |
| 典型记录量级 | 肿瘤研究每个受试者几条到几十条；一个生物标志物可按染色强度/百分比拆成多条 |
| 排序 | 通常按 `USUBJID, MIDTC, MITESTCD, MITSTDTL, MISEQ` |
| 变量前缀 | `MI` |

**一句话判断“什么进、什么不进”**：主题是“组织切片在显微镜下的病理/染色发现”，进 MI；主题是“体液细胞计数”进 LB，“微生物”进 MB，“影像病灶”进 TU/TR。

**结构上的关键点**：

1. `MISPEC` 在 MI 是 **Req**（不是 Perm），每条记录都必须说明样本类型（`TISSUE`、`BLOOD`、`BONE MARROW` 等）。
2. 一个生物标志物往往不是一行，而是“反应评分、染色强度、复合评分”多行，用同一个 `MIGRPID` 串起来，用 `MITSTDTL` 区分。
3. `MISEQ` 只保证唯一，不表达业务顺序；业务顺序用 `MIGRPID` + `MITSTDTL` + `MISEQ` 组合表达。

---

## 3. 变量逐个说明

按原文规范表顺序，全部 37 个变量逐一列出，`Perm` 变量不省略。

### 3.1 标识类（Identifier）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| STUDYID | Study Identifier | Char | Identifier | Req | 研究编号 | 全研究统一 |
| DOMAIN | Domain Abbreviation | Char | Identifier | Req | 固定值 `MI` | 本域缩写 |
| USUBJID | Unique Subject Identifier | Char | Identifier | Req | 全研究唯一 | 与 DM 一致 |
| MISEQ | Sequence Number | Num | Identifier | Req | 正整数 | 受试者内唯一 |
| MIGRPID | Group ID | Char | Identifier | Perm | 自由文本 | 把同一生物标志物的多行（反应评分/强度/复合评分）编组 |
| MIREFID | Reference ID | Char | Identifier | Perm | 样本编号 | 内部/外部样本标识，如病理号、条码号 |
| MISPID | Sponsor-Defined Identifier | Char | Identifier | Perm | 申办方编号 | CRF 行号或实验室系统行标识 |

### 3.2 主题与分组类（Topic / Synonym / Record / Grouping Qualifier）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| MITESTCD | Microscopic Examination Short Name | Char | Topic | Req | `(MITSCD)` | 显微镜检查短名，≤8 字符，如 `HER2`、`BRCA1`、`TTF1` |
| MITEST | Microscopic Examination Name | Char | Synonym Qualifier | Req | `(MITS)` | 对应全名，≤40 字符，如 `Human Epidermal Growth Factor Receptor 2` |
| MITSTDTL | Microscopic Examination Detail | Char | Record Qualifier | Perm | `(MIFTSDTL)` | 说明具体看的是哪个属性：`Reaction Score`、`Stain Intensity Score`、`Composite Score`、`H-Score`、某强度细胞百分比等 |
| MICAT | Category for Microscopic Finding | Char | Grouping Qualifier | Perm | `*` | 记录大类 |
| MISCAT | Subcategory for Microscopic Finding | Char | Grouping Qualifier | Perm | `*` | 对 `MICAT` 的再细分 |

> 注意 `MITSTDTL` 在 MI 的角色是 **Record Qualifier**（在 MB 里 `MBTSTDTL` 是 Variable Qualifier），这是原文的差异，写 define 时不要照抄 MB 的角色。

### 3.3 结果类（Result Qualifier）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| MIORRES | Result or Finding in Original Units | Char | Result Qualifier | Exp | 原始文本/数值 | 原始病理报告值，如 `0`、`2+`、`STRONG`、`25` |
| MIORRESU | Original Units | Char | Variable Qualifier | Perm | `(UNIT)` | `MIORRES` 的原始单位，如 `%` |
| MISTRESC | Character Result/Finding in Std Format | Char | Result Qualifier | Exp | 标准化文本 | 标准化后的字符结果 |
| MISTRESN | Numeric Result/Finding in Standard Units | Num | Result Qualifier | Perm | 数值 | 结果是数值时从 `MISTRESC` 复制；`2+`、`STRONG` 这类留空 |
| MISTRESU | Standard Units | Char | Variable Qualifier | Perm | `(UNIT)` | `MISTRESC`/`MISTRESN` 的标准单位 |
| MIRESCAT | Result Category | Char | Variable Qualifier | Perm | 如 `MALIGNANT`、`BENIGN` | 结果分类；肿瘤病理常用 |
| MISTAT | Completion Status | Char | Record Qualifier | Perm | `(ND)`：`NOT DONE` 或空 | 检查未做/结果缺失时填 `NOT DONE`；有结果时必须空 |
| MIREASND | Reason Not Done | Char | Record Qualifier | Perm | 自由文本 | 如 `SAMPLE AUTOLYZED`、`SPECIMEN LOST` |
| MINAM | Laboratory/Vendor Name | Char | Record Qualifier | Perm | 自由文本 | 出报告的实验室/病理科/供应商 |

### 3.4 样本与方法类（Record / Variable Qualifier）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| MISPEC | Specimen Material Type | Char | Record Qualifier | Req | `(SPECTYPE)` | 样本类型，如 `TISSUE`、`BLOOD`、`BONE MARROW`；**必填** |
| MISPCCND | Specimen Condition | Char | Record Qualifier | Exp | `(SPECCOND)` | 样本状态，如 `AUTOLYZED` |
| MILOC | Specimen Collection Location | Char | Record Qualifier | Perm | `(LOC)` | 采集部位，如 `LUNG`、`BREAST`、`KNEE JOINT` |
| MILAT | Specimen Laterality within Subject | Char | Variable Qualifier | Perm | `(LAT)` | 左侧/右侧/双侧 |
| MIDIR | Specimen Directionality within Subject | Char | Variable Qualifier | Perm | `(DIR)` | 方向，如 `DORSAL`、`PROXIMAL` |
| MIMETHOD | Method of Test or Examination | Char | Record Qualifier | Perm | `(METHOD)` | 方法/染色，如 `IHC`、`Crystal Violet`、`Safranin`、`Trypan Blue`、`Propidium Iodide` |

### 3.5 标志与评估者类（Record Qualifier）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| MILOBXFL | Last Observation Before Exposure Flag | Char | Record Qualifier | Exp | `(NY)`：`Y` 或空 | 暴露前最后一次非缺失观测 |
| MIBLFL | Baseline Flag | Char | Record Qualifier | Perm | `(NY)`：`Y` 或空 | 基线标志；为向后兼容保留，统计基线以 ADaM 为准 |
| MIEVAL | Evaluator | Char | Record Qualifier | Perm | `(EVAL)` | 评估者角色，如 `PATHOLOGIST`、`PEER REVIEW`、`SPONSOR PATHOLOGIST` |

### 3.6 时间类（Timing）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| VISITNUM | Visit Number | Num | Timing | Exp | 数值 | 访视编号 |
| VISIT | Visit Name | Char | Timing | Perm | 方案访视名 | 访视名称 |
| VISITDY | Planned Study Day of Visit | Num | Timing | Perm | 整数 | 计划研究日 |
| TAETORD | Planned Order of Element within Arm | Num | Timing | Perm | 整数 | 该评估所处元素在臂内的计划顺序 |
| EPOCH | Epoch | Char | Timing | Perm | `(EPOCH)` | 样本采集所属试验阶段 |
| MIDTC | Date/Time of Specimen Collection | Char | Timing | Exp | ISO 8601 | **样本采集**日期时间 |
| MIDY | Study Day of Specimen Collection | Num | Timing | Perm | 整数，无 0 | 相对 `RFSTDTC` 的研究日 |

### 3.7 易混变量补充

- **`MITESTCD` vs `MITSTDTL`**：`MITESTCD` 是“查哪个标志物/检查”（HER2、BRCA1），`MITSTDTL` 是“看这个标志物的哪个属性”（反应评分、染色强度、H-Score、某强度细胞百分比）。同一 `MITESTCD` 可以有多条 `MITSTDTL`。
- **`MIGRPID` vs `MISEQ`**：`MIGRPID` 把同一标志物的多行绑成一个逻辑组；`MISEQ` 只是唯一序号。派生复合评分时，靠 `MIGRPID` 让审阅者知道“这几行是一套”。
- **`MIORRES` / `MISTRESC` / `MISTRESN`**：`2+`、`STRONG` 这类只能到 `MISTRESC`；`3`、`25`、`110` 这类数值才进 `MISTRESN`。派生评分（Composite Score、H-Score）通常 `MIORRES` 为空，值放在 `MISTRESC`/`MISTRESN`。
- **`MISPEC` 是 Req**：MI 不能像某些域那样把样本类型留空；没有样本类型就无法解释病理结果。
- **`MIBLFL` 与 `MILOBXFL`**：前者是基线，后者是暴露前最后观测，定义不同。原文 Assumptions 把 `--BLFL` 列为“一般不用于 MI”，但规范表确实有 `MIBLFL`（Exp）；建列按规范表，填充按项目基线定义。
- **示例里的 `MIDRVFL`/`MIDRVL` 陷阱**：原文 MI 示例表头出现过 `MIDRVFL`、`MIDRVL`，但 v3.3 MI 规范表中**没有** `MIDRVFL`，Assumptions 还明确 `--DRVFL` 一般不用。建数据集时不要照抄示例列；派生记录的信息放 define 或 [[SUPP_补充限定]]。
- **`MIEVAL`**：只有主观评估（病理医生判读）才填；纯机器读数/派生值不填。
- **一般不用于 MI 的限定词**：原文列出 `--POS`、`--MODIFY`、`--ORNRLO`、`--ORNRHI`、`--STNRLO`、`--STNRHI`、`--STNRC`、`--NRIND`、`--LEAD`、`--CSTATE`、`--FAST`、`--DRVFL`、`--LLOQ`、`--ULOQ` 一般不用；`MIBLFL` 是规范表明确保留的例外，建列按规范表。

---

## 4. 关键派生规则

1. **记录何时创建**：每份组织样本、每项显微镜检查、每个发现建一条记录。同一标志物拆成反应评分、染色强度、复合评分时，分别建行，用 `MIGRPID` 编组。
2. **`MISPEC` 必填**：所有 MI 记录都要有样本类型；常见 `TISSUE`，骨髓活检 `BONE MARROW`。体液细胞学若按 lab test 处理，应改放 LB，而不是把 `MISPEC=BLOOD` 硬塞进 MI。
3. **`MITESTCD`/`MITEST` 映射**：生物标志物用标志物名（`HER2`、`BRCA1`、`TTF1`），特殊染色/检查用检查名。`MITESTCD` ≤8 字符，只能用字母/数字/下划线，且不能以数字开头。
4. **`MITSTDTL` 的拆法**：
   - 反应评分 → `Reaction Score`；
   - 染色强度 → `Stain Intensity Score`（原始可能是 `Absent`/`Mild`/`Moderate`/`Strong`，标准值可能是 0–3）；
   - 复合评分 → `Composite Score`；
   - H-Score → `H-Score`（0–300）；
   - 各强度细胞百分比 → `The percentage of cells with 0 intensity of staining` 这类描述。
5. **结果三件套**：`MIORRES` 保留原始报告；`MISTRESC` 标准化（如 `STRONG` 对应 `3`）；`MISTRESN` 只在数值时填。百分比结果单位 `%` 同时填 `MIORRESU`/`MISTRESU`。
6. **派生评分**：复合评分 = 反应评分 × 染色强度；H-Score = Σ（各强度百分比 × 强度分值）。派生行 `MIORRES` 留空，`MISTRESC`/`MISTRESN` 填派生值；因为规范表没有 `MIDRVFL`，派生说明写进 define/SUPP，不要自创变量。
7. **`MIRESCAT`**：肿瘤病理按 `MALIGNANT`/`BENIGN` 分类；同一 `MITESTCD` 的不同记录可以有不同的 `MIRESCAT`，但必须与结果逻辑一致。
8. **`MISTAT`/`MIREASND`**：样本自溶、丢失、无法判读时，建记录并填 `MISTAT=NOT DONE` + 原因；此时结果变量全空。
9. **`MIMETHOD`**：IHC、特殊染色、原位杂交等方法要写清楚；同一标志物用不同方法检测时，`MIMETHOD` 是区分记录的关键之一。
10. **`MILOC`/`MILAT`/`MIDIR`**：解剖部位必尽量填；左右成对器官（乳腺、肺、肾）必须用 `MILAT` 区分，否则两条记录无法解释。
11. **`MIBLFL`/`MILOBXFL`**：按 `USUBJID + MITESTCD + MITSTDTL + MISPEC + MILOC` 分组，暴露前最后一条非缺失值置 `MILOBXFL=Y`；基线按 SAP 定义置 `MIBLFL=Y`，同组一般只有一条。
12. **`MIDTC` 与 `MIDY`**：`MIDTC` 是样本采集时间，不是出报告时间；`MIDY = MIDTC - RFSTDTC`，无 0，日期不完整不计算。
13. **亚细胞定位**：如“细胞核/细胞质染色”没有标准变量，放 SUPP--（`QNAM=MISCELOC`），用 `IDVAR=MIGRPID` 关联到对应组。

**把一份 IHC 报告拆成 MI 行，可以按下面四步走**：

1. 确定 `MITESTCD`/`MITEST`：报告测的是 HER2 就写 HER2，是 BRCA1 就写 BRCA1；不要把“IHC”当测试名，IHC 是 `MIMETHOD`。
2. 确定 `MITSTDTL`：报告里的“反应评分”“染色强度”“阳性细胞百分比”“H-Score”“复合评分”各自成行，因为它们回答的是同一标志物的不同属性。
3. 确定 `MIGRPID`：同一份切片、同一个标志物的所有属性行用同一个组 ID；如果同一受试者左右乳各取一份组织，则左右各自一组，不能合并。
4. 确定结果落点：`2+`、`STRONG` 这类字符结果只到 `MISTRESC`；百分比、评分、H-Score 这类数值同时进 `MISTRESN`；派生行把 `MIORRES` 留空。这样拆出来的 MI 既能被程序汇总，也能让病理医生逐行核对。

另外，`MIRESCAT` 不要拿来装自由度太大的分类；肿瘤病理最常用 `MALIGNANT`/`BENIGN`。如果报告写的是“阳性”，优先用 `MISTRESC` 表达，不要为了填 `MIRESCAT` 而自造 CT 值。

---

## 5. 与其他域的关系

- **与 [[DM_人口学]]**：`USUBJID`、`STUDYID` 必须一致；`MIDY`、`VISITDY`、`EPOCH` 以 DM 的 `RFSTDTC` 为基准；`MILOBXFL` 以 `RFXSTDTC` 为界。
- **与 [[MB_微生物学样本]]**：MB 是“微生物培养/鉴定”，MI 是“组织病理/显微镜”。组织切片里看到真菌/抗酸杆菌等，若主题是“微生物鉴定”可放 MB；若主题是“组织病理形态”放 MI。两者都可能来自同一份组织样本，用 `--REFID` 或 RELREC 关联。
- **与 [[LB_实验室检查]]**：体液（血、尿、脑脊液）的细胞计数/分类放 LB；组织切片放 MI。这是原文明确划出的边界。
- **与 [[TU_肿瘤识别]] / [[TR_肿瘤结果]]**：TU 负责“识别有哪些病灶”，TR 负责“病灶怎么测量/评估”；MI 负责“取到组织后显微镜下是什么”。三者常在同一肿瘤研究中并用，但不要互相替代。
- **与 [[PR_操作与程序]]**：活检、穿刺、手术等操作放 PR；MI 记录操作得到的病理结果。需要精确对应时用 [[RELREC_记录关系]]。
- **与 [[SUPP_补充限定]]**：亚细胞定位（核/质/膜）、染色平台细节、病理报告原文等非标信息放 SUPP--；MI 本身只保留标准变量。
- **与 [[RELREC_记录关系]]**：同一组织块同时产生 MI、MB、PF 记录，或 MI 需要与 PR/影像精确配对时使用；能靠 `--REFID` 唯一对应时可不建。
- **与 [[RS_疾病反应与临床分类]]**：MI 提供病理证据，RS 做整体反应/分类判断；不要把 RS 的总体结论塞进 MI。

**在肿瘤研究里，MI 常常不是孤立存在的**：同一份活检组织可能先由病理科出 MI（HER2、PD-L1 等），再由中心实验室出配套的分子检测；影像侧的病灶识别/测量在 TU/TR，疗效的总体判断在 RS。写 spec 时要把“组织从哪来（PR/样本 ID）、显微镜下是什么（MI）、影像上多大（TU/TR）、总体疗效如何（RS）”四条线分开，不能因为都叫“肿瘤评估”就混在一个域里。

如果同一受试者有多份样本（穿刺、手术切除、转移灶活检），`MIREFID` 必须能区分样本；`MILOC`/`MILAT` 要跟着样本走，不能把原发灶的部位套到转移灶上。审阅者常常就是靠 `MIREFID + MILOC + MIDTC` 判断“这是不是同一份组织”。

---

## 6. 完整示例记录

下面演示一名乳腺癌受试者（`ABC-001-001`）在同一份组织样本上的 HER2 与 BRCA1 结果：HER2 反应评分、BRCA1 反应评分/染色强度/复合评分。

| STUDYID | DOMAIN | USUBJID | MISEQ | MIGRPID | MIREFID | MITESTCD | MITEST | MITSTDTL | MIORRES | MIORRESU | MISTRESC | MISTRESN | MISTRESU | MIRESCAT | MISPEC | MILOC | MILAT | MIMETHOD | MIEVAL | VISITNUM | MIDTC | MIDY |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| ABC-001 | MI | ABC-001-001 | 1 | 1 | P-0001 | HER2 | Human Epidermal Growth Factor Receptor 2 | Reaction Score | 2+ | | 2+ | | | POSITIVE | TISSUE | BREAST | LEFT | IHC | PATHOLOGIST | 1 | 2024-03-05 | 5 |
| ABC-001 | MI | ABC-001-001 | 2 | 2 | P-0001 | BRCA1 | Breast Cancer Susceptibility Gene 1 | Reaction Score | 2 | | 2 | 2 | | | TISSUE | BREAST | LEFT | IHC | PATHOLOGIST | 1 | 2024-03-05 | 5 |
| ABC-001 | MI | ABC-001-001 | 3 | 2 | P-0001 | BRCA1 | Breast Cancer Susceptibility Gene 1 | Stain Intensity Score | STRONG | | 3 | 3 | | | TISSUE | BREAST | LEFT | IHC | PATHOLOGIST | 1 | 2024-03-05 | 5 |
| ABC-001 | MI | ABC-001-001 | 4 | 2 | P-0001 | BRCA1 | Breast Cancer Susceptibility Gene 1 | Composite Score | | | 6 | 6 | | | TISSUE | BREAST | LEFT | IHC | | 1 | 2024-03-05 | 5 |
| ABC-001 | MI | ABC-001-001 | 5 | 3 | P-0002 | TTF1 | Thyroid Transcription Factor 1 | H-Score of staining | | | 110 | 110 | | | TISSUE | LUNG | RIGHT | IHC | PATHOLOGIST | 1 | 2024-03-05 | 5 |

**这个例子在演示什么**：

- 行 1：HER2 反应评分 `2+` 是字符结果，`MISTRESN` 为空；`MIRESCAT=POSITIVE`。
- 行 2–4：BRCA1 的三行用 `MIGRPID=2` 编组；反应评分 2、强度 `STRONG` 标准为 3、复合评分 6（派生行 `MIORRES` 为空）。
- 行 5：TTF1 的 H-Score 是数值，`MISTRESN=110`；`MIORRES` 为空（派生值）。
- 所有行 `MISPEC=TISSUE`（Req），`MIDTC=2024-03-05`，`RFSTDTC=2024-03-01`，故 `MIDY=5`。

---

## 7. 常见错误与 Pinnacle 21 常报问题

1. **`MISPEC` 为空**：MI 的 `MISPEC` 是 Req，P21 会直接报缺失；很多项目从 LB 习惯里带过来把样本类型留空。
2. **把体液细胞计数放进 MI**：血/尿细胞学按原文应进 LB；P21 不会识别“业务错域”，但审阅者会质疑。
3. **把微生物培养放进 MI**：菌名、培养结果应在 MB；MI 只做组织病理。
4. **`MITESTCD` 超过 8 字符或含非法字符**：如 `HER2PROTEIN`、`P53-MUT`。
5. **`MITEST` 超过 40 字符**：长名称被截断。
6. **`MITSTDTL` 角色写错**：在 define 里把 MI 的 `MITSTDTL` 写成 Variable Qualifier（照抄 MB），与原文 Record Qualifier 不一致。
7. **`2+` 塞进 `MISTRESN`**：非数值进入 Num 变量，导致类型/解析错误。
8. **派生评分 `MIORRES` 也填了值**：复合评分/H-Score 是派生值，`MIORRES` 应为空；否则审阅者无法区分“实测”与“算出来”。
9. **`MISTAT=NOT DONE` 但 `MIORRES` 有值**：完成状态与结果矛盾。
10. **左右部位没填 `MILAT`**：乳腺/肺/肾等成对器官出现两条同 `MITESTCD`、同 `MITSTDTL` 的记录却无法区分。
11. **`MIDTC` 填成报告日期**：`MIDTC` 是样本采集时间；报告日期不是 SDTM 标准变量。
12. **`MIDY` 出现 0 或日期不完整硬算**：`MIDTC=RFSTDTC` 应为 1；部分日期不计算。
13. **自创 `MIDRVFL`**：原文示例有该列，但规范表没有；P21 会报“变量不在标准中”。
14. **`MIBLFL` 同组多个 `Y`**：同一 `USUBJID + MITESTCD + MITSTDTL + MISPEC + MILOC` 只能有一个基线。
15. **`MIEVAL` 填了机器/派生记录**：`MIEVAL` 只用于主观评估者。
16. **`MIRESCAT` 与结果矛盾**：如结果为 `BENIGN` 却 `MIRESCAT=MALIGNANT`。

---

## 8. v3.4 与 v3.3 差异（对照）

- **MI 在 v3.4 未见结构性变化**：仍是“一发现一样本一行”，`MISPEC` 仍为 Req，`MITESTCD/MITEST/MITSTDTL` 的组织方式不变。
- v3.4 需要复核的是 CT 版本：`(MITSCD)`、`(MITS)`、`(MIFTSDTL)` 等 codelist 是否有新增/调整；以及 `MIBLFL` 的 Core 是否仍为 Exp（以 v3.4 原表为准）。
- 全项目级差异（MO 退役、GF/CP/BE/BS/RELSPEC 新增等）见 [[10_版本差异_v3.3与v3.4]]，与 MI 无直接结构关系。
- 若项目从 3.3 升 3.4，建议重点核对 `MITSTDTL` 的自由文本与 CT 映射，以及示例中“派生评分”的表达方式是否被新版接受。

---

## 相关笔记

- [[00_SDTM教程总索引]]
- [[03_域的分类与数据集结构]]
- [[04_变量角色与Core属性]]
- [[05_变量命名与派生规则]]
- [[06_日期时间与ISO8601]]
- [[07_受控术语与编码]]
- [[MB_微生物学样本]]
- [[MS_微生物药敏]]
- [[LB_实验室检查]]
- [[TU_肿瘤识别]]
- [[TR_肿瘤结果]]
- [[RS_疾病反应与临床分类]]
- [[PR_操作与程序]]
- [[DM_人口学]]
- [[SUPP_补充限定]]
- [[RELREC_记录关系]]
- [[09_DefineXML与Pinnacle21]]
- [[10_版本差异_v3.3与v3.4]]
