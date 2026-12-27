---
title: RELSPEC 相关样本（Related Specimens，v3.4）
tags:
  - SDTM
  - SDTMIG34
  - 关系与补充结构
  - RELSPEC
  - Spec参考
category: 关系与补充结构
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
related:
  - "[[00_SDTM教程总索引]]"
  - "[[08_关系结构总览_SUPP_RELREC_POOLDEF]]"
  - "[[RELREC_记录关系]]"
  - "[[RELSUB_受试者关系]]"
  - "[[POOLDEF_池定义]]"
  - "[[SUPP_补充限定]]"
  - "[[BE_生物样本事件]]"
  - "[[BS_生物样本发现]]"
  - "[[GF_基因组学发现]]"
  - "[[LB_实验室检查]]"
  - "[[MB_微生物学样本]]"
created: 2026-12-06
updated: 2026-12-20
---

# RELSPEC 相关样本（Related Specimens，v3.4）

> [!summary] 定位：写 RELSPEC Spec 的单点参考手册（无需再翻 IG 3.4）
> - `RELSPEC` 是 **SDTMIG v3.4 新增**（自暂行版 **`SDTMIG-PGx` 2015-05-26** 并入）的“**样本谱系表**”——**每个样本一行**，`REFID` 标识样本自身，`PARENT` 指向父样本，`LEVEL`（`Num`）标出代数层级。
> - 本文档完整收录 **SDTMIG v3.4 Section 8.8（PDF 第 439–440 页）**、**Section 3.2.1（p.20）** 及 **Appendix E（p.453, p.458–459）** 的全部元数据、**精确 6 个标准变量逐字规范**、**三套 `SPEC` CT**、**3 条 Assumptions**、**IG 官方案例 + `BE`/`BS`/`GF`/`LB`/`MB` 联动示范**、**Spec/SAS 实战与 P21/cSDRG 对照**。
> - Excel 可直接复制粘贴的 Spec 模板：[RELSPEC_Variables_IG34.csv](../11_Spec模板库/RELSPEC_Variables_IG34.csv)（UTF-8 with BOM，6 个标准变量，列头对齐 `DM_Variables_IG34.csv`）。

分类：关系与补充结构 ｜ 总索引：[[00_SDTM教程总索引]] ｜ 相关：[[08_关系结构总览_SUPP_RELREC_POOLDEF]]、[[RELREC_记录关系]]、[[RELSUB_受试者关系]]、[[POOLDEF_池定义]]、[[BE_生物样本事件]]、[[BS_生物样本发现]]、[[GF_基因组学发现]]

---

## 1. 定位与边界（放什么 / 不放什么）

> [!warning] 版本提示（SDTMIG v3.4 新增域）
> `BE`、`BS` 与 `RELSPEC` 是 SDTMIG v3.4 为准备退役 **`SDTMIG-PGx`（2015-05-26 发布）** 而拷贝并入并做最小化更新的域；原文注明这些域仍在为未来 SDTMIG 版本进行深度修订。**SDTMIG v3.3 主 IG 中没有 `RELSPEC`**，v3.3 项目不可提交 `relspec.xpt`（仅可用 `RELREC`/`SUPP--` 变通并在 cSDRG 说明）。

`RELSPEC` 只回答一个问题：**“这个生物样本是从哪个样本衍生/等分而来，它处在样本谱系的第几代？”**

### 1.1 SDTM 三层关系结构对照

| 层级 | 结构 | 回答的问题 | 典型例子 |
| --- | --- | --- | --- |
| 人 — 人 | [[RELSUB_受试者关系]] | 两个受试者是什么亲属关系 | 母亲与子代、异卵双胞胎 |
| **样本 — 样本** | **`RELSPEC`（v3.4）** | **这个样本从哪个样本来、在第几代** | 组织 `SPC-001` → 子组织 `SPC-001-B` → DNA `SPC-001-B-1` |
| 记录 — 记录 | [[RELREC_记录关系]] | 哪条临床记录与哪条记录相关 | `AE` 与治疗它的 `CM` |

### 1.2 边界表

