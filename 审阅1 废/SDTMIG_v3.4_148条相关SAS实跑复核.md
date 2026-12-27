# SDTMIG v3.4 上轮 148 条修订涉及的 SAS 实跑复核

从[上轮 148 个编号及文件定位](SDTMIG_v3.4_修订后复核.md)重新提取 81 个文件，其中 73 篇 Markdown、8 个 CSV。57 篇含 SAS，共 60 个代码块。按篇合并同一讲义内的依赖，全部在本机 SAS 9.4 TS1M6 UTF-8 批处理执行。**57 组返回码和 SYSCC 均为 0，123 项结果断言全部通过。** 本轮直接修订 21 篇讲义和 1 张变量表。

**Pinnacle 21 仍有未通过项。** 58 个 XPT 的 86 条合成记录全部处理，最终为 2 条 Reject、0 条 Error、143 条 Warning、0 条 Notice。两条 Reject 为缺少 define.xml（DD0101）和 TS 缺少研究开始日期 SSTDTC（SD2232）。TS 示例只拆分长标题，未提供完整研究摘要。未为消除告警编造申报文件或参数。

- [Pinnacle 21 最终原始报告](SDTMIG_v3.4_交叉复核附件/P21_148条相关SAS_58个XPT复验.xlsx) 的 Details 列出每条发现，Dataset Summary 可查看域和记录数。
- [实跑证据与复跑程序](SDTMIG_v3.4_交叉复核附件/SAS_148条相关示例_实跑证据.zip) 包含合成输入、断言、修订差异、SAS 日志及结果、导出代码、58 个 XPT 和 P21 日志。解压后按 README.md 操作。已从压缩包独立复跑 SAS 和 XPT 导出。

## 修订与复测

| 文件 | 复现和修改 | 复测依据 |
|---|---|---|
| 06、IE | 修复宏条件分支吞掉赋值分号的问题。IE 在 PROC SQL 联表后调用 DATA 步研究日宏，移除不支持的输入修饰符写法。 | 闰日、非法日期、缺少月份、多次调用、小数秒、时区、日期区间及 IE 与 TI 的版本关联。 |
| MI | 分开 H-Score 汇总结果名与来源列，显式引用输入表，避免 PROC SQL 将聚合识别成嵌套。 | 四档完整时为 190，少一项数值的组未生成总分。 |
| MB、MS、NV、OE、RE、FA | 补齐 DATA 步、输入输出、变量长度或中间表。实现 MSSEQ、OE 与 RE 的暴露前末次结果标记、SUPPOE 方位拆分。 | MB 定性分级、MS 定量药敏、NV 定性结果、双侧眼别、两条 SUPPOE、RE 分组标志及 FA 单位换算和编号。 |
| RE | P21 第二轮发现 SD1369。把百分比项目误带的原预计值保存在 RE_REVIEW，清空正式行的原预计值和标准预计值。 | FEV1 预计值 3 保留。FEV1PP 的三项预计值均空，冲突行可回查。最终 SD1369 为 0。 |
| SC、TR | 日期长度由 20 增至 40，避免时区截在加号。 | 完整保留 `2024-02-29T08:15:00+08:00`。 |
| GF、IS、RS、TR、TU | 删去覆盖源 STUDYID 的固定赋值，明确源表要求。 | 用两个不同编号逐组检查。 |
| EC | 缺少给药证据、负剂量或回答与剂量冲突时转入 EC_REVIEW。日期缺失时不输出句点。 | 五条输入中两条进入 EC，三条进入待核表，另查零剂量和缺日期。 |
| OI、OI 变量表、MS | 保留 IG 原例，实作按目标 CT 配对 SPECIES、GENOTYPE、SUBTYPE。 | 对照本机 2026-03-27 和 2026-09-25 版 OIPRMCD。OI 的 CT2002、CT2003 消除。 |
| CP、BS、FT、NV、HO | CP 识别 fraction of 1；BS 标准浓度用 ug/L，原单位保留并解释。FT 区分历史量表与已核对的 T25FW 计时项。NV 补充 CT 差异。HO 按 Define-XML 2.1 对采集来源使用 Collected。 | CP 0.258 换为 25.8%，BS 小于 2 ng/uL 换为小于 2000 ug/L，数值结果留空。核对 FT 配对与 SUPPHO 来源。 |

## 判读边界

以讲义中的完整 SAS 围栏为准。原编号中有 118 个直接链接到至少一篇含 SAS 的讲义，其他编号的定位涉及文字或表格。编号与程序及断言不是一一对应关系。初轮直接运行含依赖输入的示例，区分独立程序、需要接入 DATA 步的片段和宏。最终重新提取源代码逐块比对。对 160 个教学文件检查编码、围栏、表格列数、本地引用及 CSV 结构，并比对本轮修改前快照。

