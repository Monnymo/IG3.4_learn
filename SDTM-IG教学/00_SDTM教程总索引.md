---
title: SDTMIG v3.4 中文教程 · 总索引（MOC）
tags:
  - SDTM
  - SDTMIG34
  - CDISC
  - 临床编程
  - MOC
created: 2026-12-06
---

# SDTMIG v3.4 中文教程 · 总索引（MOC）

> 面向**完全没接触过 SDTM** 的读者：从“SDTM 是什么”讲到每一个域怎么读、怎么写、怎么过 Pin21。
> 基准版本：**SDTMIG v3.4（对应 SDTM v2.0）**；v3.3 的差异作为对照说明，集中在第 13 节与各域第 8 节。

---

## 1. 怎么用这套笔记

### 路线 A：零基础顺序读（推荐）

| 顺序 | 笔记 | 读完你会 |
|---|---|---|
| 1 | [[01_SDTM是什么]] | 知道 SDTM 解决什么问题、在数据流里的位置 |
| 2 | [[02_IG_Model_CT_DefineXML的关系]] | 分清 Model / IG / CT / Define-XML |
| 3 | [[03_域的分类与数据集结构]] | 知道数据该进哪个域（v3.4 的 63 个域） |
| 4 | [[04_变量角色与Core属性]] | 看懂 Role / Req / Exp / Perm |
| 5 | [[05_变量命名与派生规则]] | 看懂 `--TESTCD`、`--SEQ`、`--STRESC` |
| 6 | [[06_日期时间与ISO8601]] | 会写日期、算 `--DY` |
| 7 | [[07_受控术语与编码]] | 会做 CT 映射和词典编码 |
| 8 | [[08_关系结构总览_SUPP_RELREC_POOLDEF]] | 知道 SUPP/RELREC/RELSPEC/POOLDEF 怎么选 |
| 9 | [[09_DefineXML与Pinnacle21]] | 知道 define 和 P21（3.4 规则集）怎么配合 |
| 10 | [[10_版本差异_v3.3与v3.4]] | 知道 3.4 相对 3.3 改了什么 |
| 11 | [[DM_人口学]] | 第一个域：DM（v3.4 共 32 个标准变量） |
| 12 | 按类别读域笔记 | 能独立读一个域的 spec |

### 路线 B：做项目时按域查

先读 [[03_域的分类与数据集结构]] 的判断树，再进入对应域笔记。每篇域笔记都有：

- 用途与适用场景
- 数据集结构 / Key
- 变量逐个说明（含 Core、Role、CT）
- 关键派生规则
- 与其他域的关系
- 完整示例记录
- 常见错误与 P21 提示
- v3.4 与 v3.3 差异

### 路线 C：只补某个知识点

| 想解决 | 看 |
|---|---|
| 不知道变量角色 | [[04_变量角色与Core属性]] |
| 不知道 `--STRESN` 怎么来 | [[05_变量命名与派生规则]] |
| 日期总报错 | [[06_日期时间与ISO8601]] |
| CT 报错 | [[07_受控术语与编码]] |
| SUPP 还是 RELREC | [[08_关系结构总览_SUPP_RELREC_POOLDEF]] |
| define 不一致 | [[09_DefineXML与Pinnacle21]] |
| 3.4 新增了什么 | [[10_版本差异_v3.3与v3.4]] |

---

## 2. 基础篇