| ✅ 放 `RELSPEC` | ❌ 不放 `RELSPEC`（应放哪里） |
| --- | --- |
| 原始采集样本（`LEVEL=1`，`PARENT` 空） | 样本的采集、离心、冻存、销毁、运输事件 → [[BE_生物样本事件]] |
| 等分（aliquot）样本及其父子层级 | 样本体积、质量、状态、表征发现 → [[BS_生物样本发现]] |
| 衍生（derived）样本（如组织 → DNA/RNA，全血 → 血浆） | 基因组变异/测序结果 → [[GF_基因组学发现]] |
| 多级样本谱系（1 → 2 → 3……代） | 实验室/微生物检测结果 → [[LB_实验室检查]]、[[MB_微生物学样本]]、[[CP_细胞表型发现]] |
| | 两个受试者的亲属关系 → [[RELSUB_受试者关系]] |
| | 多受试者池成员 → [[POOLDEF_池定义]] |
| | 记录间的业务关系 → [[RELREC_记录关系]] |

---

## 2. 数据集级元数据与物理结构（Datasets Spec 直接抄）

| 元数据属性 | 标准取值 | 备注 |
| --- | --- | --- |
| Dataset Name | `RELSPEC` | 关系数据集缩写大写 |
| Filename | `relspec.xpt` | SAS Transport V5 文件名小写 |
| Dataset Label | `Related Specimens` | IG 规范标题：`Related Specimens — Relationship` |
| Class | `RELATIONSHIP` | 特殊用途关系结构 |
| Structure | `One record per specimen identifier per subject` | **Section 3.2.1 p.20 & Section 8.8 p.439 原文** |
| Purpose | `Tabulation` | 制表数据集 |
| Repeating | `Yes` | 同一 `USUBJID` 可有多个样本 |
| IsReferenceData | `No` | 受试者级样本谱系 |
| Primary Keys | `STUDYID, USUBJID, REFID` | **每个样本唯一一行**（单亲树） |
| 是否有 `DOMAIN` / `--SEQ` | **均没有** | 无 `DOMAIN`，无 `RELSPECSEQ` |
| 标准变量总数 | **精确 6 个** | **Req 4 / Exp 1 / Perm 1**；**Char 5 / Num 1（仅 `LEVEL` 为 `Num`！）** |

> [!tip] 零基础提示：单亲树 ≠ 关系清单
> 1 份原始样本分出 3 份等分样本，在 `RELSPEC` 里共 **4 行**（原始 1 行 + 等分 3 行），**每个 `REFID` 只出现 1 次**，每份子样本用 `PARENT` 指回父样本。绝不要为“关系”单独写多行或复制同一 `REFID`。

---

## 3. 6 个标准变量全量规范表（Variables Spec 直接抄）

> Excel Spec 直接复制：[RELSPEC_Variables_IG34.csv](../11_Spec模板库/RELSPEC_Variables_IG34.csv)（UTF-8 with BOM）。

### 3.1 官方物理顺序 6 变量逐字规范表（IG 3.4 p.439）

| # | Variable Name | 官方 Variable Label | Type | CT / Codelist / Format¹ | Role | Core | Spec 常用 Origin | 中文释义与 CDISC Notes 原文细则 |
| --: | --- | --- | --- | --- | --- | --- | --- | --- |
| 1 | `STUDYID` | Study Identifier | Char | — | Identifier | **Req** | Protocol | 研究唯一编号；与 `DM` 及全库一致。 |
| 2 | `USUBJID` | Unique Subject Identifier | Char | — | Identifier | **Req** | Derived | 跨研究唯一受试者 ID；须在 `DM` 中存在。 |
| 3 | `REFID` | Specimen ID | Char | — | Identifier | **Req** | CRF / eDT / Assigned | **样本标识，同一 `USUBJID` 内唯一**。与各观测域 `--REFID` 同源。 |
| 4 | `SPEC` | Specimen Type | Char | `(SPECTYPE)(GENSMP)` | Variable Qualifier | Perm | CRF / eDT | 定义检测样本类型（如 `"SERUM"`、`"PLASMA"`、`"URINE"`、`"SOFT TISSUE"`）。**另见 Assumption 3 三套 CT**。 |
| 5 | `PARENT` | Specimen Parent | Char | — | Identifier | Exp | CRF / eDT / Derived | 父样本的 `REFID`，用于追溯样本谱系。**原始采集样本（`LEVEL=1`）留空**；子样本必填。 |
| 6 | `LEVEL` | Specimen Level | **Num** | — | Variable Qualifier | **Req** | Derived / eDT | 样本代数编号（**数值型**），原始采集样本为 **`1`**，衍生/等分样本逐代加 1。 |

