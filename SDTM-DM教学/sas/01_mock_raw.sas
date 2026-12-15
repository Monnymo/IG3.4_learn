/*==============================================================================
  程序名称: 01_mock_raw.sas
  程序目的: 造一份"像 EDC 导出"的原始数据，供 SDTM DM 教学使用（纯虚构，非真实受试者）
  输出    : raw.dm  人口学 + 知情同意 + 随机化 + 结束/死亡（模拟 EDC 人口学表单导出）
            raw.ex  给药记录（模拟 EDC 给药表单导出）
            raw.sv  访视记录（模拟 EDC 访视表单导出）
            raw.ta  试验组别（模拟随机化系统/方案定义的组别表）
  设计要点: 每个受试者刻意覆盖一种"陷阱"，练习时逐个对应
            001 正常随机+给药+完成
            002 年龄文本里带单位 "45 Years"
            003 筛选失败（无随机、无给药）
            004 随机但未给药
            005 随机 A 实际给 B（计划与实际不同，但 B 在 TA 中）
            006 随机 A，实际给了 TA 之外的药（计划外治疗）
            007 死亡
            008 部分日期（出生日期只到月、结束日期只到月、知情同意无时间）
            009 种族选 Other 且带自由文本 -> 需要 SUPPDM
            010 末次给药缺结束日期 -> RFXENDTC 要回退到 EXSTDTC
            011 中心 02、编号带前导零（SUBJID 必须保持字符）
            012 通过筛选但未随机 -> ARMNRS = NOT ASSIGNED
            013 年龄缺失 -> 需要用出生日期与 RFSTDTC 推导
==============================================================================*/
/* 真实项目里 &root 一般由 autoexec.sas 提供；教学环境为保证每个程序单独可跑，这里显式声明 */
%let root = E:\ZA\ZA\SDTM-DM教学;
%include "&root.\sas\00_setup.sas";

/*------------------------------------------------------------------------------
  1) raw.dm —— 人口学表单
  注意：全部按字符读入。EDC 导出的日期/时间/编号常常是文本，且可能部分缺失，
        所以这里刻意用字符，练习"文本 -> ISO 8601"的转换。
  dsd + dlm=',' : 允许字段为空（空字段读成缺失，而不是把后面的列错位）
------------------------------------------------------------------------------*/
data raw.dm;
  length STUDYID $20 SITEID $10 SUBJID $20 BRTHDAT $20 AGETXT $20
         SEX $20 RACE $40 RACEOTH $40 ETHNIC $40 COUNTRY $20
         ICFDAT $20 ICFTIM $10 RANDDAT $20 RANDTIM $10 RANDARM $20
         EOSDAT $20 EOSTIM $10 DTHDAT $20 DTHFL $5 SCRNFAIL $5 LASTDT $20;
  infile datalines dlm=',' dsd truncover;
  input STUDYID :$20. SITEID :$10. SUBJID :$20. BRTHDAT :$20. AGETXT :$20.
        SEX :$20. RACE :$40. RACEOTH :$40. ETHNIC :$40. COUNTRY :$20.
        ICFDAT :$20. ICFTIM :$10. RANDDAT :$20. RANDTIM :$10. RANDARM :$20.
        EOSDAT :$20. EOSTIM :$10. DTHDAT :$20. DTHFL :$5. SCRNFAIL :$5. LASTDT :$20.;
