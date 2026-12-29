# SDTM-IG 教学补充原文复审核对记录

**当前进度**　已复查 86 篇讲义及 74 份 CSV，并补充两篇 CDISC 官网原文。尚未取得登录后的规范包。本记录仅覆盖现有可验证依据，未改教学正文和模板。交叉复核附件已排除。

## 新发现

| 位置 | 核实结果 | 建议写法 |
|---|---|---|
| [PC 讲义第 74 行](SDTM-IG教学/06_发现类域/PC_药代动力学浓度.md)、[PP 讲义第 72、80、283、338 行](SDTM-IG教学/06_发现类域/PP_药代动力学参数.md)、[PP 模板第 20 行](SDTM-IG教学/11_Spec模板库/PP_Variables_IG34.csv) | 这些位置把包含 PC、PP 的示例键表指向 §3.2.1.1。实际表格从 [IG 第 17 页](SDTMIG_v3.4.pdf#page=17) 的 §3.2.1 开始，PC 和 PP 行在 [IG 第 19 页](SDTMIG_v3.4.pdf#page=19)。[IG 第 20 页](SDTMIG_v3.4.pdf#page=20) 的 §3.2.1.1 解释主键。 | 引用 §3.2.1 表中示例键，另引 §3.2.1.1 确认实际键。PP 表内包含 VISITNUM，不代表每个研究均须采用同一键。 |
| [PC 模板第 32 行](SDTM-IG教学/11_Spec模板库/PC_Variables_IG34.csv)、[PP 模板第 21 行](SDTM-IG教学/11_Spec模板库/PP_Variables_IG34.csv)、[CO 模板第 15 行](SDTM-IG教学/11_Spec模板库/CO_Variables_IG34.csv) | 访视名匹配 TV 缺少计划访视限定。见 [IG 第 42 页](SDTMIG_v3.4.pdf#page=42) §4.4.5。 | 计划访视按 TV 规定填写。非计划访视的 VISIT 可留空、用通用名称或单独命名，按研究约定与 SV 核对。VISITDY 留空，实际研究日放对应的 --DY。 |
| [EX 讲义第 97、176、262 行](SDTM-IG教学/04_干预类域/EX_暴露.md)、[EX 模板第 27 行](SDTM-IG教学/11_Spec模板库/EX_Variables_IG34.csv) | “在家服药严禁使用”容易被理解成按地点判定。[IG 第 106 页](SDTMIG_v3.4.pdf#page=106) 的判据是暴露是否局限于一次临床接触。[IG 第 88 页](SDTMIG_v3.4.pdf#page=88) 也列出了远程访视。 | 日常在家连续服药不能用发药访视标识整个区间。只有实际用药暴露完全局限于一次临床接触时才考虑访视变量。不能只凭地点或一次远程联系决定。 |

## 公开原文核对

- **SV 类别**　[SDTM 2.0 官网更正](SDTMIG_v3.4_来源文件/SDTM20.html) 的 Errors that Affect Conformance 明确 SV 仍为 Special Purpose。与 [IG 第 17 页](SDTMIG_v3.4.pdf#page=17) 一致。
- **追加变量**　[IG 第 22 页](SDTMIG_v3.4.pdf#page=22) §4.1.3 限定特殊用途域只能按各域假设增加时间变量。CO 见 [IG 第 61 页](SDTMIG_v3.4.pdf#page=61) 假设 6，DM 见 [IG 第 66 页](SDTMIG_v3.4.pdf#page=66) 假设 8，SE 见 [IG 第 81 页](SDTMIG_v3.4.pdf#page=81) 假设 10–11，SV 见 [IG 第 88 页](SDTMIG_v3.4.pdf#page=88) 假设 14–15。SE 和 SV 的持续时间仅在直接采集时考虑。全库 127 个候选项仍需与模型使用限制逐条复核。
- **标签**　[Define-XML 2.1 官方说明](SDTMIG_v3.4_来源文件/Define.html) 在规则 266 的 Coping Strategy 中说明，针对 SDTMIG 3.3、3.4 及之后版本，不应机械实施该规则。实际数据与 Define 的标签是否一致仍要单独核对。
- **复查范围**　1,917 个标准变量有规格行对应，17 个角色差异符合勘误。复查 1,261 张 Markdown 表及代码表中的 210 条双表配对。XML 片段在文档外壳内通过 XSD 检查。前次记录的 13 个 P21 与 NCI 术语可扩展属性差异仍需区分来源。未执行真实项目递交校验。

## 本轮下载原文

官网文章没有固定页码，按标题定位。以下为原始 HTML 和 SHA-256。

- [Can I add this variable to my SDTMIG dataset?](SDTMIG_v3.4_来源文件/SDTM_追加变量判定.html) · [官网](https://www.cdisc.org/kb/articles/can-i-add-variable-my-sdtmig-dataset)
  - `142bba773a6d0d6cd54fadaf5874c348e9576f614cf37e09a9b91c1d3b6472e8`
- [Variable Metadata Has Changed in SDTM v2.0. How Does This Affect SDTMIG v3.4?](SDTMIG_v3.4_来源文件/SDTM20_元数据变化.html) · [官网](https://www.cdisc.org/kb/articles/variable-metadata-has-changed-sdtm-v2-0-how-does-affect-sdtmig-v3-4)
  - `4c829c41bb4c41fed9cea42a1b95a4f7b7e0bd2d702e79a7dfd4853ba796729a`

## 待取得全文

优先级依次为 [SDTM 2.0](https://www.cdisc.org/standards/foundational/sdtm/sdtm-v2-0)、[MSG 2.0](https://www.cdisc.org/standards/foundational/sdtm/sdtm-metadata-submission-guidelines-v2-0)、[Define-XML 2.1](https://www.cdisc.org/standards/data-exchange/define-xml/define-xml-v2-1)。随后核对 [SDTMIG 3.3](https://www.cdisc.org/standards/foundational/sdtmig/sdtmig-v3-3)、[器械 IG](https://www.cdisc.org/standards/foundational/medical-devices-sdtmig/sdtmig-medical-devices-v1-1) 及账号有权取得的补充资料。登录后实际可下载范围以账号授权为准。