> **IG 原文勘误注意**：规范表 `SPEC` 的 CT 列仅印出 `(SPECTYPE)(GENSMP)`，而同一域的 **Assumption 3（p.440）** 明确列出**三套适用代码表**（见第 4 节）。

### 3.2 高频避坑提醒

- **`LEVEL` 必须是 `Num`（数值型）**：不要误设成 `Char` 或填 `"L1"`、`"2A"`；原始采集样本为 `1`（且 `PARENT` 留空）。
- **不存在 `SPECID`、`RELSPECID`、`RELSTYPE`、`RELSPEC` 变量**：v3.4 只有上述精确 6 列；样本关系方向由 `PARENT` 与 `LEVEL` 共同表达，无“关系类型”列。
- **多来源混合（pool）不适合单亲结构**：因 `REFID` 唯一且 `PARENT` 为单值，若一个混合样本有多个父来源，不得对同一 `REFID` 拆多行强塞；应改用 [[RELREC_记录关系]] 或 [[SUPP_补充限定]] 补充并在 `cSDRG` 说明。

---

## 4. 三套适用 `SPEC` 受控术语（CT）摘要（Assumption 3 p.440）

| # | Codelist Name | NCI Code | 典型适用场景 | 常见 Submission Value 示例 |
| --: | --- | --- | --- | --- |
| 1 | `SPEC` | **`C77529`** | 通用标本/样本类别 | `SERUM`、`PLASMA`、`URINE`、`TISSUE`、`BLOOD` |
| 2 | `SPECTYPE` | **`C78734`** | 标准样本类型（LB/BS/BE 等通用 Findings） | `SERUM`、`PLASMA`、`URINE`、`SOFT TISSUE`、`WHOLE BLOOD` |
| 3 | `GENSMP` | **`C111114`** | 基因组/核酸类衍生样本（GF 等） | `DNA`、`RNA`、`CDNA`、`GENOMIC DNA` |

> **IG Assumption 3 原文**：申办方负责为本次提交选择最合适的 codelist（或组合）。在 `Define-XML` 中若混用多套 CT，建议清晰声明取值来源与所锁定的 CDISC CT 包版本（如用 `SPEC` 对应的提交值，严禁填中文或自由文本）。

---

## 5. 官方 Assumptions 逐条详解（IG 3.4 p.440）

1. **Assumption 1（不用于其他数据集/域关系）**：`RELSPEC` **不用于**管理任何其他数据集或域之间的关系（那是 `RELREC` 的职责）。
2. **Assumption 2（不含 `RELREC` 冗余变量）**：`RELSPEC` 仅用于维护样本之间的关系，因此**不需要** `RDOMAIN`、`IDVAR`、`IDVARVAL`、`RELTYPE`、`RELID` 等 `RELREC` 变量。
3. **Assumption 3（三套 `SPEC` CT）**：`SPEC (C77529)`、`SPECTYPE (C78734)`、`GENSMP (C111114)` 三套 CDISC CT 均可能适用，申办方负责判定并选用最合适的一套或多套。
4. **结构补充规则（p.440 示例说明）**：**`LEVEL = 1` 且 `PARENT` 为空**表示原始采集样本（collected sample）；其他所有行表示衍生/等分样本（derived sample）。`SPEC` 无论原始还是衍生均反映**该行样本自身**的类型。

---

## 6. 与其他域的联动关系（`BE` / `BS` / `GF` / `LB` / `MB`）

