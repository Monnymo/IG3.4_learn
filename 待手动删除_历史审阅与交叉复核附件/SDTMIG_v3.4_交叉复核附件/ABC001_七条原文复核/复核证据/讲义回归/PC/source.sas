options linesize=210 pagesize=500 nocenter msglevel=i nosource2;
libname sdtm "%sysfunc(pathname(work))";
libname raw "%sysfunc(pathname(work))";
libname result "@RUN@/regression/PC";
data raw_pc;
 length domain $2 epoch $40 pccat $40 pcdtc $40 pcnam $100 pcseq 8 pcspec $40 pctest $40 pctestcd $8 raw_blq $40 raw_lloq 8 raw_reasnd $40 raw_res $40 raw_stat $40 raw_uloq 8 raw_unit_ct $40 rfstdtc $40 studyid $20 usubjid $40 visitnum 8;
call missing(of _all_);
studyid='ABC-001';
usubjid='ABC-001-001';
domain='PC';
rfstdtc='2024-02-29';
visitnum=1;
epoch='TREATMENT';
pccat='DRUG A';
raw_blq='N';
raw_res='<0.5';
raw_unit_ct='ug/mL';
raw_lloq=0.5;
raw_uloq=5;
pctestcd='DRUGA';
pctest='Drug A';
pcseq=1;
pcspec='PLASMA';
pcnam='CENTRAL';
pcdtc='2024-02-29';

output;
run;

/* SNIPPET */
/* 假设 raw_pc 已读入生物分析传输文件并合并 ex_ref(PCRFTDTC) 与 dm(RFSTDTC) */
/* raw_blq 为实验室传输的 Y/N 定量限判定，raw_unit_ct 是 raw_unit 预先映射的 PKUNIT。
   相同量纲的别名先统一，结果和定量限一起换算。未知 BLQ 状态时保留原限定符。 */
data pc_step1;
    length PCTESTCD $8 PCTEST PCCAT PCSPEC PCMETHOD $40
           PCORRES PCSTRESC $200 PCORRESU PCSTRESU $20
           PCSTAT $8 PCREASND $200 PCELTM PCEVLINT $20;
    set raw_pc;
    _blq_flag=(upcase(strip(raw_blq))='Y');

    /* 1. 统一决定“是否执行单位换算”：避免 PCCAT 为空时数值乘 1000 却仍贴原单位 ug/mL（误差 1000 倍）！ */
    PCORRES  = strip(raw_res);
    PCORRESU = strip(raw_unit_ct); /* 已映射至 PKUNIT 精确大小写 */
    _conv_hit = 0;
    conv_factor = 1;
    if strip(PCORRESU)='ug/mL' then do; conv_factor=1000; _conv_hit=1; end;
    else if strip(PCORRESU)='pg/mL' then do; conv_factor=0.001; _conv_hit=1; end;
    else if strip(PCORRESU)='ng/mL' then _conv_hit=1;

    /* 当 PCCAT 为空（Perm）时，只要不是样本属性且命中浓度换算规则就同步换算数值与单位 */
    _do_conv = (upcase(strip(PCCAT)) ne 'SPECIMEN PROPERTY' and _conv_hit = 1);
    if _do_conv then PCSTRESU = 'ng/mL';
    else do;
        conv_factor = 1; /* 未换算单位时系数必须强制归 1，杜绝 2 ug/mL -> 2000 ug/mL！ */
        PCSTRESU = PCORRESU;
    end;

    /* 2. 处理结果三件套及低于/高于定量限（按项目约定选择 BLQ 或保留 <LLOQ） */
    if missing(PCORRES) and upcase(strip(raw_stat)) = 'NOT DONE' then do;
        PCSTAT   = 'NOT DONE';
        PCREASND = strip(raw_reasnd);
        call missing(PCSTRESC, PCSTRESN, PCSTRESU, PCLLOQ, PCULOQ);
    end;
    else if upcase(strip(PCORRES)) in ('BLQ','BQL')
            or (substr(PCORRES, 1, 1) = '<' and _blq_flag = 1) then do;
        PCSTRESC = 'BLQ';              /* 项目约定借鉴 SEND 口径时填 BLQ；否则保留原限定符表达式 */
        PCSTRESN = .;                  /* 严禁填 0 或 LLOQ/2 */
        PCLLOQ   = raw_lloq * conv_factor;
        PCULOQ   = raw_uloq * conv_factor;
    end;
    else if prxmatch('/^(<=|>=|<|>)\s*-?\d+(\.\d+)?$/', strip(PCORRES)) then do;
        /* 通用带比较符（<、<=、>、>=）定量限结果：拆分符号与数值，按同一 conv_factor 换算 */
        _op = prxchange('s/^(<=|>=|<|>).*$/$1/', 1, strip(PCORRES));
        _lim_val = input(strip(prxchange('s/^(<=|>=|<|>)\s*//', 1, strip(PCORRES))), ?? best32.);
        if not missing(_lim_val) then
            PCSTRESC = cats(_op, strip(put(_lim_val * conv_factor, best32.)));
        else
            PCSTRESC = strip(PCORRES);
        PCSTRESN = .;
        PCLLOQ   = raw_lloq * conv_factor;
        PCULOQ   = raw_uloq * conv_factor;
    end;
    else do;
        num_val = input(PCORRES, ?? best32.);
        if not missing(num_val) then do;
            PCSTRESN = num_val * conv_factor;
            PCSTRESC = strip(put(PCSTRESN, best32.));
            PCLLOQ   = raw_lloq * conv_factor;
            PCULOQ   = raw_uloq * conv_factor;
        end;
        else do;
            call missing(PCSTRESN);
            PCSTRESC = strip(PCORRES);
        end;
    end;

    /* 3. 计算研究日 PCDY（无第 0 天） */
    if index(strip(PCDTC), '/') = 0 and prxmatch('/^\d{4}-\d{2}-\d{2}(T\d{2}(:\d{2}(:\d{2}(\.\d+)?)?)?(Z|[+-]\d{2}:\d{2})?)?$/', strip(PCDTC)) and index(strip(RFSTDTC), '/') = 0 and prxmatch('/^\d{4}-\d{2}-\d{2}(T\d{2}(:\d{2}(:\d{2}(\.\d+)?)?)?(Z|[+-]\d{2}:\d{2})?)?$/', strip(RFSTDTC)) then do;
        _pcdt = input(substr(strip(PCDTC), 1, 10), ?? yymmdd10.);
        _rfdt = input(substr(strip(RFSTDTC), 1, 10), ?? yymmdd10.);
        if nmiss(_pcdt, _rfdt) = 0 then
            PCDY = (_pcdt - _rfdt) + (_pcdt >= _rfdt);
    end;
run;
/* END SNIPPET */


data result.pc_step1;set pc_step1;run;
proc export data=pc_step1 outfile="pc_step1.csv" dbms=csv replace;run;
proc sql noprint;
 select count(*) into :n trimmed from pc_step1 where pcstresc="<500" and pcstresu="ng/mL" and missing(pcstresn);
quit;
data _null_;
 if symget('n')="1" then put "PASS 0 pc_step1 1";
 else put "FAIL 0 pc_step1 expected 1 got &n";
run;





%put TESTEND &=syscc;
