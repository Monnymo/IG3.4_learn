options linesize=210 pagesize=500 nocenter msglevel=i nosource2;
libname sdtm "%sysfunc(pathname(work))";
libname raw "%sysfunc(pathname(work))";
libname result "@RUN@/regression/PP";
data nca_out;
 length conv_factor 8 domain $2 multi_spec_flag $40 nca_method_ct $40 ppcat $40 ppdtc $40 pporresu $40 pprftdtc $40 ppseq 8 ppspec $40 ppstresu $40 pptest $40 pptestcd $8 ratio_desc $40 raw_char $40 raw_num 8 raw_reasnd $40 raw_status $40 rfstdtc $40 studyid $20 usubjid $40;
call missing(of _all_);
studyid='ABC-001';
usubjid='ABC-001-001';
domain='PP';
rfstdtc='2024-02-29';
pptestcd='CMAX';
pptest='Max Conc';
ppcat='DRUG A';
ppspec='PLASMA';
pporresu='ng/mL';
ppstresu='ng/mL';
ppseq=1;
pprftdtc='2024-02-29';
ppdtc='2024-02-29';
raw_char='5';
raw_num=5;
conv_factor=1;

output;
run;


data nca_out;
length epoch pptptref $40;
set nca_out;
epoch='TREATMENT';pptptref='DAY 1 DOSE';output;call missing(pptptref);output;
run;
/* SNIPPET */
/* 假设 nca_out 为 Phoenix WinNonlin / PKNCA 导出的参数宽表转长表后数据 */
/* 并已合并 pc_ref（唯一提取 USUBJID + PPCAT(=PCTEST) + PPTPTREF(=PCTPTREF) -> PPRFTDTC）及 dm(RFSTDTC) */
data pp_step1 pp_ref_review;
    length PPTESTCD $8 PPTEST PPCAT PPSCAT PPSPEC $40
           PPANMETH $60 PPORRES PPSTRESC $200 PPORRESU PPSTRESU $40
           PPSTAT $8 PPREASND $200 PPSTINT PPENINT $20;
    set nca_out;
    /* 两列同取自核实后的给药参照表，缺一时隔离核查，不从日期猜测名称。 */
    if missing(pprftdtc) ne missing(pptptref) then do;
        output pp_ref_review;
        delete;
    end;

    /* 1. v3.4 新增字段赋值：算法须取自实际 NCA 软件设置（勿按参数名硬编码，亦勿混写 LIN-LOG 与 Linear-up log-down） */
    if PPTESTCD in ('AUCALL', 'AUCLST', 'AUCIFO', 'AUCIFP', 'AUCINT', 'AUCTAU') then
        PPANMETH = strip(nca_method_ct); /* 须严格映射至实际采用的 C172330 提交值（含 METHOD 后缀） */
    else if PPTESTCD in ('RAAUC','RACMAX') and not missing(ratio_desc) then
        PPANMETH = strip(ratio_desc);    /* 后协调表达：分子 TO 分母 */

    /* 2. 多样本综合计算参数（如血浆+尿计算的肾清除率/总清除率）PPSPEC 置空 */
    if PPTESTCD in ('CLO', 'CLR') and multi_spec_flag = 'Y' then call missing(PPSPEC);

    /* 3. 分段参数 AUCINT 必填 PPSTINT / PPENINT；整曲线参数必须置空 */
    if PPTESTCD ne 'AUCINT' then call missing(PPSTINT, PPENINT);

    /* 4. 处理无法计算的参数（禁止填 0） */
    /* nca_out.raw_status 为来源状态，只有明确未做且没有结果时才映射。 */
    if upcase(strip(raw_status))='NOT DONE' and cmiss(raw_num,raw_char)<2 then do;
        put 'ERROR: 未做状态与参数结果冲突。' usubjid= pptestcd=;
        abort cancel;
    end;
    if upcase(strip(raw_status))='NOT DONE' then do;
        PPSTAT   = 'NOT DONE';
        PPREASND = strip(raw_reasnd);
        call missing(PPORRES, PPORRESU, PPSTRESC, PPSTRESN, PPSTRESU);
    end;
    else if not missing(raw_num) then do;
        call missing(PPSTAT, PPREASND);
        PPORRES = strip(raw_char);
        /* 仅在明确同单位或命中换算因子时才写 PPSTRESN/PPSTRESC，防止缺系数时写出字符 '.' */
        if not missing(conv_factor) then do;
            PPSTRESN = raw_num * conv_factor;
            PPSTRESC = strip(put(PPSTRESN, best32.));
        end;
        else do;
            call missing(PPSTRESN, PPSTRESC);
            put "WARN" "ING: [PP_CONV] 缺少单位换算系数，待核查: " USUBJID= PPTESTCD= PPORRESU= PPSTRESU=;
        end;
    end;
    else do;
        call missing(PPSTAT,PPREASND,PPSTRESN);
        PPORRES=strip(raw_char);
        PPSTRESC='';
        put 'WARNING: 参数结果或状态待核，保留原文供复核。' usubjid= pptestcd= raw_status= raw_reasnd=;
    end;

    /* 5. PPDY 基于参数计算日期 PPDTC 与 DM.RFSTDTC（无第 0 天） */
    if index(strip(PPDTC), '/') = 0 and prxmatch('/^\d{4}-\d{2}-\d{2}(T\d{2}(:\d{2}(:\d{2}(\.\d+)?)?)?(Z|[+-]\d{2}:\d{2})?)?$/', strip(PPDTC)) and index(strip(RFSTDTC), '/') = 0 and prxmatch('/^\d{4}-\d{2}-\d{2}(T\d{2}(:\d{2}(:\d{2}(\.\d+)?)?)?(Z|[+-]\d{2}:\d{2})?)?$/', strip(RFSTDTC)) then do;
        _ppdt = input(substr(strip(PPDTC), 1, 10), ?? yymmdd10.);
        _rfdt = input(substr(strip(RFSTDTC), 1, 10), ?? yymmdd10.);
        if nmiss(_ppdt, _rfdt) = 0 then
            PPDY = (_ppdt - _rfdt) + (_ppdt >= _rfdt);
    end;
    output pp_step1;
run;
/* END SNIPPET */


data result.pp_step1;set pp_step1;run;
proc export data=pp_step1 outfile="pp_step1.csv" dbms=csv replace;run;
proc sql noprint;
 select count(*) into :n trimmed from pp_step1 where ppstresn=5;
quit;
data _null_;
 if symget('n')="1" then put "PASS 0 pp_step1 1";
 else put "FAIL 0 pp_step1 expected 1 got &n";
run;


data result.pp_ref_review;set pp_ref_review;run;
proc export data=pp_ref_review outfile="pp_ref_review.csv" dbms=csv replace;run;
proc sql noprint;
 select count(*) into :n trimmed from pp_ref_review where missing(pptptref);
quit;
data _null_;
 if symget('n')="1" then put "PASS 0 pp_ref_review 1";
 else put "FAIL 0 pp_ref_review expected 1 got &n";
run;
proc sql noprint;
 select count(*) into :n trimmed from pp_step1 where pptptref="DAY 1 DOSE";
quit;
data _null_;
 if symget('n')="1" then put "PASS 1 pp_step1 1";
 else put "FAIL 1 pp_step1 expected 1 got &n";
run;



%put TESTEND &=syscc;
