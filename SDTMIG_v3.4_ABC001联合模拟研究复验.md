# ABC-001 联合模拟研究与复验

主研究的 SDTM 报告共有 **7 条 Warning，0 Reject，0 Error**。Define-XML 独立报告为 **0 Reject，0 Error，0 Warning**。本次用模拟方案、同一受试者主表和共同时间线重建两批示例。原两批送验文件及工作簿保留原样。

| 检查 | 结果 | 复核依据 |
|---|---|---|
| 两批历史 SDTM | 82 + 53 条 Warning | 原始报告逐条定位到 Details 行号 |
| 联合 SDTM | 72 个 XPT，442 行，1,021 个变量列 | [P21 报告](SDTMIG_v3.4_交叉复核附件/ABC001_联合模拟研究/SDTM.xlsx) · [数据集清单](SDTMIG_v3.4_交叉复核附件/ABC001_联合模拟研究/数据集清单.csv) |
| Define-XML 2.1 | XSD 通过，P21 无提示 | [元数据](SDTMIG_v3.4_交叉复核附件/ABC001_联合模拟研究/ABC001/define.xml) · [校验报告](SDTMIG_v3.4_交叉复核附件/ABC001_联合模拟研究/DEFINE.xlsx) |
| 模拟注释 CRF | 20 页，90 个采集字段引用 | [acrf.pdf](SDTMIG_v3.4_交叉复核附件/ABC001_联合模拟研究/ABC001/acrf.pdf) |
| 主研究 SAS | SYSCC=0，83 项断言通过 | [程序](SDTMIG_v3.4_交叉复核附件/ABC001_联合模拟研究/sim.sas) · [日志](SDTMIG_v3.4_交叉复核附件/ABC001_联合模拟研究/sim.log) |
| 全部讲义回归 | 66 份讲义，69 段 SAS，218 项断言通过 | [检查清单](SDTMIG_v3.4_交叉复核附件/ABC001_联合模拟研究/验证记录/讲义SAS复验.csv) · [程序及日志](SDTMIG_v3.4_交叉复核附件/ABC001_联合模拟研究/验证记录/讲义SAS回归.zip) |
| 计划外用药测试 | 443 行，0 Reject，0 Error，22 条 Warning | [独立报告](SDTMIG_v3.4_交叉复核附件/ABC001_联合模拟研究/计划外用药测试/SDTM.xlsx) · [单独程序](SDTMIG_v3.4_交叉复核附件/ABC001_联合模拟研究/计划外用药测试/sim.sas) |

## 原报告对照

[原 135 条逐行对照](SDTMIG_v3.4_交叉复核附件/ABC001_联合模拟研究/原135条Warning逐条对照.csv) 保留原报告名、行号、域、规则、值和处理说明。按域、规则和提示值匹配，原记录中 128 条未再出现，其余 7 条匹配到当前 6 条。两批都曾报告 DM.ACTARMUD 全空，合并后只计一次。新增 MI 的 SD0029，合计 7 条。主报告比原两批合计少 128 条，约下降 94.8%。

本次更换了独立教学输入，部分告警减少源于样本和场景变化。例如本次标题和备注均短于 200 字节，NV 改用协议规定的 Tremor 观察，BS 使用实验室提供的 ug/L。原长文本与术语扩展示例仍保留。不能用本次结果推断在原数据上修复了 128 个代码缺陷。

## 模拟方案与数据口径

ABC-001 是为学习 SDTM 设计的虚构试验。所有人物、访视、病史、结局和测量值均为合成数据。药名和代码仅用于演示跨域映射，不能用于临床决策、真实注册或监管递交。

