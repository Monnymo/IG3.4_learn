/*==============================================================================
  程序名称: 02_dm.sas
  程序目的: 按 SDTM Spec 生成 DM 域（主编程 / production）
  输入    : raw.dm  raw.ex  raw.sv  raw.ta
  输出    : sdtm.dm  sdtm.suppdm  data\xpt\dm.xpt  data\xpt\suppdm.xpt
  依赖    : 00_setup.sas
  版本    : V1.0（教学示例）
  ------------------------------------------------------------------------------
  编程套路（任何 SDTM 域都适用，DM 只是最简单的一个）：
    Step 0  准备工具宏
    Step 1  读原始数据 -> 统一命名 + 长度 + 基础清洗
    Step 2  文本日期 -> ISO 8601
    Step 3  受控术语（CT）映射
    Step 4  从其他域/表单聚合派生变量（DM 的 RFXSTDTC/RFXENDTC 来自 EX）
    Step 5  业务规则（ARM/ACTARM/ARMNRS 这类"要讲道理"的变量）
    Step 6  数据质量检查（唯一性、值域、TA 一致性）
    Step 7  标准化（变量顺序 / label / length）+ 排序 + 输出
    Step 8  SUPPDM（放不进标准变量的补充信息）
    Step 9  导出 xpt
==============================================================================*/
%let root = E:\ZA\ZA\SDTM-DM教学;
%include "&root.\sas\00_setup.sas";

/*==============================================================================
  Step 0  工具宏
==============================================================================*/

/*------------------------------------------------------------------------------
  宏 1: %mk_dtc  把 EDC 的文本日期(+时间) 转成 ISO 8601 字符
  用法    : %mk_dtc(out=目标变量, dat=日期文本变量, tim=时间文本变量)
  规则    :
    1) 日期为空            -> 结果为空（不要写成 'T' 或 'UK'）
    2) '2026/03/05'        -> '2026-03-05'
    3) '2026/03'（部分日期）-> '2026-03'，且【不允许】再拼时间
    4) 日期完整 + 时间存在  -> '2026-03-05T08:00'
  常见陷阱:
    - 直接 catx('T', 日期, 时间) 会在时间缺失时留下悬空的 'T'
    - 部分日期拼时间（如 '2026-03T08:00'）是【非法】ISO 8601，P21 会报错
    - 用 put(日期, yymmdd10.) 只适用于数值型 SAS 日期；EDC 导出多为文本
------------------------------------------------------------------------------*/
%macro mk_dtc(out=, dat=, tim=);
  if missing(&dat.) then &out. = '';
  else do;
    &out. = translate(strip(&dat.), '-', '/');          /* '/' 换成 '-' */
    %if "&tim." ne "" %then %do;
      if lengthn(&out.) = 10 and not missing(&tim.) then
        &out. = catx('T', &out., strip(&tim.));        /* catx 自动去空格 */
    %end;
  end;
%mend mk_dtc;

/*------------------------------------------------------------------------------
  宏 2: %iso2num  把 ISO 8601 字符转成"可比较大小"的数值（仅用于排序/取极值）
  用法    : %iso2num(var=ISO字符变量, out=数值变量)
  规则    : 完整日期才转换；部分日期（如 '2026-03'）返回缺失，不参与极值
  常见陷阱:
    - 直接对 ISO 字符取 min/max 看似可行（字典序≈时间序），但遇到部分日期
      （'2026-03' vs '2026-03-01'）就会得出错误结论
    - 转换结果单位是"秒"，是真正的 SAS datetime，可直接比较
------------------------------------------------------------------------------*/
%macro iso2num(var=, out=);
  if lengthn(&var.) >= 10 then do;
    &out. = input(substr(&var., 1, 10), yymmdd10.) * 86400;
    if lengthn(&var.) > 10 then
      &out. = &out. + input(substr(&var., 12), time8.);  /* 跳过第 11 位的 'T' */
  end;
  else &out. = .;
%mend iso2num;