| 笔记 | 一句话 |
|---|---|
| [[01_SDTM是什么]] | SDTM 是提交用的“统一表格语言” |
| [[02_IG_Model_CT_DefineXML的关系]] | Model 定概念、IG 定落地、CT 定取值、define 定元数据 |
| [[03_域的分类与数据集结构]] | 六类结构 + v3.4 全域名清单 + 数据该放哪 |
| [[04_变量角色与Core属性]] | Role 五种、Core 三档 |
| [[05_变量命名与派生规则]] | 命名片段 + 结果三件套 + 研究日 |
| [[06_日期时间与ISO8601]] | 部分日期不补全、Day 1 无 Day 0 |
| [[07_受控术语与编码]] | Submission Value、Extensible、MedDRA/WHO Drug |
| [[08_关系结构总览_SUPP_RELREC_POOLDEF]] | 缺变量用 SUPP，缺关系用 RELREC，样本谱系用 RELSPEC |
| [[09_DefineXML与Pinnacle21]] | 数据集、标准、define 三方一致（3.4 规则集） |
| [[10_版本差异_v3.3与v3.4]] | SV 扩展、GF/CP/BE/BS/RELSPEC、MO 退役、IS 修订 |

---

## 3. 特殊用途域（Special Purpose）

| 域 | 笔记 | 一句话 |
|---|---|---|
| DM | [[DM_人口学]] | 一个受试者一行，所有域的锚点；v3.4 增加挑战剂参考期 |
| CO | [[CO_评论]] | 自由文本评论，挂在父记录上 |
| SE | [[SE_受试者元素]] | 受试者实际经历的试验元素区间 |
| SM | [[SM_受试者疾病里程碑]] | 疾病里程碑（如复发、进展） |
| SV | [[SV_受试者访视]] | **v3.4 同时包含实际访视与计划访视** |

---

## 4. 试验设计域（Trial Design）

| 域 | 笔记 | 一句话 |
|---|---|---|
| TA | [[TA_试验臂]] | 试验臂 × 元素的顺序 |
| TE | [[TE_试验元素]] | 试验元素定义 |
| TI | [[TI_入排标准]] | 入排标准原文 |
| TS | [[TS_试验汇总]] | 试验级摘要参数（含 `SDTIGVER=3.4`、`SDTMVER=2.0`） |
| TV | [[TV_试验访视]] | 计划访视 |
| TD | [[TD_试验疾病评估]] | 计划疾病评估区间 |
| TM | [[TM_试验疾病里程碑]] | 计划疾病里程碑 |

> 试验设计域不含受试者数据；它描述“研究本来打算怎么做”。

---

## 5. 干预类域（Interventions）

| 域 | 笔记 | 一句话 |
|---|---|---|
| CM | [[CM_合并用药]] | 受试者使用的合并/既往用药 |
| EC | [[EC_按收集方式记录的暴露]] | 按收集原样记录的给药 |
| EX | [[EX_暴露]] | 方案规定的试验用药，恒定剂量区间 |
| PR | [[PR_操作与程序]] | 手术、操作、程序 |
| SU | [[SU_物质使用]] | 烟、酒、咖啡等物质使用 |
| AG | [[AG_操作剂]] | 操作中使用的制剂（如造影剂、麻醉剂） |
| ML | [[ML_餐食]] | 餐食/营养摄入 |

---

## 6. 事件类域（Events）

| 域 | 笔记 | 一句话 |
|---|---|---|
| AE | [[AE_不良事件]] | 不良事件，最核心的安全域 |
| BE | [[BE_生物样本事件]] | **v3.4 新增**：样本采集、处理、储存、运输、销毁等生命周期事件 |
| CE | [[CE_临床事件]] | 非 AE 的临床事件（如住院、手术并发症） |
| DS | [[DS_处置]] | 受试者研究状态/处置事件 |
| DV | [[DV_方案偏离]] | 方案偏离 |
| HO | [[HO_医疗接触]] | 住院、门诊、急诊等接触 |
| MH | [[MH_病史]] | 入组前病史 |

---

## 7. 发现类域（Findings）

### 7.1 实验室、样本与检查

