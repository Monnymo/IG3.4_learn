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

> [!summary] 使用说明
> - 本文档是 [[DM_人口学]] 的配套受控术语与外部代码表外链参考，避免大体积码表挤占域主文档篇幅。
> - **适用范围**：
>   1. `DM.COUNTRY`：ISO 3166-1 Alpha-3 常用国家与地区代码对照表（65+ 个多中心试验高频条目）。
>   2. `SUPPDM.QVAL`（`QNAM = CRACEn`）：CDISC `(RACEC)`（`C128689`，Extensible = Yes）及 `Racec-Ethnicc Codetable` 细分种族归类参考。
>   3. `SUPPDM.QVAL`（`QNAM = ETHNICn`）：中国民族（汉族及主要少数民族）`SUPPDM` 映射参考（依据 SDTMIG v3.4 Section 5.2 Example 5）。
> - **权威版本提醒**：具体项目**必须**以项目锁定的 **CDISC CT 发布版本**（NCI EVS: `https://www.cancer.gov/research/resources/terminology/cdisc`）以及目标监管机构最新 **Technical Conformance Guide (TCG)**（FDA / NMPA / PMDA / EMA）为准。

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
| `HKG` | `HK` | Hong Kong | 中国香港 | 独立地区代码 |
| `MAC` | `MO` | Macao | 中国澳门 | 独立地区代码 |
| `TWN` | `TW` | Taiwan, Province of China | 中国台湾 | 独立地区代码 |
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
| NCI Codelist Code | `C128689` |
| Extensible | **Yes**（可扩展） |
| 关联映射表 | **Racec-Ethnicc Codetable**（CDISC 官方发布：`https://www.cdisc.org/standards/terminology/controlled-terminology`） |
| 典型存放位置 | `SUPPDM`：`QNAM = CRACEn`（如 `CRACE3`、`CRACE8`），`QLABEL = Collected Race n`，`QORIG = Collected` |
| 与 `DM.RACE` 的关系 | `DM.RACE` 存放 FDA 五大标准高阶分类（单选）或 `MULTIPLE` / `OTHER` / `UNKNOWN` / `NOT REPORTED`；细分种族逐条存入 `SUPPDM` 的 `CRACEn`（见 SDTMIG v3.4 Assumptions 6 / 6a 及 Examples 4 & 6） |

> [!note] 编号 `n` 的命名规则说明
> - 在 SDTMIG v3.4 Examples 4 & 6 中，`SUPPDM.QNAM = CRACEn` 的 `n` 可以对应 CRF 选项序号（如 Example 4 中 `CHINESE`→`CRACE8`、`KOREAN`→`CRACE10`、`RUSSIAN`→`CRACE21`），或按受试者所选细分值依次编号（`CRACE1`, `CRACE2`…）。
> - `QNAM` 最长 **8 个字符**，`QLABEL` 最长 **40 个字符**；`QNAM = CRACE99` 仍仅 7 字符，符合长度要求。
> - **同一项目中必须全研究统一编号规则**，并在 Define-XML 的 `ValueLevel` 元数据及 `aCRF` 中清晰标注。

### 2.2 按 FDA 五大标准 `RACE` 分组的常见细分种族 `(RACEC)`

> 下表完整收录了 **SDTMIG v3.4 Examples 4 & 6（第 70–78 页，例 4 从第 70 页开始，例 6 从第 74 页开始）** 明确列出的全部细分值（标 ★），并补充国际多中心试验中常见的 `(RACEC)` 归类示例。**全量最新条目请以项目锁定的 CDISC `Racec-Ethnicc Codetable` Excel 为准。**