用合成源表、WORK 逻辑库和讲义依赖宏运行。各组单独建库，未使用实际受试者资料。检查设计覆盖每个代码块，未穷举所有分支。SAS 日志中保留 SASHELP 部分连接库不存在的环境警告、部分可选字段未初始化提示，以及日期、事件冲突等负例的主动告警。最终未见 SAS ERROR、断言失败、长度截断或隐式转换提示。

P21 使用本机 Community 命令行客户端 1.0.9、FDA 2508.1、SDTM-IG 3.4 和 CT 2026-03-27。进程完成并输出报告，返回码 1。工具提示 MedDRA 和 SNOMED 未配置，相关编码质量检查未执行。不能据此判断完整研究满足提交要求。

P21 读取 SAS 导出的数据。06 和 07 是工具宏，不单独生成提交域。其余 55 组提供样本，另有 SUPPCM、SUPPHO、SUPPOE。取代表行送检，负例和待核表保留在 SAS 测试中。依据当前变量表选择列、排序、补标签并设置输出长度。保留 CO 与 TS 全部续列。为 AE、EG、IS、MI、OE 共补 18 个示例未提供的空列，不补造数值。EX 检查区间分组后的示例行，MI 总分与标志分步验证。逐表筛选条件与空列见包内 export.json。

## P21 剩余 143 条警告

| 类别 | 条数 | 本次判读 |
|---|---:|---|
| 预期列、EPOCH 及研究日 | 64 | SD1149、SD1077、SD1083、SD1087、SD1091。涉及全空预期列、缺 EPOCH 或配套研究日。需结合实际方案、参考日期和上游数据补全。 |
| 其他 TS 参数 | 36 | 仅测试 TITLE 的长文本续列，其他试验参数没有对应输入。另有前述 SSTDTC 拒收。 |
| 跨示例关联 | 22 | OI、RELSUB 使用自身示例研究编号，RELSUB 的受试者不在独立 DM 样本内。其余包括死亡信息、访视和研究结束时间不一致。保留原样，未改写编号来强行匹配。 |
| 配套记录及其他 | 11 | 缺 TA、TE、SUPPAE、LC 或相关记录，另有 AE 编码、知情同意、处置、EG 暴露前标志、HO 起点及 PP 时间点参考等提示。 |
| 续列与派生标志 | 7 | CO 两个及 TS 四个续列触发 SD1076，MI 的 MIDRVFL 触发 SD1075。保留教学目的，项目需说明续列和派生标志的取舍。 |
| 术语扩展 | 3 | CT2002 涉及 BS 原单位 ng/uL 以及 NV 的 INTP 与 Interpretation。已在讲义标注，实际采用前需核对目标 CT 和扩展依据。 |

## 逐篇运行索引

每行的断言均已通过。表中 `修` 指本轮改动。链接定位到最终讲义的 SAS 围栏。P21 栏为送检数据集，告警详见上方报告。配套的 [OI 变量表](SDTM-IG教学/11_Spec模板库/OI_Variables_IG34.csv) 也已同步。

