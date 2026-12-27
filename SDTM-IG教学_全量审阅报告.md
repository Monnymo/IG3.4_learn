# SDTM-IG 教学文件全量审阅报告

## 本轮结论

**原报告的 17 项均已逐条核实并处理，复审未发现这 17 项还有遗漏。** 修订了 23 篇 Markdown 和 10 份 CSV，其余 127 份教学文件未改动。报告单独计数。交叉复核附件、废弃审阅目录和 IG 原文均未改动，附件不在本次审阅范围内。

按原报告编号保留问题和修订依据。页码指向本地 [SDTMIG v3.4 原文](SDTMIG_v3.4.pdf)。IG 能判定变量含义和适用条件。涉及特定版本的术语、配置顺序或 XML 语法时，另查对应规范与本机文件。原文中的历史示例保留出处，供练习使用的改编表另作标注。

## 逐项核实和修改

| 编号 | 原问题 | IG 页码 | 核实结果和处理 | 修改文件 |
|---|---|---|---|---|
| 01 | 首剂筛选漏掉安慰剂 | [63](SDTMIG_v3.4.pdf#page=63)、[67](SDTMIG_v3.4.pdf#page=67)、[105–107](SDTMIG_v3.4.pdf#page=105) | 实际接受的安慰剂计入首次暴露。去掉正剂量门槛和对 `EXOCCUR` 的依赖，排除漏服及未给药。第 1 日服安慰剂、第 8 日服活性药时取第 1 日。 | [基础 09](SDTM-IG教学/01_基础/09_DefineXML与Pinnacle21.md) |
| 02 | 研究日计算不完整 | [41–42](SDTMIG_v3.4.pdf#page=41) | 同时修正 `MethodDef` 和算法表。只取日历日期，任一日期缺年月日则留空，非负日差加 1，负日差原样保留。同日即使事件早于参考时刻仍为第 1 日。 | [基础 09](SDTM-IG教学/01_基础/09_DefineXML与Pinnacle21.md) |
| 03 | 混用参考期、时点和采集措辞 | [43–45](SDTMIG_v3.4.pdf#page=43)、[99](SDTMIG_v3.4.pdf#page=99)、[130](SDTMIG_v3.4.pdf#page=130) | `PRIOR`、`CONTINUING` 按实际参照对象映射。单次评估仍持续时使用 `--ENRTPT=ONGOING` 并记录 `--ENTPT`。区分本节的 7 个值和 STENRF 主表的 8 个值。 | [基础 06](SDTM-IG教学/01_基础/06_日期时间与ISO8601.md)、[CM](SDTM-IG教学/04_干预类域/CM_合并用药.md)、[CM 变量表](SDTM-IG教学/11_Spec模板库/CM_Variables_IG34.csv)、[SU](SDTM-IG教学/04_干预类域/SU_物质使用.md)、[SU 变量表](SDTM-IG教学/11_Spec模板库/SU_Variables_IG34.csv) |
| 04 | 体检临床意义一律进补充域 | [57](SDTMIG_v3.4.pdf#page=57)、[317](SDTMIG_v3.4.pdf#page=317)、[459](SDTMIG_v3.4.pdf#page=459) | PE 假设 3 允许追加适用的 Findings 限定词。保留原表 30 项，新增 1 行 Additional 变量 `PECLSIG`。有采集依据才填写 Y 或 N，不能按异常与否推断。 | [总索引](SDTM-IG教学/00_SDTM教程总索引.md)、[PE](SDTM-IG教学/06_发现类域/PE_体格检查.md)、[PE 变量表](SDTM-IG教学/11_Spec模板库/PE_Variables_IG34.csv)、[体征术语](SDTM-IG教学/10_受控术语库/CT_VS_EG_PE_体征心电体格.md)、[VS/EG/PE 代码表](SDTM-IG教学/11_Spec模板库/VS_EG_PE_CodeLists_IG34.csv) |
| 05 | 生物样本标准变量误归补充域 | [22–23](SDTMIG_v3.4.pdf#page=22)、[198–199](SDTMIG_v3.4.pdf#page=198) | 按定义分别判断 `BSCLSIG`、`BSDRVFL`、`BSLOINC`、`BSBDAGNT` 及原例的 `BSXFN`、`BSRUNID`。保留假设 4 对 `BSANTREG` 的专门说明，未批量增列。 | [BS](SDTM-IG教学/06_发现类域/BS_生物样本发现.md) |
| 06 | 给药分组后序号重复 | [417](SDTMIG_v3.4.pdf#page=417)、[419](SDTMIG_v3.4.pdf#page=419)、[423](SDTMIG_v3.4.pdf#page=423) | 核实重复源于 Example 4。保留原始编号说明，第 6.2 节改编表按参数续编。两组的 `DOSE`、`DOSU`、`DOSFRQ` 各用序号 1、2，6 行均唯一。 | [TS](SDTM-IG教学/03_试验设计域/TS_试验汇总.md) |
| 07 | 将通常不用或专表未列写成禁用 | [23](SDTMIG_v3.4.pdf#page=23)、[169](SDTMIG_v3.4.pdf#page=169)、[179](SDTMIG_v3.4.pdf#page=179)、[184](SDTMIG_v3.4.pdf#page=184)、[255](SDTMIG_v3.4.pdf#page=255)、[306](SDTMIG_v3.4.pdf#page=306)、[314](SDTMIG_v3.4.pdf#page=314) | DV、HO 区分通常不用与自定义列。DD 区分死因未知与评估未做。MS 旧表的 10 项按用途判断。RP、UR 先选域，再核对部位、标本、设备等限定信息。 | [DV](SDTM-IG教学/05_事件类域/DV_方案偏离.md)、[HO](SDTM-IG教学/05_事件类域/HO_医疗接触.md)、[DD](SDTM-IG教学/06_发现类域/DD_死亡详情.md)、[MS](SDTM-IG教学/06_发现类域/MS_微生物药敏.md)、[RP](SDTM-IG教学/06_发现类域/RP_生殖系统发现.md)、[UR](SDTM-IG教学/06_发现类域/UR_泌尿系统发现.md) |
| 08 | 浓度单位与 UNIT 不一致 | [36–37](SDTMIG_v3.4.pdf#page=36)、[108](SDTMIG_v3.4.pdf#page=108)、[118](SDTMIG_v3.4.pdf#page=118)、[253](SDTMIG_v3.4.pdf#page=253)、[262](SDTMIG_v3.4.pdf#page=262) | 原例附双版本映射。`5.5 mg/mL` 对应 `5.5 g/L`，`0.2 ug/mL` 对应 `0.2 mg/L`。已同步自测和模板说明。`mg/TABLET` 另标版本差异，未改用 PKUNIT 的 PC、PP 单位。 | [EC](SDTM-IG教学/04_干预类域/EC_按收集方式记录的暴露.md)、[EC 变量表](SDTM-IG教学/11_Spec模板库/EC_Variables_IG34.csv)、[MS](SDTM-IG教学/06_发现类域/MS_微生物药敏.md)、[MS 变量表](SDTM-IG教学/11_Spec模板库/MS_Variables_IG34.csv) |
| 09 | 秒和毫秒的提交值 | [36–37](SDTMIG_v3.4.pdf#page=36)、[298](SDTMIG_v3.4.pdf#page=298) | 按两版 UNIT 使用 `s` 和 `ms`。FT 练习填 `5.2 s`，NV 历史表旁注明映射，EG 的 `0.15 s` 转为 `150 ms` 并同步字符和数值结果。 | [FT](SDTM-IG教学/06_发现类域/FT_功能测试.md)、[NV](SDTM-IG教学/06_发现类域/NV_神经系统发现.md)、[NV 变量表](SDTM-IG教学/11_Spec模板库/NV_Variables_IG34.csv)、[EG](SDTM-IG教学/06_发现类域/EG_心电图检查.md) |
| 10 | 检项长名沿用历史显示值 | [36–37](SDTMIG_v3.4.pdf#page=36)、[199](SDTMIG_v3.4.pdf#page=199)、[273](SDTMIG_v3.4.pdf#page=273)、[302](SDTMIG_v3.4.pdf#page=302) | 按相同 NCI 概念编号核对 5 对短码和长名。分别在原表旁给出目标值，OE 术语表同时改正。详见下表。 | [PP](SDTM-IG教学/06_发现类域/PP_药代动力学参数.md)、[BS](SDTM-IG教学/06_发现类域/BS_生物样本发现.md)、[OE](SDTM-IG教学/06_发现类域/OE_眼科检查.md) |
| 11 | 尿糖条件误含血糖 | [21](SDTMIG_v3.4.pdf#page=21) | 按值级元数据原则补 `LBSPEC=URINE`，与 `LBTESTCD=GLUC` 同时成立才命中。本例限定尿糖仅定性。若还采集定量尿糖，需要进一步区分检测方法或类别。 | [基础 09](SDTM-IG教学/01_基础/09_DefineXML与Pinnacle21.md) |
| 12 | TS 改编示例和版本混淆 | [36–37](SDTMIG_v3.4.pdf#page=36)、[420–423](SDTMIG_v3.4.pdf#page=420) | 第 6.1 节改为独立教学研究 `DEMO-TS`。按 2026-03-27 版填写 `PHASE III TRIAL` 和词典名 `ISO 3166`。日期和时长按 ISO 8601 表示，本例无外部编码时词典名留空。未推断 2021-12-17 版取值。 | [TS](SDTM-IG教学/03_试验设计域/TS_试验汇总.md) |
| 13 | IS 示例键误作必选 | [17–18](SDTMIG_v3.4.pdf#page=17)、[229](SDTMIG_v3.4.pdf#page=229) | 仅第 18 页示例键印作 `ISSCMBCL`。域表和现有两份 CSV 已是 `ISMSCBCE`，Core 为 Perm。纠正讲义和自测，按实测项目与记录粒度选键。 | [IS](SDTM-IG教学/06_发现类域/IS_免疫原性样本评估.md) |
| 14 | VISIT 多出星号 | [36](SDTMIG_v3.4.pdf#page=36)、[366](SDTMIG_v3.4.pdf#page=366)、[377](SDTMIG_v3.4.pdf#page=377) | 两处格式栏原文均为空。已清除 FA、SR 变量表的星号，分别复核第 30、34 行，其他字段不变。 | [FA 变量表](SDTM-IG教学/11_Spec模板库/FA_Variables_IG34.csv)、[SR 变量表](SDTM-IG教学/11_Spec模板库/SR_Variables_IG34.csv) |
| 15 | SV 追加列排序 | [88](SDTMIG_v3.4.pdf#page=88) | 假设 15 说明适用条件。顺序按本机 FDA 2508.1 对齐，`SVDTC`、`SVDY` 分别位于 `SVSTDTC`、`SVSTDY` 前，`SVDUR` 在 `SVENDY` 和 `SVUPDES` 之间。小数序号仅用于模板排序。 | [SV](SDTM-IG教学/02_特殊用途域/SV_受试者访视.md)、[SV 变量表](SDTM-IG教学/11_Spec模板库/SV_Variables_IG34.csv) |
| 16 | Define 示例缺少引用目标 | 见下方外部规范 | 按教学片段处理。AE 列表补入 `AESTDTC`，尿糖条件补入 `LBSPEC`。原有 12 个省略的定义加上这两项共 14 个，均列在第 3 节依赖清单中。已提示不能直接拼成提交文件。 | [基础 09](SDTM-IG教学/01_基础/09_DefineXML与Pinnacle21.md) |
| 17 | 将大于号转义写成强制规则 | 见下方外部规范 | 按 XML 1.0 第 2.4 节改正三处。普通元素文本中的 `>` 可直接使用，`]]>` 中的 `>` 需转义。已测试原样和实体两种写法。 | [基础 09](SDTM-IG教学/01_基础/09_DefineXML与Pinnacle21.md) |

## 术语和外部规范

两版 CDISC SDTM CT（2024-09-27、2026-03-27）均取自本机 Pinnacle 21 Community 的 `SDTM Terminology.odm.xml`。第 10 项在两版中得到相同结果。

| 检项短码 | 原例长名 | 两版 CT 对应长名 | NCI 概念编号 |
|---|---|---|---|
| TMAX | Time of CMAX | Time of CMAX Observation | C70919 |
| A260A230 | A260/A230 | A260/A230 Ratio | C139281 |
| A260A280 | A260/A280 | A260/A280 Ratio | C139280 |
| RIN | RNA INTEGRITY NUMBER | RNA Integrity Number | C63637 |
| CUPDISC | Cup-to-Disc Ratio | Cup to Disc Ratio | C120714 |

- 第 8、9 项按 `UNIT`（C71620）核对。`PKUNIT`（C85494）本身收录 `mg/mL` 和 `ug/mL`。应依据变量绑定的码表选值。
- 第 15 项核对本机 `2508.1/SDTM-IG 3.4 (FDA).xml` 的列序。第 16 项参考 [CDISC Define-XML 2.1](https://www.cdisc.org/standards/data-exchange/define-xml/define-xml-v2-1)，第 17 项依据 [W3C XML 1.0 第 2.4 节](https://www.w3.org/TR/xml/#syntax)。

## 写回后复审

| 检查对象 | 结果 |
|---|---|
| 86 篇 Markdown | 1,261 个表格块列数一致。检查 4,849 处双链、244 处本地链接，教学目录内未发现缺失文件。未发现 SAS 代码块。 |
| 74 份 CSV | 均为 UTF-8 BOM，表内列数一致。总表 63 行的键字段均能在对应变量表中找到。 |
| 63 份变量表 | 共 2,044 行，其中 1,917 行为规范表变量，127 行为追加或其他范围。逐表检查名称唯一、顺序递增及与配置的相对位置，未发现逆序。 |
| 原文与讲义 | 1,917 行均定位到对应讲义和 PDF。复查标签、类型、角色、Core、格式栏及原表相对次序。除官方已更正的角色外，未发现新的差异。 |
| 10 份代码表 | 991 行在两版 CT 中分别复算，均与模板的版本状态一致。210 行有两个表号，其中 209 行按同一概念编号配对一致。余下 LB 第 248 行 `RHFAC` 仍标为参考。 |
| 示例与规则 | TS 两张练习表未见重复键。尿糖条件命中尿液 GLUC，排除血清、血浆 GLUC 和尿液 HGB。7 个 XML 片段在补足命名空间上下文后均可解析。58 个规则编号可在本地 SDTM 或 Define 配置中定位。 |

**另有一组已知的原文差异。** 初版 PDF 的 17 处变量角色已有 [CDISC 官方勘误](https://www.cdisc.org/standards/foundational/sdtmig/sdtmig-v3-4)。逐项核实后，模板均已采用更正值，故保留。这组角色差异与本报告的 17 个问题编号无关。

**复审边界**　覆盖全部 160 份教学文件。叙述、示例和自测按本轮问题交叉核对，未逐句认证全部译文。未执行 SAS、Pinnacle 21 实际数据验证或完整 Define-XML 的 XSD 校验。
