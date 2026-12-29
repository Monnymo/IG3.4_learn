# 教学库中超出 IG 正文的内容

[查本轮核实结果](SDTM-IG教学_第五轮修订与全量复审报告.md) · [查来源和未取得全文的资料](SDTMIG_v3.4_来源索引.md)

建议先保留官方勘误、域规范表和逐行出处。若目标是制作实施手册，可先把练习、模拟方案和地方字典移入独立附录。本次保留这些内容，未替你整批删除。

## 取舍建议

| 内容 | 出现位置 | 本轮处理和建议 |
|---|---|---|
| 官方勘误与 Known Issues | [勘误 第 1 页](SDTMIG_v3.4_官方勘误.pdf#page=1) 至第 3 页 | 应保留。特别是 17 个 Role、SV 键、PPDY、QEVAL、QORIG。它们会影响对原 PDF 的理解。 |
| NCI 术语版本及配对 | [代码表逐行出处](SDTMIG_v3.4_来源文件/代码表逐行出处.md)、10 份 CodeLists、8 篇 CT 讲义 | 应保留且按版本使用。三版对照服务于核查。一个项目仍须选择实际适用的版本。 |
| 变量长度、Origin、排序位置、示例自然键 | [变量和数据集逐行出处](SDTMIG_v3.4_来源文件/变量逐行出处.md)、[00](SDTM-IG教学/00_SDTM教程总索引.md) | 可保留为设计参考。投产前核对数据、编码、采集方式、唯一性和最终列顺序。 |
| Define 2.1、ODM、P21 | [02](SDTM-IG教学/01_基础/02_IG_Model_CT_DefineXML的关系.md)、[07](SDTM-IG教学/01_基础/07_受控术语与编码.md)、[09](SDTM-IG教学/01_基础/09_DefineXML与Pinnacle21.md)、[校验规则出处](SDTMIG_v3.4_来源文件/校验规则出处.md) | 建议保留为独立工具章节。规则号对应本机 FDA 2508.1。示例仅供学习。 |
| FDA 支持日期、TRC、LC、cSDRG、SAS 传输 | [01](SDTM-IG教学/01_基础/01_SDTM是什么.md)、[TS](SDTM-IG教学/03_试验设计域/TS_试验汇总.md)、[LB](SDTM-IG教学/06_发现类域/LB_实验室检查.md) | 按地区启用。美国递交的标准适用日期、常规单位域和实际项目要求不能推广到全部研究。 |
| Dataset-JSON 概念、国内申报经验、中文编码 | [01](SDTM-IG教学/01_基础/01_SDTM是什么.md)、[05](SDTM-IG教学/01_基础/05_变量命名与派生规则.md)、[SUPP](SDTM-IG教学/08_关系与补充结构/SUPP_补充限定.md) | 本轮仅增补交换格式入口与传输容量提醒。若只用 XPT，可删格式背景。保留编码和截断检查。 |
| 56 民族、两位代码、种族上卷和译名 | [CT_DM](SDTM-IG教学/10_受控术语库/CT_DM_国家与细分种族民族.md) | 优先移至项目附录。已取得 [CDISC 映射工作簿核对结果](SDTMIG_v3.4_来源文件/CDISC_登录下载/种族族裔映射核对.md)，国家标准全文仍未取得。上卷关系、示例拼写及代码须经项目字典确认。 |
| 临床换算、方法条件与标准化示例 | [CT_LB](SDTM-IG教学/10_受控术语库/CT_LB_实验室检项与单位.md)、[LB](SDTM-IG教学/06_发现类域/LB_实验室检查.md)、[PC](SDTM-IG教学/06_发现类域/PC_药代动力学浓度.md)、[PP](SDTM-IG教学/06_发现类域/PP_药代动力学参数.md) | 保留分清量纲、上下限和精度的原则。具体系数、采样窗口、临床判断及分级需有方案、实验室或统计计划依据。 |
| 其他规范及商业词典 | [DI](SDTM-IG教学/09_研究参考/DI_器械标识.md)、[PB](SDTM-IG教学/09_研究参考/PB_药物基因组生物标志物标识.md)、[07](SDTM-IG教学/01_基础/07_受控术语与编码.md)、[QS](SDTM-IG教学/06_发现类域/QS_问卷.md)、[FT](SDTM-IG教学/06_发现类域/FT_功能测试.md) | 仅作查找入口。量表版本与授权、器械 IG、外部词典和实际编码结果另核。 |
| 自测、记忆口诀及模拟研究 | 见下节 | 可从实施版移走。移走示例时连同相应练习答案一并处理。 |

## 本轮新增和改写

- 86 篇讲义增加来源入口，标准变量行增加 IG 页码。新增三个逐行索引、勘误阅读版、来源目录和校验摘要。未加入 SAS 程序。
- 六版 SDTM CT 原始 PDF 和 ODM 留档。2024-09-27、2026-03-27、2026-09-25 三版逐行核对。其余三版用于追查 RACE 和 ETHNIC 的历史属性。
- 新增一行 RSTEST 长名 `Progressive Disease Indicator`。CKMB 在讲义中分成质量和活性两行，CSV 保持一条并解释适用条件。没有新增整域或整套生产模板。
- TS、AE、LB、PC、PP 中五段既有演练改为带标记的例框。全文字面含 `ABC-001` 的讲义共 21 篇，分布在 [01](SDTM-IG教学/01_基础/01_SDTM是什么.md)、[TS](SDTM-IG教学/03_试验设计域/TS_试验汇总.md)、[TV](SDTM-IG教学/03_试验设计域/TV_试验访视.md)、[CE](SDTM-IG教学/05_事件类域/CE_临床事件.md)、[DV](SDTM-IG教学/05_事件类域/DV_方案偏离.md)、[BS](SDTM-IG教学/06_发现类域/BS_生物样本发现.md)、[FT](SDTM-IG教学/06_发现类域/FT_功能测试.md)、[IS](SDTM-IG教学/06_发现类域/IS_免疫原性样本评估.md)、[LB](SDTM-IG教学/06_发现类域/LB_实验室检查.md)、[MB](SDTM-IG教学/06_发现类域/MB_微生物学样本.md)、[MI](SDTM-IG教学/06_发现类域/MI_显微镜发现.md)、[PC](SDTM-IG教学/06_发现类域/PC_药代动力学浓度.md)、[PP](SDTM-IG教学/06_发现类域/PP_药代动力学参数.md)、[QS](SDTM-IG教学/06_发现类域/QS_问卷.md)、[RS](SDTM-IG教学/06_发现类域/RS_疾病反应与临床分类.md)、[SC](SDTM-IG教学/06_发现类域/SC_受试者特征.md)、[TR](SDTM-IG教学/06_发现类域/TR_肿瘤结果.md)、[TU](SDTM-IG教学/06_发现类域/TU_肿瘤识别.md)、[UR](SDTM-IG教学/06_发现类域/UR_泌尿系统发现.md)、[VS](SDTM-IG教学/06_发现类域/VS_生命体征.md)、[POOLDEF](SDTM-IG教学/08_关系与补充结构/POOLDEF_池定义.md)。示例中的人数、日期、标志、换算和峰值不能当作项目默认值。

## 追加变量

共 36 份模板中的 127 个候选变量。部分见于 IG 示例、假设或模型，均不属于该域专属标准变量表的逐行抄录。[变量和数据集逐行出处](SDTMIG_v3.4_来源文件/变量逐行出处.md) 标注了可定位的同名实例和缺少实例的项目。

| 域 | 数量 | 候选变量 |
|---|---:|---|
| [AE](SDTM-IG教学/05_事件类域/AE_不良事件.md) | 3 | `AELAT`、`AEDTC`、`AEDY` |
| [AG](SDTM-IG教学/04_干预类域/AG_操作剂.md) | 4 | `AGREASOC`、`AGLOC`、`AGLAT`、`AGDTC` |
| [BS](SDTM-IG教学/06_发现类域/BS_生物样本发现.md) | 4 | `BSLOC`、`BSLAT`、`BSDIR`、`BSPORTOT` |
| [CE](SDTM-IG教学/05_事件类域/CE_临床事件.md) | 4 | `CELOC`、`CELAT`、`CESER`、`CECONTRT` |
| [CM](SDTM-IG教学/04_干预类域/CM_合并用药.md) | 6 | `CMLNKID`、`CMLNKGRP`、`CMREASOC`、`CMDTC`、`CMDY`、`CMEVLINT` |
| [CO](SDTM-IG教学/02_特殊用途域/CO_评论.md) | 4 | `COVAL1`、`VISITNUM`、`VISIT`、`VISITDY` |
| [CP](SDTM-IG教学/06_发现类域/CP_细胞表型发现.md) | 1 | `CPREPNUM` |
| [DM](SDTM-IG教学/02_特殊用途域/DM_人口学.md) | 4 | `DMXFN`、`VISITNUM`、`VISIT`、`VISITDY` |
| [DS](SDTM-IG教学/05_事件类域/DS_处置.md) | 1 | `TAETORD` |
| [DV](SDTM-IG教学/05_事件类域/DV_方案偏离.md) | 2 | `DVDTC`、`DVDY` |
| [EC](SDTM-IG教学/04_干预类域/EC_按收集方式记录的暴露.md) | 5 | `ECVAMT`、`ECVAMTU`、`VISITNUM`、`VISIT`、`VISITDY` |
| [EG](SDTM-IG教学/06_发现类域/EG_心电图检查.md) | 3 | `EGORNRLO`、`EGORNRHI`、`EGNRIND` |
| [EX](SDTM-IG教学/04_干预类域/EX_暴露.md) | 3 | `VISITNUM`、`VISIT`、`VISITDY` |
| [FA](SDTM-IG教学/07_发现类About/FA_发现类About总论.md) | 10 | `FALNKID`、`FALNKGRP`、`FACOLSRT`、`FAEVALID`、`FATPT`、`FATPTNUM`、`FAELTM`、`FATPTREF`、`FAEVLINT`、`FAEVINTX` |
| [HO](SDTM-IG教学/05_事件类域/HO_医疗接触.md) | 1 | `HOMODIFY` |
| [LB](SDTM-IG教学/06_发现类域/LB_实验室检查.md) | 2 | `LBLLOQ`、`LBULOQ` |
| [MB](SDTM-IG教学/06_发现类域/MB_微生物学样本.md) | 3 | `SPDEVID`、`MBRESSCL`、`MBENDTC` |
| [MH](SDTM-IG教学/05_事件类域/MH_病史.md) | 12 | `MHLLT`、`MHLLTCD`、`MHPTCD`、`MHHLT`、`MHHLTCD`、`MHHLGT`、`MHHLGTCD`、`MHREASOC`、`MHBDSYCD`、`MHSOC`、`MHSOCCD`、`MHEVLINT` |
| [MI](SDTM-IG教学/06_发现类域/MI_显微镜发现.md) | 1 | `MIDRVFL` |
| [MK](SDTM-IG教学/06_发现类域/MK_肌肉骨骼系统发现.md) | 1 | `SPDEVID` |
| [ML](SDTM-IG教学/04_干预类域/ML_餐食.md) | 5 | `MLREASOC`、`MLDOSFRQ`、`MLDOSTOT`、`MLDOSRGM`、`MLEVLINT` |
| [MS](SDTM-IG教学/06_发现类域/MS_微生物药敏.md) | 2 | `SPDEVID`、`MSLNKGRP` |
| [NV](SDTM-IG教学/06_发现类域/NV_神经系统发现.md) | 4 | `SPDEVID`、`NVORNRLO`、`NVORNRHI`、`NVNRIND` |
| [OE](SDTM-IG教学/06_发现类域/OE_眼科检查.md) | 1 | `OECLSIG` |
| [PC](SDTM-IG教学/06_发现类域/PC_药代动力学浓度.md) | 3 | `PCLLOD`、`PCSPCUFL`、`PCLOBXFL` |
| [PE](SDTM-IG教学/06_发现类域/PE_体格检查.md) | 1 | `PECLSIG` |
| [PP](SDTM-IG教学/06_发现类域/PP_药代动力学参数.md) | 3 | `VISITNUM`、`VISIT`、`VISITDY` |
| [PR](SDTM-IG教学/04_干预类域/PR_操作与程序.md) | 5 | `PRREASOC`、`PRSTAT`、`PRREASND`、`PRDOSTOT`、`PRDTC` |
| [SC](SDTM-IG教学/06_发现类域/SC_受试者特征.md) | 1 | `SCMETHOD` |
| [SE](SDTM-IG教学/02_特殊用途域/SE_受试者元素.md) | 4 | `SEGRPID`、`SEREFID`、`SESPID`、`SEDUR` |
| [SR](SDTM-IG教学/07_发现类About/SR_皮肤反应.md) | 4 | `FOCID`、`SRLNKID`、`SRLNKGRP`、`SRCLSIG` |
| [SU](SDTM-IG教学/04_干预类域/SU_物质使用.md) | 5 | `SUREASOC`、`VISITNUM`、`VISIT`、`VISITDY`、`SUDTC` |
| [SV](SDTM-IG教学/02_特殊用途域/SV_受试者访视.md) | 9 | `SVSEQ`、`SVGRPID`、`SVREFID`、`SVSPID`、`TAETORD`、`EPOCH`、`SVDTC`、`SVDY`、`SVDUR` |
| [TS](SDTM-IG教学/03_试验设计域/TS_试验汇总.md) | 1 | `TSVAL1` |
| [TU](SDTM-IG教学/06_发现类域/TU_肿瘤识别.md) | 1 | `TUSTAT` |
| [VS](SDTM-IG教学/06_发现类域/VS_生命体征.md) | 4 | `VSORNRLO`、`VSORNRHI`、`VSNRIND`、`VSLOINC` |

## 代码表中不能直接复制使用的行

下列为 2026-03-27 对照中未命中、无编号、未见表的记录，以及明确标为教学反例或需筛选的记录。同一行只列一次。未命中不自动等于错误，预置词仍要核对适用变量。

| 模板 | CSV 行 | 值 | 2026-03-27 | 教学用途 |
|---|---:|---|---|---|
| [AE_DS](SDTM-IG教学/11_Spec模板库/AE_DS_CodeLists_IG34.csv) | 6 | `U` | 预置 | 变量禁用 |
| [AE_DS](SDTM-IG教学/11_Spec模板库/AE_DS_CodeLists_IG34.csv) | 7 | `NA` | 预置 | 变量禁用 |
| [AE_DS](SDTM-IG教学/11_Spec模板库/AE_DS_CodeLists_IG34.csv) | 34 | `BEFORE/DURING` | 预置 | 变量禁用 |
| [AE_DS](SDTM-IG教学/11_Spec模板库/AE_DS_CodeLists_IG34.csv) | 35 | `DURING` | 预置 | 按变量筛选 |
| [AE_DS](SDTM-IG教学/11_Spec模板库/AE_DS_CodeLists_IG34.csv) | 36 | `DURING/AFTER` | 预置 | 按变量筛选 |
| [AE_DS](SDTM-IG教学/11_Spec模板库/AE_DS_CodeLists_IG34.csv) | 37 | `AFTER` | 预置 | 按变量筛选 |
| [AE_DS](SDTM-IG教学/11_Spec模板库/AE_DS_CodeLists_IG34.csv) | 38 | `COINCIDENT` | 预置 | 按变量筛选 |
| [AE_DS](SDTM-IG教学/11_Spec模板库/AE_DS_CodeLists_IG34.csv) | 39 | `ONGOING` | 预置 | 按变量筛选 |
| [AE_DS](SDTM-IG教学/11_Spec模板库/AE_DS_CodeLists_IG34.csv) | 62 | `OTHER` | 未命中 | 版本差异待核 |
| [AE_DS](SDTM-IG教学/11_Spec模板库/AE_DS_CodeLists_IG34.csv) | 63 | `UNKNOWN` | 未命中 | 扩展示例 |
| [AE_DS](SDTM-IG教学/11_Spec模板库/AE_DS_CodeLists_IG34.csv) | 66 | `ENROLLED` | 未命中 | 扩展示例 |
| [AE_DS](SDTM-IG教学/11_Spec模板库/AE_DS_CodeLists_IG34.csv) | 67 | `SCREENED` | 未命中 | 扩展示例 |
| [AE_DS](SDTM-IG教学/11_Spec模板库/AE_DS_CodeLists_IG34.csv) | 68 | `ASSIGNED` | 未命中 | 扩展示例 |
| [AE_DS](SDTM-IG教学/11_Spec模板库/AE_DS_CodeLists_IG34.csv) | 70 | `STUDY PARTICIPATION` | 无可比编号 | 仅供参考 |
| [AE_DS](SDTM-IG教学/11_Spec模板库/AE_DS_CodeLists_IG34.csv) | 71 | `STUDY TREATMENT` | 无可比编号 | 仅供参考 |
| [AE_DS](SDTM-IG教学/11_Spec模板库/AE_DS_CodeLists_IG34.csv) | 72 | `NOT RELATED / UNLIKELY RELATED / POSSIBLY RELATED / RELATED` | 无可比编号 | 仅供参考 |
| [AE_DS](SDTM-IG教学/11_Spec模板库/AE_DS_CodeLists_IG34.csv) | 73 | `NOT RELATED / UNLIKELY / POSSIBLE / PROBABLE / CAUSAL RELATIONSHIP` | 无可比编号 | 仅供参考 |
| [DM](SDTM-IG教学/11_Spec模板库/DM_CodeLists_IG34.csv) | 4 | `N` | 预置 | 变量禁用 |
| [DM](SDTM-IG教学/11_Spec模板库/DM_CodeLists_IG34.csv) | 5 | `U` | 预置 | 变量禁用 |
| [DM](SDTM-IG教学/11_Spec模板库/DM_CodeLists_IG34.csv) | 6 | `NA` | 预置 | 变量禁用 |
| [DM](SDTM-IG教学/11_Spec模板库/DM_CodeLists_IG34.csv) | 15 | `UNDIFFERENTIATED` | 未命中 | 仅供参考 |
| [DM](SDTM-IG教学/11_Spec模板库/DM_CodeLists_IG34.csv) | 16 | `AMERICAN INDIAN OR ALASKA NATIVE` | 本版未见表 | 版本差异待核 |
| [DM](SDTM-IG教学/11_Spec模板库/DM_CodeLists_IG34.csv) | 17 | `ASIAN` | 本版未见表 | 版本差异待核 |
| [DM](SDTM-IG教学/11_Spec模板库/DM_CodeLists_IG34.csv) | 18 | `BLACK OR AFRICAN AMERICAN` | 本版未见表 | 版本差异待核 |
| [DM](SDTM-IG教学/11_Spec模板库/DM_CodeLists_IG34.csv) | 19 | `NATIVE HAWAIIAN OR OTHER PACIFIC ISLANDER` | 本版未见表 | 版本差异待核 |
| [DM](SDTM-IG教学/11_Spec模板库/DM_CodeLists_IG34.csv) | 20 | `WHITE` | 本版未见表 | 版本差异待核 |
| [DM](SDTM-IG教学/11_Spec模板库/DM_CodeLists_IG34.csv) | 21 | `NOT REPORTED` | 本版未见表 | 版本差异待核 |
| [DM](SDTM-IG教学/11_Spec模板库/DM_CodeLists_IG34.csv) | 22 | `UNKNOWN` | 本版未见表 | 版本差异待核 |
| [DM](SDTM-IG教学/11_Spec模板库/DM_CodeLists_IG34.csv) | 23 | `MULTIPLE` | 本版未见表 | 版本差异待核 |
| [DM](SDTM-IG教学/11_Spec模板库/DM_CodeLists_IG34.csv) | 24 | `OTHER` | 本版未见表 | 版本差异待核 |
| [DM](SDTM-IG教学/11_Spec模板库/DM_CodeLists_IG34.csv) | 25 | `HISPANIC OR LATINO` | 本版未见表 | 版本差异待核 |
| [DM](SDTM-IG教学/11_Spec模板库/DM_CodeLists_IG34.csv) | 26 | `NOT HISPANIC OR LATINO` | 本版未见表 | 版本差异待核 |
| [DM](SDTM-IG教学/11_Spec模板库/DM_CodeLists_IG34.csv) | 27 | `NOT REPORTED` | 本版未见表 | 版本差异待核 |
| [DM](SDTM-IG教学/11_Spec模板库/DM_CodeLists_IG34.csv) | 28 | `UNKNOWN` | 本版未见表 | 版本差异待核 |
| [EX_CM](SDTM-IG教学/11_Spec模板库/EX_CM_CodeLists_IG34.csv) | 33 | `OTHER` | 未命中 | 扩展示例 |
| [EX_CM](SDTM-IG教学/11_Spec模板库/EX_CM_CodeLists_IG34.csv) | 110 | `mg/TABLET` | 预置 | 版本差异待核 |
| [EX_CM](SDTM-IG教学/11_Spec模板库/EX_CM_CodeLists_IG34.csv) | 111 | `ADVERSE EVENT` | 无可比编号 | 仅供参考 |
| [EX_CM](SDTM-IG教学/11_Spec模板库/EX_CM_CodeLists_IG34.csv) | 112 | `DOSE LIMITING TOXICITY` | 无可比编号 | 仅供参考 |
| [EX_CM](SDTM-IG教学/11_Spec模板库/EX_CM_CodeLists_IG34.csv) | 113 | `INJECTION SITE REACTION` | 无可比编号 | 仅供参考 |
| [EX_CM](SDTM-IG教学/11_Spec模板库/EX_CM_CodeLists_IG34.csv) | 114 | `REDUCED DUE TO TOXICITY` | 无可比编号 | 仅供参考 |
| [EX_CM](SDTM-IG教学/11_Spec模板库/EX_CM_CodeLists_IG34.csv) | 115 | `INCREASED DUE TO SUBOPTIMAL EFFICACY` | 无可比编号 | 仅供参考 |
| [EX_CM](SDTM-IG教学/11_Spec模板库/EX_CM_CodeLists_IG34.csv) | 116 | `WEIGHT CHANGE` | 无可比编号 | 仅供参考 |
| [EX_CM](SDTM-IG教学/11_Spec模板库/EX_CM_CodeLists_IG34.csv) | 117 | `DOSING ERROR` | 无可比编号 | 仅供参考 |
| [IS](SDTM-IG教学/11_Spec模板库/IS_CodeLists_IG34.csv) | 4 | `Y` | 预置 | 按变量筛选 |
| [IS](SDTM-IG教学/11_Spec模板库/IS_CodeLists_IG34.csv) | 5 | `N` | 预置 | 按变量筛选 |
| [IS](SDTM-IG教学/11_Spec模板库/IS_CodeLists_IG34.csv) | 30 | `ANIMAL MIX ANTIGENS, MULTIPLE` | 未命中 | 扩展示例 |
| [IS](SDTM-IG教学/11_Spec模板库/IS_CodeLists_IG34.csv) | 46 | `INSUFFICIENT` | 未命中 | 扩展示例 |
| [IS](SDTM-IG教学/11_Spec模板库/IS_CodeLists_IG34.csv) | 51 | `REPORTER GENE IMMUNOASSAY` | 未命中 | 扩展示例 |
| [IS](SDTM-IG教学/11_Spec模板库/IS_CodeLists_IG34.csv) | 63 | `Index Value` | 未命中 | 扩展示例 |
| [IS](SDTM-IG教学/11_Spec模板库/IS_CodeLists_IG34.csv) | 65 | `POSITIVE` | 无可比编号 | 仅供参考 |
| [IS](SDTM-IG教学/11_Spec模板库/IS_CodeLists_IG34.csv) | 66 | `NEGATIVE` | 无可比编号 | 仅供参考 |
| [IS](SDTM-IG教学/11_Spec模板库/IS_CodeLists_IG34.csv) | 67 | `EQUIVOCAL` | 无可比编号 | 仅供参考 |
| [IS](SDTM-IG教学/11_Spec模板库/IS_CodeLists_IG34.csv) | 68 | `INDETERMINATE` | 无可比编号 | 仅供参考 |
| [IS](SDTM-IG教学/11_Spec模板库/IS_CodeLists_IG34.csv) | 69 | `SPECKLED PATTERN` | 无可比编号 | 仅供参考 |
| [IS](SDTM-IG教学/11_Spec模板库/IS_CodeLists_IG34.csv) | 70 | `NUCLEOLAR PATTERN` | 无可比编号 | 仅供参考 |
| [IS](SDTM-IG教学/11_Spec模板库/IS_CodeLists_IG34.csv) | 71 | `STUDY VACCINE-RELATED IMMUNOGENICITY` | 无可比编号 | 仅供参考 |
| [IS](SDTM-IG教学/11_Spec模板库/IS_CodeLists_IG34.csv) | 72 | `NON-STUDY-RELATED IMMUNOGENICITY` | 无可比编号 | 仅供参考 |
| [IS](SDTM-IG教学/11_Spec模板库/IS_CodeLists_IG34.csv) | 73 | `ANTIDRUG ANTIBODIES` | 无可比编号 | 仅供参考 |
| [IS](SDTM-IG教学/11_Spec模板库/IS_CodeLists_IG34.csv) | 74 | `HUMORAL IMMUNITY` | 无可比编号 | 仅供参考 |
| [IS](SDTM-IG教学/11_Spec模板库/IS_CodeLists_IG34.csv) | 75 | `CELLULAR IMMUNITY` | 无可比编号 | 仅供参考 |
| [LB](SDTM-IG教学/11_Spec模板库/LB_CodeLists_IG34.csv) | 4 | `Y` | 预置 | 按变量筛选 |
| [LB](SDTM-IG教学/11_Spec模板库/LB_CodeLists_IG34.csv) | 5 | `N` | 预置 | 按变量筛选 |
| [LB](SDTM-IG教学/11_Spec模板库/LB_CodeLists_IG34.csv) | 6 | `U` | 预置 | 按变量筛选 |
| [LB](SDTM-IG教学/11_Spec模板库/LB_CodeLists_IG34.csv) | 7 | `NA` | 预置 | 按变量筛选 |
| [LB](SDTM-IG教学/11_Spec模板库/LB_CodeLists_IG34.csv) | 29 | `SUM` | 未命中 | 扩展示例 |
| [LB](SDTM-IG教学/11_Spec模板库/LB_CodeLists_IG34.csv) | 34 | `COLLAGEN INDUCED` | 未命中 | 扩展示例 |
| [LB](SDTM-IG教学/11_Spec模板库/LB_CodeLists_IG34.csv) | 35 | `FASTING` | 未命中 | 扩展示例 |
| [LB](SDTM-IG教学/11_Spec模板库/LB_CodeLists_IG34.csv) | 36 | `POSTPRANDIAL` | 未命中 | 扩展示例 |
| [LB](SDTM-IG教学/11_Spec模板库/LB_CodeLists_IG34.csv) | 77 | `THROAT SWAB` | 未命中 | 扩展示例 |
| [LB](SDTM-IG教学/11_Spec模板库/LB_CodeLists_IG34.csv) | 78 | `NASOPHARYNGEAL SWAB` | 未命中 | 扩展示例 |
| [LB](SDTM-IG教学/11_Spec模板库/LB_CodeLists_IG34.csv) | 86 | `INSUFFICIENT` | 未命中 | 扩展示例 |
| [LB](SDTM-IG教学/11_Spec模板库/LB_CodeLists_IG34.csv) | 87 | `TURBID` | 未命中 | 扩展示例 |
| [LB](SDTM-IG教学/11_Spec模板库/LB_CodeLists_IG34.csv) | 89 | `DILUTED` | 预置 | 版本差异待核 |
| [LB](SDTM-IG教学/11_Spec模板库/LB_CodeLists_IG34.csv) | 90 | `NEGATIVE` | 无可比编号 | 仅供参考 |
| [LB](SDTM-IG教学/11_Spec模板库/LB_CodeLists_IG34.csv) | 91 | `POSITIVE` | 无可比编号 | 仅供参考 |
| [LB](SDTM-IG教学/11_Spec模板库/LB_CodeLists_IG34.csv) | 92 | `TRACE` | 无可比编号 | 仅供参考 |
| [LB](SDTM-IG教学/11_Spec模板库/LB_CodeLists_IG34.csv) | 93 | `1+` | 无可比编号 | 仅供参考 |
| [LB](SDTM-IG教学/11_Spec模板库/LB_CodeLists_IG34.csv) | 94 | `2+` | 无可比编号 | 仅供参考 |
| [LB](SDTM-IG教学/11_Spec模板库/LB_CodeLists_IG34.csv) | 95 | `3+` | 无可比编号 | 仅供参考 |
| [LB](SDTM-IG教学/11_Spec模板库/LB_CodeLists_IG34.csv) | 96 | `4+` | 无可比编号 | 仅供参考 |
| [LB](SDTM-IG教学/11_Spec模板库/LB_CodeLists_IG34.csv) | 97 | `SMALL` | 无可比编号 | 仅供参考 |
| [LB](SDTM-IG教学/11_Spec模板库/LB_CodeLists_IG34.csv) | 98 | `MODERATE` | 无可比编号 | 仅供参考 |
| [LB](SDTM-IG教学/11_Spec模板库/LB_CodeLists_IG34.csv) | 99 | `LARGE` | 无可比编号 | 仅供参考 |
| [LB](SDTM-IG教学/11_Spec模板库/LB_CodeLists_IG34.csv) | 100 | `ABSENT` | 无可比编号 | 仅供参考 |
| [LB](SDTM-IG教学/11_Spec模板库/LB_CodeLists_IG34.csv) | 101 | `PRESENT` | 无可比编号 | 仅供参考 |
| [LB](SDTM-IG教学/11_Spec模板库/LB_CodeLists_IG34.csv) | 102 | `NORMAL` | 无可比编号 | 仅供参考 |
| [LB](SDTM-IG教学/11_Spec模板库/LB_CodeLists_IG34.csv) | 103 | `ABNORMAL` | 无可比编号 | 仅供参考 |
| [LB](SDTM-IG教学/11_Spec模板库/LB_CodeLists_IG34.csv) | 104 | `EQUIVOCAL` | 无可比编号 | 仅供参考 |
| [LB](SDTM-IG教学/11_Spec模板库/LB_CodeLists_IG34.csv) | 105 | `BORDERLINE` | 无可比编号 | 仅供参考 |
| [LB](SDTM-IG教学/11_Spec模板库/LB_CodeLists_IG34.csv) | 106 | `INDETERMINATE` | 无可比编号 | 仅供参考 |
| [LB](SDTM-IG教学/11_Spec模板库/LB_CodeLists_IG34.csv) | 107 | `REACTIVE` | 无可比编号 | 仅供参考 |
| [LB](SDTM-IG教学/11_Spec模板库/LB_CodeLists_IG34.csv) | 108 | `NONREACTIVE` | 无可比编号 | 仅供参考 |
| [LB](SDTM-IG教学/11_Spec模板库/LB_CodeLists_IG34.csv) | 109 | `NOT DETECTED` | 无可比编号 | 仅供参考 |
| [LB](SDTM-IG教学/11_Spec模板库/LB_CodeLists_IG34.csv) | 248 | `RFATAB` | 预置 | 仅供参考 |
| [LB](SDTM-IG教学/11_Spec模板库/LB_CodeLists_IG34.csv) | 251 | `HBSAG` | 预置 | 仅供参考 |
| [LB](SDTM-IG教学/11_Spec模板库/LB_CodeLists_IG34.csv) | 252 | `HBSAB` | 无可比编号 | 仅供参考 |
| [LB](SDTM-IG教学/11_Spec模板库/LB_CodeLists_IG34.csv) | 253 | `HBCAB` | 无可比编号 | 仅供参考 |
| [LB](SDTM-IG教学/11_Spec模板库/LB_CodeLists_IG34.csv) | 254 | `HBEAG` | 预置 | 仅供参考 |
| [LB](SDTM-IG教学/11_Spec模板库/LB_CodeLists_IG34.csv) | 255 | `HBEAB` | 无可比编号 | 仅供参考 |
| [LB](SDTM-IG教学/11_Spec模板库/LB_CodeLists_IG34.csv) | 256 | `HCVAB` | 无可比编号 | 仅供参考 |
| [LB](SDTM-IG教学/11_Spec模板库/LB_CodeLists_IG34.csv) | 257 | `HIVAB` | 无可比编号 | 仅供参考 |
| [LB](SDTM-IG教学/11_Spec模板库/LB_CodeLists_IG34.csv) | 258 | `HBVDNA` | 无可比编号 | 仅供参考 |
| [LB](SDTM-IG教学/11_Spec模板库/LB_CodeLists_IG34.csv) | 259 | `HCVRNA` | 无可比编号 | 仅供参考 |
| [PC_PP](SDTM-IG教学/11_Spec模板库/PC_PP_CodeLists_IG34.csv) | 10 | `BLQ` | 无可比编号 | 仅供参考 |
| [SV](SDTM-IG教学/11_Spec模板库/SV_CodeLists_IG34.csv) | 4 | `N` | 预置 | 变量禁用 |
| [SV](SDTM-IG教学/11_Spec模板库/SV_CodeLists_IG34.csv) | 5 | `U` | 预置 | 变量禁用 |
| [SV](SDTM-IG教学/11_Spec模板库/SV_CodeLists_IG34.csv) | 6 | `NA` | 预置 | 变量禁用 |
| [SV](SDTM-IG教学/11_Spec模板库/SV_CodeLists_IG34.csv) | 9 | `U` | 预置 | 仅供参考 |
| [SV](SDTM-IG教学/11_Spec模板库/SV_CodeLists_IG34.csv) | 10 | `NA` | 预置 | 仅供参考 |
| [SV](SDTM-IG教学/11_Spec模板库/SV_CodeLists_IG34.csv) | 13 | `U` | 预置 | 仅供参考 |
| [SV](SDTM-IG教学/11_Spec模板库/SV_CodeLists_IG34.csv) | 14 | `NA` | 预置 | 仅供参考 |
| [SV](SDTM-IG教学/11_Spec模板库/SV_CodeLists_IG34.csv) | 24 | `SUBJECT LACKED TRANSPORTATION` | 无可比编号 | 仅供参考 |
| [SV](SDTM-IG教学/11_Spec模板库/SV_CodeLists_IG34.csv) | 25 | `CLINIC CLOSED DUE TO BAD WEATHER` | 无可比编号 | 仅供参考 |
| [SV](SDTM-IG教学/11_Spec模板库/SV_CodeLists_IG34.csv) | 26 | `SUBJECT WITHDREW CONSENT` | 无可比编号 | 仅供参考 |
| [TS](SDTM-IG教学/11_Spec模板库/TS_CodeLists_IG34.csv) | 49 | `NI` | 无可比编号 | 仅供参考 |
| [TS](SDTM-IG教学/11_Spec模板库/TS_CodeLists_IG34.csv) | 50 | `INV` | 无可比编号 | 仅供参考 |
| [TS](SDTM-IG教学/11_Spec模板库/TS_CodeLists_IG34.csv) | 51 | `OTH` | 无可比编号 | 仅供参考 |
| [TS](SDTM-IG教学/11_Spec模板库/TS_CodeLists_IG34.csv) | 52 | `PINF` | 无可比编号 | 仅供参考 |
| [TS](SDTM-IG教学/11_Spec模板库/TS_CodeLists_IG34.csv) | 53 | `NINF` | 无可比编号 | 仅供参考 |
| [TS](SDTM-IG教学/11_Spec模板库/TS_CodeLists_IG34.csv) | 54 | `UNC` | 无可比编号 | 仅供参考 |
| [TS](SDTM-IG教学/11_Spec模板库/TS_CodeLists_IG34.csv) | 55 | `DER` | 无可比编号 | 仅供参考 |
| [TS](SDTM-IG教学/11_Spec模板库/TS_CodeLists_IG34.csv) | 56 | `UNK` | 无可比编号 | 仅供参考 |
| [TS](SDTM-IG教学/11_Spec模板库/TS_CodeLists_IG34.csv) | 57 | `ASKU` | 无可比编号 | 仅供参考 |
| [TS](SDTM-IG教学/11_Spec模板库/TS_CodeLists_IG34.csv) | 58 | `NAV` | 无可比编号 | 仅供参考 |
| [TS](SDTM-IG教学/11_Spec模板库/TS_CodeLists_IG34.csv) | 59 | `NASK` | 无可比编号 | 仅供参考 |
| [TS](SDTM-IG教学/11_Spec模板库/TS_CodeLists_IG34.csv) | 60 | `QS` | 无可比编号 | 仅供参考 |
| [TS](SDTM-IG教学/11_Spec模板库/TS_CodeLists_IG34.csv) | 61 | `TRC` | 无可比编号 | 仅供参考 |
| [TS](SDTM-IG教学/11_Spec模板库/TS_CodeLists_IG34.csv) | 62 | `MSK` | 无可比编号 | 仅供参考 |
| [TS](SDTM-IG教学/11_Spec模板库/TS_CodeLists_IG34.csv) | 63 | `NA` | 无可比编号 | 仅供参考 |
| [TU_TR_RS](SDTM-IG教学/11_Spec模板库/TU_TR_RS_CodeLists_IG34.csv) | 21 | `BENIGN ABNORMALITY` | 未命中 | 仅供参考 |
| [TU_TR_RS](SDTM-IG教学/11_Spec模板库/TU_TR_RS_CodeLists_IG34.csv) | 27 | `CONTRALATERAL` | 未命中 | 扩展示例 |
| [TU_TR_RS](SDTM-IG教学/11_Spec模板库/TU_TR_RS_CodeLists_IG34.csv) | 59 | `WHO` | 未命中 | 扩展示例 |
| [TU_TR_RS](SDTM-IG教学/11_Spec模板库/TU_TR_RS_CodeLists_IG34.csv) | 63 | `NYHA CLASS` | 未命中 | 扩展示例 |
| [TU_TR_RS](SDTM-IG教学/11_Spec模板库/TU_TR_RS_CodeLists_IG34.csv) | 74 | `PDIND` | 预置 | 版本差异待核 |
| [TU_TR_RS](SDTM-IG教学/11_Spec模板库/TU_TR_RS_CodeLists_IG34.csv) | 83 | `Progressive Disease Indicator` | 预置 | 版本差异待核 |
| [TU_TR_RS](SDTM-IG教学/11_Spec模板库/TU_TR_RS_CodeLists_IG34.csv) | 97 | `NOT APPLICABLE` | 未命中 | 扩展示例 |
| [TU_TR_RS](SDTM-IG教学/11_Spec模板库/TU_TR_RS_CodeLists_IG34.csv) | 102 | `CT SCAN` | 未命中 | 跨表扩展示例 |
| [TU_TR_RS](SDTM-IG教学/11_Spec模板库/TU_TR_RS_CodeLists_IG34.csv) | 103 | `MRI` | 未命中 | 跨表扩展示例 |
| [VS_EG_PE](SDTM-IG教学/11_Spec模板库/VS_EG_PE_CodeLists_IG34.csv) | 5 | `Y` | 预置 | 按变量筛选 |
| [VS_EG_PE](SDTM-IG教学/11_Spec模板库/VS_EG_PE_CodeLists_IG34.csv) | 6 | `N` | 预置 | 按变量筛选 |
| [VS_EG_PE](SDTM-IG教学/11_Spec模板库/VS_EG_PE_CodeLists_IG34.csv) | 23 | `O2FLOW` | 未命中 | 扩展示例 |
| [VS_EG_PE](SDTM-IG教学/11_Spec模板库/VS_EG_PE_CodeLists_IG34.csv) | 51 | `L/min` | 未命中 | 跨表扩展示例 |
| [VS_EG_PE](SDTM-IG教学/11_Spec模板库/VS_EG_PE_CodeLists_IG34.csv) | 62 | `QTCIAG` | 未命中 | 扩展示例 |
| [VS_EG_PE](SDTM-IG教学/11_Spec模板库/VS_EG_PE_CodeLists_IG34.csv) | 115 | `VISUAL INSPECTION` | 预置 | 版本差异待核 |
| [VS_EG_PE](SDTM-IG教学/11_Spec模板库/VS_EG_PE_CodeLists_IG34.csv) | 135 | `PHYSEXAM` | 无可比编号 | 申办方示例 |
| [VS_EG_PE](SDTM-IG教学/11_Spec模板库/VS_EG_PE_CodeLists_IG34.csv) | 136 | `GENAPP` | 无可比编号 | 申办方示例 |
| [VS_EG_PE](SDTM-IG教学/11_Spec模板库/VS_EG_PE_CodeLists_IG34.csv) | 137 | `HEAD` | 无可比编号 | 申办方示例 |
| [VS_EG_PE](SDTM-IG教学/11_Spec模板库/VS_EG_PE_CodeLists_IG34.csv) | 138 | `EYES` | 无可比编号 | 申办方示例 |
| [VS_EG_PE](SDTM-IG教学/11_Spec模板库/VS_EG_PE_CodeLists_IG34.csv) | 139 | `ENT` | 无可比编号 | 申办方示例 |
| [VS_EG_PE](SDTM-IG教学/11_Spec模板库/VS_EG_PE_CodeLists_IG34.csv) | 140 | `HEENT` | 无可比编号 | 申办方示例 |
| [VS_EG_PE](SDTM-IG教学/11_Spec模板库/VS_EG_PE_CodeLists_IG34.csv) | 141 | `NECK` | 无可比编号 | 申办方示例 |
| [VS_EG_PE](SDTM-IG教学/11_Spec模板库/VS_EG_PE_CodeLists_IG34.csv) | 142 | `SKIN` | 无可比编号 | 申办方示例 |
| [VS_EG_PE](SDTM-IG教学/11_Spec模板库/VS_EG_PE_CodeLists_IG34.csv) | 143 | `LYMPHNOD` | 无可比编号 | 申办方示例 |
| [VS_EG_PE](SDTM-IG教学/11_Spec模板库/VS_EG_PE_CodeLists_IG34.csv) | 144 | `HEART` | 无可比编号 | 申办方示例 |
| [VS_EG_PE](SDTM-IG教学/11_Spec模板库/VS_EG_PE_CodeLists_IG34.csv) | 145 | `LUNGS` | 无可比编号 | 申办方示例 |
| [VS_EG_PE](SDTM-IG教学/11_Spec模板库/VS_EG_PE_CodeLists_IG34.csv) | 146 | `CHEST` | 无可比编号 | 申办方示例 |
| [VS_EG_PE](SDTM-IG教学/11_Spec模板库/VS_EG_PE_CodeLists_IG34.csv) | 147 | `ABDOMEN` | 无可比编号 | 申办方示例 |
| [VS_EG_PE](SDTM-IG教学/11_Spec模板库/VS_EG_PE_CodeLists_IG34.csv) | 148 | `MUSCSKEL` | 无可比编号 | 申办方示例 |
| [VS_EG_PE](SDTM-IG教学/11_Spec模板库/VS_EG_PE_CodeLists_IG34.csv) | 149 | `EXTREM` | 无可比编号 | 申办方示例 |
| [VS_EG_PE](SDTM-IG教学/11_Spec模板库/VS_EG_PE_CodeLists_IG34.csv) | 150 | `NEURO` | 无可比编号 | 申办方示例 |
| [VS_EG_PE](SDTM-IG教学/11_Spec模板库/VS_EG_PE_CodeLists_IG34.csv) | 151 | `RECTAL` | 无可比编号 | 申办方示例 |
| [VS_EG_PE](SDTM-IG教学/11_Spec模板库/VS_EG_PE_CodeLists_IG34.csv) | 152 | `GENITO` | 无可比编号 | 申办方示例 |
