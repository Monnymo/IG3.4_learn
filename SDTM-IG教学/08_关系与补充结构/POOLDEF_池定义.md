---
title: POOLDEF 池定义（Pool Definition）
tags:
  - SDTM
  - SDTM-v2.0
  - 关系与补充结构
  - POOLDEF
  - Spec参考
category: 关系与补充结构
ig_version: SDTM v2.0（POOLDEF）
compare_version: SDTMIG v3.4
related:
  - "[[00_SDTM教程总索引]]"
  - "[[08_关系结构总览_SUPP_RELREC_POOLDEF]]"
  - "[[RELREC_记录关系]]"
  - "[[RELSUB_受试者关系]]"
  - "[[SUPP_补充限定]]"
  - "[[RELSPEC_相关样本_v3.4]]"
  - "[[PC_药代动力学浓度]]"
  - "[[PP_药代动力学参数]]"
  - "[[DM_人口学]]"
created: 2026-12-06
updated: 2026-12-20
---

# POOLDEF 池定义（Pool Definition）

> [!summary] 定位：SDTM v2.0 模型结构参考手册（不在 SDTMIG v3.4 域章节内）
> - `POOLDEF`（Pool Definition，池定义）**所属标准为 SDTM v2.0 Model / SEND**，**不在 SDTMIG v3.4 的域清单中**；因此本结构**无 IG 式 Core 列、无 `DOMAIN`、无 `--SEQ`**，也不单独生成 IG 域变量 CSV 模板。
> - 它只回答一件事：**“这个 `POOLID` 里面到底装了哪些受试者（或关联人员）？”**——精确 **4 列**（`STUDYID`、`POOLID`、`USUBJID`、`APID`）。
> - **核心铁律**：只要任意观测域或 `RELSUB` 使用了 `POOLID`，就**必须提交 `POOLDEF`**；且在**观测域中 `POOLID` 与 `USUBJID` 互斥**，在 **`POOLDEF` 中两者并存**。

分类：关系与补充结构 ｜ 总索引：[[00_SDTM教程总索引]] ｜ 相关：[[08_关系结构总览_SUPP_RELREC_POOLDEF]]、[[RELREC_记录关系]]、[[RELSUB_受试者关系]]、[[RELSPEC_相关样本_v3.4]]、[[PC_药代动力学浓度]]、[[PP_药代动力学参数]]

---

## 1. 用途、标准归属与边界

> [!warning] 所属标准声明（SDTM v2.0 / SEND，非 IG 3.4 主域）
> 在 **`SDTMIG v3.4`** 中，`POOLDEF` **没有**独立的域章节，也不出现在 **Section 3.2.1（p.20）** 数据集级元数据表中。**Section 2.7（p.16）** 原文仅指出：
> *"The following identifier variable can be used for nonclinical studies (SEND), and may be used in human clinical trials when appropriate: `POOLID`. The use of `POOLID` additionally requires the use of the Pool Definition dataset."*
> 因此，人用临床试验提交 `POOLDEF` 的规范依据是 **SDTM Model v2.0**（自 v1.7 第 4.1.3 节延续），不是 SDTMIG v3.4 的域规范表。

### 1.1 适用场景与边界判断

`POOLDEF` 用于**一条观测结果来自一组受试者、无法归属到其中任何单一个体**的情形。最常见的人用研究场景是 **pooled PK/PD**（例如将 3 名受试者的血样混合后测一个药物浓度）；非临床研究（SEND）中同笼/同组动物的混合检测更为常见。

