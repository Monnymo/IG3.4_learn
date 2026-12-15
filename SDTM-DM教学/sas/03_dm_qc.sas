/*==============================================================================
  程序名称: 03_dm_qc.sas
  程序目的: QC 程序员独立实现 DM 域，与主编程结果比对
  核心原则: QC 不是把主程序复制一遍！要刻意换一种实现方式，
            这样两边犯同一个错的概率才会降低。
  本例与主编程的差异:
    - 日期转换：主程序用 translate + 宏；QC 用 scan 拆解 + catx 拼接
    - CT 映射 ：主程序用 if/else；QC 用 PROC FORMAT + put()
    - 取极值  ：主程序用排序 + first/last；QC 用"数值前缀键 + PROC SQL min/max"
    - 最后一天: 主程序用排序取最后一条；QC 用 SQL 相关子查询
    - 组别逻辑: 主程序用 DATA step 分支；QC 用 PROC SQL 的 CASE WHEN
==============================================================================*/
%let root = E:\ZA\ZA\SDTM-DM教学;
%include "&root.\sas\00_setup.sas";

/*------------------------------------------------------------------------------
  1) 受控术语映射改用 format
  陷阱: value 格式如果没写 other=，put() 遇到匹配不上的值会"原样返回"，
        脏值就被悄悄带进 SDTM 了 —— 一定要写 other=''
------------------------------------------------------------------------------*/
proc format;
  value $sexmap 'MALE'='M' 'FEMALE'='F' 'UNKNOWN'='U' 'U'='U' other='';
  value $cntmap 'CHINA'='CHN' 'USA'='USA' other='';
  value $ageu   'MONTH'='MONTHS' 'WEEK'='WEEKS' 'DAY'='DAYS' other='YEARS';
run;

/*------------------------------------------------------------------------------
  2) 人口学：另一种日期拼接写法（scan 拆 + catx 拼）
  好处: 部分日期 '1979/07' 只有两个片段，catx 自动得到 '1979-07'，天然安全
------------------------------------------------------------------------------*/
data qc_dm;
  length STUDYID $20 DOMAIN $2 USUBJID $40 SUBJID $20 SITEID $10
         BRTHDTC $25 RFICDTC $25 RFSTDTC $25 DTHDTC $25 DTHFL $1
         AGE 8 AGEU $10 SEX $2 RACE $40 ETHNIC $40 COUNTRY $3
         RANDDTC $25 EOSDTC $25 LASTDTC $25 ARMCD_RAW $20 _u $10;

  set raw.dm(rename=(SEX=SEX_RAW RACE=RACE_RAW ETHNIC=ETHNIC_RAW
                     COUNTRY=COUNTRY_RAW AGETXT=AGE_RAW
                     BRTHDAT=BRTH_RAW ICFDAT=ICF_RAW ICFTIM=ICFTM_RAW
                     RANDDAT=RAND_RAW RANDTIM=RANDTM_RAW RANDARM=ARMCD_RAW
                     EOSDAT=EOS_RAW EOSTIM=EOSTM_RAW
                     DTHDAT=DTH_RAW DTHFL=DTHFL_RAW
                     SCRNFAIL=SCRN_RAW LASTDT=LAST_RAW));

  STUDYID = strip(STUDYID);
  DOMAIN  = 'DM';
  SITEID  = strip(SITEID);
  SUBJID  = strip(SUBJID);
  USUBJID = cats(STUDYID, '-', SITEID, '-', SUBJID);

  /* ---- 日期：scan 拆解 + catx 拼接 ---- */
  BRTHDTC = catx('-', scan(BRTH_RAW,1,'/'), scan(BRTH_RAW,2,'/'), scan(BRTH_RAW,3,'/'));
  RANDDTC = catx('-', scan(RAND_RAW,1,'/'), scan(RAND_RAW,2,'/'), scan(RAND_RAW,3,'/'));
  EOSDTC  = catx('-', scan(EOS_RAW,1,'/'),  scan(EOS_RAW,2,'/'),  scan(EOS_RAW,3,'/'));
  LASTDTC = catx('-', scan(LAST_RAW,1,'/'), scan(LAST_RAW,2,'/'), scan(LAST_RAW,3,'/'));
  DTHDTC  = catx('-', scan(DTH_RAW,1,'/'),  scan(DTH_RAW,2,'/'),  scan(DTH_RAW,3,'/'));

  /* 完整日期才允许拼时间 */
  if lengthn(RANDDTC) = 10 and not missing(RANDTM_RAW) then
    RANDDTC = cats(RANDDTC, 'T', strip(RANDTM_RAW));
  if lengthn(EOSDTC) = 10 and not missing(EOSTM_RAW) then
    EOSDTC = cats(EOSDTC, 'T', strip(EOSTM_RAW));

  RFICDTC = catx('-', scan(ICF_RAW,1,'/'), scan(ICF_RAW,2,'/'), scan(ICF_RAW,3,'/'));
  if lengthn(RFICDTC) = 10 and not missing(ICFTM_RAW) then
    RFICDTC = cats(RFICDTC, 'T', strip(ICFTM_RAW));

  /* ---- 死亡标记 ---- */
  if upcase(strip(DTHFL_RAW)) = 'Y' or lengthn(DTHDTC) > 0 then DTHFL = 'Y';

  /* ---- RFSTDTC：随机化日期时间 ---- */
  RFSTDTC = RANDDTC;

  /* ---- CT 映射用 format ---- */
  SEX     = put(upcase(strip(SEX_RAW)), $sexmap.);
  COUNTRY = put(upcase(strip(COUNTRY_RAW)), $cntmap.);
  RACE    = upcase(strip(RACE_RAW));
  ETHNIC  = upcase(strip(ETHNIC_RAW));

  /* ---- 年龄：用正则去掉非数字（与主程序的 compress('kd') 等价但写法不同） ----
     陷阱：SAS 的 PRXCHANGE 不支持 Perl 的 /g 修饰符！
           "全部替换"要靠第二个参数 times = -1 来实现。 */
  if not missing(AGE_RAW) then do;
    if prxmatch('/\d/', AGE_RAW) then
      AGE = input(prxchange('s/\D//', -1, AGE_RAW), best.);
    _u = '';
    if      index(upcase(AGE_RAW), 'MONTH') then _u = 'MONTH';
    else if index(upcase(AGE_RAW), 'WEEK')  then _u = 'WEEK';
    else if index(upcase(AGE_RAW), 'DAY')   then _u = 'DAY';
    AGEU = put(_u, $ageu.);
  end;
  else if lengthn(BRTHDTC) = 10 and lengthn(RFSTDTC) >= 10 then do;
    AGE  = int((input(substr(RFSTDTC,1,10), yymmdd10.)
              - input(BRTHDTC, yymmdd10.)) / 365.25);
    AGEU = 'YEARS';
  end;
  if missing(AGE) then AGEU = '';

  keep STUDYID DOMAIN USUBJID SUBJID SITEID BRTHDTC RFICDTC RFSTDTC
       DTHDTC DTHFL AGE AGEU SEX RACE ETHNIC COUNTRY
       ARMCD_RAW SCRN_RAW EOSDTC LASTDTC RACE_RAW RACEOTH;
