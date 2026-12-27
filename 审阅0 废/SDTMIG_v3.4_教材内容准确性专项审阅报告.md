# SDTMIG v3.4 教材内容准确性专项审阅报告

审阅日期 2026-12-26　｜　对象 [SDTM-IG教学](SDTM-IG教学)　｜　基准 [SDTMIG v3.4 原版 PDF](SDTMIG_v3.4.pdf)、[CDISC 发布页及勘误](https://www.cdisc.org/standards/foundational/sdtmig/sdtmig-v3-4)、[SDTM v2.0](https://www.cdisc.org/standards/foundational/sdtm/sdtm-v2-0)

**结论　可以继续用这套材料查域和变量，暂不宜把所有练习答案、绝对化表述和模板备注作为判题依据。**最容易让人学错的地方在跨章节应用。同一条规则在总论讲对了，到了具体域、练习答案或模板备注里却换了口径。

最先修正四个问题。① 试验设计域和 SE 不能照搬 SUPP-- 方案。② 拆成多个文件后，同一受试者的序号仍须跨文件唯一。③ 已知同一人参加多项试验时必须沿用同一 USUBJID。④ 检测感染后宿主抗体和检测微生物抗原/抗体组合，归域依据不同。

**相较前两份审阅报告，建议先读这些新增发现**　父域限制（第 1 条）、同人跨试验编号（第 3 条）、追加变量排序及两项角色错误（第 5–6 条）、MB 的示例表头（第 7 条）、QSLOBXFL 汇总遗漏（第 8 条）、SC 研究日复算（第 10 条）和 PB 迁移（第 18 条）。其余条目包括对已有意见的纠偏、补证和新增例题。20 条按学习主题归并，不代表 20 处独立硬性违规。

本报告只审学习内容。凡涉及代码，只保留会改变临床数据含义的规则。页码指 PDF 印刷页，教程和 CSV 行号从 1 起算，包含文件头。**本次未修改教材原文。**

## 一、哪些地方已核实，可以继续用

| 核查对象 | 复核结果 | 学习时如何使用 |
|---|---|---|
| 63 份变量模板及对应域教程 | 1,917 条标准变量与发布时规范表相符。变量名、相对顺序、类型、Core 未发现额外错漏。标签按规范化文本核对。原印刷 Role 有 17 条后续官方更正 | [新建的逐变量明细](SDTMIG_v3.4_教材变量核对明细.csv)可按域筛选，含教程行、模板行、规范表页及更正值 |
| 126 条模板追加项 | 104 条可按通用模型核对，其中 51 条存在条件性排序冲突。另 22 条属于 CO、DM、SE、SV、TS，单独按域假设或续列规则处理 | 51 条指与另一列同时启用时有倒序的追加变量，不能据此判定 51 个实际数据集出错 |
| [ALL_Datasets_IG34](SDTM-IG教学/11_Spec模板库/ALL_Datasets_IG34.csv) 的 63 行 | 与 §3.2.1 第 17–20 页逐行对照，忽略排版差异后有 5 处实质差异，均建议保留教材值 | 其中 SV 的 VISITNUM、UR 去掉重复的 per 有官方勘误。BE 的 BESTDTC、FT 的 FTTESTCD、IS 的 ISMSCBCE 与各域规范表一致，原总表分别印作 BESDTC、TESTCD、ISSCMBCL。后三处属于本次对照判断 |
| [03_域的分类与数据集结构](SDTM-IG教学/01_基础/03_域的分类与数据集结构.md) 第 74–167 行与数据集总表 | 62 行示例键一致。OI 的 NHOID、OISEQ 另与第 20 页核对一致 | §3.2.1 明示 Keys 是例子。[00_SDTM教程总索引](SDTM-IG教学/00_SDTM教程总索引.md) 第 28、250 行“一键复制”应加上“按实际记录粒度验证”。SUPP-- 是待实例化的结构 |
| 受控术语及格式 | 标准变量表的 CT 或格式栏与 IG 核对。10 份术语 CSV 的 990 条词条另有[逐行对照](SDTMIG_v3.4_交叉复核附件/01_代码表逐行核对.csv) | **规范表使用哪张词表、某一版词表有哪些词、某个检测适用哪个词**是三个不同问题 |

### 对 Gemini 和前次综合报告的裁定

| 议题 | 处理意见 |
|---|---|
| Gemini 01、05–07 访视、日期、问卷 | 保留临床语义方面的提醒。未发生、没问、未回答、未收到数据要分开。QRS 在 §4.5.1.2 有例外，不能把保留所有题目判为违规。QS 专章是 §6.3.9.2 |
| 02 肿瘤关系 | 通用 MANY 端的勘误确实存在。**撤回把所有 TU–TR 关系一律改用 TRLNKGRP 的建议**。按专域假设先判定它要连病灶还是应答，再查能否唯一对应。见第六节 |
| 08–10 角色、QEVAL、QORIG | 方向正确。17 个 Role 涉及 **12** 份模板。QEVAL 只改指定示例，QORIG 要区分旧示例和实际来源类型 |
| 13–15 PC、术语和索引 | 采纳适用范围提醒。不能把 SEND 的说明当成人用 IG 3.4 的强制要求，不能把静态代码清单当成所有版本都通用的词典 |
| 03、04、11、12 及其他实现细节 | 关系拼接、长文本程序、XML 属性和检查器规则号不作为本报告的教材错误计数。可在[前一次交叉复核](SDTMIG_v3.4_学习材料交叉复核与新增问题.md)查阅 |

## 二、最先改的四条教学结论

### 1．SUPP-- 有明确的父域范围　｜　教材内直接冲突

[SUPP](SDTM-IG教学/08_关系与补充结构/SUPP_补充限定.md) 第 40–42 行已正确概括 §8.4 第 431–433 页。可以挂接的是基于三大通用观察类的域，以及 **DM 和 SV**。下列专章给出了超出范围的做法。

| 原位置 | 现有建议 | 建议替换 |
|---|---|---|
| [TA](SDTM-IG教学/03_试验设计域/TA_试验臂.md) 83、385、400，[TI](SDTM-IG教学/03_试验设计域/TI_入排标准.md) 175，[TV](SDTM-IG教学/03_试验设计域/TV_试验访视.md) 66、230 | 额外设计信息放 SUPPTA、SUPPTI、SUPPTV | 删除这些作为 IG 标准路径的建议。先查标准设计字段。单纯方案章节号、访视窗解释等可保留在方案或适用元数据文档中。试验设计表没有受试者键，不得为此虚构 USUBJID |
| [SE](SDTM-IG教学/02_特殊用途域/SE_受试者元素.md) 52、291 | 用 SESEQ 把 SUPPSE 挂在元素记录上 | SE 有 USUBJID，仍未列入 §8.4 父域范围。先看 SE 标准字段和允许追加项。真实评论可按 CO 规则关联，独立观察应按其内容归域 |
| [CO](SDTM-IG教学/02_特殊用途域/CO_评论.md) 79 | “通常不建 SUPPCO” | 直接说明 CO 不在 §8.4 所列范围。长评论按 COVAL、COVAL1 等续列规则处理 |

**可用于答题的判据**　先判断信息是否为独立观察，再查父域能否用 SUPP--，最后选择能识别父记录的键。SUPPDM 回指唯一 DM 记录时 IDVAR、IDVARVAL 都留空。SUPP-- 的 QVAL 必须有值。

### 2．拆域后仍须跨文件唯一　｜　练习答案应改

[03_域的分类与数据集结构](SDTM-IG教学/01_基础/03_域的分类与数据集结构.md) 第 200、306 行和 [FA](SDTM-IG教学/07_发现类About/FA_发现类About总论.md) 第 262 行正确。[QS](SDTM-IG教学/06_发现类域/QS_问卷.md) 第 91、121、224、394 行、[QS_Variables](SDTM-IG教学/11_Spec模板库/QS_Variables_IG34.csv) 第 5 行把唯一性缩小到单个文件。[LB](SDTM-IG教学/06_发现类域/LB_实验室检查.md) 第 89 行把跨文件唯一降为推荐，同时用了过长的文件名，[LB_Variables](SDTM-IG教学/11_Spec模板库/LB_Variables_IG34.csv) 第 3 行也有同样的命名示例。

**可直接替换 QS 第 2 题答案**　同一研究中，同一受试者在 QSCG、QSPI、QSSW 的所有行合起来，QSSEQ 不能重复。DOMAIN 和配套补充表的 RDOMAIN 均为 QS，变量前缀也保留 QS。若 QSCG 已使用 1 和 2，QSPI 可使用 3 或 10，不能再用 1。

按 §4.1.7 第 23–24 页，按 --CAT 拆分时该变量不能为空。双字符域的拆分数据集名最长 4 个字符，LB 可示范 LBCH、LBHE、LBUR，配套 SUPPLBCH 等。lbchem.xpt 等应改名。各拆分表允许按需选择不同的 Perm 变量。另有拆分 FA 的数据集级 RELREC 特例，不要把它套到 SUPP 的 RDOMAIN。

### 3．USUBJID 要同时保证不同人不同号、已知同人同号　｜　关键条件遗漏

[DM](SDTM-IG教学/02_特殊用途域/DM_人口学.md) 137、536、544，[DM_Variables](SDTM-IG教学/11_Spec模板库/DM_Variables_IG34.csv) 4，[04_变量角色与Core属性](SDTM-IG教学/01_基础/04_变量角色与Core属性.md) 110，[10_版本差异_v3.3与v3.4](SDTM-IG教学/01_基础/10_版本差异_v3.3与v3.4.md) 192。现有材料强调“全局唯一”，常用拼接例容易让人以为换研究就要生成新号。

**建议教材补入原例**　§4.2.3 第 29 页中，同一人从 ACME01 进入 ACME14，中心和 SUBJID 都变了，第二项试验仍用 ACME01-05-001。CDISC 未规定拼接格式。首次分配可按项目规则拼接，已知为同一人时应沿用已有标识。不能仅因两个研究 SUBJID 相同就推定同人。研究内换中心仍保留该人一条 DM，见 §5.2 假设 2 及 [DM](SDTM-IG教学/02_特殊用途域/DM_人口学.md) 第 256 行。

### 4．血清学先看检测对象　｜　代码表和正确的专章互相冲突

[CT_LB_实验室检项与单位](SDTM-IG教学/10_受控术语库/CT_LB_实验室检项与单位.md) 235–252、[LB_CodeLists](SDTM-IG教学/11_Spec模板库/LB_CodeLists_IG34.csv) 252–253、255–259、[09_DefineXML与Pinnacle21](SDTM-IG教学/01_基础/09_DefineXML与Pinnacle21.md) 289–314 应与 [IS](SDTM-IG教学/06_发现类域/IS_免疫原性样本评估.md) 52–66、392 统一。依据 §6.3.5.5 第 231–232 页假设 2–6 及 MB 专章。

| 检测问题 | 教材应引导到 |
|---|---|
| 感染诱导的宿主抗体反应，例如针对病原体的抗体滴度 | IS |
| 微生物抗原/抗体联合检测，例如第四代 HIV Ag/Ab 联检 | MB。联合检测即使分项报告，也应先按联合检测规则判断 |
| 检出或定量病原体核酸 | 按 MB 的微生物检测规则判断 |
| 细胞因子、趋化因子、补体蛋白测量 | LB。流式细胞术的细胞表型数据另看 CP |

“筛查”或“血清”本身不足以决定归域。HBSAB、HBCAB、HBEAB、HCVAB、HIVAB、HBVDNA、HCVRNA 在本项目核对的两版 MBTESTCD 中均未命中。撤去这七行无版本依据的“官方 MB 代码”标记。先判域再选词，避免直接换前缀。

## 三、变量表和模型规则

### 5．列排序适用范围及追加列顺序　｜　新发现

[04_变量角色与Core属性](SDTM-IG教学/01_基础/04_变量角色与Core属性.md) 第 168–174 行应改。§4.1.4 第 22 页对三大通用观察类规定了 Identifier → Topic → Qualifier → Timing 的顺序，组内按 SDTM 相关表排列。**特殊用途域按专域规范表处理**。例如 CO 的 RDOMAIN 在 USUBJID 前，SV 的 VISITNUM 是 Topic，SEUPDES 和 SVUPDES 在若干 Timing 变量之后。适用的标识字段中，SPDEVID、NHOID、FOCID 在 --SEQ 前，不能背成“USUBJID 后一定是 --SEQ”。元数据与实际数据列序仍应一致。

**追加列抽查举例**　按模板 Order 数值升序，假设相关列都被采用。仅指出相对位置，不要求把所有列都加进项目。

| 模板位置 | 原安排 | 应教的相对顺序 |
|---|---|---|
| [HO_Variables](SDTM-IG教学/11_Spec模板库/HO_Variables_IG34.csv) 30 | HOMODIFY 取 28.1，落在时间列之后 | HOTERM → HOMODIFY → HODECOD。模板备注已经说对了 |
| [VS_Variables](SDTM-IG教学/11_Spec模板库/VS_Variables_IG34.csv) 40–43、[VS](SDTM-IG教学/06_发现类域/VS_生命体征.md) 130 | VSLOINC 紧跟 VSTEST，原始单位上下限排在标准化结果之后 | VSORRESU → VSORNRLO → VSORNRHI → VSSTRESC。VSLOINC 放在 VSREASND 和 VSLOC 之间。EG、NV 同查上下限 |
| [LB_Variables](SDTM-IG教学/11_Spec模板库/LB_Variables_IG34.csv) 64–65、[TU_Variables](SDTM-IG教学/11_Spec模板库/TU_Variables_IG34.csv) 33 | LBLLOQ、LBULOQ 或 TUSTAT 接在时间列后 | LBCLSIG → LBLLOQ → LBULOQ → VISITNUM。TUSTRESC → TUSTAT → TUNAM |
| [PP_Variables](SDTM-IG教学/11_Spec模板库/PP_Variables_IG34.csv) 的三项访视变量 | 置于 PPENINT 后 | VISITNUM → VISIT → VISITDY → TAETORD → EPOCH |
| [FA_Variables](SDTM-IG教学/11_Spec模板库/FA_Variables_IG34.csv) 34、[FA](SDTM-IG教学/07_发现类About/FA_发现类About总论.md) 161 | FACOLSRT 位于 FAREASND 后 | FAORRESU → FACOLSRT → FASTRESC |
| [PR_Variables](SDTM-IG教学/11_Spec模板库/PR_Variables_IG34.csv) 的原因列 | PRREASOC 晚于 PRSTAT、PRREASND | 同时使用时应为 PROCCUR → PRREASOC → PRSTAT → PRREASND |

**统计口径**　参照 [SDTM v2.0](https://www.cdisc.org/standards/foundational/sdtm/sdtm-v2-0) §§3.1.1–3.1.5，用 [cdiscdata 的模型数据](https://cran.r-project.org/web/packages/cdiscdata/cdiscdata.pdf)核对通用类、标识和时间列。45 项在 20 份模板中与至少一项标准列倒序，13 项与其他追加项倒序，两者重叠 7 项，合并为 51 项。MB 的历史表头按下文建议名称定位。若某列未选，相关冲突可能消失。明细中“若全选时前一列／后一列”给出参照位置，不是要求保留前后列。角色修正和排序风险可能落在同一行。

### 6．17 项官方 Role 更正，另有 2 项模板追加角色错误

[官方勘误](https://www.cdisc.org/standards/foundational/sdtmig/sdtmig-v3-4)所列 17 项同时出现在教材变量表和模板中，正文、表格、复习题须同步。可直接筛选[明细](SDTMIG_v3.4_教材变量核对明细.csv)的“官方 Role 勘误”。

| 原 Role → 更正后 Role | 变量 |
|---|---|
| Variable → Record Qualifier | SUDOSFRQ、AGROUTE、ECROUTE、EXROUTE、PRROUTE、SUROUTE、MSAGENT |
| Record → Variable Qualifier | BEPRTYID、CPBDAGNT、CPCOLSRT、LBCOLSRT、COEVALID |
| Synonym → Record Qualifier | CPLOINC、LBLOINC、MBLOINC、MSLOINC |
| Result → Record Qualifier | VSLAT |

**另列两项**　[04_变量角色与Core属性](SDTM-IG教学/01_基础/04_变量角色与Core属性.md) 第 61 行应把 --LOINC 从 Synonym Qualifier 示例移出。[VS](SDTM-IG教学/06_发现类域/VS_生命体征.md) 第 130 行及 [VS_Variables](SDTM-IG教学/11_Spec模板库/VS_Variables_IG34.csv) 第 43 行的 VSLOINC 应为 **Record Qualifier**。[FA](SDTM-IG教学/07_发现类About/FA_发现类About总论.md) 第 161 行及 [FA_Variables](SDTM-IG教学/11_Spec模板库/FA_Variables_IG34.csv) 第 34 行的 FACOLSRT 应为 **Variable Qualifier**。两项依据分别是模型根变量 --LOINC、--COLSRT。它们是本教材的追加项，不计入官方 17 项。

### 7．MBRSLSCL 是原示例表头，不能直接宣称属于模型　｜　原例与模型有差异

[MB](SDTM-IG教学/06_发现类域/MB_微生物学样本.md) 164、266、285、303、317、416、478 和 [MB_Variables](SDTM-IG教学/11_Spec模板库/MB_Variables_IG34.csv) 50。第 258、262、263 页可见 MBRSLSCL，故引用历史示例时可以照录并标注。**按 SDTM v2.0 的 --RESSCL 构造实施示例时使用 MBRESSCL**，角色为 Record Qualifier，RSLSCLRS 是受控术语表名。模板备注已有提醒，但变量名以及第 416 行的示范解释仍把原表头说成模型正式变量。此处属于模型与示例的交叉判断，未列为 CDISC 已公布勘误。

保留 MB 第 210 行关于 NHOID 的限制。第 252 页假设 4 明确排除 NHOID。相同段落对 --FAST 等使用“通常不用”的措辞，强度不同。

### 8．规范表列数、必需性和移除记录要分开教

- [QS](SDTM-IG教学/06_发现类域/QS_问卷.md) 235、[FT](SDTM-IG教学/06_发现类域/FT_功能测试.md) 233、[MB](SDTM-IG教学/06_发现类域/MB_微生物学样本.md) 317 等写“严格 35／38／47 列”容易让读者误解。按 §4.1.5 第 22–23 页，**Req 必有且逐行非空，Exp 必有，Perm 取决于研究是否包含该数据项**。若研究未包括某项 Exp 数据，仍保留空列并在 Define-XML 中说明。研究包含却全无数据的 Perm 仍保留并说明。研究未包含该项时应省略。额外的模型变量还要查 §2.7 与该域限制。保留 QRS 对 --EVAL 和 --EVALID 的明确限制，见第 322、328 页共享假设 8。
- [10_版本差异_v3.3与v3.4](SDTM-IG教学/01_基础/10_版本差异_v3.3与v3.4.md) 第 126–136 行若用作 3.3 → 3.4 的 Core 迁移表，应补 **QSLOBXFL 从 Perm 改为 Exp**。3.4 第 325 页和 [QS](SDTM-IG教学/06_发现类域/QS_问卷.md) 第 136、341、363 行明确为 Exp。旧值以 3.3 参考元数据交叉核对。这属于汇总遗漏，QS 专章不用改回去。
- [10_版本差异_v3.3与v3.4](SDTM-IG教学/01_基础/10_版本差异_v3.3与v3.4.md) 第 245–250 行建议改成“LBORREF、LBSTREFC、LBSTREFN 未列入最终 LB 规范表，附录 E 第 457 页说明缺乏明确用例，不作为常规列推荐”。§2.7、第 245 页 LB 假设 5 和模型没有给出三项一律禁用的依据。确有合适的参考结果才评估使用，不能混同于正常范围上下限。

## 四、识别号、日期和访视

### 9．序号要唯一，连续递增另有条件

[08_关系结构总览_SUPP_RELREC_POOLDEF](SDTM-IG教学/01_基础/08_关系结构总览_SUPP_RELREC_POOLDEF.md) 第 69 行引用了第 427 页的笼统说法“除 DM 外所有域均必需”。应加上专域限制。例如 SV 的规范表没有 SVSEQ，第 88 页假设 14 允许按需追加。TSSEQ 取值要保证同一 TSPARMCD 内唯一，见第 417、419 页。RELREC 也没有一列通用的 --SEQ。

[SE](SDTM-IG教学/02_特殊用途域/SE_受试者元素.md) 80、[SC](SDTM-IG教学/06_发现类域/SC_受试者特征.md) 200、[POOLDEF_池定义](SDTM-IG教学/08_关系与补充结构/POOLDEF_池定义.md) 122、[IS](SDTM-IG教学/06_发现类域/IS_免疫原性样本评估.md) 235 把从 1 开始、连续或递增讲得过强。第 427 页允许不连续。SE 还要保持实际元素时间顺序（第 81 页假设 5），SM 也有顺序要求（第 84 页）。**SESEQ 为 10、20、30 可以符合时间顺序**。同一个人重号要修正，但看到两个不同 USUBJID 分别有 1、2，不能据此推断原文某个受试者号印错。SC 第 200 行应保留疑问，不应据此合并受试者。

### 10．日期不完整时，已知时间仍有表达方法

[06_日期时间与ISO8601](SDTM-IG教学/01_基础/06_日期时间与ISO8601.md) 第 150–158、648 行自相矛盾。§4.4.2 第 39–40 页允许尾部缺失时右截断，中间缺失时保留分隔符和占位符。只知道年月可写 2026-03。2026-03T08:00 漏了中间日期成分的占位，不能照写。但 IG 也示范了日期完全未知、只知时分的 `-----T07:15`。不要因日期不全就删掉已知的时间，也不要凭空补日。

**研究日复算**　§4.4.4 第 41–42 页以 RFSTDTC 的日期为第 1 天，前一天为 −1，没有第 0 天。只在能确定对应日期时给出确定的研究日。不确定区间的左端不自动代表事件实际发生日。

| [SC](SDTM-IG教学/06_发现类域/SC_受试者特征.md) 第 207–211 行，受试者 101 | 教材 SCDY | 若 RFSTDTC 为 2016-08-19 |
|---|---|---|
| 2017-03-02 | 196 | 196 |
| 2017-04-01 | 226 | 226 |
| 2017-06-10 | 297 | **296** |

前两行各自反推得到同一参考日。第三行距第二行 70 天，226 + 70 = 296。原版第 342 页例 2 本身有日期排版问题。教材已修复年月格式，还应标注日数不一致。**296 是在前两行正确且参考日相同的前提下复算的值**。若忠实保留 297，应给出原例警示。[SC](SDTM-IG教学/06_发现类域/SC_受试者特征.md) 第 225 行和 [SV](SDTM-IG教学/02_特殊用途域/SV_受试者访视.md) 第 189 行已有的其他日期警示应保留。

### 11．计划外访视不强制小数编号，也不能无条件共用 99

[SV](SDTM-IG教学/02_特殊用途域/SV_受试者访视.md) 50、55、119、210、377、391 反复把小数写成标准做法。[06_日期时间与ISO8601](SDTM-IG教学/01_基础/06_日期时间与ISO8601.md) 262 则介绍统一编号 99。§4.4.5 第 42 页列出可选方法，第 87–88 页 SV 假设 2、4、6、8 还要求同一受试者每个 VISITNUM 只有一条 SV。

**建议统一答案**　先根据接触性质判断是否构成访视。若同一个人有两次需要分开的计划外访视，给两个不同的编号并跨域一致，4.1、4.2 只是例子。计划外 SVPRESP、SVOCCUR、VISITDY 留空。计划访视以发生证据判定 Y 或 N，单纯缺日期不能推出 N。最终退出后的未来计划访视不补行。[SV](SDTM-IG教学/02_特殊用途域/SV_受试者访视.md) 171、378、437 对留空规则的说明正确。

## 五、问卷、原始信息和基线

### 12．“其他，请说明”不自动带 PRESP=Y

[05_变量命名与派生规则](SDTM-IG教学/01_基础/05_变量命名与派生规则.md) 第 134 行把手写内容和 PRESP=Y 连在一起，容易误读。§4.2.7.3 第 33–34 页的 CM 例子最适合直接教学。预先列出的 IBUPROFEN 可标 CMPRESP=Y，另行写入的 DICLOFENAC 填在 CMTRT，CMPRESP 留空。事件同理。Findings 则按实际检查编码 --TESTCD 和 --TEST。不能因表单预先印了 Other 就把手写药物也当成预设药物。

### 13．空白、未做和未做原因是三个判断

[QS](SDTM-IG教学/06_发现类域/QS_问卷.md) 206–207、346、366、406。第 406 行对逻辑跳题原因的处理正确。第 206 行保留“监管机构可能要求”的限定是对的。第 346 行把缺少 QSREASND 一并列为错误，第 366 行也容易读成所有项目都要保留全部题目。按 §4.5.1.2 第 52 页，应分情况说明。

| 已有证据 | 建议答案 |
|---|---|
| 普通检查结果空白，没明确问是否做过，也没有其他证据 | 不据空白生成 NOT DONE。先区分漏传、漏录和真实未做 |
| 已确认未做，未收集具体原因 | 可按对应规则表达 NOT DONE，通常留空 --REASND。不要自造原因 |
| QRS 要求保留全部题目，已确认未答或按逻辑跳题 | 按适用要求保留题目。逻辑跳题应填写 --REASND，这是通常需明确采集原因的例外，附录 E 第 454 页再次说明 |
| 已有真实回答或测量结果 | 不同时标成 NOT DONE。FT 和 RS 的临床分类部分也要注意 QRS 适用范围 |

### 14．暴露前标志和分析基线分开判断

§4.5.9 第 59 页及 [QS](SDTM-IG教学/06_发现类域/QS_问卷.md) 第 164 行。--LOBXFL 指首次实际暴露 RFXSTDTC **之前**最后一次非缺失值。--BLFL 是申办方定义的 SDTM 基线标志，ABLFL 表达 ADaM 分析基线。三者可能相同，但不能互相替代。

例如，同一检测在 08:00、09:00 各有一次非缺失结果，首次给药明确为 09:00。仅依据这些时间，暴露前最后一项是 08:00。若只知道同日，须查其他可靠的给药前后证据，不能把未知先后自动当作给药前。

## 六、原版示例也需要交叉验证

### 15．TU、TR、RS 要分别验证每个键的含义与实际条数

[CDISC 对 §1.5 的勘误](https://www.cdisc.org/standards/foundational/sdtmig/sdtmig-v3-4)确实把通用说明中 MANY 端的变量更正为 --LNKGRP。同时，第 352 页 TR 假设 1–2 和 §8.3.1 第 431 页例 1 仍明确示范 **TRLNKID 指向 TU 的病灶身份，TRLNKGRP 识别支撑 RS 的测量组**。教学要并列说明这处差异。不能通过一次批量替换把两个业务含义合并。

[TR](SDTM-IG教学/06_发现类域/TR_肿瘤结果.md) 190–192、253–260 与 [RS](SDTM-IG教学/06_发现类域/RS_疾病反应与临床分类.md) 217–218 如作为同一套联表练习，ABC-001-001 的 A2 有 3 条研究者 TR，RS 则有研究者和独立评价者各 1 条。按受试者和 A2 直接关联是 **3 × 2 = 6 对**，不符合教材声明的 RS 端 ONE。

**修订办法**　若题意是一次研究者评估，用同一组的 3 条 TR 对应 1 条研究者 RS。独立评估使用其真实来源和组号，不能凭空补测量。若确有两项评价共用一组依据，重新说明关系粒度和基数。若本来就是两个独立例子，须明确提示不能当作一套联表数据。

### 16．SUPPIS 仅改父键还会丢掉多值的区分

[IS](SDTM-IG教学/06_发现类域/IS_免疫原性样本评估.md) 237、301、397、475。第 241 页例 11 中，教材将 IDVAR 改成 ISSEQ、IDVARVAL 改为 1，有助于定位本例父行。但 DOG、CAT、HORSE、COW 仍共用 ISMIXCOP。§8.4 第 432 页在 §8.4.1 标题前明确说明应保证 STUDYID、RDOMAIN、USUBJID、IDVAR、IDVARVAL、QNAM 的组合唯一性。**四个不同 QVAL 不能消除前六列重复。**

可另给教学示例，用 ISMIX1、ISMIX2、ISMIX3、ISMIX4 分别配有编号的 QLABEL 和对应值。这些是示范性自定义名，不宣称为 CDISC 指定值。多项独立取值参照 §4.2.8.3 第 35 页。长文本续段另按 §4.5.3。ISSEQ 也只是本例可用的父键，不能推广成所有 SUPPIS 只能采用它。

### 17．QEVAL 的官方勘误和 QORIG 的历史写法分列

- [SUPP](SDTM-IG教学/08_关系与补充结构/SUPP_补充限定.md) 135–136、193，[08_关系结构总览_SUPP_RELREC_POOLDEF](SDTM-IG教学/01_基础/08_关系结构总览_SUPP_RELREC_POOLDEF.md) 179。按[§8.4.3 官方勘误](https://www.cdisc.org/standards/foundational/sdtmig/sdtmig-v3-4)，例 1 第 2 行 AETRTEM 保留 Derived，**QEVAL 置空**。原表可作历史注释，不应让学习者把 SPONSOR 当成该行标准答案。真实主观归因仍可记录评价者。
- [SUPP](SDTM-IG教学/08_关系与补充结构/SUPP_补充限定.md) 134 及 [SUPP_Variables](SDTM-IG教学/11_Spec模板库/SUPP_Variables_IG34.csv) 第 10 行的说明。按 [CDISC 关于 QORIG 的已知问题](https://www.cdisc.org/kb/known-issues/qorig-values-not-matching-define-xml-v2-1-origin-type-values)，与 Define-XML 2.1 配合时采用 Origin Type。旧例 CRF、eDT 对应采集的内容解释为 Collected，派生、指定及方案来源按实际含义区分。不能把采集来自何处和来源类型混作一列。

## 七、把版本变化与外部要求分清

### 18．“主 IG 增加五个结构”与“五个全新域”含义不同

[PB_药物基因组生物标志物标识](SDTM-IG教学/09_研究参考/PB_药物基因组生物标志物标识.md) 31、[03_域的分类与数据集结构](SDTM-IG教学/01_基础/03_域的分类与数据集结构.md) 176、[10_版本差异_v3.3与v3.4](SDTM-IG教学/01_基础/10_版本差异_v3.3与v3.4.md) 289、327。[CDISC 发布说明](https://www.cdisc.org/standards/foundational/sdtmig/sdtmig-v3-4)和附录 E 第 456、459 页支持以下写法。

- GF、CP 是新域。BE、BS、RELSPEC 从 SDTMIG-PGx 移入主 IG，其中 RELSPEC 是关系结构。
- GF 接替旧 PF。PB 对应的 §9.3 已删除，不存在统一的 PB → OI 或 PB → 一组新域的映射。按数据本身重新判断基因组发现、样本事件、样本结果和样本关系。
- §9.2 第 442 页 OI 和 NHOID 用于非宿主生物身份。人类受试者的生物标志物身份不能因为 PB 退役就改填 NHOID。

### 19．版本组合正确，强制条件要说明出处

[10_版本差异_v3.3与v3.4](SDTM-IG教学/01_基础/10_版本差异_v3.3与v3.4.md) 66–67、399 和 [TS](SDTM-IG教学/03_试验设计域/TS_试验汇总.md) 280、300。SDTMIG 3.4 搭配 SDTM 2.0 正确。若使用 TS 版本参数，示例可写 SDTIGVER=3.4、SDTMVER=2.0。**具体何种情形必须提交哪些参数要查接收方要求**，依据 §7.4.2 第 418 页假设 2。不要把参数存在、值怎么填和是否所有试验必填合并成一条规则。[TS](SDTM-IG教学/03_试验设计域/TS_试验汇总.md) 第 126 行对术语表自身包含 UNKNOWN 等取值时优先使用 TSVAL 的说明可保留，见第 419 页假设 11。

[PC](SDTM-IG教学/06_发现类域/PC_药代动力学浓度.md) 337、349、369 对 BLQ 和 PCCALCN 的说明也须标明适用范围。[FDA 技术指南相关段落](https://www.fda.gov/media/153632/download#page=39)位于 SEND。不能据此给人用 PC 设定一律提交 PCCALCN 的答案。学习重点是保留实验室原始报告，区分限定结果和分析插补，参照 §4.5.1 第 51–52 页。

### 20．术语速查表应标出版本

| 教材位置 | 建议保留的结论 |
|---|---|
| [IS](SDTM-IG教学/06_发现类域/IS_免疫原性样本评估.md) 189、420、463 及 [IS_CodeLists](SDTM-IG教学/11_Spec模板库/IS_CodeLists_IG34.csv) 10–12 | 2021 年 IG 第 232 页假设 8 列出 SCREEN、CONFIRM、QUANTIFY。两版参考 CT 的 C181170 还有 OVERALL SUBJECT STATUS。不可据此扩大每种试验的允许值，也不能说封闭表永远只有三项 |
| [TU_TR_RS_CodeLists](SDTM-IG教学/11_Spec模板库/TU_TR_RS_CodeLists_IG34.csv) 74、[CT_肿瘤与疗效_TU_TR_RS](SDTM-IG教学/10_受控术语库/CT_肿瘤与疗效_TU_TR_RS.md) 170 | PDIND 在 2026-09-25 版对应 Progressive Disease Indicator，教程写作 Disease Progression Indicator。2024-09-27 版未命中该码 |
| [DM_CodeLists](SDTM-IG教学/11_Spec模板库/DM_CodeLists_IG34.csv) 16–28、[AE_DS_CodeLists](SDTM-IG教学/11_Spec模板库/AE_DS_CodeLists_IG34.csv) 61 | 对照快照中整张表未解析与某一词未命中须分开。C74457、C66790 在新快照未解析，IG 第 63 页仍明确写有 RACE、ETHNIC。OTHER 在 C66727 的两次核对结果不同，不能脱离版本定性 |

## 八、复核依据和使用边界

1. **覆盖范围**　盘点教学目录 86 份 Markdown 和 74 份 CSV。对基础篇、域教程、术语说明、复习题和模板备注作跨文件检索及重点复读。63 份变量表、1 份总表做结构化比对，10 份术语表沿用[上轮逐条结果](SDTMIG_v3.4_交叉复核附件/01_代码表逐行核对.csv)。历史域、模型专属结构和其他 IG 的介绍不计入 63 份主 IG 规范表。
2. **可追溯性**　[教材变量核对明细](SDTMIG_v3.4_教材变量核对明细.csv)每个模板变量一行。标准项按域名和变量名匹配，SUPP 对应 SUPPQUAL。1,873 项由 PDF 表格提取定位，另 44 项由对应页文本定位。对跨行、换行和标点差异作归一化，表格抽取错位处回查原文。以 [CRAN cdiscdata 0.2.0](https://cran.r-project.org/web/packages/cdiscdata/cdiscdata.pdf) 的版本化元数据辅助核对顺序、模型根变量和历史版本。冲突以规范、适用域假设及 [CDISC 正式勘误](https://www.cdisc.org/standards/foundational/sdtmig/sdtmig-v3-4)为准。
3. **如何读附件**　先筛“需关注”，再按域查看源行。追加项没有 IG 规范表页，未匹配到单独变量行的教程位置留空。模板建议长度、来源、注释和自定义列号都不是 CDISC 对所有研究的固定要求。“基础字段一致”仅指对应元数据。排序建议是模型交叉核对结果，不是额外官方勘误。
4. **术语边界**　2024-09-27 按参考库历史有效期重建，2026-09-25 为本次对照使用的 [NCI EVS SDTM ODM](https://evs.nci.nih.gov/ftp1/CDISC/SDTM/SDTM%20Terminology.odm.xml) 快照，网址可能更新。未指定工程统一锁定的 CT 版本，故不把版本差异直接判为 IG 错误。标准变量中有 570 项带代码表编号。新快照未解析的 RACE、ETHNIC、LBSTRESC、MSRESCAT 已回查原版第 63、243、253 页的词表名称。
5. **结论边界**　正文与练习采用有针对性的核查，未逐句认证所有翻译、每个示例值和全部术语适用性，未运行 SAS、P21 或模拟监管提交。尚不能据此声称全工程零错误。

**建议修订顺序**　先统一第 1–4 条及其练习答案，再修第 5–8 条的模板和变量总论，最后给第 9–20 条补上例外、证据和版本标签。验收时用同一问题分别查总论、专章、练习答案和 CSV 备注，确认四处给出同一个结论。