| 域 | 笔记 | 一句话 |
|---|---|---|
| LB | [[LB_实验室检查]] | 实验室检查，结果三件套范本；v3.4 扩展到 62 个变量 |
| BS | [[BS_生物样本发现]] | **v3.4 新增**：生物样本本身的检查/表征结果 |
| VS | [[VS_生命体征]] | 血压、脉搏、体温、体重等 |
| EG | [[EG_心电图检查]] | ECG 参数与解释 |
| PE | [[PE_体格检查]] | 体格检查发现 |
| DA | [[DA_药物计数]] | 药物回收/计数 |
| DD | [[DD_死亡详情]] | 死亡相关细节 |
| IE | [[IE_未满足入排标准]] | 未满足的入排标准 |
| IS | [[IS_免疫原性样本评估]] | 免疫原性检测；v3.4 大幅扩展为 54 个变量 |
| MB | [[MB_微生物学样本]] | 微生物学样本发现 |
| MS | [[MS_微生物药敏]] | 药敏结果 |
| MI | [[MI_显微镜发现]] | 显微镜发现 |
| PC | [[PC_药代动力学浓度]] | 血药/代谢物浓度 |
| PP | [[PP_药代动力学参数]] | PK 参数（AUC、Cmax 等） |

### 7.2 基因组、细胞与问卷

| 域 | 笔记 | 一句话 |
|---|---|---|
| GF | [[GF_基因组学发现]] | **v3.4 新增**：基因组结构、功能、变异、编辑等发现 |
| CP | [[CP_细胞表型发现]] | **v3.4 新增**：单细胞/颗粒悬液的细胞表型、谱系、功能 |
| QS | [[QS_问卷]] | 问卷/量表条目 |
| RS | [[RS_疾病反应与临床分类]] | 疾病反应、临床分类 |
| TU | [[TU_肿瘤识别]] | 肿瘤/病灶识别 |
| TR | [[TR_肿瘤结果]] | 肿瘤/病灶测量结果 |
| SC | [[SC_受试者特征]] | 受试者特征（非 DM 的） |
| SS | [[SS_受试者状态]] | 受试者状态（如生存状态） |

### 7.3 功能与身体系统

| 域 | 笔记 | 一句话 |
|---|---|---|
| FT | [[FT_功能测试]] | 步态、握力、认知等功能测试 |
| CV | [[CV_心血管系统发现]] | 心血管系统发现 |
| MK | [[MK_肌肉骨骼系统发现]] | 肌肉骨骼系统发现 |
| NV | [[NV_神经系统发现]] | 神经系统发现 |
| OE | [[OE_眼科检查]] | 眼科检查 |
| RE | [[RE_呼吸系统发现]] | 呼吸系统发现 |
| UR | [[UR_泌尿系统发现]] | 泌尿系统发现 |
| RP | [[RP_生殖系统发现]] | 生殖系统发现 |

### 7.4 已退役域

| 域 | 笔记 | 说明 |
|---|---|---|
| MO | [[MO_形态学]] | **v3.4 已退役（decommission），不得提交**；形态学结果改放 CV/MK/NV/OE/RE/UR/RP 等身体系统域 |

---

## 8. 发现类 About（Findings About）

| 域 | 笔记 | 一句话 |
|---|---|---|
| FA | [[FA_发现类About总论]] | 描述某个 AE/CM 的属性（如严重程度细节） |
| SR | [[SR_皮肤反应]] | 皮肤反应（如注射部位反应） |

> FA 不是“另一个 Findings 域”，它必须依附于父事件/干预（`--LNKID`/`--LNKGRP` 等）。

---

## 9. 关系与补充结构

| 结构 | 笔记 | 一句话 |
|---|---|---|
| RELREC | [[RELREC_记录关系]] | 记录与记录之间的关系 |
| SUPP-- | [[SUPP_补充限定]] | 标准变量放不下的变量值（v3.4 结构代码 SUPPQUAL） |
| POOLDEF | [[POOLDEF_池定义]] | 受试者池定义（SDTM 模型结构，不在 IG 域章节） |
| RELSUB | [[RELSUB_受试者关系]] | 受试者之间的亲属关系 |
| RELSPEC | [[RELSPEC_相关样本_v3.4]] | **v3.4 新增**：样本谱系（REFID/SPEC/PARENT/LEVEL） |

