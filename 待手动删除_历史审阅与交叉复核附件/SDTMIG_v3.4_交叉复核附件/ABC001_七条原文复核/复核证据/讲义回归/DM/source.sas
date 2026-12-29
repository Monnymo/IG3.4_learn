options linesize=210 pagesize=500 nocenter msglevel=i nosource2;
libname sdtm "%sysfunc(pathname(work))";
libname raw "%sysfunc(pathname(work))";
libname result "@RUN@/regression/DM";
data dm_input;
length studyid $7 domain $2 usubjid $11 subjid $3 rfstdtc rfendtc rfxstdtc rfxendtc rficdtc rfpendtc dthdtc brthdtc dmdtc $20
dthfl $1 siteid $2 ageu $20 sex $1 race $20 armcd actarmcd $4 arm actarm $12 armnrs actarmud $40 country $3;
studyid='ABC-001'; domain='DM';siteid='01'; sex='F'; race='ASIAN'; country='USA';
armcd='A';actarmcd='A';arm='DRUG A';actarm='DRUG A';
rfstdtc='2024-02-29';rfendtc='2024-03-01';rfxstdtc=rfstdtc;rfxendtc=rfendtc;rficdtc='2024-02-20';rfpendtc=rfendtc;dmdtc='2024-02-28';
call missing(dthdtc,dthfl,armnrs,actarmud);
do id=1 to 6;
 subjid=put(id,z3.);usubjid=cats(studyid,'-',subjid);age=99;ageu='MONTHS';dmdy=9;
 brthdtc=choosec(id,'2000-03-01','2024-03-01','2024-02-29','2001-02','2001-02-29','2000-02-29');
 output;
end;
run;


data dm_input;
set dm_input;
if id=1 then do;rfpendtc='2024-03-15'; dthfl='Y'; dthdtc='2024-03-15';rfxstdtc='2024-02-29T09:00:00';end;
run;
/* SNIPPET */
/* 本例仅演示按出生日期推导年龄。若项目直接采集 AGE，另按采集规则处理。 */
data work.dm_derived;
    length ageu $20;
    set work.dm_input;
    call missing(age,ageu,dmdy);
    /* 1. 按完整日历日计算周岁 */
    /* 接受完整日历日期或含完整日期的时间戳，部分日期不补值。 */
if index(strip(brthdtc), '/') = 0 and prxmatch('/^\d{4}-\d{2}-\d{2}(T\d{2}(:\d{2}(:\d{2}(\.\d+)?)?)?(Z|[+-]\d{2}:\d{2})?)?$/', strip(brthdtc)) and index(strip(rfstdtc), '/') = 0 and prxmatch('/^\d{4}-\d{2}-\d{2}(T\d{2}(:\d{2}(:\d{2}(\.\d+)?)?)?(Z|[+-]\d{2}:\d{2})?)?$/', strip(rfstdtc)) then do;
    _brthdt = input(substr(strip(brthdtc), 1, 10), ?? yymmdd10.);
    _rfstdt = input(substr(strip(rfstdtc), 1, 10), ?? yymmdd10.);
    if not missing(_brthdt) and not missing(_rfstdt) then do;
        if _rfstdt < _brthdt then
            put 'WARNING: [DM_AGE] 出生日期晚于参考日期，年龄及单位留空待核。' usubjid=;
        else do;
            age = intck('year', _brthdt, _rfstdt, 'c');
            ageu = 'YEARS';
        end;
    end;
end;

/* 2. 联动兜底：AGE 缺失则 AGEU 必须为空 */
if missing(age) then call missing(ageu);

/* 3. 研究日计算（无第 0 天） */
if index(strip(dmdtc), '/') = 0 and prxmatch('/^\d{4}-\d{2}-\d{2}(T\d{2}(:\d{2}(:\d{2}(\.\d+)?)?)?(Z|[+-]\d{2}:\d{2})?)?$/', strip(dmdtc)) and index(strip(rfstdtc), '/') = 0 and prxmatch('/^\d{4}-\d{2}-\d{2}(T\d{2}(:\d{2}(:\d{2}(\.\d+)?)?)?(Z|[+-]\d{2}:\d{2})?)?$/', strip(rfstdtc)) then do;
    _dmdt = input(substr(strip(dmdtc), 1, 10), ?? yymmdd10.);
    _rfdt = input(substr(strip(rfstdtc), 1, 10), ?? yymmdd10.);
    if not missing(_dmdt) and not missing(_rfdt) then
        dmdy = _dmdt - _rfdt + (_dmdt >= _rfdt);
end;

    drop _brthdt _rfstdt _dmdt _rfdt;
run;

/* 4. 此为中间表。最终输出按项目 Spec 显式 KEEP，按 IG 3.4 规定的顺序、类型和标签建表。 */
/* 务必检查所有字符列无首尾空格、无非法制表符/换行符 */
/* END SNIPPET */


data result.dm_derived;set dm_derived;run;
proc export data=dm_derived outfile="dm_derived.csv" dbms=csv replace;run;
proc sql noprint;
 select count(*) into :n trimmed from dm_derived where dmdy=-1;
quit;
data _null_;
 if symget('n')="6" then put "PASS 0 dm_derived 6";
 else put "FAIL 0 dm_derived expected 6 got &n";
run;
proc sql noprint;
 select count(*) into :n trimmed from dm_derived where id=1 and age=23;
quit;
data _null_;
 if symget('n')="1" then put "PASS 1 dm_derived 1";
 else put "FAIL 1 dm_derived expected 1 got &n";
run;
proc sql noprint;
 select count(*) into :n trimmed from dm_derived where missing(age) and missing(ageu);
quit;
data _null_;
 if symget('n')="3" then put "PASS 2 dm_derived 3";
 else put "FAIL 2 dm_derived expected 3 got &n";
run;
proc sql noprint;
 select count(*) into :n trimmed from dm_derived where age=0;
quit;
data _null_;
 if symget('n')="1" then put "PASS 3 dm_derived 1";
 else put "FAIL 3 dm_derived expected 1 got &n";
run;
proc sql noprint;
 select count(*) into :n trimmed from dm_derived where age=24;
quit;
data _null_;
 if symget('n')="1" then put "PASS 4 dm_derived 1";
 else put "FAIL 4 dm_derived expected 1 got &n";
run;





%put TESTEND &=syscc;