| 场景 | 用 `POOLID` / `POOLDEF`？ | 说明 / 替代去向 |
| --- | --- | --- |
| 3 个受试者的血样混合测出 1 个 PK 浓度 | **用** | 结果无法归属个体；`PC` 填 `POOLID`（空 `USUBJID`），`POOLDEF` 列 3 行成员 |
| 一组动物笼内样本测出 1 个结果（SEND） | **用** | 非临床典型场景 |
| 一组受试者共用群体/环境检测结果 | **用** | 结果归属到受试者池 |
| 同一受试者的多个等分样本（aliquots）混合 | **不用** | 这是**样本池**，不是受试者池；v3.4 用 [[RELSPEC_相关样本_v3.4]] 或 `RELREC` |
| 标记 `ITT`、`SAFETY`、`FAS` 等分析人群 | **不用** | 人群标志属于 ADaM `ADSL`（`ITTFL`/`SAFFL`） |
| 标记治疗臂、中心或队列 | **不用** | 分别用 `ARMCD`、`SITEID`、`--CAT` |
| 同一受试者、同一域内把多条记录分组 | **不用** | 用 `--GRPID`，不是 `POOLID` |

> [!tip] 零基础提示：`POOLID` ≠ `--GRPID`
> - **`--GRPID`**：同一受试者内部的多条记录分组，每行仍有明确的 `USUBJID`；
> - **`POOLID`**：这条结果**根本无法归属给某个个体**，所以在观测域里 **`USUBJID` 必须留空**，改由 `POOLID` 占位，再通过 `POOLDEF` 反查成员名单。

---

## 2. 数据集级元数据与物理结构

由于 `POOLDEF` 属于 **SDTM v2.0 Model 关系结构**，下表按 SDTM Model 口径整理（无 IG 域章节的 Core 标签）：

| 元数据属性 | 标准取值 | 备注 |
| --- | --- | --- |
| 所属标准 | **SDTM v2.0 Model / SEND** | **不在 SDTMIG v3.4 域清单内**（故不造 IG 域 CSV 模板） |
| Dataset Name | `POOLDEF` | 池定义数据集 |
| Filename | `pooldef.xpt` | SAS Transport V5 文件名小写（以提交约定为准） |
| Dataset Label | `Pool Definition` | 池成员映射表 |
| Class | `RELATIONSHIP` | 模型级关系结构 |
| Structure | `One record per subject per pool` | 每个池中的每个成员（`USUBJID` 或 `APID`）一行 |
| Primary Keys | `STUDYID, POOLID, USUBJID` | 若为关联人员池，则为 `STUDYID, POOLID, APID` |
| 是否有 `Core` 列 | **没有** | SDTM Model 表不设 `Req`/`Exp`/`Perm` |
| 是否有 `DOMAIN` | **没有** | 非 `--` 域，严禁添加 `DOMAIN = "POOLDEF"` |
| 是否有 `--SEQ` | **没有** | 纯映射表，严禁添加 `POOLDEFSEQ` |
| 变量总数 | **精确 4 个** | 全部为 `Char` 标识变量（`Identifier`），无日期/结果列 |
| 典型记录量级 | 池数 × 各池成员数 | 例：10 个池、每池 3 人 = 30 行 |
| 建议排序 | `STUDYID, POOLID, USUBJID` | 若有 `APID`，可按 `STUDYID, POOLID, USUBJID, APID` |

### 2.1 最容易混淆的并存/互斥对照

| 所在数据集 | `POOLID` 与 `USUBJID` 关系 | 原因 |
| --- | --- | --- |
| **观测域**（`PC`/`PP`/`LB`/`MB`/`IS` 等） | **严格互斥（二选一）** | 一条结果要么属于某个人（填 `USUBJID`），要么属于某个池（填 `POOLID`） |
| **`RELSUB`**（Section 8.7） | **严格互斥（二选一）** | 关系主体要么是某个人，要么是某个池（详见 [[RELSUB_受试者关系]]） |
| **`POOLDEF`**（SDTM v2.0） | **必须并存（同时有值）** | 此表本身就是“池 → 成员”的映射，一行表示“该 `POOLID` 包含该 `USUBJID`” |

---

## 3. 4 个标准变量全量规范表（SDTM v2.0）

按 SDTM Model 规范顺序（`STUDYID` → `POOLID` → `USUBJID` → `APID`），**精确 4 列**：