| 联动域 | 对应样本键变量 | 联动方式与职责分工 |
| --- | --- | --- |
| [[BE_生物样本事件]] | `BEREFID` | `BE` 记录样本的采集、离心、等分、冻存、销毁、运输**事件**；`RELSPEC` 记录该样本的**来源谱系**。 |
| [[BS_生物样本发现]] | `BSREFID` | `BS` 记录样本体积、浓度、质量评估等**表征发现**；通过 `BSREFID = RELSPEC.REFID` 关联。 |
| [[GF_基因组学发现]] | `GFREFID` | `GF` 替代原 `SDTMIG-PGx` 的 `PF` 域，记录 DNA/RNA 的结构/功能/变异发现；衍生出的 `DNA`/`RNA` 样本在 `RELSPEC` 中体现 `LEVEL≥2` 并与 `GFREFID` 精确一致。 |
| [[LB_实验室检查]] | `LBREFID` | `LB` 记录常规检验结果；若同一血样既做常规生化又衍生 DNA，两者可通过 `LBREFID = RELSPEC.REFID` 串联。 |
| [[MB_微生物学样本]] | `MBREFID` | `MB` 记录微生物学样本检测结果；若培养/分离/等分产生子样本，可在 `RELSPEC` 中建立谱系树。 |
| [[CP_细胞表型发现]] / [[IS_免疫原性样本评估]] | `CPREFID` / `ISREFID` | 同理通过 `--REFID` 对接。 |
| [[DM_人口学]] | `USUBJID` | `RELSPEC.USUBJID` ⊆ `DM.USUBJID`。 |
| [[RELREC_记录关系]] / [[RELSUB_受试者关系]] / [[POOLDEF_池定义]] | — | 各自独立：记录关系用 `RELREC`，亲属关系用 `RELSUB`，受试者池用 `POOLDEF`。 |

---

## 7. 官方完整示例记录与跨 5 域联动示范

### 7.1 IG Section 8.8 Example 1：`relspec.xpt`（p.440）

两棵独立的样本谱系树：
- 树 1：`SPC-001`（`TISSUE`, `LEVEL=1`）→ `SPC-001-A`（`TISSUE`, `LEVEL=2`）与 `SPC-001-B`（`TISSUE`, `LEVEL=2`）→ `SPC-001-B-1`（`DNA`, `LEVEL=3`）
- 树 2：`SPC-003`（`TISSUE`, `LEVEL=1`）→ `SPC-003-A`（`RNA`, `LEVEL=2`）

| Row | STUDYID | USUBJID | REFID | SPEC | PARENT | LEVEL |
| --: | --- | --- | --- | --- | --- | --: |
| 1 | ABC-123 | 001-01 | SPC-001 | TISSUE | | 1 |
| 2 | ABC-123 | 001-01 | SPC-001-A | TISSUE | SPC-001 | 2 |
| 3 | ABC-123 | 001-01 | SPC-001-B | TISSUE | SPC-001 | 2 |
| 4 | ABC-123 | 001-01 | SPC-001-B-1 | DNA | SPC-001-B | 3 |
| 5 | ABC-123 | 001-01 | SPC-003 | TISSUE | | 1 |
| 6 | ABC-123 | 001-01 | SPC-003-A | RNA | SPC-003 | 2 |

> 读表要点：共 **6 个样本 → 6 行记录**（4 条父子边）。`SPC-001` 与 `SPC-003` 均满足 `LEVEL=1` 且 `PARENT` 空。

### 7.2 与 `BE` / `BS` / `GF` / `LB` / `MB` 五域联动示范

| 域 | 关键样本键 | 示例值 | 在样本生命周期中的作用 |
| --- | --- | --- | --- |
| `BE` | `BEREFID` | `SPC-001` / `SPC-001-B-1` | 记录组织采集、切片、DNA 提取事件 |
| `BS` | `BSREFID` | `SPC-001-B-1` | 记录 DNA 浓度、纯度（A260/A280）、RIN 值 |
| `GF` | `GFREFID` | `SPC-001-B-1` | 记录从该 DNA 样本检出的基因变异/表达发现 |
| `LB` | `LBREFID` | `SPC-001-A` | 记录基于该组织切片进行的常规实验室/病理相关检测（若适用） |
| `MB` | `MBREFID` | `SPC-003` | 记录样本相关的微生物检测（如细菌培养/病毒载量，若适用） |
| `RELSPEC` | `REFID` / `PARENT` | `SPC-001-B-1` / `SPC-001-B` | **唯一**维护“谁衍生自谁、第几代”的谱系树 |

---

## 8. Spec 撰写与 SAS 编程实战手册

### 8.1 编写 `RELSPEC` Spec 的 5 张表必检清单