/*==============================================================================
  Step 1  读 raw.dm，统一命名与长度
  关键点  : 用 rename 把原始变量改成 *_IN，避免与 SDTM 标准变量同名冲突
            （EDC 里常有 SEX/RACE 这类与 SDTM 同名的列，若不 rename，
              后面赋值会沿用原始长度和原始值，是最常见的"脏数据"来源）
==============================================================================*/
data dm01;
  /* 标准变量：先声明长度，保证后面赋值不会被截断 */
  length STUDYID $20 DOMAIN $2 USUBJID $40 SUBJID $20 SITEID $10
         BRTHDTC $25 RFICDTC $25 RFSTDTC $25 RFENDTC $25
         RFXSTDTC $25 RFXENDTC $25 RFPENDTC $25 DTHDTC $25 DTHFL $1
         AGE 8 AGEU $10 SEX $2 RACE $40 ETHNIC $40
         ARMCD $20 ARM $40 ACTARMCD $20 ACTARM $40
         ARMNRS $30 ACTARMUD $40 COUNTRY $3
         /* 过程变量（下划线开头，最后 drop） */
         _RANDDTC $25 _EOSDTC $25 _LASTDTC $25 _age_txt $20;

  set raw.dm(rename=(SEX      = SEX_IN
                     RACE     = RACE_IN
                     ETHNIC   = ETHNIC_IN
                     COUNTRY  = COUNTRY_IN
                     AGETXT   = AGE_IN
                     BRTHDAT  = BRTH_IN
                     ICFDAT   = ICFDT_IN
                     ICFTIM   = ICFTM_IN
                     RANDDAT  = RANDDT_IN
                     RANDTIM  = RANDTM_IN
                     RANDARM  = ARMCD_IN
                     EOSDAT   = EOSDT_IN
                     EOSTIM   = EOSTM_IN
                     DTHDAT   = DTHDT_IN
                     DTHFL    = DTHFL_IN
                     SCRNFAIL = SCRN_IN
                     LASTDT   = LASTDT_IN));

  /* ---- 1.1 标识变量 -------------------------------------------------------- */
  STUDYID = strip(STUDYID);
  DOMAIN  = 'DM';                                   /* 常量，Assigned */
  SITEID  = strip(SITEID);
  SUBJID  = strip(SUBJID);                          /* 必须保持字符，保住前导零 */
  USUBJID = catx('-', STUDYID, SITEID, SUBJID);     /* 派生：STUDYID-SITEID-SUBJID */

  /* ---- 1.2 日期时间 -> ISO 8601 -------------------------------------------- */
  %mk_dtc(out=BRTHDTC,  dat=BRTH_IN,  tim=);
  %mk_dtc(out=RFICDTC,  dat=ICFDT_IN,  tim=ICFTM_IN);
  %mk_dtc(out=_RANDDTC, dat=RANDDT_IN, tim=RANDTM_IN);
  %mk_dtc(out=_EOSDTC,  dat=EOSDT_IN,  tim=EOSTM_IN);
  %mk_dtc(out=_LASTDTC, dat=LASTDT_IN, tim=);
  %mk_dtc(out=DTHDTC,   dat=DTHDT_IN,  tim=);

  /* ---- 1.3 死亡标记：DTHFL 只允许 'Y' 或空 --------------------------------- */
  if upcase(strip(DTHFL_IN)) = 'Y' or not missing(DTHDTC) then DTHFL = 'Y';

  /* ---- 1.4 参考起止日期（RFSTDTC/RFENDTC 由申办方定义，见 Spec 的 Methods） -- */
  /* 本示例定义：RFSTDTC = 随机化日期时间（所有随机化受试者都有值）              */
  RFSTDTC = _RANDDTC;
  /* RFENDTC 需要 RFXENDTC，等 Step 4 合并 EX 之后再定 */

  /* ---- 1.5 受控术语（CT）映射 ---------------------------------------------- */
  /* SEX：C66731，允许值 M / F / U / UNDIFFERENTIATED                           */
  if      upcase(strip(SEX_IN)) = 'MALE'            then SEX = 'M';
  else if upcase(strip(SEX_IN)) = 'FEMALE'          then SEX = 'F';
  else if upcase(strip(SEX_IN)) in ('UNKNOWN','U')  then SEX = 'U';
  else                                                   SEX = '';   /* 映射不到就留空，不要硬塞 */

  /* RACE：C74457（可扩展 codelist）。采集值本身已是 CT 值时只需 upcase        */
  RACE = upcase(strip(RACE_IN));

  /* ETHNIC：C66790，只有 HISPANIC OR LATINO / NOT HISPANIC OR LATINO          */
  ETHNIC = upcase(strip(ETHNIC_IN));

  /* COUNTRY：C66785，通常用 ISO 3166-1 Alpha-3                               */
  if      upcase(strip(COUNTRY_IN)) = 'CHINA' then COUNTRY = 'CHN';
  else if upcase(strip(COUNTRY_IN)) = 'USA'   then COUNTRY = 'USA';
  else                                            COUNTRY = '';

  /* ---- 1.6 年龄 ------------------------------------------------------------ */
  /* 优先级：① 采集到的年龄文本（可能混单位） ② 用出生日期与 RFSTDTC 推导       */
  if not missing(AGE_IN) then do;
    _age_txt = compress(AGE_IN, , 'kd');             /* 只保留数字：'45 Years' -> '45' */
    if not missing(_age_txt) then AGE = input(_age_txt, best.);
    if      index(upcase(AGE_IN), 'MONTH') then AGEU = 'MONTHS';
    else if index(upcase(AGE_IN), 'WEEK')  then AGEU = 'WEEKS';
    else if index(upcase(AGE_IN), 'DAY')   then AGEU = 'DAYS';
    else                                         AGEU = 'YEARS';
  end;
  else if lengthn(BRTHDTC) = 10 and lengthn(RFSTDTC) >= 10 then do;
    AGE  = floor((input(substr(RFSTDTC, 1, 10), yymmdd10.)
                - input(BRTHDTC, yymmdd10.)) / 365.25);
    AGEU = 'YEARS';
  end;
  /* 陷阱：AGE 为空时 AGEU 也要留空，否则会出现"有单位没数值"的怪记录 */
  if missing(AGE) then AGEU = '';

  keep STUDYID DOMAIN USUBJID SUBJID SITEID BRTHDTC RFICDTC RFSTDTC DTHDTC DTHFL
       AGE AGEU SEX RACE ETHNIC COUNTRY
       ARMCD_IN SCRN_IN _RANDDTC _EOSDTC _LASTDTC RACE_IN RACEOTH;