先读 [[08_关系结构总览_SUPP_RELREC_POOLDEF]] 再进单篇。

---

## 10. 研究参考（Study References）

| 域 | 笔记 | 一句话 |
|---|---|---|
| OI | [[OI_非宿主生物标识]] | 微生物/寄生虫分类学标识（v3.4 主 IG 的研究参考域） |
| DI | [[DI_器械标识]] | 器械标识（外部标准 SDTMIG-MD，不在 v3.4 主 IG） |
| PB | [[PB_药物基因组生物标志物标识]] | 药物基因组标识（历史 PGx 标准；v3.4 用 GF/CP/BS 等） |

### 10.1 受控术语配套库（按域外链）

> 大体积受控术语/外部码表拆分至 `10_受控术语库/`，由各域文档按需双链引用，方便写 Spec 时集中查询。

| 配套文档 | 关联域 | 内容范围 |
|---|---|---|
| [[CT_DM_国家与细分种族民族]] | [[DM_人口学]] | `COUNTRY` ISO 3166-1 Alpha-3（65+ 国家/地区）、`(RACEC)` 细分种族、中国 56 个民族 `SUPPDM` 映射参考 |
| [[CT_通用_基础受控术语]] | [[07_受控术语与编码]]（全库共享） | 11 大全库高频共享码表：`NY`、`ND`、`NRIND`、`EVAL`、`EPOCH`、`STENRF`、`LAT`、`DIR`、`PORTOT`、`LOC`、`UNIT` |
| [[CT_TS_试验汇总参数]] | [[TS_试验汇总]] | 46 个 FDA/临床提交高频 `TSPARMCD`/`TSPARM` 参数清单 + ISO 21090 NullFlavor 15 项全表 |
| [[CT_干预类_给药途径频次剂型]] | [[EX_暴露]]、[[EC_按收集方式记录的暴露]]、[[CM_合并用药]]、[[AG_操作剂]]、[[PR_操作与程序]] | NCI EVS 核实 `ROUTE`（29）、`FREQ`（29，含 `QS`/`EVERY 2 WEEKS` 避坑）、`FRM`（30）、剂量 `UNIT`、`BRDGMOOD` |
| [[CT_事件类_AE与DS受控术语]] | [[AE_不良事件]]、[[DS_处置]] | `AESEV`、`OUT`、`ACN`、`DEACNDEV`、`DSCAT`、`NCOMPLT`、`PROTMLST`、`OTHEVENT` 等官方提交值 |
| [[CT_LB_实验室检项与单位]] | [[LB_实验室检查]] | **131 项**临床高频检验项目（血常规/生化/凝血/尿常规/免疫等）、SI 单位换算、`LBSPEC`/`LBSPCCND`/`LBNRIND` 及 v3.4 新变量 CT |

### 10.2 Spec 模板库（Excel 可直接复制 CSV）

> 采用 **UTF-8 with BOM** 编码，Windows Excel 双击零乱码，方便写 Spec 时整列复制粘贴。

