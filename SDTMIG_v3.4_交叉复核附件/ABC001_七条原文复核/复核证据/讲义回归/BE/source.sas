options linesize=210 pagesize=500 nocenter msglevel=i nosource2;
libname sdtm "%sysfunc(pathname(work))";
libname raw "%sysfunc(pathname(work))";
libname result "@RUN@/regression/BE";
data be_raw;
 length _par_bedtc $40 bedtc $40 beendtc $40 berefid $40 bestdtc $40 beterm $200 domain $2 epoch $40 rfstdtc $40 studyid $20 usubjid $40 visitnum 8;
call missing(of _all_);
studyid='ABC-001';
usubjid='ABC-001-001';
domain='BE';
rfstdtc='2024-02-29';
visitnum=1;
epoch='TREATMENT';
beterm='SPECIMEN COLLECTION';
berefid='S1';
bestdtc='2024-02-29T08:15:00+08:00';
beendtc='2024-02-29T08:15:00+08:00';
_par_bedtc='2024-02-29T08:15:00+08:00';

output;
run;


data be_raw;
set be_raw;
output;berefid='S2';bestdtc='2024-02-29T09:00:00+08:00';beendtc='2024-02-29T09:30:00+08:00';output;
run;

data be_raw;
 set be_raw;
 output;
 if _n_=1 then do;
  beterm='PROCESSING'; bestdtc='2024-03-01'; call missing(beendtc,bedtc);

  berefid='S3'; _par_bedtc='2024-02-28';output;
  berefid='S4'; _par_bedtc='2024-02';output;
  berefid='S5'; _par_bedtc='2024-02-30';output;
  berefid='S6'; _par_bedtc='2024-02-28';rfstdtc='2024-02';output;
 end;
run;
/* SNIPPET */
/* 假设 work.be_raw 已包含原始样本事件、父样本采集时间 _par_bedtc 与采集访视 */
/* 并已从 DM 关联 RFSTDTC */
data work.be_pre;
    set work.be_raw;

    /* 1. 瞬时事件：BEENDTC 与 BESTDTC 完全相同时，按 Assumption 6a 置空 */
    if not missing(beendtc) and strip(beendtc) = strip(bestdtc) then
        call missing(beendtc);

    /* 2. BEDTC 继承规则（Assumption 6b）：衍生样本沿用父样本原始采集时间 */
    if missing(bedtc) and not missing(_par_bedtc) then
        bedtc = _par_bedtc;

    /* 3. 分别计算采集日、事件开始日、事件结束日。 */
    length bedy bestdy beendy 8;
    label bedy = "Study Day of Visit/Collection/Exam";
    call missing(bedy, bestdy, beendy);
    drop _coldate _stdt _endt _rfdt _par_bedtc rfstdtc;
    if prxmatch('/^\d{4}-\d{2}-\d{2}(T([01]\d|2[0-3])(:[0-5]\d(:[0-5]\d(\.\d{1,6})?)?)?(Z|[+-]((0\d|1[0-3]):[0-5]\d|14:00))?)?$/', strip(bedtc)) and prxmatch('/^\d{4}-\d{2}-\d{2}(T([01]\d|2[0-3])(:[0-5]\d(:[0-5]\d(\.\d{1,6})?)?)?(Z|[+-]((0\d|1[0-3]):[0-5]\d|14:00))?)?$/', strip(rfstdtc)) then do;
        _coldate = input(substr(strip(bedtc), 1, 10), ?? yymmdd10.);
        _rfdt = input(substr(strip(rfstdtc), 1, 10), ?? yymmdd10.);
        if not missing(_coldate) and not missing(_rfdt) then
            bedy = _coldate - _rfdt + (_coldate >= _rfdt);
    end;
    if prxmatch('/^\d{4}-\d{2}-\d{2}(T([01]\d|2[0-3])(:[0-5]\d(:[0-5]\d(\.\d{1,6})?)?)?(Z|[+-]((0\d|1[0-3]):[0-5]\d|14:00))?)?$/', strip(bestdtc)) and prxmatch('/^\d{4}-\d{2}-\d{2}(T([01]\d|2[0-3])(:[0-5]\d(:[0-5]\d(\.\d{1,6})?)?)?(Z|[+-]((0\d|1[0-3]):[0-5]\d|14:00))?)?$/', strip(rfstdtc)) then do;
        _stdt = input(substr(strip(bestdtc), 1, 10), ?? yymmdd10.);
        _rfdt = input(substr(strip(rfstdtc), 1, 10), ?? yymmdd10.);
        if not missing(_stdt) and not missing(_rfdt) then
            bestdy = _stdt - _rfdt + (_stdt >= _rfdt);
    end;
    if prxmatch('/^\d{4}-\d{2}-\d{2}(T([01]\d|2[0-3])(:[0-5]\d(:[0-5]\d(\.\d{1,6})?)?)?(Z|[+-]((0\d|1[0-3]):[0-5]\d|14:00))?)?$/', strip(beendtc)) and prxmatch('/^\d{4}-\d{2}-\d{2}(T([01]\d|2[0-3])(:[0-5]\d(:[0-5]\d(\.\d{1,6})?)?)?(Z|[+-]((0\d|1[0-3]):[0-5]\d|14:00))?)?$/', strip(rfstdtc)) then do;
        _endt = input(substr(strip(beendtc), 1, 10), ?? yymmdd10.);
        _rfdt = input(substr(strip(rfstdtc), 1, 10), ?? yymmdd10.);
        if not missing(_endt) and not missing(_rfdt) then
            beendy = _endt - _rfdt + (_endt >= _rfdt);
    end;

    /* 4. 注意：BEDUR 仅在 CRF 直接收集时保留，禁止用起止时间反推后混填 */