| # | Variable Name | Variable Label | Type | Role | Core（IG 式） | 取值 / 说明 |
| --: | --- | --- | --- | --- | --- | --- |
| 1 | `STUDYID` | Study Identifier | Char | Identifier | —（Model 无 Core） | 研究唯一编号；与 `DM` 及全库一致。 |
| 2 | `POOLID` | Pool Identifier | Char | Identifier | —（Model 无 Core） | 申办方自定义的池标识；同一研究内唯一，且池组成变化时必须换新 ID。 |
| 3 | `USUBJID` | Unique Subject Identifier | Char | Identifier | —（Model 无 Core） | 池内受试者成员；每个成员一行，必须存在于 `DM.USUBJID`。 |
| 4 | `APID` | Associated Persons Identifier | Char | Identifier | —（Model 无 Core） | 关联人员/关联人员池的成员标识；人用临床研究的普通受试者池通常留空。 |

### 3.1 逐变量说明与实务约束

- **`POOLID`**：语义是“结果归属单元”。建议采用稳定命名（如 `POOL-A-01`），不要把治疗臂、剂量、中心编码进 `POOLID`（这些信息变化时会造成 ID 失效）。若某池第一周期为 A/B/C，第二周期变为 A/B/D，**必须分配新的 `POOLID`**。
- **`USUBJID`**：同一 `POOLID` 下多行分别列各个成员；同一 `USUBJID` 也允许出现在多个不同的 `POOLID` 中（例如不同访视参与不同混合检测）。所有 `USUBJID` 必须能在 [[DM_人口学]] 中找到。
- **`APID`**：用于涉及 `SDTMIG-AP`（Associated Persons）的研究，代表关联人员标识；**不可与 `USUBJID` 混用**。
- **关于“无 Core 列”的 Define-XML 写法**：Model 层虽无 IG 式 `Core`，但在 `Define-XML` 中应按项目实际明确 `Mandatory`（`STUDYID`、`POOLID` 必有值；受试者池 `USUBJID` 必有值），**不要虚构“IG 规定的 Core = Req”**。

---

## 4. 关键规则与使用约束

1. **使用 `POOLID` 必交 `POOLDEF`（硬配对）**：观测域或 `RELSUB` 只要出现非空 `POOLID`，必须提交 `POOLDEF`；反之若全库无任何 `POOLID` 引用，**不应提交**空的或无用的 `POOLDEF`。
2. **仅在无法归属个体时使用**：凡能归属到单个受试者的观测，必须填写 `USUBJID`。
3. **业务上池成员数应 ≥ 2**：虽然 Model 未从语法上禁止单成员池，但单成员池本质就是普通受试者，应直接写 `USUBJID`。
4. **观测域 / `RELSUB` 行级互斥，`POOLDEF` 行级并存**：这是最核心的校验逻辑，绝不可混淆。
5. **成员完整性与 `DM` 闭环**：每个池在 `POOLDEF` 中的行数须等于实际参与混合的成员数；每个 `USUBJID` 须 ∈ `DM.USUBJID`。
6. **`POOLID` 研究内唯一且不可复用**：池成员集合一旦改变，必须新建 `POOLID`。
7. **不替代 `--SEQ`**：池级观测记录（如池级 `PC`）仍然必须保留域内唯一的 `--SEQ`（例如 `PCSEQ`；通常从 1 递增，不强制连续）。
8. **不擅自加列**：`POOLDEF` 严格保留 4 列。池类型、混合比例、混合方法、总体积等说明应放在父域 `SUPP--` 或 `cSDRG` 中。
9. **严格区分“受试者池”与“样本池”**：多个受试者的样品混合 → `POOLDEF`；同一受试者的多个 aliquots 混合 → [[RELSPEC_相关样本_v3.4]]（或 `RELREC`）。

---

## 5. 与其他域的关系

