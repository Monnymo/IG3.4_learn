/*==============================================================================
  程序名称: 00_setup.sas
  程序目的: 定义学习环境（libname / options / 全局宏变量）
  使用方式: 每个后续程序开头用 %include 调用，保证单独可运行
  说明    : 真实项目里这些通常写在 autoexec.sas / setup.sas 中，
            并区分 production 与 QC 两种模式（libname 指向不同物理库）
==============================================================================*/

/* ---- 全局路径宏变量：只在这里改一次 -------------------------------------- */
%let root = E:\ZA\ZA\SDTM-DM教学;

/* ---- 逐级创建目录 -------------------------------------------------------- */
/* 陷阱：options dlcreatedir 只能创建"最后一级"目录，父目录不存在时 LIBNAME 会报
        "创建逻辑库 XXX 失败"。所以这里用 dcreate() 逐级建，保证换到任何目录都能跑。 */
%macro mk_dir(dir=, parent=);
  %if %sysfunc(fileexist(&parent.\&dir.)) = 0 %then %do;
    %let _rc = %sysfunc(dcreate(&dir., &parent.));
    %put NOTE: 已创建目录 &parent.\&dir.;
  %end;
%mend mk_dir;

%mk_dir(dir=data,   parent=&root.);
%mk_dir(dir=raw,    parent=&root.\data);
%mk_dir(dir=sdtm,   parent=&root.\data);
%mk_dir(dir=qcsdtm, parent=&root.\data);
%mk_dir(dir=xpt,    parent=&root.\data);

/* ---- 逻辑库 -------------------------------------------------------------- */
/* raw    : 原始数据（模拟 EDC 导出 / 外部数据）                                */
/* sdtm   : 主编程（production）产出的 SDTM 数据集                              */
/* qcsdtm : QC 程序员（独立实现）产出的 SDTM 数据集                             */
libname raw    "&root.\data\raw";
libname sdtm   "&root.\data\sdtm";
libname qcsdtm "&root.\data\qcsdtm";

/* ---- 全局选项 ------------------------------------------------------------ */
/* nodate nonumber : 日志/输出不打印日期页码，方便 diff                          */
/* ls/ps           : 行宽页长，避免日志被折行导致 PROC COMPARE 结果难读           */
/* compress=yes    : 数据集压缩（生产项目常用；注意 xpt 导出不继承压缩）           */
/* dlcreatedir     : 目录已存在时无影响；仅能补建最后一级，父目录需已存在        */
options nodate nonumber ls=200 ps=60 compress=yes dlcreatedir;

/* ---- 便于教学：让日志里的中文注释/中文值不被截断 ---------------------------- */
options validvarname=upcase;

/* ---- 项目级常量（真实项目里 STUDYID 来自 TS 或宏变量） ---------------------- */
%let STUDYID = DEMO-001;
