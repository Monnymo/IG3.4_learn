/*==============================================================================
  程序名称: 04_compare.sas
  程序目的: 主编程 vs QC 结果比对（值 + 元数据），并做提交前自检
  比对三层:
    1) 记录数 / Key 唯一性
    2) 变量值      —— PROC COMPARE
    3) 元数据(顺序/长度/label) —— 查 sashelp.vcolumn 后 SQL 比对
  真实项目里还要加: P21 校验、log 检查、Define.xml 与 spec 一致性检查
==============================================================================*/
%let root = E:\ZA\ZA\SDTM-DM教学;
%include "&root.\sas\00_setup.sas";

/*------------------------------------------------------------------------------
  1) 记录数与唯一性
------------------------------------------------------------------------------*/
title "1) 记录数与 Key 唯一性";
proc sql;
  select 'PROD' as src length=6, count(*) as n_rows, count(distinct USUBJID) as n_subj
    from sdtm.dm
  union all
  select 'QC', count(*), count(distinct USUBJID) from qcsdtm.dm;
quit;
title;

/*------------------------------------------------------------------------------
  2) 值比对
  要点:
    - id 语句指定 Key 变量，PROC COMPARE 会按 key 对齐后再比
    - listall 把所有差异都列出来（默认只列前若干条）
    - criterion= 指定数值比较容差；DM 里 AGE 是整数，用 0 即可
    - 加 out= 把差异落成数据集，方便写差异报告
------------------------------------------------------------------------------*/
title "2) 主编程 vs QC 值比对（DM）";
proc compare base=sdtm.dm compare=qcsdtm.dm
             listall criterion=0
             out=dm_diff outnoequal;
  id STUDYID USUBJID;
run;
title;

title "2b) 主编程 vs QC 值比对（SUPPDM）";
proc compare base=sdtm.suppdm compare=qcsdtm.suppdm
             listall criterion=0
             out=suppdm_diff outnoequal;
  id STUDYID RDOMAIN USUBJID QNAM;
run;
title;

/*------------------------------------------------------------------------------
  3) 元数据比对：变量顺序 / 长度 / 类型 / label
  为什么单独做：PROC COMPARE 只比"值"，不会告诉你"变量顺序或 label 不一致"，
              而这些恰恰是 P21 会报的问题
------------------------------------------------------------------------------*/
proc sql;
  create table meta_prod as
  select name, varnum, type, length, label
  from sashelp.vcolumn where libname='SDTM' and memname='DM';

  create table meta_qc as
  select name, varnum, type, length, label
  from sashelp.vcolumn where libname='QCSDTM' and memname='DM';

  create table meta_diff as
  select coalesce(p.name, q.name) as name length=8,
         p.varnum as prod_order, q.varnum as qc_order,
         p.length as prod_len,   q.length as qc_len,
         p.label  as prod_label, q.label  as qc_label
  from meta_prod p
  full join meta_qc q
    on p.name = q.name
  where p.varnum ne q.varnum
     or p.length ne q.length
     or p.label  ne q.label
     or p.name is null
     or q.name is null;
quit;

title "3) 元数据差异（空 = 完全一致）";
proc print data=meta_diff noobs width=min;
run;
title;

/*------------------------------------------------------------------------------
  4) 提交前自检清单（把 IG 的硬性要求写成程序断言）
------------------------------------------------------------------------------*/
title "4) 提交前自检";
proc sql;
  /* 4.1 Required 变量不能整列为空 */
  select 'STUDYID' as var length=10, count(*) as n_miss from sdtm.dm where missing(STUDYID)
  union all select 'DOMAIN',  count(*) from sdtm.dm where missing(DOMAIN)
  union all select 'USUBJID', count(*) from sdtm.dm where missing(USUBJID)
  union all select 'SUBJID',  count(*) from sdtm.dm where missing(SUBJID)
  union all select 'SITEID',  count(*) from sdtm.dm where missing(SITEID)
  union all select 'SEX',     count(*) from sdtm.dm where missing(SEX)
  union all select 'COUNTRY', count(*) from sdtm.dm where missing(COUNTRY);

  /* 4.2 CT 值域检查：不在允许值里的必须为 0 条 */
  select 'SEX 值域' as chk length=12, count(*) as n_bad
    from sdtm.dm where SEX not in ('M','F','U','UNDIFFERENTIATED') and not missing(SEX)
  union all
  select 'AGEU 值域', count(*)
    from sdtm.dm where AGEU not in ('DAYS','HOURS','MONTHS','WEEKS','YEARS') and not missing(AGEU)
  union all
  select 'DTHFL 值域', count(*)
    from sdtm.dm where DTHFL not in ('Y') and not missing(DTHFL)
  union all
  select 'ARMNRS 值域', count(*)
    from sdtm.dm where ARMNRS not in ('SCREEN FAILURE','NOT ASSIGNED',
                                      'ASSIGNED, NOT TREATED','UNPLANNED TREATMENT')
                   and not missing(ARMNRS);

  /* 4.3 逻辑一致性：ARM 为空时 ARMNRS 必须有值 */
  select 'ARM空但ARMNRS空' as chk length=20, count(*) as n_bad
    from sdtm.dm where missing(ARMCD) and missing(ARMNRS)
  union all
  select 'RFENDTC早于RFSTDTC', count(*)
    from sdtm.dm where not missing(RFSTDTC) and not missing(RFENDTC)
                   and RFENDTC < RFSTDTC;
quit;
title;

%put NOTE: 04_compare.sas 执行完毕;