| 对应高阶 `DM.RACE` | 细分 `SUPPDM.QVAL`（`CRACEn`） | 中文释义 | IG 3.4 示例来源 |
|---|---|---|---|
| **`AMERICAN INDIAN OR ALASKA NATIVE`** | `ALASKA NATIVE` ★ | 阿拉斯加原住民 | Ex4 (p.72) |
| | `AMERICAN INDIAN` ★ | 美洲印第安人 | Ex4 (p.72) |
| | `CARIBBEAN INDIAN` ★ | 加勒比印第安人 | Ex4 (p.72) |
| | `CENTRAL AMERICAN INDIAN` ★ | 中美洲印第安人 | Ex4 (p.72) |
| | `SOUTH AMERICAN INDIAN` | 南美洲印第安人 | 常见扩展 |
| **`ASIAN`** | `ASIAN AMERICAN` ★ | 亚裔美国人 | Ex4/6 (p.73, 77) |
| | `ASIAN INDIAN` ★ | 印度裔（亚洲印度） | Ex4/6 (p.73, 77) |
| | `BANGLADESHI` ★ | 孟加拉裔 | Ex4/6 (p.73, 77) |
| | `CHINESE` ★ | 华裔 / 中国人 | Ex4/6 (p.73, 74, 77) |
| | `JAPANESE` ★ | 日本裔 | Ex4/6 (p.73, 77, 78) |
| | `KOREAN` ★ | 朝鲜/韩国裔 | Ex4/6 (p.73, 74, 77) |
| | `FILIPINO` | 菲律宾裔 | 常见扩展 |
| | `VIETNAMESE` | 越南裔 | 常见扩展 |
| | `THAI` | 泰国裔 | 常见扩展 |
| | `MALAYSIAN` | 马来西亚裔 | 常见扩展 |
| | `INDONESIAN` | 印度尼西亚裔 | 常见扩展 |
| | `PAKISTANI` | 巴基斯坦裔 | 常见扩展 |
| | `SRI LANKAN` | 斯里兰卡裔 | 常见扩展 |
| | `OTHER ASIAN` | 其他亚裔 | 常见扩展 |
| **`BLACK OR AFRICAN AMERICAN`** | `AFRICAN` ★ | 非洲人 | Ex4/6 (p.73, 77) |
| | `AFRICAN AMERICAN` ★ | 非裔美国人 | Ex4/6 (p.73, 77, 78) |
| | `AFRICAN CARIBBEAN` ★ | 非裔加勒比人 | Ex4/6 (p.73, 77) |
| | `BAHAMIAN` ★ | 巴哈马人 | Ex4/6 (p.73, 77) |
| | `BARBADIAN` ★ | 巴巴多斯人 | Ex4/6 (p.73, 77) |
| | `BLACK` ★ | 黑人 | Ex4/6 (p.73, 77, 78) |
| | `BLACK CENTRAL AMERICAN` ★ | 中美洲黑人 | Ex4/6 (p.73, 77) |
| | `JAMAICAN` | 牙买加人 | 常见扩展 |
| | `HAITIAN` | 海地人 | 常见扩展 |
| | `NIGERIAN` | 尼日利亚人 | 常见扩展 |
| | `SOUTH AFRICAN` | 南非黑人 | 常见扩展 |
| **`NATIVE HAWAIIAN OR OTHER PACIFIC ISLANDER`** | `NATIVE HAWAIIAN` | 夏威夷原住民 | 常见扩展 |
| | `GUAMANIAN OR CHAMORRO` | 关岛人或查莫罗人 | 常见扩展 |
| | `SAMOAN` | 萨摩亚人 | 常见扩展 |
| | `FIJIAN` | 斐济人 | 常见扩展 |
| | `TONGAN` | 汤加人 | 常见扩展 |
| | `OTHER PACIFIC ISLANDER` | 其他太平洋岛民 | 常见扩展 |
| **`WHITE`** | `ARAB` ★ | 阿拉伯人 | Ex4 (p.73) |
| | `EUROPEAN` ★ | 欧洲人 | Ex4 (p.73) |
| | `MIDDLE EASTERN` ★ | 中东人 | Ex4 (p.73) |
| | `RUSSIAN` ★ | 俄罗斯人 | Ex4 (p.73, 74) |
| | `NORTH AFRICAN` | 北非人 | 常见扩展 |
| | `CAUCASIAN` | 高加索人（注：FDA 推荐用 `WHITE`） | 常见收集词 |
| | `HISPANIC WHITE` | 西班牙裔白人（注意与 `ETHNIC` 区分） | 常见收集词 |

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
> - 上述 `ETHNIC1`、`ETHNIC2` 的具体取值（如 `HAN CHINESE`、`MIAO`、`ZHUANG`）**不在**封闭的 `(ETHNIC)`（`C66790`）代码表内。
> - 在编写 Spec 与 **Define-XML** 时，必须：
>   1. 将 `SUPPDM.QVAL`（限定于 `QNAM = ETHNIC1 / ETHNIC2`）配置 **Value-Level Metadata (VLM)**；
>   2. 声明其对应的是**申办方自定义或外部民族码表**（如 GB/T 3304《中国各民族名称的罗马字母拼写法和代码》或项目内部英文对照表），避免直接误挂 `(ETHNIC)`（`C66790`）导致 P21 报错！
>   3. 若项目为**纯中国国内 NMPA 申报**且申办方 SOP 另有约定（如 `ETHNIC` 留空不收集拉美裔、或用 `SUPPDM` 的 `QNAM = NATION` / `ETHNICC` 存中文/英文民族），必须在 **cSDRG** 与 **Spec Methods** 中写明理由并保持全研究一致。

