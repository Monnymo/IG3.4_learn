---
title: 05 QC 双编程 / P21 / Define.xml
tags:
  - SDTM
  - QC
  - Pinnacle21
  - DefineXML
created: 2026-12-06
source: D:/project/KFD-OX-1-001_SP_SA/sdtm_learn
verified: SAS 9.4 实跑通过（主编程 vs QC 零差异）
---
导航：[[00_索引]] ｜ 上一章 [[04_编程实现]] ｜ 下一章 [[06_从DM到其他域]]

# 05 QC 双编程 + P21 校验 + Define.xml

> 对应代码：[[03_dm_qc.sas]]（QC 独立实现）、[[04_compare.sas]]（比对与自检）。

---

## 1. QC 双编程是什么

| 角色 | 做什么 | 不做什么 |
|---|---|---|
| 主编程（production） | 按 spec 写程序，产出 `sdtm.dm` | — |
| QC 程序员 | **只看 spec**，独立写一套程序，产出 `qcsdtm.dm`，然后比对 | 不看主程序的代码 |

**为什么必须独立**：

- 如果 QC 只是把主程序复制一遍，两边犯同一个错的概率是 100%，QC 就失去意义。
- 独立实现时**刻意换写法**，同一个逻辑用两种手段实现，
  任何一边写错都会在比对时暴露。

本例 QC 与主编程的写法差异（[[03_dm_qc.sas]] 里逐条注释了）：

| 环节 | 主编程 | QC |
|---|---|---|
| 日期转换 | `translate` + 宏 | `scan` 拆解 + `catx` 拼接 |
| CT 映射 | `if / else if` | `PROC FORMAT` + `put()` |
| 取极值 | 排序 + `first./last.` | 数值前缀键 + `PROC SQL min/max` |
| 最后已知日期 | 长表 + 排序取最后 | SQL 相关子查询 |
| 组别逻辑 | DATA step 分支 | `PROC SQL` + `CASE WHEN` |
| 年龄提取 | `compress(x,,'kd')` | `prxchange` 正则 |

---

## 2. QC 程序怎么写

结构和主程序一样（9 步），只是实现手段不同。以 CT 映射为例：

```sas
proc format;
  value $sexmap 'MALE'='M' 'FEMALE'='F' 'UNKNOWN'='U' 'U'='U' other='';
  value $cntmap 'CHINA'='CHN' 'USA'='USA' other='';
  value $ageu   'MONTH'='MONTHS' 'WEEK'='WEEKS' 'DAY'='DAYS' other='YEARS';
run;

SEX     = put(upcase(strip(SEX_RAW)), $sexmap.);
COUNTRY = put(upcase(strip(COUNTRY_RAW)), $cntmap.);
```

> ⚠️ **`other=` 必须写**：value 格式如果没写 `other=`，`put()` 遇到匹配不上的值会
> **原样返回**，脏值就被悄悄带进 SDTM 了。这是 QC 最容易忽略的坑。

再看"取极值"的另一种实现（数值前缀键）：

```sas
/* 把"可比较的数值"和"原始字符"拼成一个键，min/max 之后用 scan 取回字符 */
_kst = cats(put(_n1, z20.), '|', EXSTDTC);

proc sql;
  create table qc_ex_agg as
  select USUBJID, min(_kst) as _kst_min length=60, max(_ken) as _ken_max length=60
  from qc_ex group by USUBJID;
quit;

RFXSTDTC = scan(_kst_min, 2, '|');
```

`put(_n1, z20.)` 补零成定长，保证字典序 = 数值序；`scan(...,2,'|')` 取回原始字符。

---

## 3. 比对：[[04_compare.sas]]

### 3.1 三层比对

| 层 | 检查什么 | 用什么 |
|---|---|---|
| 1 | 记录数、Key 唯一性 | `PROC SQL` 计数 |
| 2 | **变量值** | `PROC COMPARE` |
| 3 | **元数据**（顺序/长度/类型/label） | 查 `sashelp.vcolumn` 后 SQL 比对 |

