# SDTMIG v3.4 学习材料综合审阅报告

> **基准版本**：[SDTMIG_v3.4.pdf](SDTMIG_v3.4.pdf)（2021-11-29 Final，461 页，页码按页脚计）  
> **参考规范**：CDISC SDTMIG v3.4 Official Errata、CDISC Known Issues、Define-XML v2.1、Pinnacle 21 校验规则库、FDA Study Data Technical Conformance Guide（TCG）  
> **审阅日期**：2026-12-26  
> **对照文档**：原 GPT 审阅报告 [SDTMIG_v3.4_Gemini学习材料审阅报告.md](SDTMIG_v3.4_Gemini学习材料审阅报告.md)

## 执行摘要

`SDTM-IG教学` 下的整套学习材料（**86 篇 Markdown、74 份 CSV**）整体架构清晰、覆盖面广，适合作为 SDTMIG v3.4 的系统学习手册与章节检索工具。但若直接复制其中的 **SAS 示例代码、Spec 模板、Define-XML 示例及 Pinnacle 21（P21）规则对照表** 用于真实项目，建议先按本报告优先级（**P0 代码与逻辑缺陷 → P1 标准勘误与全库系统性错配 → P2 模板与表述优化**）完成修订。

本报告在逐条复核原 GPT 审阅报告全部 15 条发现的基础上，进一步执行了全库静态正则扫描、CSV 枚举合规检查与外部规范交叉核验：
- **核实确认**：原 GPT 报告绝大多数技术判断扎实、行号定位准确，无虚构文件或行号。
- **纠偏修正**：修正原报告 **2 处 PDF 章节号笔误**（`§8.3.2` → `§8.3.1`、`§6.3.10` → `§6.3.9.2`），并指出 **1 处业务修订建议偏差**（不宜将肿瘤 `TU-TR` 机械改为 `TULNKID`/`TRLNKGRP`，否则与 `TR-RS` 冲突）。
- **全库扩充**：将 `--DY` 未拦截时间区间的问题从原报告 4 篇扩充至全库 **38 篇**；将 P21 规则 ID 错配从 DM `CT2002` 扩充至全库 **25+ 篇、8 类高频规则**；补齐 `Not Available`、`QEVAL="SPONSOR"`、`BLQ`/`PCCALCN` 等 **4 个漏报关联文件/CSV**；并完成全部 **10 份 CodeLists CSV** 的通配符与多值目标列量化统计。

---

## 1. 审阅范围与实测资产清单

### 1.1 本地资产实测统计

| 目录 / 类型 | 实测文件数 | 分类说明 |
|---|---:|---|
| 根目录总索引 + `01_基础` | 11 篇 MD | 总索引 1 篇 + 基础篇 10 篇 |
| `02_特殊用途域` | 5 篇 MD | `CO`、`DM`、`SE`、`SM`、`SV` |
| `03_试验设计域` | 7 篇 MD | `TA`、`TD`、`TE`、`TI`、`TM`、`TS`、`TV` |
| `04_干预类域` | 7 篇 MD | `AG`、`CM`、`EC`、`EX`、`ML`、`PR`、`SU` |
| `05_事件类域` | 7 篇 MD | `AE`、`BE`、`CE`、`DS`、`DV`、`HO`、`MH` |
| `06_发现类域` | 31 篇 MD | 含已退役域 `MO` 与 v3.4 新增域 `BS`/`CP`/`GF` |
| `07_发现类About` | 2 篇 MD | `FA`、`SR` |
| `08_关系与补充结构` | 5 篇 MD | `POOLDEF`、`RELREC`、`RELSPEC`、`RELSUB`、`SUPP--` |
| `09_研究参考` | 3 篇 MD | `DI`、`OI`、`PB` |
| `10_受控术语库` | 8 篇 MD | 按域/主题拆分的受控术语参考库 |
| `11_Spec模板库` | 74 份 CSV | **63 份**变量模板 + **10 份**代码表 + **1 份**总表 `ALL_Datasets_IG34.csv` |
| **合计** | **86 篇 MD / 74 份 CSV** | 63 份变量模板的 `Role`、`Core`、`Type` 均未检出非法枚举值 |

### 1.2 审阅方法与边界说明

- **基准对照**：本地 `SDTMIG_v3.4.pdf` 规范表、Assumptions 与官方示例，叠加 CDISC 官方 Errata / Known Issues、Define-XML v2.1 §4.3.2.1、P21 规则库与 FDA TCG。
- **静态扫描**：对全目录 Markdown 与 CSV 执行了模式扫描、行号复核及 CSV 字段枚举/通配符检查。
- **审阅边界**：所有 SAS 示例均基于源码静态推演，**未**在 SAS、Define-XML XSD 验证器或 Pinnacle 21 引擎中运行真实研究数据；10 份代码表 CSV 的术语成员也未逐条与特定日期的 NCI EVS 发布版核对。

---

## 2. 缺陷总览（按优先级汇总）