### 3.2 中国常用民族英文标准拼写参考表

> 标 ★ 者为 **SDTMIG v3.4 Example 5（第 74 页）** 原文直接出现的拼写；其余按中国国家标准 **GB/T 3304** 罗马字母拼写及临床试验常用规范整理（提交值统一全大写）。若项目锁定了内部民族字典，以项目字典为准。

| 中文民族 | 推荐 `SUPPDM.QVAL`（大写英文/拼音） | GB/T 3304 两位数字代码 | 备注 |
|---|---|---|---|
| **汉族** | `HAN CHINESE` ★（或 `HAN`） | `01` | IG 3.4 Example 5 示范为 `HAN CHINESE` |
| **蒙古族** | `MONGOL`（或 `MONGOLIAN`） | `02` | |
| **回族** | `HUI` | `03` | |
| **藏族** | `ZANG`（或 `TIBETAN`） | `04` | |
| **维吾尔族** | `UYGUR`（或 `UYGHUR`） | `05` | |
| **苗族** | `MIAO` ★ | `06` | IG 3.4 Example 5 原文 |
| **彝族** | `YI` | `07` | |
| **壮族** | `ZHUANG` ★ | `08` | IG 3.4 Example 5 原文 |
| **布依族** | `BUYEI` | `09` | |
| **朝鲜族** | `CHOSEN`（或 `KOREAN`） | `10` | |
| **满族** | `MAN`（或 `MANCHU`） | `11` | |
| **侗族** | `DONG` | `12` | |
| **瑶族** | `YAO` | `13` | |
| **白族** | `BAI` | `14` | |
| **土家族** | `TUJIA` | `15` | |
| **哈尼族** | `HANI` | `16` | |
| **哈萨克族** | `KAZAK` | `17` | |
| **傣族** | `DAI` | `18` | |
| **黎族** | `LI` | `19` | |
| **傈僳族** | `LISU` | `20` | |
| **佤族** | `VA` | `21` | |
| **畲族** | `SHE` | `22` | |
| **高山族** | `GAOSHAN` | `23` | |
| **拉祜族** | `LAHU` | `24` | |
| **水族** | `SUI` | `25` | |
| **东乡族** | `DONGXIANG` | `26` | |
| **纳西族** | `NAXI` | `27` | |
| **景颇族** | `JINGPO` | `28` | |
| **柯尔克孜族** | `KIRGIZ` | `29` | |
| **土族** | `TU` | `30` | |
| **达斡尔族** | `DAUR` | `31` | |
| **仫佬族** | `MULAO` | `32` | |
| **羌族** | `QIANG` | `33` | |
| **布朗族** | `BLANG` | `34` | |
| **撒拉族** | `SALAR` | `35` | |
| **毛南族** | `MAONAN` | `36` | |
| **仡佬族** | `GELAO` | `37` | |
| **锡伯族** | `XIBE` | `38` | |
| **阿昌族** | `ACHANG` | `39` | |
| **普米族** | `PUMI` | `40` | |
| **塔吉克族** | `TAJIK` | `41` | |
| **怒族** | `NU` | `42` | |
| **乌孜别克族** | `UZBEK` | `43` | |
| **俄罗斯族** | `RUSS`（或 `RUSSIAN`） | `44` | 注意避免与欧美种族混淆 |
| **鄂温克族** | `EWENKI` | `45` | |
| **德昂族** | `DEANG` | `46` | |
| **保安族** | `BONAN` | `47` | |
| **裕固族** | `YUGUR` | `48` | |
| **京族** | `GIN` | `49` | |
| **塔塔尔族** | `TATAR` | `50` | |
| **独龙族** | `DERUNG` | `51` | |
| **鄂伦春族** | `OROQEN` | `52` | |
| **赫哲族** | `HEZHEN` | `53` | |
| **门巴族** | `MONBA` | `54` | |
| **珞巴族** | `LHOBA` | `55` | |
| **基诺族** | `JINO` | `56` | |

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