| CSV 文件 | 关联域 | 内容范围 |
|---|---|---|
| [DM_Variables_IG34.csv](11_Spec模板库/DM_Variables_IG34.csv) | [[DM_人口学]] | DM 32 个标准变量 + Assumption 8 允许追加的 4 个变量（含建议长度与 Notes） |
| [DM_CodeLists_IG34.csv](11_Spec模板库/DM_CodeLists_IG34.csv) | [[DM_人口学]] | DM 直接绑定的 7 个 CDISC 官方代码表全量值及约束备注 |
| [ALL_Datasets_IG34.csv](11_Spec模板库/ALL_Datasets_IG34.csv) | [[03_域的分类与数据集结构]] | IG 3.4 Section 3.2.1 全部 **63 个**标准数据集级元数据（写 `Datasets` 页一键复制） |
| [CO_Variables_IG34.csv](11_Spec模板库/CO_Variables_IG34.csv) | [[CO_评论]] | CO 13 标准变量 + 4 常见动态/追加变量 |
| [SE_Variables_IG34.csv](11_Spec模板库/SE_Variables_IG34.csv) | [[SE_受试者元素]] | SE 13 标准变量（含 v3.4 `SESTDY`/`SEENDY`）+ 4 允许追加变量 |
| [SM_Variables_IG34.csv](11_Spec模板库/SM_Variables_IG34.csv) | [[SM_受试者疾病里程碑]] | SM 10 标准变量 |
| [SV_Variables_IG34.csv](11_Spec模板库/SV_Variables_IG34.csv) | [[SV_受试者访视]] | SV 16 标准变量（含 v3.4 5 个新变量）+ 9 允许/谨慎追加变量 |
| [SV_CodeLists_IG34.csv](11_Spec模板库/SV_CodeLists_IG34.csv) | [[SV_受试者访视]] | SV `DOMAIN`/`NY`/`CNTMODE`（`C171445` 全量 9 值）与 `SVREASOC` 约束 |
| [TA_Variables_IG34.csv](11_Spec模板库/TA_Variables_IG34.csv) | [[TA_试验臂]] | TA 10 标准变量（含 `Rule`/`Timing` 角色） |
| [TE_Variables_IG34.csv](11_Spec模板库/TE_Variables_IG34.csv) | [[TE_试验元素]] | TE 7 标准变量（含 `TESTRL`/`TEENRL`/`TEDUR`） |
| [TI_Variables_IG34.csv](11_Spec模板库/TI_Variables_IG34.csv) | [[TI_入排标准]] | TI 8 标准变量（`IETEST` 200 字符例外） |
| [TS_Variables_IG34.csv](11_Spec模板库/TS_Variables_IG34.csv) | [[TS_试验汇总]] | TS 11 标准变量 + `TSVAL1` 扩展行 |
| [TS_CodeLists_IG34.csv](11_Spec模板库/TS_CodeLists_IG34.csv) | [[TS_试验汇总]] | TS 46 个核心 `TSPARMCD` + 15 个 ISO 21090 NullFlavor |
| [TV_Variables_IG34.csv](11_Spec模板库/TV_Variables_IG34.csv) | [[TV_试验访视]] | TV 9 标准变量（`VISIT` 为 `Req`） |
| [TD_Variables_IG34.csv](11_Spec模板库/TD_Variables_IG34.csv) | [[TD_试验疾病评估]] | TD 9 标准变量（含 v3.4 `TDSTOFF` 新规则） |
| [TM_Variables_IG34.csv](11_Spec模板库/TM_Variables_IG34.csv) | [[TM_试验疾病里程碑]] | TM 5 标准变量（`TMDEF` 改为 `Variable Qualifier`） |
| [AG_Variables_IG34.csv](11_Spec模板库/AG_Variables_IG34.csv) | [[AG_操作剂]] | AG 41 标准变量 + 4 按需追加（含 `RFCSTDTC`/`RFCENDTC` 来源） |
| [CM_Variables_IG34.csv](11_Spec模板库/CM_Variables_IG34.csv) | [[CM_合并用药]] | CM 41 标准变量 + 6 常见追加变量 |
| [ML_Variables_IG34.csv](11_Spec模板库/ML_Variables_IG34.csv) | [[ML_餐食]] | ML 37 标准变量 + 5 常见追加变量 |
| [PR_Variables_IG34.csv](11_Spec模板库/PR_Variables_IG34.csv) | [[PR_操作与程序]] | PR 45 标准变量 + 5 常见追加变量（含 v3.4 `PRDECOD` `(PROCEDUR)`） |
| [SU_Variables_IG34.csv](11_Spec模板库/SU_Variables_IG34.csv) | [[SU_物质使用]] | SU 37 标准变量 + 5 常见追加变量 |
| [EX_Variables_IG34.csv](11_Spec模板库/EX_Variables_IG34.csv) | [[EX_暴露]] | EX 37 标准变量 + 3 允许追加访视变量 |
| [EC_Variables_IG34.csv](11_Spec模板库/EC_Variables_IG34.csv) | [[EC_按收集方式记录的暴露]] | EC 45 标准变量（含 v3.4 `ECREASOC`）+ 5 允许追加变量 |
| [EX_CM_CodeLists_IG34.csv](11_Spec模板库/EX_CM_CodeLists_IG34.csv) | [[EX_暴露]]、[[CM_合并用药]] | `DOMAIN`/`BRDGMOOD`/`ROUTE`/`FREQ`/`FRM`/`UNIT`/`EXADJ` 共 116 条 |
| [AE_Variables_IG34.csv](11_Spec模板库/AE_Variables_IG34.csv) | [[AE_不良事件]] | AE 60 标准变量（含 v3.4 新增 7 器械变量）+ 3 示例借用变量 |
| [BE_Variables_IG34.csv](11_Spec模板库/BE_Variables_IG34.csv) | [[BE_生物样本事件]] | BE 25 标准变量（v3.4 自 SDTMIG-PGx 并入） |
| [CE_Variables_IG34.csv](11_Spec模板库/CE_Variables_IG34.csv) | [[CE_临床事件]] | CE 32 标准变量（含 v3.4 `CETOXGR`）+ 4 常用追加变量 |
| [DS_Variables_IG34.csv](11_Spec模板库/DS_Variables_IG34.csv) | [[DS_处置]] | DS 16 标准变量（`DSDY`/`DSSTDY` Core 修正）+ 1 借用变量 |
| [AE_DS_CodeLists_IG34.csv](11_Spec模板库/AE_DS_CodeLists_IG34.csv) | [[AE_不良事件]]、[[DS_处置]] | `AESEV`/`OUT`/`ACN`/`DEACNDEV`/`DSCAT`/`NCOMPLT`/`PROTMLST`/`OTHEVENT` 共 69 条 |
| [DV_Variables_IG34.csv](11_Spec模板库/DV_Variables_IG34.csv) | [[DV_方案偏离]] | DV 16 标准变量 + 2 借用变量（`DVENDY` Label 修正） |
| [HO_Variables_IG34.csv](11_Spec模板库/HO_Variables_IG34.csv) | [[HO_医疗接触]] | HO 28 标准变量 + 1 借用变量 |
| [MH_Variables_IG34.csv](11_Spec模板库/MH_Variables_IG34.csv) | [[MH_病史]] | MH 27 标准变量 + 12 借用（MedDRA 层级 + `MHREASOC`/`MHEVLINT`） |
| [LB_Variables_IG34.csv](11_Spec模板库/LB_Variables_IG34.csv) | [[LB_实验室检查]] | LB 62 标准变量（含 v3.4 11 新增 + 2 重纳）+ 2 借用（`LBLLOQ`/`LBULOQ`） |
| [LB_CodeLists_IG34.csv](11_Spec模板库/LB_CodeLists_IG34.csv) | [[LB_实验室检查]] | **275 条**：131 项 `LBTESTCD`/`LBTEST`、`UNIT`、`SPECTYPE`、`METHOD`、`SPECCOND`、`NRIND` 及 v3.4 新变量 CT |