> ⚠️ 很多人只做第 2 层。但 `PROC COMPARE` **不比元数据** ——
> 变量顺序错了、label 写错了，它一律说"值完全相等"，而 P21 会报。
> 所以第 3 层必须单独做。

### 3.2 PROC COMPARE 关键参数

```sas
proc compare base=sdtm.dm compare=qcsdtm.dm
             listall criterion=0
             out=dm_diff outnoequal;
  id STUDYID USUBJID;
run;
```

| 参数 | 作用 |
|---|---|
| `base=` / `compare=` | 基准数据集 / 比较数据集 |
| `id` | 指定 Key 变量，按 key 对齐后再比（**必须写**） |
| `listall` | 列出所有差异（默认只列一部分） |
| `criterion=0` | 数值比较容差；DM 的 AGE 是整数，用 0；含小数时用 `1e-9` 之类 |
| `out=` + `outnoequal` | 把不等的观测输出成数据集，方便写差异报告 |

看结果重点看这两行：

```
部分比较变量不等的观测数: 0。
NOTE: 未找到不等值。所有比较的值都完全相等。
```

### 3.3 元数据比对

```sas
proc sql;
  create table meta_prod as select name, varnum, type, length, label
    from sashelp.vcolumn where libname='SDTM'   and memname='DM';
  create table meta_qc   as select name, varnum, type, length, label
    from sashelp.vcolumn where libname='QCSDTM' and memname='DM';

  create table meta_diff as
  select coalesce(p.name,q.name) as name length=8,
         p.varnum as prod_order, q.varnum as qc_order,
         p.length as prod_len,   q.length as qc_len,
         p.label  as prod_label, q.label  as qc_label
  from meta_prod p full join meta_qc q on p.name = q.name
  where p.varnum ne q.varnum or p.length ne q.length
     or p.label ne q.label or p.name is null or q.name is null;
quit;
```

`meta_diff` **为空** = 变量名、顺序、长度、label 完全一致。

> 注意：`sashelp.vcolumn` 里的 `libname`/`memname` 是**大写**，写小写查不到。

---

## 4. 差异怎么处理

发现差异时，**不要直接改到"两边一致"就完事**，按这个流程：

1. **定位**：差异在哪一行、哪个变量、差多少。
2. **判断谁错**：对照 spec 的 Methods —— spec 说了算。
   - 主程序错 → 改主程序；
   - QC 错 → 改 QC；
   - **spec 写得不明确 → 先改 spec，再改两边**（这才是真正的根因）。
3. **记录**：差异原因、结论、修改版本，写进项目的 QC log / 差异说明。
4. **重跑 + 重新比对**，直到零差异。

### 本例的真实案例

第一次跑 QC 时，`qcsdtm.dm` 是 **14 行**，主程序是 **13 行**。

- 定位：多出来的一行是 `DEMO-001-01-001`。
- 原因：QC 用 SQL 相关子查询取"最大日期所在行"，
  而该受试者末次给药的 `EXSTDTC` 与 `EXENDTC` **完全相同**（并列最大）→ 返回两行。
- 修复：外层加 `group by USUBJID` + `max(DTC)` 去重。
- 结论：**QC 独立实现确实能抓到问题** —— 这次抓到的是 QC 自己的 bug，
  但同样的机制也会抓到主程序的 bug（主程序的"排序取最后一条"天然不会有并列问题）。

> 这就是"刻意换写法"的价值：如果 QC 只是复制主程序，这个坑永远不会暴露，
> 而一旦主程序将来改成 SQL 写法，bug 就会悄悄溜进提交数据。

---

## 5. P21（Pinnacle 21）校验

### 5.1 它做什么