datalines;
DEMO-001,01,001,1986/05/14,39,Male,Asian,,Not Hispanic or Latino,China,2026/03/02,09:15,2026/03/09,10:00,A,2026/04/20,16:00,,,N,2026/04/20
DEMO-001,01,002,1979/11/03,45 Years,Female,White,,Not Hispanic or Latino,China,2026/03/02,09:40,2026/03/09,10:20,B,2026/04/22,11:30,,,N,2026/04/22
DEMO-001,01,003,1990/02/20,35,Female,Asian,,Not Hispanic or Latino,China,2026/03/03,14:00,,,,2026/03/05,10:00,,,Y,2026/03/05
DEMO-001,01,004,1988/08/08,37,Male,Asian,,Not Hispanic or Latino,China,2026/03/04,09:00,2026/03/11,11:00,A,2026/03/18,15:00,,,N,2026/03/18
DEMO-001,01,005,1975/01/30,51,Male,Black or African American,,Not Hispanic or Latino,China,2026/03/05,10:30,2026/03/12,09:30,A,2026/04/25,09:00,,,N,2026/04/25
DEMO-001,01,006,1992/06/18,33,Female,White,,Hispanic or Latino,China,2026/03/06,08:45,2026/03/13,14:15,A,2026/04/28,17:00,,,N,2026/04/28
DEMO-001,01,007,1968/09/25,57,Male,Asian,,Not Hispanic or Latino,China,2026/03/07,09:20,2026/03/14,10:10,A,2026/03/30,08:00,2026/03/29,22:15,Y,N,2026/03/29
DEMO-001,01,008,1979/07,44,Female,Asian,,Not Hispanic or Latino,China,2026/03/08,,2026/03/16,09:00,B,2026/03,,,,N,2026/03/27
DEMO-001,01,009,1983/04/12,42,Male,Other,Mixed - Asian and White,Not Hispanic or Latino,China,2026/03/09,13:00,2026/03/17,15:20,B,2026/04/30,10:00,,,N,2026/04/30
DEMO-001,01,010,1991/12/01,34,Female,Asian,,Not Hispanic or Latino,China,2026/03/10,10:00,2026/03/18,11:30,A,2026/05/06,14:20,,,N,2026/05/06
DEMO-001,02,011,1987/03/22,38,Male,White,,Not Hispanic or Latino,USA,2026/03/11,09:30,2026/03/19,10:45,B,2026/05/08,16:10,,,N,2026/05/08
DEMO-001,02,012,1994/10/05,31,Female,Asian,,Not Hispanic or Latino,China,2026/03/12,11:00,,,,2026/03/25,09:30,,,N,2026/03/25
DEMO-001,02,013,1995/07/19,,Male,Asian,,Not Hispanic or Latino,China,2026/03/12,15:00,2026/03/20,09:00,B,2026/05/11,10:30,,,N,2026/05/11
;
run;

/*------------------------------------------------------------------------------
  2) raw.ex —— 给药表单
  注意：006 的第二条给药是 "Drug X 5 mg"，它不在 TA 中 -> 计划外治疗
        010 的最后一条缺 EXENDAT/EXENTIM -> RFXENDTC 需要回退
------------------------------------------------------------------------------*/
data raw.ex;
  length STUDYID $20 SITEID $10 SUBJID $20 EXTRT $40 EXDOSE 8 EXDOSU $10
         EXSTDAT $20 EXSTTIM $10 EXENDAT $20 EXENTIM $10;
  infile datalines dlm=',' dsd truncover;
  input STUDYID :$20. SITEID :$10. SUBJID :$20. EXTRT :$40. EXDOSE :8. EXDOSU :$10.
        EXSTDAT :$20. EXSTTIM :$10. EXENDAT :$20. EXENTIM :$10.;
datalines;
DEMO-001,01,001,Drug A 10 mg,10,mg,2026/03/10,08:00,2026/03/10,08:00
DEMO-001,01,001,Drug A 10 mg,10,mg,2026/03/17,08:05,2026/03/17,08:05
DEMO-001,01,001,Drug A 10 mg,10,mg,2026/03/24,08:10,2026/03/24,08:10
DEMO-001,01,002,Drug B 20 mg,20,mg,2026/03/10,08:30,2026/03/10,08:30
DEMO-001,01,002,Drug B 20 mg,20,mg,2026/03/17,08:25,2026/03/17,08:25
DEMO-001,01,002,Drug B 20 mg,20,mg,2026/03/24,08:40,2026/03/24,08:40
DEMO-001,01,005,Drug B 20 mg,20,mg,2026/03/13,09:00,2026/03/13,09:00
DEMO-001,01,005,Drug B 20 mg,20,mg,2026/03/20,09:05,2026/03/20,09:05
DEMO-001,01,006,Drug A 10 mg,10,mg,2026/03/14,08:00,2026/03/14,08:00
DEMO-001,01,006,Drug X 5 mg,5,mg,2026/03/21,08:00,2026/03/21,08:00
DEMO-001,01,007,Drug A 10 mg,10,mg,2026/03/15,08:00,2026/03/15,08:00
DEMO-001,01,007,Drug A 10 mg,10,mg,2026/03/28,08:00,2026/03/28,08:00
DEMO-001,01,008,Drug B 20 mg,20,mg,2026/03/17,08:00,2026/03/17,08:00
DEMO-001,01,008,Drug B 20 mg,20,mg,2026/03/24,08:00,2026/03/24,08:00
DEMO-001,01,009,Drug B 20 mg,20,mg,2026/03/18,08:00,2026/03/18,08:00
DEMO-001,01,009,Drug B 20 mg,20,mg,2026/03/25,08:00,2026/03/25,08:00
DEMO-001,01,010,Drug A 10 mg,10,mg,2026/03/19,08:00,2026/03/19,08:00
DEMO-001,01,010,Drug A 10 mg,10,mg,2026/03/26,08:00,2026/03/26,08:00
DEMO-001,01,010,Drug A 10 mg,10,mg,2026/05/02,08:00,,
DEMO-001,02,011,Drug B 20 mg,20,mg,2026/03/20,08:00,2026/03/20,08:00
DEMO-001,02,011,Drug B 20 mg,20,mg,2026/03/27,08:00,2026/03/27,08:00
DEMO-001,02,013,Drug B 20 mg,20,mg,2026/03/21,08:00,2026/03/21,08:00
DEMO-001,02,013,Drug B 20 mg,20,mg,2026/03/28,08:00,2026/03/28,08:00
;
run;