---

## 11. 一张纸的全局规则

| 主题 | 必须记住 |
|---|---|
| 一行 | 一条观测；一个受试者一行只适用于 DM |
| 标识 | STUDYID、DOMAIN、USUBJID；三大类域有 `--SEQ` |
| 角色 | Identifier / Topic / Timing / Qualifier / Rule |
| Core | Req 必须有值；Exp 必须有列；Perm 收集了就必须有列 |
| 结果 | `--ORRES → --STRESC → --STRESN` |
| 日期 | ISO 8601 字符；部分日期不补全；`--DY` 无 0 |
| 术语 | 存 Submission Value；Extensible=No 不能加值 |
| 放不下 | 先 SUPP，再 RELREC/RELSPEC，最后才自定义域 |
| 提交 | 数据集 + define（2.1）+ aCRF + cSDRG + TS |
| 校验 | P21 使用 **SDTM-IG 3.4** 规则集，检查数据集、IG、define 三方一致 |
| 版本 | 全项目统一 v3.4（SDTM v2.0），TS 写 `SDTIGVER=3.4`、`SDTMVER=2.0` |

---

## 12. 常用变量片段速查

| 片段 | 含义 | 例子 |
|---|---|---|
| `--TESTCD` / `--TEST` | 检项短名/全名 | LBTESTCD / LBTEST |
| `--ORRES` / `--ORRESU` | 原始结果/单位 | LBORRES / LBORRESU |
| `--STRESC` / `--STRESN` / `--STRESU` | 标准结果字符/数值/单位 | LBSTRESC / LBSTRESN |
| `--STAT` / `--REASND` | 未做状态/原因 | LBSTAT / LBREASND |
| `--DTC` / `--STDTC` / `--ENDTC` | 观测/开始/结束日期 | LBDTC / AESTDTC |
| `--DY` / `--STDY` / `--ENDY` | 研究日 | LBDY / AESTDY |
| `--SEQ` | 域内序号 | AESEQ |
| `--GRPID` | 组 ID | LBGRPID |
| `--CAT` / `--SCAT` | 类别/子类别 | LBCAT / LBSCAT |
| `--BLFL` | 基线标志 | LBBLFL |
| `--EVAL` | 评价者 | AEEVAL |
| `--EPOCH` | 试验阶段 | AEEPOCH |
| `--TPT` / `--TPTNUM` | 时间点/数值 | LBTPT / LBTPTNUM |
| `--LNKID` / `--LNKGRP` | 跨域连接 | FALNKID / TRLNKGRP |