P21 按 **SDTMIG + SDTM Conformance Rules + FDA/PMDA 业务规则** 检查你的数据集和 define.xml，
输出 Error / Warning / Notice，并给出规则编号（如 `SDxxxx`、`FDxxxx`）。

### 5.2 跑之前要准备

- 全部 SDTM 数据集（xpt 或 sas7bdat）
- `define.xml`
- 声明的 IG 版本、CT 版本、MedDRA 版本（**必须与实际一致**）

### 5.3 DM 域常见检查项（按类别）

| 类别 | 典型检查内容 | 常见触发原因 |
|---|---|---|
| 结构 | 必需变量是否存在、变量顺序、label 与 IG 是否一致 | 手写 spec 抄错 label/顺序 |
| 值域 | 值是否在 codelist 内、是否大小写不符 | 直接把采集值放进去 |
| 格式 | ISO 8601 合法性、日期是否有非法值 | 悬空 `T`、部分日期拼时间、`2026-02-30` |
| 唯一性 | `USUBJID` 是否唯一、Key 是否唯一 | DM 出现重复行 |
| 一致性 | `ARMCD` 是否存在于 TA；ARM 空时 ARMNRS 是否有值 | 组别逻辑写错 |
| 参考日期 | 随机化/给药受试者的 `RFSTDTC`/`RFXSTDTC` 是否有值；`RFENDTC >= RFSTDTC` | 定义与实际不符 |
| 定义一致性 | define.xml 的 Role/Core/Origin 与 IG 是否一致 | spec 填错 |
| 长度 | 字符长度是否与 define 声明一致、是否超 200 | 长度声明不一致 |

> ⚠️ 规则编号随 P21 版本和启用的规则集变化，**以你实际跑出的报告为准**，
> 不要背编号。要背的是"哪几类问题最容易出现"。

### 5.4 报错处理流程

1. 打开报告，按 **Severity**（Error 优先）和 **Domain**（先 DM）排序。
2. 每条错误问三个问题：
   - 是**数据问题**（值错了）→ 改程序或回溯数据管理；
   - 是**元数据问题**（label/顺序/define）→ 改 spec 与 define.xml；
   - 是**规则与项目约定冲突**（如 FDA TCG 与 IG 不一致）→ 写进 **SDRG** 说明理由，必要时与申办方确认。
3. Error 必须清零或逐条有说明；Warning 需评估；Notice 一般记录即可。

### 5.5 SDRG（Study Data Reviewer's Guide）

提交包里必须有的文档，用来说明：

- 采用的标准与版本；
- 与标准的**偏离**及理由；
- P21 中未清零的 Error/Warning 的解释；
- 数据处理中的特殊约定（如 RFSTDTC 的定义）。

**凡是你在 spec 里"自定义"的规则（RFSTDTC 用随机化、ARMNRS 的判定…），都应该在 SDRG 里能查到。**

---

## 6. Define.xml 2.1

### 6.1 它是什么

Define.xml 是 spec 的 XML 表达，监管方用它读懂你的数据集（变量含义、来源、codelist、推导方法）。
版本：`2.1`（现行为 2.1.x；2.0 已基本淘汰）。

### 6.2 核心结构