run;

/* 5. 按时间顺序生成受试者内唯一 BESEQ */
proc sort data=work.be_pre;
    by studyid usubjid bestdtc berefid beterm;
run;

data work.be;
    set work.be_pre;
    by studyid usubjid;
    if first.usubjid then beseq = 0;
    beseq + 1;
run;
/* END SNIPPET */


data result.be;set be;run;
proc export data=be outfile="be.csv" dbms=csv replace;run;
proc sql noprint;
 select count(*) into :n trimmed from be where missing(beendtc) and bestdy=1 and bedtc=bestdtc;
quit;
data _null_;
 if symget('n')="1" then put "PASS 0 be 1";
 else put "FAIL 0 be expected 1 got &n";
run;


proc sql noprint;
 select count(*) into :n trimmed from be where beendy=1;
quit;
data _null_;
 if symget('n')="1" then put "PASS 0 be 1";
 else put "FAIL 0 be expected 1 got &n";
run;



proc sql noprint;
 select count(*) into :n trimmed from be where berefid='S3' and bedy=-1 and bestdy=2;
quit;
data _null_;
 if symget('n')="1" then put "PASS 0 be 1";
 else put "FAIL 0 be expected 1 got &n";
run;
proc sql noprint;
 select count(*) into :n trimmed from be where berefid in ('S4','S5') and missing(bedy) and bestdy=2;
quit;
data _null_;
 if symget('n')="2" then put "PASS 1 be 2";
 else put "FAIL 1 be expected 2 got &n";
run;
proc sql noprint;
 select count(*) into :n trimmed from be where berefid='S6' and missing(bedy) and missing(bestdy);
quit;
data _null_;
 if symget('n')="1" then put "PASS 2 be 1";
 else put "FAIL 2 be expected 1 got &n";
run;
proc sql noprint;
 select count(*) into :n trimmed from be where bedy=1 and bestdy=1;
quit;
data _null_;
 if symget('n')="2" then put "PASS 3 be 2";
 else put "FAIL 3 be expected 2 got &n";
run;


%put TESTEND &=syscc;