run;

/*------------------------------------------------------------------------------
  3) 给药：ISO 化 + 构造"数值前缀键"，用 SQL min/max 取极值
  思路  : 把 '可比较的数值' 和 '原始字符' 拼成一个键，
          min/max 之后用 scan 取回原始字符 —— 避免"取到数值却丢了字符"
------------------------------------------------------------------------------*/
data qc_ex;
  length USUBJID $40 EXTRT $40 EXSTDTC $25 EXENDTC $25 ENDC $25
         _kst $60 _ken $60;
  set raw.ex;

  USUBJID = cats(strip(STUDYID), '-', strip(SITEID), '-', strip(SUBJID));

  EXSTDTC = catx('-', scan(EXSTDAT,1,'/'), scan(EXSTDAT,2,'/'), scan(EXSTDAT,3,'/'));
  if lengthn(EXSTDTC) = 10 and not missing(EXSTTIM) then
    EXSTDTC = cats(EXSTDTC, 'T', strip(EXSTTIM));

  EXENDTC = catx('-', scan(EXENDAT,1,'/'), scan(EXENDAT,2,'/'), scan(EXENDAT,3,'/'));
  if lengthn(EXENDTC) = 10 and not missing(EXENTIM) then
    EXENDTC = cats(EXENDTC, 'T', strip(EXENTIM));

  /* 末次给药结束：EXENDTC 缺失时回退 EXSTDTC */
  if lengthn(EXENDTC) > 0 then ENDC = EXENDTC; else ENDC = EXSTDTC;

  /* 数值前缀键（秒）；部分日期不参与 */
  if lengthn(EXSTDTC) >= 10 then do;
    _n1 = input(substr(EXSTDTC,1,10), yymmdd10.) * 86400;
    if lengthn(EXSTDTC) > 10 then _n1 = _n1 + input(substr(EXSTDTC,12), time8.);
    _kst = cats(put(_n1, z20.), '|', EXSTDTC);
  end;
  if lengthn(ENDC) >= 10 then do;
    _n2 = input(substr(ENDC,1,10), yymmdd10.) * 86400;
    if lengthn(ENDC) > 10 then _n2 = _n2 + input(substr(ENDC,12), time8.);
    _ken = cats(put(_n2, z20.), '|', ENDC);
  end;

  keep USUBJID EXTRT EXSTDTC EXENDTC ENDC _kst _ken;
