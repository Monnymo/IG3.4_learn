/*==============================================================================
  程序名称: 05_review_dm.sas
  程序目的: 把产出的 DM / SUPPDM 打印出来肉眼核对（教学与自查用）
  说明    : 真实项目里这一步通常由 PROC COMPARE + P21 承担，
            但"先自己看一眼"是发现映射错误最快的方式
==============================================================================*/
%let root = E:\ZA\ZA\SDTM-DM教学;
%include "&root.\sas\00_setup.sas";

title "DM 关键变量（标识 + 参考日期）";
proc print data=sdtm.dm noobs width=min;
  var USUBJID SUBJID SITEID RFSTDTC RFENDTC RFXSTDTC RFXENDTC RFICDTC RFPENDTC;
run;
title;

title "DM 人口学与组别";
proc print data=sdtm.dm noobs width=min;
  var USUBJID AGE AGEU SEX RACE ETHNIC COUNTRY DTHDTC DTHFL;
run;
title;

title "DM 组别变量（ARM / ACTARM / ARMNRS / ACTARMUD）";
proc print data=sdtm.dm noobs width=min;
  var USUBJID ARMCD ARM ACTARMCD ACTARM ARMNRS ACTARMUD;
run;
title;

title "SUPPDM";
proc print data=sdtm.suppdm noobs width=min;
run;
title;