- **设计**　单中心，双盲、平行、安慰剂对照的 II 期模拟研究。成人肺癌，年龄 18–75 岁。主要目的为演示至第 29 天治疗期间新发事件的安全性汇总。次要目的为演示目标病灶直径变化。微型数据不能推断疗效或安全性。
- **人群**　6 人签署知情同意，4 人随机入组。001、003 分至 Drug A，002、004 分至 Placebo。007、008 为成年双胞胎，与 001 的亲属关系见 RELSUB。二人筛选失败，IE 引用 TI 的 INCL01，保留空参考日期和空研究日。
- **时间**　2024-02-20 开始筛选，2024-02-29 为首次给药日。第 1 至 14 天给药，每人各有 14 对 EC 和 EX。第 15 天开始随访，第 29 天为 2024-03-28。001 于第 16 天因模拟疾病进展死亡，由 DD、DS、DM 和 SS 记录，后续不再生成第 29 天访视。其余三人完成随访。疾病进展按模拟方案记录为研究结局。所有时刻使用同一当地时钟。
- **访视和终点**　TV 包含筛选、第 1、8、15、29 天，SV 采用实际出席记录。TD 中 ANCH1DT 指向预期的首次给药日期锚点。本包只交付 SDTM。TU 和 TR 使用同一病灶链接号，RS 使用相应评估日。TM 和 SM 的糖尿病相关记录用于演示合并病史和低血糖里程碑。
- **试验汇总**　[ts.csv](SDTMIG_v3.4_交叉复核附件/ABC001_联合模拟研究/数据预览/ts.csv) 共 50 行。PLANSUB 和 ACTSUB 均为 4，NARMS 为 2。SSTDTC 为 2024-02-20，SENDTC 和 DCUTDTC 均为 2024-03-28，截止说明与日期共用 CUT1。LENGTH 为随机后 28 天，SDTIGVER 为 3.4，SDTMVER 为 2.0。没有真实注册，REGID 使用不适用原因 NA。
- **药物与编码**　Drug A 为教学用别名，TRT 中的示例成分为 GEFITINIB。组别、发药和药代数据使用 Drug A 或 DRUG A。INDIC 和 TDIGRP 使用同一疾病概念，词典版本为模拟方案中指定的版本，受本机许可环境限制。
- **关联和结果**　头痛记录经 AESEQ 关联 SUPPAE 的 AETRTEM。按首次给药至参与结束的模拟窗口核对新发事件。19 行 LB 与 LC 逐行对应，葡萄糖换算后核对字符、数值、单位和上下限。P1 由 001 和 003 等份构成，POOLDEF 保留成员。两人 2 小时结果分别为 5 和 3，等份池为 4。个体 PP 采用 0–4 小时内可定量值的最大值，排除池样本。PC 和 PP 通过 RELREC 按主体和序号关联。
- **覆盖范围**　每个域均保留教学用途，专项、可选或外部实验室数据采用选择性采集，未假定每位受试者进行了所有检查。主研究中 DM、TS、PC 各合并一次，保留 4 个 QS 分表，新增 LC 和 SUPPAE，文件数为 58 + 15 − 3 + 2 = 72。

## 剩余 7 条的判定

[逐条说明](SDTMIG_v3.4_交叉复核附件/ABC001_联合模拟研究/当前Warning说明.csv) 与 SDTM 报告的 Details 页对应。

| 行 | 域与规则 | 处理 |
|---|---|---|
| 2 | BE SD1083 | BE 的 BEDTC 记录样本采集时间，按规范保留 BESTDY 和 BEENDY。未把 BESTDY 复制到未列入本章规范表的 BEDY。 |
| 3 | DM SD1149 | 主研究所有已用药者均按计划给药，ACTARMUD 为预期空列。另有计划外用药测试可验证实际描述。 |
| 4 | MI SD0029 | H-score 分量用百分比，派生总分 190 无单位。不能把百分号填给总分。 |
| 5 | MI SD1075 | 沿用 MI 示例中派生总分的 MIDRVFL 标志。项目需按接收方要求确定是否采用。 |
| 6 | PC SD0002 | 混合样本由 P1 标识，不归到任一受试者。POOLDEF 覆盖 001 和 003。 |
| 7 | PC SD1076 | PC 同时提交个体和池样本。保留 POOLID 标识池并关联成员。 |
| 8 | PP SD1282 | 明确记录 DAY 1 DOSE 和 0–4 小时计算区间。CMAX 没有单个计划采样时点，保障与 PC 的关联。 |

## 单独的计划外用药测试

在独立副本中把 004 的第 8–14 天设成实际给药偏离，联动 DM、SE、DV、EC、EX，保留计划臂和真实暴露。该情景用于检查 ARMNRS、ACTARMUD、SEUPDES 和跨域规则。ACTARMUD 全空提示消失，新增 SD1366、SD2237 各 1 条和 SD1340 共 14 条。加上其他 6 条共 22 条。未将这些记录混入主研究，也未通过清除给药事实或屏蔽规则降低告警。

## 验证范围和重放

