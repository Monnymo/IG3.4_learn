---
title: CP 细胞表型发现（Cell Phenotype Findings）
tags:
  - SDTM
  - SDTMIG34
  - 发现类
  - CP
category: 发现类域
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
related:
  - "[[00_SDTM教程总索引]]"
  - "[[DM_人口学]]"
  - "[[LB_实验室检查]]"
  - "[[BS_生物样本发现]]"
  - "[[BE_生物样本事件]]"
  - "[[GF_基因组学发现]]"
  - "[[IS_免疫原性样本评估]]"
  - "[[SUPP_补充限定]]"
  - "[[RELREC_记录关系]]"
created: 2026-12-06
---

# CP 细胞表型发现（Cell Phenotype Findings）

> 一句话：CP 是"按标志物给细胞分类并测量"的仓库——在单细胞或颗粒悬液里，用 CD3、CD4、CD19 这类标记把细胞分成不同的群，然后记录每个群的比例、计数或标志物表达强度，一个受试者、一份样本、一个时间点、一个检测项一行。
>
> 读者定位：零基础。读完能看懂流式细胞术/单细胞表型数据的 spec，分得清 `CPMRKSTR`、`CPSBMRKS`、`CPCSMRKS` 三个"标记字符串"，会用 `CPGATE`/`CPGATDEF` 表达门控，知道百分比、计数、荧光强度分别怎么落到 `CPORRES`/`CPSTRESC`/`CPSTRESN`，并能判断一份数据到底该进 CP 还是 LB、BS、GF、IS。
>
> 版本：SDTMIG v3.4（对应 SDTM v2.0）。CP 是 v3.4 新增域，v3.3 没有该域；差异对照见第 8 节。

分类：发现类域 ｜ 总索引：[[00_SDTM教程总索引]] ｜ 相关：[[DM_人口学]]、[[LB_实验室检查]]、[[BS_生物样本发现]]、[[BE_生物样本事件]]、[[GF_基因组学发现]]、[[IS_免疫原性样本评估]]、[[SUPP_补充限定]]、[[RELREC_记录关系]]

---

## 1. 用途与适用场景

CP（Cell Phenotype Findings）属于 **Findings（发现类）** 域，是 SDTMIG v3.4 新引入的域。它装的是这样一类数据：**在一份样本的单细胞悬液或颗粒悬液里，根据细胞表面或细胞内的标志物（marker）表达，判定每个细胞属于哪个谱系、哪个亚群、处于什么状态，然后给出这个群的测量结果。**

换成大白话：研究者把一管血送进流式细胞仪，机器把细胞一个一个"看"过去，按有没有 CD3、有没有 CD4 把细胞分堆，最后报告"T 细胞占淋巴细胞的 45.2%""辅助 T 细胞占白细胞 26.4%""CD69 阳性活化 T 细胞占 62.1%"。**这些"按标志物定义细胞群 + 测一个数"的结果，就是 CP。**

CP 回答的问题主要有六类：

1. **某个细胞群占多少**：T 细胞、B 细胞、NK 细胞、单核细胞、树突状细胞在白细胞或淋巴细胞中的比例（百分比、比值、分数）。
2. **某个细胞群的绝对数量**：如 B 淋巴细胞计数（`10^9/L`）。
3. **某个标志物的表达强度**：平均荧光强度（MFI）、阳性细胞百分比；例如 CD69、CD25、PD-1（CD279）的表达。
4. **这个群处于什么状态**：`CPCELSTA` 记录 `VIABLE`（活）、`APOPTOTIC`（凋亡）、`SENESCENT`（衰老）、`EXHAUSTED`（耗竭）、`ACTIVATED`（活化）、`PROLIFERATING`（增殖）等。
5. **这个群是怎么定义出来的**：`CPMRKSTR` 记录标记组合（如 `CD45+CD3+CD4+`），`CPGATE`/`CPGATDEF` 记录门控层级与门的定义，`CPBDAGNT`/`CPABCLID` 记录用了哪个抗体、哪个克隆号。
6. **在什么条件下测的**：`CPTSTCND`/`CPCNDAGT` 记录是否有刺激剂（如 PMA/IONOMYCIN）、是否加结合试剂等。

**什么时候用 CP：**

- 流式细胞术（flow cytometry）、质谱流式（mass cytometry / CyTOF）得到的免疫表型分群结果；
- 单细胞水平的蛋白标志物表型分析（不涉及基因序列本身）；
- 免疫组化/免疫荧光中对细胞群比例的判读（方法写在 `CPMETHOD`）；
- 细胞功能试验中按标志物读出的活化、增殖、凋亡比例；
- 靶点结合（target engagement）试验中，按标志物占用情况报告的结果（`CPCAT = TARGET ENGAGEMENT`）。

**什么时候不用 CP：**

- **常规血常规、生化、尿常规** → [[LB_实验室检查]]。检验科血细胞分析仪出的"白细胞分类（中性粒/淋巴/单核百分比）"属于常规血液学，进 LB；只有按标志物 panel 做免疫表型分群时才进 CP。
- **样本本身的属性与质量**（体积、外观、细胞总数、活率、无菌、支原体等） → [[BS_生物样本发现]]。BS 描述"这份样本是什么样"，CP 描述"样本里的细胞按标志物怎么分群"。
- **样本生命周期事件**（采集、处理、冻存、运输、销毁） → [[BE_生物样本事件]]。
- **基因序列、变异、融合、基因表达** → [[GF_基因组学发现]]。单细胞 RNA 测序得到的基因表达矩阵属于 GF；只有从单细胞实验里读出"某类细胞占比/标志物阳性率"时才是 CP。
- **免疫原性（ADA、中和抗体）** → [[IS_免疫原性样本评估]]。CP 不装抗药抗体滴度。
- **微生物培养、鉴定、药敏** → [[MB_微生物学样本]]、[[MS_微生物药敏]]。
- **病理形态学描述**（细胞形态、组织学分级） → [[MI_显微镜发现]] 等形态学域；CP 关注的是标志物定义的表型，不是镜下形态。

> **零基础提示：什么叫"细胞表型"？**
> 细胞表面有很多"身份牌"，学名叫标志物（marker），例如 CD3 是 T 细胞的牌子、CD19 是 B 细胞的牌子、CD4 是辅助 T 细胞的牌子。实验里给这些牌子染上不同颜色的荧光抗体，机器就能读出每个细胞举了哪些牌子。**"举了哪些牌子 + 各占多少"就是表型（phenotype）。** CP 域就是把这些观察结果按"一个细胞群 = 一条记录"存下来。

> **零基础提示：`CPMRKSTR` 里的加号减号怎么读？**
> `CD45+CD3+CD4+` 读作"表达 CD45、且表达 CD3、且表达 CD4 的细胞"；`CD45+CD3+CD4-` 读作"表达 CD45 和 CD3、但不表达 CD4 的细胞"。加号表示阳性（有表达），减号表示阴性（无表达）。**字符串里的标记组合必须与这条记录的 `CPTESTCD` 所指的细胞群一致**，否则审阅者无法判断这个百分比到底是在数哪一群细胞。

---

## 2. 数据集结构