| Spec 工作表 | 必检项 |
| --- | --- |
| **`Datasets`** | Dataset=`RELSPEC`、Class=`RELATIONSHIP`、Structure=`One record per specimen identifier per subject`、Keys=`STUDYID, USUBJID, REFID`。 |
| **`Variables`** | 精确 6 列；**`LEVEL` 为 `Num`（其余 5 列为 `Char`）**；顺序为 `STUDYID, USUBJID, REFID, SPEC, PARENT, LEVEL`。 |
| **`Methods`** | 写明 `REFID` 来源（对接哪些域的 `--REFID`）、`LEVEL=1` 判定及递归层级计算规则、多来源 pool 异常处理策略。 |
| **`CodeLists`** | `SPEC` 明确所选用的 CT 包与 codelist（`C77529` / `C78734` / `C111114`）。 |
| **`ValueLevel`** | 一般无需 VLM；如 `SPEC` 混用两套 codelist，可在 `cSDRG` 与 `Define-XML` 注释说明。 |

### 8.2 SAS 迭代计算 `LEVEL` 与断链/成环校验模板

```sas
/* 假设 work.spec_raw 含 STUDYID, USUBJID, REFID, SPEC, PARENT（原始样本 PARENT 为空） */
proc sort data=work.spec_raw out=work.s0 nodupkey dupout=work.spec_duplicates;
    by STUDYID USUBJID REFID;
run;
data _null_;
    if n_bad>0 then do;
        put 'ERROR: REFID 重复，请比对原始样本、PARENT 和 SPEC。' n_bad=;
        abort cancel;
    end;
    stop;
    set work.spec_duplicates nobs=n_bad;
run;

/* 1. 初始化 LEVEL=1（原始采集样本） */
data work.lvl_cur work.rem;
    set work.s0;
    if missing(PARENT) then do;
        LEVEL = 1;
        output work.lvl_cur;
    end;
    else output work.rem;
run;

/* 2. 逐代向下推导 LEVEL = 父样本 LEVEL + 1（防死循环上限 20 代） */
%macro build_relspec_level(max_lvl=20);
    %local l _n _orphan;
    data work.relspec_done; set work.lvl_cur; run;
    %do l = 2 %to &max_lvl.;
        proc sql noprint;
            create table work.next_lvl as
            select a.STUDYID, a.USUBJID, a.REFID, a.SPEC, a.PARENT, &l. as LEVEL
            from work.rem a
            inner join work.lvl_cur b
                on a.STUDYID = b.STUDYID
               and a.USUBJID = b.USUBJID
               and a.PARENT  = b.REFID;
            select count(*) into :_n from work.next_lvl;
            create table work.rem_new as
            select a.* from work.rem a
            left join work.next_lvl c
                on a.STUDYID = c.STUDYID and a.USUBJID = c.USUBJID and a.REFID = c.REFID
            where missing(c.REFID);
        quit;
        %if &_n. = 0 %then %goto done;
        data work.relspec_done; set work.relspec_done work.next_lvl; run;
        data work.lvl_cur; set work.next_lvl; run;
        data work.rem; set work.rem_new; run;
    %end;
%done:
    /* 剩余记录可能是孤立节点、环路或已超过代数上限。 */
    proc sql noprint;
        select count(*) into :_orphan trimmed from work.rem;
    quit;
    %if &_orphan>0 %then %do;
        /* 对每个未解析样本回溯到根节点，区分缺失父项、环路和超过代数上限。
           REFID 与 PARENT 在输入中均为等宽字符列，且 REFID 非空。 */
        data work.spec_review(keep=studyid usubjid start_id refid reason);
            length reason $16;
            if _n_=1 then do;
                declare hash links(dataset:'work.s0');
                links.defineKey('studyid','usubjid','refid');
                links.defineData('parent');
                links.defineDone();
                declare hash seen();
                seen.defineKey('refid');
                seen.defineData('refid');
                seen.defineDone();
            end;
            set work.rem;
            start_id=refid;
            rc=seen.clear();
            do while(1);
                if seen.check()=0 then do; reason='CYCLE'; leave; end;
                rc=seen.add();
                if links.find() ne 0 then do; reason='MISSING_PARENT'; leave; end;
                if missing(parent) then do; reason='DEPTH_LIMIT'; leave; end;
                refid=parent;
            end;
        run;
        %put ERROR: work.rem contains &_orphan unresolved specimens. See work.spec_review.;
        %abort cancel;
    %end;
%mend;
%build_relspec_level();

/* 3. 排序输出最终 6 列 */
proc sort data=work.relspec_done(keep=STUDYID USUBJID REFID SPEC PARENT LEVEL)
          out=sdtm.relspec;
    by STUDYID USUBJID LEVEL REFID;
run;
```

