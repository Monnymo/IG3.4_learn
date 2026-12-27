options linesize=210 pagesize=500 nocenter msglevel=i nosource2;
libname sdtm "%sysfunc(pathname(work))";
libname raw "%sysfunc(pathname(work))";
libname result "@RUN@/regression/MI";
/* p 为本次调用专用的临时列前缀。dt 是时间下界，step 是记录精度（秒），zone 表示有无时区。 */
%macro ig_time(v,p);
    length &p._txt $40;
    call missing(&p._dt, &p._step, &p._zone, &p._day);
    if lengthn(strip(&v)) <= 40 and prxmatch('/^\d{4}-\d{2}-\d{2}(T([01]\d|2[0-3])(:[0-5]\d(:[0-5]\d(\.\d{1,6})?)?)?(Z|[+-]((0\d|1[0-3]):[0-5]\d|14:00))?)?$/',strip(&v)) then do;
        &p._txt = strip(&v);
        &p._day = input(substr(&p._txt,1,10),?? yymmdd10.);
        if not missing(&p._day) then do;
            &p._zone = prxmatch('/(Z|[+-]\d\d:\d\d)$/',strip(&p._txt)) > 0;
            &p._off = 0;
            if &p._zone then do;
                &p._pos = prxmatch('/(Z|[+-]\d\d:\d\d)$/',strip(&p._txt));
                if substr(&p._txt,&p._pos,1) ne 'Z' then
                    &p._off = ifn(substr(&p._txt,&p._pos,1)='-',-1,1) *
                      (3600*input(substr(&p._txt,&p._pos+1,2),2.)
                       +60*input(substr(&p._txt,&p._pos+4,2),2.));
                &p._txt = substr(&p._txt,1,&p._pos-1);
            end;
            &p._len=lengthn(&p._txt);
            &p._dt=dhms(&p._day,0,0,0) - &p._off;
            &p._step=86400;
            if &p._len>=13 then do;
                &p._dt=&p._dt+3600*input(substr(&p._txt,12,2),2.);
                &p._step=3600;
            end;
            if &p._len>=16 then do;
                &p._dt=&p._dt+60*input(substr(&p._txt,15,2),2.);
                &p._step=60;
            end;
            if &p._len>=19 then do;
                &p._dt=&p._dt+input(substr(&p._txt,18),best32.);
                &p._step=10**(-max(0,&p._len-20));
            end;
        end;
    end;
    drop &p._txt &p._len &p._pos &p._off;
%mend;

%macro ig_pre(dtc,result,flag);
    %ig_time(&dtc,_obs)
    %ig_time(rfxstdtc,_ref)
    &flag=0;
    if not missing(&result) and not missing(rfxstdtc) then do;
        if n(_obs_dt,_ref_dt)=2 and _obs_zone=_ref_zone then do;
            if _obs_dt < _ref_dt and _obs_dt + _obs_step <= _ref_dt then &flag=1;
            else if _obs_dt < _ref_dt + _ref_step and _ref_dt < _obs_dt + _obs_step then
                put 'WARNING: 时间范围重叠，请查给药先后证据。' usubjid= &dtc= rfxstdtc=;
        end;
        else put 'WARNING: 日期无效或时区信息不一致。' usubjid= &dtc= rfxstdtc=;
    end;
    drop _obs_day _obs_step _obs_zone _ref_day _ref_dt _ref_step _ref_zone;
    /* 保留 _obs_dt 供数值排序，完成标记后删除 */
%mend;
data mi_raw;
 length domain $2 midir $20 midtc $40 midy 8 migrpid $40 milat $20 miloc $40 mimethod $40 mirefid $40 mispccnd $40 mispec $40 mistresn 8 mitest $40 mitestcd $8 mitstdtl $60 studyid $20 usubjid $40 visit $40 visitnum 8;
call missing(of _all_);
studyid='ABC-001';
usubjid='ABC-001-001';
domain='MI';
visitnum=1;
visit='DAY 1';
mitestcd='NKX2_1';
mitest='NK2 Homeobox 1';
midtc='2024-02-28';
mispec='TISSUE';
mispccnd='FROZEN';
mitstdtl='H SCORE STAINING INTENSITY 0';
mistresn=20;
mirefid='A';

output;
call missing(of _all_);
studyid='ABC-001';
usubjid='ABC-001-001';
domain='MI';
visitnum=1;
visit='DAY 1';
mitestcd='NKX2_1';
mitest='NK2 Homeobox 1';
midtc='2024-02-28';
mispec='TISSUE';
mispccnd='FROZEN';
mitstdtl='H SCORE STAINING INTENSITY 1+';
mistresn=10;
mirefid='A';