| 项目 | 内容 |
|---|---|
| 所属类别 | Findings（发现类） |
| 数据集文件 | `cp.xpt`；数据量大时可按 `CPCAT` 或 `CPTSTPNL` 拆分（如 `cpimmuno.xpt`、`cpfunc.xpt`） |
| 数据集 Label | Cell Phenotype Findings |
| 结构（one record per …） | One record per test per specimen per timepoint per visit per subject（每个受试者每个访视每个时间点每份样本每个检测项一行） |
| Key | `STUDYID`、`USUBJID`、`CPTESTCD`、`CPSPEC`、`VISITNUM`、`CPTPTREF`、`CPTPTNUM` |
| 是否有 `--SEQ` | **有**，即 `CPSEQ`，Req，同一 `USUBJID` 内唯一 |
| 典型记录量级 | 大：一个 8–10 色流式 panel 通常产出十几个到几十个细胞群；若每份样本 20 群、每人 5 个访视、20 例受试者，就是 2000 行；多中心大研究可达数万行 |
| 排序 | 常按 `USUBJID`、`CPDTC`、`CPSPEC`、`CPTSTPNL`、`CPGATE`、`CPSEQ` |
| 变量前缀 | `CP` |
| 数据集版本声明 | `SDTMIGVER = 3.4`、`SDTMVER = 2.0` |

**Key 为什么这么长？** 因为 CP 的"唯一性"维度多：同一个受试者、同一份样本（`CPSPEC`）在同一个访视（`VISITNUM`）的同一个时间点（`CPTPTREF` + `CPTPTNUM`），可能测了多个检测项（`CPTESTCD`）。少任何一个维度，都可能出现两条"看起来一样"的记录，无法判断哪条是哪个群的哪个时间点。

**一句话判断"什么进 CP、什么不进"**：**结果是不是"按标志物表达定义出来的细胞群 + 一个测量值"？** 是，进 CP；只是样本质量/总量，进 BS；只是序列/基因表达，进 GF；只是常规化验，进 LB；只是抗体滴度，进 IS。

**关于拆分数据集**：CP 的记录量可能很大，常见按 `CPCAT`（免疫表型 / 细胞功能 / 靶点结合）或按 `CPTSTPNL`（panel）拆成多个物理文件。拆分时注意：

- 每个文件 `DOMAIN` 仍是 `CP`，变量集完全相同；
- 文件名可不同，但 define 中要写清拆分逻辑与每个文件的 Label；
- `CPSEQ` 在拆分文件内仍需唯一；若重新编号，要在 define 说明；
- 拆分不改变"一行一个检测项"的结构，`USUBJID` + `CPTESTCD` + `CPSPEC` + `CPDTC` 的跨文件一致性不能破。

---

## 3. 变量逐个说明

下面严格按 v3.4 规范表顺序列出 **全部 62 个变量**，`Perm` 变量一个不省。为便于阅读分六组，组内顺序与源表一致。**CP 是 v3.4 新增域，62 个变量全部为 v3.4 新增**，不存在"3.3 就有、3.4 保留"的旧变量。

### 3.1 标识类（Identifier，9 个）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| STUDYID | Study Identifier | Char | Identifier | Req | 研究编号 | 全研究统一的研究标识，与 DM 及其他所有域一致；跨研究合并时靠它区分 |
| DOMAIN | Domain Abbreviation | Char | Identifier | Req | 固定值 `CP` | 本域缩写；即使按 panel 拆成多个文件也仍是 `CP` |
| USUBJID | Unique Subject Identifier | Char | Identifier | Req | 全研究唯一 | 必须是 DM 中存在的受试者，格式通常是"研究号-站点-序号" |
| CPSEQ | Sequence Number | Num | Identifier | Req | 任意有效整数 | 域内序号，同一 `USUBJID` 内唯一；建议按样本、时间、检测项排序后编号，便于审阅 |
| CPGRPID | Group ID | Char | Identifier | Perm | 自由文本/编号 | 把同一次检测的相关记录串起来，例如同一次流式上机产出的全部细胞群共用一个组号 |
| CPREFID | Reference ID | Char | Identifier | Perm | 样本或实验内部标识 | 样本/实验参考 ID，用于回溯原始数据；建议与 [[BS_生物样本发现]]、[[BE_生物样本事件]] 的 `--REFID` 对齐 |
| CPSPID | Sponsor-Defined Identifier | Char | Identifier | Perm | 申办方自定义 | CRF 行号、实验室内部编号、LIMS 编号等 |
| CPLNKID | Link ID | Char | Identifier | Perm | 关联键 | 与 [[RELREC_记录关系]] 或其他域记录关联的键，例如同一管血在 LB 也有结果时用它对接 |
| CPLNKGRP | Link Group ID | Char | Identifier | Perm | 关联组键 | 一组关联记录共用的组键，例如一个 panel 的多条 CP 记录与一条 BS 样本记录 |

### 3.2 主题、同义与变量限定（6 个）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| CPTESTCD | Test or Examination Short Name | Char | Topic | Req | C181173（CPTESTCD） | 检测项短名，≤8 字符，来自"Cell Phenotyping Test Code"；一个代码代表"细胞群 + 测量类型"，如 `TLYCE`（T 淋巴细胞计数）、`TLHLE`（辅助 T 细胞/白细胞比）、`BLYCE`（B 淋巴细胞计数） |
| CPTEST | Name of Measurement, Test or Examination | Char | Synonym Qualifier | Req | C181174（CPTEST） | `CPTESTCD` 的可读名称，与之严格一一对应，如 `T-Lymphocytes`、`TLym Help/Leuk`；不能一个代码配两个名字 |
| CPSBMRKS | Sublineage Marker String | Char | Variable Qualifier | Perm | 标记表达式 | 定义"亚谱系"的标记组合，如 `CD45RA+CCR7+`（naive T 细胞）；只写表达模式，不写结果值 |
| CPCELSTA | Cell State | Char | Variable Qualifier | Perm | C181172（CELSTATE） | 细胞状态，取值如 `VIABLE`、`NON-VIABLE`、`APOPTOTIC`、`SENESCENT`、`EXHAUSTED`、`ACTIVATED`、`PROLIFERATING`、`NON-PROLIFERATING`；描述这群细胞处于什么生理状态 |
| CPCSMRKS | Cell State Marker String | Char | Variable Qualifier | Perm | 标记表达式 | 用来判定细胞状态的标记，如 `Ki-67`、`Annexin V`、`CD69`；与 `CPCELSTA` 配套，说明"凭什么说它是活化/凋亡" |
| CPTSTCND | Test Condition | Char | Variable Qualifier | Perm | C181175（TESTCOND） | 检测条件，如 `WITH STIMULATING AGENT`、`WITHOUT STIMULATING AGENT`、`SATURATED CONDITION WITH BINDING AGENT`；同一检测项在不同条件下结果不可混在一起 |

