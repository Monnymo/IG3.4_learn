# SDTMIG v3.4 Gemini 学习材料审阅报告

这套材料可以用于学习和查找章节。直接复制 Spec、SAS 或 Define-XML 示例前，建议先修复下列问题。优先处理会改变访视发生状态、关系匹配、日期精度和补充数据的代码，再同步修订变量表、术语表及练习答案。

## 审阅范围

以同目录的 [SDTMIG_v3.4.pdf](SDTMIG_v3.4.pdf)（2021-11-29 Final，461 页）为基准，同时核对 CDISC 官方勘误。审阅覆盖 `SDTM-IG教学` 下的 **86 篇 Markdown、74 份 CSV**。对全目录进行了链接和 CSV 结构检查，并对可提取的域变量表进行 Name、Label、Type、Role、Core 对照，对差异回查对应的域专表。另重点静态检查了版本变化、受控术语、Define-XML、关系结构和 SAS 示例。PDF 页码按文件页脚计，条目中的行号按当前本地文件计。十份代码表 CSV 的术语成员和全套 SAS/Pinnacle 21 示例未做逐项运行验证。

## 优先修复

### 01 · SV 用日期是否为空判断访视是否发生

[SV_受试者访视.md](SDTM-IG教学/02_特殊用途域/SV_受试者访视.md) 第 293–334 行。前一段生成了 `sv_dates`，后续 DATA 步只合并 `sv_base` 和 DM，未接入刚汇总的日期。第 321–326 行又仅以 `SVSTDTC` 是否为空派生 `SVOCCUR`。例如，已确认完成的计划电话访视若缺日期，示例会将其写成 `N`。反过来，仅有预填日期的计划访视也可能被写成 `Y`。

**依据与修订**　PDF §5.5，页 86–88，Assumptions 4、5、13、16。应先按采集到的发生状态及受试者接触证据判定是否发生，再派生起止日期；以研究、受试者及访视键合入本例汇总结果。分别测试已发生但缺日期、明确未发生、计划外访视和最终处置后的计划访视。

### 02 · RELREC 的多端匹配键沿用了原版旧示例

[RELREC_记录关系.md](SDTM-IG教学/08_关系与补充结构/RELREC_记录关系.md) 第 169、207、258–259 行把 `TULNKID` / `TRLNKID` 同时作为一对多教学示范。第 207 行确与 PDF §8.3.2 页 431 的历史示例一致。CDISC 在 §1.5 勘误中明确了相应的链接变量分工，`ONE` 侧用 `--LNKID`，`MANY` 侧用 `--LNKGRP`。原 PDF 也说明其示例并未系统更新这一差异。