```xml
<ODM>
  <Study OID="ST.DEMO-001">
    <MetaDataVersion OID="MDV.DEMO-001.1" Name="Study Data Tabulation Model Metadata">
      <!-- 标准与版本 -->
      <def:Standards>
        <def:Standard OID="STD.1" Name="SDTMIG" Type="IG" Version="3.4"/>
        <def:Standard OID="STD.2" Name="SDTM"  Type="IG" Version="2.0"/>
      </def:Standards>

      <!-- 数据集级：对应 spec 的 Datasets 表 -->
      <ItemGroupDef OID="IG.DM" Name="DM" Repeating="No" IsReferenceData="No"
                    Purpose="Tabulation" def:Structure="One record per subject"
                    def:Class="SPECIAL PURPOSE" def:ArchiveLocationID="LF.DM">
        <Description><TranslatedText>Demographics</TranslatedText></Description>
        <ItemRef ItemOID="IT.DM.STUDYID" OrderNumber="1" Mandatory="Yes" KeySequence="1"/>
        <ItemRef ItemOID="IT.DM.USUBJID" OrderNumber="3" Mandatory="Yes" KeySequence="2"/>
        ...
      </ItemGroupDef>

      <!-- 变量级：对应 spec 的 Variables 表 -->
      <ItemDef OID="IT.DM.AGE" Name="AGE" DataType="integer" Length="3"
               def:Role="Record Qualifier" SASFieldName="AGE">
        <Description><TranslatedText>Age</TranslatedText></Description>
        <def:Origin Type="Derived">
          <Description><TranslatedText>见 Method M7</TranslatedText></Description>
        </def:Origin>
        <def:MethodRef MethodOID="MT.M7"/>
      </ItemDef>

      <!-- 受控术语：对应 spec 的 CodeLists 表 -->
      <CodeList OID="CL.C66731" Name="Sex" DataType="text">
        <CodeListItem CodedValue="M"><Decode><TranslatedText>Male</TranslatedText></Decode></CodeListItem>
        ...
      </CodeList>

      <!-- 推导方法：对应 spec 的 Methods 表 -->
      <MethodDef OID="MT.M7" Name="AGE derivation" Type="Computation">
        <Description><TranslatedText>优先级1：采集值去非数字后转数值…</TranslatedText></Description>
      </MethodDef>
    </MetaDataVersion>
  </Study>
</ODM>
```

### 6.3 怎么生成

| 方式 | 说明 |
|---|---|
| **P21 Define.xml 生成器** | 用 spec（Excel）导入生成，最常用 |
| **R 包 `defineR`** | 开源，适合自动化流水线 |
| **SAS 宏自研** | 大厂/CRO 常见，从 spec 数据集批量生成 XML |
| 手工改 | 只用于小修小补 |

**关键**：define.xml 的内容必须与 spec 一致（变量、label、Role、Core、Origin、codelist、method），
P21 会校验 define 与数据集、与 IG 的三方一致性。

### 6.4 常见坑

1. `Length` 与数据集实际长度不一致 → P21 报错。
2. `Mandatory="Yes"` 与 IG 的 Core 不匹配（Req=Yes，Exp/Perm=No）。
3. codelist 只写 decode 忘写 submission value。
4. Origin 全部写 `Collected`。
5. Methods 描述与 spec 不一致（复制粘贴后忘了改）。
6. 声明的 IG/CT 版本与实际不符。

---

## 7. 提交前 Checklist

```
□ 主程序 log 无 ERROR（WARNING 逐条确认无害）
□ QC 程序 log 无 ERROR
□ PROC COMPARE 值差异 = 0
□ 元数据差异（顺序/长度/label）= 0
□ 记录数与 Key 唯一性检查通过
□ Required 变量无缺失、CT 值域无违规、逻辑一致性无违规
□ xpt 导出成功，字符长度 ≤200、label ≤40
□ P21 Error 清零（或 SDRG 逐条说明）
□ define.xml 与 spec 一致，版本声明正确
□ SDRG 写明所有偏离与自定义规则
```

---

## 8. 自测

1. 为什么 QC 不能看主程序代码？
2. `PROC COMPARE` 说"所有值完全相等"，能不能说明数据集没问题？为什么？
3. `put()` 用 value 格式时不写 `other=` 会怎样？
4. P21 报"变量 label 与 IG 不一致"，该改哪里？
5. Define.xml 里 `KeySequence` 对应 spec 的哪一列？

（答案见 [[07_练习与自测]]）

---

## 相关文件

- [[03_dm_qc.sas]]
- [[04_compare.sas]]
- [[05_review_dm.sas]]
- 返回 [[00_索引]]
