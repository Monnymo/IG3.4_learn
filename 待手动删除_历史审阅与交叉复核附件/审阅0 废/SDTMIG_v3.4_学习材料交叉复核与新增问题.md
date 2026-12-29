# SDTMIG v3.4 学习材料交叉复核与新增问题

**建议先修 PC 单位换算、QS/LB 拆域、TR–RS 关联和 SUPPIS 重复键。** 这些示例可以产生看起来合理、实际数值或配对错误的记录。两份报告的大方向可信，综合版对章节号及肿瘤关联的纠偏值得采纳，部分复现结论和数量需要改写。本文只做审阅，保留原教程、CSV 和两份报告。

本文按文件名区分[《Gemini》](SDTMIG_v3.4_Gemini学习材料审阅报告.md)与[《综合》](SDTMIG_v3.4_学习材料综合审阅报告.md)。后者开头称前者为“原 GPT 审阅报告”，下文不据此推断作者。页码取自[本地 SDTMIG 3.4 Final](SDTMIG_v3.4.pdf)页脚，行号按本次工作区快照从 1 起算，含表头和空行。

## 一、两份报告哪些意见可以采纳

两列编号便于对读。**成立**表示找到了对应证据。**有条件**表示要看源数据、版本或实现方式。**需纠正**表示报告中有具体结论需要改写。

