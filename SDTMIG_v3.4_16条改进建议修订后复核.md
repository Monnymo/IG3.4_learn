# SDTMIG v3.4 剩余 16 条改进建议复核

本轮按[逐项复核表](SDTMIG_v3.4_全量审阅问题逐项复核.md)中的 8 条 P2、8 条 P3 逐项评估。16 条均有助于减少误读或保留核查证据，全部采纳，改动 11 篇 Markdown 和 5 份 CSV。保留前次报告和 4 条不成立项的处理结论。旧报告行号基于当时的文件，以下链接按本次修订后的位置生成。

## 逐项决定

| 编号 | 建议 | 采纳理由与复核结果 | 修订位置 |
|---|---|---|---|
| P2-05 | CO 中的 SUPP 说明 | 把 CO 的域级评论与 SUPP 说明分开。示例明确 `CO.RDOMAIN` 使用被评论域的两字符代码。 | [08_关系结构总览_SUPP_RELREC_POOLDEF L216](SDTM-IG教学/01_基础/08_关系结构总览_SUPP_RELREC_POOLDEF.md#L216) |
| P2-27 | CE 冲突告警 | 清理前检查发生、未做、未做原因与事件详情。冲突行保留原值并写入 `work.ce_review`，解决后重跑。 | [CE_临床事件 L312](SDTM-IG教学/05_事件类域/CE_临床事件.md#L312) |
| P2-59 | SUPP 去重告警 | 生成全部记录后检查六列键。保留 `_all` 与 `_dup`，重键时中止，不用去重结果覆盖输出。 | [SUPP_补充限定 L323](SDTM-IG教学/08_关系与补充结构/SUPP_补充限定.md#L323) |
| P2-69 | CE 行序 | 仅调整追加区。17.1 CESER 排在 17.2 CECONTRT 之前。 | [CE_Variables_IG34 L36](SDTM-IG教学/11_Spec模板库/CE_Variables_IG34.csv#L36) |
| P2-70 | EC 行序 | 仅调整追加区。32.1、32.2 排在 33.1 至 33.3 之前。 | [EC_Variables_IG34 L47](SDTM-IG教学/11_Spec模板库/EC_Variables_IG34.csv#L47) |
| P2-71 | ML 行序 | 仅调整追加区。17.2 MLDOSTOT 排在 17.3 MLDOSRGM 之前。 | [ML_Variables_IG34 L41](SDTM-IG教学/11_Spec模板库/ML_Variables_IG34.csv#L41) |
| P2-72 | PC 行序 | 仅调整 Optional 区。依次为 13.1 PCLLOD、21.1 PCSPCUFL、22.1 PCLOBXFL。 | [PC_Variables_IG34 L43](SDTM-IG教学/11_Spec模板库/PC_Variables_IG34.csv#L43) |
| P2-73 | PR 行序 | 仅调整追加区。14.1 PRREASOC 排在 14.2 PRSTAT 与 14.3 PRREASND 之前。 | [PR_Variables_IG34 L47](SDTM-IG教学/11_Spec模板库/PR_Variables_IG34.csv#L47) |
| P3-01 | PP 索引备注 | 说明 26 个标准变量和 3 个允许追加的访视变量。逐一比对 PP 变量表。 | [00_SDTM教程总索引 L295](SDTM-IG教学/00_SDTM教程总索引.md#L295) |
| P3-04 | DM 年龄防护 | 仅在派生分支计算周岁。出生晚于参考日时告警、年龄与单位留空，排除四个日期临时列。 | [DM_人口学 L569](SDTM-IG教学/02_特殊用途域/DM_人口学.md#L569) |
| P3-05 | CNTMODE 快照 | 限定 2026-09-25 版的 9 个预置值。核对讲义、索引、CSV 和 C171445，保留可扩展说明。 | [SV_受试者访视 L141](SDTM-IG教学/02_特殊用途域/SV_受试者访视.md#L141) |
| P3-06 | TD 双重日志 | 负偏移只输出一次专门诊断，然后继续检查其他间隔。说明写日志与阻断运行的区别。 | [TD_试验疾病评估 L247](SDTM-IG教学/03_试验设计域/TD_试验疾病评估.md#L247) |
| P3-09 | SU 勘误摘要 | 导语、清单、规则说明与自测题统一按勘误处理。SUDOSFRQ、SUROUTE 均为 Record Qualifier，与变量模板一致。 | [SU_物质使用 L32](SDTM-IG教学/04_干预类域/SU_物质使用.md#L32) |
| P3-15 | DA 数值置空 | 非纯数值分支清空 DASTRESN，保留字符原文及有效的零。 | [DA_药物计数 L285](SDTM-IG教学/06_发现类域/DA_药物计数.md#L285) |
| P3-32 | DM 示例页码 | 扩充为第 70–78 页。对照本地原文，例 4 从第 70 页起，例 6 从第 74 页起。 | [CT_DM_国家与细分种族民族 L174](SDTM-IG教学/10_受控术语库/CT_DM_国家与细分种族民族.md#L174) |
| P3-34 | EGSTRESC 表头 | 为 11 条心电结果补配套 CSV 的 Decode。明确区分教学简释、NCI 首选名称和提交值。 | [CT_VS_EG_PE_体征心电体格 L210](SDTM-IG教学/10_受控术语库/CT_VS_EG_PE_体征心电体格.md#L210) |

五份 CSV 都保留原有 Standard 区。逐行比对确认字段内容、Order 数值、变量属性、表头及行数没有变化。需要生成最终变量顺序时，先按项目选取允许的变量，再按 Order 的数值排序。全目录另查 86 篇 Markdown 的围栏、表格列数和本地引用，以及 74 份 CSV 的 BOM 和字段数。

## SAS 9.4 实测

从修订后的五篇讲义直接提取 SAS 代码块，配以合成输入。常规与边界案例合并批次的 8 项断言全部通过，结束时 `SYSCC=0`。TD 负偏移和 SUPP 重键在两个独立批次中故意触发错误诊断。仅测试本轮涉及的代码。

| 代码 | 输入与实测结果 |
|---|---|
| CE | 8 行中 4 行进入正常表，4 行转入复核表并告警。核查了冲突行的原始日期、严重程度和等级。 |
| DM | 6 行覆盖生日前一天、出生与参考日同日、日期倒置、部分日期、非法日期和闰日。仅倒置产生 DM_AGE 告警，年龄与单位按预期留空。四个临时日期变量均未输出。 |
| DA | 5 行覆盖 0、20、`<2`、空值与未做。输入均预置旧数值 123，后三行的 DASTRESN 均为空。 |
| TD | 3 个正常窗口均通过。另测负值 `-P1D`，仅触发一次 TD_NEG。另一行 `P1M2D` 单独触发 TD_FORMAT，表示超出简化解析器范围。负值批次写了 ERROR，返回的 SYSCC 仍为 0。 |
| SUPP | 数值键 1 和字符键 001A 均正确保留。另输入两行同键不同值，检出 1 条重复，输出 SUPP_DUP 后按设计中止。 |

SAS 启动时提示 SASHELP 中有路径不存在，系统已将其从本次连接中移除。上述测试均完成。XPT 回读后与导出前的选定数据比较，五域仅字符长度属性存在预期差异，未发现观测值差异。

## Pinnacle 21 实测

本机 Pinnacle 21 Community 4.2.0，CLI 1.0.9，选用本机 FDA 2508.1、SDTM-IG 3.4 与 SDTM CT 2026-03-27。测试数据为 DM、CE、DA、SUPPCE 各 1 行和 TD 3 行。测试脚本按模板选列和添加标签。未使用真实项目数据。

| 批次 | Reject | Error | Warning | 对照结论 |
|---|---:|---:|---:|---|
| 初始五域样本 | 2 | 0 | 53 | 包括 39 条 SD1082 列宽提示与 2 条 SD1077 缺 EPOCH 提示。 |
| 故意重复 SUPPCE | 2 | 0 | 54 | 在测试脚本中仅增加同一父记录、同一 QNAM、不同 QVAL 的第二行，新增且仅新增 SD0086。 |
| [五域复验报告](SDTMIG_v3.4_交叉复核附件/P21_五域合成样本_复验.xlsx) | 2 | 0 | 12 | 为测试样本提供有依据的 EPOCH，按实际值确定 XPT 列宽。未再出现 SD1082、SD1077 或 SD0086。 |

**复验尚有 2 条 Reject 和 12 条 Warning。** 该合成样本只用于验证教学片段，未形成完整申报包。

- DD0101 与 SD1115 各 1 条 Reject，分别因为测试包缺少 define.xml 和 TS。
- 8 条全局 Warning 对应未提供的 AE、LB、VS、EX、DS、SE、TA、TE。
- 4 条 SD1149 对应单例 DM 的 ACTARMUD、ARMNRS、DTHDTC、DTHFL 全空。样本按计划分组且没有死亡信息，没有为消除提示而补值。
- 验证器报告 MedDRA、SNOMED 未配置，相关字典校验不在本次结果内。P21 不直接校验教学 Markdown、CSV 物理行序或 SAS 源代码。

## 对照依据

- [本地 SDTMIG v3.4 Final](SDTMIG_v3.4.pdf) 与 [CDISC 官方勘误](https://www.cdisc.org/standards/foundational/sdtmig/sdtmig-v3-4) 用于复核示例位置与角色。
- [NCI EVS SDTM 术语](https://evs.nci.nih.gov/ftp1/CDISC/SDTM/SDTM%20Terminology.odm.xml) 采用上轮保留的 `CDISC_CT.SDTM.2026-09-25` 快照，核对 CNTMODE 和 EGSTRESC。与本机 P21 使用的版本分别记录，实际研究应使用项目锁定版本。