---

## 9. 跨表一致性勾稽矩阵

| 勾稽规则 | QC 必查项 |
| --- | --- |
| **主键唯一** | `STUDYID + USUBJID + REFID` 绝对唯一，无重复样本行。 |
| **`USUBJID` 存在性** | 所有 `RELSPEC.USUBJID` ∈ `DM.USUBJID`。 |
| **`PARENT` 自闭环** | `PARENT` 非空时，`(STUDYID, USUBJID, PARENT)` 必须在 `RELSPEC` 中存在对应 `REFID`；禁止跨受试者引用，禁止成环。 |
| **`LEVEL` 与 `PARENT` 一致** | `PARENT` 为空 ⇔ `LEVEL = 1`；`PARENT` 非空 ⇒ `子.LEVEL = 父.LEVEL + 1`（且 `LEVEL` 为正整数 `Num`）。 |
| **与观测域 `--REFID` 对接** | `BE.BEREFID`、`BS.BSREFID`、`GF.GFREFID`、`LB.LBREFID`、`MB.MBREFID` 等与 `RELSPEC.REFID` 拼写/大小写完全一致，且 `SPEC` 类型无冲突。 |

---

## 10. 常见错误清单 + Pinnacle 21 核查对照与 cSDRG 模板

| 典型错误 / P21 提示方向 | 常见触发原因 | 处理与 cSDRG 话术 |
| --- | --- | --- |
| v3.3 项目提交 `relspec.xpt` | 标准版本不匹配 | **真错，必改**。v3.3 删除并改用 `RELREC`/`SUPP--` 变通说明。 |
| 添加 `SPECID`/`RELSPECID`/`RELSTYPE`/`RELSPEC` | 误用旧版非标猜测列名 | **真错，必改**。严格保留 6 列：`STUDYID, USUBJID, REFID, SPEC, PARENT, LEVEL`。 |
| `LEVEL` 设为 `Char` 或缺失 | SAS 导入/赋值类型错误 | **真错，必改**。必须为 `Num` 正整数。 |
| `PARENT` 找不到对应 `REFID` / 断链 / 跨人 | 过滤了中间层样本或拼写不一致 | **真错，必改**。核实全链并统一 `--REFID` 命名。 |
| `LEVEL=1` 但 `PARENT` 非空（或反之） | 违反层级自洽规则 | **真错，必改**。原始样本 `LEVEL=1` 且 `PARENT` 空。 |
| 多来源 pool 导致同一 `REFID` 多行 | 违反主键唯一性 | **真错，必改**。保留单行或改用 `RELREC`/`SUPP--` 说明来源清单。 |
| `SPEC` 用自由文本或触发 CT 提示 | 混用了 `C77529`/`C78734`/`C111114` | 检查拼写；若为合法 `C77529`/`C78734`/`C111114` 术语，cSDRG 写明：*"Per SDTMIG v3.4 Section 8.8 Assumption 3, RELSPEC.SPEC values are sourced from CDISC CT codelist(s) [SPEC (C77529) / SPECTYPE (C78734) / GENSMP (C111114)]."* |

---

## 11. SDTMIG v3.4 vs v3.3 差异清单（含 Appendix E p.453, p.458–459）

| 变更项 | SDTMIG v3.3 | SDTMIG v3.4 | 升级动作 |
| --- | --- | --- | --- |
| **域是否存在** | **无**（仅存在于暂行 `SDTMIG-PGx`） | **正式并入主 IG Section 8.8**（准备退役 `SDTMIG-PGx`） | v3.4 样本谱系优先使用 `RELSPEC` |
| **规范表变量** | 无 | 精确 **6 列**（`STUDYID, USUBJID, REFID, SPEC, PARENT, LEVEL`） | 弃用旧变通写法，重建 `relspec.xpt` |
| **配套样本域** | 主 IG 无 `BE`/`BS`/`GF`/`CP` | 同步新增 **`BE`、`BS`、`GF`、`CP`**，通过 `--REFID` 联动 | 同步对齐五域 `--REFID` 与 `SPEC` |
| **版本声明** | `SDTMIG 3.3` | **`SDTMIG 3.4` / `SDTM 2.0`** | 更新 `TS`（`SDTIGVER`）与 `Define-XML` |