output;
call missing(of _all_);
studyid='ABC-001';
usubjid='ABC-001-001';
domain='MI';
visitnum=1;
visit='DAY 1';
mitestcd='NKX2_1';
mitest='NK2 Homeobox 1';
midtc='2024-02-28';
mispec='TISSUE';
mispccnd='FROZEN';
mitstdtl='H SCORE STAINING INTENSITY 2+';
mistresn=30;
mirefid='A';

output;
call missing(of _all_);
studyid='ABC-001';
usubjid='ABC-001-001';
domain='MI';
visitnum=1;
visit='DAY 1';
mitestcd='NKX2_1';
mitest='NK2 Homeobox 1';
midtc='2024-02-28';
mispec='TISSUE';
mispccnd='FROZEN';
mitstdtl='H SCORE STAINING INTENSITY 3+';
mistresn=40;
mirefid='A';

output;
call missing(of _all_);
studyid='ABC-001';
usubjid='ABC-001-001';
domain='MI';
visitnum=1;
visit='DAY 1';
mitestcd='NKX2_1';
mitest='NK2 Homeobox 1';
midtc='2024-02-28';
mispec='TISSUE';
mispccnd='FROZEN';
mitstdtl='H SCORE STAINING INTENSITY 0';
mistresn=20;
mirefid='B';

output;
call missing(of _all_);
studyid='ABC-001';
usubjid='ABC-001-001';
domain='MI';
visitnum=1;
visit='DAY 1';
mitestcd='NKX2_1';
mitest='NK2 Homeobox 1';
midtc='2024-02-28';
mispec='TISSUE';
mispccnd='FROZEN';
mitstdtl='H SCORE STAINING INTENSITY 1+';
mistresn=10;
mirefid='B';

output;
call missing(of _all_);
studyid='ABC-001';
usubjid='ABC-001-001';
domain='MI';
visitnum=1;
visit='DAY 1';
mitestcd='NKX2_1';
mitest='NK2 Homeobox 1';
midtc='2024-02-28';
mispec='TISSUE';
mispccnd='FROZEN';
mitstdtl='H SCORE STAINING INTENSITY 2+';
mistresn=30;
mirefid='B';

output;
call missing(of _all_);
studyid='ABC-001';
usubjid='ABC-001-001';
domain='MI';
visitnum=1;
visit='DAY 1';
mitestcd='NKX2_1';
mitest='NK2 Homeobox 1';
midtc='2024-02-28';
mispec='TISSUE';
mispccnd='FROZEN';
mitstdtl='H SCORE STAINING INTENSITY 3+';
mirefid='B';

output;
run;
data mi_all;
 length domain $2 mi_tmp_ord 8 midrvfl $1 midtc $40 milat $20 miloc $40 miseq 8 mispccnd $40 mispec $40 mistresc $200 mistresn 8 mitest $40 mitestcd $8 mitstdtl $60 rfxstdtc $40 studyid $20 usubjid $40 visitnum 8;
call missing(of _all_);
studyid='ABC-001';
usubjid='ABC-001-001';
domain='MI';
rfxstdtc='2024-02-29T09:00';
visitnum=1;
mitestcd='NKX2_1';
mitest='NK2 Homeobox 1';
midtc='2024-02-28';
mispec='TISSUE';
mispccnd='FROZEN';
miseq=1;
mi_tmp_ord=1;
mitstdtl='H SCORE TOTAL SCORE';
mistresc='190';
mistresn=190;
midrvfl='Y';

output;
run;


data mi_all;
length rfstdtc epoch $40;
set mi_all;
rfstdtc='2024-02-29';epoch='SCREENING';
run;
/* ------------------------------------------------------------
 * 宏：%calc_sdtm_dy
 * 功能：依据 IG 3.4 Section 4.4.4 计算研究日（--DY / --STDY / --ENDY）
 * 规则：对整串执行严格 ISO 8601 校验（拒绝 '/' 区间、'2024-03-01XYZ' 脏字符、
 *       部分日期及 '2025-02-29' 等非法日历日期），再取前 10 位按无 Day 0 公式计算。
 * ------------------------------------------------------------ */
%macro calc_sdtm_dy(dtc=, refdtc=rfstdtc, outdy=);
    call missing(&outdy);
    if prxmatch('/^\d{4}-\d{2}-\d{2}(T([01]\d|2[0-3])(:[0-5]\d(:[0-5]\d(\.\d{1,6})?)?)?(Z|[+-]((0\d|1[0-3]):[0-5]\d|14:00))?)?$/',strip(&dtc))
       and prxmatch('/^\d{4}-\d{2}-\d{2}(T([01]\d|2[0-3])(:[0-5]\d(:[0-5]\d(\.\d{1,6})?)?)?(Z|[+-]((0\d|1[0-3]):[0-5]\d|14:00))?)?$/',strip(&refdtc)) then do;
        _dt_n  = input(substr(strip(&dtc), 1, 10), ?? yymmdd10.);
        _ref_n = input(substr(strip(&refdtc), 1, 10), ?? yymmdd10.);
        if not missing(_dt_n) and not missing(_ref_n) then do;
            if _dt_n >= _ref_n then &outdy = _dt_n - _ref_n + 1; /* Day 1 起算，无 Day 0 */
            else                    &outdy = _dt_n - _ref_n;     /* 前一天为 Day -1 */
        end;
    end;
    drop _dt_n _ref_n;
