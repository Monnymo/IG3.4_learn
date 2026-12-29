# SDTM-IG 教学第五轮原文复审报告

**复审了全部 160 份教学文件，整理出 8 组需要处理的内容。** 优先处理第 1、2、3、4 项，这些表述可能影响 Define 生成、访视归属及记录唯一性。第 5 至 8 项涉及模板使用、引用或版本差异。本次只审阅，教学讲义和 CSV 保持原样。交叉复核附件未纳入。

[下载目录与原件](SDTMIG_v3.4_来源文件/CDISC_登录下载/下载目录.md) · [2,044 行模型对照](SDTMIG_v3.4_来源文件/CDISC_登录下载/2044行变量模型对照.md) · [种族族裔逐行核对](SDTMIG_v3.4_来源文件/CDISC_登录下载/种族族裔映射核对.md) · [原有代码表逐行核对](SDTMIG_v3.4_来源文件/代码表逐行出处.md)

## 需要处理的内容

### 1. LBORRES 示例重复声明来源

**位置**　[09 第 263–272、282–289、321–334 行](SDTM-IG教学/01_基础/09_DefineXML与Pinnacle21.md)。父级 `IT.LB.LBORRES` 与 HGB、尿糖两条值级定义都写了 `Collected / Vendor`。两条值级定义已覆盖本例整张值列表。该结构能通过 XSD，仍需按 [Define 第 83 页](SDTMIG_v3.4_来源文件/CDISC_登录下载/Define-XML_v2.1.pdf#page=83) 整理来源层级。

**建议**　若该列全部记录都由同一来源采集，在父级保留来源，删除第 325、333 行重复的值级来源。若不同检项来源不同，在各值级完整描述并删除第 271 行父级来源。项目中要先确认值级条件是否覆盖实际数据。

### 2. 非计划访视不能强制与 TV 逐项匹配

**位置**　[PC 模板第 32 行](SDTM-IG教学/11_Spec模板库/PC_Variables_IG34.csv)、[PP 模板第 21 行](SDTM-IG教学/11_Spec模板库/PP_Variables_IG34.csv)、[CO 模板第 15 行](SDTM-IG教学/11_Spec模板库/CO_Variables_IG34.csv)。模板对 VISIT 的说明没有清楚区分计划和非计划情形。对照 [IG 3.4 第 42 页](SDTMIG_v3.4_来源文件/CDISC_登录下载/SDTMIG_v3.4-FINAL_2022-07-21.pdf#page=42) §4.4.5。

**建议**　计划访视按 TV 定义填写 VISIT、VISITNUM 和 VISITDY。非计划访视按研究约定统一 VISITNUM 和名称。VISIT 可为空、使用通用名称或单独命名。VISITDY 留空，实际研究日使用对应的 `--DY`。与 SV 按真实访视核对。

### 3. EX 的访视判断应以实际暴露区间为准

**位置**　[EX 第 97、176、229、262 行](SDTM-IG教学/04_干预类域/EX_暴露.md)、[EX 模板第 27 行](SDTM-IG教学/11_Spec模板库/EX_Variables_IG34.csv)。“在家服药严禁使用”会把示例中的地点误当作判定条件。[IG 3.4 第 106 页](SDTMIG_v3.4_来源文件/CDISC_登录下载/SDTMIG_v3.4-FINAL_2022-07-21.pdf#page=106) 假设 4a 强调完整的恒定剂量区间是否限于一次临床接触。[IG 3.4 第 88 页](SDTMIG_v3.4_来源文件/CDISC_登录下载/SDTMIG_v3.4-FINAL_2022-07-21.pdf#page=88) 允许远程访视。

**建议**　受试者领药后在家连续服用，不能用发药时的 VISITNUM 标记整个暴露区间。只有实际暴露完全限于一次临床接触时才考虑访视变量。单独一次远程联系也不能据此判定整段暴露属于该访视。

### 4. DISEQ 唯一性说明不充分

**位置**　[DI 第 76、90–99、158 行](SDTM-IG教学/09_研究参考/DI_器械标识.md)。目前只说“同一器械内的记录序号”，可能被理解成必须在一台器械下全局连续。[器械 IG 第 13 页](SDTMIG_v3.4_来源文件/CDISC_登录下载/SDTMIG-MD_v1.1.pdf#page=13)、[器械 IG 第 14 页](SDTMIG_v3.4_来源文件/CDISC_登录下载/SDTMIG-MD_v1.1.pdf#page=14) 假设 8 规定在同一 SPDEVID 和 DIPARMCD 组合内检查。DISEQ 为 Num、Identifier、Exp。

**建议**　单一研究内按 `SPDEVID + DIPARMCD + DISEQ` 查重。每件器械的每个参数只有一个值时，可以各自从 1 开始。保留 [IG 3.4 第 263 页](SDTMIG_v3.4_来源文件/CDISC_登录下载/SDTMIG_v3.4-FINAL_2022-07-21.pdf#page=263) 和 [器械 IG 第 16 页](SDTMIG_v3.4_来源文件/CDISC_登录下载/SDTMIG-MD_v1.1.pdf#page=16) 的原例编号，勿因不同参数下序号可重复就改写官方示例。

### 5. VLM 检查表把所有 Findings 结果列都当作必做

**位置**　[09 第 627 行](SDTM-IG教学/01_基础/09_DefineXML与Pinnacle21.md)。[Define 第 44 页](SDTMIG_v3.4_来源文件/CDISC_登录下载/Define-XML_v2.1.pdf#page=44) 至第 45 页以能否提供必要的额外解释为判断条件。[IG 3.4 第 26 页](SDTMIG_v3.4_来源文件/CDISC_登录下载/SDTMIG_v3.4-FINAL_2022-07-21.pdf#page=26) §4.1.8.2 对同列同时有采集值和派生值另有明确要求。

**建议**　改为检查每列是否存在因检项、单位、术语、来源或方法而不同的元数据。需要区分时建立值级定义，采集和派生混合的情况按 IG 规定说明。保留第 104 行对采集与派生混合情形的说明。第 233 行的 aCRF 注释限定到本例的 Investigator 采集场景，注意 [Define 第 83 页](SDTMIG_v3.4_来源文件/CDISC_登录下载/Define-XML_v2.1.pdf#page=83) 还明确列出 Subject，不能推广到全部 Vendor 数据。

### 6. 字符长度建议与数值宽度应分开表达

**位置**　[05 第 116 行](SDTM-IG教学/01_基础/05_变量命名与派生规则.md)、[07 第 234 行](SDTM-IG教学/01_基础/07_受控术语与编码.md)、[09 第 230、450 行](SDTM-IG教学/01_基础/09_DefineXML与Pinnacle21.md)。[IG 3.4 第 36 页](SDTMIG_v3.4_来源文件/CDISC_登录下载/SDTMIG_v3.4-FINAL_2022-07-21.pdf#page=36) §4.2.9 将最长术语作为一种合理选法。按最长术语设置是可行方法，没有要求所有项目一律照抄完整外部代码表的最大长度。

**建议**　按项目允许值、实际编码和预期范围确定长度。[Define 第 29 页](SDTMIG_v3.4_来源文件/CDISC_登录下载/Define-XML_v2.1.pdf#page=29)、[Define 第 81 页](SDTMIG_v3.4_来源文件/CDISC_登录下载/Define-XML_v2.1.pdf#page=81) 明确 integer 的 Length 按最大允许整数宽度，负数计入负号。例如范围 −365 至 999 的最大宽度为 4。float 另核 SignificantDigits。全库 368 条 Num 模板的 Length_Suggest 都是 8，不能直接批量写成 Define 数值 Length。AESTDY 示例的 8 需结合预期范围判断，不能仅因是 8 判错。

### 7. PC 和 PP 示例键表的章节定位需修正

**位置**　[PC 第 74 行](SDTM-IG教学/06_发现类域/PC_药代动力学浓度.md)、[PP 第 72、80、283、338 行](SDTM-IG教学/06_发现类域/PP_药代动力学参数.md)、[PP 模板第 20 行](SDTM-IG教学/11_Spec模板库/PP_Variables_IG34.csv)。示例键表起于 [IG 3.4 第 17 页](SDTMIG_v3.4_来源文件/CDISC_登录下载/SDTMIG_v3.4-FINAL_2022-07-21.pdf#page=17) §3.2.1，PC、PP 行在 [IG 3.4 第 19 页](SDTMIG_v3.4_来源文件/CDISC_登录下载/SDTMIG_v3.4-FINAL_2022-07-21.pdf#page=19)。[IG 3.4 第 20 页](SDTMIG_v3.4_来源文件/CDISC_登录下载/SDTMIG_v3.4-FINAL_2022-07-21.pdf#page=20) §3.2.1.1 是键的解释。

**建议**　表格引用写作“§3.2.1 第 19 页，键的确定原则见 §3.2.1.1”。PP 示例键含 VISITNUM，PP 域表未列出该变量。是否追加仍按记录粒度判断，参见 [IG 3.4 第 271 页](SDTMIG_v3.4_来源文件/CDISC_登录下载/SDTMIG_v3.4-FINAL_2022-07-21.pdf#page=271) 至第 273 页。

### 8. 旧版种族映射应标出停止维护和文字差异

**位置**　[DM 第 221 行](SDTM-IG教学/02_特殊用途域/DM_人口学.md)、[CT_DM 第 157–227、245–316 行](SDTM-IG教学/10_受控术语库/CT_DM_国家与细分种族民族.md)、DM 代码表第 16–28 行。[官方映射表](SDTMIG_v3.4_来源文件/CDISC_登录下载/Racec-Ethnicc_Codetable_Mapping_2026-03-27.xlsx) 的 Notice of Deprecation 工作表 A1 明确，RACE 和 ETHNIC 自 2026-03-27 第 61 包起弃用，映射文件停止维护。不能反推 IG 3.4 的 DM 变量已被删除。

- 43 个细分种族示例中，39 个在 RACEC 工作表 B 列精确匹配。4 个未命中，其中包括 CAUCASIAN。命中项有 6 个高阶名称的文字不同。以第 106 行为例，E 列不含 OTHER，D 列指向 C41219。应按锁定版本核实词形，不全局替换。
- 56 个民族示例中，55 个在 ETHNICC 工作表 B 列精确匹配。另一个是 [IG 3.4 第 74 页](SDTMIG_v3.4_来源文件/CDISC_登录下载/SDTMIG_v3.4-FINAL_2022-07-21.pdf#page=74) 原例中的 HAN CHINESE。工作表第 33 行 B 列为 HAN，G 列为 Han Chinese。保留 IG 示例，在实施说明中区分采集值、提交值和显示名称。此比对不能认证两位数字代码或国内项目字典。
- 详见[种族族裔逐行核对](SDTMIG_v3.4_来源文件/CDISC_登录下载/种族族裔映射核对.md)。未命中项已包含部分明确标记的教学扩展示例，不按发现数累加为错误。

## 对照后应保留的内容

| 事项 | 结论 | 出处 |
|---|---|---|
| CMROUTE | 保留 Variable Qualifier。通用模型为 Record Qualifier，IG 域表明确列出该变量。 | [IG 3.4 第 99 页](SDTMIG_v3.4_来源文件/CDISC_登录下载/SDTMIG_v3.4-FINAL_2022-07-21.pdf#page=99)、[SDTM 第 14 页](SDTMIG_v3.4_来源文件/CDISC_登录下载/SDTM_v2.0.pdf#page=14)、[Define 第 73 页](SDTMIG_v3.4_来源文件/CDISC_登录下载/Define-XML_v2.1.pdf#page=73) |
| MITSTDTL | 保留 Record Qualifier。通用模型为 Variable Qualifier。 | [IG 3.4 第 264 页](SDTMIG_v3.4_来源文件/CDISC_登录下载/SDTMIG_v3.4-FINAL_2022-07-21.pdf#page=264)、[SDTM 第 24 页](SDTMIG_v3.4_来源文件/CDISC_登录下载/SDTM_v2.0.pdf#page=24)、[Define 第 73 页](SDTMIG_v3.4_来源文件/CDISC_登录下载/Define-XML_v2.1.pdf#page=73) |
| VSLAT | 保留官方更正后的 Record Qualifier。不能照搬通用模型，也不能退回旧 PDF 的 Result Qualifier。 | [IG 3.4 第 359 页](SDTMIG_v3.4_来源文件/CDISC_登录下载/SDTMIG_v3.4-FINAL_2022-07-21.pdf#page=359)、[SDTM 第 29 页](SDTMIG_v3.4_来源文件/CDISC_登录下载/SDTM_v2.0.pdf#page=29)、[勘误阅读版第 2 页](SDTMIG_v3.4_官方勘误.pdf#page=2) |
| Role 是否必填 | ItemRef 的原生 Role 属性可选。填写时，IG 已定义变量采用对应 IG 角色，IG 未列的标准变量再查模型。 | [Define 第 73 页](SDTMIG_v3.4_来源文件/CDISC_登录下载/Define-XML_v2.1.pdf#page=73) |
| 无数据域与全空列 | 3.3 的旧段落已移除。官方样例有 NV 元数据、HasNoData 和原因，包内无 nv.xpt。不能据此要求提交所有空表。无数据变量和无数据域适用不同条件。 | [IG 3.3 第 17 页](SDTMIG_v3.4_来源文件/CDISC_登录下载/SDTMIG_v3.3_FINAL.pdf#page=17)、[IG 3.4 第 453 页](SDTMIG_v3.4_来源文件/CDISC_登录下载/SDTMIG_v3.4-FINAL_2022-07-21.pdf#page=453)、[MSG 第 19 页](SDTMIG_v3.4_来源文件/CDISC_登录下载/SDTM-MSG_v2.0.pdf#page=19)、[Define 第 73 页](SDTMIG_v3.4_来源文件/CDISC_登录下载/Define-XML_v2.1.pdf#page=73)、[Define 第 78 页](SDTMIG_v3.4_来源文件/CDISC_登录下载/Define-XML_v2.1.pdf#page=78)、[IG.NV 与 COM.NV1](SDTMIG_v3.4_来源文件/CDISC_登录下载/MSG_示例_define.xml) |
| 版本变化 | 3.3、3.4 数据集概览对比，新增 BE、BS、CP、GF、RELSPEC，移除 MO。旧版实际发布日期为 2018-11-20。 | [IG 3.3 第 1 页](SDTMIG_v3.4_来源文件/CDISC_登录下载/SDTMIG_v3.3_FINAL.pdf#page=1)、[IG 3.3 第 18 页](SDTMIG_v3.4_来源文件/CDISC_登录下载/SDTMIG_v3.3_FINAL.pdf#page=18) 至第 20 页、[IG 3.4 第 17 页](SDTMIG_v3.4_来源文件/CDISC_登录下载/SDTMIG_v3.4-FINAL_2022-07-21.pdf#page=17) 至第 20 页 |

## 覆盖范围和限制

| 检查 | 结果 |
|---|---|
| 文件 | 86 篇 Markdown、63 份变量 CSV、10 份代码 CSV、1 份数据集 CSV。1,261 张 Markdown 表的列数、4,850 处双链和本地链接均已检查。 |
| 标准变量 | 用新下载的 IG 3.4 PDF 复核 63 个域的 1,917 条标准变量及讲义对应行。17 个 Role 与原 PDF 不同，均对应官方更正。 |
| 基础模型 | 全部 2,044 行的类型和角色均已定位，含 127 个追加候选项。125 个追加项有模型变量依据，COVAL1 和 TSVAL1 按续段核对。类型一致。3 个角色差异见上表。通用模型有该变量不代表特定域无条件可用。 |
| 术语与规则 | 992 条代码记录复查原有两列版本标记，210 个双表配对均一致。保留前次已查明的 NCI 与 P21 旧版可扩展属性差异。58 个规则号可在本机配置中定位。 |
| Define | 第 09 章 6 段 XML 组装、第 07 章示例放入文档外壳，均通过本轮下载的官方架构。第 09 章仍省略 13 个被引用对象。XSD 不能代替第 1 项的业务规则检查。 |
| 版本文件 | 2021 年本地版和 2022-07-21 官网重发版各 461 页。去除空白后可提取文字仅第 1、70、71 页不同。重发版封面注明更新图片清晰度，第 70 页末尾的 ASIAN 提示移至第 71 页。此比较不包括像素差异。 |

本轮未取得会员区单独发布的版本差异文件，使用两个版本的正式 PDF 直接对照。没有对真实临床项目运行完整 P21、生成投产 Define 或读回 XPT。第三方授权词典、医学换算、项目假设以及所有中文语句未经逐句独立认证。请以本报告的核对范围理解结果。