run;

/*==============================================================================
  Step 2  给药记录 -> ISO 8601 + 可比较数值
==============================================================================*/
data ex01;
  length USUBJID $40 EXTRT $40 EXSTDTC $25 EXENDTC $25 _end_tc $25;
  set raw.ex(rename=(EXSTDAT = ST_IN  EXSTTIM = STTM_IN
                     EXENDAT = EN_IN  EXENTIM = ENTM_IN));

  USUBJID = catx('-', strip(STUDYID), strip(SITEID), strip(SUBJID));
  %mk_dtc(out=EXSTDTC, dat=ST_IN, tim=STTM_IN);
  %mk_dtc(out=EXENDTC, dat=EN_IN, tim=ENTM_IN);

  /* RFXENDTC 的取值来源：优先 EXENDTC；没采集/缺失时回退到 EXSTDTC（IG 明确要求） */
  _end_tc = coalescec(EXENDTC, EXSTDTC);

  %iso2num(var=EXSTDTC, out=_st);
  %iso2num(var=_end_tc, out=_en);

  keep USUBJID EXTRT EXSTDTC EXENDTC _end_tc _st _en;
run;

/*==============================================================================
  Step 3  从 EX 聚合出 RFXSTDTC / RFXENDTC，并识别"实际接受了什么治疗"
  手法    : 排序 + first./last. 取极值（比 PROC SQL 更直观，且能保留原始字符值）
  陷阱    : 排序后取 first/last 之前，必须确认排序键包含唯一标识（USUBJID）
==============================================================================*/
proc sort data=ex01; by USUBJID _st; run;
data ex_first;                       /* 每个受试者最早的一次给药 */
  set ex01; by USUBJID;
  if first.USUBJID;
  keep USUBJID EXSTDTC;
  rename EXSTDTC = RFXSTDTC;