run;

proc sql;
  create table qc_ex_agg as
  select USUBJID,
         min(_kst) as _kst_min length=60,
         max(_ken) as _ken_max length=60,
         count(*)  as EXN,
         min(EXTRT) as TRTNAM length=40
  from qc_ex
  group by USUBJID;
quit;

data qc_ex_agg2;
  length RFXSTDTC $25 RFXENDTC $25;
  set qc_ex_agg;
  RFXSTDTC = scan(_kst_min, 2, '|');
  RFXENDTC = scan(_ken_max, 2, '|');
  keep USUBJID RFXSTDTC RFXENDTC EXN TRTNAM;
run;

/*------------------------------------------------------------------------------
  4) 实际治疗与计划外治疗识别
------------------------------------------------------------------------------*/
proc sql;
  create table qc_trt as
  select a.USUBJID,
         max(case when b.ARMCD = '' then 1 else 0 end)              as UNPLAN_FL,
         min(case when b.ARMCD = '' then a.EXTRT else '' end)       as UNPLAN_TRT length=40,
         min(b.ARMCD)                                               as ACTARMCD_IN length=20,
         min(b.ARM)                                                 as ACTARM_IN   length=40
  from qc_ex a
  left join raw.ta b
    on strip(a.EXTRT) = strip(b.ARM)
  group by a.USUBJID;

  create table qc_plan as
  select a.USUBJID, b.ARM as ARM_PLAN length=40
  from qc_dm a
  left join raw.ta b
    on strip(a.ARMCD_RAW) = strip(b.ARMCD);
quit;

/*------------------------------------------------------------------------------
  5) RFPENDTC：把日期堆成长表，用"相关子查询取最大数值所在行"
------------------------------------------------------------------------------*/
data qc_dt;
  length USUBJID $40 DTC $25;
  set qc_ex(keep=USUBJID EXSTDTC EXENDTC);
  DTC = EXSTDTC; output;
  DTC = EXENDTC; output;
run;

data qc_dt2;
  length USUBJID $40 DTC $25;
  set raw.sv;
  USUBJID = cats(strip(STUDYID), '-', strip(SITEID), '-', strip(SUBJID));
  DTC = catx('-', scan(SVSTDAT,1,'/'), scan(SVSTDAT,2,'/'), scan(SVSTDAT,3,'/'));
  output;
run;

data qc_dt3;
  length USUBJID $40 DTC $25;
  set qc_dm(keep=USUBJID RFICDTC EOSDTC LASTDTC DTHDTC);
  DTC = RFICDTC; output;
  DTC = EOSDTC;  output;
  DTC = LASTDTC; output;
  DTC = DTHDTC;  output;
run;

data qc_dt_all;
  length USUBJID $40 DTC $25 _n 8;
  set qc_dt qc_dt2 qc_dt3;
  if lengthn(DTC) < 10 then delete;                 /* 空值与部分日期都不参与 */
  _n = input(substr(DTC,1,10), yymmdd10.) * 86400;
  if lengthn(DTC) > 10 then _n = _n + input(substr(DTC,12), time8.);
run;

/* 陷阱（QC 自己踩到并修掉的坑）：
   相关子查询在"最大日期并列"时会返回多行！
   例如同一受试者末次给药的 EXSTDTC 与 EXENDTC 完全相同，_n 一样，
   于是 dm 里凭空多出一条记录（14 行 vs 主程序 13 行）。
   解决：外层再加 group by + max(DTC) 做去重。 */
proc sql;
  create table qc_rfpen as
  select a.USUBJID, max(a.DTC) as RFPENDTC length=25
  from qc_dt_all a
  where a._n = (select max(b._n) from qc_dt_all b where b.USUBJID = a.USUBJID)
  group by a.USUBJID;
quit;

