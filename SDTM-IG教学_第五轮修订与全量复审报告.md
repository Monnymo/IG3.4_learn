# SDTM-IG 教学第五轮修订与全量复审报告

**8 组问题均有官方依据，已修订。** 对 [教学目录](SDTM-IG教学) 的 160 份文件复审后，实际改动 16 篇讲义、18 份 CSV。其余 126 份保持原样。CSV 共改 43 行，只改说明和备注，保留字段定义、提交值、顺序和版本标记。

[SDTMIG_v3.4_来源索引](SDTMIG_v3.4_来源索引.md) · [官方原文目录](SDTMIG_v3.4_来源文件/CDISC_登录下载/下载目录.md) · [标准外内容与取舍](SDTM-IG教学_标准外内容清单.md) · [变量和数据集逐行出处](SDTMIG_v3.4_来源文件/变量逐行出处.md) · [代码表逐行出处](SDTMIG_v3.4_来源文件/代码表逐行出处.md)

## 逐项核实与处理

下表按原报告编号排列。页码从 PDF 首页起算。工作簿用工作表及行列定位，XML 用元素或标识符定位。勘误阅读版的页码为离线排版页序。

| 原编号及问题 | 核实及修改 | 官方依据 |
|---|---|---|
| 1　LBORRES 的来源层级 | [09](SDTM-IG教学/01_基础/09_DefineXML与Pinnacle21.md) 中 HGB、尿糖同为 Collected / Vendor。父变量保留一处 Origin，删除两个值级重复项。若全部值级均已写明来源，父级不再重复。 | [Define 2.1 第 83 页](SDTMIG_v3.4_来源文件/CDISC_登录下载/Define-XML_v2.1.pdf#page=83) |
| 2　计划与非计划访视 | [PC](SDTM-IG教学/06_发现类域/PC_药代动力学浓度.md)、[PP](SDTM-IG教学/06_发现类域/PP_药代动力学参数.md)、[SC](SDTM-IG教学/06_发现类域/SC_受试者特征.md)、[SS](SDTM-IG教学/06_发现类域/SS_受试者状态.md)、[PE](SDTM-IG教学/06_发现类域/PE_体格检查.md)、[VS](SDTM-IG教学/06_发现类域/VS_生命体征.md) 及相关模板分开处理。计划访视按 TV，非计划访视的 VISIT 可空、通用或单独命名，VISITDY 留空。实际日按适用的研究日字段记录。电话接触先判断是否构成访视，构成时核对 SV，不因此补建 TV。 | [IG 3.4 第 42 页](SDTMIG_v3.4_来源文件/CDISC_登录下载/SDTMIG_v3.4-FINAL_2022-07-21.pdf#page=42)、[IG 3.4 第 87 页](SDTMIG_v3.4_来源文件/CDISC_登录下载/SDTMIG_v3.4-FINAL_2022-07-21.pdf#page=87)、[IG 3.4 第 88 页](SDTMIG_v3.4_来源文件/CDISC_登录下载/SDTMIG_v3.4-FINAL_2022-07-21.pdf#page=88)。CO 另见 [IG 3.4 第 61 页](SDTMIG_v3.4_来源文件/CDISC_登录下载/SDTMIG_v3.4-FINAL_2022-07-21.pdf#page=61) |
| 3　EX 的访视字段 | [EX](SDTM-IG教学/04_干预类域/EX_暴露.md) 与模板按恒定剂量区间内的实际暴露是否完全限于一次临床接触来判断。连续居家服药不能套用领药访视号，地点或一次远程联络本身不足以作决定。 | [IG 3.4 第 106 页](SDTMIG_v3.4_来源文件/CDISC_登录下载/SDTMIG_v3.4-FINAL_2022-07-21.pdf#page=106) 假设 4a、[IG 3.4 第 88 页](SDTMIG_v3.4_来源文件/CDISC_登录下载/SDTMIG_v3.4-FINAL_2022-07-21.pdf#page=88) |
| 4　DISEQ 唯一性 | [DI](SDTM-IG教学/09_研究参考/DI_器械标识.md) 中以 STUDYID、SPDEVID、DIPARMCD、DISEQ 组合查重。每台器械每个参数均只有一个值时，序号均取 1。保留原例跨参数的 1、2，并注明不能据例推导全局连续规则。 | [器械 IG 1.1 第 13 页](SDTMIG_v3.4_来源文件/CDISC_登录下载/SDTMIG-MD_v1.1.pdf#page=13)、[器械 IG 1.1 第 14 页](SDTMIG_v3.4_来源文件/CDISC_登录下载/SDTMIG-MD_v1.1.pdf#page=14)、[器械 IG 1.1 第 16 页](SDTMIG_v3.4_来源文件/CDISC_登录下载/SDTMIG-MD_v1.1.pdf#page=16)、[IG 3.4 第 263 页](SDTMIG_v3.4_来源文件/CDISC_登录下载/SDTMIG_v3.4-FINAL_2022-07-21.pdf#page=263) |
| 5　VLM 和 aCRF | [04](SDTM-IG教学/01_基础/04_变量角色与Core属性.md)、[09](SDTM-IG教学/01_基础/09_DefineXML与Pinnacle21.md) 改为按实际元数据差异判断值级定义。采集与派生值同列时要在值级区分。Collected 且来源为 Investigator 或 Subject 时，DocumentRef 必须关联 aCRF 的 leaf。 | [IG 3.4 第 26 页](SDTMIG_v3.4_来源文件/CDISC_登录下载/SDTMIG_v3.4-FINAL_2022-07-21.pdf#page=26) §4.1.8.2、[Define 2.1 第 32 页](SDTMIG_v3.4_来源文件/CDISC_登录下载/Define-XML_v2.1.pdf#page=32)、[Define 2.1 第 44 页](SDTMIG_v3.4_来源文件/CDISC_登录下载/Define-XML_v2.1.pdf#page=44)、[Define 2.1 第 45 页](SDTMIG_v3.4_来源文件/CDISC_登录下载/Define-XML_v2.1.pdf#page=45)、[Define 2.1 第 83 页](SDTMIG_v3.4_来源文件/CDISC_登录下载/Define-XML_v2.1.pdf#page=83) |
| 6　长度与存储 | [00](SDTM-IG教学/00_SDTM教程总索引.md)、[05](SDTM-IG教学/01_基础/05_变量命名与派生规则.md)、[07](SDTM-IG教学/01_基础/07_受控术语与编码.md)、[09](SDTM-IG教学/01_基础/09_DefineXML与Pinnacle21.md) 分开说明项目允许的最长字符值、整数宽度及浮点精度。−365 到 999 的整数最大宽度为 4。368 行数值列的存储建议 8 保留，不能直接批量写进 Define。 | [IG 3.4 第 36 页](SDTMIG_v3.4_来源文件/CDISC_登录下载/SDTMIG_v3.4-FINAL_2022-07-21.pdf#page=36) §4.2.9、[Define 2.1 第 29 页](SDTMIG_v3.4_来源文件/CDISC_登录下载/Define-XML_v2.1.pdf#page=29)、[Define 2.1 第 81 页](SDTMIG_v3.4_来源文件/CDISC_登录下载/Define-XML_v2.1.pdf#page=81) |
| 7　PC、PP 示例键 | [PC](SDTM-IG教学/06_发现类域/PC_药代动力学浓度.md)、[PP](SDTM-IG教学/06_发现类域/PP_药代动力学参数.md) 指向 §3.2.1 的示例表，§3.2.1.1 说明实际键的选择。PP 示例键末项为 PPRFTDTC，域表未列 VISITNUM，按访视信息和粒度决定是否追加。相同时间点编号本身不足以判重。 | [IG 3.4 第 17 页](SDTMIG_v3.4_来源文件/CDISC_登录下载/SDTMIG_v3.4-FINAL_2022-07-21.pdf#page=17)、[IG 3.4 第 19 页](SDTMIG_v3.4_来源文件/CDISC_登录下载/SDTMIG_v3.4-FINAL_2022-07-21.pdf#page=19)、[IG 3.4 第 20 页](SDTMIG_v3.4_来源文件/CDISC_登录下载/SDTMIG_v3.4-FINAL_2022-07-21.pdf#page=20)、[IG 3.4 第 21 页](SDTMIG_v3.4_来源文件/CDISC_登录下载/SDTMIG_v3.4-FINAL_2022-07-21.pdf#page=21)、[IG 3.4 第 271 页](SDTMIG_v3.4_来源文件/CDISC_登录下载/SDTMIG_v3.4-FINAL_2022-07-21.pdf#page=271)、[IG 3.4 第 272 页](SDTMIG_v3.4_来源文件/CDISC_登录下载/SDTMIG_v3.4-FINAL_2022-07-21.pdf#page=272)、[IG 3.4 第 273 页](SDTMIG_v3.4_来源文件/CDISC_登录下载/SDTMIG_v3.4-FINAL_2022-07-21.pdf#page=273)、[IG 3.4 第 275 页](SDTMIG_v3.4_来源文件/CDISC_登录下载/SDTMIG_v3.4-FINAL_2022-07-21.pdf#page=275)。旧版对照见 [IG 3.3 第 19 页](SDTMIG_v3.4_来源文件/CDISC_登录下载/SDTMIG_v3.3_FINAL.pdf#page=19) |
| 8　种族与族裔 | [DM](SDTM-IG教学/02_特殊用途域/DM_人口学.md)、[CT_DM](SDTM-IG教学/10_受控术语库/CT_DM_国家与细分种族民族.md) 及 DM 代码表注明第 61 包起 RACE、ETHNIC 码表弃用，映射停止维护。保留 IG 3.4 的 DM 变量定义与历史提交值。 | [官方映射工作簿](SDTMIG_v3.4_来源文件/CDISC_登录下载/Racec-Ethnicc_Codetable_Mapping_2026-03-27.xlsx) 的 `Notice of Deprecation!A1`、[IG 3.4 第 63 页](SDTMIG_v3.4_来源文件/CDISC_登录下载/SDTMIG_v3.4-FINAL_2022-07-21.pdf#page=63)、[IG 3.4 第 74 页](SDTMIG_v3.4_来源文件/CDISC_登录下载/SDTMIG_v3.4-FINAL_2022-07-21.pdf#page=74)、[NCI 2024-09-27 第 1308 页](SDTMIG_v3.4_来源文件/SDTM_CT_2024-09-27.pdf#page=1308)、[第 493 页](SDTMIG_v3.4_来源文件/SDTM_CT_2024-09-27.pdf#page=493) |

**第 8 组的版本差异**　[99 行映射核对](SDTMIG_v3.4_来源文件/CDISC_登录下载/种族族裔映射核对.md) 按工作簿 B 列精确匹配。43 个种族词命中 39 个，OTHER ASIAN、SOUTH AFRICAN、CAUCASIAN、HISPANIC WHITE 均保留为待项目确认的教学归类。6 个命中项的上级代码为 C41219，工作簿 RACEC_Mapping_2026-03-27 的 E 列比历史提交值少 OTHER，可查第 106 行。56 个民族示例命中 55 个，[IG 3.4 第 74 页](SDTMIG_v3.4_来源文件/CDISC_登录下载/SDTMIG_v3.4-FINAL_2022-07-21.pdf#page=74) 用 HAN CHINESE，ETHNICC_Mapping_2026-03-27 第 33 行 B 列用 HAN，G 列为 Han Chinese。未做全局替换。

## 改后复审

| 范围 | 检查结果 |
|---|---|
| 86 篇讲义 | 扫描 1,261 张 Markdown 表的列数、双链及本地文件链接。对照本轮 8 组主题交叉查找相同表述，补改访视、示例键与来源说明。 |
| 74 份 CSV | 63 份变量表、10 份代码表、1 份数据集总表。核查列数、编码、变量顺序及重复名，总表 63 行所列键变量均能在对应模板定位。 |
| 1,917 个域表变量 | 逐行对照 IG 3.4 域表名称、标签、类型、角色和 Core，并查找讲义对应行。角色与原 PDF 不同的 17 项均对应[官方更正阅读版第 2 页](SDTMIG_v3.4_官方勘误.pdf#page=2)，已保留勘误结果。 |
| 2,044 个变量行 | [模型逐行定位](SDTMIG_v3.4_来源文件/CDISC_登录下载/2044行变量模型对照.md)覆盖 1,917 个域表项和 127 个追加候选项。含 COVAL1、TSVAL1 两个续段。类型核对一致，TIRL 与 TIVERS 回读 [SDTM 2.0 第 59 页](SDTMIG_v3.4_来源文件/CDISC_登录下载/SDTM_v2.0.pdf#page=59) 均为 Char。追加项仍需按域假设判断。 |
| 992 行代码 | 按 NCI 2024-09-27、2026-03-27、2026-09-25 版本复查逐行出处。按表号及值精确命中分别为 872、864、864 行。每版 210 对短码和名称均对应同一概念。未命中项含无表号、外部字典及版本差异，不能直接视为允许扩展。 |
| Define 与规则 | 07、09 共 7 段 XML 放入示例外壳后通过[官方 Define 2.1 架构](SDTMIG_v3.4_来源文件/CDISC_登录下载/schema/cdisc-define-2.1/define2-1-0.xsd)。另查 LBORRES 父级来源 1 处、两个值级各 0 处。58 个规则号可在[本地规则及行号](SDTMIG_v3.4_来源文件/校验规则出处.md)定位。 |

### 保留的角色差异

[02](SDTM-IG教学/01_基础/02_IG_Model_CT_DefineXML的关系.md) 已补充 [Define 2.1 第 73 页](SDTMIG_v3.4_来源文件/CDISC_登录下载/Define-XML_v2.1.pdf#page=73) 的角色选取原则。IG 域表已定义的变量，采用对应域角色并核实勘误。以下三项不直接套用通用模型。

| 变量 | 教学库采用 | 来源 |
|---|---|---|
| CMROUTE | Variable Qualifier | [IG 3.4 第 99 页](SDTMIG_v3.4_来源文件/CDISC_登录下载/SDTMIG_v3.4-FINAL_2022-07-21.pdf#page=99)、[SDTM 2.0 第 14 页](SDTMIG_v3.4_来源文件/CDISC_登录下载/SDTM_v2.0.pdf#page=14) |
| MITSTDTL | Record Qualifier | [IG 3.4 第 264 页](SDTMIG_v3.4_来源文件/CDISC_登录下载/SDTMIG_v3.4-FINAL_2022-07-21.pdf#page=264)、[SDTM 2.0 第 24 页](SDTMIG_v3.4_来源文件/CDISC_登录下载/SDTM_v2.0.pdf#page=24) |
| VSLAT | Record Qualifier | [IG 3.4 第 359 页](SDTMIG_v3.4_来源文件/CDISC_登录下载/SDTMIG_v3.4-FINAL_2022-07-21.pdf#page=359)、[勘误第 2 页](SDTMIG_v3.4_官方勘误.pdf#page=2)、[SDTM 2.0 第 29 页](SDTMIG_v3.4_来源文件/CDISC_登录下载/SDTM_v2.0.pdf#page=29) |

### 实施时仍要核对的内容

- 第 09 章是教学片段。省略的 13 个目标为 `IT.AE.` 下的 STUDYID、DOMAIN、USUBJID、AESEQ、AETERM、AEDECOD、AESTDTC、AEENDTC，另有 `IT.LB.LBTESTCD`、`IT.LB.LBSPEC`、`IT.SUPPDM.QNAM`、`CL.AESEV`、`CL.QUALRES`。递交前需补全对应对象及文件引用。
- 本轮对全部文件做了结构和交叉检查，对标准变量、术语和八组问题做了原文核对。未逐句独立认证译文、练习、外部授权词典和特定项目假设，未使用真实数据运行 P21、生成完整递交包或回读 XPT。

## 修改位置

下表为相对本轮开始时的实际差异，行号按修改后文件计算。删除两处重复 Origin 的位置可查第 09 章 HGB 与 GLUC.URINE 的 ItemDef。CSV 行号包括表头。

| 文件 | 修改行 |
|---|---|
| [00_SDTM教程总索引.md](SDTM-IG教学/00_SDTM教程总索引.md) | 250 |
| [02_IG_Model_CT_DefineXML的关系.md](SDTM-IG教学/01_基础/02_IG_Model_CT_DefineXML的关系.md) | 82 |
| [04_变量角色与Core属性.md](SDTM-IG教学/01_基础/04_变量角色与Core属性.md) | 186、190、197、201 |
| [05_变量命名与派生规则.md](SDTM-IG教学/01_基础/05_变量命名与派生规则.md) | 116 |
| [07_受控术语与编码.md](SDTM-IG教学/01_基础/07_受控术语与编码.md) | 234 |
| [09_DefineXML与Pinnacle21.md](SDTM-IG教学/01_基础/09_DefineXML与Pinnacle21.md) | 27、66、93、104、226、230、233、262、278、325、332、448、624–625 |
| [DM_人口学.md](SDTM-IG教学/02_特殊用途域/DM_人口学.md) | 221、272 |
| [EX_暴露.md](SDTM-IG教学/04_干预类域/EX_暴露.md) | 97、176、229、262、307 |
| [PC_药代动力学浓度.md](SDTM-IG教学/06_发现类域/PC_药代动力学浓度.md) | 74、133、143、269、304、350 |
| [PE_体格检查.md](SDTM-IG教学/06_发现类域/PE_体格检查.md) | 110 |
| [PP_药代动力学参数.md](SDTM-IG教学/06_发现类域/PP_药代动力学参数.md) | 32、72、80、122、234、280、283、298、337–338 |
| [SC_受试者特征.md](SDTM-IG教学/06_发现类域/SC_受试者特征.md) | 127 |
| [SS_受试者状态.md](SDTM-IG教学/06_发现类域/SS_受试者状态.md) | 177、210、222、239 |
| [VS_生命体征.md](SDTM-IG教学/06_发现类域/VS_生命体征.md) | 114 |
| [DI_器械标识.md](SDTM-IG教学/09_研究参考/DI_器械标识.md) | 67、76、94–95、160 |
| [CT_DM_国家与细分种族民族.md](SDTM-IG教学/10_受控术语库/CT_DM_国家与细分种族民族.md) | 168、179、181、185–227、249、257、261–316 |
| [AG_Variables_IG34.csv](SDTM-IG教学/11_Spec模板库/AG_Variables_IG34.csv) | 30 |
| [CO_Variables_IG34.csv](SDTM-IG教学/11_Spec模板库/CO_Variables_IG34.csv) | 14–16 |
| [CV_Variables_IG34.csv](SDTM-IG教学/11_Spec模板库/CV_Variables_IG34.csv) | 32 |
| [DA_Variables_IG34.csv](SDTM-IG教学/11_Spec模板库/DA_Variables_IG34.csv) | 22 |
| [DM_CodeLists_IG34.csv](SDTM-IG教学/11_Spec模板库/DM_CodeLists_IG34.csv) | 16–28 |
| [EG_Variables_IG34.csv](SDTM-IG教学/11_Spec模板库/EG_Variables_IG34.csv) | 37 |
| [EX_Variables_IG34.csv](SDTM-IG教学/11_Spec模板库/EX_Variables_IG34.csv) | 27–29 |
| [IE_Variables_IG34.csv](SDTM-IG教学/11_Spec模板库/IE_Variables_IG34.csv) | 13 |
| [PC_Variables_IG34.csv](SDTM-IG教学/11_Spec模板库/PC_Variables_IG34.csv) | 31–33、41、44 |
| [PE_Variables_IG34.csv](SDTM-IG教学/11_Spec模板库/PE_Variables_IG34.csv) | 26 |
| [PP_Variables_IG34.csv](SDTM-IG教学/11_Spec模板库/PP_Variables_IG34.csv) | 20–22、28 |
| [RS_Variables_IG34.csv](SDTM-IG教学/11_Spec模板库/RS_Variables_IG34.csv) | 30 |
| [SC_Variables_IG34.csv](SDTM-IG教学/11_Spec模板库/SC_Variables_IG34.csv) | 21 |
| [SS_Variables_IG34.csv](SDTM-IG教学/11_Spec模板库/SS_Variables_IG34.csv) | 17–19 |
| [SV_Variables_IG34.csv](SDTM-IG教学/11_Spec模板库/SV_Variables_IG34.csv) | 9 |
| [TR_Variables_IG34.csv](SDTM-IG教学/11_Spec模板库/TR_Variables_IG34.csv) | 27 |
| [TU_Variables_IG34.csv](SDTM-IG教学/11_Spec模板库/TU_Variables_IG34.csv) | 27 |
| [VS_Variables_IG34.csv](SDTM-IG教学/11_Spec模板库/VS_Variables_IG34.csv) | 32 |

## 历史文件

8 个文件和 4 个目录已移入根目录的 `待手动删除_历史审阅与交叉复核附件`，未删除。内附归档清单和原路径。交叉复核附件及两个标废目录只整体移动。旧本地 XSD 已移出，现用官方包中的 schema。原版 IG、重发版、勘误、历史 CT 和现行索引均保留。现行教学文件和来源索引不依赖待删除目录。