---

## 13. 版本与来源

- 基准：**SDTMIG v3.4**（2021-11-29），对应 **SDTM v2.0**，Define-XML 2.1。
- 对照：**SDTMIG v3.3**（2018-11-20），对应 SDTM v1.7。
- v3.4 主要变化：
  - **SV 扩展**：同时包含实际访视与计划访视（`SVPRESP`/`SVOCCUR`/`SVREASOC`/`SVCNTMOD`/`SVEPCHGI`）。
  - **新增 GF、CP、BE、BS、RELSPEC**；其中 BE/BS/RELSPEC 从 SDTMIG-PGx v1.0 并入。
  - **MO 退役**：形态学结果改放身体系统域。
  - **IS 修订**：从 31 个变量扩展到 54 个变量，接近实验室检查结构。
  - DM 增加挑战剂参考期 `RFCSTDTC`/`RFCENDTC`；LB 增加 13 个变量并移除 `LBSTREFC`；AE 增加器械/干预相关变量。
- 受控术语：CDISC CT（NCI EVS），版本按项目锁定。
- 本教程的域变量表以 **SDTMIG v3.4 的 IG 变量元数据**为底稿整理；示例为教学构造，不是真实患者数据。

> 读 IG 原文时，先看域规范表的 **Core / Role / CT** 三列，再看 Assumptions，最后对照 Examples。
> 这三步能解决 80% 的“这个变量到底怎么填”的问题。

---

## 14. 学习检查点

- [ ] 能说清 SDTM / ADaM / CDASH 的分工。
- [ ] 能解释 Req / Exp / Perm 的区别。
- [ ] 能写出 `--ORRES → --STRESC → --STRESN` 的转换规则。
- [ ] 能算 `--DY`，并知道部分日期为什么不能算。
- [ ] 能判断一条数据该进 AE、CE、MH 还是 DS。
- [ ] 能判断用 SUPP、RELREC 还是 RELSPEC。
- [ ] 能说清 v3.4 新增的 GF/CP/BE/BS 各装什么。
- [ ] 能解释 MO 为什么在 v3.4 不能提交。
- [ ] 能读懂一个域的 v3.4 规范表并写出 spec。
- [ ] 能看懂 P21 3.4 的常见 Error 并定位。