/*------------------------------------------------------------------------------
  6) 最终拼装：用 PROC SQL + CASE WHEN（与主程序的 DATA step 分支不同）
------------------------------------------------------------------------------*/
proc sql;
  create table qc_dm_final as
  select d.STUDYID, d.DOMAIN, d.USUBJID, d.SUBJID, d.SITEID,
         d.RFSTDTC,
         case when e.EXN > 0            then e.RFXENDTC
              when d.ARMCD_RAW ne ''     then d.EOSDTC
              else '' end                                            as RFENDTC length=25,
         e.RFXSTDTC,
         e.RFXENDTC,
         d.RFICDTC,
         p.RFPENDTC,
         d.DTHDTC, d.DTHFL,
         d.BRTHDTC, d.AGE, d.AGEU, d.SEX, d.RACE, d.ETHNIC,

         /* 计划组别 */
         case when d.ARMCD_RAW ne '' then strip(d.ARMCD_RAW) else '' end as ARMCD length=20,
         case when d.ARMCD_RAW ne '' then strip(pl.ARM_PLAN)  else '' end as ARM   length=40,

         /* 实际组别 */
         case when e.EXN > 0 and t.UNPLAN_FL = 0 then strip(t.ACTARMCD_IN) else '' end as ACTARMCD length=20,
         case when e.EXN > 0 and t.UNPLAN_FL = 0 then strip(t.ACTARM_IN)   else '' end as ACTARM   length=40,

         /* ARMNRS */
         case when e.EXN > 0 and t.UNPLAN_FL = 1 then 'UNPLANNED TREATMENT'
              when e.EXN > 0                      then ''
              when d.ARMCD_RAW ne ''              then 'ASSIGNED, NOT TREATED'
              when upcase(strip(d.SCRN_RAW)) = 'Y' then 'SCREEN FAILURE'
              else 'NOT ASSIGNED' end                                        as ARMNRS length=30,

         case when e.EXN > 0 and t.UNPLAN_FL = 1 then strip(t.UNPLAN_TRT) else '' end as ACTARMUD length=40,
         d.COUNTRY
  from qc_dm d
  left join qc_ex_agg2 e  on d.USUBJID = e.USUBJID
  left join qc_trt     t  on d.USUBJID = t.USUBJID
  left join qc_plan    pl on d.USUBJID = pl.USUBJID
  left join qc_rfpen   p  on d.USUBJID = p.USUBJID;
quit;

/*------------------------------------------------------------------------------
  7) 标准化：顺序 / label / length 必须与主编程完全一致
------------------------------------------------------------------------------*/
data qc_dm_std;
  length STUDYID $20 DOMAIN $2 USUBJID $40 SUBJID $20
         RFSTDTC $25 RFENDTC $25 RFXSTDTC $25 RFXENDTC $25
         RFICDTC $25 RFPENDTC $25 DTHDTC $25 DTHFL $1
         SITEID $10 BRTHDTC $25 AGE 8 AGEU $10
         SEX $2 RACE $40 ETHNIC $40
         ARMCD $20 ARM $40 ACTARMCD $20 ACTARM $40
         ARMNRS $30 ACTARMUD $40 COUNTRY $3;
  set qc_dm_final;

  attrib STUDYID   label='Study Identifier'
         DOMAIN    label='Domain Abbreviation'
         USUBJID   label='Unique Subject Identifier'
         SUBJID    label='Subject Identifier for the Study'
         RFSTDTC   label='Subject Reference Start Date/Time'
         RFENDTC   label='Subject Reference End Date/Time'
         RFXSTDTC  label='Date/Time of First Study Treatment'
         RFXENDTC  label='Date/Time of Last Study Treatment'
         RFICDTC   label='Date/Time of Informed Consent'
         RFPENDTC  label='Date/Time of End of Participation'
         DTHDTC    label='Date/Time of Death'
         DTHFL     label='Subject Death Flag'
         SITEID    label='Study Site Identifier'
         BRTHDTC   label='Date/Time of Birth'
         AGE       label='Age'
         AGEU      label='Age Units'
         SEX       label='Sex'
         RACE      label='Race'
         ETHNIC    label='Ethnicity'
         ARMCD     label='Planned Arm Code'
         ARM       label='Description of Planned Arm'
         ACTARMCD  label='Actual Arm Code'
         ACTARM    label='Description of Actual Arm'
         ARMNRS    label='Reason Arm and/or Actual Arm is Null'
         ACTARMUD  label='Description of Unplanned Actual Arm'
         COUNTRY   label='Country';

  keep STUDYID DOMAIN USUBJID SUBJID RFSTDTC RFENDTC RFXSTDTC RFXENDTC
       RFICDTC RFPENDTC DTHDTC DTHFL SITEID BRTHDTC AGE AGEU SEX RACE ETHNIC
       ARMCD ARM ACTARMCD ACTARM ARMNRS ACTARMUD COUNTRY;
run;

proc sort data=qc_dm_std out=qcsdtm.dm;
  by STUDYID USUBJID;
run;

/*------------------------------------------------------------------------------
  8) QC 版 SUPPDM（同样的规则，换一种取数方式）
------------------------------------------------------------------------------*/
proc sql;
  create table qcsdtm.suppdm as
  select STUDYID,
         'DM'            as RDOMAIN  length=2,
         USUBJID,
         ''              as IDVAR    length=8,
         ''              as IDVARVAL length=40,
         'RACEOTH'       as QNAM     length=8,
         'Race Other Text' as QLABEL length=40,
         strip(RACEOTH)  as QVAL     length=200,
         'CRF'           as QORIG    length=20,
         ''              as QEVAL    length=20
  from qc_dm
  where upcase(strip(RACE_RAW)) = 'OTHER';
quit;

%put NOTE: 03_dm_qc.sas 执行完毕;
