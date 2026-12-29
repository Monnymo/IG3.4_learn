# SDTMIG v3.4 最终修订清单

2026-12-26　·　适用于本目录 [SDTM-IG教学](SDTM-IG教学)　·　状态 **已完成修订并验收**，勾选表示教材已改并通过所列验收。

**先改影响学生判断的规则，再改模板和实现。** 四份审阅报告的同一问题只在这里安排一次。遇到旧意见冲突，以本清单所列的标准依据和适用条件为准。原报告保留作追溯。

| 执行顺序 | 范围 | 验收重点 |
|---|---|---|
| A · 优先修订 | 15 项，归域、身份、拆分、日期、关系和结果解释 | 换一个例子，读者仍能正确判断该建几行、放在哪个域、哪些值可填 |
| B · 同步校正 | 11 项，变量、模板、版本差异及术语 | 总论、域专章、例表、练习答案及 CSV 备注一致 |
| C · 实现复查 | 6 项，Define-XML、验证工具和示例程序 | 优先纠正会改变结果或误导读者的实现，代码风格不列入 |

**配套文件**　[最终修订变量对照 · 2,043 行](SDTMIG_v3.4_最终修订变量对照.csv)。按“清单编号”筛选有具体处理意见的 88 行。另两列“长度提示”和“来源提示”供按需核查。所有行的建议变量名、Role、Order 均有值，建议值与原值相同表示保留。该表用于核对，不应当作整库覆盖文件。