---

## 12. 原文页码速查与进阶自测题

### 12.1 原文页码速查（`SDTMIG_v3.4.pdf`）

| 内容 | PDF 页码 |
| --- | --- |
| Section 3.2.1 `RELSPEC` 数据集级元数据与 Keys | 20 |
| Section 8.8 `RELSPEC` 背景来源与 6 变量规范表 | 439 |
| Section 8.8 Assumptions 1–3 与 Example 1 | 440 |
| Appendix E（v3.4 新增域表与 `RELSPEC` 修订历史） | 453, 458–459 |

### 12.2 进阶自测题（7 题，点击展开答案）

> [!question]- 题 1：`RELSPEC` 在 SDTMIG v3.4 中是从哪份标准并入的？SDTMIG v3.3 项目能提交 `relspec.xpt` 吗？
> 自暂行版 **`SDTMIG-PGx`（2015-05-26）** 并入（为退役做准备）。**v3.3 项目不能提交** `relspec.xpt`，只能用 `RELREC`/`SUPP--` 变通并在 cSDRG 说明。

> [!question]- 题 2：`RELSPEC` 一共有几个标准变量？其中哪个变量是数值型（`Num`）？
> 精确 **6 个**：`STUDYID`、`USUBJID`、`REFID`、`SPEC`、`PARENT`、`LEVEL`。只有 **`LEVEL` 是 `Num`**，其余 5 个都是 `Char`。

> [!question]- 题 3：原始采集样本（collected sample）在 `RELSPEC` 中的 `LEVEL` 与 `PARENT` 分别怎么填？
> **`LEVEL = 1`**，且 **`PARENT` 留空**（Section 8.8 p.440）。

> [!question]- 题 4：`RELSPEC` 中是否包含 `RELSTYPE`、`RELSPECID`、`RDOMAIN`、`IDVAR` 这些列？为什么？
> **都不包含。** Assumption 2 明确不需要 `RELREC` 中的变量；关系方向和层级完全由 `PARENT` 和 `LEVEL` 表达。

> [!question]- 题 5：一份原始组织 `SPC-001` 分成 2 份组织切片 `SPC-001-A`、`SPC-001-B`，再由 `SPC-001-B` 提取 1 份 `DNA` 样本 `SPC-001-B-1`。`relspec.xpt` 共几行？`SPC-001-B-1` 的 `PARENT` 和 `LEVEL` 分别是多少？
> 共 **4 行**（每个样本一行）。`SPC-001-B-1` 的 `PARENT = "SPC-001-B"`、**`LEVEL = 3`**、`SPEC = "DNA"`。

> [!question]- 题 6：根据 Section 8.8 Assumption 3，哪三套 CDISC CT 代码表可能适用于 `RELSPEC.SPEC`？
> **`SPEC (C77529)`**、**`SPECTYPE (C78734)`** 和 **`GENSMP (C111114)`**。

> [!question]- 题 7：如果一个混合样本（pool）由 3 个来自同一受试者的不同原始样本混合而成，能否在 `RELSPEC` 里为该 pool 的 `REFID` 写 3 行、分别填 3 个 `PARENT`？
> **不能。** `RELSPEC` 的 Primary Key 是 `STUDYID + USUBJID + REFID`，同一 `REFID` 在同一受试者内只能出现 1 次（单亲树）。多父来源关系应改用 `RELREC` 或 `SUPP--` 记录并在 `cSDRG` 说明。

---

## 相关笔记

- [[00_SDTM教程总索引]]
- [[08_关系结构总览_SUPP_RELREC_POOLDEF]]
- [[RELREC_记录关系]]
- [[RELSUB_受试者关系]]
- [[POOLDEF_池定义]]
- [[SUPP_补充限定]]
- [[DM_人口学]]
- [[BE_生物样本事件]]
- [[BS_生物样本发现]]
- [[GF_基因组学发现]]
- [[CP_细胞表型发现]]
- [[LB_实验室检查]]
- [[MB_微生物学样本]]
- [[IS_免疫原性样本评估]]
- [[09_DefineXML与Pinnacle21]]
- [[10_版本差异_v3.3与v3.4]]