- **[[DM_人口学]]**：`POOLDEF.USUBJID` 必须全部在 `DM` 中存在；`DM` 本身不含 `POOLID`。
- **[[PC_药代动力学浓度]] / [[PP_药代动力学参数]]**：人用试验最典型的池级应用域；池级记录 `USUBJID` 空、`POOLID` 必填、`PCSEQ`/`PPSEQ` 照常编号。
- **[[LB_实验室检查]] / [[MB_微生物学样本]] / [[IS_免疫原性样本评估]]**：若方案设计存在跨受试者混合检测，同样按“观测域互斥、`POOLDEF` 映射”处理。
- **[[RELSUB_受试者关系]]**：`RELSUB` 允许 `USUBJID`/`POOLID` 行级二选一，`RSUBJID` 也可能引用池；前提是 `POOLDEF` 完整存在。
- **[[RELREC_记录关系]]**：`RELREC` 可关联池级记录，但不能替代 `POOLDEF` 的成员定义。
- **[[RELSPEC_相关样本_v3.4]]**：`POOLDEF` 描述“受试者池”，`RELSPEC` 描述“样本谱系”，两者维度正交；若同时涉及跨受试者混样与多级衍生，两张表分别记录。
- **[[SUPP_补充限定]]**：不要往 `POOLDEF` 增加非标属性列；需要补充的检测/混合信息归入对应观测域或 `cSDRG`。

---

## 6. 完整示例记录

假设研究 `ABC-001` 设置两个受试者池做 pooled PK：`POOL-A-01`（含 `001/002/003`）、`POOL-B-01`（含 `004/005/006`）。

### 6.1 `pooldef.xpt`（`POOLID` 与 `USUBJID` 并存）

| Row | STUDYID | POOLID | USUBJID | APID |
| --: | --- | --- | --- | --- |
| 1 | ABC-001 | POOL-A-01 | ABC-001-001 | |
| 2 | ABC-001 | POOL-A-01 | ABC-001-002 | |
| 3 | ABC-001 | POOL-A-01 | ABC-001-003 | |
| 4 | ABC-001 | POOL-B-01 | ABC-001-004 | |
| 5 | ABC-001 | POOL-B-01 | ABC-001-005 | |
| 6 | ABC-001 | POOL-B-01 | ABC-001-006 | |

### 6.2 `pc.xpt`（池级 PK 浓度：`USUBJID` 空、`POOLID` 有值）

| Row | STUDYID | DOMAIN | USUBJID | POOLID | PCSEQ | PCTESTCD | PCTEST | PCORRES | PCORRESU | PCSTRESC | PCSTRESN | PCSTRESU | PCDTC |
| --: | --- | --- | --- | --- | --: | --- | --- | --- | --- | --- | --: | --- | --- |
| 1 | ABC-001 | PC | | POOL-A-01 | 1 | DRUGX | Drug X | 12.5 | ng/mL | 12.5 | 12.5 | ng/mL | 2024-03-15T08:30 |
| 2 | ABC-001 | PC | | POOL-B-01 | 2 | DRUGX | Drug X | 9.8 | ng/mL | 9.8 | 9.8 | ng/mL | 2024-03-15T08:30 |

读法：

- `pooldef.xpt` 每一行同时有 `POOLID` 与 `USUBJID`，用于展开池成员；
- `pc.xpt` 池级记录中 `USUBJID` 留空、`POOLID` 填值，`PCSEQ` 照常连续编号；
- 若同一受试者另有单独采血测得的个体浓度，则另写一行 `USUBJID` 有值、`POOLID` 为空的记录，二者并存不冲突。

### 6.3 反例对照：何时不该用 `POOLDEF`

若 `ABC-001-001` **单个人**的血样分为 3 个 aliquots 分别测浓度或再混合成 1 个个体样本：全部结果均能归属到 `ABC-001-001`，**不得**建 `POOLDEF`；应保留 `USUBJID = "ABC-001-001"`，并用 `PCREFID`/`PCSPID` 或 [[RELSPEC_相关样本_v3.4]] 追溯样本关系。

---

## 7. SAS 完整性校验模板

以下脚本用于对已生成的 `pooldef.xpt` 与引用域（以 `PC` 为例）做全量闭环 QC：