run;

proc sort data=ex01; by USUBJID _en; run;
data ex_last;                        /* 每个受试者最晚的一次给药结束 */
  set ex01; by USUBJID;
  if last.USUBJID;
  keep USUBJID _end_tc;
  rename _end_tc = RFXENDTC;
run;

/* 实际治疗：把 EXTRT 与 TA 的 ARM 匹配
   - 匹配不上 => 该药不在试验组别里 => 计划外治疗（UNPLANNED TREATMENT）
   - UNPLAN_TRT 用 min() 取回"匹配不上的那个药名"（min 会忽略空值）           */
proc sql;
  create table ex_trt as
  select a.USUBJID,
         count(*)                                                     as EXN,
         max(case when b.ARMCD is null then 1 else 0 end)             as UNPLAN_FL,
         min(case when b.ARMCD is null then a.EXTRT else '' end)      as UNPLAN_TRT length=40,
         min(b.ARMCD)                                                 as ACTARMCD_IN length=20,
         min(b.ARM)                                                   as ACTARM_IN   length=40
  from ex01 a
  left join raw.ta b
    on strip(a.EXTRT) = strip(b.ARM)
  group by a.USUBJID;
quit;

/* 计划组别描述：ARM 也必须来自 TA，不能自己拼 */
proc sql;
  create table plan_arm as
  select a.USUBJID, b.ARM as ARM_PLAN length=40
  from dm01 a
  left join raw.ta b
    on strip(a.ARMCD_IN) = strip(b.ARMCD);
quit;

/*==============================================================================
  Step 4  RFPENDTC = 该受试者"最后已知日期"
  手法    : 把所有日期来源"竖着"堆成一张长表 -> 排序 -> 取最后一条
  陷阱    : 部分日期不参与取极值（无法判断它是否更晚），必须先删掉
==============================================================================*/
data d_ex;
  length USUBJID $40 DTC $25 SRC $10;
  set ex01(keep=USUBJID EXSTDTC EXENDTC);
  SRC = 'EXSTDTC'; DTC = EXSTDTC; output;
  SRC = 'EXENDTC'; DTC = EXENDTC; output;
run;

data d_sv;
  length USUBJID $40 DTC $25 SRC $10;
  set raw.sv;
  USUBJID = catx('-', strip(STUDYID), strip(SITEID), strip(SUBJID));
  DTC = translate(strip(SVSTDAT), '-', '/');
  SRC = 'SVSTDTC'; output;
run;

data d_dm;
  length USUBJID $40 DTC $25 SRC $10;
  set dm01(keep=USUBJID RFICDTC _EOSDTC _LASTDTC DTHDTC);
  SRC = 'RFICDTC'; DTC = RFICDTC;  output;
  SRC = 'EOSDTC';  DTC = _EOSDTC;  output;
  SRC = 'LASTDTC'; DTC = _LASTDTC; output;
  SRC = 'DTHDTC';  DTC = DTHDTC;   output;
run;

data dt_all;
  length USUBJID $40 DTC $25 SRC $10 _n 8;
  set d_ex d_sv d_dm;
  if missing(DTC) then delete;
  %iso2num(var=DTC, out=_n);
  if missing(_n) then delete;        /* 部分日期不参与"取最晚" */
run;

proc sort data=dt_all; by USUBJID _n; run;
data rfpen;
  set dt_all; by USUBJID;
  if last.USUBJID;
  keep USUBJID DTC;
  rename DTC = RFPENDTC;
run;

/*==============================================================================
  Step 5  合并 + 业务规则（ARM / ACTARM / ARMNRS / RFENDTC）
==============================================================================*/
proc sort data=dm01;     by USUBJID; run;
proc sort data=plan_arm; by USUBJID; run;