### 3.3 检测条件、门控与分组（10 个）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| CPCNDAGT | Test Condition Agent | Char | Record Qualifier | Perm | 试剂/刺激剂名称 | 检测条件里实际加入的试剂，如 `PMA`、`IONOMYCIN`、`LPS`；与 `CPTSTCND` 配套，说明"用什么刺激的" |
| CPBDAGNT | Binding Agent | Char | Record Qualifier | Perm | 靶标名称 | 结合试剂（抗体/探针）识别的靶标，如 `CD3`、`CD4`、`CD19`；回答"这条结果是靠哪个标志物的抗体读出来的" |
| CPABCLID | Antibody Clone Identifier | Char | Record Qualifier | Perm | 克隆号 | 抗体克隆标识，如 `UCHT1`（CD3）、`SK3`（CD4）、`SJ25C1`（CD19）；不同克隆的结合特性不同，结果不可直接比较，必须记录 |
| CPMRKSTR | Marker String | Char | Record Qualifier | Exp | 标记表达式 | 本行结果对应细胞群的完整标记表达式，如 `CD45+CD3+CD4+`。**这是 CP 最关键的可追溯字段**：审阅者靠它判断你数的到底是哪一群细胞，必须与 `CPTESTCD` 的语义一致 |
| CPGATE | Gate | Char | Record Qualifier | Perm | 门名 | 门控层级中的节点名称，如 `All Events`、`Lymphocytes`、`CD3+`；同一 panel 内命名要统一，避免一处写 `Lymphs`、一处写 `Lymphocytes` |
| CPGATDEF | Gate Definition | Char | Record Qualifier | Perm | 门的判定规则 | 这个门是怎么画出来的，如 `FSC/SSC`、`CD45 vs SSC`、布尔组合；与 `CPGATE` 配套，让人能复现门控 |
| CPSPTSTD | Sponsor Test Description | Char | Record Qualifier | Perm | 自由文本 | 申办方对检测的详细描述，比 `CPTEST` 更细（可含 panel 名称、抗体组合、分析软件版本说明） |
| CPCAT | Category | Char | Grouping Qualifier | Perm | C181171（CPCAT） | 检测大类：`IMMUNOPHENOTYPING`（免疫表型）、`CELL FUNCTION`（细胞功能）、`TARGET ENGAGEMENT`（靶点结合）；是拆分数据集和汇总的主要依据 |
| CPSCAT | Subcategory | Char | Grouping Qualifier | Perm | 自由文本 | 大类下的细分，如 `T CELL SUBSETS`、`NK PANEL`、`MONOCYTE PANEL` |
| CPTSTPNL | Test Panel | Char | Grouping Qualifier | Perm | panel 名称 | 检测组合名，如同一管 8 色抗体 panel 的所有记录共用一个值；用于把"同一管、同一批抗体"的记录归组 |

### 3.4 结果类（13 个）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| CPORRES | Result or Finding in Original Units | Char | Result Qualifier | Exp | 原样结果，字符型 | 原始结果，如 `45.2`、`<0.01`、`POSITIVE`；按报告原样填写，不做换算，也不能因为"看起来是数字"就丢精度 |
| CPORRESU | Original Units | Char | Variable Qualifier | Perm | C71620（UNIT） | `CPORRES` 的单位，如 `%`、`10^9/L`、`MFI`、`cells/uL`；百分比结果必须写 `%` |
| CPRESSCL | Result Scale | Char | Record Qualifier | Perm | C177910（RSLSCLRS） | 结果尺度：`QUANTITATIVE`（定量）、`SEMI-QUANTITATIVE`（半定量）、`ORDINAL`（等级）、`NOMINAL`（名义）、`NARRATIVE`（叙述）；说明这个数是连续量还是分类量 |
| CPRESTYP | Result Type | Char | Record Qualifier | Perm | C179588（RESTYPRS） | 结果类型，如 `NUMBER FRACTION`（数量分数/比例）、`NUMBER CONCENTRATION`（数量浓度）、`RATIO`、`MEAN FLUORESCENCE INTENSITY` 类术语（以 CT 实际值为准）；回答"这个数在物理上是什么量" |
| CPCOLSRT | Collected Summary Result Type | Char | Record Qualifier | Perm | C177908（COLSTYP） | 当提交的是"供应商已汇总过的值"时标注汇总类型：`MEAN`、`MEDIAN`、`MINIMUM`、`MAXIMUM`、`STANDARD DEVIATION` 等；单次观测结果留空 |
| CPORNRLO | Reference Range Lower Limit in Orig Unit | Char | Variable Qualifier | Perm | 字符型 | 原单位下的参考范围下限，可带符号（如 `>5`）；细胞表型多数没有公认参考范围，没有就留空，不要编 |
| CPORNRHI | Reference Range Upper Limit in Orig Unit | Char | Variable Qualifier | Perm | 字符型 | 原单位下的参考范围上限，可带 `<` 等符号；同样只在该检测项确有参考范围时填 |
| CPSTRESC | Result or Finding in Standard Format | Char | Result Qualifier | Exp | 标准化字符结果 | 标准化后的字符结果：数值统一写法（百分比统一成 `45.2`，不要一半 `0.452`），定性结果统一同义词（`POS`/`POSITIVE` → `POSITIVE`）。**Exp，必须有值** |
| CPSTRESN | Numeric Result/Finding in Standard Units | Num | Result Qualifier | Perm | 数值 | 当 `CPSTRESC` 为纯数值时填入数值，便于统计。注意本域为 **Perm**：文字结果（如 `POSITIVE`）不填，不强制每个检测项都有数值 |
| CPSTRESU | Standard Units | Char | Variable Qualifier | Perm | C71620（UNIT） | `CPSTRESC`/`CPSTRESN` 的标准单位；全研究同类检测项应统一，如所有百分比都用 `%` |
| CPSTNRLO | Reference Range Lower Limit-Std Units | Num | Variable Qualifier | Perm | 数值 | 标准单位下的参考范围下限，必须是纯数值；只有连续型且确有参考范围时填 |
| CPSTNRHI | Reference Range Upper Limit-Std Units | Num | Variable Qualifier | Perm | 数值 | 标准单位下的参考范围上限，必须是纯数值；不能把 `<200` 这种带符号的字符串塞进来 |
| CPNRIND | Reference Range Indicator | Char | Variable Qualifier | Perm | C78736（NRIND） | 结果相对参考范围的位置：`NORMAL`、`HIGH`、`LOW`、`ABNORMAL`（另有 `HIGH NORMAL`、`LOW NORMAL`）；**不是临床意义**，临床意义用 `CPCLSIG` |