```sas
/*====================================================================
 * 功能：POOLDEF 与观测域（以 PC 为例）及 DM 的完整性闭环校验
 * 适用：SDTM v2.0 Model / SDTMIG v3.4 联合提交项目
 *====================================================================*/

/* 1. 检查 POOLDEF 自身结构：主键唯一、排除空 POOLID 与双空成员 */
proc sql;
    title "POOL-QC1: POOLDEF 重复成员行或关键标识缺失";
    create table work.pool_qc1 as
    select STUDYID, POOLID, USUBJID, APID, count(*) as n_dup
    from sdtm.pooldef
    group by STUDYID, POOLID, USUBJID, APID
    having count(*) > 1
        or missing(STUDYID)
        or missing(POOLID)
        or (missing(USUBJID) and missing(APID));

    /* 2. 检查去重后的有效成员人数：预警单成员池（n_mem = 1） */
    title "POOL-QC2: 仅含 1 名不同成员的疑似单成员池";
    create table work.pool_qc2 as
    select STUDYID, POOLID, count(*) as n_mem
    from (select distinct STUDYID, POOLID, USUBJID, APID
          from sdtm.pooldef
          where not missing(STUDYID) and not missing(POOLID)
            and not (missing(USUBJID) and missing(APID))) as members
    group by STUDYID, POOLID
    having count(*) < 2;

    /* 3. 检查受试者存在性：所有非空 USUBJID 必须存在于 DM */
    title "POOL-QC3: POOLDEF 中不在 DM 的 USUBJID";
    create table work.pool_qc3 as
    select a.*
    from sdtm.pooldef a
    left join sdtm.dm b
        on a.STUDYID = b.STUDYID and a.USUBJID = b.USUBJID
    where not missing(a.USUBJID) and missing(b.USUBJID);

    /* 4. 检查观测域（PC）行级互斥规则：USUBJID 与 POOLID 必须二选一 */
    title "POOL-QC4: PC 中 USUBJID 与 POOLID 同时有值或同时为空";
    create table work.pool_qc4 as
    select STUDYID, USUBJID, POOLID, PCSEQ, PCTESTCD
    from sdtm.pc
    where (missing(USUBJID) + missing(POOLID)) ne 1;

    /* 5. 检查双向引用完整性：PC.POOLID 必须在 POOLDEF 有定义 */
    title "POOL-QC5: PC 中引用了但 POOLDEF 未定义的 POOLID";
    create table work.pool_qc5 as
    select distinct a.STUDYID, a.POOLID
    from sdtm.pc a
    left join sdtm.pooldef b
        on a.STUDYID = b.STUDYID and a.POOLID = b.POOLID
    where not missing(a.POOLID) and missing(b.POOLID);

    /* 6. 检查孤立池：POOLDEF 定义了但全库（此处仅示 PC）未引用的 POOLID */
    title "POOL-QC6: POOLDEF 中未被 PC 引用的孤立 POOLID（需结合其他域复核）";
    create table work.pool_qc6 as
    select distinct a.STUDYID, a.POOLID
    from sdtm.pooldef a
    left join sdtm.pc b
        on a.STUDYID = b.STUDYID and a.POOLID = b.POOLID
    where missing(b.POOLID);
quit;
title;
```

> 若研究中除 `PC` 外还有 `PP`、`LB`、`MB`、`IS` 或 `RELSUB` 引用了 `POOLID`，请在校验 4–6 中将全部引用域纳入联合检查（例如用 `union` 汇总所有引用的 `(STUDYID, POOLID)`）。

---

## 8. 跨表一致性勾稽矩阵

| 勾稽规则 | QC 必查项 |
| --- | --- |
| **结构合规** | 仅含 4 列（`STUDYID, POOLID, USUBJID, APID`），无 `DOMAIN`、无 `POOLDEFSEQ`、无非标属性列。 |
| **主键唯一** | `STUDYID + POOLID + USUBJID`（或 `+ APID`）绝对唯一。 |
| **观测域互斥** | 所有含 `POOLID` 的观测域及 `RELSUB` 中，每行 `USUBJID` 与 `POOLID` 有且仅有一个非空。 |
| **成员闭环** | `POOLDEF` 中每个非空 `USUBJID` 均 ∈ `DM.USUBJID`；无成员遗漏。 |
| **引用闭环** | 任意域引用的每个 `POOLID` 均在 `POOLDEF` 有定义；无未被任何域引用的孤立 `POOLDEF`。 |
| **命名一致** | `POOLID` 跨表逐字符一致（区分大小写与空格），成员变化则启用新 ID。 |

