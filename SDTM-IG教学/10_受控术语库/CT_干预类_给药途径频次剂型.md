---
title: CT_干预类 给药途径、频次、剂型与剂量单位受控术语库
tags:
  - SDTM
  - SDTMIG34
  - CT
  - 受控术语
  - Interventions
  - ROUTE
  - FREQ
  - FRM
  - UNIT
  - BRDGMOOD
category: 受控术语库
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
related:
  - "[[EX_暴露]]"
  - "[[EC_按收集方式记录的暴露]]"
  - "[[CM_合并用药]]"
  - "[[AG_操作剂]]"
  - "[[ML_餐食]]"
  - "[[CT_通用_基础受控术语]]"
  - "[[07_受控术语与编码]]"
  - "[[09_DefineXML与Pinnacle21]]"
  - "[[00_SDTM教程总索引]]"
created: 2026-12-20
updated: 2026-12-20
---

# CT_干预类 给药途径、频次、剂型与剂量单位受控术语库

> 取值原则 [IG 第 36 页](../../SDTMIG_v3.4.pdf#page=36) · [SDTM CT 2026-03-27 第 1 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=1) · [来源索引](../../SDTMIG_v3.4_来源索引.md) · [三版 CT 逐行对照](../../SDTMIG_v3.4_来源文件/代码表逐行出处.md)
> 未单列版本的补充查表链接以 2026-03-27 为参照。项目示例、译名与换算须按实际来源核对。

> [!summary] 使用说明
> - 本文档是 [[EX_暴露]]、[[EC_按收集方式记录的暴露]]、[[CM_合并用药]] 与 [[AG_操作剂]] 等干预类域的配套受控术语库，集中收录临床试验高频使用的 6 类术语参考表：
>   1. **`ROUTE`**（`C66729`，给药途径，29 项高频术语）
>   2. **`FREQ`**（`C71113`，给药频次，29 项高频术语，含 `EVERY WEEK`/`EVERY 2 WEEKS` 等高频避坑提醒）
>   3. **`FRM`**（`C66726`，药物剂型，30 项高频术语）
>   4. **`UNIT`**（`C71620`，给药剂量与制剂强度单位高频子集，17 项常用条目）
>   5. **`BRDGMOOD`**（`C125923`，记录状态 Mood，`SCHEDULED` / `PERFORMED`）
>   6. **`EXADJ` / `ECADJ`** 常见剂量调整原因示例（无强制绑定官方 Codelist，以申办方统一规范为准）
> - Excel 可直接导入 Spec 的代码表模板：[EX_CM_CodeLists_IG34.csv](../11_Spec模板库/EX_CM_CodeLists_IG34.csv)（UTF-8 with BOM）。
> - 共享基础代码表（`NY`、`EPOCH`、`LOC`、`LAT`、`DIR`、`PORTOT`、`STENRF` 等）见姊妹篇 [[CT_通用_基础受控术语]]。
> - **权威版本提醒**：具体项目允许值集合、Term NCI C-Code、Submission Value 与 Extensible 属性**必须以项目锁定的 NCI EVS CDISC CT 发布包为准**（`https://evs.nci.nih.gov/ftp1/CDISC/`）。

返回：[[EX_暴露]] ｜ [[EC_按收集方式记录的暴露]] ｜ [[CM_合并用药]] ｜ 基础：[[07_受控术语与编码]] ｜ 通用 CT：[[CT_通用_基础受控术语]]

---

## 0. 干预类核心 Codelist 总览

| Codelist 名称 | 中文名称 | NCI C-Code | Extensible | 典型绑定变量 | 高频避坑 |
|---|---|---|:---:|---|---|
| **`ROUTE`** | 给药途径 | `C66729` | **Yes** | `--ROUTE` | 吸入用 `RESPIRATORY (INHALATION)`、耳用用 `AURICULAR (OTIC)`；勿写 `IV`/`SC`/`IM` [SDTM CT 2026-03-27 第 1432 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=1432) |
| **`FREQ`** | 给药频次 | `C71113` | **Yes** | `--DOSFRQ` | **最大坑**：每周一次是 **`EVERY WEEK`**（`QS`/`QW` 仅作同义词/临床缩写，勿直接填入）！每 2/3/4 周是 **`EVERY 2/3/4 WEEKS`**（不是 `Q2W/Q3W/Q4W`）！ [SDTM CT 2026-03-27 第 677 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=677) |
| **`FRM`** | 药物剂型 | `C66726` | **Yes** | `--DOSFRM` | 缓释/包衣用逗号+空格（如 `TABLET, EXTENDED RELEASE`） [SDTM CT 2026-03-27 第 678 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=678) |
| **`UNIT`** | 计量单位（剂量高频子集） | `C71620` | **Yes** | `--DOSU`、`--PSTRGU` | **严格区分大小写**（`mg` ≠ `MG`、`mL` ≠ `ml`、`ug` 非 `mcg`） [SDTM CT 2026-03-27 第 1647 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=1647) |
| **`BRDGMOOD`** | 活动状态（Mood） | `C125923` | **Yes** | `ECMOOD` | 仅填 `SCHEDULED` / `PERFORMED`；启用后全表每行必填 [SDTM CT 2026-03-27 第 203 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=203) |
| **`EXADJ` / `ECADJ`** | 剂量调整原因 | *无官方绑定* | — | `EXADJ`（`*`）、`ECADJ` | 勿与未给药原因 **`ECREASOC`** 混淆！ |

---

## 1. `ROUTE`（`C66729`）— 给药途径（Route of Administration）

- **Extensible**: Yes（可扩展，标准包有匹配项时严禁自造缩写）
- **绑定变量**：`EXROUTE`、`ECROUTE`、`CMROUTE`、`AGROUTE`（注：按 SDTMIG v3.4 官方勘误，`EXROUTE`/`ECROUTE`/`AGROUTE`/`PRROUTE`/`SUROUTE` 的 Role 均已由原表 `Variable Qualifier` 更正为 `Record Qualifier`）

| Submission Value | Decode | 中文释义 | 临床/编程备注 |
|---|---|---|---|
| `ORAL` | Oral | 口服 | 勿写 `PO`、`ORALLY`、`口服用药` |
| `INTRAVENOUS` | Intravenous | 静脉内（通用） | 勿写 `IV` |
| `INTRAVENOUS BOLUS` | Intravenous Bolus | 静脉推注 | 方案明确区分推注与滴注时使用 |
| `INTRAVENOUS DRIP` | Intravenous Drip | 静脉滴注/输注 | 静脉缓慢输注常用 |
| `SUBCUTANEOUS` | Subcutaneous | 皮下 | 勿写 `SC`、`SQ`、`SUBQ` |
| `INTRAMUSCULAR` | Intramuscular | 肌内 | 勿写 `IM` |
| `INTRADERMAL` | Intradermal | 皮内 | 疫苗/皮试常见 |
| `TOPICAL` | Topical | 局部外用 | 乳膏、软膏、洗剂等 |
| `TRANSDERMAL` | Transdermal | 透皮 | 透皮贴剂常用 |
| `RESPIRATORY (INHALATION)` | Respiratory (Inhalation) | 经呼吸道吸入 | ⚠️ 官方 Submission Value 带括号！勿只填 `INHALATION` |
| `NASAL` | Nasal | 鼻腔给药 | 鼻喷剂、滴鼻液 |
| `OPHTHALMIC` | Ophthalmic | 眼部/滴眼 | 滴眼液、眼膏 |
| `AURICULAR (OTIC)` | Auricular (Otic) | 耳部/滴耳 | ⚠️ 官方 Submission Value 带括号！勿只填 `OTIC` |
| `SUBLINGUAL` | Sublingual | 舌下 | 舌下含服 |
| `BUCCAL` | Buccal | 颊黏膜 | 颊含片 |
| `RECTAL` | Rectal | 直肠 | 栓剂、灌肠 |
| `VAGINAL` | Vaginal | 阴道 | 栓剂、凝胶（核对与 `INTRAVAGINAL` 区分） |
| `INTRAVAGINAL` | Intravaginal | 阴道内 | 按锁定 CT 包核对偏好词 |
| `INTRATHECAL` | Intrathecal | 鞘内 | 肿瘤/中枢神经常见 |
| `EPIDURAL` | Epidural | 硬膜外 | 麻醉、镇痛常见 |
| `INTRAPERITONEAL` | Intraperitoneal | 腹腔内 | |
| `INTRA-ARTICULAR` | Intra-articular | 关节腔内 | 骨科、风湿常见 |
| `INTRAVESICAL` | Intravesical | 膀胱灌注 | 泌尿肿瘤常见 |
| `INTRALESIONAL` | Intralesional | 病灶内注射 | 皮肤、溶瘤病毒常见 |
| `INTRAVITREAL` | Intravitreal | 玻璃体内 | 眼科抗 VEGF 常见 |
| `ENTERAL` | Enteral | 肠内（鼻饲/胃管） | 核对锁定 CT 版本具体拼写 |
| `PARENTERAL` | Parenteral | 胃肠外（未特指） | 仅无法细分 IV/IM/SC 时使用 |
| `OTHER` | Other | 其他 | 2026-09-25 的 ROUTE 未预置，若按扩展值使用须在 Define-XML 中标注。 [SDTM CT 2026-09-25 第 1454 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-09-25.pdf#page=1454) |
| `UNKNOWN` | Unknown | 未知 | |

---

## 2. `FREQ`（`C71113`）— 给药频次（Dosing Frequency per Interval）

- **Extensible**: Yes
- **绑定变量**：`EXDOSFRQ`、`ECDOSFRQ`、`CMDOSFRQ`、`AGDOSFRQ`（**SDTMIG v3.4 Role 已全部变更为 `Record Qualifier`**）

> [!danger] 临床编程 P21 最高频踩雷点（`Q1W/Q2W/Q3W/Q4W` & `BIW/TIW`）
> 在日常临床方案和 CRF 中习惯写 **`QW`**、**`Q2W`**、**`Q3W`**、**`Q4W`**、**`BIW`**、**`TIW`**，但这些在 CDISC `(FREQ)`（`C71113`）中**往往不是标准 Submission Value**！
> - 每周一次：**`EVERY WEEK`**（NCI `C67069`），而不是 `QW` 或同义词 `QS`！
> - 每 2 周一次：**`EVERY 2 WEEKS`**（NCI `C71127`），而不是 `Q2W`！
> - 每 3 周一次：**`EVERY 3 WEEKS`**（NCI `C64535`），而不是 `Q3W`！
> - 每 4 周一次：**`EVERY 4 WEEKS`**（NCI `C64529`），而不是 `Q4W`！
> - 每周两次：**`2 TIMES PER WEEK`**（NCI `C64497`），而不是 `BIW`！
> - 每周三次：**`3 TIMES PER WEEK`**（NCI `C64528`），而不是 `TIW`！
> **提交前务必与项目锁定的 NCI EVS CT 包逐项核对！**

| Submission Value | Decode | 中文释义 | NCI C-Code / 避坑备注 |
|---|---|---|---|
| `ONCE` | Once | 单次/一次 | `C64576`；单次注射/单剂研究常用 |
| `CONTINUOUS` | Continuous | 持续 | `C53279`；持续静脉输注/恒速泵入 |
| `PRN` | As Needed | 必要时/按需 | `C64499`；合并用药常见 |
| `QD` | Every Day | 每日一次 | 最常用 |
| `BID` | Twice Daily | 每日两次 | |
| `TID` | Three Times Daily | 每日三次 | |
| `QID` | Four Times Daily | 每日四次 | |
| `5 TIMES PER DAY` | Five Times Daily | 每日五次 | 抗病毒/滴眼液等 |
| `QOD` | Every Other Day | 隔日一次 | `C64525`；与 `Q2D` 同义，优先按锁定 CT 统一 |
| `QH` | Every Hour | 每小时一次 | `C64510`；⚠️ 勿写 `Q1H` |
| `Q2H` | Every 2 Hours | 每 2 小时一次 | `C64516` |
| `Q4H` | Every 4 Hours | 每 4 小时一次 | `C64518` |
| `Q6H` | Every 6 Hours | 每 6 小时一次 | `C64520` |
| `Q8H` | Every 8 Hours | 每 8 小时一次 | `C64523` |
| `Q12H` | Every 12 Hours | 每 12 小时一次 | `C64502`；注意与 `BID` 区分 |
| `Q24H` | Every 24 Hours | 每 24 小时一次 | 注意与 `QD` 语境区分 |
| `Q48H` | Every 48 Hours | 每 48 小时一次 | |
| `Q72H` | Every 72 Hours | 每 72 小时一次 | |
| `EVERY WEEK` | Every Week | 每周一次 | `C67069`；⚠️ `QS`/`QW` 仅作同义词/临床缩写，勿直接填入 |
| `2 TIMES PER WEEK` | Twice Weekly | 每周两次 | `C64497`；⚠️ 勿填 `BIW` |
| `3 TIMES PER WEEK` | Three Times Weekly | 每周三次 | `C64528`；⚠️ 勿填 `TIW` |
| `EVERY 2 WEEKS` | Every 2 Weeks | 每 2 周一次 | `C71127`；⚠️ 勿填 `Q2W` |
| `EVERY 3 WEEKS` | Every 3 Weeks | 每 3 周一次 | `C64535`；⚠️ 肿瘤高频，勿填 `Q3W` |
| `EVERY 4 WEEKS` | Every 4 Weeks | 每 4 周一次 | `C64529`；⚠️ 勿填 `Q4W` |
| `QM` | Every Month | 每月一次 | `C64498` |
| `Q2M` | Every 2 Months | 每 2 月一次 | `C64536` |
| `Q3M` | Every 3 Months | 每 3 月一次 | `C64537` |
| `AD LIBITUM` | As Desired | 随需/不限量 | |
| `UNKNOWN` | Unknown | 未知 | |

---

## 3. `FRM`（`C66726`）— 药物剂型（Pharmaceutical Dosage Form）

- **Extensible**: Yes
- **绑定变量**：`EXDOSFRM`、`ECDOSFRM`、`CMDOSFRM`、`MLDOSFRM`（`Variable Qualifier`）

| Submission Value | Decode | 中文释义 | 备注 |
|---|---|---|---|
| `TABLET` | Tablet | 片剂 | 最常用固体制剂 |
| `TABLET, COATED` | Coated Tablet | 包衣片 | IG EX Example 6 使用 |
| `TABLET, FILM COATED` | Film Coated Tablet | 薄膜衣片 | |
| `TABLET, DELAYED RELEASE` | Delayed Release Tablet | 延迟释放片/肠溶片 | `C42905`；肠溶片对应此标准项（同义词 `Tablet, Gastro-Resistant`） |
| `TABLET, EXTENDED RELEASE` | Extended Release Tablet | 缓释片 | IG EX Example 1 使用 |
| `TABLET, CHEWABLE` | Chewable Tablet | 咀嚼片 | |
| `TABLET, ORALLY DISINTEGRATING` | Orally Disintegrating Tablet | 口腔崩解片 | |
| `TABLET, EFFERVESCENT` | Effervescent Tablet | 泡腾片 | |
| `CAPSULE` | Capsule | 胶囊剂 | IG EX Example 6 使用 |
| `CAPSULE, EXTENDED RELEASE` | Extended Release Capsule | 缓释胶囊 | |
| `CAPSULE, SOFTGEL` | Softgel Capsule | 软胶囊 | `C184506`；勿写 `CAPSULE, SOFT` |
| `SOLUTION` | Solution | 溶液剂 | IG EX Example 7 使用 |
| `SUSPENSION` | Suspension | 混悬剂 | |
| `EMULSION` | Emulsion | 乳剂 | |
| `SYRUP` | Syrup | 糖浆剂 | |
| `INJECTION` | Injection | 注射剂 | IG EX Example 2 使用 |
| `INJECTION, SOLUTION` | Solution for Injection | 注射液 | 核对锁定 CT 版本 |
| `INJECTION, SUSPENSION` | Suspension for Injection | 注射用混悬液 | |
| `INJECTION, POWDER, FOR SOLUTION` | Powder for Injection Solution | 注射用无菌粉末（溶） | 冻干粉针常见 |
| `POWDER` | Powder | 散剂/粉剂 | |
| `GRANULE` | Granule | 颗粒剂 | 中药/儿科常见 |
| `CREAM` | Cream | 乳膏剂 | |
| `OINTMENT` | Ointment | 软膏剂 | |
| `GEL` | Gel | 凝胶剂 | |
| `LOTION` | Lotion | 洗剂 | IG EX/EC Notes 示例 |
| `PATCH` | Patch | 贴剂 | 透皮贴剂 |
| `AEROSOL` | Aerosol | 气雾剂 | 吸入常见 |
| `SPRAY` | Spray | 喷雾剂 | 鼻喷/口腔喷雾 |
| `SUPPOSITORY` | Suppository | 栓剂 | |
| `UNKNOWN` | Unknown | 未知 | |

---

## 4. `UNIT`（`C71620`）— 给药剂量与制剂强度单位高频子集

- **Extensible**: Yes
- **绑定变量**：`EXDOSU`（方案规定单位）、`ECDOSU`（收集单位）、`ECPSTRGU`（制剂强度/浓度单位）、`CMDOSU`
- **完整跨领域单位库**：参见 [[CT_通用_基础受控术语]]

| Submission Value | Decode | 中文释义 | `EX` vs `EC` 使用提示 |
|---|---|---|---|
| `mg` | Milligram | 毫克 | EX/EC 通用；严格小写（勿写 `MG`） |
| `g` | Gram | 克 | |
| `ug` | Microgram | 微克 | `C48152`；⚠️ CDISC 首选 **`ug`**，勿写 `mcg` |
| `ng` | Nanogram | 纳克 | |
| `mL` | Milliliter | 毫升 | `C28254`；⚠️ 大写 `L`；常见于 **EC**，EX 通常需换算为 `mg`/`mg/kg` |
| `L` | Liter | 升 | |
| `mg/kg` | Milligram per Kilogram | 毫克/千克体重 | EX 常见方案单位（IG Ex2/Ex7） |
| `ug/kg` | Microgram per Kilogram | 微克/千克体重 | |
| `mg/m2` | Milligram per Meter Squared | 毫克/平方米体表面积 | 本次 UNIT 快照用 `mg/m2`，按项目锁定版本核对书写形式。 |
| `IU` | International Unit | 国际单位 | `C48579`；生物制品、胰岛素、维生素常用 |
| `U` | Unit | 单位 | `C48479`；生物活性单位 |
| `TABLET` | Tablet | 片（计数单位） | `C48542`；**EC 常用**；若方案单位为 `mg` 则不得放 `EX.EXDOSU` |
| `CAPSULE` | Capsule | 粒/胶囊（计数单位） | `C48480`；**EC 常用**（IG Ex6） |
| `DROP` | Drop | 滴 | 滴眼液/滴耳液 |
| `PUFF` | Puff | 喷/吸 | 吸入剂 |
| `g/L` | Gram per Liter | 克/升（等价 `mg/mL` 浓度单位） | `C42576`；`C71620` 中 `mg/mL` 仅作同义词，标准提交须用 `g/L`（**EC.ECPSTRGU** 常见） |
| `mg/TABLET` | Milligram per Tablet | 毫克/片（强度单位） | **EC.ECPSTRGU** 常用（IG Notes） |

---

## 5. `BRDGMOOD`（`C125923`）— 活动状态（Mood）

- **Extensible**: Yes
- **绑定变量**：`EC.ECMOOD`（**EX 中通常不使用 `EXMOOD`**，因为 EX 仅包含实际接受的方案治疗）

| Submission Value | Term NCI C-Code | Decode | 中文释义 | 使用要求 |
|---|---:|---|---|---|
| `SCHEDULED` | `C125937` | Scheduled | 计划/预期 | 受试者级计划给药记录；一般不填 `ECOCCUR` |
| `PERFORMED` | `C38000` | Performed | 实际执行 | 受试者级实际给药记录（含 `ECOCCUR="N"` 未发生记录） |

---

## 6. `EXADJ` / `ECADJ` — 常见剂量调整原因参考

> [!note] 官方无强制绑定 Codelist
> 在 SDTMIG v3.4 原表中，`EXADJ` 的 CT 列标为 `*`（可能受控），`ECADJ` 的 CT 列为空（自由文本）。若项目内部规范统一了调整原因码表，应在 **Define-XML** 中声明并保持全研究一致。
> **切勿混淆**：`EXADJ`/`ECADJ` 记的是**剂量调整的原因**（为什么加/减量或中断输注）；而 **`ECREASOC`**（v3.4 新增标准变量）记的是 **`ECOCCUR = "N"` 的原因**（为什么这次压根没给药）。

| 常见参考值（全大写英文示例） | 中文释义 | 来源 |
|---|---|---|
| `ADVERSE EVENT` | 不良事件 | 临床/CM 常见 |
| `DOSE LIMITING TOXICITY` | 剂量限制性毒性（DLT） | IG EX/EC Ex7 (`ECADJ`) |
| `INJECTION SITE REACTION` | 注射部位反应 | IG EX/EC Ex7 (`EXADJ`) |
| `REDUCED DUE TO TOXICITY` | 因毒性减量 | IG EX Ex4 |
| `INCREASED DUE TO SUBOPTIMAL EFFICACY` | 因疗效不佳加量 | IG EX Ex4 |
| `WEIGHT CHANGE` | 体重变化 | 肿瘤/儿科常见 |
| `DOSING ERROR` | 给药错误 | 临床常见 |

---

## 相关笔记

- [[EX_暴露]]
- [[EC_按收集方式记录的暴露]]
- [[CM_合并用药]]
- [[AG_操作剂]]
- [[CT_通用_基础受控术语]]
- [[07_受控术语与编码]]
- [[09_DefineXML与Pinnacle21]]
- [[00_SDTM教程总索引]]