### 3.5 状态、来源与补充（12 个）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| CPSTAT | Completion Status | Char | Record Qualifier | Perm | C66789（ND） | 完成状态，只能填 `NOT DONE` 或留空；填 `NOT DONE` 表示这次检测没做成，结果类变量必须为空 |
| CPREASND | Reason Not Done | Char | Record Qualifier | Perm | 自由文本 | 未做原因，如 `SPECIMEN INSUFFICIENT`、`SPECIMEN HEMOLYZED`、`INSTRUMENT FAILURE`；必须与 `CPSTAT = NOT DONE` 配套 |
| CPNAM | Vendor Name | Char | Record Qualifier | Perm | 仪器/实验室/供应商名 | 执行检测的平台或实验室，如 `BD FACSCanto II`、`HEALTHY VOLUNTEER LAB`；跨平台结果不宜直接合并，需记录 |
| CPLOINC | LOINC Code | Char | Synonym Qualifier | Perm | LOINC | 检测项的 LOINC 编码；LOINC 词典名称/版本在 define 的外部 codelist 中声明 |
| CPSPEC | Specimen Type | Char | Record Qualifier | Perm | C78734（SPECTYPE） | 样本类型，如 `BLOOD`、`BONE MARROW`、`CSF`、`TISSUE`、`CELL PELLET`；**是 Key 之一**，同一次检测不同样本必须分开 |
| CPSPCCND | Specimen Condition | Char | Record Qualifier | Perm | C78733（SPECCOND） | 样本状况，如 `HEMOLYZED`、`CLOTTED`、`LIPEMIC`；异常样本的状况要如实记录，可能解释结果偏差 |
| CPMETHOD | Method of Test or Examination | Char | Record Qualifier | Perm | C85492（METHOD） | 检测方法，如 `FLOW CYTOMETRY`、`MASS CYTOMETRY`、`IMMUNOHISTOCHEMISTRY`；是实验手段，不是分析算法 |
| CPANMETH | Analysis Method | Char | Record Qualifier | Perm | 自由文本 | 数据分析/算法方法，如 `MANUAL GATING`、`AUTOMATED GATING`、`t-SNE`、`UMAP CLUSTERING`；回答"结果是怎么从原始事件里算出来的" |
| CPLOBXFL | Last Observation Before Exposure Flag | Char | Record Qualifier | Perm | C66742（NY） | 给药前最后一次观测标志，`Y` 或空；用于定义给药前基线，依赖 `RFXSTDTC` |
| CPBLFL | Baseline Flag | Char | Record Qualifier | Perm | C66742（NY） | 基线记录标志，`Y` 或空；正式基线分析通常在 ADaM 完成，这里仅作标识 |
| CPDRVFL | Derived Flag | Char | Record Qualifier | Perm | C66742（NY） | 派生记录标志；`Y` 表示该行不是直接测出来的，而是计算/汇总得到（如两个亚群比例相加、跨复孔取均值） |
| CPCLSIG | Clinically Significant, Collected | Char | Record Qualifier | Perm | C66742（NY） | 研究者判断的"是否有临床意义"，`Y`/`N`；**与 `CPNRIND` 不是一回事**，不要用参考范围指示代替临床判断 |

### 3.6 时间类（12 个）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| VISITNUM | Visit Number | Num | Timing | Perm | 访视编号 | 访视数值编号，**Key 之一**；同一时间点不同访视必须能区分 |
| VISIT | Visit Name | Char | Timing | Perm | 访视名称 | 方案定义的访视名，如 `SCREENING`、`WEEK 4` |
| VISITDY | Planned Study Day of Visit | Num | Timing | Perm | 计划研究日 | 以 `RFSTDTC` 为基准的计划访视日，来自试验设计 |
| TAETORD | Planned Order of Element within Arm | Num | Timing | Perm | 整数 | 该评估所在元素在臂内的计划顺序，用于按元素切分时间窗 |
| EPOCH | Epoch | Char | Timing | Perm | C99079（EPOCH） | 研究阶段，如 `SCREENING`、`TREATMENT`、`FOLLOW-UP` |
| CPDTC | Date/Time of Collection | Char | Timing | Exp | ISO 8601 datetime or interval | 样本采集日期/时间，**Exp 必须有值**；日期时间写法必须符合 ISO 8601 |
| CPDY | Study Day of Visit/Collection/Exam | Num | Timing | Perm | 整数，无 0 | 相对 `RFSTDTC` 的研究日；`CPDTC = RFSTDTC` 当天为 1，之前为负，不存在 0 |
| CPTPT | Planned Time Point Name | Char | Timing | Perm | 文本 | 计划时间点名称，如 `PRE-DOSE`、`2H POST DOSE`；与 `CPTPTNUM` 配对 |
| CPTPTNUM | Planned Time Point Number | Num | Timing | Perm | 整数 | 时间点数值编号，**Key 之一**；用于排序和唯一性，不能只写文本 |
| CPELTM | Planned Elapsed Time from Time Point Ref | Char | Timing | Perm | ISO 8601 duration | 相对参考点的计划经过时间，如 `PT2H`、`-PT15M`；`-` 表示参考点之前 |
| CPTPTREF | Time Point Reference | Char | Timing | Perm | 文本 | 时间点的参照事件，如 `DOSE 1`、`MEAL`；**Key 之一**，同一访视里多个时间点靠它区分 |
| CPRFTDTC | Date/Time of Reference Time Point | Char | Timing | Perm | ISO 8601 datetime or interval | `CPTPTREF` 所指参考点的实际日期/时间，如第 1 次给药时间；用于计算相对时间 |

### 3.7 易混变量补充说明

- **`CPTESTCD` vs `CPTEST`**：短名/长名一对，必须分别来自 C181173（CPTESTCD）和 C181174（CPTEST），且一一对应。`CPTESTCD` ≤8 字符；CP 的检测代码通常已经把"细胞群 + 测量类型"编进去了，例如 `TLYCE`（T 细胞计数）与 `TLHLE`（辅助 T 细胞/白细胞比）是不同的代码，不能混用。
- **`CPMRKSTR` vs `CPSBMRKS` vs `CPCSMRKS`**：三个都是"标记字符串"，但解决不同问题。`CPMRKSTR`（Exp）是**主群**的完整定义，必须与 `CPTESTCD` 对应；`CPSBMRKS` 是**亚谱系**的额外标记（在主群基础上再细分，如记忆/naive）；`CPCSMRKS` 是**细胞状态**的标记（如 `Ki-67` 判增殖、`Annexin V` 判凋亡），与 `CPCELSTA` 配套。三者不能互相顶替。
- **`CPORRES` vs `CPSTRESC` vs `CPSTRESN`**：三者仍是"原值 / 标准字符 / 标准数值"。`CPORRES` 按报告原样（`45.2`、`<0.01`、`POSITIVE`）；`CPSTRESC` 标准化后的字符；`CPSTRESN` 只在标准结果是纯数值时填。**与 LB 的差别**：LB 的 `LBSTRESN` 是 Exp，CP 的 `CPSTRESN` 是 Perm——CP 有大量定性/文本结果（如 `POSITIVE`、`NEGATIVE`），所以不强制有数值。
- **`CPORRESU` vs `CPSTRESU`**：原单位 vs 标准单位。若原报告用 `fraction`（0–1），标准单位用 `%`，则 `CPORRES = 0.452`、`CPORRESU = 1`（或 fraction 类单位），`CPSTRESC = 45.2`、`CPSTRESN = 45.2`、`CPSTRESU = %`。**全研究统一用 `%` 最省事，也最容易审阅。**
- **`CPRESSCL` vs `CPRESTYP` vs `CPCOLSRT`**：`CPRESSCL` 说"这个数的测量尺度"（定量/等级/名义）；`CPRESTYP` 说"这个数是什么物理量"（数量分数/数量浓度/比值/荧光强度）；`CPCOLSRT` 说"这个数是供应商汇总过的吗、怎么汇总的"（均值/中位数/…）。三者可以同时出现，也可能同时为空（项目可只填必要项）。
- **`CPGATE` vs `CPGATDEF`**：`CPGATE` 是门名（层级节点），`CPGATDEF` 是这个门的判定规则。例如 `CPGATE = Lymphocytes`、`CPGATDEF = CD45 vs SSC`。只写门名不写定义，别人无法复现；只写定义不写门名，无法表达层级。
- **`CPBDAGNT` vs `CPABCLID` vs `CPCNDAGT`**：`CPBDAGNT` 是抗体识别的靶标（CD4），`CPABCLID` 是抗体克隆号（SK3），`CPCNDAGT` 是检测条件中加入的刺激剂/试剂（PMA）。前两个描述"怎么识别细胞"，后一个描述"怎么处理样本"。
- **`CPMETHOD` vs `CPANMETH`**：`CPMETHOD` 是实验方法（`FLOW CYTOMETRY`），来自 C85492（METHOD）；`CPANMETH` 是数据分析方法（`MANUAL GATING`、聚类算法），自由文本。把算法写进 `CPMETHOD` 是常见错误。
- **`CPSTAT` vs `CPREASND`**：`CPSTAT` 只能 `NOT DONE` 或空；`CPREASND` 只在 `NOT DONE` 时填。有结果时两者都必须为空。
- **`CPNRIND` vs `CPCLSIG`**：`CPNRIND` 是"相对参考范围高/低/正常"，`CPCLSIG` 是"研究者判断有无临床意义"。两者都可能有值，但不能互相替代。
- **`CPSPEC` vs `CPSPCCND`**：`CPSPEC` 是样本类型（`BLOOD`），`CPSPCCND` 是样本状况（`HEMOLYZED`）。前者决定"这是什么样本"，后者描述"这份样本好不好"。

