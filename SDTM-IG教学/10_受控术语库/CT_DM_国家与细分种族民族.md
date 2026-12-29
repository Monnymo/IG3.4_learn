---
title: CT_DM 国家与细分种族民族受控术语库
tags:
  - SDTM
  - SDTMIG34
  - CT
  - DM
  - 受控术语
  - COUNTRY
  - RACEC
  - ETHNIC
category: 受控术语库
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
related:
  - "[[DM_人口学]]"
  - "[[07_受控术语与编码]]"
  - "[[SUPP_补充限定]]"
  - "[[00_SDTM教程总索引]]"
created: 2026-12-20
updated: 2026-12-20
---

# CT_DM 国家与细分种族民族受控术语库

> 取值原则 [IG 第 36 页](../../SDTMIG_v3.4.pdf#page=36) · [SDTM CT 2026-03-27 第 1 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=1) · [来源索引](../../SDTMIG_v3.4_来源索引.md) · [三版 CT 逐行对照](../../SDTMIG_v3.4_来源文件/代码表逐行出处.md)
> 未单列版本的补充查表链接以 2026-03-27 为参照。项目示例、译名与换算须按实际来源核对。

> [!summary] 使用说明
> - 本文档是 [[DM_人口学]] 的配套受控术语与外部代码表外链参考，避免大体积码表挤占域主文档篇幅。
> - **适用范围**：
>   1. `DM.COUNTRY`：ISO 3166-1 Alpha-3 常用国家与地区代码对照表（65+ 个多中心试验高频条目）。
>   2. `SUPPDM.QVAL`（`QNAM = CRACEn`）：CDISC `(RACEC)`（`C128689`，Extensible = Yes）及 `Racec-Ethnicc Codetable` 细分种族归类参考。
>   3. `SUPPDM.QVAL`（`QNAM = ETHNICn`）：中国民族（汉族及主要少数民族）`SUPPDM` 映射参考（依据 SDTMIG v3.4 Section 5.2 Example 5）。
> - **权威版本提醒**：具体项目**必须**以项目锁定的 **CDISC CT 发布版本**（NCI EVS: `https://www.cdisc.org/standards/terminology/controlled-terminology`）以及目标监管机构最新 **Technical Conformance Guide (TCG)**（FDA / NMPA / PMDA / EMA）为准。

返回：[[DM_人口学]] ｜ 总索引：[[00_SDTM教程总索引]] ｜ 基础：[[07_受控术语与编码]]

---

## 1. `COUNTRY` — ISO 3166-1 Alpha-3 常用国家与地区代码对照表

> [!warning] SDTMIG v3.4 重要变更与监管机构差异
> - 在 SDTMIG v3.4 中，规范表的 `Controlled Terms, Codelist or Format` 列已**清空**（不再硬写 `ISO 3166-1 Alpha-3`），改在 **CDISC Notes** 中说明：*"Generally represented using ISO 3166-1 Alpha-3. Note that regulatory agency specific requirements (e.g., US FDA) may require other terminologies; in such cases, follow regulatory requirements."*
> - **常见差异提示**：
>   - **US FDA**：要求参考 FDA Study Data Technical Conformance Guide 指定的 ISO 3166-1 **Alpha-3**（并注意部分特殊地区代码及 FDA GENC/NCI 核查要求）。
>   - **中国 NMPA / 其他地区**：一般同样采用 **ISO 3166-1 Alpha-3**（如 `CHN`），但提交前务必核对当期申报技术指南。
> - **注意**：`COUNTRY` 记录的是**研究中心（Investigator Site）所在国家/地区**，**不是**受试者的国籍或出生地。
> - **切勿填错**：临床编程最常见错误是直接照搬 EDC 中的两字母 **Alpha-2**（如 `CN`、`US`、`JP`）或中文/英文全称（如 `China`、`中国`）。

### 1.1 亚太地区（高频）

| Alpha-3（SDTM 推荐） | Alpha-2（勿填） | 英文标准名（ISO 3166-1） | 中文名称 | 备注 |
|---|---|---|---|---|
| `CHN` | `CN` | China | 中国 | 中国大陆中心 |
| `HKG` | `HK` | Hong Kong | 中国香港 | ISO 3166-1 单独分配的地区代码 |
| `MAC` | `MO` | Macao | 中国澳门 | ISO 3166-1 单独分配的地区代码 |
| `TWN` | `TW` | Taiwan, Province of China | 中国台湾 | ISO 3166-1 单独分配的地区代码 |
| `JPN` | `JP` | Japan | 日本 | PMDA 常用 |
| `KOR` | `KR` | Korea, Republic of | 韩国 | |
| `SGP` | `SG` | Singapore | 新加坡 | |
| `MYS` | `MY` | Malaysia | 马来西亚 | |
| `THA` | `TH` | Thailand | 泰国 | |
| `PHL` | `PH` | Philippines | 菲律宾 | |
| `VNM` | `VN` | Viet Nam | 越南 | |
| `IDN` | `ID` | Indonesia | 印度尼西亚 | |
| `IND` | `IN` | India | 印度 | |
| `PAK` | `PK` | Pakistan | 巴基斯坦 | |
| `BGD` | `BD` | Bangladesh | 孟加拉国 | |
| `LKA` | `LK` | Sri Lanka | 斯里兰卡 | |
| `AUS` | `AU` | Australia | 澳大利亚 | |
| `NZL` | `NZ` | New Zealand | 新西兰 | |

### 1.2 北美与拉丁美洲

| Alpha-3（SDTM 推荐） | Alpha-2（勿填） | 英文标准名（ISO 3166-1） | 中文名称 | 备注 |
|---|---|---|---|---|
| `USA` | `US` | United States of America | 美国 | FDA 常用 |
| `CAN` | `CA` | Canada | 加拿大 | |
| `MEX` | `MX` | Mexico | 墨西哥 | |
| `BRA` | `BR` | Brazil | 巴西 | |
| `ARG` | `AR` | Argentina | 阿根廷 | |
| `CHL` | `CL` | Chile | 智利 | |
| `COL` | `CO` | Colombia | 哥伦比亚 | |
| `PER` | `PE` | Peru | 秘鲁 | |
| `PRI` | `PR` | Puerto Rico | 波多黎各 | 独立地区代码（美国境外领地） |

### 1.3 欧洲地区（西欧 / 北欧 / 中东欧）

| Alpha-3（SDTM 推荐） | Alpha-2（勿填） | 英文标准名（ISO 3166-1） | 中文名称 | 备注 |
|---|---|---|---|---|
| `GBR` | `GB` | United Kingdom of Great Britain and Northern Ireland | 英国 | ⚠️ 勿写成 `UK` |
| `DEU` | `DE` | Germany | 德国 | ⚠️ 勿写成 `GER` |
| `FRA` | `FR` | France | 法国 | |
| `ITA` | `IT` | Italy | 意大利 | |
| `ESP` | `ES` | Spain | 西班牙 | |
| `PRT` | `PT` | Portugal | 葡萄牙 | |
| `NLD` | `NL` | Netherlands | 荷兰 | ⚠️ 勿写成 `NED` |
| `BEL` | `BE` | Belgium | 比利时 | |
| `CHE` | `CH` | Switzerland | 瑞士 | ⚠️ 勿写成 `SUI` |
| `AUT` | `AT` | Austria | 奥地利 | |
| `IRL` | `IE` | Ireland | 爱尔兰 | |
| `LUX` | `LU` | Luxembourg | 卢森堡 | |
| `SWE` | `SE` | Sweden | 瑞典 | |
| `NOR` | `NO` | Norway | 挪威 | |
| `DNK` | `DK` | Denmark | 丹麦 | |
| `FIN` | `FI` | Finland | 芬兰 | |
| `ISL` | `IS` | Iceland | 冰岛 | |
| `POL` | `PL` | Poland | 波兰 | |
| `CZE` | `CZ` | Czechia | 捷克 | |
| `SVK` | `SK` | Slovakia | 斯洛伐克 | |
| `HUN` | `HU` | Hungary | 匈牙利 | |
| `ROU` | `RO` | Romania | 罗马尼亚 | |
| `BGR` | `BG` | Bulgaria | 保加利亚 | |
| `GRC` | `GR` | Greece | 希腊 | |
| `HRV` | `HR` | Croatia | 克罗地亚 | |
| `SVN` | `SI` | Slovenia | 斯洛文尼亚 | |
| `SRB` | `RS` | Serbia | 塞尔维亚 | |
| `EST` | `EE` | Estonia | 爱沙尼亚 | |
| `LVA` | `LV` | Latvia | 拉脱维亚 | |
| `LTU` | `LT` | Lithuania | 立陶宛 | |
| `UKR` | `UA` | Ukraine | 乌克兰 | |
| `RUS` | `RU` | Russian Federation | 俄罗斯 | |
| `GEO` | `GE` | Georgia | 格鲁吉亚 | |

### 1.4 中东与非洲

| Alpha-3（SDTM 推荐） | Alpha-2（勿填） | 英文标准名（ISO 3166-1） | 中文名称 | 备注 |
|---|---|---|---|---|
| `TUR` | `TR` | Türkiye | 土耳其 | |
| `ISR` | `IL` | Israel | 以色列 | |
| `SAU` | `SA` | Saudi Arabia | 沙特阿拉伯 | |
| `ARE` | `AE` | United Arab Emirates | 阿联酋 | |
| `EGY` | `EG` | Egypt | 埃及 | |
| `ZAF` | `ZA` | South Africa | 南非 | |
| `NGA` | `NG` | Nigeria | 尼日利亚 | |
| `KEN` | `KE` | Kenya | 肯尼亚 | |
| `MAR` | `MA` | Morocco | 摩洛哥 | |

> [!tip] 易混淆 Alpha-3 避坑速记
> 体育赛事/奥运会三字母码与 ISO 3166-1 Alpha-3 常常**不同**！临床编程务必查表：
> - 德国：`DEU`（不是 `GER`）
> - 瑞士：`CHE`（不是 `SUI`）
> - 英国：`GBR`（不是 `UK`）
> - 荷兰：`NLD`（不是 `NED`）
> - 丹麦：`DNK`（不是 `DEN`）
> - 希腊：`GRC`（不是 `GRE`）
> - 南非：`ZAF`（不是 `RSA`）
> - 葡萄牙：`PRT`（不是 `POR`）
> - 马来西亚：`MYS`（不是 `MAS`）
> - 菲律宾：`PHL`（不是 `PHI`）
> - 印度尼西亚：`IDN`（不是 `INA`）
> - 韩国：`KOR`（注意区分朝鲜 `PRK`）

---

## 2. `(RACEC)` 与 `Racec-Ethnicc Codetable` 细分种族归类对照表

### 2.1 Codelist 基本信息

> 配合 Define-XML 2.1 时，直接采集的数据用 `QORIG=Collected`。CRF 页码或外部数据来源另记。推导和指派的值按实际来源区分。

| 属性 | 值 |
|---|---|
| Codelist Name | `RACEC`（Collected Race / 细分收集种族） |
| NCI Codelist Code | `C128689` [SDTM CT 2026-03-27 第 1407 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=1407) |
| Extensible | **Yes**（可扩展） |
| 关联映射表 | [CDISC 映射工作簿](../../SDTMIG_v3.4_来源文件/CDISC_登录下载/Racec-Ethnicc_Codetable_Mapping_2026-03-27.xlsx) 的 `Notice of Deprecation!A1` 说明，自 2026-03-27 第 61 包起，RACE 和 ETHNIC 码表已弃用，映射表也停止维护。IG 3.4 的变量规格仍见 [IG 3.4 第 63 页](../../SDTMIG_v3.4_来源文件/CDISC_登录下载/SDTMIG_v3.4-FINAL_2022-07-21.pdf#page=63)。 |
| 典型存放位置 | `SUPPDM`：`QNAM = CRACEn`（如 `CRACE3`、`CRACE8`），`QLABEL = Collected Race n`，`QORIG = Collected` |
| 与 `DM.RACE` 的关系 | `DM.RACE` 存放 FDA 五大标准高阶分类（单选）或 `MULTIPLE` / `OTHER` / `UNKNOWN` / `NOT REPORTED`；细分种族逐条存入 `SUPPDM` 的 `CRACEn`（见 SDTMIG v3.4 Assumptions 6 / 6a 及 Examples 4 & 6） |

> [!note] 编号 `n` 的命名规则说明
> - 在 SDTMIG v3.4 Examples 4 & 6 中，`SUPPDM.QNAM = CRACEn` 的 `n` 可以对应 CRF 选项序号（如 Example 4 中 `CHINESE`→`CRACE8`、`KOREAN`→`CRACE10`、`RUSSIAN`→`CRACE21`），或按受试者所选细分值依次编号（`CRACE1`, `CRACE2`…）。
> - `QNAM` 最长 **8 个字符**，`QLABEL` 最长 **40 个字符**；`QNAM = CRACE99` 仍仅 7 字符，符合长度要求。
> - **同一项目中必须全研究统一编号规则**，并在 Define-XML 的 `ValueLevel` 元数据及 `aCRF` 中清晰标注。

### 2.2 按 FDA 五大标准 `RACE` 分组的常见细分种族 `(RACEC)`

> ★ 标记供对读 [IG 3.4 第 70 页](../../SDTMIG_v3.4_来源文件/CDISC_登录下载/SDTMIG_v3.4-FINAL_2022-07-21.pdf#page=70) 至第 78 页示例 4、6。其他行是教学补充。[CDISC 映射工作簿](../../SDTMIG_v3.4_来源文件/CDISC_登录下载/Racec-Ethnicc_Codetable_Mapping_2026-03-27.xlsx) 的 `Notice of Deprecation!A1` 说明，自 2026-03-27 第 61 包起，RACE 和 ETHNIC 码表已弃用，映射表也停止维护。IG 3.4 的变量规格仍见 [IG 3.4 第 63 页](../../SDTMIG_v3.4_来源文件/CDISC_登录下载/SDTMIG_v3.4-FINAL_2022-07-21.pdf#page=63)。

> 下表的页码用于核对 RACEC 细分值。行号指 [CDISC 映射工作簿](../../SDTMIG_v3.4_来源文件/CDISC_登录下载/Racec-Ethnicc_Codetable_Mapping_2026-03-27.xlsx) 的 `RACEC_Mapping_2026-03-27` 工作表，按 B 列精确匹配，D、E 列为上级代码和名称。教学归类仍须按项目批准的映射确认。见 [逐行核对](../../SDTMIG_v3.4_来源文件/CDISC_登录下载/种族族裔映射核对.md)。

| 对应高阶 `DM.RACE` | 细分 `SUPPDM.QVAL`（`CRACEn`） | 中文释义 | IG 示例及 RACEC 预置状态 |
|---|---|---|---|
| **`AMERICAN INDIAN OR ALASKA NATIVE`** | `ALASKA NATIVE` ★ | 阿拉斯加原住民 | Ex4 (p.72) [SDTM CT 2026-03-27 第 1407 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=1407) 映射表第 2 行。 |
| | `AMERICAN INDIAN` ★ | 美洲印第安人 | Ex4 (p.72) [SDTM CT 2026-03-27 第 1407 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=1407) 映射表第 3 行。 |
| | `CARIBBEAN INDIAN` ★ | 加勒比印第安人 | Ex4 (p.72) [SDTM CT 2026-03-27 第 1407 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=1407) 映射表第 10 行。 |
| | `CENTRAL AMERICAN INDIAN` ★ | 中美洲印第安人 | Ex4 (p.72) [SDTM CT 2026-03-27 第 1407 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=1407) 映射表第 11 行。 |
| | `SOUTH AMERICAN INDIAN` | 南美洲印第安人 | 2026-03-27 预置 [SDTM CT 2026-03-27 第 1408 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=1408) 映射表第 17 行。 |
| **`ASIAN`** | `ASIAN AMERICAN` ★ | 亚裔美国人 | Ex4/6 (p.73, 77) [SDTM CT 2026-03-27 第 1407 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=1407) 映射表第 21 行。 |
| | `ASIAN INDIAN` ★ | 印度裔（亚洲印度） | Ex4/6 (p.73, 77) [SDTM CT 2026-03-27 第 1407 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=1407) 映射表第 22 行。 |
| | `BANGLADESHI` ★ | 孟加拉裔 | Ex4/6 (p.73, 77) [SDTM CT 2026-03-27 第 1407 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=1407) 映射表第 23 行。 |
| | `CHINESE` ★ | 华裔 / 中国人 | Ex4/6 (p.73, 74, 77) [SDTM CT 2026-03-27 第 1407 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=1407) 映射表第 30 行。 |
| | `JAPANESE` ★ | 日本裔 | Ex4/6 (p.73, 77, 78) [SDTM CT 2026-03-27 第 1407 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=1407) 映射表第 37 行。 |
| | `KOREAN` ★ | 朝鲜/韩国裔 | Ex4/6 (p.73, 74, 77) [SDTM CT 2026-03-27 第 1407 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=1407) 映射表第 38 行。 |
| | `FILIPINO` | 菲律宾裔 | 2026-03-27 预置 [SDTM CT 2026-03-27 第 1407 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=1407) 映射表第 32 行。 |
| | `VIETNAMESE` | 越南裔 | 2026-03-27 预置 [SDTM CT 2026-03-27 第 1408 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=1408) 映射表第 54 行。 |
| | `THAI` | 泰国裔 | 2026-03-27 预置 [SDTM CT 2026-03-27 第 1408 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=1408) 映射表第 53 行。 |
| | `MALAYSIAN` | 马来西亚裔 | 2026-03-27 预置 [SDTM CT 2026-03-27 第 1407 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=1407) 映射表第 41 行。 |
| | `INDONESIAN` | 印度尼西亚裔 | 2026-03-27 预置 [SDTM CT 2026-03-27 第 1407 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=1407) 映射表第 35 行。 |
| | `PAKISTANI` | 巴基斯坦裔 | 2026-03-27 预置 [SDTM CT 2026-03-27 第 1408 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=1408) 映射表第 46 行。 |
| | `SRI LANKAN` | 斯里兰卡裔 | 2026-03-27 预置 [SDTM CT 2026-03-27 第 1408 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=1408) 映射表第 50 行。 |
| | `OTHER ASIAN` | 其他亚裔 | 2026-03-27 RACEC 未命中。需确认能否采用扩展。 映射表 B 列无精确匹配，归类待项目确认。 |
| **`BLACK OR AFRICAN AMERICAN`** | `AFRICAN` ★ | 非洲人 | Ex4/6 (p.73, 77) [SDTM CT 2026-03-27 第 1407 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=1407) 映射表第 56 行。 |
| | `AFRICAN AMERICAN` ★ | 非裔美国人 | Ex4/6 (p.73, 77, 78) [SDTM CT 2026-03-27 第 1407 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=1407) 映射表第 57 行。 |
| | `AFRICAN CARIBBEAN` ★ | 非裔加勒比人 | Ex4/6 (p.73, 77) [SDTM CT 2026-03-27 第 1407 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=1407) 映射表第 58 行。 |
| | `BAHAMIAN` ★ | 巴哈马人 | Ex4/6 (p.73, 77) [SDTM CT 2026-03-27 第 1407 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=1407) 映射表第 59 行。 |
| | `BARBADIAN` ★ | 巴巴多斯人 | Ex4/6 (p.73, 77) [SDTM CT 2026-03-27 第 1407 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=1407) 映射表第 60 行。 |
| | `BLACK` ★ | 黑人 | Ex4/6 (p.73, 77, 78) [SDTM CT 2026-03-27 第 1407 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=1407) 映射表第 63 行。 |
| | `BLACK CENTRAL AMERICAN` ★ | 中美洲黑人 | Ex4/6 (p.73, 77) [SDTM CT 2026-03-27 第 1407 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=1407) 映射表第 64 行。 |
| | `JAMAICAN` | 牙买加人 | 2026-03-27 预置 [SDTM CT 2026-03-27 第 1407 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=1407) 映射表第 80 行。 |
| | `HAITIAN` | 海地人 | 2026-03-27 预置 [SDTM CT 2026-03-27 第 1407 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=1407) 映射表第 79 行。 |
| | `NIGERIAN` | 尼日利亚人 | 2026-03-27 预置 [SDTM CT 2026-03-27 第 1407 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=1407) 映射表第 85 行。 |
| | `SOUTH AFRICAN` | 南非黑人 | 2026-03-27 RACEC 未命中。需确认能否采用扩展。 映射表 B 列无精确匹配，归类待项目确认。 |
| **`NATIVE HAWAIIAN OR OTHER PACIFIC ISLANDER`** | `NATIVE HAWAIIAN` | 夏威夷原住民 | 2026-03-27 预置 [SDTM CT 2026-03-27 第 1407 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=1407) 映射表第 106 行。 本组 6 行的上级代码均为 C41219，映射表 E 列为 `NATIVE HAWAIIAN OR PACIFIC ISLANDER`。左列沿用 [SDTM CT 2024-09-27 第 1308 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2024-09-27.pdf#page=1308) 含 OTHER 的 RACE 提交值。 |
| | `GUAMANIAN OR CHAMORRO` | 关岛人或查莫罗人 | 2026-03-27 预置 [SDTM CT 2026-03-27 第 1407 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=1407) 映射表第 101 行。 |
| | `SAMOAN` | 萨摩亚人 | 2026-03-27 预置 [SDTM CT 2026-03-27 第 1408 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=1408) 映射表第 111 行。 |
| | `FIJIAN` | 斐济人 | 2026-03-27 预置 [SDTM CT 2026-03-27 第 1407 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=1407) 映射表第 99 行。 |
| | `TONGAN` | 汤加人 | 2026-03-27 预置 [SDTM CT 2026-03-27 第 1408 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=1408) 映射表第 113 行。 |
| | `OTHER PACIFIC ISLANDER` | 其他太平洋岛民 | 2026-03-27 预置 [SDTM CT 2026-03-27 第 1408 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=1408) 映射表第 108 行。 |
| **`WHITE`** | `ARAB` ★ | 阿拉伯人 | Ex4 (p.73) [SDTM CT 2026-03-27 第 1407 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=1407) 映射表第 118 行。 |
| | `EUROPEAN` ★ | 欧洲人 | Ex4 (p.73) [SDTM CT 2026-03-27 第 1407 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=1407) 映射表第 129 行。 |
| | `MIDDLE EASTERN` ★ | 中东人 | Ex4 (p.73) [SDTM CT 2026-03-27 第 1407 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=1407) 映射表第 142 行。 |
| | `RUSSIAN` ★ | 俄罗斯人 | Ex4 (p.73, 74) [SDTM CT 2026-03-27 第 1408 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=1408) 映射表第 148 行。 |
| | `NORTH AFRICAN` | 北非人 | 2026-03-27 预置 [SDTM CT 2026-03-27 第 1407 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=1407) 映射表第 144 行。 |
| | `CAUCASIAN` | 高加索人（按采集和批准映射处理） | 常见收集词 [SDTM CT 2026-03-27 第 1408 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=1408) 映射表 B 列无精确匹配，归类待项目确认。 |
| | `HISPANIC WHITE` | 西班牙裔白人（注意与 `ETHNIC` 区分） | 常见收集词 映射表 B 列无精确匹配，归类待项目确认。 |

> [!warning] 常见概念误区：RACE ≠ ETHNIC ≠ 国籍
> - `HISPANIC OR LATINO` 属于 **族裔（`ETHNIC`）**，**不属于** `RACE`！如果受试者自称“西班牙裔白人”，应填 `RACE = WHITE`、`ETHNIC = HISPANIC OR LATINO`。
> - 中国受试者的**汉族、苗族、壮族**等在国际多中心提交中的标准映射方法见第 3 节（IG 3.4 Example 5）。

---

## 3. 中国民族（汉族及主要少数民族）`SUPPDM` 映射参考

### 3.1 SDTMIG v3.4 官方映射规则（Example 5，第 74 页）

在中国临床试验（尤其是需要兼顾 **NMPA 国内申报** 与 **FDA/国际多中心合并提交** 的项目）中，CRF 通常收集受试者的“民族”（汉族、苗族、壮族、回族、满族、维吾尔族等）。**SDTMIG v3.4 Example 5（第 74 页）** 给出了官方示范：

| 层级 | 数据集与变量 | 填写规范 | IG 3.4 Example 5 示范值 |
|---|---|---|---|
| 高阶种族 | `DM.RACE` | 统一映射为标准种族大类 | `ASIAN` |
| 高阶族裔 | `DM.ETHNIC` | 依据 FDA 族裔口径（若收集且非拉美裔） | `NOT HISPANIC OR LATINO` |
| 中国民族细分（第 1 项） | `SUPPDM` | `QNAM = ETHNIC1`、`QLABEL = Collected Ethnicity 1`、`QORIG = Collected` | `HAN CHINESE` / `MIAO` |
| 中国民族细分（第 2 项，如有） | `SUPPDM` | `QNAM = ETHNIC2`、`QLABEL = Collected Ethnicity 2`、`QORIG = Collected` | `ZHUANG` |

> [!important] 申办方元数据声明义务
> - [SDTM CT 2024-09-27 第 493 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2024-09-27.pdf#page=493) 的 ETHNIC 不可扩展。第 74 页示例的 HAN CHINESE、MIAO、ZHUANG 为补充限定词值，不可直接塞进 DM.ETHNIC。见 [IG 第 74 页](../../SDTMIG_v3.4.pdf#page=74)。 [CDISC 映射工作簿](../../SDTMIG_v3.4_来源文件/CDISC_登录下载/Racec-Ethnicc_Codetable_Mapping_2026-03-27.xlsx) 的 `Notice of Deprecation!A1` 说明，自 2026-03-27 第 61 包起，RACE 和 ETHNIC 码表已弃用，映射表也停止维护。IG 3.4 的变量规格仍见 [IG 3.4 第 63 页](../../SDTMIG_v3.4_来源文件/CDISC_登录下载/SDTMIG_v3.4-FINAL_2022-07-21.pdf#page=63)。
> - 在编写 Spec 与 **Define-XML** 时，必须：
>   1. 将 `SUPPDM.QVAL`（限定于 `QNAM = ETHNIC1 / ETHNIC2`）配置 **Value-Level Metadata (VLM)**；
>   2. 依据采集内容和项目定义选择相应的民族码表并说明来源，避免将细分民族直接按 `DM.ETHNIC` 的分类编码。
>   3. 若项目为**纯中国国内 NMPA 申报**且申办方 SOP 另有约定（如 `ETHNIC` 留空不收集拉美裔、或用 `SUPPDM` 的 `QNAM = NATION` / `ETHNICC` 存中文/英文民族），必须在 **cSDRG** 与 **Spec Methods** 中写明理由并保持全研究一致。

### 3.2 中国常用民族英文标准拼写参考表

> 本表为项目字典示例。★ 仅提示可对读 [IG 第 74 页](../../SDTMIG_v3.4.pdf#page=74) 的示例，不代表整表为 CDISC 提交值。按批准字典确定唯一拼写，别名只作检索，勿将本表当成 GB/T 标准原表。两位代码按文本导入，保留 `01` 至 `09` 的前导零。 下表行号指 [CDISC 映射工作簿](../../SDTMIG_v3.4_来源文件/CDISC_登录下载/Racec-Ethnicc_Codetable_Mapping_2026-03-27.xlsx) 的 `ETHNICC_Mapping_2026-03-27` 工作表，按 B 列精确核对。见 [逐行核对](../../SDTMIG_v3.4_来源文件/CDISC_登录下载/种族族裔映射核对.md)。

| 中文民族 | `SUPPDM.QVAL` 示例（单值） | 两位代码示例 | 备注 |
|---|---|---|---|
| **汉族** | `HAN CHINESE` ★ | `01` | [IG 3.4 第 74 页](../../SDTMIG_v3.4_来源文件/CDISC_登录下载/SDTMIG_v3.4-FINAL_2022-07-21.pdf#page=74) 示例 5 用 `HAN CHINESE`。映射表第 33 行 B 列为 `HAN`，G 列为 `Han Chinese`。按项目字典选用，不自动替换原例。 |
| **蒙古族** | `MONGOL` | `02` | 别名参考 `MONGOLIAN` 映射表第 50 行。 |
| **回族** | `HUI` | `03` |  映射表第 36 行。 |
| **藏族** | `ZANG` | `04` | 别名参考 `TIBETAN` 映射表第 74 行。 |
| **维吾尔族** | `UYGUR` | `05` | 别名参考 `UYGHUR` 映射表第 67 行。 |
| **苗族** | `MIAO` ★ | `06` | IG 3.4 Example 5 原文 映射表第 48 行。 |
| **彝族** | `YI` | `07` |  映射表第 72 行。 |
| **壮族** | `ZHUANG` ★ | `08` | IG 3.4 Example 5 原文 映射表第 75 行。 |
| **布依族** | `BUYEI` | `09` |  映射表第 21 行。 |
| **朝鲜族** | `CHOSEN` | `10` | 别名参考 `KOREAN` 映射表第 22 行。 |
| **满族** | `MAN` | `11` | 别名参考 `MANCHU` 映射表第 46 行。 |
| **侗族** | `DONG` | `12` |  映射表第 27 行。 |
| **瑶族** | `YAO` | `13` |  映射表第 71 行。 |
| **白族** | `BAI` | `14` |  映射表第 18 行。 |
| **土家族** | `TUJIA` | `15` |  映射表第 66 行。 |
| **哈尼族** | `HANI` | `16` |  映射表第 34 行。 |
| **哈萨克族** | `KAZAK` | `17` |  映射表第 39 行。 |
| **傣族** | `DAI` | `18` |  映射表第 23 行。 |
| **黎族** | `LI` | `19` |  映射表第 44 行。 |
| **傈僳族** | `LISU` | `20` |  映射表第 45 行。 |
| **佤族** | `VA` | `21` |  映射表第 69 行。 |
| **畲族** | `SHE` | `22` |  映射表第 61 行。 |
| **高山族** | `GAOSHAN` | `23` |  映射表第 30 行。 |
| **拉祜族** | `LAHU` | `24` |  映射表第 42 行。 |
| **水族** | `SUI` | `25` |  映射表第 62 行。 |
| **东乡族** | `DONGXIANG` | `26` |  映射表第 28 行。 |
| **纳西族** | `NAXI` | `27` |  映射表第 52 行。 |
| **景颇族** | `JINGPO` | `28` |  映射表第 37 行。 |
| **柯尔克孜族** | `KIRGIZ` | `29` |  映射表第 40 行。 |
| **土族** | `TU` | `30` |  映射表第 65 行。 |
| **达斡尔族** | `DAUR` | `31` |  映射表第 24 行。 |
| **仫佬族** | `MULAO` | `32` |  映射表第 51 行。 |
| **羌族** | `QIANG` | `33` |  映射表第 57 行。 |
| **布朗族** | `BLANG` | `34` |  映射表第 19 行。 |
| **撒拉族** | `SALAR` | `35` |  映射表第 59 行。 |
| **毛南族** | `MAONAN` | `36` |  映射表第 47 行。 |
| **仡佬族** | `GELAO` | `37` |  映射表第 31 行。 |
| **锡伯族** | `XIBE` | `38` |  映射表第 70 行。 |
| **阿昌族** | `ACHANG` | `39` |  映射表第 16 行。 |
| **普米族** | `PUMI` | `40` |  映射表第 56 行。 |
| **塔吉克族** | `TAJIK` | `41` |  映射表第 63 行。 |
| **怒族** | `NU` | `42` |  映射表第 54 行。 |
| **乌孜别克族** | `UZBEK` | `43` |  映射表第 68 行。 |
| **俄罗斯族** | `RUSS` | `44` | 注意避免与欧美种族混淆 别名参考 `RUSSIAN` 映射表第 58 行。 |
| **鄂温克族** | `EWENKI` | `45` |  映射表第 29 行。 |
| **德昂族** | `DEANG` | `46` |  映射表第 25 行。 |
| **保安族** | `BONAN` | `47` |  映射表第 20 行。 |
| **裕固族** | `YUGUR` | `48` |  映射表第 73 行。 |
| **京族** | `GIN` | `49` |  映射表第 32 行。 |
| **塔塔尔族** | `TATAR` | `50` |  映射表第 64 行。 |
| **独龙族** | `DERUNG` | `51` |  映射表第 26 行。 |
| **鄂伦春族** | `OROQEN` | `52` |  映射表第 55 行。 |
| **赫哲族** | `HEZHEN` | `53` |  映射表第 35 行。 |
| **门巴族** | `MONBA` | `54` |  映射表第 49 行。 |
| **珞巴族** | `LHOBA` | `55` |  映射表第 43 行。 |
| **基诺族** | `JINO` | `56` |  映射表第 38 行。 |

> [!note] 特殊情况处理提醒
> - 如果受试者在“民族”栏填写了**无法归入上述 56 个民族的自由文本**（如“穿青人”“未定民族”“其他”），可在 `SUPPDM` 原样保留（`QORIG = Collected`）或在 Spec 中说明归类规则。
> - 如果在纯中国单国试验中受试者确实属于**俄罗斯族**或**哈萨克族**等，应注意其**高阶 `DM.RACE`** 究竟填 `ASIAN` 还是按受试者自报（自报原则优先），**切勿机械硬编码**所有中国中心受试者 `RACE = ASIAN` 而不核查外籍或自报其他种族受试者！

---

## 相关笔记

- [[DM_人口学]]（主文档）
- [[07_受控术语与编码]]
- [[SUPP_补充限定]]
- [[09_DefineXML与Pinnacle21]]
- [[00_SDTM教程总索引]]