| 编号 | 优先级 | 问题类别 | 核心缺陷摘要 | 涉及范围 | 相对原 GPT 报告 |
|---:|:---:|---|---|---|---|
| **01** | **P0** | SAS 逻辑 | SV 示例未合入 `sv_dates`，且仅凭日期非空判 `SVOCCUR` | `SV_受试者访视.md` | 核实准确 |
| **02** | **P0** | SAS 逻辑 | RELREC 缺拼接步骤，直接 `NODUPKEY` 掩盖 `RELTYPE` 冲突 | `RELREC_记录关系.md` | 核实准确 |
| **03** | **P0** | SAS 宏 | SUPP 长文本宏截断、重复 `QNAM`、ID 类型冲突、硬编码 `AE` | `SUPP_补充限定.md` | 核实准确 |
| **04** | **P0** | SAS 宏 | `%iso_dtc` 先截断再判缺失、截断小数秒、丢弃部分日期时间 | `06_日期时间与ISO8601.md` | 核实准确 |
| **05** | **P0** | SAS 逻辑 | `--DY` 截前 10 位未拦截 ISO 8601 时间区间 `/` | **38 篇域教程** | **全库扩充**（原 4 篇） |
| **06** | **P0** | SAS 逻辑 | QS 空答案一律设 `NOT DONE`，有值/派生分支未清旧状态 | `QS_问卷.md` | **节号纠偏**（§6.3.9.2） |
| **07** | **P0** | 关系规范 | `--LNKID`/`--LNKGRP` 历史示例缺 §1.5 勘误说明 | `RELREC`、`08_关系结构总览`、`TU`、`TR` | **纠偏修正**（§8.3.1 与 `TU-TR`） |
| **08** | **P1** | 官方勘误 | 17 个变量模板 `Role` 未同步 SDTMIG v3.4 Official Errata | 13 份 CSV + 对应域教程正文 | 核实准确 |
| **09** | **P1** | P21 规则 | 8 类高频 P21 规则 ID 在域教程中系统性张冠李戴 | **25+ 篇域教程** + `DM_CodeLists_IG34.csv` | **全库扩充**（原仅 DM `CT2002`） |
| **10** | **P1** | Define-XML | Origin 表允许 SDTM 省略 `Source` 并误列 `Not Available` | `09_DefineXML` + **`04_变量角色`** | **全库扩充**（补 04 篇） |
| **11** | **P1** | 官方勘误 | `SUPPAE` 示例仍保留已勘误的 `QEVAL="SPONSOR"` | `SUPP_补充限定.md` + **`08_关系结构总览`** | **全库扩充**（补 08 篇） |
| **12** | **P1** | 口径一致 | `SUPP--` 的 `QORIG` 混用旧词 `CRF`/`eDT` 与 Define 2.1 口径 | `SUPP_补充限定.md`、`08_关系结构总览`、`SUPP` CSV | 核实准确 |
| **13** | **P1** | 监管范围 | PC 将 FDA TCG 非临床 SEND 的 `BLQ`/`PCCALCN` 写成 SDTM 强制要求 | `PC_药代动力学浓度.md` + **2 份 PC/PP CSV** | **全库扩充**（补 2 CSV） |
| **14** | **P2** | CSV 模板 | 码表缺 CT 发布日期，`Target Variable` 含大量通配符/多值拼接 | 10 份 CodeLists CSV（8 份含 `*`/`/`/`;`） | **全库扩充**（量化统计） |
| **15** | **P2** | 文档表述 | 总索引将 63 个标准数据集/结构表述为“63 个域”“一键复制” | `00_SDTM教程总索引.md`、`ALL_Datasets_IG34.csv` | 核实准确 |

---

## 3. P0 · 高优先级代码与数据逻辑缺陷（条目 01–07）

### 01 · SV 示例未合并汇总日期，且仅凭日期非空判定访视是否发生