%mend calc_sdtm_dy;
/* SNIPPET */
/* 1. H-Score 自动汇总派生（同一 usubjid + migrpid + mitestcd） */
proc sql;
    create table hscore_drv as
    select studyid, domain, usubjid, migrpid, mirefid, mitestcd, mitest,
           "H SCORE TOTAL SCORE" as mitstdtl length=60,
           "" as miorres length=200,
           sum(
               case
                   when r.mitstdtl = "H SCORE STAINING INTENSITY 0"  then 0 * mistresn
                   when r.mitstdtl = "H SCORE STAINING INTENSITY 1+" then 1 * mistresn
                   when r.mitstdtl = "H SCORE STAINING INTENSITY 2+" then 2 * mistresn
                   when r.mitstdtl = "H SCORE STAINING INTENSITY 3+" then 3 * mistresn
                   else 0
               end
           ) as _hscore,
           mispec, mispccnd, miloc, milat, midir, mimethod,
           visitnum, visit, midtc, midy
    from mi_raw as r
    where r.mitstdtl like "H SCORE STAINING INTENSITY %"
    group by studyid, domain, usubjid, migrpid, mirefid, mitestcd, mitest,
             mispec, mispccnd, miloc, milat, midir, mimethod, visitnum, visit, midtc, midy
    having count(*)=4 and count(distinct r.mitstdtl)=4 and count(r.mistresn)=4
       and sum(case when r.mitstdtl in ("H SCORE STAINING INTENSITY 0",
            "H SCORE STAINING INTENSITY 1+","H SCORE STAINING INTENSITY 2+",
            "H SCORE STAINING INTENSITY 3+") then 1 else 0 end)=4;
quit;

data hscore_drv;
    length mistresc $200;
    set hscore_drv(rename=(_hscore=mistresn));
    mistresc = strip(put(mistresn, best.));
    midrvfl  = "Y"; /* 本例保留总分的派生标识，原始强度分量不赋值。 */
run;

/* 2. MILOBXFL 派生（Core=Exp：RFXSTDTC 之前最后一次非缺失观测） */
/* mi_all 含待评估行、合入的 DM.RFXSTDTC 及稳定顺序 mi_tmp_ord。 */
data mi_lobx_pre;
    length milobxfl $1;
    set mi_all;
    %calc_sdtm_dy(dtc=midtc,outdy=midy)
    drop rfstdtc;
    call missing(milobxfl);
    %ig_pre(midtc,mistresc,_cand)
run;
proc sort data=mi_lobx_pre;
    by studyid usubjid mitestcd mitstdtl mispec miloc milat _cand _obs_dt mi_tmp_ord;
run;
data mi_lobx;
    set mi_lobx_pre;
    by studyid usubjid mitestcd mitstdtl mispec miloc milat _cand;
    if _cand=1 and last._cand then milobxfl='Y';
    drop _cand _obs_dt mi_tmp_ord;
run;
/* END SNIPPET */


data result.mi_lobx;set mi_lobx;run;
proc export data=mi_lobx outfile="mi_lobx.csv" dbms=csv replace;run;
data result.hscore_drv;set hscore_drv;run;
proc export data=hscore_drv outfile="hscore_drv.csv" dbms=csv replace;run;
proc sql noprint;
 select count(*) into :n trimmed from hscore_drv where 1=1;
quit;
data _null_;
 if symget('n')="1" then put "PASS 0 hscore_drv 1";
 else put "FAIL 0 hscore_drv expected 1 got &n";
run;
proc sql noprint;
 select count(*) into :n trimmed from hscore_drv where mistresn=190 and mirefid="A";
quit;
data _null_;
 if symget('n')="1" then put "PASS 1 hscore_drv 1";
 else put "FAIL 1 hscore_drv expected 1 got &n";
run;
proc sql noprint;
 select count(*) into :n trimmed from mi_lobx where milobxfl="Y";
quit;
data _null_;
 if symget('n')="1" then put "PASS 2 mi_lobx 1";
 else put "FAIL 2 mi_lobx expected 1 got &n";
run;


proc sql noprint;
 select count(*) into :n trimmed from mi_lobx where midy=-1;
quit;
data _null_;
 if symget('n')="1" then put "PASS 0 mi_lobx 1";
 else put "FAIL 0 mi_lobx expected 1 got &n";
run;



%put TESTEND &=syscc;