**依据**　页码均指 [SDTMIG v3.4 原版](SDTMIG_v3.4.pdf)印刷页。结合 [CDISC v3.4 正式勘误与已知问题](https://www.cdisc.org/standards/foundational/sdtmig/sdtmig-v3-4)和 [SDTM v2.0](https://www.cdisc.org/standards/foundational/sdtm/sdtm-v2-0)使用。正文数字为源文件行号，CSV 表头计第 1 行。示例与标准有差异时，保留历史引用并另给实施写法。自拟示例、模板编号和接收方要求应明确标识。

## A　优先修订教学内容

### 归域与记录身份

- [x] **A01　限定 SUPP-- 的父域**　§8.4，第 431–433 页。统一 [TA](SDTM-IG教学/03_试验设计域/TA_试验臂.md) 83、385、400，[TI](SDTM-IG教学/03_试验设计域/TI_入排标准.md) 175，[TV](SDTM-IG教学/03_试验设计域/TV_试验访视.md) 66、230，[SE](SDTM-IG教学/02_特殊用途域/SE_受试者元素.md) 52、291，[CO](SDTM-IG教学/02_特殊用途域/CO_评论.md) 79，沿用 [SUPP](SDTM-IG教学/08_关系与补充结构/SUPP_补充限定.md) 40–42 的范围。
  - 可挂接三大通用观察类的域及 DM、SV。删除把 SUPPTA、SUPPTI、SUPPTV、SUPPSE、SUPPCO 当成 3.4 通用解决办法的建议。方案章节和访视窗说明可保留在方案或适用的元数据文档。SE 先核标准字段，真实评论再考虑 CO，独立观察另行归域。
  - **验收**　不能为设计表虚构 USUBJID。SUPPDM 回指唯一 DM 行时 IDVAR、IDVARVAL 均空。SUPP-- 的 QVAL 有值。CO 长文本用 COVAL1 等续列。

- [x] **A02　统一拆域规则和练习答案**　§4.1.7，第 23–24 页。修改 [QS](SDTM-IG教学/06_发现类域/QS_问卷.md) 91、121、224、306、393–394，[QS_Variables](SDTM-IG教学/11_Spec模板库/QS_Variables_IG34.csv) 5，[LB](SDTM-IG教学/06_发现类域/LB_实验室检查.md) 89，[LB_Variables](SDTM-IG教学/11_Spec模板库/LB_Variables_IG34.csv) 3。[03_域的分类与数据集结构](SDTM-IG教学/01_基础/03_域的分类与数据集结构.md) 200、306 和 [FA](SDTM-IG教学/07_发现类About/FA_发现类About总论.md) 262 已正确。
  - 同一研究、同一受试者、同一域的 --SEQ 在全部拆分文件合并后仍须唯一。按 --CAT 拆分时该变量不能为空。双字符域的拆分表名最长 4 字符，LB 可用 LBCH、LBHE、LBUR，配套 SUPPLBCH 等。各拆分表的 Perm 列可有差别。
  - **验收**　QSCG 已用 1、2，QSPI 可用 3 或 10，不能再用 1。DOMAIN、变量前缀及 SUPPQSCG.RDOMAIN 仍为 QS。拆分 FA 的数据集级 RELREC 特例不可套入 SUPP。

- [x] **A03　补全 USUBJID 的双向约束**　§4.2.3 第 29 页及 DM 假设 2。修改 [DM](SDTM-IG教学/02_特殊用途域/DM_人口学.md) 137、536、544，[DM_Variables](SDTM-IG教学/11_Spec模板库/DM_Variables_IG34.csv) 4，[04_变量角色与Core属性](SDTM-IG教学/01_基础/04_变量角色与Core属性.md) 110，[10_版本差异_v3.3与v3.4](SDTM-IG教学/01_基础/10_版本差异_v3.3与v3.4.md) 192。
  - 同一产品相关试验中不同人不得共用编号。已知同一人参加多项试验，应沿用同一 USUBJID。Study、Site、Subject 的拼接只是首次分配的一种方法。
  - **验收**　ACME01 的受试者已知进入 ACME14 后仍使用 ACME01-05-001。不同试验 SUBJID 相同不足以认定同人。研究内换中心仍只保留一条 DM。

- [x] **A04　按检测对象纠正血清学归域**　§6.3.5.5 第 231–232 页假设 2–6。修订 [CT_LB_实验室检项与单位](SDTM-IG教学/10_受控术语库/CT_LB_实验室检项与单位.md) 235–252，[LB_CodeLists](SDTM-IG教学/11_Spec模板库/LB_CodeLists_IG34.csv) 252–253、255–259，[09_DefineXML与Pinnacle21](SDTM-IG教学/01_基础/09_DefineXML与Pinnacle21.md) 289–314。沿用 [IS](SDTM-IG教学/06_发现类域/IS_免疫原性样本评估.md) 52–66、392。
  - 感染诱导的宿主抗体反应归 IS。微生物抗原／抗体联合检测，如第四代 HIV Ag/Ab 联检，归 MB。病原体核酸检测按 MB 评估。细胞因子、趋化因子、补体蛋白测量归 LB。流式细胞表型另看 CP。
  - **验收**　不凭“筛查”或“血清”选域。撤下 HBSAB、HBCAB、HBEAB、HCVAB、HIVAB、HBVDNA、HCVRNA 无版本依据的“官方 MBTESTCD”标记。按实际检测、方法及锁定 CT 选词，不直接换域前缀。

### 未做、基线与关系

- [x] **A05　区分空白、未做、逻辑跳题和数据待传**　§4.5.1.2 第 52 页、附录 E 第 454 页，QS 专章 §6.3.9.2。核 [QS](SDTM-IG教学/06_发现类域/QS_问卷.md) 134、206–207、279–295、345–346、366、406，[FT](SDTM-IG教学/06_发现类域/FT_功能测试.md) 273 起，[MB](SDTM-IG教学/06_发现类域/MB_微生物学样本.md) 326–356，[MS](SDTM-IG教学/06_发现类域/MS_微生物药敏.md) 309–339。
  - 一般检查没有明确未做证据时，不因结果为空自动建 NOT DONE 行。已确认未做时，通常仅在明确采集原因后填写 --REASND。QRS 有例外，接收方可能要求保留全部题目，逻辑跳题应填跳题原因。覆盖 QS、FT 和 RS 的临床分类部分。
  - **验收**　分别测试待传、已确认未答、逻辑跳题、有效 0 分和已有结果。已有结果不再带未做状态。不能把所有缺原因的记录判错。保留 QS 第 406 行的跳题说明。

- [x] **A06　按真实先后判断暴露前标志**　§4.5.9 第 59 页。改 [LB](SDTM-IG教学/06_发现类域/LB_实验室检查.md) 395–410、[MI](SDTM-IG教学/06_发现类域/MI_显微镜发现.md) 294–308，保留 [QS](SDTM-IG教学/06_发现类域/QS_问卷.md) 164 的区分。
  - --LOBXFL 指首次实际暴露 RFXSTDTC 之前最后一次非缺失结果。--BLFL 依申办方定义，ABLFL 依分析规则。核对时间精度、时区和可信的给药前后证据。
  - **验收**　同一检查 08:00、09:00 有值，首次给药 09:00，仅按时间选 08:00。同日缺时刻不自动判为给药前。仅替换比较符不足以解决精度差异。

- [x] **A07　分清病灶身份与应答组，修正联表练习**　[§1.5 勘误](https://www.cdisc.org/standards/foundational/sdtmig/sdtmig-v3-4)、TR 假设 1–2 第 352 页、§8.3.1 第 431 页。核 [RELREC](SDTM-IG教学/08_关系与补充结构/RELREC_记录关系.md) 169、206–207、258–259，[TR](SDTM-IG教学/06_发现类域/TR_肿瘤结果.md) 156、190–192、253–260、317，[RS](SDTM-IG教学/06_发现类域/RS_疾病反应与临床分类.md) 217–218、252。
  - 讲清通用说明对 MANY 端的更正，同时保留专域关系。TRLNKID 对应 TU 病灶身份，TRLNKGRP 对应支撑 RS 应答的测量组。禁止全库把 TRLNKID 换成 TRLNKGRP。
  - **验收**　受试者 ABC-001-001 的 A2 有 3 条研究者 TR、2 条不同评价者 RS，按受试者和组号直连会生成 6 对，违反题设 RS 端 ONE。若演示单次研究者评估，应得到 3 对。独立评估须有真实来源，确实共用依据则重新定义关系基数，独立例子须明确不可拼接。

- [x] **A08　修正 SUPPIS 的父键及多值展开**　§4.2.8.3 第 35 页、§8.4 第 432 页。核 [IS](SDTM-IG教学/06_发现类域/IS_免疫原性样本评估.md) 84、237、256、301、397、475，参考 [SUPP](SDTM-IG教学/08_关系与补充结构/SUPP_补充限定.md) 77、128、295。
  - 第 241 页例 11 可保留原表头作为历史注。实施例可用 ISSEQ=1 定位本例父行。同一父行下 DOG、CAT、HORSE、COW 四项不能全部使用 ISMIXCOP。示范自定义名 ISMIX1 至 ISMIX4，标签同步区分。不得推广为所有 SUPPIS 都固定使用 ISSEQ。
  - **验收**　STUDYID、RDOMAIN、USUBJID、IDVAR、IDVARVAL、QNAM 六列组合唯一，转回宽表仍保留四项。独立多值与同一长文本的续段分开讲。

### 访视、时间和采集语义

- [x] **A09　按证据判定访视是否发生**　§4.4.5 第 42 页、§5.5 第 87–88 页。核 [SV](SDTM-IG教学/02_特殊用途域/SV_受试者访视.md) 50、55、119、171、210、294–333、377–378、391、437 及 [06_日期时间与ISO8601](SDTM-IG教学/01_基础/06_日期时间与ISO8601.md) 262。
  - 先判断接触是否构成访视，再关联计划及实际日期。计划行 SVPRESP=Y，SVOCCUR 由发生证据决定。漏日期不等于未发生。最终退出以后的未来计划行不生成。计划外 SVPRESP、SVOCCUR、VISITDY 均留空。小数编号可用，同一人每个 VISITNUM 只对应一条 SV。
  - **验收**　已访但日期待补、退出前确认漏访、退出后未来访视、两次独立计划外访视四类分开处理。两次计划外访视不能无条件共用 99。示例接入汇总日期表，核对行数与实际日期。

- [x] **A10　把唯一、连续和时间排序分开教**　第 81、84–85、88、417、419、427 页。核 [08_关系结构总览_SUPP_RELREC_POOLDEF](SDTM-IG教学/01_基础/08_关系结构总览_SUPP_RELREC_POOLDEF.md) 69，[SE](SDTM-IG教学/02_特殊用途域/SE_受试者元素.md) 80，[SC](SDTM-IG教学/06_发现类域/SC_受试者特征.md) 200，[POOLDEF_池定义](SDTM-IG教学/08_关系与补充结构/POOLDEF_池定义.md) 122，[IS](SDTM-IG教学/06_发现类域/IS_免疫原性样本评估.md) 235。
  - 普通受试者域 --SEQ 按要求唯一，不统一规定从 1 连续递增。SESEQ、SMSEQ 还须与时间顺序一致。重复里程碑的 MIDS 后缀另有要求。SVSEQ 可按需追加，TSSEQ 保证同一参数内唯一，RELREC 无通用 --SEQ。
  - **验收**　顺序正确的 SESEQ 10、20、30 可接受。两个不同 USUBJID 分别出现 1、2，不能据此认定受试者号印错或合并两人。

- [x] **A11　保留原始日期精度，复算研究日**　§4.4.2、§4.4.4 第 39–42 页。核 [06_日期时间与ISO8601](SDTM-IG教学/01_基础/06_日期时间与ISO8601.md) 150–158、648，[SC](SDTM-IG教学/06_发现类域/SC_受试者特征.md) 207–211，[AE_Variables](SDTM-IG教学/11_Spec模板库/AE_Variables_IG34.csv) 54 等，配合 C03。
  - 尾部未知可右截断，中间成分缺失要保留占位及分隔符。2026-03T08:00 缺少日期成分占位。IG 示例 `-----T07:15` 保留已知时分。不要补造日期，不能用不确定区间左端充当实际日期。RFSTDTC 当天为第 1 天，前一天为 −1。
  - **验收**　SC 例 2 前两行反推同一参考日 2016-08-19。若这两行无误，2017-06-10 是第 **296** 天，非原例 297。保留原值须注释前提。[SC](SDTM-IG教学/06_发现类域/SC_受试者特征.md) 225、[SV](SDTM-IG教学/02_特殊用途域/SV_受试者访视.md) 189 已有的警示保留。50 份模板中 119 个允许区间的 DTC 建议长度为 20，按实际允许的最长表达复核，日期区间 2024-03-01/2024-03-04 已需 21 位。

- [x] **A12　修正 Other, specify 的 PRESP 示例**　§4.2.7.3 第 33–34 页。改 [05_变量命名与派生规则](SDTM-IG教学/01_基础/05_变量命名与派生规则.md) 134。预先列出的 IBUPROFEN 可标 CMPRESP=Y，手写 DICLOFENAC 进入 CMTRT，CMPRESP 留空。事件按相同原则处理，检查项按真实检测编码。
  - **验收**　Other 选项预先印在表上，不会使手写药名成为预设药物。

### 暴露、结果与计量单位

- [x] **A13　按给药性质和疗程边界建记录**　[EX](SDTM-IG教学/04_干预类域/EX_暴露.md) 232–268，EX 假设 4b 第 107 页。[CM](SDTM-IG教学/04_干预类域/CM_合并用药.md) 360–370。
  - 仅在按单一时点给药且只收该时点时，按假设将开始时间复制给结束时间。持续输注结束未知不得造出零时长。ECMOOD 整列未启用与已启用却缺值应分别处理。CM 先区分独立疗程，再定位该疗程最后一个剂量区间。
  - **验收**　同药两次独立疗程分别保留各自停药原因。EX 若只标组号须注明仅演示分组，声称合并则须实际生成组记录并保留来源对应。

- [x] **A14　让结果、单位、方法与派生记录一致**　§4.5.1 第 51–52 页。逐个通过下列小例子，不把项目换算选择写成 IG 固定值。

| 核查位置 | 验收用例 |
|---|---|
| [PC](SDTM-IG教学/06_发现类域/PC_药代动力学浓度.md) 113、266–312 | PCCAT 可空。2 ug/mL 可保留原值原单位，或换成 2000 ng/mL。不得得到 2000 ug/mL |
| [LB](SDTM-IG教学/06_发现类域/LB_实验室检查.md) 338–362，[PP](SDTM-IG教学/06_发现类域/PP_药代动力学参数.md) 245–273、325 | 同单位的 5.2 有相应数值结果。缺转换关系时列为待核，不能变成定性结果或字符点。PP 方法来自实际 NCA 设置，C172330 的 LIN-LOG 和 Linear-up log-down 不应混写 |
| [MB](SDTM-IG教学/06_发现类域/MB_微生物学样本.md) 347–350，参照 [MS](SDTM-IG教学/06_发现类域/MS_微生物药敏.md) 323–325 | 对小于 10 CFU/mL 的报告，保留字符结果中的比较符和适用单位，不替它编造数值标准结果 |
| [EG](SDTM-IG教学/06_发现类域/EG_心电图检查.md) 101、104、241–270，[EG_Variables](SDTM-IG教学/11_Spec模板库/EG_Variables_IG34.csv) 17、20，[VS_EG_PE_CodeLists](SDTM-IG教学/11_Spec模板库/VS_EG_PE_CodeLists_IG34.csv) 107–108，[CT_VS_EG_PE_体征心电体格](SDTM-IG教学/10_受控术语库/CT_VS_EG_PE_体征心电体格.md) 266 | 两个参考 CT 版本的 C71620 用 s、ms。0.15 s 换为 150 ms。区分历史示例。保留原 QT、RR，派生 QTcF 单独建行，先核同次是否已有厂商结果 |

- [x] **A15　限定 PC 中 BLQ、PCCALCN 的适用范围**　[PC](SDTM-IG教学/06_发现类域/PC_药代动力学浓度.md) 49、73、117、168、185–196、242、251、289、337、349、369、404，[PC_Variables](SDTM-IG教学/11_Spec模板库/PC_Variables_IG34.csv) 15–16，[PC_PP_CodeLists](SDTM-IG教学/11_Spec模板库/PC_PP_CodeLists_IG34.csv) 10。
  - 所引 [FDA 技术指南 §4.1.3](https://www.fda.gov/media/153632/download#page=39)针对 SEND。删除把这一段作为人用 PC 必须统一改写 BQL 或提交 SUPPPC.PCCALCN 的依据。临床项目按适用要求和事先约定处理。
  - **验收**　教材能区分原始生物分析报告、带限定符的标准化结果和仅用于统计的插补值。保留可追溯的原始结果。

## B　同步修正变量、模板和版本说明

- [x] **B01　同步 17 项正式 Role 勘误和 2 项追加角色**　按[官方勘误](https://www.cdisc.org/standards/foundational/sdtmig/sdtmig-v3-4)及[变量对照](SDTMIG_v3.4_最终修订变量对照.csv)筛选 B01。同步变量表、定义、问答及模板。下表中的目标 Role 均为完整名称。

| 依据 | 目标 Role | 变量 |
|---|---|---|
| 官方勘误 | Record Qualifier | SUDOSFRQ、AGROUTE、ECROUTE、EXROUTE、PRROUTE、SUROUTE、MSAGENT、CPLOINC、LBLOINC、MBLOINC、MSLOINC、VSLAT |
| 官方勘误 | Variable Qualifier | BEPRTYID、CPBDAGNT、CPCOLSRT、LBCOLSRT、COEVALID |
| SDTM 2.0 的 --LOINC | Record Qualifier | VSLOINC。改 [04_变量角色与Core属性](SDTM-IG教学/01_基础/04_变量角色与Core属性.md) 61、[VS](SDTM-IG教学/06_发现类域/VS_生命体征.md) 130、[VS_Variables](SDTM-IG教学/11_Spec模板库/VS_Variables_IG34.csv) 43 |
| SDTM 2.0 的 --COLSRT | Variable Qualifier | FACOLSRT。改 [FA](SDTM-IG教学/07_发现类About/FA_发现类About总论.md) 161、[FA_Variables](SDTM-IG教学/11_Spec模板库/FA_Variables_IG34.csv) 34 |

  **验收**　正式勘误涉及 12 份模板。合并追加项共改 19 个 Role。保留第 316 页 PELAT 的 Variable Qualifier，不能按 VSLAT 一并替换。

- [x] **B02　修正通用观察类的排序教学及模板**　改 [04_变量角色与Core属性](SDTM-IG教学/01_基础/04_变量角色与Core属性.md) 168–174。§4.1.4 第 22 页的 Identifier → Topic → Qualifier → Timing 适用于三大通用观察类。组内按 SDTM §§3.1.1–3.1.5 排。适用时 SPDEVID、NHOID、FOCID 在 --SEQ 前。数据与元数据列序保持一致。
  - 20 份模板的 51 个追加项涉及相对顺序冲突。45 项涉及标准列，13 项涉及其他追加项，重叠 7 项。按附件方案改 50 个 Order 即可，VSNRIND 保留 16.3。按数值排序，不按字符排序。列未启用时，相应冲突未必出现。
  - **同步文字**　[VS](SDTM-IG教学/06_发现类域/VS_生命体征.md) 130–133、[VS_Variables](SDTM-IG教学/11_Spec模板库/VS_Variables_IG34.csv) 40–43，[EG](SDTM-IG教学/06_发现类域/EG_心电图检查.md) 135–137、[EG_Variables](SDTM-IG教学/11_Spec模板库/EG_Variables_IG34.csv) 46，[AG_Variables](SDTM-IG教学/11_Spec模板库/AG_Variables_IG34.csv) 43 等写了插入位置，须核对说明。[HO_Variables](SDTM-IG教学/11_Spec模板库/HO_Variables_IG34.csv) 30 已写对位置，仅修编号。另查 NV、PR、LB、TU、PP、FA 等附件所列域。
  - **验收**　选用相应列时，HOMODIFY 在 HOTERM 和 HODECOD 之间，VSORNRLO、VSORNRHI 在 VSORRESU 和 VSSTRESC 之间，VSLOINC 在 VSREASND 和 VSLOC 之间。AGREASOC 在 AGOCCUR 之后、AGSTAT 之前。LBLLOQ、LBULOQ 在 Timing 前。PP 访视列先于 TAETORD。小数编号仅供本模板排序。

- [x] **B03　单独处理特殊用途域的 10 处内部矛盾**　这是本次新增。[SE](SDTM-IG教学/02_特殊用途域/SE_受试者元素.md) 86–89、[SE_Variables](SDTM-IG教学/11_Spec模板库/SE_Variables_IG34.csv) 15–18，[SV](SDTM-IG教学/02_特殊用途域/SV_受试者访视.md) 88–93、[SV_Variables](SDTM-IG教学/11_Spec模板库/SV_Variables_IG34.csv) 18–23。把“官方规则与精确插入位置”拆成“域假设允许的变量”和“本模板建议位置”。是否可以追加依第 81、88 页，具体小数编号属于教材约定。以下 10 项未计入 B02。

| 现有 Order | 变量 | 对齐现有教学说明的建议 Order | 验收位置 |
|---|---|---|---|
| SE 13.1–13.3 | SEGRPID、SEREFID、SESPID | 4.1、4.2、4.3 | SESEQ 与 ETCD 之间 |
| SE 13.4 | SEDUR | 12.1 | SEENDY 与 SEUPDES 之间，仅直接收集时添加 |
| SV 16.1–16.4 | SVSEQ、SVGRPID、SVREFID、SVSPID | 3.1、3.2、3.3、3.4 | USUBJID 与 VISITNUM 之间 |
| SV 16.5–16.6 | TAETORD、EPOCH | 11.1、11.2 | VISITDY 与 SVSTDTC 之间，采用访视开始时的阶段 |

  **验收**　原明细中 CO 4、DM 4、SE 4、SV 9、TS 1 合计 22 行空白 Role 已补核，均沿用原模板值。COVAL1 和 TSVAL1 参照主列角色，DMXFN 为 Record Qualifier。不要把空值写回模板。上述 10 项只调整 Order。其余特殊追加项未套用通用排序。

- [x] **B04　区分 MB 原例表头、模型变量和词表名称**　核 [MB](SDTM-IG教学/06_发现类域/MB_微生物学样本.md) 164、266、285、303、317、416、478，[MB_Variables](SDTM-IG教学/11_Spec模板库/MB_Variables_IG34.csv) 50。第 258、262、263 页原例写 MBRSLSCL。引用时标注历史拼法，按模型 --RESSCL 编写实施示例时使用 **MBRESSCL**，Role 为 Record Qualifier，词表为 RSLSCLRS。
  - **验收**　不再把 MBRSLSCL 称为 SDTM 2.0 正式根变量生成的名称。这是模型交叉判断，不列作官方勘误。第 252 页 MB 假设 4 禁用 NHOID 的说明保留。

- [x] **B05　区分 Core、列数和明确禁用**　§§2.7、4.1.5，第 15–16、22–23 页。改 [QS](SDTM-IG教学/06_发现类域/QS_问卷.md) 235、[FT](SDTM-IG教学/06_发现类域/FT_功能测试.md) 233、[MB](SDTM-IG教学/06_发现类域/MB_微生物学样本.md) 317 和 [10_版本差异_v3.3与v3.4](SDTM-IG教学/01_基础/10_版本差异_v3.3与v3.4.md) 126–136、245–250。
  - 规范表列数用于查表。Req 必须存在且逐行非空，Exp 必须存在，研究未包含该项时保留空列并说明。Perm 依研究是否包含该项决定，已包含却全无值也需保留并说明。追加项还须服从域假设。
  - 补 QSLOBXFL 从 Perm 到 Exp，第 325 页及 [QS](SDTM-IG教学/06_发现类域/QS_问卷.md) 136、341、363 已正确。LBORREF、LBSTREFC、LBSTREFN 未列入最终 LB 表，附录 E 第 457 页说明缺少明确用例。改为不作常规推荐，避免超出第 245 页假设 5 推出绝对禁令。
  - **验收**　BS.VISITNUM 取第 197 页 BS 专表 Exp。QRS 共享假设 8 对 --EVAL、--EVALID 的限制仍保留。不要将“通常不用”当作禁止。

- [x] **B06　校正总索引对数据集和示例键的承诺**　改 [00_SDTM教程总索引](SDTM-IG教学/00_SDTM教程总索引.md) 28、250，参照 [ALL_Datasets_IG34](SDTM-IG教学/11_Spec模板库/ALL_Datasets_IG34.csv) 及 §3.2.1、§4.1.9。写成“63 个数据集或结构的元数据起点”，说明 SUPP-- 需按父域实例化，实际自然键按记录粒度核验。
  - **验收**　保留 SV 的 VISITNUM、UR 去重后的描述。总表 BE 的 BESTDTC、FT 的 FTTESTCD、IS 的 ISMSCBCE 与专表一致，避免退回 PDF 总表中的拼法。保留 SE 示例 BRTHDTC 和已更正的 PPDY 说明。

- [x] **B07　修正 SUPP 评价者和来源**　[SUPP](SDTM-IG教学/08_关系与补充结构/SUPP_补充限定.md) 134–136、193，[08_关系结构总览_SUPP_RELREC_POOLDEF](SDTM-IG教学/01_基础/08_关系结构总览_SUPP_RELREC_POOLDEF.md) 179，[SUPP_Variables](SDTM-IG教学/11_Spec模板库/SUPP_Variables_IG34.csv) 10。依 §8.4.3 官方勘误，例 1 第 2 行 AETRTEM 保留 Derived、清空 QEVAL。主观归因可填实际评价者。
  - **验收**　按 [CDISC QORIG 已知问题](https://www.cdisc.org/kb/known-issues/qorig-values-not-matching-define-xml-v2-1-origin-type-values)，配合 Define-XML 2.1 时将旧例 CRF、eDT 的采集内容解释为 Collected。其他来源按真实类型填写。只改该行说明及相关例值，不全库清空 QEVAL。

- [x] **B08　纠正 PGx 迁移路径**　改 [PB_药物基因组生物标志物标识](SDTM-IG教学/09_研究参考/PB_药物基因组生物标志物标识.md) 31、[03_域的分类与数据集结构](SDTM-IG教学/01_基础/03_域的分类与数据集结构.md) 176、[10_版本差异_v3.3与v3.4](SDTM-IG教学/01_基础/10_版本差异_v3.3与v3.4.md) 327。按[版本发布说明](https://www.cdisc.org/standards/foundational/sdtmig/sdtmig-v3-4)及附录 E 第 456、459 页，GF、CP 为新域，BE、BS、RELSPEC 由 PGx 移入，RELSPEC 属关系结构。GF 接替 PF，PB 对应 §9.3 已删除。
  - **验收**　旧 PB 内容按实际概念逐项重新判断。第 442 页 OI、NHOID 只表示非宿主生物身份，不作为人类生物标志物的统一替代。

- [x] **B09　给 TS 的版本参数加上适用条件**　核 [10_版本差异_v3.3与v3.4](SDTM-IG教学/01_基础/10_版本差异_v3.3与v3.4.md) 66–67、399，[TS](SDTM-IG教学/03_试验设计域/TS_试验汇总.md) 280、300，[CT_TS_试验汇总参数](SDTM-IG教学/10_受控术语库/CT_TS_试验汇总参数.md) 73。SDTMIG 3.4 配 SDTM 2.0。使用版本参数时示例为 SDTIGVER=3.4、SDTMVER=2.0。具体必交情形依 §7.4.2 第 418 页假设 2 及接收方要求。
  - **验收**　不把某接收方参数清单当作所有试验的 IG 要求。保留 [TS](SDTM-IG教学/03_试验设计域/TS_试验汇总.md) 126 在适用词表含 UNKNOWN 等值时优先使用 TSVAL 的说明。

- [x] **B10　给术语结论限定版本**　参考[既有 990 行对照](SDTMIG_v3.4_交叉复核附件/01_代码表逐行核对.csv)。2024-09-27 是按 [cdiscdata 0.2.0](https://cran.r-project.org/web/packages/cdiscdata/cdiscdata.pdf) 有效期重建的参考版本，2026-09-25 为上轮读取的 [NCI EVS 快照](https://evs.nci.nih.gov/ftp1/CDISC/SDTM/SDTM%20Terminology.odm.xml)，链接内容会更新。工程未统一锁定 CT，以下结论须带日期。
  - [IS](SDTM-IG教学/06_发现类域/IS_免疫原性样本评估.md) 189、420、463，[IS_CodeLists](SDTM-IG教学/11_Spec模板库/IS_CodeLists_IG34.csv) 10–12，[IS_Variables](SDTM-IG教学/11_Spec模板库/IS_Variables_IG34.csv) 15。第 232 页原列三值。两版 C181170 另含 OVERALL SUBJECT STATUS。若允许该值，20 位不足以容纳 22 个字符。不得推断所有测试都能使用第四项。
  - [TU_TR_RS_CodeLists](SDTM-IG教学/11_Spec模板库/TU_TR_RS_CodeLists_IG34.csv) 74、[CT_肿瘤与疗效_TU_TR_RS](SDTM-IG教学/10_受控术语库/CT_肿瘤与疗效_TU_TR_RS.md) 170。2026 版 PDIND 配 Progressive Disease Indicator，2024 版未命中。[AE_DS_CodeLists](SDTM-IG教学/11_Spec模板库/AE_DS_CodeLists_IG34.csv) 61 中 OTHER 在 C66727 两版结果有别。[DM_CodeLists](SDTM-IG教学/11_Spec模板库/DM_CodeLists_IG34.csv) 16–28 的 C74457、C66790 在新快照未解析。
  - **验收**　区分整表未解析、单词未命中、允许扩展和具体变量限制。保留原 IG 的 RACE、ETHNIC、LBSTRESC、MSRESCAT 表名。不能仅据静态快照判为违规或删除历史术语。

- [x] **B11　使速查表与项目可导入数据分开**　[11_Spec模板库](SDTM-IG教学/11_Spec模板库) 下 10 份 CodeLists 文件需标明所用 CT 版本、引用来源和自定义扩展。8 份文件的 483 行 Target Variable 含星号、斜杠或分号。保留教学简写时写明解析办法。
  - **验收**　实际导入前拆开多目标，[AE_DS_CodeLists](SDTM-IG教学/11_Spec模板库/AE_DS_CodeLists_IG34.csv) 71–72 的整组示例不得视作单个 Submission Value。483 是需要解析的行数，不能作为错误数。

## C　次要实现复查

以下 6 项用于修复教学示例和工具说明。A、B 已给出的业务判断直接沿用。未运行真实项目的 SAS、Define-XML 校验或 P21，以下用例是修订后的验收目标。

- [x] **C01　修正 Define-XML 2.1 教学及单位标识**　[04_变量角色与Core属性](SDTM-IG教学/01_基础/04_变量角色与Core属性.md) 187–192，[09_DefineXML与Pinnacle21](SDTM-IG教学/01_基础/09_DefineXML与Pinnacle21.md) 79、91–96、188、202–214、353–359、584、618–619。
  - 按 [CDISC 组合表第 22 页](https://www.cdisc.org/sites/default/files/2023-04/2023_CDISC-Slide-Define-XML%20Submission%20Ready.pdf#page=22)，Collected 配 Subject、Investigator 或 Vendor，Derived 和 Assigned 配 Sponsor 或 Vendor，Protocol 配 Sponsor，Predecessor 不配 Source。此处不用 Not Available。XSD 中 Source 属性可选，语法层与适用组合分开讲。Vendor 不一律要求 aCRF 页码。
  - [CDISC 2.1 示例](https://www.cdisc.org/sites/default/files/2023-11/2023_us_interchange_paper_-_your_guide_to_successfully_upversioning_cdisc_standards_0_0.pdf#page=15)中 Class 为 ItemGroupDef 下的子元素。变量无数据时，HasNoData 放 ItemRef，对应 CommentOID 放 ItemDef 并指向 CommentDef。数据集 leaf 可位于 ItemGroupDef。更正 g/L 为 C42576，C67306 为 ug/L。参考版本的 copies/mL 已为 C100900，不标扩展。
  - **验收**　抽查空 Exp、厂商采集及派生案例各一个。62 份模板的 1,366 行 Origin 不属于单一常用四类型，作为备选提示核对，按实际来源拆分 Type、Source、来源文档或方法，不直接批量替换。

- [x] **C02　把验证器规则号与 IG 要求分开**　核 [DM](SDTM-IG教学/02_特殊用途域/DM_人口学.md) 206、219、632，[DM_CodeLists](SDTM-IG教学/11_Spec模板库/DM_CodeLists_IG34.csv) 23–24，[09_DefineXML与Pinnacle21](SDTM-IG教学/01_基础/09_DefineXML与Pinnacle21.md) 451–460，[TM](SDTM-IG教学/03_试验设计域/TM_试验疾病里程碑.md) 301，[IS](SDTM-IG教学/06_发现类域/IS_免疫原性样本评估.md) 421。参照 [Pinnacle 21 规则对照](https://www.pinnacle21.com/sites/default/files/blog/2019/12/pmda-new-validation-rules-en.pdf#page=21)，核清 CT2001 对不可扩展、CT2002 对可扩展码表的适用性，实际名称和严重级别按目标规则版本确认。
  - **验收**　[检索明细](SDTMIG_v3.4_交叉复核附件/04_P21规则检索.csv)含 9 个编号、42 篇教程、123 次命中。SD0083 和 DD0001 去重为 25 篇。逐条确认语境，无法核实的改写成数据检查点，不能称 25 篇或 123 处均已判错。

- [x] **C03　日期读入与研究日示例复查**　[06_日期时间与ISO8601](SDTM-IG教学/01_基础/06_日期时间与ISO8601.md) 502–562、576–590，[QS](SDTM-IG教学/06_发现类域/QS_问卷.md) 269 及[日期位置明细](SDTMIG_v3.4_交叉复核附件/02_日期风险位置.csv)。先识别缺失标记、完整字符串、日历有效性、精度和区间含义，再提取确定日期。核对 42 篇研究日示例，另 1 篇 EX 为区间分组。旧清单含 EX，漏 CV、NV、OE、RE、RP。
  - **验收**　N/A 不截为 N，保留小数秒，拒绝 2025-02-29 和 2024-03-01XYZ。区间不能静默当作左端日期。不要用已被长度检查挡住的短字符串证明程序会报错。

- [x] **C04　长文本拆分可无损还原**　[SUPP](SDTM-IG教学/08_关系与补充结构/SUPP_补充限定.md) 232–266、[CM](SDTM-IG教学/04_干预类域/CM_合并用药.md) 374–403。按剩余内容循环，检查缓冲截断、字节边界、QNAM 唯一及合法性、IDVARVAL 格式。AE 专例可固定 AE，推广到其他域须参数化。
  - **验收**　用 ABCDEFG1 测后缀碰撞，用 350 个 ASCII 字符且第 100、240 位有分号的文本测还原，再测超过 2,000 字节。核对空名、重名和还原全文。删除“第 11 段必然截成某固定值”的断言。

- [x] **C05　RELREC 示例先合并再查冲突**　[RELREC](SDTM-IG教学/08_关系与补充结构/RELREC_记录关系.md) 235–265。明确建立 relrec_all，说明记录级 RELID 映射来源。去重之前先输出重复键与 RELTYPE 冲突。
  - **验收**　注入同一关联键的两个冲突类型，须保留诊断。记录级父行能定位，数据集级关系另按 A07 验证。

- [x] **C06　防止示例首次赋值截断字符**　[MH](SDTM-IG教学/05_事件类域/MH_病史.md) 321–336，[VS](SDTM-IG教学/06_发现类域/VS_生命体征.md) 203–224。先查上游属性，不足时在首次使用前显式声明长度。
  - **验收**　上游未定义长度时仍能保留完整 NOT DONE、kg、cm、mmHg。上游已正确声明时不重复报错。

## 旧报告追溯与验收

以下编号仅用于查找来源，各项只按 A、B、C 勾选一次。旧报告的数量、推测性复现和失效建议不再单独执行。

| 来源 | 原编号与最终条目的对应关系 |
|---|---|
| [综合报告](SDTMIG_v3.4_学习材料综合审阅报告.md) | 01→A09，02→C05，03→C04，04–05→A11/C03，06→A05，07→A07，08→B01，09→C02，10→C01，11–12→B07，13→A15，14→B11，15→B06 |
| [Gemini 报告](SDTMIG_v3.4_Gemini学习材料审阅报告.md) | 01→A09，02→A07，03→C05，04→C04，05–06→A11/C03，07→A05，08→B01，09–10→B07，11→C01，12→C02，13→A15，14→B11，15→B06 |
| [交叉复核报告](SDTMIG_v3.4_学习材料交叉复核与新增问题.md) 第二节 | 1→A14，2→A02，3→A07，4→A08，5→A13，6→A13/C04，7→A06，8→A05/A14，9→A14，10→C06，11→A14，12→A11/C01，13→C01，14→A04，15→B10 |
| [内容专项报告](SDTMIG_v3.4_教材内容准确性专项审阅报告.md) | 1→A01，2→A02，3→A03，4→A04，5→B02，6→B01，7→B04，8→B05，9→A10，10→A11，11→A09，12→A12，13→A05，14→A06，15→A07，16→A08，17→B07，18→B08，19→B09/A15，20→B10 |
| 本次复核 | B02 补充数值排序模拟和说明同步，B03 新增 SE、SV 十处矛盾。变量对照已补核原空白 Role。旧版明细保留追溯，后续使用本清单配套对照 |

**最终验收方法**　每项同时复核总论、专章、例表、题目与答案、模板值及备注。每个冲突保留一条可复查依据。对带条件的条目，至少测试一个适用和一个不适用的例子。确认原版示例与教材实施示例分开标注后再勾选。

**范围与限制**　合并依据覆盖本工程 86 份 Markdown、74 份 CSV 的既有审阅和本次针对性复查。63 份变量模板含 1,917 条规范表变量、126 条追加项，另有 1 份数据集总表和 10 份代码表。追加项排序以 SDTM 2.0 模型数据辅助核对，MB 按 B04 建议名称定位。建议排序已在副本中按数值模拟核验，未写回教材。仅对已有发现和复查命中的内容给出修订方案，未逐句认证全部正文或未锁定版本的每个术语。