> **零基础提示：为什么 CP 的 Key 里有 `CPTPTREF` 和 `CPTPTNUM`？**
> 因为细胞表型常常"同一个访视、同一份样本、同一个检测项"要测好几次，比如给药前、给药后 2 小时、24 小时。如果只用 `USUBJID + CPTESTCD + CPSPEC + VISITNUM`，这三条记录就"撞车"了。`CPTPTREF`（参照事件，如 `DOSE 1`）加 `CPTPTNUM`（第几个时间点）把时间点维度补上，记录才能唯一。

---

## 4. 关键派生规则

1. **记录何时创建**：每份样本（`CPSPEC` + `CPREFID`）、每个时间点（`CPTPTREF`/`CPTPTNUM`）、每个可报告的检测项（`CPTESTCD`）建一条记录。一个 panel 报了 20 个细胞群就是 20 行；换一个访视再建一组。**没有结果就不要建空行**；确实做了但没出结果，用 `CPSTAT = NOT DONE` 表达。
2. **`CPTESTCD`/`CPTEST` 的映射**：把流式报告里的细胞群名称映射到 C181173/C181174。原则是"一个细胞群 + 一种测量类型 = 一个代码"，且全研究统一。`CD3+ T cells (% of lymphocytes)` 与 `CD3+ T cells (count)` 是两个不同代码，不能都塞进 `TLYCE`。自造代码（如 `CD4PCT`）会导致 CT 校验失败。
3. **`CPMRKSTR` 的派生**：按 `CPTESTCD` 的官方定义写出完整标记表达式。例如 `TLYCE`/`T-Lymphocytes` 对应 `CD45+CD3+`；`TLHLE`/`TLym Help/Leuk` 对应 `CD45+CD3+CD4+`；`TLCLY`/细胞毒 T 细胞比例对应 `CD45+CD3+CD8+`。标记顺序建议统一（先 CD45，再谱系标记，再亚群标记），大小写统一大写。
4. **亚谱系标记 `CPSBMRKS`**：当一条记录描述的是主群之下的亚群时填写，如 naive T 细胞填 `CD45RA+CCR7+`、记忆 T 细胞填 `CD45RO+`。它是对 `CPMRKSTR` 的补充，不是替代；若检测项本身就是亚群（`CPTESTCD` 已指向亚群），主串写全、`CPSBMRKS` 可只写区分性标记。
5. **细胞状态 `CPCELSTA` + `CPCSMRKS`**：按检测目的选 C181172 的值（`VIABLE`/`APOPTOTIC`/`ACTIVATED`/`EXHAUSTED`/`PROLIFERATING`/`SENESCENT`/`NON-VIABLE`/`NON-PROLIFERATING`），并把判定依据写进 `CPCSMRKS`（如 `Annexin V+PI-` 判早期凋亡、`Ki-67+` 判增殖、`CD69+` 判活化）。两者要能互相解释。
6. **门控 `CPGATE`/`CPGATDEF`**：按 vendor 软件输出的门控树逐级记录。建议 `CPGATE` 用简短的层级名（`All Events` → `Lymphocytes` → `CD3+`），`CPGATDEF` 写判定规则（`FSC/SSC`、`CD45 vs SSC`、`CD3+CD45+`）。同一条记录只写"最终所在的门"，不要把所有祖先门串成一长串。
7. **试剂与克隆 `CPBDAGNT`/`CPABCLID`**：`CPBDAGNT` 填抗体靶标（`CD4`），`CPABCLID` 填克隆号（`SK3`）。同一 panel 用多色抗体时，本行结果由哪个抗体读出就填哪个；多克隆混合检测则按主要判定抗体填，并在 `CPSPTSTD` 说明。
8. **检测条件 `CPTSTCND`/`CPCNDAGT`**：同一检测项在有/无刺激剂下结果完全不同，必须用 `CPTSTCND` 区分（`WITH STIMULATING AGENT` / `WITHOUT STIMULATING AGENT`），并把具体刺激剂写进 `CPCNDAGT`（`PMA`、`IONOMYCIN`）。这两个变量也为空时，默认按"无特殊条件"理解，不要在不同条件间复用同一批记录。
9. **`CPORRES` 的填写**：按 vendor/CRF 报告原样填字符。百分比保留原始小数位；低于检测限写 `<0.01`；定性写 `POSITIVE`/`NEGATIVE`；不要在这一步做任何换算，也不要为了"好看"四舍五入。
10. **`CPSTRESC` 的派生**：统一格式。数值型：统一精度、统一百分比口径（0.452 → `45.2`）；定性型：统一同义词（`POS`/`POS`/`POSITIVE` → `POSITIVE`）。`CPSTRESC` 是 Exp，不能留空（`CPSTAT = NOT DONE` 的记录除外）。
11. **`CPSTRESN` 的派生**：仅当 `CPSTRESC` 是纯数值时，把它转成 Num 填入。带符号的（`<0.01`）、文字型（`POSITIVE`）不填 `CPSTRESN`——这是 CP 与 LB 用法上最需要注意的差异。
12. **`CPSTRESU` 的确定**：标准单位来自 C71620（UNIT）。百分比统一 `%`；细胞计数统一 `10^9/L`（或项目约定的 `cells/uL`，但全研究必须一致）；荧光强度统一 `MFI`。全研究同类结果单位不一致，跨受试者汇总一定出错。
13. **参考范围 `CPORNRLO`/`CPORNRHI`/`CPSTNRLO`/`CPSTNRHI`/`CPNRIND`**：只有该检测项确实有参考范围时才填，且原单位/标准单位两套口径要对应；带符号的只能放字符型（`CPORNRHI = "<200"`），数值型只能是纯数字。细胞表型多数没有公认参考范围，**宁可不填，也不要编一个"正常值"**；确有实验室参考区间时，在 define 中写明来源。
14. **`CPRESSCL`/`CPRESTYP`/`CPCOLSRT` 的填写**：定量结果填 `QUANTITATIVE`；等级判读（如 `1+`/`2+`/`3+`）填 `SEMI-QUANTITATIVE` 或 `ORDINAL`；只报告阳性/阴性填 `NOMINAL`。`CPRESTYP` 按物理量填（比例→`NUMBER FRACTION`、浓度→`NUMBER CONCENTRATION`、比值→`RATIO`）。若 vendor 只给了均值/中位数，填 `CPCOLSRT` 并把 `CPDRVFL` 按项目约定处理（供应商计算的值通常仍视为 collected，见第 7 节）。
15. **样本标识 `CPREFID` 对齐**：`CPREFID` 应能指向 [[BS_生物样本发现]] 或 [[BE_生物样本事件]] 中的样本标识。样本在采集、处理、检测之间的链路靠 `CPREFID` + `USUBJID` + `CPDTC` 串起来；不一致时用 [[RELREC_记录关系]] 建关系。
16. **未做与缺失**：样本不足、溶血、凝块、仪器故障、受试者未采样时，建 `CPSTAT = NOT DONE` 记录，`CPREASND` 写具体原因，`CPORRES`/`CPSTRESC`/`CPSTRESN` 全空。不要用 `0` 表示"没测到"，也不要用空行表示"没做"。
17. **时间与时间点**：`CPDTC` ISO 8601 精确到能支撑分析的程度；`CPDY` 相对 `RFSTDTC` 计算、无 0。多时间点用 `CPTPT`/`CPTPTNUM`/`CPELTM`/`CPTPTREF`/`CPRFTDTC` 表达，例如"第 1 次给药后 2 小时"：`CPTPT = 2H POST DOSE`、`CPTPTNUM = 3`、`CPELTM = PT2H`、`CPTPTREF = DOSE 1`、`CPRFTDTC = 2024-03-01T09:00`。
18. **`CPLOBXFL`/`CPBLFL`/`CPDRVFL`/`CPCLSIG`**：`CPLOBXFL` 在 `RFXSTDTC` 之前同一检测项最后一条非缺失记录上标 `Y`；`CPBLFL` 标基线；`CPDRVFL = Y` 标派生行；`CPCLSIG` 只填研究者收集的临床判断。四个都是 `(NY)`，未命中就留空，不要填 `N`。