| 讲义 | 原编号（按文件关联） | 断言数 | SAS 检查输出 | P21 数据集 |
|---|---|---:|---|---|
| [06 L492](SDTM-IG教学/01_基础/06_日期时间与ISO8601.md#L492)、[06 L617](SDTM-IG教学/01_基础/06_日期时间与ISO8601.md#L617)、[06 L645](SDTM-IG教学/01_基础/06_日期时间与ISO8601.md#L645)、[06 L703](SDTM-IG教学/01_基础/06_日期时间与ISO8601.md#L703) 修 | P0-11、P2-03、P2-04 | 9 | example、date_edge | 工具宏 |
| [07 L276](SDTM-IG教学/01_基础/07_受控术语与编码.md#L276) | P3-03 | 1 | _ct_issue | 工具宏 |
| [CO L270](SDTM-IG教学/02_特殊用途域/CO_评论.md#L270) | P2-07 | 1 | co_split | CO |
| [DM L557](SDTM-IG教学/02_特殊用途域/DM_人口学.md#L557) | P2-08、P2-09、P2-10 | 5 | dm_derived | DM |
| [SE L305](SDTM-IG教学/02_特殊用途域/SE_受试者元素.md#L305) | P0-03、P2-11 | 1 | se_final | SE |
| [SM L239](SDTM-IG教学/02_特殊用途域/SM_受试者疾病里程碑.md#L239) | P2-12、P2-13 | 3 | sm_final | SM |
| [SV L297](SDTM-IG教学/02_特殊用途域/SV_受试者访视.md#L297) | P0-04、P2-14、P2-15 | 1 | sv_final | SV |
| [TI L209](SDTM-IG教学/03_试验设计域/TI_入排标准.md#L209) | P1-03 | 2 | sdtm.ti | TI |
| [TM L227](SDTM-IG教学/03_试验设计域/TM_试验疾病里程碑.md#L227) | P2-16、P3-07 | 1 | sdtm.tm | TM |
| [TS L229](SDTM-IG教学/03_试验设计域/TS_试验汇总.md#L229) | P2-17 | 1 | ts_split | TS |
| [AG L316](SDTM-IG教学/04_干预类域/AG_操作剂.md#L316) | P0-05、P2-18、P2-20、P3-08 | 2 | ag、dm_rfc_dates | AG |
| [CM L318](SDTM-IG教学/04_干预类域/CM_合并用药.md#L318) | P1-04、P2-19、P2-20、P3-08 | 2 | cm、supp_decod | CM、SUPPCM |
| [EC L285](SDTM-IG教学/04_干预类域/EC_按收集方式记录的暴露.md#L285) 修 | P0-06、P1-04、P2-20、P2-21 | 3 | ec、ec_review | EC |
| [EX L231](SDTM-IG教学/04_干预类域/EX_暴露.md#L231) | P0-07、P1-04、P2-20、P2-22 | 3 | ec_grouped、interval_review | EX |
| [ML L300](SDTM-IG教学/04_干预类域/ML_餐食.md#L300) | P1-05、P2-20 | 1 | ml | ML |
| [PR L301](SDTM-IG教学/04_干预类域/PR_操作与程序.md#L301) | P2-20、P3-08 | 1 | pr | PR |
| [SU L244](SDTM-IG教学/04_干预类域/SU_物质使用.md#L244) | P2-20、P2-23、P3-08 | 3 | su | SU |
| [AE L334](SDTM-IG教学/05_事件类域/AE_不良事件.md#L334) | P1-06、P2-24、P2-25、P2-26、P3-10、P3-11 | 1 | ae_qc | AE |
| [BE L320](SDTM-IG教学/05_事件类域/BE_生物样本事件.md#L320) | P1-06、P3-11 | 1 | be | BE |
| [CE L308](SDTM-IG教学/05_事件类域/CE_临床事件.md#L308) | P1-06、P1-07、P3-11 | 3 | ce_pre、ce_review | CE |
| [DS L246](SDTM-IG教学/05_事件类域/DS_处置.md#L246) | P1-06、P2-28、P3-11 | 1 | ds_qc | DS |
| [DV L261](SDTM-IG教学/05_事件类域/DV_方案偏离.md#L261) | P1-06、P2-29、P2-30、P2-31、P3-11、P3-12 | 1 | dv | DV |
| [HO L296](SDTM-IG教学/05_事件类域/HO_医疗接触.md#L296) 修 | P1-06、P2-32、P3-12 | 3 | ho、suppho | HO、SUPPHO |
| [MH L321](SDTM-IG教学/05_事件类域/MH_病史.md#L321) | P1-06、P1-08、P2-33、P3-11、P3-12 | 3 | mh | MH |
| [BS L247](SDTM-IG教学/06_发现类域/BS_生物样本发现.md#L247) 修 | P0-08、P1-09、P1-10 | 1 | bs_final | BS |
| [CP L368](SDTM-IG教学/06_发现类域/CP_细胞表型发现.md#L368) 修 | P1-11、P1-12、P2-35、P3-13 | 2 | cp_final | CP |
| [CV L273](SDTM-IG教学/06_发现类域/CV_心血管系统发现.md#L273) | P0-09、P1-13、P2-36、P2-37、P3-14 | 2 | cv_lobx | CV |
| [DA L259](SDTM-IG教学/06_发现类域/DA_药物计数.md#L259) | P1-14 | 4 | da | DA |
| [DD L232](SDTM-IG教学/06_发现类域/DD_死亡详情.md#L232) | P1-15 | 1 | dd | DD |
| [EG L241](SDTM-IG教学/06_发现类域/EG_心电图检查.md#L241) | P0-10、P2-38 | 2 | eg_std、eg_qtcf_drv | EG |
| [FT L259](SDTM-IG教学/06_发现类域/FT_功能测试.md#L259) 修 | P0-11、P1-16、P3-17、P3-18 | 3 | ft_flag | FT |
| [GF L310](SDTM-IG教学/06_发现类域/GF_基因组学发现.md#L310) 修 | P1-17、P1-18、P1-19、P1-20、P2-39、P3-19 | 2 | gf_final | GF |
| [IE L193](SDTM-IG教学/06_发现类域/IE_未满足入排标准.md#L193) 修 | P3-20 | 1 | ie | IE |
| [IS L307](SDTM-IG教学/06_发现类域/IS_免疫原性样本评估.md#L307) 修 | P2-41、P2-42、P3-21 | 2 | is_final | IS |
| [LB L327](SDTM-IG教学/06_发现类域/LB_实验室检查.md#L327) | P0-12、P1-21、P2-43、P2-44 | 1 | lb_final | LB |
| [MB L328](SDTM-IG教学/06_发现类域/MB_微生物学样本.md#L328) 修 | P3-22 | 1 | mb | MB |
| [MI L261](SDTM-IG教学/06_发现类域/MI_显微镜发现.md#L261) 修 | P0-13、P2-45 | 3 | mi_lobx、hscore_drv | MI |
| [MK L289](SDTM-IG教学/06_发现类域/MK_肌肉骨骼系统发现.md#L289) | P0-14 | 1 | mk_final | MK |
| [MS L309](SDTM-IG教学/06_发现类域/MS_微生物药敏.md#L309) 修 | P3-22 | 1 | ms | MS |
| [NV L276](SDTM-IG教学/06_发现类域/NV_神经系统发现.md#L276) 修 | P1-22 | 1 | nv_pre | NV |
| [OE L372](SDTM-IG教学/06_发现类域/OE_眼科检查.md#L372) 修 | P1-23 | 4 | oe_final、suppoe | OE、SUPPOE |
| [PC L259](SDTM-IG教学/06_发现类域/PC_药代动力学浓度.md#L259) | P1-24、P1-25、P2-47、P2-48、P3-23 | 1 | pc_step1 | PC |
| [PE L157](SDTM-IG教学/06_发现类域/PE_体格检查.md#L157) | P1-26、P3-24 | 2 | pe_pre、pe_review | PE |
| [PP L236](SDTM-IG教学/06_发现类域/PP_药代动力学参数.md#L236) | P1-27、P2-49、P2-50、P2-51、P2-52 | 1 | pp_step1 | PP |
| [RE L305](SDTM-IG教学/06_发现类域/RE_呼吸系统发现.md#L305) 修 | P1-28、P3-25 | 4 | re_final、re_review | RE |
| [RS L224](SDTM-IG教学/06_发现类域/RS_疾病反应与临床分类.md#L224) 修 | P3-26、P3-27 | 3 | rs_onco | RS |
| [SC L238](SDTM-IG教学/06_发现类域/SC_受试者特征.md#L238) 修 | P2-53 | 3 | sc | SC |
| [TR L197](SDTM-IG教学/06_发现类域/TR_肿瘤结果.md#L197) 修 | P2-54 | 4 | tr_map | TR |
| [TU L202](SDTM-IG教学/06_发现类域/TU_肿瘤识别.md#L202) 修 | P3-28 | 3 | sdtm.tu | TU |
| [VS L204](SDTM-IG教学/06_发现类域/VS_生命体征.md#L204) | P1-29、P1-30、P2-55 | 1 | vs_final | VS |
| [FA L268](SDTM-IG教学/07_发现类About/FA_发现类About总论.md#L268) 修 | P0-15、P1-31、P2-56 | 1 | fa_seq | FA |
| [SR L233](SDTM-IG教学/07_发现类About/SR_皮肤反应.md#L233) | P1-32 | 1 | sr_out | SR |
| [RELREC L237](SDTM-IG教学/08_关系与补充结构/RELREC_记录关系.md#L237) | P0-16 | 2 | relrec、relrec_exact_dups | RELREC |
| [RELSPEC L196](SDTM-IG教学/08_关系与补充结构/RELSPEC_相关样本_v3.4.md#L196) | P2-57 | 2 | relspec | RELSPEC |
| [RELSUB L240](SDTM-IG教学/08_关系与补充结构/RELSUB_受试者关系.md#L240) | P2-58、P3-29 | 3 | relsub、relsub_conflict、relsub_birth_review | RELSUB |
| [SUPP L235](SDTM-IG教学/08_关系与补充结构/SUPP_补充限定.md#L235) | P0-17、P0-18 | 2 | suppce、charid | SUPPCE |
| [OI L180](SDTM-IG教学/09_研究参考/OI_非宿主生物标识.md#L180) 修 | P2-60 | 5 | oi | OI |