使用 SAS 9.4 TS1M6、Pinnacle 21 客户端 1.0.9、FDA 2508.1、SDTM-IG 3.4、Define-XML 2.1 和 SDTM CT 2026-03-27。主 SDTM、Define 和计划外用药三个进程分别返回 3、5、3，均生成报告且日志包含 `Validation: Process completed.`。按工作簿 Details 和 Dataset Summary 统计。SDTM 日志提示未注册 DD0101，另行检查了 XSD、文件引用、页码、列、数据类型、标签、空列声明和键。SAS 日志有本机 SASHELP 搜索路径提示，讲义回归还包含预设的边界输入提示。日志已去除授权单位信息。

**本机 P21 未配置 MedDRA 和 SNOMED**，不能据此确认全词典编码质量。Define 记录了模拟使用的版本。AE 采用公开的单条 Headache 层级示例，不代表执行了 MedDRA 全词典编码。CRF 是按本例采集字段绘制的空白注释表，实验室直传和派生字段另以元数据记录。


在 Windows 解压后运行 `python run135.py`。程序在新临时目录调用 SAS，从内嵌模拟输入生成 XPT，用 [qc135.py](SDTMIG_v3.4_交叉复核附件/ABC001_联合模拟研究/qc135.py) 检查一致性，再调用 P21。可使用 `--sas-only` 仅运行 SAS 和一致性检查。脚本默认使用本机安装路径，其他机器可通过 `--sas`、`--components`、`--configs` 指定路径。主研究和计划外用药目录均已独立重放，并核对 XPT 读取值与原送验数据一致。脚本复用本次已验证的固定元数据，变更数据后需要重新生成相应元数据，不能直接沿用。

## 术语与资料出处

- LC 结构和常规单位参照 [FDA Study Data Technical Conformance Guide 的 LB 与 LC 小节](https://www.fda.gov/media/153632/download#page=26)。
- AE 使用 [Vault CDMS API Guide 第 187 页的公开示例](https://developer-cdms.veevavault.com/sample-files/Vault_CDMS_API_Guide_23R3_DEC_2023.pdf#page=187)。肺癌标识参考 [NCBI MedGen](https://www.ncbi.nlm.nih.gov/medgen/66885)。
- UNII 按 [FDA GSRS 2026-08-04 发布档](https://precision.fda.gov/uniisearch/archive/)核实，另见 [DailyMed](https://dailymed.nlm.nih.gov/dailymed/fda/fdaDrugXsl.cfm?setid=1a3c0ce7-06a1-4e04-9106-14ddb2a866a5)。药理类别来自 [NLM RxClass 的 FDASPL 查询](https://rxnav.nlm.nih.gov/REST/rxclass/class/byDrugName.json?drugName=gefitinib&relaSource=FDASPL)，[版本查询](https://rxnav.nlm.nih.gov/REST/rxclass/version/MEDRT.json)对应本次取得的 2026-11-02。实际查询结果摘录保存在验证记录目录。

## 教学修订

本轮直接修改 9 份讲义。TS 代码和术语表区分日期格式、词典名、版本与受控值，补齐 ACTIVE 对应编码，修正登记号格式和入组日期口径。AE、DM、LB、MI、PC、QS 和第 09 章补充了联合校验的判定依据。详细修改见 [修订差异](SDTMIG_v3.4_交叉复核附件/ABC001_联合模拟研究/验证记录/教学修订.diff)。

[09_DefineXML与Pinnacle21](SDTM-IG教学/01_基础/09_DefineXML与Pinnacle21.md)、[DM_人口学](SDTM-IG教学/02_特殊用途域/DM_人口学.md)、[TS_试验汇总](SDTM-IG教学/03_试验设计域/TS_试验汇总.md)、[AE_不良事件](SDTM-IG教学/05_事件类域/AE_不良事件.md)、[LB_实验室检查](SDTM-IG教学/06_发现类域/LB_实验室检查.md)、[MI_显微镜发现](SDTM-IG教学/06_发现类域/MI_显微镜发现.md)、[PC_药代动力学浓度](SDTM-IG教学/06_发现类域/PC_药代动力学浓度.md)、[QS_问卷](SDTM-IG教学/06_发现类域/QS_问卷.md)、[CT_TS_试验汇总参数](SDTM-IG教学/10_受控术语库/CT_TS_试验汇总参数.md)

[完整复验包](SDTMIG_v3.4_交叉复核附件/ABC001_联合模拟研究_完整包.zip)