data dm02;
  /* 陷阱（真实踩过）：字符变量的长度由"第一次赋值"决定。
     如果不写 length，ARMNRS 的长度会被最先出现的字面量
     'UNPLANNED TREATMENT'（19 位）定死，后面赋值
     'ASSIGNED, NOT TREATED'（22 位）就被截断成 'ASSIGNED, NOT TREAT'。 */
  length _treated 8
         ARMCD $20 ARM $40 ACTARMCD $20 ACTARM $40
         ARMNRS $30 ACTARMUD $40
         RFSTDTC $25 RFENDTC $25 RFXSTDTC $25 RFXENDTC $25 RFPENDTC $25;
  merge dm01(in=a)
        plan_arm(in=in_plan)
        ex_first(in=in_ex1)
        ex_last(in=in_ex2)
        ex_trt(in=in_trt)
        rfpen(in=in_pen);
  by USUBJID;
  if a;                                        /* 以人口学为主表 */
  if in_trt then _treated = 1; else _treated = 0;

  /* ---- 5.1 计划组别（来自随机化） ------------------------------------------ */
  if not missing(ARMCD_IN) then do;
    ARMCD = strip(ARMCD_IN);
    ARM   = strip(ARM_PLAN);                   /* 描述必须取自 TA */
  end;

  /* ---- 5.2 实际组别（来自实际给药） ---------------------------------------- */
  if _treated = 1 then do;
    if UNPLAN_FL = 1 then do;                  /* 用了 TA 之外的药 */
      ARMNRS   = 'UNPLANNED TREATMENT';
      ACTARMUD = strip(UNPLAN_TRT);
      /* ACTARMCD / ACTARM 保持为空 */
    end;
    else do;
      ACTARMCD = strip(ACTARMCD_IN);
      ACTARM   = strip(ACTARM_IN);
    end;
  end;
  else do;                                     /* 完全没有给药记录 */
    if not missing(ARMCD_IN)                  then ARMNRS = 'ASSIGNED, NOT TREATED';
    else if upcase(strip(SCRN_IN)) = 'Y'      then ARMNRS = 'SCREEN FAILURE';
    else                                            ARMNRS = 'NOT ASSIGNED';
  end;

  /* ---- 5.3 RFENDTC --------------------------------------------------------- */
  /* 本示例定义：已给药 -> 末次给药结束；随机但未给药 -> 结束/退出日期；其余留空 */
  if _treated = 1                     then RFENDTC = RFXENDTC;
  else if not missing(ARMCD_IN)       then RFENDTC = _EOSDTC;
  else                                     RFENDTC = '';

  keep STUDYID DOMAIN USUBJID SUBJID SITEID
       RFSTDTC RFENDTC RFXSTDTC RFXENDTC RFICDTC RFPENDTC DTHDTC DTHFL
       BRTHDTC AGE AGEU SEX RACE ETHNIC
       ARMCD ARM ACTARMCD ACTARM ARMNRS ACTARMUD COUNTRY
       ARMCD_IN ARM_PLAN;
run;

/*==============================================================================
  Step 6  数据质量检查（把 Spec 里的规则变成程序里的断言）
==============================================================================*/
proc sql noprint;
  select count(*), count(distinct USUBJID)
    into :_nrow, :_nsubj
  from dm02;

  /* 计划组别必须能在 TA 里找到 */
  select count(*) into :_badarm
  from dm02
  where not missing(ARMCD_IN) and missing(ARM_PLAN);
quit;

/* 陷阱 1：%put 的文本里不能出现分号——分号会提前结束 %put，
          后面的中文会被当成一条 SAS 语句，报 ERROR 217-322
   陷阱 2：%if ... %then 后面如果接单条语句、再跟 %else，SAS 9.4 会报
          "Expected %DO not found"；稳妥写法是 %then %do; ... %end; %else %do; ... %end; */