- **位置与现状**：[SV_受试者访视.md](SDTM-IG教学/02_特殊用途域/SV_受试者访视.md#L293-L334)。第 294–308 行通过 SQL 汇总生成 `sv_dates`，但第 311 行 `data sv_final;` 仅执行 `merge sv_base(in=a) dm(keep=usubjid rfstdtc rfpendtc);`，并未合入刚创建的 `sv_dates`。同时第 321–326 行仅依据 `if not missing(svstdtc)` 来派生 `svoccur = 'Y'` / `'N'`。
- **复核与危害分析**：
  - `sv_dates` 在整个示例链路中被“悬空废弃”，读者直接复制代码时拿不到刚汇总的实际起止日期。
  - 用 `SVSTDTC` 是否为空反推 `SVOCCUR` 会导致两类实质性数据错误：① 已确认完成的计划电话访视若缺日期，会被误判为 `SVOCCUR = "N"`（漏访）；② 仅带预填/占位日期但实际未发生的计划访视，会被误判为 `SVOCCUR = "Y"`。
- **权威依据与修订方案**：依据 `SDTMIG_v3.4.pdf` §5.5（页 86–88，Assumptions 3、4、5、13、16）。应先基于原始采集的访视发生状态及受试者实际接触证据判定 `SVOCCUR`，再按 `STUDYID + USUBJID + VISITNUM` 显式合入 `sv_dates` 派生 `SVSTDTC`/`SVENDTC`。补充测试四类边界场景：已发生但缺日期、明确未发生、计划外访视（`SVPRESP`/`SVOCCUR`/`VISITDY` 均空）、最终处置日之后的未来计划访视（须删除）。

### 02 · RELREC 缺少拼接步骤，且直接 `NODUPKEY` 会静默掩盖 `RELTYPE` 冲突

- **位置与现状**：[RELREC_记录关系.md](SDTM-IG教学/08_关系与补充结构/RELREC_记录关系.md#L235-L265)。示例分别创建了记录级表 `work.relrec_rec`（L235–251）和数据集级表 `work.relrec_ds`（L254–259），但第 262 行却直接对示例中从未创建的 `work.relrec_all` 执行 `proc sort ... nodupkey;`。
- **复核与危害分析**：
  - 在干净 SAS 会话中运行会直接报错缺表 `ERROR: File WORK.RELREC_ALL.DATA does not exist.`。
  - 在未留存重复记录报告前直接 `nodupkey`（且按不含 `RELTYPE` 的 6 键去重），若存在业务键相同但 `RELTYPE` 矛盾（如 `ONE` 与 `MANY` 冲突）的行，会被静默丢弃，掩盖关系建模错误。
- **权威依据与修订方案**：依据 `SDTMIG_v3.4.pdf` §8.2–8.3（页 429–431）。先显式执行 `data work.relrec_all; set work.relrec_rec work.relrec_ds; run;`，再使用 `dupout=` 与专门的冲突检测核查重复键及 `RELTYPE` 一致性，确认无冲突后再输出正式 `sdtm.relrec`。

### 03 · SUPP 长文本拆分宏存在静默截断、重复 `QNAM`、ID 类型冲突与域硬编码

- **位置与现状**：[SUPP_补充限定.md](SDTM-IG教学/08_关系与补充结构/SUPP_补充限定.md#L233-L265)。宏 `%add_supp_long` 中：`_rem` 声明为 `$2000`；`QNAM` 为 `$8`，满 8 位时拼接逻辑为 `cats(substr("&qnam.", 1, 7), _i)`；第 240 行使用 `strip(put(&idvar., best12.))`；第 238 行写死 `RDOMAIN = "AE"`，但第 233 行注释称“通用”。
- **复核与危害分析**：
  1. **静默截断**：源文本超过 2,000 字节时，在拆分循环开始前即被 `_rem $2000` 截断且无任何告警。
  2. **主键碰撞 / 重复 `QNAM`**：若基名已满 8 位（如 `ABCDEFGH`），第 2 段（`_i=1`）为 `ABCDEFG1`；拆到第 11 段（`_i=10`）时 `cats("ABCDEFG", 10)` 生成 9 位 `ABCDEFG10`，赋给 `$8` 列后被截断为 `ABCDEFG1`，与第 2 段发生 `QNAM` 重名冲突。按词边界断开 2,000 字符完全可能达到 11 段。
  3. **类型不匹配**：若传入字符型分组键（如 `QSCAT`、`CMGRPID`），`put(&idvar., best12.)` 会触发字符转数值报错或输出缺失。
  4. **域硬编码**：固定 `RDOMAIN = "AE"` 导致非 AE 域复用时出错。
- **权威依据与修订方案**：依据 `SDTMIG_v3.4.pdf` §4.5.3.2（页 55–56）、§8.4.1（页 432–433）。① 根据源变量真实长度动态声明 `_rem` 或增加溢出检查与日志报错；② 为两位数字后缀提前预留长度（如限制基名 ≤6 位或检测重复 `QNAM`）；③ 使用 `vtype()` 或参数显式区分数值/字符型 `IDVAR`；④ 将 `rdomain=` 设为宏参数，或将注释明确限定为“AE 专用示例”。

### 04 · `%iso_dtc` 日期宏先截断再判缺失导致非法输出，且丢失小数秒与部分日期时间

- **位置与现状**：[06_日期时间与ISO8601.md](SDTM-IG教学/01_基础/06_日期时间与ISO8601.md#L502-L562)。第 503–504 行将 `_mm _dd _hh _mi _ss` 声明为 `$2`、`&outvar` 为 `$20`；第 515–518 行才比对 `('.', 'UK', 'UNK', 'UN', 'NA', 'N/A', 'UNKNOWN')`；第 540 行限定仅当 `_date` 匹配完整 `YYYY-MM-DD` 时才拼接时间分量。
- **复核与危害分析**：
  - **占位符先截后判**：`N/A` 写入 `$2` 变量会先被截成 `N/`，`UNK`/`UNKNOWN` 会先被截成 `UN`（虽碰巧命中 `'UN'`，但 `'N/A'` 变成 `'N/'` 会彻底逃过缺失清单）。例如年=`2026`、月=`N/A`、日为空时，宏会生成非法字符串 `2026-N/`。
  - **精度丢失**：`_ss $2` 会把带小数秒的 `17.123` 截成 `17`，`&outvar $20` 也容不下小数秒或时区偏移（如 `+08:00`）。
  - **功能受限未声明**：日期不完整时（如只有 `YYYY-MM` 但有小时）直接丢弃所有时间分量，但宏头注释未说明此限制。
- **权威依据与修订方案**：依据 `SDTMIG_v3.4.pdf` §4.4.1–4.4.2（页 38–40，其中页 39 示例保留小数秒）。应先在足够长度（如 `$20`）的临时字符变量中读取、去除首尾空格并识别缺失占位词/校验取值范围，再做补零与拼接；按源数据实际精度声明秒与成品长度，并在宏说明中明确小数秒、时区与部分日期时间的支持范围。

### 05 · 全库 38 篇域教程的 `--DY` 示例代码未拦截 ISO 8601 时间区间（重大全库扩充）

- **位置与现状**：经全库正则扫描 `input(substr(..., 1, 10), yymmdd10.)` 与区间防护 `index(..., '/')` / 严格日期正则后，除 [06_日期时间与ISO8601.md](SDTM-IG教学/01_基础/06_日期时间与ISO8601.md#L576-L590) 的 `%calc_sdtm_dy` 外，其余 **38 篇域教程**均直接截取前 10 位转日期计算 `--DY`，**完全缺少区间斜杠 `/` 拦截**：
  - **特殊用途域（5 篇）**：[CO_评论.md](SDTM-IG教学/02_特殊用途域/CO_评论.md)、[DM_人口学.md](SDTM-IG教学/02_特殊用途域/DM_人口学.md)、[SE_受试者元素.md](SDTM-IG教学/02_特殊用途域/SE_受试者元素.md)、[SM_受试者疾病里程碑.md](SDTM-IG教学/02_特殊用途域/SM_受试者疾病里程碑.md)、[SV_受试者访视.md](SDTM-IG教学/02_特殊用途域/SV_受试者访视.md)
  - **干预类域（6 篇）**：[AG_操作剂.md](SDTM-IG教学/04_干预类域/AG_操作剂.md)、[CM_合并用药.md](SDTM-IG教学/04_干预类域/CM_合并用药.md)、[EX_暴露.md](SDTM-IG教学/04_干预类域/EX_暴露.md)、[ML_餐食.md](SDTM-IG教学/04_干预类域/ML_餐食.md)、[PR_操作与程序.md](SDTM-IG教学/04_干预类域/PR_操作与程序.md)、[SU_物质使用.md](SDTM-IG教学/04_干预类域/SU_物质使用.md)
  - **事件类域（6 篇）**：[AE_不良事件.md](SDTM-IG教学/05_事件类域/AE_不良事件.md)、[BE_生物样本事件.md](SDTM-IG教学/05_事件类域/BE_生物样本事件.md)、[CE_临床事件.md](SDTM-IG教学/05_事件类域/CE_临床事件.md)、[DS_处置.md](SDTM-IG教学/05_事件类域/DS_处置.md)、[DV_方案偏离.md](SDTM-IG教学/05_事件类域/DV_方案偏离.md)、[MH_病史.md](SDTM-IG教学/05_事件类域/MH_病史.md)
  - **发现类域（19 篇）**：[BS_生物样本发现.md](SDTM-IG教学/06_发现类域/BS_生物样本发现.md)、[CP_细胞表型发现.md](SDTM-IG教学/06_发现类域/CP_细胞表型发现.md)、[DA_药物计数.md](SDTM-IG教学/06_发现类域/DA_药物计数.md)、[DD_死亡详情.md](SDTM-IG教学/06_发现类域/DD_死亡详情.md)、[FT_功能测试.md](SDTM-IG教学/06_发现类域/FT_功能测试.md)、[GF_基因组学发现.md](SDTM-IG教学/06_发现类域/GF_基因组学发现.md)、[IE_未满足入排标准.md](SDTM-IG教学/06_发现类域/IE_未满足入排标准.md)、[IS_免疫原性样本评估.md](SDTM-IG教学/06_发现类域/IS_免疫原性样本评估.md)、[MB_微生物学样本.md](SDTM-IG教学/06_发现类域/MB_微生物学样本.md)、[MS_微生物药敏.md](SDTM-IG教学/06_发现类域/MS_微生物药敏.md)、[PC_药代动力学浓度.md](SDTM-IG教学/06_发现类域/PC_药代动力学浓度.md)、[PE_体格检查.md](SDTM-IG教学/06_发现类域/PE_体格检查.md)、[PP_药代动力学参数.md](SDTM-IG教学/06_发现类域/PP_药代动力学参数.md)、[QS_问卷.md](SDTM-IG教学/06_发现类域/QS_问卷.md)、[SC_受试者特征.md](SDTM-IG教学/06_发现类域/SC_受试者特征.md)、[SS_受试者状态.md](SDTM-IG教学/06_发现类域/SS_受试者状态.md)、[TU_肿瘤识别.md](SDTM-IG教学/06_发现类域/TU_肿瘤识别.md)、[UR_泌尿系统发现.md](SDTM-IG教学/06_发现类域/UR_泌尿系统发现.md)、[VS_生命体征.md](SDTM-IG教学/06_发现类域/VS_生命体征.md)
  - **Findings About（2 篇）**：[FA_发现类About总论.md](SDTM-IG教学/07_发现类About/FA_发现类About总论.md)、[SR_皮肤反应.md](SDTM-IG教学/07_发现类About/SR_皮肤反应.md)
- **复核与危害分析**：原 GPT 报告仅抽查列举了 `AE`、`SV`、`SE`、`QS` 四篇，实际为**全库普遍模式**。当源数据存在 ISO 8601 不确定时间区间（如 `2024-03-01/2024-03-04`）时，`substr(..., 1, 10)` 会静默截取左端点 `2024-03-01` 计算研究日，相当于在不留痕的情况下将不确定区间伪造成精确发生日；此外部分文件（如 `AE`、`SV`、`SE`、`QS`、`CO`、`DM`、`SM`）未加 `??` 修饰符，遇到部分日期（如 `2024-03-`）还会在日志中产生无效参数 `NOTE`/`ERROR`。
- **权威依据与修订方案**：依据 `SDTMIG_v3.4.pdf` §4.4.1–4.4.2、§4.4.4（页 38–42）。全库统一调用/复用 `06_日期时间与ISO8601.md` 的 `%calc_sdtm_dy` 逻辑：先排除 `/` 区间符并正则校验 `^\d{4}-\d{2}-\d{2}$`，再用 `?? yymmdd10.` 解析合法日历日期后计算研究日（无 Day 0）。

### 06 · QS 示例将所有空答案无条件设为 `NOT DONE`，且有值/派生分支未清理旧状态

- **位置与现状**：[QS_问卷.md](SDTM-IG教学/06_发现类域/QS_问卷.md#L271-L295)。`else if missing(raw_orres)` 分支无条件赋值 `QSSTAT = "NOT DONE"`；而 `if derived_score_fl = 1` 与 `else`（有原始答案）分支均未清理 `QSSTAT`/`QSREASND`。
- **复核与危害分析**：
  - 若空值只是外部数据暂未到达或状态未知，无条件写 `NOT DONE` 会凭空捏造“已确认未作答”。
  - 若源记录意外携带历史状态或原因，有值/派生分支未执行 `call missing(QSSTAT, QSREASND)` 会产生“既有结果又标 `NOT DONE`”的自相矛盾记录。
- **权威依据与修订方案**：依据 `SDTMIG_v3.4.pdf` **§6.3.9.2**（页 324–326；**注：原 GPT 报告误写为 §6.3.10，§6.3.10 实际为 `SC` 域**）。应以明确的采集状态、量表跳题标志或可追溯的项目规则驱动 `NOT DONE`；在有值或派生分支显式清理 `QSSTAT`/`QSREASND`。测试用例须覆盖：已作答、明确未作答、逻辑跳题、来源未知四类情形。

### 07 · RELREC 的 `--LNKID` / `--LNKGRP` 历史示例缺少 §1.5 勘误说明（含对原 GPT 报告的业务纠偏）

- **位置与现状**：[RELREC_记录关系.md](SDTM-IG教学/08_关系与补充结构/RELREC_记录关系.md#L169)、第 207、258–259 行，以及 [08_关系结构总览_SUPP_RELREC_POOLDEF.md](SDTM-IG教学/01_基础/08_关系结构总览_SUPP_RELREC_POOLDEF.md#L134-L135)、[TU_肿瘤识别.md](SDTM-IG教学/06_发现类域/TU_肿瘤识别.md#L258-L259)、[TR_肿瘤结果.md](SDTM-IG教学/06_发现类域/TR_肿瘤结果.md#L255-L256)。上述示例均使用 `TU.TULNKID`（`ONE`）↔ `TR.TRLNKID`（`MANY`）。
- **复核与纠偏分析**：
  - **勘误事实属实**：本地 `SDTMIG_v3.4.pdf` §1.5 Known Issues（页 10）原文确实印错（把 `RELTYPE = MANY` 误印成 `--LNKID`），CDISC 官方 Errata 已将其更正为 `RELTYPE = ONE` 使用 `--LNKID`、`RELTYPE = MANY` 使用 `--LNKGRP`，且说明本版示例尚未系统同步修订。
  - **原报告两处偏差**：
    1. **节号笔误**：PDF 页 431 的 `TU`/`TR` 示例节号为 **§8.3.1**（原报告误写为 §8.3.2，原文无 §8.3.2）。
    2. **业务建议过于机械**：在肿瘤 SDTM（§6.3.12）实战中，`TU.TULNKID` ↔ `TR.TRLNKID` 标识同一个病灶（1 个病灶在 `TU` 占 1 行，在 `TR` 跨访视测多次），而 **`TR.TRLNKGRP` 在 `TR` 域中专门用于把同一访视的多条病灶测量打包关联到 `RS.RSLNKGRP`（综合疗效评估）**。若直接按原 GPT 建议把 `TU-TR` 可复制示例机械改成 `TULNKID`/`TRLNKGRP`，会与 `TR-RS` 标准链路发生直接冲突！
- **修订方案**：保留 `TU-TR` 的 §8.3.1 历史示例并显式加注 §1.5 Known Issues 与官方勘误背景（同时提示 `TRLNKGRP` 已用于 `TR-RS` 链路，切勿混用）；若要额外演示 `ONE(--LNKID)` ↔ `MANY(--LNKGRP)` 的一般范式，应另选不冲突的跨域场景（如 `AE`/`FA` 或 `PR`/`CM`）进行教学示范。

---

## 4. P1 · 全库系统性规范、官方勘误与 P21 / Define-XML 缺陷（条目 08–13）

### 08 · 17 个变量模板的 `Role` 未同步 CDISC SDTMIG v3.4 官方 Errata

下表 17 个变量在 [11_Spec模板库](SDTM-IG教学/11_Spec模板库) 中的 `Role` 均沿用了本地 PDF 原排印版，尚未同步 CDISC 官方 Errata 的更正值（经逐行核验，文件名、行号、PDF 页码与现值均 100% 吻合）。简写：`VQ` = `Variable Qualifier`、`RQ` = `Record Qualifier`、`SQ` = `Synonym Qualifier`、`ResQ` = `Result Qualifier`。

| 分组 | 变量 | 模板 CSV 及行号 | PDF 页 | 现值 → 勘误值 |
|---|---|---|---:|---|
| VQ → RQ（7） | `SUDOSFRQ` | `SU_Variables_IG34.csv` L23 | 130 | VQ → **RQ** |
| VQ → RQ（7） | `AGROUTE` | `AG_Variables_IG34.csv` L26 | 93 | VQ → **RQ** |
| VQ → RQ（7） | `ECROUTE` | `EC_Variables_IG34.csv` L25 | 108 | VQ → **RQ** |
| VQ → RQ（7） | `EXROUTE` | `EX_Variables_IG34.csv` L20 | 104 | VQ → **RQ** |
| VQ → RQ（7） | `PRROUTE` | `PR_Variables_IG34.csv` L23 | 125 | VQ → **RQ** |
| VQ → RQ（7） | `SUROUTE` | `SU_Variables_IG34.csv` L25 | 130 | VQ → **RQ** |
| VQ → RQ（7） | `MSAGENT` | `MS_Variables_IG34.csv` L13 | 253 | VQ → **RQ** |
| RQ → VQ（5） | `BEPRTYID` | `BE_Variables_IG34.csv` L17 | 143 | RQ → **VQ** |
| RQ → VQ（5） | `CPBDAGNT` | `CP_Variables_IG34.csv` L18 | 201 | RQ → **VQ** |
| RQ → VQ（5） | `CPCOLSRT` | `CP_Variables_IG34.csv` L31 | 202 | RQ → **VQ** |
| RQ → VQ（5） | `LBCOLSRT` | `LB_Variables_IG34.csv` L20 | 242 | RQ → **VQ** |
| RQ → VQ（5） | `COEVALID` | `CO_Variables_IG34.csv` L12 | 60 | RQ → **VQ** |
| SQ → RQ（4） | `CPLOINC` | `CP_Variables_IG34.csv` L43 | 203 | SQ → **RQ** |
| SQ → RQ（4） | `LBLOINC` | `LB_Variables_IG34.csv` L34 | 243 | SQ → **RQ** |
| SQ → RQ（4） | `MBLOINC` | `MB_Variables_IG34.csv` L26 | 250 | SQ → **RQ** |
| SQ → RQ（4） | `MSLOINC` | `MS_Variables_IG34.csv` L30 | 254 | SQ → **RQ** |
| ResQ → RQ（1） | `VSLAT` | `VS_Variables_IG34.csv` L21 | 359 | ResQ → **RQ** |

**修订提醒**：修订上述 CSV 时，必须同步更新对应 **13 篇域教程**（`SU`、`AG`、`EC`、`EX`、`PR`、`MS`、`BE`、`CP`、`LB`、`CO`、`MB`、`VS` 等及汇总/练习）正文中的规范表与警示语（如 `VS_Variables_IG34.csv` 中关于 `VSLAT` 的 ⚠️ 提示与 `SU_Variables_IG34.csv` 对 `SUDOSFRQ` 的备注）。

### 09 · 全库 25+ 篇域教程存在 Pinnacle 21 规则 ID 系统性张冠李戴（重大全库扩充）

原 GPT 报告第 12 条仅指出 [DM_人口学.md](SDTM-IG教学/02_特殊用途域/DM_人口学.md#L206)（L206、219、632）和 [DM_CodeLists_IG34.csv](SDTM-IG教学/11_Spec模板库/DM_CodeLists_IG34.csv#L23-L24) 把 `CT2002` 误说成封闭码表规则。但经全库扫描，**这实际上是波及 25+ 篇域教程的系统性规则 ID 错配**，并且与本套材料自身的 [09_DefineXML与Pinnacle21.md](SDTM-IG教学/01_基础/09_DefineXML与Pinnacle21.md#L451-L460)（该篇规则定义准确）直接打架：

| 规则 ID | 官方真实含义（Pinnacle 21） | 教程中的典型错配内容 | 已检出典型错用文件与行号 |
|---|---|---|---|
| **`CT2001` / `CT2002`** | `CT2001`=不可扩展码表缺失；`CT2002`=可扩展码表缺失 | 将不可扩展码表（`RACE`/`NY`）标成 `CT2002`，或将可扩展码表（`ISBDAGT`）标成 `CT2001` | `DM_人口学.md`（L206, 219, 632）、`DM_CodeLists_IG34.csv`（L23–24）、`TM_试验疾病里程碑.md`（L301）、`IS_免疫原性样本评估.md`（L421） |
| **`SD0083`** | `Duplicate USUBJID in Demographics (DM)` | 误作“孤儿 `USUBJID` 不在 DM”、主键/`FASEQ` 重复或 `RELREC` 悬空引用 | `DM`(634)、`CO`(373)、`SM`(363)、`AG`(420)、`CM`(451)、`ML`(393)、`BE`(400)、`CE`(374)、`DV`(340)、`MH`(406)、`BS`(348)、`CP`(468)、`CV`(326)、`GF`(430)；`PC`(364)、`PP`(319)、`FA`(350)；`MB`(420) |
| **`SD0065`** | 观测域 `USUBJID/VISIT/VISITNUM` 与 `SV` 不匹配 | 误作 `ARM`/`ARMCD` 不在 `TA`、`ETCD` 不在 `TE` 或 `VISITNUM` 重复 | `DM`(633)、`TV`(312)、`SE`(412)、`SV`(391) |
| **`SD1079`** | `Variable is in wrong order within domain` | 误作 `RFSTDTC` 为空、`UNPLAN` 含 `TAETORD`/`ELEMENT` 或 `--STAT="NOT DONE"` 冲突 | `DM`(635)、`SE`(415)、`AG`(417)、`ML`(390)、`SU`(345) |
| **`SD1113`** | `Missing Trial Elements (TE) dataset` | 误作 `DM.RFXSTDTC`/`RFXENDTC` 与 `EX` 不一致 | `DM`(636)、`EX`(292) |
| **`SD1226`** | `Missing INDIC Trial Summary Parameter` | 误作 `AGE`/`AGEU` 不配对 | `DM`(637) |
| **`SD0059`** | Define 与数据集 `DataType` 不匹配 | 误作 CT 不合规、Req/Exp 缺失、`AGE`/`AGEU` 不配对或计划外 `VISITDY` 违规 | `DM`(637)、`SV`(394)、`AG`(416)、`CM`(447)、`ML`(389)、`PR`(382)、`SU`(344)、`AE`(401)、`DS`(306) |
| **`DD0001`** | Define-XML XSD Schema 结构校验错误 | 误作变量顺序、Label 或 Role 与 IG 不一致 | `DM`(638)、`CO`(376)、`SM`(367)、`SV`(395)、`AG`(418)、`CM`(449)、`ML`(392)、`PR`(383)、`SU`(343)、`AE`(406)、`DS`(310)、`DV`(338)、`BS`(349)、`CP`(467)、`EG`(298)、`PE`(219) |

**修订方案**：以目标 Pinnacle 21 引擎（明确区分 FDA / PMDA / NMPA 及规则库版本）导出/建立**全库统一 P21 规则 ID 字典**，批量校对各域教程第 10 节表格；若某些场景无单一确定规则 ID，应改写为清晰的“核查方向”（如“主键唯一性检查”“孤儿受试者检查”“CT 合规检查”），切勿硬编张冠李戴的规则号。同时注意 `SD0063` 在部分新引擎/v3.3+ 中已调整严格度或退场，需注明引擎版本差异。

### 10 · Define-XML 2.1 的 `Origin` 规则错误（波及两篇基础教程）

- **位置与现状**：
  1. [09_DefineXML与Pinnacle21.md](SDTM-IG教学/01_基础/09_DefineXML与Pinnacle21.md#L79)（L79、91–96、584）：将 `Derived`/`Assigned`/`Protocol` 的 `@Source` 写作“可选（或省略）”；将 `Not Available` 写作研究未收集 `Exp` 空列的常规 SDTM Origin；第 584 行还将 aCRF 页码要求泛化到 `Source="Vendor"`，与同篇第 257 行无 aCRF 页码的中心实验室 `LBORRES` 示例矛盾。
  2. **[原报告遗漏]** [04_变量角色与Core属性.md](SDTM-IG教学/01_基础/04_变量角色与Core属性.md#L192)：同样将 `Not Available` 列入面向 SDTM 的 Origin 速查表作为 `Exp` 空列的常规取值。
- **权威依据与修订方案**：依据 Define-XML v2.1 §4.3.2.1。在 SDTM 数据集中，`@Type` 为 `Collected`/`Derived`/`Assigned`/`Protocol` 时，**`@Source` 均为必填**（唯一例外是 `Predecessor` 不使用 `@Source`）；**`Not Available` 不适用于标准 SDTM 数据集**（全空变量应保留并配合 `def:HasNoData="Yes"` 与 `def:CommentDef` 说明）。同时限定 aCRF `DocumentRef` 要求仅针对源自 CRF/ePRO 表单页的记录，避免泛化到 `Vendor` 电子传输。

### 11 · `SUPP--` 示例仍保留已勘误的 `QEVAL="SPONSOR"`（波及两篇文档）

- **位置与现状**：
  1. [SUPP_补充限定.md](SDTM-IG教学/08_关系与补充结构/SUPP_补充限定.md#L132-L136) 及第 190–193 行；
  2. **[原报告遗漏]** [08_关系结构总览_SUPP_RELREC_POOLDEF.md](SDTM-IG教学/01_基础/08_关系结构总览_SUPP_RELREC_POOLDEF.md#L179)。
- **权威依据与修订方案**：CDISC SDTMIG v3.4 Official Errata 已明确将 §8.4.3 Example 1 Row 2（`AETRTEM`，`QORIG="Derived"`）的 `QEVAL` 从 `"SPONSOR"` 更正为空（null）。应同步修订两处表格，保留对原排印版历史背景的注释，强化区分 `QEVAL`（主观评价者角色）与 `QORIG`（数据来源）。

### 12 · `SUPP--` 的 `QORIG` 混用了旧来源词（`CRF`/`eDT`）与 Define-XML 2.1 口径

- **位置与现状**：[SUPP_补充限定.md](SDTM-IG教学/08_关系与补充结构/SUPP_补充限定.md#L111)（L111、134、233，宏默认 `qorig=CRF`）、[08_关系结构总览_SUPP_RELREC_POOLDEF.md](SDTM-IG教学/01_基础/08_关系结构总览_SUPP_RELREC_POOLDEF.md#L163)、[SUPP_Variables_IG34.csv](SDTM-IG教学/11_Spec模板库/SUPP_Variables_IG34.csv#L10)。
- **权威依据与修订方案**：依据 CDISC Known Issue（*QORIG Values Not Matching Define-XML v2.1 Origin Type Values*），在与 Define-XML v2.1 配套的工作流中，`QORIG` 应对齐 `def:Origin/@Type` 取值（`Assigned`、`Collected`、`Derived`、`Protocol`），即用 **`Collected`** 替代旧词 `CRF`/`eDT`。可将 `CRF`/`eDT` 保留为历史示例或采集渠道背景说明，但应将宏默认参数与 CSV 模板口径统一改为 `Collected`。

### 13 · `PC` 将 FDA TCG 非临床 SEND 的 `BLQ`/`PCCALCN` 写成临床 SDTM 强制要求（波及两份 CSV）

- **位置与现状**：
  1. [PC_药代动力学浓度.md](SDTM-IG教学/06_发现类域/PC_药代动力学浓度.md#L185-L196)（另见 L49、73、117、168、242、251、289、337、349、369、404）：将 `PCSTRESC = "BLQ"`、`SUPPPC.PCCALCN` 表述为 FDA 对人用 SDTM PC 的“唯一/强制要求”，并断言 `BQL` 是错误值。
  2. **[原报告未点明]** [PC_Variables_IG34.csv](SDTM-IG教学/11_Spec模板库/PC_Variables_IG34.csv#L15-L16) 及 [PC_PP_CodeLists_IG34.csv](SDTM-IG教学/11_Spec模板库/PC_PP_CodeLists_IG34.csv#L10)：同样直接写入“FDA TCG 要求填 `BLQ`（而非 `BQL`）……插补值放 `SUPPPC.PCCALCN`”。
- **权威依据与修订方案**：经核查 FDA Study Data Technical Conformance Guide，明确规定 `PCSTRESC="BLQ"`（区别于生物分析报告的 `BQL`）以及 `SUPPPC.PCCALCN` 的条文位于 **Section 4.1.3（SEND 非临床毒理/药代部分）**，而非人用临床 SDTM。虽然临床项目常借鉴此惯例以保持报告一致，但教材和 CSV 必须写清适用范围：区分 SEND 要求与临床 SDTM 惯例，指导读者按研究实际规范与申报约定处理并在 cSDRG 声明。

---

## 5. P2 · Spec 模板库与总索引表述优化（条目 14–15）

### 14 · 10 份码表 CSV 缺少 CT 版本归属，且 8 份含通配符/多值目标列

- **位置与现状**：
  - [DM_人口学.md](SDTM-IG教学/02_特殊用途域/DM_人口学.md#L34-L36) 称 [DM_CodeLists_IG34.csv](SDTM-IG教学/11_Spec模板库/DM_CodeLists_IG34.csv) 为“7 个官方代码表全量值”，但 CSV 第 2 行 `DOMAIN` 仅列 1 行 `DM`；第 4–6 行将明确说明不可用于 `DM.DTHFL` 的 `N`/`U`/`NA` 混放在 `Target Variable = DM.DTHFL` 下；第 15 行虽提示了 `UNDIFFERENTIATED` / `INTERSEX` 的新旧变化，但缺少逐行 CT 发布日期字段。
  - 对全部 **10 份 CodeLists CSV** 实测扫描 `Target Variable` 列是否含 `*`、`/` 或 `;` 合并语法，结果如下：

| CodeLists CSV 文件 | 总行数 | 含 `*` / `/` / `;` 行数 | 示例 / 问题 |
|---|---:|---:|---|
| `EX_CM_CodeLists_IG34.csv` | 116 | **112** | 多变量合并/通配符，无法直接按变量关联导入 |
| `LB_CodeLists_IG34.csv` | 265 | **161** | 多变量合并/通配符 |
| `PC_PP_CodeLists_IG34.csv` | 84 | **69** | 含 `PP.PP*RESU`（L46–49）等通配符 |
| `TS_CodeLists_IG34.csv` | 62 | **46** | 多变量合并/通配符 |
| `VS_EG_PE_CodeLists_IG34.csv` | 151 | **44** | 分号拼接多域多变量 |
| `IS_CodeLists_IG34.csv` | 74 | **21** | 多变量合并/通配符 |
| `AE_DS_CodeLists_IG34.csv` | 71 | **18** | 多变量合并/通配符 |
| `TU_TR_RS_CodeLists_IG34.csv` | 111 | **12** | 多变量合并/通配符 |
| `DM_CodeLists_IG34.csv` | 31 | 0 | `DOMAIN` 仅 1 行；`DM.DTHFL` 混含 `N`/`U`/`NA` |
| `SV_CodeLists_IG34.csv` | 25 | 0 | 缺逐行 CT 发布日期列 |

- **修订方案**：将“全量值”改为准确的范围描述（如“DM 常用核心子集与参考值”）；增加 `CT_Release_Date`、`Source`、`Applicable_Flag`（区分码表全集与变量允许子集）；如定位为可自动化导入工具的模板，应将 `Target Variable` 拆分为标准原子变量名。

### 15 · 总索引将 63 个标准数据集/结构表述为“63 个域”与“一键复制”

- **位置与现状**：[00_SDTM教程总索引.md](SDTM-IG教学/00_SDTM教程总索引.md#L28)（L28、250）及 [ALL_Datasets_IG34.csv](SDTM-IG教学/11_Spec模板库/ALL_Datasets_IG34.csv)（63 行数据）。
- **复核与修订方案**：该 CSV 的 63 行中包含 `RELREC`、`RELSPEC`、`RELSUB` 及 `SUPP--`（关系数据集，其中 `SUPP--` 还是需按父域实例化的名称模板），并非 63 个独立观察域；且 `SDTMIG_v3.4.pdf` §3.2.1、§4.1.9 给出的 Keys 仅为标准元数据起点，实际项目仍需按记录粒度核实 Natural Key。建议改为“63 个标准数据集/结构元数据起点”。

---

## 6. 对原 GPT 审阅报告的交叉复核与纠偏汇总

| 核查维度 | 原 GPT 报告表现 | 本次二次复核结论与补充 |
|---|---|---|
| **事实准确性** | 01、03、04、05、08、09、10、11、13、14、15 及范围复核均经得起验证 | 全部采纳，无编造文件、无虚构行号 |
| **PDF 节号引用** | 第 02 条误写 `§8.3.2`；第 07 条误写 `§6.3.10` | 更正为 **`§8.3.1`**（p.431）与 **`§6.3.9.2`**（p.325） |
| **业务修订建议** | 第 02 条建议把 `TU-TR` 改为 `TULNKID`/`TRLNKGRP` | **纠偏**：`TRLNKGRP` 已用于 `TR-RS` 链路，建议保留历史示例并加注 §1.5 勘误说明 |
| **全库扫描深度** | 第 06 条仅列 4 篇 `--DY`；第 12 条仅点出 DM `CT2002`；漏查 4 个关联文件 | 扩充至 **38 篇 `--DY`**、**25+ 篇 8 类 P21 规则**，补齐 `04`、`08`、`PC_Variables`/`PC_PP_CodeLists` 及 10 份 CSV 统计 |

---

## 7. 验证通过项与分阶段修复建议

### 7.1 经复核确认无误的要点

- **文件数量**：实测 `SDTM-IG教学` 确为 **86 篇 Markdown、74 份 CSV**。
- **变量模板枚举合法性**：全部 **63 份** `*_Variables_IG34.csv` 的 `Role`、`Core`、`Type` 列均无拼写错误或非法枚举值。
- **`BS.VISITNUM` Core**：`SDTMIG_v3.4.pdf` p.196 通用表为 `Perm`，p.197 BS 专表为 **`Exp`**，教材与模板以专表为准，正确。
- **`PE.PELAT` Role**：`SDTMIG_v3.4.pdf` p.316 确为 **`Variable Qualifier`**（与 `VS.VSLAT` 不同），`PE` 规范表此处正确。
- **已对齐官方勘误项**：`SV` 示例键已使用 `VISITNUM`；`SE` 配套 `DM` 示例已使用 `BRTHDTC`。

### 7.2 分阶段修复路线图

1. **阶段 1（优先级最高 · 修 P0 代码缺陷）**：修复 `SV`、`RELREC`、`SUPP--`、`%iso_dtc`、`QS` 5 处示例代码/宏，并批量加固全库 38 篇域教程的 `--DY` 日期区间防护。
2. **阶段 2（修 P1 标准勘误与规则一致性）**：同步更新 17 个变量模板 CSV 及对应 13 篇域教程正文的 `Role` 勘误；统一 `04`/`09` 的 Define-XML 2.1 `Origin` 表与 `SUPP` 的 `QEVAL`/`QORIG` 口径；修正 `PC` 教程与 2 份 CSV 的 SEND/SDTM 范围描述；建立 P21 官方规则字典并批量校对 25+ 篇域教程的规则 ID。
3. **阶段 3（修 P2 模板与总索引）**：完善 10 份 CodeLists CSV 的 CT 版本日期与变量子集标识（如需自动化导入则拆分原子变量名），并修正总索引中“63 个域”“一键复制”表述。