**修订**　给原版示例标注历史背景，并把可复制示例改为 `TULNKID` / `TRLNKGRP`，在两端实际建立并核对可配对的键值。检查其他引用这一例的章节，确保没有把历史写法当作通用规范。[CDISC SDTMIG v3.4 Errata](https://www.cdisc.org/standards/foundational/sdtmig/sdtmig-v3-4)

### 03 · RELREC 示例缺少拼接，且直接去重会掩盖冲突

[RELREC_记录关系.md](SDTM-IG教学/08_关系与补充结构/RELREC_记录关系.md) 第 235–265 行。示例分别创建 `work.relrec_rec` 和 `work.relrec_ds`，最后对从未在示例中创建的 `work.relrec_all` 排序。在干净会话中执行会缺表。`NODUPKEY` 还会丢弃业务键相同但 `RELTYPE` 不同的行，使冲突难以追查。

**修订**　先显式将两个中间表纵向拼接，运行重复键检查并保留冲突记录供复核，然后生成最终数据集。依据为 PDF §8.2–8.3，页 429–431。

### 04 · SUPP 长文本宏可产生重复 QNAM 和静默截断

[SUPP_补充限定.md](SDTM-IG教学/08_关系与补充结构/SUPP_补充限定.md) 第 233–265 行。`_rem` 固定为 2,000 字节，超过该长度的原文在拆分前会被截断。以 8 位基名 `ABCDEFGH` 为例，第 2 段为 `ABCDEFG1`，第 11 段先拼成 `ABCDEFG10` 再赋给 8 位列，会再次产生 `ABCDEFG1`。两千个由单词及空格组成的字符就可能达到 11 段。第 240 行还固定用数值格式 `BEST12.` 处理 `IDVARVAL`；把 `IDVAR` 设为实际可能使用的字符分组键，会造成类型不匹配。宏注释称“通用”，但 `RDOMAIN` 固定为 `AE`。

**修订**　在项目中明确命名和最大段数，提前为后缀留足字符位置，并检测重复键。用源字段长度或明确的溢出检查保护全文，按 ID 的实际类型处理字符化。应标明这是 AE 专用例，或将父域设为输入参数。依据为 PDF §4.5.3、§8.4.1，页 432–433。

### 05 · 日期宏会丢失精度，也会把占位值截成无法识别的文本

[06_日期时间与ISO8601.md](SDTM-IG教学/01_基础/06_日期时间与ISO8601.md) 第 502–562 行。宏先把各时间分量存进两位字段，再识别缺失占位符，`N/A` 会先变为 `N/`，从而逃过缺失判断。例如年为 `2026`、月原值为 `N/A`、日为空，代码可生成 `2026-N/`。秒分量同样固定为两位，`17.123` 会被截为 `17`，成品也只有 20 位。日期不满足完整年月日时直接丢弃全部时间分量，说明中的支持范围没有体现这一限制。

**依据与修订**　PDF §4.4.1–4.4.2，页 38–40；页 39 的例子保留小数秒。先在足够长的变量中识别占位/特殊缺失并验证值，再组装日期。需要支持小数秒、时区或不完整日期时间时，应按源数据精度声明长度和规则。若宏仅用于特定输入子集，明确列出限制和异常处理。

### 06 · 多份 SAS 示例将时间区间左端误当作实际发生日期

[AE_不良事件.md](SDTM-IG教学/05_事件类域/AE_不良事件.md) 第 333–342 行、[SV_受试者访视.md](SDTM-IG教学/02_特殊用途域/SV_受试者访视.md) 第 336–348 行、[SE_受试者元素.md](SDTM-IG教学/02_特殊用途域/SE_受试者元素.md) 第 353 行起、[QS_问卷.md](SDTM-IG教学/06_发现类域/QS_问卷.md) 第 297–302 行。直接截取首 10 字符可把 `2024-03-01/2024-03-04` 当成 `2024-03-01` 计算研究日，悄悄把不确定区间变成一个确定日。这与同一套笔记中日期篇第 576–590 行拒绝区间的做法冲突。

**修订**　跨域示例采用同一校验，排除区间、部分日期和非法日历日期，再以 `DM.RFSTDTC` 计算。依据为 PDF §4.4.1–4.4.2、§4.4.4，页 38–42。

### 07 · QS 把所有空答案推断成未做，对有值行也未清理旧状态

[QS_问卷.md](SDTM-IG教学/06_发现类域/QS_问卷.md) 第 271–295 行。代码对每个空 `raw_orres` 无条件设置 `QSSTAT=NOT DONE`。如果源数据的状态只是未获知，例如外部数据尚未到齐，空值就会被误当作已知未作答。对已有答案或派生分数的分支，代码不清理可能从输入继承的 `QSSTAT` / `QSREASND`，也可能同时输出结果与未做状态。

**依据与修订**　PDF §6.3.10，页 325。以明确的采集状态、量表跳题规则或可追溯的项目规则驱动 `NOT DONE`。已有结果时清理不适用的状态和原因。至少覆盖已答、明确未答、逻辑跳题和来源未知四种情形。

## 规范、术语与教材表述

### 08 · 17 个变量的 Role 模板需要同步官方勘误

下表中的 CSV 字段均沿用了本地 PDF 原排印版。表内简写 RQ、VQ、SQ、ResQ 分别表示 Record Qualifier、Variable Qualifier、Synonym Qualifier、Result Qualifier。模板在 [11_Spec模板库](SDTM-IG教学/11_Spec模板库) 中，同域教程里的规范表、集锦和练习答案也应统一对照。一些文件准确说明了原版 PDF 的印刷值，但给读者直接复制的 Role 列仍需要采用勘误值。[CDISC SDTMIG v3.4 Errata](https://www.cdisc.org/standards/foundational/sdtmig/sdtmig-v3-4)

| 变量 | 模板及行号 | PDF 页 | 现值 → 勘误值 |
|---|---|---:|---|
| `SUDOSFRQ` | `SU_Variables_IG34.csv` 23 | 130 | VQ → RQ |
| `AGROUTE` | `AG_Variables_IG34.csv` 26 | 93 | VQ → RQ |
| `ECROUTE` | `EC_Variables_IG34.csv` 25 | 108 | VQ → RQ |
| `EXROUTE` | `EX_Variables_IG34.csv` 20 | 104 | VQ → RQ |
| `PRROUTE` | `PR_Variables_IG34.csv` 23 | 125 | VQ → RQ |
| `SUROUTE` | `SU_Variables_IG34.csv` 25 | 130 | VQ → RQ |
| `MSAGENT` | `MS_Variables_IG34.csv` 13 | 253 | VQ → RQ |
| `BEPRTYID` | `BE_Variables_IG34.csv` 17 | 143 | RQ → VQ |
| `CPBDAGNT` | `CP_Variables_IG34.csv` 18 | 201 | RQ → VQ |
| `CPCOLSRT` | `CP_Variables_IG34.csv` 31 | 202 | RQ → VQ |
| `LBCOLSRT` | `LB_Variables_IG34.csv` 20 | 242 | RQ → VQ |
| `COEVALID` | `CO_Variables_IG34.csv` 12 | 60 | RQ → VQ |
| `CPLOINC` | `CP_Variables_IG34.csv` 43 | 203 | SQ → RQ |
| `LBLOINC` | `LB_Variables_IG34.csv` 34 | 243 | SQ → RQ |
| `MBLOINC` | `MB_Variables_IG34.csv` 26 | 250 | SQ → RQ |
| `MSLOINC` | `MS_Variables_IG34.csv` 30 | 254 | SQ → RQ |
| `VSLAT` | `VS_Variables_IG34.csv` 21 | 359 | ResQ → RQ |

### 09 · SUPP 的 QEVAL 示例仍保留已勘误的 SPONSOR

[SUPP_补充限定.md](SDTM-IG教学/08_关系与补充结构/SUPP_补充限定.md) 第 132–136、190–193 行。CDISC 已明确将 §8.4.3 Example 1 Row 2 的 `QEVAL` 改为空，教材仍在“官方案例”表中保留 `SPONSOR`，并将其写成可酌情解释的做法。应保留对历史 PDF 版本的注明，更新可复制案例表，区分 `QEVAL` 的主观评价者与 `QORIG` 的数据来源。[CDISC SDTMIG v3.4 Errata](https://www.cdisc.org/standards/foundational/sdtmig/sdtmig-v3-4)

### 10 · SUPP 的 QORIG 混用了旧来源词和 Define-XML 2.1 口径

[SUPP_补充限定.md](SDTM-IG教学/08_关系与补充结构/SUPP_补充限定.md) 第 111、134、233 行，[关系结构总览](SDTM-IG教学/01_基础/08_关系结构总览_SUPP_RELREC_POOLDEF.md) 第 163 行，[SUPP_Variables_IG34.csv](SDTM-IG教学/11_Spec模板库/SUPP_Variables_IG34.csv) 第 10 行。材料列出 `CRF` 和 `eDT`，宏默认输出 `CRF`。对于教材自身采用的 Define-XML 2.1 工作流，CDISC 已知问题页给出的 `QORIG` 对齐值是 `Assigned`、`Collected`、`Derived`、`Protocol`。`CRF` 和 `eDT` 可保留为历史示例或采集通道说明，实际宏默认和 Spec 模板应使用 `Collected`，具体来源另在 Define-XML 中表达。[CDISC QORIG Known Issue](https://www.cdisc.org/kb/known-issues/qorig-values-not-matching-define-xml-v2-1-origin-type-values)

### 11 · Define-XML 2.1 的 Origin 表错误允许 SDTM 省略 Source

[09_DefineXML与Pinnacle21.md](SDTM-IG教学/01_基础/09_DefineXML与Pinnacle21.md) 第 79、91–96、584 行。教程把 `Derived`、`Assigned`、`Protocol` 的 `Source` 写作可省略，又把 `Not Available` 当成未采集的 SDTM 空列的常规 Origin。SDTM 的 `Type` 和 `Source` 组合应按 Define-XML v2.1 §4.3.2.1 处理；`Predecessor` 是 `Source` 的例外。全空变量按适用情形记录 `HasNoData` 和原因。第 584 行还把 aCRF 页码要求泛化到来源为 `Vendor` 的记录，与同篇第 257 行无 aCRF 页码的中心实验室示例冲突。应重写来源组合表和检查项，并检查生成器实际输出。[CDISC Define-XML 2.1](https://www.cdisc.org/standards/data-exchange/define-xml/define-xml-v2-1) · [CDISC SDTM Origin 组合表](https://www.cdisc.org/sites/default/files/2023-04/2023_CDISC-Slide-Define-XML%20Submission%20Ready.pdf#page=22)

### 12 · DM 对 P21 封闭码表规则号的解释有误

[DM_人口学.md](SDTM-IG教学/02_特殊用途域/DM_人口学.md) 第 206、219、632 行和 [DM_CodeLists_IG34.csv](SDTM-IG教学/11_Spec模板库/DM_CodeLists_IG34.csv) 第 23–24 行把 `CT2002` 描述为封闭码表找不到词，并断言特定值会触发该规则。Pinnacle 21 的 `CT2001` 对应不可扩展码表，`CT2002` 对应可扩展码表。教材自己的 [Define-XML / P21 基础篇](SDTM-IG教学/01_基础/09_DefineXML与Pinnacle21.md) 第 451–452 行也采用后一口径。应将规则号释义修正，具体触发结果绑定实际验证引擎和锁定 CT 版本，保留 PDF §5.2 Assumption 6 对种族数据的处理要求。[Pinnacle 21 规则对照](https://www.pinnacle21.com/sites/default/files/blog/2019/12/pmda-new-validation-rules-en.pdf#page=21)

### 13 · PC 把 FDA SEND 部分的 BLQ 口径写成了 SDTM 的必填要求

[PC_药代动力学浓度.md](SDTM-IG教学/06_发现类域/PC_药代动力学浓度.md) 第 185–195、251、349、403–404 行。材料把 `PCSTRESC=BLQ`、`SUPPPC.PCCALCN` 写成 FDA 对人用 SDTM PC 的统一口径，并断言 `BQL` 是错误值。引用的 FDA 技术指南讨论位于 SEND 的毒理学/药代部分，并区分生物分析报告的 `BQL` 与 SEND 数据中的 `BLQ`。应将 FDA 示例的适用范围写清，按研究的数据来源、适用 SDTM 规范及提交要求记录低于定量限的临床结果，避免把 SEND 实施口径作为人用 SDTM 的通用断言。[FDA Study Data Technical Conformance Guide](https://www.fda.gov/media/153632/download#page=39)

### 14 · 码表 CSV 缺少稳定的版本归属及可直接导入的适用字段

[DM_人口学.md](SDTM-IG教学/02_特殊用途域/DM_人口学.md) 第 34–36 行将 CSV 标为“7 个官方代码表全量值”。[DM_CodeLists_IG34.csv](SDTM-IG教学/11_Spec模板库/DM_CodeLists_IG34.csv) 第 2 行只列 `DOMAIN=DM`，第 4–6 行仍把明确说明不适用于 `DM.DTHFL` 的值放在同一个目标字段下，第 15 行说明了新旧术语变化，但 CSV 没有逐行 CT 发布日期字段。筛选 `Target Variable=DM.DTHFL` 会得到 `Y/N/U/NA` 四项。另如 [PC_PP_CodeLists_IG34.csv](SDTM-IG教学/11_Spec模板库/PC_PP_CodeLists_IG34.csv) 第 46–49 行使用 `PP.PP*RESU`，导入时无法直接关联 `PPORRESU` 或 `PPSTRESU`。

**修订**　把“全量”改成准确的范围描述，声明每套 CT 的发布日期和来源。区分码表成员与变量允许子集，独立标注示例、旧值或申办方扩展。供自动导入的字段使用实际变量名。NCI EVS 的 SDTM CT 按发布日期独立发布。[NCI CDISC Terminology](https://www.cancer.gov/about-nci/organization/cbiit/data-standards/cdisc)

### 15 · 总索引把数据集清单和列顺序描述成了可直接复制的项目规范

[总索引](SDTM-IG教学/00_SDTM教程总索引.md) 第 28、250 行称“63 个域”和“一键复制”。[ALL_Datasets_IG34.csv](SDTM-IG教学/11_Spec模板库/ALL_Datasets_IG34.csv) 的 63 行包含 `RELREC`、`SUPP--` 等关系数据集，`SUPP--` 还是需实例化的名称模式。PDF §3.2.1、§4.1.9 给出的自然键是标准元数据的起点，示例键仍需按项目记录粒度验证。变量模板里的追加项也应按各域的 Assumptions 和实际收集情况启用。应将入口标为“元数据起点”，明确主 IG、关系结构、外部扩展和项目特定键的用法。

## 范围复核

- 基础和总索引共 11 篇，特殊用途、试验设计、干预、事件、发现、Findings About 共 59 篇，关系和研究参考共 8 篇，受控术语共 8 篇。
- 74 份 CSV 包含 63 份变量模板、10 份代码表、1 份数据集总表。CSV 扫描未发现列数错位，本地 Markdown 相对文件链接和 Obsidian 双链的目标名均能解析。链接检查针对当前目录下的文件目标。
- SV 示例键已使用 `VISITNUM`，SE 配套 DM 示例已使用 `BRTHDTC`。这两处与官方勘误一致。`BS.VISITNUM` 在 BS 专表为 `Exp`（页 197），页 196 上方的通用样本发现表为 `Perm`，应以 BS 专表为准。教材和模板此处是正确的。
- 以上是能够定位和复核的问题，审阅深度以结构化扫描和重点内容交叉核对为限。SAS 示例按源码静态推演，未运行真实研究数据、Define-XML 模式校验或 Pinnacle 21。

