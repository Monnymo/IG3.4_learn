# SDTM-IG 教学第四轮核实与复审报告

**15 组建议已逐项核实，已直接修订 86 篇讲义和 11 份 CSV。** 复审范围为 [SDTM-IG教学](SDTM-IG教学) 内全部 160 份文件，其余 63 份 CSV 内容保持不变。勘误和出处材料另存于 IG PDF 所在目录。未读取、审阅或修改交叉复核附件。

[来源及原件清单](SDTMIG_v3.4_来源索引.md) · [标准外内容与取舍](SDTM-IG教学_标准外内容清单.md) · [本轮输入](SDTMIG_v3.4_来源文件/第四轮清单原件.md) · [变量和数据集逐行出处](SDTMIG_v3.4_来源文件/变量逐行出处.md) · [代码表逐行出处](SDTMIG_v3.4_来源文件/代码表逐行出处.md) · [校验规则出处](SDTMIG_v3.4_来源文件/校验规则出处.md)

## 实施前优先看

- **原版 CT 与校验软件副本有差异。** [CT 2024-09-27 第 1308 页](SDTMIG_v3.4_来源文件/SDTM_CT_2024-09-27.pdf#page=1308) 的 RACE 与 [CT 2024-09-27 第 493 页](SDTMIG_v3.4_来源文件/SDTM_CT_2024-09-27.pdf#page=493) 的 ETHNIC 均为不可扩展。NCI 原版 ODM 与 PDF 一致，本机 P21 同日期副本标为可扩展。已按发布件纠正 DM 模板 13 行及相关讲义。[IG 第 66 页](SDTMIG_v3.4.pdf#page=66) 的多选且没有指定主要种族情形按 MULTIPLE 和 SUPPDM 处理，单独解释 IG 与 CT 的差异。2026 年两版未见这两个表号。
- **不要直接导入案例。** 127 个追加变量、1,099 个含斜线的 Origin、442 条目标字段含 `/` 或 `*` 的代码记录需先筛选。教学代码表有 12 列及 14 列两种结构，按字段名读取。不得把模板小数顺序原样写进 OrderNumber。
- **确认边界。** 标准变量和代码表已逐行检查。讲义的中文解读、临床换算、项目情境、外部标准及接收方要求未获逐句独立认证。此次未对真实研究进行 XPT 读回、完整 Define 引用闭合或 P21 实跑，不承诺在所有项目均零错误。

## 第四轮清单逐项结论

| 编号 | 结论及处理 | 主要依据 |
|---|---|---|
| P0-1 | 修正 [09](SDTM-IG教学/01_基础/09_DefineXML与Pinnacle21.md) 中 Class 顺序和基础模型误列 IG，修正 [02](SDTM-IG教学/01_基础/02_IG_Model_CT_DefineXML的关系.md) 的命名空间。示例显式写 10 个原生 Role。XSD 中它可选。DD0024、DD0032 分别涉及术语有效性、术语 NCI 编码，不能证明 Role 必填。 | [ODM 第 531、1590–1593 行](SDTMIG_v3.4_来源文件/XSD/cdisc-odm-1.3.2/ODM1-3-2-foundation.xsd)、[Define 第 77–81 行](SDTMIG_v3.4_来源文件/XSD/cdisc-define-2.1/define-extension.xsd)、[规则第 47、52 行](SDTMIG_v3.4_来源文件/P21_Define21_FDA_2508.1.xml) |
| P0-2 | 不采纳 CMROUTE 改 Record Qualifier。[CM](SDTM-IG教学/04_干预类域/CM_合并用药.md) 原表是 Variable Qualifier。官方更正清单未列该变量。 | [IG 第 99 页](SDTMIG_v3.4.pdf#page=99)、[勘误 第 2 页](SDTMIG_v3.4_官方勘误.pdf#page=2) |
| P0-3 | 保留 C67412 的 `mL/min/1.73 m2`，无空格形式是同义词。CKMB 分质量与活性。明确 PCLAS 对应 C98768，MED-RT 对应 C163416。两种制剂强度单位在本例改绑 EC.ECPSTRGU，VS 改查 VSRESU。标识非预置值，不断言所有扩展必报 CT2002。 | [CT 2026-03-27 第 1656 页](SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=1656)、[CT 2026-03-27 第 1630 页](SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=1630)、[CT 2026-03-27 第 438 页](SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=438)、[CT 2026-03-27 第 1688 页](SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=1688)、[IG 第 108 页](SDTMIG_v3.4.pdf#page=108) |
| P0-4 | 保留概览的 SUPP-- 占位描述和 RP、OI 示例键。[03](SDTM-IG教学/01_基础/03_域的分类与数据集结构.md) 增加名称展开、字节数及键唯一性核对，禁止直接使用 41 字节占位标签。 | [IG 第 19 页](SDTMIG_v3.4.pdf#page=19) 至第 21 页、[SAS 第 5 页](SDTMIG_v3.4_来源文件/SAS_XPT.pdf#page=5) |
| P0-5 | 区分 IG 字符数、XPT V5 标签 40 字节和字符值 200 字节。改写 CO、SUPP 等固定截取示例，加入编码、按完整字符拆分与回拼验证。 | [IG 第 28 页](SDTMIG_v3.4.pdf#page=28)、[IG 第 55 页](SDTMIG_v3.4.pdf#page=55) 至第 56 页、[SAS KB0041592](SDTMIG_v3.4_来源文件/SAS_KB0041592.html) |
| P1-1 | 保留双版本 CSV，修正备注基准，并补充第三版逐行对照。2026-09-25 的单独说明有原版可查，不对全库做日期替换。 | [代码表逐行出处](SDTMIG_v3.4_来源文件/代码表逐行出处.md)、[CT 2026-09-25 第 277 页](SDTMIG_v3.4_来源文件/SDTM_CT_2026-09-25.pdf#page=277) |
| P1-2 | [PC](SDTM-IG教学/06_发现类域/PC_药代动力学浓度.md) 未做时结果字段为空，定量限应按方法判断。原例保留 PCULOQ=20。 | [IG 第 270 页](SDTMIG_v3.4.pdf#page=270) 第 11 行 |
| P1-3 | 删除 [03](SDTM-IG教学/01_基础/03_域的分类与数据集结构.md) 关于零记录域的一概禁令。区分未采集域、空数据集和全空预期变量。HasNoData 不能独立决定是否交空 XPT。 | [IG 第 453 页](SDTMIG_v3.4.pdf#page=453) 的 §3.2 变更，[MSG 公开说明](SDTMIG_v3.4_来源文件/MSG.html) |
| P1-4 | [09](SDTM-IG教学/01_基础/09_DefineXML与Pinnacle21.md) 取消 CT 日期与 TS 无条件匹配，AESEV 示例长度统一为 8。保留 AESTDY 示例值并注明不能直接据 SAS 字节数推断，未强改成无据的 4 或 5。 | [IG 第 36 页](SDTMIG_v3.4.pdf#page=36)、[CT 2026-03-27 第 81 页](SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=81)、[Define CT 第 14 页](SDTMIG_v3.4_来源文件/DefineCT_2026-03-27.pdf#page=14) 至第 16 页 |
| P1-5 | [EG](SDTM-IG教学/06_发现类域/EG_心电图检查.md) 保留原例 sec、msec，注明 s、ms。[DM](SDTM-IG教学/02_特殊用途域/DM_人口学.md) 将随机未给药的 RFENDTC 与起点分开处理，提示 SD1366 冲突。SUPP、RELSPEC、RELSUB 区分 Collected 与真实来源。 | [IG 第 190 页](SDTMIG_v3.4.pdf#page=190) 至第 192 页、[IG 第 63 页](SDTMIG_v3.4.pdf#page=63)、[勘误 第 3 页](SDTMIG_v3.4_官方勘误.pdf#page=3)、[Define CT 第 12 页](SDTMIG_v3.4_来源文件/DefineCT_2026-03-27.pdf#page=12) |
| P1-6 | [06](SDTM-IG教学/01_基础/06_日期时间与ISO8601.md) 将采集时长转 ISO 格式与日期相减派生分开，解释尿液原例的计划区间终点及实际起止字段。 | [IG 第 46 页](SDTMIG_v3.4.pdf#page=46)、[IG 第 245 页](SDTMIG_v3.4.pdf#page=245) |
| P1-7 | 加入 FDA 适用日期、拒收规则与交换格式入口。LB 保留开区间并演示 199.5 误判。TU、TR、RS 按记录粒度设键，QRS 排除评估者字段。补充 MH 时点、SV 访视字段、AEUNANT。未引入无来源的中国地区硬规则。 | [目录第 29、34 行](SDTMIG_v3.4_来源文件/FDA_Catalog.xlsx)、[TRC 第 10 页](SDTMIG_v3.4_来源文件/FDA_TRCA.pdf#page=10)、[IG 第 247 页](SDTMIG_v3.4.pdf#page=247)、[IG 第 338 页](SDTMIG_v3.4.pdf#page=338)、[IG 第 172 页](SDTMIG_v3.4.pdf#page=172)、[IG 第 86 页](SDTMIG_v3.4.pdf#page=86)、[IG 第 136 页](SDTMIG_v3.4.pdf#page=136) |
| P2-1 | [00](SDTM-IG教学/00_SDTM教程总索引.md) 补充排序、来源拆分和导入说明。新增 PDIND 对应长名 Progressive Disease Indicator。保留 CSV 表头与适用的专用列。 | [IG 第 22 页](SDTMIG_v3.4.pdf#page=22)、[CT 2026-03-27 第 1200 页](SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=1200) 至第 1201 页 |
| P2-2 | [CT_DM](SDTM-IG教学/10_受控术语库/CT_DM_国家与细分种族民族.md) 调整地区代码表述，民族示例每行只列一个值，别名移入说明，提示按文本导入两位代码。撤去整表为国标映射的断言。 | [IG 第 74 页](SDTMIG_v3.4.pdf#page=74) 仅支持原例，非整套字典 |
| P2-3 | TS、AE、LB、PC、PP 五段改为演练框。LB 常规单位示例确属 LC 域，保留 LCSTRESC。 | [FDA TCG 第 26 页](SDTMIG_v3.4_来源文件/FDA_TCG.pdf#page=26)、[演练分布](SDTM-IG教学_标准外内容清单.md) |

## 清单之外的复审发现

1. 除 RACE、ETHNIC 外，细分表 RACEC 的多处“常见扩展”实际已预置。按 C128689 重新标记，并把上卷归类与预置状态分开。见 [CT 2026-03-27 第 1407 页](SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=1407) 起。
2. [CT_LB](SDTM-IG教学/10_受控术语库/CT_LB_实验室检项与单位.md) 和 LB 代码表原用 RHFAC 指代类风湿因子自身抗体。改用 IS 的 RFATAB 和 Autoantibody, Rheumatoid Factor，共用 C201306，见 [CT 2026-03-27 第 845 页](SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=845)、[CT 2026-03-27 第 842 页](SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=842)。讲义重列后合计 132 行。肿瘤代码表更新至 112 行。
3. 核对 63 条概览记录发现 5 处与 PDF 原排印不同。SV、UR 采用官方更正。BE、FT、IS 已按域表采用 BESTDTC、FTTESTCD、ISMSCBCE，保留并标为规格对照所得。见 [IG 第 18 页](SDTMIG_v3.4.pdf#page=18)、[IG 第 143 页](SDTMIG_v3.4.pdf#page=143) 至第 144 页、[IG 第 319 页](SDTMIG_v3.4.pdf#page=319)、[IG 第 229 页](SDTMIG_v3.4.pdf#page=229)。

## 修改后复审

| 检查 | 结果 |
|---|---|
| 86 篇 Markdown | 1,261 张表列数检查通过。4,850 处双链可定位。无 SAS 代码围栏。检查了示例中的日期、研究日、序号、未做状态、短码长度等。规则扫描不能判定每项医学语义。 |
| 74 份 CSV | 共 3,099 行数据，含 63 条数据集记录、2,044 条变量和 992 条代码记录。表头未改，逐文件列数、BOM 和变量顺序检查通过。 |
| 63 个域规格 | 1,917 个标准变量已核对名称、类型、标签、格式或 CT、角色、Core 和次序，并在讲义中找到对应行。与 PDF 的 17 个角色差异均符合官方勘误。127 项追加变量单列。 |
| 代码与配对 | 三个版本各 992 条逐行比对。210 条双表短码和长名在三个版本中均对应同一概念。预置状态不能代替变量适用性判断。 |
| Define 2.1 | 7 个 XML 代码块解析通过。第 09 章 6 块按架构顺序组装，第 07 章示例放入文档外壳，分别通过本地 XSD。第 09 章有 13 个省略引用对象，已在该章列出。 |
| P21 | 58 个规则号可在本机配置定位。上述 13 行 CT 属性差异已单列。未执行完整引擎校验。 |

### 术语精确命中统计

| SDTM CT | 预置 | 未命中 | 本版未见表 | 无可比编号 |
|---|---:|---:|---:|---:|
| 2024-09-27 | 872 | 34 | 0 | 86 |
| 2026-03-27 | 864 | 29 | 13 | 86 |
| 2026-09-25 | 864 | 29 | 13 | 86 |

未命中包括教学反例、历史值和候选扩展。无可比编号包括项目值、外部术语和自由文本。处理前按 [代码表逐行出处](SDTMIG_v3.4_来源文件/代码表逐行出处.md) 和 [需筛选条目](SDTM-IG教学_标准外内容清单.md) 查看用途。