| 《Gemini》 | 《综合》 | 判断 | 核实结果 |
|---|---|---|---|
| 01 | 01 | 成立 | [SV](SDTM-IG教学/02_特殊用途域/SV_受试者访视.md) 294–333 生成的日期表未接入，且按有无日期决定计划访视是否发生。先看访视证据，再查日期缺失。未计划访视的 SVPRESP、SVOCCUR、VISITDY 留空。§5.5 第 87–88 页。 |
| 02 | 07 | 采纳《综合》的纠偏 | 第 431 页是 **§8.3.1**。§1.5 的 [CDISC 勘误](https://www.cdisc.org/standards/foundational/sdtmig/sdtmig-v3-4)确实纠正了 MANY 端，但第 352 页 TR Assumptions 1–2 明确区分病灶键与应答评估组。撤回把 TU–TR 一律改成 TULNKID / TRLNKGRP 的建议。保留肿瘤专域示例，标注它和通用说明的差异，并验证实际对应关系，见下文第 3 项。 |
| 03 | 02 | 成立 | [RELREC](SDTM-IG教学/08_关系与补充结构/RELREC_记录关系.md) 235–265 缺少建立 relrec_all 的步骤。先拼接，再查重复及 RELTYPE 冲突。记录级 RELID 还依赖输入映射表，须明确来源并检查非空、分组正确。 |
| 04 | 03 | 风险成立，复现需纠正 | [SUPP](SDTM-IG教学/08_关系与补充结构/SUPP_补充限定.md) 232–266 的 2,000 字节缓冲、数字格式与固定 AE 确实限制复用。但第 11 段“必定截成 ABCDEFG1”缺乏依据，详见下文。注释已写 SUPPAE，固定 AE 对专用例本身无错。 |
| 05 | 04 | 成立 | [06_日期时间与ISO8601](SDTM-IG教学/01_基础/06_日期时间与ISO8601.md) 502–562 先赋给短变量再识别缺失，N/A、秒小数确有损失，且仅校验形式。2025-02-29 也可能拼出。第 40 页示例还允许未知日期但时间已知。 |
| 06 | 05 | 需纠正数量 | [02_日期风险位置](SDTMIG_v3.4_交叉复核附件/02_日期风险位置.csv) 中 **43 篇**截取前 10 位再读日期，**42 篇**用于研究日，另 1 篇 EX 用于区间分组。原列 38 篇混入 EX，漏了使用 E8601DA. 的 CV 274–276、NV 277–279、OE 390–392、RE 324–326、RP 263–265。 |
| 07 | 06 | 节号纠偏正确，定性有条件 | 第 324–326 页为 **§6.3.9.2**，§6.3.10 是 SC。第 52 页 §4.5.1.2 明列 QRS 例外，允许按适用要求保留全部题目。已确认未答和逻辑跳题可以建行，待传数据不能直接算未答。[QS](SDTM-IG教学/06_发现类域/QS_问卷.md) 279–295 未清旧状态只在输入携带对应字段时触发，同查 [FT](SDTM-IG教学/06_发现类域/FT_功能测试.md) 273 起。 |
| 08 | 08 | 勘误正确，文件数错 | [官方勘误](https://www.cdisc.org/standards/foundational/sdtmig/sdtmig-v3-4)所列 17 项均命中，分布在 **12 份** CSV，非 13 份。[03_Role勘误](SDTMIG_v3.4_交叉复核附件/03_Role勘误.csv) 给出原值和更正值。PPDY、UR 的相关说明已按勘误处理。 |
| 09 | 11 | 成立 | §8.4.3 示例 1 第 2 行客观派生的 AETRTEM 应清空 QEVAL。[SUPP](SDTM-IG教学/08_关系与补充结构/SUPP_补充限定.md) 134 附近和 [08_关系结构总览_SUPP_RELREC_POOLDEF](SDTM-IG教学/01_基础/08_关系结构总览_SUPP_RELREC_POOLDEF.md) 179 均需同步。主观评价仍可有评价者。 |
| 10 | 12 | 成立 | [CDISC Known Issue](https://www.cdisc.org/kb/known-issues/qorig-values-not-matching-define-xml-v2-1-origin-type-values)支持按真实 Origin Type 对齐。CRF / eDT 采集值映射 Collected，派生、指定、方案来源各用相应类型。模板第 10 行要改的是说明。 |
| 11 | 10 | 主旨成立 | 按 [CDISC 的 SDTM 组合表第 22 页](https://www.cdisc.org/sites/default/files/2023-04/2023_CDISC-Slide-Define-XML%20Submission%20Ready.pdf#page=22)，Collected 可配 Subject、Investigator、Vendor，Derived 和 Assigned 可配 Vendor 或 Sponsor，Protocol 配 Sponsor，Predecessor 不配 Source。Not Available 不适用于此处。第 584 行也不应要求所有 Vendor 数据都有 aCRF 页码。XSD 中 Source 属性本身是 optional，不能把组合规则等同于缺属性一定报 XML 语法错。 |
| 12 | 09 | 错配成立，范围有条件 | SD0083 出现在 18 篇域教程，DD0001 出现在 16 篇，去重合计 25 篇，存在明显错配。9 个编号在 42 篇域教程共命中 123 次，[04_P21规则检索](SDTMIG_v3.4_交叉复核附件/04_P21规则检索.csv) 仅作检索。不能把全部命中当错用，也不能承诺给定引擎必报某级别。 |
| 13 | 13 | 成立 | [FDA TCG 第 39 个 PDF 页面](https://www.fda.gov/media/153632/download#page=39)的 BLQ / PCCALCN 段落在 §4.1.3 SEND。不能据此断言人用 SDTM 一律照填。[PC](SDTM-IG教学/06_发现类域/PC_药代动力学浓度.md)、[PC_Variables](SDTM-IG教学/11_Spec模板库/PC_Variables_IG34.csv)、[PC_PP_CodeLists](SDTM-IG教学/11_Spec模板库/PC_PP_CodeLists_IG34.csv) 都要区分适用范围。 |
| 14 | 14 | 统计成立 | 10 份代码表共 990 条，8 份合计 483 行的 Target Variable 含星号、斜杠或分号。该统计反映导入前需解析的范围。另有 [AE_DS_CodeLists](SDTM-IG教学/11_Spec模板库/AE_DS_CodeLists_IG34.csv) 71–72 在 Submission Value 中拼接整组示例，导入时也须拆开。 |
| 15 | 15 | 成立 | [00_SDTM教程总索引](SDTM-IG教学/00_SDTM教程总索引.md) 28、250 和 [ALL_Datasets_IG34](SDTM-IG教学/11_Spec模板库/ALL_Datasets_IG34.csv) 列出 63 个数据集或结构，包括关系数据集和待实例化的 SUPP--。建议称“元数据起点”，并按实际记录粒度校验键。 |

### 两个容易带入修复的新错误

- **SUPP 后缀越界。** [SAS CATS 文档](https://support.sas.com/documentation/cdl/en/lrdict/64316/HTML/default/a002256540.htm)说明，DATA 步目标空间不足时，结果可能被置空并产生警告及错误标志。不能按普通字符串赋值断言第 11 段必然重名。更短的确定性反例是基名 `ABCDEFG1`，首段即为该值，第二段取前七位再拼 1，仍为 `ABCDEFG1`。验收要同时查空名、重名、日志、原文完整性。
- **日期校验。** [06_日期时间与ISO8601](SDTM-IG教学/01_基础/06_日期时间与ISO8601.md) 576–590 的宏能挡住斜杠区间，但正则只查前十位，`2024-03-01XYZ` 也能通过。反过来，对整串只允许十位又会丢掉合法日期时间。先判断整串的格式、精度和日历有效性，再提取日期。带 `??` 只会抑制部分日志。长度判断已挡住的八字符例子 `2024-03-` 不能用来证明这些代码实际报错。

## 二、两份报告都未指出的具体问题

### 1. PC 换算后可能仍贴着原单位，误差可达 1,000 倍

[PC](SDTM-IG教学/06_发现类域/PC_药代动力学浓度.md) 113、266–312，PDF 第 268 页。PCCAT 为 Perm。以 `PCCAT` 空、`raw_res=2`、`raw_unit=raw_unit_ct=ug/mL` 为例，271 行设系数 1000，280 行因类别不匹配保留 ug/mL，308 行却仍然乘 1000，得到 **2000 ug/mL**。正确配对可以是 2 ug/mL 或 2000 ng/mL。定量限也受影响。让结果、单位、上下限定量值共用同一条换算决定。另查 287–301 行，单凭开头的 `<` 无法确认低于定量限，`>=20` 在需要换算时也可能原样留下数字却换了单位。参见 §4.5.1.1 第 51–52 页。

### 2. QS 拆域重号，LB 拆表文件名过长

[QS](SDTM-IG教学/06_发现类域/QS_问卷.md) 91、121、224、306–317、394 及 [QS_Variables](SDTM-IG教学/11_Spec模板库/QS_Variables_IG34.csv) 5。一个人两张问卷各一题，宏能在 QSCG 和 QSPI 各输出一个 QSSEQ=1。按第 23 页 §4.1.7 第 3 条，应先在同一受试者的完整 QS 内编号，再按 QSCAT 拆分，回并验证唯一性，并同步 SUPP 和 RELREC。[03_域的分类与数据集结构](SDTM-IG教学/01_基础/03_域的分类与数据集结构.md) 200、306 已给正确规则。

[LB](SDTM-IG教学/06_发现类域/LB_实验室检查.md) 89 把跨文件唯一降成建议，还举出 lbchem、lbhema、lburin。第 24 页第 5–7 条对这里的两字符域规定拆分名最长 4 字符，且各表可以选用不同的 Perm 变量。例如可用 LBCH、LBHE、LBUR，DOMAIN 仍是 LB，LBSEQ 跨拆分表唯一。同步改 [LB_Variables](SDTM-IG教学/11_Spec模板库/LB_Variables_IG34.csv) 3 的文件名。

### 3. TR 与 RS 示例实际拼接会把 3 条测量连出 6 对

[TR](SDTM-IG教学/06_发现类域/TR_肿瘤结果.md) 183–192、253–258、317 和 [RS](SDTM-IG教学/06_发现类域/RS_疾病反应与临床分类.md) 213–220。按两篇声称衔接的例子，受试者 ABC-001-001 的 A2 有 3 条研究者 TR，却对应 RSSEQ 3、4 两条总体应答，分别来自研究者和独立评审。RELREC 同时把 RS 端写为 ONE。从两张 Markdown 表读出行并按受试者和组号实际连接，得到 3 × 2 对，且把研究者测量连给独立评审。第 431 页对 ONE 的描述不支持这个基数。

将两个评估来源分组，分别提供真实支持测量。若两项判断确实共用同组证据，需写明真实多对多关系和使用方法。不要仅靠改字段名、删重或改 MANY 来掩盖来源问题。即使把两篇拆开当独立案例，也应去掉“衔接”暗示。

### 4. SUPPIS 修好父键后，四个组分仍共用一个键

[IS](SDTM-IG教学/06_发现类域/IS_免疫原性样本评估.md) 237、301、397、475 把原 PDF 第 241 页的 IDVAR 改成 ISSEQ，方向合理。但按教程给同一父行展开 DOG、CAT、HORSE、COW 时，四行均用 ISSEQ=1 和 ISMIXCOP，只有 QVAL 不同。第 432 页 §8.4 要求前六列组合唯一，[SUPP](SDTM-IG教学/08_关系与补充结构/SUPP_补充限定.md) 77、128、295 也这样讲。原书示例本身与通则有冲突。保留历史说明，实施例按 §4.2.8.3 设计可区分的 QNAM 和 QLABEL，并检查前六列。这里是多个独立值，不能套长文本续段标签不变的规则。

### 5. EX 把未知结束时间当作即时完成，分组代码也没有真正合并

[EX](SDTM-IG教学/04_干预类域/EX_暴露.md) 232–268。第 107 页 Assumption 4b 的复制规则适用于只收一个时点的给药。246 行对所有 ECENDTC 缺失都复制 ECSTDTC，持续输注只知开始时间时会被写成零时长。235 行还在 WHERE 中直接引用可选列 ECMOOD，列不存在时与列存在但值为空是两种情况。应按源结构区分，已启用 ECMOOD 的记录逐行核查。

254–265 行仅标记组号，输入两条连续记录仍输出两条。若仅演示分组应改标题，若演示合并应按组产出一行、保留来源映射并验证间断点。不要把第 268 行注释当作已实现的研究日算法。

### 6. CM 按药名清除停药原因，续段在不足 400 字节时也可能截断

[CM](SDTM-IG教学/04_干预类域/CM_合并用药.md) 360–370 只按研究、受试者、药名取末行。两次独立疗程若用同一药名，第一次停药原因会被清空。先确定疗程边界，再在同一疗程的各剂量区间内处理原因。

374–403 行只输出一个 200 字节的 CMDECOD1。用 350 个 ASCII 字符，分号放在第 100、240 位，首段止于第 100 位，剩余 250 字节会丢掉最后 50 字节。循环条件应看每轮剩余长度。用还原文本与原文逐字比对验收。

### 7. LB 和 MI 把与首次暴露时间相等的结果也当作暴露前

[LB](SDTM-IG教学/06_发现类域/LB_实验室检查.md) 395–410、[MI](SDTM-IG教学/06_发现类域/MI_显微镜发现.md) 294–308 都用字符型 `<=`。第 59 页 §4.5.9 把 --LOBXFL 定义在 RFXSTDTC **之前**。两者时间戳完全相等时，代码自动纳入。只有日期的同日样本与当天 09:00 给药直接按字符串比较，也会被判为更早。统一时间精度，核对给药前标记、时区及实际次序，证据不足时列入待核查。单改成 `<` 仍处理不了精度差异。

### 8. MB、MS 把空结果推成未做，MB 还会抹去定量单位

[MB](SDTM-IG教学/06_发现类域/MB_微生物学样本.md) 326–356 和 [MS](SDTM-IG教学/06_发现类域/MS_微生物药敏.md) 309–339 在原结果和状态均空时补 NOT DONE。两域不属于 §4.5.1.2 的 QRS 例外。没有明确未做证据时，先区分待传、未采和无须建行。另把 `<10 CFU/mL` 分别作为结果与单位输入 MB，347–350 行保留字符结果却清空标准单位。对带比较符的定量结果应保留适用单位，数值结果留空。MS 第 323–325 行可作对照。

### 9. LB 缺换算系数、PP 缺系数或分析方法时可能给出误导性结果

- [LB](SDTM-IG教学/06_发现类域/LB_实验室检查.md) 338–362 对纯数值 5.2 且 factor 缺失的记录进入定性分支，LBSTRESC 仍是 5.2，LBSTRESN 却为空。明确同单位时显式使用 1，否则报告未映射并阻止错误入库。第 51 页 §4.5.1.1 要求数值标准结果同步写数值列。
- [PP](SDTM-IG教学/06_发现类域/PP_药代动力学参数.md) 245–273 按参数名固定写 LIN-LOG，而第 325 行 cSDRG 例文描述 Linear-up log-down，两者在 C172330 有不同提交值。须按实际 NCA 设置映射。若 raw_num 有值但 conv_factor 缺失，结果将为缺失，直接 PUT 还可能把缺失写成字符点。不能用参数名称代替方法来源。

### 10. MH、VS 的 SAS 字符变量可能只分到一位

[MH](SDTM-IG教学/05_事件类域/MH_病史.md) 321–336 若 raw.mh 没有预定义 MHSTAT，第一次赋值是空字面量，后面的 NOT DONE 可能只留 N。[VS](SDTM-IG教学/06_发现类域/VS_生命体征.md) 203–224 若未预定义 VSSTRESU，首次字面量为 C，后续 kg、cm、mmHg 可能只剩 k、c、m。按 [SAS 的字符长度规则](https://documentation.sas.com/api/collections/pgmsascdc/v_007/docsets/lepg/content/lepg.pdf?locale=en#page=124)，在首次引用前声明长度，并检查上游属性。已由上游按 Spec 定义足够长度的情形不受此问题影响。

### 11. EG 示例与配套术语库的单位不兼容，派生 QTcF 还可能覆盖原行

[EG](SDTM-IG教学/06_发现类域/EG_心电图检查.md) 101、104、241–270 和 [EG_Variables](SDTM-IG教学/11_Spec模板库/EG_Variables_IG34.csv) 17、20 仍用 sec / msec。[VS_EG_PE_CodeLists](SDTM-IG教学/11_Spec模板库/VS_EG_PE_CodeLists_IG34.csv) 107–108 及 [CT_VS_EG_PE_体征心电体格](SDTM-IG教学/10_受控术语库/CT_VS_EG_PE_体征心电体格.md) 266 已写 s / ms。两版对照 CT 的 C71620 均用 s、ms。输入 `0.15 s` 不会命中代码中的 SEC，若目标为毫秒应生成 `150 ms`。PDF 历史例子可注明出处。

第 261 行只检查 QT 和 RR，未判断厂商是否已有 QTcF，也未演示新增行。将代码放进处理原记录的 DATA 步会改写 EGTESTCD 并清空 EGORRES。应明确这是独立派生记录的构造片段，保留原行并对同次测量去重。

### 12. 日期列和 Origin 列的模板设计会放大前述问题

63 份变量 CSV 中，50 份的 **119 个**以 DTC 结尾的字段标注可存区间却建议长度 20。简单日期区间 `2024-03-01/2024-03-04` 就需 21 位，带小数秒或时区的时间戳也常超长。如 [AE_Variables](SDTM-IG教学/11_Spec模板库/AE_Variables_IG34.csv) 54 和 [QS](SDTM-IG教学/06_发现类域/QS_问卷.md) 269。应按项目允许的最长表达式，在读入前分配长度。不能等到研究日计算时才补救。

2,043 行变量元数据中，62 份文件共 1,366 行 Origin 不是单个 Assigned、Collected、Derived 或 Protocol，其中 1,099 行含斜杠。例如 [LB_Variables](SDTM-IG教学/11_Spec模板库/LB_Variables_IG34.csv) 的 LBDTC 写 CRF / eDT。可将这些值作为来源备选提示保留，生成 Define 时另设 Origin Type、Source 和来源文档或方法。此统计反映自动导入风险，不能据此断定每行都违规。

### 13. Define-XML 示例的属性、元素位置与单位标识存在独立错误

[09_DefineXML与Pinnacle21](SDTM-IG教学/01_基础/09_DefineXML与Pinnacle21.md) 第 188、202–214、353–359、618–619 行。参照 [CDISC 2.1 示例](https://www.cdisc.org/sites/default/files/2023-11/2023_us_interchange_paper_-_your_guide_to_successfully_upversioning_cdisc_standards_0_0.pdf#page=15)以及 [cdiscdata 0.2.0](https://cran.r-project.org/src/contrib/cdiscdata_0.2.0.tar.gz) 收录的 2.1 扩展模式 `define-extension.xsd` 第 65–110 行。

| 位置 | 发现与处理 |
|---|---|
| 188 | 改用 ItemGroupDef 内的 `<def:Class Name="EVENTS"/>` 子元素。示例沿用旧版属性写法。 |
| 202–203、619 | 保留 ItemRef 上的 def:HasNoData，将此变量的 def:CommentOID 放到对应 ItemDef，指向已有 CommentDef。 |
| 208–214 | “def:leaf 嵌入 ItemGroupDef 必报 DD0001”与扩展模式和 CDISC 示例冲突。数据集文件 leaf 可以放在 ItemGroupDef 中，文档 leaf 可在 MetaDataVersion 层。 |
| 353–359 | **g/L 对应 C42576，C67306 是 ug/L**。两者差一百万倍，这里是代码标识写错，未观察到真实数值被改动。copies/mL 在两版 C71620 均已收录为 C100900，不应标 ExtendedValue=Yes。 |

### 14. 血清学的归域与“官方 MB 代码”需要重写

[LB_CodeLists](SDTM-IG教学/11_Spec模板库/LB_CodeLists_IG34.csv) 252–253、255–259，[CT_LB_实验室检项与单位](SDTM-IG教学/10_受控术语库/CT_LB_实验室检项与单位.md) 235–252，[09_DefineXML与Pinnacle21](SDTM-IG教学/01_基础/09_DefineXML与Pinnacle21.md) 289–314。第 231–232 页 IS Assumptions 2、5 对受试者抗体反应与微生物抗原/抗体联合检测作了区分。感染诱导的宿主抗体反应按 IS 处理，微生物 Ag/Ab 联检按 MB，直接测病原体核酸另按 MB 评估。仅凭“筛查”不能在 LB 与 MB 之间任选。[IS](SDTM-IG教学/06_发现类域/IS_免疫原性样本评估.md) 52–66、392 已有可用说明。

以上 7 行将 HBSAB、HBCAB、HBEAB、HCVAB、HIVAB、HBVDNA、HCVRNA 标为官方 MBTESTCD。在两个对照版本中，这些字符串均未命中 C120527。历史表中前述部分抗体代码曾存在。先确认试验测的对象与方法，再选当期代码及限定变量，不要机械换前缀。Define 示例也应避免用 LB 下的 HIV Antibody 演示这条边界。

### 15. 同一术语在新旧版本中可能改变，不能用一份静态速查表判错

- [IS](SDTM-IG教学/06_发现类域/IS_免疫原性样本评估.md) 189、420、463 与 [IS_CodeLists](SDTM-IG教学/11_Spec模板库/IS_CodeLists_IG34.csv) 10–12 忠实反映了 2021 年 PDF 第 232 页列的三个值。然而 C181170 在两版对照 CT 中都还有 OVERALL SUBJECT STATUS。应区分 IG 原列举、版本成员与具体测试允许子集。若项目允许第四项，[IS_Variables](SDTM-IG教学/11_Spec模板库/IS_Variables_IG34.csv) 15 建议的 20 位装不下 22 个字符。
- [TU_TR_RS_CodeLists](SDTM-IG教学/11_Spec模板库/TU_TR_RS_CodeLists_IG34.csv) 74 和 [CT_肿瘤与疗效_TU_TR_RS](SDTM-IG教学/10_受控术语库/CT_肿瘤与疗效_TU_TR_RS.md) 170 把 PDIND 对应为 Disease Progression Indicator。该码在 2024-09-27 未命中，在 2026-09-25 的 C96782 / C96781 中按同一概念 C225736 配对为 **Progressive Disease Indicator**。
- [AE_DS_CodeLists](SDTM-IG教学/11_Spec模板库/AE_DS_CodeLists_IG34.csv) 61 的 OTHER 在 2024-09-27 版 C66727 命中，在 2026-09-25 版未命中。[DM_CodeLists](SDTM-IG教学/11_Spec模板库/DM_CodeLists_IG34.csv) 16–28 的 C74457、C66790 在新的 SDTM 快照中未找到整表，不可把它们统计成 13 个非法词，更不能擅自替换为采集用码表。保留项目适用版本与提交要求的判断。

## 三、复核范围、附件和使用顺序

先用第 1–8 项的小例子检查是否丢数据、串错记录、改错单位，再同步修模板、示例、练习答案和 cSDRG 文字。最后用项目真实锁定的 CT、Define-XML 模式和 P21 引擎做回归。

1. **[01_代码表逐行核对](SDTMIG_v3.4_交叉复核附件/01_代码表逐行核对.csv)** 覆盖 10 份 CSV 的 990 条记录。以 Codelist Code 第一个 NCI 编号和 Submission Value 区分大小写精确匹配。两张表合写时以代码表为主，另按概念编号核对名称。2026 年共比对 288 行配对名称，287 行一致，差异为 PDIND。单独的 Decode、同义词、单位换算公式和术语适用性未穷尽核查。
2. **[02_日期风险位置](SDTMIG_v3.4_交叉复核附件/02_日期风险位置.csv)** 在域教程 SAS 代码块里查找 INPUT 嵌套 SUBSTR，再区分用途。统计的是有这种代码的篇数，是否产生错误取决于实际输入。其他形式的日期比较也应单独检查。
3. **[03_Role勘误](SDTMIG_v3.4_交叉复核附件/03_Role勘误.csv)** 对照 17 项官方勘误。63 份变量表的 2,043 行中，按 SUPP 与 SUPPQUAL 对应后，可匹配 1,917 个标准变量，余 126 行是模板追加项。用下述二级参考库对比标准变量，名称、顺序、Core、Type 未发现额外差异，标签 GFSEQID 仅见参考库尾随换行标记。该库 Role 沿用原印刷值，勘误优先。
4. **[04_P21规则检索](SDTMIG_v3.4_交叉复核附件/04_P21规则检索.csv)** 覆盖两报告讨论的 9 个规则号。抽核依据包括 [SD0083 的历史说明](https://forum.certara.com/t/a-few-problems-with-v3-1-2/108)、[DD0001 模式校验说明](https://www.sas.com/content/dam/SAS/ja_jp/doc/event/sas-user-groups/usergroups2016-a-06.pdf#page=11)、[SD0065 示例](https://support.sas.com/resources/papers/proceedings12/176-2012.pdf#page=8)与 [Trial Design 规则示例](https://phuse.s3.eu-central-1.amazonaws.com/Archive/2026/Connect/US/Austin/PAP_DS22.pdf#page=1)。仅用来辨别明显冲突，不代替项目引擎导出的清单。

| 术语参照版本 | 精确命中 | 有表但值未命中 | 未找到该表 | 无可比 NCI 码表编号 |
|---|---:|---:|---:|---:|
| 2024-09-27 | 870 | 41 | 0 | 79 |
| 2026-09-25 | 861 | 37 | 13 | 79 |

2024-09-27 取自 [09_DefineXML与Pinnacle21](SDTM-IG教学/01_基础/09_DefineXML与Pinnacle21.md) 156 的示例，按 [CRAN cdiscdata](https://cran.r-project.org/web/packages/cdiscdata/cdiscdata.pdf) 0.2.0 的 CT 有效期重建。2026-09-25 使用 [NCI EVS 的 SDTM ODM 文件](https://evs.nci.nih.gov/ftp1/CDISC/SDTM/SDTM%20Terminology.odm.xml)，本次读取的 FileOID 为 `CDISC_CT.SDTM.2026-09-25`，该网址可能随发行更新。两者仅用于比对。未命中项包括教程已明确标出的扩展和历史用法。命中也不代表适用于特定变量，例如 NY 的 N 不适用于 DTHFL。

扫描范围为教学目录的 86 篇 Markdown 和 74 份 CSV。原 PDF 与缓存文本交叉查阅，关键条款回查正文。确认 BS.VISITNUM 专表为 Exp（第 197 页），PELAT 为 Variable Qualifier（第 316 页）。SAS 结论为静态推演，未运行 SAS 或 Pinnacle 21。Define-XML 检查覆盖示例和扩展模式声明，未对完整提交文件执行 XSD 验证。未逐段认证所有教学文字，也未审查编辑器插件代码。