---

## 5. 与其他域的关系

- **与 [[DM_人口学]]**：`USUBJID` 必须存在于 DM；`CPDY` 依赖 DM 的 `RFSTDTC`，`CPLOBXFL` 依赖 `RFXSTDTC`；DM 的 `SEX`、`AGE`、`ARMCD`、`ACTARMCD` 是细胞表型亚组分析（如性别差异、治疗组比较）的基础。
- **与 [[LB_实验室检查]]**：两者都是"原值/标准值/数值"三件套 + 样本 + 方法。边界是**检测性质**：常规血液学、生化、尿常规 → LB；按标志物 panel 定义的细胞群表型 → CP。血常规里的"淋巴细胞百分比"是仪器分类计数，进 LB；流式测的"CD3+ T 细胞占淋巴细胞百分比"进 CP。同一次采血两边都有结果时，用 `USUBJID` + `CPDTC`/`LBDTC` 对齐，必要时用 [[RELREC_记录关系]]。
- **与 [[BS_生物样本发现]]**：BS 描述样本本身（体积、外观、细胞总数、活率、无菌等），CP 描述样本内细胞按标志物的分群。**活率是典型易混点**：作为样本质量放行的活率 → BS；作为表型 panel 的一个细胞状态结果（`CPCELSTA = VIABLE`）→ CP。同一个数值不要在两处重复提交。
- **与 [[BE_生物样本事件]]**：BE 记录样本的采集、处理、冻存、运输、销毁等事件。CP 的 `CPREFID` 应能对上 BE/BS 的样本标识，形成"采集 → 处理 → 检测"的链路。用 [[RELREC_记录关系]] 或 `CPREFID` 关联。
- **与 [[GF_基因组学发现]]**：GF 装序列层面的发现（变异、融合、拷贝数、基因表达）；CP 装蛋白标志物层面的细胞表型。单细胞研究里，若提交的是每个细胞的基因表达或聚类后的基因特征 → GF；若提交的是"某类细胞的比例/标志物阳性率" → CP。同一实验两个域都产出数据时，用样本标识和时间点对齐。
- **与 [[IS_免疫原性样本评估]]**：IS 装抗药抗体（ADA）、中和抗体等免疫原性结果；CP 装细胞表型。细胞-based 的中和试验若报告的是"某细胞群比例变化"仍可能落 CP，但抗体滴度本身在 IS，不要混。
- **与 [[EX_暴露]]**：`CPLOBXFL` 与给药前基线的判定依赖 EX 的最早给药时间；做"给药前后细胞群变化"分析时用 `USUBJID` + `CPDTC` 与 EX 对齐。`CPTPTREF`/`CPRFTDTC` 可直接引用给药时间。
- **与 [[PR_操作与程序]]**：白细胞单采、骨髓穿刺等操作在 PR；采集到的样本在 [[BE_生物样本事件]]；由样本产生的细胞表型结果在 CP。
- **与 [[SUPP_补充限定]]（SUPPCP）**：非标信息放 SUPPCP，例如额外抗体信息、补偿设置、软件版本、门控图路径、实验室备注。**不要为了装这些信息给 CP 私自加列**。标准变量装不下的内容一律走 SUPPCP，并在 define 中声明 `QNAM`。
- **与 [[RELREC_记录关系]]**：当一条 CP 记录需要与某条 BS、BE、LB、AE 记录建立"同一份样本/同一次检测"的关系时，用 RELREC；同一 panel 内的多条记录可用 `CPGRPID`/`CPLNKGRP` 先在域内归组，再按需建 RELREC。
- **与 [[RELSPEC_相关样本_v3.4]]**：当一份检测样本由多份 parent 样本混合/衍生而来时，用 RELSPEC 表达样本父子关系，CP 只引用最终样本标识。

---

## 6. 完整示例记录

下面演示受试者 `ABC-001-001`（`RFSTDTC = 2024-03-01`）的两份全血样本、6 条 CP 记录：T 细胞比例、细胞毒 T 细胞比例、辅助 T 细胞比例、B 细胞计数、活细胞比例（访视 1，给药前），以及一次刺激后的 CD69 活化 T 细胞比例（访视 2，给药后 2 小时）。为便于阅读只列关键列。