%put NOTE: DM 行数 = &_nrow 唯一受试者数 = &_nsubj;
%if %eval(&_nsubj) ne %eval(&_nrow) %then %do;
  %put WARNING: DM 存在重复受试者，请检查;
%end;
%if %eval(&_badarm) > 0 %then %do;
  %put WARNING: 有 &_badarm 条 ARMCD 不在 TA 中，请检查随机化数据;
%end;

/*==============================================================================
  Step 7  标准化：变量顺序 + label + length，排序后输出
  陷阱    : length/label 必须在这个"最终步"里统一声明；
            变量顺序用 attrib 的书写顺序控制（P21 会检查变量顺序）
==============================================================================*/
data dm_std;
  length STUDYID $20 DOMAIN $2 USUBJID $40 SUBJID $20
         RFSTDTC $25 RFENDTC $25 RFXSTDTC $25 RFXENDTC $25
         RFICDTC $25 RFPENDTC $25 DTHDTC $25 DTHFL $1
         SITEID $10 BRTHDTC $25 AGE 8 AGEU $10
         SEX $2 RACE $40 ETHNIC $40
         ARMCD $20 ARM $40 ACTARMCD $20 ACTARM $40
         ARMNRS $30 ACTARMUD $40 COUNTRY $3;
  set dm02;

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

/* DM 的 Key 变量是 STUDYID + USUBJID，输出前必须按 key 排序 */
proc sort data=dm_std out=sdtm.dm;
  by STUDYID USUBJID;
run;

/*==============================================================================
  Step 8  SUPPDM：标准变量放不下的补充信息
  结构固定  : STUDYID RDOMAIN USUBJID IDVAR IDVARVAL QNAM QLABEL QVAL QORIG QEVAL
  陷阱      : QNAM <= 8 字符且全大写；QLABEL <= 40 字符；IDVAR/IDVARVAL 指向
              父域里的具体记录，DM 是一人一行，所以留空
==============================================================================*/
data sdtm.suppdm;
  length STUDYID $20 RDOMAIN $2 USUBJID $40 IDVAR $8 IDVARVAL $40
         QNAM $8 QLABEL $40 QVAL $200 QORIG $20 QEVAL $20;
  set dm01(where=(upcase(strip(RACE_IN)) = 'OTHER'));
  RDOMAIN  = 'DM';
  IDVAR    = '';
  IDVARVAL = '';
  QNAM     = 'RACEOTH';
  QLABEL   = 'Race Other Text';
  QVAL     = strip(RACEOTH);
  QORIG    = 'CRF';
  QEVAL    = '';
  keep STUDYID RDOMAIN USUBJID IDVAR IDVARVAL QNAM QLABEL QVAL QORIG QEVAL;
run;

/*==============================================================================
  Step 9  导出 xpt（提交用 SAS Transport V5）
  陷阱    : xpt 对字符长度（<=200）、label（<=40）、变量名（<=8）都有硬限制；
            导出前建议先看 PROC CONTENTS 确认长度
==============================================================================*/
title "DM 变量清单（提交前自检）";
/* 陷阱：PROC CONTENTS 没有 SELECT/EXCLUDE 语句（那是 PROC DATASETS/COPY 的），
        想只看部分变量，用 keep= 数据集选项 */
proc contents data=sdtm.dm(keep=STUDYID DOMAIN USUBJID SUBJID RFSTDTC RFENDTC
                                RFXSTDTC RFXENDTC RFICDTC RFPENDTC DTHDTC DTHFL
                                SITEID BRTHDTC AGE AGEU SEX RACE ETHNIC
                                ARMCD ARM ACTARMCD ACTARM ARMNRS ACTARMUD COUNTRY) varnum;
run;
title;

libname xptdm xport "&root.\data\xpt\dm.xpt";
proc copy in=sdtm out=xptdm memtype=data;
  select dm;
run;
libname xptdm clear;

libname xptsup xport "&root.\data\xpt\suppdm.xpt";
proc copy in=sdtm out=xptsup memtype=data;
  select suppdm;
run;
libname xptsup clear;

%put NOTE: 02_dm.sas 执行完毕;