---

## 9. 常见错误清单 + Pinnacle 21 防坑与 cSDRG 话术模板

| 典型错误 / P21 提示方向 | 常见触发原因 | 处理方式 / cSDRG 话术 |
| --- | --- | --- |
| 观测域出现 `POOLID` 但缺 `pooldef.xpt` | 漏交配套表 | **真错，必改**。补交完整 `POOLDEF` 并核对所有成员。 |
| 观测域中 `USUBJID` 与 `POOLID` 同时有值 | 把 `POOLID` 当 `--GRPID` 分组使用 | **真错，必改**。池级记录清空 `USUBJID`；分组需求改用 `--GRPID`。 |
| `POOLDEF` 中 `USUBJID` 不在 `DM` 中 | 混入筛败未入库记录或拼写错误 | **真错，必改**。核实成员清单与 `DM` 保持一致。 |
| `POOLDEF` 漏成员或仅 1 个成员 | 混合名单维护不全 / 误将个体当池 | **真错，必改**。补齐全部成员；单成员直接改写 `USUBJID`。 |
| 池组成改变却复用旧 `POOLID` | 按访视/组名硬编码命名 | **真错，必改**。重新分配全局唯一 `POOLID`。 |
| 添加 `DOMAIN`、`POOLDEFSEQ` 或非标列 | 套用 IG 域模板 | **真错，必改**。严格保留 4 个标识列；属性说明放 `SUPP--` 或 `cSDRG`。 |
| 在 `POOLDEF` 放样本混合或 `ITTFL` 人群 | 混淆概念边界 | **真错，必改**。样本池走 `RELSPEC`，分析人群放 ADaM `ADSL`。 |
| 提交了 `POOLDEF` 但全库无任何 `POOLID` 引用 | 模板空跑未清理 | **真错，必改**。按需提交，无池级数据时删除 `pooldef.xpt`。 |
| 审阅者询问为何 IG 3.4 申报包含 `POOLDEF` | 易误认为不在 IG 域清单内 | 在 cSDRG 写明：*"POOLDEF is submitted per SDTM Model v2.0 (referenced in SDTMIG v3.4 Section 2.7, p.16) to define subject pools referenced by POOLID in [PC/PP/...]."* |
| 审阅者询问为何 `POOLDEF` 无 `Core` / `DOMAIN` | Define-XML 模板习惯 | 在 Define-XML 与 cSDRG 说明其为 SDTM v2.0 模型结构而非 IG 域，故不适用 IG `Core` 标签与 `DOMAIN`。 |

---

## 10. 版本定位：v3.4 主 IG 与 SDTM v2.0 对照

| 事项 | v3.3 体系（SDTM v1.7） | v3.4 体系（SDTM v2.0） | 影响 |
| --- | --- | --- | --- |
| `POOLDEF` 标准归属 | SDTM Model v1.7 第 4.1.3 节关系结构 | SDTM Model v2.0 关系结构，不在 IG 3.4 域清单 | 结构不变，规范依据升级为 SDTM v2.0 |
| 变量清单 | `STUDYID, POOLID, USUBJID, APID` | 同左（4 列，无 Core / 无 `DOMAIN` / 无 `--SEQ`） | 无需增减列 |
| 与样本级关系分工 | 样本池靠 `RELREC` / `SUPP--` 变通 | 新增正式域 [[RELSPEC_相关样本_v3.4]] | 受试者池仍用 `POOLDEF`，样本池走 `RELSPEC` |
| IG 3.4 入口引用 | Section 2.7 / `RELSUB` | Section 2.7（p.16）/ `RELSUB`（p.438） | `Define-XML` 与 `cSDRG` 注明版本依据 |

---

## 11. 规范依据速查与进阶自测题

### 11.1 规范依据速查

