# SDTMIG v3.4 来源索引

**第五轮补充**　[规范全文及官方发布包](SDTMIG_v3.4_来源文件/CDISC_登录下载/下载目录.md) · [原文复审报告](SDTM-IG教学_第五轮原文复审报告.md) · [变量模型对照](SDTMIG_v3.4_来源文件/CDISC_登录下载/2044行变量模型对照.md)

[第四轮复审](SDTM-IG教学_第四轮核实与复审报告.md) · [标准外内容与取舍](SDTM-IG教学_标准外内容清单.md) · [变量和数据集逐行出处](SDTMIG_v3.4_来源文件/变量逐行出处.md) · [代码表逐行出处](SDTMIG_v3.4_来源文件/代码表逐行出处.md) · [校验规则出处](SDTMIG_v3.4_来源文件/校验规则出处.md)

## 先查哪一份

1. **实施口径**　[本地 IG 第 3.4 版](SDTMIG_v3.4.pdf) 共 461 页。域概览见 [IG 第 17 页](SDTMIG_v3.4.pdf#page=17) 至第 20 页，键见 [IG 第 21 页](SDTMIG_v3.4.pdf#page=21)，变量次序见 [IG 第 22 页](SDTMIG_v3.4.pdf#page=22)。概览、各域规格和示例有差别时，先查同版勘误和域假设。
2. **官方更正**　[CDISC 发布页](https://www.cdisc.org/standards/foundational/sdtmig/sdtmig-v3-4) 的 Errors 和 Known Issues 已保存为 [HTML 原页](SDTMIG_v3.4_官方勘误_官网原页.html)。[离线勘误阅读版](SDTMIG_v3.4_官方勘误.pdf) 由网页排版。[勘误 第 1 页](SDTMIG_v3.4_官方勘误.pdf#page=1) 收录关联、SV、UR、SE、QEVAL，[勘误 第 2 页](SDTMIG_v3.4_官方勘误.pdf#page=2) 收录 17 个角色与 PPDY，[勘误 第 3 页](SDTMIG_v3.4_官方勘误.pdf#page=3) 收录 QORIG。三页为本地页序，官网没有对应印刷页码。
3. **术语**　[代码表逐行出处](SDTMIG_v3.4_来源文件/代码表逐行出处.md) 逐行列出三个版本的完整 ODM 精确匹配及同版 PDF 页码。术语含义看所属码表和提交值列，区分同义词。不把 P21 本地加工副本用作 NCI 原版的替代。2024 年 3 月及 2025 年两版另用于复核 RACE、ETHNIC 历史属性。
4. **Define 与校验**　[本地 Define 2.1 架构入口](SDTMIG_v3.4_来源文件/XSD/cdisc-define-2.1/define2-1-0.xsd) 与其引用的 ODM、ARM、XML 架构一并留存。来源为本机既有校验目录，未能独立确认原安装包的发布批次。[校验规则出处](SDTMIG_v3.4_来源文件/校验规则出处.md) 按 XML 行号和规则号定位。规则文件与验证引擎是两部分。
5. **美国递交**　[目录 v11.1](SDTMIG_v3.4_来源文件/FDA_Catalog.xlsx) 的 `Submission Data Standards` 第 29、34 行，[联邦公报 第 1 页](SDTMIG_v3.4_来源文件/FDA_FR.pdf#page=1) 至第 2 页，[拒收标准 第 10 页](SDTMIG_v3.4_来源文件/FDA_TRCA.pdf#page=10)。[FDA TCG 第 21 页](SDTMIG_v3.4_来源文件/FDA_TCG.pdf#page=21) 涉及命名和编码，第 26 页涉及 LB 与 LC，第 27 页涉及研究开始日期，第 89 页起为临床 TS 参数参考。[FDA 2016 第 13 页](SDTMIG_v3.4_来源文件/FDA_Race2016.pdf#page=13) 至第 14 页仅作历史采集依据。
6. **传输**　[SAS 文件布局 第 5 页](SDTMIG_v3.4_来源文件/SAS_XPT.pdf#page=5) 至第 6 页给出标签字段。旧传输格式的字符容量见 [SAS KB0041592 的功能差异说明](https://sas.service-now.com/csm/en/new-sas-transport-format-and-tools-available?id=kb_article_view&sysparm_article=KB0041592)。已保存 [SAS 正文离线版](SDTMIG_v3.4_来源文件/SAS_KB0041592.html)。按交付编码核字节，尤其是非 ASCII 文本。

## 来源边界

- 已保存本轮取得的原始下载件和使用到的本机配置。网页版标准说明按页面标题或章节定位。XML、XSD 和 Excel 用元素、编号、行号或工作表定位。文中给出的 PDF 页码按文件自首页起算。示例页仅证明原例内容。
- CDISC 的 SDTM 2.0、MSG 2.0、Define-XML 2.1、器械 IG、旧版 IG 及 Dataset-JSON 等 HTML 是公开发布说明。第五轮已取得上述主要规范全文和 Racec-Ethnicc 映射工作簿，会员区差异文件仍未取得。NCI 存档、术语申请和 SAS 支持站的动态 HTML 可能需要联网。用公开 NCI 原表取代已返回 404 的旧检索入口。
- 既有讲义出现的外部量表、授权词典、国家标准、医学换算、中文申报要求及项目假设没有全部原始依据。未取得 MedDRA、WHODrug、GB/T 全文或可用于本项目的 CDE 递交规范，不将其当作已验证的本地来源。详见[待取舍清单](SDTM-IG教学_标准外内容清单.md)。
- [用户提供的清单](SDTMIG_v3.4_来源文件/第四轮清单原件.md) 是审阅输入。修订结论和原始建议分开保存。[SHA-256 清单](SDTMIG_v3.4_来源文件/SHA256.txt) 的相对路径从 IG PDF 所在目录起算。

## 本轮来源文件

| 本地文件 | 来源或用途 |
|---|---|
| [SDTMIG_v3.4.pdf](SDTMIG_v3.4.pdf) | 用户已有本地原版，2021-11-29 |
| [SDTMIG_v3.4_官方勘误.pdf](SDTMIG_v3.4_官方勘误.pdf) | 本轮制作，正文来自同目录官网原页 |
| [SDTMIG_v3.4_官方勘误_官网原页.html](SDTMIG_v3.4_官方勘误_官网原页.html) | [CDISC 官网](https://www.cdisc.org/standards/foundational/sdtmig/sdtmig-v3-4) |
| [CT.html](SDTMIG_v3.4_来源文件/CT.html) | [下载来源](https://www.cdisc.org/standards/terminology/controlled-terminology) |
| [DatasetJSON.html](SDTMIG_v3.4_来源文件/DatasetJSON.html) | [下载来源](https://www.cdisc.org/standards/data-exchange/dataset-json/dataset-json-v1-1) · 发布说明或资源入口 |
| [Define.html](SDTMIG_v3.4_来源文件/Define.html) | [下载来源](https://www.cdisc.org/standards/data-exchange/define-xml/define-xml-v2-1) · 发布说明或资源入口 |
| [DefineCT_2026-03-27.odm.xml](SDTMIG_v3.4_来源文件/DefineCT_2026-03-27.odm.xml) | [下载来源](https://evs.nci.nih.gov/ftp1/CDISC/Define-XML/Archive/Define-XML%20Terminology%202026-03-27.odm.xml) |
| [DefineCT_2026-03-27.pdf](SDTMIG_v3.4_来源文件/DefineCT_2026-03-27.pdf) | [下载来源](https://evs.nci.nih.gov/ftp1/CDISC/Define-XML/Archive/Define-XML%20Terminology%202026-03-27.pdf) |
| [FDA_Catalog.html](SDTMIG_v3.4_来源文件/FDA_Catalog.html) | [下载来源](https://www.fda.gov/regulatory-information/search-fda-guidance-documents/data-standards-catalog) |
| [FDA_Catalog.xlsx](SDTMIG_v3.4_来源文件/FDA_Catalog.xlsx) | [下载来源](https://www.fda.gov/media/185927/download) |
| [FDA_FR.pdf](SDTMIG_v3.4_来源文件/FDA_FR.pdf) | [下载来源](https://www.govinfo.gov/content/pkg/FR-2023-12-13/pdf/2023-27310.pdf) |
| [FDA_Race2016.pdf](SDTMIG_v3.4_来源文件/FDA_Race2016.pdf) | [下载来源](https://www.fda.gov/media/75453/download) |
| [FDA_StudyData.html](SDTMIG_v3.4_来源文件/FDA_StudyData.html) | [下载来源](https://www.fda.gov/industry/study-data-standards-resources/study-data-submission-cder-and-cber) |
| [FDA_TCG.pdf](SDTMIG_v3.4_来源文件/FDA_TCG.pdf) | [下载来源](https://www.fda.gov/media/153632/download) |
| [FDA_TRC.pdf](SDTMIG_v3.4_来源文件/FDA_TRC.pdf) | [下载来源](https://www.fda.gov/media/124698/download) |
| [FDA_TRCA.pdf](SDTMIG_v3.4_来源文件/FDA_TRCA.pdf) | [下载来源](https://www.fda.gov/media/160968/download) |
| [MD.html](SDTMIG_v3.4_来源文件/MD.html) | [下载来源](https://www.cdisc.org/standards/foundational/medical-devices-sdtmig/sdtmig-medical-devices-v1-1) · 发布说明或资源入口 |
| [MSG.html](SDTMIG_v3.4_来源文件/MSG.html) | [下载来源](https://www.cdisc.org/standards/foundational/sdtm/sdtm-metadata-submission-guidelines-v2-0) · 发布说明或资源入口 |
| [NCI_Archive.html](SDTMIG_v3.4_来源文件/NCI_Archive.html) | [下载来源](https://evs.nci.nih.gov/ftp1/CDISC/) · 动态站点入口 |
| [NCI_Request.html](SDTMIG_v3.4_来源文件/NCI_Request.html) | [下载来源](https://ncitermform.nci.nih.gov/) · 动态站点入口 |
| [NCIdef.json](SDTMIG_v3.4_来源文件/NCIdef.json) | [下载来源](https://evs.nci.nih.gov/ftp1/folder?folder=CDISC/Define-XML/Archive/) |
| [NCIfolder.json](SDTMIG_v3.4_来源文件/NCIfolder.json) | [下载来源](https://evs.nci.nih.gov/ftp1/folder?folder=CDISC/SDTM/Archive/SDTM/) |
| [P21_Define21_FDA_2508.1.xml](SDTMIG_v3.4_来源文件/P21_Define21_FDA_2508.1.xml) | 本机 Pinnacle 21 Community / 2508.1/Define-XML 2.1 (FDA).xml |
| [P21_DefineCT.xml](SDTMIG_v3.4_来源文件/P21_DefineCT.xml) | 本机 Pinnacle 21 Community / data/CDISC/Define-XML/2.1.0/Define-XML Terminology.odm.xml |
| [P21_SDTM_CT_2024-03-29.xml](SDTMIG_v3.4_来源文件/P21_SDTM_CT_2024-03-29.xml) | 本机 Pinnacle 21 Community / configs/data/CDISC/SDTM/2024-03-29/SDTM Terminology.odm.xml |
| [P21_SDTM_CT_2024-09-27.xml](SDTMIG_v3.4_来源文件/P21_SDTM_CT_2024-09-27.xml) | 本机 Pinnacle 21 Community / data/CDISC/SDTM/2024-09-27/SDTM Terminology.odm.xml |
| [P21_SDTM_CT_2025-03-28.xml](SDTMIG_v3.4_来源文件/P21_SDTM_CT_2025-03-28.xml) | 本机 Pinnacle 21 Community / configs/data/CDISC/SDTM/2025-03-28/SDTM Terminology.odm.xml |
| [P21_SDTM_CT_2025-09-26.xml](SDTMIG_v3.4_来源文件/P21_SDTM_CT_2025-09-26.xml) | 本机 Pinnacle 21 Community / configs/data/CDISC/SDTM/2025-09-26/SDTM Terminology.odm.xml |
| [P21_SDTM_CT_2026-03-27.xml](SDTMIG_v3.4_来源文件/P21_SDTM_CT_2026-03-27.xml) | 本机 Pinnacle 21 Community / data/CDISC/SDTM/2026-03-27/SDTM Terminology.odm.xml |
| [P21_SDTMIG34_FDA_2508.1.xml](SDTMIG_v3.4_来源文件/P21_SDTMIG34_FDA_2508.1.xml) | 本机 Pinnacle 21 Community / 2508.1/SDTM-IG 3.4 (FDA).xml |
| [QORIG.html](SDTMIG_v3.4_来源文件/QORIG.html) | [下载来源](https://www.cdisc.org/kb/known-issues/qorig-values-not-matching-define-xml-v2-1-origin-type-values) |
| [QRS.html](SDTMIG_v3.4_来源文件/QRS.html) | [下载来源](https://www.cdisc.org/standards/foundational/qrs) · 发布说明或资源入口 |
| [SAS_KB0041592.html](SDTMIG_v3.4_来源文件/SAS_KB0041592.html) | [下载来源](https://sas.service-now.com/csm/en/new-sas-transport-format-and-tools-available?id=kb_article_view&sysparm_article=KB0041592) · 官网渲染后的 article 正文 |
| [SAS_Transport.html](SDTMIG_v3.4_来源文件/SAS_Transport.html) | [下载来源](https://sas.service-now.com/csm/en/new-sas-transport-format-and-tools-available?id=kb_article_view&sysparm_article=KB0041592) · 动态站点入口 |
| [SAS_XPT.pdf](SDTMIG_v3.4_来源文件/SAS_XPT.pdf) | [下载来源](https://www.sas.com/content/dam/sasdam/documents/20260302/record-layout-of-a-sas-version-5-or-6-data-set-in-sas-transport-xport-format.pdf) |
| [SDTM20.html](SDTMIG_v3.4_来源文件/SDTM20.html) | [下载来源](https://www.cdisc.org/standards/foundational/sdtm/sdtm-v2-0) · 发布说明或资源入口 |
| [SDTM_CT_2024-03-29.odm.xml](SDTMIG_v3.4_来源文件/SDTM_CT_2024-03-29.odm.xml) | [下载来源](https://evs.nci.nih.gov/ftp1/CDISC/SDTM/Archive/SDTM/SDTM%20Terminology%202024-03-29.odm.xml) |
| [SDTM_CT_2024-03-29.pdf](SDTMIG_v3.4_来源文件/SDTM_CT_2024-03-29.pdf) | [下载来源](https://evs.nci.nih.gov/ftp1/CDISC/SDTM/Archive/SDTM/SDTM%20Terminology%202024-03-29.pdf) |
| [SDTM_CT_2024-09-27.odm.xml](SDTMIG_v3.4_来源文件/SDTM_CT_2024-09-27.odm.xml) | [下载来源](https://evs.nci.nih.gov/ftp1/CDISC/SDTM/Archive/SDTM/SDTM%20Terminology%202024-09-27.odm.xml) |
| [SDTM_CT_2024-09-27.pdf](SDTMIG_v3.4_来源文件/SDTM_CT_2024-09-27.pdf) | [下载来源](https://evs.nci.nih.gov/ftp1/CDISC/SDTM/Archive/SDTM/SDTM%20Terminology%202024-09-27.pdf) |
| [SDTM_CT_2025-03-28.odm.xml](SDTMIG_v3.4_来源文件/SDTM_CT_2025-03-28.odm.xml) | [下载来源](https://evs.nci.nih.gov/ftp1/CDISC/SDTM/Archive/SDTM/SDTM%20Terminology%202025-03-28.odm.xml) |
| [SDTM_CT_2025-03-28.pdf](SDTMIG_v3.4_来源文件/SDTM_CT_2025-03-28.pdf) | [下载来源](https://evs.nci.nih.gov/ftp1/CDISC/SDTM/Archive/SDTM/SDTM%20Terminology%202025-03-28.pdf) |
| [SDTM_CT_2025-09-26.odm.xml](SDTMIG_v3.4_来源文件/SDTM_CT_2025-09-26.odm.xml) | [下载来源](https://evs.nci.nih.gov/ftp1/CDISC/SDTM/Archive/SDTM/SDTM%20Terminology%202025-09-26.odm.xml) |
| [SDTM_CT_2025-09-26.pdf](SDTMIG_v3.4_来源文件/SDTM_CT_2025-09-26.pdf) | [下载来源](https://evs.nci.nih.gov/ftp1/CDISC/SDTM/Archive/SDTM/SDTM%20Terminology%202025-09-26.pdf) |
| [SDTM_CT_2026-03-27.odm.xml](SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.odm.xml) | [下载来源](https://evs.nci.nih.gov/ftp1/CDISC/SDTM/Archive/SDTM/SDTM%20Terminology%202026-03-27.odm.xml) |
| [SDTM_CT_2026-03-27.pdf](SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf) | [下载来源](https://evs.nci.nih.gov/ftp1/CDISC/SDTM/Archive/SDTM/SDTM%20Terminology%202026-03-27.pdf) |
| [SDTM_CT_2026-09-25.odm.xml](SDTMIG_v3.4_来源文件/SDTM_CT_2026-09-25.odm.xml) | [下载来源](https://evs.nci.nih.gov/ftp1/CDISC/SDTM/Archive/SDTM/SDTM%20Terminology%202026-09-25.odm.xml) |
| [SDTM_CT_2026-09-25.pdf](SDTMIG_v3.4_来源文件/SDTM_CT_2026-09-25.pdf) | [下载来源](https://evs.nci.nih.gov/ftp1/CDISC/SDTM/Archive/SDTM/SDTM%20Terminology%202026-09-25.pdf) |
| [SDTMIG33.html](SDTMIG_v3.4_来源文件/SDTMIG33.html) | [下载来源](https://www.cdisc.org/standards/foundational/sdtmig/sdtmig-v3-3) · 发布说明或资源入口 |
| [XML.html](SDTMIG_v3.4_来源文件/XML.html) | [下载来源](https://www.w3.org/TR/xml/) |
| [arm-extension.xsd](SDTMIG_v3.4_来源文件/XSD/cdisc-arm-1.0/arm-extension.xsd) | 本机既有 XSD 及依赖 |
| [arm-ns.xsd](SDTMIG_v3.4_来源文件/XSD/cdisc-arm-1.0/arm-ns.xsd) | 本机既有 XSD 及依赖 |
| [arm1-0-0.xsd](SDTMIG_v3.4_来源文件/XSD/cdisc-arm-1.0/arm1-0-0.xsd) | 本机既有 XSD 及依赖 |
| [define-enumerations.xsd](SDTMIG_v3.4_来源文件/XSD/cdisc-define-2.1/define-enumerations.xsd) | 本机既有 XSD 及依赖 |
| [define-extension.xsd](SDTMIG_v3.4_来源文件/XSD/cdisc-define-2.1/define-extension.xsd) | 本机既有 XSD 及依赖 |
| [define-ns.xsd](SDTMIG_v3.4_来源文件/XSD/cdisc-define-2.1/define-ns.xsd) | 本机既有 XSD 及依赖 |
| [define2-1-0.xsd](SDTMIG_v3.4_来源文件/XSD/cdisc-define-2.1/define2-1-0.xsd) | 本机既有 XSD 及依赖 |
| [ODM1-3-2-foundation.xsd](SDTMIG_v3.4_来源文件/XSD/cdisc-odm-1.3.2/ODM1-3-2-foundation.xsd) | 本机既有 XSD 及依赖 |
| [ODM1-3-2.xsd](SDTMIG_v3.4_来源文件/XSD/cdisc-odm-1.3.2/ODM1-3-2.xsd) | 本机既有 XSD 及依赖 |
| [xlink.xsd](SDTMIG_v3.4_来源文件/XSD/core/xlink.xsd) | 本机既有 XSD 及依赖 |
| [xml.xsd](SDTMIG_v3.4_来源文件/XSD/core/xml.xsd) | 本机既有 XSD 及依赖 |
| [xmldsig-core-schema.xsd](SDTMIG_v3.4_来源文件/XSD/core/xmldsig-core-schema.xsd) | 本机既有 XSD 及依赖 |
| [第四轮清单原件.md](SDTMIG_v3.4_来源文件/第四轮清单原件.md) | 用户桌面清单原件 |