| STUDYID | DOMAIN | USUBJID | CPSEQ | CPTESTCD | CPTEST | CPMRKSTR | CPGATE | CPGATDEF | CPBDAGNT | CPABCLID | CPCAT | CPORRES | CPORRESU | CPSTRESC | CPSTRESN | CPSTRESU | CPRESSCL | CPRESTYP | CPSPEC | CPMETHOD | CPNAM | CPDTC | CPDY | VISITNUM | CPTPT | CPTPTNUM | CPTPTREF |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| ABC-001 | CP | ABC-001-001 | 1 | TLYCE | T-Lymphocytes | CD45+CD3+ | Lymphocytes | CD45 vs SSC | CD3 | UCHT1 | IMMUNOPHENOTYPING | 45.2 | % | 45.2 | 45.2 | % | QUANTITATIVE | NUMBER FRACTION | BLOOD | FLOW CYTOMETRY | BD FACSCanto II | 2024-03-01 | 1 | 1 | PRE-DOSE | 1 | DOSE 1 |
| ABC-001 | CP | ABC-001-001 | 2 | TLCLE | TLym Cytx/Leuk | CD45+CD3+CD8+ | T-Lymphocytes | CD45+CD3+ | CD8 | SK1 | IMMUNOPHENOTYPING | 18.6 | % | 18.6 | 18.6 | % | QUANTITATIVE | NUMBER FRACTION | BLOOD | FLOW CYTOMETRY | BD FACSCanto II | 2024-03-01 | 1 | 1 | PRE-DOSE | 1 | DOSE 1 |
| ABC-001 | CP | ABC-001-001 | 3 | TLHLE | TLym Help/Leuk | CD45+CD3+CD4+ | T-Lymphocytes | CD45+CD3+ | CD4 | SK3 | IMMUNOPHENOTYPING | 26.4 | % | 26.4 | 26.4 | % | QUANTITATIVE | NUMBER FRACTION | BLOOD | FLOW CYTOMETRY | BD FACSCanto II | 2024-03-01 | 1 | 1 | PRE-DOSE | 1 | DOSE 1 |
| ABC-001 | CP | ABC-001-001 | 4 | BLYCE | B-Lymphocytes | CD45+CD19+ | Lymphocytes | CD45 vs SSC | CD19 | SJ25C1 | IMMUNOPHENOTYPING | 0.21 | 10^9/L | 0.21 | 0.21 | 10^9/L | QUANTITATIVE | NUMBER CONCENTRATION | BLOOD | FLOW CYTOMETRY | BD FACSCanto II | 2024-03-01 | 1 | 1 | PRE-DOSE | 1 | DOSE 1 |
| ABC-001 | CP | ABC-001-001 | 5 | VBCE | Viable Cells | CD45+ | All Events | FSC/SSC | CD45 | HI30 | IMMUNOPHENOTYPING | 98.2 | % | 98.2 | 98.2 | % | QUANTITATIVE | NUMBER FRACTION | BLOOD | FLOW CYTOMETRY | BD FACSCanto II | 2024-03-01 | 1 | 1 | PRE-DOSE | 1 | DOSE 1 |
| ABC-001 | CP | ABC-001-001 | 6 | CD69X | CD69 Expression | CD3+CD69+ | CD3+ | CD45+CD3+ | CD69 | FN50 | CELL FUNCTION | 62.1 | % | 62.1 | 62.1 | % | QUANTITATIVE | NUMBER FRACTION | BLOOD | FLOW CYTOMETRY | BD FACSCanto II | 2024-03-15 | 15 | 2 | 2H POST DOSE | 2 | DOSE 1 |

第 5 行还应补 `CPCELSTA = VIABLE`、`CPCSMRKS = 7-AAD-`；第 6 行还应补 `CPCELSTA = ACTIVATED`、`CPCSMRKS = CD69`、`CPTSTCND = WITH STIMULATING AGENT`、`CPCNDAGT = PMA/IONOMYCIN`（上表为宽度限制未列出）。

**这个例子在演示什么**：

- 行 1–3：同一个门控父节点 `Lymphocytes` 下的三个比例结果，`CPMRKSTR` 分别是 `CD45+CD3+`、`CD45+CD3+CD8+`、`CD45+CD3+CD4+`，一眼能看出谁是谁的子集；三行 `CPTPTREF`/`CPTPTNUM` 相同，保证 Key 唯一。
- 行 4：B 细胞报告的是**绝对计数**而不是百分比，所以 `CPORRESU`/`CPSTRESU` 是 `10^9/L`，`CPRESTYP = NUMBER CONCENTRATION`；这说明同一域内不同检测项可以有不同结果形态。
- 行 5：活细胞比例用 `VBCE` + `CPCELSTA = VIABLE` 表达"细胞状态"，而不是把 `VIABLE` 当成 `CPTESTCD`；`CPCSMRKS = 7-AAD-` 说明判定依据。
- 行 6：细胞功能试验，`CPCAT = CELL FUNCTION`，`CPTSTCND = WITH STIMULATING AGENT` 表明有刺激剂，`CPCNDAGT = PMA/IONOMYCIN` 说明具体刺激物，`CPCELSTA = ACTIVATED` 与 `CPCSMRKS = CD69` 互相解释。时间是访视 2 的给药后 2 小时，`CPDY = 15`，`CPTPTNUM = 2`，与行 1–5 的基线时间点明确区分。
- 六行的 `CPDTC` 都精确到日、`CPDY` 与 `RFSTDTC` 对齐；`CPNAM` 记录平台型号，提示跨平台结果不能随意合并。

如果要补一条"没做成"的记录，可写成：`CPTESTCD = TLYCE`、`CPSTAT = NOT DONE`、`CPREASND = SPECIMEN INSUFFICIENT`、结果类变量全空。这样能与"结果缺失但数据丢包"区分开。

---

## 7. 常见错误与 Pinnacle 21 常报问题

1. **把 CP 当"通用化验池"用**：把血常规、生化也塞进 CP，或反过来把流式表型塞进 LB。边界应按"是否按标志物定义细胞群"判断。P21 不一定报错，但审阅时会被质疑域误用。
2. **`CPTESTCD` 不在 C181173**：自造 `CD4PCT`、`TLY%` 这类代码。P21 常见提示大意是"值不在 codelist CPTESTCD 中"。应改为标准代码（如 `TLYCE`、`TLHLE`）。
3. **`CPTESTCD` 与 `CPTEST` 不匹配**：如 `TLYCE` 配 `TLym Help/Leuk`。两者必须一一对应，且与 `CPMRKSTR` 的标记组合一致。
4. **`CPMRKSTR` 缺失**：它是 Exp，常见于"只从 vendor 报告抄了百分比，没抄门控信息"。缺了它，审阅者无法判断 45.2% 是占淋巴细胞还是占全部细胞。
5. **`CPMRKSTR` 与 `CPTESTCD` 矛盾**：`CPTESTCD = TLYCE` 却写 `CD45+CD19+`（那是 B 细胞）。这类"标签和内容对不上"是最容易被人工审阅抓到的错误。
6. **百分比口径混乱**：一半记录 `CPORRES = 0.452`、`CPORRESU` 空，另一半 `45.2`、`%`。标准单位必须统一为 `%`，换算在 `CPSTRESC`/`CPSTRESN` 完成。
7. **`CPSTRESC` 空着**：它是 Exp，除 `CPSTAT = NOT DONE` 外必须有值。只填 `CPORRES` 不做标准化是典型问题。
8. **`CPSTRESN` 填了文字**：把 `POSITIVE`、`<0.01` 塞进数值变量。带符号或文字的结果只能留在 `CPSTRESC`。
9. **`CPSTRESU` 与原单位不匹配**：`CPSTRESN = 45.2` 却 `CPSTRESU` 空，或写 `fraction`。数值和单位必须自洽。
10. **`CPSTAT = NOT DONE` 却有结果**：两者互斥。同理，`CPREASND` 单独出现（没有 `NOT DONE`）也是错的。
11. **`CPSEQ` 重复或 `USUBJID` 不在 DM**：P21 常见提示大意是"--SEQ 在受试者内不唯一""USUBJID 不在 DM 中"。
12. **`CPDTC` 非 ISO 8601 / `CPDY = 0`**：写成 `2024/03/01`、`01-MAR-2024`；或 `CPDTC = RFSTDTC` 时 `CPDY` 算成 0。应为 1。
13. **门控命名前后不一致**：同一群一处写 `Lymphocytes`、一处写 `Lymphs`、一处写 `LYM`。`CPGATE` 是 Key 的辅助维度，命名不统一会造成"同一群被当成两群"。
14. **把细胞状态当检测项**：用 `CPTESTCD = VIABLE`、`APOPTOTIC` 当检测代码。正确做法是选一个真实的检测代码（如 `VBCE`），把状态放进 `CPCELSTA`。
15. **`CPREFID` 无法回溯**：填了 vendor 内部流水号，但对不上 BS/BE 的样本标识，导致样本链路断裂。应在 define 说明映射关系，必要时用 RELREC。
16. **在 CP 上私自加列**：为了装补偿矩阵、门控图片、软件版本而加 `CPCOMP`、`CPGATEPIC`。这些应进 SUPPCP。
17. **把免疫原性数据放 CP**：ADA 滴度、中和抗体结果属于 [[IS_免疫原性样本评估]]，不是细胞表型。
18. **`CPCOLSRT` 与 `CPDRVFL` 关系说不清**：供应商汇总值（均值/中位数）通常仍算 collected，只因是汇总值而填 `CPCOLSRT`；申办方额外计算的才标 `CPDRVFL = Y`。两者概念不同，不要因为"是算出来的"就一律标派生。