| 内容 | 来源位置 |
| --- | --- |
| 人用试验允许使用 `POOLID` 且必交 `Pool Definition` | `SDTMIG v3.4` Section 2.7（PDF p.16） |
| `SDTMIG v3.4` 数据集级元数据清单不含 `POOLDEF` | `SDTMIG v3.4` Section 3.2.1（PDF p.20） |
| `RELSUB` 中 `POOLID` 的硬配对与互斥规则 | `SDTMIG v3.4` Section 8.7（PDF p.438） |
| `POOLDEF` 4 变量规范表与定义 | **SDTM Model v2.0**（自 v1.7 第 4.1.3 节延续） |

### 11.2 进阶自测题（6 题，点击展开答案）

> [!question]- 题 1：为什么在 SDTMIG v3.4 的域目录（Section 3.2.1）里找不到 `POOLDEF`，也没有 IG 式 Core 列和域变量 CSV 模板？
> 因为 `POOLDEF` 属于 **SDTM v2.0 Model / SEND** 模型级关系结构，**不在 SDTMIG v3.4 的域章节中**；IG 3.4 仅在 Section 2.7（p.16）与 `RELSUB`（p.438）中引用它。Model 表不包含 IG 层的 `Core`（`Req`/`Exp`/`Perm`）列。

> [!question]- 题 2：`POOLDEF` 精确包含哪 4 个变量？是否包含 `DOMAIN` 或 `POOLDEFSEQ`？
> 精确 **4 个变量**：`STUDYID`、`POOLID`、`USUBJID`、`APID`（全为 `Char` 标识变量）。**不包含** `DOMAIN`、`POOLDEFSEQ`、日期或任何描述性属性列。

> [!question]- 题 3：同一研究里，`POOLID` 和 `USUBJID` 在 `pc.xpt` 中与在 `pooldef.xpt` 中的填写规则有什么根本区别？
> 在**观测域（如 `pc.xpt`）**及 `RELSUB` 中，二者**行级互斥（二选一）**——池级记录 `USUBJID` 留空、`POOLID` 填值；在 **`pooldef.xpt`** 中，二者**必须并存**——同一行表达“该 `POOLID` 包含该 `USUBJID`”。

> [!question]- 题 4：只要观测域或 `RELSUB` 使用了 `POOLID`，申报包中就必须满足什么硬条件？如果全库没用到 `POOLID` 呢？
> 使用了 `POOLID` 就**必须提交 `POOLDEF`** 并覆盖每个池的所有成员（成员须在 `DM` 中存在）；若全库没有任何 `POOLID` 引用，则**不应提交**多余的 `POOLDEF`。

> [!question]- 题 5：把受试者 `001` 个人的 3 管血样混合测一个浓度，是否应该建立 `POOLDEF`？应该用什么？
> **不应该。** `POOLDEF` 仅用于“多个受试者混合、结果无法归属个体”的**受试者池**。单人多样本属于样本级关系，应保留 `USUBJID = 001` 并使用 [[RELSPEC_相关样本_v3.4]]（或 `RELREC`）表达。

> [!question]- 题 6：某个池第一周期成员为 `001/002/003`，第二周期人员调整为 `001/002/004`，能否继续复用原来的 `POOLID`？
> **不能。** 一个 `POOLID` 必须对应一套固定不变的成员集合；池组成发生变化时必须分配**新的 `POOLID`**，并在 `POOLDEF` 中分别列出两套完整成员。

---

## 相关笔记

- [[00_SDTM教程总索引]]
- [[08_关系结构总览_SUPP_RELREC_POOLDEF]]
- [[RELREC_记录关系]]
- [[RELSUB_受试者关系]]
- [[SUPP_补充限定]]
- [[RELSPEC_相关样本_v3.4]]
- [[DM_人口学]]
- [[PC_药代动力学浓度]]
- [[PP_药代动力学参数]]
- [[LB_实验室检查]]
- [[MB_微生物学样本]]
- [[IS_免疫原性样本评估]]
- [[09_DefineXML与Pinnacle21]]
- [[10_版本差异_v3.3与v3.4]]
