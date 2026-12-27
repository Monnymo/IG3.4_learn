# SDTMIG v3.4 学习材料全量审阅问题汇总

> **审阅对象**：[SDTM-IG教学](file:///e:/IG3.4_learn/SDTM-IG教学) 目录下**全部 160 个文件**（86 篇 `.md` + 74 份 `.csv`）  
> **权威基准**：本地 [SDTMIG_v3.4.pdf](file:///e:/IG3.4_learn/SDTMIG_v3.4.pdf)（461 页全文 `_ig34_pages_tmp.json`）、CDISC SDTMIG v3.4 Official Errata / Known Issues、SDTM v2.0、Define-XML v2.1、Pinnacle 21 校验规则库、既有 [最终修订清单](file:///e:/IG3.4_learn/ques/SDTMIG_v3.4_最终修订清单.md)（A01–C06）与 [最终修订变量对照.csv](file:///e:/IG3.4_learn/ques/SDTMIG_v3.4_最终修订变量对照.csv)  
> **审阅日期**：2026-12-26  
> **审阅方式**：全量自动化确定性脚本审计（160/160） + 74 份 CSV 深度专项审计 + 10 批次并行 AI 逐篇全文语义精读（86/86 篇 MD） + 关键 P0/P1 原文回查复核  
> **只读保证**：本次审阅未修改 `SDTM-IG教学/` 下任何文件，未覆盖 `ques/` 下任何既有报告。

---

## 1. 执行摘要与量化总览

经过上轮（A01–C06）修订后，`SDTM-IG教学/` 的**主体框架与 CSV 模板规范度已显著提升**，多项核心硬伤已彻底闭环（详见第 2 节）。但通过本次覆盖全部 160 个文件的独立全量复审，共确认需进一步修订的问题 **168 项**（含 **18 项 P0 严重硬伤**、**40 项 P1 重要问题**、**73 项 P2 一般问题**、**37 项 P3 轻微提示**）。

### 1.1 按严重级别分布

| 严重级别 | 定义 | 数量 | 占比 |
|---|---|---:|---:|
| **P0** | 严重：代码块反转破坏渲染、SAS 直接报错/编译失败/冲突检测失效/严重字符截断、`--LOBXFL` 误标、核心规范写反或同文直接冲突 | **18** | 10.7% |
| **P1** | 重要：P21 规则编号张冠李戴、MD 与 CSV 官方术语/位置冲突、SAS `$20` 截断或逻辑缺陷、算术/公式矛盾、总索引或导语重大错漏 | **40** | 23.8% |
| **P2** | 一般：跨文档规则口径不一、示例笔误未注、CSV 追加区物理行 `Order` 倒置、SAS 边界防护不足、行数声明偏差 | **73** | 43.5% |
| **P3** | 轻微：表述不够精确、非关键 SAS 健壮性、页码范围略窄、格式不统一或 IG 原文瑕疵未注 | **37** | 22.0% |
| **合计** | 全部实证确认条目（已去重、已核对行号） | **168** | 100.0% |

### 1.2 按问题来源（历史修订残余 vs 本次新发现）

| 来源分类 | 数量 | 占比 | 说明 |
|---|---:|---:|---|
| 本次全量新发现 | **105** | 62.5% | 上轮 A01–C06 未覆盖的深层代码缺陷、规范偏差、CSV/MD 细节冲突 |
| 上轮修订残余/回归 | **63** | 37.5% | 上轮修订仅改主表/部分文件，遗漏同文档导语、自测题、P21 表或配套 CSV |
| **合计** | **168** | 100.0% | — |

### 1.3 按问题类别分布

| 问题类别 | 数量 | 占比 |
|---|---:|---:|
| SAS或代码示例缺陷 | **62** | 36.9% |
| 修订清单残余 | **29** | 17.3% |
| CSV与MD不一致 | **25** | 14.9% |
| 标准规范偏差 | **23** | 13.7% |
| 跨文档矛盾 | **9** | 5.4% |
| 示例数据与逻辑错误 | **9** | 5.4% |
| 受控术语与编码 | **8** | 4.8% |
| 格式与链接 | **3** | 1.8% |
| **合计** | **168** | 100.0% |

### 1.4 按主归属目录分布

| 目录 | 条目数 |
|---|---:|
| `00_SDTM教程总索引.md` | 2 |
| `01_基础` | 11 |
| `02_特殊用途域` | 13 |
| `03_试验设计域` | 5 |
| `04_干预类域` | 13 |
| `05_事件类域` | 17 |
| `06_发现类域` | 66 |
| `07_发现类About` | 4 |
| `08_关系与补充结构` | 7 |
| `09_研究参考` | 3 |
| `10_受控术语库` | 17 |
| `11_Spec模板库` | 10 |
| **合计** | **168** |

---

## 2. 上轮修订清单（A01–C06）落地复查摘要

### 2.1 自动化实测确认已彻底闭环的重点指标

| 核验项目 | 实测结果 | 结论 |
|---|---|---|
| 双链 `[[...]]` 与相对路径链接完整性（全部 86 篇 MD） | **0 处断链** | 闭环通过 |
| Markdown 表格列数、`--TESTCD > 8` / `--TEST > 40`、YAML 与乱码 | **0 处异常**（仅 `09_DefineXML` 代码块围栏奇数） | 基本通过（除 `P0-01`） |
| `*_Variables_IG34.csv` 变量总量与 B01/B02/B03 落地 | 63 份共 **1,917 标准 + 126 追加 = 2,043 行**，与 `最终修订变量对照.csv` **0 处差异** | 闭环通过 |
| `*_Variables_IG34.csv` 枚举合法性（`Type`/`Core`/`Role`）与 UTF-8 BOM | **0 处非法枚举、0 份缺 BOM** | 闭环通过 |
| 允许区间 ISO 8601 `DTC` 变量建议长度（A11） | **121 个变量已全部升级为 `40`**（`≤20` 为 **0 个**） | CSV 闭环（注：部分 MD 内 SAS 示例仍硬编码 `$20`） |
| `ALL_Datasets_IG34.csv` 与 63 份变量模板集合匹配及主键存在性 | **63/63 一一匹配**，0 个缺失主键变量 | 闭环通过 |

### 2.2 全库规模性待处理事项（项目导入前须知，不重复计入单条缺陷）

以下 4 项属于**模板设计约定与项目导入前加工提示**（与上轮清单 B11/C01 一致），在此单列量化基线：

| 项目 | 实测规模 | 处理说明 |
|---|---|---|
| 33 份变量模板 CSV 物理行顺序未按 `Order` 数值排序 | **33 份**（追加变量统一置于表尾） | 正常小数插入设计，导入 Spec 工具时须按 `Order` **数值排序**；其中 `CE`/`EC`/`ML`/`PC`/`PR` **5 份追加区内部也存在倒置**，已单列为 P2 缺陷 |
| `*_Variables_IG34.csv` 非 Define-XML 2.1 单一 Origin 类型 | **1366 行 / 62 份 CSV** | 含 `CRF`、`CRF / Derived`、`Assigned / CRF` 等简写，实际建 Define-XML 2.1 时须拆为合法 `Type` + `Source` |
| `*_CodeLists_IG34.csv` `Target Variable` 含 `*`/`/`/`;` 通配符拼接 | **483 行 / 8 份 CSV** | 教学速查简写，且每行均已有导入拆分提示；正式导入 Define-XML / Spec 工具前须拆为原子变量名 |
| 教程全文 P21 规则编号引用规模 | **292 处命中 / 49 篇 MD** | 仍存在多处张冠李戴与跨文档冲突（重点见第 4 节 P1 与第 5 节 P2 的 C02 残余条目） |

### 2.3 上轮修订残余主要集中在 5 类场景

1. **C02（P21 规则编号与检查点解耦）**：干预类（`CM`/`EC`/`EX`/`ML`/`PR`/`SU`）、事件类（全部 7 篇 10.2 节）、发现类（`BS`/`CP`/`CV`/`FA`/`GF`/`PC`/`PP`/`PE`/`OE`/`NV`/`RE`/`VS`）仍残留大量误标规则号（如 `SD0002`/`SD0003`/`SD0004`/`SD0008`/`SD0011`/`SD0012`/`SD0067`/`SD0070`/`SD0080`/`SD0086`/`SD1001`/`SD1014`/`SD1043`/`SD1076`/`SD1078`/`SD1092`/`SD1205`）及可扩展码表误挂 `CT2001`。
2. **B01（Role 官方勘误）**：CSV 模板已 100% 改对，但 `AG`/`EC`/`EX` 三篇 MD 的导语、Spec 必检清单、§9/§11 版本差异表与自测题仍残留“按原表填 `Variable Qualifier`”，与自身 §3.2 规范表直接打架。
3. **C03/C06（SAS 代码日期 `$20` 与 `length` 防截断）**：CSV 已把 DTC 升级到 `40`，但 `SV`/`SE`/`SM`/`AG`/`CM`/`EC`/`PR`/`SU`/`ML`/`DA`/`DD`/`FT`/`GF`/`IE`/`IS` 等 MD 内的 SAS 示例仍硬编码 `$20`；`CV`/`EG`/`BS`/`FA`/`HO` 仍缺 `length` 声明导致首次赋值截断。
4. **A01/B05/B10（跨段落同步）**：`SE` L384 仍误将 SE 列为 `SUPP--` 父域；`10_版本差异` L331/L395 仍对 `LBORREF`/`LBSTREFC`/`LBSTREFN` 写绝对禁令；`DM`/`SV` 导语仍宣称代码表为“全量值”；`LB`/`CT_LB`/`IS`/`PC`/`PP`/`CT_TS`/`CT_事件类`/`CT_肿瘤` 存在多处旧数字或简称未同步。
5. **勘误框标题计数与正文加注不一致**：`SM`（“4 处”实列 5 条）、`TM`（“3 处”实列 4 条）、`SV`（“3 处”实列 4 条，正文仍写 Day 26 未注 27）。

---

## 3. P0 级问题（严重：须立即修复）（共 18 项）

以下 **18 项**均经逐行原文回查核实，涉及：**Markdown 渲染损坏、SAS 代码直接编译/运行报错、冲突检测恒假失效、新建字符变量严重静默截断、`--LOBXFL` 暴露前误判、核心规范方向写反，以及同文档内与官方勘误直接冲突**。

### `P0-01` RELSUB 中 SREL 的主客体关系方向表述写反

- **位置**：[01_基础/08_关系结构总览_SUPP_RELREC_POOLDEF.md (L273)](file:///e:/IG3.4_learn/SDTM-IG教学/01_基础/08_关系结构总览_SUPP_RELREC_POOLDEF.md#L273)
- **分类**：标准规范偏差 ｜ **来源**：本次新发现（语义审阅-batch_01）
- **问题详情**：RELSUB 规范表第 5 行 SREL 的说明写为：`从 USUBJID/POOLID 视角看 RSUBJID 的关系`。该表述将主客体方向说反：若 USUBJID 是母亲、RSUBJID 是孩子，按“看 RSUBJID”的字面理解会误填 `CHILD, BIOLOGICAL`，而 IG 官方规定恰恰相反（Row 1 填 `MOTHER, BIOLOGICAL`，即 USUBJID 本身是 RSUBJID 的生物母亲）。
- **依据**：SDTMIG v3.4 Section 8.7（PDF p.438）SREL CDISC Notes：“Describes the relationship of the subject identified in USUBJID or the pool identified in POOLID to the subject or pool identified in RSUBJID.” 及 p.439 Example 1（Row 1: 001 母亲 | 002 孩子 | MOTHER, BIOLOGICAL）。
- **修改建议**：将 L273 的说明修改为：`描述 USUBJID/POOLID（作为主语）相对于 RSUBJID 是什么关系（例：001 为母亲、002 为孩子时，001→002 行填 MOTHER, BIOLOGICAL）`。

### `P0-02` XML 代码块围栏未闭合导致全篇后续代码块开闭反转

- **位置**：[01_基础/09_DefineXML与Pinnacle21.md (L214（L182-L220）)](file:///e:/IG3.4_learn/SDTM-IG教学/01_基础/09_DefineXML与Pinnacle21.md#L214)
- **分类**：格式与链接 ｜ **来源**：上轮修订残余/回归（语义审阅-batch_01）
- **问题详情**：### 3.2 ItemGroupDef 的 XML 代码块在 L182 开启后，L214 `<!-- 注：对应变量 AEENDTC ... -->` 后面漏写闭合围栏 ```，直接进入 L216 `> **提示**：...` 与 L218 标题。这导致 L220 原本用于开启 3.3 的 ```xml 反而成了 3.2 的闭合围栏，全文后续所有代码块开闭彻底反转，直到末尾 L555 留下奇数个围栏，严重破坏渲染与代码复制。
- **依据**：Markdown 代码块语法规则；自动化 Check 8 复核确认该文件共 23 个 ``` 围栏（奇数）。
- **修改建议**：在 L214 注释行之后、L216 `> **提示**：` 之前补上一个独立的闭合围栏 ```，使全文围栏恢复为偶数（24 个），并核验 3.2–5.5 所有代码块渲染正常。

### `P0-03` SE 跨表勾稽矩阵误将 SE 列为 SUPP-- 合法父域（与本文件 L52/L291 自相矛盾）

- **位置**：[02_特殊用途域/SE_受试者元素.md (L384)](file:///e:/IG3.4_learn/SDTM-IG教学/02_特殊用途域/SE_受试者元素.md#L384)
- **分类**：跨文档矛盾 ｜ **来源**：上轮修订残余/回归（语义审阅-batch_02）
- **问题详情**：跨表一致性勾稽矩阵中写道：`| **[[CO_评论]] / [[SUPP_补充限定]]** | 评论/补充限定均以 RDOMAIN = "SE"、IDVAR = "SESEQ" 关联至具体 Element 行。 |` 这直接将 `SE` 当成 `SUPP--` 合法父域，违反 IG 3.4 §8.4 规定（`SE` 不在 `SUPP--` 父域范围内），且与本文件 L52（“SE 不在 IG §8.4 所列 SUPP-- 父域范围内”）和 L291（“SE 不在 IG §8.4 SUPP-- 父域范围内”）严重自相矛盾。
- **依据**：SDTMIG v3.4 Section 8.4（PDF p.431）："general-observation class datasets (Events, Findings, Interventions), Demographics (DM), and Subject Visits (SV)"；且与本文 L52、L291 表述直接矛盾
- **修改建议**：将 L384 拆开或改写：保留 `[[CO_评论]]` 以 `RDOMAIN = "SE"`、`IDVAR = "SESEQ"` 挂接至具体 Element 行；明确标注 `[[SUPP_补充限定]]` 不适用于 `SE`（`SE` 不在 IG §8.4 `SUPP--` 父域范围内，额外说明写入 Define-XML/cSDRG，独立观察另行归域）。

### `P0-04` SV 示例 SQL 未输出 STUDYID 导致后续 sort 报错且日期变量长度仅 20

- **位置**：[02_特殊用途域/SV_受试者访视.md (L295-L311)](file:///e:/IG3.4_learn/SDTM-IG教学/02_特殊用途域/SV_受试者访视.md#L295-L311)
- **分类**：SAS或代码示例缺陷 ｜ **来源**：本次新发现（语义审阅-batch_02）
- **问题详情**：SAS 代码 `proc sql; create table sv_dates as select a.usubjid, a.visitnum, min(a.evdt) as _min_dt length=20, max(a.evdt) as _max_dt length=20 ... group by a.usubjid, a.visitnum;` 未选择也未按 `a.studyid` 分组，紧接着 L311 执行 `proc sort data=sv_dates; by studyid usubjid visitnum; run;` 会在运行时直接报错 `ERROR: Variable STUDYID not found`；同时 `_min_dt`/`_max_dt` 设为 `length=20` 对含秒、小数秒或时区的 ISO 8601 datetime（可达 25+ 字符）存在静默截断风险。
- **依据**：SAS 语法与作用域约束；SDTMIG v3.4 §5.5 SV 建议长度（SV_Variables_IG34.csv SVSTDTC/SVENDTC 为 Char 40）
- **修改建议**：在 `sv_dates` 的 `select` 与 `group by` 中补齐 `a.studyid`（`left join dm` 条件也同步加上 `a.studyid = b.studyid`），并将 `_min_dt`/`_max_dt` 长度调整为 `length=40`（与 `SV_Variables_IG34.csv` 中 `SVSTDTC`/`SVENDTC` 建议长度对齐）。

### `P0-05` AGROUTE 的 Role 在同文档内自相矛盾（规范表为 Record Qualifier，§11 与自测题仍写 Variable Qualifier）

- **位置**：[04_干预类域/AG_操作剂.md (L138, L308, L431, L464-L465)](file:///e:/IG3.4_learn/SDTM-IG教学/04_干预类域/AG_操作剂.md#L138)
- **分类**：修订清单残余 ｜ **来源**：上轮修订残余/回归（语义审阅-batch_03）
- **问题详情**：同一篇文档内 `AGROUTE` 的 Role 给出完全相反的填报指导：`L138`（§3.2 规范表）和 `L308`（§8.1 Spec 必检清单）均已按 CDISC 官方 Errata 改为 `Record Qualifier`（与 CSV 模板一致）；但 `L431`（§11 v3.4 vs v3.3 差异清单）却写“（部分旧笔记误写为 Record Qualifier……）| 默认按 v3.4 Final 原表填 `Variable Qualifier`，跑 P21 确认”，`L464-L465`（§12.2 自测题 4）也仅强调“在 SDTMIG v3.4 Final PDF 原表（p.93）中仍标注为 `Variable Qualifier`”而未提官方勘误。
- **依据**：SDTMIG v3.4 Official Errata（03_Role勘误.csv 第 2 行：`AG_Variables_IG34.csv` L26 `AGROUTE`: Variable Qualifier → Record Qualifier）及本地 `AG_Variables_IG34.csv` 核对结果。PDF p.93 原排印版为 Variable Qualifier。
- **修改建议**：统一 §11（L431）与 §12.2 自测题 4（L464-L465）口径：注明 SDTMIG v3.4 Final PDF p.93 原表印为 `Variable Qualifier`，但 CDISC 官方 Errata 已正式更正为 `Record Qualifier`（与 §3.2、§8.1 及 `AG_Variables_IG34.csv` 保持一致），并删除“部分旧笔记误写为 Record Qualifier”的反向表述。

### `P0-06` ECROUTE 的 Role 在同文档内自相矛盾（导语、Spec 清单与 P21 表三处漏改）

- **位置**：[04_干预类域/EC_按收集方式记录的暴露.md (L35, L136, L278, L343)](file:///e:/IG3.4_learn/SDTM-IG教学/04_干预类域/EC_按收集方式记录的暴露.md#L35)
- **分类**：修订清单残余 ｜ **来源**：上轮修订残余/回归（语义审阅-batch_03）
- **问题详情**：`L136`（§3.2 规范表）已按 CDISC 官方 Errata 将 `ECROUTE` 改为 `Record Qualifier`（与 CSV 一致）；但导语摘要 `L35` 写“（**`ECROUTE`** 仍为 **`Variable Qualifier`**）”，§7.1 Spec 必检清单 `L278` 写“**`ECROUTE` Role=`Variable Qualifier`**”，§9 P21 对照表 `L343` 写“（`ECROUTE` 仍为 `Variable Qualifier`）”，三处均漏改且与 §3.2 直接冲突。
- **依据**：SDTMIG v3.4 Official Errata（03_Role勘误.csv 第 8 行：`EC_Variables_IG34.csv` L25 `ECROUTE`: Variable Qualifier → Record Qualifier）及本地 `EC_Variables_IG34.csv` 核对结果。PDF p.108 原排印版为 Variable Qualifier。
- **修改建议**：将 L35、L278、L343 同步更新为：`ECROUTE` 在 SDTMIG v3.4 原排印版 PDF p.108 印为 `Variable Qualifier`，已按 CDISC 官方 Errata 更正为 `Record Qualifier`（与 §3.2 及 `EC_Variables_IG34.csv` 一致），提交时按项目锁定 P21 规则库核实。

### `P0-07` EXROUTE 的 Role 在同文档内自相矛盾（导语、Spec 清单、§9 与自测题四处漏改）

- **位置**：[04_干预类域/EX_暴露.md (L35, L138, L224, L314, L338-L339)](file:///e:/IG3.4_learn/SDTM-IG教学/04_干预类域/EX_暴露.md#L35)
- **分类**：修订清单残余 ｜ **来源**：上轮修订残余/回归（语义审阅-batch_03）
- **问题详情**：`L138`（§3.2 规范表）已按 CDISC 官方 Errata 将 `EXROUTE` 改为 `Record Qualifier`（与 CSV 一致）；但以下 4 处仍保留旧口径：导语摘要 `L35` 写“**`EXROUTE`** 在 v3.4 Final PDF 规范表 p.104 仍标为 **`Variable Qualifier`**”，§6.1 必检清单 `L224` 写“**`EXROUTE` Role=`Variable Qualifier`**”，§9 版本差异表 `L314` 写“部分旧资料误写 Record Qualifier | **PDF p.104 规范表仍为 `Variable Qualifier`** | 按 v3.4 Final 原表提交 `Variable Qualifier`”，§10.2 自测题 2 `L338-L339` 仅答 `EXROUTE = Variable Qualifier`。
- **依据**：SDTMIG v3.4 Official Errata（03_Role勘误.csv 第 9 行：`EX_Variables_IG34.csv` L20 `EXROUTE`: Variable Qualifier → Record Qualifier）及本地 `EX_Variables_IG34.csv` 核对结果。PDF p.104 原排印版为 Variable Qualifier。
- **修改建议**：统一 L35、L224、L314、L338-L339 与 §3.2 及 CSV 口径：明确说明 PDF p.104 原表印为 `Variable Qualifier`，CDISC 官方 Errata 已更正为 `Record Qualifier`，移除 L314 中“部分旧资料误写 Record Qualifier”的误导表述。

### `P0-08` SAS 示例缺失 length 声明致 bsstresu/bsstresc 截断风险

- **位置**：[06_发现类域/BS_生物样本发现.md (L258-L278)](file:///e:/IG3.4_learn/SDTM-IG教学/06_发现类域/BS_生物样本发现.md#L258-L278)
- **分类**：SAS或代码示例缺陷 ｜ **来源**：本次新发现（语义审阅-batch_05）
- **问题详情**：SAS 示例未预先使用 `length` 语句声明 `bsstresu`/`bsstresc` 等目标列长度。L258–L259 首次赋值 `bsstresc = strip(put(bsstresn, best32.));` 和 `bsstresu = 'ng/mL';`；若输入数据集中不含这两列，SAS 编译期会将 `bsstresu` 长度锁定为 5 字节、`bsstresc` 长度锁定为 32 字节。后续 L271–L272、L277–L278 的 `else` 分支执行 `bsstresu = strip(bsorresu)`（如 `cells/uL`、`copies/mL`）或长文本 `bsstresc = strip(bsorres)` 时会发生静默截断。
- **依据**：SAS DATA 步编译期规则：变量长度由编译器首次遇到该变量的位置决定；字符串字面量 `'ng/mL'` 为 5 字节，`put(x, best32.)` 为 32 字节（`strip()` 返回长度等于参数长度）。
- **修改建议**：在 `if bsstat = 'NOT DONE'` 之前显式添加 `length bsstresc $200 bsstresu $40 _op $2;`（长度与 `BS_Variables_IG34.csv` 建议长度对齐），确保所有分支均不截断。

### `P0-09` SAS 示例首次赋 'Y' 致 cvstresc 截断为 1 字节且漏赋 cvstresu

- **位置**：[06_发现类域/CV_心血管系统发现.md (L292-L301)](file:///e:/IG3.4_learn/SDTM-IG教学/06_发现类域/CV_心血管系统发现.md#L292-L301)
- **分类**：SAS或代码示例缺陷 ｜ **来源**：本次新发现（语义审阅-batch_05）
- **问题详情**：L292–L301 的定性/定量分流代码缺少 `length` 声明：L293 首次赋值 `cvstresc = 'Y';`，若源表不含 `cvstresc`，编译期将锁定其长度为 1 字节，导致 L298 `strip(put(cvstresn, best32.))` 与 L300 `upcase(strip(cvorres))` 将 `"2.18"`、`"CLASS A"`、`"REDUCED"` 截断为 `"2"`、`"C"`、`"R"`。此外 L297 注释要求“在此处统一换算并同步写 `CVSTRESU`”，但代码未对 `cvstresu` 赋值；且 L285–L289 的 `cv_lobx` 数据步仅为注释占位、无法直接运行。
- **依据**：SAS DATA 步编译期规则：首次赋值 `'Y'` 会将新建字符变量 `cvstresc` 长度固定为 1 字节；另注释提及写 `CVSTRESU` 但代码中缺失该赋值。
- **修改建议**：在代码段前补充 `length cvstresc $200 cvstresu $40;`；在数值分支中补充 `cvstresu = strip(cvorresu);`（及实际换算分支），并在 `Y`/`N` 定性分支清空 `cvstresn` 与 `cvstresu`；将 L285–L289 标注为伪代码骨架或补齐真实派生实现。

### `P0-10` 两段 SAS 示例缺失 length 声明致严重变量截断风险

- **位置**：[06_发现类域/EG_心电图检查.md (L244-L278)](file:///e:/IG3.4_learn/SDTM-IG教学/06_发现类域/EG_心电图检查.md#L244-L278)
- **分类**：SAS或代码示例缺陷 ｜ **来源**：本次新发现（语义审阅-batch_05）
- **问题详情**：两段 SAS 示例均缺少 `length` 声明。尤其 `data work.eg_qtcf_drv;`（L266–L278）：`egtestcd = 'QTCFAG'` 锁定 `$6`、`egtest = 'QTcF Interval, Aggregate'` 锁定 `$24`、`egorres = ''`/`egorresu = ''` 锁定 `$1`、`egstresu = 'ms'` 锁定 `$2`、`egstresc = strip(put(egstresn, best.))` 默认 `$12`；与主 EG 数据集 `set` 合并时将截断 `SPRTARRY`/`TECHQUAL`（8 字符）、`beats/min`（9 字符）及 `ATRIAL FIBRILLATION`（19 字符）等取值。第一段代码 L246 若 `egstresu` 为新建变量同样锁定 `$2`。
- **依据**：SAS DATA 步编译期变量长度锁定规则；`EG_Variables_IG34.csv` 建议长度：`EGTESTCD $8`、`EGTEST $40`、`EGORRES $200`、`EGORRESU/EGSTRESU $20`、`EGSTRESC $200`。
- **修改建议**：在两段代码开头均显式声明 `length egtestcd $8 egtest $40 egorres egstresc $200 egorresu egstresu $20 egdrvfl $1;`（与 `EG_Variables_IG34.csv` 对齐），并将 `best.` 改为 `best32.`。

### `P0-11` FTLOBXFL 暴露前判定使用裸字符比较存在同日误判风险

- **位置**：[06_发现类域/FT_功能测试.md (L304-L305)](file:///e:/IG3.4_learn/SDTM-IG教学/06_发现类域/FT_功能测试.md#L304-L305)
- **分类**：SAS或代码示例缺陷 ｜ **来源**：本次新发现（语义审阅-batch_05）
- **问题详情**：L304–L305 使用裸字符比较：`_pre_exp = (not missing(FTSTRESC) and not missing(rfxstdtc) and lengthn(strip(FTDTC)) >= 10 and FTDTC < rfxstdtc);`。当受试者首次给药当天未采集具体检查时间（如 `FTDTC = "2024-03-01"`，10 字符）而 `RFXSTDTC = "2024-03-01T08:00"`（16 字符）时，SAS 字符比较 `'2024-03-01' < '2024-03-01T08:00'` 为真，会将给药当天可能发生在给药后的记录误判为暴露前！含时区偏移时字符比较同样不可靠。
- **依据**：ISO 8601 字符字典序比较规则与 SDTMIG v3.4 `RFXSTDTC`/`--LOBXFL` 边界判定规范。
- **修改建议**：先拦截含 `/` 区间或时区偏移；同日且一方缺少时间分量时不应盲目按字典序判为 `< rfxstdtc`，应按方案约定（如结合计划时点 `FTTPT`/`PREDOSE` 或仅比较完整日期时间/严格早于首剂日期 `date(FTDTC) < date(RFXSTDTC)`）处理，并注明此边界风险。

### `P0-12` LBLOBXFL 派生代码存在缺失值 `. < x` 误判为暴露前及未拦截区间 `/` 的 Bug

- **位置**：[06_发现类域/LB_实验室检查.md (L409-L412)](file:///e:/IG3.4_learn/SDTM-IG教学/06_发现类域/LB_实验室检查.md#L409-L412)
- **分类**：SAS或代码示例缺陷 ｜ **来源**：本次新发现（语义审阅-batch_06）
- **问题详情**：`LBLOBXFL` 派生代码写作：`if prxmatch('/^\d{4}-\d{2}-\d{2}T\d{2}:\d{2}/', strip(lbdtc)) and prxmatch('/^\d{4}-\d{2}-\d{2}T\d{2}:\d{2}/', strip(rfxstdtc)) then _is_pre = (input(strip(lbdtc), ?? is8601dt.) < input(strip(rfxstdtc), ?? is8601dt.));`。该正则未排除区间 `/` 且未锚定字符串末尾；若 `lbdtc` 为 `2024-01-01T08:00/2024-01-01T10:00` 或非法日期 `2024-02-30T10:00`，`input(..., ?? is8601dt.)` 将返回 `.`，而 SAS 中 `. < 非缺失值` 评估为 True（`_is_pre = 1`），会错误标记 `LBLOBXFL = 'Y'`。
- **依据**：SAS 比较规则中缺失数值 `.` 小于任何非缺失数值（`. < x` 恒为 True）；且 ISO 8601 区间（含 `/`）不属于单时点日期时间，不可用单值 `is8601dt.` 强转比较（参见 SDTMIG v3.4 §4.4.8 / §4.5.9）。
- **修改建议**：先排除 `/` 并锚定正则，将 `input(...)` 结果存入临时变量 `_lb_dttm`/`_rf_dttm`，仅在 `not missing(_lb_dttm) and not missing(_rf_dttm)` 时执行 `_is_pre = (_lb_dttm < _rf_dttm);`。

### `P0-13` MILOBXFL 派生代码存在缺失值 `. < x` 误判暴露前及未拦截区间 `/` 的 Bug

- **位置**：[06_发现类域/MI_显微镜发现.md (L299-L302)](file:///e:/IG3.4_learn/SDTM-IG教学/06_发现类域/MI_显微镜发现.md#L299-L302)
- **分类**：SAS或代码示例缺陷 ｜ **来源**：本次新发现（语义审阅-batch_06）
- **问题详情**：`MILOBXFL` 派生代码与 `LB` 存在同构缺陷：`_cand = (input(strip(midtc), ?? is8601dt.) < input(strip(rfxstdtc), ?? is8601dt.));` 未校验两个 `input()` 返回值均非缺失，且正则未拦截区间 `/`。当 `midtc` 解析失败返回 `.` 时，`. < 非缺失时间` 恒为 True（`_cand = 1`），会错标 `MILOBXFL = 'Y'`。
- **依据**：SAS 中缺失值 `.` 小于任何非缺失数值（`. < x` 恒为 True）；SDTMIG v3.4 §4.5.9 规定 `--LOBXFL` 仅标记严格早于 `RFXSTDTC` 的非缺失观测。
- **修改建议**：增加 `index(strip(midtc), '/') = 0 and index(strip(rfxstdtc), '/') = 0` 并用末尾锚点限定正则；先赋 `_mi_dttm`/`_rf_dttm`，仅在二者均 `not missing` 时比较 `_mi_dttm < _rf_dttm`。

### `P0-14` MKLOBXFL 派生代码直接用字符序 `mkdtc < rfxstdtc` 比较，同日纯日期会误判为暴露前

- **位置**：[06_发现类域/MK_肌肉骨骼系统发现.md (L302-L303)](file:///e:/IG3.4_learn/SDTM-IG教学/06_发现类域/MK_肌肉骨骼系统发现.md#L302-L303)
- **分类**：SAS或代码示例缺陷 ｜ **来源**：本次新发现（语义审阅-batch_06）
- **问题详情**：`MKLOBXFL` 派生代码直接写 `where=(not missing(mkorres) and length(strip(mkdtc))>=10 and mkdtc < rfxstdtc)`。当 `mkdtc = "2024-01-05"`（纯日期，缺时刻）而 `rfxstdtc = "2024-01-05T08:00"` 时，ASCII 字典序下短字符串小于前缀扩展，`"2024-01-05" < "2024-01-05T08:00"` 恒为 True，即使检查是在当天给药后做的也会被错标为暴露前 `MKLOBXFL = 'Y'`。同时未排除 `/` 区间、未校验 `rfxstdtc` 非空与格式合法性。
- **依据**：SDTMIG v3.4 §4.5.9 明确 `--LOBXFL` 为首次暴露 `RFXSTDTC` 之前的最后一次非缺失观测；ISO 8601 字符串在精度不同（纯日期 vs 日期时间）、包含区间 `/` 或时区偏移不同时不可直接按字典序比较。
- **修改建议**：参照 `LB`/`MI` 修正后的双分支逻辑（先排除 `/` 并校验 ISO 8601 与 `not missing`）：同为带时刻值用 `is8601dt.` 数值比较；含任一纯日期时仅在 `日期 < 暴露日期` 时判定为暴露前，同日缺时刻不得自动判为暴露前。

### `P0-15` SAS 模板未声明 FASTRESU 长度导致非 mm 单位被截断为 2 字节

- **位置**：[07_发现类About/FA_发现类About总论.md (L272, L285-L292)](file:///e:/IG3.4_learn/SDTM-IG教学/07_发现类About/FA_发现类About总论.md#L272)
- **分类**：SAS或代码示例缺陷 ｜ **来源**：本次新发现（语义审阅-batch_09）
- **问题详情**：L272 仅声明了 `length fastresc $200;`，未声明 `length fastresu $40;`。L285/L290 首次赋值 `fastresu = 'mm';` 会将 `fastresu` 长度锁定为 2 字节，随后 L292 `else if not missing(faorresu) then fastresu = faorresu;` 会将所有超过 2 字符的单位（如 `mg/dL`、`mmHg`、`mcg`、`years`、`beats/min`）静默截断为前 2 个字符。
- **依据**：SAS DATA 步字符变量长度由首次赋值语句决定；若未显式声明 length，后续更长赋值会被静默截断，导致 FASTRESU 与源单位不一致。
- **修改建议**：在 L272 补充 `length fastresc $200 fastresu $40;`，确保保留原单位时不会发生截断；同时建议对 `faorresu` 大小写做标准化映射。

### `P0-16` SAS 冲突检测引用未在 BY 语句中的 first.RELTYPE/last.RELTYPE 导致失效

- **位置**：[08_关系与补充结构/RELREC_记录关系.md (L272-L284)](file:///e:/IG3.4_learn/SDTM-IG教学/08_关系与补充结构/RELREC_记录关系.md#L272-L284)
- **分类**：SAS或代码示例缺陷 ｜ **来源**：本次新发现（语义审阅-batch_09）
- **问题详情**：L272-L284 中 `proc sort` 排序键含 `RELTYPE`，但紧随其后的 `data work.relrec_dup work.relrec_conflict;` 的 `BY` 语句仅写了 `by STUDYID RDOMAIN USUBJID IDVAR IDVARVAL RELID;`（漏了 `RELTYPE`）。因此 `if first.RELTYPE ne last.RELTYPE` 中两个变量均未初始化（恒为 `.`），条件恒假，`work.relrec_conflict` 永远为 0 行；后续 `nodupkey` 会直接静默掩盖 `ONE`/`MANY` 冲突。
- **依据**：SAS DATA 步 BY 组处理规则：`first.<var>` / `last.<var>` 仅对出现在 `BY` 语句中的变量有效；未列入 `BY` 语句的 `first.RELTYPE` / `last.RELTYPE` 会被当作未初始化普通变量，值恒为缺失。
- **修改建议**：在冲突检查时改用 `retain _prev_reltype;` 跨行比较，或改为 `proc sql` 按 `(STUDYID, RDOMAIN, USUBJID, IDVAR, IDVARVAL, RELID)` 分组并用 `having count(distinct RELTYPE) > 1` 准确检出 `RELTYPE` 冲突后再决定去重。

### `P0-17` %add_supp_long 宏传入字符型 IDVAR 时编译期报格式错误

- **位置**：[08_关系与补充结构/SUPP_补充限定.md (L247-L249)](file:///e:/IG3.4_learn/SDTM-IG教学/08_关系与补充结构/SUPP_补充限定.md#L247-L249)
- **分类**：SAS或代码示例缺陷 ｜ **来源**：本次新发现（语义审阅-batch_09）
- **问题详情**：L247-L249 在 DATA 步同一作用域内写作：`_id_type = vtype(&idvar.); if _id_type = 'N' then IDVARVAL = strip(put(&idvar., best32.)); else IDVARVAL = strip(vvaluex("&idvar."));`。运行期 `if` 分支无法阻止 SAS 编译器对 `put(&idvar., best32.)` 的类型检查，传入字符型 `idvar=`（如 `QSCAT`）时会报格式错误（`ERROR 48-59` / `Numeric format BEST32. used with character variable`）而执行失败。
- **依据**：SAS DATA 步在编译期检查所有条件分支的函数参数类型；对字符型变量使用数值格式 `best32.` 调用 `put(charvar, best32.)` 会引发编译期类型/格式错误，与文档 7.2 节 `SUPPQS`（`IDVAR=QSCAT` 为字符型）的典型用法直接冲突。
- **修改建议**：改为在宏编译期通过 `%sysfunc(open)`/`%sysfunc(varnum)`/`%sysfunc(vartype)` 判断 `&idvar.` 类型，再条件生成 `put(&idvar., best32.)` 或 `strip(&idvar.)` 单一分支代码，避免另一分支进入 DATA 步编译期。

### `P0-18` %add_supp_long 宏 ERROR 日志引用了未定义变量 len

- **位置**：[08_关系与补充结构/SUPP_补充限定.md (L256-L257)](file:///e:/IG3.4_learn/SDTM-IG教学/08_关系与补充结构/SUPP_补充限定.md#L256-L257)
- **分类**：SAS或代码示例缺陷 ｜ **来源**：本次新发现（语义审阅-batch_09）
- **问题详情**：L256-L257 写道：`put "ERR" "OR: [SUPP_LONG] 源文本超出 _rem 缓冲长度（可能截断）: " USUBJID= IDVARVAL= len= &max_rem_len.;`。其中 `len=` 未在宏内任何位置定义或赋值，且 `&max_rem_len.` 裸输出缺乏变量标签说明。
- **依据**：SAS `PUT` 语句中 `<变量名>=` 会引用同名数据集变量；若该变量未提前赋值，会产生 `NOTE: Variable ... is uninitialized.` 并输出缺失值 `.`。
- **修改建议**：在 `if` 判断前先计算 `_len = lengthn(strip(&valvar.));`，并将日志语句改为 `if _len > &max_rem_len. then put "ERR" "OR: [SUPP_LONG] 源文本超出 _rem 缓冲长度（可能截断）: " USUBJID= IDVARVAL= _len= "max_rem_len=&max_rem_len.";`。

## 4. P1 级问题（重要：优先修复）（共 40 项）

以下问题影响规范判断、P21 排错准确度、MD 与 CSV 一致性及受控术语正确性，建议紧随 P0 批次完成修订。

### `P1-01` Appendix D 全量表重复 EXTERNAL 并漏掉 ORIGINAL | OR

- **位置**：[01_基础/05_变量命名与派生规则.md (L64-L65)](file:///e:/IG3.4_learn/SDTM-IG教学/01_基础/05_变量命名与派生规则.md#L64-L65)
- **分类**：标准规范偏差 ｜ **来源**：本次新发现（语义审阅-batch_01）
- **问题详情**：文档标榜“Appendix D 官方全部变量命名片段表（106 个官方词条）”，但实际第 2 列 L64 与 L65 连续重复写入了两次 `EXTERNAL | X`，同时漏掉了 IG p.450 位于 `ORIGIN | ORIG` 与 `OTHER | OTH, O` 之间的官方词条 **`ORIGINAL | OR`**。
- **依据**：SDTMIG v3.4 Appendix D: CDISC Variable-naming Fragments（PDF p.449-451）逐行集合比对：IG 原表共 106 项，本表 106 行但仅 105 个唯一项（重复 EXTERNAL|X，缺失 ORIGINAL|OR）。
- **修改建议**：删除重复的一条 `EXTERNAL | X`，并补回官方词条 `ORIGINAL | OR`（可按字母顺序调整第 2 列位置，保持全表共 106 个唯一官方词条）。

### `P1-02` LBORREF/LBSTREFC/LBSTREFN 迁移清单与自测题答案同 §7.6 结论矛盾

- **位置**：[01_基础/10_版本差异_v3.3与v3.4.md (L331, L395)](file:///e:/IG3.4_learn/SDTM-IG教学/01_基础/10_版本差异_v3.3与v3.4.md#L331)
- **分类**：修订清单残余 ｜ **来源**：上轮修订残余/回归（语义审阅-batch_01）
- **问题详情**：L251 已准确修订为：`LBORREF、LBSTREFC、LBSTREFN 未列入最终版 LB 规范表（Appendix E p.457 说明缺少明确用例，不作为常规推荐列；但按 §2.7 与 LB 假设 5 并非绝对禁令，确有合适参考结果用例时可评估使用）`。但同文档第 9 节迁移清单 L331 仍硬性写`**删除 LBORREF、LBSTREFC、LBSTREFN**`，第 10 节自测题 7 答案 L395 仍写`v3.4 规范表中均不存在，建库不得再保留`，前后直接自相矛盾。
- **依据**：SDTMIG v3.4 Appendix E §6.3.5.6（PDF p.457）及 Section 2.7（p.15-16）；同文档 L251 与总索引 L373 的既有修订结论。
- **修改建议**：将 L331 与 L395 的绝对化措辞统一对齐 L251：说明这 3 个变量未列入最终版 v3.4 LB 规范表、常规迁移建议移除/不再保留，但非 §2.7 绝对禁令，确有参考结果用例时可按 §2.7/LB 假设评估使用。

### `P1-03` TI 示例 SAS 代码 _ietest_raw 从未赋值导致超长校验失效且漏写 label/drop

- **位置**：[03_试验设计域/TI_入排标准.md (L212-L246)](file:///e:/IG3.4_learn/SDTM-IG教学/03_试验设计域/TI_入排标准.md#L212-L246)
- **分类**：SAS或代码示例缺陷 ｜ **来源**：本次新发现（语义审阅-batch_02）
- **问题详情**：示例代码在 `work.ti_raw` 中声明了 `_ietest_raw $1000`（L212），但后续赋值全部直接写入 `IETEST = "..."`（`$200`），`_ietest_raw` 全程从未赋值；导致 L244 `if lengthn(strip(_ietest_raw)) > 200` 成为永假死代码，超 200 字符原文会在赋值 `IETEST` 时直接静默截断；此外 L230 注释称“赋予正式变量标签（与 Define-XML 严格一致）”，但代码缺少任何 `label` 语句，也未 `drop _ietest_raw;`，会将临时列直接带入提交数据集 `sdtm.ti`。
- **依据**：SAS 数据步执行逻辑与 SDTMIG v3.4 §7.4.1 / §4.5.3.1（`IETEST` 上限 200 字符，超长须摘要并在元数据保留全文）
- **修改建议**：先将原始入排文本赋给 `_ietest_raw`，校验 `lengthn(strip(_ietest_raw)) > 200` 并给出告警后再赋/摘要到 `IETEST`；在输出 `sdtm.ti` 时补齐 8 个标准变量的正式 `label` 语句，并使用 `drop _ietest_raw;` 剔除临时变量。

### `P1-04` 同批文档对 P21 规则 SD0086 的含义定义直接冲突（开始日期为空 vs 单位缺失）

- **位置**：[04_干预类域/CM_合并用药.md (L470（对照 EC L339、EX L299）)](file:///e:/IG3.4_learn/SDTM-IG教学/04_干预类域/CM_合并用药.md#L470)
- **分类**：跨文档矛盾 ｜ **来源**：上轮修订残余/回归（语义审阅-batch_03）
- **问题详情**：同一批干预类域文档中，`SD0086` 被赋予两个完全不同的含义：`CM_合并用药.md` L470 写“`SD0086`（`CM` 有记录但 `CMSTDTC` 为空）”；而 `EC_按收集方式记录的暴露.md` L339 写“`SD0085` / `SD0086`（`ECDOSE` 与 `ECDOSTXT` 冲突 / 单位缺失）”，`EX_暴露.md` L299 同样写“`SD0085` / `SD0086`（`EXDOSE` 与 `EXDOSTXT` 同时有值 / 无单位）”。同一规则号同批指向矛盾，误导学习者。
- **依据**：跨文档一致性核查及修订清单 C02（“把验证器规则号与 IG 要求分开”，无法核实具体规则号时应改写为数据检查点）。
- **修改建议**：对照目标版本的 Pinnacle 21 官方规则字典逐一核实 `SD0086` 的真实定义；若当前项目无统一锁定规则库，应按 C02 原则改写为不绑定具体编号的“数据检查点（如：开始日期为空检查 / 剂量有值但单位缺失检查；具体规则号以目标 P21 规则库为准）”。

### `P1-05` ML SAS 模板对 MLDTC/MLSTDTC/MLENDTC 重复声明冲突长度（$20 vs array $40）

- **位置**：[04_干预类域/ML_餐食.md (L306、L322、L328)](file:///e:/IG3.4_learn/SDTM-IG教学/04_干预类域/ML_餐食.md#L306)
- **分类**：SAS或代码示例缺陷 ｜ **来源**：本次新发现（语义审阅-batch_03）
- **问题详情**：`ML_餐食.md` L306 先声明 `MLDTC MLSTDTC MLENDTC $20`，紧接着 L322 又写 `array _dtc[3] $40 MLDTC MLSTDTC MLENDTC;`。在 SAS 中对已设定长度的字符变量在 `array` 语句里重新指定不同长度 `$40`，会触发长度冲突警告并沿用既有 `$20` 长度；而 L328 的正则表达式明确允许匹配毫秒与时区偏移（最长超过 20 字符），存在截断风险。
- **依据**：SAS DATA Step 语法规范（`LENGTH` 与 `ARRAY` 长度定义冲突）及 ISO 8601 字符串长度要求（如 `YYYY-MM-DDThh:mm:ss.sss+hh:mm` 为 29 字符）。
- **修改建议**：将 L306 的 `MLDTC MLSTDTC MLENDTC`（以及 `MIDSDTC`）长度统一放宽为 `$40`（或去除 L322 `array` 中的 `$40`，统一由前置 `length` 语句声明 `$40`），避免数组长度冲突和带毫秒/时区时间戳截断。

### `P1-06` C02 未彻底闭环：batch_04 七篇文档 P21 规则号仍存在大量跨文档张冠李戴

- **位置**：[05_事件类域/AE_不良事件.md (L403-L407)](file:///e:/IG3.4_learn/SDTM-IG教学/05_事件类域/AE_不良事件.md#L403-L407)
- **分类**：修订清单残余 ｜ **来源**：上轮修订残余/回归（语义审阅-batch_04）
- **问题详情**：上轮 C02 仅替换了 `04_P21规则检索.csv` 命中的 `SD0083`/`DD0001`/`SD0059` 等少数规则号，而本批次 7 篇 10.2 节中仍保留大量未核验且彼此冲突的 `SDxxxx` 规则号。最典型的跨文档矛盾有：
1. `SD0080`：在 `AE_不良事件.md:L403`、`DS_处置.md:L309` 解释为 `--DY` 研究日错误，在 `HO_医疗接触.md:L387` 却解释为“`Exp` 变量 `HOSTDTC` 为空”；
2. `SD1076`：在 `DS_处置.md:L308` 解释为“`DS` 与 `DM` 日期不一致”，在 `DV_方案偏离.md:L341`、`HO_医疗接触.md:L388`、`MH_病史.md:L406` 却解释为“`--ENDTC < --STDTC` 起止日期倒置”；
3. `SD0063`：在 `MH_病史.md:L409` 解释为“`MedDRA ExternalCodeList` 缺失”，与全库其余文档原将其用于“变量顺序/Label 不一致”冲突；
4. 其余如 `SD0002`/`SD0003`/`SD0006`/`SD0011`/`SD0018`/`SD0025`/`SD0061`/`SD0070`/`SD0071`/`SD1001`/`SD0009`/`SD1120`/`SD0037`/`SD1014`/`SD1231`/`SD2213`/`SD1042`/`SD1043`/`SD2217`/`SD1082`/`SD1094`/`SD0057`/`SD1205`/`SD0010` 均未附“具体规则号以目标 P21 规则库为准”说明。
- **依据**：ques/SDTMIG_v3.4_最终修订清单.md C02（把验证器规则号与 IG 要求分开；检索明细未覆盖的规则号亦须核实或改写为数据检查点）
- **修改建议**：对 batch_04 全部 7 篇文档 10.2 节（AE L403–L407、BE L402–L405、CE L376–L378、DS L308–L311、DV L339–L345、HO L386–L391、MH L404–L410）统一执行 C02 口径：消除 `SD0080`/`SD1076`/`SD0063` 等跨文档张冠李戴，凡未在目标 P21 引擎规则库中逐条核实的编号，均改写为中性“检查点描述（具体规则号与级别以目标 P21 规则库为准）”。

### `P1-07` CE SAS 示例用 compress(...,'kd') 提取 CETOXGR 会误拼版本号或区间数字

- **位置**：[05_事件类域/CE_临床事件.md (L311-L312)](file:///e:/IG3.4_learn/SDTM-IG教学/05_事件类域/CE_临床事件.md#L311-L312)
- **分类**：SAS或代码示例缺陷 ｜ **来源**：本次新发现（语义审阅-batch_04）
- **问题详情**：`cetoxgr = compress(strip(_raw_toxgr), , 'kd');` 无差别提取字符串中所有数字字符。若源值带有量表名/版本号（如 `"CTCAE v5.0 Grade 2"` 或 `"Grade 2 (v5)"`）或范围（如 `"Grade 2-3"`），会错误拼接成 `"502"`、`"25"` 或 `"23"`；若项目采用非数值量表（如字母/文字等级），则会被清空。且未在赋值前显式声明 `length cetoxgr $20;`。
- **依据**：SDTMIG v3.4 §6.2.3 CETOXGR CDISC Notes（p.149：“If value is from a numeric scale, represent only the number (e.g., "2", not "Grade 2")”）；SAS 字符派生安全性要求
- **修改建议**：显式声明 `length cetoxgr $20;`，并改用精确正则提取 `Grade` 后紧跟的单个等级数字（如 `if prxmatch('/^\s*(?:GRADE\s*)?([1-5])\s*$/i', _raw_toxgr) then cetoxgr = prxchange('s/^\s*(?:GRADE\s*)?([1-5])\s*$/$1/i', 1, strip(_raw_toxgr));`），对不符合预期格式的值输出核查日志而非用 `compress(..., 'kd')` 暴力拼接；同时注明仅适用于数值量表。

### `P1-08` MH 正文漏同步 B02 修订后的追加变量摆放位置（与 CSV 冲突）

- **位置**：[05_事件类域/MH_病史.md (L101, L111)](file:///e:/IG3.4_learn/SDTM-IG教学/05_事件类域/MH_病史.md#L101)
- **分类**：CSV与MD不一致 ｜ **来源**：上轮修订残余/回归（语义审阅-batch_04）
- **问题详情**：上轮 B02 修订将 `MH_Variables_IG34.csv` 中 `MHPTCD`/`MHHLT`/`MHHLTCD`/`MHHLGT`/`MHHLGTCD` 调整为 Order `11.1–11.5`（排在 `MHEVDTYP` 之后）、将 `MHREASOC` 调整为 Order `15.1`（排在 `MHOCCUR` 之后、`MHSTAT` 之前），但 `MH_病史.md` 正文未同步更新：L101 仍写“首选术语（`MHDECOD` 为标准表变量；`MHPTCD` 紧随其后）”，L111 仍写“`MHREASOC`……置于 `MHREASND` 之后”。
- **依据**：SDTMIG v3.4 §6.2.6 / ques/SDTMIG_v3.4_最终修订清单.md B02 与最终修订变量对照.csv（MHPTCD–MHHLGTCD 建议 Order 为 11.1–11.5，MHREASOC 建议 Order 为 15.1）
- **修改建议**：统一 MD 正文与 `MH_Variables_IG34.csv` 的追加变量排序说明：按 B02/SDTM v2.0 排序，将 L101 改为说明 `MHPTCD`–`MHHLGTCD` 置于 `MHEVDTYP` 之后（Order 11.1–11.5），将 L111 改为“置于 `MHOCCUR` 之后、`MHSTAT` 之前（Order 15.1）”。

### `P1-09` P21 规则编号 SD0003/SD0004 张冠李戴（非 Exp 缺失）

- **位置**：[06_发现类域/BS_生物样本发现.md (L346)](file:///e:/IG3.4_learn/SDTM-IG教学/06_发现类域/BS_生物样本发现.md#L346)
- **分类**：修订清单残余 ｜ **来源**：上轮修订残余/回归（语义审阅-batch_05）
- **问题详情**：原文写为：`| `SD0003` / `SD0004`（`BSREFID`/`BSCAT`/`BSSTRESN` 等 Exp 缺失） | 未按 BS 规范表保留 Exp 列，或字符结果导致整列 `BSSTRESN` 为空 | ...`。同表 L348、L349 已将原误编规则改为描述性检查点并注明“具体规则号以目标 P21 规则库为准”，但 L346 漏改，仍将 `SD0003`/`SD0004` 张冠李戴为 Exp 缺失检查。
- **依据**：FDA Validator Rules / Pinnacle 21 官方规则库：SD0003 = "Invalid ISO 8601 value for variable"，SD0004 = "Inconsistent value for DOMAIN"，均与 Expected 变量缺失检查无关。
- **修改建议**：改为描述性表述（如“Expected 变量缺失检查点（`BSREFID`/`BSCAT`/`BSSTRESN` 等 Exp 缺失；具体规则号与级别以目标 P21 规则库为准）”），删除误写的 `SD0003` / `SD0004`。

### `P1-10` P21 规则编号 SD0070/SD1043 张冠李戴（非研究日校验）

- **位置**：[06_发现类域/BS_生物样本发现.md (L350)](file:///e:/IG3.4_learn/SDTM-IG教学/06_发现类域/BS_生物样本发现.md#L350)
- **分类**：修订清单残余 ｜ **来源**：上轮修订残余/回归（语义审阅-batch_05）
- **问题详情**：原文写为：`| `SD0070` / `SD1043`（`BSDY = 0` 或与 `RFSTDTC` 不符） | 研究日公式误算为 0 或对部分日期强行补 `01` | **真错，必改**。 |`。属上轮清理 P21 规则号误编时的漏改残余。
- **依据**：FDA Validator Rules / Pinnacle 21 官方规则库：SD0070 = "No Exposure record found for subject"，SD1043 = "Inconsistent value for --TESTCD within --TEST"，均与研究日（--DY）计算无关。
- **修改建议**：改为描述性检查点（如“研究日一致性检查点（`BSDY = 0` 或与 `RFSTDTC` 不符；具体规则号与级别以目标 P21 规则库为准）”），删除误写的 `SD0070` / `SD1043`。

### `P1-11` P21 规则编号 SD0003/SD0004 张冠李戴（非 Exp 缺失）

- **位置**：[06_发现类域/CP_细胞表型发现.md (L464)](file:///e:/IG3.4_learn/SDTM-IG教学/06_发现类域/CP_细胞表型发现.md#L464)
- **分类**：修订清单残余 ｜ **来源**：上轮修订残余/回归（语义审阅-batch_05）
- **问题详情**：原文写为：`| `SD0003` / `SD0004`（`CPMRKSTR` / `CPDTC` / `CPSTRESC` 缺失） | 未意识到 `CPMRKSTR` 是 CP 的 `Exp` 列 | **真错，必改**（`CPSTAT='NOT DONE'` 时结果列可空）。 |`。同表 L467、L468 已完成去硬编码修订，但 L464 漏改。
- **依据**：FDA Validator Rules / Pinnacle 21 官方规则库：SD0003 = "Invalid ISO 8601 value for variable"，SD0004 = "Inconsistent value for DOMAIN"，均与 Expected 变量缺失检查无关。
- **修改建议**：改为描述性检查点（如“Expected 变量缺失检查点（`CPMRKSTR`/`CPDTC`/`CPSTRESC` 缺失；具体规则号与级别以目标 P21 规则库为准）”），删除误写的 `SD0003` / `SD0004`。

### `P1-12` P21 规则编号 SD0011/SD0012 张冠李戴（非 Key 重复）

- **位置**：[06_发现类域/CP_细胞表型发现.md (L466)](file:///e:/IG3.4_learn/SDTM-IG教学/06_发现类域/CP_细胞表型发现.md#L466)
- **分类**：修订清单残余 ｜ **来源**：上轮修订残余/回归（语义审阅-batch_05）
- **问题详情**：原文写为：`| `SD0011` / `SD0012`（默认 7 列 Key 重复） | 同一访视同一时间点含多亚群/状态/条件/复孔 | ...`。属上轮清理 P21 规则号误编时的漏改残余。
- **依据**：FDA Validator Rules / Pinnacle 21 官方规则库：SD0011 = "ARM/ARMCD Screen Failure mismatch"，SD0012 = "--STDY must be less than or equal to --ENDY"，均与默认 Key 重复检查无关。
- **修改建议**：改为描述性检查点（如“主键重复检查点（默认 7 列 Key 重复；具体规则号与级别以目标 P21 规则库为准）”），删除误写的 `SD0011` / `SD0012`。

### `P1-13` P21 规则编号 SD1092 张冠李戴（非 NOT DONE 互斥）

- **位置**：[06_发现类域/CV_心血管系统发现.md (L329)](file:///e:/IG3.4_learn/SDTM-IG教学/06_发现类域/CV_心血管系统发现.md#L329)
- **分类**：修订清单残余 ｜ **来源**：上轮修订残余/回归（语义审阅-batch_05）
- **问题详情**：原文写为：`| `SD1092`（`CVSTAT="NOT DONE"` 但结果非空） | 状态与结果未互斥，或图像质量不合格直接删行 | ...`。属上轮清理 P21 规则号误编时的漏改残余。
- **依据**：FDA Validator Rules / Pinnacle 21 官方规则库：SD1092 = "--ENDY variable value should be populated when --ENDTC and RFSTDTC are complete"，与 --STAT="NOT DONE" 互斥检查无关。
- **修改建议**：改为描述性检查点（如“状态与结果互斥检查点（`CVSTAT="NOT DONE"` 但结果非空；具体规则号与级别以目标 P21 规则库为准）”），删除误写的 `SD1092`。

### `P1-14` length 置于 set 之后失效且 dadtc $20 存截断风险

- **位置**：[06_发现类域/DA_药物计数.md (L262-L266)](file:///e:/IG3.4_learn/SDTM-IG教学/06_发现类域/DA_药物计数.md#L262-L266)
- **分类**：SAS或代码示例缺陷 ｜ **来源**：本次新发现（语义审阅-batch_05）
- **问题详情**：L262 先写 `set raw_da;`、L263–L266 才写 `length ... dadtc $20;`。存在两处实害缺陷：① 若 `raw_da` 中已包含同名字符变量，写在 `set` 之后的 `length` 语句完全失效，且会触发 `WARNING: Length of character variable ... has already been set.`；② `dadtc $20` 过短，会截断 L289 正则明确支持的带小数秒或时区偏移的完整 ISO 8601 日期时间（如 `2024-03-01T12:30:45.123+08:00`，29 字符），导致正则失配、`DADY` 缺失，并与 CSV 建议长度 `40` 不一致。
- **依据**：SAS DATA 步变量长度规则（`length` 须置于 `set` 之前）；ISO 8601 带小数秒/时区偏移长度可达 29+ 字符；`DA_Variables_IG34.csv` 中 `DADTC` 的 `Length_Suggest = 40`。
- **修改建议**：将 `length` 语句移到 `set raw_da;` 之前，并将 `dadtc $20` 扩为 `dadtc $40`（与 `DA_Variables_IG34.csv` 对齐）。

### `P1-15` length 置于 set 之后失效且 dddtc $20 存截断风险

- **位置**：[06_发现类域/DD_死亡详情.md (L235-L238)](file:///e:/IG3.4_learn/SDTM-IG教学/06_发现类域/DD_死亡详情.md#L235-L238)
- **分类**：SAS或代码示例缺陷 ｜ **来源**：本次新发现（语义审阅-batch_05）
- **问题详情**：L235 先写 `set raw_dd;`、L236–L238 才写 `length ... dddtc $20;`。同样存在两处缺陷：① 若 `raw_dd` 已含同名字符列，`set` 之后的 `length` 语句无效并触发 `WARNING`；② `dddtc $20` 会截断 L255 正则支持的带小数秒或时区偏移的完整 ISO 8601 日期时间，导致正则失配、`DDDY` 无法算出，且与 CSV 建议长度 `40` 不一致。
- **依据**：SAS DATA 步变量长度规则（`length` 须置于 `set` 之前）；ISO 8601 带小数秒/时区偏移长度可达 29+ 字符；`DD_Variables_IG34.csv` 中 `DDDTC` 的 `Length_Suggest = 40`。
- **修改建议**：将 `length` 语句移到 `set raw_dd;` 之前，并将 `dddtc $20` 扩为 `dddtc $40`（与 `DD_Variables_IG34.csv` 对齐）。

### `P1-16` FTDTC 声明为 $20 与正则及 CSV 建议长度 40 不一致

- **位置**：[06_发现类域/FT_功能测试.md (L262)](file:///e:/IG3.4_learn/SDTM-IG教学/06_发现类域/FT_功能测试.md#L262)
- **分类**：SAS或代码示例缺陷 ｜ **来源**：本次新发现（语义审阅-batch_05）
- **问题详情**：L262 将 `FTDTC` 声明为 `$20`，但 L296 的 ISO 8601 正则明确允许小数秒与时区偏移（如 `2024-03-01T12:30:45.123+08:00`，29 字符）。超出 20 字符的日期时间会被截断，导致正则失配、`FTDY` 变为缺失，且与 CSV 建议长度 `40` 不一致。
- **依据**：ISO 8601 带小数秒/时区偏移长度可达 29+ 字符；`FT_Variables_IG34.csv` 中 `FTDTC` 的 `Length_Suggest = 40`。
- **修改建议**：将 `FTDTC $20` 扩为 `FTDTC $40`（与 `FT_Variables_IG34.csv` 对齐）。

### `P1-17` GFDTC 声明为 $20 与正则及 CSV 建议长度 40 不一致

- **位置**：[06_发现类域/GF_基因组学发现.md (L328)](file:///e:/IG3.4_learn/SDTM-IG教学/06_发现类域/GF_基因组学发现.md#L328)
- **分类**：SAS或代码示例缺陷 ｜ **来源**：本次新发现（语义审阅-batch_05）
- **问题详情**：L328 将 `GFDTC` 声明为 `$20`，与 L361 的 ISO 8601 正则（支持小数秒与时区偏移）及 CSV 建议长度 `40` 不一致，存在截断并导致 `GFDY` 缺失的风险。
- **依据**：ISO 8601 带小数秒/时区偏移长度可达 29+ 字符；`GF_Variables_IG34.csv` 中 `GFDTC` 的 `Length_Suggest = 40`。
- **修改建议**：将 `GFDTC $20` 扩为 `GFDTC $40`（与 `GF_Variables_IG34.csv` 对齐）。

### `P1-18` P21 规则编号 SD0003/SD0004 张冠李戴（非 Exp 缺失）

- **位置**：[06_发现类域/GF_基因组学发现.md (L426)](file:///e:/IG3.4_learn/SDTM-IG教学/06_发现类域/GF_基因组学发现.md#L426)
- **分类**：修订清单残余 ｜ **来源**：上轮修订残余/回归（语义审阅-batch_05）
- **问题详情**：原文写为：`| `SD0003` / `SD0004`（`GFREFID` / `GFMETHOD` / `GFSTRESC` 缺失） | 沿用旧模板忽略 GF 的 6 个 `Exp` 列 | ...`。同表 L430 已改为描述性检查点，但 L426 漏改。
- **依据**：FDA Validator Rules / Pinnacle 21 官方规则库：SD0003 = "Invalid ISO 8601 value for variable"，SD0004 = "Inconsistent value for DOMAIN"，均与 Expected 变量缺失检查无关。
- **修改建议**：改为描述性检查点（如“Expected 变量缺失检查点（`GFREFID`/`GFMETHOD`/`GFSTRESC` 缺失；具体规则号与级别以目标 P21 规则库为准）”），删除误写的 `SD0003` / `SD0004`。

### `P1-19` P21 规则编号 SD0011/SD0012 张冠李戴（非 Key 重复）

- **位置**：[06_发现类域/GF_基因组学发现.md (L428)](file:///e:/IG3.4_learn/SDTM-IG教学/06_发现类域/GF_基因组学发现.md#L428)
- **分类**：修订清单残余 ｜ **来源**：上轮修订残余/回归（语义审阅-batch_05）
- **问题详情**：原文写为：`| `SD0011` / `SD0012`（默认 7 列 Key 重复） | 同一 DNA 样本检出多个变异/指标 | ...`。属上轮清理 P21 规则号误编时的漏改残余。
- **依据**：FDA Validator Rules / Pinnacle 21 官方规则库：SD0011 = "ARM/ARMCD Screen Failure mismatch"，SD0012 = "--STDY must be less than or equal to --ENDY"，均与默认 Key 重复检查无关。
- **修改建议**：改为描述性检查点（如“主键重复检查点（默认 7 列 Key 重复；具体规则号与级别以目标 P21 规则库为准）”），删除误写的 `SD0011` / `SD0012`。

### `P1-20` P21 规则编号 SD1014 张冠李戴（非外部文件路径校验）

- **位置**：[06_发现类域/GF_基因组学发现.md (L429)](file:///e:/IG3.4_learn/SDTM-IG教学/06_发现类域/GF_基因组学发现.md#L429)
- **分类**：修订清单残余 ｜ **来源**：上轮修订残余/回归（语义审阅-batch_05）
- **问题详情**：原文写为：`| `SD1014`（`GFXFN` 外部文件不存在或路径不合规） | 绝对路径或漏打包外部文件 | 改为相对路径并随提交包交付，在 cSDRG 列出外部文件清单。 |`。属上轮清理 P21 规则号误编时的漏改残余。
- **依据**：FDA Validator Rules / Pinnacle 21 官方规则库：SD1014 = "Invalid TAETORD"（与 Trial Arms 定义不符），与 `GFXFN` 外部文件检查无关。
- **修改建议**：改为描述性检查点（如“外部文件引用检查点（`GFXFN` 外部文件不存在或路径不合规；具体规则号与级别以目标 P21 规则库为准）”），删除误写的 `SD1014`。

### `P1-21` v3.4 vs v3.3 差异表变量增减算术矛盾（11+2-3=10≠12）

- **位置**：[06_发现类域/LB_实验室检查.md (L488-L491)](file:///e:/IG3.4_learn/SDTM-IG教学/06_发现类域/LB_实验室检查.md#L488-L491)
- **分类**：标准规范偏差 ｜ **来源**：本次新发现（语义审阅-batch_06）
- **问题详情**：L488 写“50 个 → 62 个（净增 12）”，L489–L490 写“全新新增变量（11 个）”“重新纳入规范表（2 个）”，但 L491 却写“移除变量（3 个）｜ 含 LBSTREFC（Exp）｜ LBORREF、LBSTREFC、LBSTREFN 均从最终规范表移除”。按表内数字计算 11 + 2 - 3 = 10 ≠ 12，前后算术矛盾且混淆了“从 v3.3 移除”与“v3.4 草案加入后移除”。
- **依据**：SDTMIG v3.4 Appendix E（PDF p.457）原文：“Added permissible variables that were previously not included in the LB domain specification: LBSPCUFL, LBANMETH, LBORREF, LBSTREFN.”随后又写：“LBORREF, LBSTREFC, and LBSTREFN were removed because there is no clear use case.” 因此从 v3.3 正式移除的变量仅 LBSTREFC（1 个），LBORREF 与 LBSTREFN 为 v3.4 草案阶段先加入后移除；50 + 11 + 2 - 1 = 62。
- **修改建议**：将 L491 拆清为“从 v3.3 移除变量（1 个）：LBSTREFC（Exp）”，并另行注明“v3.4 草案阶段曾加入、最终版移除（2 个）：LBORREF、LBSTREFN（故相对 v3.3 实际 50 + 11 + 2 - 1 = 62）”。

### `P1-22` P21 规则编号张冠李戴：SD0003 实为无效 ISO 8601 而非主键重复

- **位置**：[06_发现类域/NV_神经系统发现.md (L321)](file:///e:/IG3.4_learn/SDTM-IG教学/06_发现类域/NV_神经系统发现.md#L321)
- **分类**：标准规范偏差 ｜ **来源**：本次新发现（语义审阅-batch_07）
- **问题详情**：第 9 节 L321 写 `| SD0003（主键重复） | 成对器官（左右眼）或前后扣带回缺 NVLAT/NVDIR，与官方 Keys 冲突 |`，但 `SD0003` 实为无效 ISO 8601 格式，并非主键重复规则。
- **依据**：FDA Validator Rules / Pinnacle 21 SDTM 规则定义：SD0003 = Invalid ISO 8601 value for variable。
- **修改建议**：移除错配的 `SD0003`，改为“主键唯一性检查点（具体规则号与级别以目标 P21 规则库为准）”。

### `P1-23` P21 规则编号张冠李戴：SD0003/SD1092 描述与 FDA/P21 官方定义不符

- **位置**：[06_发现类域/OE_眼科检查.md (L426-L429)](file:///e:/IG3.4_learn/SDTM-IG教学/06_发现类域/OE_眼科检查.md#L426-L429)
- **分类**：标准规范偏差 ｜ **来源**：本次新发现（语义审阅-batch_07）
- **问题详情**：第 9 节常见错误表中两处 P21 规则编号张冠李戴：① L426 写 `SD0003`（主键重复 / `OESEQ` 重复），但 `SD0003` 实为无效 ISO 8601 日期/时间格式；② L429 写 `SD1092`（`OESTAT="NOT DONE"` 但有结果），但 `SD1092` 实为 `--ENDY` 在 `--ENDTC` 与 `RFSTDTC` 均完整时未填充。
- **依据**：FDA Validator Rules / Pinnacle 21 SDTM 规则定义：SD0003 = Invalid ISO 8601 value for variable；SD1092 = --ENDY variable value is not populated。
- **修改建议**：参照同表 L424 的免责写法，移除错配的 `SD0003` 与 `SD1092`，改写为“主键 / `--SEQ` 唯一性检查点”与“`--STAT='NOT DONE'` 与结果互斥检查点（具体规则号与级别以目标 P21 规则库为准）”。

### `P1-24` PC CT 摘要表列示的同义词/简写与配套 PC_PP_CodeLists_IG34.csv 直接冲突

- **位置**：[06_发现类域/PC_药代动力学浓度.md (L161-L165)](file:///e:/IG3.4_learn/SDTM-IG教学/06_发现类域/PC_药代动力学浓度.md#L161-L165)
- **分类**：受控术语与编码 ｜ **来源**：本次新发现（语义审阅-batch_07）
- **问题详情**：正文 CT 摘要表直接把同义词/简写当成高频 Submission Value 列示，与配套 CSV 禁用提示直接冲突：① L161 的 `PKUNIT (C85494)` 列示了 `ug/L`、`mg/L`，但 `PC_PP_CodeLists_IG34.csv` L46/L48 明确注明 `ug/L`、`mg/L` 在 `PKUNIT` 中仅作同义词（应提交 `ng/mL`、`ug/mL`），且 CSV 未收录这两项作为提交值；② L163 的 `SPECTYPE (C78734)` 列示 `WHOLE BLOOD`、`CSF`，但 CSV L74/L77 明确注明官方提交值为 `BLOOD`（`Whole Blood 仅同义词`）与 `CEREBROSPINAL FLUID`（`勿填同义词 CSF`）；③ L165 的 `METHOD (C85492)` 列示 `ECLIA`，但 CSV L85 明确注明官方提交值为 `ELECTROCHEMILUMINESCENCE IMMUNOASSAY`（`勿简写 ECLIA`）。
- **依据**：配套文件 11_Spec模板库/PC_PP_CodeLists_IG34.csv 第 46、48、74、77、85 行明确标注上述官方 Submission Value 与禁用同义词规则；与 NCI EVS CDISC CT (C85494/C78734/C85492) 核对要求一致。
- **修改建议**：将 L161/L163/L165 中的示例统一改为与 `PC_PP_CodeLists_IG34.csv` 一致的 NCI EVS 官方 Submission Value（`ng/mL`/`ug/mL`、`BLOOD`/`CEREBROSPINAL FLUID`、`ELECTROCHEMILUMINESCENCE IMMUNOASSAY`），并将 `ug/L`/`mg/L`/`WHOLE BLOOD`/`CSF`/`ECLIA` 移至括号中标注“仅同义词/简写，勿直接提交”。

### `P1-25` P21 规则编号张冠李戴：SD0003/SD1001/SD1205 描述与 FDA/P21 官方定义不符

- **位置**：[06_发现类域/PC_药代动力学浓度.md (L370-L374)](file:///e:/IG3.4_learn/SDTM-IG教学/06_发现类域/PC_药代动力学浓度.md#L370-L374)
- **分类**：标准规范偏差 ｜ **来源**：本次新发现（语义审阅-batch_07）
- **问题详情**：10.2 节 Pinnacle 21 核查表中多条规则编号张冠李戴：① L370 写 `SD0003` / `SD0026`（单位缺失），但 `SD0003` 实为无效 ISO 8601 格式（仅 `SD0026` 与单位缺失相关，且准确含义是 `--ORRES` 有值时缺 `--ORRESU`）；② L371 写 `SD1001`（`PCNAM` / `PCLLOQ` 等 `Exp` 变量为空），但 `SD1001` 实为 `Duplicate SUBJID`；③ L374 写 `SD1205`（`PCELTM` 格式非 ISO 8601 duration），但 `SD1205` 实为 `EXSTDTC` 早于 `RFXSTDTC`。
- **依据**：FDA Validator Rules / Pinnacle 21 SDTM 规则定义：SD0003 = Invalid ISO 8601 value for variable；SD0026 = Missing value for --ORRESU, when --ORRES is provided；SD1001 = Duplicate SUBJID；SD1205 = EXSTDTC date is before RFXSTDTC。
- **修改建议**：删除错误的 `SD0003`、`SD1001`、`SD1205` 编号映射，参照本批 L372 的修订方式改为业务检查点描述并加注“具体规则号与级别以目标 P21 规则库为准”，同时将 `SD0026` 精确说明为“有 `--ORRES` 缺 `--ORRESU`”。

### `P1-26` P21 规则编号张冠李戴：SD0008/SD0002 描述与 FDA/P21 官方定义不符

- **位置**：[06_发现类域/PE_体格检查.md (L212-L213)](file:///e:/IG3.4_learn/SDTM-IG教学/06_发现类域/PE_体格检查.md#L212-L213)
- **分类**：标准规范偏差 ｜ **来源**：本次新发现（语义审阅-batch_07）
- **问题详情**：第 9 节常见错误表中两处 P21 规则编号张冠李戴：① L212 将 `SD0008` 用于描述“`PETESTCD = 'EXTREMITIES'`（11 字符）变量长度超限”，但 `SD0008` 实为 `--DECOD` 未在 MedDRA 词典中找到；② L213 将 `SD0002` 用于描述 `PESTRESC` 缺失或空，但 `SD0002` 仅针对 `Req`（Required）变量为空，而 `PESTRESC` 在 IG 3.4 PE 专表中是 `Exp`。
- **依据**：FDA Validator Rules / Pinnacle 21 SDTM 规则定义：SD0008 = Value for --DECOD not found in MedDRA dictionary；SD0002 = NULL value in variable marked as Required。SDTMIG v3.4 PDF p.316 中 `PESTRESC` 的 Core 属性为 `Exp`。
- **修改建议**：删除错误的 `SD0008`、`SD0002` 映射，改为“--TESTCD 长度超限检查点（≤8 字符）”与“Expected 变量 `PESTRESC` 缺失检查点（具体规则号与级别以目标 P21 规则库为准）”。

### `P1-27` P21 规则编号张冠李戴：SD1001/SD1078 描述与 FDA/P21 官方定义不符

- **位置**：[06_发现类域/PP_药代动力学参数.md (L326-L328)](file:///e:/IG3.4_learn/SDTM-IG教学/06_发现类域/PP_药代动力学参数.md#L326-L328)
- **分类**：标准规范偏差 ｜ **来源**：本次新发现（语义审阅-batch_07）
- **问题详情**：10.2 节 P21 核查表中两处规则编号张冠李戴：① L326 写 `SD1001`（`PPSPEC` 为空），但 `SD1001` 实为 `Duplicate SUBJID`；② L328 写 `SD1078`（`VISITNUM` 不在 PP 规范表），但 `SD1078` 实为“Permissible 变量在全部记录中均为空（missing value for all records）”。
- **依据**：FDA Validator Rules / Pinnacle 21 SDTM 规则定义：SD1001 = Duplicate SUBJID；SD1078 = Permissible variable with missing value for all records。
- **修改建议**：移除错配的 `SD1001` 与 `SD1078`，改为“Expected 变量为空检查点”与“非域规范表变量检查点（具体规则号与级别以目标 P21 规则库为准）”。

### `P1-28` P21 规则编号张冠李戴：SD0003/SD1092 描述与 FDA/P21 官方定义不符

- **位置**：[06_发现类域/RE_呼吸系统发现.md (L358-L364)](file:///e:/IG3.4_learn/SDTM-IG教学/06_发现类域/RE_呼吸系统发现.md#L358-L364)
- **分类**：标准规范偏差 ｜ **来源**：本次新发现（语义审阅-batch_07）
- **问题详情**：第 9 节常见错误表中两处 P21 规则编号张冠李戴：① L358 写 `SD0003`（主键重复）；② L364 写 `SD1092`（`RESTAT="NOT DONE"` 但有结果）。二者与 FDA/P21 官方定义均不相符。
- **依据**：FDA Validator Rules / Pinnacle 21 SDTM 规则定义：SD0003 = Invalid ISO 8601 value for variable；SD1092 = --ENDY variable value is not populated。
- **修改建议**：移除错配的 `SD0003` 与 `SD1092`，改为通用检查点描述并注明“具体规则号与级别以目标 P21 规则库为准”。

### `P1-29` P21 规则号张冠李戴：SD0002/SD0003 并非“Exp 变量缺失/空”

- **位置**：[06_发现类域/VS_生命体征.md (L275)](file:///e:/IG3.4_learn/SDTM-IG教学/06_发现类域/VS_生命体征.md#L275)
- **分类**：标准规范偏差 ｜ **来源**：上轮修订残余/回归（语义审阅-batch_08）
- **问题详情**：第 9 节 P21 核查对照表 L275 原文为：“| `SD0002`/`SD0003`（Exp 变量缺失/空） | 漏掉 `VSORRESU`/`VSSTRESC`/`VSSTRESN`/`VSSTRESU`/`VSLOBXFL` | VS 结果五件套与 `VSLOBXFL` 全为 `Exp`，列须存在且按规填值 |”。SD0002 针对 Required（Req）变量空值，SD0003 针对 *DTC 非法 ISO 8601 格式，均不是“Exp 变量缺失/空”。相邻 L276 上轮已按规则库复核修订了 CT2002 并附注说明，但 L275 漏改。
- **依据**：FDA/Pinnacle 21 官方 SDTM 验证规则库：SD0002 = 'NULL value in variable marked as Required'；SD0003 = 'Invalid ISO 8601 value for variable'；Expected 变量在数据集中缺失对应规则通常为 SD0057（'SDTM Expected variable not found'）。
- **修改建议**：将 `SD0002`/`SD0003` 修正为 `SD0057`（SDTM Expected 变量缺失），或改为不绑定易变编号的表述并注明“具体规则号与级别以目标 P21 规则库为准”。若要保留 SD0002/SD0003，应另行对应到 Req 变量空值与 VSDTC 格式错误。

### `P1-30` P21 规则号张冠李戴：SD0067 实为 Invalid ETCD 而非 STAT/结果互斥

- **位置**：[06_发现类域/VS_生命体征.md (L277)](file:///e:/IG3.4_learn/SDTM-IG教学/06_发现类域/VS_生命体征.md#L277)
- **分类**：标准规范偏差 ｜ **来源**：上轮修订残余/回归（语义审阅-batch_08）
- **问题详情**：第 9 节 P21 核查对照表 L277 原文为：“| `SD0067`（`VSSTAT = NOT DONE` 仍有结果） | 未做与结果互斥 | `NOT DONE` 时结果五件套必须全空，且配 `VSREASND` |”。SD0067 实际检查试验元素代码 ETCD 与 TE 域一致性，属于典型规则编号张冠李戴，属于上轮 P21 编号复核时的遗漏。
- **依据**：FDA/Pinnacle 21 官方 SDTM 验证规则库：SD0067 = 'Invalid ETCD'（检查 SE/TA 的 ETCD 是否存在于 TE，除 UNPLAN 外），与 Findings 域 --STAT='NOT DONE' 互斥检查无关。
- **修改建议**：移除误写的 `SD0067`，改为语义描述“（`VSSTAT = NOT DONE` 与结果互斥；具体规则号以目标 P21 规则库为准）”，避免给出错误规则号误导 QC 与 cSDRG 撰写。

### `P1-31` P21 规则 SD1014 张冠李戴为 FADTC 缺失

- **位置**：[07_发现类About/FA_发现类About总论.md (L349)](file:///e:/IG3.4_learn/SDTM-IG教学/07_发现类About/FA_发现类About总论.md#L349)
- **分类**：标准规范偏差 ｜ **来源**：上轮修订残余/回归（语义审阅-batch_09）
- **问题详情**：L349 表格写为：`| SD1014（FADTC 缺失） | 仍按 v3.3 当作 Perm 未导出或留空 | v3.4 中 FADTC 已升为 Exp！必须保留列并尽量填充实际采集日期。 |`。将 `SD1014`（实为 `TAETORD` 与 `TA` 一致性核查）误写为 `FADTC` 缺失规则，属于 P21 规则编号张冠李戴。
- **依据**：经核查 FDA Study Data Validator Rules（CDISC CG0418 / FDAC076），`SD1014` 为“Order of Element within Arm (TAETORD) values should match entries in the Trial Arms (TA) dataset.”，与 `FADTC` 缺失无关；Expected 变量缺失列对应规则为 `SD0057`（CDISC）/ `SD1077`（FDA）。
- **修改建议**：将 `SD1014` 更正为 `SD0057`（SDTM Expected variable not found，或说明具体规则号以目标 P21 引擎规则库为准），避免读者对照 P21 报告排错时被误导。

### `P1-32` SAS 模板硬编码 SRSTRESU='mm' 且非纯数字结果未写入 SRSTRESC

- **位置**：[07_发现类About/SR_皮肤反应.md (L252-L260)](file:///e:/IG3.4_learn/SDTM-IG教学/07_发现类About/SR_皮肤反应.md#L252-L260)
- **分类**：SAS或代码示例缺陷 ｜ **来源**：本次新发现（语义审阅-batch_09）
- **问题详情**：L253-L261 处理 `FLRMDIAM`/`IDRLDIAM` 时存在两处逻辑缺陷：1）L259 无条件硬编码 `srstresu = 'mm';`，但仅对 `CM` 执行了 `* 10` 换算；若 `srorresu` 为其他单位（如 `IN`、`m` 等），数值原样保留却被错误改标为 `mm`；2）当 `srorres` 非纯数字（如 `>20` 或 `<5`）时，L254 `if prxmatch(...)` 不成立且缺少 `else` 分支，导致 `srstresc` 静默留空。
- **依据**：SDTMIG v3.4 §6.4.5 规范表（PDF p.376）规定 `SRSTRESC` 应存储所有标准格式的字符结果，且数值换算须依据真实原始单位执行，不得静默改标单位。
- **修改建议**：补全单位分支：`CM` 乘 10 转 `mm`，`IN` 乘 25.4 转 `mm`，`MM` 保持 `mm`，其他单位保留原 `srorresu` 或输出告警；并在 `if prxmatch(...)` 后补 `else do; srstresc = strip(srorres); call missing(srstresn); end;`。

### `P1-33` CT_LB 的 LBSPEC 样本类型表与配套 CSV 在 4 个官方提交值上直接冲突

- **位置**：[10_受控术语库/CT_LB_实验室检项与单位.md (L156, L286, L291, L297, L300)](file:///e:/IG3.4_learn/SDTM-IG教学/10_受控术语库/CT_LB_实验室检项与单位.md#L156)
- **分类**：CSV与MD不一致 ｜ **来源**：上轮修订残余/回归（语义审阅-batch_10）
- **问题详情**：`CT_LB_实验室检项与单位.md` 第 4 节 `LBSPEC (SPECTYPE C78734)` 表将 `WHOLE BLOOD`（L286）、`CSF`（L291）、`ASCITIC FLUID`（L297）、`SWEAT`（L300）直接列为推荐 Submission Value（共 24 项）；而配套 `LB_CodeLists_IG34.csv` 明确将它们标为同义词并禁止/不建议提交，正式值分别写 `BLOOD`（L60，注“Whole Blood 仅作同义词”）、`CEREBROSPINAL FLUID`（L65，注“勿填同义词 CSF”）、`PERITONEAL FLUID`（L71，注“Ascitic Fluid 仅作同义词”）、`PERSPIRATION`（L74，注“Sweat 仅作同义词”），共 23 行。此外，`CT_LB` L156 及 `LB_CodeLists_IG34.csv` L196（`HBA1C` 行）仍写 `WHOLE BLOOD`，与 CSV 自身 L60 矛盾。
- **依据**：`11_Spec模板库/LB_CodeLists_IG34.csv` L60、L65、L71、L74（及 `IS_CodeLists_IG34.csv`、`PC_PP_CodeLists_IG34.csv` 的 `SPECTYPE C78734`）
- **修改建议**：按锁定 NCI EVS `C78734` 官方 Submission Value 统一 MD 与 CSV：第 4 节将 `CSF`/`ASCITIC FLUID`/`SWEAT` 改为 `CEREBROSPINAL FLUID`/`PERITONEAL FLUID`/`PERSPIRATION`（原词写入备注作同义词提示），将 `WHOLE BLOOD` 并入 `BLOOD` 或注明仅为同义词；同步将 MD L156 与 `LB_CodeLists_IG34.csv` L196 中 `HBA1C` 的典型样本改为 `BLOOD`（备注“全血”）。

### `P1-34` CT_LB 导语摘要（及总索引）的 IS/MB 归属计数未同步更新

- **位置**：[10_受控术语库/CT_LB_实验室检项与单位.md (L29)](file:///e:/IG3.4_learn/SDTM-IG教学/10_受控术语库/CT_LB_实验室检项与单位.md#L29)
- **分类**：修订清单残余 ｜ **来源**：上轮修订残余/回归（语义审阅-batch_10）
- **问题详情**：`CT_LB_实验室检项与单位.md` 导语摘要 L29 仍写“另在下方表格中列出 1 项建议归入 `IS` 的 `RHFAC` 与 9 项建议归入 `MB` 的病毒学/血清学参考，及 6 项血/尿双样本重列展示，合计 131 行”，且 `00_SDTM教程总索引.md` L238 保持同一旧数字。但实际上第 2.5 节表格和配套 `LB_CodeLists_IG34.csv` 已按 §6.3.5.5 将 5 项宿主抗体（`HBSAB`/`HBCAB`/`HBEAB`/`HCVAB`/`HIVAB`）改为归 `IS_免疫原性样本评估`，仅 `HBSAG`/`HBEAG`/`HBVDNA`/`HCVRNA` 共 4 项归 `MB`。实际构成应为：115 项 `LB` + 6 项 `IS`（`RHFAC` + 5 项抗体）+ 4 项 `MB` = 125 项唯一 + 6 项重列 = 131 行。
- **依据**：文档自身第 2.5 节表格（L234–L242）、`11_Spec模板库/LB_CodeLists_IG34.csv`（L249–L259）及 SDTMIG v3.4 §6.3.5.5 Assumptions 2–6（PDF pp.231–232）
- **修改建议**：同步更新 `CT_LB_实验室检项与单位.md` L29 与 `00_SDTM教程总索引.md` L238 为：“115 项唯一 `LB` 检验项目（另含 6 项建议归入 `IS` 的 `RHFAC` 及 5 项宿主抗体、4 项建议归入 `MB` 的抗原/核酸参考，及 6 项血/尿双样本重列展示，合计 131 行）”。

### `P1-35` CT_LB 正文 LBMETHOD、LBTSTCND、LBANMETH 仍用简称，与 CSV 官方值不一致

- **位置**：[10_受控术语库/CT_LB_实验室检项与单位.md (L50, L369, L371)](file:///e:/IG3.4_learn/SDTM-IG教学/10_受控术语库/CT_LB_实验室检项与单位.md#L50)
- **分类**：CSV与MD不一致 ｜ **来源**：上轮修订残余/回归（语义审阅-batch_10）
- **问题详情**：`CT_LB_实验室检项与单位.md` 正文多处仍保留旧简称/非官方值，与已修订为官方 Submission Value 的 `LB_CodeLists_IG34.csv` 不一致：(1) `LBMETHOD`：MD L50 写 `DIPSTICK`，CSV L43 为 `DIPSTICK MEASUREMENT METHOD`（`C178142`）；(2) `LBTSTCND`：MD L369 写 `1D COLD INCUBATION`，CSV L33 为 `1 DAY COLD INCUBATION`（`C199986`）；(3) `LBANMETH`：MD L371 写 `CKD-EPI`、`MDRD`、`COCKCROFT-GAULT`，CSV L38–L40 为 `CKD-EPI CREATININE FORMULA`（`C161338`）、`MDRD 4 VARIABLE FORMULA`（`C161343`）、`COCKCROFT-GAULT FORMULA`（`C161342`）。
- **依据**：`11_Spec模板库/LB_CodeLists_IG34.csv` L33、L38–L40、L43（NCI EVS 官方 Submission Value）
- **修改建议**：将 MD L50、L369、L371 的 Submission Value 全部对齐 `LB_CodeLists_IG34.csv` 的官方完整词（`DIPSTICK MEASUREMENT METHOD`、`1 DAY COLD INCUBATION`、`CKD-EPI CREATININE FORMULA`、`MDRD 4 VARIABLE FORMULA`、`COCKCROFT-GAULT FORMULA`），并注明 `1D COLD INCUBATION` 等仅作简称/例表描述。

### `P1-36` CT_事件类 中 DS UNKNOWN/OTHER 及 PROTMLST 3 项状态与 CSV 冲突

- **位置**：[10_受控术语库/CT_事件类_AE与DS受控术语.md (L176-L177, L185-L187)](file:///e:/IG3.4_learn/SDTM-IG教学/10_受控术语库/CT_事件类_AE与DS受控术语.md#L176-L177)
- **分类**：CSV与MD不一致 ｜ **来源**：上轮修订残余/回归（语义审阅-batch_10）
- **问题详情**：`CT_事件类_AE与DS受控术语.md` 第 3.2 节（`NCOMPLT`）和第 3.3 节（`PROTMLST`）漏同步配套 CSV 的官方状态核验结论：MD L177 将 `UNKNOWN` 误标为 `—（CT 既有项）`，而 `AE_DS_CodeLists_IG34.csv` L62 明确注明“非 `C66727` 官方预置项，使用属申办方扩展值（Define-XML 须标 `ExtendedValue=Yes`）”；MD L176 对 `OTHER` 未提示版本差异（CSV L61 注 2024-09-27 命中、2026-09-25 未命中）；MD L185–L187 对 `ENROLLED`/`SCREENED`/`ASSIGNED` 仅写“可扩展项”，未同步 CSV L65–L67“非 `C114118` 官方内置项，建议优先核对 `ENTERED INTO TRIAL`/`ELIGIBILITY CRITERIA MET`”提示。
- **依据**：`11_Spec模板库/AE_DS_CodeLists_IG34.csv` L61–L62、L65–L67
- **修改建议**：将 `AE_DS_CodeLists_IG34.csv` L61–L62、L65–L67 的核验备注同步至 MD L176–L177 和 L185–L187，撤除 `UNKNOWN` 的“CT 既有项”错误标注并补充 `ExtendedValue=Yes` 要求。

### `P1-37` CT_通用 的 UNIT 推荐表混入 mg/mL、msec、sec 并混淆 UNIT 与 PKUNIT

- **位置**：[10_受控术语库/CT_通用_基础受控术语.md (L313, L319, L322, L323)](file:///e:/IG3.4_learn/SDTM-IG教学/10_受控术语库/CT_通用_基础受控术语.md#L313)
- **分类**：跨文档矛盾 ｜ **来源**：上轮修订残余/回归（语义审阅-batch_10）
- **问题详情**：`CT_通用_基础受控术语.md` 作为全库共享参考，在 `UNIT (C71620)` 表中仍将多个非标准同义词列为常见 Submission Value：L319 列出 `mg/mL`（同库多篇明确 `UNIT C71620` 中 `mg/mL` 仅作同义词，须提交 `g/L`）；L322 列出 `msec`、L323 列出 `sec`（同库多篇明确标准值为 `ms`、`s`）；L313 未区分 `UNIT` 与 `PKUNIT`（`C85494`），泛写 `ug/mL vs mcg/mL vs µg/mL`（而在 `UNIT` 中 `ug/mL` 仅同义词须用 `mg/L`，`PKUNIT` 才用 `ug/mL`），极易误导跨文档查表者触发 CT 报错。
- **依据**：`CT_LB_实验室检项与单位.md` L45/L379/L386、`CT_干预类_给药途径频次剂型.md` L213、`CT_VS_EG_PE_体征心电体格.md` L266 及 `LB`/`EX_CM`/`VS_EG_PE`/`IS`/`PC_PP_CodeLists_IG34.csv`
- **修改建议**：从 L319、L322、L323 的 `UNIT` 推荐列表中剔除或改标同义词 `mg/mL`、`msec`、`sec`（改为 `g/L`、`ms`、`s`），并在 L313/L319 增加 `UNIT (C71620)` 与 `PKUNIT (C85494)` 的等价单位首选值相反提示（如 `UNIT` 用 `g/L`、`mg/L`、`ug/L`、`ng/L`；`PKUNIT` 用 `ug/mL`、`ng/mL`、`pg/mL`）。

### `P1-38` CT_通用 含不存在变量 AGEDU 且误将 DM.AGEU 归入 UNIT (C71620)

- **位置**：[10_受控术语库/CT_通用_基础受控术语.md (L60, L307)](file:///e:/IG3.4_learn/SDTM-IG教学/10_受控术语库/CT_通用_基础受控术语.md#L60)
- **分类**：跨文档矛盾 ｜ **来源**：本次新发现（语义审阅-batch_10）
- **问题详情**：`CT_通用_基础受控术语.md` L60 总览表将 `UNIT (C71620)` 的典型绑定变量写作 `--ORRESU, --STRESU, --DOSU, AGEDU/AGEU 等`（其中 `AGEDU` 并非 SDTMIG v3.4 标准变量名）；且 L60 与 L307 均将 `DM.AGEU` 列入 `UNIT (C71620)` 适用场景，与同文档 L327 警告“不要与通用 `UNIT (C71620)` 混挂”自相矛盾。
- **依据**：文档自身 L327（`DM.AGEU` 绑定 `AGEU C66781`，非 `UNIT C71620`）及 SDTMIG v3.4 DM 规范表
- **修改建议**：删除 L60 中不存在的变量名 `AGEDU`；将 `DM.AGEU` 从 L60 和 L307 的 `UNIT (C71620)` 绑定变量列表中移出（或仅以“勿混挂，请用 `AGEU C66781`”括号提示）。

### `P1-39` VS_EG_PE CSV 第 135–152 行 PETESTCD 使用非法 Extensible='Yes*'

- **位置**：[11_Spec模板库/VS_EG_PE_CodeLists_IG34.csv (L135-L152)](file:///e:/IG3.4_learn/SDTM-IG教学/11_Spec模板库/VS_EG_PE_CodeLists_IG34.csv#L135-L152)
- **分类**：受控术语与编码 ｜ **来源**：本次新发现（语义审阅-batch_10）
- **问题详情**：`VS_EG_PE_CodeLists_IG34.csv` L135–L152（`PETESTCD` 全部 18 行）在 `Extensible` 列填入了非标准值 `Yes*`，`Codelist Code` 列填 `(Sponsor)`；联动 `CT_VS_EG_PE_体征心电体格.md` L64 总览表也写了 `Yes*`。在 Define-XML 及自动化 Spec 导入脚本中，`Extensible` 为布尔枚举（`Yes`/`No`）或无官方表时填 `N/A`，带星号 `Yes*` 会导致解析失败或元数据校验异常（星号 `*` 在 SDTMIG 规范表中表示“术语待定/申办方自定义”，并非可扩展属性取值）。
- **依据**：Define-XML v2.1 Codelist `@Extensible` 布尔规范及 `11_Spec模板库/` 其余 9 份 CSV 统一格式（仅此 18 行为 `Yes*`）
- **修改建议**：将 `VS_EG_PE_CodeLists_IG34.csv` L135–L152 的 `Extensible` 列改为 `N/A` 或 `Yes`（去掉星号），将“IG 规范表标 `*`，无单一强制官方 Codelist，属申办方自定义受控术语”移入 `Variable Constraint / Notes` 列；同步修正 `CT_VS_EG_PE_体征心电体格.md` L64 总览表的 `Extensible` 列。

### `P1-40` VS_EG_PE CSV 的 EGTESTCD 备注仍写 msec/sec，与自身 UNIT 表矛盾

- **位置**：[11_Spec模板库/VS_EG_PE_CodeLists_IG34.csv (L55-L60, L63)](file:///e:/IG3.4_learn/SDTM-IG教学/11_Spec模板库/VS_EG_PE_CodeLists_IG34.csv#L55-L60)
- **分类**：修订清单残余 ｜ **来源**：上轮修订残余/回归（语义审阅-batch_10）
- **问题详情**：`VS_EG_PE_CodeLists_IG34.csv` L55–L58、L63（`PRAG`/`QRSAG`/`QTAG`/`RRAG`/`JTAG`）备注仍写 `常用 msec（sec×1000）` / `常用 msec`，L59–L60（`QTCBAG`/`QTCFAG`）备注仍写 `RR 单位 sec`；但同一文件 L107–L108 及 `CT_VS_EG_PE_体征心电体格.md` L266 明确指出 `UNIT (C71620)` 标准提交值为 `ms` 和 `s`（`msec` 与 `sec` 仅为同义词），导致同文件自相矛盾。
- **依据**：同一 CSV 文件 L107–L108（`UNIT C71620`）及 `CT_VS_EG_PE_体征心电体格.md` L266
- **修改建议**：将 `VS_EG_PE_CodeLists_IG34.csv` L55–L60、L63 备注中的 `msec`、`sec` 统一修改为标准 Submission Value `ms`、`s`（如“常用 ms（s×1000）”、“RR 单位 s”）。

## 5. P2 级问题（一般：计划修复）（共 73 项）

以下问题涉及跨文档规则号口径、SAS 边界防护、CSV 追加区物理行 `Order` 倒置、行数声明偏差及示例勘误说明完整性。

### `P2-01` 总索引对 LB_CodeLists_IG34.csv 的 IS/MB 条目归属与计数不准确

- **位置**：[00_SDTM教程总索引.md (L281)](file:///e:/IG3.4_learn/SDTM-IG教学/00_SDTM教程总索引.md#L281)
- **分类**：CSV与MD不一致 ｜ **来源**：本次新发现（语义审阅-batch_01）
- **问题详情**：总索引 L281 描述 `LB_CodeLists_IG34.csv` 为：`**265 条**：115 项 LBTESTCD/LBTEST（含 1 项 IS / 9 项 MB 归属参考）`。但实际 CSV 中 115 条是纯 `LBTESTCD / LBTEST`，另外还有 10 条独立参考行（`ISTESTCD / ISTEST` 1 条、`MBTESTCD / MBTEST` 2 条、`ISTESTCD/MBTESTCD (参考)` 5 条、`MBTESTCD / MBTEST (参考)` 2 条），并非“含在 115 项内”，也不是“1 项 IS / 9 项 MB”。
- **依据**：实查 11_Spec模板库/LB_CodeLists_IG34.csv（共 265 数据行）Codelist Name 统计：LBTESTCD / LBTEST = 115，ISTESTCD / ISTEST = 1，MBTESTCD / MBTEST = 2，ISTESTCD/MBTESTCD (参考) = 5，MBTESTCD / MBTEST (参考) = 2。
- **修改建议**：修改为与真实 CSV 完全一致的描述，例如：`**265 条**：115 项 LBTESTCD/LBTEST，另含 1 项 ISTESTCD、2 项 MBTESTCD、5 项 IS/MB 共归参考与 2 项 MB 参考（共 10 条参考行），以及 UNIT/SPECTYPE/METHOD/SPECCOND/NRIND 与 v3.4 新变量 CT`。

### `P2-02` 虚构 IG 记法 (PROCEDUR)* 且与 07 篇 §4.3.1 口径不一致

- **位置**：[01_基础/02_IG_Model_CT_DefineXML的关系.md (L89-L99)](file:///e:/IG3.4_learn/SDTM-IG教学/01_基础/02_IG_Model_CT_DefineXML的关系.md#L89-L99)
- **分类**：跨文档矛盾 ｜ **来源**：本次新发现（语义审阅-batch_01）
- **问题详情**：第 3.1 节 L89-L99 列举 `Controlled Terms, Codelist or Format` 列“全部 7 种记法”，其中第 5 行 L97 写为 `圆括号名 + *：如 (PROCEDUR)*`。经全文核查 SDTMIG v3.4 并不存在 `(PROCEDUR)*` 或任何“括号加星号”的官方写法（PR.PRDECOD 在 p.125 仅写 `(PROCEDUR)`，备选外部词典在 CDISC Notes 中文字说明）。同时“7 种写法”与 `07_受控术语与编码.md` L78 严格按 IG §4.3.1 归纳的“4 类写法（外加 ISO 8601 格式标记）”口径不一致。
- **依据**：全文检索 SDTMIG v3.4（_ig34_pages_tmp.json，461 页）正则 `\\([A-Z0-9_ ]+\\)\\*` 命中 0 次；PR.PRDECOD（PDF p.125）Controlled Terms 列仅写 `(PROCEDUR)` 无星号；IG Section 4.3.1（PDF p.36）规定 4 类写法外加 ISO 8601。
- **修改建议**：删除不存在的 `(PROCEDUR)*` 行，改为说明“部分绑定 `(PROCEDUR)` 等码表的变量，会在 `CDISC Notes` 中注明也可改用外部词典”，并与 `07_受控术语与编码.md` §2.1（IG §4.3.1 的 4+1 类写法）保持一致口径。

### `P2-03` %iso_dtc 临时变量未声明长度且 %calc_iso_dur 未兼容小数秒/时区

- **位置**：[01_基础/06_日期时间与ISO8601.md (L589-L595, L643-L644)](file:///e:/IG3.4_learn/SDTM-IG教学/01_基础/06_日期时间与ISO8601.md#L589-L595)
- **分类**：SAS或代码示例缺陷 ｜ **来源**：本次新发现（语义审阅-batch_01）
- **问题详情**：（1）`%iso_dtc` 宏在 L589-L592 赋值给 `_d_yy`、`_d_mm`、`_d_dd`，但这三个临时变量未在 L498-L500 的 `length` 语句中声明长度，SAS 中 `ifc()` 默认生成 `$200` 变量，存在多余内存开销且缺乏显式长度控制；（2）当 `keep_mid_hyphen=N` 且日期不全但有时间时，L594-L595 会静默丢弃时间部分而无日志提示；（3）`%calc_iso_dur` 宏（L643-L644）的正则仅匹配 `YYYY-MM-DDThh:mm[:ss]`，若输入带小数秒（`.123`）或时区（`Z`/`+08:00`）的合法 ISO 8601 字符串会静默留空。
- **依据**：SAS 语言规范：DATA 步中未预先声明 `length` 的字符变量由 `ifc()` 首次赋值时默认长度为 $200；SDTMIG v3.4 §4.4.1（PDF p.38）ISO 8601 允许小数秒与时区。
- **修改建议**：在 `%iso_dtc` 的 `length` 语句中补充 `_d_yy $4 _d_mm $2 _d_dd $2`，并在 `keep_mid_hyphen=N` 丢弃时间时输出 NOTE 提示；在 `%calc_iso_dur` 中扩展说明或兼容小数秒/时区（或明确标注仅适用于不带小数秒与时区的本地时间）。

### `P2-04` 自测题 4 答案残余“统一设为 99”且缺失唯一性前提

- **位置**：[01_基础/06_日期时间与ISO8601.md (L721)](file:///e:/IG3.4_learn/SDTM-IG教学/01_基础/06_日期时间与ISO8601.md#L721)
- **分类**：修订清单残余 ｜ **来源**：上轮修订残余/回归（语义审阅-batch_01）
- **问题详情**：自测题 4 答案仍笼统写道：`VISITNUM 可设为 3.1（跨域一致且保持时间排序，也可按项目规则统一设为 99）`。该表述未附带“单次未计划访视或可区分记录”的前提，与正文 L292 修订后的警告存在张力，易导致初学者给多次未计划访视全部赋 `99`。
- **依据**：同文档第 5.2 节 L292 明确提示：“同一受试者若存在两次需分开的计划外访视，不得无条件共用 99（每个 VISITNUM 在 SV 中只能有一条记录）”。
- **修改建议**：补全前提条件，改为：`...（仅在确保不会与该受试者其他需分开的未计划访视冲突时，才可按项目规则使用如 99 的编号；若有多次须分开，应赋不同唯一值如 99.1/99.2）`。

### `P2-05` CO 关联层级表中复制粘贴残余“SUPP--”字样

- **位置**：[01_基础/08_关系结构总览_SUPP_RELREC_POOLDEF.md (L216)](file:///e:/IG3.4_learn/SDTM-IG教学/01_基础/08_关系结构总览_SUPP_RELREC_POOLDEF.md#L216)
- **分类**：修订清单残余 ｜ **来源**：上轮修订残余/回归（语义审阅-batch_01）
- **问题详情**：第 5 节 `CO`（Comments）三种关联层级表中，第 2 行“关联受试者某整个域”的 `RDOMAIN` 列写为：`父域 2 字符缩写（拆分域的 SUPP-- 仍必须填 2 字符域代码，如 QS、FA，见 IG 4.1.7 Rule 7）`。这里讨论的是 `CO` 而非 `SUPP--`，明显是从 L176 附近复制粘贴过来的残余文本，容易误导读者。
- **依据**：SDTMIG v3.4 Section 8.5（PDF p.434-435）与 Section 4.1.7 Rule 7（p.24）；上文第 4.1 节 SUPP-- 表粘贴残留。
- **修改建议**：将括号内说明修正为针对 `CO` 的表述，例如：`父域 2 字符缩写（如 AE、QS、FA；若关联拆分域，CO.RDOMAIN 仍填 2 字符父域代码，详见 IG 4.1.7 与 CO 假设）`。

### `P2-06` 同文内 P21 规则 DD0030 的含义前后不一致

- **位置**：[01_基础/09_DefineXML与Pinnacle21.md (L429, L471)](file:///e:/IG3.4_learn/SDTM-IG教学/01_基础/09_DefineXML与Pinnacle21.md#L429)
- **分类**：跨文档矛盾 ｜ **来源**：本次新发现（语义审阅-batch_01）
- **问题详情**：第 3.7 节对照表 L429 将 `DD0030` 对应到 `数据集名/文件名（ItemGroupDef/@Name & def:leaf/@xlink:href）/ 文件找不到`；而同文档第 4.2 节 L471 则将 `DD0030` 定义为 `Define-XML consistency / element occurrence mismatch（如 ItemRef 指向不存在的 ItemOID、重复 OrderNumber、缺失必需属性）`。同一规则编号在同一篇文档中出现两套不一致的含义映射。
- **依据**：同文档内部一致性核查（L429 vs L471）及 Pinnacle 21 Define-XML 校验规则（DD0030 属 Define 内部结构/出现次数/一致性校验）。
- **修改建议**：核对并锁定本项目 P21 规则库版本后，统一 L429 与 L471 中 `DD0030` 的描述（L429 建议改为“文件缺失/Define 交叉引用错误”并提示按目标引擎实际规则号核查，避免与 L471 冲突）。

### `P2-07` CO 拆分模板 max_n 与硬编码数组不一致且未实际清理制表符

- **位置**：[02_特殊用途域/CO_评论.md (L272-L280)](file:///e:/IG3.4_learn/SDTM-IG教学/02_特殊用途域/CO_评论.md#L272-L280)
- **分类**：SAS或代码示例缺陷 ｜ **来源**：本次新发现（语义审阅-batch_02）
- **问题详情**：① L272 定义 `%let max_n = 3;`，但 L276-L277 的 `length` 与 `array cvals{&max_n.} $200 coval coval1 coval2;` 写死了 3 个变量名，若用户按注释提示调大 `max_n` 会直接导致数组元素个数不匹配报错；② L279 注释称“清理首尾空白与非法换行/制表符”，但 L280 `translate(strip(raw_comment), '  ', '0D0A'x)` 仅替换了回车和换行（CR/LF），未替换水平制表符 `'09'x`。
- **依据**：SAS 宏变量与数组长度一致性、字符串清理逻辑一致性
- **修改建议**：在注释中明确调整 `max_n` 时须同步增补 `length`/`array`/`label` 中的 `coval3..n` 变量列表（或用 `%eval(&max_n.-1)` 动态生成 `coval1-coval...`）；并将 L280 改为 `translate(strip(raw_comment), '   ', '0D0A09'x)` 以真正清理制表符。

### `P2-08` DM 正文未同步 DM_CodeLists_IG34.csv 关于 UNDIFFERENTIATED/INTERSEX 的版本提示

- **位置**：[02_特殊用途域/DM_人口学.md (L198)](file:///e:/IG3.4_learn/SDTM-IG教学/02_特殊用途域/DM_人口学.md#L198)
- **分类**：CSV与MD不一致 ｜ **来源**：本次新发现（语义审阅-batch_02）
- **问题详情**：`DM_CodeLists_IG34.csv` L15 已明确提醒 `SEX` 码表 `C66731` 中“`UNDIFFERENTIATED` 在新版 NCI EVS CT 已将 C45908 更新为 `INTERSEX`，建库按项目锁定 CT 版本为准”，但 `DM_人口学.md` L198 仅写“罕见，注意全大写完整拼写”，未同步提示该 CT 版本演进差异。
- **依据**：跨文件一致性核对：`11_Spec模板库/DM_CodeLists_IG34.csv` L15
- **修改建议**：在 `DM_人口学.md` L198 避坑说明中同步补充：`IG 3.4 出版期 CT 为 UNDIFFERENTIATED；新版 NCI EVS CT 已将 C45908 更新为 INTERSEX，正式建库以项目锁定 CT 版本为准`。

### `P2-09` DM Example 1 Row 3（01003）年龄印 68 未勘误（实际周岁为 67）

- **位置**：[02_特殊用途域/DM_人口学.md (L277-L280, L378, L385)](file:///e:/IG3.4_learn/SDTM-IG教学/02_特殊用途域/DM_人口学.md#L277-L280)
- **分类**：示例数据与逻辑错误 ｜ **来源**：本次新发现（语义审阅-batch_02）
- **问题详情**：DM Example 1 Row 3（`ABC12301003`）：`BRTHDTC = 1938-01-19`、`RFSTDTC = 2006-01-16`，距 68 岁生日仍差 3 天，精确周岁应为 **`67`**，但表格印为 **`68`**（源自 IG 3.4 PDF p.68 原文算术误差）。文档在 L277–L280 的勘误框及 L385 解读中均未标注此误差，与 L563 使用 `intck('year', _brthdt, _rfstdt, 'c')` 精确计算周岁的教学规则冲突。
- **依据**：Python 周岁精确验算及 SDTMIG v3.4 PDF p.68（原文确印 `68`，系 IG 原文算术错误）
- **修改建议**：在 L378 的 `68` 旁加注角标并在 L277–L280（同步更新标题条数）与 L385 说明：IG 3.4 PDF p.68 原文印为 `68`，但按 `BRTHDTC=1938-01-19` 与 `RFSTDTC=2006-01-16` 精确周岁公式计算应为 `67`。

### `P2-10` DM 导语与标题仍称“7 个官方 CT 全量值”（DOMAIN 仅为子集且 RACE 含 IG 特殊词）

- **位置**：[02_特殊用途域/DM_人口学.md (L34, L36, L174, L185)](file:///e:/IG3.4_learn/SDTM-IG教学/02_特殊用途域/DM_人口学.md#L34)
- **分类**：修订清单残余 ｜ **来源**：上轮修订残余/回归（语义审阅-batch_02）
- **问题详情**：导语（L34、L36）、章节标题（L174）和表头（L185）仍宣称收录“**7 个官方 CDISC CT 代码表全量值**”/“**全量 Submission Value**”，但实际上：① `DOMAIN`（`C66734`）仅列了 `DM` 1 项子集；② `RACE`（`C74457`，Non-extensible）中将非官方正式成员的 `MULTIPLE`、`OTHER` 混入同一列（CSV L23–L24 也专门标为 `C74457 (IG Special)`），容易误导使用者直接将“全量值”导入 Define-XML。
- **依据**：SDTMIG v3.4 §5.2 绑定的 CDISC CT 实际覆盖范围与 `DM_CodeLists_IG34.csv`（L2–L24）对照
- **修改建议**：将“7 个官方 CDISC CT 代码表全量值”改为“7 个关联代码表参考值（其中 `DOMAIN` 仅列 `DM` 子集，`RACE` 含 IG 特殊占位词 `MULTIPLE`/`OTHER`，正式导入须核对项目锁定 NCI EVS CT 版本）”。

### `P2-11` SE 无缝隙回写代码中日期变量长度仅 $20 存在截断风险

- **位置**：[02_特殊用途域/SE_受试者元素.md (L326)](file:///e:/IG3.4_learn/SDTM-IG教学/02_特殊用途域/SE_受试者元素.md#L326)
- **分类**：SAS或代码示例缺陷 ｜ **来源**：本次新发现（语义审阅-batch_02）
- **问题详情**：`se_linked` 数据步声明 `length _next_sestdtc seendtc_chk $20;`，但含时区的 ISO 8601 时间戳（如 `2024-03-01T10:30:00+08:00`，25 字符）超过 20 字节会被静默截断，破坏无缝隙相等性（`prev.SEENDTC = next.SESTDTC`），且与同目录 `SE_Variables_IG34.csv` 建议长度 `40` 不一致。
- **依据**：SDTMIG v3.4 ISO 8601 datetime（含秒/小数秒/时区最长可超 20 字符）与 `SE_Variables_IG34.csv`（建议长度 40）
- **修改建议**：将 `length _next_sestdtc seendtc_chk $20;` 改为 `$40`（并确保上游 `sestdtc`/`seendtc` 长度足够容纳带时区 ISO 8601 字符串）。

### `P2-12` SM 勘误框标题计数与正文/自测题 8 未同步第 5 条 SMSTDY 算术勘误

- **位置**：[02_特殊用途域/SM_受试者疾病里程碑.md (L212-L221, L422)](file:///e:/IG3.4_learn/SDTM-IG教学/02_特殊用途域/SM_受试者疾病里程碑.md#L212-L221)
- **分类**：修订清单残余 ｜ **来源**：上轮修订残余/回归（语义审阅-batch_02）
- **问题详情**：① L216 勘误框标题仍写“**4 处**排版笔误勘误”，实际下方已列 `1`–`5` 共 **5 条**；② L212–L213 正文解读仍按“完整日期故算出 `SMSTDY = 25、50`”“算出负数研究日 `SMSTDY = -1046`”叙述，未就地提示原文算术错误；③ L221 第 5 条称“Row 3（`2013-09-24`）应为 `50`（若按另一基准日推算则与 Row 2 存在偏差）”，表述易误解——按 `RFSTDTC=2013-08-06` 验算 Row 3 恰好等于 `50`，无算术错误；④ L422 自测题 8 答案仅列了前 4 处，遗漏第 5 条 `SMSTDY` 算术误差。
- **依据**：文档内部前后一致性与 Python 日期精确验算（以 `RFSTDTC=2013-08-06` 算：`2013-09-01` 为 Day 27、`2013-09-24` 为 Day 50、`2010-05-15` 为 Day -1179）
- **修改建议**：将 L216 标题改为“5 处排版笔误与算术勘误”；在 L212–L213 及 L192/L194 加 `*` 注明“原文印 `25`/`-1046`，按 `RFSTDTC=2013-08-06` 应为 `27`/`-1179`”；L221 明确 Row 3（`50`）验算正确；并在 L422 自测题 8 答案补入第 5 点。

### `P2-13` SM 派生模板 smstdtc/smendtc 长度仅 $20 存在截断风险

- **位置**：[02_特殊用途域/SM_受试者疾病里程碑.md (L242)](file:///e:/IG3.4_learn/SDTM-IG教学/02_特殊用途域/SM_受试者疾病里程碑.md#L242)
- **分类**：SAS或代码示例缺陷 ｜ **来源**：本次新发现（语义审阅-batch_02）
- **问题详情**：`sm_raw` 数据步声明 `smstdtc smendtc $20;`，若父域 `MH`/`CE` 的日期时间含秒、小数秒或时区偏移（超 20 字符）会被静默截断，且与 `SM_Variables_IG34.csv` 中 `SMSTDTC`/`SMENDTC` 建议长度 `40` 不一致。
- **依据**：SDTMIG v3.4 ISO 8601 datetime 与 `SM_Variables_IG34.csv`（`SMSTDTC`/`SMENDTC` 建议长度 40）
- **修改建议**：将 `smstdtc smendtc $20` 改为 `smstdtc smendtc $40`，避免截断合法的完整 ISO 8601 datetime 或 interval。

### `P2-14` SV 勘误框标题写“3 处”实列 4 条且正文/自测题仍未加注 Day 26 实为 Day 27

- **位置**：[02_特殊用途域/SV_受试者访视.md (L187, L206, L223, L274, L458)](file:///e:/IG3.4_learn/SDTM-IG教学/02_特殊用途域/SV_受试者访视.md#L187)
- **分类**：修订清单残余 ｜ **来源**：上轮修订残余/回归（语义审阅-batch_02）
- **问题详情**：L187–L191 勘误框第 4 条已正确指出 Subject 101 在 `2020-03-16` 的研究日应为 Day `27`（原文印 `26`），但 L206、L223、L274 与自测题 2（L458）的正文仍直接写“Day `26` 退出”且未就地加注原文算术误差；同时 L187 勘误框标题仍写“**3 处**笔误勘误”，实际下方已列 `1`–`4` 共 **4 条**。
- **依据**：本文 L187–L191 勘误第 4 条及 Python 日期精确验算（Subject 101 `RFSTDTC=2020-02-19`，2020 闰年 2 月有 29 天，故 `2020-03-16` 为 Day 27）
- **修改建议**：将 L187 标题改为“4 处笔误与算术勘误”；在 L206、L223、L274、L458 提及 `Day 26` 处加注“（原文印 26，按闰年 2020 实际为 Day 27）”。

### `P2-15` SV 筛选期排除知情前记录用 substr(1,10) 比较会误伤部分日期

- **位置**：[02_特殊用途域/SV_受试者访视.md (L305)](file:///e:/IG3.4_learn/SDTM-IG教学/02_特殊用途域/SV_受试者访视.md#L305)
- **分类**：SAS或代码示例缺陷 ｜ **来源**：上轮修订残余/回归（语义审阅-batch_02）
- **问题详情**：筛选期排除知情同意前历史检查使用 `substr(a.evdt,1,10) < substr(b.rficdtc,1,10)`。当 `a.evdt` 为部分日期（如 `"2024-03"`）而 `b.rficdtc` 为完整日期（如 `"2024-03-01"`）时，字符串字典序比较 `"2024-03" < "2024-03-01"` 为真，会错误排除同年同月无法判定是否早于知情的筛选评估记录。
- **依据**：SDTMIG v3.4 §5.5 Assumption 13 与 ISO 8601 部分日期字典序比较陷阱
- **修改建议**：在比较前要求 `a.evdt` 与 `b.rficdtc` 至少具备完整 `YYYY-MM-DD`（或使用正则校验/按共同前缀精度比较），避免部分日期因长度更短在字典序下被误判为“早于知情同意日”。

### `P2-16` TM 勘误框标题写“3 处”但实列 4 条且表格未对 25/-1046 加注星号

- **位置**：[03_试验设计域/TM_试验疾病里程碑.md (L185-L187, L205-L209)](file:///e:/IG3.4_learn/SDTM-IG教学/03_试验设计域/TM_试验疾病里程碑.md#L185-L187)
- **分类**：修订清单残余 ｜ **来源**：上轮修订残余/回归（语义审阅-batch_02）
- **问题详情**：L205 勘误框标题仍写“**3 处**微小笔误（\*标注）”，但下方实际列了 `1`–`4` 共 **4 条**；且表格 L185（`25`）与 L187（`-1046`）未加 `*` 号标记提示勘误（仅 `T08:48*`、`14:30*`、`2*` 加了 `*`）；L209 亦未顺带注明 Row 3（`50`）验算正确。
- **依据**：文档内部前后一致性与 Python 日期精确验算（同 `SM_受试者疾病里程碑.md`：`2013-09-01` 为 27，`2013-09-24` 为 50，`2010-05-15` 为 -1179）
- **修改建议**：将 L205 标题改为“4 处微小笔误与算术勘误（\*标注）”；在 L185 的 `25` 与 L187 的 `-1046` 后补充 `\*` 标注，并在 L209 明确 Row 3（`2013-09-24`）按 `RFSTDTC=2013-08-06` 计算恰好为 `50`。

### `P2-17` TS 长文本拆分数组容量（800）小于注释假设（1000）且无截断告警

- **位置**：[03_试验设计域/TS_试验汇总.md (L232-L270)](file:///e:/IG3.4_learn/SDTM-IG教学/03_试验设计域/TS_试验汇总.md#L232-L270)
- **分类**：SAS或代码示例缺陷 ｜ **来源**：本次新发现（语义审阅-batch_02）
- **问题详情**：L232 注释写 `/* 假设原始 _raw_val 最长 1000 字符 */`，但 L234 仅定义了 4 个 200 字符列：`array vals[4] $200 TSVAL TSVAL1 TSVAL2 TSVAL3;`（总容量 800 字符），且 `do` 循环结束后未检查 `_rem` 是否仍非空并打印告警（对比 `CO_评论.md` L293 已有告警）。若输入为 801–1000 字符，末尾文本会被静默丢弃。
- **依据**：SAS 数组边界与 SDTMIG v3.4 §4.5.3.2 / §7.4.2 Assumption 4（`TSVAL` 超 200 字符不得截断丢字）
- **修改建议**：将数组扩展为 5 列（`TSVAL TSVAL1-TSVAL4`，容量 1000 字符）并在循环后补充 `if not missing(_rem) then put "WAR" "NING: TSVAL 超出列容量被截断 TSPARMCD=" TSPARMCD;`（同步补 `label TSVAL4 = "Parameter Value"`）。

### `P2-18` AG SAS 代码 ISO 8601 $20 截断风险，且 RFCSTDTC/RFCENDTC 直接字符 min/max 未防精度与时区差异

- **位置**：[04_干预类域/AG_操作剂.md (L320、L333-L345、L365-L366)](file:///e:/IG3.4_learn/SDTM-IG教学/04_干预类域/AG_操作剂.md#L320)
- **分类**：SAS或代码示例缺陷 ｜ **来源**：上轮修订残余/回归（语义审阅-batch_03）
- **问题详情**：`AG_操作剂.md` L320 声明 `AGSTDTC AGENDTC $20`，L365-L366 指定 `length=20`，无法容纳 L333/L339 正则允许的带毫秒/时区 ISO 8601 字符串（最长 29+ 字符，会造成截断）；同时 L365-L366 在 `proc sql` 中直接对字符列使用 `min(AGSTDTC)` 与 `max(coalescec(AGENDTC, AGSTDTC))`，在混用部分日期（如 `"2024-03"` vs `"2024-03-15"`）或不同时区偏移时，字典序极值可能得出错误结果。
- **依据**：修订清单 C03（ISO 8601 日期精度、时区与有效字符串检查）及 DM Assumption 10c（`DM.RFCSTDTC`/`RFCENDTC` 极值派生）。
- **修改建议**：将 `AGSTDTC`/`AGENDTC`/`RFCSTDTC`/`RFCENDTC` 长度放宽至 `$40`；在计算 `DM.RFCSTDTC`/`RFCENDTC` 前补充校验说明：若存在混合精度或不同时区，应先归一化到统一时区（如 UTC）或过滤/人工复核部分日期，避免直接用字符字典序取极值。

### `P2-19` CMDECOD 拆分代码上游先截断至 $1000、strip 丢失分号后空格且 _idx>=100 超 8 位 QNAM

- **位置**：[04_干预类域/CM_合并用药.md (L321、L332、L374、L378、L390-L391、L404-L405、L410)](file:///e:/IG3.4_learn/SDTM-IG教学/04_干预类域/CM_合并用药.md#L321)
- **分类**：SAS或代码示例缺陷 ｜ **来源**：上轮修订残余/回归（语义审阅-batch_03）
- **问题详情**：`CM_合并用药.md` L321 在 `cm_prep` 步先声明了 `CMDECOD $1000`，而下游 L378 却声明 `_rem $4000` 并注释“兼容任意长度，无损还原”——超过 1000 字节的 `CMDECOD` 在第一步已被截断；同时 L390-L391 与 L404-L405 拆分后执行 `strip(substr(_rem, _p2 + 1))`，若 WHODrug 复方字符串分号后带空格（如 `"A; B"`），直接拼接还原会丢失分号后空格；L410 `cats('CMDECO', _idx)` 在 `_idx >= 100` 时会生成 9 字符 `QNAM`（超 SAS V5 8 字节上限）；另 L332 `if not missing(CMDOSE) then call missing(CMDOSTXT);` 会静默丢弃 `CMDOSTXT` 冲突源值而不输出日志警告。
- **依据**：修订清单 C04（“长文本拆分可无损还原：检查缓冲截断、字节边界、QNAM 唯一及合法性”），以及 SAS V5 变量名/QNAM 最大 8 字符限制与 CM Assumption 2d。
- **修改建议**：将 L321 `cm_prep` 的 `CMDECOD` 长度与 L378 `_rem` 保持一致（或直接从原始宽表读入并检查是否超缓冲）；按实际无损还原口径保留分号后空格（或明确注明还原规则与去除首尾空白的范围）；对 `_idx >= 100` 加边界防护（如报错/使用 `CMDEC100` 等 8 位规则）；在 L332 清空 `CMDOSTXT` 前先检查并输出日志警告以便发 Query。

### `P2-20` 同批教程对剂量互斥与日期倒挂检查混用多套冲突 P21 规则号（SD1014/SD1120/SD0085 及 SD0003/SD0090）

- **位置**：[04_干预类域/CM_合并用药.md (L463-L464（对照 AG L419、EC L337/L339/L341、EX L299/L301、ML L388/L391、PR L384/L385、SU L346/L347）)](file:///e:/IG3.4_learn/SDTM-IG教学/04_干预类域/CM_合并用药.md#L463-L464)
- **分类**：跨文档矛盾 ｜ **来源**：上轮修订残余/回归（语义审阅-batch_03）
- **问题详情**：本批次 7 篇教程对两项通用干预校验规则使用了多套互相矛盾的 P21 编号：① “`--DOSE` 与 `--DOSTXT` 同时有值”在 `CM` L463 标为 `SD1014`，在 `ML` L391、`PR` L385、`SU` L346 标为 `SD1120`，在 `EC` L339、`EX` L299 标为 `SD0085`（且 `EC` L337 把 `ECDOSE = 0` 也标为 `SD0085`）；② “`--ENDTC` 早于 `--STDTC`”在 `AG` L419、`CM` L464、`ML` L388、`PR` L384、`SU` L347 标为 `SD0003`，但在 `EC` L341 与 `EX` L301 却标为 `SD0090`（且项目内 `05_事件类域`/`06_发现类域` 又将 `SD0003` 用于 `Req` 缺失或键重复）。
- **依据**：跨文档一致性核查及修订清单 C02（验证器规则号需与目标规则库核实对齐）。
- **修改建议**：统一全系列 7 篇干预域教程的校验表：依据项目锁定的 P21 官方规则库重新核对编号，或按 C02 修订原则统一改为“检查点描述 +（具体规则号以目标 P21 规则库为准）”，消除同一规则在同批教程内指向冲突的现象。

### `P2-21` EC SAS 模板将 length 语句置于 set 之后，存在字符变量静默截断风险

- **位置**：[04_干预类域/EC_按收集方式记录的暴露.md (L287-L290)](file:///e:/IG3.4_learn/SDTM-IG教学/04_干预类域/EC_按收集方式记录的暴露.md#L287-L290)
- **分类**：SAS或代码示例缺陷 ｜ **来源**：本次新发现（语义审阅-batch_03）
- **问题详情**：`EC_按收集方式记录的暴露.md` L287 为 `set raw.exp_log;`，L288-L290 才编写 `length` 语句。若 `raw.exp_log` 中已存在同名但长度较短的字符变量（例如 `ecmood`、`ecreasoc`、`ecstdtc`、`ecendtc`），`length` 语句不会生效并会导致静默截断。此外 `ecstdtc`/`ecendtc` 声明为 `$20`，如后续接入带时区/毫秒时间戳亦会截断。
- **依据**：SAS DATA Step 编译规范（`LENGTH` 语句须置于 `SET` 语句之前，否则同名字符变量沿用输入表既有长度并产生截断风险）。
- **修改建议**：将 `length` 语句移到 `set raw.exp_log;` 之前（如存在同名变量长度更小则先做 `rename` 再重新赋宽长度），并视需要放宽 `ecstdtc`/`ecendtc` 至 `$40`。

### `P2-22` EX 的 EC→EX SAS 示例 length 后置、含未定义占位变量且区间分组忽略缺失结束日与时间

- **位置**：[04_干预类域/EX_暴露.md (L235-L249、L268-L270)](file:///e:/IG3.4_learn/SDTM-IG教学/04_干预类域/EX_暴露.md#L235-L249)
- **分类**：SAS或代码示例缺陷 ｜ **来源**：本次新发现（语义审阅-batch_03）
- **问题详情**：`EX_暴露.md` SAS 示例存在多处可执行性与逻辑缺陷：① `length` 语句（L238）写在 `set sdtm.ec;`（L235）之后，若上游存在同名字符变量会触发长度已设定警告/截断；② `_calc_dose`（L240）、`_true_trt`（L245）、`_is_point_dose`（L248）未定义且无占位初始化，直接运行会产生未初始化提示和缺失值；③ `exdosfrq`（L244）、`exstdtc`（L246）、`exendtc`（L249）未在 `length` 中显式声明；④ L268-L270 区间分组仅比较日期差 `(_sdt - _prev_end > 1)`，忽略同日不同给药时段/时间重叠，且前一行 `exendtc` 缺失（持续输注未知结束）时 `missing(_prev_end)` 会将后续记录强制拆成新组。
- **依据**：SAS DATA Step 编译与运行规则（`length` 顺序、变量初始化）以及恒定剂量区间连续性/重叠判定逻辑。
- **修改建议**：将 `length` 语句移到 `set` 语句之前并补齐 `exdosfrq`/`exstdtc`/`exendtc`（日期时间建议 `$40`）；明确标注伪代码或补全 `left join` 衍生逻辑；在区间分组前说明/处理缺失 `exendtc`（如持续输注未结束不得盲目拆组或需单独核查）以及同日多次给药的时间粒度。

### `P2-23` SU SAS 模板 CURRENT 分支未清空 SUENDTC，NOT DONE 分支遗漏清理多项相关字段

- **位置**：[04_干预类域/SU_物质使用.md (L257-L272)](file:///e:/IG3.4_learn/SDTM-IG教学/04_干预类域/SU_物质使用.md#L257-L272)
- **分类**：SAS或代码示例缺陷 ｜ **来源**：本次新发现（语义审阅-batch_03）
- **问题详情**：`SU_物质使用.md` SAS 模板中：① `L272` 在 `raw_smk_status = 'NOT DONE'` 分支仅清空了 `SUOCCUR, SUDOSE, SUDOSU, SUDOSFRQ, SUSTDTC, SUENDTC`，漏清 `SUSTTPT, SUSTRTPT, SUENTPT, SUENRTPT, SUDOSTXT, SUDOSFRM, SUDOSTOT, SUROUTE, SUDUR`；② `L257-L262` 在 `raw_smk_status = 'CURRENT'` 分支未清空可能残余的 `SUENDTC`（可能导致同时出现绝对结束日期与 `SUENRTPT='ONGOING'` 的冲突）。
- **依据**：本文档 §6.1（四态矩阵）与 §10.1（高频错误表：“当前吸烟 `SUENDTC` 为空，已知绝对结束日期时不填 `SUENRTPT`/`SUENTPT`”）。
- **修改建议**：在 `CURRENT` 分支补充 `call missing(SUENDTC);`；在 `NOT DONE` 分支补充清空 `SUSTTPT, SUSTRTPT, SUENTPT, SUENRTPT, SUDOSTXT, SUDOSFRM, SUDOSTOT, SUROUTE, SUDUR` 等相关消费量与时间变量。

### `P2-24` AE 复述 Example 5 Row 1 时未提示 AESER=N 与 AEUNANT=Y 的原文冲突

- **位置**：[05_事件类域/AE_不良事件.md (L310)](file:///e:/IG3.4_learn/SDTM-IG教学/05_事件类域/AE_不良事件.md#L310)
- **分类**：标准规范偏差 ｜ **来源**：本次新发现（语义审阅-batch_04）
- **问题详情**：本文 L176 与 L275 均明确强调 `AEUNANT`“仅限 SAE 且存收集值”，但 L310 复述 IG 3.4 Example 5 Row 1 时直接写出 `AESER=N ... AEUNANT=Y`，未加注这是 IG 3.4 原文示例与自身 CDISC Notes 的已知冲突（同时同行 `AERLPRC=N`、`AERLPRT=Y` 亦与 p.136 的关系程度词表描述及同行 `AERLDEV=NOT RELATED` 风格不一致），易误导读者允许非 SAE 填 `AEUNANT='Y'`。
- **依据**：SDTMIG v3.4 §6.2.1 AEUNANT CDISC Notes（p.136：“This variable applies only to serious AEs and should hold collected data”）与 Example 5 Row 1（p.142）
- **修改建议**：在 L310 或 L283 勘误框中补充说明：IG 3.4 Example 5 Row 1 原文在 `AESER=N` 时填入 `AEUNANT=Y`，与其 p.136 Notes（“This variable applies only to serious AEs”）存在不一致；且 `AERLPRC=N`/`AERLPRT=Y` 采用了是/否标记而非关系程度词，实际项目写 Spec 须与监管要求及所选词表一致。

### `P2-25` AE SAE 自检代码使用 index 子串匹配且缺少 AESER='N' 反向校验

- **位置**：[05_事件类域/AE_不良事件.md (L347-L349)](file:///e:/IG3.4_learn/SDTM-IG教学/05_事件类域/AE_不良事件.md#L347-L349)
- **分类**：SAS或代码示例缺陷 ｜ **来源**：本次新发现（语义审阅-batch_04）
- **问题详情**：1. `index(catx('|', aesdth, aeslife, aeshosp, aesdisab, aescong, aesmie, aescan, aesod, aesintv), 'Y') = 0` 使用子串匹配，若任一分项存在异常字符（如 `'YES'`/`'Y?'`）会被误判为存在有效 `'Y'`。
2. 代码仅实现了 `AESER='Y'` 时无分项为 `'Y'` 的单向检查，遗漏了 L404 中同时要求的反向逻辑冲突检查（`AESER='N'` 或空，却存在任一 `AES*='Y'`）。
- **依据**：SDTMIG v3.4 §6.2.1 Assumption 7a（p.139）；本文 L404 核查规则
- **修改建议**：改为精确成员判断并补充反向检查：`if aeser = 'Y' and 'Y' not in (aesdth, aeslife, aeshosp, aesdisab, aescong, aesmie, aescan, aesod, aesintv) then put "ERR" "OR: ...";` 以及 `if aeser ne 'Y' and 'Y' in (aesdth, aeslife, aeshosp, aesdisab, aescong, aesmie, aescan, aesod, aesintv) then put "ERR" "OR: [SAE检查] AESER ne Y 但存在分项为 Y: " usubjid= aeseq=;`。

### `P2-26` AE L402 称“仅可扩展表 DEACNDEV 允许扩展”，漏掉 LOC/EPOCH 与本文 L209 矛盾

- **位置**：[05_事件类域/AE_不良事件.md (L402)](file:///e:/IG3.4_learn/SDTM-IG教学/05_事件类域/AE_不良事件.md#L402)
- **分类**：受控术语与编码 ｜ **来源**：上轮修订残余/回归（语义审阅-batch_04）
- **问题详情**：L402 写“仅可扩展表 `DEACNDEV` 允许合理扩展并在 Define 标注”，漏掉了 `AE` 域绑定的另外两个可扩展官方代码表 `LOC`（`C74456`）与 `EPOCH`（`C99079`）（及 `DOMAIN` `C66734`），与本文 L209（`EPOCH / LOC` 为 `Yes / Yes`）前后矛盾。
- **依据**：SDTMIG v3.4 §6.2.1 CT（LOC `C74456`、EPOCH `C99079`、DEACNDEV `C111110` 均为 Extensible=Yes）；本文 L209 与 `CT_事件类_AE与DS受控术语.md` L45–L46
- **修改建议**：将 L402 改为“可扩展表（`DEACNDEV`、`LOC`、`EPOCH`）确需新增术语时须在 Define-XML 中标注 `ExtendedValue="Yes"` 并在 cSDRG 说明；不可扩展封闭表（`AESEV`、`OUT`、`ACN`、`NY`、`STENRF`）严禁自造值”。

### `P2-27` CE SAS 示例静默清空 CEOCCUR 与 CESTAT 互斥冲突字段且无日志告警

- **位置**：[05_事件类域/CE_临床事件.md (L315-L318)](file:///e:/IG3.4_learn/SDTM-IG教学/05_事件类域/CE_临床事件.md#L315-L318)
- **分类**：SAS或代码示例缺陷 ｜ **来源**：本次新发现（语义审阅-batch_04）
- **问题详情**：当上游数据同时出现 `cepresp='Y'`、`ceoccur='N'` 且误填 `cestat='NOT DONE'`（或 `cereasnd` 非空）时，L316 `if ceoccur = 'N' then call missing(..., cestat, cereasnd);` 会静默清空冲突字段而不发任何告警，掩盖真实录入/映射错误。同理，L317 亦静默清空 `ceoccur`。
- **依据**：SDTMIG v3.4 §6.2.3 Assumption 2（p.150）与数据质控原则（不得静默掩盖矛盾）
- **修改建议**：在清空字段之前先检测冲突并写入诊断日志，例如：`if not missing(ceoccur) and not missing(cestat) then put "ERR" "OR: [CE逻辑冲突] CEOCCUR 与 CESTAT 同时非空: " usubjid= ceseq=;`；并保留已发生的有效日期与严重程度核查而非直接吞错。

### `P2-28` DS L307 针对可扩展的 DSDECOD 码表并列标注 CT2001（不可扩展）

- **位置**：[05_事件类域/DS_处置.md (L307)](file:///e:/IG3.4_learn/SDTM-IG教学/05_事件类域/DS_处置.md#L307)
- **分类**：受控术语与编码 ｜ **来源**：上轮修订残余/回归（语义审阅-batch_04）
- **问题详情**：L307 规则列写“`CT2001`（不可扩展）/ `CT2002`（可扩展）术语不匹配”，但“常见触发原因”列仅写了 `DSDECOD`（其绑定的 `NCOMPLT` `C66727`、`PROTMLST` `C114118`、`OTHEVENT` `C150811` 在本文 L146–L148 中全部为 `Extensible = Yes`），未区分不可扩展的 `DSCAT`（`C74558`，`Extensible = No`）与可扩展的 `DSDECOD` 三个代码表，容易导致误套 `CT2001`/`CT2002`。
- **依据**：SDTMIG v3.4 §6.2.4 CT 及 `CT_事件类_AE与DS受控术语.md` L48–L51；本文 L144–L148
- **修改建议**：拆分说明：`DSCAT`（`C74558`）为不可扩展封闭表（对应 `CT2001` 方向）；`DSDECOD` 所绑定的 `NCOMPLT`/`PROTMLST`/`OTHEVENT` 均为可扩展表（对应 `CT2002` 方向），错配 codelist 或拼写过时仍须修正。

### `P2-29` DV SUPPDV 示例使用了非法 QORIG='External' 且多域 Origin 未区分 v2.1 Type/Source

- **位置**：[05_事件类域/DV_方案偏离.md (L167)](file:///e:/IG3.4_learn/SDTM-IG教学/05_事件类域/DV_方案偏离.md#L167)
- **分类**：修订清单残余 ｜ **来源**：上轮修订残余/回归（语义审阅-batch_04）
- **问题详情**：`DV_方案偏离.md` L167 的 `SUPPDV` 表将 `DVSRCDTC` / `DVDSCDTC` 的 `QORIG` 写为 `External`——`External` 既不是 Define-XML v2.0 也不是 Define-XML v2.1 的合法 `Origin/@Type` 值（合法 Type 为 `Collected`/`Derived`/`Assigned`/`Protocol`/`Predecessor`/`Not Available`，且 Define-XML v2.1 中 `Not Available` 不在此组合中）。同时，batch_04 的 `BE`/`CE`/`DV`/`HO`/`MH` 3.2 节与对应 CSV 的 `Origin` 列仍大量混写 `CRF / Vendor`、`CRF / External`、`Derived / Protocol` 等简写，未提示在 Define-XML v2.1 中须拆分为合法的 `Type` 与 `Source`（如 `Vendor` 属 `Source` 而非 `Type`）。
- **依据**：ques/SDTMIG_v3.4_最终修订清单.md C01（Define-XML 2.1 Origin Type/Source 合法组合）与 B07（QORIG 与 Origin Type 对齐）
- **修改建议**：将 `DV_方案偏离.md` L167 的 `QORIG = External` 改为 `Collected`（或配合说明“外部监查系统收集，Define-XML v2.1 写 `Type="Collected" Source="Vendor"` 或 `Sponsor`”），并在相关 3.2 节表注中补充 C01 的 Define-XML v2.1 `Type`/`Source` 拆分提示。

### `P2-30` DV SAS 示例漏替换制表符 '09'x 且排序引用了未创建的 dv_pre

- **位置**：[05_事件类域/DV_方案偏离.md (L258-L295)](file:///e:/IG3.4_learn/SDTM-IG教学/05_事件类域/DV_方案偏离.md#L258-L295)
- **分类**：SAS或代码示例缺陷 ｜ **来源**：本次新发现（语义审阅-batch_04）
- **问题详情**：1. L258 注释明确写“无换行/制表符”，但 L264 `tranwrd(tranwrd(dvterm_raw, '0D'x, ' '), '0A'x, ' ')` 仅替换了回车与换行，漏掉了制表符 `'09'x`；
2. L259 生成数据集 `dv_raw`，而 L287 `proc sort data=dv_pre;` 引用了代码片段中从未创建的 `dv_pre`（L271–L284 的研究日计算也未包在 `data dv_pre; ... run;` 中），示例无法直接连贯执行。
- **依据**：SAS 代码可执行性与注释一致性
- **修改建议**：在 L264 增加 `tranwrd(..., '09'x, ' ')`（或 `prxchange('s/[\r\n\t]+/ /', -1, dvterm_raw)`），并将研究日逻辑明确包裹在 `data dv_pre; set dv_raw; ... run;` 中，使整段模板前后衔接可运行。

### `P2-31` DV L344 针对可扩展的 EPOCH（C99079）并列标注 CT2001（不可扩展）

- **位置**：[05_事件类域/DV_方案偏离.md (L344)](file:///e:/IG3.4_learn/SDTM-IG教学/05_事件类域/DV_方案偏离.md#L344)
- **分类**：受控术语与编码 ｜ **来源**：上轮修订残余/回归（语义审阅-batch_04）
- **问题详情**：L344 规则限定对象为 `EPOCH`（“须对齐 `C99079` 与 `TA.EPOCH`”），但前面却并列写了“`CT2001`（不可扩展）/ `CT2002`（可扩展）术语检查”。`EPOCH`（`C99079`）属于可扩展码表（`Extensible = Yes`），不应标为 `CT2001`（不可扩展）。
- **依据**：SDTMIG v3.4 §6.2.7、`CT_通用_基础受控术语.md` / `CT_事件类_AE与DS受控术语.md`（EPOCH `C99079` Extensible=Yes）
- **修改建议**：去掉 `CT2001（不可扩展）/`，明确改为针对可扩展码表的 `CT2002` 方向检查（或写明“可扩展码表 `EPOCH` `C99079` 术语检查，具体规则号与级别以目标 P21 规则库为准；同时须与 `TA.EPOCH` 一致”）。

### `P2-32` HO SAS 示例未显式声明 length 存在字符截断风险且未校验 raw_days

- **位置**：[05_事件类域/HO_医疗接触.md (L296-L307)](file:///e:/IG3.4_learn/SDTM-IG教学/05_事件类域/HO_医疗接触.md#L296-L307)
- **分类**：SAS或代码示例缺陷 ｜ **来源**：上轮修订残余/回归（语义审阅-batch_04）
- **问题详情**：1. `ho_pre` 未在首次赋值前显式声明 `length hoenrtpt $20 hoentpt $40 hodur $20;`，因此首次由字面量 `'ONGOING'`（默认 `$7`）和 `'END OF STUDY'`（默认 `$12`）决定变量长度；后续若新增 `hoenrtpt='COINCIDENT'`（10 字符）或更长 `hoentpt`，将被静默截断（属 C06 同类遗漏）。
2. `hodur = cats('P', raw_days, 'D');` 未校验 `raw_days` 是否为纯正整数（如含 `"6 days"`、小数、负数或非法文本时将生成非法 ISO 8601 duration）。
- **依据**：ques/SDTMIG_v3.4_最终修订清单.md C06（防止示例首次赋值截断字符）；ISO 8601 duration 格式规范
- **修改建议**：在 `set raw.hosp;` 前补齐 `length hoenrtpt $20 hoentpt $40 hodur $20;`（若上游未定义则一并声明 `hoterm`/`hocat`），并对 `raw_days` 做正整数校验（如 `prxmatch('/^\d+$/', strip(raw_days))`）后再用 `cats('P', strip(raw_days), 'D')` 生成 `hodur`。

### `P2-33` MH SAS 示例将所有非 Y/N 值无条件转为 NOT DONE（违背 A05）

- **位置**：[05_事件类域/MH_病史.md (L329-L338)](file:///e:/IG3.4_learn/SDTM-IG教学/05_事件类域/MH_病史.md#L329-L338)
- **分类**：SAS或代码示例缺陷 ｜ **来源**：上轮修订残余/回归（语义审阅-batch_04）
- **问题详情**：L329–L338 对 `mhpresp='Y'` 的所有记录，只要 `mhoccur_raw` 不属于 `('Y','N')`，就一律无条件赋为 `mhstat = 'NOT DONE'`。若上游出现待传空值或拼写变体（如 `'YES'`/`'NO'`/`'U'`），会被错误转化为 `NOT DONE`，违背 A05 原则。
- **依据**：ques/SDTMIG_v3.4_最终修订清单.md A05（没有明确未做证据时，不因结果为空自动建 NOT DONE 行）
- **修改建议**：先确认存在明确的“未问/未答”证据（如原始状态标记 `_not_asked_fl='Y'` 或 `mhoccur_raw` 确为预设的未答码）才赋 `mhstat='NOT DONE'`；对其他未知/拼写异常值输出 `WARNING` 供核查，避免静默改为 `NOT DONE`。

### `P2-34` MH SAS 示例仅凭 ongoing_at_start='Y' 直接派生 MHENRF='DURING/AFTER'

- **位置**：[05_事件类域/MH_病史.md (L341-L344)](file:///e:/IG3.4_learn/SDTM-IG教学/05_事件类域/MH_病史.md#L341-L344)
- **分类**：SAS或代码示例缺陷 ｜ **来源**：本次新发现（语义审阅-batch_04）
- **问题详情**：L341–L344 仅凭 `missing(mhendtc)` 且 `ongoing_at_start = 'Y'` 就直接派生 `mhenrf = 'DURING/AFTER'`。但 `DURING/AFTER` 的语义是“跨研究参考期结束点（可能在期内结束，也可能期后仍持续）”；仅知“研究开始时持续”并不能排除研究结束前已痊愈（`DURING`）的可能，或与实际收集的参考点（应走 `MHENRTPT='ONGOING'` + `MHENTPT`）混淆。
- **依据**：SDTMIG v3.4 §4.4.7（p.43，`--ENRF` 相对于研究参考期 `RFSTDTC`–`RFENDTC` 区间）
- **修改建议**：在代码注释及逻辑中区分两种来源：若 CRF 仅问“研究开始时是否持续”（点时间），应使用 `MHENRTPT = 'ONGOING'` + `MHENTPT = <参考点>`；仅当已确认在研究参考期内未记录结束日期且相对于 `RFSTDTC`–`RFENDTC` 区间判定时，才填 `mhenrf = 'DURING/AFTER'`（并核实 `ongoing_at_end` 等证据）。

### `P2-35` Sub 后缀 SAS 校验与本文 Ex5-R3 及 IG 例外场景冲突

- **位置**：[06_发现类域/CP_细胞表型发现.md (L396-L398)](file:///e:/IG3.4_learn/SDTM-IG教学/06_发现类域/CP_细胞表型发现.md#L396-L398)
- **分类**：SAS或代码示例缺陷 ｜ **来源**：本次新发现（语义审阅-batch_05）
- **问题详情**：L396–L398 校验逻辑为：`if (not missing(cpsbmrks) or not missing(cpcelsta) or not missing(cpcsmrks)) and not prxmatch('/\bSub\b/', cptest) then put "WARNING: [CP Assump 5] ..."`. 但本文档自身 L347 的 `Ex5-R3`（`CD95X` / `CD95 Expression`，含 `CPCELSTA=APOPTOTIC`、`CPCSMRKS=CD95+`）以及 IG 官方 Example 5 Row 8（同上）和 Example 4 Row 7（`STIMDX` / `Stimulation Index`，含 `CPCELSTA=ACTIVATED`、`CPCSMRKS=pCCR5+`）均无 `Sub` 后缀。同时 L249（Assumption 5）和 L519（自测题 4）均绝对表述为“必须加 `Sub` 后缀”，未解释单标志物表达与刺激指数等官方示例例外，运行此 SAS 校验会对官方示例误报 WARNING。
- **依据**：SDTMIG v3.4 Section 6.3.5.3 PDF p.205 (Assumption 5 & 6b)、p.214 (Example 4 Row 7: `STIMDX`/`Stimulation Index`) 及 p.215 (Example 5 Row 3/8: `CD95X`/`CD95 Expression`)；以及本文档 L347 原文摘录。
- **修改建议**：在 L249、L347 表注与 L519 补充说明官方 Example 4 Row 7（`Stimulation Index`）和 Example 5 Row 3/8（`CD95 Expression`）未加 `Sub` 的情况（建议按项目 CT 与 Assumption 6b/5 核实口径）；SAS 校验代码中增加对 `Expression` / `Stimulation Index` 等非细胞群名用例的白名单排除或提示级别说明，并将 `\bSub\b` 收紧为检查 `Sub` 位置避免漏判或误判。

### `P2-36` P21 规则 SD0063 适用范围误扩写为含变量顺序

- **位置**：[06_发现类域/CV_心血管系统发现.md (L331)](file:///e:/IG3.4_learn/SDTM-IG教学/06_发现类域/CV_心血管系统发现.md#L331)
- **分类**：修订清单残余 ｜ **来源**：上轮修订残余/回归（语义审阅-batch_05）
- **问题详情**：原文写为：`| `SD0063`（Label / 顺序不符） | 沿用通用表 Label（如把 `CVDTC` 写成 `Date/Time of Collection` 或把 `CVLNKGRP` 写成 `Link Group ID`） | ...`。将 `SD0063` 扩大描述为“Label / 顺序不符”不够准确。
- **依据**：FDA Validator Rules / Pinnacle 21 官方规则库：SD0063 检查的是 Variable Label mismatch（与 SDTMIG 标准标签不符），不检查变量顺序（且新版 P21/IG3.3+ 规则行为亦有调整）。
- **修改建议**：修正为“`SD0063`（Label 不符，具体规则号与级别以目标 P21 规则库为准）”，若需同时提醒变量顺序，单独标注为元数据顺序检查点。

### `P2-37` cSDRG 模板 Natural Key 漏掉 CVTPTREF/CVTPTNUM 与前文矛盾

- **位置**：[06_发现类域/CV_心血管系统发现.md (L336)](file:///e:/IG3.4_learn/SDTM-IG教学/06_发现类域/CV_心血管系统发现.md#L336)
- **分类**：跨文档矛盾 ｜ **来源**：本次新发现（语义审阅-batch_05）
- **问题详情**：本文档 L87 将典型 Natural Key 写为 `STUDYID, USUBJID, VISITNUM, CVTESTCD, CVLOC, CVLAT, CVMETHOD, CVTPTREF, CVTPTNUM`，但 L336 的 cSDRG 常用说明模板写为：`the natural key for CV is defined as STUDYID, USUBJID, VISITNUM, CVTESTCD, CVLOC, CVLAT, CVMETHOD`，漏掉了官方 Primary Keys 中包含的 `CVTPTREF, CVTPTNUM`。若同一访视含多个计划时点，该模板声明的自然键无法保证唯一。
- **依据**：SDTMIG v3.4 Section 3.2.1（PDF p.18）：CV 官方 Keys 为 `STUDYID, USUBJID, VISITNUM, CVTESTCD, CVTPTREF, CVTPTNUM`；及本文档 L86–L87。
- **修改建议**：将 L336 模板补全为与 L87 一致的 `STUDYID, USUBJID, VISITNUM, CVTESTCD, CVLOC, CVLAT, CVMETHOD, CVTPTREF, CVTPTNUM`（并可备注仅在无多时点数据时可精简）。

### `P2-38` Example 2 表格跳过 Row 3 且未作省略说明

- **位置**：[06_发现类域/EG_心电图检查.md (L198-L203)](file:///e:/IG3.4_learn/SDTM-IG教学/06_发现类域/EG_心电图检查.md#L198-L203)
- **分类**：示例数据与逻辑错误 ｜ **来源**：本次新发现（语义审阅-batch_05）
- **问题详情**：L198–L203 的 Example 2 表格仅列出了 Row 1、Row 2、Row 4、Row 5，跳过了原文 Row 3（`EGSEQ=3, INTP, ABNORMAL, PRINCIPAL INVESTIGATOR, DAY 10, 2003-12-07T09:02`），且既无 `...` 省略行也无表注说明“省略 Row 3”，易令读者误以为原表缺行或编号跳号。
- **依据**：SDTMIG v3.4 Section 6.3.3 Example 2（PDF p.190）完整包含 Rows 1–5 共 5 行数据。
- **修改建议**：补齐 Row 3 原文记录，或在表中插入 `…` 并在表注中注明“为节省篇幅省略 Row 3（DAY 10，2003-12-07T09:02，ABNORMAL）”。

### `P2-39` P21 表残留不适用的 CT2001（6 张码表均为可扩展）

- **位置**：[06_发现类域/GF_基因组学发现.md (L427)](file:///e:/IG3.4_learn/SDTM-IG教学/06_发现类域/GF_基因组学发现.md#L427)
- **分类**：修订清单残余 ｜ **来源**：上轮修订残余/回归（语义审阅-batch_05）
- **问题详情**：L427 写为：`| `CT2001`（不可扩展）/ `CT2002`（可扩展）术语检查（`GFTESTCD`/`GFTSDTL`/`INHERTGF`/`SYMTYPGF`/`GENSMP`/`GFANMET`；具体规则号与级别以目标 P21 规则库为准） | ...`。所列 6 张码表均为可扩展（`CT2002`），挂入 `CT2001`（不可扩展）属上轮修订时漏删残余（同批 BS/CP/CV/EG 已正确仅保留 `CT2002`）。
- **依据**：本文档第 4 节（L192–L198）将 `GFTESTCD (C181178)`、`GFTSDTL (C181180)`、`INHERTGF (C181177)`、`SYMTYPGF (C181176)`、`GENSMP (C111114)`、`GFANMET (C181181)` 全部标为 `Yes`（可扩展）；NCI EVS 亦确认 `C181178`/`C181180` 为 Extensible。
- **修改建议**：删除不适用的 `CT2001（不可扩展）/ `，统一改为 `CT2002（可扩展码表术语检查：...）`（或单独说明仅当误填 `GFSTAT (ND)`/`GFBLFL (NY)` 等不可扩展表时才涉及 `CT2001`）。

### `P2-40` 关于 `IETEST` 超 200 字符引用 §4.5.3.2 的表述前后矛盾

- **位置**：[06_发现类域/IE_未满足入排标准.md (L122, L143)](file:///e:/IG3.4_learn/SDTM-IG教学/06_发现类域/IE_未满足入排标准.md#L122)
- **分类**：标准规范偏差 ｜ **来源**：本次新发现（语义审阅-batch_06）
- **问题详情**：L122（Assumption 3）写“见 **§4.5.3.1**，不要按 §4.5.3.2 拆分到 `SUPPIE`！”，而 L143（第 6.2 节）却写“而是遵循 **§4.5.3.2 汇总表特例**：在 `IETEST` 存放有意义的摘要文本（≤200 字符）”。两处对 §4.5.3.2 的指向表述前后矛盾，且易让读者误以为 §4.5.3.2 要求把 `IETEST` 拆入 `SUPPIE`。
- **依据**：SDTMIG v3.4 PDF p.55（§4.5.3.1）正文规定了 `IETEST` 200 字符例外与元数据说明；PDF p.56（§4.5.3.2）是一张多列汇总表，其 `TI.IETEST and IE.IETEST` 列同样明确写“put meaningful text in IETEST and describe the full text in the study metadata”（仅第 1 列通用观察类限定词才拆进 `SUPP--`）。
- **修改建议**：统一表述为：“不要按一般观察类限定词规则拆分到 `SUPPIE`；应遵循 §4.5.3.1 正文及 §4.5.3.2 汇总表中 `TI.IETEST and IE.IETEST` 列的特例，在 `IETEST` 存放 ≤200 字符的有意义摘要并将全文放入研究元数据。”

### `P2-41` SAS 模板 `ISTSTOPO $20` 与 `ISDTC`/`ISENDTC $20` 存在截断风险且与正文/CSV 冲突

- **位置**：[06_发现类域/IS_免疫原性样本评估.md (L312, L318, L325)](file:///e:/IG3.4_learn/SDTM-IG教学/06_发现类域/IS_免疫原性样本评估.md#L312)
- **分类**：SAS或代码示例缺陷 ｜ **来源**：上轮修订残余/回归（语义审阅-batch_06）
- **问题详情**：SAS 核心模板 L318 硬编码 `ISTSTOPO $20`，L325 硬编码 `ISDTC $20 ISENDTC $20`，L312 注释仍写“ISTSTOPO 封闭取值仅 SCREEN / CONFIRM / QUANTIFY”。若按项目锁定 CT 启用 `OVERALL SUBJECT STATUS`（22 字符），将被静默截断为 `"OVERALL SUBJECT STAT"`；带时区偏移的 ISO 8601 时间戳（如 25 字符）或区间（>20 字符）也会被 `ISDTC $20`/`ISENDTC $20` 截断。
- **依据**：本文 L125/L189/L463 已说明 2024-09-27 与 2026-09-25 参考 CT 快照中 `TSTOPOBJ (C181170)` 另含 22 字符的 `OVERALL SUBJECT STATUS`（“若启用须长度 ≥22”）；IS_Variables_IG34.csv 也建议 `ISTSTOPO` 长度 30、`ISDTC`/`ISENDTC` 长度 40。
- **修改建议**：对齐 IS_Variables_IG34.csv 将 SAS 模板 `length` 调整为 `ISTSTOPO $30`、`ISDTC $40 ISENDTC $40`；并在 L312 注释同步注明“IG 3.4 原列三值，若项目锁定 CT 含第 4 项 OVERALL SUBJECT STATUS 须确认适用性及长度 ≥22”。

### `P2-42` 宣称 IS_CodeLists_IG34.csv 有“76 行”，实际仅 74 行数据

- **位置**：[06_发现类域/IS_免疫原性样本评估.md (L44, L183)](file:///e:/IG3.4_learn/SDTM-IG教学/06_发现类域/IS_免疫原性样本评估.md#L44)
- **分类**：CSV与MD不一致 ｜ **来源**：上轮修订残余/回归（语义审阅-batch_06）
- **问题详情**：L44 摘要写“[IS_CodeLists_IG34.csv]（76 行常用官方 CT 与规范值，UTF-8 with BOM）”，L183 写“完整 76 行可直接复制进 Define-XML / Excel Spec 的代码表”，实际该 CSV 仅包含 74 行数据。
- **依据**：实测 SDTM-IG教学/11_Spec模板库/IS_CodeLists_IG34.csv 共 75 行（含 1 行表头 + 74 行数据），而非 76 行。
- **修改建议**：将 L44 与 L183 的“76 行”修正为实际数据行数“74 行”（若确有 2 行应补录，则先补齐 CSV 并复核行数一致）。

### `P2-43` 参考范围换算误用 `factor` 而非 `_eff_factor`，同单位记录漏转 `lbstnrlo`/`lbstnrhi`

- **位置**：[06_发现类域/LB_实验室检查.md (L375-L378)](file:///e:/IG3.4_learn/SDTM-IG教学/06_发现类域/LB_实验室检查.md#L375-L378)
- **分类**：SAS或代码示例缺陷 ｜ **来源**：本次新发现（语义审阅-batch_06）
- **问题详情**：L375–L378 写作：`if not missing(input(lbornrlo, ?? best32.)) and not missing(factor) then lbstnrlo = input(lbornrlo, best32.) * factor;`（`lbstnrhi` 同）。当原单位与标准单位相同且映射表未填 `factor`（`_eff_factor = 1`）时，主结果 `lbstresn` 正常转换了，但参考范围 `lbstnrlo`/`lbstnrhi` 会被跳过留空，连带导致后续 `LBNRIND` 无法判定。
- **依据**：本段 SAS 代码前文（L396–L401）已专门定义 `_eff_factor` 处理“同单位或 `std_unit` 为空且 `factor` 缺失时默认取 1”的情形；参考范围换算逻辑必须与结果换算口径一致。
- **修改建议**：将条件中的 `factor` 统一替换为 `_eff_factor`，并在赋值 `input()` 中保留 `??` 防护修饰符（或直接复用临时解析变量）。

### `P2-44` 仍残留“131 项 / 24 种样本 + 35 种单位”旧数字，与 CT_LB 及 CSV 不一致

- **位置**：[06_发现类域/LB_实验室检查.md (L40-L41, L182, L554)](file:///e:/IG3.4_learn/SDTM-IG教学/06_发现类域/LB_实验室检查.md#L40-L41)
- **分类**：跨文档矛盾 ｜ **来源**：上轮修订残余/回归（语义审阅-batch_06）
- **问题详情**：导语与正文多处仍保留旧数字：L40、L41、L554 仍写“131 项高频检验项目 / 131 项检验项目”，L182 仍写“131 项高频检验项目 + 24 种样本 + 35 种单位换算”。上轮修订更新了 CT_LB 导语与 LB_CodeLists_IG34.csv，但漏改了 LB 主文档的 4 处引用数字。
- **依据**：实测 SDTM-IG教学/10_受控术语库/CT_LB_实验室检项与单位.md L30 已改为“115 项唯一 LB 实验室检验项目”；实测 11_Spec模板库/LB_CodeLists_IG34.csv 总数据行 265 行，其中 LBTESTCD/LBTEST = 115 项、SPECTYPE = 23 种、UNIT = 32 种。
- **修改建议**：同步将 L40、L41、L182、L554 中的“131 项”更新为“115 项唯一 LB 检验项目（另有 1 项参考归 IS 等）”或核实后与 CT_LB_实验室检项与单位.md 及 LB_CodeLists_IG34.csv（LBTESTCD/LBTEST 115、SPECTYPE 23、UNIT 32）完全一致；如保留“24 种样本/35 种单位”请核对 CT_LB 正文第 4/8 节真实行数并保持两文件与 CSV 同步。

### `P2-45` H-Score 汇总 SQL 仅校验 4 行存在而未校验 `mistresn` 非缺失

- **位置**：[06_发现类域/MI_显微镜发现.md (L279-L281)](file:///e:/IG3.4_learn/SDTM-IG教学/06_发现类域/MI_显微镜发现.md#L279-L281)
- **分类**：SAS或代码示例缺陷 ｜ **来源**：本次新发现（语义审阅-batch_06）
- **问题详情**：L281 仅写 `having count(distinct mitstdtl) = 4; /* 4 个强度齐全才派生 */`。若 4 行记录虽都存在但其中某一行因 `NOT DONE` 或待复核导致 `mistresn` 缺失，则 `count(distinct mitstdtl)` 仍等于 4，`sum(...)` 会忽略缺失行静默算出偏低的错误 H-Score 总分。
- **依据**：SQL 聚合函数 `sum()` 会自动跳过 NULL/缺失值；H-Score 计算公式要求 4 个强度等级（0、1+、2+、3+）百分比数值全部有效齐全。
- **修改建议**：在 `having` 条件中增加 `and count(mistresn) = 4`（并可按业务要求核查百分比合计是否接近 100%，避免部分缺失行混入总分派生）。

### `P2-46` 自定义身体系统域文件列误写 `x*.xpt/y*.xpt/z*.xpt`，与 IG 3.4 §2.6 不符

- **位置**：[06_发现类域/MO_形态学.md (L83)](file:///e:/IG3.4_learn/SDTM-IG教学/06_发现类域/MO_形态学.md#L83)
- **分类**：标准规范偏差 ｜ **来源**：本次新发现（语义审阅-batch_06）
- **问题详情**：L83 表格将自定义身体系统域的`数据集文件`列直接写成 `x*.xpt / y*.xpt / z*.xpt`，而同一行右侧备注又写“遵循 IG 3.4 Section 2.6（域名规则，优先查阅 CDISC 域缩写 CT 与 TAUG 是否已有预留缩写如 `LI`/`GI`/`IG` 等）”，既与同行 `LI`/`GI`/`IG` 例子自相冲突，也容易让读者误以为 IG 3.4 §2.6 强制要求 X/Y/Z 前缀。
- **依据**：SDTMIG v3.4 Section 2.6（PDF p.14 步骤 3e）原文规定：自定义域代码只需是 CDISC Controlled Terminology `SDTM Domain Abbreviations` 词表中**未占用**的两字符缩写，明确禁用的仅 `AD, AX, AP, SQ, SA`，并未规定必须以 X/Y/Z 开头。
- **修改建议**：将 `x*.xpt / y*.xpt / z*.xpt` 改为“未占用的 2 字符域代码 `xx.xpt`（如 TAUG 预留的 `LI`/`GI` 等）”，并补充注明“IG 3.4 §2.6 仅禁止 `AD`/`AX`/`AP`/`SQ`/`SA` 及已占用代码，部分团队习惯使用 X/Y/Z 开头仅属内部命名约定”。

### `P2-47` PC_PP_CodeLists_IG34.csv 行数标注“共 89 行”与实际 84 数据行不符

- **位置**：[06_发现类域/PC_药代动力学浓度.md (L155)](file:///e:/IG3.4_learn/SDTM-IG教学/06_发现类域/PC_药代动力学浓度.md#L155)
- **分类**：CSV与MD不一致 ｜ **来源**：本次新发现（语义审阅-batch_07）
- **问题详情**：L155 原文写“完整高频值已收录于 [PC_PP_CodeLists_IG34.csv](../11_Spec模板库/PC_PP_CodeLists_IG34.csv)（共 89 行）”，但实测该 CSV 仅有 84 条数据行（含表头共 85 行），差 5 行（疑似旧版删减后未同步更新数字）。
- **依据**：实际读取 11_Spec模板库/PC_PP_CodeLists_IG34.csv，总行数为 85 行（含 1 行表头 + 84 条数据行）。
- **修改建议**：改为“（共 84 条数据行，含表头 85 行）”。

### `P2-48` SAS 示例代码中 _blq_flag 未声明来源，直接执行时 <LLOQ 记录永不触发 BLQ 分支

- **位置**：[06_发现类域/PC_药代动力学浓度.md (L290-L296)](file:///e:/IG3.4_learn/SDTM-IG教学/06_发现类域/PC_药代动力学浓度.md#L290-L296)
- **分类**：SAS或代码示例缺陷 ｜ **来源**：本次新发现（语义审阅-batch_07）
- **问题详情**：L291 原文：`else if index(upcase(PCORRES), 'BLQ') > 0 or index(upcase(PCORRES), 'BQL') > 0 or (substr(PCORRES, 1, 1) = '<' and _blq_flag = 1) then do;`。全段代码及注释从未声明或解释 `_blq_flag` 的来源/取值；按该示例直接运行会导致 `_blq_flag` 恒为空，`'<0.1'` 类结果永远不会进入 `BLQ` 分支（直接落入 L297 保留原限定符表达式）。此外 L269 使用 `raw_unit_ct`、L272-L274 使用 `raw_unit`，未说明二者是否已保证同步映射。
- **依据**：SAS DATA 步变量初始化规则：未赋值且不在源数据集中的变量值为缺失，逻辑条件 `_blq_flag = 1` 恒为假。
- **修改建议**：在代码头部明确注释/声明 `_blq_flag`（如项目约定使用 `BLQ` 口径时设 `_blq_flag = 1` 或参数宏变量控制），并在 `raw_unit`/`raw_unit_ct` 之间增加说明或统一由 `PCORRESU` 驱动换算因子。

### `P2-49` PPSPEC 示例使用同义词 WHOLE BLOOD，与配套 CSV 的官方提交值 BLOOD 冲突

- **位置**：[06_发现类域/PP_药代动力学参数.md (L137)](file:///e:/IG3.4_learn/SDTM-IG教学/06_发现类域/PP_药代动力学参数.md#L137)
- **分类**：CSV与MD不一致 ｜ **来源**：本次新发现（语义审阅-batch_07）
- **问题详情**：L137 在 `PPSPEC` 绑定 `SPECTYPE (C78734)` 的高频示例列写了 `PLASMA`、`SERUM`、`WHOLE BLOOD`、`URINE`，但配套 CSV L74 明确规定官方 Submission Value 为 `BLOOD`（`WHOLE BLOOD` 仅为同义词）。
- **依据**：11_Spec模板库/PC_PP_CodeLists_IG34.csv L74：`BLOOD,Blood,全血/血液,C12434；如他克莫司等红细胞高分布药物（Whole Blood 仅同义词）。`
- **修改建议**：将 `WHOLE BLOOD` 改为官方提交值 `BLOOD`（可括号备注“同义词 Whole Blood 勿直接提交”）。

### `P2-50` MRTIVLST 官方性与配套 CSV 注释矛盾，且 CSV 中 LAMZ 单位注释违背同表 /h 规范

- **位置**：[06_发现类域/PP_药代动力学参数.md (L152)](file:///e:/IG3.4_learn/SDTM-IG教学/06_发现类域/PP_药代动力学参数.md#L152)
- **分类**：CSV与MD不一致 ｜ **来源**：本次新发现（语义审阅-batch_07）
- **问题详情**：两处术语口径自相矛盾：① `PP_药代动力学参数.md` L152 称 `MRTIVLST` 为“非官方 `MRTIVLST` 易触发 CT 校验提示”，但配套 `PC_PP_CodeLists_IG34.csv` L42（`MRTEVLST` 备注）仍写“正式 NCI EVS 区分血管外 `MRTEVLST` 与静脉 `MRTIVLST`”，紧邻的 L43 却又列 `MRTIBLST (C121137)` / 静滴 `MRTICLST (C181519)`；② `PC_PP_CodeLists_IG34.csv` L34（`LAMZ` 备注）写“单位常为 `1/h`”，与同文件 L60（`/h` 备注）“勿写 `1/h`”直接矛盾。
- **依据**：11_Spec模板库/PC_PP_CodeLists_IG34.csv L34、L42、L43、L60 与 PP_药代动力学参数.md L152 内部交叉比对；NCI EVS C85839。
- **修改建议**：核对项目锁定的 NCI EVS CT（C85839 / C85494）后同步修订 `PC_PP_CodeLists_IG34.csv` L42（改为 `MRTIBLST`/`MRTICLST` 或准确说明 `MRTIVLST` 版本差异）和 L34（将 `1/h` 改为 `/h`），保证 MD 与 CSV 前后一致。

### `P2-51` SAS 代码在结果与原因同空时强行置 NOT DONE，且后协调分支遗漏 RACMAX

- **位置**：[06_发现类域/PP_药代动力学参数.md (L248-L280)](file:///e:/IG3.4_learn/SDTM-IG教学/06_发现类域/PP_药代动力学参数.md#L248-L280)
- **分类**：SAS或代码示例缺陷 ｜ **来源**：本次新发现（语义审阅-batch_07）
- **问题详情**：① L276-L280 在 `raw_num` 与 `raw_reasnd` 同时缺失的 `else do;` 分支里直接强行写入 `PPSTAT = 'NOT DONE'`，若源表存在未传递/未知记录会被误标为未完成，且与同批 `QS_问卷.md` L297-L300 的防御原则口径不一；② L248 后协调描述分支仅写了 `else if PPTESTCD = 'RAAUC'`，漏掉了同样常用后协调描述分子/分母的 `RACMAX`（本文 L129 与 CSV L45 均收录）。
- **依据**：SDTMIG v3.4 Section 4.5.1.2（PDF p.52）：数据未知/未确认时不应随意虚构 NOT DONE 状态；与同批次 QS_问卷.md L297-L300 处理原则不一致。
- **修改建议**：将 L276-L280 改为仅在显式未计算标志或有 `raw_reasnd` 时设 `PPSTAT = 'NOT DONE'`，其余双空记录保持空值并输出核查警告日志；同时将 L248 扩展为 `else if PPTESTCD in ('RAAUC', 'RACMAX') then ...`。

### `P2-52` PC_PP_CodeLists_IG34.csv 行数标注“共 89 行”与实际 84 数据行不符

- **位置**：[06_发现类域/PP_药代动力学参数.md (L30)](file:///e:/IG3.4_learn/SDTM-IG教学/06_发现类域/PP_药代动力学参数.md#L30)
- **分类**：CSV与MD不一致 ｜ **来源**：本次新发现（语义审阅-batch_07）
- **问题详情**：L30 原文写“含 **35 个高频 `PKPARMCD`/`PKPARM`** + 5 套 PK 单位码表 + `PKANMET` 等共 89 行”，其中 35 个 PKPARMCD 核对正确，但总行数实为 84 条数据行（含表头共 85 行），而非 89 行。
- **依据**：实际读取 11_Spec模板库/PC_PP_CodeLists_IG34.csv，总行数为 85 行（含 1 行表头 + 84 条数据行）。
- **修改建议**：改为“共 84 条数据行（含表头 85 行）”。

### `P2-53` EGESTAGE 分支在 SCSTRESN 为缺失时仍无条件赋值 SCSTRESU='DAYS'

- **位置**：[06_发现类域/SC_受试者特征.md (L267-L270)](file:///e:/IG3.4_learn/SDTM-IG教学/06_发现类域/SC_受试者特征.md#L267-L270)
- **分类**：SAS或代码示例缺陷 ｜ **来源**：本次新发现（语义审阅-batch_08）
- **问题详情**：L267-L270 SAS 代码原文：\n`if not missing(SCSTRESC) then do;`\n`    SCSTRESN = input(SCSTRESC, ?? best.);`\n`    SCSTRESU = "DAYS";`\n`end;`\n当 `SCSTRESC` 意外含有非数值字符串（如未清洗的混合单位 `"20 weeks 5 days"` 或 `"UNKNOWN"`）时，`input(SCSTRESC, ?? best.)` 返回缺失值 `.`，但 `SCSTRESU = "DAYS"` 仍会被无条件赋值，导致 `SCSTRESN=.` 却存在 `SCSTRESU="DAYS"` 的孤立单位记录。
- **依据**：SDTMIG v3.4 变量一致性规则（有单位列必须有对应结果值，不应产生空数值配单位的孤立单位记录）。
- **修改建议**：改为先执行 `SCSTRESN = input(SCSTRESC, ?? best.);`，仅在 `if not missing(SCSTRESN) then SCSTRESU = "DAYS"; else call missing(SCSTRESU);` 时赋值单位，确保数值与单位严格成对。

### `P2-54` IG 3.4 TR Example 3 Row 15 勘误注释列名写错（应为 TRSTRESC 而非 TRSTRESN）

- **位置**：[06_发现类域/TR_肿瘤结果.md (L177)](file:///e:/IG3.4_learn/SDTM-IG教学/06_发现类域/TR_肿瘤结果.md#L177)
- **分类**：示例数据与逻辑错误 ｜ **来源**：本次新发现（语义审阅-batch_08）
- **问题详情**：L177 原文为：“*(注：PDF p.357 Row 15 `PCBSD` 原文误印 `-50 %` vs `TRSTRESN = -60`，实为 `-50`；Row 25 `LNSTATE` 原文漏印连字符 `NONPATHOLOGICAL`，正式 CT 为 `NON-PATHOLOGICAL`。)*”。实际核对 PDF p.357 原文，误印为 `-60` 的列是 `TRSTRESC`，而 `TRSTRESN` 本身正确印作 `-50`。
- **依据**：SDTMIG v3.4 PDF p.357（_ig34_pages_tmp.json index 356）TR Example 3 Row 15 原文：'15 ABC TR 55555 15 TARGET A2  PCBSD Percent Change From Baseline in Sum of Diameters -50 % -60 -50 %'，其中 -50 为 TRORRES，-60 为 TRSTRESC，-50 为 TRSTRESN。
- **修改建议**：将 `TRSTRESN = -60` 修正为 `TRSTRESC = -60`。

### `P2-55` VS SAS 模板缺 NOT DONE 清空保护且 vsdtc<rfxstdtc 存在同日仅日期误判风险

- **位置**：[06_发现类域/VS_生命体征.md (L203-L247)](file:///e:/IG3.4_learn/SDTM-IG教学/06_发现类域/VS_生命体征.md#L203-L247)
- **分类**：SAS或代码示例缺陷 ｜ **来源**：本次新发现（语义审阅-batch_08）
- **问题详情**：第 7.2 节 SAS 模板存在两处缺陷：(1) L203-L227 未包含 `if upcase(strip(vsstat)) = "NOT DONE" then call missing(vsorres, vsorresu, vsstresc, vsstresn, vsstresu);` 互斥清空防护；(2) L245 注释中的 `_pre_exp = (... and vsdtc < rfxstdtc)` 直接按字符串序比较 ISO 8601 日期时间。当同日记录 `vsdtc = '2024-03-01'`（缺失时刻）而 `rfxstdtc = '2024-03-01T08:00'`（含时刻）时，字符比较 `'2024-03-01' < '2024-03-01T08:00'` 为真，会误将给药当天未知具体时刻的测量标记为暴露前 `VSLOBXFL='Y'`。
- **依据**：SDTMIG v3.4 Section 4.4（部分日期/时刻与参考时间点比较规则）与 Section 4.5.1.2（--STAT='NOT DONE' 时结果变量必须为空）。
- **修改建议**：(1) 在单位换算逻辑之后补充 `VSSTAT='NOT DONE'` 清空结果五件套的防御分支；(2) 在 `_pre_exp` 逻辑中增加注释或判断：同日且任一方缺少时间部分时不得仅凭字符串 `<` 判定严格早于给药，应按 SAP/SDTMIG 4.4 规则处理（可参考 UR_泌尿系统发现.md L427 的提示写法）。

### `P2-56` P21 规则 SD0056 与单行 FAOBJ 值为空混写

- **位置**：[07_发现类About/FA_发现类About总论.md (L348)](file:///e:/IG3.4_learn/SDTM-IG教学/07_发现类About/FA_发现类About总论.md#L348)
- **分类**：标准规范偏差 ｜ **来源**：上轮修订残余/回归（语义审阅-batch_09）
- **问题详情**：L348 写为：`| SD0002 / SD0056（FAOBJ 为空） | FAOBJ 为 Req，漏填或误把结果填进 FAOBJ |`。将 `SD0056` 混同于单行 `FAOBJ` 值为空不够精确。
- **依据**：经核查 FDA P21 规则定义：`SD0002` = “NULL value in variable marked as Required”（单行值空），`SD0056` = “SDTM Required variable not found”（数据集缺少 Required 列）。
- **修改建议**：拆分为清晰表述：`SD0002`（`FAOBJ` 值为空）/ `SD0056`（数据集缺少 Required 变量列 `FAOBJ`），与 P21 引擎语义保持严格一致。

### `P2-57` RELSPEC SAS 模板静默 nodupkey 掩盖重复 REFID 且断链未告警拦截

- **位置**：[08_关系与补充结构/RELSPEC_相关样本_v3.4.md (L198, L243-L247)](file:///e:/IG3.4_learn/SDTM-IG教学/08_关系与补充结构/RELSPEC_相关样本_v3.4.md#L198)
- **分类**：SAS或代码示例缺陷 ｜ **来源**：本次新发现（语义审阅-batch_09）
- **问题详情**：L198 `proc sort data=work.spec_raw out=work.s0 nodupkey; by STUDYID USUBJID REFID;` 未指定 `dupout=` 也无重复检查，若存在多父来源混合池（同一 `REFID` 有多行 `PARENT`）或数据冲突，会静默丢弃多余记录；此外 L243 发现孤立/成环或超过 20 代残留记录时仅用 `%put NOTE:` 记录，未发 `WARNING`/`ERROR` 且 L247 照常输出不完整的 `sdtm.relspec`。
- **依据**：SDTMIG v3.4 §8.8（PDF p.439-440）规定 `RELSPEC` 主键为 `STUDYID, USUBJID, REFID`（单亲树），且所有衍生样本的 `PARENT` 必须闭环指向同一 `USUBJID` 内已存在的 `REFID`。
- **修改建议**：L198 改为先检测并输出重复 `(STUDYID, USUBJID, REFID)`（含 `dupout=` 与 `ERROR`/`WARNING` 告警）；L243 若 `&_orphan. > 0` 时输出 `WARNING`/`ERROR` 并拦截或导出异常表 `work.relspec_orphan` 供人工排查。

### `P2-58` RELSUB QC-2 双向校验在多段关系缺单条反向时漏检

- **位置**：[08_关系与补充结构/RELSUB_受试者关系.md (L291-L297)](file:///e:/IG3.4_learn/SDTM-IG教学/08_关系与补充结构/RELSUB_受试者关系.md#L291-L297)
- **分类**：SAS或代码示例缺陷 ｜ **来源**：本次新发现（语义审阅-batch_09）
- **问题详情**：L291-L297 的 `QC-2` SQL 仅用 `left join sdtm.relsub b on a.STUDYID = b.STUDYID and a.USUBJID = b.RSUBJID and a.RSUBJID = b.USUBJID where missing(b.USUBJID)` 检查反向是否存在“至少一条”记录。当两受试者存在多段独立关系（如本文示例 2：姨妈+乳母共 4 行）而漏掉其中一段的反向记录时，`QC-2` 仍能匹配上另一段关系而漏检。
- **依据**：与本文第 8 节 L326“双向成对：对任何两主体 (A, B)，正向记录条数必须等于反向记录条数（且 SREL 语义互逆）”及 SDTMIG v3.4 §8.7 Assumption 8（PDF p.438）要求不一致。
- **修改建议**：改为按主体对 `(STUDYID, USUBJID, RSUBJID)` 与反向对 `(STUDYID, RSUBJID, USUBJID)` 聚合计数比较 `n_fwd ne n_rev`，或结合 `SREL` 正反向映射表逐段核验配对完整性。

### `P2-59` %add_supp_long 宏末尾 nodupkey 缺少 dupout 行数告警拦截

- **位置**：[08_关系与补充结构/SUPP_补充限定.md (L287-L289)](file:///e:/IG3.4_learn/SDTM-IG教学/08_关系与补充结构/SUPP_补充限定.md#L287-L289)
- **分类**：SAS或代码示例缺陷 ｜ **来源**：本次新发现（语义审阅-batch_09）
- **问题详情**：L287-L289 的 `proc sort data=&out. nodupkey dupout=&out._dup;` 在产生重复记录时仅将重复行写入 `&out._dup`，未在宏内检测 `&out._dup` 行数并输出 `ERROR`/`WARNING`，注释提醒人工查看但缺乏程序化拦截。
- **依据**：SDTMIG v3.4 §8.4（PDF p.432）要求前 6 列（`STUDYID..QNAM`）绝对唯一；直接 `nodupkey` 静默丢弃重复行可能掩盖 `QNAM` 后缀碰撞（如 `ABCDEFG1`）或业务多值冲突。
- **修改建议**：在 `proc sort` 后补充 `proc sql noprint; select count(*) into :_ndup from &out._dup; quit;`，若 `&_ndup. > 0` 则显式输出 `ERROR` 告警并保留未去重中间表供核查，避免静默丢数据。

### `P2-60` OI SAS 模板 nodupkey 未检查 dupout 冲突且漏含 STUDYID

- **位置**：[09_研究参考/OI_非宿主生物标识.md (L238-L240)](file:///e:/IG3.4_learn/SDTM-IG教学/09_研究参考/OI_非宿主生物标识.md#L238-L240)
- **分类**：SAS或代码示例缺陷 ｜ **来源**：本次新发现（语义审阅-batch_09）
- **问题详情**：L238-L240 的 `proc sort data=work.oi_raw nodupkey dupout=work.oi_dup; by NHOID OIPARMCD;` 对重复 `(NHOID, OIPARMCD)` 行静默去重且未检查 `work.oi_dup` 是否为空，若同一生物同一分类层级存在冲突 `OIVAL` 会被直接掩盖；同时排序/去重键未包含 `STUDYID`（虽然示例为单研究，跨研究复用模板存在风险）。
- **依据**：SDTMIG v3.4 §9.2（PDF p.441-442）要求 `OI` 的 `NHOID` 唯一代表其完整分类学组合，且不得静默丢弃冲突数据；`STUDYID` 为 `Req` 主表第 1 列。
- **修改建议**：将 `by` 改为 `by STUDYID NHOID OIPARMCD;`，并在 `proc sort` 后检测 `work.oi_dup` 行数，非零时显式输出 `ERROR` 告警以防静默丢弃冲突层级。

### `P2-61` CT_LB 与 CSV 在 HBSAG/HBEAG 的 MB 代码标注及 INR 单位大小写上不一致

- **位置**：[10_受控术语库/CT_LB_实验室检项与单位.md (L234, L237)](file:///e:/IG3.4_learn/SDTM-IG教学/10_受控术语库/CT_LB_实验室检项与单位.md#L234)
- **分类**：CSV与MD不一致 ｜ **来源**：本次新发现（语义审阅-batch_10）
- **问题详情**：(1) `CT_LB_实验室检项与单位.md` L234（`HBSAG`）、L237（`HBEAG`）仅写“微生物抗原检测通常评估放 `MB_微生物学样本`”，未注明 `C120527 / C120528`；而 `LB_CodeLists_IG34.csv` L251/L254 直接标 `C120527 / C120528 (MB)`（其中 L254 备注又写“具体 TESTCD 须核对项目锁定 CT”），两边表述强度不一致。(2) `LB_CodeLists_IG34.csv` L214（`INR`）的 `Typical Specimen / Unit` 列写小写 `ratio`，与同文件 L134（`UNIT` `RATIO`，“全大写”）及 MD L181 不一致。
- **依据**：`11_Spec模板库/LB_CodeLists_IG34.csv` L134、L214、L251、L254
- **修改建议**：统一 `HBSAG`/`HBEAG` 的 `MBTESTCD` 归属与 `C120527` 核对表述（确认是否命中锁定 CT 后再标官方代码）；同时将 `LB_CodeLists_IG34.csv` L214 的 `ratio` 改为全大写 `RATIO`。

### `P2-62` CT_LB 中 HCT 换算说明把正向（% → L/L）误标为“反向”

- **位置**：[10_受控术语库/CT_LB_实验室检项与单位.md (L80)](file:///e:/IG3.4_learn/SDTM-IG教学/10_受控术语库/CT_LB_实验室检项与单位.md#L80)
- **分类**：示例数据与逻辑错误 ｜ **来源**：本次新发现（语义审阅-batch_10）
- **问题详情**：`CT_LB_实验室检项与单位.md` L80（`HCT` 行）换算系数写为 `×0.01（反向 % → L/L ×0.01，L/L → % ×100）`。因该表列头定义为“传统单位（`%`）→ SI 单位（`L/L`）”，`% → L/L` 是正向而非“反向”，括号内措辞写反，易引起读者换算方向混淆。
- **依据**：同表列定义（典型 SI `LBSTRESU = L/L`、常见传统 `LBORRESU = %`、换算方向 `传统 → SI`）
- **修改建议**：改为 `×0.01（% → L/L ×0.01；反向 L/L → % ×100）`。

### `P2-63` CT_TS L105 对可扩展表 TSPARMCD 并列引用 CT2001 与 CT2002

- **位置**：[10_受控术语库/CT_TS_试验汇总参数.md (L105)](file:///e:/IG3.4_learn/SDTM-IG教学/10_受控术语库/CT_TS_试验汇总参数.md#L105)
- **分类**：标准规范偏差 ｜ **来源**：上轮修订残余/回归（语义审阅-batch_10）
- **问题详情**：`CT_TS_试验汇总参数.md` L105 写：“若团队模板包含 CT 版本行，请确保 `TSPARMCD` ≤ 8 字符并在 Define-XML 正确标注可扩展来源，避免触发 `CT2001`/`CT2002`。”因 `TSPARMCD (C66738)` 是可扩展代码表（Extensible = Yes），新增自定义参数码（如 `SDTCTVER`）关联的是可扩展码表校验（`CT2002`），不应笼统并列 `CT2001`（不可扩展码表规则）。
- **依据**：文档自身 L38（`TSPARMCD C66738`, Extensible = Yes）及 P21 CT 规则定义（不可扩展 `CT2001` vs 可扩展 `CT2002`）
- **修改建议**：将 L105 改为“在 Define-XML 正确标注 `def:ExtendedValue="Yes"`，避免触发可扩展码表校验（如 `CT2002`，具体规则号与级别按目标 P21 引擎版本确认）”。

### `P2-64` CT_TS L73 仍写 SD2280 必查，与同文 L86/L93 的 FDA Desired 口径冲突

- **位置**：[10_受控术语库/CT_TS_试验汇总参数.md (L73)](file:///e:/IG3.4_learn/SDTM-IG教学/10_受控术语库/CT_TS_试验汇总参数.md#L73)
- **分类**：修订清单残余 ｜ **来源**：上轮修订残余/回归（语义审阅-batch_10）
- **问题详情**：`CT_TS_试验汇总参数.md` 第 2 节 L73 对 `SDTIGVER` 仍写 `NCI Term C156604；FDA P21 SD2280 必查`，但同文档第 3 节 L86/L93 及配套 `TS_CodeLists_IG34.csv` L3 均已改为 `FDA Desired` / `Cond / FDA Desired` 并注明“按目标规则版本确认”。两处口径冲突，属于上轮修订漏改残余。
- **依据**：文档自身 L86、L93–L94 及 `11_Spec模板库/TS_CodeLists_IG34.csv` L3–L4
- **修改建议**：将 L73 的 `FDA P21 SD2280 必查` 改为 `FDA Desired / Cond（P21 SD2280，按目标规则版本确认）`，与 L86/L93 及 CSV L3 保持一致。

### `P2-65` CT_VS_EG_PE 中 VSRESU 的 L/min 漏标非 C66770 预置项警示

- **位置**：[10_受控术语库/CT_VS_EG_PE_体征心电体格.md (L128)](file:///e:/IG3.4_learn/SDTM-IG教学/10_受控术语库/CT_VS_EG_PE_体征心电体格.md#L128)
- **分类**：CSV与MD不一致 ｜ **来源**：本次新发现（语义审阅-batch_10）
- **问题详情**：`CT_VS_EG_PE_体征心电体格.md` L128 在 `(VSRESU) C66770` 表中列出 `L/min`，备注仅写“大写 `L`”，未提示该单位非 `VSRESU (C66770)` 官方预置项；而配套 `VS_EG_PE_CodeLists_IG34.csv` L51 明确提示“非 `VSRESU (C66770)` 官方预置项（属通用 `UNIT C71620`，使用须标 `ExtendedValue=Yes`）”。
- **依据**：`11_Spec模板库/VS_EG_PE_CodeLists_IG34.csv` L51
- **修改建议**：在 `CT_VS_EG_PE_体征心电体格.md` L128 备注中补充“非 `C66770` 官方预置项（属通用 `UNIT C71620`），使用须在 Define-XML 标 `ExtendedValue="Yes"`”。

### `P2-66` AE_DS CSV 漏收 MD 中 NCOMPLT 的 FAILURE TO MEET RANDOMIZATION CRITERIA

- **位置**：[10_受控术语库/CT_事件类_AE与DS受控术语.md (L169)](file:///e:/IG3.4_learn/SDTM-IG教学/10_受控术语库/CT_事件类_AE与DS受控术语.md#L169)
- **分类**：CSV与MD不一致 ｜ **来源**：本次新发现（语义审阅-batch_10）
- **问题详情**：`CT_事件类_AE与DS受控术语.md` 第 3.2 节 `NCOMPLT (C66727)` 表 L169 包含 `FAILURE TO MEET RANDOMIZATION CRITERIA`（未达随机标准），但配套 `AE_DS_CodeLists_IG34.csv` 完全漏收了该行，导致直接基于 CSV 导出的 Spec 码表缺失该常用项。
- **依据**：`CT_事件类_AE与DS受控术语.md` L169（`NCOMPLT`）对比 `11_Spec模板库/AE_DS_CodeLists_IG34.csv`
- **修改建议**：核对项目锁定 CT `C66727` 确切拼写后，在 `AE_DS_CodeLists_IG34.csv` 中补齐 `FAILURE TO MEET RANDOMIZATION CRITERIA` 行（或标明是否为扩展项）。

### `P2-67` CT_干预类 ROUTE 的 OTHER 与 mg/m2 漏同步 CSV 扩展值/版本提示

- **位置**：[10_受控术语库/CT_干预类_给药途径频次剂型.md (L96, L206)](file:///e:/IG3.4_learn/SDTM-IG教学/10_受控术语库/CT_干预类_给药途径频次剂型.md#L96)
- **分类**：CSV与MD不一致 ｜ **来源**：本次新发现（语义审阅-batch_10）
- **问题详情**：`CT_干预类_给药途径频次剂型.md` 第 1 节 `ROUTE (C66729)` 表 L96 的 `OTHER` 行备注列为空，未同步配套 `EX_CM_CodeLists_IG34.csv` L33 的关键警示：“非 `C66729` 官方预置项，使用属扩展值（Define-XML 须标 `ExtendedValue=Yes`）”。此外，L206 `mg/m2` 也未同步 CSV L102“部分版本为 `mg/m^2` 或 `mg/m2`”的版本核对提示。
- **依据**：`11_Spec模板库/EX_CM_CodeLists_IG34.csv` L33、L102
- **修改建议**：将 `EX_CM_CodeLists_IG34.csv` L33 与 L102 的提示同步补充到 `CT_干预类_给药途径频次剂型.md` L96 与 L206 的备注列。

### `P2-68` CT_肿瘤与疗效 MD 与 CSV 在 AJCC STAGING、配对长名及扩展值警示上不一致

- **位置**：[10_受控术语库/CT_肿瘤与疗效_TU_TR_RS.md (L86, L92, L144, L155-L156, L189)](file:///e:/IG3.4_learn/SDTM-IG教学/10_受控术语库/CT_肿瘤与疗效_TU_TR_RS.md#L86)
- **分类**：CSV与MD不一致 ｜ **来源**：上轮修订残余/回归（语义审阅-batch_10）
- **问题详情**：`CT_肿瘤与疗效_TU_TR_RS.md` 与配套 `TU_TR_RS_CodeLists_IG34.csv` 存在三处不一致：(1) MD L156（`CCCAT`）含 `AJCC STAGING`，但 CSV L61–L64 漏收；(2) CSV 中 `ONCRTS`/`TUTEST`/`TRTEST` 配对全名不全（`ONCRTSCD` 9 项但 `ONCRTS` 仅 8 项，缺 `PDIND` 对应的 `Progressive Disease Indicator`；`TUTESTCD` 10 项而 `TUTEST` 仅 6 项，缺 `LESIDENT`/`VSLIDENT`/`LMLIDENT`/`GRLIDENT`；`TRTESTCD` 14 项而 `TRTEST` 仅 6 项，缺 `AREA`/`SUMNLNLD`/`LNSTATE`/`ACNSD`/`PCBSD`/`PCNSD`/`LESSCIND`/`LESRVIND`）；(3) MD L86（`BENIGN ABNORMALITY`）、L92（`CONTRALATERAL`）、L144（`WHO`）、L155（`NYHA CLASS`）、L189（`NOT APPLICABLE`）未同步 CSV 已标注的“非官方预置项/须标 `ExtendedValue=Yes`”警示。
- **依据**：`11_Spec模板库/TU_TR_RS_CodeLists_IG34.csv` L21、L27、L59、L61–L64、L74、L96
- **修改建议**：在 `TU_TR_RS_CodeLists_IG34.csv` 中补齐 `ONCRTS`/`TUTEST`/`TRTEST` 缺失配对长名行及 `AJCC STAGING`（如保留）；并在 MD L86、L92、L144、L155、L189 同步补充 `ExtendedValue=Yes` 提示（例如 `BENIGN ABNORMALITY` 官方值为 `BENIGN`，`WHO` 须指定版本等）。

### `P2-69` CE_Variables_IG34.csv 追加变量物理行顺序将 17.2 排在 17.1 前面

- **位置**：[11_Spec模板库/CE_Variables_IG34.csv (L36-L37)](file:///e:/IG3.4_learn/SDTM-IG教学/11_Spec模板库/CE_Variables_IG34.csv#L36-L37)
- **分类**：CSV与MD不一致 ｜ **来源**：上轮修订残余/回归（语义审阅-batch_04）
- **问题详情**：`CE_Variables_IG34.csv` 末尾 4 行追加变量虽然 Order 字段值分别为 `16.1`（`CELOC`）、`16.2`（`CELAT`）、`17.2`（`CECONTRT`）、`17.1`（`CESER`），但物理行顺序把 `Order = 17.2`（`CECONTRT`）放在了 `Order = 17.1`（`CESER`）之前。用户在 Excel 中不经排序直接复制粘贴整列到 Spec 时会出现顺序倒置。
- **依据**：ques/SDTMIG_v3.4_最终修订清单.md B02；`11_Spec模板库/CE_Variables_IG34.csv` L34–L37
- **修改建议**：对调 `CE_Variables_IG34.csv` L36 与 L37 两行，使物理行顺序与 `Order` 数值顺序严格一致（`17.1 CESER` 在前、`17.2 CECONTRT` 在后）。

### `P2-70` EC_Variables_IG34.csv 追加变量区内部物理行 Order 倒置（33.3 排在 32.1 前）

- **位置**：[11_Spec模板库/EC_Variables_IG34.csv (L49-L50)](file:///e:/IG3.4_learn/SDTM-IG教学/11_Spec模板库/EC_Variables_IG34.csv#L49-L50)
- **分类**：CSV与MD不一致 ｜ **来源**：上轮修订残余/回归（CSV深度审计）
- **问题详情**：`EC_Variables_IG34.csv` 末尾追加行中 `VISITDY`（Order=33.3，L49）排在 `ECVAMT`（Order=32.1，L50）之前；若未按 `Order` 数值排序直接粘贴入 Excel Spec 将导致相对顺序倒置。
- **依据**：自动化 CSV 深度审计（检查追加区内部 Order 单调性）及修订清单 B02。
- **修改建议**：将 L50（`ECVAMT`，32.1）移至 L47（`VISITNUM`，33.1）之前，使追加区物理行 Order 严格递增。

### `P2-71` ML_Variables_IG34.csv 追加变量区内部物理行 Order 倒置（17.3 排在 17.2 前）

- **位置**：[11_Spec模板库/ML_Variables_IG34.csv (L41-L42)](file:///e:/IG3.4_learn/SDTM-IG教学/11_Spec模板库/ML_Variables_IG34.csv#L41-L42)
- **分类**：CSV与MD不一致 ｜ **来源**：上轮修订残余/回归（CSV深度审计）
- **问题详情**：`ML_Variables_IG34.csv` 末尾追加行中 `MLDOSRGM`（Order=17.3，L41）排在 `MLDOSTOT`（Order=17.2，L42）之前。
- **依据**：自动化 CSV 深度审计及修订清单 B02。
- **修改建议**：对调 L41 与 L42 两行，使物理行 Order 严格递增（17.2 在前、17.3 在后）。

### `P2-72` PC_Variables_IG34.csv 追加变量区内部物理行 Order 倒置（21.1 排在 13.1 前）

- **位置**：[11_Spec模板库/PC_Variables_IG34.csv (L43-L44)](file:///e:/IG3.4_learn/SDTM-IG教学/11_Spec模板库/PC_Variables_IG34.csv#L43-L44)
- **分类**：CSV与MD不一致 ｜ **来源**：上轮修订残余/回归（CSV深度审计）
- **问题详情**：`PC_Variables_IG34.csv` 末尾追加行中 `PCSPCUFL`（Order=21.1，L43）排在 `PCLLOD`（Order=13.1，L44）之前。
- **依据**：自动化 CSV 深度审计及修订清单 B02。
- **修改建议**：对调 L43 与 L44 两行，使追加区物理行 Order 严格递增（13.1 在前、21.1 在后）。

### `P2-73` PR_Variables_IG34.csv 追加变量区内部物理行 Order 倒置（14.3 排在 14.1 前）

- **位置**：[11_Spec模板库/PR_Variables_IG34.csv (L48-L49)](file:///e:/IG3.4_learn/SDTM-IG教学/11_Spec模板库/PR_Variables_IG34.csv#L48-L49)
- **分类**：CSV与MD不一致 ｜ **来源**：上轮修订残余/回归（CSV深度审计）
- **问题详情**：`PR_Variables_IG34.csv` 末尾追加行中 `PRREASND`（Order=14.3，L48）排在 `PRREASOC`（Order=14.1，L49）之前。
- **依据**：自动化 CSV 深度审计及修订清单 B02。
- **修改建议**：将 L49（`PRREASOC`，14.1）移至 `PRSTAT`（14.2）之前，使追加区物理行 Order 严格递增（14.1 → 14.2 → 14.3）。

## 6. P3 级问题（轻微：优化完善）（共 37 项）

以下问题不影响核心规范判断，属表述严谨性、代码健壮性、页码精确度与 IG 3.4 原文自身小瑕疵注记。

### `P3-01` 总索引 L295 的 PP_Variables_IG34.csv 备注漏写“追加”字样（与同类格式不齐）

- **位置**：[00_SDTM教程总索引.md (L295)](file:///e:/IG3.4_learn/SDTM-IG教学/00_SDTM教程总索引.md#L295)
- **分类**：CSV与MD不一致 ｜ **来源**：本次新发现（自动审计Check1）
- **问题详情**：总索引 L295 写 `PP 26 标准变量（含 v3.4 PPANMETH/PPTPTREF）+ 3 访视变量`，实际 CSV 含 26 个 Standard + 3 个 Additional（共 29 行），数量准确但漏标“追加/借用”字样。
- **依据**：自动化 Check 1 与 `11_Spec模板库/PP_Variables_IG34.csv` 核对。
- **修改建议**：改为 `PP 26 标准变量（含 v3.4 PPANMETH/PPTPTREF）+ 3 允许追加访视变量`。

### `P3-02` v3.4 核心变动速览未注明 LBSTREFC 最终未列入 LB 规范表

- **位置**：[01_基础/01_SDTM是什么.md (L154)](file:///e:/IG3.4_learn/SDTM-IG教学/01_基础/01_SDTM是什么.md#L154)
- **分类**：修订清单残余 ｜ **来源**：上轮修订残余/回归（语义审阅-batch_01）
- **问题详情**：第 5 节核心变动速览第 12 条照搬了 Section 1.3 写到：`DSDY、DSSTDY、LBSTREFC、MILOBXFL、MIBLFL 的 Core 值被修正`，未同步注明 **`LBSTREFC` 在最终版 v3.4 LB 规范表中已被移除（未列入最终表）**。零基础读者按本表查找 `LBSTREFC` 时会感到困惑。
- **依据**：SDTMIG v3.4 Section 1.3（PDF p.8）及 Appendix E §6.3.5.6（PDF p.457）；与总索引 L373 和 10_版本差异_v3.3与v3.4.md L132、L251 交叉对齐。
- **修改建议**：在该行后加括号说明：`（注：LBSTREFC 修订过程中曾改为 Perm，最终未列入 v3.4 LB 正式规范表，详见 [[10_版本差异_v3.3与v3.4]]）`。

### `P3-03` %qc_check_ct 宏使用互斥 else if 会漏报同一值的复合问题

- **位置**：[01_基础/07_受控术语与编码.md (L290-L295)](file:///e:/IG3.4_learn/SDTM-IG教学/01_基础/07_受控术语与编码.md#L290-L295)
- **分类**：SAS或代码示例缺陷 ｜ **来源**：本次新发现（语义审阅-batch_01）
- **问题详情**：`%qc_check_ct` 宏 L290-L294 使用了互斥的 `if ... else if ... else if ...` 判断：若某一 CT 取值同时存在前导空格与非 ASCII 字符（或连续双空格），宏只会记录第一个命中的问题而掩盖其余问题。
- **依据**：SAS IF / ELSE IF 控制流语义。
- **修改建议**：改为独立 `if` 语句并使用 `catx('; ', issue, ...)` 拼接所有命中的问题（同时将 `issue` 长度适度放宽如 `$100`），避免一次检查漏报复合问题。

### `P3-04` DM 周岁计算示例未拦截出生日晚于参考日且未 drop 临时变量

- **位置**：[02_特殊用途域/DM_人口学.md (L563-L577)](file:///e:/IG3.4_learn/SDTM-IG教学/02_特殊用途域/DM_人口学.md#L563-L577)
- **分类**：SAS或代码示例缺陷 ｜ **来源**：本次新发现（语义审阅-batch_02）
- **问题详情**：L563 `age = intck('year', _brthdt, _rfstdt, 'c');` 未拦截 `_rfstdt < _brthdt` 异常场景（若源数据录反会静默算出负年龄并继续将 `ageu` 设为 `'YEARS'`）；且代码末尾未提示 `drop _brthdt _rfstdt _dmdt _rfdt;`。
- **依据**：SAS 防御性编程规范（异常数据与临时变量清理）
- **修改建议**：增加 `if _rfstdt >= _brthdt` 判断（否则输出异常告警并置空 `age`/`ageu`），并在末尾补充 `drop _brthdt _rfstdt _dmdt _rfdt;`。

### `P3-05` SV 仍宣称可扩展码表 CNTMODE“全量 9 值”且未注明 CT 快照范围

- **位置**：[02_特殊用途域/SV_受试者访视.md (L34, L36, L141)](file:///e:/IG3.4_learn/SDTM-IG教学/02_特殊用途域/SV_受试者访视.md#L34)
- **分类**：修订清单残余 ｜ **来源**：上轮修订残余/回归（语义审阅-batch_02）
- **问题详情**：L34、L36、L141 仍使用“完整 `CNTMODE`（`C171445`）代码表”与“`CNTMODE` 全量 9 值”表述，但未注明所依据的 CT 发布日期/快照；因 `C171445` 为可扩展码表且随 NCI EVS CT 季度发布演进，宣称“全量 9 值”易误导学习者放弃核对项目锁定版 CT。
- **依据**：`CNTMODE`（`C171445`）为 `Extensible = Yes` 动态可扩展代码表；`SV_CodeLists_IG34.csv` 备注“未锁定统一 CT 版本”
- **修改建议**：改为“含 `CNTMODE` 9 个常见/基础值（未锁定统一 CT 版本，正式建库须核对项目锁定 NCI EVS CT）”。

### `P3-06` TD 校验脚本遇到负 TDSTOFF 会连续输出 ERROR 和重复 WARNING

- **位置**：[03_试验设计域/TD_试验疾病评估.md (L248-L254)](file:///e:/IG3.4_learn/SDTM-IG教学/03_试验设计域/TD_试验疾病评估.md#L248-L254)
- **分类**：SAS或代码示例缺陷 ｜ **来源**：本次新发现（语义审阅-batch_02）
- **问题详情**：`qc_td_check` 在 L248 检出 `substr(strip(TDSTOFF), 1, 1) = '-'` 并打印 `ERROR: TDSTOFF 不可为负` 后，未跳过 `i = 1` 的正则检查，紧接着 L252 会对同一个负值再输出一条 `WARNING: 非单一 ISO 8601 duration` 重复告警。
- **依据**：SAS 校验脚本控制流与日志信噪比
- **修改建议**：在 `do i = 1 to 4;` 循环内将负号检查作为前置分支（如 `if i = 1 and substr(strip(durs[i]), 1, 1) = '-' then do; put "ERR" "OR: ..."; continue; end;`），避免单条错误产生双倍噪声日志。

### `P3-07` TM P21 对照表将 TMDEF Role 变更硬标为 SD0063 且未加规则库免责说明

- **位置**：[03_试验设计域/TM_试验疾病里程碑.md (L300)](file:///e:/IG3.4_learn/SDTM-IG教学/03_试验设计域/TM_试验疾病里程碑.md#L300)
- **分类**：标准规范偏差 ｜ **来源**：上轮修订残余/回归（语义审阅-batch_02）
- **问题详情**：P21 核查对照表将“`TMDEF` 的 Role 在 Define-XML 中仍写 `Rule`”标为 `SD0063`，且未附“具体规则号与级别以目标 P21 规则库为准”说明（不同于同表 L301 `CT2001` 及其他域已加注的规范做法）。经典 P21 规则中 `SD0063` 通常指向变量名/Label/顺序与标准不符，而非专指 `TMDEF` Role 变更。
- **依据**：P21 规则编号准确性核查（`04_P21规则检索.csv` 中 `SD0063` 均用于 Label/元数据不一致而非特定 Role 变更）
- **修改建议**：改为泛化表述“变量元数据检查点（`TMDEF` Role 在 Define-XML 中仍写 `Rule`；具体规则号与级别以目标 P21 规则库为准）”。

### `P3-08` AG/CM/PR/SU 日期长度 $20 与正则不匹配、CM 漏声明相对时点变量且 AG/CM 泄漏临时变量

- **位置**：[04_干预类域/CM_合并用药.md (L325、L341-L357（对照 AG L320/L334-L343、PR L308、SU L250）)](file:///e:/IG3.4_learn/SDTM-IG教学/04_干预类域/CM_合并用药.md#L325)
- **分类**：SAS或代码示例缺陷 ｜ **来源**：上轮修订残余/回归（语义审阅-batch_03）
- **问题详情**：① `CM_合并用药.md` L325、`PR_操作与程序.md` L308、`SU_物质使用.md` L250 的日期变量均仅声明 `$20`，与各自正则允许的毫秒/时区 ISO 8601（最长 29+ 字符）不一致；② `CM_合并用药.md` L355-L356 赋值给 `CMENRTPT`/`CMENTPT` 前未在 `length` 语句中显式声明，且当 `raw_assess_dtc` 为空时会只填 `CMENRTPT='ONGOING'` 而 `CMENTPT` 留空，违反成对填写规则；③ `AG_操作剂.md` L334-L343 与 `CM_合并用药.md` L341-L350 均未 `drop _stdt _endt _rfdt;`，会导致临时变量泄漏至 `ag_prep`/`cm_prep` 及最终 `ag`/`cm` 数据集。
- **依据**：SAS DATA Step 最佳实践与 SDTM 交付表变量纯净度要求（避免将辅助变量 `_stdt`/`_endt`/`_rfdt` 输出到正式数据集，且所有字符变量应前置显式声明长度）。
- **修改建议**：将上述 SAS 模板中的 `*DTC` 字符长度统一放宽为 `$40`；在 `CM` 中显式声明 `CMENRTPT`/`CMENTPT` 并在 `raw_assess_dtc` 缺失时避免孤立赋值 `CMENRTPT`；在 `AG`/`CM` 的 `data *_prep` 中补上 `drop _stdt _endt _rfdt;`。

### `P3-09` SU 导语摘要提示 SUDOSFRQ 勘误时遗漏同为官方勘误项的 SUROUTE

- **位置**：[04_干预类域/SU_物质使用.md (L32)](file:///e:/IG3.4_learn/SDTM-IG教学/04_干预类域/SU_物质使用.md#L32)
- **分类**：修订清单残余 ｜ **来源**：上轮修订残余/回归（语义审阅-batch_03）
- **问题详情**：`SU_物质使用.md` 的 §3.2 规范表（L136、L138）和 §11 版本差异表（L356、L357）均已同时说明 `SUDOSFRQ` 与 `SUROUTE` 的 Role 勘误；但文档导语摘要 `L32` 仅提醒了 `SUDOSFRQ` 的 Role 核对，漏提了同样属于官方 Errata（VQ → RQ）的 `SUROUTE`。
- **依据**：SDTMIG v3.4 Official Errata（03_Role勘误.csv 第 16–17 行：`SUDOSFRQ` 与 `SUROUTE` 均为 Variable Qualifier → Record Qualifier）。
- **修改建议**：在导语 L32 中同步补写 `SUROUTE`（PDF p.130 原表印为 `Variable Qualifier`，已按官方 Errata 更正为 `Record Qualifier`），与正文规范表和 §11 保持完全一致。

### `P3-10` AE 勘误框漏报 IG 3.4 Example 5/6 原文两处 AEENDY +1 天算术笔误

- **位置**：[05_事件类域/AE_不良事件.md (L284-L286)](file:///e:/IG3.4_learn/SDTM-IG教学/05_事件类域/AE_不良事件.md#L284-L286)
- **分类**：示例数据与逻辑错误 ｜ **来源**：本次新发现（语义审阅-batch_04）
- **问题详情**：L283–L286 列出了 IG 3.4 Example 5 & 6 的 3 处原文笔误（两个年份 `2014-` 与 `SEQUELLAE`），但漏掉了两处原文 `AEENDY` 各自 +1 天的算术笔误，且 L286 直接引用了错误的 `AEENDY=113`：
- Example 5 Row 2：`2018-05-01` 至 `2018-05-10` 相差 9 天，若 `AESTDY=15`，`AEENDY` 应为 **`24`**（原文印 `25`）；
- Example 6 Row 2：`2018-10-24` 至 `2018-11-27` 相差 34 天，若 `AESTDY=78`，`AEENDY` 应为 **`112`**（原文印 `113`）。
- **依据**：SDTMIG v3.4 §6.2.1 Example 5 & Example 6（p.142）日历天数核算
- **修改建议**：在 L283–L286 勘误框中补充说明 Example 5 Row 2（`AEENDY` 印 `25`，按起止间隔 9 天应为 `24`）和 Example 6 Row 2（`AEENDY` 印 `113`，按起止间隔 34 天应为 `112`）的 +1 天算术笔误，避免读者核对官方示例时被误导。

### `P3-11` 六篇研究日代码正则未校验时分秒与时区数值范围且含冗余 index 检查

- **位置**：[05_事件类域/AE_不良事件.md (L334, L339)](file:///e:/IG3.4_learn/SDTM-IG教学/05_事件类域/AE_不良事件.md#L334)
- **分类**：SAS或代码示例缺陷 ｜ **来源**：上轮修订残余/回归（语义审阅-batch_04）
- **问题详情**：batch_04 中 6 篇研究日代码（`AE_不良事件.md:L334,L339`、`BE_生物样本事件.md:L333,L339`、`CE_临床事件.md:L325,L331`、`DS_处置.md:L248,L253`、`DV_方案偏离.md:L273,L279`、`MH_病史.md:L347`）均使用正则 `^\d{4}-\d{2}-\d{2}(T\d{2}(:\d{2}(:\d{2}(\.\d+)?)?)?(Z|[+-]\d{2}:\d{2})?)?$`。虽然 `yymmdd10.` 可拦截非法年月日（如 `2025-02-29`），但该正则对时间与时区偏移仅限制数字位数、未限制数值范围（如 `2024-03-01T99:99:99+25:99` 仍会被截取前 10 位算出研究日）；且前面的 `index(strip(...), '/') = 0` 与锚定 `^...$` 的正则完全冗余。
- **依据**：ques/SDTMIG_v3.4_最终修订清单.md C03（日期读入与研究日示例复查：检查完整字符串有效性）
- **修改建议**：统一收紧时间与时区正则范围（时 `([01]\d|2[0-3])`、分秒 `[0-5]\d`、时区偏移 `[+-]([01]\d|2[0-3]):[0-5]\d`），或注明仅作基础演示并引用公共日期校验宏；同时移除冗余的 `index(strip(...), '/') = 0`。

### `P3-12` DV/HO/MH 正文 3.2 节与对应 CSV 存在 4 处 Origin 推荐值不一致

- **位置**：[05_事件类域/DV_方案偏离.md (L130)](file:///e:/IG3.4_learn/SDTM-IG教学/05_事件类域/DV_方案偏离.md#L130)
- **分类**：CSV与MD不一致 ｜ **来源**：本次新发现（语义审阅-batch_04）
- **问题详情**：正文 3.2 节 `Spec 常用 Origin` 列与对应 `*_Variables_IG34.csv` 的 `Origin` 列存在 4 处取值不一致：
- `DV_方案偏离.md:L130` `DVREFID`：MD 为 `CRF / External`，`DV_Variables_IG34.csv` 为 `CRF / Assigned`；
- `HO_医疗接触.md:L125` `HOGRPID`：MD 为 `Derived`，`HO_Variables_IG34.csv` 为 `Derived / Assigned`；
- `MH_病史.md:L137` `MHGRPID`：MD 为 `Derived`，`MH_Variables_IG34.csv` 为 `Derived / Assigned`；
- `MH_病史.md:L141` `MHMODIFY`：MD 为 `Derived`，`MH_Variables_IG34.csv` 为 `Derived / Assigned`。
- **依据**：MD 与 CSV 配套模板逐字段一致性核查
- **修改建议**：逐一对齐上述 4 个变量在 MD 与 CSV 中的 `Origin` 推荐值（并结合 C01 统一按 Define-XML v2.1 语义表述）。

### `P3-13` 比例转百分比分支缺失 cpstresn 置空与 best32. 格式

- **位置**：[06_发现类域/CP_细胞表型发现.md (L377-L384)](file:///e:/IG3.4_learn/SDTM-IG教学/06_发现类域/CP_细胞表型发现.md#L377-L384)
- **分类**：SAS或代码示例缺陷 ｜ **来源**：本次新发现（语义审阅-batch_05）
- **问题详情**：L377–L384 在 `cprestyp = 'NUMBER FRACTION' and upcase(cporresu) in ('1', 'FRACTION')` 分支中，若 `_num` 为缺失（如 `cporres` 为 `<0.01` 或文字），既不执行 `if not missing(_num)` 也不进入后续 `else if` / `else`，因此未对 `cpstresn` 执行 `call missing(cpstresn)`（若输入表已存在同名列会残留旧值）。另 L381 `put(cpstresn, best.)` 默认宽度 12，较 `best32.` 更易触发科学计数法或截断。
- **依据**：SAS DATA 步变量继承与精度安全实践。
- **修改建议**：在 `if not missing(_num) then do; ... end;` 后补充 `else call missing(cpstresn);`，并将 `best.` 统一改为 `best32.`（并在步骤前显式声明 `length cpstresc $200 cpstresu $40;`）。

### `P3-14` DOMAIN 码表可扩展性标注与其他发现类域口径不统一

- **位置**：[06_发现类域/CV_心血管系统发现.md (L192)](file:///e:/IG3.4_learn/SDTM-IG教学/06_发现类域/CV_心血管系统发现.md#L192)
- **分类**：受控术语与编码 ｜ **来源**：本次新发现（语义审阅-batch_05）
- **问题详情**：L192 表格写为：`| `DOMAIN` | 固定值 | 非可扩展 | `CV` |`，既未注明 `C66734`，又易让读者误解为 `DOMAIN` 代码表不可扩展（与同批次 DA/DD/FT 口径不一致）。
- **依据**：CDISC CT `DOMAIN (C66734)` 本身为 `Extensible = Yes`；同批次 `DA_药物计数.md` L139、`DD_死亡详情.md` L107、`FT_功能测试.md` L152 均标为 `Yes`。
- **修改建议**：修改为 `DOMAIN | (DOMAIN) C66734 | 可扩展（本域取值固定为 CV） | CV`，与其他发现类域文档保持一致。

### `P3-15` 非纯数值分支未对 dastresn 显式置缺失

- **位置**：[06_发现类域/DA_药物计数.md (L283-L285)](file:///e:/IG3.4_learn/SDTM-IG教学/06_发现类域/DA_药物计数.md#L283-L285)
- **分类**：SAS或代码示例缺陷 ｜ **来源**：本次新发现（语义审阅-batch_05）
- **问题详情**：L283–L284：`if not missing(dastresc) and prxmatch('/^-?\d+(\.\d+)?$/', strip(dastresc)) then dastresn = input(dastresc, best32.);` 未写 `else call missing(dastresn);`。若源数据集 `raw_da` 预先存在 `dastresn` 列且当前行 `dastresc` 非纯数值，可能残留原值。
- **依据**：SAS DATA 步变量残留防护规范。
- **修改建议**：补充 `else call missing(dastresn);`。

### `P3-16` 自测题 6 将 EGHRMN 实际长度误写作“≤6 字符”

- **位置**：[06_发现类域/EG_心电图检查.md (L364)](file:///e:/IG3.4_learn/SDTM-IG教学/06_发现类域/EG_心电图检查.md#L364)
- **分类**：受控术语与编码 ｜ **来源**：本次新发现（语义审阅-batch_05）
- **问题详情**：L364 自测题 6 答案写为：“官方提交值是 **`EGHRMN`**（≤6 字符，`C71153`）”。虽然 `EGHRMN` 本身确为 6 字符，但紧跟在提交值后写“≤6 字符”容易误导初学者以为 `EGTESTCD` 的长度上限是 6 字符而非 8 字符。
- **依据**：SDTMIG v3.4 Section 6.3.3 Specification（PDF p.186）：`EGTESTCD` 最大允许长度为 8 字符（`cannot be longer than 8 characters`）。
- **修改建议**：改为 `（6 字符，符合 --TESTCD ≤8 字符规则，C71153）`。

### `P3-17` QRS Assumption 10 照抄原文笔误 --STRNC 未加勘误注记

- **位置**：[06_发现类域/FT_功能测试.md (L192)](file:///e:/IG3.4_learn/SDTM-IG教学/06_发现类域/FT_功能测试.md#L192)
- **分类**：标准规范偏差 ｜ **来源**：本次新发现（语义审阅-batch_05）
- **问题详情**：L192 直接照抄了 IG 3.4 原文排版笔误 `--STRNC`，未像本批 `BS`（`--ORNLO`）、`CV`（`--TNRLO`）、`DA`（`--DRVRL`）、`GF`（`ORNRHI`）那样添加勘误注记，易使读者把 `--STRNC` 当作正确变量名。
- **依据**：SDTMIG v3.4 PDF p.323（QRS Shared Assumption 10）确误印为 `--STRNC`，正确通用 Findings 变量名为 `--STNRC`（Standardized Result in Character Format）。
- **修改建议**：改为 `--STRNC*` 并加注：“IG 3.4 PDF p.323 原文排版笔误，标准变量名应为 `--STNRC`。”

### `P3-18` FTLOBXFL 出现多个 Y 的原因表述逻辑相反

- **位置**：[06_发现类域/FT_功能测试.md (L344)](file:///e:/IG3.4_learn/SDTM-IG教学/06_发现类域/FT_功能测试.md#L344)
- **分类**：示例数据与逻辑错误 ｜ **来源**：本次新发现（语义审阅-batch_05）
- **问题详情**：L344 写为：“`FTLOBXFL` 出现多个 `Y`：未按 `FTREPNUM` 或 `FTTPTNUM` 分组导致同组多条标 `Y`。”逻辑表述反了：若**未**按 `FTREPNUM`/`FTTPTNUM` 分组（仅按 `USUBJID+FTCAT+FTTESTCD`），`last.` 反而只会标出 1 个 `Y`；真正导致同组出现多个 `Y` 的原因是未在组内仅对最后一条（`last.`）打标、或排序键不唯一/未先清空旧值。而按 `FTREPNUM` 分组时，不同 `FTREPNUM` 各自标 1 个 `Y` 正是本文 L244–L245 演示的预期结果。
- **依据**：SAS `by` 分组 `last.` 逻辑及本文档 L244–L245、L308 自身的 `FTLOBXFL` 示例与注释。
- **修改建议**：修正为：“`FTLOBXFL` 在同一分组内出现多个 `Y`（非预期多标）：通常因未按组唯一取 `last.` 或未先清空历史标志；若按 `FTREPNUM` 分别取基线，各重复序号有 1 个 `Y` 则属预期（见 L244–L245），须在 Spec 中明确分组维度。”

### `P3-19` 数值正则漏覆省略前导零小数且 GFSTREFN 缺置空分支

- **位置**：[06_发现类域/GF_基因组学发现.md (L340-L357)](file:///e:/IG3.4_learn/SDTM-IG教学/06_发现类域/GF_基因组学发现.md#L340-L357)
- **分类**：SAS或代码示例缺陷 ｜ **来源**：本次新发现（语义审阅-batch_05）
- **问题详情**：L340 与 L356 的正则 `/^[+-]?\d+(\.\d+)?$/` 未覆盖 `.5` 等省略前导 0 的合法小数；且 L356–L357 在不匹配时未执行 `else call missing(GFSTREFN);`（若源数据集已含 `GFSTREFN` 列有残留旧值风险）。
- **依据**：SAS 正则数值校验一致性（对比同批次 BS L280、CP L385 正则 `(\d+\.?\d*|\.\d+)`）及变量残留防护。
- **修改建议**：将数值正则统一改为 `/^[+-]?(\d+\.?\d*|\.\d+)$/`，并在 L357 后补充 `else call missing(GFSTREFN);`（及 `else call missing(GFSTREFC, GFSTREFN);`）。

### `P3-20` SAS 模板 `iedtc length=20` 存在截断风险且 `IETEST` 硬截断缺告警提示

- **位置**：[06_发现类域/IE_未满足入排标准.md (L204, L212)](file:///e:/IG3.4_learn/SDTM-IG教学/06_发现类域/IE_未满足入排标准.md#L204)
- **分类**：SAS或代码示例缺陷 ｜ **来源**：本次新发现（语义审阅-batch_06）
- **问题详情**：L212 将 `iedtc` 设为 `length=20`，可能静默截断带时区偏移或区间的 ISO 8601 字符串；此外 L204 直接 `substr(strip(t.ietest), 1, 200)` 硬截断未提示先检测长度并人工提供有意义摘要，可能切断英文单词或丢失关键否定条件。
- **依据**：IE_Variables_IG34.csv 第 17 行推荐 `IEDTC` 长度为 `40`；完整 ISO 8601 带时区时间戳（如 `2024-01-01T08:30:00+08:00` 计 25 字符）或区间（>20 字符）超过 20 字符。IG 3.4 Assumption 3 要求超 200 字符时填“有意义的摘要”。
- **修改建议**：将 `length=20` 改为 `length=40`（与 CSV 模板对齐）；并在 `substr(strip(t.ietest), 1, 200)` 处加中文注释提醒：生产程序应先检测 `length(strip(t.ietest)) > 200` 并报错/读取人工摘要映射表，而非直接硬切。

### `P3-21` Ex 11 `suppis.xpt` 历史注漏提原文表头将 `RDOMAIN` 误印为 `DOMAIN`

- **位置**：[06_发现类域/IS_免疫原性样本评估.md (L237, L301)](file:///e:/IG3.4_learn/SDTM-IG教学/06_发现类域/IS_免疫原性样本评估.md#L237)
- **分类**：标准规范偏差 ｜ **来源**：本次新发现（语义审阅-batch_06）
- **问题详情**：文档 L237 与 L301 在记录 Example 11 `suppis.xpt` 历史表头笔误时，列出了 `IDVAR="ISBDAGNT"`、`IDVARVAL="1"` 和 4 行共用 `QNAM="ISMIXCOP"`，但漏提原文表头还将 `RDOMAIN` 误印为 `DOMAIN`。
- **依据**：SDTMIG v3.4 PDF p.241 Example 11 的两张 `suppis.xpt` 原文表头均为：`Row STUDYID DOMAIN USUBJID IDVAR IDVARVAL QNAM QLABEL QVAL QORIG QEVAL`（标准 SUPP-- 列名应为 `RDOMAIN`）。
- **修改建议**：在 L237 与 L301 的历史注中补充说明“原文表头亦将 `RDOMAIN` 误印为 `DOMAIN`，实际提交必须使用 `RDOMAIN`”。

### `P3-22` MB/MS 勘误清单均漏列 IG 3.4 Ex2 中 `SP03` 交叉矛盾（`NO GROWTH` vs 仍有药敏）

- **位置**：[06_发现类域/MS_微生物药敏.md (L216, L268, L278)](file:///e:/IG3.4_learn/SDTM-IG教学/06_发现类域/MS_微生物药敏.md#L216)
- **分类**：示例数据与逻辑错误 ｜ **来源**：本次新发现（语义审阅-batch_06）
- **问题详情**：`MB_微生物学样本.md` L275（Ex2 Row 8）呈现 `SP03` 培养结果为 `NO GROWTH`；而 `MS_微生物药敏.md` L268、L278（Ex2 Rows 9–10）却呈现同一样本 `SP03` 对 `KLEBSIELLA PNEUMONIAE` 做出了 `Penicillin MIC 0.026 mg/L (INTERMEDIATE)` 药敏。虽然这是 IG 3.4 原文自身的笔误，但两篇文档各自的“IG 3.4 原文勘误提醒”框（`MB` L212、`MS` L216）均漏列了这一跨表逻辑矛盾，易误导学习者。
- **依据**：SDTMIG v3.4 PDF p.258（MB Example 2 Row 8）原文印为 `SP03` `MCORGIDN` = `NO GROWTH`；PDF p.259（MS Example 2 Rows 9–10）原文却印为 `SP03` `KLEBSIELLA PNEUMONIAE` `Penicillin` `0.026 mg/L` `INTERMEDIATE`。
- **修改建议**：在 `MS_微生物药敏.md` L216 与 `MB_微生物学样本.md` L212 的已知笔误清单中同时补一条交叉提醒：“IG 3.4 原文 Ex2 中 MB 报告 `SP03` 为 `NO GROWTH`（p.258），但 MS 仍列有 `SP03` 的 `KLEBSIELLA PNEUMONIAE` 药敏结果（p.259），属 IG 原文笔误；实际数据中无生长样本不应产生药敏记录。”

### `P3-23` 自测题 2 题干仍写“按 FDA TCG 规范”，残留旧口径误导

- **位置**：[06_发现类域/PC_药代动力学浓度.md (L411)](file:///e:/IG3.4_learn/SDTM-IG教学/06_发现类域/PC_药代动力学浓度.md#L411)
- **分类**：修订清单残余 ｜ **来源**：上轮修订残余/回归（语义审阅-batch_07）
- **问题详情**：L411 自测题 2 题干仍表述为“按 FDA TCG 规范，`PCORRES`、`PCSTRESC`、`PCSTRESN`、`PCSTRESU`、`PCLLOQ` 应该怎么填？若用于均值汇总按 `0` 插补，放哪里？”，虽 L412 答案已补充“FDA TCG §4.1.3 位于 SEND 非临床部分”，但题干本身仍残留旧口径暗示，易让只看题干的读者误以为这是人用临床 SDTM 的强制要求。
- **依据**：FDA Study Data Technical Conformance Guide §4.1.3（SEND 非临床部分）及本文 L187-L188、L412 已作出的适用范围勘误。
- **修改建议**：将题干改为“按项目常见约定（参考 FDA TCG §4.1.3 SEND 口径），`PCORRES`、`PCSTRESC`、`PCSTRESN`、`PCSTRESU`、`PCLLOQ` 通常怎么填？若项目约定在 SDTM 保存汇总统计用 `0` 插补值，放哪里？”

### `P3-24` SAS 示例代码 else 分支未同步保护 pebodsys，空异常记录可能残留 SOC

- **位置**：[06_发现类域/PE_体格检查.md (L169-L178)](file:///e:/IG3.4_learn/SDTM-IG教学/06_发现类域/PE_体格检查.md#L169-L178)
- **分类**：SAS或代码示例缺陷 ｜ **来源**：本次新发现（语义审阅-batch_07）
- **问题详情**：L169-L175 的 `else do;` 分支在 `pe_status` 既非 `'NOT DONE'` 也非 `'NORMAL'` 时无条件执行 `pebodsys = strip(meddra_soc);`，L178 仅做了 `if missing(peorres) then call missing(pestresc);`，未同步清空 `pebodsys`。当遇到 `pe_status` 缺失且 `raw_abnorm` 为空的异常源行时，可能产出 `PEORRES`/`PESTRESC` 皆空但 `PEBODSYS` 有值的脏记录。
- **依据**：SAS 条件逻辑完整性与 SDTMIG v3.4 PE 规范（无发现记录不应携带 MedDRA SOC）。
- **修改建议**：将 L178 改为 `if missing(peorres) then call missing(pestresc, pebodsys);`，或在 `else` 分支先判断 `not missing(raw_abnorm)`。

### `P3-25` 转引 AG Ex2 给药后 FEV1 的 REDTC（10:00）早于给药参考点（10:05），未加原文笔误提示

- **位置**：[06_发现类域/RE_呼吸系统发现.md (L284)](file:///e:/IG3.4_learn/SDTM-IG教学/06_发现类域/RE_呼吸系统发现.md#L284)
- **分类**：示例数据与逻辑错误 ｜ **来源**：本次新发现（语义审阅-batch_07）
- **问题详情**：L284 转引 IG 3.4 AG Ex2 的 `Row 2 POST-BRONCHODILATOR ADMINISTRATION` 行中，`RETPTNUM=2`、`REELTM=PT20M`、`RERFTDTC=2013-06-18T10:05`，但 `REDTC` 原文印为 `2013-06-18T10:00`（早于给药参考时间点 5 分钟，与给药前 Row 1 相同，疑似 PDF 原文复制笔误）。教程照抄了该值，但未向读者加注勘误说明。
- **依据**：SDTMIG v3.4 PDF p.97（AG Example 2，`re.xpt` Row 2）。
- **修改建议**：在该表下方补充勘误提示：“注：IG 3.4 原文 p.97 Row 2 的给药后 `REDTC` 印为 `10:00`（早于 `RERFTDTC=10:05`，疑似复制 Row 1 笔误），真实生产数据中给药后检测时间应晚于给药时间（如约 `10:25`）。”

### `P3-26` RSMETHOD 示例使用 CT SCAN/MRI 未同步 CSV 的 ExtendedValue=Yes 提示

- **位置**：[06_发现类域/RS_疾病反应与临床分类.md (L163)](file:///e:/IG3.4_learn/SDTM-IG教学/06_发现类域/RS_疾病反应与临床分类.md#L163)
- **分类**：CSV与MD不一致 ｜ **来源**：本次新发现（语义审阅-batch_08）
- **问题详情**：L163 提示框写 `RSMETHOD`“如可扩展填入 `CT SCAN`、`MRI` 或量表技术 `VISUAL ANALOG SCALE (100 MM)`”，第 6.1 节 L215-L220 例表 6 行全部在 `RSMETHOD` 中直接填写了 `CT SCAN` 或 `MRI`，但未说明这两项并非 `QRSMTHOD (C158113)` 官方预置值，在 Define-XML 中必须标注 `ExtendedValue="Yes"`，与配套 CSV 的说明颗粒度不一致，容易误导新手直接当作预置 CT 提交。
- **依据**：配套文件 11_Spec模板库/TU_TR_RS_CodeLists_IG34.csv 对 QRSMTHOD (C158113) 下 CT SCAN 与 MRI 明确备注：“源自 METHOD（C85492），非 QRSMTHOD（C158113）官方预置项，使用须标 ExtendedValue=Yes。”
- **修改建议**：在 L163 提示框及第 6.1 节 L215-L220 例表下方补充注记：“`CT SCAN`、`MRI` 源自 `METHOD (C85492)`，并非 `QRSMTHOD (C158113)` 官方预置项；在 Define-XML 中引用须标记 `ExtendedValue='Yes'` 并于 cSDRG 说明。”

### `P3-27` RS SAS 骨架缺 NOT DONE 互斥清空防护且未说明 source 字段来源

- **位置**：[06_发现类域/RS_疾病反应与临床分类.md (L226-L245)](file:///e:/IG3.4_learn/SDTM-IG教学/06_发现类域/RS_疾病反应与临床分类.md#L226-L245)
- **分类**：SAS或代码示例缺陷 ｜ **来源**：本次新发现（语义审阅-batch_08）
- **问题详情**：L226-L245 SAS 代码骨架中：(1) 未声明 `RSSTAT` 长度，也未处理 `RSSTAT='NOT DONE'` 时清空 `RSORRES`/`RSSTRESC`（`else` 分支直接执行 `rsstresc = upcase(strip(rsorres));`）；(2) L242 `if missing(rseval) and upcase(source) = "INV"` 直接使用了未在注释或 `set` 前说明来源的临时字段 `source`（若照搬运行需先确认源表含此标志列）。
- **依据**：SDTMIG v3.4 Section 4.5.1.2（--STAT='NOT DONE' 与结果互斥）及 SAS 代码自包含可读性。
- **修改建议**：补充 `RSSTAT $8` 声明及 `if upcase(strip(rsstat)) = "NOT DONE" then call missing(rsorres, rsstresc);` 防护，并在注释中注明 `source` 为原始数据集中的来源标识列（例：INV/BICR）。

### `P3-28` TU SAS 骨架未说明 rfstdtc 来源且过滤条件漏掉 re-baseline 与常见基线命名

- **位置**：[06_发现类域/TU_肿瘤识别.md (L215-L232)](file:///e:/IG3.4_learn/SDTM-IG教学/06_发现类域/TU_肿瘤识别.md#L215-L232)
- **分类**：SAS或代码示例缺陷 ｜ **来源**：本次新发现（语义审阅-batch_08）
- **问题详情**：L215-L232 SAS 映射骨架中：(1) L227-L229 直接引用 `rfstdtc` 计算 `TUDY`，但未显式写出 `merge` `dm(keep=USUBJID RFSTDTC)` 且注释未注明 `raw_tu` 已前置关联 `DM.RFSTDTC`；(2) L220 过滤条件 `if upcase(visit) = "SCREEN" or upcase(tu_type) in ("NEW", "SPLIT");` 未覆盖第 5.1 节列出的第 3 类合法基线后新增场景（re-baseline），且若基线访视命名为 `SCREENING`/`BASELINE` 将被误删。
- **依据**：SDTMIG v3.4 TU Assumption 1（p.346-347）：基线后允许新增 TU 记录的 3 种情形为新病灶、分裂病灶及重新基线（re-baseline）。
- **修改建议**：在注释中说明 `tu_sorted` 已关联 `DM.RFSTDTC` 或补写 `merge` 逻辑；将 L220 过滤示例扩展为 `in ("SCREEN", "SCREENING", "BASELINE")` 及 `in ("NEW", "SPLIT", "REBASELINE")`，或加注提醒按方案实际访视名与 re-baseline 规则调整。

### `P3-29` RELSUB QC-3 对 BRTHDTC 直接字符串比较存在部分日期偏差

- **位置**：[08_关系与补充结构/RELSUB_受试者关系.md (L308-L310)](file:///e:/IG3.4_learn/SDTM-IG教学/08_关系与补充结构/RELSUB_受试者关系.md#L308-L310)
- **分类**：SAS或代码示例缺陷 ｜ **来源**：本次新发现（语义审阅-batch_09）
- **问题详情**：L308-L310 的 `QC-3` SQL 直接使用 `b.BRTHDTC >= c.BRTHDTC` 和 `b.BRTHDTC ne c.BRTHDTC` 做字符串比较。若遇到部分出生日期（如母亲 `'1941'` vs 子女 `'1941-05-16'` 时 `'1941' < '1941-05-16'` 会漏报异常；或双胞胎 `'1965-04'` vs `'1965-04-12'` 会误报不一致）。
- **依据**：ISO 8601 部分日期（如 `YYYY` 或 `YYYY-MM`）与完整日期（`YYYY-MM-DD`）在字典序下直接比较存在语义偏差。
- **修改建议**：增加完整日期格式校验（如仅对 10 位完整日期执行 `>=` / `ne` 比较），或在比较前截断至共同精度（`min(lengthn(b), lengthn(c))`）并在注释中提示部分日期局限。

### `P3-30` DI 文档将 AG/PR 误标为“规范/示例引用 SPDEVID”

- **位置**：[09_研究参考/DI_器械标识.md (L118)](file:///e:/IG3.4_learn/SDTM-IG教学/09_研究参考/DI_器械标识.md#L118)
- **分类**：标准规范偏差 ｜ **来源**：本次新发现（语义审阅-batch_09）
- **问题详情**：L118 表格写为：`| **Interventions** | [[AG_操作剂]] / [[PR_操作与程序]] | 规范/示例引用 SPDEVID（PDF pp. 96, 304 等） |`。写成“规范/示例引用”容易误导读者以为 `AG` 或 `PR` 的标准规范表内置了 `SPDEVID`。
- **依据**：经核查 `SDTMIG_v3.4.pdf` 中 `AG`（p.92–94）、`PR`（p.118–121）及 `OE`（p.299–301）规范表，三者均未内置 `SPDEVID` 变量；p.96 为 `AG` 章节附带的 `re.xpt` 示例引用，p.304 为 `OE` 章节附带的 `pr.xpt` 示例引用。
- **修改建议**：将“规范/示例引用”改为“示例引用（规范表未内置 `SPDEVID`）”，与上方 `Findings（示例/说明引用）` 口径保持一致。

### `P3-31` DI 文档对 IG 3.4 中 di.xpt 示例数量与页码范围表述不完整

- **位置**：[09_研究参考/DI_器械标识.md (L34, L82)](file:///e:/IG3.4_learn/SDTM-IG教学/09_研究参考/DI_器械标识.md#L34)
- **分类**：标准规范偏差 ｜ **来源**：本次新发现（语义审阅-batch_09）
- **问题详情**：L34 与 L82 表述为“v3.4 正文在 `MB` Example 3（PDF p. 263）与 `RE` Example（PDF p. 312）中给出了两份官方 `di.xpt` 示意片段”，范围过窄，遗漏了 `GF`（p.225-226，展示了 `MANUF` 参数）、`AG`（p.97）、`OE/PR`（p.304）及 `RE` p.311（含 `PEAK FLOW METER`）中的 `di.xpt` 示例。
- **依据**：实测检索 `SDTMIG_v3.4.pdf`（`_ig34_pages_tmp.json`），`di.xpt`（含 `DIPARMCD`）至少出现在 PDF p.97、p.225、p.226、p.263、p.304、p.311、p.312 共 7 个页面（覆盖 `AG`/`GF`/`MB`/`OE`/`RE` 章节）。
- **修改建议**：将“给出了两份”改为“多处给出了示意片段（如 p.97、225–226、263、304、311–312），以下摘录两份典型示例”，并可补充 `GF` p.225 中的 `MANUF` 参数以增强参考价值。

### `P3-32` CT_DM 引用 Examples 4 & 6 页码范围漏含 Example 4 起始页 p.70–71

- **位置**：[10_受控术语库/CT_DM_国家与细分种族民族.md (L174)](file:///e:/IG3.4_learn/SDTM-IG教学/10_受控术语库/CT_DM_国家与细分种族民族.md#L174)
- **分类**：格式与链接 ｜ **来源**：本次新发现（语义审阅-batch_10）
- **问题详情**：`CT_DM_国家与细分种族民族.md` L174 写“SDTMIG v3.4 Examples 4 & 6（第 72–78 页）”，实则 Example 4 正文始于 p.70（含细分种族的 CRF 表从 p.72 起），页码范围略窄。
- **依据**：`_ig34_pages_tmp.json` p.70–78（Example 4 始于 p.70）
- **修改建议**：改为“Examples 4 & 6（第 70–78 页，细分种族表见第 72–78 页）”。

### `P3-33` CT_LB 中 DDIMER 换算系数漏写 ng/mL → mg/L ×0.001

- **位置**：[10_受控术语库/CT_LB_实验室检项与单位.md (L185)](file:///e:/IG3.4_learn/SDTM-IG教学/10_受控术语库/CT_LB_实验室检项与单位.md#L185)
- **分类**：示例数据与逻辑错误 ｜ **来源**：本次新发现（语义审阅-batch_10）
- **问题详情**：`CT_LB_实验室检项与单位.md` L185（`DDIMER`）的传统单位列同时给出了 `ug/mL / ng/mL`，但换算系数列只写了 `ug/mL → mg/L ×1`，漏写 `ng/mL → mg/L ×0.001`。
- **依据**：临床单位换算完整性（`1 ng/mL = 0.001 mg/L`）
- **修改建议**：补齐为 `ug/mL → mg/L ×1；ng/mL → mg/L ×0.001`。

### `P3-34` CT_VS_EG_PE 的 EGSTRESC 表缺少 Decode 列

- **位置**：[10_受控术语库/CT_VS_EG_PE_体征心电体格.md (L221)](file:///e:/IG3.4_learn/SDTM-IG教学/10_受控术语库/CT_VS_EG_PE_体征心电体格.md#L221)
- **分类**：格式与链接 ｜ **来源**：本次新发现（语义审阅-batch_10）
- **问题详情**：`CT_VS_EG_PE_体征心电体格.md` 第 3.3 节 `EGSTRESC` 表格（含 L221 `PROLONGED QT`）缺少 `Decode` 列，与同节 `NORMABNM`/`EGMETHOD` 表头及配套 CSV 列结构不统一。
- **依据**：同文档第 3.2/3.3 节 `EGMETHOD`/`NORMABNM` 表格结构及 `VS_EG_PE_CodeLists_IG34.csv` L103
- **修改建议**：为第 3.3 节 `EGSTRESC` 表格补齐 `Decode` 列以与 CSV 保持一致。

### `P3-35` ALL_Datasets_IG34.csv 忠实沿用了 IG 3.4 §3.2.1 两处原文小瑕疵（未加注）

- **位置**：[11_Spec模板库/ALL_Datasets_IG34.csv (L43, L45)](file:///e:/IG3.4_learn/SDTM-IG教学/11_Spec模板库/ALL_Datasets_IG34.csv#L43)
- **分类**：标准规范偏差 ｜ **来源**：本次新发现（CSV深度审计）
- **问题详情**：L43（`RP`）Keys 列含 `DOMAIN`（`STUDYID, DOMAIN, USUBJID, RPTESTCD, VISITNUM`）；L45（`SC`）Structure 列末尾多出一个句号（`...per subject.`）。经核对 `_ig34_pages_tmp.json` PDF p.19 确认两者均为 IG 3.4 原文自身排印瑕疵，并非教材抄错。
- **依据**：SDTMIG v3.4 §3.2.1（PDF p.19）原表逐字核对。
- **修改建议**：实际导入 Define-XML / Spec 前可移除 `RP` Keys 中的冗余 `DOMAIN` 与 `SC` Structure 末尾句号，并在教材中略作注记。

### `P3-36` EG_Variables_IG34.csv 中 EGREFID（Core=Perm）的 Notes 写法为“推荐必填”

- **位置**：[11_Spec模板库/EG_Variables_IG34.csv (L8)](file:///e:/IG3.4_learn/SDTM-IG教学/11_Spec模板库/EG_Variables_IG34.csv#L8)
- **分类**：CSV与MD不一致 ｜ **来源**：本次新发现（CSV深度审计）
- **问题详情**：`EGREFID` 的 `Core` 属性为 `Perm`，但 `CDISC Notes` 写为“聚合结果推荐必填以关联仓库波形。逐搏结果可空。”措辞易与 `Req` 混淆。
- **依据**：SDTMIG v3.4 §6.3.3（PDF p.185–186）与 §4.1.5 Core 定义。
- **修改建议**：改为“聚合结果建议提供（非 IG Req）以关联仓库波形；逐搏结果可空。”

### `P3-37` MH_Variables_IG34.csv L26 用斜杠分隔枚举值导致 DURING/AFTER 歧义

- **位置**：[11_Spec模板库/MH_Variables_IG34.csv (L26)](file:///e:/IG3.4_learn/SDTM-IG教学/11_Spec模板库/MH_Variables_IG34.csv#L26)
- **分类**：受控术语与编码 ｜ **来源**：本次新发现（语义审阅-batch_04）
- **问题详情**：`MH_Variables_IG34.csv` L26（`MHENRF` Notes）写成 `"仅允许 BEFORE/DURING/DURING/AFTER/AFTER/UNKNOWN"`，用 `/` 作为枚举分隔符时与合法值 `DURING/AFTER` 自身包含的 `/` 混淆，极易被读成 6 个项或误读 `DURING`、`AFTER` 重复。
- **依据**：受控术语可读性与解析准确性（SDTMIG v3.4 §4.4.7 STENRF）
- **修改建议**：改用顿号或逗号加引号明确分隔：`"仅允许 'BEFORE'、'DURING'、'DURING/AFTER'、'AFTER'、'UNKNOWN'"`。

---

## 7. 附录：全部 160 个文件逐文件审阅台账

> 覆盖 `SDTM-IG教学/` 下全部 **86 篇 Markdown + 74 份 CSV = 160 个文件**。对于未检出单条缺陷的 CSV 文件，同时注明其自动审计/深度专项审计结果（如 BOM、枚举、B01–B03、非单一 Origin 提示行数、通配符行数等）。

### 7.1 全部 86 篇 Markdown 文件台账

| # | 文件路径 | 状态 | 关联问题编号 |
|---:|---|---|---|
| 1 | [00_SDTM教程总索引.md](file:///e:/IG3.4_learn/SDTM-IG教学/00_SDTM教程总索引.md) | 发现问题 | `P2-01`、`P3-01` |
| 2 | [01_基础/01_SDTM是什么.md](file:///e:/IG3.4_learn/SDTM-IG教学/01_基础/01_SDTM是什么.md) | 发现问题 | `P3-02` |
| 3 | [01_基础/02_IG_Model_CT_DefineXML的关系.md](file:///e:/IG3.4_learn/SDTM-IG教学/01_基础/02_IG_Model_CT_DefineXML的关系.md) | 发现问题 | `P2-02` |
| 4 | [01_基础/03_域的分类与数据集结构.md](file:///e:/IG3.4_learn/SDTM-IG教学/01_基础/03_域的分类与数据集结构.md) | 审阅通过 | — |
| 5 | [01_基础/04_变量角色与Core属性.md](file:///e:/IG3.4_learn/SDTM-IG教学/01_基础/04_变量角色与Core属性.md) | 审阅通过 | — |
| 6 | [01_基础/05_变量命名与派生规则.md](file:///e:/IG3.4_learn/SDTM-IG教学/01_基础/05_变量命名与派生规则.md) | 发现问题 | `P1-01` |
| 7 | [01_基础/06_日期时间与ISO8601.md](file:///e:/IG3.4_learn/SDTM-IG教学/01_基础/06_日期时间与ISO8601.md) | 发现问题 | `P2-03`、`P2-04` |
| 8 | [01_基础/07_受控术语与编码.md](file:///e:/IG3.4_learn/SDTM-IG教学/01_基础/07_受控术语与编码.md) | 发现问题 | `P3-03` |
| 9 | [01_基础/08_关系结构总览_SUPP_RELREC_POOLDEF.md](file:///e:/IG3.4_learn/SDTM-IG教学/01_基础/08_关系结构总览_SUPP_RELREC_POOLDEF.md) | 发现问题 | `P0-01`、`P2-05` |
| 10 | [01_基础/09_DefineXML与Pinnacle21.md](file:///e:/IG3.4_learn/SDTM-IG教学/01_基础/09_DefineXML与Pinnacle21.md) | 发现问题 | `P0-02`、`P2-06` |
| 11 | [01_基础/10_版本差异_v3.3与v3.4.md](file:///e:/IG3.4_learn/SDTM-IG教学/01_基础/10_版本差异_v3.3与v3.4.md) | 发现问题 | `P1-02` |
| 12 | [02_特殊用途域/CO_评论.md](file:///e:/IG3.4_learn/SDTM-IG教学/02_特殊用途域/CO_评论.md) | 发现问题 | `P2-07` |
| 13 | [02_特殊用途域/DM_人口学.md](file:///e:/IG3.4_learn/SDTM-IG教学/02_特殊用途域/DM_人口学.md) | 发现问题 | `P2-08`、`P2-09`、`P2-10`、`P3-04` |
| 14 | [02_特殊用途域/SE_受试者元素.md](file:///e:/IG3.4_learn/SDTM-IG教学/02_特殊用途域/SE_受试者元素.md) | 发现问题 | `P0-03`、`P2-11` |
| 15 | [02_特殊用途域/SM_受试者疾病里程碑.md](file:///e:/IG3.4_learn/SDTM-IG教学/02_特殊用途域/SM_受试者疾病里程碑.md) | 发现问题 | `P2-12`、`P2-13` |
| 16 | [02_特殊用途域/SV_受试者访视.md](file:///e:/IG3.4_learn/SDTM-IG教学/02_特殊用途域/SV_受试者访视.md) | 发现问题 | `P0-04`、`P2-14`、`P2-15`、`P3-05` |
| 17 | [03_试验设计域/TA_试验臂.md](file:///e:/IG3.4_learn/SDTM-IG教学/03_试验设计域/TA_试验臂.md) | 审阅通过 | — |
| 18 | [03_试验设计域/TD_试验疾病评估.md](file:///e:/IG3.4_learn/SDTM-IG教学/03_试验设计域/TD_试验疾病评估.md) | 发现问题 | `P3-06` |
| 19 | [03_试验设计域/TE_试验元素.md](file:///e:/IG3.4_learn/SDTM-IG教学/03_试验设计域/TE_试验元素.md) | 审阅通过 | — |
| 20 | [03_试验设计域/TI_入排标准.md](file:///e:/IG3.4_learn/SDTM-IG教学/03_试验设计域/TI_入排标准.md) | 发现问题 | `P1-03` |
| 21 | [03_试验设计域/TM_试验疾病里程碑.md](file:///e:/IG3.4_learn/SDTM-IG教学/03_试验设计域/TM_试验疾病里程碑.md) | 发现问题 | `P2-16`、`P3-07` |
| 22 | [03_试验设计域/TS_试验汇总.md](file:///e:/IG3.4_learn/SDTM-IG教学/03_试验设计域/TS_试验汇总.md) | 发现问题 | `P2-17` |
| 23 | [03_试验设计域/TV_试验访视.md](file:///e:/IG3.4_learn/SDTM-IG教学/03_试验设计域/TV_试验访视.md) | 审阅通过 | — |
| 24 | [04_干预类域/AG_操作剂.md](file:///e:/IG3.4_learn/SDTM-IG教学/04_干预类域/AG_操作剂.md) | 发现问题 | `P0-05`、`P2-18`、`P2-20`、`P3-08` |
| 25 | [04_干预类域/CM_合并用药.md](file:///e:/IG3.4_learn/SDTM-IG教学/04_干预类域/CM_合并用药.md) | 发现问题 | `P1-04`、`P2-19`、`P2-20`、`P3-08` |
| 26 | [04_干预类域/EC_按收集方式记录的暴露.md](file:///e:/IG3.4_learn/SDTM-IG教学/04_干预类域/EC_按收集方式记录的暴露.md) | 发现问题 | `P0-06`、`P2-20`、`P2-21` |
| 27 | [04_干预类域/EX_暴露.md](file:///e:/IG3.4_learn/SDTM-IG教学/04_干预类域/EX_暴露.md) | 发现问题 | `P0-07`、`P2-20`、`P2-22` |
| 28 | [04_干预类域/ML_餐食.md](file:///e:/IG3.4_learn/SDTM-IG教学/04_干预类域/ML_餐食.md) | 发现问题 | `P1-05`、`P2-20` |
| 29 | [04_干预类域/PR_操作与程序.md](file:///e:/IG3.4_learn/SDTM-IG教学/04_干预类域/PR_操作与程序.md) | 发现问题 | `P2-20`、`P3-08` |
| 30 | [04_干预类域/SU_物质使用.md](file:///e:/IG3.4_learn/SDTM-IG教学/04_干预类域/SU_物质使用.md) | 发现问题 | `P2-20`、`P2-23`、`P3-08`、`P3-09` |
| 31 | [05_事件类域/AE_不良事件.md](file:///e:/IG3.4_learn/SDTM-IG教学/05_事件类域/AE_不良事件.md) | 发现问题 | `P1-06`、`P2-24`、`P2-25`、`P2-26`、`P3-10`、`P3-11` |
| 32 | [05_事件类域/BE_生物样本事件.md](file:///e:/IG3.4_learn/SDTM-IG教学/05_事件类域/BE_生物样本事件.md) | 发现问题 | `P1-06`、`P3-11` |
| 33 | [05_事件类域/CE_临床事件.md](file:///e:/IG3.4_learn/SDTM-IG教学/05_事件类域/CE_临床事件.md) | 发现问题 | `P1-06`、`P1-07`、`P2-27`、`P3-11` |
| 34 | [05_事件类域/DS_处置.md](file:///e:/IG3.4_learn/SDTM-IG教学/05_事件类域/DS_处置.md) | 发现问题 | `P1-06`、`P2-28`、`P3-11` |
| 35 | [05_事件类域/DV_方案偏离.md](file:///e:/IG3.4_learn/SDTM-IG教学/05_事件类域/DV_方案偏离.md) | 发现问题 | `P1-06`、`P2-29`、`P2-30`、`P2-31`、`P3-11`、`P3-12` |
| 36 | [05_事件类域/HO_医疗接触.md](file:///e:/IG3.4_learn/SDTM-IG教学/05_事件类域/HO_医疗接触.md) | 发现问题 | `P1-06`、`P2-32`、`P3-12` |
| 37 | [05_事件类域/MH_病史.md](file:///e:/IG3.4_learn/SDTM-IG教学/05_事件类域/MH_病史.md) | 发现问题 | `P1-06`、`P1-08`、`P2-33`、`P2-34`、`P3-11`、`P3-12` |
| 38 | [06_发现类域/BS_生物样本发现.md](file:///e:/IG3.4_learn/SDTM-IG教学/06_发现类域/BS_生物样本发现.md) | 发现问题 | `P0-08`、`P1-09`、`P1-10` |
| 39 | [06_发现类域/CP_细胞表型发现.md](file:///e:/IG3.4_learn/SDTM-IG教学/06_发现类域/CP_细胞表型发现.md) | 发现问题 | `P1-11`、`P1-12`、`P2-35`、`P3-13` |
| 40 | [06_发现类域/CV_心血管系统发现.md](file:///e:/IG3.4_learn/SDTM-IG教学/06_发现类域/CV_心血管系统发现.md) | 发现问题 | `P0-09`、`P1-13`、`P2-36`、`P2-37`、`P3-14` |
| 41 | [06_发现类域/DA_药物计数.md](file:///e:/IG3.4_learn/SDTM-IG教学/06_发现类域/DA_药物计数.md) | 发现问题 | `P1-14`、`P3-15` |
| 42 | [06_发现类域/DD_死亡详情.md](file:///e:/IG3.4_learn/SDTM-IG教学/06_发现类域/DD_死亡详情.md) | 发现问题 | `P1-15` |
| 43 | [06_发现类域/EG_心电图检查.md](file:///e:/IG3.4_learn/SDTM-IG教学/06_发现类域/EG_心电图检查.md) | 发现问题 | `P0-10`、`P2-38`、`P3-16` |
| 44 | [06_发现类域/FT_功能测试.md](file:///e:/IG3.4_learn/SDTM-IG教学/06_发现类域/FT_功能测试.md) | 发现问题 | `P0-11`、`P1-16`、`P3-17`、`P3-18` |
| 45 | [06_发现类域/GF_基因组学发现.md](file:///e:/IG3.4_learn/SDTM-IG教学/06_发现类域/GF_基因组学发现.md) | 发现问题 | `P1-17`、`P1-18`、`P1-19`、`P1-20`、`P2-39`、`P3-19` |
| 46 | [06_发现类域/IE_未满足入排标准.md](file:///e:/IG3.4_learn/SDTM-IG教学/06_发现类域/IE_未满足入排标准.md) | 发现问题 | `P2-40`、`P3-20` |
| 47 | [06_发现类域/IS_免疫原性样本评估.md](file:///e:/IG3.4_learn/SDTM-IG教学/06_发现类域/IS_免疫原性样本评估.md) | 发现问题 | `P2-41`、`P2-42`、`P3-21` |
| 48 | [06_发现类域/LB_实验室检查.md](file:///e:/IG3.4_learn/SDTM-IG教学/06_发现类域/LB_实验室检查.md) | 发现问题 | `P0-12`、`P1-21`、`P2-43`、`P2-44` |
| 49 | [06_发现类域/MB_微生物学样本.md](file:///e:/IG3.4_learn/SDTM-IG教学/06_发现类域/MB_微生物学样本.md) | 发现问题 | `P3-22` |
| 50 | [06_发现类域/MI_显微镜发现.md](file:///e:/IG3.4_learn/SDTM-IG教学/06_发现类域/MI_显微镜发现.md) | 发现问题 | `P0-13`、`P2-45` |
| 51 | [06_发现类域/MK_肌肉骨骼系统发现.md](file:///e:/IG3.4_learn/SDTM-IG教学/06_发现类域/MK_肌肉骨骼系统发现.md) | 发现问题 | `P0-14` |
| 52 | [06_发现类域/MO_形态学.md](file:///e:/IG3.4_learn/SDTM-IG教学/06_发现类域/MO_形态学.md) | 发现问题 | `P2-46` |
| 53 | [06_发现类域/MS_微生物药敏.md](file:///e:/IG3.4_learn/SDTM-IG教学/06_发现类域/MS_微生物药敏.md) | 发现问题 | `P3-22` |
| 54 | [06_发现类域/NV_神经系统发现.md](file:///e:/IG3.4_learn/SDTM-IG教学/06_发现类域/NV_神经系统发现.md) | 发现问题 | `P1-22` |
| 55 | [06_发现类域/OE_眼科检查.md](file:///e:/IG3.4_learn/SDTM-IG教学/06_发现类域/OE_眼科检查.md) | 发现问题 | `P1-23` |
| 56 | [06_发现类域/PC_药代动力学浓度.md](file:///e:/IG3.4_learn/SDTM-IG教学/06_发现类域/PC_药代动力学浓度.md) | 发现问题 | `P1-24`、`P1-25`、`P2-47`、`P2-48`、`P3-23` |
| 57 | [06_发现类域/PE_体格检查.md](file:///e:/IG3.4_learn/SDTM-IG教学/06_发现类域/PE_体格检查.md) | 发现问题 | `P1-26`、`P3-24` |
| 58 | [06_发现类域/PP_药代动力学参数.md](file:///e:/IG3.4_learn/SDTM-IG教学/06_发现类域/PP_药代动力学参数.md) | 发现问题 | `P1-27`、`P2-49`、`P2-50`、`P2-51`、`P2-52` |
| 59 | [06_发现类域/QS_问卷.md](file:///e:/IG3.4_learn/SDTM-IG教学/06_发现类域/QS_问卷.md) | 审阅通过 | — |
| 60 | [06_发现类域/RE_呼吸系统发现.md](file:///e:/IG3.4_learn/SDTM-IG教学/06_发现类域/RE_呼吸系统发现.md) | 发现问题 | `P1-28`、`P3-25` |
| 61 | [06_发现类域/RP_生殖系统发现.md](file:///e:/IG3.4_learn/SDTM-IG教学/06_发现类域/RP_生殖系统发现.md) | 审阅通过 | — |
| 62 | [06_发现类域/RS_疾病反应与临床分类.md](file:///e:/IG3.4_learn/SDTM-IG教学/06_发现类域/RS_疾病反应与临床分类.md) | 发现问题 | `P3-26`、`P3-27` |
| 63 | [06_发现类域/SC_受试者特征.md](file:///e:/IG3.4_learn/SDTM-IG教学/06_发现类域/SC_受试者特征.md) | 发现问题 | `P2-53` |
| 64 | [06_发现类域/SS_受试者状态.md](file:///e:/IG3.4_learn/SDTM-IG教学/06_发现类域/SS_受试者状态.md) | 审阅通过 | — |
| 65 | [06_发现类域/TR_肿瘤结果.md](file:///e:/IG3.4_learn/SDTM-IG教学/06_发现类域/TR_肿瘤结果.md) | 发现问题 | `P2-54` |
| 66 | [06_发现类域/TU_肿瘤识别.md](file:///e:/IG3.4_learn/SDTM-IG教学/06_发现类域/TU_肿瘤识别.md) | 发现问题 | `P3-28` |
| 67 | [06_发现类域/UR_泌尿系统发现.md](file:///e:/IG3.4_learn/SDTM-IG教学/06_发现类域/UR_泌尿系统发现.md) | 审阅通过 | — |
| 68 | [06_发现类域/VS_生命体征.md](file:///e:/IG3.4_learn/SDTM-IG教学/06_发现类域/VS_生命体征.md) | 发现问题 | `P1-29`、`P1-30`、`P2-55` |
| 69 | [07_发现类About/FA_发现类About总论.md](file:///e:/IG3.4_learn/SDTM-IG教学/07_发现类About/FA_发现类About总论.md) | 发现问题 | `P0-15`、`P1-31`、`P2-56` |
| 70 | [07_发现类About/SR_皮肤反应.md](file:///e:/IG3.4_learn/SDTM-IG教学/07_发现类About/SR_皮肤反应.md) | 发现问题 | `P1-32` |
| 71 | [08_关系与补充结构/POOLDEF_池定义.md](file:///e:/IG3.4_learn/SDTM-IG教学/08_关系与补充结构/POOLDEF_池定义.md) | 审阅通过 | — |
| 72 | [08_关系与补充结构/RELREC_记录关系.md](file:///e:/IG3.4_learn/SDTM-IG教学/08_关系与补充结构/RELREC_记录关系.md) | 发现问题 | `P0-16` |
| 73 | [08_关系与补充结构/RELSPEC_相关样本_v3.4.md](file:///e:/IG3.4_learn/SDTM-IG教学/08_关系与补充结构/RELSPEC_相关样本_v3.4.md) | 发现问题 | `P2-57` |
| 74 | [08_关系与补充结构/RELSUB_受试者关系.md](file:///e:/IG3.4_learn/SDTM-IG教学/08_关系与补充结构/RELSUB_受试者关系.md) | 发现问题 | `P2-58`、`P3-29` |
| 75 | [08_关系与补充结构/SUPP_补充限定.md](file:///e:/IG3.4_learn/SDTM-IG教学/08_关系与补充结构/SUPP_补充限定.md) | 发现问题 | `P0-17`、`P0-18`、`P2-59` |
| 76 | [09_研究参考/DI_器械标识.md](file:///e:/IG3.4_learn/SDTM-IG教学/09_研究参考/DI_器械标识.md) | 发现问题 | `P3-30`、`P3-31` |
| 77 | [09_研究参考/OI_非宿主生物标识.md](file:///e:/IG3.4_learn/SDTM-IG教学/09_研究参考/OI_非宿主生物标识.md) | 发现问题 | `P2-60` |
| 78 | [09_研究参考/PB_药物基因组生物标志物标识.md](file:///e:/IG3.4_learn/SDTM-IG教学/09_研究参考/PB_药物基因组生物标志物标识.md) | 审阅通过 | — |
| 79 | [10_受控术语库/CT_DM_国家与细分种族民族.md](file:///e:/IG3.4_learn/SDTM-IG教学/10_受控术语库/CT_DM_国家与细分种族民族.md) | 发现问题 | `P3-32` |
| 80 | [10_受控术语库/CT_LB_实验室检项与单位.md](file:///e:/IG3.4_learn/SDTM-IG教学/10_受控术语库/CT_LB_实验室检项与单位.md) | 发现问题 | `P1-33`、`P1-34`、`P1-35`、`P2-61`、`P2-62`、`P3-33` |
| 81 | [10_受控术语库/CT_TS_试验汇总参数.md](file:///e:/IG3.4_learn/SDTM-IG教学/10_受控术语库/CT_TS_试验汇总参数.md) | 发现问题 | `P2-63`、`P2-64` |
| 82 | [10_受控术语库/CT_VS_EG_PE_体征心电体格.md](file:///e:/IG3.4_learn/SDTM-IG教学/10_受控术语库/CT_VS_EG_PE_体征心电体格.md) | 发现问题 | `P1-39`、`P2-65`、`P3-34` |
| 83 | [10_受控术语库/CT_事件类_AE与DS受控术语.md](file:///e:/IG3.4_learn/SDTM-IG教学/10_受控术语库/CT_事件类_AE与DS受控术语.md) | 发现问题 | `P1-36`、`P2-66` |
| 84 | [10_受控术语库/CT_干预类_给药途径频次剂型.md](file:///e:/IG3.4_learn/SDTM-IG教学/10_受控术语库/CT_干预类_给药途径频次剂型.md) | 发现问题 | `P2-67` |
| 85 | [10_受控术语库/CT_肿瘤与疗效_TU_TR_RS.md](file:///e:/IG3.4_learn/SDTM-IG教学/10_受控术语库/CT_肿瘤与疗效_TU_TR_RS.md) | 发现问题 | `P2-68` |
| 86 | [10_受控术语库/CT_通用_基础受控术语.md](file:///e:/IG3.4_learn/SDTM-IG教学/10_受控术语库/CT_通用_基础受控术语.md) | 发现问题 | `P1-37`、`P1-38` |

**Markdown 小计**：共 86 篇 — 审阅通过 **11** 篇，发现问题 **75** 篇。

### 7.2 全部 74 份 CSV 模板台账

| # | 文件路径 | 类型 | 数据行数 | 状态 | 关联问题编号 / 专项提示 |
|---:|---|---|---:|---|---|
| 1 | [11_Spec模板库/AE_DS_CodeLists_IG34.csv](file:///e:/IG3.4_learn/SDTM-IG教学/11_Spec模板库/AE_DS_CodeLists_IG34.csv) | 代码表 | 71 | 审阅通过 | 多目标/通配符 18行 |
| 2 | [11_Spec模板库/AE_Variables_IG34.csv](file:///e:/IG3.4_learn/SDTM-IG教学/11_Spec模板库/AE_Variables_IG34.csv) | 变量模板 | 63 | 审阅通过 | 追加行置于表尾(需按Order排序)，非单一Origin 41行 |
| 3 | [11_Spec模板库/AG_Variables_IG34.csv](file:///e:/IG3.4_learn/SDTM-IG教学/11_Spec模板库/AG_Variables_IG34.csv) | 变量模板 | 45 | 审阅通过 | 追加行置于表尾(需按Order排序)，非单一Origin 36行 |
| 4 | [11_Spec模板库/ALL_Datasets_IG34.csv](file:///e:/IG3.4_learn/SDTM-IG教学/11_Spec模板库/ALL_Datasets_IG34.csv) | 数据集总表 | 63 | 发现问题 | `P3-35` |
| 5 | [11_Spec模板库/BE_Variables_IG34.csv](file:///e:/IG3.4_learn/SDTM-IG教学/11_Spec模板库/BE_Variables_IG34.csv) | 变量模板 | 25 | 审阅通过 | 非单一Origin 17行 |
| 6 | [11_Spec模板库/BS_Variables_IG34.csv](file:///e:/IG3.4_learn/SDTM-IG教学/11_Spec模板库/BS_Variables_IG34.csv) | 变量模板 | 39 | 审阅通过 | 追加行置于表尾(需按Order排序)，非单一Origin 26行 |
| 7 | [11_Spec模板库/CE_Variables_IG34.csv](file:///e:/IG3.4_learn/SDTM-IG教学/11_Spec模板库/CE_Variables_IG34.csv) | 变量模板 | 36 | 发现问题 | `P2-69`；追加行置于表尾(需按Order排序)，非单一Origin 24行 |
| 8 | [11_Spec模板库/CM_Variables_IG34.csv](file:///e:/IG3.4_learn/SDTM-IG教学/11_Spec模板库/CM_Variables_IG34.csv) | 变量模板 | 47 | 审阅通过 | 追加行置于表尾(需按Order排序)，非单一Origin 37行 |
| 9 | [11_Spec模板库/CO_Variables_IG34.csv](file:///e:/IG3.4_learn/SDTM-IG教学/11_Spec模板库/CO_Variables_IG34.csv) | 变量模板 | 17 | 审阅通过 | 追加行置于表尾(需按Order排序)，非单一Origin 11行 |
| 10 | [11_Spec模板库/CP_Variables_IG34.csv](file:///e:/IG3.4_learn/SDTM-IG教学/11_Spec模板库/CP_Variables_IG34.csv) | 变量模板 | 63 | 审阅通过 | 追加行置于表尾(需按Order排序)，非单一Origin 48行 |
| 11 | [11_Spec模板库/CV_Variables_IG34.csv](file:///e:/IG3.4_learn/SDTM-IG教学/11_Spec模板库/CV_Variables_IG34.csv) | 变量模板 | 42 | 审阅通过 | 非单一Origin 27行 |
| 12 | [11_Spec模板库/DA_Variables_IG34.csv](file:///e:/IG3.4_learn/SDTM-IG教学/11_Spec模板库/DA_Variables_IG34.csv) | 变量模板 | 27 | 审阅通过 | 非单一Origin 18行 |
| 13 | [11_Spec模板库/DD_Variables_IG34.csv](file:///e:/IG3.4_learn/SDTM-IG教学/11_Spec模板库/DD_Variables_IG34.csv) | 变量模板 | 12 | 审阅通过 | 非单一Origin 7行 |
| 14 | [11_Spec模板库/DM_CodeLists_IG34.csv](file:///e:/IG3.4_learn/SDTM-IG教学/11_Spec模板库/DM_CodeLists_IG34.csv) | 代码表 | 31 | 审阅通过 | — |
| 15 | [11_Spec模板库/DM_Variables_IG34.csv](file:///e:/IG3.4_learn/SDTM-IG教学/11_Spec模板库/DM_Variables_IG34.csv) | 变量模板 | 36 | 审阅通过 | 追加行置于表尾(需按Order排序)，非单一Origin 23行 |
| 16 | [11_Spec模板库/DS_Variables_IG34.csv](file:///e:/IG3.4_learn/SDTM-IG教学/11_Spec模板库/DS_Variables_IG34.csv) | 变量模板 | 17 | 审阅通过 | 追加行置于表尾(需按Order排序)，非单一Origin 10行 |
| 17 | [11_Spec模板库/DV_Variables_IG34.csv](file:///e:/IG3.4_learn/SDTM-IG教学/11_Spec模板库/DV_Variables_IG34.csv) | 变量模板 | 18 | 审阅通过 | 追加行置于表尾(需按Order排序)，非单一Origin 9行 |
| 18 | [11_Spec模板库/EC_Variables_IG34.csv](file:///e:/IG3.4_learn/SDTM-IG教学/11_Spec模板库/EC_Variables_IG34.csv) | 变量模板 | 50 | 发现问题 | `P2-70`；追加行置于表尾(需按Order排序)，非单一Origin 40行 |
| 19 | [11_Spec模板库/EG_Variables_IG34.csv](file:///e:/IG3.4_learn/SDTM-IG教学/11_Spec模板库/EG_Variables_IG34.csv) | 变量模板 | 47 | 发现问题 | `P3-36`；追加行置于表尾(需按Order排序)，非单一Origin 32行 |
| 20 | [11_Spec模板库/EX_CM_CodeLists_IG34.csv](file:///e:/IG3.4_learn/SDTM-IG教学/11_Spec模板库/EX_CM_CodeLists_IG34.csv) | 代码表 | 116 | 审阅通过 | 多目标/通配符 112行 |
| 21 | [11_Spec模板库/EX_Variables_IG34.csv](file:///e:/IG3.4_learn/SDTM-IG教学/11_Spec模板库/EX_Variables_IG34.csv) | 变量模板 | 40 | 审阅通过 | 追加行置于表尾(需按Order排序)，非单一Origin 30行 |
| 22 | [11_Spec模板库/FA_Variables_IG34.csv](file:///e:/IG3.4_learn/SDTM-IG教学/11_Spec模板库/FA_Variables_IG34.csv) | 变量模板 | 40 | 审阅通过 | 追加行置于表尾(需按Order排序)，非单一Origin 22行 |
| 23 | [11_Spec模板库/FT_Variables_IG34.csv](file:///e:/IG3.4_learn/SDTM-IG教学/11_Spec模板库/FT_Variables_IG34.csv) | 变量模板 | 38 | 审阅通过 | 非单一Origin 28行 |
| 24 | [11_Spec模板库/GF_Variables_IG34.csv](file:///e:/IG3.4_learn/SDTM-IG教学/11_Spec模板库/GF_Variables_IG34.csv) | 变量模板 | 57 | 审阅通过 | 非单一Origin 46行 |
| 25 | [11_Spec模板库/HO_Variables_IG34.csv](file:///e:/IG3.4_learn/SDTM-IG教学/11_Spec模板库/HO_Variables_IG34.csv) | 变量模板 | 29 | 审阅通过 | 追加行置于表尾(需按Order排序)，非单一Origin 19行 |
| 26 | [11_Spec模板库/IE_Variables_IG34.csv](file:///e:/IG3.4_learn/SDTM-IG教学/11_Spec模板库/IE_Variables_IG34.csv) | 变量模板 | 18 | 审阅通过 | 非单一Origin 11行 |
| 27 | [11_Spec模板库/IS_CodeLists_IG34.csv](file:///e:/IG3.4_learn/SDTM-IG教学/11_Spec模板库/IS_CodeLists_IG34.csv) | 代码表 | 74 | 审阅通过 | 多目标/通配符 21行 |
| 28 | [11_Spec模板库/IS_Variables_IG34.csv](file:///e:/IG3.4_learn/SDTM-IG教学/11_Spec模板库/IS_Variables_IG34.csv) | 变量模板 | 54 | 审阅通过 | 非单一Origin 42行 |
| 29 | [11_Spec模板库/LB_CodeLists_IG34.csv](file:///e:/IG3.4_learn/SDTM-IG教学/11_Spec模板库/LB_CodeLists_IG34.csv) | 代码表 | 265 | 审阅通过 | 多目标/通配符 161行 |
| 30 | [11_Spec模板库/LB_Variables_IG34.csv](file:///e:/IG3.4_learn/SDTM-IG教学/11_Spec模板库/LB_Variables_IG34.csv) | 变量模板 | 64 | 审阅通过 | 追加行置于表尾(需按Order排序)，非单一Origin 50行 |
| 31 | [11_Spec模板库/MB_Variables_IG34.csv](file:///e:/IG3.4_learn/SDTM-IG教学/11_Spec模板库/MB_Variables_IG34.csv) | 变量模板 | 50 | 审阅通过 | 追加行置于表尾(需按Order排序)，非单一Origin 31行 |
| 32 | [11_Spec模板库/MH_Variables_IG34.csv](file:///e:/IG3.4_learn/SDTM-IG教学/11_Spec模板库/MH_Variables_IG34.csv) | 变量模板 | 39 | 发现问题 | `P3-37`；追加行置于表尾(需按Order排序)，非单一Origin 20行 |
| 33 | [11_Spec模板库/MI_Variables_IG34.csv](file:///e:/IG3.4_learn/SDTM-IG教学/11_Spec模板库/MI_Variables_IG34.csv) | 变量模板 | 38 | 审阅通过 | 追加行置于表尾(需按Order排序)，非单一Origin 23行 |
| 34 | [11_Spec模板库/MK_Variables_IG34.csv](file:///e:/IG3.4_learn/SDTM-IG教学/11_Spec模板库/MK_Variables_IG34.csv) | 变量模板 | 43 | 审阅通过 | 追加行置于表尾(需按Order排序)，非单一Origin 28行 |
| 35 | [11_Spec模板库/ML_Variables_IG34.csv](file:///e:/IG3.4_learn/SDTM-IG教学/11_Spec模板库/ML_Variables_IG34.csv) | 变量模板 | 42 | 发现问题 | `P2-71`；追加行置于表尾(需按Order排序)，非单一Origin 33行 |
| 36 | [11_Spec模板库/MS_Variables_IG34.csv](file:///e:/IG3.4_learn/SDTM-IG教学/11_Spec模板库/MS_Variables_IG34.csv) | 变量模板 | 63 | 审阅通过 | 追加行置于表尾(需按Order排序)，非单一Origin 44行 |
| 37 | [11_Spec模板库/NV_Variables_IG34.csv](file:///e:/IG3.4_learn/SDTM-IG教学/11_Spec模板库/NV_Variables_IG34.csv) | 变量模板 | 46 | 审阅通过 | 追加行置于表尾(需按Order排序)，非单一Origin 31行 |
| 38 | [11_Spec模板库/OE_Variables_IG34.csv](file:///e:/IG3.4_learn/SDTM-IG教学/11_Spec模板库/OE_Variables_IG34.csv) | 变量模板 | 53 | 审阅通过 | 追加行置于表尾(需按Order排序)，非单一Origin 38行 |
| 39 | [11_Spec模板库/OI_Variables_IG34.csv](file:///e:/IG3.4_learn/SDTM-IG教学/11_Spec模板库/OI_Variables_IG34.csv) | 变量模板 | 7 | 审阅通过 | 非单一Origin 2行 |
| 40 | [11_Spec模板库/PC_PP_CodeLists_IG34.csv](file:///e:/IG3.4_learn/SDTM-IG教学/11_Spec模板库/PC_PP_CodeLists_IG34.csv) | 代码表 | 84 | 审阅通过 | 多目标/通配符 69行 |
| 41 | [11_Spec模板库/PC_Variables_IG34.csv](file:///e:/IG3.4_learn/SDTM-IG教学/11_Spec模板库/PC_Variables_IG34.csv) | 变量模板 | 44 | 发现问题 | `P2-72`；追加行置于表尾(需按Order排序)，非单一Origin 30行 |
| 42 | [11_Spec模板库/PE_Variables_IG34.csv](file:///e:/IG3.4_learn/SDTM-IG教学/11_Spec模板库/PE_Variables_IG34.csv) | 变量模板 | 30 | 审阅通过 | 非单一Origin 19行 |
| 43 | [11_Spec模板库/PP_Variables_IG34.csv](file:///e:/IG3.4_learn/SDTM-IG教学/11_Spec模板库/PP_Variables_IG34.csv) | 变量模板 | 29 | 审阅通过 | 追加行置于表尾(需按Order排序)，非单一Origin 19行 |
| 44 | [11_Spec模板库/PR_Variables_IG34.csv](file:///e:/IG3.4_learn/SDTM-IG教学/11_Spec模板库/PR_Variables_IG34.csv) | 变量模板 | 50 | 发现问题 | `P2-73`；追加行置于表尾(需按Order排序)，非单一Origin 42行 |
| 45 | [11_Spec模板库/QS_Variables_IG34.csv](file:///e:/IG3.4_learn/SDTM-IG教学/11_Spec模板库/QS_Variables_IG34.csv) | 变量模板 | 35 | 审阅通过 | 非单一Origin 25行 |
| 46 | [11_Spec模板库/RELREC_Variables_IG34.csv](file:///e:/IG3.4_learn/SDTM-IG教学/11_Spec模板库/RELREC_Variables_IG34.csv) | 变量模板 | 7 | 审阅通过 | 非单一Origin 1行 |
| 47 | [11_Spec模板库/RELSPEC_Variables_IG34.csv](file:///e:/IG3.4_learn/SDTM-IG教学/11_Spec模板库/RELSPEC_Variables_IG34.csv) | 变量模板 | 6 | 审阅通过 | 非单一Origin 4行 |
| 48 | [11_Spec模板库/RELSUB_Variables_IG34.csv](file:///e:/IG3.4_learn/SDTM-IG教学/11_Spec模板库/RELSUB_Variables_IG34.csv) | 变量模板 | 5 | 审阅通过 | 非单一Origin 2行 |
| 49 | [11_Spec模板库/RE_Variables_IG34.csv](file:///e:/IG3.4_learn/SDTM-IG教学/11_Spec模板库/RE_Variables_IG34.csv) | 变量模板 | 47 | 审阅通过 | 非单一Origin 30行 |
| 50 | [11_Spec模板库/RP_Variables_IG34.csv](file:///e:/IG3.4_learn/SDTM-IG教学/11_Spec模板库/RP_Variables_IG34.csv) | 变量模板 | 36 | 审阅通过 | 非单一Origin 21行 |
| 51 | [11_Spec模板库/RS_Variables_IG34.csv](file:///e:/IG3.4_learn/SDTM-IG教学/11_Spec模板库/RS_Variables_IG34.csv) | 变量模板 | 46 | 审阅通过 | 非单一Origin 37行 |
| 52 | [11_Spec模板库/SC_Variables_IG34.csv](file:///e:/IG3.4_learn/SDTM-IG教学/11_Spec模板库/SC_Variables_IG34.csv) | 变量模板 | 25 | 审阅通过 | 非单一Origin 17行 |
| 53 | [11_Spec模板库/SE_Variables_IG34.csv](file:///e:/IG3.4_learn/SDTM-IG教学/11_Spec模板库/SE_Variables_IG34.csv) | 变量模板 | 17 | 审阅通过 | 追加行置于表尾(需按Order排序)，非单一Origin 9行 |
| 54 | [11_Spec模板库/SM_Variables_IG34.csv](file:///e:/IG3.4_learn/SDTM-IG教学/11_Spec模板库/SM_Variables_IG34.csv) | 变量模板 | 10 | 审阅通过 | 非单一Origin 2行 |
| 55 | [11_Spec模板库/SR_Variables_IG34.csv](file:///e:/IG3.4_learn/SDTM-IG教学/11_Spec模板库/SR_Variables_IG34.csv) | 变量模板 | 43 | 审阅通过 | 追加行置于表尾(需按Order排序)，非单一Origin 25行 |
| 56 | [11_Spec模板库/SS_Variables_IG34.csv](file:///e:/IG3.4_learn/SDTM-IG教学/11_Spec模板库/SS_Variables_IG34.csv) | 变量模板 | 22 | 审阅通过 | 非单一Origin 15行 |
| 57 | [11_Spec模板库/SUPP_Variables_IG34.csv](file:///e:/IG3.4_learn/SDTM-IG教学/11_Spec模板库/SUPP_Variables_IG34.csv) | 变量模板 | 10 | 审阅通过 | 非单一Origin 2行 |
| 58 | [11_Spec模板库/SU_Variables_IG34.csv](file:///e:/IG3.4_learn/SDTM-IG教学/11_Spec模板库/SU_Variables_IG34.csv) | 变量模板 | 42 | 审阅通过 | 追加行置于表尾(需按Order排序)，非单一Origin 33行 |
| 59 | [11_Spec模板库/SV_CodeLists_IG34.csv](file:///e:/IG3.4_learn/SDTM-IG教学/11_Spec模板库/SV_CodeLists_IG34.csv) | 代码表 | 25 | 审阅通过 | — |
| 60 | [11_Spec模板库/SV_Variables_IG34.csv](file:///e:/IG3.4_learn/SDTM-IG教学/11_Spec模板库/SV_Variables_IG34.csv) | 变量模板 | 25 | 审阅通过 | 追加行置于表尾(需按Order排序)，非单一Origin 15行 |
| 61 | [11_Spec模板库/TA_Variables_IG34.csv](file:///e:/IG3.4_learn/SDTM-IG教学/11_Spec模板库/TA_Variables_IG34.csv) | 变量模板 | 10 | 审阅通过 | 非单一Origin 3行 |
| 62 | [11_Spec模板库/TD_Variables_IG34.csv](file:///e:/IG3.4_learn/SDTM-IG教学/11_Spec模板库/TD_Variables_IG34.csv) | 变量模板 | 9 | 审阅通过 | 非单一Origin 1行 |
| 63 | [11_Spec模板库/TE_Variables_IG34.csv](file:///e:/IG3.4_learn/SDTM-IG教学/11_Spec模板库/TE_Variables_IG34.csv) | 变量模板 | 7 | 审阅通过 | 非单一Origin 1行 |
| 64 | [11_Spec模板库/TI_Variables_IG34.csv](file:///e:/IG3.4_learn/SDTM-IG教学/11_Spec模板库/TI_Variables_IG34.csv) | 变量模板 | 8 | 审阅通过 | — |
| 65 | [11_Spec模板库/TM_Variables_IG34.csv](file:///e:/IG3.4_learn/SDTM-IG教学/11_Spec模板库/TM_Variables_IG34.csv) | 变量模板 | 5 | 审阅通过 | 非单一Origin 2行 |
| 66 | [11_Spec模板库/TR_Variables_IG34.csv](file:///e:/IG3.4_learn/SDTM-IG教学/11_Spec模板库/TR_Variables_IG34.csv) | 变量模板 | 32 | 审阅通过 | 非单一Origin 23行 |
| 67 | [11_Spec模板库/TS_CodeLists_IG34.csv](file:///e:/IG3.4_learn/SDTM-IG教学/11_Spec模板库/TS_CodeLists_IG34.csv) | 代码表 | 62 | 审阅通过 | 多目标/通配符 46行 |
| 68 | [11_Spec模板库/TS_Variables_IG34.csv](file:///e:/IG3.4_learn/SDTM-IG教学/11_Spec模板库/TS_Variables_IG34.csv) | 变量模板 | 12 | 审阅通过 | 非单一Origin 3行 |
| 69 | [11_Spec模板库/TU_TR_RS_CodeLists_IG34.csv](file:///e:/IG3.4_learn/SDTM-IG教学/11_Spec模板库/TU_TR_RS_CodeLists_IG34.csv) | 代码表 | 111 | 审阅通过 | 多目标/通配符 12行 |
| 70 | [11_Spec模板库/TU_Variables_IG34.csv](file:///e:/IG3.4_learn/SDTM-IG教学/11_Spec模板库/TU_Variables_IG34.csv) | 变量模板 | 32 | 审阅通过 | 追加行置于表尾(需按Order排序)，非单一Origin 23行 |
| 71 | [11_Spec模板库/TV_Variables_IG34.csv](file:///e:/IG3.4_learn/SDTM-IG教学/11_Spec模板库/TV_Variables_IG34.csv) | 变量模板 | 9 | 审阅通过 | 非单一Origin 4行 |
| 72 | [11_Spec模板库/UR_Variables_IG34.csv](file:///e:/IG3.4_learn/SDTM-IG教学/11_Spec模板库/UR_Variables_IG34.csv) | 变量模板 | 43 | 审阅通过 | 非单一Origin 28行 |
| 73 | [11_Spec模板库/VS_EG_PE_CodeLists_IG34.csv](file:///e:/IG3.4_learn/SDTM-IG教学/11_Spec模板库/VS_EG_PE_CodeLists_IG34.csv) | 代码表 | 151 | 发现问题 | `P1-39`、`P1-40`；多目标/通配符 44行 |
| 74 | [11_Spec模板库/VS_Variables_IG34.csv](file:///e:/IG3.4_learn/SDTM-IG教学/11_Spec模板库/VS_Variables_IG34.csv) | 变量模板 | 42 | 审阅通过 | 追加行置于表尾(需按Order排序)，非单一Origin 26行 |

**CSV 小计**：共 74 份 — 审阅通过 **65** 份，发现问题 **9** 份。

**全部 160 个文件总计**：审阅通过 **76** 个，发现问题 **84** 个，合计 **160** 个（覆盖率 **100%**）。