---

## 8. v3.4 与 v3.3 差异（对照）

**v3.4 基线**：CP 是 SDTMIG v3.4（对应 SDTM v2.0）新增的 **Findings** 域，数据集为 `cp.xpt`，Label 为 Cell Phenotype Findings，结构为 one record per test per specimen per timepoint per visit per subject，Key 为 `STUDYID, USUBJID, CPTESTCD, CPSPEC, VISITNUM, CPTPTREF, CPTPTNUM`，共 **62 个变量**。配套新增了 `CPSBMRKS`、`CPCELSTA`、`CPCSMRKS`、`CPTSTCND`、`CPCNDAGT`、`CPBDAGNT`、`CPABCLID`、`CPMRKSTR`、`CPGATE`、`CPGATDEF`、`CPSPTSTD`、`CPTSTPNL`、`CPRESSCL`、`CPRESTYP`、`CPCOLSRT`、`CPANMETH` 等细胞表型专用变量，以及 C181171（CPCAT）、C181172（CELSTATE）、C181173（CPTESTCD）、C181174（CPTEST）、C181175（TESTCOND）、C177908（COLSTYP）、C177910（RSLSCLRS）、C179588（RESTYPRS）等新 codelist。

| 变化 | v3.3 | v3.4 | 影响 |
|---|---|---|---|
| 域是否存在 | **没有 CP 域** | 新增 CP，62 个变量 | 3.3 项目无法直接提交 CP；不能用 3.3 变量集伪造一个 CP |
| 结构 | — | `cp.xpt`，one record per test per specimen per timepoint per visit per subject | 记录唯一性同时受样本、时间点、访视、检测项约束 |
| Key | — | `STUDYID, USUBJID, CPTESTCD, CPSPEC, VISITNUM, CPTPTREF, CPTPTNUM` | 多时间点场景必须用 `CPTPTREF`/`CPTPTNUM` 区分 |
| 新增 codelist | — | C181171、C181172、C181173、C181174、C181175、C177908、C177910、C179588 | define 必须声明这些 codelist 及版本 |
| 细胞表型专用变量 | — | `CPMRKSTR`（Exp）、`CPSBMRKS`、`CPCSMRKS`、`CPCELSTA`、`CPGATE`、`CPGATDEF`、`CPBDAGNT`、`CPABCLID`、`CPTSTCND`、`CPCNDAGT`、`CPTSTPNL`、`CPSPTSTD`、`CPRESSCL`、`CPRESTYP`、`CPCOLSRT`、`CPANMETH` | 这是 CP 与 LB 的核心区别：LB 没有门控/标记字符串概念 |
| `CPSTRESN` 的 Core | — | **Perm**（不是 Exp） | 定性/文本结果可以只填 `CPSTRESC`，不强制数值 |
| 配套样本域 | v3.3 无 BS/BE/RELSPEC | v3.4 有 BS、BE、RELSPEC | `CPREFID` 可与 BS/BE 样本标识对齐，形成完整样本链路 |
| 版本声明 | `SDTMIGVER = 3.3`、`SDTMVER = 1.7` | `SDTMIGVER = 3.4`、`SDTMVER = 2.0` | define 头必须改，且变量集要同步换成 3.4 |

**从 3.3 升级到 3.4 的动作**：

1. **确认是否需要 CP**：如果研究涉及流式免疫表型、单细胞蛋白标志物表型、细胞功能/靶点结合试验，就需要新建 `cp.xpt`；如果只有常规血常规，仍留在 LB，不要为了"用新域"而硬拆。
2. **新建数据集与变量集**：严格按本域 62 个变量建列（含全部 Perm 列），不要沿用 3.3 里任何"看起来差不多"的发现类模板；`CPMRKSTR` 是 Exp，必须建列且有值。
3. **建立 CT 与 define 声明**：把 C181171–C181175、C177908、C177910、C179588 以及 C71620（UNIT）、C78734（SPECTYPE）、C85492（METHOD）等写入 define，标明 CT 版本；LOINC 版本单独声明。
4. **迁移历史数据**：3.3 项目里放在 LB 或 SUPP 的流式表型数据，需要按"细胞群 + 测量"重新拆分成 CP 记录，补齐 `CPMRKSTR`、`CPGATE`、`CPBDAGNT`、`CPABCLID`；迁移后与 BS/BE 的样本标识对齐。
5. **更新版本声明**：`SDTMIGVER = 3.4`、`SDTMVER = 2.0`，并同步更新 [[10_版本差异_v3.3与v3.4]] 相关的项目说明；不要只改版本号而保留 3.3 的变量集。
6. **回归校验**：用 P21 跑一遍结构和 CT 检查，重点看 `CPTESTCD` 是否在 C181173、`CPMRKSTR` 是否缺失、`CPSEQ` 是否唯一、`CPDTC` 是否 ISO 8601。

> 注意：**3.3 项目不能使用 CP**。CP 在 v3.3 中不存在，变量、codelist、Key 都是 v3.4 才定义的。3.3 项目若确有细胞表型数据，只能在 LB（常规化验）或 SUPP（补充信息）里变通，且要在 define 说明；更稳妥的做法是升级到 v3.4 后正式使用 CP。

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
- [[GF_基因组学发现]]
- [[IS_免疫原性样本评估]]
- [[PR_操作与程序]]
- [[EX_暴露]]
- [[SUPP_补充限定]]
- [[RELREC_记录关系]]
- [[RELSPEC_相关样本_v3.4]]
- [[09_DefineXML与Pinnacle21]]
- [[10_版本差异_v3.3与v3.4]]