/*------------------------------------------------------------------------------
  3) raw.sv —— 访视表单（用于演示 RFPENDTC = 该受试者"最后已知日期"）
------------------------------------------------------------------------------*/
data raw.sv;
  length STUDYID $20 SITEID $10 SUBJID $20 VISIT $30 SVSTDAT $20;
  infile datalines dlm=',' dsd truncover;
  input STUDYID :$20. SITEID :$10. SUBJID :$20. VISIT :$30. SVSTDAT :$20.;
datalines;
DEMO-001,01,001,SCREENING,2026/03/02
DEMO-001,01,001,END OF STUDY,2026/04/20
DEMO-001,01,002,SCREENING,2026/03/02
DEMO-001,01,002,END OF STUDY,2026/04/22
DEMO-001,01,003,SCREENING,2026/03/03
DEMO-001,01,003,END OF STUDY,2026/03/05
DEMO-001,01,004,SCREENING,2026/03/04
DEMO-001,01,004,WITHDRAWAL,2026/03/18
DEMO-001,01,005,SCREENING,2026/03/05
DEMO-001,01,005,END OF STUDY,2026/04/25
DEMO-001,01,006,SCREENING,2026/03/06
DEMO-001,01,006,END OF STUDY,2026/04/28
DEMO-001,01,007,SCREENING,2026/03/07
DEMO-001,01,007,END OF STUDY,2026/03/30
DEMO-001,01,008,SCREENING,2026/03/08
DEMO-001,01,008,END OF STUDY,2026/03/27
DEMO-001,01,009,SCREENING,2026/03/09
DEMO-001,01,009,END OF STUDY,2026/04/30
DEMO-001,01,010,SCREENING,2026/03/10
DEMO-001,01,010,END OF STUDY,2026/05/06
DEMO-001,02,011,SCREENING,2026/03/11
DEMO-001,02,011,END OF STUDY,2026/05/08
DEMO-001,02,012,SCREENING,2026/03/12
DEMO-001,02,012,END OF STUDY,2026/03/25
DEMO-001,02,013,SCREENING,2026/03/12
DEMO-001,02,013,END OF STUDY,2026/05/11
;
run;

/*------------------------------------------------------------------------------
  4) raw.ta —— 试验组别（DM 的 ARM/ARMCD 只能取这里的值）
------------------------------------------------------------------------------*/
data raw.ta;
  length ARMCD $20 ARM $40;
  infile datalines dlm=',' dsd truncover;
  input ARMCD :$20. ARM :$40.;
datalines;
A,Drug A 10 mg
B,Drug B 20 mg
;
run;

/*------------------------------------------------------------------------------
  5) 自检：打印记录数，确认数据造对了
------------------------------------------------------------------------------*/
title "raw 数据集记录数";
proc sql;
  select 'raw.dm' as ds length=10, count(*) as n from raw.dm
  union all select 'raw.ex', count(*) from raw.ex
  union all select 'raw.sv', count(*) from raw.sv
  union all select 'raw.ta', count(*) from raw.ta;
quit;
title;
